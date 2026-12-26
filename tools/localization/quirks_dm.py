"""Match the Phase 3.5 DM catalog to exact literals in its declared source files."""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[2]
CATALOG = Path("tools/localization/quirks_dm_uk.json")
OUTPUT = Path("modular_zzplurt/code/localization/quirks.generated.dm")
STATIC = {"gain_text", "lose_text", "medical_record_text", "medical_symptom_text"}
SINKS = {
    "to_chat": {1: "chat"},
    "balloon_alert": {1: "balloon"},
    "visible_message": {0: "visible", 1: "visible-self", 2: "visible-blind"},
    "audible_message": {0: "audible", 1: "audible-deaf", 3: "audible-self"},
    "balloon_alert_to_viewers": {0: "balloon-viewers", 1: "balloon-self"},
    "balloon_alert_to_hearers": {0: "balloon-hearers", 1: "balloon-self"},
    "show_message": {0: "show", 2: "show-alt"},
    "tgui_alert": {1: "dialog", 2: "dialog"},
    "tgui_input_text": {1: "dialog", 2: "dialog"},
    "tgui_input_number": {1: "dialog", 2: "dialog"},
    "tgui_input_list": {1: "dialog", 2: "dialog"},
    "tgui_input_checkbox": {1: "dialog", 2: "dialog"},
    "alert": {1: "dialog", 2: "dialog"},
}
WORD = re.compile(r"[A-Za-z_][A-Za-z_0-9]*")
DISPLAY_WRAPPERS = {"fieldset_block": {0, 1}, "addtimer": {0}}
TOKEN = re.compile(r'//|/\*|\{"|"|\'|[A-Za-z_][A-Za-z_0-9]*|[^\s]')


def string_end(source, start, closing='"'):
    pos = start
    while pos < len(source):
        if source.startswith(closing, pos):
            return pos
        char = source[pos]
        if char == "\\":
            pos += 2
        elif char == "[" and closing != "'":
            pos = expression_end(source, pos + 1) + 1
        else:
            pos += 1
    raise ValueError(f"unterminated DM string at offset {start}")


def expression_end(source, start):
    pos = start
    while pos < len(source):
        char = source[pos]
        if char == "]":
            return pos
        if char in "\"'":
            pos = string_end(source, pos + 1, char)
        elif char == "[":
            pos = expression_end(source, pos + 1)
        pos += 1
    raise ValueError(f"unterminated DM interpolation at offset {start}")


@dataclass
class Frame:
    name: str
    opening: str
    index: int = 0
    argument: int = 0
    start: int = 0


@dataclass
class Literal:
    offset: int
    end: int
    raw: str
    field: str
    header: str
    frames: tuple
    line: int


def literals(source):
    stack = []
    previous = ""
    offset = 0
    while match := TOKEN.search(source, offset):
        token = match[0]
        offset = match.end()
        if token == "//":
            end = source.find("\n", offset)
            offset = len(source) if end == -1 else end + 1
            continue
        if token == "/*":
            depth = 1
            for comment in re.finditer(r"/\*|\*/", source[offset:]):
                depth += 1 if comment[0] == "/*" else -1
                if depth == 0:
                    offset += comment.end()
                    break
            else:
                raise ValueError(f"unterminated DM comment at offset {match.start()}")
            continue
        if token in ('"', '{"', "'"):
            closing = '"}' if token == '{"' else token
            end = string_end(source, offset, closing)
            if token != "'":
                line_start = source.rfind("\n", 0, match.start()) + 1
                prefix = source[line_start:match.start()]
                field_match = re.search(r'\b([a-z_]+)"?\s*=\s*(?:span_\w+\()?\s*$', prefix)
                header_matches = list(re.finditer(r"(?m)^/[^\n]+", source[:line_start]))
                yield Literal(
                    match.start(), end + len(closing), source[offset:end],
                    field_match[1] if field_match else "",
                    header_matches[-1][0].strip() if header_matches else "",
                    tuple(Frame(f.name, f.opening, f.index, f.argument, f.start) for f in stack),
                    source.count("\n", 0, match.start()) + 1,
                )
            offset = end + len(closing)
        elif token in "([{":
            stack.append(Frame(previous, token, start=offset))
        elif token in ")]}":
            if stack and "([{".index(stack[-1].opening) == ")]}".index(token):
                stack.pop()
        elif token == "," and stack:
            stack[-1].index += 1
            stack[-1].argument = offset
        previous = token


