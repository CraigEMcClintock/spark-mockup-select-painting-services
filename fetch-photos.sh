#!/bin/bash
# Download and process the free-license sample photos used by this mockup.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)/photos"
mkdir -p "$DIR"
UA="SparkMockup/1.0 (sample site photos; Pexels)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -sL -A "$UA" --fail -o "$tmp/hero.jpg" "https://images.pexels.com/photos/1669754/pexels-photo-1669754.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-2.jpg" "https://images.pexels.com/photos/5691630/pexels-photo-5691630.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-3.jpg" "https://images.pexels.com/photos/106399/pexels-photo-106399.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-4.jpg" "https://images.pexels.com/photos/221027/pexels-photo-221027.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-5.jpg" "https://images.pexels.com/photos/1571460/pexels-photo-1571460.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-6.jpg" "https://images.pexels.com/photos/280222/pexels-photo-280222.jpeg?auto=compress&cs=tinysrgb&w=1600"

python3 - "$tmp" "$DIR" << 'PY'
import sys
from pathlib import Path
from PIL import Image
src, dst = Path(sys.argv[1]), Path(sys.argv[2])

def save(im, path, max_w, quality):
    im = im.convert("RGB")
    w, h = im.size
    if w > max_w:
        im = im.resize((max_w, int(round(h * max_w / w))), Image.Resampling.LANCZOS)
    im.save(path, "JPEG", quality=quality, optimize=True, progressive=True)

save(Image.open(src / "hero.jpg"), dst / "hero.jpg", 1600, 80)
save(Image.open(src / "photo-2.jpg"), dst / "photo-2.jpg", 1400, 78)
save(Image.open(src / "photo-3.jpg"), dst / "photo-3.jpg", 1400, 78)
save(Image.open(src / "photo-4.jpg"), dst / "photo-4.jpg", 1400, 78)
save(Image.open(src / "photo-5.jpg"), dst / "photo-5.jpg", 1400, 78)
save(Image.open(src / "photo-6.jpg"), dst / "photo-6.jpg", 1400, 78)
print("photos ready in", dst)
PY
