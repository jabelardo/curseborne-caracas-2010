// La periferia. Written by Claude for Jose's review (2026-12-06); not approved yet.
// Real facts are checked in notes/research/periferia-facts.md; what is invented is listed in CHANGELOG.md.
// Plan decision 16: a short section, not a full zone. Each entry keeps the body, «Los Malditos aquí», two Ganchos
// and «Ejemplo:» sites, without the Carácter, Amenazas, Maldiciones, Complicaciones and Mejoras of the full zones.
// Order: south-west by the Panamericana, east past Petare, south to the Tuy, west up the cordillera.
#import "../template.typ": *

#zone-opener(
  art: "periferia-torre-colonia-tovar",
  focus: (0.5, 0.4),
  title: [La periferia],
  theme: "blue",
  fiction: [
    Caracas es Caracas \
    y lo demás es monte y culebra. \
    Eso dicen en Caracas. \
    En el monte, el despertador suena a las cuatro: \
    la cola del tren, la del metro, la de la camioneta, \
    doce horas en Caracas \
    y de vuelta, de noche, a dormir con la culebra. \
    Los Malditos hacen el mismo viaje, \
    y en la camioneta de las cuatro y media \
    se reconocen sin saludarse. \
    Uno se baja antes de llegar, \
    en una parada donde no hay casas, \
    y el chofer, que lo deja ahí todos los días, \
    nunca le ha preguntado adónde va.
  ],
)

#art-top("los-teques-calle-cables", focus: (0.5, 0.5))

= La periferia

Caracas no cabe en su valle. Al suroeste, por la Panamericana, están Los Teques y San Antonio de los Altos; al este, pasando Petare, Guarenas y Guatire; al sur, del otro lado de las montañas, los pueblos de los Valles del Tuy; al oeste, carretera arriba desde El Junquito, la Colonia Tovar, que ya es del estado Aragua. Salvo la Colonia, son ciudades dormitorio: cada madrugada salen de ellas cientos de miles de personas a trabajar en Caracas, y vuelven de noche.

En 2010, los trenes que iban a acortar ese viaje están a medio hacer o se quedaron cortos: Los Teques y el Tuy tienen el suyo desde 2006, y el de Guarenas y Guatire es todavía una fila de obras. En los primeros meses del año Caracas raciona el agua: el embalse de Camatagua está a menos de la mitad y el de Lagartijo, en Yare, no se puede bombear. El año termina con las lluvias de diciembre, y Miranda es de los estados que más sufren.

Los Malditos de Caracas también dicen que Caracas es Caracas y lo demás es monte y culebra. Los de la periferia bajan a Caracas como todo el mundo, en la cola de la mañana, y vuelven de noche: en Caracas siguen las reglas de Caracas, y en sus pueblos, las suyas. Los de Caracas casi nunca salen, y cuando salen preguntan primero, porque quién manda en cada pueblo no está escrito en ninguna parte. Lo que sigue es un punto de partida, no un recorrido completo.

