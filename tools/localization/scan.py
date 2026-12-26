"""Local-only, read-only inventory of committed STNP English UI text."""
import argparse, collections, html, json, re, subprocess, tarfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ADMIN = re.compile(r'(^|/)(admin(?:s|help)?/|admin[^/]*\.|view_variables/|spawnpanel/|(?:playerpanel|playertickethistory|playerplaytimes|secrets|shuttlemanipulator|dynamicadmin|zubbersstoryteller|.*adminpanel|commandbar|ticketmanager)\.)', re.I)
ACTION = re.compile(r'^\s*ADMIN_VERB\w*\(')
FIELD = re.compile(r'^\s*(?:var/(?:\w+/)*)?(name|desc|description|title|extended_desc|examine_text|display_name|fluff_desc|help_message|button_name|job_description)\s*=\s*$')
CALL = re.compile(r'\b(to_chat|visible_message|balloon_alert(?:_to_viewers)?|message_admins|tgui_alert|tgui_input_\w+|alert|input|say|playsound_local_text|examine|notify_ghosts|priority_announce|minor_announce|span_\w+|show_message|show_browser)\s*\(')
LITERAL = re.compile(r'"((?:\\.|\[(?:[^\[\]"\\]|\\.|"(?:\\.|[^"\\])*")*\]|[^"\\\[])*)"')
TOKEN = re.compile(r'\[(?:[^\[\]]|\[[^\[\]]*\])*\]|\{#\d+\}|\\(?:[a-zA-Z]+|.)|%[sdif]|https?://\S+')
TAG = re.compile(r'</?[a-zA-Z][^>]*>')
SPACE = re.compile(r'\s+')
WORD = re.compile(r"[A-Za-z]+(?:['’-][A-Za-z]+)*")
def clean(s):
    s = TAG.sub(' ',s)
    s = TOKEN.sub(lambda m: ' ' if m[0] in (r'\n',r'\t') else '{#}', s)
    s = html.unescape(s)
    i = iter(range(s.count('{#}')))
    return SPACE.sub(' ', re.sub(r'\{#\}', lambda _: '{#%d}' % next(i), s)).strip()

def valid(s):
    t = TOKEN.sub('', s).strip()
    return (re.search('[a-zA-Z]{2}', t) and not re.search('[А-Яа-яієїґІЄЇҐ]',t)
            and not re.fullmatch(r'[\w./-]+\.(?:png|ogg|dmi|svg|js|css)|/\w[\w/]*|\w+_\w+|#[0-9a-fA-F]{3,8}',t)
            and not re.search(r'\b(?:href|src|style|class|onclick)\s*=|byond://|[<>][a-z]+=',t,re.I))

def dm(source, admin):
    comment = False
    block = False
    html_block = False
    context = None
    for n,line in enumerate(source.splitlines(),1):
        line = line.strip()
        if comment:
            if '*/' in line: comment = False
            continue
        if line.startswith('/*'):
            comment = '*/' not in line
            continue
        if not line or line.startswith(('//','#','*')): continue
        if block:
            if '"}' in line: block = False
            if html_block:
                for t in re.findall(r'>([^<>\n]+)(?=<|$)',line): yield n,'html',t
            continue
        if '{"' in line and '"}' not in line and not line.startswith('ADMIN_VERB'):
            block = True
            html_block = bool(admin and re.search(r'(output|html|dat |content|display)',line,re.I) and 'NewQuery' not in line)
            if not html_block: continue
        if ACTION.match(line):
            parts = LITERAL.findall(line)
            if parts: yield n,'command',parts[0]
            if len(parts)>1 and re.search(r'",\s*"',line): yield n,'description',parts[1]
            continue
        if '//' in line: line = re.sub(r'"(?:\\.|[^"\\])*"|//.*',lambda m:'' if m[0].startswith('//') else m[0],line)
        if not line: continue
        if line.endswith('(') and CALL.search(line): context = 'dialog'
        elif line.startswith(')'): context = None
        if '"' not in line: continue
        seen = set()
        for m in LITERAL.finditer(line):
            prefix = line[:m.start()]
            field = FIELD.match(prefix)
            v = m[1]
            if field: kind = 'name' if field[1] in ('name','display_name') else 'detail'
            elif CALL.search(prefix) or context: kind = 'dialog'
            elif admin and ('<' in v and '>' in v):
                for t in re.findall(r'>([^<>]+)<',v): yield n,'html',t
                continue
            elif re.search(r'(?:^\.|\bdesc|\bdescription)\s*\+=\s*$',prefix): kind = 'detail'
            else: continue
            if v and v not in seen:
                yield n,kind,v
                seen.add(v)

