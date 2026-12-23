# Аудит вооружения Shiptest в Rimstation

Проверена локальная ветка `feature/shiptest-weapons-port` на базе `42c21d009dd5a188f6e04cd8b67560c5b5180ce1`. Фактическая архитектура этой сборки — /tg/ с расширениями Skyrat, Zubbers и Rimstation. Для сравнения и восстановления пикселей использована та же ревизия Shiptest, из которой сделан перенос, локальная `combocat` (`e0075656113f28277bfbbfde2da60f78311757f6`). У неё есть отличия от CeladonSS13/Shiptest beta-dev, в том числе в коде стрельбы. История и исходные соответствия описаны в [INVENTORY.md](docs/shiptest_weapon_port/INVENTORY.md).

## Результат и объём

- **2040 типов** из DM-файлов модуля разрешены в собранном мире. **1818 экземпляров** предметов и снарядов созданы с вызовом `Initialize` и `update_appearance`. Проверены 403 конкретных типа `gun`, из них 260 баллистических, 139 энергетических и 4 специальных. Варианты без магазина, с разными обвесами, CTF и разряженные модели считаются отдельно.
- Также созданы 410 коробок, обойм и магазинов `ammo_box`, 241 тип `ammo_casing`, 288 снарядов, 270 контейнеров, 24 ячейки, 17 аксессуаров `shiptest_accessory`, 7 подствольных модулей, 25 образцов оборудования мехов, 86 комплектов турелей и прочие предметы. Стационарные объекты, эффекты и служебные типы учтены в реестре. Создание комплекта не проверяет работу развёрнутой установки.
- [Полный реестр](docs/shiptest_weapon_port/AUDIT_INVENTORY.csv) содержит путь, определения с номерами строк, фактического родителя, прямые и унаследованные ресурсы модуля, DMI рук и слотов, слои и параметры экземпляра. [Матрица порта](docs/shiptest_weapon_port/WEAPON_MATRIX.csv) и [граф зависимостей](docs/shiptest_weapon_port/DEPENDENCY_GRAPH.csv) дают исходные связи. Исторический статус `DEFERRED` в матрице не является результатом этого прогона.
- Отправки в GitHub и глобальной перебалансировки не было.

### Как определялся состав

Сопоставлены коммиты `a14fcdd9b02` (DMI), `1fefba4b275` (звук), `dee8d55b363` и `bf717ecbf87` (код), `fae9d4f25c4` (полигон), списки автомата выдачи и все верхнеуровневые объявления внутри `modular_rimstation/shiptest_weapons/code`. Для каждого пути стенд запрашивает `parent_type` у DreamDaemon. Это важно для `parent_type` вне текстовой ветки, например у Hydra, DRAGnet, энергетических инструментов и безгильзовых патронов. Отдельного точного соответствия в старой матрице нет у `cm82/no_mag` и `gauss/gar/suns`. Они включены по локальным определениям и наследованию.

## Исправленные дефекты

| Область | Причина и исправление |
|---|---|
| Пустые барабаны | В `start_empty` отсутствовали даже пустые позиции. При повороте цилиндр обращался к первому элементу списка нулевой длины. Восстановлено число гнёзд `max_ammo` без создания патронов. Это также исправляет создание футляров с револьверами. |
| Материалы магазинов | При вычитании стоимости боеприпасов из стандартного бюджета оставалось от −500 до 0 единиц железа. Для барабанов G36 и SKM, короба CM40 и Solarian LMG учтены корпус и стоимость 75, 80 или 100 патронов. У Solarian исправлено описание вместимости 50 → 100, реальная ёмкость сохранена. |
| Разряженные модели | Созданная ячейка уже могла быть заряжена. Пропуска `give()` было недостаточно. Общий код Shiptest разряжает `dead_cell` до подключения сокета и очищает подготовленный выстрел. В исходном снимке у 26 из 33 вариантов `empty_cell` был заряд. |
| Внутренние магазины | Переопределение `internal/give_round(R)` само заменяет стреляный патрон. Именованный аргумент `replace_spent` вызывал исключение. Убран из загрузки трубки Alof, добавлена проверка переноса одного патрона в открытый Beacon. |
| Счётчик | При открытом затворе и у оружия с несъёмным магазином патронник может ссылаться на элемент `stored_ammo`. Новый общий для HUD и аксессуара подсчёт учитывает только боевые патроны и проверяет ссылку. У Illestren 5 в магазине и 1 отдельный в патроннике, это не двойной учёт. |
| Очередь, удержание и прицел | Повторный таймер сброса задержки заменён одним на очередь в общем `process_fire`. Отдельные таймеры выстрелов сохранены. Селектор блокируется до завершения очереди. Снимаются замедления при удалении оружия, прицеливание пучковой винтовки отменяется при движении и смене руки. Обработчики экипировки объединены, конфликт повторной регистрации сигналов устранён. |
| Снятие модулей | При `forceMove` действие удалялось синхронно и обнуляло `owner`. Держатель запоминается до снятия. Сигнал оверлея снимается до обновления. Для нескольких сигналов используется `RegisterSignals`. Штатный гранатомёт Hydra и подствольный модуль не занимают одну направляющую одновременно. |
| Подствольная энергия | У встроенного оружия удалён недоступный второй предохранитель. Сохраняются проверки основного оружия. Кнопка снятия ячейки следует за её наличием, в том числе у E-40. E-50 с одним режимом не получает пустой переключатель. |
| Лазерный пулемёт с ранцем | При удалении убранного в ранец пулемёта процедура удаления ранца повторно удаляла оружие как часть содержимого. В общем родительском типе минигана связь с контейнером разрывается до удаления ранца. Вызов родительской процедуры сброса для Shiptest снимает кнопки и подписки перед возвратом в ранец. Проверены оба порядка удаления. |
| Полигон CentCom | Три определения манекенов создавали мобов до готовности мира. Маркеры откладывают создание до `LateInitialize` с исходными координатами. |
| Сборка вне оружейного модуля | До аудита сборку блокировали пустая ветка `else` у фабрикатора и неполное слияние подсистемы рассказчика. Исправлены отступы, восстановлены множители, расчёт времени и масштабирование по населению. Выбор и три теста согласованы с текущими строковыми ключами JSON, включая совместимость с прежними путями. |

В первом диагностическом запуске были 26 ошибок создания. Среди них были повторные сбои в футлярах и одна ошибка самого стенда с недостающим контекстом галлюцинации. Для этого снаряда теперь создаётся родительский эффект. Критерий удаления на стенде — переход в `QDELETED`, он не доказывает отсутствие всех долгоживущих ссылок.

## Спрайты, направления и слои

Извлечены **135 DMI, 2916 состояний и 6437 кадров с учётом направлений**. Атлас проверяет геометрию, порядок S/N/E/W и диагоналей, движение, задержки, границы видимых пикселей и наличие данных для каждого кадра. У 61 кадра полностью прозрачный альфа-канал. Среди них пустые индикаторы заряда, фазы эффектов и скрытые стороны поясных изображений. Они не заменялись автоматически. Для шести расширенных DMI подтверждено совпадение всех 154 исходных RGBA-кадров и свойств 49 ранее существовавших состояний с версией в Git. Просмотрены контактные листы и выбранные композиции. Это не покадровое визуальное тестирование всего контента в клиенте.

![Сравнение изображений из DMI](docs/shiptest_weapon_port/AUDIT_VISUALS.png)

Сравнение собрано из фактических DMI и записанных сервером состояний и смещений. Материалы отцентрированы для сравнения. В строках Mako показано южное направление спрайтов в руках. Поля с подписью «нет состояния» означают, что запрошенного сервером ключа в исходном файле не было. Клиентские цветовые матрицы, освещение и перекрытие телом здесь не моделируются.

- Базовый `dshotgun` ошибочно заменял собственные состояния Beacon, Huntsman, Roumain и кустарных двустволок. Исправлены базовый ключ и повторный суффикс обреза. Для обреза Illestren убран отсутствующий слой затвора.
- Убраны запросы лишнего `-live` для стрел, части безгильзовых патронов, гауссовских боеприпасов и шрапнели. Исправлены ключи счётчиков Cottonmouth, E-40, Claris, обоймы 7.62 и Buckshot Shuffler. Исправлены повторные стандартные слои магазинов Hydra и части пистолетов, а также состояния пусковых установок Hammer и PM-9.
- DRAGnet использует `net` и `snare` без несуществующих `_extra`. Floral выбирает одну из шести ступеней с именем режима. Дуэльный пистолет использует совместимый нативный атлас. Исправлены файлы рук у лазеров и снайперских винтовок, привязка компактного дробовика, размер кадров молота и blastcannon, ношение обреза, револьверов и длинного оружия.
- Складные приклады использовали абсолютную высоту крепления без вычитания опорной точки спрайта. Восстановлены относительные координаты для Spitter, Sidewinder, Mongrel, Resolution, Akita, Gaboon, Wasp и семейства SKM. У Spitter используется общая механика, у заменяемых прикладов исключены второй слой и повторная кнопка. При раскладывании профиль не уходит ниже нуля.
- В `mount_points.dm` координаты прицела, направляющей и дульной насадки задаются в системе координат оружия. Приоритет отдан известным точкам из `slot_offsets` донора. Для дополнительных сочетаний Rimstation использованы границы рисунка. Их точность нужно оценить на персонаже. Для Hydra точки равны (21, 24), (30, 15) и (42, 17). Смещение самого модуля вычитается при построении слоя.
- Для семи вариантов Vector, Saber, самодельного пистолета и Gauss сделаны изображения для спины. Поясной `gun` имеет две прозрачные стороны и не годится для спины. Новые ракурсы адаптированы по спрайтам соответствующего оружия и боковым профилям. Отдельно сохранено ношение Model H на поясе.

