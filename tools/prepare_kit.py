#!/usr/bin/env python3
"""Convert the community kit art the book uses into files Typst can read (build/kit/).

Typst can't read TIFF, and the kit's links are TIFFs (some CMYK). This converts the ones listed in ASSETS to PNG or
JPEG with ImageMagick (`magick` on the PATH). It also measures the torn edge of the template's art frames (kit
pages 7 and 12) into build/kit/tear.json, which the template draws over the edges of the book's art (`art-top`,
`art-bottom`, `art-fill`…); that step needs `pdftoppm` (poppler) and Pillow. And it renders two layers of the kit's
PDFs for the book's first pages (page_layers(): the cover's torn corners and the credits page's background); that
step needs PyMuPDF (tools/build.py runs this script with the curseborne-es venv's Python, which has it). The output
is derived from Onyx Path's kit, so it lives in build/ (git-ignored) like the kit itself. Run again after adding an
asset; existing files newer than their source are kept.

Without the kit it writes plain stand-ins instead (placeholders(): the same files, sizes and torn-edge depth, so the
proof's pages break as the book's), listed in build/kit/placeholders.txt; the kit's own files replace them as soon
as the kit is in place. The stand-ins need only Pillow.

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
COVER_PDF = ROOT / 'kit' / 'layout-templates' / 'cover' / 'Curseborne_CommunityContent_Cover.pdf'
OUT = ROOT / 'build' / 'kit'
TEAR_DPI = 150
FRAME_DPI = 300      # the cover's torn corners
CREDITS_DPI = 150    # the credits page's background (its pictures are coarser than that)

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
    'logo-storypath-ultra.png': ('SPU  Logo Maybe.tif', []),               # credits page, beside the Onyx Path logo
    'core-cover.jpg': ('Curseborne_Core_Cover.png', ['-quality', '90']),   # credits page: «requires the Core»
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


def page_layers():
    """Two layers of the kit's PDFs for the book's first two pages. Each is the first thing the kit draws on its page,
    so the page's content stream is cut after it and the rest (placeholder text, logos) is left out:

    - cover-frame.png: the dark torn corners (top left, bottom right) of the cover template's front, where its picture
      frame, a grey placeholder shape, lets the background show. Transparent inside the frame (the shape itself,
      drawn alone, is the mask), at FRAME_DPI over the template's 612 × 792 pt; the book scales it to its page and
      lays it over the cover photo.
    - credits-bg.jpg: the background of the interior template's credits page (page 2: the alley, and the webbing at
      the top and the bottom), with the kit's blends and soft masks baked into a plain JPEG.

    Returns the names of the files made."""
    import re
    import pymupdf
    from PIL import Image

    def render(pdf, number, stream, dpi, gray=False):
        doc = pymupdf.open(pdf)
        page = doc[number]
        first, *rest = page.get_contents()
        doc.update_stream(first, stream)
        for x in rest:
            doc.update_stream(x, b'')
        pix = page.get_pixmap(dpi=dpi, alpha=False, colorspace=pymupdf.csGRAY if gray else pymupdf.csRGB)
        return Image.frombytes('L' if gray else 'RGB', (pix.width, pix.height), pix.samples)

    made = []
    frame = OUT / 'cover-frame.png'
    if not frame.exists() or frame.stat().st_mtime < COVER_PDF.stat().st_mtime:
        doc = pymupdf.open(COVER_PDF)
        content = doc[0].read_contents()
        # the placeholder: «0.644 0.564 0.536 scn» (its grey-brown) and the shape, «q … cm <path> f Q»
        shape = re.search(rb'0\.644\s+0\.564\s+0\.536\s+scn\s*(q\s.*?\sf\s*Q)', content, re.S)
        if not shape:
            sys.exit(f'{COVER_PDF.name}: the picture frame was not found; has the kit changed?')
        back = render(COVER_PDF, 0, content[:shape.start()], FRAME_DPI)
        inside = render(COVER_PDF, 0, b'0 g -50 -50 712 892 re f 1 g ' + shape.group(1), FRAME_DPI, gray=True)
        alpha = inside.point(lambda v: 255 - v)
        black = Image.new('RGB', back.size)
        corners = Image.composite(back, black, alpha)   # black under the transparent part: a smaller file
        corners.putalpha(alpha)
        corners.save(frame, optimize=True)
        made.append(frame.name)
    credits = OUT / 'credits-bg.jpg'
    if not credits.exists() or credits.stat().st_mtime < TEMPLATE_PDF.stat().st_mtime:
        doc = pymupdf.open(TEMPLATE_PDF)
        content = doc[1].read_contents()
        end = content.find(b'/Fm0 Do Q')
        if end < 0:
            sys.exit(f'{TEMPLATE_PDF.name}: the credits page background was not found; has the kit changed?')
        render(TEMPLATE_PDF, 1, content[:end + len(b'/Fm0 Do Q')], CREDITS_DPI).save(credits, quality=88)
        made.append(credits.name)
    return made


# The stand-ins without the kit: the files the template reads, at the kit files' pixel sizes (their shapes only matter
# for the logos, placed by width), and the torn edges' depth across and down (tear.json), in pt
STANDINS = {
    'spread-purple.png': (1242, 810), 'spread-teal.png': (1242, 810), 'spread-blue.png': (1242, 810),
    'spread-dark.png': (1242, 810), 'cover-frame.png': (2550, 3300), 'credits-bg.jpg': (1257, 1632),
    'logo-curseborne.png': (756, 156), 'logo-storypath-nexus.png': (728, 419), 'logo-onyx-path.png': (292, 449),
    'logo-storypath-ultra.png': (432, 612), 'core-cover.jpg': (612, 792),
}
TEAR_DEPTH = (5.76, 16.8)
PAPER, DARK = (253, 252, 253), (34, 24, 38)
EDGES = {'purple': (96, 38, 88), 'teal': (34, 98, 104), 'blue': (40, 62, 112)}


def placeholders():
    """Plain stand-ins for the kit's files (STANDINS, tear.json), for a proof without the kit: paper with a coloured
    edge for the chapter spreads, dark grounds, grey boxes with their names for the logos and the Core's cover, dark
    corners for the cover. Existing files are kept. Returns the names of the files made."""
    import random
    from PIL import Image, ImageDraw, ImageFont

    def label(im, text, fill):
        try:
            font = ImageFont.load_default(size=max(12, im.width // 14))
        except TypeError:   # Pillow before 10.1
            font = ImageFont.load_default()
        d = ImageDraw.Draw(im)
        d.multiline_text((im.width / 2, im.height / 2), text, fill=fill, font=font, anchor='mm', align='center')

    made = []
    for name, (w, h) in STANDINS.items():
        dst = OUT / name
        if dst.exists():
            continue
        if name.startswith('spread-'):
            theme = name[7:-4]
            im = Image.new('RGB', (w, h), DARK if theme == 'dark' else PAPER)
            if theme in EDGES:
                d = ImageDraw.Draw(im)
                for box in ((0, 0, w, 40), (0, h - 40, w, h), (0, 0, 40, h), (w - 40, 0, w, h)):
                    d.rectangle(box, fill=EDGES[theme])
        elif name == 'cover-frame.png':
            im = Image.new('RGBA', (w, h), (0, 0, 0, 0))
            d = ImageDraw.Draw(im)
            d.polygon([(0, 0), (w * 0.55, 0), (0, h * 0.3)], fill=DARK + (255,))
            d.polygon([(w, h), (w * 0.45, h), (w, h * 0.7)], fill=DARK + (255,))
        elif name.startswith('logo-'):
            im = Image.new('RGBA', (w, h), (0, 0, 0, 0))
            ImageDraw.Draw(im).rectangle((1, 1, w - 2, h - 2), outline=(150, 150, 150, 255), width=3)
            label(im, name[5:-4].replace('-', '\n').upper(), (150, 150, 150, 255))
        else:
            im = Image.new('RGB', (w, h), (70, 64, 72) if name == 'core-cover.jpg' else (30, 24, 32))
            if name == 'core-cover.jpg':
                label(im, 'LIBRO DE\nREGLAS', (220, 220, 220))
        im.save(dst, quality=85) if name.endswith('.jpg') else im.save(dst, optimize=True)
        made.append(name)
    tear = OUT / 'tear.json'
    if not tear.exists():
        rnd = random.Random(2010)

        def edge(n, depth):   # a random walk between 0 and the kit edge's depth
            v, out = depth / 2, []
            for _ in range(n):
                v = min(depth, max(0.0, v + rnd.uniform(-0.6, 0.6)))
                out.append(round(v, 2))
            out[0] = depth    # the depth the template reads is the profile's maximum
            return out
        step = round(72 / TEAR_DPI, 4)
        tear.write_text(json.dumps({'step': step, 'h': edge(1249, TEAR_DEPTH[0]), 'v': edge(1624, TEAR_DEPTH[1])}))
        made.append(tear.name)
    return made


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--force', action='store_true', help='convert even when the output is up to date')
    args = parser.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    marker = OUT / 'placeholders.txt'
    if not LINKS.is_dir():
        made = placeholders()
        if made:
            listed = set(marker.read_text().split()) if marker.exists() else set()
            marker.write_text('\n'.join(sorted(listed | set(made))) + '\n')
            print(f'No kit: {len(made)} stand-ins in build/kit (see build/kit/placeholders.txt)')
        return
    if marker.exists():   # the kit is back: its own files replace the stand-ins
        for name in marker.read_text().split():
            (OUT / name).unlink(missing_ok=True)
        marker.unlink()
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
    if args.force:
        for name in ('cover-frame.png', 'credits-bg.jpg'):
            (OUT / name).unlink(missing_ok=True)
    layers = page_layers()
    made += len(layers)
    print(f'build/kit: {made} converted, {len(ASSETS) + 3 - made} up to date')


if __name__ == '__main__':
    main()
