# Бэклог и известные ограничения

## Сделано в каркасе (0.1.0)

- `tools/ssbru.py` (форк `bbru.py`): `extract` (с `desverbatim`, UTF-16, обходом
  `FILES_SKIP_RE` Rosetta для `ssu_blade_mocks_*`), `reuse-legends`, `status`, `glossary`,
  `split`/`merge`/`dudas`, `triage`/`homonyms`, `build [--install]`.
- В `merge` добавлена проверка плейсхолдеров `{N}` (набор номеров в `ru` = набор в `en`).
- `pack/`: preload (`mod_sellswords_ru`, мягкая зависимость от `mod_legends_ru`),
  мостик `ssu_ru.nut` для `::SSU.Strings`, JS `msu_ru.js` для enum-настроек MSU.
- Корпус переведён полностью: 2765 пар `dist`, 0 `wip/drop`, 191 внутренняя строка; глоссарий —
  1687 терминов (переведено 1684). 6 описаний Legends, изменённых SSU через `MSU.String.replace`,
  добавлены в корпус как `EXTRAS` и переведены (английский — из Legends 20.0.10 + замены SSU,
  русский — из перевода Legends RU + эквивалентные замены).

## Проверить в игре (полный проход)

- `log.html`: `rosetta: Adding 2765 ru pairs in mod_sellswords`; нет `Script Error`.
- Новый отряд: 4 происхождения SSU (Ветераны-наёмники, Дриада, Хранитель знаний, Старый мастер меча)
  — названия, описания, экраны старта; предыстории и их описания/концовки.
- Настройки MSU → Sellswords Updated → General: заголовок, названия, описания и enum-кнопки.
- Тултипы навыков: 60 новых `Ssu*`, ~44 переписанных навыка Legends, 6 через `.replace`
  (SpecAxe/SpecHammer/SpecMace/SpecPolearm/SpecSpear/Nimble — проверить, что описания русские
  и с новыми числами SSU: 35% у SpecMace, «уменьшенный штраф», Nimble «исчезает при 20»).
- Предметы: огнестрел, колчаны, sequence-зелья анатома, легендарное оружие, слоёная броня/шлемы.
- События (в т.ч. цепочка «Клинка»), 3 новых контракта, арены, лагерь/город/логи боёв.
- Повторить запуск без `mod_legends_ru` (мягкая зависимость).

## Проверить в игре

- `log.html`: `rosetta: Adding N ru pairs in mod_sellswords`; нет `Script Error`.
- Новый отряд: 4 происхождения SSU (Veteran Sellswords, Dryad, The Lorekeeper, The Old Swordmaster)
  — названия/описания, если переведены.
- Настройки MSU → Sellswords Updated → General: заголовок, описания, кнопки enum-значений.
- Тултипы перков (в т.ч. 44 переписанных Legends-перков и 6 через `.replace`), предметы
  (огнестрел, колчаны, sequence-зелья), события, контракты.
- Проверить работу **без** `mod_legends_ru` (убрать zip из `data` на время теста).

## Найдено при разборе исходников (учесть при переводе и хуках)

- Rosetta 0.6.0 **отбрасывает** строки, похожие на путь (`INTERNAL_RES["file"] = r'^\w+/'`):
  так потерялась `Reserves/Fighting Status` (`::SSU.Strings.tooltip_events.Tooltip7`). В `ssbru.py`
  есть список `EXTRAS`, который дописывает такие пары в корпус при `extract`.
- Rosetta пропускает файлы по `FILES_SKIP_RE` (`mocks|test|rosetta|hack_msu` в имени) —
  настоящее событие `ssu_blade_mocks_hedge_knight_event.nut` извлекается отдельным проходом.
- SSU местами **сравнивает английский текст** в Squirrel-данных: `option.Text == "Victory!"`,
  `option.Text == "To arms!"` (`hooks/contracts/contracts/decisive_battle_contract.nut`),
  `line.text == "Limited to character level 7"` (`hooks/scenarios/world/manhunters_scenario.nut`).
  Эти строки нельзя переводить в Squirrel-данных до сравнения; перевод только на границе UI
  (Rosetta-пары) безопасен. Проверять при появлении новых версий.
- `hooks/config/strings.nut` правит описания Legends через `MSU.String.replace` (SpecAxe,
  SpecHammer, SpecMace, SpecPolearm, SpecSpear, Nimble): экстрактор вытаскивает только
  фрагменты замены (помечаются внутренними при триаже). Полные русские тексты для этих 6
  описаний надо собрать отдельно (пары под итоговый английский текст).
- `::SSU.refreshStrings()` в SSU 9.1.5 сама нигде не вызывается и **падает** на строковом
  `::SSU.Strings.Entity.SsuFrozenMadman` (`::Const.EntityType[key]` — ключа нет), поэтому мостик
  её не зовёт, а делает ту же синхронизацию `PerkDefObjects`/`EntityName` своими циклами с проверками.
- Список имён в `::SSU.Strings.Entity` бывает и массивом `[ед.ч., мн.ч.]`, и строкой
  (`SsuFrozenMadman`) — мостик это учитывает.

## Исправления после второго игрового прохода (25.12)

- **Описания перков SSU/Legends оставались английскими.** Причина: `mod_sellswords/strings.nut`
  имеет CRLF-переводы строк, а 86 из 104 `::Const.Strings.PerkDescription.*` заданы verbatim
  строками `@"..."`. В рантайме они содержат `\r\n`, в корпусе (после `desverbatim`) — `\n`,
  поэтому точный поиск в мостике не находил пару (обычные строки в кавычках переводились).
  Исправлено: `::SsuRu.tr()` при промахе нормализует `\r\n`→`\n`; проверено офлайн — все 104
  описания находят пару.