def normalized_literal(text):
    return re.sub(r"\\\r?\n[\t ]*", "", text)


def classify(hit, source):
    if "/get_examine_text(" in hit.header:
        return "examine"
    if hit.field in STATIC:
        return hit.field
    if hit.field == "description" and hit.header.startswith("/datum/mood_event"):
        return "mood"
    if hit.field in {"name", "desc"} and "(" not in hit.header.split("//")[0]:
        for prefix, tag in (("/datum/action", "action"), ("/atom/movable/screen/alert", "alert"),
                            ("/obj/", "atom"), ("/datum/quirk", "quirk")):
            if hit.header.startswith(prefix):
                return tag + "-" + hit.field
    for frame in reversed(hit.frames):
        if frame.name in SINKS:
            return SINKS[frame.name].get(frame.index, frame.name + "-other")
        if frame.name.startswith(("log_", "message_admins", "stack_trace", "investigate_log", "WARNING", "NOTICE")):
            return "technical"
        if frame.name.startswith("span_") and frame.index == 0:
            continue
        if frame.index in DISPLAY_WRAPPERS.get(frame.name, ()):
            continue
        break
    prefix = source[source.rfind("\n", 0, hit.offset) + 1:hit.offset]
    if ("+=" in prefix or re.match(r"\s*return\b", prefix)) and (
        "/examine(" in hit.header or "/examine_" in hit.header
    ):
        return "examine"
    return hit.field or (hit.frames[-1].name if hit.frames else "other")


def collect(root):
    catalog = json.loads((root / CATALOG).read_text(encoding="utf-8"))
    paths = sorted({p for row in catalog.values() for p in row["paths"]})
    indexes = {}
    for path in paths:
        source = (root / path).read_text(encoding="utf-8")
        index = defaultdict(list)
        for literal in literals(source):
            index[normalized_literal(literal.raw)].append(literal)
        indexes[path] = (source, index)
    return catalog, indexes


DIRECT = {"chat", "balloon", "show", "show-alt", "dialog"}
BROADCAST = {"visible", "visible-self", "visible-blind", "balloon-viewers", "balloon-self", "balloon-hearers"}
DISPLAY_FIELDS = STATIC | {"mood", "action-name", "action-desc", "alert-name", "alert-desc",
                           "atom-name", "atom-desc", "quirk-name", "quirk-desc"}
SAFE_RECEIVER = re.compile(r"[a-zA-Z_]\w*(?:\??\.[a-zA-Z_]\w*)*")
ARTICLE = re.compile(r"(\\(?:the|The|a|A|an|An|proper|improper) *)$")
MARKER = re.compile(r"\{#\d+\}")
DIRECT_REFERENCE = re.compile(r'stnp_quirk_(?:text\([^,]+, |message\()"(?P<id>Q[a-f0-9]+)"')


def quote(text):
    """Emit a DM literal, preserving the source catalog's DM escape sequences."""
    escaped = re.sub(r'\\*"', lambda _: r'\"', text)
    escaped = re.sub(r'(?<!\\)([\[\]])', lambda m: "\\" + m[0], escaped)
    return '"' + escaped.replace("\n", r"\n").replace("\r", r"\r").replace("\t", r"\t") + '"'


def split_template(raw):
    chunks = []
    parameters = []
    start = 0
    pos = 0
    while pos < len(raw):
        if raw[pos] == "\\":
            pos += 2
            continue
        if raw[pos] != "[":
            pos += 1
            continue
        end = expression_end(raw, pos + 1)
        prefix = raw[start:pos]
        article = ARTICLE.search(prefix)
        if article:
            prefix = prefix[:article.start()]
        parameters.append((article[0] if article else "", raw[pos + 1:end]))
        chunks.append(prefix)
        start = pos = end + 1
    chunks.append(raw[start:])
    return chunks, parameters


