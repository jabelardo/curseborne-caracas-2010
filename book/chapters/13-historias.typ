// Capítulo seis: Historias. Written by Claude for Jose's review (2026-12-06); not approved yet.
// The plan's last chapter (§5 item 8), in the sizes the Core's «Diseñar Historias» names (semillas, ganchos, pistas
// de historia, historias): the Recorrido already gives every place its ganchos; this chapter adds three d10 tables
// read together for a quick story seed (what happens, what complicates it, where), five longer stories (the Core's
// «pistas de historia»), each tying hooks the Recorrido already has into scenes, with who may be behind it and
// several endings, a sidebar with three readings of chapter three's broken truces (that chapter leaves the culprit
// open, and so does this one), and a calendar of the Recorrido's dated hooks. No new rules, no «LR pág.». Chapter
// six since «Territorios» went in before «Personas y amenazas» (Jose, 2026-12-06).
#import "../template.typ": *

#chapter-opener(
  number: [Capítulo seis],
  title: [Historias],
  theme: "blue",
  art: "silla-cruz-de-los-palmeros-noche",
  focus: (0.6, 0.5),
  fiction: [
    En este velorio nadie entra \
    con las manos vacías. \
    Unos traen ron, otros traen flores, \
    y todos traen una historia. \
    Cuénteme una que yo no sepa: \
    la del muerto que cruzó el puente tres veces, \
    la de las velas negras en el altar de Ismael, \
    la de las palmas que este año no bajaron. \
    Y no me diga cómo termina. \
    En Caracas las historias no terminan: \
    pasan de mano en mano, \
    como el café en los velorios.
  ],
)

= Historias

Cada lugar del Recorrido trae sus ganchos: dos o tres ideas de historia, con sus Malditos, lo que quieren y para cuándo. Este capítulo trae lo demás. Primero, tres tablas para sacar una semilla de historia en un minuto, cuando los jugadores se van por donde nadie los esperaba. Después, cinco historias largas, de las que el Libro de Reglas llama pistas de historia: cada una enlaza ganchos de varios lugares en una trama de varias escenas, con sus fechas en 2010, quién puede estar detrás y más de un final. Luego, tres maneras de leer las treguas rotas. Y al final, un calendario reúne, mes por mes, los ganchos del libro que tienen fecha.

Nada de esto es obligatorio. Las historias largas se pueden jugar enteras, por pedazos o mezcladas, y ninguna necesita a las otras. Pero comparten ciudad y año, y en Caracas todo termina tocándose: cuando dos historias se cruzan, el texto lo dice. Las escenas son sugerencias, no un camino. Los personajes pueden saltarse la mitad y llegar al final por otro lado, o no llegar, y la ciudad seguirá su curso sin ellos.

== Semillas de historia

Cuando hace falta una historia ya, tira un dado de diez en la tabla «Lo que pasa» y otro en «Lo que lo complica». Si hace falta saber dónde, tira un tercero. Lo demás lo pone la mesa: quién está metido, qué quiere y para cuándo. Dos preguntas ayudan a empezar: a cuál de los mayores de la ciudad le importa lo que pasa (ver «Los mayores de la ciudad»), y a cuál de los personajes le toca de cerca.

#roll-table([Lo que pasa],
  [Se va la luz en todo el sector. Cuando vuelve, alguien que estaba en el cuarto ya no está, o hay alguien que no estaba.],
  [Llega el agua después de tres días, turbia y con olor a quebrada, y todos los que se bañaron con ella sueñan lo mismo esa noche.],
  [Un muerto llega a la morgue de Bello Monte con la cédula de otro, y esa misma noche alguien viene a reclamarlo.],
  [Expropian un edificio, una hacienda o un negocio, y con los dueños se van los papeles, las promesas y los tratos que protegían el lugar.],
  [Alguien que se fue a Miami, a Madrid o a Panamá vuelve sin avisar y sin maleta, y no dice por qué volvió.],
  [Un video grabado con un celular pasa de BlackBerry en BlackBerry. En él se ve algo que no debía verse, y se reconoce la esquina.],
  [Una señora del barrio le prometió algo a un muerto a cambio de la vida de su hijo, y no pagó. Lo que viene a cobrar no distingue entre ella y sus vecinos.],
  [Secuestran a la persona equivocada: un Maldito, o el mortal preferido de un mayor. Los secuestradores todavía no saben lo que tienen.],
  [Una obra abre lo que estaba cerrado: una pared del centro, un túnel, un sótano, una tumba vieja.],
  [Una fiesta junta a gente que no debía encontrarse: una fiesta de cuadra, un bautizo, un velorio, un Caracas-Magallanes.],
)

