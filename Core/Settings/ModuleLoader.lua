-- Modified by Messihas and Momon for VPS Hub on 2026-11-30; see CHANGES.md. Upstream: OASIS 0.6.715.
-- Modified for VPS Hub, an independent fork of OASIS 0.6.715 (2026-11-30).
-- Oasis: toggleable modules (0.5.568 as add-on addons, since 0.5.580 everything in ONE Oasis folder again)
-- Large sections live in Modules\<Name>\. Each file there wraps its content in ns.ModuleFile("<key>", function() ... end).
-- On startup (ADDON_LOADED) only enabled modules are run; disabled functions are discarded
-- and use no memory after the next /reload. Settings > Sections > Modules.
local ADDON, ns = ...
local L = ns.L
local K, C = ns.K, ns.K.C

local M = {}
ns.ModuleLoader = M
-- ns.ModuleFile lives in Core.lua since 0.6.272 (module files may be anywhere in the toc), collected in ns.moduleFiles
-- 0.6.272: ordered by category (cat); the settings page shows a heading per category
M.CATS = { "Game content", "Guild and group", "Chat", "Comfort and map" }
M.LIST = {
    { cat = "Game content", addon = "VPSHub_Dungeons", title = "Dungeons", icon = "dungeons", desc = "Dungeon database, bosses, maps, quest locations and the dungeon page" },
    { cat = "Game content", addon = "VPSHub_RaidTools", title = "Raids and events", icon = "raid", desc = "Events and sign-ups, raid planner, raid check, buffs, master looter and loot points, tactics map, raid IDs, combat reports" },
    { cat = "Game content", addon = "VPSHub_QuestItems", title = "Quest items", icon = "checklist", desc = "Find and offer quest items in the guild" },
    { cat = "Game content", addon = "VPSHub_Rares", title = "Rare Enemies", icon = "star_on", desc = "Rare and world boss sightings shared with the guild, with respawn estimate" },
    { cat = "Guild and group", addon = "VPSHub_Group", title = "My group", icon = "groups", desc = "Group overview, quest sharing, group XP, blessing plan, threat and pull warning, roll game, zone in chat" },
    { cat = "Guild and group", addon = "VPSHub_Polls", title = "Polls", icon = "polls", desc = "Votes in the guild" },
    { cat = "Guild and group", addon = "VPSHub_Community", title = "Community", icon = "heart", desc = "Profiles, birthdays, mentors for newcomers, thanks and helper of the week, guild achievements" },
    { cat = "Guild and group", addon = "VPSHub_Combat", title = "Combat ranking", icon = "stats", desc = "Guild damage and healing after every fight, real crits" },
    { cat = "Guild and group", addon = "VPSHub_Upgrades", title = "Upgrade finder", icon = "wants", desc = "Tradeable guild gear that would be an upgrade for you" },
    { cat = "Guild and group", addon = "VPSHub_Talents", title = "Talents", icon = "profile", desc = "View talents of guild members and inspected players" },
    { cat = "Guild and group", addon = "VPSHub_Discord", title = "Discord", icon = "speaker", desc = "Discord bridge and the guild's voice channel" },
    { cat = "Guild and group", addon = "VPSHub_Crafting", title = "Crafting", icon = "crafting", desc = "Who can craft what, crafting orders to the guild, materials in the tooltip" },
    { cat = "Guild and group", addon = "VPSHub_GuildBank", title = "Guild bank", icon = "bank", desc = "Guild bank contents and history" },
    { cat = "Guild and group", addon = "VPSHub_Market", title = "Trade", icon = "bank", desc = "Buy and sell within the guild, market values" },
    { cat = "Guild and group", addon = "VPSHub_Wishlist", title = "Wish list", icon = "wants", desc = "Items the guild is looking for, who-needs-what in tooltips, hints in dungeons" },
    { cat = "Guild and group", addon = "VPSHub_Chronicle", title = "Chronicle", icon = "chronicle", desc = "What happened in the guild: levels, badges, achievements" },
    { cat = "Guild and group", addon = "VPSHub_Campfire", title = "Campfire", icon = "camp", desc = "Announce campfires to the guild and show them on the map" },
    { cat = "Guild and group", addon = "VPSHub_Deaths", title = "Deaths", icon = "deaths", desc = "Deaths in the guild, death locations on the map" },
    { cat = "Guild and group", addon = "VPSHub_Social", title = "Players", icon = "groups", desc = "Quest partners in the guild, recent players from outside, newcomers" },
    { cat = "Guild and group", addon = "VPSHub_GuildGoals", title = "Guild goals", icon = "checklist", desc = "Shared projects with steps and progress" },
    { cat = "Guild and group", addon = "VPSHub_Greeting", title = "Greeting", icon = "smile", desc = "Coordinated greeting in guild chat when someone logs in" },
    { cat = "Guild and group", addon = "VPSHub_GuildManagement", title = "Guild care", icon = "admin", desc = "Guild leaders only: inactives, applicants, recruiting, attendance, log with guild history, ban list, suspicion monitor" },
    { cat = "Chat", addon = "VPSHub_Whispers", title = "Whisper history", icon = "social", desc = "Whisper conversations, private tab in guild chat, forwarding to alts" },
    { cat = "Chat", addon = "VPSHub_GameChat", title = "Game chat", icon = "social", desc = "Makes Blizzard's chat windows easier to read: names, levels and icons, filters, search, history and keyword alerts" },
    { cat = "Chat", addon = "VPSHub_EmojiSuggest", title = "Emoji suggestions", icon = "smile", desc = "Suggest matching emojis while typing" },
    { cat = "Comfort and map", addon = "VPSHub_Comfort", title = "Comfort", icon = "home", desc = "Auto repair and sell, quests, invites, bars, tooltips" },
    { cat = "Comfort and map", addon = "VPSHub_MapExtras", title = "Map extras", icon = "pin", desc = "Guild gathering spots, markers, trails, danger zones, target arrow" },
    { cat = "Comfort and map", addon = "VPSHub_MyJourney", title = "My Journey", icon = "chronicle", desc = "Timeline and records of your character" },
    { cat = "Comfort and map", addon = "VPSHub_QuestTags", title = "Quest markers", icon = "checklist", desc = "Mark group quests in the quest log" },
    { cat = "Game content", addon = "VPSHub_WeaponTrainers", title = "Weapon masters", icon = "map", desc = "Which weapon you learn in which capital" },
    { cat = "Guild and group", addon = "VPSHub_Encounters", title = "Encounters", icon = "groups", desc = "Players outside the guild: remember gear when inspecting" },
    { cat = "Comfort and map", addon = "VPSHub_ItemCompare", title = "Item comparison", icon = "wants", desc = "Comparison window next to the item tooltip" },
    { cat = "Comfort and map", addon = "VPSHub_BankSlots", title = "Bank slots", icon = "bank", desc = "Remember fixed slots in your bank" },
    { cat = "Comfort and map", addon = "VPSHub_Performance", dev = true, title = "Performance", icon = "stats", desc = "Live CPU time display and guild measurements" },
}
M.state = {}   -- [addon] = "loaded" | "off" | "missing" | "disabled" | error text

