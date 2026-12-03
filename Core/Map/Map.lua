-- Modified by Messihas and Momon for VPS Hub on 2026-11-30; see CHANGES.md. Upstream: OASIS 0.6.715.
-- Modified for VPS Hub, an independent fork of OASIS 0.6.715 (2026-11-30).
local _, ns = ...
local L, K = ns.L, ns.K
local C = K.C
local Map = {}
ns.Map = Map
local fires = {}

local cache = {}
-- Fallback via map rectangles (works in Classic even where world coordinates are missing):
-- convert the position to the shared continent first, then to the target map
local function rectOn(child, parent)
    if not (C_Map and C_Map.GetMapRectOnMap) then return nil end
    local ok, a, b, c, d = pcall(C_Map.GetMapRectOnMap, child, parent)
    if not ok or not a or not b or b == a or not c or not d or d == c then return nil end
    return a, b, c, d
end
local function continentOf(id)
    for _ = 1, 8 do
        local info = id and C_Map.GetMapInfo(id)
        if not info then return nil end
        if info.mapType == 2 then return id end   -- Enum.UIMapType.Continent
        id = info.parentMapID
    end
end
local function translateRect(src, x, y, dst)
    local cont = continentOf(src)
    if not cont then return nil end
    local cx, cy = x, y
    if src ~= cont then
        local a, b, c, d = rectOn(src, cont)
        if not a then return nil end
        cx, cy = a + x * (b - a), c + y * (d - c)
    end
    if dst == cont then return cx, cy end
    local a, b, c, d = rectOn(dst, cont)
    if not a then return nil end
    return (cx - a) / (b - a), (cy - c) / (d - c)
end
local function translate(src, x, y, dst)
    if src == dst then return x, y end
    local px, py
    local ok, cont, world = pcall(C_Map.GetWorldPosFromMapPos, src, CreateVector2D(x, y))
    if ok and cont and world then
        local ok2, _, pos = pcall(C_Map.GetMapPosFromWorldPos, cont, world, dst)
        if ok2 and pos then px, py = pos:GetXY() end
    end
    if not px then px, py = translateRect(src, x, y, dst) end
    if not px or px < 0 or px > 1 or py < 0 or py > 1 then return nil end
    return px, py
end
Map.translate = translate

function Map.MapName(mapID)
    if cache[mapID] == nil then
        local info = C_Map.GetMapInfo(mapID)
        cache[mapID] = info and info.name or (L["Map "] .. mapID)
    end
    return cache[mapID]
end

function Map.ShowOnWorldMap(mapID)
    if not mapID then return end
    -- 0.5.941: don't open/switch in combat - opened from addon code, Blizzard's map must not set up its pins
    -- (blocked message "Button:SetPassThroughButtons()"). Target and minimap arrow stay set.
    if ns.inCombat and ns.inCombat() then
        if not Map.combatHintAt or GetTime() - Map.combatHintAt > 15 then
            Map.combatHintAt = GetTime()
            ns.print(L["VPS Hub does not open the map in combat - the waypoint is set, open the map after the fight."])
        end
        return
    end
    if not WorldMapFrame or not WorldMapFrame:IsShown() then
        if C_Map and C_Map.OpenWorldMap then pcall(C_Map.OpenWorldMap, mapID) end
        if (not WorldMapFrame or not WorldMapFrame:IsShown()) and ToggleWorldMap then ToggleWorldMap() end
    end
    if WorldMapFrame and WorldMapFrame.SetMapID then
        pcall(WorldMapFrame.SetMapID, WorldMapFrame, mapID)
        if WorldMapFrame.Raise then WorldMapFrame:Raise() end
    end
end

local pins, pinPool = {}, {}
local provider

