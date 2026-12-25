# Memoria del proyecto

Léelo al empezar una sesión: evita volver a explorar el repo. Actualízalo
cuando cambie algo de lo que aquí se dice (breve, sin historia).

## Cómo trabajar
- Flutter: `export PATH=/opt/flutter-sdk/flutter/bin:$PATH` y comandos desde
  `apps/prezhome` (si no está, descargar el stable de
  `storage.googleapis.com/flutter_infra_release` en `/opt/flutter-sdk`). Tras `flutter analyze`/`test`/`pub get`, deshacer cambios
  en `analysis_options.yaml` (`git checkout analysis_options.yaml`).
- Antes de push: `dart format .`, `flutter analyze`, `flutter test`,
  `deno test supabase/functions` y `python3 -m py_compile scripts/*.py`
  (el CI ejecuta todo esto en `ci.yml`, además de `_self_check()` en `scripts/`).
  `apps/prezhome/docs/architecture/dependency-map.md` es generado y NO se
  versiona (está en `.gitignore`); el CI lo genera y lo sube como artefacto.
- Entrega por PR a `main` desde `claude/life-management-apps-ffjpwf`. Al
  fusionar, `deploy.yml` hace `supabase db push`.
- Migraciones que tocan RLS/grants/DROP: el check "Revisión manual requerida"
  de `ai-development.yml` falla a propósito; lo aprueba Tessa.
- Supabase: proyecto `ubrihtnnkbwcbchvvlno`. RLS por `auth_home_id()`.
  `pgcrypto` está en el esquema `extensions`. Última migración: 0112.
- Límite de IA: cupo por hogar, función y mes. Cupos en `plan_quotas`
  (plan free/pro × scan_ticket, recipes, meal_photo, import_link; se cambian
  editando filas), uso en `ai_usage`. Las funciones usan `serveAi` de
  `supabase/functions/_shared/ai_limit.ts`: cobra con
  `consume_ai_credit(hogar, función)` y devuelve el uso
  (`refund_ai_credit`) si la respuesta es un error. `friendlyError` enseña el
  `{error}` de cualquier función. Pro se cobra con RevenueCat
  (`services/pro_purchases.dart`, `pro_screen.dart`, claves por
  `--dart-define=REVENUECAT_IOS_KEY/REVENUECAT_ANDROID_KEY`, permiso `pro`;
  app_user_id = id de Supabase). La función `revenuecat-webhook`
  (`--no-verify-jwt`, secreto `REVENUECAT_WEBHOOK_AUTH`) pone
  `subscriptions.plan` del hogar de quien compra. La pantalla "Tu plan"
  (`plan_usage_screen.dart`) lee `plan_quotas` y `ai_usage` (solo lectura, RLS).
- No ejecutar SQL de prueba largo en producción (se corta a 60 s).

## Preferencias de Tessa (producto y textos)
- Nada que huela a IA: sin destellos/estrellitas, sin decir "IA".
- Textos cortos, sin sobreexplicar ni ejemplos cutres. Siempre mayúscula
  inicial. Nombres en español (p. ej. modos del plan).
- Fotos de producto de Open Food Facts (se ven enteras, `contain` sobre
  blanco), no Unsplash. El usuario puede poner su foto.
- Eliminar pide confirmación ("¿Eliminar…?"); vaciar/quitar en bloque, además,
  deshacer. Los avisos con acción llevan `persist: false`. Háptica en acciones.
- Trabajar con autonomía y entregar en PR; respuestas en español.
- Sin carruseles horizontales de deslizar; priorizar cuadrículas y
  composiciones visuales con las ilustraciones propias (`zona_*`, `onb_*`,
  `miau_*`).

## Mapa del código (`apps/prezhome/lib`)
- Inicio ya no tiene "Hoy toca" (Tessa lo quitó; borrado `smart_reminders`) ni
  FAB flotante redundante (`+` global vive en la barra inferior).
- Navegación: `main_shell.dart` + barra `packages/prez_ui/lib/src/floating_nav_bar.dart`
  con 4 pestañas (`Hoy · Comidas · Compra [Lista | En casa] · Tareas`) + botón
  circular `+` global (`quick_capture_sheet.dart` con gato por contexto, voz y
  accesos a ticket/código/receta). Pestañas en `tabs/` (`compra_tab.dart`;
  borrado `despensa_tab.dart`).