-- 0.6.571: module keys in English - take over disabled modules under the old name once
M.RENAMED = { VPSHub_Bankplaetze = "VPSHub_BankSlots", VPSHub_Begegnungen = "VPSHub_Encounters", VPSHub_Begruessung = "VPSHub_Greeting", VPSHub_Chronik = "VPSHub_Chronicle", VPSHub_EmojiVorschlaege = "VPSHub_EmojiSuggest", VPSHub_Fluestern = "VPSHub_Whispers", VPSHub_Gemeinschaft = "VPSHub_Community", VPSHub_Gildenbank = "VPSHub_GuildBank", VPSHub_Gildenpflege = "VPSHub_GuildManagement", VPSHub_Gildenziele = "VPSHub_GuildGoals", VPSHub_Gruppe = "VPSHub_Group", VPSHub_Handel = "VPSHub_Market", VPSHub_Handwerk = "VPSHub_Crafting", VPSHub_Itemvergleich = "VPSHub_ItemCompare", VPSHub_Kampf = "VPSHub_Combat", VPSHub_Kartenextras = "VPSHub_MapExtras", VPSHub_Komfort = "VPSHub_Comfort", VPSHub_Lager = "VPSHub_Campfire", VPSHub_Leistung = "VPSHub_Performance", VPSHub_MeinWeg = "VPSHub_MyJourney", VPSHub_Mitspieler = "VPSHub_Social", VPSHub_Questitems = "VPSHub_QuestItems", VPSHub_Questmarken = "VPSHub_QuestTags", VPSHub_Raidwerkzeuge = "VPSHub_RaidTools", VPSHub_Spielchat = "VPSHub_GameChat", VPSHub_Talente = "VPSHub_Talents", VPSHub_Tode = "VPSHub_Deaths", VPSHub_Umfragen = "VPSHub_Polls", VPSHub_Waffenlehrer = "VPSHub_WeaponTrainers", VPSHub_Wunschliste = "VPSHub_Wishlist" }
local migrated
local function off()
    local mo = ns.db and ns.db.settings.modOff
    if mo and not migrated then
        migrated = true
        for old, new in pairs(M.RENAMED) do
            if mo[old] then mo[new] = true mo[old] = nil end
        end
    end
    return mo or {}
