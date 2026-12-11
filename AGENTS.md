# AGENTS.md: guide for AI agents working in this repository

You are helping **Jose** (owner; Spanish translator of *Curseborne*) build **Caracas 2010**, a Spanish city setting for
the Curseborne RPG: Caracas plus the coast (La Guaira, Maiquetía: estado Vargas in 2010). Read `README.md` for setup
and build, and `notes/plan.md` for the plan and every decision taken so far. This file holds the rules.

Jose writes to you in English. The setting's text is **Spanish**; everything else (code, comments, file names, data
keys, these docs, commit messages) is **English**.

## 1. Ground rules (from Jose; don't break them)

1. **Never commit or publish `sources/` or `kit/`** (both git-ignored). `sources/` holds copyrighted books, their
   extracted text and our notes on them; `kit/` is Onyx Path's Storypath Nexus community content kit. `build/` holds
   art converted from the kit: never commit it either.
2. **The `.typ` files are the source** of all three outputs (Jose, 2026-12-06): the book PDF, the website and the
   Foundry module are generated from `book/`. Jose edits them by hand: check `git status` / `git diff` before touching
   one, and never regenerate over his edits.
3. **Don't change Jose's wording on your own.** Text Claude writes is a draft until Jose approves it; list it in
   `CHANGELOG.md` under «Written by Claude».
4. **Commit or push only when Jose asks.** Never add «Co-Authored-By: Claude» or any Claude attribution line.
   Don't create a remote repository: Jose creates repositories himself.
5. **Real world, 2010:** the setting covers the **whole year 2010**. Use real places and institutions (El Helicoide,
   SEBIN, the Metro, colectivos, the government), but **never the name of a real, known living or recent person**
   («el presidente», «el alcalde metropolitano»). Historical figures are fine (Bolívar, Reverón, José Gregorio
   Hernández). One exception (Jose, 2026-12-07): the calendar in «Historias» records the death of Carlos Andrés
   Pérez (25 December 2010). Well-known people who have since died may be named when they are not tied to
   polarising subjects such as the country's politics (Jose, 2026-12-07): artists, writers, scientists, sportsmen
   (Cruz-Diez, García Márquez, Tobías Lasser, Foreman). Former presidents who had died by the end of 2010 may be
   named too (Jose, 2026-12-07: Caldera, Carlos Andrés Pérez, Herrera Campins). Check every fact marked *(verify)* in
   `notes/caracas-2010-candidates.md` before it goes into the book, and tell Jose what is invented.
6. **Sources are inspiration, not text:**
   - *Damnation City* (Vampire: The Requiem) ch. 6: its district structure, themes and hooks only. No Vampire
     terms, no Newcastle names, no copied text.
   - *Curseborne Covenant* is an unpublished draft: nothing from it may appear in anything public before it is
     released: no names, terms, text, formats or tables, and no mention of it as a source in the book, the site, the
     CHANGELOG or the notes. Chapter four («Territorios de los Malditos») takes only general ideas, in our own
     words, and its territory blocks may follow the draft's rules so they play correctly, never copying or citing
     them (Jose, 2026-12-06). Keep any comparison in `sources/notes/`.
   - Jose's friend's blog post (`sources/notes/friend-ciudad-de-los-condenados.md`): inspiration only.
   - *Venezuela Nocturno*, a fan supplement for Vampire: The Masquerade set in 1999
     (`sources/notes/venezuela-nocturno.md`): loose inspiration about Venezuela and its themes. Don't copy its
     NPCs, slang mappings or Vampire history, its real politicians, or its indigenous gods turned into monsters.
7. **Canon:** the setting agrees with the Personajes book (`../curseborne-es/books/personajes/`) and the Caracas
   adventures (`../curseborne-fvtt-adventures/`); inventory in `notes/existing-canon.md`.
   - Their Families, elders and NPCs may appear in the book.
   - The player characters never appear.
   - **Landmarks always get their full entry, plots included,** even when a character's story uses them (Jose,
     2026-12-06): this book is the generic reference and matters more than the character book. Keep the canon
     facts true (don Severo on floor 40 of the Torre Este, the 2004 fire…) and don't copy a story's plot. The
     list of places stories use (§6.1 of the inventory) says what must stay true, not what to skip.
   - Don't repeat a used plot shape: the missing young socialite after a Las Mercedes party has already been used twice.
