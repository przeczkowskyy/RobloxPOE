# stary druk na klockach 3D: python druk3d.py przedrostek wynik.png
import sys,subprocess,numpy as np
from PIL import Image
import scena as S
pre,out=sys.argv[1:3]; H,W=360,640
def rd(n): return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f'{pre}_{n}.png','-f','rawvideo','-pix_fmt','rgb48le','-'],capture_output=True).stdout,'<u2').reshape(H,W,3)/65535
kol,sw,ID,TY,GL=[rd(n) for n in('kolor','swiatlo','id','typ','glow')]
z=ID[...,0]*120;nr=ID[...,1];gid=ID[...,2];nx=TY[...,0]*2-1;nz=TY[...,1]*2-1;typ=TY[...,2];gl=GL[...,0]>.5
hx=S.hx;sh=S.sh;dil=S.dil;INK=hx('2a1a3e');Y,X=np.mgrid[0:H,0:W]
# --- farby drukarskie ---
P=np.array([hx(c) for c in'f7e8c8 ef5a4c f7983c f9cd4c 2f9c98 b4dd9c 4f79b8 fffaf0 b9bdd6 f6a3b0 58b07c b8684a 5fb7c4 a98fd0'.split()])
u,iv=np.unique(np.round(kol.reshape(-1,3)*255).astype(int),axis=0,return_inverse=True);wg=np.array([.95,1.1,.8])
ST={'5fce86':'b4dd9c','7be39a':'b4dd9c','57c480':'a6d38f','70da92':'a6d38f','2a1b4d':'2a1a3e','f3d9a6':'f3dcaa','ecd9c4':'e9d8c0','f8ead8':'fbf0dc','d9cdea':'c3c3dc','e6dcf2':'d3d2e6','8574ac':'2a1a3e','a8603c':'b8684a','8a5a44':'b8684a','9b6750':'b8684a','6a4a9c':'4f79b8','3d4fb0':'4f79b8','fff1dc':'fffaf0','caa6ff':'cdb6ec','b58cf2':'a98fd0','ff8a5f':'ef7a4c','ffa677':'fbb36a','38bfa4':'3aa58f','5dd6b6':'6cc3a8','8cecf0':'9fdbe0','e8e0f0':'e6e2f2','f6ead2':'f7e8c8','e8742a':'d9602f'}
def farba(c):
    h='%02x%02x%02x'%tuple(c); 
    if h in ST:return hx(ST[h])
    return P[(((P-np.array(c,float))*wg)**2).sum(1).argmin()]
base=np.array([farba(c) for c in u])[iv.ravel()].reshape(H,W,3)
lit=sw[...,0]>.02; top=nz>.6; bok=(nx>.45)&~top        # bok = ścianka po prawej, zawsze w cieniu
ziem=typ<.25; akt=typ>.9; kwiat=(typ>.25)&(typ<.35); fx=(typ>.7)&(typ<.9)
ny=GL[...,1]*2-1;front=(nx-ny)*.7071;bok=np.where(akt,~top&((front<.6)|(nx>.98)),bok)   # postać: twarz zawsze jasna
rzuc=~lit&(top|(~bok))&~gl&~akt                               # cień rzucony
mix=S.mix; o=base.copy()
o[top&~ziem]=mix(o,hx('fffaf0'),.34)[top&~ziem]
fio=hx('5a3f8c')
o[bok&~gl]=mix(o*.86,fio,.16)[bok&~gl]
# --- kreskowanie: każda strona klocka ma swój kierunek ---
h1=((X+Y*2)%6<1.5); h2_=((X-Y)%4==0); h3=((X+Y)%4==0)
ciem=mix(base*.5,INK,.45)
k=bok&~gl&h1&(typ>.35)&~akt;o[k]=mix(o,ciem,.75)[k]
k=rzuc&~ziem&~kwiat;o[k]=mix(o*.84,fio,.14)[k];o[k&h3]=mix(o,INK,.62)[k&h3]
k=rzuc&ziem;o[k]=mix(o*.9,fio,.12)[k];o[k&h3]=mix(o,INK,.66)[k&h3]
# raster kropkowy na oświetlonych ścianach i na ścieżce
dots=((X%4==0)&(Y%4==0))|(((X+2)%4==0)&((Y+2)%4==0))
k=dots&~top&~bok&lit&~gl&(typ>.35)&~akt;o[k]=mix(o,ciem,.34)[k]
pl=np.sin(X*.021+1)*np.sin(Y*.037+2)+.6*np.sin(X*.05+Y*.03)
k=dots&(np.abs(typ-.1)<.03)&lit&(pl>.25);o[k]=hx('f7983c')
# --- krawędzie ---
N4=((1,0),(-1,0),(0,1),(0,-1));gr=np.zeros((H,W),bool);ci=gr.copy();sp=gr.copy();zie=gr.copy();jas=gr.copy();zew=gr.copy();zk=gr.copy()
kk=(kol*np.array([1,3,7])).sum(-1)
for dy,dx in N4:
    f=lambda q:np.roll(q,(dy,dx),(0,1)); dz=f(z)-z; g=np.abs(f(gid)-gid)>.0004; n=np.abs(f(nr)-nr)>.00006; nrm=(np.abs(f(nx)-nx)+np.abs(f(nz)-nz))>.3
    obaz=ziem&(f(typ)<.25)
    maly=akt|kwiat|fx;fm=akt&(kwiat|1==0);nm=f(maly.astype(int))>0
    gr|=((g&(dz>-.02)&~obaz&~ziem)|((dz>1.3)&~obaz&~ziem))&~maly&~(nm&(dz<.02))
    zew|=nm&g&(dz<.05)&(f(typ)>.35);zk|=nm&g&(dz<.05)&(f(typ)<.35)&ziem
    ci|=~ziem&~kwiat&n&(dz>-.02)&(np.abs(f(kk)-kk)>.02)&~g&(typ>.35)&(~akt|(dz>.3))
    ci|=~ziem&~kwiat&~g&(dz>(.9 if 0 else .22)+.35*akt)
    sp|=~ziem&n&~g&(np.abs(f(kk)-kk)<=.02)&((dy,dx) in((1,0),(0,1)))&~akt
    zie|=obaz&(np.abs(f(typ)-typ)>.05)&(typ<f(typ)+.01)
    jas|=top&nrm&~ziem&(dy<0)&~g
