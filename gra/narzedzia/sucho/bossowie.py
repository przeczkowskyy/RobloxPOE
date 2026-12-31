# trudność bossów (KRAINA=1: zamiast bossa zwykłe potwory krainy): bot walczy z bossem krainy na podanym poziomie. python -B sucho/bossowie.py [ile naraz] kraina:poziom ... (np. las2p1:40; prawdziwa jest tylko ta kraina) ; gracze: dobry, sredni, bezunikow
import os,subprocess,sys,time
from concurrent.futures import ThreadPoolExecutor
TU=os.path.dirname(os.path.abspath(__file__)); N=os.path.dirname(TU)
W=os.environ['TEMP'].replace('\\','/')+'/sucho_bossowie'; os.makedirs(W,exist_ok=True)
G={'dobry':('.1','.22'),'sredni':('.3','.36'),'bezunikow':('1','9')}
KR=os.environ.get('KRAINA'); wz=open(N+('/testy/kraina_bot.luau' if KR else '/testy/bossowie.luau'),encoding='utf8').read()
def gra(q):
    k,lv,g,um=q; b,r=G[g]; im=f"{W}/{k}_{lv}_{g}_{um}_{os.environ.get('ZIARNO','7')}{'_kr' if KR else ''}"
    s=wz
    for a,v in (('@KRAJ',k),('@LV',lv),('@BLAD',b),('@REAK',r),('@UM',um),('@DRZ',os.environ.get('DRZ','true'))): s=s.replace(a,v,1)
    open(im+'.luau','w',encoding='utf8').write(s); t=time.time()
    try:
        w=subprocess.run(['node','sucho/sucho.mjs',f'{im}.luau|{im}.png'],cwd=N,env=dict(os.environ,MIEJSCE='zaulek',KRAJE=os.environ.get('KRAJE') or k[:4],ZIARNO=os.environ.get('ZIARNO','7')),capture_output=True,text=True,encoding='utf8',errors='replace',timeout=900)
        o=[x for x in (w.stdout+w.stderr).splitlines() if x.startswith('KOT') or 'WYGRANA' in x or 'PRZEGRANA' in x or 'CZAS' in x or 'rror' in x or 'BŁ' in x]
    except subprocess.TimeoutExpired: o=['za długo']
    print(f'{k} lv{lv} {g} um={um} [{time.time()-t:.0f}s] '+' || '.join(o)[:700],flush=True)
a=sys.argv[1:]; naraz=int(a.pop(0)) if a and a[0].isdigit() else 2
L=[(x.split(':')[0],x.split(':')[1],g,um) for x in a for g in (os.environ.get('GRACZE') or 'dobry,sredni,bezunikow').split(',') for um in (os.environ.get('UM') or 'true').split(',')]
with ThreadPoolExecutor(naraz) as p: list(p.map(gra,L))