8. **Rules terms** come from the Spanish Libro de Reglas (`../curseborne-es/books/core/`) and its glossary
   (`../curseborne-es/translation/glossary/curseborne_glossary.tsv`). Page references go to the Spanish Core with
   `#lr(<label>)`. A later English edition, with English Core references, is the one to be published on DriveThruRPG.
9. **Spanish style:** Caracas Spanish (ustedes, never vosotros; Venezuelan words where natural), the Core's
   capitalisation of game terms (Malditos, Linaje, Familia, Círculo, Afuera…).
   Write it as a native speaker would: negatives agree («sin que nadie lo sepa», never «sin que alguien lo sepa»;
   Jose, 2026-12-06).

## 2. Layout rules

- **The look:** the community kit's look (`notes/community-kit.md`, reference `kit/Curseborne_CommunityContent_Interior.pdf`).
  - Pages are 603 × 783 pt, with two columns of 243.75 pt.
  - Body text is Times New Roman 10/12.
  - Headings use Londrina Solid Black, the website's font (`site/fonts`, OFL), in place of the kit's Dead Font
    Walking.
  - Chapter titles use CRUMPLED.
  - Folios use Veteran Typewriter.
- **Dead Font Walking has no Spanish letters** (no Á É Í Ó Ú Ü Ñ ¿ ¡ « »), so neither the book nor the site uses it
  (Jose, 2026-12-06). Set heading text through `heading-text()`, which picks the font and upper-cases. Drawing the
  missing marks was tried and dropped: a title copied from the PDF lost its accents («ALEMA/N»).
- **Titles never split a word across lines** (Jose): `heading-text()`, the field bars, sidebar titles and the
  chapter name set `hyphenate: false`; the body text is hyphenated.
- **Every place of the gazetteer is a `#site(...)` call.** Its data are arguments:
  - name, slug, zone, parish, `kind` (a few words of our own on what the place is in 2010), coordinates, pin type;
  - «Carácter» (Esperanza and Herida), «Los Malditos aquí»;
  - Amenazas Comunes, Maldiciones Comunes, Complicaciones, Mejoras, Ganchos;
  - «Ejemplo:» sites, each with an optional map pin.

  The text is its body. Tools read the data with `typst eval`, so keep it valid. The subtitle shows `kind` and the parish.
  No Core place type and no Core page there (Jose: the Core types fit Caracas badly).
- **Page references:** few (Jose, 2026-12-06). Cite the Core with `#lr(<label>)` only where a reader has to look
  something specific up, such as an adversary's stat block; never for the game's widespread concepts (Lineages,
  Families, liminalities, curses, the Afuera). The subtitles of places carry none.
  Cross-references within the book are written «(ver «Nombre»)»; the PDF prints them as «(pág. N)», linked
  (`page-refs`, Jose, 2026-12-11), and the site as named links. Use a name the site knows (a place, an «Ejemplo:»
  site, a heading or a sidebar title): an unknown one prints in red with «??».
- **Page-only adjustments go inside `book-only()`**, such as breaks, sizes and placed art, so the HTML export (site,
  Foundry) skips them.
