-- Modified by Messihas and Momon for VPS Hub on 2026-11-30; see CHANGES.md. Upstream: OASIS 0.6.715.
local _, hub = ...
hub.ModuleLoader.RegisterBundledFile("VPSHub_Convenience", function(...)
-- Modified for VPS Hub, an independent fork of OASIS 0.6.715 (2026-11-30).
-- Oasis: zone tooltip on the continent map - level range (coloured for your level) and the zone's dungeons.
-- Uses Oasis' own data only: Map.ZoneLevelRange (Core\Map\Map.lua) and ns.DungeonData (Oasis_GroupsRaids).
local ADDON, ns = ...
ns.ModuleFile("VPSHub_MapExtras", function()   -- module map extras (can be disabled, see ModuleLoader.lua)
if ns.Map and ns.Map.campfiresOnly then return end
local L = ns.L

-- DungeonData names zones in English; map numbers make this work in every client language
local ZONE_MAPS = {
    ["Orgrimmar"] = { 1454 }, ["Dun Morogh"] = { 1426 }, ["The Barrens"] = { 1413 }, ["Westfall"] = { 1436 },
    ["Silverpine Forest"] = { 1421 }, ["Ashenvale"] = { 1440 }, ["Stormwind City"] = { 1453 }, ["Wetlands"] = { 1437 },
    ["Alterac Mountains"] = { 1416 }, ["Tirisfal Glades"] = { 1420 }, ["Stranglethorn Vale"] = { 1434 },
    ["Badlands"] = { 1418 }, ["Tanaris"] = { 1446 }, ["Desolace"] = { 1443 }, ["Dustwallow Marsh"] = { 1445 },
    ["Swamp of Sorrows"] = { 1435 }, ["Blackrock Mountain"] = { 1427, 1428 }, ["Feralas"] = { 1444 },
    ["Azshara"] = { 1447 }, ["Western Plaguelands"] = { 1422 }, ["Eastern Plaguelands"] = { 1423 },
    ["Un'Goro Crater"] = { 1449 },
}
-- new Forever zone without a fixed map number here: matched by its name
local NAMED = { flusslande = "Riverglades", dieflusslande = "Riverglades", riverglades = "Riverglades" }

local byMap, byName
local function buildIndex()
    if byMap or not ns.DungeonData then return end
    byMap, byName = {}, {}
    for _, d in ipairs(ns.DungeonData) do
        if d.lo and d.status ~= "client" and d.status ~= "closed" then
            for _, id in ipairs(ZONE_MAPS[d.zone] or {}) do
                byMap[id] = byMap[id] or {}
                table.insert(byMap[id], d)
            end
            byName[d.zone] = byName[d.zone] or {}
            table.insert(byName[d.zone], d)
        end
    end
end

local function levelColor(lo, hi)
    local me = (ns.safe and ns.safe(UnitLevel("player"))) or UnitLevel("player") or 1
    if me > hi then return 0.4, 0.9, 0.5 end
    if me >= lo then return 1, 0.85, 0.3 end
    if me >= lo - 5 then return 1, 0.55, 0.2 end
    return 1, 0.3, 0.25
end

local owner = CreateFrame("Frame", nil, UIParent)
local shownZone
local function hideTip()
    if shownZone then
        shownZone = nil
        if GameTooltip:GetOwner() == owner then GameTooltip:Hide() end
    end
end

local function showTip(info)
    buildIndex()
    local list = byMap and byMap[info.mapID]
    if not list and byName then
        local zone = NAMED[(info.name or ""):lower():gsub("[%p%s]", "")]
        list = zone and byName[zone]
    end
    local lv = ns.Map and ns.Map.ZoneLevelRange and ns.Map.ZoneLevelRange(info.mapID)
    if not lv and not list then hideTip() return end
    GameTooltip:SetOwner(owner, "ANCHOR_CURSOR")
    GameTooltip:ClearLines()
    GameTooltip:AddLine(info.name or "", 1, 1, 1)
    if lv then
        local r, g, b = levelColor(lv[1], lv[2])
        GameTooltip:AddLine(lv[1] .. "-" .. lv[2], r, g, b)
    end
    if list then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L["Dungeons in this zone"], 0.9, 0.8, 0.5)
        for _, d in ipairs(list) do
            local r, g, b = levelColor(d.lo, d.hi or d.lo)
            local name = (ns.lang == "de" and d.de) or d.name
            GameTooltip:AddDoubleLine(name, d.lo .. "-" .. (d.hi or d.lo), 1, 1, 1, r, g, b)
        end
    end
    GameTooltip:Show()
    shownZone = info.mapID
end

local function update()
    local f = WorldMapFrame
    local sc = f and f.ScrollContainer
    if not (ns.db and ns.db.settings.wmZoneTip and f and f:IsShown() and sc and sc:IsMouseOver()) then return hideTip() end
    local id = f:GetMapID()
    local mi = id and C_Map.GetMapInfo(id)
    if not (mi and mi.mapType == 2) then return hideTip() end
    -- a pin or another add-on is using the tooltip: leave it alone
    if GameTooltip:IsShown() and GameTooltip:GetOwner() ~= owner then shownZone = nil return end
    local x, y = sc:GetNormalizedCursorPosition()
    local info = x and y and C_Map.GetMapInfoAtPosition(id, x, y)
    if not info or info.mapID == id then return hideTip() end
    if info.mapID ~= shownZone or not GameTooltip:IsShown() then showTip(info) end
end

local elapsed = 0
-- 0.6.715: the driver sits on the world map, so it only ticks while the map is open (was 10x per second always)
local driver = CreateFrame("Frame", nil, WorldMapFrame or UIParent)
driver:SetScript("OnHide", function() pcall(hideTip) end)
driver:SetScript("OnUpdate", function(_, dt)
    elapsed = elapsed + dt
    if elapsed < 0.1 then return end
    elapsed = 0
    local ok = pcall(update)
    if not ok then shownZone = nil end
end)

-- on by default; the switch is in the world map settings
ns.On("DB_READY", function()
    if ns.db and ns.db.settings.wmZoneTip == nil then ns.db.settings.wmZoneTip = true end
end)

end)
end)
