-- VPS Hub: página "Interfaz" - escala global por debajo del mínimo de WoW, escala por elemento,
-- presets de la hermandad y exportar/importar. Fuera de combate se aplica al momento; en combate, al salir.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local UI = {}
ns.VPSInterface = UI

local GMIN, GMAX = 0.40, 1.15
local EMIN, EMAX = 0.30, 1.50
-- elementos de Blizzard que se pueden escalar (solo los que existan en este cliente)
local ELEMENTS = {
    { key = "MainMenuBar", label = "Barra de acción principal", frames = { "MainMenuBar", "MainActionBar" } },
    { key = "MultiBarBottomLeft", label = "Barra inferior izquierda", frames = { "MultiBarBottomLeft" } },
    { key = "MultiBarBottomRight", label = "Barra inferior derecha", frames = { "MultiBarBottomRight" } },
    { key = "MultiBarRight", label = "Barras laterales", frames = { "MultiBarRight", "MultiBarLeft" } },
    { key = "PlayerFrame", label = "Marco del jugador", frames = { "PlayerFrame" } },
    { key = "TargetFrame", label = "Marco del objetivo", frames = { "TargetFrame", "FocusFrame" } },
    { key = "PartyFrame", label = "Marcos de grupo", frames = { "PartyFrame", "CompactPartyFrame" } },
    { key = "Minimap", label = "Minimapa", frames = { "MinimapCluster" } },
    { key = "Buffs", label = "Beneficios", frames = { "BuffFrame", "DebuffFrame" } },
    { key = "Tracker", label = "Seguimiento de misiones", frames = { "ObjectiveTrackerFrame", "QuestWatchFrame" } },
    { key = "Chat", label = "Ventana de chat", frames = { "ChatFrame1", "GeneralDockManager" } },
    { key = "Bags", label = "Bolsas", frames = { "ContainerFrameCombinedBags", "ContainerFrame1" } },
}

-- presets de la hermandad. editMode = cadena de Modo Edición de Blizzard (opcional, se copia e importa a mano)
local PRESETS = {
    { name = "Blizzard por defecto", desc = "Quita todos los cambios de escala de VPS Hub.", reset = true },
    { name = "VPS Compacto (1080p)", desc = "Interfaz más pequeña para ver más mundo en 1920×1080.",
      global = 0.60, el = { Chat = 0.90, Minimap = 0.90, Tracker = 0.90, Buffs = 0.90 } },
    { name = "VPS 1440p", desc = "Escala pensada para monitores 2K (2560×1440), como el preset Blizz-Inspired.",
      global = 0.53, el = { MainMenuBar = 1.10, MultiBarBottomLeft = 1.10, MultiBarBottomRight = 1.10, PlayerFrame = 1.10, TargetFrame = 1.10 } },
    { name = "Lectura cómoda", desc = "Interfaz algo más grande para pantallas pequeñas o vista cansada.",
      global = 0.85, el = { Chat = 1.10, Tracker = 1.10 } },
}
UI.PRESETS, UI.ELEMENTS = PRESETS, ELEMENTS

local function S()
    local s = ns.db and ns.db.settings
    if not s then return nil end
    s.vpsUI = s.vpsUI or { el = {} }
    s.vpsUI.el = s.vpsUI.el or {}
    return s.vpsUI
end

local function blizzardScale()
    if GetCVarBool and GetCVarBool("useUiScale") then return tonumber(GetCVar("uiScale")) or 1 end
    local h = GetPhysicalScreenSize and select(2, GetPhysicalScreenSize()) or 768
    return math.min(1, 768 / math.max(1, h))
end

local pending, touched = false, {}
local function eachFrame(e, fn)
    for _, name in ipairs(e.frames) do
        local f = _G[name]
        if f and f.SetScale then fn(f, name) end
    end
end

function UI.Apply()
    local s = S()
    if not s then return end
    if InCombatLockdown() then pending = true return end
    pending = false
    if s.global then
        pcall(UIParent.SetScale, UIParent, s.global)
    elseif touched.UIParent then
        pcall(UIParent.SetScale, UIParent, blizzardScale())
        touched.UIParent = nil
    end
    if s.global then touched.UIParent = true end
    for _, e in ipairs(ELEMENTS) do
        local v = s.el[e.key]
        eachFrame(e, function(f, name)
            if v then
                pcall(f.SetScale, f, v)
                touched[name] = true
            elseif touched[name] then
                pcall(f.SetScale, f, 1)
                touched[name] = nil
            end
        end)
    end
end

