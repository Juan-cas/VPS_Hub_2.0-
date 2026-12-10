-- VPS Hub: level-up congratulations and inactive purge texts, ported from VPS Hermandad (own addon of
-- Viejos pero Sabrosos). Spanish texts on purpose: {n} = player, {l} = level, {yo} = you.
local _, ns = ...
local A = { CHEERS = {} }

-- ===== Messages.lua (VPS Hermandad) =====
-- VPS Hermandad · mensajes para felicitar las subidas de nivel
-- {n} = nombre de quien sube · {l} = nivel nuevo. Máximo 255 letras una vez rellenos.

A.CHEERS.fun = {
    -- Viejos pero Sabrosos ------------------------------------------------------
    "¡Nivel {l}, {n}! Como el buen vino: cuanto más viejo, más sabroso. ¡Salud!",
    "¡{n} sube a nivel {l}! Viejos pero sabrosos, y cada día más peligrosos.",
    "¡Enhorabuena, {n}! Nivel {l} y sin despeinarte... bueno, lo que queda de pelo.",
    "Nivel {l} para {n}. ¡La experiencia no se compra, se farmea!",
    "¡Felicidades, {n}! Nivel {l}. Esto se celebra con un carajillo en la posada.",
    "¡{n}, nivel {l}! Ni el reúma te para. ¡Así se hace!",
    "¡Arriba ese nivel {l}, {n}! Que la juventud está sobrevalorada.",
    "¡Nivel {l}! {n}, tienes más experiencia que un abuelo contando batallitas.",
    "¡Bravo, {n}! Nivel {l}. Los Viejos pero Sabrosos estamos orgullosos.",
    "¡{n} ya es nivel {l}! Despacito y con buena letra, como se hacían las cosas antes.",
    "Nivel {l}, {n}. Dicen que con la edad se pierde reflejos... ¡mentira!",
    "¡Felicidades por el {l}, {n}! Tu dentadura postiza brilla de orgullo.",
    "¡{n} sube al {l}! Esto merece una partida de dominó en Orgrimmar.",
    "¡Nivel {l}! {n}, en mis tiempos esto se subía a pie y cuesta arriba. ¡Y tú lo has hecho!",
    "¡Enhorabuena, {n}! Nivel {l}. Ni la siesta te ha frenado.",
    "¡{n}, nivel {l}! Hoy toca cocido para celebrarlo.",
    "¡Qué bárbaro, {n}! Nivel {l}. Ponte las gafas de cerca para leer tus nuevos hechizos.",
    "¡Nivel {l} para {n}! Viejo no, ¡vintage!",
    "¡{n} sube a {l}! La hermandad entera aplaude... los que no se han dormido en el sofá.",
    "¡Felicidades, {n}! Nivel {l}. Con la experiencia que llevas, ya podrías dar clases en el Imserso de Azeroth.",
    "¡Nivel {l}, {n}! Las canas son puntos de experiencia que se ven.",
    "¡Bien, {n}! Nivel {l}. Nada como la sabiduría de los años... y un buen botín.",
    "¡{n}, nivel {l}! Ni las rodillas que crujen pueden con tus ganas.",
    "¡Enhorabuena por el {l}, {n}! Hoy invitas tú a las rosquillas.",
    "¡Nivel {l}! {n}, sigues siendo el más sabroso de la posada.",
    "¡{n} ya va por el {l}! Lento pero seguro, como la tortuga más sabrosa de Azeroth.",
    "¡Felicidades, {n}! Nivel {l}. El bastón de abuelo ahora pega más fuerte.",
    "¡Nivel {l}, {n}! Más curtido que un cuero de kodo.",
    "¡{n}, nivel {l}! Antes de cenar a las ocho, otro nivel. ¡Qué disciplina!",
    "¡Nivel {l}! {n}, tus nietos estarían orgullosos. Y los orcos también.",
    "¡Felicidades, {n}! Nivel {l} conseguido sin perder las zapatillas de andar por casa.",
    "¡{n} sube al {l}! Ya puedes presumir en la tertulia del bar.",
    "¡Nivel {l}, {n}! La edad es solo un número; el nivel también, pero este es más alto.",
    "¡Grande, {n}! Nivel {l}. Te has ganado una manta y un caldito.",
    "¡{n}, nivel {l}! Que no te digan que los viejos no saben jugar.",
    "¡Nivel {l}! {n} demuestra que los clásicos nunca pasan de moda.",
    "¡Felicidades por el nivel {l}, {n}! Ni la ciática te detiene.",
    "¡{n} ya es nivel {l}! Más sabroso que un pan con tomate y aceite.",
    "¡Nivel {l}, {n}! Tienes más vidas que el abuelo del pueblo.",
    "¡Enhorabuena, {n}! Nivel {l}. Hoy toca bingo para celebrarlo.",
    "¡{n}, nivel {l}! En la hermandad se madura como el queso: con tiempo y mucho sabor.",
    "¡Nivel {l} para {n}! Que siga la racha, que la noche es joven aunque nosotros no.",
    "¡{n} sube a nivel {l}! Ya sabía yo que eras de los buenos, de los de antes.",
    "¡Felicidades, {n}! Nivel {l}. Recuerda tomarte la pastilla antes de la próxima mazmorra.",
    "¡Nivel {l}! {n}, tu personaje crece más rápido que la factura de la luz.",
    "¡{n}, nivel {l}! Te has ganado un banco al sol en la plaza de Orgrimmar.",
    "¡Bravo, {n}! Nivel {l}. Los jóvenes que tomen nota.",
    "¡Nivel {l}, {n}! Con estas manos ya no se teje, se lanzan hechizos.",
    "¡{n} ya va por el {l}! Sabroso por fuera, legendario por dentro.",
    "¡Felicidades por el {l}, {n}! Que nos dure la salud y el botín.",
    "¡Nivel {l}! {n}, a este paso te jubilas en nivel 60.",
    "¡{n}, nivel {l}! Más experiencia que el portero de un bar de pueblo.",
    "¡Enhorabuena, {n}! Nivel {l}. Hoy te dejamos elegir el canal de la tele.",
    "¡Nivel {l} para {n}! Ni un paso atrás, salvo para coger carrerilla.",
    "¡{n} sube al {l}! Cuidado, que los abuelos de esta hermandad muerden... con dentadura de mithril.",
    "¡Felicidades, {n}! Nivel {l}. Esta noche se duerme del tirón, que te lo has ganado.",
    "¡Nivel {l}, {n}! Si la experiencia es un grado, tú ya eres catedrático.",
    "¡{n}, nivel {l}! ¡Qué arte! Como las croquetas de la abuela.",
    "¡Nivel {l}! {n}, que no decaiga, que aún nos quedan muchas batallitas que contar.",
    "¡{n} ya es nivel {l}! Para algo somos Viejos pero Sabrosos.",
    "¡Bien hecho, {n}! Nivel {l}. Los años te han dado puntería.",
    "¡Nivel {l}, {n}! Ni el GPS te hace falta: tú te conoces Azeroth de memoria.",
    "¡Felicidades por el nivel {l}, {n}! Te has ganado unas zapatillas nuevas para correr por Durotar.",
    "¡{n}, nivel {l}! Hoy no hay quien te tosa... salvo el abuelo de la esquina.",
    "¡Nivel {l} para {n}! Experiencia de veterano, ganas de novato.",
    "¡{n} sube al {l}! Ya puedes contarlo en la cola del centro de salud.",
    "¡Enhorabuena, {n}! Nivel {l}. Con cada nivel, más sabroso.",
    "¡Nivel {l}! {n}, tú no envejeces, subes de nivel.",
    "¡{n}, nivel {l}! Como los vinilos: suenas mejor con los años.",
    "¡Felicidades, {n}! Nivel {l}. El sillón te echa de menos, pero Azeroth te necesita.",
    "¡Nivel {l}, {n}! Con calma, sin prisa y sin pausa.",
    "¡{n} ya va por el {l}! Si te vieran en el hogar del jubilado...",
    "¡Bravo, {n}! Nivel {l}. Los Viejos pero Sabrosos nunca se rinden.",
    "¡Nivel {l} para {n}! El que madruga sube de nivel. Y el que trasnocha, también.",
    "¡{n}, nivel {l}! Te has ganado un buen chocolate con churros.",
    "¡Felicidades por el {l}, {n}! Más fuerte que el café de la abuela.",
    "¡Nivel {l}! {n}, hoy brillas más que la calva del Consejo.",
    "¡{n} sube a nivel {l}! Que tiemblen los jabalíes de Durotar.",
    "¡Enhorabuena, {n}! Nivel {l}. Viejo zorro, sabroso guerrero.",
    "¡Nivel {l}, {n}! Ni la humedad de los Humedales te oxida.",
    "¡{n}, nivel {l}! Abuelo que juega, abuelo que no se oxida.",
    "¡Felicidades, {n}! Nivel {l}. Esto en mis tiempos se celebraba con gaseosa.",
    "¡Nivel {l} para {n}! La sabiduría de los mayores, ahora con más puntos de vida.",
    "¡{n} ya es nivel {l}! Pocos jóvenes aguantan tu ritmo.",
    "¡Bien, {n}! Nivel {l}. Hoy te mereces sentarte en el mejor sitio de la posada.",
    "¡Nivel {l}! {n}, estás más en forma que un orco recién salido del cuartel.",
    "¡{n}, nivel {l}! Que la artrosis no te quite la sonrisa.",
    "¡Felicidades por el nivel {l}, {n}! Ya puedes presumir en el grupo de WhatsApp de la familia.",
    "¡Nivel {l}, {n}! Sabroso hoy, sabroso mañana, sabroso siempre.",
    "¡{n} sube al {l}! Las batallitas que vas a poder contar a tus nietos...",
    "¡Enhorabuena, {n}! Nivel {l}. Hasta la Piedra de hogar está orgullosa de ti.",
    "¡Nivel {l} para {n}! Con más tablas que un carpintero.",
    "¡{n}, nivel {l}! Hoy cenas lo que quieras, que te lo has ganado.",
    "¡Felicidades, {n}! Nivel {l}. Más resistente que un cazo de la abuela.",
    "¡Nivel {l}! {n}, ni la siesta de tres horas te ha frenado. ¡Leyenda!",
    "¡{n} ya va por el {l}! Que vengan los jóvenes a aprender.",
    "¡Bravo, {n}! Nivel {l}. Viejos los trapos, nosotros somos sabrosos.",
    "¡Nivel {l}, {n}! Tus huesos crujen, pero tus golpes también.",
    "¡{n}, nivel {l}! Como el jamón: mejor con curación lenta.",
    "¡Felicidades por el {l}, {n}! Así se juega, con cabeza y con corazón.",
    "¡Nivel {l} para {n}! Si te cansas, aquí tienes una silla. Pero no te cansas, ¿eh?",

    -- La Horda y el mundo de Warcraft ---------------------------------------------
    "¡Lok'tar ogar, {n}! Nivel {l} para la gloria de la Horda.",
    "¡Por la Horda! {n} alcanza el nivel {l}.",
    "¡Zug zug, {n}! Nivel {l}. Hasta los peones de Orgrimmar te aplauden.",
    "¡Throm-ka, {n}! Nivel {l}. Thrall estaría orgulloso.",
    "¡Nivel {l}, {n}! Los kodos de Mulgore braman en tu honor.",
    "¡{n} sube a nivel {l}! Que los espíritus de los ancestros guíen tus pasos.",
    "¡Felicidades, {n}! Nivel {l}. Ya puedes mirar a Hogger por encima del hombro.",
    "¡Nivel {l}! {n}, los múrlocs ya gritan mrglglgl de miedo al verte.",
    "¡{n}, nivel {l}! Que la Madre Tierra te bendiga.",
    "¡Aka'magosh, {n}! Nivel {l}. Bendiciones sobre ti.",
    "¡Nivel {l} para {n}! Los tambores de guerra suenan en Orgrimmar.",
    "¡{n} ya es nivel {l}! Hasta los goblins de Trinquete te harían descuento.",
    "¡Enhorabuena, {n}! Nivel {l}. Un paso más cerca de patear el trasero a Ragnaros.",
    "¡Nivel {l}, {n}! Los centauros de Los Baldíos ya te tienen respeto.",
    "¡{n}, nivel {l}! Cuidado, Alianza: aquí viene alguien sabroso y con ganas.",
    "¡Felicidades por el nivel {l}, {n}! Que tus botines sean épicos y tus muertes pocas.",
    "¡Nivel {l}! {n}, tu nombre ya se escucha en las tabernas de Cima del Trueno.",
    "¡{n} sube al {l}! El chat de Los Baldíos no está a la altura de tu leyenda.",
    "¡Bravo, {n}! Nivel {l}. Que las mareas te sean favorables, como dicen los trols Lanza Negra.",
    "¡Nivel {l} para {n}! Ni los jabalíes erizados se atreven contigo.",
    "¡{n}, nivel {l}! La Horda crece fuerte con gente como tú.",
    "¡Felicidades, {n}! Nivel {l}. Hasta Cairne Pezuña de Sangre se quitaría el sombrero... si llevara.",
    "¡Nivel {l}, {n}! Los Renegados de Entrañas te mandan un abrazo frío pero sincero.",
    "¡{n} ya va por el {l}! Que tiemble Ventormenta.",
    "¡Enhorabuena, {n}! Nivel {l}. Tu montura imaginaria relincha de alegría.",
    "¡Nivel {l}! {n}, tu Piedra de hogar ya te pide vacaciones de tanto usarla.",
    "¡{n}, nivel {l}! Los múrlocs del río te declaran enemigo público número uno.",
    "¡Felicidades por el {l}, {n}! Que el loot te sea propicio.",
    "¡Nivel {l} para {n}! Los raptores de Los Baldíos ya no te ven como comida.",
    "¡{n} sube a nivel {l}! Ya no te pierdes en Orgrimmar... casi nunca.",
    "¡Bravo, {n}! Nivel {l}. El maestro de tu clase te espera con hechizos nuevos.",
    "¡Nivel {l}, {n}! No olvides pasar por el instructor: ¡hay cosas nuevas que aprender!",
    "¡{n}, nivel {l}! Los zepelines de los goblins despegan en tu honor (si no explotan antes).",
    "¡Felicidades, {n}! Nivel {l}. ¡Que no te pille el amarillo de los mobs élite!",
    "¡Nivel {l}! {n}, has dejado más jabalíes sin carne que un carnicero de Durotar.",
    "¡{n} ya es nivel {l}! Tu barra de experiencia no da abasto.",
    "¡Enhorabuena, {n}! Nivel {l}. Otro nivel más y los sapos de Los Baldíos te pedirán autógrafos.",
    "¡Nivel {l} para {n}! Que los vientos de Kalimdor empujen tu espalda.",
    "¡{n}, nivel {l}! Esto se celebra en la posada con el mejor grog de la casa.",
    "¡Felicidades por el nivel {l}, {n}! Las misiones amarillas tiemblan al verte.",
    "¡Nivel {l}, {n}! Que tu mochila esté llena y tus reparaciones sean baratas.",
    "¡{n} sube al {l}! Ya puedes ir a la mazmorra sin que el tanque llore.",
    "¡Bravo, {n}! Nivel {l}. El maná y la vida te salen ahora por las orejas.",
    "¡Nivel {l}! {n}, hasta el espíritu sanador del cementerio se alegra de verte menos.",
    "¡{n}, nivel {l}! Más fuerte, más sabroso, más Horda.",
    "¡Felicidades, {n}! Nivel {l}. Que los dioses del RNG te bendigan con épicas.",
    "¡Nivel {l} para {n}! Ahora a por la siguiente misión, que el mundo no se salva solo.",
    "¡{n} ya va por el {l}! ¿Dónde está la mujer de Mankrik? No lo sé, pero tú sí sabes subir de nivel.",
    "¡Enhorabuena, {n}! Nivel {l}. Los gnolls ya no quieren saber nada de ti.",
    "¡Nivel {l}, {n}! Tu nombre se escribe en las rocas de Durotar.",
    "¡{n}, nivel {l}! Hasta los perros de Entrañas mueven la cola (lo que les queda).",
    "¡Felicidades por el {l}, {n}! Más experiencia que un subastador goblin.",
    "¡Nivel {l}! {n} sube como un zepelín a Tirisfal.",
    "¡{n} sube a nivel {l}! A este paso te van a poner una estatua en el Valle de la Fuerza.",
    "¡Bravo, {n}! Nivel {l}. Hasta el Jefe de Guerra ha mirado de reojo.",
    "¡Nivel {l} para {n}! Que la tierra sea firme bajo tus pezuñas, pies o lo que tengas.",
    "¡{n}, nivel {l}! Que los arcos no fallen, los escudos no se rompan y los hechizos no se corten.",
    "¡Felicidades, {n}! Nivel {l}. ¡Ahora sí que se te ve con cara de héroe!",
    "¡Nivel {l}, {n}! Los élites amarillos ya se están volviendo verdes.",
    "¡{n} ya es nivel {l}! No te olvides de vaciar las bolsas en el vendedor.",
    "¡Enhorabuena, {n}! Nivel {l}. Los pescadores de Trinquete brindan por ti.",
    "¡Nivel {l}! {n}, ya puedes mirar a los ojos a un ogro sin pestañear.",
    "¡{n}, nivel {l}! Que la Luz... digo, ¡que los espíritus te acompañen!",
    "¡Felicidades por el nivel {l}, {n}! El grito de guerra de la hermandad suena por ti.",
    "¡Nivel {l} para {n}! Y sin morir más de lo necesario. O casi.",
    "¡{n} sube al {l}! Los trols Lanza Negra dicen: ¡estar muy bien, man!",
    "¡Bravo, {n}! Nivel {l}. La Horda nunca olvida a sus héroes sabrosos.",
    "¡Nivel {l}, {n}! Hasta los escorpiones de Durotar se esconden bajo las piedras.",
    "¡{n}, nivel {l}! Tu destino está escrito en las estrellas de Kalimdor.",
    "¡Felicidades, {n}! Nivel {l}. Aún no tienes el Martillo Maldito, pero vas camino.",
    "¡Nivel {l}! {n}, que la próxima mazmorra te dé botín azul por lo menos.",
    "¡{n} ya va por el {l}! Los tauren te prestan su paciencia y los orcos su fuerza.",
    "¡Enhorabuena, {n}! Nivel {l}. Hogger ha pedido el traslado a otra zona.",
    "¡Nivel {l} para {n}! El instructor de tu clase ya está sacando los pergaminos.",
    "¡{n}, nivel {l}! Que tus golpes críticos sean muchos y tus pifias pocas.",
    "¡Felicidades por el {l}, {n}! Hasta los esqueletos de Tirisfal aplauden (con los huesos).",
    "¡Nivel {l}, {n}! Ya no eres un recluta, eres un veterano de la Horda.",
    "¡{n} sube a nivel {l}! El goblin del zepelín dice que ahora te cobra lo mismo, que es generoso.",
    "¡Bravo, {n}! Nivel {l}. Que tus enemigos huyan y tus amigos te inviten a grupo.",
    "¡Nivel {l}! {n}, has hecho más misiones que un cartero de Orgrimmar.",
    "¡{n}, nivel {l}! A este ritmo te veo dando órdenes en el Núcleo de Magma.",
    "¡Felicidades, {n}! Nivel {l}. El mapa de Azeroth se te queda pequeño.",
    "¡Nivel {l} para {n}! Los dragones aún no lo saben, pero ya tienen miedo.",
    "¡{n} ya es nivel {l}! ¡Que no se te olvide reparar la armadura!",
    "¡Enhorabuena, {n}! Nivel {l}. Te has ganado un descanso en la posada... con experiencia descansada, claro.",
    "¡Nivel {l}, {n}! Ni las arpías de Los Baldíos chillan tan fuerte como nosotros al felicitarte.",
    "¡{n}, nivel {l}! Que tu bolsa de oro pese y tus bolsas de inventario no se llenen.",
    "¡Felicidades por el nivel {l}, {n}! Cada nivel te acerca a tu destino de leyenda.",
    "¡Nivel {l}! {n}, el Jefe de Guerra quiere tu firma en la próxima carta de reclutamiento.",
    "¡{n} sube al {l}! Los zepelines llegan tarde, pero tú llegas a tiempo a todo.",
    "¡Bravo, {n}! Nivel {l}. En Cima del Trueno ya cuentan tu historia alrededor del fuego.",
    "¡Nivel {l} para {n}! Ojo, que ya tienes edad de enfrentarte a cosas que dan miedo de verdad.",
    "¡{n}, nivel {l}! La Horda te saluda. Los Viejos pero Sabrosos, más.",
    "¡Felicidades, {n}! Nivel {l}. Que la próxima pieza épica tenga tu nombre.",
    "¡Nivel {l}, {n}! Hasta los jabaespines de Los Baldíos guardan silencio cuando pasas.",
    "¡{n} ya va por el {l}! Y sigues sin perderte en Entrañas, eso tiene mérito.",
    "¡Enhorabuena, {n}! Nivel {l}. Hoy brindan por ti hasta los trols de las Islas del Eco.",
    "¡Nivel {l}! {n}, ya tienes más cicatrices que un orco veterano.",
    "¡{n}, nivel {l}! Las auras de tus enemigos tiemblan.",
    "¡Felicidades por el {l}, {n}! Tus talentos ya hacen cola para ser gastados.",
    "¡Nivel {l} para {n}! El mundo es peligroso, pero tú lo eres más.",
    "¡{n} sube a nivel {l}! Te miro y veo a un futuro campeón de la Horda.",
    "¡Bravo, {n}! Nivel {l}. Si Thrall necesita ayuda, ya sabe a quién llamar.",
    "¡Nivel {l}, {n}! Los grifos de la Alianza vuelan más bajo cuando te ven.",
    "¡{n}, nivel {l}! Ya hueles a veterano. O a kodo, no sé distinguirlo.",
    "¡Felicidades, {n}! Nivel {l}. El honor de la Horda está en buenas manos.",

    -- Sabroso: comida y buen rollo --------------------------------------------------
    "¡Nivel {l}, {n}! Más sabroso que una paella de domingo.",
    "¡{n} sube al {l}! Esto se celebra con tortilla de patatas. Con cebolla, que somos sabrosos.",
    "¡Felicidades, {n}! Nivel {l}. Eres el ingrediente secreto de esta hermandad.",
    "¡Nivel {l}! {n}, estás para mojar pan.",
    "¡{n}, nivel {l}! Ni el jamón de bellota tiene tanta calidad.",
    "¡Enhorabuena, {n}! Nivel {l}. Te has ganado un plato de migas.",
    "¡Nivel {l} para {n}! Tan sabroso como el pan recién hecho.",
    "¡{n} ya es nivel {l}! Esto pide unas croquetas caseras.",
    "¡Bravo, {n}! Nivel {l}. Hoy invita la casa: una ronda de leche de kodo.",
    "¡Nivel {l}, {n}! Con más chispa que una sopa de ajo bien hecha.",
    "¡{n}, nivel {l}! Ni el gazpacho de agosto refresca tanto como verte subir.",
    "¡Felicidades por el nivel {l}, {n}! Eres como la salsa: todo lo mejoras.",
    "¡Nivel {l}! {n}, más rico que un bocadillo de calamares.",
    "¡{n} sube a nivel {l}! Que alguien saque el turrón, aunque no sea Navidad.",
    "¡Enhorabuena, {n}! Nivel {l}. Te mereces unas costillas de jabalí bien asadas.",
    "¡Nivel {l} para {n}! Esto huele a victoria y a guiso de la abuela.",
    "¡{n}, nivel {l}! Sabroso como un queso curado de los buenos.",
    "¡Felicidades, {n}! Nivel {l}. El cocinero de la posada ya está preparando tu plato favorito.",
    "¡Nivel {l}, {n}! Ni las torrijas de Semana Santa están tan buenas como esta noticia.",
    "¡{n} ya va por el {l}! Le pones salsa a todo lo que haces.",
    "¡Bravo, {n}! Nivel {l}. Eres como el chorizo de la olla: imprescindible.",
    "¡Nivel {l}! {n}, más jugoso que una carne de raptor a la brasa.",
    "¡{n}, nivel {l}! Ponle un pimiento de Padrón: unos pican y otros no, pero tú siempre picas.",
    "¡Felicidades por el {l}, {n}! Te has ganado un buen arroz con costra.",
    "¡Nivel {l} para {n}! Esto es más sabroso que el pulpo a la gallega.",
    "¡{n} sube al {l}! Hasta el pescado de Trinquete sabe mejor hoy.",
    "¡Enhorabuena, {n}! Nivel {l}. Para celebrarlo, ensaladilla rusa y a seguir.",
    "¡Nivel {l}, {n}! Más sabroso que el aliño de la abuela.",
    "¡{n}, nivel {l}! Cocido, siesta y nivel nuevo: el día perfecto.",
    "¡Felicidades, {n}! Nivel {l}. Hoy pones tú el vermut.",
    "¡Nivel {l}! {n}, tienes más sustancia que un caldo de huesos.",
    "¡{n} ya es nivel {l}! Te mereces unas patatas bravas con mucha salsa.",
    "¡Bravo, {n}! Nivel {l}. El postre de hoy es una buena ración de gloria.",
    "¡Nivel {l} para {n}! Como el chocolate de la merienda: siempre apetece.",
    "¡{n}, nivel {l}! Más rico que un flan con nata.",
    "¡Felicidades por el nivel {l}, {n}! Y que no falte el pan en la mesa ni el loot en la mazmorra.",
    "¡Nivel {l}, {n}! Más sabroso que el pescaíto frito de la playa.",
    "¡{n} sube a nivel {l}! Con esto se gana uno el derecho a repetir plato.",
    "¡Enhorabuena, {n}! Nivel {l}. Eres el aceite de oliva de esta hermandad: oro líquido.",
    "¡Nivel {l}! {n}, ni la morcilla de Burgos está tan buena.",
    "¡{n}, nivel {l}! Hoy se brinda con leche de kodo... o con lo que tengas a mano.",
    "¡Felicidades, {n}! Nivel {l}. Hasta los cocineros goblin te harían un menú especial.",
    "¡Nivel {l} para {n}! Esto se merece unas sardinas a la plancha.",
    "¡{n} ya va por el {l}! Le das sabor a la hermandad, como el pimentón al pulpo.",
    "¡Bravo, {n}! Nivel {l}. Más dulce que la miel de las abejas de Mulgore.",
    "¡Nivel {l}, {n}! Si fueras un plato, serías de estrella Michelin.",
    "¡{n}, nivel {l}! Tú sí que eres un manjar de la Horda.",
    "¡Felicidades por el {l}, {n}! Que la barriga esté llena y la barra de experiencia también.",
    "¡Nivel {l}! {n}, lo tuyo no es subir de nivel, es cocinar a fuego lento la victoria.",
    "¡{n} sube al {l}! Como las lentejas: si quieres, las tomas; y si no, ¡subes de nivel!",

    -- Ánimo y cariño ----------------------------------------------------------------
    "¡Enhorabuena, {n}! Nivel {l}. Cada nivel cuenta y este lo has bordado.",
    "¡Nivel {l}, {n}! Sigue así, que lo estás haciendo genial.",
    "¡{n}, nivel {l}! Da gusto verte crecer en la hermandad.",
    "¡Felicidades, {n}! Nivel {l}. Paso a paso se llega lejos.",
    "¡Nivel {l} para {n}! Estamos contigo en cada nivel.",
    "¡{n} ya es nivel {l}! Que no se te borre esa sonrisa.",
    "¡Bravo, {n}! Nivel {l}. Te lo has currado.",
    "¡Nivel {l}! {n}, eres un orgullo para esta familia sabrosa.",
    "¡{n}, nivel {l}! Lo importante no es llegar el primero, es disfrutar el camino. ¡Y tú lo disfrutas!",
    "¡Felicidades por el nivel {l}, {n}! Si necesitas ayuda para el siguiente, aquí estamos.",
    "¡Nivel {l}, {n}! Constancia y ganas: la receta del éxito.",
    "¡{n} sube a nivel {l}! Así se hace, sin prisa pero sin pausa.",
    "¡Enhorabuena, {n}! Nivel {l}. Cada día más fuerte.",
    "¡Nivel {l} para {n}! La hermandad entera se alegra por ti.",
    "¡{n}, nivel {l}! Qué alegría da ver estas cosas.",
    "¡Felicidades, {n}! Nivel {l}. Te mereces todo lo bueno que venga.",
    "¡Nivel {l}! {n}, sigue así y nos llevarás a todos de excursión al Núcleo de Magma.",
    "¡{n} ya va por el {l}! Gracias por ser parte de Viejos pero Sabrosos.",
    "¡Bravo, {n}! Nivel {l}. Lo que no se consigue con prisa, se consigue con ganas.",
    "¡Nivel {l}, {n}! Has nacido para esto.",
    "¡{n}, nivel {l}! Hoy es un buen día. Mañana, otro nivel.",
    "¡Felicidades por el {l}, {n}! Si hace falta un grupo, avisa, que vamos todos.",
    "¡Nivel {l} para {n}! Pequeños pasos, grandes héroes.",
    "¡{n} sube al {l}! Estás escribiendo tu propia leyenda.",
    "¡Enhorabuena, {n}! Nivel {l}. Te queda nada para comerte el mundo.",
    "¡Nivel {l}, {n}! Así me gusta, con energía.",
    "¡{n}, nivel {l}! Eres de los que hacen grande la hermandad.",
    "¡Felicidades, {n}! Nivel {l}. Disfruta cada nivel, que todos tienen su encanto.",
    "¡Nivel {l}! {n}, te veo fuerte, te veo sabroso, te veo imparable.",
    "¡{n} ya es nivel {l}! Que nada te pare.",
    "¡Bravo, {n}! Nivel {l}. Si alguna misión se atraganta, pide ayuda por el chat.",
    "¡Nivel {l} para {n}! Brillas como una moneda de oro recién saqueada.",
    "¡{n}, nivel {l}! La paciencia tiene premio, y el premio se llama nivel nuevo.",
    "¡Felicidades por el nivel {l}, {n}! Tu esfuerzo se nota.",
    "¡Nivel {l}, {n}! Vas como un cohete goblin (pero sin explotar).",
    "¡{n} sube a nivel {l}! A por el siguiente, que ya lo tienes a tiro.",
    "¡Enhorabuena, {n}! Nivel {l}. Otro escalón más hacia la cima.",
    "¡Nivel {l}! {n}, lo estás haciendo de lujo.",
    "¡{n}, nivel {l}! Ojalá todos los días empezaran con noticias así.",
    "¡Felicidades, {n}! Nivel {l}. Esta hermandad es mejor contigo dentro.",
    "¡Nivel {l} para {n}! Tú puedes con todo lo que te echen.",
    "¡{n} ya va por el {l}! El camino es largo, pero la compañía es buena.",
    "¡Bravo, {n}! Nivel {l}. Hoy te ganas un aplauso de toda la hermandad.",
    "¡Nivel {l}, {n}! Que tus próximos niveles sean igual de sabrosos.",
    "¡{n}, nivel {l}! Aquí no se deja a nadie atrás. ¡Adelante!",
    "¡Felicidades por el {l}, {n}! Has dado otro paso de gigante.",
    "¡Nivel {l}! {n}, si esto fuera una carrera, irías ganando.",
    "¡{n} sube al {l}! Me alegra un montón verlo en el chat.",
    "¡Enhorabuena, {n}! Nivel {l}. Esto va viento en popa.",
    "¡Nivel {l} para {n}! El esfuerzo siempre tiene recompensa.",

    -- Juegos de palabras y tonterías varias ------------------------------------------
    "¡Nivel {l}, {n}! Subes más que el precio del aceite.",
    "¡{n}, nivel {l}! Si subes un poco más, te vemos desde Cima del Trueno.",
    "¡Felicidades, {n}! Nivel {l}. Esto ya no es subir de nivel, es escalar el Everest de Azeroth.",
    "¡Nivel {l}! {n}, no hay ascensor en Cima del Trueno que suba tan rápido como tú.",
    "¡{n} ya es nivel {l}! Ni el zepelín goblin va tan alto.",
    "¡Bravo, {n}! Nivel {l}. Tu experiencia sube más que la marea en la Bahía del Botín.",
    "¡Nivel {l} para {n}! Si los niveles fueran euros, ya estarías jubilado en la playa.",
    "¡{n}, nivel {l}! Hasta la barra de experiencia necesita descansar después de esto.",
    "¡Felicidades por el nivel {l}, {n}! Tu personaje ha crecido más que los tomates del huerto.",
    "¡Nivel {l}, {n}! Estás más alto que un tauren de puntillas.",
    "¡{n} sube a nivel {l}! A este ritmo, los mobs piden la baja.",
    "¡Enhorabuena, {n}! Nivel {l}. Has subido más que la espuma de la cerveza enana.",
    "¡Nivel {l}! {n}, te veo tan en forma que hasta el espíritu sanador se aburre.",
    "¡{n}, nivel {l}! Ahora con un 100 % más de sabor.",
    "¡Felicidades, {n}! Nivel {l}. Nuevo nivel desbloqueado: más sabroso todavía.",
    "¡Nivel {l} para {n}! Si te sigue yendo así, Ragnaros va a tener que pedir refuerzos.",
    "¡{n} ya va por el {l}! Subes de nivel como quien pela pipas.",
    "¡Bravo, {n}! Nivel {l}. Esto ya no hay quien lo pare: ni el lag.",
    "¡Nivel {l}, {n}! Ni los desconectes del servidor pueden contigo.",
    "¡{n}, nivel {l}! Que el lag nunca te encuentre en mal momento.",
    "¡Felicidades por el {l}, {n}! Una victoria más para la colección.",
    "¡Nivel {l}! {n}, ni los múrlocs del río saben lo que se les viene encima.",
    "¡{n} sube al {l}! Si los niveles se comieran, tú ya irías por el postre.",
    "¡Enhorabuena, {n}! Nivel {l}. Te has ganado un logro imaginario: «Sabroso de verdad».",
    "¡Nivel {l} para {n}! Ya puedes poner cara de importante en Orgrimmar.",
    "¡{n}, nivel {l}! Tan rápido que ni te ha dado tiempo a decir «zug zug».",
    "¡Felicidades, {n}! Nivel {l}. Hasta tu montura (la que tienes o la que tendrás) relincha de alegría.",
    "¡Nivel {l}, {n}! Si sigues así, te van a pedir el carné de veterano.",
    "¡{n} ya es nivel {l}! Las bolsas llenas, el corazón contento.",
    "¡Bravo, {n}! Nivel {l}. Ahora pegas más fuerte que la suegra con la zapatilla.",
    "¡Nivel {l}! {n}, ya te tienen fichado en la subasta: ¡el más sabroso de la Horda!",
    "¡{n}, nivel {l}! Que no te falte un buen escudo, un buen sanador y un buen chiste.",
    "¡Felicidades por el nivel {l}, {n}! Tu barra de experiencia ha hecho «¡ding!» y aquí estamos.",
    "¡Ding! Nivel {l} para {n}. ¡Que suene la campana!",
    "¡Ding, ding, ding! {n} llega a nivel {l}.",
    "¡Diiing! {n} ya es nivel {l}. ¡Que se entere todo Azeroth!",
    "¡Ding! {n}, nivel {l}. Este sonido nunca cansa.",
    "¡Ding en el chat! {n} alcanza el nivel {l}. ¡Grande!",
    "¡Gratz, {n}! Nivel {l}. Como dicen los clásicos: ¡grats, grats y más grats!",
    "¡GZ, {n}! Nivel {l}. Corto, pero con mucho cariño.",
    "¡Nivel {l}, {n}! Te mereces una fanfarria de tambores orcos.",
    "¡{n} sube a nivel {l}! Que alguien avise a los bardos, que hay canción nueva.",
    "¡Enhorabuena, {n}! Nivel {l}. Hoy el universo de Azeroth gira un poquito a tu favor.",
    "¡Nivel {l}! {n}, si los niveles dieran canas, ya serías de los nuestros del todo.",
    "¡{n}, nivel {l}! Subes de nivel con más estilo que un goblin con traje.",
    "¡Felicidades, {n}! Nivel {l}. El chat de la hermandad te saluda con alegría.",
    "¡Nivel {l} para {n}! Que la próxima mazmorra tenga jefes fáciles y botín bueno.",
    "¡{n} ya va por el {l}! Ya está, ya puedes ir a presumir al banco de Orgrimmar.",
    "¡Bravo, {n}! Nivel {l}. Eso sí que es ponerle ganas.",
    "¡Nivel {l}, {n}! Como diría un abuelo orco: ¡zug zug, chaval, zug zug!",
}

