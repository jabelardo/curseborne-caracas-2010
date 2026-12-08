# Caracas 2010: project plan (draft for Jose, 2026-12-06)

Status: proposal. Nothing here is decided until Jose approves it; open decisions are listed at the end.

## 1. What we are making

One Spanish setting, three outputs built from the same source:

| Output | Form | Notes |
|---|---|---|
| Book | PDF laid out in Typst, as close as we can get to the Storypath Nexus community template (`notes/community-kit.md`) | to be published as Storypath Nexus community content |
| Website | static site (like curseborne-qrc: Python generator → `docs/`), with a Leaflet map of the pins | what it may carry depends on the Community Content Agreement (Jose has it, will share later) |
| Foundry module | Foundry 14 module: one journal per place, NPC actors, and an osm-world-map pins file whose pins open those journals | same agreement question; build reuses what `curseborne-fvtt-adventures` already does |

## 2. Sources and how each is used

| Source | Where | Used for |
|---|---|---|
| *Damnation City* ch. 6, Newcastle (printed 348–389) | `sources/notes/damnation-city-ch6.md` | the district list, the design method (map first, "why is this here?", the imaginary walk), each district's function, mood and hooks. Themes and structure only: no Vampire lore, terms, names or text. |
| Core ES «Preparar el Escenario» (printed 331–358) | `sources/notes/core-setting-index.md`, `curseborne-es/books/core/capitulos/cap7.typ` | the entry fields Amenazas Comunes, Maldiciones Comunes, Complicaciones, Mejoras, «Ejemplo:» sites; the 20 place types; adversaries from cap. 8 |
| Existing canon (Personajes book, two Caracas adventures) | `notes/existing-canon.md` | places, Families, elders and events the setting must agree with; places stories use (keep their facts true); plot shapes not to repeat |
| Caracas 2010 facts | `notes/caracas-2010-candidates.md` | real places and dates (every *(verify)* checked before use) |

## 3. Repository layout (as built, 2026-12-06)

See `README.md`. The `.typ` files in `book/` are the single source (decision 1): `book/template.typ` (kit look),
`book/book.typ`, `book/chapters/*.typ`; each place is a `#site(...)` call whose arguments hold its data. `tools/build.py`
builds the PDF and extracts the data (`build/places.json`, `build/osm-world-map-pins.json`); the site and the Foundry
module will be generated from the same files through Typst's HTML export.

## 4. The entry format (one per place)

Built from the three sources (field names in Spanish in the book):

