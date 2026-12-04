# VPS Hub 2.0.0

Independent fork of the public OASIS 0.6.715 family by Oasis Addons for World of
Warcraft Forever 1.60.1 (interface 16001). VPS Hub is distributed under GPL-2.0
with separate notices for third-party assets.

Extract the VPSHub folder into Interface/AddOns and enable VPS Hub in the add-on list.
Groups & Raids, Trade and Convenience are bundled. Control individual modules
under Settings > Modules & sidebar. Use /vps, /vpshub, or the minimap button.
When upgrading from the four-folder edition, move the old VPSHub_GroupsRaids,
VPSHub_Trade and VPSHub_Convenience folders outside Interface/AddOns.

The fork uses VPSHubV2DB. Install the alpha as a clean copy if upgrading from
the former VPS Hub, since the folder name is shared. Keep a backup of that
version and its SavedVariables before replacing its installed files. OASIS uses
separate folder names, SavedVariables, slash commands and guild sync prefixes.
Installing two add-ons that hook the same game UI can still be tested in game.

See CREDITS.txt, THIRD_PARTY_NOTICES.md, LICENSE and CHANGES.md.

## Release license audit

VPS Hub is an independent GPL-2.0 fork of OASIS maintained by Messihas and
Momon. UPSTREAM-PERMISSION.md records the developer's permission and
confirmation that their release textures are the editable source.
THIRD_PARTY_NOTICES.md and SOURCE-AUDIT.md track the separate pending
data provenance checks. Two raster maps remain excluded pending
confirmation of their rights chain.

## Datos históricos de RaidTools / RaidTools historical data

Cierra el juego y copia `WTF/Account/<cuenta>/SavedVariables/VPSHub.lua` antes de actualizar. Tras iniciar beta.21 y cerrar el juego, la tabla `VPSHubV2DB.retiredRaid` contiene los datos archivados. Conserva una copia completa del archivo como exportación. Si quieres liberar memoria, y ya verificaste la copia, puedes retirar exclusivamente la entrada `retiredRaid` de la tabla VPSHubV2DB con el cliente cerrado. La beta no importa los datos en VPS Raid.

Quit WoW and back up `WTF/Account/<account>/SavedVariables/VPSHub.lua` before updating. After running beta.21 and closing WoW, keep a copy of the complete file to export the archived `VPSHubV2DB.retiredRaid` table. Once the backup is verified, removing only the `retiredRaid` entry while WoW is closed frees its memory at the next login. This beta does not import it into VPS Raid.