![Направления ношения Vector, Saber, Zip Pistol и Gauss, столбцы S N E W](docs/shiptest_weapon_port/AUDIT_BACK.png)

### Изменённые DMI

| Файл в `modular_rimstation/shiptest_weapons/icons` | Состояния |
|---|---|
| `completion_left_32_32.dmi`, `completion_right_32_32.dmi` | В каждом добавлены `mako`, `buster`, `speargun`, `riotgun` с четырьмя направлениями |
| `completion_worn_32_32.dmi` | `mako` в четырёх направлениях |
| `completion_remaining_loaders_32_32.dmi` | `300m-0`, `300m-1`, `300m-2`, `300m-3`, `300m-4`, `claris-sl-0` |
| `completion_platform_projectiles_32_32.dmi` | `sharplite_laser_light`, `pulse1_bl`, `cursehand1` из 15 кадров. В коде устранена лишняя цифра в `cursehand00/01` |
| `completion_encounters_32_32.dmi` | Два кадра `mine_bomb_module` для MOD. Состояние снаряда `mine_bomb` сохранено |
| Новый `carried_back.dmi` | `vector`, `saber`, `brazilpistol`, `gauss` по четыре направления |
| Новый `weapon_actions.dmi` | `semi`, `burst`, `auto`, `safe`, `live`, `hybrid`, `ammo`, `eject`, `cell`, `mod`, `detach`, `stock`, `light`, `lit`, `beam1`–`beam6`, `charge` |

[Происхождение ресурсов](docs/shiptest_weapon_port/ASSET_CREDITS.md). Добавлено 19 состояний донора, 4 адаптированных вида и 21 оригинальная иконка.

## Управление

![Иконки управления оружием](docs/shiptest_weapon_port/AUDIT_HUD.png)

Используется штатная система `item_action`. Оружие подключается через `shiptest_controls`, в том числе типы, получившие другой `parent_type`. Право на действие проверяется через слот, активную руку и стандартные ограничения владельца. Выдача и отзыв привязаны к экипировке, смене руки, сбросу, установке и снятию компонентов. Постоянного опроса оружия и пересоздания HUD нет.

| Действие | Доступность и поведение |
|---|---|
| SEMI, BURST, AUTO, HYBR | Для моделей с селектором. Значок показывает выбранный режим. У Swiss Cheese сохранена намеренно неработающая позиция DMA донора. |
| SAFE, LIVE | Отдельное состояние существующего предохранителя. Сохраняет выбранную скорострельность и различия поведения штатного и Shiptest-предохранителей. |
| SET1–SET4, E-40 | Переключаются поддерживаемые типы энергетического выстрела. В названии действия указан выбранный режим. SET5 и SET6 зарезервированы в DMI. У E-40 переключается лазерная и баллистическая подача. |
| AMMO, PWR | Проверка остатка патронов или энергии и числа выстрелов при текущем расходе. Для E-40 учитывается также ячейка, для лазерного пулемёта — питание ранца и нагрев. |
| EJECT, CELL | Снятие установленного извлекаемого магазина или ячейки. Встроенный магазин и несменная батарея такой кнопки не получают. |
| LAMP, MOD, OFF, STOCK | Свет, управление доступным модулем, снятие, приклад. Установленный прицел меняет дальность штатного Aim. Дополнительный Aim не создаётся. |

Сохранены действия в руке, вторичное взаимодействие, сочетания клавиш и обычное взаимодействие предметами. Наличие `actions` в реестре показывает созданные действия. Владелец кнопки определяется отдельно, поэтому отфильтрованное действие может оставаться в списке предмета.

## Параметры и единицы измерения

В `AUDIT_INVENTORY.csv` столбцы `fire_delay`, `burst_delay` и `delay` приведены в децисекундах. `count` у оружия означает число боевых патронов вместе с отдельным патронником. У энергетических моделей `lenses` связывает фактический тип заряда с расходом энергии. Урон, тип, скорость, дальность, пробитие и рикошеты относятся к строке `projectile_type`. Пустое поле означает отсутствие значения в данном объекте или отсутствие замера. Нуль является измеренным значением. Составные значения записаны как JSON.

Для 1 791 типа, созданного в обоих прогонах, сопоставлены заполненные поля урона, пробития, дальности, задержек, размера очереди, отдачи, разброса, веса, класса предмета, доступных слотов и расхода энергии. Расхождений по этим полям не выявлено. Случайные смещения отдельных гильз и ячеек при появлении не принимались за смещение удерживаемого оружия.

### Скорость снаряда

В исходном `code/modules/projectiles/projectile.dm` Shiptest рассчитывает число шагов как `elapsed_time_deciseconds / speed`, включая модификатор `speed_mod`. В [Rimstation](code/modules/projectiles/projectile.dm) перемещение равно `elapsed_time × SSprojectiles.pixels_per_decisecond × speed`. [Базовый масштаб](code/controllers/subsystem/processing/projectiles.dm) равен размеру клетки. Поэтому сохранённая при переносе задержка `d` переведена в скорость `1 / d`. Преобразование выполнено в 219 явных объявлениях перенесённых снарядов и в динамической ветке Spur. С учётом наследования значение `speed` изменилось у [227 типов снарядов с данными в обоих снимках](docs/shiptest_weapon_port/AUDIT_SPEED.csv). У каждого из них произведение прежнего и нового значений отличается от единицы меньше чем на 0,0001. Ещё для одного снаряда-галлюцинации удалось получить только итоговое значение. Штатный движок, родительские скорости Rimstation, урон, задержка спуска и пробитие сохранены. У мгновенных лучей путь трассировки определяется их собственной механикой.

| Образец | Было в поле `speed` | Стало, клеток за дс |
|---|---:|---:|
| 9 мм | 0,4 | 2,5 |
| 9 мм AP | 0,35 | ≈ 2,857 |
| 9 мм HP | 0,45 | ≈ 2,222 |
| .50 BMG | 0,2 | 5 |
| 80-мм артиллерийский снаряд | 3 | ≈ 0,333 |

Проверена формула и порядок скоростей на экземплярах. Результат существенно меняет время полёта по сравнению с прежним портом. Время попадания по движущейся цели и влияние сетевых задержек требуют замера в раунде.

### Сопоставление с Rimstation и предложения по балансу

- [Обычная 9 мм Rimstation](code/modules/projectiles/projectile/bullets/pistol.dm) имеет 30 урона, служебная — 20. В [переносе](modular_rimstation/shiptest_weapons/code/projectiles/9mm.dm) стандартный патрон наносит 20 при пробитии −20, AP наносит 18 при +10, HP наносит 30 при −30. Сравнить число попаданий по одинаковой броне в одиночном и автоматическом огне.
- [Штатная .50 BMG](code/modules/projectiles/projectile/bullets/sniper.dm) и [вариант Shiptest](modular_rimstation/shiptest_weapons/code/ammunition/game_ammo.dm) наносят 70 при дальности 400. Пробитие 50 и 60, скорость 2,5 и 5 соответственно. Проверить на больших дистанциях взаимодействие с унаследованными эффектами `p50`, прежде чем увеличивать доступность винтовки.
- У .410 slug и .45-70 HP по 70 урона с отрицательным пробитием. Сопоставить с обычным .45-70, у которого 50 урона и пробитие 20, с учётом времени между ручными перезарядками. Нулевая `fire_delay` у части ручного оружия сама по себе не означает неограниченный темп.
- Режим E-10 на 10000 единиц расходует полную стандартную ячейку, базовый расходует 1428. В реестре ни одна записанная стоимость выстрела не превышает ёмкость установленной ячейки. Для повторной оценки важны доступность запасных ячеек и время замены. Изменения стоимости, урона и темпа по этим предложениям не вносились.

## Проверки

Сборка выполнена локально Dream Maker 516.1689. Проверочный мир DreamDaemon использовал `runtimestation_minimal`, `CBT`, `CIBUILDING` и отдельную конфигурацию. Стенд создаёт временную копию DME. `TEST_FOCUS` присутствует только в ней, поэтому служебные напоминания о фокусе ожидаемы. Обычная сборка не включает `probe.dm`.

| Проверка | Результат |
|---|---|
| Обычная сборка с `CBT` | 0 ошибок. Два предупреждения о неиспользуемых переменных акустики. |
| Тестовая сборка | 0 ошибок. Те же два предупреждения и два предупреждения тестового режима о REFERENCE_TRACKING и loop_checks. |
| Выбранные автоматические тесты | 17 из 17 прошли на локальном сервере. |
| Runtime в проверочном мире | В итоговом прогоне нет ошибок выполнения или падений тестов. Есть фоновые предупреждения минимальной карты и недоступных внешних сервисов. |
| DMI и звуки | В проверенных начальных состояниях нет отсутствующих файлов, ключей и расхождений размеров рук и ношения. Проверены контейнеры 192 звуковых файлов. |
| Обе руки, смена активной руки | Первая рука — 403, вторая — 403. Четыре CTF проверены на двух экземплярах. |
| Передача после сброса | 399 вариантов перешли второму персонажу. Четыре CTF удаляются при сбросе. |
| Слоты | Пояс — 199, спина — 192, крепление бронежилета — 320. Слоты могут пересекаться. |
| Боеприпасы | 114 циклов извлечения и повторной установки, 60 установок в оружие без магазина, 34 загрузки пустых магазинов и барабанов. |
| Энергия | Все изначально разряженные модели готовы к выстрелу после зарядки (33 из 33). У E-40 проверены обе системы подачи. |
| Режимы | 107 вариантов с циклом переключения темпа или режима, 74 с переключением энергетических зарядов. |
| Стрельба | Зафиксирован расход патронов или энергии у **359 из 403** вариантов. Всего 556 из 561 записанных сочетаний модели и режима дали расход, включая холостые патроны молотов. Расход лазерной головки E-40 отдельно записан в `laser_cost` и в эту сумму не входит. Для остальных см. список ниже. |
| Удаление | 1818 созданных предметов и снарядов перешли в состояние QDELETED. |

