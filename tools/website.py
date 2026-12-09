#!/usr/bin/env python3
"""Build the website in build/site/ from the book's .typ sources.

Typst exports book/book.typ to HTML; in that export the template marks each chapter opener (<blockquote
class="fiction chapter">), zone opener (<blockquote class="fiction">), place (<section class="site">), «Ejemplo:»
site, sidebar (<aside>) and field bar (<h4 class="bar">). This script splits the export into a home page, one page
per chapter, per zone and per place, a city map, the Metro in 2010 (the maps appendix's schematic, as an SVG) and
a credits page. Coordinates and pin types come from build/places.json (written by tools/build.py), the photos from the
image bank (art/bank.yaml, prepared in build/art/ by tools/art_bank.py): only the photos the book uses, never the
kit's art. Static files come from site/: the style, the top bar's script (top.js), the map script, Leaflet and the
Londrina Solid font (both under their own licences, kept beside them).

    python3 tools/website.py            # after tools/build.py; writes build/site/ from scratch
    python3 tools/website.py --serve    # and serves it on http://localhost:8000

OpenStreetMap's own tiles need a web address (they refuse pages opened as files), so look at the site through
--serve. Needs lxml, PyYAML and ImageMagick (`magick`). Code in English; the visible strings are Spanish.
"""
import argparse
import html
import http.server
import json
import re
import shutil
import subprocess
import sys
import unicodedata
from functools import partial
from pathlib import Path

import lxml.html
import yaml

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build import BOOK, BUILD, PROOF_FONTS, ROOT, SITE_FONTS, TYPST_ARGS, query, run, text_of   # noqa: E402

OUT = BUILD / 'site'
STATIC = ROOT / 'site'
EXPORT = BUILD / 'book.html'
ART = BUILD / 'art'

# map colours, one per zone (the book's themes repeat, so the map has its own); readable on dark and light tiles
ZONE_COLOURS = {
    'centro': '#d43d6e', 'oeste': '#ef7d22', 'sur': '#9b59d0', 'este': '#1fae8f',
    'cerros': '#3d8fe0', 'avila': '#58b947', 'litoral': '#17b5c9', 'periferia': '#b88a5c',
}
PIN_TYPES = {
    'town': 'Pueblo o barrio', 'church': 'Iglesia o santuario', 'tower': 'Edificio', 'danger': 'Peligro',
    'archive': 'Archivo o institución', 'occult': 'Lo oculto', 'anomaly': 'Anomalía', 'port': 'Puerto',
    'airport': 'Aeropuerto', 'generic': 'Otro lugar',
}
MAP_LABELS = {
    'dark': 'Oscuro', 'light': 'Claro', 'relief': 'Relieve', 'filters': 'Filtros', 'zones': 'Zonas',
    'types': 'Tipos de lugar', 'examples': 'Ejemplos', 'showExamples': 'Sitios de «Ejemplo:» (de cerca)',
    'exampleIn': 'Ejemplo en', 'note': 'El mapa es de hoy: algunas calles y nombres cambiaron después de 2010.',
}
SITE_TITLE = 'Caracas 2010'
TAGLINE = 'Caracas y el Litoral en 2010: un escenario para Curseborne.'
HOME_INTRO = ('Ocho zonas, de la plaza Bolívar a los pueblos de la costa: lugares reales de la Caracas de 2010, '
              'con su historia, sus Malditos, sus peligros y sus ganchos para empezar una historia.')
FAN_NOTE = ('<em>Caracas 2010</em> es una obra de aficionado, no oficial, para <em>Curseborne</em>, '
            'de Onyx Path Publishing.')
HOME_ART = 'avila-tormenta-rayos-2010'
problems = []


def slugify(text):
    text = unicodedata.normalize('NFKD', text).encode('ascii', 'ignore').decode()
    return re.sub(r'[^a-z0-9]+', '-', text.lower()).strip('-')


def norm(text):
    return ' '.join(text.split()).casefold()


def esc(text):
    return html.escape(text, quote=True)


# ---------------------------------------------------------------------------------------------------------------
# Reading the book

def export_html():
    run(['typst', 'compile', *TYPST_ARGS, '--features', 'html', '--format', 'html', str(BOOK), str(EXPORT)])
    return lxml.html.fromstring(EXPORT.read_text(encoding='utf-8'))


