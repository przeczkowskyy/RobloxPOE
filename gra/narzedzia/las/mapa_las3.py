# Kraina 3: gęsty, stary las (THE OLDWOOD). Układ polan i wygląd.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad()
# ---------- układ: litera = polana ----------
# a skraj lasu, c paprocie, d jagody, e zwalony dąb, f obozowisko drwala, g kamienny krąg, h pajęcza dolina, i borsucze nory, j leśniczówka, n ambona, t gołoborze, s skrytka, m polana hrabiego (boss)
RYS='''


    iiiii       nnnnnn      mmmmmmmmm
  iiiiiiii    nnnnnnnnn    mmmmmmmmmmm
  iiiiiiiii   nnnnnnnnnn  mmmmmmmmmmmm
  iiiiiiiii  nnnnnnnnnnnnnmmmmmmmmmmmm
   iiiiiii   nnnnnnnnnnnnnmmmmmmmmmmmm
     iii      nnnnnnnn    mmmmmmmmmmmm
      ff ss     nnnn       mmmmmmmmmm
     fff sss      ee       mmmmmmmmm
   ffffff s     eeeee         jjj
  fffffff f  eeeeeee          jjj  ttt
  ffffffffffeeeeeeee  gggg   jjjj tttt
  ffffffffffeeeeeeee gggggg jjjjjjtttt
   ffffff   eeeeeeeegggggggjjjjjjj ttt
    ffff     eeeeeeegggggggjjjjjjjj
     aa       eeeeee ggggg  jjjjjjj
     aa         cc      gg      jj
   aaaaa       cccc     dd     hhhhh
  aaaaaaa    ccccccc  dddddd  hhhhhhh
  aaaaaaaaaccccccccc ddddddddhhhhhhhhh
  aaaaaaaaacccccccccddddddddd hhhhhhhh
   aaaaaa   cccccc  ddddddddd  hhhhhh
     aaa     ccccccc   ddddd    hhhh
'''.split('\n')[1:]
for j,r in enumerate(RYS):
    for i,l in enumerate(r):
        if l!=' ': U._d(l,i,j)
# wydeptane przejścia
U.droga([(4,20),(9,20),(14,20.5)]); U.droga([(14,20.5),(16.5,17),(16,14)]); U.droga([(14,20.5),(22,21),(26,20),(32,20.5)]); U.droga([(5.5,18),(5.5,15),(6,12.5),(11,12.5),(16,14)])
U.droga([(16,14),(18.5,9.5),(17,5.5),(26,5.5),(30,5.5)]); U.droga([(20,14.5),(25,14),(29,14.5),(32,14)]); U.droga([(24.5,20),(24.5,14)]); U.droga([(32.5,20),(32.5,16),(31,13),(31,9),(31,6)]); U.droga([(6.5,11),(6.5,7.5),(6,5)]); U.droga([(33,13),(37,12)])
def daj(z,*m):
    for i,j in m: U.daj(z,i,j)
daj('S',(4,20)); daj('M',(31,5)); daj('L',(10,10)); daj('H',(9,8)); daj('Q',(4,12)); daj('k',(35,21))
daj('C',(4,3),(37,12),(18,2)); daj('E',(25,13)); daj('A',(15,4))
daj('h',(6,22),(14,23),(27,22),(8,14),(19,12),(9,4),(33,16),(20,7))
# grupy potworów (skład w Las3.luau, KTO)
GRUPY=dict(w=[(13,20),(22,14),(33,15),(16,6)],v=[(15,13)],j=[(16,22),(22,21),(18,15)],p=[(15,18),(27,20),(31,21),(14,15),(18,4)],b=[(25,19),(8,12),(35,13)],m=[(30,13),(7,5),(20,5)],s=[(23,16),(17,11),(28,15)],z=[(5,14),(21,3)],t=[(34,18),(5,5)],N=[(33,20)])
for z,m in GRUPY.items(): daj(z,*m)
WIDOK=(16,13)
ZIARNO=11
# ---------- wygląd ----------
def sr(i,j): return i*4+2-80,50-j*4                    # środek kratki w klockach
SZP=('l3sw','l3swj')
# miejsca pod duże rzeczy w ścianie lasu: x0, y0, x1, y1 (nic innego tam nie rośnie)
REZ=[(24.5,1,36,11.5),(-25,37.5,-15,47.5),(27,34,41,47.5)]
def wolno(x,y,r=0): return not any(a-r<x<c+r and b-r<y<d+r for a,b,c,d in REZ)
# stary świerk: szerokie piętra, gałęzie opadają na końcach
def swierk(g,x,y,h):
    if not wolno(x,y,2): return krzew(g,x,y,1.4) if wolno(x,y,.8) else None
    g.obj(); x,y=round(x),round(y); h=min(h,g.los([9,10.5,12,13])); r=2.1+h*.07; g.b(x,y,0,1.3,1.3,2.4,'l3kora'); g.b(x+.8,y-.3,0,.6,.5,.5,'l3kora'); z=1.7; n=max(4,int((h-1.7)/1.55))
    for i in range(n):
        w=max(1.1,2*r*(1-i/(n+.3))); k,k2=SZP[i%2],SZP[(i+1)%2]
        g.b(x,y,z,w,w*.62,.95,k); g.b(x,y,z,w*.62,w,.95,k)
        if w>2.6:
            for a,b in((1,0),(-1,0),(0,1),(0,-1)): g.b(x+a*w*.47,y+b*w*.47,z-.35,w*.3 if a==0 else .5,w*.3 if b==0 else .5,.6,k2)
        g.b(x,y,z+.95,w*.6,w*.6,.6,'l3kora' if i==0 else k2); z+=(h-1.7)/n
    g.b(x,y,z,.55,.55,1.,SZP[1])
# stary dąb: gruby pień z korzeniami, korona z kilku kęp
def dab(g,x,y,h):
    if not wolno(x,y,2.4): return krzew(g,x,y,1.4) if wolno(x,y,.8) else None
    g.obj(); x,y=round(x),round(y); h=min(h,g.los([8.5,9.5,10.5])); t=h-3.6
    g.b(x,y,0,1.9,1.9,t+.8,'l3kora')
    for a,b in((1.2,-.3),(-1.1,-.6),(.2,-1.3),(-.3,1.2)): g.b(x+a,y+b,0,.9,.8,.7,'l3kora')
    g.b(x-.6,y-.96,t*.35,.7,.12,1.,'tusz'); g.b(x+.98,y,.8,.1,1.2,t*.5,'mech')
    for a,b,c,r,k in((0,0,0,2.4,0),(1.4,-.9,.5,1.4,1),(-1.4,.8,.7,1.5,1),(.5,1.4,.9,1.3,0),(-.9,-1.3,.8,1.3,0),(.1,0,1.7,1.9,1),(-.2,.1,2.8,1.2,2)):
        for n,q in enumerate(((2*r,1.3*r),(1.3*r,2*r),(1.75*r,1.75*r))): g.b(x+a,y+b,t+c,q[0],q[1],1.3+n*.07,('l3dab','l3dabj','drzewo5')[k])
