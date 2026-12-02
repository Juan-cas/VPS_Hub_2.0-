# VPS Hub 2.0.0 — source availability audit

Updated 2026-11-30. The original developer confirmed that the release
textures are the files they edit and expressly permitted GPL-2.0
redistribution of their original graphical assets with the credits
intact. See [UPSTREAM-PERMISSION.md](UPSTREAM-PERMISSION.md).
The source question for those textures is resolved. Data and third-party
provenance checks remain separate.

## Upstream revisions checked

- Public repository: https://github.com/oasisaddons/oasis
- The public branch list contains only main, at
  https://api.github.com/repos/oasisaddons/oasis/commits/7749fe1a8147e1091768839d7638ddaaedef0f26
  (Oasis 0.6.666, committed 2026-10-23).
- Checked the complete trees of main and all 19 public tags from v0.5.961
  through v0.6.664. No Tools directory or editable graphic projects in the
  searched formats were present. The latest GitHub release was v0.6.664.
- GitHub returned 404 for the v0.6.715 tag and release. The commit listing
  after October 23 and history for Tools, tools, Oasis/Tools, Oasis/tools
  and selected generator paths returned no entries.
- CurseForge publishes the exact version. The supplied Oasis (2).zip
  has all four TOCs at 0.6.715 and was inspected along with Oasis.zip.
  Neither archive contained Tools or the referenced generator/editable inputs.
- Exact-version publication: https://www.curseforge.com/wow/addons/oasis/files/9673793
  and companion files 9673794, 9673796, 9673798.

## Resource decisions

Paths are relative to VPSHub. GPL-2.0 below refers to the upstream project
notice for original OASIS material unless a separate notice applies.
The GPLv2 section 3 test for covered non-source distribution concerns
the preferred form for modification. An editable file already in the
ZIP may be source. A raster extension alone cannot tell us whether
a separate editable original or required build input exists.

| Resource | Original and license evidence | Source still needed or alternative |
|---|---|---|
| Themes: fantasy, classic and future backgrounds | OASIS Media/themes/CREDITS.txt identifies ambientCG Leather037, Paper003, Rock051 and DiamondPlate008C, with transformations by Tools/cc0_build.py. | The ambientCG inputs are CC0. The release files are the editable originals for OASIS's contributions. The asset notice is retained. |
| Original themes, skins, frame textures, tiles, badges and other original art | OASIS Media/themes, skins, art, avatar, digits, emblems, levels, rank and root textures. See CREDITS.txt and upstream permission. | Resolved for the original OASIS textures. The shipped files are the editable source. Historical art tooling references do not establish a missing preferred edit file. |
| Procedural visual effects | OASIS Media/fx/CREDITS.txt expressly marks these CC0 and identifies make_fx.py. | No source delivery condition under CC0. Preserve the attribution. |
| Dungeon drop rates | OASIS GroupsRaids/Dungeons/DropRates.lua, now Modules/GroupsRaids/Dungeons/DropRates.lua. Its header identifies AtlasLootClassic (GPL-2.0), Lag and Daviesh, and Tools/make_droprates.py. | Editable Lua is included. The original extractor and exact AtlasLootClassic input revision are still unknown. Ask OASIS for both, or document a new extraction from pinned GPL source data with a reproducible script and original credits. |
| Rare NPC names | OASIS Convenience/MapExtras/RareNames.lua, now Modules/Convenience/MapExtras/RareNames.lua. Code names Tools/build_rares.py. | Editable Lua is included. Ask for the generator and originating data/revision to establish provenance and determine whether extra source is needed. |
| Dungeon/map data | OASIS GroupsRaids/Dungeons/DungeonMaps.lua and related Lua tables. CREDITS_MAPS.txt attributes boss positions to Forever Atlas / AtlasLootClassic and SimpleDungeonMap. GPL-2.0 and MIT notices preserved. | Editable Lua tables are included. Exact upstream data revisions are unconfirmed. HallOfThanes.tga and RuinsOfLordaeron.tga were already excluded because the raster permission chain could not be verified. A new licensed map or explicit permission for those images would restore them. |
| Dungeon database | Modules/GroupsRaids/Dungeons/DungeonData.lua documents a compilation of game facts from foreverchanges.pro, wowforevertalents.com and the client, with Wowhead used for cross-checking German names. | Editable Lua and source credits included. Exact snapshots and the compilation process are unverified. |
| Talent leveling routes | LevelingData.lua was adapted from the earlier VPS Hub and credits Talents Forever, with node IDs from WoW Forever client data. | Talents Forever publishes CC BY 4.0 for its raw data JSON. Verify that the exact imported sequences came from that licensed dataset or obtain confirmation covering these sequences. See THIRD_PARTY_NOTICES.md. |
| VPS branding | Media/logo256.tga, logo64.tga, wordmark.tga, wordmark_base.tga and wordmark_i.tga. These files and the two toast branding slots differ from OASIS. See THIRD_PARTY_NOTICES.md for hashes. | The VPS textures are included. Separate master artwork or build inputs were not supplied for this audit. Preserve any such inputs used by the VPS maintainers. |

Third-party assets retain their existing notices. The OFL fonts, Kenney
audio and CC0 FX do not create a GPL-source requirement by themselves.
References to the separate OasisSync/export utility do not establish that
the utility is bundled or necessary to build or install this addon.
No missing original generator was found and no substitute was represented
as upstream source.

License references:
- https://choosealicense.com/licenses/gpl-2.0/
- https://creativecommons.org/publicdomain/zero/1.0/legalcode
- https://openfontlicense.org/ofl-faq/
- https://www.curseforge.com/wow/addons/atlaslootclassic

## Branding review

The add-on launcher, settings wordmark and window logo use VPS artwork.
The original faction banners, Midas advertisement and Guildotchi logo are
absent from the package. The unused original toast logo textures were the
remaining upstream marks in the media inventory. Their slots now contain
a smaller VPS emblem and its alpha mask, derived directly from the
included VPS emblem. The original files remain in the upstream archive.

Original toast branding hashes, retained for provenance:

- `Media/art/toast_logo_base.tga` from `Oasis/Media/art/toast_logo_base.tga`: `869e9c47ef531c7d64c37b34d343bfc900798c3c4e8678b19e18c00b64e1144f`
- `Media/art/toast_logo_tint.tga` from `Oasis/Media/art/toast_logo_tint.tga`: `2a1e60834db496d26492fd648ccd98831023d03f4cc989481fa65e0e18a9ae95`