def templates(english, ukrainian):
    if MARKER.search(english) or MARKER.search(ukrainian):
        raise ValueError("reserved template marker")
    en_chunks, arguments = split_template(normalized_literal(english))
    uk_chunks, translated = split_template(normalized_literal(ukrainian))
    if arguments and any(re.search(r"\\[sS]\b|\\(?:he|his|hers|herself|himself)\b", chunk) for chunk in en_chunks):
        raise ValueError("grammar escape depends on original DM interpolation")
    # Bare bracket literals and conditional fragments have to be reviewed.
    remaining = list(enumerate(arguments, start=1))
    order = []
    for item in translated:
        for index, (number, argument) in enumerate(remaining):
            if item == argument:
                order.append(number)
                del remaining[index]
                break
        else:
            raise ValueError("translation changes an interpolation")
    if remaining:
        raise ValueError("translation omits an interpolation")

    def assemble(chunks, indexes):
        return "".join(f"{chunk}{{#{index}}}" for chunk, index in zip(chunks, indexes)) + chunks[-1]

    return (
        assemble(en_chunks, range(1, len(arguments) + 1)),
        assemble(uk_chunks, order),
        [f'"{prefix}[{expression}]"' for prefix, expression in arguments],
    )


def receiver(hit, source):
    if "/get_examine_text(" in hit.header:
        return "examiner"
    if classify(hit, source) == "examine":
        signature = hit.header.split("//")[0]
        exam = re.search(r"\bmob(?:/living(?:/\w+)*)?/(user|examiner|looker|handler)\b", signature)
        return exam[1] if exam else None
    for frame in reversed(hit.frames):
        if frame.name not in SINKS:
            continue
        if frame.name == "show_message":
            prefix = source[max(0, frame.start - 140):frame.start]
            explicit = re.search(r"(\b[\w.]+)\.show_message\($", prefix)
            return explicit[1] if explicit else "src"
        argument = SAFE_RECEIVER.match(source, frame.start + len(source[frame.start:]) - len(source[frame.start:].lstrip()))
        if argument and re.match(r"\s*,", source[argument.end():]):
            return argument[0]
        return None
    return None


def broadcast_wrapper(hit, source):
    """The broadcast helper must receive the entire argument, possibly wrapped by one span."""
    frames = hit.frames
    sink = next((i for i in reversed(range(len(frames))) if frames[i].name in SINKS), None)
    if sink is None:
        return None
    frame = frames[sink]
    start = frame.argument or frame.start
    before = source[start:hit.offset].strip()
    after = source[hit.end:].lstrip()
    if len(frames) == sink + 1 and not before and after.startswith((",", ")")):
        return hit.offset, hit.end, None
    if len(frames) == sink + 2 and re.fullmatch(r"span_\w+\(", before) and re.match(r"\)\s*[,)]", after):
        return source.index(before, start), hit.end + len(source[hit.end:]) - len(after) + 1, before[:-1]
    return None


