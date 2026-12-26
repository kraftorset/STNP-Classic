"""Build a portable Linux bundle from a local STNP scan, without player data."""
import argparse
import json
from pathlib import Path
import tarfile
import tempfile

from app import BASE, model_dir, read, digest

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--scan',type=Path,default=BASE.parent/'out')
    p.add_argument('--root',type=Path,default=BASE.parents[2])
    p.add_argument('--output',type=Path,default=BASE/'STNP-Translator-v2.tar.gz')
    p.add_argument('--slim',action='store_true',help='Download weights on first launch')
    args=p.parse_args()
    catalog=[]
    with (args.scan/'catalog.jsonl').open(encoding='utf8') as src:
        for line in src:
            row=json.loads(line)
            catalog.append((row['en'],row['admin']))
    report=read(args.scan/'report.json')
    if len(catalog)!=report['all']['unique'] or not catalog:
        raise ValueError('Каталог і звіт не збігаються.')
    if not args.slim: model=model_dir()
    tmp=args.output.with_suffix('.part')
    with tempfile.TemporaryDirectory() as temp, tarfile.open(tmp,'w:gz',compresslevel=3) as tar:
        def add(file,name):
            info=tar.gettarinfo(str(file.resolve()),arcname='STNP-Translator-v2/'+name)
            if not info.isfile(): raise ValueError(name)
            info.uid=info.gid=0
            info.uname=info.gname=''
            info.mode=0o755 if name=='start.sh' else 0o644
            with file.open('rb') as f: tar.addfile(info,f)
        for name in ['app.py','hashes.json','requirements.txt','start.sh','README.md','Apache-2.0.txt','test_translator.py','exact.json','phrases.json','glossary.py','sample.json']:
            add(BASE/name,name)
        for name in ('LICENSE','GPLv3.txt'): add(args.root/name,name)
        for name in ('dictionary.json','report.json'): add(args.scan/name,name)
        for name,data in [('catalog.json',catalog),('uk.json',read(args.scan/'dictionary.json')['approved'])]:
            file=Path(temp)/name
            file.write_text(json.dumps(data,ensure_ascii=False),encoding='utf8')
            add(file,name)
        if not args.slim:
            for name in read(BASE/'hashes.json'): add(model/name,'model/'+name)
    tmp.replace(args.output)
    print(digest(args.output),args.output.name)

if __name__=='__main__': main()
