# Changelog

## Unreleased

- Project started (2026-12-06):
  - the source books and the community kit are kept out of git;
  - notes on the sources, the existing canon and the kit;
  - the plan and Jose's decisions (`notes/plan.md`).
- Book template in Typst matching the Storypath Nexus community kit:
  - page geometry, fonts, chapter colour themes from the kit's spreads, running feet;
  - headings in Dead Font Walking with the Spanish letters drawn in Typst;
  - titles (headings, field bars, sidebar titles, chapter names) never split a word across lines (Jose);
  - sidebars, field bars, bullets;
  - `#site(...)` gazetteer entries;
  - `#lr(<label>)` page references to the Spanish Libro de Reglas.
- Build (`tools/build.py`): book PDF, place data and osm-world-map pins.
- `#site(...)` gained `parish`, «Los Malditos aquí» (`accursed`) and «Ejemplo:» sites (`examples`, each with an
  optional map pin), as in the plan's entry format; the build writes the example pins too.
- El Litoral pilot (2026-12-06): `book/chapters/01-coast.typ` rewritten with eight places, walked west to east:
  the autopista and the carretera vieja, Planta Tacoa, Maiquetía, the port, La Guaira vieja, the Hacienda Buena
  Vista (Knoche), Macuto y Caraballeda, Carmen de Uria. Research notes in `notes/research/`.
- El Litoral fact check (2026-12-06, `notes/research/litoral-facts.md`):
  - the old viaduct collapsed by itself (19 March 2006), it was not demolished;
  - the airport's 1945 building is the general-aviation terminal, not the national one;
  - the port is in Maiquetía parish and is the country's second;
  - the Castillete was a truck park in 2010;
  - the Knoche mausoleum was restored with fake mummies in 2009 (the hook now concerns the house ruins);
  - Carmen de Uria is remembered on 15 December; Arrecifes, not Arrecife;
  - every map pin now uses checked coordinates; three are approximate. The mausoleum has its own pin.
- Plan: a later chapter of folklore antagonists, from traditional and urban legends (Jose).
- Jose's wording: the coast's first rule is «nadie entra por Maiquetía sin que nadie lo sepa».
- Rule change (Jose): landmarks get full entries with plots even when a character's story uses them; canon facts
  stay true. The coast's Boquerón tunnel lost its nod to a player character and became a full liminality.
- Coast chapter: the Custodios at Tacoa now match the Core (they act like the sun, handing out life and death).
- El Centro (2026-12-06): `book/chapters/02-centro.typ`, twelve places walked from the plaza Bolívar west, north,
  east and south: the plaza Bolívar, the edificio La Francia, the Palacio de las Academias, the basílica de Santa
  Teresa, El Silencio and the avenida Baralt, the Panteón Nacional, La Pastora, the Torre de David, Bellas Artes,
  Parque Central, the Nuevo Circo and San Agustín, El Helicoide. Facts checked in `notes/research/centro-facts.md`.
  Parque Central and the Torre de David have full entries (the landmark rule); the canon facts stay true.
- The zone openers now read «Recorrido» instead of «Capítulo uno»; El Centro comes before El Litoral in the book.
- Template: a chapter opener adds its own blank page (dark, no folio) when it needs one to land on a left page.
  Before, the blank page that Typst added printed a folio on the dark background.
- El Oeste (2026-12-06): `book/chapters/03-oeste.typ`, eleven places walked from El Calvario west through Catia, up to
  El Junquito, down to La Yaguara, east to El Paraíso and back west along the Guaire: El Calvario (with Caño
  Amarillo), El 23 de Enero, Catia, El Manicomio (the Hospital Psiquiátrico de Lídice), El Junquito, La Yaguara, El
  Pérez Carreño, El Paraíso, La UCAB y La Vega, Antímano, Caricuao. Facts checked in `notes/research/oeste-facts.md`.
  The book now runs El Centro, El Oeste, El Litoral (48 pages).
- The year-calendar sidebars of El Centro and El Oeste are replaced by short history sidebars, as on the coast (Jose:
  the lists were too long and not useful for play): «El terremoto de 1812» and «El 27 de febrero» (the Caracazo).
  The 2010 dates stay in the entries and in the research notes.
  Not in the research notes, from general history: 19 April 1810 fell on a Holy Thursday too; the royalist clergy's
  «castigo de Dios»; Bolívar's line in the ruins of San Jacinto (told as «cuentan»); the Caracazo starting in
  Guarenas over bus fares after the fuel rise; the suspended guarantees and the curfew.
- Fewer separation pages between zones (Jose): each Recorrido zone now opens on one dark page, on whichever side
  comes next, with the vertical title band on the outer edge and the fiction beside it (`zone-opener` in the
  template). Before, each zone took two or three pages: a blank page to reach a left page, the title page and a
  fiction page. The two-page `chapter-opener` stays for the real chapters. The book went from 48 to 43 pages.
  - The zone openers no longer print «Recorrido» above the zone name (Jose); the number line is optional in the
    template and only the real chapters will have one. The title band is now placed by its rotated size (the number
    line used to fall off the page).
  - The Litoral and Centro fiction got line breaks to fit the narrower box; no words changed.
- El Oeste: the Muerta who leads the dead of the 23 de Enero is now «la señora Petra», not «la señora Chela»: the
  Personajes book already has a Doña Chela, the Muerta of the Corte Malandra altars at the Cementerio General del Sur.
- Place subtitles (Jose): no more Core place types. Forced onto Caracas they misled: El Paraíso as «Villas de Lujo»,
  the Torre de David as «Distrito Corporativo», Parque Central as «Suburbios». Each entry's `kind` is now a few words
  of our own on what the place is in 2010, such as «Rascacielos inconcluso e invadido». `kind-ref` is gone from the
  template and the entries.
- El Sur (2026-12-06): `book/chapters/04-sur.typ`, nine places walked from the Ciudad Universitaria south through Los
  Chaguaramos and Santa Mónica, east to the Bello Monte morgue, west to the Cementerio General del Sur and down the
  valley of the río El Valle: La Ciudad Universitaria, Los Chaguaramos y Santa Mónica, La morgue de Bello Monte, El
  Cementerio General del Sur, La Bandera, El Valle, Los Próceres y Fuerte Tiuna, Coche y La Rinconada, La Mariposa.
  Purple theme. Facts checked in `notes/research/sur-facts.md`. The book now runs El Centro, El Oeste, El Sur, El
  Litoral (58 pages).
  - Names changed while drafting to avoid canon: the Nefilim ticket seller is Rufino Quintero (the Personajes book has
    Eleazar Guaita), and the Coche tipster is don Arsenio Sifontes (Pacheco and Ramiro are taken).
- El Centro: the Nefilim keeper of the plaza Bolívar truce is now «doña Clementina Mijares», not «doña Eloína
  Mijares»: the Personajes book already has Misia Eloína, the Sombras elder of the La Florida wakes.
- El Este (2026-12-06): `book/chapters/05-este.typ`, eleven places walked east along the valley floor from Plaza
  Venezuela to Petare: Plaza Venezuela y Sabana Grande, Chacaíto y La Florida, El Rosal, Chacao, Altamira y La
  Castellana, Los Palos Grandes, El Country Club, El Parque del Este y La Carlota, Los Ruices y Boleíta, El casco de
  Petare, Los barrios de Petare. Teal theme. Facts checked in `notes/research/este-facts.md`. The hills of Baruta and
  El Hatillo are a separate zone, Los Cerros (plan decision 13). The book now runs El Centro, El Oeste, El Sur, El
  Este, El Litoral (76 pages).
  - Names changed while drafting to avoid canon and the other zones: Pantaleón Sotillo (Oeste has Rosalba
    Uzcátegui), Marisela Bracho (canon has an Ochoa), Fermín Mendible (canon has Ovidio «el Gocho» Contreras), Teófilo
    Antequera (canon has Wilmer Colmenares), Cruz Figuera (canon has Kevin «Cero» Marcano), Saúl Ledezma (Saúl Pineda
    read like the Ruiz Pineda barrio).
- Los Cerros (2026-12-06): `book/chapters/06-cerros.typ`, eleven places in the hills of Baruta and El Hatillo
  (plan decision 13), walked south across the Guaire from Las Mercedes, east to El Cafetal, south-west to the casco
  of Baruta and its barrios, down the motorway to Prados del Este, to the Simón Bolívar in Sartenejas, then through
  El Hatillo: Las Mercedes, El Tamanaco y Valle Arriba, El Cafetal y Chuao, El casco de Baruta, Las Minas de Baruta,
  Prados del Este y La Trinidad, La Universidad Simón Bolívar, El casco de El Hatillo, La Lagunita y Alto Hatillo, El
  Cementerio del Este, El Volcán y los caseríos. Blue theme. Facts checked in `notes/research/cerros-facts.md`. The
  book now runs El Centro, El Oeste, El Sur, El Este, Los Cerros, El Litoral (94 pages).
  - The CCCT and the Cubo Negro are in Municipio Chacao, not Baruta: the El Cafetal entry says so in its parish line.
    The Cementerio del Este is in El Hatillo; El Volcán's peak is in El Hatillo and its antennas in Baruta.
  - The sidebar «El cerro y los cerros», on the word's two meanings in Caracas (the hill and the barrio), asked for
    by Jose.
  - Names changed while drafting to avoid the other zones: the Gaki doctor is Gonzalo Báez (El Este has Ernesto
    Maragall), the Munificente of La Trinidad is don Evaristo Sanoja (El Este has Bernardo Arismendi), and the
    Custodio of El Volcán is Venancio Camejo.
- Plan decision 14 (Jose): the book gives no number of Malditos; it says Caracas has a few more than the rest of the
  country, who came from the interior like everyone else («Caracas es Caracas y lo demás es monte y culebra»). The
  estimate (about 300 in the valley and the coast) stays in `notes/research/accursed-density.md` with the research
  behind it; `notes/research/names.md` holds the research on Venezuelan first names.
- Research for the tone and the «Fuentes de inspiración» (Jose, 2026-12-06): the new Latin American Gothic
  (`notes/research/gothic-latam.md`), Venezuelan gothic, horror and dark-urban works (`gothic-venezuela.md`) and
  Venezuelan folklore, legend and folk religion (`folklore.md`). From them, `notes/style-guide.md`: rules for the
  book's prose and a draft «Fuentes de inspiración» for the Introducción (Claude's text, not placed yet).
- El Centro: «Las Rapaces» → «Los Rapaces» (twice), as the Core names the Serpientes Emplumadas.
- Template: a title word that holds a drawn letter (Á, É, Í, Ó, Ú, Ü, Ñ, ¿, ¡) now sits in one box, so a line can't
  break beside the drawn letter. Before, «Bárbaro» and «Mónica» split as «BÁ / RBARO» and «SANTA MÓ / NICA».
- El Ávila (2026-12-06): `book/chapters/07-avila.typ`, eight places on the mountain, walked west to east: El
  Camino de los Españoles, Los Venados, El Teleférico, El Hotel Humboldt, Galipán, Sabas Nieves, La Silla de Caracas,
  El pico Naiguatá. San Bernardino, at the foot of the mountain, will open the zone when its research is in. Purple
  theme. Facts checked in `notes/research/avila-facts.md`. The book now runs El Centro, El Oeste, El Sur, El Este,
  Los Cerros, El Ávila, El Litoral (107 pages).
  - Sources disagree, so the text hedges: where the José Martí crashed in 1956 («cerca de la Silla, según unos, y
    más al oeste, según otros»); the dates of the Los Venados casona («según la historia que cuenta el parque»); the
    years of the Mesteatti legend (the ruins are spelt Mesteatti, the 2004 legend Mestiatti; the book uses the
    first). The 1872 rockets from the Silla are credited to James Mudie Spence's party, as the source has it.
- El Este, Chacao: the palmeros were wrong for 2010. The entry said they came down from the Ávila «como todos los
  años»; in March 2010, with the mountain burnt and closed, they cut their palms in Barlovento (Salmerón, Cúpira, San
  José) on 24–25 March and came down Sabas Nieves only symbolically on Saturday 27 March (El Universal, 18 and 25
  March 2010). The last body sentence and the first hook are rewritten to match: don Ceferino says the Barlovento
  palms don't hold the pact.
- El Centro: the head paragraph now names the plaza Bolívar («los edificios que rodean la plaza Bolívar»); before,
  «la plaza» was unclear (Jose).
- Plan decisions 15 and 16 (Jose, 2026-12-06): which real people can be named (politicians who died in 2010 or
  before; dead famous people who are not controversial or political; living ones only after asking Jose; the
  «Fuentes de inspiración» names its authors), and the metro-area gaps to add (decision 16 in `notes/plan.md`).
  Los Cerros now names Carlos Andrés Pérez.
- La periferia (2026-12-06, plan decision 16): `book/chapters/08-periferia.typ`, a short section after El Litoral,
  with four places: Los Teques y San Antonio de los Altos, Guarenas y Guatire, Los Valles del Tuy, La Colonia Tovar.
  Each entry has a body, «Los Malditos aquí», two Ganchos and two «Ejemplo:» sites, without the other field bars of
  the full zones. Blue theme. Facts checked in `notes/research/periferia-facts.md`. The book now has 113 pages.
- `notes/research/names.md` §8–9: first names and surnames ranked by how common they are (muy comunes, comunes, menos
  comunes, raros pero reales), with first names by decade of birth and names tied to one period. No Caracas counts
  could be reached (the phone directory is not online); the counts are national (CNE 2013, Forebears, a cédula
  dataset by year of birth). Surnames that point at one famous living person are left out.
- The metro-area gaps of plan decision 16 (2026-12-06), as full entries:
  - El Ávila opens with San Bernardino (examples: El Hotel Ávila, La Quinta de Anauco);
  - El Centro: La Candelaria (after La Torre de David) and Altagracia (after El Silencio), which points to El
    Silencio for Miraflores and to La Pastora for the Cuartel San Carlos instead of repeating them;
  - El Oeste: Macarao, after Caricuao (Las Adjuntas stays in Caricuao);
  - El Este: La Urbina, El Marqués y Macaracuay, after Los Ruices y Boleíta, and the Sheikh Ibrahim mosque as a third
    example in Plaza Venezuela y Sabana Grande;
  - El Litoral: Naiguatá and «Los extremos de la costa» (Chichiriviche de la Costa and Chuspa), after Carmen de Uria.
  - Facts checked in `notes/research/gaps-libertador-facts.md` and `gaps-sucre-coast-facts.md`. The book now has 123
    pages, 81 places and 132 examples.
  - Unknown for 2010, so the text either hedges or assumes, for Jose to check: the Hotel Ávila is assumed to be open
    (no dated 2010 source; it closed in 2024); the church of Curucay is assumed still closed (closed in 1996); the
    Hospital Domingo Luciani's 1987 opening comes from a blog («dicen»); the October 2010 landslide that cut Chuspa off
    is a search snippet («según contó la radio de Chuspa»); the Macaracuay kidnapping is dated «un viernes de
    noviembre» (probably the 12th).
- El Este: the Sambil La Candelaria was not expropriated in December 2008; the government ordered it stopped then, the
  expropriation decree came on 2 November 2010, and it opened as a refuge for flood victims on 2 December 2010. The
  body line and La Flaca's hook are corrected, and La Candelaria's first hook picks up the refuge.
- Implicit names made explicit (Jose, 2026-12-06, after an audit of places, institutions and people the text
  described without naming; real people under plan decision 15):
  - Places: the casa de José María España (La Guaira), the Macuto Sheraton (three times in Macuto y Caraballeda), the
    plaza Bolívar (Palacio de las Academias), the avenida Páez (three times in El Paraíso), the avenida Teherán
    (UCAB), the terminal de La Bandera and the vieja Calle Real (El Sur), the quebrada Chacaíto (Country Club), the
    autopista de Prados del Este (El Cafetal) and the autopista Francisco Fajardo (El Este's head, its first mention
    in the book). Events: the Caracazo (twice at the Nuevo Circo).
  - Institutions: the UCV, the Corte Interamericana de Derechos Humanos, the Policía Nacional Bolivariana, Sidetur,
    RCTV, El Nacional.
  - Real people, all dead: Marcos Pérez Jiménez (seven passages in El Centro, El Oeste and El Sur), Carlos Andrés
    Pérez and Rafael Caldera (once more each in Los Cerros), José Gregorio Hernández, Francisco Linares Alcántara (as
    the rumour about Knoche, which the text says can't be proved), David Brillembourg, Gio Ponti, Cornelis Zitman,
    Ernesto Mayz Vallenilla, Arthur Froehlich, George Foreman and Ken Norton, the cacique Tamanaco, Baltasar de León,
    Ruy Fernández de Fuenmayor.
  - Correction: Chacao's 1641 line said a governor proposed rebuilding Caracas in Chacao. Spanish and English
    Wikipedia say the Ayuntamiento proposed it and the governor, Ruy Fernández de Fuenmayor, opposed it; the line now
    says so.
  - Left unnamed, not confirmed: the quebrada that took Reverón's Castillete in 1999; the barrio across the quebrada
    from the Country Club (perhaps Chapellín); the acting president of 1892 at the Manicomio (Guillermo Tell Villegas
    or his nephew Villegas Pulido, who held the office that year in turn); the governor who made El Hatillo a parish
    in 1784; La Planta's avenue (the notes say only «El Paraíso's main avenue», so «la avenida principal» stays).
    The sculptor of the USB's _La lucha del hombre por la cima_ (born 1944) and the artist of the Mástiles in Las
    Mercedes stay unnamed until Jose decides.
- Image bank (Jose, 2026-12-06), placed only in the kit guide's layouts (`Curseborne_CommunityContent_Interior.pdf`):
  - `art/bank.yaml`: photos from Wikimedia Commons, only CC0, public domain, CC BY or CC BY-SA, each with author,
    licence, source and the place it is for, plus the kit art pack's Family portraits and scenes. It keeps vetted
    alternates too; the chapters use only some. The photos were chosen against a brief: no identifiable people, no
    famous living people, no political murals or propaganda, nothing visibly later than 2010 (the agents' caveats
    are kept as `note:`).
  - `tools/art_bank.py` (a build step): downloads each photo used once, as its original from Wikimedia's CDN, after
    checking its licence again; one API query for all new files; the project's site as contact in the User-Agent
    (Jose). Each photo gets a light painterly filter: Kuwahara (radius 5 at 2200 px), a light oil-paint pass, the
    photo's own brightness, contrast and saturation given back (Jose: the first filter made the photos too dull),
    a faint canvas grain and a barely visible vignette. Photos for openers and art pages also get a darkened copy,
    darkened to a set brightness with capped highlights so white text stays readable.
  - Template, one function per layout of the guide: `zone-opener(art: …, focus: …)` (page 4), `#art-page` (page 5,
    full-page art with a short centred text, no folio), `#art-top` (page 7, top half, torn bottom edge),
    `#art-bottom` (page 8, bottom half, torn top edge, hides the folio) and `#art-side` (page 12, a full-height panel
    on the outer side, torn inner edge, no folio). The torn edges are the kit's own, measured from its art frames into
    `build/kit/tear.json` by `tools/prepare_kit.py`, and drawn in paper colour over plain JPEGs (no soft masks).
  - Every zone has an opener photo, an `#art-top` at its start and one to three more bands or panels at its places.
    Each zone also had an `#art-page` quoting a legend of a nearby entry; they are out (Jose): the float lands on
    the next page, so a whole page cut into the middle of an entry. `#art-page` stays in the template, unused. Some
    bands are shorter than the guide's frame (226–413 pt instead of 386 or 332) so that each chapter ends on a full
    page; `#art-side` panels sit in El Centro's Helicoide, at El Oeste's end and in El Ávila's Silla.
  - Not placed: the kit art. The guide has no layout for cut-out figures, and the art pack's images are too small for
    the full-width and full-page frames. The entries stay in the bank.
  - «Créditos de las imágenes» (`book/chapters/99-creditos.typ`), at the end, listing every photo used, in page
    order, with title, author, licence and links, «modificada (filtro pictórico)» and, for CC BY-SA, «publicada bajo
    la misma licencia»; plus a line for the kit. The book now has 132 pages.
- Website (2026-12-06, `tools/website.py`, `site/`):
  - the template marks fiction, places, «Ejemplo:» sites, sidebars and field bars in Typst's HTML export (the PDF is
    unchanged, checked page by page);
  - the export is cut into a home page, 8 zone pages, 81 place pages, a city map and a credits page (92 pages,
    193 pins, the 34 photos the book uses);
  - maps with Leaflet 1.9.4 and keyless tiles (OpenStreetMap, the same under a dark filter, OpenTopoMap); CARTO's
    tiles were dropped because they now ask for an API key; pins in each zone's colour with a glyph per type;
  - «ver «X»» becomes a link; broken links and unknown names are reported.
  - published on GitHub Pages (Jose, 2026-12-06), https://jabelardo.github.io/curseborne-caracas-2010/, from the `gh-pages`
    branch (`tools/publish_site.py`); the credits page reads «Las fotografías de este sitio».
  - the maps open in «Claro» (Jose); the «Mapa» link in the top bar looks like the zone links (it was always
    bold, as if it were the current page).
- Character names checked against `notes/research/names.md` (Jose, 2026-12-06): 21 of the 84 invented
  characters with a name that no other project uses were renamed, so that the cast is a fair sample of the names
  research (more muy comunes and comunes, rare names kept where the character's age, region or origin calls for
  them) and no name repeats canon, a player character, another character of the book or a real person in it:
  - El Litoral: el Catire Arismendi → Zambrano; el viejo Teófilo Brito → Ramón; Eleuterio Ponte → Cedeño;
  - El Centro: the watchmaker's alias «Ramiro» → «Julio» (canon has a Ramiro);
  - El Oeste: licenciada Nubia Sarmiento → Milagros Díaz; oficial Rafaela Ibarra → Johana Ramírez; la señora Carmen
    of the Catia market → la señora Ramona (canon has a Doña Carmen); doctora Ivonne Lamas → Luisa Torres; Yamileth
    Briceño → Yamileth González;
  - El Sur: profesora Ruth Albornoz → Nancy Albornoz; licenciado Abdón Peraza → César Peraza; coronel Heriberto
    Lander → Héctor Lander; ingeniero Teodardo Rivas → Édgar Álvarez;
  - El Este: Ezequiel Montenegro → Daniel Molina; señora Amparo Lindarte → Amparo Núñez (Amparo stays: she gives
    asylum);
  - Los Cerros: profesora Celeste Monasterios → Xiomara Silva; Ciro Paredes → Franklin Paredes;
  - El Ávila: Ermelindo Salas → Víctor Moreno; sargento Nubia Carreño → Yelitza Salazar; Jhonatan Mendible → Darwin
    Mendible (canon has a Jhonatan);
  - La periferia: Isaías Carrasquel → Orlando Carrasquel.
  - Kept: canon characters and Jose's names, the names Jose chose while drafting, and the rare names a background
    explains (old Malditos, rural elders, immigrant families, a priest). El Oeste's 23 de Enero band is 248 pt
    instead of 272 so that the chapter still ends on a full page.