#roll-table([Lo que lo complica],
  [Una Familia ya lo reclamó como suyo, y no quiere que nadie la ayude.],
  [Hay un policía metido, y nadie sabe para quién trabaja.],
  [Uno de los mayores de la ciudad lo quiere para sí.],
  [En el medio está alguien a quien uno de los personajes quiere.],
  [Pasa en territorio neutral (ver «Territorio neutral»), o en la loma de alguien que no quiere a los personajes allí.],
  [Hay una cámara: un periodista, un programa de televisión, un muchacho con un teléfono.],
  [Hay un plazo: el lunes llegan las máquinas, el viernes se vence la deuda, el domingo hay elecciones.],
  [Es una trampa, y los personajes son el cebo.],
  [El que pide ayuda miente, o dice la verdad a medias.],
  [Nadie lo hizo. Es el lugar, que se despertó, o la ciudad, que está cambiando sus reglas.],
)

#roll-table([Dónde],
  [El Centro.],
  [El Oeste.],
  [El Sur.],
  [El Este.],
  [Los Cerros.],
  [El Ávila.],
  [El Litoral.],
  [La periferia.],
  [Donde viven los personajes, o alguien que les importa.],
  [En dos sitios a la vez: tira dos veces, y algo une los dos lugares.],
)

#sidebar(title: [Un ejemplo])[
  Sale un 5, un 9 y un 4. En Los Palos Grandes, una muchacha que se fue a Madrid hace un año aparece una noche en la puerta de su mamá, sin maleta y sin pasaporte. Dice que llegó por Maiquetía, pero en Maiquetía nadie la vio pasar, y La Red, que lo ve todo, quiere saber cómo (ver «Los Malditos del Litoral»). La mamá busca a los personajes porque, dice, su hija ya no es su hija.

  Miente a medias. La muchacha es su hija, y la mamá sabe muy bien por qué volvió así: para que a la muchacha le dieran la visa, la mamá le prometió algo a un muerto, y no se lo pagó.
]

== Historias largas

Cada historia empieza en un gancho del Recorrido, y se puede entrar por cualquiera de los otros. Las fechas son las de 2010 (ver «2010, mes a mes»), pero se pueden mover.

=== Las velas negras

Desde enero, alguien deja cada noche en el altar de Ismael, en el Cementerio General del Sur, una vela negra con un nombre rayado con un clavo, y a la semana el dueño de ese nombre aparece en la morgue de Bello Monte. Los primeros en notarlo fueron los devotos que limpian el altar, y son también los más ofendidos: alguien está usando a su santo para matar, y en el barrio ya hay quien le tiene miedo a Ismael. Doña Chela jura que no es ella (ver «Doña Chela»). Los Zeds tienen más trabajo que nunca, y no quieren que nadie lo detenga.

#field([Cuándo], [De enero a marzo. La historia empieza la noche en que aparece una vela con el nombre de una niña del barrio El Cementerio.])

#field([Dónde], [El altar de Ismael (ver «El Cementerio General del Sur»), las tiendas esotéricas de la vieja Calle Real, la morgue (ver «La morgue de Bello Monte») y, al final, el Ávila.])

#bullets(
  [*La vela.* Esta noche hay una vela nueva, y el nombre es el de Yeraldine, una niña de nueve años del barrio El Cementerio. Quedan siete días. La niña no sabe nada; su abuela sí, porque los devotos le avisaron, y ya no la deja salir.],
  [*La Calle Real.* Las velas están hechas a mano, con una cera que huele a tierra de cementerio. En las tiendas esotéricas de la vieja Calle Real nadie las vende, pero los dueños saben quién compró qué, y uno sabe quién compra esa cera. Cobra por decirlo.],
  [*La morgue.* En Bello Monte, cada muerto de las velas tiene su expediente, y los Zeds los guardan todos. Lo que los une depende de quién esté detrás. Los Zeds no lo dicen gratis: quieren que los personajes les hagan un trabajo, o que dejen de hacer preguntas.],
  [*La séptima noche.* El último día, lo que viene por la niña viene de verdad. Los personajes pueden estar en su casa, en el altar o donde está el que enciende las velas, pero no en los tres sitios a la vez.],
)

