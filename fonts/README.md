# fonts: the proof's open fonts

Without the kit, `tools/build.py` makes a proof (`dist/Caracas_2010_ES-prueba.pdf`) with these fonts in place of the
kit's. The stand-ins are the ones curseborne-es chose and Jose approved on 2026-11-06 for the Spanish Core
(`../curseborne-es/docs/notes/layout-fonts.md`, files in `../curseborne-es/shared/fonts/`):

| Kit font | Used for | Stand-in | Files | Licence |
|---|---|---|---|---|
| Times New Roman | body text, sidebars, field bars | Tinos | `Tinos-Regular.ttf`, `Tinos-Bold.ttf`, `Tinos-Italic.ttf` | SIL OFL 1.1 (`OFL.txt`) |
| Veteran Typewriter | folios | Special Elite | `special-elite-400.ttf` | Apache 2.0 (`LICENSE-Apache-2.0.txt`) |
| CRUMPLED | chapter names, cover title | Oswald SemiBold | `oswald-600.ttf` | SIL OFL 1.1 (`OFL.txt`) |

- **Tinos** has Times New Roman's metrics, so every line and page of the proof breaks as in the real book (tested
  2026-12-07 on all 204 pages: the same lines, outline, index and page map; only the faint oversized chapter names
  on two openers, cut by the page edge, show more or less of themselves). These are the full files from Google
  Fonts (version 1.340, `google/fonts/ofl/tinos`): curseborne-es's copies are the same version cut to Latin by
  @fontsource, and this book also needs «ș» (Maramureș) and Cyrillic (a photographer's name in the image credits).
  Only regular, bold and italic, as in the kit, so nothing picks a bold italic the book doesn't have.
- **Special Elite** and **Oswald SemiBold** are curseborne-es's files as downloaded: the folios and the chapter names
  sit at fixed places, so they change only the look.
- Headings use Londrina Solid Black (`site/fonts/`) in both builds.
