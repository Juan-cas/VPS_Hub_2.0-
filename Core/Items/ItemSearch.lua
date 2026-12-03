-- Modified by Messihas and Momon for VPS Hub on 2026-11-30; see CHANGES.md. Upstream: OASIS 0.6.715.
-- Modified for VPS Hub, an independent fork of OASIS 0.6.715 (2026-11-30).
-- Oasis: item suggestions while typing
-- Collects all items Oasis knows (bags, guild bank, recipes + materials, loot, wanted,
-- dungeon loot, Midas scans), remembers their names per language and suggests matches while typing.
local ADDON, ns = ...
local L = ns.L
local K, C, Store = ns.K, ns.K.C, ns.Store

local IS = {}
ns.ItemSearch = IS

local ids = {}          -- [itemID] = { bag = true, bank = true, ... }
local queue, queued = {}, {}
local collected = 0

local NAMES_MAX = 2000   -- Keep the saved variables file small (the client delivers names again at any time)
local namesCount
local cachedDB, cachedNames, locale
local exactCache, exactCount, generation = {}, 0, 0
local function exactDirty()
    generation = generation + 1
end
local function names()
    ns.db.itemNames = ns.db.itemNames or {}
    if not locale then locale = GetLocale and GetLocale() or "deDE" end
    local loc = locale
    if cachedDB == ns.db.itemNames and cachedNames == cachedDB[loc] then return cachedNames end
    -- don't carry other languages along
    for k in pairs(ns.db.itemNames) do if k ~= loc then ns.db.itemNames[k] = nil end end
    ns.db.itemNames[loc] = ns.db.itemNames[loc] or {}
    cachedDB, cachedNames = ns.db.itemNames, ns.db.itemNames[loc]
    exactDirty()
    return cachedNames
end

local function add(id, src)
    id = tonumber(id)
    if not id or id <= 0 then return end
    local e = ids[id]
    if not e then e = {} ids[id] = e exactDirty() end
    if src then e[src] = true end
end

