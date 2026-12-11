// Capítulo cinco: Personas y amenazas. Written by Claude for Jose's review (2026-12-06); not approved yet.
// The people and the things a Guía Narrativo needs to play, after the Recorrido, in three parts.
// - «La gente de la ciudad»: the city's mundane people (the Core's own stat blocks as they look in Caracas, and three
//   new ones the Core lacks: kidnappers, bodyguards, grave robbers), a sidebar with a minimal block for helpful
//   mortals (3/2/1, as in Jose's adventures) and, as Jose asked (2026-12-06), each example's points and tags for when
//   it is a character's contact.
// - «Los mayores de la ciudad»: eight of chapter three's elders as Terrors, each built from the closest Core Accursed
//   adversary (Hambriento Parásito, Proscrito Apóstata, Muerto Soplón, Primordial Depredador, Hechicero Tirano) and
//   from what the Recorrido says of them. The abuela Saturnina has no block: her canon one (in «El lobo al que
//   alimentas») would give away the adventure.
// - «Leyendas y espantos»: the plan's folklore (§5 item 7), a part of this chapter and not one of its own (Jose,
//   2026-12-06). Seven espantos Caracas tells, as antagonists: three of old Caracas (the Carretón de la Trinidad, the
//   Enano de la Catedral, the Mula Maniá) with a sidebar of corners that keep a story (Ánimas, El Muerto, El Cují,
//   the stone showers); two that came down from the llano (the Sayona and the Silbón, the second tied to the Core's
//   Silbador Nocturno) with a sidebar of three more told without a block of their own; and two of today (La Mancha
//   Negra of the autopista as an espacio destrozado, and the Metro ghosts, on the Core's Espectros). Each tells the
//   legend as it is told, says where, gives the Malditos' versions without choosing one, the legend's own rules and
//   two hooks. Living religion stays out of the monster list (sidebar «Lo que no es un espanto»;
//   notes/style-guide.md rule 7). Sources and their strength: notes/research/folklore.md and dark-histories.md; the
//   Metro ghosts rest on one weak source.
// - «Los Venadores» (2026-12-08): the capital-V Venadores as antagonists, three in the city and rumours of the five
//   branches (see the comment over the section).
// Only Core qualities and dread powers are used; the «Especial» lines are new. «LR pág.» only for blocks and rules to
// look up. Chapter five since «Territorios» went in before it (Jose, 2026-12-06).
#import "../template.typ": *

#chapter-opener(
  number: [Capítulo cinco],
  title: [Personas y amenazas],
  theme: "teal",
  art: "centro-metro-fantasma",
  focus: (0.43, 0.5),
  fiction: [
    En Caracas todo se resuelve \
    con un contacto. \
    Un primo en la Metropolitana, \
    un pana en el ministerio, \
    una vecina que conoce a la enfermera, \
    una señora que lee el tabaco \
    y sabe quién se va a morir. \
    Pregunte por el señor de la esquina: \
    él conoce a alguien \
    que conoce a alguien. \
    Pero no pregunte de noche, \
    y nunca pregunte dos veces \
    por el mismo muerto.
  ],
)

= Personas y amenazas

Caracas está llena de gente, y casi toda es más peligrosa de lo que parece. Este capítulo reúne a la que un Guía Narrativo necesita tener a mano. Primero, la gente de la ciudad que se cruza con los Malditos sin saber lo que son: la que ya tiene ficha en el Libro de Reglas, contada a la manera de Caracas, y tres fichas nuevas para lo que el Libro de Reglas no trae. Después, ocho de los mayores de la ciudad, cada uno con su ficha. Al final, los espantos que cuenta la ciudad, de la vieja Caracas, del llano y de ahora.

Las fichas siguen las plantillas de adversarios del Libro de Reglas (#lr(<c8-ES-06438>)), donde están también las Cualidades y los Poderes Temibles que se nombran aquí. Ninguna ficha es la última palabra. Un mayor puede ser una Pesadilla si la historia lo necesita, y un malandro de esquina puede ser un Espanto si la esquina es suya.

#float-top(sidebar(title: [La gente que ayuda])[
  #set par(first-line-indent: 0pt, spacing: 6pt)
  No todo el mundo es un adversario. La vecina, el conserje y la enfermera de guardia casi nunca pelean, pero a veces hace falta tirar por ellos. Para eso basta una ficha mínima, más débil que la de un Escalofrío: Reserva Principal 3, Reserva Secundaria 2, Reserva de Desesperación 1, Defensa 1, Integridad 1, Heridas 1 e Iniciativa 1. Dale dos acciones a la reserva principal y una a la secundaria.

  Algunos son, o llegan a ser, contactos de los personajes (#lr(<c4-ES-04023>)), y entonces funcionan como dice el Libro de Reglas: de 1 a 3 puntos, una etiqueta de contacto por punto, y cuando hacen algo por el personaje dentro de lo que dicen sus etiquetas, 8 dados más sus puntos como Mejora. Pedirles un favor es invocar una Senda. No todos lo son: la enfermera que te cosió una vez no es tu contacto hasta que lo es. Las etiquetas en cursiva son nuevas, como el Libro de Reglas invita a hacer. Por ejemplo:

  *El gestor.* Conseguir papeles, saltarse una cola; saber a quién sobornar. Como contacto (2): Influyente, Comerciante ilícito.

  *La enfermera de guardia.* Curar, saber quién entró anoche; callarse. Como contacto (2): Informante, _Salud_.

  *El periodista de sucesos.* Llegar primero, hacer hablar a los testigos; conseguir la foto. Como contacto (2): Investigador, Informante.

  *El taxista de confianza.* Manejar, conocer los atajos; oír sin preguntar. Como contacto (2): Sigiloso, _Transporte_.

  *El conserje.* Saber quién entra y quién sale, abrir puertas; chismear. Como contacto (2): Informante, Sigiloso.

  *La vecina.* Vigilar la cuadra, enterarse de todo; rezar por ti. Como contacto (2): Informante, Seguridad.

  *El pana de la Metropolitana.* Pelear, saber quién está preso; que nadie le discuta. Como contacto (2): Peligroso, Informante.

  *El tío con dólares.* Prestar plata, conocer a medio club; cobrar. Como contacto (2): Adinerado, Influyente.

  *La espiritista.* Leer el tabaco, consolar; ver lo que otros no ven. Como contacto (2): Sobrenatural, Mentor.

  *El cura de la parroquia.* Conocer a todo el mundo, consolar; guardar secretos. Como contacto (3): Influyente, Informante, Archivo, por los libros de bautismos y defunciones de la parroquia.
])

== La gente de la ciudad

Los Malditos de Caracas se cruzan todos los días con gente que no sabe lo que son. La mayoría no les hace daño; algunos se lo hacen sin querer, y otros se lo harían a cualquiera. Para casi todos hay una ficha en el Libro de Reglas, que en Caracas se usa con pocos cambios.

=== Policías

En 2010 a Caracas la patrullan muchas policías a la vez: la Metropolitana; la nueva Policía Nacional Bolivariana, que empezó por Catia en diciembre de 2009; las policías de cada municipio; y el CICPC, la policía científica, que investiga los homicidios. En las carreteras de salida, la Guardia Nacional pone alcabalas. Hay policías honrados, policías cansados y policías que viven de la matraca, la mordida que se cobra en una alcabala o en un callejón para no llevarse preso a nadie.

