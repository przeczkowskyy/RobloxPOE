# gra we dwoje z bossem poziomu, bez Studia: python -B sucho/dwoje.py [ile naraz] poziom...  Dobry wynik: „bledow 0 roznica zycia 0% umarl u obu”; ZA DLUGO = drugi gracz widzi rzecz dłużej niż gospodarz. SEK = sekund na każdą z trzech części walki
import os,subprocess,sys
from concurrent.futures import ThreadPoolExecutor
sys.stdout.reconfigure(encoding='utf8')
TU=os.path.dirname(os.path.abspath(__file__)); N=os.path.dirname(TU)
W=os.environ['TEMP'].replace('\\','/')+'/sucho_dwoje'; os.makedirs(W,exist_ok=True)
wz=open(N+'/testy/dwoje.luau',encoding='utf8').read()
def gra(k):
    p=f'{W}/{k}'; open(p+'.luau','w',encoding='utf8').write(wz.replace('POZIOM_',k,1).replace('SEK_',os.environ.get('SEK','9'),1))
    try:
        w=subprocess.run(['node','sucho/razem.mjs',f'{p}.luau|{p}.png'],cwd=N,env=dict(os.environ,KRAJE=k[:4]),capture_output=True,text=True,encoding='utf8',errors='replace',timeout=600)
        o=[x for x in (w.stdout+w.stderr).splitlines() if x.strip() and not x.startswith(('ms','('))]
    except subprocess.TimeoutExpired: o=['za długo']
    print('\n'.join(x[:420] for x in o[:6]) or k+' brak wyniku',flush=True)
a=sys.argv[1:]; n=int(a.pop(0)) if a and a[0].isdigit() else 2
with ThreadPoolExecutor(n) as p: list(p.map(gra,a))