### Что проверено в игре на сервере

- Общая проверка `gun_go_bang`, существующие тесты одноразового оружия и .22 LR, а также три проверки рассказчика. Отдельные тесты Shiptest проверяют две единицы оружия в разных руках, предохранитель и селекторы, батарею и магазин, прицел, фонарь, подствольную батарею и снятие модуля, складной приклад, Alof, Larker, удаление ранца и единицы скорости. В тесте Larker нажатие во время очереди отклоняется, через секунду израсходовано три патрона.
- `shiptest_inventory_probe` использует живые объекты и серверный `Trigger`. Ключи `fired` содержат номер режима энергии и состояние селектора. Значения — разница числа боевых патронов или энергии. `laser_cost` у E-40 учитывается отдельно. Пустое значение или `[]` означает, что расход не проверялся. Учтена штатная неработающая позиция HYBR у Swiss Cheese. У обеих версий Blasting Hammer вместо обычного спуска проверена процедура расхода холостого патрона при хвате двумя руками. У лазертага используется жилет нужной команды. У вариантов Instakill (3 из 3) с нулевой стоимостью подтверждён переход в задержку после выстрела. Для остальных случаев без расхода см. таблицу.
- У [дуэльного пистолета](code/modules/projectiles/guns/energy/dueling.dm) стоимость выстрела равна нулю. Без сопряжения двух пистолетов и назначения противника штатная процедура блокирует стрельбу. Полную дуэль двух персонажей стенд не проводил. Таким образом, у пяти сочетаний без расхода есть отдельные причины — режим HYBR, три Instakill и дуэльный пистолет.
- Для независимой проверки режимов сбрасывалась задержка между попытками и пополнялась ячейка. В массовой проверке отключена случайная осечка. Это проверяет путь спуска и расход. Длительное удержание кнопки мыши, интервалы автоматического огня и фактические попадания для каждого типа требуют отдельного прогона. Наличие путей звуков и структура контейнеров проверены без оценки громкости в клиенте.
- Файлы `g36.ogg` у донора и в исходном переносе содержали PCM RIFF WAVE. В модуле файл переименован в `g36.wav` без изменения байтов. Обновлены три определения для пяти вариантов G36. В 189 OGG проверены границы страниц и последняя гранула, в трёх WAV — формат и длина PCM.

### Повторение

В корне репозитория нужны PowerShell 7, BYOND, обычные зависимости проекта для запуска сервера, Python и Pillow. Скрипт работает последовательно с одним каталогом `data/weapon_audit`. Запускать только в локальной среде разработки. Обычный запуск тестового мира использует `-trusted` и штатную инициализацию игровых подсистем.

```powershell
./tools/shiptest_audit/run.ps1 -CompileOnly
./tools/shiptest_audit/run.ps1
python tools/shiptest_audit/atlas.py --sheets
```

По умолчанию используется `C:\Program Files (x86)\BYOND\bin`, путь задаётся параметром `-Bin`. Файлы `*-build.log`, `*-dd.log`, `snapshot.json`, `frames.csv` и листы PNG сохраняются в `data/weapon_audit`. Логи мира находятся в `data/logs/weapon_audit_*`. После успешного теста реестр можно повторно получить командой `python tools/shiptest_audit/inventory.py`.

## Открытые проверки

1. Интерактивный Dream Seeker не запускался. На полигоне выдавать образцы из `shiptest_weapon_test`, менять активную руку, проверять крупные и нестандартные силуэты, раскрытый и сложенный приклад, прицел, фонарь и подствольный блок во всех четырёх направлениях. Проверить положение кнопок после переключения HUD, возврат камеры, руки разных видов персонажей, вид на спине и поясе под одеждой. В приоритете новые ракурсы и крепления, восстановленные по границам спрайтов.
2. Стенд записал попытки для 363 из 403 вариантов. Для 40 вариантов замера нет. Даже при наличии замера могли быть пропущены отдельные режимы. В общей тестовой комнате исключены взрывные, площадные и некоторые специальные эффекты. Для оставшихся режимов нужны отдельные мишени и безопасный участок тестовой карты. В частности, проверить Mako, Hammer, PM-9, Panzerfaust, специальные энергоинструменты, эффекты попаданий, развёрнутые турели, артиллерию и оборудование мехов. У CTF с `DROPDEL` передача через пол невозможна по замыслу.
3. Не исчерпаны все комбинации модулей, альтернативных боеприпасов, повреждения, заклинивания и ремонта. Для E-40, Hydra и Gauss полезен длинный прогон по схеме «стрельба, смена компонента, передача, удаление» с профилировщиком. Тесты не заменяют длительный замер нагрузки и утечек.
4. В двух общих атласах рук Rimstation повторяются ключи `ioncarbine0`–`ioncarbine4`. Это отдельные нативные файлы. Изменение их порядка могло затронуть другое оружие. Пустые служебные состояния, фоновые предупреждения минимальной карты и неиспользуемые переменные акустики оставлены для отдельной проверки.
5. Выполнен целевой набор. Полный прогон CI не проводился. Полная конфигурация CI со штатным каталогом тестов отдельно скомпилирована с 0 ошибок и 4 предупреждениями. При добавлении в неё вспомогательного стенда Dream Maker 516.1689 выдавал «invalid variable» в разных неизменённых платах. Причина в компиляторе не установлена. Для прогона стенда скрипт формирует отдельный DME со штатным раннером, выбранными тестами и зависимостями. Основной каталог тестов сохранён.



## Полный перечень

В таблицах показаны полные пути всех конкретных образцов оружия. «Расход» означает, что стенд зафиксировал уменьшение боезапаса хотя бы в одном режиме. «Без замера» означает отсутствие записанной попытки для данной модели. Для выстрелов с нулевой стоимостью указано срабатывание задержки. Для молотов отдельно отмечен расход холостого патрона. Параметры отдельных режимов, исходные файлы, родительские типы, магазины, гильзы, устройства и ассеты приведены для каждого пути в [реестре CSV](docs/shiptest_weapon_port/AUDIT_INVENTORY.csv).

<details>
<summary>Баллистическое · 260</summary>

