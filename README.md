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
- ImageMagick (`magick`), to convert the kit's TIFF art;
- Python 3; the Core page table needs PyMuPDF, taken from `../curseborne-es/.venv`;
- `../curseborne-es/dist/Curseborne_Libro_de_Reglas_ES.pdf`, the Spanish Core the book cites.

## Build

```sh
python3 tools/build.py
```

It converts the kit art to `build/kit/`, writes `build/core-pages.json` (printed page of every Core label), compiles
the book to `dist/`, and extracts every place's data to `build/places.json` and `build/osm-world-map-pins.json` (pins
in the format osm-world-map imports).

## Layout

```
book/            template.typ (the kit look), book.typ (main file), chapters/*.typ (the text, in Spanish)
tools/           build.py, prepare_kit.py, core_pages.py
notes/           plan and decisions, kit notes, existing canon, Caracas facts to verify
kit/, sources/   git-ignored (see Setup); build/, dist/ generated
```

Rules for contributors (human or AI): `AGENTS.md`.
