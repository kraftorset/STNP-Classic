"""Prepare offline translation batches and verify their ID-keyed results."""

import argparse
from collections import Counter
import hashlib
from html.parser import HTMLParser
import json
from pathlib import Path
import random
import re
import sys

HERE = Path(__file__).resolve().parent
BATCH_MAXIMUMS = {"label": 100, "description": 50, "message": 25}
MARKER = re.compile(
    r"\{#\d+\}|\{\{[^{}]+\}\}|\$?\{[A-Za-z_][^{}]*\}|"
    r"\[(?:[^\[\]]|\[[^\[\]]*\])*\]|"
    r"%(?:\d+\$|\([\w.]+\))?[-+0-9.#]*[sdifouxegc%]|"
    r"\\(?:[a-zA-Z]+|.)|&(?:\w+|#\d+|#x[0-9a-fA-F]+);|https?://[^\s<>]+"
)
NUMBER = re.compile(r"(?<![\w.])[+-]?\d+(?:[.,]\d+)*(?![\w])")
UNIT = re.compile(
    r"(?<!\w)([+-]?\d+(?:[.,]\d+)*)\s*"
    r"(GHz|MHz|kHz|Hz|MW|kW|kPa|MPa|Pa|mL|ml|L|kg|mg|g|km|cm|mm|m|ms|s|h|W|V|°[CKF]|%)(?!\w)"
)
CODE = re.compile(
    r"```|\b(?:act|eval|document\.write|require)\s*\(|=>|"
    r"(?<![\w/])/(?:datum|obj|mob|turf|area|proc|var)(?:/[\w]+)+|"
    r"\b(?:icon_state|savefile_identifier|savefile_key)\s*="
)
RUSSIAN = re.compile(r"[ёыэъЁЫЭЪ]")


class Markup(HTMLParser):
    def __init__(self, text):
        super().__init__(convert_charrefs=False)
        self.tags = []
        self.feed(text)
        self.close()

    def handle_starttag(self, tag, attrs):
        self.tags.append(self.get_starttag_text())

    def handle_endtag(self, tag):
        self.tags.append(f"</{tag}>")

    def handle_startendtag(self, tag, attrs):
        self.tags.append(self.get_starttag_text())

    def handle_comment(self, data):
        self.tags.append(f"<!--{data}-->")

    def handle_decl(self, decl):
        self.tags.append(f"<!{decl}>")


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"Duplicate JSON key {key!r}")
        result[key] = value
    return result


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique_object)


def write_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def identify(rows):
    records = []
    seen = set()
    for row in rows:
        source, context, path, kind = (row[key] for key in ("source", "context", "path", "type"))
        if not all(isinstance(value, str) and value.strip() for value in (source, context, path, kind)):
            raise ValueError("Every record requires nonempty source, context, path and type strings")
        if kind not in BATCH_MAXIMUMS:
            raise ValueError(f"Unknown text type {kind!r}")
        # Line numbers and ordering can change without invalidating existing answers.
        payload = json.dumps([path, kind, context, source], ensure_ascii=False)
        record_id = hashlib.sha256(payload.encode()).hexdigest()[:16]
        if record_id in seen:
            raise ValueError(f"Duplicate record {record_id} ({path})")
        seen.add(record_id)
        records.append({**row, "id": record_id})
    return records


def prepare(rows, directory):
    records = identify(rows)
    for kind, size in BATCH_MAXIMUMS.items():
        group = [row for row in records if row["type"] == kind]
        if not group:
            continue
        # Balance the groups so the last batch doesn't contain only a few entries.
        count = (len(group) + size - 1) // size
        for index in range(count):
            start = index * len(group) // count
            end = (index + 1) * len(group) // count
            write_json(directory / "input" / f"{kind}-{index + 1:03}.json", group[start:end])


