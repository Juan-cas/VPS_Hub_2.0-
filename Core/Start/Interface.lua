-- VPS Hub: página "Interface" - escala global por debajo del mínimo de WoW, escala por elemento,
-- presets de la hermandad y exportar/importar. Fuera de combate se aplica al momento; en combate, al salir.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local UI = {}
ns.VPSInterface = UI

local GMIN, GMAX = 0.40, 1.15
local EMIN, EMAX = 0.30, 1.50
-- elementos de Blizzard que se pueden escalar (solo los que existan en este cliente)
local ELEMENTS = {
    { key = "MainMenuBar", label = "Main action bar", frames = { "MainMenuBar", "MainActionBar" } },
    { key = "MultiBarBottomLeft", label = "Bottom-left action bar", frames = { "MultiBarBottomLeft" } },
    { key = "MultiBarBottomRight", label = "Bottom-right action bar", frames = { "MultiBarBottomRight" } },
    { key = "MultiBarRight", label = "Side action bars", frames = { "MultiBarRight", "MultiBarLeft" } },
    { key = "PlayerFrame", label = "Player frame", frames = { "PlayerFrame" } },
    { key = "TargetFrame", label = "Target frame", frames = { "TargetFrame", "FocusFrame" } },
    { key = "PartyFrame", label = "Party frames", frames = { "PartyFrame", "CompactPartyFrame" } },
    { key = "Minimap", label = "Minimap", frames = { "MinimapCluster" } },
    { key = "Buffs", label = "Buffs", frames = { "BuffFrame", "DebuffFrame" } },
    { key = "Tracker", label = "Quest tracker", frames = { "ObjectiveTrackerFrame", "QuestWatchFrame" } },
    { key = "Chat", label = "Chat window", frames = { "ChatFrame1", "GeneralDockManager" } },
    { key = "Bags", label = "Bags", frames = { "ContainerFrameCombinedBags", "ContainerFrame1" } },
}

