# Pakuje plansze i interfejs do modułów gry: python pakuj.py proba=<folder warstw> zaulek=<folder warstw>
# Każda plansza trafia do zrodla/klient/dane/<nazwa>; plansze niepodane zostają bez zmian. Klocki krainy testowej widać też w edytorze Studia.
import sys,os,json,base64,struct,shutil,numpy as np
import compression.zstd as zs
from PIL import Image,ImageFont,ImageDraw
TU=os.path.dirname(os.path.abspath(__file__));G=os.path.dirname(TU)
sys.dont_write_bytecode=True
import ui;from paleta import hexy,rgb
DANE=G+'/zrodla/klient/dane';os.makedirs(DANE,exist_ok=True)
def zapisz(gdzie,nazwa,b):
    s=base64.b64encode(zs.compress(bytes(b),level=19)).decode();cz=[s[i:i+190000] for i in range(0,len(s),190000)]
    for i,c in enumerate(cz): open(f'{gdzie}/{nazwa}{i+1}.luau','w').write('return "'+c+'"\n')
    print(nazwa,len(b),'->',len(s),'części',len(cz));return len(cz)
def plansza(nazwa,D):
    n=np.load(D+'/plansza.npz');o,hz,fl=n['o'],n['hz'],n['fl'].astype(np.uint8);H,W=hz.shape
    # paleta 256: najczęstsze kolory, reszta do najbliższego
    kod=(o[...,0].astype(int)<<16)|(o[...,1].astype(int)<<8)|o[...,2];u,iv,ile=np.unique(kod,return_inverse=True,return_counts=True)
    rgb=np.stack([u>>16,(u>>8)&255,u&255],1).astype(float);top=np.argsort(-ile)[:256]
    naj=((rgb[:,None]-rgb[None,top])**2).sum(-1).argmin(1);idx=naj[iv.ravel()].reshape(H,W).astype(np.uint8);pal=rgb[top].astype(np.uint8)
    dal=np.abs(rgb-rgb[top][naj]).max(1);print('==',nazwa,W,H,'największa zmiana koloru',dal.max(),'pikseli zmienionych o więcej niż 12:',int(ile[dal>12].sum()))
    P=DANE+'/'+nazwa
    if os.path.isdir(P): shutil.rmtree(P)
    os.makedirs(P)
    cz={nm:zapisz(P,nm,b) for nm,b in(('kolor',idx.tobytes()),('wys',hz.tobytes()),('znak',fl.tobytes()),('kolizje',open(D+'/kolizje.bin','rb').read()),('paleta',pal.tobytes()))}
    mw,mh=mapka(nazwa,D,P,pal);cz['mapka']=len([f for f in os.listdir(P) if f.startswith('mapka')])
    open(P+'/init.luau','w').write(f"return {{W={W},H={H},mapka={{{mw},{mh}}},czesci={{{','.join(f'{k}={v}' for k,v in cz.items())}}}}}\n")
