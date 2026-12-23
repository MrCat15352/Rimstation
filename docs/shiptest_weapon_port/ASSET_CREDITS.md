# Происхождение ресурсов

Ревизия источника `e0075656113f28277bfbbfde2da60f78311757f6`. Для этого набора применяется лицензия ассетов, указанная в README Shiptest. В DMI оставлены используемые состояния с исходными изображениями, направлениями и кадрами. Изменены размер атласа и размещение кадров. Файл выстрела скопирован побайтно. [Shiptest combocat](https://github.com/MrCat15352/MrShiptest/tree/e0075656113f28277bfbbfde2da60f78311757f6) · [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/)

| Файл модуля | Исходный файл | Состояния или атрибуция |
|---|---|---|
| `icons/disposable.dmi` | `icons/obj/guns/projectile.dmi` | `disposable`, 20nypercent согласно комментарию у `/obj/item/gun/ballistic/automatic/pistol/disposable` |
| `icons/disposable_left.dmi` | `icons/mob/inhands/weapons/guns_lefthand.dmi` | `gun`, четыре направления |
| `icons/disposable_right.dmi` | `icons/mob/inhands/weapons/guns_righthand.dmi` | `gun`, четыре направления |
| `icons/disposable_magazine.dmi` | `icons/obj/ammunition/ammo.dmi` | `himehabu_mag-10` |
| `icons/22lr_magazines.dmi` | `icons/obj/ammunition/ammo.dmi` | `himehabu_mag-0`–`himehabu_mag-10`, `m12_mag-0/1`, `m17_mag-0/1`, `firestorm_pan` |
| `icons/22lr_boxes.dmi` | `icons/obj/ammunition/ammo_boxes.dmi` | `22lrbox`, `22lrbox-ap`, `22lrbox-hp`, `22lrbox-rubbershot`, `22lrbox-surplus` |
| `icons/22lr_casings.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | `pistol-brass`, `-ap`, `-empty`, `-hollow`, `-rubber`, `-surplus` |
| `icons/bullets.dmi` | `icons/obj/projectiles.dmi` | `gauss` |
| `sound/himehabu.ogg` | `sound/weapons/gun/pistol/himehabu.ogg` | Коммит добавления `bf4671ff83e` (retlaw34, Gun rework). SHA-256 `F8BB76B4401DD9455049D4E93C79FFA2948B98F9D59081C65D338D004F72AC71` |
| `icons/himehabu.dmi` | `icons/obj/guns/manufacturer/scarborough/48x32.dmi` и `icons/obj/guns/attachments.dmi` | Четыре состояния оружия. Состояние глушителя скомпоновано из `silencer-attached` по исходному смещению |
| `icons/scarborough_left.dmi`, `icons/scarborough_right.dmi` | `icons/obj/guns/manufacturer/scarborough/lefthand.dmi`, `righthand.dmi` | `sa_generic` |
| `icons/serene_outdoors.dmi`, `icons/serene_left.dmi`, `icons/serene_right.dmi` | `icons/obj/guns/manufacturer/serene_outdoors/48x32.dmi`, `lefthand.dmi`, `righthand.dmi` | Состояния Model 17 и общие состояния хватов производителя |
| `icons/m17_barrel.dmi` | `icons/obj/guns/attachments.dmi` | `m17_barrel`, `m17_barrel-attached` |
| `icons/guncase.dmi` | `icons/obj/guncase.dmi` | `guncase` |
| `icons/maintenance_kits.dmi` | `mod_celadon/_storage_icons/icons/items/weapons/items_and_weapons.dmi` | `repair_kit`, `repair_kit_small`. В руках используются спрайты набора Rimstation |
| `sound/mag_insert_alt.ogg`, `mag_release_alt.ogg`, `rack_small.ogg`, `lock_small.ogg`, `drop_small.ogg` | `sound/weapons/gun/pistol/` | Файлы скопированы побайтно |
| `sound/shot_suppressed.ogg`, `dry_fire_old.ogg` | `sound/weapons/gun/smg/shot_suppressed.ogg`, `sound/weapons/gun/general/dry_fire_old.ogg` | Файлы скопированы побайтно |
| `icons/serene_outdoors.dmi`, `icons/serene_left.dmi`, `icons/serene_right.dmi`, `icons/serene_worn.dmi` | `icons/obj/guns/manufacturer/serene_outdoors/48x32.dmi`, `lefthand.dmi`, `righthand.dmi`, `onmob.dmi` | Состояния `m12`, `larker`, `m12_mag`, `larker_mag`; сверены пиксели, кадры и направления |
| `sound/claris.ogg`, `smgrack.ogg`, `rifle_pickup.ogg` | `sound/weapons/gun/gauss/claris.ogg`, `sound/weapons/gun/smg/smgrack.ogg`, `sound/items/handling/rifle_pickup.ogg` | Файлы скопированы побайтно |
| `icons/marine_vendor.dmi` | `icons/obj/vending.dmi` | Спрайт тестового автомата. Состояния `marine`, `marine-mask`, `marine-broken`, `marine-off`, `marine-deny`, `marine-panel` |
| `icons/hognose.dmi` | `icons/obj/guns/attachments.dmi` | Состояния `hognose` и `hognose-attached`, пиксели и метаданные сохранены |
| `icons/frontier_automatic*.dmi` | `icons/obj/guns/manufacturer/frontier_import/` и `hunterspride/` | Pounder, Spitter с прикладом и Mauler. Хват Mauler использует `hp_generic` |
| `icons/9mm_weapons.dmi`, `icons/9mm_left.dmi`, `icons/9mm_right.dmi`, `icons/9mm_worn.dmi` | `icons/obj/guns/manufacturer/warra_sharplite/`, `scarborough/`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/`, `nanotrasen_sharplite/` | Состояния Challenger, Champion, Expedition, Rattlesnake, CM-70, CM-5 и Vector с исходными кадрами |
| `icons/9mm_magazines.dmi`, `icons/9mm_boxes.dmi` | `icons/obj/ammunition/ammo.dmi`, `ammo_boxes.dmi` | Состояния счётчиков семи магазинов и пяти коробок 9 мм. Гильзы используют ранее перенесённый `pistol-brass` |
| `sound/pounder*.ogg`, `spitter*.ogg`, `cm5.ogg`, `vector_fire.ogg`, `smg_reload.ogg`, `smg_unload.ogg` | `sound/weapons/gun/smg/` | Файлы скопированы побайтно |
| `sound/cm70.ogg`, `rattlesnake.ogg`, `cm23.ogg`, `mauler.ogg`, `candor_cocked.ogg`, `candor_reload.ogg`, `candor_unload.ogg` | `sound/weapons/gun/pistol/` | Файлы скопированы побайтно |
| `icons/hydra.dmi`, `hydra_left.dmi`, `hydra_right.dmi`, `hydra_worn.dmi` | `icons/obj/guns/manufacturer/scarborough/` | Четыре модели Hydra, вид SMR-80 с гранатомётом в руках и на спине, оверлеи магазинов и окна боезапаса |
| `icons/hydra_launcher.dmi` | `icons/obj/guns/attachments.dmi` | `glauncher`, `glauncher-attached` |
| `icons/hydra_magazines.dmi`, `556x42_casings.dmi`, `556x42_boxes.dmi` | `icons/obj/ammunition/ammo.dmi`, `ammo_bullets.dmi`, `ammo_boxes.dmi` | Магазины Hydra, исходные гильзы и коробки 5.56x42 мм CLIP |
| `sound/hydra.ogg`, `ar_cock.ogg`, `m16_reload.ogg`, `m16_unload.ogg` | `sound/weapons/gun/rifle/` | Файлы скопированы побайтно |

## Партия из 50 моделей

| Атлас модуля | Атласы Shiptest | Состояния |
|---|---|---:|
| `icons/ballistic_models.dmi` | Атласы производителей из `icons/obj/guns/manufacturer/` и `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/` | 67 |
| `icons/ballistic_models_small.dmi` | Атласы производителей из `icons/obj/guns/manufacturer/` и `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/` | 1 |
| `icons/ballistic_models_left.dmi` | Атласы производителей из `icons/obj/guns/manufacturer/` и `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/` | 19 |
| `icons/ballistic_models_right.dmi` | Атласы производителей из `icons/obj/guns/manufacturer/` и `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/` | 19 |
| `icons/ballistic_models_worn.dmi` | Атласы производителей из `icons/obj/guns/manufacturer/` и `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/` | 9 |
| `icons/folding_stocks.dmi` | `icons/obj/guns/attachments.dmi` | 3 |
| `icons/folding_stocks_wide.dmi` | `icons/obj/guns/manufacturer/warra_sharplite/48x32.dmi` и `icons/obj/guns/manufacturer/inteq/48x32.dmi` | 4 |
| `icons/cm23_laser.dmi` | `icons/obj/guns/attachments.dmi` | 3 |
| `icons/46mm_casings.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 6 |
| `icons/production_ammo_boxes.dmi` | `icons/obj/ammunition/ammo_boxes.dmi` | 9 |
| `icons/production_magazines.dmi` | `icons/obj/ammunition/ammo.dmi` и атласы боеприпасов Celadon | 49 |
| `icons/field_ammo_boxes.dmi` | `icons/obj/ammunition/ammo_boxes.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/ammo_boxes.dmi` | 30 |
| `icons/field_casings.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 24 |
| `icons/field_cobra_suppressor.dmi` | `icons/obj/guns/attachments.dmi` | 1 |
| `icons/field_left_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/lefthand.dmi`, `icons/obj/guns/manufacturer/hunterspride/lefthand.dmi`, `icons/obj/guns/manufacturer/inteq/lefthand.dmi`, `icons/obj/guns/manufacturer/scarborough/lefthand.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/hunterspride/lefthand.dmi` | 34 |
| `icons/field_magazines.dmi` | `icons/obj/ammunition/ammo.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/ammo.dmi` | 80 |
| `icons/field_projectiles.dmi` | `icons/obj/projectiles.dmi` | 1 |
| `icons/field_right_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/righthand.dmi`, `icons/obj/guns/manufacturer/hunterspride/righthand.dmi`, `icons/obj/guns/manufacturer/inteq/righthand.dmi`, `icons/obj/guns/manufacturer/scarborough/righthand.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/hunterspride/righthand.dmi` | 34 |
| `icons/field_stock.dmi` | `icons/obj/guns/manufacturer/scarborough/48x32.dmi` | 2 |
| `icons/field_weapons_48.dmi` | `icons/obj/guns/manufacturer/frontier_import/48x32.dmi`, `icons/obj/guns/manufacturer/hunterspride/48x32.dmi`, `icons/obj/guns/manufacturer/inteq/48x32.dmi`, `icons/obj/guns/manufacturer/scarborough/48x32.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/scarborough/48x32.dmi` | 99 |
| `icons/field_weapons_64.dmi` | `mod_celadon/_storage_icons/icons/items/weapons/guns/svd.dmi` | 2 |
| `icons/field_worn_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/onmob.dmi`, `icons/obj/guns/manufacturer/hunterspride/onmob.dmi`, `icons/obj/guns/manufacturer/inteq/onmob.dmi`, `icons/obj/guns/manufacturer/scarborough/onmob.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/hunterspride/onmob.dmi` | 23 |

Указанные ниже звуки сверены побайтно. Для Dragunov сохранены три файла исходного псевдонима `svd_fire`.

- `mod_celadon/_storage_sounds/sound/gun/` — `shot_glock.wav`, `shot_usp45.wav`
- `mod_celadon/_storage_sounds/sound/gun/svd/` — `svd1.ogg`, `svd2.ogg`, `svd3.ogg`, `svd_cocked.ogg`
- `sound/weapons/gun/commissar/` — `dontturnaround.ogg` → `commissar_dontturnaround.ogg`, `dry.ogg` → `commissar_dry.ogg`, `magazine.ogg` → `commissar_magazine.ogg`, `pickup.ogg` → `commissar_pickup.ogg`, `shot.ogg` → `commissar_shot.ogg`
- `sound/weapons/gun/hmg/` — `cm40.ogg`, `cm40_cocked.ogg`, `cm40_reload.ogg`, `cm40_unload.ogg`, `hmg.ogg`
- `sound/weapons/gun/pistol/` — `asp.ogg`, `candor.ogg`, `candor_cocked.ogg`, `candor_reload.ogg`, `candor_unload.ogg`, `cm23.ogg`, `deagle.ogg`, `deagle_reload.ogg`, `deagle_unload.ogg`, `drop_small.ogg`, `lock_small.ogg`, `mag_insert.ogg`, `mag_insert_alt.ogg`, `mag_release.ogg`, `mag_release_alt.ogg`, `mauler.ogg`, `shot.ogg` → `pistol_shot.ogg`, `podium.ogg`, `rack.ogg`, `rack_small.ogg`, `rattlesnake.ogg`, `slide_drop.ogg`, `slide_lock.ogg`
- `sound/weapons/gun/rifle/` — `ar_cock.ogg`, `ar_reload.ogg`, `ar_unload.ogg`, `cm82.ogg`, `cm82_reload.ogg`, `cm82_unload.ogg`, `f4.ogg`, `m16.ogg`, `skm.ogg`, `skm_cocked.ogg`, `skm_reload.ogg`, `skm_smg.ogg`, `skm_unload.ogg`, `ssg669c.ogg`
- `sound/weapons/gun/smg/` — `cm5.ogg`, `cm5_reload.ogg`, `cm5_unload.ogg`, `cobra.ogg`, `resolution.ogg`, `shot.ogg`, `shot_suppressed.ogg`, `sidewinder.ogg`, `sidewinder_cocked.ogg`, `sidewinder_reload.ogg`, `sidewinder_unload.ogg`, `smg_heavy.ogg`, `smg_reload.ogg`, `smg_unload.ogg`, `smgrack.ogg`, `vector_fire.ogg`
- `sound/weapons/gun/sniper/` — `cmf90.ogg`

## Вторая партия из 50 моделей

| Атлас модуля | Атласы Shiptest | Состояния |
|---|---|---:|
| `icons/game_ammo_boxes.dmi` | `icons/obj/ammunition/ammo_boxes.dmi` | 25 |
| `icons/game_casings_32_32.dmi` | `icons/obj/ammunition/ammo_bullets.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/bof_bullets.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/saiga_bullet.dmi` | 46 |
| `icons/game_gaboon_stock.dmi` | `icons/obj/guns/manufacturer/scarborough/48x32.dmi` | 2 |
| `icons/game_left_32_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/lefthand.dmi`, `icons/obj/guns/manufacturer/hermits/lefthand.dmi`, `icons/obj/guns/manufacturer/hunterspride/lefthand.dmi`, `icons/obj/guns/manufacturer/scarborough/lefthand.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/lefthand.dmi`, `icons/obj/guns/manufacturer/solararmories/lefthand.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/scarborough/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/solar_armories/lefthand.dmi` | 51 |
| `icons/game_left_64_64.dmi` | `icons/mob/inhands/weapons/64x_guns_left.dmi` | 1 |
| `icons/game_magazines_32_32.dmi` | `icons/obj/ammunition/ammo.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/ammo.dmi` | 72 |
| `icons/game_right_32_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/righthand.dmi`, `icons/obj/guns/manufacturer/hermits/righthand.dmi`, `icons/obj/guns/manufacturer/hunterspride/righthand.dmi`, `icons/obj/guns/manufacturer/scarborough/righthand.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/righthand.dmi`, `icons/obj/guns/manufacturer/solararmories/righthand.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/scarborough/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/solar_armories/righthand.dmi` | 51 |
| `icons/game_right_64_64.dmi` | `icons/mob/inhands/weapons/64x_guns_right.dmi` | 1 |
| `icons/game_speedloaders.dmi` | `icons/obj/ammunition/ammo.dmi` | 34 |
| `icons/game_weapons_32_32.dmi` | `icons/obj/guns/projectile.dmi` | 2 |
| `icons/game_weapons_48_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/48x32.dmi`, `icons/obj/guns/manufacturer/hermits/48x32.dmi`, `icons/obj/guns/manufacturer/hunterspride/48x32.dmi`, `icons/obj/guns/manufacturer/scarborough/48x32.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/48x32.dmi`, `icons/obj/guns/manufacturer/solararmories/48x32.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/scarborough/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/solar_armories/48x32.dmi` | 155 |
| `icons/game_worn_32_32.dmi` | `icons/obj/guns/manufacturer/frontier_import/onmob.dmi`, `icons/obj/guns/manufacturer/hermits/onmob.dmi`, `icons/obj/guns/manufacturer/hunterspride/onmob.dmi`, `icons/obj/guns/manufacturer/scarborough/onmob.dmi`, `icons/obj/guns/manufacturer/serene_outdoors/onmob.dmi`, `icons/obj/guns/manufacturer/solararmories/onmob.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/clip_solfed/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/scarborough/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/solar_armories/onmob.dmi` | 45 |

Аудиофайлы сверены побайтно.

- `mod_celadon/_storage_sounds/sound/gun/` — `g36.ogg` (в модуле `g36.wav`, исходный PCM RIFF без перекодирования), `g36sh.ogg`, `morita1.ogg`, `shot_hozizonx.ogg`
- `sound/weapons/` — `resonator_blast.ogg`
- `sound/weapons/gun/general/` — `bolt_drop.ogg`, `grenade_launch.ogg`, `heavy_shot_suppressed.ogg`, `rocket_launch.ogg`, `rocket_load.ogg`
- `sound/weapons/gun/hmg/` — `shredder.ogg`, `shredder_cocked_alt.ogg`, `shredder_reload.ogg`, `shredder_unload.ogg`
- `sound/weapons/gun/l6/` — `shot.ogg` → `l6_shot.ogg`
- `sound/weapons/gun/pistol/` — `drop_small.ogg`, `lock_small.ogg`, `mag_insert.ogg`, `mag_release.ogg`, `pistolec.ogg`, `rack_small.ogg`
- `sound/weapons/gun/revolver/` — `cattleman.ogg`, `dry_fire.ogg`, `empty.ogg`, `load_bullet.ogg`, `revolver_prime.ogg`, `shot.ogg` → `revolver_shot.ogg`, `shot_hunting.ogg`, `shot_light.ogg`, `viper.ogg`, `viper_prime.ogg`
- `sound/weapons/gun/rifle/` — `ar_cock.ogg`, `ar_reload.ogg`, `ar_unload.ogg`, `bolt_in.ogg`, `bolt_out.ogg`, `flamingarrow.ogg`, `mosin.ogg`, `scout.ogg`, `scout_bolt_in.ogg`, `scout_bolt_out.ogg`, `skm_cocked.ogg`, `ssg669c.ogg`, `swiss.ogg`, `vickland.ogg`, `vickland_unload.ogg`
- `sound/weapons/gun/shotgun/` — `brimstone.ogg`, `bulldog.ogg`, `dbshotgun_break.ogg`, `dbshotgun_close.ogg`, `insert_shell.ogg`, `quadfire.ogg`, `quadinsert.ogg`, `quadrack.ogg`, `rack_alt.ogg`, `rack.ogg` → `shotgun_rack.ogg`, `shot.ogg` → `shotgun_shot.ogg`
- `sound/weapons/gun/smg/` — `firestorm.ogg`, `shot_suppressed.ogg`, `smg_reload.ogg`, `smg_unload.ogg`, `smgrack.ogg`, `uzi_cocked.ogg`
- `sound/weapons/gun/sniper/` — `mag_insert.ogg` → `sniper_mag_insert.ogg`, `rack.ogg` → `sniper_rack.ogg`, `shot.ogg` → `sniper_shot.ogg`

## Третья партия из 50 моделей

| Атлас модуля | Атласы Shiptest | Состояния |
|---|---|---:|
| `icons/electromagnetic_boxes_32_32.dmi` | `icons/obj/ammunition/ammo_boxes.dmi` | 7 |
| `icons/electromagnetic_casings_32_32.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 7 |
| `icons/electromagnetic_cells_32_32.dmi` | `mod_celadon/_storage_icons/icons/items/weapons/power.dmi` | 50 |
| `icons/electromagnetic_effects_32_32.dmi` | `icons/obj/projectiles_impact.dmi`, `icons/obj/projectiles_muzzle.dmi`, `icons/obj/projectiles_tracer.dmi` | 10 |
| `icons/electromagnetic_effects_32_32_obj.dmi` | `icons/obj/projectiles_impact.dmi` | 1 |
| `icons/electromagnetic_left_32_32.dmi` | `icons/obj/guns/manufacturer/clip_lanchester/lefthand.dmi`, `icons/obj/guns/manufacturer/eoehoma/lefthand.dmi`, `icons/obj/guns/manufacturer/etherbor/lefthand.dmi`, `icons/obj/guns/manufacturer/frontier_import/lefthand.dmi`, `icons/obj/guns/manufacturer/inteq/lefthand.dmi`, `icons/obj/guns/manufacturer/solararmories/lefthand.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/lefthand.dmi` | 140 |
| `icons/electromagnetic_magazines_32_32.dmi` | `icons/obj/ammunition/ammo.dmi` | 6 |
| `icons/electromagnetic_projectiles_32_32.dmi` | `mod_celadon/_storage_icons/icons/items/weapons/ammo/projectiles.dmi` | 9 |
| `icons/electromagnetic_right_32_32.dmi` | `icons/obj/guns/manufacturer/clip_lanchester/righthand.dmi`, `icons/obj/guns/manufacturer/eoehoma/righthand.dmi`, `icons/obj/guns/manufacturer/etherbor/righthand.dmi`, `icons/obj/guns/manufacturer/frontier_import/righthand.dmi`, `icons/obj/guns/manufacturer/inteq/righthand.dmi`, `icons/obj/guns/manufacturer/solararmories/righthand.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/righthand.dmi` | 140 |
| `icons/electromagnetic_wasp_stock.dmi` | `icons/obj/guns/manufacturer/frontier_import/48x32.dmi` | 2 |
| `icons/electromagnetic_weapons_48_32.dmi` | `icons/obj/guns/manufacturer/clip_lanchester/48x32.dmi`, `icons/obj/guns/manufacturer/eoehoma/48x32.dmi`, `icons/obj/guns/manufacturer/etherbor/48x32.dmi`, `icons/obj/guns/manufacturer/frontier_import/48x32.dmi`, `icons/obj/guns/manufacturer/inteq/48x32.dmi`, `icons/obj/guns/manufacturer/solararmories/48x32.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/48x32.dmi` | 364 |
| `icons/electromagnetic_worn_32_32.dmi` | `icons/obj/guns/manufacturer/clip_lanchester/onmob.dmi`, `icons/obj/guns/manufacturer/etherbor/onmob.dmi`, `icons/obj/guns/manufacturer/frontier_import/onmob.dmi`, `icons/obj/guns/manufacturer/inteq/onmob.dmi`, `icons/obj/guns/manufacturer/solararmories/onmob.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/onmob.dmi` | 84 |

Аудиофайлы сверены побайтно.

- `sound/weapons/` — `blastcannon.ogg`, `ionrifle.ogg`, `laser.ogg`, `laser4.ogg`, `pulse2.ogg`, `tap.ogg`, `taser.ogg`, `taser2.ogg`, `taserhit.ogg`
- `sound/weapons/gun/energy/` — `kalixpistol.ogg`, `kalixrifle.ogg`, `kalixsmg.ogg`
- `sound/weapons/gun/gauss/` — `claris.ogg`, `gar.ogg`, `magrifle.ogg`, `modelh.ogg`, `pistol_reload.ogg`, `rifle_reload.ogg`, `sniper_reload.ogg`
- `sound/weapons/gun/hit/` — `energy_impact1.ogg`
- `sound/weapons/gun/laser/` — `e-fire.ogg`, `e40_las.ogg`, `heavy_laser.ogg`, `sharplite-fire.ogg`, `sharplite-fire_light.ogg`
- `sound/weapons/gun/smg/` — `smgrack.ogg`

## Четвёртая партия из 50 моделей

| Атлас модуля | Атласы Shiptest | Состояния |
|---|---|---:|
| `icons/support_cells_32_32.dmi` | `icons/obj/hydroponics/harvest.dmi`, `icons/obj/item/cells.dmi` | 2 |
| `icons/support_feed_32_32.dmi` | `icons/obj/ammunition/ammo.dmi`, `icons/obj/ammunition/ammo_boxes.dmi` | 3 |
| `icons/support_left_32_32.dmi` | `icons/mob/inhands/items_lefthand.dmi`, `icons/mob/inhands/weapons/guns_lefthand.dmi`, `icons/obj/guns/manufacturer/eoehoma/lefthand.dmi`, `icons/obj/guns/manufacturer/solararmories/lefthand.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/lefthand.dmi` | 68 |
| `icons/support_left_32_32_weapons.dmi` | `icons/mob/inhands/weapons/guns_lefthand.dmi` | 1 |
| `icons/support_projectiles_32_32.dmi` | `icons/obj/meteor.dmi`, `icons/obj/projectiles.dmi` | 4 |
| `icons/support_right_32_32.dmi` | `icons/mob/inhands/items_righthand.dmi`, `icons/mob/inhands/weapons/guns_righthand.dmi`, `icons/obj/guns/manufacturer/eoehoma/righthand.dmi`, `icons/obj/guns/manufacturer/solararmories/righthand.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/righthand.dmi` | 68 |
| `icons/support_right_32_32_weapons.dmi` | `icons/mob/inhands/weapons/guns_righthand.dmi` | 1 |
| `icons/support_weapons_32_32.dmi` | `icons/obj/bureaucracy.dmi`, `icons/obj/chronos.dmi`, `icons/obj/guns/energy.dmi`, `icons/obj/guns/minigun.dmi`, `icons/obj/guns/projectile.dmi` | 108 |
| `icons/support_weapons_48_32.dmi` | `icons/obj/guns/manufacturer/eoehoma/48x32.dmi`, `icons/obj/guns/manufacturer/solararmories/48x32.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/48x32.dmi` | 90 |
| `icons/support_worn_32_32.dmi` | `icons/obj/guns/manufacturer/eoehoma/onmob.dmi`, `icons/obj/guns/manufacturer/solararmories/onmob.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/onmob.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/onmob.dmi` | 32 |

Сверенные аудиофайлы Shiptest

- `sound/effects/explosion3.ogg`
- `sound/weapons/beam_sniper.ogg`
- `sound/weapons/gun/hit/energy_impact1.ogg`
- `sound/weapons/gun/laser/cs-fire.ogg`
- `sound/weapons/gun/laser/e40_bal.ogg`
- `sound/weapons/gun/laser/e40_las.ogg`
- `sound/weapons/gun/laser/heavy_laser.ogg`
- `sound/weapons/gun/laser/sharplite-fire.ogg`
- `sound/weapons/ionrifle.ogg`
- `sound/weapons/laser.ogg`
- `sound/weapons/laser3.ogg`
- `sound/weapons/lasercannonfire.ogg`
- `sound/weapons/pulse3.ogg`
- `sound/weapons/taser.ogg`
- `sound/weapons/taserhit.ogg`

## Заключительная партия

| Атлас модуля | Атласы Shiptest | Состояния |
|---|---|---:|
| `icons/completion_accessories_32_32.dmi` | `icons/obj/guns/attachments.dmi` | 25 |
| `icons/completion_accessories_48_32.dmi` | `icons/obj/guns/manufacturer/etherbor/48x32.dmi`, `icons/obj/guns/manufacturer/frontier_import/48x32.dmi`, `icons/obj/guns/manufacturer/inteq/48x32.dmi`, `icons/obj/guns/manufacturer/scarborough/48x32.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/inteq/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/48x32.dmi` | 36 |
| `icons/completion_artillery_32_32.dmi` | `icons/obj/machines/mortar.dmi` | 8 |
| `icons/completion_artillery_64_32.dmi` | `icons/obj/machines/vls.dmi` | 2 |
| `icons/completion_artillery_64_64.dmi` | `icons/obj/machines/howitzer.dmi` | 8 |
| `icons/completion_artillery_projectiles_32_32.dmi` | `icons/obj/projectiles_artillery.dmi` | 6 |
| `icons/completion_artillery_shells_32_32.dmi` | `icons/obj/machines/mortar.dmi` | 5 |
| `icons/completion_artillery_shells_64_64.dmi` | `icons/obj/machines/howitzer.dmi` | 8 |
| `icons/completion_attachments_32_32.dmi` | `icons/obj/guns/attachments.dmi` | 12 |
| `icons/completion_chrono_pack_32_32.dmi` | `icons/obj/chronos.dmi` | 1 |
| `icons/completion_encounters_32_32.dmi` | `icons/obj/clothing/modsuit/mod_modules.dmi`, `icons/obj/projectiles.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/projectiles.dmi`, `mod_celadon/_storage_icons/icons/mobs/roaches.dmi` | 15 |
| `icons/completion_encounters_projectile_32_32.dmi` | `mod_celadon/_storage_icons/icons/mobs/plasma_mobs/projectile.dmi` | 1 |
| `icons/completion_energy_projectiles_32_32.dmi` | `icons/obj/projectiles.dmi` | 2 |
| `icons/completion_handheld_32_32.dmi` | `icons/obj/guns/energy.dmi`, `icons/obj/guns/projectile.dmi` | 6 |
| `icons/completion_handheld_48_32.dmi` | `icons/obj/guns/48x32guns.dmi`, `icons/obj/guns/manufacturer/hunterspride/48x32.dmi`, `icons/obj/guns/manufacturer/warra_sharplite/48x32.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/48x32.dmi` | 78 |
| `icons/completion_launchers_32_32.dmi` | `icons/obj/guns/energy.dmi`, `icons/obj/guns/projectile.dmi` | 5 |
| `icons/completion_launchers_48_32.dmi` | `icons/obj/guns/manufacturer/scarborough/48x32.dmi` | 1 |
| `icons/completion_left_32_32.dmi` | `icons/mob/inhands/weapons/blunt_lefthand.dmi`, `icons/mob/inhands/weapons/guns_lefthand.dmi`, `icons/obj/guns/manufacturer/hunterspride/lefthand.dmi`, `icons/obj/guns/manufacturer/scarborough/lefthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/lefthand.dmi` | 3 |
| `icons/completion_left_64_64.dmi` | `icons/mob/inhands/weapons/64x_guns_left.dmi` | 2 |
| `icons/completion_mecha_ammo_32_32.dmi` | `icons/mecha/mecha_ammo.dmi`, `icons/obj/ammunition/ammo_bullets.dmi` | 11 |
| `icons/completion_mecha_railgun_32_32.dmi` | `icons/mecha/mecha_equipment.dmi` | 1 |
| `icons/completion_mecha_weapons_32_32.dmi` | `icons/mecha/mecha_equipment.dmi` | 17 |
| `icons/completion_platform_projectiles_32_32.dmi` | `icons/obj/guns/toy.dmi`, `icons/obj/projectiles.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/projectiles.dmi` | 25 |
| `icons/completion_remaining_ammo_32_32.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 74 |
| `icons/completion_remaining_boxes_32_32.dmi` | `icons/obj/ammunition/ammo_boxes.dmi`, `icons/obj/guns/toy.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/ammo.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/ammo/ammo_boxes.dmi` | 16 |
| `icons/completion_remaining_loaders_32_32.dmi` | `icons/obj/ammunition/ammo.dmi` | 2 |
| `icons/completion_right_32_32.dmi` | `icons/mob/inhands/weapons/blunt_righthand.dmi`, `icons/mob/inhands/weapons/guns_righthand.dmi`, `icons/obj/guns/manufacturer/hunterspride/righthand.dmi`, `icons/obj/guns/manufacturer/scarborough/righthand.dmi`, `mod_celadon/_storage_icons/icons/items/weapons/guns/manufacturer/nanotrasen_sharplite/righthand.dmi` | 3 |
| `icons/completion_right_64_64.dmi` | `icons/mob/inhands/weapons/64x_guns_right.dmi` | 2 |
| `icons/completion_rocket_casings_32_32.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 3 |
| `icons/completion_rocket_projectiles_32_32.dmi` | `icons/obj/projectiles.dmi` | 4 |
| `icons/completion_shuffler_32_32.dmi` | `mod_celadon/_storage_icons/icons/items/weapons/ammo/ammo.dmi` | 9 |
| `icons/completion_spear_32_32.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 1 |
| `icons/completion_special_loads_32_32.dmi` | `icons/obj/ammunition/ammo_bullets.dmi` | 20 |
| `icons/completion_special_projectiles_32_32.dmi` | `icons/obj/projectiles.dmi` | 1 |
| `icons/completion_special_weapons_32_32.dmi` | `icons/obj/chronos.dmi`, `icons/obj/guns/energy.dmi`, `icons/obj/weapon/blunt.dmi` | 15 |
| `icons/completion_special_weapons_48_32.dmi` | `icons/obj/guns/manufacturer/scarborough/48x32.dmi` | 1 |
| `icons/completion_spotlight_32_32.dmi` | `icons/obj/machines/searchlight.dmi` | 2 |
| `icons/completion_turrets_32_32.dmi` | `icons/obj/turrets.dmi`, `mod_celadon/_storage_icons/icons/structures/turrets.dmi` | 14 |
| `icons/completion_worn_32_32.dmi` | `icons/mob/clothing/back.dmi`, `icons/obj/guns/manufacturer/hunterspride/onmob.dmi`, `icons/obj/guns/manufacturer/scarborough/onmob.dmi` | 1 |

Аудиофайлы Shiptest сверены побайтно.

- `sound/bikehorn.ogg` — `sound/items/bikehorn.ogg`
- `sound/blastcannon.ogg` — `sound/weapons/blastcannon.ogg`
- `sound/brimstone.ogg` — `sound/weapons/gun/shotgun/brimstone.ogg`
- `sound/cattleman.ogg` — `sound/weapons/gun/revolver/cattleman.ogg`
- `sound/claris.ogg` — `sound/weapons/gun/gauss/claris.ogg`
- `sound/cmf90.ogg` — `sound/weapons/gun/sniper/cmf90.ogg`
- `sound/cobra.ogg` — `sound/weapons/gun/smg/cobra.ogg`
- `sound/completion_4ae285515a_shot.ogg` — `sound/weapons/gun/rifle/shot.ogg`
- `sound/completion_6a4c894f8e_shot.ogg` — `sound/weapons/gun/shotgun/shot.ogg`
- `sound/completion_745711278b_shot.ogg` — `sound/weapons/gun/sniper/shot.ogg`
- `sound/completion_rack.ogg` — `sound/weapons/gun/shotgun/rack.ogg`
- `sound/completion_shot.ogg` — `sound/weapons/gun/shotgun/shot.ogg`
- `sound/dbshotgun_break.ogg` — `sound/weapons/gun/shotgun/dbshotgun_break.ogg`
- `sound/e-fire.ogg` — `sound/weapons/gun/laser/e-fire.ogg`
- `sound/e40_las.ogg` — `sound/weapons/gun/laser/e40_las.ogg`
- `sound/empulse.ogg` — `sound/effects/empulse.ogg`
- `sound/f4.ogg` — `sound/weapons/gun/rifle/f4.ogg`
- `sound/gar.ogg` — `sound/weapons/gun/gauss/gar.ogg`
- `sound/grenade_launch.ogg` — `sound/weapons/gun/general/grenade_launch.ogg`
- `sound/heavy_laser.ogg` — `sound/weapons/gun/laser/heavy_laser.ogg`
- `sound/heavy_shot_suppressed.ogg` — `sound/weapons/gun/general/heavy_shot_suppressed.ogg`
- `sound/hmg.ogg` — `sound/weapons/gun/hmg/hmg.ogg`
- `sound/howitzer_fire.ogg` — `sound/machines/artillery/howitzer_fire.ogg`
- `sound/howitzer_whistle.ogg` — `sound/machines/artillery/howitzer_whistle.ogg`
- `sound/hydra.ogg` — `sound/weapons/gun/rifle/hydra.ogg`
- `sound/insert_shell.ogg` — `sound/weapons/gun/shotgun/insert_shell.ogg`
- `sound/kalixpistol.ogg` — `sound/weapons/gun/energy/kalixpistol.ogg`
- `sound/kalixsmg.ogg` — `sound/weapons/gun/energy/kalixsmg.ogg`
- `sound/kenetic_accel.ogg` — `sound/weapons/kenetic_accel.ogg`
- `sound/laser.ogg` — `sound/weapons/laser.ogg`
- `sound/lasercannonfire.ogg` — `sound/weapons/lasercannonfire.ogg`
- `sound/lightningbolt.ogg` — `sound/magic/lightningbolt.ogg`
- `sound/magrifle.ogg` — `sound/weapons/gun/gauss/magrifle.ogg`
- `sound/marauder.ogg` — `sound/weapons/marauder.ogg`
- `sound/modelh.ogg` — `sound/weapons/gun/gauss/modelh.ogg`
- `sound/mortar_fire.ogg` — `sound/machines/artillery/mortar_fire.ogg`
- `sound/mortar_reload.ogg` — `sound/machines/artillery/mortar_reload.ogg`
- `sound/plasma_cutter.ogg` — `sound/weapons/plasma_cutter.ogg`
- `sound/pounder.ogg` — `sound/weapons/gun/smg/pounder.ogg`
- `sound/pulse3.ogg` — `sound/weapons/pulse3.ogg`
- `sound/quadfire.ogg` — `sound/weapons/gun/shotgun/quadfire.ogg`
- `sound/quadinsert.ogg` — `sound/weapons/gun/shotgun/quadinsert.ogg`
- `sound/quadrack.ogg` — `sound/weapons/gun/shotgun/quadrack.ogg`
- `sound/rocket_launch.ogg` — `sound/weapons/gun/general/rocket_launch.ogg`
- `sound/rocket_whistle.ogg` — `sound/machines/artillery/rocket_whistle.ogg`
- `sound/sharplite-fire.ogg` — `sound/weapons/gun/laser/sharplite-fire.ogg`
- `sound/shot.ogg` — `sound/weapons/gun/smg/shot.ogg`
- `sound/shredder.ogg` — `sound/weapons/gun/hmg/shredder.ogg`
- `sound/sidewinder.ogg` — `sound/weapons/gun/smg/sidewinder.ogg`
- `sound/skm.ogg` — `sound/weapons/gun/rifle/skm.ogg`
- `sound/smg_heavy.ogg` — `sound/weapons/gun/smg/smg_heavy.ogg`
- `sound/smgrack.ogg` — `sound/weapons/gun/smg/smgrack.ogg`
- `sound/spitter.ogg` — `sound/weapons/gun/smg/spitter.ogg`
- `sound/tank_cannon.ogg` — `sound/weapons/gun/general/tank_cannon.ogg`
- `sound/taser.ogg` — `sound/weapons/taser.ogg`
- `sound/taser2.ogg` — `sound/weapons/taser2.ogg`
- `sound/tat36_reload.ogg` — `sound/machines/artillery/tat36_reload.ogg`
- `sound/turret9mm.ogg` — `mod_celadon/_storage_sounds/sound/gun/turret9mm.ogg`
- `sound/uzi.ogg` — `sound/weapons/gun/smg/uzi.ogg`
- `sound/vector_fire.ogg` — `sound/weapons/gun/smg/vector_fire.ogg`

## Восстановленные состояния и интерфейс

Кадры ниже взяты из той же ревизии `e0075656113f28277bfbbfde2da60f78311757f6`. У существующих состояний сохранены пиксели, направления, порядок и задержки. Путь донора указан относительно `icons/`.

| DMI модуля | Исходный файл | Добавленные состояния |
|---|---|---|
| `completion_left_32_32`, `completion_right_32_32` | `obj/guns/manufacturer/scarborough/lefthand.dmi`, `righthand.dmi` | `mako` |
| `completion_left_32_32`, `completion_right_32_32` | `mob/inhands/weapons/guns_lefthand.dmi`, `guns_righthand.dmi` | `buster`, `speargun`, `riotgun` |
| `completion_worn_32_32` | `obj/guns/manufacturer/scarborough/onmob.dmi` | `mako` |
| `completion_remaining_loaders_32_32` | `obj/ammunition/ammo.dmi` | `300m-0`–`300m-4`, `claris-sl-0` |
| `completion_platform_projectiles_32_32` | `obj/projectiles.dmi` | `sharplite_laser_light`, `pulse1_bl`, `cursehand1` |
| `completion_encounters_32_32` | `obj/clothing/modsuit/mod_modules.dmi` | `mine_bomb` под именем `mine_bomb_module`, чтобы сохранить одноимённый снаряд |
| `carried_back` | Адаптация спрайтов из `9mm_weapons.dmi`, `ballistic_models_small.dmi`, `ballistic_models.dmi`, `electromagnetic_weapons_48_32.dmi` модуля с дорисованными боковыми видами | `vector`, `saber`, `brazilpistol`, `gauss` |
| `weapon_actions` | Оригинальная пиксельная графика для интерфейса Rimstation | 21 состояние, перечень в [отчёте](../../WEAPON_AUDIT.md) |
