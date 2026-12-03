-- Item scoring engine, used in VPS Hub with permission. Do not redistribute separately.
-- GENERADO por tools/build_data.py a partir de tools/pesos.py. No editar a mano.
local _, hub = ...
local ns = hub.PIF
ns.Data = ns.Data or {}

ns.Data.Profiles = {
    WARRIOR = {
        dps = {
            pve = { src="PvE list: A slow two-hander first, then Strength and attack power, then Agility and hit. Someone else is holding the pack, so Stamina barely counts.", w={agi=0.6, ap=0.45, armor=0.01, crit=0.9, dual=true, hit=0.9, res=0, speed_mh=1, sta=0.05, str=1, wdps=5, wdps_oh=4.2} },
            pvp = { src="Weapon damage first, then Strength and Stamina, point for point. Mail wins when two pieces are close.", w={agi=0.5, ap=0.45, armor=0.02, crit=1, dual=true, hit=1, res=0, sta=0.6, str=0.6, wdps=6, wdps_oh=5} },
        },
        tank = {
            pve = { src="Tank list: Stamina first, then Defense, Strength and Agility. Armor counts too: mail beats leather when the stats are close.", w={agi=0.75, ap=0.12, armor=0.09, block=0.7, blockval=0.3, def=0.75, dodge=1, dual=false, hit=0.7, parry=1, res=0, sta=1, str=0.7, wdps=5} },
            pvp = { src="Tank list (se usa tambien en JcJ): Stamina first, then Defense, Strength and Agility. Armor counts too.", w={agi=0.75, ap=0.12, armor=0.09, block=0.7, blockval=0.3, def=0.65, dodge=1, dual=false, hit=0.7, parry=1, res=0, sta=1.1, str=0.7, wdps=5} },
        },
    },
    PALADIN = {
        retribution = {
            pve = { src="Retribution PvE list: A slow two-hander first, then Strength, attack power and hit. Spell power counts too, on melee pieces: Seal of Command, Judgement and Consecration deal Holy damage.", w={agi=0.6, ap=0.6, armor=0.012, crit=1.2, dmg=0.75, hit=1.4, int=0.15, res=0, speed_mh=1, sta=0.4, str=1, wdps=5.9} },
            pvp = { src="Weapon damage first, then Strength and Stamina. Spell power counts too, on melee pieces: Judgement and Holy Strike deal Holy damage.", w={agi=0.25, ap=0.45, armor=0.03, crit=1.2, dmg=0.6, hit=1.5, int=0.1, res=0, sta=1, str=0.8, wdps=6} },
        },
        holy = {
            pve = { src="Holy PvE list: Intellect first, then healing and mana per 5 sec. A dungeon empties your mana before your time, and the lowest Flash of Light keeps its full bonus, so it heals the most per point of mana.", w={armor=0.012, heal=1, int=2.4, mp5=2.4, res=0, scrit=1.2, spi=0.4, sta=0.3, wdps=0.2} },
            pvp = { src="Healing and Stamina first, then Intellect. Mail and a shield win when two pieces are close.", w={armor=0.01, heal=1, int=1.4, mp5=0.8, res=0, scrit=0.7, spi=0.1, sta=1.6, wdps=0.17} },
        },
        shockadin = {
            pve = { src="Shockadin (PvP list, usado tambien en JcE): Spell power and Stamina first. Weapon damage counts for less: you are in melee range for only part of the opening.", w={armor=0.01, dmg=1, dmg_holy=1, int=0.3, intBase=0.3, intConv="sp", mp5=0.5, res=0, scrit=0.85, shit=0.85, sta=1, wdps=0.12} },
            pvp = { src="Spell power and Stamina first. Weapon damage counts for less: you are in melee range for only part of the opening. Holy Shock takes all 21 talent points a level 30 has.", w={armor=0.01, dmg=1, dmg_holy=1, int=0.3, intBase=0.3, intConv="sp", mp5=0.5, res=0, scrit=0.85, shit=0.85, sta=1.3, wdps=0.12} },
        },
        tank = {
            pve = { src="Tank list: Stamina first, then Defense, block and Agility. Spell power comes next, for threat: in Forever a paladin's threat is Holy damage.", w={agi=0.5, armor=0.04, block=0.4, blockval=0.15, def=0.5, dmg=0.55, dmg_holy=0.25, dodge=0.6, int=0.1, intBase=0.05, intConv="sp", parry=0.6, res=0, shit=0.5, sta=1, str=0.1, wdps=0.15} },
            pvp = { src="Tank list (se usa tambien en JcJ).", w={agi=0.5, armor=0.04, block=0.4, blockval=0.15, def=0.45, dmg=0.55, dmg_holy=0.25, dodge=0.6, int=0.1, intBase=0.05, intConv="sp", parry=0.6, res=0, shit=0.5, sta=1.1, str=0.1, wdps=0.15} },
        },
    },
    HUNTER = {
        hunter = {
            pve = { src="PvE list: The bow or the gun first, then Agility, well ahead of Intellect: Careful Aim turns a point of Intellect into 1 attack power, where Agility gives 2 and critical strike.", w={agi=1, ap=0.3, armor=0.004, crit=0.7, hit=0.7, int=0.4, intBase=0.1, intConv="ap", rap=0.3, res=0, sta=0.03, wdps=0.2, wdps_rng=4} },
            pvp = { src="The bow or the gun first, then Agility and Stamina, then Intellect. The two-handed weapon is picked on how hard it hits, since Strider Kick deals 100% of its damage.", w={agi=1, ap=0.35, armor=0.03, crit=1.2, hit=1.2, int=0.4, intBase=0.05, intConv="ap", rap=0.5, res=0, speed_mh=1, sta=1.1, str=0.4, wdps=4, wdps_rng=7} },
        },
    },
    ROGUE = {
        combat = {
            pve = { src="Combat PvE list: A slow sword or axe in the main hand first, then Agility, then hit before critical strike. Axes, new to rogues in Forever, start at skill 1.", w={agi=1, ap=0.7, armor=0.015, crit=1.4, dual=true, hit=1.5, res=0, speed_mh=1, speed_oh=-1, sta=0.15, str=0.55, wdps=5.5, wdps_oh=4.2} },
            pvp = { src="Subtlety/PvP list: A dagger in the main hand. The off hand takes whichever weapon gives the most attack power. Then Stamina, then Agility.", w={agi=0.8, ap=0.6, armor=0.05, crit=1.1, dagger_mh=true, dual=true, hit=1.1, res=0, sta=1, str=0.6, wdps=5.5, wdps_oh=3.7} },
        },
        assassination = {
            pve = { src="Assassination PvE list: Daggers in both hands: Mutilate needs them and strikes with both, so the off hand counts more than for Combat. Then Agility, then hit before critical strike.", w={agi=1, ap=0.7, armor=0.015, crit=1.4, dagger_mh=true, dagger_oh=true, dual=true, hit=1.5, res=0, sta=0.1, str=0.55, wdps=6, wdps_oh=5} },
            pvp = { src="Subtlety/PvP list: A dagger in the main hand. Then Stamina, then Agility.", w={agi=0.8, ap=0.6, armor=0.05, crit=1.1, dagger_mh=true, dual=true, hit=1.1, res=0, sta=1, str=0.6, wdps=5.5, wdps_oh=3.7} },
        },
        subtlety = {
            pve = { src="Combat/Assassination lists (Sutileza no tiene lista JcE): Agility and critical strike, daggers.", w={agi=1, ap=0.7, armor=0.015, crit=1.4, dagger_mh=true, dual=true, hit=1.5, res=0, sta=0.1, str=0.55, wdps=5.5, wdps_oh=4.2} },
            pvp = { src="Subtlety PvP list: A dagger in the main hand, for Backstab and Ambush. The off hand takes whichever weapon gives the most attack power. Then Stamina, then Agility.", w={agi=0.8, ap=0.6, armor=0.05, crit=1.1, dagger_mh=true, dual=true, hit=1.1, res=0, sta=1, str=0.6, wdps=5.5, wdps_oh=3.7} },
        },
    },
    PRIEST = {
        shadow = {
            pve = { src="Shadow PvE list: Shadow damage and spell power above all, then hit.", w={armor=0.02, dmg=1, dmg_shadow=1, int=0.2, mp5=0.45, res=0, scrit=1, shit=1, spi=0.05, sta=0.5, wdps_rng=0.4} },
            pvp = { src="Stamina first, then shadow damage and spell power, then Intellect.", w={armor=0.04, dmg=1, dmg_shadow=1, int=0.65, mp5=0.65, res=0, scrit=1, shit=1, spi=0.05, sta=1.3, wdps_rng=0.4} },
        },
        holy = {
            pve = { src="Holy PvE list: Healing and spell power first, then Intellect, then mana per 5 sec. A dungeon empties your mana before your time, and every rank keeps its full healing bonus, so low ranks heal the most per point of mana.", w={armor=0.015, heal=1, int=1.4, mp5=3, res=0, scrit=1.2, spi=0.9, sta=0.3, wdps_rng=0.3} },
            pvp = { src="Healing and Stamina first, then Spirit and Intellect.", w={armor=0.045, heal=1, int=0.9, mp5=2.5, res=0, scrit=1.2, spi=0.6, sta=1.2, wdps_rng=0.3} },
        },
        discipline = {
            pve = { src="Holy PvE list (Disciplina no tiene lista JcE): Healing and spell power first, then Intellect, then mana per 5 sec.", w={armor=0.015, heal=1, int=1.4, mp5=3, res=0, scrit=1.2, spi=0.9, sta=0.3, wdps_rng=0.3} },
            pvp = { src="Discipline PvP list: Healing and Stamina first, then Intellect, then Spirit. With Meditation 3/3, Spirit still gives mana while you heal.", w={armor=0.045, heal=1, int=0.9, mp5=2.5, res=0, scrit=1.2, spi=0.5, sta=1.25, wdps_rng=0.3} },
        },
    },
    SHAMAN = {
        elemental = {
            pve = { src="Elemental PvE list: Nature damage and spell power, for Lightning Bolt, then hit.", w={armor=0.02, dmg=1, dmg_nature=1, int=0.25, intBase=0.35, intConv="sp", mp5=0.4, res=0, scrit=1, shit=1, spi=0.05, sta=0.25, wdps_rng=0.4} },
            pvp = { src="Stamina first, then nature damage and spell power, then Intellect. Leather and a shield win when two pieces are close.", w={armor=0.04, dmg=1, dmg_nature=1, int=0.75, intBase=0.35, intConv="sp", mp5=0.8, res=0, scrit=1, shit=1, spi=0.05, sta=1.3, wdps_rng=0.4} },
        },
        enhancement = {
            pve = { src="Enhancement PvE list: The biggest, slowest weapon first, then Strength and hit, then Intellect: Mental Dexterity turns it into attack power. Spell power counts too, on melee pieces, for Flame Shock, Fire Nova and Magma Totem.", w={agi=0.35, ap=0.6, armor=0.02, crit=1, dmg=0.45, hit=1.2, int=0.6, intBase=0.15, intConv="ap", res=0, speed_mh=1, sta=0.1, str=1, wdps=6} },
            pvp = { src="The biggest two-handed weapon first, then Intellect, then Strength and Stamina: Mental Dexterity turns Intellect into attack power, and a long duel empties your mana. Leather wins when two pieces are close.", w={agi=0.55, ap=0.5, armor=0.045, crit=1.3, hit=1.3, int=1.4, intBase=0.15, intConv="ap", res=0, speed_mh=1, sta=1, str=1, wdps=8} },
        },
        restoration = {
            pve = { src="Restoration list: Healing and spell power, then Intellect and Spirit.", w={armor=0.025, heal=1, int=1.8, intBase=0.4, intConv="sp", mp5=3, res=0, scrit=1.1, spi=1, sta=0.4, wdps_rng=0.3} },
            pvp = { src="Restoration (JcJ, sin lista propia): Healing, Stamina, Intellect.", w={armor=0.055, heal=1, int=1.8, intBase=0.4, intConv="sp", mp5=3, res=0, scrit=1.1, spi=1, sta=1, wdps_rng=0.3} },
        },
    },
    MAGE = {
        frost = {
            pve = { src="Frost PvE list: Frost damage and spell power above all, then hit.", w={armor=0.01, dmg=1, dmg_frost=0.8, int=0.2, mp5=0.35, res=0, scrit=1, shit=1, spi=0.05, sta=0.1, wdps_rng=0.4} },
            pvp = { src="Stamina first, then frost damage and spell power, then Intellect, nearly as much: a long duel empties your mana.", w={armor=0.03, dmg=1, dmg_frost=1, int=0.75, mp5=0.65, res=0, scrit=1, shit=1, spi=0.05, sta=1.3, wdps_rng=0.4} },
        },
        fire = {
            pve = { src="Fire PvE list: Fire damage and spell power above all, then hit.", w={armor=0.01, dmg=1, dmg_fire=0.8, int=0.2, mp5=0.35, res=0, scrit=1, shit=1, spi=0.05, sta=0.12, wdps_rng=0.4} },
            pvp = { src="Stamina first, then fire damage and spell power, then Intellect, nearly as much: a long duel empties your mana.", w={armor=0.03, dmg=1, dmg_fire=1, int=0.75, mp5=0.65, res=0, scrit=1, shit=1, spi=0.05, sta=1.3, wdps_rng=0.4} },
        },
        arcane = {
            pve = { src="Arcane PvE list: Arcane damage and spell power above all, then hit and critical strike.", w={armor=0.01, dmg=1, dmg_arcane=0.7, int=0.3, mp5=0.3, res=0, scrit=1, shit=1, spi=0.05, sta=0.1, wdps_rng=0.4} },
            pvp = { src="Arcane (JcJ, sin lista propia): Stamina, arcane damage and spell power, Intellect.", w={armor=0.03, dmg=1, dmg_arcane=1, int=0.75, mp5=0.65, res=0, scrit=1, shit=1, spi=0.05, sta=1.3, wdps_rng=0.4} },
        },
    },
    WARLOCK = {
        warlock = {
            pve = { src="PvE list: Shadow damage and spell power above all, then hit. Fire damage counts a little, for Immolate.", w={armor=0.01, dmg=1, dmg_fire=0.3, dmg_shadow=0.85, int=0.35, mp5=0.35, res=0, scrit=1, shit=1, spi=0.05, sta=0.25, wdps_rng=0.4} },
            pvp = { src="Stamina first, then shadow damage and spell power, then Intellect.", w={armor=0.03, dmg=1, dmg_fire=0.35, dmg_shadow=0.6, int=0.3, mp5=0.55, res=0, scrit=1, shit=1, spi=0.05, sta=1.35, wdps_rng=0.4} },
        },
    },
    DRUID = {
        feral = {
            pve = { src="Feral PvE list: The weapon's damage first: unlike in Classic, it counts in Cat Form. Then Strength and Agility, almost equal, then hit.", w={agi=1, ap=0.4, armor=0.015, crit=1.2, feap=0.4, hit=1.2, res=0, sta=0.3, str=0.95, wdps=4.5} },
            pvp = { src="Strength, Stamina and Agility, almost equal. Unlike in Classic, the weapon's damage counts in Cat Form.", w={agi=1, ap=0.35, armor=0.04, crit=1.1, feap=0.4, hit=1.1, res=0, sta=1.05, str=1.05, wdps=5} },
        },
        bear = {
            pve = { src="Tank list: Stamina and armor first: Bear Form multiplies the armor on your gear, so leather beats the same stats on cloth. Then Agility, then Defense. The weapon is picked on its damage and stats together.", w={agi=0.6, armor=0.07, def=0.4, dodge=0.8, feap=0.1, hit=0.4, res=0, sta=1, str=0.3, wdps=3} },
            pvp = { src="Tank list (se usa tambien en JcJ).", w={agi=0.6, armor=0.07, def=0.35, dodge=0.8, feap=0.1, hit=0.4, res=0, sta=1.1, str=0.3, wdps=3} },
        },
        balance = {
            pve = { src="Balance PvE list: Nature damage and spell power first: Improved Wrath makes Wrath the best spell. Arcane damage counts only for Moonfire.", w={armor=0.03, dmg=1, dmg_arcane=0.3, dmg_nature=1, int=0.25, mp5=0.35, res=0, scrit=1, shit=1, spi=0.05, sta=0.1, wdps_rng=0.4} },
            pvp = { src="Stamina first, then Intellect, then nature damage and spell power, for Wrath. Leather wins when two pieces are close.", w={armor=0.05, dmg=1, dmg_arcane=0.45, dmg_nature=1, int=1.1, mp5=0.8, res=0, scrit=1, shit=1, spi=0.05, sta=1.6, wdps_rng=0.4} },
        },
        restoration = {
            pve = { src="Restoration PvE list: Intellect first, then healing and Spirit. A dungeon empties your mana before your time, and with Reflection 3/3 Spirit still gives mana while you heal.", w={armor=0.025, heal=1, int=2, mp5=3, res=0, scrit=1.2, spi=1.3, sta=0.3, wdps_rng=0.3} },
            pvp = { src="Intellect first, then healing, then Stamina and Spirit. With Reflection 3/3, Spirit still gives mana while you heal.", w={armor=0.055, heal=1, int=2, mp5=2, res=0, scrit=1.2, spi=0.75, sta=1.2, wdps_rng=0.3} },
        },
    },
}

