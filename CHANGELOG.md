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
    Colleagues, the Gilabert (La Premiere), the Boquerón tunnel when the lights go out (described only).
- Field labels: «Carácter», with «Esperanza» and «Herida» (Claude proposed «Esperanza / Herida» as an option; Jose chose
  it, then shortened the bar to «Carácter»), «Ganchos», «Los Malditos aquí».