- Diseño: `theme/` (`AppColors`, `AppSection`, `AppTextStyles` Plus Jakarta Sans,
  `AppRadius`, `AppSpacing`, `AppMotion`). Paleta cálida editorial unificada en
  todas las pestañas (`SectionColors` comparte crema/tinta/terracota; sin bandas
  de color por pestaña ni restos visibles de `woodDark`; `+` global de la barra
  inferior en terracota). `WarmTabHeader` oculta la lupa global en Recetas y En
  casa (ya tienen buscador propio). Modo oscuro: `AppColors` son getters
  claro/oscuro según `AppColors.dark`, que fija `main.dart` según
  `theme/theme_preference.dart` (claro por defecto; Claro/Oscuro/Sistema en
  Hogar y ajustes; sin sesión, siempre claro) (no usar `const` con `AppColors`; nada de `Colors.white`
  para superficies: `AppColors.card`). Widgets comunes: `widgets/empty_state.dart`,
  `widgets/list_skeleton.dart`, `widgets/food_image.dart`.
- Estilo Editorial Gastronómico Cálido: porcelana cálida (`cream` `#FAF7F2`),
  tarjetas blancas (`card` `#FFFFFF`) con borde arena (`AppColors.cardEdge`) y
  sombra espresso suave (`AppElevation.level1`); acentos vivos terracota
  (`#D14E28`), salvia (`#4E7A51`) y miel (`#E5A01D`); `AppColors.onTerracotta`
  para contraste crema sobre terracota. `Hoy` muestra cifras en Bento de 2
  columnas y franja compacta de racha sin duplicar el gato; `Recetas` usa
  cuadrícula visual de 2 columnas con foto protagonista. `RecipeImage` usa
  cubos fijos de `cacheWidth` (`thumbCacheWidth` 240 / `gridCacheWidth` 480 /
  `fullCacheWidth` 960), `gaplessPlayback: true` y `recipeHeroFlightShuttle`
  para evitar parpadeos en transiciones `Hero`. `MealPlanScreen` y
  `FoodDiaryScreen` no muestran FAB propio cuando van embebidos (`ComidasTab`),
  usando píldoras inline para no pisar contenido ni duplicar el `+` global.
  Ilustraciones propias (`assets/images/`, `512×512` RGBA): además de
  `miau_*`, `zona_*`, `onb_*`, `vacio_compra`/`vacio_despensa`/`vacio_recetas`,
  se añaden `casa_*` (wifi/contactos/electrodomésticos/notas en `home_info_screen.dart`),
  `ilust_*` (`ticket`, `cuentas`, `plan_semana`, `foto_plato`, `ahorro`,
  `tanda`, `envases`) y `vacio_diario` en estados vacíos, captura y resumen.
- Modo cocina (`cook_mode_screen.dart`): cada tiempo del texto es un
  temporizador (`utils/recipe_steps.dart` `stepTimers`). El sonido va por
  `services/cook_alarm.dart` (avisos programados con id desde 900000, que
  `Reminders` no borra; `SystemSoundType.alert` no suena en móviles) y por
  dónde se iba se guarda 12 h en `services/cook_session.dart`.
  Aspecto en `widgets/cook_look.dart`: un color por tipo de paso
  (`CookColors.scene`), letra Bricolage Grotesque y un solo botón de color,
  que pone el tiempo del paso o avanza. `coc_gato_olla.webp` es el dibujo
  original animado en bucle de 8 s; con menos movimiento, `_fija`.
- El nombre de la mascota no sale en ningún texto ni se muestran iconos
  `auto_awesome`. `MiauCharacter` tiene coreografía por `mood` (aleteos/bote/
  inclinación), saltito con anticipación y efectos ambientales en `CustomPaint`
  (Zz, vapor, confeti geométrico, ondas de pensar, lágrima) más 3 corazones al
  tocar (`interactive:`), respetando `AppMotion.reduceMotionOf` y `float: false`.
  `utils/miau_mood_resolver.dart` decide el humor en la cabecera de `Hoy`
  (`home_tab.dart`), en `CookModeScreen` (cocinando → celebrando al final,
  con `float: false`) y en `onboarding/onboarding_flow.dart`.
- Onboarding (`onboarding/onboarding_flow.dart`, `onboarding_widgets.dart`,
  `models/onboarding_answers.dart`, `services/onboarding_applier.dart`,
  `home_onboarding_screen.dart`): bienvenida visual 2×2 (sin carrusel
  horizontal) con gato sincronizado, selector de país (`countryCode`) y logos
  `SupermarketBadge` en paso 5, gato reactivo en cada paso, transición
  direccional, tarjeta resumen "Así queda tu hogar" en el resultado y gato
  curioso al introducir código en `HomeOnboardingScreen`.
