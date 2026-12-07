#!/usr/bin/env python3
"""Write book/core-pages.json: the printed page of every label in the Spanish Libro de Reglas PDF.

The book cites the Core with `#lr(<c8-ES-06454>)`; the template reads this table to print the page. The labels are
the named destinations of curseborne-es's delivered Core PDF (the same ones curseborne-qrc uses), and the number is
the PDF's page label, the printed page a reader sees. The table is in git (labels and numbers only), so the book
builds without the Core PDF; tools/build.py writes it again when the PDF is newer.

Needs PyMuPDF; curseborne-es's environment has it:

    ../curseborne-es/.venv/bin/python tools/core_pages.py [--core PDF]
"""
import argparse
import json
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
CORE = ROOT.parent / 'curseborne-es' / 'dist' / 'Curseborne_Libro_de_Reglas_ES.pdf'
OUT = ROOT / 'book' / 'core-pages.json'


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--core', type=Path, default=CORE, help=f'Core PDF (default: {CORE})')
    args = parser.parse_args()
    book = pymupdf.open(args.core)
    pages = {}
    for name, dest in book.resolve_names().items():
        index = dest.get('page', -1)
        if index >= 0:
            pages[name] = int(book[index].get_label() or index + 1)
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(pages, ensure_ascii=False, sort_keys=True, indent=0), encoding='utf-8')
    print(f'{OUT.relative_to(ROOT)}: {len(pages)} labels from {args.core.name}')


if __name__ == '__main__':
    main()
