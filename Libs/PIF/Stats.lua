-- Item scoring engine, used in VPS Hub with permission. Do not redistribute separately.
-- Pro Item Forever: lee las estadísticas de un objeto (de la API y del texto de su descripción).
-- Las estadísticas se guardan con nombres propios (str, agi, sta, int, spi, ap, crit, dmg, heal...).
-- Las frases se reconocen en castellano y en inglés; lo que no se reconoce se anota en la base de datos
-- (ProItemForeverDB.unknown) para poder mejorar el addon.
local _, hub = ...
local ns = hub.PIF

local Stats = {}
ns.Stats = Stats

local cache, cacheCount = {}, 0
local requested = {}

---------------------------------------------------------------------------
-- Lectura de la API
---------------------------------------------------------------------------
local MOD = {
    ITEM_MOD_STRENGTH_SHORT = "str",
    ITEM_MOD_AGILITY_SHORT = "agi",
    ITEM_MOD_STAMINA_SHORT = "sta",
    ITEM_MOD_INTELLECT_SHORT = "int",
    ITEM_MOD_SPIRIT_SHORT = "spi",
    ITEM_MOD_ATTACK_POWER_SHORT = "ap",
    ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "rap",
    ITEM_MOD_FERAL_ATTACK_POWER_SHORT = "feap",
    ITEM_MOD_SPELL_POWER_SHORT = "sp",
    ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "dmg",
    ITEM_MOD_SPELL_HEALING_DONE_SHORT = "heal",
    ITEM_MOD_MANA_REGENERATION_SHORT = "mp5",
    ITEM_MOD_HEALTH_REGENERATION_SHORT = "hp5",
    ITEM_MOD_BLOCK_VALUE_SHORT = "blockval",
    ITEM_MOD_DAMAGE_PER_SECOND_SHORT = "wdps",
    RESISTANCE0_NAME = "armor",
}

local function Put(stats, key, value)
    if type(value) ~= "number" or value == 0 then
        return
    end
    if key == "sp" then
        Put(stats, "dmg", value)
        Put(stats, "heal", value)
        return
    end
    local old = stats[key]
    if old == nil or math.abs(value) > math.abs(old) then
        stats[key] = value
    end
end

local function GetItemInfoCompat(link)
    if C_Item and C_Item.GetItemInfo then
        return C_Item.GetItemInfo(link)
    end
    if GetItemInfo then
        return GetItemInfo(link)
    end
end

local function GetItemInfoInstantCompat(link)
    if C_Item and C_Item.GetItemInfoInstant then
        return C_Item.GetItemInfoInstant(link)
    end
    if GetItemInfoInstant then
        return GetItemInfoInstant(link)
    end
end

local function ApiStats(link, stats)
    local t
    if C_Item and C_Item.GetItemStats then
        local ok, res = pcall(C_Item.GetItemStats, link)
        if ok and type(res) == "table" then
            t = res
        end
    end
    if not t and GetItemStats then
        local tmp = {}
        local ok = pcall(GetItemStats, link, tmp)
        if ok and next(tmp) then
            t = tmp
        end
    end
    if not t then
        return
    end
    for modKey, amount in pairs(t) do
        local key = MOD[modKey]
        if key and ns.IsUsable(amount) then
            Put(stats, key, tonumber(amount))
        end
    end
end

---------------------------------------------------------------------------
-- Texto de la descripción
---------------------------------------------------------------------------
local function ToColor(c)
    if type(c) ~= "table" then
        return nil
    end
    local r, g, b = c.r, c.g, c.b
    if r == nil and c.GetRGB then
        r, g, b = c:GetRGB()
    end
    if not (ns.IsUsable(r) and ns.IsUsable(g) and ns.IsUsable(b)) then
        return nil
    end
    return r, g, b
end

local scanner
local function Scanner()
    if not scanner then
        scanner = CreateFrame("GameTooltip", "VPSHubPIFScanner", UIParent, "GameTooltipTemplate")
        scanner:SetOwner(UIParent, "ANCHOR_NONE")
    end
    return scanner
end