-- Mensajes especiales para niveles señalados
A.CHEERS.milestone = {
    [10] = {
        "¡Nivel 10, {n}! Ya tienes tu primer punto de talento. ¡Úsalo con cabeza!",
        "¡{n} llega a nivel 10! Se acabó ser novato: empieza lo bueno.",
        "¡Felicidades por el 10, {n}! Ahora toca elegir talentos. Si tienes dudas, pregunta en la hermandad.",
        "¡Nivel 10! {n}, ya tienes dos cifras. Como la edad, pero en pequeñito.",
        "¡{n}, nivel 10! El primer gran paso. ¡A por los siguientes cincuenta!",
        "¡Enhorabuena, {n}! Nivel 10. Ya puedes contar los niveles con los dedos de las dos manos.",
        "¡Nivel 10 para {n}! Pásate por tu instructor, que el 10 trae sorpresas para muchas clases.",
    },
    [20] = {
        "¡Nivel 20, {n}! Ya no eres un aprendiz, eres alguien con quien hay que contar.",
        "¡{n} llega al 20! Un tercio del camino hasta el 60. ¡Vamos!",
        "¡Felicidades por el 20, {n}! Ya hueles a mazmorra de verdad.",
        "¡Nivel 20! {n}, hoy cumples veinte... como cuando éramos jóvenes. ¡Qué tiempos!",
        "¡{n}, nivel 20! Las Minas de la Muerte y Colmillo Oscuro te esperan, si no las has visitado ya.",
        "¡Enhorabuena, {n}! Nivel 20. Ahora sí que empiezas a dar miedo.",
    },
    [30] = {
        "¡Nivel 30, {n}! A mitad de camino del 60. ¡Esto ya no hay quien lo pare!",
        "¡{n} llega al 30! La edad perfecta: ni muy joven ni muy viejo. ¡Sabroso!",
        "¡Felicidades por el 30, {n}! El Monasterio Escarlata te espera con los brazos abiertos (y las espadas desenvainadas).",
        "¡Nivel 30! {n}, la mitad del viaje está hecha. La otra mitad, con la hermandad al lado.",
        "¡{n}, nivel 30! Treinta niveles y ni una cana más. Bueno, alguna.",
        "¡Enhorabuena, {n}! Nivel 30. Ya tienes historias que contar en la posada.",
    },
    [40] = {
        "¡Nivel 40, {n}! ¡Hora de la montura! Se acabó ir a pie como en la mili.",
        "¡{n} llega al 40! Lobo, kodo, raptor o caballo esquelético: elige y a galopar.",
        "¡Felicidades por el 40, {n}! Las rodillas te lo agradecerán: ¡por fin montura!",
        "¡Nivel 40! {n}, ya puedes cabalgar por Azeroth como un señor.",
        "¡{n}, nivel 40! Los cuarenta son los nuevos veinte. ¡Y además con montura!",
        "¡Enhorabuena, {n}! Nivel 40. Si te falta oro para la montura, pregunta en la hermandad.",
        "¡Nivel 40 para {n}! Ya no hay excusa para llegar tarde a las quedadas.",
    },
    [50] = {
        "¡Nivel 50, {n}! Ya se huele el 60 desde aquí.",
        "¡{n} llega al 50! Medio siglo de niveles: ¡ya eres de los nuestros del todo!",
        "¡Felicidades por el 50, {n}! A partir de aquí, las mazmorras de verdad.",
        "¡Nivel 50! {n}, cincuenta y sabroso. La mejor edad.",
        "¡{n}, nivel 50! Diez niveles más y te esperamos en las bandas.",
        "¡Enhorabuena, {n}! Nivel 50. Profundidades de Roca Negra te está llamando.",
    },
    [59] = {
        "¡Nivel 59, {n}! Uno más y lo tienes. ¡Aguanta, que ya es tuyo!",
        "¡{n} llega al 59! Un último empujón y llegas a la cima.",
        "¡Felicidades por el 59, {n}! El 60 ya te está esperando con los brazos abiertos.",
        "¡Nivel 59! {n}, la última cuesta. ¡Y la hermandad empujando!",
        "¡{n}, nivel 59! Ve preparando el discurso para el 60.",
    },
    [60] = {
        "¡NIVEL 60, {n}! ¡Lo has conseguido! Bienvenido/a a la cima. Ahora empieza lo mejor.",
        "¡{n} llega al 60! ¡Enhorabuena de parte de todos los Viejos pero Sabrosos! Ragnaros, prepárate.",
        "¡Felicidades por el 60, {n}! Una leyenda más en la hermandad. ¡A por el equipo épico!",
        "¡Nivel 60! {n}, ya puedes jubilarte... ¡de subir niveles! Ahora toca bandas.",
        "¡{n}, nivel 60! El Núcleo de Magma acaba de recibir una mala noticia.",
        "¡Enhorabuena, {n}! Nivel 60. Te has ganado un sitio de honor en la posada y en las bandas.",
        "¡Nivel 60 para {n}! Esto se celebra a lo grande. ¡Que suenen los tambores de Orgrimmar!",
        "¡{n} ya es nivel 60! Sabroso, veterano y al máximo. No se puede pedir más.",
        "¡Lok'tar ogar, {n}! Nivel 60. La Horda tiene un nuevo campeón.",
        "¡Por fin, {n}! Nivel 60. Como dice el refrán: lo bueno se hace esperar. ¡Y tú eres lo mejor!",
    },
}