- Ilustraciones (de Tessa, PNG 512 transparentes) en `assets/images/`:
  poses `miau_*` (`MiauMood`),
  `vacio_*` (EmptyState `image:`), `zona_<etiqueta>` (Mi cocina), `onb_*`.
- Offline: `services/offline_repository.dart` (+ `offline_merge.dart`,
  `supabase_remote_sender.dart`, `offline_provider.dart`). Ids locales
  `local-`. Errores permanentes (`PermanentSyncError`) se descartan.
- Compra y "En casa" (Mi cocina): `shopping_list_screen.dart`, `scan_ticket_screen.dart`,
  `services/shopping_checkout.dart` (`setInCart`, `checkoutToPantryWithReceipt`,
  `undoCheckout`, `clearCoveredByTicket`, `RecentCheckoutStore`) y
  `utils/ticket_reconcile.dart`. Tachar en el súper mueve al carrito; "Guardar
  en casa" pasa una vez a despensa con deshacer real (`undoCheckout`); lo que
  ya estaba tachado antes de este flujo (ya sumado entonces) no se vuelve a
  sumar (`LegacyCartStore`),
  conservando gramos/ml y `packSize` (`CountPrefs`); escanear el ticket espera
  la conciliación, evita duplicados incluso parciales, hereda envases y limpia
  en esa lista (solo en sentido ticket → lista) lo cubierto. En `Mi cocina` (`inventory_screen.dart`,
  `utils/kitchen_zones.dart`, `widgets/kitchen/kitchen_zones_grid.dart`):
  cuadrícula 3×2 con `assets/images/zona_*.png`, buscador entre zonas, "Para
  gastar ya", insignia "Abierto" + `Envase`, 1 toque `A nevera`, "Mover de zona"
  y `isLevelTracked` solo en especias/condimentos/hogar en unidades.
  Búsqueda y envases internacionales (`services/product_search_service.dart`,
  `services/plan_shopping.dart`, `widgets/product_search_sheet.dart`):
  `offStoreTag` cubierto en los 12 países de `Supermarket`, búsqueda y parseo
  adaptados al idioma (`product_name_${country.lang}`) con caché por país,
  multipacks (`6 x 125 g` → `750 g`) y medidas imperiales (`oz`, `fl oz`, `lb`,
  `gal`, `qt`, `pt`) en `parsePackageQuantity`, y tamaño de envase tomando los
  catálogos del país (`catalogSearchOrder`).
  `services/plan_shopping.dart` genera la lista desde el plan.
- Bandeja ("Nota" en el `+`): `services/inbox.dart` (tabla `inbox_notes`,
  privada de cada persona, migración 0093), `inbox_screen.dart` (pasar a la
  compra, hacer tarea si hay módulo, "Avisarme…" con `remind_at` que programa
  `Reminders` como tipo `notes`, borrar con Deshacer) y tarjeta "Para
  ordenar" en Hoy. `saveCapture` (en `quick_capture_sheet.dart`) guarda en
  compra, En casa, tareas o bandeja. El `+` global (`main_shell.dart`) abre en
  `Compra` en Hoy/Comida/Lista, `En casa` en En casa y `Tarea` en Casa, destaca
  el atajo contextual y refresca `Hoy`, `Comida` y `Casa` al guardar. En el menú
  del perfil de `Hoy` viven también accesos directos a Gastos y tickets, Tus
  datos y Cuentas compartidas.
- Mantenimiento de la casa: tareas `custom_interval` con `interval_unit`
  'month'/'year' (migración 0094; meses por calendario con `addMonths`).
  `HomeTask.isMaintenance` (mes o más) las saca de "Próximos días" a su
  sección en Tareas con la próxima fecha y sugerencias en rejilla
  (`maintenancePresets` en `utils/task_kinds.dart`: nevera, lavadora,
  filtros, horno, colchón, cortinas, caldera, ITV). Al añadir pregunta si
  toca ya o se hizo hace poco. "Ocultar sugerencias" se guarda en el móvil.
- Según el modo: sin el módulo de cocina en lote (`HomeModule.batchCooking`)
  el plan no ofrece "En lote" (salvo si ya se está en él) ni la tarjeta de
  cocinar todo junto. Tras cocinar, `PostCookSheet` ofrece "Apuntar en mi
  diario" solo si se lleva el diario (`trackCalories`) y la receta tiene
  calorías; la comida sale de `PlanDiary.mealTypeAt` (la más cercana por
  hora). Misma clave que `PlanDiary`, así no se apunta dos veces.
