# Sellswords Updated на русском

Русская локализация мода **Sellswords Updated 9.1.5** для **Battle Brothers 1.5.2.3**
(аддон к Legends 20.0.10). Перевод работает через фреймворк
[Rosetta](https://github.com/Suor/battle-brothers-rosetta) 0.6.0:
тексты перехватываются в рантайме, файлы SSU не патчатся.

**Версия пака:** `0.1.0`

## Требования

Помимо всего того, что нужно для запуска Legends и Sellswords Updated, нужно установить саму Rosetta:

- Battle Brothers 1.5.2.3 (Steam, со всеми DLC);
- `mod_hooks-21.1.zip`, `mod_modern_hooks-0.7.0.zip`, `mod_msu-1.9.0.zip`, `mod_stdlib-2.7.zip`;
- `mod_rosetta-0.6.0.zip`;
- `mod_legends-20.0.10.zip` и `mod_legends-assets-20.0.9.zip`;
- `mod_sellswords_updated_9.1.5.zip`;
- базовая русская локализация Battle Brothers (например, ZoG 2.94);
- желательно `mod_legends_ru-0.1.1.zip` — мягкая зависимость: без него перевод SSU работает,
  но строки Legends, не входящие в корпус SSU, останутся английскими.

## Установка

1. Скачай zip-архив из раздела [**Releases**](https://github.com/RomanRWeb/bb-sellswords-ru/releases).
2. Удали старые `mod_sellswords_ru-*.zip`, если они были.
3. Положи zip в папку `Battle Brothers/data/`.
4. Запусти игру.

Если подозреваешь проблему — проверь `Документы/Battle Brothers/log.html`: там должна быть строка
`rosetta: Adding 2765 ru pairs in mod_sellswords`, `Script Error` быть не должно.

## Как помочь

Приветствуются тесты и скриншоты непереведённых строк:

- создавайте issue с указанием версий SSU и Legends, места в интерфейсе и скриншотом;
- при ошибках загрузки прикладывайте фрагмент `log.html` или сейв с описанием действий
  для получения непереведённых строк.

## Благодарности и лицензии

- [Rosetta](https://github.com/Suor/battle-brothers-rosetta) © Alexander Schepanovski (hackflow),
  BSD-2-Clause — вендорная копия в `vendor/rosetta/`, см. `vendor/rosetta/LICENSE`.
- Методология и часть кода инструментов адаптированы из `bb-legends-ru` и
  [backmind/battle-brothers-es](https://github.com/backmind/battle-brothers-es) (MIT).
- Базовая русская локализация Battle Brothers — русификатор ZoG 2.94.
- Файлы Sellswords Updated, Legends и Battle Brothers в репозиторий не входят.
