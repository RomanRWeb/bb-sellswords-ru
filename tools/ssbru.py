"""ssbru.py — инструменты русского перевода Sellswords Updated 9.x на Rosetta.

Команды:
    python tools/ssbru.py extract [--forzar]   извлечь корпус из upstream/sellswords-9.1.9
    python tools/ssbru.py reuse-legends        зашить в корпус готовые пары из bb-legends-ru
    python tools/ssbru.py status [--files]     сводка по корпусу (dist/wip/drop)
    python tools/ssbru.py build [--install]    собрать мод из корпуса и (опц.) поставить в data

Часть кода адаптирована из backmind/battle-brothers-es (лицензия MIT) и из
bb-legends-ru/tools/bbru.py: разбор блоков корпуса, конвертация verbatim-строк
Squirrel, классификация пар по контракту validateRule рантайма Rosetta 0.6.0.
"""
from __future__ import annotations

import argparse
import ast
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
import zipfile
from collections import Counter
from dataclasses import dataclass
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
SSU_TAG = "9.1.9"
UPSTREAM = REPO / "upstream" / f"sellswords-{SSU_TAG}"
ROUTES = ("mod_sellswords", "scripts")
CORPUS = REPO / "corpus" / "mod_sellswords_ru.nut"
ROSETTA_PY = REPO / "vendor" / "rosetta" / "rosetta.py"
PACK = REPO / "pack"
BUILD = REPO / "build"
MOD_ID = "mod_sellswords"
AUTHOR = "RomanRWeb"
PACK_VERSION = "0.1.1"
PACK_NAME = "mod_sellswords_ru"
LEGENDS_CORPUS = Path(os.environ.get("BB_LEGENDS_RU_CORPUS") or
                      REPO.parent / "bb-legends-ru" / "corpus" / "mod_legends_ru.nut")
_data_env = os.environ.get("BB_DATA")
GAME_DATA = Path(_data_env) if _data_env else None

FECHA_FIJA = (1980, 1, 1, 0, 0, 0)
STR_RE = r'"(?:[^"\\]|\\.)*"'
FILE_RE = re.compile(r"^\s*// FILE: (.+)$")
CONTEXT_RE = re.compile(r"^\s*// context: (.+)$")
IGNORADO_RE = re.compile(r'^    // en = ("(?:[^"\\]|\\.)*")(.*)$')

# Допустимые типы захватов (subRes в vendor/rosetta/rosetta/core.nut, Rosetta 0.6.0)
SUBS = {"int", "val", "word", "str", "line", "tag", "img",
        "int_tag", "val_tag", "str_tag"}
EN_PLACE_RE = re.compile(r"^<\w+:\w+>$")
OUT_PLACE_RE = re.compile(r"^<\w+(?::\w+)?>$")
CAPTURE_RE = re.compile(r"<(\w+):(\w+)>")
ANY_PLACE_RE = re.compile(r"<[^>]*>")
HTML_TAG_RE = re.compile(r"^</?(?:br|b|i|u|p|em|strong|hr|(?:span|div)(?:\s[^<>]*)?)\s*/?>$", re.I)
RULE_KEY_RE = re.compile(r"^\s*(?:plural|split|use)\s*=", re.M)
MODE_PATTERN_RE = re.compile(r'^[ \t]*mode = "pattern"\n', re.M)
PLURAL_KEYS = ("n1", "n2", "n5")  # русский: forms = [1 2 5]


@dataclass
class Bloque:
    file: str
    inicio: int
    fin: int
    texto: str
    en: str | None
    ru: str | None
    contexto: str | None = None


def get_field(block: str, name: str):
    m = re.search(rf"^\s*{name}\s*=\s*({STR_RE})\s*$", block, re.M)
    return ast.literal_eval(m.group(1)) if m else None


def bloques(texto: str) -> list[Bloque]:
    """Пары корпуса с `// FILE:` и `// context:`.

    Формат вывода экстрактора: блок открывается строкой ровно "    {" и
    закрывается следующей "    }".
    """
    lineas = texto.split("\n")
    res, file, inicio, contexto = [], "?", None, None
    for i, linea in enumerate(lineas):
        if inicio is None:
            m = FILE_RE.match(linea)
            c = CONTEXT_RE.match(linea)
            if m:
                file, contexto = m.group(1).strip(), None
            elif c:
                contexto = c.group(1).strip()
            elif linea == "    {":
                inicio = i
        elif linea == "    }":
            t = "\n".join(lineas[inicio:i + 1])
            res.append(Bloque(file, inicio, i, t, get_field(t, "en"), get_field(t, "ru"), contexto))
            inicio, contexto = None, None
    return res


def literal(s: str) -> str:
    return '"%s"' % s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def has_key(block: str, name: str) -> bool:
    """True, если в блоке есть поле `name = ...` (а не просто слово в тексте)."""
    return bool(re.search(rf"^\s*{name}\s*=", block, re.M))


def is_rule_pair(block: str) -> bool:
    """True, если рантайм трактует пару как правило (parsePattern), а не литерал."""
    return bool(MODE_PATTERN_RE.search(block)) or bool(RULE_KEY_RE.search(block))


DEC_RE = re.compile(r'(?<!\\)((?:\\\\)*)\\x(22|7b|7d)')
_DEC = {"22": '\\"', "7b": "{", "7d": "}"}


def decode_hex_escapes(text: str) -> str:
    """\\x22, \\x7b, \\x7d из корпуса -> обычные символы в готовом файле."""
    return DEC_RE.sub(lambda m: m.group(1) + _DEC[m.group(2)], text)


def classify(block: str) -> str:
    """dist | wip | drop по контракту validatePair/validateRule Rosetta 0.6.0."""
    en = get_field(block, "en")
    rule = is_rule_pair(block)
    if has_key(block, "plural"):
        vals = [get_field(block, k) for k in PLURAL_KEYS]
        ru = ""
    else:
        vals = None
        ru = get_field(block, "ru")
    if en is None or (vals is None and not ru):
        return "drop"
    if has_key(block, "split") or has_key(block, "use"):
        return "dist"
    if not rule:
        # Литералы не идут через parsePattern: допустимы только html-теги.
        if ru is None:
            return "drop"
        ph = ANY_PLACE_RE.findall(en) + ANY_PLACE_RE.findall(ru)
        return "wip" if any(not HTML_TAG_RE.match(p) for p in ph) else "dist"
    # --- правило ---
    ph_en = ANY_PLACE_RE.findall(en)
    if not all(EN_PLACE_RE.match(p) for p in ph_en):
        return "wip"
    caps = CAPTURE_RE.findall(en)
    labels = {}
    for name, typ in caps:
        if name in labels:
            return "wip"  # Duplicate capture
        if typ not in SUBS:
            return "wip"  # Label type not supported
        labels[name] = typ
    if re.search(r"<\w+:str><\w+:str>", en):
        return "wip"  # Two :str next to each other not allowed
    if re.search(r"<\w+:val>%", en):
        return "wip"  # val уже съедает %, правило не сработает
    if has_key(block, "plural"):
        pl = get_field(block, "plural")
        if pl not in labels:
            return "wip"
        if any(v is None for v in vals):
            return "wip"  # нет одной из форм n1/n2/n5 -> throw при загрузке
        if any(v == "" for v in vals):
            return "drop"
        outputs = list(vals)
    else:
        outputs = [ru]
    for val in outputs:
        if val is None:
            return "wip"
        for p in ANY_PLACE_RE.findall(val):
            if not OUT_PLACE_RE.match(p):
                return "wip"
            label = p[1:-1].split(":")[0]
            if label not in labels:
                return "wip"  # Label ... is not in 'en'
    return "dist"


# --------------------------------------------------------------------------
# Извлечение корпуса
# --------------------------------------------------------------------------

def desverbatim(codigo: str) -> str:
    """Заменяет verbatim-строки Squirrel (@"...") на обычные строковые литералы.

    Экстрактор Rosetta 0.6.0 не умеет читать @"..." и теряет файл целиком
    (perk_strings.nut, runes_*.nut); код из backmind/battle-brothers-es.
    """
    out, i, n = [], 0, len(codigo)
    while i < n:
        c = codigo[i]
        if codigo.startswith("//", i) or codigo.startswith("#", i):
            fin = codigo.find("\n", i)
            fin = n if fin < 0 else fin
        elif codigo.startswith("/*", i):
            fin = codigo.find("*/", i + 2)
            fin = n if fin < 0 else fin + 2
        elif c in "\"'":
            fin = i + 1
            while fin < n and codigo[fin] != c:
                fin += 2 if codigo[fin] == "\\" else 1
            fin += 1
        elif codigo.startswith('@"', i):
            j, cuerpo = i + 2, []
            while j < n:
                if codigo[j] == '"':
                    if codigo.startswith('""', j):
                        cuerpo.append('"')
                        j += 2
                        continue
                    break
                cuerpo.append(codigo[j])
                j += 1
            texto = "".join(cuerpo).replace("\r\n", "\n")
            texto = (texto.replace("\\", "\\\\").replace('"', '\\"')
                     .replace("\n", "\\n").replace("\t", "\\t"))
            out.append('"%s"' % texto)
            i = j + 1
            continue
        else:
            fin = i + 1
        out.append(codigo[i:fin])
        i = fin
    return "".join(out)


def decodifica_fuente(raw: bytes) -> str:
    """Декодирует исходник SSU: UTF-16 (BOM) или UTF-8 (с BOM/без)."""
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return raw.decode("utf-16")
    return raw.decode("utf-8-sig")