def scan():
    files = collections.Counter()
    rows = collections.defaultdict(list)
    ui = []
    commands = collections.defaultdict(set)
    translated = collections.Counter()
    def add(path,n,kind,text):
        admin = bool(ADMIN.search(path)) or kind in ('command','description')
        text = clean(text)
        if re.search('[А-Яа-яієїґІЄЇҐ]',text): translated['cyrillic']+=1
        if kind == 'command': commands[path,n].add(text)
        if kind == 'dialog' and text in {'red','blue','green','orange','yellow','grey','black','white','transparent','danger','warning','notice','bold','center','left','right','admin','adminhelp','adminwho','width','height'}: return
        if valid(text): rows[text].append((admin,kind,path,n))
    revision = subprocess.check_output(['git','rev-parse','HEAD'],text=True).strip()
    args = ['git','archive',revision,'code','interface','modular_skyrat','modular_zubbers','modular_zzplurt','tgui/packages']
    with subprocess.Popen(args,stdout=subprocess.PIPE) as proc:
        with tarfile.open(fileobj=proc.stdout, mode='r|') as archive:
            for f in archive:
                p = f.name
                if not f.isfile() or not p.endswith(('.dm','.tsx','.jsx','.ts')): continue
                if re.search(r'/(__tests__|unit_tests|node_modules|test|tests|fixtures)/|\.(test|spec|d)\.ts',p): continue
                source = archive.extractfile(f).read().decode('utf-8-sig','replace')
                if p.endswith('.dm'):
                    files['DM']+=1
                    for n,kind,t in dm(source,ADMIN.search(p)): add(p,n,kind,t)
                elif p.startswith('tgui/packages/'):
                    files['TGUI']+=1
                    ui.append((p,source))
        if proc.wait(): raise RuntimeError('git archive failed')
    js = json.loads(subprocess.check_output(['node',HERE/'tgui.cjs'],input=json.dumps(ui).encode()))
    for p,n,t in js['entries']: add(p,n,'tgui',t)
    if not js['labels'] or not js['descriptions']: raise RuntimeError('adminUk.ts missing')
    terms=json.loads((HERE/'glossary.json').read_text())
    memory={**js['labels'],**terms}
    result=[]
    for text,refs in sorted(rows.items()):
        # AdminVerbPanel already looks these up by the original command name.
        pending=[]
        for a,k,p,n in refs:
            if k=='command' and text in js['labels']: translated['commands']+=1
            elif k=='description' and any(x in js['descriptions'] for x in commands[p,n]): translated['descriptions']+=1
            else: pending.append((a,k,p,n))
        if pending:
            result.append(dict(en=text,uk=memory.get(text,''),admin=any(x[0] for x in pending),
                               refs=[f'{p}:{n}:{k}' for _,k,p,n in sorted(set(pending))]))
    return revision,files,translated,js,terms,result

def validate(source, target):
    if not target.strip() or sorted(TOKEN.findall(source)) != sorted(TOKEN.findall(target)):
        raise ValueError(f'Empty translation or mismatched placeholders: {source!r}')

def metrics(rows,rate):
    chars=sum(len(x['en']) for x in rows)
    plain=[TOKEN.sub('',x['en']) for x in rows]
    return dict(unique=len(rows),locations=sum(len(x['refs']) for x in rows),
                words=sum(len(WORD.findall(t)) for t in plain),chars=chars,
                plain_chars=sum(map(len,plain)),cost=round(chars*rate/1e6,2))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--out',type=Path,default=HERE/'out')
    parser.add_argument('--translations',type=Path,default=HERE/'uk.json')
    parser.add_argument('--rate',type=float,default=0,help='Hypothetical cost per million source characters')
    args=parser.parse_args()
    rev,files,translated,js,terms,result=scan()
    approved=json.loads(args.translations.read_text(encoding='utf8'))
    for en,uk in approved.items(): validate(en,uk)
    for row in result:
        row['status']='review' if row['uk'] else 'new'
        if row['en'] in approved:
            row.update(status='approved',uk=approved[row['en']])
    out=args.out
    out.mkdir(parents=True,exist_ok=True)
    def dump(name,data):
        (out/name).write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    dump('dictionary.json',dict(approved=approved,terms=terms,labels=js['labels'],descriptions_by_command=js['descriptions']))
    result.sort(key=lambda x:(not x['admin'],-len(x['refs']),x['en']))
    with (out/'catalog.jsonl').open('w',encoding='utf8') as f:
        for x in result: print(json.dumps(x,ensure_ascii=False),file=f)
    with (out/'admin.jsonl').open('w',encoding='utf8') as f:
        for x in result:
            if x['admin']: print(json.dumps(x,ensure_ascii=False),file=f)
    report=dict(revision=rev,files=files,excluded=translated,rate=args.rate,
                dictionary={k:len(v) for k,v in [('terms',terms),('labels',js['labels']),('descriptions',js['descriptions'])]})
    for key,group in [('all',result),('admin',[x for x in result if x['admin']]),('rest',[x for x in result if not x['admin']])]:
        report[key]=metrics(group,args.rate)
        report[key]['pending']=metrics([x for x in group if x['status']!='approved'],args.rate)
        report[key]['with_hint']=sum(bool(x['uk']) for x in group)
        report[key]['without_hint']=metrics([x for x in group if not x['uk']],args.rate)
    dump('report.json',report)
    for key in ('all','admin','rest'): print(key, report[key]['pending'])
if __name__=='__main__':main()