# uschnięte drzewo oplecione pajęczyną
def suche(g,x,y,h):
    if not wolno(x,y,2): return krzew(g,x,y,1.2) if wolno(x,y,.8) else None
    g.obj(); x,y=round(x),round(y); h=min(h,g.los([7,8,9])); g.b(x,y,0,1.5,1.2,.7,'l3kora'); g.b(x,y,0,1.,1.,h*.6,'l3kora'); g.b(x+.2,y,h*.6,.7,.7,h*.4,'l3kora')
    for s,z,d in((1,.45,1.8),(-1,.6,1.5),(1,.78,1.1)): g.b(x+s*d*.5,y,h*z,d,.45,.45,'l3kora'); g.b(x+s*d,y,h*z,.4,.4,1.,'l3kora')
    g.b(x,y-.9,h*.55,.4,1.6,.4,'l3kora'); g.obj(.3)
    for i in range(4): g.b(x+.4+i*.42,y-.1,h*.47-i*.28,.07,.07,1.5-i*.12,'papier')
    for i in range(3): g.b(x+1.,y-.1,h*.44-i*.45,1.5-i*.3,.07,.07,'papier')
def krzew(g,x,y,k=1.,jag=None):
    g.obj(); g.b(x,y,0,2*k,1.4*k,.75*k,'l3dab'); g.b(x,y,0,1.4*k,2*k,.75*k,'l3dab'); g.b(x-.1*k,y,.75*k,1.3*k,1.2*k,.5*k,'l3dabj')
    if jag:
        for a,b,z in((.72,-.3,.76),(-.55,-.75,.76),(.3,-.95,.45),(1.,.2,.35),(.2,-.2,1.25),(-.4,.3,1.25)): g.b(x+a*k,y+b*k,z*k,.3,.3,.28,jag)
def paproc(g,x,y,k=1.):
    g.obj(.3); a0=g.R()*60; c=g.los(['l3dabj','drzewo5','l3swj'])
    for i in range(7):
        with g.at(x,y,0,a0+i*51+g.R()*12): g.b(.45*k,0,.18*k,.8*k,.3*k,.13,c); g.b(1.05*k,0,.4*k,.6*k,.24*k,.12,c); g.b(1.45*k,0,.26*k,.35*k,.16*k,.12,c)
    g.b(x,y,0,.3*k,.3*k,.6*k,c)
def glaz(g,x,y,k=1.,mech=True):
    g.obj(); c=g.los(['kanalc','kanal']); g.b(x,y,0,1.9*k,1.5*k,1.05*k,c); g.b(x-.1*k,y+.1*k,1.05*k,1.3*k,1.05*k,.6*k,c); g.b(x+1.05*k,y-.5*k,0,.8*k,.8*k,.55*k,'kanalj')
    if mech: g.b(x-.2*k,y+.15*k,1.65*k,1.*k,.9*k,.14,'mechj'); g.b(x-.55*k,y-.3*k,1.05*k,.75*k,.85*k,.14,'mech'); g.b(x+1.05*k,y-.5*k,.55*k,.5*k,.5*k,.12,'mech')
def huby(g,x,y,k=1.):                                   # pieniek z hubami i słojami
    g.obj(); g.b(x,y,0,1.7*k,1.3*k,1.*k,'l3kora'); g.b(x,y,0,1.3*k,1.7*k,1.*k,'l3kora'); g.b(x,y,1.*k,1.2*k,1.2*k,.1,'karton'); g.b(x,y,1.1*k,.55*k,.55*k,.06,'kartonc'); g.b(x+1.*k,y-.6*k,0,.7*k,.6*k,.4*k,'l3kora')
    for a,z in((-.3,.3),(.25,.6)): g.b(x+a*k,y-1.*k,z*k,.6*k,.45*k,.16,'krem'); g.b(x+a*k,y-.95*k,z*k+.16,.4*k,.35*k,.08,'grzyb')
    g.b(x-.7*k,y+.4*k,1.*k,.6*k,.7*k,.14,'mechj')
def maly_grzyb(g,x,y,c='grzyb'):
    g.obj(.3)
    for a,b,k in((0,0,1.),(.55,-.2,.7),(-.35,-.5,.6)): g.b(x+a,y+b,0,.2*k,.2*k,.5*k,'krem'); g.b(x+a,y+b,.45*k,.62*k,.62*k,.24*k,c); g.b(x+a,y+b,.69*k,.3*k,.3*k,.1*k,'krem')
def szyszka(g,x,y): g.obj(.3); g.b(x,y,0,.42,.3,.24,'l3kora'); g.b(x+.24,y,.05,.16,.18,.15,'karton')
def patyk(g,x,y):
    g.obj(.3)
    with g.at(x,y,0,g.R()*180): g.b(0,0,0,1.7,.18,.18,'l3kora'); g.b(.4,.3,0,.15,.6,.16,'l3kora')
# pajęczyna rozpięta między dwoma kołkami; f = obrót
def pajeczyna(g,x,y,rot=0,k=1.):
    g.obj()
    with g.at(x,y,0,rot):
        for s in(-1,1): g.b(s*2.1*k,0,0,.5,.5,3.7*k,'l3kora'); g.b(s*2.1*k,0,3.7*k,.3,.3,.6,'l3kora')
        g.obj(.3); z0=1.9*k
        for w,h in((3.8,.09),(.09,3.2)): g.b(0,0,z0-h*k/2,w*k,.07,h*k,'papier')
        for r in(.55,1.05,1.55):
            for s in(-1,1): g.b(0,0,z0+s*r*k*.9,1.5*r*k,.07,.08,'papier'); g.b(s*r*k*1.05,0,z0-r*k*.62,.08,.07,1.25*r*k,'papier')
def kokon(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,1.1*k,.9*k,.5*k,'papier'); g.b(x,y,.4*k,1.3*k,1.1*k,.9*k,'pustka'); g.b(x,y,1.3*k,.9*k,.8*k,.5*k,'papier'); g.b(x,y-.56*k,.7*k,1.32*k,.06,.1,'papier'); g.b(x,y-.56*k,1.05*k,1.32*k,.06,.1,'papier')
# zwalony dąb olbrzym: wzdłuż osi x, karpa z korzeniami na końcu
def olbrzym(g,x,y,rot):
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,12,1.9,2.5,'l3kora'); g.b(0,0,.35,12,2.6,1.8,'l3kora'); g.b(-6.05,0,.5,.12,1.9,1.5,'karton'); g.b(-6.12,0,.9,.1,.9,.7,'kartonc')
        for q,w in((-4,1.8),(-1.2,2.4),(2.4,2.)): g.b(q,.1,2.5,w,1.3,.16,'mechj'); g.b(q+.4,-1.31,1.2,w*.7,.12,.95,'mech')
        g.b(6.4,0,0,1.2,3.4,3.8,'l3kora')
        for a,b,c,d in((-1.9,1.2,1.4,.6),(1.9,2.2,1.4,.6),(-1.2,3.6,.6,1.1),(1.1,3.8,.6,1.2),(0,4,.7,.9)): g.b(6.7,a,b,.7,c,d,'l3kora')
        g.b(6.95,.3,1.2,.2,1.4,1.4,'tusz')
        g.b(-2.6,-1.6,1.1,.5,1.6,.5,'l3kora'); g.b(1.2,.2,2.5,.5,.5,1.5,'l3kora'); g.b(1.2,.7,3.7,.4,1.2,.4,'l3kora')
        for q in(-3.1,.4,3.6): g.b(q,-1.45,.7,.8,.5,.2,'krem'); g.b(q,-1.4,.9,.55,.4,.1,'grzyb')
