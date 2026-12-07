#!/usr/bin/env python3
"""Write build/index.json, the alphabetical index's entries, from the book PDF and book/index.yaml.

tools/build.py runs it after compiling the book and compiles again when the index changed; the template's
alphabetical-index() sets the entries. The index is the book's last part, so nothing before it moves when it grows.

Where the pages come from:
- every place (`#site`), «Ejemplo» site and zone is an entry by itself. Its own section is its main place, printed in
  bold, from where its heading is to where the next one at its level (or higher) starts. A place name «X y Y» or
  «X, Y y Z» gives one entry per name when every part is a proper name. A leading article is dropped when a common
  noun follows («La plaza Bolívar» → «Plaza Bolívar»; also «El Palacio…», «La Torre…»: see GENERIC) and put after the
  name otherwise («La Pastora» → «Pastora, La»). An «Ejemplo» site with no proper name in it («El sexto piso») gets
  its place in brackets;
- book/index.yaml lists the other entries: the main sections by heading or sidebar title, and a pattern for the name;
- the other pages of an entry are the pages whose text has that name (or, for a place, its name as written), from
  the Introducción to the end of «Historias» (the appendices start at <index-text-end>, the maps, or <index-start>),
  read from the PDF with PyMuPDF. The markers (<site>, <toc-zone>, <index-start>…) and the headings' positions
  come from one `typst eval`.

Needs PyMuPDF and PyYAML (requirements.txt). The PDF (the book or the proof) and Typst's options are tools/build.py's:

    python3 tools/book_index.py
"""
import json
import re
import subprocess
import sys
import unicodedata
from pathlib import Path

import pymupdf
import yaml

ROOT = Path(__file__).resolve().parent.parent
BOOK = ROOT / 'book' / 'book.typ'
TERMS = ROOT / 'book' / 'index.yaml'
OUT = ROOT / 'build' / 'index.json'
from build import PDF, TYPST_ARGS   # noqa: E402  (the book or the proof, as tools/build.py decided)

# Words after a leading article that make a name a common noun with a capital: the article is dropped
GENERIC = set('''Aula Camino Casa Castillete Castillo CCCT Centro Cementerio Ciudad Colonia Cota Country Cruz Cuartel
    Cuevas Gran Hacienda Hospital Hotel Jardín Laguna Metrocable Museo Mercado Nuevo Palacio Panteón Parque
    Paseo Picacho Pozo Puerta Quinta Sambil Silla Teatro Teleférico Torre UCAB Universidad Villa'''.split())
# how a name's article is written in running text: «el Helicoide», «del Valle»; La, Los and Las toponyms keep the capital
# («La Pastora»), and a lower-case «la» would also find «el Carretón de la Trinidad» for La Trinidad
ARTICLES = {'El': '(?:[Ee]l|del|al)', 'La': 'La', 'Los': 'Los', 'Las': 'Las'}

# Page geometry (book/template.typ): text area and columns, to tell whether a heading starts a column
PAGE_TOP = 36
COLUMN_TOP_SLACK = 30          # a heading this close to the top margin starts its column
COLUMN_SPLIT = {True: 45 + 243.75 + 6, False: 58.5 + 243.75 + 6}   # left page / right page: left column ends here

QUERY = '''{
  let pos(l) = (page: l.page(), x: l.position().x / 1pt, y: l.position().y / 1pt)
  (
    headings: query(heading).map(h => (level: h.level, body: h.body, ..pos(h.location()))),
    sites: query(<site>).map(m => (name: m.value.name, slug: m.value.slug, ..pos(m.location()))),
    examples: query(<site-example>).map(m => (name: m.value.name, site: m.value.site, ..pos(m.location()))),
    zones: query(<toc-zone>).map(m => (name: m.value, ..pos(m.location()))),
    chapters: query(<toc-chapter>).map(m => (name: m.value.name, ..pos(m.location()))),
    start: query(selector(<index-text-end>).or(<index-start>)).map(m => m.location().page()),
  )
}'''


def text_of(value):
    """Plain text of a content value as typst eval serialises it."""
    if value is None:
        return ''
    if isinstance(value, str):
        return value
    if isinstance(value, list):
        return ''.join(text_of(v) for v in value)
    func = value.get('func')
    if func in ('space', 'linebreak', 'parbreak'):
        return ' '
    if func == 'smartquote':
        return '"' if value.get('double', True) else "'"
    if 'text' in value:
        return text_of(value['text'])
    if 'children' in value:
        return ''.join(text_of(c) for c in value['children'])
    if 'body' in value:
        return text_of(value['body'])
    return ''


def plain(s):
    return re.sub(r'\s+', ' ', s).strip()


def sort_key(entry):
    """Spanish order: case and accents ignored, ñ after n, word by word."""
    s = entry.lower().replace('ñ', 'n\x7f')
    s = ''.join(c for c in unicodedata.normalize('NFD', s) if unicodedata.category(c) != 'Mn')
    return re.sub(r'[^\w\x7f ,]', '', s)


