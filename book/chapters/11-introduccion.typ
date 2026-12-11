// Capítulo uno: Introducción. Keep the chapter an even number of pages (now 4: opener, fiction and two of text): it
// goes first, and an odd count would move every later page to the other side.
#import "../template.typ": *

#chapter-opener(
  number: [Capítulo uno],
  title: [Introducción],
  theme: "purple",
  art: "avila-incendio-ojos-2010",
  focus: (0.26, 0.5),
  fiction: [
    Mija, aquí todo bien. \
    Anoche se quemó el Ávila otra vez: \
    desde el balcón se veía la candela \
    bajando por el cerro como una procesión. \
    Se fue la luz a las ocho \
    y volvió a las once. \
    La señora del 4-B dice \
    que vio a su difunto en la escalera; \
    yo le dije que eso es el calor. \
    El conserje le puso cadena al portón. \
    Le prendí una vela a José Gregorio \
    y otra por si acaso. \
    No te preocupes por nosotros. \
    Aunque me haces falta, aquí nadie está solo: \
    nos cuidamos entre todos.
  ],
)

= Introducción

_Caracas 2010_ es un escenario para _Curseborne_: la ciudad de Caracas y sus alrededores en el año 2010, listo para que un Guía Narrativo pueda soltar aquí a un Círculo de Malditos y ver qué pasa. Es la ciudad real, con sus calles, su montaña, su historia y sus problemas. Y es también la ciudad de las maldiciones: la de las Familias de Malditos que se reparten las torres y los cerros, la de los espantos que se suben a la camioneta, la de los muertos que no terminan de irse y la de los vecinos que, a pesar de todo, se siguen cuidando entre ellos.

Este libro no es una guía de turismo ni un libro de historia, aunque tiene un poco de ambos y mucho de fantasía. Es una caja de herramientas: lugares listos para usar, la gente que vive en ellos, sus amenazas, sus problemas y comienzos de historias. No hace falta leerlo de corrido ni usarlo entero. Basta con abrirlo en el lugar donde va a pasar la próxima escena.

== Qué hay en este libro

#bullets(
  [*Capítulo uno, «Introducción».* Este capítulo: cómo está hecho el libro, el tono, el año y las reglas que sigue.],
  [*Capítulo dos, «Bienvenidos a Caracas».* La ciudad dos veces. «Caracas, 2010» cuenta la que ven los mundanos: el valle y la costa, cuatro siglos de historia, el año 2010, cómo se mueve la gente y cómo habla. «La Caracas de los Malditos» cuenta la que ven los Malditos: cuántos son, las reglas que se han dado, el terreno neutral, las Familias, los mayores, los que los cazan y la maldición de la ciudad.],
  [*Capítulo tres, «El Recorrido».* El corazón del libro: más de ochenta lugares repartidos en ocho zonas: El Centro, El Oeste, El Sur, El Este, Los Cerros, El Ávila, El Litoral y La periferia. Empieza explicando cómo se lee un lugar; después, cada zona abre con sus Malditos y sus reglas, y sigue con sus lugares.],
  [*Capítulo cuatro, «Territorios de los Malditos».* Lo que el Recorrido no cuenta: las roscas, los grupos secretos que juntan a muchos de los mayores de distintas Familias de Malditos para repartirse la ciudad, con sus territorios, y los lugares que todas quieren.],
  [*Capítulo cinco, «Personas y amenazas».* La gente de la ciudad con la que se cruzan los Malditos, ocho de los mayores y los espantos que cuenta la ciudad, de la vieja Caracas, del llano y de ahora.],
  [*Capítulo seis, «Historias».* Tablas para sacar una semilla de historia en un minuto, cinco historias largas que enlazan lugares del Recorrido y un calendario del año con los ganchos que tienen fecha.],
  [*Apéndices.* Mapas de la región, el valle, El Centro y el Metro de 2010.],
)

== Una caja de herramientas

Cada lugar del Recorrido es autocontenido. Se lee en minutos, antes de la sesión o en medio de ella, y tiene lo necesario para una escena: lo que se ve al llegar, quién manda, qué puede salir mal y qué se puede ganar. Los lugares se citan unos a otros, lo que le da al Guía Narrativo opciones para seguir con agilidad en otro lugar: #context if target() == "html" [cuando el texto dice «ver» y un nombre entre comillas, ese nombre es un lugar del Recorrido o una sección de otro capítulo.] else [la página entre paréntesis, como «(pág. 31)», es la del lugar o la sección que se cita, y en el PDF lleva a ella con un clic.]

