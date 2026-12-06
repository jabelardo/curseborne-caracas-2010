#!/usr/bin/env python3
"""Convert the community kit art the book uses into files Typst can read (build/kit/).

Typst can't read TIFF, and the kit's links are TIFFs (some CMYK). This converts the ones listed in ASSETS to PNG or
JPEG with ImageMagick (`magick` on the PATH). It also measures the torn edge of the template's art frames (kit
pages 7 and 12) into build/kit/tear.json, which the template draws over the edges of the book's art (`art-top`,
`art-bottom`, `art-fill`…); that step needs `pdftoppm` (poppler) and Pillow. The output is derived from Onyx Path's
kit, so it lives in build/ (git-ignored) like the kit itself. Run again after adding an asset; existing files newer
than their source are kept.

    python3 tools/prepare_kit.py [--force]
"""
import argparse
import json
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LINKS = ROOT / 'kit' / 'layout-templates' / 'interior' / 'Links'
TEMPLATE_PDF = ROOT / 'kit' / 'Curseborne_CommunityContent_Interior.pdf'
OUT = ROOT / 'build' / 'kit'
TEAR_DPI = 150

# output name → (source file in LINKS, extra ImageMagick options)
ASSETS = {
    # chapter spreads: white paper with torn coloured edges, 1242 × 810 px = two pages plus bleed at 1 px per pt
    'spread-purple.png': ('02 Chapter 01 a.tif', []),
    'spread-teal.png': ('04 Chapter 03.tif', []),
    'spread-blue.png': ('08 Chapter Seven.tif', []),
    'spread-chapter-four.png': ('05 Chapter Four.tif', []),
    'spread-chapter-five.png': ('06 chapter five.tif', []),
    'spread-dark.png': ('02 Chapter 01 b.tif', []),          # dark purple webbing, for dark pages
    'page-alley.jpg': ('Background MOD.tif', ['-quality', '90']),   # credits / contents background
    'paper-stained.jpg': ('PaperStained0033_L.jpg', ['-quality', '90']),
    'webbing.png': ('Webbing Bitmap.tif', []),
    'paper-clip.png': ('paper-clip-silver 2_1.tif', ['-colorspace', 'sRGB']),
    'logo-curseborne.png': ('Curseborne Logo no Stroke.tif', []),
    'logo-storypath-nexus.png': ('SnexusLogo.png', []),
    'logo-onyx-path.png': ('OPPLogoMetal2 Unreduced.png', []),
}


def tear_profiles(dst):
    """Measure the torn edges of the template's art placeholders: the bottom edge of the half-page frame on page 7
    and the right edge of the tall frame on page 12. Each frame is found by flood-filling its black area from a
    corner, so the white placeholder text inside it and the body text beside it don't count. Writes, in points, the
    edge's offset from its innermost point at each sample (h: one per 1/150 in across the page; v: down the page)."""
    from PIL import Image, ImageDraw
    with tempfile.TemporaryDirectory() as tmp:
        for page in (7, 12):
            subprocess.run(['pdftoppm', '-r', str(TEAR_DPI), '-png', '-f', str(page), '-l', str(page),
                            str(TEMPLATE_PDF), f'{tmp}/k'], check=True)
        pages = sorted(Path(tmp).glob('k-*.png'))
        frames = []
        for f, seed in zip(pages, ('top', 'middle')):
            im = Image.open(f).convert('L')
            w, h = im.size
            b = im.point(lambda v: 255 if v < 70 else 0)
            ImageDraw.floodfill(b, (20, 20) if seed == 'top' else (20, h // 2), 128)
            frames.append((b.load(), w, h))
    (px7, w, h), (px12, _, _) = frames
    bottom = [max((y for y in range(h * 2 // 3) if px7[x, y] == 128), default=0) for x in range(w)]
    right = [max((x for x in range(w * 3 // 4) if px12[x, y] == 128), default=0) for y in range(h)]
    bottom, right = bottom[4:-4], right[4:-4]   # the last columns/rows touch the page edge
    pt = 72 / TEAR_DPI
    data = {'step': round(pt, 4),
            'h': [round((v - min(bottom)) * pt, 2) for v in bottom],
            'v': [round((max(right) - v) * pt, 2) for v in right]}
    dst.write_text(json.dumps(data))
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--force', action='store_true', help='convert even when the output is up to date')
    args = parser.parse_args()
    if not LINKS.is_dir():
        sys.exit(f'Missing {LINKS}: put the community kit in kit/ first (see README.md).')
    OUT.mkdir(parents=True, exist_ok=True)
    made = 0
    for name, (source, options) in ASSETS.items():
        src, dst = LINKS / source, OUT / name
        if not src.exists():
            sys.exit(f'Missing kit file: {src}')
        if dst.exists() and dst.stat().st_mtime >= src.stat().st_mtime and not args.force:
            continue
        # [0] = first layer only (TIFFs can carry InDesign previews); CMYK → sRGB so viewers show the same colours
        cmd = ['magick', f'{src}[0]', '-colorspace', 'sRGB', *options, str(dst)]
        subprocess.run(cmd, check=True)
        made += 1
    tear = OUT / 'tear.json'
    if not tear.exists() or tear.stat().st_mtime < TEMPLATE_PDF.stat().st_mtime or args.force:
        data = tear_profiles(tear)
        made += 1
        print(f"build/kit/tear.json: edge depth {max(data['h'])} pt across, {max(data['v'])} pt down")
    print(f'build/kit: {made} converted, {len(ASSETS) + 1 - made} up to date')


if __name__ == '__main__':
    main()