-- Devuelve una lista { {left=, right=, r=, g=, b=}, ... } o nil si el cliente aún no tiene los datos.
local function TooltipLines(link)
    local lines = {}
    if C_TooltipInfo and C_TooltipInfo.GetHyperlink then
        local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
        if ok and type(data) == "table" and type(data.lines) == "table" then
            if TooltipUtil and TooltipUtil.SurfaceArgs then
                pcall(TooltipUtil.SurfaceArgs, data)
            end
            for _, line in ipairs(data.lines) do
                if TooltipUtil and TooltipUtil.SurfaceArgs then
                    pcall(TooltipUtil.SurfaceArgs, line)
                end
                local left, right = line.leftText, line.rightText
                if ns.IsUsable(left) or ns.IsUsable(right) then
                    local r, g, b = ToColor(line.leftColor)
                    local rr, rg, rb = ToColor(line.rightColor)
                    table.insert(lines, {
                        left = ns.IsUsable(left) and left or nil,
                        right = ns.IsUsable(right) and right or nil,
                        r = r, g = g, b = b, rr = rr, rg = rg, rb = rb,
                    })
                end
            end
            if #lines > 0 then
                return lines
            end
        end
    end
    -- alternativa: tooltip oculto
    local tip = Scanner()
    tip:ClearLines()
    tip:SetOwner(UIParent, "ANCHOR_NONE")
    local ok = pcall(tip.SetHyperlink, tip, link)
    if not ok then
        return nil
    end
    local name = tip:GetName()
    for i = 1, tip:NumLines() do
        local l, r = _G[name .. "TextLeft" .. i], _G[name .. "TextRight" .. i]
        if l then
            local lt = l:GetText()
            local rt = r and r:GetText() or nil
            local cr, cg, cb = l:GetTextColor()
            local rr, rg, rb
            if r and rt then
                rr, rg, rb = r:GetTextColor()
            end
            if lt or rt then
                table.insert(lines, { left = lt, right = rt, r = cr, g = cg, b = cb, rr = rr, rg = rg, rb = rb })
            end
        end
    end
    if #lines > 0 then
        return lines
    end
    return nil
end

local SCHOOL_WORDS = {
    { "sombra", "shadow", "shadow" }, { "escarcha", "frost", "frost" }, { "fuego", "fire", "fire" },
    { "arcan", "arcane", "arcane" }, { "sagrad", "holy", "holy" }, { "naturaleza", "nature", "nature" },
    { "natural", "nature", "nature" },
}

local function School(text)
    for _, w in ipairs(SCHOOL_WORDS) do
        if text:find(w[1], 1, true) or text:find(w[2], 1, true) then
            return w[3]
        end
    end
end

local function Num(s)
    if not s then
        return nil
    end
    return tonumber((s:gsub(",", ".")))
end

-- Cada regla recibe la frase normalizada (minúsculas, sin tildes) y devuelve:
--   nil            -> no es para mí
--   {clave=valor}  -> estadísticas reconocidas ({} = reconocida pero sin valor, p. ej. efectos condicionales)
local RULES = {}
local function rule(fn)
    table.insert(RULES, fn)
end

-- efectos condicionales, de conjunto, de uso o con probabilidad: no suman estadísticas fijas
rule(function(t)
    if t:find("^%(%d+%)") or t:find("^uso:") or t:find("^use:") or t:find("^probabilidad") or t:find("^chance")
        or t:find("^clases?:") or t:find("^classes?:") or t:find("^razas?:") or t:find("^races?:") then
        return {}
    end
    -- efectos con tiempo de reutilización ("...recibe 7 p. de daño de Fuego. (10ms de reutilización)"): son procs, no estadísticas
    if (t:find("^equipar:") or t:find("^equip:")) and (t:find("reutilizacion") or t:find("cooldown")) then
        return {}
    end
end)

-- estadísticas principales ("+7 aguante", "+3 Strength")
local PRIMARY = {
    { "fuerza", "str" }, { "strength", "str" }, { "agilidad", "agi" }, { "agility", "agi" },
    { "aguante", "sta" }, { "stamina", "sta" }, { "intelecto", "int" }, { "intellect", "int" },
    { "espiritu", "spi" }, { "spirit", "spi" },
}
rule(function(t)
    local sign, n, word = t:match("^([%+%-]?)(%d+) (%a+)$")
    if not n then
        return nil
    end
    for _, p in ipairs(PRIMARY) do
        if word == p[1] then
            local v = tonumber(n)
            return { [p[2]] = sign == "-" and -v or v }
        end
    end
end)
rule(function(t)
    local n = t:match("^%+(%d+) a todas las (%a+)") or t:match("^%+(%d+) all stats")
    if n then
        local v = tonumber(n)
        return { str = v, agi = v, sta = v, int = v, spi = v }
    end
end)

