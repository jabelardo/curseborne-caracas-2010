#!/usr/bin/env python3
"""Build the book PDF and the place data from the .typ sources.

Steps: convert the kit art and render the kit layers of the cover and the credits page (prepare_kit.py, if needed),
prepare the image bank (art_bank.py: downloads and filters new photos only), write the Core page table
(core_pages.py, when the Core PDF is newer than book/core-pages.json), draw the appendix maps' base layers (maps.py:
downloads OpenStreetMap data and terrain tiles once), compile book/book.typ to dist/Caracas_2010_ES.pdf with the kit's
fonts and the website's Londrina Solid (headings), write the alphabetical index (book_index.py) and compile again if
it changed, extract every #site's data to build/places.json and an osm-world-map pins file,
build/osm-world-map-pins.json, and write the page map, book/layout.txt (layout.py), saying what moved.

Without the kit it makes a proof instead, dist/Caracas_2010_ES-prueba.pdf: open fonts (fonts/: Tinos has Times New
Roman's metrics), so every line and page breaks as in the real book, plain stand-ins for the kit's art
(prepare_kit.py) and grey boxes for its illustrations. --proof uses the proof's fonts even with the kit (its art
stays), to check that both break the same. Without network the photos are grey boxes too and the maps
blank (pins and names still in place). Enough to check the layout anywhere; only the real book is for delivery.

    python3 tools/build.py [--proof]  # needs typst 0.15.1, ImageMagick, poppler, and the Python modules in
                                      # requirements.txt (tools/setup.sh installs them)
"""
import json
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUILD, DIST = ROOT / 'build', ROOT / 'dist'
FONTS = ROOT / 'kit' / 'layout-templates' / 'interior' / 'Document fonts'
SITE_FONTS = ROOT / 'site' / 'fonts'
PROOF_FONTS = ROOT / 'fonts'          # the proof's open fonts (fonts/README.md): Tinos has Times New Roman's metrics
CORE_PDF = ROOT.parent / 'curseborne-es' / 'dist' / 'Curseborne_Libro_de_Reglas_ES.pdf'
CORE_PAGES = ROOT / 'book' / 'core-pages.json'
TYPST_VERSION = '0.15.1'
BOOK = ROOT / 'book' / 'book.typ'
MODULES = ('pymupdf', 'yaml', 'PIL', 'numpy')



def configure():
    """A proof when CARACAS_PROOF=1 (--proof sets it, for the tools this script runs too) or when the kit's fonts
    are missing: its PDF name and Typst's fonts and inputs."""
    global PROOF, PDF, TYPST_ARGS
    PROOF = os.environ.get('CARACAS_PROOF') == '1' or not (FONTS / 'times.ttf').exists()
    PDF = DIST / ('Caracas_2010_ES-prueba.pdf' if PROOF else 'Caracas_2010_ES.pdf')
    TYPST_ARGS = ['--root', str(ROOT), '--font-path', str(PROOF_FONTS if PROOF else FONTS),
                  '--font-path', str(SITE_FONTS), '--ignore-system-fonts', *(['--input', 'proof=1'] if PROOF else [])]


configure()


def python():
    """A Python with the tools' modules (requirements.txt): this one, else .venv (tools/setup.sh), else
    curseborne-es's environment."""
    for candidate in (sys.executable, ROOT / '.venv' / 'bin' / 'python',
                      ROOT.parent / 'curseborne-es' / '.venv' / 'bin' / 'python'):
        if Path(candidate).exists() and subprocess.run(
                [str(candidate), '-c', 'import ' + ', '.join(MODULES)], capture_output=True).returncode == 0:
            return str(candidate)
    sys.exit('No Python with ' + ', '.join(MODULES) + ': run tools/setup.sh (or pip install -r requirements.txt)')


def run(cmd, **kw):
    result = subprocess.run(cmd, capture_output=True, text=True, **kw)
    if result.stderr.strip():
        print(result.stderr.strip(), file=sys.stderr)
    if result.returncode:
        sys.exit(f'Failed: {" ".join(map(str, cmd))}')
    return result.stdout