def metro():
    """The Metro schematic of the maps appendix as an SVG (always in the proof's open fonts, so no kit or system
    font goes public) and its text as HTML paragraphs; both from book/chapters/97-mapas.typ."""
    head = '#import "/book/template.typ": *\n#import "/book/chapters/97-mapas.typ": metro-figure, metro-text\n'
    # Two sources: the page rule only for the SVG (HTML export ignores it, with a warning).
    src_svg, src_html = BUILD / 'metro.typ', BUILD / 'metro-html.typ'
    src_svg.write_text(head + '#set page(width: auto, height: auto, margin: 6pt, fill: white)\n#metro-figure\n',
                       encoding='utf-8')
    src_html.write_text(head + '#metro-text\n', encoding='utf-8')
    args = ['--root', str(ROOT), '--font-path', str(PROOF_FONTS), '--font-path', str(SITE_FONTS),
            '--ignore-system-fonts', '--input', 'proof=1']
    svg, export = BUILD / 'metro.svg', BUILD / 'metro.html'
    run(['typst', 'compile', *args, '--format', 'svg', str(src_svg), str(svg)])
    run(['typst', 'compile', *args, '--features', 'html', '--format', 'html', str(src_html), str(export)])
    paras = lxml.html.fromstring(export.read_text(encoding='utf-8')).xpath('//body//p')
    return svg, ''.join(fragment(el) for el in paras)


def split_zones(doc):
    """The export's body, cut into chapters and zones: each starts at a fiction blockquote (a chapter's has the class
    «chapter»), then its title (h2) and its introduction (paragraphs, sidebars, h3 to h5 sections); a zone also has
    its places. Returns (zones, chapters, credits paragraphs)."""
    zones, chapters, credits, current, in_credits = [], [], [], None, False
    for el in doc.body:
        classes = el.get('class', '').split()
        if in_credits:
            if el.tag == 'p':
                credits.append(el)
            continue
        if el.tag == 'blockquote' and 'fiction' in classes:
            current = {'fiction': el, 'art': el.get('data-art') or None, 'theme': el.get('data-theme') or 'purple',
                       'focus': el.get('data-focus') or '', 'title': None, 'intro': [], 'sites': [],
                       'chapter': 'chapter' in classes, 'order': len(chapters) + len(zones)}
            (chapters if current['chapter'] else zones).append(current)
        elif el.tag == 'h2' and (current is None or current['title'] is not None):
            # the book's appendix «Apéndice: Créditos de las imágenes» (any appendix label before the name)
            in_credits = norm(el.text_content()).endswith(norm('Créditos de las imágenes'))
            if not in_credits:
                problems.append(f'heading outside a zone: {el.text_content()!r}')
        elif current is None:
            problems.append(f'content before the first zone: <{el.tag}>')
        elif el.tag == 'h2':
            current['title'] = el.text_content().strip()
        elif el.tag == 'section' and 'site' in classes:
            current['sites'].append(el)
        else:
            current['intro'].append(el)
    for z in zones:
        keys = {s.get('data-zone') for s in z['sites']}
        if len(keys) != 1:
            problems.append(f'zone {z["title"]!r}: places from zones {sorted(keys)}')
        z['key'] = z['sites'][0].get('data-zone') if z['sites'] else slugify(z['title'] or 'zona')
        z['url'] = f'zonas/{z["key"]}.html'
    for c in chapters:
        if c['sites']:
            problems.append(f'chapter {c["title"]!r} has places: they belong in a zone')
        c['key'] = slugify(c['title'] or 'capitulo')
        c['url'] = f'capitulos/{c["key"]}.html'
    return zones, chapters, credits


def load_places():
    places = json.loads((BUILD / 'places.json').read_text(encoding='utf-8'))
    return {p['slug']: p for p in places}


def load_photos():
    """Bank photos the book uses (not the kit's art), by id, with the place or zone each is for, the home page's
    photo (HOME_ART), which the book may not use (2026-12-07: the Ávila storm left the book), and the site's own
    photos (`site: true`: one for each place the book shows none of; Jose, 2026-12-09)."""
    bank = {e['id']: e for e in (yaml.safe_load((ROOT / 'art' / 'bank.yaml').read_text(encoding='utf-8')) or [])}
    used = []
    for art_id in [*query('art-use'), HOME_ART, *(i for i, e in bank.items() if e.get('site'))]:
        if art_id not in used:
            used.append(art_id)
    return {i: bank[i] for i in used if i in bank and bank[i].get('source') != 'kit' and (ART / f'{i}.jpg').exists()}


# ---------------------------------------------------------------------------------------------------------------
# Turning export fragments into page HTML

def retag(el, tag, cls=None):
    el.tag = tag
    if cls:
        el.set('class', cls)


def fragment(el):
    return lxml.html.tostring(el, encoding='unicode', method='html')