def copia_extraible(origen: Path, destino: Path, rutas) -> int:
    """Копирует .nut из источника с конвертированными verbatim-строками."""
    n = 0
    for ruta in rutas:
        base = origen / ruta
        if not base.exists():
            sys.exit(f"нет каталога {base}")
        for f in base.rglob("*.nut"):
            dest = destino / f.relative_to(origen)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(desverbatim(decodifica_fuente(f.read_bytes())).encode("utf-8"))
            n += 1
    return n


# Rosetta 0.6.0 пропускает файлы, чьё имя похоже на тестовые/моковые
# (FILES_SKIP_RE: rosetta|mocks|test|hack_msu). В SSU так называется
# настоящее событие ssu_blade_mocks_hedge_knight_event.nut — его извлекаем отдельно.
ROSETTA_SKIP_RE = re.compile(
    r"(\b|_)(rosetta(\w+)?|mocks|test|hack_msu)(\b|[_.-])|(?:^|[/\\])(!!redirect|~~finalize)")


def _extrae_bloques(salida: str) -> str:
    """Блоки партий из полного вывода rosetta.py (между `local pairs = [` и `]`)."""
    i = salida.find("local pairs = [")
    j = salida.rfind("\n]\n::Rosetta.add")
    if i < 0 or j < 0:
        return ""
    return salida[i + len("local pairs = ["):j].strip("\n")


EN_LINE_RE = re.compile(r'^\s+en = ("(?:[^"\\]|\\.)*")$', re.M)


def _filtra_bloques_nuevos(texto: str, vistos: set[str]) -> str:
    """Оставляет из текста блоки, чьего en ещё нет в vistos (и дополняет vistos)."""
    partes, res = re.split(r"(?m)(?=^    \{)", texto), []
    for parte in partes:
        m = EN_LINE_RE.search(parte)
        if not m:
            continue
        if m.group(1) in vistos:
            continue
        vistos.add(m.group(1))
        res.append(parte.rstrip("\n"))
    return "\n".join(res)


# Пары, которые экстрактор Rosetta 0.6.0 отбрасывает, хотя это видимый текст.
# Пример: INTERNAL_RES["file"] = r'^\w+/' считает «Reserves/Fighting Status» путём.
EXTRAS = [
    # [en, ru, file, context]; ru = "" — пара попадёт в корпус непереведённой.
    # 1) Rosetta отбрасывает строки, похожие на путь (INTERNAL_RES["file"] = r'^\w+/').
    # 2) SSU меняет описания Legends через MSU.String.replace (hooks/config/strings.nut);
    #    готового литерала в исходниках нет — пары собраны из Legends 20.0.10 + замены SSU.
    ("Reserves/Fighting Status", "", "mod_sellswords\\\\strings.nut", "::SSU.Strings.tooltip_events.Tooltip7"),
    ("\nMaster combat with axes and destroying shields.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Split Shield[/color] damage is increased by [color=%positive%]50%[/color] when used with axes.\n\n• [color=%skill%]Round Swing[/color] gains [color=%positive%]+5%[/color] chance to hit.\n\n• Other hybrid polearm skills have their Action Point cost reduced by [color=%negative%]1[/color] and have a reduced penalty for attacking targets directly adjacent.\n", "nОвладей боем топорами и разрушением щитов.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Умения накапливают на [color=%negative%]25%[/color] меньше выносливости.\n\n• Урон [color=%skill%]Расколоть щит[/color] повышается на [color=%positive%]50%[/color] при использовании топоров.\n\n• [color=%skill%]Круговой взмах[/color] получает [color=%positive%]+5%[/color] к шансу попадания.\n\n• У других гибридных умений древкового оружия стоимость в очках действий снижается на [color=%negative%]1[/color], и они получают уменьшенный штраф за атаку целей вплотную.\n", "mod_sellswords\\\\hooks\\\\config\\\\strings.nut", "::Const.Strings.PerkDescription.SpecAxe (итоговый текст после MSU.String.replace в SSU)"),
    ("\nMaster hammers and fighting against heavily armored opponents.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Destroy Armor[/color] and [color=%skill%]Demolish Armor[/color] inflict [color=%positive%]33%[/color] more damage against armor.\n\n• [color=%skill%]Shatter[/color] gains [color=%positive%]+5%[/color] chance to hit.\n\n• [color=%skill%]Obliterate[/color] gains [color=%positive%]+25%[/color] chance to hit.\n\n• The Polehammer has a reduced penalty for attacking targets directly adjacent.\n\n• Other hybrid polearm skills have their Action Point cost reduced by [color=%negative%]1[/color] and have a reduced penalty for attacking targets directly adjacent.\n\n", "nОвладей молотами и борьбой с тяжелобронированными противниками.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Умения накапливают на [color=%negative%]25%[/color] меньше выносливости.\n\n• [color=%skill%]Разрушить броню[/color] и [color=%skill%]Снести броню[/color] наносят на [color=%positive%]33%[/color] больше урона броне.\n\n• [color=%skill%]Сокрушение[/color] получает [color=%positive%]+5%[/color] к шансу попадания.\n\n• [color=%skill%]Уничтожение[/color] получает [color=%positive%]+25%[/color] к шансу попадания.\n\n• У полэкс-молота уменьшенный штраф за атаку целей вплотную.\n\n• У других гибридных умений древкового оружия стоимость в очках действий снижается на [color=%negative%]1[/color], и они получают уменьшенный штраф за атаку целей вплотную.  \n", "mod_sellswords\\\\hooks\\\\config\\\\strings.nut", "::Const.Strings.PerkDescription.SpecHammer (итоговый текст после MSU.String.replace в SSU)"),
    ("\nMaster maces to beat your opponents into submission, armored or not.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Knock Out[/color], [color=%skill%]Knock Over[/color], and [color=%skill%]Strike Down[/color] have a [color=%positive%]100%[/color] chance to [color=%status%]Stun[/color] the target if not immune.\n\n• [color=%skill%]Retaliation[/color] now has [color=%positive%]35%[/color] chance to apply [color=%effect%]Stunned[/color].\n\n• The Polemace has a reduced penalty for attacking targets directly adjacent.\n\n• Other hybrid polearm skills have their Action Point cost reduced by [color=%negative%]1[/color] and have a reduced penalty for attacking targets directly adjacent.\n\n", "nОвладей булавами, чтобы приводить противников к покорности — в броне они или нет.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Умения накапливают на [color=%negative%]25%[/color] меньше выносливости.\n\n• [color=%skill%]Нокаут[/color], [color=%skill%]Сбить с ног[/color] и [color=%skill%]Свалить[/color] имеют [color=%positive%]100%[/color] шанс [color=%status%]Оглушить[/color] цель, если у неё нет иммунитета.\n\n• [color=%skill%]Ответный удар[/color] теперь имеет [color=%positive%]35%[/color] шанс наложить [color=%effect%]Оглушение[/color].\n\n• У полэкс-булавы уменьшенный штраф за атаку целей вплотную.\n\n• У других гибридных умений древкового оружия стоимость в очках действий снижается на [color=%negative%]1[/color], и они получают уменьшенный штраф за атаку целей вплотную.  \n", "mod_sellswords\\\\hooks\\\\config\\\\strings.nut", "::Const.Strings.PerkDescription.SpecMace (итоговый текст после MSU.String.replace в SSU)"),
    ("\nMaster polearms and keeping the enemy at bay.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Affects both polearms and staves.\n\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Rupture[/color] deals [color=%positive%]10[/color] [color=%status%]Bleeding[/color] damage.\n\n• Increases [color=%status%]Daze[/color] chance of [color=%skill%]Staff Daze[/color] to [color=%positive%]100%[/color] and the range of [color=%skill%]Leap[/color] by [color=%positive%]1[/color] while using a staff.\n\n• Other hybrid polearm skills have their Action Point cost reduced by [color=%negative%]1[/color] and have a reduced penalty for attacking targets directly adjacent.\n\n", "nОвладей древковым оружием и умением держать врага на расстоянии.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Влияет и на древковое оружие, и на посохи.\n\n• Умения накапливают на [color=%negative%]25%[/color] меньше выносливости.\n\n• [color=%skill%]Разрыв[/color] наносит [color=%positive%]10[/color] урона [color=%status%]Кровотечением[/color].\n\n• Повышает шанс [color=%status%]Выбить дух[/color] у [color=%skill%]Выбить дух посохом[/color] до [color=%positive%]100%[/color], а дальность [color=%skill%]Прыжка[/color] — на [color=%positive%]1[/color] при использовании посоха.\n\n• У других гибридных умений древкового оружия стоимость в очках действий снижается на [color=%negative%]1[/color], и они получают уменьшенный штраф за атаку целей вплотную.  \n", "mod_sellswords\\\\hooks\\\\config\\\\strings.nut", "::Const.Strings.PerkDescription.SpecPolearm (итоговый текст после MSU.String.replace в SSU)"),
    ("\nMaster fighting with spears and keeping the enemy at bay.\n\n[color=%passive%][u]Passive:[/u][/color]\n• Skills build up [color=%negative%]25%[/color] less Fatigue.\n\n• [color=%skill%]Spearwall[/color] is no longer disabled once an opponent manages to overcome it. Instead, [color=%skill%]Spearwall[/color] can still be used and continues to give free attacks on any further opponent attempting to enter the Zone of Control.\n\n• Reduces the AP cost of two-handed spear skills: [color=%skill%]Prong[/color], [color=%skill%]Skewer[/color] and [color=%skill%]Heartseeker[/color] by [color=%negative%]1[/color]. [color=%skill%]Prong[/color] and [color=%skill%]Heartseeker[/color] have a reduced penalty for attacking targets directly adjacent.\n\n• Increases armor penetration of [color=%skill%]Heartseeker[/color] by [color=%positive%]+5%[/color].\n", "nОвладей боем копьями и умением держать врага на расстоянии.\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Умения накапливают на [color=%negative%]25%[/color] меньше выносливости.\n\n• [color=%skill%]Стена копий[/color] больше не отключается, если противнику удалось её преодолеть. Вместо этого [color=%skill%]Стена копий[/color] по-прежнему доступна и продолжает наносить свободные атаки любому следующему противнику, пытающемуся войти в зону контроля.\n\n• Снижает стоимость в ОД двуручных копейных умений: [color=%skill%]Рожон[/color], [color=%skill%]Насадить[/color] и [color=%skill%]Искатель сердца[/color] — на [color=%negative%]1[/color]. [color=%skill%]Рожон[/color] и [color=%skill%]Искатель сердца[/color] имеют уменьшенный штраф за атаку целей вплотную.\n\n• Повышает пробивание брони [color=%skill%]Искателя сердца[/color] на [color=%positive%]+5%[/color].\n", "mod_sellswords\\\\hooks\\\\config\\\\strings.nut", "::Const.Strings.PerkDescription.SpecSpear (итоговый текст после MSU.String.replace в SSU)"),
    ("\nSpecialize in light armor!\n\n[color=%passive%][u]Passive:[/u][/color]\n• Hitpoint damage taken is reduced by up to [color=%negative%]60%[/color]. If you also have [color=%perk%]Relentless[/color], damage done to armor is reduced by [color=%negative%]33%[/color] of your Nimble damage reduction.\n\n• This value is lowered exponentially by the total penalty to Maximum Fatigue from body and head armor above 15, and is gone at 20.\n\n• Does not affect damage from mental attacks or status effects.\n", "nСпециализируйся на лёгкой броне!\n\n[color=%passive%][u]Пассивно:[/u][/color]\n• Получаемый урон по ОЗ снижается до [color=%negative%]60%[/color]. Если у вас также есть [color=%perk%]Неумолимый[/color], урон броне снижается на [color=%negative%]33%[/color] от вашего снижения урона 'Ловкача'.\n\n• Это значение экспоненциально снижается суммарным штрафом к выносливости от брони и шлема свыше 15, и полностью исчезает при 20.\n\n• Не влияет на урон от ментальных атак и эффектов состояний.\n", "mod_sellswords\\\\hooks\\\\config\\\\strings.nut", "::Const.Strings.PerkDescription.Nimble (итоговый текст после MSU.String.replace в SSU)"),
]


