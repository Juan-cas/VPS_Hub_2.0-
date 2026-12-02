-- Ported from the original VPS Hub recommendations catalog.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local project="https://www.curseforge.com/wow/addons/"
local search="https://www.curseforge.com/wow/search?class=addons&search="
local categories={
    {"Interface",{
        {"Bagnon","Combines bags and adds inventory search.","bagnon"},
        {"OpenMap","Improves world map navigation and zoom.","openmap"},
        {"MinimapButtonButton","Groups minimap icons into one button.","minimapbuttonbutton"},
        {"MoveAny","Moves, resizes and hides interface elements.","moveany"},
        {"Leatrix Plus","Adds interface settings and quality-of-life options.","leatrix-plus"},
        {"Dialogue UI","Redesigns NPC dialogue and quest windows.","dialogueui"},
    }},
    {"Combat",{
        {"GTFO","Sounds an alert when you take avoidable environmental damage.","gtfo"},
        {"Deadly Boss Mods (DBM)","Boss ability alerts and timers.","deadly-boss-mods"},
        {"BigWigs","Customizable boss alerts and timers.","bigwigs"},
        {"LittleWigs","Five-player dungeon encounters. Requires BigWigs.","littlewigs"},
        {"Dungeon Journal","Shows dungeon bosses, loot and quests.","dungeonjournal"},
        {"Pawn","Compares gear using stat weights.","pawn"},
        {"Five Second Rule","Shows when mana regeneration resumes after casting.","fivesecondrule-by-helmer"},
        {"Dungeon Maps Navigation","Maps with your position, floors, bosses and loot. By Stiven_RS.",nil,"Dungeon+Maps+Navigation"},
        {"Pro Item Forever","Helps compare gear in Forever.",nil,"Pro+Item+Forever"},
    }},
    {"Quests and leveling",{
        {"Questie","Shows quests, objectives and locations on the map.","questie"},
        {"Attune","Tracks dungeon and raid attunement requirements.","attune"},
        {"Forever Loot Sparkles","Highlights loot, herbs and mining nodes.","forever-loot-sparkles"},
        {"LayerSwap","Shows your layer and helps you join other players.","layer"},
        {"What's Training?","Shows trainable abilities and upcoming skills.","whats-training"},
    }},
    {"Gold and professions",{
        {"Auctionator","Helps check prices and trade on the auction house.","auctionator"},
        {"GatherLite","Tracks gathering nodes on the map.",nil,"GatherLite"},
        {"SkillUp Forever","Helps plan profession leveling.",nil,"SkillUp+Forever"},
    }},
}
-- Use the addon's declared icon when available, even if the addon is disabled.
local icons={
    ["Bagnon"]={"Bagnon","INV_Misc_Bag_10"},["OpenMap"]={"OpenMap","INV_Misc_Map_01"},
    ["MinimapButtonButton"]={"MinimapButtonButton","INV_Misc_Spyglass_02"},["MoveAny"]={"MoveAny","INV_Misc_Gear_01"},
    ["Leatrix Plus"]={"Leatrix_Plus","INV_Misc_Gear_01"},["Dialogue UI"]={"DialogueUI","INV_Letter_15"},
    ["GTFO"]={"GTFO","Spell_Fire_Fire"},["Deadly Boss Mods (DBM)"]={"DBM-Core","INV_Misc_Bone_HumanSkull_01"},
    ["BigWigs"]={"BigWigs","INV_Misc_Head_Dragon_01"},["LittleWigs"]={"LittleWigs","INV_Misc_Key_14"},
    ["Dungeon Journal"]={"ForeverDungeonJournal","INV_Misc_Book_09"},["Pawn"]={"Pawn","INV_Chest_Plate04"},
    ["Five Second Rule"]={"FiveSecondRule","INV_Potion_76"},["Dungeon Maps Navigation"]={"DungeonMapsNavigation","INV_Misc_Map_01"},
    ["Pro Item Forever"]={"ProItemForever","INV_Misc_Gem_Sapphire_02"},["Questie"]={"Questie","INV_Misc_Note_01"},
    ["Attune"]={"Attune","INV_Misc_Key_14"},["Forever Loot Sparkles"]={"ForeverLootSparkles","INV_Misc_Gem_Diamond_02"},
    ["LayerSwap"]={"LayerSwap","Spell_Arcane_TeleportOrgrimmar"},["What's Training?"]={"WhatsTraining","INV_Misc_Book_09"},
    ["Auctionator"]={"Auctionator","INV_Misc_Coin_01"},["GatherLite"]={"GatherLite","Trade_Mining"},
    ["SkillUp Forever"]={"SkillUpForever","Trade_BlackSmithing"}
}
local advice={
    {"Getting started","Questie, Bagnon, Leatrix Plus and What's Training?"},
    {"Dungeons and raids","DBM or BigWigs + LittleWigs, GTFO and Dungeon Journal."},
    {"Gold and professions","Auctionator, GatherLite and SkillUp Forever."},
    {"Gear","Pawn and Pro Item Forever can help. Check the stat priorities for your class."},
    {"Forever compatibility","Choose a file compatible with WoW Forever on CurseForge."},
    {"Boss alerts","Choose DBM or BigWigs. LittleWigs requires BigWigs."},
    {"Minimap","MinimapButtonButton may conflict with EllesmereUI."},
    {"Dungeon Maps Navigation","Thanks to Nalteo for sharing xenulias’s video."},
}