Usa los Policías del Libro de Reglas (#lr(<c8-ES-07027>)). En la columna de Espanto, la Mejora de un policía matraquero es +1 Cobrar matraca, en lugar de Exacerbar situaciones tensas. Los renegados del Libro de Reglas, los policías que saben que hay algo allá afuera, también existen en Caracas, y casi nunca son los que uno espera.

=== Malandros

Usa los Delincuentes Callejeros (#lr(<c8-ES-06939>)). En Caracas les dicen malandros, y casi todos son muchachos. La banda de un barrio controla unas cuantas escaleras y unas cuantas esquinas, vende droga, cobra peaje, pelea con la banda del barrio de al lado y a veces protege a sus vecinos de los de afuera. La gente del barrio trabaja, les tiene miedo y los conoce desde niños, y muchos Malditos también. Los azotes de barrio, que les roban a sus propios vecinos, tienen a todo el mundo en contra. Los motorizados del arrebatón le quitan el teléfono o la cartera a cualquiera en un semáforo y se pierden entre los carros.

La Motivación de un malandro de Caracas casi nunca es la droga. Es otra: que me respeten.

=== Los vivos

Usa los Delincuentes de Cuello Blanco (#lr(<c8-ES-06954>)). En Caracas se les dice vivos, y la ciudad les tiene más admiración de la que debería. En 2010 casi todos viven del control de cambio: el cambista que compra y vende dólares en el paralelo, el que saca dólares a precio oficial para cosas que nunca importa, el contratista que cobra tres veces la misma obra, el gestor que consigue una licencia en un día, el dueño de una casa de bolsa que va a caer en mayo. Ninguno se ensucia las manos: para eso contratan malandros.

Su Motivación del Libro de Reglas sirve, pero en Caracas se dice con una sola palabra: coronar.

=== Brujos

Usa las Brujas (#lr(<c8-ES-06921>)). En Caracas son los brujos, que se esconden detrás de un consultorio con velas, collares y estampitas. Ninguno es palero, santero, espiritista ni marialioncero de verdad, aunque usen sus nombres, y los de verdad los desprecian. Lo que hacen las brujas del Libro de Reglas, beberse un poco del poder de los Malditos, ellos lo hacen con sangre comprada, con huesos de procedencia dudosa y, cuando pueden, con un Maldito amarrado en un sótano.

=== Secuestradores

En 2010 el secuestro en Caracas tiene muchas formas, y la más común dura una noche: el secuestro exprés. Una banda escoge a alguien que parece tener dinero, lo mete en un carro y lo pasea por los cajeros automáticos hasta vaciarle las cuentas, mientras llama a la familia para pedirle lo que haya en la casa. Muchas veces lo sueltan al amanecer en una autopista. Los más organizados tienen informantes en los bancos, en los estacionamientos y en los edificios, y no saben distinguir a un Maldito de una víctima cualquiera hasta que ya es tarde.

#ficha[
  *Plantilla:* Escalofrío / Espanto

  *Motivación:* Sacarle todo antes de que amanezca.

  *Reserva Principal:* 6 / 8 (Encañonar, manejar, intimidar)

  *Reserva Secundaria:* 4 / 6 (Escoger a la víctima, negociar con la familia)

  *Reserva de Desesperación:* 3 / 4

  *Mejoras:* +0 / +1 Sorprender a la víctima

  *Defensa:* 1 / 2

  *Integridad:* 1 / 1

  *Heridas:* 1 / 4

  *Armadura:* 0 / 0

  *Iniciativa:* 3 / 4

  *Cualidades:* Atento

  *Poderes Temibles:* Aumento Desesperado x1/x1, Generar (Secuestradores) x0/x1

  *Especial:* Mientras tengan a un rehén a su alcance, los ataques contra ellos sufren una Complicación Moderada; no pagarla significa que el rehén recibe 1 herida.
]

=== Escoltas

Quien tiene algo que perder en Caracas anda con escoltas: banqueros, empresarios, funcionarios, cantantes, hijos de alguien. Unos son policías de permiso, otros vienen de empresas de seguridad y otros de nadie sabe dónde. Manejan camionetas blindadas de vidrios oscuros, abren paso a empujones y no preguntan. Un escolta no sabe nada de Malditos, pero sabe cuándo alguien mira demasiado a su jefe, y eso a veces basta. La corte de Madre Ilona tiene los suyos (ver «Madre Ilona Varga»).

#ficha[
  *Plantilla:* Escalofrío / Espanto

  *Motivación:* Que al jefe no le pase nada; lo demás no es problema mío.

  *Reserva Principal:* 6 / 8 (Proteger al jefe, manejar a la defensiva, puntería)

  *Reserva Secundaria:* 4 / 6 (Detectar amenazas, intimidar)

  *Reserva de Desesperación:* 3 / 4

  *Mejoras:* +0 / +1 Interponerse

  *Defensa:* 1 / 2

  *Integridad:* 1 / 1

  *Heridas:* 1 / 4

  *Armadura:* 0 / 1 (Ocultable)

  *Iniciativa:* 3 / 4

  *Cualidades:* Atento

  *Poderes Temibles:* Generar (Escoltas) x0/x1

  *Especial:* Si su protegido está en su mismo rango, el escolta puede recibir en su lugar el daño de un ataque, como una acción refleja.
]

=== Profanadores

En los sectores más pobres del Cementerio General del Sur, casi todas las tumbas ya fueron abiertas. Los profanadores trabajan de noche, con una barra y una linterna, y venden lo que sacan: un hueso por veinte dólares, una calavera por mucho más, una medalla, un diente de oro, un rosario. Le venden a quien pague, y no preguntan para qué. El más conocido es Yorman «Calavera» Piñango, que desde hace un tiempo trabaja con la linterna apagada (ver «El Cementerio General del Sur»).

#ficha[
  *Plantilla:* Escalofrío / Espanto

  *Motivación:* Un muerto no necesita lo que tiene.

  *Reserva Principal:* 6 / 8 (Forzar tumbas y nichos, moverse en la oscuridad, regatear)

  *Reserva Secundaria:* 4 / 6 (Esconderse, conocer el cementerio)

  *Reserva de Desesperación:* 3 / 4

  *Mejoras:* +0 / +1 Escapar entre las tumbas

  *Defensa:* 1 / 2

  *Integridad:* 1 / 1

  *Heridas:* 1 / 4

  *Armadura:* 0 / 0

  *Iniciativa:* 3 / 4

  *Cualidades:* Atento

  *Poderes Temibles:* Aumento Desesperado x1/x1

  *Especial:* Un profanador casi siempre lleva encima algo que alguien quiere: los huesos de un Muerto, la medalla de un mayor, la calavera que un brujo ya pagó. Un Muerto cuyos huesos lleve encima puede encontrarlo en cualquier parte de la ciudad.
]

== Los mayores de la ciudad

Los mayores de Caracas (ver «Los mayores») casi nunca pelean, y casi nunca pierden. Sus fichas sirven para cuando una historia llega a eso, y sobre todo para las acciones de influencia, que es donde son más peligrosos: cada uno sabe algo de los personajes, o lo puede averiguar. Todos son Terrores. La abuela Saturnina no tiene ficha aquí: es mejor encontrársela sin saber de qué es capaz.

=== Don Severo Iturriza

Don Severo es el mayor de los Ascetas de Caracas, y bebe secretos desde los tiempos de Gómez. Vive en el piso cuarenta de la Torre Este de Parque Central, entre las plantas que quemó el incendio de 2004, y allí recibe a los suyos, que le pagan un diezmo de todo lo que aprenden (ver «Parque Central»). Lo que don Severo bebe desaparece de quien lo sabía, y por eso los Archivistas lo llaman ladrón de bibliotecas.

En 2010 don Severo busca el secreto del alemán de Buena Vista, y paga por cada recuerdo de quien conoció a alguien que lo conoció (ver «La Hacienda Buena Vista»). No pelea si puede evitarlo: prefiere que el que viene a pelear olvide para qué vino.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Saberlo todo antes que nadie, y que nadie más lo sepa.

  *Reserva Principal:* 10 (Arrancar un recuerdo, negociar, conocer los secretos de la ciudad)

  *Reserva Secundaria:* 8 (Pasar desapercibido, leer a la gente)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Arrancar un recuerdo, +2 Conocer los secretos de la ciudad

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ocultable, Ajustada)

  *Iniciativa:* 5

  *Cualidades:* Atento, Vulnerabilidad (Luz Solar)

  *Poderes Temibles:* Leer Mentes x2, Doblar Mentes x1, Hipnotizar x1, Ajuste de Actitud x1

  *Especial:* Lo que don Severo descubre con Leer Mentes desaparece de la memoria de su víctima. Si usa todos sus Poderes Temibles en una sola escena, los mundanos presentes olvidan la escena entera, y cada Maldito debe pagar una Complicación Moderada para recordarla.
]

=== Madre Ilona Varga

Madre Ilona es la matriarca de la Casa Báthory en Caracas, y su corte, en una quinta del Country Club, es la más vieja y la más cruel del este (ver «El Country Club»). Tiene títulos, ceremonias, hermanos que se disputan su favor e invitaciones que no se pueden rechazar. Quien entra sin la suya no sale.