- **Хвост «From the … perk group(s)».** Legends в `mod_legends/afterHooks/perk_tooltips.nut`
  (включается в `main_menu_screen.connect()`, то есть уже после загрузки мостика) дописывает
  к описанию перка английский хвост `[color=#0b0084]From the … perk group(s)[/color]` и
  перезаписывает `Const.Strings.PerkDescription`/`PerkDefObjects.Tooltip`. Мостик теперь
  вешает хук на `tooltip_events.onQueryUIPerkTooltipData`: перед показом тултипа
  `repararSufijos()` заменяет английский хвост русским «Из группы навыков '…'» /
  «Из групп навыков: …» (имена групп берутся из общей карты Rosetta: Ancient Dead → Древние
  мертвецы, Embalmed → Бальзамированные, Fast → Быстрый и т.д.), снимает возможные дубли
  русского хвоста при повторном входе в главное меню.
- **Названия эффектов/навыков SSU в списке состояний (например, `Encumbrance`).** SSU копирует
  `Name` из `::SSU.Strings` в def-объекты Legends (`EffectDefObjects`, `ActiveDefObjects`,
  `TraitDefObjects`, `BackgroundDefObjects`, `ProfessionDefObjects`) при загрузке конфигов,
  до мостика. Добавлен `sincronizarDefsLegends()`: обновляет `Name`/`Tooltip`/`Description`/`Title`
  у SSU-шных def-объектов (`Const` начинается с `Ssu`).

## Исправления после третьего прохода (25.12)

- **Хвост «Из групп навыков» и SSU-группы.** В тултипе «Несгибаемая» (Indomitable) хвост
  показывает группы SSU `Ancient Dead` (дерево `SkeletonClassTree`, `::SSU.Strings.ssu_necro_perk_trees.Name2`)
  и `Embalmed` (`MummyClassTree`, `Name3`) вместе с группами Legends (`Tenacious`/`Giant`).
  `arreglarSufijo()` разбирает хвост по `", "` и `" or "` (имена приходят целиком, без склейки
  токенов), переводит имена групп и собирает русский хвост.

## Исправления после ревью (28.12)

- `reuse-legends` добавляет 7 недостающих групп Legends (`Calm`, `Juggler`, `Miner`, `Poison`,
  `Ranger`, `Shield`, `Swordsman`) — в корпусе все 86 групп; `traducirNombreGrupo()` также
  смотрит в `::LegendsRu.Grupos`.
- `sincronizarGruposPerks()` переносит перевод в `::Const.Perks.*.Name/Descriptions` после
  перевода `::SSU.Strings`.
- `sincronizarPlantillas()` синхронизирует клоны `PerksTreeTemplate` и `ProfessionsTreeTemplate`
  с переведёнными def-объектами (Legends клонирует их до мостика).
- `sincronizarDefsLegends()` обновляет def-объекты, в `Const` которых есть `Ssu` (включая
  `RacialSsu*`).
- `arreglarSufijo()` понимает также `From the … profession tree(s)`; `repararSufijosProfesiones()`
  вызывается после afterHooks Legends в `connect()` главного меню (и страховочно из
  `buildTextFromTemplate`, если метод есть на экземпляре), добавлена таблица `ArbolesProfesion`.
- `arreglarTooltipJuramento()` ищет строку эффекта по `id` (совпадение `_match` — только
  предпочтение), не затирает заголовок пустым именем и не добавляет дубль `id = 13`.
- `iniciar()` обёрнут в `try/catch`; хуки ставятся один раз (`HooksInstalados` + флаги compat),
  `reuse-legends` заполняет и пустые блоки групп.
- `instalarCompatEscenarios()` чинит `manhunters_scenario`: русская строка «Ограничено 7 уровнем…»
  (и английская) заменяется на `::SSU.Strings.manhunters_scenario.Tooltip5` (уровень 10).
- **Контракты с русскими кнопками из data_014** (независимо от `mod_legends_ru`):
  - `instalarCompatOpciones()` оборачивает `::SSU.HookHelper.getOptionInEventScreen`: если оригинал
    вернул `null`, ищет кнопку по английскому литералу, переводу из нашего корпуса и русским
    текстам из `AliasOpciones` (12 текстов из `InstalarCompatSSU` + «Victory!» → «Победа!»),
    сравнение нормализовано (регистр, тире/кавычки, ё/е, хвостовая пунктуация).
    Флаг `::SSU.HookHelper._ssuRuOpciones`; совместимость `mod_legends_ru` может обернуть сверху.
  - `instalarCompatContratos()` — хук на `decisive_battle_contract.createScreens` (после SSU):
    дозадаёт `getResult` кнопкам «To arms!»/«К оружию!» (экран `Ambush`) и «Victory!»/«Победа!»
    (экран `BattleWon`) с логикой 1-в-1 из SSU, т.к. прямые сравнения `option.Text == ...`
    с русскими кнопками не срабатывают.
  - Причина ошибок `trying to set 'null'` в `deliver_item_contract` — именно `null` из
    `getOptionInEventScreen` при русских `Options.Text`; после фикса имя/описание контракта
    должны задаваться.

## Открытые вопросы / возможные доработки

- Синхронизация def-объектов SSU (`*DefObjects`, включая `RacialSsu*`) реализована в
  `sincronizarDefsLegends()`; проверить в игре `RacialSsu*` и хвосты тултипов профессий
  (без и с `mod_legends_ru`).
- `name lists` (`::Const.Strings.*Names/Titles`) — переводить транслитерацией или
  переиспользовать готовые варианты Legends RU (уточнить при переводе).
- Автообновление корпуса при выходе новой версии SSU (`extract --update <zip>` пока нет:
  есть `extract --forzar` + ручной перенос переводов; вынести миграцию по `en` в команду).
