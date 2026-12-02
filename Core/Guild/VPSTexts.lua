-- VPS Hub · Viejos pero Sabrosos: level-up celebrations, welcomes and recruitment ads (Spanish on purpose).
-- Messages are built from parts (opening + body + closing), which gives thousands of different texts
-- with little memory. Tokens: {n} name, {l} level, {c} class, {r} race.
-- Rules: bodies about spells, trainers or talents only on even levels (talents from 10);
-- big celebrations at 40 and 60; every level-up text says clearly that we celebrate the level-up.
local _, ns = ...
local T = {}
ns.VPSTEXTS = T

------------------------------------------------------------------------
-- Level-up: openings (always say it is a level-up)
------------------------------------------------------------------------
T.open = {
    "¡{n} ha subido a nivel {l}!",
    "¡Subida de nivel en el asilo: {n} ya es nivel {l}!",
    "¡Celebramos la subida de nivel de {n}: nivel {l}!",
    "¡Atención, abuelos: {n} acaba de subir a nivel {l}!",
    "¡Ding! {n} sube a nivel {l}.",
    "¡Toca celebrar! {n} ha alcanzado el nivel {l}.",
    "¡Nivel {l} para {n}! Subida de nivel confirmada.",
    "¡Que suenen las campanas: {n} ha subido al nivel {l}!",
    "¡Enhorabuena, {n}, por tu subida al nivel {l}!",
    "¡Felicidades, {n}! Acabas de subir a nivel {l}.",
    "¡Brindamos por {n}, que ya es nivel {l}!",
    "¡Otra subida de nivel en la hermandad: {n} llega al {l}!",
    "¡{n} sube un escalón más: nivel {l}!",
    "¡Celebración en la posada: {n} ha llegado al nivel {l}!",
    "¡Bravo, {n}! Subes a nivel {l}.",
    "¡La hermandad celebra tu nivel {l}, {n}!",
    "¡{n} ha conseguido el nivel {l}! A celebrarlo.",
    "¡Arriba ese nivel {l}, {n}! Subida de nivel a la vista de todos.",
    "¡Noticia en el asilo: {n} sube a nivel {l}!",
    "¡Lok'tar, {n}! Has subido a nivel {l}.",
    "¡Por la Horda y por {n}, que alcanza el nivel {l}!",
    "¡Qué alegría: {n} ya es nivel {l}!",
    "¡Subidón de nivel para {n}: nivel {l} conseguido!",
    "¡Hoy celebramos el nivel {l} de {n}!",
    "¡Zug zug! {n} acaba de llegar al nivel {l}.",
    "¡Aplausos para {n}, que sube a nivel {l}!",
    "¡{n} estrena nivel: ya es nivel {l}!",
    "¡Tenemos subida de nivel! {n} pasa al nivel {l}.",
    "¡Felicidades por ese nivel {l}, {n}!",
    "¡Que lo sepa todo Orgrimmar: {n} es nivel {l}!",
    "¡Gran noticia: {n} ha subido al nivel {l}!",
    "¡{n} suma un nivel más y ya va por el {l}!",
    "¡Celebramos contigo, {n}: nivel {l}!",
    "¡Un nivel más para la colección de {n}: el {l}!",
    "¡Ese nivel {l} se celebra, {n}!",
    "¡Enhorabuena por subir a nivel {l}, {n}!",
    "¡La sala común aplaude: {n} llega al nivel {l}!",
    "¡Qué subida, {n}! Nivel {l} en el bolsillo.",
    "¡Celebración de nivel: {n} alcanza el nivel {l}!",
    "¡A sacar las galletas: {n} sube a nivel {l}!",
}