-- Rol de la Horda para la expulsión de inactivos (pestaña Inactivos).
-- {yo} = tu personaje (pensado para «Aquiles Purgo») · {n} = quien sale de la hermandad.
A.PURGE = {
    start = {
        "Hermanos de la Horda: {yo} afila el hacha. Quien lleve más de 7 días sin pisar Orgrimmar, que rece a los ancestros.",
        "Los tambores suenan en Durotar. {yo} ha consultado a los espíritus: hoy toca purga de los que duermen.",
        "Lok'tar ogar. El Jefe de la Purga ha despertado. Siete días de silencio es mucho silencio para un guerrero de la Horda.",
        "Aviso del Consejo: {yo} recorrerá hoy las tiendas de la hermandad. Quien no responda en 7 días, se irá con los espíritus.",
        "Los kodos ya están cargados y el hacha engrasada. {yo} empieza la purga de los dormidos al caer el sol.",
        "Hasta los Renegados de Entrañas se mueven más que algunos de vosotros. {yo} viene a comprobarlo.",
        "{yo} no purga por maldad, purga por amor. Siete días sin conectarse y el hacha decide.",
        "La ley es clara: 7 días de silencio y {yo} viene a por ti. ¡Avisa y te salvas!",
        "Ni el Jefe de Guerra se libra de las reglas... bueno, el jefe sí. Los demás, a conectarse.",
    },
    each = {
        "{n} lleva 7 días dormido junto al fuego. {yo} lo devuelve a las llanuras. ¡Que los ancestros le guíen!",
        "Los espíritus han hablado: {n} parte de la hermandad. {yo} deja la puerta de la cabaña abierta.",
        "¡Purgado! {n} vuelve a Los Baldíos a buscar la mujer de Mankrik. Puerta abierta si regresa.",
        "{n} no ha respondido a los tambores en 7 días. {yo} hace su trabajo, sin rencor.",
        "Un abrazo y un empujón: {n} sale de Viejos pero Sabrosos. ¡Zug zug, compañero!",
    },
    done = {
        "La purga ha terminado. {yo} guarda el hacha. Los que siguen aquí: ¡sois la Horda de verdad!",
        "Hecho. Siete días sin señales y fuera, como manda la ley de la hermandad. Quien vuelva, será recibido con grog.",
        "La hermandad respira más ligera. {yo} vuelve a su siesta... hasta la próxima luna.",
        "Los que se fueron no están desterrados, solo dormidos. Si despiertan, que susurren a cualquier oficial y vuelven a casa.",
        "Purga completada. Más sitio en la posada, más grog para los sabrosos que se quedan. ¡Lok'tar!",
        "¿Vas a estar fuera? Ponlo en tu nota («vacaciones», «permiso» o «ausente») y el hacha de {yo} no te tocará.",
    },
}

