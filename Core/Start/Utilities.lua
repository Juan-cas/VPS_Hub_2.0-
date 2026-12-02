-- VPS Hub: one sidebar entry for Macros, Console and Talents, with a sub-tab for each.
-- The three pages stay registered (so slash commands and refreshes keep working) but are drawn here.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local SUBS = {
    { key = "macros", text = "Macros" },
    { key = "console", text = "Console" },
    { key = "talents", text = "Talents" },
}
ns.UTIL_SUB = {}
for _, s in ipairs(SUBS) do ns.UTIL_SUB[s.key] = true end

local function S() return ns.db.settings end
local function available()
    local out = {}
    for _, s in ipairs(SUBS) do
        local def = ns.PageDef and ns.PageDef(s.key)
        if def and def.build then out[#out + 1] = s end
    end
    return out
end

local function show(p, key)
    if not (p.subs and p.subs[key]) then
        local def = ns.PageDef(key)
        if not def then return end
        local f = CreateFrame("Frame", nil, p)
        f:SetPoint("TOPLEFT", 0, -36)
        f:SetPoint("BOTTOMRIGHT", 0, 0)
        p.subs = p.subs or {}
        p.subs[key] = f
        local ok, err = pcall(def.build, f)
        if not ok and ns.err then ns.err("Utilities", err) end
    end
    for k, f in pairs(p.subs) do f:SetShown(k == key) end
    p.cur = key
    S().utilTab = key
    if p.seg then p.seg:Select(key) end
    local def = ns.PageDef(key)
    if def and def.refresh then pcall(def.refresh, p.subs[key]) end
end

ns.RegisterPage({
    ["key"] = "utilities", title = "Guides & utilities", order = 4.97,
    ["sub"] = "Class macros, game settings and talent guide",
    build = function(p)
        local items = {}
        for _, s in ipairs(available()) do items[#items + 1] = { key = s.key, text = L[s.text] } end
        p.seg = K.Segments(p, items, function(k) show(p, k) end, nil, { size = 13, pad = 22 })
        p.seg:SetPoint("TOPLEFT", 0, 0)
        p.subs = {}
    end,
    refresh = function(p)
        local want = S().utilTab
        if not (want and ns.PageDef(want)) then want = (available()[1] or {}).key end
        if want then show(p, want) end
    end,
})
ns.slash.herramientas = function() ns.ShowPage("utilities") end
