# Stary druk na całej planszy: python druk.py <folder warstw>  → plansza.png + plansza.npz (obraz, wysokość, znaczniki)
import sys,subprocess,json,numpy as np
from PIL import Image
D=sys.argv[1]; J=json.load(open(D+'/klocki.json')); W,H=J['MW'],J['MH']; K=15*2**.5
def rd(n): return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f'{D}/{n}.png','-f','rawvideo','-pix_fmt','rgb48le','-'],capture_output=True).stdout,'<u2').reshape(H,W,3)/65535
MIA='fuga' in J                                # miasto ma własne wzory: cegły, szyby, asfalt, światło lamp
from concurrent.futures import ThreadPoolExecutor
with ThreadPoolExecutor(7) as pula: kol,sw,ID,TY,GL,PO,*SZ=pula.map(rd,['kolor','swiatlo','id','typ','glow','poz']+['swiatlo_ziemia']*MIA)
hx=lambda c:np.array([int(c[i:i+2],16) for i in(0,2,4)],float)
mix=lambda a,b,t:a*(1-t)+b*t
def sh(m,dy,dx): r=np.roll(m,(dy,dx),(0,1)); return r
def dil(m,r):
    for _ in range(r): m=m|sh(m,1,0)|sh(m,-1,0)|sh(m,0,1)|sh(m,0,-1)
    return m
from paleta import P as PAL,hexy
B=lambda n:hx(PAL[n])
INK=B('tusz');PAP=B('papier');fio=B('cien');Y,X=np.mgrid[0:H,0:W]
if MIA: sw=np.where((np.abs(TY[...,2]-.45)<.03)[...,None],sw,SZ[0])   # rzeczy na ścianach domów rzucają cień tylko na te ściany
wx,wy,wz=(PO[...,0]-.5)*176,(PO[...,1]-.5)*176,PO[...,2]*J.get('zs',18)-2
z=-(1.33333*(Y+.5-H/2)/K+1.66667*wz)          # odległość od kamery
nr=ID[...,0];gid=ID[...,2];nx=TY[...,0]*2-1;nz=TY[...,1]*2-1;typ=TY[...,2];gl=GL[...,0]>.5
u,iv=np.unique(np.round(kol.reshape(-1,3)*255).astype(np.int32)@np.array([65536,256,1],np.int32),return_inverse=True);u=np.stack([u>>16,u>>8&255,u&255],1)
WPROST=[hx(h) for h in set(PAL.values())]
def farba(c):   # każdy kod z Blendera musi mieć barwę w palecie (tolerancja na zaokrąglenia)
    if MIA:                                      # w mieście klocki mają od razu barwy z palety
        k=min(WPROST,key=lambda h:np.abs(h-np.array(c,float)).sum())
        if np.abs(k-np.array(c,float)).sum()<3:return k
    k=min(hexy,key=lambda h:np.abs(hx(h)-np.array(c,float)).sum());e=np.abs(hx(k)-np.array(c,float)).sum()
    if e>6 and tuple(c)!=(0,0,0):print('BRAK W PALECIE %02x%02x%02x'%tuple(c))
    return hx(hexy[k])
base=np.array([farba(c) for c in u])[iv.ravel()].reshape(H,W,3)
lit=sw[...,0]>.02; top=nz>.6; ny=GL[...,1]*2-1; ziem=typ<.25; akt=typ>.9; kwiat=(typ>.25)&(typ<.35)
bok=(nx>.45)&~top; rzuc=~lit&(top|~bok)&~gl; o=base.copy()
def daj(m,v): o[m]=v[m] if getattr(v,'ndim',1)==3 else v
daj(top&~ziem,mix(o,PAP,np.where(np.abs(typ-.4)<.02,.1,.34)[...,None])); daj(bok&~gl,mix(o*.86,fio,.16))
h1=((X+Y*2)%6<1.5);h3=((X+Y)%4==0);ciem=mix(base*.5,INK,.45)
mur=MIA&(np.abs(typ-.45)<.03)
daj(bok&~gl&h1&(typ>.35),mix(o,ciem,np.where(mur,.22,.75)[...,None]))
k=rzuc&~ziem&~kwiat;daj(k,mix(o*.84,fio,.14));daj(k&h3,mix(o,INK,.62))
dots=((X%4==0)&(Y%4==0))|(((X+2)%4==0)&((Y+2)%4==0))
daj(dots&~top&~bok&lit&~gl&(typ>.35)&~mur,mix(o,ciem,.34))
sc=np.abs(typ-.1)<.03;wo=np.abs(typ-.2)<.03;tr=typ<.05
pl=np.sin(X*.021+1)*np.sin(Y*.037+2)+.6*np.sin(X*.05+Y*.03)
if MIA:
    for x0,x1,y0,y1 in J['cienie']:            # cień wieżowca przy samej ścianie; dalej jest widno, żeby było dobrze widać postacie
        rzuc|=ziem&(typ<.14)&(wx>x0)&(wx<x1)&(wy>y0+(wx-x0)*2)&(wy<y1+(wx-x0)*2)
    import miasto;miasto.wzory(globals())