#site(
  name: [Los Teques y San Antonio de los Altos],
  slug: "los-teques",
  zone: "periferia",
  parish: [Municipios Guaicaipuro y Los Salias, estado Miranda],
  kind: [La capital de Miranda y la ciudad dormitorio de los Altos],
  coords: (10.34374, -67.04531),
  pin: "town",
  accursed: [
    En los pisos de arriba del Hospital Victorino Santaella, los que nunca se abrieron, vive Visitación Graterol. Llegó a Los Teques en 1947, con veintitrés años y tisis, a curarse con el clima en una casa de reposo, y no se curó. Es una Poltergeist, de los Muertos cuya pulsión es el terror, y cuando el hospital nuevo se quedó vacío se mudó a él. No asusta a cualquiera: escoge a una persona y se queda con ella durante años, hasta que esa persona deja de estar segura de lo que ve. Desde 1988 escoge a los vigilantes nocturnos. Ninguno ha durado más de tres años, salvo el que está ahora, que lleva once, y que dice que ella lo cuida.
  ],
  hooks: (
    [El gobierno del estado anuncia que antes de Navidad abrirá por fin los pisos vacíos del hospital, con camas nuevas y un acto con la prensa. Desde el anuncio, las enfermeras del turno de noche oyen toser en los pisos cerrados y el vigilante de los once años ha dejado de bajar a su casa. Visitación no quiere vivos en sus pisos, y las Hermanas de la Cruz ya hablaron con el capellán para bendecir el edificio piso por piso antes de la inauguración. El vigilante dice que si se la llevan, él se va con ella.],
    [Una madrugada, la cuadrilla que revisa el túnel de Carrizalito, el más largo del metro de Los Teques, ve un tren detenido en medio del túnel, donde no hay estación: un vagón viejo de madera, con las luces amarillas encendidas y gente adentro vestida como en los años treinta, que mira por las ventanas hacia Los Teques. Cuando se acercan con las linternas, el túnel está vacío. Desde entonces el primer tren de la mañana llega a Alí Primera con un minuto de retraso y con un pasajero de más, un hombre de sombrero que se baja primero y sube a pie hacia el centro de Los Teques. El supervisor no ha dicho nada de lo que vio su cuadrilla, y dos de sus hombres ya no quieren entrar al túnel.],
  ),
  examples: (
    (name: [El Parque Knoop], coords: (10.34533, -67.03749), pin: "generic", body: [
      Gustav Knoop, el ingeniero alemán del Gran Ferrocarril de Venezuela, empezó a sembrar árboles en Los Teques en 1894: solo en 1919 sembró setecientos eucaliptos, dos mil pinos y mil quinientas palmas, los coquitos que le dan al parque su otro nombre, Los Coquitos. El parque se abrió en marzo de 1923, a propuesta del botánico Henri Pittier, y se le llama el primer jardín botánico del país; Knoop se fue de Venezuela en junio de ese año y murió en Alemania dos años después. La escritora Teresa de la Parra paseaba por él cuando estaba enferma de tuberculosis. Algunas tardes, al cerrar, los guardaparques encuentran en un banco del camino de los eucaliptos un pañuelo bordado, doblado con cuidado, con una mancha de sangre seca.
    ]),
    (name: [El Hospital Victorino Santaella], coords: (10.35431, -67.03639), pin: "danger", body: [
      El hospital general de Los Teques tiene once pisos. La obra se terminó en 1980 y el hospital se inauguró en 1988, y nunca ha funcionado entero: abajo están las emergencias, las consultas y las colas, y arriba hay pisos que nunca se usaron. Los camilleros del turno de noche no suben solos, y cuentan que en los pisos cerrados las camas que nadie ha estrenado amanecen deshechas.
    ]),
  ),
)[
  Los Teques es la capital del estado Miranda, a mil ciento sesenta y ocho metros de altura y a veintinueve kilómetros de Caracas por la Panamericana. Creció sin orden, en barrios que trepan por los cerros a lo largo de la carretera vieja, y la gran mayoría de los que viven en ella trabaja en Caracas. Desde 2006 la une con Caracas un metro que va de Las Adjuntas a la estación Alí Primera sin ninguna parada en medio, por más de seis kilómetros de túneles, y que desde 2007 lleva a más de cuarenta mil personas al día; las obras de la segunda línea, hacia San Antonio, empezaron en 2007. San Antonio de los Altos, a unos mil seiscientos metros y a catorce kilómetros de Caracas, fue un pueblo de agricultores hasta que la Panamericana de 1955 lo llenó de urbanizaciones de la clase media caraqueña, y en los años setenta se volvió ciudad dormitorio.

  En estas montañas vivió Guaicaipuro. Hacia 1560 los españoles encontraron oro cerca de Los Teques; él echó a los mineros, mató en 1561 a Juan Rodríguez Suárez y murió en 1568, peleando. La leyenda dice que prendió fuego a su choza para no dejarse tomar; el cronista Oviedo y Baños dice que fueron los españoles quienes le pegaron fuego al techo, y que salió peleando con la espada que le había quitado a Rodríguez Suárez. El obispo Mariano Martí fundó Los Teques el 21 de octubre de 1777, con noventa y nueve habitantes; Humboldt, en 1800, lo llamó «un pueblucho miserable». En 1894 llegó el Gran Ferrocarril de Venezuela, el tren de los alemanes de Caracas a Valencia, y Los Teques se volvió un lugar de temperamento, adonde subían a curarse los enfermos de tisis; el último tren pasó en 1966. Juan Vicente Gómez lo hizo capital de Miranda en 1927. San Antonio se fundó en 1683 como San Antonio de Medinaceli, y en 1692 llegaron a sus tierras cuarenta familias canarias.

  Cada 8 de diciembre Los Teques celebra el Día de Guaicaipuro, y en 2001 sus restos simbólicos entraron al Panteón Nacional. En los altares del espiritismo venezolano, Guaicaipuro es una de las tres potencias, con María Lionza y el Negro Felipe, y los Malditos de Los Teques no se meten con eso. En 2010 la ciudad vive del metro y de la Panamericana, y de las colas de la mañana y de la noche.
]