| Путь DM | Название | Стрельба |
|---|---|---|
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu` | PC-81 "Himehabu" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/no_mag` | PC-81 "Himehabu" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17` | Model 17 "Micro Target" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/empty` | Model 17 "Micro Target" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/m17/no_mag` | Model 17 "Micro Target" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/champion` | VI PHB Champion | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/champion/no_mag` | VI PHB Champion | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/cm70` | CM-70 machine pistol | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake` | MP-84 "Rattlesnake" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/cottonmouth` | MP-84m Cottonmouth | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/kingsnake` | MP-84m Kingsnake | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/kingsnake/no_mag` | MP-84m Kingsnake | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol/rattlesnake/no_mag` | MP-84 "Rattlesnake" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger` | VI PS9 Challenger | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger/commissioner` | PS-03 Commissioner | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger/commissioner/no_mag` | PS-03 Commissioner | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/challenger/no_mag` | VI PS9 Challenger | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/commissar` | Commissar | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/glock` | Glock 17 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/glock/no_mag` | Glock 17 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler` | Mauler machine pistol | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/regular` | Mauler pistol | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/mauler/regular/shiptest_ctf` | Mauler pistol | Без замера |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/asp` | BC-81 "Asp" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/asp/no_mag` | BC-81 "Asp" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/auto_elite` | Model 20 "Auto Elite" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/auto_elite/no_mag` | Model 20 "Auto Elite" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/auto_elite/pinscher` | PO-20 Pinscher | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor` | Candor | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/factory` | Candor (factory) | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/factory/no_mag` | Candor (factory) | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/no_mag` | Candor | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/candor/phenex` | HP Phenex | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23` | CM-23 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/no_mag` | CM-23 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm23/shiptest_ctf` | CM-23 | Без замера |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm357` | CM-357 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/cm357/no_mag` | CM-357 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/pistole_c` | Pistole C | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/pistole_c/no_mag` | Pistole C | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/pistole_c/old` | Pistole C | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium` | VI PH46 Podium | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium/no_mag` | VI PH46 Podium | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium/schnauzer` | P46 Schnauzer | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/podium/schnauzer/no_mag` | P46 Schnauzer | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/ringneck` | PC-76 "Ringneck" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/ringneck/indie` | Ringneck-76 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/ringneck/indie/no_mag` | Ringneck-76 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/ringneck/no_mag` | PC-76 "Ringneck" | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/usp45` | USP .45 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production/usp45/no_mag` | USP .45 | Расход |
| `/obj/item/gun/ballistic/automatic/pistol/shiptest_disposable` | disposable gun | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra` | SMR-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/dmr` | SBR-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/dmr/empty` | SBR-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/indie` | Hydra-80 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/indie/no_mag` | Hydra-80 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg` | SAW-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg/casket_mag` | SAW-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/lmg/extended` | SAW-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/no_mag` | SMR-80 "Hydra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_hydra/underbarrel_gl` | SMR-80 "Hydra" (40mm launcher) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/bockadam` | SG-60db "Bockadam" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/boomslang` | MSR-90 "Boomslang" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/boomslang/indie` | Boomslang-90 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/boomslang/indie/no_mag` | Boomslang-90 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/boomslang/no_mag` | MSR-90 "Boomslang" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/bulldog` | SG-60r "Bulldog" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/bulldog/drum` | SG-60r "Bulldog" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/bulldog/mastiff` | Mastiff Shotgun | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/bulldog/mastiff/no_mag` | Mastiff Shotgun | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/bulldog/no_mag` | SG-60r "Bulldog" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm15` | CM-15 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm15/incendiary` | CM-15 | Без замера |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm15/no_mag` | CM-15 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm40` | CM-40 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm82` | CM-82 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/elysium` | Model 82 Carbine | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/elysium/no_mag` | Model 82 Carbine | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/no_mag` | CM-82 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cm82/shiptest_ctf` | CM-82 | Без замера |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cobra` | C-20r "Cobra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie` | Cobra-20 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/indie/no_mag` | Cobra-20 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/cobra/no_mag` | C-20r "Cobra" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/dragunov` | SR-33m Dragunov sniper rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/dragunov/no_mag` | SR-33m Dragunov sniper rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/e40` | E-40 Hybrid Rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/f4` | CM-F4 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/f4/f3` | F3 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/f4/ssg04` | SsG-04 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/f4/ssg04/no_mag` | SsG-04 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/f90` | CM-F90 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/f90/saluki` | SSG-08 Saluki | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/firestorm` | HP Firestorm | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/firestorm/no_mag` | HP Firestorm | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/firestorm/pan` | HP Firestorm | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36` | G36 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36/black` | G36 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36/g36m` | G36m | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36/g36m/no_mag` | G36m | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36/no_mag` | G36 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36_sh` | G36с | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/g36_sh/no_mag` | G36с | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss` | prototype gauss rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/atelier` | Model 'Atelier' Railgun | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/claris` | Claris | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/gar` | Solar 'GAR' Carbine | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/gar/no_mag` | Solar 'GAR' Carbine | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/gar/suns` | Solar 'GAR' Carbine (SUNS) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/gar/suns/no_mag` | Solar 'GAR' Carbine (SUNS) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/model_h` | Model H | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/model_h/no_mag` | Model H | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/gauss/no_mag` | prototype gauss rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/invictus` | HP Invictus | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/invictus/empty` | HP Invictus | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/invictus/no_mag` | HP Invictus | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/invictus/old` | HP Invictus (old pattern) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/mongrel` | SKM-44v Mongrel | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/mongrel/no_mag` | SKM-44v Mongrel | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/morita` | Morita MK.I | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/morita/no_mag` | Morita MK.I | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/mower` | Mower | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5` | CM-5 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact` | CM-5c | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/compact/no_mag` | CM-5c | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/no_mag` | CM-5 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/cm5/rubber` | CM-5 (rubber-loaded) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/expedition` | VI SGL9 Expedition | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/expedition/no_mag` | VI SGL9 Expedition | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/saber` | Saber SMG | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/saber/no_mag` | Saber SMG | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/spitter` | Spitter | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/vector` | Vector carbine | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/vector/no_mag` | Vector carbine | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm/zip_pistol` | makeshift pistol | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/pounder` | Pounder | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/resolution` | VI PD46 Resolution | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/akita` | BDM-50 Akita | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/akita/no_mag` | BDM-50 Akita | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/resolution/no_mag` | VI PD46 Resolution | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/rottweiler` | KM-05 Rottweiler | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/saiga` | Saiga-410 "Saiga" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/saiga/no_mag` | Saiga-410 "Saiga" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/shredder` | Shredder | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/sidewinder` | CDW-81 "Sidewinder" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/sidewinder/no_mag` | CDW-81 "Sidewinder" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24` | SKM-24 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/chopper` | Chopper | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/cm24` | CM-24 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/cm24/no_mag` | CM-24 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/no_mag` | SKM-24 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/shiptest_ctf` | SKM-24 | Без замера |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24/skm44` | SKM-44 | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24u` | SKM-24u | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24u/drum_mag` | SKM-24u (drum magazine) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24u/extended` | SKM-24u (extended magazine) | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v` | SKM-24v | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/skm24v/no_mag` | SKM-24v | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/slammer` | Slammer | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/solar` | Solar | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/super_sporter` | Model 15 Super Sporter | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/super_sporter/empty` | Model 15 Super Sporter | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/super_sporter/no_mag` | Model 15 Super Sporter | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/swiss_cheese` | Swiss Cheese | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/taipan` | AMR-83 "Taipan" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/taipan/no_mag` | AMR-83 "Taipan" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/vickland` | Vickland | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/woodsman` | Model 23 Woodsman | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/woodsman/empty` | Model 23 Woodsman | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/woodsman/no_mag` | Model 23 Woodsman | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/wt550` | VI WT-550 Automatic Rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_smg/wt550/no_mag` | VI WT-550 Automatic Rifle | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_sporter` | Model 12 "Sporter" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_sporter/empty` | Model 12 "Sporter" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_sporter/larker` | Model 13 "Larker" | Расход |
| `/obj/item/gun/ballistic/automatic/shiptest_sporter/larker/empty` | Model 13 "Larker" | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/ashhand` | HP Ashhand | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/derringer` | .38 Derringer | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/derringer/empty` | .38 Derringer | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/derringer/gold` | Golden Derringer | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/derringer/traitor` | .357 Syndicate Derringer | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/detective` | HP Detective Special | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/detective/empty` | HP Detective Special | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/firebrand` | HP Firebrand | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/firebrand/empty` | HP Firebrand | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/golden` | Golden revolver | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/grenade_launcher` | grenade launcher | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/horizonx` | Horizon-X revolver | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/horizonx/no_mag` | Horizon-X revolver | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/montagne` | HP Montagne | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/montagne/empty` | HP Montagne | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/rhino` | VI Rhino | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/shadow` | HP Shadow | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/shadow/empty` | HP Shadow | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/viper` | R-23 "Viper" | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/viper/empty` | R-23 "Viper" | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/viper/indie` | Viper-23 | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/viper/indie/no_mag` | Viper-23 | Расход |
| `/obj/item/gun/ballistic/revolver/shiptest_service/viper/no_mag` | R-23 "Viper" | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/illestren` | HP Illestren | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/illestren/empty` | HP Illestren | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/illestren/factory` | HP Illestren | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/illestren/factory/empty` | HP Illestren | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/illestren/sawn` | HP Illestren | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/polymer` | polymer survivor rifle | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/scout` | HP Scout | Расход |
| `/obj/item/gun/ballistic/rifle/shiptest_manual/ssg669c` | SSG-669C | Расход |
| `/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer` | Hammer | Без замера |
| `/obj/item/gun/ballistic/rocketlauncher/shiptest_hammer/hedp` | Hammer-DP | Без замера |
| `/obj/item/gun/ballistic/rocketlauncher/shiptest_mako` | RR-86 "Mako" | Без замера |
| `/obj/item/gun/ballistic/rocketlauncher/shiptest_mako/light` | RR-86 "Mako" | Без замера |
| `/obj/item/gun/ballistic/rocketlauncher/shiptest_panzerfaust` | Panzerfaust XII | Без замера |
| `/obj/item/gun/ballistic/rocketlauncher/shiptest_pm9` | PML-9 | Без замера |
| `/obj/item/gun/ballistic/shotgun/automatic/combat/compact/shiptest` | compact combat shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/automatic/combat/shiptest` | combat shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/presawn/shiptest` | sawn-off double-barreled shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/presawn/shiptest/shiptest_empty` | sawn-off double-barreled shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/beacon` | HP Beacon | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/beacon/empty` | HP Beacon | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/beacon/factory` | HP Beacon | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/beacon/presawn` | HP Beacon | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/huntsman` | HP Huntsman | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/improvised` | improvised shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/improvised/sawn` | improvised shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/roumain` | HP antique double-barreled shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break/roumain/empty` | HP antique double-barreled shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_empty` | double-barreled shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_trabuco` | six-barreled "TRABUCO" shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_trabuco/force_of_nature` | Force of Nature | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer` | blasting hammer | Холостой патрон |
| `/obj/item/gun/ballistic/shotgun/shiptest_blasting_hammer/ramzislayer` | ramzislayers hammer | Холостой патрон |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/brimstone` | HP Brimstone | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/brimstone/empty` | HP Brimstone | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/buckmaster` | Model 11 "Buckmaster" | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/buckmaster/empty` | Model 11 "Buckmaster" | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/absolution` | HP Absolution | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/absolution/factory` | HP Absolution | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/conflagration` | HP Conflagration | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/conflagration/empty` | HP Conflagration | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/empty` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/factory` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/factory/presawn` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/factory/presawn/empty` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/flaming_bolt` | HP Flaming Bolt | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/flaming_bolt/empty` | HP Flaming Bolt | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/presawn` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/presawn/empty` | HP Flaming Arrow | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/pyre` | HP Pyre | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/pyre/empty` | HP Pyre | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/flaming_arrow/pyre/factory` | HP Pyre | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon` | CSG-12 "Gaboon" | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/gaboon/empty` | CSG-12 "Gaboon" | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/hellfire` | HP Hellfire | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/hellfire/empty` | HP Hellfire | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator` | VI AST12 Negotiator | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/buckshot` | VI AST12 Negotiator | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/cycler` | cycler shotgun | Расход |
| `/obj/item/gun/ballistic/shotgun/shiptest_pump/negotiator/empty` | VI AST12 Negotiator | Расход |

</details>

<details>
<summary>Энергетическое · 139</summary>

| Путь DM | Название | Стрельба |
|---|---|---|
| `/obj/item/gun/energy/laser/instakill/shiptest` | instakill rifle | Задержка после выстрела |
| `/obj/item/gun/energy/laser/instakill/shiptest/blue` | instakill rifle | Задержка после выстрела |
| `/obj/item/gun/energy/laser/instakill/shiptest/red` | instakill rifle | Задержка после выстрела |
| `/obj/item/gun/energy/shiptest/amperage` | SL X46 “Amperage” Variable Energy Blaster | Расход |
| `/obj/item/gun/energy/shiptest/amperage/empty_cell` | SL X46 “Amperage” Variable Energy Blaster | Расход |
| `/obj/item/gun/energy/shiptest/barghest` | PP20 “Barghest” APR | Расход |
| `/obj/item/gun/energy/shiptest/bg12` | Etherbor BG-12 | Расход |
| `/obj/item/gun/energy/shiptest/bg12/empty_cell` | Etherbor BG-12 | Расход |
| `/obj/item/gun/energy/shiptest/bg16` | Etherbor BG-16 | Расход |
| `/obj/item/gun/energy/shiptest/bg16/empty_cell` | Etherbor BG-16 | Расход |
| `/obj/item/gun/energy/shiptest/bgc10` | Etherbor BGC-10 | Расход |
| `/obj/item/gun/energy/shiptest/bgc10/empty_cell` | Etherbor BGC-10 | Расход |
| `/obj/item/gun/energy/shiptest/buster` | replica buster cannon | Без замера |
| `/obj/item/gun/energy/shiptest/cadejo` | PP10 “Cadejo” Energy Carbine | Расход |
| `/obj/item/gun/energy/shiptest/cadejo/empty_cell` | PP10 “Cadejo” Energy Carbine | Расход |
| `/obj/item/gun/energy/shiptest/captain_brazil` | SL X-00 Laser Gun | Без замера |
| `/obj/item/gun/energy/shiptest/chirasu` | SL X-49 'Chirasu' Energy Shotgun | Расход |
| `/obj/item/gun/energy/shiptest/cryogelida` | SL PPD-142 'Cryogelida' plasma pistol | Расход |
| `/obj/item/gun/energy/shiptest/cryogelida/empty_cell` | SL PPD-142 'Cryogelida' plasma pistol | Расход |
| `/obj/item/gun/energy/shiptest/discharger` | SL X-36 'Discharger' Energy SMG | Расход |
| `/obj/item/gun/energy/shiptest/e10` | E-10 laser pistol | Расход |
| `/obj/item/gun/energy/shiptest/e10/empty_cell` | E-10 laser pistol | Расход |
| `/obj/item/gun/energy/shiptest/e11` | E-11 hybrid energy rifle | Расход |
| `/obj/item/gun/energy/shiptest/e11/empty_cell` | E-11 hybrid energy rifle | Расход |
| `/obj/item/gun/energy/shiptest/e60` | E-60 personal defense disabler | Расход |
| `/obj/item/gun/energy/shiptest/e60/empty_cell` | E-60 personal defense disabler | Расход |
| `/obj/item/gun/energy/shiptest/ecm1` | ECM-1 | Расход |
| `/obj/item/gun/energy/shiptest/ecm50` | ECM-50 | Расход |
| `/obj/item/gun/energy/shiptest/ecm6` | ECM-6 | Расход |
| `/obj/item/gun/energy/shiptest/ember` | SL X-26 'Ember' Miniature Energy Pistol | Расход |
| `/obj/item/gun/energy/shiptest/ember/empty_cell` | SL X-26 'Ember' Miniature Energy Pistol | Расход |
| `/obj/item/gun/energy/shiptest/fuse` | SL L-204 'Fuse' Laser Carbine | Расход |
| `/obj/item/gun/energy/shiptest/hades` | SL AL655 “Hades” Assault Plasma Rifle | Расход |
| `/obj/item/gun/energy/shiptest/hades_energy` | SL AL-655 'Hades' Energy Assault Rifle | Расход |
| `/obj/item/gun/energy/shiptest/hades_energy/empty_cell` | SL AL-655 'Hades' Energy Assault Rifle | Расход |
| `/obj/item/gun/energy/shiptest/hbg7` | Etherbor HBG-7 | Расход |
| `/obj/item/gun/energy/shiptest/hbg7/empty_cell` | Etherbor HBG-7 | Расход |
| `/obj/item/gun/energy/shiptest/hbg7l` | Etherbor HBG-7L | Расход |
| `/obj/item/gun/energy/shiptest/hbg7l/empty_cell` | Etherbor HBG-7L | Расход |
| `/obj/item/gun/energy/shiptest/hbs110` | Etherbor HBS-110 | Расход |
| `/obj/item/gun/energy/shiptest/hbs110/empty_cell` | Etherbor HBS-110 | Расход |
| `/obj/item/gun/energy/shiptest/hos_brazil` | modified antique laser gun | Расход |
| `/obj/item/gun/energy/shiptest/hos_brazil/true` | modified antique laser gun | Расход |
| `/obj/item/gun/energy/shiptest/integrated_lmg` | integrated SAW-80 LMG | Расход |
| `/obj/item/gun/energy/shiptest/integrated_tac` | integrated TAC-rifle | Расход |
| `/obj/item/gun/energy/shiptest/maru` | SL X-14 'Maru' Advanced Stopping Revolver | Расход |
| `/obj/item/gun/energy/shiptest/multiphase` | SL X-01 MultiPhase Energy Gun | Расход |
| `/obj/item/gun/energy/shiptest/nanotrasen_standard` | nanotrasen-sharplite gun | Расход |
| `/obj/item/gun/energy/shiptest/ohm` | SL X26 “Ohm” Variable Energy Pistol | Расход |
| `/obj/item/gun/energy/shiptest/ohm/empty_cell` | SL X26 “Ohm” Variable Energy Pistol | Расход |
| `/obj/item/gun/energy/shiptest/parallax` | SL L-211 'Parallax' Energy Marksman Rifle | Расход |
| `/obj/item/gun/energy/shiptest/particle_debug` | particle acceleration rifle | Без замера |
| `/obj/item/gun/energy/shiptest/patriot` | SL X-10 'Patriot' Energy Carbine | Расход |
| `/obj/item/gun/energy/shiptest/patriot/empty_cell` | SL X-10 'Patriot' Energy Carbine | Расход |
| `/obj/item/gun/energy/shiptest/pyrogelida` | SL PPD-238 'Pyrogelida' plasma pistol | Без замера |
| `/obj/item/gun/energy/shiptest/pyrogelida/empty_cell` | SL PPD-238 'Pyrogelida' plasma pistol | Без замера |
| `/obj/item/gun/energy/shiptest/quemar` | VEC-07 'Quemar' Energy Shotgun | Расход |
| `/obj/item/gun/energy/shiptest/resistor` | SL L204 “Resistor” Plasma Rifle | Расход |
| `/obj/item/gun/energy/shiptest/resistor/empty_cell` | SL L204 “Resistor” Plasma Rifle | Расход |
| `/obj/item/gun/energy/shiptest/retro` | SL L-104 Laser Gun | Расход |
| `/obj/item/gun/energy/shiptest/retro/empty_cell` | SL L-104 Laser Gun | Расход |
| `/obj/item/gun/energy/shiptest/rush` | L305 “Rush” Tactical Plasma Gun | Расход |
| `/obj/item/gun/energy/shiptest/sarissa` | SL AL607 “Sarissa” Plasma Accelerator | Расход |
| `/obj/item/gun/energy/shiptest/sg8` | Etherbor SG-8 | Расход |
| `/obj/item/gun/energy/shiptest/sg8/empty_cell` | Etherbor SG-8 | Расход |
| `/obj/item/gun/energy/shiptest/sgr9` | Etherbor SGR-9 | Расход |
| `/obj/item/gun/energy/shiptest/sgr9/empty_cell` | Etherbor SGR-9 | Расход |
| `/obj/item/gun/energy/shiptest/sharplite_base` | sharplite laser gun | Расход |
| `/obj/item/gun/energy/shiptest/support/alien` | alien pistol | Расход |
| `/obj/item/gun/energy/shiptest/support/bluetag` | laser tag gun | Расход |
| `/obj/item/gun/energy/shiptest/support/captain_scatter` | scatter shot laser rifle | Расход |
| `/obj/item/gun/energy/shiptest/support/crossbow` | energy crossbow | Расход |
| `/obj/item/gun/energy/shiptest/support/decloner` | biological demolecularisor | Расход |
| `/obj/item/gun/energy/shiptest/support/dragnet` | DRAGnet | Расход |
| `/obj/item/gun/energy/shiptest/support/dueling` | dueling pistol | Нет расхода |
| `/obj/item/gun/energy/shiptest/support/e20` | E-20 mining emitter | Расход |
| `/obj/item/gun/energy/shiptest/support/e20/empty_cell` | E-20 mining emitter | Расход |
| `/obj/item/gun/energy/shiptest/support/e50` | E-50 energy emitter | Расход |
| `/obj/item/gun/energy/shiptest/support/energy_shotgun` | energy shotgun | Расход |
| `/obj/item/gun/energy/shiptest/support/floral` | floral somatoray | Расход |
| `/obj/item/gun/energy/shiptest/support/gravity` | one-point gravitational manipulator | Без замера |
| `/obj/item/gun/energy/shiptest/support/hitscan_pistol` | experimental laser gun | Расход |
| `/obj/item/gun/energy/shiptest/support/hybrid_taser` | hybrid taser | Расход |
| `/obj/item/gun/energy/shiptest/support/hybrid_taser/empty_cell` | hybrid taser | Расход |
| `/obj/item/gun/energy/shiptest/support/ion_carbine` | ion carbine | Без замера |
| `/obj/item/gun/energy/shiptest/support/ion_carbine/empty_cell` | ion carbine | Без замера |
| `/obj/item/gun/energy/shiptest/support/ion_rifle` | ion rifle | Без замера |
| `/obj/item/gun/energy/shiptest/support/ion_rifle/empty_cell` | ion rifle | Без замера |
| `/obj/item/gun/energy/shiptest/support/kinetic` | kinetic accelerator | Без замера |
| `/obj/item/gun/energy/shiptest/support/laser_cannon` | accelerator laser cannon | Расход |
| `/obj/item/gun/energy/shiptest/support/laser_cannon/empty_cell` | accelerator laser cannon | Расход |
| `/obj/item/gun/energy/shiptest/support/laser_gatling` | laser gatling gun | Расход |
| `/obj/item/gun/energy/shiptest/support/meteor_gun` | meteor gun | Без замера |
| `/obj/item/gun/energy/shiptest/support/meteor_pen` | meteor pen | Без замера |
| `/obj/item/gun/energy/shiptest/support/mind_flayer` | Mind Flayer | Без замера |
| `/obj/item/gun/energy/shiptest/support/mini_crossbow` | mini energy crossbow | Расход |
| `/obj/item/gun/energy/shiptest/support/nuclear` | advanced energy gun | Расход |
| `/obj/item/gun/energy/shiptest/support/particle_rifle` | particle acceleration rifle | Без замера |
| `/obj/item/gun/energy/shiptest/support/plasma_cutter` | plasma cutter | Без замера |
| `/obj/item/gun/energy/shiptest/support/plasma_cutter_advanced` | advanced plasma cutter | Без замера |
| `/obj/item/gun/energy/shiptest/support/practice_laser` | practice laser gun | Расход |
| `/obj/item/gun/energy/shiptest/support/proto_kinetic` | proto-kinetic accelerator | Без замера |
| `/obj/item/gun/energy/shiptest/support/pulse` | pulse rifle | Расход |
| `/obj/item/gun/energy/shiptest/support/pulse/prize` | pulse rifle | Расход |
| `/obj/item/gun/energy/shiptest/support/pulse_carbine` | pulse carbine | Расход |
| `/obj/item/gun/energy/shiptest/support/pulse_destroyer` | pulse destroyer | Без замера |
| `/obj/item/gun/energy/shiptest/support/pulse_pistol` | pulse pistol | Расход |
| `/obj/item/gun/energy/shiptest/support/rd_pdw` | research director's PDW | Расход |
| `/obj/item/gun/energy/shiptest/support/redtag` | laser tag gun | Расход |
| `/obj/item/gun/energy/shiptest/support/scatter_laser` | scatter laser gun | Расход |
| `/obj/item/gun/energy/shiptest/support/service_disabler` | disabler | Расход |
| `/obj/item/gun/energy/shiptest/support/service_disabler/empty_cell` | disabler | Расход |
| `/obj/item/gun/energy/shiptest/support/service_egun` | energy rifle | Расход |
| `/obj/item/gun/energy/shiptest/support/service_egun/empty_cell` | energy rifle | Расход |
| `/obj/item/gun/energy/shiptest/support/service_taser` | taser gun | Расход |
| `/obj/item/gun/energy/shiptest/support/slowpoke` | Slowpoke | Расход |
| `/obj/item/gun/energy/shiptest/support/snare_launcher` | Energy Snare Launcher | Расход |
| `/obj/item/gun/energy/shiptest/support/temperature` | temperature gun | Без замера |
| `/obj/item/gun/energy/shiptest/support/temperature_security` | security temperature gun | Без замера |
| `/obj/item/gun/energy/shiptest/support/tesla_cannon` | tesla cannon | Без замера |
| `/obj/item/gun/energy/shiptest/support/wormhole` | bluespace wormhole projector | Без замера |
| `/obj/item/gun/energy/shiptest/support/xray` | X-ray laser gun | Без замера |
| `/obj/item/gun/energy/shiptest/surge` | SL L201 “Surge” Marksman Plasma Rifle | Расход |
| `/obj/item/gun/energy/shiptest/vga5` | Etherbor VG-A5 | Расход |
| `/obj/item/gun/energy/shiptest/vga5/empty_cell` | Etherbor VG-A5 | Расход |
| `/obj/item/gun/energy/shiptest/vgf3` | Etherbor VG-F3 | Расход |
| `/obj/item/gun/energy/shiptest/vgf3/empty_cell` | Etherbor VG-F3 | Расход |
| `/obj/item/gun/energy/shiptest/volt` | SL X12 “Volt” Variable Energy Carbine | Расход |
| `/obj/item/gun/energy/shiptest/volt/empty_cell` | SL X12 “Volt” Variable Energy Carbine | Расход |
| `/obj/item/gun/energy/shiptest/vuelo` | VEC-04 'Vuelo' Energy SMG | Расход |
| `/obj/item/gun/energy/shiptest/wasp` | Wasp | Расход |
| `/obj/item/gun/energy/shiptest/wasp/empty_cell` | Wasp | Расход |
| `/obj/item/gun/energy/shiptest/x00` | SL X-00 Laser Gun | Без замера |
| `/obj/item/gun/energy/shiptest/x11` | X11 Advanced Stopping Pistol | Расход |
| `/obj/item/gun/energy/shiptest/yari` | SL X01 “Yari” Heavy Variable Pistol | Расход |
| `/obj/item/gun/energy/shiptest/yari/empty_cell` | SL X01 “Yari” Heavy Variable Pistol | Расход |
| `/obj/item/gun/energy/shiptest/yari_brazil` | modified antique laser gun | Расход |
| `/obj/item/gun/energy/shiptest/yari_brazil/true` | modified antique laser gun | Расход |
| `/obj/item/gun/energy/shiptest/zeta` | SL X-45 | Расход |

</details>

<details>
<summary>Прочее переносное · 4</summary>

| Путь DM | Название | Стрельба |
|---|---|---|
| `/obj/item/gun/blastcannon/shiptest_debug` | blast cannon | Без замера |
| `/obj/item/gun/chem/shiptest` | reagent gun | Без замера |
| `/obj/item/gun/grenadelauncher/shiptest` | grenade launcher | Без замера |
| `/obj/item/gun/medbeam/shiptest` | Medical Beamgun | Без замера |

</details>

<details>
<summary>Дополнительные изделия, комплекты, механизмы и базовые пути оружия</summary>

- `/obj/item/gun/ballistic`
- `/obj/item/gun/ballistic/automatic/pistol/shiptest`
- `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable`
- `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/himehabu/underbarrel`
- `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm`
- `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/nine_mm/burst_pistol`
- `/obj/item/gun/ballistic/automatic/pistol/shiptest/serviceable/production`
- `/obj/item/gun/ballistic/automatic/shiptest_smg`
- `/obj/item/gun/ballistic/automatic/shiptest_smg/nine_mm`
- `/obj/item/gun/ballistic/revolver/grenadelauncher/shiptest_hydra`
- `/obj/item/gun/ballistic/revolver/shiptest_service`
- `/obj/item/gun/ballistic/rifle/shiptest_manual`
- `/obj/item/gun/ballistic/shotgun/doublebarrel/shiptest_break`
- `/obj/item/gun/ballistic/shotgun/shiptest_pump`
- `/obj/item/gun/ballistic/shotgun/shiptest_underbarrel`
- `/obj/item/gun/ballistic/shotgun/shiptest_underbarrel/grenadelauncher`
- `/obj/item/gun/energy/shiptest`
- `/obj/item/gun/energy/shiptest/support`
- `/obj/item/gun/energy/shiptest/support/e40_laser_head`
- `/obj/item/gun/energy/shiptest/support/underbarrel_e50`
- `/obj/item/gun/energy/shiptest/support/underbarrel_egun`
- `/obj/item/gun/energy/shiptest_chrono`
- `/obj/item/gun/grenadelauncher/shiptest/underbarrel`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/carbine/shiptest_carbine`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/banana_mortar/bombanana/shiptest_bombanana`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/banana_mortar/shiptest_banana_mortar`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/clusterbang/shiptest_clusterbang`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/shiptest_flashbang`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/flashbang/tearstache/shiptest_tearstache`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/mousetrap_mortar/shiptest_mousetrap_mortar`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/launcher/punching_glove/shiptest_punching_glove`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/lmg/shiptest_lmg`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/lmg/shiptest_mounted`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/breaching/shiptest_breaching`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/shiptest_missile_rack`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/missile_rack/shiptest_tank`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/railgun`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/scattershot/shiptest_scattershot`
- `/obj/item/mecha_parts/mecha_equipment/weapon/ballistic/silenced/shiptest_silenced`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/ion/shiptest_ion`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_carbine`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/laser/shiptest_laser`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/mecha_kineticgun/shiptest_mecha_kineticgun`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/plasma/shiptest_plasma`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/pulse/shiptest_pulse`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/taser/shiptest_taser`
- `/obj/item/mecha_parts/mecha_equipment/weapon/energy/tesla/shiptest_tesla`
- `/obj/item/mecha_parts/mecha_equipment/weapon/honker/shiptest_honker`
- `/obj/item/minigunpack/shiptest`
- `/obj/item/mod/module/shiptest_mining_bomb`
- `/obj/item/mod/module/tem/shiptest_handheld`
- `/obj/item/pneumatic_cannon/speargun`
- `/obj/item/shiptest_accessory`
- `/obj/item/shiptest_accessory/alof`
- `/obj/item/shiptest_accessory/ammo_counter`
- `/obj/item/shiptest_accessory/energy_bayonet`
- `/obj/item/shiptest_accessory/folding_stock`
- `/obj/item/shiptest_accessory/folding_stock/discharger`
- `/obj/item/shiptest_accessory/folding_stock/discharger_inteq`
- `/obj/item/shiptest_accessory/folding_stock/gaboon`
- `/obj/item/shiptest_accessory/folding_stock/inteq`
- `/obj/item/shiptest_accessory/folding_stock/pgfpdw`
- `/obj/item/shiptest_accessory/folding_stock/resolution`
- `/obj/item/shiptest_accessory/folding_stock/resolution_inteq`
- `/obj/item/shiptest_accessory/folding_stock/sidewinder`
- `/obj/item/shiptest_accessory/folding_stock/spitter`
- `/obj/item/shiptest_accessory/folding_stock/wasp`
- `/obj/item/shiptest_accessory/long_scope`
- `/obj/item/shiptest_accessory/scope`
- `/obj/item/shiptest_accessory/scope/old`
- `/obj/item/shiptest_artillery_kit`
- `/obj/item/shiptest_artillery_kit/howitzer`
- `/obj/item/shiptest_artillery_kit/mortar`
- `/obj/item/shiptest_artillery_kit/vls`
- `/obj/item/shiptest_artillery_shell`
- `/obj/item/shiptest_artillery_shell/airburst`
- `/obj/item/shiptest_artillery_shell/flare`
- `/obj/item/shiptest_artillery_shell/he`
- `/obj/item/shiptest_artillery_shell/howitzer`
- `/obj/item/shiptest_artillery_shell/howitzer/airburst`
- `/obj/item/shiptest_artillery_shell/howitzer/flare`
- `/obj/item/shiptest_artillery_shell/howitzer/he`
- `/obj/item/shiptest_artillery_shell/howitzer/incendiary`
- `/obj/item/shiptest_artillery_shell/howitzer/smoke`
- `/obj/item/shiptest_artillery_shell/incendiary`
- `/obj/item/shiptest_artillery_shell/rocket/he`
- `/obj/item/shiptest_artillery_shell/rocket/incendiary`
- `/obj/item/shiptest_artillery_shell/smoke`
- `/obj/item/shiptest_broken_missile`
- `/obj/item/shiptest_cm23_laser_sight`
- `/obj/item/shiptest_hognose`
- `/obj/item/shiptest_hydra_launcher`
- `/obj/item/shiptest_m17_barrel`
- `/obj/item/shiptest_ted_pack`
- `/obj/item/shiptest_turret_kit`
- `/obj/item/shiptest_turret_kit/manned`
- `/obj/item/shiptest_turret_kit/manned_elysium`
- `/obj/item/shiptest_turret_kit/manned_hmg`
- `/obj/item/shiptest_turret_kit/manned_ultimate`
- `/obj/item/shiptest_turret_kit/megabot_nanotrasen`
- `/obj/item/shiptest_turret_kit/megabot_sharplite`
- `/obj/item/shiptest_turret_kit/ruin`
- `/obj/item/shiptest_turret_kit/ruin_burst`
- `/obj/item/shiptest_turret_kit/ruin_cave_base`
- `/obj/item/shiptest_turret_kit/ruin_frontiersmen`
- `/obj/item/shiptest_turret_kit/ruin_frontiersmen_heavy`
- `/obj/item/shiptest_turret_kit/ruin_frontiersmen_light`
- `/obj/item/shiptest_turret_kit/ruin_nanotrasen`
- `/obj/item/shiptest_turret_kit/ruin_nanotrasen_heavy`
- `/obj/item/shiptest_turret_kit/ruin_nanotrasen_light`
- `/obj/item/shiptest_turret_kit/ruin_nanotrasen_light_sniper`
- `/obj/item/shiptest_turret_kit/ruin_ramzi`
- `/obj/item/shiptest_turret_kit/ruin_ramzi_heavy`
- `/obj/item/shiptest_turret_kit/ruin_ramzi_light`
- `/obj/item/shiptest_turret_kit/ruin_ramzi_super_heavy`
- `/obj/item/shiptest_turret_kit/ruin_warra`
- `/obj/item/shiptest_turret_kit/ruin_warra_heavy`
- `/obj/item/shiptest_turret_kit/ruin_warra_light`
- `/obj/item/shiptest_turret_kit/ruin_warra_light_sniper`
- `/obj/item/shiptest_turret_kit/ship`
- `/obj/item/shiptest_turret_kit/ship_ballistic`
- `/obj/item/shiptest_turret_kit/ship_clip`
- `/obj/item/shiptest_turret_kit/ship_clip_heavy`
- `/obj/item/shiptest_turret_kit/ship_clip_light`
- `/obj/item/shiptest_turret_kit/ship_elysium`
- `/obj/item/shiptest_turret_kit/ship_elysium_heavy`
- `/obj/item/shiptest_turret_kit/ship_elysium_light`
- `/obj/item/shiptest_turret_kit/ship_frontiersmen`
- `/obj/item/shiptest_turret_kit/ship_frontiersmen_heavy`
- `/obj/item/shiptest_turret_kit/ship_frontiersmen_light`
- `/obj/item/shiptest_turret_kit/ship_hardliners`
- `/obj/item/shiptest_turret_kit/ship_hardliners_heavy`
- `/obj/item/shiptest_turret_kit/ship_hardliners_light`
- `/obj/item/shiptest_turret_kit/ship_inteq`
- `/obj/item/shiptest_turret_kit/ship_inteq_heavy`
- `/obj/item/shiptest_turret_kit/ship_inteq_light`
- `/obj/item/shiptest_turret_kit/ship_inteq_point_defence`
- `/obj/item/shiptest_turret_kit/ship_nanotrasen`
- `/obj/item/shiptest_turret_kit/ship_nanotrasen_heavy`
- `/obj/item/shiptest_turret_kit/ship_nanotrasen_light`
- `/obj/item/shiptest_turret_kit/ship_nanotrasen_light_mining_base`
- `/obj/item/shiptest_turret_kit/ship_nanotrasen_pulse`
- `/obj/item/shiptest_turret_kit/ship_ngr`
- `/obj/item/shiptest_turret_kit/ship_ngr_heavy`
- `/obj/item/shiptest_turret_kit/ship_ngr_light`
- `/obj/item/shiptest_turret_kit/ship_pgf`
- `/obj/item/shiptest_turret_kit/ship_pgf_heavy`
- `/obj/item/shiptest_turret_kit/ship_pgf_light`
- `/obj/item/shiptest_turret_kit/ship_ramzi`
- `/obj/item/shiptest_turret_kit/ship_ramzi_heavy`
- `/obj/item/shiptest_turret_kit/ship_ramzi_light`
- `/obj/item/shiptest_turret_kit/ship_ramzi_super_heavy`
- `/obj/item/shiptest_turret_kit/ship_solcon`
- `/obj/item/shiptest_turret_kit/ship_solcon_lance`
- `/obj/item/shiptest_turret_kit/ship_solcon_slug`
- `/obj/item/shiptest_turret_kit/ship_solfed`
- `/obj/item/shiptest_turret_kit/ship_solfed_heavy`
- `/obj/item/shiptest_turret_kit/ship_solfed_light`
- `/obj/item/shiptest_turret_kit/ship_syndicate_ballistic`
- `/obj/item/shiptest_turret_kit/ship_syndicate_ballistic_heavy`
- `/obj/item/shiptest_turret_kit/ship_syndicate_ballistic_light`
- `/obj/item/shiptest_turret_kit/ship_syndicate_weak`
- `/obj/item/shiptest_turret_kit/ship_warra`
- `/obj/item/shiptest_turret_kit/ship_warra_heavy`
- `/obj/item/shiptest_turret_kit/ship_warra_light`
- `/obj/item/shiptest_turret_kit/ship_warra_light_mining_base`
- `/obj/item/shiptest_turret_kit/ship_warra_pulse`
- `/obj/item/shiptest_turret_kit/ship_weak`
- `/obj/item/shiptest_turret_kit/spotlight`
- `/obj/item/shiptest_turret_kit/syndicate_assault_pod_4_36x30mm`
- `/obj/item/shiptest_turret_kit/syndicate_exterior_7_62mm`
- `/obj/item/shiptest_turret_kit/syndicate_grenade_40mm`
- `/obj/item/shiptest_turret_kit/syndicate_interior_45`
- `/obj/item/shiptest_turret_kit/syndicate_no_access`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_assault_pod_4_36x30mm`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_energy`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_energy_heavy`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_energy_raven`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_exterior_7_62mm`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_grenade_40mm`
- `/obj/item/shiptest_turret_kit/syndicate_no_access_interior_45`
- `/obj/item/shiptest_underbarrel`
- `/obj/item/shiptest_underbarrel/e50`
- `/obj/item/shiptest_underbarrel/egun`
- `/obj/item/shiptest_underbarrel/flamethrower`
- `/obj/item/shiptest_underbarrel/flare`
- `/obj/item/shiptest_underbarrel/launch40`
- `/obj/item/shiptest_underbarrel/riot`
- `/obj/item/shiptest_underbarrel/shotgun`
- `/obj/item/throwing_star/magspear`
- `/obj/machinery/deployable_turret/elysium/shiptest`
- `/obj/machinery/deployable_turret/spotlight/shiptest`
- `/obj/machinery/porta_turret/shiptest`
- `/obj/machinery/porta_turret/shiptest/megabot_nanotrasen`
- `/obj/machinery/porta_turret/shiptest/megabot_sharplite`
- `/obj/machinery/porta_turret/shiptest/ruin`
- `/obj/machinery/porta_turret/shiptest/ruin/burst`
- `/obj/machinery/porta_turret/shiptest/ruin/cave_base`
- `/obj/machinery/porta_turret/shiptest/ruin/frontiersmen`
- `/obj/machinery/porta_turret/shiptest/ruin/frontiersmen/heavy`
- `/obj/machinery/porta_turret/shiptest/ruin/frontiersmen/light`
- `/obj/machinery/porta_turret/shiptest/ruin/nanotrasen`
- `/obj/machinery/porta_turret/shiptest/ruin/nanotrasen/heavy`
- `/obj/machinery/porta_turret/shiptest/ruin/nanotrasen/light`
- `/obj/machinery/porta_turret/shiptest/ruin/nanotrasen/light/sniper`
- `/obj/machinery/porta_turret/shiptest/ruin/ramzi`
- `/obj/machinery/porta_turret/shiptest/ruin/ramzi/heavy`
- `/obj/machinery/porta_turret/shiptest/ruin/ramzi/light`
- `/obj/machinery/porta_turret/shiptest/ruin/ramzi/super_heavy`
- `/obj/machinery/porta_turret/shiptest/ruin/warra`
- `/obj/machinery/porta_turret/shiptest/ruin/warra/heavy`
- `/obj/machinery/porta_turret/shiptest/ruin/warra/light`
- `/obj/machinery/porta_turret/shiptest/ruin/warra/light/sniper`
- `/obj/machinery/porta_turret/shiptest/ship`
- `/obj/machinery/porta_turret/shiptest/ship/ballistic`
- `/obj/machinery/porta_turret/shiptest/ship/clip`
- `/obj/machinery/porta_turret/shiptest/ship/clip/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/clip/light`
- `/obj/machinery/porta_turret/shiptest/ship/elysium`
- `/obj/machinery/porta_turret/shiptest/ship/elysium/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/elysium/light`
- `/obj/machinery/porta_turret/shiptest/ship/frontiersmen`
- `/obj/machinery/porta_turret/shiptest/ship/frontiersmen/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/frontiersmen/light`
- `/obj/machinery/porta_turret/shiptest/ship/hardliners`
- `/obj/machinery/porta_turret/shiptest/ship/hardliners/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/hardliners/light`
- `/obj/machinery/porta_turret/shiptest/ship/inteq`
- `/obj/machinery/porta_turret/shiptest/ship/inteq/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/inteq/light`
- `/obj/machinery/porta_turret/shiptest/ship/inteq/point_defence`
- `/obj/machinery/porta_turret/shiptest/ship/nanotrasen`
- `/obj/machinery/porta_turret/shiptest/ship/nanotrasen/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/nanotrasen/light`
- `/obj/machinery/porta_turret/shiptest/ship/nanotrasen/light/mining_base`
- `/obj/machinery/porta_turret/shiptest/ship/nanotrasen/pulse`
- `/obj/machinery/porta_turret/shiptest/ship/ngr`
- `/obj/machinery/porta_turret/shiptest/ship/ngr/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/ngr/light`
- `/obj/machinery/porta_turret/shiptest/ship/pgf`
- `/obj/machinery/porta_turret/shiptest/ship/pgf/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/pgf/light`
- `/obj/machinery/porta_turret/shiptest/ship/ramzi`
- `/obj/machinery/porta_turret/shiptest/ship/ramzi/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/ramzi/light`
- `/obj/machinery/porta_turret/shiptest/ship/ramzi/super_heavy`
- `/obj/machinery/porta_turret/shiptest/ship/solcon`
- `/obj/machinery/porta_turret/shiptest/ship/solcon/lance`
- `/obj/machinery/porta_turret/shiptest/ship/solcon/slug`
- `/obj/machinery/porta_turret/shiptest/ship/solfed`
- `/obj/machinery/porta_turret/shiptest/ship/solfed/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/solfed/light`
- `/obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic`
- `/obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/syndicate/ballistic/light`
- `/obj/machinery/porta_turret/shiptest/ship/syndicate/weak`
- `/obj/machinery/porta_turret/shiptest/ship/warra`
- `/obj/machinery/porta_turret/shiptest/ship/warra/heavy`
- `/obj/machinery/porta_turret/shiptest/ship/warra/light`
- `/obj/machinery/porta_turret/shiptest/ship/warra/light/mining_base`
- `/obj/machinery/porta_turret/shiptest/ship/warra/pulse`
- `/obj/machinery/porta_turret/shiptest/ship/weak`
- `/obj/machinery/porta_turret/shiptest/syndicate/assault_pod_4_36x30mm`
- `/obj/machinery/porta_turret/shiptest/syndicate/exterior_7_62mm`
- `/obj/machinery/porta_turret/shiptest/syndicate/grenade_40mm`
- `/obj/machinery/porta_turret/shiptest/syndicate/interior_45`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/assault_pod_4_36x30mm`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/energy`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/energy/heavy`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/energy/raven`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/exterior_7_62mm`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/grenade_40mm`
- `/obj/machinery/porta_turret/shiptest/syndicate/no_access/interior_45`
- `/obj/machinery/power/emitter/energycannon/shiptest_ctf`
- `/obj/machinery/shiptest_artillery`
- `/obj/machinery/shiptest_artillery/mortar`
- `/obj/machinery/shiptest_artillery/vls`
- `/obj/machinery/vending/shiptest_weapon_test`
- `/obj/structure/chrono_field/shiptest`
- `/obj/structure/shiptest_mining_charge`

</details>

## Изменённые файлы

- `WEAPON_AUDIT.md`
- `_maps/map_files/generic/CentCom.dmm`
- `code/datums/components/seclight_attachable.dm`
- `code/modules/projectiles/gun.dm`
- `code/modules/projectiles/guns/ballistic.dm`
- `code/modules/projectiles/guns/energy.dm`
- `code/modules/projectiles/guns/energy/laser_gatling.dm`
- `code/modules/unit_tests/_unit_tests.dm`
- `docs/shiptest_weapon_port/ASSET_CREDITS.md`
- `docs/shiptest_weapon_port/AUDIT_BACK.png`
- `docs/shiptest_weapon_port/AUDIT_HUD.png`
- `docs/shiptest_weapon_port/AUDIT_INVENTORY.csv`
- `docs/shiptest_weapon_port/AUDIT_SPEED.csv`
- `docs/shiptest_weapon_port/AUDIT_VISUALS.png`
- `modular_rimstation/code/modules/colony_campaign/tests/storyteller.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/10mm.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/46mm.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/556x42.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_artillery.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_encounters.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_payloads.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_platform_ammo.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_remaining_ammo.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_remaining_projectiles.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/completion_special.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/electromagnetic_lenses.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_a308.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_a357.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_a44roum.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_a65clip.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_a762_40.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_a8_50r.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_c45.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/field_c57x39mm.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/game_ammo.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/handgun.dm`
- `modular_rimstation/shiptest_weapons/code/ammunition/support_energy.dm`
- `modular_rimstation/shiptest_weapons/code/guns/9mm_pistols.dm`
- `modular_rimstation/shiptest_weapons/code/guns/9mm_smgs.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_accessory_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_attachment_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_handheld.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_launcher_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_launchers.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_payload_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_special.dm`
- `modular_rimstation/shiptest_weapons/code/guns/completion_underbarrels.dm`
- `modular_rimstation/shiptest_weapons/code/guns/controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/electromagnetic_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/electromagnetic_energy_base.dm`
- `modular_rimstation/shiptest_weapons/code/guns/electromagnetic_gauss.dm`
- `modular_rimstation/shiptest_weapons/code/guns/electromagnetic_socket.dm`
- `modular_rimstation/shiptest_weapons/code/guns/field_45.dm`
- `modular_rimstation/shiptest_weapons/code/guns/field_57.dm`
- `modular_rimstation/shiptest_weapons/code/guns/game_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/game_manual.dm`
- `modular_rimstation/shiptest_weapons/code/guns/game_revolvers.dm`
- `modular_rimstation/shiptest_weapons/code/guns/game_rifles.dm`
- `modular_rimstation/shiptest_weapons/code/guns/game_shotguns.dm`
- `modular_rimstation/shiptest_weapons/code/guns/handgun.dm`
- `modular_rimstation/shiptest_weapons/code/guns/hydra.dm`
- `modular_rimstation/shiptest_weapons/code/guns/hydra_launcher.dm`
- `modular_rimstation/shiptest_weapons/code/guns/mount_points.dm`
- `modular_rimstation/shiptest_weapons/code/guns/production_10mm.dm`
- `modular_rimstation/shiptest_weapons/code/guns/production_46mm.dm`
- `modular_rimstation/shiptest_weapons/code/guns/production_9mm.dm`
- `modular_rimstation/shiptest_weapons/code/guns/production_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/smg.dm`
- `modular_rimstation/shiptest_weapons/code/guns/sporter.dm`
- `modular_rimstation/shiptest_weapons/code/guns/support_controls.dm`
- `modular_rimstation/shiptest_weapons/code/guns/support_other.dm`
- `modular_rimstation/shiptest_weapons/code/guns/support_pulse_ion.dm`
- `modular_rimstation/shiptest_weapons/code/guns/support_service.dm`
- `modular_rimstation/shiptest_weapons/code/guns/support_specialist.dm`
- `modular_rimstation/shiptest_weapons/code/magazines/9mm.dm`
- `modular_rimstation/shiptest_weapons/code/magazines/field.dm`
- `modular_rimstation/shiptest_weapons/code/magazines/game_feeds.dm`
- `modular_rimstation/shiptest_weapons/code/projectiles/9mm.dm`
- `modular_rimstation/shiptest_weapons/code/projectiles/handgun.dm`
- `modular_rimstation/shiptest_weapons/code/test_vendor.dm`
- `modular_rimstation/shiptest_weapons/code/tests/controls.dm`
- `modular_rimstation/shiptest_weapons/icons/carried_back.dmi`
- `modular_rimstation/shiptest_weapons/icons/completion_encounters_32_32.dmi`
- `modular_rimstation/shiptest_weapons/icons/completion_left_32_32.dmi`
- `modular_rimstation/shiptest_weapons/icons/completion_platform_projectiles_32_32.dmi`
- `modular_rimstation/shiptest_weapons/icons/completion_remaining_loaders_32_32.dmi`
- `modular_rimstation/shiptest_weapons/icons/completion_right_32_32.dmi`
- `modular_rimstation/shiptest_weapons/icons/completion_worn_32_32.dmi`
- `modular_rimstation/shiptest_weapons/icons/weapon_actions.dmi`
- `modular_rimstation/shiptest_weapons/sound/g36.ogg` (прежнее имя звука G36)
- `modular_rimstation/shiptest_weapons/sound/g36.wav`
- `modular_skyrat/modules/colony_fabricator/code/colony_fabricator.dm`
- `modular_skyrat/modules/gun_safety/code/safety_component.dm`
- `modular_zubbers/code/modules/storyteller/gamemode.dm`
- `tgstation.dme`
- `tools/shiptest_audit/atlas.py`
- `tools/shiptest_audit/inventory.py`
- `tools/shiptest_audit/probe.dm`
- `tools/shiptest_audit/run.ps1`