-- orden en que se ofrecen los perfiles de cada clase
ns.Data.ProfileOrder = {
    WARRIOR = { "dps", "tank" },
    PALADIN = { "retribution", "holy", "shockadin", "tank" },
    HUNTER = { "hunter" },
    ROGUE = { "combat", "assassination", "subtlety" },
    PRIEST = { "shadow", "holy", "discipline" },
    SHAMAN = { "elemental", "enhancement", "restoration" },
    MAGE = { "frost", "fire", "arcane" },
    WARLOCK = { "warlock" },
    DRUID = { "feral", "bear", "balance", "restoration" },
}

ns.Data.DefaultProfile = {
    WARRIOR = "dps",
    PALADIN = "retribution",
    HUNTER = "hunter",
    ROGUE = "combat",
    PRIEST = "shadow",
    SHAMAN = "enhancement",
    MAGE = "frost",
    WARLOCK = "warlock",
    DRUID = "feral",
}

-- arbol de talentos (orden de Classic) -> { perfil, { palabras del titulo } }
ns.Data.Trees = {
    WARRIOR = { { "dps", { "armas", "arms" } }, { "dps", { "furia", "fury" } }, { "tank", { "protec" } } },
    PALADIN = { { "holy", { "sagrad", "holy" } }, { "tank", { "protec" } }, { "retribution", { "reprens", "retrib" } } },
    HUNTER = { { "hunter", { "bestias", "beast" } }, { "hunter", { "punteria", "marks" } }, { "hunter", { "supervivencia", "surviv" } } },
    ROGUE = { { "assassination", { "asesin", "assas" } }, { "combat", { "combate", "combat" } }, { "subtlety", { "sutileza", "subtle" } } },
    PRIEST = { { "discipline", { "discipl" } }, { "holy", { "sagrad", "holy" } }, { "shadow", { "sombra", "shadow" } } },
    SHAMAN = { { "elemental", { "element" } }, { "enhancement", { "mejora", "enhanc" } }, { "restoration", { "restaur", "restor" } } },
    MAGE = { { "arcane", { "arcan" } }, { "fire", { "fuego", "fire" } }, { "frost", { "escarcha", "frost" } } },
    WARLOCK = { { "warlock", { "aflic", "afflic" } }, { "warlock", { "demonol" } }, { "warlock", { "destruc" } } },
    DRUID = { { "balance", { "equilib", "balance" } }, { "feral", { "feral", "combate" } }, { "restoration", { "restaur", "restor" } } },
}

