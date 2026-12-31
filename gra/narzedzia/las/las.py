# Plansza lasu: blender -b --factory-startup -P las/las.py -- <folder warstw> <mapa>, np. mapa1 (plik las/mapa1.py: U = Uklad, BIOM = słownik)
# BIOM (wszystko opcjonalne): ziemia(g,x,y) -> (barwa, typ) dla klocka podłogi; spod(g,x,y) -> barwa ziemi pod drzewami; woda = [barwy]; drzewa = [(waga, funkcja(g,x,y,h))]; niskie = [...]; brzegwody(g,x,y);
#   drobne(g) = rzeczy na podłodze; wejscie(g,x,y); fuga = barwa spoin ścieżki; kreska = barwa trawek; rozstaw = odległość drzew; swiatla dodaje g.swiatlo(x,y,r)
import os,sys,importlib
sys.dont_write_bytecode=True; TU=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[TU,os.path.dirname(TU)]
from swiat import *
import swiat
from paleta import P as PAL
mapa=importlib.import_module(sys.argv[sys.argv.index('--')+2]); U=mapa.U; BIOM=getattr(mapa,'BIOM',{})
KOL,WIER=U.kol,U.wier; SX,SY=KOL*2,WIER*2; MG=12
MW,MH=(KOL+WIER)*60+60,(KOL+WIER)*36+184
random.seed(getattr(mapa,'ZIARNO',5)); R=random.random; los=random.choice
W_,H_=KOL*4+2*MG,WIER*4+2*MG
def blok(x,y): return int(math.floor(x+SX))+MG,int(math.floor(y+SY))+MG
zn=np.full((W_,H_),' ');pk=np.full((W_,H_),' ')
for j in range(WIER):
    for i in range(KOL):
        a,b=MG+i*4,MG+(WIER-1-j)*4; zn[a:a+4,b:b+4]=U.z[j][i]; pk[a:a+4,b:b+4]=U.p[j][i]
def rozmyj(m,n=3):
    m=m.astype(float)
    for _ in range(n):
        for os_ in(0,1): m=(np.roll(m,1,os_)+m+np.roll(m,-1,os_))/3
    return m