plyt=np.zeros((H,W),bool)
for dy,dx in((1,0),(0,1)): plyt|=ziem&(np.roll(typ,(dy,dx),(0,1))<.25)&(np.abs(np.roll(nr,(dy,dx),(0,1))-nr)>.00006)
sc=np.abs(typ-.1)<.03;wo=np.abs(typ-.2)<.03;tr=typ<.05
o[plyt&sc]=mix(base*.8,hx('b8684a'),.35)[plyt&sc];k=plyt&tr;o[k]=mix(o,hx('58b07c'),.38)[k];k=plyt&wo;o[k]=mix(o,hx('fffaf0'),.35)[k]
o[jas&lit&~fx]=hx('fffaf0');o[sp&~fx]=mix(ciem,INK,.2)[sp&~fx]
o[ci&~fx]=INK;o[zie]=INK
for e in(gr,):e[:2]=e[-2:]=False;e[:,:2]=e[:,-2:]=False
grub=dil(gr,1)&~akt;o[grub]=INK
# postacie: kreska idzie na zewnątrz, żeby nie zjadała rysunku
m=dil(zew,1)&~(akt&~zew);o[m]=INK;o[zk]=INK;grub|=m|zk
# trawa: nadrukowane kępki
g=np.random.default_rng(3)
for _ in range(420):
    x,y=int(g.integers(5,W-5)),int(g.integers(7,H-3))
    if not(tr[y-5:y+2,x-3:x+4].all() and not grub[y-5:y+2,x-3:x+4].any()):continue
    for dx,hh in((-2,2),(0,4),(2,2)):
        for i in range(hh):o[y-i,x+dx]=hx('2f9c98')
# --- interfejs z tej samej sceny testowej ---
ui=S.Scena()
for i in range(6):ui.put(S.serce(i<4),20+i*21,18,ui=1)
for i,(c,k) in enumerate((('ff5a5a','sword'),('ffb02e','star'),('3f9ff0','wind'),('3fbf68','pot'))):ui.put(S.guzik(c,k),257+i*42,334,ui=1)
uc=P[(((ui.col[:,:,None]-P[None,None])*wg)**2).sum(-1).argmin(-1)];uc[(np.abs(ui.col-hx('7a7396')).sum(-1)<2)]=hx('b9bdd6');uc[ui.tone==2]=mix(uc,hx('fffaf0'),.6)[ui.tone==2];uc[(ui.tone==0)&h3]=INK;uc[ui.ink>0]=INK;hal=dil(ui.ui,1)&~ui.ui;o[hal]=hx('fffaf0');o[ui.ui]=uc[ui.ui]
# papier i zużyta farba
q=g.random((H,W));k=(q<.007);o[k]=mix(o,hx('f7e8c8'),.6)[k];k=(q>.985)&(o.sum(-1)<200);o[k]=hx('5a4668')
S.zapisz(o,out);print('ok',out)
