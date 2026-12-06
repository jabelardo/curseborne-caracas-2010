# Storypath Nexus community content kit: what it gives us

The kit Onyx Path provides for Curseborne community content lives in `kit/` (git-ignored: Onyx Path's property,
never commit or redistribute it). We don't use its InDesign templates; the book is laid out in Typst to look as
close to them as we can. These notes are our reading of the kit (2026-12-06), so the Typst template can match it
without opening InDesign.

## Inventory

| Path | What |
|---|---|
| `kit/Curseborne_CommunityContent_Interior.pdf` | the interior template exported to PDF (21 pages): the reference look |
| `kit/layout-templates/interior/` | interior template: `.indd`, `.idml` (readable XML), `Document fonts/`, `Links/` (art it uses) |
| `kit/layout-templates/cover/` | cover template: `.indd`, `.idml`, `.pdf` (2 pages, 612 × 792 pt), fonts, links |
| `kit/art-pack-1/` | Art Pack 1: 87 JPG illustrations from the Curseborne line (Families, chapter art, places such as Airport, High Street, Law and Order, Outskirts…) |

## Page geometry (interior IDML)

- Trim 603 × 783 pt (8.375 × 10.875 in), facing pages. Bleed: top and bottom 13.5 pt, outside 18 pt, inside 0.
- Body masters: margins top 36, bottom 54, inside 58.5, outside 45 pt. Text frame: 2 columns of 243.75 pt with a
  12 pt gutter (live width 499.5 pt).
- Other masters: A (all margins 58.5, no items: title/credits), C (background art + Curseborne logo), D–J (one per
  chapter, each with its own full-page background TIFF and 4 text frames: running heads and folios).
- Running foot: book title on left pages ("2 YOUR BOOK TITLE"), chapter or section name on right pages, folio beside
  it, in Veteran Typewriter.

## Paragraph styles (name: font, size/leading, notes)

- `chapter`: CRUMPLED 72, centred, all caps, 110 % width, cream C1 M5 Y19 K0. `0` is the same in black.
- `1` / `1 Left`: Dead Font Walking 30/24, all caps, 110 %, spans columns; right-aligned (`1`) or left. Rule below
  0.5 pt, offset 2.16 pt from the baseline; space before 13.5, after 3.6. In the sample PDF the baseline is 21 pt
  under the top margin and the text's first baseline 14.63 pt under the rule.
- `2`: Dead Font Walking 18/20, all caps, 18 before, 4.5 after. `2 copy 2`: 20 pt white, indent 4.5 (on a dark bar).
- `3`: Dead Font Walking 15, all caps. `3 copy` / `3 copy magic` / `3 copy adversaries` / `Table Title`: 16/14 white on
  coloured brush bars (spell and adversary headers), indent 13.5.
- `n` (body): Times New Roman 10/12, justified, first-line indent 9, 97 % width, 1.44 before and after.
- `i`: Times New Roman Italic 10/12, 97 %, tracking 10, colour C57 M100 Y31 K0 (magenta-purple).
- `b`: Times New Roman Bold 11/12, all caps, white (on a dark bar), indent 4.5.
- `bullets`: Times New Roman 9.5/14, hanging indent (left 18, first line −13.5). Variants in white for dark boxes.
- `sb1` / `sb2` (sidebar title / text): Times New Roman Bold 18 all caps, white with 0.5 pt black stroke / Times 10/12
  white, justified, on a dark torn box.
- `Example`: Times New Roman Italic 10/11, white, indents 9, on a coloured torn box.
- `PullQuote`: Dead Font Walking 11/11, white, centred, tracking 10. `Fiction Excerpt`: Dead Font Walking 16/15, white,
  centred, skewed 10°.
- `Handwritinng` (sic): Bad Handwriting 7.2, 16/16 on a paper note with a paper clip; `Handwriting Title`.
- `Page Numbers`: Veteran Typewriter, centred, all caps.
- `ToC Chapter` (Dead Font Walking 15/13, cream), `ToC 1` (Times Bold 10/12), `ToC 2` (Times 9/10), `ToC 3` (Times Italic 9/10).
- `Table Header`: Times Bold 11/11 all caps white; `s`: LT Superior 11/11 (stat lines).
- `Author Names`: Dead Font Walking 14/12 white, centred.