def intro_html(zone):
    """A zone's introduction or a chapter's text: sidebars get an <h3> title, its own sections (h3, h4 under them
    and h5 under those) a heading one level up and an id for «ver …» links."""
    parts = []
    for el in zone['intro']:
        if el.tag == 'aside':
            for h in el.findall('h4'):
                retag(h, 'h3')
                el.set('id', slugify(h.text_content()))
        elif el.tag in ('h3', 'h4', 'h5'):
            retag(el, {'h3': 'h2', 'h4': 'h3', 'h5': 'h4'}[el.tag])
            el.set('id', slugify(el.text_content()))
        parts.append(fragment(el))
    return '\n'.join(parts)


def site_parts(section):
    """Split a place's <section>: name, subtitle text and the HTML of its text, bars and examples."""
    name = section.find('h3').text_content().strip()
    sub_el = section.find("div[@class='subtitle']")
    subtitle = ' '.join(sub_el.text_content().split()) if sub_el is not None else ''
    body = []
    examples = []
    for el in section:
        cls = el.get('class', '')
        if el.tag == 'h3' or cls == 'subtitle':
            continue
        if el.tag == 'h4' and cls == 'bar':
            retag(el, 'h2', 'bar')
        elif el.tag == 'section' and cls == 'example':
            index = int(el.get('data-index'))
            el.set('id', f'ejemplo-{index + 1}')
            h = el.find('h4')
            retag(h, 'h2', 'example-title')
            examples.append(h.text_content().replace('Ejemplo:', '').strip())
            el.attrib.pop('data-index', None)
        elif el.tag == 'aside':
            for h in el.findall('h4'):
                retag(h, 'h3')
        body.append(fragment(el))
    return name, subtitle, '\n'.join(body), examples


REF = re.compile(r'\bver((?:\s*(?:,|\by\b|\bo\b)?\s*«[^«»<>]+»)+)')
QUOTED = re.compile(r'«([^«»<>]+)»')
SEE = re.compile(r'<em class="see">([^<]+)</em>')


def link_refs(text, targets, root):
    """«ver «Nombre»», and a name the template's #see marks (<em class="see">), → a link to that place, sidebar or
    section, when the name is known."""
    def target(name, whole, wrap):
        key = norm(name)
        if key in targets:
            return wrap(f'<a href="{root}{targets[key]}">{name}</a>')
        problems.append(f'unknown «ver» target: «{name}»')
        return whole

    def one(m):
        return 'ver' + QUOTED.sub(lambda q: target(q.group(1), q.group(0), lambda a: f'«{a}»'), m.group(1))
    text = REF.sub(one, text)
    return SEE.sub(lambda m: target(m.group(1), m.group(0), lambda a: f'<em class="see">{a}</em>'), text)


# ---------------------------------------------------------------------------------------------------------------
# Images and credits

def web_images(ids):
    """Web copies of the prepared bank photos: <id>.jpg (1600 px) and <id>-s.jpg (720 px), in build/site/img/."""
    (OUT / 'img').mkdir(parents=True, exist_ok=True)
    for i in ids:
        src = ART / f'{i}.jpg'
        for suffix, size, quality in (('', 1600, 80), ('-s', 720, 76)):
            dst = OUT / 'img' / f'{i}{suffix}.jpg'
            subprocess.run(['magick', f'jpg:{src}', '-resize', f'{size}x{size}>', '-strip', '-interlace', 'plane',
                            '-quality', str(quality), f'jpg:{dst}'], check=True)


def credit(e):
    """A photo's credit (Jose, 2026-12-09): «title, de author, licence; modificada y publicada bajo la misma licencia»,
    the title linked to its page (Wikimedia Commons). A public-domain or CC0 photo has no licence to keep: only
    «modificada». The same wording in the captions and on the credits page."""
    if e['source'] == 'generated':   # an AI image (Jose, 2026-12-09): said plainly, so no one takes it for a photo
        return 'Imagen generada con IA; no es una fotografía del lugar.'
    title = re.sub(r'\.[A-Za-z]+$', '', re.sub(r'^File:', '', e['file']))
    url = e.get('licence_url') or ''
    free = e['licence'] in ('CC0', 'Public domain')
    lic = ('dominio público' if e['licence'] == 'Public domain' or not url
           else f'<a href="{esc(url)}">{esc(e["licence"])}</a>')
    return (f'<a href="{esc(e["page"])}">{esc(title)}</a>, de {esc(e["author"])}, {lic}; '
            f'modificada{"" if free else " y publicada bajo la misma licencia"}.')


# ---------------------------------------------------------------------------------------------------------------
# Page frame