def add_extras(texto: str) -> tuple[str, int]:
    """Дописывает в корпус пары из EXTRAS, которых в нём нет (ru может быть готовым)."""
    anadidos = 0
    for en, ru, file, ctx in EXTRAS:
        if literal(en) in texto:
            continue
        bloque = "\n".join([
            f"    // FILE: {file}",
            f"    // context: {ctx}",
            "    {",
            f"        en = {literal(en)}",
            f"        ru = {literal(ru) if ru else '\"\"'}",
            "    }",
        ])
        marca = texto.rfind("\n]\n::Rosetta.add")
        if marca < 0:
            sys.exit("не нашёл конец списка пар в корпусе")
        texto = texto[:marca] + "\n" + bloque + texto[marca:]
        anadidos += 1
    return texto, anadidos


def check_upstream():
    if not UPSTREAM.is_dir():
        sys.exit(f"нет {UPSTREAM}: распакуй релизный zip SSU {SSU_TAG} (см. README)")


def cmd_extract(args):
    check_upstream()
    if CORPUS.exists() and not args.forzar:
        hechos = [b for b in bloques(CORPUS.read_text(encoding="utf-8")) if b.ru]
        if hechos:
            sys.exit(f"{CORPUS.name}: уже есть {len(hechos)} переведённых пар; "
                     f"повторное извлечение их потеряет (--forzar, чтобы всё равно)")
    t0 = time.time()
    env = {**os.environ, "PYTHONUTF8": "1", "PYTHONIOENCODING": "utf-8"}
    with tempfile.TemporaryDirectory(prefix="ssu_src_") as tmp:
        tmp_p = Path(tmp)
        nfiles = copia_extraible(UPSTREAM, tmp_p, ROUTES)
        salida = subprocess.run(
            [sys.executable, str(ROSETTA_PY), ".", "-lru", "--context"],
            cwd=tmp, capture_output=True, env=env)
        # отдельно извлекаем файлы, которые экстрактор пропустил по имени
        extra, extra_files = [], []
        main_txt = salida.stdout.decode("utf-8", "replace").replace("\r\n", "\n")
        vistos = set(re.findall(r'^\s+en = ("(?:[^"\\]|\\.)*")$', main_txt, re.M))
        for f in sorted(tmp_p.rglob("*.nut")):
            rel = f.relative_to(tmp_p).as_posix()
            if not ROSETTA_SKIP_RE.search(rel):
                continue
            sub = subprocess.run(
                [sys.executable, str(ROSETTA_PY), rel, "-lru", "--context"],
                cwd=tmp, capture_output=True, env=env)
            bloques_extra = _extrae_bloques(sub.stdout.decode("utf-8", "replace").replace("\r\n", "\n"))
            filtrado = _filtra_bloques_nuevos(bloques_extra, vistos)
            if filtrado.strip():
                extra.append(filtrado)
                extra_files.append(rel)
    stderr = salida.stderr.decode("utf-8", "replace")
    stdout = salida.stdout.decode("utf-8", "replace").replace("\r\n", "\n")
    if extra:
        marca = stdout.rfind("\n]\n::Rosetta.add")
        if marca < 0:
            sys.exit("не нашёл конец списка пар в выводе экстрактора")
        stdout = stdout[:marca] + "\n" + "\n".join(extra) + stdout[marca:]
    BUILD.mkdir(parents=True, exist_ok=True)
    (BUILD / "extract.log").write_text(stderr, encoding="utf-8", newline="\n")
    fallos = [l for l in stderr.split("\n") if l.startswith("FAILED")]
    print(f"файлов .nut: {nfiles}; экстрактор код {salida.returncode}; {time.time() - t0:.1f} c")
    print(f"строк stderr: {len(stderr.splitlines())}, FAILED TO PARSE: {len(fallos)}")
    if extra_files:
        print(f"дополнительно извлечены пропущенные по имени: {', '.join(extra_files)}")
    for l in fallos[:15]:
        print("  " + l[:160])
    if len(fallos) > 15:
        print(f"  ... ещё {len(fallos) - 15} (полностью: build/extract.log)")
    if salida.returncode not in (0, None):
        sys.exit(f"экстрактор завершился с кодом {salida.returncode}")

    # метаданные
    nuevo, n = re.subn(r'^    mod = \{id = "mod_[^"]*", version = "\.\.\."\}\s*$',
                       f'    mod = {{id = "{MOD_ID}", version = "{SSU_TAG}"}}',
                       stdout, flags=re.M)
    if n != 1:
        sys.exit(f"не нашёл заголовок mod = ... в выводе экстрактора (n={n})")
    nuevo, n = re.subn(r'^    author = "\.\.\."$', f'    author = "{AUTHOR}"', nuevo, flags=re.M)
    if n != 1:
        sys.exit(f"не нашёл author = ... в выводе экстрактора (n={n})")
    if '    lang = "ru"' not in nuevo:
        sys.exit("в выводе экстрактора нет lang = \"ru\"")
    nuevo = nuevo.rstrip("\n") + "\n"
    nuevo, n_extra = add_extras(nuevo)
    if n_extra:
        print(f"добавлено пар из EXTRAS (отброшены экстрактором): {n_extra}")
    CORPUS.parent.mkdir(parents=True, exist_ok=True)
    CORPUS.write_bytes(nuevo.encode("utf-8"))
    bs = bloques(nuevo)
    print(f"корпус: {CORPUS.relative_to(REPO)}; пар: {len(bs)}; "
          f"с контекстом: {sum(1 for b in bs if b.contexto)}; строк: {nuevo.count(chr(10))}")
    print(f"размер: {len(nuevo.encode('utf-8')) / 1024:.0f} КБ")


# --------------------------------------------------------------------------
# Переиспользование перевода Legends RU (общие строки)
# --------------------------------------------------------------------------

def leer_pares_legends(path: Path) -> dict[str, str]:
    """en -> ru для литеральных пар из корпуса bb-legends-ru (шаблоны пропускаем)."""
    if not path.exists():
        return {}
    pares = {}
    for b in bloques(path.read_text(encoding="utf-8")):
        if not b.en or not b.ru or is_rule_pair(b.texto):
            continue
        pares.setdefault(b.en, b.ru)
    return pares