- **HTML branches:** what the website needs from the template goes in `context if target() == "html" {…} else
  {…}`. Name `html.elem` only inside that branch (the `html` module doesn't exist in the PDF build). After a
  template change, render the PDF before and after (`pdftoppm -r 30`) and check that no page differs.
- **The website is public** on GitHub Pages (https://jabelardo.github.io/curseborne-caracas-2010/), served from the `gh-pages`
  branch (Jose, 2026-12-06). Republish only when Jose asks: `tools/website.py`, then `tools/publish_site.py`, or
  Jose runs the workflow «Publish the website» (`.github/workflows/site.yml`, by hand only), which builds it on
  GitHub from `main`, without the kit: the site needs none of it. The public-repo rules apply to it: no kit art, no
  local paths, no private details.
- **Chapter themes:** a page's background reads the theme state at the start of the page, so a theme change must
  come before its page break (`chapter-opener` and `zone-opener` do this).
- **Openers:** the Recorrido zones use `zone-opener` (one dark page with the title band and the fiction, on
  whichever side comes next; Jose: no more separation pages than that). `chapter-opener` (left page plus a
  fiction page) is for the real chapters.
- **Chapters and their order** (Jose, 2026-12-06): one «Introducción» (`11-introduccion.typ`); two «Bienvenidos a
  Caracas» (`10-caracas-2010.typ`, parts «Caracas, 2010» and «La Caracas de los Malditos»); three «El Recorrido»
  (`00-recorrido.typ`, then the eight zone files); four «Territorios de los Malditos» (`15-territorios.typ`); five
  «Personas y amenazas» (`12-personas.typ`); six «Historias» (`13-historias.typ`); the credits. The file numbers are
  historical: `book/book.typ` sets the order. One level-1 heading per chapter (the site makes one page of each);
  chapter two's parts are level 2, so its subsections use the template's level 4.
- **Blank pages:** a chapter opener needs a left page. When the chapter before it ends on a left page, fill the
  right one with `#book-only(pagebreak(weak: true))` and `#art-page(id)[]` (a full-page photo; its bank entry needs
  `opener: true` for the darkened copy). Without the break the float lands on the chapter's last page.
- **Cover and credits page:** `book/chapters/portada.typ` is the book's first two pages (Jose, 2026-12-06):
  `cover()` as the front of the kit's cover template (a bank photo, `for: cover` in `art/bank.yaml`, under the
  template's torn corners; the Curseborne logo, the title and the Storypath Nexus logo the kit requires) and
  `credits-page()` as the kit's credits page (credits, the Core's cover with «Requiere el uso del Libro de Reglas de
  Curseborne», the legal text with the Onyx Path and Storypath Ultra logos). The legal text is the kit's, in English
  as Onyx Path gives it, with the year and Jose's name: don't translate or reword it unless Jose asks. The kit layers
  come from `tools/prepare_kit.py` (`page_layers()`, PyMuPDF). Two pages keep every later page on its side; the
  cover has no folio. The last credit is «Versión: X.Y (date)» (Jose, 2026-12-06): raise the number and the date in
  `portada.typ` before building a delivery for Jose; it is fixed text, not the build date.
- **Contents:** `book/chapters/indice.typ` (`table-of-contents()`) is pages 3–5, after the credits page. It reads the
  `<toc-chapter>` and `<toc-zone>` markers the openers leave (and the credits' own) plus the level 2 to 4 headings,
  so it follows the book without edits. A new chapter needs only `chapter-opener`; an appendix without an opener
  needs a `<toc-chapter>` marker like the credits'. If it grows to a fourth page, keep it odd (five) or every page
  after it swaps sides.
- **Alphabetical index:** `book/chapters/99-indice-alfabetico.typ`, the book's last pages, after the appendices
  (Jose, 2026-12-06); it is not an appendix, so its title is plain «Índice alfabético». Its
  entries are `build/index.json`, which `tools/book_index.py` writes from `book/index.yaml` and the PDF; `build.py`
  compiles twice when it changes. Places, «Ejemplo» sites and zones need nothing; a new character, Family, rosca,
  espanto or topic needs a line in `book/index.yaml` (`find` for the name in running text, `main` or `sidebar` for its
  own section). After a build, read the `AVISO (index)` lines: a heading or sidebar that was renamed. Never mark index
  entries inside the text with Typst markers: a marker between a space and a word re-broke three paragraphs (tested
  2026-12-06; most likely the space's kerning with the word, lost where the marker splits the text). The index is
  last, so it can grow without moving any other page; it reads the text up to the first appendix (`<index-text-end>`,
  on the maps' first page and the credits'), so the maps and credits never count as mentions.
- **Maps:** the appendix «Mapas» (`book/chapters/97-mapas.typ`): the region, the valley across a spread, El Centro
  larger and the 2010 Metro. `tools/maps.py` draws the base layers from OpenStreetMap (Overpass) and SRTM terrain
  tiles into `build/maps/`; the downloads are kept, committed, in `assets/osm/` and `assets/dem/` (delete a map's
  `assets/osm/<map>-*.json` to fetch it again). Edges, labels and pin nudges are in `book/maps.yaml`; the Metro in
  `book/metro-2010.yaml` (facts: `notes/research/metro-2010.md`). Pins number themselves: every place with
  coordinates, in book order, coloured by zone. When a place gains or moves coordinates, check that no two pins
  overlap and that none sits within 10 pt of the valley spread's fold (x = 558 on its map): add a `nudge`. The spread
  must start on a left page, so the Metro page goes before it or after El Centro depending on the appendix's first
  page (read from the `<maps-start>` marker, never `here()`, which would read the pages it makes). The OSM data is
  today's: the intro says so. The OpenStreetMap credit stays on every map and in the credits (ODbL).
- **Keep the zones' sides:** the zones' side art (`art-side`) is placed for the side its page has now. Anything that
  adds or removes an odd number of pages before the Recorrido swaps every zone page and drops that art in an inner
  column (a red box in the PDF). Keep the Recorrido's introduction, with «Cómo leer un lugar», on one page.

## 3. Build and check

```sh
python3 tools/build.py      # kit art → build/kit, Core page table, maps, dist/Caracas_2010_ES.pdf, places + pins,
                            # page map (book/layout.txt)
```

Without `kit/` (a collaborator's machine, a cloud session) the same command makes a proof,
`dist/Caracas_2010_ES-prueba.pdf` (run `tools/setup.sh` first; README, «The proof, without the kit»). Its open fonts
are the ones curseborne-es uses (`fonts/README.md`): Tinos has Times New Roman's metrics, so every line and page
breaks as in the real book, and the proof is enough to check a change's layout. The kit's art becomes plain
stand-ins, and pictures without network or kit become grey boxes. Deliver only the real book PDF (the website
needs no kit, so the workflow's site is the real one). Never make the kit, its fonts or anything converted from it
available to a cloud session or a collaborator.

Before saying "done": the build prints no Typst warnings and no «LR pág. ??»; read its `AVISO (layout)` lines (what
moved since the last `book/layout.txt`, which is in git: an odd shift puts pages on the other side, and before a
chapter opener it can leave a blank page); render the changed pages to PNG and look at them next to the kit's sample
pages; list new Claude-written Spanish text in `CHANGELOG.md`.

## 4. Typst traps

- `place` is Typst's own: don't shadow built-ins (the gazetteer function is `site`).
- There is no `currentcolor`: read `text.fill` inside `context`.
- `set page(...)` inside a function starts a new page; an explicit `page(...)` makes its own page.
- `typst query` is deprecated in 0.15: use `typst eval 'query(<site>).map(it => it.value)' --in book/book.typ`.
- Show rules see the text as written, before `upper()` changes it: a rule on upper-cased text must match both cases.
- An `image` with a fixed size larger than the space it is laid out in (say, `place`d inside a narrow box) is shrunk
  to that space and its drawing centred in it: wrap it in a `box` of its own size.

## 5. Where things are

| Need | Look in |
|---|---|
| Plan, decisions, Newcastle → Caracas table | `notes/plan.md` |
| Kit measurements, styles, fonts | `notes/community-kit.md` |
| What existing stories already say about Caracas | `notes/existing-canon.md` |
| Real 2010 places and facts to verify | `notes/caracas-2010-candidates.md` |
| Source notes (git-ignored) | `sources/notes/` (Damnation City ch. 6, Covenant ch. 6, Core index, friend's post, Venezuela Nocturno) |
| Template | `book/template.typ` |
| Page map: every heading's page and side | `book/layout.txt` (written by the build) |
| The proof's open fonts | `fonts/README.md` |
| Map settings, Metro schematic | `book/maps.yaml`, `book/metro-2010.yaml`, `tools/maps.py` |
| Chapters | `book/chapters/*.typ` |