# leśniczówka z bali: dach w mchu, komin, okno ze światłem i budka z tabliczką
def lesniczowka(g,x,y):
    g.obj(); g.b(x,y,0,9.6,7.4,.5,'kanalc')
    for i in range(5): g.b(x,y,.5+i*.8,8.8 if i%2 else 9.3,6.6 if i%2==0 else 7.1,.8,'pien' if i%2 else 'skrzynia')
    g.obj()
    for i in range(6): g.b(x,y,4.4+i*.62,10.6,8.4-i*1.5,.66,('l3dab','l3dabj')[i%2] if i in(1,3,4) else 'l3kora')
    g.b(x,y,8.1,10.8,.7,.4,'pien'); g.obj(); g.b(x+3,y+1.4,5,1.5,1.5,4.6,'kanal'); g.b(x+3,y+1.4,9.6,1.8,1.8,.4,'kanalj'); g.b(x+3,y+1.4,10.,.9,.9,.2,'tusz')
    g.obj(); g.b(x-2.2,y-3.7,.5,1.9,.3,2.9,'l3kora'); g.b(x-2.2,y-3.75,.6,1.5,.3,2.6,'wieko'); g.b(x-1.7,y-3.95,1.7,.2,.15,.2,'zloto')
    g.b(x+1.9,y-3.7,1.7,2.2,.3,1.7,'l3kora'); g.b(x+1.9,y-3.78,1.9,1.8,.3,1.3,'swiatlo','glow'); g.b(x+1.9,y-3.98,1.9,.16,.1,1.3,'l3kora'); g.b(x+1.9,y-3.98,2.45,1.8,.1,.16,'l3kora')
    g.b(x+4.78,y,1.7,.2,1.8,1.4,'l3kora'); g.b(x+4.84,y,1.9,.2,1.4,1.,'swiatlo','glow')
    g.obj(); g.b(x-2.2,y-4.7,0,2.6,1.6,.3,'wieko')                                   # stopień i poroże nad drzwiami
    g.b(x-2.2,y-3.9,3.6,.6,.3,.5,'krem'); [g.b(x-2.2+s*q,y-3.95,3.8+q*.35,.2,.2,.7,'krem') for s in(-1,1) for q in(.5,.95)]
    g.swiatlo(x+2,y-5.4,3.4)
# myśliwska ambona: cztery nogi, drabina, budka z daszkiem
def ambona(g,x,y):
    g.obj()
    for a in(-1,1):
        for b in(-1,1): g.b(x+a*1.7,y+b*1.5,0,.5,.5,6,'pien')
    for z in(1.6,3.6): g.b(x,y-1.5,z,3.6,.25,.3,'wieko'); g.b(x+1.7,y,z,.25,3.2,.3,'wieko')
    g.b(x,y,5.8,4.6,4.2,.4,'wieko'); g.obj()
    g.b(x,y-1.9,6.2,4.2,.3,1.5,'skrzynia'); g.b(x+2.1,y,6.2,.3,3.8,1.5,'skrzynia'); g.b(x-2.1,y,6.2,.3,3.8,1.5,'skrzynia'); g.b(x,y+1.8,6.2,4.2,.3,3.2,'skrzynia')
    for a in(-1,1): g.b(x+a*2.,y-1.8,7.7,.35,.35,1.6,'pien'); g.b(x+a*2.,y+1.7,7.7,.35,.35,1.6,'pien')
    g.b(x,y,7.7,3.6,3.2,.1,'tusz'); g.obj(); g.b(x,y,9.3,5.4,5,.4,'l3kora'); g.b(x,y,9.7,4,3.6,.5,'l3dab'); g.b(x,y,10.2,2.2,2,.4,'l3dabj')
    g.obj()
    for s in(-1,1): g.b(x-.4+s*.6,y-2.3,0,.22,.22,6.2,'pien')
    for i in range(7): g.b(x-.4,y-2.32,.6+i*.8,1.3,.2,.2,'wieko')
    g.b(x+1.2,y-2.1,6.9,.9,.12,.6,'papier'); g.b(x+1.2,y-2.18,7.05,.4,.05,.3,'czer')