# Группы навыков Legends 20.0.10, которых нет в корпусе Legends RU под контекстом
# ::Const.Perks.<X>.Name (шесть встречаются под другими контекстами, Swordsman —
# только в mod_legends_ru/nombres_ru.nut, ::LegendsRu.Grupos). Переводы проверены
# под смысл группы: Calm — прилагательное (как Aggressive/Tenacious), Poison — класс.
GRUPOS_LEGENDS_EXTRA = {
    "Calm": ("Спокойный", "::Const.Perks.CalmTree.Name"),
    "Juggler": ("Жонглёр", "::Const.Perks.JugglerClassTree.Name"),
    "Miner": ("Шахтёр", "::Const.Perks.PickaxeClassTree.Name"),
    "Poison": ("Яд", "::Const.Perks.PoisonClassTree.Name"),
    "Ranger": ("Рейнджер", "::Const.Perks.RangerTree.Name"),
    "Shield": ("Щит", "::Const.Perks.ShieldTree.Name"),
    "Swordsman": ("Мечник", "::Const.Perks.LongswordClassTree.Name"),
}


def leer_grupos_legends(path: Path) -> list[tuple[str, str, str]]:
    """(en, ru, context) названий групп навыков Legends (::Const.Perks.<X>.Name).

    Нужны SSU-шным хвостам тултипов «Из групп навыков: …», когда SSU-перк входит
    одновременно в SSU-группу и в группу Legends. Зашиваются в наш корпус, чтобы
    пак не зависел от mod_legends_ru (мягкая зависимость).
    """
    if not path.exists():
        return []
    res, vistos = [], set()
    for b in bloques(path.read_text(encoding="utf-8")):
        if not b.en or not b.ru or is_rule_pair(b.texto):
            continue
        if re.match(r"^::Const\.Perks\.\w+\.Name$", b.contexto or "") and b.en not in vistos:
            res.append((b.en, b.ru, b.contexto))
            vistos.add(b.en)
    for en, (ru, ctx) in GRUPOS_LEGENDS_EXTRA.items():
        if en not in vistos:
            res.append((en, ru, ctx))
            vistos.add(en)
    return res


def cmd_reuse_legends(args):
    src = Path(args.src) if args.src else LEGENDS_CORPUS
    pares = leer_pares_legends(src)
    if not pares:
        sys.exit(f"нет пар в корпусе Legends RU: {src} (укажи --src или BB_LEGENDS_RU_CORPUS)")
    texto = CORPUS.read_text(encoding="utf-8")
    lineas = texto.split("\n")
    llenos, reemplazos = [], 0
    for b in bloques(texto):
        if b.en in pares and (not b.ru) and not is_rule_pair(b.texto):
            llenos.append(b)
    for b in sorted(llenos, key=lambda x: x.inicio, reverse=True):
        ru = literal(pares[b.en])
        nuevas = [re.sub(r"^(\s*ru = ).*$", lambda m: m.group(1) + ru, l) for l in b.texto.split("\n")]
        lineas[b.inicio:b.fin + 1] = nuevas
        reemplazos += 1
    if reemplazos:
        CORPUS.write_bytes("\n".join(lineas).encode("utf-8"))
    # названия групп навыков Legends (для хвостов тултипов SSU): пустые блоки с тем же en
    # заполняем, отсутствующие — дописываем в конец списка пар.
    texto = CORPUS.read_text(encoding="utf-8")
    bloques_actuales = bloques(texto)
    existentes = {b.en: b for b in bloques_actuales if b.en}
    grupos_llenos, nuevos, grupos_editados = [], [], 0
    for en, ru, ctx in leer_grupos_legends(src):
        if en in existentes:
            b = existentes[en]
            if not b.ru:
                grupos_llenos.append((b, ru))
                grupos_editados += 1
            continue
        nuevos.append("\n".join([
            "    // FILE: mod_legends (группы навыков, общие с Legends RU)",
            f"    // context: {ctx}",
            "    {",
            f"        en = {literal(en)}",
            f"        ru = {literal(ru)}",
            "    }",
        ]))
    if grupos_llenos:
        lineas = texto.split("\n")
        for b, ru in sorted(grupos_llenos, key=lambda x: x[0].inicio, reverse=True):
            li = literal(ru)
            nuevas = [re.sub(r"^(\s*ru = ).*$", lambda m, li=li: m.group(1) + li, l)
                      for l in b.texto.split("\n")]
            lineas[b.inicio:b.fin + 1] = nuevas
        texto = "\n".join(lineas)
        CORPUS.write_bytes(texto.encode("utf-8"))
    if nuevos:
        marca = texto.rfind("\n]\n::Rosetta.add")
        if marca < 0:
            sys.exit("не нашёл конец списка пар в корпусе")
        texto = texto[:marca] + "\n" + "\n".join(nuevos) + texto[marca:]
        CORPUS.write_bytes(texto.encode("utf-8"))
    print(f"зашито общих пар из Legends RU ({src.name}): {reemplazos}; "
          f"заполнено пустых групп: {grupos_editados}; добавлено групп навыков Legends: {len(nuevos)}; "
          f"осталось непереведённых: {sum(1 for b in bloques(CORPUS.read_text(encoding='utf-8')) if not b.ru)}")


# --------------------------------------------------------------------------
# Сводка
# --------------------------------------------------------------------------

def load_corpus() -> list[Bloque]:
    if not CORPUS.exists():
        sys.exit(f"нет корпуса {CORPUS}; сначала extract")
    return bloques(CORPUS.read_text(encoding="utf-8"))


def corpus_stats(bs):
    buckets = {"dist": [], "wip": [], "drop": []}
    for b in bs:
        buckets[classify(b.texto)].append(b)
    return buckets


def content_kind(b: Bloque) -> str:
    """Эвристическая метка типа контента пары (для шапки партии и отчётов)."""
    c = (b.contexto or "")
    cl = c.lower()
    if is_rule_pair(b.texto):
        return "паттерн"
    if "entitytype" in cl or "addnew()" in cl:
        return "имя"
    if (re.search(r"\.m\.names$", cl) or "namelist" in cl
            or re.search(r"::const\.strings\.[a-z]*names", cl)
            or "titles" in cl or "mottos" in cl):
        return "список имён"
    if (cl.endswith(".name") or cl.endswith("().name") or "perkname." in cl
            or cl.endswith(".m.name") or cl.endswith(".title")):
        return "имя"
    if "description" in cl:
        return "описание"
    if "tooltip" in cl or "getdefaulttooltip" in cl or "gethitfactors" in cl:
        return "тултип"
    if re.search(r"\.options?(\.|\[|$)|\.button\b|options\.text|\.choices?\b", cl):
        return "ответ/кнопка"
    if "screens" in cl or "setscreen" in cl or re.search(r"\.text\b", cl):
        return "текст экрана"
    return "текст"


def cmd_status(args):
    texto = CORPUS.read_text(encoding="utf-8")
    bs = bloques(texto)
    buckets = corpus_stats(bs)
    total = len(bs)
    internos = len(re.findall(r"^\s*// en = ", texto, re.M))
    print(f"корпус: {total} пар  dist: {len(buckets['dist'])}  wip: {len(buckets['wip'])}  "
          f"drop: {len(buckets['drop'])}  внутренних (// en =): {internos}")
    if args.files:
        from collections import Counter
        c = Counter(b.file for b in bs)
        for f, n in sorted(c.items(), key=lambda x: (-x[1], x[0])):
            print(f"{n:5d}  {f}")
    if args.wip:
        for b in buckets["wip"][:args.wip]:
            print("WIP:", (b.en or "")[:100], "|", b.file)


# --------------------------------------------------------------------------
# Сборка пака
# --------------------------------------------------------------------------

HEADER = (
    'if (!("Rosetta" in getroottable())) return;\n\n'
    'local rosetta = {\n'
    '    mod = {id = "%s", version = "%s"}\n'
    '    author = "%s"\n'
    '    lang = "ru"\n'
    '    min_rosetta = "0.6.0"\n'
    '}\n\n'
    'if ("checkVersion" in ::Rosetta) { if (!::Rosetta.checkVersion(rosetta)) return }\n'
    'else if (::Hooks.SQClass.ModVersion(::Rosetta.Version) '
    '< ::Hooks.SQClass.ModVersion(rosetta.min_rosetta)) return;\n\n'
    'local pairs = [\n'
) % (MOD_ID, SSU_TAG, AUTHOR)
FOOTER = "]\n::Rosetta.add(rosetta, pairs);\n"


def entrada_zip(arco: str, fecha=FECHA_FIJA) -> zipfile.ZipInfo:
    info = zipfile.ZipInfo(arco, date_time=fecha)
    info.compress_type = zipfile.ZIP_DEFLATED
    info.external_attr = 0o644 << 16
    info.create_system = 3
    return info


def literalizar(block: str) -> str:
    """Правило без захватов (<name:type>) и без plural/split/use — это литерал.

    Рантайм ищет литералы в strs раньше правил, поэтому снимаем лишний
    mode = "pattern" (экстрактор ставит его, например, из-за токенов %settlement%).
    """
    if not MODE_PATTERN_RE.search(block) or RULE_KEY_RE.search(block):
        return block
    if CAPTURE_RE.search(get_field(block, "en") or ""):
        return block
    return MODE_PATTERN_RE.sub("", block, count=1)


def emit(path: Path, blocks: list[str]):
    path.parent.mkdir(parents=True, exist_ok=True)
    body = "\n".join("    " + decode_hex_escapes(literalizar(b)).strip().replace("\n", "\n    ")
                     for b in blocks)
    path.write_text(HEADER + body + "\n" + FOOTER, encoding="utf-8", newline="\n")


