-- Modified by Messihas and Momon for VPS Hub on 2026-11-30; see CHANGES.md. Upstream: OASIS 0.6.715.
-- Modified for VPS Hub, an independent fork of OASIS 0.6.715 (2026-11-30).
-- Oasis - Guild care (guild leadership only): inactive, applicants, recruiting, gear, attendance,
-- log, ban list, export, emblem. Everything with cooldowns - nothing goes out automatically.
local ADDON, ns = ...
ns.ModuleFile("VPSHub_GuildManagement", function()   -- Guild care module (can be disabled, see ModuleLoader.lua)
local L = ns.L
local K, C = ns.K, ns.K.C
local O = ns.Officer

if ns.ICONS then ns.ICONS.officer = ns.MEDIA .. "icons\\rights" end

local TABS = {
    { key = "inactive", text = "Purge" }, { key = "protected", text = "Protected" }, { key = "psettings", text = "Purge settings" }, { key = "recruits", text = "Applicants" }, { key = "ads", text = "Ads" }, { key = "find", text = "Find players" }, { key = "rstats", text = "Settings & stats" },
    { key = "gear", text = "Gear" }, { key = "attend", text = "Attendance" }, { key = "audit", text = "Log" },
    { key = "bans", text = "Ban list" }, { key = "sndmute", text = "Sound mute" }, { key = "export", text = "Export" }, { key = "crest", text = "Crest" },
}
local page
local function S() return ns.db.settings end
O.frames = {}
-- guild care lives in guild leadership: always redraw the currently open page
function O.Refresh() ns.RefreshPage(ns.CurrentPage and ns.CurrentPage() or "admin") end
local function cname(name, class)
    if ns.Radar and ns.Radar.Colored then return ns.Radar.Colored(name) end
    return ns.colorName(name, class)
end
local function fmtAgo(sec)
    local d = math.floor(sec / 86400)
    if d >= 1 then return (L["%d days ago"]):format(d) end
    local h = math.floor(sec / 3600)
    if h >= 1 then return (L["%dh ago"]):format(h) end
    return L["just now"]
end
-- prefill chat line with a command (pressing Enter = you decide)
local function prefill(text)
    if ChatFrame_OpenChat then ChatFrame_OpenChat(text) end
end
local function smallBtn(parent, text, w, fn, color)
    local b = K.Button(parent, text, w or 80, 20, "ghost", fn)
    if color then b.label:SetTextColor(color[1], color[2], color[3]) end
    return b
end
local function input(parent, w, ph, fn)
    local e = K.Input(parent, w, ph, fn)
    return e
end
-- simple list with columns
local function makeList(parent, top, rowH, cols, fill, extra)
    local list = K.List(parent, rowH or 28, function(l)
        local r = K.Row(l)
        for _, c in ipairs(cols) do r:Col(c[1], c[2], c[3], c[4] or 12, c[5] or C.text, c[6]) end
        if extra then extra(r) end
        return r
    end, fill)
    list:SetPoint("TOPLEFT", 0, top)
    list:SetPoint("BOTTOMRIGHT", 0, 0)
    return list
end
local function heads(parent, y, defs)
    for _, d in ipairs(defs) do
        local t = K.Text(parent, 10, C.dim)
        t:SetPoint("TOPLEFT", d[2], y)
        t:SetText(K.Upper(L[d[1]]))
    end
end

------------------------------------------------------------------------
-- Inactive
------------------------------------------------------------------------
local BUILD, REFRESH = {}, {}

-- VPS (from VPS Hermandad): who must never be suggested for removal
-- Words members and officers usually put in notes when someone must stay although inactive.
-- Single words only count as whole words ("alt" does not match "Walter"); phrases match anywhere.
local DEFAULT_KEYWORDS = table.concat({
    -- holidays / away
    "vacaciones", "vacación", "vacacion", "de viaje", "viaje", "viajando", "ausente", "ausencia", "permiso", "baja", "licencia",
    "descanso", "pausa", "volveré", "volvere", "vuelvo", "vuelve", "regreso", "regresa", "regresaré", "hasta el", "afk largo",
    "trabajo", "trabajando", "estudios", "exámenes", "examenes", "universidad", "mudanza", "hospital", "operación", "operacion",
    "enfermo", "enferma", "enfermedad", "bebé", "bebe", "paternidad", "maternidad", "sin pc", "sin internet", "pc roto",
    "holiday", "holidays", "vacation", "away", "break", "leave", "back on", "back in", "returning", "busy",
    -- explicit keep
    "no expulsar", "no kick", "no echar", "no sacar", "no purgar", "no borrar", "mantener", "conservar", "keep", "dont kick", "don't kick",
    "protegido", "vip", "fundador", "veterano",
    -- alts and bank characters
    "alt", "alter", "alts", "twink", "segundo pj", "personaje de", "pj de", "main", "banco", "bank", "almacén", "almacen", "mula",
}, ", ")
local function myRankIndex() local _, _, i = GetGuildInfo("player") return i end
local function defaultProtectRank()
    local best = 1
    for i = 1, (GuildControlGetNumRanks and GuildControlGetNumRanks() or 0) do
        local rn = " " .. tostring(GuildControlGetRankName(i) or ""):lower()
        if rn:find("consejo") or rn:find("abuelo") or rn:find("master") or rn:find("oficial") or rn:find("officer")
            or rn:find("l[ií]der") or rn:find("%sofi") then best = i - 1 end
    end
    return best
end
local function keywords()
    local out = {}
    for w in tostring(S().kickKeywords or DEFAULT_KEYWORDS):gmatch("[^,]+") do
        w = w:gsub("^%s+", ""):gsub("%s+$", ""):lower()
        if w ~= "" then out[#out + 1] = w end
    end
    return out
end
local function hasWord(text, w)
    if not w:find(" ") then
        return text:find("%f[%w]" .. w:gsub("(%W)", "%%%1") .. "%f[%W]") ~= nil
    end
    return text:find(w, 1, true) ~= nil
end
-- "alt de Juan", "main: Juan" ... -> the other character's name, if it is a guild member
local function noteOwner(m, notes)
    for _, o in ipairs((ns.Radar and ns.Radar.roster) or {}) do
        if o.name ~= m.name then
            local short = tostring(o.name):gsub("%-.*$", ""):lower()
            if #short >= 3 and notes:find("%f[%w]" .. short:gsub("(%W)", "%%%1") .. "%f[%W]") then return o end
        end
    end
end
local function protection(m)
    if ns.isMe and ns.isMe(m.name) then return L["it's you"] end
    local protect = S().protectRank or defaultProtectRank()
    if (m.rankIndex or 99) <= protect then return L["officer rank"] end
    local mine = myRankIndex()
    if mine and (m.rankIndex or 99) <= mine then return L["rank equal or above yours"] end
    if not m.offDays then return L["last login unknown"] end
    local notes = (tostring(m.note or "") .. " " .. tostring(m.onote or "")):lower()
    for _, w in ipairs(keywords()) do
        if hasWord(notes, w) then return (L["note says \"%s\""]):format(w) end
    end
end
O.Protection = protection
-- Split the inactive members into "can be purged" and "protected - check first"
function O.PurgeLists(thr)
    local roster = (ns.Radar and ns.Radar.roster) or {}
    local mainActive = {}
    for _, m in ipairs(roster) do
        local mn = ns.Alts and ns.Alts.Main(m.name) or m.name
        local d = m.online and 0 or (m.offDays or 999)
        if not mainActive[mn] or d < mainActive[mn] then mainActive[mn] = d end
    end
    local purge, keep = {}, {}
    for _, m in ipairs(roster) do
        if not m.online and (m.offDays or 0) >= thr then
            local mn = ns.Alts and ns.Alts.Main(m.name) or m.name
            local e = { name = m.name, class = m.class, rank = m.rank, level = m.level, offDays = m.offDays,
                        note = ((m.note or "") .. (((m.onote or "") ~= "") and (" | " .. m.onote) or "")) }
            local notes = (tostring(m.note or "") .. " " .. tostring(m.onote or "")):lower()
            local why = protection(m)
            local owner = not why and noteOwner(m, notes)
            if why then
                e.why = why
            elseif mn ~= m.name and (mainActive[mn] or 999) < thr then
                e.why = (L["alt of %s (active)"]):format(ns.displayName(mn))
            elseif owner then
                local od = owner.online and 0 or (owner.offDays or 999)
                e.why = od < thr and (L["note names %s (active)"]):format(ns.displayName(owner.name)) or (L["note names %s"]):format(ns.displayName(owner.name))
            end
            if e.why then e.protected = true keep[#keep + 1] = e
            else
                if m.offDays >= thr * 4 then e.tip = L["gone long: remove?"]
                elseif m.offDays >= thr * 2 then e.tip = L["demote?"]
                else e.tip = L["watch"] end
                purge[#purge + 1] = e
            end
        end
    end
    local byDays = function(a, b) return (a.offDays or 0) > (b.offDays or 0) end
    table.sort(purge, byDays) table.sort(keep, byDays)
    return purge, keep
end
BUILD.inactive = function(f)
    local hint = K.Text(f, 11, C.muted)
    hint:SetPoint("TOPLEFT", 0, 0)
    hint:SetText(L["Offline for at least"])
    f.days = input(f, 50, "30", function(t) local n = tonumber(t) if n then S().inactiveDays = math.max(1, n) O.Refresh() end end)
    f.days:SetPoint("LEFT", hint, "RIGHT", 8, 0)
    local t2 = K.Text(f, 11, C.muted)
    t2:SetPoint("LEFT", f.days, "RIGHT", 8, 0)
    t2:SetText(L["days"])
    f.sum = K.Text(f, 11, C.dim, "RIGHT")
    f.sum:SetPoint("TOPRIGHT", -4, -2)
    -- remove several at once: tick them, then one per click (WoW only allows removing by click)
    f.sel = {}
    f.kickSel = smallBtn(f, "", 230, function(self)
        local q = {}
        for _, e in ipairs(f.rows or {}) do if f.sel[e.name] then q[#q + 1] = e.name end end
        if #q == 0 then return end
        if not self.armed or GetTime() - self.armed > 8 then
            self.armed = GetTime()
            self:SetLabel("|cffff5a4a" .. (L["Really remove %d? Click again"]):format(#q) .. "|r")
            return
        end
        self.armed = GetTime()
        local name = q[1]
        -- VPS: GuildUninvite is blocked for add-ons in Forever; the chat line runs it when you press Enter
        if S().purgeRP and ns.PurgeText and ns.SendChat then
            if not f.purgeStarted then f.purgeStarted = true ns.SendChat(ns.PurgeText("start"), "GUILD") end
            ns.SendChat(ns.PurgeText("each", name), "GUILD")
            if #q == 1 then ns.SendChat(ns.PurgeText("done"), "GUILD") f.purgeStarted = nil end
        end
        f.sel[name] = nil
        prefill("/gremove " .. ns.ChatName(name))
        ns.After(3, function() if ns.Radar.RequestRoster then ns.Radar.RequestRoster() end O.Refresh() end)
        O.Refresh()
    end, C.red)
    f.allSel = smallBtn(f, L["Select all"], 110, function()
        local any = false
        for _ in pairs(f.sel) do any = true break end
        f.sel = {}
        if not any then for _, e in ipairs(f.rows or {}) do if not e.protected then f.sel[e.name] = true end end end
        O.Refresh()
    end)
    f.allSel:SetPoint("TOPLEFT", 0, -32)
    f.kickSel:SetPoint("LEFT", f.allSel, "RIGHT", 8, 0)
    f.copy = smallBtn(f, L["Copy list for Discord"], 170, function()
        local lines = {}
        for _, e in ipairs(f.rows or {}) do
            if not e.protected then lines[#lines + 1] = ("%s - %s - %d %s"):format(ns.displayName(e.name), e.rank or "", math.floor(e.offDays or 0), L["days"]) end
        end
        local text = table.concat(lines, "\n")
        if ns.WhisperLog and ns.WhisperLog.Copy then ns.WhisperLog.Copy(L["Copy list for Discord"], text) else ns.OpenChat(text) end
    end)
    f.copy:SetPoint("LEFT", f.kickSel, "RIGHT", 8, 0)
    heads(f, -68, { { "Name", 34 }, { "Rank", 200 }, { "Lvl", 320 }, { "Offline", 360 }, { "Suggestion", 500 } })
    f.list = makeList(f, -84, 28, {
        { "name", 34, 160 }, { "rank", 200, 110, 12, C.muted }, { "lvl", 320, 30, 12, C.muted }, { "off", 360, 130, 12, C.red }, { "tip", 500, 200, 11, C.amber },
    }, function(r, m)
        r.cols.name:SetText(cname(m.name, m.class))
        r.cols.rank:SetText(m.rank or "")
        r.cols.lvl:SetText(m.level or "")
        r.cols.off:SetText((L["%d days"]):format(math.floor(m.offDays or 0)))
        r.cols.tip:SetText(m.tip or "")
        r.dem.name, r.kick.name = m.name, m.name
        r.chk.name, r.chk.protected = m.name, m.protected
        r.chk:SetAlpha(m.protected and 0.3 or 1)
        r.kick:SetAlpha(m.protected and 0.4 or 1)
        r.chk.mark:SetShown(f.sel[m.name] and true or false)
    end, function(r)
        r.chk = CreateFrame("Button", nil, r)
        r.chk:SetSize(16, 16)
        r.chk:SetPoint("LEFT", 10, 0)
        K.Fill(r.chk, C.field)
        K.Border(r.chk, C.line)
        r.chk.mark = r.chk:CreateTexture(nil, "OVERLAY")
        r.chk.mark:SetPoint("TOPLEFT", 3, -3) r.chk.mark:SetPoint("BOTTOMRIGHT", -3, 3)
        r.chk.mark:SetColorTexture(C.red[1], C.red[2], C.red[3], 1)
        r.chk:SetScript("OnClick", function(self)
            local fr = O.frames.inactive
            if fr and not self.protected then fr.sel[self.name] = (not fr.sel[self.name]) or nil end
            O.Refresh()
        end)
        r.dem = smallBtn(r, L["Demote"], 90, function(self) prefill("/gdemote " .. ns.ChatName(self.name)) end)
        r.dem:SetPoint("RIGHT", -100, 0)
        r.kick = smallBtn(r, L["Remove"], 84, function(self) prefill("/gremove " .. ns.ChatName(self.name)) end, C.red)
        r.kick:SetPoint("RIGHT", -10, 0)
    end)
    f.list.empty:SetText(L["Nobody has been offline that long."])
    local foot = K.Text(f, 10, C.dim)
    foot:SetPoint("BOTTOMLEFT", 0, -16)
    foot:SetText(L["The buttons put the command into the chat line - it only runs when you press Enter."])
end
REFRESH.inactive = function(f)
    local thr = S().inactiveDays or 30
    if not f.days:HasFocus() then f.days:SetText(tostring(thr)) end
    local out, keep = O.PurgeLists(thr)
    f.keepCount = #keep
    f.sum:SetText((L["%d to purge · %d protected"]):format(#out, #keep))
    f.rows = out
    local n = 0
    local still = {}
    for _, e in ipairs(out) do if f.sel[e.name] then n = n + 1 still[e.name] = true end end
    f.sel = still
    if not (f.kickSel.armed and GetTime() - f.kickSel.armed < 8) or n == 0 then
        f.kickSel.armed = nil
        f.kickSel:SetLabel(n > 0 and ((L["Remove marked (%d)"]):format(n)) or L["Remove marked"])
    else
        f.kickSel:SetLabel("|cffff5a4a" .. (L["Remove next (%d left)"]):format(n) .. "|r")
    end
    f.kickSel:SetEnabledState(n > 0)
    f.list:SetData(out)
end

------------------------------------------------------------------------
-- Protected inactive members: check them before purging
------------------------------------------------------------------------
BUILD.protected = function(f)
    local hint = K.Text(f, 11, C.muted)
    hint:SetPoint("TOPLEFT", 0, 0)
    hint:SetPoint("RIGHT", -10, 0)
    hint:SetJustifyH("LEFT")
    hint:SetWordWrap(true)
    hint:SetText(L["Inactive for the chosen days but protected: alts of active players, notes with holidays/away/keep words, officers. They are never in the purge list - check them here."])
    f.sum = K.Text(f, 11, C.dim, "RIGHT")
    f.sum:SetPoint("TOPRIGHT", 0, -30)
    heads(f, -46, { { "Name", 10 }, { "Rank", 170 }, { "Offline", 280 }, { "Why protected", 370 } })
    f.list = makeList(f, -62, 40, {
        { "name", 10, 150 }, { "rank", 170, 100, 12, C.muted }, { "off", 280, 80, 12, C.red }, { "why", 370, 260, 11, C.amber },
    }, function(r, m)
        r.cols.name:SetText(cname(m.name, m.class))
        r.cols.rank:SetText(m.rank or "")
        r.cols.off:SetText((L["%d days"]):format(math.floor(m.offDays or 0)))
        r.cols.why:SetText(m.why .. (m.note ~= "" and ("\n|cff9a9a9a" .. m.note .. "|r") or ""))
        r.kick.name, r.wsp.name = m.name, m.name
    end, function(r)
        r.wsp = smallBtn(r, L["Whisper"], 80, function(self) if ns.Whisper then ns.Whisper(self.name) end end)
        r.wsp:SetPoint("RIGHT", -100, 0)
        r.kick = smallBtn(r, L["Remove anyway"], 90, function(self) prefill("/gremove " .. ns.ChatName(self.name)) end, C.red)
        r.kick:SetPoint("RIGHT", -6, 0)
    end)
    f.list.empty:SetText(L["Nobody protected among the inactive members."])
end
REFRESH.protected = function(f)
    local _, keep = O.PurgeLists(S().inactiveDays or 30)
    f.sum:SetText((L["%d protected · offline at least %d days"]):format(#keep, S().inactiveDays or 30))
    f.list:SetData(keep)
end

------------------------------------------------------------------------
-- Applicants + trial
------------------------------------------------------------------------
BUILD.recruits = function(f)
    f.name = input(f, 180, L["Name"], nil)
    f.name:SetPoint("TOPLEFT", 0, 0)
    if K.AttachNameSuggest then pcall(K.AttachNameSuggest, f.name) end
    f.note = input(f, 300, L["Note (class, contact, impression ...)"], nil)
    f.note:SetPoint("LEFT", f.name, "RIGHT", 8, 0)
    local add = K.Button(f, L["Add"], 110, 24, "primary", function()
        local n = f.name:GetText():gsub("^%s+", ""):gsub("%s+$", "")
        if n == "" then return end
        O.SaveRecruit({ name = n, note = f.note:GetText(), st = "app" })
        f.name:SetText("") f.note:SetText("")
        O.Refresh()
    end)
    add:SetPoint("LEFT", f.note, "RIGHT", 8, 0)
    local tl = K.Text(f, 11, C.muted)
    tl:SetPoint("LEFT", add, "RIGHT", 18, 0)
    tl:SetText(L["Trial (days)"])
    f.trial = input(f, 44, "14", function(t) local n = tonumber(t) if n then S().trialDays = math.max(1, n) end end)
    f.trial:SetPoint("LEFT", tl, "RIGHT", 6, 0)
    heads(f, -36, { { "Name", 10 }, { "Status", 170 }, { "Mentor", 290 }, { "Trial", 420 }, { "Note", 540 } })
    f.list = makeList(f, -52, 30, {
        { "name", 10, 150 }, { "pate", 290, 120, 12, C.muted }, { "trial", 420, 110, 12 }, { "note", 540, 260, 11, C.muted },
    }, function(r, rec)
        r.rec = rec
        r.cols.name:SetText(rec.name or "?")
        local st = O.STATUS[1]
        for _, s in ipairs(O.STATUS) do if s[1] == (rec.st or "app") then st = s end end
        r.st.label:SetText(L[st[2]])
        r.st.label:SetTextColor(st[3][1], st[3][2], st[3][3])
        K.SetBorderColor(r.st, st[3])
        r.cols.pate:SetText(rec.pate and ns.displayName(rec.pate) or "|cff555555-|r")
        local left = O.TrialLeft(rec)
        if left then
            r.cols.trial:SetText(left > 0 and ("|cffe8b44a" .. (L["%d days left"]):format(math.ceil(left / 86400)) .. "|r") or ("|cffff5a4a" .. L["over - decide!"] .. "|r"))
        else
            r.cols.trial:SetText("")
        end
        r.cols.note:SetText(rec.note or "")
    end, function(r)
        r.st = K.Button(r, "", 100, 20, "ghost", function(self)
            local rec = self:GetParent().rec
            if not rec then return end
            local order = { app = "trial", trial = "member", member = "no", no = "app" }
            local c = {}
            for k, v in pairs(rec) do c[k] = v end
            c.st = order[rec.st or "app"]
            if c.st == "trial" then c.trial = ns.now() end
            O.SaveRecruit(c)
            O.Refresh()
        end)
        r.st:SetPoint("LEFT", 170, 0)
        r.pateBtn = smallBtn(r, L["I'm the mentor"], 96, function(self)
            local rec = self:GetParent().rec
            if not rec then return end
            local c = {}
            for k, v in pairs(rec) do c[k] = v end
            c.pate = ns.me()
            O.SaveRecruit(c)
            O.Refresh()
        end)
        r.pateBtn:SetPoint("RIGHT", -40, 0)
        r.del = K.CloseButton(r, function(self)
            local rec = r.rec
            if rec then ns.Store.Delete("recruits", rec.id) O.Refresh() end
        end, L["Put out"])
        r.del:SetPoint("RIGHT", -6, 0)
    end)
    f.list.empty:SetText(L["No applicants yet. Enter a name above - click the status to advance it."])
end
REFRESH.recruits = function(f)
    if not f.trial:HasFocus() then f.trial:SetText(tostring(S().trialDays or 14)) end
    f.list:SetData(O.Recruits())
end

------------------------------------------------------------------------
-- Recruiting: post text (15 min pause), player search (/who, 20 s pause), messaging (30 s, max. 10/h)
------------------------------------------------------------------------
local AD_CD, WHO_CD, WHISPER_CD, WHISPER_MAX = 900, 20, 30, 10
local lastAd, lastWho, whispers = 0, 0, {}
local function whispersLastHour()
    local n, now = 0, GetTime()
    for i = #whispers, 1, -1 do if now - whispers[i] < 3600 then n = n + 1 else table.remove(whispers, i) end end
    return n
end
local function multiBox(parent, w, h, getter, setter)
    local box = CreateFrame("Frame", nil, parent)
    box:SetSize(w, h)
    K.Fill(box, C.field)
    K.Border(box, C.line)
    local eb = CreateFrame("EditBox", nil, box)
    eb:SetMultiLine(true)
    eb:SetAutoFocus(false)
    eb:SetFont(K.FONT, 12, "")
    eb:SetTextColor(C.text[1], C.text[2], C.text[3])
    eb:SetPoint("TOPLEFT", 6, -5)
    eb:SetPoint("BOTTOMRIGHT", -6, 5)
    eb:SetMaxLetters(255)
    eb:SetScript("OnEscapePressed", eb.ClearFocus)
    eb:SetScript("OnTextChanged", function(self, user) if user and setter then setter(self:GetText()) end end)
    box:EnableMouse(true)
    box:SetScript("OnMouseDown", function() eb:SetFocus() end)
    box.eb = eb
    box.Load = function() if not eb:HasFocus() then eb:SetText(getter() or "") end end
    return box
end
-- templates for recruiting/messages name your OWN guild: "<Oasis>" in the text is only the placeholder (0.5.912)
local function ownGuild(s)
    local g = (ns.Admin and ns.Admin.GuildName and ns.Admin.GuildName()) or (GetGuildInfo and GetGuildInfo("player")) or "VPS Hub"
    return (s:gsub("<VPS Hub>", function() return "<" .. tostring(g) .. ">" end))
end

-- VPS: recruitment message pool, timed reminder, replies to ad whispers and counters
local AD_POOL = ns.VPSTEXTS and ns.VPSTEXTS.ads or {}
local INVITE_WORDS = "inv, invit, unirme, entrar, hermandad, guild"
local THANKS = "¡Gracias por escribir! Te mando la invitación a <Viejos pero Sabrosos>. Bienvenido al asilo :)"
local adWindowUntil = 0
local function pool()
    local s = S()
    if type(s.recruitAds) ~= "table" or #s.recruitAds == 0 or (s.recruitAdsV or 0) < 2 then
        s.recruitAdsV = 2
        s.recruitAds = {}
        for i, t in ipairs(AD_POOL) do s.recruitAds[i] = t end
    end
    s.recruitAdIdx = math.max(1, math.min(tonumber(s.recruitAdIdx) or 1, #s.recruitAds))
    return s.recruitAds, s.recruitAdIdx
end
local function stat(k) local s = S() s.recruitStats = s.recruitStats or {} s.recruitStats[k] = (s.recruitStats[k] or 0) + 1 if O.RecruitLog then O.RecruitLog(k) end end
-- needs a click (hardware event): call only from a button or toast click
local function postAd()
    local ch = S().recruitChan
    local id = ch and GetChannelName(ch)
    if not id or id == 0 then ns.print(L["Pick a channel (above) - you must have joined it."]) return false end
    local list, i = pool()
    local msg = (list[i] or ""):gsub("\n", " ")
    if msg == "" then return false end
    SendChatMessage(msg, "CHANNEL", nil, id)
    S().recruitAdIdx = (i % #list) + 1
    S().recruitLastAd = time()
    adWindowUntil = GetTime() + 900
    stat("ads")
    return true
end
O.PostAd = postAd
-- automatic mode: every N seconds the next ad is posted on your next click in the game world.
-- WoW only allows channel messages from a click or key press, and the click also proves you are at the PC.
local function autoDue()
    local s = ns.db and ns.db.settings
    if not s or not s.recruitAuto or not s.recruitChan then return false end
    local every = math.max(60, tonumber(s.recruitAutoSec) or 300)
    if InCombatLockdown() or (UnitIsAFK and UnitIsAFK("player")) then return false end
    return time() - (s.recruitLastAd or 0) >= every
end
O.AutoDue = autoDue
if WorldFrame and WorldFrame.HookScript then
    WorldFrame:HookScript("OnMouseDown", function()
        if autoDue() then postAd() if O.Refresh then O.Refresh() end end
    end)
end
-- reminder: when an ad is due, a notice appears; clicking it posts the next message
local remind = CreateFrame("Frame")
remind:SetScript("OnUpdate", function(self, el)
    self.t = (self.t or 0) + el
    if self.t < 15 then return end
    self.t = 0
    local s = ns.db and ns.db.settings
    local every = s and tonumber(s.recruitEvery) or 0
    if every <= 0 or s.recruitAuto or not s.recruitChan or InCombatLockdown() then return end
    if time() - (s.recruitLastAd or 0) < every * 60 then return end
    if self.shownAt and GetTime() - self.shownAt < 120 then return end
    self.shownAt = GetTime()
    K.Toast(L["Recruitment ad ready"], (L["Click: post it in %s"]):format(s.recruitChan), C.amber, function()
        if postAd() then O.Refresh() end
    end, nil, GetTime() + 110)
end)

-- VPS: safety and statistics (ideas from GRIP / DandyRecruiter, own code)
local NO_WORDS = { "no gracias", "no, gracias", "no me interesa", "no quiero", "deja de", "dejame", "déjame", "para ya", "spam",
    "no thanks", "no thx", "not interested", "stop", "leave me", "mierda", "joder", "idiota", "gilipollas", "imbecil", "imbécil",
    "puta", "fuck", "stfu" }
local DAY_CAP = 40
local function shortName(n) return (tostring(n or ""):gsub("%-.*$", "")):lower() end
local function blacklist() ns.db.recruitBlacklist = ns.db.recruitBlacklist or {} return ns.db.recruitBlacklist end
local function isBlocked(name) return blacklist()[shortName(name)] ~= nil end
O.IsRecruitBlocked = isBlocked
local function block(name, why, share)
    local key = shortName(name)
    if key == "" then return end
    local bl = blacklist()
    if not bl[key] then
        bl[key] = time()   -- just a number per name: small saved data
        -- keep the list small: drop the oldest beyond 1000
        local n, oldestK, oldestT = 0, nil, math.huge
        for k, v in pairs(bl) do n = n + 1 if (tonumber(v) or 0) < oldestT then oldestK, oldestT = k, tonumber(v) or 0 end end
        if n > 1000 and oldestK then bl[oldestK] = nil end
    end
    if share and ns.Comm and ns.Comm.Guild then ns.Comm.Guild("VPSBL", key) end
end
if ns.Comm and ns.Comm.On then
    ns.Comm.On("VPSBL", function(sender, _, key)
        if type(key) == "string" and #key > 1 and #key < 30 and not ns.isMe(sender) then block(key, "officer", false) end
    end)
end
-- 30-day counters, one small row per day: { ads, whispers, invites, joins, joinHours = { [h] = n } }
local function logEvent(k)
    local st = S()
    st.recruitDays = st.recruitDays or {}
    local days, key = st.recruitDays, date("%Y%m%d")
    local d = days[key]
    if not d then
        d = {}
        days[key] = d
        local cut = tonumber(date("%Y%m%d", time() - 30 * 86400))
        for k2 in pairs(days) do if tonumber(k2) < cut then days[k2] = nil end end
    end
    d[k] = (d[k] or 0) + 1
    if k == "joins" then
        local h = tonumber(date("%H"))
        d.h = d.h or {}
        d.h[h] = (d.h[h] or 0) + 1
    end
end
O.RecruitLog = logEvent
local function today() return date("%Y-%m-%d") end
local function whispersToday()
    local s = S()
    if s.recruitDay ~= today() then s.recruitDay, s.recruitDayCount = today(), 0 end
    return s.recruitDayCount or 0
end
local function countWhisper() whispersToday() S().recruitDayCount = (S().recruitDayCount or 0) + 1 end
local function summary()
    local cut = tonumber(date("%Y%m%d", time() - 30 * 86400))
    local c, hours = {}, {}
    for key, d in pairs(S().recruitDays or {}) do
        if tonumber(key) >= cut then
            for k, n in pairs(d) do if type(n) == "number" then c[k] = (c[k] or 0) + n end end
            for h, n in pairs(d.h or {}) do hours[h] = (hours[h] or 0) + n end
        end
    end
    local best, bestN = nil, 0
    for h, n in pairs(hours) do if n > bestN then best, bestN = h, n end end
    local rate = (c.whispers or 0) > 0 and math.floor(100 * (c.joins or 0) / c.whispers + 0.5) or nil
    return c, rate, best
end
O.RecruitSummary = summary
BUILD.ads = function(f)
    local h1 = K.GameHead(f, L["Post guild ad"], C.amber)
    h1:SetPoint("TOPLEFT", 0, 0)
    h1:SetWidth(300)
    f.ad = multiBox(f, 520, 70, function() local l, i = pool() return l[i] end,
        function(t) local l, i = pool() l[i] = t end)
    f.ad:SetPoint("TOPLEFT", 0, -26)
    f.prev = smallBtn(f, "<", 28, function() local l, i = pool() S().recruitAdIdx = (i - 2) % #l + 1 O.Refresh() end)
    f.prev:SetPoint("TOPLEFT", 0, -104)
    f.idx = K.Text(f, 11, C.muted)
    f.idx:SetPoint("LEFT", f.prev, "RIGHT", 8, 0)
    f.next = smallBtn(f, ">", 28, function() local l, i = pool() S().recruitAdIdx = i % #l + 1 O.Refresh() end)
    f.next:SetPoint("LEFT", f.idx, "RIGHT", 8, 0)
    f.addAd = smallBtn(f, L["New ad"], 110, function() local l = pool() l[#l + 1] = "<Viejos pero Sabrosos> ..." S().recruitAdIdx = #l O.Refresh() end)
    f.addAd:SetPoint("LEFT", f.next, "RIGHT", 16, 0)
    f.delAd = smallBtn(f, L["Delete ad"], 110, function() local l, i = pool() if #l > 1 then table.remove(l, i) end O.Refresh() end, C.red)
    f.delAd:SetPoint("LEFT", f.addAd, "RIGHT", 6, 0)
    f.post = K.Button(f, L["Mail"], 160, 24, "primary", function()
        if GetTime() - lastAd < AD_CD then return end
        if postAd() then lastAd = GetTime() O.Refresh() end
    end)
    f.post:SetPoint("TOPLEFT", 360, -102)
    f.chanLbl = K.Text(f, 10, C.dim)
    f.chanLbl:SetPoint("TOPLEFT", 0, -144)
    f.chanLbl:SetText(K.Upper(L["Channel"]))
    f.chanBtns = {}
    local ev = K.Text(f, 11, C.muted)
    ev:SetPoint("TOPLEFT", 0, -186)
    ev:SetText(L["Remind every (min, 0 = off)"])
    f.every = input(f, 50, "0", function(t) S().recruitEvery = math.max(0, tonumber(t) or 0) end)
    f.every:SetPoint("LEFT", ev, "RIGHT", 10, 0)
    f.auto = smallBtn(f, "", 300, function() S().recruitAuto = not S().recruitAuto O.Refresh() end)
    f.auto:SetPoint("TOPLEFT", 0, -214)
    local asl = K.Text(f, 11, C.muted)
    asl:SetPoint("LEFT", f.auto, "RIGHT", 16, 0)
    asl:SetText(L["every (seconds, min. 60)"])
    f.autoSec = input(f, 60, "300", function(t) S().recruitAutoSec = math.max(60, tonumber(t) or 300) end)
    f.autoSec:SetPoint("LEFT", asl, "RIGHT", 8, 0)
    f.autoNext = K.Text(f, 11, C.dim)
    f.autoNext:SetPoint("TOPLEFT", 0, -242)
    local hint = K.Text(f, 10, C.dim)
    hint:SetPoint("TOPLEFT", 0, -270)
    hint:SetPoint("RIGHT", -10, 0)
    hint:SetWordWrap(true)
    hint:SetJustifyH("LEFT")
    hint:SetText(L["When an ad is due a notice appears; click it to post. For 15 minutes after an ad, whispers like \"inv\" offer a one-click invite."])
    f:SetScript("OnUpdate", function(self, el)
        self.t = (self.t or 0) + el
        if self.t < 0.5 then return end
        self.t = 0
        local adLeft = AD_CD - (GetTime() - lastAd)
        self.post.label:SetText(adLeft > 0 and (L["Mail"] .. "  " .. ("%d:%02d"):format(math.floor(adLeft / 60), adLeft % 60)) or L["Mail"])
        self.post:SetEnabled(adLeft <= 0)
        local s = S()
        if s.recruitAuto then
            local left = math.max(60, tonumber(s.recruitAutoSec) or 300) - (time() - (s.recruitLastAd or 0))
            self.autoNext:SetText(left > 0 and (L["Next automatic ad in %d s"]):format(left) or L["Ad ready: it goes out on your next click in the game world"])
        else
            self.autoNext:SetText("")
        end
    end)
end
REFRESH.ads = function(f)
    f.ad.Load()
    local l, i = pool()
    f.idx:SetText(("%d / %d"):format(i, #l))
    if not f.every:HasFocus() then f.every:SetText(tostring(S().recruitEvery or 0)) end
    f.auto:SetLabel((L["Automatic ads: %s"]):format(S().recruitAuto and ("|cff6fdc6f" .. L["ON"] .. "|r") or ("|cff9a9a9a" .. L["OFF"] .. "|r")))
    if not f.autoSec:HasFocus() then f.autoSec:SetText(tostring(tonumber(S().recruitAutoSec) or 300)) end
    for _, b in ipairs(f.chanBtns) do b:Hide() end
    local x, n = 70, 0
    local list = { GetChannelList() }
    for j = 1, #list, 3 do
        local name = list[j + 1]
        if type(name) == "string" then
            n = n + 1
            local b = f.chanBtns[n]
            if not b then
                b = K.Button(f, "", 0, 20, "ghost", function(self) S().recruitChan = self.chan O.Refresh() end)
                f.chanBtns[n] = b
            end
            b.chan = name
            b.label:SetText(name)
            b:SetWidth(b.label:GetStringWidth() + 20)
            b:ClearAllPoints()
            b:SetPoint("TOPLEFT", x, -140)
            K.SetBorderColor(b, S().recruitChan == name and C.accent or C.line)
            b:Show()
            x = x + b:GetWidth() + 6
        end
    end
end

BUILD.find = function(f)
    local h2 = K.GameHead(f, L["Find players without a guild"], C.blue)
    h2:SetPoint("TOPLEFT", 0, 0)
    h2:SetWidth(300)
    local lv = K.Text(f, 11, C.muted)
    lv:SetPoint("TOPLEFT", 0, -32)
    lv:SetText(L["Level"])
    f.lo = input(f, 40, "10", nil)
    f.lo:SetPoint("LEFT", lv, "RIGHT", 8, 0)
    f.hi = input(f, 40, "60", nil)
    f.hi:SetPoint("LEFT", f.lo, "RIGHT", 6, 0)
    f.fzone = input(f, 130, L["Zone filter"], function(t) S().recruitFZone = t end)
    f.fzone:SetPoint("LEFT", f.hi, "RIGHT", 12, 0)
    f.fcls = input(f, 130, L["Class filter"], function(t) S().recruitFClass = t end)
    f.fcls:SetPoint("LEFT", f.fzone, "RIGHT", 8, 0)
    f.who = K.Button(f, L["Search"], 120, 24, "primary", function()
        if GetTime() - lastWho < WHO_CD then return end
        local lo, hi = tonumber(f.lo:GetText()) or 10, tonumber(f.hi:GetText()) or 60
        lastWho = GetTime()
        if C_FriendList and C_FriendList.SendWho then
            if C_FriendList.SetWhoToUi then pcall(C_FriendList.SetWhoToUi, true) end
            C_FriendList.SendWho(("%d-%d"):format(lo, hi))
        end
    end)
    f.who:SetPoint("LEFT", f.fcls, "RIGHT", 10, 0)
    f.wtl = K.Text(f, 11, C.muted)
    f.wtl:SetPoint("TOPLEFT", 0, -66)
    f.wtl:SetText(L["Whisper text"])
    f.wmsg = input(f, 440, ownGuild(L["Hi! We're <VPS Hub> - fancy a guild? :)"]), function(t) S().recruitWhisper = t end)
    f.wmsg:SetPoint("LEFT", f.wtl, "RIGHT", 8, 0)
    heads(f, -100, { { "Name", 10 }, { "Lvl", 200 }, { "Class", 240 }, { "Zone", 360 } })
    f.list = makeList(f, -116, 28, {
        { "name", 10, 180 }, { "lvl", 200, 34, 12, C.muted }, { "cls", 240, 110, 12, C.muted }, { "zone", 360, 200, 12, C.muted },
    }, function(r, w)
        r.w = w
        r.cols.name:SetText(w.name)
        r.cols.lvl:SetText(w.level or "")
        r.cols.cls:SetText(w.cls or "")
        r.cols.zone:SetText(w.zone or "")
        local done = ns.db.recruitContacted and ns.db.recruitContacted[w.name]
        r.msg.label:SetText(done and L["contacted"] or L["Whisper"])
        r.msg:SetEnabled(not done)
    end, function(r)
        r.msg = smallBtn(r, L["Whisper"], 110, function(self)
            local w = self:GetParent().w
            if not w then return end
            local now = GetTime()
            if now - (f.lastWhisper or 0) < WHISPER_CD then ns.print((L["Please wait %d s (spam protection)."]):format(math.ceil(WHISPER_CD - (now - (f.lastWhisper or 0))))) return end
            if whispersLastHour() >= WHISPER_MAX then ns.print(L["At most 10 messages per hour (spam protection)."]) return end
            if isBlocked(w.name) then ns.print(L["This player asked not to be contacted."]) return end
            local cap = tonumber(S().recruitDailyCap) or DAY_CAP
            if whispersToday() >= cap then ns.print((L["Daily limit reached (%d whispers)."]):format(cap)) return end
            if whispersToday() + 1 >= math.floor(cap * 0.8) then ns.print((L["Careful: %d of %d whispers today."]):format(whispersToday() + 1, cap)) end
            countWhisper()
            local msg = (S().recruitWhisper and S().recruitWhisper ~= "") and S().recruitWhisper or ownGuild(L["Hi! We're <VPS Hub> - fancy a guild? :)"])
            SendChatMessage(msg, "WHISPER", nil, w.name)
            f.lastWhisper = now
            whispers[#whispers + 1] = now
            ns.db.recruitContacted = ns.db.recruitContacted or {}
            ns.db.recruitContacted[w.name] = ns.now()
            stat("whispers")
            O.Refresh()
        end)
        r.msg:SetPoint("RIGHT", -10, 0)
    end)
    f.list.empty:SetText(L["No search yet. Enter levels and click \"Search\" - players with a guild are hidden."])
    f.results = {}
    f:SetScript("OnUpdate", function(self, el)
        self.t = (self.t or 0) + el
        if self.t < 0.5 then return end
        self.t = 0
        local whoLeft = WHO_CD - (GetTime() - lastWho)
        self.who.label:SetText(whoLeft > 0 and (L["Search"] .. "  " .. math.ceil(whoLeft) .. " s") or L["Search"])
        self.who:SetEnabled(whoLeft <= 0)
    end)
end
REFRESH.find = function(f)
    if not f.fzone:HasFocus() then f.fzone:SetText(S().recruitFZone or "") end
    if not f.fcls:HasFocus() then f.fcls:SetText(S().recruitFClass or "") end
    if not f.wmsg:HasFocus() then f.wmsg:SetText(S().recruitWhisper or "") end
    f.list:SetData(f.results)
end

BUILD.rstats = function(f)
    local h = K.GameHead(f, L["Notices"], C.amber)
    h:SetPoint("TOPLEFT", 0, 0)
    h:SetWidth(300)
    f.tCheer = smallBtn(f, "", 300, function() S().cheerRoster = not (S().cheerRoster == true) O.Refresh() end)
    f.tCheer:SetPoint("TOPLEFT", 0, -28)
    f.tWel = smallBtn(f, "", 300, function() S().welcomeNew = not (S().welcomeNew == true) O.Refresh() end)
    f.tWel:SetPoint("TOPLEFT", 0, -54)
    local cl = K.Text(f, 11, C.muted)
    cl:SetPoint("TOPLEFT", 0, -90)
    cl:SetText(L["Whispers per day (limit)"])
    f.cap = input(f, 50, tostring(DAY_CAP), function(t) S().recruitDailyCap = math.max(1, tonumber(t) or DAY_CAP) end)
    f.cap:SetPoint("LEFT", cl, "RIGHT", 10, 0)
    local h2 = K.GameHead(f, L["Statistics"], C.blue)
    h2:SetPoint("TOPLEFT", 0, -128)
    h2:SetWidth(300)
    f.stats = {}
    for i = 1, 8 do
        local t = K.Text(f, 12, C.text)
        t:SetPoint("TOPLEFT", 0, -150 - (i - 1) * 20)
        f.stats[i] = t
    end
    f.clear = smallBtn(f, L["Clear do-not-contact list"], 220, function() ns.db.recruitBlacklist = {} O.Refresh() end, C.red)
    f.clear:SetPoint("TOPLEFT", 0, -320)
end
REFRESH.rstats = function(f)
    local function onoff(v) return v and ("|cff6fdc6f" .. L["ON"] .. "|r") or ("|cff9a9a9a" .. L["OFF"] .. "|r") end
    f.tCheer:SetLabel((L["Congratulate level-ups: %s"]):format(onoff(S().cheerRoster == true)))
    f.tWel:SetLabel((L["Welcome new members: %s"]):format(onoff(S().welcomeNew == true)))
    if not f.cap:HasFocus() then f.cap:SetText(tostring(tonumber(S().recruitDailyCap) or DAY_CAP)) end
    local st = S().recruitStats or {}
    local c30, rate, best = summary()
    local bl = 0 for _ in pairs(blacklist()) do bl = bl + 1 end
    local lines = {
        (L["Ads posted: %d"]):format(st.ads or 0),
        (L["Whispers sent: %d (today %d of %d)"]):format(st.whispers or 0, whispersToday(), tonumber(S().recruitDailyCap) or DAY_CAP),
        (L["Invites sent: %d"]):format(st.invites or 0),
        (L["New members welcomed: %d"]):format(st.joins or 0),
        (L["Last 30 days: %d whispers, %d joined"]):format(c30.whispers or 0, c30.joins or 0),
        (L["Join rate: %s"]):format(rate and (rate .. " %") or "-"),
        (L["Best hour to recruit: %s"]):format(best and (best .. ":00") or "-"),
        (L["Do-not-contact list: %d players"]):format(bl),
    }
    for i, t in ipairs(f.stats) do t:SetText(lines[i] or "") end
end
ns.On("WHO_LIST_UPDATE", function()
    local f = O.frames and O.frames.find
    if not f then return end
    if GetTime() - lastWho > 15 then return end
    local out = {}
    local n = C_FriendList and C_FriendList.GetNumWhoResults and C_FriendList.GetNumWhoResults() or 0
    for i = 1, n do
        local w = C_FriendList.GetWhoInfo(i)
        local fz, fc = (S().recruitFZone or ""):lower(), (S().recruitFClass or ""):lower()
        if w and (w.fullGuildName or "") == "" and w.fullName and not isBlocked(w.fullName)
            and (fz == "" or tostring(w.area or ""):lower():find(fz, 1, true))
            and (fc == "" or tostring(w.classStr or ""):lower():find(fc, 1, true)) then
            out[#out + 1] = { name = w.fullName, level = w.level, cls = w.classStr, zone = w.area }
            if w.raceStr and ns.RecruitRaces then
                ns.RecruitRaces[(w.fullName:gsub("%-.*$", "")):lower()] = tostring(w.raceStr):lower():gsub("%-", " ")
            end
        end
    end
    f.results = out
    -- no HideUIPanel from within Oasis: that "touches" Blizzard's window management and later blocks Esc
    O.Refresh()
end)
-- keyword in a whisper -> notice with invite button (click = you decide)
ns.On("CHAT_MSG_WHISPER", function(msg, sender)
    msg, sender = ns.safe(msg), ns.safe(sender)
    if not msg or not sender or not S() then return end
    local contacted = ns.db.recruitContacted and ns.db.recruitContacted[sender]
    if contacted or GetTime() < adWindowUntil then
        local low = msg:lower()
        for _, w in ipairs(NO_WORDS) do
            if low:find(w, 1, true) then block(sender, "reply", true) ns.print((L["%s will not be contacted again."]):format(ns.displayName(sender))) return end
        end
    end
    if isBlocked(sender) then return end
    local kw = S().recruitKeyword
    local words = (kw and kw ~= "") and kw or ((GetTime() < adWindowUntil) and INVITE_WORDS or nil)
    if not words then return end
    local low, hit = msg:lower(), false
    for w in words:gmatch("[^,]+") do
        w = w:gsub("^%s+", ""):gsub("%s+$", ""):lower()
        if w ~= "" and low:find(w, 1, true) then hit = true break end
    end
    if not hit then return end
    if not (CanGuildInvite and CanGuildInvite()) then return end
    if ns.Radar and ns.Radar.byName and rawget(ns.Radar.byName, ns.fullName(sender)) then return end
    K.Toast((L["%s wants to join the guild"]):format(ns.displayName(sender)), L["Click: invite to the guild"], C.mint, function()
        local ok = pcall(function()
            if C_GuildInfo and C_GuildInfo.Invite then C_GuildInfo.Invite(sender) elseif GuildInvite then GuildInvite(sender) end
        end)
        if not ok then prefill("/ginvite " .. sender) end
        if ns.SendChat then ns.SendChat(THANKS, "WHISPER", sender) end
        stat("invites")
    end)
end)

------------------------------------------------------------------------
-- Purge settings: role-play, protection words
------------------------------------------------------------------------
BUILD.psettings = function(f)
    local h = K.GameHead(f, L["Purge"], C.amber)
    h:SetPoint("TOPLEFT", 0, 0)
    h:SetWidth(300)
    f.rp = smallBtn(f, "", 320, function() S().purgeRP = not S().purgeRP O.Refresh() end)
    f.rp:SetPoint("TOPLEFT", 0, -28)
    local rpHint = K.Text(f, 10, C.dim)
    rpHint:SetPoint("TOPLEFT", 0, -54)
    rpHint:SetText(L["Posts the Horde purge lines in guild chat while you remove members."])
    local h2 = K.GameHead(f, L["Protection words"], C.blue)
    h2:SetPoint("TOPLEFT", 0, -88)
    h2:SetWidth(300)
    local kh = K.Text(f, 10, C.dim)
    kh:SetPoint("TOPLEFT", 0, -112)
    kh:SetPoint("RIGHT", -10, 0)
    kh:SetJustifyH("LEFT")
    kh:SetWordWrap(true)
    kh:SetText(L["A member whose public or officer note contains one of these words goes to Protected instead of the purge list. Separate with commas."])
    f.kw = multiBox(f, 600, 150, function() return S().kickKeywords or DEFAULT_KEYWORDS end, function(t) S().kickKeywords = t end)
    f.kw:SetPoint("TOPLEFT", 0, -144)
    f.kwReset = smallBtn(f, L["Restore default words"], 200, function() S().kickKeywords = nil f.kw.eb:SetText(DEFAULT_KEYWORDS) O.Refresh() end)
    f.kwReset:SetPoint("TOPLEFT", 0, -302)
end
REFRESH.psettings = function(f)
    f.rp:SetLabel((L["Role-play in guild chat: %s"]):format(S().purgeRP and ("|cff6fdc6f" .. L["ON"] .. "|r") or ("|cff9a9a9a" .. L["OFF"] .. "|r")))
    f.kw.Load()
end

------------------------------------------------------------------------
-- Gear: missing enchants (from the profiles)
------------------------------------------------------------------------
BUILD.gear = function(f)
    local t = K.Text(f, 11, C.muted)
    t:SetPoint("TOPLEFT", 0, 0)
    t:SetText(L["From level"])
    f.min = input(f, 40, "60", function(v) local n = tonumber(v) if n then S().gearMinLvl = n O.Refresh() end end)
    f.min:SetPoint("LEFT", t, "RIGHT", 8, 0)
    local n = K.Text(f, 10, C.dim)
    n:SetPoint("LEFT", f.min, "RIGHT", 12, 0)
    n:SetText(L["Every VPS Hub user reports their own gear - no inspecting needed."])
    heads(f, -34, { { "Name", 10 }, { "Lvl", 190 }, { "Item level", 230 }, { "Missing", 290 }, { "Optional", 620 } })
    f.list = makeList(f, -50, 28, {
        { "name", 10, 170 }, { "lvl", 190, 34, 12, C.muted }, { "ilvl", 230, 50, 12, C.muted }, { "miss", 290, 320, 11, C.red }, { "opt", 620, 200, 11, C.dim },
    }, function(r, e)
        r.cols.name:SetText(cname(e.name, e.class))
        r.cols.lvl:SetText(e.level or "")
        r.cols.ilvl:SetText(e.ilvl or "")
        r.cols.miss:SetText(#e.miss > 0 and table.concat(e.miss, ", ") or "|cff66db9e" .. L["all enchanted"] .. "|r")
        r.cols.opt:SetText(table.concat(e.opt, ", "))
    end)
    f.list.empty:SetText(L["No data yet - gear arrives with the next VPS Hub sync."])
end
REFRESH.gear = function(f)
    local minL = S().gearMinLvl or 60
    if not f.min:HasFocus() then f.min:SetText(tostring(minL)) end
    local out = {}
    for _, m in ipairs((ns.Radar and ns.Radar.roster) or {}) do
        if (m.level or 0) >= minL then
            local miss, opt = O.MissingEnchants(m.name)
            if miss then
                local pr = ns.db.members[m.name]
                out[#out + 1] = { name = m.name, class = m.class, level = m.level, ilvl = pr and pr.ilvl, miss = miss, opt = opt }
            end
        end
    end
    table.sort(out, function(a, b) if #a.miss ~= #b.miss then return #a.miss > #b.miss end return a.name < b.name end)
    f.list:SetData(out)
end

------------------------------------------------------------------------
-- Attendance
------------------------------------------------------------------------
BUILD.attend = function(f)
    f.info = K.Text(f, 11, C.muted)
    f.info:SetPoint("TOPLEFT", 0, 0)
    f.info:SetPoint("RIGHT", f, "RIGHT", 0, 0)
    heads(f, -30, { { "Player", 10 }, { "Rate", 220 }, { "Raid days", 420 } })
    f.list = makeList(f, -46, 28, {
        { "name", 10, 200 }, { "pct", 380, 40, 12, C.text, "RIGHT" }, { "days", 420, 120, 12, C.muted },
    }, function(r, e)
        r.cols.name:SetText(cname(e.name))
        r.cols.pct:SetText(math.floor(e.rate * 100) .. " %")
        r.cols.days:SetText(e.here .. " / " .. e.total)
        local col = e.rate >= 0.75 and C.mint or (e.rate >= 0.5 and C.amber or C.red)
        r.bar:SetColorTexture(col[1], col[2], col[3], 0.85)
        r.bar:SetWidth(math.max(1, 150 * e.rate))
    end, function(r)
        r.track = r:CreateTexture(nil, "ARTWORK")
        r.track:SetColorTexture(1, 1, 1, 0.06)
        r.track:SetSize(150, 6)
        r.track:SetPoint("LEFT", 220, 0)
        r.bar = r:CreateTexture(nil, "ARTWORK", nil, 1)
        r.bar:SetHeight(6)
        r.bar:SetPoint("LEFT", r.track, "LEFT")
    end)
    f.list.empty:SetText(L["No raid days recorded yet. The raid leader (with VPS Hub) records them automatically on every boss kill."])
end
REFRESH.attend = function(f)

    local recs = ns.Store.List("attend", function(r) return (r.ts or 0) >= ns.now() - 28 * 86400 end)
    f.info:SetText((L["Last 4 weeks: %d raid days recorded. Counted per main (alts count too)."]):format(#recs))
    local seen, out = {}, {}
    for _, r in ipairs(recs) do
        for n in (r.n or ""):gmatch("[^,]+") do
            if not seen[n] then
                seen[n] = true
                local rate, here, total = O.Attendance(n, 28)
                if rate then out[#out + 1] = { name = n, rate = rate, here = here, total = total } end
            end
        end
    end
    table.sort(out, function(a, b) if a.rate ~= b.rate then return a.rate > b.rate end return a.name < b.name end)
    f.list:SetData(out)
end

------------------------------------------------------------------------
-- Log
------------------------------------------------------------------------
local KIND_COL = { promote = C.mint, demote = C.amber, kick = C.red, join = C.blue, leave = C.dim }
BUILD.audit = function(f)
    local n = K.Text(f, 10, C.dim)
    n:SetPoint("TOPLEFT", 0, 0)
    n:SetText(L["Promotions, demotions, kicks, joins and leaves - collected by all VPS Hub users (180 days)."])
    f.list = makeList(f, -24, 26, { { "when", 10, 150, 11, C.dim }, { "text", 170, 600, 12 } }, function(r, e)
        r.cols.when:SetText(date(L["%m/%d %H:%M"], e.ts or 0))
        local c = KIND_COL[e.kind] or C.text
        r.cols.text:SetText(K.hex(c) .. O.AuditText(e) .. "|r")
    end)
    f.list.empty:SetText(L["No entries yet."])
end
REFRESH.audit = function(f) f.list:SetData(O.Audit()) end

------------------------------------------------------------------------
-- Ban list
------------------------------------------------------------------------
BUILD.bans = function(f)
    f.name = input(f, 180, L["Name"], nil)
    f.name:SetPoint("TOPLEFT", 0, 0)
    f.reason = input(f, 340, L["Reason"], nil)
    f.reason:SetPoint("LEFT", f.name, "RIGHT", 8, 0)
    local b = K.Button(f, L["Add to ban list"], 150, 24, "danger", function()
        local n = f.name:GetText():gsub("^%s+", ""):gsub("%s+$", "")
        if n == "" then return end
        O.Ban(n, f.reason:GetText())
        f.name:SetText("") f.reason:SetText("")
        O.Refresh()
    end)
    b:SetPoint("LEFT", f.reason, "RIGHT", 8, 0)
    local n = K.Text(f, 10, C.dim)
    n:SetPoint("TOPLEFT", 0, -32)
    n:SetText(L["All VPS Hub users get a warning when a banned player is in their group, invites them or wants to trade - and see it in the tooltip."])
    f.list = makeList(f, -56, 28, { { "name", 10, 180 }, { "reason", 200, 400, 12, C.muted }, { "by", 610, 160, 11, C.dim } }, function(r, e)
        r.e = e
        r.cols.name:SetText("|cffff5a4a" .. (e.name or "?") .. "|r")
        r.cols.reason:SetText(e.reason or "")
        r.cols.by:SetText((e.by and ns.displayName(e.by) or "") .. "  " .. date(L["%m/%d"], e.ts or 0))
    end, function(r)
        r.un = smallBtn(r, L["Remove"], 90, function(self) local e = self:GetParent().e if e then O.Unban(e.name) O.Refresh() end end)
        r.un:SetPoint("RIGHT", -10, 0)
    end)
    f.list.empty:SetText(L["The ban list is empty."])
end
REFRESH.bans = function(f)
    local l = ns.Store.List("bans")
    table.sort(l, function(a, b) return (a.ts or 0) > (b.ts or 0) end)
    f.list:SetData(l)
end

------------------------------------------------------------------------
-- Sound block: block members from sound effects
------------------------------------------------------------------------
BUILD.sndmute = function(f)
    f.name = input(f, 180, L["Name"], nil)
    f.name:SetPoint("TOPLEFT", 0, 0)
    f.reason = input(f, 340, L["Reason"], nil)
    f.reason:SetPoint("LEFT", f.name, "RIGHT", 8, 0)
    local function add(n)
        n = tostring(n or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if n == "" then return end
        -- resolve names from the guild roster (first name is enough), otherwise take as typed
        local full = n
        for _, m in ipairs(ns.Radar and ns.Radar.roster or {}) do
            if ns.SameName(m.name, n) or ns.short(m.name):lower() == n:lower() or ns.displayName(m.name):lower() == n:lower() then full = m.name break end
        end
        O.SoundMute(full, f.reason:GetText())
        f.name:SetText("") f.reason:SetText("")
        O.Refresh()
    end
    local b = K.Button(f, L["Mute sounds"], 130, 24, "danger", function() add(f.name:GetText()) end)
    b:SetPoint("LEFT", f.reason, "RIGHT", 8, 0)
    -- pick from the guild roster (who is online right now)
    local pick = K.Button(f, L["Pick member"], 130, 24, "ghost", function(self)
        local items = {}
        for _, m in ipairs(ns.Radar and ns.Radar.roster or {}) do
            if m.online and not ns.isMe(m.name) and not O.SoundMuteOf(m.name) then
                local full = m.name
                items[#items + 1] = { text = ns.displayName(full), fn = function() f.name:SetText(ns.displayName(full)) end }
            end
        end
        table.sort(items, function(a, c) return a.text < c.text end)
        if #items == 0 then items[1] = { text = L["Nobody online"], disabled = true } end
        K.ShowMenu(self, items)
    end)
    pick:SetPoint("LEFT", b, "RIGHT", 6, 0)
    local n = K.Text(f, 10, C.dim)
    n:SetPoint("TOPLEFT", 0, -32)
    n:SetPoint("RIGHT", 0, 0)
    n:SetJustifyH("LEFT")
    n:SetText(L["Muted members can no longer send sound effects, and their sounds stay silent for everyone else. Also applies to their alts."])
    f.list = makeList(f, -56, 28, { { "name", 10, 180 }, { "reason", 200, 400, 12, C.muted }, { "by", 610, 160, 11, C.dim } }, function(r, e)
        r.e = e
        r.cols.name:SetText("|cffe8b44a" .. (e.name or "?") .. "|r")
        r.cols.reason:SetText(e.reason or "")
        r.cols.by:SetText((e.by and ns.displayName(e.by) or "") .. "  " .. date(L["%m/%d"], e.ts or 0))
    end, function(r)
        r.un = smallBtn(r, L["Remove"], 90, function(self) local e = self:GetParent().e if e then O.SoundUnmute(e.name) O.Refresh() end end)
        r.un:SetPoint("RIGHT", -10, 0)
    end)
    f.list.empty:SetText(L["Nobody is muted for sound effects."])
end
REFRESH.sndmute = function(f)
    local l = ns.Store.List("sndmute")
    table.sort(l, function(a, b) return (a.ts or 0) > (b.ts or 0) end)
    f.list:SetData(l)
end

------------------------------------------------------------------------
-- Export
------------------------------------------------------------------------
local function json(v, ind)
    local t = type(v)
    if t == "nil" then return "null" end
    if t == "boolean" then return v and "true" or "false" end
    if t == "number" then return tostring(v) end
    if t == "string" then
        return '"' .. v:gsub('[%c"\\]', function(c)
            if c == '"' then return '\\"' elseif c == "\\" then return "\\\\" elseif c == "\n" then return "\\n" end
            return ""
        end) .. '"'
    end
    if t == "table" then
        local parts = {}
        if #v > 0 or next(v) == nil then
            for _, x in ipairs(v) do parts[#parts + 1] = json(x) end
            return "[" .. table.concat(parts, ",") .. "]"
        end
        local keys = {}
        for k in pairs(v) do keys[#keys + 1] = tostring(k) end
        table.sort(keys)
        for _, k in ipairs(keys) do parts[#parts + 1] = json(k) .. ":" .. json(v[k]) end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "null"
end
O.JSON = json
local function discordText(snap)
    local on, total = 0, #snap.roster
    for _, m in ipairs(snap.roster) do if m.online then on = on + 1 end end
    local lines = { ("**%s** – %s"):format(snap.guild or "Guild", date("%d.%m.%Y %H:%M", snap.ts)), ("Mitglieder: %d  ·  online: %d"):format(total, on), "" }
    local top = {}
    for _, m in ipairs(snap.roster) do top[#top + 1] = m end
    table.sort(top, function(a, b) return (a.level or 0) > (b.level or 0) end)
    lines[#lines + 1] = "**Top-Level**"
    for i = 1, math.min(10, #top) do lines[#lines + 1] = ("%d. %s – %s"):format(i, ns.short(top[i].name), top[i].level or "?") end
    if #snap.attendance > 0 then
        lines[#lines + 1] = ""
        lines[#lines + 1] = ("**Raidtage erfasst:** %d"):format(#snap.attendance)
    end
    return table.concat(lines, "\n")
end
BUILD.export = function(f)
    local info = K.Text(f, 11, C.muted)
    info:SetPoint("TOPLEFT", 0, 0)
    info:SetPoint("RIGHT", f, "RIGHT", 0, 0)
    info:SetWordWrap(true)
    info:SetText(L["Automatic: every 10 minutes and on logout VPS Hub stores a snapshot in the saved variables (WTF/Account/<account>/SavedVariables/VPS Hub.lua). The program Tools/vpsHub_export.py reads the file, turns it into JSON and can send it to your web page. Addons have no internet access - this is the safe way."])
    f.mode = "json"
    f.seg = K.Segments(f, { { key = "json", text = "JSON" }, { key = "discord", text = "Discord" } }, function(k) f.mode = k O.Refresh() end)
    f.seg:SetPoint("TOPLEFT", 0, -50)
    local snap = K.Button(f, L["Snapshot now"], 170, 24, "primary", function() O.Snapshot() f.dirty = true O.Refresh() end)
    snap:SetPoint("TOPLEFT", 200, -50)
    local rl = K.Button(f, L["Save (/reload)"], 170, 24, "ghost", function() O.Snapshot() ReloadUI() end)
    rl:SetPoint("LEFT", snap, "RIGHT", 8, 0)
    f.stamp = K.Text(f, 10, C.dim)
    f.stamp:SetPoint("LEFT", rl, "RIGHT", 12, 0)
    local sf = CreateFrame("ScrollFrame", nil, f, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 0, -84)
    sf:SetPoint("BOTTOMRIGHT", -26, 0)
    K.Fill(sf, C.field)
    local eb = CreateFrame("EditBox", nil, sf)
    eb:SetMultiLine(true)
    eb:SetAutoFocus(false)
    eb:SetFont(K.FONT, 11, "")
    eb:SetTextColor(C.text[1], C.text[2], C.text[3])
    eb:SetWidth(700)
    -- width follows the visible area (no fixed size)
    sf:HookScript("OnSizeChanged", function(_, w) if w and w > 50 then eb:SetWidth(w - 8) end end)
    eb:SetScript("OnEscapePressed", eb.ClearFocus)
    eb:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    eb:SetScript("OnTextChanged", function(self, user) if user and f.text then self:SetText(f.text) self:HighlightText() end end)
    sf:SetScrollChild(eb)
    sf:SetScript("OnSizeChanged", function(self, w) eb:SetWidth(math.max(100, (w or 800) - 10)) end)
    f.eb = eb
    local hint = K.Text(f, 10, C.dim)
    hint:SetPoint("BOTTOMLEFT", 0, -16)
    hint:SetText(L["Click into the field, Ctrl+C to copy."])
end
REFRESH.export = function(f)
    f.seg:Select(f.mode)
    local snap = ns.db.export or O.Snapshot()
    if not snap then return end
    f.stamp:SetText((L["As of: %s"]):format(date("%d.%m. %H:%M", snap.ts or 0)))
    f.text = f.mode == "discord" and discordText(snap) or json(snap)
    if not f.eb:HasFocus() then f.eb:SetText(f.text) end
end

------------------------------------------------------------------------
-- Emblem
------------------------------------------------------------------------
local CRESTS = { "leader", "loyal", "veteran", "fire", "heart", "owl", "reaper", "saint", "dice", "pack", "family", "innkeeper",
    "globetrotter", "duelist", "master", "angel", "fishking", "nightking", "platzhirsch", "survivor" }
local CRESTCOL = { "e8b44a", "e0453a", "66db9e", "4a9ee8", "a66be8", "f08ac8", "d9d9d9", "ff8a3d" }
function O.Crest()
    local cfg = ns.Admin and ns.Admin.Cfg() or {}
    local icon = cfg.crest ~= "" and cfg.crest or nil
    if not icon then return nil end
    local hex = (cfg.crestc ~= "" and cfg.crestc) or "e8b44a"
    local r, g, b = tonumber(hex:sub(1, 2), 16) / 255, tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255
    return ns.MEDIA .. "icons\\badges\\" .. icon, { r, g, b }
end
BUILD.crest = function(f)
    local n = K.Text(f, 11, C.muted)
    n:SetPoint("TOPLEFT", 0, 0)
    n:SetText(L["Guild crest - shown in the VPS Hub window and on every member's profile bar."])
    f.prev = CreateFrame("Frame", nil, f)
    f.prev:SetSize(96, 96)
    f.prev:SetPoint("TOPLEFT", 0, -30)
    f.prev.bg = f.prev:CreateTexture(nil, "BACKGROUND")
    f.prev.bg:SetTexture(ns.MEDIA .. "dot")
    f.prev.bg:SetAllPoints()
    f.prev.bg:SetVertexColor(0.08, 0.08, 0.09)
    f.prev.icon = f.prev:CreateTexture(nil, "ARTWORK")
    f.prev.icon:SetPoint("CENTER")
    f.prev.icon:SetSize(60, 60)
    f.icons = {}
    for i, key in ipairs(CRESTS) do
        local b = CreateFrame("Button", nil, f)
        b:SetSize(36, 36)
        b:SetPoint("TOPLEFT", 120 + ((i - 1) % 10) * 42, -30 - math.floor((i - 1) / 10) * 42)
        b.bg = K.Fill(b, C.raised)
        K.Border(b, C.line)
        b.t = b:CreateTexture(nil, "ARTWORK")
        b.t:SetPoint("TOPLEFT", 5, -5) b.t:SetPoint("BOTTOMRIGHT", -5, 5)
        b.t:SetTexture(ns.MEDIA .. "icons\\badges\\" .. key)
        b.key = key
        b:SetScript("OnClick", function(self) f.selIcon = self.key O.Refresh() end)
        f.icons[i] = b
    end
    f.cols = {}
    for i, hex in ipairs(CRESTCOL) do
        local b = CreateFrame("Button", nil, f)
        b:SetSize(28, 28)
        b:SetPoint("TOPLEFT", 120 + (i - 1) * 34, -128)
        b.t = b:CreateTexture(nil, "ARTWORK")
        b.t:SetAllPoints()
        b.t:SetColorTexture(tonumber(hex:sub(1, 2), 16) / 255, tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255, 1)
        K.Border(b, C.line)
        b.hex = hex
        b:SetScript("OnClick", function(self) f.selCol = self.hex O.Refresh() end)
        f.cols[i] = b
    end
    local save = K.Button(f, L["Save crest"], 160, 24, "primary", function()
        if not ns.Admin then return end
        local cfg = {}
        for k, v in pairs(ns.Admin.Cfg()) do cfg[k] = v end
        cfg.crest, cfg.crestc = f.selIcon or "", f.selCol or ""
        if ns.Admin.Save(cfg) then ns.print(L["Crest saved - the guild sees it after the next sync."]) end
        if ns.Rewards and ns.Rewards.UpdateCrest then ns.Rewards.UpdateCrest() end
    end)
    save:SetPoint("TOPLEFT", 120, -170)
    local clear = K.Button(f, L["No crest"], 120, 24, "ghost", function() f.selIcon = "" O.Refresh() end)
    clear:SetPoint("LEFT", save, "RIGHT", 8, 0)
end
REFRESH.crest = function(f)
    local cfg = ns.Admin and ns.Admin.Cfg() or {}
    if f.selIcon == nil then f.selIcon = cfg.crest or "" end
    if f.selCol == nil then f.selCol = (cfg.crestc ~= "" and cfg.crestc) or "e8b44a" end
    local hex = f.selCol
    local r, g, b = tonumber(hex:sub(1, 2), 16) / 255, tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255
    if f.selIcon ~= "" then f.prev.icon:SetTexture(ns.MEDIA .. "icons\\badges\\" .. f.selIcon) f.prev.icon:Show() else f.prev.icon:Hide() end
    f.prev.icon:SetVertexColor(r, g, b)
    for _, ib in ipairs(f.icons) do
        ib.t:SetVertexColor(r, g, b)
        K.SetBorderColor(ib, ib.key == f.selIcon and C.accent or C.line)
    end
    for _, cb in ipairs(f.cols) do K.SetBorderColor(cb, cb.hex == f.selCol and C.text or C.line) end
end

------------------------------------------------------------------------
-- Page
------------------------------------------------------------------------
local function setTab(key)
    page.tab = key
    page.seg:Select(key)
    for k, fr in pairs(page.tabs) do fr:SetShown(k == key) end
    if not page.tabs[key] then
        local fr = CreateFrame("Frame", nil, page)
        fr:SetPoint("TOPLEFT", 0, -40)
        fr:SetPoint("BOTTOMRIGHT", 0, 18)
        page.tabs[key] = fr
        local ok, e = pcall(BUILD[key], fr)
        if not ok then ns.err("officer/" .. key, e) end
    end
    S().officerTab = key
    O.Refresh()
end

ns.RegisterPage({
    key = "officer", title = "Guild care", order = 9.1, topbar = true, parent = "admin",
    sub = "Inactive, applicants, recruiting, gear, attendance, log, ban list, export and crest",
    visible = function() return true end,   -- visible to everyone, locked without permissions (Admin.lua lockPage)
    build = function(p)
        page = p
        p.tabs = {}
        local items = {}
        for _, t in ipairs(TABS) do items[#items + 1] = { key = t.key, text = L[t.text] } end
        p.seg = K.Segments(p, items, setTab)
        p.seg:SetPoint("TOPLEFT", 0, 0)
        local line = K.Divider(p)
        line:SetPoint("TOPLEFT", 0, -28)
        line:SetPoint("TOPRIGHT", 0, -28)
        local back = K.Button(p, "< " .. L["Guild leadership"], 150, 22, "ghost", function() ns.ShowPage("admin") end)
        back:SetPoint("TOPRIGHT", 0, 0)
        local tab = S().officerTab
        setTab(BUILD[tab or ""] and tab or "inactive")
    end,
    refresh = function(p)
        local fr = p.tabs[p.tab]
        if fr and REFRESH[p.tab] then
            local ok, e = pcall(REFRESH[p.tab], fr)
            if not ok then ns.err("officer/" .. p.tab, e) end
        end
    end,
})


------------------------------------------------------------------------
-- embedding in guild leadership: group with sub-tabs
------------------------------------------------------------------------
local TEXT = {}
for _, t in ipairs(TABS) do TEXT[t.key] = t.text end
TEXT.lootlog = "Loot log"
-- for extensions (GuildHistory.lua)
O.BUILD, O.REFRESH, O.TEXT, O.KIND_COL = BUILD, REFRESH, TEXT, KIND_COL
O.makeList = makeList
function O.BuildGroup(fr, keys)
    fr.keys, fr.subs = keys, {}
    local items = {}
    for _, k in ipairs(keys) do items[#items + 1] = { key = k, text = L[TEXT[k] or k] } end
    fr.seg = K.Segments(fr, items, function(k) fr.cur = k S().officerTab = k O.Refresh() end)
    fr.seg:SetPoint("TOPLEFT", 0, 0)
    local want = S().officerTab
    fr.cur = keys[1]
    for _, k in ipairs(keys) do if k == want then fr.cur = k end end
end
function O.RefreshGroup(fr)
    local k = fr.cur
    if not fr.subs[k] then
        local sub = CreateFrame("Frame", nil, fr)
        sub:SetPoint("TOPLEFT", 0, -36)
        sub:SetPoint("BOTTOMRIGHT", 0, 18)
        fr.subs[k] = sub
        O.frames[k] = sub
        local ok, e = pcall(BUILD[k], sub)
        if not ok then ns.err("officer/" .. k, e) end
    end
    for key, sub in pairs(fr.subs) do sub:SetShown(key == k) end
    fr.seg:Select(k)
    if REFRESH[k] then
        local ok, e = pcall(REFRESH[k], fr.subs[k])
        if not ok then ns.err("officer/" .. k, e) end
    end
end
end)
