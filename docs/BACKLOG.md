# Бэклог и известные ограничения

## Сделано в каркасе (0.1.0)

- `tools/ssbru.py` (форк `bbru.py`): `extract` (с `desverbatim`, UTF-16, обходом
  `FILES_SKIP_RE` Rosetta для `ssu_blade_mocks_*`), `reuse-legends`, `status`, `glossary`,
  `split`/`merge`/`dudas`, `triage`/`homonyms`, `build [--install]`.
- В `merge` добавлена проверка плейсхолдеров `{N}` (набор номеров в `ru` = набор в `en`).
- `pack/`: preload (`mod_sellswords_ru`, мягкая зависимость от `mod_legends_ru`),
  мостик `ssu_ru.nut` для `::SSU.Strings`, JS `msu_ru.js` для enum-настроек MSU.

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

## Открытые вопросы / возможные доработки

- SSU копирует `Name`/`Tooltip` из `::SSU.Strings` в `*DefObjects` (`::Legends.Effects`,
  `::Legends.Actives` и т.п.) при загрузке. Сейчас их показ покрывается парами Rosetta на
  границе UI; если `::SSU.text`-шаблон получает такое имя аргументом — нужна синхронизация
  def-объектов в мостике.
- `name lists` (`::Const.Strings.*Names/Titles`) — переводить транслитерацией или
  переиспользовать готовые варианты Legends RU (уточнить при переводе).
- Автообновление корпуса при выходе новой версии SSU (`extract --update <zip>` пока нет:
  есть `extract --forzar` + ручной перенос переводов; вынести миграцию по `en` в команду).
