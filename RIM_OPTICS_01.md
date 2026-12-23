# RIM-OPTICS-01 · Направленный обзор и оптика

Изменения для `feature/shiptest-weapons-port`. Исходная ревизия Rimstation `f8c53aedda1ee3dc36a30117c2ba2cdc7068d71e`. Обследованный проект использует архитектуру /tg/, дерево Skyrat, Zubbers и модули Rimstation. Отдельной реализации камеры Baystation12 в этой сборке нет.

[Инвентарь оружия](docs/optics/inventory.csv) · [Приёмка в Dream Seeker](docs/optics/manual_ru.md) · [Компонент](code/datums/components/scope.dm) · [Серверные тесты](code/modules/unit_tests/optics.dm)

## Управление

| Устройство | Включение | Выключение и особенности |
|---|---|---|
| Бинокль | Взять в две руки | Отпустить вторую руку. Сохранены спрайт и замедление при ходьбе |
| Оружие с оптическим прицелом | Взять в активную руку, нажать **Toggle Scope** | Повторное нажатие. Для штатных прицелов с управлением ПКМ сохранён и этот способ |
| Shiptest с оптикой | Дождаться стабилизации двуручного хвата, нажать **Toggle Scope** | Опускание оружия, демонтаж модуля и потеря хвата сбрасывают обзор |
| Shiptest с коротким штатным прицеливанием | Прежняя кнопка **Aim**, где она уже была | На совместимых моделях установка оптики заменяет действие до снятия модуля |
| Подлинная кепка с очками | Надеть и нажать **Toggle Zoom** | Повторное нажатие, снятие или передача управления другому устройству |

Направление задаёт поворот персонажа. У оптики с переменной дистанцией Ctrl + колесо над картой меняет смещение на одну клетку в пределах текущей оси. Размер спрайтов остаётся прежним. У Shiptest дистанция фиксирована, как задано в данных оружия и модулей.

![Слева прицел выключен, справа включён. Предпросмотр увеличен в пять раз](docs/optics/hud.png)

Новый ресурс `modular_rimstation/icons/optics.dmi` состоит из двух кадров 32×32 RGBA с прозрачным фоном. Состояния `scope_off` и `scope_on` имеют по одному направлению и кадру. Серая оправа с чёрточкой меняется на бирюзовую с галочкой. Состояния различимы и по форме. Превью показывает сами спрайты. Скриншоты из игрового клиента не снимались. Проверены сетка DMI, названия, размеры, прозрачность углов и компиляция ресурса. Действия используют штатное отключение кнопок при недееспособности. Попытка до завершения хвата оставляет выключенный значок и даёт подсказку.

## Что изменилось

| Сценарий | Раньше | Теперь |
|---|---|---|
| Неподвижный наблюдатель | На каждом такте SSprojectiles разбирались параметры мыши и запускалась анимация | После первого смещения отсутствуют периодические вызовы оптики |
| Поворот | Координаты полноэкранного перехватчика определяли смещение, компонент сам разворачивал персонажа | Сигнал смены направления передаёт новый курс, клиент анимирует переход |
| Клик по двум объектам на одной клетке | Компонент мог отменить выстрел и вызвать огонь повторно по выбранному из содержимого клетки объекту | Дальше передаются исходный объект и точка на его спрайте |
| Смена устройства | Состояние связывалось с полноэкранным объектом и ckey, возврат шёл к нулю | Сеанс хранит конкретного владельца, его клиент и базовое смещение |
| Jastrząb | Собственная копия запуска и обработки камеры | Отдельные спрайт и окраска сетки при общей камере |

## Изученные реализации

Ссылки закреплены на просмотренных ревизиях. Использованы идеи и сопоставление поведения. Реализация написана на основе компонентов Rimstation, новые значки нарисованы для проекта. Чужие файлы и ассеты не переносились.

