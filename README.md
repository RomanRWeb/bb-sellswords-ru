# Sellswords Updated на русском

Русская локализация мода **Sellswords Updated 9.1+** для **Battle Brothers**
(аддон к Legends 20.0+ ). Перевод работает через фреймворк
[Rosetta](https://github.com/Suor/battle-brothers-rosetta) :
тексты перехватываются в рантайме, файлы SSU не патчатся.

**Версия пака:** `0.1.0`

Я не гарантирую перевода всего что есть в моде, протестировал только то что нашел и/или впомнил. 
Мод не имеет жёсткой зависимости от перевода Legends, его можно запускать отдельно 

Мой перевод **Legends** можно найти [тут](https://github.com/RomanRWeb/bb-legends-ru)

## Требования

Помимо всего того, что нужно для запуска Legends и Sellswords Updated, нужно установить саму Rosetta:
1. Скачиваешь zip-архив [Rosetta](https://github.com/Suor/battle-brothers-rosetta/releases)
2. Кладешь zip в папку `Battle Brothers/data/`.

Установка Rosetta завершена.

## Установка или обновление

1. Скачай zip-архив из раздела [**Releases**](https://github.com/RomanRWeb/bb-sellswords-ru/releases).
2. Удали старые `mod_sellswords_ru-*.zip`, если они были.
3. Положи zip в папку `Battle Brothers/data/`.
4. Запусти игру.

Если подозреваешь проблему — проверь `Документы/Battle Brothers/log.html`: там должна быть строка
`rosetta: Adding <число*> ru pairs in mod_sellswords`, `Script Error` быть не должно.

*-тут могут быть разные числа в зависимости от версии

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
