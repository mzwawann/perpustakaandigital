"""Small Siamese semantic encoder trained from random initialization (no pretrained model)."""
from __future__ import annotations
import hashlib
import re
from typing import Iterable, List
import torch
from torch import nn
import torch.nn.functional as F

TOKEN_RE = re.compile(r"[a-z0-9]+", re.IGNORECASE)

def features(text: str, max_tokens: int = 160) -> list[int]:
    text = (text or "").lower()
    tokens = TOKEN_RE.findall(text)
    out: list[int] = []
    for token in tokens[:max_tokens]:
        pieces = [f"w:{token}"]
        padded = f"<{token}>"
        if len(token) >= 3:
            pieces.extend(f"c:{padded[i:i+3]}" for i in range(len(padded)-2))
        for piece in pieces:
            h = hashlib.blake2b(piece.encode("utf-8"), digest_size=8).digest()
            out.append(int.from_bytes(h, "little") % 50000)
    return out or [0]

class SemanticEncoder(nn.Module):
    def __init__(self, buckets: int = 50000, dim: int = 128):
        super().__init__()
        self.embedding = nn.EmbeddingBag(buckets, dim, mode="mean")
        self.projection = nn.Sequential(
            nn.Linear(dim, dim),
            nn.ReLU(),
            nn.Linear(dim, dim)
        )

    def forward(self, flat_ids: torch.Tensor, offsets: torch.Tensor) -> torch.Tensor:
        x = self.embedding(flat_ids, offsets)
        x = self.projection(x)
        return F.normalize(x, p=2, dim=1)

def batch_features(texts: Iterable[str], device: str = "cpu"):
    all_ids, offsets = [], []
    for text in texts:
        offsets.append(len(all_ids))
        all_ids.extend(features(text))
    return (
        torch.tensor(all_ids, dtype=torch.long, device=device),
        torch.tensor(offsets, dtype=torch.long, device=device)
    )

def encode_texts(model: SemanticEncoder, texts: list[str], device: str = "cpu"):
    model.eval()
    with torch.no_grad():
        ids, offsets = batch_features(texts, device)
        return model(ids, offsets).cpu()
