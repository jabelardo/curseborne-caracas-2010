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
    ([Versión], [0.5 (8 de diciembre de 2026)]),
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
