-- VPS Hub: cheap upgrades from the auction house (own code; idea inspired by "Cheap Upgrades").
-- Stat weights: wowsims/forever (MIT licence, https://github.com/wowsims/forever) where the simulator has
-- them; healers, mages, warlocks and protection paladins use our own weights (the simulator has none).
-- Prices: own auction house scan (one full scan per 15 min, a Blizzard limit) plus every price seen while
-- browsing. Only equippable items are kept, as a compact itemID -> copper table per realm and faction.
local _, ns = ...
local L = ns.L
local K, C = ns.K, ns.K.C
local CU = {}
ns.CheapUpgrades = CU

------------------------------------------------------------------------
-- Stat weights per spec, per point of each stat (ratings per rating point).
-- Keys: str agi sta int spi ap rap sp heal hit crit shit scrit haste exp arp spen mp5 def dodge parry block bval armor dps
------------------------------------------------------------------------
local WS = "wowsims"
CU.SPECS = {
    WARRIOR = {
        { key = "arms", name = "Arms", src = WS, w = { str = 2.2, agi = 1.76, ap = 1, arp = 0.46, hit = 5.03, haste = 1.29, crit = 2.32, exp = 1.57, dps = 16.71 } },
        { key = "fury", name = "Fury", src = WS, w = { str = 2.2, agi = 1.7, ap = 1, arp = 0.39, hit = 1.69, haste = 1.76, crit = 2.26, exp = 2.35, dps = 12.59 } },
        { key = "prot", name = "Protection", src = WS, tank = true, w = { sta = 1.15, str = 0.63, agi = 0.58, ap = 0.27, hit = 0.04, crit = 0.43, haste = 0.26, exp = 2.06, arp = 0.11, def = 0.41, bval = 0.8, dodge = 0.11, parry = 0.13, armor = 0.07, dps = 1.38 } },
    },
    PALADIN = {
        { key = "holy", name = "Holy", src = "own", heal = true, w = { heal = 1, int = 0.45, spi = 0.1, mp5 = 0.7, crit = 0.45, scrit = 0.45, haste = 0.3, sta = 0.05 } },
        { key = "prot", name = "Protection", src = "own", tank = true, w = { sta = 1.1, str = 0.4, agi = 0.45, int = 0.25, sp = 0.35, def = 0.45, bval = 0.6, dodge = 0.12, parry = 0.12, block = 0.1, hit = 0.5, exp = 1.2, armor = 0.07, dps = 1.2 } },
        { key = "ret", name = "Retribution", src = WS, w = { str = 2.4, agi = 1.91, int = 1.48, sp = 1.95, spen = 0.66, ap = 1, hit = 7.76, crit = 2.74, haste = 3.53, arp = 0.23, exp = 5.45, mp5 = 0.01, dps = 14.14 } },
    },
    HUNTER = {
        { key = "ranged", name = "Ranged", src = WS, w = { agi = 1, int = 0.64, rap = 0.34, hit = 1.26, crit = 0.87, haste = 0.75, mp5 = 0.41, dps = 3.29, ranged = true } },
        { key = "melee", name = "Melee", src = WS, w = { agi = 1, str = 0.41, int = 0.7, ap = 0.37, rap = 0.15, hit = 2.48, crit = 1, haste = 0.91, mp5 = 0.23, dps = 4.86 } },
    },
    ROGUE = {
        { key = "assa", name = "Assassination", src = WS, w = { sta = 0.01, agi = 2.06, str = 1.1, crit = 2.02, haste = 1.93, hit = 2.8, exp = 2.77, arp = 0.4, spen = 0.65, ap = 1, dps = 8.44 } },
        { key = "combat", name = "Combat", src = WS, w = { sta = 0.01, agi = 1.96, str = 1.1, crit = 1.7, haste = 1.72, hit = 2.42, exp = 2.55, arp = 0.41, spen = 0.19, ap = 1, dps = 10.57 } },
        { key = "sub", name = "Subtlety", src = WS, w = { sta = 0.01, agi = 1.93, str = 1.1, crit = 1.63, haste = 1.43, hit = 2.12, exp = 2.42, arp = 0.33, spen = 0.16, ap = 1, dps = 10.47 } },
    },
    PRIEST = {
        { key = "disc", name = "Discipline", src = WS, heal = true, w = { heal = 1, crit = 0.48, scrit = 0.48, haste = 0.1, int = 0.2, spi = 0.1, mp5 = 0.19 } },
        { key = "holy", name = "Holy", src = WS, heal = true, w = { heal = 1, crit = 0.23, scrit = 0.23, haste = 0.48, int = 0.3, spi = 0.25, mp5 = 0.6 } },
        { key = "shadow", name = "Shadow", src = WS, w = { int = 0.26, sp = 1, spen = 2.49, hit = 1.2, shit = 1.2, crit = 0.99, scrit = 0.99, haste = -0.09, mp5 = 0.01 } },
    },
    SHAMAN = {
        { key = "ele", name = "Elemental", src = WS, w = { int = 0.19, spi = 0.02, sp = 1, spen = 1.81, hit = 1.18, shit = 1.18, crit = 0.61, scrit = 0.61, haste = 1.23, mp5 = 0.04 } },
        { key = "enh", name = "Enhancement", src = WS, w = { str = 2.2, agi = 1.32, int = 1.99, ap = 1, hit = 5.2, crit = 2.42, haste = 2.81, exp = 3.5, arp = 0.37, sp = 1.27, spen = 2.52, dps = 14.18 } },
        { key = "resto", name = "Restoration", src = "own", heal = true, w = { heal = 1, int = 0.35, spi = 0.1, mp5 = 0.65, crit = 0.35, scrit = 0.35, haste = 0.35, sta = 0.05 } },
    },
    MAGE = {
        { key = "mage", name = "Mage", src = "own", w = { int = 0.25, spi = 0.05, sp = 1, hit = 1.2, shit = 1.2, crit = 0.85, scrit = 0.85, haste = 0.95, spen = 0.4, mp5 = 0.1, sta = 0.03 } },
    },
    WARLOCK = {
        { key = "lock", name = "Warlock", src = "own", w = { int = 0.18, spi = 0.05, sp = 1, hit = 1.25, shit = 1.25, crit = 0.7, scrit = 0.7, haste = 1, spen = 0.5, mp5 = 0.05, sta = 0.08 } },
    },
    DRUID = {
        { key = "balance", name = "Balance", src = WS, w = { int = 0.23, spi = 0.02, sp = 1, hit = 1.15, shit = 1.15, crit = 0.72, scrit = 0.72, haste = 1, mp5 = 0.08 } },
        { key = "cat", name = "Feral cat", src = WS, w = { str = 0.598, agi = 0.677, int = 0.051, spi = 0.021, ap = 0.245, hit = 0.575, crit = 0.53, haste = 0.207, arp = 0.083, exp = 0.55, dps = 2.17 } },
        { key = "bear", name = "Feral bear", src = WS, tank = true, w = { str = 0.422, agi = 0.342, sta = 1.02, ap = 0.192, hit = 0.766, crit = 0.327, haste = 0.283, arp = 0.077, exp = 1.49, def = 0.445, armor = 0.202, dps = 2.68 } },
        { key = "resto", name = "Restoration", src = "own", heal = true, w = { heal = 1, int = 0.3, spi = 0.35, mp5 = 0.55, crit = 0.2, scrit = 0.2, haste = 0.4, sta = 0.05 } },
    },
}
-- default spec by talent tree (Classic order of the three trees)
local TREE = {
    WARRIOR = { "arms", "fury", "prot" }, PALADIN = { "holy", "prot", "ret" }, ROGUE = { "assa", "combat", "sub" },
    PRIEST = { "disc", "holy", "shadow" }, SHAMAN = { "ele", "enh", "resto" }, DRUID = { "balance", "cat", "resto" },
}
local PCT = { crit = true, hit = true, scrit = true, shit = true, dodge = true, parry = true, block = true }

local function S() return ns.db.settings end
local function myClass() local _, c = UnitClass("player") return c end
local function specByKey(cls, key)
    for _, s in ipairs(CU.SPECS[cls] or {}) do if s.key == key then return s end end
end
function CU.Spec()
    local cls = myClass()
    local list = CU.SPECS[cls]
    if not list then return nil end
    local chosen = S().cuSpec and S().cuSpec[cls]
    if chosen and specByKey(cls, chosen) then return specByKey(cls, chosen) end
    local tree = CU.MainTree()
    local map = TREE[cls]
    local key = tree and map and map[tree]
    if key == "cat" and ns.Upgrade and ns.Upgrade.BaseRole and ns.Upgrade.BaseRole() == "tank" then key = "bear" end
    return specByKey(cls, key) or list[1]
end
-- Tree with the most talent points (Forever does not answer GetPrimaryTalentTree): sum the ranks per tree
function CU.MainTree()
    local best, bestN = nil, 0
    local tabs = GetNumTalentTabs and GetNumTalentTabs() or 0
    for tab = 1, tabs do
        local n = 0
        for i = 1, (GetNumTalents and GetNumTalents(tab) or 0) do
            local ok, _, _, _, _, rank = pcall(GetTalentInfo, tab, i)
            if ok and tonumber(rank) then n = n + rank end
        end
        if n > bestN then best, bestN = tab, n end
    end
    if best then return best end
    local fn = GetPrimaryTalentTree or GetSpecialization
    if fn then local ok, t = pcall(fn) if ok and type(t) == "number" then return t end end
end
function CU.CycleSpec()
    local cls = myClass()
    local list = CU.SPECS[cls]
    if not list then return end
    local cur = CU.Spec()
    local idx = 1
    for i, s in ipairs(list) do if s == cur then idx = i end end
    S().cuSpec = S().cuSpec or {}
    S().cuSpec[cls] = list[idx % #list + 1].key
    CU.Invalidate()
end

-- Bundled scoring engine (used with permission): weights per spec AND level, hit cap, weapon speed,
-- race and talent conversions. Used whenever it can read the item; wowsims weights below are the fallback.
local PIF_ROLE = { INVTYPE_2HWEAPON = "2h", INVTYPE_WEAPON = "mh", INVTYPE_WEAPONMAINHAND = "mh", INVTYPE_WEAPONOFFHAND = "oh",
    INVTYPE_RANGED = "rng", INVTYPE_RANGEDRIGHT = "rng", INVTYPE_THROWN = "rng", INVTYPE_RELIC = "rng" }
local pifCtx, pifCtxAt
local function pif() local P = ns.PIF return P and P.Score and P.Stats and P.Specs and P or nil end
function CU.UsesPIF() return S and ns.db and S().cuPifOff ~= true and pif() ~= nil end
-- fingerprint of the weights in use: a remembered score is only valid with exactly the same weights
local function ctxSig(ctx)
    if not (ctx and ctx.w) then return nil end
    if ctx.sig then return ctx.sig end
    local keys = {}
    for k, v in pairs(ctx.w) do if type(v) == "number" then keys[#keys + 1] = k .. "=" .. string.format("%.4f", v) end end
    table.sort(keys)
    ctx.sig = table.concat(keys, ",") .. "|" .. string.format("%.3f|%.3f", ctx.hitFactor or 1, ctx.shitFactor or 1) .. "|" .. tostring(ctx.dual)
    return ctx.sig
end
local lastSig
local function gearLoading()
    for slot = 16, 17 do   -- the weights only depend on the weapon slots (shield or not)
        if GetInventoryItemID("player", slot) and not GetInventoryItemLink("player", slot) then return true end
    end
    return false
end
local function buildContext(P)
    -- the profile reads the worn gear (shield or not, hit from gear): never build it while a worn piece is still loading
    if gearLoading() then return nil end
    local cls = myClass()
    P.char.spec = S().cuPifSpec and S().cuPifSpec[cls] or nil
    if not P.char.spec then
        -- PIF reads talents through C_Traits; if that gives nothing, use our talent-point count for its profile
        local okP, _, source = pcall(P.Specs.Profile, P.Specs)
        if not okP or source ~= "talents" then
            local tree = CU.MainTree()
            local map = P.Data.Trees and P.Data.Trees[cls]
            if tree and map and map[tree] then P.char.spec = map[tree][1] end
        end
    end
    local ok, ctx = pcall(P.Score.Context, P.Score)
    if not ok or gearLoading() then return nil end
    return ctx
end
local function pifContext()
    local P = pif()
    if not P then return nil end
    if not pifCtx or GetTime() - (pifCtxAt or 0) > 10 then
        -- only trust weights that come out the same three times in a row (gear data can flicker while loading)
        local ctx, sig
        for _ = 1, 3 do
            local c = buildContext(P)
            local cs = ctxSig(c)
            if not cs or (sig and cs ~= sig) then pifCtx = nil return nil end
            ctx, sig = c, cs
        end
        pifCtx, pifCtxAt = ctx, GetTime()
        if lastSig and lastSig ~= sig then
            -- the weights really changed (talents, shield, level...): every suggestion must be recomputed
            lastSig = sig
            ns.After(0, function() CU.Invalidate() end)
        end
        lastSig = sig
    end
    return pifCtx
end
-- last good score per item: the game sometimes "forgets" an item for a moment while you hover other items
-- ("Retrieving item information"); then the remembered score is used instead of a wrong one
local goodScore = {}
CU.goodScore = goodScore
local function itemKey(link)
    return tostring(link):match("item:([%-%d:]+)") or tostring(link)
end
function CU.PIFScore(link)
    local P = pif()
    if not P then return nil end
    local key = itemKey(link)
    local ctx = pifContext()
    local sig = ctxSig(ctx)
    local function remembered() local g = goodScore[key] return g and g.sig == sig and g.v or nil end
    if not sig then return nil end
    local ok, info = pcall(P.Stats.Read, link)
    if not ok or not info or info.pending then return remembered() end
    local ok2, v = pcall(P.Score.OfItem, P.Score, info, PIF_ROLE[info.equipLoc or ""], ctx)
    if ok2 and type(v) == "number" then goodScore[key] = { v = v, sig = sig } return v end
    return remembered()
end
CU.PIFContext = function() return pifContext() end
function CU.PIFLabel()
    local P = pif()
    if not P then return nil end
    local ctx = pifContext()
    if not (ctx and ctx.profile) then return nil end
    local ok, lab = pcall(P.Specs.Label, P.Specs, ctx.profile)
    local manual = S().cuPifSpec and S().cuPifSpec[myClass()]
    return ok and (lab .. (manual and (" · " .. L["chosen"]) or "")) or nil
end
function CU.PIFCycle()
    local P = pif()
    if not P then return end
    local ok, opts = pcall(P.Specs.Options, P.Specs)
    if not ok or #opts == 0 then return end
    local cls = myClass()
    S().cuPifSpec = S().cuPifSpec or {}
    local cur = S().cuPifSpec[cls]
    local idx = 0
    for i, o in ipairs(opts) do if o.value == cur then idx = i end end
    -- after the last profile: back to automatic (by talents)
    S().cuPifSpec[cls] = (idx < #opts) and opts[idx + 1].value or nil
    pifCtx = nil
    if P.Specs.WipeWeights then pcall(P.Specs.WipeWeights, P.Specs) end
    if P.Score.WipeCache then pcall(P.Score.WipeCache) end
end

-- Score with the spec weights (ratings converted to percent by Upgrade.lua -> weight per % = per rating x rating per %)
function CU.Score(link, spec)
    if not spec and CU.UsesPIF() then
        local v = CU.PIFScore(link)
        if v then return v end
    end
    spec = spec or CU.Spec()
    local UP = ns.Upgrade
    if not (spec and UP and UP.StatsOf) then return nil end
    local rpp = UP.RatingPerPct()
    local s = 0
    for k, v in pairs(UP.StatsOf(link)) do
        local w = spec.w[k]
        if w then s = s + v * w * (PCT[k] and rpp or 1) end
    end
    return s
end
-- VPS Hub's upgrade arrows use these weights too (unless Pawn is installed)
if ns.Upgrade and ns.Upgrade.Score then
    local base = ns.Upgrade.Score
    ns.Upgrade.Score = function(link, role)
        if not link then return 0 end
        if CU.UsesPIF() then return CU.PIFScore(link) or 0 end   -- one algorithm for list, tooltip and arrows
        if S and ns.db and S().cuWeightsOff ~= true then
            if CU.UsesPIF() then return CU.PIFScore(link) or 0 end   -- callers check "loaded" first (Upgrade.CompareInfo)
            local v = CU.Score(link)
            if v then return v end
        end
        return base(link, role)
    end
end

------------------------------------------------------------------------
-- Prices: compact table per realm + faction, 14 days
------------------------------------------------------------------------
local SCAN_CD = 15 * 60
local function day() return math.floor(time() / 86400) end
local function dbKey() return (GetRealmName and GetRealmName() or "") .. "-" .. (UnitFactionGroup and UnitFactionGroup("player") or "") end
local function prices()
    local db = ns.db
    db.cuPrices = db.cuPrices or {}
    local k = dbKey()
    local t = db.cuPrices[k]
    if not t then t = { p = {}, scan = 0 } db.cuPrices[k] = t end
    t.d = nil   -- older layout
    return t
end
CU.Prices = prices
local function equippable(id)
    local ok, _, _, _, loc, _, classID = pcall(C_Item.GetItemInfoInstant, id)
    return ok and (classID == 2 or classID == 4) and loc and loc ~= "" and loc ~= "INVTYPE_NON_EQUIP_IGNORE"
        and loc ~= "INVTYPE_BODY" and loc ~= "INVTYPE_TABARD" and loc ~= "INVTYPE_BAG" and loc ~= "INVTYPE_AMMO"
end
-- one number per item: copper * 100 + (day % 100) -> half the memory of two tables
local function note(t, id, copper)
    if not id or not copper or copper <= 0 then return end
    copper = math.floor(copper)
    local today = day() % 100
    local old = t.p[id]
    -- keep the cheapest of today, otherwise the newest price
    if not old or old % 100 ~= today or copper < math.floor(old / 100) then t.p[id] = copper * 100 + today end
end
function CU.Prune()
    local t, today = prices(), day() % 100
    for id, v in pairs(t.p) do if (today - v % 100) % 100 > 14 then t.p[id] = nil end end
end
function CU.Count() local n = 0 for _ in pairs(prices().p) do n = n + 1 end return n end
function CU.Price(id) local v = prices().p[id] return v and math.floor(v / 100) end
-- price + age in days (for the market prices of the whole add-on)
function CU.PriceAge(id)
    local v = prices().p[id]
    if not v then return nil end
    return math.floor(v / 100), (day() % 100 - v % 100) % 100
end

-- passive: every browse result while you use the auction house (any addon)
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", function()
    if not (C_AuctionHouse and C_AuctionHouse.GetBrowseResults) then return end
    local ok, results = pcall(C_AuctionHouse.GetBrowseResults)
    if not ok or type(results) ~= "table" then return end
    local t, n = prices(), 0
    for _, r in ipairs(results) do
        local id = r.itemKey and r.itemKey.itemID
        if id and equippable(id) then note(t, id, ns.safe(r.minPrice)) n = n + 1 end
    end
    if n > 0 then CU.dirty = true end
end)

-- full scan (Blizzard: once every 15 minutes, auction house must be open)
CU.scanning = nil
function CU.ScanLeft() return math.max(0, SCAN_CD - (time() - (prices().scan or 0))) end
function CU.CanScan()
    return C_AuctionHouse and C_AuctionHouse.ReplicateItems and AuctionHouseFrame and AuctionHouseFrame:IsShown() and CU.ScanLeft() == 0 and not CU.scanning
end
local function startWaiting()
    CU.requested = GetTime()
    if CU.scanning and CU.scanning.n > 0 then return end
    CU.scanning = { i = 0, n = 0, kept = 0, at = GetTime() }
    prices().scan = time()
    ns.RefreshPage("cheapup")
end
-- a full scan started by any add-on is read too - Blizzard allows only one per 15 min for everyone
if C_AuctionHouse and C_AuctionHouse.ReplicateItems and hooksecurefunc then
    hooksecurefunc(C_AuctionHouse, "ReplicateItems", startWaiting)
end
function CU.Scan()
    if not CU.CanScan() then return false end
    local ok = pcall(C_AuctionHouse.ReplicateItems)
    if not ok then CU.scanning = nil return false end
    return true
end
-- VPS Hub does the full scan itself every time you open the auction house (when Blizzard allows it, once per 15 min)
ns.On("AUCTION_HOUSE_SHOW", function()
    if S().cuAutoScan ~= true then return end
    ns.After(1.5, function()
        if CU.CanScan() and CU.Scan() then ns.print(L["Scanning the auction house..."]) end
    end)
end)
-- the data of the last full scan stays readable while the auction house is open
function CU.ReadLast()
    if CU.scanning or not (C_AuctionHouse and C_AuctionHouse.GetNumReplicateItems) then return false end
    local n = C_AuctionHouse.GetNumReplicateItems() or 0
    if n <= 0 then return false end
    CU.scanning = { i = 0, n = n, kept = 0, at = GetTime(), manual = true }
    CU.reader:Show()
    return true
end
local reader = CreateFrame("Frame")
CU.reader = reader
reader:Hide()
reader:SetScript("OnUpdate", function(self)
    local sc = CU.scanning
    if not sc then self:Hide() return end
    local t = prices()
    local last = math.min(sc.n, sc.i + 1500)   -- spread the reading over frames: no freeze
    for i = sc.i, last - 1 do
        local _, _, count, _, _, _, _, _, _, buyout, _, _, _, _, _, _, itemID = C_AuctionHouse.GetReplicateItemInfo(i)
        if itemID and buyout and buyout > 0 then
            note(t, itemID, math.floor(buyout / math.max(1, count or 1)))
            sc.kept = sc.kept + 1
        end
    end
    sc.i = last
    if sc.i >= sc.n then
        CU.scanning = nil
        CU.requested = nil
        self:Hide()
        ns.print((L["Auction house scan done: %d offers read."]):format(sc.kept))
        CU.Invalidate()
        CU.Share()
    end
end)
ns.On("REPLICATE_ITEM_LIST_UPDATE", function()
    -- the server repeats this event (e.g. when item data loads): only a fresh ReplicateItems call starts a read
    if not CU.scanning then return end
    local sc = CU.scanning
    if sc.n > 0 then return end
    ns.After(0.5, function()
        if CU.scanning ~= sc or sc.n > 0 then return end
        local n = C_AuctionHouse.GetNumReplicateItems and C_AuctionHouse.GetNumReplicateItems() or 0
        if n > 0 then sc.n = n reader:Show() end   -- 0 = not ready yet, the next update will bring it
    end)
end)
ns.On("AUCTION_HOUSE_CLOSED", function()
    if CU.scanning and CU.scanning.n == 0 then CU.scanning = nil end
end)

------------------------------------------------------------------------
-- Guild sharing: after a full scan the equippable prices go to the guild (compressed, low priority),
-- so members who never scan still see their cheap upgrades. At most once per 30 minutes.
------------------------------------------------------------------------
local B36 = "0123456789abcdefghijklmnopqrstuvwxyz"
local function enc(n)
    local s = ""
    repeat local r = n % 36 s = B36:sub(r + 1, r + 1) .. s n = math.floor(n / 36) until n == 0
    return s
end
CU.Enc = enc
function CU.Share(force)
    local Comm = ns.Comm
    if not (Comm and Comm.SendEx and IsInGuild and IsInGuild()) then return end
    if not force and CU.lastShare and GetTime() - CU.lastShare < 600 then return end
    CU.lastShare = GetTime()
    local t, today, parts, n = prices(), day() % 100, {}, 0
    local function flush()
        if #parts == 0 then return end
        Comm.SendEx({ ch = "GUILD", bulk = true }, "VPSAH", tostring(time()), table.concat(parts, ","))
        parts = {}
    end
    for id, v in pairs(t.p) do
        if v % 100 == today and equippable(id) then
            parts[#parts + 1] = enc(id) .. ":" .. enc(math.floor(v / 100))
            n = n + 1
            if #parts >= 1500 then flush() end
        end
    end
    flush()
    if n > 0 then ns.print((L["Shared %d auction house prices with the guild."]):format(n)) end
end
function CU.Receive(sender, ts, data)
    CU.answerPending = nil   -- someone already answered a request: don't send ours too
    if (ns.isMe and ns.isMe(sender)) or type(data) ~= "string" or #data > 40000 then return 0 end
    ts = tonumber(ts)
    if not ts or ts > time() + 600 or ts < time() - 86400 then return 0 end
    local t, today, n = prices(), day() % 100, 0
    for a, b in data:gmatch("(%w+):(%w+)") do
        local id, copper = tonumber(a, 36), tonumber(b, 36)
        if id and copper and id < 1e7 and copper > 0 and copper < 1e10 then
            local old = t.p[id]
            if not old or old % 100 ~= today then t.p[id] = copper * 100 + today n = n + 1 end   -- own data of today wins
        end
        if n > 6000 then break end
    end
    if n > 0 then
        t.sharedBy, t.sharedAt = (ns.displayName and ns.displayName(sender)) or sender, time()
        CU.Invalidate()
    end
    return n
end
if ns.Comm and ns.Comm.On then
    ns.Comm.On("VPSAH", function(sender, _, ts, data) CU.Receive(sender, ts, data) end)
    -- someone logged in without fresh prices: whoever scanned today answers (only one: random wait, first one wins)
    ns.Comm.On("VPSAHQ", function(sender)
        if ns.isMe and ns.isMe(sender) then return end
        local t = prices()
        if not t.scan or time() - t.scan > 6 * 3600 then return end
        CU.answerPending = true
        ns.After(3 + math.random() * 12, function()
            if CU.answerPending then CU.answerPending = nil CU.Share(true) end
        end)
    end)
end
ns.Listen("LOGIN", function()
    ns.After(40, function()
        local t = prices()
        local fresh = (t.scan and time() - t.scan < 6 * 3600) or (t.sharedAt and time() - t.sharedAt < 6 * 3600)
        if not fresh and ns.Comm and ns.Comm.Guild then ns.Comm.Guild("VPSAHQ") end
    end)
end)

------------------------------------------------------------------------
-- Upgrades: computed in small batches (items may need to load first)
------------------------------------------------------------------------
CU.GROUPS = {
    { key = "head", name = "Head", locs = { INVTYPE_HEAD = 1 } }, { key = "neck", name = "Neck", locs = { INVTYPE_NECK = 1 } },
    { key = "shoulder", name = "Shoulder", locs = { INVTYPE_SHOULDER = 1 } }, { key = "back", name = "Back", locs = { INVTYPE_CLOAK = 1 } },
    { key = "chest", name = "Chest", locs = { INVTYPE_CHEST = 1, INVTYPE_ROBE = 1 } }, { key = "wrist", name = "Wrist", locs = { INVTYPE_WRIST = 1 } },
    { key = "hands", name = "Hands", locs = { INVTYPE_HAND = 1 } }, { key = "waist", name = "Waist", locs = { INVTYPE_WAIST = 1 } },
    { key = "legs", name = "Legs", locs = { INVTYPE_LEGS = 1 } }, { key = "feet", name = "Feet", locs = { INVTYPE_FEET = 1 } },
    { key = "finger", name = "Ring", locs = { INVTYPE_FINGER = 1 } }, { key = "trinket", name = "Trinket", locs = { INVTYPE_TRINKET = 1 } },
    { key = "main", name = "Main hand / two-hand", locs = { INVTYPE_WEAPON = 1, INVTYPE_2HWEAPON = 1, INVTYPE_WEAPONMAINHAND = 1 } },
    { key = "off", name = "Off hand", locs = { INVTYPE_WEAPONOFFHAND = 1, INVTYPE_SHIELD = 1, INVTYPE_HOLDABLE = 1 } },
    { key = "ranged", name = "Ranged", locs = { INVTYPE_RANGED = 1, INVTYPE_RANGEDRIGHT = 1, INVTYPE_THROWN = 1, INVTYPE_RELIC = 1 } },
}
local GROUP_OF = {}
for _, g in ipairs(CU.GROUPS) do for loc in pairs(g.locs) do GROUP_OF[loc] = g.key end end
CU.results = {}    -- itemID -> { pct, gain, group }
local queue, qpos, version = {}, 1, 0
function CU.Invalidate()
    pifCtx = nil
    wipe(goodScore)
    version = version + 1
    wipe(CU.results)
    queue, qpos = {}, 1
    for id in pairs(prices().p) do if equippable(id) then queue[#queue + 1] = id end end
    CU.pending = #queue
    if CU.worker then CU.worker:Show() end
end
CU.worker = CreateFrame("Frame")
CU.worker:Hide()
-- One scorer for both sides of a comparison: the bundled engine when active, else the spec weights.
-- nil = the item's data is not loaded yet (never mix scales, never guess 0).
function CU.ScoreSafe(link)
    if CU.UsesPIF() then return CU.PIFScore(link) end
    return CU.Score(link)
end
local MH_SLOT, OH_SLOT = 16, 17
-- does the game already give real stats for this item? (armor counts: every armor piece has it once loaded)
function CU.HasStats(link)
    if not (C_Item and C_Item.GetItemStats) then return true end
    local ok, t = pcall(C_Item.GetItemStats, link)
    if not ok or type(t) ~= "table" then return false end
    return next(t) ~= nil
end
-- The worn item(s) this candidate would replace. Returns a list of slot numbers.
local function againstSlots(loc)
    local UP = ns.Upgrade
    local slots = UP and UP.SLOTS and UP.SLOTS[loc]
    if not slots then return nil end
    if loc == "INVTYPE_2HWEAPON" then return { MH_SLOT, OH_SLOT } end
    if loc == "INVTYPE_WEAPON" or loc == "INVTYPE_WEAPONMAINHAND" then return { MH_SLOT } end
    if loc == "INVTYPE_WEAPONOFFHAND" or loc == "INVTYPE_SHIELD" or loc == "INVTYPE_HOLDABLE" then
        local mh = GetInventoryItemID("player", MH_SLOT)
        local mhLoc = mh and select(4, C_Item.GetItemInfoInstant(mh))
        return { mhLoc == "INVTYPE_2HWEAPON" and MH_SLOT or OH_SLOT }
    end
    return slots   -- rings / trinkets: the weaker of the two is chosen below
end
-- Score of what is worn in a slot: 0 = really empty, nil = worn but not loaded yet
local function wornScore(slot)
    if not GetInventoryItemID("player", slot) then return 0 end
    local l = GetInventoryItemLink("player", slot)
    if not l then return nil end
    return CU.ScoreSafe(l)
end
-- pct, gain  |  "wait" when something is not loaded  |  nil when not an upgrade
-- Compare one candidate with what is worn, using one scorer (fn) for both sides.
-- Returns pct, gain | "wait" (something not loaded / a worn item scored 0) | nil (not an upgrade)
local function compareWith(fn, link, slots, strict)
    local new = fn(link)
    if not new then return "wait" end
    local function worn(slot)
        local wid = GetInventoryItemID("player", slot)
        if not wid then return 0, false end
        local l = GetInventoryItemLink("player", slot)
        if not l then return nil end
        local v = fn(l)
        if v == nil then return nil end
        if v <= 0 and not CU.HasStats(l) then
            -- the game returns a not-yet-loaded item without any stats: that is "unknown", never "worth 0"
            if C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(wid) end
            return nil
        end
        return v, true
    end
    local old, occupiedZero
    if #slots == 2 and slots[1] ~= MH_SLOT then
        local a, oa = worn(slots[1])
        local b, ob = worn(slots[2])
        if a == nil or b == nil then return "wait" end
        old = math.min(a, b)
        occupiedZero = (old == a and oa or ob) and old <= 0
    else
        old = 0
        for _, sl in ipairs(slots) do
            local v, occ = worn(sl)
            if v == nil then return "wait" end
            if occ and v <= 0 then occupiedZero = true end
            old = old + v
        end
    end
    -- a worn item that scores 0 is almost always "not loaded yet": never read that as an empty slot (+100 %)
    if strict and occupiedZero then return "wait" end
    local gain = new - old
    if gain <= 0.05 then return nil end
    local pct = old > 0 and math.floor(gain / old * 100 + 0.5) or 100
    if pct < 2 then return nil end
    return math.min(pct, 999), gain
end
-- independent second opinions
local function wsScore(link) local spec = CU.Spec() return spec and CU.Score(link, spec) or nil end
local function pawnOpinion(link)
    local UP = ns.Upgrade
    local sc = UP and UP.PawnScale and UP.PawnScale()
    if not (sc and UP.PawnScore) then return nil end
    return UP.PawnScore(link, sc)
end
-- pct, gain, opinions | "wait" | nil
-- ONE algorithm everywhere (list, tooltip, bag arrows): the guide-based engine (weights per spec and level from
-- the WoW Forever gear guides). The spec weights below are only used if that engine is missing.
function CU.Compare(link, loc, settled)
    local slots = againstSlots(loc)
    if not slots then return nil end
    local main = CU.UsesPIF() and CU.PIFScore or CU.Score
    local pct, gain = compareWith(main, link, slots, not settled)
    if pct == "wait" or not pct then return pct end
    return pct, gain, { main = pct }
end

local tries = {}
CU.worker:SetScript("OnUpdate", function(self)
    if InCombatLockdown() then return end
    local UP = ns.Upgrade
    if not (UP and UP.CompareInfo) then self:Hide() return end
    -- wait until the equipment is really loaded (right after login the worn items may not be readable yet)
    for sl = 1, 18 do
        if GetInventoryItemID("player", sl) and not GetInventoryItemLink("player", sl) then return end
    end
    local level = UnitLevel("player") or 60
    local done = 0
    while qpos <= #queue and done < 60 do
        local id = queue[qpos]
        local name, link, quality, _, minLevel = C_Item.GetItemInfo(id)
        local retry = false
        if not link then
            if C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(id) end
            retry = true
        elseif (minLevel or 0) <= level then
            local ok, info = pcall(UP.CompareInfo, link)   -- only for "can I wear it?" and the equip slot
            if ok and info and not info.blocked and not info.worn then
                local pct, gain, op = CU.Compare(link, info.loc, (tries[id] or 0) >= 3)
                if pct == "wait" then
                    retry = true
                elseif pct then
                    CU.results[id] = { pct = pct, gain = gain, group = GROUP_OF[info.loc], n = name, q = quality, op = op }
                end
            end
        end
        if retry then
            tries[id] = (tries[id] or 0) + 1
            if tries[id] <= 5 then queue[#queue + 1] = id end
        end
        qpos, done = qpos + 1, done + 1
    end
    CU.pending = math.max(0, #queue - qpos + 1)
    if qpos > #queue then self:Hide() CU.pending = 0 wipe(tries) ns.RefreshPage("cheapup") end
end)

-- best per slot: cheapest gain per gold within the budget, or the biggest upgrade in "rich" mode
function CU.Best()
    local out = {}
    local cap = (tonumber(S().cuMaxGold) or 0) * 10000 + (tonumber(S().cuMaxSilver) or 0) * 100
    local rich = S().cuRich
    for id, r in pairs(CU.results) do
        local price = CU.Price(id)
        if r.group and price and (cap <= 0 or price <= cap or rich) then
            local cur = out[r.group]
            local value = rich and r.pct or (r.gain / math.max(price, 1))
            if not cur or value > cur.value then out[r.group] = { id = id, pct = r.pct, price = price, value = value } end
        end
    end
    return out
end
function CU.All(group)
    local out = {}
    for id, r in pairs(CU.results) do
        local price = CU.Price(id)
        if r.group == group and price then out[#out + 1] = { id = id, pct = r.pct, price = price, value = r.gain / math.max(price, 1) } end
    end
    table.sort(out, function(a, b) return a.value > b.value end)
    return out
end

local wornReload = 0
ns.On("GET_ITEM_INFO_RECEIVED", function(itemID)
    if not ns.db or not itemID then return end
    for sl = 1, 18 do
        if GetInventoryItemID("player", sl) == itemID then
            if GetTime() - wornReload > 5 then wornReload = GetTime() ns.After(1, function() CU.Invalidate() end) end
            return
        end
    end
end)
for _, ev in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "CHARACTER_POINTS_CHANGED" }) do
    ns.On(ev, function() if ns.db then CU.Invalidate() end end)
end
ns.Listen("LOGIN", function()
    ns.After(8, function() CU.Prune() CU.Invalidate() end)
    ns.After(45, function() CU.Invalidate() end)   -- again once talents, gear and item data have all settled
end)

------------------------------------------------------------------------
-- Page
------------------------------------------------------------------------
local function money(c) return ns.Market and ns.Market.Format and ns.Market.Format(c) or GetCoinTextureString(c) end
local function search(id)
    local name = C_Item.GetItemNameByID and C_Item.GetItemNameByID(id) or GetItemInfo(id)
    if not name then return end
    if IsShiftKeyDown() then
        local _, link = GetItemInfo(id)
        if link and ChatEdit_InsertLink then ChatEdit_InsertLink(link) end
        return
    end
    if AuctionHouseFrame and AuctionHouseFrame:IsShown() and C_AuctionHouse and C_AuctionHouse.SendBrowseQuery then
        local ok = pcall(C_AuctionHouse.SendBrowseQuery, { searchString = name, sorts = {}, filters = {}, itemClassFilters = {} })
        if ok then return end
    end
    ns.print((L["Open the auction house and search for: %s"]):format(name))
end

ns.RegisterPage({
    ["key"] = "cheapup", title = "Cheap upgrades", order = 4.998,
    ["sub"] = "Best gear upgrade per gold for every slot, from the auction house",
    build = function(p)
        p.spec = K.Button(p, "", 210, 24, "ghost", function()
            if CU.UsesPIF() then CU.PIFCycle() CU.Invalidate() else CU.CycleSpec() end
            ns.RefreshPage("cheapup")
        end)
        p.spec:SetPoint("TOPLEFT", 0, 0)
        local ml = K.Text(p, 11, C.muted)
        ml:SetPoint("LEFT", p.spec, "RIGHT", 16, 0)
        ml:SetText(L["Max. price (0 = no limit)"])
        p.max = K.Input(p, 50, "0", function(t) S().cuMaxGold = math.max(0, math.floor(tonumber(t) or 0)) ns.RefreshPage("cheapup") end)
        p.max:SetPoint("LEFT", ml, "RIGHT", 8, 0)
        local gl = K.Text(p, 11, C.amber)
        gl:SetPoint("LEFT", p.max, "RIGHT", 4, 0)
        gl:SetText(L["gold"])
        p.maxS = K.Input(p, 40, "0", function(t) S().cuMaxSilver = math.max(0, math.min(99, math.floor(tonumber(t) or 0))) ns.RefreshPage("cheapup") end)
        p.maxS:SetPoint("LEFT", gl, "RIGHT", 8, 0)
        local sl = K.Text(p, 11, C.muted)
        sl:SetPoint("LEFT", p.maxS, "RIGHT", 4, 0)
        sl:SetText(L["silver"])
        p.rich = K.Button(p, "", 170, 24, "ghost", function() S().cuRich = not S().cuRich ns.RefreshPage("cheapup") end)
        p.rich:SetPoint("LEFT", sl, "RIGHT", 12, 0)
        p.scan = K.Button(p, L["Scan auction house"], 200, 24, "primary", function() CU.Scan() end)
        p.scan:SetPoint("TOPLEFT", 0, -34)
        p.recalc = K.Button(p, L["Update suggestions"], 170, 24, "ghost", function()
            CU.Prune() CU.Invalidate() ns.RefreshPage("cheapup")
        end)
        p.recalc:SetPoint("LEFT", p.scan, "RIGHT", 8, 0)
        -- spinning icon while the scan is read or the suggestions are being worked out
        p.spin = p:CreateTexture(nil, "OVERLAY")
        p.spin:SetTexture("Interface\\Buttons\\UI-RefreshButton")
        p.spin:SetSize(18, 18)
        p.spin:SetPoint("LEFT", p.recalc, "RIGHT", 12, 0)
        p.spinAnim = p.spin:CreateAnimationGroup()
        local rot = p.spinAnim:CreateAnimation("Rotation")
        rot:SetDegrees(-360)
        rot:SetDuration(1)
        p.spinAnim:SetLooping("REPEAT")
        p.spin:Hide()
        p.status = K.Text(p, 11, C.dim)
        p.status:SetPoint("LEFT", p.spin, "RIGHT", 8, 0)
        p.status:SetPoint("RIGHT", -10, 0)
        p.status:SetJustifyH("LEFT")
        p.rows = {}
        for i, g in ipairs(CU.GROUPS) do
            local r = CreateFrame("Button", nil, p)
            r:SetPoint("TOPLEFT", 0, -72 - (i - 1) * 26)
            r:SetPoint("RIGHT", -4, 0)
            r:SetHeight(24)
            K.Fill(r, C.panel)
            r.slot = K.Text(r, 12, C.muted)
            r.slot:SetPoint("LEFT", 8, 0)
            r.slot:SetWidth(150)
            r.slot:SetJustifyH("LEFT")
            r.slot:SetText(L[g.name])
            r.item = K.Text(r, 12, C.text)
            r.item:SetPoint("LEFT", 165, 0)
            r.item:SetWidth(270)
            r.item:SetJustifyH("LEFT")
            r.pct = K.Text(r, 12, C.mint)
            r.pct:SetPoint("LEFT", 445, 0)
            r.price = K.Text(r, 12, C.text)
            r.price:SetPoint("LEFT", 520, 0)
            r.more = K.Text(r, 10, C.dim)
            r.more:SetPoint("RIGHT", -8, 0)
            r:SetScript("OnClick", function(self) if self.id then search(self.id) end end)
            r:SetScript("OnEnter", function(self)
                if not self.id then return end
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetItemByID(self.id)
                local op = (CU.results[self.id] or {}).op
                if op then
                    local parts = {}
                    if op.main then parts[#parts + 1] = L["Gear guides"] .. " +" .. op.main .. "%" end
                    GameTooltip:AddLine(L["Checked by: "] .. table.concat(parts, " · "), 0.4, 0.86, 0.62)
                end
                GameTooltip:AddLine(L["Click: search in the auction house · Shift+click: link in chat"], 0.6, 0.6, 0.6)
                local alts = CU.All(g.key)
                for k = 2, math.min(6, #alts) do
                    local a = alts[k]
                    GameTooltip:AddDoubleLine(((CU.results[a.id] or {}).n or C_Item.GetItemNameByID(a.id) or "?") .. "  +" .. a.pct .. "%", money(a.price), 0.8, 0.8, 0.8, 1, 1, 1)
                end
                GameTooltip:Show()
            end)
            r:SetScript("OnLeave", function() GameTooltip:Hide() end)
            r.group = g.key
            p.rows[i] = r
        end
        p.foot = K.Text(p, 10, C.dim)
        p.foot:SetPoint("TOPLEFT", 0, -72 - #CU.GROUPS * 26 - 6)
        p.foot:SetPoint("RIGHT", -10, 0)
        p.foot:SetJustifyH("LEFT")
        p.foot:SetWordWrap(true)
        p:SetScript("OnUpdate", function(self, el)
            self.t = (self.t or 0) + el
            if self.t < 1 then return end
            self.t = 0
            local left = CU.ScanLeft()
            local sc = CU.scanning
            if sc and sc.n == 0 and GetTime() - (sc.at or 0) > 90 then
                CU.scanning = nil
                ns.print(L["The server sent no scan data. Another add-on may have scanned less than 15 minutes ago - try again later."])
            end
            self.scan:SetEnabled(CU.CanScan() and true or false)
            local busy = CU.scanning or (CU.pending or 0) > 0
            if busy and not self.spin:IsShown() then self.spin:Show() self.spinAnim:Play()
            elseif not busy and self.spin:IsShown() then self.spinAnim:Stop() self.spin:Hide() end
            local st
            if CU.scanning and CU.scanning.n == 0 then st = L["Waiting for the server..."]
            elseif CU.scanning then st = (L["Reading the scan... %d / %d"]):format(CU.scanning.i, CU.scanning.n)
            elseif not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then st = L["Open the auction house to scan."]
            elseif left > 0 then st = (L["Next full scan possible in %d:%02d"]):format(math.floor(left / 60), left % 60)
            else st = L["Ready to scan."] end
            local pend = (CU.pending or 0) > 0 and ((L[" · checking %d items"]):format(CU.pending)) or ""
            local t = prices()
            local from = t.sharedBy and (" · " .. (L["shared by %s"]):format(t.sharedBy)) or ""
            self.status:SetText(st .. " · " .. (L["%d prices known"]):format(CU.Count()) .. from .. pend)
        end)
    end,
    refresh = function(p)
        local spec = CU.Spec()
        local pifLab = CU.UsesPIF() and CU.PIFLabel()
        p.spec:SetLabel(pifLab and pifLab ~= "?" and ((L["Spec: %s"]):format(pifLab))
            or (spec and ((L["Spec: %s"]):format(L[spec.name])) or L["No weights for this class"]))
        if not p.max:HasFocus() then p.max:SetText(tostring(S().cuMaxGold or 0)) end
        if not p.maxS:HasFocus() then p.maxS:SetText(tostring(S().cuMaxSilver or 0)) end
        p.rich:SetLabel(S().cuRich and ("|cff6fdc6f" .. L["Best regardless of price"] .. "|r") or L["Best value per gold"])
        local best = CU.Best()
        for _, r in ipairs(p.rows) do
            local b = best[r.group]
            r.id = b and b.id
            if b then
                local res = CU.results[b.id] or {}
                local name = res.n or C_Item.GetItemNameByID(b.id) or "..."
                local q = res.q
                local col = q and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q]
                r.item:SetText(col and (col.hex .. name .. "|r") or name)
                r.pct:SetText("+" .. b.pct .. "%")
                r.price:SetText(money(b.price))
                local n = #CU.All(r.group)
                r.more:SetText(n > 1 and ((L["%d options"]):format(n)) or "")
            else
                r.item:SetText("|cff777777" .. L["no upgrade found"] .. "|r")
                r.pct:SetText("") r.price:SetText("") r.more:SetText("")
            end
        end
        p.foot:SetText(CU.UsesPIF() and L["One algorithm everywhere: stat values from the WoW Forever gear guides, per spec and level, with hit cap and weapon speed."]
            or (spec and spec.src == "wowsims") and L["Stat weights: wowsims/forever simulations (MIT). Pawn is used instead if installed."]
            or L["Stat weights: VPS Hub's own values for this spec (the simulator has none). Pawn is used instead if installed."])
    end,
})

-- Button on the auction house window that opens this page
local ahButton
ns.On("AUCTION_HOUSE_SHOW", function()
    if ahButton or not AuctionHouseFrame then return end
    -- side tab on the right edge of the auction house, like the tabs of the guild/communities window
    ahButton = CreateFrame("Button", "VPSHubCheapUpgradesButton", AuctionHouseFrame)
    ahButton:SetSize(40, 40)
    ahButton:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT", 2, -60)
    K.Fill(ahButton, C.panel or { 0.08, 0.08, 0.1 })
    K.Border(ahButton, C.accent or C.line)
    ahButton.icon = ahButton:CreateTexture(nil, "OVERLAY")
    ahButton.icon:SetTexture(ns.MEDIA .. "logo64")
    ahButton.icon:SetSize(32, 32)
    ahButton.icon:SetPoint("CENTER", 0, 0)
    ahButton.hl = ahButton:CreateTexture(nil, "HIGHLIGHT")
    ahButton.hl:SetAllPoints()
    ahButton.hl:SetColorTexture(1, 1, 1, 0.12)
    ahButton:SetScript("OnClick", function() ns.ShowPage("cheapup") end)
    ahButton:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine(L["VPS · Cheap upgrades"])
        GameTooltip:AddLine(L["Best gear upgrade per gold for every slot, from the auction house"], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    ahButton:SetScript("OnLeave", function() GameTooltip:Hide() end)
end)
ns.slash.mejoras = function() ns.ShowPage("cheapup") end
ns.slash.upgrades = ns.slash.mejoras