## Resource-level manifest

These are the exact packaged candidate raster assets and their upstream
0.6.715 paths. Matching SHA-256 establishes the distributed raster's
provenance from the supplied OASIS copy. The developer's permission
confirms source status for their original textures. VPS replacements are
listed separately above.

- `Media/arc.tga` ← `Oasis/Media/arc.tga` — `30220e822e97b31b221f022730bbda565600aa2f977af14ba79474c1ef9b8d46`
- `Media/art/badge_ring.tga` ← `Oasis/Media/art/badge_ring.tga` — `ffe8bbffd82c34f97e4c33c885cf1d055d73385476e2dc1cb4e98fc4a6969b9f`
- `Media/art/btn_active.tga` ← `Oasis/Media/art/btn_active.tga` — `3418d330e282262130955f709564ed5ff0f5fd59d259f8ed2f68b24cc76b2561`
- `Media/art/btn_hover.tga` ← `Oasis/Media/art/btn_hover.tga` — `abf03260093217d3756d84146d9ec64bfdf0f88b1e8318087e844e57cadf061c`
- `Media/art/btn_normal.tga` ← `Oasis/Media/art/btn_normal.tga` — `595c58cb99c59bacb67a83a1ee344071e157039b8e33227eed7599ddbe8b58cc`
- `Media/art/content_bg.tga` ← `Oasis/Media/art/content_bg.tga` — `d72577de5d487671715d2d76cb5f4a575a83136f68c520f6bfe11679423ab2cc`
- `Media/art/content_bg_base.tga` ← `Oasis/Media/art/content_bg_base.tga` — `d1a4e1a6099a24c83d1603584f356f70ea21531dbb13465a8235a8e75a76e2cc`
- `Media/art/content_bg_glow.tga` ← `Oasis/Media/art/content_bg_glow.tga` — `f6cc5281d30abbf171104a747c13842583d30f9ac9ee929a8f847b451a823e2b`
- `Media/art/content_glow.tga` ← `Oasis/Media/art/content_glow.tga` — `30bd8c6942bba03a5f157ab04deac88bfabf9170d74cb11caf36a2b4fa6bb297`
- `Media/art/feed_bg.tga` ← `Oasis/Media/art/feed_bg.tga` — `8148dd9477778dfd672bf4f1832e72a94c666817fb5a6b81c7c1e90caf2996b4`
- `Media/art/hero_bg.tga` ← `Oasis/Media/art/hero_bg.tga` — `9df8e3bfbc5d968f9705b9da6e71be54d17bb46d2c373807d087ea2273127f1b`
- `Media/art/interest_collect.tga` ← `Oasis/Media/art/interest_collect.tga` — `75f9924298f40b39101f2b2b1ad56b44dd0895dde860f69e25599056c23da2b8`
- `Media/art/interest_collect_badge.tga` ← `Oasis/Media/art/interest_collect_badge.tga` — `7bde5aab00269b386742d85353010ff0ad6f984c48595c5e8295c9557654ad22`
- `Media/art/interest_collect_clean.tga` ← `Oasis/Media/art/interest_collect_clean.tga` — `717fbc84f44763ddbcd3ca0ad9c732a9ec1686e08ec72e14ff3f0bc89a617bd2`
- `Media/art/interest_fun.tga` ← `Oasis/Media/art/interest_fun.tga` — `90758813dd6f209abdd6d6b33f6459ce6b1e5ee29804f6c9cd39c6824b805871`
- `Media/art/interest_fun_badge.tga` ← `Oasis/Media/art/interest_fun_badge.tga` — `7d44ba60e7518ea7ad11a15d8d7bfe4a4836c2e848471d7aa74568f3e07f6620`
- `Media/art/interest_fun_clean.tga` ← `Oasis/Media/art/interest_fun_clean.tga` — `a3cb15cfe16ad59951a2d10c197c8ff559b5e00793dd5a073e35453e54fc5091`
- `Media/art/interest_group.tga` ← `Oasis/Media/art/interest_group.tga` — `0a3f9ca8e711c3a0b631e34696c0624427231fb35766ad3875459d00d5615d39`
- `Media/art/interest_group_badge.tga` ← `Oasis/Media/art/interest_group_badge.tga` — `e5c2ac29125a328c6802c52a2286bb8cc8648bc67c70982320d0b0c5c7614ac0`
- `Media/art/interest_group_clean.tga` ← `Oasis/Media/art/interest_group_clean.tga` — `9793c050627df13eaa92fbc8db1781f34c2afaad16f9bb38c4684ff8d4a1e9a3`
- `Media/art/interest_level.tga` ← `Oasis/Media/art/interest_level.tga` — `1b0e42d63798332059092425dbf50c8afda99935fd322cc10738ec4cdbbbd086`
- `Media/art/interest_level_badge.tga` ← `Oasis/Media/art/interest_level_badge.tga` — `30fc875c52c36fc205676298443082ce630f10be0596efea1053b214f250298b`
- `Media/art/interest_level_clean.tga` ← `Oasis/Media/art/interest_level_clean.tga` — `7268a03f9db4ed6bb74d9ce1225d4bbb5f168be4ff24405da9d98af1c587d87f`
- `Media/art/interest_raid.tga` ← `Oasis/Media/art/interest_raid.tga` — `4f38cba4dad19628de976d5a4e69bd6cea859d66b9956759f91e7836ea74b520`
- `Media/art/interest_raid_badge.tga` ← `Oasis/Media/art/interest_raid_badge.tga` — `c977801f3e191c8bbdf39f1605825d3867105295cd84bd3c0bc3795cf48fed5f`
- `Media/art/interest_raid_clean.tga` ← `Oasis/Media/art/interest_raid_clean.tga` — `cafb5941987830c1df1b2d29649348c378823803a004a154da2dcca02cf96f23`
- `Media/art/interest_trade.tga` ← `Oasis/Media/art/interest_trade.tga` — `e9a2ffc1b7bb52868894f6b1de9c28b46e0056bca074b00202a4385ff838a532`
- `Media/art/interest_trade_badge.tga` ← `Oasis/Media/art/interest_trade_badge.tga` — `234c557eacd8d42f3993468763d12582849f647b33fb9bab85e28492a3fde6e3`
- `Media/art/interest_trade_clean.tga` ← `Oasis/Media/art/interest_trade_clean.tga` — `20338805ee272a81e1c285772951cdcbf1653a929cc3b438154211daa17ca92a`
- `Media/art/minibar_l.tga` ← `Oasis/Media/art/minibar_l.tga` — `20196ac9dcb835bf0515630046e991f69dcf6fe1486de1c71cd1cbdd8d82c3d4`
- `Media/art/minibar_m.tga` ← `Oasis/Media/art/minibar_m.tga` — `a5c62c00513981a96c39fffec32df444d5cfe567593e7f443fb591ad47a7b801`
- `Media/art/minibar_r.tga` ← `Oasis/Media/art/minibar_r.tga` — `a3540e15cdaf17b89b10d84e445450ba80dbe359f43cb7863ad579f9381c53b2`
- `Media/art/news_bg.tga` ← `Oasis/Media/art/news_bg.tga` — `d80e1463b80fbd54a6dba005baa068d5f948fdfcc1795f12c1183f695e3f9abd`
- `Media/art/next_bg.tga` ← `Oasis/Media/art/next_bg.tga` — `af373bdfa7ec538bcba3bbf5070d7fe1697de0eb084791aa3da1621bbc0841e2`
- `Media/art/online_bg.tga` ← `Oasis/Media/art/online_bg.tga` — `ccf984b69c6b9fbc56e3312cc7face1040123ebe94106a529f726e89b3561b4b`
- `Media/art/online_ring.tga` ← `Oasis/Media/art/online_ring.tga` — `a8b4cebe52b23fdc3cd9e83006b6b1073d4aaae7fb88f518c1772e89731d148a`
- `Media/art/profile_bg.tga` ← `Oasis/Media/art/profile_bg.tga` — `f8bf3af39d3a87fc0394f3818f909ef063e36bdc75af68b132e46c31dd315ef3`
- `Media/art/raid_events_bg.tga` ← `Oasis/Media/art/raid_events_bg.tga` — `d097608a9b90490241916e87b0a7d3d79728a8d6685df99f9071962c01333fb8`
- `Media/art/raid_preview_bg.tga` ← `Oasis/Media/art/raid_preview_bg.tga` — `bafc2836cc9061b9b91a6b344ea326bcdd56fa380c13e52f42ec9a502705dfff`
- `Media/art/shadow.tga` ← `Oasis/Media/art/shadow.tga` — `4a20322eb45504668921a20f524138e6ec3e771ca9770409a29f47da15776e19`
- `Media/art/sidebar_bg.tga` ← `Oasis/Media/art/sidebar_bg.tga` — `3f6dd9ab366b3a925212c3642e5d530a01d8b3c2d0dd178acd94f87f233e3d72`
- `Media/art/sidebar_bg_base.tga` ← `Oasis/Media/art/sidebar_bg_base.tga` — `51bd0aac537ffafc60e747821cfab96bfefec9e3cbcc77be7b43c8dffc4ce20d`
- `Media/art/sidebar_bg_glow.tga` ← `Oasis/Media/art/sidebar_bg_glow.tga` — `60f41ca6d152c9f94ffe733c95ad7553c9ec8722c2327e435b96cb7e21b523b5`
- `Media/art/sidebar_glow.tga` ← `Oasis/Media/art/sidebar_glow.tga` — `981358da439d27ef7e2b23cbd65d8ce77c401345d78c4a9f58675bcfd49e395c`
- `Media/art/start_go.tga` ← `Oasis/Media/art/start_go.tga` — `8992f218f758e3b514ff97047a8455391a8acd75f3f3d65d953586d13170e010`
- `Media/art/start_keep_blank.tga` ← `Oasis/Media/art/start_keep_blank.tga` — `5a801cbc4f6b31b3bd262f5ef81081a56b9a0b09202d1d7a16b6527de8205f41`
- `Media/art/toast_box_base.tga` ← `Oasis/Media/art/toast_box_base.tga` — `5b8ef0038af59bf0a8da398e487aa8dae2e533ed471f8ce97f56a19de1e59fa4`
- `Media/art/toast_box_tint.tga` ← `Oasis/Media/art/toast_box_tint.tga` — `1b08cd186b95a99de0b88f59417a95d29df92001efd5d52a79fd2b493abb83dd`
- `Media/art/unlucky_bg.tga` ← `Oasis/Media/art/unlucky_bg.tga` — `ae62e6c7915f4ad47a92d035ac4aeb35e0a566030d32d2348b74b01aa6a4e76f`
- `Media/art/updatebg.tga` ← `Oasis/Media/art/updatebg.tga` — `f71aa7d4bf6f6d8caab10374594e6df7d6481d61be54668ac484fc56cb896ecc`
- `Media/art/weide_bg.tga` ← `Oasis/Media/art/weide_bg.tga` — `c87982dd6d36c67ead7084acf17f680296a336d8c7e1729b84a7f6b75b00097f`
- `Media/art/window_frame.tga` ← `Oasis/Media/art/window_frame.tga` — `9cdd2834b1aa79a3998ada83f9715802e7a0ffbab3dd7a4d9c41d064777010ad`
- `Media/art/window_frame_glow.tga` ← `Oasis/Media/art/window_frame_glow.tga` — `f3cc3a86b157e7f61bb67a318ab7feed52396f77fae9980b7908a7d2011d47e8`
- `Media/avatar/ring01.tga` ← `Oasis/Media/avatar/ring01.tga` — `699ff3ea63908a6c964fb9699add3a7c0c2fdfcb4a69245efd264aa2444feec3`
- `Media/avatar/ring02.tga` ← `Oasis/Media/avatar/ring02.tga` — `139c9d6f21ba56df2a616dbc0072c1853f4d159127a2a392cbd568f05495cd23`
- `Media/avatar/ring03.tga` ← `Oasis/Media/avatar/ring03.tga` — `361003a75a4c9b6a8da186437347eeada37e4f5708c77973843a26f2e63cc003`
- `Media/avatar/ring04.tga` ← `Oasis/Media/avatar/ring04.tga` — `3e4c627fbcd2d615c62b11bc44f7f177ecf75e75d4af76206d17dfe9b0cf820d`
- `Media/avatar/ring05.tga` ← `Oasis/Media/avatar/ring05.tga` — `a67c7ca2304e03cc6ea93b1f4e2e1246031976a562a7cefbf9c3495146cca0bd`
- `Media/avatar/ring06.tga` ← `Oasis/Media/avatar/ring06.tga` — `a82f7c935bcf9c268dfe9b3caace50cb45d9de82e00a0f755975151cbe168b8f`
- `Media/avatar/ring07.tga` ← `Oasis/Media/avatar/ring07.tga` — `612ee6ff39de64b28b748d49ae26b587dbc5ab90d796af1eca5860889b39a372`
- `Media/avatar/ring08.tga` ← `Oasis/Media/avatar/ring08.tga` — `6950002f65336f2e6803856769c668330746d9cfbcff756420adc04a365032b9`
- `Media/avatar/ring09.tga` ← `Oasis/Media/avatar/ring09.tga` — `df4e932f4b06bc6926119f9da4078d797add1c4ad675c090d411c71cbe9e4fa2`
- `Media/avatar/ring10.tga` ← `Oasis/Media/avatar/ring10.tga` — `cb76c6bdc353a219ebd348f14d74647fce7b767b0c16cccb3dd3ca4ee2ce3091`
- `Media/avatar/ring11.tga` ← `Oasis/Media/avatar/ring11.tga` — `ab966ca0cffb6c6fd9b833bde995c9aa13fec1b0f4d00ab66fe4cb7ecb75dbcb`
- `Media/avatar/ring12.tga` ← `Oasis/Media/avatar/ring12.tga` — `83f4b8344ab4fd24fd56f2ad1189ab3f651c604cf9b7c228d113fab689e577fc`
- `Media/avatar/ring13.tga` ← `Oasis/Media/avatar/ring13.tga` — `6dfc9bd36ef46428604a1ffde7117eda0b55c83fd7313652b760cc76c2d36e41`
- `Media/avatar/ring14.tga` ← `Oasis/Media/avatar/ring14.tga` — `72b2a9ca805f447eda6005196819d542ffabe9c43909f566f734d14dffed1d26`
- `Media/avatar/ring15.tga` ← `Oasis/Media/avatar/ring15.tga` — `15b42d99401a831d30f42ad5c8cdc7be55dfb0475b07272a49ea35853cf92960`
- `Media/avatar/ring16.tga` ← `Oasis/Media/avatar/ring16.tga` — `25b77b800bc5b1ecb8344044e9fac635c14c9f1ac460822467e3cc0b44ae0803`
- `Media/avatar/ring17.tga` ← `Oasis/Media/avatar/ring17.tga` — `839aba1298cb33964070245f573922539bd606adbd1659deb985b9051858efaf`
- `Media/avatar/ring18.tga` ← `Oasis/Media/avatar/ring18.tga` — `bb7a5cbdc2812374563824d9fbc3e214e9cd8182cd83fd955fe1235914117dd8`
- `Media/avatar/ring19.tga` ← `Oasis/Media/avatar/ring19.tga` — `ab65cfdb34eda23bd77dfb8085f9989ad2b9c0ecb0d921028dda72ecd715df95`
- `Media/avatar/ring20.tga` ← `Oasis/Media/avatar/ring20.tga` — `4b5e22c1be81d85792bcd6cfa1419555ac52a12174e69c6754649a6af958123d`
- `Media/blank.tga` ← `Oasis/Media/blank.tga` — `776dd5de899613d9d71ce660c9723af4db0cd042943eb3546cb82b8131e5191a`
- `Media/blurpage.tga` ← `Oasis/Media/blurpage.tga` — `c8d52f42ec52493d92c4fc46f124d241d16d7c3e36b5731a01294e4beae667f8`
- `Media/blurpage2.tga` ← `Oasis/Media/blurpage2.tga` — `b19c8a398f0c2968db89d9ea19f4ea279a8b3afe36c90f7fe0f59379e117e40a`
- `Media/chatbg.tga` ← `Oasis/Media/chatbg.tga` — `300764adb31bd96b54bdb58d46a8f8fba412ec00ec331d5b9d99189299e32b33`
- `Media/corner_arc.tga` ← `Oasis/Media/corner_arc.tga` — `281bc434cb5ef59569a5fab922bccf9baffca7fb40663cb7152cebc3e628723e`
- `Media/dash_bg.tga` ← `Oasis/Media/dash_bg.tga` — `45c0c7622d6c5f011c112d2eefec21661e79fb8f2137035d5ce0603852df81d5`
- `Media/diamond.tga` ← `Oasis/Media/diamond.tga` — `e4f85f2bef16766a02e26ae743d351cf1f16c40f1fdb677d95b165f2d0fb41fa`
- `Media/digits/d0.tga` ← `Oasis/Media/digits/d0.tga` — `206cf3b64467198c399253cc2fc2c6abb744adf611a85a071760b55de67397f6`
- `Media/digits/d1.tga` ← `Oasis/Media/digits/d1.tga` — `65e7406e661b51c851a9da25ebec177db15a2c36e88ea9206764f848860d6890`
- `Media/digits/d2.tga` ← `Oasis/Media/digits/d2.tga` — `e6403631ea9c2b35deb152e1932393628e0d56075fd7c55fb683463b1dfc49e4`
- `Media/digits/d3.tga` ← `Oasis/Media/digits/d3.tga` — `f6415f55a533e31ad0ab8acfd08cdd143b4d39da56d713cd779f65e821e88194`
- `Media/digits/d4.tga` ← `Oasis/Media/digits/d4.tga` — `f7bc7f6bb56f49779f1ebace07f6e0684302023b43d2008f93258b99e65bf2dc`
- `Media/digits/d5.tga` ← `Oasis/Media/digits/d5.tga` — `19a9648113a0e3a7a54e7588a5ce8fc9e6acd601e865e04f9933babb82e3d693`
- `Media/digits/d6.tga` ← `Oasis/Media/digits/d6.tga` — `ce279ba89e5147cb27ba1befcf5b446bca58bde3cce7c2645688ad2ad3272976`
- `Media/digits/d7.tga` ← `Oasis/Media/digits/d7.tga` — `506f46b23edb09e746532d9191a5cd8c0ad25779a2310bae5fd0a5c4ad6255fb`
- `Media/digits/d8.tga` ← `Oasis/Media/digits/d8.tga` — `b2ae613bba392edf82a82ea1b764692311243e4ebb8cf29f57bf42c40c071939`
- `Media/digits/d9.tga` ← `Oasis/Media/digits/d9.tga` — `f70216685f96e1c49b335f5c464ee984534436d09569f0d7cacbc7757b88be7b`
- `Media/dot.tga` ← `Oasis/Media/dot.tga` — `dafab8c85afa4720b9b3bd8fbe4f4cc06c520820f8856a82669a891eecb99e98`
- `Media/dotgrid.tga` ← `Oasis/Media/dotgrid.tga` — `10006ca118b19af95a88e27efebc0cda15118a8ca9558c165e7c3850cacbcc1c`
- `Media/dots.tga` ← `Oasis/Media/dots.tga` — `3eb3b522b619ec731dec170c5718fa22761f722c58a80c53904079e0afae56eb`
- `Media/ember.tga` ← `Oasis/Media/ember.tga` — `6021674c4325dacf67d7d8c2debfb750d1132a09f94fea609d19650e17a80998`
- `Media/emblems/tier1.tga` ← `Oasis/Media/emblems/tier1.tga` — `148bc5e9f9d12eaca1151fd707d01c1fe184d5b92b05a257fa9fa0d33b18d627`
- `Media/emblems/tier10.tga` ← `Oasis/Media/emblems/tier10.tga` — `89ed1c6d9875f4023866c87ab294ff7c786e61b7b5ad202ef3c357f46d817d10`
- `Media/emblems/tier11.tga` ← `Oasis/Media/emblems/tier11.tga` — `a9f765b610ccb93c47b5d32a82bf6fcaf13ce88443b82c2020cc7bf47b5f2ae2`
- `Media/emblems/tier2.tga` ← `Oasis/Media/emblems/tier2.tga` — `663b99e98585e50b692ffca91ffe4d53804f088ba153fd7a526b848deb21167a`
- `Media/emblems/tier3.tga` ← `Oasis/Media/emblems/tier3.tga` — `10b6407cac2b4cf25ca471633f53b8569bb135bd78be78fcb8780b2130ec03b7`
- `Media/emblems/tier4.tga` ← `Oasis/Media/emblems/tier4.tga` — `aeda957b52b7d88add306371b51e2815fc0e4096c7193fdb6f0bd30a6c54a348`
- `Media/emblems/tier5.tga` ← `Oasis/Media/emblems/tier5.tga` — `47e175c6430c800c8d6c9ad70bf513746a99912b25f1f1033fddb16ae41a4ecd`
- `Media/emblems/tier6.tga` ← `Oasis/Media/emblems/tier6.tga` — `2e6eaa7f605e0b7482e1eb99f6c0099e925835bc6cf196f5fa16b187e018d7b5`
- `Media/emblems/tier7.tga` ← `Oasis/Media/emblems/tier7.tga` — `613ba78136975486d6e6de72880c04530c9652c437c0a1cce9a962832b2f515b`
- `Media/emblems/tier8.tga` ← `Oasis/Media/emblems/tier8.tga` — `8f3c689d0c6ea0c46042d48f5741446f8b0299fd1e984d1327f1f0fd26bc6c73`
- `Media/emblems/tier9.tga` ← `Oasis/Media/emblems/tier9.tga` — `27d344d289b0c1d7b1884026c57d07092c117dcfb71d6dfefb6256b9dc3c4479`
- `Media/frost.tga` ← `Oasis/Media/frost.tga` — `de66d6fcc18c8d7968c4365574e8d83beac385548dc17236059f3fb8a3ce1c6d`
- `Media/fx/comet256.tga` ← `Oasis/Media/fx/comet256.tga` — `0c1327f4b66d3ff1c9c21af05c3ecbcdbcec235eb03f725e0ddb0ea84170e0af`
- `Media/fx/flare128.tga` ← `Oasis/Media/fx/flare128.tga` — `9bc7682f4795f650bfd03ed7b369776b99872c68c888c558bf6cec2461086c11`
- `Media/fx/glow128.tga` ← `Oasis/Media/fx/glow128.tga` — `52aa018faefd3a091585578e5a74d308efce308d5c760bbdc098321c0b902327`
- `Media/fx/mist256.tga` ← `Oasis/Media/fx/mist256.tga` — `c881f75fc882aa30e599eb85105c29d198adb4c603d006676193d22b0a6a866b`
- `Media/fx/smoke128.tga` ← `Oasis/Media/fx/smoke128.tga` — `305978ff4452f4b276e2fb471683ffbfddbb24e715a3a7258c3c538bb7a9b7d4`
- `Media/fx/spark32.tga` ← `Oasis/Media/fx/spark32.tga` — `418ea31e793b23d23ad8fe99d69cf5c2854a343a6ff34d4c6be8cb4a5daac2ef`
- `Media/fx/twinkle_4x4.tga` ← `Oasis/Media/fx/twinkle_4x4.tga` — `41c9ea4a3fc8b4993b98d39b6dcfcfb2fe481f45dbbe8e71ef0701bfc6cd2215`
- `Media/halo_ring.tga` ← `Oasis/Media/halo_ring.tga` — `1964d226d0164c990959b4570c298e50b5eee423a0747d45568912b3b79a56c7`
- `Media/level_ring.tga` ← `Oasis/Media/level_ring.tga` — `c7b7941528969d4259f4881360048af1f224700171e529ad658ea87b307ce995`
- `Media/levels/lvl10.tga` ← `Oasis/Media/levels/lvl10.tga` — `6f40e914c04c8f1b407b59327cf2b51a31e37d42ab5232db88d12de3ccf7bb50`
- `Media/levels/lvl10_s.tga` ← `Oasis/Media/levels/lvl10_s.tga` — `42328fca3473ad930316298da9bfa22c204dabec760522d3c10fda8a0179013e`
- `Media/levels/lvl20.tga` ← `Oasis/Media/levels/lvl20.tga` — `f68e04a747067ba844322707e6febdd3e4106f10ef81789f20b53e8745cfae86`
- `Media/levels/lvl20_s.tga` ← `Oasis/Media/levels/lvl20_s.tga` — `91cad1a040acb32c86e7b659483ebfcaa7300db5a09a3a446489ed8e549adb75`
- `Media/levels/lvl30.tga` ← `Oasis/Media/levels/lvl30.tga` — `9324a0dd35bd1e99b89686d434292631ea5d91358eda465867b582a929ff3f8e`
- `Media/levels/lvl30_s.tga` ← `Oasis/Media/levels/lvl30_s.tga` — `5e5202856754871fdb372055a27e9724edb9cd12884d2ceccf41344bf1091247`
- `Media/levels/lvl40.tga` ← `Oasis/Media/levels/lvl40.tga` — `93f96e12eb9d7905f9449c0db06049857c15c88a66173e6f1095bb5dd86678eb`
- `Media/levels/lvl40_s.tga` ← `Oasis/Media/levels/lvl40_s.tga` — `51debcd49d4fbb6b40c54aa0d278bd92364ac162c93156c86f9fda1d2de9811d`
- `Media/levels/lvl50.tga` ← `Oasis/Media/levels/lvl50.tga` — `1733d5554bcaab97f6a6fafa033b2e1493a1eb766afc9e27ddc074f785cb0029`
- `Media/levels/lvl50_s.tga` ← `Oasis/Media/levels/lvl50_s.tga` — `b919af34513c4e4ef8e57f33517fdc70a5d24735826e4df9d53e8e767a348c09`
- `Media/levels/lvl60.tga` ← `Oasis/Media/levels/lvl60.tga` — `040f80a225862ec7cacf1ba6f6553c22696f60f3944feefb4f41539adbe37d02`
- `Media/levels/lvl60_s.tga` ← `Oasis/Media/levels/lvl60_s.tga` — `24d69e57c03d0c5f6efe393e633ce0b200747c0ab0042a076ed8838240a5ec41`
- `Media/pinarrow.tga` ← `Oasis/Media/pinarrow.tga` — `c9fdd49044bc518c85cf18222a66c9fb2822460749a1f0b17a6e40399b7ad49e`
- `Media/pindisc.tga` ← `Oasis/Media/pindisc.tga` — `ed505da35d614e8ed121bd2c21fc78b974c811fc258f9cbd8c11e2a9056278b8`
- `Media/pinglow.tga` ← `Oasis/Media/pinglow.tga` — `cd15fb2d0220d2dc6ec5f6961d66ac2ebd41902ee21a4e21d81edc16b45f25bb`
- `Media/pinring.tga` ← `Oasis/Media/pinring.tga` — `5d0658ac77141f0fbd6e38df763f13bdfa68b69fe89b8da87e88941283bf9fbf`
- `Media/race_bg.tga` ← `Oasis/Media/race_bg.tga` — `711bf392b8c00ab7fb53206b32d346c9df2b2e536ce8fc4b0c63a2d15672e126`
- `Media/radar.tga` ← `Oasis/Media/radar.tga` — `b9dbc4328de9df503a34c8e491f8daa7d8447e8e1dc16a25ef425ce2495914a7`
- `Media/rank/frame10.tga` ← `Oasis/Media/rank/frame10.tga` — `4b284707a17240d29e8a22784df9f960a43dccc1d5a0b3b16b66781ba1d97ece`
- `Media/rank/frame100.tga` ← `Oasis/Media/rank/frame100.tga` — `9fa2f4bf4be99c88108ec44218f9666bc5d6bbf1b9cd47df4274139d4180b8cd`
- `Media/rank/frame100_s.tga` ← `Oasis/Media/rank/frame100_s.tga` — `65f3bc732d5bbff580ede644f3afde5ec5a482adb06de35d4e4fd9a9a94e336a`
- `Media/rank/frame10_s.tga` ← `Oasis/Media/rank/frame10_s.tga` — `d24f1418e75989e246003157b2d5e987f7d6666ed4b08ce98dfcb7caf5061dd6`
- `Media/rank/frame15.tga` ← `Oasis/Media/rank/frame15.tga` — `55e2f17a85ed18ba6e3582c8c02f2b3cb2b56f9009619afec2992c6b75587204`
- `Media/rank/frame15_s.tga` ← `Oasis/Media/rank/frame15_s.tga` — `3af66812fb1a32c48359a412bfb908f77b43e7aede4bed5ea0999e5f5d5f57e8`
- `Media/rank/frame20.tga` ← `Oasis/Media/rank/frame20.tga` — `fb57b4299335aef3f6e4a19d91a324817232ddc28190a193df29c452d6ed8ddf`
- `Media/rank/frame20_s.tga` ← `Oasis/Media/rank/frame20_s.tga` — `85abdd7c83b49708aef0e84ed71880b0b134e0a1bf29163394dcefdcee591e28`
- `Media/rank/frame25.tga` ← `Oasis/Media/rank/frame25.tga` — `86ab600ecf8b3f55645879131f33083218309d9741dc71568b98bd01424eb1ef`
- `Media/rank/frame25_s.tga` ← `Oasis/Media/rank/frame25_s.tga` — `794c0ed83f3d9b734d8703655f8706beb0d6bfa9dd353ae48b1c7efee2799d63`
- `Media/rank/frame30.tga` ← `Oasis/Media/rank/frame30.tga` — `f7a03599db7cdc40635097c44bed6eef2cc78d9260188037428f8818af093a7c`
- `Media/rank/frame30_s.tga` ← `Oasis/Media/rank/frame30_s.tga` — `16b6299d1cedda64375f6ab29c549ee3af31da0a3e9b07aeb75c69260d23e918`
- `Media/rank/frame35.tga` ← `Oasis/Media/rank/frame35.tga` — `a879c649068ab0d96e7723efa85817b2cd00e5415a5405c2bdaa62cf24ccfdae`
- `Media/rank/frame35_s.tga` ← `Oasis/Media/rank/frame35_s.tga` — `f9d02f850a972331934a008ebed24d503bf170703d761e80aa4e6a87ba7517a0`
- `Media/rank/frame40.tga` ← `Oasis/Media/rank/frame40.tga` — `be85013d9174efd19d5aae429c079706c6bfc3e612342aafe61ec9b26f025d93`
- `Media/rank/frame40_s.tga` ← `Oasis/Media/rank/frame40_s.tga` — `c260d6aadfad2810a54786c64595996d5b40018e29c32b0c41e3ff8e71a7e538`
- `Media/rank/frame45.tga` ← `Oasis/Media/rank/frame45.tga` — `5a9f81afc0dd640f974944ac1c230175f90aebf5e61c63f1f9bb97b861c0ad37`
- `Media/rank/frame45_s.tga` ← `Oasis/Media/rank/frame45_s.tga` — `cfc6f199408213b973766c8f0ff4f3c76ed75f77c50a04243ec79bdfecb2c022`
- `Media/rank/frame5.tga` ← `Oasis/Media/rank/frame5.tga` — `c1d762c9d41bd5f2e1fcb1ec9ae49697d83dee8b51de151cf2700a79baefba19`
- `Media/rank/frame50.tga` ← `Oasis/Media/rank/frame50.tga` — `2e3ac8746b9ecb2f1259660d3412a7eea11cab43e2f4713ed59c4388db00818d`
- `Media/rank/frame50_s.tga` ← `Oasis/Media/rank/frame50_s.tga` — `b1cb8b2928fdb544669c46d62cf06b9ac287934da49c15538c274dc495ab1886`
- `Media/rank/frame55.tga` ← `Oasis/Media/rank/frame55.tga` — `284e5c40ce0838a84e376b30fd320708faaf8a3234f297d95e8d175b523f4946`
- `Media/rank/frame55_s.tga` ← `Oasis/Media/rank/frame55_s.tga` — `43f857557f3336a2ecd150e5f4ffa965049db297a7b1a845f3208e8445d02c28`
- `Media/rank/frame5_s.tga` ← `Oasis/Media/rank/frame5_s.tga` — `f993ff53fd62c43c0cdbd6d1591c4012b1dde2393c6dd9a3682237dccf06fb14`
- `Media/rank/frame60.tga` ← `Oasis/Media/rank/frame60.tga` — `7baf46d4c8463e344a7d7f8d5a9ede02bad35127b9b8a412d98500bed06bdd73`
- `Media/rank/frame60_s.tga` ← `Oasis/Media/rank/frame60_s.tga` — `e0beefbe9752f37699e3a1695961d30429589dced9616c2d19045da6cf42b609`
- `Media/rank/frame65.tga` ← `Oasis/Media/rank/frame65.tga` — `4a323aa68785d4d8736c4afeb55ec354a9a2878b340f3e51121cd0900217cf28`
- `Media/rank/frame65_s.tga` ← `Oasis/Media/rank/frame65_s.tga` — `7c27777a75ba06cb40b52b2550180f8ec8bd6ade8deb34a433b9900bf6d5104b`
- `Media/rank/frame70.tga` ← `Oasis/Media/rank/frame70.tga` — `73074a172cfa3882114d7e26079820ba2070bd29a45703dc932fcedb8a681b11`
- `Media/rank/frame70_s.tga` ← `Oasis/Media/rank/frame70_s.tga` — `167611b120819d02871b0782778bece2fa63b7911e538e3da62ee50d0d44cd89`
- `Media/rank/frame75.tga` ← `Oasis/Media/rank/frame75.tga` — `e35f99ea12a36d019f7426e699dd4cc330ec248ff61f47d765e9e807185e2254`
- `Media/rank/frame75_s.tga` ← `Oasis/Media/rank/frame75_s.tga` — `1041cb826b7328fb9ac07c919b84ec83f3487c0dfe107d47181eddfdf5909885`
- `Media/rank/frame80.tga` ← `Oasis/Media/rank/frame80.tga` — `11349ded03ece0c147418d05145372e0da3eef70242f6655b8d792bf7c90412d`
- `Media/rank/frame80_s.tga` ← `Oasis/Media/rank/frame80_s.tga` — `64e0de8646f47f8aa01e665100a974971a096198647f17a6abe17d8ac71850bd`
- `Media/rank/frame85.tga` ← `Oasis/Media/rank/frame85.tga` — `6b6618db089e32696db22300c96e2a74c1de2f65f124ed5281883a0f583c8b0d`
- `Media/rank/frame85_s.tga` ← `Oasis/Media/rank/frame85_s.tga` — `b6ff2f57bd86ff68faff23d4c595293f2932d1293f8980d744f3bd2c9fb24507`
- `Media/rank/frame90.tga` ← `Oasis/Media/rank/frame90.tga` — `c9949abe4fbc56762f0fb171b9310f2ab9de37ee882cb233da653b70d67914b5`
- `Media/rank/frame90_s.tga` ← `Oasis/Media/rank/frame90_s.tga` — `3cb1c622c64fa7580f952623155aa917ae44cc6a994b33a30e787d9731eff30e`
- `Media/rank/frame95.tga` ← `Oasis/Media/rank/frame95.tga` — `08dc598d63b5f50604d1c7bc5f6dd6b083363d81ffc6ae7dfb93e3aec7d6de1f`
- `Media/rank/frame95_s.tga` ← `Oasis/Media/rank/frame95_s.tga` — `e3041bdb183dc7c59a0760bc04a80173be31b63e1aa71a6107a96326d8faa607`
- `Media/ring.tga` ← `Oasis/Media/ring.tga` — `1a5135182ea7e41f7d3b9af3a8751cd7d5a64cd729c354d42fc807d4a2ee29d9`
- `Media/ring_a.tga` ← `Oasis/Media/ring_a.tga` — `d0d69348f17c84d9d968e91d08bb4be8971bbe0dc4797a9907c842fb5481d609`
- `Media/ring_b.tga` ← `Oasis/Media/ring_b.tga` — `c3b3f8a6dd4f9bb85a1cf20ce5943ecadecceabedff5664324d26d64ef5c78e0`
- `Media/ring_c.tga` ← `Oasis/Media/ring_c.tga` — `86979958f0f82ee1b60f29c59c01ffdffada358ed2aea82514bff8359faa88c6`
- `Media/shine.tga` ← `Oasis/Media/shine.tga` — `03e660e878fd3a2d5d330738dacb24946623caf37340b01618deac89768a5701`
- `Media/skins/arc_corner.tga` ← `Oasis/Media/skins/arc_corner.tga` — `555f5effebb2b47d8dea92ef0693ba4b87d47275aa49c79d14162fd7b4b775fb`
- `Media/skins/card_mask.tga` ← `Oasis/Media/skins/card_mask.tga` — `9d2eac1aeb26e49ace4525bf95029dd357187d47bed20b0a4cb49a1a94d8cabb`
- `Media/skins/chamfer_edge.tga` ← `Oasis/Media/skins/chamfer_edge.tga` — `1426584f1a71e3a9e031098861201fc09452ef7ab94a2f6d3d9c8562513c874f`
- `Media/skins/chamfer_fill.tga` ← `Oasis/Media/skins/chamfer_fill.tga` — `b34a16ab930c07f98a190ce1fd7696e794086817af5e5a4fc537082c52b09ca1`
- `Media/skins/chamfer_line.tga` ← `Oasis/Media/skins/chamfer_line.tga` — `97d1fda3250732ba7e68018680221306bd0070a50eab8714edf7fa66519979f5`
- `Media/skins/glow_corner.tga` ← `Oasis/Media/skins/glow_corner.tga` — `568779cfa13d179d83ef3eb28bc6b90dbc01c105b06eae0d0978bb9834f5a7f4`
- `Media/skins/heart_line.tga` ← `Oasis/Media/skins/heart_line.tga` — `d6258ff90c4257612b02c142ef1dbc4979b11b567730ad2a448f13d518695833`
- `Media/skins/mask_bevel_bl.tga` ← `Oasis/Media/skins/mask_bevel_bl.tga` — `90b533e86b469ca1b23134b690eb9c847208aee7700f3c83e864b7d5998e7622`
- `Media/skins/mask_bevel_br.tga` ← `Oasis/Media/skins/mask_bevel_br.tga` — `26dd6904a5d3b8ebd4bc5621eee167f0eb146c6f281b5eacf2f91b4fd4d2b50a`
- `Media/skins/mask_bevel_tl.tga` ← `Oasis/Media/skins/mask_bevel_tl.tga` — `82494003622f0f9c6a3bc755388f16e1f6e025151f2e416bec87089806a661c8`
- `Media/skins/mask_bevel_tr.tga` ← `Oasis/Media/skins/mask_bevel_tr.tga` — `cff6f4cc3ee27fa8c978f74a3aa5b4782980bfcc8d664918d44cceb219dd77cb`
- `Media/skins/mask_bl.tga` ← `Oasis/Media/skins/mask_bl.tga` — `29159cc2b79c401089f482707ec4b8b832f4d5bfff2dc4915be9bb2d8c91a6f4`
- `Media/skins/mask_br.tga` ← `Oasis/Media/skins/mask_br.tga` — `723985a43843dfc7d99446518dad23ff85b4689359a909003adfb768ad753430`
- `Media/skins/mask_none.tga` ← `Oasis/Media/skins/mask_none.tga` — `adfb2b084f6a06fd9bcfe875fc247493c5dd60f31609e47d01ed35971694df5c`
- `Media/skins/mask_tl.tga` ← `Oasis/Media/skins/mask_tl.tga` — `e4c84fb4f4457823ae38700395613c05e61f15df6883060e842a28e172ef6d72`
- `Media/skins/mask_tr.tga` ← `Oasis/Media/skins/mask_tr.tga` — `61bed1b08d306b3cff1e9624fe0883cc923918dc63d612f47fde0159c9a682e6`
- `Media/skins/metal_corner.tga` ← `Oasis/Media/skins/metal_corner.tga` — `4c26e30ae446f88f0a855d623fab6931cf280b1c8db4a4efa893f70fdd82871b`
- `Media/skins/metal_edge.tga` ← `Oasis/Media/skins/metal_edge.tga` — `e0b3e2c59365b24385cad1841388fca91d7b5b344c9c9a5946ebe023513fe5bb`
- `Media/skins/round_edge.tga` ← `Oasis/Media/skins/round_edge.tga` — `5ef41d11f5972165327a0dc31855aa4d301b85b4a5e6db9a8d7a427e97b50e34`
- `Media/skins/round_fill.tga` ← `Oasis/Media/skins/round_fill.tga` — `e4c84fb4f4457823ae38700395613c05e61f15df6883060e842a28e172ef6d72`
- `Media/skins/round_line.tga` ← `Oasis/Media/skins/round_line.tga` — `177d1e7d2c43003951e213ac78121e97b0c5eafdb46359fa3d5f3974b7d5b51f`
- `Media/softglow.tga` ← `Oasis/Media/softglow.tga` — `a5c522979026a5d134ec12752ced7404fb00884a357a1d6343878b3bf4bea0ba`
- `Media/stripes.tga` ← `Oasis/Media/stripes.tga` — `cfaa02aad11d132e9467c76b466b5c06a5cd7d4c5fe606c87338ce342f16d0d5`
- `Media/sweep.tga` ← `Oasis/Media/sweep.tga` — `6d8291781dab5acad91eb7c9ea58a21587c2d70aa3a6afcc9b0644b396ec9ed9`
- `Media/themes/classic.tga` ← `Oasis/Media/themes/classic.tga` — `065850fedde0639760e9b6d18236d92f5b28b8fee7528b5cf4d96fbafeaba7e0`
- `Media/themes/fantasy.tga` ← `Oasis/Media/themes/fantasy.tga` — `e3e1d3db6b7a6f615a75ee4da153e4d7857de0f210754aacf3488facc14f2720`
- `Media/themes/future.tga` ← `Oasis/Media/themes/future.tga` — `01aed5b16e99db252b7adb1c638d26b8f0c3a81c706e3c00c3f55f121e8aad27`
- `Media/themes/kawaii.tga` ← `Oasis/Media/themes/kawaii.tga` — `27385829263f28537d64e3bad916d81ae639ad5184be490ab2b7706dce95a4fa`
- `Media/themes/modern.tga` ← `Oasis/Media/themes/modern.tga` — `e2e3cc1f6338f916e7dd7b5c4cfbe80e5b14987a7f205b67cc30cdfbe2f4c8bd`
- `Media/themes/standard.tga` ← `Oasis/Media/themes/standard.tga` — `a566d3da2c4ac2806494d879979a3cbdf3650969b4aa9d9235ca8f0c0c09f56c`
- `Media/themes/standard_side.tga` ← `Oasis/Media/themes/standard_side.tga` — `7249af4ffbd5799dc0f11aba6b0e41b519341a4d46d2b4e6e91514de10fdc082`
- `Media/vignette.tga` ← `Oasis/Media/vignette.tga` — `b66824d9e00a902d886b421a2ff50738abf7e727fdc58dc880a4c6cded8aa944`
- `Media/vignette_w.tga` ← `Oasis/Media/vignette_w.tga` — `f3acaf08da6e4e1a3d081286cf417b62ee7fdf751427cea2db4f71ccc9fdef31`


Upgrade Broker 0.1.15 (Copyright (c) 2026 muffe, MIT). See Libs/LICENSE-UPGRADEBROKER.txt. CheapUpgrades.lua adapts the variant link fields and the time-sliced replicate and delayed item loading approach from Scanner.lua. The VPS Hub interface, PIF scoring and legacy guild protocol remain in use.