end
function M.IsOn(addon) return not off()[addon] end
function M.Loaded(addon) return M.state[addon] == "loaded" end
-- Folders from 0.5.564-0.5.579 (separate add-on addons): no longer needed
M.OLD_FOLDERS = { "VPSHub_GroupsRaids", "VPSHub_Trade", "VPSHub_Convenience", "VPSHub_Dungeons", "VPSHub_Raidwerkzeuge", "VPSHub_Brachland", "VPSHub_Questitems", "VPSHub_Sprachen",
    "VPSHub_Locale_FR", "VPSHub_Locale_ES", "VPSHub_Locale_IT", "VPSHub_Locale_PT", "VPSHub_Locale_RU", "VPSHub_Locale_ZH", "VPSHub_Locale_KO" }
-- Bundled feature groups, initialized before individual modules and DB_READY.
M.PARTS = {
    { addon = "VPSHub_GroupsRaids", title = "VPS Hub - Groups & Raids", modules = { "VPSHub_Group", "VPSHub_Dungeons", "VPSHub_QuestTags", "VPSHub_RaidTools", "VPSHub_Combat", "VPSHub_Talents" } },
    { addon = "VPSHub_Trade", title = "VPS Hub - Trade", modules = { "VPSHub_Crafting", "VPSHub_Market", "VPSHub_Wishlist" } },
    { addon = "VPSHub_Convenience", title = "VPS Hub - Convenience", modules = { "VPSHub_Comfort", "VPSHub_MapExtras", "VPSHub_GameChat", "VPSHub_Whispers", "VPSHub_Upgrades", "VPSHub_ItemCompare", "VPSHub_WeaponTrainers", "VPSHub_BankSlots" } },
}
M.partOf = {}
for _, p in ipairs(M.PARTS) do for _, k in ipairs(p.modules) do M.partOf[k] = p end end
M.partState = {}
local bundledFiles = {}
function M.RegisterBundledFile(part, init)
    local files = bundledFiles[part]
    if not files then
        files = {}
        bundledFiles[part] = files
    end
    files[#files + 1] = init
end

local function loadParts()
    local onlyBase = ns.db.settings.onlyBase
    for _, part in ipairs(M.PARTS) do
        local files = bundledFiles[part.addon]
        if onlyBase then
            M.partState[part.addon] = "DISABLED"
        elseif not files then
            M.partState[part.addon] = "MISSING"
        else
            M.partState[part.addon] = "loaded"
            for _, init in ipairs(files) do
                local ok, err = pcall(init, ADDON, ns)
                if not ok then
                    M.partState[part.addon] = tostring(err)
                    if ns.err then pcall(ns.err, part.title, err) end
                end
            end
        end
    end
    bundledFiles = {}
end
function M.PartLoaded(addon) return M.partState[addon] == "loaded" end
-- /vps nurbasis - toggle: behave like a player who installed only the base add-on (takes effect after /reload)
ns.slash.nurbasis = function()
    ns.db.settings.onlyBase = not ns.db.settings.onlyBase or nil
    ns.print(ns.db.settings.onlyBase and L["Only the base: the add-ons count as not installed. /reload to apply, /vps nurbasis again to undo."]
        or L["Add-ons are used again. /reload to apply."])
end
ns.slash.onlybase = ns.slash.nurbasis
function M.PartState(addon) return M.partState[addon] end
function M.Part(addon) for _, p in ipairs(M.PARTS) do if p.addon == addon then return p end end end
-- 0.6.587: download link of a missing add-on (copy box, the game cannot open a browser)
StaticPopupDialogs["VPSHUB_PART_URL"] = {
    text = "%s", button1 = OKAY or "OK", hasEditBox = true, editBoxWidth = 320,
    OnShow = function(self, data) local eb = self.editBox or self.EditBox if eb then eb:SetText(data or "") eb:HighlightText() eb:SetFocus() end end,
    EditBoxOnEnterPressed = function(self) self:GetParent():Hide() end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    timeout = 0, whileDead = true, hideOnEscape = true,
}
function M.EnablePart(addon)
    if not M.Part(addon) then return false end
    ns.db.settings.onlyBase = nil
    M.dirty = true
    return true
end
function M.ShowPartLink(addon)
    local p = M.Part(addon)
    if not (p and p.url and StaticPopup_Show) then return end
    StaticPopup_Show("VPSHUB_PART_URL", (L["%s - Ctrl+C copies the download link:"]):format(p.title), nil, p.url)
end
function M.LoadAll()
    pcall(loadParts)
    local files = ns.moduleFiles or {}
    ns.moduleFiles = nil
    -- 0.6.285: run in toc order (not the display list) - e.g. one module extends another
    local byKey, ordered = {}, {}
    for _, m in ipairs(M.LIST) do byKey[m.addon] = m end
    for _, k in ipairs(ns.moduleOrder or {}) do if byKey[k] then ordered[#ordered + 1] = byKey[k] byKey[k] = nil end end
    for _, m in ipairs(M.LIST) do if byKey[m.addon] then ordered[#ordered + 1] = m end end
    ns.moduleOrder = nil
    for _, m in ipairs(ordered) do
        local fns = files[m.addon]
        if not M.IsOn(m.addon) then
            M.state[m.addon] = "off"
        elseif not fns then
            M.state[m.addon] = "missing"
        else
            M.state[m.addon] = "loaded"
            for _, fn in ipairs(fns) do
                ns.currentModule = m.addon   -- 0.6.612: pages registered now belong to this module (hide = switch off)
                local ok, err = xpcall(fn, function(e) return tostring(e) .. "\n" .. (debugstack and debugstack(2, 6, 0) or "") end)
                ns.currentModule = nil
                if not ok then
                    M.state[m.addon] = tostring(err):match("^[^\n]*")
                    if ns.err then pcall(ns.err, "Modul " .. m.addon, err) end
                end
            end
        end
    end
    -- old add-on folders still present? Then a notice (toast + Settings > Modules)
    -- 0.5.583: GetAddOnInfo also returns a name for MISSING addons (reason "MISSING") -> check DoesAddOnExist or the reason
    local exists = C_AddOns and C_AddOns.DoesAddOnExist
    local info = (C_AddOns and C_AddOns.GetAddOnInfo) or GetAddOnInfo
    M.stale = {}
    for _, n in ipairs(M.OLD_FOLDERS) do
        local found = false
        if exists then
            local ok, r = pcall(exists, n)
            found = ok and r == true
        elseif info then
            local ok, name, _, _, _, reason = pcall(info, n)
            found = ok and name ~= nil and reason ~= "MISSING"
        end
        if found then M.stale[#M.stale + 1] = n end
    end
end
-- Guild module (addon Oasis_Guild): present / enabled / toggle via the game's AddOn manager
local GUILD = "VPSHub_Guild"
function M.GuildInstalled()
    local ex = C_AddOns and C_AddOns.DoesAddOnExist
    if ex then local ok, r = pcall(ex, GUILD) return ok and r == true end
    return ns.GuildPack and true or false
end
function M.GuildEnabled()
    local f = C_AddOns and C_AddOns.GetAddOnEnableState
    if f then
        local ok, r = pcall(f, GUILD, ns.UnitName("player"))
        if not (ok and type(r) == "number") then ok, r = pcall(f, ns.UnitName("player"), GUILD) end
        if ok and type(r) == "number" then return r > 0 end
    end
    return ns.GuildPack and true or false
end
function M.SetGuildEnabled(on)
    local f = C_AddOns and (on and C_AddOns.EnableAddOn or C_AddOns.DisableAddOn) or (on and EnableAddOn or DisableAddOn)
    if f then
        local ok = pcall(f, GUILD, ns.UnitName("player"))
        if not ok then pcall(f, GUILD) end
    end
    M.dirty = true
end
function M.Set(addon, on)
    ns.db.settings.modOff = ns.db.settings.modOff or {}
    ns.db.settings.modOff[addon] = (not on) and true or nil
    M.dirty = true
end

-- 0.6.612: hiding a page in the sidebar also switches its module off - once every page of that module is
-- hidden (a module can have several pages). Showing one of them again switches the module back on.
-- Takes effect after a reload. The pages of switched-off modules stay in Discover as stubs, so they can be
-- switched on again there. Core pages without a module are only hidden, as before.
local function pagesOf(module)
    local out = {}
    for key, meta in pairs(ns.db and ns.db.settings.pageMeta or {}) do if meta.module == module then out[#out + 1] = key end end
    for _, d in ipairs(ns.Pages and ns.Pages() or {}) do
        if d.module == module then
            local has = false
            for _, k in ipairs(out) do if k == d.key then has = true end end
            if not has then out[#out + 1] = d.key end
        end
    end
    return out
end
M.PagesOf = pagesOf
local reloadAsked
local function askReload(text)
    if K and K.Toast then
        K.Toast(L["Takes effect after a reload"], text .. "  ·  " .. L["Click: reload now"], C.amber or C.accent, function() if ReloadUI then ReloadUI() end end)
    end
end
function M.PageToggled(key, on)
    local s = ns.db and ns.db.settings
    if not s then return end
    local def = ns.PageDef and ns.PageDef(key)
    local meta = s.pageMeta and s.pageMeta[key]
    local module = (def and def.module) or (meta and meta.module)
    if not module or module == "VPSHub" then return end
    local hidden = s.hiddenPages or {}
    if on then
        if not M.IsOn(module) then
            M.Set(module, true)
            askReload((L["%s is switched on again"]):format(L[(def and def.title) or (meta and meta.title) or key]))
        end
        return
    end
    for _, k in ipairs(pagesOf(module)) do
        local d = ns.PageDef and ns.PageDef(k)
        local m = s.pageMeta and s.pageMeta[k]
        local child = (d and d.hubChild) or (m and m.hubChild)
        if not hidden[k] and not child then return end   -- another page of it is still shown
    end
    if M.IsOn(module) then
        M.Set(module, false)
        askReload((L["%s is switched off and no longer loaded"]):format(L[(def and def.title) or (meta and meta.title) or key]))
    end
end
-- remember title and module of every module page (for the stubs while it is off)
function M.RememberPages()
    local s = ns.db and ns.db.settings
    if not s then return end
    s.pageMeta = s.pageMeta or {}
    for _, d in ipairs(ns.Pages and ns.Pages() or {}) do
        if d.module and not d.stub then s.pageMeta[d.key] = { title = d.title, sub = d.sub, module = d.module, order = d.order, hubChild = d.hubChild and true or nil } end
    end
end
-- stubs for the pages of switched-off modules: hidden, listed in Discover, "turn on" switches the module on
function M.AddStubs()
    local s = ns.db and ns.db.settings
    if not (s and s.pageMeta and ns.RegisterPage) then return end
    for key, meta in pairs(s.pageMeta) do
        if not (ns.PageDef and ns.PageDef(key)) and meta.module and not meta.hubChild and not M.IsOn(meta.module) then
            s.hiddenPages = s.hiddenPages or {}
            s.hiddenPages[key] = true
            ns.RegisterPage({ key = key, title = meta.title, sub = meta.sub, order = meta.order or 99, module = meta.module, stub = true,
                build = function(p)
                    local t = K.Text(p, 13, C.text)
                    t:SetPoint("TOPLEFT", 0, -10)
                    t:SetText(L["This area is switched off."])
                    local b = K.Button(p, L["Turn on and reload"], 200, 28, "primary", function()
                        M.Set(meta.module, true)
                        if s.hiddenPages then s.hiddenPages[key] = nil end
                        if ReloadUI then ReloadUI() end
                    end)
                    b:SetPoint("TOPLEFT", 0, -40)
                end })
        end
    end
end
ns.Listen("DB_READY", function() pcall(M.RememberPages) pcall(M.AddStubs) end)
-- Memory of the whole addon (modules count toward Oasis since 0.5.580)
function M.MemKB(addon)
    local get = (C_AddOns and C_AddOns.GetAddOnMemoryUsage) or GetAddOnMemoryUsage
    if not get then return nil end
    local ok, v = pcall(get, addon)
    return ok and v or nil
end
function M.UpdateMem()
    if ns.inCombat() then return end
    local up = (C_AddOns and C_AddOns.UpdateAddOnMemoryUsage) or UpdateAddOnMemoryUsage
    if up then pcall(up) end
end
-- all Oasis parts for performance measurement (since 0.5.580 just one addon)
function M.Addons() return { ADDON } end

-- Settings > Sections > Modules -------------------------------------------------------
local STATE_TXT = {
    loaded = { "loaded", "66db9e" }, off = { "off", "888888" },
    missing = { "missing", "e8b44a" },
}
local function fmtMB(kb) if not kb then return "" end return ("%.1f MB"):format(kb / 1024) end
local function build(f)
    local H = ns.SettingsHelpers
    -- 0.6.480: plain category rows instead of section() - the automatic box border otherwise wrapped around the cards
    local function cathead(text, yy)
        local t = K.Text(f, 11, C.dim)
        t:SetPoint("TOPLEFT", 2, yy)
        t:SetText(K.Upper(text))
        local d = f:CreateTexture(nil, "ARTWORK")
        d:SetHeight(1)
        d:SetPoint("LEFT", t, "RIGHT", 10, 0)
        d:SetPoint("RIGHT", f, "LEFT", 738, 0)
        d:SetColorTexture(1, 1, 1, 0.08)
    end
    local intro = K.Text(f, 11, C.muted)
    intro:SetPoint("TOPLEFT", 2, -4)
    intro:SetWidth(730)
    intro:SetJustifyH("LEFT")
    intro:SetWordWrap(true)
    intro:SetText(L["Large areas can be switched off. Whatever you switch off is not loaded at all after the next /reload and uses no memory."])
    -- 0.5.713: one glass card per module (icon + name, toggle on the right, description, state bottom right)
    f.noCompact = true
    f.rows = {}
    local W, TH, GAP = 362, 84, 10
    local y = -40
    -- per category a heading + cards in two columns

    for _, cat in ipairs(M.CATS) do
      local list = {}
      -- 0.6.523: developer modules (performance measurement) only in developer mode
      for _, m in ipairs(M.LIST) do if m.cat == cat and (not m.dev or (ns.IsDev and ns.IsDev())) then list[#list + 1] = m end end
      if #list > 0 then
        cathead(L[cat], y)
        y = y - 26
      end
      for i, m in ipairs(list) do
        local col = (i - 1) % 2
        if col == 0 and i > 1 then y = y - (TH + GAP) end

        -- 0.6.656: tile like everywhere in the settings (icon, explanation, switch), state small under the switch
        local tg = K.Tile(f, W, {
            title = L[m.title], desc = L[m.desc], icon = ns.MEDIA .. "icons\\" .. m.icon, glyph = true, h = TH - 20,
            get = function() return M.IsOn(m.addon) end,
            set = function(v)
                M.Set(m.addon, v)
                if f.reload then f.reload:Show() f.hint:Show() end
                if f.refreshAll then pcall(f.refreshAll) end
            end,
        })
        tg:SetPoint("TOPLEFT", col * (W + 14), y)
        if tg.desc.SetMaxLines then tg.desc:SetMaxLines(3) end
        tg.desc:SetText(L[m.desc])
        tg:SetHeight(math.max(TH - 20, 32 + math.min(tg.desc:GetStringHeight() or 10, 36)))
        local st = K.Text(tg, 9, C.dim, "RIGHT")
        st:SetPoint("BOTTOMRIGHT", -10, 5)
        f.rows[#f.rows + 1] = { m = m, tg = tg, st = st }
      end
      if #list > 0 then y = y - (TH + GAP) - 8 end
    end
    -- 0.6.575: the private guild module is gone (everything ships with Oasis or the own guild pack)
    f.total = K.Text(f, 11, C.muted)
    f.total:SetPoint("TOPLEFT", 0, y)
    f.hint = K.Text(f, 11, C.amber or C.accent)
    f.hint:SetPoint("TOPLEFT", 0, y - 30)
    f.hint:SetText(L["Changes apply after reloading."])
    f.hint:SetShown(M.dirty and true or false)
    f.reload = K.Button(f, L["Reload now"], 150, 24, "primary", function() ReloadUI() end)
    f.reload:SetPoint("LEFT", f.hint, "RIGHT", 14, 0)
    f.reload:SetShown(M.dirty and true or false)
    f.stale = K.Text(f, 11, C.amber or C.accent)
    f.stale:SetPoint("TOPLEFT", 0, y - 64)
    f.stale:SetWidth(730)
    f.stale:SetJustifyH("LEFT")
    f.stale:SetWordWrap(true)
end
local function staleText()
    return (L["Old VPS Hub add-on folders are still in your AddOns folder and are no longer needed (everything now lives in the VPS Hub folder). You can delete them: %s"]):format(table.concat(M.stale, ", "))
end
local function refresh(f)
    f.refreshAll = f.refreshAll or function() refresh(f) end
    M.UpdateMem()
    if f.gmT then
        f.gmT:SetShown(M.GuildInstalled())
        f.gmT:Refresh()
        if not M.GuildInstalled() then f.gmState:SetText("|cff888888" .. L["not installed (public version)"] .. "|r")
        elseif ns.GuildPack then f.gmState:SetText("|cff66db9e" .. L["loaded"] .. "|r")
        else f.gmState:SetText("|cff888888" .. L["off"] .. "|r") end
    end
    local sum = M.MemKB(ADDON) or 0
    for _, r in ipairs(f.rows or {}) do
        r.tg:Refresh()
        local s = M.state[r.m.addon]
        local sd = STATE_TXT[s]
        local txt = sd and ("|cff" .. sd[2] .. L[sd[1]] .. "|r") or ("|cffff6060" .. tostring(s or "?") .. "|r")
        if not M.IsOn(r.m.addon) and s == "loaded" then txt = "|cffe8b44a" .. L["off after /reload"] .. "|r" end
        if M.IsOn(r.m.addon) and s == "off" then txt = "|cffe8b44a" .. L["on after /reload"] .. "|r" end
        -- 0.6.566: module lives in a sub-addon that is missing or disabled
        local part = M.partOf[r.m.addon]
        if part and s == "missing" and not M.PartLoaded(part.addon) then
            txt = "|cffe8b44a" .. (L["%s missing"]):format(L[part.title]) .. "|r"
        end
        r.st:SetText(txt)
    end
    f.total:SetText((L["VPS Hub is currently using %s."]):format(fmtMB(sum)))
    local has = M.stale and #M.stale > 0
    f.stale:SetText(has and staleText() or "")
    f.stale:SetShown(has and true or false)
end
-- notify once per version after login
ns.Listen("LOGIN", function()
    if not (M.stale and #M.stale > 0) or not ns.db then return end
    if ns.db.staleDirHint == ns.version then return end
    ns.db.staleDirHint = ns.version
    C_Timer.After(12, function()
        K.Toast(L["Old VPS Hub folders"], staleText(), nil, function() ns.slash.module() end)
    end)
end)
if ns.AddSettingsTab then ns.AddSettingsTab("modules", "Modules", build, refresh) end
ns.slash.module = function() if ns.Settings then ns.Settings.SetTab("modules") end end