def letter_of(key):
    c = key[:1]
    return '0–9' if c.isdigit() else c.upper()


def split_article(name):
    word, _, rest = name.partition(' ')
    return (word, rest) if word in ARTICLES and rest else (None, name)


def display(name):
    """The index form of a place name (see the module docstring)."""
    article, rest = split_article(name)
    if article is None:
        return name
    if rest[0].islower() or rest.split()[0] in GENERIC:
        return rest[0].upper() + rest[1:]
    return f'{rest}, {article}'


def pattern(name):
    """A regular expression for a place name in running text."""
    article, rest = split_article(name)
    if article is None:
        return re.escape(name)
    if rest[0].islower():
        return f'[{rest[0].upper()}{rest[0]}]' + re.escape(rest[1:])
    if rest.split()[0] in GENERIC:
        return re.escape(rest)
    return ARTICLES[article] + ' ' + re.escape(rest)


def parts(name):
    """The names in «X y Y» or «X, Y y Z», if each is a proper name; else the name itself."""
    pieces = re.split(r', | y ', name)
    if len(pieces) > 1 and all(split_article(p)[1][:1].isupper() or split_article(p)[1][:1].isdigit()
                               for p in pieces):
        return pieces
    return [name]


def compile_find(pat):
    return re.compile(rf'(?<!\w)(?:{pat})(?!\w)')


class Book:
    """The book's markers and headings (typst eval) and the text of its pages (the PDF)."""

    def __init__(self):
        result = subprocess.run(['typst', 'eval', *TYPST_ARGS, '--in', str(BOOK), '--format', 'json', QUERY],
                                capture_output=True, text=True)
        if result.returncode:
            sys.exit(result.stderr)
        data = json.loads(result.stdout)
        pdf = pymupdf.open(PDF)
        self.last = (min(data['start']) if data['start'] else len(pdf) + 1) - 1
        self.headings = [dict(h, text=plain(text_of(h['body']))) for h in data['headings']
                         if h['page'] <= self.last]
        self.sites = data['sites']
        self.examples = data['examples']
        self.zones = data['zones']
        self.chapters = data['chapters']
        self.first = self.chapters[0]['page']                        # the Introducción's opener
        self.text, self.caps = {}, {}
        for n in range(self.first, self.last + 1):
            # upper-case lines are headings, field bars, sidebar titles, fichas and the running feet: left out of
            # the text, and kept in blocks of consecutive lines to find the sidebar titles
            body, blocks, run = [], [], []
            # a missing picture's grey box («falta la imagen <id>», in a proof without the photos) is no mention
            for line in re.sub(r'falta la imagen\s+\S+', '', pdf[n - 1].get_text()).splitlines():
                if re.search(r'[A-ZÁÉÍÓÚÑ]', line) and not re.search(r'[a-záéíóúñü]', line):
                    run.append(line)
                    continue
                if run:
                    blocks.append(plain(' '.join(run)))
                    run = []
                body.append(line)
            if run:
                blocks.append(plain(' '.join(run)))
            self.text[n] = plain('\n'.join(body).replace('\u00ad\n', ''))
            self.caps[n] = blocks
        # where each section ends: the next heading of the same or a higher level, or the next opener, in reading
        # order (page, column, height)
        self.bounds = sorted([(self.order(h['page'], h['x'], h['y']), h['level']) for h in self.headings]
                             + [((p, 0, 0), 0) for p in {z['page'] for z in self.zones}
                                | {c['page'] for c in self.chapters}])

    @staticmethod
    def order(page, x, y):
        return page, int(x >= COLUMN_SPLIT[page % 2 == 0]), y

    def trim(self, first, last):
        """A range without the pages at its end that have no text: a full-page photo before the next opener (2026-12-07:
        «Ejemplo: La cúpula» ran to the Helicoide's photo page, «La maldición de la ciudad» to chapter two's)."""
        while last > first and not self.text.get(last, '').strip():
            last -= 1
        return first, last

    def span(self, h):
        """First and last page of a heading's section."""
        here = self.order(h['page'], h['x'], h['y'] + 0.5)
        for (bpage, bcol, by), blevel in self.bounds:
            if (bpage, bcol, by) <= here or blevel > h['level']:
                continue
            starts_page = blevel == 0 or (bcol == 0 and by < PAGE_TOP + COLUMN_TOP_SLACK)
            return self.trim(h['page'], max(h['page'], bpage - 1 if starts_page else bpage))
        return self.trim(h['page'], self.last)

    def headings_with(self, text, level=None, after=0):
        return [h for h in self.headings
                if h['text'] == text and (level is None or h['level'] == level) and h['page'] >= after]

    def mentions(self, regex):
        return {n for n, t in self.text.items() if regex.search(t)}

    def sidebar(self, title):
        t = plain(title).upper()
        return [n for n, blocks in self.caps.items() if t in blocks]