-- ===== Facts.lua (VPS Hermandad) =====
-- VPS Hermandad · «¿Sabías que?»: felicitación corta + un dato curioso de Azeroth
-- {n} = nombre · {l} = nivel. La frase de entrada y el dato se juntan al azar.

A.CHEERS.intros = {
    "¡Felicidades por el nivel {l}, {n}!",
    "¡Nivel {l}, {n}! Dato de regalo:",
    "¡Enhorabuena por el {l}, {n}!",
    "¡Ding! Nivel {l} para {n}.",
    "¡{n}, nivel {l}! Para celebrarlo, un dato:",
    "¡Bravo, {n}! Nivel {l}. Dato curioso:",
    "¡Nivel {l}, {n}! El abuelo cuentacuentos pregunta:",
    "¡Gratz, {n}! Nivel {l}.",
    "¡Grande, {n}! Ya eres nivel {l}.",
    "¡{n} sube al {l}! Y ahora, cultura sabrosa:",
    "¡Nivel {l}, {n}! Hora de la batallita:",
    "¡Felicidades, {n}! Nivel {l}. Una curiosidad:",
    "¡Lok'tar, {n}! Nivel {l}.",
    "¡Por la Horda, {n}! Nivel {l}.",
    "¡Nivel {l} para {n}! Saber no ocupa lugar:",
    "¡{n}, nivel {l}! Te cuento un secreto de Azeroth:",
    "¡Enhorabuena, {n}! Nivel {l}. Para la tertulia:",
    "¡Zug zug, {n}! Nivel {l}.",
    "¡Nivel {l}, {n}! De parte de los Viejos pero Sabrosos:",
    "¡{n} ya es nivel {l}! Y ahora, la pregunta del día:",
    "¡Qué crack, {n}! Nivel {l}.",
    "¡Ding, ding! {n} llega al {l}.",
    "¡Nivel {l}, {n}! Apunta esto para presumir:",
    "¡A tope, {n}! Nivel {l}.",
}

