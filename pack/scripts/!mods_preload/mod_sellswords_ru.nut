// Русская локализация Sellswords Updated 9.1.5 через Rosetta.
// Требует: Modern Hooks, MSU >= 1.9.0, stdlib, Rosetta >= 0.6.0, Sellswords Updated >= 9.1.5.
// mod_legends_ru не обязателен (мягкая зависимость): общие с Legends строки зашиты в наш корпус.
// Строки без пары показываются на английском: обновление SSU перевод не ломает.
if (!("Rosetta" in getroottable())) return;

local def = {
    ID = "mod_sellswords_ru"
    Name = "Sellswords Updated на русском"
    Version = "0.1.0"
}
local mod = ::Hooks.register(def.ID, def.Version, def.Name);
mod.require("mod_rosetta >= 0.6.0");

::include("mod_sellswords_ru/rosetta_ru");

// Мостик и JS ставим после полной загрузки SSU (её strings.nut, настроек и load.nut).
mod.queue(">mod_sellswords", function () {
    if (!("SSU" in getroottable())) return;
    if ("registerLateJS" in ::Hooks) ::Hooks.registerLateJS("ui/mods/mod_sellswords_ru/msu_ru.js");
    ::include("mod_sellswords_ru/ssu_ru");
});