Nada de lo que dice este libro es obligatorio. Si una Familia no le sirve a tu historia, sácala de la ciudad; si un mayor te estorba, que se muera; si algo de lo escrito no te sirve, cámbialo. Cambia nombres, cambia lugares de dueño, adelanta o atrasa lo que pasa durante el año. Cada mesa es distinta, y debe serlo: este libro solo es una ayuda como punto de partida.

No hace falta preparar la ciudad entera. Basta con la zona más cercana a la vida de los personajes, donde viven, trabajan o estudian: las demás pueden esperar a que la historia las pida. También puedes abrir el libro en un gancho que te guste y dejar que la historia se desarrolle a partir de allí.

#sidebar(title: [Algunas maneras de empezar])[
  #set par(first-line-indent: 0pt, spacing: 7pt)
  *Recién llegados.* Los personajes acaban de llegar a Caracas, o acaban de despertar a su maldición, y nadie les ha explicado cómo funciona la ciudad. Aprenden las reglas rompiéndolas (ver «Las reglas de la ciudad»).

  *La tregua rota.* Las tres grandes treguas de la ciudad se rompen (ver «Las treguas rotas»). Alguien le pide al Círculo que investigue. Cada respuesta enciende un conflicto distinto.

  *Un año entero.* Una historia por mes, de enero a diciembre, con el calendario de fondo: la devaluación, el Ávila en llamas, el Bicentenario, el ataúd del Libertador, las lluvias (ver «2010, mes a mes» y «Un año de historias»). La ciudad cambia aunque los personajes no hagan nada.

  *Un solo lugar.* Desarrolla toda la crónica sobre un lugar grande y la gente que allí vive: un barrio, un bloque o un puerto alcanzan para años de juego (ver «Los barrios de Petare», «El 23 de Enero» o «El puerto de La Guaira»).
]

#art-top("centro-luna", focus: (0.5, 0.5))

== El tono

Este libro intenta contar el miedo a la manera de lo que los críticos han llamado «nuevo gótico latinoamericano» (ver «Fuentes de inspiración»): un miedo que no viene de castillos ni de condes extranjeros, sino de la vida de todos los días. En esta Caracas el horror empieza en lo real, en la cola, el apagón, la reja, el portón con cadena y la noticia del lunes, y lo extraño llega luego, solapado y sin anunciarse. Unas pocas ideas lo sostienen:

#bullets(
  [*Lo real primero.* La mayoría de las cosas arrancan de lo mundano. Lo extraño entra por los bordes. Muchas veces no crea nada nuevo: solo hace visible lo que ya estaba ahí.],
  [*Cada horror tiene su lugar y su herida.* Ningún mal es vago. Cada amenaza está atada a una esquina, una curva o una estación, y a algo que la ciudad no ha terminado de sanar.],
  [*Una voz tranquila.* Las cosas terribles se cuentan sin adjetivos y sin exclamaciones, como en la página de sucesos: muchas veces lo que asusta es lo normal que parece el mal.],
  [*La casa no protege.* Las rejas, las garitas y los portones prometen seguridad, y a veces dejan encerrado al que está adentro con lo que no debía entrar.],
  [*La fe de la gente no es el enemigo.* José Gregorio, María Lionza, los santeros, los espiritistas, las iglesias y los templos evangélicos son parte de la ciudad, y en este libro nunca son el monstruo. El monstruo es el que los explota para su provecho.],
  [*Muchas veces hay dos lecturas.* Para cada cosa extraña puede haber una explicación mundana y otra que no lo es. No hace falta cerrar todos los misterios.],
  [*La esperanza se comparte y cuesta.* No hay milagros gratis. Hay vecinos que se organizan, promesas que se pagan y dones que duelen pero sirven. El mundo de este libro es un mundo de maldiciones y esperanza. Muchos Malditos combaten las maldiciones con la suya propia. La resiliencia es parte de la ciudad.],
  [*Se vale reír.* El humor negro es caraqueño, y la ciudad se ríe de lo que le duele. Nunca a costa de las víctimas.],
)

== El año 2010