1. **Name**, zone, municipality/parish, what the place is (a few words of our own), pin coordinates.
2. **Descripción**: what you see, hear and smell walking in (Damnation City's Description and its "walk the city").
3. **Historia**: the real history in a few lines, then what the curse made of it.
4. **Carácter**: Damnation City's Virtue-and-Vice pair, rebuilt as a hopepunk pair: what still holds the place
   together and what is rotting it: **«Carácter»**, with Esperanza and Herida (decision 7).
5. **Los Malditos aquí**: which Families, crews, elders and (hidden) conspiracies have interests here; who holds it.
6. **Amenazas Comunes**, **Maldiciones Comunes** (local superstitions; Venezuelan ones where they exist),
   **Complicaciones**, **Mejoras**: exactly the Core's fields.
7. **Ganchos**: three: two Accursed factions with clashing goals, and one everyday pressure with a
   deadline.
8. **Ejemplo:** one or two specific sites inside the place, as the Core does.

## 5. Book outline

The chapters as Jose ordered them (2026-12-06); `book/book.typ` sets the order, the file numbers are historical.

1. **Introducción** (`11-introduccion.typ`): what the book is, how to use it as a toolbox, the tone (nuevo gótico
   latinoamericano with hope), the timeline rules, what is real and what is invented, «Con cuidado» and the «Fuentes
   de inspiración». Drafted 2026-12-06, for Jose's review. «Cómo leer un lugar» moved to chapter three (Jose).
2. **Bienvenidos a Caracas** (`10-caracas-2010.typ`, Jose's title), in two parts:
   - **Caracas, 2010**: the valley and the coast, a short history, the year 2010 (blackouts and water rationing,
     CADIVI and the parallel dollar, the Bicentenario, insecurity and emigration), getting around (Metro, por puesto,
     camionetas, motorizados), how caraqueños talk, «Santos y fiestas»;
   - **La Caracas de los Malditos**: how many they are, the city's rules, neutral ground, the Families, the elders,
     the hunters and the city's curse (it was chapter three, `09-malditos.typ`, until 2026-12-06).
   Drafted 2026-12-06, for Jose's review.
3. **El Recorrido** (`00-recorrido.typ`, then one file per zone): a one-page introduction with «Cómo leer un lugar»,
   then the zones: El Centro, El Oeste, El Sur, El Este, Los Cerros, El Ávila, El Litoral and La periferia.
4. **Territorios de los Malditos** (`15-territorios.typ`; it replaces the planned «Conspiraciones»): the elders and
   Families gathered in «roscas», with their territories (§7). Drafted 2026-12-06, for Jose's review. The title is
   final: Jose kept «Territorios de los Malditos» over «Territorios Malditos» (2026-12-06).
5. **Personas y amenazas** (`12-personas.typ`): NPCs and adversaries on Core templates: the Core's mundane blocks
   as they look in Caracas, three new ones, a minimal block for helpful mortals (with contact points and tags for
   when they are a character's contact), eight elders as Terrors, and a third part, **Leyendas y espantos** (Jose:
   not a chapter of its own): seven espantos from Venezuelan folklore and legend (three of old Caracas, two from the
   llano, two of today) with three sidebars, six new blocks and the Core's Espectros for the Metro ghosts. Drafted
   2026-12-06, for Jose's review. It ends with **Los Venadores** (2026-12-08, §9 item 18): three Venadores with a
   capital V as antagonists, and rumours of their five branches.
6. **Historias** (`13-historias.typ`): three d10 tables read together (what happens, what complicates it, where),
   five longer stories built from the Recorrido's hooks, three readings of the broken truces and a calendar of the
   dated hooks. Drafted 2026-12-06, for Jose's review.
Appendices: maps (valley, coast, Metro), index, and the image credits last («Apéndice: Créditos de las imágenes»;
Jose, 2026-12-06).

## 6. Newcastle → Caracas (draft)

One row per Newcastle district (numbers as on its map). "Canon" flags places a story already uses: the entry keeps
the story's facts true but is a full entry, plots included (Jose, 2026-12-06: landmarks are never skipped).
Alternatives in brackets.

| # | Newcastle (function) | Caracas candidate | Notes |
|---|---|---|---|
| 1 | Grand Junction (old bus terminal, decayed gateway) | Terminal del Nuevo Circo, San Agustín [La Bandera] | verify which terminal ran in 2010 |
| 2 | Center Street Station (main commuter hub, neutral by visibility) | Plaza Venezuela: Metro interchange, fountain, Torre Polar, La Previsora clock | avoid the metro stairs (Kai's liminality) |
| 3 | Newcastle Harbor (industrial port, silence) | Puerto de La Guaira | open ground; contraband, containers |
| 4 | Pat Gleason Airport (corrupt, isolates the city) | Aeropuerto de Maiquetía | the 2006 viaduct collapse cut Caracas off from it |
| 5 | Red Beach (power plant on a working-class beach, blackouts) | Planta Tacoa, Arrecife (Vargas) | 2009–2010 blackouts |
| 6 | Graves Island (failing waste plant, contamination, embezzlement) | Relleno sanitario La Bonanza [the Guaire's lower course] | outside the valley |
| 7 | The Yards (too-perfect middle class beside leaking plants) | Los Ruices and Los Cortijos de Lourdes | |
| 8 | Nor Lock (heavy industry, dives, poisoned water) | La Yaguara and the west industrial strip | Ren's warehouse is canon: keep its facts |
| 9 | Lockham (workers' slum, small churches, boogeyman) | Antímano, Carapita, Ruiz Pineda | the boogeyman from a Venezuelan legend |
| 10 | Morgan County Reservoir (absorbed old town, stagnant, disease) | El Valle and the road to La Mariposa [Petare's casco colonial] | dengue in 2010 *(verify)* |
| 11 | Hoyt & Cross (old banking towers over the street poor) | Avenida Urdaneta, the esquinas and the Banco Central | Torre de David is canon (Z.E.D.'s empty floor): keep its facts |
| 12 | Three Corners (historic fashionable strip) | Sabana Grande and its boulevard | heavily used in canon: keep its facts |
| 13 | Teletex Circus (warehouse media quarter, excavations) | the silenced RCTV studios (Quinta Crespo) and the media [Boleíta] | Thiago's flat in Quinta Crespo is canon |
| 14 | Printer's Corner (faded trade quarter, betting, occult books) | La Candelaria: workshops, taskas, lottery terminals | no new antique dealer (four in canon) |
| 15 | Wicker Village (minority-faith quarter) | the Sheikh Ibrahim mosque and the Arab-Venezuelan community | handle with care; drop the source's slant |
| 16 | Mt. Zion (maze quarter) | La Pastora: colonial, steep, the «Ánima de La Pastora» | open ground |
| 17 | Ormwood (end-of-line slum of disaster refugees) | the Valles del Tuy dormitory towns at the end of the Tren, where 1999 survivors were resettled *(verify)* | |
| 18 | Hohenheim College (uncanny institution, forbidden library) | Palacio de las Academias (old university, Academia de la Historia) | |
| 19 | Diamond Street (jewellery trade, cursed goods) | Edificio La Francia: the gold dealers by Plaza Bolívar; blood gold from the Bolívar mines | strong |
| 20 | Six Hundred Guilford (new-money corporate towers) | El Rosal and Chacao's financial towers; the «boliburgueses» | |
| 21 | Felix Plaza (courts, legal corruption) | the TSJ and the Palacio de Justicia | Casi's office is canon |
| 22 | Drover's Park (founding quarter, neutral ground) | Plaza Bolívar and the founding grid | candidate for the Accursed's neutral ground |
| 23 | Castleback Circle (city hall) | Palacio Municipal and the Alcaldía Metropolitana, stripped of its powers in 2009 *(verify)* | |
| 24 | Police Plaza (police HQ and prison) | El Helicoide (DISIP, renamed SEBIN in 2010) [CICPC, Parque Carabobo] | politically sensitive: decision 6 |
| 25 | St. Jude's (old parish, faith that protects) | Santa Teresa and the Nazareno de San Pablo | |
| 26 | Fincher Park (asylum) | Hospital Psiquiátrico de Caracas, Lídice | |
| 27 | Morgan County Medical (overwhelmed public hospital) | Hospital Pérez Carreño [Hospital Universitario] | |
| 28 | Marlowe Cemetery (old cemetery, morgue) | Cementerio General del Sur and El Cementerio; the Bello Monte morgue | both canon: keep their facts |
| 29 | Marshall Campus (museum campus) | Los Caobos and the Plaza de los Museos | |
| 30 | Ferryman (theatre district by the water) | Bellas Artes: Teresa Carreño, Ateneo, Parque Central, by the Guaire | Torre Este 38–40 is canon |
| 31 | Ashton Park (elite galleries, galas, designer drug) | Los Palos Grandes and La Castellana galleries | Ester's gallery is canon |
| 32 | Little Paris (fashion) | the Miss Venezuela machine and the Las Mercedes boutiques | |
| 33 | Wear Street (megaclub strip) | Las Mercedes nightlife | both adventures happen here: no new club plot |
| 34 | Waterbank (faded seaside resort frozen in time) | Macuto and Caraballeda after 1999: the empty Sheraton, Reverón's Castillete | strong; open ground |
| 35 | Fells Heights (old bars and dives) | the old port bars of La Guaira [Chacaíto] | |
| 36, 40 | Laidlaw / Chadwick projects (two failed tower blocks, turf war) | the 23 de Enero superbloques [Caricuao] | colectivos: sensitive, decision 6 |
| 37–39, 41 | four slums | Petare's barrios; Catia (Los Frailes, Gramoven); the rebuilt riverbed barrios of Vargas; El Junquito's edge | |
| 42 | Spoke Hill (newer off-centre interchange, empty at night) | La Rinconada: Metro line 3, the Tren, the Hipódromo | |
| 43–45 | three ethnic quarters | the immigrant Caracas: canarios, gallegos and portugueses (La Candelaria, the Hermandad Gallega), Colombians, the Chinese restaurants | to design with care |
| 46–48 | old hill, new-money slope, park-side | Country Club; Alto Hatillo and La Lagunita; Altamira by Parque del Este | Báthory's quinta and Ester's mansion are canon |
| 49 | University of Newcastle | UCV, Ciudad Universitaria | shared ground; avoid Olivia's lab |
| 50 | Hoechst Island (water pumping, slush fund) | the Guaire and its «saneamiento» fund; La Mariposa and the Tuy pumps | the 2010 bathing promise *(verify)* |

Caracas places with no Newcastle counterpart, to add: the **Ávila** (Teleférico, Hotel Humboldt, Camino de los
Españoles, the Cota Mil), the **autopista Caracas–La Guaira** (viaduct, Boquerón tunnels), the **old railway and Caño
Amarillo**, **Carmen de Uria** (the erased town; a liminality), **La Guaira's casco colonial** and forts,
**Naiguatá's Diablos Danzantes**, the **Panteón Nacional**, **Fuerte Tiuna**, **Petare's casco**, **Sorte** (outside
the city, María Lionza), **Colonia Tovar** and **El Junquito** (periphery).

Core place types → Caracas (an early check that every type had a home; the types are no longer printed, decision 8):
Aeropuerto → Maiquetía; Distrito de las Artes → Bellas Artes; Hospital → Pérez Carreño; Distrito Corporativo → El
Rosal; Muelles → La Guaira; Calle Principal → Sabana Grande; Áreas Verdes → the Ávila, Parque del Este; Zona
Industrial → La Yaguara; Centro Urbano → Catia, Petare; La Ley y el Orden → El Helicoide / CICPC; Villas de Lujo →
Country Club; Vida Nocturna → Las Mercedes; Rincones y Recovecos → La Pastora, the Hotel Humboldt; La Periferia →
Valles del Tuy, El Junquito; Lugares de Culto → Santa Teresa, the cemetery's altars, Sorte; Suburbios → El Cafetal,
Prados del Este; Lugares Turísticos → Teleférico, Macuto, Colonia Tovar; Centro de Transporte → the bus terminals, the
Metro; La Universidad → UCV.

## 7. Territorios de los Malditos

Chapter four (Jose, 2026-12-06): the most powerful elders and Families of chapters two and three gathered in secret
groups that the book calls «roscas» (the Venezuelan word for a clique sharing out what belongs to everyone), all
invented from people and places the book already has. Three strong roscas (El Sello, Los de Abajo, La Aduana), the
oldest pact (El Monte, which says it is not one) and four weak ones (La Corte, Los hijos de la Madame, El Oído, Los
de la Central), each with territories and their blocks, then «Lugares de poder». The territory blocks follow one
consistent set of rules so they play as written (AGENTS.md rule 6 says what may and may not be taken from the
unpublished source); notes on the sources stay in `sources/notes/`.

## 8. Work order (proposal)

1. Skeleton: README, AGENTS.md (rules from this plan), CHANGELOG, `content/` format, build scripts that produce a
   two-page sample in all three outputs.
2. Typst template matching the kit (fonts, page geometry, headings with the accent fix, boxes, folios), checked
   page by page against `kit/Curseborne_CommunityContent_Interior.pdf`.
3. **Pilot zone**, approved by Jose before the rest: El Litoral (port, airport, Tacoa, Macuto–Caraballeda, Carmen
   de Uria, La Guaira's old town). It is untouched by canon and has Jose's port and airport.
4. Then zone by zone, then the chapters, the NPCs, the folklore antagonists, the maps and the conspiracies.

Status (2026-12-06): El Litoral drafted and fact-checked (10 places with Naiguatá and the two ends of the coast); **El
Centro drafted** (14 places, `02-centro.typ`), **El Oeste drafted** (12 places, `03-oeste.typ`), **El Sur drafted**
(9 places, `04-sur.typ`), **El Este drafted** (12 places, `05-este.typ`), **Los Cerros drafted** (11 places,
`06-cerros.typ`), **El Ávila drafted** (9 places, `07-avila.typ`) and **La periferia drafted** (4 short entries,
`08-periferia.typ`), with the metro-area gaps of decision 16 now in. The image bank is in (`art/bank.yaml`, photos
placed only in the kit guide's layouts; the credits are an appendix at the end), the character names were checked against the
names research, and the website is live. **Jose: the zones are good to move on for now** (2026-12-06); their text
stays a draft he may come back to. All six chapters are drafted, for Jose's review, in the order of §5 (2026-12-06): the Introducción (6 pages), Bienvenidos
a Caracas (12, ending on a full-page photo), the Recorrido (its opener and one page, then the zones), Territorios de
los Malditos (12), Personas y amenazas (14, the last a full-page photo) and Historias (8). The cover and the
credits page (the book's first two pages, as the kit's cover template and credits page: Jose, 2026-12-06), the contents
(«Índice», three pages before the Introducción), the appendix «Mapas» (five pages after «Historias»: the region, the
2010 Metro, the valley across a spread and El Centro, drawn from OpenStreetMap and SRTM data), the image credits and
the alphabetical index (the last four pages, after the appendices: Jose, 2026-12-06) are in; 202 pages in all.

## 9. Decisions

Jose's answers (2026-12-06):

1. **Source format**: **hand-edited `.typ` files are the source** (Jose chose it after the challenge). Each place is
   a `#site(...)` call with its data as arguments and its text as plain Typst; book-only layout adjustments go
   through helpers the HTML export skips (`book-only(...)`); the site and module are generated from the same files
   (`typst eval` for data, HTML export for text), with Typst pinned at 0.15.1. The English edition will be a copy
   with its own layout. §3's `content/` Markdown tree is replaced by `.typ` files.
2. **The setting's present**: the **whole year 2010** (the Personajes book's mid-2010 limit doesn't bind the setting;
   «El lobo al que alimentas» runs in November 2010).
3. **Canon in the book**: yes, the Families, elders and NPCs of the characters and adventures may appear; the
   **player characters stay out**.
4. **Page references**: to the **Spanish Core** (our Libro de Reglas ES), because this Spanish Caracas book is also
   unofficial. Later the book is **translated into English** and the references replaced by the English Core's, to
   publish it on DriveThruRPG (Storypath Nexus). So the Community Content Agreement bears on the English edition.
   Few of them (Jose, 2026-12-06): only where a reader has to look something specific up, such as an adversary's
   stats; none for widespread concepts such as the Lineages, the Families or liminalities.
5. **Pilot zone**: **El Litoral**.
6. **Real world**: use real place and institution names (El Helicoide, SEBIN, colectivos, the government…), but
   **never the names of real, known individuals** (say «el presidente», «el alcalde»). **Historical figures are
   fine** (Bolívar, Reverón, José Gregorio Hernández).
7. **The Carácter pair** is **«Esperanza / Herida»** (example: Macuto, «la terquedad de quedarse» / «la espera»); the
   bar just says «Carácter» (Jose, 2026-12-06).
8. **Place subtitles** give a few words of our own on what the place is in 2010, and the parish (Jose,
   2026-12-06). The Core place types are dropped: forced onto Caracas they misled (El Paraíso as «Villas de Lujo»).
   Page references in running text stay.
9. **Titles never split a word** across lines (Jose, 2026-12-06).
10. **A chapter of folklore antagonists**, traditional and urban legends, comes later (Jose, 2026-12-06): §5,
    chapter 7.
11. **Heading font**: **Londrina Solid Black** in the book and on the website (Jose, 2026-12-06). The book first kept
    Dead Font Walking with the Spanish letters drawn in Typst, but titles copied from the PDF lost their accents
    («EL ANO SIN PALMAS», «ALEMA/N»), and Jose chose the website's font over fixing the drawings.
12. **Landmarks are never skipped** because a character's story uses them (Jose, 2026-12-06): they get full entries
    with plots; the story's facts stay true and its plot isn't copied. The player characters still stay out.
13. **El Este and Los Cerros** (Jose, 2026-12-06): El Este is the valley floor from Plaza Venezuela to Petare
    (Libertador's El Recreo, Chacao, Sucre); Los Cerros are the hills of Baruta and El Hatillo to the south-east (Las
    Mercedes, the Tamanaco, Prados del Este, La Lagunita, El Hatillo, the Simón Bolívar). Each zone keeps its own
    barrios.
14. **How many Malditos** (Jose, 2026-12-06): the book gives **no number**. It says that Caracas has a slightly larger
    share of Malditos than the rest of the country, for the same reason it has more of everyone: they came from the
    interior with the migrants, as in the saying «Caracas es Caracas y lo demás es monte y culebra». For the GM's own
    sense of scale, the notes keep an estimate of about 300 in the valley and the coast
    (`notes/research/accursed-density.md`). Draft text for chapter 3, «La Caracas de los Malditos», is in that note.
15. **Which real people can be named** (Jose, 2026-12-06; widens decision 6):
    - **Politicians who died in 2010 or before** may be named (Rafael Caldera, Carlos Andrés Pérez).
    - **Famous people who are dead today and are not controversial, polarizing or political** may be named
      (Gabriel García Márquez, Carlos Cruz-Diez).
    - **Living people of that kind: ask Jose first.** Every other living person stays unnamed (by office or role).
    - The **«Fuentes de inspiración»** names its authors and filmmakers, living or dead, as the Core's list of media
      inspiration does.
16. **Metro-area gaps** (Jose, 2026-12-06): all of them are added.
    - **El Centro:** La Candelaria; Altagracia, with Miraflores.
    - **El Oeste:** Macarao.
    - **El Este:** the Sheikh Ibrahim mosque, and Sucre's La Urbina, El Marqués, Macaracuay and Los Dos Caminos.
    - **El Litoral:** Naiguatá and its Diablos Danzantes; Chichiriviche and Chuspa at the two ends of the coast.
    - **El Ávila:** San Bernardino and the old Hotel Ávila, at the foot of the mountain.
    - **A short «La periferia» section**, not a full zone: Los Teques and San Antonio de los Altos,
      Guarenas–Guatire, the Tuy towns with the La Bonanza landfill, and the Colonia Tovar.
17. **Chapter order** (Jose, 2026-12-06): Introducción; Bienvenidos a Caracas (Caracas, 2010 and La Caracas de los
    Malditos as its two parts); El Recorrido; Territorios de los Malditos; Personas y amenazas; Historias; the
    appendix. Chapter four organises the elders and Families in invented secret groups, taking from the unpublished
    source only general ideas in our own words; its territory blocks may follow that source's rules, never copying
    or citing them.
18. **The Venadores with a capital V** (Jose, 2026-12-07/08): antagonists for the Guía only; characters may not play
    them until the Spanish Player's Guide. Very scarce: three in the whole city in 2010 (a resident crime reporter, one
    of the Hermanas de la Cruz, a contractor who lives in Sabana Grande and hunts for whoever pays; all three are there all year), plus at least one rumour for each of the five branches,
    which stay rumours. The branches' Spanish names are Jose's: los Árbitros, la Última Legión, el Ministerio de la
    Retribución, Némesis, el Underground. The places stay untouched; the section is in «Personas y amenazas», with two
    sentences in chapter two and no calendar line.
