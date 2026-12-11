// Capítulo tres: El Recorrido. Written by Claude for Jose's review (2026-12-06); not approved yet.
// The gazetteer became chapter three (Jose, 2026-12-06). This file holds its opener, a short introduction and
// «Cómo leer un lugar», moved here from the Introducción (Jose, 2026-12-06); the eight zones follow in their own
// files, each with its one-page opener. The opener's photo and fiction were «La Caracas de los Malditos»'s, freed
// when that chapter became the second part of chapter two: the city's rules suit the Recorrido, whose zones each
// open with theirs. No photo over the title: the introduction and «Cómo leer un lugar» must fit on one page, or every
// zone page after it swaps sides and the zones' side art lands in an inner column.
#import "../template.typ": *

#chapter-opener(
  number: [Capítulo tres],
  title: [El Recorrido],
  theme: "teal",
  art: "avila-caracas-bajo-nubes",
  focus: (0.5, 0.5),
  fiction: [
    —¿Pa' dónde va, mi pana? \
    Al centro lo llevo, \
    pero no me paro en las esquinas. \
    Al oeste lo subo hasta donde llega el carro; \
    de ahí para arriba, pregunte. \
    Al sur voy despacio, \
    que a los entierros no se les pasa. \
    En el este lo dejo en la reja, \
    y que le abran ellos. \
    A los cerros, si no hay neblina. \
    A la costa, si la quebrada no suena. \
    Al Ávila no subo de noche. \
    Súbase. \
    Y no le hable al que va atrás: \
    ese creo que está muerto.
  ],
)

= El Recorrido

#art-bottom("parque-central-desde-arriba", height: 285pt, focus: (0.5, 0))

El Recorrido es el corazón de este libro: más de ochenta lugares de Caracas, del litoral y de los pueblos de alrededor, repartidos en ocho zonas. Se puede leer de corrido, como un paseo por la ciudad, o abrir en el lugar donde va a pasar la próxima escena.

Cada zona empieza con sus Malditos, sus territorios neutrales, si los tiene, y las supersticiones y creencias de su gente, que pudieran encerrar algo cierto. Después vienen sus lugares, cada uno con lo que hace falta para dirigir una escena allí.

#bullets(
  [*El Centro.* La plaza Bolívar y las cuadras que la rodean: la Catedral, el Panteón, Miraflores, El Silencio, Altagracia y La Pastora.],
  [*El Oeste.* Del Calvario a Las Adjuntas: el 23 de Enero, Catia, El Junquito, La Yaguara, El Paraíso, La Vega y Antímano.],
  [*El Sur.* Del otro lado del Guaire: la Ciudad Universitaria, la morgue de Bello Monte, el Cementerio General del Sur, El Valle, Los Próceres y Coche.],
  [*El Este.* De Plaza Venezuela a Petare: Sabana Grande, Chacao, Altamira, la Cota Mil, el Parque del Este y los barrios que cierran el valle.],
  [*Los Cerros.* Baruta y El Hatillo: Las Mercedes, el Tamanaco, El Cafetal, los cascos viejos y las montañas donde se acaba la ciudad.],
  [*El Ávila.* La montaña: San Bernardino a sus pies, los caminos viejos, el Teleférico, el Hotel Humboldt, Galipán y la Silla.],
  [*El Litoral.* Del otro lado del Ávila: la autopista, Tacoa, el aeropuerto, el puerto, La Guaira vieja, la hacienda de Knoche, Macuto, Carmen de Uria y Naiguatá.],
  [*La periferia.* Lo que la ciudad tiene alrededor: Los Teques, Guarenas y Guatire, los Valles del Tuy y la Colonia Tovar.],
)

== Cómo leer un lugar

Todos los lugares del Recorrido siguen el mismo orden. Debajo del nombre va lo que el lugar es y su parroquia. Después viene lo que se ve, se oye y se huele al llegar, su historia en pocas líneas y lo que la maldición hizo con ella. Siguen, bajo barras oscuras:

#bullets(
  [*Carácter.* Dos fuerzas que tiran del lugar. La _Esperanza_ es lo que todavía lo sostiene; la _Herida_, lo que lo está pudriendo. Sirven para darle una dirección a cada escena: hacia dónde empuja la maldición y qué se puede salvar.],
  [*Los Malditos aquí.* Quién tiene intereses en el lugar, quién lo controla y qué se cuenta de ellos.],
  [*Amenazas Comunes.* Los adversarios que se encuentran aquí, con los nombres que les da el Libro de Reglas, donde están sus reglas (#lr(<c8-ES-06800>)).],
  [*Maldiciones Comunes.* Lo que cree la gente del lugar: las supersticiones, los agüeros y las advertencias que pasan de boca en boca. Algunas son ciertas.],
  [*Complicaciones* y *Mejoras.* Lo que el lugar pone en contra y a favor de quien actúa en él; se usan como en «Preparar el Escenario» del Libro de Reglas (#lr(<c7-ES-06019>)).],
  [*Ganchos.* Tres comienzos de historia (dos en La periferia): dos enfrentan a grupos de Malditos que quieren cosas opuestas, y el tercero es un problema de todos los días con fecha límite.],
  [*Ejemplo.* Uno o dos sitios concretos dentro del lugar, como una torre, un patio o un bar, con su propia historia y listos para una escena.],
)
