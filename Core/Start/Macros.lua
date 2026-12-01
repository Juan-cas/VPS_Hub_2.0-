-- Macro templates and descriptions ported from the original VPS Hub.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local macros = {
    WARRIOR = {
        { key = "charge", main = 100, note = "charge", args = { "s:100", "s:2457", "s:20252", "s:2458" }, body = "#showtooltip\n/cast [stance:1] {s:100}; [stance:3] {s:20252}; {s:2457}" },
        { key = "overpower", main = 7384, note = "stance_use", args = { "s:7384", "s:2457" }, body = "#showtooltip {s:7384}\n/cast [nostance:1] {s:2457}\n/cast {s:7384}" },
        { key = "taunt", main = 355, note = "stance_use", args = { "s:355", "s:71" }, body = "#showtooltip {s:355}\n/cast [nostance:2] {s:71}\n/cast {s:355}" },
        { key = "interrupt", main = 6552, note = "by_stance", args = { "s:6552", "s:2458", "s:72" }, body = "#showtooltip\n/cast [stance:3] {s:6552}; {s:72}" },
        { key = "heroic", main = 78, note = "attack_use", args = { "s:78" }, body = "#showtooltip {s:78}\n/startattack\n/cast {s:78}" },
        { key = "sunder", main = 7386, note = "attack_use", args = { "s:7386" }, body = "#showtooltip {s:7386}\n/startattack\n/cast {s:7386}" },
        { key = "execute", main = 5308, note = "leave_use", args = { "s:5308", "s:71", "s:2457" }, body = "#showtooltip {s:5308}\n/cast [stance:2] {s:2457}\n/cast {s:5308}" },
    },
    PALADIN = {
        { key = "holylight", main = 635, note = "heal", args = { "s:635" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:635}" },
        { key = "flash", main = 19750, note = "heal", args = { "s:19750" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:19750}" },
        { key = "cleanse", main = 4987, note = "heal", args = { "s:4987" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:4987}" },
        { key = "freedom", main = 1044, note = "heal", args = { "s:1044" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1044}" },
        { key = "hammer", main = 853, note = "harm", args = { "s:853" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:853}" },
        { key = "bubblehearth", main = 642, note = "then", args = { "s:642", "i:6948" }, body = "#showtooltip {s:642}\n/cast {s:642}\n/use item:6948" },
    },
    HUNTER = {
        { key = "mark", main = 1130, note = "pet_attack", args = { "s:1130" }, body = "#showtooltip {s:1130}\n/cast {s:1130}\n/petattack" },
        { key = "autoshot", main = 75, note = "no_toggle", args = { "s:75" }, body = "#showtooltip\n/cast !{s:75}" },
        { key = "pet", main = 136, note = "pet", args = { "s:883", "s:982", "s:136" }, body = "#showtooltip\n/cast [nopet] {s:883}; [@pet,dead] {s:982}; {s:136}" },
        { key = "feign", main = 5384, note = "pet_back", args = { "s:5384" }, body = "#showtooltip {s:5384}\n/petfollow\n/cast {s:5384}" },
        { key = "aspect", main = 13165, note = "combat_swap", args = { "s:5118", "s:13165" }, body = "#showtooltip\n/cast [nocombat] {s:5118}; {s:13165}" },
        { key = "concussive", main = 5116, note = "harm", args = { "s:5116" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:5116}" },
    },
    ROGUE = {
        { key = "opener", main = 1833, note = "stealth_pair", args = { "s:1833", "s:1784", "s:1752" }, body = "#showtooltip\n/cast [stealth] {s:1833}; {s:1752}" },
        { key = "ambush", main = 8676, note = "stealth_pair", args = { "s:8676", "s:1784", "s:53" }, body = "#showtooltip\n/cast [stealth] {s:8676}; {s:53}" },
        { key = "kick", main = 1766, note = "harm", args = { "s:1766" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:1766}" },
        { key = "sap", main = 2070, note = "harm", args = { "s:2070" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:2070}" },
        { key = "stealth", main = 1784, note = "keep_on", args = { "s:1784" }, body = "#showtooltip {s:1784}\n/cast [nostealth] {s:1784}" },
        { key = "pickpocket", main = 921, note = "then", args = { "s:921", "s:1833" }, body = "#showtooltip {s:921}\n/cast {s:921}\n/cast {s:1833}" },
    },
    PRIEST = {
        { key = "heal", main = 2054, note = "heal", args = { "s:2054" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:2054}" },
        { key = "flash", main = 2061, note = "heal", args = { "s:2061" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:2061}" },
        { key = "renew", main = 139, note = "heal", args = { "s:139" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:139}" },
        { key = "shield", main = 17, note = "heal", args = { "s:17" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:17}" },
        { key = "dispel", main = 527, note = "heal", args = { "s:527" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:527}" },
        { key = "pain", main = 589, note = "harm", args = { "s:589" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:589}" },
    },
    SHAMAN = {
        { key = "wave", main = 331, note = "heal", args = { "s:331" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:331}" },
        { key = "lesser", main = 8004, note = "heal", args = { "s:8004" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:8004}" },
        { key = "chain", main = 1064, note = "heal", args = { "s:1064" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1064}" },
        { key = "shock", main = 8042, note = "harm", args = { "s:8042" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:8042}" },
        { key = "purge", main = 370, note = "harm", args = { "s:370" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:370}" },
        { key = "ghostwolf", main = 2645, note = "ooc_only", args = { "s:2645" }, body = "#showtooltip {s:2645}\n/cast [nocombat] {s:2645}" },
    },
    MAGE = {
        { key = "poly", main = 118, note = "harm", args = { "s:118" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:118}" },
        { key = "counter", main = 2139, note = "harm", args = { "s:2139" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:2139}" },
        { key = "conjure", main = 5504, note = "shift", args = { "s:5504", "s:587" }, body = "#showtooltip\n/cast [mod:shift] {s:587}; {s:5504}" },
        { key = "intellect", main = 1459, note = "heal", args = { "s:1459" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1459}" },
        { key = "iceblock", main = 11958, note = "cancel", args = { "s:11958" }, body = "#showtooltip {s:11958}\n/cancelaura {s:11958}\n/cast {s:11958}" },
        { key = "nova", main = 122, note = "then", args = { "s:122", "s:1953" }, body = "#showtooltip {s:122}\n/castsequence reset=8 {s:122}, {s:1953}" },
    },
    WARLOCK = {
        { key = "bolt", main = 686, note = "pet_cast", args = { "s:686" }, body = "#showtooltip {s:686}\n/petattack\n/cast {s:686}" },
        { key = "fear", main = 5782, note = "harm", args = { "s:5782" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:5782}" },
        { key = "banish", main = 710, note = "harm", args = { "s:710" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:710}" },
        { key = "agony", main = 980, note = "harm", args = { "s:980" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:980}" },
        { key = "corruption", main = 172, note = "harm", args = { "s:172" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:172}" },
        { key = "tap", main = 1454, note = "just", args = { "s:1454" }, body = "#showtooltip {s:1454}\n/cast {s:1454}" },
    },
    DRUID = {
        { key = "rejuv", main = 774, note = "heal", args = { "s:774" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:774}" },
        { key = "regrowth", main = 8936, note = "heal", args = { "s:8936" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:8936}" },
        { key = "touch", main = 5185, note = "heal", args = { "s:5185" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:5185}" },
        { key = "innervate", main = 29166, note = "heal", args = { "s:29166" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:29166}" },
        { key = "faerie", main = 770, note = "harm", args = { "s:770" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:770}" },
        { key = "roots", main = 339, note = "harm", args = { "s:339" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][harm,nodead] {s:339}" },
    },
}
local notes = {
    ["attack_use"] = "Starts auto attack and uses %1.",
    ["by_stance"] = "%1 in %2; %3 in the other stances.",
    ["cancel"] = "%1; press again to cancel it.",
    ["charge"] = "%1 in %2, %3 in %4; otherwise switches to %2.",
    ["combat_swap"] = "%1 out of combat, %2 in combat.",
    ["harm"] = "%1 on your mouseover enemy or your target.",
    ["heal"] = "%1 on your mouseover target, your friendly target or yourself.",
    ["just"] = "%1.",
    ["keep_on"] = "%1 without leaving it if already active.",
    ["leave_use"] = "Leaves %2 for %3 if needed and uses %1.",
    ["no_toggle"] = "Starts %1 without toggling it off.",
    ["ooc_only"] = "%1, only out of combat.",
    ["pet"] = "%1, %2 or %3, whichever your pet needs.",
    ["pet_attack"] = "%1 and sends your pet in.",
    ["pet_back"] = "Calls your pet back and uses %1.",
    ["pet_cast"] = "Sends your demon in and casts %1.",
    ["shift"] = "%1 by default; %2 with Shift.",
    ["stance_use"] = "Switches to %2 if needed and uses %1.",
    ["stealth_pair"] = "%1 from %2; %3 otherwise.",
    ["then"] = "%1, then %2.",
}

local function spellName(id)
    if not id then return nil end
    local name = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)
    return name or (GetSpellInfo and GetSpellInfo(id))
end

local function macroBody(macro)
    local missing
    local body = macro.body:gsub("{s:(%d+)}", function(id)
        local name = spellName(tonumber(id))
        if not name then missing = true end
        return name or "?"
    end)
    if not missing and #body <= 255 then return body end
end

local function note(macro)
    return L[notes[macro.note]]:gsub("%%(%d)", function(i)
        local kind, id = (macro.args[tonumber(i)] or ""):match("^(%a):(%d+)$")
        id = tonumber(id)
        if kind == "i" then
            return (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(id)) or (GetItemInfo and GetItemInfo(id)) or ("item:" .. id)
        end
        return spellName(id) or "?"
    end)
end

local function create(macro, body)
    if InCombatLockdown and InCombatLockdown() then
        ns.print(L["Not possible in combat."])
        return
    end
    if not body or not CreateMacro or not GetNumMacros or not GetMacroIndexByName then
        ns.print(L["Macro unavailable in this client"])
        return
    end
    -- Stable, short names. Never overwrite an existing macro with a different body.
    local name = "VPS " .. macro.key
    local index = GetMacroIndexByName(name)
    if index and index > 0 then
        local _, _, existing = GetMacroInfo(index)
        if existing == body then ns.print(L["Macro already exists"]) return end
        ns.print(L["A macro with that name already exists. Copy the text to add it yourself."])
        return
    end
    local _, count = GetNumMacros()
    if count and count >= (MAX_CHARACTER_MACROS or 18) then
        ns.print(L["Character macro slots are full"])
        return
    end
    local ok, created = pcall(CreateMacro, name, "INV_MISC_QUESTIONMARK", body, true)
    ns.print(ok and created and created > 0 and (L["Macro created: %s"]):format(name) or L["Could not create the macro"])
end

ns.RegisterPage({
    ["key"] = "macros", title = "Macros", order = 4.99,
    ["sub"] = "Class macros with spell names in your game language",
    build = function(p)
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(550, 1)
        scroll:SetScrollChild(content)
        scroll:SetScript("OnSizeChanged", function(_, width) if width > 0 then content:SetWidth(width) end end)
        local _, class = UnitClass("player")
        p.rows = {}
        for i, macro in ipairs(macros[class] or {}) do
            local row = CreateFrame("Frame", nil, content)
            row:SetPoint("TOPLEFT", 0, -(i - 1) * 72)
            row:SetPoint("RIGHT", 0, 0)
            row:SetHeight(66)
            K.Fill(row, C.panel)
            K.Border(row, C.line)
            if K.ApplySkin then K.ApplySkin(row, "panel", C.panel) end
            local icon = row:CreateTexture(nil, "ARTWORK")
            icon:SetSize(28, 28)
            icon:SetPoint("LEFT", 12, 0)
            local texture = C_Spell and C_Spell.GetSpellTexture and C_Spell.GetSpellTexture(macro.main)
            icon:SetTexture(texture or "Interface\\Icons\\INV_Misc_QuestionMark")
            row.title = K.Title(row, 13, C.text)
            row.title:SetPoint("TOPLEFT", 52, -10)
            row.description = K.Text(row, 11, C.muted)
            row.description:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
            row.description:SetPoint("RIGHT", -200, 0)
            row.description:SetWordWrap(true)
            row.create = K.Button(row, L["Create macro"], 92, 24, "primary", function() create(macro, macroBody(macro)) end)
            row.create:SetPoint("RIGHT", -8, 0)
            row.copy = K.Button(row, L["Copy"], 76, 24, "ghost", function()
                local body = macroBody(macro)
                if body and ns.Bugs and ns.Bugs.ShowCopy then ns.Bugs.ShowCopy(body) end
            end)
            row.copy:SetPoint("RIGHT", row.create, "LEFT", -6, 0)
            row.macro = macro
            p.rows[i] = row
        end
        content:SetHeight(math.max(30, #p.rows * 72))
        if #p.rows == 0 then
            local empty = K.Text(content, 13, C.muted)
            empty:SetPoint("TOPLEFT", 8, -8)
            empty:SetText(L["No macro templates for this class"])
        end
    end,
    refresh = function(p)
        for _, row in ipairs(p.rows) do
            local macro = row.macro
            local available = macroBody(macro) ~= nil
            row.title:SetText(spellName(macro.main) or macro.key)
            row.description:SetText(available and note(macro) or L["This macro uses a spell unavailable in your client"])
            row.copy:SetEnabled(available)
            row.create:SetEnabled(available)
        end
    end,
})
ns.slash.macros = function() ns.ShowPage("macros") end