gx,gy=np.mgrid[0:W_,0:H_].astype(float); f_=[(R()*6.28,R()*6.28) for _ in range(6)]
SZUM=(np.sin(gx*.31+f_[0][0])*np.sin(gy*.27+f_[0][1])+np.sin(gx*.57+gy*.21+f_[1][0])*.7+np.sin(gy*.63-gx*.17+f_[2][0])*.6)/2.3
chod=zn!=' '; podl=(rozmyj(chod)+.14*SZUM>.5)&chod
wod=zn=='~'; woda=(rozmyj(wod)+.1*SZUM>.42)&(wod|(zn=='.'))&podl; klad=(zn=='=')
suche=podl&~woda
D=np.where(podl,0,99)                     # ile klocków do podłogi
for k in range(1,10): m=D<k; m=m|np.roll(m,1,0)|np.roll(m,-1,0)|np.roll(m,1,1)|np.roll(m,-1,1); D=np.where(m&(D>k),k,D)
# jak wysoka rzecz może tu stać, żeby nie zasłonić podłogi leżącej za nią
HM=np.full((W_,H_),30.)
for n in range(24,0,-1): m=np.roll(podl,(n,-n),(0,1)); HM=np.where(m,n*1.06+.75,HM)
HM=np.where(podl,0,HM)
class Pomoc:                              # to dostają funkcje biomu
    PAL=PAL; U=U; R=staticmethod(R); los=staticmethod(los)
    def __init__(s): s.sw=[]; s.zaj=[]
    def b(s,x,y,z,w,d,h,c,kind='plain'): box(x,y,z,w,d,h,PAL[c],kind)
    def obj(s,t=.5): obj(t)               # nowa rzecz: .5 = zwykła (koliduje, gdy stoi na ziemi), .3 = kwiatek (bez kolizji), 1. = do otwarcia
    def typ(s,t): typ(t)
    at=staticmethod(at)
    def kratka(s,i,j): return i*4+2-SX,SY-j*4-2          # środek kratki układu
    def miejsca(s,z): return [s.kratka(i,j) for i,j in U.gdzie(z)]
    def pole(s,l): q=[s.kratka(i,j) for j in range(WIER) for i in range(KOL) if U.p[j][i]==l]; return sum(a for a,_ in q)/len(q),sum(b for _,b in q)/len(q),len(q)
    def litera(s,x,y): a,b=blok(x,y); return pk[a,b] if 0<=a<W_ and 0<=b<H_ else ' '
    def podloga(s,x,y): a,b=blok(x,y); return bool(podl[a,b]) if 0<=a<W_ and 0<=b<H_ else False
    def wodaTu(s,x,y): a,b=blok(x,y); return bool(woda[a,b])
    def odScian(s,x,y,r):                 # czy w promieniu r jest sama sucha podłoga
        n=int(math.ceil(r)); return all(s.podloga(x+a,y+b) and not s.wodaTu(x+a,y+b) for a in range(-n,n+1) for b in range(-n,n+1) if a*a+b*b<=r*r+.5)
    def odSzlaku(s,x,y): return SZL(x,y)
    def szum(s,x,y): a,b=blok(x,y); return float(SZUM[a,b])
    def wolne(s,x,y,r,od=0.):             # wolne miejsce na rzecz o promieniu r: nie na znakach układu (wrogowie, skrzynie), nie na wodzie, nie na innych rzeczach
        if not s.odScian(x,y,r): return False
        return not any((x-a)**2+(y-b)**2<(r+q+od)**2 for a,b,q in s.zaj)
    def zajmij(s,x,y,r): s.zaj.append((x,y,r))
    def rozrzuc(s,ile,f,r=1.,od=2.,gdzie=None,prob=40):   # f(g,x,y) w losowych wolnych miejscach; gdzie(x,y) = dodatkowy warunek
        k=0
        for _ in range(ile*prob):
            if k>=ile: break
            x,y=(R()*2-1)*SX,(R()*2-1)*SY
            if s.litera(x,y)==' ' or gdzie and not gdzie(x,y) or not s.wolne(x,y,r,od): continue
            f(s,x,y); s.zajmij(x,y,r); k+=1
        return k
    def swiatlo(s,x,y,r,c='swiatlo'): s.sw.append([x,y,r,c])   # c = barwa blasku na ziemi
    # ---------- gotowe rzeczy ----------
    def drzewo(s,x,y,h=4,r=2.4,c=('drzewo1','drzewo2'),pien='pien'):
        obj(); x,y=round(x),round(y); s.b(x,y,0,1.5,1.5,.4,pien); s.b(x,y,0,1.1,1.1,h+1,pien); z=h
        for q,hh in((.72,1),(1,1),(1,1),(.8,1),(.45,.8)):
            w=max(1,round(r*2*q)); k=c[0] if q>.9 else c[1]
            s.b(x,y,z,w,max(1,w-2),hh,k); s.b(x,y,z,max(1,w-2),w,hh,k)
            if w>2: s.b(x,y,z,w-1,w-1,hh-.01,k)
            z+=hh
    def swierk(s,x,y,h=7,r=2.2,c=('drzewo7','drzewo8'),pien='pien'):
        obj(); x,y=round(x),round(y); s.b(x,y,0,.9,.9,1.6,pien); z=1.2; n=max(3,int((h-1)/1.3))
        for i in range(n):
            w=max(.9,2*r*(1-i/n)); s.b(x,y,z,w,w*.7,1.1,c[i%2]); s.b(x,y,z,w*.7,w,1.1,c[i%2]); z+=(h-1.2)/n
        s.b(x,y,z,.5,.5,.7,c[1])
    def krzak(s,x,y,k=1.,c=('drzewo5','drzewo6')):
        obj(); s.b(x,y,0,2*k,1.4*k,.8*k,c[0]); s.b(x,y,0,1.4*k,2*k,.8*k,c[0]); s.b(x,y,.8*k,1.2*k,1.2*k,.5*k,c[1])
    def kamien(s,x,y,k=1.,c=('skala','skalaj')):
        obj(); s.b(x,y,0,1.5*k,1.2*k,.8*k,c[0]); s.b(x+.35*k,y+.1*k,.8*k,.7*k,.8*k,.45*k,c[1]); s.b(x-.9*k,y-.5*k,0,.6*k,.6*k,.4*k,c[0])
    def pniak(s,x,y,k=1.):
        obj(); s.b(x,y,0,1.5*k,1.1*k,.8*k,'pien'); s.b(x,y,0,1.1*k,1.5*k,.8*k,'pien'); s.b(x,y,.8*k,1.*k,1.*k,.08,'kartonj'); s.b(x,y,.88*k,.45*k,.45*k,.05,'karton')
    def kloda(s,x,y,dl=4.,rot=0):
        obj()
        with at(x,y,0,rot): s.b(0,0,0,dl,1.,.9,'pien'); s.b(0,0,.15,dl,1.2,.6,'pien'); s.b(dl/2,0,.12,.1,.8,.66,'kartonj'); s.b(-dl*.2,0,.9,1.2,.8,.12,'mechj'); s.b(dl*.25,-.3,.9,.3,.3,.7,'pien')
    def paproc(s,x,y,k=1.,c='drzewo4'):
        obj(.3)
        for a in range(0,360,60):
            with at(x,y,0,a+R()*20): s.b(.5*k,0,.1,.9*k,.24*k,.14,c); s.b(.95*k,0,.24*k,.5*k,.2*k,.12,c)
        s.b(x,y,0,.3*k,.3*k,.5*k,c)
    def kwiat(s,x,y,c=None):
        obj(.3); c=c or los(['papier','zloto','roz','fioletj','niebj'])
        s.b(x,y,0,.1,.1,.4,'drzewo5'); s.b(x,y,.4,.42,.14,.14,c); s.b(x,y,.4,.14,.42,.14,c); s.b(x,y,.42,.15,.15,.17,'zloto' if c!='zloto' else 'papier')
    def grzyb(s,x,y,k=1.,c='czer',kropki='papier'):
        obj()
        with at(x,y,0,0,k):
            s.b(0,0,0,.7,.7,1.1,'krem'); s.b(0,0,1,2,2,.45,c); s.b(0,0,1.45,1.5,1.5,.35,c); s.b(0,0,1.8,.8,.8,.2,c)
            for a,q in((.6,-.6),(-.4,-.75),(.75,.3)): s.b(a,q,1.2,.42,.42,.3,kropki)
    def trzcina(s,x,y,k=1.):
        obj(.3)
        for _ in range(4): a,q,h=(R()-.5)*.9,(R()-.5)*.9,(1.1+R()*.9)*k; s.b(x+a,y+q,0,.12,.12,h,'mech'); s.b(x+a,y+q,h,.24,.24,.55,'buryp')
    def lilia(s,x,y,c='drzewo2',kw=None):
        obj(.3); s.b(x,y,-.45,.95,.95,.1,c)
        if kw: s.b(x+.15,y,-.35,.32,.32,.22,kw)
    def latarnia(s,x,y,r=4.):
        obj(); s.b(x,y,0,.8,.8,.3,'pien'); s.b(x,y,.3,.3,.3,2.3,'pien'); s.b(x,y,2.6,.9,.9,.15,'latarnia'); s.b(x,y,2.75,.66,.66,.7,'swiatlo','glow'); s.b(x,y,3.45,1,1,.22,'latarnia'); s.swiatlo(x,y,r)
    def plotek(s,x,y,dl=4.,rot=0):
        obj()
        with at(x,y,0,rot):
            for q in(-.5,0,.5): s.b(q*dl*.92,0,0,.35,.35,1.3,'pien')
            for z in(.45,.95): s.b(0,0,z,dl,.2,.22,'wieko')
    def drogowskaz(s,x,y,c='czer'):
        obj(); s.b(x,y,0,.45,.45,2.7,'pien'); s.b(x,y-.3,1.6,2.2,.25,.75,'wieko'); s.b(x-1.2,y-.3,1.75,.4,.25,.45,'wieko'); s.b(x,y-.46,1.85,.5,.06,.3,c)
