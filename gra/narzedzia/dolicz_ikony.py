# Dokłada ikonki z ikony2d.BAZY do danych gry bez rysowania od nowa reszty (dane/rzeczy*.luau i listy w dane/init.luau).
# Ikona, która już jest na liście, zostaje podmieniona, nowa trafia na koniec; cała reszta zostaje co do bajtu taka sama.
# python dolicz_ikony.py [id ...] (bez podania: wszystkie z BAZY) [stara=nowa ...] (zmiana nazwy, obrazek zostaje)
import sys,os,re,glob,base64
import compression.zstd as zs
sys.dont_write_bytecode=True
import ikony2d
DANE=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'zrodla','klient','dane')
ROZ={'rzeczy':44*44*4,'duze':44*134*4,'male':26*26*4} # kolejność i wielkość jednego obrazka, tak czyta je Rz.wczytajIkony
def czytaj():
    t=open(DANE+'/init.luau',encoding='utf8').read();b=b''
    for i in range(int(re.search(r'rzeczy=(\d+)',t)[1])): b+=re.search(r'"(.*)"',open(f'{DANE}/rzeczy{i+1}.luau',encoding='utf8').read(),re.S)[1].encode()
    b=zs.decompress(base64.b64decode(b));w={};p=0
    for n,r in ROZ.items():
        l=re.findall(r'"([^"]+)"',re.search(r'[,{]'+n+r'=\{([^}]*)\}',t)[1]);w[n]=[(id,b[p+k*r:p+k*r+r]) for k,id in enumerate(l)];p+=len(l)*r
    assert p==len(b),(p,len(b));return t,w
def pisz(t,w):
    s=base64.b64encode(zs.compress(b''.join(b for l in w.values() for _,b in l),level=19)).decode();cz=[s[i:i+190000] for i in range(0,len(s),190000)]
    for f in glob.glob(DANE+'/rzeczy*.luau'): os.remove(f)
    for i,c in enumerate(cz): open(f'{DANE}/rzeczy{i+1}.luau','w',newline='\n').write('return "'+c+'"\n')
    for n,l in w.items(): t=re.sub(r'([,{])'+n+r'=\{[^}]*\}',lambda m:m[1]+n+'={'+','.join(f'"{id}"' for id,_ in l)+'}',t,count=1)
    open(DANE+'/init.luau','w',encoding='utf8',newline='\n').write(re.sub(r'rzeczy=\d+',f'rzeczy={len(cz)}',t));return len(cz)
if __name__=='__main__':
    t,w=czytaj();stare={(n,id):b for n,l in w.items() for id,b in l};naz=dict(a.split('=') for a in sys.argv[1:] if '=' in a);ids=[a for a in sys.argv[1:] if '=' not in a] or list(ikony2d.BAZY)
    for n in('rzeczy','duze'):
        l=[(naz.get(id,id),b) for id,b in w[n]]
        for id in ids:
            if n=='duze' and not ikony2d.BAZY[id][1]: continue # ubrania i biżuteria nie mają wysokiej ikony
            b=ikony2d.baza(id,n=='duze').tobytes();k=[i for i,(q,_) in enumerate(l) if q==id]
            if k: l[k[0]]=(id,b)
            else: l.append((id,b))
        w[n]=l
    cz=pisz(t,w);_,w2=czytaj();po={(n,id):b for n,l in w2.items() for id,b in l}
    zle=[k for k,b in stare.items() if k[1] not in ids and po.get((k[0],naz.get(k[1],k[1])))!=b or k[1] in naz and po.get((k[0],naz[k[1]]))!=b]
    print('części',cz,{n:len(l) for n,l in w2.items()},'zmienione stare obrazki:',zle or 'żadne')
