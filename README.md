# Caracas 2010

A Spanish city setting for the *Curseborne* RPG: Caracas and the coast (La Guaira, Maiquetía) in 2010, in a dark
Latin American gothic key with Curseborne's hope. Unofficial fan work; a later English edition is meant for the
Storypath Nexus community content program.

One source, three outputs:

| Output | From | Status |
|---|---|---|
| Book PDF (`dist/Caracas_2010_ES.pdf`) | `book/*.typ`, laid out to match the community kit's look | template and a sample chapter |
| Website (https://jabelardo.github.io/curseborne-caracas-2010/) | the same `.typ` through Typst's HTML export, with a map of the places | published on GitHub Pages |
| Foundry VTT module | the same `.typ`: journals per place, and pins for the osm-world-map module | planned |

## Setup

Not in git, put in place by hand:

- `kit/`: Onyx Path's Storypath Nexus community content kit, arranged as `kit/Curseborne_CommunityContent_Interior.pdf`,
  `kit/layout-templates/{interior,cover}/` (the InDesign packages with `Document fonts/` and `Links/`) and
  `kit/art-pack-1/`. The book's fonts and background art come from here.
- `sources/`: the source books (`sources/pdf/`), their extracted text and our notes on them.

Tools:

- Typst 0.15.1 (the build warns on other versions);
- ImageMagick (`magick`), to convert the kit's TIFF art and to give the photos their painterly filter;
- PyYAML, for the image bank (`art/bank.yaml`); lxml, for the website;
- Python 3; the Core page table, the alphabetical index and the kit's page layers (`prepare_kit.py`: the cover's
  torn corners, the credits page's background) need PyMuPDF (and PyYAML), the maps numpy and Pillow, all taken from
  `../curseborne-es/.venv`;
- `../curseborne-es/dist/Curseborne_Libro_de_Reglas_ES.pdf`, the Spanish Core the book cites.

## Build

```sh
python3 tools/build.py
```

It converts the kit art to `build/kit/` (with two layers rendered from the kit's PDFs for the first two pages: the
cover template's dark torn corners and the credits page's background), prepares the image bank's art in `build/art/` (see Art), writes
`build/core-pages.json` (printed page of every Core label), draws the appendix maps' base layers in `build/maps/`
(`tools/maps.py`: OpenStreetMap data through the Overpass API and SRTM terrain tiles, downloaded once into
`build/osm/` and `build/dem/`), compiles the book to `dist/`, writes the alphabetical index's entries to
`build/index.json` (`tools/book_index.py`, from `book/index.yaml` and the PDF) and compiles once more if they changed,
and extracts every place's data to `build/places.json` and `build/osm-world-map-pins.json` (pins in the format
osm-world-map imports).

## Art

`art/bank.yaml` is the image bank: photos from Wikimedia Commons (CC0, public domain, CC BY or CC BY-SA only) and
illustrations from the kit's art pack, each with its author, licence, source and the place it is for. The bank also
keeps vetted alternates; only the entries the chapters use are prepared.

- `tools/art_bank.py` downloads each new photo once into `build/art-src/` (the original file from Wikimedia's CDN,
  after checking its licence again), gives it a light painterly filter and saves it in `build/art/`. The filter is
  a Kuwahara smoothing (radius 5 at 2200 px; `paint:` per photo; `long_side:` keeps more pixels for a photo that
  needs them, the cover, with the radius scaled to match), one light oil-paint pass, the photo's own
  brightness, contrast and saturation given back, a faint canvas grain and a barely visible vignette. Photos marked
  `opener: true` also get a darkened copy for white text. Its requests give Wikimedia the project's site as contact,
  which lets the downloads go faster (`WIKIMEDIA_CONTACT` overrides it).
- The template places art only in the layouts the kit's guide shows (`Curseborne_CommunityContent_Interior.pdf`):
  `zone-opener(art: …)` and `chapter-opener(art: …)` (page 4, art behind the vertical title), `#art-page(id)[text]` (page 5, full-page art with
  a short centred text; never inside a section, where it would cut the text with a whole page, so not used at
  present), `#art-top` (page 7, top half, torn bottom edge), `#art-bottom` (page 8, bottom half, torn
  top edge, over the folio) and `#art-side` (page 12, a full-height panel on the outer side, torn inner edge). The
  torn edges are the kit's own, measured into `build/kit/tear.json`. `#art-side` takes the next column when the
  current one has text: call it in the column before an outer one (a red box shows if it lands on an inner one).
  A frame may be shorter than the kit's to end a chapter on a full page. A chapter that adds pages before
  those panels must add an even number, or they change sides.

The chapter openers (`chapter-opener`) take two pages, the kit's spread: the vertical title on a left page (with a
blank dark page before it when needed, through `pagebreak(to: "even")`, and no folio on it) and the fiction on the
right. A chapter that ends on a left page can fill that blank right page with a full-page photo (`#art-page`, as
«Personas y amenazas» does). The zones open on one page (`zone-opener`). The
vertical title (`_opener-band`) is laid out as on the kit's page 4 and the Compact Edition's openers: it reads
downwards from the top of the outer edge, the number above the name, over a faint copy of the name half as large
again; a name broken with `\` stacks its lines inwards. On a right page (zone openers) it is mirrored.
- `#cover(id)[title]` and `#credits-page(…)` (in `chapters/portada.typ`, book only) are the book's first two pages.
  The cover follows the front of the kit's cover template: a bank photo over the whole page under the template's dark
  torn corners, the Curseborne logo, the title in CRUMPLED and the Storypath Nexus logo the kit asks for. The credits
  page follows the kit's (interior page 2): its background, the credits, the Core's cover with «Requiere el uso del
  Libro de Reglas de Curseborne», and the legal text beside the Onyx Path and Storypath Ultra logos, at the kit's
  measures.
