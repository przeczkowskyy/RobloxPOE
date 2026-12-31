# Zaułek między wieżowcami, miejsce startu: blender -b --factory-startup -P zaulek.py -- <folder na warstwy>
# Współrzędne w tym pliku liczą się od środka podwórka; całość jest przesunięta o PX,PY, żeby nad podwórkiem zmieściły się ściany.
import os,sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from swiat import *
from paleta import P as PAL
MW,MH=1920,1360; PX,PY=6,-6
random.seed(5); R=random.random; los=random.choice
M[0]=Matrix.Translation((PX,PY,0))
def b(x,y,z,w,d,h,c,kind='plain'): box(x,y,z,w,d,h,PAL[c],kind)
XL,XA,XR=-17,7,15                      # ściana lewego domu, narożnik tylnego domu, prawa granica
YF,YB,YS=-12,11,23                     # przednia granica, ściana tylnego domu, początek chodnika
XE,YN=23.6,-1.95                       # wnęka Dziadka Moga w prawym domu: od XR do XE, od YF do YN
JZ0,JZ1,YD=26,35,38                    # jezdnia i domy po drugiej stronie ulicy
MUR=.45                                # typ ściany domu: delikatniejsze kreskowanie i cegły
# ---------- ziemia ----------
typ(.1)
def plyty(x0,x1,y0,y1,w,d,kol,z=-1,h=1.):   # płyty układane na mijankę
    j=0; y=y0
    while y<y1-.01:
        x=x0-(w/2 if j%2 else 0)
        while x<x1-.01:
            a,c=max(x,x0),min(x+w,x1); e=min(y+d,y1); b((a+c)/2,(y+e)/2,z,c-a,e-y,h,los(kol)); x+=w
        y+=d; j+=1
plyty(XL,XR,YF,YB,3,2,['bruk','bruk','bruk','brukc','brukj'])
plyty(XA,XR,YB,YS,3,2,['bruk','bruk','bruk','brukc','brukj'])
q=random.getstate(); plyty(XR,XE,YF,YN,3,2,['bruk','bruk','bruk','brukc','brukj']); random.setstate(q)   # losy reszty planszy zostają takie same
plyty(-40,60,YS,JZ0-.4,2,1.3,['chodnik','chodnik','chodnikc'],h=1.12)
plyty(-40,60,JZ1+.4,YD,2,1.3,['chodnik','chodnik','chodnikc'],h=1.12)
typ(.12)
b(10,(JZ0+JZ1)/2,-1,100,JZ1-JZ0,.86,'asfalt')
for q in(JZ0+.35,JZ1-.35): b(10,q,-.14,100,.14,.02,'krem')
for i in range(-10,14): b(i*4+1,(JZ0+JZ1)/2,-.14,2.2,.24,.02,'krem')
for i in range(6): b(11,JZ0+1.1+i*1.36,-.13,5.2,.72,.02,'papier')          # przejście dla pieszych na wprost zaułka
obj()
for q in(JZ0-.2,JZ1+.2): b(10,q,-.4,100,.4,.6,'gzyms')
# kałuże i studzienka
obj(.2)
def kaluza(x,y,ks):
    for dx,dy,w,d in ks: b(x+dx,y+dy,-.5,w,d,.51,los(['kaluza','kaluza','kaluzaj']))
kaluza(-6.5,-8.4,((0,0,3,1),(.5,.75,2,.5),(-.3,-.75,1.6,.5),(1.75,-.25,.5,.5)))
kaluza(10.5,7.5,((0,0,2.4,1),(-.2,.75,1.4,.5),(.6,-.7,1.2,.4)))
kaluza(-1.4,2.6,((0,0,1.6,.6),(.3,.5,.8,.4)))
typ(.1)
for w,d in((2.,1.2),(1.2,2.),(1.7,1.7)): b(9.2,-7.6,.0,w,d,.05,'betonc')
for i in range(3): b(9.2,-8.1+i*.5,.05,1.1,.18,.02,'latarnia')
for i in range(5): b(-3.6+i*.4,9.9,.0,.2,1.1,.04,'latarnia')
# ---------- domy ----------
class Sciana:                          # os x: ściana patrzy na -y; os y: ściana patrzy na +x; g = ile wystaje, od = odsunięcie od muru
    def __init__(s,os,pl): s.os,s.pl=os,pl
    def p(s,u,z,w,h,g,c,kind='plain',od=0.):
        if s.os=='x': b(u,s.pl-od-g/2,z,w,g,h,c,kind)
        else: b(s.pl+od+g/2,u,z,g,w,h,c,kind)
def okno(S,u,z,w=2.6,h=3.1,rama='gzyms',jas=None,zas=None,podz=True):
    jas=R()<.17 if jas is None else jas
    S.p(u,z,w,h,.05,'swiatlo' if jas else 'szyba','glow' if jas else 'plain')
    zas=los([None,None,None,'krem','krem','roz','szaryj']) if zas is None else zas
    if zas:
        if R()<.5: S.p(u,z+h*.55,w,h*.45,.09,zas)
        else:
            for q in(-1,1): S.p(u+q*w*.37,z,w*.26,h,.09,zas)
    for q in(-1,1): S.p(u+q*(w/2+.11),z-.05,.24,h+.3,.2,rama)
    S.p(u,z+h-.02,w+.46,.27,.24,rama)
    if podz: S.p(u,z,.13,h,.13,rama); S.p(u,z+h*.55,w,.13,.13,rama)
    S.p(u,z-.36,w+.9,.33,.46,rama)