#site(
  name: [Guarenas y Guatire],
  slug: "guarenas-guatire",
  zone: "periferia",
  parish: [Municipios Plaza y Zamora, estado Miranda],
  kind: [Las ciudades gemelas del este, donde empezó el Caracazo],
  coords: (10.46629, -66.60784),
  pin: "town",
  accursed: [
    Orlando Carrasquel maneja camionetas entre Guarenas y Petare desde los años setenta, y hoy es dueño de cuatro. La mañana del 27 de febrero de 1989 estaba en el terminal de Guarenas, cobrando de más, como todos, y dice que vio la primera piedra. Esa semana se volvió Iscariote, de la Familia de los rebeldes que conocen la culpa y tienen hambre de justicia, y lo que cree que le debe a esa mañana lo paga peleando contra cada aumento del pasaje, aunque sea su propio negocio. Los demás dueños de líneas lo tienen por loco. Los que lo conocen de verdad no le preguntan qué come.
  ],
  hooks: (
    [A finales de febrero, los transportistas anuncian que el lunes 1 de marzo suben otra vez los pasajes a Caracas. Orlando es el único dueño que se opone, y sus choferes amenazan con dejarlo solo. Una Furia de aquella semana de 1989 quiere al policía que la mató, que hoy maneja una de las camionetas de Orlando, y el sábado 27, en el aniversario, piensa cobrárselo delante de todo el terminal; Orlando quiere que nadie vuelva a morir en ese terminal, y no sabe si podrá contenerla, ni si quiere.],
    [Las obras del metro de Guarenas y Guatire abrieron una zanja junto a la Intercomunal, en las tierras de una vieja hacienda de caña, y dejaron al aire huesos: un cementerio de los esclavos de la hacienda que no estaba en ningún plano. La constructora quiere echar el concreto antes del 28 de junio. Los sanpedreños de Guatire dicen que esos muertos son los que bailaron el primer San Pedro y que, si los tapan, este año el santo no saldrá; el 29, la parranda se detiene sola frente a la zanja, y los cuatros no vuelven a sonar hasta que alguien les reza a esos muertos.],
  ),
  examples: (
    (name: [El terminal de Guarenas], coords: (10.47133, -66.60242), pin: "danger", body: [
      Muchos cuentan que el Caracazo empezó en el terminal de pasajeros de Guarenas. No se sabe si el terminal de hoy está en el mismo sitio. Algunos lunes de febrero, en la cola de las cinco de la mañana, huele a caucho quemado antes de que llegue la primera camioneta, y en la cola nadie lo comenta.
    ]),
    (name: [La iglesia de Santa Cruz de Pacairigua], coords: (10.47206, -66.54124), pin: "church", body: [
      En Guatire, frente a la plaza 24 de Julio, sobre el terreno que un hacendado donó en 1768 para la iglesia, la plaza y las casas, está la iglesia de la parroquia que nació en 1680 para los esclavos de las haciendas. La tarde del 28 de junio se encierran en ella las imágenes de San Pedro, y la vigilia de coplas dura hasta la medianoche. La mañana del 29, cuando sacan la imagen, el santo tiene los pies llenos de tierra, y los sanpedreños no lo limpian.
    ]),
  ),
)[
  Guarenas y Guatire son dos ciudades dormitorio al este de Petare que ya casi son una sola, unidas por la Intercomunal. La mayoría de los que viven en ellas trabaja en Caracas y baja cada mañana por la autopista Gran Mariscal de Ayacucho, por los viaductos y los túneles de Turumo, que se terminaron en 1978; las zonas industriales de Cloris, Maturín y La Guairita están casi paradas. En Guarenas está la Villa del Cine, los estudios de cine del Estado, que estrenaron su primera película en octubre de 2007, y entre las dos ciudades avanzan las obras de un metro que empezó en marzo de 2007 y que, según el gobierno, estará listo en 2012. En Nueva Casarapa, una urbanización levantada sobre antiguos cañaverales, se instalaron hace diez años doscientas cincuenta familias que perdieron sus casas en Vargas (ver «Carmen de Uria»).

  Guarenas nació el 14 de febrero de 1621 como un pueblo de misión, Nuestra Señora de la Copacabana de los Guarenas, en las montañas de los mariches, y se mudó a su sitio de hoy a finales de ese siglo; Guatire, como la parroquia de Santa Cruz de Pacairigua, en 1680, para los esclavos de las haciendas de caña. En Guatire nació en 1908 Rómulo Betancourt. Y en Guarenas empezó, la mañana del 27 de febrero de 1989, lo que después se llamó el Caracazo: los pasajeros que bajaban a trabajar se negaron a pagar lo que cobraban los choferes, más de lo que el gobierno había aprobado; alguien le prendió fuego a una camioneta, empezaron los saqueos, y la televisión llevó las imágenes a Caracas ese mismo día (ver «El 27 de febrero»).

  Cada 29 de junio, las dos ciudades bailan la parranda de San Pedro. La leyenda cuenta que una esclava, María Ignacia, le prometió al santo cantarle y bailarle cada año si le curaba a su hija, y que su marido, cuando ella murió, se vistió de mujer para cumplir la promesa. Por eso baila al frente un hombre vestido de María Ignacia, con falda de flores, barriga de embarazada y una muñeca de trapo, Rosa Ignacia, en los brazos, junto a dos niños, los tucusitos, y a los sanpedreños de levita, sombrero de copa y cara tiznada, que marcan el ritmo con sus cotizas de cuero. En 2010 la vigilia es el lunes 28 y la parranda, el martes 29: misa, procesión y visitas a las casas de los devotos, y al final, un plato de tropezón.
]

