-- VPS Hub: guía de uso (basada en la guía de Messihas). Entrada propia en el lateral.
-- Texto en español: es el idioma de la hermandad. Cada tarjeta con página tiene un botón "Abrir".
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local GUIDES = {
    {
        title = "Getting started",
        items = {
            { title = "Open VPS Hub", text = "Type /vps or /vpshub, or click the minimap button. Use the sections you need and enable the notifications you want." },
            { title = "Navigation", text = "The sidebar has seven sections. Opening a section shows its pages across the top. Some pages have their own tabs. Use sidebar search to jump to a page." },
            { page = "modules", title = "Show the pages you use", text = "In Help and settings, open Modules to show or hide pages, manage optional modules, and choose a background refresh frequency." },
            { title = "Looking for something specific?", text = "For quests and entrances, open Dungeons. For a party, use Group Finder. To sign up for a raid, open Events under Raid. To vote, open Polls under Guild." },
            { title = "Shared information", text = "Much of the information comes from members who have shared data through the addon. Raid leaders and officers have additional actions." },
        },
    },
    {
        title = "Home",
        items = {
            { page = "board", title = "Noticeboard", text = "Post guild messages about requests, offers, or dates. The Goals tab lists shared projects, their steps and materials, and lets you record contributions." },
            { page = "home", title = "Dashboard", text = "See guild activity and shortcuts. Open the relevant page to sign up or manage an activity." },
        },
    },
    {
        title = "My character",
        items = {
            { page = "insta", title = "Profile", text = "Your character profile includes stats, journal, achievements, adventures, weekly tasks, professions and reputation. VPS Hub rank and rewards are separate from guild rank." },
            { page = "cheapup", title = "Cheap Upgrades", text = "Open the Auction House and scan. Select a specialization, optionally set a price limit, and compare upgrades by slot, improvement and price. Check the exact price and suffix before buying. /vps mejoras opens this page." },
            { page = "bags", title = "Bags and alts", text = "Find items across your characters’ bags and banks. Log in on each alt and open its bank to refresh its saved inventory." },
        },
    },
    {
        title = "Dungeons and groups",
        items = {
            { page = "dungeons", title = "Dungeons", text = "View levels, bosses, loot, quests, requirements and maps. The group button opens Group Finder. Use Events to schedule a run." },
            { page = "groups", title = "Group finder", text = "Choose a category and role, request a spot, and wait for an invitation. To host, create a group, review requests, invite players and close the listing when full." },
            { page = "party", title = "My group", text = "See your current party and shared quests. Ask a member to share a quest. Paladin blessings and rolls may also be available." },
            { page = "social", title = "Quest together", text = "Find guild members on the same quests and whisper them to form a party. You can receive a notification when someone accepts the same quest." },
            { page = "questitems", title = "Quest items", text = "Find people who offer a quest item or mark items you can share. Check whether the item is tradeable before arranging a trade." },
        },
    },
    {
        title = "Raid",
        items = {
            { page = "raid", title = "Events", text = "Open an event, check the date, instance and spots, then sign up with your role. A signup requests a spot. Loot, soft reserves, rules and lockouts have their own tabs." },
            { page = "kader", title = "Raid roster", text = "Manage fixed teams, starters, substitutes and absences. Sign up for individual events as usual." },
            { page = "tactics", title = "Preparation", text = "Review tactics by boss and role, the tactics map, personal readiness, buffs and attempt reports." },
            { page = "fight", title = "Combat rankings", text = "Review recorded damage, healing and damage taken. The figures depend on the combat data available." },
            { page = "raidlead", title = "Raid leadership", text = "With permission, create events, assign groups, manage loot and points, and check raid readiness." },
        },
    },
    {
        title = "Guild",
        items = {
            { page = "radar", title = "Members", text = "Browse guild members and shared profiles. Search by name, zone or profession." },
            { page = "polls", title = "Polls", text = "Open an active poll and cast one vote. Authorized users can create polls with up to six options and enable secret voting. Use Events to sign up for raids." },
            { page = "bank", title = "Guild bank", text = "Browse guild bank tabs, stocks and activity. Use the in-game bank to deposit or withdraw." },
            { page = "admin", title = "Management", text = "Guild and addon administration tools are available to officers." },
        },
    },
    {
        title = "Help and settings",
        items = {
            { page = "gamehelp", title = "Game helpers", text = "Find quest, vendor, repair, game chat and client options, plus macros and talent builds." },
            { page = "notices", title = "Notifications", text = "Choose notifications for logins, groups, raids, loot, trade, polls and goals." },
            { page = "modules", title = "Modules", text = "Show or hide pages independently of optional modules. Module changes take effect after reloading." },
            { page = "uiscale", title = "Interface", text = "Set the global scale as low as 40%, adjust individual UI elements, apply a preset or share your settings." },
            { title = "Settings", text = "Use the gear icon for appearance, windows, minimap, sound, privacy and performance settings. These settings are personal." },
            { title = "If things feel slow", text = "Type /vps perf 60 and play for a minute to record a performance sample." },
        },
    },
}

