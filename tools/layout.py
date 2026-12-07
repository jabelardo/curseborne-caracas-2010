#!/usr/bin/env python3
"""Write book/layout.txt, the book's page map, and say what moved since the last one.

The map lists every entry of the PDF's outline (chapters, zones, places, sections, «Ejemplo» sites) with its page and
side (L: a left page, even; R: a right page, odd), then the pages without text (the full-page photos and any blank
page) and the template's warnings: an art-side that landed in an inner column (the red box) and an «LR pág. ??».
The proof without the kit breaks every page as the real book does, so both write the same map; it is in git, so a
change that moves pages shows in the diff, wherever the book was built. tools/build.py runs this after each build.

The report compares the new map with the one it replaces: the page count, runs of entries that moved (an odd shift
puts them on the other side: harmless inside a zone's flow, but the zones' side art is placed for the side its
page has now, and a chapter opener needs a left page), entries added or removed,
pages without text and warnings. Missing pictures (grey boxes, «falta la imagen») are counted but kept out of the
map, since a proof without network or the kit's illustrations has more of them.

    python3 tools/layout.py dist/Caracas_2010_ES.pdf     # needs PyMuPDF
"""
import re
import sys
from collections import Counter
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
MAP = ROOT / 'book' / 'layout.txt'
MISSING = re.compile(r'falta la imagen\s+\S+')
WARNINGS = {'art-side en columna interior': 'cayó en una columna interior', 'LR pág. ??': 'LR pág. ??'}
HEADER = '''\
# Page map of the book (tools/layout.py, written by tools/build.py from the PDF; the proof gives the same map).
# Page, side (L = left, even; R = right, odd) and the outline: chapters, zones, places, sections, «Ejemplo» sites.
'''


def read(pdf_path):
    """(page count, [(page, level, title)], pages without text, {warning: [pages]}, missing pictures)."""
    doc = pymupdf.open(pdf_path)
    entries = [(page, level, title.strip()) for level, title, page in doc.get_toc()]
    empty, warnings, missing = [], {w: [] for w in WARNINGS}, 0
    for number, page in enumerate(doc, 1):
        text = page.get_text()
        missing += len(MISSING.findall(text))
        if not MISSING.sub('', text).strip():
            empty.append(number)
        for name, needle in WARNINGS.items():
            if needle in text:
                warnings[name].append(number)
    return len(doc), entries, empty, warnings, missing


def render(count, entries, empty, warnings):
    lines = [HEADER, f'pages {count}']
    for page, level, title in entries:
        lines.append(f'{page:4d} {"L" if page % 2 == 0 else "R"} {"  " * (level - 1)}{title}')
    lines.append('')
    lines.append('without text: ' + (', '.join(map(str, empty)) or '-'))
    for name, pages in warnings.items():
        lines.append(f'{name}: ' + (', '.join(map(str, pages)) or '-'))
    return '\n'.join(lines) + '\n'


def parse(text):
    """The entries, the page count and the other lines of a map written by render()."""
    entries, rest, count = [], {}, None
    for line in text.splitlines():
        m = re.match(r'\s*(\d+) [LR] (\s*)(.*)$', line)
        if line.startswith('pages '):
            count = int(line.split()[1])
        elif m:
            entries.append((int(m.group(1)), len(m.group(2)) // 2 + 1, m.group(3)))
        elif ': ' in line and not line.startswith('#'):
            key, value = line.split(': ', 1)
            rest[key] = value
    return count, entries, rest


def keyed(entries):
    """Each entry under (level, title, n-th time the same title appears), so repeated titles stay apart."""
    seen, out = Counter(), {}
    for page, level, title in entries:
        seen[level, title] += 1
        out[level, title, seen[level, title]] = page
    return out


def report(old_text, new_text):
    old_count, old_entries, old_rest = parse(old_text)
    new_count, new_entries, new_rest = parse(new_text)
    out = []
    if old_count != new_count:
        out.append(f'pages {old_count} → {new_count}')
    before, after = keyed(old_entries), keyed(new_entries)
    runs, run = [], None
    for key, page in after.items():
        delta = page - before[key] if key in before else None
        if run and run['delta'] == delta and delta:
            run['last'], run['n'] = key, run['n'] + 1
        else:
            run = {'delta': delta, 'first': key, 'last': key, 'n': 1, 'page': page} if delta else None
            if run:
                runs.append(run)
    for r in runs:
        span = f'«{r["first"][1]}»' + (f' … «{r["last"][1]}» ({r["n"]} entries)' if r['n'] > 1 else '')
        side = ', now on the other side' if r['delta'] % 2 else ''
        out.append(f'{span}: {r["delta"]:+d} p., from p. {r["page"]}{side}')
    added = [f'«{k[1]}» (p. {after[k]})' for k in after if k not in before]
    removed = [f'«{k[1]}»' for k in before if k not in after]
    if added:
        out.append('new: ' + ', '.join(added))
    if removed:
        out.append('gone: ' + ', '.join(removed))
    for key in sorted(set(old_rest) | set(new_rest)):
        if old_rest.get(key) != new_rest.get(key):
            out.append(f'{key}: {old_rest.get(key, "-")} → {new_rest.get(key, "-")}')
    return out


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__.strip().splitlines()[-1].strip())
    count, entries, empty, warnings, missing = read(sys.argv[1])
    text = render(count, entries, empty, warnings)
    old = MAP.read_text(encoding='utf-8') if MAP.exists() else ''
    MAP.write_text(text, encoding='utf-8')
    changes = report(old, text) if old else ['first map']
    print(f'book/layout.txt: {count} pages' + (', unchanged' if not changes else ''))
    for line in changes:
        print(f'AVISO (layout): {line}')
    for name, pages in warnings.items():
        if pages:
            print(f'AVISO (layout): {name}, pages {", ".join(map(str, pages))}')
    if missing:
        print(f'{missing} missing pictures (grey boxes)')


if __name__ == '__main__':
    main()
