# Бенчмарк акустики Rimstation

[benchmark.dm](benchmark.dm) измеряет время серверных операций в DreamDaemon. Один запуск выполняет пять серий на карте Minimal Runtime Station без подключённых игроков.

## Подготовка

Установите BYOND 516 и откройте PowerShell 7 в корне репозитория. Соберите ресурсы проекта командой `.\tools\build\build.bat build`. Если ресурсы уже собраны, переходите к запуску.

## Запуск

Выполните блок целиком. Он создаёт отдельную тестовую копию `tgstation.dme`, подключает бенчмарк и запускает его на закрытом локальном сервере. Если BYOND установлен в другом каталоге, измените `$byond`. Используйте `-trusted` только для кода, которому доверяете.

```powershell
$byond = 'C:\Program Files (x86)\BYOND\bin'
$run = 'acoustic_bench_' + (Get-Date -Format 'yyyyMMdd_HHmmss')
$project = 'tgstation.acoustic-bench.test'
$logDir = "data\logs\$run"

@(
    '#define FORCE_MAP "runtimestation_minimal"'
    (Get-Content -LiteralPath 'tgstation.dme' -Raw -Encoding UTF8 -ErrorAction Stop)
    '#include "tools\acoustic_bench\benchmark.dm"'
    'TEST_FOCUS(/datum/unit_test/acoustic_tracy_bench)'
) | Set-Content -LiteralPath "$project.dme" -Encoding UTF8 -ErrorAction Stop

& "$byond\dm.exe" -DCBT -DCIBUILDING -DMINIMAL_CENTCOM "$project.dme"
if ($LASTEXITCODE -ne 0) { throw 'Ошибка компиляции бенчмарка' }

Write-Output $logDir
& "$byond\dreamdaemon.exe" "$project.dmb" -close -trusted -verbose -params "log-directory=$run"
```

Дождитесь завершения DreamDaemon. В том же окне PowerShell проверьте статус и выведите измерения.

```powershell
Get-Content -LiteralPath "$logDir\clean_run.lk"
Select-String -LiteralPath "$logDir\runtime.log" -Pattern 'RZW_BENCH' |
    ForEach-Object { $_.Line }
```

Успешный запуск даёт `Success!`, одну строку с `distance` и `bands` и пять строк с номерами `n=1` … `n=5`. Если файл `clean_run.lk` отсутствует или серия неполная, проверьте `runtime.log` на `runtime error`, `FAIL` и `Test run failed` перед повторным запуском.

## Как читать результаты

Время в каждой строке указано в миллисекундах за всю серию операций в соответствующем столбце. Для среднего времени одной операции разделите значение на число повторений.

| Поле | Что измеряется |
|---|---|
| `fallback60` | 60 резервных поисков слушателей в радиусе 18,75 тайла |
| `routine100` | 100 вызовов `playsound()` в одной точке без слушателей |
| `terrain5000` | 5 000 проверок принадлежности одного тайла к пещерному ландшафту |
| `graph4` | 4 обхода графа распространения выстрела с двумя целевыми тайлами |
| `turn10` | 10 поворотов персонажа с повторным запросом одного маршрута |

Остальные поля помогают проверить, что именно выполнил движок.

- `distance` и `bands` показывают длину пути в тайлах и коэффициенты передачи низких, средних и высоких частот до дальней цели. Стенд записывает их один раз перед сериями.
- `nodes` показывает суммарное число обработанных узлов за четыре обхода графа.
- `searches` и `rooms` показывают число поисков маршрута и назначений профиля помещения за десять поворотов. Первый запрос может заполнить кэш.

## Сравнение версий

1. Запустите один и тот же `benchmark.dm` для обеих версий на одной машине, с одинаковой версией BYOND и флагами сборки. Сохраните путь к журналу каждого запуска.
2. Сверьте `distance`, `bands` и `nodes`. Если они различаются, выясните, как изменились маршрут, передача звука или объём обхода.
3. Для каждого временного поля отсортируйте пять значений и возьмите третье. Это медиана пяти серий. Снижение времени в процентах вычислите по формуле `(1 − новая медиана / исходная медиана) × 100`.
4. Сложите `searches` и `rooms` по отдельности за все пять серий, чтобы сравнить число пересчётов за 50 поворотов.

После завершения DreamDaemon можно удалить временные файлы `tgstation.acoustic-bench.test.dme`, `.dmb` и `.rsc` с тем же именем. Журналы каждого запуска остаются в `data/logs/`.