-- Name from cache or client; queue unknown items for loading
function IS.Name(id)
    local N = names()
    if N[id] then return N[id] end
    local n = C_Item and C_Item.GetItemNameByID and ns.safe(C_Item.GetItemNameByID(id))
    if n and n ~= "" then N[id] = n exactDirty() return n end
    if not queued[id] then queued[id] = true queue[#queue + 1] = id end
    return nil
end

local function entries(source, checkpoint)
    if not checkpoint then return pairs(source) end
    local keys, i = {}, 0
    for k in pairs(source) do keys[#keys + 1] = k end
    return function()
        repeat
            i = i + 1
            local key = keys[i]
            if not key then return end
            if source[key] ~= nil then return key, source[key] end
        until false
    end
end
function IS.Collect(checkpoint)
    local function step() if checkpoint then checkpoint("ItemSearch.collect") end end
    -- own bags
    if C_Container and C_Container.GetContainerNumSlots then
        for bag = 0, (NUM_BAG_SLOTS or 4) do
            for slot = 1, (C_Container.GetContainerNumSlots(bag) or 0) do
                add(ns.safe(C_Container.GetContainerItemID(bag, slot)), "bag")
                step()
            end
        end
    end
    -- Guild bank
    if ns.GuildBank and ns.GuildBank.AllItems then
        for _, e in ipairs(ns.GuildBank.AllItems()) do add(e.id, "bank") step() end
    end
    -- Guild recipes + materials
    if ns.Crafting then
        for _, e in ipairs(ns.Crafting.Index()) do if e.itemID then add(e.itemID, "craft") end step() end
    end
    for _, r in entries(ns.db.reagents or {}, checkpoint) do for item in tostring(r):gmatch("(%d+):") do add(item, "mat") step() end end
    -- Wanted, loot
    for _, w in ipairs(Store.List("wants", nil, checkpoint)) do add(w.itemID) step() end
    for _, x in ipairs(Store.List("loot", nil, checkpoint)) do add(ns.itemID(x.item)) step() end
    -- Dungeon loot
    for _, d in ipairs(ns.DungeonData or {}) do
        for _, b in ipairs(d.bosses or {}) do
            for _, it in ipairs(b.loot or {}) do add(it[1], "dungeon") step() end
        end
    end
    -- Midas: everything scanned at the auction house
    local db = _G.MidasDB
    for _, realm in entries(db and db.realms or {}, checkpoint) do
        if type(realm) == "table" then for k in entries(realm, checkpoint) do add(k, "ah") step() end end
    end
    -- already known names
    for id in entries(names(), checkpoint) do add(id) step() end
    collected = GetTime()
end

-- Load names in the background (throttled)
local loader = CreateFrame("Frame")
local acc = 0
loader:SetScript("OnUpdate", function(_, el)
    acc = acc + el
    if acc < 0.25 or #queue == 0 then return end
    acc = 0
    local sent = 0
    local started = ns.prof and debugprofilestop()
    for _ = 1, 40 do
        local id = table.remove(queue)
        if not id then break end
        if C_Item and C_Item.RequestLoadItemDataByID then
            pcall(C_Item.RequestLoadItemDataByID, id)
            sent = sent + 1
        end
    end
    if started and ns.prof then
        if ns.prof.activity then ns.prof.activity("itemRequests", sent) end
        if ns.prof.add then ns.prof.add(nil, "ItemSearch native load requests", debugprofilestop() - started) end
    end
end)
ns.On("GET_ITEM_INFO_RECEIVED", function(id, ok)
    id = ns.safe(id)
    if id and ok ~= false then
        local n = C_Item.GetItemNameByID and ns.safe(C_Item.GetItemNameByID(id))
        if n and n ~= "" then
            local t = names()
            if t[id] == nil then
                if not namesCount then namesCount = 0 for _ in pairs(t) do namesCount = namesCount + 1 end end
                -- Upper limit: too big -> start over (the client delivers names again at any time)
                if namesCount >= NAMES_MAX then wipe(t) namesCount = 0 exactDirty() end
                namesCount = namesCount + 1
            end
            if t[id] ~= n then exactDirty() end
            t[id] = n
        end
    end
end)

-- Search: word start beats partial match, items with a connection (bags, bank ...) first
local PRIO = { bag = 3, bank = 3, craft = 2, mat = 1, dungeon = 1, ah = 0 }
function IS.Find(q, max)
    q = (q or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    if #q < 2 then return {} end
    if GetTime() - collected > 60 then IS.Collect() end
    local out = {}
    for id, src in pairs(ids) do
        local n = IS.Name(id)
        if n then
            local ln = n:lower()
            local pos = ln:find(q, 1, true)
            if pos then
                local score = (pos == 1 and 0) or ((ln:sub(pos - 1, pos - 1) == " " or ln:sub(pos - 1, pos - 1) == "-") and 1) or 2
                local bonus = 0
                for k in pairs(src) do bonus = math.max(bonus, PRIO[k] or 0) end
                out[#out + 1] = { id = id, name = n, score = score * 10 - bonus, src = src }
            end
        end
    end
    table.sort(out, function(a, b)
        if a.score ~= b.score then return a.score < b.score end
        if #a.name ~= #b.name then return #a.name < #b.name end
        return a.name < b.name
    end)
    local res = {}
    for i = 1, math.min(max or 8, #out) do res[i] = out[i] end
    return res
end
-- exact name -> ID (for input without a link)
function IS.ExactID(text, checkpoint)
    local q = (text or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    if q == "" then return nil end
    if GetTime() - collected > 60 then IS.Collect(checkpoint) end
    names()
    local entry = exactCache[q]
    if entry and entry.generation == generation then
        if ns.prof and ns.prof.count then ns.prof.count("itemSearch.exactHit") end
        return entry.id, entry.name
    end
    local began = generation
    local missing, match, display
    for id in entries(ids, checkpoint) do
        if checkpoint then checkpoint("ItemSearch.exactName") end
        local n = IS.Name(id)
        if n and n:lower() == q then match, display = id, n break end
        if not n then missing = true end
    end
    -- If earlier rows were unresolved, a later item-data event could change
    -- which of several IDs sharing a name wins. Do not retain the result.
    if not missing and began == generation then
        if not entry then
            exactCount = exactCount + 1
            if exactCount > 256 then exactCache, exactCount = {}, 1 end
        end
        exactCache[q] = { generation = generation, id = match, name = display }
    end
    return match, display
end
function IS.Link(id)
    local _, link = C_Item.GetItemInfo(id)
    if link then return link end
    local n = IS.Name(id) or ("#" .. id)
    return "|cffffffff|Hitem:" .. id .. "::::::::|h[" .. n .. "]|h|r"
end

------------------------------------------------------------------------
-- Suggestion list below an input field
------------------------------------------------------------------------
local ROWS = 8
local box, owner
local function hint(src, id)
    local t = {}
    if src.bag then
        local n = ns.Wants and ns.Wants.Count(id) or 0
        t[#t + 1] = "|cff66db9e" .. (n > 0 and ((L["You have %d"]):format(n)) or L["bags"]) .. "|r"
    end
    if src.bank then
        local n = ns.GuildBank and ns.GuildBank.Count(id) or 0
        t[#t + 1] = "|cffb4a8ff" .. (L["Bank %d"]):format(n) .. "|r"
    end
    if src.craft then t[#t + 1] = "|cff6099ff" .. L["craftable"] .. "|r" end
    if #t == 0 and src.dungeon then t[#t + 1] = "|cff888888" .. L["Dungeon"] .. "|r" end
    if #t == 0 and src.ah then t[#t + 1] = "|cff888888" .. L["AH"] .. "|r" end
    return table.concat(t, "  ")
end
local function build()
    box = CreateFrame("Frame", "VPSHubItemSuggest", UIParent)
    box:SetFrameStrata("FULLSCREEN_DIALOG")
    box:SetClampedToScreen(true)
    K.Fill(box, C.raised)
    K.Border(box, C.line)
    box.rows = {}
    for i = 1, ROWS do
        local r = CreateFrame("Button", nil, box)
        r:SetHeight(24)
        r:SetPoint("TOPLEFT", 1, -3 - (i - 1) * 24)
        r:SetPoint("RIGHT", box, "RIGHT", -1, 0)
        r.sel = r:CreateTexture(nil, "BACKGROUND")
        r.sel:SetAllPoints()
        r.sel:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.18)
        r.hl = r:CreateTexture(nil, "HIGHLIGHT")
        r.hl:SetAllPoints()
        r.hl:SetColorTexture(1, 1, 1, 0.06)
        r.icon = K.Icon(r, 18, nil)
        r.icon:SetPoint("LEFT", 6, 0)
        r.name = K.Text(r, 12, C.text)
        r.name:SetPoint("LEFT", 30, 0)
        r.name:SetPoint("RIGHT", r, "RIGHT", -110, 0)
        r.hint = K.Text(r, 10, C.muted, "RIGHT")
        r.hint:SetPoint("RIGHT", -8, 0)
        r:SetScript("OnClick", function(self) IS.Pick(self.id) end)
        r:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(box, "ANCHOR_RIGHT")
            pcall(GameTooltip.SetItemByID, GameTooltip, self.id)
            GameTooltip:Show()
        end)
        r:SetScript("OnLeave", function() GameTooltip:Hide() end)
        box.rows[i] = r
    end
    box:Hide()
end

function IS.Hide() if box then box:Hide() end end
function IS.Pick(id)
    if not (owner and id) then return end
    local eb = owner
    IS.Hide()
    eb.pickedID = id
    eb.suppress = true
    eb:SetText(IS.Link(id))
    eb.suppress = false
    eb:SetCursorPosition(0)
    if eb.onPick then eb.onPick(id) end
end
local function show(eb, list)
    if not box then build() end
    owner = eb
    box.list, box.index = list, 1
    for i, r in ipairs(box.rows) do
        local e = list[i]
        if e then
            r.id = e.id
            r.icon:SetTexture(C_Item.GetItemIconByID(e.id) or 134400)
            local hex = "|cffe6e6e6"
            local ok, q = pcall(C_Item.GetItemQualityByID, e.id)
            q = ok and ns.safe(q)
            if q and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q] then hex = ITEM_QUALITY_COLORS[q].hex end
            r.name:SetText(hex .. e.name .. "|r")
            r.hint:SetText(hint(e.src, e.id))
            r.sel:SetShown(i == 1)
            r:Show()
        else
            r:Hide()
        end
    end
    box:ClearAllPoints()
    box:SetPoint("TOPLEFT", eb, "BOTTOMLEFT", 0, -2)
    box:SetSize(math.max(eb:GetWidth() or 300, 340), #list * 24 + 6)
    box:Show()
end
local function move(d)
    if not (box and box:IsShown() and box.list) then return end
    box.index = math.max(1, math.min(#box.list, (box.index or 1) + d))
    for i, r in ipairs(box.rows) do r.sel:SetShown(i == box.index) end
end

-- Equip an input field with suggestions; onPick(itemID) optional
function IS.Attach(eb, onPick)
    eb.onPick = onPick
    eb:HookScript("OnTextChanged", function(self, user)
        if self.suppress then return end
        if user then self.pickedID = nil end
        local t = self:GetText() or ""
        if not user or t:find("|H", 1, true) or ns.db.settings.itemSuggest == false then IS.Hide() return end
        local list = IS.Find(t, ROWS)
        if #list == 0 then IS.Hide() else show(self, list) end
    end)
    eb:HookScript("OnEditFocusLost", function() ns.After(0.2, function() if owner == eb then IS.Hide() end end) end)
    eb:HookScript("OnEscapePressed", function() IS.Hide() end)
    eb:HookScript("OnArrowPressed", function(_, key)
        if key == "UP" then move(-1) elseif key == "DOWN" then move(1) end
    end)
    eb:HookScript("OnTabPressed", function(self)
        if box and box:IsShown() and owner == self and box.list then IS.Pick(box.list[box.index or 1].id) end
    end)
    -- Enter: take the highlighted suggestion, otherwise the field's normal Enter
    local enter = eb.onEnter
    eb.onEnter = function(text)
        if box and box:IsShown() and owner == eb and box.list and not eb.pickedID then
            IS.Pick(box.list[box.index or 1].id)
            return
        end
        if enter then enter(text) end
    end
end

ns.Listen("LOGIN", function()
    ns.After(20, function() pcall(IS.Collect) end)
end)
