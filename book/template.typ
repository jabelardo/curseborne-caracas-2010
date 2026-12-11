// Book template: the look of the Storypath Nexus community content kit (notes/community-kit.md), rebuilt in Typst.
// Code and comments in English; the book's text is Spanish. Measurements come from the kit's interior IDML.
//
// Pages are 603 × 783 pt. Body pages: margins top 36, bottom 54, inside 58.5, outside 45; two columns of 243.75 pt
// with a 12 pt gutter. Each chapter has a colour theme: a two-page background image (white paper with torn coloured
// edges) whose left half goes on left pages and right half on right pages.

// ---------------------------------------------------------------------------------------------------------------
// Fonts and colours

// Without the kit, tools/build.py makes a proof (`--input proof=1`) with open fonts in their place (fonts/, the
// stand-ins curseborne-es uses): Tinos has Times New Roman's metrics, so every line and page breaks as in the real
// book (tested 2026-12-07: the same lines on all 204 pages); Oswald for CRUMPLED and Special Elite for Veteran
// Typewriter only change the look of the openers and the feet.
#let proof = "proof" in sys.inputs
#let body-font = if proof { "Tinos" } else { "Times New Roman" }
#let heading-font = "Londrina Solid"   // the website's (site/fonts, OFL): the kit's Dead Font Walking has no Á Ñ ¿
#let title-font = if proof { "Oswald" } else { "CRUMPLED" }
// Times supplies « » —, which Veteran Typewriter lacks
#let folio-font = if proof { ("Special Elite", "Tinos") } else { ("Veteran Typewriter", "Times New Roman") }
#let hand-font = "Bad Handwriting 7.2"

#let blood = rgb(126, 15, 32)              // kit swatch «Blood»
#let cream = cmyk(1%, 5%, 19%, 0%)         // chapter titles, contents
#let purple = cmyk(57%, 100%, 31%, 0%)     // style «i»
#let ink = cmyk(0%, 0%, 0%, 100%)
#let box-dark = rgb(24, 20, 26)            // sidebars and dark bars

#let page-width = 603pt
#let page-height = 783pt
#let bleed-x = 18pt        // outside bleed of the kit's spread images
#let bleed-y = 13.5pt

// Chapter themes: background spread per chapter (files made by tools/prepare_kit.py).
#let themes = (
  purple: "/build/kit/spread-purple.png",
  teal: "/build/kit/spread-teal.png",
  blue: "/build/kit/spread-blue.png",
  dark: "/build/kit/spread-dark.png",
)
#let theme-state = state("theme", "purple")
#let section-state = state("section", "")   // running foot on right pages

// ---------------------------------------------------------------------------------------------------------------
// Use for any text set in the heading font; it upper-cases, like the kit's All Caps styles. Titles never split a word
// across lines (Jose, 2026-12-06).
#let heading-text(body) = {
  set text(font: heading-font, weight: "black", hyphenate: false)
  upper(body)
}

// ---------------------------------------------------------------------------------------------------------------
// Output helpers. The same .typ files also build the website and the Foundry journals through Typst's HTML export:
// anything purely about page layout goes inside book-only() so the HTML export skips it.

#let book-only(body) = context if target() != "html" { body }
#let html-only(body) = context if target() == "html" { body }

// Page reference to the Spanish Libro de Reglas: #lr(<c8-ES-06454>) → «LR pág. 361». The table comes from
// tools/core_pages.py (book/core-pages.json, in git so the book builds without the Core PDF).
#let core-pages = json("/book/core-pages.json")
#let lr(label, prefix: "LR pág. ") = {
  let key = str(label)
  if key in core-pages { prefix + str(core-pages.at(key)) } else { text(fill: red)[LR pág. ??] }
}

// ---------------------------------------------------------------------------------------------------------------
// Page furniture

#let _is-left(page) = calc.even(page)

#let _background = context {
  let file = themes.at(theme-state.get())
  let left = _is-left(here().page())
  box(width: page-width, height: page-height, clip: true,
    place(dx: if left { -bleed-x } else { -(page-width + bleed-x) }, dy: -bleed-y,
      image(file, width: 2 * page-width + 2 * bleed-x, height: page-height + 2 * bleed-y)))
}

#let _footer = context {
  let n = here().page()
  if query(<no-folio>).any(m => m.location().page() == n) { return }   // art over the folio (kit pp. 8, 12)
  // the blank page before a chapter opener: the opener is on the next page and no text ends on this one (and page 1,
  // the cover, which makes its own page without a folio)
  if n == 1 or (query(<opener-page>).any(m => m.location().page() == n + 1)
    and not query(<text-end>).any(m => m.location().page() == n)) { return }
  set text(font: folio-font, size: 8pt, fill: ink, tracking: 0.3pt)
  if _is-left(n) [#str(n) #h(8pt) CARACAS 2010]
  else [#h(1fr) #upper(section-state.get()) #h(8pt) #str(n)]
}

// ---------------------------------------------------------------------------------------------------------------
// The document

#let book(title: "Caracas 2010", body) = {
  set document(title: title, author: "Jose Abelardo Gutierrez")
  set page(
    width: page-width, height: page-height,
    margin: (top: 36pt, bottom: 54pt, inside: 58.5pt, outside: 45pt),
    columns: 2,
    background: _background,
    footer: _footer,
    footer-descent: 40%,
  )
  set columns(gutter: 12pt)
  set text(font: body-font, size: 10pt, lang: "es", region: "ve", hyphenate: true,
    top-edge: 0.8em, bottom-edge: -0.2em)     // a 10 pt line box, so leading 2 pt gives the kit's 10/12
  set par(justify: true, leading: 2pt, spacing: 2pt + 1.44pt * 2, first-line-indent: 9pt)

  // style «1»: 30/24, all caps, 110 % wide, rule below, spans both columns, right-aligned. As the kit's sample PDF:
  // the baseline 21 pt under the top margin, a 0.5 pt rule 2.16 pt under the baseline (its centre 2.41 pt), the
  // text's first baseline 14.63 pt under the rule (clearance + the body's 8 pt top edge). The heading's default block
  // spacing (1.4 em of 30 pt) is reset inside: it pushed the rule 44 pt down (Jose, 2026-12-06).
  // (each style applies to the PDF only: the HTML export keeps plain headings for the website to style)
  show heading.where(level: 1): it => context if target() == "html" { it } else {
    place(top, scope: "parent", float: true, clearance: 14.63pt - 8pt, block(width: 100%, {
      set block(spacing: 0pt)
      set align(right)
      set text(size: 30pt, top-edge: 0.7em, bottom-edge: "baseline")
      block(below: 2.41pt, scale(x: 110%, origin: right, reflow: true, heading-text(it.body)))
      line(length: 100%, stroke: 0.5pt + ink)
    }))
  }
  // style «2»: 18/20, all caps
  show heading.where(level: 2): it => context if target() == "html" { it } else {
    block(above: 18pt, below: 4.5pt, sticky: true, text(size: 18pt, heading-text(it.body)))
  }
  // style «3»: 15, all caps
  show heading.where(level: 3): it => context if target() == "html" { it } else {
    block(above: 9pt, below: 4.5pt, sticky: true, text(size: 15pt, heading-text(it.body)))
  }
  // level 4 (not in the kit): 12 pt, for the subsections of a chapter that has parts («Bienvenidos a Caracas»)
  show heading.where(level: 4): it => context if target() == "html" { it } else {
    block(above: 8pt, below: 4pt, sticky: true, text(size: 12pt, heading-text(it.body)))
  }

  body
}

// Start a chapter: sets the colour theme and the running foot. Book-only (the HTML export has no pages).
#let chapter(theme: "purple", section: "") = {
  theme-state.update(theme)
  section-state.update(section)
}