------------------------------------------------------------------------
-- Level-up: closings
------------------------------------------------------------------------
T.close = {
    "¡Salud!", "¡La hermandad está orgullosa!", "¡A por el siguiente!", "¡Así se hace!", "¡Lok'tar ogar!",
    "¡Los años pasan, pero el DPS permanece!", "¡Viejos pero sabrosos!", "¡Zug zug!", "¡Que siga la racha!",
    "¡Esto merece una ronda en la posada!", "¡Te lo has ganado!", "¡Seguimos contigo!", "¡Por la Horda!",
    "¡Que los ancestros te guíen!", "¡A seguir sumando!", "¡Qué orgullo de abuelo!", "¡Bien hecho!",
    "¡Celebramos contigo!", "¡Que no pare la fiesta!", "¡Nos vemos en la cima!", "¡Despacito y con buena letra!",
    "¡Grande!", "¡Enhorabuena otra vez!", "¡Sigue así!", "¡El asilo te aplaude!", "¡Bastón en alto!",
    "¡Dentadura en alto!", "¡Que el botín te acompañe!", "¡Ni el reúma te para!", "¡A por todas!",
}

------------------------------------------------------------------------
-- Level-up: bodies. Tables by tag: g = any level; even = only even levels (spells/trainer);
-- talent = only even levels from 10; and level ranges.
------------------------------------------------------------------------
T.body = {
    g = {
        "Como el buen vino: cuanto más viejo, más sabroso.",
        "Ni la siesta ni las rodillas te han frenado.",
        "La experiencia no se compra, se farmea.",
        "Lento pero seguro, como hacíamos las cosas antes.",
        "Las canas son puntos de experiencia que se ven.",
        "Más curtido que un cuero de kodo.",
        "Esto se celebra con un carajillo en la posada.",
        "Que tiemblen los enemigos, que el abuelo viene fuerte.",
        "La juventud está sobrevalorada.",
        "Cada nivel cuenta y este lo has bordado.",
        "Paso a paso se llega a la cima.",
        "Hoy invitas tú a las rosquillas.",
        "Tu bastón pega más fuerte que ayer.",
        "La paciencia tiene premio y se llama nivel nuevo.",
        "Viejo no: vintage.",
        "Hasta el espíritu sanador te echa de menos.",
        "Ya puedes presumir en la tertulia.",
        "Las rodillas crujen, pero el ánimo no.",
        "Sin prisa pero sin pausa, como debe ser.",
        "Con la sabiduría de los años y un buen botín.",
        "Los mobs ya te miran con respeto.",
        "A este paso te ponen una estatua en el Valle de la Fuerza.",
        "Que alguien avise a los bardos: hay canción nueva.",
        "La hermandad entera te aplaude.",
        "Nada como la experiencia de un veterano.",
    },
    even = {
        "Pásate por tu instructor: hoy hay hechizos o rangos nuevos para ti.",
        "Nivel par: el instructor de tu clase ya te espera con hechizos nuevos.",
        "No olvides entrenar: los niveles pares traen novedades en el instructor.",
        "Ponte las gafas de cerca para leer tus hechizos nuevos.",
        "Ve al instructor antes de seguir: hay rangos nuevos que aprender.",
        "Recuerda colocar los hechizos nuevos en la barra.",
    },
    talent = {
        "Tienes un punto de talento recién salido del horno: ¡gástalo con cabeza!",
        "Revisa tus talentos: hay punto nuevo esperando.",
        "Punto de talento a la vista. Si dudas, pregunta en el foro de tu clase en Discord.",
        "Talento nuevo disponible: la guía de VPS Hub te dice cuál toca.",
    },
    [1] = {   -- 2-9
        "Empiezas con buen pie en tu tierra natal.",
        "Los jabalíes de Durotar ya te tienen miedo.",
        "Pronto llegará el nivel 10 y con él grandes novedades.",
        "Todo gran viaje empieza con unos pocos niveles.",
        "Si te pierdes, la hermandad te orienta.",
    },
    [2] = {   -- 10-19
        "Los Baldíos te esperan con sus misiones (y con la mujer de Mankrik).",
        "La Sima Ígnea ya está a tu alcance: ¡busca grupo en la hermandad!",
        "Las Cuevas de los Lamentos te llaman pronto.",
        "Ya no eres un novato: eres un aprendiz con futuro.",
        "Buen momento para elegir profesiones si aún no lo has hecho.",
    },
    [3] = {   -- 20-29
        "El Castillo de Colmillo Oscuro te espera con sus huargos.",
        "Las Cavernas de Brazanegra son buen plan para esta franja.",
        "Bosque de Argénteos y Vega de Tuercespina ya son tu casa.",
        "Ya empiezas a dar miedo de verdad.",
        "Mitad del camino hacia la montura: ¡ánimo!",
    },
    [4] = {   -- 30-39
        "El Monasterio Escarlata te espera: ¡pide grupo en la hermandad!",
        "El Horado Rajacieno ya está a tu altura.",
        "Ya casi hueles la montura del 40.",
        "Desolace y Mil Agujas te esperan con misiones.",
        "Pasada la mitad del viaje al 60: esto ya no hay quien lo pare.",
    },
    [5] = {   -- 41-49
        "Uldaman y Zul'Farrak ya te miran desde lejos.",
        "Con montura todo va más rápido: ¡a por el 50!",
        "Tanaris y Feralas te esperan.",
        "Ya eres un veterano con todas las letras.",
        "Las Tierras Inhóspitas tienen misiones para ti.",
    },
    [6] = {   -- 50-58
        "Profundidades de Roca Negra está a la vuelta de la esquina.",
        "El Templo de Atal'Hakkar y Maraudon son buena opción.",
        "Ya se huele el 60 desde aquí.",
        "Un'Goro, Frondavil y Cuna del Invierno te esperan.",
        "Empieza a pensar en tu equipo para las mazmorras de nivel 60.",
    },
    [7] = {   -- 59
        "Un nivel más y llegas a la cima. ¡Aguanta!",
        "La última cuesta: la hermandad empuja contigo.",
        "Ve preparando el discurso para el 60.",
    },
}
-- Facts reused from the older pool (filtered by level in Cheers.lua) can join as extra body.

