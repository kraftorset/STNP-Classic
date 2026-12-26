"""Offline QA. No source writes and no automatic approval."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re

HERE=Path(__file__).resolve().parent
TOKEN=re.compile(r'\{#\d+\}|\[[^\[\]]*\]|</?[a-zA-Z][^>]*>|%[sdif]|\\(?:[a-zA-Z]+|.)|https?://\S+')
CYR=r'А-Яа-яІіЇїЄєҐґ'
TAIL=re.compile(r'(?<=['+CYR+r'])'+
    r'(?:City in [A-Za-z .,_()\'-]+|City|Name|Comment|Stencils|Property|Constellation|'
    r'[a-z][a-z_ -]{1,40}\. kgm|weather (?:condition|forecast)|star name|'
    r'unit (?:description in lists|synonyms for matching user input)|(?:pressure|area) unit|color(?:-color)?)'
    r'(?=\s*(?:$|\{#\d+\}|[.,!?:;]))')
GLUE=re.compile('['+CYR+'][A-Za-z]{2,}|[A-Za-z]{2,}['+CYR+']')
BAD=re.compile(r'City in |\. kgm\b|unit synonyms for|weather forecast|unit description in lists|star name|<unk>')
RU=re.compile(r'[ыэёъ]|\b(?:что|нет|для всех|только|выберите|отмена|добавить|нажмите|или|если|нельзя)\b',re.I)
TERMS={r'\bSyndicate\b':r'синдикат',r'\bInterdyne\b':r'інтердайн',r'\bNanotrasen\b':r'нанотрасен',
       r'\bLavaland\b':r'лаваленд',r'\bCentCom\b':r'центком',r'\bshuttles?\b':r'шатл',
       r'\bairlocks?\b':r'шлюз',r'\bplasteel\b':r'пластал',r'\bcyborgs?\b':r'кіборг',
       r'\bantagonists?\b':r'антагоніст',r'\bPDA\b':r'кпк',r'\bbluespace\b':r'блюспейс'}
TERMS=[(re.compile(k,re.I),v) for k,v in TERMS.items()]
SAFE=set('VV IC OOC LOOC AFK SSD CKEY IP CID ID HUD FPS DNA TGUI BYOND AI SQL UI URL APC RCD EMP NT MOD CC SS13 ERT GPS EVA CTF'.split())
def load(p): return json.loads(p.read_text(encoding='utf8'))
def markers(t): return Counter(TOKEN.findall(t))
def broken(s):
    return bool(re.search(r'[\[\]]|\{(?!#\d+\})|(?<!\d)\}|\b(?:href|onclick|style)\s*=|\.Join\(|\b(?:SELECT|WHERE)\s+\w+|^\w+_\w+',TOKEN.sub('',s)))
def fix(x,terms):
    en,u=x['en'],x['uk']
    if x['source']=='approved': return u,''
    if broken(en) or markers(en)!=markers(u): return en,'quarantine'
    if en in terms:
        return terms[en],'term'
    if 'markers' in x['issues']: return u,''
    parts=[]
    pos=0
    for m in TOKEN.finditer(u):
        parts.extend((normalize(u[pos:m.start()],en),m[0]))
        pos=m.end()
    parts.append(normalize(u[pos:],en))
    v=''.join(parts).strip()
    if not v or markers(en)!=markers(v): return u,''
    if re.sub(r"['’]",'',v)==re.sub(r"['’]",'',u) and v!=u: return v,'apostrophe'
    return v,('artifact' if TAIL.search(u) else 'spelling')
def normalize(s,en):
    s=TAIL.sub(lambda m:m[0] if m[0] in en else '',s)
    s=re.sub(r"(?<=["+CYR+r"])['’] *(?=[юяєї])","’",s)
    s=re.sub(r'\b([Шш])аттл',r'\1атл',s)
    for name,ua in [('Nanotrasen','Нанотрасен'),('Interdyne','Інтердайн'),('CentCom','ЦентКом'),('Lavaland','Лаваленд'),('PDA','КПК')]:
        if name in en and re.search(r'\b'+name+r'\b',s):
            s=re.sub(r'\b'+name+r'\b',ua,s)
    return s
def flags(x,v,rule):
    en=x['en']
    a=TOKEN.sub('',en).strip()
    b=TOKEN.sub('',v).strip()
    f=[]
    if broken(en): f.append('source')
    if markers(en)!=markers(v): f.append('markers')
    if 'markers' in x['issues'] and rule!='term': f.append('fallback')
    if 'model-output' in x['issues']: f.append('model-output')
    if BAD.search(b) or GLUE.search(b): f.append('noise')
    if RU.search(b): f.append('russian')
    if a.upper() not in SAFE and a and not re.search('['+CYR+']',b): f.append('latin')
    if any(pattern.search(a) and root not in b.lower() for pattern,root in TERMS): f.append('term')
    if re.findall(r'\d+',a)!=re.findall(r'\d+',b): f.append('numbers')
    if re.search(r"\b(?:not|never|cannot|unable|disabled|forbidden)\b|n[’']t\b",a,re.I) and not re.search('не|ні|без|заборон|вимк|відмов|блок|немож',b,re.I): f.append('negation')
    if re.search(r'\b(.{3,25}?)(?:\s+\1){2,}',b,re.I): f.append('repeat')
    if len(a)>15 and not 0.4<=len(b)/len(a)<=2.6: f.append('length')
    if rule=='artifact': f.append('cleaned')
    if en in ('Name','Name:','Open','Power','Amount','Key','Custom','Type','Follow','Dead','Security','Yield','Title','Play','Track','Volume:','View','Eject'): f.append('context')
    if TOKEN.search(en): f.append('fragment')
    return f

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('drafts',type=Path)
    parser.add_argument('--catalog',type=Path,default=HERE/'out/catalog.jsonl')
    parser.add_argument('--out',type=Path,required=True)
    args=parser.parse_args()
    terms=load(HERE/'ss13.json')
    for en,v in terms.items():
        if not v.strip() or markers(en)!=markers(v): raise ValueError(en)
    rows=load(args.drafts)
    report=Counter()
    sources=Counter()
    reasons=Counter()
    queue=[]
    seen=set()
    out=args.out
    out.mkdir(parents=True,exist_ok=True)
    for name in ['drafts-edited.json','review.jsonl','admin-review.jsonl','changes.jsonl','report.json']:
        if (out/name).exists(): raise FileExistsError('Виберіть нову теку: '+str(out))
    changes=[]
    with args.catalog.open(encoding='utf8') as f:
        for i,(x,line) in enumerate(zip(rows,f,strict=True)):
            ref=json.loads(line)
            en=x['en']
            if en!=ref['en'] or x['admin']!=ref['admin'] or en in seen: raise ValueError(f'Каталог не збігається: {i}')
            seen.add(en)
            old=x['uk']
            sources[x['source']]+=1
            report['before_noise']+=bool(BAD.search(old) or GLUE.search(old))
            report['before_russian']+=bool(RU.search(old))
            report['rows']+=1
            report['admin']+=int(x['admin'])
            report['original_issues']+=bool(x['issues'])
            report['original_same']+=en==old
            report['original_fallback']+='markers' in x['issues']
            report['original_marker_mismatch']+=markers(en)!=markers(old)
            value,rule=fix(x,terms)
            if value==old: rule=''
            if rule and markers(en)!=markers(value): raise ValueError(en)
            if rule:
                changes.append(dict(index=i,en=en,before=old,after=value,rule=rule))
                report['change_'+rule]+=1
                report['admin_changes']+=int(x['admin'])
                report['fallback_repaired']+='markers' in x['issues']
                x['uk']=value
                x['source']='postedit'
            report['edited_same']+=en==value
            report['edited_marker_mismatch']+=markers(en)!=markers(value)
            issues=flags(x,value,rule)
            reasons.update(issues)
            x['issues']=issues
            priority=0 if any(k in issues for k in ('source','markers','fallback','model-output')) else 1 if set(issues)-{'fragment','cleaned'} else 2
            if issues:
                queue.append(dict(priority=priority,index=i,**x,occurrences=len(ref['refs']),refs=ref['refs'][:3]))
                report['admin_check']+=int(x['admin'])
                report[f'priority_{priority}']+=1
    queue.sort(key=lambda r:(r['priority'],not r['admin'],-r['occurrences'],r['index']))
    report.update({'changes':len(changes),'check':len(queue)})
    def save(name,data):
        with (out/name).open('x',encoding='utf8') as f:
            if name.endswith('jsonl'):
                for row in data: print(json.dumps(row,ensure_ascii=False),file=f)
            else: json.dump(data,f,ensure_ascii=False,indent=2)
    save('drafts-edited.json',rows)
    save('changes.jsonl',changes)
    save('review.jsonl',queue)
    save('admin-review.jsonl',[row for row in queue if row['admin']])
    save('report.json',dict(counts=report,reasons=reasons,sources=sources))
    print(dict(report),dict(reasons))
if __name__=='__main__': main()
