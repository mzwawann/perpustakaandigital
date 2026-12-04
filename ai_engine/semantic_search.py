"""Local semantic ranking for book dictionaries; no external service is called."""
from __future__ import annotations
from pathlib import Path
import torch
try:
    from .semantic_model import SemanticEncoder, encode_texts
except ImportError:  # saat skrip dijalankan langsung dari folder ai_engine
    from semantic_model import SemanticEncoder, encode_texts

class PerpusKuSemanticSearch:
    def __init__(self, model_path=None, min_score=0.15):
        self.model_path = Path(model_path or Path(__file__).parent / "models/perpusku_semantic.pt")
        self.min_score = min_score
        self.device = "cuda" if torch.cuda.is_available() else "cpu"
        self.model = SemanticEncoder().to(self.device)
        if not self.model_path.exists():
            raise FileNotFoundError(
                f"Model belum dilatih: {self.model_path}. Jalankan python train_semantic.py terlebih dahulu."
            )
        checkpoint = torch.load(self.model_path, map_location=self.device)
        self.model.load_state_dict(checkpoint["state_dict"])
        self.model.eval()

    @staticmethod
    def book_text(book):
        # Toleran terhadap beberapa nama field; sesuaikan bila skema berbeda.
        category = book.get("category_name") or book.get("nama_kategori") or book.get("kategori") or ""
        fields = [
            book.get("judul_buku", ""), book.get("description", ""),
            book.get("penulis", ""), book.get("penerbit", ""), category,
            str(book.get("tahun_terbit", "") or "")
        ]
        return " ".join(str(x) for x in fields if x)

    def search(self, query, books, limit=10):
        texts = [self.book_text(book) for book in books]
        qv = encode_texts(self.model, [query], self.device)
        bv = encode_texts(self.model, texts, self.device)
        scores = torch.matmul(bv, qv[0]).tolist()
        ranked = []
        for book, score in sorted(zip(books, scores), key=lambda x: x[1], reverse=True):
            if score >= self.min_score:
                item = dict(book)
                item["semantic_score"] = round(float(score), 4)
                ranked.append(item)
        return ranked[:limit]
