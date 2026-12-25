# Журнал изменений

## 0.1.0 — каркас

- Создан проект `bb-sellswords-ru` (зеркало `bb-legends-ru`): `tools/`, `vendor/rosetta`,
  `glossary/`, `corpus/`, `pack/`, `docs/`, `work/`.
- `tools/ssbru.py` — форк `bbru.py` под Sellswords Updated 9.1.5 (`MOD_ID = mod_sellswords`):
  - `extract`: `desverbatim` для `@"..."`, декодирование UTF-16, отдельное извлечение файлов,
    пропущенных `FILES_SKIP_RE` Rosetta (`ssu_blade_mocks_hedge_knight_event.nut`);
  - `reuse-legends`: зашивает в корпус готовые литеральные пары из `bb-legends-ru`
    (общие строки);
  - проверка плейсхолдеров `{N}` (`::SSU.text`) при `merge`;
  - `build` собирает `mod_sellswords_ru-0.1.0.zip`.
- `tools/scan_strings.py` адаптирован под `upstream/sellswords-*`.
- Пак: `mod_sellswords_ru` (preload) с мягкой зависимостью от `mod_legends_ru`;
  `mod_sellswords_ru/ssu_ru.nut` — перевод `::SSU.Strings` на месте после загрузки SSU и
  синхронизация `::Const.Strings.EntityName/Plural`, `PerkName/PerkDescription`,
  `PerkDefObjects`;
  `ui/mods/mod_sellswords_ru/msu_ru.js` — перевод значений enum-настроек MSU.
- Корпус извлечён из `upstream/sellswords-9.1.5`; общие пары зашиты из Legends RU.