def anchor_titles(body):
    """Every title of a page can be linked from outside (Jose, 2026-12-07; the look follows drsc-es): the headings
    (h1 to h4), the tables' captions, and the run-in heads that open a paragraph or a list item in a chapter's text
    or a sidebar («La plaza Bolívar.», «Teléfonos.», an elder's name). Not the labels that end in a colon («Cuándo:»,
    «Amenazas Comunes:») or the words a colon defines (the slang), the place pages' fields or the stat blocks' lines:
    they repeat on every entry. Each title gets an id (its own, else that of the section or sidebar it opens or the
    table it names, else its text's slug made unique on the page) and an empty link to it, drawn by style.css as a
    link icon (.anchor) before the title's text (Jose, 2026-12-07: on the left), hanging in the left margin on wide
    screens for the titles in the text's column (.margin, on an .anchored block). The ids already there stay, so the links to them and the «ver …» links keep working."""
    parts = lxml.html.fragments_fromstring(body)
    elements = [x for x in parts if not isinstance(x, str)]
    ids = {el.get('id') for top in elements for el in top.iter() if el.get('id')}

    def new_id(text):
        base = slugify(text) or 'titulo'
        target, n = base, 2
        while target in ids:
            target, n = f'{base}-{n}', n + 1
        ids.add(target)
        return target

    def link(target, text, margin):
        return lxml.html.Element('a', {'class': 'anchor margin' if margin else 'anchor', 'href': f'#{target}',
                                       'title': 'Enlace a este título', 'aria-label': f'Enlace a «{text}»'})

    def first_child(el):
        return next((c for c in el if isinstance(c.tag, str)), None)

    def container(el):
        """The nearest block that says what kind of text this is."""
        for a in el.iterancestors():
            cls = (a.get('class') or '').split()
            if a.tag == 'table' or 'ficha' in cls or 'place-side' in cls or 'sidebar' in cls or 'prose' in cls:
                return a.tag, cls
        return None, []

    def defined(head):
        """A word and its meaning («Arrecho: furioso», «Chévere, fino: bueno»): a colon after the bold words."""
        tail, nxt = head.tail or '', head.getnext()
        while tail.strip() in ('', ',') and nxt is not None and nxt.tag in ('strong', 'b'):
            tail, nxt = nxt.tail or '', nxt.getnext()
        return tail.lstrip().startswith(':')

    def mark(el):
        el.set('class', ' '.join([*(el.get('class') or '').split(), 'anchored']))

    for top in elements:
        if any('anchor' in (a.get('class') or '').split() for a in top.iter('a')):
            continue                                        # done already
        for el in list(top.iter('h1', 'h2', 'h3', 'h4', 'caption', 'p', 'li')):
            if any(a.tag == 'a' for a in el.iterancestors()):
                continue
            tag, cls = container(el)
            if el.tag in ('p', 'li'):
                head = first_child(el)
                if head is None or head.tag not in ('strong', 'b') or (el.text or '').strip():
                    continue
                text = ' '.join(head.text_content().split())
                if not text or text.endswith(':') or len(text) > 80 or 'prose' not in cls and 'sidebar' not in cls \
                        or tag == 'article' or tag == 'table' or defined(head):
                    continue
                target = el.get('id') or new_id(text.rstrip('.'))
                el.set('id', target)
                el.insert(0, link(target, text.rstrip('.'), margin='sidebar' not in cls))
                if 'sidebar' not in cls:
                    mark(el)
                continue
            text = ' '.join(el.text_content().split())
            target = el.get('id')
            parent = el.getparent()
            if el.tag == 'caption':
                target = target or parent.get('id')
                if not target:
                    target = new_id(text)
                    parent.set('id', target)
            elif not target and parent is not None and parent.tag in ('section', 'aside') and parent.get('id') \
                    and first_child(parent) is el:
                target = parent.get('id')
            if not target:
                target = new_id(text)
                el.set('id', target)
            margin = 'prose' in cls and 'sidebar' not in cls and (
                el.tag in ('h3', 'h4') or el.tag == 'h2' and 'bar' not in (el.get('class') or '').split())
            a = link(target, text, margin)
            a.tail, el.text = el.text, None
            el.insert(0, a)
            if margin:
                mark(el)
    return ''.join(x if isinstance(x, str) else fragment(x) for x in parts)