ns.Data.Labels = {
    dps = { esES="Daño (Armas / Furia)", enUS="Damage (Arms / Fury)" },
    tank = { esES="Tanque (Protección)", enUS="Tank (Protection)" },
    retribution = { esES="Reprensión", enUS="Retribution" },
    holy = { esES="Sagrado (sanador)", enUS="Holy (healer)" },
    shockadin = { esES="Paladín de choque (JcJ)", enUS="Shockadin (PvP)" },
    hunter = { esES="Cazador", enUS="Hunter" },
    combat = { esES="Combate", enUS="Combat" },
    assassination = { esES="Asesinato", enUS="Assassination" },
    subtlety = { esES="Sutileza", enUS="Subtlety" },
    shadow = { esES="Sombras", enUS="Shadow" },
    discipline = { esES="Disciplina", enUS="Discipline" },
    elemental = { esES="Elemental", enUS="Elemental" },
    enhancement = { esES="Mejora", enUS="Enhancement" },
    restoration = { esES="Restauración", enUS="Restoration" },
    frost = { esES="Escarcha", enUS="Frost" },
    fire = { esES="Fuego", enUS="Fire" },
    arcane = { esES="Arcano", enUS="Arcane" },
    warlock = { esES="Brujo", enUS="Warlock" },
    feral = { esES="Feral (gato)", enUS="Feral (cat)" },
    bear = { esES="Oso (tanque)", enUS="Bear (tank)" },
    balance = { esES="Equilibrio", enUS="Balance" },
}