def klima(S,u,z):
    S.p(u,z,1.7,1.2,.95,'beton'); S.p(u-.2,z+.18,.95,.84,.05,'latarnia',od=.95); S.p(u-.2,z+.4,.95,.1,.05,'stal',od=1.); S.p(u-.2,z+.7,.95,.1,.05,'stal',od=1.); S.p(u,z-.2,1.3,.2,.7,'latarnia')
def rura(S,u,z0,z1,c='skala'):
    S.p(u,z0,.34,z1-z0,.36,c); z=z0+.4
    while z<z1: S.p(u,z,.52,.2,.44,'latarnia'); z+=3.6
def kinkiet(S,u,z):
    S.p(u,z+.55,.3,.2,.9,'latarnia'); S.p(u,z+.3,.8,.3,.8,'latarnia',od=.5); S.p(u,z,.5,.32,.5,'swiatlo','glow',od=.65)
H=44
def dom(x0,x1,y0,y1,c): b((x0+x1)/2,(y0+y1)/2,0,x1-x0,y1-y0,H,c)
def pietra(S,us,z0,dz,n,jas=None,rama='gzyms',w=2.6,h=3.1):
    for k in range(n):
        for u in us:
            okno(S,u,z0+k*dz,w,h,rama,jas)
cien(False)
# tylny dom: cegła
obj(MUR); dom(XL,XA,YB,YS,'cegla'); A=Sciana('x',YB); AB=Sciana('y',XA)
b((XL+XA)/2,YB-.1,0,XA-XL+.4,.3,1.3,'betonc'); b(XA+.1,(YB+YS)/2,0,.3,YS-YB+.2,1.3,'betonc')
for z in(9.2,30.): b((XL+XA)/2,YB-.15,z,XA-XL+.6,.4,.5,'gzyms'); b(XA+.15,(YB+YS)/2,z,.4,YS-YB+.3,.5,'gzyms')
cien('mur')
pietra(A,(-14.2,-9.6,-5.),10.8,5.2,6); pietra(A,(4.9,),10.8,5.2,6)
for z in(3.9,): okno(A,-14.2,z,2.6,3.2,jas=False,zas='krem'); okno(A,-9.4,z,2.6,3.2,jas=True)
cien(False); pietra(AB,(13.4,17.2,21),10.8,5.2,6); okno(AB,14,4,2.4,3); okno(AB,20.6,4,2.4,3,jas=True); rura(AB,11.7,0,H); cien('mur')
# tylne drzwi z lampką i schodkiem
A.p(-1.6,0,2.9,4.6,.3,'betonc'); A.p(-1.6,.3,2.2,4,.1,'tynkc',od=.3); A.p(-1.6,2.6,1.2,1.1,.08,'szyba',od=.4); A.p(-.85,1.9,.22,.5,.2,'zloto',od=.4); kinkiet(A,-1.6,5.4)
klima(A,-5.4,6.9); rura(A,1.1,0,H)
# lewy dom: jasny tynk, w cieniu; jego przednia ściana wychodzi na lewy skraj obrazu
cien(False)
obj(MUR); dom(-62,XL,YF,YS+20,'tynk'); L=Sciana('y',XL); LF=Sciana('x',YF)
b(XL+.1,(YF+YB)/2,0,.3,YB-YF,1.3,'betonc'); b((-62+XL)/2,YF-.1,0,XL+62,.3,1.3,'betonc')
for z in(9.2,30.): b(XL+.15,(YF+YB)/2,z,.4,YB-YF,.5,'gzyms'); b((-62+XL)/2,YF-.15,z,XL+62.4,.4,.5,'gzyms')
pietra(L,(-8.6,-3.8,1.,5.8),10.8,5.2,6,w=2.4); okno(L,-9.,4,2.2,3.1); okno(L,1.6,4.6,2.2,3.1); okno(L,7.,4,2.2,3.1,jas=True); rura(L,9.7,0,H); klima(L,-6.2,9.8); cien('mur')
pietra(LF,[-19.8-4.7*i for i in range(9)],5.6,5.2,1); pietra(LF,[-19.8-4.7*i for i in range(9)],10.8,5.2,6)
rura(LF,-17.6,0,H); klima(LF,-24.5,15.); klima(LF,-38.6,9.9)
# domy po drugiej stronie ulicy, na dole sklepy
def witryna(S,u,c,pasy,w=4.6):
    S.p(u,.9,w,3.1,.08,'szyba'); S.p(u,.9,.16,3.1,.2,c); S.p(u,.55,w+.5,.4,.4,c)
    for q in(-1,1): S.p(u+q*(w/2+.12),.6,.3,3.6,.26,c)
    S.p(u,4.,w+.6,.35,.3,c); n=int(w/.8)
    for i in range(n): S.p(u-(n-1)*.4+i*.8,4.4,.8,.36,1.5,pasy[i%2]); S.p(u-(n-1)*.4+i*.8,4.05,.8,.36,.3,pasy[i%2],od=1.3)
def drzwi(S,u,c):
    S.p(u,0,2.5,4.1,.2,'gzyms'); S.p(u,.1,1.9,3.7,.1,c,od=.2); S.p(u,1.9,1.3,1.5,.06,'szyba',od=.3); S.p(u+.65,1.5,.2,.4,.15,'zloto',od=.3)