- `#table-of-contents()` (in `chapters/indice.typ`, book only) writes «Índice», pages 3–5, after the credits: three
  columns on the dark background, chapters from the openers' `<toc-chapter>` markers, zones from `<toc-zone>`, then
  the headings (places, «Ejemplo» sites, sections), each line linked to its page.
- `#alphabetical-index()` (in `chapters/99-indice-alfabetico.typ`, book only) sets «Índice alfabético», the book's
  last pages, after the appendices, in three columns from `build/index.json`. Every place, «Ejemplo» site and zone
  is an entry by itself; `book/index.yaml` lists the rest (people, Families, roscas, espantos, topics) with the
  heading or sidebar of its main section (pages in bold) and a pattern for the name, whose pages
  `tools/book_index.py` finds in the PDF's text. Finding them in the PDF rather than marking them in Typst keeps the
  layout as it is: markers before the words re-broke paragraphs (most likely by splitting the kerning between a space
  and the word).
- The appendix «Apéndice: Mapas» (`chapters/97-mapas.typ`, book only): the region, the valley across a spread, El
  Centro larger, and a schematic of the Metro in 2010. `#map-canvas(name)` sets a map's base layers
  (`build/maps/<name>.jpg` under `<name>.svg`) with its names from `book/maps.yaml`, the frame of the larger map
  inside it and a numbered pin for every place with coordinates (book order, zone colour, linked to the place);
  `#map-key` lists them with their pages, `#map-spread` splits a map across two pages, `#metro-map()` draws
  `book/metro-2010.yaml`.
- `#art-credits()` writes the appendix «Apéndice: Créditos de las imágenes», after the maps, from the bank, in page
  order, with what each licence asks for; the maps' sources are credited above the list.

## Website

```sh
python3 tools/website.py           # after tools/build.py
python3 tools/website.py --serve   # and serve it on http://localhost:8000
```

`tools/website.py` exports `book/book.typ` to HTML with Typst (`build/book.html`) and cuts the export into a
static site in `build/site/`:

- a home page with the chapters and the zones;
- a page per chapter: its opener photo and fiction (one short header: the title at the top left and the fiction
  beside it, over the photo), and its text with its sidebars;
- a page per zone: the same header, its introduction and sidebars, a map of its places, and a card
  for each place;
- a page per place: its text, field bars and «Ejemplo:» sites, with its photos, a small map and links to the
  previous and next place of the zone;
- a city map with every place, filters by zone and type, and the «Ejemplo:» sites from zoom 14;
- a credits page: the photos the site shows (only those the book uses, never the kit's art), the maps, Leaflet and
  the font.

«ver «X»» in the text becomes a link when X is a place, an «Ejemplo:» site, a sidebar, a zone section or a chapter
section; the script warns (AVISO) about names it can't find, and about broken links or anchors.

In the HTML export the template marks what the site needs: `<blockquote class="fiction chapter">` (chapter
openers), `<blockquote class="fiction">` (zone openers),
`<section class="site">` (places, with `data-slug` and `data-zone`), `<section class="example">`, `<aside
class="sidebar">`, `<h4 class="bar">`, `<div class="ficha">` (an adversary's stat block, `#ficha[…]`), `<table
class="roll">` (a table to roll on, `#roll-table(…)`; with `calendar` for a month of «Un año de historias»,
`#calendar-month(…)`) and `<em class="see">` (a name `#see[…]` marks, linked like «ver «…»»). Those
branches sit in `context if target() == "html" {…}`; the PDF doesn't change.

Static files are in `site/`: `style.css`, `top.js` (the top bar, which stays at the top while the page scrolls: it
gives the CSS the bar's height for anchors and the place pages' side column, and on phones, where the menu is one
line that scrolls sideways, brings the current page's link into view), `mapa.js` (the maps), Leaflet 1.9.4 and
Londrina Solid Black, each with its licence. The maps use tiles that need no key: OpenStreetMap's («Claro», the
default; also as «Oscuro», under a CSS filter) and OpenTopoMap («Relieve»). OpenStreetMap's tiles refuse pages
opened as files, so look at the site through `--serve`. `mapa.html?base=Claro` opens the city map in a given style.

To publish it on GitHub Pages (https://jabelardo.github.io/curseborne-caracas-2010/):

```sh
python3 tools/publish_site.py      # after tools/website.py
```

It commits `build/site/` to the `gh-pages` branch, which GitHub Pages serves, and pushes that branch; the main
checkout isn't touched. The site can't be built on GitHub, because it needs `kit/`, the Spanish Core PDF and the
photos' downloads. Commit the sources first, so that the `gh-pages` commit names the commit it was built from.

## Layout

```
book/            template.typ (the kit look), book.typ (main file), chapters/*.typ (the text, in Spanish; portada.typ
                 the cover and the credits page),
                 index.yaml (the alphabetical index's entries), maps.yaml and metro-2010.yaml (the maps)
tools/           build.py, prepare_kit.py, art_bank.py, core_pages.py, maps.py, book_index.py, website.py,
                 publish_site.py
site/            the website's static files (style, map script, Leaflet, font)
art/             bank.yaml (the image bank)
notes/           plan and decisions, kit notes, existing canon, Caracas facts to verify
kit/, sources/   git-ignored (see Setup); build/, dist/ generated
```

Rules for contributors (human or AI): `AGENTS.md`.
