-- VPS Hub: cheap upgrades from the auction house (own code; idea inspired by "Cheap Upgrades").
-- Stat weights: wowsims/forever (MIT licence, https://github.com/wowsims/forever) where the simulator has
-- them; healers, mages, warlocks and protection paladins use our own weights (the simulator has none).
-- Full scans retain exact variants; passive and legacy guild prices are base-ID estimates.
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
    local key = (CU.VariantKey and CU.VariantKey(link)) or itemKey(link)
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
local function specMenu(owner)
    local cls = myClass()
    local usePIF = CU.UsesPIF()
    local P = usePIF and pif()
    local field = usePIF and "cuPifSpec" or "cuSpec"
    local current = S()[field] and S()[field][cls]
    local function pick(key)
        S()[field] = S()[field] or {}
        S()[field][cls] = key
        if P then
            if P.Specs.WipeWeights then pcall(P.Specs.WipeWeights, P.Specs) end
            if P.Score.WipeCache then pcall(P.Score.WipeCache) end
        end
        CU.Invalidate()
        ns.RefreshPage("cheapup")
    end
    local items = {{ text = L["Automatic (talents)"], checked = current == nil, fn = function() pick(nil) end }}
    if P then
        local ok, options = pcall(P.Specs.Options, P.Specs)
        for _, option in ipairs(ok and options or {}) do
            local key = option.value
            items[#items + 1] = { text = option.text, checked = key == current, fn = function() pick(key) end }
        end
    else
        for _, spec in ipairs(CU.SPECS[cls] or {}) do
            local key = spec.key
            items[#items + 1] = { text = L[spec.name], checked = key == current, fn = function() pick(key) end }
        end
    end
    K.ShowMenu(owner, items, nil, owner:GetWidth())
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
    local keys = {}
    for key, entry in pairs(t.sharedVariants or {}) do
        if time() - entry.at > 21600 then t.sharedVariants[key] = nil
        else keys[#keys + 1] = key end
    end
    if #keys > 1000 then
        table.sort(keys, function(a, b) return t.sharedVariants[a].at > t.sharedVariants[b].at end)
        for i = 1001, #keys do t.sharedVariants[keys[i]] = nil end
    end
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
-- Variant field positions follow UpgradeBroker 0.1.15 (MIT, muffe).
-- Keep modifications and bonus payload too, but ignore display level and unique auction instances.
function CU.VariantKey(link)
    local payload = link and link:match("item:([%d:%-]+)")
    if not payload or not payload:match("^%d+") then return end
    local f = {}
    for value in (payload .. ":"):gmatch("([^:]*):") do f[#f + 1] = tonumber(value) or 0 end
    f[8], f[9], f[10] = 0, 0, 0
    while #f > 1 and f[#f] == 0 do f[#f] = nil end
    return table.concat(f, ":")
end

local function budget()
    return debugprofilestop() + math.max(0.5, math.min(4, tonumber(S().cuBatchMS) or 2))
end

local reader = CreateFrame("Frame")
reader:Hide()

local function finishReading()
    CU.scanning = nil
    reader:Hide()
    if CU.recalculateAfterScan then
        CU.recalculateAfterScan = nil
        CU.Invalidate()
    end
end

local autoScanToken = 0
local stopped = false
local function auctionVisible()
    return AuctionHouseFrame and AuctionHouseFrame:IsShown()
end

local function startWaiting(recover)
    if not ns.db or CU.scanning then return end
    local sc = { i = 0, n = 0, player = UnitName("player"), items = {}, loads = {}, waiting = {}, kept = 0, unique = 0, variants = 0, ids = {} }
    CU.scanning = sc
    if recover ~= true then prices().scan = time() end
    CU.scanStatus = nil
    sc.pollAt = GetTime() + 2
    reader:Show()
    ns.After(90, function()
        if CU.scanning == sc and sc.n == 0 then
            CU.scanStatus = "No auction data received."
            finishReading()
        end
    end)
end
function CU.Scan()
    if not CU.CanScan() then return false end
    local ok = pcall(C_AuctionHouse.ReplicateItems)
    if ok then stopped = false; startWaiting() end
    return ok
end
ns.On("AUCTION_HOUSE_SHOW", function()
    stopped = false
    autoScanToken = autoScanToken + 1
    local token = autoScanToken
    if S().cuAutoScan == true and CU.CanScan() then
        ns.After(1.5, function()
            if token == autoScanToken and not stopped and auctionVisible() and not CU.Scan() and CU.needsRating then
                CU.Invalidate()
            end
        end)
    elseif CU.needsRating then
        CU.Invalidate()
    end
end)

function CU.ReadLast()
    local ah = C_AuctionHouse
    if CU.scanning or not (AuctionHouseFrame and AuctionHouseFrame:IsShown() and ah and
        ah.GetNumReplicateItems and ah.GetReplicateItemInfo) then return false end
    local n = ah.GetNumReplicateItems() or 0
    if n <= 0 then return false end
    stopped = false
    startWaiting(true)
    CU.scanning.n = n
    reader:Show()
    return true
end
local function readOffer(sc, row, retry)
    local ah = C_AuctionHouse
    local _, _, count, _, _, _, _, _, _, buyout, _, _, _, owner, _, _, id = ah.GetReplicateItemInfo(row)
    if not (buyout and buyout > 0) or owner == sc.player then return end
    if not id then return true end
    if not equippable(id) then return end
    if not sc.ids[id] then
        sc.ids[id], sc.unique = true, sc.unique + 1
    end
    local link = ah.GetReplicateItemLink and ah.GetReplicateItemLink(row)
    local key = CU.VariantKey(link)
    if not key then
        if not retry and C_Item.RequestLoadItemDataByID and not sc.loads[id] then
            sc.loads[id] = true
            pcall(C_Item.RequestLoadItemDataByID, id)
        end
        return true
    end
    local price = math.floor(buyout / math.max(1, count or 1))
    local old = sc.items[key]
    if not old or buyout < old.buyout then
        sc.items[key] = { id = id, link = link, price = price, buyout = buyout, count = count or 1 }
        if not old then sc.variants = sc.variants + 1 end
        sc.shareKeys = sc.shareKeys or {}
        if not old and #sc.shareKeys < 120 then sc.shareKeys[#sc.shareKeys + 1] = key end
    end
    sc.kept = sc.kept + 1
end
reader:SetScript("OnUpdate", function(self)
    local sc = CU.scanning
    if not sc then self:Hide() return end
    if not auctionVisible() then CU.Stop("Auction scan stopped when the window closed.") return end
    local now = GetTime()
    if sc.nextPass and now < sc.nextPass then return end
    local ah = C_AuctionHouse
    if sc.n == 0 then
        if now < sc.pollAt then return end
        sc.pollAt = now + 1
        local count = ah.GetNumReplicateItems() or 0
        if count <= 0 then return end
        sc.n = count
    end
    local count = ah.GetNumReplicateItems() or 0
    if count ~= sc.n then
        if count > sc.n then sc.n = count return end
        CU.scanStatus = "Auction data became unavailable."
        finishReading()
        return
    end
    local stop = budget()
    while sc.i < sc.n and debugprofilestop() < stop do
        if readOffer(sc, sc.i) then sc.waiting[#sc.waiting + 1] = sc.i end
        sc.i = sc.i + 1
    end
    if sc.i < sc.n then return end
    sc.deadline = sc.deadline or (now + 15)
    sc.lateIndex = sc.lateIndex or 1
    while sc.lateIndex <= #sc.waiting and now < sc.deadline and debugprofilestop() < stop do
        local row = sc.waiting[sc.lateIndex]
        if readOffer(sc, row, true) then sc.unresolved = sc.unresolved or {} sc.unresolved[#sc.unresolved + 1] = row end
        sc.lateIndex = sc.lateIndex + 1
    end
    if now < sc.deadline and sc.lateIndex <= #sc.waiting then return end
    if now < sc.deadline and sc.unresolved then
        sc.waiting, sc.unresolved, sc.lateIndex, sc.nextPass = sc.unresolved, nil, 1, now + 1
        return
    end
    local t = prices()
    -- Publish atomically. Retain the old snapshot on interruption or an unresolved replicate read.
    if sc.lateIndex > #sc.waiting and not sc.unresolved then
        CU.partial = nil
        t.snapshot = { at = time(), items = sc.items, offers = sc.n, eligible = sc.kept, unique = sc.unique, shareKeys = sc.shareKeys }
        for _, entry in pairs(sc.items) do note(t, entry.id, entry.price) end
        CU.Invalidate()
        ns.After(0, CU.Share)
    else
        local valid = t.snapshot and time() - t.snapshot.at <= 86400
        if not valid and next(sc.items) then
            CU.partial = { at = time(), items = sc.items, offers = sc.n, eligible = sc.kept, unique = sc.unique, partial = true }
            CU.Invalidate()
            CU.scanStatus = "Partial scan: showing recovered offers."
        else
            CU.scanStatus = "Auction scan incomplete. Previous results kept."
        end
        ns.print(L[CU.scanStatus])
    end
    finishReading()
    ns.RefreshPage("cheapup")
end)
ns.On("REPLICATE_ITEM_LIST_UPDATE", function()
    local sc = CU.scanning
    if not sc then return end
    if sc.n > 0 then return end
    local n = C_AuctionHouse.GetNumReplicateItems() or 0
    if n > 0 then sc.n = n reader:Show() end
end)
ns.On("AUCTION_HOUSE_CLOSED", function()
    CU.Stop("Auction scan stopped when the window closed.")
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
            if #parts >= 400 then flush() end
        end
    end
    flush()
    local snapshot = t.snapshot
    if snapshot and time() - snapshot.at < 21600 then
        local batch = {}
        local function sendVariants()
            if #batch > 0 then
                Comm.SendEx({ ch = "GUILD", bulk = true }, "VPSAH2", tostring(snapshot.at), table.concat(batch, ","))
                batch = {}
            end
        end
        for _, key in ipairs(snapshot.shareKeys or {}) do
            local item = snapshot.items[key]
            if item then
                local payload = itemKey(item.link)
                if #payload <= 150 then batch[#batch + 1] = payload .. "=" .. enc(item.buyout) end
                if #batch >= 25 then sendVariants() end
            end
        end
        sendVariants()
    end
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
    end
    return n
end
if ns.Comm and ns.Comm.On then
    ns.Comm.On("VPSAH2", function(sender, channel, ts, data)
        if channel ~= "GUILD" then return end
        if (ns.isMe and ns.isMe(sender)) or type(data) ~= "string" or #data > 4100 then return end
        ts = tonumber(ts)
        if not ts or ts > time() + 60 or ts < time() - 21600 then return end
        local t = prices()
        t.sharedVariants = t.sharedVariants or {}
        local n = 0
        for payload, encoded in data:gmatch("([%d:%-]+)=(%w+)") do
            n = n + 1
            if n > 25 then break end
            local link = "item:" .. payload
            local key, amount = CU.VariantKey(link), tonumber(encoded, 36)
            local id = tonumber(payload:match("^%d+"))
            if key and id and #payload <= 150 and amount and amount > 0 and amount < 1e10 then
                local old = t.sharedVariants[key]
                if not old or ts > old.at or (ts == old.at and amount < old.buyout) then
                    t.sharedVariants[key] = { id = id, link = link, buyout = amount, at = ts, shared = true }
                end
            end
        end
        ns.Debounce("cheapup-shared", 1, function()
            CU.Prune()
            if not t.snapshot or time() - t.snapshot.at > 86400 then CU.Invalidate() end
        end)
    end)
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
    { key = "shoulder", name = "Shoulder", locs = { INVTYPE_SHOULDER = 1 } }, { key = "back", name = "Back slot", locs = { INVTYPE_CLOAK = 1 } },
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
CU.results = {}    -- variant key -> rating and exact offer
local queue, qpos, waiting, counts = {}, 1, {}, {}
local staged, waitingIndex = {}, 1
function CU.Stop(status)
    local busy = CU.scanning or (CU.pending or 0) > 0
    stopped = true
    autoScanToken = autoScanToken + 1
    CU.scanning, CU.recalculateAfterScan, CU.itemReady = nil, nil, nil
    reader:Hide()
    CU.worker:Hide()
    staged, queue, waiting, qpos, waitingIndex = {}, {}, {}, 1, 1
    CU.pending = 0
    if busy then
        CU.needsRating = true
        CU.scanStatus = status or "Scan and rating stopped."
        ns.RefreshPage("cheapup")
    end
end
function CU.Invalidate()
    if stopped or not auctionVisible() then CU.needsRating = true return end
    CU.needsRating = nil
    if CU.scanning then CU.recalculateAfterScan = true return end
    pifCtx = nil
    wipe(goodScore)
    staged, CU.itemReady = {}, nil
    queue, qpos, waitingIndex = {}, 1, 1
    waiting, counts = {}, {}
    local t = prices()
    if S().cuOrder == nil and S().cuRich then S().cuOrder = 2 end
    local snapshot = t.snapshot
    if not snapshot or time() - snapshot.at > 86400 then snapshot = CU.partial end
    local source = snapshot and snapshot.items or t.sharedVariants
    for key, entry in pairs(source or {}) do
        if not entry.shared or time() - entry.at <= 21600 then
            queue[#queue + 1] = { key = key, entry = entry, at = entry.at or snapshot.at }
        end
    end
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
        if mhLoc == "INVTYPE_2HWEAPON" then return nil end
        return { OH_SLOT }
    end
    return slots   -- rings / trinkets: the weaker of the two is chosen below
end
-- Compare one candidate with what is worn, using one scorer (fn) for both sides.
-- Returns pct, gain | "wait" (something not loaded / a worn item scored 0) | nil (not an upgrade)
local function compareWith(fn, link, slots)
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
    local old
    if #slots == 2 and slots[1] ~= MH_SLOT then
        local a = worn(slots[1])
        local b = worn(slots[2])
        if a == nil or b == nil then return "wait" end
        old = math.min(a, b)
    else
        old = 0
        for _, sl in ipairs(slots) do
            local v = worn(sl)
            if v == nil then return "wait" end
            old = old + v
        end
    end
    local gain = new - old
    if gain <= 0 then return nil end
    local pct = old > 0 and gain / old * 100 or 100
    return pct, gain, old, new
end
function CU.Compare(link, loc)
    local slots = againstSlots(loc)
    if not slots then return nil end
    local main = CU.UsesPIF() and CU.PIFScore or CU.Score
    local pct, gain, old, new = compareWith(main, link, slots)
    if pct == "wait" or not pct then return pct end
    return pct, gain, old, new
end

local function evaluate(entry, at)
    local link = entry.link
    local name, fullLink, quality, _, minLevel, _, _, _, loc, icon = C_Item.GetItemInfo(link)
    if entry.shared and fullLink and CU.VariantKey(fullLink) == CU.VariantKey(link) then link = fullLink end
    if not name or not loc or loc == "" then return "pending" end
    local level = UnitLevel("player") or 60
    if (minLevel or 0) > level + (S().cuFuture or 0) then return "level" end
    local UP = ns.Upgrade
    if UP.ClassLocked(link) then return "class" end
    if (minLevel or 0) <= level and UP.Unlearned(link) then return "skill" end
    if not UP.CanWearFor(link, myClass(), math.max(level, minLevel or 0)) then return "equipment" end
    if not GROUP_OF[loc] then return "equipment" end
    if C_Item.GetItemUniqueness then
        local ok, unique = pcall(C_Item.GetItemUniqueness, link)
        if ok and unique then
            for slot = 1, 18 do
                if GetInventoryItemID("player", slot) == entry.id then return "unique" end
            end
        end
    end
    local pct, gain, old, new = CU.Compare(link, loc)
    if pct == "wait" then return "pending" end
    if not pct then return "score" end
    if pct < (S().cuMinimum or 0) then return "threshold" end
    return "upgrade", { link = link, id = entry.id, pct = pct, gain = gain, group = GROUP_OF[loc],
        n = name, q = quality, level = minLevel or 0, icon = icon, price = entry.buyout,
        old = old, new = new, shared = entry.shared, at = at, value = gain * 10000 / entry.buyout }
end

local function requested(job)
    if not job.untilAt then
        job.untilAt = GetTime() + 20
        if C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, job.entry.id) end
    end
    job.retry = GetTime() + 1
    waiting[#waiting + 1] = job
end
ns.On("GET_ITEM_INFO_RECEIVED", function(id)
    -- Poll at most once per second as a fallback for clients that omit this event.
    CU.itemReady = CU.itemReady or {}
    if CU.pending and CU.pending > 0 and id then CU.itemReady[id] = true end
end)
CU.worker:SetScript("OnUpdate", function(self)
    if not auctionVisible() then CU.Stop("Auction scan stopped when the window closed.") return end
    if CU.scanning or InCombatLockdown() then return end
    local stop = budget()
    local now = GetTime()
    local function rate(job)
        local reason, result = evaluate(job.entry, job.at)
        if reason == "pending" and (not job.untilAt or now < job.untilAt) then requested(job) return end
        counts[reason] = (counts[reason] or 0) + 1
        if result then staged[job.key] = result end
    end
    while qpos <= #queue and debugprofilestop() < stop do
        rate(queue[qpos])
        qpos = qpos + 1
    end
    if waitingIndex > #waiting or not waiting[waitingIndex] then waitingIndex = 1 end
    local retries = 0
    while #waiting > 0 and retries < 40 and debugprofilestop() < stop do
        local job = waiting[waitingIndex]
        if not job then waitingIndex = 1 break end
        if job.retry <= now or (CU.itemReady and CU.itemReady[job.entry.id]) then
            waiting[waitingIndex] = waiting[#waiting]
            waiting[#waiting] = nil
            if CU.itemReady then CU.itemReady[job.entry.id] = nil end
            rate(job)
        end
        waitingIndex = waitingIndex + 1
        retries = retries + 1
    end
    CU.pending = math.max(0, #queue - qpos + 1) + #waiting
    if CU.pending == 0 then
        self:Hide()
        queue, qpos, waitingIndex, CU.itemReady = {}, 1, 1, nil
        CU.results, staged = staged, {}
        ns.RefreshPage("cheapup")
    end
end)

local function cap()
    return (tonumber(S().cuMaxGold) or 0) * 10000 + (tonumber(S().cuMaxSilver) or 0) * 100
end
local orders = { "Value per gold", "Absolute improvement", "Lowest price", "Percent per gold", "Required level" }
function CU.All(group)
    local out, maxPrice, order = {}, cap(), S().cuOrder or 1
    for _, r in pairs(CU.results) do
        if r.group == group and time() - r.at <= (r.shared and 21600 or 86400) and (maxPrice <= 0 or r.price <= maxPrice) then out[#out + 1] = r end
    end
    local function rank(r)
        if order == 2 then return r.gain end
        if order == 3 then return -r.price end
        if order == 4 then return r.pct / r.price end
        if order == 5 then return -r.level end
        return r.value
    end
    table.sort(out, function(a, b)
        local ra, rb = rank(a), rank(b)
        if ra ~= rb then return ra > rb end
        if a.price ~= b.price then return a.price < b.price end
        return a.link < b.link
    end)
    return out
end

for _, ev in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "CHARACTER_POINTS_CHANGED" }) do
    ns.On(ev, function() if ns.db then CU.Invalidate() end end)
end
ns.Listen("LOGIN", function()
    ns.After(8, function() CU.Prune() CU.Invalidate() end)
end)

------------------------------------------------------------------------
-- Page
------------------------------------------------------------------------
local function money(c) return ns.Market and ns.Market.Format and ns.Market.Format(c) or GetCoinTextureString(c) end
local pendingSearch
local function selectExact()
    local query = pendingSearch
    if not query then return end
    local ah = C_AuctionHouse
    if GetTime() > query.deadline then pendingSearch = nil return end
    if not (AuctionHouseFrame and AuctionHouseFrame:IsShown() and AuctionHouseFrame.SelectBrowseResult and ah.GetBrowseResults) then return end
    for _, offer in ipairs(ah.GetBrowseResults() or {}) do
        if offer.itemLink and CU.VariantKey(offer.itemLink) == query.key then
            pendingSearch = nil
            pcall(AuctionHouseFrame.SelectBrowseResult, AuctionHouseFrame, offer)
            return
        end
    end
end
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", selectExact)
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_ADDED", selectExact)
ns.On("AUCTION_HOUSE_CLOSED", function() pendingSearch = nil end)

local function search(result)
    if IsShiftKeyDown() then
        if ChatEdit_InsertLink then ChatEdit_InsertLink(result.link) end
        return
    end
    local ah = C_AuctionHouse
    if AuctionHouseFrame and AuctionHouseFrame:IsShown() and ah and ah.SendBrowseQuery then
        -- Forever browse accepts a localized name. The tooltip retains the exact link for verification.
        local ok = pcall(ah.SendBrowseQuery, { searchString = '"' .. result.n .. '"', sorts = {}, filters = {}, itemClassFilters = {} })
        if ok then
            pendingSearch = { key = CU.VariantKey(result.link), deadline = GetTime() + 3 }
            return
        end
    end
    ns.print((L["Open the auction house and search for: %s"]):format(result.n))
end

-- Only explicit clicks may request a quote or place a buyout.
local BUY_POPUP = "VPSHUB_CHEAP_UPGRADE_BUY"
local quoteRequest
local function canBuy()
    local ah = C_AuctionHouse
    return AuctionHouseFrame and AuctionHouseFrame:IsShown() and ah and
        ah.SendBrowseQuery and ah.GetBrowseResults and ah.SendSearchQuery and
        ah.GetNumItemSearchResults and ah.GetItemSearchResultInfo and ah.PlaceBid and
        StaticPopup_Show and StaticPopupDialogs and not InCombatLockdown()
end
local function matchingAuction(info, variant)
    return info and info.auctionID and info.auctionID > 0 and info.buyoutAmount and info.buyoutAmount > 0
        and not (info.containsOwnerItem or info.containsAccountItem)
        and CU.VariantKey(info.itemLink) == variant
end
local function findAuction(key, variant, id)
    local ah, best = C_AuctionHouse
    for i = 1, ah.GetNumItemSearchResults(key) do
        local info = ah.GetItemSearchResultInfo(key, i)
        if matchingAuction(info, variant) and (not id or info.auctionID == id)
            and (not best or info.buyoutAmount < best.buyoutAmount) then
            best = info
        end
    end
    return best
end
local function confirmBuy(_, offer)
    if not offer or not canBuy() or GetTime() > offer.deadline then
        ns.print(L["Auction quote expired. Search again."])
        return
    end
    local current = findAuction(offer.key, offer.variant, offer.id)
    local max = cap()
    if not current or current.buyoutAmount ~= offer.price or (max > 0 and offer.price > max) then
        ns.print(L["Auction changed. Search again before buying."])
        return
    end
    if GetMoney and GetMoney() < offer.price then
        ns.print(L["Not enough money."])
        return
    end
    local ok = pcall(C_AuctionHouse.PlaceBid, offer.id, offer.price)
    if not ok then ns.print(L["WoW rejected the purchase request."]) end
end
if StaticPopupDialogs then
    StaticPopupDialogs[BUY_POPUP] = {
        text = L["Buy %s for %s?"], button1 = L["Buy"], button2 = CANCEL or L["Cancel"],
        OnAccept = confirmBuy, timeout = 20, whileDead = false, hideOnEscape = true,
    }
end

local function quoteBrowse()
    local req = quoteRequest
    if not req or req.key or not canBuy() then return end
    local ah = C_AuctionHouse
    for _, offer in ipairs(ah.GetBrowseResults() or {}) do
        local key = offer.itemKey
        if key and key.itemID == req.itemID and
            ((offer.itemLink and CU.VariantKey(offer.itemLink) == req.variant)
                or (not offer.itemLink and (key.itemSuffix or 0) == req.suffix)) then
            req.key = key
            if not pcall(ah.SendSearchQuery, key, {}, true) then quoteRequest = nil ns.print(L["Could not search for this auction."]) end
            return
        end
    end
end
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", quoteBrowse)
ns.On("AUCTION_HOUSE_BROWSE_RESULTS_ADDED", quoteBrowse)
ns.On("ITEM_SEARCH_RESULTS_UPDATED", function(key)
    local req = quoteRequest
    if not (req and req.key and key and canBuy()) then return end
    for _, field in ipairs({ "itemID", "itemLevel", "itemSuffix", "battlePetSpeciesID" }) do
        if (key[field] or 0) ~= (req.key[field] or 0) then return end
    end
    local offer = findAuction(req.key, req.variant)
    if not offer then return end
    quoteRequest = nil
    local max = cap()
    if max > 0 and offer.buyoutAmount > max then ns.print(L["Current auction price exceeds your budget."]) return end
    StaticPopup_Show(BUY_POPUP, offer.itemLink, money(offer.buyoutAmount), {
        key = req.key, variant = req.variant, id = offer.auctionID,
        price = offer.buyoutAmount, deadline = GetTime() + 20,
    })
end)
ns.On("AUCTION_HOUSE_CLOSED", function()
    quoteRequest = nil
    if StaticPopup_Hide then StaticPopup_Hide(BUY_POPUP) end
end)
local function requestBuy(result)
    if not canBuy() then return end
    if StaticPopup_Hide then StaticPopup_Hide(BUY_POPUP) end
    local variant = CU.VariantKey(result.link)
    if not variant then return end
    pendingSearch = nil
    local payload = itemKey(result.link)
    local fields = {}
    for value in (payload .. ":"):gmatch("([^:]*):") do fields[#fields + 1] = tonumber(value) or 0 end
    local req = { variant = variant, itemID = result.id, suffix = fields[7] or 0 }
    quoteRequest = req
    local ok = pcall(C_AuctionHouse.SendBrowseQuery, {
        searchString = '"' .. result.n .. '"', sorts = {}, filters = {}, itemClassFilters = {},
    })
    if not ok then quoteRequest = nil ns.print(L["Could not search for this auction."]) return end
    ns.print(L["Checking the current auction price..."])
    ns.After(8, function()
        if quoteRequest ~= req then return end
        quoteRequest = nil
        ns.print(L["No current auction found for this exact variant."])
    end)
end

local reasons = {
    pending = "Item data pending", level = "Required level", class = "Class restriction",
    skill = "Weapon or armor proficiency", equipment = "Equipment restriction", unique = "Unique-equipped item",
    score = "No positive gain", threshold = "Minimum gain", upgrade = "Recommended", price = "Over budget",
}
local function option(parent, field, values, names, width, x, recalc)
    local button = K.Button(parent, "", width, 24, "ghost", function()
        local index = 1
        for i, value in ipairs(values) do if S()[field] == value then index = i break end end
        S()[field] = values[index % #values + 1]
        if recalc then CU.Invalidate() end
        ns.RefreshPage("cheapup")
    end)
    button:SetPoint("TOPLEFT", x, -62)
    function button:RefreshLabel()
        local index = 1
        for i, value in ipairs(values) do if S()[field] == value then index = i break end end
        self:SetLabel(L[names[index]])
    end
    return button
end

local function renderResults(p)
    local n, rowWidth = 0, math.max(1, p.scroll:GetWidth() - 3)
    p.content:SetWidth(rowWidth)
    local function row(group, result, title, child, expandable)
        n = n + 1
        local r = p.rows[n]
        if not r then
            r = CreateFrame("Button", nil, p.content)
            r:SetHeight(26)
            K.Fill(r, C.panel)
            r.icon = r:CreateTexture(nil, "ARTWORK")
            r.icon:SetSize(20, 20)
            r.label = K.Text(r, 12, C.text)
            r.label:SetJustifyH("LEFT")
            r.label:SetWordWrap(false)
            r.detail = K.Text(r, 11, C.mint)
            r.buy = K.Button(r, L["Buy"], 72, 22, "ghost", function()
                if r.result then requestBuy(r.result) end
            end)
            r.buy:SetPoint("RIGHT", -6, 0)
            r.detail:SetPoint("RIGHT", r.buy, "LEFT", -8, 0)
            r.label:SetPoint("RIGHT", r.detail, "LEFT", -10, 0)
            r:SetScript("OnClick", function(self)
                if self.heading and not IsShiftKeyDown() then
                    p.expanded[self.group] = not p.expanded[self.group]
                    renderResults(p)
                elseif self.result then search(self.result) end
            end)
            r:SetScript("OnEnter", function(self)
                local item = self.result
                if not item then return end
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetHyperlink(item.link)
                GameTooltip:AddLine((L["Gain per gold: %.2f"]):format(item.value))
                GameTooltip:AddLine(L[item.shared and "Guild price estimate" or "Seen in last scan; availability may change"])
                GameTooltip:AddLine(date("%d/%m %H:%M", item.at))
                GameTooltip:AddLine(L["Shift+click: link in chat"])
                GameTooltip:Show()
                if GameTooltip_ShowCompareItem then GameTooltip_ShowCompareItem(GameTooltip) end
            end)
            r:SetScript("OnLeave", function() GameTooltip:Hide() end)
            p.rows[n] = r
        end
        r:ClearAllPoints()
        r:SetPoint("TOPLEFT", 0, -(n - 1) * 28)
        r:SetWidth(rowWidth)
        r.group, r.result, r.heading = group, result, expandable
        r.buy:SetShown(result ~= nil)
        r.buy:SetEnabled(not not canBuy())
        r.icon:SetPoint("LEFT", child and 24 or 8, 0)
        r.icon:SetTexture(result and result.icon)
        r.icon:SetShown(result ~= nil)
        r.label:SetPoint("LEFT", result and (child and 51 or 35) or 8, 0)
        local col = result and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[result.q]
        local name = result and ((col and col.hex or "") .. result.n .. (col and "|r" or ""))
        r.label:SetText(title and (name and title .. "  " .. name or title) or name)
        local required
        if result then
            local gap = result.level - (UnitLevel("player") or 60)
            required = gap > 0 and (L["Level %d (+%d)"]):format(result.level, gap)
                or (L["Level %s"]):format(result.level)
        end
        r.detail:SetText(result and string.format("+%.2f%%  |  %s%s  |  %s", result.pct,
            result.shared and "~" or "", money(result.price), required) or "")
        r:Show()
    end
    for _, g in ipairs(CU.GROUPS) do
        local alternatives = CU.All(g.key)
        local count = #alternatives
        local title = L[g.name]
        if count > 1 then title = (p.expanded[g.key] and "- " or "+ ") .. title .. " (" .. count .. ")" end
        row(g.key, alternatives[1], title, false, count > 1)
        if count > 1 and p.expanded[g.key] then
            local limit = S().cuLimit or 3
            for index = 1, limit == 0 and count or math.min(count, limit) do
                row(g.key, alternatives[index], nil, true)
            end
        end
    end
    for i = n + 1, #p.rows do p.rows[i]:Hide() end
    p.content:SetHeight(math.max(1, n * 28))
    p.scroll:SetVerticalScroll(math.min(p.scroll:GetVerticalScroll(), p.scroll:GetVerticalScrollRange()))
end

function CU.Diagnose(link)
    if not link or not CU.VariantKey(link) then
        local snapshot = CU.partial or prices().snapshot
        if snapshot then ns.print((L["Offers: %d | Equipment offers: %d | Base items: %d"]):format(snapshot.offers, snapshot.eligible, snapshot.unique or 0)) end
        local parts = {}
        for reason, n in pairs(counts) do parts[#parts + 1] = L[reasons[reason]] .. "=" .. n end
        table.sort(parts)
        ns.print(table.concat(parts, " | ") .. " | " .. L["Pending"] .. "=" .. (CU.pending or 0))
        return
    end
    local snapshot = CU.partial or prices().snapshot
    local key = CU.VariantKey(link)
    local entry = snapshot and time() - snapshot.at <= 86400 and snapshot.items[key]
    if not entry then
        local shared = prices().sharedVariants
        entry = shared and shared[key]
        if not entry or time() - entry.at > 21600 then
            local id = tonumber(link:match("item:(%d+)"))
            local estimate, age = CU.PriceAge(id)
            ns.print(L["No recent price for this exact variant."])
            if estimate then ns.print((L["Base ID estimate: %s (%d days)"]):format(money(estimate), age)) end
            return
        end
    end
    local reason, r = evaluate(entry)
    if r and cap() > 0 and r.price > cap() then reason = "price" end
    ns.print(link .. " | " .. L[reasons[reason]] .. " | " .. money(entry.buyout))
    local spec = CU.UsesPIF() and CU.PIFLabel() or (CU.Spec() and L[CU.Spec().name])
    local _, _, _, _, required = C_Item.GetItemInfo(entry.link)
    if required then ns.print((L["Level %s"]):format(required) .. (spec and (" | " .. spec) or "")) end
    if r then ns.print(string.format("%.2f -> %.2f (+%.2f%%)", r.old, r.new, r.pct)) end
end
ns.slash.upgradediag = function(arg)
    local ms = arg and tonumber(arg:match("^ms%s+(%S+)$"))
    if ms then
        S().cuBatchMS = math.max(0.5, math.min(4, ms))
        ns.print((L["Auction batch budget: %.1f ms"]):format(S().cuBatchMS))
        return
    end
    CU.Diagnose(arg)
end

ns.RegisterPage({
    key = "cheapup", title = "Cheap Upgrades", order = 4.998,
    sub = "Best gear upgrade per gold for every slot, from the auction house",
    build = function(p)
        p.spec = K.Button(p, "", 230, 24, "ghost", specMenu)
        p.spec.isDropdown = true
        p.spec:SetScript("OnMouseDown", nil)
        p.spec:SetScript("OnMouseUp", nil)
        p.spec.label:ClearAllPoints()
        p.spec.label:SetPoint("LEFT", 10, 0)
        p.spec.label:SetPoint("RIGHT", -20, 0)
        p.spec.label:SetJustifyH("LEFT")
        p.spec.arrow = K.Text(p.spec, 10, C.muted)
        p.spec.arrow:SetPoint("RIGHT", -8, 0)
        p.spec.arrow:SetText("v")
        p.spec:SetPoint("TOPLEFT", 0, 0)
        local label = K.Text(p, 11, C.muted)
        label:SetPoint("LEFT", p.spec, "RIGHT", 12, 0)
        label:SetText(L["Max. price (0 = no limit)"])
        p.max = K.Input(p, 52, "0", function(t)
            S().cuMaxGold = math.max(0, math.floor(tonumber(t) or 0))
            ns.RefreshPage("cheapup")
        end)
        p.max:SetPoint("LEFT", label, "RIGHT", 8, 0)
        local gold = K.Text(p, 11, C.amber)
        gold:SetPoint("LEFT", p.max, "RIGHT", 4, 0)
        gold:SetText(L["gold"])
        p.maxS = K.Input(p, 42, "0", function(t)
            S().cuMaxSilver = math.max(0, math.min(99, math.floor(tonumber(t) or 0)))
            ns.RefreshPage("cheapup")
        end)
        p.maxS:SetPoint("LEFT", gold, "RIGHT", 8, 0)
        local silver = K.Text(p, 11, C.muted)
        silver:SetPoint("LEFT", p.maxS, "RIGHT", 4, 0)
        silver:SetText(L["silver"])
        p.scan = K.Button(p, L["Scan auction house"], 190, 24, "primary", function()
            if CU.scanning or (CU.pending or 0) > 0 then CU.Stop() else CU.Scan() end
            p:UpdateStatus()
        end)
        p.scan:SetPoint("TOPLEFT", 0, -31)
        p.recalc = K.Button(p, L["Update suggestions"], 165, 24, "ghost", function()
            CU.Prune()
            if not auctionVisible() or CU.scanning or (CU.pending or 0) > 0 then return end
            stopped = false
            CU.scanStatus = nil
            local snapshot = prices().snapshot
            local haveSnapshot = snapshot and time() - snapshot.at <= 86400
            if haveSnapshot or not CU.ReadLast() then
                CU.Invalidate()
                if CU.pending == 0 then
                    CU.scanStatus = AuctionHouseFrame and AuctionHouseFrame:IsShown()
                        and "No auction data received." or "Open the auction house to scan."
                    ns.print(L[CU.scanStatus])
                end
            end
            ns.RefreshPage("cheapup")
        end)
        p.recalc:SetPoint("LEFT", p.scan, "RIGHT", 8, 0)
        local progress = CreateFrame("StatusBar", nil, p)
        progress:SetPoint("TOPLEFT", p.recalc, "TOPRIGHT", 12, 0)
        progress:SetPoint("TOPRIGHT", p, "TOPRIGHT", -6, -31)
        progress:SetHeight(24)
        progress:SetStatusBarTexture("Interface\\Buttons\\WHITE8x8")
        progress:SetStatusBarColor(C.mint[1], C.mint[2], C.mint[3], 0.60)
        progress:SetMinMaxValues(0, 1)
        K.Fill(progress, C.panel)
        K.Border(progress, C.line)
        progress.label = K.Text(progress, 11, C.text, "CENTER")
        progress.label:SetPoint("LEFT", 6, 0)
        progress.label:SetPoint("RIGHT", -6, 0)
        progress:Hide()
        p.progress = progress
        p.options = {
            option(p, "cuOrder", {1, 2, 3, 4, 5}, orders, 153, 0),
            option(p, "cuMinimum", {0, 1, 2, 5, 10}, {"Any gain", "Gain: 1%", "Gain: 2%", "Gain: 5%", "Gain: 10%"}, 92, 161, true),
            option(p, "cuFuture", {0, 1, 2, 3, 5}, {"Current level", "Next 1 level", "Next 2 levels", "Next 3 levels", "Next 5 levels"}, 122, 261, true),
            option(p, "cuLimit", {3, 5, 10, 0}, {"3 per slot", "5 per slot", "10 per slot", "All per slot"}, 96, 391),
        }
        p.status = K.Text(p, 11, C.dim)
        p.status:SetPoint("TOPLEFT", 0, -93)
        p.status:SetPoint("RIGHT", -6, 0)
        p.status:SetJustifyH("LEFT")
        p.metrics = K.Text(p, 11, C.dim)
        p.metrics:SetPoint("TOPLEFT", 0, -112)
        p.metrics:SetPoint("RIGHT", -6, 0)
        p.metrics:SetJustifyH("LEFT")
        p.scroll = CreateFrame("ScrollFrame", nil, p)
        p.scroll:SetPoint("TOPLEFT", 0, -133)
        p.scroll:SetPoint("BOTTOMRIGHT", -2, 2)
        p.content = CreateFrame("Frame", nil, p.scroll)
        p.content:SetSize(1, 1)
        p.scroll:SetScrollChild(p.content)
        p.scroll:EnableMouseWheel(true)
        p.scroll:SetScript("OnMouseWheel", function(self, delta)
            self:SetVerticalScroll(math.max(0, math.min(self:GetVerticalScrollRange(), self:GetVerticalScroll() - delta * 56)))
        end)
        p.rows, p.expanded = {}, {}
        p.scroll:SetScript("OnSizeChanged", function() renderResults(p) end)
        function p:UpdateStatus()
            local buying = not not canBuy()
            if self.canBuy ~= buying then
                self.canBuy = buying
                for _, row in ipairs(self.rows) do row.buy:SetEnabled(buying) end
            end
            local sc, left = CU.scanning, CU.ScanLeft()
            local busy = sc ~= nil or (CU.pending or 0) > 0
            self.scan:SetLabel(L[busy and "Stop" or "Scan auction house"])
            self.scan:SetEnabled(busy or not not CU.CanScan())
            self.recalc:SetEnabled(not busy and not not auctionVisible())
            local status = L["Ready to scan."]
            if sc then
                status = sc.n == 0 and L["Waiting for the server..."] or (L["Reading the scan... %d / %d"]):format(sc.i, sc.n)
            elseif left > 0 then
                status = (L["Next full scan possible in %d:%02d"]):format(math.floor(left / 60), left % 60)
            elseif not (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
                status = L["Open the auction house to scan."]
            end
            if not sc and CU.scanStatus and status ~= L[CU.scanStatus] then status = L[CU.scanStatus] .. " | " .. status end
            self.status:SetText(status)
            local snapshot = CU.partial or prices().snapshot
            local rated, upgrades, variants = 0, 0, 0
            for reason, n in pairs(counts) do
                variants = variants + n
                if reason == "score" or reason == "threshold" or reason == "upgrade" then rated = rated + n end
            end
            local pending = CU.pending or 0
            local progressText, fraction
            if sc then
                if sc.n == 0 then
                    progressText, fraction = L["Waiting for the server..."], 0
                elseif sc.i < sc.n then
                    sc.highWater = math.max(sc.highWater or 0, sc.i / sc.n * 0.94)
                    fraction = sc.highWater
                    progressText = (L["Reading offers: %d%%"]):format(math.floor(sc.i / sc.n * 100))
                else
                    progressText, fraction = L["Waiting for item links..."], 0.95
                end
            elseif pending > 0 then
                local ratedFraction = variants / (variants + pending)
                fraction = 0.95 + 0.05 * ratedFraction
                progressText = (L["Rating equipment: %d%%"]):format(math.floor(ratedFraction * 100))
            end
            self.progress:SetShown(progressText ~= nil)
            if progressText then
                self.progress:SetValue(fraction)
                self.progress.label:SetText(progressText)
            end
            local maxPrice = cap()
            for _, r in pairs(CU.results) do if maxPrice <= 0 or r.price <= maxPrice then upgrades = upgrades + 1 end end
            self.metrics:SetText((L["Rated: %d | Variants: %d | Pending: %d | Upgrades: %d | Scan: %s"]):format(
                rated, sc and sc.variants or (variants + (CU.pending or 0)), (CU.pending or 0) + (sc and #sc.waiting or 0), upgrades, snapshot and ((snapshot.partial and "~" or "") .. date("%d/%m %H:%M", snapshot.at)) or "-"))
        end
        p:SetScript("OnHide", function()
            if CU.scanning or (CU.pending or 0) > 0 then CU.Stop() end
        end)
        p:SetScript("OnUpdate", function(self, elapsed)
            self.tick = (self.tick or 0) + elapsed
            if self.tick < 1 then return end
            self.tick = 0
            self:UpdateStatus()
        end)
    end,
    refresh = function(p)
        local spec = CU.Spec()
        local label = (CU.UsesPIF() and CU.PIFLabel()) or (spec and L[spec.name]) or L["No weights for this class"]
        p.spec:SetLabel((L["Spec: %s"]):format(label))
        if not p.max:HasFocus() then p.max:SetText(tostring(S().cuMaxGold or 0)) end
        if not p.maxS:HasFocus() then p.maxS:SetText(tostring(S().cuMaxSilver or 0)) end
        for _, button in ipairs(p.options) do button:RefreshLabel() end
        p:UpdateStatus()
        renderResults(p)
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
        GameTooltip:AddLine(L["Cheap Upgrades"])
        GameTooltip:AddLine(L["Best gear upgrade per gold for every slot, from the auction house"], 1, 1, 1, true)
        GameTooltip:Show()
    end)
    ahButton:SetScript("OnLeave", function() GameTooltip:Hide() end)
end)
ns.slash.mejoras = function() ns.ShowPage("cheapup") end
ns.slash.upgrades = ns.slash.mejoras
