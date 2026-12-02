-- Item scoring engine, used in VPS Hub with permission. Do not redistribute separately.
-- Pro Item Forever: puntuación de un objeto para tu especialización, tu modo (JcE / JcJ) y tu nivel.
-- puntuación = suma(estadística x peso) + daño por segundo del arma x peso del arma (+ lo que suma o resta su velocidad).
-- Los pesos ya vienen para tu nivel (Specs:Weights, Data\Model.lua): las estadísticas en % valen «por cada 1 %».
local _, hub = ...
local ns = hub.PIF
local L = ns.L

local Score = {}
ns.Score = Score

-- Rasgos de raza que cambian qué pieza es mejor: multiplican lo que vale una estadística de los objetos (como en Forever Leveling BiS).
-- Humano: El espíritu humano, +10 % de Espíritu. Gnomo: Mente expansiva, +5 % de maná máximo (el Intelecto vale un 5 % más).
local RACE_MULT = { [1] = { spi = 1.10 }, [7] = { int = 1.05 } }
-- Velocidad de referencia de cada tipo de arma cuando los pesos no la traen: a esa velocidad el arma vale solo por su daño por segundo.
local SPEED_REF = { twoHand = 3.3, ranged = 2.8, other = 2.4 }

-- Lo que valía 1 % (de crítico, golpe...) en los pesos fijos de antes, por nivel: solo para los perfiles que no tienen pesos por nivel.
function Score.PctUnit(level)
    return math.max(1.5, 0.17 * (level or 1) - 3)
end

local SCHOOLS = { arcane = true, fire = true, frost = true, holy = true, nature = true, shadow = true }

-- Qué tabla de listas usar de un perfil: la del modo pedido (JcE / JcJ) y, si esa no llega al nivel del jugador y la del otro modo sí
-- (las listas de los niveles 35-60 solo existen en JcE), la del otro. Devuelve la tabla {[nivel] = lista} y el modo que se usa.
function ns.PickBisMode(byProfile, mode, level)
    if not byProfile then
        return nil, mode
    end
    local other = (mode == "pve") and "pvp" or "pve"
    local mine, theirs = byProfile[mode], byProfile[other]
    local function Highest(t)
        local m = 0
        for lv in pairs(t or {}) do
            if lv > m then
                m = lv
            end
        end
        return m
    end
    if mine and (not theirs or Highest(mine) >= (level or 1) or Highest(mine) >= Highest(theirs)) then
        return mine, mode
    end
    if theirs then
        return theirs, other
    end
    return nil, mode
end

-- ¿Está este objeto en la lista de mejor equipo (foreverchanges.pro y webs de nivel 35-60) de tu clase / especialización / modo?
local bisCache = {}
local function BiSSet(classFile, profile, mode, level)
    local key = classFile .. "|" .. tostring(profile) .. "|" .. mode .. "|" .. level
    local hit = bisCache[key]
    if hit ~= nil then
        return hit or nil
    end
    local set = false
    local byClass = ns.Data.BiS and ns.Data.BiS[classFile]
    local byProfile = byClass and byClass[profile]
    local byMode = ns.PickBisMode(byProfile, mode, level)
    if byMode then
        -- la lista del nivel más bajo que cubra al jugador (20 para <=20, 30 para 21-30, 35 para 31-35...); si pasa de todos, la más alta
        local best, bestLv
        for lv, ids in pairs(byMode) do
            if lv >= level and (not bestLv or lv < bestLv) then
                best, bestLv = ids, lv
            end
        end
        if not best then
            for lv, ids in pairs(byMode) do
                if not bestLv or lv > bestLv then
                    best, bestLv = ids, lv
                end
            end
        end
        if best then
            set = {}
            for _, id in ipairs(best) do
                set[id] = true
            end
        end
    end
    bisCache[key] = set
    return set or nil
end

local adjusted = {}

function Score.WipeCache()
    bisCache = {}
    adjusted = {}
end

