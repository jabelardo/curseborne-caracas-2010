#!/usr/bin/env python3
"""Prepare the book's art from the image bank (art/bank.yaml) into build/art/.

Each bank entry is either a photo (Wikimedia Commons or Openverse/Flickr, under CC0, public domain, CC BY or
CC BY-SA, licences that allow commercial use and changes) or an illustration from the community kit's art pack.

- Photos are downloaded once into assets/photos/ (committed, so a build needs no download), then get a light painterly filter: Kuwahara (radius
  `paint`, default 5, at 2200 px on the long side) and one light oil-paint pass, with saturation and contrast
  given back to the photo's own, a faint canvas grain and a barely visible vignette. Saved as JPEG, 2200 px on the
  long side, or `long_side` px for a picture that needs more (the cover); the radius grows with the size, so the
  brush looks the same.
- Kit art (`source: kit`, `file` relative to kit/) is only resized: it is already painted. It stays in build/,
  like everything derived from the kit.
- Entries marked `opener: true` also get a darkened version, <id>-dark.jpg, for the pages that set white text over
  the whole picture: the zone openers and the full-page art pages (kit page 5).

Only the entries the book uses are prepared (their id appears in quotes in book/*.typ or book/chapters/*.typ), the
website's home photo (HOME_ART in tools/website.py) and the website's own photos (`site: true`: shown on the site,
never in the book; Jose, 2026-12-09): the bank also keeps vetted alternates. --all prepares every entry. A site-only
photo is kept in assets/photos/ at SITE_SOURCE px on the long side, not as the original: the site never shows more,
and the repository stays small. `crop: [left, top, right, bottom]` (fractions of the photo) keeps only that box.

build/art/index.json gives each prepared image's pixel size, for the template's crops. The book's image credits
are read from art/bank.yaml itself. Needs ImageMagick (`magick`) and PyYAML; network only for new photos.

Commons downloads: one API query asks for all the new files at once, and each file comes as its original from
Wikimedia's CDN (a thumbnail of a standard width only for originals over 30 MB): the thumbnail renderer rate-limits
much sooner. Wikimedia also limits clients that give no contact details: the User-Agent carries the project's site
URL (WIKIMEDIA_CONTACT overrides it; empty sends none, with a longer pause between files). CARACAS_OFFLINE=1 skips
every download: the photos not cached yet stay grey boxes in the book.

    python3 tools/art_bank.py [--force] [--all] [--only ID ...]
"""
import argparse
import json
import os
import re
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
BANK = ROOT / 'art' / 'bank.yaml'
BOOK = ROOT / 'book'
SRC = ROOT / 'assets' / 'photos'   # the downloads, committed: open licences (art/bank.yaml)
OUT = ROOT / 'build' / 'art'
# the contact Wikimedia asks automated clients for (Jose, 2026-12-06: the project's site); override with
# WIKIMEDIA_CONTACT, or set it empty to send none
CONTACT = os.environ.get('WIKIMEDIA_CONTACT', 'https://jabelardo.github.io/curseborne-caracas-2010').strip()
UA = 'curseborne-caracas-art-bank/0.2 (book layout tool' + (f'; {CONTACT})' if CONTACT else ')')
PAUSE = 2 if CONTACT else 6          # seconds between downloads (Wikimedia rate-limits bursts)
OFFLINE = os.environ.get('CARACAS_OFFLINE') == '1'
LONG_SIDE = 2200
THUMB_WIDTH = 1920                   # a standard thumbnail width (cached), only for very large originals
MAX_ORIGINAL = 30_000_000
SITE_SOURCE = 2200                   # long side of a site-only photo's kept download (the filter's own size)
DARK_MEAN = 0.13                     # target mean brightness of an opener's darkened copy
DARK_TOP = 0.5                       # and its brightest value
SIGNATURES = {b'\xff\xd8\xff': 'jpg', b'\x89PNG\r\n\x1a\n': 'png', b'II*\x00': 'tiff', b'MM\x00*': 'tiff'}


def http(url, tries=8):
    """GET with retries: Wikimedia answers 429 when asked too fast, with a Retry-After to respect."""
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={'User-Agent': UA})
            with urllib.request.urlopen(req, timeout=180) as r:
                return r.read()
        except urllib.error.HTTPError as err:
            if err.code not in (429, 503) or i == tries - 1:
                raise
            wait = err.headers.get('Retry-After', '')
            wait = (int(wait) if wait.isdigit() else 15 * (i + 1)) + 5
            print(f'  {err.code}, retrying in {min(wait, 300)} s', file=sys.stderr, flush=True)
            time.sleep(min(wait, 300))