- Iconos de producto: `widgets/product_icons.dart` (palabra clave → nombre de
  icono). Nada de iconos de Microsoft (Tessa no los quiere): solo sus dibujos,
  apuntados en `_own` (`assets/icons/products/`). Lo genérico ("cebollas",
  "leche entera") no busca envase en OFF: pide su foto genérica a la función
  `product-image` (Nano Banana, una por producto para todos los hogares en
  `recipe-images/generic/`; gratis la primera vez si está en `keywords.json`,
  que un test mantiene igual que el mapa; "Generar foto" en la compra crea otra
  y gasta cupo `meal_photo`). El icono queda mientras no hay foto. Sin
  icono propio (gratis la primera vez si está en `keywords.json`), `widgets/drawn_icons.dart` pide un dibujo estilo Miau a la
  función `product-icon` (uno por producto para todos los hogares en
  `recipe-images/icons/`; cupo oculto `product_icon` 30/150 al mes);
  "Usar un dibujo" / "Otro dibujo" en la compra. Con marca u
  otras palabras se busca envase en OFF. Una foto de la persona gana siempre.
- Fotos de recetas: función `recipe-photo` mira primero la caché compartida de
  fotos hechas con IA (`recipe_photo_cache` + bucket `recipe-photos`, mismo
  plato según `recipe-photo/cache_match.ts`), luego Unsplash/Pexels con Gemini
  que mira las fotos. «Crear foto del plato» en el detalle (`generate_ai`, cupo
  `meal_photo`) crea una y la deja en la caché. `RecipePhotoAudit` solo revisa
  fotos de Unsplash/Pexels. Pre-generar platos típicos: Action «Pre-generar
  fotos de platos» (`scripts/recipe_photos/`).
- Fotos: `services/product_photo_resolver.dart` (caché `food_photo_cache` →
  búsqueda OFF), `services/product_search_service.dart` (8/min, caché; las
  búsquedas en segundo plano solo pueden gastar 4 para no bloquear a la persona).
  Las fotos de OFF se comparten entre hogares en `product_photo_shared` (solo
  URLs de OFF; las de galería no salen del hogar; claves `v2|<nombre>`).
  Solo se pone foto sola si el producto es claramente el buscado
  (`productMatchScore`/`confidentProductPhoto`): mejor sin foto que errónea.
  Toda foto de OFF guardada se comprueba leyendo el producto por su código
  de barras (`photoMatches`, `productByCode`) y, si no es ese producto, se
  cambia o se quita. La búsqueda quita resultados sin relación (`rankProducts`).