-- armadura, bloqueo, resistencias
rule(function(t)
    local n = t:match("^%+?(%d+) armadura$") or t:match("^%+?(%d+) armor$")
    if n then
        return { armor = tonumber(n) }
    end
    n = t:match("^(%d+) bloqueo$") or t:match("^(%d+) block$")
    if n then
        return { blockval = tonumber(n) }
    end
    n = t:match("^%+(%d+) resistencia a ") or t:match("^%+(%d+) [%a ]+ resistance$")
    if n then
        return { res = tonumber(n) }
    end
end)

-- pericia ("+10 pericia", "Equipar: Aumenta tu índice de pericia en 10.")
rule(function(t)
    local n = t:match("^%+(%d+) pericia$") or t:match("^%+(%d+) indice de pericia$") or t:match("^%+(%d+) expertise$")
        or t:match("^%+(%d+) expertise rating$") or t:match("aumenta tu pericia en (%d+)") or t:match("aumenta tu indice de pericia en (%d+)")
        or t:match("increases your expertise by (%d+)") or t:match("increases your expertise rating by (%d+)")
    if n then
        return { exp = tonumber(n) }
    end
end)

-- defensa
rule(function(t)
    local n = t:match("defensa aumentada %+?(%d+)") or t:match("increased defense %+?(%d+)")
        or t:match("aumenta tu defensa en (%d+)") or t:match("increases defense by (%d+)")
        or t:match("^%+(%d+) defensa") or t:match("^%+(%d+) defense")
    if n then
        return { def = tonumber(n) }
    end
end)

-- poder con hechizos y sanación (castellano)
rule(function(t)
    if not (t:find("hechizos") or t:find("sanacion") or t:find("curacion")) then
        return nil
    end
    if not t:find("^equipar:") then
        return nil
    end
    -- solo contra un tipo de enemigo ("el daño infligido a los no-muertos con hechizos..."): no es poder con hechizos general
    if t:find("infligido a ") or t:find("realizada a ") then
        return {}
    end
    local heal = t:find("sanacion") or t:find("curacion")
    local dmg = t:find("dano")
    local nums = {}
    for n in t:gmatch("(%d+) p%.") do
        table.insert(nums, tonumber(n))
    end
    if #nums == 0 then
        return nil
    end
    if heal and dmg then
        -- "la sanación realizada y hasta N p. el daño infligido con todos los hechizos" -> dos números
        if #nums >= 2 then
            local hpos, dpos = t:find("sanacion"), t:find("dano")
            if hpos < dpos then
                return { heal = nums[1], dmg = nums[2] }
            end
            return { dmg = nums[1], heal = nums[2] }
        end
        return { dmg = nums[1], heal = nums[1] }
    elseif heal then
        return { heal = nums[1] }
    elseif dmg then
        local tail = t:match("hechizos y efectos (.*)$") or t
        local school = School(tail)
        if school and not tail:find("magicos") then
            return { ["dmg_" .. school] = nums[1] }
        end
        return { dmg = nums[1] }
    end
end)

-- poder con hechizos y sanación (inglés)
rule(function(t)
    local a, b = t:match("increases healing done by up to (%d+) and damage done by up to (%d+)")
    if a then
        return { heal = tonumber(a), dmg = tonumber(b) }
    end
    local n = t:match("increases damage and healing done by magical spells and effects by up to (%d+)")
    if n then
        return { dmg = tonumber(n), heal = tonumber(n) }
    end
    n = t:match("increases healing done by spells and effects by up to (%d+)")
        or t:match("increases healing done by magical spells and effects by up to (%d+)")
    if n then
        return { heal = tonumber(n) }
    end
    -- solo contra un tipo de enemigo ("Increases damage done to Undead by magical spells..."): sin valor general
    if t:find("^equip: increases damage done to ") or t:find("^equip: increases healing done to ") then
        return {}
    end
    local word
    word, n = t:match("increases damage done by (%a+) spells and effects by up to (%d+)")
    if n then
        local school = School(word)
        if school then
            return { ["dmg_" .. school] = tonumber(n) }
        end
    end
    n = t:match("increases damage done by magical spells and effects by up to (%d+)")
    if n then
        return { dmg = tonumber(n) }
    end
end)

