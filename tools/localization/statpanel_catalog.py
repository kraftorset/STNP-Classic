#!/usr/bin/env python3
"""Inventory visible Stat Panel verb declarations and generate the browser catalog."""
import argparse
import csv
import json
import re
from collections import defaultdict
from pathlib import Path

QUOTED = r'"(?:\\.|[^"\\])*"'
TOKEN = re.compile(QUOTED + r'|[(),]')
CALL = re.compile(r'^(GAME_VERB\w*|ADMIN_VERB\w*)\(([^\n]*)', re.M)
UNKNOWN = '<runtime>'
ROOT = Path(__file__).resolve().parents[2]

def read_json(path):
    return json.loads(path.read_text(encoding='utf-8'))

def arguments(source):
    start = depth = 0
    args = []
    for match in TOKEN.finditer(source):
        match match[0]:
            case '(':
                depth += 1
            case ')' if not depth:
                return args + [source[start:match.start()].strip()]
            case ')':
                depth -= 1
            case ',' if not depth:
                args.append(source[start:match.start()].strip())
                start = match.end()
    return args

def extract(root):
    sources = {}
    pending = [root / 'tgstation.dme']
    while pending:
        path = pending.pop()
        if path in sources or not path.is_file():
            continue
        source = path.read_text(encoding='utf-8-sig', errors='replace')
        sources[path] = source
        for child in re.findall(r'^\s*#include\s+"([^"]+)"', source, re.M):
            pending.append(path.parent / child.replace('\\', '/'))

    constants = defaultdict(set)
    for source in sources.values():
        for key, value in re.findall(r'^#define\s+(\w+)\s+(' + QUOTED + r'|null|FALSE|TRUE)(?=\s|$)', source, re.M):
            constants[key].add(value)

    def text(value):
        if value.startswith('"'):
            return value[1:-1].replace(r'\"', '"').replace(r'\[', '[').replace(r'\]', ']')
        values = constants.get(value, ())
        if len(values) == 1:
            return text(next(iter(values)))
        if value in ('null', 'FALSE', '0', 'ADMIN_CATEGORY_HIDDEN'):
            return ''
        return UNKNOWN

    rows = defaultdict(set)
    for path, source in sources.items():
        if path.suffix != '.dm':
            continue
        rel = path.relative_to(root).as_posix()
        for call in CALL.finditer(source):
            macro, args = call.groups()
            if any(token in macro for token in ('HIDDEN', 'ONLY_CONTEXT', 'VISIBILITY', 'CUSTOM_EXIST')):
                continue
            args = arguments(args)
            name_index = 1 if 'GLOBAL_PROC' in macro else 3 if '_SRC' in macro else 2
            cat_index = name_index + (2 if macro.startswith('ADMIN_') or 'DESC' in macro or 'CONTEXT' in macro else 1)
            if len(args) <= cat_index:
                rows[(UNKNOWN, UNKNOWN)].add(f'{rel}:{source.count(chr(10), 0, call.start()) + 1}')
                continue
            category, name = text(args[cat_index]), text(args[name_index])
            if category and name:
                rows[(category, name)].add(f'{rel}:{source.count(chr(10), 0, call.start()) + 1}')

        # Legacy verbs can be declared directly or nested under verb blocks.
        legacy = None
        in_verb_block = False
        for number, line in enumerate(source.splitlines() + ['/'], 1):
            if line.startswith('/') or (in_verb_block and re.match(r'^\t\w+\(', line)):
                if legacy:
                    verb, category, name, hidden, start = legacy
                    if category and not hidden:
                        rows[(category, name or verb.replace('_', ' '))].add(f'{rel}:{start}')
                if line.startswith('/'):
                    in_verb_block = bool(re.fullmatch(r'/[\w/]+/verb\s*', line))
                match = re.match(r'^/[\w/]+/verb/([\w]+)\(', line) or (
                    in_verb_block and re.match(r'^\t(\w+)\(', line)
                )
                legacy = [match[1], 'Commands', '', False, number] if match else None
            if legacy:
                setting = re.match(r'^\s+set\s+(name|category|hidden)\s*=\s*(' + QUOTED + r'|\w+)', line)
                if setting:
                    field, value = setting.groups()
                    index = {'name': 2, 'category': 1, 'hidden': 3}[field]
                    legacy[index] = value not in ('FALSE', '0') if field == 'hidden' else text(value)
    return rows

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=ROOT)
    parser.add_argument('--catalog', type=Path)
    parser.add_argument('--inventory', type=Path)
    parser.add_argument('--generate', type=Path)
    parser.add_argument('--check', action='store_true', help='verify the generated browser catalog')
    parser.add_argument('--check-coverage', action='store_true', help='detect untranslated verb names')
    args = parser.parse_args()
    if (args.check or args.generate or args.check_coverage) and not args.catalog:
        parser.error('--catalog is required for generation and checks')
    if args.check and not args.generate:
        parser.error('--check requires --generate')
    rows = extract(args.root.resolve()) if args.inventory or args.check_coverage else {}
    catalog = read_json(args.catalog) if args.catalog else {'verbs': {}}
    if args.inventory:
        with args.inventory.open('w', encoding='utf-8', newline='') as stream:
            writer = csv.writer(stream)
            writer.writerow(['category', 'english', 'ukrainian', 'sources'])
            for category, name in sorted(rows):
                writer.writerow([category, name, catalog['verbs'].get(name, ''), '; '.join(sorted(rows[category, name]))])
    if args.check_coverage:
        missing = [(cat, name) for cat, name in sorted(rows) if name not in catalog['verbs']]
        if missing:
            for cat, name in missing:
                print(f'{cat} / {name} — {"; ".join(sorted(rows[cat, name]))}')
            raise SystemExit(f'{len(missing)} untranslated Stat Panel declarations')
    if args.generate:
        serialized = json.dumps(catalog, ensure_ascii=False, indent=2, sort_keys=True).replace('</', r'<\/')
        generated = '// Generated by tools/localization/statpanel_catalog.py.\nvar statPanelUk = ' + serialized + ';\n'
        if args.check:
            if args.generate.read_text(encoding='utf-8') != generated:
                raise SystemExit('Stat Panel browser catalog is out of date')
        else:
            args.generate.write_text(generated, encoding='utf-8')

if __name__ == '__main__':
    main()