El presente de este libro está enmarcado en el año 2010. Una crónica puede empezar en cualquier mes y durar lo que haga falta, y lo que le pasa a la ciudad durante el año (el agua por turnos y los apagones, el Ávila en llamas, el Bicentenario, las elecciones de septiembre, las lluvias del final) puede caerles encima a los personajes en el orden en que ocurrió o quedarse de fondo. Las fechas están en el capítulo dos (ver «2010, mes a mes»). Pero también este libro puede usarse para conocer la Caracas de los Malditos en cualquier otra fecha cercana al 2010 sin mucho esfuerzo.

Si usas el 2010, nadie sabe cómo van a terminar las cosas. El 2010 y el futuro en la crónica puede ser tan parecido o tan distinto a lo que aquí se cuenta como decidan el Guía Narrativo y sus jugadores. Lo que sí presenta el año es el aire de la Caracas del 2010: el del Bicentenario y el de los apagones, el de los que celebran y el de los que hacen las maletas.

Con los mitos y leyendas nos tomamos muchas libertades. Algunos vienen de la colonia, otros son contemporáneos, incluso de después de 2010, y otros nacieron en este libro. Pero en esta Caracas, más supersticiosa incluso que la real, muchas se cuentan con frecuencia, en las esquinas, en los velorios y en las camionetas.

== Lo real y lo imaginado

Los lugares, las calles, los edificios, las instituciones y la historia de este libro parten de la Caracas real, y la siguen de cerca. Pero el libro no pretende ser un retrato exacto: es ficción, y se toma muchas libertades. Muchos detalles son inventados, pero quisimos hacerlos verosímiles. Aun así, la base del libro es contar las cosas lo más parecidas posible a como eran en 2010.

La gente es otra cosa. Muchas figuras históricas aparecen por su nombre, pero otras, en especial los cargos políticos, aparecen solo por ese cargo: el presidente, el alcalde, el gobernador. Todos los demás —los Malditos y otros seres mágicos, los vecinos, los policías, los brujos y los muertos— son inventados. Si alguno se parece a alguien, es coincidencia. Caracas es una ciudad grande llena de gente.

Los mitos y leyendas de este libro mezclan tres cosas: lo que el material publicado por Onyx Path Publishing establece sobre el mundo de Curseborne; mitos y leyendas que existen en Venezuela y en otras partes, sobre todo en América Latina; y creaciones propias, que tratan de encajar en esa mezcla de caraqueñidad y el mundo de Curseborne.

En 2010 Caracas está partida en dos por la política, y en cualquier mesa de juego, en especial con gente relacionada con la ciudad, esto puede ser delicado. Este libro no escoge bando. La política aparece como aparece en la vida de la gente, en las colas, en las marchas y en las discusiones de sobremesa, y los Malditos, que tienen sus propios problemas, la aprovechan o la sufren como todo el mundo.

== Con cuidado

Este libro toca heridas reales: la política venezolana, la tragedia de Vargas en 1999, el Caracazo de 1989, los secuestros, los muertos de cada fin de semana: detrás de cada una hay víctimas y familias de verdad, muchas todavía vivas, y quizás alguna sentada a tu mesa. El libro no las esquiva, porque una Caracas sin ellas sería mentira, pero no las convierte en monstruos ni en decorado: ninguna víctima real tiene nombre en estas páginas, y los espantos que rondan esos lugares son inventados. Haz lo mismo.

Los barrios tampoco son decorado de miedo. Allí vive buena parte de la ciudad, allí está buena parte de su música y de sus santos, y en este libro tienen tantas esperanzas como heridas.

Antes de empezar, habla con tus jugadores de lo que no quieren ver en la mesa, y qué herramientas, de necesitar alguna, pueden emplear, como recomienda el Libro de Reglas (#lr(<c7-ES-05794>)). Una historia de terror en una ciudad real funciona mejor cuando todos saben que pueden pararla.

== Fuentes de inspiración

Este libro le debe su tono a los escritores y cineastas que contaron el miedo de América Latina desde la violencia de todos los días, la casa que no protege, los muertos que no se van y la fe con que la gente se defiende. Y le debe su ciudad a los novelistas, folcloristas y cronistas que miraron a Caracas de noche. Estas son algunas de sus fuentes.

=== Del gótico latinoamericano

#bullets(
  [Mariana Enríquez, _Las cosas que perdimos en el fuego_ (2016): villas, policías, santos populares y adolescentes; el modelo del terror urbano.],
  [Fernanda Melchor, _Temporada de huracanes_ (2017): un pueblo pobre del golfo de México, el asesinato de una bruja y un torrente de voces.],
  [Dolores Reyes, _Cometierra_ (2019): una muchacha que come tierra y ve a los desaparecidos; un don que duele y que sirve.],
  [María Fernanda Ampuero, _Pelea de gallos_ (2018): la familia y la casa como lugar del horror.],
  [Mónica Ojeda, _Las voladoras_ (2020): el miedo atado a la montaña.],
  [Gabriela Cabezón Cámara, _La Virgen Cabeza_ (2009): una villa, su Virgen y la comunidad que se organiza alrededor de ella.],
  [Rita Indiana, _La mucama de Omicunlé_ (2015): una capital del Caribe, la santería y el desastre.],
  [Carlos Fuentes, _Aura_ (1962), y Julio Cortázar, «Casa tomada» (1946): la casa vieja que se queda con sus habitantes.],
)

