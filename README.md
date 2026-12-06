# Caracas 2010

A Spanish city setting for the *Curseborne* RPG: Caracas and the coast (La Guaira, Maiquetía) in 2010, in a dark
Latin American gothic key with Curseborne's hope. Unofficial fan work; a later English edition is meant for the
Storypath Nexus community content program.

One source, three outputs:

| Output | From | Status |
|---|---|---|
| Book PDF (`dist/Caracas_2010_ES.pdf`) | `book/*.typ`, laid out to match the community kit's look | template and a sample chapter |
| Website | the same `.typ` through Typst's HTML export, with a map of the places | planned |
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
- PyYAML, for the image bank (`art/bank.yaml`);
- Python 3; the Core page table needs PyMuPDF, taken from `../curseborne-es/.venv`;
- `../curseborne-es/dist/Curseborne_Libro_de_Reglas_ES.pdf`, the Spanish Core the book cites.

## Build

```sh
python3 tools/build.py
```

It converts the kit art to `build/kit/`, prepares the image bank's art in `build/art/` (see Art), writes
`build/core-pages.json` (printed page of every Core label), compiles
the book to `dist/`, and extracts every place's data to `build/places.json` and `build/osm-world-map-pins.json` (pins
in the format osm-world-map imports).

## Art

`art/bank.yaml` is the image bank: photos from Wikimedia Commons (CC0, public domain, CC BY or CC BY-SA only) and
illustrations from the kit's art pack, each with its author, licence, source and the place it is for. The bank also
keeps vetted alternates; only the entries the chapters use are prepared.

- `tools/art_bank.py` downloads each new photo once into `build/art-src/` (the original file from Wikimedia's CDN,
  after checking its licence again), gives it a light painterly filter and saves it in `build/art/`. The filter is
  a Kuwahara smoothing (radius 5 at 2200 px; `paint:` per photo), one light oil-paint pass, the photo's own
  brightness, contrast and saturation given back, a faint canvas grain and a barely visible vignette. Photos marked
  `opener: true` also get a darkened copy for white text. Its requests give Wikimedia the project's site as contact,
  which lets the downloads go faster (`WIKIMEDIA_CONTACT` overrides it).
- The template places art only in the layouts the kit's guide shows (`Curseborne_CommunityContent_Interior.pdf`):
  `zone-opener(art: …)` (page 4, art behind the vertical title), `#art-page(id)[text]` (page 5, full-page art with
  a short centred text; never inside a section, where it would cut the text with a whole page, so not used at
  present), `#art-top` (page 7, top half, torn bottom edge), `#art-bottom` (page 8, bottom half, torn
  top edge, over the folio) and `#art-side` (page 12, a full-height panel on the outer side, torn inner edge). The
  torn edges are the kit's own, measured into `build/kit/tear.json`. `#art-side` takes the next column when the
  current one has text: call it in the column before an outer one (a red box shows if it lands on an inner one).
  A frame may be shorter than the kit's to end a chapter on a full page.
- `#art-credits()` writes the «Créditos de las imágenes» page from the bank, in page order, with what each licence
  asks for.

## Layout

```
book/            template.typ (the kit look), book.typ (main file), chapters/*.typ (the text, in Spanish)
tools/           build.py, prepare_kit.py, art_bank.py, core_pages.py
art/             bank.yaml (the image bank)
notes/           plan and decisions, kit notes, existing canon, Caracas facts to verify
kit/, sources/   git-ignored (see Setup); build/, dist/ generated
```

Rules for contributors (human or AI): `AGENTS.md`.