------------------------------------------------------------------------
-- Big celebrations: level 40 and 60 (own openings, bodies and closings)
------------------------------------------------------------------------
T.big = {
    [40] = {
        open = {
            "¡¡NIVEL 40!! ¡{n} ha subido a nivel 40!",
            "¡Fiesta en el asilo: {n} celebra su subida al nivel 40!",
            "¡Atención Horda: {n} ya es nivel 40!",
            "¡Tambores de Orgrimmar para {n}: nivel 40 conseguido!",
            "¡{n} llega al gran nivel 40! ¡A celebrarlo por todo lo alto!",
            "¡Que se pare todo: {n} acaba de subir a nivel 40!",
            "¡Subida de nivel histórica: {n} alcanza el 40!",
            "¡Lok'tar ogar, {n}! ¡Nivel 40!",
            "¡Brindis general por {n}, que llega al nivel 40!",
            "¡Nivel 40, {n}! El asilo entero sale a celebrarlo.",
        },
        body = {
            "¡Hora de la montura! Se acabó ir a pie como en la mili.",
            "Las rodillas te lo agradecerán: ¡por fin montura!",
            "Los cuarenta son los nuevos veinte, y además con montura.",
            "Ya puedes cabalgar por Azeroth como un señor.",
            "Si te falta oro para la montura, pregunta en la hermandad.",
            "Ya no hay excusa para llegar tarde a las quedadas.",
            "Pasa por el instructor de monta y luego por el tuyo: hoy toca de todo.",
            "Mitad de viaje superada con nota: el 60 ya se ve en el horizonte.",
            "A partir de ahora Uldaman, Zul'Farrak y Maraudon son tu patio.",
            "Pásate por tu instructor: el 40 trae hechizos y talentos nuevos.",
        },
        close = {
            "¡Esto se celebra con cocido para toda la hermandad!", "¡Que suenen los tambores!", "¡Viva el jinete más sabroso!",
            "¡La posada invita esta noche!", "¡Bastones en alto por {n}!", "¡Por la Horda y por tu montura!",
        },
    },
    [60] = {
        open = {
            "¡¡¡NIVEL 60!!! ¡{n} ha llegado a la cima!",
            "¡Que retumbe Orgrimmar: {n} sube a nivel 60!",
            "¡Celebración máxima en el asilo: {n} es nivel 60!",
            "¡Lok'tar ogar, {n}! ¡NIVEL 60 conseguido!",
            "¡La Horda tiene un nuevo campeón: {n} alcanza el nivel 60!",
            "¡Por fin, {n}! ¡Subes a nivel 60!",
            "¡Fiesta grande, abuelos: {n} ya es nivel 60!",
            "¡Nivel 60 para {n}! ¡Esto se celebra a lo grande!",
            "¡Histórico: {n} ha completado el viaje hasta el nivel 60!",
            "¡Que paren las máquinas: {n} sube al nivel 60!",
        },
        body = {
            "Bienvenido a la cima: ahora empieza lo mejor.",
            "Ya puedes jubilarte... de subir niveles. Ahora toca bandas.",
            "El Núcleo de Magma acaba de recibir una mala noticia.",
            "Una leyenda más en la hermandad: ¡a por el equipo épico!",
            "Te has ganado un sitio de honor en la posada y en las bandas.",
            "Sabroso, veterano y al máximo: no se puede pedir más.",
            "Lo bueno se hace esperar, y tú eres de lo mejor.",
            "Stratholme, Scholomance y Roca Negra te esperan con botín.",
            "Pásate por tu instructor: los últimos hechizos ya son tuyos.",
            "Ahora a por la sintonización de Onyxia y el Núcleo: pregunta en Discord.",
        },
        close = {
            "¡Que suenen los tambores de Orgrimmar!", "¡Gloria eterna al abuelo más sabroso!", "¡La hermandad entera se pone en pie!",
            "¡Barra libre de grog en la posada!", "¡Lok'tar ogar!", "¡Por la Horda, por la hermandad y por {n}!",
        },
    },
}