def page(title, body, root, nav_items, current=None, theme='purple', extra_head='', body_class='', scripts=''):
    """A page of the site; nav_items are the chapters and the zones, in book order."""
    body = anchor_titles(body)
    here = ' aria-current="page"'
    nav = ' '.join(f'<a href="{root}{z["url"]}"{here if z["key"] == current else ""}>{esc(z["title"])}</a>'
                   for z in nav_items)
    full_title = SITE_TITLE if title == SITE_TITLE else f'{title} · {SITE_TITLE}'
    return f'''<!DOCTYPE html>
<html lang="es-VE">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(full_title)}</title>
<link rel="stylesheet" href="{root}style.css">
{extra_head}</head>
<body class="theme-{theme} {body_class}">
<header class="top"><a class="brand" href="{root}index.html">{SITE_TITLE}</a>
<nav>{nav} <a class="map-link" href="{root}mapa.html"{here if current == "mapa" else ""}>Mapa</a> <a class="map-link" href="{root}metro.html"{here if current == "metro" else ""}>Metro</a></nav>
</header>
<script src="{root}top.js"></script>
<main>
{body}
</main>
<footer class="bottom">{FAN_NOTE} <a href="{root}creditos.html">Créditos de las imágenes y del mapa</a>.</footer>
{scripts}</body>
</html>
'''


def hero_html(item, photos, root, fiction=''):
    """A zone's or chapter's header: its opener photo, its title and the photo's credit. With the opener's fiction
    (Jose, 2026-12-06: a shorter header) the title goes to the top left and the fiction beside it, both over the photo
    (class «opener», style.css), instead of the title at the foot of a tall photo and the fiction in a band below."""
    photo = photos.get(item['art'])
    focus = item['focus'].split() if item['focus'] else (photo or {}).get('focus') or (0.5, 0.5)
    kind = 'hero opener' if fiction else 'hero'
    return (f'<section class="{kind}" style="background-image:url({root}img/{item["art"]}.jpg);'
            f'background-position:{float(focus[0]) * 100:.0f}% {float(focus[1]) * 100:.0f}%">'
            f'<div class="hero-text"><h1>{esc(item["title"])}</h1>{fiction}</div>'
            + (f'<div class="hero-credit">{credit(photo)}</div>' if photo else '')
            + '</section>')


def map_assets(root):
    return f'<link rel="stylesheet" href="{root}vendor/leaflet/leaflet.css">\n'


def map_scripts(root, config):
    data = json.dumps(config, ensure_ascii=False, separators=(',', ':')).replace('</', '<\\/')
    return (f'<script src="{root}vendor/leaflet/leaflet.js"></script>\n<script>window.CARACAS = {data};</script>\n'
            f'<script src="{root}mapa.js"></script>\n')


def map_config(mode, el, pins, zones):
    return {'mode': mode, 'el': el, 'pins': pins, 'types': PIN_TYPES, 'labels': MAP_LABELS,
            'zones': {z['key']: {'name': z['title'], 'colour': ZONE_COLOURS.get(z['key'], '#777')} for z in zones}}


# ---------------------------------------------------------------------------------------------------------------

