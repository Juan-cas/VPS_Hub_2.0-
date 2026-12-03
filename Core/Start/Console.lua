-- Console page: quality-of-life console variables (CVars) with one click.
-- Each row shows the current value, applies the suggested one, restores the game default,
-- or copies the /console line. Unknown CVars in this client disable their row.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local sections = {
    {
        title = "Graphics and view",
        items = {
            { cvar = "groundEffectDensity", value = "200", title = "More grass and plants", text = "Raises the amount of grass and small plants on the ground." },
            { cvar = "groundEffectDist", value = "500", title = "Grass further away", text = "Shows ground plants up to a greater distance." },
            { cvar = "groundEffectFade", value = "370", title = "Smoother grass fade", text = "Ground plants fade out further away instead of popping." },
            { cvar = "farclip", value = "10000", title = "Maximum view distance", text = "Draws terrain and buildings much further away. Costs performance on older PCs." },
            { cvar = "terrainLodDist", value = "1000", title = "Detailed terrain further away", text = "Keeps terrain detail at a longer distance." },
            { cvar = "lodObjectCullSize", value = "20", title = "Small objects stay visible", text = "Small objects are hidden later when far away." },
            { cvar = "lodObjectFadeScale", value = "200", title = "Objects fade further away", text = "Trees and objects fade out at a greater distance." },
            { cvar = "ResampleAlwaysSharpen", value = "0.2", title = "Sharper image", text = "Sharpens the picture. Maximum 1; lower it if you see noise." },
            { cvar = "reflectionMode", value = "3", title = "Best water reflections", text = "Highest reflection quality on water." },
            { cvar = "weatherDensity", value = "3", title = "Full weather effects", text = "Rain and snow at full density." },
            { cvar = "ffxGlow", value = "0", title = "No glow (bloom)", text = "Turns off the bright glow effect for a cleaner image." },
        },
    },
    {
        title = "Camera",
        items = {
            { cvar = "cameraDistanceMaxZoomFactor", value = "4", title = "Zoom out further", text = "Lets the camera go much further back. Game default 2.6." },
            { cvar = "cameraSmoothStyle", value = "0", title = "Camera does not turn by itself", text = "The camera stays where you leave it while you walk." },
        },
    },
    {
        title = "Combat and nameplates",
        items = {
            { cvar = "nameplateShowEnemies", value = "1", title = "Always show enemy nameplates", text = "Enemy nameplates stay on, needed for the mouseover macros." },
            { cvar = "nameplateMotion", value = "1", title = "Stacked nameplates", text = "Nameplates stack instead of overlapping, so you can point at each enemy." },
            { cvar = "nameplateMaxDistance", value = "41", title = "Nameplates further away", text = "Shows enemy nameplates from further away." },
            { cvar = "ActionButtonUseKeyDown", value = "1", title = "Cast on key press", text = "Spells go off when you press the key, not when you release it." },
            { cvar = "autoSelfCast", value = "1", title = "Automatic self cast", text = "Friendly spells land on you if you have no friendly target." },
            { cvar = "showTargetOfTarget", value = "1", title = "Target of target", text = "Shows who your target is attacking." },
        },
    },
    {
        title = "Comfort",
        items = {
            { cvar = "autoLootDefault", value = "1", title = "Auto loot", text = "Picks up all loot without clicking each item." },
            { cvar = "lootUnderMouse", value = "1", title = "Loot window at the mouse", text = "Opens the loot window where your mouse is." },
            { cvar = "showInGameNavigation", value = "1", title = "Quest marker on screen", text = "Shows the quest waypoint in the world, not only on the map." },
            { cvar = "Sound_EnableErrorSpeech", value = "0", title = "Silence error voices", text = "No more 'Not enough mana' or 'Out of range' voice lines." },
            { cvar = "maxfpsbk", value = "30", title = "Fewer FPS in the background", text = "Limits frames per second while WoW is not the active window." },
        },
    },
}

local function getCVar(name)
    if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
    return GetCVar and GetCVar(name)
end
local function defaultCVar(name)
    if C_CVar and C_CVar.GetCVarDefault then return C_CVar.GetCVarDefault(name) end
    return GetCVarDefault and GetCVarDefault(name)