local function addonIcon(name)
    local icon = icons[name]
    local metadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
    local ok, value
    if metadata then ok, value = pcall(metadata, icon[1], "IconTexture") end
    if ok and value and value ~= "" then return tonumber(value) or value end
    return "Interface\\Icons\\" .. icon[2]
end

local selected = 1
local function draw(p)
    local category = categories[selected]
    for _, row in ipairs(p.rows) do row:Hide() end
    p.scroll:SetVerticalScroll(0)
    for i, entry in ipairs(category and category[2] or advice) do
        local row = p.rows[i]
        row.title:SetText(L[entry[1]])
        row.description:SetText(L[entry[2]])
        if category then
            row.link = entry[3] and (project .. entry[3]) or (search .. entry[4])
            row.icon:SetTexture(addonIcon(entry[1]))
        else
            row.link = nil
            row.icon:SetTexture(ns.ICONS.discover or ns.ICONS.home)
        end
        row.copy:SetShown(row.link ~= nil)
        row:Show()
    end
    p.content:SetHeight(math.max(1, #(category and category[2] or advice) * 66))
end

ns.RegisterPage({
    key = "recommendedaddons", title = "Recommended addons", order = 0.6,
    sub = "Addons selected by Viejos pero Sabrosos",
    build = function(p)
        local tabs = {}
        for i, category in ipairs(categories) do tabs[i] = { key = i, text = L[category[1]] } end
        tabs[#tabs + 1] = { key = #categories + 1, text = L["Tips"] }
        local segments = K.Segments(p, tabs, function(i) selected = i draw(p) end, 620)
        segments:SetPoint("TOPLEFT", 0, 0)

        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, -36)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(600, 1)
        scroll:SetScrollChild(content)
        scroll:SetScript("OnSizeChanged", function(self, width) if width > 0 then content:SetWidth(width) end end)
        p.scroll, p.content, p.rows = scroll, content, {}
        for i = 1, math.max(#categories[1][2], #categories[2][2], #categories[3][2], #categories[4][2], #advice) do
            local row = CreateFrame("Frame", nil, content)
            row:SetPoint("TOPLEFT", 0, -(i - 1) * 66)
            row:SetPoint("RIGHT", 0, 0)
            row:SetHeight(60)
            K.Fill(row, C.panel)
            K.Border(row, C.line)
            if K.ApplySkin then K.ApplySkin(row, "panel", C.panel) end
            row.icon = row:CreateTexture(nil, "ARTWORK")
            row.icon:SetSize(28, 28)
            row.icon:SetPoint("LEFT", 12, 0)
            row.title = K.Title(row, 13, C.text)
            row.title:SetPoint("TOPLEFT", 52, -9)
            row.description = K.Text(row, 11, C.muted)
            row.description:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
            row.description:SetPoint("RIGHT", -126, 0)
            row.description:SetWordWrap(true)
            row.copy = K.Button(row, L["Copy link"], 108, 24, "ghost", function()
                if row.link and ns.Bugs and ns.Bugs.ShowCopy then ns.Bugs.ShowCopy(row.link) end
            end)
            row.copy:SetPoint("RIGHT", -10, 0)
            p.rows[i] = row
        end
        segments:Select(selected)
    end,
    refresh = draw,
})