def main():
    config = yaml.safe_load(TERMS.read_text(encoding='utf-8'))
    place_find = config.get('place-find') or {}
    book = Book()
    entries = {}   # display → {'main': [(a, b)], 'pages': set, 'see': str|None}
    warnings = []

    def entry(name):
        return entries.setdefault(name, {'main': [], 'pages': set(), 'see': None})

    def add(name, main=(), regex=None):
        e = entry(name)
        e['main'] += list(main)
        if regex is not None:
            e['pages'] |= book.mentions(regex)

    def place_regex(name):
        pat = place_find.get(name, pattern(name))
        return None if pat in (None, 'none') else compile_find(pat)

    # zones: from the opener to the page before the next opener
    openers = sorted({z['page'] for z in book.zones} | {c['page'] for c in book.chapters})
    for z in book.zones:
        nxt = [p for p in openers if p > z['page']]
        rest = split_article(plain(text_of(z['name'])))[1]
        add(f'{rest[0].upper()}{rest[1:]} (zona)', [book.trim(z['page'], (nxt[0] - 1) if nxt else book.last)])

    # places and their «Ejemplo» sites
    site_names = {}
    for s in book.sites:
        name = plain(text_of(s['name']))
        site_names[s['slug']] = name
        h = (book.headings_with(name, level=2, after=s['page']) or [None])[0]
        main = [book.span(h)] if h else [(s['page'], s['page'])]
        names = parts(name)
        for part in names:
            add(display(part), main, place_regex(part))
        first = name.split(' y ')[0]
        if len(names) == 1 and ' y ' in name and split_article(first)[1][:1].isupper():
            # «El Volcán y los caseríos»: the pages that name El Volcán too
            if place_regex(first):
                entry(display(name))['pages'] |= book.mentions(place_regex(first))
        if not h:
            warnings.append(f'no heading for the place «{name}»')
    for ex in book.examples:
        name = plain(text_of(ex['name']))
        h = (book.headings_with(f'Ejemplo: {name}', level=3, after=ex['page']) or [None])[0]
        main = [book.span(h)] if h else [(ex['page'], ex['page'])]
        shown = display(name)
        if split_article(name)[1][:1].islower() and not re.search(r'[A-ZÁÉÍÓÚÑ0-9]', shown[1:]):
            # a common noun with no proper name in it («El sexto piso»): say where it is
            add(f'{shown} ({site_names.get(ex["site"], "")})', main)
        else:
            add(shown, main, place_regex(name))

    # book/index.yaml
    for t in config.get('terms') or []:
        name = t['entry']
        if t.get('see'):
            entry(name)['see'] = t['see']
            continue
        main = []
        for text in ([t['main']] if isinstance(t.get('main'), str) else t.get('main') or []):
            found = book.headings_with(text)
            if found:
                main += [book.span(h) for h in found]
            else:
                warnings.append(f'«{name}»: no heading «{text}»')
        for title in ([t['sidebar']] if isinstance(t.get('sidebar'), str) else t.get('sidebar') or []):
            found = book.sidebar(title)
            if found:
                main += [(n, n) for n in found]
            else:
                warnings.append(f'«{name}»: no sidebar «{title}»')
        add(name, main, compile_find(t['find']) if t.get('find') else None)

    # pages: the main sections in bold, then the other pages that name it, runs of pages as ranges
    out = []
    for name, e in entries.items():
        bold = []
        for a, b in sorted(set(e['main'])):              # overlapping or touching sections: one range
            if bold and a <= bold[-1][1] + 1:
                bold[-1][1] = max(bold[-1][1], b)
            else:
                bold.append([a, b])
        inside = {n for a, b in bold for n in range(a, b + 1)}
        rest = sorted(e['pages'] - inside)
        runs = []
        for n in rest:
            if runs and not runs[-1][2] and n == runs[-1][1] + 1:
                runs[-1][1] = n
            else:
                runs.append([n, n, False])
        refs = sorted([[a, b, True] for a, b in bold] + runs)
        if not refs and not e['see']:
            warnings.append(f'«{name}»: no pages')
            continue
        key = sort_key(name)
        out.append({'e': name, 'k': key, 'l': letter_of(key), 'r': refs, 's': e['see']})
    out.sort(key=lambda x: (x['k'], x['e']))

    for w in warnings:
        print(f'AVISO (index): {w}', file=sys.stderr)
    text = json.dumps(out, ensure_ascii=False, indent=0)
    changed = not OUT.exists() or OUT.read_text(encoding='utf-8') != text
    if changed:
        OUT.write_text(text, encoding='utf-8')
    print(f'build/index.json: {len(out)} entries{"" if changed else " (unchanged)"}')


if __name__ == '__main__':
    main()