#field([Quién está detrás], [Una de estas tres respuestas, o la que prefiera el Guía Narrativo.])

#bullets(
  [*Un brujo que no es un fraude.* Casi todos los brujos de la Calle Real engañan (ver «Brujos»). Este descubrió que, este año, en el altar de Ismael los trabajos funcionan, y vende muertes en dólares. Los muertos solo tienen en común a alguien que los odiaba lo bastante para pagar. Los Zeds lo saben y lo protegen. Doña Chela todavía no lo sabe, y cuando lo sepa, le cobrará a su manera.],
  [*Un Maldito que caza a escondidas.* Un Hambriento caza en el sur sin permiso de nadie, y deja las velas para que la culpa caiga sobre doña Chela. La semana le sirve para estudiar a su presa. Los muertos tienen algo en común que él quiere borrar: todos estuvieron la misma noche en el mismo sitio, y vieron lo que no debían.],
  [*Nadie mata: alguien avisa.* Las velas las deja un viejo sepulturero, un Guardián que lleva treinta años muerto y que ve a quién le toca. No puede tocar a los vivos, y deja el nombre en el altar para que alguien lo impida. Los muertos iban a morir de todos modos, de un tiro, de un atraco o de una bala perdida: es la ciudad la que los mata. Si la niña se salva, será la primera vez.],
)

#field([Cómo puede terminar], [Si la niña llega viva al octavo día, el barrio vuelve a confiar en Ismael, y los devotos no lo olvidan: en el sur, los personajes tienen amigos. Si no llega, las velas siguen, y el que las enciende ya sabe quiénes son los personajes.])

Las velas que don Ceferino encontró junto a los incendios del 3 de marzo son de la misma cera, aunque no llevan nombre (ver «El año sin palmas»). Si el Guía Narrativo quiere unir las dos historias, el que compró esa cera en la Calle Real es el mismo, o se la vendió a quien prendió el Ávila.

=== El año sin palmas

Desde hace más de dos siglos, los palmeros de Chacao suben al Ávila antes del Domingo de Ramos y bajan con las palmas que se bendicen en la iglesia de San José. Don Ceferino Ortega, de la Vid Rota, dice que esas palmas mantienen arriba lo que la epidemia del siglo XVIII dejó en la montaña (ver «Los Malditos del Ávila»). En 2010 el Ávila arde como nunca, el parque se cierra, y las palmas no bajan.

#field([Cuándo], [Del 3 de marzo al 4 de abril, Domingo de Resurrección. Lo que no se resuelva entonces vuelve con las lluvias de noviembre.])

#field([Dónde], [La montaña en llamas sobre Sabas Nieves (ver «Sabas Nieves»), la Silla (ver «La Silla de Caracas»), Los Venados (ver «Los Venados») y el casco de Chacao (ver «Chacao»).])

#bullets(
  [*Los cuatro fuegos.* El 3 de marzo arden a la vez cuatro puntos de la montaña, y junto a cada uno hay una vela negra y un cogollo de palma quemado. Don Ceferino sospecha de Abdón Rondón, el Custodio de Los Venados, y Abdón dice que el que deja velas quiere que lo vean. Los dos tienen razón en algo.],
  [*Los muchachos de la Silla.* El sábado 20, un grupo de muchachos sube a acampar en la Silla, y el domingo el incendio de Sebucán les corta la bajada. Nadie más va a subir por ellos. Cuando los encuentran, cuentan que en la noche vieron bajar por la ladera, entre el humo, una fila de gente descalza.],
  [*El parque cerrado.* El 25 el gobierno cierra el parque, y desde entonces la Guardia detiene a cualquiera que esté adentro. Subir ahora es volverse sospechoso de todo.],
  [*Domingo de Ramos.* El 28, en la iglesia de San José, aparecen cientos de cogollos del Ávila que nadie trajo, y en el casco dicen que los bajaron los palmeros muertos. Esa misma semana hay dengue en cada cuadra del casco, y las huellas de pies descalzos que suben de la quebrada entran en la iglesia. Z.E.D. & Colleagues quiere saber cómo bajaron unos muertos sin pasar por su morgue, y quiere hablar con ellos antes que nadie.],
  [*La subida.* Don Ceferino quiere subir a cortar las palmas de verdad antes del Domingo de Resurrección, con el parque cerrado y la montaña ardiendo, y el fuego es lo único que de verdad le puede hacer daño (ver «Don Ceferino Ortega»). No puede subir solo. Arriba, junto a la Cruz de los Palmeros, se ve la ciudad entera, y lo que espera en la montaña también la ve.],
)