def commons_urls(titles):
    """{file title: download URL} for Commons files, 50 titles per API query: the original from the CDN, or a
    standard-width thumbnail when the original is very large."""
    urls = {}
    for i in range(0, len(titles), 50):
        chunk = titles[i:i + 50]
        q = urllib.parse.urlencode({'action': 'query', 'format': 'json', 'prop': 'imageinfo',
                                    'iiprop': 'url|size|extmetadata', 'iiextmetadatafilter': 'LicenseShortName',
                                    'iiurlwidth': str(THUMB_WIDTH), 'titles': '|'.join(chunk), 'maxlag': '5'})
        data = json.loads(http('https://commons.wikimedia.org/w/api.php?' + q))['query']
        back = {n['to']: n['from'] for n in data.get('normalized', [])}
        for page in data['pages'].values():
            if not page.get('imageinfo'):
                continue
            info = page['imageinfo'][0]
            title = back.get(page['title'], page['title'])
            licence = info.get('extmetadata', {}).get('LicenseShortName', {}).get('value', '')
            if not licence_ok(licence):
                print(f'AVISO: {title}: Commons now gives the licence {licence!r}; not downloaded', file=sys.stderr)
                continue
            big = info.get('size', 0) > MAX_ORIGINAL
            urls[title] = info.get('thumburl') if big else info['url']
    return urls


def licence_ok(licence):
    """CC0, public domain, CC BY or CC BY-SA (any version): commercial use and changes allowed."""
    lic = re.sub(r'<[^>]+>', '', licence).strip().lower()
    return (lic.startswith(('cc0', 'public domain', 'pd', 'cc by', 'cc-by', 'cc-zero'))
            and not re.search(r'\b(nc|nd)\b', lic.replace('-', ' ')))


def used_ids():
    """Ids of the bank entries the book uses: every quoted id in book/*.typ and book/chapters/*.typ, and the website's
    home photo (HOME_ART in tools/website.py), which the book may not use (2026-12-07: the Ávila storm)."""
    text = ''.join(f.read_text(encoding='utf-8') for f in [*BOOK.glob('*.typ'), *BOOK.glob('chapters/*.typ')])
    home = re.search(r"^HOME_ART = '([a-z0-9-]+)'", (ROOT / 'tools' / 'website.py').read_text(encoding='utf-8'), re.M)
    site = {e['id'] for e in yaml.safe_load(BANK.read_text(encoding='utf-8')) or [] if e.get('site')}
    return set(re.findall(r'"([a-z0-9][a-z0-9-]*)"', text)) | ({home[1]} if home else set()) | site


def kind_of(data):
    """The file type from its first bytes; None for anything that isn't a plain JPEG, PNG or TIFF."""
    return next((k for sig, k in SIGNATURES.items() if data.startswith(sig)), None)


def fetch(entry, urls):
    """The cached source file of a photo entry, downloading it the first time."""
    cached = sorted(SRC.glob(entry['id'] + '.*'))
    if cached:
        return cached[0]
    url = urls.get(entry['file']) if entry['source'] == 'commons' else entry['url']
    if not url:
        raise ValueError(f"{entry['id']}: {entry['file']} not found on Commons")
    data = http(url)
    kind = kind_of(data)
    if not kind:
        raise ValueError(f"{entry['id']}: the download is not a JPEG, PNG or TIFF ({url})")
    path = SRC / f"{entry['id']}.{kind}"
    path.write_bytes(data)
    if entry.get('site'):   # the site's own photos are kept smaller (SITE_SOURCE)
        small = SRC / f"{entry['id']}.jpg"
        magick(f'{kind}:{path}[0]', '-auto-orient', '-colorspace', 'sRGB',
               '-resize', f'{SITE_SOURCE}x{SITE_SOURCE}>', '-quality', '92', f'jpg:{small}')
        if small != path:
            path.unlink()
        path = small
    time.sleep(PAUSE)
    return path


def magick(*args):
    subprocess.run(['magick', *map(str, args)], check=True)


def cropping(src, kind, crop):
    """ImageMagick options that keep the box `crop` ([left, top, right, bottom], fractions) of the upright photo."""
    if not crop:
        return []
    w, h = map(int, subprocess.run(['magick', f'{kind}:{src}[0]', '-auto-orient', '-format', '%w %h', 'info:'],
                                   capture_output=True, text=True, check=True).stdout.split())
    left, top, right, bottom = crop
    return ['-crop', f'{round((right - left) * w)}x{round((bottom - top) * h)}+{round(left * w)}+{round(top * h)}',
            '+repage']