- Chips: el seleccionado va en `AppColors.wood` con texto en tinta (tema).
- **Lista de la compra y UX móvil**: `shopping_list_screen.dart` virtualizada con `SliverList.builder` (filas `_ShopRow` agrupadas en tarjetas por pasillo con bordes continuos, sin `CollapseOut`/`SpringValue` por fila ni `jsonEncode` en comparaciones); `ShoppingSummaryHeader` compacto en 3 filas (lista + conteo, súper + `Estoy en la tienda`, chips `Ticket` y `Comparar` + iconos de sincronizar/compartir/opciones; `Ticket` siempre visible sin tachar antes y megáfono "Voy al súper" solo con >1 miembro); `"Te toca"` colapsado por defecto en píldora desplegable; filas con píldora compacta de cantidad (`1 ud`) expandible inline a `− / +` al tocarla; barra clara elevada `"Guardar en casa"` (`_checkoutBar` con botón terracota sobre la `FloatingNavBar` oscura) + escáner de ticket. `ApproxPrice` corrige sub-unidades (`dientes` a ~5 g y `lonchas` a ~25 g) y `plan_shopping.dart` normaliza unidades y evita duplicados contra artículos manuales.
- **Hoy sin tirones y Miau limpio**: `StreakCard` mantiene caché en sesión y método `refresh()` con `GlobalKey<StreakCardState>` estable en `HomeTab` (sin recrear `UniqueKey` al cambiar de pestaña). `MiauCharacter` prescinde del pintor de partículas y bucle continuo por fotogramas, manteniendo transición suave entre poses y respuesta táctil al tocar.
- **Hojas de producto y fotos del súper**: Hojas de pulsación larga en `ShoppingListScreen` y `InventoryScreen` con cabecera visual (foto + nombre + zona/pasillo), `SegmentedPill` para conteo y tarjetas directas para fotos (`Del súper`, `Cámara`, `Galería`); `ProductSearchSheet` añade chips filtrables de supermercado y `pickPhotoMode: true` (descarta resultados sin foto o con URL rota como las antiguas de `cdn-consum.` sin `_001` y muestra `Cerrar`). `FoodImage` descarta `isBrokenPhoto`, quita el mini-spinner y evita `LayoutBuilder` redundantes en miniaturas fijas. `QuickCaptureSheet` y `ScanTicketScreen` alineados con CTA terracota editorial.
- **Estilo táctil editorial**: `AppTheme.tactileDecoration`, `TactileButton`, `SegmentedPill` (pista `iconTile` + deslizador elevado `card` usado en todas las sub-pestañas y detalle de receta). Muelles en `AppMotion` (`fluidDefault`/`fluidBouncy`/`miauSpring`) vía `SpringValue`; deslizar con `SwipeAction` (rubber-band). Miau sin animación por fotogramas ni partículas superpuestas.
- Icono de la app: logo de Tessa en `apps/prezhome/assets/brand/app_icon.png`
  (1024, fondo amarillo #F6D57F, de `/mnt/project-files/logo/prezhome-logo.svg`); los de Android/iOS se generan redimensionándolo. Android
  8+ usa icono adaptativo (`mipmap-anydpi-v26`): dibujo recortado sin fondo
  con su diagonal en 72 de 108dp + fondo `#F6D57F`.
- Despensa ("Mi cocina"): `inventory_screen.dart` (zonas en rejilla de 3, sin
  deslizar, como pestañas +
  "Revisar"; filas compactas; une repetidos con `findPantryDuplicates`; repinta
  con `OfflineRepository.changes`; lista partida en Caducado / Esta semana /
  Más adelante / Sin fecha). "Consumido" (deslizar a la derecha, − en el
  último o la hoja con día y cuántos) lo saca y lo apunta en `pantry_log`
  ("Lo que se ha gastado" en el menú ···). `services/pantry_usage.dart`
  descuenta solo los ingredientes de las comidas del plan cuya hora ha pasado
  (una vez por hogar con `meal_plan_entries.pantry_used_at`; no toca básicos,
  especias ni "siempre en casa"; sin medida convertible gasta un envase).
  Foto: `widgets/product_photo_menu.dart`, la misma hoja que la compra.
  `services/shelf_life.dart`
  (`pantryZoneFor`; categorías válidas: Despensa, Nevera, Congelador,
  Especias, Bebidas, Limpieza, Hogar). Zonas en `utils/kitchen_zones.dart`:
  Limpieza y "Higiene y hogar" (category 'Hogar'); lo de casa va ahí aunque
  se guardara como comida.
- Clasificar productos: una sola fuente, `CategoryIcons.categoryFor`
  (`widgets/food_category_icon.dart`, palabras en castellano y catalán; gana
  la que sale antes en el nombre). Los pasillos de la compra
  (`defaultCategoryFor`) y la zona de la despensa salen de ahí.
- Plan de comidas: un solo plan semanal, `meal_plan_screen.dart` (semana con
  flechas; vive en Comidas > Plan; Hoy lleva ahí con `onNavigateToPlan`, no abre
  otra copia; vista Día/Semana con `SegmentedPill`). La pestaña `ComidasTab`
  (`tabs/comidas_tab.dart`) usa `SegmentedPill` + `IndexedStack` perezoso (como
  `CompraTab`) y oculta `Diario` cuando `DashboardPrefs.trackCalories` es
  `false`. Iconos junto a Día/Semana: calendario del mes
  (`month_calendar_screen.dart`, único, con comidas, tareas y cocina en lote;
  se desliza de mes y "Ver en el plan" devuelve el día con `pop<DateTime>`) y
  ajustes (`services/plan_prefs.dart`, en el dispositivo: ocultar
  desayuno/merienda; "Cocino en tanda" = cooking_mode; sin "desayuno de
  siempre", Tessa lo quitó; horas de cada comida, que usa también el diario
  automático; ayuno 12:12/14:10/16:8, ventana que acaba 1 h tras la cena,
  tarjeta en Hoy `widgets/fasting_card.dart`; calendario).
- Calendario: `services/calendar_sync.dart` con `device_calendar_plus`
  (calendarios del móvil, incluido Google, sin OAuth). Al abrir plan/tareas
  borra y recrea sus eventos (descripción "Desde PrezHome") de 7 días:
  comidas a su hora y tareas con hora. En la hoja de tarea sugiere
  "Libre a las…" con el primer hueco libre.
  La pestaña Hoy usa icono de casa, no de calendario.
- Cuestionario (Hogar > Perfil): `profile_wizard_screen.dart`. Primero
  pregunta si lleva calorías (si no, se salta peso y medidas y oculta su
  tarjeta); también cocinas que le gustan y aparatos. Se guarda en
  `profiles.dashboard_prefs` (`cuisines`, `appliances`, `track_calories`):
  el plan solo usa recetas con sus aparatos (`canCook`) y Descubrir manda las
  cocinas. `services/plan_diary.dart` apunta solas en el diario las comidas
  del plan ya pasadas (marca en el dispositivo; lo borrado no vuelve).
- Tareas: `tasks_screen.dart` (anillo de hoy, tarjetas por tipo con icono y
  color de `utils/task_kinds.dart`, próximos días, hechas hoy; nueva tarea en
  `_TaskSheet`, la única hoja para crear y editar: típicas, cuándo, se repite
  (incl. algunos días), quién y "Detalles" con hora, notas y puntos).
  Habitaciones (0124): `tasks.zone` (null = la deduce `utils/task_zones.dart`
  por el nombre; 'all' = toda la casa) y `tasks.steps` (repaso paso a paso).
  «Por habitación» en Casa, `RoomScreen` y `RepasoScreen` en
  `widgets/tasks/rooms.dart`; completar una tarea con pasos abre el repaso.
  Papeles en la Ficha de la casa: `home_info` kind 'document' con
  location/backup/doc_group/valid_until; avisan en Hoy 60 días antes
  (`houseDue`, siempre, sin apartado) y en el móvil (`Reminders._house`).
  Si solo hay una persona no se pregunta quién la hizo. Personas sin cuenta:
  tabla `home_people` (0053, `services/home_people.dart`), se añaden en Hogar
  y cuentan como miembros en Tareas, puntos y estadísticas (sus ids van en
  `assigned_to`/`completed_by`/`task_points.user_id`, ya sin FK a auth.users).
- Plan de comidas (código): `services/meal_planner.dart` (equilibrio por
  grupo legumbre/pescado/huevo/carne y límite de repeticiones),
  `meal_prep_*` (`prepAgenda`: compra, día de cocina con tápers nevera/congelador,
  qué sacar la víspera), `services/plan_prep.dart` (lo comparten plan y mes).
  Raciones por comida editables en "Quién come". Recetas: `recipes_screen.dart`
  (`utils/recipe_browse.dart`, `widgets/recipe_category_chips.dart`, filtros
  combinables `categories` + `onlyReady` "Con lo que tengo" sin carrusel, `Hero`
  por sección y botón `+` junto al buscador cuando va embebida),
  secciones del recetario = colecciones propias del hogar + automáticas
  (`utils/recipe_sections.dart`: ingrediente, temporada, tipo de plato;
  `services/recipe_collections.dart`, tablas `recipe_collections`,
  `recipe_collection_items`, `recipe_sections` con orden/ocultas;
  `widgets/recipe_collections_ui.dart`: «Guardar en…», Organizar, elegir
  recetas; «Planificar con estas» = `MealPlanScreen.planWithFocus`),
  `recipe_detail_screen.dart`, `cook_mode_screen.dart` (paso a paso con
  `CookStep`, varios temporizadores, pantalla encendida, manos libres por voz:
  `services/hands_free.dart` + `utils/cook_voice.dart`), `utils/recipe_steps.dart`.
  Cierre post-cocina: tras `CookModeScreen` o "Ya lo cociné",
  `widgets/post_cook_sheet.dart` (`MiauCharacter` celebrando con `float: false`)
  + `PantryUsage.completeCook`/`undoCompleteCook` (`services/pantry_usage.dart`)
  + `fridgeDishItem` (`widgets/freeze_dish_sheet.dart`) descuentan de En casa y
  reparten sobras entre Nevera (+3 días) y Congelador con `Deshacer`. Si
  descuenta, marca esa receta en el plan (`claimPlannedMeals`, hace 6 días a
  mañana) para que `syncPlan` no la descuente otra vez.
  Tanda: `batch_prep_timeline_screen.dart` ("Lo que necesitas" con los
  ingredientes por raciones, `batchIngredientLines`; cada receta se prepara
  antes de ir a su aparato; acaba con el reparto en tápers del `PrepBatch`).
  El plan de tanda sale del día en que se hizo el plan (`created_at`), no de
  hoy, para que no se mueva; una receta repetida que aguanta en la nevera se
  cocina una sola vez. "Cuánto cocinar" (`PlanPrefs.energy`) se guarda.
  Tápers solos: `services/taper_sync.dart` (como `PlanDiary`) los pone en Mi
  cocina a la hora de comer del día de tanda ("Lentejas (vie 23)", kind dish),
  los pasa a la nevera la víspera a la hora de cenar y los quita al acabar su
  día (`taperMoves`). Se llama al abrir Inicio y Mi cocina.
- Gasto y datos: `stats_screen.dart` ("Tus datos": gráficas de gasto con
  previsión `services/spend_forecast.dart`, compra, despensa, comidas y
  tareas; se abre desde Inicio y Hogar). Datos curiosos y bloques Dinero y
  compra / Cocina y despensa / Casa / Tú: `services/fun_stats.dart`
  (`FunStats.fromRows`, puro y probado; súper del ticket con
  `Supermarket.fromMerchant`), tarjetas en `widgets/stats/fun_sections.dart`
  y gráficos comunes en `widgets/stats/stat_charts.dart`. Una tarjeta sin
  datos no se muestra. `economy_screen.dart` = "Gastos y
  tickets" (siempre visible; puntos solo con Modo Puntos, `showPoints`).
  Escanear ticket: `scan_ticket_screen.dart` (categoría con selector de
  `FoodCategory`, adivinada con `guessTicketCategory`; se guarda su nombre;
  al guardar tacha de la lista lo comprado con `ticketCovers`). El gasto por
  mes va por la fecha del ticket (`purchased_at`, `utils/ticket_date.dart`).
- Peques en el cole (0125 `home_people.school`, `models/kid_school.dart`):
  por peque desde 1 año, en «Peques» (`widgets/kids/kid_school_section.dart`):
  días de comedor (su comida no cuenta en las raciones del plan,
  `KidSchool.mealsAtHome`; al cambiarlos, `services/kid_plan_sync.dart`
  pone las raciones nuevas en las comidas ya planificadas que no se tocaron a
  mano), vacaciones hasta una fecha, almuerzo (días, qué se lleva, rellenos
  que se turnan; entra en `syncFromPlan` con `schoolSnackNeeds`, desde
  mañana) y extraescolares. Bocadillos congelados = Mi cocina > Congelador,
  rol `wrapped`, por nombre (`services/school_sandwiches.dart`): cubren días
  en la compra, no cuentan como comidas resueltas. Hoy (`kidDayLines` en
  `utils/day_brief.dart`): sacar el bocadillo hasta las 10 (marca de día en
  el móvil), almuerzo sin congelados, extraescolar hasta 1 h después;
  avisos del móvil `Reminders.kidReminders` (7:30 y 1 h antes). El plan
  enseña comedor y almuerzo por día; `plan-week` dice los días de comedor.
- Adaptar receta (`services/recipe_adapter.dart`, `widgets/adapt_recipe_sheet.dart`):
  en la ficha (bajo «Tienes X de Y», arriba si falta algo; y en ⋯) se marca
  lo que falta en casa, objetivos (`adaptGoals`) y una nota; la función
  `generate-recipe` con `mode: 'adapt'` (`adapt_prompt.ts`, cupo `recipes`)
  devuelve la receta y `changes`. Se guarda como receta nueva (sin foto si
  `same_look` es false) o cambia la de ahora (pide confirmar).
- Semanas listas (chip del plan y plan vacío): `widgets/plan_theme_sheet.dart`
  elige tema → `plan-week` con `theme` (`plan-week/themes.ts`: cheap, quick,
  protein, veggie, light, no_oven, lunchbox, kids, pantry; «Con lo de casa»
  manda toda la despensa). Equilibrada = sin tema.
- Añadir receta (`add_recipe_chooser.dart`, `add_recipe_screen.dart`): pegar
  enlace de vídeo (TikTok/Instagram —incl. `/share/...` e `instagr.am`— /
  YouTube / webs con JSON-LD `schema.org/Recipe` vía `link_text.dart`
  `fetchLinkPreview` → `import-recipe-link`, conservando la portada real) o
  subir captura/foto (`image_base64`), escribir el nombre, ideas, a mano o
  código. Si se cancela el enlace o el nombre, vuelve atrás.
- Tiendas: id `com.prezhome.app` (Android e iOS; deep link del login
  `com.prezhome.app://login-callback`), iOS solo iPhone, firma Android con
  `android/key.properties`. Política en `docs/privacidad.md`; ficha y pasos en
  `/mnt/project-files/tiendas/`. En iPhone hay "Continuar con Apple".
  Play exige 16 KB: todas las `.so` deben tener LOAD ≥ 0x4000 (comprobar con
  `llvm-readelf -lW` del NDK). `mobile_scanner` 7.x ya lo cumple; la 5.x no.
- Probar en el Pixel de Tessa: `adb` está en
  `%LOCALAPPDATA%/Android/Sdk/platform-tools`; actividad
  `com.prezhome.app/com.example.prezhome.MainActivity`. No hacer pulsaciones
  largas con `input swipe` sobre opciones: Flutter lo cuenta como toque.
  Medir siempre con `--profile` o release: la versión debug instalada da ~1 s
  de parón al arrancar que no existe en profile (comprobado 4/12: primer
  fotograma ~0,2 s, sin fotogramas >40 ms). `svc wifi/data disable` sirve
  para probar sin conexión.
- Borrar cuenta (lo piden las tiendas): "Borrar mi cuenta" al final de Mi
  Hogar → función `delete-account` (sale del hogar, borra el hogar si queda
  vacío y el usuario de Auth).
- Hogar e invitaciones: `household_screen.dart`, `services/home_invites.dart`
  (códigos de 8 caracteres, 7 días, 10 usos; RPC `create_home_invite`,
  `join_home_with_code`, `remove_home_member`, `leave_home`).
- Edge Functions: `supabase/functions/` (validan JWT).
- Catálogos de súper: `scripts/*_sync.py` (con utilidades compartidas en
  `catalog_utils.py`) → `supermarket_products`, cada lunes
  (`.github/workflows/open-prices.yml`). Lidl (`lidl_sync.py`, 5 países) lee
  las fichas del sitemap con código 11/12/60/66; el resto es bazar, packs
  online o tarjetas regalo y no se importa. Precio, categoría, EAN, `unit_price`
  y precio Lidl Plus (`member_price`) salen del `__NUXT_DATA__` de la ficha (zona
  por defecto; si aún no está a la venta, el próximo precio con
  `price_starts_at`); sin precio se conserva el último conocido. El buscador de
  productos enseña "con Lidl Plus" y "desde el…"; el escáner busca por `ean` en
  los catálogos si OFF no conoce el código. Foto: la "small" (380 px) de
  `media.imageMap`. `lidl_off_sync.py` completa Lidl España con productos de
  Open Food Facts (tienda Lidl o marcas propias, vendidos en España): filas
  `product_id` `off:<EAN>` sin precio, que `lidl_sync.py` no borra; si el EAN
  ya tiene ficha oficial, solo le pone el formato que falte. En el buscador
  van detrás de las fichas oficiales. `consum_sync.py` importa Consum (foto buena de `media`,
  `OFFER_PRICE` y `100 ml`/`100 Gr`/`1 Dc` normalizados) y BM Supermercados
  (`bm`), `jsonld_sync.py` importa Ahorramás, Aldi España (`aldi`), Pingo Doce y
  Auchan PT, Carrefour Italia (`carrefour_it`), EasyCoop Italia (`coop_it`) y
  Konzum (`konzum`, BA/HR), `rewe_sync.py` importa REWE Alemania con precios de
  recogida (`market=1356345`), `morrisons_sync.py` importa Morrisons Reino Unido
  (API Ocado), `dm_sync.py` importa dm Bosnia (`dm_ba`, KM) y dm Alemania
  (`dm_de`, EUR), `hiperdino_sync.py` (GraphQL), `gadis_sync.py`
  (`__NEXT_DATA__`), `condis_sync.py` (`__next_f` RSC + cookies),
  `elcorteingles_sync.py` (`__MOONSHINE_STATE__`) y `eroski_sync.py` (Eroski y
  Caprabo, `supermarket:loadpage`). Desde diciembre de 2026 Dia, Eroski,
  Caprabo, El Corte Inglés y Carrefour Italia responden 403 a todo (robots.txt
  incluido) y Coop Italia cambió su web: sus scripts siguen pero no se lanzan
  (no nos saltamos bloqueos). `catalog_health.py` cierra la importación y
  falla si un súper de la tanda tiene 0 productos o lleva más de 8 días sin
  actualizarse (la app ignora precios de catálogo de más de 21 días,
  `catalogPriceMaxAgeDays`). Comparador de
  súpers (`services/store_comparison.dart`,
  `widgets/shopping/store_comparison_sheet.dart`, `compare_catalog_basket` hasta
  20 tiendas en 0101): limpia marcas blancas, normaliza a igual cantidad (`€/kg`,
  `€/L`, `€/ud`) protegiendo frente a `unit_price` corruptos, alinea formatos y
  permite repartir en 2 listas (`_splitIntoTwoLists` con deshacer). Filtro
  "Cerca de ti" (`services/nearby_stores_service.dart`, `geolocator`): detecta
  súpers cercanos por GPS o ciudad/CP de viaje vía Overpass + Nominatim con
  caché en `SharedPreferences` y respaldo regional español (`Tus súpers` /
  `Cerca de ti` / `Todos`), también usable en Mi Hogar al elegir súpers.

## Pendiente
- Tessa: activar "Leaked password protection" en Supabase Auth.
- Ofrecido, sin decidir: precios con Open Prices.
