-- Macro templates and descriptions ported from the original VPS Hub.
-- 2026-12: reviewed against the WoW Forever macro guides (Rankedboost, Skill Capped, kami-labs).
-- Offensive macros cast on the enemy under the mouse (nameplate or model) and fall back to the
-- target: [@mouseover,harm,nodead][]. Combo point finishers stay on the target.
-- Changed macros get a new key so "Create macro" never clashes with an older copy.
local _, ns = ...
local K, L, C = ns.K, ns.L, ns.K.C

local macros = {
    WARRIOR = {
        { key = "charge3", main = 100, note = "charge_mo", args = { "s:100", "s:2457", "s:20252", "s:2458" }, body = "#showtooltip\n/cast [stance:1,@mouseover,harm,nodead][stance:1] {s:100}; [stance:3,@mouseover,harm,nodead][stance:3] {s:20252}; {s:2457}" },
        { key = "overpower3", main = 7384, note = "stance_mo", args = { "s:7384", "s:2457" }, body = "#showtooltip {s:7384}\n/cast [nostance:1] {s:2457}\n/cast [@mouseover,harm,nodead][] {s:7384}" },
        { key = "execute2", main = 5308, note = "leave_mo", args = { "s:5308", "s:71", "s:2457" }, body = "#showtooltip {s:5308}\n/cast [stance:2] {s:2457}\n/cast [@mouseover,harm,nodead][] {s:5308}" },
        { key = "interrupt3", main = 6552, note = "interrupt_warrior_mo", args = { "s:6552", "s:2458", "s:72" }, body = "#showtooltip\n/cast [stance:3,@mouseover,harm,nodead][stance:3] {s:6552}; [equipped:Shields,@mouseover,harm,nodead][equipped:Shields] {s:72}; {s:2458}" },
        { key = "taunt3", main = 355, note = "stance_mo", args = { "s:355", "s:71" }, body = "#showtooltip {s:355}\n/cast [nostance:2] {s:71}\n/cast [@mouseover,harm,nodead][] {s:355}" },
        { key = "sunder2", main = 7386, note = "harm_mo", args = { "s:7386" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:7386}" },
        { key = "rend", main = 772, note = "harm_mo", args = { "s:772" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:772}" },
        { key = "hamstring", main = 1715, note = "harm_mo", args = { "s:1715" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:1715}" },
        { key = "heroic2", main = 78, note = "shift_alt", args = { "s:78", "s:845" }, body = "#showtooltip\n/startattack\n/cast [mod:shift] {s:845}; {s:78}" },
        { key = "clap", main = 6343, note = "shift_alt", args = { "s:6343", "s:1160" }, body = "#showtooltip\n/startattack\n/cast [mod:shift] {s:1160}; {s:6343}" },
        { key = "berserk", main = 18499, note = "stance_use", args = { "s:18499", "s:2458" }, body = "#showtooltip {s:18499}\n/cast [nostance:3] {s:2458}\n/cast {s:18499}" },
        { key = "cooldown", main = 871, note = "stance_cd", args = { "s:20230", "s:871", "s:1719" }, body = "#showtooltip\n/cast [stance:1] {s:20230}; [stance:2] {s:871}; [stance:3] {s:1719}" },
        { key = "shout", main = 6673, note = "then", args = { "s:2687", "s:6673" }, body = "#showtooltip {s:6673}\n/cast {s:2687}\n/cast {s:6673}" },
    },
    PALADIN = {
        { key = "judge2", main = 20271, note = "judge_seal_mo", args = { "s:20271", "s:21084" }, body = "#showtooltip\n/startattack [harm]\n/cast [mod:shift] {s:21084}; [@mouseover,harm,nodead][] {s:20271}" },
        { key = "hammer3", main = 853, note = "stop_mo", args = { "s:853" }, body = "#showtooltip\n/stopcasting\n/cast [@mouseover,harm,nodead][] {s:853}" },
        { key = "exorcism", main = 879, note = "harm_mo", args = { "s:879" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:879}" },
        { key = "turnundead", main = 2878, note = "harm_mo", args = { "s:2878" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:2878}" },
        { key = "holylight2", main = 635, note = "heal_alt", args = { "s:635" }, body = "#showtooltip\n/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {s:635}" },
        { key = "flash2", main = 19750, note = "heal_alt", args = { "s:19750" }, body = "#showtooltip\n/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {s:19750}" },
        { key = "cleanse", main = 4987, note = "heal", args = { "s:4987" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:4987}" },
        { key = "freedom", main = 1044, note = "heal", args = { "s:1044" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1044}" },
        { key = "layhands", main = 633, note = "heal", args = { "s:633" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:633}" },
        { key = "bop", main = 1022, note = "heal", args = { "s:1022" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1022}" },
        { key = "bubbleh2", main = 642, note = "then", args = { "s:642", "i:6948" }, body = "#showtooltip {s:642}\n/stopcasting\n/cast {s:642}\n/use item:6948" },
    },
    HUNTER = {
        { key = "mark3", main = 1130, note = "harm_pet_mo", args = { "s:1130" }, body = "#showtooltip {s:1130}\n/petattack [@mouseover,harm,nodead][]\n/cast [@mouseover,harm,nodead][] {s:1130}" },
        { key = "arcane2", main = 3044, note = "keep_autoshot_mo", args = { "s:3044", "s:75" }, body = "#showtooltip {s:3044}\n/cast [@mouseover,harm,nodead][] {s:3044}\n/cast !{s:75}" },
        { key = "serpent2", main = 1978, note = "keep_autoshot_mo", args = { "s:1978", "s:75" }, body = "#showtooltip {s:1978}\n/cast [@mouseover,harm,nodead][] {s:1978}\n/cast !{s:75}" },
        { key = "multishot", main = 2643, note = "keep_autoshot_mo", args = { "s:2643", "s:75" }, body = "#showtooltip {s:2643}\n/cast [@mouseover,harm,nodead][] {s:2643}\n/cast !{s:75}" },
        { key = "aimed", main = 19434, note = "keep_autoshot_mo", args = { "s:19434", "s:75" }, body = "#showtooltip {s:19434}\n/cast [@mouseover,harm,nodead][] {s:19434}\n/cast !{s:75}" },
        { key = "concussiv2", main = 5116, note = "harm_mo", args = { "s:5116" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:5116}" },
        { key = "scatter", main = 19503, note = "harm_mo", args = { "s:19503" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:19503}" },
        { key = "tranq", main = 19801, note = "stop_mo", args = { "s:19801" }, body = "#showtooltip\n/stopcasting\n/cast [@mouseover,harm,nodead][] {s:19801}" },
        { key = "distract", main = 20736, note = "harm_mo", args = { "s:20736" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:20736}" },
        { key = "melee2", main = 2973, note = "then_mo", args = { "s:2973", "s:1495" }, body = "#showtooltip {s:2973}\n/startattack\n/cast [@mouseover,harm,nodead][] {s:2973}\n/cast [@mouseover,harm,nodead][] {s:1495}" },
        { key = "autoshot2", main = 75, note = "no_toggle_target", args = { "s:75" }, body = "#showtooltip\n/targetenemy [noexists][dead][help]\n/cast !{s:75}" },
        { key = "pet2", main = 136, note = "pet", args = { "s:982", "s:883", "s:136" }, body = "#showtooltip\n/cast [@pet,dead][mod:shift] {s:982}; [nopet] {s:883}; {s:136}" },
        { key = "feign2", main = 5384, note = "pet_back", args = { "s:5384" }, body = "#showtooltip {s:5384}\n/stopattack\n/stopcasting\n/petfollow\n/cast {s:5384}" },
        { key = "trap", main = 1499, note = "trap_ctrl", args = { "s:1499" }, body = "#showtooltip {s:1499}\n/stopattack [mod:ctrl]\n/petfollow [mod:ctrl]\n/cast {s:1499}" },
        { key = "aspect2", main = 13165, note = "aspects", args = { "s:5118", "s:13165", "s:13163" }, body = "#showtooltip\n/cast [mod:ctrl] {s:13163}; [combat] {s:13165}; {s:5118}" },
    },
    ROGUE = {
        { key = "opener2", main = 1833, note = "stealth_mo", args = { "s:1833", "s:1752" }, body = "#showtooltip\n/cast [stealth,@mouseover,harm,nodead][stealth] {s:1833}; {s:1752}" },
        { key = "ambush3", main = 8676, note = "stealth_dagger_mo", args = { "s:8676", "s:53", "s:1752" }, body = "#showtooltip\n/cast [stealth,@mouseover,harm,nodead][stealth] {s:8676}; [equipped:Daggers] {s:53}; {s:1752}" },
        { key = "garrote", main = 703, note = "harm_mo", args = { "s:703" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:703}" },
        { key = "sapgouge2", main = 2070, note = "stealth_both_mo", args = { "s:2070", "s:1776" }, body = "#showtooltip\n/cast [stealth,@mouseover,harm,nodead][stealth] {s:2070}; [@mouseover,harm,nodead][] {s:1776}" },
        { key = "pickpock2", main = 921, note = "then_mo", args = { "s:921", "s:1833" }, body = "#showtooltip {s:921}\n/cast [@mouseover,harm,nodead][] {s:921}\n/cast [@mouseover,harm,nodead][] {s:1833}" },
        { key = "kick3", main = 1766, note = "harm_mo", args = { "s:1766" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:1766}" },
        { key = "blind2", main = 2094, note = "harm_mo", args = { "s:2094" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:2094}" },
        { key = "kidney2", main = 408, note = "kidney_mo", args = { "s:408", "s:1776" }, body = "#showtooltip\n/cast [mod:ctrl,@mouseover,harm,nodead][mod:ctrl] {s:1776}; {s:408}" },
        { key = "distract", main = 1725, note = "cursor", args = { "s:1725" }, body = "#showtooltip {s:1725}\n/cast [@cursor] {s:1725}" },
        { key = "finisher", main = 2098, note = "shift_alt", args = { "s:2098", "s:5171" }, body = "#showtooltip\n/startattack\n/cast [mod:shift] {s:5171}; {s:2098}" },
        { key = "stealth2", main = 1784, note = "keep_on", args = { "s:1784" }, body = "#showtooltip {s:1784}\n/dismount\n/cast !{s:1784}" },
        { key = "panic", main = 5277, note = "panic", args = { "s:5277", "s:2983", "s:1856" }, body = "#showtooltip\n/stopattack [mod:shift]\n/cast [mod:shift] {s:1856}; [mod:ctrl] {s:2983}; {s:5277}" },
    },
    PRIEST = {
        { key = "pain2", main = 589, note = "harm_mo", args = { "s:589" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:589}" },
        { key = "mindblast", main = 8092, note = "harm_mo", args = { "s:8092" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:8092}" },
        { key = "smite", main = 585, note = "harm_mo", args = { "s:585" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:585}" },
        { key = "holyfire", main = 14914, note = "harm_mo", args = { "s:14914" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:14914}" },
        { key = "mindflay", main = 15407, note = "harm_mo", args = { "s:15407" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:15407}" },
        { key = "manaburn", main = 8129, note = "harm_mo", args = { "s:8129" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:8129}" },
        { key = "shackle", main = 9484, note = "harm_mo", args = { "s:9484" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:9484}" },
        { key = "silence", main = 15487, note = "stop_mo", args = { "s:15487" }, body = "#showtooltip\n/stopcasting\n/cast [@mouseover,harm,nodead][] {s:15487}" },
        { key = "dispel2", main = 527, note = "dispel_any", args = { "s:527", "s:552" }, body = "#showtooltip\n/cast [mod:ctrl,@mouseover,help,nodead][mod:ctrl,help,nodead][mod:ctrl,@player] {s:552}; [@mouseover,exists,nodead][exists,nodead][@player] {s:527}" },
        { key = "heal", main = 2054, note = "heal", args = { "s:2054" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:2054}" },
        { key = "flash2", main = 2061, note = "heal_alt", args = { "s:2061" }, body = "#showtooltip\n/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {s:2061}" },
        { key = "renew", main = 139, note = "heal", args = { "s:139" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:139}" },
        { key = "shield2", main = 17, note = "heal_stop", args = { "s:17" }, body = "#showtooltip\n/stopcasting\n/cast [mod:alt,@player][@mouseover,help,nodead][help,nodead][@player] {s:17}" },
        { key = "fearward", main = 6346, note = "heal_focus", args = { "s:6346" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][@focus,help,nodead][help,nodead][@player] {s:6346}" },
        { key = "fort", main = 1243, note = "heal", args = { "s:1243" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1243}" },
        { key = "scream", main = 8122, note = "stop_use", args = { "s:8122" }, body = "#showtooltip {s:8122}\n/stopcasting\n/cast {s:8122}" },
        { key = "fade", main = 586, note = "stop_use", args = { "s:586" }, body = "#showtooltip {s:586}\n/stopcasting\n/cast {s:586}" },
    },
    SHAMAN = {
        { key = "shock3", main = 8042, note = "stop_mo", args = { "s:8042" }, body = "#showtooltip\n/stopcasting\n/cast [@mouseover,harm,nodead][] {s:8042}" },
        { key = "flameshock", main = 8050, note = "harm_mo", args = { "s:8050" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:8050}" },
        { key = "frostshock", main = 8056, note = "harm_mo", args = { "s:8056" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:8056}" },
        { key = "lbolt", main = 403, note = "harm_mo", args = { "s:403" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:403}" },
        { key = "chainlight", main = 421, note = "harm_mo", args = { "s:421" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:421}" },
        { key = "purge2", main = 370, note = "harm_mo", args = { "s:370" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:370}" },
        { key = "wave2", main = 331, note = "heal_form", args = { "s:331" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:331}" },
        { key = "lesser2", main = 8004, note = "heal_form", args = { "s:8004" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:8004}" },
        { key = "chain2", main = 1064, note = "heal_form", args = { "s:1064" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:1064}" },
        { key = "cure", main = 526, note = "cure_ctrl", args = { "s:526", "s:2870" }, body = "#showtooltip\n/cast [mod:ctrl,@mouseover,help,nodead][mod:ctrl,help,nodead][mod:ctrl,@player] {s:2870}; [@mouseover,help,nodead][help,nodead][@player] {s:526}" },
        { key = "ancestral", main = 2008, note = "res", args = { "s:2008" }, body = "#showtooltip\n/cast [@mouseover,help,dead][help,dead] {s:2008}" },
        { key = "grounding", main = 8177, note = "stop_ctrl", args = { "s:8177", "s:8143" }, body = "#showtooltip\n/stopcasting\n/cast [mod:ctrl] {s:8143}; {s:8177}" },
        { key = "firetotem", main = 3599, note = "ctrl_alt", args = { "s:3599", "s:8190" }, body = "#showtooltip\n/cast [mod:ctrl] {s:8190}; {s:3599}" },
        { key = "ghostwolf2", main = 2645, note = "keep_on", args = { "s:2645" }, body = "#showtooltip {s:2645}\n/cast !{s:2645}" },
    },
    MAGE = {
        { key = "fireball", main = 133, note = "harm_mo", args = { "s:133" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:133}" },
        { key = "frostbolt", main = 116, note = "harm_mo", args = { "s:116" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:116}" },
        { key = "scorch", main = 2948, note = "harm_mo", args = { "s:2948" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:2948}" },
        { key = "pyroblast", main = 11366, note = "harm_mo", args = { "s:11366" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:11366}" },
        { key = "missiles2", main = 5143, note = "no_restart_mo", args = { "s:5143" }, body = "#showtooltip {s:5143}\n/cast [nochanneling,@mouseover,harm,nodead][nochanneling] {s:5143}" },
        { key = "fireblast2", main = 2136, note = "stop_mo", args = { "s:2136" }, body = "#showtooltip\n/stopcasting\n/cast [@mouseover,harm,nodead][] {s:2136}" },
        { key = "counter3", main = 2139, note = "stop_mo", args = { "s:2139" }, body = "#showtooltip\n/stopcasting\n/cast [@mouseover,harm,nodead][] {s:2139}" },
        { key = "poly3", main = 118, note = "harm_mo", args = { "s:118" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:118}" },
        { key = "blizzard", main = 10, note = "cursor", args = { "s:10" }, body = "#showtooltip {s:10}\n/cast [@cursor] {s:10}" },
        { key = "flamestrik", main = 2120, note = "cursor", args = { "s:2120" }, body = "#showtooltip {s:2120}\n/cast [@cursor] {s:2120}" },
        { key = "nova2", main = 122, note = "stop_ctrl", args = { "s:122", "s:1953" }, body = "#showtooltip\n/stopcasting\n/cast [mod:ctrl] {s:1953}; {s:122}" },
        { key = "iceblock2", main = 11958, note = "cancel", args = { "s:11958" }, body = "#showtooltip {s:11958}\n/stopcasting\n/cancelaura {s:11958}\n/cast {s:11958}" },
        { key = "decurse", main = 475, note = "heal", args = { "s:475" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:475}" },
        { key = "intellect2", main = 1459, note = "buff_group", args = { "s:1459", "s:23028" }, body = "#showtooltip\n/cast [mod:ctrl] {s:23028}; [@mouseover,help,nodead][help,nodead][@player] {s:1459}" },
        { key = "conjure", main = 5504, note = "shift", args = { "s:5504", "s:587" }, body = "#showtooltip\n/cast [mod:shift] {s:587}; {s:5504}" },
    },
    WARLOCK = {
        { key = "bolt3", main = 686, note = "pet_harm_mo", args = { "s:686" }, body = "#showtooltip {s:686}\n/petfollow [mod:ctrl]\n/stopmacro [mod:ctrl]\n/petattack [@mouseover,harm,nodead][]\n/cast [@mouseover,harm,nodead][] {s:686}" },
        { key = "corruptio2", main = 172, note = "harm_mo", args = { "s:172" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:172}" },
        { key = "agony2", main = 980, note = "harm_mo", args = { "s:980" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:980}" },
        { key = "immolate", main = 348, note = "harm_mo", args = { "s:348" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:348}" },
        { key = "weakness", main = 702, note = "harm_mo", args = { "s:702" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:702}" },
        { key = "tongues", main = 1714, note = "harm_mo", args = { "s:1714" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:1714}" },
        { key = "elements", main = 1490, note = "harm_mo", args = { "s:1490" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:1490}" },
        { key = "drainlife", main = 689, note = "harm_mo", args = { "s:689" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:689}" },
        { key = "drainsoul2", main = 1120, note = "harm_mo", args = { "s:1120" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:1120}" },
        { key = "searing", main = 5676, note = "harm_mo", args = { "s:5676" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:5676}" },
        { key = "fear3", main = 5782, note = "harm_mo", args = { "s:5782" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:5782}" },
        { key = "banish3", main = 710, note = "harm_mo", args = { "s:710" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:710}" },
        { key = "coil2", main = 6789, note = "stop_ctrl_mo", args = { "s:6789", "s:5484" }, body = "#showtooltip\n/stopcasting\n/cast [mod:ctrl] {s:5484}; [@mouseover,harm,nodead][] {s:6789}" },
        { key = "petspell2", main = 19244, note = "pet_spells_mo", args = { "s:19244", "s:6358" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:19244}\n/cast [@mouseover,harm,nodead][] {s:6358}" },
        { key = "tap2", main = 1454, note = "imp_or_tap", args = { "s:688", "s:1454" }, body = "#showtooltip {s:1454}\n/cast [nopet] {s:688}; {s:1454}" },
        { key = "summon", main = 697, note = "summon_mod", args = { "s:697", "s:688", "s:712", "s:691" }, body = "#showtooltip\n/cast [mod:shift] {s:688}; [mod:ctrl] {s:712}; [mod:alt] {s:691}; {s:697}" },
    },
    DRUID = {
        { key = "moonfire2", main = 8921, note = "harm_shift_mo", args = { "s:8921" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:8921}" },
        { key = "wrath2", main = 5176, note = "harm_shift_mo", args = { "s:5176" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:5176}" },
        { key = "starfire2", main = 2912, note = "harm_shift_mo", args = { "s:2912" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:2912}" },
        { key = "swarm2", main = 5570, note = "harm_shift_mo", args = { "s:5570" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:5570}" },
        { key = "faerie4", main = 770, note = "harm_shift_mo", args = { "s:770" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:770}" },
        { key = "roots4", main = 339, note = "harm_shift_mo", args = { "s:339" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:339}" },
        { key = "hibernat2", main = 2637, note = "harm_shift_mo", args = { "s:2637" }, body = "#showtooltip\n/cancelform [form:1/2/3/4]\n/cast [@mouseover,harm,nodead][] {s:2637}" },
        { key = "bash3", main = 5211, note = "form_mo", args = { "s:5211", "s:9634" }, body = "#showtooltip {s:5211}\n/cast [form:1,@mouseover,harm,nodead][form:1] {s:5211}; !{s:9634}" },
        { key = "growl2", main = 6795, note = "form_mo", args = { "s:6795", "s:9634" }, body = "#showtooltip {s:6795}\n/cast [form:1,@mouseover,harm,nodead][form:1] {s:6795}; !{s:9634}" },
        { key = "rejuv3", main = 774, note = "heal_shift", args = { "s:774" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:774}" },
        { key = "regrowth3", main = 8936, note = "heal_shift", args = { "s:8936" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:8936}" },
        { key = "touch3", main = 5185, note = "heal_shift", args = { "s:5185" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:5185}" },
        { key = "innervate3", main = 29166, note = "heal_shift", args = { "s:29166" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:29166}" },
        { key = "rebirth2", main = 20484, note = "res", args = { "s:20484" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,dead][help,dead] {s:20484}" },
        { key = "cat", main = 768, note = "powershift", args = { "s:768" }, body = "#showtooltip {s:768}\n/cast !{s:768}" },
        { key = "bear2", main = 9634, note = "powershift", args = { "s:9634" }, body = "#showtooltip {s:9634}\n/cast !{s:9634}" },
        { key = "prowl2", main = 5215, note = "prowl", args = { "s:5215", "s:768" }, body = "#showtooltip {s:5215}\n/cast !{s:768}\n/cast !{s:5215}" },
        { key = "travel", main = 783, note = "travel", args = { "s:1066", "s:783", "s:768" }, body = "#showtooltip\n/cast [swimming] {s:1066}; [outdoors] {s:783}; {s:768}" },
    },
}
local notes = {
    ["aspects"] = "%1 out of combat, %2 in combat, %3 with Ctrl.",
    ["attack_use"] = "Starts auto attack and uses %1.",
    ["buff_group"] = "%1 on your mouseover target, friend or yourself; %2 with Ctrl.",
    ["by_stance"] = "%1 in %2; %3 in the other stances.",
    ["cancel"] = "%1; press again to cancel it.",
    ["charge"] = "%1 in %2, %3 in %4; otherwise switches to %2.",
    ["charge_mo"] = "%1 in %2 and %3 in %4, on the enemy under your mouse or your target; otherwise switches to %2.",
    ["combat_swap"] = "%1 out of combat, %2 in combat.",
    ["ctrl_alt"] = "%1; %2 with Ctrl.",
    ["cure_ctrl"] = "%1 on your mouseover target, friend or yourself; %2 with Ctrl.",
    ["cursor"] = "%1 where your mouse points.",
    ["dispel_any"] = "%1 on a friend (removes debuffs) or an enemy (removes buffs); %2 with Ctrl.",
    ["form_mo"] = "In %2, %1 on the enemy under your mouse or your target; otherwise switches to %2.",
    ["harm"] = "%1 on your mouseover enemy or your target.",
    ["harm_mo"] = "%1 on the enemy under your mouse (nameplate or model); otherwise on your target.",
    ["harm_pet_mo"] = "%1 and sends your pet at the enemy under your mouse or your target.",
    ["harm_shift_mo"] = "Leaves Cat, Bear or Travel Form if needed and uses %1 on the enemy under your mouse or your target.",
    ["heal"] = "%1 on your mouseover target, your friendly target or yourself.",
    ["heal_alt"] = "%1 on your mouseover target, your friendly target or yourself; Alt casts it on yourself.",
    ["heal_focus"] = "%1 on your mouseover target, your focus, your friendly target or yourself.",
    ["heal_form"] = "Leaves Ghost Wolf if needed and uses %1 on your mouseover target, friendly target or yourself.",
    ["heal_shift"] = "Leaves Cat, Bear or Travel Form if needed and uses %1 on your mouseover target, friend or yourself.",
    ["heal_stop"] = "Stops your cast and uses %1 on your mouseover target, friendly target or yourself (Alt: yourself).",
    ["imp_or_tap"] = "Summons %1 if you have no demon; otherwise %2.",
    ["interrupt_warrior_mo"] = "%1 in %2 or, with a shield, %3, on the enemy under your mouse or your target; otherwise switches to %2.",
    ["judge_seal_mo"] = "%1 on the enemy under your mouse or your target; Shift renews %2 (Judgement keeps your seal in Forever).",
    ["just"] = "%1.",
    ["keep_autoshot_mo"] = "%1 on the enemy under your mouse or your target, without interrupting %2.",
    ["keep_on"] = "%1 without leaving it if already active.",
    ["kidney_mo"] = "%1 on your target (it uses its combo points); with Ctrl, %2 on the enemy under your mouse or your target.",
    ["leave_mo"] = "Leaves %2 for %3 if needed and uses %1 on the enemy under your mouse or your target.",
    ["leave_use"] = "Leaves %2 for %3 if needed and uses %1.",
    ["no_restart_mo"] = "%1 on the enemy under your mouse or your target; press again without restarting it.",
    ["no_toggle"] = "Starts %1 without toggling it off.",
    ["no_toggle_target"] = "Starts %1 without toggling it off, picking an enemy if you have none.",
    ["ooc_only"] = "%1, only out of combat.",
    ["panic"] = "%1; %2 with Ctrl; %3 with Shift (stops attacking first).",
    ["pet"] = "%1, %2 or %3, whichever your pet needs.",
    ["pet_attack"] = "%1 and sends your pet in.",
    ["pet_back"] = "Calls your pet back and uses %1.",
    ["pet_cast"] = "Sends your demon in and casts %1.",
    ["pet_harm_mo"] = "Sends your demon and casts %1 at the enemy under your mouse or your target; Ctrl calls your demon back.",
    ["pet_spells_mo"] = "%1 or %2, whichever your demon has, on the enemy under your mouse or your target.",
    ["powershift"] = "%1 without leaving it; press again to shift back in and break slows.",
    ["prowl"] = "%2 if needed, then %1 without cancelling it.",
    ["res"] = "%1 on the dead friend under your mouse or your dead target.",
    ["shift"] = "%1 by default; %2 with Shift.",
    ["shift_alt"] = "%1; %2 with Shift.",
    ["stance_cd"] = "%1, %2 or %3 depending on your stance.",
    ["stance_mo"] = "Switches to %2 if needed and uses %1 on the enemy under your mouse or your target.",
    ["stance_use"] = "Switches to %2 if needed and uses %1.",
    ["stealth_both_mo"] = "%1 from stealth, %2 otherwise, on the enemy under your mouse or your target.",
    ["stealth_dagger_mo"] = "From stealth, %1 on the enemy under your mouse or your target; otherwise %2 with a dagger or %3.",
    ["stealth_mo"] = "From stealth, %1 on the enemy under your mouse or your target; otherwise %2.",
    ["stealth_pair"] = "%1 from %2; %3 otherwise.",
    ["stop_ctrl"] = "Stops your cast and uses %1; %2 with Ctrl.",
    ["stop_ctrl_mo"] = "Stops your cast and uses %1 on the enemy under your mouse or your target; %2 with Ctrl.",
    ["stop_mo"] = "Stops your cast and uses %1 on the enemy under your mouse or your target.",
    ["stop_use"] = "Stops your cast and uses %1 at once.",
    ["summon_mod"] = "%1; %2 with Shift, %3 with Ctrl, %4 with Alt.",
    ["then"] = "%1, then %2.",
    ["then_mo"] = "%1, then %2, on the enemy under your mouse or your target.",
    ["trap_ctrl"] = "%1; with Ctrl, stops attacking and calls your pet back first.",
    ["travel"] = "%1 in water, %2 outdoors, %3 indoors.",
}

-- 2026-12-10: macros split by specialization. Each class lists its talent trees in game order
-- (the default tab is the tree with the most points). SPEC_OF says which tabs show a macro;
-- a macro without an entry is useful to every spec and shows in all of them.
local SPECS = {
    WARRIOR = { { key = "arms", text = "Arms", tree = 1 }, { key = "fury", text = "Fury", tree = 2 }, { key = "prot", text = "Protection", tree = 3 } },
    PALADIN = { { key = "holy", text = "Holy", tree = 1 }, { key = "prot", text = "Protection", tree = 2 }, { key = "ret", text = "Retribution", tree = 3 } },
    HUNTER = { { key = "bm", text = "Beast Mastery", tree = 1 }, { key = "mm", text = "Marksmanship", tree = 2 }, { key = "sv", text = "Survival", tree = 3 } },
    ROGUE = { { key = "assa", text = "Assassination", tree = 1 }, { key = "combat", text = "Combat", tree = 2 }, { key = "sub", text = "Subtlety", tree = 3 } },
    PRIEST = { { key = "disc", text = "Discipline", tree = 1 }, { key = "holy", text = "Holy", tree = 2 }, { key = "shadow", text = "Shadow", tree = 3 } },
    SHAMAN = { { key = "ele", text = "Elemental", tree = 1 }, { key = "enh", text = "Enhancement", tree = 2 }, { key = "resto", text = "Restoration", tree = 3 } },
    MAGE = { { key = "arcane", text = "Arcane", tree = 1 }, { key = "fire", text = "Fire", tree = 2 }, { key = "frost", text = "Frost", tree = 3 } },
    WARLOCK = { { key = "aff", text = "Affliction", tree = 1 }, { key = "demo", text = "Demonology", tree = 2 }, { key = "destro", text = "Destruction", tree = 3 } },
    DRUID = { { key = "balance", text = "Balance", tree = 1 }, { key = "cat", text = "Feral (cat)", tree = 2 }, { key = "bear", text = "Feral (tank)", tree = 2 }, { key = "resto", text = "Restoration", tree = 3 } },
}

local SPEC_OF = {
    WARRIOR = { overpower3 = "arms fury", execute2 = "arms fury", taunt3 = "prot", sunder2 = "prot", rend = "arms", hamstring = "arms fury", clap = "arms prot" },
    PALADIN = { exorcism = "prot ret", holylight2 = "holy", flash2 = "holy prot" },
    HUNTER = { aimed = "mm", scatter = "mm" },
    ROGUE = { ambush3 = "assa sub", garrote = "assa sub" },
    PRIEST = { pain2 = "disc shadow", mindblast = "disc shadow", smite = "disc holy", holyfire = "disc holy", mindflay = "shadow", silence = "shadow", heal = "disc holy", flash2 = "disc holy", renew = "disc holy" },
    SHAMAN = { flameshock = "ele enh", lbolt = "ele resto", chainlight = "ele", wave2 = "resto enh", chain2 = "resto" },
    MAGE = { fireball = "fire", frostbolt = "frost arcane", scorch = "fire", pyroblast = "fire arcane", missiles2 = "arcane", blizzard = "frost arcane", flamestrik = "fire", iceblock2 = "frost arcane fire" },
    WARLOCK = { bolt3 = "demo destro", corruptio2 = "aff demo", agony2 = "aff demo", immolate = "destro demo", drainlife = "aff", searing = "destro", petspell2 = "aff demo" },
    DRUID = { moonfire2 = "balance resto", wrath2 = "balance resto", starfire2 = "balance", swarm2 = "balance resto", roots4 = "balance resto", rejuv3 = "resto balance", regrowth3 = "resto balance", touch3 = "resto", bash3 = "bear", growl2 = "bear", cat = "cat", bear2 = "bear", prowl2 = "cat" },
}

-- Spec macros added in 2026-12 (WoW Forever / Classic ranks; names resolve in your game language).
local EXTRA = {
    WARRIOR = {
        { key = "mortal", spec = "arms", main = 12294, note = "attack_use", args = { "s:12294" }, body = "#showtooltip\n/startattack\n/cast {s:12294}" },
        { key = "sweeping", spec = "arms", main = 12292, note = "stance_use", args = { "s:12292", "s:2457" }, body = "#showtooltip {s:12292}\n/cast [nostance:1] {s:2457}\n/cast {s:12292}" },
        { key = "bloodthirst", spec = "fury", main = 23881, note = "attack_use", args = { "s:23881" }, body = "#showtooltip\n/startattack\n/cast {s:23881}" },
        { key = "whirlwind", spec = "fury arms", main = 1680, note = "stance_use", args = { "s:1680", "s:2458" }, body = "#showtooltip {s:1680}\n/cast [nostance:3] {s:2458}\n/cast {s:1680}" },
        { key = "deathwish", spec = "fury", main = 12328, note = "just", args = { "s:12328" }, body = "#showtooltip\n/cast {s:12328}" },
        { key = "shieldslam", spec = "prot", main = 23922, note = "attack_use", args = { "s:23922" }, body = "#showtooltip\n/startattack\n/cast {s:23922}" },
        { key = "revenge", spec = "prot", main = 6572, note = "stance_use", args = { "s:6572", "s:71" }, body = "#showtooltip {s:6572}\n/startattack\n/cast [nostance:2] {s:71}\n/cast {s:6572}" },
        { key = "shieldblk", spec = "prot", main = 2565, note = "stance_use", args = { "s:2565", "s:71" }, body = "#showtooltip {s:2565}\n/cast [nostance:2] {s:71}\n/cast {s:2565}" },
        { key = "laststand", spec = "prot", main = 12975, note = "just", args = { "s:12975" }, body = "#showtooltip\n/cast {s:12975}" },
        { key = "chalshout", spec = "prot", main = 1161, note = "just", args = { "s:1161" }, body = "#showtooltip\n/cast {s:1161}" },
        { key = "mocking", spec = "prot", main = 694, note = "stance_mo", args = { "s:694", "s:2457" }, body = "#showtooltip {s:694}\n/cast [nostance:1] {s:2457}\n/cast [@mouseover,harm,nodead][] {s:694}" },
    },
    PALADIN = {
        { key = "holyshock", spec = "holy", main = 20473, note = "any_mo", args = { "s:20473" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][@mouseover,harm,nodead][help,nodead][harm,nodead][@player] {s:20473}" },
        { key = "favor", spec = "holy", main = 20216, note = "then", args = { "s:20216", "s:635" }, body = "#showtooltip {s:635}\n/cast {s:20216}\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:635}" },
        { key = "holyshield", spec = "prot", main = 20925, note = "just", args = { "s:20925" }, body = "#showtooltip\n/cast {s:20925}" },
        { key = "rfury", spec = "prot", main = 25780, note = "just", args = { "s:25780" }, body = "#showtooltip\n/cast {s:25780}" },
        { key = "consecrate", spec = "prot ret", main = 26573, note = "just", args = { "s:26573" }, body = "#showtooltip\n/cast {s:26573}" },
        { key = "sealcmd", spec = "ret", main = 20375, note = "shift_alt", args = { "s:20375", "s:21082" }, body = "#showtooltip\n/startattack\n/cast [mod:shift] {s:21082}; {s:20375}" },
        { key = "repentance", spec = "ret", main = 20066, note = "harm_mo", args = { "s:20066" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:20066}" },
    },
    HUNTER = {
        { key = "bestial", spec = "bm", main = 19574, note = "pet_attack", args = { "s:19574" }, body = "#showtooltip\n/petattack\n/cast {s:19574}" },
        { key = "intimidate", spec = "bm", main = 19577, note = "pet_attack", args = { "s:19577" }, body = "#showtooltip\n/petattack\n/cast {s:19577}" },
        { key = "rapidfire", spec = "mm bm", main = 3045, note = "just", args = { "s:3045" }, body = "#showtooltip\n/cast {s:3045}" },
        { key = "wyvern", spec = "sv", main = 19386, note = "harm_mo", args = { "s:19386" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:19386}" },
        { key = "counterat", spec = "sv", main = 19306, note = "harm_mo", args = { "s:19306" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:19306}" },
        { key = "deterrence", spec = "sv", main = 19263, note = "just", args = { "s:19263" }, body = "#showtooltip\n/cast {s:19263}" },
    },
    ROGUE = {
        { key = "coldblood", spec = "assa", main = 14177, note = "then", args = { "s:14177", "s:2098" }, body = "#showtooltip {s:2098}\n/cast {s:14177}\n/cast {s:2098}" },
        { key = "sinister", spec = "combat", main = 1752, note = "attack_use", args = { "s:1752" }, body = "#showtooltip\n/startattack\n/cast {s:1752}" },
        { key = "flurry", spec = "combat", main = 13877, note = "then", args = { "s:13877", "s:13750" }, body = "#showtooltip {s:13877}\n/cast {s:13877}\n/cast {s:13750}" },
        { key = "riposte", spec = "combat", main = 14251, note = "harm_mo", args = { "s:14251" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:14251}" },
        { key = "hemo", spec = "sub", main = 16511, note = "attack_use", args = { "s:16511" }, body = "#showtooltip\n/startattack\n/cast {s:16511}" },
        { key = "premed", spec = "sub", main = 14183, note = "then", args = { "s:14183", "s:1833" }, body = "#showtooltip {s:1833}\n/cast {s:14183}\n/cast {s:1833}" },
        { key = "prep", spec = "sub", main = 14185, note = "just", args = { "s:14185" }, body = "#showtooltip\n/cast {s:14185}" },
    },
    PRIEST = {
        { key = "innerfocus", spec = "disc", main = 14751, note = "then", args = { "s:14751", "s:2061" }, body = "#showtooltip {s:14751}\n/cast {s:14751}\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:2061}" },
        { key = "pinfusion", spec = "disc", main = 10060, note = "heal", args = { "s:10060" }, body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:10060}" },
        { key = "prayer", spec = "holy disc", main = 596, note = "just", args = { "s:596" }, body = "#showtooltip\n/cast {s:596}" },
        { key = "holynova", spec = "holy", main = 15237, note = "just", args = { "s:15237" }, body = "#showtooltip\n/cast {s:15237}" },
        { key = "shadowform", spec = "shadow", main = 15473, note = "keep_on", args = { "s:15473" }, body = "#showtooltip {s:15473}\n/cast !{s:15473}" },
        { key = "vampiric", spec = "shadow", main = 15286, note = "harm_mo", args = { "s:15286" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:15286}" },
    },
    SHAMAN = {
        { key = "elemastery", spec = "ele", main = 16166, note = "then", args = { "s:16166", "s:403" }, body = "#showtooltip {s:403}\n/cast {s:16166}\n/cast [@mouseover,harm,nodead][] {s:403}" },
        { key = "stormstrk", spec = "enh", main = 17364, note = "attack_use", args = { "s:17364" }, body = "#showtooltip\n/startattack\n/cast {s:17364}" },
        { key = "windfury", spec = "enh", main = 8512, note = "just", args = { "s:8512" }, body = "#showtooltip\n/cast {s:8512}" },
        { key = "nswift", spec = "resto", main = 16188, note = "then", args = { "s:16188", "s:331" }, body = "#showtooltip {s:331}\n/cast {s:16188}\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:331}" },
        { key = "manatide", spec = "resto", main = 16190, note = "just", args = { "s:16190" }, body = "#showtooltip\n/cast {s:16190}" },
    },
    MAGE = {
        { key = "presence", spec = "arcane", main = 12043, note = "then", args = { "s:12043", "s:11366" }, body = "#showtooltip {s:11366}\n/cast {s:12043}\n/cast [@mouseover,harm,nodead][] {s:11366}" },
        { key = "arcpower", spec = "arcane", main = 12042, note = "just", args = { "s:12042" }, body = "#showtooltip\n/cast {s:12042}" },
        { key = "combustion", spec = "fire", main = 11129, note = "just", args = { "s:11129" }, body = "#showtooltip\n/cast {s:11129}" },
        { key = "blastwave", spec = "fire", main = 11113, note = "just", args = { "s:11113" }, body = "#showtooltip\n/cast {s:11113}" },
        { key = "coldsnap", spec = "frost", main = 12472, note = "just", args = { "s:12472" }, body = "#showtooltip\n/cast {s:12472}" },
        { key = "conecold", spec = "frost", main = 120, note = "just", args = { "s:120" }, body = "#showtooltip\n/cast {s:120}" },
    },
    WARLOCK = {
        { key = "siphon", spec = "aff", main = 18265, note = "harm_mo", args = { "s:18265" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:18265}" },
        { key = "amplify", spec = "aff", main = 18288, note = "then_mo", args = { "s:18288", "s:980" }, body = "#showtooltip {s:980}\n/cast {s:18288}\n/cast [@mouseover,harm,nodead][] {s:980}" },
        { key = "darkpact", spec = "aff", main = 18220, note = "just", args = { "s:18220" }, body = "#showtooltip\n/cast {s:18220}" },
        { key = "soullink", spec = "demo", main = 19028, note = "just", args = { "s:19028" }, body = "#showtooltip\n/cast {s:19028}" },
        { key = "sacrifice", spec = "demo", main = 18788, note = "just", args = { "s:18788" }, body = "#showtooltip\n/cast {s:18788}" },
        { key = "conflag", spec = "destro", main = 17962, note = "harm_mo", args = { "s:17962" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:17962}" },
        { key = "shadowburn", spec = "destro", main = 17877, note = "harm_mo", args = { "s:17877" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:17877}" },
    },
    DRUID = {
        { key = "moonkin", spec = "balance", main = 24858, note = "keep_on", args = { "s:24858" }, body = "#showtooltip {s:24858}\n/cast !{s:24858}" },
        { key = "hurricane", spec = "balance", main = 16914, note = "just", args = { "s:16914" }, body = "#showtooltip\n/cast {s:16914}" },
        { key = "shred", spec = "cat", main = 5221, note = "attack_use", args = { "s:5221" }, body = "#showtooltip\n/startattack\n/cast {s:5221}" },
        { key = "claw", spec = "cat", main = 1082, note = "attack_use", args = { "s:1082" }, body = "#showtooltip\n/startattack\n/cast {s:1082}" },
        { key = "ravage", spec = "cat", main = 6785, note = "stealth_mo", args = { "s:6785", "s:5221" }, body = "#showtooltip\n/cast [stealth,@mouseover,harm,nodead][stealth] {s:6785}; {s:5221}" },
        { key = "catfinish", spec = "cat", main = 22568, note = "shift_alt", args = { "s:22568", "s:1079" }, body = "#showtooltip\n/startattack\n/cast [mod:shift] {s:1079}; {s:22568}" },
        { key = "tigerfury", spec = "cat", main = 5217, note = "just", args = { "s:5217" }, body = "#showtooltip\n/cast {s:5217}" },
        { key = "ffferal", spec = "cat bear", main = 16857, note = "harm_mo", args = { "s:16857" }, body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {s:16857}" },
        { key = "maul", spec = "bear", main = 6807, note = "attack_use", args = { "s:6807" }, body = "#showtooltip\n/startattack\n/cast {s:6807}" },
        { key = "swipe", spec = "bear", main = 779, note = "attack_use", args = { "s:779" }, body = "#showtooltip\n/startattack\n/cast {s:779}" },
        { key = "demoroar", spec = "bear", main = 99, note = "just", args = { "s:99" }, body = "#showtooltip\n/cast {s:99}" },
        { key = "frenzied", spec = "bear", main = 22842, note = "just", args = { "s:22842" }, body = "#showtooltip\n/cast {s:22842}" },
        { key = "chalroar", spec = "bear", main = 5209, note = "just", args = { "s:5209" }, body = "#showtooltip\n/cast {s:5209}" },
        { key = "nswift", spec = "resto", main = 17116, note = "then", args = { "s:17116", "s:5185" }, body = "#showtooltip {s:5185}\n/cancelform\n/cast {s:17116}\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:5185}" },
        { key = "swiftmend", spec = "resto", main = 18562, note = "heal_shift", args = { "s:18562" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:18562}" },
        { key = "tranquil", spec = "resto", main = 740, note = "just", args = { "s:740" }, body = "#showtooltip\n/cancelform\n/cast {s:740}" },
        { key = "abolishpoi", spec = "resto balance", main = 2893, note = "heal_shift", args = { "s:2893" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:2893}" },
        { key = "removecurse", spec = "resto balance", main = 2782, note = "heal_shift", args = { "s:2782" }, body = "#showtooltip\n/cancelform\n/cast [@mouseover,help,nodead][help,nodead][@player] {s:2782}" },
    },
}
for class, list in pairs(EXTRA) do
    macros[class] = macros[class] or {}
    for _, m in ipairs(list) do table.insert(macros[class], m) end
end
for class, map in pairs(SPEC_OF) do
    for _, m in ipairs(macros[class] or {}) do m.spec = m.spec or map[m.key] end
end
notes["any_mo"] = "%1 on the unit under your mouse, friend or enemy; otherwise on your target or yourself."

local function inSpec(macro, spec)
    if not macro.spec then return true end
    for s in macro.spec:gmatch("%S+") do if s == spec then return true end end
    return false
end

-- Talent tree with the most points; GetTalentTabInfo returns points 3rd in Classic, 5th in newer clients.
local function mainTree()
    if not GetNumTalentTabs or not GetTalentTabInfo then return nil end
    local best, bestPts = nil, 0
    for t = 1, GetNumTalentTabs() or 0 do
        local r = { GetTalentTabInfo(t) }
        local pts = type(r[3]) == "number" and r[3] or (type(r[5]) == "number" and r[5]) or 0
        if pts > bestPts then best, bestPts = t, pts end
    end
    return best
end

local function defaultSpec(class)
    local saved = ns.db and ns.db.settings and ns.db.settings.macroSpec and ns.db.settings.macroSpec[class]
    local specs = SPECS[class]
    if not specs then return nil end
    for _, s in ipairs(specs) do if s.key == saved then return saved end end
    local tree = mainTree()
    if tree then for _, s in ipairs(specs) do if s.tree == tree then return s.key end end end
    return specs[1].key
end

-- Druids below 40 only know Bear Form; Dire Bear Form replaces it later.
local FALLBACK = { [9634] = 5487 }

local function known(id)
    if IsPlayerSpell then return IsPlayerSpell(id) end
    if IsSpellKnown then return IsSpellKnown(id) end
    return true
end

local function spellName(id)
    if not id then return nil end
    if FALLBACK[id] and not known(id) then id = FALLBACK[id] end
    local name = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)
    return name or (GetSpellInfo and GetSpellInfo(id))
end

local function macroBody(macro)
    local missing
    local body = macro.body:gsub("{s:(%d+)}", function(id)
        local name = spellName(tonumber(id))
        if not name then missing = true end
        return name or "?"
    end)
    if not missing and #body <= 255 then return body end
end

local function note(macro)
    return L[notes[macro.note]]:gsub("%%(%d)", function(i)
        local kind, id = (macro.args[tonumber(i)] or ""):match("^(%a):(%d+)$")
        id = tonumber(id)
        if kind == "i" then
            return (C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(id)) or (GetItemInfo and GetItemInfo(id)) or ("item:" .. id)
        end
        return spellName(id) or "?"
    end)
end

local function create(macro, body)
    if InCombatLockdown and InCombatLockdown() then
        ns.print(L["Not possible in combat."])
        return
    end
    if not body or not CreateMacro or not GetNumMacros or not GetMacroIndexByName then
        ns.print(L["Macro unavailable in this client"])
        return
    end
    -- Stable, short names. Never overwrite an existing macro with a different body.
    local name = "VPS " .. macro.key
    local index = GetMacroIndexByName(name)
    if index and index > 0 then
        local _, _, existing = GetMacroInfo(index)
        if existing == body then ns.print(L["Macro already exists"]) return end
        ns.print(L["A macro with that name already exists. Copy the text to add it yourself."])
        return
    end
    local _, count = GetNumMacros()
    if count and count >= (MAX_CHARACTER_MACROS or 18) then
        ns.print(L["Character macro slots are full"])
        return
    end
    local ok, created = pcall(CreateMacro, name, "INV_MISC_QUESTIONMARK", body, true)
    ns.print(ok and created and created > 0 and (L["Macro created: %s"]):format(name) or L["Could not create the macro"])
end

ns.RegisterPage({
    ["key"] = "macros", title = "Macros", order = 4.99,
    ["sub"] = "Class macros with spell names in your game language",
    build = function(p)
        local _, class = UnitClass("player")
        p.class = class
        local specs = SPECS[class]
        local top = 0
        if specs then
            local items = {}
            for _, s in ipairs(specs) do items[#items + 1] = { key = s.key, text = L[s.text] } end
            p.tabs = K.Segments(p, items, function(key)
                ns.db.settings.macroSpec = ns.db.settings.macroSpec or {}
                ns.db.settings.macroSpec[class] = key
                p.spec = key
                p:Layout()
            end)
            p.tabs:SetPoint("TOPLEFT", 0, 0)
            p.spec = defaultSpec(class)
            p.tabs:Select(p.spec)
            top = 32
        end
        local scroll = CreateFrame("ScrollFrame", nil, p, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 0, -top)
        scroll:SetPoint("BOTTOMRIGHT", -26, 0)
        local content = CreateFrame("Frame", nil, scroll)
        content:SetSize(550, 1)
        scroll:SetScrollChild(content)
        scroll:SetScript("OnSizeChanged", function(_, width) if width > 0 then content:SetWidth(width) end end)
        p.scroll = scroll
        p.rows = {}
        for i, macro in ipairs(macros[class] or {}) do
            local row = CreateFrame("Frame", nil, content)
            row:SetPoint("RIGHT", 0, 0)
            row:SetHeight(66)
            K.Fill(row, C.panel)
            K.Border(row, C.line)
            if K.ApplySkin then K.ApplySkin(row, "panel", C.panel) end
            local icon = row:CreateTexture(nil, "ARTWORK")
            icon:SetSize(28, 28)
            icon:SetPoint("LEFT", 12, 0)
            local texture = C_Spell and C_Spell.GetSpellTexture and C_Spell.GetSpellTexture(macro.main)
            icon:SetTexture(texture or "Interface\\Icons\\INV_Misc_QuestionMark")
            row.title = K.Title(row, 13, C.text)
            row.title:SetPoint("TOPLEFT", 52, -10)
            row.description = K.Text(row, 11, C.muted)
            row.description:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -4)
            row.description:SetPoint("RIGHT", -200, 0)
            row.description:SetWordWrap(true)
            row.create = K.Button(row, L["Create macro"], 92, 24, "primary", function() create(macro, macroBody(macro)) end)
            row.create:SetPoint("RIGHT", -8, 0)
            row.copy = K.Button(row, L["Copy"], 76, 24, "ghost", function()
                local body = macroBody(macro)
                if body and ns.Bugs and ns.Bugs.ShowCopy then ns.Bugs.ShowCopy(body) end
            end)
            row.copy:SetPoint("RIGHT", row.create, "LEFT", -6, 0)
            row.macro = macro
            p.rows[i] = row
        end
        p.empty = K.Text(content, 13, C.muted)
        p.empty:SetPoint("TOPLEFT", 8, -8)
        p.empty:SetText(L["No macro templates for this class"])
        function p:Layout()
            -- Spec macros first, then the ones every spec uses.
            local n = 0
            for pass = 1, 2 do
                for _, row in ipairs(self.rows) do
                    local m = row.macro
                    local show = (not self.spec) or inSpec(m, self.spec)
                    local specific = m.spec ~= nil
                    if show and ((pass == 1) == specific) then
                        row:ClearAllPoints()
                        row:SetPoint("TOPLEFT", 0, -n * 72)
                        row:SetPoint("RIGHT", 0, 0)
                        row:Show()
                        n = n + 1
                    elseif pass == 1 and not show then
                        row:Hide()
                    end
                end
            end
            content:SetHeight(math.max(30, n * 72))
            self.empty:SetShown(n == 0)
            self.scroll:SetVerticalScroll(0)
        end
        p:Layout()
    end,
    refresh = function(p)
        for _, row in ipairs(p.rows) do
            local macro = row.macro
            local available = macroBody(macro) ~= nil
            row.title:SetText(spellName(macro.main) or macro.key)
            row.description:SetText(available and note(macro) or L["This macro uses a spell unavailable in your client"])
            row.copy:SetEnabled(available)
            row.create:SetEnabled(available)
        end
    end,
})
ns.slash.macros = function() ns.ShowPage("macros") end
