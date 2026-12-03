-- Item scoring engine, used in VPS Hub with permission. Do not redistribute separately.
-- Pro Item Forever: detecta tu especialización leyendo los talentos y elige los pesos de estadísticas (los de tu nivel).
-- En Forever los talentos son un único árbol de rasgos (C_Traits) dividido en tres grupos, como en Classic.
local _, hub = ...
local ns = hub.PIF
local L = ns.L

local Specs = {}
ns.Specs = Specs

local cached

local function ClassFile()
    local _, class = UnitClass("player")
    return class
end
Specs.ClassFile = ClassFile

local function CallOK(fn, ...)
    if type(fn) ~= "function" then
        return nil
    end
    local ok, a, b = pcall(fn, ...)
    if ok then
        return a, b
    end
end

local function ActiveConfigID()
    local cid
    local SI = C_SpecializationInfo
    if SI and SI.GetActiveSpecGroup and SI.GetCombatConfigIDForSpecGroup then
        local group = CallOK(SI.GetActiveSpecGroup)
        if group then
            cid = CallOK(SI.GetCombatConfigIDForSpecGroup, group)
        end
    end
    if not cid and C_ClassTalents and C_ClassTalents.GetActiveConfigID then
        cid = CallOK(C_ClassTalents.GetActiveConfigID)
    end
    return cid
end

-- Devuelve { {name=, points=, groupID=}, ... } en el orden en que el juego muestra los tres árboles.
function Specs:ReadTrees()
    if not (C_Traits and C_Traits.GetConfigInfo and C_Traits.GetGroupDisplayInfoByTreeID and C_Traits.GetGroupCurrencyInfo) then
        return nil, "sin C_Traits"
    end
    local cid = ActiveConfigID()
    if not cid then
        return nil, "sin configuración de talentos"
    end
    local info = CallOK(C_Traits.GetConfigInfo, cid)
    local treeID = info and info.treeIDs and info.treeIDs[1]
    if not treeID then
        return nil, "sin árbol"
    end
    local displays = CallOK(C_Traits.GetGroupDisplayInfoByTreeID, treeID)
    if type(displays) ~= "table" or #displays == 0 then
        return nil, "sin grupos"
    end
    local groupIDs = {}
    for _, d in ipairs(displays) do
        table.insert(groupIDs, d.groupID)
    end
    local currency = CallOK(C_Traits.GetGroupCurrencyInfo, cid, groupIDs) or {}
    local trees = {}
    for i, d in ipairs(displays) do
        local points = 0
        for _, g in ipairs(currency) do
            if g.traitNodeGroupID == d.groupID and g.currencyInfos and g.currencyInfos[1] then
                points = tonumber(g.currencyInfos[1].spent) or 0
            end
        end
        trees[i] = { name = d.displayName or "?", points = points, groupID = d.groupID, index = i }
    end
    return trees
end

local function ProfileForTree(classFile, tree)
    local list = ns.Data.Trees[classFile]
    if not list then
        return nil
    end
    local name = ns.Normalize(tree.name)
    for _, entry in ipairs(list) do
        for _, word in ipairs(entry[2]) do
            if name:find(word, 1, true) then
                return entry[1]
            end
        end
    end
    if list[tree.index] then
        return list[tree.index][1]
    end
end

-- Perfil según talentos: el árbol con más puntos. Sin puntos (niveles bajos) -> perfil por defecto.
function Specs:Detect()
    local classFile = ClassFile()
    local default = ns.Data.DefaultProfile[classFile]
    local trees, err = self:ReadTrees()
    if not trees then
        return default, "default", nil, err
    end
    local best
    for _, t in ipairs(trees) do
        if t.points > 0 and (not best or t.points > best.points) then
            best = t
        end
    end
    if not best then
        return default, "default", trees
    end
    return ProfileForTree(classFile, best) or default, "talents", trees
end

local convCache

