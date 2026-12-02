-- VPS Hub: one page with every notice the add-on can show, so each member switches on only what they want.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local function S() return ns.db.settings end
-- def = value when the member never touched it (VPS: most optional notices start off)
local GROUPS = {
    { title = "General", items = {
        { key = "toasts", label = "Show notifications", def = true, desc = "Master switch: off hides every VPS Hub notice." },
        { key = "toastHoldCombat", label = "Hold back in combat", def = false },
        { key = "sound", label = "Play sounds", def = true },
        { key = "soundQuietCombat", label = "Silent in combat", def = true },
    } },
    { title = "Guild members", items = {
        { key = "entrancePopup", label = "Show when someone comes online", def = false,
          get = function() return ns.Sound and ns.Sound.EntranceNoticeEnabled and ns.Sound.EntranceNoticeEnabled() end,
          set = function(v) if ns.Sound and ns.Sound.SetEntranceNotice then ns.Sound.SetEntranceNotice(v) end end },
        { key = "soundEntrance", label = "Play other players' online sounds", def = true },
        { key = "deathToasts", label = "Deaths of guild members", def = false },
        { key = "chrToastLevels", label = "Notify on others' level-ups", def = false },
        { key = "greetOn", label = "Greet members in guild chat when they come online", def = false },
        { key = "chatSounds", label = "Sounds from chat", def = true },
        { key = "gcAlert", label = "Notify me about keywords", def = false },
    } },
    { title = "Campfires", items = {
        { key = "campToasts", label = "Campfires of other players", def = false },
        { key = "campOwnToast", label = "Confirmation for my own campfire", def = false },
        { key = "campZoneOnly", label = "Only notify on campfires in my zone", def = false },
    } },
    { title = "Groups, raids and loot", items = {
        { key = "raidNewEventToast", label = "Notify about new raid events", def = true },
        { key = "raidReminder", label = "Reminder 15 min before my raids", def = true },
        { key = "raidWinToast", label = "Notify when I receive an item", def = true },
        { key = "socialQuestHint", label = "Notice when someone accepts the same quest", def = true },
        { key = "allyWarnGroup", label = "Warn when a badly rated player joins the group", def = true },
        { key = "allyWarnWhisper", label = "Warn when a badly rated player whispers you", def = true },
    } },
    { title = "Trade and wishlist", items = {
        { key = "wantAlarm", label = "Wishlist alert", def = false },
        { key = "wantsBagHint", label = "Notify when my bags hold a wanted item", def = true },
        { key = "wantsLootHint", label = "Notify when I loot something someone wants", def = true },
        { key = "wantsGotHint", label = "Announce goal reached", def = true },
        { key = "craftStatusToasts", label = "Updates on my orders", def = false },
    } },
    { title = "Guild life", items = {
        { key = "pollEndToast", label = "Show the result when a poll ends", def = false },
        { key = "ggHint", label = "Notice for new guild goals", def = true },
        { key = "minimapBadge", label = "News counter", def = true },
    } },
    { title = "Officers", officer = true, items = {
        { key = "cheerRoster", label = "Congratulate level-ups", def = false, desc = "Notice with a ready message when a guild member levels up." },
        { key = "welcomeNew", label = "Welcome new members", def = false, desc = "Greets new members in guild chat with the Discord link." },
    } },
}
ns.NOTICE_GROUPS = GROUPS

local function value(item)
    if item.get then return item.get() and true or false end
    local v = S()[item.key]
    if v == nil then return item.def end
    return v and true or false
end
local function setValue(item, v)
    if item.set then item.set(v) else S()[item.key] = v end
end

ns.RegisterPage({
    ["key"] = "notices", title = "Notifications", order = 0.6,
    ["sub"] = "Choose which notices VPS Hub shows you",
    build = function(p)
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(550, 1)
        scroll:SetScrollChild(content)
        scroll:SetScript("OnSizeChanged", function(_, width) if width > 0 then content:SetWidth(width) end end)
        p.toggles, p.heads = {}, {}
        local y = 0
        local intro = K.Text(content, 11, C.muted)
        intro:SetPoint("TOPLEFT", 4, 0)
        intro:SetPoint("RIGHT", -4, 0)
        intro:SetJustifyH("LEFT")
        intro:SetWordWrap(true)
        intro:SetText(L["Most notices start switched off so the add-on stays calm. Switch on only the ones you want."])
        y = 34
        for _, g in ipairs(GROUPS) do
            local head = K.Title(content, 14, C.text)
            head:SetPoint("TOPLEFT", 4, -y)
            head:SetText(L[g.title])
            head.officer = g.officer
            p.heads[#p.heads + 1] = head
            y = y + 26
            for _, item in ipairs(g.items) do
                local t = K.Toggle(content, L[item.label], function() return value(item) end, function(v) setValue(item, v) end,
                    item.desc and L[item.desc] or nil)
                t:SetPoint("TOPLEFT", 12, -y)
                if K.SkinToggle then K.SkinToggle(t) end
                t.officer = g.officer
                p.toggles[#p.toggles + 1] = t
                y = y + (item.desc and 42 or 28)
            end
            y = y + 10
        end
        content:SetHeight(y)
    end,
    refresh = function(p)
        local officer = (ns.isOfficer and ns.isOfficer()) or (CanGuildInvite and CanGuildInvite())
        for _, t in ipairs(p.toggles or {}) do
            if t.Refresh then t:Refresh() end
            if t.officer then t:SetAlpha(officer and 1 or 0.4) t:EnableMouse(officer and true or false) end
        end
    end,
})
ns.slash.avisos = function() ns.ShowPage("notices") end
ns.slash.notices = ns.slash.avisos