// ---------------------------------------------------------------------------------------------------------------
// The table of contents (Jose, 2026-12-06: «like the Core and Compacta books have»): before the first chapter, on
// the openers' dark ground, white text in three columns. Each chapter opener (<toc-chapter>) gives a chapter line in
// the heading font with its number; in the Recorrido each zone opener (<toc-zone>) gives a bold line, its places
// (level 2) a plain one and its «Ejemplo:» sites (level 3) an italic one; elsewhere level 2 is bold, level 3 plain
// and level 4 italic. Level-1 headings are left out (the opener already names the chapter or zone). Every line
// links to its page. Book-only: the site has its own navigation.

// The plain text of a heading's body (strings, sequences, styled or emphasised text; a line break becomes a space).
#let _plain(it) = {
  if type(it) == str { it }
  else if it == none { "" }
  else if it.func() == linebreak or it.func() == parbreak { " " }
  else if it.has("text") { it.text }
  else if it.has("children") { it.children.map(_plain).join("") }
  else if it.has("body") { _plain(it.body) }
  else if it.func() == smartquote { if it.double { "\"" } else { "'" } }
  else if it.func() == [ ].func() { " " }
  else { "" }
}

// «ver «Nombre»» in the PDF (Jose, 2026-12-11): the book prints the page instead, linked to it, which saves room
// and makes the printed book easier to follow: «(ver «La plaza Bolívar»)» → «(pág. 31)», «(ver «A» y «B»)» →
// «(págs. 31 y 92)». Three names or more keep them, each with its page (the Introducción's list of chronicles,
// where the names are the examples). The site keeps the names, as links (tools/website.py). A name is looked up as
// the site does: a place, else an «Ejemplo:» site, else a heading or a sidebar's title. An unknown name stays as
// written, in red, with «??». Applied in book.typ (#show: page-refs), after _plain.
#let _ref-key(s) = lower(s.split().join(" "))
#let _ref-targets() = {
  let t = (:)
  for s in query(<site>) { t.insert(_ref-key(_plain(s.value.name)), s.location()) }
  for e in query(<site-example>) {
    let k = _ref-key(_plain(e.value.name))
    if k not in t { t.insert(k, e.location()) }
  }
  for h in query(heading) {
    if h.level < 2 or h.level > 4 { continue }
    let k = _ref-key(_plain(h.body))
    if k not in t { t.insert(k, h.location()) }
  }
  for b in query(<sidebar-title>) {
    let k = _ref-key(b.value)
    if k not in t { t.insert(k, b.location()) }
  }
  t
}
#let page-refs(body) = {
  show regex("\bver «[^«»]+»(?:(?:,? y |,? o |, )«[^«»]+»)*"): it => context {
    if target() == "html" { return it }
    let targets = _ref-targets()
    let names = it.text.matches(regex("«([^«»]+)»")).map(m => m.captures.at(0))
    let seps = it.text.split(regex("«[^«»]+»")).slice(1, -1)   // what stands between two names
    let locs = names.map(n => targets.at(_ref-key(n), default: none))
    if locs.any(l => l == none) { return text(fill: red)[#it.text ??] }
    let pg(l) = link(l, str(counter(page).at(l).first()))
    if names.len() == 1 [pág. #pg(locs.at(0))]
    else if names.len() == 2 [págs. #pg(locs.at(0))#seps.at(0)#pg(locs.at(1))]
    else {
      [ver ]
      for (i, n) in names.enumerate() {
        [«#n», pág. #pg(locs.at(i))]
        if i < seps.len() { if seps.at(i) == ", " [; ] else [,#seps.at(i).trim(",", at: start)] }
      }
    }
  }
  body
}

#let table-of-contents(size: 10pt, gap: 3pt) = book-only(page(
  columns: 3,
  background: box(width: page-width, height: page-height, clip: true, context {
    let left = _is-left(here().page())
    place(dx: if left { -bleed-x } else { -(page-width + bleed-x) }, dy: -bleed-y,
      image(themes.dark, width: 2 * page-width + 2 * bleed-x, height: page-height + 2 * bleed-y))
  }),
  footer: context {
    let n = here().page()
    if n == 1 { return }
    set text(font: folio-font, size: 8pt, fill: white, tracking: 0.3pt)
    if _is-left(n) [#str(n) #h(8pt) CARACAS 2010] else [#h(1fr) ÍNDICE #h(8pt) #str(n)]
  },
  {
    set columns(gutter: 14pt)
    set text(fill: white, size: size, hyphenate: false)
    set par(first-line-indent: 0pt, justify: false, leading: 0.3em, spacing: 0pt)
    place(top, scope: "parent", float: true, clearance: 14pt, block(width: 100%, {   // the title as style «1»
      set block(spacing: 0pt)
      set align(right)
      set text(size: 30pt, top-edge: 0.7em, bottom-edge: "baseline")
      block(below: 2.41pt, scale(x: 110%, origin: right, reflow: true, heading-text[Índice]))
      line(length: 100%, stroke: 0.5pt + white)
    }))
    context {
      // (a chapter or zone line, or a bold one, keeps with the line after it: none is left alone at a column's foot)
      let row(loc, indent, body, num, above: 0pt, below: gap, sticky: false) = block(above: above, below: below,
        breakable: false, sticky: sticky, link(loc, grid(columns: (1fr, auto), column-gutter: 5pt,
          align: (left + bottom, right + bottom), pad(left: indent, par(hanging-indent: 8pt, body)), num)))
      let page-of(loc) = str(counter(page).at(loc).first())
      let in-zone = false
      let first = true
      for it in query(selector(<toc-chapter>).or(<toc-zone>).or(heading)) {
        let loc = it.location()
        if it.func() == metadata and it.label == <toc-chapter> {
          let v = it.value
          let name = if type(v.name) == str { v.name } else { _plain(v.name) }
          // as in the Core: the number on its own line, the name under it
          let big(x) = text(size: size * 1.55, heading-text(x))
          let line = if v.number != none [#big(_plain(v.number) + ":") \ #big(name)] else { big(name) }
          row(loc, 0pt, { set par(leading: 0.15em, hanging-indent: 0pt); line }, big(page-of(loc)),
            above: if first { 0pt } else { 10pt }, below: gap + 3pt, sticky: true)
          in-zone = false
          first = false
        } else if it.func() == metadata {
          let name = if type(it.value) == str { it.value } else { _plain(it.value) }
          row(loc, 0pt, strong(name), strong(page-of(loc)), above: 3pt, sticky: true)
          in-zone = true
        } else if it.level == 2 {
          if in-zone { row(loc, 9pt, _plain(it.body), page-of(loc)) }
          else { row(loc, 0pt, strong(_plain(it.body)), strong(page-of(loc)), above: 2pt, sticky: true) }
        } else if it.level == 3 {
          let t = _plain(it.body)
          if in-zone {
            if t.starts-with("Ejemplo: ") { t = t.slice("Ejemplo: ".len()) }
            row(loc, 17pt, emph(t), emph(page-of(loc)))
          } else { row(loc, 9pt, t, page-of(loc)) }
        } else if it.level == 4 {
          row(loc, 17pt, emph(_plain(it.body)), emph(page-of(loc)))
        }
      }
    }
  },
))

// ---------------------------------------------------------------------------------------------------------------
// The alphabetical index, the last pages, after the appendices (chapters/99-indice-alfabetico.typ): tools/book_index.py
// writes its entries to build/index.json from book/index.yaml and the book PDF, and tools/build.py compiles the book
// again when they change. Each entry: e (the line), l (its letter), r (pages: [first, last, main]), s (a «Véase»).
// The main sections' pages are in bold; every number links to its page. Book-only.

#let alphabetical-index(size: 8.5pt) = {
  let entries = json("/build/index.json")
  set text(size: size, hyphenate: false)
  set par(justify: false, first-line-indent: 0pt, hanging-indent: 8pt, leading: 1.6pt, spacing: 1.8pt)
  let letter = none
  for e in entries {
    if e.l != letter {
      block(above: if letter == none { 0pt } else { 9pt }, below: 4pt, sticky: true,
        text(size: 14pt, heading-text(e.l)))
      letter = e.l
    }
    let refs = e.r.map(((a, b, main)) => {
      let t = if a == b { str(a) } else { str(a) + "–" + str(b) }
      link((page: a, x: 0pt, y: 0pt), if main { strong(t) } else { t })
    })
    par({
      e.e
      if refs.len() > 0 { [, ]; refs.join[, ] }
      if e.s != none [. #emph[Véase] #e.s.]
    })
  }
}

// ---------------------------------------------------------------------------------------------------------------
// Maps: the appendix «Mapas» (chapters/97-mapas.typ). tools/maps.py draws each map's base layers from OpenStreetMap
// and SRTM data with the settings in book/maps.yaml: build/maps/<map>.jpg (the land) under <map>.svg (sea, water,
// roads, railway, park edges), and the projection in <map>.json. Typst adds the names, the scale, the frame of the
// larger map drawn elsewhere and the pins: one per place with coordinates, numbered in book order, in its zone's
// colour, each linked to its place. Book-only.

#let map-settings = yaml("/book/maps.yaml")
#let zone-colours = (
  centro: rgb(126, 15, 32), oeste: rgb(37, 82, 140), sur: rgb(110, 40, 106), este: rgb(0, 110, 110),
  cerros: rgb(168, 108, 18), avila: rgb(54, 102, 46), litoral: rgb(196, 84, 30), periferia: rgb(118, 78, 50),
)
#let map-water = rgb("#34424f")
#let map-park = rgb("#4d6b3c")
#let map-paper = rgb(250, 246, 238)
#let map-credit = [Datos del mapa © colaboradores de OpenStreetMap (ODbL) · relieve: SRTM (USGS)]

#let _merc(lat) = calc.ln(calc.tan(45deg + lat * 0.5deg)) * 180 / calc.pi
#let _map(name) = json("/build/maps/" + name + ".json")
#let _map-xy(m, lon, lat) = {
  let k = m.width / (m.east - m.west)
  ((lon - m.west) * k * 1pt, (_merc(m.north) - _merc(lat)) * k * 1pt)
}
#let _map-has(m, lon, lat) = m.west <= lon and lon <= m.east and m.south <= lat and lat <= m.north
#let _map-has-place(m, p) = _map-has(m, p.coords.at(1), p.coords.at(0))

// The places with coordinates in book order, numbered from 1, each with its zone's title (inside context).
#let map-places() = query(<site>).filter(s => s.value.coords != none).enumerate().map(((i, s)) => (
  n: i + 1, loc: s.location(), zone-title: query(selector(<toc-zone>).before(s.location())).last().value,
  ..s.value,
))

// A numbered pin in its zone's colour
#let map-pin(n, zone, size: 9.6pt) = box(width: size, height: size, baseline: 20%, {
  place(circle(radius: size / 2, fill: zone-colours.at(zone, default: ink), stroke: 0.6pt + white))
  place(center + horizon, text(font: heading-font, weight: "black", size: size * 0.58, fill: white,
    top-edge: "cap-height", bottom-edge: "baseline", str(n)))
})

