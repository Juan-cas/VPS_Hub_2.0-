-- Item scoring engine, used in VPS Hub with permission. Do not redistribute separately.
-- Shim: the few helpers of Pro Item Forever's Core.lua that the scoring files use.
local _, hub = ...
local ns = { Data = {}, char = {}, db = { settings = { margin = 3 }, unknown = {} } }
hub.PIF = ns
ns.isSpanish = (GetLocale and GetLocale() or ""):find("^es") ~= nil
ns.L = setmetatable({}, { __index = function(_, k) return k end })
function ns.Print(msg) if hub.print then hub.print(tostring(msg)) end end
function ns.SafeCall(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, a, b, c, d = pcall(fn, ...)
    if ok then return a, b, c, d end
end
function ns.Safe(fn) return function(...) return ns.SafeCall(fn, ...) end end
local frame, handlers = CreateFrame("Frame"), {}
function ns.On(event, fn)
    if not handlers[event] then
        handlers[event] = {}
        if not event:find("^PIF_") then pcall(frame.RegisterEvent, frame, event) end
    end
    table.insert(handlers[event], fn)
end
function ns.Fire(event, ...)
    for _, fn in ipairs(handlers[event] or {}) do ns.SafeCall(fn, event, ...) end
end
frame:SetScript("OnEvent", function(_, event, ...) ns.Fire(event, ...) end)
function ns.After(sec, fn) if C_Timer and C_Timer.After then C_Timer.After(sec, ns.Safe(fn)) else ns.SafeCall(fn) end end
function ns.Debounce(delay, fn)
    local pending = false
    return function()
        if pending then return end
        pending = true
        ns.After(delay, function() pending = false fn() end)
    end
end
function ns.IsUsable(v)
    if v == nil then return false end
    if issecretvalue and issecretvalue(v) then return false end
    return true
end
function ns.Pct(gain) return math.min(999, math.floor((gain or 0) * 100 + 0.5)) end
local ACCENTS = { { "\195[\161\129]", "a" }, { "\195[\169\137]", "e" }, { "\195[\173\141]", "i" },
    { "\195[\179\147]", "o" }, { "\195[\186\154\188\156]", "u" }, { "\195[\177\145]", "n" } }
function ns.Normalize(text)
    if type(text) ~= "string" then return "" end
    for i = 1, #ACCENTS do text = text:gsub(ACCENTS[i][1], ACCENTS[i][2]) end
    return (text:lower())
end
function ns.Mode() return ns.char.mode or "pve" end
function ns.ModeName(mode) return (mode or ns.Mode()) == "pvp" and "PvP" or "PvE" end