def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--serve', action='store_true', help='serve build/site/ on http://localhost:8000 afterwards')
    parser.add_argument('--port', type=int, default=8000)
    args = parser.parse_args()

    if not (BUILD / 'places.json').exists():
        sys.exit('build/places.json is missing: run tools/build.py first')
    doc = export_html()
    zones, chapters, credits_paras = split_zones(doc)
    # the menu in book order: the zones after «El Recorrido», where the book has them
    nav = sorted(chapters + zones, key=lambda item: item['order'])
    places = load_places()
    photos = load_photos()

    if OUT.exists():
        shutil.rmtree(OUT)
    shutil.copytree(STATIC, OUT)

    # every place and «Ejemplo:» pin, and the targets of «ver …» links (paths from the site's root)
    targets, pins, by_slug = {}, [], {}
    for z in zones:
        z['places'] = []
        for section in z['sites']:
            slug = section.get('data-slug')
            data = places.get(slug)
            if data is None:
                problems.append(f'{slug}: not in build/places.json (run tools/build.py)')
                continue
            name, subtitle, body, examples = site_parts(section)
            entry = {'slug': slug, 'name': name, 'subtitle': subtitle, 'body': body, 'zone': z,
                     'data': data, 'examples': examples, 'url': f'lugares/{slug}.html'}
            z['places'].append(entry)
            by_slug[slug] = entry
            targets[norm(name)] = entry['url']
            for k, ex in enumerate(examples):
                targets.setdefault(norm(ex), f'{entry["url"]}#ejemplo-{k + 1}')
        for el in z['intro']:
            if el.tag == 'aside' and el.find('h4') is not None:
                title = el.find('h4').text_content()
                targets[norm(title)] = f'zonas/{z["key"]}.html#{slugify(title)}'
            elif el.tag == 'h3':
                targets[norm(el.text_content())] = f'zonas/{z["key"]}.html#{slugify(el.text_content())}'
    for c in chapters:
        for el in c['intro']:
            if el.tag == 'aside' and el.find('h4') is not None:
                title = el.find('h4').text_content()
                targets[norm(title)] = f'{c["url"]}#{slugify(title)}'
            elif el.tag in ('h3', 'h4', 'h5'):
                targets[norm(el.text_content())] = f'{c["url"]}#{slugify(el.text_content())}'
    for z in zones:
        for p in z['places']:
            d = p['data']
            if d.get('coords'):
                pins.append({'id': p['slug'], 'kind': 'place', 'name': p['name'], 'zone': z['key'], 'type': d['pin'],
                             'lat': d['coords'][0], 'lng': d['coords'][1], 'url': p['url'], 'sub': p['subtitle']})
            for ex in d.get('examples', []):
                if ex.get('coords'):
                    pins.append({'id': f'{p["slug"]}--{ex["index"] + 1}', 'kind': 'example',
                                 'name': text_of(ex['name']), 'zone': z['key'], 'type': ex['pin'], 'lat': ex['coords'][0], 'lng': ex['coords'][1],
                                 'url': f'{p["url"]}#ejemplo-{ex["index"] + 1}', 'parent': p['name']})

    def rel(pin_list, root):
        return [dict(p, url=root + p['url']) for p in pin_list]

    # photos per place and per zone header
    place_photos = {}
    for i, e in photos.items():
        if e.get('for') in by_slug:
            place_photos.setdefault(e['for'], []).append(i)
    zone_photos = {z['key']: [i for i, e in photos.items() if e.get('for') in (f'zone:{z["key"]}', f'mood:{z["key"]}')
                              and i != z['art']] for z in zones}
    shown = {z['art'] for z in nav if z['art'] in photos} | {HOME_ART} & set(photos) | {
        i for ids in [*place_photos.values(), *zone_photos.values()] for i in ids}
    web_images(sorted(shown))

    # chapter pages: the opener's photo, the fiction and the text
    (OUT / 'capitulos').mkdir(exist_ok=True)
    for c in chapters:
        root = '../'
        for attr in ('data-theme', 'data-art', 'data-focus'):
            c['fiction'].attrib.pop(attr, None)
        body = (hero_html(c, photos, root, fragment(c['fiction']))
                + f'<div class="prose">{link_refs(intro_html(c), targets, root)}</div>')
        (OUT / c['url']).write_text(page(c['title'], body, root, nav, current=c['key'], theme=c['theme']),
                                    encoding='utf-8')

    # zone pages
    for z in zones:
        root = '../'
        for attr in ('data-theme', 'data-art', 'data-focus'):
            z['fiction'].attrib.pop(attr, None)
        hero = hero_html(z, photos, root, fragment(z['fiction']))
        cards = []
        for p in z['places']:
            thumb = place_photos.get(p['slug'], [None])[0]
            img = f'<img src="{root}img/{thumb}-s.jpg" alt="" loading="lazy">' if thumb else ''
            cards.append(f'<a class="card" href="{root}{p["url"]}" style="--zone:{ZONE_COLOURS.get(z["key"], "#777")}">'
                         f'{img}<span class="card-body"><span class="card-title">{esc(p["name"])}</span>'
                         f'<span class="card-sub">{esc(p["subtitle"])}</span></span></a>')
        zone_pins = [p for p in pins if p['zone'] == z['key']]
        body = (hero
                + f'<div class="prose">{link_refs(intro_html(z), targets, root)}</div>'
                + ''.join(f'<figure class="photo wide"><img src="{root}img/{i}.jpg" alt="" loading="lazy">'
                          f'<figcaption>{credit(photos[i])}</figcaption></figure>'
                          for i in zone_photos[z['key']])
                + f'<h2>Lugares</h2><div id="zone-map" class="zone-map"></div>'
                + f'<p class="map-note">{esc(MAP_LABELS["note"])} '
                + f'<a href="{root}mapa.html">Mapa de toda la ciudad</a>.</p>'
                + f'<div class="cards">{"".join(cards)}</div>')
        (OUT / 'zonas').mkdir(exist_ok=True)
        (OUT / 'zonas' / f'{z["key"]}.html').write_text(page(
            z['title'], body, root, nav, current=z['key'], theme=z['theme'], extra_head=map_assets(root),
            scripts=map_scripts(root, map_config('zone', 'zone-map', rel(zone_pins, root), zones))), encoding='utf-8')

    # place pages
    (OUT / 'lugares').mkdir(exist_ok=True)
    for z in zones:
        for n, p in enumerate(z['places']):
            root = '../'
            figs = ''.join(
                f'<figure class="photo"><img src="{root}img/{i}.jpg" alt="{esc(p["name"])}">'
                f'<figcaption>{credit(photos[i])}</figcaption></figure>'
                for i in place_photos.get(p['slug'], []))
            place_pins = [q for q in pins if q['id'] == p['slug'] or q['id'].startswith(p['slug'] + '--')]
            side = figs + ('<div id="place-map" class="mini-map"></div>'
                           f'<p class="map-note">{esc(MAP_LABELS["note"])}</p>' if place_pins else '')
            if p['examples']:
                side += ('<p class="map-note"><strong>Ejemplos:</strong></p><ul class="examples-list">'
                         + ''.join(f'<li><a href="#ejemplo-{k + 1}">{esc(e)}</a></li>'
                                   for k, e in enumerate(p['examples']))
                         + '</ul>')
            prev = z['places'][n - 1] if n > 0 else None
            nxt = z['places'][n + 1] if n + 1 < len(z['places']) else None
            pager = ('<nav class="pager">'
                     + (f'<a href="{root}{prev["url"]}">← {esc(prev["name"])}</a>' if prev else '<span></span>')
                     + (f'<a href="{root}{nxt["url"]}">{esc(nxt["name"])} →</a>' if nxt else '<span></span>')
                     + '</nav>')
            body = (f'<p class="breadcrumb"><a href="{root}index.html">Inicio</a> › '
                    f'<a href="{root}zonas/{z["key"]}.html">{esc(z["title"])}</a></p>'
                    f'<h1>{esc(p["name"])}</h1><p class="subtitle">{esc(p["subtitle"])}</p>'
                    f'<div class="place"><article class="prose">{link_refs(p["body"], targets, root)}{pager}</article>'
                    f'<aside class="place-side">{side}</aside></div>')
            scripts = (map_scripts(root, map_config('place', 'place-map', rel(place_pins, root), zones))
                       if place_pins else '')
            (OUT / p['url']).write_text(page(p['name'], body, root, nav, current=z['key'], theme=z['theme'],
                                             extra_head=map_assets(root) if place_pins else '', scripts=scripts),
                                        encoding='utf-8')

    # home page
    cards = []
    for z in zones:
        first = next((el for el in z['intro'] if el.tag == 'p'), None)
        words = first.text_content().split() if first is not None else []
        teaser = ' '.join(words[:30]) + ('…' if len(words) > 30 else '')
        img = f'<img src="img/{z["art"]}-s.jpg" alt="" loading="lazy">' if z['art'] in photos else ''
        colour = ZONE_COLOURS.get(z['key'], '#777')
        cards.append(f'<a class="card" href="zonas/{z["key"]}.html" style="--zone:{colour}">'
                     f'{img}<span class="card-body"><span class="card-title">{esc(z["title"])}</span>'
                     f'<span class="card-sub">{esc(teaser)}</span>'
                     f'<span class="card-count">{len(z["places"])} lugares</span></span></a>')
    chapter_cards = []
    for c in chapters:
        first = next((el for el in c['intro'] if el.tag == 'p'), None)
        words = first.text_content().split() if first is not None else []
        teaser = ' '.join(words[:30]) + ('…' if len(words) > 30 else '')
        img = f'<img src="img/{c["art"]}-s.jpg" alt="" loading="lazy">' if c['art'] in photos else ''
        chapter_cards.append(f'<a class="card" href="{c["url"]}">{img}<span class="card-body">'
                             f'<span class="card-title">{esc(c["title"])}</span>'
                             f'<span class="card-sub">{esc(teaser)}</span></span></a>')
    home_photo = photos.get(HOME_ART)
    body = (f'<section class="hero" style="background-image:url(img/{HOME_ART}.jpg)"><div class="hero-text">'
            f'<h1>{SITE_TITLE}</h1><p class="tagline">{esc(TAGLINE)}</p></div>'
            + (f'<div class="hero-credit">{credit(home_photo)}</div>' if home_photo else '')
            + f'</section><div class="prose"><p style="margin-top:1.6rem">{esc(HOME_INTRO)}</p>'
            f'<p><a href="mapa.html"><strong>Ver todos los lugares en el mapa →</strong></a></p></div>'
            + (f'<h2>Capítulos</h2><div class="cards">{"".join(chapter_cards)}</div>' if chapter_cards else '')
            + f'<h2>Las zonas</h2><div class="cards">{"".join(cards)}</div>')
    (OUT / 'index.html').write_text(page(SITE_TITLE, body, '', nav), encoding='utf-8')

    # city map
    body = '<div id="city-map"></div>'
    (OUT / 'mapa.html').write_text(page('Mapa', body, '', nav, current='mapa', body_class='map-page',
                                        extra_head=map_assets(''),
                                        scripts=map_scripts('', map_config('city', 'city-map', pins, zones))),
                                   encoding='utf-8')

    # the Metro in 2010: the book's schematic and its text
    svg, text = metro()
    shutil.copy(svg, OUT / 'metro.svg')
    body = (f'<h1 style="margin-top:1.4rem">El Metro en 2010</h1>'
            f'<figure class="metro"><a href="metro.svg"><img src="metro.svg" alt="Plano esquemático del Metro de '
            f'Caracas en 2010: las líneas 1 a 4, el Metro de Los Teques, el Metrocable de San Agustín y el tren a '
            f'los Valles del Tuy"></a></figure><div class="prose">{text}</div>')
    (OUT / 'metro.html').write_text(page('El Metro en 2010', body, '', nav, current='metro'), encoding='utf-8')

    # credits: the book's introduction to its credits page, every photo shown, then the map, Leaflet and the font
    items = ''.join(f'<li>{credit(photos[i])} <span class="map-note">({esc(where)})</span></li>'
                    for i, where in credit_places(sorted(shown), zones, chapters, place_photos, zone_photos,
                                                  by_slug))
    intro = ''.join(fragment(p) for p in credits_paras).replace('de este libro', 'de este sitio')
    body = (f'<h1 style="margin-top:1.4rem">Créditos</h1><div class="prose credits"><h2>Imágenes</h2>{intro}'
            f'<ul>{items}</ul><h2>Mapa</h2><p>Datos del mapa: © colaboradores de '
            f'<a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>; los estilos «Oscuro» y «Claro» '
            f'son los mapas de OpenStreetMap (el oscuro, con los colores invertidos). Estilo «Relieve»: '
            f'<a href="https://opentopomap.org">OpenTopoMap</a> (CC-BY-SA), con datos de OpenStreetMap y SRTM. '
            f'Mapas hechos con '
            f'<a href="https://leafletjs.com">Leaflet</a> (licencia BSD de 2 cláusulas).</p>'
            f'<h2>Tipografía</h2><p>Títulos en Londrina Solid, de Marcelo Magalhães, bajo la '
            f'<a href="fonts/OFL.txt">SIL Open Font License 1.1</a>.</p></div>')
    (OUT / 'creditos.html').write_text(page('Créditos', body, '', nav), encoding='utf-8')

    check_links()
    n_pages = len(list(OUT.rglob('*.html')))
    print(f'build/site/: {n_pages} pages, {len(zones)} zones, {sum(len(z["places"]) for z in zones)} places, '
          f'{len(pins)} pins, {len(shown)} photos')
    for p in dict.fromkeys(problems):
        print(f'AVISO: {p}', file=sys.stderr)
    if args.serve:
        handler = partial(http.server.SimpleHTTPRequestHandler, directory=str(OUT))
        print(f'http://localhost:{args.port}/  (Ctrl+C to stop)')
        http.server.ThreadingHTTPServer(('127.0.0.1', args.port), handler).serve_forever()


