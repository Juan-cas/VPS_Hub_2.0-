local _, ns = ...
local Store = ns.Store
-- General loot discovery for dungeon drops, item search and badges.
local function toPattern(fmt)
    if not fmt then return nil end
    local p = fmt:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
    p = p:gsub("%%%%s", "(.+)"):gsub("%%%%d", "(%%d+)")
    return "^" .. p
end
local recent = {}
-- don't record the same item twice (chat + loot history)
local function recentLoot(itemID)
    if not itemID then return false end
    local t = recent[itemID]
    recent[itemID] = GetTime()
    return t and (GetTime() - t) < 120
end

local createdPat = toPattern(LOOT_ITEM_CREATED_SELF)

ns.On("CHAT_MSG_LOOT", function(text, playerName)
    text, playerName = ns.safe(text), ns.safe(playerName)
    if not text then return end
    if createdPat and text:match(createdPat) then return end
    local me = ns.short(ns.me())
    if playerName and playerName ~= "" and not ns.isMe(playerName) and not ns.SameName(playerName, me) then return end
    if not playerName or playerName == "" then
        -- Fallback: only texts of own loot
        local selfPat = toPattern(LOOT_ITEM_SELF)
        local pushPat = toPattern(LOOT_ITEM_PUSHED_SELF)
        if not ((selfPat and text:match(selfPat)) or (pushPat and text:match(pushPat))) then return end
    end
    -- Color codes are |cffXXXXXX or |cnIQ4: depending on client -> take only the item string
    local itemString = text:match("|H(item:[^|]+)|h")
    if not itemString then return end
    ns.withItem(itemString, function(full, _, quality)
        quality = quality or 0
        local id = ns.itemID(full)
        if recentLoot(id) then return end
        if quality >= 4 then if ns.Badges then ns.Badges.Add("epics", 1) end end
        if quality < (ns.db.settings.lootMinQuality or 3) then return end
        Store.Put("loot", {
            id = ("loot-%s-%d-%d"):format(ns.short(ns.me()), id or 0, math.floor(ns.now() / 30)),
            item = full, who = ns.me(), src = "Beute", quality = quality, raid = ((select(2, IsInInstance())) == "raid" or IsInRaid()) or nil,   -- 0.6.460: raid label
            zone = ns.safe(GetRealZoneText()) or "", mapID = C_Map.GetBestMapForUnit("player") or 0, ts = ns.now(),
        })
    end)
end)

------------------------------------------------------------------------
-- Blizzard's loot history (who got what per boss) - more reliable than chat
------------------------------------------------------------------------
local function scanLootHistory()
    local LH = C_LootHistory
    if not (LH and LH.GetAllEncounterInfos and LH.GetSortedDropsForEncounter) then return end
    local ok, encs = pcall(LH.GetAllEncounterInfos)
    if not ok or type(encs) ~= "table" then return end
    for _, enc in ipairs(encs) do
        local ok2, drops = pcall(LH.GetSortedDropsForEncounter, enc.encounterID)
        if ok2 and type(drops) == "table" then
            for _, drop in ipairs(drops) do
                local w = drop.winner
                local link = ns.safe(drop.itemHyperlink)
                if w and ns.safe(w.isSelf) and link then
                    local id = ("lh-%s-%s-%s"):format(tostring(enc.encounterID), tostring(drop.lootListID or ns.itemID(link)), date("%y%m%d"))
                    if not Store.Get("loot", id) then
                        local itemID = ns.itemID(link)
                        local _, full, quality = C_Item.GetItemInfo(link)
                        quality = quality or 0
                        if not recentLoot(itemID) then
                            if quality >= 4 and ns.Badges then ns.Badges.Add("epics", 1) end
                            if quality >= (ns.db.settings.lootMinQuality or 3) then
                                Store.Put("loot", {
                                    id = id, item = full or link, who = ns.me(), src = "Beute", quality = quality, raid = ((select(2, IsInInstance())) == "raid" or IsInRaid()) or nil,
                                    zone = ns.safe(enc.encounterName) or ns.safe(GetRealZoneText()) or "",
                                    mapID = C_Map.GetBestMapForUnit("player") or 0, ts = ns.now(),
                                })
                            end
                        end
                    end
                end
            end
        end
    end
end
local lhPending
local function lhSoon()
    if lhPending then return end
    lhPending = true
    ns.After(2, function() lhPending = nil local ok, e = pcall(scanLootHistory) if not ok then ns.err("LootHistory", e) end end)
end
ns.On("LOOT_HISTORY_UPDATE_DROP", lhSoon)
ns.On("LOOT_HISTORY_UPDATE_ENCOUNTER", lhSoon)