En 2010, con las expropiaciones y las invasiones en boca de todos, Madre Ilona ve un enemigo detrás de cada portón. Se cree la única corte de Caracas, y no lo es. Cuando algo suyo se pierde, manda a sus cazadores a buscarlo, y no siempre espera a saber quién lo tiene.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Que la corte dure, y que nadie olvide quién la preside.

  *Reserva Principal:* 10 (Mandar, intrigar en la corte, pelear con armas blancas)

  *Reserva Secundaria:* 8 (Etiqueta, comerciar con pociones y maldiciones)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Intrigar en la corte, +2 Pelear con armas blancas

  *Defensa:* 3

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ocultable, Ajustada)

  *Iniciativa:* 5

  *Cualidades:* Presencia Aterradora, Velocidad Extraordinaria

  *Poderes Temibles:* Mirada Aterradora x1, Ajuste de Actitud x1, Consumir x1, Adicto a las Pociones x2, Generar (Escoltas) x1

  *Especial:* Si Madre Ilona usa todos sus Poderes Temibles en una sola escena, se baña en la sangre derramada: recupera la mitad de sus heridas y gana Ventaja de Poder +1 hasta el final de la escena.
]

=== Doña Clementina Mijares

Doña Clementina es una Nefilim de edad imposible de calcular, y atiende un puesto de fotocopias y timbres fiscales a media cuadra de Gradillas. Es la que lleva el libro de la plaza Bolívar: anota en un libro de actas cada encuentro que se celebra en la plaza, cada trato que se cierra a la sombra de la estatua y cada vez que alguien estuvo a punto de romper la paz (ver «La plaza Bolívar»). El libro lo lleva su familia desde 1812: cuando se hizo el acuerdo, doña Clementina era una adolescente que aún no había despertado a su Maldición, y vio a los Malditos de Caracas firmarlo entre los escombros. Los martes por la mañana lee libros parroquiales y genealogías en el Palacio de las Academias.

En 2010 la paz de la plaza amaneció rota (ver «Las treguas rotas»), y doña Clementina quiere al culpable antes de que las Familias se cobren por su cuenta. Nadie la ha visto nunca levantar la mano. Nadie quiere ser el primero.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Que en la plaza se respete la paz, y que quede por escrito.

  *Reserva Principal:* 10 (Recordar tratos y genealogías, encontrar papeles, mediar)

  *Reserva Secundaria:* 8 (Conocer las liminalidades, pasar desapercibida)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Recordar tratos y genealogías

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ocultable, Resistencia Mágica)

  *Iniciativa:* 5

  *Cualidades:* Atento, Laberíntico

  *Poderes Temibles:* Leer Mentes x1, Imprecar x1, Fetiche de Amarre (su libro de actas) x1, Salto x1

  *Especial:* Quien rompe la paz de la plaza en su presencia no puede usar ninguna Ventaja contra ella durante el resto de la escena. Si doña Clementina usa todos sus Poderes Temibles en una sola escena, deja ver lo que es: todos los testigos mundanos sufren el efecto de estado Asombrado.
]

=== Misia Eloína

Misia Eloína es una de las mayores de las Sombras, y preside los grandes velorios de La Florida (ver «Chacaíto y La Florida»). Cuando muere alguien que importa en la ciudad, Maldito o no, alquila el salón grande y lo vela toda la noche entre humo de cigarrillo y ron añejo. Recuerda cada historia que se contó en sus velorios, y para entrar hay que traer una.

En noviembre de 2010 se disolvió un Sombra viejo que llevaba en Caracas desde los tiempos de Gómez, y Misia Eloína prepara el velorio más grande del año. La historia que todos quieren contar es quién lo disolvió, y ella no piensa dejar que nadie se vaya sin contarla.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Que cada muerto tenga su velorio y cada culpa su historia.

  *Reserva Principal:* 10 (Hacer hablar a la gente, recordar historias, empujar a alguien a confesar)

  *Reserva Secundaria:* 8 (Organizar un velorio, aguantar el ron)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Empujar a alguien a confesar

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ajustada, Resistencia Mágica)

  *Iniciativa:* 5

  *Cualidades:* Incorpóreo, Escenario Desesperado

  *Poderes Temibles:* Posesión x1, Materializar x1, Impulso Obsesivo (confesar) x1, Leer Mentes x1, Ajuste de Actitud x1

  *Especial:* Si Misia Eloína usa todos sus Poderes Temibles en una sola escena, todos los presentes sufren el efecto de estado Cargado de Culpa.
]

=== Doña Leonor Brandt

Doña Leonor es de los Herederos, y se sienta en la misma mesa junto a la piscina del Tamanaco desde 1953, cuando llegó al hotel del brazo de un marido del que ya nadie se acuerda (ver «El Tamanaco y Valle Arriba»). Conoce a todas las familias de la colina, y todas le deben algo.

En 2010 doña Leonor tiene dos asuntos pendientes. Uno es algo que escondió en la suite presidencial del Humboldt la noche en que bailó en su inauguración, en 1956, y que quiere sacar antes de que lleguen las arquitectas de la reconstrucción (ver «El Hotel Humboldt»). El otro es un perro que alguien llamó en el Tamanaco.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Que todo siga como en 1953.

  *Reserva Principal:* 10 (Persuadir, saber quién es quién, mandar)

  *Reserva Secundaria:* 8 (Etiqueta, comprar voluntades)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Persuadir

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ocultable, Material Exquisito)

  *Iniciativa:* 5

  *Cualidades:* Atento

  *Poderes Temibles:* Ajuste de Actitud x2, Hipnotizar x1, Doblar Mentes x1, Consumir x1, Generar (Delincuentes de Cuello Blanco) x1

  *Especial:* Ventaja Social +1 al persuadir a otros de que tiene razón o de que manda. Si esa noche se comió un corazón humano, nadie en la escena tiene Ventaja Social sobre ella.
]

=== Doña Chela

Doña Chela es una Sombra, y lleva en el Cementerio General del Sur más años de los que confiesa. Despacha entre los altares de los santos malandros, donde la gente le pide favores a Ismael, y muchos de los que le piden a Ismael le están pidiendo a ella sin saberlo (ver «El Cementerio General del Sur»). Doña Chela cumple los favores a su manera y los cobra a la suya. Como las demás Sombras, no mata: busca la caída de quien la merece.

En 2010 aparecen velas negras en un altar del cementerio, cada una con un nombre, y la gente de esos nombres se está muriendo. Doña Chela jura que no es ella.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Cumplir cada favor y cobrar cada deuda, a su manera.

  *Reserva Principal:* 10 (Conceder favores, cobrar deudas, empujar a un culpable a su caída)

  *Reserva Secundaria:* 8 (Conocer el cementerio, hacerse pasar por un santo)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Cobrar deudas

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ajustada, Resistencia Mágica)

  *Iniciativa:* 5

  *Cualidades:* Incorpóreo, Atento

  *Poderes Temibles:* Posesión x2, Titiritero x1, Imprecar x1, Impulso Obsesivo x1

  *Especial:* Doña Chela no mata: si un ataque suyo fuera a dejar a alguien sin heridas, le deja una. Si usa todos sus Poderes Temibles en una sola escena, el presente que más culpa carga, a elección del Guía Narrativo, sufre el efecto de estado Cargado de Culpa con una Complicación Moderada en lugar de Menor.
]

=== Doña Nieves Brito

Doña Nieves es de la Progenie de Vodník, y dirige a los Brito de La Guaira desde su casa frente al muelle de pescadores. Los Brito son lancheros, buzos y estibadores desde que el puerto existe, y por el puerto mueven lo que los Malditos de medio Caribe no pueden mandar por correo: reliquias, huesos, objetos malditos y cosas vivas en cajas que respiran (ver «El puerto de La Guaira»). Su padre, el viejo Ramón, hace años que no sale del agua.