function Specs:Invalidate()
    cached = nil
    convCache = nil
    if self.WipeWeights then
        self:WipeWeights()
    end
end

---------------------------------------------------------------------------
-- Talentos que convierten Intelecto en poder de ataque o poder con hechizos
-- (Puntería cuidadosa del cazador, Destreza mental del chamán, Campeón de la Luz del paladín...).
-- No se buscan por nombre sino por lo que dice su descripción: "intelecto" junto a "poder de ataque"
-- (o a daño/sanación). La conversión se estima como rangos gastados / rangos máximos.
---------------------------------------------------------------------------
local function SpellDescription(spellID)
    if C_Spell and C_Spell.GetSpellDescription then
        local ok, d = pcall(C_Spell.GetSpellDescription, spellID)
        if ok and ns.IsUsable(d) and type(d) == "string" then
            return d
        end
    end
    if GetSpellDescription then
        local ok, d = pcall(GetSpellDescription, spellID)
        if ok and ns.IsUsable(d) and type(d) == "string" then
            return d
        end
    end
end

local function ScanConversions()
    local T = C_Traits
    if not (T and T.GetConfigInfo and T.GetTreeNodes and T.GetNodeInfo and T.GetEntryInfo and T.GetDefinitionInfo) then
        return nil
    end
    local cid = ActiveConfigID()
    local info = cid and CallOK(T.GetConfigInfo, cid)
    local treeID = info and info.treeIDs and info.treeIDs[1]
    if not treeID then
        return nil
    end
    local nodes = CallOK(T.GetTreeNodes, treeID)
    if type(nodes) ~= "table" or #nodes == 0 then
        return nil
    end
    local conv = { ap = 0, sp = 0 }
    for _, nodeID in ipairs(nodes) do
        local ni = CallOK(T.GetNodeInfo, cid, nodeID)
        local ranks = ni and tonumber(ni.ranksPurchased) or 0
        if ranks > 0 then
            local maxRanks = tonumber(ni.maxRanks) or ranks
            local entryID = (ni.activeEntry and ni.activeEntry.entryID) or (ni.entryIDs and ni.entryIDs[1])
            local entry = entryID and CallOK(T.GetEntryInfo, cid, entryID)
            local def = entry and entry.definitionID and CallOK(T.GetDefinitionInfo, entry.definitionID)
            local desc = def and def.spellID and SpellDescription(def.spellID)
            if desc then
                local t = ns.Normalize(desc)
                if t:find("intelecto") or t:find("intellect") then
                    local frac = math.min(1, ranks / math.max(1, maxRanks))
                    if t:find("poder de ataque") or t:find("attack power") then
                        conv.ap = math.max(conv.ap, frac)
                    elseif t:find("dano") or t:find("damage") or t:find("sanacion") or t:find("healing")
                        or t:find("poder con hechizos") or t:find("spell power") then
                        conv.sp = math.max(conv.sp, frac)
                    end
                end
            end
        end
    end
    return conv
end

-- { ap = 0..1, sp = 0..1 }, o nil si no se pueden leer los talentos (entonces se usan los pesos por defecto)
function Specs:Conversions()
    if convCache == nil then
        local ok, conv = pcall(ScanConversions)
        convCache = (ok and conv) or false
    end
    return convCache or nil
end

-- Perfil activo: el elegido a mano o, si no hay, el detectado por talentos.
function Specs:Profile()
    local classFile = ClassFile()
    local manual = ns.char and ns.char.spec
    if manual and ns.Data.Profiles[classFile] and ns.Data.Profiles[classFile][manual] then
        return manual, "manual"
    end
    -- una detección por talentos vale hasta que cambien; una "por defecto" se repite cada pocos segundos
    -- (al entrar al juego los talentos pueden tardar en estar disponibles)
    if not cached or (cached.source == "default" and GetTime() - cached.at > 5) then
        local id, source, trees = self:Detect()
        cached = { id = id, source = source, trees = trees, at = GetTime() }
    end
    return cached.id, cached.source