#field([Quién prendió los fuegos], [Abdón, que cada año quema las laderas que cree que deben arder, y esta vez alguien aprovechó su fuego para dejar las velas; el que compra cera negra en la Calle Real (ver «Las velas negras»); o alguien que quiere ver qué duerme debajo de la Silla y no tiene paciencia para esperar a que despierte solo.])

#field([Cómo puede terminar], [Si las palmas buenas llegan a San José antes del 4 de abril, las huellas se detienen, los palmeros muertos vuelven a la montaña y don Ceferino queda en deuda con los personajes, que es mucho decir. Si no llegan, lo que bajó se queda en el casco, el dengue no se va, y en noviembre, cuando las lluvias bajen por las quebradas del valle, bajará algo más con ellas.])

=== El cuaderno del alemán

Gottfried Knoche, el médico alemán que embalsamaba a los muertos en su hacienda sobre La Guaira, se llevó su fórmula a la tumba en 1901. En 2010, unos Hydes encuentran en las ruinas del laboratorio una libreta con anotaciones en alemán que podría ser esa fórmula. Don Severo Iturriza la quiere y ofrece una fortuna, y los Hydes discuten si venderla o probarla en alguien. Uno de ellos decide venderla, y sube con ella a una reunión en el Hotel Humboldt. A la mañana siguiente está en el fondo de la piscina vacía, muerto y cubierto de escarcha, y la libreta no aparece.

#field([Cuándo], [En cualquier momento del año. Los Hydes dan treinta días de plazo para que les entreguen un culpable, y en un mes empiezan a «restaurar» las ruinas de la hacienda.])

#field([Dónde], [El Hotel Humboldt (ver «El Hotel Humboldt»), la hacienda y su mausoleo (ver «La Hacienda Buena Vista»), Galipán (ver «Galipán») y el piso cuarenta de Parque Central (ver «Parque Central»).])

#bullets(
  [*La piscina.* Víctor Moreno, el Guardián que cuida el hotel, busca a los personajes porque no estaban en la reunión y no le deben nada a nadie. En la cumbre no se agrede, y sin embargo alguien mató. Víctor cree que lo que mató al Hyde no subió por el teleférico ni por la carretera, sino desde abajo, por dentro de la montaña.],
  [*La hacienda.* Los Hydes que quedan esperan en las ruinas, divididos y armados. En el mausoleo hay cuerpos recién embalsamados que no estaban hace un mes: alguien roba muertos del cementerio de La Guaira y los sube de noche. Los Zeds quieren saber quién; unos Cultistas creen que Knoche va a volver.],
  [*La bóveda de Galipán.* En marzo, un aguacero dejó al aire, debajo de una casa de San José, una bóveda de piedra. Los Hydes dicen que es un segundo laboratorio de Knoche; doña Candelaria Abreu dice que es más vieja que él. En Galipán, las noches de lluvia, se oyen las mulas de Knoche.],
  [*Don Severo.* El mayor de los Ascetas no pregunta quién mató al Hyde. Pregunta quién tiene la libreta, y paga bien por la respuesta. No la quiere para leerla: quiere beberse lo que sabe el que la leyó, para que después nadie más lo sepa.],
)

#field([Quién está detrás], [Una de estas tres respuestas, o la que prefiera el Guía Narrativo.])

#bullets(
  [*Los otros Hydes.* Los que no querían vender. Uno de ellos probó la fórmula en sí mismo antes de que el otro se llevara la libreta, y desde entonces está frío por dentro. Lo que le pasó al vendedor fue un abrazo.],
  [*La gente de don Severo.* Alguien que quería quedar bien con él y no supo esperar. Don Severo no lo mandó y no lo va a proteger, pero tampoco va a devolver la libreta.],
  [*Lo que dejó Knoche.* Los cuerpos del mausoleo caminan por dentro de la montaña, como cree Víctor, y vinieron por lo que es suyo. Alguien los está preparando para algo, y no es Knoche: es el que roba los muertos de La Guaira.],
)