# wydrążony dąb hrabiego: gotyckie okno, świeczniki i kotary; stoi za areną
def krypta(g,x,y):
    g.obj()
    for w,d,z,h in((9.2,5,0,.9),(7.,7.2,0,1.1),(8.,6,0,1.6),(7.2,5.4,1.6,1.4),(5.4,5.9,1.6,1.4),(6.4,5,3,4.4),(5.,5.5,3,4.6),(7,5,7.4,1.9),(5.4,5.7,7.4,2.1)): g.b(x,y,z,w,d,h,'l3kora')
    # poszarpany, wypalony wierzchołek i mech
    for a,b,w,d,h in((-2.6,-1.2,1.7,2.4,3.4),(-2.5,1.2,1.8,2.2,2.),(2.6,1.,1.7,2.8,4.6),(2.7,-1.6,1.4,1.7,1.2),(-.6,2.,2.2,1.4,2.8),(1.,2.1,1.4,1.2,1.4),(-.9,-2.1,1.9,1.1,1.1),(1.2,-2.2,1.6,.9,.5)): g.b(x+a,y+b,9.3,w,d,h,'l3kora'); g.b(x+a,y+b,9.3+h,w*.7,d*.7,.16,'l3dabj')
    g.b(x,y,9.45,3.6,3.2,.1,'tusz')
    g.obj()
    for s,z,d in((-1,8.2,2.4),(1,6.4,2.8)):
        g.b(x+s*(3+d/2),y+.3,z,d,1.1,1.1,'l3kora'); g.b(x+s*(3.1+d),y+.3,z,1.,1.,2.6,'l3kora'); g.b(x+s*(3.6+d),y+.3,z+2.,1.6,.6,.6,'l3kora')
        for a,b,c,r in((0,0,2.6,1.3),(s*1.3,-.3,2.4,.95),(-s*.9,.5,2.9,.8)):
            for n,q in enumerate(((2*r,1.3*r),(1.3*r,2*r))): g.b(x+s*(3.1+d)+a,y+.3+b,z+c,q[0],q[1],1.+n*.08,('l3dab','l3dabj')[n])
    for a,b in((-4.6,-1.6),(4.6,-1.8),(-2.6,-3.5),(2.9,-3.7),(4.9,1.4)): g.b(x+a,y+b,0,1.9,1.4,.9,'l3kora'); g.b(x+a*1.24,y+b*1.17,0,1.15,.95,.45,'l3kora')
    # dwa okna jak oczy i daszek jak dziób: całe drzewo wygląda jak sowa
    g.obj()
    for s in(-1,1): g.b(x+s*1.5,y-2.85,7.75,1.9,.3,1.5,'l3kora'); g.b(x+s*1.5,y-3.02,7.9,1.4,.12,1.2,'swiatlo','glow'); g.b(x+s*1.3,y-3.1,8.1,.45,.1,.8,'tusz'); g.b(x+s*1.7,y-3.05,9.15,1.7,.5,.4,'l3kora')
    g.b(x,y-3.1,7.35,.9,.6,.7,'zloto'); g.b(x,y-3.25,6.95,.5,.5,.45,'zloto')
    g.obj(); g.b(x,y-2.75,.9,3.2,.3,5.2,'tusz'); g.b(x,y-2.75,6.1,2.2,.3,.7,'tusz')
    for s in(-1,1): g.b(x+s*1.5,y-2.95,1.,.9,.3,5.2,'czerc'); g.b(x+s*1.1,y-3.,3.6,.9,.3,2.6,'czerc'); g.b(x+s*1.5,y-3.12,2.7,1.,.12,.35,'zloto'); g.b(x+s*2.1,y-2.95,.9,.35,.4,6.,'kanal')
    g.b(x,y-2.95,6.2,3.6,.4,.5,'kanal'); g.b(x,y-2.95,6.7,2.2,.4,.6,'kanal'); g.b(x,y-3.1,6.8,.7,.2,.6,'zloto')
    for s in(-1,1):
        g.obj(); g.b(x+s*3.4,y-4.2,0,.9,.9,.3,'latarnia'); g.b(x+s*3.4,y-4.2,.3,.25,.25,2.3,'latarnia'); g.b(x+s*3.4,y-4.2,2.5,1.5,.25,.2,'latarnia')
        for q in(-.65,0,.65): g.b(x+s*3.4+q,y-4.2,2.7,.28,.28,.6+(q==0)*.3,'krem'); g.b(x+s*3.4+q,y-4.2,3.3+(q==0)*.3,.2,.2,.3,'swiatlo','glow')
        g.swiatlo(x+s*3.4,y-4.4,3.2)
# obóz drwala: namiot, sterta bali, kozioł z piłą, ognisko, pieniek z siekierą
def namiot(g,x,y):
    g.obj()
    for i in range(6): g.b(x,y,i*.55,5.2-i*.8,4.6,.6,'krem' if i%2 else 'sylw')
    g.b(x,y-2.35,0,2.,.12,1.9,'tusz'); g.b(x,y-2.35,1.9,1.,.12,.6,'tusz'); g.b(x,y,3.3,.4,5.2,.25,'pien')
def bale(g,x,y,rot=0):
    g.obj()
    with g.at(x,y,0,rot):
        for i,(a,z) in enumerate(((-1.4,0),(0,0),(1.4,0),(-.7,1.1),(.7,1.1),(0,2.2))): g.b(0,a,z,5.4,1.25,1.05,'pien' if i%2 else 'l3kora'); g.b(2.74,a,z+.18,.1,.9,.7,'karton'); g.b(2.8,a,z+.36,.08,.4,.34,'kartonc')
        for s in(-1,1): g.b(s*1.8,-2.2,0,.3,.3,1.6,'wieko')
def koziol(g,x,y):
    g.obj()
    for s in(-1,1): g.b(x+s*1.1,y-.5,0,.28,.28,1.5,'wieko'); g.b(x+s*1.1,y+.5,0,.28,.28,1.5,'wieko'); g.b(x+s*1.1,y,.7,.3,1.4,.25,'wieko')
    g.b(x,y,1.2,3.6,.9,.9,'pien'); g.b(x+1.82,y,1.35,.08,.6,.6,'karton'); g.obj(); g.b(x+.4,y,1.7,.1,2.6,.7,'stalj'); g.b(x+.4,y-1.4,1.7,.25,.35,.9,'czer'); g.b(x+.4,y+1.4,1.7,.25,.35,.9,'czer')
def pien_siekiera(g,x,y):
    g.pniak(x,y,1.2); g.obj(); g.b(x+.1,y,1.,.9,.18,.7,'stal'); g.b(x+.55,y,1.3,.25,.25,1.9,'wieko')
    for a,b in((1.5,-.4),(1.1,.9),(-1.3,-.9)): g.b(x+a,y+b,0,.9,.35,.3,'karton')
def ognisko(g,x,y):
    g.obj()
    for i in range(8): a=i*math.pi/4; g.b(x+math.cos(a)*1.25,y+math.sin(a)*1.25,0,.6,.6,.4,g.los(['kanalc','kanalj']))
    for r in(20,80,140):
        with g.at(x,y,0,r): g.b(0,0,.1,1.8,.35,.35,'l3kora')
    g.b(x,y,.4,.8,.8,.6,'ogien','glow'); g.b(x,y,.9,.5,.5,.7,'swiatlo','glow'); g.b(x+.1,y,1.5,.22,.22,.4,'swiatlo','glow'); g.swiatlo(x,y,5.4)
# borsucza nora: kopiec z okrągłymi drzwiczkami i skrzynką na listy
def nora(g,x,y,c='czer'):
    g.obj()
    for w,d,z,h in((5.4,3.8,0,1.1),(4.4,4.4,0,1.),(4.4,3.2,1.1,.9),(3,2.4,2,.6)): g.b(x,y,z,w,d,h,'l3dab' if z else 'l3kora')
    g.b(x,y,2.6,1.8,1.6,.25,'l3dabj'); g.obj(); g.b(x,y-2.05,.1,2.2,.5,1.5,'l3kora'); g.b(x,y-2.05,1.6,1.4,.5,.4,'l3kora'); g.b(x,y-2.33,.1,1.6,.12,1.4,c); g.b(x,y-2.33,1.5,1.,.12,.25,c); g.b(x+.45,y-2.42,.7,.2,.1,.2,'zloto')
    g.obj(); g.b(x+2.3,y-2.3,0,.25,.25,1.1,'pien'); g.b(x+2.3,y-2.3,1.1,.55,.8,.5,'niebc'); g.b(x+2.6,y-2.1,1.5,.1,.1,.45,'czer')
def menhir(g,x,y,h,k=1.):
    g.obj(); g.b(x,y,0,1.9*k,1.4*k,.5,'kanalc'); g.b(x,y,.4,1.5*k,1.1*k,h,'kanal'); g.b(x+.1,y,.4+h,1.1*k,.9*k,.4,'kanalj'); g.b(x-.2,y+.05,.8+h,.9*k,.8*k,.14,'mechj'); g.b(x-.4*k,y-.57*k,.4,.6*k,.1,h*.6,'mech')
    for z in(.35,.6): g.b(x+.25*k,y-.58*k,.4+h*z,.5*k,.08,.14,'kmurc')