end

---------------------------------------------------------------------------
-- Pesos POR NIVEL (Data\Model.lua): lo que vale cada estadística cambia con el nivel (el 1 % de crítico vale mucho más a nivel 50 que a nivel
-- 15) y con la rama de talentos (Armas o Furia; Bestias, Puntería o Supervivencia...). Los pesos fijos de cada perfil (Data\Weights.lua) se
-- siguen usando para lo que el modelo no tiene: el Paladín de choque, las armas que pide cada perfil (dagas, dos armas) y cuánto más vale el
-- aguante en JcJ.
---------------------------------------------------------------------------
-- rama de talentos (en el orden de ns.Data.Trees) -> especialización del modelo
local TREE_MODEL = {
    WARRIOR = { "arms", "fury", "protection" }, PALADIN = { "holy", "protection", "retribution" },
    HUNTER = { "beastmastery", "marksmanship", "survival" }, ROGUE = { "assassination", "combat", "subtlety" },
    PRIEST = { "discipline", "holy", "shadow" }, SHAMAN = { "elemental", "enhancement", "restoration" },
    MAGE = { "arcane", "fire", "frost" }, WARLOCK = { "affliction", "demonology", "destruction" },
    DRUID = { "balance", "feral", "restoration" },
}
-- perfil de Pro Item Forever -> especializaciones del modelo que le valen (la primera si los talentos no dicen otra); sin entrada no hay modelo
local PROFILE_MODEL = {
    WARRIOR = { dps = { "arms", "fury" }, tank = { "protection" } },
    PALADIN = { retribution = { "retribution" }, holy = { "holy" }, tank = { "protection" } },
    HUNTER = { hunter = { "beastmastery", "marksmanship", "survival" } },
    ROGUE = { combat = { "combat" }, assassination = { "assassination" }, subtlety = { "subtlety" } },
    PRIEST = { shadow = { "shadow" }, holy = { "holy" }, discipline = { "discipline" } },
    SHAMAN = { elemental = { "elemental" }, enhancement = { "enhancement" }, restoration = { "restoration" } },
    MAGE = { frost = { "frost" }, fire = { "fire" }, arcane = { "arcane" } },
    WARLOCK = { warlock = { "affliction", "demonology", "destruction" } },
    DRUID = { feral = { "feral" }, bear = { "bear" }, balance = { "balance" }, restoration = { "restoration" } },
}
-- lo que el modelo no sabe del perfil y se toma de sus pesos fijos: qué armas pide
local FLAGS = { dual = true, dagger_mh = true, dagger_oh = true }
-- en JcJ el aguante y la armadura valen más: tanto más como dicen los pesos fijos de JcJ del perfil, respecto a su estadística principal
local PVP_NO_SCALE = { tank = true, bear = true }
-- Lo que el juego da seguro, y que ningún peso puede valer menos: 1 de Fuerza da 2 de poder de ataque a guerreros, paladines, chamanes y druidas,
-- y 1 a los pícaros; 1 de Agilidad, 1 de poder de ataque a los pícaros (más su crítico) y 2 de poder de ataque a distancia a los cazadores.
local FLOORS = {
    WARRIOR = { { "str", 2, "ap" } }, PALADIN = { { "str", 2, "ap" } }, SHAMAN = { { "str", 2, "ap" } }, DRUID = { { "str", 2, "ap" } },
    ROGUE = { { "str", 1, "ap" }, { "agi", 1, "ap" } }, HUNTER = { { "agi", 2, "rap" } },
}
-- estadísticas que vienen en %: en los pesos fijos valen «por punto de la unidad del nivel» (Score.PctUnit); en el modelo, por 1 %
local PCT = { crit = true, hit = true, scrit = true, shit = true, dodge = true, parry = true, block = true }