# --- obrazek na mapę krain: wycinek planszy pomniejszony i przycięty do kształtu wyspy z ziemistym brzegiem
# środek wycinka, ile razy mniejszy, promienie wyspy w pikselach obrazka
MAPKI={'proba':((1090,700),5,(138,98)),'zaulek':((985,420),6,(80,62))}
def mapka(nazwa,D,P,pal):
    (sx,sy),m,(rx,ry)=MAPKI[nazwa];pal=pal.astype(float)
    BR=9;w,h=2*rx+13,2*ry+13+BR;cx,cy=w//2,6+ry
    zr=Image.open(D+'/plansza.png').convert('RGB');W2,H2=w*m,h*m;zr=np.array(zr.crop((sx-cx*m,sy-cy*m,sx-cx*m+W2,sy-cy*m+H2)),float)
    # z każdego kwadratu m na m średnia, a na niej mocniej to, co ciemne (kreska), żeby drobiazgi nie zginęły
    kw=zr.reshape(h,m,w,m,3).transpose(0,2,1,3,4).reshape(h,w,m*m,3);sr=kw.mean(2);j=kw.sum(3).argsort(2)[:,:,:max(1,m*m//6)];ci=np.take_along_axis(kw,j[...,None],2).mean(2)
    ob=sr*.8+ci*.2;ob=ob+(ob-np.array(Image.fromarray(ob.clip(0,255).astype(np.uint8)).resize((w//2,h//2),Image.BOX).resize((w,h),Image.BILINEAR),float))*.5
    # tylko barwy samej planszy
    ob=pal[((ob[:,:,None]-pal[None,None])**2).sum(-1).argmin(2)]
    y,x=np.mgrid[0:h,0:w].astype(float);a=np.arctan2((y-cy)/ry,(x-cx)/rx);f=1-.035+.035*np.sin(3*a+1)*1+.03*np.sin(5*a+2.4)+.02*np.sin(11*a)
    def wyspa(dy=0,g=0): return ((x-cx)/(rx+g))**2+((y-dy-cy)/(ry+g))**2<=f*f if g==0 else roz(wyspa(dy),g)
    def roz(b,g):
        o=b.copy()
        for q in range(-g,g+1):
            for r in range(-g,g+1):
                if q*q+r*r<=g*g+1: o|=np.roll(np.roll(b,q,0),r,1)
        return o
    gora=wyspa();brzeg=np.zeros_like(gora)
    for d in range(BR+1): brzeg|=np.roll(gora,d,0)
    wyn=np.zeros((h,w,4),np.uint8);K=lambda n:rgb(n)+[255]
    wyn[roz(brzeg,3)]=K('papier');wyn[roz(brzeg,2)]=K('tusz')
    bok=brzeg&~gora;q=(x+2*y)%4==0;wyn[bok]=K('skora' if nazwa=='proba' else 'cien');wyn[bok&q]=K('pien' if nazwa=='proba' else 'mrok')
    kra=roz(gora,1)&~gora;wyn[kra]=K('tusz');wyn[gora]=np.concatenate([ob[gora],np.full((gora.sum(),1),255)],1).astype(np.uint8)
    # jasny rąbek przy krawędzi od góry
    rab=gora&~np.roll(gora,1,0);wyn[rab]=K('papier')
    Image.fromarray(wyn).save(D+'/mapka.png');zapisz(P,'mapka',wyn.tobytes());return w,h
ARG=dict(a.split('=',1) for a in sys.argv[1:])
for nazwa,D in ARG.items(): plansza(nazwa,D)
# --- interfejs i pismo Silkscreen, znaki 32..95
cz,reszta,_=ui.zrob(lambda n,b:zapisz(DANE,n,b))
f=ImageFont.truetype(os.path.join(TU,'pismo','Silkscreen-Bold.ttf'),8);zn=bytearray()
for c in range(32,96):
    w_=max(2,int(round(f.getlength(chr(c)))));i=Image.new('1',(16,10));ImageDraw.Draw(i).text((0,0),chr(c),font=f,fill=1);r=np.array(i)
    zn+=bytes([w_])+b''.join(struct.pack('<H',int(sum(1<<k for k in range(16) if r[j,k]))) for j in range(10))
cz['pismo']=zapisz(DANE,'pismo',zn)
ui.spis(cz,reszta)
if 'proba' not in ARG: sys.exit()
J=json.load(open(ARG['proba']+'/klocki.json'))
# --- podgląd planszy w Studio (zwykłe klocki)
L=J['klocki'];pas={};inne=[]
for k in L:
    if abs(k[7]-.1)<.01 and k[2]<-.5 or abs(k[7]-.2)<.01: pas.setdefault((k[1],k[2],k[5],k[6]),[]).append(k)
    else: inne.append(k)
for kl,l in pas.items():
    l.sort();cur=list(l[0])
    for k in l[1:]:
        if abs(k[0]-cur[3])<.01:cur[3]=k[3]
        else:inne.append(cur);cur=list(k)
    inne.append(cur)
inne.append([-80,-80,-1.2,80,80,-.02,hexy['70da92'],0]);SK=2.;out=['<roblox version="4"><Item class="Folder" referent="A"><Properties><string name="Name">PodgladPlanszy</string></Properties>']
for i,(x0,y0,z0,x1,y1,z1,c,t) in enumerate(inne):
    if c=='ffffff' and t<.35 and x1-x0<.3: pass
    c=hexy.get(c,c);X_,Y_,Z_=(x0+x1)/2*SK,(z0+z1)/2*SK,-(y0+y1)/2*SK
    if abs(t-.2)<.01: Z_=-(y0+y1)/2*SK;z0,z1=-.3,.0;Y_=(z0+z1)/2*SK
    out.append(f'<Item class="Part" referent="p{i}"><Properties><bool name="Anchored">true</bool><bool name="CanCollide">false</bool><bool name="CanTouch">false</bool><Color3uint8 name="Color3uint8">{0xff000000|int(c,16)}</Color3uint8><token name="Material">272</token><token name="TopSurface">0</token><token name="BottomSurface">0</token><Vector3 name="size"><X>{abs(x1-x0)*SK:.3f}</X><Y>{abs(z1-z0)*SK:.3f}</Y><Z>{abs(y1-y0)*SK:.3f}</Z></Vector3><CoordinateFrame name="CFrame"><X>{X_:.3f}</X><Y>{Y_:.3f}</Y><Z>{Z_:.3f}</Z><R00>1</R00><R01>0</R01><R02>0</R02><R10>0</R10><R11>1</R11><R12>0</R12><R20>0</R20><R21>0</R21><R22>1</R22></CoordinateFrame></Properties></Item>')
out.append('</Item></roblox>');open(G+'/zrodla/podglad.rbxmx','w').write('\n'.join(out));print('klocki podglądu',len(inne))