def cmd_build(args):
    bs = load_corpus()
    buckets = corpus_stats(bs)
    print(f"всего: {len(bs)}  dist: {len(buckets['dist'])}  wip: {len(buckets['wip'])}  drop: {len(buckets['drop'])}")
    for b in buckets["wip"][:10]:
        print("  WIP:", (b.en or "")[:110], "|", b.file)
    rel_rosetta = Path(f"{PACK_NAME}/rosetta_ru.nut")
    emit(BUILD / rel_rosetta, [b.texto for b in buckets["dist"]])
    # статические файлы пака
    estaticos = sorted(p.relative_to(PACK) for p in PACK.rglob("*") if p.is_file())
    for rel in estaticos:
        dest = BUILD / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PACK / rel, dest)
    zip_path = BUILD / f"{PACK_NAME}-{PACK_VERSION}.zip"
    with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
        for rel in estaticos + [rel_rosetta]:
            z.writestr(entrada_zip(rel.as_posix()), (BUILD / rel).read_bytes())
    print(f"zip: {zip_path} ({zip_path.stat().st_size} байт)")
    with zipfile.ZipFile(zip_path) as z:
        for i in z.infolist():
            print(f"  {i.file_size:8d}  {i.filename}")
    if args.install:
        if GAME_DATA is None:
            sys.exit("для --install укажите путь к data игры в переменной окружения BB_DATA")
        GAME_DATA.mkdir(parents=True, exist_ok=True)
        for old in GAME_DATA.glob(f"{PACK_NAME}-*.zip"):
            old.unlink()
            print("удалён старый", old.name)
        dest = GAME_DATA / zip_path.name
        shutil.copyfile(zip_path, dest)
        print("установлен:", dest)


# --------------------------------------------------------------------------
# Глоссарий
# --------------------------------------------------------------------------

GLOSSARY = REPO / "glossary" / "glossary.tsv"
COLUMNAS = ("en", "ru", "categoria", "file", "nota")
_es_env = os.environ.get("BB_ES_CORPUS")
ES_CORPUS = Path(_es_env) if _es_env else None

# Подтверждённые термины из docs/TRANSLATING_RU.md (актуальная версия из master Rosetta)
CORE_RU = [
    ("Fatigue", "Выносливость", "механика", "как характеристика, запас или стоимость: «стоит X выносливости»"),
    ("Fatigue (built up)", "Усталость", "механика", "то, что накапливается: «накапливает усталость»"),
    ("Max Fatigue", "Выносливость", "механика", "бонус/штраф без слова «максимальная»"),
    ("Max Fatigue (in a calculation)", "максимальная выносливость", "механика", "в расчётах: «15% максимальной выносливости»"),
    ("Hitpoints", "ОЗ", "механика", "в строках характеристик: «+5 ОЗ», не «здоровье»"),
    ("Perk", "Навык", "механика", "как в data_014; Perk tree — «дерево навыков»"),
    ("Perk tree", "Дерево навыков", "механика", ""),
    ("Background", "Предыстория", "механика", "подсказка: «Предыстория: Летописец»"),
    ("Origin", "Происхождение", "механика", "стартовый сценарий компании: «Выбор происхождения»"),
    ("Crowns", "Кроны", "механика", "валюта: «50 крон»"),
    ("Gilder", "Златоликий", "механика", "южный бог"),
    ("Polearm Mastery", "Мастер древкового оружия", "механика", ""),
    ("Bow Mastery", "Мастер лука", "механика", ""),
    ("Crossbow Mastery", "Мастер арбалета", "механика", ""),
    ("Dazed", "Выбит дух", "механика", "не «оглушён»/«контужен»"),
    ("Melee Defense", "Защита в ближнем бою", "механика", "предлог обязателен"),
    ("Ranged Defense", "Защита в дальнем бою", "механика", "предлог обязателен"),
    ("Head armor", "Шлем", "механика", ""),
    ("Body armor", "Доспех, броня", "механика", "вместе «броня и шлем»"),
    ("Fleeing", "Отступает", "мораль", "MoraleStateName из data_014"),
    ("Breaking", "Сломлен", "мораль", ""),
    ("Wavering", "Нерешителен", "мораль", ""),
    ("Steady", "Уравновешен", "мораль", ""),
    ("Confident", "Решителен", "мораль", ""),
    ("Bold", "Непоколебим", "мораль", ""),
    ("Unhold", "Тролль", "звери", "нижний регистр в тексте"),
    ("Schrat", "Леший", "звери", ""),
    ("Direwolf", "Лютоволк", "звери", ""),
    ("Webknecht", "Сетеплёт", "звери", ""),
    ("Nachzehrer", "Нахцерер", "звери", "он же Ghoul"),
    ("Lindwurm", "Линдвурм", "звери", ""),
    ("Hyena", "Гиена", "звери", ""),
    ("Redback Spider", "Красный паук", "звери", ""),
    ("Rock Unhold", "Каменный тролль", "звери", ""),
    ("Skin Ghoul", "Бледный упырь", "звери", ""),
    ("White Direwolf", "Белый лютоволк", "звери", ""),
    ("White Wolf", "Белый волк", "звери", ""),
    ("Stollwurm", "Штолльвурм", "звери", ""),
    ("Heartwood / Greenwood Schrat", "Могучий леший", "звери", ""),
    ("Heartwood / Greenwood Sapling", "Могучий отросток", "звери", ""),
    ("Basilisk", "Василиск", "звери", ""),
    ("Basilisk Sentry", "Василиск-страж", "звери", ""),
    ("Basilisk Drone", "Василиск-трутень", "звери", ""),
    ("Bear", "Медведь", "звери", ""),
    ("Enraged Hyena", "Бешеная гиена", "звери", ""),
    # --- Sellswords Updated ---
    ("Sellsword", "Наёмник", "сущность", "как в Legends RU"),
    ("Sellswords", "Наёмники", "сущность", ""),
    ("Veteran Sellswords", "Ветераны-наёмники", "происхождение", "название происхождения SSU"),
    ("Dryad", "Дриада", "сущность", ""),
    ("Dryads", "Дриады", "сущность", ""),
    ("The Lorekeeper", "Хранитель знаний", "происхождение", ""),
    ("Lorekeeper", "Хранитель знаний", "сущность", ""),
    ("The Old Swordmaster", "Старый мастер меча", "происхождение", ""),
    ("The Blade", "Клинок", "происхождение", "прозвище героя-меченосца"),
    ("Avatar", "Аватар", "механика", "лидер происхождения; если погибает — конец игры"),
    ("Sequence", "Последовательность", "механика", "мутации от зелий анатома: Sequence: Alp"),
    ("Strain", "Штамм", "механика", "вариант последовательности (Weak/Strong)"),
    ("Kriegsgeist", "Кригсгейст", "сущность", ""),
    ("Afarit", "Афарит", "сущность", ""),
    ("Ifrit", "Ифрит", "сущность", ""),
    ("Hashshashin", "Хашшашин", "сущность", ""),
    ("Desperado", "Десперадо", "сущность", ""),
    ("Arquebus", "Аркебуза", "предмет", ""),
    ("Arquebusier", "Аркебузир", "сущность", ""),
    ("Flintlock", "Флинтлок", "предмет", ""),
    ("Kriegsmesser", "Кригсмессер", "предмет", ""),
]

LISTA_RE = re.compile(r"Names|NameList|Mottos|Titles\b|\.extend\(\)|Array\.rand")
TERMINO_RE = re.compile(r"\.m\.Name$|\(\)\.Name$|PerkName\.|EntityType\.addNew|\.m\.Title$|setTitle|LegendArmorLayers|\.Name$")
MARCAS_RE = re.compile(r"[%<\[{]")
ESPACIOS_RAROS_RE = re.compile(r"[\t\n\r]")
CATEGORIAS = [("perk", "перк"), ("backgrounds/", "предыстория"), ("traits/", "черта"),
              ("injury", "травма"), ("skills/", "навык"), ("items/", "предмет"),
              ("entity/", "сущность"), ("faction", "фракция"), ("scenarios/", "происхождение"),
              ("retinue", "спутник"), ("contracts/", "контракт"), ("runes_", "предмет")]
RUTAS_SIN_TERMINOS = ("character_names.nut", "world_location_names.nut", "\\settlements\\")
CATEGORIAS_CONTEXTO = [("activesDefs", "навык"), ("effectsDefs", "эффект"),
                       ("traitDefs", "черта"), ("PerkName", "перк"), ("EntityType", "сущность"),
                       ("LegendArmorLayers", "предмет"), ("HuntingLoot", "предмет")]


@dataclass
class Termino:
    en: str
    ru: str
    categoria: str
    file: str
    nota: str = ""


def categoria(file: str, contexto=None) -> str:
    por_ctx = next((cat for clave, cat in CATEGORIAS_CONTEXTO if clave in (contexto or "")), None)
    f = file.replace("\\", "/").lower()
    return por_ctx or next((cat for clave, cat in CATEGORIAS if clave in f), "общее")


def es_termino(b: Bloque) -> bool:
    return (bool(b.en) and len(b.en.split()) <= 4 and b.en[0].isupper()
            and not MARCAS_RE.search(b.en) and not ESPACIOS_RAROS_RE.search(b.en)
            and not is_rule_pair(b.texto))


def leer_glosario(path: Path) -> list[Termino]:
    if not path.exists():
        return []
    filas = path.read_text(encoding="utf-8").splitlines()[1:]
    return [Termino(*f.split("\t")) for f in filas if f]