def generate(root, apply=False):
    catalog, indexes = collect(root)
    report = {}
    fields = defaultdict(dict)
    messages = {}
    field_paths = defaultdict(set)
    edits = defaultdict(dict)
    signature_edits = defaultdict(set)
    references = {
        path: {match["id"] for match in DIRECT_REFERENCE.finditer(source)}
        for path, (source, _) in indexes.items()
    }
    for key, row in catalog.items():
        results = []
        if row["en"] == row["uk"]:
            report[key] = [{"status": "review", "reason": "source and translation are identical"}]
            continue
        for path in row["paths"]:
            source, index = indexes[path]
            if key in references[path]:
                _, messages[key], _ = templates(row["en"], row["uk"])
                results.append({"path": path, "category": "call_site", "status": "connected"})
            for hit in index[normalized_literal(row["en"])]:
                category = classify(hit, source)
                if key in references[path] and category not in DISPLAY_FIELDS:
                    continue
                outcome = {"path": path, "line": hit.line, "category": category, "status": "review"}
                results.append(outcome)
                try:
                    if category in DISPLAY_FIELDS:
                        _, values = split_template(hit.raw)
                        if values:
                            raise ValueError("dynamic field needs a display-time adapter")
                        english, uk, _ = templates(hit.raw, row["uk"])
                        if category.startswith(("action-", "atom-", "alert-")):
                            owner = hit.header.split("//")[0].strip().rstrip("/")
                            english = f"{owner}|{english}"
                        en_expr, uk_expr = quote(english), quote(uk)
                        if hit.frames and hit.frames[-1].name.startswith("span_"):
                            span = hit.frames[-1].name
                            en_expr, uk_expr = f"{span}({en_expr})", f"{span}({uk_expr})"
                        if fields[category].get(en_expr, uk_expr) != uk_expr:
                            raise ValueError("different translations for the same display field")
                        fields[category][en_expr] = uk_expr
                        field_paths[category, en_expr].add(path)
                    elif category in DIRECT | BROADCAST | {"examine"}:
                        if key in references[path]:
                            continue
                        english, uk, values = templates(hit.raw, row["uk"])
                        parameters = f', list({", ".join(values)})' if values else ""
                        if category in BROADCAST:
                            wrapper = broadcast_wrapper(hit, source)
                            if not wrapper:
                                raise ValueError("broadcast argument requires manual adaptation")
                            start, end, span = wrapper
                            if span:
                                parameters = (parameters or ", null") + f', {span}("{{#1}}")'
                            replacement = f'stnp_quirk_message("{key}", {quote(english)}{parameters})'
                        else:
                            who = receiver(hit, source)
                            if not who:
                                raise ValueError("recipient is not a simple expression")
                            start, end = hit.offset, hit.end
                            if "/get_examine_text()" in hit.header:
                                header = source.rfind(hit.header, 0, start)
                                signature_edits[path].add(header + hit.header.index("get_examine_text()") + len("get_examine_text("))
                            replacement = f'stnp_quirk_text({who}, "{key}", {quote(english)}{parameters})'
                        existing = edits[path].get((start, end))
                        if existing and existing != replacement:
                            raise ValueError("multiple catalog entries match one source literal")
                        edits[path][start, end] = replacement
                        messages[key] = uk
                        if not apply:
                            outcome["status"] = "pending_call_site"
                            continue
                    else:
                        raise ValueError("requires a reviewed display sink" if category != "technical" else "technical log")
                except ValueError as exc:
                    outcome["reason"] = str(exc)
                    continue
                outcome["status"] = "connected"
        report[key] = results or [{"status": "review", "reason": "no exact source literal"}]

    if apply:
        for path, path_edits in edits.items():
            source = indexes[path][0]
            for pos in signature_edits[path]:
                path_edits[pos, pos] = "mob/examiner"
            for (start, end), replacement in sorted(path_edits.items(), reverse=True):
                source = source[:start] + replacement + source[end:]
            (root / path).write_text(source, encoding="utf-8")

    lines = [
        "// Generated by tools/localization/quirks_dm.py. Edit tools/localization/quirks_dm_uk.json.",
        "GLOBAL_LIST_INIT(stnp_quirk_messages, stnp_build_quirk_messages())",
        "GLOBAL_LIST_INIT(stnp_quirk_fields, stnp_build_quirk_fields())",
        "",
        "/proc/stnp_build_quirk_messages()",
        "\treturn list(",
    ]
    for key, value in messages.items():
        lines.append(f'\t\t"{key}" = {quote(value)},')
    lines.extend(("\t)", "", "/proc/stnp_build_quirk_fields()", "\treturn list("))
    for field, entries in sorted(fields.items()):
        lines.append(f'\t\t"{field}" = list(')
        for source, translation in entries.items():
            lines.append(f"\t\t\t{source} = {translation},")
        lines.append("\t\t),")
    lines += ["\t)", ""]
    return "\n".join(lines), report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--report", type=Path)
    parser.add_argument("--apply", action="store_true", help="instrument matched and supported source call sites")
    parser.add_argument("--check", action="store_true", help="verify the DM catalog is up to date")
    args = parser.parse_args()
    if args.apply and args.check:
        parser.error("--apply and --check are mutually exclusive")
    generated, report = generate(ROOT, apply=args.apply)
    if args.apply:
        generated, report = generate(ROOT)
    if args.report:
        args.report.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    if args.check:
        if generated != (ROOT / OUTPUT).read_text(encoding="utf-8"):
            parser.exit(1, f"{OUTPUT} is out of date\n")
    else:
        (ROOT / OUTPUT).write_text(generated, encoding="utf-8")
    connected = sum(any(hit["status"] == "connected" for hit in hits) for hits in report.values())
    print(f"{connected}/{len(report)} catalog IDs have display bindings")
    print(Counter(hit.get("reason", hit["status"]) for hits in report.values() for hit in hits if hit["status"] != "connected"))


if __name__ == "__main__":
    main()
