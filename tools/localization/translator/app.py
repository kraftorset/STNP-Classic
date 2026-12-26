"""STNP Translator. Local drafts, explicit review, no server connection."""
import argparse
from glossary import Glossary
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import sqlite3
import time
import urllib.request

BASE = Path(__file__).resolve().parent
REV = "94fe295f73304c52b1d1b089d67f625b079d05d8"
URL = "https://huggingface.co/gaudi/opus-mt-en-uk-ctranslate2/resolve/" + REV + "/"
TOKEN = re.compile(r'\{#\d+\}|\[[^\[\]]*\]|</?[a-zA-Z][^>]*>|%[A-Z][A-Z_0-9]*%|%[sdif]|\\(?:[a-zA-Z]+|.)|https?://\S+')
UK = re.compile('[А-Яа-яІіЇїЄєҐґ]')


def read(path):
    return json.loads(path.read_text(encoding="utf8"))


def save(path, data):
    tmp = path.with_suffix(path.suffix + '.tmp')
    with tmp.open('w', encoding='utf8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.flush()
        os.fsync(f.fileno())
    tmp.replace(path)


def validate(en, uk):
    if not isinstance(uk, str) or not uk.strip() or sorted(TOKEN.findall(en)) != sorted(TOKEN.findall(uk)):
        raise ValueError(f'Перевірте маркери або порожній текст у {en!r}')


def digest(p):
    h = hashlib.sha256()
    with p.open('rb') as f:
        for chunk in iter(lambda: f.read(1024*1024), b''):
            h.update(chunk)
    return h.hexdigest()


def model_dir():
    dest = Path(os.environ.get('STNP_MODEL', BASE/'model'))
    if 'STNP_MODEL' not in os.environ:
        dest.mkdir(exist_ok=True)
    for name, sha in read(BASE/'hashes.json').items():
        path = dest/name
        if path.exists():
            if digest(path) != sha:
                raise ValueError(f'Пошкоджено {path}. Відновіть з архіву або приберіть для повторного завантаження.')
            continue
        if 'STNP_MODEL' in os.environ:
            raise FileNotFoundError(path)
        print('Завантажую', name, flush=True)
        tmp = dest/(name+'.part')
        with urllib.request.urlopen(URL+name, timeout=120) as src, tmp.open('wb') as out:
            shutil.copyfileobj(src, out)
        if digest(tmp) != sha:
            raise ValueError(f'Контрольна сума {name} не збігається.')
        tmp.replace(path)
    return dest


def normalize(text):
    return re.sub(r"(?<=[А-Яа-яІіЇїЄєҐґ])['’] +(?=[яюєїЯЮЄЇ])", "’", text)


class Model:
    def __init__(self, device):
        import ctranslate2 as ct
        import sentencepiece as sp
        folder = model_dir()
        self.source = sp.SentencePieceProcessor(model_file=str(folder/'source.spm'))
        self.target = sp.SentencePieceProcessor(model_file=str(folder/'target.spm'))
        self.engine = ct.Translator(str(folder), device=device, compute_type='float16' if device=='cuda' else 'int8',
                                    inter_threads=1, intra_threads=1)
        print('OPUS-MT EN → UK ·', self.engine.device, self.engine.compute_type, flush=True)

    def __call__(self, texts):
        tokens = [self.source.encode(t, out_type=str) + ['</s>'] for t in texts]
        ready = [i for i,t in enumerate(tokens) if len(t) <= 480]
        out = [None]*len(tokens)
        if ready:
            responses = self.engine.translate_batch([tokens[i] for i in ready], beam_size=2,
                max_batch_size=16, max_input_length=0, max_decoding_length=510)
            for i,r in zip(ready,responses,strict=True):
                hyp = r.hypotheses[0]
                if len(hyp)<510 and '<unk>' not in hyp:
                    out[i] = normalize(self.target.decode(hyp).strip())
        return out


def drafts(texts, terms, engine, glossary=None):
    # Keep formatting and placeholders entirely outside the translation model.
    pieces = {}
    todo = {}
    for text in texts:
        if text in terms:
            pieces[text] = [text]
            continue
        parts = re.split('('+TOKEN.pattern+')',text)
        pieces[text] = parts
        for part in parts[::2]:
            key = part.strip()
            if key not in terms and re.search('[A-Za-z]{2}',key):
                todo[key] = None
    if todo:
        todo.update(zip(list(todo),engine(list(todo)),strict=True))
    for text,parts in pieces.items():
        issues = []
        for i in range(0,len(parts),2):
            key = parts[i].strip()
            if not key: continue
            result = terms.get(key,todo.get(key,key))
            if not result:
                issues.append('model-output')
                continue
            parts[i] = parts[i].replace(key,result,1)
        uk = ''.join(parts)
        try:
            validate(text,uk)
        except ValueError:
            uk = text
            issues.append('markers')
        if TOKEN.search(text): issues.append('fragment')
        if not UK.search(uk): issues.append('check-language')
        if '_' in text: issues.append('check-identifier')
        if glossary:
            hits = glossary.hits(text, TOKEN)
            if any(glossary.lookup(h).casefold() not in uk.casefold() for h in hits):
                issues.append('check-term')
        if sorted(re.findall(r'\d+', text)) != sorted(re.findall(r'\d+', uk)):
            issues.append('check-numbers')
        if len(text) >= 45 and len(uk) < len(text)*0.65:
            issues.append('check-short')
        yield text,uk,issues


def connect():
    db = sqlite3.connect(BASE/'progress.sqlite3')
    db.execute("PRAGMA synchronous=FULL")
    db.execute("CREATE TABLE IF NOT EXISTS drafts (version TEXT,en TEXT,uk TEXT,issues TEXT,PRIMARY KEY(version,en))")
    return db


def batch_run(db, version, texts, terms, engine, size, glossary=None):
    start = time.monotonic()
    for i in range(0,len(texts),size):
        batch = texts[i:i+size]
        with db:
            db.executemany("INSERT OR REPLACE INTO drafts VALUES(?,?,?,?)",
                           ((version,en,uk,json.dumps(flags)) for en,uk,flags in drafts(batch,terms,engine,glossary)))
        done = i+len(batch)
        if i==0 or done % (size*10)==0 or done==len(texts):
            rate = done/max(time.monotonic()-start,0.001)
            print(f'{done}/{len(texts)} · {done/len(texts):.1%} · {rate:.1f} ряд./с · залишилося ≈ {(len(texts)-done)/rate/60:.1f} хв',flush=True)


def review(rows, approved):
    for row in rows:
        en = row['en']
        if en in approved: continue
        print('\nEN',en,'\nUA',row['uk'],' '.join(row['issues']))
        cmd = input('Т — прийняти, Enter — пропустити, В — вийти, або введіть виправлення: ').strip()
        if cmd.lower() in ('в','q'): break
        if not cmd: continue
        value = row['uk'] if cmd.lower() in ('т','y') else cmd
        try: validate(en,value)
        except ValueError as err:
            print(err)
            continue
        approved[en] = value
        save(BASE/'uk.json',approved)


def prepare(texts, dictionary):
    phrases = read(BASE/'phrases.json')
    for k, v in phrases.items():
        validate(k, v)
    glossary = Glossary(phrases)
    terms = {**dictionary['labels'], **dictionary['terms'], **read(BASE/'exact.json')}
    for text in texts:
        if text not in terms and (value := glossary.label(text, TOKEN)):
            terms[text] = value
    return terms, glossary


def benchmark(args, terms, glossary, approved):
    sample = read(BASE/'sample.json')
    texts = [x['en'] for x in sample]
    pending = [t for t in texts if t not in approved and t not in terms]
    results = {}
    if pending:
        engine = Model(args.device)
        for i in range(0, len(pending), args.batch):
            for en, uk, flags in drafts(pending[i:i+args.batch], terms, engine, glossary):
                results[en] = (uk, flags)
    for x in sample:
        en = x['en']
        if en in approved:
            uk, flags, source = approved[en], [], 'approved'
        elif en in terms:
            uk, flags, source = terms[en], [], 'dictionary'
        else:
            uk, flags = results[en]
            source = 'model'
        validate(en, uk)
        x.update(uk=uk, issues=flags, source=source, terms=glossary.hits(en, TOKEN))
    save(BASE/'benchmark-v2.json', sample)
    for control in (False, True):
        group = [x for x in sample if x['control'] == control]
        print('Контроль' if control else 'Тест', len(group),
              'словник', sum(x['source']=='dictionary' for x in group),
              'модель', sum(x['source']=='model' for x in group),
              'на перевірку', sum(bool(x['issues']) for x in group))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode',nargs='?',choices=['benchmark','demo','admin','all','review','export','status'],default='demo')
    parser.add_argument('--device',choices=['cpu','cuda'],default='cpu')
    parser.add_argument('--batch',type=int,choices=range(1,65),default=16,metavar='1..64')
    parser.add_argument('--limit',type=int,default=0)
    args = parser.parse_args()
    if args.limit<0: parser.error('Потрібне невід’ємне число')
    catalog = read(BASE/'catalog.json')
    if args.mode == 'benchmark':
        catalog.extend((x['en'], False) for x in read(BASE/'sample.json'))
    dictionary = read(BASE/'dictionary.json')
    terms, glossary = prepare((en for en, _ in catalog), dictionary)
    approved = read(BASE/'uk.json')
    for k,v in {**terms,**approved}.items(): validate(k,v)
    if args.mode == 'benchmark':
        return benchmark(args, terms, glossary, approved)
    version = REV + '-v2-' + ''.join(digest(BASE/name) for name in
                                    ('dictionary.json', 'phrases.json', 'exact.json'))
    db = connect()
    cached = {en:(uk,json.loads(flags)) for en,uk,flags in
              db.execute("SELECT en,uk,issues FROM drafts WHERE version=?",(version,))}
    scope = [en for en,admin in catalog if admin or args.mode not in ('demo','admin')]
    if args.mode=='demo': scope = scope[:100]
    pending = [en for en in scope if en not in cached and en not in terms and en not in approved]
    print(f'Режим {args.mode} · у вибірці {len(scope)} · очікують моделі {len(pending)} · підтверджено {len(approved)}')
    if args.mode == "status":
        db.close()
        return
    if args.mode in ('demo','admin','all') and pending:
        engine = Model(args.device)
        batch_run(db,version,pending[:args.limit or None],terms,engine,args.batch,glossary)
        cached = {en:(uk,json.loads(flags)) for en,uk,flags in
                  db.execute("SELECT en,uk,issues FROM drafts WHERE version=?",(version,))}
    db.close()
    rows=[]
    for en,admin in catalog:
        if en in approved: uk,flags,source=approved[en],[],'approved'
        elif en in terms: uk,flags,source=terms[en],[],'dictionary'
        elif en in cached: (uk,flags),source=cached[en],'model'
        else: continue
        rows.append(dict(en=en,uk=uk,admin=admin,source=source,issues=flags))
    if args.mode=='review':
        save(BASE/"drafts.json",rows)
        review(rows,approved)
    else:
        save(BASE/'drafts.json',rows)
        print('Чернетки в drafts.json:',len(rows),'· з позначками:',sum(bool(r['issues']) for r in rows))
        if args.mode=='demo':
            for r in [r for r in rows if r['admin'] and r['source']=='model'][:6]:
                print(r['en'],'→',r['uk'])
        print('Перегляд і підтвердження: bash start.sh review')


if __name__=='__main__':
    try:
        main()
    except (KeyboardInterrupt,EOFError):
        print('\nЗавершені пакети збережено. Повторіть команду для продовження.')
        raise SystemExit(130)
    except (OSError,RuntimeError,ValueError,sqlite3.Error) as err:
        print('Помилка:',err,'\nДля CPU: STNP_DEVICE=cpu bash start.sh admin')
        raise SystemExit(1)