def issues(source, target, terms):
    if not isinstance(target, str) or not target.strip():
        return ["empty_or_non_string"], []
    errors = []
    warnings = []
    if Counter(MARKER.findall(source)) != Counter(MARKER.findall(target)):
        errors.append("markers_or_byond")
    if Markup(source).tags != Markup(target).tags:
        errors.append("html")
    plain_source = MARKER.sub("", re.sub(r"<[^>]*>", "", source))
    plain_target = MARKER.sub("", re.sub(r"<[^>]*>", "", target))
    # Treat qualified measurements separately so `10kg` cannot be mistaken for an ID.
    if Counter(NUMBER.findall(UNIT.sub("", plain_source))) != Counter(
        NUMBER.findall(UNIT.sub("", plain_target))
    ):
        errors.append("numbers")
    if Counter(UNIT.findall(plain_source)) != Counter(UNIT.findall(plain_target)):
        errors.append("units")
    if RUSSIAN.search(plain_target):
        errors.append("russian_letters")
    if Counter(CODE.findall(source)) != Counter(CODE.findall(target)):
        errors.append("code")
    if len(plain_source) >= 12:
        ratio = len(plain_target) / len(plain_source)
        if ratio < 0.4 or ratio > 2.5:
            warnings.append("length")
    for en, uk in terms.items():
        if source.casefold() == en.casefold():
            if target.casefold() != uk.casefold():
                warnings.append(f"term:{en}")
        elif " " not in en and len(en) >= 4 and en[:1].isupper() and len(uk) >= 4:
            if re.search(r"\b" + re.escape(en) + r"\b", plain_source):
                # Compare a stem so inflected names don't need every form in the glossary.
                if not re.search(r"\b" + re.escape(uk.casefold()[:-2]), plain_target.casefold()):
                    warnings.append(f"term:{en}")
    return errors, warnings


def verify(rows, answers, terms):
    if not isinstance(answers, dict):
        raise ValueError("Translation output must be an object mapping IDs to strings")
    expected = {row["id"]: row for row in rows}
    if len(expected) != len(rows):
        raise ValueError("Input batch contains duplicate IDs")
    missing = sorted(expected.keys() - answers.keys())
    extra = sorted(answers.keys() - expected.keys())
    errors, warnings = {}, {}
    for record_id in sorted(expected.keys() & answers.keys()):
        failed, flagged = issues(expected[record_id]["source"], answers[record_id], terms)
        if failed:
            errors[record_id] = failed
        if flagged:
            warnings[record_id] = flagged
    remaining = sorted(expected.keys() - set(missing) - errors.keys() - warnings.keys())
    sample = random.Random("\n".join(sorted(expected))).sample(
        remaining, min(len(remaining), max(1, round(len(expected) * 0.08)))
    )
    return {
        "expected": len(expected), "received": len(answers), "missing": missing, "extra": extra,
        "errors": errors, "warnings": warnings, "sample": sample,
    }



def load_batch(directory, name):
    if not re.fullmatch(r"[\w-]+", name):
        raise ValueError("Use a batch name without a path or file extension")
    filename = f"{name}.json"
    return (
        read_json(directory / "input" / filename),
        read_json(directory / "output" / filename),
    )


def merge(directory, names):
    result = {}
    for name in names:
        rows, answers = load_batch(directory, name)
        report = verify(rows, answers, {})
        if any(report[key] for key in ("missing", "extra", "errors")):
            raise ValueError(f"Batch {name} has unresolved validation errors")
        for row in rows:
            source, target = row["source"], answers[row["id"]]
            if source in result and result[source] != target:
                raise ValueError(f"Conflicting translations for {source!r}")
            result[source] = target
    return dict(sorted(result.items()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--directory", type=Path, default=HERE)
    actions = parser.add_subparsers(dest="action", required=True)
    actions.add_parser("prepare").add_argument("records", type=Path)
    check = actions.add_parser("verify")
    check.add_argument("batch")
    check.add_argument("--terms", type=Path)
    combine = actions.add_parser("merge")
    combine.add_argument("destination", type=Path)
    combine.add_argument("batches", nargs="+")
    args = parser.parse_args()
    try:
        if args.action == "prepare":
            prepare(read_json(args.records), args.directory)
            return 0
        if args.action == "merge":
            write_json(args.destination, merge(args.directory, args.batches))
            return 0
        rows, answers = load_batch(args.directory, args.batch)
        report = verify(rows, answers, read_json(args.terms) if args.terms else {})
        write_json(args.directory / "review" / f"{args.batch}.json", report)
        print(json.dumps(report, ensure_ascii=False))
        return int(any(report[key] for key in ("missing", "extra", "errors")))
    except (KeyError, OSError, ValueError, TypeError) as exc:
        print(exc, file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