En 2010 doña Nieves tiene en un contenedor algo que la Progenie trajo desde muy lejos. Los Herederos lo encargaron y lo quieren ya; los Guardianes juran que lo que viene adentro es una persona.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Que todo lo que entra por el puerto les pague a los Brito.

  *Reserva Principal:* 10 (Negociar, encontrar lo que alguien desea, nadar y bucear)

  *Reserva Secundaria:* 8 (Contrabandear, conocer el mar)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Encontrar lo que alguien desea, +2 Negociar

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Impenetrable, Resistencia Elemental (Agua))

  *Iniciativa:* 5

  *Cualidades:* Inmunidad (Ahogamiento), Velocidad Extraordinaria (en el agua)

  *Poderes Temibles:* Halar x1, Cambiaformas x1, Ajuste de Actitud x1, Generar (Delincuentes Callejeros) x1

  *Especial:* Dentro del agua, o en un área con los efectos Inundación o Sumergida, doña Nieves gana una Mejora +1 en sus ataques. Si usa todos sus Poderes Temibles en una sola escena, el mar entra: el área gana el efecto Inundación.
]

=== Don Ceferino Ortega

Don Ceferino es un Guardián de la Vid Rota, y sube al Ávila con los palmeros de Chacao desde hace más Semanas Santas de las que puede contar (ver «Chacao»). Cada año escoge a los muchachos que suben a cortar las palmas. Para él, la promesa del siglo XVIII no es una costumbre, sino un pacto: las palmas que bajan cada Domingo de Ramos mantienen arriba lo que trajo la epidemia.

En 2010 el parque está cerrado, el monte arde y las palmas no bajaron. Don Ceferino encontró restos de velas negras junto a los focos del incendio, y sospecha de Abdón Rondón, el Custodio de Los Venados (ver «Los Venados»). Quiere a los venadores fuera de la montaña, y a quien le pegue fuego, enterrado en ella.

#ficha[
  *Plantilla:* Terror

  *Motivación:* Cumplir el pacto de la montaña, aunque nadie más se acuerde.

  *Reserva Principal:* 10 (Conocer el monte, curar con plantas, pelear con machete)

  *Reserva Secundaria:* 8 (Rastrear, preparar venenos)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Conocer el monte

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ajustada, Material Exquisito)

  *Iniciativa:* 5

  *Cualidades:* Atento, Regeneración, Vulnerabilidad (Fuego)

  *Poderes Temibles:* Enredar x1, Golpe Devastador x1, Adicto a las Pociones x2

  *Especial:* Una vez por escena, como acción refleja, don Ceferino puede untar un arma con uno de sus brebajes: el siguiente ataque con ella gana una Mejora +3 acumulable y la etiqueta Venenosa.
]

== Leyendas y espantos

#art-top("cementerio-sur-angel-sin-brazos", height: 300pt, focus: (0.5, 0.12))

Caracas cuenta sus miedos en la cola de la panadería, en el por puesto, en la voz de las abuelas y en la radio de madrugada. Unos espantos nacieron con la ciudad de los techos rojos y los apuntaron sus cronistas; otros bajaron del llano con la gente que llenó los cerros; otros nacieron ayer, en la autopista o en el Metro. Casi todos son cuentos. No todos.

Esta parte trae siete espantos para soltarlos en una crónica. De cada uno dice dónde se cuenta, cómo se cuenta, lo que discuten los Malditos sobre lo que es de verdad (sin escoger una respuesta: eso le toca al Guía Narrativo), cómo se espanta y dos ganchos. Las reglas de la leyenda, las que sabe cualquier abuela, funcionan casi siempre. Las fichas usan las plantillas del Libro de Reglas, sus cualidades (#lr(<c8-ES-06523>)) y sus Poderes Temibles (#lr(<c8-ES-06595>)); las líneas «Especial» son de este libro.

#float-top(sidebar(title: [Lo que no es un espanto])[
  Aquí no están María Lionza ni Guaicaipuro, ni la Corte India ni la Corte Malandra, ni el doctor José Gregorio, ni los dioses de los pueblos indígenas. Son devociones vivas: en Caracas hay millones de personas que les rezan, les prenden velas y les pagan promesas. En este libro no son monstruos. Cuando pasa algo terrible alrededor de un altar, el monstruo es el que lo explota: el brujo que vende muertes, el que se roba los huesos del Cementerio del Sur, el que cobra por una promesa que no es suya.

  Los Diablos Danzantes de Yare y de Naiguatá tampoco son espantos. Son cofradías que cumplen una promesa, y sus diablos se arrodillan ante el Santísimo.
])

*Los espantos de la vieja Caracas.* Arístides Rojas, Lucas Manzano y Carmen Clemente Travieso apuntaron los cuentos de una ciudad que de noche se quedaba a oscuras, con faroles de gas en las esquinas y serenos que cantaban la hora. Las casas se cayeron y las esquinas se quedaron con el nombre; los cuentos, con las esquinas.

=== El Carretón de la Trinidad

Los viejos del centro cuentan que los viernes, de madrugada, sale de la Trinidad un carretón negro. Unos dicen que no tiene caballos; otros, que los tiene, pero que nadie los ve. Lo maneja un hombre con cuernos que escupe candela, y baja por las calles con un ruido de hierros que despierta a toda la cuadra. Se para frente a una casa, y en esa casa alguien se muere antes del domingo. El que se asoma a verlo pasar es el siguiente. En Puerto Cabello cuentan uno parecido, envuelto en llamas, que anuncia muertes y desgracias.

#field([Dónde se cuenta], [De la vieja iglesia de la Trinidad, que hoy es el Panteón Nacional (ver «El Panteón Nacional»), hacia abajo, por Altagracia y La Pastora. En Catuche hay quien dice que lo ha oído cruzar la quebrada por donde estaba el puente de la Trinidad.])

Durante más de un siglo el Carretón fue un cuento de abuelas, y los Muertos más viejos de la ciudad dicen que la última vez que lo oyeron fue en tiempos de Gómez. La madrugada del 16 de julio de 2010, mientras el país veía por televisión cómo abrían el ataúd de Bolívar, unos vecinos de la avenida Norte oyeron hierros sobre el asfalto, y dos guardias de honor del Panteón cuentan, a quien les crea, que vieron salir algo que no habían visto entrar. Los Malditos discuten lo que es:

#bullets(
  [*Un heraldo.* El Carretón no mata: avisa, y recoge a los que ya iban a morir. Las Sombras lo respetan, y alguna dice que lleva una lista.],
  [*Un cobrador.* Se lleva a los que le deben algo a la ciudad y nunca pagaron. Los Iscariotes, que juzgan y se comen a los que condenan, dicen que este año salió porque la deuda es grande.],
  [*Algo que salió del ataúd.* Ni heraldo ni cobrador: lo que la exhumación dejó suelto (ver «El Panteón Nacional»), que se puso la forma de la leyenda más vieja que encontró a mano.],
)

#field([Cómo se espanta], [No asomarse. El que oye los hierros de madrugada se queda acostado, con la luz apagada, y reza o se hace el dormido. Los viejos dejan los jueves en la noche un vaso de agua bendita detrás de la puerta.])

#ficha[
  *Plantilla:* Terror

  *Motivación:* Llevarse al que le toca. Y al que se asoma.

  *Reserva Principal:* 10 (Llevarse un alma, perseguir, saber a quién le toca)

  *Reserva Secundaria:* 8 (Asustar, recorrer la ciudad sin que lo vean)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Llevarse un alma, +2 Perseguir

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Resistencia Elemental (Fuego), Resistencia Mágica)

  *Iniciativa:* 5

  *Cualidades:* Aura Mortal (Fuego), Incorpóreo (Agua Bendita), Presencia Aterradora, Velocidad Extraordinaria, Vulnerabilidad (Agua Bendita)

  *Poderes Temibles:* Aullido Terrible x1, Llevarse el Espíritu x1, Materializar x1, Teletransportación Elemental (Fuego) x1

  *Especial:* Solo sale los viernes, entre la medianoche y el alba, y nunca vuelve vacío: si al amanecer no se ha llevado a nadie, cada personaje que lo vio pasar sufre el efecto de estado Mala Suerte hasta el viernes siguiente.
]

#field([Ganchos], [])

#bullets(
  [El viernes pasado el Carretón se paró frente a una casa de la avenida Norte, y desde entonces nadie duerme en ella. El abuelo tiene noventa y dos años y está sano; la nieta, de veinte, sale todas las noches. La familia quiere saber a quién le toca, y si se puede cambiar.],
  [Un guardia de honor vio entrar el Carretón al Panteón por una puerta lateral, y no lo vio salir. Si lo cuenta en el cuartel, lo sacan de la guardia; si no lo cuenta, cree que el viernes que viene el Carretón se lo lleva a él. Pide ayuda en voz baja.],
)

