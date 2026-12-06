#!/usr/bin/env python3
"""Convert the community kit art the book uses into files Typst can read (build/kit/).

Typst can't read TIFF, and the kit's links are TIFFs (some CMYK). This converts the ones listed in ASSETS to PNG or
JPEG with ImageMagick (`magick` on the PATH). The output is derived from Onyx Path's kit, so it lives in build/
(git-ignored) like the kit itself. Run again after adding an asset; existing files newer than their source are kept.

    python3 tools/prepare_kit.py [--force]
"""
import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LINKS = ROOT / 'kit' / 'layout-templates' / 'interior' / 'Links'
OUT = ROOT / 'build' / 'kit'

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
    print(f'build/kit: {made} converted, {len(ASSETS) - made} up to date')


if __name__ == '__main__':
    main()