def escribir_glosario(path: Path, terminos: list[Termino]):
    path.parent.mkdir(parents=True, exist_ok=True)
    filas = ["\t".join(COLUMNAS)]
    for t in sorted(terminos, key=lambda t: (t.categoria, t.en.lower())):
        filas.append("\t".join(getattr(t, c) for c in COLUMNAS))
    path.write_bytes(("\n".join(filas) + "\n").encode("utf-8"))


def cmd_glossary(args):
    previos = {t.en: t for t in leer_glosario(GLOSSARY)}
    # Наследуем весь глоссарий Legends RU (он лежит в glossary.tsv) и дополняем терминами SSU.
    res: dict[str, Termino] = dict(previos)
    for en, ru, cat, nota in CORE_RU:
        if en in res:
            t = res[en]
            if not t.ru:
                t.ru = ru
                if nota:
                    t.nota = nota
        else:
            res[en] = Termino(en, ru, cat, "", nota)
    vistos = set()
    for b in load_corpus():
        if not es_termino(b) or b.en in vistos:
            continue
        if not TERMINO_RE.search(b.contexto or ""):
            continue
        if "\\events\\" in b.file or any(r in b.file for r in RUTAS_SIN_TERMINOS):
            continue
        vistos.add(b.en)
        if b.en in res:
            t = res[b.en]
            if not t.ru and b.ru and not is_rule_pair(b.texto):
                t.ru = b.ru
            continue
        t = Termino(b.en, b.ru or "", categoria(b.file, b.contexto), b.file)
        res[b.en] = t
    # сохранить уже заполненные переводы/заметки
    for en, t in res.items():
        p = previos.get(en)
        if p and p.ru and not t.ru:
            t.ru = p.ru
        if p and p.nota and not t.nota:
            t.nota = p.nota
    escribir_glosario(GLOSSARY, list(res.values()))
    from collections import Counter
    c = Counter(t.categoria for t in res.values())
    print(f"глоссарий: {GLOSSARY.relative_to(REPO)} — {len(res)} терминов, переведено {sum(1 for t in res.values() if t.ru)}")
    for cat, n in c.most_common():
        done = sum(1 for t in res.values() if t.categoria == cat and t.ru)
        print(f"  {cat:<14} {n:4d}  (переведено {done})")


# --------------------------------------------------------------------------
# Партии
# --------------------------------------------------------------------------

BATCHES = REPO / "work" / "batches"
MAX_ENTRADAS = 120
MAX_PALABRAS = 5000


def _patron_glosario(ens):
    orden = sorted(set(ens), key=len, reverse=True)
    if not orden:
        return None, {}
    patron = re.compile(r"(?<![\w'])(%s)(?![\w'])" % "|".join(map(re.escape, orden)))
    return patron, {en: i for i, en in enumerate(ens)}


def terminos_en(texto: str, glosario: list[Termino]) -> list[Termino]:
    patron, por_en = _patron_glosario(tuple(t.en for t in glosario))
    if patron is None:
        return []
    vistos, res = set(), []
    for m in patron.finditer(texto):
        en = m.group(1)
        if en not in vistos:
            vistos.add(en)
            res.append(glosario[por_en[en]])
    return res


def es_index() -> dict[str, str]:
    if ES_CORPUS is None or not ES_CORPUS.exists():
        return {}
    texto = ES_CORPUS.read_text(encoding="utf-8")
    idx = {}
    for b in bloques(texto):
        es = get_field(b.texto, "es")
        if b.en and es and b.en not in idx:
            idx[b.en] = es
    return idx


def render_lote(n: int, lote: list[Bloque], glosario: list[Termino], es_idx: dict[str, str]) -> str:
    texto_en = "\n".join(b.en for b in lote)
    lineas = [f"// ПАРТИЯ {n:04d}",
              f"// Sellswords Updated {SSU_TAG} · пар: {len(lote)} · слов: {sum(len(b.en.split()) for b in lote)}",
              "// Инструкция: work/BRIEF.md",
              "// ГЛОССАРИЙ:"]
    for t in terminos_en(texto_en, glosario):
        lineas.append(f"// {t.en} = {t.ru or '(нет перевода)'}")
    file = None
    for b in lote:
        if b.file != file:
            file = b.file
            lineas.append(f"    // FILE: {file}")
        if b.contexto:
            lineas.append(f"    // context: {b.contexto}")
        lineas.append(f"    // kind: {content_kind(b)}")
        es = es_idx.get(b.en)
        if es:
            lineas.append(f"    // es: {literal(es)}")
        lineas.append(b.texto)
    return "\n".join(lineas) + "\n"


def cmd_split(args):
    out = Path(args.out) if args.out else BATCHES
    if out.exists() and any(out.glob("[0-9][0-9][0-9][0-9].nut")) and not args.forzar:
        sys.exit(f"{out} уже содержит партии; убери/слиянь их или укажи --forzar")
    bs = [b for b in load_corpus() if not b.ru and classify(b.texto) == "drop"]
    if args.files:
        filtros = [s.strip().lower().replace("\\", "/") for s in args.files.split(",") if s.strip()]
        bs = [b for b in bs if any(f in b.file.replace("\\", "/").lower() for f in filtros)]
    if args.exclude_files:
        excl = [s.strip().lower().replace("\\", "/") for s in args.exclude_files.split(",") if s.strip()]
        bs = [b for b in bs if not any(f in b.file.replace("\\", "/").lower() for f in excl)]
    if args.context:
        ctx_f = [s.strip() for s in args.context.split(",") if s.strip()]
        bs = [b for b in bs if any(f in (b.contexto or "") for f in ctx_f)]
    if args.exclude_context:
        ctx_x = [s.strip() for s in args.exclude_context.split(",") if s.strip()]
        bs = [b for b in bs if not any(f in (b.contexto or "") for f in ctx_x)]
    glosario = [t for t in leer_glosario(GLOSSARY) if t.ru]
    es_idx = es_index()
    from itertools import groupby
    lotes, actual, palabras = [], [], 0
    for _, grupo in groupby(bs, key=lambda b: b.file):
        grupo = list(grupo)
        p = sum(len(b.en.split()) for b in grupo)
        if actual and (len(actual) + len(grupo) > args.max_entradas or palabras + p > args.max_palabras):
            lotes.append(actual); actual, palabras = [], 0
        for b in grupo:
            n = len(b.en.split())
            if actual and (len(actual) + 1 > args.max_entradas or palabras + n > args.max_palabras):
                lotes.append(actual); actual, palabras = [], 0
            actual.append(b); palabras += n
    if actual:
        lotes.append(actual)
    if not lotes:
        sys.exit("нет непереведённых пар под указанный фильтр")
    out.mkdir(parents=True, exist_ok=True)
    for n, lote in enumerate(lotes, start=1):
        texto = render_lote(n, lote, glosario, es_idx)
        (out / f"{n:04d}.nut").write_bytes(texto.encode("utf-8"))
        (out / f"{n:04d}.orig.nut").write_bytes(texto.encode("utf-8"))
    tam = [len(l) for l in lotes]
    pal = [sum(len(b.en.split()) for b in l) for l in lotes]
    print(f"партий: {len(lotes)}; пар: {len(bs)}; слов: {sum(pal)}")
    print(f"на партию: пар {min(tam)}..{max(tam)} (среднее {sum(tam)/len(tam):.0f}), слов до {max(pal)}")
    print(f"подсказок из испанского: {sum(1 for b in bs if b.en in es_idx)}")
    print(f"папка: {out}")


# ---------- слияние партии ----------

PRONOMBRE_EN_RE = re.compile(
    r"^%(?:they're|they are|they were|they've|they'll|they'd|they|them|their|theirs|themselves"
    r"|person|people|swordsman|noble|sibling|sib|child|offspring)"
    r"(_\w+)?%$", re.I)
TOKEN_RE = re.compile(r"%[A-Za-z_][A-Za-z0-9_']*%")
NUM_PLACE_RE = re.compile(r"\{\d+\}")
IMG_RE = re.compile(r"\[img\][^\[]+\[/img\]")
COLOR_RE = re.compile(r"\[color=")
CAMPO_RE = re.compile(r'^        (en|ru|mode|plural|n1|n2|n5) = ("(?:[^"\\]|\\[\\"nt]|\\x[0-9a-fA-F]{2})*")$')


def campos_estrictos(texto: str):
    campos = {}
    for linea in texto.split("\n")[1:-1]:
        if linea.strip().startswith("//"):
            continue
        m = CAMPO_RE.match(linea)
        if not m:
            return None, f"недопустимая строка в блоке: {linea.strip()[:70]}"
        if m.group(1) in campos:
            return None, f"поле `{m.group(1)}` повторяется"
        campos[m.group(1)] = ast.literal_eval(m.group(2))
    if "en" not in campos:
        return None, "нет `en`"
    if "plural" in campos:
        if not all(k in campos for k in PLURAL_KEYS):
            return None, "у plural-пары нет n1/n2/n5"
    elif "ru" not in campos:
        return None, "нет `ru`"
    if campos.get("mode", "pattern") != "pattern" and "mode" in campos:
        return None, 'единственный допустимый mode — "pattern"'
    return campos, None