=== El Enano de la Catedral

Dicen que en la esquina de la Torre, al pie del campanario de la Catedral, un hombrecito de sombrero le pide candela al que pasa de noche. Tiene el cigarro en la boca y la mano en el bolsillo. El que se la da lo ve crecer: primero hasta su altura, después hasta los balcones, después hasta la torre, y desde allá arriba se ríe con unos dientes del tamaño de un brazo. La versión de los viejos dice que solo se les aparecía a los borrachos y a los trasnochadores, y que el susto los curaba de las dos cosas.

#field([Dónde se cuenta], [La esquina de la Torre, en la plaza Bolívar (ver «La plaza Bolívar»).])

Los Poltergeists, cuya pulsión es el terror y que de noche son los dueños de la plaza, adoran al enano: es la leyenda perfecta, la que todo el mundo cuenta y nadie ha visto. No lo inventaron ellos, y no les gusta hablar de quién fue. Hay tres respuestas:

#bullets(
  [*Un Forastero con modales.* Algo del Afuera que aprendió que en Caracas la candela se pide y se da, y que el que da algo abre una puerta. Lo que se lleva no es el cigarro.],
  [*Un bromista muerto.* Alguien que murió hace dos siglos, a lo mejor con el terremoto de 1812, y que nunca se enteró de que la broma se había acabado. Los Poltergeists le tienen respeto, como a un abuelo.],
  [*Una sombra en la pared.* Un borracho vio su propia sombra crecer contra la Catedral bajo el último farol, y el cuento hizo el resto. Los que lo vieron de verdad no lo cuentan.],
)

#field([Cómo se espanta], [No darle candela. El que ya se la dio no debe mirar hacia arriba: mientras no le vea la cara, el enano no termina de crecer.])

#ficha[
  *Plantilla:* Espanto

  *Motivación:* Que el que le dio candela no vuelva a mirar una torre sin temblar.

  *Reserva Principal:* 8 (Asustar, crecer, burlarse)

  *Reserva Secundaria:* 6 (Pedir candela, pasar por un viejito cualquiera)

  *Reserva de Desesperación:* 4

  *Mejoras:* +1 Asustar

  *Defensa:* 1

  *Integridad:* 1

  *Heridas:* 4

  *Armadura:* 0

  *Iniciativa:* 4

  *Cualidades:* Anatomía Inusual, Presencia Aterradora

  *Poderes Temibles:* Cambiaformas x1, Ilusiones x1, Mirada Aterradora x1

  *Especial:* Solo crece si alguien le da fuego. Entonces llega a la altura de la torre y gana Ventaja de Poder +1 hasta el final de la escena, y el que le dio la candela no puede atacarlo.
]

#field([Ganchos], [])

#bullets(
  [Un limpiabotas de la plaza le dio candela anoche al viejito de siempre, el que le compra el periódico, y el viejito creció. El limpiabotas no quiere volver a la plaza, y doña Clementina encontró una página en blanco en su libro de actas: algo se cerró en la plaza sin que ella lo anotara.],
  [Los Poltergeists tienen una apuesta: ganará el que se haga pasar por el enano una noche entera sin que el enano se entere. Ya lo intentaron dos. Uno no ha vuelto.],
)

=== La Mula Maniá

A la una de la mañana, la hora en que salen los espantos, las ánimas en pena y los espíritus burlones, baja de La Sabana del Blanco una mula gris, enorme, con las patas de adelante amarradas. Echa espuma por la boca, tiene los ojos malos, patea y huele a azufre. Viene envuelta en un remolino de polvo y chispas, y no se para hasta la fuente de Dos Pilitas, donde trata de beber y no puede, y eso la pone más brava. A las tres, cuando suenan las campanas de la Catedral, se va. El nombre se lo pusieron los arrieros, que de noche amarraban así a sus mulas, maniadas, para que no se fueran; y en la Burriquita se canta todavía: «No le tengas ningún miedo, que no es la mula maniá». Otros cuentan otra historia: que era la mula de una mujer cruel, que se quemó en un incendio en la Guerra de Independencia, y que desde entonces anda echando candela por los campos.

// 245 pt, not 250 (Jose, 2026-12-07): with it «Otros que se cuentan», after El Silbón, fits in p. 181's left column
// (at 248 pt it jumps to the right one).
#art-top("la-pastora-calle", height: 245pt, focus: (0.5, 0.5))

#field([Dónde se cuenta], [De La Sabana del Blanco a las esquinas de Dos Pilitas, en La Pastora (ver «La Pastora»). La fuente ya no existe; la esquina se quedó con el nombre.])

Las Esfinges, que tienen La Pastora por suya, la ven bajar desde los tejados, y sus gatos se esconden antes de que llegue. Ellas dicen que la mula no es de nadie. Los demás no están tan seguros:

#bullets(
  [*Una deuda de arriero.* La mula es lo que queda de un trato viejo en la Puerta de Caracas, donde la Liga de la Encrucijada Oculta cierra tratos con los Forasteros (ver «La Pastora»): un arriero que vendió algo y pagó con su animal. La mula todavía baja a beber lo que le prometieron.],
  [*La sed de la ciudad.* En 2010 el agua llega por turnos y los embalses se secan, y la mula baja más seguido que nunca. Hay quien dice que no tiene sed ella, sino el valle.],
  [*Un cuento para que los niños no salgan.* Lo que baja a la una es el viento del Ávila, y lo que patea las puertas son los borrachos. Pero las chispas las vio toda la cuadra.],
)

#field([Cómo se espanta], [Darle la espalda y rezar la Magnífica al revés. Y esperar a que den las tres.])

#ficha[
  *Plantilla:* Terror

  *Motivación:* Beber. No la dejan.

  *Reserva Principal:* 10 (Patear, embestir, perseguir)

  *Reserva Secundaria:* 8 (Aparecer en un remolino, asustar)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Patear, +2 Perseguir

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Impenetrable, Resistencia Elemental (Fuego))

  *Iniciativa:* 5

  *Cualidades:* Arma Natural (Cascos: Brutal), Aura Mortal (Chispas), Feral, Velocidad Extraordinaria, Vulnerabilidad (Campanas de iglesia)

  *Poderes Temibles:* Aullido Terrible x1, Salto x1

  *Especial:* No puede atacar a quien le da la espalda y reza la Magnífica al revés, mientras siga rezando, pero sí a los que están con él. A las tres en punto desaparece en su remolino, gane o pierda.
]

#field([Ganchos], [])

#bullets(
  [Desde hace años, una señora de Dos Pilitas sale cada noche a la una a dejar un tobo de agua en la esquina, y desde entonces la mula no patea ninguna puerta. La señora se está muriendo, y nadie en la familia quiere heredar la costumbre: el agua tiene que ser de una quebrada del Ávila, y el que la trae tiene que subir solo.],
  [Tres gatos de las Esfinges amanecieron muertos en tres tejados de La Pastora, con marcas de cascos. La mula nunca había subido a un techo. Las Esfinges quieren saber quién la está mandando.],
)

#float-top(sidebar(title: [Las esquinas que cuentan])[
  Muchas esquinas del centro guardan un cuento en el nombre. Estas cuatro las conocen bien los Malditos.

  *Ánimas.* En la esquina de Ánimas, en La Candelaria, a altas horas se oía un coro que rezaba el rosario: eran las ánimas del purgatorio, que salían a hacer penitencia con túnicas blancas y hachas encendidas. Las ánimas no le hacen daño a nadie. El que se cruza con ellas se quita el sombrero y reza un misterio, o se aparta. Los Gaki, que comen fantasmas, no tocan a estas: dicen que rezan también por ellos.

  *El Muerto.* En la Guerra Federal, cuando había cadáveres en las calles, uno que llevaban en carreta al cementerio se sentó y dijo: «No me lleven, que no estoy muerto». La esquina se quedó con el nombre. Los Muertos de Caracas dicen que fue uno de los primeros de ellos en la ciudad, y que todavía no está seguro.

  *El Cují.* En la esquina del Cují vivía un zapatero, Ño Casquero, obsesionado con los entierros: el dinero que los muertos dejaron enterrado y que no los deja descansar hasta que alguien lo saque. Creía que debajo de su cují se escondía un ánima en pena. Un fraile de San Jacinto le hizo una broma a medianoche, en el sótano del convento, con una voz que decía: «Cinco varas desde el tronco del cují hacia el Oriente». Ño Casquero cavó toda la vida. Los Archivistas dicen que no todos los entierros de Caracas son broma, y que alguno todavía tiene a su muerto sentado encima.

  *Las piedras.* En los barrios, algunas noches, llueven piedras sobre los techos de zinc sin que nadie las tire. La gente culpa a los muchachos, o a un trabajo. Los Poltergeists se ríen y no dicen nada.
])