#field([Cómo puede terminar], [Si los Hydes reciben un culpable antes de que se cumpla el plazo, los del Litoral vuelven a subir a la cumbre y la tregua del Humboldt se remienda. Si no, dejan de subir, y la cumbre deja de ser de todos (ver «Las treguas rotas»). La libreta puede terminar en manos de don Severo, quemada o de vuelta en el laboratorio antes de que lleguen los restauradores.])

=== El contenedor

En el patio del puerto de La Guaira hay un contenedor que doña Nieves Brito, de la Progenie de Vodník, no deja tocar a nadie. Lo que viene adentro lo trajo la Progenie desde muy lejos, por mar; lo encargaron los Herederos, y lo quieren ya. Los Guardianes juran que lo que viene adentro es una persona. Y el gobierno acaba de anunciar que en un mes revisará todos los contenedores abandonados del patio.

#field([Cuándo], [Cualquier mes, mejor en la segunda mitad del año. El plazo es la revisión del gobierno.])

#field([Dónde], [El puerto (ver «El puerto de La Guaira»), la morgue (ver «La morgue de Bello Monte») y la punta este de la costa (ver «Los extremos de la costa»).])

#bullets(
  [*El ahogado.* Un estibador aparece ahogado en el muelle con la boca llena de isópodos, unos bichos de las profundidades que parecen cochinillas del tamaño de una mano. Los Brito dicen que no fueron ellos. Los Zeds se llevaron el cuerpo antes de que lo viera la policía, y el que quiera hacerlo hablar tendrá que negociar con la firma.],
  [*El patio.* De noche, entre las pilas de contenedores, el número es lo de menos: el de doña Nieves está frío al tacto aunque el sol le haya dado todo el día, y por dentro, a veces, alguien canta.],
  [*Los compradores.* Los Herederos pagan en dólares y no hacen preguntas, pero tienen prisa. Los Guardianes no tienen dólares, pero creen tener la razón. Doña Nieves escucha a los dos y no le promete nada a nadie.],
  [*Los otros.* Hay al menos tres contenedores en el patio que nadie puede permitir que se abran, y el de doña Nieves es solo uno. Otro guarda los dólares de una empresa de maletín, y otro, algo que la corte de Madre Ilona espera desde Hungría. Si los funcionarios abren uno, abrirán los demás.],
)

#field([Qué hay adentro], [Una de estas tres respuestas, o la que prefiera el Guía Narrativo.])

#bullets(
  [*Una persona.* Un marinero que se ahogó hace un siglo en un mar muy lejano, y cuyo fantasma la Progenie pescó en una botella. Los Herederos lo quieren de criado; los Guardianes, para dejarlo ir. Él solo quiere volver a ver tierra.],
  [*Algo que aprendió a hablar como una persona.* Lo que viene en el contenedor sube del fondo del mar, y los isópodos son suyos. El estibador abrió la puerta por curiosidad.],
  [*Nada.* El contenedor es un señuelo. Lo que la Progenie trajo entró por la otra punta de la costa, en el peñero de Nerio Malavé, y doña Nieves quiere que todos los ojos de Caracas miren el puerto.],
)

#field([Cómo puede terminar], [Si el contenedor llega a los Herederos, los Guardianes no lo perdonan. Si se abre antes de tiempo, lo que haya adentro sale al puerto, y doña Nieves se acuerda de quién lo abrió. Si nadie hace nada, el día de la revisión lo abren unos funcionarios delante de una cámara de televisión, y Caracas entera tiene una historia nueva.])

=== El velorio

En noviembre se disolvió don Eleazar Tovar, un Sombra que llevaba en Caracas desde los tiempos de Gómez y al que todos llamaban el Coronel, aunque nunca fue militar. Misia Eloína prepara el velorio más grande del año en la funeraria de La Florida (ver «Chacaíto y La Florida»). Para entrar hace falta una historia, y la que todos quieren contar es la misma: quién lo disolvió. Corren tres versiones, y cada una acusa a una Familia distinta. El velorio es el sábado, y la Familia que salga peor parada de esa noche no lo va a olvidar.

#field([Cuándo], [Un sábado de noviembre, con lluvia, de la noche al amanecer.])

#field([Dónde], [La funeraria de La Florida. Antes, donde los personajes vayan a buscar su historia.])