Named colours used: Blood (RGB 126 15 32), cream C1 M5 Y19 K0, purple C57 M100 Y31 K0, and several near-blacks.

## Fonts in the kit and Spanish

| Font | Use | Spanish coverage |
|---|---|---|
| Times New Roman (regular, italic, bold) | body, sidebars, tables | complete |
| Dead Font Walking | headings, pull quotes, fiction | **no Á É Í Ó Ú Ñ Ü, no ¿ ¡ « » — ’ “** (basic Latin only) |
| CRUMPLED | chapter titles | has the accents and Ñ; lacks — ’ “ |
| Veteran Typewriter | folios, running heads | lacks « » — |
| Bad Handwriting 7.2 | handwritten notes | complete |
| LT Superior | stat lines | complete |
| Seven deadly sins, SkullZ | decorative / symbols | SkullZ is symbols only |

Not supplied: Berthold Akzidenz Grotesk BE (one unused style), Manticore (one character style).

Dead Font Walking gap: **the book and the website use Londrina Solid Black** (OFL, `site/fonts`) for every text the
kit sets in Dead Font Walking (Jose, 2026-12-06). Its cap height is close (0.72 em against 0.70) and it is about 8 %
narrower, so the kit's sizes are kept. History: the book first kept Dead Font Walking with the missing marks drawn
in Typst (the font's «/» scaled down as the acute, a drawn tilde, ? ! turned for ¿ ¡); a title copied from the PDF
then read «ALEMA/N» or «ANO», and Jose chose the website's font over fixing that. Comparison sheet:
`notes/img/heading-fonts.png`. CRUMPLED (chapter titles) has the accents and stays.

## Required elements (from the template)

- Credits page legal text: "This product was created under license. STORYPATH SYSTEM, STORYPATH NEXUS COMMUNITY CONTENT
  PROGRAM, and all related game line terms and logos are trademarks of Onyx Path Publishing…", with our year and legal
  name. In the Spanish book it stays as given or gets an approved translation (to decide). Since 2026-12-06 the
  book's credits page (page 2) carries it in English as given, with «2026» and «Jose Abelardo Gutierrez».
- "Requires the use of the Curseborne Core Rulebook" on the credits page: in the book, «Requiere el uso del Libro de
  Reglas de Curseborne» under the Core's cover (the kit's `Curseborne_Core_Cover.png`).
- The Storypath Nexus logo on the cover ("Don't forget the Storypath Nexus logo on your cover!"): on the book's cover
  (page 1), where the cover template has it.
- The cover template (`kit/layout-templates/cover/`, 612 × 792 pt): front with the Curseborne logo (447 pt wide, top
  41.7 pt), the title in CRUMPLED 72 (cream #FFFCF8, baseline 183.8 pt), the picture inside a torn frame whose dark
  corners (top left, bottom right) show the background, and the Storypath Nexus logo at the bottom left (225 pt wide,
  at 36, 626.6); back with the blurb, «Requires the use…», the Curseborne logo and the Onyx Path and Storypath Ultra
  logos. The book scales the front's measures to its 603 × 783 pt page.
- The credits page (interior page 2, a left page): «CREDITS» in the heading font 15 pt (baseline 46.5 pt, x 45.4),
  the lines in Times 11 at 97 % (bold label, first baseline 67.4 pt, x 54.4, every 17.9 pt), the Core's cover 157 pt
  wide at (369.4, 36) with «Requires the use…» in two lines of 15 pt under it (baselines 260.7 and 276.8 pt), the
  legal text in Times 10/12 at 97 %, justified, from x 126 to 547.4 (first baseline 650.4 pt), the Onyx Path logo at
  (45, 676.4) and the Storypath Ultra logo at (81.5, 674).
- Page types shown: cover, credits with cover thumbnail and logos, contents, chapter opener (vertical chapter name on
  a coloured band), fiction page, body spreads on torn paper over dark background, Lineage title page, tarot-card art
  page, Permutations / Antagonists pages, character sheet (2 pages), Storypath Nexus logo page.

## Open questions

- The Community Content Agreement's terms for the website and the Foundry module, and for using *Curseborne Covenant*
  before it is published (see the plan).
- Print (bleed, CMYK) or PDF only.
