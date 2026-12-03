-- Modified by Messihas and Momon for VPS Hub on 2026-11-30; see CHANGES.md. Upstream: OASIS 0.6.715.
-- Modified for VPS Hub, an independent fork of OASIS 0.6.715 (2026-11-30).
-- VPS Hub welcome screen and legacy section settings.
local ADDON, ns = ...
local L = ns.L
local K, C = ns.K, ns.K.C

local U = {}
ns.UpdateStart = U
local function S() return ns.db.settings end

local win
local function relayout()
    if ns.LayoutNav then pcall(ns.LayoutNav) end
    if ns.UpdateMiniBar then pcall(ns.UpdateMiniBar) end
end
-- turn everything on: including the sections hidden by "essentials"/focus
function U.AllOn()
    local s = S()
    s.hiddenPages, s.focusHidden, s.simpleHidden, s.simpleMode = {}, nil, nil, nil
    if ns.Discover and ns.Discover.Calm and s.calmStart then pcall(ns.Discover.Calm, false) end
    relayout()
end
function U.Minimal()
    U.AllOn()
    if ns.Onboarding and ns.Onboarding.Simple then pcall(ns.Onboarding.Simple) end
    relayout()
end
function U.Focus(key)
    U.AllOn()
    if ns.Discover and ns.Discover.ApplyInterests then pcall(ns.Discover.ApplyInterests, { [key] = true }) end
end

local function build()
    local f = CreateFrame("Frame", "VPSHubUpdateStart", UIParent)
    f:SetSize(580, 320)
    f:SetPoint("CENTER", 0, 40)
    f:SetFrameStrata("FULLSCREEN_DIALOG")
    f:SetToplevel(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    local veil = CreateFrame("Frame", nil, UIParent)
    veil:SetAllPoints(UIParent)
    veil:SetFrameStrata("FULLSCREEN_DIALOG")
    K.Fill(veil, { 0, 0, 0, 0.62 })
    veil:Hide()
    f.veil = veil
    f:HookScript("OnHide", function() veil:Hide() end)

    local radius = 16
    local glass = ns.Insta and ns.Insta.Glass
    if not (glass and pcall(glass, f, { 0.035, 0.035, 0.045, 0.97 }, { 1, 1, 1, 0.08 }, radius)) then
        K.Fill(f, { 0.035, 0.035, 0.045, 0.97 })
        K.Border(f, C.line)
    end
    for _, half in ipairs({ { "TOP", 0, 0.5, "tl", "tr" }, { "BOTTOM", 0.5, 1, "bl", "br" } }) do
        local art = f:CreateTexture(nil, "ARTWORK", nil, -8)
        art:SetPoint(half[1] .. "LEFT", 1, half[1] == "TOP" and -1 or 1)
        art:SetPoint("RIGHT", -1, 0)
        art:SetPoint(half[1] == "TOP" and "BOTTOM" or "TOP", f, "CENTER")
        art:SetTexture(ns.MEDIA .. "art\\updatebg")
        art:SetTexCoord(0, 1, half[2], half[3])
        art:SetAlpha(0.22)
        if K.RoundMask then pcall(K.RoundMask, art, f, radius, { half[4], half[5] }) end
    end
    if K.DotGrid then f.dots = K.DotGrid(f, 0.04, 10) end
    if K.FrameLines then f.frameLines = K.FrameLines(f, radius) end
    if ns.ART and K.ImageFrame then
        local ok, frame = pcall(K.ImageFrame, f, 0.3)
        if ok and frame then
            f.imageFrame = frame
            if K.ApplyFrameStyle then K.ApplyFrameStyle(f) end
        end
    end
    if not S().noAnim and K.Embers then
        f.embers = K.Embers(f, { n = 20, col = C.accent, level = 1, size = 6, speed = 12, alpha = 0.7 })
    end

    local logo = f:CreateTexture(nil, "ARTWORK")
    logo:SetTexture(ns.MEDIA .. "logo64")
    logo:SetSize(52, 52)
    logo:SetPoint("TOP", 0, -26)

    local title = K.Title(f, 32, C.text)
    title:SetPoint("TOP", logo, "BOTTOM", 0, -15)
    title:SetText("VPS HUB 3.0")

    local subtitle = K.Text(f, 17, C.text, "CENTER")
    subtitle:SetPoint("TOP", title, "BOTTOM", 0, -12)
    subtitle:SetWidth(500)
    subtitle:SetWordWrap(true)
    subtitle:SetText(L["One addon to rule them all."])

    local begin = K.Button(f, L["Begin"], 172, 32, "primary", function()
        f:Hide()
        if ns.OpenMain then ns.OpenMain() end
    end)
    begin:SetPoint("TOP", subtitle, "BOTTOM", 0, -22)

    local note = K.Text(f, 12, C.muted, "CENTER")
    note:SetPoint("BOTTOM", 0, 25)
    note:SetWidth(500)
    note:SetWordWrap(true)
    note:SetText(L["An Oasis fork created by Messihas and Momon. We hope you enjoy it. The years go by, the DPS stays."])

    local close = K.CloseButton(f, function() f:Hide() end, L["Close"])
    close:SetPoint("TOPRIGHT", -8, -8)
    ns.EscClose("VPSHubUpdateStart")
    return f
end

function U.Show()
    if ns.inCombat() then return end
    win = win or build()
    win:Show()
    win.veil:SetFrameLevel(math.max(0, win:GetFrameLevel() - 1))
    win.veil:SetAlpha(1)
    win.veil:Show()
    win:Raise()
    if not S().noAnim then
        if K.Tween then
            win.veil:SetAlpha(0)
            K.Tween(win.veil, 0.25, function(q) win.veil:SetAlpha(q) end)
        end
        if K.FadeIn then K.FadeIn(win, 0, 12) end
    end
    S().vpsWelcome3Seen = true
end
ns.slash.start = U.Show

local function maybeWelcome()
    if not S().vpsWelcome3Seen and not ns.inCombat() then U.Show() end
end

-- Open the full navigation on first login after upgrading from the section picker.
ns.Listen("LOGIN", function()
    local s = S()
    if not s.groupedNavigationMigrated then
        U.AllOn()
        s.groupedNavigationMigrated = true
    end
    s.onboarded = true
    s.interestsDone = s.interestsDone or ns.now()
    s.startVersion = ns.version
    if not s.vpsWelcome3Seen then ns.After(3, maybeWelcome) end
end)
ns.On("PLAYER_REGEN_ENABLED", function()
    if ns.db then maybeWelcome() end
end)

ns.On("PLAYER_REGEN_DISABLED", function() if win then win:Hide() end end)