// Content placed by one of its points (its alignment) at (x, y)
#let _at(x, y, body, anchor: center + horizon) = context {
  let s = measure(body)
  let dx = if anchor.x == left { x } else if anchor.x == right { x - s.width } else { x - s.width / 2 }
  let dy = if anchor.y == top { y } else if anchor.y == bottom { y - s.height } else { y - s.height / 2 }
  place(top + left, dx: dx, dy: dy, body)
}

// Text with a paper-coloured outline under it, to read over the map
#let _halo(body, size: 6.8pt, fill: ink) = box({
  place(text(size: size, fill: map-paper, stroke: (paint: map-paper, thickness: 1.6pt, join: "round"), body))
  text(size: size, fill: fill, body)
})

// A name on the map, from maps.yaml: [lon, lat, text, style, side]
#let _map-label(m, l) = {
  let (lon, lat, name, style) = l.slice(0, 4)
  let side = l.at(4, default: "e")
  let (x, y) = _map-xy(m, lon, lat)
  set text(font: body-font, hyphenate: false)
  if style == "sea" {
    _at(x, y, text(style: "italic", size: 10pt, fill: rgb(205, 213, 222), tracking: 2.5pt, name))
  } else if style == "park" {
    _at(x, y, _halo(emph(name), size: 7pt, fill: map-park))
  } else if style == "water" {
    _at(x, y, _halo(emph(name), size: 6.5pt, fill: map-water))
  } else if style == "town" {
    place(dx: x - 1.3pt, dy: y - 1.3pt, circle(radius: 1.3pt, fill: ink))
    if side == "w" { _at(x - 3pt, y, _halo(name), anchor: right + horizon) }
    else { _at(x + 3pt, y, _halo(name), anchor: left + horizon) }
  }
}