local function applySoon() if ns.After then ns.After(0.5, UI.Apply) else UI.Apply() end end
ns.On("PLAYER_ENTERING_WORLD", function() if ns.After then ns.After(1.5, UI.Apply) end end)
ns.On("UI_SCALE_CHANGED", applySoon)
ns.On("DISPLAY_SIZE_CHANGED", applySoon)
ns.On("EDIT_MODE_LAYOUTS_UPDATED", applySoon)
ns.On("PLAYER_REGEN_ENABLED", function() if pending then UI.Apply() end end)

function UI.ApplyPreset(p)
    local s = S()
    if not s then return end
    s.global = p.global
    s.el = {}
    for k, v in pairs(p.el or {}) do s.el[k] = v end
    UI.Apply()
end

-- exportar/importar: "VPSUI1;g=0.53;Chat=0.9;..."
function UI.Export()
    local s = S()
    if not s then return "" end
    local parts = { "VPSUI1" }
    if s.global then parts[#parts + 1] = ("g=%.2f"):format(s.global) end
    for _, e in ipairs(ELEMENTS) do
        if s.el[e.key] then parts[#parts + 1] = ("%s=%.2f"):format(e.key, s.el[e.key]) end
    end
    return table.concat(parts, ";")
end
function UI.Import(str)
    str = (str or ""):gsub("%s", "")
    if not str:find("^VPSUI1") then return false end
    local valid = {}
    for _, e in ipairs(ELEMENTS) do valid[e.key] = true end
    local global, el = nil, {}
    for k, v in str:gmatch("([%w]+)=([%d%.]+)") do
        v = tonumber(v)
        if v then
            if k == "g" then global = math.max(GMIN, math.min(GMAX, v))
            elseif valid[k] then el[k] = math.max(EMIN, math.min(EMAX, v)) end
        end
    end
    UI.ApplyPreset({ global = global, el = el })
    return true
end

------------------------------------------------------------------------
-- página
------------------------------------------------------------------------
local function fmt(v) return ("%d%%"):format(math.floor(v * 100 + 0.5)) end

ns.RegisterPage({
    key = "uiscale", title = "Interfaz", order = 5.03,
    sub = "Escala de la interfaz y presets VPS",
    build = function(p)
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local c = CreateFrame("Frame", nil, scroll)
        c:SetSize(560, 1)
        scroll:SetScrollChild(c)
        scroll:SetScript("OnSizeChanged", function(_, w) if w and w > 0 then c:SetWidth(w) end end)
        p.sliders = {}
        local y = 0
        local function head(text, note)
            local h = K.Title(c, 14, C.text)
            h:SetPoint("TOPLEFT", 4, -y)
            h:SetText(text)
            y = y + 22
            if note then
                local n = K.Text(c, 11, C.muted)
                n:SetPoint("TOPLEFT", 4, -y)
                n:SetPoint("RIGHT", c, "RIGHT", -10, 0)
                n:SetJustifyH("LEFT")
                n:SetWordWrap(true)
                n:SetText(note)
                y = y + 34
            end
        end

        -- escala global
        head("Escala global", "WoW solo permite entre 64% y 115%. Aquí puedes bajar hasta 40% para ver más mundo. En combate el cambio se aplica al salir.")
        local t = K.Toggle(c, "Usar escala propia de VPS Hub", function() local s = S() return s and s.global ~= nil end,
            function(v)
                local s = S()
                s.global = v and (s.global or math.max(GMIN, math.min(GMAX, blizzardScale()))) or nil
                UI.Apply()
                if p.Refresh then p:Refresh() end
            end)
        t:SetPoint("TOPLEFT", 4, -y)
        y = y + 30
        -- la escala global cambia también esta ventana: mientras arrastras solo se muestra el valor,
        -- se aplica al soltar (o con la rueda / los botones - y +, de 1% en 1%)
        local preview
        local function setGlobal(v)
            preview = nil
            local s = S()
            s.global = math.max(GMIN, math.min(GMAX, math.floor(v * 100 + 0.5) / 100))
            UI.Apply()
        end
        local gs = K.Slider(c, 300, GMIN, GMAX, 0.01,
            function() local s = S() return preview or (s and s.global) or blizzardScale() end,
            function(v) preview = v end, fmt,
            function(v) setGlobal(v) if p.Refresh then p:Refresh() end end)
        gs:SetPoint("TOPLEFT", 8, -y)
        local minus = K.Button(c, "-", 26, 20, "ghost", function()
            local s = S() setGlobal(((s and s.global) or blizzardScale()) - 0.01) if p.Refresh then p:Refresh() end
        end)
        minus:SetPoint("LEFT", gs, "RIGHT", 8, 0)
        local plus = K.Button(c, "+", 26, 20, "ghost", function()
            local s = S() setGlobal(((s and s.global) or blizzardScale()) + 0.01) if p.Refresh then p:Refresh() end
        end)
        plus:SetPoint("LEFT", minus, "RIGHT", 4, 0)
        p.global = gs
        y = y + 26
        local gnote = K.Text(c, 10, C.dim)
        gnote:SetPoint("TOPLEFT", 8, -y)
        gnote:SetText("Se aplica al soltar. Para ajustar fino usa la rueda del ratón o los botones - y + (1% cada vez).")
        y = y + 22

        -- por elemento
        head("Tamaño por elemento", "Ajusta cada parte por separado, también por debajo de lo que deja el Modo Edición. 100% = tamaño normal.")
        for _, e in ipairs(ELEMENTS) do
            local exists = false
            eachFrame(e, function() exists = true end)
            if exists then
                local lab = K.Text(c, 12, C.text)
                lab:SetPoint("TOPLEFT", 8, -y - 3)
                lab:SetWidth(190)
                lab:SetJustifyH("LEFT")
                lab:SetText(e.label)
                local sl = K.Slider(c, 250, EMIN, EMAX, 0.05, function() local s = S() return (s and s.el[e.key]) or 1 end,
                    function(v) local s = S() s.el[e.key] = (math.abs(v - 1) < 0.001) and nil or v UI.Apply() end, fmt)
                sl:SetPoint("TOPLEFT", 205, -y)
                local rb = K.Button(c, "100%", 52, 20, "ghost", function()
                    local s = S() s.el[e.key] = nil UI.Apply() sl:Refresh()
                end)
                rb:SetPoint("TOPLEFT", 465, -y)
                p.sliders[#p.sliders + 1] = sl
                y = y + 28
            end
        end
        y = y + 10

        -- presets
        head("Presets VPS", "Un clic aplica la escala global y la de cada elemento. Puedes retocarlos después con los controles de arriba.")
        for _, pr in ipairs(PRESETS) do
            local b = K.Button(c, pr.name, 190, 24, "ghost", function()
                if pr.reset then local s = S() s.global = nil s.el = {} UI.Apply() else UI.ApplyPreset(pr) end
                if p.Refresh then p:Refresh() end
            end)
            b:SetPoint("TOPLEFT", 4, -y)
            local d = K.Text(c, 11, C.muted)
            d:SetPoint("LEFT", b, "RIGHT", 10, 0)
            d:SetPoint("RIGHT", c, "RIGHT", -10, 0)
            d:SetJustifyH("LEFT")
            d:SetText(pr.desc)
            y = y + 30
        end
        y = y + 10

        -- exportar / importar
        head("Compartir tu configuración", "Exportar crea un texto con tu escala; cópialo (Ctrl+C) y pásaselo a quien quieras. Para usar uno, pégalo (Ctrl+V) y pulsa Importar.")
        local box = K.Input(c, 360, "VPSUI1;...")
        box:SetPoint("TOPLEFT", 4, -y)
        local ex = K.Button(c, "Exportar", 90, 24, "ghost", function()
            box:SetText(UI.Export()) box:SetFocus() box:HighlightText()
        end)
        ex:SetPoint("LEFT", box, "RIGHT", 8, 0)
        local im = K.Button(c, "Importar", 90, 24, "primary", function()
            local ok = UI.Import(box:GetText())
            box:SetText(ok and "Importado" or "Texto no válido")
            box:ClearFocus()
            if p.Refresh then p:Refresh() end
        end)
        im:SetPoint("LEFT", ex, "RIGHT", 6, 0)
        y = y + 40
        local tip = K.Text(c, 11, C.dim)
        tip:SetPoint("TOPLEFT", 4, -y)
        tip:SetPoint("RIGHT", c, "RIGHT", -10, 0)
        tip:SetJustifyH("LEFT")
        tip:SetWordWrap(true)
        tip:SetText("Para mover barras y ventanas usa el Modo Edición de WoW (Esc → Modo Edición). Allí también puedes importar cadenas de diseño compartidas por otros jugadores.")
        y = y + 40
        c:SetHeight(y)

        function p:Refresh()
            gs:Refresh()
            for _, sl in ipairs(p.sliders) do sl:Refresh() end
            if t.Refresh then t:Refresh() end
        end
    end,
    refresh = function(p) if p.Refresh then p:Refresh() end end,
})