*Los que bajaron del llano.* Entre los años cuarenta y los setenta, cientos de miles de venezolanos dejaron el campo y se vinieron a Caracas, y llenaron los cerros de ranchos. Con ellos vinieron sus santos, sus comidas y sus espantos. La televisión hizo el resto: _Archivos del más allá_, en RCTV, les contó la Sayona y la Llorona a niños que nunca habían visto un llano. En 2010 los nietos de aquellos llaneros ya no saben ordeñar, pero saben que cuando silban cerca no hay que preocuparse.

=== La Sayona

Así lo cuentan en el llano. Casilda era una mujer celosa. Un día creyó que su marido la engañaba con su propia madre, y los mató a los dos. No era verdad. La madre, antes de morir, la maldijo a vagar para siempre, y desde entonces se les aparece a los hombres que engañan a su mujer: una mujer alta, hermosa, vestida de blanco, que los llama desde la orilla del camino. El que la sigue le ve la cara cuando ya es tarde, con los colmillos afuera. A veces se vuelve perro, o lobo, y su grito se oye a leguas. Por eso, dicen las abuelas, el que anda en malos pasos debería pensarlo dos veces antes de salir de noche.

#field([Dónde se cuenta], [En Caracas la ven en la Cota Mil, de madrugada, en el hombrillo, cuando vuelven del este los que no deberían andar por ahí a esa hora. Y en los barrios del oeste, donde viven los que la trajeron.])

Las mujeres cuentan la Sayona con una sonrisa, y los hombres, sin ella. Entre los Malditos hay tres maneras de explicarla:

#bullets(
  [*Una Muerta que repite su noche.* Cada hombre que se lleva es otra vez el marido. Las Sombras dicen que su arrepentimiento es de los más viejos del país, y que no se acaba nunca.],
  [*Una justicia.* En los barrios hay quien dice que la Sayona no viene por los infieles, sino por los que le pegan a su mujer, y que hace lo que la policía nunca hace. Los Iscariotes la buscan, unos para que se una a ellos, otros para pararla.],
  [*Un cuento para maridos.* Las esposas lo saben, y por eso lo cuentan.],
)

#field([Cómo se espanta], [Las abuelas dicen que la Sayona no se mete con el hombre que anda derecho. Al que no anda derecho le queda rezar, y no mirarle los dientes.])

#ficha[
  *Plantilla:* Terror

  *Motivación:* Castigar al que engaña. Que nadie sufra lo que ella hizo sufrir.

  *Reserva Principal:* 10 (Seducir, morder, perseguir)

  *Reserva Secundaria:* 8 (Cambiar de forma, saber quién miente)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Seducir, +2 Morder

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ajustada, Resistencia Mágica)

  *Iniciativa:* 5

  *Cualidades:* Arma Natural (Colmillos: Brutal, Perforante), Atento, Presencia Aterradora, Velocidad Extraordinaria

  *Poderes Temibles:* Aullido Terrible x1, Cambiaformas x1, Hipnotizar x1, Mirada Aterradora x1

  *Especial:* Contra un hombre que engaña a su pareja, sus ataques y sus acciones de influencia tienen Ventaja de Poder +1. Al que no engaña a nadie no lo puede hipnotizar.
]

#field([Ganchos], [])

#bullets(
  [Un taxista de la línea de Altamira jura que recogió a una mujer de blanco en la Cota Mil, y que en el retrovisor no había nadie. Desde entonces su esposa encuentra agua de río en el asiento de atrás. Él quiere que alguien se la quite de encima, y no quiere decir por qué la vio.],
  [En una misma cuadra del oeste, tres hombres amanecieron muertos en tres semanas, con marcas de dientes. Los tres le pegaban a su mujer. La policía busca un perro; las mujeres de la cuadra no dicen nada, y alguna deja una vela blanca en la ventana.],
)

=== El Silbón

La versión de los viejos: a mediados del siglo XIX, en un hato de Portuguesa, un muchacho mató a su padre por un venado. El abuelo lo amarró, lo azotó, le echó ají en las heridas, le soltó los perros y lo maldijo a cargar para siempre los huesos de su padre en un saco. Desde entonces anda por los caminos silbando una tonada que sube y baja. Cuando el silbido se oye cerca, está lejos; cuando se oye lejos, está cerca. A veces se sienta junto a una casa a contar los huesos: si alguien lo oye contar, no pasa nada; si nadie lo oye, al amanecer se muere alguien de la casa. Le tiene miedo a lo que le dio su abuelo: al látigo, al ají y a los perros.

#field([Dónde se cuenta], [En los cerros que llenaron los llaneros, en Petare (ver «Los barrios de Petare») y en el oeste. En La Pastora le dicen el Silbador (ver «La Pastora»).])

El Libro de Reglas habla del Silbador Nocturno (#lr(<c8-ES-06887>)), una plaga que silba antes de una amenaza mayor y que siempre vuelve. Los Muertos y los Gaki de Caracas discuten si el Silbón es el Silbador con sombrero de cogollo o algo más viejo que el Silbador imita:

#bullets(
  [*El Silbador con una historia.* Es la misma cosa, que en el llano se aprendió una leyenda y se la puso, y que ahora es más fuerte porque la cuenta medio país. Usa la ficha del Silbador Nocturno cuando el silbido anuncia otra cosa, y esta cuando el Silbón viene por alguien.],
  [*Un Muerto de verdad.* El muchacho existió, se murió y volvió, como vuelven los Muertos, con el saco a cuestas. Lleva ciento sesenta años de culpa, y busca a alguien que le cuente los huesos hasta el final para poder descansar.],
  [*La deuda de los hijos.* El Silbón viene por los que le hicieron daño a un padre o a una madre, y en una ciudad de viejos que se quedan solos tiene mucho trabajo.],
)

#field([Cómo se espanta], [Perros que ladren, un látigo, un puñado de ají. Y no salir a buscarlo cuando silba lejos.])

#ficha[
  *Plantilla:* Terror

  *Motivación:* Contar los huesos de su padre. Que alguien lo oiga contar.

  *Reserva Principal:* 10 (Silbar, perseguir, golpear con el saco)

  *Reserva Secundaria:* 8 (Acechar, contar huesos)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Silbar, +2 Acechar

  *Defensa:* 2

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ajustada, Resistencia Mágica)

  *Iniciativa:* 5

  *Cualidades:* Escenario Desesperado, Incorpóreo (Luz Brillante), Reanimación (enterrar los huesos de su padre), Vulnerabilidad (Perros)

  *Poderes Temibles:* Aullido Terrible x1, Halar x1, Ilusiones x1, Materializar x1

  *Especial:* Cuando su silbido se oye lejos, el Silbón ya está a rango cercano, y quien no conozca la regla sufre una Complicación Mayor en su primera acción de la escena. Un látigo o un puñado de ají cuentan como su Vulnerabilidad.
]

#field([Ganchos], [])

#bullets(
  [En un barrio de Petare, una señora oyó anoche a alguien contar en voz baja detrás de su rancho: «…diecinueve, veinte…». Se quedó dormida antes del final, y esta mañana su marido no despertó. Ella quiere saber si fue su culpa. Los vecinos dicen que el Silbón vuelve esta noche a otra casa, y nadie quiere quedarse despierto solo.],
  [Un liceísta de La Pastora grabó con el celular un silbido que sube y baja y lo subió a internet. Desde entonces, cada noche, él lo oye un poco más lejos.],
)