#site(
  name: [Los Valles del Tuy],
  slug: "valles-del-tuy",
  zone: "periferia",
  parish: [Los seis municipios de los Valles del Tuy, estado Miranda],
  kind: [Pueblos dormitorio del sur, del otro lado de las montañas],
  coords: (10.24566, -66.85866),
  pin: "town",
  accursed: [
    Entre los cerca de setecientos recolectores que viven de La Bonanza hay una mujer a la que todos llaman la señora Zulay. Tenía un apartamento en Los Palos Grandes y un trabajo en un banco, y lo dejó todo en 2001 para venirse a vivir al lado del relleno. Es de los Liberados, el movimiento de los que no quieren poseer nada y toman lo que el mundo bota, y aquí ha armado lo que llama una comunidad: reparte lo que se encuentra, cuida a los enfermos y no abandona a ninguno de los suyos. También lee la basura de Caracas. Dice que la basura no miente, y en La Bonanza termina lo que botan los Malditos de los cinco municipios: cartas, contratos, ropa con sangre, cosas que alguien quería perder para siempre. Zulay sabe quién bota qué, y lo apunta en unos cuadernos de contabilidad que guarda en su rancho.
  ],
  hooks: (
    [Un camión de la estación de transferencia de Petare descarga en La Bonanza, entre la basura de una semana, una caja de metal soldada con un sello que Zulay conoce: el de una de las casas de los Herederos. La caja pesa como un hombre y por la noche está tibia. Los Herederos mandan a un abogado a recuperarla sin decir qué hay adentro. Zulay quiere abrirla antes, porque lo que bota un Heredero puede valer mucho para su comunidad, pero los recolectores que la sacaron de la basura ya no se le acercan de noche.],
    [En Yare, el miércoles 2 de junio a mediodía, los Diablos Danzantes bailan desde su casa hasta la puerta de la iglesia, y allí todas las máscaras se rinden. Todas menos una: un diablo de cuatro cuernos, como el del primer capataz, que nadie de las cofradías conoce y que no se arrodilla. Los capataces quieren sacarlo del baile antes de que el jueves de Corpus, el 3, salga la procesión del Santísimo; un Vorare de Caracas, de los que comercian con un demonio, quiere esa máscara para sí, y ya se lo ha dicho a los capataces con dinero en la mano.],
  ),
  examples: (
    (name: [El relleno de La Bonanza], coords: (10.28421, -66.89444), pin: "danger", body: [
      En la autopista de Charallave, entre el distribuidor Los Totumos y La Peñita, ciento ochenta y seis hectáreas reciben la basura de Libertador, Chacao, Baruta, Sucre, El Hatillo y los seis municipios del Tuy: unas cuatro mil toneladas al día, según algunas cifras. El permiso ambiental es de 1998. Tiene lagunas de lixiviados, chimeneas que queman el gas de la basura y un consultorio de Barrio Adentro en el propio relleno, y en él trabajan por su cuenta unos setecientos recolectores que separan el papel, el plástico, el metal, el vidrio y el cartón. Algunas noches, desde las celdas recién tapadas, alguien llama a los recolectores por su nombre; ellos no contestan ni marcan el sitio.
    ]),
    (name: [La Casa de los Diablos de Yare], coords: (10.17828, -66.74671), pin: "occult", body: [
      En San Francisco de Yare, cerca de la plaza Bolívar y de la iglesia de San Francisco de Paula, está la casa donde se reúnen los Diablos Danzantes, las sociedades del Santísimo Sacramento, el miércoles anterior a Corpus Christi. Van de rojo de pies a cabeza, con máscaras de cuernos: cuatro el primer capataz, tres los demás capataces y los arreadores, dos los diablos rasos. Bailan más de noventa altares en tres días, honran a sus muertos en el cementerio el jueves por la mañana y bailan de espaldas delante de la procesión del Santísimo. Dicen que nacieron cuando un cura sin creyentes para sacar la procesión dijo que, si no había creyentes, vinieran los diablos; otros cuentan que fue una promesa por la lluvia, en la sequía de 1740. Los viejos de la cofradía cuentan las máscaras al guardarlas, y dicen que hay años en que sobra una.
    ]),
  ),
)[
  Al sur de Caracas, del otro lado de las montañas, el río Tuy corre por un valle de pueblos que se han vuelto ciudades dormitorio: Charallave, Cúa, Ocumare, Santa Teresa, Santa Lucía, Yare. El municipio Paz Castillo, el de Santa Lucía, pasó de cuarenta y siete mil quinientos habitantes en 1990 a más de ciento treinta mil en 2007. Desde octubre de 2006, el tren del Tuy lleva en media hora de La Rinconada, en Caracas, a Charallave y a Cúa, un viaje que por carretera toma más de una hora; Ocumare, Santa Teresa, Santa Lucía y Yare se quedaron sin estación. A los urbanismos de Santa Teresa y Santa Lucía, a unos cuarenta y cinco minutos de la capital, llegaron después de 1999 cientos de familias de Vargas (ver «Carmen de Uria»), y muchas se volvieron a la costa porque aquí no había trabajo.

  #art-bottom("valles-del-tuy-tren", focus: (0.5, 0.5))

  Los pueblos del Tuy son viejos. Charallave se fundó en 1681, Cúa en 1690, después de que un terremoto destruyera su primer sitio, y otro terremoto, en 1878, tuvo su centro en Cúa. En Ocumare, en febrero de 1814, las partidas de Rosete, del bando de Boves, mataron a unas trescientas personas. La iglesia de Santa Lucía, con su retablo barroco, le pareció al obispo Martí, en 1784, la más hermosa del valle, y en Santa Teresa quedan las ruinas del ingenio de Mopia.

  En 2010 el Tuy es también el patio de atrás de Caracas: a La Bonanza va la basura de la capital, y cerca de Yare están los embalses de Lagartijo y Quebrada Seca y la cárcel de Yare, donde estuvieron presos de 1992 a 1994 los oficiales del golpe de febrero, hasta que Rafael Caldera los sobreseyó, y donde el 9 de marzo de 2010 los enfrentamientos entre presos dejan varios muertos. Y en Yare, el 2 y el 3 de junio, bailan los Diablos Danzantes.
]

