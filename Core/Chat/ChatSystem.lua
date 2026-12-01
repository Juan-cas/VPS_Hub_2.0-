-- Empty system events create real chat lines in the Forever client.
-- Filter before AddMessage so other chat displays don't mirror empty lines either.
local ADDON, ns = ...
local issecret = issecretvalue or function() return false end
local function emptySystem(_, event, text)
    if event ~= "CHAT_MSG_SYSTEM" or issecret(text) then return false end
    return type(text) == "string" and text == ""
end
ns.ChatSystem = { Filter = emptySystem }
local add = ChatFrame_AddMessageEventFilter or (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter)
if add then add("CHAT_MSG_SYSTEM", emptySystem) end

-- level from the guild roster (for the online window); nil for people outside the guild
local function guildLevel(name)
    if not (IsInGuild and IsInGuild() and GetNumGuildMembers and GetGuildRosterInfo) then return nil end
    local short = name:gsub("%-.*$", "")
    for i = 1, GetNumGuildMembers() or 0 do
        local n, _, _, lvl = GetGuildRosterInfo(i)
        if type(n) == "string" and not issecret(n) and n:gsub("%-.*$", "") == short then return tonumber(lvl) end
    end
end
ns.ChatSystem.GuildLevel = guildLevel