for x0,x1,c,gz,dr,p1 in((-30,-1,'beton','gzyms','kosz','nieb'),(-1,16,'cegla','gzyms','tynkc','czerc'),(16,32,'tynk','gzyms','skora','kamizelka'),(32,46,'beton','ceglac','latarnia','czerc'),(46,70,'cegla','gzyms','kosz','nieb')):
    cien(False); obj(MUR); dom(x0,x1,YD,YD+14,c); D=Sciana('x',YD)
    b((x0+x1)/2,YD-.15,5.6,x1-x0,.4,.5,gz); b((x0+x1)/2,YD-.1,0,x1-x0,.3,.7,'betonc'); cien('mur')
    n=int((x1-x0)//4.8); od=(x1-x0)/n; us=[x0+od*(i+.5) for i in range(n)]
    pietra(D,us,7.4,5.2,7)
    witryna(D,x0+4.1,gz,(p1,'krem')); drzwi(D,x0+8.6,dr); witryna(D,x0+12.6,gz,(p1,'krem'),3.8 if x1-x0<15 else 4.6)
# ---------- przecięty dom z przodu: niskie ściany i ciemne pokoje, żeby było widać podwórko ----------
typ(.15); b(-12,YF-30,-1,160,60,1,'mrok'); b(XR+30,(YN+YS)/2,-1,60,YS-YN,1,'mrok'); b((XE+75)/2,(YF+YN)/2,-1,75-XE,YN-YF,1,'mrok')
cien(False); HP=1.15; MROK=.4
def sc_x(x0,x1,y,drz=()):               # drz: gdzie w ścianie są drzwi
    k=x0
    for q in(*sorted(drz),None):
        e=x1 if q is None else q-1.3
        if e>k: b((k+e)/2,y,0,e-k,.9,HP,'mrokj')
        if q is not None: k=q+1.3
def sc_y(x,y0,y1,drz=()):
    k=y0
    for q in(*sorted(drz),None):
        e=y1 if q is None else q-1.3
        if e>k: b(x,(k+e)/2,0,.9,e-k,HP,'mrokj')
        if q is not None: k=q+1.3
obj(MROK)
sc_x(-62,27.5,YF-.45); sc_y(XR+.45,YN,YS); sc_x(XR+.9,62,YS-.45); sc_y(XE+.45,YF,YN)
K1,K2=-25.5,-30.5                       # korytarz lewego domu
sc_x(-62,XR+.9,K1,(-50,-36,-27,-10,-1,9)); sc_x(-62,28,K2,(-44,-24,-15,4,20))
for x in(-43,-31,-18,-5,4.5): sc_y(x,K1,YF-.9)
for x in(-35,-12,12): sc_y(x,-60,K2)
G1,G2=27.5,32.5                         # korytarz prawego domu
sc_y(XR+.45,K1,YF-.9); sc_y(G1,-30,YS-.9,(16,4,-7,-19)); sc_y(G2,-30,YS-.9,(11,-4,-14))
for y in(10.5,-1.5): sc_x(XR+.9,G1,y)
for y in(4,-10): sc_x(G2,62,y)
# dalsze pokoje na samym dole obrazu
sc_x(28,75,K2,(38,52)); sc_x(G2,75,-21,(44,)); sc_y(50,-21,-10); sc_y(28,-60,K2,(-38,)); sc_y(45,-60,K2); sc_x(-13,75,-46,(-2,20,36))
def lozko(x,y,r=0):
    obj(MROK)
    with at(x,y,0,r): b(0,0,0,3.,4.4,.55,'mrokj'); b(0,2.3,0,3.2,.3,1.1,'mrokj'); b(0,1.5,.55,2.4,.9,.2,'mrokj'); b(0,-.6,.55,3.05,3.,.08,'mrok')
def stol(x,y,r=0):
    obj(MROK)
    with at(x,y,0,r):
        b(0,0,0,2.8,1.8,.8,'mrokj')
        for i,j in((-.7,-1.6),(.7,-1.6),(-.7,1.6),(.7,1.6)): b(i,j,0,.8,.8,.5,'mrokj')
def sofa(x,y,r=0):
    obj(MROK)
    with at(x,y,0,r): b(0,0,0,4.2,1.7,.5,'mrokj'); b(0,.8,0,4.2,.45,1.05,'mrokj'); b(-2.,0,0,.4,1.9,.8,'mrokj'); b(2.,0,0,.4,1.9,.8,'mrokj')
def szafa(x,y,w,d): obj(MROK); b(x,y,0,w,d,1.1,'mrokj')
def dywan(x,y,w,d): typ(.15); b(x,y,0,w,d,.03,'mrokc'); b(x,y,.03,w-.8,d-.8,.02,'mrok')
for x,y,r in((-52,-16.2,0),(-26.4,-16.2,0),(23.4,1.6,-90),(40,-1.6,0),(-22,-36,0),(39,-34.6,0),(3.6,-50,0),(56.4,-14,0)): lozko(x,y,r)
for x,y,r in((-37,-19,0),(-8.8,-19.4,0),(21.5,16,90),(20.4,-36,0),(45,12,0),(41,-26,90),(5,-40,90)): stol(x,y,r)
for x,y,r in((-13.4,-14.8,0),(9.6,-14.8,0),(-48,-34.4,0),(0,-34.2,0),(38,-13.5,0),(22,-48.4,0),(20,-18.6,0)): sofa(x,y,r)
for q in((-41.2,-14.2,2.8,1.3),(-22.4,-14.2,2.6,1.3),(-29.6,-23.4,1.3,2.6),(1,-14.1,6,1.2),(3.2,-20.5,1.3,3.),(17.,8,1.2,3.6),(26,20.6,2.,1.6),(34,-28,1.4,4),(-59,-14.2,3,1.3),(36,20.6,5,1.3),(12.6,-23.6,3,1.3),(25.8,-6.4,1.2,3.4),(21,-32.2,3,1.3),(32,-40,1.3,3.4),(46.6,-26.6,3.4,1.3),(16.6,-43,1.3,3.)): szafa(*q)
for q in((-13.4,-18.4,5.4,3.6),(9.6,-18.6,5.4,3.8),(-52,-20.6,4.4,3.),(39,-17,5,3),(20.4,-22.4,5.2,3.4),(36.4,-38,4.4,3.4),(22,-52,5,3)): dywan(*q)
cien(True)
# ---------- rzeczy na podwórku ----------
def smietnik(x,y):
    obj()
    with at(x,y):
        b(0,0,.3,2.3,4.8,1.6,'kosz'); b(0,0,1.75,2.5,5.,.25,'koszc')
        for i in range(-2,3): b(1.18,i*1.,.4,.12,.22,1.3,'koszc')
        for i in(-1,0,1): b(i*.8,-2.44,.4,.2,.1,1.3,'koszc')
        for i,j in((-1,-1),(1,-1),(-1,1),(1,1)): b(i*.8,j*1.9,0,.4,.5,.35,'latarnia')
        b(1.25,0,1.2,.25,1.4,.25,'stal'); b(0,1.25,2.,2.5,2.4,.22,'koszc'); b(.9,1.25,2.2,.2,1.,.16,'stal')       # jedna klapa zamknięta
        b(-1.05,-1.25,2.,.22,2.4,2.1,'koszc')                                                                       # druga oparta o ścianę
        b(.1,-1.6,1.9,1.2,1.1,.7,'latarnia'); b(.1,-1.6,2.6,.5,.5,.22,'latarnia'); b(.3,-.6,1.9,.9,.8,.5,'karton')
def worek(x,y,k=1.):
    obj()
    with at(x,y,0,0,k): b(0,0,0,1.5,1.3,.8,'latarnia'); b(0,0,.8,1.1,1.,.35,'latarnia'); b(0,0,1.15,.45,.45,.3,'mrokj')
def pudlo(x,y,z,w,d,h,rot=0,otw=False):
    if z==0: obj()
    with at(x,y,z,rot):
        b(0,0,0,w,d,h,'karton'); b(0,-d/2-.02,0,.36,.05,h,'kartonj'); b(0,0,h,.36,d,.03,'kartonj'); b(w/2+.02,0,h*.4,.05,d*.4,h*.24,'kartonc')
        if otw:
            for q in(-1,1): b(q*(w/2+.25),0,h-.12,.5,d*.94,.1,'kartonj')
def skrzynia(x,y,z,k=1.5):
    if z==0: obj()
    with at(x,y,z,0,k/1.5):
        b(0,0,0,1.5,1.5,1.5,'skrzynia')
        for q in(0,1.24): b(0,0,q,1.62,1.62,.26,'wieko')
        for i,j in((-1,-1),(1,-1),(1,1)): b(i*.7,j*.7,.2,.26,.26,1.1,'wieko')
def beczka(x,y,c='tynkc'):
    obj()
    for w,d in((1.5,.8),(.8,1.5),(1.24,1.24)): b(x,y,0,w,d,1.9,c)
    for z in(.35,1.35):
        for w,d in((1.62,.88),(.88,1.62),(1.34,1.34)): b(x,y,z,w,d,.18,'latarnia')
def opona(x,y,z=0):
    if z==0: obj()
    for w,d in((1.7,.9),(.9,1.7),(1.4,1.4)): b(x,y,z,w,d,.5,'latarnia')
    b(x,y,z+.5,.7,.7,.02,'tusz')
def doniczka(x,y,k=1.):
    obj()
    with at(x,y,0,0,k):
        b(0,0,0,1.1,1.1,.8,'ceglac'); b(0,0,.75,1.3,1.3,.25,'ceglac')
        for dx,dy,z,w,c in((0,0,1.,1.3,'drzewo6'),(.35,-.3,1.35,.8,'drzewo5'),(-.35,.2,1.5,.9,'drzewo3'),(.05,0,2.,.7,'drzewo5')): b(dx,dy,z,w,w,.55,c)
def latarnia(x,y,rx=0,ry=0):           # rx,ry: w którą stronę zwisa klosz
    obj(); b(x,y,0,.9,.9,.4,'latarnia'); b(x,y,.4,.34,.34,6.4,'latarnia'); b(x+rx*.7,y+ry*.7,6.6,.3+abs(rx)*1.5,.3+abs(ry)*1.5,.24,'latarnia')
    b(x+rx*1.4,y+ry*1.4,6.3,1.,1.,.32,'latarnia'); b(x+rx*1.4,y+ry*1.4,5.75,.66,.66,.55,'swiatlo','glow')
def drzewko(x,y,h=2.6,r=1.7):
    obj(); b(x,y,.1,1.9,1.9,.22,'gzyms'); b(x,y,.2,.5,.5,h+.6,'pien'); z=h
    for q,hh,c in((.75,.9,'drzewo6'),(1,.9,'drzewo5'),(.95,.9,'drzewo5'),(.65,.8,'drzewo3')):
        w=2*r*q; b(x,y,z,w,w*.7,hh,c); b(x,y,z,w*.7,w,hh,c); z+=hh
def kepka(x,y):                        # trawa w szczelinie
    obj(.3)
    for dx,dy,h in((0,0,.5),(.16,.1,.34),(-.15,.08,.4),(.05,-.14,.3)): b(x+dx,y+dy,0,.1,.1,h,'drzewo5')
# kąt kotka wzdłuż lewej ściany, od rogu: kosz, rozłożony na ziemi karton z miską, karton ze skrytką
def rozlozony(x,y,r):                  # pudełko rozcięte na płasko: środek i cztery klapy, między nimi zagięcia
    obj()
    with at(x,y,0,r):
        b(0,0,0,2.2,2.3,.08,'karton')
        for q in(-1,1):
            b(q*1.52,0,0,.84,2.1+.1*q,.07,'kartonj'); b(0,q*1.6,0,2.-.1*q,.9,.07,'kartonj'); b(q*1.1,0,.08,.07,2.3,.01,'kartonc'); b(0,q*1.15,.08,2.2,.07,.01,'kartonc')
        b(.1,0,.08,.3,2.2,.01,'kartonj')
def miska(x,y):
    obj()
    for w,d in((1.1,.62),(.62,1.1),(.92,.92)): b(x,y,.08,w,d,.3,'nieb')
    for w,d in((1.1,.62),(.62,1.1),(.92,.92)): b(x,y,.38,w,d,.06,'niebj')
    for w,d in((.8,.42),(.42,.8),(.64,.64)): b(x,y,.42,w,d,.03,'papier')
def karton(x,y,w,d,h):                 # skrytka: szerszy bok z łapką patrzy na podwórko, wieko rysuje gra dopiero przy otwieraniu
    obj()
    with at(x,y):
        b(0,0,0,w,d,h,'karton'); b(0,0,h,.3,d,.03,'kartonj'); b(0,-d/2-.02,h-.36,.3,.05,.36,'kartonj')
        for q in(-1,1): b(0,q*(d/2+.02),h*.36,.6,.05,.24,'kartonc')
    obj(.3); cien(False)               # namalowana łapka
    with at(x+w/2,y):
        for u,z,a,c in((0,.26,.8,.38),(0,.62,.48,.12),(-.56,.6,.22,.27),(-.21,.85,.24,.28),(.21,.85,.24,.28),(.56,.6,.22,.27)): b(0,u,z,.006,a,c,'tusz')
    cien(True)
smietnik(XL+1.75,-8.6); rozlozony(-14.1,-3.2,4); miska(-13.5,-1.9); karton(-15.5,1.2,1.7,2.6,1.35)
worek(-15.6,6.); worek(-14.4,5.7,.8)
pudlo(-15.7,8.9,0,2.2,1.9,1.5); pudlo(-15.5,8.9,1.5,1.5,1.4,1.1,8); pudlo(-13.3,9.9,0,1.7,1.3,1.2,-5)
skrzynia(5.4,9.6,0); opona(-10.6,9.7); opona(-10.6,9.7,.5); beczka(-13.1,8.); doniczka(-.1,10.1,.8)
beczka(6.2,-10.9,'ceglac'); beczka(4.4,-11.); worek(8.1,12.8,.8); doniczka(13.9,20.4); doniczka(8.2,21.2,.9)
pudlo(14,1.2,0,1.5,1.7,1.); pudlo(14,1.2,1.,1.1,1.2,.8,12)
for x,y in((-9,-11.3),(-3.2,-11.2),(1.6,-11.4),(7.8,15.6),(14.3,13.7),(-7.6,10.6),(14.3,-1.2),(-12.2,-11.3),(7.7,18.6)): kepka(x,y)
LIT=dict(G='###|#..|#.#|#.#|###',O='###|#.#|#.#|#.#|###',T='###|.#.|.#.|.#.|.#.',A='.#.|#.#|###|#.#|#.#',D='##.|#.#|#.#|#.#|##.',V='#.#|#.#|#.#|#.#|.#.',E='###|#..|##.|#..|###',N='#.#|###|###|#.#|#.#',U='#.#|#.#|#.#|#.#|###',R='##.|#.#|##.|#.#|#.#',S='###|#..|###|..#|###',H='#.#|#.#|###|#.#|#.#',P='###|#.#|###|#..|#..',I='###|.#.|.#.|.#.|###')
def napis(t,x,y,z,k,kol='papier',kind='glow',g=.1):   # litery z klocków na ścianie patrzącej na -y
    n=len(t)*4-1
    for i,ch in enumerate(t):
        if ch!=' ':
            for r,row in enumerate(LIT[ch].split('|')):
                for q,c in enumerate(row):
                    if c=='#': b(x+(i*4+q-n/2+.5)*k,y,z+(4-r)*k,k+.01,g,k+.01,kol,kind)
# lada sklepikarza: dwa kartony obok siebie, na nich tekturowy blat z towarem; sklepikarz stoi za nią
def lada(x,y):
    obj()
    with at(x,y):
        for q in(-1,1):
            b(q*1.66,0,0,3.26,1.7,1.4,'karton'); b(q*3.31,0,.35,.04,.8,.4,'kartonc'); b(q*2.72,-.87,0,.32,.04,1.4,'kartonj')
        b(0,0,1.4,7.1,2.15,.17,'kartonj')
        for q in(-2.72,2.72): b(q,0,1.57,.32,2.15,.02,'karton')
        b(0,-.89,.14,4.1,.07,1.14,'papier')
    obj(.3); cien(False); napis('SHOP',x,y-.94,.3,.17,'czerc','plain',.03); cien(True)
lada(-6.4,7.35); skrzynia(-11.7,7.2,0,1.3); pudlo(-1.6,8.4,0,1.3,1.2,1.,0,True)
# tablica z zadaniami na bocznej ścianie, tuż przed wyjściem na ulicę
cien('mur'); obj(); UT=14.2
AB.p(UT,1.2,3.5,2.35,.16,'pien',od=.32); AB.p(UT,1.36,3.18,2.03,.05,'kartonc',od=.48)
for u,z,w,h,c in((-1.02,1.62,.86,1.05,'papier'),(-1.,2.75,.7,.5,'krem'),(-.02,1.52,.88,1.6,'papier'),(1.02,2.2,.82,1.,'krem'),(1.,1.5,.72,.55,'papier')): AB.p(UT+u,z,w,h,.03,c,od=.53)
for u,z,w,h,c in((-.02,2.02,.2,.72,'czerc'),(-.02,1.7,.2,.2,'czerc'),(-.02,2.98,.16,.16,'tusz'),(-1.02,2.52,.14,.14,'tusz'),(1.02,3.05,.14,.14,'tusz')): AB.p(UT+u,z,w,h,.03,c,od=.56)
for u,z,w in((-1.02,2.3,.56),(-1.08,2.08,.44),(-1.02,1.86,.56),(1.02,2.8,.54),(.96,2.58,.42)): AB.p(UT+u,z,w,.08,.02,'szary',od=.56)
# żarówki na sznurku nad ladą
cien('mur'); obj()
for i in range(12):
    x=-13.6+i*.98; z=6.6-1.1*math.sin(i/11*math.pi); b(x,YB-.55,z+.42,1.02,.09,.09,'latarnia'); b(x,YB-.55,z,.34,.34,.4,'swiatlo','glow')
# pranie między domami
obj()
def lina(i): return XL+.3+i*.62,2.6+i*.6,9.4-1.2*math.sin(i/14*math.pi)
for i in range(14):
    (x0,y0,z0),(x1,y1,z1)=lina(i),lina(i+1)
    with at((x0+x1)/2,(y0+y1)/2,(z0+z1)/2,44): b(0,0,0,.9,.1,.1,'latarnia')
for i,c,w,h in((2.6,'szaryj',1.2,1.4),(4.6,'krem',.9,1.7),(6.6,'tynk',1.3,1.3),(8.4,'krem',.6,.9),(9.4,'krem',.6,.9),(11.2,'roz',1.,1.2)):
    x,y,z=lina(i)
    with at(x,y,z-h,44):
        b(0,-.08,0,w,.12,h,c)
        if w>1: b(-w/2-.12,-.08,h*.55,.34,.12,h*.42,c); b(w/2+.12,-.08,h*.55,.34,.12,h*.42,c)
# schody pożarowe na tylnym domu
obj()
def schody(u0,u1,zs):
    for k,z in enumerate(zs):
        b((u0+u1)/2,YB-.95,z,u1-u0,1.7,.18,'latarnia')
        for i in range(int((u1-u0)/.8)+1): b(u0+.06+i*.8,YB-1.76,z,.1,.1,1.35,'latarnia')
        b((u0+u1)/2,YB-1.76,z+1.3,u1-u0,.14,.14,'latarnia'); b((u0+u1)/2,YB-1.76,z+.7,u1-u0,.1,.1,'latarnia')
        b(u1-.05,YB-.95,z+1.3,.14,1.7,.14,'latarnia'); b(u1-.05,YB-.95,z+.7,.1,1.7,.1,'latarnia')
        if k+1<len(zs):
            n=13; l,r=(u0+.6,u1-1.2) if k%2 else (u1-1.2,u0+.6)
            for i in range(n): b(l+(r-l)*i/(n-1),YB-.7,z+.2+(zs[k+1]-z-.2)*i/(n-1),.62,.9,.14,'latarnia')
schody(-1.9+3.2,6.6,(9.9,15.1,20.3,25.5,30.7))
# wejście na dach treningowy: jasna drabina od ziemi do pierwszego pomostu, szyld na poręczy, tarcza i beczka z drewnianymi mieczami
DX,DY=2.45,YB-1.95
obj()
for q in(-.62,.62): b(DX+q,DY,0,.26,.24,11.,'wieko')
for i in range(12): b(DX,DY-.03,.55+i*.82,1.3,.2,.22,'kartonj')
obj(); SX,SY=4.55,YB-1.98
b(SX,SY,9.75,5.5,.28,1.75,'skrzynia'); b(SX,SY,9.6,5.7,.38,.2,'wieko'); b(SX,SY,11.4,5.7,.38,.2,'wieko')
obj(.3); napis('TRAINING',SX,SY-.19,10.1,.164)
cien('mur'); obj()
for z,w,h,c in((4.7,2.5,1.5,'skoraj'),(4.2,1.5,2.5,'skoraj')): A.p(4.75,z,w,h,.14,c)
for z,w,h,c,o in((4.9,2.,1.1,'czerc',.14),(4.65,1.1,1.6,'czerc',.14),(5.1,1.3,.7,'papier',.17),(4.85,.7,1.2,'papier',.17),(5.2,.5,.5,'czerc',.2)): A.p(4.75,z,w,h,.03,c,od=o)
cien(True); beczka(3.8,10.15,'skora'); obj()
for dx,dy,r,h,c in((-.3,.15,8,2.,'wieko'),(.3,-.1,-10,1.7,'kartonj'),(.05,.35,3,2.3,'skoraj')):
    with at(3.8+dx,10.15+dy,1.7,r): b(0,0,0,.24,.16,h,c); b(0,0,.7,.8,.24,.2,'skora')
# kocia łapka namalowana na ścianie nad posłaniem
obj(.3); cien(False)
for u,z,w,h in((0,4.7,2.3,1.),(0,5.6,1.5,.65),(-1.65,5.9,.8,1.1),(-.6,6.75,.85,1.2),(.6,6.75,.85,1.2),(1.65,5.9,.8,1.1)): L.p(-3.2+u,z+.75,w,h,.006,'krem')
cien(True)
# rzeczy zaklinacza: dywanik, księgi, włóczki, flaszki
typ(.12); FX,FY=3.4,-3.6
b(FX-2.3,FY+2.3,0,5.,4.6,.05,'fioletc'); b(FX-2.3,FY+2.3,.05,4.4,4.,.02,'oknod'); b(FX-2.3,FY+2.3,.07,3.8,3.4,.02,'fioletc')
skrzynia(-2.6,-2.4,0,1.3)
b(-2.6,-2.4,1.3,1.,.75,.22,'czerc'); b(-2.55,-2.4,1.52,.9,.7,.2,'pasek'); b(-2.6,-2.35,1.72,.8,.6,.2,'zlotoc')
obj(); b(2.3,1.3,0,1.5,1.1,.5,'wieko')
for dx,c in((-.4,'rzad2'),(.3,'rzad3')): b(2.3+dx,1.3,.4,.62,.62,.5,c)
b(2.25,.95,.4,.5,.5,.42,'rzad4')
# kamienie i drewno ogniska (płomienie i miska są ruchome)
obj()
for i in range(8):
    a=i*math.pi/4; b(FX+1.25*math.cos(a),FY+1.25*math.sin(a),0,.62,.62,.36,los(['skala','skalaj']))
b(FX,FY,0,1.7,.4,.3,'pien'); b(FX,FY,.1,.4,1.7,.3,'skrzynia')
# kąt Dziadka Moga we wnęce: dywan, zielony fotel, lampa z abażurem, czajnik na skrzynce, gazety, wózek i rośliny
DGX,DGY,DGR=17.9,-7.5,92                 # tu siedzi w fotelu (w grze 23.9, -13.5) i patrzy na telewizor po prawej
GX,GY=20.3,-7.6
typ(.12)
for i,(r,c) in enumerate(((2.75,'czerc'),(2.3,'guzik'),(1.8,'krem'),(1.25,'zlotoc'),(.8,'krem'))):
    for w,d in((2*r,r*1.1),(r*1.1,2*r),(r*1.6,r*1.6)): b(GX-.2,GY+.3,i*.03,w,d,.05,c)
obj()
with at(DGX,DGY,0,DGR):                 # siedzisko kończy się na 1.45
    b(0,0,0,3.2,2.7,.3,'pien'); b(0,-.1,.3,2.1,2.4,.85,'guzik'); b(0,-.2,1.15,2.,2.1,.3,'kosz')
    b(0,1.15,.3,3.2,.75,2.75,'guzik'); b(0,.72,1.4,2.,.22,1.3,'kosz'); b(0,1.15,3.05,2.6,.8,.25,'pasek')
    for q in(-1,1): b(q*1.35,-.1,.3,.62,2.6,1.55,'guzik'); b(q*1.35,-.1,1.85,.74,2.7,.2,'pasek')
obj(); LX,LY=22.7,-2.9                  # lampa stojąca
for w,d in((1.2,.7),(.7,1.2),(1.,1.)): b(LX,LY,0,w,d,.2,'latarnia')
b(LX,LY,.2,.2,.2,4.3,'latarnia')
for z_,r in((4.2,1.7),(4.75,1.5),(5.3,1.15)):
    for w,d in((r,r*.6),(r*.6,r),(r*.84,r*.84)): b(LX,LY,z_,w,d,.56,'swiatlo','glow')
b(LX,LY,5.86,.5,.5,.16,'zlotoc')
CX,CY=22.6,-8.7; skrzynia(CX,CY,0,1.3)  # czajnik i kubek
b(CX-.1,CY,1.3,.7,.7,.55,'nieb'); b(CX-.1,CY,1.85,.45,.45,.16,'niebj'); b(CX-.1,CY,2.01,.16,.16,.14,'tusz'); b(CX-.1,CY-.46,1.55,.18,.3,.18,'niebj'); b(CX+.4,CY-.35,1.3,.3,.3,.32,'papier')
def telewizorek(x,y,r):                 # stary telewizor na kartonach; przód z ekranem to strona -y, na nim kot goni rybę
    pudlo(x,y,0,2.7,2.,.85,r+4); pudlo(x+.05,y+.1,.85,2.2,1.6,.6,r-5); obj()
    with at(x,y,1.48,r):
        b(0,0,0,2.3,1.2,1.75,'skora'); b(0,-.62,.12,2.1,.1,1.5,'latarnia'); b(-.24,-.68,.26,1.4,.06,1.22,'niebj','glow')
        b(-.24,-.72,.26,1.4,.03,.3,'zielj','glow'); b(-.5,-.73,.56,.4,.03,.3,'tusz','glow'); b(-.32,-.73,.76,.22,.03,.24,'tusz','glow'); b(.12,-.73,.72,.3,.03,.18,'papier','glow'); b(-.6,-.73,1.18,.34,.03,.14,'papier','glow')
        for k,c in((1.2,'zloto'),(.86,'zloto'),(.5,'czerc')): b(.76,-.7,k,.24,.1,.2,c)
        b(0,0,1.75,.6,.5,.16,'latarnia')
        for q in(-1,1):
            for i in range(5): b(q*(.14+i*.17),0,1.88+i*.22,.15,.15,.26,'stalj')
            b(q*.9,0,2.96,.26,.26,.24,'czerc')
        for q in(-1,1): b(q*.8,-.2,-.06,.2,.5,.08,'latarnia')
telewizorek(21.7,-5.1,-9)
obj()                                   # stos gazet
for i in range(6):
    with at(16.6,-5.,i*.2,(4,-7,2,9,-3,5)[i]): b(0,0,0,1.5,1.15,.19,('papier','szaryj')[i%2])
def skrzynka(x,y,w=2.6):                # drewniana skrzynka z ziołami
    obj(); b(x,y,0,w,1.,.62,'wieko'); b(x,y,.5,w+.12,1.12,.16,'skrzynia')
    for i in range(int(w/.8)):
        u=x-w/2+.55+i*.8; b(u,y,.62,.62,.62,.5,'drzewo5'); b(u+.05,y-.05,1.1,.42,.42,.34,'drzewo6')
skrzynka(16.4,-2.75); skrzynka(9.6,-11.1,3.)
obj()                                   # wózek ze sklepu z kartonem w środku
with at(12.6,-10.7,0,6):
    b(0,0,.75,2.3,1.4,.12,'szaryj')
    for q in(-1,1): b(0,q*.68,.8,2.3,.08,1.,'stalj'); b(q*1.12,0,.8,.08,1.4,1.,'stalj')
    for i,j in((-1,-1),(1,-1),(-1,1),(1,1)): b(i*.9,j*.5,0,.3,.22,.42,'latarnia'); b(i*.9,j*.5,.4,.12,.12,.4,'stal')
    b(-1.5,0,1.9,.7,1.4,.14,'czerc'); b(.2,0,.9,1.2,.95,1.15,'karton'); b(.2,0,2.05,.26,.95,.03,'kartonj')
# lampy
latarnia(17.6,YS+1.,0,1); latarnia(1.2,YS+1.6,0,1); latarnia(33.5,YS+1.,0,1); latarnia(28.6,YD-1.6,0,-1); latarnia(8.4,YD-1.6,0,-1)
drzewko(16.4,YD-1.3); drzewko(23.4,YS+1.3,2.4,1.5); drzewko(33.4,YD-1.3,2.5,1.6)
obj(); b(20.4,YS+1.9,.12,.8,.8,1.,'czerc'); b(20.4,YS+1.9,1.1,.55,.55,.35,'czerc'); b(20.4,YS+1.9,.6,1.15,.36,.36,'czerc')
# ---------- brama z napisem ----------
obj(); YG=YS-.7; cx=(XA+XR)/2
for x in(XA+.75,XR-.75): b(x,YG,0,.9,.9,.5,'latarnia'); b(x,YG,.5,.55,.55,7.3,'pien'); b(x,YG,7.8,.8,.8,.25,'wieko')
YT=YG-.5; b(cx,YT,4.3,8.3,.3,1.9,'skrzynia'); b(cx,YT,4.1,8.5,.4,.22,'wieko'); b(cx,YT,6.1,8.5,.4,.22,'wieko'); b(cx,YT,6.3,5.2,.3,1.5,'skrzynia'); b(cx,YT,7.7,5.4,.4,.22,'wieko')
obj(.3); napis('ADVENTURE',cx,YT-.2,4.62,.2222); napis('GO TO',cx,YT-.2,6.56,.2)
# ---------- kolizje ----------
kolizje()
def zl(x0,y0,x1,y1,w=1): zam(x0+PX,y0+PY,x1+PX,y1+PY,w)
for j in range(N):
    for i in range(N):
        x,y=(i+.5)/2-85-PX,(j+.5)/2-85-PY
        if not(XL+.6<x<XR-.55 and YF+.5<y<YB-.7 or XA+.7<x<XR-.55 and YB-1<y<JZ0-1.2 or XR-.6<x<XE-.55 and YF+.5<y<YN-.55): B[j,i]=2
zl(FX-1.7,FY-1.7,FX+1.7,FY+1.7); zl(FX-2.9,FY+1.3,FX-.9,FY+3.3)      # ognisko, zaklinacz
zl(16.1,-9.4,19.6,-5.6); zl(20.1,-6.3,XE,-3.4)                                              # fotel Dziadka i telewizor
zl(-10.4,6.6,-2.6,YB)                                                  # za ladę wchodzi tylko sklepikarz
renderuj(MW,MH,zs=48,cienie=[[XL+PX,XL+2.3+PX,YF+PY,YB+PY],[XA+PX,XA+2.3+PX,YB+PY,YS+PY]],fuga='cien',pocz=[PX,PY],swiatla=[[FX+PX,FY+PY,5.2],[-1.6+PX,YB-1.6+PY,3.4],[-6.4+PX,YB-2.6+PY,5.4],[17.6+PX,YS+2.4+PY,3.6],[LX-2.4+PX,LY-2.2+PY,4.8],[DX+1.2+PX,YB-2.6+PY,3.]],swiatlaz=[[20.3+PX,-6.9+PY,2.7]])