A.CHEERS.facts = {
    -- La Horda y sus pueblos --------------------------------------------------------
    "¿Sabías que Orgrimmar se llama así en honor a Orgrim Martillo Maldito, el jefe de guerra que dejó su armadura y su martillo a Thrall?",
    "¿Sabías que «Thrall» significa «esclavo»? Se lo puso Aedelas Blackmoore. Su nombre orco de verdad es Go'el.",
    "¿Sabías que Durotar lleva el nombre de Durotan, el padre de Thrall y jefe del clan Lobo Gélido?",
    "¿Sabías que Thrall se crió como gladiador en el Castillo de Durnholde, y que Taretha Foxton le ayudó a escapar?",
    "¿Sabías que Grom Grito Infernal liberó a los orcos de la maldición de la sangre demoníaca al matar a Mannoroth?",
    "¿Sabías que el color verde de los orcos viene de la magia vil? En Draenor, antes de la corrupción, eran de piel parda.",
    "¿Sabías que «Lok'tar ogar» significa «victoria o muerte» en orco?",
    "¿Sabías que la Fortaleza Grommash de Orgrimmar se llama así por Grom Grito Infernal?",
    "¿Sabías que la base de Grom'gol, en la Vega de Tuercespina, también honra a Grom Grito Infernal?",
    "¿Sabías que «Aka'magosh» es una bendición en orco? Algo así como «que la suerte te acompañe».",
    "¿Sabías que el clan Lobo Gélido, el de Thrall, vive en el Valle de Alterac y lo dirige el viejo chamán Drek'Thar?",
    "¿Sabías que los orcos fueron chamanes antes de que Gul'dan les enseñara la magia vil de los demonios?",
    "¿Sabías que Ner'zhul, el antiguo chamán orco, acabó convertido en el Rey Exánime?",
    "¿Sabías que la Horda viajó a Kalimdor porque un misterioso profeta, que resultó ser Medivh, avisó a Thrall de lo que venía?",
    "¿Sabías que tras la Segunda Guerra muchos orcos acabaron en campos de internamiento, y que Thrall los liberó?",
    "¿Sabías que los tauren veneran a la Madre Tierra, y que el sol An'she y la luna Mu'sha son sus ojos?",
    "¿Sabías que Cairne Pezuña de Sangre unió a las tribus tauren y la Horda les ayudó contra los centauros?",
    "¿Sabías que Cima del Trueno está construida sobre mesetas altísimas y se sube con ascensores?",
    "¿Sabías que en Cima del Trueno hay un Alto de los Espíritus, un Alto de los Ancestros y un Alto de los Cazadores?",
    "¿Sabías que los tauren fueron de los primeros druidas de Azeroth, y que aprendieron de Cenarius?",
    "¿Sabías que la tribu Tótem Siniestro, de Magatha, siempre se opuso a Cairne?",
    "¿Sabías que las Rocas Rojas de Mulgore son un lugar sagrado donde descansan los ancestros tauren?",
    "¿Sabías que los trols Lanza Negra se unieron a la Horda porque Thrall les salvó de unos múrlocs y una bruja del mar?",
    "¿Sabías que el Poblado Sen'jin de Durotar lleva el nombre del antiguo líder de los Lanza Negra, padre de Vol'jin?",
    "¿Sabías que el brujo Zalazane esclavizó con vudú a muchos trols de las Islas del Eco?",
    "¿Sabías que hubo dos grandes imperios trol, el Gurubashi y el Amani, y que sus antepasados son los Zandalari?",
    "¿Sabías que los Gurubashi adoraban a Hakkar, el Desollador de Almas, el dios de la sangre?",
    "¿Sabías que los trols tienen la habilidad racial Regeneración, que les deja recuperar vida incluso en combate?",
    "¿Sabías que los Renegados se liberaron del Rey Exánime gracias a Sylvanas Brisaveloz?",
    "¿Sabías que Entrañas está construida bajo las ruinas de la capital de Lordaeron?",
    "¿Sabías que Sylvanas Brisaveloz fue general forestal de Lunargenta antes de que Arthas la convirtiera en no-muerta?",
    "¿Sabías que en Entrañas, en vez de jinetes del viento, se viaja en murciélagos?",
    "¿Sabías que la Real Sociedad de Boticarios de Entrañas trabaja en secreto en una peste nueva?",
    "¿Sabías que el consejero de Sylvanas, Varimathras, es un señor del terror demoníaco?",
    "¿Sabías que la habilidad Voluntad de los Renegados te libra del miedo, el sueño y el encantamiento?",
    "¿Sabías que los no-muertos pueden aguantar bajo el agua mucho más tiempo que el resto de razas?",
    "¿Sabías que la taberna de Brill, en Tirisfal, se llama Gallows' End, «el final de la horca»? Muy acogedora, para ser de no-muertos.",
    "¿Sabías que los jinetes del viento de la Horda son dracoleones, unas bestias aladas con cola de escorpión?",
    "¿Sabías que los orcos montan lobos, los tauren kodos, los trols raptores y los no-muertos caballos esqueléticos?",
    "¿Sabías que cada raza de la Horda tiene su idioma? Orco, taurahe, zandali y el de los Renegados, entre otros.",
    "¿Sabías que si alguien de la Alianza te habla con /decir, tú solo ves palabras sin sentido?",
    "¿Sabías que con el comando /silly tu personaje cuenta un chiste distinto según su raza?",
    "¿Sabías que el baile del orco macho está inspirado en MC Hammer?",
    "¿Sabías que «zug zug» es lo que dicen los peones orcos para decir que sí, desde los primeros Warcraft?",
    "¿Sabías que los goblins construyen los zepelines que unen Orgrimmar con Tirisfal y la Vega de Tuercespina?",
    "¿Sabías que la Sima Ígnea, bajo Orgrimmar, es una de las primeras mazmorras que visita la Horda?",
    "¿Sabías que en la Hendidura de las Sombras de Orgrimmar están los instructores de brujos y pícaros?",
    "¿Sabías que Vol'jin vive en el Valle de los Espíritus de Orgrimmar?",

    -- Kalimdor y su historia antigua ------------------------------------------------
    "¿Sabías que «Kalimdor» significa «tierra de luz estelar eterna» en la lengua de los elfos de la noche?",
    "¿Sabías que hace diez mil años Azeroth era un único continente, y que la Gran División lo rompió en pedazos?",
    "¿Sabías que la Vorágine, el gran remolino del mar, está donde antes estaba el Pozo de la Eternidad?",
    "¿Sabías que la reina Azshara y sus Altonatos acabaron convertidos en nagas tras la Gran División?",
    "¿Sabías que Illidan y Malfurion Tempestira son hermanos gemelos?",
    "¿Sabías que Illidan creó un segundo Pozo de la Eternidad en la cima del Monte Hyjal con unos frascos robados?",
    "¿Sabías que en la Batalla del Monte Hyjal miles de fuegos fatuos derrotaron al demonio Archimonde?",
    "¿Sabías que los elfos de la noche perdieron la inmortalidad cuando sacrificaron el Árbol del Mundo Nordrassil?",
    "¿Sabías que Teldrassil se plantó sin la bendición de los dragones? Por eso dicen que está enfermo.",
    "¿Sabías que Claro de la Luna es un lugar sagrado para los druidas, sean de la raza que sean?",
    "¿Sabías que los sátiros fueron elfos de la noche corrompidos por los demonios, y que Xavius fue el primero?",
    "¿Sabías que Frondavil estaba sano hasta que los demonios lo corrompieron? Por eso todo allí es verde y tóxico.",
    "¿Sabías que Cenarius es hijo de la diosa luna Elune y del semidiós ciervo Malorne?",
    "¿Sabías que Grom Grito Infernal mató a Cenarius en Vallefresno durante la Tercera Guerra?",
    "¿Sabías que los centauros descienden de Zaetar, hijo de Cenarius, y de la princesa de la tierra Theradras?",
    "¿Sabías que la princesa Theradras espera al final de Maraudon, en Desolace?",
    "¿Sabías que en Classic los elfos de la noche, al morir, se convierten en fuegos fatuos en vez de fantasmas?",
    "¿Sabías que los fúrbolg casi todos se volvieron locos por la corrupción, salvo los Fauces de Madera?",
    "¿Sabías que el Bastión Fauces de Madera une Frondavil con Cuna del Invierno a través de un túnel?",
    "¿Sabías que la Compañía Ventura es una empresa goblin que tala bosques y contamina sin ningún remordimiento?",
    "¿Sabías que en Mil Agujas hay un circuito de carreras donde goblins y gnomos compiten con sus vehículos?",
    "¿Sabías que el Cementerio de Kodos de Desolace es donde van los kodos ancianos a morir?",
    "¿Sabías que La Masacre, en Feralas, fue Eldre'Thalas, una antigua ciudad de los Altonatos?",
    "¿Sabías que si en La Masacre derrotas al rey Gordok sin matar a sus guardias, los ogros te coronan como su nuevo rey?",
    "¿Sabías que las Cuevas de los Lamentos de Los Baldíos están llenas de druidas cuyo sueño se volvió pesadilla?",
    "¿Sabías que al final de las Cuevas de los Lamentos puedes despertar a Naralex, el druida que soñaba?",
    "¿Sabías que en el Horado Rajacieno y el Zahúrda Rajacieno viven los jabaespines?",
    "¿Sabías que Amnennar el Portador del Frío, jefe del Zahúrda Rajacieno, es un exánime?",
    "¿Sabías que en las Cavernas de Brazanegra espera Aku'mai, una bestia antigua de los dioses?",
    "¿Sabías que Trinquete, en Los Baldíos, es un puerto goblin con barco directo a la Bahía del Botín?",
    "¿Sabías que el Cruce de Los Baldíos es uno de los lugares más concurridos de la Horda?",
    "¿Sabías que la misión de la mujer de Mankrik se hizo tan famosa que «¿dónde está la mujer de Mankrik?» es un chiste clásico?",
    "¿Sabías que Gadgetzan, en Tanaris, es una ciudad goblin neutral donde Horda y Alianza se cruzan en paz?",
    "¿Sabías que en Tanaris están las Cavernas del Tiempo, guardadas por el dragón bronce Nozdormu?",
    "¿Sabías que Zul'Farrak es una ciudad trol en medio del desierto de Tanaris?",
    "¿Sabías que en Zul'Farrak puedes invocar a Gahz'rilla, una hidra enorme, con un mazo especial?",
    "¿Sabías que el Cráter de Un'Goro fue un laboratorio de los titanes? Por eso hay dinosaurios.",
    "¿Sabías que Linken, el de Un'Goro, es un guiño a Link de Zelda? Hasta te da un bumerán y una espada.",
    "¿Sabías que en Un'Goro hay pilones de cristal que dejaron los titanes y que puedes activar?",
    "¿Sabías que en Silithus están las puertas de Ahn'Qiraj, que la Muralla del Escarabajo mantuvo cerradas mil años?",
    "¿Sabías que para abrir Ahn'Qiraj todo el servidor tuvo que reunir recursos en el Esfuerzo de Guerra?",
    "¿Sabías que los primeros en hacer sonar el gong de Ahn'Qiraj recibieron el título de Señor de los Escarabajos y una montura única?",
    "¿Sabías que dentro de Ahn'Qiraj espera C'Thun, uno de los Dioses Antiguos?",
    "¿Sabías que las monturas qiraji de Ahn'Qiraj solo se podían usar dentro de la propia banda?",
    "¿Sabías que el Bastión Cenarion de Silithus vigila a los silítidos y a los qiraji?",
    "¿Sabías que Vista Eterna, en Cuna del Invierno, es un pueblo goblin en medio de la nieve?",
    "¿Sabías que Azshara está llena de ruinas de los Altonatos, y que el dragón azul Azuregos vaga por allí?",
    "¿Sabías que Theramore, en el Marjal Revolcafango, es la ciudad de Jaina Valiente?",
    "¿Sabías que la Guarida de Onyxia está en el Marjal Revolcafango?",
    "¿Sabías que Onyxia se hacía pasar por Lady Katrana Prestor, una noble de la corte de Ventormenta?",
    "¿Sabías que en la Sierra Espolón la Horda tiene el Refugio Roca del Sol?",
    "¿Sabías que el Puesto Hachazo de Vallefresno es de la Horda, y que el clan Grito de Guerra tala allí madera?",

    -- Reinos del Este ---------------------------------------------------------------
    "¿Sabías que Forjaz está excavada dentro de una montaña de Dun Morogh, alrededor de la Gran Forja?",
    "¿Sabías que en la Guerra de los Tres Martillos lucharon los clanes enanos Barbabronce, Martillo Salvaje e Hierro Negro?",
    "¿Sabías que el emperador Thaurissan invocó a Ragnaros, y que así se formaron las Estepas Ardientes y la Garganta de Fuego?",
    "¿Sabías que el Núcleo de Magma está en lo más profundo de la Montaña Roca Negra?",
    "¿Sabías que en las Profundidades de Roca Negra hay una taberna, el Grim Guzzler, famosa por su cerveza Hierro Negro?",
    "¿Sabías que el emperador Dagran Thaurissan está casado con la princesa Moira Barbabronce, hija del rey de Forjaz?",
    "¿Sabías que la Hermandad del Torio es un grupo de enanos Hierro Negro que se separó de su clan?",
    "¿Sabías que en Gnomeregan los propios gnomos soltaron radiación para echar a los troggs?",
    "¿Sabías que el traidor de Gnomeregan es el mekigeniero Thermaplugg, que vendió a su propio pueblo?",
    "¿Sabías que el Tranvía Subterráneo une Ventormenta y Forjaz por debajo de la tierra?",
    "¿Sabías que dentro de la montaña de Forjaz hay una zona sin terminar que los jugadores llaman «el aeropuerto»?",
    "¿Sabías que la Hermandad Defias nació de los canteros que reconstruyeron Ventormenta y no cobraron?",
    "¿Sabías que Edwin VanCleef, el jefe de los Defias, esconde un barco pirata dentro de Las Minas de la Muerte?",
    "¿Sabías que Hogger, el gnoll de Elwynn, es un élite de nivel 11 que ha matado a miles de novatos?",
    "¿Sabías que en Elwynn hay una cerda llamada Princesa que es la jefa de un huerto de calabazas?",
    "¿Sabías que en el Bosque del Ocaso vive Puntos, una abominación creada por un ermitaño loco?",
    "¿Sabías que Karazhan, en el Paso de la Muerte, era la torre del mago Medivh?",
    "¿Sabías que Medivh estaba poseído por Sargeras y ayudó a abrir el Portal Oscuro?",
    "¿Sabías que Khadgar era el aprendiz de Medivh?",
    "¿Sabías que el Portal Oscuro está en Las Tierras Devastadas, y que allí rondaba el demonio Kazzak?",
    "¿Sabías que el Templo de Atal'Hakkar se hundió en el Pantano de las Penas por culpa de los trols que adoraban a Hakkar?",
    "¿Sabías que Zul'Gurub, en la Vega de Tuercespina, fue la capital del imperio Gurubashi?",
    "¿Sabías que en Zul'Gurub se podían conseguir un raptor y un tigre veloces como monturas?",
    "¿Sabías que Hemet Nesingwary, el cazador de la Vega de Tuercespina, es un guiño a Ernest Hemingway?",
    "¿Sabías que las páginas de «Las verdes colinas de Tuercespina» hacen burla de un libro de Hemingway?",
    "¿Sabías que en la arena Gurubashi aparece un cofre cada tres horas y todo el mundo se pelea por él?",
    "¿Sabías que el barón Revilgaz es el jefe goblin de la Bahía del Botín?",
    "¿Sabías que los Bucaneros Velasangre son los piratas enemigos de la Bahía del Botín?",
    "¿Sabías que los domingos hay un concurso de pesca en la Vega de Tuercespina?",
    "¿Sabías que el Monasterio Escarlata tiene cuatro partes: Cementerio, Biblioteca, Armería y Catedral?",
    "¿Sabías que la Alta Inquisidora Melenablanca resucita al comandante Mograine en la Catedral Escarlata?",
    "¿Sabías que Herod, en la Armería Escarlata, es famoso por girar como una peonza con su hacha?",
    "¿Sabías que el Castillo de Colmillo Oscuro fue el hogar del archimago Arugal, que trajo a los huargen?",
    "¿Sabías que los vecinos de Aldea Piroleña, en el Bosque de Argénteos, se convierten en huargen por la noche?",
    "¿Sabías que las peleas entre Molino Tarren y Costasur fueron las batallas de jugadores más famosas de la época?",
    "¿Sabías que en las Montañas de Alterac está Ravenholdt, la casa secreta de los pícaros?",
    "¿Sabías que en Classic la ciudad de Dalaran está cubierta por una cúpula violeta?",
    "¿Sabías que los enanos Martillo Salvaje de las Tierras del Interior vuelan a lomos de grifos?",
    "¿Sabías que la Horda tiene un pueblo de trols Revantusk en las Tierras del Interior?",
    "¿Sabías que en el Puerto de Menethil, en Los Humedales, salen los barcos de la Alianza hacia Kalimdor?",
    "¿Sabías que Grim Batol, en Los Humedales, fue donde los orcos Faucedraco tuvieron esclavizada a Alexstrasza?",
    "¿Sabías que el Kargath de Las Tierras Inhóspitas lleva el nombre del orco Kargath Garrafilada?",
    "¿Sabías que en Uldaman se descubre que los enanos descienden de los terráneos, seres de piedra de los titanes?",
    "¿Sabías que los troggs son, según la historia, terráneos que salieron mal?",
    "¿Sabías que en las Tierras de la Peste del Este está la Capilla de la Esperanza de la Luz, de la Alba Argenta?",
    "¿Sabías que la tumba de Uther el Iluminado está en las Tierras de la Peste del Oeste?",
    "¿Sabías que Arthas purificó Stratholme matando a sus vecinos antes de que la peste los convirtiera?",
    "¿Sabías que en Stratholme puedes salvar a Ysida Harmon si llegas hasta el barón Rivendare en menos de 45 minutos?",
    "¿Sabías que el líder de la Cruzada Escarlata en Stratholme es en realidad el señor del terror Balnazzar?",
    "¿Sabías que Scholomance, la escuela de nigromancia, está en Caer Darrow, en las Tierras de la Peste del Oeste?",
    "¿Sabías que Kel'Thuzad fue mago del Kirin Tor antes de fundar el Culto de los Malditos?",
    "¿Sabías que Arthas usó el poder de la Fuente del Sol para resucitar a Kel'Thuzad?",
    "¿Sabías que Naxxramas, la necrópolis de Kel'Thuzad, flota sobre las Tierras de la Peste del Este?",
    "¿Sabías que Arthas encontró la espada Agonía de Escarcha en Rasganorte y que estaba maldita?",
    "¿Sabías que Arthas mató a su propio padre, el rey Terenas, en el salón del trono de Lordaeron?",
    "¿Sabías que el Rey Exánime está encerrado en el Trono Helado, un bloque de hielo de Rasganorte?",

    -- Dragones, titanes y dioses -------------------------------------------------------
    "¿Sabías que hay cinco Vuelos de dragones: rojo, verde, azul, bronce y negro?",
    "¿Sabías que Alamuerte se llamaba Neltharion y era el guardián de la tierra antes de volverse loco?",
    "¿Sabías que Alamuerte lleva placas de metal atornilladas porque su cuerpo no aguantaba tanto poder?",
    "¿Sabías que Onyxia y Nefarian son hermanos e hijos de Alamuerte?",
    "¿Sabías que Nefarian se hacía llamar lord Victor Nefarius en la Montaña Roca Negra?",
    "¿Sabías que Vaelastrasz, en la Guarida Alanegra, es un dragón rojo corrompido que intenta ayudarte antes de atacar?",
    "¿Sabías que Chromaggus, de la Guarida Alanegra, es un experimento de Nefarian con todos los vuelos de dragones?",
    "¿Sabías que Ysera tiene siempre los ojos cerrados porque vive en el Sueño Esmeralda?",
    "¿Sabías que los cuatro dragones verdes de Classic aparecen junto a los Grandes Árboles de Vallefresno, Feralas, el Bosque del Ocaso y el Interior?",
    "¿Sabías que Nozdormu, el Atemporal, conoce el momento exacto de su propia muerte?",
    "¿Sabías que Alexstrasza es la Reina de los Dragones y la guardiana de la vida?",
    "¿Sabías que los titanes dieron forma a Azeroth, y que Sargeras fue uno de ellos antes de corromperse?",
    "¿Sabías que el Panteón de los titanes lo forman Aman'Thul, Eonar, Norgannon, Khaz'goroth, Aggramar y Golganneth?",
    "¿Sabías que, según la historia de Warcraft, dentro de Azeroth duerme el alma de un titán por nacer?",
    "¿Sabías que los Dioses Antiguos son C'Thun, Yogg-Saron, N'Zoth e Y'Shaarj?",
    "¿Sabías que Kil'jaeden y Archimonde eran líderes eredar antes de unirse a Sargeras?",
    "¿Sabías que Azeroth tiene dos lunas, la Dama Blanca y el Niño Azul?",
    "¿Sabías que el Culto del Martillo Crepuscular, que adora a los Dioses Antiguos, tiene campamentos en Silithus?",
    "¿Sabías que Cho'gall, el jefe del Martillo Crepuscular, es un ogro mago de dos cabezas?",
    "¿Sabías que el Alma de Dragón, el arma que Alamuerte usó contra los demás dragones, la creó él mismo?",

    -- Bandas y botines legendarios ----------------------------------------------------
    "¿Sabías que para invocar a Ragnaros hay que apagar unas runas con quintaesencia acuática?",
    "¿Sabías que Ragnaros grita «¡demasiado pronto!» cuando le despiertan antes de tiempo?",
    "¿Sabías que el Majordomo Executus es el criado que te deja pasar hasta Ragnaros?",
    "¿Sabías que Sulfuras, la Mano de Ragnaros, es un martillo legendario de Classic?",
    "¿Sabías que «¿Alguien ha dicho Trueno Furioso?» era el chiste más repetido del chat general?",
    "¿Sabías que la espada legendaria Trueno Furioso necesita dos fijaciones de Garr y del Barón Geddon?",
    "¿Sabías que Atiesh, el báculo legendario de Naxxramas, fue el bastón de Medivh?",
    "¿Sabías que la Crematoria corrupta que cae en Naxxramas es la espada que llevaba el antiguo héroe Mograine?",
    "¿Sabías que el famoso audio de Onyxia, el de «¡más dragoncitos!», hizo famosa la expresión «50 DKP menos»?",
    "¿Sabías que el aliento profundo de Onyxia ha tumbado a más bandas de las que ella misma recuerda?",
    "¿Sabías que en Cumbre de Roca Negra Superior manda el jefe de guerra Rend Puño Negro, que monta al dragón Gyth?",
    "¿Sabías que el vídeo de Leeroy Jenkins se grabó en la sala de los huevos de dragón de Cumbre de Roca Negra Superior?",
    "¿Sabías que el vídeo de Leeroy Jenkins es de mayo de 2005 y lo conoce hasta gente que nunca ha jugado?",
    "¿Sabías que en Zul'Gurub, Hakkar soltaba la Sangre Corrupta, una enfermedad que llegó a escaparse a las ciudades?",
    "¿Sabías que la epidemia de Sangre Corrupta de 2005 la estudiaron científicos de verdad para entender las epidemias?",
    "¿Sabías que los Cuatro Jinetes de Naxxramas obligan a la banda a pasarse a los tanques de unos a otros?",
    "¿Sabías que el Loto Negro es la hierba más rara de Classic y que aparece en sitios como las Estepas Ardientes o Silithus?",

    -- Clases y cosas del juego -----------------------------------------------------------
    "¿Sabías que en Classic los chamanes solo podían ser de la Horda y los paladines solo de la Alianza?",
    "¿Sabías que en Classic solo los tauren y los elfos de la noche podían ser druidas?",
    "¿Sabías que en Classic el primer punto de talento llega a nivel 10, y que a nivel 60 tienes 51?",
    "¿Sabías que en Classic la primera montura se consigue a nivel 40 y la épica a nivel 60?",
    "¿Sabías que en Classic la Piedra de hogar tarda una hora en volver a estar lista?",
    "¿Sabías que descansar en una posada o en una ciudad te da experiencia de descanso, que dobla la que ganas matando?",
    "¿Sabías que los enemigos grises ya no dan experiencia? ¡Has crecido demasiado para ellos!",
    "¿Sabías que el dragón dorado alrededor del retrato de un enemigo significa que es élite?",
    "¿Sabías que en Classic los cazadores tienen que alimentar a su mascota para tenerla contenta?",
    "¿Sabías que los cazadores consiguen su primera mascota a nivel 10 con una misión?",
    "¿Sabías que los brujos necesitan fragmentos de alma para invocar a muchos de sus demonios?",
    "¿Sabías que los brujos reciben su diablillo a nivel 1, el abisario a nivel 10 y la súcubo a nivel 20?",
    "¿Sabías que los brujos y los paladines de Classic consiguen su montura épica de clase con una larga cadena de misiones?",
    "¿Sabías que los druidas aprenden la forma acuática a nivel 16 y la de viaje a nivel 30?",
    "¿Sabías que los chamanes consiguen sus tótems con misiones: tierra, fuego, agua y aire?",
    "¿Sabías que los chamanes pueden resucitarse solos con Reencarnación, si llevan un ankh?",
    "¿Sabías que los guerreros consiguen la actitud defensiva a nivel 10 y la rabiosa a nivel 30?",
    "¿Sabías que los magos aprenden a teletransportarse a su capital a nivel 20 y a abrir portales a nivel 40?",
    "¿Sabías que en Classic cada raza de sacerdote tiene hechizos propios, como Maleficio de debilidad de los trols?",
    "¿Sabías que los pícaros pueden robar de los bolsillos de los enemigos con Robar?",
    "¿Sabías que los pícaros aprenden a hacer venenos con una misión a nivel 20?",
    "¿Sabías que en Classic hay que subir la habilidad con cada tipo de arma usándola?",
    "¿Sabías que en Classic las profesiones llegan como máximo a 300 puntos?",
    "¿Sabías que puedes tener dos profesiones principales, pero cocina, pesca y primeros auxilios las puedes tener todas?",
    "¿Sabías que los tauren tienen Cultivo, que les da 15 puntos extra en herboristería?",
    "¿Sabías que el Pisotón de guerra de los tauren aturde a los enemigos que tienen alrededor?",
    "¿Sabías que la Furia sangrienta de los orcos aumenta su ataque durante un rato?",
    "¿Sabías que los orcos tienen Robustez, que les hace resistir mejor los aturdimientos?",
    "¿Sabías que la habilidad Canibalizar de los no-muertos les cura comiendo cadáveres?",
    "¿Sabías que los trols tienen Berserking, que acelera sus ataques y hechizos durante un rato?",
    "¿Sabías que en ingeniería puedes elegir especialidad goblin, más explosiva, o gnoma, más creativa?",
    "¿Sabías que los jabalíes de Durotar son de las primeras víctimas de todos los orcos y trols novatos?",
    "¿Sabías que los kobolds de las minas gritan «¡tú no coger vela!»?",
    "¿Sabías que los múrlocs dicen «mrglglgl», y que nadie ha conseguido traducirlo?",

    -- PvP y fiestas del mundo ------------------------------------------------------------
    "¿Sabías que en los primeros tiempos una partida del Valle de Alterac podía durar horas, incluso días?",
    "¿Sabías que en el Valle de Alterac luchan los orcos Lobo Gélido contra los enanos Pico Tormenta?",
    "¿Sabías que en la Garganta Grito de Guerra luchan los Escoltas Grito de Guerra contra las Centinelas Ala de Plata?",
    "¿Sabías que en la Cuenca de Arathi luchan los Defilers de la Horda contra la Liga de Arathor?",
    "¿Sabías que el sistema de honor de Classic tenía 14 rangos, y el más alto de la Horda era Gran Señor de la Guerra?",
    "¿Sabías que la Feria de la Luna Negra la dirige Silas Luna Negra y que en Classic iba a Mulgore y a Elwynn?",
    "¿Sabías que en el Festival de Invierno el Gran Padre Invierno reparte regalos en Orgrimmar?",
    "¿Sabías que el reno Metzen del Festival de Invierno se llama así por Chris Metzen, de Blizzard?",
    "¿Sabías que en el Festival Lunar se honra a los ancestros visitando a los ancianos repartidos por el mundo?",
    "¿Sabías que en la Semana de los Niños puedes adoptar a un huérfano unos días y llevarle de excursión?",
    "¿Sabías que en el Festival del Fuego del Solsticio de Verano se encienden hogueras por toda Azeroth?",
    "¿Sabías que en la fiesta de Noblejardín se buscan huevos de colores, como en Pascua?",

    -- Warcraft en el mundo real ------------------------------------------------------------
    "¿Sabías que el primer Warcraft, Orcs & Humans, salió en 1994?",
    "¿Sabías que World of Warcraft salió en Europa el 11 de febrero de 2005?",
    "¿Sabías que World of Warcraft salió en América el 23 de noviembre de 2004? ¡Ya es todo un veterano!",
    "¿Sabías que Warcraft III, donde Thrall lleva a la Horda a Kalimdor, salió en 2002?",
    "¿Sabías que la voz original de Thrall era la de Chris Metzen, uno de los creadores de la historia de Warcraft?",
    "¿Sabías que World of Warcraft llegó a tener unos 12 millones de suscriptores?",
    "¿Sabías que World of Warcraft entró en el libro Guinness como el juego de rol en línea más popular?",
    "¿Sabías que South Park dedicó un capítulo entero a World of Warcraft y ganó un premio Emmy?",
    "¿Sabías que Mr. T salió en un anuncio de la tele haciendo de elfo de la noche con cresta?",
    "¿Sabías que el juego de cartas Hearthstone se llama así por la Piedra de hogar?",
    "¿Sabías que el Helado de fresa de Tigule y Foror es un homenaje a dos diseñadores de Blizzard?",
    "¿Sabías que existe una isla secreta para los maestros del juego, conocida como la Isla de los MJ?",
    "¿Sabías que la película de Warcraft se estrenó en 2016?",
    "¿Sabías que mucha gente que empezó a jugar en 2004 sigue jugando hoy? Viejos pero sabrosos, como nosotros.",
}

