-- VPS Hub: guía de uso (basada en la guía de Messihas). Entrada propia en el lateral.
-- Texto en español: es el idioma de la hermandad. Cada tarjeta con página tiene un botón "Abrir".
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local GUIDES = {
    {
        title = "Primeros pasos",
        items = {
            { title = "Abrir VPS Hub", text = "Escribe /vps o /vpshub, o pulsa el botón del minimapa. No hace falta usar todos los módulos: consulta lo que necesites y activa solo los avisos que quieras." },
            { title = "Cómo moverte", text = "El lateral tiene 7 áreas: Inicio, Mi personaje, Mazmorras y grupos, Banda, Hermandad, Profesiones y Ayuda y ajustes. Al entrar en un área, arriba salen sus páginas; algunas páginas tienen además sus propias pestañas. Usa el buscador del lateral para ir directo a una página." },
            { page = "modules", title = "Muestra solo lo que usas", text = "En Ayuda y ajustes → Módulos puedes ocultar o volver a mostrar cada página. Si apagas todas las páginas de un módulo, deja de cargarse tras /reload y el addon usa menos memoria." },
            { title = "¿Vienes a por algo concreto?", text = "Una misión o entrada → Mazmorras. Completar un grupo → Buscar grupo. Un encantamiento → VPS Crafting. Apuntarte a una banda → Banda → Eventos. Votar → Hermandad → Encuestas." },
            { title = "Datos compartidos", text = "Mucha información viene de lo que otros miembros con el addon han registrado y sincronizado. Si algo falta, puede que nadie lo haya compartido aún. Los mandos de raid y oficiales ven acciones extra." },
        },
    },
    {
        title = "Inicio",
        items = {
            { page = "board", title = "Tablón", text = "Notas de la hermandad: buscar u ofrecer algo, avisar de una fecha o compartir información que no debe perderse en el chat. La pestaña Objetivos muestra proyectos compartidos con pasos y materiales; registra tus aportaciones." },
            { page = "home", title = "Panel", text = "Resumen de actividad de la guild y accesos rápidos. Úsalo para ver qué hay de nuevo y entra al módulo correspondiente para apuntarte o gestionar algo." },
        },
    },
    {
        title = "Mi personaje",
        items = {
            { page = "insta", title = "Perfil", text = "Tu ficha: Estadísticas, Diario, Logros (rango y recompensas de VPS Hub, no es tu rango de hermandad), Aventura, Tareas semanales y Habilidades (profesiones y reputación)." },
            { page = "cheapup", title = "Mejoras baratas (VPS Upgrade)", text = "Abre la Casa de Subastas y pulsa Escanear subastas. Elige especialización, pon un tope de oro (0 = sin límite) y mira alternativas por ranura, mejora y precio. Antes de comprar verifica precio y sufijo exacto: dos piezas con el mismo nombre pueden tener estadísticas distintas. /vps mejoras abre la página." },
            { page = "bags", title = "Bolsas y alts", text = "Busca un objeto en bolsas y bancos de todos tus personajes. Es una foto guardada: entra con cada alt y abre su banco para actualizarla." },
        },
    },
    {
        title = "Mazmorras y grupos",
        items = {
            { page = "dungeons", title = "Mazmorras", text = "Ficha de cada instancia: nivel, jefes, botín (por jefe o todo junto), misiones con requisitos e inicio/entrega, y mapa. El botón de grupo lleva al buscador; el de evento abre Banda. Grupo = jugar ahora; evento = convocar con fecha." },
            { page = "groups", title = "Buscar grupo", text = "Elige categoría (Mazmorras, Bandas, Misiones, Más), define tu rol y pide hueco. Una solicitud no te mete en el grupo: espera la invitación. Para organizar: Crear grupo, revisa solicitudes, invita y cierra el anuncio al completar." },
            { page = "party", title = "Mi grupo", text = "Tu grupo real: integrantes, datos de personaje y misiones en común. Puedes pedir que alguien comparta una misión. Según módulos, también Bendiciones para paladines y tiradas." },
            { page = "social", title = "Misiones juntos", text = "Miembros con tus mismas misiones, por misión o por persona. Susúrrales para agruparos; abrir la ficha no forma el grupo. Puedes recibir un aviso cuando alguien acepta tu misión." },
            { page = "questitems", title = "Objetos de misión", text = "Busca quién ofrece el objeto que necesitas o marca con qué puedes ayudar. Comprueba que se pueda comerciar: el addon no puede enviar objetos ligados." },
        },
    },
    {
        title = "Banda",
        items = {
            { page = "raid", title = "Eventos", text = "Abre una convocatoria, revisa fecha, instancia y plazas y apúntate con tu rol. Apuntarse no garantiza plaza. Pestañas: Botín (quién recibió qué), Reservas (soft reserve), Reglas del reparto e IDs (bloqueos de tus personajes)." },
            { page = "kader", title = "Plantilla de banda", text = "Equipos fijos con titulares, suplentes y ausencias. Marca si faltarás a una fecha. No sustituye apuntarse al evento." },
            { page = "tactics", title = "Preparación", text = "Tácticas por jefe y rol, mapa táctico con posiciones, tu control personal (consumibles, resistencias, durabilidad), monitor de bufos e informes de intentos y wipes." },
            { page = "fight", title = "Ranking de combate", text = "Daño, sanación y daño recibido registrados. Sirve para comparar o revisar un combate; depende de lo que se haya registrado." },
            { page = "raidlead", title = "Liderazgo de banda", text = "Solo con permisos: nuevo evento, distribución de botín, formación de grupos (10/20/40), puntos, revisión de plantilla, comprobación de banda y hora de banda. Flujo: hora → evento → inscripciones → formación → preparación → reparto." },
        },
    },
    {
        title = "Hermandad",
        items = {
            { page = "radar", title = "Miembros", text = "Roster con conectados, búsqueda por nombre, zona o profesión, y perfiles con personajes, profesiones e insignias según lo compartido." },
            { page = "polls", title = "Encuestas", text = "Abre una encuesta activa y vota; cada jugador cuenta una vez. Quien tenga permiso crea preguntas de hasta seis opciones, con voto secreto si quiere. El voto mide interés; la inscripción a raids va en Eventos." },
            { page = "bank", title = "Banco de hermandad", text = "Pestañas, búsqueda, existencias y movimientos registrados. Es una consulta: para sacar o meter usa el banco del juego." },
            { page = "admin", title = "Gestión", text = "Solo oficiales: herramientas de administración de la hermandad y del addon." },
        },
    },
    {
        title = "Profesiones",
        items = {
            { page = "crafting", title = "VPS Crafting", text = "Busca una receta u objeto y mira quién la conoce, si está conectado y qué materiales hacen falta. Haz el pedido desde la receta; el intercambio se acuerda en el juego. Si eres artesano, abre cada profesión una vez para que se lea tu catálogo." },
        },
    },
    {
        title = "Ayuda y ajustes",
        items = {
            { page = "gamehelp", title = "Ayudas de juego", text = "Opciones de Misiones, Comodidad (vendedor, reparación…), Chat del juego, Consola (ajustes del cliente con valor sugerido), Macros y Talentos por especialización." },
            { page = "notices", title = "Notificaciones", text = "Activa solo los avisos que quieras: conexiones, grupos y raids, botín, comercio, encuestas y objetivos. Para ir tranquilo, deja los recordatorios de raid y los pedidos." },
            { page = "modules", title = "Módulos", text = "Muestra u oculta cada página del hub. Lo que ocultas desaparece del lateral y de las pestañas; puedes volver a activarlo cuando quieras." },
            { page = "uiscale", title = "Interfaz", text = "Escala de toda la interfaz por debajo del mínimo de WoW (hasta 40%), tamaño de cada barra o ventana, presets VPS en un clic y un texto para compartir tu configuración." },
            { title = "Ajustes", text = "El engranaje abre los ajustes: aspecto, ventana, minimapa, sonidos, privacidad y rendimiento. Un ajuste personal no cambia el de toda la hermandad. Usa /reload si la interfaz lo pide." },
            { title = "Si algo va lento", text = "Escribe /vps perf 60 y sigue jugando un minuto: el addon mide qué parte tarda más y lo guarda para poder revisarlo." },
        },
    },
}