// The scale bar: km kilometres in steps, with its label («5 km», «500 m»)
#let map-scale(name, km, steps, label) = {
  let len = km * _map(name).at("pt-per-km") * 1pt
  box(fill: map-paper, inset: (x: 5pt, top: 4pt, bottom: 3pt), stroke: 0.3pt + ink, {
    set text(font: body-font, size: 6pt, fill: ink)
    grid(columns: 2, column-gutter: 7pt, align: horizon,
      // north is up
      stack(spacing: 1pt, align(center, polygon(fill: ink, (2.5pt, 0pt), (5pt, 6pt), (0pt, 6pt))),
        align(center, text(weight: "bold")[N])),
      stack(spacing: 2.5pt,
        box(width: len, height: 3pt, for i in range(steps) {
          place(dx: len / steps * i, rect(width: len / steps, height: 3pt, stroke: 0.4pt + ink,
            fill: if calc.even(i) { ink } else { white }))
        }),
        box(width: len, [0 #h(1fr) #label])))
  })
}

// The map: base layers, names, the frame of the larger map inside it, pins. from/to (pt): draw only the pins and
// names in that strip, for a map split across two pages
#let map-canvas(name, from: 0pt, to: none) = context {
  let cfg = map-settings.at(name)
  let m = _map(name)
  let (w, h) = (m.width * 1pt, m.height * 1pt)
  let to = if to == none { w } else { to }
  let inset = cfg.at("inset", default: none)
  let inner = if inset != none { _map(inset) } else { none }
  let nudge = cfg.at("nudge", default: (:))
  box(width: w, height: h, {
    place(image("/build/maps/" + name + ".jpg", width: w, height: h))
    place(image("/build/maps/" + name + ".svg", width: w, height: h))
    for l in cfg.at("labels", default: ()) {
      let (x, _) = _map-xy(m, l.at(0), l.at(1))
      if x > from - 60pt and x < to + 60pt { _map-label(m, l) }
    }
    if inner != none {
      let (x0, y0) = _map-xy(m, inner.west, inner.north)
      let (x1, y1) = _map-xy(m, inner.east, inner.south)
      // the larger map is marked <map-NAME> on each of its pages
      let targets = query(label("map-" + inset))
      let pages = targets.map(t => t.location().page())
      let pg = if pages.len() == 0 { "" } else if pages.len() == 1 { ", pág. " + str(pages.first()) }
        else { ", págs. " + str(pages.first()) + "–" + str(pages.last()) }
      let caption = _halo(strong(map-settings.at(inset).caption + pg), size: 7pt)
      place(dx: x0, dy: y0, rect(width: x1 - x0, height: y1 - y0, stroke: (paint: ink, thickness: 0.8pt,
        dash: (3pt, 2pt))))
      place(dx: x0, dy: y0 - 10.5pt, if targets.len() > 0 { link(targets.first().location(), caption) }
        else { caption })
    }
    for p in map-places() {
      if not _map-has-place(m, p) or (inner != none and _map-has-place(inner, p)) { continue }
      let (x, y) = _map-xy(m, p.coords.at(1), p.coords.at(0))
      let (dx, dy) = nudge.at(p.slug, default: (0, 0)).map(v => v * 1pt)
      if x + dx < from - 6pt or x + dx > to + 6pt { continue }
      if dx != 0pt or dy != 0pt {
        place(line(start: (x, y), end: (x + dx, y + dy), stroke: 0.7pt + ink))
        place(dx: x - 1.3pt, dy: y - 1.3pt, circle(radius: 1.3pt, fill: ink))
      }
      place(dx: x + dx - 4.8pt, dy: y + dy - 4.8pt, link(p.loc, map-pin(p.n, p.zone)))
    }
  })
}

// The zones' colours, each zone with the page of its opener (inside the text flow)
#let zone-legend() = context {
  let seen = ()
  set par(first-line-indent: 0pt, justify: false, spacing: 3pt)
  block(below: 4pt, text(size: 12pt, heading-text[Las zonas]))
  for p in map-places() {
    if p.zone in seen { continue }
    seen.push(p.zone)
    let opener = query(selector(<toc-zone>).before(p.loc)).last().location()
    par(link(opener, [#box(baseline: 15%, circle(radius: 4.4pt, fill: zone-colours.at(p.zone), stroke: 0.6pt + white))
      #h(3pt) #p.zone-title, pág. #counter(page).at(opener).first()]))
  }
}

// The key of a map: its pinned places of the given zones, by zone, with their pages; note: a line before them
#let map-key(name, zones, cols: 3, height: auto, size: 7pt, note: none) = context {
  let cfg = map-settings.at(name)
  let m = _map(name)
  let inner = if "inset" in cfg { _map(cfg.inset) } else { none }
  let places = map-places().filter(p => _map-has-place(m, p) and (inner == none or not _map-has-place(inner, p)
    or cfg.at("key-inset", default: false)))
  set text(font: body-font, size: size, fill: ink, hyphenate: false)
  set par(justify: false, first-line-indent: 0pt, hanging-indent: 12pt, leading: 1.4pt, spacing: 1.6pt)
  block(height: height, width: 100%, columns(cols, gutter: 10pt, {
    if note != none { par(hanging-indent: 0pt, emph(note)) }
    for z in zones {
      let ps = places.filter(p => p.zone == z)
      if ps.len() == 0 { continue }
      block(above: 5pt, below: 2.5pt, sticky: true,
        text(size: size + 1.5pt, fill: zone-colours.at(z), heading-text(ps.first().zone-title)))
      for p in ps {
        par(link(p.loc, [#map-pin(p.n, p.zone, size: 8.2pt)#h(2.5pt)#p.name, #counter(page).at(p.loc).first()]))
      }
    }
  }))
}

// A map across a spread (start it on a left page): the left half from the left page's text margin to the fold, the
// right half from the fold to the right page's text margin, each a float filling its page. over: content set on each
// half's map (left, right); under: what goes under each half, the keys (left, right); mark: content put on both pages
#let map-spread(name, over: (none, none), under: (none, none), mark: none) = {
  let m = _map(name)
  let (w, h) = (m.width * 1pt, m.height * 1pt)
  let half = w / 2
  for i in (0, 1) {
    if i == 1 { pagebreak() }
    let shift = if i == 0 { 0pt } else { -58.5pt }    // the right page's text area starts 58.5 pt from the fold
    place(top + left, float: true, scope: "parent", clearance: 0pt, box(width: 100%, height: page-height - 94pt, {
      place(top + left, dx: shift, box(width: half, height: h, clip: true,
        if i == 0 { map-canvas(name, to: half) } else { place(dx: -half, map-canvas(name, from: half)) }))
      if over.at(i) != none { place(top + left, dx: shift, box(width: half, height: h, over.at(i))) }
      place(top + left, dy: h + 12pt, box(width: 100%, under.at(i)))
      mark
    }))
  }
}

// The 2010 Metro (book/metro-2010.yaml): lines through their stations at right angles and 45°, interchanges as
// white rings, the names beside them
#let metro-map() = {
  let data = yaml("/book/metro-2010.yaml")
  let (ux, uy) = data.unit.map(u => u * 1pt)
  let (left-pad, top-pad) = (8pt, 54pt)
  let at(p) = (left-pad + p.at(0) * ux, top-pad + p.at(1) * uy)
  let st = data.stations
  let pos(s) = if type(s) == str { at(st.at(s)) } else { at(s) }
  // a station is an interchange when two lines stop there or a passage joins it to another
  let count = (:)
  for l in data.lines { for r in l.runs { for s in r { if type(s) == str {
    count.insert(s, count.at(s, default: ()) + (l.name,))
  } } } }
  let joined = data.transfers.flatten()
  let interchange(s) = count.at(s, default: ()).dedup().len() > 1 or s in joined
  let width = 21 * ux + left-pad + 32pt      // Palo Verde's name sticks out to the right
  let height = top-pad + 14 * uy
  box(width: width, height: height, {
    set text(font: body-font, size: 7.2pt, fill: ink, hyphenate: false)
    // passages between interchanges
    for (a, b) in data.transfers {
      place(line(start: pos(a), end: pos(b), stroke: 5.5pt + ink))
      place(line(start: pos(a), end: pos(b), stroke: 3.5pt + white))
    }
    for l in data.lines {
      let colour = rgb(l.colour)
      for r in l.runs {
        let pts = r.map(pos)
        let run(stroke) = place(curve(stroke: stroke, curve.move(pts.first()), ..pts.slice(1).map(curve.line)))
        if l.kind == "rail" {
          run((paint: colour, thickness: 3pt, join: "round"))
          run((paint: white, thickness: 1.4pt, dash: (4pt, 4pt)))
        } else if l.kind == "cable" {
          run((paint: colour, thickness: 1.6pt, join: "round", cap: "round"))
        } else {
          run((paint: colour, thickness: 3.4pt, join: "round", cap: "round"))
        }
        for s in r.filter(s => type(s) == str and not interchange(s)) {
          let (x, y) = pos(s)
          if l.kind == "cable" {
            place(dx: x - 2.2pt, dy: y - 2.2pt, rect(width: 4.4pt, height: 4.4pt, fill: white,
              stroke: 1.1pt + colour))
          } else {
            place(dx: x - 2.4pt, dy: y - 2.4pt, circle(radius: 2.4pt, fill: white, stroke: 1.3pt + colour))
          }
        }
      }
    }
    for (name, s) in st {
      let (x, y) = at(s)
      if interchange(name) {
        place(dx: x - 3.8pt, dy: y - 3.8pt, circle(radius: 3.8pt, fill: white, stroke: 1.3pt + ink))
      }
      let label = if interchange(name) { strong(s.at(3, default: name)) } else { s.at(3, default: name) }
      let side = s.at(2)
      let g = 5.5pt
      if side == "ne*" {
        context {
          let t = measure(label)
          place(dx: x + 3pt, dy: y - 4pt - t.height, rotate(-45deg, origin: bottom + left, label))
        }
      } else if side == "e" { _at(x + g, y, label, anchor: left + horizon) }
      else if side == "w" { _at(x - g, y, label, anchor: right + horizon) }
      else if side == "n" { _at(x, y - g, label, anchor: center + bottom) }
      else if side == "s" { _at(x, y + g, label, anchor: center + top) }
      else if side == "ne" { _at(x + g * 0.7, y - g * 0.7, label, anchor: left + bottom) }
      else if side == "nw" { _at(x - g * 0.7, y - g * 0.7, label, anchor: right + bottom) }
      else if side == "se" { _at(x + g * 0.7, y + g * 0.7, label, anchor: left + top) }
      else if side == "sw" { _at(x - g * 0.7, y + g * 0.7, label, anchor: right + top) }
    }
  })
}

// The Metro's legend: each line's sample and name, then the station signs
#let metro-legend() = {
  let data = yaml("/book/metro-2010.yaml")
  set text(font: body-font, size: 7.5pt, fill: ink)
  let sample(l) = box(width: 22pt, height: 6pt, {
    let colour = rgb(l.colour)
    let ends = ((0pt, 3pt), (22pt, 3pt))
    if l.kind == "rail" {
      place(line(start: ends.at(0), end: ends.at(1), stroke: 3pt + colour))
      place(line(start: ends.at(0), end: ends.at(1), stroke: (paint: white, thickness: 1.4pt, dash: (4pt, 4pt))))
    } else {
      place(line(start: ends.at(0), end: ends.at(1), stroke: (if l.kind == "cable" { 1.6pt } else { 3.4pt }) + colour))
    }
  })
  grid(columns: 1, row-gutter: 5pt,
    ..data.lines.map(l => [#sample(l) #h(3pt) #l.name]),
    [#box(width: 22pt, align(center, circle(radius: 3.8pt, fill: white, stroke: 1.3pt + ink))) #h(3pt) Transbordo],
  )
}

// ---------------------------------------------------------------------------------------------------------------
// Boxes and pieces

// Sidebar: dark box, title in Times Bold caps white («sb1»), text in Times white («sb2»).
#let sidebar(title: none, body) = context if target() == "html" {
  html.elem("aside", attrs: (class: "sidebar"), { if title != none { html.elem("h4", title) }; body })
} else {
  block(width: 100%, fill: box-dark, inset: (x: 10pt, top: 9pt, bottom: 10pt), radius: 1pt, breakable: false, {
    set text(fill: white)
    set par(first-line-indent: 0pt)
    if title != none {
      [#metadata(_plain(title)) <sidebar-title>]   // a «ver» target (page-refs)
      // a title that wraps stays centred, not justified
      align(center, par(justify: false, text(font: body-font, weight: "bold", size: 14pt, hyphenate: false,
        upper(title))))
      v(2pt)
    }
    body
  })
}

// A box that floats to the top of the next column with room for it, so the text after it keeps filling the column
// instead of leaving a gap (for a long sidebar that can't break). On the site it stays where it is.
#let float-top(body) = context if target() == "html" { body } else {
  place(top, float: true, clearance: 12pt, body)
}

// Bold all-caps label on a dark bar (style «b»), as the kit's coloured field bars.
#let bar(label) = context if target() == "html" { html.elem("h4", attrs: (class: "bar"), label) } else {
  block(width: 100%, fill: box-dark, inset: (x: 4.5pt, y: 3pt), above: 9pt, below: 4.68pt, sticky: true,
    text(font: body-font, weight: "bold", size: 11pt, fill: white, hyphenate: false, upper(label)))
}

// Bulleted lines (style «bullets»: 9.5/14, hanging indent 18 / −13.5).
#let bullets(..items) = {
  set text(size: 9.5pt)
  set par(first-line-indent: 0pt, leading: 4.5pt)
  list(marker: text(fill: blood, "✦"), indent: 4.5pt, body-indent: 6pt, spacing: 4.5pt, ..items)
}

// A run-in field: «Amenazas Comunes:» then text (as the Core does).
#let field(name, body) = par(first-line-indent: 0pt)[#strong[#name:] #body]

// An adversary's stat block («ficha»), as in the Core's chapter 8: one run-in line per trait (bold label, then the
// value), each its own paragraph, in a light box. The box may continue in the next column: kept whole, the blocks
// left half-empty columns behind them.
#let ficha(body) = context if target() == "html" {
  html.elem("div", attrs: (class: "ficha"), body)
} else {
  block(width: 100%, fill: rgb(238, 233, 228), inset: (x: 7pt, top: 6pt, bottom: 7pt), radius: 1pt,
    breakable: true, above: 7pt, below: 10pt, {
    set text(size: 9pt)
    set par(first-line-indent: 0pt, hanging-indent: 9pt, justify: false, leading: 2.5pt, spacing: 3.2pt)
    body
  })
}

// A table under a dark title bar: one row per entry, its key in bold blood red on the left, every other row on the
// stat blocks' light ground. On the site, a <table class="roll"> (plus `class`) with the title as caption and each
// key in a <th>.
#let _bar-table(title, keys, rows, key-width: 15pt, key-align: right, row-inset: 3.5pt, gap: (9pt, 10pt),
  class: "roll") = context if target() == "html" {
  html.elem("table", attrs: (class: class), {
    html.elem("caption", title)
    html.elem("tbody", for (key, row) in keys.zip(rows) {
      html.elem("tr", { html.elem("th", key); html.elem("td", row) })
    })
  })
} else {
  // The title bar is the table's header, so a table that runs on into the next column repeats it there.
  block(width: 100%, breakable: true, above: gap.at(0), below: gap.at(1), {
    set text(size: 9pt)
    set par(first-line-indent: 0pt, justify: false, leading: 2.5pt)
    table(columns: (key-width, 1fr), stroke: none, inset: (x: 4pt, y: row-inset), align: (key-align + top, left + top),
      fill: (_, y) => if y > 0 and calc.even(y) { rgb(238, 233, 228) },
      table.header(table.cell(colspan: 2, fill: box-dark, inset: (x: 4.5pt, y: 3pt), align: left,
        text(font: body-font, weight: "bold", size: 11pt, fill: white, hyphenate: false, upper(title)))),
      ..keys.zip(rows).map(((key, row)) => (text(weight: "bold", fill: blood, hyphenate: false, key), row)).flatten())
  })
}

// A table to roll on: one numbered row per result (1, 2, 3…).
#let roll-table(title, ..rows) = _bar-table(title, range(1, rows.pos().len() + 1).map(str), rows.pos())

// A month of a calendar: each row is (when, what), «when» a day or a few words («Desde enero», «En el mes»), left
// empty for more of the same; set a little tighter than a roll table, as twelve of them follow each other. On the
// site, <table class="roll calendar">.
#let calendar-month(title, ..rows) = _bar-table(title, rows.pos().map(r => r.at(0)), rows.pos().map(r => r.at(1)),
  key-width: 48pt, key-align: left, row-inset: 3pt, gap: (7pt, 7pt), class: "roll calendar")