def paint(src, dst, radius, long_side=LONG_SIDE, crop=None):
    """The painterly filter. `radius` is for LONG_SIDE px; a larger long_side scales it, so the brush keeps its look.
    The explicit format prefix keeps ImageMagick to the expected decoder."""
    kind = kind_of(src.read_bytes()[:8])
    tmp = dst.with_suffix('.canvas.png')
    cut = cropping(src, kind, crop)
    size = subprocess.run(['magick', f'{kind}:{src}[0]', '-auto-orient', *cut, '-resize', f'{long_side}x{long_side}>',
                           '-format', '%wx%h', 'info:'], capture_output=True, text=True, check=True).stdout
    w, h = map(int, size.split('x'))
    radius = round(radius * long_side / LONG_SIDE)
    # canvas grain: embossed noise squeezed close to mid-grey, so the overlay only adds a faint texture
    magick('-size', f'{w}x{h}', 'xc:gray50', '-seed', '7', '+noise', 'Random', '-colorspace', 'gray',
           '-blur', '0x0.8', '-emboss', '1', '-auto-level', '+level', '47%,53%', tmp)
    steps = ['-kuwahara', radius, '-paint', '1'] if radius else []
    # light touch (Jose: the first filter made the photos too dull): the smoothing lowers saturation and contrast,
    # so both are given back (measured: the result keeps the photo's mean brightness, contrast and saturation);
    # then the grain and a barely visible vignette
    magick(f'{kind}:{src}[0]', '-auto-orient', *cut, '-colorspace', 'sRGB', '-resize', f'{w}x{h}!', *steps,
           '-modulate', '104,112', '-sigmoidal-contrast', '3,50%',
           tmp, '-compose', 'overlay', '-composite',
           '(', '-size', f'{w}x{h}', 'radial-gradient:white-gray92', '-resize', f'{w}x{h}!', ')',
           '-compose', 'multiply', '-composite', '-strip', '-interlace', 'none', '-quality', '86', f'jpg:{dst}')
    tmp.unlink()


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--force', action='store_true', help='prepare again even when the output exists')
    parser.add_argument('--only', nargs='*', help='only these ids')
    parser.add_argument('--all', action='store_true', help='every entry, not only the ones the book uses')
    args = parser.parse_args()
    bank = yaml.safe_load(BANK.read_text(encoding='utf-8')) or []
    ids = [e['id'] for e in bank]
    if len(ids) != len(set(ids)):
        sys.exit('art/bank.yaml: repeated ids: ' + ', '.join(sorted({i for i in ids if ids.count(i) > 1})))
    SRC.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)
    index_file = OUT / 'index.json'
    index = json.loads(index_file.read_text()) if index_file.exists() else {}
    used = used_ids()
    todo = [e for e in bank if (e['id'] in args.only if args.only else args.all or e['id'] in used)]
    titles = [e['file'] for e in todo if e['source'] == 'commons' and not any(SRC.glob(e['id'] + '.*'))
              and (args.force or e['id'] not in index or not (OUT / f"{e['id']}.jpg").exists())]
    try:
        urls = commons_urls(titles) if titles and not OFFLINE else {}
    except Exception as err:   # no network: the cached photos are still prepared
        print(f'AVISO: Commons: {err}', file=sys.stderr)
        urls = {}
    made = 0
    for e in todo:
        dst = OUT / f"{e['id']}.jpg"
        dark = OUT / f"{e['id']}-dark.jpg"
        if dst.exists() and not args.force and e['id'] in index and (dark.exists() or not e.get('opener')):
            continue
        if dst.exists() and not args.force and e['id'] in index:
            pass   # only the opener's dark version is missing
        elif e['source'] == 'kit':
            src = ROOT / 'kit' / e['file']
            if not src.exists():
                print(f"AVISO: {e['id']}: missing kit file {src}", file=sys.stderr)
                continue
            magick(f'{kind_of(src.read_bytes()[:8])}:{src}[0]', '-colorspace', 'sRGB',
                   '-resize', f'{LONG_SIDE}x{LONG_SIDE}>', '-strip', '-quality', '86', f'jpg:{dst}')
        elif OFFLINE and not any(SRC.glob(e['id'] + '.*')):
            continue   # not downloaded yet: listed once below
        else:
            try:
                paint(fetch(e, urls), dst, e.get('paint', 5), e.get('long_side', LONG_SIDE), e.get('crop'))
            except Exception as err:   # one bad download must not stop the book
                print(f"AVISO: {e['id']}: {err}", file=sys.stderr)
                continue
        if e.get('opener'):
            # zone openers: white text goes over the whole picture, so it is darkened (baked in, no transparency) to
            # about the same mean brightness whatever the photo (a night photo is darkened less than a day one), and
            # its highlights are capped at DARK_TOP, so the white text stays readable over the brightest parts too
            mean = float(subprocess.run(['magick', f'jpg:{dst}', '-colorspace', 'gray', '-format', '%[fx:mean]',
                                         'info:'], capture_output=True, text=True, check=True).stdout)
            factor = round(100 * min(1.0, max(0.3, DARK_MEAN / DARK_TOP / max(mean, 0.01))))
            magick(f'jpg:{dst}', '-modulate', f'{factor},90', '-sigmoidal-contrast', '2,20%',
                   '+level', f'0%,{round(DARK_TOP * 100)}%', '-quality', '86', f'jpg:{dark}')
        w, h = map(int, subprocess.run(['magick', 'identify', '-format', '%w %h', f'jpg:{dst}'],
                                       capture_output=True, text=True, check=True).stdout.split())
        index[e['id']] = {'w': w, 'h': h}
        made += 1
    index = {k: v for k, v in index.items() if k in ids and (OUT / f'{k}.jpg').exists()}
    index_file.write_text(json.dumps(index, indent=1))
    missing = sorted(i for i in used & set(ids) if i not in index)
    if missing:
        print('AVISO: used in the book but not prepared' + (' (CARACAS_OFFLINE)' if OFFLINE else '') + ': '
              + ', '.join(missing), file=sys.stderr)
    print(f'build/art: {made} prepared, {len(index)} ready, {len(used & set(ids))} used, {len(bank)} in the bank')


if __name__ == '__main__':
    main()