#bullets(
  [*La historia de la puerta.* Cada personaje necesita una historia que valga la pena: un secreto propio, un arrepentimiento o algo que vio y no ha contado. Misia Eloína no olvida ninguna, y algún día la cobrará o la devolverá (ver «Misia Eloína»).],
  [*El salón grande.* Humo de cigarrillo, ron añejo, café negro y un ataúd vacío, porque de un Sombra disuelto no queda cuerpo. Están todos: las Sombras, los Iscariotes, los Gaki, dos Guardianes que llegaron tarde y Malditos de toda la ciudad que vinieron a mirar.],
  [*Medianoche.* Las tres versiones se cuentan una tras otra. Entre una y otra se cuentan otras cosas, y aquí los personajes pueden enterarse de lo que pasa en las demás historias de este capítulo: quién compra cera negra, qué hay en el contenedor, dónde está la libreta del alemán. Misia Eloína lo sabe todo, y no regala nada.],
  [*El amanecer.* Antes de que salga el sol, Misia Eloína dice cuál historia fue la mejor contada, y en la Caracas de los Malditos eso vale como una sentencia. Lo que los personajes cuenten esa noche puede inclinar la balanza.],
)

#field([Las tres versiones], [Cada una la cuenta alguien que la cree.])

#bullets(
  [*Los Iscariotes.* El Coronel buscaba para las Sombras la tristeza más vieja del país, la que se escapó del Panteón la noche de la exhumación (ver «El Panteón Nacional»). Los Iscariotes creen que lo que salió es el espíritu de la Independencia, y no iban a dejar que nadie lo volviera a encerrar.],
  [*Los Gaki.* El Coronel sabía demasiado, y los Gaki recogen a los muertos que saben cosas para sumarlos a su cosecha. Esa semana, alguien vio a uno de ellos salir de la casa del Coronel.],
  [*Los Guardianes.* El Coronel estaba cansado, y les pidió a los Guardianes que lo ayudaran a irse, como ayudan a los muertos que ya no quieren quedarse. Para las Sombras, que viven de la culpa, irse sin pagarla es un crimen.],
)

#field([Lo que pasó de verdad], [Lo decide el Guía Narrativo. Puede que las tres versiones sean ciertas a medias: el Coronel encontró la tristeza que buscaba y le pesó demasiado; los Iscariotes lo amenazaron por eso; les pidió a los Guardianes que lo ayudaran a irse, y los Gaki se llevaron lo que quedó.])

#field([Cómo puede terminar], [Si la culpa cae sobre los Iscariotes, ellos y las Sombras se disputan el Panteón hasta fin de año. Si cae sobre los Gaki, los cazan por toda la ciudad, y los Gaki tienen amigos. Si cae sobre los Guardianes, los muertos de Caracas se quedan sin quien los ayude a irse, justo antes de las lluvias de diciembre. Y si alguien cuenta lo que pasó de verdad, nadie sale bien parado, y Misia Eloína les queda debiendo una historia a los personajes.])

#sidebar(title: [Las treguas rotas])[
  Las tres grandes treguas de la ciudad han amanecido rotas en 2010 (ver «Territorio neutral»): en febrero, un Hambriento destruido frente a la Catedral, con las manos llenas de oro; una mañana, un Hyde congelado en la piscina del Humboldt; y la noche del 22 de octubre, alguien que cazó dentro de la Ciudad Universitaria. Este libro no dice quién lo hizo. Hay tres maneras de leerlo.

  *Tres historias.* Cada tregua se rompió por su lado, y cada una tiene sus sospechosos: los de la plaza (ver «La plaza Bolívar»), los del Humboldt (ver «El cuaderno del alemán») y los de la Central (ver «La Ciudad Universitaria»). Que pasaran el mismo año es casualidad, o la manera de ser de 2010.

  *Una mano.* Alguien quiere una Caracas sin territorio neutral, donde todo tenga dueño y nadie pueda sentarse a hablar. Puede ser un recién llegado que entró por Maiquetía sin que nadie lo supiera, una Familia que gana más con la guerra que con la paz o uno de los mayores, cansado de compartir. Si es así, todavía le quedan dos lugares: la quinta de la señora Amparo Núñez y los velorios de Misia Eloína (ver «El velorio»). El Remanso no le sirve: una fisura no se rompe.

  *La ciudad.* Nadie rompió nada. Las treguas aguantaron porque la ciudad las quería, y este año la ciudad está cambiando: se abrió el ataúd del Libertador, las palmas no bajaron, los papeles ya no valen. Entonces no hay culpable que entregar, pero sí algo que hacer: una tregua nueva, hecha por los que todavía creen que hace falta. Puede que los personajes sean los primeros.
]