// A place, sidebar or section named without «ver» (in the calendar): italics in the book; on the site,
// <em class="see">, which tools/website.py turns into a link like «ver «…»».
#let see(name) = context if target() == "html" { html.elem("em", attrs: (class: "see"), name) } else { emph(name) }

// ---------------------------------------------------------------------------------------------------------------
// A site of the gazetteer (called site, because place is Typst's own). Its data are arguments, so tools can read them with typst eval (see tools/build.py);
// the text is the body. Field names follow the Core's «Preparar el Escenario».
//
//   name, zone, parish: the 2010 parish (and municipality where it matters), as text
//   kind: a few words of our own on what the place is in 2010 (e.g. "Puerto de carga"); not the Core place types,
//     which fit Caracas badly (Jose, 2026-12-06)
//   coords: (lat, lng) for the map pin; pin: osm-world-map pin type (port, airport, danger, church…)
//   body: what you see there, then its history (plain paragraphs)
//   hope, wound: the «Carácter» pair, Esperanza and Herida, each (title, text)
//   accursed: «Los Malditos aquí» (content): who has interests here, who holds it
//   threats, curses: Amenazas Comunes (array of content) and Maldiciones Comunes (content)
//   complications, boons: arrays of content (Complicaciones, Mejoras)
//   hooks: array of content (Ganchos)
//   examples: «Ejemplo:» sites inside the place, as the Core has them: an array of
//     (name: [..], body: [..], coords: (lat, lng) or none, pin: "..."); each with coords gets its own map pin

