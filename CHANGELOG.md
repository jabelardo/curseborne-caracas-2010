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
  - the chapter introduction, «Los Malditos del Centro» with its three rules, the sidebars «Las esquinas» and «El terremoto de 1812», and the opener fiction;
  - the twelve entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries and place-type lists.
  - New canon: the truce of the plaza Bolívar («en la plaza no se caza»), which the Nefilim say was agreed in the
    rubble of 1812; «el que tiene el sello manda» (the Herederos' paper power, shaken by the 2010 decrees).
  - Invented characters:
    - doña Clementina Mijares (Nefilim), keeper of the truce, who runs a photocopy and stamp stall near Gradillas;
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
- **El Oeste** (`book/chapters/03-oeste.typ`), all of its Spanish text, for Jose's review:
  - the chapter introduction, «Los Malditos del Oeste» with its three rules («primero se pide permiso», «lo que el
    centro bota, el oeste lo recoge», «el monte está arriba»), the sidebars «Subir al cerro» and «El 27 de febrero»,
    and the opener fiction;
  - the eleven entries: descriptions, history summaries, «Carácter», «Los Malditos aquí», Complicaciones, Mejoras,
    Ganchos and «Ejemplo:» sites. Amenazas Comunes are taken from the Core's adversaries and place-type lists.
  - Invented characters:
    - el Cirineo (Zeds), a candle seller who walks the west's ghosts up the Calvario steps to their end;
    - the licenciada Nubia Sarmiento (Ascetas), a heritage officer at the Instituto del Patrimonio Cultural who drinks
      the memories of the old people she interviews (she recurs in El Paraíso and Antímano);
    - la señora Petra (Guardianes), a Muerta of the Caracazo who leads the dead of the 23 de Enero bloques;
    - el Profesor (Iscariotes), a 1960s guerrilla who taught history in the parish for thirty years;
    - the officer Rafaela Ibarra (Ángeles del Campo de Batalla), in the PNB's first promotion in Catia;
    - la señora Carmen, a mortal bruja in the Catia market's herb aisle;
    - Anselmo (Quimeras), a patient of the psychiatric hospital since 1952;
    - the doctor Ulises Montes de Oca (Corazones Negros), who feeds on the patients' crises;
    - la señora Herminia (Guardianes de la Vid Rota), who keeps the El Junquito mountain and its fog;
    - the doctor Irma Guevara (Custodios), head of the Pérez Carreño weekend emergency, who chooses who lives;
    - la señora Amelia (Sombras), dead in 1961, in the invented quinta Mi Retiro of El Paraíso;
    - el Señor (Sin Rostro), the pran of La Planta, never seen twice with the same face;
    - la señora Rosalba Uzcátegui (Munificentes), who gives La Vega everything and collects in favours;
    - the doctor Ivonne Lamas (Gaki), head of the Gaki in the closed floors of El Algodonal;
    - a Poltergeist living in the Christ of Antímano's plaza;
    - the architect Benigno Salas (Hydes), of the Banco Obrero's experimental design unit, still living in Caricuao's
      1962 experimental block;
    - Yamileth Briceño (Esfinge), the big-cat keeper of the Caricuao zoo.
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
    - the profesora Ruth Albornoz, «Palma» (Custodios), keeper of the Jardín Botánico's palmetum;
    - the doctora Mireya Salcedo (Hydes), who studies the curse as a tropical disease at the Instituto de Medicina
      Tropical;
    - «la Monja», a Poltergeist who feeds the students' ghost story in Comunicación Social's darkroom;
    - the Sin Rostro car thieves of «el triángulo» and their «tío», who runs a body shop by the Valle–Coche highway;
    - a Furia of Colinas de Bello Monte who broke the Castillo's eagle of Peace (in a hook);
    - the licenciado Abdón Peraza (Zeds), who waits for the newly risen dead in the morgue's corridor;
    - the señora Gloria Benavides (Esfinge), who sits with the families outside the morgue and guards the souls;
    - Rufino Quintero (Nefilim), who sells tickets for the 11:40 bus at La Bandera;
    - la Negra Yolimar (Camada de Lyka), who runs a boxing gym in Cerro Grande;
    - la Comadrona (Quimeras), who heals and delivers babies in El Valle's unfinished maternity hospital;
    - the coronel Heriberto Lander (Ángeles del Campo de Batalla, son of Miguel), who recruits at the Academia
      Militar;
    - don Arsenio Sifontes (Munificentes), the tipster of La Rinconada who «cobra en suerte»;
    - the señora Aracelis Mora (Ocho Manos) and the coffee women of the Coche market;
    - doña Eloísa Requena (Guardianes de la Vid Rota), who keeps the water hyacinth of La Mariposa;
    - the ingeniero Teodardo Rivas (Vorare), who decides the water-rationing turns at Las Mayas.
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
- **Place subtitles**: the short descriptions in every entry's `kind`, such as «Urbanización de quintas venida a
  menos» or «Pueblo colonial tragado por la ciudad».
- Field labels: «Carácter», with «Esperanza» and «Herida» (Claude proposed «Esperanza / Herida» as an option; Jose chose
  it, then shortened the bar to «Carácter»), «Ganchos», «Los Malditos aquí».
