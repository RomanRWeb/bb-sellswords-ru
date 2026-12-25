# Rosetta, vendorizado

Минимальная копия фреймворка [Rosetta](https://github.com/Suor/battle-brothers-rosetta)
(Alexander Schepanovski / hackflow, BSD-2-Clause), нужная инструментам этого репозитория:

- `rosetta.py` — экстрактор строк;
- `rosetta/` — рантайм (для справок и проверок контракта `validateRule`);
- `scripts/!mods_preload/!rosetta.nut` — загрузчик рантайма;
- `TRANSLATING.md`, `TRANSLATING_RU.md` — руководства по переводу.

Источник: тег `0.6.0` репозитория https://github.com/Suor/battle-brothers-rosetta.
Здесь ничего не правится вручную; для игрока Rosetta ставится отдельным модом
(в `data` кладётся собранный из этого же тега `mod_rosetta-0.6.0.zip`).