#let site(
  name: none, slug: none, zone: none, parish: none, kind: none, coords: none, pin: "generic",
  hope: none, wound: none, accursed: none, threats: (), curses: none, complications: (), boons: (), hooks: (),
  examples: (),
  body,
) = context {
  let web = target() == "html"
  let wrap(tag, attrs, content) = if web { html.elem(tag, attrs: attrs, content) } else { content }
  wrap("section", (class: "site", "data-slug": slug, "data-zone": zone), {
  [#metadata((name: name, slug: slug, zone: zone, parish: parish, kind: kind, coords: coords,
    pin: pin)) <site>]
  heading(level: 2, name)
  // subtitle: what the place is and its parish (Jose, 2026-12-06: no Core place type, no Core page)
  if kind != none or parish != none {
    wrap("div", (class: "subtitle"), par(first-line-indent: 0pt, emph({
      if kind != none [#kind]
      if kind != none and parish != none [. ]
      if parish != none [#parish]
    })))
  }
  wrap("div", (class: "site-body"), body)
  if hope != none or wound != none {
    bar[Carácter]
    if hope != none { par(first-line-indent: 0pt)[#strong[Esperanza: #hope.at(0).] #hope.at(1)] }
    if wound != none { par(first-line-indent: 0pt)[#strong[Herida: #wound.at(0).] #wound.at(1)] }
  }
  if accursed != none { bar[Los Malditos aquí]; accursed }
  if threats.len() > 0 { field[Amenazas Comunes][#threats.join(", ").] }
  if curses != none { field[Maldiciones Comunes][#curses] }
  if complications.len() > 0 { bar[Complicaciones]; bullets(..complications) }
  if boons.len() > 0 { bar[Mejoras]; bullets(..boons) }
  if hooks.len() > 0 { bar[Ganchos]; bullets(..hooks) }
  for (i, ex) in examples.enumerate() {
    wrap("section", (class: "example", "data-index": str(i)), {
      [#metadata((site: slug, index: i, name: ex.name, coords: ex.at("coords", default: none),
        pin: ex.at("pin", default: pin))) <site-example>]
      heading(level: 3)[Ejemplo: #ex.name]
      ex.body
    })
  }
  })
}

// ---------------------------------------------------------------------------------------------------------------
// Art: the image bank (art/bank.yaml, prepared by tools/art_bank.py into build/art/), placed only as the kit's
// guide places illustrations: half-page art bleeding off the top (page 7, art-top) or the bottom (page 8,
// art-bottom) with a torn inner edge, full-height art on the outer side of the page (page 12, art-side), full pages
// of art with a short text (page 5, art-page) and full pages behind the zone openers' titles (page 4,
// zone-opener(art: …)). The torn edge is the kit's own, measured
// from its art frames (build/kit/tear.json), drawn in paper colour over the picture's edge: the pictures stay
// plain JPEGs and the PDF gets no soft masks. Every use is recorded (<art-use>) for the credits page.

#let art-bank = { let b = yaml("/art/bank.yaml"); if b == none { () } else { b } }.fold((:), (d, e) => {
  d.insert(e.id, e)
  d
})
#let art-index = json("/build/art/index.json")
#let _tear = json("/build/kit/tear.json")
#let paper = rgb(253, 252, 253)      // the spreads' paper under the art's torn edges
#let _tear-depth(prof) = calc.max(..prof) * 1pt

// A bank image cropped to cover w × h. The crop keeps `focus` (x, y from 0 to 1 across the picture; from the
// argument, else the bank entry, else the centre) in view. A missing image shows as a grey box with its id.
#let _cover(id, w, h, focus: none, dark: false) = {
  let info = art-index.at(id, default: none)
  if info == none {
    return box(width: w, height: h, fill: luma(55%),
      align(center + horizon, text(fill: white, size: 9pt, font: body-font)[falta la imagen #raw(id)]))
  }
  let f = if focus != none { focus } else { art-bank.at(id, default: (:)).at("focus", default: (0.5, 0.5)) }
  let ratio = info.w / info.h
  let (iw, ih) = if ratio > w / h { (h * ratio, h) } else { (w, w / ratio) }
  box(width: w, height: h, clip: true, place(dx: -(iw - w) * f.at(0), dy: -(ih - h) * f.at(1),
    image("/build/art/" + id + (if dark { "-dark" } else { "" }) + ".jpg", width: iw, height: ih)))
}

// The kit's torn edge along a horizontal side of a picture w wide: a paper-coloured shape that bites up to the
// edge's depth into the picture. `start` shifts where in the kit's edge it begins, so pieces don't repeat it.
#let _tear-h(w, side: bottom, start: 0) = {
  let prof = _tear.h
  let step = _tear.step * 1pt
  let depth = _tear-depth(prof)
  let n = calc.ceil(w / step) + 1
  let edge = range(n).map(i => {
    let o = prof.at(calc.rem(i + start, prof.len())) * 1pt
    (calc.min(i * step, w), if side == bottom { o } else { depth - o })
  })
  let rest = if side == bottom { ((w, depth + 1pt), (0pt, depth + 1pt)) } else { ((w, -1pt), (0pt, -1pt)) }
  polygon(fill: paper, stroke: none, ..edge, ..rest)
}

// The same along a vertical side h high (the kit's tall frame, page 12); side: left or right.
#let _tear-v(h, side: right, start: 0) = {
  let prof = _tear.v
  let step = _tear.step * 1pt
  let depth = _tear-depth(prof)
  let n = calc.ceil(h / step) + 1
  let edge = range(n).map(i => {
    let o = prof.at(calc.rem(i + start, prof.len())) * 1pt
    (if side == right { o } else { depth - o }, calc.min(i * step, h))
  })
  let rest = if side == right { ((depth + 1pt, h), (depth + 1pt, 0pt)) } else { ((-1pt, h), (-1pt, 0pt)) }
  polygon(fill: paper, stroke: none, ..edge, ..rest)
}

// A picture w × h with torn edges on the given sides (top, bottom, left, right: true/false).
#let _art-piece(id, w, h, focus: none, tears: (:), start: 0) = box(width: w, height: h, {
  _cover(id, w, h, focus: focus)
  if tears.at("top", default: false) { place(top + left, _tear-h(w, side: top, start: start)) }
  if tears.at("bottom", default: false) {
    place(top + left, dy: h - _tear-depth(_tear.h), _tear-h(w, side: bottom, start: start + 311))
  }
  if tears.at("left", default: false) { place(top + left, _tear-v(h, side: left, start: start)) }
  if tears.at("right", default: false) {
    place(top + left, dx: w - _tear-depth(_tear.v), _tear-v(h, side: right, start: start + 401))
  }
})

#let _art-use(id) = [#metadata(id) <art-use>]

// Where a piece starts in the kit's edge profile: from its id unless given, so no two pieces tear alike.
#let _start(id, start) = if start != auto { start } else {
  calc.rem(id.codepoints().map(c => str.to-unicode(c)).enumerate().map(((i, u)) => u * (i + 7)).sum(), 997)
}

// Half-page art at the top of the page (kit page 7): across both columns, bleeding off the top and the sides,
// torn along its bottom edge. `height` is the visible height from the top of the page (the kit's frame: 386 pt).
// Before a chapter's level-1 heading it sits above the title, as on the kit's page.
#let art-top(id, height: 386pt, focus: none, start: auto) = book-only(place(top, float: true, scope: "parent",
  clearance: 14pt, context {
    let on-left = _is-left(here().page())
    let m-left = if on-left { 45pt } else { 58.5pt }
    block(width: 100%, height: height - 36pt, place(top + left, dx: -m-left - (if on-left { bleed-x } else { 0pt }),
      dy: -36pt - bleed-y, _art-piece(id, page-width + bleed-x, height + bleed-y, focus: focus,
        tears: (bottom: true), start: _start(id, start))))
    _art-use(id)
  }))

// Half-page art at the bottom of the page (kit page 8): across both columns, bleeding off the bottom and the
// sides, over the folio, torn along its top edge. `height` is the visible height from the bottom of the page (the
// kit's frame: 332 pt).
#let art-bottom(id, height: 332pt, focus: none, start: auto) = book-only(place(bottom, float: true, scope: "parent",
  clearance: 14pt, context {
    let on-left = _is-left(here().page())
    let m-left = if on-left { 45pt } else { 58.5pt }
    block(width: 100%, height: height - 54pt, place(top + left, dx: -m-left - (if on-left { bleed-x } else { 0pt }),
      _art-piece(id, page-width + bleed-x, height + bleed-y, focus: focus, tears: (top: true),
        start: _start(id, start))))
    _art-use(id)
    [#metadata(none) <no-folio>]   // the footer leaves this page without a folio
  }))

