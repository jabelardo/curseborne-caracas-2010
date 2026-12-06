// Image credits, an appendix at the end of the book (Jose, 2026-12-06): on its own page, with its own theme and
// «Apéndice» in the running foot, so it doesn't read as part of the last zone. The intro text was written by Claude
// (2026-12-06) for Jose's review; the list itself is made by art-credits() from art/bank.yaml, in page order, with
// what each licence asks for. tools/website.py finds the credits by this heading.
#import "../template.typ": *

#book-only({
  pagebreak(weak: true)
  chapter(theme: "purple", section: "Apéndice")
  [#metadata((number: [Apéndice], name: "Créditos de las imágenes")) <toc-chapter>]   // its line in the contents
})

= Apéndice: Créditos de las imágenes

Las fotografías de este libro vienen de Wikimedia Commons y de otros archivos abiertos, con licencias que permiten
usarlas y modificarlas. Todas pasaron por un filtro que las acerca a la pintura, y algunas se recortaron; las que
tienen licencia Creative Commons Compartir Igual se publican aquí bajo esa misma licencia.

#art-credits()
