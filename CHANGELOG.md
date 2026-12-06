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

### Written by Claude (drafts, not approved)

- **El Litoral pilot** (`book/chapters/01-coast.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Litoral» with its three rules, and the sidebars «El estado Vargas en
    2010» and «Diciembre de 1999»;
  - the eight entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries.
  - Invented characters:
    - Argenis «el Gocho» Sanabria (Liga de la Encrucijada Oculta), a por puesto driver who made a pact in 2006;
    - the engineer Dilia Carreño (Custodios), at Tacoa;
    - el Catire Arismendi (La Red), the airport taxi dispatcher;
    - the Brito family of Punta de Mulatos (Progenie de Vodník), doña Nieves and el viejo Teófilo;
    - Eleuterio Ponte (Sombras), who plays the cuatro in La Guaira;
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
  - the chapter introduction, «Los Malditos del Centro» with its three rules, the sidebars «Las esquinas» and «El año
    del centro», and the opener fiction;
  - the twelve entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries and place-type lists.
  - New canon: the truce of the plaza Bolívar («en la plaza no se caza»), which the Nefilim say was agreed in the
    rubble of 1812; «el que tiene el sello manda» (the Herederos' paper power, shaken by the 2010 decrees).
  - Invented characters:
    - doña Eloína Mijares (Nefilim), keeper of the truce, who runs a photocopy and stamp stall near Gradillas;
    - «Ramiro», the Sin Rostro's watchmaker at La Francia, never the same man twice;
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
- Field labels: «Carácter», with «Esperanza» and «Herida» (Claude proposed «Esperanza / Herida» as an option; Jose chose
  it, then shortened the bar to «Carácter»), «Ganchos», «Los Malditos aquí».