# smugi światła między drzewami: ukośne, jaśniejsze pasy ściółki
SM=[(sr(16,19.4),3),(sr(6,20.4),2),(sr(24,21),3),(sr(14.6,11.6),2),(sr(6.5,12.6),2),(sr(18,4.6),3),(sr(31.4,14.4),3),(sr(6,4),2),(sr(33.6,19),1),(sr(23,14.6),2),(sr(30.6,4.8),0)]
def smuga(x,y):
    for (a,b),n in SM:
        u,v=(x-a)*.4+(y-b)*.915,(x-a)*.915-(y-b)*.4
        for q in range(n):
            w=v-(q-(n-1)/2)*3.1
            if abs(w)<(.95 if q%2 else .6) and abs(u+q*1.7-2)<4.6-q*.7: return True
    return False
def ziemia(g,x,y):
    l,sz=g.litera(x,y),g.odSzlaku(x,y); k=(int(x+200)//2+int(y+200)//2)%2
    if l=='m':                                        # polana hrabiego: ciemny mech, a na środku krąg jak od księżyca
        a,b=sr(31,5.2); r=math.hypot(x-a,y-b)
        if 6.4<r<7.5: return 'kanalc',.1
        if r<=6.4: return ('l3trawc' if k else 'l3traw'),0.
        return ('l3dabj' if k else 'l3trawc'),0.
    if sz<1.75: return ('l3igly' if k else 'l3iglyc') if g.szum(x,y)>.55 else 'l3igly',.1
    if smuga(x,y): return 'l3smuga',0.
    if g.szum(x+7,y-3)>.38: return ('l3iglyc' if g.R()<.35 else 'l3igly') if g.R()<.8 else 'l3trawc',0.
    return ('l3traw' if k else 'l3trawc'),0.
def spod(g,x,y): return g.los(['l3iglyc','l3dab','l3iglyc','l3dabj'])
def drobne(g):
    p=lambda i,j:sr(i,j)
    lesniczowka(g,30.2,6.6); ambona(g,-20,42.4); krypta(g,34,40.6)
    # zwalony dąb leży w poprzek polany
    x,y=p(17.6,13.4); olbrzym(g,x,y,14); [g.zajmij(x+q*math.cos(.244),y+q*math.sin(.244),1.8) for q in range(-6,8,2)]
    # obóz drwala
    for f,i,j,r in((namiot,7,9.6,2.8),(ognisko,5.7,11.4,2),(koziol,3.1,13.2,1.8),(pien_siekiera,2.9,11.2,1.6)): a,b=p(i,j); f(g,a,b); g.zajmij(a,b,r)
    a,b=p(5.6,15.); bale(g,a+1,b-.6,0) if 0 else None
    a,b=p(3.4,14.3); bale(g,a,b,90); g.zajmij(a,b,3); a,b=p(4.2,10.1); g.latarnia(a,b,3.4); g.zajmij(a,b,1)
    # kamienny krąg wokół strzeżonej skrzyni
    a,b=p(24.4,13.6)
    for i in range(9):
        q=i*2*math.pi/9+.35; u,v=a+math.cos(q)*8.2,b+math.sin(q)*7.2
        if g.odScian(u,v,1.) and g.odSzlaku(u,v)>1.7: menhir(g,u,v,[2.2,3.,1.4,2.7,2.,3.2,1.2,2.5,1.8][i]); g.zajmij(u,v,1.3)
    # borsucze nory
    for i,j,c in((4.4,4.2,'czer'),(8.6,5.1,'niebc'),(6.6,2.7,'guzik')): a,b=p(i,j); (nora(g,a,b,c),g.zajmij(a,b,3.)) if g.odScian(a,b,2) else None
    # pajęcza dolina
    for i,j,r in((31.6,18.4,30),(36.6,19.4,-35),(31.,21.4,70),(34.6,22.6,8),(30,16.2,10)):
        a,b=p(i,j)
        if g.odScian(a,b,1): pajeczyna(g,a,b,r,1. if j>17 else .8); g.zajmij(a,b,2.4)
    g.rozrzuc(9,lambda g,x,y:kokon(g,x,y,g.los([.8,1.,1.2])),1.1,2,lambda x,y:g.litera(x,y)=='h')
    # hrabia: kości, wypluwki i świece przy ścianie
    def kosci(g,x,y):
        g.obj(.3)
        with g.at(x,y,0,g.R()*180): g.b(0,0,0,1.3,.24,.24,'papier'); [g.b(s*.7,e*.16,0,.32,.28,.28,'papier') for s in(-1,1) for e in(-1,1)]
    g.rozrzuc(12,kosci,.8,2,lambda x,y:g.litera(x,y)=='m'); g.rozrzuc(7,lambda g,x,y:(g.obj(),g.b(x,y,0,.9,.9,.2,'latarnia'),g.b(x-.15,y,.2,.35,.35,.9,'krem'),g.b(x-.15,y,1.1,.22,.22,.3,'swiatlo','glow'),g.b(x+.28,y+.1,.2,.28,.28,.5,'krem'),g.swiatlo(x,y,2.6)),1.,5,lambda x,y:g.litera(x,y)=='m' and not g.odScian(x,y,4))
    # wokół ścian i na polanach
    ob=lambda *l:(lambda x,y:g.litera(x,y) in l)
    g.rozrzuc(16,lambda g,x,y:krzew(g,x,y,g.los([.8,1.]),g.los(['niebc','niebc','fioletc'])),1.2,1.2,ob('d')); g.rozrzuc(5,lambda g,x,y:krzew(g,x,y,.9,'niebc'),1.2,4,ob('c','a','n','j'))
    g.rozrzuc(95,lambda g,x,y:paproc(g,x,y,g.los([.8,1.,1.25])),.8,.1,ob('c')); g.rozrzuc(75,lambda g,x,y:paproc(g,x,y,g.los([.7,.9])),.7,.6,lambda x,y:g.litera(x,y) not in'cm')
    g.rozrzuc(12,lambda g,x,y:glaz(g,x,y,g.los([.7,1.,1.25])),1.7,1.6,ob('t')); g.rozrzuc(17,lambda g,x,y:glaz(g,x,y,g.los([.6,.8,1.05])),1.5,4,lambda x,y:g.litera(x,y) not in'mts')
    g.rozrzuc(15,lambda g,x,y:huby(g,x,y,g.los([.8,1.])),1.3,4,lambda x,y:g.litera(x,y) not in'mtsh'); g.rozrzuc(6,lambda g,x,y:g.kloda(x,y,g.los([3.,4.]),g.R()*180),2.,3,ob('a','c','d','i','n','j'))
    g.rozrzuc(10,lambda g,x,y:maly_grzyb(g,x,y,'czer'),.6,.4,ob('s')); g.rozrzuc(26,lambda g,x,y:maly_grzyb(g,x,y,g.los(['grzyb','czer','fiolet'])),.6,1.4,lambda x,y:g.litera(x,y)!='m')
    g.rozrzuc(70,szyszka,.35,.4); g.rozrzuc(46,patyk,.8,.6); a,b=p(9.2,9.4); g.latarnia(a,b,3)
    for i,j in((9.4,19.2),(23.6,20.4),(29.4,12.),(12.,11.4) if 0 else (24.2,4.4)):
        a,b=p(i,j)
        if g.odScian(a,b,1): g.latarnia(a,b,3.6); g.zajmij(a,b,1)
# ---------- rzeczy poziomów p1 i p2 (składane w grze, Skladak) ----------
# p1: wrzosowe pagórki z orkiestrą wilków; p2: jedwabna dolina krawcowej
ZIE=('l3kora l3pwrz l3pwrzc l3traw l3trawc l3smuga krem skoraj l3ptkr l3ptkz l3ptkf','l3iglyc l3igly l3pwrzc l3smuga')
def kr_(g,x,y,z,r,h,k,**q): g.b(x,y,z,r,r*.5,h,k); g.b(x,y,z,r*.5,r,h,k); g.b(x,y,z,r*.8,r*.8,h,k)
def muszla(g,x,y):                            # muszla koncertowa: łuki jeden w drugim, kotary i światła rampy
    g.obj(); g.b(x,y,0,13.,6.,.9,'l3kora'); g.b(x,y-.1,.9,12.6,5.8,.25,'pien'); [g.b(x-6+i*1.09,y-3.05,0,.9,.2,.95,'wieko') for i in range(12)]
    for i,k in enumerate(('krem','czerc','krem','czerc','krem')):
        r,h,b=6.2-i*.85,8.4-i*1.05,y-1.6+i*1.05
        for q in(-1,1): g.b(x+q*r,b,1.1,.9,1.06,h*.62,k); g.b(x+q*r*.86,b,1.1+h*.62,.95,1.06,h*.2,k); g.b(x+q*r*.62,b,1.1+h*.8,1.5,1.06,h*.14,k)
        g.b(x,b,1.1+h*.9,r*1.06,1.06,h*.12,k)
        if i==0: g.b(x,b-.6,1.1+h*.98,2.6,.3,1.5,'zloto'); g.b(x,b-.78,1.3+h,1.5,.16,.9,'tusz'); [g.b(x+q*1.1,b-.6,1.9+h,.7,.3,.9,'zloto') for q in(-1,1)]
    g.b(x,y+3.1,1.1,5.4,.3,3.6,'mapa'); g.b(x+1.2,y+2.9,3.,1.2,.12,1.2,'swiatlo','glow'); g.b(x+1.6,y+2.8,3.2,.9,.12,1.,'mapa')
    g.obj()
    for i in range(6): a=x-5+i*2; g.b(a,y-2.6,1.15,.7,.5,.4,'latarnia'); g.b(a,y-2.45,1.3,.5,.3,.45,'swiatlo','glow')
    g.b(x,y-3.6,0,3.,1.1,.45,'pien'); g.swiatlo(x,y-3.2,7.)
def pianino(g,x,y,r=0):                       # stare pianino wrosło w pagórek: mech na klapie, klawisze jak zęby
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,.4,0,4.6,1.5,3.6,'l3kora'); g.b(0,.4,3.6,5.,1.8,.35,'pien'); g.b(0,-.75,1.3,4.6,1.1,.5,'pien'); [g.b(q*2.,-.9,0,.45,.5,1.4,'pien') for q in(-1,1)]
        g.b(0,-.85,1.8,4.1,.8,.18,'papier'); [g.b(-1.75+i*.5,-.65,1.98,.24,.42,.14,'tusz') for i in range(8) if i not in(2,6)]; g.b(-1.5,-.95,1.8,.5,.85,.06,'tusz')
        g.b(0,-.4,2.5,2.4,.12,1.,'krem'); [g.b(-.7+i*.5,-.48,2.7+i%2*.3,.22,.06,.22,'tusz') for i in range(4)]; g.b(1.3,.3,3.95,1.7,1.2,.16,'mechj'); g.b(-1.7,.3,3.95,.3,.3,.7,'krem'); g.b(-1.7,.3,4.65,.2,.2,.3,'swiatlo','glow'); g.b(2.32,.3,.6,.1,1.2,1.6,'mech')
        g.b(.2,-2.3,0,1.3,1.3,.9,'pien'); g.b(.2,-2.3,.9,1.5,1.5,.25,'czer')
    g.swiatlo(x,y-.6,2.6)
