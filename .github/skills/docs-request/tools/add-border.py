"""Add the 1 px black border that documentation screenshots have.

Usage:
    python -I add-border.py <raw.png> <final.png> [max width in px]

The image keeps its size. With a max width, a wider image is scaled down to it
before the border is added. Refuses to write back to <raw.png>. Needs Pillow in
the local Python environment; it is not a build requirement of the documentation.
"""
from pathlib import Path
import sys

from PIL import Image, ImageOps

if len(sys.argv) not in (3, 4):
    sys.exit(__doc__)

src, dst = Path(sys.argv[1]), Path(sys.argv[2])
if src.resolve() == dst.resolve() or (src.exists() and dst.exists() and src.samefile(dst)):
    sys.exit("Refusing to overwrite the input file; give a separate <final.png> path.")

max_width = 0
if len(sys.argv) == 4:
    try:
        max_width = int(sys.argv[3])
    except ValueError:
        sys.exit("max width must be a positive integer (px).")
    if max_width <= 0:
        sys.exit("max width must be a positive integer (px).")

with Image.open(src) as raw:
    im = raw.convert("RGB")
if max_width and im.width > max_width:
    new_height = max(1, round(im.height * max_width / im.width))
    im = im.resize((max_width, new_height), Image.Resampling.LANCZOS)
im = ImageOps.expand(im, border=1, fill="black")
im.save(dst, optimize=True)
print(dst, im.size)