== Un año de historias

Muchos ganchos del Recorrido tienen fecha. Aquí están mes por mes, para el Guía Narrativo que quiere jugar el año entero o necesita saber qué pasa en la ciudad mientras los personajes andan en lo suyo. Al final de cada línea, en cursiva, el lugar o la historia donde se cuenta el gancho.

#calendar-month([Enero],
  ([Desde enero], [Las velas negras en el altar de Ismael. #see[El Cementerio General del Sur]]),
  ([], [El último tren de Cúa, que se detiene en el túnel. #see[Coche y La Rinconada]]),
  ([14], [El concierto en la Quinta de Anauco. #see[San Bernardino]]),
  ([27], [El tiroteo de La Planta. #see[El Paraíso]]),
  ([Último domingo], [La exposición de Bárbaro Rivas. #see[El casco de Petare]]),
  ([En el mes], [Las cajas de seguridad de un banco intervenido. #see[El Rosal]]),
)

#calendar-month([Febrero],
  ([10], [De noche, la caja del primo Celestino. #see[El Camino de los Españoles]]),
  ([14], [Domingo de Carnaval: los dos que no bajaron del teleférico. #see[El Teleférico]]),
  ([17], [El Entierro de la Sardina. #see[Naiguatá]]),
  ([23], [Se sella La Francia. #see[El edificio La Francia]]),
  ([27], [El aniversario del Caracazo. #see[El Cementerio General del Sur], #see[Guarenas y Guatire]]),
  ([Una madrugada], [El Hambriento de las manos de oro. #see[La plaza Bolívar]]),
)

#calendar-month([Marzo],
  ([3], [Los cuatro incendios del Ávila. #see[Sabas Nieves]]),
  ([16], [Arde el Rectorado. #see[La Ciudad Universitaria]]),
  ([20], [Los muchachos de la Silla. #see[La Silla de Caracas]]),
  ([25], [Se cierra el parque del Ávila, hasta el 12 de abril.]),
  ([28], [Domingo de Ramos: las palmas que no bajaron. #see[Chacao]]),
  ([31], [Miércoles Santo: el Nazareno. #see[La basílica de Santa Teresa]]),
  ([En el mes], [Las cabinas paradas sobre el bosque. #see[El Teleférico]]),
  ([], [La bóveda de Galipán. #see[Galipán]]),
  ([], [El Archivista que murió sin herederos. #see[El Paraíso]]),
)

#calendar-month([Abril],
  ([2], [Viernes Santo: la procesión del Calvario. #see[El Calvario]]),
  ([4], [Domingo de Resurrección: el plazo de don Ceferino. #see[Chacao]]),
  ([8], [El desfile de la Colonia. #see[La Colonia Tovar]]),
  ([16], [El aniversario de Crespo. #see[El Calvario], #see[Altagracia]]),
  ([19], [El Bicentenario. #see[La plaza Bolívar], #see[Los Próceres y Fuerte Tiuna]]),
)

#calendar-month([Mayo],
  ([Hasta el 15], [Los venadores de San Isidro. #see[Galipán]]),
  ([Mediados], [Se cierra el mercado de permuta, y el dólar de la calle pasa de ocho. #see[El dólar]]),
  ([En el mes], [Las lluvias llenan los embalses.]),
)

#calendar-month([Junio],
  ([2–3], [Los Diablos de Yare. #see[Los Valles del Tuy]]),
  ([Del 16 al 23], [Los tambores de San Juan. #see[Naiguatá]]),
  ([29], [San Pedro: la parranda que se detiene frente a la zanja. #see[Guarenas y Guatire]]),
  ([En el mes], [La luz sobre la Silla. #see[La Silla de Caracas]]),
  ([], [El nido de la Torre Polar. #see[Plaza Venezuela y Sabana Grande]]),
  ([], [Los dólares que se vuelven periódico. #see[El Rosal]]),
)

#calendar-month([Julio],
  ([15–16], [De noche, se abre el ataúd del Libertador. #see[El Panteón Nacional]]),
  ([24], [La bandera del sarcófago. #see[El Panteón Nacional]]),
  ([27], [El atraco del Hospital Universitario. #see[La Ciudad Universitaria]]),
  ([En el mes], [El estudiante que desapareció en la semana de exámenes. #see[La UCAB y La Vega]]),
  ([], [La cabina vieja sobre Macuto. #see[El Teleférico]]),
  ([], [Las citas en el mirador. #see[El Tamanaco y Valle Arriba]]),
)

#calendar-month([Agosto],
  ([13], [La foto de la morgue en el periódico.]),
  ([En el mes], [La fotógrafa en la cámara fría. #see[La morgue de Bello Monte]]),
  ([], [La neblina que no se levanta. #see[El Junquito]]),
  ([], [La estrella del Planetario. #see[El Parque del Este y La Carlota]]),
  ([], [Lo que se agacha en el obelisco. #see[Altamira y La Castellana]]),
  ([], [El muchacho de los tres tiros. #see[El Pérez Carreño]]),
)

#calendar-month([Septiembre],
  ([Primer lunes], [Las máquinas llegan a la quinta Mi Retiro. #see[El Paraíso]]),
  ([26], [Las elecciones parlamentarias.]),
  ([29], [San Miguel: el Cristo sumergido. #see[Los extremos de la costa]]),
  ([En el mes], [La losa del espejo de agua. #see[Altamira y La Castellana]]),
)

#calendar-month([Octubre],
  ([7], [Las tablas de curucay. #see[Macarao]]),
  ([22], [El concierto de Tierra de Nadie. #see[La Ciudad Universitaria]]),
  ([26], [Los papelitos de José Gregorio. #see[La Candelaria]]),
  ([31], [La expropiación de la siderúrgica. #see[La Yaguara]]),
  ([], [La noche de televisión en el Humboldt. #see[El Hotel Humboldt]]),
  ([En el mes], [El carro sin placas del túnel. #see[Prados del Este y La Trinidad]]),
  ([], [Las obras de El Algodonal. #see[Antímano]]),
  ([], [Los derrumbes de Petare. #see[El casco de Petare], #see[Los barrios de Petare]]),
  ([], [El sicario que contrataron los Zeds. #see[La morgue de Bello Monte]]),
)

#calendar-month([Noviembre],
  ([8], [El inventario de los hornos. #see[La Yaguara]]),
  ([11], [La casa nueva de la Colonia. #see[La Colonia Tovar]]),
  ([27], [El aniversario del Retén. #see[Catia]]),
  ([28], [Se anuncia que veinticinco familias vivirán en Miraflores. #see[Altagracia]]),
  ([30], [La puerta de Ruiz Pineda. #see[Caricuao]]),
  ([Con las lluvias], [El agua en la Torre de David. #see[La Torre de David]]),
  ([], [Las casas de San Julián. #see[Macuto y Caraballeda]]),
  ([], [La turbina de El Encantado. #see[El Volcán y los caseríos]]),
  ([], [Galipán, cortado. #see[Galipán]]),
  ([], [Pacheco baja un mes antes de tiempo. #see[La Pastora]]),
  ([Un sábado], [El velorio del Coronel. #see[El velorio]]),
)

#calendar-month([Diciembre],
  ([1], [De noche, la otra cruz. #see[El pico Naiguatá]]),
  ([2], [El Sambil y el hotel de don Lisandro reciben a los damnificados. #see[La Candelaria], #see[Plaza Venezuela y Sabana Grande]]),
  ([15], [El acto en las ruinas. #see[Carmen de Uria]]),
  ([17], [La ley habilitante: el baúl de Fuerte Tiuna. #see[Los Próceres y Fuerte Tiuna]]),
  ([20], [La última cita en el mirador. #see[El Tamanaco y Valle Arriba]]),
  ([21], [El eclipse. #see[El Cafetal y Chuao]]),
  ([25], [Muere en Miami Carlos Andrés Pérez. #see[El Cementerio del Este]]),
  ([31], [Las salvas que nadie ha previsto. #see[El 23 de Enero]]),
  ([En el mes], [El piso sin equipar del hospital. #see[La Urbina, El Marqués y Macaracuay]]),
  ([], [La lista de la señora Rosalba. #see[La UCAB y La Vega]]),
  ([], [La curva de los autobuses. #see[La Bandera]]),
  ([], [La crecida del Anauco. #see[San Bernardino]]),
)
