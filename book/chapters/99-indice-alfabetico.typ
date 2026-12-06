// Alphabetical index, the book's last pages, after the appendices (Jose, 2026-12-06), so it is not an appendix itself.
// Book-only: the site has no pages to point to. The entries come from tools/book_index.py (book/index.yaml and the
// book PDF; see the template's alphabetical-index()): edit book/index.yaml, not this file.
#import "../template.typ": *

#book-only({
  pagebreak(weak: true)
  chapter(theme: "purple", section: "Índice alfabético")
  page(columns: 3, {
    [#metadata((number: none, name: "Índice alfabético")) <toc-chapter>]   // its line in the contents
    [#metadata(none) <index-start>]
    heading(level: 1)[Índice alfabético]
    alphabetical-index()
  })
})