ns.CHEERS, ns.PURGE = A.CHEERS, A.PURGE

local MAX_LEN = 255
local function trimBytes(s, max)
    if #s <= max then return s end
    local cut = max
    while cut > 0 do
        local b = s:byte(cut + 1)
        if not b or b < 0x80 or b >= 0xC0 then break end
        cut = cut - 1
    end
    return s:sub(1, cut)
end
local function clean(s)
    s = tostring(s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|", "")
    s = s:gsub("[\r\n]+", " "):gsub("%s%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    return trimBytes(s, MAX_LEN)
end
local recent = {}
local function choose(list, prefix)
    if not list or #list == 0 then return nil end
    local seen = {}
    for _, k in ipairs(recent) do seen[k] = true end
    local idx
    for _ = 1, 30 do
        idx = math.random(#list)
        if not seen[prefix .. idx] then break end
    end
    recent[#recent + 1] = prefix .. idx
    while #recent > 200 do table.remove(recent, 1) end
    return list[idx]
end
local function short(name) return (tostring(name or ""):gsub("%-.*$", "")) end
local function fill(tpl, values)
    return (tpl:gsub("{(%a+)}", function(k) return values[k] or ("{" .. k .. "}") end))
end

-- Role-play line for the inactive purge: kind = "start" | "each" | "done".
function ns.PurgeText(kind, name)
    local list = ns.PURGE and ns.PURGE[kind]
    local tpl = choose(list, "p" .. kind)
    if not tpl then return nil end
    return clean(fill(tpl, { n = short(name), yo = short(UnitName and UnitName("player") or "") }))
end

------------------------------------------------------------------------
-- Level relevance: texts about talents, trainers, mounts, dungeons or raids only where they fit
------------------------------------------------------------------------
local PLACES = {   -- {pattern, from level}
    { "núcleo de magma", 45 }, { "onyxia", 45 }, { "naxxramas", 50 }, { "ahn'qiraj", 50 }, { "zul'gurub", 45 },
    { "nefarian", 50 }, { "ragnaros", 45 }, { "banda", 45 }, { "bandas", 45 }, { "épica", 40 }, { "épicas", 40 }, { "épico", 40 },
    { "zul'farrak", 35 }, { "gnomeregan", 20 }, { "roca negra", 40 }, { "azshara", 40 }, { "tanaris", 35 },
}
function ns.CheerFits(text, level)
    level = tonumber(level)
    if not level then return true end
    local t = tostring(text or ""):lower()
    if t:find("talento") and level < 10 then return false end
    -- trainers teach new ranks on even levels only
    if (t:find("instructor") or t:find("maestro de tu clase") or t:find("hechizo") or t:find("talento") or t:find("pergamino")) and level % 2 == 1 then return false end
    if t:find("montura") and not t:find("imaginaria") and not t:find("tendrás") and level < 30 then return false end
    if t:find("nivel 60") and level >= 60 and not t:find("{l}") and t:find("te jubilas") then return false end
    for _, p in ipairs(PLACES) do
        if t:find(p[1], 1, true) and level < p[2] - 10 then return false end
    end
    -- "a nivel N" facts: only while N is ahead (up to 10 levels before) or just reached
    local ok, any = false, false
    for n in t:gmatch("nivel (%d+)") do
        n = tonumber(n)
        if n and n ~= 60 and n ~= 11 then
            any = true
            if level <= n and level >= n - 10 then ok = true end
        end
    end
    if any and not ok then return false end
    return true
end
local function pick(list, prefix, level)
    if not list or #list == 0 then return nil end
    local fit = {}
    for i, s in ipairs(list) do if ns.CheerFits(s, level) then fit[#fit + 1] = i end end
    if #fit == 0 then return nil end
    local seen = {}
    for _, k in ipairs(recent) do seen[k] = true end
    local idx
    for _ = 1, 30 do
        idx = fit[math.random(#fit)]
        if not seen[prefix .. idx] then break end
    end
    recent[#recent + 1] = prefix .. idx
    while #recent > 200 do table.remove(recent, 1) end
    return list[idx]
end
local function bracket(l)
    if l <= 9 then return 1 elseif l <= 19 then return 2 elseif l <= 29 then return 3 elseif l <= 39 then return 4
    elseif l <= 49 then return 5 elseif l <= 58 then return 6 else return 7 end
end
local function anyOf(list, prefix) return choose(list, prefix) end
-- Body pool for a level: general + level range + (even levels) trainer + (even, 10+) talents + fitting facts
local function bodyFor(level)
    local B = ns.VPSTEXTS.body
    local r = math.random()
    if level % 2 == 0 and level >= 10 and r < 0.2 then return anyOf(B.talent, "bt") end
    if level % 2 == 0 and r < 0.35 then return anyOf(B.even, "be") end
    if r < 0.6 then return anyOf(B[bracket(level)], "bb" .. bracket(level)) end
    if r < 0.75 and ns.CHEERS and ns.CHEERS.facts then
        local fact = pick(ns.CHEERS.facts, "f", level)
        if fact then return fact end
    end
    return anyOf(B.g, "bg")
end
function ns.CheerText(name, level)
    local T = ns.VPSTEXTS
    level = tonumber(level) or 0
    local text
    if T and T.big[level] then
        local big = T.big[level]
        text = anyOf(big.open, "Bo" .. level) .. " " .. anyOf(big.body, "Bb" .. level) .. " " .. anyOf(big.close, "Bc" .. level)
    elseif T then
        text = anyOf(T.open, "o") .. " " .. bodyFor(level) .. " " .. anyOf(T.close, "c")
    end
    local values = { n = short(name), l = tostring(level) }
    local out = clean(fill(text or "¡{n} ha subido a nivel {l}!", values))
    if #out >= 250 then out = clean(fill(anyOf(T.open, "o") .. " " .. anyOf(T.close, "c"), values)) end
    return out
end
-- How many different level-up messages exist (for the settings text)
function ns.CheerVariety()
    local T = ns.VPSTEXTS
    local bodies = #T.body.g + #T.body.even + #T.body.talent
    for i = 1, 7 do bodies = bodies + #T.body[i] end
    return #T.open * bodies * #T.close + #T.big[40].open * #T.big[40].body * #T.big[40].close + #T.big[60].open * #T.big[60].body * #T.big[60].close
end

------------------------------------------------------------------------
-- Level-ups of every guild member (also those without VPS Hub), seen in the guild roster
------------------------------------------------------------------------
local function S() return ns.db and ns.db.settings or {} end
local lastLevel, primed = {}, false
local function congratulate(name, level)
    local text = ns.CheerText(name, level)
    local function send(t) if (t or "") ~= "" and ns.SendChat then ns.SendChat(t, "GUILD") end end
    if ns.WhisperLog and ns.WhisperLog.Prompt then
        ns.WhisperLog.Prompt(ns.L["Congratulate"], ns.L["Text for guild chat:"], text, send, ns.L["Send"])
    elseif ns.OpenChat then ns.OpenChat("/g " .. text) end
end
ns.CheerCongratulate = congratulate
if ns.Listen then
    ns.Listen("ROSTER", function()
        local roster = ns.Radar and ns.Radar.roster
        if not roster or #roster == 0 then return end
        for _, m in ipairs(roster) do
            local old = lastLevel[m.name]
            local lv = tonumber(m.level)
            if primed and old and lv and lv > old and m.online and not ns.isMe(m.name) and S().cheerRoster == true
                and ((ns.isOfficer and ns.isOfficer()) or (CanGuildInvite and CanGuildInvite())) then
                local p = ns.db and ns.db.members and ns.db.members[m.name]
                local hasHub = type(p) == "table" and p.v
                -- members with VPS Hub already get the Chronicle notice
                if not hasHub and ns.K and ns.K.Toast then
                    ns.K.Toast((ns.L["%s reached level %d!"]):format(ns.displayName(m.name), lv), ns.L["Click: congratulate in guild chat"],
                        ns.K.C and ns.K.C.amber, function() congratulate(m.name, lv) end, "chronicle", GetTime and (GetTime() + 300) or nil)
                end
            end
            if lv then lastLevel[m.name] = lv end
        end
        primed = true
    end, "Queued greetings")
end

------------------------------------------------------------------------
-- Welcome new members in guild chat (one officer only: skip if someone already greeted)
------------------------------------------------------------------------
ns.RecruitRaces = ns.RecruitRaces or {}
local function memberClass(name)
    local key = short(name):lower()
    for _, m in ipairs((ns.Radar and ns.Radar.roster) or {}) do
        if short(m.name):lower() == key then return m.class end
    end
end
function ns.WelcomeText(name)
    local T = ns.VPSTEXTS
    local key = short(name):lower()
    local cls = memberClass(name)
    local race = ns.RecruitRaces[key]
    local parts = { choose(T.wgreet, "wg") }
    local r = race and T.wrace[race]
    if r and math.random() < 0.5 then parts[#parts + 1] = choose(r, "wr" .. race)
    else parts[#parts + 1] = choose((cls and T.wclass[cls]) or T.wclass.any, "wc" .. tostring(cls)) end
    parts[#parts + 1] = choose(T.wdiscord, "wd")
    local out = clean(fill(table.concat(parts, " "), { n = short(name) }))
    if not out:find("discord.gg", 1, true) then out = clean(fill(T.wgreet[1] .. " " .. T.wdiscord[1], { n = short(name) })) end
    return out
end
function ns.WelcomeVariety()
    local T = ns.VPSTEXTS
    local c = 0
    for k, l in pairs(T.wclass) do if k ~= "any" then c = c + #l end end
    for _, l in pairs(T.wrace) do c = c + #l end
    return #T.wgreet * c * #T.wdiscord
end
local pending = {}
local JOIN = ERR_GUILD_JOIN_S and ("^" .. ERR_GUILD_JOIN_S:gsub("%.", "%%."):gsub("%%s", "(.+)") .. "$")
if ns.On then
    ns.On("CHAT_MSG_SYSTEM", function(msg)
        msg = ns.safe(msg)
        if not JOIN or type(msg) ~= "string" or S().welcomeNew ~= true then return end
        local who = msg:match(JOIN)
        if not who or ns.isMe(who) then return end
        if not (CanGuildInvite and CanGuildInvite()) then return end   -- officers/recruiters only
        local key = short(who):lower()
        pending[key] = true
        ns.RequestGuildRoster()
        -- random wait so several officers don't all greet; whoever greets first cancels the rest
        ns.After(6 + math.random() * 8, function()
            if not pending[key] then return end
            pending[key] = nil
            if ns.Comm and ns.Comm.Guild then ns.Comm.Guild("VPSWEL", key) end
            if ns.SendChat then ns.SendChat(ns.WelcomeText(who), "GUILD") end
            S().recruitStats = S().recruitStats or {}
            S().recruitStats.joins = (S().recruitStats.joins or 0) + 1
        end)
    end)
    ns.On("CHAT_MSG_GUILD", function(msg, sender)
        msg = ns.safe(msg)
        if type(msg) ~= "string" then return end
        if not next(pending) then return end
        -- A protected string can still report its type as string.
        local ok, low = pcall(string.lower, msg)
        if not ok then return end
        low = ns.safe(low)
        if type(low) ~= "string" then return end
        local readable, welcome = pcall(function()
            return string.find(low, "bienvenid", 1, true) or string.find(low, "welcome", 1, true)
        end)
        if not readable or not ns.safe(welcome) then return end
        for key in pairs(pending) do
            local matched, at = pcall(string.find, low, key, 1, true)
            if matched and ns.safe(at) then pending[key] = nil end
        end
    end)
end

if ns.Comm and ns.Comm.On then
    -- another officer already greeted this newcomer
    ns.Comm.On("VPSWEL", function(sender, _, key)
        if type(key) == "string" and #key < 40 and not ns.isMe(sender) then pending[key:lower()] = nil end
    end)
end