| Репозиторий | Ветка | SHA | Файлы |
|---|---|---|---|
| CeladonSS13/Shiptest | `beta-dev` | `5a5ed08f423a25bbae3944a8b7fe9974192fa409` | [бинокль](https://github.com/CeladonSS13/Shiptest/blob/5a5ed08f423a25bbae3944a8b7fe9974192fa409/code/game/objects/items/binoculars.dm), [камера](https://github.com/CeladonSS13/Shiptest/blob/5a5ed08f423a25bbae3944a8b7fe9974192fa409/code/datums/view.dm), [оружие и HUD](https://github.com/CeladonSS13/Shiptest/blob/5a5ed08f423a25bbae3944a8b7fe9974192fa409/code/modules/projectiles/gun.dm), [короткий модуль](https://github.com/CeladonSS13/Shiptest/blob/5a5ed08f423a25bbae3944a8b7fe9974192fa409/code/game/objects/items/attachments/short_scope.dm), [длинный модуль](https://github.com/CeladonSS13/Shiptest/blob/5a5ed08f423a25bbae3944a8b7fe9974192fa409/code/game/objects/items/attachments/long_scope.dm) |
| shiptest-ss13/Shiptest | `master` | `8548453c51df319d7f45fdb581118afd22c9677f` | [бинокль](https://github.com/shiptest-ss13/Shiptest/blob/8548453c51df319d7f45fdb581118afd22c9677f/code/game/objects/items/binoculars.dm), [камера](https://github.com/shiptest-ss13/Shiptest/blob/8548453c51df319d7f45fdb581118afd22c9677f/code/datums/view.dm), [оружие и HUD](https://github.com/shiptest-ss13/Shiptest/blob/8548453c51df319d7f45fdb581118afd22c9677f/code/modules/projectiles/gun.dm), [компонент](https://github.com/shiptest-ss13/Shiptest/blob/8548453c51df319d7f45fdb581118afd22c9677f/code/datums/components/zoom.dm) |
| tgstation/tgstation | `master` | `cb098476143ef085ab93ca859222751e3f153ad6` | [бинокль](https://github.com/tgstation/tgstation/blob/cb098476143ef085ab93ca859222751e3f153ad6/code/game/objects/items/binoculars.dm), [компонент](https://github.com/tgstation/tgstation/blob/cb098476143ef085ab93ca859222751e3f153ad6/code/datums/components/scope.dm), [винтовки](https://github.com/tgstation/tgstation/blob/cb098476143ef085ab93ca859222751e3f153ad6/code/modules/projectiles/guns/ballistic/rifle.dm) |
| voidcrew/Voidcrew | `master` | `a8f36735c93b8945e658a177aa9704cb09607124` | [бинокль](https://github.com/voidcrew/Voidcrew/blob/a8f36735c93b8945e658a177aa9704cb09607124/code/game/objects/items/binoculars.dm), [компонент](https://github.com/voidcrew/Voidcrew/blob/a8f36735c93b8945e658a177aa9704cb09607124/code/datums/components/scope.dm), [Woodsman](https://github.com/voidcrew/Voidcrew/blob/a8f36735c93b8945e658a177aa9704cb09607124/voidcrew/modules/shiptest_guns/rifles/woodsman.dm), [кибероптика](https://github.com/voidcrew/Voidcrew/blob/a8f36735c93b8945e658a177aa9704cb09607124/voidcrew/modules/cyberware/cyberware_zoom.dm) |

- **Celadon**. Бинокль слушает двуручный хват, движение и смену направления. Дистанция составляет 10 клеток, параметр расширения обзора равен 5,5. При шаге бинокль опускается. Оружие использует действие переключения и проверку готовности хвата. `viewData.zoomOut` выбирает ось по одной из четырёх сторон, задаёт абсолютные клиентские смещения и отдельно меняет размер обзора. Переход имеет нулевую длительность. `zoomIn` сбрасывает размер и смещение. Съёмные прицелы задают 4 или 10 клеток и правят параметры оружия. В Rimstation взяты принцип поворота по событию и начальная дистанция бинокля. Дальность стрельбы, сила отдачи и ходьба остаются под управлением местных механик.
- **Shiptest**. Компонент `zoom/standalone` объединяет предметы, отдельно настраивает поведение при движении, активацию двумя руками, выброс и смену руки. Оружие использует свой переключатель. Обе ветви вызывают `view_data.zoomOut/zoomIn` с мгновенным переходом и сбросом настроек.
- **tgstation**. Бинокль и оружие используют `scope` с относительными лимитами, курсором поверх карты, обновлениями SSprojectiles и возвратом за 0,2 с. Движение разрешено, смена руки и вход в контейнер завершают наблюдение. Эта архитектура совпадает с исходной в Rimstation.
- **Voidcrew**. Используется тот же курсорный компонент. Woodsman задаёт множитель 2. Кибероптика отдельно отслеживает окончание сеанса, оглушение, слепоту, смену состояния, блокирует оружие и меняет скорость. Для Rimstation полезно разделение условий устройства и общей камеры. Ограничения имплантов к оружию не применялись.

В просмотренных процедурах наблюдения камера смещается у клиента. Правила видимости продолжают зависеть от игрового наблюдателя. Для переноса на другую ветку, в том числе Baystation12, нужны её собственные события направления, экипировки, смены глаза и подключения. Имена процедур и сигналов в этом документе относятся к фактической сборке Rimstation.

## Инвентаризация

Сверены включения в `tgstation.dme`, места назначения компонентов, `parent_type`, управление модулями, отдельные изменения `view_size`, мыши и перспективы. Дополнительная серверная проверка создала 432 конкретных типа из семей со штатной оптикой и оружия с `shiptest_controls`. По каждому после Initialize записаны действительный компонент, класс действия, дистанция и число действий прицеливания. Таблица в CSV содержит и пустые магазины, версии с пустой батареей и другие наследники. В неё не входят несвязанные оружейные семейства. У 391 типа одно действие соответствующего профиля, у 41 его нет. Состояние после установки съёмного модуля и временный режим Saibasan проверяются отдельно.

### Предметы и штатные прицелы

Единственный ручной бинокль `/obj/item/binoculars` имеет предел 4 половины соответствующей стороны окна и стартует на 10 клетках. У `/obj/item/clothing/head/mothcap/original` множитель 1,2. Другие кепки этого действия не получают.

В таблице 29 штатных оружейных вариантов сгруппированы по родителям. Пути указаны относительно `/obj/item/gun/`. У всех остаются исходные множители.

| Множитель | Семейства |
|---|---|
| 1,25 | `ballistic/automatic/lanca` |
| 1,5 | `ballistic/rifle/boltaction/prime`, `sporterized`, `lionhunterlarp` той же группы, `ballistic/automatic/laser/marksman` |
| 1,7 | `ballistic/automatic/laser/ctf/marksman` и варианты команд |
| 1,9 | `ballistic/automatic/lanca/jastrzab`, отдельная сетка SDC |
| 2 | `ballistic/rifle/rebarxbow/syndie`, у `ballistic/automatic/` семейства `battle_rifle`, `sniper_rifle`, `sol_rifle/marksman`, `wt550/dmr` |
| 2,2 | `ballistic/automatic/ar/modular/m44a/scoped` |
| 3,2 | `ballistic/rifle/lionhunter` и `clockwork` |
| 4 | `ballistic/rifle/sniper_rifle` и `energy/event_horizon` |

Дополнительно `/obj/item/gun/energy/modular_laser_rifle` получает множитель 2 только в режиме Marksman. В `saibasan/laser_guns.dm` переключение идёт через `transform_gun`. Методы `apply_to_weapon` и `remove_from_weapon` в `saibasan/mode_datums.dm` создают и удаляют компонент вместе с кнопкой.

### Shiptest

У 33 вариантов есть встроенная оптика. На 22 моделях признак задан явно, остальные наследуют его. При классификации учтены прежние настройки 4–10 клеток, описания моделей и требование прицела у заряжаемой винтовки. Изменение одной только дальности в будущей модели не добавит ей оптическую кнопку.

| Клеток | Модели с оптикой | Вариантов |
|---|---|---:|
| 2 | `support/particle_rifle`, `particle_debug` | 2 |
| 4 | `g36/black` | 1 |
| 6 | `shiptest_hydra/dmr`, `boomslang/indie`, `f4`, `f4/f3`, `f4/ssg04`, `vickland`, `woodsman`, `hbg7l`, `hbs110`, `parallax`, `surge` | 18 |
| 8 | `dragunov` | 2 |
| 10 | `boomslang`, `f90`, `f90/saluki`, `gauss/atelier`, `taipan`, `scout`, `ssg669c`, `sarissa` | 10 |

329 вариантов сохраняют прежний **Aim**. Короткая дистанция составляет 2 клетки, у четырёх вариантов Sporter — 3. Ещё 41 тип не имел прицеливания и не получил его. Для обычного оружия без компонента кнопка оптики не создаётся.

Съёмные `/obj/item/shiptest_accessory/scope` и `scope/old` дают 4 клетки, `/obj/item/shiptest_accessory/long_scope` даёт 10. Сохранены категории крепления, несовместимость с занятым слотом и прежний список допустимых носителей. `can_mount` по-прежнему требует компонент у носителя. `attached` и `detached` завершают сеанс, меняют дистанцию и переключают действие носителя. `disconnect` срабатывает при обычном снятии, выходе модуля и удалении. Встроенный прицел восстанавливается с дальностью конкретного экземпляра. Отдельного дублирующего переключателя модуля нет.

## Архитектура и зависимости

- [Компонент](code/datums/components/scope.dm) сохраняет интерфейс `/datum/component/scope` и варианты из [zoom.dm](code/__DEFINES/zoom.dm). `Initialize`, `RegisterWithParent`, `UnregisterFromParent`, `Destroy` управляют подписками. `on_equip`, `on_leave`, `on_swap` и `check_slot` связывают предмет с текущим держателем. Ношение очков обрабатывается через их штатное действие. Методы `on_wielded`, `do_secondary_zoom`, `toggle` сходятся в `zoom` и `stop_zooming`.
- Владение хранится в `mob.active_scope`. Перед передачей управления новый прибор проверяет условия, затем отключает прежний. Снятие и повторный вызов безопасны. Активный прибор хранит `viewer` и `view_client`, а также исходные `pixel_x/y`. Анимация всегда вычисляется от этой базы. `on_turn` использует аргумент `new_dir` сигнала `COMSIG_ATOM_DIR_CHANGE`, который отправляется до записи направления. `on_walk` отслеживает принудительное перемещение, контейнеры и границы. `update_offset` ограничивает центр внутри карты и пропускает неизменившиеся значения.
- `stop_zooming` удаляет подписки сеанса, сетку, модификатор скорости и `TRAIT_USER_SCOPED`, восстанавливает смещение, обновляет кнопку и освобождает ссылки. Триггеры включают сброс действия, движение предмета, выброс, потерю хвата, смену руки, демонтаж, удаление, недееспособность, слепоту, смену статуса, смерть, телепортацию, смену Z, Logout, Login, смену глаза, перспективы и области просмотра. При передаче камеры используется мгновенный сброс. Обычное выключение можно анимировать.
- [Инвентарь](code/game/objects/items.dm) выдаёт действия через `add_item_action`, `give_item_action` и `remove_item_action`. [Базовые действия](code/datums/actions/action.dm) выполняют `Grant`, `Remove`, `IsAvailable` и `build_all_button_icons`. `weapon_scope` и `shiptest_pistol_aim` используют общий `weapon_sight.do_effect`. Кнопка выдаётся в группе действий предмета рядом с другими действиями оружия. `COMSIG_ITEM_UI_ACTION_SLOT_CHECKED` блокирует неактивную руку и хранение. При смене руки компонент повторно проверяет имеющийся экземпляр, при замене профиля меняется само действие. Двойная обработка в `on_shiptest_swap` исключена.
- [Хват](code/datums/components/twohanded.dm) меняет `TRAIT_WIELDED`. `install_shiptest_sight` выбирает фабричное действие по явному признаку `shiptest_integrated_scope`. Сохраняются таймеры стабилизации пистолета, Sporter, SMG, энергетического и ручного оружия, а также замедления Pistol, SMG и Hydra. `aim_movespeed_modifier` снимается тем же компонентом, который его применил.
- [Путь выстрела](code/modules/projectiles/gun.dm) проходит через `try_fire_gun`, `fire_gun` и `process_fire`. Сетка `scope_reticle` прозрачна для мыши. Карта передаёт исходный атом и `icon-x/y`. [Подготовка патрона](code/modules/projectiles/ammunition/_firing.dm) и [расчёт траектории](code/modules/projectiles/projectile.dm) используют `ready_proj`, `aim_projectile` и `calculate_projectile_angle_and_pixel_offsets`. При известной цели направление считается по разности мировых координат, пикселей источника и точки на цели. Повторное смещение здесь дало бы ошибку.
- Если фоновый [click_catcher](code/_onclick/click.dm) не получил атом мира, [parse_caught_click_modifiers](code/__HELPERS/turfs.dm) передаёт размер окна и смещение в `resolve_caught_click`. Целые клетки переносятся в координату, остаток сохраняется внутри спрайта. Отрицательные значения округляются вниз. Z берётся у исходной клетки. Другой путь `get_loc_from_mousepos` уже учитывал пиксели клиента. [Автоматическая стрельба](code/datums/components/fullauto.dm) обрабатывает фон до проверки соседства, игнорирует перетаскивание по HUD при активной оптике и сохраняет исходную цепочку `process_shot` → `do_autofire` → `do_autofire_shot`.
- Event Horizon проверяет владельца именно своего прицела. У SDC сохранён отдельный существующий захват поблизости при нажатии на клетку. Переопределение `show_reticle` отвечает только за цвет. У заряжаемого Particle Rifle потеря режима отменяет заряд и индикатор, повторный вход привязывает ввод к новому клиенту. Клики по кнопкам HUD не начинают заряд. Характеристики пуль, урон, кучность, темп, задержки стрельбы и параметры отдачи не менялись.

### Настройка нового устройства

| Поле | Значение и применение |
|---|---|
| `range_modifier` | Предел по каждой оси равен половине числа клеток окна по этой оси, умноженной на коэффициент модели и размер клетки |
| `initial_focus` | Стартовая дистанция в клетках, по умолчанию используется предел. У бинокля 10 |
| `offset_tiles` | Фиксированная дистанция вместо относительного предела. У Shiptest убрана зависимость от старого делителя 7,5. На 15×15 прежний предел совпадает, на широком экране горизонтальная дальность теперь фиксирована |
| `allowed_directions` | Битовая маска сторон. Диагональ требует обеих составляющих. Неподдерживаемый поворот завершает сеанс |
| `transition_time` | 0,2 с по умолчанию, 0,3 с у бинокля. Ноль задаёт мгновенный переход |
| `allow_movement`, `require_wield` | Обычные шаги разрешены. Двуручный хват обязателен для активации по хвату и профилей Shiptest. Штатные ограничения веса и стрельбы оружия действуют отдельно |
| `zoom_method`, `item_action_type` | ПКМ, хват или действие. Новый тип может переопределить `can_aim`, `show_reticle` и требуемый профиль, сохраняя общий сброс |

### Границы интеграции и видимость

Изменяется смещение текущего клиента. Код оптики не меняет `eye`, `perspective`, `view`, `sight`, свет, прозрачность стен, видимость в темноте, `see_invisible`, координаты персонажа или Z. Сохраняются [поле зрения](code/modules/mob/living/living_fov.dm), [маска FOV](code/datums/components/fov_handler.dm) и [ослепление](code/datums/status_effects/debuffs/vision/blindness.dm). Цели за препятствием не ищутся компонентом оптики. Визуальная граница масок и видимость в реальном клиенте требуют приёмки.

Совместимость проверялась по точкам входа [reset_perspective](code/modules/mob/mob.dm), [set_eye и change_view](code/modules/client/client_procs.dm), [view_data](code/datums/view.dm), [Login](code/modules/mob/login.dm) и [Logout](code/modules/mob/logout.dm). Оптика не включается при удалённом глазе, подавленном обзоре и активном изменении размера через view_data. Смена глаза или размера окна завершает сеанс. Пользовательские настройки сохраняются.

Устройства со своим режимом управления оставлены в их существующей системе. В инвентарь зависимостей входят консоли камер и навигации, `spyglasskit` с удалённой камерой, мех Marauder с `mech_zoom`, развёртываемые турели, управляемый эмиттер и стационарный пулемёт Skyrat. Они используют собственный глаз или `view_size.setTo`. К этой же границе относятся администраторский обзор, призраки, Farsight и Expand Sight. Настройка зоны фотографии, медицинский микроскоп и лазерный целеуказатель CM-23 не управляют направленным обзором. Декларации `zoom_speed_action` и `zoom_lock_action` из `code/datums/actions/items/beam_rifle.dm` не имеют подключений в проверенном дереве.

### Производительность

Подписки существуют у предмета, держателя и только на время сеанса у наблюдателя и клиента. Нет нового таймера, процесса SSprojectiles, обхода мира или пересборки HUD на поворотах. Изменение направления и вычисление смещения имеют постоянную стоимость для одного сеанса. Обычный шаг вдали от края карты не запускает анимацию. У края новый расчёт отправляет переход только при изменении конечной точки.

В тесте 100 повторов того же направления не добавили движений камеры. Следующие 100 реальных поворотов дали 100 переходов без дрейфа. Два независимых наблюдателя не вызвали обновлений друг у друга. Это проверка числа вызовов, без измерения байтов или нагрузки на сотнях живых подключений. Размер области просмотра остаётся прежним. Дальние переходы всё равно могут требовать передачи новых клеток и объектов средствами BYOND.

## Проверки и ограничения

Dream Maker и Dream Daemon 516.1689 на Windows. Обычная сборка выполнена через `pwsh -File tools/shiptest_audit/run.ps1 -CompileOnly`. Результат — 0 ошибок, 2 существующих предупреждения о неиспользуемых переменных в `acoustic_system.dm`. Тестовая сборка с `CBT`, `CIBUILDING` и `FORCE_MAP "runtimestation_minimal"` — 0 ошибок и 4 предупреждения, включая включённую трассировку ссылок и отключённую проверку циклов. Карта CentCom входит в сборку.

**Итоговый прогон прошёл полностью.** На Dream Daemon завершились 27 из 27 целевых проверок без runtime-ошибок. В их числе 8 новых тестов оптики, 18 регрессионных проверок и временный диагностический обход 432 типов. У всех четырёх запущенных снарядов тест сохранил цель и подтвердил вылет с клетки стрелка. Штатный парсер tools.dmi прочитал оба состояния кнопки. Проверка git diff --check прошла.

| Тест | Проверка |
|---|---|
| `optics_direction` | Двуручный бинокль, шаг, 100 повторов одного направления, 100 поворотов, пределы двух окон, колесо, повторное выключение |
| `optics_hud` | Отсутствие оптики на исходном пистолете, два оружия, выдача и отзыв действия, включение, выключение, смена рук, повторный подбор, хранение, передача и удаление компонента |
| `optics_cleanup` | Сигналы телепортации, смены Z, Logout и сброса перспективы, реальный forceMove, слепота, потеря дееспособности и удаление предмета |
| `optics_clicks` | Окна 15×15, 21×15 и 25×17, смещения в обе стороны, остаток пикселей, граница карты, направление выстрела |
| `optics_modules` | Три съёмных модуля, проверка хвата, задержка стабилизации, снятие во время использования, возврат исходного профиля и наследование DMR |
| `optics_fire` | Одиночный огонь, очередь DMR, вызов автоматического выстрела Hydra, расход патронов, цель, параметры мыши, переключение режима и перезарядка после отпускания хвата |
| `optics_ownership` | Передача камеры от очков к оружию, два персонажа, устаревший вызов сброса и смерть |
| `optics_modes` | Три цикла Kill → Marksman → Kill с лазером в активной руке |
| Регрессии | `gun_go_bang`, `projectile_movetypes`, `blindness`, все 15 проверок из `modular_rimstation/shiptest_weapons/code/tests`, включая броню и манекены CentCom |

Указана целевая выборка тестов. Полный набор CI репозитория не запускался. Выбор `TEST_FOCUS` и диагностический тест инвентаря добавлялись только во временный DME. Для воспроизведения основных проверок доступны постоянные тесты в `code/modules/unit_tests/optics.dm`. Диагностический обход использовал конкретных наследников перечисленных штатных семейств и типы с `initial(shiptest_controls)`. Проверены соответствие класса действия компоненту и отсутствие нескольких действий прицеливания на экземпляре.

**Остаётся проверить в клиенте.** Серверные тесты заменяют проверку подключения, анимация в Dream Seeker не воспроизводится. Не проверены визуальная плавность, позиция HUD на реальных экранах, реальное удержание кнопки мыши, качество маски FOV, освещение и непрозрачные преграды, живое переподключение, конкуренция с транспортом и админскими инструментами. Для фонового клика во время анимации сервер располагает конечным смещением, поэтому возможна краткая погрешность относительно промежуточного кадра. Прямой клик по объекту использует сам объект. Проверка освобождения ссылок и повторных действий не заменяет длительный тест утечек. Отдельный [сценарий приёмки](docs/optics/manual_ru.md) покрывает эти условия.

## Изменённые и добавленные файлы

- [RIM_OPTICS_01.md](RIM_OPTICS_01.md)
- [code/__HELPERS/turfs.dm](code/__HELPERS/turfs.dm)
- [code/datums/components/fullauto.dm](code/datums/components/fullauto.dm)
- [code/datums/components/scope.dm](code/datums/components/scope.dm)
- [code/game/objects/items/binoculars.dm](code/game/objects/items/binoculars.dm)
- [code/modules/projectiles/guns/energy/beam_rifle.dm](code/modules/projectiles/guns/energy/beam_rifle.dm)
- [code/modules/unit_tests/_unit_tests.dm](code/modules/unit_tests/_unit_tests.dm)
- [code/modules/unit_tests/optics.dm](code/modules/unit_tests/optics.dm)
- [docs/optics/hud.png](docs/optics/hud.png)
- [docs/optics/inventory.csv](docs/optics/inventory.csv)
- [docs/optics/manual_ru.md](docs/optics/manual_ru.md)
- [modular_rimstation/icons/optics.dmi](modular_rimstation/icons/optics.dmi)
- [modular_rimstation/shiptest_weapons/code/guns/completion_accessories.dm](modular_rimstation/shiptest_weapons/code/guns/completion_accessories.dm)
- [modular_rimstation/shiptest_weapons/code/guns/completion_accessory_controls.dm](modular_rimstation/shiptest_weapons/code/guns/completion_accessory_controls.dm)
- [modular_rimstation/shiptest_weapons/code/guns/completion_payload_controls.dm](modular_rimstation/shiptest_weapons/code/guns/completion_payload_controls.dm)
- [modular_rimstation/shiptest_weapons/code/guns/controls.dm](modular_rimstation/shiptest_weapons/code/guns/controls.dm)
- [modular_rimstation/shiptest_weapons/code/guns/electromagnetic_energy_base.dm](modular_rimstation/shiptest_weapons/code/guns/electromagnetic_energy_base.dm)
- [modular_rimstation/shiptest_weapons/code/guns/electromagnetic_etherbor.dm](modular_rimstation/shiptest_weapons/code/guns/electromagnetic_etherbor.dm)
- [modular_rimstation/shiptest_weapons/code/guns/electromagnetic_gauss.dm](modular_rimstation/shiptest_weapons/code/guns/electromagnetic_gauss.dm)
- [modular_rimstation/shiptest_weapons/code/guns/electromagnetic_plasma.dm](modular_rimstation/shiptest_weapons/code/guns/electromagnetic_plasma.dm)
- [modular_rimstation/shiptest_weapons/code/guns/electromagnetic_sharplite.dm](modular_rimstation/shiptest_weapons/code/guns/electromagnetic_sharplite.dm)
- [modular_rimstation/shiptest_weapons/code/guns/field_308.dm](modular_rimstation/shiptest_weapons/code/guns/field_308.dm)
- [modular_rimstation/shiptest_weapons/code/guns/field_65.dm](modular_rimstation/shiptest_weapons/code/guns/field_65.dm)
- [modular_rimstation/shiptest_weapons/code/guns/field_850.dm](modular_rimstation/shiptest_weapons/code/guns/field_850.dm)
- [modular_rimstation/shiptest_weapons/code/guns/game_manual.dm](modular_rimstation/shiptest_weapons/code/guns/game_manual.dm)
- [modular_rimstation/shiptest_weapons/code/guns/game_rifles.dm](modular_rimstation/shiptest_weapons/code/guns/game_rifles.dm)
- [modular_rimstation/shiptest_weapons/code/guns/handgun.dm](modular_rimstation/shiptest_weapons/code/guns/handgun.dm)
- [modular_rimstation/shiptest_weapons/code/guns/hydra.dm](modular_rimstation/shiptest_weapons/code/guns/hydra.dm)
- [modular_rimstation/shiptest_weapons/code/guns/hydra_launcher.dm](modular_rimstation/shiptest_weapons/code/guns/hydra_launcher.dm)
- [modular_rimstation/shiptest_weapons/code/guns/smg.dm](modular_rimstation/shiptest_weapons/code/guns/smg.dm)
- [modular_rimstation/shiptest_weapons/code/guns/sporter.dm](modular_rimstation/shiptest_weapons/code/guns/sporter.dm)
- [modular_rimstation/shiptest_weapons/code/guns/support_controls.dm](modular_rimstation/shiptest_weapons/code/guns/support_controls.dm)
- [modular_zubbers/code/modules/projectiles/guns/ballistic/szot_jastrzab.dm](modular_zubbers/code/modules/projectiles/guns/ballistic/szot_jastrzab.dm)
- [modular_zubbers/code/modules/projectiles/guns/ballistic/szot_sdc_scope.dm](modular_zubbers/code/modules/projectiles/guns/ballistic/szot_sdc_scope.dm)