// Full-height art on the outer side of the page (kit page 12): it fills the outer column and its margin, bleeding
// off the top, the bottom and the outer edge, torn along its inner edge (the column's inner side); the text runs in
// the other column only. It is a float of the column's full height, so it goes to the next column when the current
// one has text: call it in the column before the outer one (the left column of a right page, or the right column
// of a left page). If it lands in an inner column, a red box says so.
#let art-side(id, focus: none, start: auto) = book-only(place(top, float: true, clearance: 0pt, context {
  let pos = here().position()
  let on-left = _is-left(here().page())
  let col-w = (page-width - 45pt - 58.5pt - 12pt) / 2
  let in-left-col = pos.x < page-width / 3   // a left page's right column starts just short of the middle
  block(width: 100%, height: page-height - 36pt - 54pt - 1pt, if on-left != in-left-col {
    block(width: 100%, height: 100%, fill: red, inset: 8pt,
      text(fill: white, size: 9pt)[art-side «#id» cayó en una columna interior: llámalo una columna antes])
  } else {
    place(top + left, dx: if on-left { -45pt - bleed-x } else { 0pt }, dy: -36pt - bleed-y,
      _art-piece(id, col-w + 45pt + bleed-x, page-height + 2 * bleed-y, focus: focus,
        tears: if on-left { (right: true) } else { (left: true) }, start: _start(id, start)))
  })
  _art-use(id)
  [#metadata(none) <no-folio>]   // the art covers the folio's corner
}))

// A full page of art with a short text over it (kit page 5, «using this pattern for additional material»): the
// picture, in its darkened copy, bleeds off every edge; the text is set as the openers' fiction (white heading
// font, slanted 10°), centred on the page. A float of the whole text area: it takes the next whole page and the
// columns flow on around it. No folio. Never inside a section (Jose, 2026-12-06): the float lands on the next page,
// so a whole page cuts into the entry's text. Used, with an empty text, to fill a page that would be left blank
// before a chapter opener; put #book-only(pagebreak(weak: true)) before it, or it lands on the page before and pushes
// that page's text over.
#let art-page(id, focus: none, body) = book-only(place(top, float: true, scope: "parent", clearance: 0pt, context {
  let on-left = _is-left(here().page())
  let m-left = if on-left { 45pt } else { 58.5pt }
  block(width: 100%, height: page-height - 36pt - 54pt - 1pt, {
    place(top + left, dx: -m-left - bleed-x, dy: -36pt - bleed-y,
      _cover(id, page-width + 2 * bleed-x, page-height + 2 * bleed-y, focus: focus, dark: true))
    place(center + horizon, dx: 51.75pt - m-left, dy: 9pt, box(width: page-width - 180pt, {
      set align(center)
      set text(fill: white, size: 16pt)
      set par(first-line-indent: 0pt, justify: false, leading: 5pt)
      skew(ax: -10deg, heading-text(body))
    }))
  })
  _art-use(id)
  [#metadata(none) <no-folio>]
}))

// The image credits: every photo used in the book, in page order, with its author, licence and source, as the
// licences ask (CC BY and CC BY-SA: credit, licence and link, and a note that the picture was changed).
#let art-credits() = book-only(context {
  let uses = query(<art-use>)
  let seen = ()
  let rows = ()
  for u in uses {
    let id = u.value
    if id in seen { continue }
    seen.push(id)
    let e = art-bank.at(id, default: none)
    if e == none or e.source == "kit" { continue }
    let pages = uses.filter(x => x.value == id).map(x => str(x.location().page())).dedup()
    rows.push((pages, e))
  }
  set par(first-line-indent: 0pt, justify: false, hanging-indent: 9pt, spacing: 3pt)
  set text(size: 8.5pt)
  for (pages, e) in rows {
    let title = e.file.replace(regex("^File:"), "").replace(regex("\.[A-Za-z]+$"), "")
    let via = if e.source == "commons" { "Wikimedia Commons" } else {
      e.source.replace("openverse:", "").replace("flickr", "Flickr")
    }
    let same = if e.licence.contains("SA") [ y publicada bajo la misma licencia]
    let url = e.at("licence_url", default: "")
    let lic = if url in ("", none) [dominio público] else { link(url, e.licence) }
    par[*Pág. #pages.join(", ")*: «#link(e.page, title)», de #e.author, #lic, vía #via\;
      modificada (filtro pictórico)#same.]
  }
  if uses.any(u => art-bank.at(u.value, default: (:)).at("source", default: "") == "kit") {
    par[Las ilustraciones de _Curseborne_ son de Onyx Path Publishing, del paquete de arte del programa de
      contenido comunitario Storypath Nexus, y se usan bajo la licencia de ese programa.]
  }
})

// ---------------------------------------------------------------------------------------------------------------
// The cover and the credits page (Jose, 2026-12-06: «a cover followed by the main credits page»): the book's first two
// pages (book/chapters/portada.typ), so the contents start on page 3 and every later page keeps its side. Book-only:
// the site has its own home and credits pages.

// The cover, as the front of the kit's cover template (kit/layout-templates/cover): a bank photo fills the page («full
// color recommended»), under the template's dark torn corners (build/kit/cover-frame.png, tools/prepare_kit.py); the
// Curseborne logo, the title in CRUMPLED 72 and the Storypath Nexus logo the kit asks for («Don't forget the Storypath
// Nexus logo on your cover!») where the template has them. The template's page is 612 × 792 pt: its measures are
// scaled to ours, and the logo and the title are centred on the page. No folio.
#let cover(id, title, focus: none) = book-only(page(margin: 0pt, columns: 1, background: none, footer: none, {
  let sx = page-width / 612pt
  let sy = page-height / 792pt
  place(top + left, _cover(id, page-width, page-height, focus: focus))
  place(top + left, image("/build/kit/cover-frame.png", width: page-width, height: page-height, fit: "stretch"))
  let logo-w = 446.8pt * sx
  place(top + left, dx: (page-width - logo-w) / 2, dy: 41.7pt * sy,
    image("/build/kit/logo-curseborne.png", width: logo-w))
  // the title's baseline where the template's is (183.8 pt): a line box from baseline to baseline sits on it
  place(top + left, dy: 183.8pt * sy, box(width: page-width, align(center, text(font: title-font, size: 72pt,
    fill: rgb(255, 252, 248), hyphenate: false, top-edge: "baseline", bottom-edge: "baseline", title))))
  place(top + left, dx: 36pt * sx, dy: 626.6pt * sy,
    image("/build/kit/logo-storypath-nexus.png", width: 224.8pt * sx))
  _art-use(id)
}))

// The cover photo's credit for the credits page, from the bank: «fotografía de X (licence), modificada».
#let cover-credit(id) = {
  let e = art-bank.at(id)
  [fotografía de #e.author (#e.licence), modificada]
}

