# AGENTS.md — русская локализация Sellswords Updated 9.1.5 для Battle Brothers

Краткая шпаргалка для агента, который продолжает работу в этом репозитории.

## Суть проекта

Перевод мода **Sellswords Updated 9.1.5** (аддон к Legends 20.0.10, Battle Brothers 1.5.2.3)
на русский через **Rosetta 0.6.0** (перехват строк в рантайме, моды не патчатся).
`mod_legends_ru` — **мягкая зависимость**: общие с Legends строки зашиты в наш корпус,
пак работает и без него.

## Раскладка

| Что | Где |
|---|---|
| Корпус (источник правды) | `corpus/mod_sellswords_ru.nut` |
| Глоссарий (унаследован от Legends RU + термины SSU) | `glossary/glossary.tsv` |
| Инструкция для перевода партий | `work/BRIEF.md` |
| Партии в работе (в `.gitignore`) | `work/batches*/NNNN.nut` + `NNNN.orig.nut` |
| Исходник мода (распакованный release-zip 9.1.5) | `upstream/sellswords-9.1.5/` (в `.gitignore`) |
| Исходники пака | `pack/` (preload, `ssu_ru.nut`, `msu_ru.js`; `rosetta_ru.nut` генерится при сборке) |
| Сборка и логи | `build/` (в `.gitignore`) |
| Инструменты | `tools/ssbru.py`, `tools/scan_strings.py` |
| Rosetta 0.6.0 (вендор) | `vendor/rosetta/` (не править) |

## Окружение (Windows)

- Python 3.10+ (проверено на 3.12), внешних зависимостей нет. Команды запускать с `PYTHONUTF8=1`
  (или `python -X utf8`), иначе русский вывод ломается в cp1251-консоли.
- Папка игры (data): `D:\SteamLibrary\steamapps\common\Battle Brothers\data`;
  путь для `build --install` задаётся переменной `BB_DATA`.
- В `data` уже стоят: `mod_hooks-21.1.zip`, `mod_modern_hooks-0.7.0.zip`, `mod_msu-1.9.0.zip`,
  `mod_stdlib-2.7.zip`, `mod_rosetta-0.6.0.zip`, `mod_legends-20.0.10.zip`,
  `mod_legends-assets-20.0.9.zip`, `mod_legends_ru-0.1.0.zip`.
  Для тестов туда же кладётся `mod_sellswords_updated_9.1.5.zip` и наш `mod_sellswords_ru-*.zip`.
- **Игру самостоятельно не запускать** — просить пользователя запустить через Steam и проверить
  `<Документы>/Battle Brothers/log.html` (`rosetta: Adding N ru pairs in mod_sellswords`,
  отсутствие `Script Error`).

## Как устроен перевод SSU

1. **Rosetta-корпус** (`rosetta_ru.nut` из `corpus/`): пары `en → ru`, `mod = {id = "mod_sellswords",
   version = "9.1.5"}`. Ловит всё, что показывается на границе UI.
2. **`pack/mod_sellswords_ru/ssu_ru.nut`** — выполняется в `mod.queue(">mod_sellswords", ...)`,
   после загрузки SSU:
   - рекурсивно переводит значения `::SSU.Strings` на месте точным поиском по
     `::Rosetta.maps[lang].strs` (без шаблонных правил!). Это закрывает `::SSU.text`-шаблоны
     с `{1}/{2}` (перевод до подстановки аргументов), sequence-предметы, динамические ключи;
   - переносит перевод в `::Const.Strings.EntityName/Plural` из `::SSU.Strings.Entity`;
   - переводит `::Const.Strings.PerkName` (только `Ssu*` и `SpecCrossbow`) и
     `::Const.Strings.PerkDescription` для ключей `::SSU.Strings.PerkDescriptions`
     (60 новых `Ssu*` + ~44 переписанных описания Legends) и 6 описаний, которые SSU правит через
     `MSU.String.replace` (`SpecAxe/SpecHammer/SpecMace/SpecPolearm/SpecSpear/Nimble`);
   - `tr()` устойчив к CRLF: verbatim-строки `@"..."` из `strings.nut` (86 описаний перков)
     в рантайме содержат `\r\n`, в корпусе — `\n`; при промахе строка нормализуется;
   - сам прописывает русские `Name`/`Tooltip` в `::Const.Perks.PerkDefObjects` (и в
     `EffectDefObjects`/`ActiveDefObjects`/`TraitDefObjects`/`BackgroundDefObjects`/
     `ProfessionDefObjects` для SSU-шных def-объектов): звать `::SSU.refreshStrings()` нельзя —
     она падает на строковом `::SSU.Strings.Entity.SsuFrozenMadman`;
   - Legends в afterHooks (при `main_menu_screen.connect()`) дописывает к описанию перка
     английский хвост `From the … perk group(s)` уже после мостика; хук на
     `tooltip_events.onQueryUIPerkTooltipData` перед показом тултипа заменяет хвост русским
     «Из группы(ы) навыков …» (`repararSufijos()`), а также чинит клоны описаний в
     `background.m.PerkTreeMap` текущего персонажа (`repararPerksFondo()`) — Legends клонирует
     `PerkDefObjects` при постройке дерева перков, и без этого тултип показывает старую копию.
3. **`pack/ui/mods/mod_sellswords_ru/msu_ru.js`** — значения enum-настроек MSU
   (`Enabled until destroyed`, `Disabled`, названия навыков в `SellswordsPerk`): их Rosetta
   не переводит, а менять значения в объектах нельзя (на них завязана логика SSU).