else:daj(dots&sc&lit&(pl>.25),B('piasekc'))
# światło z witraża: kolorowy raster na posadzce kaplicy
if 'kap' in J:
    cx,cy=J['kap'];okno=J['okno'];kw=dict(R=PAL['czer'],Y=PAL['zloto'],B=PAL['nieb'],P=PAL['niebj'],T=PAL['nieb'],O=PAL['czer'])
    q=(cy-wy)/1.05;uu=((wx+.32*q-cx)/.72);rr=len(okno)-1-np.floor(q/.72)
    wit=np.zeros((H,W),bool)
    for r,row in enumerate(okno):
        for i,ch in enumerate(row):
            if ch in kw:
                k=sc&(wz>.02)&(rr==r)&(np.floor(uu)==i)&(wy<cy-.6);wit|=k;daj(k,mix(o,hx(kw[ch]),.32));daj(k&((X+Y)%2==0)&(X%2==0),hx(kw[ch]))
# ---- krawędzie
B0=np.zeros((H,W),bool);gr=B0.copy();ci=B0.copy();sp=B0.copy();zie=B0.copy();jas=B0.copy();zk=B0.copy()
kk=(kol*np.array([1,3,7])).sum(-1)
for dy,dx in((1,0),(-1,0),(0,1),(0,-1)):
    f=lambda a:np.roll(a,(dy,dx),(0,1)); dz=f(z)-z; g=np.abs(f(gid)-gid)>.0004; n=np.abs(f(nr)-nr)>.00003; nrm=(np.abs(f(nx)-nx)+np.abs(f(nz)-nz))>.3
    ob=ziem&(f(typ)<.25);nm=f(kwiat.astype(int))>0
    gr|=((g&(dz>-.02)&~ob&~ziem)|((dz>1.3)&~ob&~ziem))&~kwiat&~(nm&(dz<(.15 if MIA else .02))); zk|=nm&g&(dz<.05)&(f(typ)<.35)&ziem
    ci|=~ziem&~kwiat&((n&(dz>-.02)&(np.abs(f(kk)-kk)>.02)&~g&(typ>.35))|(~g&(dz>.22)))
    sp|=~ziem&~(MIA&kwiat)&n&~g&(np.abs(f(kk)-kk)<=.02)&((dy,dx) in((1,0),(0,1)))
    zie|=ob&(np.abs(f(typ)-typ)>.05)&(typ<f(typ)+.01); jas|=top&nrm&~ziem&(dy<0)&~g
plyt=B0.copy()
for dy,dx in((1,0),(0,1)): plyt|=ziem&(np.roll(typ,(dy,dx),(0,1))<.25)&(np.abs(np.roll(nr,(dy,dx),(0,1))-nr)>.00003)
daj(plyt&sc,mix(base*.86,B(J['fuga']),.3) if MIA else mix(base*.8,B('piasekc'),.35));daj(plyt&tr,mix(o,B('drzewo3'),.38));daj(plyt&wo,mix(o,PAP,.35))
daj(jas&lit,PAP);daj(sp,mix(ciem,INK,.2))
cz=o.copy()                                     # ziemia bez cienia: podstawa dla cieni postaci
k=rzuc&ziem;daj(k,mix(o*.9,fio,.12));daj(k&h3,mix(o,INK,.42 if MIA else .66))
daj(ci,INK);daj(zie,INK)
for e in(gr,):e[:2]=e[-2:]=False;e[:,:2]=e[:,-2:]=False
grub=dil(gr,1);daj(grub,INK);daj(zk,INK);czarne=ci|zie|grub|zk
g=np.random.default_rng(3)
for _ in range(3900):
    x,y=int(g.integers(5,W-5)),int(g.integers(7,H-3))
    if not(tr[y-5:y+2,x-3:x+4].all() and not czarne[y-5:y+2,x-3:x+4].any()):continue
    for dx,hh in((-2,2),(0,4),(2,2)):
        for i in range(hh):o[y-i,x+dx]=B('drzewo3')
q=g.random((H,W));daj((q<.006)&~(MIA&kwiat),mix(o,B('krem'),.6));daj((q>.985)&(o.sum(-1)<200)&~(MIA&kwiat),B('cien'))
o=np.clip(np.round(o),0,255).astype(np.uint8)
im=Image.fromarray(o);im.save(D+'/plansza.png')
print('kolory',len(np.unique(o.astype(np.int32)@np.array([65536,256,1],np.int32))))
# wysokość w 1/16 klocka od -1; kontur należy do wyższego sąsiada
hz=np.clip(np.round((wz+1)*15.5),0,255).astype(np.uint8);hg=hz.copy()
for _ in range(2):
    for d in((1,0),(-1,0),(0,1),(0,-1)): hg=np.maximum(hg,np.roll(hg,d,(0,1)))
hz=np.where(grub&~gr,hg,hz)
fl=(ziem&~czarne).astype(np.uint8)+2*(rzuc&ziem)+4*(wo&~czarne)
np.savez(D+'/plansza.npz',o=o,hz=hz,fl=fl)
im.save(D+'/pod.png')