def pulpit(g,x,y,r=0):                        # pulpit z nutami
    g.obj(.3)
    with g.at(x,y,0,r):
        for a in(0,120,240):
            with g.at(0,0,0,a): g.b(.35,0,0,.8,.18,.18,'latarnia')
        g.b(0,0,0,.2,.2,1.9,'latarnia'); g.b(0,0,1.8,1.7,.35,.2,'latarnia'); g.b(-.4,.05,2.,.75,.14,1.,'papier'); g.b(.4,.05,2.,.75,.14,1.05,'krem')
        for i in range(3): g.b(-.4,-.05,2.2+i*.25,.55,.06,.07,'tusz'); g.b(.4,-.05,2.2+i*.25,.55,.06,.07,'tusz')
def posagW(g,x,y):                            # kamienny wilk wyje na skale
    g.obj(); g.b(x,y,0,4.6,3.6,.8,'kanalc'); g.b(x,y,.8,3.8,2.9,.9,'kanal'); g.b(x+.9,y+.2,1.7,1.8,2.,.6,'kanalj'); g.b(x-1.4,y+1.,.8,1.4,1.2,.25,'mechj'); g.b(x,y-1.5,.95,1.5,.14,.6,'tusz'); g.b(x,y-1.58,1.05,1.2,.08,.35,'swiatlo','glow')
    g.obj(); g.b(x+.7,y,1.9,1.9,1.5,1.5,'kanalj'); g.b(x+.1,y,2.6,1.5,1.3,1.8,'kanalj'); g.b(x-.35,y-.45,1.7,.45,.45,2.,'kanal'); g.b(x-.35,y+.45,1.7,.45,.45,2.,'kanal'); g.b(x-.2,y,4.1,1.2,1.1,1.1,'kanalj'); g.b(x-.55,y,4.9,1.,1.,1.,'kanal'); g.b(x-.95,y,5.6,.65,.65,.9,'kanal'); g.b(x-1.15,y,6.4,.4,.45,.3,'kmurc')
    for q in(-.4,.4): g.b(x+.15,y+q,5.3,.65,.3,.5,'kanalc')
    g.b(x+1.9,y,2.,1.6,.7,.7,'kanal'); g.b(x+2.6,y,2.3,.7,.6,.9,'kanalc'); g.b(x+.2,y-.1,3.9,1.3,1.35,.3,'l3swj'); g.swiatlo(x,y-1.8,3.)
