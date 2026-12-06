// Alphabetical index, an appendix after «Historias» and before the image credits (the plan's appendix index).
// Book-only: the site has no pages to point to. The entries come from tools/book_index.py (book/index.yaml and the
// book PDF; see the template's alphabetical-index()): edit book/index.yaml, not this file.
#import "../template.typ": *

#book-only({
  pagebreak(weak: true)
  chapter(theme: "purple", section: "Apéndice")
  page(columns: 3, {
    [#metadata((number: [Apéndice], name: "Índice alfabético")) <toc-chapter>]   // its line in the contents
    [#metadata(none) <index-start>]   // tools/book_index.py reads the book for mentions up to here
    heading(level: 1)[Apéndice: Índice alfabético]
    alphabetical-index()
  })
})
