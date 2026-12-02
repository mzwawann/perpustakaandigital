"""Local NLP search engine for PerpusKu. No external AI/API calls."""
from __future__ import annotations
import os, re
from pathlib import Path
from flask import Flask, request, jsonify
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

ROOT = Path(__file__).resolve().parents[1]
load_dotenv(ROOT / '.env')
try:
    from Sastrawi.Stemmer.StemmerFactory import StemmerFactory
    STEMMER = StemmerFactory().create_stemmer()
except Exception:
    STEMMER = None

app = Flask(__name__)
STOPWORDS = {
    'aku','saya','gue','cari','carikan','tolong','dong','mau','ingin','pengin',
    'buku','yang','tentang','mengenai','untuk','dengan','di','ke','dari','dan',
    'ada','apa','itu','ini','sebuah','suatu','the','please','find','book'
}
# Ekspansi istilah yang lazim dipakai untuk pencarian koleksi perpustakaan.
SYNONYMS = {
    'kemerdekaan': ['proklamasi', '17 agustus 1945', 'perjuangan indonesia', '1945'],
    'proklamasi': ['kemerdekaan', 'soekarno', 'hatta', '1945'],
    'sejarah': ['masa lalu', 'peristiwa', 'perjuangan'],
    'komputer': ['teknologi informasi', 'informatika', 'pemrograman'],
    'programming': ['pemrograman', 'coding', 'komputer'],
    'anak': ['cerita anak', 'bacaan anak'],
    'pramudya': ['pramoedya', 'pramoedya ananta toer'],
    'pramoedya': ['pramudya', 'pramoedya ananta toer'],
}

def normalize(text: str) -> str:
    text = (text or '').lower().strip()
    text = re.sub(r'\b(tahun|thn)\s*(\d{2})\b', lambda m: ' tahun 19' + m.group(2), text)
    text = re.sub(r'\b(45)\b', '1945', text)
    text = re.sub(r'[^\w\s]', ' ', text, flags=re.UNICODE)
    words = [w for w in text.split() if w not in STOPWORDS and len(w) > 1]
    text = ' '.join(words)
    if STEMMER:
        text = STEMMER.stem(text)
    return text

def connect_db():
    return mysql.connector.connect(
        host=os.getenv('DB_HOST', '127.0.0.1'),
        port=int(os.getenv('DB_PORT', '3306')),
        user=os.getenv('DB_USERNAME', 'root'),
        password=os.getenv('DB_PASSWORD', ''),
        database=os.getenv('DB_DATABASE', 'perpustakaandigital'),
        charset='utf8mb4',
    )

def get_books():
    conn = connect_db()
    try:
        cur = conn.cursor(dictionary=True)
        cur.execute('''
            SELECT b.id, b.judul_buku, b.penulis, b.penerbit, b.description,
                   b.cover, b.tahun_terbit, b.stock, b.category_id,
                   c.nama AS category_name
            FROM bukus b
            LEFT JOIN categories c ON c.id = b.category_id
        ''')
        return cur.fetchall()
    finally:
        conn.close()

def expanded_query(q: str) -> str:
    base = normalize(q)
    extra = []
    for word in base.split():
        extra.extend(SYNONYMS.get(word, []))
    # Hindari ekspansi berlebihan; sinonim hanya menambah konteks pencarian.
    return (base + ' ' + ' '.join(extra)).strip()

def search_books(query: str, limit: int = 12):
    books = get_books()
    if not books:
        return []
    q = expanded_query(query)
    if not q:
        return []
    documents = []
    for b in books:
        parts = [b.get('judul_buku'), b.get('penulis'), b.get('penerbit'),
                 b.get('description'), b.get('category_name'), str(b.get('tahun_terbit') or '')]
        documents.append(normalize(' '.join(str(x) for x in parts if x)))
    # Word + character n-grams membantu menangani variasi ejaan dan frasa.
    word_vec = TfidfVectorizer(ngram_range=(1, 2), sublinear_tf=True)
    char_vec = TfidfVectorizer(analyzer='char_wb', ngram_range=(3, 5), sublinear_tf=True, min_df=1)
    word_matrix = word_vec.fit_transform(documents + [q])
    char_matrix = char_vec.fit_transform(documents + [q])
    word_scores = cosine_similarity(word_matrix[-1], word_matrix[:-1]).ravel()
    char_scores = cosine_similarity(char_matrix[-1], char_matrix[:-1]).ravel()
    q_digits = set(re.findall(r'\b(?:19|20)\d{2}\b', query))
    scored = []
    for i, book in enumerate(books):
        score = (0.75 * float(word_scores[i])) + (0.25 * float(char_scores[i]))
        # Penguatan kecil jika tahun yang disebut pengguna sama dengan tahun terbit buku.
        if q_digits and str(book.get('tahun_terbit')) in q_digits:
            score += 0.12
        # Penguatan pencocokan langsung nama penulis/judul.
        raw = query.lower()
        if raw and raw in str(book.get('judul_buku', '')).lower(): score += 0.18
        if raw and raw in str(book.get('penulis', '')).lower(): score += 0.18
        if score > 0.015:
            book['relevance'] = round(min(score, 1.0), 4)
            scored.append(book)
    scored.sort(key=lambda x: x['relevance'], reverse=True)
    return scored[:limit]

@app.get('/health')
def health():
    return jsonify({'status': 'ok', 'service': 'PerpusKu Local AI Search'})

@app.post('/search')
def search():
    data = request.get_json(silent=True) or {}
    query = str(data.get('query', '')).strip()
    if len(query) < 2:
        return jsonify({'message': 'Masukkan kata atau kalimat pencarian minimal 2 karakter.', 'results': []}), 422
    try:
        results = search_books(query)
        return jsonify({'query': query, 'message': 'Berikut buku yang paling relevan.' if results else 'Belum ditemukan buku yang cukup relevan. Coba gunakan kata kunci lain.', 'results': results})
    except Error as exc:
        app.logger.exception('Database error')
        return jsonify({'message': 'AI tidak dapat terhubung ke database. Periksa Laragon dan konfigurasi database.', 'detail': str(exc), 'results': []}), 503
    except Exception as exc:
        app.logger.exception('Search error')
        return jsonify({'message': 'Terjadi kesalahan saat memproses pencarian.', 'detail': str(exc), 'results': []}), 500

if __name__ == '__main__':
    app.run(host='127.0.0.1', port=5005, debug=False)
