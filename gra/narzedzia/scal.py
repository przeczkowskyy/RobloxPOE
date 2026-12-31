# Łączy naszą wersję kodu z nowszą wersją z opublikowanego miejsca, w którym pracuje też Karol.
# scal.py <poprzednie pobranie> <nowe pobranie> [zapisz]; oba foldery robi pobierz.py. Bez "zapisz" tylko pokazuje, co by zrobił.
import sys,os,subprocess,tempfile
sys.stdout.reconfigure(encoding='utf-8')
Z=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'zrodla')
KON=('.modul.luau','.client.luau','.server.luau')
def spis(b):
    w={};sc=set()
    for d,_,fs in os.walk(b):
        for f in fs:
            k=next((k for k in KON if f.endswith(k)),None)
            if k: sc.add((os.path.relpath(os.path.join(d,f),b).replace('\\','/')[:-len(k)],k))
    rodz={s.rsplit('/',1)[0] for s,_ in sc}
    for s,k in sc:
        for a,c in GDZIE:
            if s==a.rstrip('/') or s.startswith(a):
                r=s[len(a):];kon={'.modul.luau':'.luau','.client.luau':'.client.luau','.server.luau':'.server.luau'}[k]
                cel=c+'/'+(r+'/init' if s in rodz and r else r or 'init')+kon
                w[cel.replace('//','/')]=open(f'{b}/{s}{k}','rb').read().replace(b'\r\n',b'\n')
    return w
GDZIE=(('StarterPlayerScripts/Gra/','klient'),('StarterPlayerScripts/Gra','klient'),('ServerScriptService/','serwer'),('ReplicatedFirst/','pierwsze'))
def main(stare,nowe,co=''):
    a,b=spis(stare),spis(nowe);zle=[]
    for p in sorted(b):
        n=b[p];cel=Z+'/'+p;nasze=open(cel,'rb').read().replace(b'\r\n',b'\n') if os.path.exists(cel) else None
        if a.get(p)==n: continue                       # Karol nic tu nie zmienił
        if nasze is None or nasze==a.get(p): wyn,op=n,'nowy' if nasze is None else 'od Karola'
        elif nasze==n: continue
        else:
            t=[]
            for q in(nasze,a.get(p,b''),n):
                f=tempfile.NamedTemporaryFile(delete=False);f.write(q);f.close();t.append(f.name)
            r=subprocess.run(['git','merge-file','-p','-L','nasze','-L','wspolne','-L','karol',*t],capture_output=True);[os.remove(x) for x in t]
            wyn,op=r.stdout,'polaczone'
            if r.returncode: zle.append(p);op='KONFLIKT (nie zapisany)'
        print(op,p)
        if co=='zapisz' and p not in zle: os.makedirs(os.path.dirname(cel),exist_ok=True);open(cel,'wb').write(wyn)
    for p in sorted(set(a)-set(b)): print('Karol usunal',p)
    print('konflikty:',zle)
if __name__=='__main__': main(*sys.argv[1:])
