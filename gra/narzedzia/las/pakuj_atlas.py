# Pakuje atlas krainy: python las/pakuj_atlas.py <kraina 1..5 albo nazwa> <folder warstw>  → zrodla/klient/dane/atlas<kraina> (rzeczy w kawałkach + farby ziemi). Składa z tego planszę Skladak.luau.
# Duszek = odcinki (y,x,ile) + farby + wysokości; cień = same odcinki. Wysokości jak w planszy (ziemia 16), większa = bliżej kamery.
import sys,os,json,base64,struct,shutil,math,numpy as np
sys.dont_write_bytecode=True; TU=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[TU,os.path.dirname(TU)]
import compression.zstd as zs
from paleta import P as PAL
import importlib
NR=int(sys.argv[1]) if sys.argv[1].isdigit() else sys.argv[1]; m_=importlib.import_module('mapa_'+(f'las{NR}' if isinstance(NR,int) else NR)); D=sys.argv[2]; P=os.path.join(os.path.dirname(os.path.dirname(TU)),'zrodla','klient','dane',f'atlas{NR}')
# farby ziemi krainy (te same co w funkcjach zie/spod w grze), z nich te na ścieżce, barwa spoin ścieżki, barwa trawek i kresek, światła, woda. Krainy spoza lasu: ZIE w mapa_<nazwa>.py; las też może tam dopisać farby (ZIE = ('farby','farby na ścieżce') )
ZIE={1:('piasek krem l1zboze l1zbozec l1siano l1laka trawa trawac l1lakac','piasek krem l1zboze l1zbozec l1siano','piasekc','drzewo2',['swiatlo'],'woda wodaj'),
 2:('l2bloto l2blotoc l2lisc l2liscc mech l2trawa l2trawac drzewo7','l2bloto l2blotoc','l2blotoc','l2liscc',['swiatlo','l2sluz'],'l2woda l2wodaj'),
 3:('kanalc l3trawc l3traw l3dabj l3igly l3iglyc l3smuga l3dab','kanalc l3igly l3iglyc','l3iglyc','l3dab',['swiatlo']),
 4:('l4sci l4zie l4ziec l4tur l4turc l4las','l4sci','l4zie','l4turc',['swiatlo','l4blask','l4blaskf'],'oslonac oslona'),
 5:('l5sciez l5ziem l5ziemc l5lisj l5zlo l5sciol l5sciolc','l5sciez','l5ziemc','l5kora',['swiatlo'],'oslonaj blyskj')}.get(NR)
dod_=getattr(m_,'ZIE',None)
if ZIE is None: ZIE=dod_
elif dod_: ZIE=(ZIE[0]+' '+dod_[0],ZIE[1]+' '+dod_[1])+tuple(ZIE[2:])
hx=lambda c:np.array([int(c[i:i+2],16) for i in(0,2,4)],float); B=lambda n:hx(PAL[n]); mix=lambda a,b,t:a*(1-t)+b*t
INK,PAP,FIO=B('tusz'),B('papier'),B('cien'); RZ=json.load(open(D+'/rzeczy.json'))
SWI=sorted({s[3] for q in RZ for s in q['sw']}|set(ZIE[4])|{'swiatlo'}); far=[]; nr={}; LUT=[]                # LUT = [farba w cieniu, farba kreski cienia]
def daj(c):
    c=tuple(int(v) for v in np.clip(np.round(c),0,255))
    if c not in nr: nr[c]=len(far); far.append(c)
    return nr[c]
cien=lambda c:mix(c*.9,FIO,.12); nz={}; tusz=daj(INK); lut={tusz:(tusz,tusz)}
def ziem(c): i=daj(c); lut[i]=(daj(cien(c)),daj(mix(cien(c),INK,.66))); return i
woda=ZIE[5].split() if len(ZIE)>5 else []
for n in ZIE[0].split()+woda:
    c=B(n); li=mix(c*.8,B(ZIE[2]),.35) if n in ZIE[1].split() else mix(c,PAP,.35) if n in woda else mix(c,B(ZIE[3]),.38)
    nz[n]=(ziem(c),ziem(li),ziem(mix(c,B('swiatlo'),.12)),ziem(mix(c*.86,FIO,.16)) if woda else 0)   # zwykła, spoina, w świetle, bok nad wodą
trawk=ziem(B(ZIE[3])); kropka=ziem(B(ZIE[2])); swi={s:ziem(B(s)) for s in SWI}; jasna=daj(PAP); lut.setdefault(jasna,(daj(cien(PAP)),tusz))
n=np.load(D+'/plansza.npz'); o,hz,fl=n['o'],n['hz'],n['fl']; tre=(fl&1)==0; ci=((fl&2)>0)&~tre
# farby rzeczy: najczęstsze trafiają wprost, reszta do najbliższej
kod=(o[...,0].astype(np.int32)<<16)|(o[...,1].astype(np.int32)<<8)|o[...,2]; u,iv,ile=np.unique(kod[tre],return_inverse=True,return_counts=True)
bu=np.stack([u>>16,(u>>8)&255,u&255],1).astype(float); wolne=256-len(far); zostalo=np.ones(len(u),bool)
for _ in range(wolne):                       # bierze farbę, która najwięcej naprawia (liczba pikseli × odległość od już wziętych)
    if _==0: od=((bu[:,None]-np.array(far,float)[None])**2).sum(-1).min(1)
    k=int((ile*np.minimum(od,2500)).argmax())
    if od[k]==0: break
    daj(bu[k]); od=np.minimum(od,((bu-bu[k])**2).sum(1))