-- poder de ataque
rule(function(t)
    if not (t:find("poder de ataque") or t:find("attack power")) then
        return nil
    end
    if t:find(" contra ") or t:find(" against ") then
        return {}
    end
    local n = t:match("%+(%d+) p%. de poder de ataque a distancia") or t:match("%+(%d+) ranged attack power")
        or t:match("increases ranged attack power by (%d+)")
    if n then
        return { rap = tonumber(n) }
    end
    n = t:match("poder de ataque en (%d+)") or t:match("increases attack power by (%d+) in")
    if n and (t:find("gato") or t:find("oso") or t:find("cat") or t:find("bear") or t:find("forma") or t:find("form")) then
        return { feap = tonumber(n) }
    end
    n = t:match("%+(%d+) p%. de poder de ataque") or t:match("%+(%d+) attack power") or t:match("poder de ataque en (%d+)")
        or t:match("increases attack power by (%d+)")
    if n then
        return { ap = tonumber(n) }
    end
end)

-- regeneración
rule(function(t)
    local n, s = t:match("restaura %+?(%d+) p%. de mana cada (%d+) s")
    if not n then
        n, s = t:match("restores %+?(%d+) mana per (%d+) sec")
    end
    if n then
        return { mp5 = tonumber(n) * 5 / math.max(1, tonumber(s)) }
    end
    n, s = t:match("restaura %+?(%d+) p%. de salud cada (%d+) s")
    if not n then
        n, s = t:match("restores %+?(%d+) health per (%d+) sec")
    end
    if n then
        return { hp5 = tonumber(n) * 5 / math.max(1, tonumber(s)) }
    end
end)

-- porcentajes: crítico, golpe, esquivar, parar, bloquear (frases de Equipar)
rule(function(t)
    if not (t:find("^equipar:") or t:find("^equip:")) then
        return nil
    end
    if t:find("valor de bloqueo") or t:find("block value") then
        local v = Num(t:match("(%d+)%.?$")) or Num(t:match("en (%d+)"))
        return v and { blockval = v } or {}
    end
    -- efectos de una habilidad concreta ("de tu hechizo Ola de curación"): no son estadísticas generales
    if t:find(" de tus? ") or t:find(" of your ") or t:find(" your .* ability") or t:find(" tu habilidad") then
        return {}
    end
    -- "reduce la probabilidad de golpearte / de que te golpeen" (resistir silencios...): es de defensa, no de golpe
    if t:find("golpearte") or t:find("against you") or t:find("contra ti") then
        return {}
    end
    -- texto mal traducido de Forever en castellano ("Mejora un %1$.1f%%% tu probabilidad de conseguir un golpe crítico"):
    -- el número no llega, así que no se puede valorar
    if t:find("%1$", 1, true) then
        return {}
    end
    local pct = Num(t:match("(%d+[%.,]?%d*)%%"))
    local spell = t:find("hechizo") or t:find("spell")
    if not pct then
        return nil
    end
    if t:find("critic") then
        return { [spell and "scrit" or "crit"] = pct }
    end
    if t:find("golpear") or t:find("chance to hit") or t:find("impactar") or t:find("acert") then
        return { [spell and "shit" or "hit"] = pct }
    end
    if t:find("esquiv") or t:find("dodge") then
        return { dodge = pct }
    end
    if t:find("parar") or t:find("parry") or t:find("parad") then
        return { parry = pct }
    end
    if t:find("bloque") or t:find("block") then
        return { block = pct }
    end
end)

-- daño por segundo del arma
rule(function(t)
    local n = t:match("%((%d+[%.,]%d+) dano por segundo%)") or t:match("%((%d+[%.,]%d+) damage per second%)")
    if n then
        return { wdps = Num(n) }
    end
end)

local function NoteUnknown(raw, t)
    if not ns.db or not ns.db.unknown then
        return
    end
    local key = (t:gsub("%d+[%.,]?%d*", "#"))
    if #key > 160 then
        key = key:sub(1, 160)
    end
    local u = ns.db.unknown
    if u[key] == nil then
        local count = 0
        for _ in pairs(u) do
            count = count + 1
        end
        if count >= 120 then
            return
        end
        u[key] = { n = 0, ex = raw }
    end
    u[key].n = u[key].n + 1
end

-- Interpreta una línea; devuelve true si ha encontrado algo (o la ha reconocido como "sin valor").
function Stats.ParseLine(raw, stats)
    local t = ns.Normalize(raw)
    t = t:gsub("^%s+", ""):gsub("%s+$", "")
    if t == "" then
        return false
    end
    for i = 1, #RULES do
        local res = RULES[i](t)
        if res then
            for k, v in pairs(res) do
                Put(stats, k, v)
            end
            return true
        end
    end
    if t:find("^equipar:") or t:find("^equip:") then
        NoteUnknown(raw, t)
    end
    return false
