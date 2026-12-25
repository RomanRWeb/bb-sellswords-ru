#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Сканер строк Sellswords Updated: JS-словарь, Squirrel-покрытие и diff версий.

Команды:
    python tools/scan_strings.py js [--source PATH] [--out build/js_strings.tsv]
    python tools/scan_strings.py nut [--source PATH] [--corpus corpus/mod_sellswords_ru.nut]
                                     [--out build/nut_strings.tsv]
    python tools/scan_strings.py diff --old PATH --new PATH [--out build/source_diff.tsv]

PATH — каталог (например, upstream/sellswords-9.1.5) или zip-архив SSU.
Скрипт ничего не меняет в исходниках/корпусе; отчёт пишется в build/.
"""
from __future__ import annotations

import argparse
import ast
import collections
import html
import os
import pathlib
import re
import sys
import zipfile

REPO = pathlib.Path(__file__).resolve().parents[1]
SCRIPT_EXT = {".nut", ".js"}


def default_source() -> pathlib.Path:
    env = os.environ.get("BB_SSU_SOURCE")
    if env:
        return pathlib.Path(env)
    upstream = REPO / "upstream"
    candidates = sorted(upstream.glob("sellswords-*")) if upstream.is_dir() else []
    if candidates:
        return candidates[-1]
    return upstream / "sellswords-9.1.5"


DEFAULT_SOURCE = default_source()


# --------------------------------------------------------------------------
# Разбор строковых литералов

def _is_ident_char(c: str) -> bool:
    return c.isalnum() or c in "_$"


def _safe_chr(cp: int) -> str:
    if 0xD800 <= cp <= 0xDFFF or cp < 0 or cp > 0x10FFFF:
        return "\ufffd"
    return chr(cp)


def _decode_escapes(s: str) -> str:
    out = []
    i = 0
    n = len(s)
    simple = {"n": "\n", "t": "\t", "r": "\r", '"': '"', "'": "'", "\\": "\\",
              "/": "/", "b": "\b", "f": "\f", "v": "\v", "0": "\0"}
    while i < n:
        c = s[i]
        if c == "\\" and i + 1 < n:
            e = s[i + 1]
            if e == "u":
                if i + 2 < n and s[i + 2] == "{":
                    k = s.find("}", i + 3)
                    if k != -1:
                        try:
                            out.append(_safe_chr(int(s[i + 3:k], 16)))
                            i = k + 1
                            continue
                        except ValueError:
                            pass
                if i + 5 < n:
                    try:
                        cp = int(s[i + 2:i + 6], 16)
                    except ValueError:
                        cp = None
                    if cp is not None:
                        if 0xD800 <= cp <= 0xDBFF and i + 11 < n and s[i + 6:i + 8] == "\\u":
                            try:
                                low = int(s[i + 8:i + 12], 16)
                            except ValueError:
                                low = None
                            if low is not None and 0xDC00 <= low <= 0xDFFF:
                                out.append(_safe_chr(0x10000 + ((cp - 0xD800) << 10) + (low - 0xDC00)))
                                i += 12
                                continue
                        out.append(_safe_chr(cp))
                        i += 6
                        continue
            elif e == "x" and i + 3 < n:
                try:
                    out.append(chr(int(s[i + 2:i + 4], 16)))
                    i += 4
                    continue
                except ValueError:
                    pass
            elif e in simple:
                out.append(simple[e])
                i += 2
                continue
            elif e == "\n":
                i += 2
                continue
            out.append(e)
            i += 2
            continue
        out.append(c)
        i += 1
    return "".join(out)


_REGEX_WORDS = {"return", "case", "typeof", "void", "delete", "new", "throw",
                "else", "do", "in", "of", "yield", "await"}
_REGEX_PUNCT = set("(=:[,!&|?{};+-*%<>~^")
_REGEX_AFTER = _REGEX_PUNCT | _REGEX_WORDS | {"", "=>"}


def extract_strings(source: str, lang: str = "nut"):
    """Возвращает список (value, line, snippet) строковых литералов.

    Это не полный парсер языков, но аккуратно пропускает комментарии
    (//, /* */, # в Squirrel) и корректно читает обычные/одинарные/шаблонные
    (JS) и verbatim @"..." (Squirrel) строки. Для поиска строк UI этого
    достаточно.
    """
    out = []
    i = 0
    n = len(source)
    line = 1

    def snippet_at(pos: int) -> str:
        a = source.rfind("\n", 0, pos) + 1
        b = source.find("\n", pos)
        if b < 0:
            b = n
        return source[a:b].strip()[:240]

    prev_sig = ""
    while i < n:
        c = source[i]
        if c == "\n":
            line += 1
            i += 1
            continue
        if c in " \t\r":
            i += 1
            continue
        if c == "/" and i + 1 < n and source[i + 1] == "/":
            j = source.find("\n", i + 2)
            i = n if j < 0 else j
            continue
        if c == "/" and i + 1 < n and source[i + 1] == "*":
            j = source.find("*/", i + 2)
            if j < 0:
                break
            line += source.count("\n", i, j + 2)
            i = j + 2
            continue
        if lang == "nut" and c == "#":
            j = source.find("\n", i + 1)
            i = n if j < 0 else j
            continue
        if lang == "js" and c == "/":
            # regexp literal или деление: после операторов/открывающих скобок
            # и ключевых слов (return, case, typeof...) это обычно regexp;
            # пропускаем его, чтобы кавычки внутри не ломали разбор.
            if prev_sig in _REGEX_AFTER:
                j = i + 1
                in_class = False
                while j < n:
                    ch = source[j]
                    if ch == "\\":
                        j += 2
                        continue
                    if ch == "[":
                        in_class = True
                    elif ch == "]":
                        in_class = False
                    elif ch == "/" and not in_class:
                        j += 1
                        while j < n and source[j].isalpha():
                            j += 1
                        break
                    elif ch == "\n":
                        break
                    j += 1
                i = j
                prev_sig = "value"
                continue
        if lang == "nut" and c == "@" and i + 1 < n and source[i + 1] == '"':
            start_line = line
            j = i + 2
            buf = []
            while j < n:
                if source[j] == '"':
                    if j + 1 < n and source[j + 1] == '"':
                        buf.append('"')
                        j += 2
                        continue
                    break
                if source[j] == "\n":
                    line += 1
                buf.append(source[j])
                j += 1
            # @"..." в Squirrel — verbatim-строка: обратные слэши не экранируют.
            out.append(("".join(buf), start_line, snippet_at(i)))
            i = j + 1
            prev_sig = "value"
            continue
        if c in ('"', "'") or (lang == "js" and c == "`"):
            q = c
            start_line = line
            j = i + 1
            buf = []
            while j < n:
                ch = source[j]
                if ch == "\\":
                    if j + 1 < n:
                        buf.append(source[j:j + 2])
                        if source[j + 1] == "\n":
                            line += 1
                        j += 2
                        continue
                if ch == q:
                    break
                if ch == "\n":
                    line += 1
                    if q != "`":
                        break
                buf.append(ch)
                j += 1
            value = "".join(buf) if (lang == "js" and q == "`") else _decode_escapes("".join(buf))
            out.append((value, start_line, snippet_at(i)))
            i = j + 1
            prev_sig = "value"
            continue
        if _is_ident_char(c):
            j = i + 1
            while j < n and _is_ident_char(source[j]):
                j += 1
            prev_sig = source[i:j]
            i = j
            continue
        if lang == "js" and c == ">" and i > 0 and source[i - 1] == "=":
            prev_sig = "=>"
            i += 1
            continue
        if lang == "js" and c in "+-" and prev_sig == c:
            prev_sig = c + c
            i += 1
            continue
        prev_sig = c
        i += 1
    return out


# --------------------------------------------------------------------------
# Загрузка источников

def _normalize_text(s: str) -> str:
    if s.startswith("\ufeff"):
        s = s[1:]
    return s.replace("\r\n", "\n").replace("\r", "\n")


def iter_sources(path: pathlib.Path, exts=SCRIPT_EXT):
    """Yield (relative_name, text) из zip или каталога."""
    if path.is_file() and path.suffix.lower() == ".zip":
        try:
            with zipfile.ZipFile(path) as z:
                for info in sorted(z.infolist(), key=lambda x: x.filename):
                    n = info.filename
                    if info.is_dir() or pathlib.PurePosixPath(n).suffix not in exts:
                        continue
                    text = z.read(n).decode("utf-8", "replace")
                    yield n, _normalize_text(text)
        except zipfile.BadZipFile as exc:
            raise SystemExit(f"повреждён zip {path}: {exc}")
    elif path.is_dir():
        for p in sorted(path.rglob("*")):
            if not p.is_file() or p.suffix not in exts:
                continue
            if ".git" in p.parts:
                continue
            text = p.read_text(encoding="utf-8", errors="replace")
            yield str(p.relative_to(path)).replace("\\", "/"), _normalize_text(text)
    else:
        raise SystemExit(f"нет файла/каталога: {path}")


# --------------------------------------------------------------------------
# Фильтр кандидатов на UI-строку

_PATH_RE = re.compile(
    r"^(?:(?:[A-Za-z0-9_.-]+)[/\\])+[A-Za-z0-9_.-]+\.(?:png|jpe?g|gif|bmp|dds|ogg|wav|mp3|css|nut|js|html?)$",
    re.I,
)
_PATH_DIR_RE = re.compile(r"^(?:gfx|sounds|scripts|ui|data|mod_legends|mod_sellswords|mod_msu)/\S*$", re.I)
_FILE_ONLY_RE = re.compile(r"^[\w.-]+\.(?:png|jpe?g|gif|bmp|dds|ogg|wav|mp3|css|nut|js|html?)$", re.I)

_CSS_PROP_RE = (
    r"(?:display|position|font(?:-size|-family|-weight)?|height|width|max-[\w-]+|min-[\w-]+|"
    r"left|right|top|bottom|color|background(?:-color)?|margin(?:-[\w-]+)?|padding(?:-[\w-]+)?|"
    r"opacity|border(?:-[\w-]+)?|flex(?:-[\w-]+)?|align-[\w-]+|justify-[\w-]+|overflow|"
    r"visibility|z-index|cursor|line-height|letter-spacing|white-space|transition|transform|"
    r"pointer-events|text-[\w-]+)"
)
_CSS_DECL = r"(?:" + _CSS_PROP_RE + r")\s*:\s*[^;{}\n]+;"
_CSS_RE = re.compile(
    r"^\s*(?:[.#][\w-]+(?:\s*[,>+~]\s*[.#]?[\w-]+)*|[A-Za-z][\w-]*(?:\s*,\s*[.#]?[\w-]+)+)\s*\{"
    r"|^\s*(?:" + _CSS_DECL + r"\s*)+$",
    re.I,
)

_DEBUG_SNIPPET_RE = re.compile(
    r"console\.(?:log|error|warn|debug|info)\s*\("
    r"|\b(?:logDebug|logInfo|logWarning|logError|printLog)\s*\("
    r"|::Legends\.Mod\.Debug\b|\bDebug\.print"
    r"|::log\s*\("
    r"|(?:^|[^\w\"'\\])print\s*\("
    r"|\bassert\s*\("
    r"|(?:^|[;{}]\s*|\belse\s+)throw\s+[\"']",
    re.I,
)

_UI_CONTEXT_RE = re.compile(
    r"\.(?:text|html|append|prepend)\s*\("
    r"|createTextButton\s*\(|createTabTextButton\s*\(|changeButtonText\s*\("
    r"|showMessage\s*\(|bindTooltip\s*\(|createDialog\s*\(|createPopupDialog\s*\("
    r"|\b[\w.]*(?:Name|Text|Title|Description|Caption|Label|Subtitle|Prompt|Tooltip|Headers?|Buttons?|Labels?|Names?|Options?|Strings?)\s*[:=]"
    r"|\b(?:push|add|setTitle|setText|format|changeProgressbarLabel)\s*\(",
    re.I,
)

_CAPTURE_TAG_RE = re.compile(r"<[A-Za-z_]\w*:\w+>")
_HTML_TAG_RE = re.compile(r"</?[A-Za-z][^>\n]*>|<!--.*?-->", re.S)


def visible_text(s: str) -> str:
    """Видимый текст строки: без HTML/BBCode-тегов и сущностей.

    Rosetta-захваты вида <name:str> сохраняются, чтобы шаблонные строки не
    превращались в пустышку.
    """
    if "<" not in s and "[" not in s and "&" not in s:
        return s
    t = re.sub(r"\[img[^\]]*\][^\[]*\[/img[^\]]*\]", " ", s, flags=re.I)
    t = re.sub(r"\[/?[A-Za-z][^\]]*\]", " ", t)

    def repl_tag(m: re.Match) -> str:
        return m.group(0) if _CAPTURE_TAG_RE.fullmatch(m.group(0)) else " "

    t = _HTML_TAG_RE.sub(repl_tag, t)
    # Незакрытый тег в конце строки (склейка разметки в JS: '<div class="...').
    # Без регулярного выражения с якорем: на строках с множеством '<' без '>'
    # оно даёт квадратичный откат.
    last_lt = t.rfind("<")
    if last_lt != -1:
        last_gt = t.rfind(">")
        if last_lt > last_gt and last_lt + 1 < len(t):
            nxt = t[last_lt + 1]
            if (nxt.isalpha() or nxt in "/!") and "\n" not in t[last_lt:]:
                t = t[:last_lt]
    if "&" in t:
        t = re.sub(r"&(?:nbsp|amp|lt|gt|quot|apos|#\d+|#x[0-9a-fA-F]+);",
                   lambda m: html.unescape(m.group(0)), t)
    t = re.sub(r"\s+", " ", t).strip()
    return t


def lookup_variants(s: str):
    out = [s]
    vis = visible_text(s).strip()
    if vis and vis != s:
        out.append(vis)
    return out


def _looks_like_path(s: str) -> bool:
    return bool(_PATH_RE.match(s) or _PATH_DIR_RE.match(s) or _FILE_ONLY_RE.match(s))


def is_candidate(text: str) -> bool:
    s = visible_text(text.strip()).strip()
    if len(s) < 2 or s == "use strict":
        return False
    if not any(ch.isalpha() for ch in s):
        return False
    if _looks_like_path(s) or _CSS_RE.search(s):
        return False
    # CSS-селектор без блока правил, список CSS-классов, разметка как данные.
    # Проверки линейные (без вложенных квантификаторов в regex).
    if s[:1] in ".#" and any(ch.isspace() for ch in s):
        tokens = s.split()
        if len(tokens) >= 2 and all(tok and all(ch.isalnum() or ch in "_-#." for ch in tok)
                                   for tok in tokens) \
                and all(tok in (">", "+", "~") or "." in tok or "#" in tok or "-" in tok
                        for tok in tokens):
            return False
    tokens = s.split()
    if tokens and all(len(tok) > 1 and tok[0].islower() and "-" in tok
                      and re.fullmatch(r"[a-z0-9-]+", tok) for tok in tokens):
        return False
    if re.match(r"^(?:style|class)\s*=", s, re.I):
        return False
    # Слишком похоже на технический идентификатор/CSS-класс:
    if not any(ch.isspace() for ch in s):
        if not re.match(r"^[A-Z][A-Za-z0-9'’\-]*[.!?:]?$", s):
            return False
    if re.match(r"^[a-z0-9]+(?:[-_][a-z0-9]+)+$", s):
        return False
    if re.match(r"^[a-z]+[A-Z].*$", s) and not any(ch.isspace() for ch in s):
        return False
    return True


def api_hint(snippet: str, lang: str = "") -> str:
    patterns = [
        r"\.html\(", r"\.text\(", r"\.append\(", r"createTextButton\(",
        r"createTabTextButton\(", r"changeButtonText\(", r"createDialog\(",
        r"createPopupDialog\(", r"showMessage\(", r"bindTooltip\(",
        r"addPopupDialog(?:Button|Content)\(", r"\.changeProgressbarLabel\(",
        r"::format\(", r"::Legends\.tooltip\(", r"buildTextFromTemplate\(",
        r"createScreens", r"m\.Description", r"m\.Name", r"\.Text\s*=",
    ]
    for p in patterns:
        if re.search(p, snippet):
            return p.replace("\\", "").replace("(", "").replace("::", "")[:36]
    return ""


def _ui_context(snippet: str, lang: str) -> bool:
    return bool(api_hint(snippet, lang) or _UI_CONTEXT_RE.search(snippet))


def _single_word_without_context(s: str, snippet: str, lang: str) -> bool:
    vis = visible_text(s.strip()).strip()
    if not vis or any(ch.isspace() for ch in vis):
        return False
    if _CAPTURE_TAG_RE.search(vis):
        return False
    return not _ui_context(snippet, lang)


def is_ui_candidate(text: str, snippet: str, lang: str = "") -> bool:
    if _DEBUG_SNIPPET_RE.search(snippet):
        return False
    if not is_candidate(text):
        return False
    vis = visible_text(text.strip()).strip()
    if not vis:
        return False
    if len(vis.split()) == 1 and re.match(r"^[A-Za-z_$][\w$]*$", vis) \
            and not _ui_context(snippet, lang):
        return False
    return True


# --------------------------------------------------------------------------
# Словари JS/NUT из нашего пака

def pack_dictionary_keys():
    keys = set()
    for path in sorted((REPO / "pack").rglob("*.js")):
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(r"""(["'])((?:\\.|(?!\1).){1,400}?)\1\s*:\s*(["'])(?:\\.|(?!\3).){1,600}?\3""",
                              text, re.S):
            keys.add(_decode_escapes(m.group(2)))
    return keys


def pack_nut_dictionary_keys():
    keys = set()
    for path in sorted((REPO / "pack").rglob("*.nut")):
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(r'\[\s*"((?:\\.|[^"\\])*)"\s*\]\s*=\s*"', text):
            keys.add(_decode_escapes(m.group(1)))
    return keys


def pack_keys():
    return pack_dictionary_keys() | pack_nut_dictionary_keys()


# --------------------------------------------------------------------------
# Squirrel-корпус Rosetta

def corpus_data(path: pathlib.Path):
    """Возвращает (активные en-пары, внутренние // en идентификаторы)."""
    if not path.exists():
        raise SystemExit(f"нет корпуса: {path}")
    text = path.read_text(encoding="utf-8", errors="replace")
    active = set()
    internal = set()
    active_re = re.compile(r"""^\s*en\s*=\s*(?P<q>"(?:[^"\\]|\\.)*")""", re.M)
    internal_re = re.compile(r"""^\s*//\s*en\s*=\s*(?P<q>"(?:[^"\\]|\\.)*")""", re.M)
    for m in active_re.finditer(text):
        try:
            active.add(ast.literal_eval(m.group("q")))
        except Exception:
            pass
    for m in internal_re.finditer(text):
        try:
            internal.add(ast.literal_eval(m.group("q")))
        except Exception:
            pass
    return active, internal


_PRINTF_RE = re.compile(r"%(?:\d+\$)?[\-+ #0]*(?:\d+|\*)?(?:\.(?:\d+|\*))?[diuoxXfFeEgGcs]")


def norm_placeholders(s: str) -> str:
    s = re.sub(r"<[^>\n]*>", "<*>", s)
    s = s.replace("%%", "%")
    s = _PRINTF_RE.sub("<*>", s)
    return s


# --------------------------------------------------------------------------
# Команды

def _tsv_cell(x) -> str:
    if not isinstance(x, str):
        x = str(x)
    return re.sub(r"[\x00-\x1f\x7f]+", " ", x.replace("\t", " ").replace("\r", " ").replace("\n", " "))


def _write_tsv(out: pathlib.Path, header: str, rows):
    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", encoding="utf-8", newline="\n") as f:
        f.write(header + "\n")
        for r in rows:
            f.write("\t".join(_tsv_cell(x) for x in r) + "\n")


def _rel_out(out: pathlib.Path) -> str:
    return str(out.relative_to(REPO)) if out.is_relative_to(REPO) else str(out)


def cmd_js(args):
    source = pathlib.Path(args.source)
    known = pack_keys()
    active, _internal = corpus_data(REPO / "corpus" / "mod_sellswords_ru.nut")
    active_stripped = {e.strip() for e in active}
    active_norm = {norm_placeholders(e) for e in active}
    rows = []
    stats = collections.Counter()
    files = 0
    for rel, text in iter_sources(source, {".js"}):
        files += 1
        for value, line, snippet in extract_strings(text, "js"):
            s = value.strip()
            if not is_candidate(s):
                continue
            if _DEBUG_SNIPPET_RE.search(snippet):
                stats["debug"] += 1
                continue
            variantes = lookup_variants(value) + lookup_variants(s)
            status = "candidate"
            if any(v in known for v in variantes):
                status = "dict"
            elif any(v in active or v.strip() in active_stripped for v in variantes):
                status = "corpus"
            elif any(norm_placeholders(v) in active_norm for v in variantes):
                status = "corpus_norm"
            elif _single_word_without_context(s, snippet, "js"):
                status = "ident"
            stats[status] += 1
            if args.all or status == "candidate":
                rows.append((status, rel, str(line), api_hint(snippet, "js"), s, snippet))
    out = pathlib.Path(args.out) if args.out else REPO / "build" / "js_strings.tsv"
    _write_tsv(out, "status\tfile\tline\tapi\tstring\tsnippet", rows)
    print(f"JS: файлов: {files}; кандидатов: {stats['candidate']}, уже в словаре: {stats['dict']}, "
          f"в корпусе: {stats['corpus'] + stats['corpus_norm']}, отладочных: {stats['debug']}, "
          f"идентификаторов: {stats['ident']}")
    print(f"отчёт: {_rel_out(out)} ({len(rows)} строк)")
    return 0


def cmd_nut(args):
    source = pathlib.Path(args.source)
    corpus_path = pathlib.Path(args.corpus) if args.corpus else REPO / "corpus" / "mod_sellswords_ru.nut"
    active, internal = corpus_data(corpus_path)
    active_stripped = {e.strip() for e in active}
    active_norm = {norm_placeholders(e) for e in active}
    active_join = "\n".join(active)
    known = pack_keys()
    rows = []
    stats = collections.Counter()
    files = 0
    for rel, text in iter_sources(source, {".nut"}):
        files += 1
        for value, line, snippet in extract_strings(text, "nut"):
            raw_s = value
            s = value.strip()
            if not is_candidate(s):
                continue
            if _DEBUG_SNIPPET_RE.search(snippet):
                stats["debug"] += 1
                continue
            variantes = lookup_variants(raw_s) + lookup_variants(s)
            if any(v in known for v in variantes):
                status = "dict"
            elif any(v in active or v.strip() in active_stripped for v in variantes):
                status = "corpus"
            elif any(v.strip() in internal for v in variantes):
                status = "internal"
            elif any(norm_placeholders(v) in active_norm for v in variantes):
                status = "corpus_norm"
            elif any(len(v) >= 8 and (" " in v or len(v) >= 25) and v in active_join for v in variantes):
                status = "corpus_part"
            elif _single_word_without_context(s, snippet, "nut"):
                status = "ident"
            else:
                status = "missing"
            stats[status] += 1
            if args.all or status == "missing":
                rows.append((status, rel, str(line), api_hint(snippet, "nut"), s, snippet))
    out = pathlib.Path(args.out) if args.out else REPO / "build" / "nut_strings.tsv"
    _write_tsv(out, "status\tfile\tline\tapi\tstring\tsnippet", rows)
    print(f"NUT: файлов: {files}; в корпусе: {stats['corpus']}, по шаблону: {stats['corpus_norm']}, "
          f"частью строки: {stats['corpus_part']}, в словаре пака: {stats['dict']}, "
          f"внутренних: {stats['internal']}, отладочных: {stats['debug']}, "
          f"идентификаторов: {stats['ident']}, не найдено: {stats['missing']}")
    print(f"отчёт: {_rel_out(out)} ({len(rows)} строк)")
    return 0


def _load_tree(path: pathlib.Path):
    return {rel: text for rel, text in iter_sources(path, SCRIPT_EXT)}


def cmd_diff(args):
    old = _load_tree(pathlib.Path(args.old))
    new = _load_tree(pathlib.Path(args.new))

    def extract_map(text, rel):
        lang = "js" if rel.endswith(".js") else "nut"
        d = {}
        for value, line, snippet in extract_strings(text, lang):
            if value == "":
                continue
            d[(value,)] = d.get((value,), []) + [(line, snippet)]
        return d

    rows = []
    files_added = files_removed = files_changed = 0
    files_literals = set()
    added_count = removed_count = ui_count = 0
    for rel in sorted(set(old) | set(new)):
        a = old.get(rel)
        b = new.get(rel)
        if a is not None and b is not None and a == b:
            continue
        if a is None:
            files_added += 1
        elif b is None:
            files_removed += 1
        else:
            files_changed += 1
        ma = extract_map(a or "", rel)
        mb = extract_map(b or "", rel)
        lang = "js" if rel.endswith(".js") else "nut"
        for (s,), locs in mb.items():
            if (s,) not in ma:
                line, snippet = locs[0]
                cand = is_ui_candidate(s, snippet, lang)
                added_count += 1
                ui_count += int(cand)
                files_literals.add(rel)
                rows.append(("added", rel, str(line), "yes" if cand else "no", s, snippet))
        for (s,), locs in ma.items():
            if (s,) not in mb:
                line, snippet = locs[0]
                cand = is_ui_candidate(s, snippet, lang)
                removed_count += 1
                ui_count += int(cand)
                files_literals.add(rel)
                rows.append(("removed", rel, str(line), "yes" if cand else "no", s, snippet))
    out = pathlib.Path(args.out) if args.out else REPO / "build" / "source_diff.tsv"
    _write_tsv(out, "change\tfile\tline\tui_candidate\tstring\tsnippet", rows)
    print(f"DIFF: файлов: добавлено {files_added}, удалено {files_removed}, изменено {files_changed} "
          f"(литералы изменились в {len(files_literals)}); литералов: +{added_count}/-{removed_count}, "
          f"ui-кандидатов: {ui_count}")
    print(f"отчёт: {_rel_out(out)}")
    return 0


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    ap = argparse.ArgumentParser(prog="scan_strings.py",
                                 description="Сканер строковых литералов Legends (JS/NUT/diff).")
    sub = ap.add_subparsers(dest="cmd", required=True)

    p = sub.add_parser("js", help="найти UI-кандидаты в JS-файлах Legends")
    p.add_argument("--source", default=str(DEFAULT_SOURCE), help="zip или каталог Legends")
    p.add_argument("--out", default=None, help="TSV-отчёт (по умолчанию build/js_strings.tsv)")
    p.add_argument("--all", action="store_true", help="выводить также уже известные строки")
    p.set_defaults(func=cmd_js)

    p = sub.add_parser("nut", help="сверить Squirrel-литералы с корпусом Rosetta")
    p.add_argument("--source", default=str(DEFAULT_SOURCE), help="zip или каталог Legends")
    p.add_argument("--corpus", default=str(REPO / "corpus" / "mod_sellswords_ru.nut"))
    p.add_argument("--out", default=None, help="TSV-отчёт (по умолчанию build/nut_strings.tsv)")
    p.add_argument("--all", action="store_true", help="выводить все статусы, не только missing")
    p.set_defaults(func=cmd_nut)

    p = sub.add_parser("diff", help="разница строковых литералов между двумя версиями Legends")
    p.add_argument("--old", required=True, help="старый zip/каталог Legends")
    p.add_argument("--new", required=True, help="новый zip/каталог Legends")
    p.add_argument("--out", default=None, help="TSV-отчёт (по умолчанию build/source_diff.tsv)")
    p.set_defaults(func=cmd_diff)

    args = ap.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
