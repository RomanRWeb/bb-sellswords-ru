// Мостик Sellswords Updated → русский.
// Подключается из mod_sellswords_ru.nut в очереди ">mod_sellswords", то есть после того,
// как SSU загрузила strings.nut, настройки MSU и load.nut (config + hooks).
//
// Что делает:
//  1) переводит значения таблицы ::SSU.Strings на месте — точным поиском по глобальной
//     карте Rosetta (::Rosetta.maps[lang].strs), без шаблонных правил;
//     это закрывает шаблоны ::SSU.text с {1}/{2}/… (перевод до подстановки аргументов),
//     sequence-предметы и динамические обращения ::SSU.Strings["ssu_sequence_" + ...];
//  2) переносит перевод в производные данные, которые SSU уже успела скопировать при загрузке:
//     ::Const.Strings.EntityName/EntityNamePlural, ::Const.Strings.PerkName/PerkDescription
//     для SSU-навыков и переписанных SSU описаний существующих навыков, затем
//     ::SSU.refreshStrings();
//  3) отдельно патчит описания Legends/ванили, которые SSU меняет через
//     MSU.String.replace (SpecAxe/SpecHammer/SpecMace/SpecPolearm/SpecSpear/Nimble) —
//     для них в корпусе лежат полные пары под изменённый английский текст.

if (!("Rosetta" in getroottable())) return;
if (!("SSU" in getroottable)) return;

::SsuRu <- {

    // Ключи описаний, которые SSU правит через ::MSU.String.replace (hooks/config/strings.nut).
    ClavesReemplazadas = ["SpecAxe", "SpecHammer", "SpecMace", "SpecPolearm", "SpecSpear", "Nimble"]

    Mapa = null

    function iniciar() {
        local lang = ::Rosetta.active;
        if (lang == null || !(lang in ::Rosetta.maps)) return;
        this.Mapa = ::Rosetta.maps[lang].strs;
        if (!("Strings" in ::SSU)) return;
        this.traducirTabla(::SSU.Strings);
        this.sincronizarEntidades();
        this.sincronizarPerks();
        this.actualizarDefs();
    }

    // Точный перевод строки по en→ru; если пары нет — возвращаем как есть.
    function tr(_texto) {
        if (typeof _texto != "string" || _texto == "" || this.Mapa == null) return _texto;
        if (_texto in this.Mapa) {
            local tr = this.Mapa[_texto];
            if (tr != null && tr != "") return tr;
        }
        return _texto;
    }

    function traducirTabla(_tabla) {
        foreach (clave, valor in _tabla) {
            local tipo = typeof valor;
            if (tipo == "string") {
                local tr = this.tr(valor);
                if (tr != valor) _tabla[clave] = tr;
            } else if (tipo == "table" || tipo == "array") {
                this.traducirTabla(valor);
            }
        }
    }

    // ::SSU.refreshStrings() раскладывает имена по ::Const.Strings.EntityName/Plural,
    // но при загрузке SSU они были английскими — повторяем после перевода таблицы.
    function sincronizarEntidades() {
        if (!("Entity" in ::SSU.Strings)) return;
        foreach (clave, nombres in ::SSU.Strings.Entity) {
            if (typeof nombres != "array" || nombres.len() < 2) continue;
            if (!(clave in ::Const.EntityType)) continue;
            local id = ::Const.EntityType[clave];
            ::Const.Strings.EntityName[id] = nombres[0];
            ::Const.Strings.EntityNamePlural[id] = nombres[1];
        }
    }

    // 60 новых навыков Ssu* и ~44 переписанных описания существующих навыков:
    // в strings.nut это ::Const.Strings.PerkName/PerkDescription, а не ::SSU.Strings.
    function sincronizarPerks() {
        if (!("PerkDescriptions" in ::SSU.Strings)) return;
        foreach (clave, _valor in ::SSU.Strings.PerkDescriptions) {
            if (clave in ::Const.Strings.PerkName) {
                local actual = ::Const.Strings.PerkName[clave];
                local tr = this.tr(actual);
                if (tr != actual) ::Const.Strings.PerkName[clave] = tr;
            }
            if (clave in ::Const.Strings.PerkDescription) {
                local actual = ::Const.Strings.PerkDescription[clave];
                local tr = this.tr(actual);
                if (tr != actual) ::Const.Strings.PerkDescription[clave] = tr;
            }
        }
        foreach (clave in this.ClavesReemplazadas) {
            if (!(clave in ::Const.Strings.PerkDescription)) continue;
            local actual = ::Const.Strings.PerkDescription[clave];
            local tr = this.tr(actual);
            if (tr == actual) continue;
            ::Const.Strings.PerkDescription[clave] = tr;
            if (("Perk" in ::Legends) && (clave in ::Legends.Perk)) {
                local def = ::Const.Perks.PerkDefObjects[::Legends.Perk[clave]];
                if (def != null) {
                    if ("Tooltip" in def) def.Tooltip = tr;
                }
            }
        }
    }

    // Прописываем переведённые PerkName/PerkDescription в PerkDefObjects (Name/Tooltip)
    // и ещё раз синхронизируем EntityName — той же логикой, что и ::SSU.refreshStrings().
    function actualizarDefs() {
        if ("refreshStrings" in ::SSU) ::SSU.refreshStrings();
    }
}

::SsuRu.iniciar();