end

---------------------------------------------------------------------------
-- Objeto completo
---------------------------------------------------------------------------
local BODY_SLOTS = {
    INVTYPE_HEAD = true, INVTYPE_SHOULDER = true, INVTYPE_CHEST = true, INVTYPE_ROBE = true, INVTYPE_WAIST = true,
    INVTYPE_LEGS = true, INVTYPE_FEET = true, INVTYPE_WRIST = true, INVTYPE_HAND = true,
}
-- mayor tipo de armadura que puede llevar cada clase: 1 tela, 2 cuero, 3 malla, 4 placas.
-- Como en Classic: guerreros y paladines llevan placas desde el nivel 40; cazadores y chamanes, malla desde el 40.
local MAX_ARMOR_BASE = { WARRIOR = 3, PALADIN = 3, HUNTER = 2, SHAMAN = 2, ROGUE = 2, DRUID = 2, PRIEST = 1, MAGE = 1, WARLOCK = 1 }
local ARMOR_UPGRADE_LEVEL = 40
local SHIELD_CLASSES = { WARRIOR = true, PALADIN = true, SHAMAN = true }
local RELIC_SUBCLASS = { [7] = "PALADIN", [8] = "DRUID", [9] = "SHAMAN", [10] = "DEATHKNIGHT" }
local RANGED_WEAPON_CLASSES = { -- subclase de arma -> clases que pueden usarla
    [2] = { WARRIOR = true, HUNTER = true, ROGUE = true },   -- arcos
    [3] = { WARRIOR = true, HUNTER = true, ROGUE = true },   -- armas de fuego
    [18] = { WARRIOR = true, HUNTER = true, ROGUE = true },  -- ballestas
    [16] = { WARRIOR = true, HUNTER = true, ROGUE = true },  -- arrojadizas
    [19] = { PRIEST = true, MAGE = true, WARLOCK = true },   -- varitas
}

-- Cosas que una clase NUNCA puede usar (escudos, reliquias de otra clase, varitas, arcos...).
function Stats.ClassCanEverUse(classFile, classID, subClassID)
    if classID == 4 then
        if subClassID == 6 then
            return SHIELD_CLASSES[classFile] == true
        end
        if RELIC_SUBCLASS[subClassID] then
            return RELIC_SUBCLASS[subClassID] == classFile
        end
    elseif classID == 2 then
        local allowed = RANGED_WEAPON_CLASSES[subClassID]
        if allowed then
            return allowed[classFile] == true
        end
    end
    return true
end

-- Tipo de armadura permitido a este nivel (solo se usa si la descripción no trae colores).
function Stats.ArmorOkAtLevel(classFile, level, classID, subClassID, equipLoc)
    if classID == 4 and BODY_SLOTS[equipLoc] and subClassID and subClassID >= 1 and subClassID <= 4 then
        local max = MAX_ARMOR_BASE[classFile] or 4
        if (classFile == "WARRIOR" or classFile == "PALADIN" or classFile == "HUNTER" or classFile == "SHAMAN") and (level or 1) >= ARMOR_UPGRADE_LEVEL then
            max = max + 1
        end
        return subClassID <= max
    end
    return true
end

-- huecos cuyas piezas no traen armadura propia: si traen armadura, es armadura extra
local BONUS_ARMOR_SLOTS = {
    INVTYPE_NECK = true, INVTYPE_FINGER = true, INVTYPE_TRINKET = true, INVTYPE_WEAPON = true, INVTYPE_2HWEAPON = true,
    INVTYPE_WEAPONMAINHAND = true, INVTYPE_WEAPONOFFHAND = true, INVTYPE_HOLDABLE = true, INVTYPE_RANGED = true,
    INVTYPE_RANGEDRIGHT = true, INVTYPE_THROWN = true, INVTYPE_RELIC = true,
}

local function WipeCache()
    cache, cacheCount = {}, 0
end
Stats.WipeCache = WipeCache

local function RequestData(id)
    if id and not requested[id] then
        requested[id] = true
        if C_Item and C_Item.RequestLoadItemDataByID then
            pcall(C_Item.RequestLoadItemDataByID, id)
        elseif GetItemInfo then
            pcall(GetItemInfo, id)
        end
    end
end

