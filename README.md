# Sellswords Updated на русском

Русская локализация мода **Sellswords Updated 9.1.5** для **Battle Brothers 1.5.2.3**
(аддон к Legends 20.0.10). Перевод работает через фреймворк
[Rosetta](https://github.com/Suor/battle-brothers-rosetta) 0.6.0: файлы SSU не патчатся.

**Версия пака:** `0.1.0`

## Что внутри

- корпус Rosetta: **2685 пар** `en → ru` для текстов SSU (`corpus/mod_sellswords_ru.nut`, все
  переведены) + 191 внутренняя строка;
- глоссарий терминов (`glossary/glossary.tsv`, 1687 терминов: база Legends RU + термины SSU);
- Squirrel-мостик `ssu_ru.nut`: переводит `::SSU.Strings` на месте после загрузки SSU
  (закрывает шаблоны `::SSU.text` с `{1}/{2}`, sequence-предметы и т.п.), переносит
  перевод в `::Const.Strings`/`PerkDefObjects`;
- JS-слой для значений enum-настроек MSU (`ui/mods/mod_sellswords_ru/msu_ru.js`).

## Требования

- Battle Brothers 1.5.2.3 (Steam, со всеми DLC);
- установленные моды в `Battle Brothers/data`:
  - `mod_hooks-21.1.zip` (Modding Script Hooks);
  - `mod_modern_hooks-0.7.0.zip`;
  - `mod_msu-1.9.0.zip`;
  - `mod_stdlib-2.7.zip`;
  - `mod_rosetta-0.6.0.zip`;
  - `mod_legends-20.0.10.zip` + `mod_legends-assets-20.0.9.zip`;
  - `mod_sellswords_updated_9.1.5.zip`;
  - (рекомендуется) `mod_legends_ru-0.1.0.zip` — **мягкая зависимость**: без него пак
    работает, но строки Legends, не входящие в корпус SSU, останутся английскими;
- базовая русификация самой игры (например, ZoG 2.94).

## Установка

1. Соберите пак: `python tools/ssbru.py build` (или возьмите готовый zip из `build/`).
2. Положите `mod_sellswords_ru-0.1.0.zip` в `Battle Brothers/data/`.
3. Удалите старые `mod_sellswords_ru-*.zip`, если они были.
4. Запустите игру через Steam.
5. Проверьте `Документы/Battle Brothers/log.html`: должна быть строка
   `rosetta: Adding N ru pairs in mod_sellswords`, ошибок `Script Error` быть не должно.

## Сборка из исходников

Нужен только Python 3.10+ (проверено на 3.12), внешних зависимостей нет.

```bash
python tools/ssbru.py status
python tools/ssbru.py build
```

Готовый архив появится в `build/mod_sellswords_ru-0.1.0.zip`.
Чтобы сразу установить его в игру, задайте путь к папке `data` и добавьте `--install`:

```powershell
$env:BB_DATA = "<Steam>/steamapps/common/Battle Brothers/data"
python tools/ssbru.py build --install
```

Команды:

```bash
python tools/ssbru.py extract [--forzar]   # извлечь корпус из upstream/sellswords-9.1.5
python tools/ssbru.py reuse-legends        # зашить общие пары из bb-legends-ru
python tools/ssbru.py status [--files] [--wip N]
python tools/ssbru.py glossary             # пересобрать глоссарий
python tools/ssbru.py split --files <подстрока> --out work/batches-... [--forzar]
python tools/ssbru.py merge NNNN [--out work/batches-...]
python tools/ssbru.py triage [--show N] [--apply]
python tools/ssbru.py homonyms [--list N]
python tools/ssbru.py build [--install]
python tools/scan_strings.py nut           # сверка .nut с корпусом
python tools/scan_strings.py js            # UI-кандидаты в JS
python tools/scan_strings.py diff --old <old> --new <new>
```

## Структура репозитория

| Путь | Назначение |
|---|---|
| `upstream/sellswords-9.1.5/` | распакованный релизный zip SSU (в `.gitignore`) |
| `corpus/mod_sellswords_ru.nut` | корпус перевода (источник правды) |
| `glossary/glossary.tsv` | глоссарий терминов |
| `pack/` | исходники мода: preload, мостик `ssu_ru.nut`, JS |
| `tools/ssbru.py` | сборка, извлечение, партии, проверка корпуса |
| `tools/scan_strings.py` | сканер строк JS/NUT и diff версий |
| `vendor/rosetta/` | вендорная копия Rosetta 0.6.0 (не править) |
| `docs/`, `work/` | гайд по переводу, бэклог, инструкция для партий |
| `build/` | артефакты сборки (в `.gitignore`) |

## Благодарности и лицензии

- [Rosetta](https://github.com/Suor/battle-brothers-rosetta) © Alexander Schepanovski (hackflow),
  BSD-2-Clause — вендорная копия в `vendor/rosetta/`, см. `vendor/rosetta/LICENSE`.
- Методология и часть кода инструментов адаптированы из `bb-legends-ru` и
  [backmind/battle-brothers-es](https://github.com/backmind/battle-brothers-es) (MIT).
- Файлы SSU, Legends и Battle Brothers в репозиторий не входят.
