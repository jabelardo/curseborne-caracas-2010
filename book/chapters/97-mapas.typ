// Appendix «Mapas» (Jose, 2026-12-06: «go with the recommended maps»): the region, the valley across a spread, El
// Centro larger, and a schematic of the Metro in 2010. Base layers by tools/maps.py (OpenStreetMap and SRTM data,
// settings in book/maps.yaml); pins, names and keys by the template (map-canvas, map-key, map-spread, metro-map;
// Metro data in book/metro-2010.yaml). The Spanish text was written by Claude (2026-12-06) for Jose's review.
// Book-only: the site has its own maps. The spread must start on a left page, so the Metro page goes before it when
// the appendix starts on a left page and after El Centro when it starts on a right one: no page is left blank.
#import "../template.typ": *

#let full = page-height - 94pt      // the text area's height, less a little: a float this tall fills a page
#let framed(body) = box(stroke: 0.5pt + ink, body)
#let credit = align(right, text(size: 6pt, map-credit))

// the map of the region at the top of the appendix's first page; its key and the zones' colours go in the right
// column under it
#let region-map = place(top, float: true, scope: "parent", clearance: 12pt, block(width: 100%, {
  heading(level: 2)[Caracas y sus alrededores]
  framed({
    map-canvas("region")
    place(bottom + left, dx: 6pt, dy: -6pt, map-scale("region", 20, 2, [20 km]))
  })
  v(1pt)
  credit
}))

// The Metro schematic with its legend in the empty corner right of Line 3, and its text: the website shows them
// too (tools/website.py imports both)
#let metro-figure = box({
  metro-map()
  place(top + left, dx: 8pt + 16.3 * 21.5pt, dy: 54pt + 2.4 * 24pt, metro-legend())
})

#let metro-text = [
    La línea 1 cruza el valle de oeste a este, de Propatria a Palo Verde. La 2 sale de El Silencio hacia el suroeste
    y en Mamera se abre en dos ramales, a Zoológico y a Las Adjuntas, donde empieza el Metro de Los Teques. La 3 baja
    de Plaza Venezuela hacia el sur, hasta La Rinconada, de donde sale el tren a los Valles del Tuy. La 4, abierta en
    julio de 2006, corre al sur de la 1 entre Capuchinos y Zona Rental; desde entonces, el tramo de la línea 2 entre
    El Silencio y Capuchinos funciona como un ramal aparte.

    En 2010 la red crece: el 9 de enero abren Los Jardines, Coche y Mercado, en la línea 3, y el 20 de enero el
    Metrocable sube de Parque Central al cerro de San Agustín. La estación Miranda se llamaba Parque del Este
    hasta 2008. El Metro de Los Teques va sin paradas de Las Adjuntas a Alí Primera, antes El Tambor, y el tren corre
    cuarenta y un kilómetros, casi todos en túneles, de la estación Libertador Simón Bolívar, junto a La Rinconada,
    hasta Cúa. Todavía no existen la línea 5, el Cabletren de Petare ni el Metrocable de Mariche.
]

#let metro-page = {
  pagebreak(weak: true)
  place(top, float: true, scope: "parent", clearance: 0pt, box(width: 100%, height: full, {
    heading(level: 2)[El Metro en 2010]
    v(4pt)
    metro-figure
    v(10pt)
    set text(size: 9pt)
    set par(leading: 1.8pt, spacing: 5pt)
    columns(2, gutter: 12pt, metro-text)
  }))
}

#let valley-spread = {
  pagebreak(to: "even", weak: true)
  context {
    let centro = map-places().filter(p => p.zone == "centro")
    let pages = query(<map-centro>).map(m => m.location().page())
    let note = [Los lugares #centro.first().n a #centro.last().n, de El Centro, están en el mapa de El Centro de
      Caracas#if pages.len() > 0 [ (pág. #pages.first())]. Los demás lugares dentro de su recuadro llevan aquí su
      número y su página.]
    map-spread("valle",
      over: (
        place(top + left, dx: 12pt, dy: 10pt, { set text(fill: white); heading(level: 2)[El valle de Caracas] }),
        place(bottom + right, dx: -8pt, dy: -8pt, map-scale("valle", 5, 5, [5 km])),
      ),
      under: (
        map-key("valle", ("oeste", "sur", "este"), height: full - 555pt - 12pt, note: note),
        {
          map-key("valle", ("cerros", "avila", "litoral"), height: full - 555pt - 12pt)
          place(bottom + right, credit)
        },
      ),
      mark: [#metadata(none) <map-valle>])
  }
}

#let centro-page = {
  pagebreak(weak: true)
  place(top, float: true, scope: "parent", clearance: 0pt, box(width: 100%, height: full, {
    [#metadata(none) <map-centro>]
    heading(level: 2)[El Centro de Caracas]
    v(2pt)
    framed({
      map-canvas("centro")
      place(bottom + left, dx: 6pt, dy: -6pt, map-scale("centro", 0.5, 5, [500 m]))
    })
    v(1pt)
    credit
    v(6pt)
    map-key("centro", ("centro", "oeste", "sur", "avila"), cols: 3)
  }))
}

#book-only({
  pagebreak(weak: true)
  chapter(theme: "purple", section: "Apéndice")
  [#metadata((number: [Apéndice], name: "Mapas")) <toc-chapter>]   // its line in the contents
  [#metadata(none) <index-text-end>]   // tools/book_index.py reads the book for mentions up to here
  [#metadata(none) <maps-start>]       // the first page's side, read below (here() would read the pages it makes)
  heading(level: 1)[Apéndice: Mapas]
  region-map

  [Estos mapas sirven para ubicar los lugares del Recorrido. Cada lugar que tiene un punto en el mapa lleva un número,
  que sigue el orden del libro, y el color de su zona; la clave de cada mapa da su nombre y su página, y en el PDF el
  número y la clave llevan a su entrada.

  El primer mapa muestra la región: Caracas, el Litoral y la periferia. El valle de Caracas, con la costa de Vargas al
  otro lado del Ávila, ocupa una doble página. El Centro, donde los lugares se apiñan alrededor de la plaza Bolívar,
  tiene su propio mapa, más de cerca. El plano del Metro muestra la red como estaba en 2010.

  Los mapas se dibujaron con datos de OpenStreetMap y con el relieve de la misión SRTM. Esos datos son de hoy: alguna
  calle, alguna urbanización o algún edificio puede ser posterior a 2010. Donde el mapa y el libro no coincidan, vale
  lo que dice el libro.]

  colbreak()
  zone-legend()
  v(8pt)
  map-key("region", ("litoral", "periferia"), cols: 1,
    note: [En el mapa de la región solo van los lugares que quedan fuera del valle:])

  context {
    let left-start = calc.even(query(<maps-start>).first().location().page())
    if left-start { metro-page }
    valley-spread
    centro-page
    if not left-start { metro-page }
  }
})