local function canOpen(key)
    return key and ns.PageVisible and ns.PageVisible(key)
end

local PAD = 12
local function layout(p, width)
    if not p.rows or width <= 0 then return end
    local y = 0
    for _, e in ipairs(p.entries) do
        if e.head then
            e.head:ClearAllPoints()
            e.head:SetPoint("TOPLEFT", p.content, "TOPLEFT", 4, -y)
            y = y + 24
        else
            local row = e.row
            local hasBtn = row.open and row.open:IsShown()
            local tw = width - PAD * 2 - (hasBtn and 90 or 0)
            row.title:SetWidth(tw)
            row.text:SetWidth(tw)
            local h = 8 + row.title:GetStringHeight() + 4 + row.text:GetStringHeight() + 10
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", p.content, "TOPLEFT", 0, -y)
            row:SetSize(width, math.max(40, h))
            y = y + row:GetHeight() + 6
        end
    end
    p.content:SetHeight(y + 10)
end

ns.RegisterPage({
    ["key"] = "guide", title = "Guía", order = 4.99,
    ["sub"] = "Cómo usar VPS Hub",
    build = function(p)
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(550, 1)
        scroll:SetScrollChild(content)
        p.content = content
        p.rows, p.entries = {}, {}
        for _, section in ipairs(GUIDES) do
            local head = K.Title(content, 14, C.text)
            head:SetText(L[section.title])
            p.entries[#p.entries + 1] = { head = head }
            for _, item in ipairs(section.items) do
                local row = CreateFrame("Frame", nil, content)
                K.Fill(row, C.panel)
                K.Border(row, C.line)
                row.title = K.Title(row, 13, C.text)
                row.title:SetPoint("TOPLEFT", PAD, -8)
                row.title:SetJustifyH("LEFT")
                row.title:SetText(L[item.title])
                row.text = K.Text(row, 11, C.muted)
                row.text:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
                row.text:SetJustifyH("LEFT")
                row.text:SetWordWrap(true)
                row.text:SetText(L[item.text])
                if item.page then
                    row.open = K.Button(row, L["Abrir"], 76, 24, "ghost", function() ns.ShowPage(item.page) end)
                    row.open:SetPoint("TOPRIGHT", -PAD, -10)
                    row.page = item.page
                end
                p.rows[#p.rows + 1] = row
                p.entries[#p.entries + 1] = { row = row }
            end
        end
        scroll:SetScript("OnSizeChanged", function(_, width)
            if width and width > 0 then content:SetWidth(width) layout(p, width) end
        end)
        p.scroll = scroll
    end,
    refresh = function(p)
        for _, row in ipairs(p.rows or {}) do
            if row.open then row.open:SetShown(canOpen(row.page) and true or false) end
        end
        local w = p.scroll and p.scroll:GetWidth() or 0
        if w > 0 then layout(p, w) end
    end,
})