def traba(g,x,y):                             # wielka tuba wyrasta z ziemi jak kwiat
    g.obj(); kr_(g,x,y,0,2.6,.5,'l3dab'); kr_(g,x,y,.4,1.2,1.2,'zlotoc'); kr_(g,x+.1,y,1.5,1.6,1.2,'zloto'); kr_(g,x+.2,y,2.6,2.2,.7,'zloto'); kr_(g,x+.3,y,3.2,3.2,.6,'zloto'); kr_(g,x+.3,y,3.75,4.1,.35,'zlotoc'); kr_(g,x+.3,y,4.02,3.2,.12,'tusz')
    g.b(x-1.3,y-.2,.6,.6,.6,2.2,'zlotoc'); g.b(x-.8,y-.2,2.6,1.5,.6,.5,'zlotoc'); [g.b(x-1.3+i*.0,y-.75-i*.45,1.3+i*.4,.4,.5,.3,'papier') for i in range(3)]; g.b(x+1.,y-.9,3.4,.9,.5,.9,'mechj'); g.b(x+.9,y-.6,4.1,.5,.5,.5,'czerj')
def lawka(g,x,y,r=0):                         # ława z połówki pnia dla publiczności
    g.obj()
    with g.at(x,y,0,r): [g.b(q,0,0,.7,1.1,.7,'l3kora') for q in(-1.4,1.4)]; g.b(0,0,.7,4.2,1.2,.4,'pien'); g.b(0,0,1.1,4.,1.,.1,'skoraj'); g.b(1.2,.1,1.2,.8,.7,.1,'mechj'); g.b(-.9,-.1,1.2,.7,.5,.08,'papier')
def ksiezyc(g,x,y):                           # papierowy księżyc na tyczce: świeci zamiast latarni
    g.obj(); g.b(x+.9,y,0,.4,.4,5.4,'l3kora'); g.b(x+.1,y,5.1,2.,.3,.3,'l3kora'); g.b(x-.7,y,4.6,.1,.1,.6,'tusz')
    for a,b,w,h in((0,2.3,1.5,.55),(-.45,2.7,1.1,1.6),(0,4.1,1.5,.55),(.5,2.45,.7,.4),(.5,4.15,.7,.4)): g.b(x-.7+a,y,b,w,.5,h,'blyskj','glow')
    g.b(x-1.05,y-.28,3.6,.25,.1,.3,'tusz'); g.swiatlo(x-.7,y-.5,5.)
# p2
def maszyna(g,x,y):                           # maszyna do szycia wielka jak dom, spod igły wychodzi wzorzysta tkanina
    g.obj(); g.b(x,y,0,12.,5.,1.1,'pien'); g.b(x,y,1.1,11.4,4.6,.6,'latarnia'); g.b(x,y-2.32,1.25,11.,.1,.2,'zloto')
    g.b(x+4.2,y+.3,1.7,2.6,2.8,5.,'latarnia'); g.b(x-.4,y+.3,5.6,9.6,2.2,2.2,'latarnia'); g.b(x-.2,y+.3,7.7,8.,1.7,.5,'mrokj'); g.b(x-4.6,y+.3,3.9,2.2,2.2,3.,'latarnia'); g.b(x-4.6,y+.3,2.4,.5,.5,1.6,'stal'); g.b(x-4.6,y+.3,1.7,.22,.22,1.2,'stalj'); g.b(x-4.6,y-.1,1.75,1.4,1.2,.2,'stal')
    for a,b,w,h in((-1.6,6.3,3.4,.2),(-1.6,6.9,2.4,.2),(1.4,6.3,.3,.8),(4.2,3.,1.4,.2),(4.2,4.,1.,.2),(4.2,2.4,.3,1.8),(-3.4,6.3,.3,.8)): g.b(x+a,y-.85 if a<4 else y-1.15,b,w,.12,h,'zloto')
    g.obj()
    for q in((2.2,.9),(.9,2.2),(1.8,1.8)): g.b(x+5.9,y+.3,6.2-q[1]/2*1.4,.5,q[0]*1.4,q[1]*1.4,'stal')
    g.b(x+6.2,y+.3,5.9,.4,.6,.6,'zloto'); kr_(g,x+1.8,y+.3,8.2,1.5,.3,'pien'); kr_(g,x+1.8,y+.3,8.5,1.2,1.3,'czer'); kr_(g,x+1.8,y+.3,9.8,1.5,.3,'pien'); g.b(x-1.4,y-.2,8.9,6.2,.1,.1,'czer'); g.b(x-4.5,y-.1,6.9,.1,.1,2.1,'czer')
    g.obj()
    for i in range(6): g.b(x-4.6+i%2*.1,y-2.2-i*.75,max(.12,1.7-i*.55),3.2,.9,.22 if i>2 else .5,('l3ptkr','l3ptkf','l3ptkz')[i%3])
    [g.b(x+q,y-1.2,0,.9,.9,1.2,'l3kora') for q in(-5,5)]; g.b(x+1.,y-2.4,2.9,.1,.1,.1,'zloto'); g.b(x+4.2,y-1.2,5.4,.9,.14,.9,'swiatlo','glow'); g.swiatlo(x+3.4,y-2.6,5.)
def szafa(g,x,y):                             # szafa w lesie: drzwi otwarte, w środku suknie
    g.obj(); g.b(x,y+.5,0,4.6,1.9,5.6,'l3kora'); g.b(x,y+.4,5.6,5.1,2.2,.5,'pien'); g.b(x,y+.2,6.1,2.,1.2,.5,'pien'); g.b(x,y-.5,.4,3.9,.12,4.9,'tusz'); g.b(x,y-.55,4.9,3.7,.2,.16,'stalj')
    for i,k in enumerate(('l3ptkr','guzik','l3ptkz','fiolet')): a=x-1.4+i*.93; g.b(a,y-.7,3.6,.7,.4,1.2,k); g.b(a,y-.75,1.2+i%2*.4,.85,.45,2.6-i%2*.4,k); g.b(a,y-.95,3.4,.75,.1,.2,'papier')
    for q in(-1,1): g.b(x+q*2.9,y-1.,.3,.35,1.9,5.1,'pien'); g.b(x+q*2.7,y-1.7,2.6,.2,.25,.35,'zloto')
def szpula(g,x,y,k='czer',lez=0):             # szpulka nici większa od kotka
    g.obj()
    if lez:
        with g.at(x,y,0,24):
            for q in(-1.35,1.35):
                for a,b in((2.4,1.3),(1.3,2.4),(2.,2.)): g.b(q,0,1.2-b/2,.4,a,b,'skoraj')
            for a,b in((1.8,1.),(1.,1.8),(1.5,1.5)): g.b(0,0,1.2-b/2,2.4,a,b,k)
            g.b(1.58,0,.95,.08,.5,.5,'tusz'); [g.b(-.8+i*.55,-.92,.9,.1,.1,.6,'papier') for i in range(4)]; g.b(-2.4,-1.4,.05,2.6,.16,.12,k)
    else:
        kr_(g,x,y,0,2.8,.45,'skoraj'); kr_(g,x,y,.45,2.1,2.1,k); [kr_(g,x,y,.75+i*.6,2.2,.12,'papier' if i%2 else 'tusz') for i in range(3)]; kr_(g,x,y,2.5,2.8,.45,'skoraj'); kr_(g,x,y,2.95,.8,.06,'tusz'); g.b(x+1.5,y-1.1,0,.16,.16,2.2,k); g.b(x+1.7,y-1.8,.02,.16,1.5,.12,k)