def main():
    if '--proof' in sys.argv[1:]:
        os.environ['CARACAS_PROOF'] = '1'
    configure()
    if PROOF:
        os.environ['CARACAS_PROOF'] = '1'
        print(f'Proof without the kit ({"asked for" if (FONTS / "times.ttf").exists() else "no kit fonts"}): '
              f'{PDF.relative_to(ROOT)}')
    version = run(['typst', '--version']).split()[1]
    if version != TYPST_VERSION:
        print(f'AVISO: typst {version}; the book is pinned to {TYPST_VERSION}', file=sys.stderr)
    py = python()
    report = run([py, str(ROOT / 'tools' / 'prepare_kit.py')])   # PyMuPDF for the kit's page layers
    if PROOF and report.strip():
        print(report.rstrip())
    run([py, str(ROOT / 'tools' / 'art_bank.py')])
    if CORE_PDF.exists() and (not CORE_PAGES.exists() or CORE_PAGES.stat().st_mtime < CORE_PDF.stat().st_mtime):
        run([py, str(ROOT / 'tools' / 'core_pages.py')])
    report = run([py, '-I', str(ROOT / 'tools' / 'maps.py')])    # draws only what changed
    if report.strip():
        print(report.rstrip())

    DIST.mkdir(exist_ok=True)
    index = BUILD / 'index.json'
    if not index.exists():
        index.write_text('[]', encoding='utf-8')     # the first pass sets an empty index
    run(['typst', 'compile', *TYPST_ARGS, str(BOOK), str(PDF)])
    # the index reads the pages before it, which it can't move: one more pass when its entries changed
    report = run([py, str(ROOT / 'tools' / 'book_index.py')])
    print(report.strip())
    if '(unchanged)' not in report:
        run(['typst', 'compile', *TYPST_ARGS, str(BOOK), str(PDF)])
    print(f'{PDF.relative_to(ROOT)}')

    places = query('site')
    examples = query('site-example')
    for p in places:
        p['examples'] = [e for e in examples if e['site'] == p['slug']]
    (BUILD / 'places.json').write_text(json.dumps(places, ensure_ascii=False, indent=1), encoding='utf-8')
    pins = [pin(p['slug'], p) for p in places if p.get('coords')]
    pins += [pin(f'{e["site"]}--{e["index"]}', e) for e in examples if e.get('coords')]
    (BUILD / 'osm-world-map-pins.json').write_text(
        json.dumps({'module': 'osm-world-map', 'markers': pins}, ensure_ascii=False, indent=1), encoding='utf-8')
    print(f'build/places.json: {len(places)} places, {len(examples)} examples; '
          f'build/osm-world-map-pins.json: {len(pins)} pins')
    report = run([py, str(ROOT / 'tools' / 'layout.py'), str(PDF)])
    print(report.rstrip())


def query(label):
    """The values of every metadata(...) <label> in the book, through typst eval."""
    return json.loads(run(['typst', 'eval', *TYPST_ARGS, '--in', str(BOOK), '--format', 'json',
                           f'query(<{label}>).map(it => it.value)']))


def pin(pin_id, data):
    """An osm-world-map marker for a place or an example site."""
    return {
        'id': pin_id, 'lat': data['coords'][0], 'lng': data['coords'][1], 'label': text_of(data['name']),
        'type': data['pin'], 'nameDisplay': 'always', 'note': '', 'secret': '', 'visible': False,
        'journalUuid': None,   # filled in by the Foundry build, which knows the journal ids
    }


def text_of(value):
    """Plain text of a content value as typst eval serialises it ({'func': 'text', 'text': …} or nested)."""
    if isinstance(value, str):
        return value
    if isinstance(value, dict):
        if 'text' in value:
            return value['text']
        return ''.join(text_of(c) for c in value.get('children', []))
    if isinstance(value, list):
        return ''.join(text_of(c) for c in value)
    return ''


if __name__ == '__main__':
    main()