=== De Venezuela

#bullets(
  [Rodrigo Blanco Calderón, _The Night_ (2016): Caracas a oscuras en los apagones de 2010, «un gótico profundamente realista»; y _Simpatía_ (2021): una casa de familia llena de los perros que dejaron los que se fueron.],
  [Michelle Roche Rodríguez, _Malasangre_ (2020): una muchacha de la Caracas de Gómez que hereda la sed de sangre de su padre.],
  [Karina Sainz Borgo, _La hija de la española_ (2019): una Caracas que se desmorona y una vecina muerta.],
  [Alberto Barrera Tyszka, _Patria o muerte_ (2015): un edificio de Caracas a la espera de noticias de un enfermo.],
  [Israel Centeno, _Criaturas de la noche_ (2000): cuentos de terror en el Ávila.],
  [Ana Teresa Torres, _Doña Inés contra el olvido_ (1992): una mantuana muerta que pleitea por sus tierras durante tres siglos.],
  [Juan Carlos Méndez Guédez, _La ola detenida_ (2017): una detective venezolana y marialioncera busca en Madrid a una desaparecida, y el rastro la lleva de vuelta a Caracas.],
  [Gustavo Valle, _Bajo tierra_ (2009): un viaje por el subsuelo de Caracas a finales de 1999.],
  [Julio Garmendia, _La tienda de muñecos_ (1927), y José Antonio Ramos Sucre, _La torre de Timón_ (1925): lo extraño y lo fúnebre en las letras venezolanas.],
)

=== Cine y televisión

#bullets(
  [_Secuestro Express_ (Jonathan Jakubowicz, 2005): una noche de secuestro por Caracas.],
  [_La hora cero_ (Diego Velasco, 2010): un sicario toma una clínica durante la huelga de médicos de 1996.],
  [_La casa del fin de los tiempos_ (Alejandro Hidalgo, 2013): la casa embrujada del cine venezolano.],
  [_El chico que miente_ (Marité Ugás, 2011): un muchacho busca en la costa a la madre que perdió en la tragedia de Vargas.],
  [_Pelo malo_ (Mariana Rondón, 2013) y _La soledad_ (Jorge Thielen Armand, 2016): el bloque y la casa que se cae.],
  [_Por estas calles_ (RCTV, 1992–1994): la impunidad del barrio y el expolicía que mata a los que llama «irrecuperables».],
  [_Vuelven_ (Issa López, 2017) y _La Llorona_ (Jayro Bustamante, 2019): fantasmas que piden justicia.],
  [_Pura sangre_ (Luis Ospina, 1982): el gótico tropical de Cali, donde el vampiro es el dueño del ingenio.],
)

=== Folclore y crónica

#bullets(
  [Mercedes Franco, _Diccionario de fantasmas, misterios y leyendas de Venezuela_ (2002).],
  [Carmen Clemente Travieso, _Las esquinas de Caracas_ (1956) y _Anécdotas y leyendas de la vieja Caracas_ (1971).],
  [Arístides Rojas, _Crónica de Caracas_ (1946), y Enrique Bernardo Núñez, _La ciudad de los techos rojos_ (1947).],
  [Rafael Strauss, _Diccionario de cultura popular_ (1999) y _El diablo en Venezuela_ (2004).],
  [Francisco Franco Graterol, _Muertos, fantasmas y héroes_ (2009), y Angelina Pollak-Eltz, _Las ánimas milagrosas en Venezuela_ (1989): las ánimas, las promesas y los muertos que ayudan o cobran.],
  [Francisco Ferrándiz, _Escenarios del cuerpo_ (2004): María Lionza y la Corte Malandra en los barrios.],
  [Aquiles Nazoa, _Caracas física y espiritual_ (1967).],
)