------------------------------------------------------------------------
-- Welcome: greetings, class lines, race lines, Discord lines
------------------------------------------------------------------------
T.wgreet = {
    "¡Bienvenido al asilo, {n}!", "¡{n} se une a <Viejos pero Sabrosos>!", "¡Bienvenido a la familia, {n}!",
    "¡Que suene la campana: {n} ya es de los nuestros!", "¡Saludad a {n}, nuevo inquilino del asilo!",
    "¡Atención, abuelos: llega {n}!", "¡{n} acaba de entrar por la puerta del asilo!", "¡Bienvenido, {n}!",
    "¡Una silla más en la posada para {n}!", "¡{n} ya forma parte de la hermandad más sabrosa!",
    "¡Lok'tar, {n}! Bienvenido.", "¡Damos la bienvenida a {n}!", "¡Nuevo abuelo a bordo: {n}!",
    "¡Qué alegría tenerte aquí, {n}!", "¡{n} se sienta junto a la chimenea con nosotros!",
    "¡Bienvenido a casa, {n}!", "¡Abrid paso, que llega {n}!", "¡{n}, tu habitación en el asilo está lista!",
    "¡Zug zug, {n}! Ya eres de la hermandad.", "¡Recibimos a {n} con los brazos abiertos!",
}
T.wclass = {
    WARRIOR = {
        "Un guerrero más para la primera línea: los tanques nunca sobran.",
        "Con tu escudo y tu hacha, las mazmorras van a ir más rápidas.",
        "Los guerreros mandan en las actitudes y tú mandarás en las mazmorras.",
        "Ya tenemos quien aguante los golpes mientras los abuelos curan.",
        "Un guerrero sabroso vale por dos.",
        "Prepara la Embestida: hay mucho que cargar contigo.",
    },
    PALADIN = {
        "Un paladín para bendecirnos a todos: ¡qué lujo!",
        "Luz, martillo y bendiciones: llegas con todo.",
        "Los paladines siempre son bienvenidos en mazmorras y bandas.",
        "Ya tenemos quien levante a los abuelos caídos.",
        "Tu burbuja y tus bendiciones van a dar mucho juego.",
        "Que la Luz te acompañe... y a nosotros contigo.",
    },
    HUNTER = {
        "Un cazador y su mascota: dos miembros por el precio de uno.",
        "Tu puntería y tu mascota ya tienen sitio en la hermandad.",
        "Que no se te olvide alimentar a la mascota: aquí la queremos contenta.",
        "Las flechas de un cazador sabroso nunca fallan.",
        "Cazador a bordo: los mobs ya están nerviosos.",
        "Trampas, tiros y mascota: llegas bien equipado.",
    },
    ROGUE = {
        "Un pícaro entre nosotros: guardad bien las bolsas.",
        "Sigilo, venenos y golpes bajos: bienvenido al asilo.",
        "Los pícaros sabrosos atacan desde las sombras... y desde la posada.",
        "Tus puñales tienen sitio en todas nuestras mazmorras.",
        "Que no se entere nadie de que has llegado... salvo nosotros.",
        "Un pícaro más para abrir cajas y cerraduras.",
    },
    PRIEST = {
        "Un sacerdote: ¡los abuelos ya respiran tranquilos!",
        "Tus curas y escudos valen oro en cada mazmorra.",
        "Sanación o sombras, aquí hay sitio para ambos caminos.",
        "Con un sacerdote cerca, nadie se queda en el suelo.",
        "Tus Palabras de poder ya tienen a quién proteger.",
        "Tenemos mentora de sacerdote en Discord: ¡aprovéchala!",
    },
    SHAMAN = {
        "Un chamán y sus tótems: ¡los espíritus están contentos!",
        "Tus tótems darán vida a cualquier grupo.",
        "Rayos, curas y lobo fantasmal: llegas con todo.",
        "Los ancestros te han traído hasta el asilo.",
        "Un chamán sabroso vale su peso en tótems.",
        "Que los elementos te acompañen en la hermandad.",
    },
    MAGE = {
        "Un mago: ¡ya tenemos agua y comida para todos!",
        "Bolas de fuego y portales: llegas como agua de mayo.",
        "Tus ovejas y tus ventiscas serán leyenda en las mazmorras.",
        "Un mago sabroso nunca deja a nadie sin merienda.",
        "Fuego, escarcha o arcano: aquí hay sitio para todos.",
        "Los portales a Orgrimmar ya tienen dueño.",
    },
    WARLOCK = {
        "Un brujo y sus demonios: el asilo se vuelve interesante.",
        "Piedras de alma y de salud: llegas con regalos.",
        "Tus maldiciones y tus demonios tienen sitio en cada grupo.",
        "Tenemos mentor de brujo en Discord: ¡pásate a saludar!",
        "Un brujo sabroso invoca a la hermandad a donde haga falta.",
        "Ya tenemos quien nos invoque a las mazmorras.",
    },
    DRUID = {
        "Un druida: tanque, curandero o lo que haga falta.",
        "Oso, gato o lechúcico: aquí cabe cualquier forma.",
        "Tus curas y tus formas darán mucho juego a la hermandad.",
        "La naturaleza te ha traído al asilo más sabroso.",
        "Un druida sabroso vale por tres clases.",
        "Prepara Renacer: los abuelos se caen mucho.",
    },
    any = {
        "Aquí se sube con calma y se aprende sin prisas.",
        "Somos más de 600 y siempre hay alguien para ayudarte.",
        "Tenemos mentores de clase, guías en español y mazmorras a diario.",
        "Si tienes dudas, pregunta sin miedo: aquí nadie sabe todo.",
        "Esta es una hermandad de buen rollo y cero dramas.",
    },
}
T.wrace = {
    ["orco"] = { "Un orco más para el clan: ¡Lok'tar!", "La sangre orca siempre es bienvenida en la Horda.", "Fuerza orca para el asilo más sabroso." },
    ["trol"] = { "¡Un trol! Ya tenemos quien regenere vida en combate.", "Los trols Lanza Negra siempre son bienvenidos.", "Ritmo trol para la hermandad: ¡ven, ven!" },
    ["tauren"] = { "Un tauren: el más grande y el más tranquilo de la sala.", "Que la Madre Tierra te bendiga, tauren.", "Con un tauren cerca, nadie se siente pequeño." },
    ["no muerto"] = { "Un renegado: ya tenemos a alguien que no teme a nada.", "La Reina Alma en Pena estaría orgullosa de ti.", "Un no-muerto en el asilo: aquí la edad sí que no importa." },
    ["renegado"] = { "Un renegado: ya tenemos a alguien que no teme a nada.", "Los Renegados de Entrañas siempre son bienvenidos.", "Un no-muerto en el asilo: aquí la edad sí que no importa." },
}
T.wdiscord = {
    "Únete a nuestro Discord: discord.gg/c5CAb5TRBb",
    "Te esperamos en Discord: discord.gg/c5CAb5TRBb",
    "Pásate por Discord y haz el onboarding: discord.gg/c5CAb5TRBb",
    "En Discord tienes guías y foros de tu clase: discord.gg/c5CAb5TRBb",
    "Entra en Discord para mazmorras con voz: discord.gg/c5CAb5TRBb",
    "Preséntate en la taberna de Discord: discord.gg/c5CAb5TRBb",
    "Dudas, guías y grupos en nuestro Discord: discord.gg/c5CAb5TRBb",
    "No te pierdas nada, entra en Discord: discord.gg/c5CAb5TRBb",
    "En Discord te ayudan los mentores de clase: discord.gg/c5CAb5TRBb",
    "Lo mejor del asilo está en Discord: discord.gg/c5CAb5TRBb",
}