// The credits page, as the kit's (interior template, page 2), on its background (build/kit/credits-bg.jpg): at the
// top left a «Créditos» title and the credits, (label, text) pairs; at the top right the Core's cover and the line
// «requires the Core» (`requires`), which the kit asks for; at the bottom the legal text (`legal`), beside the Onyx
// Path and Storypath Ultra logos. Every measure is the kit's page's (lines placed by their baselines). A left page,
// with a white folio.
#let credits-page(credits, requires: [], legal: []) = book-only(page(
  columns: 1,
  margin: (top: 36pt, bottom: 54pt, inside: 58.5pt, outside: 45pt),
  background: image("/build/kit/credits-bg.jpg", width: page-width, height: page-height),
  footer: context {
    set text(font: folio-font, size: 8pt, fill: white, tracking: 0.3pt)
    let n = here().page()
    if _is-left(n) [#str(n) #h(8pt) CARACAS 2010] else [#h(1fr) CRÉDITOS #h(8pt) #str(n)]
  },
  {
    // a point of the kit's page, from the text area's corner (45, 36) of a left page
    let at(x, y, body) = place(top + left, dx: x - 45pt, dy: y - 36pt, body)
    set text(fill: white, top-edge: "baseline", bottom-edge: "baseline")
    set par(first-line-indent: 0pt, justify: false)
    // the credits: title baseline 46.5 pt, the first line 20.9 pt under it, one line every 17.9 pt
    at(45.4pt, 46.5pt, block(width: 300pt, {
      set block(spacing: 0pt)
      text(size: 15pt, heading-text[Créditos])
      v(20.9pt)
      set text(size: 11pt, hyphenate: false)
      set par(leading: 13pt, spacing: 17.9pt, hanging-indent: 9pt)
      pad(left: 9pt, for (label, body) in credits { par[*#label:* #body] })
    }))
    // the Core's cover, and the line under it centred on it: baselines 260.7 and 276.8 pt
    at(369.4pt, 36pt, image("/build/kit/core-cover.jpg", width: 157.1pt))
    at(448pt - 110pt, 260.7pt, block(width: 220pt, {
      set align(center)
      set par(leading: 16.1pt)
      text(size: 15pt, heading-text(requires))
    }))
    // the legal text: Times 10/12 at 97 % width (here 9.7 pt, which breaks the lines as the kit's), justified,
    // both paragraphs indented, the first baseline 650.4 pt
    at(126pt, 650.4pt, block(width: 421.4pt, {
      set text(size: 9.7pt, lang: "en", region: none, hyphenate: true)
      set par(justify: true, first-line-indent: (amount: 9pt, all: true), leading: 12pt, spacing: 14.9pt)
      legal
    }))
    at(45pt, 676.4pt, image("/build/kit/logo-onyx-path.png", width: 35.4pt))
    at(81.5pt, 674pt, image("/build/kit/logo-storypath-ultra.png", width: 40.2pt))
  },
))

// ---------------------------------------------------------------------------------------------------------------
// Chapter opener (kit page 4): dark page, chapter number and the chapter name set vertically in CRUMPLED, cream.
// Then the fiction page (kit page 5): the kit's Dead Font Walking 16/15 (here the heading font), white, centred,
// slanted 10°.

// The opener's title band, as on the kit's page 4 and the Compact Edition's chapter openers (Jose, 2026-12-06: the
// first version read upwards from the bottom and looked wrong): the chapter number (optional) and the name set
// vertically, reading downwards from the top of the outer edge, over a faint copy of the name half as large again.
// Measured in the kit's PDF: name CRUMPLED 72 pt at 110 % width, colour #FEF8EE at 80 %, baseline 40.75 pt from the
// edge, text starting 27 pt from the top; number Dead Font Walking (here the heading font) 14 pt, white, baseline
// 10.7 pt beyond the name's cap height, starting 13.5 pt further down; copy CRUMPLED 108 pt at 110 %, 33 % in the kit
// and 15 % in the Compact (15 % here, over the dark photos), baseline 12 pt from the edge, starting 23 pt from the
// top. A name broken with \
// stacks its lines inwards, 43 pt from baseline to baseline as in the Compact's «What Do I Do in Curseborne?», so the
// last line stays on the edge. On a right page (zone openers only, which have no number) the band is mirrored: the
// name's cap height lies 40.75 pt from the right edge.
#let _band-lines(body, size, fill) = scale(x: 110%, reflow: true, origin: top + left,
  box(width: 2 * page-height, {   // wide enough that no line wraps; what runs past the page is cut off
    set align(left)
    set text(font: title-font, size: size, fill: fill, hyphenate: false, top-edge: "cap-height",
      bottom-edge: "baseline")
    set par(first-line-indent: 0pt, justify: false, leading: (43 / 72 - 0.515) * size, spacing: 0pt)
    upper(body)
  }))
#let _opener-band(number, title, outer-left: true) = context {
  let name = _band-lines(title, 72pt, rgb(254, 248, 238, 80%))
  if number != none {   // the zones have no number line (Jose, 2026-12-06: no «Recorrido» over the zone name)
    name = stack(spacing: 10.7pt,
      pad(left: 13.5pt, box(text(size: 14pt, fill: rgb(255, 255, 255, 80%), top-edge: "cap-height",
        bottom-edge: "baseline", heading-text(number)))),
      name)
  }
  // Always placed from the left edge: right-aligning a rotated box wider than the page loses it (Typst 0.15.1).
  let at(body, edge, dy) = {
    let band = rotate(90deg, reflow: true, body)
    place(top + left, dy: dy, dx: if outer-left { edge } else { page-width - edge - measure(band).width }, band)
  }
  pdf.artifact(at(_band-lines(title, 108pt, rgb(254, 248, 238, 15%)), 12pt, 23pt))   // decoration, not text
  at(name, 40.75pt, 27pt)
}

// With `art`, a bank image (its darkened copy, so the cream title stays readable) fills the band page, as the kit's
// opener puts an illustration behind the chapter name. `title` may break into lines with \ (a long chapter name
// doesn't fit the band in one line); then give `section`, the running foot's text. In the HTML export the fiction
// becomes a <blockquote class="fiction chapter">, which tools/website.py turns into a chapter page (the zone
// openers' blockquotes have no «chapter» class).
#let chapter-opener(number: none, title: none, theme: "purple", section: none, fiction: none, art: none,
  focus: none) = {
  // (the html module exists only in the HTML export, so it is named only inside this branch)
  context if target() == "html" {
    html.elem("blockquote", attrs: (class: "fiction chapter", "data-theme": theme,
      "data-art": if art != none { art } else { "" },
      "data-focus": if focus != none { focus.map(str).join(" ") } else { "" }), fiction)
  }
  book-only({
  // a page's background reads the state at the page's start, so each theme change goes before its page break
  [#metadata(none) <text-end>]
  theme-state.update("dark")
  // the opener goes on a left page: if the next page is a right one, Typst leaves it blank (dark; the footer leaves
  // out the folio, see _footer). Deciding this in a context on here().page() did not converge: the context's own
  // page moved with the blank page it added.
  pagebreak(weak: true, to: "even")
  page(columns: 1, footer: none, margin: 0pt, {
    [#metadata(none) <opener-page>]
    [#metadata((number: number, name: if section != none { section } else { title })) <toc-chapter>]
    if art != none {
      place(top + left, _cover(art, page-width, page-height, focus: focus, dark: true))
      _art-use(art)
    }
    _opener-band(number, title)
  })
  page(columns: 1, footer: none, margin: (x: 90pt), {
    set align(center + horizon)
    set text(fill: white, size: 16pt)
    set par(first-line-indent: 0pt, justify: false, leading: 5pt)
    skew(ax: -10deg, heading-text(fiction))
    theme-state.update(theme)
    section-state.update(if section != none { section } else { title })
  })
  })
}

// Zone opener for the Recorrido's sections (Jose, 2026-12-06: too many separation pages between zones): one dark
// page with the chapter opener's vertical title band and the fiction beside it, on whichever side comes next.
// With `art`, a bank image fills the page behind the band and the fiction (the kit's opener puts a full-colour
// illustration behind the chapter name), in its darkened version so the white text stays readable.
#let zone-opener(number: none, title: none, theme: "purple", section: none, fiction: none, art: none,
  focus: none) = {
  // (the html module exists only in the HTML export, so it is named only inside this branch)
  context if target() == "html" {
    html.elem("blockquote", attrs: (class: "fiction", "data-theme": theme,
      "data-art": if art != none { art } else { "" },
      "data-focus": if focus != none { focus.map(str).join(" ") } else { "" }), fiction)
  }
  book-only({
  theme-state.update("dark")
  pagebreak(weak: true)
  page(columns: 1, footer: none, margin: 0pt, {
    [#metadata(if section != none { section } else { title }) <toc-zone>]
    if art != none {
      place(top + left, _cover(art, page-width, page-height, focus: focus, dark: true))
      _art-use(art)
    }
    context {
      let on-left = _is-left(here().page())
      _opener-band(number, title, outer-left: on-left)
      place(if on-left { left + horizon } else { right + horizon }, dx: if on-left { 190pt } else { -190pt },
        box(width: page-width - 190pt - 40pt, {
          set align(center)
          set text(fill: white, size: 16pt)
          set par(first-line-indent: 0pt, justify: false, leading: 5pt)
          skew(ax: -10deg, heading-text(fiction))
        }))
    }
    theme-state.update(theme)
    section-state.update(if section != none { section } else { title })
  })
  })
}