local function TreeIndex(classFile, tree)
    local name = ns.Normalize(tree.name or "")
    for i, entry in ipairs(ns.Data.Trees[classFile] or {}) do
        for _, word in ipairs(entry[2]) do
            if name:find(word, 1, true) then
                return i
            end
        end
    end
    return tree.index
end

-- Especialización del modelo para un perfil: la de tu rama con más puntos si le vale a ese perfil; si no, la primera del perfil.
function Specs:ModelSpec(classFile, profile, trees)
    local list = PROFILE_MODEL[classFile] and PROFILE_MODEL[classFile][profile]
    if not list then
        return nil
    end
    local best
    for _, t in ipairs(trees or {}) do
        if (t.points or 0) > 0 and (not best or t.points > best.points) then
            best = t
        end
    end
    if best then
        local key = TREE_MODEL[classFile] and TREE_MODEL[classFile][TreeIndex(classFile, best)]
        for _, k in ipairs(list) do
            if k == key then
                return k
            end
        end
    end
    return list[1]
end

-- ¿Llevas un escudo? (la Mejora del chamán vale distinto con arma de dos manos o con una mano y escudo)
local function WearsShield()
    local link = GetInventoryItemLink and GetInventoryItemLink("player", 17)
    local info = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
    if not link or not ns.IsUsable(link) or not info then
        return false
    end
    local ok, _, _, _, equipLoc = pcall(info, link)
    return ok and equipLoc == "INVTYPE_SHIELD"
end