local function newPin(canvas)
    local p = CreateFrame("Frame", nil, canvas)
    p:SetSize(26, 26)
    p.glow = p:CreateTexture(nil, "BACKGROUND")
    p.glow:SetTexture(ns.MEDIA .. "dot")
    p.glow:SetSize(26, 26)
    p.glow:SetPoint("CENTER")
    p.glow:SetVertexColor(0, 0, 0)
    p.glow:SetAlpha(0.7)
    p.ring = p:CreateTexture(nil, "ARTWORK")
    p.ring:SetTexture(ns.MEDIA .. "ring")
    p.ring:SetAllPoints()
    p.dot = p:CreateTexture(nil, "OVERLAY")
    p.dot:SetTexture(ns.MEDIA .. "dot")
    p.dot:SetSize(20, 20)
    p.dot:SetPoint("CENTER")
    p.label = K.Text(p, 11, C.text, "CENTER")
    p.label:SetPoint("TOP", p, "BOTTOM", 0, 2)
    p:EnableMouse(true)
    p:SetScript("OnEnter", function(self)
        if self.tip then K.ShowTip(self, self.tip, "ANCHOR_RIGHT") end
    end)
    p:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
    end)
    return p
end

local function acquire(canvas)
    local p = table.remove(pinPool) or newPin(canvas)
    p:SetParent(canvas)
    p.label:SetAlpha(1)
    p.glow:SetVertexColor(0, 0, 0)
    p.glow:SetAlpha(0.7)
    p.ring:Show() p.glow:Show() p.dot:Show()
    -- Turn off the target pulse of an earlier use
    p:SetScript("OnUpdate", nil)
    if p.pulse then p.pulse:Hide() end
    pins[#pins + 1] = p
    return p
end
local function releaseAll()
    for _, p in ipairs(pins) do
        p:SetScript("OnUpdate", nil)
        p:Hide()
        pinPool[#pinPool + 1] = p
    end
    wipe(pins)
end

function Map.UpdateWorldPins()
    releaseAll()
    if not WorldMapFrame or not WorldMapFrame:IsShown() then return end
    local mapID = WorldMapFrame:GetMapID()
    if not mapID then return end
    local canvas = WorldMapFrame:GetCanvas()
    local cw, ch = canvas:GetWidth(), canvas:GetHeight()
    local cscale = WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale() or 1
    local s = 1 / math.max(cscale, 0.01)
    s = s * (ns.db.settings.mapPinScale or 1)   -- 0.5.933: size configurable
    local function place(pin, x, y)
        pin:SetScale(s)
        pin:ClearAllPoints()
        pin:SetPoint("CENTER", canvas, "TOPLEFT", (x * cw) / s, (-y * ch) / s)
        -- Layer of the map itself: pins lie on the map but never above other windows
        pin:SetFrameStrata(canvas:GetFrameStrata())
        pin:SetFrameLevel(ns.MapPinLevel(canvas, 2500, 9000))   -- above Blizzard's map icons
        pin:Show()
    end
    -- Group positions belong to Blizzard, regardless of the map type.
    -- Also compare GUID: Forever returns different name forms.
    if ns.Camp and ns.db.settings.mapCamp == true then
        for _, f in ipairs(fires) do
            local x, y = translate(f.mapID, (f.x or 0) / 10000, (f.y or 0) / 10000, mapID)
            if x then
                local pin = acquire(canvas)
                pin.dot:SetTexture(ns.MEDIA .. "diamond")
                pin.dot:SetVertexColor(C.pink[1], C.pink[2], C.pink[3])
                pin.ring:SetVertexColor(C.amber[1], C.amber[2], C.amber[3])
                pin.label:SetText(L["Campfire"] .. "  " .. math.max(0, math.ceil(((f.exp or 0) - ns.now()) / 60)) .. L[" min"])   -- 0.5.936: remaining time
                pin.tip = { L["|cffff3fbfCampfire|r by "] .. ns.Radar.Colored(f.by) }
                if (f.note or "") ~= "" then pin.tip[#pin.tip + 1] = ns.CampNote and ns.CampNote(f.note) or f.note end
                pin.tip[#pin.tip + 1] = L[""] .. math.max(0, math.ceil(((f.exp or 0) - ns.now()) / 60)) .. L[" min"]
                place(pin, x, y)
            end
        end
    end
    local tg = Map.target
    if tg then
        local x, y = translate(tg.mapID, tg.x, tg.y, mapID)
        if x then
            local pin = acquire(canvas)
            pin.dot:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
            pin.dot:SetVertexColor(1, 1, 1)
            pin.ring:SetVertexColor(C.amber[1], C.amber[2], C.amber[3])
            -- Target is a member: their dot already shows the name -> no second label
            pin.label:SetText((tg.label or ""))
            pin.tip = { "|cffffd24a" .. (tg.label or "") .. "|r", tg.sub or "", L["|cff777777Disappears once you get there|r"] }
            place(pin, x, y)
            pin:SetAlpha(1)
            -- above everything (including Blizzard's quest icons) and pulse red for the first seconds
            pin:SetFrameStrata("FULLSCREEN_DIALOG")
            pin:SetFrameLevel(ns.MapPinLevel(canvas, 2700, 9200))
            if not pin.pulse then
                pin.pulse = pin:CreateTexture(nil, "BACKGROUND", nil, -2)
                pin.pulse:SetTexture(ns.MEDIA .. "dot")
                pin.pulse:SetPoint("CENTER")
                pin.pulse:SetBlendMode("ADD")
            end
            pin.pulse:Show()
            pin:SetScript("OnUpdate", function(self)
                local t = GetTime() - (Map.targetAt or 0)
                if t > 8 then
                    self.pulse:SetSize(26, 26)
                    self.pulse:SetVertexColor(1, 0.2, 0.15, 0.35)
                    self:SetScript("OnUpdate", nil)
                    return
                end
                local ph = (t * 1.6) % 1                  -- Wave from the inside out
                local sz = 20 + 70 * ph
                self.pulse:SetSize(sz, sz)
                self.pulse:SetVertexColor(1, 0.15, 0.1, 0.9 * (1 - ph))
            end)
        end
    end
end

------------------------------------------------------------------------
-- Set / remove quest target (world map and minimap)
------------------------------------------------------------------------
-- Let a member's dot blink briefly (moves along because it is their own dot)
function Map.SetTarget(t)
    if not t or not t.mapID or not t.x then return end
    Map.target = t
    Map.targetAt = GetTime()
    Map.ShowOnWorldMap(t.mapID)
    Map.UpdateWorldPins()
    if Map.UpdateMinimap then Map.UpdateMinimap() end
    K.Toast(L["Target set"], (t.label or "") .. ((t.sub or "") ~= "" and ("  ·  " .. t.sub) or ""), C.amber, function() Map.ClearTarget() end)
    if ns.Compat and ns.Compat.TomTomTarget then pcall(ns.Compat.TomTomTarget, t) end   -- 0.6.525: also as TomTom waypoint
end
function Map.ClearTarget()
    Map.target = nil
    if ns.Compat and ns.Compat.TomTomClear then pcall(ns.Compat.TomTomClear) end
    if Map.UpdateMinimap then Map.UpdateMinimap() end
    if WorldMapFrame and WorldMapFrame:IsShown() then Map.UpdateWorldPins() end
end

local function setupWorldMap()
    if provider or not WorldMapFrame or not MapCanvasDataProviderMixin then return end
    -- 0.6.520: NO own DataProvider anymore - Blizzard calls the providers in a loop; after our
    -- (insecure) provider Blizzard's pins ran tainted -> in combat "Blocked: Button:SetPassThroughButtons()".
    -- Post hooks run separately and don't taint Blizzard's flow.
    provider = true
    local function upd() local ok, e = pcall(Map.UpdateWorldPins) if not ok then ns.err("World map", e) end end
    if WorldMapFrame.OnMapChanged then hooksecurefunc(WorldMapFrame, "OnMapChanged", upd) end
    if WorldMapFrame.OnCanvasScaleChanged then hooksecurefunc(WorldMapFrame, "OnCanvasScaleChanged", upd) end
    if WorldMapFrame.RefreshAllDataProviders then hooksecurefunc(WorldMapFrame, "RefreshAllDataProviders", upd) end
    WorldMapFrame:HookScript("OnShow", function() Map.Refresh() end)
    WorldMapFrame:HookScript("OnHide", releaseAll)
end

-- Frame level for Oasis pins on the world map canvas. OpenMap draws its stitched map art above the
-- canvas' normal pin levels, which hid every Oasis pin; then the pin goes just above OpenMap's art top.
function ns.MapPinLevel(canvas, add, cap)
    local lvl = math.min(cap, canvas:GetFrameLevel() + add)
    local api = rawget(_G, "OpenMapAPI")
    local ok, top = false, nil
    if api and api.ArtTopLevel then ok, top = pcall(api.ArtTopLevel) end
    if ok and type(top) == "number" and lvl <= top then
        lvl = math.min(9800, top + 1 + math.max(0, math.floor((add - 2400) / 10)))
    end
    return lvl
end

local MINIMAP_SIZE = {
    indoor = { [0] = 300, 240, 180, 120, 80, 50 },
    outdoor = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 6, 200, 133 + 1 / 3 },
}
local mmPins, mmUsed = {}, 0

local function getCVar(name)
    if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
    return GetCVar and GetCVar(name)
end

-- Cache the conversion per dot (performance 0.5.482): positions only change when a new report arrives -
-- previously each tick (0.15 s) and member ran two C_Map queries, vector objects and pcalls.
local tcache = setmetatable({}, { __mode = "k" })
local function cachedTranslate(rec, src, x, y, dst)
    local c = tcache[rec]
    if c and c[1] == src and c[2] == x and c[3] == y and c[4] == dst then return c[5], c[6] end
    local tx, ty = translate(src, x, y, dst)
    if not c then c = {} tcache[rec] = c end
    c[1], c[2], c[3], c[4], c[5], c[6] = src, x, y, dst, tx, ty
    return tx, ty
end
-- who is in my group (Blizzard shows them itself) - recomputed only on group change
local inGroup, groupDirty = {}, true
local function pinTip(p)
    if p.kind == "f" then
        return { L["|cffff3fbfCampfire|r by "] .. ns.Radar.Colored(p.who), p.dist .. L[" yd away"] }
    elseif p.kind == "t" then
        return { "|cffffd24a" .. (p.label or "") .. "|r", p.dist .. L[" yd away"] }
    end
end
local function setDot(p, tex, r, g, b)
    if p.tex ~= tex then p.dot:SetTexture(tex) p.tex = tex end
    p.dot:SetVertexColor(r, g, b)
end

local function mmPin(i)
    local p = mmPins[i]
    if not p then
        p = CreateFrame("Frame", nil, Minimap)
        p:SetSize(14, 14)
        if ns.MiniPinLayer then ns.MiniPinLayer(p, 4) end
        p.glow = p:CreateTexture(nil, "BACKGROUND")
        p.glow:SetTexture(ns.MEDIA .. "dot")
        p.glow:SetSize(18, 18)
        p.glow:SetPoint("CENTER")
        p.glow:SetVertexColor(0, 0, 0)
        p.glow:SetAlpha(0.7)
        p.ring = p:CreateTexture(nil, "ARTWORK")
        p.ring:SetTexture(ns.MEDIA .. "ring")
        p.ring:SetAllPoints()
        p.dot = p:CreateTexture(nil, "OVERLAY")
        p.dot:SetTexture(ns.MEDIA .. "dot")
        p.dot:SetSize(12, 12)
        p.dot:SetPoint("CENTER")
        p:EnableMouse(true)
        p:SetScript("OnEnter", function(self) local t = pinTip(self) if t then K.ShowTip(self, t, "ANCHOR_LEFT") end end)
        p:SetScript("OnLeave", function() GameTooltip:Hide() end)
        mmPins[i] = p
    end
    return p
end

local function drawMinimap()
    mmUsed = 0
    if Minimap and (Map.target or #fires > 0) and Minimap:IsShown() and not ns.inInstance() then
        local myMap, mx, my = ns.MyMapPosition()
        local w, h
        if myMap then w, h = C_Map.GetMapWorldSize(myMap) end
        if myMap and w and w > 0 then
            local zoom = Minimap:GetZoom() or 0
            local indoors = (tonumber(getCVar("minimapZoom")) == zoom) and "outdoor" or "indoor"
            local radius = (MINIMAP_SIZE[indoors][zoom] or 300) / 2
            local half = Minimap:GetWidth() / 2
            local rotate = getCVar("rotateMinimap") == "1"
            local facing = rotate and ns.safe(GetPlayerFacing and GetPlayerFacing()) or nil
            local sinF, cosF = 0, 1
            if facing then sinF, cosF = math.sin(facing), math.cos(facing) end
            local sc, userAlpha = ns.db.settings.mmDotScale or 1, ns.db.settings.mmDotAlpha or 1   -- 0.5.933: configurable

            -- Set a dot; returns pin and distance (meters)
            local function place(x, y)
                local dx, dy = (x - mx) * w, (y - my) * h
                local dist = math.floor(math.sqrt(dx * dx + dy * dy))
                if facing then dx, dy = dx * cosF - dy * sinF, dx * sinF + dy * cosF end
                local nx, ny = dx / radius, dy / radius
                local d = math.sqrt(nx * nx + ny * ny)
                local edge = d > 0.9
                if edge then nx, ny = nx / d * 0.9, ny / d * 0.9 end
                mmUsed = mmUsed + 1
                local p = mmPin(mmUsed)
                p:SetScale(sc)   -- Distances count in the dot's scale -> divide by sc
                p:ClearAllPoints()
                p:SetPoint("CENTER", Minimap, "CENTER", nx * half / sc, -ny * half / sc)
                -- directly above my own arrow: invisible (whoever stands next to me would otherwise cover me)
                p:SetAlpha((not ns.MiniPinVisible or ns.MiniPinVisible(nx * half, ny * half)) and (edge and 0.55 or 1) * userAlpha or 0)
                p:Show()
                p.dist = dist
                return p, dist
            end

            if ns.Camp then
                for _, f in ipairs(fires) do
                    local x, y = cachedTranslate(f, f.mapID, (f.x or 0) / 10000, (f.y or 0) / 10000, myMap)
                    if x then
                        local p = place(x, y)
                        p.kind, p.who = "f", f.by
                        setDot(p, ns.MEDIA .. "diamond", C.pink[1], C.pink[2], C.pink[3])
                        p.ring:SetVertexColor(C.amber[1], C.amber[2], C.amber[3])
                    end
                end
            end
            -- Quest target: always show, at the edge when far away; remove on arrival
            local tg = Map.target
            if tg then
                local x, y = translate(tg.mapID, tg.x, tg.y, myMap)
                if x then
                    local p, dist = place(x, y)
                    p.kind, p.label = "t", tg.label
                    setDot(p, "Interface\\GossipFrame\\AvailableQuestIcon", 1, 1, 1)
                    p.ring:SetVertexColor(C.amber[1], C.amber[2], C.amber[3])
                    if dist < 12 then
                        K.Toast(L["Target reached"], tg.label or "", C.mint)
                        ns.After(0, function() if Map.target == tg then Map.ClearTarget() end end)
                    end
                end
            end
        end
    end
    for i = mmUsed + 1, #mmPins do mmPins[i]:Hide() end
end


-- Only poll position while there is something to place on the minimap.
local ticker, refreshPending, expiry = nil, false, nil
local function refresh()
    refreshPending = false
    if expiry then expiry:Cancel() expiry = nil end
    fires = ns.Camp and ns.db.settings.mapCamp == true and ns.Camp.ActiveFires() or {}
    local nextExpiry
    for _, fire in ipairs(fires) do
        if fire.exp and (not nextExpiry or fire.exp < nextExpiry) then nextExpiry = fire.exp end
    end
    if nextExpiry then
        local delay = math.max(1, nextExpiry - ns.now())
        if WorldMapFrame and WorldMapFrame:IsShown() then delay = math.min(delay, 60) end
        expiry = C_Timer.NewTimer(delay, refresh)
    end
    Map.UpdateWorldPins()
    Map.UpdateMinimap()
end
function Map.Refresh()
    if refreshPending then return end
    refreshPending = true
    ns.After(0, refresh)
end
function Map.UpdateMinimap()
    drawMinimap()
    local active = Minimap and Minimap:IsShown() and not ns.inInstance() and (Map.target or #fires > 0)
    if active and not ticker then
        ticker = C_Timer.NewTicker(0.25, Map.UpdateMinimap)
    elseif not active and ticker then
        ticker:Cancel()
        ticker = nil
    end
end
ns.Listen("LOGIN", function()
    setupWorldMap()
    if Minimap then
        Minimap:HookScript("OnShow", Map.Refresh)
        Minimap:HookScript("OnHide", Map.UpdateMinimap)
    end
    Map.Refresh()
end)
ns.On("PLAYER_ENTERING_WORLD", Map.Refresh)
ns.On("ZONE_CHANGED_NEW_AREA", Map.Refresh)
ns.On("ADDON_LOADED", function(name)
    if name == "Blizzard_WorldMap" then setupWorldMap() end
end)
ns.Listen("STORE", function(collection)
    if collection == "campfires" then Map.Refresh() end
end)