end
local function setCVar(name, value)
    if InCombatLockdown and InCombatLockdown() then ns.print(L["Not possible in combat."]) return end
    local set = (C_CVar and C_CVar.SetCVar) or SetCVar
    if not set then return end
    local ok = pcall(set, name, value)
    if not ok then ns.print(L["Could not change this setting"]) end
end
local function same(a, b)
    if a == nil or b == nil then return false end
    local na, nb = tonumber(a), tonumber(b)
    if na and nb then return math.abs(na - nb) < 1e-6 end
    return tostring(a) == tostring(b)
end

ns.RegisterPage({
    ["key"] = "console", title = "Console", order = 4.995,
    ["sub"] = "Game settings that improve quality of life, with one click",
    build = function(p)
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, 0)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(550, 1)
        scroll:SetScrollChild(content)
        scroll:SetScript("OnSizeChanged", function(_, width) if width > 0 then content:SetWidth(width) end end)
        p.rows = {}
        local y = 0
        local intro = K.Text(content, 11, C.muted)
        intro:SetPoint("TOPLEFT", 4, -y)
        intro:SetPoint("RIGHT", -4, 0)
        intro:SetWordWrap(true)
        intro:SetText(L["Changes are saved by the game for this account. 'Default' puts back the game's own value."])
        y = y + 34
        for _, section in ipairs(sections) do
            local head = K.Title(content, 14, C.text)
            head:SetPoint("TOPLEFT", 4, -y)
            head:SetText(L[section.title])
            y = y + 24
            for _, item in ipairs(section.items) do
                local row = CreateFrame("Frame", nil, content)
                row:SetPoint("TOPLEFT", 0, -y)
                row:SetPoint("RIGHT", 0, 0)
                row:SetHeight(62)
                K.Fill(row, C.panel)
                K.Border(row, C.line)
                if K.ApplySkin then K.ApplySkin(row, "panel", C.panel) end
                row.title = K.Title(row, 13, C.text)
                row.title:SetPoint("TOPLEFT", 12, -8)
                row.description = K.Text(row, 11, C.muted)
                row.description:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -3)
                row.description:SetPoint("RIGHT", -260, 0)
                row.description:SetWordWrap(true)
                row.value = K.Text(row, 10, C.muted)
                row.value:SetPoint("BOTTOMLEFT", 12, 6)
                row.apply = K.Button(row, L["Apply"], 70, 24, "primary", function()
                    setCVar(item.cvar, item.value)
                    if p.refresh then p.refresh(p) end
                end)
                row.apply:SetPoint("RIGHT", -8, 0)
                row.reset = K.Button(row, L["Default"], 78, 24, "ghost", function()
                    local d = defaultCVar(item.cvar)
                    if d then setCVar(item.cvar, d) end
                    if p.refresh then p.refresh(p) end
                end)
                row.reset:SetPoint("RIGHT", row.apply, "LEFT", -6, 0)
                row.copy = K.Button(row, L["Copy"], 70, 24, "ghost", function()
                    if ns.Bugs and ns.Bugs.ShowCopy then ns.Bugs.ShowCopy("/console " .. item.cvar .. " " .. item.value) end
                end)
                row.copy:SetPoint("RIGHT", row.reset, "LEFT", -6, 0)
                row.item = item
                p.rows[#p.rows + 1] = row
                y = y + 68
            end
            y = y + 8
        end
        content:SetHeight(math.max(30, y))
    end,
    refresh = function(p)
        for _, row in ipairs(p.rows or {}) do
            local item = row.item
            local cur = getCVar(item.cvar)
            row.title:SetText(L[item.title])
            if cur == nil then
                row.description:SetText(L["This setting does not exist in your client"])
                row.value:SetText(item.cvar)
            else
                row.description:SetText(L[item.text])
                local mark = same(cur, item.value) and ("|cff6fdc6f" .. L["applied"] .. "|r") or ""
                row.value:SetText(("%s · %s %s · %s %s  %s"):format(item.cvar, L["now"], tostring(cur), L["suggested"], item.value, mark))
            end
            row.apply:SetEnabled(cur ~= nil and not same(cur, item.value))
            row.reset:SetEnabled(cur ~= nil)
            row.copy:SetEnabled(true)
        end
    end,
})
ns.slash.consola = function() ns.ShowPage("console") end
ns.slash.console = ns.slash.consola