#sidebar(title: [Otros que se cuentan])[
  Tres espantos más, sin ficha propia.

  *La Llorona.* Una muchacha a la que dejó un soldado mató a su hijo, y la maldijeron a buscar para siempre a los niños que se quedan solos cerca de los ríos. En Caracas la oyen debajo de los puentes del Guaire, y los indigentes que duermen allí no dejan que los niños se acerquen al agua. Usa la ficha de Espectros (#lr(<c8-ES-07520>)) como Espanto, con Halar x1.

  *La Bola de fuego.* Una bola de candela que rueda por los caminos del llano: el alma de una mujer que se quemó con sus hijos, o de otra que mató a su marido con un hacha. Llega a Caracas por la carretera del Tuy, y los choferes saben la regla, que es al revés: a la Bola de fuego no se le reza, porque el rezo la atrae; se le dicen groserías. Espectro como Espanto, con Aura Mortal (Fuego).

  *El Hachador.* Un leñador que trabajó un Viernes Santo y se quedó cortando para siempre: en el monte se oyen sus hachazos. En 2010 el parque del Ávila estuvo cerrado del 25 de marzo al 12 de abril, y el Viernes Santo, 2 de abril, no había nadie arriba; los guardaparques lo oyeron igual. Usa la ficha del Silbador Nocturno, con «hachar» en lugar de «tocar música».
]

== Las leyendas de ahora

Caracas sigue inventando espantos. Los de ahora no salen de las esquinas sino de las autopistas y del Metro, y van de boca en boca y de teléfono en teléfono.

=== La Mancha Negra

En 1986 apareció en la autopista Caracas–La Guaira una mancha negra, aceitosa, que hacía patinar a los carros. En cinco años le echaron la culpa de unas mil ochocientas muertes. La limpiaban y al día siguiente volvía. Se habló de aguas negras, de asfalto malo y de sabotaje, y cada quien culpó a sus enemigos. Volvió en 1996, y en 2001 apareció también en avenidas del centro. En 2010 nadie la ha visto: la autopista tiene viaducto nuevo desde 2007, y los choferes de por puesto que bajan a La Guaira dicen que la mancha se fue con el viejo. Los que manejan de madrugada no están tan seguros.

// Out (Jose, 2026-12-08: «remove the image in 182»): the night autopista at the foot of p. 182.
// #art-bottom("autopista-valle-coche-noche", height: 310pt, focus: (0.5, 0.45))

#field([Dónde se cuenta], [La autopista Caracas–La Guaira, en las curvas de bajada hacia el mar (ver «La autopista y la carretera vieja»), y a veces en las avenidas del centro.])

Para los Malditos, la Mancha Negra es un espacio destrozado (#lr(<c8-ES-06507>)): un pedazo de camino que el Afuera se comió por dentro. Se alimenta de choques, y cuando ha comido bastante se duerme. Qué la despierta es otra discusión:

#bullets(
  [*Un trato.* La Liga de la Encrucijada Oculta cierra tratos en las curvas (ver «La autopista y la carretera vieja»). Hay quien dice que la Mancha es lo que cobra un Forastero por un trato de 1986 que nadie ha terminado de pagar.],
  [*La montaña.* La autopista se abrió en 1953 a fuerza de cortar la montaña, y la montaña no perdona. La Mancha es la montaña cobrando.],
  [*Aceite y abandono.* Aguas negras, asfalto malo y nadie que lo arregle. En Caracas eso mata igual que un espanto.],
)

#field([Cómo se espanta], [No se espanta. Se maneja despacio, no se adelanta en las curvas y se toca la corneta al pasar por donde murió alguien. Las Sombras dicen que la Mancha se dormiría para siempre si alguien leyera en voz alta, en la curva, los nombres de todos los que se llevó. Nadie tiene la lista entera.])

#ficha[
  *Plantilla:* Espacio Destrozado

  *Motivación:* Que no lleguen. Ni al mar ni a la casa.

  *Reserva Principal:* 10 (Hacer patinar, atraer conductores, volver)

  *Reserva Secundaria:* 8 (Esconderse en el asfalto, desorientar)

  *Reserva de Desesperación:* 5

  *Mejoras:* +2 Hacer patinar, +2 Volver

  *Defensa:* 3

  *Integridad:* 2

  *Heridas:* 9

  *Armadura:* 0

  *Iniciativa:* 5

  *Cualidades:* Escenario Desesperado, Invulnerabilidad, Laberíntico, Reanimación (los nombres de sus muertos), Vulnerabilidad (los nombres de sus muertos)

  *Poderes Temibles:* Alterar Ambiente x2, Halar x1, Impulso Destructor x2

  *Especial:* Ventaja de Velocidad +2. Sus Poderes Temibles alcanzan a la vez a todos los vehículos de la escena.
]

#field([Ganchos], [])

#bullets(
  [Anoche patinó un camión cisterna en la bajada, y la Guardia encontró la mancha en el asfalto. En la mañana ya no estaba. El chofer, vivo de milagro, dice que antes de patinar vio en el asfalto, a la luz de los faros, las caras de los que ya se llevó.],
  [Una señora de Catia La Mar lleva veinticuatro años juntando en un cuaderno los nombres de los muertos de la mancha: recortes, esquelas, lo que le cuentan. Su hijo fue el primero. Le faltan muchos, y la mancha ha vuelto.],
)

=== Los fantasmas del Metro

Los que trabajan en el Metro lo cuentan con la condición de que no se sepa quién lo dijo. En Colegio de Ingenieros, a la hora del último tren, una novia con velo espera en el andén a un novio que no llegó: dicen que era una odontóloga a la que dejaron plantada. En Maternidad, una niña sin ojos pregunta por su mamá. En Gato Negro, un técnico que murió electrocutado sigue revisando la vía, y en el patio de Propatria un mecánico trabaja de noche en trenes que no están. Son cuentos, y los cuenta hasta la gente que no cree en nada.

#field([Dónde se cuenta], [En las estaciones de las líneas 1 y 2, y en los patios donde duermen los trenes.])

Para los Malditos son Espectros (#lr(<c8-ES-07520>)), atados a su estación y a su hora, que repiten lo que hacían. Casi todos son Escalofríos, y si nadie los molesta no molestan a nadie. La novia de Colegio de Ingenieros es un Espanto, y no le gustan los hombres que llegan tarde.

#field([Ganchos], [])

#bullets(
  [Un operador del último tren de la línea 1 vio a la novia subir en Colegio de Ingenieros. No se bajó en ninguna estación, y en el vagón ya no estaba. Desde esa noche, una pasajera distinta se queda dormida cada noche en el mismo asiento y no hay manera de despertarla hasta Propatria.],
  [Los Zeds quieren al técnico de Gato Negro: un muerto que conoce cada cable del Metro vale mucho. Los Gaki, que comen fantasmas, también lo quieren. El técnico solo quiere terminar su turno.],
)

// «Los Venadores» (Jose, 2026-12-07): the Venadores with a capital V as the Guía's antagonists only, never as
// characters to play (that waits for the Spanish Player's Guide), and very few: three in the city, and at least one
// rumour for each of their five branches, which stay rumours. The five names are Jose's. «El deber» is the bond in a
// few lines for the fichas; the fichas are the Core's Venadores (Espanto, Terror) and Hermanas de la Cruz (Terror).
// Written by Claude for Jose's review; names and people invented.
== Los Venadores

En Caracas, cualquiera que caza Malditos es un venador (ver «Los que cazan a los Malditos»). Los Venadores, con mayúscula, son otra cosa: una organización que nació en Europa en el siglo XVII, cuando cazadores de varios países decidieron compartir lo que sabían, y que hoy tiene gente en medio mundo y un dinero que nadie sabe de dónde sale. Tiene cinco ramas, que se llevan mal entre sí. Los Árbitros buscan una cura y prefieren un Maldito amigo a uno muerto. La Última Legión caza por contrato. El Ministerio de la Retribución sirve a Roma. Némesis mata todo lo que pueda ser un monstruo. Y el Underground observa, anota y se lleva lo que quiere estudiar. Lo que se sabe de ellos lo cuentan los Proscritos que llegan huyendo de otras ciudades, y los Nefilim lo apuntan en sus libros.