local function Bracket(list, level)
    if not list or #list == 0 then
        return nil
    end
    local from = 1
    for _, b in ipairs(list) do
        if level <= b[1] then
            return b[2], from, b[1]
        end
        from = b[1] + 1
    end
    local last = list[#list]
    return last[2], (#list > 1 and list[#list - 1][1] + 1 or 1), last[1]
end

local resolved, treesCache = {}, nil

-- Pesos ya listos para un nivel: { clave = puntos por 1 (las de % por cada 1 %) }, y { model =, from =, to = } si salen del modelo.
-- trees: tus ramas de talentos (nil para otro jugador: se usa la especialización por defecto del perfil). setup: "shield" o nil.
function Specs:WeightsFor(classFile, profile, mode, level, trees, setup)
    local cls = ns.Data.Profiles[classFile]
    local byMode = cls and profile and cls[profile]
    if not byMode then
        return nil
    end
    local entry = byMode[mode] or byMode[mode == "pve" and "pvp" or "pve"]
    level = math.max(1, math.min(60, level or 1))
    local spec = self:ModelSpec(classFile, profile, trees)
    local key = table.concat({ classFile, profile, mode, tostring(spec), tostring(setup), level }, "|")
    local hit = resolved[key]
    if hit then
        return hit.w, entry.src, hit.info
    end
    local model = ns.Data.Model and spec and ns.Data.Model[classFile] and ns.Data.Model[classFile][spec]
    local setups = ns.Data.ModelSetups and ns.Data.ModelSetups[classFile] and ns.Data.ModelSetups[classFile][spec]
    if setup and setups and setups[setup] then
        model = setups[setup]
    end
    local base, from, to = Bracket(model, level)
    local w, info = {}, nil
    if base then
        for k, v in pairs(base) do
            w[k] = v
        end
        for k in pairs(FLAGS) do
            w[k] = entry.w[k]
        end
        for _, f in ipairs(FLOORS[classFile] or {}) do
            local stat, times, base = f[1], f[2], f[3]
            if (w[stat] or 0) > 0 and (w[base] or 0) > 0 and w[stat] < times * w[base] then
                w[stat] = times * w[base]
            end
        end
        if mode == "pvp" and not PVP_NO_SCALE[profile] then
            local pvp = byMode.pvp and byMode.pvp.w
            local ref = ((w.heal or 0) >= 0.9 and (w.dmg or 0) < 0.5 and "heal")
                or ((w.ap or 0) == 0 and (w.dmg or 0) >= 0.9 and "dmg")
                or (((w.agi or 0) > (w.str or 0)) and "agi") or "str"
            if pvp and (pvp[ref] or 0) > 0 and (w[ref] or 0) > 0 then
                for _, k in ipairs({ "sta", "armor" }) do
                    local want = (pvp[k] or 0) / pvp[ref] * w[ref]
                    if want > (w[k] or 0) then
                        w[k] = want
                    end
                end
            end
        end
        info = { model = spec, setup = setup, from = from, to = to }
    else
        -- sin modelo (Paladín de choque): los pesos fijos del perfil, con las estadísticas en % llevadas a su valor a este nivel
        local unit = ns.Score.PctUnit(level)
        for k, v in pairs(entry.w) do
            w[k] = (PCT[k] and type(v) == "number") and v * unit or v
        end
    end
    resolved[key] = { w = w, info = info }
    return w, entry.src, info
end

-- Pesos para tu perfil, tu modo y tu nivel. Si el modo no tiene lista propia usa el otro.
function Specs:Weights()
    local classFile = ClassFile()
    local profile = self:Profile()
    local cls = ns.Data.Profiles[classFile]
    if not cls or not profile or not cls[profile] then
        return nil
    end
    local mode = ns.Mode()
    local trees = treesCache
    if not trees then
        trees = cached and cached.trees
        if not trees then
            local _, _, t = self:Detect()
            trees = t
        end
        treesCache = trees
    end
    local setup = (classFile == "SHAMAN" and WearsShield()) and "shield" or nil
    local w, src, info = self:WeightsFor(classFile, profile, mode, UnitLevel("player") or 1, trees, setup)
    return w, src, profile, mode, classFile, info
end

function Specs:WipeWeights()
    resolved = {}
    treesCache = nil
end

function Specs:Label(profile)
    local lab = ns.Data.Labels[profile]
    if not lab then
        return tostring(profile)
    end
    return ns.isSpanish and lab.esES or lab.enUS
end

function Specs:ActiveLabel()
    local profile, source = self:Profile()
    if not profile then
        return "?"
    end
    return self:Label(profile) .. (source == "manual" and (" (" .. L.SPEC_MANUAL .. ")") or "")
end

function Specs:Options()
    local out = {}
    for _, id in ipairs(ns.Data.ProfileOrder[ClassFile()] or {}) do
        table.insert(out, { value = id, text = self:Label(id) })
    end
    return out
end

function Specs:PrintDebug()
    local id, source, trees, err = self:Detect()
    ns.Print(string.format(L.SPEC_DEBUG, ClassFile() or "?"))
    if trees then
        for _, t in ipairs(trees) do
            ns.Print(string.format("  %d. %s: %d  ->  %s", t.index, t.name, t.points, tostring(ProfileForTree(ClassFile(), t))))
        end
    else
        ns.Print("  " .. tostring(err))
    end
    local active, activeSource = self:Profile()
    ns.Print(string.format("  detectado: %s (%s) · en uso: %s (%s)", tostring(id), tostring(source), tostring(active), tostring(activeSource)))
end

local refresh = ns.Debounce(0.5, function()
    Specs:Invalidate()
    ns.Fire("PIF_CONFIG_CHANGED", "talents")
end)

for _, ev in ipairs({ "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED", "ACTIVE_PLAYER_SPECIALIZATION_CHANGED",
    "ACTIVE_TALENT_GROUP_CHANGED", "TRAIT_NODE_CHANGED", "PLAYER_LEVEL_UP" }) do
    ns.On(ev, refresh)
end

-- al entrar al juego los talentos pueden no estar listos todavía: se vuelve a leer en la siguiente consulta
ns.On("PLAYER_ENTERING_WORLD", function()
    Specs:Invalidate()
end)
