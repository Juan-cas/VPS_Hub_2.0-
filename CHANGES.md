## 2.4.0-beta.24

- Advisory sync ACKs no longer pin a responder. Cancel duplicate replies only for matching requests.
- Upgrade notifications open For Me with filters cleared. Inventory offers expire after two days and are renewed periodically.

## 2.4.0-beta.23

- Añade un interruptor para mostrar emojis en el chat del juego, independiente de las sugerencias.
- Adds a game chat emoji display toggle, independent of autocomplete.

## 2.4.0-beta.22

### Español

- Corrige el error de Rank al leer tareas semanales guardadas con índices de versiones anteriores.
- Migra las tareas a identificadores estables y conserva las completadas, las recompensas y las estadísticas. La inscripción a eventos retirada se sustituye por entregar 10 misiones.
- Registra los últimos fallos del planificador con fase, mensaje, ubicación, traza cuando esté disponible y número de repeticiones. Consulta el historial con `/vps workerrors`.

### English

- Fixes a Rank evaluation error caused by weekly tasks saved with indices from older versions.
- Migrates tasks to stable IDs and preserves completed goals, rewards and statistics. The retired event signup goal is replaced with turning in 10 quests.
- Records recent scheduler errors with phase, message, location, repeat count and a stack trace where available. View the history with `/vps workerrors`.

## 2.4.0-beta.21

### Español

- Separa las herramientas de organización de bandas, preparación y reparto de botín de VPS Hub.
- Conserva el descubrimiento de botín propio que alimenta el Diario de mazmorras, el buscador de objetos y las insignias.
- Conserva el control de XP doble en Administración y mueve las clasificaciones de combate a Mazmorras y grupos.
- Archiva los datos históricos de RaidTools fuera del Store activo y admite lotes mixtos de clientes antiguos.

### English

- Removes raid organization, preparation and loot distribution tools from VPS Hub.
- Preserves personal loot discovery for the Dungeon Journal, item search and badges.
- Retains Double XP controls in Administration and moves combat rankings to Dungeons & Groups.
- Archives old RaidTools data outside the active Store and supports mixed batches from legacy clients.

# VPS Hub 2.4.0-beta.9 · cambios VPS (navegación, guía, interfaz y rendimiento)

## Navegación
- El lateral se organiza en 7 áreas por actividad (patrón de 3 niveles: área → pestañas arriba → vistas): Inicio, Mi personaje, Mazmorras y grupos, Banda, Hermandad, Profesiones, Ayuda y ajustes. Todas usan el mecanismo de secciones existente; ninguna página se movió ni se borró, los enlaces y avisos siguen funcionando.
- Inicio abre primero el Tablón, con el Panel como segunda pestaña (sin hermandad abre el Panel).
- Mejoras baratas pasa a Mi personaje; Mazmorras, Buscar grupo y Mi grupo se unen a Misiones juntos y Objetos de misión. Desaparece "Más usados"; Favoritos queda tras Inicio.
- Páginas ocultas (siguen registradas para no romper enlaces; caen al inicio): Reclutamiento y reino, Fogata, Libro de jugadores, Crónica, Insignias, Guías y utilidades, Addons recomendados. Se quita la vista "Near you" de Misiones juntos.
- La Consola pasa a Ayudas de juego.

## Nuevas páginas
- Guía (entrada propia en el lateral): guía de uso en español basada en la guía de Messihas, con tarjetas por área y botón "Abrir".
- Módulos (Ayuda y ajustes): cada jugador muestra u oculta páginas como con Notificaciones; reutiliza la pestaña "Sidebar" existente (Discover). Apagar todas las páginas de un módulo evita cargarlo tras /reload.
- Interfaz (Ayuda y ajustes): escala global 40–115 % (por debajo del mínimo de WoW), escala por elemento (barras, marcos, minimapa, chat, bolsas…), presets VPS y exportar/importar en texto. La escala global se aplica al soltar el deslizador (o con rueda / botones de 1 %); en combate se aplica al salir.

## Rendimiento
- Ya no se cargan Scout (Recruiting & realm), Campfire ni Utilities. Las referencias externas ya estaban protegidas (ns.Scout / ns.Camp).
- Sin el recorrido de la ventana cada 2 s para el sonido de clic: K.Button pone su sonido al crearse y el resto se cubre con un único recorrido tras cambiar o refrescar página (ns.SoundifySoon).
- Lista de hermandad: cada 20 s con el hub abierto y cada 60 s con el hub cerrado.

# VPS Hub 2.4.0-beta.9

- Eventos aparece en el lateral izquierdo justo debajo de Tablón de anuncios.
- Events now appears directly below Notice board in the sidebar.
- Reuse stable exact item-name results and the active locale name table.
- Reuse validated guild reply routing and short-lived send formatting storage.
- Keep the twelve worst frames with timing, activity and heap markers.

# VPS Hub 2.4.0-beta.8

- Exact duplicate records avoid re-encoding after the existing validation. Separate measurements for merge and its listeners.
- Related profile requests share a recent encoded snapshot. Milestone caches ignore profile changes unrelated to milestones.
- Capture samples include Lua heap, receive traffic, native item loading and frame boundary timing.
- Optional /vps lowperf on for smaller secondary work slices.

# VPS Hub 2.4.0-beta.7

- GearMatch scores background offers and builds share records over multiple turns.
- Quest item sharing slices exact-name searches and spare-item preparation.
- Requested profile replies are staged. Milestone winners reuse a short-lived cache.
- Added bounded sync-session telemetry and slow frame history.

# VPS Hub 2.4.0-beta.6

- Milestone titles select the leader without sorting the full standings. Guild title scans yield between records.
- Quest item notices index offers once and skip unused farmer matching.
- Scheduler profiling separates queue overhead and named jobs. Blizzard probes are manual. Alt login uses profession data directly.

