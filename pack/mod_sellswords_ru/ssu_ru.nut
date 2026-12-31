// Мостик Sellswords Updated → русский.
// Подключается из mod_sellswords_ru.nut в очереди ">mod_sellswords", то есть после того,
// как SSU загрузила strings.nut, настройки MSU и load.nut (config + hooks).
//
// Что делает:
//  1) переводит значения таблицы ::SSU.Strings на месте — точным поиском по глобальной
//     карте Rosetta (::Rosetta.maps[lang].strs), без шаблонных правил; поиск устойчив к CRLF
//     (verbatim-строки SSU в рантайме содержат \r\n, а в корпусе — \n);
//     это закрывает шаблоны ::SSU.text с {1}/{2}/… (перевод до подстановки аргументов),
//     sequence-предметы и динамические обращения ::SSU.Strings["ssu_sequence_" + ...];
//  2) переносит перевод в производные данные, которые SSU уже успела скопировать при загрузке:
//     ::Const.Strings.EntityName/EntityNamePlural, ::Const.Strings.PerkName/PerkDescription,
//     Name/Tooltip в ::Const.Perks.PerkDefObjects, а также Name/… в def-объектах Legends
//     (EffectDefObjects, ActiveDefObjects, TraitDefObjects, BackgroundDefObjects, …),
//     куда SSU скопировала имена эффектов/навыков (например, «Encumbrance»);
//  3) отдельно патчит описания Legends/ванили, которые SSU меняет через
//     MSU.String.replace (SpecAxe/SpecHammer/SpecMace/SpecPolearm/SpecSpear/Nimble);
//  4) в момент показа тултипа перка дописывает русский хвост «Из групп(ы) навыков …»:
//     Legends в afterHooks (при входе в главное меню) уже после мостика добавляет к описанию
//     английский хвост «[color=#0b0084]From the … perk group(s)[/color]».

if (!("Rosetta" in getroottable())) return;
if (!("SSU" in getroottable())) return;

local mod = ::Hooks.getMod("mod_sellswords_ru");
if (mod == null) return;

