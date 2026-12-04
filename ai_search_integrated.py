"""Local hybrid NLP/semantic search engine for PerpusKu. No external AI/API calls."""
from __future__ import annotations
import os, re, sys
from pathlib import Path
from flask import Flask, request, jsonify
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

ROOT = Path(__file__).resolve().parents[1]
load_dotenv(ROOT / '.env')
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

try:
    from Sastrawi.Stemmer.StemmerFactory import StemmerFactory
    STEMMER = StemmerFactory().create_stemmer()
except Exception:
    STEMMER = None

# Neural semantic model is optional until it has been trained and saved.
# The old TF-IDF engine remains available as a safe fallback.
SEMANTIC_ENGINE = None
try:
    from ai_engine.semantic_search import PerpusKuSemanticSearch
    model_file = ROOT / 'ai_engine' / 'models' / 'perpusku_semantic.pt'
    if model_file.exists():
        SEMANTIC_ENGINE = PerpusKuSemanticSearch(model_path=model_file, min_score=-1.0)
except Exception:
    # Do not prevent Flask from starting if PyTorch/model is not installed yet.
    SEMANTIC_ENGINE = None

app = Flask(__name__)
STOPWORDS = {
    'aku','saya','gue','cari','carikan','tolong','dong','mau','ingin','pengin',
    'buku','yang','tentang','mengenai','untuk','dengan','di','ke','dari','dan',
    'ada','apa','itu','ini','sebuah','suatu','the','please','find','book'
}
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

    # Existing lexical retrieval remains the fallback and one part of hybrid scoring.
    word_vec = TfidfVectorizer(ngram_range=(1, 2), sublinear_tf=True)
    char_vec = TfidfVectorizer(analyzer='char_wb', ngram_range=(3, 5), sublinear_tf=True, min_df=1)
    word_matrix = word_vec.fit_transform(documents + [q])
    char_matrix = char_vec.fit_transform(documents + [q])
    word_scores = cosine_similarity(word_matrix[-1], word_matrix[:-1]).ravel()
    char_scores = cosine_similarity(char_matrix[-1], char_matrix[:-1]).ravel()

    semantic_scores = {}
    if SEMANTIC_ENGINE is not None:
        try:
            semantic_results = SEMANTIC_ENGINE.search(query, books, limit=len(books))
            semantic_scores = {item['id']: float(item['semantic_score']) for item in semantic_results}
        except Exception:
            app.logger.exception('Semantic model gagal; memakai TF-IDF sebagai fallback.')

    q_digits = set(re.findall(r'\b(?:19|20)\d{2}\b', query))
    scored = []
    for i, book in enumerate(books):
        lexical_score = (0.75 * float(word_scores[i])) + (0.25 * float(char_scores[i]))
        if semantic_scores:
            # Cosine similarity [-1, 1] is mapped to [0, 1] before blending.
            raw_semantic = semantic_scores.get(book['id'], -1.0)
            semantic_score = max(0.0, min(1.0, (raw_semantic + 1.0) / 2.0))
            score = (0.60 * semantic_score) + (0.40 * lexical_score)
            book['semantic_score'] = round(raw_semantic, 4) if book['id'] in semantic_scores else None
        else:
            score = lexical_score

        if q_digits and str(book.get('tahun_terbit')) in q_digits:
            score += 0.12
        raw = query.lower()
        if raw and raw in str(book.get('judul_buku', '')).lower():
            score += 0.18
        if raw and raw in str(book.get('penulis', '')).lower():
            score += 0.18
        if score > 0.015:
            book['relevance'] = round(min(score, 1.0), 4)
            scored.append(book)

    scored.sort(key=lambda x: x['relevance'], reverse=True)
    return scored[:limit]

@app.get('/health')
def health():
    return jsonify({
        'status': 'ok',
        'service': 'PerpusKu Local AI Search',
        'semantic_model': 'loaded' if SEMANTIC_ENGINE is not None else 'not_loaded_using_tfidf'
    })

@app.post('/search')
def search():
    data = request.get_json(silent=True) or {}
    query = str(data.get('query', '')).strip()
    if len(query) < 2:
        return jsonify({'message': 'Masukkan kata atau kalimat pencarian minimal 2 karakter.', 'results': []}), 422
    try:
        results = search_books(query)
        return jsonify({
            'query': query,
            'message': 'Berikut buku yang paling relevan.' if results else 'Belum ditemukan buku yang cukup relevan. Coba gunakan kata kunci lain.',
            'results': results
        })
    except Error as exc:
        app.logger.exception('Database error')
        return jsonify({'message': 'AI tidak dapat terhubung ke database. Periksa Laragon dan konfigurasi database.', 'detail': str(exc), 'results': []}), 503
    except Exception as exc:
        app.logger.exception('Search error')
        return jsonify({'message': 'Terjadi kesalahan saat memproses pencarian.', 'detail': str(exc), 'results': []}), 500

if __name__ == '__main__':
    app.run(host='127.0.0.1', port=5005, debug=False)