"""Summarize the two JSON responses saved beside this script."""
import json
from pathlib import Path

directory = Path(__file__).resolve().parent
profile = json.loads((directory / "github_profile.json").read_text(encoding="utf-8"))
posts = json.loads((directory / "sample_posts.json").read_text(encoding="utf-8"))

for label, field in (
    ("name", "name"),
    ("repos", "public_repos"),
    ("followers", "followers"),
    ("joined", "created_at"),
):
    print(f"{label}: {profile[field]}")
print(f"posts: {len(posts)}")
