"""Train PerpusKu's semantic encoder from scratch using labeled query/positive/negative triples.

CSV columns: query,positive_text,negative_text
No pretrained weights, API, or network calls are used by this script.
"""
from __future__ import annotations
import argparse, csv, random
from pathlib import Path
import torch
import torch.nn.functional as F
from torch.utils.data import DataLoader
try:
    from .semantic_model import SemanticEncoder, batch_features
except ImportError:  # saat dijalankan: python train_semantic.py dari folder ini
    from semantic_model import SemanticEncoder, batch_features

def read_rows(path: Path):
    rows = []
    with path.open("r", encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            q, p, n = (row.get(k, "").strip() for k in ("query", "positive_text", "negative_text"))
            if q and p and n:
                rows.append((q, p, n))
    if len(rows) < 10:
        raise SystemExit("Minimal 10 tripel valid diperlukan. Untuk kualitas yang lebih baik, siapkan ratusan hingga ribuan tripel.")
    return rows

def collate(batch):
    return tuple([item[i] for item in batch] for i in range(3))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="../dataset/training_triplets.csv")
    ap.add_argument("--out", default="models/perpusku_semantic.pt")
    ap.add_argument("--epochs", type=int, default=25)
    ap.add_argument("--batch-size", type=int, default=16)
    ap.add_argument("--lr", type=float, default=0.001)
    args = ap.parse_args()
    here = Path(__file__).resolve().parent
    data_path = (here / args.data).resolve()
    out_path = (here / args.out).resolve()
    rows = read_rows(data_path)
    random.seed(42)
    random.shuffle(rows)
    loader = DataLoader(rows, batch_size=args.batch_size, shuffle=True, collate_fn=collate)
    device = "cuda" if torch.cuda.is_available() else "cpu"
    model = SemanticEncoder().to(device)
    optimizer = torch.optim.AdamW(model.parameters(), lr=args.lr)
    for epoch in range(args.epochs):
        model.train()
        total = 0.0
        for queries, positives, negatives in loader:
            q_ids, q_off = batch_features(queries, device)
            p_ids, p_off = batch_features(positives, device)
            n_ids, n_off = batch_features(negatives, device)
            q, p, n = model(q_ids, q_off), model(p_ids, p_off), model(n_ids, n_off)
            # Triplet margin loss: query must be closer to positive than negative.
            loss = F.triplet_margin_loss(q, p, n, margin=0.35, p=2)
            optimizer.zero_grad()
            loss.backward()
            optimizer.step()
            total += float(loss.detach())
        print(f"Epoch {epoch+1}/{args.epochs} - loss: {total/max(1,len(loader)):.4f}")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    torch.save({"state_dict": model.cpu().state_dict(), "buckets": 50000, "dim": 128}, out_path)
    print(f"Model tersimpan: {out_path}")

if __name__ == "__main__":
    main()