-- Devuelve una tabla con todo lo necesario para valorar el objeto, o nil si no es equipable.
-- info.pending = true cuando el cliente todavía no tiene los datos (se vuelve a leer más tarde).
function Stats.Read(link)
    if type(link) ~= "string" or not ns.IsUsable(link) then
        return nil
    end
    local hit = cache[link]
    if hit then
        return hit
    end
    local id, _, _, equipLoc, _, classID, subClassID = GetItemInfoInstantCompat(link)
    if not id then
        return nil
    end
    local info = { link = link, id = id, equipLoc = equipLoc, classID = classID, subClassID = subClassID, stats = {} }
    if not equipLoc or equipLoc == "" or equipLoc == "INVTYPE_NON_EQUIP" or equipLoc == "INVTYPE_NON_EQUIP_IGNORE" then
        info.notGear = true
        return info
    end
    local name, _, quality, ilvl, minLevel = GetItemInfoCompat(link)
    info.name, info.quality, info.ilvl, info.minLevel = name, quality, ilvl, minLevel or 0

    ApiStats(link, info.stats)
    local lines = TooltipLines(link)
    if not lines then
        info.pending = true
        RequestData(id)
        return info
    end
    local speed, dmgMin, dmgMax
    for _, line in ipairs(lines) do
        local left, right = line.left, line.right
        if line.r ~= nil or line.rr ~= nil then
            info.hasColor = true
        end
        if left then
            local nl = ns.Normalize(left)
            Stats.ParseLine(left, info.stats)
            if nl:find("unico%-equipado") or nl:find("unique%-equipped") then
                info.unique = true
            end
            -- nivel requerido leído del texto (por si la API de objetos aún no lo tiene)
            local lv = nl:match("^necesitas ser de nivel (%d+)") or nl:match("^requires level (%d+)") or nl:match("^requiere nivel (%d+)")
            if lv then
                info.minLevel = math.max(info.minLevel or 0, tonumber(lv))
            end
            -- rango de daño del arma y velocidad ("46 - 87 Daño" | "Velocidad 2.80")
            local a, b = left:match("^(%d+)%s*%-%s*(%d+)")
            if a and right then
                local s = right:match("(%d+[%.,]%d+)")
                if s then
                    dmgMin, dmgMax, speed = tonumber(a), tonumber(b), Num(s)
                end
            end
            -- rojo = requisito que no cumples (nivel, clase, tipo de armadura/arma, reputación...)
            if line.r and line.r > 0.85 and (line.g or 1) < 0.3 and (line.b or 1) < 0.3 then
                local isLevel = nl:find("^necesitas ser de nivel") or nl:find("^requires level") or nl:find("^requiere nivel")
                local isDurability = nl:find("^durabilidad") or nl:find("^durability")
                if not isLevel and not isDurability then
                    info.redLine = left
                end
            end
        end
        if right and (right:match("^%s*%d") == nil) then
            -- la columna derecha del hueco ("Cuero", "Malla"...) también puede ir en rojo
            if line.rr and line.rr > 0.85 and (line.rg or 1) < 0.3 and (line.rb or 1) < 0.3 then
                info.redLine = info.redLine or right
            end
        end
    end
    if speed and speed > 0 then
        info.speed = speed
        if not info.stats.wdps and dmgMin then
            info.stats.wdps = ((dmgMin + dmgMax) / 2) / speed
        end
    end
    -- la armadura de un anillo, un collar, un abalorio o un arma es armadura EXTRA (no la trae la pieza por ser de tela, cuero, malla o placas):
    -- vale lo que diga su peso propio (armorbonus), como en Forever Leveling BiS
    if info.stats.armor and BONUS_ARMOR_SLOTS[equipLoc] then
        info.stats.armorbonus = (info.stats.armorbonus or 0) + info.stats.armor
        info.stats.armor = nil
    end
    info.dps = info.stats.wdps
    cacheCount = cacheCount + 1
    if cacheCount > 800 then
        WipeCache()
    end
    cache[link] = info
    return info
end

-- Para depuración: lista de estadísticas en texto
function Stats.Describe(stats)
    local keys = {}
    for k in pairs(stats) do
        table.insert(keys, k)
    end
    table.sort(keys)
    local parts = {}
    for _, k in ipairs(keys) do
        table.insert(parts, string.format("%s=%s", k, tostring(math.floor(stats[k] * 100 + 0.5) / 100)))
    end
    return table.concat(parts, " ")
end

ns.On("GET_ITEM_INFO_RECEIVED", function(_, id)
    if id then
        requested[id] = nil
    end
    ns.Fire("PIF_ITEM_DATA")
end)