Casi todos los Malditos de Caracas creen que son un cuento. No lo son, pero aquí casi no hay. Ninguna de las cinco tiene sede en la ciudad: la última, del Underground, cerró en diciembre de 1999, cuando el agua se llevó en Vargas al Círculo que trabajaba en la costa, y desde entonces lo más cerca que tienen es Bogotá. En 2010 hay en Caracas tres Venadores, y ninguno sabe de los otros dos: una periodista de sucesos, una de las Hermanas de la Cruz y un contratista que caza para quien le pague. Lo que los Malditos saben de ellos son rumores:

#bullets(
  [Que hay alguien en la ciudad, un médico según unos y un cura según otros, que les ofrece a los Malditos una cura, y que detrás están los Árbitros.],
  [Que la Última Legión tiene a alguien en Caracas, y que cualquiera con dólares puede contratarlo.],
  [Que las Hermanas de la Cruz no le rinden cuentas al arzobispo sino a Roma, al Ministerio de la Retribución, y que una de ellas esconde algo.],
  [Que Némesis pasó por Caracas hace unos años, y que desde entonces hay liminalidades abiertas que nadie se atreve a cerrar. Otros dicen que se abrieron solas.],
  [Que a algunos de los Malditos que desaparecen se los lleva el Underground para estudiarlos.],
)

*El deber.* Los Venadores no escogen a quién cazar. Una maldición amarra a cada uno a un Maldito, a veces porque ese Maldito le hizo algo y a veces solo porque estaba demasiado cerca cuando algo salió mal: ese es su deber. Cuando lo cumple, acabando con su Maldito o salvando a sus víctimas, el amarre se suelta, y sin este la maldición se lo va comiendo hasta que encuentra otro deber. Cada rama tiene su manera de buscarlo: los Árbitros se hacen amigos de un Maldito; la Última Legión ayuda a un Maldito a salirse con la suya; el Ministerio de la Retribución sangra en el ritual de un Maldito; Némesis abre a la fuerza, sin magia, una liminalidad cerrada; el Underground pasa una noche entera dentro de una liminalidad. Por eso un Venador sin deber es lo más peligroso que hay: hace lo que nadie espera.

En la práctica un Venador amarrado tiene una Mejora +1 para rastrear, emboscar, tenderle una trampa o atacar a su Maldito, y una vez por escena, contra un hechizo de sintonía Emocional o Psíquica, 1 armadura con la etiqueta Resistencia Mágica. Sin amarre pierde las dos cosas, y su Reserva Principal baja 1 por cada mes que pase sin él; si llega a 0, muere. Se recupera completamente cuando se amarra a otro Maldito.

=== Belkis Ochoa

Belkis Ochoa lleva quince años en la acera de la morgue de Bello Monte. Es periodista de sucesos y cuenta los cuerpos que entran, porque el gobierno ya no da las cifras (ver «La morgue de Bello Monte»). Lleva además otra cuenta, que no publica: los muertos que no cuadran. El que llegó sin una gota de sangre, el que tenía mordiscos que no eran de perro, la muchacha que salió caminando. Cada mes manda esa cuenta por correo electrónico a una dirección de Bogotá, y hace años que nadie le contesta.

Es del Underground, y caza sola desde diciembre de 1999, cuando el resto de su Círculo siguió algo extraño quebrada abajo hasta Carmen de Uria, y la crecida se los llevó a todos. Ella se había quedado en Caracas cerrando una nota. Los Venadores dicen que el que caza solo termina siendo lo que caza, y Belkis lleva once años sola. Cada vez que se queda sin deber baja a Carmen de Uria y pasa la noche entre las luces del pueblo que ya no existe, buscando a los suyos en la calle de 1999 (ver «Carmen de Uria»). La última vez, en una esquina, uno de ellos, seco, le preguntó si ya había terminado la nota.

Belkis no dispara. Lo suyo es investigar y publicar, que es lo que más temen los Malditos de una ciudad donde no se calienta la zona. Les paga favores a los empleados de la morgue y a los choferes de las funerarias, y a dos o tres de los que escriben en El Muro les manda, en privado, una dirección y una hora. Ahora que le está siendo cada vez más difícil publicar en la prensa, empieza a pensar que tendrá que hacerlo ella misma de alguna manera.

#ficha[
  *Plantilla:* Espanto

  *Motivación:* Ventilar crímenes misteriosos.

  *Reserva Principal:* 8 (Investigar, hacer hablar a la gente, pasar inadvertida)

  *Reserva Secundaria:* 6 (Fotografiar, conocer la morgue por dentro)

  *Reserva de Desesperación:* 4

  *Mejoras:* +1 Encontrar rastro de evidencia

  *Defensa:* 2

  *Integridad:* 1

  *Heridas:* 4

  *Armadura:* 0

  *Iniciativa:* 4

  *Cualidades:* Atento

  *Poderes Temibles:* Aumento Desesperado x1, Generar (Venadores) x1

  *Especial:* El deber (ver arriba). Los venadores que genera son muchachos de El Muro que llegan a la dirección que ella les mandó.

  *Especial:* Si sale de una escena con una foto o una grabación de lo que vio, la publica. Hasta que la nota se olvide, los personajes que salen en ella sufren una Complicación Moderada en toda acción para pasar inadvertidos en Caracas.
]

=== La hermana Escolástica

Las Hermanas de la Cruz de Caracas son cinco, y la hermana Escolástica es la única venezolana (ver «Los que cazan a los Malditos»). Nació en Carora, y tenía quince años cuando un ser extraño se llevó a su hermano bebé. Desde esa noche sintió hacia dónde estaba ese ser. Años después lo encontró en Barquisimeto, y unas monjas la ayudaron a rescatar a su hermano y a darle fin al secuestrador. Luego de eso la reclutaron y se la llevaron a Roma: eran del Ministerio de la Retribución. Ella cree que el deber es la mano de Dios, y el Ministerio nunca le ha dicho otra cosa.

Años después volvió a sentir lo mismo que aquella noche en Carora, esta vez desde Roma y hacia Venezuela. Pidió regresar, y la asignaron al convento de Caracas.

Usa las Hermanas de la Cruz (#lr(<c8-ES-07007>)), en la columna de Terror, con el deber. Si se queda sin él, tampoco puede usar Exorcismo ni La Marca del Diablo.

=== Darío Lira

Darío Lira se fue de Maracaibo en 1999 a trabajar de escolta en Houston, y desde 2004 es de la Última Legión: caza por contrato, cobra en dólares y no pregunta. En 2008 volvió, porque en Caracas, dice, nunca falta trabajo. Trajo a Itzel Saldaña, una panameña que es su mano derecha y su novia, y a dos pistoleros a sueldo: el argentino Facundo Bertolotti y Wade Novak, un gringo que no habla español.  Desde entonces viven en un aparthotel de Sabana Grande. De cara a la calle, Darío tiene una pequeña empresa de escoltas (ver «Escoltas») y los tres son sus empleados. 

La Última Legión acepta trabajos de cualquiera que pague, Malditos incluidos, y no por el dinero: ayudar a un Maldito a salirse con la suya es su manera de encontrar el próximo deber, que casi siempre resulta ser alguien más grande que el cliente. 

#ficha[
  *Plantilla:* Terror

  *Motivación:* Cumplir el contrato y cobrar.

  *Reserva Principal:* 10 (Comandar, armas de fuego, emboscar)

  *Reserva Secundaria:* 8 (Conseguir lo que haga falta, conocimiento de [Familia])

  *Reserva de Desesperación:* 5

  *Mejoras:* +1 Explosivos, +1 Emboscar

  *Defensa:* 4 (de armadura)

  *Integridad:* 2

  *Heridas:* 7

  *Armadura:* 1 (Ocultable, Ajustada)

  *Iniciativa:* 5

  *Cualidades:* Atento, Inmunidad (Miedo)

  *Poderes Temibles:* Salto de Iniciativa x1, Habilidad Compartida x2, Generar (Venadores) x2

  *Especial:* El deber (ver arriba).

  *Especial:* Sus tres empleados son venadores del Libro de Reglas (#lr(<c8-ES-07061>)), sin deber: Itzel, en la columna de Espanto; Facundo y Wade, en la de Escalofrío. Ellos dos son los venadores que genera; si hacen falta más, son pistoleros que contrata para la noche.

  *Especial:* Como los venadores del Libro de Reglas, sus armas tienen la etiqueta _Mortal_ contra la Familia de su objetivo, que el cliente le enseñó a conocer.
]
