# Зависимости

[DEPENDENCY_GRAPH.csv](DEPENDENCY_GRAPH.csv) хранит прямые ссылки DM и наследование. При разборе группы следует пройти и родительские блоки из [матрицы](WEAPON_MATRIX.csv). Сигналы, вызовы, макросы и ссылки, создаваемые во время выполнения, требуют проверки по исходному коду.

| Цепочка | Shiptest | Rimstation |
|---|---|---|
| Патрон и снаряд | `ammo_casing.BB`, `projectile_type`, `bullet_skin` | `loaded_projectile`, `projectile_type`, состояние `-live` |
| Подача | `default_ammo_type`, `allowed_ammo_types`, `blacklisted_ammo_types` | `accepted_magazine_type`, `spawn_magazine_type`, проверка подтипа |
| Зарядка | `cell` оружия, сменные оружейные ячейки, `ammo_type` | `cell` и набор энерго-кассет. Проверить переносимость по модели |
| Выстрел | `gun_firemodes` и `process_fire` с ветвлением очередей, наведение и HUD | `process_fire`, `burst_fire_selection`, компонент `automatic_fire`, сигналы для действий |
| Состояние оружия | `gun_wear`, `wear_modifier`, `condition_check`, наборы обслуживания | `can_misfire`, целостность и собственные условия осечки |
| Две руки и предохранитель | `wielded_fully`, отдельная точность и отдача, встроенный `safety` | `two_handed`, сигналы хвата, компонент `gun_safety` |
| Попадание | `flag` и `run_armor_check` перед эффектами снаряда | `armor_flag`, `check_projectile_armor`, `apply_projectile_effects` |
| Ресурсы | `item_state`, `mob_overlay_icon`, динамические состояния затвора, магазина и модулей | `inhand_icon_state`, `worn_icon`, оверлеи баллистики и действия |

Известная прямая ссылка, которой нет в дереве источника — `mod_celadon/_storage_sounds/sound/gun/morita1.ogg`. До переноса соответствующего варианта нужно проверить регистр, условные включения и историю ресурса.

Оружие также упоминается в исходных кейсах, экипировке, рецептах, торговле, NPC и картах. Ссылки этих потребителей следует сверять при выдаче конкретных моделей в Rimstation.