local function canOpen(key)
    return key and ns.PageVisible and ns.PageVisible(key)
end

local PAD = 12
local function layout(p, width)
    if not p.rows or width <= 0 then return end
    local y = 0
    for _, e in ipairs(p.entries) do
        if e.head then
            e.head:ClearAllPoints()
            e.head:SetPoint("TOPLEFT", p.content, "TOPLEFT", 4, -y)
            y = y + 24
        else
            local row = e.row
            local hasBtn = row.open and row.open:IsShown()
            local tw = width - PAD * 2 - (hasBtn and 90 or 0)
            row.title:SetWidth(tw)
            row.text:SetWidth(tw)
            local h = 8 + row.title:GetStringHeight() + 4 + row.text:GetStringHeight() + 10
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", p.content, "TOPLEFT", 0, -y)
            row:SetSize(width, math.max(40, h))
            y = y + row:GetHeight() + 6
        end
    end
    p.content:SetHeight(y + 10)
end

ns.RegisterPage({
    ["key"] = "guide", title = "Addon Guide", order = 4.99,
    ["sub"] = "How to use VPS Hub",
    build = function(p)
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(550, 1)
        scroll:SetScrollChild(content)
        p.content = content
        p.rows, p.entries = {}, {}
        for _, section in ipairs(GUIDES) do
            local head = K.Title(content, 14, C.text)
            head:SetText(L[section.title])
            p.entries[#p.entries + 1] = { head = head }
            for _, item in ipairs(section.items) do
                local row = CreateFrame("Frame", nil, content)
                K.Fill(row, C.panel)
                K.Border(row, C.line)
                row.title = K.Title(row, 13, C.text)
                row.title:SetPoint("TOPLEFT", PAD, -8)
                row.title:SetJustifyH("LEFT")
                row.title:SetText(L[item.title])
                row.text = K.Text(row, 11, C.muted)
                row.text:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
                row.text:SetJustifyH("LEFT")
                row.text:SetWordWrap(true)
                row.text:SetText(L[item.text])
                if item.page then
                    row.open = K.Button(row, L["Open"], 76, 24, "ghost", function() ns.ShowPage(item.page) end)
                    row.open:SetPoint("TOPRIGHT", -PAD, -10)
                    row.page = item.page
                end
                p.rows[#p.rows + 1] = row
                p.entries[#p.entries + 1] = { row = row }
            end
        end
        scroll:SetScript("OnSizeChanged", function(_, width)
            if width and width > 0 then content:SetWidth(width) layout(p, width) end
        end)
        p.scroll = scroll
    end,
    refresh = function(p)
        for _, row in ipairs(p.rows or {}) do
            if row.open then row.open:SetShown(canOpen(row.page) and true or false) end
        end
        local w = p.scroll and p.scroll:GetWidth() or 0
        if w > 0 then layout(p, w) end
    end,
})