def credit_places(ids, zones, chapters, place_photos, zone_photos, by_slug):
    """(photo id, where the site shows it) for the credits list."""
    where = {}
    for c in chapters:
        if c['art']:
            where.setdefault(c['art'], []).append(f'capítulo «{c["title"]}»')
    for z in zones:
        if z['art']:
            where.setdefault(z['art'], []).append(f'zona {z["title"]}')
    where.setdefault(HOME_ART, []).append('portada')
    for z in zones:
        for i in zone_photos[z['key']]:
            where.setdefault(i, []).append(f'zona {z["title"]}')
    for slug, photo_ids in place_photos.items():
        for i in photo_ids:
            where.setdefault(i, []).append(by_slug[slug]['name'])
    return [(i, ', '.join(where.get(i, []))) for i in ids]


def check_links():
    """Every internal link and image points to a file of the site, and every #anchor to an id on its page."""
    ids = {}
    for f in OUT.rglob('*.html'):
        ids[f] = set(re.findall(r'\sid="([^"]+)"', f.read_text(encoding='utf-8')))
    for f in OUT.rglob('*.html'):
        text = f.read_text(encoding='utf-8')
        for ref in re.findall(r'(?:href|src)="([^"]+)"', text) + re.findall(r'url\(([^)]+)\)', text):
            if re.match(r'[a-z]+:', ref) or ref.startswith('#') and not ref[1:]:
                continue
            path, _, anchor = ref.partition('#')
            target = (f.parent / path).resolve() if path else f
            if not target.exists():
                problems.append(f'{f.relative_to(OUT)}: broken link {ref}')
            elif anchor and target.suffix == '.html' and anchor not in ids.get(target, set()):
                problems.append(f'{f.relative_to(OUT)}: missing anchor {ref}')


if __name__ == '__main__':
    main()