-- Si tus talentos convierten Intelecto en poder de ataque / con hechizos, el Intelecto vale más (y si no, menos).
local function ApplyConversions(w)
    if not w.intConv then
        return w
    end
    local conv = ns.Specs:Conversions()
    local ratio = conv and conv[w.intConv]
    if ratio == nil then
        return w
    end
    local hit = adjusted[w]
    if hit and hit.ratio == ratio then
        return hit.w
    end
    local copy = {}
    for k, v in pairs(w) do
        copy[k] = v
    end
    local base = w.intBase or 0
    copy.int = base + ratio * ((w.int or 0) - base)
    adjusted[w] = { ratio = ratio, w = copy }
    return copy
end

---------------------------------------------------------------------------
-- Tus estadísticas actuales: si ya tienes el golpe necesario, más golpe vale mucho menos.
-- Límite de golpe como en Classic: contra jefes de banda (JcE) 9% cuerpo a cuerpo / a distancia y 16% con hechizos;
-- contra jugadores (JcJ) bastante menos.
---------------------------------------------------------------------------
local HIT_CAP = { pve = { phys = 9, spell = 16 }, pvp = { phys = 6, spell = 4 } }

local function SafeNumber(fn, ...)
    if type(fn) ~= "function" then
        return nil
    end
    local ok, v = pcall(fn, ...)
    if ok and type(v) == "number" and ns.IsUsable(v) then
        return v
    end
end

-- golpe actual en %: cuerpo a cuerpo, a distancia, hechizos (nil si el juego no lo da)
function Score.CurrentHit()
    local function rating(cr)
        if cr and GetCombatRatingBonus then
            return SafeNumber(GetCombatRatingBonus, cr) or 0
        end
        return 0
    end
    local melee, ranged, spell = SafeNumber(GetHitModifier), SafeNumber(GetRangedHitModifier), SafeNumber(GetSpellHitModifier)
    if melee then
        melee = melee + rating(_G.CR_HIT_MELEE)
    end
    if ranged then
        ranged = ranged + rating(_G.CR_HIT_RANGED)
    end
    if spell then
        spell = spell + rating(_G.CR_HIT_SPELL)
    end
    return melee, ranged, spell
end

-- 1 mientras te falte golpe; baja hasta 0.2 cuando ya llegas al límite
local function HitFactor(now, cap)
    if not now or now <= cap - 2 then
        return 1
    end
    if now >= cap then
        return 0.2
    end
    return 1 - 0.8 * (now - (cap - 2)) / 2
end
Score.HitFactor = HitFactor

-- role: "mh" (mano principal), "oh" (mano izquierda), "2h" (dos manos), "rng" (a distancia) o nil (armadura, joyas...)
-- Devuelve puntuación y un desglose { clave = puntos } para explicarla.
function Score:OfItem(info, role, ctx)
    ctx = ctx or self:Context()
    local w = ctx.w
    if not w or not info or not info.stats then
        return 0, {}
    end
    local total, detail = 0, {}
    local mult = ctx.raceMult
    for key, amount in pairs(info.stats) do
        if key ~= "wdps" then
            local weight = w[key]
            if type(weight) == "number" and weight ~= 0 then
                local v = amount * weight * (mult and mult[key] or 1)
                if key == "hit" then
                    v = v * (ctx.hitFactor or 1)
                elseif key == "shit" then
                    v = v * (ctx.shitFactor or 1)
                end
                total = total + v
                detail[key] = v
            end
        end
    end
    -- arma: su daño por segundo, y su velocidad (por cada 0,1 s más lenta que la de referencia, lo que diga su peso; puede restar, pero el arma
    -- nunca vale menos que nada)
    local dps = info.stats.wdps
    if dps and dps > 0 and role then
        local k, sw, ref
        if role == "rng" then
            k, sw, ref = w.wdps_rng, w.rangedSpeed, w.rangedSpeedRef or SPEED_REF.ranged
        elseif role == "oh" then
            -- en la mano izquierda el arma pega la mitad
            k, sw, ref = w.wdps_oh or (w.wdps and w.wdps * 0.5), w.ohSpeed, w.ohSpeedRef or SPEED_REF.other
        else
            k, sw, ref = w.wdps, w.speed, w.speedRef or (role == "2h" and SPEED_REF.twoHand or SPEED_REF.other)
        end
        if k and k ~= 0 then
            local v = dps * k
            local speed = info.speed
            if type(sw) == "number" and sw ~= 0 and speed then
                v = math.max(0, v + (speed - ref) * 10 * sw)
            else
                local pref = (role == "oh" and w.speed_oh) or ((role == "mh" or role == "2h") and w.speed_mh) or nil
                if pref and speed then
                    local m = 1 + pref * 0.10 * (speed - 2.0)
                    v = v * math.max(0.7, math.min(1.3, m))
                end
            end
            local needDagger = (role == "oh" and w.dagger_oh) or ((role == "mh" or role == "2h") and w.dagger_mh)
            if needDagger and info.subClassID ~= 15 then
                v = v * 0.4
            end
            total = total + v
            detail.weapon = v
        end
    end
    -- (estar en tu lista de mejor equipo ya no suma puntos: la mejora es solo la cuenta; la lista se sigue enseñando)
    if ctx.bis and ctx.bis[info.id] then
        detail.bis = true
    end
    return total, detail