#site(
  name: [La Colonia Tovar],
  slug: "colonia-tovar",
  zone: "periferia",
  parish: [Municipio Tovar, estado Aragua],
  kind: [El pueblo de los colonos de Baden, en lo alto de la cordillera],
  coords: (10.40866, -67.28369),
  pin: "town",
  accursed: [
    En la Colonia no vive ninguna Familia. Lo que hay arriba es la neblina: casi todas las tardes sube desde los valles y tapa el pueblo, y en el bosque de encima, donde se acaban los sembradíos, a veces no se va. Allí la montaña linda con el Afuera, y por esa frontera se cuelan cosas que no tienen nombre ni en español ni en el alemán de Baden. También suben, de vez en cuando, los Malditos que huyen de Caracas: un fin de semana entre los turistas es un buen escondite para el que debe algo en el valle.

    Hasta que llegó la carretera asfaltada, en una cabaña del bosque, encima del pueblo, vivió una señora de Caracas que bajaba poco y no hablaba con nadie. Con la carretera llegaron los turistas, y ella se mudó a la montaña de El Volcán (ver «El Volcán y los caseríos»). Los viejos de la Colonia todavía se acuerdan de la señora de Caracas, la que subía al bosque cuando bajaba la neblina. Era la abuela Saturnina, y la cabaña sigue allí (ver «La cabaña de la neblina»).
  ],
  hooks: (
    [El 8 de abril, en el desfile de carrozas por los ciento sesenta y siete años de la Colonia, la neblina baja antes de tiempo y tapa la calle. Entre los turistas va un Maldito que huyó de Caracas hace un mes, con el nombre en la lista de El Ajuste (ver «El Ajuste»). Franklin Paredes subió a buscarlo, y el que huye está dispuesto a esconderse detrás de cualquiera, hasta de la reina del desfile; a los personajes les debe un favor, o se lo van a deber ellos.],
    [En enero, una familia de Caracas compró un terreno en el bosque, encima del pueblo, para hacerse una casa de fin de semana. Desde que empezaron a desmontar pasan cosas: los obreros encuentran cada mañana, en lo que desmontaron la víspera, matas que ya les llegan a la rodilla, el perro volvió una mañana sin un rasguño y con barro de tres días, y la hija menor dibuja una cabaña que nunca ha visto. El terreno linda con la cabaña de la neblina, y la liminalidad no se queda detrás de la cerca: todo lo de alrededor está cambiando. La familia quiere estrenar la casa el 11 de noviembre, día de San Martín; el que les vendió el terreno no contesta el teléfono; y El Ajuste no quiere vecinos.],
  ),
  examples: (
    (name: [La iglesia de San Martín de Tours], coords: (10.40728, -67.28634), pin: "church", body: [
      La primera iglesia de la Colonia, de adobe y techo de palma, se consagró a San Martín de Tours el 28 de agosto de 1843; la de piedra se levantó en 1862. La imagen del santo, dicen, vino de Baden, y la iglesia de hoy copia la de Endingen, el pueblo de donde salieron los colonos. A su lado se pone los fines de semana el mercado, y cada 11 de noviembre la feria de San Martín. Los viejos del pueblo dicen que, las noches en que la neblina no se levanta, la campana suena una vez sola, y que esa noche nadie debe subir al bosque.
    ]),
    (name: [El cementerio], coords: (10.39490, -67.27949), pin: "occult", body: [
      En el camino a Capachalito está el cementerio de la Colonia, donde están enterrados los colonos, sus descendientes y varios de los naturalistas y pintores que vivieron en el pueblo en el siglo XIX. Los que se quedan en la Colonia hasta tarde cuentan que, cuando baja la neblina, detrás del cementerio aparece un camino que no sale en ningún mapa y sube hacia el bosque.
    ]),
  ),
)[
  La Colonia Tovar está en lo alto de la Cordillera de la Costa, ya en el estado Aragua, y se llega desde Caracas por la carretera de El Junquito (ver «El Junquito»), que cruza el Distrito Capital, Miranda y Vargas antes de llegar. Es un pueblo de chalets con techos de dos aguas entre sembradíos de fresas, duraznos y flores, con una temperatura media de diecisiete grados, neblina al amanecer y al atardecer, y noches de menos de diez grados. En 2010 tiene unas catorce mil personas y vive del turismo: los fines de semana suben familias de Caracas, Maracay y Valencia a comer salchichas y torta selva negra, a tomar cerveza y a comprar fresas con crema.

  La fundaron alemanes de Baden. En 1840, el gobierno de José Antonio Páez quiso traer agricultores europeos, Agustín Codazzi organizó la empresa y Manuel Felipe Tovar donó la tierra. Los colonos se reclutaron en Endingen, en el Kaiserstuhl, y salieron de Le Havre el 19 de enero de 1843 en la fragata francesa _Clémence_: la viruela mató a catorce a bordo, hubo tormentas y un incendio, y pasaron cuarentena en La Guaira y en Choroní. El 8 de abril de 1843, ciento doce días después de salir de su pueblo, llegaron a la montaña y encontraron dos ranchos de palma, uno para las mujeres y los niños y otro para los hombres; muchas mujeres se echaron a llorar. Durante un siglo la Colonia vivió casi aislada: estaba prohibido casarse fuera de ella, se hablaba el alemán de Baden y, en los años cincuenta, muchas mujeres todavía no hablaban español. En 1940 el español se volvió el único idioma oficial y se permitió casarse con gente de afuera; el primer jeep llegó en 1948, la electricidad en 1961 y la carretera asfaltada a Caracas en 1963.

  El pueblo celebra su fundación cada 8 de abril, con desfile de carrozas y reina; en carnaval salen los Jokili, unos bufones con máscaras de madera tallada que golpean a los curiosos con una vejiga de cerdo amarrada a un palo; en octubre hay fiesta de la cerveza, y el 11 de noviembre, la feria de San Martín. Los Malditos de Caracas suben poco, y casi siempre huyendo.
]

// La periferia ends on a left page (2026-12-11: the page references made the book shorter), and the next chapter's
// opener needs one: a full-page photo fills the right page between them, which would otherwise be blank. The page
// break first, or the float lands on the zone's last page.
#book-only(pagebreak(weak: true))
#art-page("colonia-tovar-neblina", focus: (0.5, 0.5))[]
