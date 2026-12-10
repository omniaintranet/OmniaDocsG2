"""Add the 1 px black border that documentation screenshots have.

Usage:
    python -I add-border.py <raw.png> <final.png> [max width in px]

The image keeps its size. With a max width, a wider image is scaled down to it
before the border is added. Needs Pillow in the local Python environment; it is
not a build requirement of the documentation.
"""
import sys

from PIL import Image, ImageOps

if len(sys.argv) < 3:
    sys.exit(__doc__)

src, dst = sys.argv[1], sys.argv[2]
max_width = int(sys.argv[3]) if len(sys.argv) > 3 else 0

im = Image.open(src).convert("RGB")
if max_width and im.width > max_width:
    im = im.resize((max_width, round(im.height * max_width / im.width)), Image.LANCZOS)
im = ImageOps.expand(im, border=1, fill="black")
im.save(dst, optimize=True)
print(dst, im.size)