pal=np.array(far,float); naj=((bu[:,None]-pal[None])**2).sum(-1).argmin(1); idx=np.zeros(tre.shape,np.uint8); idx[tre]=naj[iv.ravel()]
print('farby',len(far),'ziemi',256-wolne,'najgorsza różnica',round(float((od**.5).max()),1))
def odcinki(m):
    r=[]
    for y in np.flatnonzero(m.any(1)):
        w=np.concatenate([[0],m[y].astype(np.int8),[0]]); d=np.diff(w); r+=[(int(y),int(a),int(b-a)) for a,b in zip(np.flatnonzero(d==1),np.flatnonzero(d==-1))]
    return r
dane=bytearray(); spis={}; M=.55
for q in RZ:
    x0,y0,x1,y1=q['r']; x0,y0=max(0,x0),max(0,y0); ax,ay=q['a']; pod=7 if q['dz'] else 0; dy=8 if q['dz'] else 0
    t=tre[y0:y1,x0:x1]; c=ci[y0:y1,x0:x1]; oc,os_=odcinki(t),odcinki(c); st=len(dane)
    for y,x,l in oc:
        dane+=struct.pack('<hhH',y+y0-ay+dy,x+x0-ax,l); dane+=idx[y+y0,x+x0:x+x0+l].tobytes(); dane+=np.clip(hz[y+y0,x+x0:x+x0+l].astype(int)-pod,2,255).astype(np.uint8).tobytes()
    for y,x,l in os_: dane+=struct.pack('<hhH',y+y0-ay+dy,x+x0-ax,l)
    # kolizje w połówkach klocka względem kotwicy (kotwica stoi na siatce połówek)
    kom={}
    for a,b,c_,d,v in q['kol']:
        zak=[(a-M,b-M,c_+M,d+M,1)]+([(a-.1,b-.1,c_+.1,d+.1,2)] if v==2 else [])
        for a_,b_,c2,d2,w in zak:
            for j in range(math.floor(b_*2),math.ceil(d2*2)+1):
                for i in range(math.floor(a_*2),math.ceil(c2*2)+1):
                    if a_<=(i+.5)/2<=c2 and b_<=(j+.5)/2<=d2: kom[(j,i)]=max(w,kom.get((j,i),0))
    kol=[]
    for (j,i),w in sorted(kom.items()):
        if kol and kol[-1][0]==j and kol[-1][2]==i-1 and kol[-1][3]==w: kol[-1][2]=i
        else: kol.append([j,i,i,w])
    pr=max([max(abs((i+.5)/2),abs((j+.5)/2)) for j,i in kom] or [0])
    spis.setdefault(q['n'],[]).append(f"{{{st},{len(oc)},{len(os_)},{q['h']},{round(pr,2)},{{{','.join('{'+','.join(map(str,k))+'}' for k in kol)}}},{{{','.join('{%s,%s,%s,%d}'%(round(s[0],2),round(s[1],2),s[2],swi[s[3]]) for s in q['sw'])}}}}}")
if os.path.isdir(P): shutil.rmtree(P)
os.makedirs(P)
def zapisz(n,b):
    s=base64.b64encode(zs.compress(bytes(b),level=19)).decode(); cz=[s[i:i+190000] for i in range(0,len(s),190000)]
    for i,c in enumerate(cz): open(f'{P}/{n}{i+1}.luau','w',newline='\n').write('return "'+c+'"\n')
    print(n,len(b),'->',len(s)); return len(cz)
far+=[(0,0,0)]*(256-len(far)); lb=bytearray(range(256))+bytearray(range(256))
for i,(a,b) in lut.items(): lb[i]=a; lb[256+i]=b
cz=dict(rzeczy=zapisz('rzeczy',dane),paleta=zapisz('paleta',np.array(far,np.uint8).tobytes()),cien=zapisz('cien',lb))
with open(P+'/init.luau','w',encoding='utf8',newline='\n') as f:
    f.write('-- Atlas krainy, robi go narzedzia/las/atlas.sh. rz: { początek, odcinki, odcinki cienia, wysokość, promień kolizji, kolizje { j, i0, i1, rodzaj } w połówkach klocka, światła { x, y, r, farba } }; zie: { zwykła, spoina, w świetle, bok nad wodą }\nreturn {\n')
    f.write(f"\tczesci = {{ {', '.join(f'{k} = {v}' for k,v in cz.items())} }}, tusz = {tusz}, papier = {jasna}, trawka = {trawk}, kropka = {kropka}, swiatlo = {swi['swiatlo']},\n\tzie = {{ {', '.join('%s = { %d, %d, %d, %d }'%((k,)+v) for k,v in nz.items())} }},\n\trz = {{\n")
    for k,v in spis.items(): f.write(f"\t\t{k} = {{ {', '.join(v)} }},\n")
    f.write('\t},\n}\n')
print('spakowane',NR,'KB',sum(os.path.getsize(P+'/'+f) for f in os.listdir(P))//1024)
