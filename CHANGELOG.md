# Журнал изменений

## 0.1.0 — первый полный перевод

- Создан проект `bb-sellswords-ru` (зеркало `bb-legends-ru`): `tools/`, `vendor/rosetta`,
  `glossary/`, `corpus/`, `pack/`, `docs/`, `work/`.
- `tools/ssbru.py` — форк `bbru.py` под Sellswords Updated 9.1.5 (`MOD_ID = mod_sellswords`):
  - `extract`: `desverbatim` для `@"..."`, декодирование UTF-16, отдельный проход по файлам,
    пропущенным `FILES_SKIP_RE` Rosetta (`ssu_blade_mocks_hedge_knight_event.nut`), список `EXTRAS`
    (строки, отброшенные экстрактором как «путь», и 6 описаний Legends, которые SSU меняет через
    `MSU.String.replace`), дедупликация пар;
  - `reuse-legends`: зашивает в корпус готовые литеральные пары из `bb-legends-ru` (303 пары);
  - `split --context/--exclude-context/--exclude-files`, `merge --check` (проверка без записи);
  - проверка плейсхолдеров `{N}` (`::SSU.text`) при `merge`;
  - `build` собирает `mod_sellswords_ru-0.1.0.zip`.
- `tools/scan_strings.py` адаптирован под `upstream/sellswords-*`.
- Корпус `corpus/mod_sellswords_ru.nut`: **2765 пар, все переведены** (`dist: 2765, wip: 0, drop: 0`),
  плюс 191 внутренняя строка (`// en = "..."`). Триаж: 49 строк. 303 общие пары взяты из Legends RU.
- Глоссарий: 1687 терминов, переведено 1684 (3 непереведённых — внутренние имена спавнлистов).
- Пак `mod_sellswords_ru`:
  - `scripts/!mods_preload/mod_sellswords_ru.nut` — мягкая зависимость от `mod_legends_ru`;
  - `mod_sellswords_ru/ssu_ru.nut` — перевод `::SSU.Strings` на месте после `>mod_sellswords`
    (закрывает `{N}`-шаблоны `::SSU.text`, sequence-предметы, динамические ключи), синхронизация
    `::Const.Strings.EntityName/Plural`, `PerkName/PerkDescription`, `PerkDefObjects`, отдельная
    обработка 6 описаний, изменённых SSU через `MSU.String.replace`;
  - `ui/mods/mod_sellswords_ru/msu_ru.js` — русские значения enum-кнопок настроек MSU.
- Проверено в игре: пак загружается, работает в том числе без `mod_legends_ru` (общие строки из
  корпуса сохраняются).
