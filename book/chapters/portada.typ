// The cover and the credits page, the book's first two pages (Jose, 2026-12-06: «we need a cover followed by the main
// credits page»), laid out as the kit's cover template and credits page (cover() and credits-page() in the template).
// The cover photo is a bank entry (art/bank.yaml), credited here from the bank and in «Créditos de las imágenes». The
// Spanish text was written by Claude (2026-12-06) for Jose's review. The legal text is the kit's, in English as Onyx
// Path gives it, with the year and the author's name filled in. The last credit is the version and its date (Jose,
// 2026-12-06): raise both by hand before each delivery. Book-only.
#import "../template.typ": *

#let photo = "cover-parque-central-noche"

#cover(photo)[Caracas 2010]

#credits-page(
  (
    ([Autor], [Jose Abelardo Gutierrez]),
    ([Portada], cover-credit(photo)),
    ([Fotografías], [de Wikimedia Commons y de otros archivos abiertos; sus autores y licencias están en «Créditos de
      las imágenes»#context { let m = query(<image-credits>); if m.len() > 0 [ (pág. #m.first().location().page())] }]),
    ([Mapas], [con datos de © colaboradores de OpenStreetMap (ODbL) y el relieve SRTM (USGS)]),
    ([Plantilla, fondos y logotipos], [del kit de contenido comunitario de Storypath Nexus, de Onyx Path Publishing]),
    ([Versión], [0.2 (7 de diciembre de 2026)]),
  ),
  requires: [Requiere el uso del Libro de Reglas de Curseborne],
  legal: [
    This product was created under license. STORYPATH SYSTEM, STORYPATH NEXUS COMMUNITY CONTENT PROGRAM, and all
    related game line terms and logos are trademarks of Onyx Path Publishing. All setting material, art, and trade
    dress are the property of Onyx Path Publishing. #box[www.theonyxpath.com]

    This work contains material that is copyright Onyx Path Publishing. Such material is used with permission under
    the Community Content Agreement for Storypath Nexus Community Content Program. All other original material in
    this work is copyright 2026 by Jose Abelardo Gutierrez and published under the Community Content Agreement for
    Storypath Nexus Community Content Program.
  ],
)