def problemas_formales(en: str, ru: str, bloque: str) -> list[str]:
    res = []
    te, ts = set(TOKEN_RE.findall(en)), set(TOKEN_RE.findall(ru))
    faltan = [t for t in te - ts if not PRONOMBRE_EN_RE.match(t)]
    sobran = sorted(ts - te)
    if faltan:
        res.append(f"пропали токены {sorted(faltan)}")
    if sobran:
        res.append(f"лишние токены {sobran}")
    if IMG_RE.findall(en) != IMG_RE.findall(ru):
        res.append("[img] не совпадают")
    if len(COLOR_RE.findall(en)) != len(COLOR_RE.findall(ru)) or en.count("[/color]") != ru.count("[/color]"):
        res.append("[color] не совпадает")
    variantes = lambda s: (s.count("{"), s.count("}"), s.count("|"))
    if variantes(en) != variantes(ru):
        res.append(f"варианты: en {variantes(en)}, ru {variantes(ru)}")
    elif ru.count("|") != ru.count(" | "):
        res.append("черта варианта без пробела с обеих сторон")
    # Шаблоны ::SSU.text подставляют {1}, {2}, … по номеру: набор номеров должен совпадать.
    ph_en, ph_ru = Counter(NUM_PLACE_RE.findall(en)), Counter(NUM_PLACE_RE.findall(ru))
    if ph_en != ph_ru:
        res.append(f"плейсхолдеры {{N}}: en {sorted(ph_en.elements())}, ru {sorted(ph_ru.elements())}")
    if classify(bloque) != "dist":
        res.append("захват/подсказка невалидны для рантайма (уйдёт в wip)")
    return res


def _forma_flexible(ru: str) -> re.Pattern:
    partes = []
    for palabra in ru.lower().replace("ё", "е").split():
        raiz = palabra[: max(2, len(palabra) - 3)] if len(palabra) > 4 else palabra
        partes.append(re.escape(raiz) + r"\w{0,4}")
    return re.compile(r"\b" + r"\W+".join(partes) + r"\b")


def _normaliza(s: str) -> str:
    return s.lower().replace("ё", "е")


def entradas_lote(texto: str):
    """Блоки и строки-игноры (`// en = "..."`) партии в исходном порядке."""
    texto = texto.replace("\r\n", "\n")
    entradas = {b.inicio: b for b in bloques(texto)}
    from dataclasses import dataclass as _dc

    @_dc
    class Ignorado:
        en: str | None
        linea: str

    for i, linea in enumerate(texto.split("\n")):
        m = IGNORADO_RE.match(linea)
        if m:
            entradas[i] = Ignorado(ast.literal_eval(m.group(1)), linea.rstrip())
    return [entradas[i] for i in sorted(entradas)]


def _esqueleto(en: str, marca: re.Pattern) -> str:
    return marca.sub("\0", en)


def cmd_merge(args):
    n = args.n
    out = Path(args.out) if args.out else BATCHES
    nombre = f"{n:04d}"
    f_orig, f_new = out / f"{nombre}.orig.nut", out / f"{nombre}.nut"
    if not f_orig.exists() or not f_new.exists():
        sys.exit(f"нет файлов партии {nombre} в {out}")
    orig = bloques(f_orig.read_text(encoding="utf-8"))
    nuevo = entradas_lote(f_new.read_bytes().decode("utf-8"))
    errores, avisos = [], []
    if len(orig) != len(nuevo):
        sys.exit(f"в партии {len(nuevo)} записей, в оригинале {len(orig)}")
    glosario = [t for t in leer_glosario(GLOSSARY) if t.ru]
    finales = []  # (orig_block, sustituto_texto_o_None, es_ignorado)
    for i, (o, nv) in enumerate(zip(orig, nuevo), start=1):
        donde = f"запись {i} ({o.en[:45]})"
        if not isinstance(nv, Bloque):
            if nv.en != o.en:
                errores.append(f"{donde}: `// en =` с другим текстом")
            else:
                finales.append((o, nv.linea, True))
            continue
        campos, motivo = campos_estrictos(nv.texto)
        if motivo:
            errores.append(f"{donde}: {motivo}")
            continue
        en = campos["en"]
        def _solo_texto(s: str) -> str:
            return re.sub(r"\s+", " ", re.sub(r"<[^>]*>", " ", s)).strip()

        conversion = (re.search(r"<|%s(?!\w)", o.en) and "mode" in campos
                      and (_esqueleto(o.en, re.compile(r"<[^>]*>|%s(?!\w)")) == _esqueleto(en, re.compile(r"<\w+:\w+>"))
                           or (("<" in o.en) and _solo_texto(o.en) == _solo_texto(en))))
        if en != o.en and not conversion:
            errores.append(f"{donde}: `en` изменён")
            continue
        ru = campos.get("ru", "")
        if not ru and "plural" not in campos:
            if "// DUDA:" not in nv.texto:
                avisos.append(f"{donde}: пустой ru без // DUDA")
            finales.append((o, None, False))
            continue
        if "plural" in campos:
            vals = [campos[k] for k in PLURAL_KEYS]
            if any(v == "" for v in vals):
                finales.append((o, None, False))
                continue
            for v in vals:
                errores += [f"{donde}: {p}" for p in problemas_formales(en, v, nv.texto)]
        else:
            limpio = "    {\n%s        en = %s\n        ru = %s\n    }" % (
                '        mode = "pattern"\n' if "mode" in campos else "", literal(en), literal(ru))
            errores += [f"{donde}: {p}" for p in problemas_formales(en, ru, limpio)]
            for t in terminos_en(en, glosario):
                if not _forma_flexible(t.ru).search(_normaliza(ru)):
                    avisos.append(f"ГЛОССАРИЙ {donde}: {t.en} = {t.ru}")
        finales.append((o, nv.texto.replace("\r\n", "\n"), False))
    texto = CORPUS.read_bytes().decode("utf-8")
    lineas = texto.split("\n")
    pendientes = {b.en: b for b in bloques(texto) if not b.ru}
    cambios = []
    if not errores:
        for o, sustituto, _ in finales:
            if sustituto is None:
                continue
            destino = pendientes.get(o.en)
            if destino is None:
                errores.append(f"{o.en[:45]}: нет в корпусе среди непереведённых")
                continue
            cambios.append((destino.inicio, destino.fin, sustituto.split("\n")))
    for inicio, fin, nuevas in sorted(cambios, reverse=True):
        lineas[inicio:fin + 1] = nuevas
    resultado = "\n".join(lineas)
    if not errores:
        from collections import Counter
        cnt = Counter(b.en for b in bloques(resultado) if b.en)
        errores += [f"повтор en после слияния: {en}" for en, k in cnt.items() if k > 1]
    for a in avisos[:40]:
        print(a)
    if len(avisos) > 40:
        print(f"... ещё {len(avisos) - 40} предупреждений")
    if errores:
        for e in errores[:40]:
            print(e)
        print(f"партия {nombre} отклонена: {len(errores)} ошибок; корпус не тронут")
        return 1
    if getattr(args, "check", False):
        bs_new = [x for x in nuevo if isinstance(x, Bloque)]
        print(f"партия {nombre}: проверка пройдена; переведено {sum(1 for x in bs_new if get_field(x.texto, 'ru') or has_key(x.texto, 'plural'))}, "
              f"дум {sum(1 for x in bs_new if '// DUDA:' in x.texto)}, "
              f"игноров {len(nuevo) - len(bs_new)}, предупреждений {len(avisos)}")
        return 0
    CORPUS.write_bytes(resultado.encode("utf-8"))
    bs_new = [x for x in nuevo if isinstance(x, Bloque)]
    print(f"партия {nombre} слита: переведено {sum(1 for x in bs_new if get_field(x.texto, 'ru') or has_key(x.texto, 'plural'))}, "
          f"дум {sum(1 for x in bs_new if '// DUDA:' in x.texto)}, "
          f"игноров {len(nuevo) - len(bs_new)}, предупреждений {len(avisos)}")
    return 0


def cmd_dudas(args):
    out = Path(args.out) if args.out else BATCHES
    for f in sorted(out.glob("[0-9][0-9][0-9][0-9].nut")):
        for b in bloques(f.read_text(encoding="utf-8")):
            for d in re.findall(r"// DUDA: (.*)", b.texto):
                print(f"{f.stem} | {(b.en or '')[:60]} | {d.strip()}")
    return 0


# --------------------------------------------------------------------------
# Триаж внутренних строк и отчёт по омонимам
# --------------------------------------------------------------------------

def cargar_internos_es() -> dict[str, tuple[str, str, str]]:
    """en -> (file, context, reason) из испанского корпуса v19.

    Берём только вердикты «внутренняя строка / идентификатор экрана», без
    «en base_es» (в испанском корпусе base_es перекрывал базовый перевод).
    """
    if ES_CORPUS is None or not ES_CORPUS.exists():
        return {}
    lineas = ES_CORPUS.read_text(encoding="utf-8").split("\n")
    file, ctx, out = "?", None, {}
    ign_re = re.compile(r'^    // en = ("(?:[^"\\]|\\.)*")(.*)$')
    f_re = re.compile(r"^\s*// FILE: (.+)$")
    c_re = re.compile(r"^\s*// context: (.+)$")
    for i, l in enumerate(lineas):
        m = f_re.match(l)
        if m:
            file = m.group(1).strip()
            continue
        m = c_re.match(l)
        if m:
            ctx = m.group(1).strip()
            continue
        m = ign_re.match(l)
        if not m:
            continue
        en = ast.literal_eval(m.group(1))
        rest = m.group(2).strip()
        r = ""
        if "//" in rest:
            r = rest.split("//", 1)[1].strip()
        else:
            for j in range(i + 1, min(i + 3, len(lineas))):
                t = lineas[j].strip()
                if not t:
                    continue
                if (t.startswith("//") and not t.startswith("// en =")
                        and not t.startswith("// FILE:") and not t.startswith("// context:")):
                    r = t[2:].strip()
                break
        if r and r != "en base_es":
            out[en] = (file, ctx, r)
    return out


