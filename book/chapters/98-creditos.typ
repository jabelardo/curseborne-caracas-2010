// Image credits, an appendix at the end of the book (Jose, 2026-12-06): on its own page, with its own theme and
// «Apéndice» in the running foot, so it doesn't read as part of the last zone. The intro text was written by Claude
// (2026-12-06) for Jose's review; the list itself is made by art-credits() from art/bank.yaml, in page order, with
// what each licence asks for. tools/website.py finds the credits by this heading. The alphabetical index comes after
// it (Jose, 2026-12-06).
#import "../template.typ": *

#book-only({
  pagebreak(weak: true)
  chapter(theme: "purple", section: "Apéndice")
  [#metadata((number: [Apéndice], name: "Créditos de las imágenes")) <toc-chapter>]   // its line in the contents
  [#metadata(none) <index-text-end>]   // tools/book_index.py reads the book for mentions up to the appendices
  [#metadata(none) <image-credits>]    // its page, for the credits page (chapters/portada.typ)
})

= Apéndice: Créditos de las imágenes

Las fotografías de este libro vienen de Wikimedia Commons y de otros archivos abiertos, con licencias que permiten
usarlas y modificarlas. Todas pasaron por un filtro que las acerca a la pintura, y algunas se recortaron; las que
tienen licencia Creative Commons Compartir Igual se publican aquí bajo esa misma licencia.

// the appendix maps' sources (book only: the site's maps credit their own tiles); ragged like the list, unhyphenated
#book-only({
  set text(hyphenate: false)
  set par(justify: false)
  [Los mapas del apéndice se dibujaron con datos de OpenStreetMap, © colaboradores de OpenStreetMap, disponibles bajo
  la Open Database License (openstreetmap.org/copyright), y con el relieve de los datos SRTM, cortesía del U.S.
  Geological Survey, tomados de Terrain Tiles (AWS Open Data).]
})

#art-credits()