def manekin(g,x,y,k='l3ptkr',r=0):            # krawiecki manekin z niedokończoną suknią i centymetrem
    g.obj()
    with g.at(x,y,0,r):
        for a in(0,90): 
            with g.at(0,0,0,a+45): g.b(0,0,0,1.7,.25,.25,'pien')
        g.b(0,0,.2,.25,.25,1.1,'pien'); kr_(g,0,0,1.,2.3,.8,k); kr_(g,0,0,1.8,1.8,.6,k); kr_(g,0,0,2.4,1.2,.4,'krem'); kr_(g,0,0,2.8,1.7,1.3,'krem'); g.b(0,-.75,2.8,.12,.1,1.3,'skora'); kr_(g,0,0,4.1,.7,.5,'krem'); kr_(g,0,0,4.6,.85,.25,'pien'); g.b(-.55,-.6,2.9,.22,.3,1.3,'blysk'); g.b(.45,-.72,3.3,.5,.2,.5,k); g.b(.9,-.3,1.,.1,.1,.9,'stalj')
def poduszka(g,x,y):                          # poduszeczka na igły z kolorowymi główkami
    g.obj(); kr_(g,x,y,0,3.2,.8,'czerc'); kr_(g,x,y,.6,3.6,.8,'czer'); kr_(g,x,y,1.4,2.6,.45,'czer'); g.b(x,y,1.85,.8,.8,.14,'guzik'); [g.b(x+a,y+b,.7,.14,.14,1.1,'czerc') for a,b in((-1.4,-.8),(1.4,-.8),(0,-1.75))]
    g.obj(.3)
    for a,b,h,k in((-.8,.2,2.6,'papier'),(.9,.4,3.1,'blysk'),(.3,-.8,2.3,'niebj'),(-.4,.9,3.4,'czerj'),(1.2,-.4,2.,'zielj')): g.b(x+a,y+b,1.5,.1,.1,h-1.5+.6,'stalj'); g.b(x+a,y+b,h+.6,.42,.42,.4,k)
def nozyce(g,x,y):                            # nożyce wbite w ziemię
    g.obj(); g.b(x,y,0,1.6,1.2,.35,'l3kora')
    for q in(-1,1):
        for i in range(5): g.b(x+q*(.75-i*.17),y+q*.12,.2+i*.75,.5,.2,.8,'stalj' if q>0 else 'stal')
        for i in range(3): g.b(x-q*(.15+i*.3),y+q*.12,3.9+i*.45,.5,.3,.55,'czer')
        g.b(x-q*1.3,y+q*.12,5.1,1.5,.35,.35,'czer'); g.b(x-q*1.3,y+q*.12,6.3,1.3,.35,.35,'czer'); [g.b(x-q*1.3+e*.65,y+q*.12,5.3,.32,.35,1.1,'czer') for e in(-1,1)]
    g.b(x,y-.12,3.65,.45,.5,.45,'zloto')
def sznurp(g,x,y):                            # sznur z praniem: skarpeta, serweta i maleńki sweter na osiem łap
    g.obj(); [g.b(x+q*2.3,y,0,.35,.35,3.6,'l3kora') for q in(-1,1)]; [g.b(x+q*2.3,y,3.3,.35,1.,.25,'l3kora') for q in(-1,1)]; g.b(x,y,3.3,4.6,.1,.1,'papier')
    g.b(x-1.5,y,2.1,.5,.2,1.2,'l3ptkf'); g.b(x-1.3,y,1.8,.8,.2,.45,'l3ptkf'); g.b(x-1.5,y,2.9,.55,.22,.2,'papier'); g.b(x-.1,y,1.9,1.3,.2,1.4,'l3ptkr'); [g.b(x-.1+q*(.75+.1*i),y,2.9-i*.33,.6,.18,.2,'l3ptkr') for q in(-1,1) for i in range(4)]; g.b(x-.1,y-.12,2.4,.5,.06,.5,'papier'); g.b(x+1.5,y,2.2,.9,.12,1.1,'papier'); [g.b(x+1.2+i*.3,y,2.05,.14,.12,.2,'papier') for i in range(3)]
def guziki(g,x,y,k='czer'):                   # wielkie guziki na ściółce
    g.obj(.3); kr_(g,x,y,0,1.5,.25,k); kr_(g,x,y,.25,1.1,.06,'tusz'); kr_(g,x,y,.25,1.,.08,k); [g.b(x+a*.2,y+b*.2,.33,.16,.16,.04,'tusz') for a in(-1,1) for b in(-1,1)]; kr_(g,x+1.2,y-.5,0,.8,.2,'krem'); g.b(x+1.2,y-.5,.2,.14,.3,.04,'tusz')
def atlas(rz):
    ob=lambda f,*l:[(lambda q:lambda g,x,y:f(g,x,y,*q))(q if isinstance(q,tuple) else(q,)) for q in l]
    rz('muszla',muszla); rz('pianino',*ob(pianino,-14)); rz('pulpit',*ob(pulpit,0,14)); rz('posagW',posagW); rz('traba',traba); rz('lawka',*ob(lawka,0,90)); rz('ksiezyc',ksiezyc)
    rz('maszyna',maszyna); rz('szafa',szafa); rz('szpula',*ob(szpula,('czer',0),('guzik',1),('fiolet',0))); rz('manekin',*ob(manekin,('l3ptkr',12),('l3ptkz',-16))); rz('poduszka',poduszka); rz('nozyce',nozyce); rz('sznurp',sznurp); rz('guziki',*ob(guziki,'czer','guzik'))
def nis(f): return lambda g,x,y,h: f(g,x,y,h) if wolno(x,y,.6) else None
BIOM=dict(ziemia=ziemia,spod=spod,drobne=drobne,fuga='l3iglyc',kreska='l3dab',rozstaw=3.7,prog=6.6,
    drzewa=[(5,swierk),(2.4,dab),(.7,suche)],
    niskie=[(3,nis(lambda g,x,y,h:krzew(g,x,y,min(h/1.4,g.los([.9,1.1,1.3]))))),(1.3,nis(lambda g,x,y,h:glaz(g,x,y,min(h/1.7,g.los([.7,.9,1.1]))))),(2.2,nis(lambda g,x,y,h:paproc(g,x,y,g.los([1.,1.3])))),(.6,nis(lambda g,x,y,h:huby(g,x,y,min(h/1.2,.9)))),(.5,nis(lambda g,x,y,h:krzew(g,x,y,min(h/1.4,1.),'niebc')))])
if __name__=='__main__':
    U.sprawdz(); SK=dict(w=3,v=4,j=2,p=3,b=2,m=1,s=2,z=3,t=3,N=1); print('grup',sum(map(len,GRUPY.values())),'potworów',sum(SK[z]*len(m) for z,m in GRUPY.items())); U.zapisz(KLIENT+'/UkladLas3.luau')