Важно: `::SSU.Strings` содержит и внутренние строки (флаги, ID, имена спавнлистов) — их
помечаем внутренними в корпусе, чтобы мостик их не трогал (он и так переводит только то,
что есть в корпусе).

## Команды

```
python tools/ssbru.py extract [--forzar]          # переизвлечь корпус из upstream (потеряет переводы!)
python tools/ssbru.py reuse-legends [--src PATH]  # зашить общие пары из bb-legends-ru (только пустые ru)
python tools/ssbru.py status [--files] [--wip N]  # сводка dist/wip/drop/внутренние
python tools/ssbru.py glossary                    # пересобрать глоссарий (сохраняет переводы)
python tools/ssbru.py triage [--show N] [--apply] # внутренние строки -> // en = "..." (build/triage.tsv)
python tools/ssbru.py homonyms [--list N]         # однословные строки (build/homonyms.tsv)
python tools/ssbru.py split --files <подстрока> --out work/batches-... [--forzar]
python tools/ssbru.py merge NNNN [--out work/batches-...]
python tools/ssbru.py dudas [--out ...]
python tools/ssbru.py build --install             # собрать zip и положить в BB_DATA
python tools/scan_strings.py nut|js|diff ...
```

## Правила перевода (полностью — `work/BRIEF.md` и `docs/TRANSLATING_RU.md`)

- `en` не менять (исключение — превращение подсказки `<...>` в валидный паттерн `mode = "pattern"`).
- Токены `%name%`, `%SPEECH_ON%`, `%employer%`, `[color=...]` — как в `en`; английские
  местоимения-токены Legends можно опускать.
- `[img]…[/img]` — списки равны; `[color]`/`[/color]` — счёт равный; варианты `{a | b}` — столько же
  `{`, `}`, `|`, каждая `|` с пробелами.
- **`{1}`, `{2}`, …** (плейсхолдеры `::SSU.text`) — набор номеров в `ru` должен совпадать с `en`
  (порядок слов можно менять, номера — нет). Проверяется в `merge`.
- В pattern-правилах не ставить захват `:str` вплотную перед другим захватом; разделять литералом
  или `:line`/`:word`/`:tag`/`:str_tag`.
- Кавычки — только одинарные `'…'`; шрифт не содержит `№`, `−`, стрелок, `≤/≥`, латиницы с диакритикой;
  минус — дефис `-`.
- Термины из `// ГЛОССАРИЙ:` шапки партии — использовать как есть; сомнение — `ru = ""` +
  `// DUDA: …`.
- Внутреннюю строку помечать `    // en = "…"  // причина`.

## Что сделано

- Каркас проекта, вендор Rosetta, форк инструментов (`ssbru.py`, `scan_strings.py`).
- Корпус извлечён из `upstream/sellswords-9.1.5`: 2870 уникальных пар, триаж 49 внутренних строк,
  303 общие пары + 80 названий групп навыков Legends зашиты из Legends RU (`reuse-legends`).
- Весь корпус переведён (18 партий, субагенты + ручная проверка): **2765 пар `dist`, 0 wip/drop**,
  191 внутренняя строка. Плюс 6 пар для описаний Legends, изменённых SSU через `MSU.String.replace`
  (`EXTRAS` в `ssbru.py`: SpecAxe/SpecHammer/SpecMace/SpecPolearm/SpecSpear/Nimble).
- В `ssu_ru.nut` `arreglarSufijo()` разбирает хвосты `From the … perk group(s)` и
  `From the … profession tree(s)` по запятым и ` or `, переводит имена групп (SSU-группы +
  80 групп Legends) / деревьев профессий (`ArbolesProfesion`) и собирает русские хвосты;
  `repararSufijos()` вызывается из хука на `tooltip_events.onQueryUIPerkTooltipData`,
  `repararSufijosProfesiones()` — после afterHooks Legends в `connect()` главного меню
  (и страховочно из `buildTextFromTemplate`, если метод есть на экземпляре).
  `sincronizarGruposPerks()` переносит перевод `Name`/`Descriptions` в `::Const.Perks`,
  `sincronizarPlantillas()` синхронизирует клоны `PerksTreeTemplate`/`ProfessionsTreeTemplate`.
- Глоссарий: 1687 терминов, переведено 1684 (3 пустых — внутренние имена спавнлистов).
- Пак: preload, мостик `ssu_ru.nut`, JS для enum-настроек; `build` собирает zip.
- В `ssu_ru.nut` добавлен `instalarCompatJuramentos()`: SSU-хуки `oath_of_*_trait` затирали заголовок тултипа обета текстом эффекта; мостик возвращает название и переносит текст SSU в нужную строку эффекта (`id 12/10/11`, для гнева — строка про дальнюю защиту).
- Проверено в игре: пак загружается, работает без `mod_legends_ru` (общие строки из корпуса).

## Что дальше

- Повторный игровой проход с полным переводом: тултипы перков (Ssu* и переписанные Legends,
  6 через `.replace`), происхождения, настройки MSU, предметы/колчаны/sequence-зелья, события,
  контракты; фиксить найденные английские строки (хуки/пары).
- Обновления SSU: `extract --forzar` + `reuse-legends` сейчас пересоздают корпус с нуля —
  для новых версий нужна миграция по `en` (см. `docs/BACKLOG.md`).