def _motivo_es_ru(r: str) -> str:
    rl = r.lower()
    if "identificador de pantalla" in rl:
        return "идентификатор экрана"
    if "string.replace" in rl:
        return "строка для MSU.String.replace (экран)"
    if any(w in rl for w in ("color", "plantilla", "patrón", "cubierto")):
        return "ключ шаблона/цвета"
    if any(w in rl for w in ("log", "depuración", "debug", "error del registro", "mensaje de error")):
        return "отладочный лог"
    if any(w in rl for w in ("clave", "identificador", "constante", "etiqueta", "variable",
                             "hash", "índice", "nombre de", "id de", "id interno", "sufijo")):
        return "внутренний ключ"
    return "внутренняя строка (v19)"


def motivo_interno(b: Bloque, es_map: dict[str, tuple[str, str, str]]) -> str | None:
    """Причина пометить пару внутренней или None."""
    en = b.en or ""
    ctx = b.contexto or ""
    cl = ctx.lower()
    f = b.file.lower()
    if en in es_map:
        old_file, _old_ctx, old_r = es_map[en]
        # вердикт v19 переносим, только если файл тот же (иначе смысл строки мог смениться)
        if old_file.lower() == f:
            return _motivo_es_ru(old_r)
    if re.search(r"log(Debug|Info|Warning|Error)\b|::log\b|Debug\.print", ctx, re.I):
        return "отладочный лог"
    if "::MSU.String.replace()" in ctx:
        return "фрагмент замены MSU.String.replace (не самостоятельный текст)"
    if re.search(r"\.flag$", cl) and "ssu.sequences" in cl:
        return "внутренний флаг Sequence"
    if re.search(r"\.type$", cl) and ("addeddefobjects" in cl or "defobjects" in cl or "addnewitemtype" in cl):
        return "внутренний тип def-объекта"
    if "hookhelper.hookspecificitemskill" in cl and en == "Container":
        return "имя слота (hardReset)"
    if re.search(r"\.id$", cl) and re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", en):
        return "внутренний идентификатор"
    if re.search(r"setScreen\(\)|Screens\.push\(\)\.ID|getOptionInEventScreen", ctx) and re.fullmatch(r"[A-Za-z][A-Za-z0-9]*", en):
        return "идентификатор экрана/варианта"
    if re.search(r"::Const\.World\.Spawn\.\w+\.Name$", ctx) and re.fullmatch(r"[A-Za-z][A-Za-z0-9]*", en):
        return "внутреннее имя списка спавна"
    if b.file.endswith("mod_sellswords/config/ssu_a_skill_defs.nut") and re.search(r"\.ID$", ctx):
        return "внутренний идентификатор def-объекта"
    return None


def cmd_triage(args):
    bs = load_corpus()
    es_map = cargar_internos_es()
    pend = [b for b in bs if not b.ru]
    found = []
    for b in pend:
        r = motivo_interno(b, es_map)
        if r:
            found.append((b, r))
    from collections import Counter
    c = Counter(r for _, r in found)
    print(f"кандидатов во внутренние: {len(found)} (из {len(pend)} непереведённых)")
    for r, n in c.most_common():
        print(f"  {n:4d}  {r}")
    by_reason: dict[str, list[Bloque]] = {}
    for b, r in found:
        by_reason.setdefault(r, []).append(b)
    if args.show:
        n = args.show
        for r, arr in sorted(by_reason.items(), key=lambda kv: -len(kv[1])):
            print(f"--- {r} ({len(arr)}) ---")
            for b in arr[:n]:
                print(f"   {b.en[:44]!r:48} {b.file.split(chr(92))[-1][:26]:26} ctx: {(b.contexto or '')[:48]}")
    BUILD.mkdir(parents=True, exist_ok=True)
    filas = ["en\treason\tfile\tcontext"]
    for b, r in sorted(found, key=lambda x: (x[1], x[0].file, x[0].en or "")):
        filas.append("\t".join([(b.en or "").replace("\n", "\\n"), r, b.file, (b.contexto or "")]))
    (BUILD / "triage.tsv").write_text("\n".join(filas) + "\n", encoding="utf-8", newline="\n")
    print(f"отчёт: {(BUILD / 'triage.tsv').relative_to(REPO)}")
    if not args.apply:
        if not args.show:
            print("(пробный прогон; для применения: triage --apply)")
        return
    texto = CORPUS.read_bytes().decode("utf-8")
    lineas = texto.split("\n")
    for b, r in sorted(found, key=lambda x: x[0].inicio, reverse=True):
        lineas[b.inicio:b.fin + 1] = [f"    // en = {literal(b.en)}  // {r}"]
    CORPUS.write_bytes("\n".join(lineas).encode("utf-8"))
    print(f"помечено внутренними: {len(found)}; корпус обновлён")


def cmd_homonyms(args):
    bs = load_corpus()
    pend = [b for b in bs if not b.ru]
    rows = []
    for b in pend:
        en = (b.en or "").strip()
        if len(en.split()) != 1 or not re.fullmatch(r"[A-Za-z][A-Za-z'’\-]*", en):
            continue
        k = content_kind(b)
        if k == "список имён" or "character_names" in b.file or "world_location_names" in b.file:
            continue
        rows.append((k, b))
    from collections import Counter
    c = Counter(k for k, _ in rows)
    print(f"однословных непереведённых (без списков имён): {len(rows)}")
    for k, n in c.most_common():
        print(f"  {n:4d}  {k}")
    BUILD.mkdir(parents=True, exist_ok=True)
    filas = ["en\tkind\tfile\tcontext"]
    for k, b in sorted(rows, key=lambda x: (x[0], x[1].file, x[1].en or "")):
        filas.append("\t".join([b.en or "", k, b.file, b.contexto or ""]))
    (BUILD / "homonyms.tsv").write_text("\n".join(filas) + "\n", encoding="utf-8", newline="\n")
    print(f"отчёт: {(BUILD / 'homonyms.tsv').relative_to(REPO)}")
    if args.list:
        for k, b in rows[:args.list]:
            print(f"  {k:12} {b.en!r:20} {b.file.split(chr(92))[-1][:28]:28} {(b.contexto or '')[:50]}")


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    ap = argparse.ArgumentParser(prog="ssbru.py", description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)

    p = sub.add_parser("extract", help=f"извлечь корпус из upstream/sellswords-{SSU_TAG}")
    p.add_argument("--forzar", action="store_true")
    p.set_defaults(func=cmd_extract)

    p = sub.add_parser("reuse-legends", help="зашить в корпус общие пары из bb-legends-ru")
    p.add_argument("--src", default=None, help="корпус Legends RU (по умолчанию ../bb-legends-ru/corpus/mod_legends_ru.nut)")
    p.set_defaults(func=cmd_reuse_legends)

    p = sub.add_parser("status", help="сводка по корпусу")
    p.add_argument("--files", action="store_true")
    p.add_argument("--wip", type=int, default=0)
    p.set_defaults(func=cmd_status)

    p = sub.add_parser("build", help="собрать мод (и поставить в data с --install)")
    p.add_argument("--install", action="store_true")
    p.set_defaults(func=cmd_build)

    p = sub.add_parser("glossary", help="обновить список терминов глоссария")
    p.set_defaults(func=cmd_glossary)

    p = sub.add_parser("split", help="разбить непереведённые пары на партии")
    p.add_argument("--max-entradas", type=int, default=MAX_ENTRADAS)
    p.add_argument("--max-palabras", type=int, default=MAX_PALABRAS)
    p.add_argument("--out", default=None)
    p.add_argument("--files", default=None, help="только файлы, чей путь содержит одну из подстрок (через запятую)")
    p.add_argument("--exclude-files", default=None, help="исключить файлы, чей путь содержит подстроку (через запятую)")
    p.add_argument("--context", default=None, help="только пары, чей context содержит одну из подстрок (через запятую)")
    p.add_argument("--exclude-context", default=None, help="исключить пары, чей context содержит подстроку (через запятую)")
    p.add_argument("--forzar", action="store_true")
    p.set_defaults(func=cmd_split)

    p = sub.add_parser("merge", help="проверить и влить партию N в корпус")
    p.add_argument("n", type=int)
    p.add_argument("--out", default=None)
    p.add_argument("--check", action="store_true", help="только проверить партию, не меняя корпус")
    p.set_defaults(func=cmd_merge)

    p = sub.add_parser("dudas", help="список // DUDA: из партий")
    p.add_argument("--out", default=None)
    p.set_defaults(func=cmd_dudas)

    p = sub.add_parser("triage", help="найти (и пометить) внутренние строки, которые не переводятся")
    p.add_argument("--apply", action="store_true")
    p.add_argument("--show", type=int, default=0, help="показать по N примеров на причину")
    p.set_defaults(func=cmd_triage)

    p = sub.add_parser("homonyms", help="отчёт по однословным строкам (потенциальные омонимы)")
    p.add_argument("--list", type=int, default=0)
    p.set_defaults(func=cmd_homonyms)

    args = ap.parse_args(argv)
    rc = args.func(args)
    if rc:
        sys.exit(rc)


if __name__ == "__main__":
    main()