g=Pomoc()
SZLP=[[g.kratka(i,j) for i,j in l] for l in U.szlak]
def odc(p,a,b): dx,dy=b[0]-a[0],b[1]-a[1]; q=max(0,min(1,((p[0]-a[0])*dx+(p[1]-a[1])*dy)/(dx*dx+dy*dy+1e-9))); return math.hypot(p[0]-a[0]-q*dx,p[1]-a[1]-q*dy)
def SZL(x,y): return min([odc((x,y),a,b) for l in SZLP for a,b in zip(l,l[1:])]+[99])+.7*math.sin(x*.55+y*.2)+.5*math.sin(y*.7-x*.3)
# ---------- ziemia ----------
def ziemia(g,x,y): return ('piasek',.1) if SZL(x,y)<1.7 else ('trawa' if (int(x+200)//2+int(y+200)//2)%2 else 'trawac',0.)
zie=BIOM.get('ziemia',ziemia); spod=BIOM.get('spod',lambda g,x,y:'trawac' if (int(x+200)//2+int(y+200)//2)%2 else 'drzewo2'); bw=BIOM.get('woda',['woda','woda','wodaj'])
for a in range(W_):
    for b in range(H_):
        if D[a,b]>8: continue
        x,y=a-MG-SX+.5,b-MG-SY+.5
        if woda[a,b]:
            typ(.2); box(x,y,-1,1,1,.55,PAL[los(bw)])
        elif podl[a,b]: c,t=zie(g,x,y); typ(t); box(x,y,-1,1,1,1,PAL[c])
        else: typ(0.); box(x,y,-1,1,1,1,PAL[spod(g,x,y)])
# kładki
for i,j in U.gdzie('='):
    x,y=g.kratka(i,j); pion=any(0<=j+q<WIER and U.z[j+q][i] in'.=' and (U.z[j][i-1] in'~ ' or U.z[j][i+1] in'~ ') for q in(-1,1)); obj(.12)
    for q in range(5):
        u=-1.6+q*.8
        if pion: box(x,y+u,-.12,4.1,.7,.2,PAL[los(['wieko','skrzynia','wieko'])])
        else: box(x+u,y,-.12,.7,4.1,.2,PAL[los(['wieko','skrzynia','wieko'])])
# brzeg wody
bwody=BIOM.get('brzegwody',lambda g,x,y:(obj(.3),box(x,y,0,.96,.96,.18+.14*(R()>.6),PAL[los(['skala','skalaj','drzewo4'])])) if R()<.55 else None)
for a in range(1,W_-1):
    for b in range(1,H_-1):
        if podl[a,b] and not woda[a,b] and not klad[a,b] and (woda[a+1,b] or woda[a-1,b] or woda[a,b+1] or woda[a,b-1]): bwody(g,a-MG-SX+.5,b-MG-SY+.5)
# ---------- miejsca zajęte przez grę ----------
for j in range(WIER):
    for i in range(KOL):
        z=U.z[j][i]
        if z not in' .~=': x,y=g.kratka(i,j); g.zajmij(x,y,3.4 if z in'SXMBG' else 2.6 if z in'NCHQkEADUZ*V' or z in'du' and U.zejscia else 1.7)
# ---------- ściana lasu ----------
def losuj(l):
    s=sum(w for w,_ in l)*R()
    for w,f in l:
        s-=w
        if s<=0: return f
    return l[-1][1]
DZ=BIOM.get('drzewa',[(3,lambda g,x,y,h:g.drzewo(x,y,min(h-4.8,los([2.5,3,3.5,4])),los([2,2.4,2.5]),los([('drzewo1','drzewo2'),('drzewo3','drzewo4'),('drzewo5','drzewo6')]))),(1,lambda g,x,y,h:g.swierk(x,y,min(h,los([7,8,9])),2.2))])
NI=BIOM.get('niskie',[(4,lambda g,x,y,h:g.krzak(x,y,min(h/1.4,los([.9,1.1,1.2])),los([('drzewo5','drzewo6'),('drzewo3','drzewo4')]))),(1.4,lambda g,x,y,h:g.kamien(x,y,min(h/1.3,los([.8,1,1.2]))))])
ROZ=BIOM.get('rozstaw',3.6); PROG=BIOM.get('prog',7.4)   # PROG = od jakiej dopuszczalnej wysokości stoi drzewo
post={}
def blisko(x,y,r):
    a,b=int(x//4),int(y//4); return any((x-u)**2+(y-v)**2<(r+q)**2 for i in(-1,0,1) for j in(-1,0,1) for u,v,q in post.get((a+i,b+j),()))
def postaw(x,y,r): post.setdefault((int(x//4),int(y//4)),[]).append((x,y,r))
kand=[(a,b) for a in range(2,W_-2) for b in range(2,H_-2) if 1<=D[a,b]<=7]; random.shuffle(kand); ile=[0,0]
for a,b in kand:                          # najpierw drzewa, tam gdzie nic nie zasłonią
    if D[a,b]<2: continue
    x,y=a-MG-SX+.5,b-MG-SY+.5; h=HM[max(0,a-2):a+3,max(0,b-2):b+3]; h=h[h>0]; h=float(h.min()) if len(h) else 0
    if h<PROG or blisko(x,y,ROZ/2): continue
    losuj(DZ)(g,x,y,h); postaw(x,y,ROZ/2); ile[0]+=1
kand.sort(key=lambda q:D[q])
for a,b in kand:                          # potem niskie rzeczy: przy samej podłodze gęsto, dalej rzadziej
    d=D[a,b]; x,y=a-MG-SX+.5,b-MG-SY+.5; h=float(HM[a,b])
    if d>4 and R()<.5 or blisko(x,y,.72 if d<3 else 1.): continue
    losuj(NI)(g,x+(R()-.5)*.3,y+(R()-.5)*.3,min(2.2,max(.7,h))); postaw(x,y,.72 if d<3 else 1.); ile[1]+=1
# ---------- wejście i drobiazgi ----------
def wejscie(g,x,y):                       # dwa pochylone drzewka i lampki nad ścieżką do bazy
    obj()
    for q in(-1,1):
        for i in range(6): g.b(x+q*(3.2-i*i*.045),y+1.2,i*.95,.8,.8,1.,'pien')
        g.b(x+q*2.2,y+1.2,5.2,2.4,1.6,.9,'drzewo1'); g.b(x+q*1.4,y+1.2,5.9,1.8,1.3,.7,'drzewo2')
    g.b(x,y+1.2,5.6,2.6,.5,.5,'pien')
    for q in(-1.6,-.5,.6,1.7): g.b(x+q,y+1.1,4.7,.1,.1,.8,'tusz'); g.b(x+q,y+1.1,4.3,.42,.42,.5,'swiatlo','glow')
    g.swiatlo(x,y,4.5)
for x,y in g.miejsca('S'): BIOM.get('wejscie',wejscie)(g,x,y)
if 'drobne' in BIOM: BIOM['drobne'](g)
else:
    g.rozrzuc(40,lambda g,x,y:g.kamien(x,y,los([.6,.8,1.])),1.2,4); g.rozrzuc(26,lambda g,x,y:g.krzak(x,y,.9),1.2,5); g.rozrzuc(260,lambda g,x,y:g.kwiat(x,y),.4,.5)
# ---------- kolizje ----------
kolizje()
for j in range(N):
    for i in range(N):
        a,b=blok((i+.5)/2-85,(j+.5)/2-85)
        if not(0<=a<W_ and 0<=b<H_) or not podl[a,b]: B[j,i]=2
        elif woda[a,b] and not klad[a,b]: B[j,i]=max(B[j,i],1)
        elif klad[a,b]: B[j,i]=0
def zalej():
    x,y=g.miejsca('S')[0]; q=(int((x+.8+85)*2),int((y-.6+85)*2)); o=np.zeros((N,N),bool)
    if B[q[1],q[0]]: print('UWAGA start kotka jest w przeszkodzie'); return o
    k=[q]; o[q[1],q[0]]=True
    if U.zejscia:                         # do podziemi wchodzi się dziurą, więc zalewanie zaczyna też od wyjść z nich
        for x,y in g.miejsca('U')+g.miejsca('u'): u=(int((x+85)*2),int((y-1.6+85)*2)); o[u[1],u[0]]=True; k.append(u)
    for i,j in k:
        for u,v in((i+1,j),(i-1,j),(i,j+1),(i,j-1)):
            if 0<=u<N and 0<=v<N and not o[v,u] and B[v,u]==0: o[v,u]=True; k.append((u,v))
    return o
o=zalej()
for j in range(WIER):
    for i in range(KOL):
        if U.z[j][i] in' ~': continue
        x,y=g.kratka(i,j); m=o[int((y-1.5+85)*2):int((y+1.5+85)*2),int((x-1.5+85)*2):int((x+1.5+85)*2)]
        if not m.any(): print('UWAGA nie da się wejść na kratkę',i,j,U.z[j][i])
if not os.environ.get('WARSTWY') or 'kolor' in os.environ['WARSTWY']:
    # numer polany dla każdego klocka świata, także dla drzew obok (najbliższa polana)
    nrp=np.array([[('abcdefghijklmnopqrstuvwxyzABCDEFGHIJ'.find(c)+1) for c in r] for r in pk],np.int16); nrp=np.where(podl|(zn!=' '),nrp,0)
    for _ in range(10):
        for d in((1,0),(-1,0),(0,1),(0,-1)): q=np.roll(nrp,d,(0,1)); nrp=np.where(nrp==0,q,nrp)
    np.savez(OUT+'/pok.npz',nr=nrp,mg=MG,sx=SX,sy=SY)
print('drzewa',ile[0],'niskie',ile[1],'klocki',len(KL))
renderuj(MW,MH,zs=18,las=1,swiatla=g.sw,szlakc=BIOM.get('fuga','piasekc'),trawk=BIOM.get('kreska','drzewo3'),swiatlaz=[],widok=list(getattr(mapa,'WIDOK',(KOL//2,WIER//2))),kratki=[KOL,WIER])