end

-- Lo que vale 1 punto de la estadística principal de esos pesos (Fuerza, Agilidad, Intelecto, o lo que cuesta lo mismo en un objeto de poder
-- con hechizos o de sanación; el Aguante, para los tanques). Sirve para comparar puntuaciones de clases distintas.
local TANKS = { tank = true, bear = true }
function Score.MainUnit(w, profile)
    if not w then
        return 1
    end
    local u = math.max(w.str or 0, w.agi or 0, w.int or 0, (w.dmg or 0) / 0.86, (w.heal or 0) / 0.45)
    if TANKS[profile] then
        u = math.max(u, w.sta or 0)
    end
    return u > 0 and u or 1
end

local function RaceMult()
    if not UnitRace then
        return nil
    end
    local ok, _, _, raceID = pcall(UnitRace, "player")
    return ok and RACE_MULT[raceID] or nil
end

-- Contexto de puntuación del jugador: pesos, nivel, lista de mejor equipo...
function Score:Context()
    local w, src, profile, mode, classFile, info = ns.Specs:Weights()
    if w then
        w = ApplyConversions(w)
    end
    local level = UnitLevel("player") or 1
    local ctx = {
        w = w, src = src, profile = profile, mode = mode, classFile = classFile, level = level, model = info,
        pctUnit = 1,                                   -- (los pesos ya vienen por cada 1 % a tu nivel)
        raceMult = RaceMult(),
        margin = (ns.db and ns.db.settings.margin or 3) / 100,
    }
    if w then
        local caps = HIT_CAP[ns.Mode()] or HIT_CAP.pve
        local melee, ranged, spell = Score.CurrentHit()
        local rangedClass = (w.wdps_rng or 0) > (w.wdps or 0)
        ctx.hitFactor = HitFactor(rangedClass and ranged or melee, caps.phys)
        ctx.shitFactor = HitFactor(spell, caps.spell)
        ctx.bis = BiSSet(classFile, profile, ns.Mode(), level)
        -- ¿puedes llevar dos armas? Si ya las llevas, sí; si no, lo que diga el juego; si no lo dice, el perfil.
        local isDual, can
        if IsDualWielding then
            local ok, v = pcall(IsDualWielding)
            if ok and type(v) == "boolean" then
                isDual = v
            end
        end
        if CanDualWield then
            local ok, v = pcall(CanDualWield)
            if ok and type(v) == "boolean" then
                can = v
            end
        end
        if isDual then
            ctx.dual = true
        elseif can ~= nil then
            ctx.dual = can
        else
            ctx.dual = w.dual and true or false
        end
    end
    return ctx
end

-- Contexto para puntuar un objeto como lo haría OTRA clase / especialización (para avisar de compañeros de grupo).
-- No conocemos su equipo ni sus talentos: solo sus pesos de estadísticas a su nivel (los de la especialización por defecto de su perfil).
function Score:ContextFor(classFile, profile, mode, level)
    local w, src, info = ns.Specs:WeightsFor(classFile, profile, mode, level or 1)
    if not w then
        return nil
    end
    return {
        w = w, src = src, model = info, profile = profile, mode = mode, classFile = classFile, level = level or 1,
        pctUnit = 1, margin = 0, hitFactor = 1, shitFactor = 1,
        dual = w.dual and true or false,
    }
