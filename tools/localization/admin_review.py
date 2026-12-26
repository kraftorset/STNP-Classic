"""Build a reference-specific admin overlay, never a global replacement map."""
import argparse
from collections import Counter
import json
from pathlib import Path

from audit import markers
from scan import ADMIN


def review(queue, catalog, rules):
    decisions, overlay, pending = [], [], []
    for row in queue:
        en = row['en']
        entry = catalog.get(en)
        if not entry or not entry['admin']:
            raise ValueError(f'Catalog mismatch: {en}')
        rule = rules.get(en)
        if not rule or row['source'] == 'approved' or entry.get('status') == 'approved':
            pending.append(row)
            continue
        refs = [r for r in entry['refs'] if ADMIN.search(r.rsplit(':', 2)[0])]
        if not refs or set(refs) != set(rule['refs']):
            raise ValueError(f'Recheck changed references: {en}')
        action = rule['action']
        if action == 'manual':
            pending.append(dict(row, note=rule['note']))
        elif action in ('translate', 'keep'):
            variants = rule.get('variants', {})
            if variants.keys() - set(refs):
                raise ValueError(f'Unknown variant: {en}')
            for ref in refs:
                uk = en if action == 'keep' else variants.get(ref, rule['uk'])
                if not uk.strip() or markers(en) != markers(uk):
                    raise ValueError(f'Invalid translation: {en}')
                overlay.append(dict(ref=ref, en=en, uk=uk, action=action))
        elif action != 'exclude':
            raise ValueError(action)
        decisions.append(dict(en=en, previous=row['uk'], **rule))
    return decisions, overlay, pending


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('queue', type=Path)
    parser.add_argument('catalog', type=Path)
    parser.add_argument('out', type=Path)
    args = parser.parse_args()
    rules = json.loads(Path(__file__).with_name('admin_uk.json').read_text(encoding='utf8'))
    queue = [json.loads(line) for line in args.queue.read_text(encoding='utf8').splitlines()]
    with args.catalog.open(encoding='utf8') as stream:
        catalog = {x['en']: x for x in map(json.loads, stream) if x['admin']}
    decisions, overlay, pending = review(queue, catalog, rules)
    args.out.mkdir(parents=True, exist_ok=True)
    for name, rows in [('decisions', decisions), ('overlay', overlay), ('pending', pending)]:
        with (args.out / f'admin-{name}.jsonl').open('w', encoding='utf8') as stream:
            for row in rows:
                print(json.dumps(row, ensure_ascii=False), file=stream)
    print(Counter(x['action'] for x in decisions), len(overlay), 'refs,', len(pending), 'pending')


if __name__ == '__main__':
    main()