- La Caracas de los Malditos (2026-12-06, `book/chapters/09-malditos.typ`): chapter three, before the Recorrido.
  It gathers what the zones say about the Malditos and adds no place: how many (no number, Jose's decision 14), the
  city's three rules with a list of each zone's three, the neutral grounds and the three truces broken in 2010 (from
  the zones' hooks), the Families by Lineage with their Core pages, the elders, the hunters, and the city's curse in
  2010 with a month-by-month sidebar. Eight pages: a blank page so that the opener lands on a left page, the opener,
  the fiction page and five pages of text. An even count keeps every later page on its side, so the `#art-side`
  panels stay on outer columns; the rest of the book is unchanged but for the folios (checked page by page). The book
  has 140 pages.
  - Template: `chapter-opener` takes `art` and `focus` (the darkened photo behind the vertical title, as the kit's
    opener puts an illustration behind the chapter name), a title in two lines (`\`, with `section` for the running
    foot), and marks its fiction for the website.
  - Image bank: «avila-caracas-bajo-nubes» (Víctor Vivas, CC BY-SA 3.0) moved from the Ávila's mood photos to this
    chapter's opener, with a darkened copy.
  - 2010 facts used, all from the research notes: the January devaluation; the Caracas power-cut plan that lasted two
    days; the Metrocable (20 January); the electricity emergency and the plaza Bolívar expropriation order
    (February); the Ávila closed from 25 March to 12 April; the Bicentenario wreath at the Panteón and the parade on
    Los Próceres; DISIP renamed SEBIN (2 June); the exhumation of 15–16 July; the September elections; the floods of
    November and December, with families housed in hotels, ministries and the presidential palace; the PNB in Catia
    from December 2009.
- El Este: don Severo's «ver» pointed to «Bellas Artes»; it now points to «Parque Central», where he lives.
- The image credits are an appendix (Jose, 2026-12-06): «Apéndice: Créditos de las imágenes», on its own page, with
  «Apéndice» in the running foot and the purple theme (it had La periferia's blue and read as part of it). The
  website finds the credits by that heading.
- Website: a page per chapter (`capitulos/<slug>.html`) from each `chapter-opener`: the opener photo, the fiction
  and the text; its sections and sidebars are «ver» targets. The chapters come first in the top bar, and the home
  page shows them as cards («Capítulos») before the zones. 93 pages, 35 photos. Not republished yet.
- El Oeste and El Sur: «las Furias», «una Furia», as in the Core (Jose); they read «los Furias», «un Furia» in six
  places (Catia, El Pérez Carreño, El Paraíso, El Cementerio General del Sur), and one pronoun followed
  («detenerlas»).
- Chapter and zone openers (Jose, 2026-12-06: the vertical titles looked wrong; the Compact Edition's page 12
  looks right): the title band now follows the kit's page 4, measured in its PDF. It reads downwards from the top
  of the outer edge instead of upwards from the bottom; the name is CRUMPLED 72 pt at 110 % width and 80 %, the
  number line Dead Font Walking 14 pt just above it, and a faint copy of the name at 108 pt (15 %, as in the
  Compact) sits behind; the lines of a two-line name are 43 pt apart, as in the Compact, instead of the wide gaps.
  Right-page zone openers mirror it. Only the nine opener pages changed.
- Fewer Core page references (Jose, 2026-12-06): none for the game's widespread concepts. 43 «LR pág.» went: the
  Lineages and Families of «La Caracas de los Malditos», its «Tejido y Entramado» and liminality references, and the
  four liminality references of the zones (the Boquerón tunnel, Carmen de Uria, the Puerta de Caracas, Crespo's
  unfinished arch at Caño Amarillo). Five stay, in «Los que cazan a los Malditos»: the adversaries' stat blocks
  (Hermanas de la Cruz, venadores, Caperucitas Rojas, expulsionistas, streamers de horror). The rule is in AGENTS.md.
- Caracas, 2010 (2026-12-06, `book/chapters/10-caracas-2010.typ`): chapter two, before «La Caracas de los Malditos»,
  as in the plan's outline: the valley, the coast, four centuries of history, the year 2010 (light and water, the
  dollar, the Bicentenario, fear, the ones who leave), getting around and how caraqueños talk, plus a section the
  outline didn't have, «Santos y fiestas» (popular faith, the year's feasts, baseball). Six pages: a blank page, the
  opener, the fiction page and four pages of text. Everything after it moves by six pages, so the `#art-side` panels
  keep their sides (no warning boxes); the book has 146 pages. No «LR pág.», under the new rule.
  - Image bank: «centro-noche-2010» (Erik Cleves Kristensen, CC BY 2.0, taken on 23 September 2010), an unused
    alternate for El Centro's opener, is this chapter's opener, with a darkened copy.
  - 2010 facts from the research notes: the January devaluation (2.15 to 2.60 and 4.30); the parallel dollar at about
    6 in January and over 8 in May; the permuta market closed in mid-May, the brokerages raided and SITME from 7 June
    (through the banks, from US$1,000); water rationing from November 2009 to mid-2010 and the reduced supply from
    late October; the Caracas power-cut plan of 13 January, suspended that night, and the minister's exit; the
    February emergency and the cuts in the rest of the country until 10 June; the three-minute shower; the Banco
    Bicentenario (December 2009); the Bicentenario wreath and parade; the Line 3 stations of 9 January and the
    Metrocable of 20 January; the Propatria protest of 12 November; the morgue photo of 13 August and the court's
    ban; the highway cut by mudslides on 30 November; Vargas split from the Distrito Federal in 1998; the old
    viaduct's fall in 2006 and the new one in 2007; the 1641 earthquake and the cathedral; Bolívar's remains in 1842;
    José Gregorio Hernández killed by a car in La Pastora in 1919 (the zone's entry).
  - **From general knowledge, to check before print:** about three million people in the five municipalities (the
    2011 census); Guri giving more than two thirds of the power (the notes say over 70 %); the history (1567 and
    Guaicaipuro, the 1812 earthquake and the priests who called it a punishment, 1810 and 1811, the remains in the
    Panteón from 1876, Guzmán Blanco's two statues pulled down, Gómez's 27 years from Maracay, Pérez Jiménez's works
    and 23 January 1958, «’ta barato, dame dos», the Viernes Negro of 18 February 1983, the Caracazo, the two coup
    attempts of 1992, the 1999 referendum on the day of the Vargas deslave, April 2002, the two-month strike,
    exchange control from 2003); the Metro from 1983 for the whole system, Line 4 as the newest line and the Los
    Teques metro from Las Adjuntas; taxis without meters; the BlackBerry pin, CANTV's ABA, cybercafés, Messenger and
    a growing Twitter; notes from 2 to 100 Bs.F and people still counting in old bolívares; the guacamayas at dusk;
    the Leones del Caracas at the Estadio Universitario; the words of the glossary.
- Families, not Lineages (Jose, 2026-12-06): chapter three's list of elders gave doña Chela as «Muerta» and the abuela
  Saturnina as «Primordial». Doña Chela is now a Sombra and Saturnina belongs to the Camada de Lyka, in the list, in the
  Families' paragraphs and in their zone entries (El Cementerio General del Sur, El Volcán y los caseríos). Canon names
  neither Family: Saturnina's follows her werewolf stat block in «El lobo al que alimentas»; doña Chela's is a choice
  (see «Written by Claude»). Only the four pages with those sentences changed.
- Introducción (2026-12-06, `book/chapters/11-introduccion.typ`): chapter one, first in the book, as in the plan's
  outline: what the book is and what is in it, «Una caja de herramientas» (with the sidebar «Cuatro maneras de
  empezar»), how to read a place, the tone (the style guide's rules, told to the reader), the year 2010, what is real
  and what is invented, «Con cuidado» (real tragedies, the barrios, the X card) and the «Fuentes de inspiración»
  drafted in the style guide. Six pages: the opener, the fiction page and four pages of text. Everything after it
  moves by six pages, so the `#art-side` panels keep their sides; the regression check found only the credits page
  changed. Three «LR pág.», each for something to look up: the adversaries' rules, «Preparar el Escenario» for
  Complicaciones and Mejoras, and the X card in «Contenido».
  - Image bank: «avila-incendio-ojos-2010» (Cabruta08, CC BY 2.0, taken on 21 March 2010, during the Ávila fires) is
    the opener, with a darkened copy, cropped so the church cross below the fire stays clear of the title band;
    «centro-luna» (Luis Jaimes, CC BY-SA 3.0, 2013) is half-page art over «El tono».
  - Template: a sidebar title that wraps stays centred (it was justified, with wide gaps); the image credits are
    3 pt apart instead of 4.9 pt, so the list still fits on one page with the two new photos. The book has 152 pages.
  - **To check before print:** the inspiration list's open dates (Franco's first edition 2001 or 2002, Nazoa 1966 or
    1967, *Cometierra* and *Pelea de gallos*, the precursors' years in `notes/research/gothic-latam.md`); «ninguna
    víctima real tiene nombre en estas páginas» must stay true as the book grows.
- Personas y amenazas (2026-12-06, `book/chapters/12-personas.typ`): chapter four, after the Recorrido, as in the
  plan's outline (NPCs and adversaries on Core templates). Eight pages: the opener, the fiction page, five pages
  of text and a full-page photo; the image credits now take two pages. Pages before it are unchanged except the
  Introducción's four, whose contents list gained the chapter.
  - «La gente de la ciudad»: the Core's Policías, Delincuentes Callejeros, Delincuentes de Cuello Blanco and Brujas,
    each with a paragraph on what they are in Caracas in 2010 and a small change (the police's «Cobrar matraca»
    Mejora, the malandros' and the vivos' Motivación); new blocks for Secuestradores, Escoltas and Profanadores (the
    last one names Yorman «Calavera» Piñango of the Cementerio General del Sur).
  - A sidebar, «La gente que ayuda»: the minimal 3/2/1 block of the Caracas adventures' mortals, with ten examples;
    as Jose asked, each also has its points and contact tags for when it is a character's contact (the Core's
    Contactos, one «LR pág.»), which not every helper is. Two tags are new, in italics: _Salud_ and _Transporte_.
    The sidebar floats to the top of the next column (template `#float-top`), so it no longer leaves a gap.
  - «Los mayores de la ciudad»: eight of chapter three's elders as Terrors (don Severo, Madre Ilona, doña
    Clementina, Misia Eloína, doña Leonor, doña Chela, doña Nieves, don Ceferino), each from the closest Core Accursed
    block and the Recorrido's facts. The abuela Saturnina has no block: her canon one would give away «El lobo al que
    alimentas».
  - Core references only to stat blocks, the adversary templates and the contacts rule (six «LR pág.»).
  - Template: `#ficha[…]`, a stat block in a light box (on the site, `<div class="ficha">` with the zone's accent).
  - Image bank: «centro-metro-fantasma» (Edwin Toro, CC BY-SA 4.0, 2015), a blurred walker in a Metro concourse, is
    the opener, with a darkened copy.
  - A full-page photo closes the chapter (template `#art-page`, no text): «centro-lluvia» (blogefl, CC BY 2.0, 2007),
    rain over a central avenue, on the right page before the «Historias» opener that would otherwise be blank.
- Historias (2026-12-06, `book/chapters/13-historias.typ`): chapter five, after «Personas y amenazas», as in the
  plan's outline (§5 item 8). Eight pages: the opener, the fiction page and six pages of text; the book has 169.
  Pages before it are unchanged except the Introducción's four (the contents list gained the chapter).
  - The Core's names for story sizes («Diseñar Historias»): the places already have ganchos; the chapter adds
    semillas and pistas de historia («historias largas»). No new rules and no «LR pág.».
  - «Semillas de historia»: three d10 tables read together, «Lo que pasa», «Lo que lo complica» and «Dónde» (the
    eight zones, where the characters live, or two places), with a worked example in a sidebar.
  - «Historias largas»: five stories built only from hooks the Recorrido already has, each with when, where, four
    or five scenes, who may be behind it (three answers) and how it can end: «Las velas negras» (Cementerio General
    del Sur, the morgue; January to March), «El año sin palmas» (the Ávila fires, the Silla, Chacao; 3 March to
    4 April), «El cuaderno del alemán» (Knoche's notebook, the frozen Hyde of the Humboldt, Galipán, don Severo),
    «El contenedor» (doña Nieves's container in the port) and «El velorio» (Misia Eloína's wake for the old Sombra;
    November). Where two stories cross, the text says so.
  - Sidebar «Las treguas rotas»: three readings of chapter three's broken truces (three separate stories, one hand,
    or the city itself), still without naming a culprit.
  - «Un año de historias»: a calendar of the Recorrido's dated hooks, one table per month (Jose, 2026-12-06: the
    first version, paragraphs full of «(ver «…»)», was almost impossible to read): the day or «En el mes» on the
    left, the hook, then the place or story where it is told in italics (84 of them, linked on the site).
  - Introducción: the contents list gains the chapter; «ver» may now name a section of any chapter (it said «de los
    primeros capítulos»); «El año entero» also points to «Un año de historias».
  - Template: `#roll-table(title, ..rows)`, a table to roll on (dark title bar, numbered rows, every other one on the
    stat blocks' ground; on the site, `<table class="roll">`; the bar repeats when a table runs on into the next
    column); `#calendar-month(title, ..rows)`, the same table with a day or a few words in place of the number
    (`<table class="roll calendar">`); `#see[name]`, a name in italics that the site links like «ver «…»»
    (`<em class="see">`, `tools/website.py`); `#float-top(body)`, a box that floats to the top of
    the next column with room (used for «La gente que ayuda»); a chapter opener now reaches its left page with
    `pagebreak(to: "even")`: the old test on its own page did not converge once a blank page was really needed
    (this chapter is the first), and the footer leaves the folio off that blank page.
  - Image bank: «silla-cruz-de-los-palmeros-noche» (Adolfo Jeritson, CC BY-SA 4.0, 2013), the Cruz de los Palmeros
    over the lit valley at night, is the opener, with a darkened copy.
  - **To check:** that the palmeros' route reaches the Cruz de los Palmeros («Arriba, junto a la Cruz de los
    Palmeros…»); «más de dos siglos» for the palmeros (the Recorrido dates the epidemic to the eighteenth century).
- Heading font (2026-12-06, Jose): the book's headings, fiction pages and opener numbers are set in **Londrina Solid
  Black**, the website's font (`site/fonts`, OFL), in place of the kit's Dead Font Walking. Dead Font Walking has no
  Spanish letters, and the marks the template drew for them were not text: a title copied from the PDF read «EL ANO
  SIN PALMAS» or «EL CUADERNO DEL ALEMA/N». Now every title copies as printed.
  - Template: `dfw()` is now `heading-text()` (font, weight and upper case); the drawn accents, tilde, diaeresis
    and turned ¿ ¡ are gone. `tools/build.py` adds `site/fonts` to Typst's font path.
  - Londrina's cap height is close to Dead Font Walking's (0.72 em against 0.70) and it is about 8 % narrower, so
    the kit's sizes stay. Narrower headings moved text on 24 pages (64–66, 78–96, 110–111); the book still has
    169 pages, and no column was left short.
  - CRUMPLED (chapter titles) has the Spanish letters and stays.

- Leyendas y espantos (2026-12-06, `book/chapters/12-personas.typ`): the plan's folklore antagonists (§5 item 7),
  as the third part of chapter four, «Personas y amenazas», after «Los mayores de la ciudad» (Jose: not a chapter of
  its own). Six pages (158–164); the full-page photo that closes the chapter moves to 165, and the book has 175
  pages. Pages before it are unchanged except the Introducción's four (chapter four's contents line names the
  espantos) and the chapter's first text page (its introduction names the new part); after it, only folios and the
  image credits change.
  - Seven espantos, each with the legend as it is told, «Dónde se cuenta», the Malditos' versions (none chosen),
    «Cómo se espanta» (the legend's own rules), a block and two hooks. Old Caracas: El Carretón de la Trinidad
    (Terror), El Enano de la Catedral (Espanto), La Mula Maniá (Espanto). From the llano: La Sayona (Terror), El
    Silbón (Terror, read against the Core's Silbador Nocturno). Today: La Mancha Negra of the autopista (Espacio
    Destrozado) and the Metro ghosts (the Core's Espectros, no block of their own).
  - Sidebars: «Lo que no es un espanto» (living devotions and the Diablos Danzantes are not monsters;
    `notes/style-guide.md` rule 7), «Las esquinas que cuentan» (Ánimas, El Muerto, El Cují, the stone showers; it
    floats to the top of a column so it leaves no gap) and «Otros que se cuentan» (La Llorona, La Bola de fuego, El
    Hachador, on Core blocks with one change each).
  - The three groups (old Caracas, the llano, today) open with a paragraph led in bold, not a heading: the chapter's
    parts are level 2 and the blocks level 3, as in the other two parts.
  - «LR pág.» only for Cualidades, Poderes Temibles, Espacio Destrozado, Silbador Nocturno and Espectros.
  - Photos: «cementerio-sur-angel-sin-brazos» (Edwin Toro, CC BY-SA 4.0, 2015), a cemetery angel with broken arms,
    opens the part; «la-pastora-calle» (Idania Valero, CC BY-SA 4.0, 2017) goes with the Mula Maniá;
    «autopista-valle-coche-noche» (Enzo861, CC BY-SA 3.0, 2008), light trails on a motorway at night, goes with the
    Mancha Negra. The two in the bank for places keep their places on the site.

- New chapter order (2026-12-06, Jose): one, «Introducción»; two, «Bienvenidos a Caracas» (Jose's title), with
  «Caracas, 2010» and «La Caracas de los Malditos» as its two parts; three, «El Recorrido»; four, «Territorios de los
  Malditos» (new); five, «Personas y amenazas»; six, «Historias»; then the appendix. The book has 189 pages.
  - Chapter two: `10-caracas-2010.typ` now holds both parts, with a short chapter introduction; the old
    `09-malditos.typ` is gone. Its headings went down one level, so the template has a fourth heading level (12 pt)
    and the site styles `h4` in the prose. «La Caracas de los Malditos» lost its own opener: its photo and fiction
    (the city's rules) now open «El Recorrido». The chapter ends with a full-page photo, «avila-anochecer-este», on
    the page that would otherwise be blank before the Recorrido's opener.
  - Chapter three: `00-recorrido.typ` (new) gives the Recorrido a chapter opener and one page of introduction with
    the eight zones. «Cómo leer un lugar» moved there from the Introducción (Jose). The introduction must fit on one
    page: with one page more every zone page swapped sides and two side photos fell in an inner column, so the
    photo first planned above its title is out.
  - Openers: Introducción 2, Bienvenidos 8, El Recorrido 20, Territorios 154, Personas 166, Historias 180. Pages 23
    to 153 (the zones) are unchanged from before; the later chapters moved by twelve pages and keep their sides.
  - Introducción: the contents list follows the new order, with a line for chapter four, and chapter one's line no
    longer names «cómo se lee un lugar».
  - Site: one page for each chapter, `bienvenidos-a-caracas.html` (both parts), `el-recorrido.html` (with «Cómo leer
    un lugar») and `territorios-de-los-malditos.html`; `tools/website.py` takes «ver» targets from `h3` to `h5`.
- Chapter four, «Territorios de los Malditos» (2026-12-06, `book/chapters/15-territorios.typ`, pages 154–165): the
  hidden layer above the Recorrido (Jose: the most powerful elders and Families organised in secret groups, with no
  group, name or text from any other book). The groups are called «roscas», the Venezuelan
  word for a clique that shares out what belongs to everyone, and are all invented for this book from the elders
  and Families the Recorrido already has.
  - Three strong roscas: El Sello (paper and records: Herederos and Ascetas), Los de Abajo (the dead: Zeds and
    Sombras), La Aduana (the gates and the dollar: the Progenie de Vodník, the Red, Munificentes, the Liga). El Monte,
    the oldest pact (the Camada de Lyka, the Guardianes de la Vid Rota and the Vorare of La Mariposa), says it is not
    a rosca. Four weak ones: La Corte (Madre Ilona), Los hijos de la Madame (Gaki), El Oído (Ocho Manos), Los de la
    Central (Hydes and Archivistas). Each has what it believes, its members, «Quién da la cara», «Cómo se la
    descubre», «Con quién pelea», territories and hooks.
  - Fourteen territory blocks («Territorio: real/liminal», reserves, Defensa, Heridas, Bazas), all on one
    consistent set of rules, so they can be played as written: Reserva Principal 6, Reserva de
    Desesperación 3, Defensa 2 and 4 Heridas as the base; at most one Baza for attacking and one for defending;
    liminal-only and real-only Bazas kept to their kind; the extra Herida only on a territory that has won fights.
    The Bazas' names (Muralla, Arraigo, Nunca cierra, A la ofensiva, Brazo largo, Llave de paso, Puerta, Ojos y
    oídos, Gente de confianza, Escoltas propias, Laberinto, Escondite, Grieta, Umbral, Archivo, Respaldo, Señuelo,
    Aguante) and their wording are ours.
  - «Lugares de poder»: the 1863 chest of Coche, the Tacoa hours of light, la gaveta sesenta y uno (with a block for
    whoever takes it), the vault of the Torre de David, Knoche's notebook and the Puerta de Caracas; Carmen de Uria
    is the place no rosca claims. Sidebars «Cómo se descubre una rosca» and «Las roscas y las treguas rotas» (each
    rosca's possible part in the three broken truces, left open, as in «Las treguas rotas»).
  - Canon kept: no one rules Caracas; the Camada and the Guardianes have the last word; the player characters stay
    out (Teodoro Volsce's heir is one, so the Herederos' inheritance is not named). Only places, people and hooks
    that the Recorrido and «Historias» already have are tied together; the roscas cross the 2010 political divide.
  - Photos: «parque-central-atardecer» (Giovannic93, CC BY-SA 3.0, 2013) is the opener, with a darkened copy (it was
    a Centro photo on the site); «plaza-bolivar-1870» (public domain) heads the chapter; «cementerio-sur-calle-solitaria»
    (Los de Abajo), «litoral-lanchas-al-anochecer» (La Aduana) and «avila-incendio-2010» (El Monte) go inside. The last
    three keep their places on the site.
  - Template: the comment on `art-page` says how it is used now (a page before an opener, after a page break).
- Contents (2026-12-06, Jose: like the Core's and the Compact Edition's): «Índice», pages 1 to 3, before the
  Introducción (`book/chapters/indice.typ`, `table-of-contents()` in the template). Three columns on the dark spread
  background, white text: each chapter in large heading letters with its number and page, the zones in bold, the
  places in roman, their «Ejemplo» sites in italic (without the word «Ejemplo:»); chapter two's parts in bold with
  their sections under them. Every line links to its page. The pages come from the book itself, so they follow it.
  - Markers: `chapter-opener` and `zone-opener` leave `<toc-chapter>` and `<toc-zone>` metadata on their opener
    page; the credits leave a `<toc-chapter>` for «Apéndice: Créditos de las imágenes».
  - A chapter, zone or bold line is never left alone at the foot of a column.
  - Three pages, an odd number, so every page after them keeps its side: openers now at Introducción 4, Bienvenidos 10,
    El Recorrido 22, Territorios 156, Personas 168, Historias 182, credits 190; 191 pages. Every page but the credits
    is unchanged apart from its folio; the credits list the photos' new pages.
  - Book only: the site has its own contents.
- Alphabetical index (2026-12-06, the plan's appendix index): «Apéndice: Índice alfabético», pages 190 to 193, after
  «Historias» and before the credits (now 194–195), in three columns on the paper background, with a letter heading
  for each group, the main sections' pages in bold and every number linked to its page. 468 entries.
  - Every place, «Ejemplo» site and zone is an entry by itself, with the pages that name it elsewhere: «La plaza
    Bolívar» is «Plaza Bolívar», «La Pastora» is «Pastora, La», «Coche y La Rinconada» gives «Coche» and «Rinconada,
    La», an «Ejemplo» with no proper name carries its place in brackets («Sexto piso (El edificio La Francia)»), a
    zone reads «Centro (zona)».
  - `book/index.yaml` lists the rest: the ten elders and 77 other named characters (by surname), the Lineages and
    Families, the roscas and their territories, the espantos, chapter five's blocks, chapter six's stories and some
    forty topics (from headings and sidebars), with a few «Véase» cross-references. Real people only where the book
    makes them part of the story: José Gregorio Hernández, Gottfried Knoche, Armando Reverón and Juan Crisóstomo
    Gómez («Juancho», the ghost of Miraflores); the presidents, founders and artists the places name are left out.
  - `tools/book_index.py` finds the pages: the sections from Typst (`typst eval`: headings, places, markers and their
    positions), the mentions in the PDF's text with PyMuPDF, from the Introducción to the end of «Historias».
    `tools/build.py` runs it after compiling and compiles again when the entries changed. Marking the mentions inside
    Typst was tried first and dropped: the markers re-broke three paragraphs, each at a marked word starting with A
    after a space (most likely the kerning between the space and the A, lost where the marker splits the text).
  - Nothing before the index moved; the contents gained its line («Apéndice: Índice alfabético 190»).
- Big titles (style «1»), Jose (2026-12-06, comparing with the Compact book): the rule sat 44.6 pt under the title,
  because Typst's default heading spacing (1.4 em of 30 pt) reached the rule inside the heading. It now matches the
  kit's style and sample PDF: a 0.5 pt rule (was 1.2 pt) 2.16 pt under the baseline, the title's baseline 21 pt under
  the top margin and the text's first baseline 14.63 pt under the rule. The contents page's «Índice» follows the same
  measures. The text after each title moved up about 40 pt: the book is still 195 pages, and some sections in
  chapters four to six start a page earlier (the contents and the index follow them).
- Appendix «Mapas» (2026-12-06, the plan's appendix maps; Jose chose the recommended ones): five pages after
  «Historias» (190–194).
  - «Caracas y sus alrededores»: the region from the Colonia Tovar to Chuspa and from the coast to Ocumare del Tuy,
    with the valley map's frame, the places outside it, the zones' colours and the towns' names. «El valle de
    Caracas» across a spread (192–193), from El Junquito to the hills east of Petare and from the sea to La Mariposa,
    with its key under it. «El Centro de Caracas» (194) larger, with its streets. Each place with coordinates has a
    numbered pin (book order, zone colour) that links to its entry, and each key gives the name and page.
  - «El Metro en 2010» (191): a schematic of Lines 1 to 4, the Metrocable de San Agustín (January 2010), the Metro de
    Los Teques to Alí Primera (El Tambor) and the railway to Cúa, with the three Line 3 stations opened in January
    2010 and nothing that opened later. Facts and sources in `notes/research/metro-2010.md`; data in
    `book/metro-2010.yaml`.
  - `tools/maps.py` (run by `build.py`) draws the base layers from OpenStreetMap data (Overpass API) and SRTM terrain
    (Terrain Tiles on AWS), downloaded once into `build/`: the land as one opaque JPEG (shaded relief, built-up
    areas, national parks) under an SVG of the sea, water, roads, railway and park edges. Typst sets the pins, names,
    keys and scale bars (`map-canvas`, `map-key`, `map-spread`, `metro-map` in the template; settings in
    `book/maps.yaml`). Every map carries the OpenStreetMap credit (ODbL), repeated in the image credits with the SRTM
    one. No soft masks or transparency; the PDF grew by 2.7 MB.
  - The Metro page goes before the spread or after El Centro, whichever keeps the spread on a left page with no blank
    page.
- The alphabetical index moved after the appendices (Jose, 2026-12-06): «Índice alfabético» (no longer «Apéndice:»,
  no «Apéndice» in its running foot) is now the book's last four pages (197–200), after the maps and the image
  credits (195–196). The files swapped numbers: `98-creditos.typ`, `99-indice-alfabetico.typ`. The index still reads
  the text only up to «Historias» (`<index-text-end>` on the first appendix page), so the maps and credits never count
  as mentions. Pages 4–189 are unchanged; the contents gained the appendix and its four maps. 200 pages.
- A cover and a credits page as the book's first two pages (Jose, 2026-12-06), in `book/chapters/portada.typ`:
  - the cover follows the front of the kit's cover template: a night photo of Parque Central from October 2010 by
    Cristóbal Alvarado Minic (CC BY 2.0, Wikimedia Commons; new in the bank, `cover-parque-central-noche`) fills the
    page under the template's dark torn corners, with the Curseborne logo, «Caracas 2010» in CRUMPLED and the
    Storypath Nexus logo the kit requires;
  - the credits page follows the kit's: its background, the credits, the Core's cover with «Requiere el uso del Libro
    de Reglas de Curseborne», and the kit's legal text in English, with the year and Jose's name, beside the Onyx Path
    and Storypath Ultra logos;
  - `tools/prepare_kit.py` renders the two kit layers with PyMuPDF (the cover's torn corners, the credits page's
    background with its blends baked into a JPEG) and converts the Storypath Ultra logo and the Core's cover;
    `tools/build.py` now runs it with the curseborne-es venv's Python;
  - the bank's photos can keep more pixels (`long_side`, the cover's full 3504 px), with the brush scaled to match;
  - every other page moved two pages on and kept its side: the contents are now pages 3–5, and the photo is listed in
    «Créditos de las imágenes» as page 1. 202 pages.
- The credits page ends with the version and its date (Jose, 2026-12-06): «Versión: 0.1 (6 de diciembre de 2026)».
- Website: the top bar stays at the top of the window while the page scrolls (Jose, 2026-12-06). Links to anchors
  land just under it, the place pages' photo-and-map column stops under it, and the city map fills the window under
  it. On phones the menu is one line that scrolls sideways (wrapped, it took a fifth of the screen), with the current
  page's link brought into view (`site/top.js`).
- Website: the chapter and zone headers are shorter, as Jose's mock (2026-12-06): the title at the top left and the
  opener's fiction beside it, each on a translucent dark panel over the photo, with the right of the photo left clear
  and the credit at the bottom right. The fiction no longer has a dark band of its own under the photo. On phones the
  fiction goes under the title. The home page keeps its header.
- Review, rules pass (Jose, 2026-12-07): the stat blocks of «Personas y amenazas» now follow the Core's adversary
  templates:
  - the eight elders (Terrors) have Integridad 2 (four had 3) and Armadura 1 with two tags (seven had 0);
  - la Mula Maniá is a Terror (as an Espanto she had five Cualidades, one over the template);
  - the Escoltas have Defensa 1 / 2 (the Escalofrío template's 1), and the Secuestradores and Profanadores gain a
    Cualidad (the Espanto template asks for one to four);
  - don Ceferino's brew gives the tag Venenosa, the Core's name;
  - «solo» without accent in «Caracas, 2010» (Ortografía de 2010, `notes/style-guide.md`).
  - Amenazas Comunes say «Diablillos» everywhere, as the Core's own lists do (two said «Diablillo»); «Paznic» stays,
    as in the Core's lists;
  - «Gente de confianza» says «redondeando hacia abajo» (Jose).
- Review, batch 1 (Jose, 2026-12-07): «Introducción», «Bienvenidos a Caracas» and the Recorrido's introduction:
  - fixed cross-references: the appendices (maps, image credits, alphabetical index), «La Caracas de los Malditos»
    as the chapter's second part, «2010, mes a mes» at the end of this chapter;
  - the Caperucitas Rojas as the Core has them (they wear the skin); the Corte India and the Corte Negra named as
    such; Ganchos are two in La periferia; Naiguatá in the Litoral's list;
  - style: «nuevo gótico latinoamericano» in quotes, «la candela», rayas for the long asides, tú throughout the
    reader's address, less «amanecieron rotas», «casi no llueve»;
  - «secuestro exprés», «jefe de Gobierno», _ticket_ in italics;
  - «2010, mes a mes» gains August (the morgue photo and the court's ban).
  - «Fuentes de inspiración» checked on the web: Pollak-Eltz's title and year (1989), Nazoa 1967, Franco 2002, the
    «irrecuperables» killer of _Por estas calles_ is an ex-policeman, _La ola detenida_ starts in Madrid, _Bajo tierra_ goes
    under Caracas but not through its sewers, the author of _Muertos, fantasmas y héroes_ is Francisco Franco
    Graterol; still open
    are listed in `notes/style-guide.md` §6;
  - the January power cuts: that night the president asks the minister to resign.
- Review, batch 2 (Jose, 2026-12-07): El Centro and El Oeste:
  - rules and canon: the thief of the petitions is a Corazón Negro (emotions), not an Asceta; the Archivistas'
    «el conocimiento es sacrificio»; «muertos» in lower case for the 1952 victims; una Custodia; the Guardiana de la
    Vid Rota; the Ros as Rapaces; the señora Ramona is a yerbatera, not a bruja; Bellas Artes has a curse of its own
    instead of the Core's museum one;
  - coherence: dates (Cuartel de la Montaña 1941–1981, the end-of-year rains), places (Carmelitas, the UCAB,
    Bellas Artes' parishes, Miraflores west of the Baralt), Guzmán Blanco's wife by name, a cross-reference
    («La Yaguara»), Macarao's pin moved to its plaza (Jose's point) and the Curucay church's example pin removed (it sat on the old one);
  - facts checked on the web: the Helicoide has two ramps and its dome was for visitors, not parking; in July 2010 the
    Supreme Court annuls the prescription granted to the 1989 defence minister (Caracazo); no comparison with «los dos
    partidos grandes»; «el primer acueducto moderno»; the toromayma's etymology as hearsay;
  - style: about half of the repeated closings, symmetric hooks, end-of-paragraph aphorisms and repeated phrases
    rewritten; three anecdotes told twice now told once; 2010 events in the present tense; grammar and orthotypography
    («siglo XVIII», «Plaza Mayor», «Metro de Los Teques», «una jefa de Gobierno», here and in chapter two).
- Review, batch 3 (Jose, 2026-12-07): El Sur and El Este:
  - rules and canon: the Vorare engineer eats the souls of those who hoard water; the Sombras no longer pity (the
    Guardianes protect the girl; an old Sombra blames the bus owner); a Corazón Negro feeds on emotions, not blood; the
    Sombras «viven de la pena»; Muertos vs muertos in La Peste; El Rosal, Sabana Grande, Los Ruices and the morgue no
    longer copy the Core's sample threat lists, and «El piso de los lunes» no longer copies the Core's Los Lunes;
    Expulsionistas instead of Cultistas in the casco de Petare; Pantaleón Sotillo is «el Zurdo» (the canon already has
    a «Gato» in Sabana Grande; index updated);
  - living faith: the Corte Malandra is promised to, not bet on; the Virgen de los Dolores of La Dolorita is no longer
    the monster's mask (the Liga exploits the devotion);
  - coherence: the Furias in La Peste died in the Caracazo; hectares, dates (plaza Brión, the Gran Café's pergola,
    La Carlota, Sabana Grande's heyday), parishes in subtitles, the 1967 collapse, the velorio hook now points to
    «El velorio», La Urbina's Herida retitled «La salida del centro comercial»;
  - facts: the Metro reached La Rinconada in 2006, not 2010; an embassy is inviolable, not foreign soil; the Banco
    Federal falls three days later; the 25th edition, not 25 years; the Calvario chapel was rebuilt; the Sucre mayor
    elected in late 2008;
  - style: about half of the repeated closings, weekday-deadline and symmetric hooks, aphorisms and repeated phrases
    rewritten; 2010 events in the present tense; Roman numerals for centuries; grammar.
- Review, batch 4 (Jose, 2026-12-07): Los Cerros and El Ávila:
  - rules and canon: the census of Families in the cerros; the Sin Rostro burn what they take (the risk gives it
    value); the Iscariote eats flesh; the Munificentes give and collect in vices, without the Core's motto; a Lykana;
    new threat lists for the Cementerio del Este, the Hotel Humboldt and Galipán, and swaps elsewhere (El Champagne
    Room in Las Mercedes, Hobgobs at the Tamanaco, Trampas para Monstruos at El Volcán, Barghests, Cuco); the Las
    Mercedes casino's curse is now one machine; no night hunts on the Ávila (Mateo's); the dead palmeros are ánimas,
    and Z.E.D. wants to talk to them, not hire them (also in «El año sin palmas»); the Silla's watcher is a devota de
    Gabriel; the Hydes give a month, not «until the full moon» (also in «El cuaderno del alemán»);
  - living faith: Santa Rosalía stays the saint; the Forastero only wears her manto;
  - coherence: don Ceferino as in his story, the dry season, Galipán's chronology, the golf club's hacienda, «el sur»
    vs El Sur, subtitles for the Humboldt and the Camino, cross-references to the stories;
  - facts: the Eurobuilding, ransoms under the 2009 law, El Encantado as the first hydroelectric plant, Otero's
    sculpture unnamed, the 2010 curfew eased for cinemas, the Castillo Negro fire of 3 March 2010;
  - style: about half of the repeated closings, hooks, aphorisms, copied Mejoras and repeated phrases rewritten;
    repeated plots (kidnappings, lost hikers, antique dealer, Z.E.D. and the Archivistas as third party) varied; 2010
    in the present tense; Roman numerals.
- AGENTS.md: former presidents who had died by the end of 2010 may be named (Jose, 2026-12-07).
- AGENTS.md: well-known people who have since died may be named unless tied to polarising subjects such as the
  country's politics (Jose, 2026-12-07); so Graziano Gasparini is named again at Macarao.
- Pins: five places sat on the exact point of one of their «Ejemplo» sites and now have a point of their own,
  from OpenStreetMap (research notes): Los Próceres y Fuerte Tiuna (the paseo), Plaza Venezuela y Sabana Grande
  (the plaza; its nudge now [-6, 0], clear of the valley map's fold), the casco de Baruta (the plaza Bolívar), Los
  Venados (the Galipán road) and La Silla de Caracas (the Pico Occidental); from Jose's points (Google Maps): El Volcán
  y los caseríos, El Camino de los Españoles, El Teleférico (the upper station; nudge [4, -12], clear of the fold and
  of the Hotel Humboldt), the plaza of Macarao and the Curucay church, whose example pin is back.

- Review, batch 5 (Jose, 2026-12-07): El Litoral and La periferia:
  - rules and canon: new threat lists for the coast's places; ánimas; the Sombra seeks the guilty; the Custodia
    keeps the balance; the Furia of Los Teques wants the policeman who killed her (Jose);
  - Vargas 1999: the victims are no longer the danger (Carmen de Uria, the mountain that «dejó algo abierto»);
    Naiguatá's evil stays outside the church;
  - facts: the Los Teques hospital opened in 1988, without naming a president;
  - La Colonia Tovar rewritten from scratch (Jose: the old entry stigmatised the town's real people): no Family lives
    there; the fog is a border with the Afuera and Malditos flee up from Caracas; the abuela Saturnina lived above the
    town until the road came, and her cabin is still there; new hooks (the 8 April parade; Jose's: a Caracas family
    buys land next to the cabin, whose liminality changes everything around it), new «Ejemplo» closings; the eugenist
    and the 1953 anecdote dropped; also in «El Junquito» and the calendar («La casa nueva de la Colonia»);
  - the abuela Saturnina (Jose): what is known of her is her rosca, that she looks younger than she is and that many
    fear her; her ritual stays out of the book so as not to give away «El lobo al que alimentas» (El Volcán, «Los
    mayores», El Monte, El Ajuste);
  - «Territorios de los Malditos»: a fifth weak rosca, «El Ajuste» (Jose: Malditos who take justice into their own
    hands, not prettily), with the territory «La cabaña de la neblina»; «Las horas de luz» now agrees with Planta
    Tacoa (the Liberados del Sheraton; the elders pay Carreño);
  - style: repeated closings, hooks and phrases varied; Roman numerals.

- Review, batch 6 (Jose, 2026-12-07): «Territorios de los Malditos»:
  - rules: every territory block checked against the territory rules the chapter follows (privately, notes in
    `sources/`): the mechanics hold; the water valve's cut is temporary, the claro's recharge goes to its owners, and
    «A la ofensiva» is now «Mano dura»; the opening of «Los territorios» reworded in our own images;
  - coherence: the abuela Saturnina's phrase only in the introduction; the introduction tells what strong and weak
    roscas bring; El Oído works for no rosca; don Lisandro is the one who does not age; Carmen de Uria and the Gaki;
    El Ajuste among the suspects of the Ciudad Universitaria; El Ajuste's hook moved to La Vega;
  - style: five hooks varied (no weekday deadlines), repeated phrases and the closing aphorism of Carmen de Uria
    rewritten; «siglo XX», «Guerra Federal»; the Gobernación is the building on the plaza.

- Review, batch 7 (Jose, 2026-12-07): «Personas y amenazas»:
  - rules: every block checked against the Core's templates, qualities, dread powers, tags and contact rules; the
    bodyguards' Chill column has Armadura 0, as the template;
  - Families and canon: the Iscariotes judge and eat the condemned (no «hambre de justicia»); the Poltergeists'
    drive is terror; the Gaki leave the corner's ánimas alone; doña Nieves without the Core's phrase (as on the
    coast); «el Sombra» for Eleuterio in El Ajuste;
  - sources: the Mula Maniá's hour in our own words, without the thesis's quotation;
  - style: Roman numerals for centuries, «Guerra de Independencia», a repeated phrase and a repeated cross-reference.

- Review, batch 8 (Jose, 2026-12-07): «Historias», the maps, the credits, the cover and the index:
  - «El velorio»: the Iscariotes' spirit is the Independencia's, not «la revolución» (rule 5); the Sombras live on
    guilt; «discuten» for the Hydes; «siglo XVIII»;
  - the calendar checked line by line against its hooks: San Juan from the 16th to the 23rd of June, the newspaper's
    morgue photo apart from the photographer's hook, San Pedro on the 29th, Yare on the 2nd and 3rd, the Miraflores
    families announced on 28 November, November in order, the ley habilitante (17 December) for Fuerte Tiuna;
  - the maps' Metro text and the credits checked, unchanged; version 0.2 (7 December 2026);
  - `book/index.yaml`: every term checked against the book; new entries for Franklin Paredes, César Peraza, Daniel
    Molina, Rigoberto Yánez, el Cirineo, Yorman «Calavera» Piñango and El Muro.

- Layout check after the review (2026-12-07): «El Ajuste» and «La cabaña de la neblina» made «Territorios de los
  Malditos» two pages longer (202 → 204 pages). Every zone and place kept its page, the later chapters kept their
  sides, the zones' side art stayed on outer columns, and no «LR pág. ??».
  - The chapter then ended on a left page (p. 170, its last sidebar «Las roscas y las treguas rotas» alone: it no
    longer fitted under the text of p. 169), so «Personas y amenazas» needed a blank right page before its opener.
    A full-page photo filled it at first (the Hotel Humboldt in fog). Instead (Jose), that page and El Monte's bottom
    photo (`avila-incendio-2010`, p. 166) are gone: the chapter ends on p. 169 with the sidebar under the text, and
    the book is back to 202 pages, every page from «Personas y amenazas» on where it was before the review.
  - El Oeste: Caricuao's bottom photo moved from p. 63 to p. 62, where the place now starts.
- The book builds without the kit (2026-12-07), so a review made elsewhere (a cloud session, a collaborator) can be
  built and its layout checked:
  - a proof, `dist/Caracas_2010_ES-prueba.pdf`, when `kit/` is missing (or with `--proof`): curseborne-es's open
    fonts in place of the kit's (`fonts/`: Tinos for Times New Roman, with the same metrics; Oswald SemiBold for
    CRUMPLED; Special Elite for Veteran Typewriter), plain stand-ins for the kit's art (`prepare_kit.py`), grey boxes
    for the kit's illustrations, and, without network (or with `CARACAS_OFFLINE=1`), grey boxes for the photos and
    blank maps with their pins. Tested in a clean copy with no kit, no Core PDF, no curseborne-es and no network:
    the same lines on all 204 pages, the same index and page map as the real book (only the faint oversized names
    on two openers differ). The real book is unchanged, pixel for pixel;
  - `book/core-pages.json`, the Core's page table (labels and page numbers), is now in git; the build writes it
    again when the Core PDF is newer;
  - `book/layout.txt`, the page map (every heading's page and side, the pages without text, the template's
    warnings), in git and written by every build, which reports what moved (`tools/layout.py`);
  - `tools/setup.sh` installs Typst 0.15.1, the Python modules (`requirements.txt`, into `.venv`) and ImageMagick;
    the build finds the right Python by itself;
  - the index no longer counts a missing picture's label («falta la imagen …») as a mention.
- «Lo que no es un espanto» (Jose, 2026-12-07): the ánimas are off its list of living devotions kept out of the
  monster list. They are the dead, ghosts in the literal sense, and ghosts are part of this game; the book already
  uses them so (Tacoa, La Bandera, Valle Arriba, «Otros que se cuentan»). Rule 7 of `notes/style-guide.md` says so
  now. No page moved.
- Website (Jose, 2026-12-07): the top menu follows the book's order, with the zones after «El Recorrido» and before
  «Territorios de los Malditos» (before, all the chapters came first and then the zones); «Mapa» stays last.
- Website (Jose, 2026-12-07): every title has an anchor for linking from outside. The 769 titles (page titles, field
  bars, sections, sidebars, «Ejemplo» sites) keep the ids they had or get one from their text (the field bars, such
  as `#complicaciones`, and the page titles had none), and each has a «#» link to itself after its text, shown on hover
  (faint on touch screens). No page lost an id, so the links already out there keep working.
- Website (Jose, 2026-12-07): the title links redone after drsc-es. The «#», hidden until hover, is now a chain-link
  icon, always there in a quiet tone and in the chapter's colour under the pointer (white on the dark bars and
  sidebars). Large titles have it after their text; h3 and h4 in the text and the run-in heads have it in the left
  margin, in one column, when the window is wide enough (after the text otherwise). More titles have one: the tables'
  captions (the story-seed tables, the calendar's months) and the bold run-in heads of chapters and sidebars («La plaza
  Bolívar.», «Teléfonos.», the elders' names, the ganchos of «Historias»), 951 links in all. Left out: the labels
  with a colon («Cuándo:», «Amenazas Comunes:»), the slang glossary's words, the place pages' fields and the stat
  blocks. No page lost an id and the text is unchanged.
- «2010, mes a mes» (Jose, 2026-12-07): the sidebar moves from the end of chapter two (p. 22) to the end of its first
  part, just before «La Caracas de los Malditos», at the foot of p. 17. The part now opens p. 18 at the top, and
  «La Caracas de los Malditos» to «La maldición de la ciudad» move one page (pp. 18–22, each on the other side).
  The chapter still ends on p. 22, which keeps only its left column of text; the book stays at 202 pages and
  nothing after the chapter moved.
- p. 22 (Jose, 2026-12-07): a full-height photo in its outer column (`art-side`, the kit's page 12), the Hotel
  Humboldt tower in the fog (`hotel-humboldt-niebla`, July 2010, a vetted alternate of the bank that the book didn't
  use yet); the chapter's last text moves to the right column. No page moved; the credits list the photo.
- p. 26 (Jose, 2026-12-07): a half-page photo at the foot of the Recorrido's introduction (`art-bottom`, the kit's
  page 8): Parque Central's towers and the city toward the hills (`parque-central-desde-arriba`, 2009, unused until
  now). 285 pt high, not the kit's 332: at 295 pt «Cómo leer un lugar» already spills onto a second page and every
  zone page swaps sides. «Cómo leer un lugar» now opens the right column; no page moved.
- El Centro's first page, p. 28 (Jose, 2026-12-07): the photo over the title (`plaza-bolivar-catedral`) is out for
  now («temp remove»; commented out in `02-centro.typ`), and a strip at the foot of the page takes its place
  (`art-bottom`): the Teatro Municipal's gilded auditorium (`teatro-municipal-sala`, a vetted alternate of the bank,
  photographed in 2017), 250 pt high (Jose: about a sixth taller than the 215 pt that first sent «Los Malditos del
  Centro» to p. 29); the introduction and «Las esquinas» stay on p. 28. «El terremoto de 1812» moves before «Los
  Malditos del Centro» and opens p. 29 (Jose): after the section it no longer fitted under it and jumped to the
  right column, leaving a third of the page blank. From «El patio del Museo Sacro» to «El Metrocable» every entry is
  one page earlier than before; from «El Helicoide» on nothing moved.
- El Helicoide's photo (`el-helicoide-atardecer`), the side panel of p. 45, becomes a full page of its own on p. 46
  (Jose, 2026-12-07: `art-page`, empty text, before El Oeste's opener), and the entry's last page of text (p. 46)
  runs on in p. 45's right column: El Centro ends on p. 45 with «Ejemplo: La cúpula». The bank entry gets `opener:
  true` for the darkened copy full pages use. No page after El Centro moved.
- The alphabetical index no longer runs a section onto a full-page photo after it (`tools/book_index.py`, `trim()`):
  «Cúpula» and «El Helicoide» end on p. 45, not 46; «La maldición de la ciudad» on 22 and «Los Malditos de Caracas»
  on 22, not 23; «Los Fantasmas del Metro» on 182 and «Leyendas y espantos» on 182, not 183; El Centro (zona) on 45.
- El Oeste's photo over its title (`el-calvario-arco-capilla`, p. 48) is out for now (Jose, 2026-12-07: «temp
  remove»; commented out in `03-oeste.typ`). El Oeste's entries move one page earlier and its text ends on p. 64;
  Macarao's side photo (`art-side`) now falls in p. 65's inner column, a red box, with the rest of the page blank.
  Nothing after El Oeste moved.
- «Los Malditos del Oeste» now comes before «Subir al cerro» (Jose, 2026-12-07), and both fit on p. 48 without
  changing the text; «El 27 de febrero» opens p. 49. The page map is unchanged.
- A strip at the foot of p. 48 (Jose, 2026-12-07; `art-bottom`): the brick ranchos of Propatria, Catia, stacked up
  the hill (`catia-propatria-cerro`, 2013, a vetted alternate of the bank), under «Subir al cerro». 155 pt high, the
  most that keeps the whole sidebar on p. 48 without changing the text (at 160 pt it moves to p. 49). The page map is
  unchanged.
- Macarao's photo (`macarao-pinar`), the side panel at El Oeste's end that fell in an inner column after the
  photo over El Oeste's title came out, becomes a full page on p. 65 (Jose, 2026-12-07: `art-page`, empty text,
  before El Sur's opener); the bank entry gets `opener: true` for the darkened copy. No page moved.
- El Sur's photo over its title (`ucv-aula-magna-avila`, p. 67) is lower, 350 pt instead of the kit's 386 (Jose,
  2026-12-07), the most that lets «El velorio» fit on p. 67 (at 355 pt it stays on p. 68). «La gaveta sesenta y
  uno», «La Bandera», «Los monolitos» and «Coche y La Rinconada» move one page earlier; nothing after them moved.
- Los Próceres' photo (`proceres-corredor-crepusculo`, top of p. 77) is lower, 270 pt instead of the kit's 386
  (Jose, 2026-12-07), the most that leaves El Sur's last page (p. 81) with text in one column only (at 275 pt two
  lines stay in the second). «Ejemplo: El Mercado Mayor de Coche» moves from p. 80 to 79; El Sur still ends on p. 81
  and nothing after it moved.
- p. 81 (Jose, 2026-12-07): a full-height photo in the outer column of El Sur's last page (`art-side`), the UCV
  clock tower from below against a stormy sky (`ucv-reloj-contrapicado`, a new bank photo from Wikimedia Commons:
  «La hora restante», Marcela Martínez, 2014, CC BY-SA 3.0). Commons has no usable photo of La Mariposa (one, 640 ×
  480 px). No page moved; the credits list the photo.
- El Este's photo over its title (`plaza-venezuela-2007`, p. 83) is lower, 260 pt instead of the kit's 386 (Jose,
  2026-12-07), so «El centro comercial» fits on p. 83 (it still does at 265 pt, not at 270). «El terremoto de 1967»
  moves before «Los Malditos del Este» and opens p. 84 (Jose): after the section it no longer fitted under it and
  jumped to the right column, leaving the left one half empty. From «Ejemplo: El piso de los lunes» to «Ejemplo: El
  Museo de Arte Popular Bárbaro Rivas» entries move one page earlier; El Este still ends on p. 102, now with three
  lines in its right column, and nothing after it moved.
- A half-page photo at the foot of El Este's last page, p. 102 (Jose, 2026-12-07; `art-bottom`, the kit's 332 pt): a
  Petare barrio covering the hills, in black and white (`barrio-petare-bn-2010`, 2010, a vetted alternate of the
  bank). The page's text, which left three lines alone in the right column, now runs over both columns above it.
  Petare's photo on p. 99 keeps its 400 pt (lowering it to 350 pt sent those three lines back to the left column, but
  left «Los barrios de Petare» at the foot of p. 100; Jose chose the original), and «Los barrios de Petare» opens
  p. 101. El Este still ends on p. 102 and nothing after it moved; the credits list the photo.
- Website (Jose, 2026-12-07): the title links' icon is on the left of every title, before its text, no longer after
  it. The h2 titles in the text now hang it in the left margin on wide screens, as h3, h4 and the run-in heads did
  (their icons' right edges in one column); the bars, sidebar titles, captions and page titles have it inside, just
  before the text. Still 951 links, the same on every page.
- Los Cerros' photo over its title (`las-mercedes-desde-arriba-2008`, p. 104) is lower, 280 pt instead of the kit's
  386 (Jose, 2026-12-07), the most that lets «El cerro y los cerros» fit on p. 104 (at 282 pt it stays on p. 105).
  «El secuestro exprés» now opens p. 105; from «Las Mercedes» to «Ejemplo: La plaza Sucre» five entries move one page
  earlier. Los Cerros still ends on p. 121, whose right column now stops about halfway down, and nothing after it
  moved.
- A photo at the foot of Los Cerros' last page, p. 121 (Jose, 2026-12-07: «a half page»; `art-bottom`): the forested
  ridge of El Volcán with its antennas (`cerro-el-volcan-antenas`, 2013, a vetted alternate of the bank), under «El
  Volcán y los caseríos». 220 pt, not the kit's 332: at 225 pt the page's text no longer fits above it, the photo
  floats to a page of its own and every later page moves (a half page would also need El Hatillo's photo on p. 116
  below 240 pt). The text now runs over both columns above it; the page map is unchanged; the credits list the photo.
- El Ávila (Jose, 2026-12-07): the strip at the foot of p. 133 (`avila-en-llamas-2010`, in Sabas Nieves) is out
  (commented out in `07-avila.typ`), and so is the storm side panel of p. 135 (`avila-tormenta-rayos-2010`, in La
  Silla de Caracas). The zone's text now ends on p. 136, and p. 137, before El Litoral's opener, is a full page
  (`art-page`, empty text, as Macarao's on p. 65): Pico Naiguatá, the place the zone ends with, in silhouette under a
  burning dawn sky (`avila-amanecer-silueta-naiguata`, 2012, a vetted alternate of the bank; it gets `opener: true`).
  The storm went there first, but it is a mood photo of no place (Jose: a mood photo only when the page's places
  have none). From «Ejemplo: El pico Oriental» to «Ejemplo: El topo Goering y el Anfiteatro» five entries move one
  page earlier; nothing after El Ávila moved.
- Territorios de los Malditos (Jose, 2026-12-07): the strip at the foot of p. 163 (`cementerio-sur-calle-solitaria`,
  in «Los de Abajo») and the photo over «La Aduana» on p. 164 (`litoral-lanchas-al-anochecer`) are out (commented out
  in `15-territorios.typ`). The text closes up: from «Las taquillas de Maiquetía» to «La cabaña de la neblina»
  fourteen entries move one page earlier, and the chapter ends on p. 168, a left page. The right one, p. 169, before
  chapter five's opener, is now a full-page photo (`art-page`, empty text): the Knoche mausoleum in the banana leaves
  (`knoche-mausoleo`, 2012, a vetted photo of the bank; it gets `opener: true`), for «La libreta del alemán» in
  «Lugares de poder» and «El laboratorio de Buena Vista». Nothing after the chapter moved.
- «Leyendas y espantos» ends with a section of its own (Jose, 2026-12-07): «Las leyendas de ahora», until now the bold
  head of a paragraph after «Otros que se cuentan», is a section title at the level of «Leyendas y espantos»; its
  paragraph opens the section, and La Mancha Negra and «Los fantasmas del Metro» are its two entries (the text is
  unchanged). «Otros que se cuentan», after El Silbón, now fits in p. 181's left column instead of jumping to the top
  of the right one and leaving half the left one empty: La Mula Maniá's photo (`la-pastora-calle`, p. 179) is 245 pt
  instead of 250 (at 248 pt the sidebar jumps). The new section opens p. 181's right column; La Mancha Negra's photo
  stays at the foot of p. 182, whose right column now has only the last ganchos of «Los fantasmas del Metro» above
  it. The contents and the alphabetical index list the new title (`book/index.yaml`: «Leyendas de ahora, Las»); the
  rest of the page map is unchanged.
- Website: the home page keeps its photo, the Ávila storm (`avila-tormenta-rayos-2010`), now that the book no longer
  uses it (2026-12-07; it left p. 137). The site only copied the book's photos, so the home page lost its background
  and the build warned of a broken link; `website.py` now always copies its home photo (HOME_ART) and lists it in the
  credits, and `art_bank.py` prepares it as if the book used it.
- «Los Venadores» (Jose, 2026-12-08): the Venadores with a capital V, the organization the Core only names, as the
  Guía's antagonists and not as characters to play, and very few. A new section at the end of «Personas y amenazas»
  (after «Las leyendas de ahora»):
  - what they are, their five branches with Jose's names (los Árbitros, la Última Legión, el Ministerio de la
    Retribución, Némesis, el Underground), why there are almost none in Caracas, and what the Malditos know of them:
    rumours, one for each branch;
  - «El deber», the curse that binds a Venador to one Maldito, as the fichas use it: +1 against that Maldito and some
    resistance to emotional and psychic spells while bound; without it, the Reserva Principal drops 1 a month until
    the Venador finds another or dies;
  - the three in the city, each with a «ver», all three there the whole year (Jose: Darío first came in September for
    a job, which left him out of any game set earlier): Belkis Ochoa, a crime reporter at the Bello Monte morgue, of
    the Underground (Espanto, on the Core's Venadores); la hermana Escolástica, one of the five Hermanas de la Cruz,
    of the Ministerio, whom the Ministerio sends back to the Caracas convent when she feels a new bond (the Core's Hermanas de la Cruz, Terror); and Darío Lira, of the Última Legión, who has lived in
    Sabana Grande since 2008 with Itzel Saldaña, his right hand and his girlfriend (Jose), and two hired guns, Facundo
    Bertolotti and Wade Novak: the three are the employees of his bodyguard firm, not Venadores: his ficha makes
    them the Core's venadores, without a deber, Itzel in the Espanto column and the other two in the Escalofrío one, the
    venadores he generates (Jose: Itzel more dangerous than the other two), and hunts for
    whoever pays (Terror, on the Core's Venadores). Their bonds and what they are doing now are left unstated on
    purpose: Jose trimmed every line that fixed them.

  Chapter two's venadores paragraph ends with two sentences on them (ver «Los Venadores»), without moving a page. The
  calendar has no line for them. The index lists the Venadores, the five branches, the three people and Darío's employees
  (`book/index.yaml`). La Mancha Negra's photo at the foot of p. 182 (`autopista-valle-coche-noche`) is out (Jose),
  and the section fills pp. 182–183. The chapter now ends on a right page, so the full-page photo that closed it
  (`centro-lluvia`, p. 183) is out too: «Historias» opens on its left page as before, the book keeps its 202 pages, and
  no page outside the section moved.
- Version 0.3 (8 December 2026) on the credits page, for a delivery.
- Chapter two's opening fiction: the macaw stands on a traffic light in Altamira, not on the Cota Mil, an expressway
  with no traffic lights (Jose, 2026-12-08).
- Two elders renamed (Jose, 2026-12-08): Madre Camila Hadrid is now **Madre Ilona Varga**, because the Core's Báthory
  matriarch, in its chapter 2 fiction, is «Madre» Camilla Hadrid, and the abuela Apolonia is now the **abuela
  Saturnina**: every mention, Madre Ilona's section, the territory «La quinta de Madre Ilona», the index and
  `notes/existing-canon.md`; the same names in the Personajes book (Evi) and the Foundry modules. The rest of the
  book's people were checked against the Core: no other name is shared. Page map unchanged but for the two headings.
- Version 0.4 (8 December 2026) on the credits page, for a delivery.
- Version 0.5 (8 December 2026) on the credits page: the style pass E1–E7.
- Maps: `tools/maps.py` tries public Overpass mirrors in turn; the OpenStreetMap and terrain downloads are in git.
- Website: a «Metro» page (`metro.html`, linked beside «Mapa») with the maps appendix's schematic as an SVG in the
  open fonts and the appendix's text; `97-mapas.typ` names them `metro-figure` and `metro-text` (the PDF is unchanged).
- Introducción rewritten by Jose (2026-12-09): «Caracas y sus alrededores», «Algunas maneras de empezar», «Lo real y
  lo imaginado», a 2010 that can stretch to nearby years, looser myths, the X card left to the table's own tools;
  gone are the player-characters paragraph, the Core-rules paragraph, the appendices' credits and index, and «Una
  imagen» (Garrido). Still four pages; the page map moved only «El tono» (p. 8). Claude's review fixes, approved by
  Jose: typos (este libro, ciudad, coincidencia, más, qué herramientas), agreement, commas, «las treguas se rompen».

- Page references in the PDF (Jose, 2026-12-11): every «(ver «Nombre»)» prints as «(pág. N)», linked to the page
  (`page-refs` in the template, applied in `book.typ`; sidebars leave a `<sidebar-title>` marker); two names give
  «(págs. N y M)»; three or more keep their names, each with its page (the Introducción's «Un solo lugar»). Names are
  looked up as the site does; an unknown one stays in red with «??». The website keeps the names as links. The
  references in «ver» no longer count as index mentions. The book went from 206 to 204 pages:
  - chapter two now ends on p. 22, a left page: the Ávila photo page fills p. 23 before the Recorrido's opener, and
    the Hotel Humboldt side photo is left out (`hotel-humboldt-niebla`, `site: true`);
  - La periferia ends on a left page: a full-page photo of the Colonia Tovar in fog (`colonia-tovar-neblina`,
    `opener: true`) fills the right page before Territorios' opener.
- Layout after the 2026-12-10 review (2026-12-11): the Hotel Humboldt side photo on chapter two's last page; a
  full-page photo of the Cuartel San Carlos (`opener: true`) between La Pastora and La Torre de David, so the zones
  after El Centro keep their sides; the half-page photos at the end of El Este (`barrio-petare-bn-2010`) and of Los
  Cerros (`cerro-el-volcan-antenas`) left out, as each had fallen alone onto a page of its own (both `site: true`).
- Chapter two's last page (p. 22, Jose, 2026-12-11): a photo of a 2010 storm over the Ávila at its foot
  (`avila-tormenta-rayos-2010`, 230 pt high, the most that keeps the page's text on it).
- El Remanso de Naiguatá's pin moved about 500 m north (10.5379, -66.8037): it sat on the Anfiteatro's.
- «Bienvenidos a Caracas» (Jose, 2026-12-11): the sidebar «Lo que hay en 2010» moved to just before «Santos y fiestas».
- The sidebar «Las reglas de cada zona» is now «Costumbres malditas de cada zona» (Jose, 2026-12-11), with its
  references and its index entry.

### Written by Claude (drafts, not approved)

- The broken truces as «la paz rota» outside «Historias» (Jose, 2026-12-11): chapter two «Y la paz de la ciudad se ha
  roto»; Introducción «*La paz rota.* La paz de la ciudad está rota en tres lugares»; Territorios «con la paz rota de
  2010», «Si una mano rompió la paz de la ciudad en 2010». The sidebar title «Las roscas y las treguas rotas» stays.
- Territorios neutrales (Jose, 2026-12-11; Claude's wording, approved): two new ones, El Sambil («Y luego está el
  Sambil… todos son clientes») and el parque del Oeste («nadie lo acordó: … los muertos de 1992 no soportan la
  violencia… Los Malditos no tuvieron que ponerse de acuerdo. Aprendieron»), in their zones, their places and chapter
  two, whose introduction now names two that do not depend on fear. Doña Clementina and Víctor Moreno are people one
  usually finds there, not guardians («Allí se encuentra casi siempre a doña Clementina…», «En el hotel los recibe
  Víctor Moreno…»); Clementina's 1812 memory moved from «La plaza Bolívar» to her own entry. «Tregua» becomes «paz» or
  «acuerdo» outside «Historias» (the chronicle «Las treguas rotas» and the references to it keep it); index entry
  «Paz de la plaza». El Este: only the Accursed's gatherings are by invitation («Cuando los Malditos del este se
  reúnen, nadie entra sin invitación»; «Pero todos se reúnen igual: a puerta cerrada»; Petare's «no bajan a cazar a
  las urbanizaciones»), and El Oeste's contrast follows. The storm photo on p. 22 is now 230 pt high.
- «Terreno neutral» is now «Territorio neutral» throughout (Jose, 2026-12-11), and the zones say it more fluently
  (Claude's wording, approved): «Y en medio de todo está la plaza Bolívar, territorio neutral desde hace dos siglos»;
  «La Ciudad Universitaria, en cambio, no es de nadie: … los Malditos la respetan como territorio neutral»; «El Ávila
  tiene dos territorios neutrales. Uno es la cumbre, y la paz que allí se guarda es más vieja que Caracas… El otro es
  el Remanso, un claro cerca del Naiguatá que solo conocen los Malditos, y ese no necesita tregua: es una fisura…».
- Introducción, «Una caja de herramientas» (2026-12-11): Jose's new paragraph on the book's myths, with Claude's fixes
  (approved): «Los mitos y leyendas de este libro mezclan tres cosas: lo que el material publicado por Onyx Path
  Publishing establece…; mitos y leyendas que existen en Venezuela y en otras partes, sobre todo en América Latina; y
  creaciones propias…».
- The zones' rules, last step (Jose, 2026-12-11; Claude's wording, approved): what was left are beliefs, mundane
  superstitions the Accursed suspect hold some truth, with rumoured, unclear consequences and no mechanics. El Sur:
  «La creencia más vieja del sur es esta: *al muerto se le deja pasar*… Dicen que el que detiene a un muerto… se queda
  con él, y nadie se pone de acuerdo en qué quiere decir eso…»; «*al santo que se le promete se le paga*» (was «lo que
  se apuesta se paga», which repeated the city's «lo que se debe se paga»). Los Cerros: the entierros, «las botijas de
  morocotas que de noche se delatan con una luz», «cada entierro tiene un ánima que lo cuida…». El Ávila: «dos
  creencias viejas»; «el primero que lo oye despertar es el que prendió la candela». New beliefs: El Centro, «no se
  barre de noche hacia la puerta…» (invented: the link with the dead); El Oeste, the fog («el que se asoma ve a alguien
  que conoce, y que ese alguien ya está muerto»); El Litoral, «Cuando la quebrada suena de noche… nadie duerme». The
  sidebar «Costumbres malditas de cada zona» is gone (Jose); the Recorrido's introduction («las creencias de su gente:
  supersticiones de los mundanos que los Malditos sospechan que tienen algo de cierto»), «Las reglas de la ciudad» and
  «Supersticiones» («Cada zona de la ciudad tiene además sus propias creencias, y el Recorrido las cuenta») follow.
  El Sur grew a page: its last side photo is left out (`ucv-reloj-contrapicado`, `site: true`).
- The zones' rules, third step (Jose, 2026-12-11; Claude's wording, approved): no zone owns a rule any more.
  Chapter two's first city rule, «todo tiene dueño», is now «*antes de meterte, pregunta*» (Jose chose the name): not
  everything has an owner, or a visible one («edificios abandonados, terrenos baldíos, quebradas, plazas y terrenos
  públicos que, por ser de todos, no son de nadie»), «sin cartel en la puerta», «sin averiguar antes de quién es»; the
  sentence with each zone's version is gone. The Primordiales: «la costumbre de preguntar antes de meterse en un
  lugar». The seal (El Centro), the permission (El Oeste, «En el oeste, saber de quién es cada cosa es fácil para el
  que vive en el barrio…»), Petare («Petare es otra cosa»), the lomas (Los Cerros, «Aquí el reparto es el de los
  Primordiales…»), Maiquetía and the Progenie de Vodník's shore (El Litoral) are now description. The sidebar keeps
  only El Sur, Los Cerros (lo enterrado) and El Ávila.
- The zones' rules, second step (Jose, 2026-12-11; Claude's wording, approved): the truces are the zones' terreno
  neutral, not rules: «El terreno neutral del centro es la plaza Bolívar», «El terreno neutral del sur nació con la
  Ciudad Universitaria», «Su terreno neutral es la cumbre, y es más viejo que Caracas: antes de que llegaran los
  españoles, los Malditos de los pueblos del valle y los de la costa ya subían a la cresta…». Chapter two: «La cumbre
  del Ávila» (was «El Hotel Humboldt») with «La tregua es más vieja que la ciudad: ya la respetaban los Malditos de
  los pueblos indígenas del valle y de la costa»; the plaza is «la tregua más vieja dentro de la ciudad»; «no se
  calienta la zona» takes «nunca en la casa de nadie…» from Los Cerros, whose rule is gone. El Este: «se entra por
  invitación» and «el escándalo no sale de la casa» become a description («a puerta cerrada», «En el este nadie entra
  sin invitación…»); El Oeste gets its open parties in contrast. The rule counts and the sidebar follow. El Oeste
  grew a few lines: Macarao's full-page photo is left out (`macarao-pinar`, `site: true`).
- The zones' rules, first step of their rethink (Jose, 2026-12-11): what only describes a zone is no longer a rule
  (approved by Jose): «Y debajo de todo están los muertos» (El Centro); «La regla del oeste es la del cerro», «Lo que
  el centro bota, el oeste lo recoge», «Y arriba está el monte» (El Oeste); «Hay algo que nadie dice en voz alta: los
  del 99 no se han ido todos» (El Litoral). The sidebar «Costumbres malditas de cada zona» follows: «el Recorrido
  recoge las que más se oyen», the four left out, and the Litoral's two as its zone says them.
- El Recorrido's introduction (2026-12-11, Jose's rewrite; Claude's fixes, approved): «las costumbres más conocidas
  que tratan de seguir allí», «cada uno con lo que hace falta para dirigir una escena allí», «Todos los lugares del
  Recorrido siguen el mismo orden», a comma; «Complicaciones y Mejoras»: «…de quien actúa en él; se usan como…».
- El Recorrido's opener fiction rewritten (2026-12-11, approved by Jose): a night taxi driver's terms, zone by zone
  («—¿Pa' dónde va, mi pana?… Al Ávila no subo de noche. Súbase. Y no le hable al que va atrás: ese ya pagó.»).
- Introducción, «Una caja de herramientas» (2026-12-11), PDF only (the site keeps the «ver» sentence): «la página entre
  paréntesis, como «(pág. 31)», es la del lugar o la sección que se cita, y en el PDF lleva a ella con un clic.»
- «Las reglas de la ciudad», «todo tiene dueño» (2026-12-09): Jose asked for the city's mundane power and rewrote
  Claude's draft; Claude's review fixes, applied at his request: «y casi nunca es un Maldito, sino el gobierno…»,
  «Lo que sí reclaman los Malditos, aunque no siempre con éxito, son los espacios liminales: cuando se descubre uno
  dentro de la propiedad de un mundano, tarde o temprano alguien busca hacerse con él. Y, al final, cada Familia y
  cada Maldito reclama su cuadra…»; typos.
- «Las reglas de cada zona», opening (2026-12-09, Jose: three rules is too mechanical; they mirror the zone's
  Malditos): «Los Malditos de cada zona tienen además costumbres propias. No son un código ni son las únicas: el
  Recorrido recoge tres por zona, las que más se oyen y las que mejor dicen qué les importa a sus Malditos. Aquí van
  resumidas.» «La tercera» lost its last sentence (the Ávila's summit; Jose). «La segunda»: review fixes.
- «Los Primordiales» (2026-12-10, same criteria as the other Lineages: each Family's concept woven into its Caracas
  member, from the Core and the gazetteer; the opening sentence is Jose's): the Lyka's blocks «nadie les cobra nada a
  los vecinos, y los malandros saben que allí no conviene atracar a nadie después de las diez»; Yolimar's «manada»;
  «Otra Lyka, la abuela Saturnina… sabe quiénes son los monstruos que gobiernan el valle y nunca lo dice»; the
  Esfinges «Desde los tejados de La Pastora, donde sus gatos son los dueños… deciden quién sube por la cuesta», and the
  one at the Caricuao zoo; the Hydes «a buscar la fórmula que Knoche se llevó a la tumba»; the Ocho Manos «que guardan
  secretos como otros guardan plata… un edificio que escucha todos los teléfonos»; the Vodník as the Brito of La
  Guaira's port. Layout not yet checked.
  Second pass on Jose's notes: the Lyka of El Silencio get a named leader (new character, below); Saturnina «a la que
  todos temen y respetan» (Jose's); the Vodník «son los Brito de Punta de Mulatos, lancheros y estibadores que mueven
  por el puerto lo que no puede viajar por correo: reliquias, huesos, objetos malditos, cajas que respiran»; the Ros
  «guardan en sus cuatro quintas una biblioteca que pocos de afuera han visto, y desde que… apareció muerta la tía
  Ondina… se vigilan entre ellos» (the name changes dropped, Jose: irrelevant here).
  Third pass on Jose's questions (each Family through a named member): Saturnina's sentence gets its verb; the
  Esfinges of La Pastora are the hermanas Landaeta (new, below) and the Caricuao one is Yamileth González; the Hydes
  are doctora Mireya Salcedo and hers, at the Instituto de Medicina Tropical and Buena Vista; «Las Ocho Manos no
  tienen jefe, sino oídos»: Aracelis Mora, Teófilo Antequera and someone in the Helicoide's basements «cuyo nombre ni
  ellos mismos dicen»; doña Nieves Brito leads the Brito, «nada sale del puerto sin que ella lo sepa»; the Ros: the tía
  Ondina «la que mandaba», and since her death «nadie manda» (also in «Los Chaguaramos y Santa Mónica»).
- «Los Hechiceros» (2026-12-10, same criteria as the other Lineages: each Family's sacrifice, from the Core, woven
  into a Caracas member from the gazetteer): «En Caracas, cada Hechicero paga su magia con algo distinto, y lo que paga
  dice de qué Familia es» (in place of the Core summary); the Archivistas «deciden qué se recuerda y qué se pierde»
  (Academias, Carmen de Uria «que tiene nombres de más»); the Custodios through the profesora Nancy Albornoz, Palma, and
  the dying palmetum; the Liberados «no tienen jefes ni dueños… y nadie se queda atrás»; the Gilabert «porque cree que
  el poder obliga», and Fuerte Tiuna «con colchones… y con cámaras»; La Red «las conexiones son la única moneda, y
  también lo que se quema», the Catire Zambrano and Ligia Bastidas (the «compro oro» dropped); the Sin Rostro «se llaman
  entre ellos primo y tío… no se quedan con nada de lo que roban, ni siquiera con el crédito». Layout not yet checked.
  Second pass on Jose's edits: «dice cuál es su Familia» (not «linaje»); the Gilabert's foundation first at Fuerte
  Tiuna «con colchones y comida, y con fotógrafos» when the December rains fill it with damnificados; Ligia Bastidas
  «de la misma Familia», in Altagracia; the Sin Rostro «rompían juramentos, pactos y maldiciones a cambio de lo que
  pidieran en una joyería… que nunca vendió nada» (the «primo y tío» line dropped by Jose).
  Third pass: the Catire Zambrano knows «quién o qué llega en qué vuelo, y a quién venderle el dato»; in «Los
  Primordiales», Saturnina «que dice tener ochenta años» (she looks far younger than she is, «Los mayores»).
- «Los mayores» (2026-12-10, from what the Core's Lineages and Families say of their elders, from reverence to
  horror): the young's mixed views by Lineage («Los Muertos jóvenes les piden permiso y les aguantan las historias; los
  Hambrientos jóvenes les pagan lo que les deben y se apartan de sus pleitos; los Primordiales jóvenes se burlan de ellos
  a sus espaldas y bajan la voz cuando entran»); don Severo's tithe «sin devolverles nada»; Misia Eloína retells her
  stories to the young Sombras «que ya se las saben»; don Ceferino's muchachos «le dicen abuelo»; Saturnina's nickname
  «Doña Bárbara» (Jose's), «pero nunca delante de ella»; a new paragraph on the unnamed Ocho Manos elder in the
  Helicoide's basements who eats his young. Layout not yet checked.
  Second pass on Jose's rewrite of the opening: «A unos se les pide permiso y se les aguantan las historias; a otros se
  les paga el diezmo y nadie se mete en sus pleitos; y de otros se burlan los jóvenes a sus espaldas, pero bajan la voz
  cuando entran».
- «Los mayores», the list (2026-12-10, Jose: about two per Lineage, no repeated Family): Misia Eloína and the
  rocker Nelly Carvallo (Muertos; Jose: her, not Romania Ponte); don Severo, Madre Ilona and doña Leonor Brandt (Hambrientos); doña Clementina and don
  Ceferino (Proscritos); doña Nieves Brito and the abuela Saturnina (Primordiales); the profesora Nancy Albornoz, Palma,
  «no piensa salvarlo de la sequía», and don Jaume Gilabert (Hechiceros); doña Chela moved to «Hay otros mayores, menos
  conocidos fuera de su Familia», with the señora Romania Ponte. «Y falta uno» (Teodoro Volsce, after that sentence). Layout not yet checked.
- New and reworked characters (2026-12-10):
  - the señora Romania Ponte (Jose's name), the Maven of «El Cementerio del Este» who was Nelly Carvallo: she turns wakes
    into parties (ron, cuatro, dominó), an old-school Maven whose deals have no refund, the queen of the Venezuela
    saudita's parties, «la mejor que dio fue su propio velorio»; the place's curse becomes «Si en un velorio una señora
    que nadie conoce te ofrece un trago, no le digas tu nombre»; its hook renamed;
  - Nelly Carvallo, now a rocker Maven of twenty at the Greenwich Pub, «Altamira y La Castellana» (Jose: died at a Soda
    Stereo concert): she died in July 1987 crushed against the stage at the Mata de Coco (the concerts are real, her
    death invented) and keeps young by borrowing young bodies, «el trato no tiene devolución»;
  - don Jaume Gilabert, the Gilabert patriarch (Jose's choice; name, 1946, the suite, «l'avi» invented), also in
    «Altamira y La Castellana»: the suite that is never let is his.
  All in the index.
- «Los que cazan a los Malditos» (2026-12-10, checked against the Core's hunters): the hermana Escolástica named among
  the five Hermanas, «la única venezolana… de Carora» (her Venador side left to «Personas y amenazas», for the Guía);
  the Caperucitas Rojas «en más de un barrio… se quedó con algo suyo, la piel, la plata o una pluma» (was «no hay barrio
  sin una muchacha… le quitó la piel»); the expulsionistas «A las cinco de la tarde se van, terminen o no»; the arcontes'
  Forjados in the Metro, «el andén se llena de gente que no parpadea»; the police «renegados». Layout not yet checked.
  Second pass on Jose's edits: the streamers' videos «circulan durante años, y cada tanto alguien sale a buscar qué fue
  de verdad lo que se grabó»; «es probable que nadie investigue lo que hizo, a menos que se haga enemigos…»; the
  Hermanas' «casi todas son de buen corazón: matar a una pesa como pocas cosas» restored.
- «La maldición de la ciudad» (2026-12-10): «Las quebradas del Ávila arrastran hacia el mar…» (the Guaire flows to the
  Tuy, not to the Litoral); «no saben con quién tratar ahora» (in place of «a quién comprar», already twice in the
  chapter); 2010 «…y, al final, de las lluvias que dejan a miles sin casa»; «(ver «Las treguas rotas»)». Layout not yet
  checked.
  The palms explained (Jose: hard to follow): «Este año, por los incendios, los palmeros de Chacao no bajaron las palmas
  del Ávila… la fiebre amarilla que esas palmas tenían encerrada en la montaña desde 1770 ya viene bajando».
- New characters (2026-12-10): the hermanas Landaeta, three spinster Esfinges in their house at the esquina de Dos
  Pilitas (a real La Pastora corner, from `notes/research/centro-facts.md`; names invented), added to «La Pastora» and
  the index.
- New character (Jose, 2026-12-10: «joven buhonera, tiene una pandilla de vigilantes»): Yusleidy Pinto, Lyka, leads
  the Camada de El Silencio; added to «El Silencio y la avenida Baralt» (a 22-year-old who sells phone cases on the
  Baralt, became Lyka the night she went for two men robbing her mother's goods; her «vigilantes») and to the index.
- «Los Proscritos» (2026-12-10, Jose: written as the Nefilim see it; the Proscritos descend from beings of the
  Afuera, not only from the arcontes; each Family's concept woven into its Caracas member; his answers to his own
  questions in the text): «suelen echar raíces en las comunidades donde viven y meterse en lo que importa: saben que el
  que se aísla, se pierde»; the Ángeles' war «que los demás ignoran» and Johana Ramírez; don Ceferino's palms keep up
  there «lo que dejó la fiebre amarilla de 1770»; the Flaco Sanabria «les ofrece a otros choferes el trato que él hizo
  con un Forastero… sin decirles cuándo se cobra»; the señora Rosalba; doña Clementina «anota en el libro de actas que
  heredó de su familia…; en 1812, cuando se acordó la tregua, era una adolescente que aún no había despertado a su
  Maldición», «Su pariente Rufino Quintero» in La Bandera; Ifigenia «y su pariente la Comadrona» (Families call each
  other parientes, Jose). Review of Jose's re-edit: the Flaco «les ofrece a otros choferes el trato que hizo él, un
  carro que no se queda atascado nunca, a un precio que nadie les dice hasta el día en que se cobra»; doña Clementina
  «anota cada trato… en el libro de actas que su familia lleva desde 1812, cuando se acordó la tregua», «y su pariente
  Rufino Quintero…»; Ifigenia «pierde la cuenta del tiempo y por eso cuida los relojes», the Comadrona «se le escapan
  polillas de la boca». Third pass: the war «de la que los demás no saben nada»; don Ceferino «vela por los
  palmeros»; Ifigenia «se ocupa de los relojes»; the Comadrona's «hospital materno infantil de Los Jardines, que nunca
  se terminó». Layout not yet checked (chapter two still being edited).
- New canon (Jose, 2026-12-10), also in «La plaza Bolívar»: doña Clementina inherited the truce's book from her family,
  which has kept it since 1812; she saw it signed as an adolescent not yet awakened to her Curse. «Chacao»: the
  epidemic of the palmeros' promise is now «la fiebre amarilla de 1770» (the traditional account; fiction may depart
  from it).
- «Los Hambrientos» (2026-12-09, review of Jose's edit on the «Los Muertos» criteria): «En Caracas, los
  Hambrientos…»; don Severo «no hay nadie en la ciudad que sepa tanto ni que lo cobre tan caro»; Madre Ilona «reina
  sobre hermanos que casi todos vienen de abajo y no piensan volver»; the Corazones Negros «se beben las emociones
  fuertes»; the Profesor «se comió durante décadas a policías, delatores y torturadores»; the Vorare «que comen almas,
  protegen a quien les parece que lo merece».
  Second pass on Jose's re-edit (what they eat woven in, not «que comen…» asides): Madre Ilona «reina sobre unos
  hermanos que vienen de abajo y se niegan a regresar»; «Una procesión del Nazareno, con su dolor, su culpa y su
  esperanza a gritos, es para los Corazones Negros un banquete…»; «a los Gaki nunca les han faltado fantasmas para la
  mesa».
  The Vorare close the paragraph with the engineer of La Mariposa: «Y en la planta de Las Mayas, el ingeniero Édgar
  Álvarez, un Vorare, decide en secreto qué barrios reciben agua primero, y se come el alma de los que la acaparan;
  lleva la cuenta en una libreta que ya va por la mitad».
- «El casco de Petare» (2026-12-09): the señora Yajaira Mota «Cuida a los de la redoma, y el que se mete con ellos lo
  paga con el alma», replacing «Los Vorare comen almas para proteger a los necesitados».
- «Los Muertos» (2026-12-09, Jose: the Families' drives were wrong, e.g. the Furias «no olvidan»; tie the drives to
  what they do in Caracas): the Zeds at the morgue «a unos los despacha para que terminen de irse y a otros les ofrece
  un puesto en la empresa»; the Guardianes «a veces los cuidan tanto que los ahogan»; the Sombras «siguen de cerca a
  los que tienen algo que esconder… hasta que la culpa los tumba, y después lo cuentan en los velorios de Misia
  Eloína»; the Furias guide the Retén's spectres hunting the guards, others the Caracazo's shooters; the Mavens «viven para
  las noches de estreno de Bellas Artes, y no siempre esperan a que la emoción llegue sola»; «otros repiten cada
  sábado en Los Palos Grandes la fiesta en la que murieron en 1967»; «Uno de los Poltergeists vive dentro del Cristo
  de Antímano»; doña Chela «al que no paga
  lo deja en la ruina y en boca de todos».
- The Cerros' third rule is «lo enterrado allí se deja» everywhere (2026-12-09, Jose): the Recorrido's poem and
  «Los Malditos de los Cerros».
- The Ávila's summit rule is «en la cumbre no se agrede» everywhere (2026-12-09, Jose): the Recorrido's poem, «Los
  Malditos del Ávila» («en la cresta nadie le pone la mano encima a nadie, por ninguna deuda de abajo…»), the Hotel
  Humboldt in «Terreno neutral» («nadie agrede a nadie, por ninguna deuda de abajo…») and «El cuaderno del alemán»
  («En la cumbre no se agrede, y sin embargo alguien mató»).
- A fisura near Pico Naiguatá (2026-12-09, Jose: a place mundanes don't visit, whose way only the Malditos know,
  about 500 m from the Anfiteatro; only «es una fisura» and the Core page, no description): «El Remanso de Naiguatá», a new
  example in «El pico Naiguatá» («A unos quinientos metros del Anfiteatro, fuera de todo sendero, una grieta entre
  las rocas baja a un claro de hierba que no sale en ningún mapa…»), with no map pin; a neutral ground in «Terreno
  neutral» («*El Remanso.* … Es una fisura (LR), el único terreno neutral de la ciudad que nadie puede romper»; «Solo
  uno de ellos no depende del miedo, porque es una fisura»; ); in «Los Malditos del Ávila» («Cerca del Naiguatá ni hace falta la regla: allí hay una
  fisura que solo conocen los Malditos»). The broken-truces paragraph left chapter two (Jose: it is a story hook,
  and «Las treguas rotas» in «Historias» has it); the references to it now point there, and that sidebar adds «El
  Remanso no le sirve: una fisura no se rompe». Amparo Núñez's quinta sentence repaired. El Ávila's text now reaches
  p. 137, so its dawn Naiguatá photo is out (kept in a comment). The book stays at 202 pages.
- «¿Cuántos son?» (2026-12-09, review of Jose's edits, applied at his request): «en Caracas pueden pasar años antes
  de que alguien la note»; «La mayoría de los Círculos de la ciudad no aparece…»; «Entre ellos estará, seguramente,
  el de tus jugadores»; typos.
- «La Caracas de los Malditos» (2026-12-09, review of Jose's rewrite, applied at his request): «conspiraciones pequeñas
  y no tan pequeñas que se enredan con las vidas de millones de personas…», «El que no la tiene, espera y hace cola»,
  «para orientarse en ella»; typos and agreement. Calendar: «una foto de cadáveres».
- «Caracas, 2010» (2026-12-09, review of Jose's edits, applied at his request): «En 1998 fue elegido presidente uno de
  los líderes de esos golpes, y en 1999 llegaron una constitución nueva y el deslave de Vargas»; «raspar el cupo»
  glossed («es decir, sacar con la tarjeta los dólares del viaje y venderlos al volver»); «se devalúa el bolívar»;
  «Además está el Metrocable de San Agustín»; the «2010, mes a mes» cross-reference restored; typos and «» quotes.
- «Supersticiones» (2026-12-09, Jose asked for it; Jose's heading and first paragraph): the household defences
  (sábila with a red ribbon, the broom behind the door, azabache, the red thread for hiccups, the ojeado child, the
  handbag on the floor, «el martes, ni te cases ni te embarques», the black moth, the owl, New Year's Eve) and a
  closing paragraph: some of them work in the Malditos' world, «un poco de folclore urbano basta para quitarse la
  _Mala Suerte_» (the Core's Mala Suerte status, #lr). To keep the book at 202 pages, the Hotel Humboldt side photo
  on p. 22 is gone: the chapter's text now fills that page.
- «Cómo hablan los caraqueños» (2026-12-09, Jose asked for it): the pava paragraph rewritten on the Core's idea that
  the world is a little worse and more cursed than ours («Todos Están Malditos»; «Incrustaciones y Brechas») and
  that the Malditos resist and control curses (Entramado): «en el mundo de los Malditos todo es un poco peor que en el
  real…», «la pava que a los demás les cae encima, ellos la ven venir, la aguantan y, con práctica, la tuercen o se la
  echan a otro. En Caracas, un Maldito no es el más pavoso de todos, sino el que sabe echar la pava.»
- Introducción (2026-12-09, review of Jose's rewrite; Jose asked for them): «lo que le da al Guía Narrativo opciones
  para seguir con agilidad en otro lugar», the «ver» convention restored («cuando el texto dice «ver» y un nombre
  entre comillas…»), «tan parecido o tan distinto a lo que aquí se cuenta como decidan el Guía Narrativo y sus
  jugadores», «Aun así, la base del libro es contar las cosas lo más parecidas posible a como eran en 2010», «Este
  libro toca heridas reales: la política venezolana, la tragedia de Vargas…».
- Website photos (Jose, 2026-12-09): every place the book shows no photo of gets one on the site (47 places, chosen
  from the bank's vetted alternates and approved by Jose), marked `site: true` in `art/bank.yaml`; never in the book
  (the PDF is unchanged). Their downloads are kept at 2200 px in `assets/photos/` (+39 MB). A new bank field, `crop`,
  keeps a box of a photo (La Francia's neighbouring sign, El Rosal's dashboard, Pérez Carreño's ambulance, El Valle's
  flag-painted column). Then two found on Commons (640 px, so only a light filter, `paint: 2`): Carmen de Uria (the
  «Bienvenidos» sign among the boulders, December 2000) and La Mariposa (the reservoir, 2011). El Manicomio has no
  usable photo on Commons or Openverse: it shows an AI-generated image Jose gave (Nano Banana 3; `source: generated` in the bank,
  kept in `assets/photos/`), credited «Imagen generada con IA; no es una fotografía del lugar.».
- Website credits (Jose, 2026-12-09): «title, de author, licence; modificada y publicada bajo la misma licencia»,
  without «Foto:» or «vía Wikimedia Commons» (the title links to the photo's page); public domain and CC0 end in
  «modificada». The book's credits page keeps its wording.
- **El Litoral pilot** (`book/chapters/01-coast.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Litoral» with its three rules, and the sidebars «El estado Vargas en
    2010» and «Diciembre de 1999»;
  - the eight entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries.
  - Invented characters:
    - Argenis «el Gocho» Sanabria (Liga de la Encrucijada Oculta), a por puesto driver who made a pact in 2006;
    - the engineer Dilia Carreño (Custodios), at Tacoa;
    - el Catire Zambrano (La Red), the airport taxi dispatcher;
    - the Brito family of Punta de Mulatos (Progenie de Vodník), doña Nieves and el viejo Ramón;
    - Eleuterio Cedeño (Sombras), who plays the cuatro in La Guaira;
    - doña Altagracia Mendoza (Guardianes), a Muerta of the 1999 floods who runs a Macuto soup kitchen through her
      host, her neighbour Yolanda.
  - Invented groups and situations:
    - the Liberados commune in the old Macuto Sheraton, shared with 1999 survivors (squatters there are only
      reported from 2013);
    - the Gaki against the Guardianes over Carmen de Uria's ghosts;
    - the Archivistas' list of the missing;
    - the Hydes and don Severo hunting Knoche's formula;
    - El Coriano's ghost on guard.
  - The supernatural side of every real place is invented: the old viaduct creaking, the 1950s passengers in the
    1945 terminal, the forgotten containers, the Guipuzcoana ledgers, the dolls at the Castillete, the hotel's
    orchestra, Carmen de Uria returning at night, the objects the sea brings back.
  - Maldiciones Comunes:
    - Popular beliefs or sayings, adapted: the Viernes Santo sea (you turn into a fish), «cuando el río suena,
      piedras trae», «di hasta luego, no adiós».
    - From the Core's Muelles list: «no silbes en el muelle».
    - Every other line is invented.
  - The fiction on the opener is kept from the template draft.
  - Canon used: don Severo Iturriza (Ascetas), the Casa Báthory court, the Herederos, the Walter of Patanemo, Z.E.D. &
    Colleagues, the Gilabert (La Premiere), the Boquerón tunnel when the lights go out (a liminality, now with its own text).
- **El Centro** (`book/chapters/02-centro.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Centro» with its three rules, the sidebars «Las esquinas» and «El terremoto de 1812», and the opener fiction;
  - the twelve entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries and place-type lists.
  - New canon: the truce of the plaza Bolívar («en la plaza no se caza»), which the Nefilim say was agreed in the
    rubble of 1812; «el que tiene el sello manda» (the Herederos' paper power, shaken by the 2010 decrees).
  - Invented characters:
    - doña Clementina Mijares (Nefilim), keeper of the truce, who runs a photocopy and stamp stall near Gradillas;
    - «Julio», the Sin Rostro's watchmaker at La Francia, never the same man twice;
    - a Vorare selling protection in El Silencio's Bloque 1;
    - an Iscariote elder who claims he was at San Francisco in 1813;
    - Pacheco, the poncho-wearing flower seller of La Pastora's saying, made an ageless being.
  - Invented groups and situations:
    - the Sin Rostro's sixth-floor office in La Francia and its move to Sociedad: they are LOBO's «conocidos
      Hechiceros del centro»;
    - La Red's «compro oro» touts; the Báthory court losing its jewellers;
    - the Archivistas at the Academias and watching don Severo; the Herederos hunting colonial land titles;
    - the Corazones Negros and the Guardianes at the Nazareno; the Vid Rota and the Munificentes over a lemon tree;
    - the Camada de Lyka against the Vorare in El Silencio; the Herederos' basements in the Centro Simón Bolívar;
    - the Sombras and the Iscariotes at the Panteón; the Progenie de Vodník in the Catuche ravine;
    - the Esfinges and the Liga de la Encrucijada Oculta in La Pastora; the Iscariotes' recruiting in the Cuartel San
      Carlos in the 1960s;
    - the Liberados and the Herederos in the Torre de David; the Gilabert as patrons of Bellas Artes; the Mavens; the
      Vid Rota in Los Caobos;
    - the Liberados, the Mavens and the Rapaces in San Agustín; the Ocho Manos and the Furias in El Helicoide.
  - The supernatural side of every real place is invented: the thing in the cathedral tower (built on the modern
    legend «el enano de la catedral»), the voices in the Museo Sacro patio, the balance on La Francia's sixth floor,
    the empty seat at the Teatro Municipal, Juancho Gómez's ghost in Miraflores (no legend found), the voice in the
    Catuche, the Puerta de Caracas liminality, the nuns praying under Carmelitas, the lift and the falling objects of
    the Torre de David, the Teresa Carreño musician, the extra rider on the Metrocable, the film in the Teatro
    Alameda, the 301st shop and the dome of El Helicoide.
  - Used although not confirmed by the research, said as hearsay or kept from canon: the plague behind El Silencio's
    name (as «dicen»); the perfumerías esotéricas around Quinta Crespo (canon); «no bultos ni franelilla» in the
    plaza (as a superstition); the Parque Central towers as the country's tallest; bodegas on almost every floor of
    the Torre de David (reported early in 2011). La Francia has no map pin: its corner of the plaza isn't confirmed.
  - Maldiciones Comunes: adapted from the Core's lists (good luck for actors, museums walked clockwise, the second
    bus); «pedir la bendición» is a Venezuelan custom; every other line is invented.
  - Canon used: don Severo Iturriza on floor 40 of the Torre Este; the «Fantasma de Parque Central» video of 2009;
    Z.E.D. & Colleagues' empty floor in the Torre de David; the walled-up cells of the Cuartel San Carlos; the Camada
    de Lyka's blocks between El Silencio and the Baralt; the Gilabert (La Premiere) and their year-end gala; the
    Casa Báthory court; the Liberados' squats in San Agustín del Sur.
- **El Oeste** (`book/chapters/03-oeste.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Oeste» with its three rules («primero se pide permiso», «lo que el
    centro bota, el oeste lo recoge», «el monte está arriba»), the sidebars «Subir al cerro» and «El 27 de febrero»,
    and the opener fiction;
  - the eleven entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries and place-type lists.
  - Invented characters:
    - el Cirineo (Zeds), a candle seller who walks the west's ghosts up the Calvario steps to their end;
    - the licenciada Milagros Díaz (Ascetas), a heritage officer at the Instituto del Patrimonio Cultural who drinks
      the memories of the old people she interviews (she recurs in El Paraíso and Antímano);
    - la señora Petra (Guardianes), a Muerta of the Caracazo who leads the dead of the 23 de Enero bloques;
    - el Profesor (Iscariotes), a 1960s guerrilla who taught history in the parish for thirty years;
    - the officer Johana Ramírez (Ángeles del Campo de Batalla), in the PNB's first promotion in Catia;
    - la señora Ramona, a mortal bruja in the Catia market's herb aisle;
    - Anselmo (Quimeras), a patient of the psychiatric hospital since 1952;
    - the doctor Ulises Montes de Oca (Corazones Negros), who feeds on the patients' crises;
    - la señora Herminia (Guardianes de la Vid Rota), who keeps the El Junquito mountain and its fog;
    - the doctor Irma Guevara (Custodios), head of the Pérez Carreño weekend emergency, who chooses who lives;
    - la señora Amelia (Sombras), dead in 1961, in the invented quinta Mi Retiro of El Paraíso;
    - el Señor (Sin Rostro), the pran of La Planta, never seen twice with the same face;
    - la señora Rosalba Uzcátegui (Munificentes), who gives La Vega everything and collects in favours;
    - the doctor Luisa Torres (Gaki), head of the Gaki in the closed floors of El Algodonal;
    - a Poltergeist living in the Christ of Antímano's plaza;
    - the architect Benigno Salas (Hydes), of the Banco Obrero's experimental design unit, still living in Caricuao's
      1962 experimental block;
    - Yamileth González (Esfinge), the big-cat keeper of the Caricuao zoo.
  - Invented groups and situations:
    - the half-made door between the columns of the Arco de Santa Inés (a liminality);
    - the Ángeles meeting in the Cuartel de la Montaña since the Academia Militar; the New Year salvos as a ward;
      the lost half hour of December 2007;
    - a sealed basement door of 1958 in a superbloque (the Seguridad Nacional);
    - the Furias and specters of the Retén de Catia;
    - Telmo Romero's *El Bien General* in the hospital museum; the 1892 asylum's dead waking in Agua Salud;
    - the Rapaces' hunts in El Junquito (canon) and the Vid Rota's rule over them;
    - the Progenie de Vodník in the Guaire at La Yaguara and spawning at Las Adjuntas; La Red's truck dispatchers;
      the thing in the steel plant's oldest furnace;
    - the Mavens in the Pérez Carreño emergency; a Heredero taking the hearts of unclaimed dead from its morgue;
    - the Archivistas' neighbourhood in El Paraíso (from Sofía's and tío Isaac's canon);
    - the Club de los Jueves, the Liga de la Encrucijada Oculta at the UCAB; a Jesuit taught by an «angel»;
    - the Gaki's «garden» of tuberculosis ghosts at El Algodonal.
  - The supernatural side of every real place is invented: the steam whistle at Caño Amarillo, the half-door of
    Santa Inés, the hour of the Observatorio Cagigal, the screams by the Parque del Oeste, the 1940s film in the
    Teatro Catia, the women in old gowns in the El Manicomio sector, the hitch-hikers at the km 12 cemetery, the
    music in the burned galpón (canon), the nurse in the Hospital General del Oeste, the horses at the old hipódromo,
    the smoke from the La Vega chimney, the cough at El Algodonal, the man in Guzmán Blanco's windows, the coffee mill
    in the zoo's hacienda ruins, the pale figure in the river at Las Adjuntas.
  - Used although not confirmed by the research: a Holy Week procession up the Calvario in 2010 (the old pilgrimage
    was to the Valvanera shrine); Crespo's purchase of Caroata and the origin of Caño Amarillo (one 2017 source); the
    1960s urban guerrilla in the 23 de Enero (one book review); murals everywhere (reported in 2012); shortages of
    some foods in 2010 (not researched); the families waiting on the pavement at the Pérez Carreño (reported in 2013);
    the hospital auditorium and museum in ruins (reported in 2003); the Virgen de Fátima festival in El Junquito
    (local chroniclers); the km 12 cemetery as a lawn cemetery (from its name); María Lionza and José Gregorio prints
    in the Catia herb aisle (common in Venezuelan markets, not checked for Catia). The Observatorio Cagigal as keeper
    of the official time and the change of 9 December 2007 were checked by Claude (Wikipedia, timeanddate.com). La
    Planta and the Arco de Santa Inés have no map pin: neither is in OSM.
  - Maldiciones Comunes: adapted from the Core's lists (cross yourself before the altar; never turn left twice);
    every other line is invented.
  - Canon used: the La Yaguara galpón of December 2009 (only as hearsay; its plot is untouched); the Ros cousins and
    Eusebio Tovar, «baquiano de El Junquito»; the Archivistas' document boxes in El Paraíso; the PNB in Catia from
    December 2009. Mateo's La Vega boy, Thiago's Caricuao and the UCAB students of the stories are not used.
- **El Sur** (`book/chapters/04-sur.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Sur» with its three rules («al muerto se le deja pasar», «la
    autonomía se respeta», «lo que se apuesta se paga»), the sidebars «El velorio» and «La peste de 1918», and the
    opener fiction;
  - the nine entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries and place-type lists.
  - New canon: «la autonomía», the Malditos' pact that makes the UCV campus neutral ground; the Castillo Monte Líbano's
    round table as a place for truces.
  - Invented characters:
    - the profesora Nancy Albornoz, «Palma» (Custodios), keeper of the Jardín Botánico's palmetum;
    - the doctora Mireya Salcedo (Hydes), who studies the curse as a tropical disease at the Instituto de Medicina
      Tropical;
    - «la Monja», a Poltergeist who feeds the students' ghost story in Comunicación Social's darkroom;
    - the Sin Rostro car thieves of «el triángulo» and their «tío», who runs a body shop by the Valle–Coche highway;
    - a Furia of Colinas de Bello Monte who broke the Castillo's eagle of Peace (in a hook);
    - the licenciado César Peraza (Zeds), who waits for the newly risen dead in the morgue's corridor;
    - the señora Gloria Benavides (Esfinge), who sits with the families outside the morgue and guards the souls;
    - Rufino Quintero (Nefilim), who sells tickets for the 11:40 bus at La Bandera;
    - la Negra Yolimar (Camada de Lyka), who runs a boxing gym in Cerro Grande;
    - la Comadrona (Quimeras), who heals and delivers babies in El Valle's unfinished maternity hospital;
    - the coronel Héctor Lander (Ángeles del Campo de Batalla, son of Miguel), who recruits at the Academia
      Militar;
    - don Arsenio Sifontes (Munificentes), the tipster of La Rinconada who «cobra en suerte»;
    - the señora Aracelis Mora (Ocho Manos) and the coffee women of the Coche market;
    - doña Eloísa Requena (Guardianes de la Vid Rota), who keeps the water hyacinth of La Mariposa;
    - the ingeniero Édgar Álvarez (Vorare), who decides the water-rationing turns at Las Mayas.
  - Invented groups and situations:
    - the hunt in Tierra de Nadie on the night of the 22 October concert; Villanueva's unbuilt building that is there
      some nights (a liminality) and its plans stolen in the Rectorado fire; the Comadrona on the hospital's cameras;
    - the Ros books in a stolen car; the broken eagle; the CICPC operation in «el triángulo»;
    - the Zeds' recruiting office at the morgue; the girl who walked out; the hired sicario and the Sombras; the
      foreign photographer;
    - the black candles at Ismael's altar; Yorman's general's skull; the 1918 dead of La Peste waking with the
      Caracazo's;
    - the 11:40 bus and the girl from the 1950s; the ánima's curve and the expulsionistas; the Progenie de Vodník in
      the water main under the terminal;
    - the baby who never closes its eyes; the fumigation truck of Longaray; the first villagers under El Valle's
      church floor;
    - the Bicentennial parade cadet; the tank lost in 1988; the talking trunk among the damnificados; the Gilabert
      (La Premiere) bringing aid to Fuerte Tiuna;
    - the coffee woman's tip; the 1863 chest with a second treaty between the Families; the phantom station in the
      Tuy train tunnel; the Corazones Negros at the Poliedro;
    - the iron cross in the reservoir mud; the water turns favouring El Valle; the water hyacinth reaching the intake.
  - The supernatural side of every real place is invented: the cloud that turns in the Aula Magna, the Grace who looks
    away in the plaza Las Tres Gracias, the sixty-first drawer of the morgue, the dead of 1918 and 1989 arguing in La
    Peste, the procession of old villagers from El Valle's church, the marching boots among the monolitos, the burning
    floor of the Herradura Caliente, the voices in the empty Las Mayas pipes, the flu asleep in La Peste. The child on
    the La Rinconada Metro platform comes from a 2017 blog story, used with Jose's OK.
  - Used although not confirmed by the research, said as hearsay or kept from canon: the Monday body counts at the
    morgue door (one 2010 opinion column, seen as a snippet); the Pampero club as the morgue's origin and the
    immigrant settlers of Santa Mónica (both as «dicen»); «el triángulo» as the police name in 2010 (a 2013 article
    says «before 2013»); families selling their quintas to emigrate (general, not checked for these streets); coffins
    carried through the barrio at gang wakes (general; the motorcycle lap and the salvo are from 2007); concerts at the
    Concha Acústica in 2010 (canon line; none found for 2009–2010); the hundred wakes a day of 1918 (one historian, as
    «un historiador cuenta»). La morgue's «gaveta sesenta y uno» and El altar de Ismael have no map pin.
  - Maldiciones Comunes: popular beliefs, adapted: the UCV students' Pastor de nubes and hospital-bridge superstition,
    bread upside down, the owl that sings on the roof, washing your hands after a death, «di hasta luego, no adiós»;
    every other line is invented.
  - Canon used: doña Chela and Yorman «Calavera» Piñango at the cemetery; Z.E.D. & Colleagues at the morgue and «En
    Bello Monte, siempre hay alguien con quien hablar»; the Ros of Santa Mónica, tía Ondina's death early in 2010 and
    the prima Aurora's library (not the loupe or the Wyrm plot); the Gilabert. The player characters' places (Olivia's
    lab, Rosa's and Sofía's rooms in Los Chaguaramos, the forensic doctor at the morgue) are not used.
- **El Este** (`book/chapters/05-este.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Este» with its three rules («se entra por invitación», «el escándalo
    no sale de la casa», «al cerro se sube con permiso»), the sidebars «El centro comercial» and «El terremoto de
    1967», and the opener fiction;
  - the eleven entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries.
  - New canon: the three rules of the east; the Mijagual party of Mavens that has gone on since the 1967 earthquake;
    something that left with the earthquake rubble taken to La Carlota and is still in a hangar there.
  - Invented characters:
    - don Lisandro Peñaloza (Munificentes), who runs a hotel on the avenida Las Acacias;
    - the señorita Ifigenia Lárez (Quimeras), who keeps the clocks at the top of the Torre La Previsora and a file of
      strange insurance claims;
    - Pantaleón Sotillo, «el Gato» (Esfinge), who plays chess and asks riddles in the plaza Brión;
    - the licenciada Marisela Bracho (Ascetas), a bank-superintendency inspector who pays her tithe of secrets to don
      Severo;
    - Daniel Molina (Liga), a currency broker whose Forastero sets the permuta rate;
    - don Ceferino Ortega (Guardianes de la Vid Rota), one of the palmeros of Chacao;
    - la Flaca and her Corazones Negros, the Báthory's rejects who hunt in the Sambil;
    - the señora Amparo Núñez (Nefilim), who gives asylum in a La Castellana quinta;
    - the señor Teófilo Antequera (Ocho Manos), a conserje since 1981 whose web is every conserje of Los Palos Grandes;
    - padre Baltasar Itriago (Iscariotes), a priest of a nearby barrio who wants the golf course for the homeless;
    - Coromoto Rangel (Progenie de Vodník), who lost the Parque del Este lagoon when the Santa María replica was
      taken apart and the lagoon drained;
    - the Mendible family and the old Fermín Mendible of Santa Cecilia, «los Rapaces» (Serpientes Emplumadas) of La
      Carlota;
    - el Muchacho de la Nieve (Poltergeists), who appears in the monitors' static at the state television channel;
    - the señor Saúl Ledezma (La Red), a television fixer in Los Ruices;
    - Nicanor Tirado (Guardianes), a bearer of the Nazareno since the yellow-fever years;
    - the señora Yajaira Mota (Vorare), a street vendor at the redoma who dresses the vendors' Nazareno;
    - doña Eufrasia Lugo (Liberados), from the 1961 La Urbina invasion, whose permission you ask to go up the hill;
    - doña Cruz Figuera (Furias), who kills the killers of the boys of José Félix Ribas.
  - Invented situations (the Ganchos):
    - the December flood families in the Acacias hotel and the girl's shoebox; the Previsora claims archive leaving on
      Monday; a nest in the Pepsi ball, with the Rapaces and venadores;
    - an old Sombra's wake; el Gato losing to a boy; a dead man on the quebrada bridge and the Gaki;
    - a Báthory safe-deposit box in an intervened bank; the Forastero asking for names and clients losing what they
      own; fake dollars;
    - an extra palm and the dengue; a Corazón Negro in a Polichacao cell; la Flaca moving into the empty Sambil La
      Candelaria;
    - a fiscal's son fleeing the archons; something on the obelisk (the Rapaces, a Gilabert wedding, a video); a slab
      with Roche's company seal and the date 1948, and a stair under it (the 1948 tunnel study is real);
    - newlyweds trapped in the Mijagual party; someone cutting Antequera's web; a crack in the basement where the San
      José stood;
    - the official with the expropriation list; the first coffee plant of the valley under the eleventh hole; a
      Báthory hermano against padre Itriago;
    - the contractor's expulsionistas against Coromoto, and the Custodios; 1967 concrete samples in a La Carlota
      hangar; a false star in the Planetario Humboldt;
    - a cut in the signal that shows a house in Petare; the woman of the reflection moving west along Line 1; dolls in
      a closed Boleíta Sur factory and the Sin Rostro;
    - the dengue and taking out the Cristo de la Salud, with the Hermanas de la Cruz; the man in the hat gone from
      Bárbaro Rivas's paintings; the old cemetery by Campo Rico opened by the October rains, and the Gaki;
    - a Báthory hermano who went up without permission (Madre Ilona's deadline is Saturday); a war between two
      sectors; the weeping stone of the Virgen at La Dolorita and the Liga.
  - The supernatural side of every real place is invented: the back table of the Gran Café, the dark fountain, the
    old corner behind the Cubo Virtual, the Monday floor in El Rosal (Los Lunes), the barefoot footprints at San José
    de Chacao, the engine that starts in the Sambil's lowest level, the waterfall that falls upward at Altamira
    station, the 1970s runner on the Cota Mil, the bar table at the Country Club, the engineless planes over La
    Carlota, the Niño Jesús de Petare's changed clothes, the man in the hat in Bárbaro Rivas's paintings, the candles
    on a José Félix Ribas stair, the kite over the cross of El Morro, the silent dogs before the 1967 quake.
  - Legends from late or weak sources, used as 2010 folklore (Jose's rule): the woman in the window at Los Dos
    Caminos station (El Diario, 2025); the Virgen de los Dolores behind La Dolorita's name (weak source); Papillon
    writing his memoirs at the Gran Café (the café and one article). The «Casa del Muerto» nickname is real, but no
    story is recorded: the man in the hat is invented.
  - Used although not confirmed by the research, said as hearsay: the Nazarenos meeting on the road on Holy Wednesday
    («cuentan»); the date of the Niño Jesús de Petare («dicen que es de 1650»); the Dimas and Gestas devotion as unique
    («según sus cofrades»). El piso de los lunes has no map pin.
  - Maldiciones Comunes: popular beliefs, adapted: no sweeping during a wake; the first sale of the day; not counting
    money at night; playing the number you dream; the blessed palm behind the door, and burning it if it falls;
    standing in a door frame (or opening the door) in an earthquake; asking the Ávila's permission; the candle where
    someone died in the street, kept until the novenario. Every other line is invented.
  - Canon used: Madre Ilona Varga and her Country Club court; Misia Eloína and the La Florida wakes; Norberto, «hermano
    Maven»; don Severo (ver «Bellas Artes»); the Gilabert (La Premiere); Teodoro Volsce's death in 2009; the line on the
    two hungers of the east (Los Palos Grandes and Petare). Not used: the canon's places in Sabana Grande (the antique
    shop, the bookstall, the pawnshop, El Purgatorio, the café Artes Oscuras), the Galería Volsce, Alex Volkov's
    penthouse, El Artesano, Sofía's cybercafés and Gasquet's shooting at Los Ruices.
- **Los Cerros** (`book/chapters/06-cerros.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos de los Cerros» with its three rules («cada loma tiene dueño», «a nadie se
    le saca de su casa», «lo enterrado no se desentierra»), the sidebars «El cerro y los cerros», «El secuestro
    exprés» and «Los caciques», and the opener fiction;
  - the eleven entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries.
  - New canon: the three rules of the hills; the dog Amigo that killed Tamanaco still barking on the hotel's hill;
    the cacique Baruta's red feather headdress, buried with no one and held by someone unknown.
  - Invented characters:
    - the profesora Xiomara Silva (Hydes), whose modelling academy gives its girls a second face;
    - Néstor Guanipa, «el Llavero» (La Red), boss of the Las Mercedes parking attendants and their key board;
    - doña Leonor Brandt (Herederos), who owns the Tamanaco's hill;
    - Faustino Loyo (Sombras), at the Valle Arriba golf club;
    - the señora Zoraida Arvelo (Archivistas), who waits for the Circunvalación del Sol to open;
    - the licenciado Humberto Paz (Zeds), an insurance broker who works with Z.E.D. & Colleagues;
    - Florencio Aponte (Guardianes), the sacristan of Baruta's church, and «el Monaguillo» (Corazones Negros), who
      stole the Virgin's rosaries;
    - Dayana Ropero (Progenie de Vodník), who keeps the Laguna Negra and sells information;
    - the cabo Ferney Ospina (Ángeles del Campo de Batalla, son of Miguel), a Colombian who served at the border;
    - Franklin Paredes (Iscariotes), a gate guard in Prados del Este;
    - don Evaristo Sanoja (Munificentes), who wants La Trinidad's new tobacco;
    - Andreína Escobar and her Camada de Lyka at the Simón Bolívar, and the profesor Augusto Berti (Quimeras);
    - doña Felipa Sosa (Liga de la Encrucijada Oculta), who sells sweets and keeps El Hatillo's plague pact with a
      Forastero;
    - Montserrat Gilabert (La Premiere), a new member of the canon family, patron of the El Hatillo jazz festival;
    - Escoltas del Este, C.A. (Sin Rostro), a bodyguard firm that kidnaps its own clients, and the señora Beatriz
      Olavarría (Ascetas), who interviews the families who want to join the Lagunita club;
    - the doctor Gonzalo Báez (Gaki), who keeps the ghosts of the Cementerio del Este, and the señora Nelly Carvallo
      (Mavens), who makes mourners confess at wakes;
    - Venancio Camejo (Custodios), at the El Encantado ruins.
  - Invented situations (the Ganchos):
    - a casino behind a bingo's false wall; a girl of the profesora Silva's whose second face stays by day, and the Hermanas de la
      Cruz; someone buying the Llavero's routes for kidnappers;
    - Amigo barking in the Tamanaco's new wing; a club member digging at the fourteenth hole for the Marque aquí
      treasure; night meetings at the US embassy's lookout after the ambassador left;
    - the Circunvalación del Sol opening at the 21 December eclipse; a kidnapped client with a death certificate
      already signed; a car left in the CCCT car park since the 1993 bomb;
    - the stolen rosaries in another church tower; bones found under a jabillo at the new city hall; a passenger who
      pays with old coins;
    - water rising from the ground at Santa Cruz del Este; picks heard inside the hill and a lost boy (the mine is
      invented); a man who followed the cabo Ospina across the border;
    - a death behind a locked door the night Franklin opened the gate; new tobacco in the La Trinidad sheds; a car that
      enters the La Trinidad tunnel and doesn't come out;
    - the Lyka feeding students after the dining halls closed; a signal from nowhere in Berti's lab; the students'
      December march against the university law;
    - a cough in El Hatillo and the plague pact; films of the viewer's life in the old cinema; a saxophonist's lost
      sound;
    - Escoltas del Este's kidnapping of a girl who turns out to be Maldita; a father who lost his past to Olavarría;
      something a Romanian priest brought for Easter;
    - an old tomb opened from inside on the presidents' terrace after another former president dies; a widow's
      confession at a wake; the chapel's iron Christ turned towards the valley;
    - a voice on the El Volcán antennas; the 1897 turbine of El Encantado uncovered by the November rains; a caserío
      cut off by the Turgua road.
  - The supernatural side of every real place is invented, among them: the bolero and the applause in the plaza
    Alfredo Sadel, the mirror sculptures of the Trasnocho, the Calder mobile moving without wind at the Villa Planchart,
    the 1953 water in the Tamanaco pool, the lights of the Christmas sleigh on the CCCT, the footsteps in Plaza Las
    Américas' unbuilt corridor, the sweeping in Baruta's sacristy, the old buildings reflected in the Laguna Negra, the
    patients with pick wounds at the ambulatorio, the closing flowers of the Jardín Lumínico, the trapiche under the
    Rectorado fountain, the climbing figures of «La lucha del hombre por la cima», the saint's wet mantle in El
    Hatillo, the ceiba that repeats secrets, the 1974 golf balls, the Romanian church smelling of snow, the golden
    plates of the cemetery chapel, the painted hands in the Cuevas del Indio, the voices in the antennas and the
    bulbs without wires at El Encantado.
  - Legends from late or weak sources, used as 2010 folklore (Jose's rule): the Laguna Negra of La Bonita (a 2023
    article, seen as a snippet); the ánima of «Marque aquí» and the Las Mercedes hacienda treasure (Revista Fairway,
    2017); the dog Amigo that killed Tamanaco (an old legend; the chapter says historians doubt the details); the
    cacique Baruta as Guaicaipuro's son and his red feather headdress (the municipality's publications, as «según las
    publicaciones del municipio»). The mine inside the Las Minas hill and El Hatillo's plague pact are invented.
  - Recent real people named: Rafael Caldera (died 24 December 2009), for the motorway links built in his first
    government (1969–1974), the USB's name and his burial at the Cementerio del Este without official honours; and
    Carlos Andrés Pérez, who dies in Miami on 25 December 2010 (named after Jose's decision 15 of 2026-12-06).
  - Maldiciones Comunes: all invented. Some build on real things: the jabillo's spiny trunk and the fruit that
    bursts with a bang, the old taboo on toasting with an empty glass, the Santa Rosalía festival's paper balloons.
  - Canon used: Madre Ilona Varga and her Country Club court (only as a distant power, and her wish to catch the
    Monaguillo); the abuela Saturnina (only her name, her wish for peace on her mountain and her chained dirt road;
    none of her secrets); Z.E.D. & Colleagues (ver «La morgue de Bello Monte»); the Gilabert (La Premiere), with
    Montserrat as a new relative. Not used: the Las Mercedes clubs of the canon (Aurora, the Champagne Room), Evi's
    agency, the Tamanaco bar of the stories, tía Shiori's house, the Volsce mansion, Saturnina's finca as a place to
    visit, Ren's raves in the El Hatillo haciendas, and Colinas de Bello Monte.
- **El Ávila** (`book/chapters/07-avila.typ`), all of its Spanish text, for Jose's review:
  - the zone introduction, the sidebars «Waraira Repano» and «El volcán», «Los Malditos del Ávila» with its three
    rules («al Ávila se le pide permiso», «en la cumbre no se cobra», «en la montaña no se prende candela») and what
    the Malditos say sleeps under the Silla, and the opener fiction;
  - the eight entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries.
  - New canon: the three rules of the mountain; the summit truce between the Malditos of Caracas and of the Litoral,
    held in the empty Hotel Humboldt; something asleep under the Silla that fire wakes; the dead palmeros of Chacao
    who keep guard on the south face.
  - Invented characters:
    - the primo Celestino (Sin Rostro), who smuggles by mule along the Camino de los Españoles;
    - the engineer Abdón Rondón (Custodios), at the Los Venados superintendency since 1975, who thinks the mountain
      needs fire;
    - Rigoberto Yánez (Ocho Manos), in the teleférico's machine room at Maripérez;
    - Víctor Moreno (Guardianes), the Muerto night watchman of the Hotel Humboldt since 1979, keeper of the summit
      truce;
    - doña Candelaria Abreu (Quimeras), a flower grower of San José de Galipán who hides the city's Quimeras («sus
      sobrinos»);
    - the sargento Yelitza Salazar (Ángeles del Campo de Batalla, devoted to Uriel), who keeps watch on the Silla;
    - Darwin Mendible (Rapaces), grandson of El Este's Fermín Mendible, a mechanic on the firefighting
      helicopters;
    - a child Poltergeist of the 1930s children's home at Los Venados; a Munificente of the eastern casinos; the
      count Mesteatti's jilted bride.
    - Reused from other zones: don Ceferino Ortega (Vid Rota; Chacao), now also at Sabas Nieves and Galipán; doña
      Leonor Brandt (Herederos; El Tamanaco), who danced at the Humboldt's opening; the Hydes of the Hacienda Buena
      Vista; Z.E.D. & Colleagues; the Liga de la Encrucijada Oculta; the Archivistas. Canon: the antiquarian Salomón
      Toledano of San Bernardino, only as a would-be buyer.
  - Invented situations (the Ganchos):
    - a knocking box carried up the Camino on the night of the Lourdes pilgrimage; the Castillo Negro's walls turning
      white; a 4×4 club's crossing on Sunday;
    - a 1930s trunk and a rag doll found in the casona; Abdón's price for opening the closed Cotiza road to doña
      Candelaria; a lost child who answers from higher up each time;
    - two passengers missing after the Carnival Sunday record; an old cabin on the broken line to the sea, shut from
      inside; the March blackout with cabins stuck at nightfall;
    - doña Leonor's hidden thing in the suite; a frost-covered dead Hyde in the empty pool after a truce meeting; a TV
      crew's Halloween night in the hotel during a meeting;
    - venadores hunting a sobrino in Galipán; a stone vault uncovered by the March rain; the November rains cutting
      the Cotiza road before the December flowers;
    - black candles and burnt palm hearts at the 3 March fires; Ávila palm hearts that appear in the Chacao church on
      Palm Sunday, brought by the dead palmeros; the Sunday holdups at the same curve;
    - a yellow egg-shaped light over the Silla, like the 1967 one; a 1956 suitcase from Idlewild found below Pico
      Occidental; campers cut off by the Sebucán fire (invented, though the fire is real);
    - the Mendible's feathers along the ridge against the first rule; dice heard at the Mesteatti ruins; «Vemos otra
      cruz más arriba» on 1 December.
  - The supernatural side of every real place is invented, among them: someone who musters the troops at the fortín
    de La Cumbre, the Castillo Negro unseen until you're on it, the cold chapel and the Galipán flowers at the casona,
    a second cross above the Cruz del Ávila, the 1956 cabin that comes down alone, the skater in the fog at the Ávila
    station, the 1956 party in the Humboldt's vaults, the vela of the Virgen Milagrosa seen too far, the phantom ships
    seen from the Picacho, machetes above the cueva de los Palmeros, the walker between the fire lines on the
    cortafuegos, the breathing under the Pico Oriental and the warm rock of the hondonada, the drying coffee at the
    Mesteatti ruins and the Anfiteatro's spring that tastes of salt.
  - Legends from late or weak sources, used as 2010 folklore (Jose's rule): the dictator's mistress who killed herself
    in the Humboldt (guards' stories, no source names her); the count Mesteatti (el-avila.com, 2004, and a later fan
    site seen as a snippet); the old teleférico cabins of 1956 «nadie sabe bien adónde fueron a parar»; the rangers'
    name for Sabas Nieves, after a ranger who died at his post in 1974 (a recent fan site, «según cuentan»). The
    Ávila volcano rumours (1812–2001) are documented; the sentence «la profecía solo se equivocó en eso» is ours.
  - Real people named, all dead: Humboldt and Bonpland, Manuel Cabré, Marcos Pérez Jiménez, Tomás José Sanabria (the
    architect of the Humboldt and the teleférico), Rómulo Betancourt (the quip «más barato cerrado», told as
    attributed), Gottfried Knoche (only his hacienda), James Mudie Spence and Anton Goering, the corsair Amyas Preston,
    the governor Diego de Osorio, the president Julián Castro (the Galipanada of 1858) and Bolívar (his remains brought
    up the Camino in 1842); Pacheco, the flower seller of the La Pastora saying, as in El Centro.
  - Maldiciones Comunes: all invented. Some build on real things: the Silbón's rule that a near whistle sounds far,
    the Platos del Diablo rocks on the Naiguatá, the flowers left at the Galipán grotto.
- **La periferia** (`book/chapters/08-periferia.typ`), all of its Spanish text, for Jose's review:
  - the introduction (the ring of dormitory towns, the half-built trains, the water rationing; the Malditos who come
    down to Caracas with the morning commute) and the opener fiction, built on «Caracas es Caracas y lo demás es
    monte y culebra» (decision 14);
  - the four entries: bodies, «Los Malditos aquí», Ganchos and «Ejemplo:» sites.
  - Invented characters:
    - Visitación Graterol (Poltergeists), a tisis patient of 1947 who lives in the never-opened floors of the
      Hospital Victorino Santaella, and the night watchman she has kept for eleven years;
    - Orlando Carrasquel (Iscariotes), a camioneta owner who was at the Guarenas terminal on 27 February 1989;
    - the señora Zulay (Liberados), who left a bank job in 2001 to live by La Bonanza and reads Caracas's garbage;
    - a Lyka pack of colonists' descendants in the forest above the Colonia Tovar, led by die Alte (told as what the
      Malditos of Caracas say); a Vorare of Caracas; an unnamed Furia of 1989.
    - Reused: the Hermanas de la Cruz, the Herederos, the Archivistas, and Andreína Escobar's camada (Los Cerros).
  - Invented situations (the Ganchos): the hospital's empty floors to open before Christmas; an old wooden train car
    stopped in the Carrizalito tunnel; a fare rise for 1 March 2010 and the Caracazo's anniversary; a cemetery of the
    enslaved uncovered by the Guarenas metro works before San Pedro; a sealed Heredero box dumped at La Bonanza; a
    four-horned devil whose mask doesn't surrender at Yare; a girl lost in the fog on the Colonia's 8 April parade;
    the 1930s skull-measurer's notebook given to the Colonia's archive.
  - The supernatural side of every real place is invented: the cough among the eucalyptus of the Parque Knoop, the
    unmade beds of the hospital, the burnt-rubber smell at the Guarenas terminal, San Pedro's earthy feet, the voices
    under La Bonanza's fresh cells, the spare mask of the Yare devils, the singing from the forest at the Colonia's
    midnight mass, and the old man at the cemetery gate who asks whether the war is over (built on the documented
    question of 1953).
  - Handled with care, for Jose to check: the Furia of the Caracazo dead (invented, unnamed, as the Retén's Furias in
    El Oeste); the cemetery of the enslaved; the Lyka pack among the descendants of a real, living community; and two
    living traditions, the Parranda de San Pedro and the Diablos Danzantes, which stay on the protecting side (the
    trouble is an intruder, not the tradition). Guaicaipuro, one of the tres potencias of espiritismo, is named only
    as history and as a living devotion that the Malditos leave alone.
  - Real people named, all dead: Guaicaipuro, Juan Rodríguez Suárez, Oviedo y Baños, the bishop Mariano Martí,
    Humboldt, Gustav Knoop, Henri Pittier, Teresa de la Parra, Juan Vicente Gómez, Carlos Andrés Pérez (who opened the
    hospital in 1988), Rafael Caldera (the 1994 pardon), Rómulo Betancourt (born in Guatire), Rosete and Boves, José
    Antonio Páez, Agustín Codazzi and Manuel Felipe Tovar. The leaders of the February 1992 coup are not named.
- **The decision-16 entries** (San Bernardino; La Candelaria, Altagracia; Macarao; La Urbina, El Marqués y
  Macaracuay and the mosque; Naiguatá; Los extremos de la costa), all of their Spanish text, for Jose's review.
  - Invented characters:
    - doña Aura Lovera (Esfinge), at the Hotel Ávila since 1951, who keeps Escalante's suite;
    - don Manolo Castiñeira (Gaki), a Galician exile's son and tasca waiter in La Candelaria who eats its ghosts;
    - Ligia Bastidas (La Red), a gestora at the esquina de Bolero who is paid only in favours;
    - Fidelina Aular (Custodios), a retired Inparques ranger who keeps the Macarao watershed;
    - the licenciado William Perozo (Corazones Negros), a kidnapping negotiator in La Urbina;
    - Yusmary Landaeta (Mavens), a singer who died on the Los Caracas road in 2006 and sings at Playa Los Ángeles;
    - Nerio Malavé (Progenie de Vodník), cousin of the Brito, who keeps the shore at Chuspa, and his cousin at
      Chichiriviche;
    - unnamed: an Asceta who steals José Gregorio's petitions, a Maven and a Gaki in the Hotel Ávila and Miraflores
      hooks, a dead petitioner at Bolero, a Maldito who wants the 2010 drought to last.
  - Invented situations (the Ganchos): Escalante's words in a guest's mouth; a carey fan at the Quinta Anauco; the
    Anauco rising; the Sambil refuge over La Flaca's car parks; salt and the 1752 post under a building site; the
    stolen petitions; the families in Miraflores and Juancho's ghost; Misia Jacinta's ledger of debts; the old man
    who waited at Bolero since 1989; curucay wood arriving at the closed church; a commando lost in the park; red mud
    on a Metro car; a kidnapping that asks for the negotiator; the conde Mestiatis's poker debt; the unfinished
    floor of the Domingo Luciani; a buyer for the Sardina in the dry year; a voice in the ruined USB Litoral; the San
    Juan drums stolen; the underwater Christ turned to the sea; a drowning at the Pozo del Cura; a stranger landed
    at Chuspa while the road is cut.
  - The supernatural side of every real place is invented: the rehearsed speech in the Hotel Ávila, the smell of
    wax at the Quinta Anauco, the praying woman of the Parque Carabobo, the cofradía in the pews of Altagracia, the
    portraits of the Salón de la Patria, the bird whose cry gets you lost in the Macarao park, the water and the
    molasses smell in the trapiche of La Urbina, the lift of the Domingo Luciani, the footsteps inside the church of
    Naiguatá, the walkers of Los Caracas, the extra step at playa Caribe. The Pozo del Cura and the conde Mestiatis
    are legends recorded before (the second from a weak source); the Virgin of Curucay and the Virgin in the
    windows of the Hospital de Clínicas (2007) are documented.
  - Handled with care, for Jose to check: José Gregorio's devotion (the trouble is a Maldito stealing the
    petitions, not the faith); the mosque gets facts and a Malditos' custom of respect, no supernatural side; the
    2009 attack on the Tiferet Israel synagogue is told as fact; the Macaracuay kidnapping and the 1966 killing name
    no victims; the Diablos of Naiguatá and the San Juan drums stay on the protecting side; the leprosy patients of
    Los Caracas are a sympathetic ghost, not a frightening one.
  - Real people named, all dead: Medina Angarita, Rockefeller, Wallace K. Harrison, Diógenes Escalante, Maurice
    Rotival, the marqués del Toro, Bolívar and María Antonia Bolívar, Juan Francisco de León, José María España and
    Joaquina Sánchez, Baltasar de Soto, José Gregorio Hernández, Joaquín Crespo and Jacinta Parejo de Crespo, Juancho
    Gómez (by reference), Luis Malaussena, Pérez Jiménez, Francisco José Cardozo, Antonio Herrera Toro, Graziano
    Gasparini, the bishop Mariano Martí, Guzmán Blanco, Manuel Cabré, Juan Queipo del Llano, Manuel de Urbina, the
    conde Adolfo Mestiatis, Domingo Luciani, Carlos Raúl Villanueva, Francisco Fajardo, the cacique Naiguatar and
    Manuel Piar. Also named, to check: the engineer Armando Vegas (Los Caracas, 1938–54), whose death date I didn't
    confirm.
- **Place subtitles**: the short descriptions in every entry's `kind`, such as «Urbanización de quintas venida a
  menos» or «Pueblo colonial tragado por la ciudad».
- Field labels: «Carácter», with «Esperanza» and «Herida» (Claude proposed «Esperanza / Herida» as an option; Jose chose
  it, then shortened the bar to «Carácter»), «Ganchos», «Los Malditos aquí».
- **«Créditos de las imágenes»**: the page title, its introduction («Las fotografías de este libro vienen de
  Wikimedia Commons…») and the wording of each credit line («Pág. N: «título», de autor, licencia, vía Wikimedia
  Commons; modificada (filtro pictórico) y publicada bajo la misma licencia.») and of the kit art line («Las
  ilustraciones de _Curseborne_ son de Onyx Path Publishing… y se usan bajo la licencia de ese programa.»).
- **Website strings**: the tagline «Caracas y el Litoral en 2010: un escenario para Curseborne.», the home
  introduction («Ocho zonas, de la plaza Bolívar a los pueblos de la costa…»), «Ver todos los lugares en el mapa»,
  «Las zonas», «Lugares», «N lugares», «Inicio», «Ejemplos:», «Mapa de toda la ciudad», the note «El mapa es de
  hoy: algunas calles y nombres cambiaron después de 2010.», the footer («Caracas 2010 es una obra de aficionado, no
  oficial, para Curseborne, de Onyx Path Publishing.»), the map controls («Oscuro», «Claro», «Relieve», «Filtros»,
  «Zonas», «Tipos de lugar», «Ejemplos», «Sitios de «Ejemplo:» (de cerca)», «Ejemplo en») and the pin types
  («Pueblo o barrio», «Iglesia o santuario», «Edificio», «Peligro», «Archivo o institución», «Lo oculto»,
  «Anomalía», «Puerto», «Aeropuerto», «Otro lugar»), the short photo credit («Foto: título, de autor, licencia,
  vía Wikimedia Commons; modificada…») and the credits page's map and font paragraphs.
- **La Caracas de los Malditos** (`book/chapters/09-malditos.typ`), all of its Spanish text, for Jose's review:
  - the opener's «Capítulo tres» and fiction («Pregúntale a un Maldito quién manda en Caracas…», made of the zones'
    rules);
  - the text and the sidebars «Las reglas de cada zona», «Al recién llegado» (doña Clementina's advice) and «2010,
    mes a mes». «¿Cuántos son?» is the draft in `notes/research/accursed-density.md`, as Jose decided.
  - New canon, invented here: three rules for the whole city («todo tiene dueño», «no se calienta la zona», «lo que
    se debe se paga»); «palanca» as the Malditos' word for their web of favours; Amparo Núñez's quinta as an asylum,
    and Misia Eloína's wakes as a place where nobody fights (a custom, not a truce); one convent of five Hermanas de
    la Cruz for the whole valley, as far as Los Teques; the venadores meeting on El Muro (canon's anonymous forum);
    the pressure in the ears that newcomers feel; the elders who can't agree whose wake they last met at; Saturnina
    speaking of «los monstruos que gobiernan el valle» (LOBO's words) and the rumour that predatory Malditos don't
    come back from her finca (in canon she hunts them; here it is only hearsay, so as not to spoil the adventure).
  - It ties three hooks of the zones together as the three broken truces of 2010 (the plaza Bolívar in February, the
    Hotel Humboldt, the Ciudad Universitaria on 22 October) and leaves who is behind them, if anyone, to the Guía
    Narrativo.
- **Caracas, 2010** (`book/chapters/10-caracas-2010.typ`), all of its Spanish text, for Jose's review:
  - the opener's «Capítulo dos» and fiction, a morning traffic report on the radio that ends «si ve a alguien
    caminando por el túnel de Boquerón, no le dé la cola» (El Litoral's liminality);
  - the text, the sidebars «Lo que hay en 2010» (phones, internet, money, papers) and «Hablar caraqueño» (22 words),
    and the section «Santos y fiestas», which the plan's outline didn't have;
  - small inventions: «en Caracas, un Maldito no es un monstruo, sino alguien muy pavoso»; the Malditos' view of the
    city's history, from the canon of chapter three (don Severo remembers Gómez, the Archivistas, the Furias of the
    Caracazo).
- **Two Families**, new canon: doña Chela is a Sombra (the Core's Sombras seek «la caída de quienes lo merecen» and
  don't kill, which fits her favours, her price and the black-candle hook where she swears the deaths aren't hers;
  Sam left her for the Mavens, and the Zeds are the morgue's); the abuela Saturnina is of the Camada de Lyka, the
  Core's werewolves, as her stat block in «El lobo al que alimentas» is a werewolf's.
- **Appendix and chapter labels**: «Apéndice: Créditos de las imágenes», the running foot «Apéndice», and the website's
  «Capítulos».
- **Introducción** (`book/chapters/11-introduccion.typ`), all of its Spanish text, for Jose's review:
  - the opener's «Capítulo uno» and fiction, a message from someone in Caracas to their daughter abroad on a night
    when the Ávila burns («Le prendí una vela a José Gregorio y otra por si acaso»);
  - the text and the sidebar «Cuatro maneras de empezar»;
  - «El tono» puts the style guide's rules (`notes/style-guide.md` §2) in the reader's words; the «Fuentes de
    inspiración» are the style guide's draft (§4), with a new opening paragraph;
  - small inventions: «Caracas recibe a cualquiera; lo difícil es quedarse»; «Si alguno se parece a alguien, es porque
    Caracas está llena de gente así».
- **Personas y amenazas** (`book/chapters/12-personas.typ`), all of its Spanish text, for Jose's review:
  - the opener's «Capítulo cuatro» and fiction, «En Caracas todo se resuelve con un contacto… y nunca pregunte dos
    veces por el mismo muerto»;
  - the Caracas notes on the Core's blocks, the sidebar «La gente que ayuda» (with the contact points and tags of
    its ten examples, and the new tags _Salud_ and _Transporte_) and the elders' descriptions (from the
    Recorrido; one new line for doña Clementina: «Nadie la ha visto nunca levantar la mano. Nadie quiere ser el
    primero.»);
  - **new rules, to check:** the three new blocks and the eight elders' blocks. Their actions, Mejoras, choice of Core
    qualities and dread powers and every «Especial» line are Claude's, among them don Severo's forgetting, Madre
    Camila's blood bath, doña Clementina's truce, doña Chela not killing (from the Sombras), doña Nieves's flood and
    don Ceferino's poison (from the Vid Rota's inheritance); the Introducción's contents line for the chapter.
- **Historias** (`book/chapters/13-historias.typ`), all of its Spanish text, for Jose's review:
  - the opener's «Capítulo cinco» and fiction, Misia Eloína's voice at the door of a wake: «En este velorio nadie
    entra con las manos vacías… pasan de mano en mano, como el café en los velorios»;
  - the three tables, the example sidebar, the five stories, «Las treguas rotas», and the calendar: its one-line
    summaries, its labels («Desde enero», «En el mes», «Con las lluvias», «Una madrugada»…) and the sentence
    on the italics («Al final de cada línea, en cursiva, el lugar o la historia donde se cuenta el gancho.»);
  - invented characters: Yeraldine, a nine-year-old girl of the barrio El Cementerio whose name is on a candle; the
    old gravedigger, a Guardián dead for thirty years, in one of the answers; don Eleazar Tovar, «el Coronel», the
    Sombra whose wake it is (the Recorrido leaves him nameless); the drowned sailor in one answer of «El
    contenedor»;
  - small inventions that tie hooks together: the black candles of the cemetery and of the Ávila fires made from
    the same wax; the frozen Hyde of the Humboldt as the seller of Knoche's notebook; don Severo wanting the notebook
    to drink what its reader knows; the campers on the Silla seeing barefoot people come down; the other containers
    (an empresa de maletín's dollars, something Madre Ilona's court awaits from Hungary); the three Families of the
    wake's versions (Iscariotes, Gaki, Guardianes);
  - the Introducción's new contents line and its two small changes.
- **Leyendas y espantos** (in `book/chapters/12-personas.typ`), all of its Spanish text, for Jose's review:
  - the part's introduction, the three group paragraphs, the three sidebars and the seven entries, retold from the
    research notes (`notes/research/folklore.md`, `dark-histories.md`); the chapter introduction's new sentence and
    the Introducción's longer contents line for chapter four;
  - the Malditos' versions of each espanto (which Families tell what), and every hook, with its invented people: the
    family of the house where the Carretón stopped, the guard of the Panteón, the plaza Bolívar shoeshine man, the
    Dos Pilitas woman and her bucket of Ávila water, the three dead cats of the Esfinges, the Altamira taxi driver, the three men of the western barrio, the Petare
    woman who counted the bones, the La Pastora schoolboy with the phone, the tanker driver, the Catia La Mar woman
    with the notebook of names, the last train's operator and the Gato Negro technician;
  - **new rules, to check:** the six blocks (Carretón, Enano, Mula, Sayona, Silbón, Mancha Negra), their Mejoras,
    choice of Core qualities and dread powers and every «Especial» line, among them the Mula's and the Mancha's
    Vulnerabilidades (church bells; the names of its dead); the changes to the Core blocks for the Llorona, the Bola
    de fuego and the Hachador;
  - **placements that are ours, not the legend's:** the Sayona on the Cota Mil (the sources have only a generic ghost
    hitchhiker there), the Silbón in Petare and the west, La Pastora calling it «el Silbador», the Llorona under the
    Guaire's bridges, the Bola de fuego on the Tuy road, the Hachador on the Ávila during the 2010 closure;
  - **sources' strength:** the Mula Maniá rests on one UCV thesis (2013); the Carretón's Caracas route is not
    confirmed; the Metro ghosts rest on one newspaper piece (El Diario, 2025) that says night-shift workers told
    them; the Mancha Negra's figures (from 1986, about 1,800 deaths in five years, back in 1996 and 2001) are from the
    press of the time as the research note quotes it.
- **Chapter order** (2026-12-06), for Jose's review: chapter two's introduction («Este capítulo presenta la ciudad
  dos veces…») and «Esta parte cuenta…» for the old chapter's «Este capítulo cuenta…»; the Recorrido's two
  introduction paragraphs and its list of the eight zones; the Introducción's contents lines for chapters two, three
  and four.
- **Territorios de los Malditos** (`book/chapters/15-territorios.typ`), all of its Spanish text, for Jose's review:
  - the opener's fiction («Aquí nadie manda, mijo…»), the chapter introduction, «Los territorios», the two sidebars,
    every rosca, territory, hook and «Lugares de poder»;
  - **invented, to check:** the roscas themselves and their names (El Sello, Los de Abajo, La Aduana, El Monte, La
    Corte, Los hijos de la Madame, El Oído, Los de la Central) and who belongs to which; the Madame's six children
    and the Nefilim who tells them where the powerful are buried; the Herederos' despacho as a second floor facing
    the plaza; the territories' names and descriptions (the burned floors as don Severo's, the morgue as the Zeds',
    the Brito pier, the airport taxi rank, the corridor in the forgotten containers' yard, the valve room of Las Mayas,
    the clearing of the palmeros on the Ávila, the Country Club quinta, the Cementerio del Este's terraces, local 301,
    the laboratory at Buena Vista); every hook, with its people (the gestor at the SAIME, the Catia boy's death
    certificate, the punter of La Rinconada and his brother-in-law at the SENIAT, the escaped mosquitoes of the
    Instituto de Medicina Tropical, the Helicoide technician, the ghost with the briefcase);
  - **new rules, to check:** the fourteen territory blocks and the Bazas' effects as written;
  - **links between hooks that are ours:** the dead Hyde of the Humboldt as one of Los de la Central; the gold in the
    dead Hambriento's hands and the Red's «compro oro»; La Aduana wanting the Camino de los Españoles for when the
    viaduct closes; La Corte as the Tacoa client who wants the engineer for itself.
- **Contents** (2026-12-06): the title «Índice» (the Core's word) and «ÍNDICE» in its running foot; the lines
  themselves are the book's own headings.
- **Alphabetical index** (2026-12-06): the title «Apéndice: Índice alfabético» and «Véase»; the entries' forms (people
  by surname with their title after it, «Pastora, La», «(zona)», «(territorio)», the bracketed places); the topic
  entries' wording, which is ours where no heading has it: «Apagones y racionamiento de agua», «Dólar paralelo y
  CADIVI», «Inseguridad», «Emigración», «Transporte», «Habla caraqueña», «Cazadores de Malditos», «Malditos de
  Caracas», «Esquinas de Caracas», «Centros comerciales», «Deslave de 1999», «Calendario de historias», «Esperanza y
  Herida», «Gente de la ciudad», «Valle de Caracas», «Historia de Caracas» and the like.
- **Appendix «Mapas»** (2026-12-06), for Jose's review: the introduction («Estos mapas sirven para ubicar…»), the Metro
  page's two paragraphs («La línea 1 cruza el valle…», «En 2010 la red crece…»), the keys' notes («Los lugares 1 a 13,
  de El Centro, están en el mapa…», «En el mapa de la región solo van los lugares…»), the titles «Caracas y sus
  alrededores», «El valle de Caracas», «El Centro de Caracas», «El Metro en 2010» and «Las zonas», the map credit line
  and the image credits' paragraph on the maps' sources. The names on the maps are the places' own (towns, parks, «Mar
  Caribe»; the station names are the Metro's, «Alí Primera (El Tambor)» ours).
- **Alphabetical index** title, now without «Apéndice:» (2026-12-06).
- **Credits page** (2026-12-06), for Jose's review: «Créditos» and its lines («Autor», «Portada: fotografía de …,
  modificada», «Fotografías: de Wikimedia Commons y de otros archivos abiertos; sus autores y licencias están en
  «Créditos de las imágenes»», «Mapas: con datos de © colaboradores de OpenStreetMap (ODbL) y el relieve SRTM
  (USGS)», «Plantilla, fondos y logotipos: del kit de contenido comunitario de Storypath Nexus, de Onyx Path
  Publishing») and «Requiere el uso del Libro de Reglas de Curseborne», our wording of the kit's «Requires the use of
  the Curseborne Core Rulebook». The legal text is the kit's English, not translated. The cover's title is the
  book's, «Caracas 2010».
- **Rules pass on the stat blocks** (2026-12-07), for Jose's review: the armour tags of the seven elders (don Severo
  Ocultable, Ajustada; doña Clementina Ocultable, Resistencia Mágica; Misia Eloína and doña Chela Ajustada,
  Resistencia Mágica; doña Leonor Ocultable, Material Exquisito; doña Nieves Impenetrable, Resistencia Elemental
  (Agua); don Ceferino Ajustada, Material Exquisito); la Mula Maniá as a Terror (+2 Patear, +2 Perseguir; Armadura 1,
  Impenetrable, Resistencia Elemental (Fuego)); Atento for the Secuestradores and the Profanadores.
- **Review, batch 1** (2026-12-07), for Jose's review: «*Apéndices.* Los mapas (la región, el valle, El Centro y el
  Metro de 2010) y los créditos de las imágenes. Al final, el índice alfabético.»; «y, en el calendario, Carlos Andrés
  Pérez, que muere en diciembre de 2010»; «le quitó la piel y se la puso» (Caperucitas Rojas); «La de la plaza ha
  aguantado guerras, dictaduras y terremotos, y las otras dos, medio siglo»; «Y las tres treguas de la ciudad están
  rotas.»; «*Agosto.* El 13, un periódico publica la foto de la morgue de Bello Monte; días después, un tribunal
  prohíbe las imágenes violentas.»; «(dos en La periferia)».
- **Review, batch 2** (2026-12-07), for Jose's review: every rewritten sentence in `02-centro.typ` and `03-oeste.typ`
  (`git show` of the batch's commit lists them), among them the new Bellas Artes curse («No silbes de noche en la plaza
  de los Museos: los vigilantes dicen que alguien contesta desde adentro»), the señora Ramona as «yerbatera y
  despojadora», the varied «Ejemplo» closings and hooks, and the facts above.
- **Review, batch 3** (2026-12-07), for Jose's review: every rewritten sentence in `04-sur.typ` and `05-este.typ`
  (`git show` of the batch's commit lists them), among them the varied «Ejemplo» closings (the Calder cloud that turns
  by itself, the bench that dawns empty, the car that starts its engine in the Sambil, the waterfall falling upwards,
  the stool nobody serves at the Country Club, the molasses smell at La Urbina), the reworked hooks, the Vorare's
  souls, the new threat lists, «El piso de los lunes», the La Dolorita hook and Los Palos Grandes' new boon («Los
  conserjes saben qué apartamentos están vacíos…»).
- **Review, batch 4** (2026-12-07), for Jose's review: every rewritten sentence in `06-cerros.typ` and `07-avila.typ`
  and the three changed phrases of `13-historias.typ` (`git show` of the batch's commit lists them), among them the
  varied «Ejemplo» closings, the reworked hooks (the empty car in the La Trinidad tunnel, two Sin Rostro firms fighting
  over a ransom, the second cross above the Cruz del Ávila, Doctor Báez and the cacique's spirit, the Gaki and the José
  Martí's ghosts), the new Mejoras, the Iscariote, the Munificente, sargento Salazar as Gabriel's devota, Celestino's
  sacrifice, and «Los vecinos dicen que la santa sale a cuidar el pueblo; doña Felipa sabe quién se pone su manto».
- **Review, batch 5** (2026-12-07), for Jose's review: every rewritten sentence in `01-coast.typ` and
  `08-periferia.typ` (`git show` of the batch's commit lists them), and:
  - La Colonia Tovar's new «Los Malditos aquí», hooks and «Ejemplo» closings (the bell that rings once, the path
    behind the cemetery), the closing «Los Malditos de Caracas suben poco, y casi siempre huyendo.» and El Junquito's
    «Los Malditos del valle suben poco: dicen que la neblina de allá arriba no es como la de El Junquito.»;
  - «El Ajuste»: its three paragraphs, «La cabaña de la neblina» with its ficha (Escondite •, Laberinto •, Ojos y
    oídos •) and the hook «El nombre equivocado»; invented: El Muro's anonymous posts as the rosca's hand;
  - Saturnina's new lines in «El Volcán y los caseríos», «Los mayores», El Monte's «Quiénes son» and El Ajuste;
  - «Las horas de luz», reworded to match Planta Tacoa.
- **Review, batch 6** (2026-12-07), for Jose's review: every rewritten sentence in `15-territorios.typ` (`git show` of
  the batch's commit lists them), among them the new opening of «Los territorios» («Quien lo tiene cobra, se esconde y
  hace sus ritos allí, y los demás mayores lo saludan…», the port authority and the container corridor, «lo que queda
  es un sitio cualquiera»), the Baza name «Mano dura», the new endings of «Las huellas de la orilla» («Anoche, por
  primera vez, una de las huellas salió del agua.») and «El cofre de 1863» (the foreman who wants to sell it).
- **Review, batch 7** (2026-12-07), for Jose's review: the rewritten phrases in `12-personas.typ` («que juzgan y se
  comen a los que condenan», «cuya pulsión es el terror», «no tocan a estas», «lo que los Malditos de medio Caribe no
  pueden mandar por correo», «la hora en que salen los espantos, las ánimas en pena y los espíritus burlones», «Los
  Malditos discuten lo que es»).
- **Review, batch 8** (2026-12-07), for Jose's review: in `13-historias.typ`, «el espíritu de la Independencia», «Para
  las Sombras, que viven de la culpa, irse sin pagarla es un crimen», «los Hydes discuten si venderla», and the
  rewritten calendar lines («La foto de la morgue en el periódico», «La fotógrafa en la cámara fría», «San Pedro: la
  parranda que se detiene frente a la zanja», «Se anuncia que veinticinco familias vivirán en Miraflores», «La ley
  habilitante: el baúl de Fuerte Tiuna»).
- **«2010, mes a mes» moved** (2026-12-07), for Jose's review: in «El año 2010», «Las fechas del año están al final
  de este capítulo» now reads «al final de esta parte», since the sidebar now ends the part «Caracas, 2010».
- **«Brujos»** (2026-12-07, Jose: «totalmente contradictorio»), for Jose's review: in `12-personas.typ`, «En Caracas
  casi nadie las llama así: se les dice brujos, y se esconden…» now reads «En Caracas son los brujos, que se
  esconden…»: «bruja» and «brujo» are the same word, so saying nobody calls them «brujas» made no sense; the
  sentence only meant that the Core's Brujas are what Caracas calls brujos. The page map is unchanged.
- **«Los Venadores»** (2026-12-08), for Jose's review: the whole section at the end of `12-personas.typ` (its two
  opening paragraphs and the rumours, «El deber» and its rules paragraph, the three people and their fichas), as Jose
  has since edited it, and the two sentences that end chapter two's venadores paragraph («Los más viejos hablan
  también de los Venadores…»). Terms to check: «el deber» and «amarrado» for the bond, «Círculo» for a Venador crew
  (the Core's word for «crew»; Jose), «ramas» for the five («Tiene cinco ramas, que se llevan mal entre sí»).
  Invented: the three people and everything about them (Belkis's Círculo lost in Carmen de Uria in 1999;
  Escolástica's past in Carora and Barquisimeto, rewritten by Jose, and why she came back;
  Darío's return in 2008, his three companions and their names, his bodyguard firm), the closed office of 1999
  and Bogotá as the nearest, and the five rumours, told as hearsay (Jose: the first ones read like anecdotes). Real:
  the Bello Monte morgue, the political police, the street dollar far above the official rate.
- **Zone openers, style pass E1** (2026-12-08, approved by Jose), the new Spanish lines of four fictions:
  - El Litoral (`01-coast.typ`): the two weeks of rain, Carmen de Uria's roofs under the mud, «la tragedia», the
    river heard at night; the drowned child's shoe and the thing that asks for its house are gone (the victims are
    never the monster). The roofs under the mud are plausible invention (Jose: fiction may invent what is plausible);
  - El Oeste (`03-oeste.typ`): the last four lines, now the women of the bloques who go out to look for whoever
    doesn't come back (in place of «o alguien viene a buscarte»);
  - El Este (`05-este.typ`): the whole fiction, now the night watchman in his garita;
  - La Periferia (`08-periferia.typ`): the ending, now the Maldito who gets off the 4:30 camioneta where there are no
    houses.
- **El Centro, style pass E2** (2026-12-08, approved by Jose), new Spanish lines in `02-centro.typ`:
  - «Las esquinas»: the Ánimas corner told as the old people tell it (a painting of the souls in purgatory; plausible
    invention), in place of «Nadie recuerda qué pasó en Ánimas…»;
  - Ejemplos: the Metrocable cabin arriving swinging, as if someone had just jumped out (E5); Joaquina Sánchez on the bench facing west and
    the buhoneros' untouched coffee (Parque Carabobo); the security cameras in the bank's basements (Carmelitas);
    the Helicoide's dome without witnesses; Miraflores ends on the Guardia de Honor;
  - «Los Malditos del Centro»: the night of the exhumation, the paintings falling one by one in the old houses;
  - Pacheco's hook: three children who will eat nothing but sweets, and grow thin;
  - cuts: «Nadie se ha preguntado por qué» (Parque Central), the moral of the Torre de David's hope, the last
    sentence of Bellas Artes; La Francia's repeated «Nadie pregunta de dónde viene».
- **El Oeste and El Sur, style pass E3** (2026-12-08, approved by Jose), new Spanish lines:
  - `03-oeste.typ`: the mother asking for her son in San Juan (El Calvario's hook); Telmo Romero's book with its
    recipe pages sewn shut in black thread; the nurse who stays after her shift with the wounded who arrive alone
    (Pérez Carreño's hope); the children calling each other with short growls (Caricuao's hook); the hacienda ruins
    smelling of roasted coffee and Ruperta keeping away (Caricuao zoo); cuts of the moral endings of the Manicomio's
    and Caricuao's hopes, of the Pérez Carreño's wound, and of «de noche nadie se acerca» (parque del Oeste);
  - `04-sur.typ`: La Peste's dead, none of whom knows yet that he died (E5) (in place of the joke about 1918 and
    1989); the El Valle curse about the crying child (the children of the block are asleep at that hour); the
    Poliedro's twenty thousand hangovers, worse than usual; cuts of the watchman's sighting (Comunicación Social) and of El Valle's
    moral ending.
- **El Este and Los Cerros, style pass E4** (2026-12-08, approved by Jose), new Spanish lines:
  - `05-este.typ`: the runner of the Cota Mil whom no one gets any closer to (no more blistered feet); the
    Domingo Luciani's admissions book with a patient on the unfinished floor, in the hand of a retired nurse (E5; in
    place of an eighth elevator);
    the Muchacho de la Nieve changing sides according to who leaves him coffee; cut of the memory loss under the
    obelisk;
  - `06-cerros.typ`: the cacique's plume kept by someone in the cerros; the wall of the Villa Planchart where a Reverón
    hung, whiter every year (E5) (in place of Calder's mobile moving without wind); the mural's flowers closing as the cars pass and
    opening again, like crossing oneself at a funeral (Jardín Lumínico); the woman's voice counting down from El
    Volcán, which reached one last night (in place of the unknown language), whom la abuela Saturnina wants silenced tonight; cuts of the sweeping in Baruta's
    sacristy and of the Cementerio del Este's moral ending;
  - `02-centro.typ`: the smell of fresh popcorn from the Teatro Alameda (in place of the full house, too close to the
    Teatro Catia's hook).
- **Style pass E5** (2026-12-08, approved by Jose): the E2–E4 lines above that repeated other places were rewritten
  (marked E5), and:
  - `12-personas.typ`: Belkis Ochoa's dead colleague in Carmen de Uria, dry, asking whether she has finished the piece
    (in place of the greeting that repeated Carmen de Uria); «Qué la despierta es otra discusión» (La Mancha Negra);
  - `08-periferia.typ`: the scrub growing back knee-high overnight on the Colonia Tovar plot (in place of the voices
    calling the workers by name); cut of the Santaella's elevators;
  - `07-avila.typ` and `01-coast.typ`: cuts of «nadie sabe bien quién se encargó de ellos» (the summit truce) and of the
    Teleférico's night operators; «De los cuerpos de verdad no hay rastro» (Knoche's mausoleum).
- **Style passes E6 and E7** (2026-12-08, approved by Jose), new Spanish lines:
  - `11-introduccion.typ`, «Lo real y lo inventado» (now «Lo real y lo imaginado»): the book follows the real Caracas closely but is fiction and takes
    liberties; some details (a plaque, a painting, a neighbourhood custom) are invented, though they could be true
    (Jose: «basado en lo real pero con libertad artística»);
  - `10-caracas-2010.typ`: «Casi todas son de buen corazón» (the five Hermanas de la Cruz); la abuela Saturnina «Le
    temen hasta los otros mayores»;
  - `13-historias.typ`: «Un ejemplo» says it was the mother who promised something to a dead man for the daughter's
    visa; the Domingo de Ramos cogollos, which the casco says the dead palmeros brought down;
  - `15-territorios.typ`: a repeated «(ver «Carmen de Uria»)» removed.
- Website «Metro» page: the picture's alt text («Plano esquemático del Metro de Caracas en 2010: …») and the menu's
  «Metro».