::SsuRu <- {

    // Ключи описаний, которые SSU правит через ::MSU.String.replace (hooks/config/strings.nut).
    ClavesReemplazadas = ["SpecAxe", "SpecHammer", "SpecMace", "SpecPolearm", "SpecSpear", "Nimble"],

    // Поля def-объектов Legends, куда SSU копирует тексты из ::SSU.Strings.
    CamposDef = ["Name", "Tooltip", "Description", "Title"],

    // Русские тексты кнопок из data_014.dat (базовая русификация), которые SSU-хуки
    // ищут по английскому литералу через ::SSU.HookHelper.getOptionInEventScreen.
    AliasOpciones = {
        ["If you want it, come and take it!"] = "Если он так тебе нужен - подойди и возьми!",
        ["Crowns well deserved."] = "Заслуженная награда.",
        ["Victory!"] = "Победа!",
        ["To arms!"] = "К оружию!",
        ["Useful knowledge to have."] = "И учёность бывает полезна.",
        ["Damnit!"] = "Проклятье!",
        ["An unexpected twist!"] = "Вот это поворот!",
        ["Let's get moving!"] = "Выдвигаемся!",
        ["After them!"] = "За ними!",
        ["Charge!"] = "В атаку!",
        ["Get them!"] = "Взять их!",
        ["Damn it!"] = "Проклятье!",
        ["Let's end this!"] = "Покончим с этим!"
    },

    // Названия деревьев профессий Legends (совпадают с ARBOLES в mod_legends_ru).
    ArbolesProfesion = {
        ["Core"] = "Ядро",
        ["Default"] = "По умолчанию",
        ["Alchemist"] = "Алхимик",
        ["Bard"] = "Бард",
        ["Beast"] = "Зверь",
        ["Blacksmith"] = "Кузнец",
        ["Bounty"] = "Награда",
        ["Caravaneering"] = "Караванное дело",
        ["Cartography"] = "Картография",
        ["Chirurgeon"] = "Хирург",
        ["Cooking"] = "Готовка",
        ["Dog"] = "Собаки",
        ["Enchanter"] = "Зачарователь",
        ["Fletcher"] = "Мастер стрел",
        ["Gladiator"] = "Гладиатор",
        ["Guildsman"] = "Гильдейский",
        ["Highwayman"] = "Дорожный разбойник",
        ["Inventor"] = "Изобретатель",
        ["Mining"] = "Добыча",
        ["Negotiator"] = "Переговорщик",
        ["Organized"] = "Порядок",
        ["Pathfinder"] = "Следопыт",
        ["Pennypincher"] = "Скряга",
        ["Recruiter"] = "Вербовщик",
        ["Scavenger"] = "Сборщик",
        ["Scribe"] = "Писец",
        ["Spy"] = "Шпион",
        ["Sweet"] = "Красноречие",
        ["Tailor"] = "Портной",
        ["Tanner"] = "Кожевник",
        ["Tradesman"] = "Мастеровой",
        ["Trainer"] = "Инструктор",
        ["Trapper"] = "Зверолов",
        ["Woodsman"] = "Лесник",
        ["Woodworking"] = "Деревообработка"
    },

    Mapa = null,

    Mod = null,

    // Диагностика (пишется в log.html с префиксом «ssu_ru:»).
    Llamadas = 0,
    Depurar = 0,
    ErrorDicho = false,
    Iniciado = false,
    HooksInstalados = false,

    function anotar(_msg) {
        try { ::logInfo("ssu_ru: " + _msg); } catch (e) {}
    }

    function registrarError(_e) {
        if (this.ErrorDicho) return;
        this.ErrorDicho = true;
        try { ::logWarning("ssu_ru: error: " + _e); } catch (e) {}
    }

    function cola(_s, _n = 190) {
        if (typeof _s != "string") return "" + _s;
        return _s.len() > _n ? _s.slice(_s.len() - _n) : _s;
    }

    function iniciar() {
        if (this.Iniciado) return;
        local lang = ::Rosetta.active;
        if (lang == null || !(lang in ::Rosetta.maps)) return;
        this.Mapa = ::Rosetta.maps[lang].strs;
        if (!("Strings" in ::SSU)) return;
        this.Iniciado = true;
        try {
            this.traducirTabla(::SSU.Strings);
            this.sincronizarGruposPerks();
            this.sincronizarEntidades();
            this.sincronizarPerks();
            this.actualizarDefs();
            this.sincronizarDefsLegends();
            this.sincronizarPlantillas();
            this.instalarHooks();
            this.anotar("bridge ready");
        } catch (e) {
            this.registrarError(e);
        }
    }

    // ---------- точный поиск с нормализацией переводов строк ----------

    function normalizar(_s) {
        if (typeof _s != "string" || _s.find("\r") == null) return _s;
        local out = "", i = 0, n = _s.len();
        while (i < n) {
            if (_s[i] == 13) {
                out += "\n";
                if (i + 1 < n && _s[i + 1] == 10) i += 2;
                else i += 1;
            } else {
                out += _s.slice(i, i + 1);
                i += 1;
            }
        }
        return out;
    }

    function buscar(_texto) {
        if (_texto in this.Mapa) {
            local tr = this.Mapa[_texto];
            if (tr != null && tr != "") return tr;
        }
        return null;
    }

    // Точный перевод строки по en→ru; если пары нет — возвращаем как есть.
    // Вариант с \r\n нормализуется в \n (verbatim-строки SSU).
    function tr(_texto) {
        if (typeof _texto != "string" || _texto == "" || this.Mapa == null) return _texto;
        local tr = this.buscar(_texto);
        if (tr != null) return tr;
        if (_texto.find("\r") != null) {
            tr = this.buscar(this.normalizar(_texto));
            if (tr != null) return tr;
        }
        return _texto;
    }

    function tieneCyr(_texto) {
        if (typeof _texto != "string") return false;
        local n = _texto.len();
        for (local k = 0; k < n - 1; k++) {
            local b1 = _texto[k];
            if (b1 < 0) b1 += 256;
            if (b1 == 0xD0 || b1 == 0xD1) {
                local b2 = _texto[k + 1];
                if (b2 < 0) b2 += 256;
                if (b2 >= 0x80 && b2 <= 0xBF) return true;
            }
        }
        return false;
    }

    function terminaCon(_texto, _sufijo) {
        if (typeof _texto != "string" || typeof _sufijo != "string") return false;
        local ls = _sufijo.len();
        return _texto.len() > ls && _texto.slice(_texto.len() - ls) == _sufijo;
    }

    // ---------- ::SSU.Strings и производные ----------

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

    // SSU присваивает Name/Descriptions группам ::Const.Perks ещё при загрузке конфигов
    // (строки копируются по значению, массивы-литералы в ::SSU.Strings не попадают).
    // Переносим перевод в сами группы до afterHooks Legends и PerkToPerkGroupMap.
    function sincronizarGruposPerks() {
        if (!("Perks" in ::Const)) return;
        local perks = ::Const.Perks;
        if (typeof perks != "table") return;
        foreach (clave, grupo in perks) {
            if (typeof grupo != "table") continue;
            if ("Name" in grupo && typeof grupo.Name == "string") {
                local trNombre = this.tr(grupo.Name);
                if (trNombre != grupo.Name) grupo.Name = trNombre;
            }
            if ("Descriptions" in grupo && typeof grupo.Descriptions == "array") {
                for (local iDesc = 0; iDesc < grupo.Descriptions.len(); iDesc++) {
                    local desc = grupo.Descriptions[iDesc];
                    if (typeof desc != "string") continue;
                    local trDesc = this.tr(desc);
                    if (trDesc != desc) grupo.Descriptions[iDesc] = trDesc;
                }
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
            // Имена SSU меняет только у своих навыков (Ssu*) и у SpecCrossbow;
            // остальные имена существующих навыков не трогаем.
            if ((clave.find("Ssu") == 0 || clave == "SpecCrossbow") && (clave in ::Const.Strings.PerkName)) {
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
            foreach (def in ::Const.Perks.PerkDefObjects) {
                if (!("Const" in def)) continue;
                if (def.Const != clave) continue;
                if ("Tooltip" in def) def.Tooltip = tr;
            }
        }
    }

    // Прописываем переведённые Name/Tooltip в PerkDefObjects. Свою ::SSU.refreshStrings()
    // звать нельзя: она падает на строковом ::SSU.Strings.Entity.SsuFrozenMadman
    // (в ::Const.EntityType такого ключа нет), поэтому логика повторена с проверками.
    function actualizarDefs() {
        local defs = ::Const.Perks.PerkDefObjects;
        foreach (clave, _valor in ::SSU.Strings.PerkDescriptions) {
            local nombre = null;
            local tooltip = null;
            if ((clave.find("Ssu") == 0 || clave == "SpecCrossbow") && (clave in ::Const.Strings.PerkName))
                nombre = ::Const.Strings.PerkName[clave];
            if (clave in ::Const.Strings.PerkDescription)
                tooltip = ::Const.Strings.PerkDescription[clave];
            if (nombre == null && tooltip == null) continue;
            foreach (def in defs) {
                if (!("Const" in def)) continue;
                if (def.Const != clave) continue;
                if (nombre != null && ("Name" in def)) def.Name = nombre;
                if (tooltip != null && ("Tooltip" in def)) def.Tooltip = tooltip;
            }
        }
    }

    // SSU регистрирует свои эффекты/навыки/черты/предыстории/профессии в def-объектах Legends,
    // копируя Name из ::SSU.Strings ещё до загрузки мостика (например, «Encumbrance»).
    // Обновляем поля только у SSU-шных def-объектов (Const начинается с "Ssu").
    function sincronizarDefsLegends() {
        if (!("Legends" in getroottable())) return;
        local tablas = [];
        if (("Effects" in ::Legends) && ("EffectDefObjects" in ::Legends.Effects)) tablas.push(::Legends.Effects.EffectDefObjects);
        if (("Actives" in ::Legends) && ("ActiveDefObjects" in ::Legends.Actives)) tablas.push(::Legends.Actives.ActiveDefObjects);
        if (("Traits" in ::Legends) && ("TraitDefObjects" in ::Legends.Traits)) tablas.push(::Legends.Traits.TraitDefObjects);
        if (("Backgrounds" in ::Legends) && ("BackgroundDefObjects" in ::Legends.Backgrounds)) tablas.push(::Legends.Backgrounds.BackgroundDefObjects);
        if (("Professions" in ::Legends) && ("ProfessionDefObjects" in ::Legends.Professions)) tablas.push(::Legends.Professions.ProfessionDefObjects);
        foreach (tabla in tablas) {
            foreach (clave, def in tabla) {
                if (typeof def != "table") continue;
                if (!("Const" in def) || typeof def.Const != "string") continue;
                if (def.Const.find("Ssu") == null) continue;
                foreach (campo in this.CamposDef) {
                    if (!(campo in def)) continue;
                    local valor = def[campo];
                    if (typeof valor != "string" || valor == "") continue;
                    local tr = this.tr(valor);
                    if (tr != valor) def[campo] = tr;
                }
            }
        }
    }

    // Legends строит клоны PerkDefObjects/ProfessionDefObjects ещё при загрузке конфигов,
    // до мостика. Синхронизируем Name/Tooltip шаблонов с переведёнными глобальными def-объектами.
    function mapaDefsPorConst(_lista) {
        local res = {};
        if (_lista == null) return res;
        if (typeof _lista != "table" && typeof _lista != "array") return res;
        foreach (clave, def in _lista) {
            if (typeof def != "table" || !("Const" in def)) continue;
            if (typeof def.Const != "string" || def.Const == "") continue;
            res[def.Const] <- def;
        }
        return res;
    }

    function sincronizarClon(_clon, _fuentes) {
        if (typeof _clon != "table" || !("Const" in _clon)) return 0;
        if (typeof _clon.Const != "string" || !(_clon.Const in _fuentes)) return 0;
        local fuente = _fuentes[_clon.Const];
        if (typeof fuente != "table") return 0;
        local cambios = 0;
        if (("Name" in fuente) && typeof fuente.Name == "string" && ("Name" in _clon)) {
            if (_clon.Name != fuente.Name) { _clon.Name = fuente.Name; cambios++; }
        }
        if (("Tooltip" in fuente) && typeof fuente.Tooltip == "string" && ("Tooltip" in _clon)) {
            if (_clon.Tooltip != fuente.Tooltip) { _clon.Tooltip = fuente.Tooltip; cambios++; }
        }
        return cambios;
    }

    function sincronizarClonesEnMapa(_mapa, _fuentes) {
        if (_mapa == null) return 0;
        local cambios = 0;
        if (typeof _mapa == "table") {
            foreach (clave, clon in _mapa) cambios += this.sincronizarClon(clon, _fuentes);
        } else if (typeof _mapa == "array") {
            foreach (fila in _mapa) {
                if (typeof fila == "array") {
                    foreach (clon in fila) cambios += this.sincronizarClon(clon, _fuentes);
                } else {
                    cambios += this.sincronizarClon(fila, _fuentes);
                }
            }
        }
        return cambios;
    }

    function sincronizarPlantilla(_plantilla, _fuentes) {
        if (_plantilla == null || typeof _plantilla != "table") return 0;
        local cambios = 0;
        if ("Map" in _plantilla) cambios += this.sincronizarClonesEnMapa(_plantilla.Map, _fuentes);
        if ("Tree" in _plantilla) cambios += this.sincronizarClonesEnMapa(_plantilla.Tree, _fuentes);
        return cambios;
    }

    function sincronizarPlantillas() {
        if (("Const" in getroottable()) && ("Perks" in ::Const) && typeof ::Const.Perks == "table"
                && ("PerksTreeTemplate" in ::Const.Perks)) {
            local fuentesPerks = this.mapaDefsPorConst(::Const.Perks.PerkDefObjects);
            this.sincronizarPlantilla(::Const.Perks.PerksTreeTemplate, fuentesPerks);
        }
        if (("Legends" in getroottable()) && ("Professions" in ::Legends) && typeof ::Legends.Professions == "table") {
            local profs = ::Legends.Professions;
            if (("ProfessionDefObjects" in profs) && ("ProfessionsTreeTemplate" in profs)) {
                local fuentesProf = this.mapaDefsPorConst(profs.ProfessionDefObjects);
                this.sincronizarPlantilla(profs.ProfessionsTreeTemplate, fuentesProf);
            }
        }
    }

    // ---------- хвост «From the … perk group(s)» от Legends afterHooks ----------

    function recorta(_s) {
        local i = 0, n = _s.len();
        while (i < n && (_s[i] == 32 || _s[i] == 9 || _s[i] == 10 || _s[i] == 13)) i++;
        while (n > i && (_s[n - 1] == 32 || _s[n - 1] == 9 || _s[n - 1] == 10 || _s[n - 1] == 13)) n--;
        return _s.slice(i, n);
    }

    function ultimoIndice(_s, _sub) {
        local pos = null, i = 0;
        while (true) {
            local j = _s.find(_sub, i);
            if (j == null) break;
            pos = j;
            i = j + 1;
        }
        return pos;
    }

    // Убираем уже добавленный русский хвост (при повторном входе в главное меню Legends
    // заново дописывает английский хвост к уже переведённому описанию).
    function quitarSufijosRusos(_base) {
        local marcas = [
            "[color=#0b0084]Из группы навыков '", "[color=#0b0084]Из групп навыков: ",
            "[color=#0b0084]Из дерева профессий '", "[color=#0b0084]Из деревьев профессий: "
        ];
        local cambio = true;
        while (cambio) {
            cambio = false;
            foreach (m in marcas) {
                local j = this.ultimoIndice(_base, m);
                if (j == null) continue;
                local fin = _base.find("[/color]", j);
                if (fin == null) continue;
                if (this.recorta(_base.slice(fin + 8)) != "") continue;
                local corte = j;
                while (corte > 0 && (_base[corte - 1] == 10 || _base[corte - 1] == 13 || _base[corte - 1] == 32)) corte--;
                _base = _base.slice(0, corte);
                cambio = true;
                break;
            }
        }
        return _base;
    }

    function traducirNombreGrupo(_n) {
        local tr = this.tr(_n);
        if (tr != _n) return tr;
        if (this.tieneCyr(_n)) return _n;
        try {
            if (("LegendsRu" in getroottable()) && ("Grupos" in ::LegendsRu)
                    && typeof ::LegendsRu.Grupos == "table" && (_n in ::LegendsRu.Grupos)) {
                local g = ::LegendsRu.Grupos[_n];
                if (typeof g == "string" && g != "") return g;
            }
        } catch (e) {}
        local r = ::Rosetta.translate(_n);
        if (typeof r == "string" && r != "") return r;
        return _n;
    }

    function traducirNombreArbol(_n) {
        if (_n in this.ArbolesProfesion) return this.ArbolesProfesion[_n];
        local tr = this.tr(_n);
        if (tr != _n) return tr;
        if (this.tieneCyr(_n)) return _n;
        local r = ::Rosetta.translate(_n);
        if (typeof r == "string" && r != "") return r;
        return _n;
    }

    function arreglarSufijo(_texto) {
        if (typeof _texto != "string") return _texto;
        local marca = "[color=#0b0084]From the ";
        local posMarca = _texto.find(marca);
        if (posMarca == null) return _texto;
        local fin = _texto.find("[/color]", posMarca);
        if (fin == null) return _texto;
        local resto = _texto.slice(posMarca + marca.len(), fin);
        local tipo = null;
        local sufLong = null;
        foreach (cand in [
                [" perk groups", "perk"], [" perk group", "perk"],
                [" profession trees", "prof"], [" profession tree", "prof"]]) {
            if (this.terminaCon(resto, cand[0])) {
                tipo = cand[1];
                sufLong = cand[0];
                break;
            }
        }
        if (tipo == null) return _texto;
        local nombresTxt = resto.slice(0, resto.len() - sufLong.len());

        local nombres = [];
        local iOr = nombresTxt.find(" or ");
        if (iOr != null) {
            local izq = nombresTxt.slice(0, iOr), der = nombresTxt.slice(iOr + 4);
            local ini = 0;
            while (true) {
                local j = izq.find(", ", ini);
                if (j == null) { nombres.push(this.recorta(izq.slice(ini))); break; }
                nombres.push(this.recorta(izq.slice(ini, j)));
                ini = j + 2;
            }
            nombres.push(this.recorta(der));
        } else {
            nombres.push(this.recorta(nombresTxt));
        }
        local limpios = [];
        foreach (n in nombres) if (n != "") limpios.push(n);
        local ru = [];
        foreach (nombre in limpios) {
            if (tipo == "perk") ru.push(this.traducirNombreGrupo(nombre));
            else ru.push(this.traducirNombreArbol(nombre));
        }
        if (ru.len() == 0) return _texto;
        local lista = "";
        for (local kLista = 0; kLista < ru.len(); kLista++) {
            if (kLista > 0) lista += (kLista == ru.len() - 1 ? " и " : ", ");
            lista += ru[kLista];
        }
        local sufijo;
        if (tipo == "perk") {
            if (ru.len() == 1)
                sufijo = "[color=#0b0084]Из группы навыков '" + ru[0] + "'[/color]";
            else
                sufijo = "[color=#0b0084]Из групп навыков: " + lista + "[/color]";
        } else {
            if (ru.len() == 1)
                sufijo = "[color=#0b0084]Из дерева профессий '" + ru[0] + "'[/color]";
            else
                sufijo = "[color=#0b0084]Из деревьев профессий: " + lista + "[/color]";
        }
        local cuerpo = this.quitarSufijosRusos(this.recorta(_texto.slice(0, posMarca)));
        return cuerpo + "\n" + sufijo;
    }

    // Вызывается лениво перед показом тултипа перка: к этому моменту Legends afterHooks
    // (загрузка afterHooks при connect главного меню) уже дописала английские хвосты.
    function repararSufijos() {
        if (!("Strings" in ::SSU) || !("PerkDescriptions" in ::SSU.Strings)) return;
        local cambios = 0;
        local claves = [], vistos = {};
        foreach (clave, _v in ::SSU.Strings.PerkDescriptions) {
            if (!(clave in vistos)) { vistos[clave] <- true; claves.push(clave); }
        }
        foreach (clave in this.ClavesReemplazadas) {
            if (!(clave in vistos)) { vistos[clave] <- true; claves.push(clave); }
        }
        this.Llamadas++;
        if (this.Llamadas <= 2) {
            this.anotar("repararSufijos call #" + this.Llamadas + ", keys=" + claves.len());
            if ("Indomitable" in ::Const.Strings.PerkDescription)
                this.anotar("Indomitable Const: " + this.cola(::Const.Strings.PerkDescription["Indomitable"], 260));
            foreach (def in ::Const.Perks.PerkDefObjects) {
                if (("Const" in def) && typeof def.Const == "string" && def.Const == "Indomitable" && ("Tooltip" in def))
                    this.anotar("Indomitable def: " + this.cola(def.Tooltip, 260));
            }
            if (("Legends" in getroottable()) && ("Perks" in ::Legends) && ("PerkToPerkGroupMap" in ::Legends.Perks))
                this.anotar("PerkToPerkGroupMap entries: " + ::Legends.Perks.PerkToPerkGroupMap.len());
        }
        local defsPorConst = {};
        foreach (def in ::Const.Perks.PerkDefObjects) {
            if (typeof def != "table" || !("Const" in def) || typeof def.Const != "string") continue;
            if (!(def.Const in defsPorConst)) defsPorConst[def.Const] <- [];
            defsPorConst[def.Const].push(def);
        }
        foreach (clave in claves) {
            if (!(clave in ::Const.Strings.PerkDescription)) continue;
            local actual = ::Const.Strings.PerkDescription[clave];
            local nuevo = this.arreglarSufijo(actual);
            if (nuevo == actual) continue;
            if (this.Depurar < 10) {
                this.anotar("suffix [" + clave + "] BEFORE: " + this.cola(actual) + " || AFTER: " + this.cola(nuevo));
                this.Depurar++;
            }
            ::Const.Strings.PerkDescription[clave] = nuevo;
            cambios++;
            if (clave in defsPorConst) {
                foreach (def in defsPorConst[clave]) {
                    if ("Tooltip" in def && def.Tooltip != nuevo) { def.Tooltip = nuevo; cambios++; }
                }
            }
        }
        // Дополнительно чиним все Tooltip в PerkDefObjects, у которых английский хвост,
        // независимо от поля Const (на случай, если оно не совпадает с ключом корпуса).
        local constRevisados = {};
        foreach (def in ::Const.Perks.PerkDefObjects) {
            // Синхронизируем и Const.Strings.PerkDescription на случай, если ключа не было в claves.
            if (("Const" in def) && typeof def.Const == "string" && (def.Const in ::Const.Strings.PerkDescription)) {
                local claveDef = def.Const;
                if (!(claveDef in constRevisados)) {
                    constRevisados[claveDef] <- true;
                    local c = ::Const.Strings.PerkDescription[claveDef];
                    if (typeof c == "string") {
                        local nc = this.arreglarSufijo(c);
                        if (nc != c) {
                            ::Const.Strings.PerkDescription[claveDef] = nc;
                            cambios++;
                        }
                    }
                }
            }
            if (!("Tooltip" in def)) continue;
            local t = def.Tooltip;
            if (typeof t != "string") continue;
            local n = this.arreglarSufijo(t);
            if (n == t) continue;
            if (this.Depurar < 12) {
                local etiqueta = (("Const" in def) && typeof def.Const == "string") ? def.Const : "?";
                this.anotar("def.Tooltip [" + etiqueta + "] BEFORE: " + this.cola(t) + " || AFTER: " + this.cola(n));
                this.Depurar++;
            }
            def.Tooltip = n;
            cambios++;
        }
        if (cambios > 0) this.sincronizarPlantillas();
    }

    // Хвост «From the … profession tree(s)» из Legends afterHooks/profession_tooltips.nut.
    // Запускается при запросе тултипа профессии (через buildTextFromTemplate) и чинит
    // Const.Strings.ProfessionDescription, ProfessionDefObjects и клоны шаблона.
    function repararSufijosProfesiones() {
        local cambios = 0;
        if (("Const" in getroottable()) && ("Strings" in ::Const)
                && ("ProfessionDescription" in ::Const.Strings)
                && typeof ::Const.Strings.ProfessionDescription == "table") {
            foreach (clave, actual in ::Const.Strings.ProfessionDescription) {
                if (typeof actual != "string") continue;
                local nuevo = this.arreglarSufijo(actual);
                if (nuevo == actual) continue;
                ::Const.Strings.ProfessionDescription[clave] = nuevo;
                cambios++;
            }
        }
        if (("Legends" in getroottable()) && ("Professions" in ::Legends)
                && typeof ::Legends.Professions == "table") {
            local profs = ::Legends.Professions;
            if (("ProfessionDefObjects" in profs) && typeof profs.ProfessionDefObjects == "table") {
                foreach (clave, def in profs.ProfessionDefObjects) {
                    if (typeof def != "table" || !("Tooltip" in def) || typeof def.Tooltip != "string") continue;
                    local nuevoProf = this.arreglarSufijo(def.Tooltip);
                    if (nuevoProf == def.Tooltip) continue;
                    def.Tooltip = nuevoProf;
                    cambios++;
                }
            }
        }
        if (cambios > 0) this.sincronizarPlantillas();
        return cambios;
    }

    // ---------- совместимость с русской локализацией базовой игры (data_014) ----------
    // SSU-хуки ищут кнопки экранов по английским литералам:
    //   ::SSU.HookHelper.getOptionInEventScreen("...", screen) и прямые сравнения
    //   option.Text == "To arms!" / "Victory!" (decisive_battle_contract).
    // В data_014 кнопки уже русские, поэтому поиск возвращает null, а обращение
    // к .getResult у null роняет создание экранов контракта (например, у
    // deliver_item_contract не успевают задаться имя и описание).

    function reemplaza(_s, _de, _a) {
        if (_de == "" || _s.find(_de) == null) return _s;
        local out = "", i = 0, n = _s.len(), m = _de.len();
        while (i <= n - m) {
            local j = _s.find(_de, i);
            if (j == null) break;
            out += _s.slice(i, j) + _a;
            i = j + m;
        }
        return out + _s.slice(i);
    }

    function normalizarOpcion(_s) {
        if (typeof _s != "string") return "";
        local t = _s.tolower();
        foreach (par in [
                ["—", "-"], ["–", "-"], ["«", "'"], ["»", "'"],
                ["“", "'"], ["”", "'"], ["’", "'"], ["`", "'"], ["ё", "е"], ["Ё", "е"]]) {
            t = this.reemplaza(t, par[0], par[1]);
        }
        t = this.recorta(t);
        while (t.find("  ") != null) t = this.reemplaza(t, "  ", " ");
        // отбрасываем хвостовую пунктуацию: «!», «.», «…», запятые и т.п.
        local corte = t.len();
        while (corte > 0) {
            local c = t[corte - 1];
            if (c == 46 || c == 33 || c == 63 || c == 44 || c == 59 || c == 58 || c == 32)
                corte -= 1;
            else if (corte >= 3 && (t[corte - 3] & 0xFF) == 0xE2 && (t[corte - 2] & 0xFF) == 0x80 && (t[corte - 1] & 0xFF) == 0xA6) // «…»
                corte -= 3;
            else
                break;
        }
        return t.slice(0, corte);
    }

    // Ищет в screen.Options кнопку по любому из вариантов текста: английский литерал,
    // его перевод из корпуса Rosetta, русский текст из data_014 (AliasOpciones).
    // Сравнение нечувствительно к регистру, тире/кавычкам и хвостовой пунктуации.
    function buscaOpcion(_screen, _textos) {
        if (typeof _screen != "table" || !("Options" in _screen) || typeof _screen.Options != "array") return null;
        local objetivos = [];
        foreach (t in _textos) {
            objetivos.push(this.normalizarOpcion(t));
            local tr = this.tr(t);
            if (tr != t) objetivos.push(this.normalizarOpcion(tr));
            if (t in this.AliasOpciones) objetivos.push(this.normalizarOpcion(this.AliasOpciones[t]));
        }
        foreach (option in _screen.Options) {
            if (typeof option != "table" || !("Text" in option) || typeof option.Text != "string") continue;
            local norm = this.normalizarOpcion(option.Text);
            foreach (o in objetivos) if (norm == o) return option;
        }
        return null;
    }

    function instalarCompatOpciones() {
        if (!("HookHelper" in ::SSU) || typeof ::SSU.HookHelper != "table") return;
        if (!("getOptionInEventScreen" in ::SSU.HookHelper) || typeof ::SSU.HookHelper.getOptionInEventScreen != "function") return;
        if (("_ssuRuOpciones" in ::SSU.HookHelper) && ::SSU.HookHelper._ssuRuOpciones) return;
        local original = ::SSU.HookHelper.getOptionInEventScreen;
        ::SSU.HookHelper.getOptionInEventScreen = function (_text, _screen) {
            local ret = original.call(this, _text, _screen);
            if (ret != null) return ret;
            if (typeof _text != "string" || typeof _screen != "table"
                    || !("Options" in _screen) || typeof _screen.Options != "array")
                return ret;
            local variantes = [_text];
            try {
                local trad = ::SsuRu.tr(_text);
                if (trad != _text) variantes.push(trad);
            } catch (e) {}
            if (_text in ::SsuRu.AliasOpciones) variantes.push(::SsuRu.AliasOpciones[_text]);
            local objetivos = [];
            foreach (v in variantes) objetivos.push(::SsuRu.normalizarOpcion(v));
            foreach (option in _screen.Options) {
                if (typeof option != "table" || !("Text" in option) || typeof option.Text != "string") continue;
                local norm = ::SsuRu.normalizarOpcion(option.Text);
                foreach (o in objetivos) if (norm == o) return option;
            }
            return ret;
        };
        ::SSU.HookHelper._ssuRuOpciones <- true;
    }

    // Прямые сравнения option.Text в decisive_battle_contract (Ambush: "To arms!",
    // BattleWon: "Victory!"): с русскими кнопками SSU-обёртка их пропускает —
    // дозадаём getResult для найденных кнопок (логика 1-в-1 из SSU).
    function repararContratoDecisivo(_contrato) {
        if (typeof _contrato != "table" && typeof _contrato != "instance") return;
        if (!("m" in _contrato) || typeof _contrato.m != "table"
                || !("Screens" in _contrato.m) || typeof _contrato.m.Screens != "array")
            return;
        foreach (screen in _contrato.m.Screens) {
            if (typeof screen != "table" || !("ID" in screen)) continue;
            if (screen.ID == "Ambush") {
                local option = this.buscaOpcion(screen, ["To arms!"]);
                if (option != null) {
                    option.getResult = function () {
                        local p = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
                        p.CombatID = "Ambush";
                        p.Music = this.Const.Music.CivilianTracks;
                        p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Center;
                        p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Circle;
                        local n = 0;
                        do {
                            n = this.Math.rand(1, this.Const.PlayerBanners.len());
                        }
                        while (n == this.World.Assets.getBannerID());
                        p.Entities = [];
                        p.EnemyBanners = [
                            this.Const.PlayerBanners[n - 1],
                            "banner_noble_11"
                        ];
                        this.Const.World.Common.addUnitsToCombat(p.Entities, this.Const.World.Spawn.SsuMercenariesLOW, 100 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), this.Const.Faction.Enemy);
                        this.Const.World.Common.addUnitsToCombat(p.Entities, this.Const.World.Spawn.PeasantsArmed, 40 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), this.Const.Faction.Enemy);
                        this.World.Contracts.startScriptedCombat(p, false, true, true);
                        return 0;
                    };
                }
            } else if (screen.ID == "BattleWon") {
                local option = this.buscaOpcion(screen, ["Victory!", "Победа!"]);
                if (option != null) {
                    option.getResult = function () {
                        this.Contract.setState("Return");
                        return 0;
                    };
                }
            }
        }
    }

    function instalarCompatContratos() {
        if (("_ssuRuContratos" in ::SSU) && ::SSU._ssuRuContratos) return;
        local h = this.Mod;
        if (h == null) return;
        // ВАЖНО: q в Modern Hooks — прокси, и `in q` не видит унаследованные методы,
        // поэтому хуки ставим напрямую (Modern Hooks сам поднимается по цепочке наследования).
        h.hook("scripts/contracts/contracts/decisive_battle_contract", function (q) {
            q.createScreens = @(__original) function () {
                local ret = __original();
                try { ::SsuRu.repararContratoDecisivo(this); } catch (e) {}
                return ret;
            };
        });
        ::SSU._ssuRuContratos <- true;
    }

    // manhunters_scenario (SSU-хук) сравнивает line.text == "Limited to character level 7";
    // в русской базе строка уже переведена, поэтому SSU не может подменить её на Tooltip5
    // внутри onGetBackgroundTooltip. Сравниваем нормализованный текст с английским/
    // русским вариантом (Tooltip5 с 10→7) и подменяем на ::SSU.Strings.manhunters_scenario.Tooltip5.
    function arreglarTooltipManhunters(_tooltip) {
        if (typeof _tooltip != "array") return;
        local objetivo = null;
        try {
            if (("Strings" in ::SSU) && ("manhunters_scenario" in ::SSU.Strings)
                    && ("Tooltip5" in ::SSU.Strings.manhunters_scenario))
                objetivo = ::SSU.Strings.manhunters_scenario.Tooltip5;
        } catch (e) { objetivo = null; }
        if (typeof objetivo != "string" || objetivo == "") return;
        local variantes = ["Limited to character level 7"];
        local ruBase = this.reemplaza(objetivo, "10", "7");
        if (ruBase != objetivo) variantes.push(ruBase);
        foreach (linea in _tooltip) {
            if (typeof linea != "table" || !("text" in linea) || typeof linea.text != "string") continue;
            local normal = this.normalizarOpcion(linea.text);
            local coincide = false;
            foreach (cand in variantes) {
                if (normal == this.normalizarOpcion(cand)) { coincide = true; break; }
            }
            if (!coincide && normal.find("7") != null) {
                if ((normal.find("огранич") != null && normal.find("уровн") != null)
                        || (normal.find("limited") != null && normal.find("level") != null))
                    coincide = true;
            }
            if (coincide) linea.text = objetivo;
        }
    }

    function instalarCompatEscenarios() {
        if (("_ssuRuEscenarios" in ::SSU) && ::SSU._ssuRuEscenarios) return;
        local h = this.Mod;
        if (h == null) return;
        h.hook("scripts/scenarios/world/manhunters_scenario", function (q) {
            q.onGetBackgroundTooltip = @(__original) function (_background, _tooltip) {
                local ret = __original(_background, _tooltip);
                try { ::SsuRu.arreglarTooltipManhunters(_tooltip); } catch (e) { ::SsuRu.registrarError(e); }
                return ret;
            };
        });
        ::SSU._ssuRuEscenarios <- true;
    }

    // SSU-хуки обетов (oath_of_*_trait) перезаписывают первый элемент getTooltip
    // (заголовок id=1) текстом эффекта: в цикле стоит `if (tooltip.id == 12/10/11)
    // continue;`, хотя нужная строка эффекта — как раз с этим id. Возвращаем
    // название обета и переносим текст SSU в соответствующую строку эффекта.
    function arreglarTooltipJuramento(_actor, _ret, _targetId, _match) {
        if (typeof _ret != "array") return _ret;
        local titulo = "";
        try {
            titulo = _actor.getName();
            local traducido = this.tr(titulo);
            if (traducido != "") titulo = traducido;
        } catch (e) {}
        if (titulo == "") return _ret;
        local texto = null;
        foreach (e in _ret) {
            if (typeof e != "table" || !("text" in e) || typeof e.text != "string") continue;
            local esTitulo = (("type" in e) && e.type == "title") || (("id" in e) && e.id == 1);
            if (!esTitulo) continue;
            if (e.text != titulo) {
                texto = e.text;
                e.text = titulo;
            }
            break;
        }
        if (texto == null || texto == "" || texto == titulo) return _ret;
        local aplicado = false;
        local candidato = null;
        foreach (e in _ret) {
            if (typeof e != "table" || !("id" in e) || e.id != _targetId) continue;
            if (!("text" in e) || typeof e.text != "string") continue;
            local esTituloDestino = (("type" in e) && e.type == "title") || (("id" in e) && e.id == 1);
            if (esTituloDestino) continue;
            if (_match != "" && e.text.find(_match) != null) {
                e.text = texto;
                aplicado = true;
                break;
            }
            if (candidato == null) candidato = e;
        }
        if (!aplicado && candidato != null) {
            candidato.text = texto;
            aplicado = true;
        }
        if (!aplicado)
            _ret.push({ id = _targetId, type = "text", icon = "ui/icons/special.png", text = texto });
        return _ret;
    }

    function engancharJuramento(_ruta, _targetId, _match) {
        local corta = _ruta;
        if (::std.Str.startswith(corta, "scripts/"))
            corta = corta.slice(8);
        ::mods_hookNewObject(corta, function (o) {
            local orig = o.getTooltip;
            o.getTooltip = function () {
                local ret = orig.call(this);
                return ::SsuRu.arreglarTooltipJuramento(this, ret, _targetId, _match);
            };
        });
    }

    function instalarCompatJuramentos() {
        if (("_ssuRuJuramentos" in ::SSU) && ::SSU._ssuRuJuramentos) return;
        this.engancharJuramento("scripts/skills/traits/oath_of_fortification_trait", 12, "");
        this.engancharJuramento("scripts/skills/traits/oath_of_honor_trait", 10, "");
        this.engancharJuramento("scripts/skills/traits/oath_of_sacrifice_trait", 11, "");
        this.engancharJuramento("scripts/skills/traits/oath_of_valor_trait", 11, "");
        this.engancharJuramento("scripts/skills/traits/oath_of_wrath_trait", 10, "дальн");
        ::SSU._ssuRuJuramentos <- true;
    }

    // SSU-хуки обетов перезаписывают m.OathBoonText/m.OathBurdenText английскими
    // литералами (oath_of_*_ambition.nut); getButtonTooltip() собирает из них
    // массив для экрана выбора обета и тултипа активного обета в обход Rosetta.
    function arreglarTooltipOathElegir(_ret) {
        if (typeof _ret != "array") return _ret;
        foreach (e in _ret) {
            if (typeof e != "table" || !("text" in e) || typeof e.text != "string") continue;
            local t = this.tr(e.text);
            if (t != e.text) e.text = t;
        }
        return _ret;
    }

    function instalarCompatOaths() {
        if (("_ssuRuOaths" in ::SSU) && ::SSU._ssuRuOaths) return;
        local h = this.Mod;
        if (h == null) return;
        h.hook("scripts/ambitions/oaths/oath_ambition", function (q) {
            q.getButtonTooltip = @(__original) function () {
                local ret = __original();
                try { ret = ::SsuRu.arreglarTooltipOathElegir(ret); } catch (e) { ::SsuRu.registrarError(e); }
                return ret;
            };
        });
        ::SSU._ssuRuOaths <- true;
    }

    // У фонов Legends своя копия описаний (m.PerkTreeMap / m.ProfessionTreeMap,
    // BuildCustomPerkTree/BuildCustomProfessionTree клонируют def-объекты при создании
    // или перестройке дерева). Правки глобальных объектов до этих копий не доходят,
    // поэтому чиним и их перед показом тултипа.
    function repararMapaFondo(_entityId, _campoMapa) {
        local fondo = null;
        try {
            if (("Tactical" in getroottable()) && ::Tactical != null) {
                local actor = ::Tactical.getEntityByID(_entityId);
                if (actor != null) fondo = actor.getBackground();
            }
        } catch (e) { fondo = null; }
        if (fondo == null) return 0;
        local mapa = null;
        try { mapa = fondo.m[_campoMapa]; } catch (e) { mapa = null; }
        if (mapa == null || typeof mapa != "table") return 0;
        local cambiados = 0;
        foreach (id, def in mapa) {
            if (typeof def != "table" || !("Tooltip" in def)) continue;
            local t = def.Tooltip;
            if (typeof t != "string") continue;
            local n = this.arreglarSufijo(t);
            if (n == t) continue;
            def.Tooltip = n;
            cambiados++;
        }
        return cambiados;
    }

    function repararPerksFondo(_entityId) {
        local cambiados = this.repararMapaFondo(_entityId, "PerkTreeMap");
        if (cambiados > 0 && this.Depurar < 16) {
            this.anotar("fondo PerkTreeMap: исправлено Tooltip: " + cambiados);
            this.Depurar++;
        }
        if (cambiados > 0) this.sincronizarPlantillas();
    }

    function instalarHooks() {
        if (this.HooksInstalados) return;
        local h = this.Mod;
        if (h == null) return;
        this.HooksInstalados = true;
        // Перед отдачей тултипа перка чиним русские хвосты «Из групп(ы) навыков …».
        h.hook("scripts/ui/screens/tooltip/tooltip_events", function (q) {
            q.onQueryUIPerkTooltipData = @(__original) function (_entityId, _perkId) {
                try { ::SsuRu.repararSufijos(); } catch (e) { ::SsuRu.registrarError(e); }
                try { ::SsuRu.repararPerksFondo(_entityId); } catch (e) { ::SsuRu.registrarError(e); }
                return __original(_entityId, _perkId);
            };
        });
        // После afterHooks Legends (они подключаются в connect главного меню) чиним
        // хвосты перков/профессий сразу, не дожидаясь наведения на тултип.
        ::mods_hookNewObjectOnce("ui/screens/menu/main_menu_screen", function (o) {
            local connectAnterior = o.connect;
            o.connect = function () {
                local ret = connectAnterior.call(this);
                try { ::SsuRu.repararSufijos(); } catch (e) { ::SsuRu.registrarError(e); }
                try { ::SsuRu.repararSufijosProfesiones(); } catch (e) { ::SsuRu.registrarError(e); }
                try { ::SsuRu.sincronizarPlantillas(); } catch (e) { ::SsuRu.registrarError(e); }
                return ret;
            };
        });
        // Страховка для тултипа профессии, если buildTextFromTemplate есть на экземпляре
        // (через h.hook/mod.hook его обернуть нельзя — метода нет в классе).
        ::mods_hookNewObject("ui/screens/tooltip/tooltip_events", function (o) {
            if (!("buildTextFromTemplate" in o) || typeof o.buildTextFromTemplate != "function") return;
            local buildAnterior = o.buildTextFromTemplate;
            o.buildTextFromTemplate = function (_text, _vars) {
                local t = _text;
                try {
                    if (typeof t == "string" && t.find("[color=#0b0084]From the ") != null) {
                        if (t.find(" profession tree") != null) {
                            try { ::SsuRu.repararSufijosProfesiones(); } catch (e) { ::SsuRu.registrarError(e); }
                        }
                        t = ::SsuRu.arreglarSufijo(t);
                    }
                } catch (e) { ::SsuRu.registrarError(e); }
                return buildAnterior.call(this, t, _vars);
            };
        });
        this.instalarCompatJuramentos();
        this.instalarCompatOaths();
        this.instalarCompatOpciones();
        this.instalarCompatContratos();
        this.instalarCompatEscenarios();
    }
}

::SsuRu.Mod = mod;
::SsuRu.iniciar();