------------------------------------------------------------------------
-- Recruitment ads (32, all different)
------------------------------------------------------------------------
T.ads = {
    "¡<Viejos pero Sabrosos> recluta! Más de 600 abuelos con Discord activo, mentores de clase, guías en español y grupos para mazmorras cada día. Aquí nadie se queda atrás, aunque vayamos con bastón. ¡Susúrrame y te invito!",
    "¿Cansado de subir solo? En <Viejos pero Sabrosos> somos más de 600 y siempre hay alguien para mazmorras, misiones o una charla en Discord. Los años pasan, pero el DPS permanece. ¡Susurra para invitación!",
    "El asilo abre sus puertas: <Viejos pero Sabrosos>, hermandad Horda con +600 miembros, Discord activo, foros por clase con macros y addons. Trae tu dentadura y únete. ¡Susúrrame!",
    "<Viejos pero Sabrosos> busca sangre nueva (y vieja también). +600 miembros, buen ambiente, ayuda para novatos y bandas en camino. ¿Te apuntas? Susúrrame y te invito.",
    "Aquí se juega con calma pero se pega fuerte. <Viejos pero Sabrosos>: +600 jugadores, Discord con voz para mazmorras, rol y PvP, mentores por clase y cero dramas. ¡Pide invitación por susurro!",
    "¿Primera vez en WoW Forever o vuelves tras años? En <Viejos pero Sabrosos> te enseñamos sin prisas: mentores, guías en español y +600 compañeros. ¡Susúrrame!",
    "Se buscan abuelos con ganas de aventura. <Viejos pero Sabrosos> (Horda): +600 miembros, mazmorras a diario y quejas de espalda incluidas. ¡Susurra y entra!",
    "Las mejores historias de Azeroth se cuentan junto a la chimenea. Únete a <Viejos pero Sabrosos>: +600 miembros y comunidad activa en Discord. ¡Susúrrame!",
    "Como el buen vino, <Viejos pero Sabrosos> mejora con los años. Hermandad Horda en español, +600 miembros y siempre alguien para ayudarte. ¡Susúrrame!",
    "¿Buscas hermandad sin dramas y con buen humor? <Viejos pero Sabrosos> te espera con mazmorras, Discord y abuelos expertos. ¡Susurra para invitación!",
    "En <Viejos pero Sabrosos> la edad es un número y el DPS una forma de vida. +600 miembros, mentores de clase y Discord activo. ¡Te invitamos ya!",
    "¿Te pierdes en Azeroth? Los abuelos de <Viejos pero Sabrosos> conocemos cada camino. Ayuda, guías y grupos en español. ¡Susúrrame y entras!",
    "Merienda a las cinco, mazmorras a las seis: así es <Viejos pero Sabrosos>. +600 miembros Horda con Discord. ¡Susurra para unirte!",
    "<Viejos pero Sabrosos>: la hermandad Horda donde nadie te mete prisa. Sube a tu ritmo con +600 compañeros. ¡Susúrrame y te invito!",
    "Bastón en mano y hacha en la otra: <Viejos pero Sabrosos> recluta todas las clases y niveles. Discord, guías y buen ambiente. ¡Susurra!",
    "¿Quieres grupo para mazmorras sin esperar horas? En <Viejos pero Sabrosos> somos +600 y siempre hay alguien. ¡Pide invitación por susurro!",
    "Tanques, sanadores y DPS: en <Viejos pero Sabrosos> hay sitio para todos. Hermandad Horda en español con Discord activo. ¡Susúrrame!",
    "Del nivel 1 al 60 contigo: <Viejos pero Sabrosos> te acompaña con mentores de clase y guías propias. ¡Susurra y entra al asilo!",
    "Ni prisas ni malos rollos: solo abuelos sabrosos jugando juntos. <Viejos pero Sabrosos> recluta. ¡Susúrrame para tu invitación!",
    "Nuestro addon propio, VPS Hub, te ayuda con talentos, macros y mazmorras. Ven a <Viejos pero Sabrosos> y pruébalo. ¡Susúrrame!",
    "¿Te gusta el rol o el PvP? <Viejos pero Sabrosos> tiene canales para ambos en Discord, además de mazmorras a diario. ¡Susurra!",
    "Los veteranos enseñan y los nuevos aprenden: así funciona <Viejos pero Sabrosos>. +600 miembros Horda. ¡Pide invitación!",
    "La posada más animada de la Horda se llama <Viejos pero Sabrosos>. Discord con voz, guías y grupos. ¡Susúrrame y te guardamos silla!",
    "¿Vuelves a WoW después de años? Aquí también. <Viejos pero Sabrosos> es tu hermandad: calma, humor y ayuda. ¡Susurra!",
    "Bandas en camino y mazmorras ya: <Viejos pero Sabrosos> crece cada día. Únete a +600 abuelos Horda. ¡Susúrrame!",
    "Profesiones, oro y botín: en <Viejos pero Sabrosos> nos ayudamos con todo. Hermandad Horda en español. ¡Pide invitación!",
    "<Viejos pero Sabrosos> no es solo una hermandad, es un asilo con Discord, foros por clase y abuelos de oro. ¡Susúrrame!",
    "¿Juegas solo? Ya no. <Viejos pero Sabrosos> te recibe con +600 compañeros y grupos cada día. ¡Susurra y entra!",
    "Lok'tar, viajero. <Viejos pero Sabrosos> busca miembros de la Horda con ganas de pasarlo bien. ¡Susúrrame y te invito!",
    "Aquí las canas dan puntos de experiencia. <Viejos pero Sabrosos> recluta todas las edades y clases. ¡Susurra para entrar!",
    "Hermandad hispana de la Horda con más de 600 miembros: <Viejos pero Sabrosos>. Discord, mentores y mazmorras. ¡Susúrrame!",
    "¿Buscas una casa en Azeroth? El asilo <Viejos pero Sabrosos> tiene la chimenea encendida para ti. ¡Susurra para tu invitación!",
}