end

---------------------------------------------------------------------------
-- Depuración (/pif pesos, /pif objeto)
---------------------------------------------------------------------------
-- Lo que vale cada estadística para ti a tu nivel, en el idioma del juego, y al final la prioridad: de la que más te conviene a la que menos
-- (la misma que la pestaña «Estadísticas»: Need.Ranked). Antes acababa con una frase fija en inglés escrita para los pesos de antes.
function Score:PrintWeights()
    local ctx = self:Context()
    local w, profile, mode, info = ctx.w, ctx.profile, ctx.mode, ctx.model
    if not w then
        ns.Print(L.NO_CLASS_DATA)
        return
    end
    local className = UnitClass and UnitClass("player")
    ns.Print(string.format(L.WEIGHTS_HEAD, tostring(className or ctx.classFile), ns.Specs:Label(profile), ns.ModeName(mode)))
    if info then
        local from, to = info.from or 1, info.to or 60
        ns.Print("  " .. (from == to and string.format(L.WEIGHTS_LEVEL_ONE, ctx.level) or string.format(L.WEIGHTS_LEVEL, ctx.level, from, to)))
    end
    local conv = w.intConv and ns.Specs:Conversions()
    if conv then
        ns.Print("  " .. string.format(L.WEIGHTS_INT_CONV, conv.ap * 100, conv.sp * 100))
    end
    local Need = ns.Need
    local parts = {}
    for _, s in ipairs(Need.Ranked(w, ctx)) do
        parts[#parts + 1] = Need.StatName(s.key) .. " " .. Need.Dec(s.w) .. (Need.PER_PCT[s.key] and L.WEIGHTS_PER_PCT or "")
    end
    for _, key in ipairs({ "wdps", "wdps_rng" }) do
        if (tonumber(w[key]) or 0) >= 0.1 then
            parts[#parts + 1] = Need.StatName(key) .. " " .. Need.Dec(w[key])
        end
    end
    if #parts > 0 then
        ns.Print("  " .. string.format(L.WEIGHTS_VALUES, table.concat(parts, " · ")))
    end
    local order, weapon = Need.PriorityText(w, ctx)
    if weapon then
        ns.Print("  " .. weapon)
    end
    if order ~= "" then
        ns.Print("  " .. string.format(L.PRIO_ORDER, order))
    end
end

function Score:PrintItem(arg)
    local link = arg and arg:match("(|c%x+|Hitem:.-|h%[.-%]|h|r)") or arg and arg:match("(item:[%d:%-]+)")
    if not link and GameTooltip and GameTooltip.GetItem then
        local _, l = GameTooltip:GetItem()
        link = l
    end
    if not link then
        ns.Print("/pif objeto [enlace]")
        return
    end
    local info = ns.Stats.Read(link)
    if not info then
        ns.Print("?")
        return
    end
    ns.Print(tostring(link) .. "  " .. tostring(info.equipLoc) .. (info.pending and "  (datos pendientes)" or ""))
    ns.Print("  " .. ns.Stats.Describe(info.stats) .. (info.speed and (" velocidad=" .. info.speed) or ""))
    if info.redLine then
        ns.Print("  línea en rojo: " .. tostring(info.redLine))
    end
    local ctx = self:Context()
    local role = ns.Plan and ns.Plan.RoleFor and ns.Plan.RoleFor(info.equipLoc)
    local score, detail = self:OfItem(info, role, ctx)
    local parts = {}
    for k, v in pairs(detail) do
        table.insert(parts, k .. "=" .. (type(v) == "number" and string.format("%.1f", v) or tostring(v)))
    end
    table.sort(parts)
    ns.Print(string.format("  puntuación %.1f (%s)", score, table.concat(parts, " ")))
    if ns.Plan then
        local res = ns.Plan:Evaluate(link)
        ns.Print("  resultado: " .. tostring(res.status) .. (res.gain and string.format(" +%d%%", ns.Pct(res.gain)) or ""))
    end
end
