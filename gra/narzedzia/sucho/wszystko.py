# cały zestaw testów z testy/wszystko.sh, ale bez Studia: python -B sucho/wszystko.py [ile naraz] [nazwy...]. Wypisuje jedną linię na test; szukać: BLEDY inne niż 0, BLAD, BRAK, Error
import os,re,subprocess,sys,time
from concurrent.futures import ThreadPoolExecutor
TU=os.path.dirname(os.path.abspath(__file__)); N=os.path.dirname(TU)
W=os.environ.get('OBRAZKI') or os.environ['TEMP'].replace('\\','/')+'/sucho_wszystko'
os.makedirs(W,exist_ok=True)
s=open(N+'/testy/wszystko.sh',encoding='utf8').read()
L=re.findall(r'"([kt]) ([\w]+)(?: (\w+))?"',s)
naraz=int(sys.argv[1]) if len(sys.argv)>1 else 2; tylko=sys.argv[2:]
def test(q):
    typ,n,m=q
    if tylko and n not in tylko: return
    e=dict(os.environ,MIEJSCE=m or 'zaulek')
    if typ=='t': e.update(EKR='667,375',DOT='1',TOP='110,0,667,58',MIEJSCE='zaulek')
    t=time.time(); im=f"{n}{'_tel' if typ=='t' else ''}"
    try:
        r=subprocess.run(['node','sucho/sucho.mjs',f'testy/{n}.luau|{W}/{im}.png'],cwd=N,env=e,capture_output=True,text=True,encoding='utf8',errors='replace',timeout=420)
        w=' '.join((r.stdout+' '+r.stderr).split())
    except subprocess.TimeoutExpired: w='BLAD: przekroczony czas'
    print(f'{im} [{time.time()-t:.0f} s]: {w[:900]}',flush=True)
with ThreadPoolExecutor(naraz) as p: list(p.map(test,L))