-- presets de la hermandad. editMode = cadena de Modo Edición de Blizzard (opcional, se copia e importa a mano)
local PRESETS = {
    { name = "Blizzard defaults", desc = "Restore scale settings changed by VPS Hub.", reset = true },
    { name = "VPS Compact (1080p)", desc = "Smaller UI for more room at 1920×1080.",
      global = 0.60, el = { Chat = 0.90, Minimap = 0.90, Tracker = 0.90, Buffs = 0.90 } },
    { name = "VPS 1440p", desc = "Scaling for 2560×1440 displays, inspired by the Blizz-Inspired preset.",
      global = 0.53, el = { MainMenuBar = 1.10, MultiBarBottomLeft = 1.10, MultiBarBottomRight = 1.10, PlayerFrame = 1.10, TargetFrame = 1.10 } },
    { name = "Comfortable reading", desc = "Larger UI for small screens and easier reading.",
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
    if InCombatLockdown() then
        if not pending and ns.print then ns.print(ns.lang == "es" and "La escala se aplicará al salir de combate." or "Scale changes will apply after combat.") end
        pending = true
        return
    end
    pending = false
    local function apply(frame, name, value, fallback)
        if not (frame and frame.GetScale and frame.SetScale) then return end
        local current = frame:GetScale()
        local old = touched[name]
        if old and old.frame ~= frame then old = nil; touched[name] = nil end
        if value then
            if math.abs(current - value) < 0.0001 then return end
            if pcall(frame.SetScale, frame, value) then
                local restore = old and math.abs(current - old.last) < 0.0001 and old.restore or current
                touched[name] = { frame = frame, restore = restore, last = frame:GetScale() }
            end
        elseif old then
            if math.abs(current - old.last) >= 0.0001 or pcall(frame.SetScale, frame, fallback or old.restore) then
                touched[name] = nil
            end
        end
    end
    apply(UIParent, "UIParent", s.global, not s.global and blizzardScale())
    for _, e in ipairs(ELEMENTS) do
        eachFrame(e, function(frame, name) apply(frame, name, s.el[e.key]) end)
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
    if type(str) ~= "string" or not S() then return false end
    str = str:match("^%s*(.-)%s*$")
    if str ~= "VPSUI1" and str:sub(1, 7) ~= "VPSUI1;" then return false end
    local valid, seen = {}, {}
    for _, e in ipairs(ELEMENTS) do valid[e.key] = true end
    local global, el = nil, {}
    local rest = str:sub(7)
    while rest ~= "" do
        local key, raw, tail = rest:match("^;(%w+)=(%d+%.?%d*)(.*)$")
        local value = tonumber(raw)
        if not value or seen[key] or (key ~= "g" and not valid[key]) then return false end
        local min = key == "g" and GMIN or EMIN
        local max = key == "g" and GMAX or EMAX
        if value < min or value > max then return false end
        seen[key] = true
        if key == "g" then global = value else el[key] = value end
        rest = tail
    end
    UI.ApplyPreset({ global = global, el = el })
    return true
end

------------------------------------------------------------------------
-- página
------------------------------------------------------------------------
local function fmt(v) return ("%d%%"):format(math.floor(v * 100 + 0.5)) end

ns.RegisterPage({
    key = "uiscale", title = "Interface", order = 5.03,
    sub = "Interface scale and VPS presets",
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
        head(L["Global scale"], L["Scale from 40% to 115%. Changes made in combat apply when combat ends."])
        local t = K.Toggle(c, L["Use custom VPS Hub scale"], function() local s = S() return s and s.global ~= nil end,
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
        gnote:SetText(L["Applies on release. Use the mouse wheel or minus and plus buttons to adjust by 1%."])
        y = y + 22

        -- por elemento
        head(L["Size by element"], L["Adjust each element separately. 100% is the default scale."])
        for _, e in ipairs(ELEMENTS) do
            local exists = false
            eachFrame(e, function() exists = true end)
            if exists then
                local lab = K.Text(c, 12, C.text)
                lab:SetPoint("TOPLEFT", 8, -y - 3)
                lab:SetWidth(190)
                lab:SetJustifyH("LEFT")
                lab:SetText(L[e.label])
                local elementPreview
                local sl = K.Slider(c, 250, EMIN, EMAX, 0.01,
                    function() local s = S() return elementPreview or (s and s.el[e.key]) or 1 end,
                    function(v) elementPreview = v end, fmt,
                    function(v)
                        elementPreview = nil
                        local s = S()
                        s.el[e.key] = math.abs(v - 1) >= 0.001 and v or nil
                        UI.Apply()
                    end)
                sl:SetPoint("TOPLEFT", 205, -y)
                local rb = K.Button(c, L["Restore"], 75, 20, "ghost", function()
                    elementPreview = nil
                    local s = S() s.el[e.key] = nil UI.Apply() sl:Refresh()
                end)
                rb:SetPoint("TOPLEFT", 465, -y)
                p.sliders[#p.sliders + 1] = sl
                y = y + 28
            end
        end
        y = y + 10

        -- presets
        head(L["VPS presets"], L["Apply global and individual scales in one click. Fine-tune them with the controls above."])
        for _, pr in ipairs(PRESETS) do
            local b = K.Button(c, L[pr.name], 190, 24, "ghost", function()
                if pr.reset then local s = S() s.global = nil s.el = {} UI.Apply() else UI.ApplyPreset(pr) end
                if p.Refresh then p:Refresh() end
            end)
            b:SetPoint("TOPLEFT", 4, -y)
            local d = K.Text(c, 11, C.muted)
            d:SetPoint("LEFT", b, "RIGHT", 10, 0)
            d:SetPoint("RIGHT", c, "RIGHT", -10, 0)
            d:SetJustifyH("LEFT")
            d:SetText(L[pr.desc])
            y = y + 30
        end
        y = y + 10

        -- exportar / importar
        head(L["Share your settings"], L["Export and copy your settings (Ctrl+C) to share them. Paste settings (Ctrl+V) and select Import to use them."])
        local box = K.Input(c, 360, "VPSUI1;...")
        box:SetPoint("TOPLEFT", 4, -y)
        local ex = K.Button(c, L["Export"], 90, 24, "ghost", function()
            box:SetText(UI.Export()) box:SetFocus() box:HighlightText()
        end)
        ex:SetPoint("LEFT", box, "RIGHT", 8, 0)
        local im = K.Button(c, L["Import"], 90, 24, "primary", function()
            local ok = UI.Import(box:GetText())
            box:SetText(ok and L["Imported"] or L["Invalid settings"])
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
        tip:SetText(L["Use WoW Edit Mode to move bars and windows or import shared Blizzard layouts."])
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