# VPS Hub 2.4.0-beta.5

- Rank evaluates only the titles that award XP, and calculates them over multiple scheduler turns.
- Badge counters update immediately and tier evaluation is coalesced by affected statistic.
- Quest item sharing and help notices yield between batches.
- Expanded revision diagnostics and named timers.

# VPS Hub 2.4.0-beta.4

Incremental guild snapshots, shared roster lookups and expanded performance diagnostics.

# VPS Hub 2.4.0-beta.3

Removed guild position tracking and gathering map remnants. Campfire and waypoint updates run only while needed. Roster consumers refresh on changes and rank migrations reuse one statistics snapshot.

# VPS Hub 2.4.0-beta.2 (2026-12-02)

Verified sync sessions, queue failure propagation and send-time officer checks in Comm.lua. Version bump in Core.lua and VPSHub.toc.

# VPS Hub 2.4.0-beta.1 (2026-12-02)

Bounded communication queues, incremental sync and digest, recipe caching and profiling. Modified Comm.lua, Core.lua, SyncRules.lua, Modules/Trade/Crafting/Crafting.lua and VPSHub.toc.

## 2.3.3

- ES: Ayudas de juego tiene acceso lateral. Los ajustes generales muestran menos categorias y recuperan los modulos y secciones por defecto. Los permisos de hermandad se conservan.
- EN: Gameplay helpers has a sidebar shortcut. Settings has fewer categories and restores default modules and sections. Guild permissions are preserved.

## 2.3.2

- ES: Secciones disponibles al entrar sin selector inicial. Tablon y Administrador en el lateral. El acceso al chat abre el chat de WoW.
- EN: Open the full navigation without a section picker. Notice Board and Administrator have sidebar shortcuts. Guild chat opens in WoW.

## 2.3.0

- ES: Yo, Hermandad, Jugar juntos, Grupos y bandas y Comercio abren sus paginas en pestanas superiores.
- EN: Personal, guild, play, group and raid, and trade pages now open through top-level tabs.

## 2.2.1

- ES: Actualizar sugerencias puede recuperar el escaneo disponible. Si falta alguna variante y no hay un escaneo válido, se muestran las ofertas recuperadas como parciales.
- EN: Update suggestions can recover cached scan results. If some variants remain unresolved and there is no valid snapshot, recovered offers are shown as partial results.

## 2.2.0 — Mejoras baratas / Cheap Upgrades

### Español

- El escaneo conserva los sufijos y bonificaciones de cada variante junto a su precio de compra.
- Se procesan las subastas y la valoración en tandas. Los datos pendientes se reintentan con un tiempo máximo de espera.
- PIF sigue valorando el equipo. Ahora se pueden consultar alternativas por ranura, configurar la mejora mínima y buscar equipo para próximos niveles.
- Se distinguen las ofertas del último escaneo y las estimaciones compartidas. Un escaneo incompleto conserva la última captura válida.
- Usa `/vps upgradediag` para ver el resumen, o añade un enlace de objeto para comprobar su variante.

### English

- Auction scans keep each suffix and bonus variant with its own buyout price.
- Scan and rating work is spread across frames. Pending item data is retried up to a deadline.
- PIF still scores gear. Slot alternatives, a configurable minimum gain and future-level gear are available.
- Last-scan listings and guild estimates are labeled separately. An incomplete scan keeps the previous valid snapshot.
- Use `/vps upgradediag` for the summary, or append an item link to inspect its variant.

# 2.0.0

- Restored optional Forever Dungeon Journal quest start/turn-in coordinates and localized pickup text. Renamed dungeon group creation buttons.

- Constrained button captions, moved page subtitles below headings, spaced dungeon signup controls, and translated missing Spanish settings categories and keybinding labels.

- Recorded the original OASIS graphical asset permission and replaced the remaining legacy toast branding with the VPS emblem.

- Added a fixed Discord invite button to the Hub header.

- Restored per-specialization leveling guides in My Talents. The next recommended rank is highlighted and updates as points are spent.

- Localized bank log actions and generated bank tab names. Reviewed page titles, subtitles and labels in the main and companion add-ons.
- Increased the size and contrast of the first-run tour and interest picker. Replaced embedded German text with localized overlays.

- Removed Reputation Planner, limited interface languages to English and Spanish, and localized Chronicle and navigation labels.

2026-11-30. Fork of the four public OASIS 0.6.715 components.

- Rebranded to VPS Hub and bundled the four interoperating add-ons.
- Isolated the fork's Lua globals, Lua/XML bindings, guild add-on messages and
  saved data. The optional LayerSwap and Forever Layer Hop integrations retain
  their public protocols.
- Removed Legacy, Collections, Guild Life, Guildotchi and Deathroll from the
  installed feature set. Retained My Journey, which is the separate personal
  timeline. Removed the unavailable achievements and Deathroll rewards while
  preserving the guild XP and rank progression.
- Set the MiniBar default to off. The original collapse and always-on options
  remain available.
- Added or updated Spanish labels for core navigation and raid grouping.

Static verification checks Lua 5.1 compilation, XML parsing, TOC entries,
bundled dependencies, release metadata and private communications identifiers.
In-game checks still required: fresh launch and OASIS coexistence, all four
module surfaces and Discover switches, minimap and main branding, MiniBar
settings over /reload, XP and badge awards across guild clients, isolation of
guild synchronization, and Spanish layout.

## 2026-11-30 — License audit

- Compared the bundled addon with OASIS 0.6.715 and dated modified source.
- Preserved upstream author credits and completed MIT and OFL notices.
- Excluded two dungeon map textures with unverified redistribution rights.
- Recorded outstanding editable source and generation inputs.
