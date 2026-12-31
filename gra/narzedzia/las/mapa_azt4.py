# Azt 4: SMOKING MOUNTAIN. Czarne szkło, potoki lawy, kominki z parą i tarasy niebieskiej agawy na zboczu góry, która mruczy.
# Rzeczy do losowych plansz: atlas(rz). Poziom 1 = pola agawy, poziom 2 = szklane pola obsydianu, poziom 3 = krater.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
ZIE=('a4zie a4ziec a4sc a4scc a4pop a4popc a4obs a4obsc a4obsj a4baz a4bazc a4bazj a4lawc aztcync','a4sc a4scc a4obsj a4lawc aztcync','a4popc','a4bazc',['swiatlo','a4lawr'],'a4law a4lawj')
try:                                    # poza Blenderem (mapka, sucho) potrzebne są tylko barwy ziemi
    from swiat import M
    from mathutils import Matrix
except ImportError: pass
class pochyl:                           # klocek pochylony: obrót wokół osi y (kat) i x (kx)
    def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
    def __enter__(s): M.append(M[-1]@s.m)
    def __exit__(s,*a): M.pop()
OB=('a4obs','a4obsj','a4obsc')
def lisc(g,x,y,z,a,dl,sz,c,c2,kat=52,kol='tusz'):  # gruby liść agawy: dwa odcinki do góry i kolec
    with g.at(x,y,z,a), pochyl(.1,0,0,90-kat):
        g.b(0,0,0,.26,sz,dl*.55,c); g.b(-.1,0,dl*.5,.2,sz*.62,dl*.36,c2); g.b(-.14,0,dl*.84,.12,.14,dl*.2,kol)
def agawa(g,x,y,k=1.,c=('a4aga','a4agaj','a4agac'),nowa=True):
    if nowa: g.obj()
    r0=g.R()*40
    for i in range(8): lisc(g,x,y,.05*k,i*45+r0,1.75*k,.56*k,c[i%2*2],c[0],30)
    for i in range(6): lisc(g,x,y,.2*k,i*60+r0+20,1.7*k,.5*k,c[0],c[1],55)
    for i in range(3): lisc(g,x,y,.3*k,i*120+r0,1.6*k,.44*k,c[1],c[1],76)
def agawaK(g,x,y,h=6.):                 # agawa kwitnie raz w życiu: maszt z żółtymi kępami
    agawa(g,x,y,1.15); g.b(x,y,.6,.36,.36,h-1.6,'a4kakj'); g.b(x,y,h-1.2,.28,.28,1.4,'a4kakj')
    for i in range(6):
        z=h-2.6+i*.55; a=i*2.2; r=1.25-.16*i
        with g.at(x,y,z,math.degrees(a)): g.b(r*.5,0,0,r,.16,.16,'a4kak'); g.b(r,0,.05,.8,.72,.34,'a4sia'); g.b(r,0,.34,.5,.5,.2,'aztslo')
    g.b(x,y,h,.7,.7,.5,'aztslo')
def rzadek(kw,nr):                      # pole agawy w kawałkach 2 na 2 klocki; kw = wysoka kwitnąca
    def d(g,x,y):
        g.obj(.3)
        with g.at(x,y,0,nr*13): agawa(g,0,0,.74+.08*(nr%3),nowa=False)
        if kw and nr%2: g.b(x,y,.4,.22,.22,2.,'a4kakj'); [g.b(x+u,y+v,1.7+w,.5,.5,.4,c) for u,v,w,c in((.3,0,0,'a4sia'),(-.3,.1,.35,'aztslo'),(0,-.2,.7,'a4sia'))]
    return d
def opuncja(g,x,y,k=1.):                # placki kaktusa z różowymi owocami
    g.obj()
    for u,v,z,w,h,a in((0,0,0,1.3,1.5,20),(.6,.1,1.2,1.1,1.3,-24),(-.6,-.1,1.1,1.,1.2,50),(.9,.2,2.2,.8,.9,10),(-.2,.1,2.,.8,1.,-40)):
        with g.at(x+u*k,y+v*k,z*k,a,k): g.b(0,0,0,w*.7,.36,h,'a4kak'); g.b(0,0,h*.16,w,.36,h*.66,'a4kak'); g.b(0,-.02,h*.3,w*.5,.42,h*.4,'a4kakj')
    for u,z,c in((.8,2.6,'aztroz'),(-.7,2.4,'aztcyn'),(1.2,3.1,'aztroz'),(-.1,3.,'aztroz')): g.b(x+u*k,y,z*k,.34*k,.34*k,.4*k,c)
def swieca(g,x,y,h=5.):                 # kaktus świecznik
    g.obj(); g.b(x,y,0,1.,1.,h,'a4kakc')
    for q in(-1,1): g.b(x+q*.36,y,0,.2,1.08,h-.1,'a4kak'); g.b(x,y+q*.36,0,1.08,.2,h-.1,'a4kak')
    g.b(x,y,h,.7,.7,.25,'a4kakj'); g.b(x+.1,y-.1,h+.2,.4,.4,.3,'aztroz')
    for q,z,w in((-1,.34,1.6),(1,.5,1.3)):
        if h>3.4: g.b(x+q*.9,y,h*z,1.1,.6,.6,'a4kakc'); g.b(x+q*1.3,y,h*z,.66,.66,w,'a4kak'); g.b(x+q*1.3,y,h*z+w,.44,.44,.2,'a4kakj')
def spalone(g,x,y,h=6.,k=1.):           # spalone drzewo, w pęknięciach jeszcze się żarzy
    g.obj(); u=v=0; n=max(3,int(h*.62/.8))
    for i in range(n): w=(1.2-.55*i/n)*k; g.b(x+u,y+v,i*.8,w,w,.84,'a4weg' if i%2 else 'a4bazc'); u+=g.los([-.14,.05,.16])*k; v+=.05
    g.b(x-.1,y-.6*k,.5,.2,.1,1.4,'a4law','glow'); g.b(x+.6*k,y,.9,.1,.2,1.2,'a4lawr','glow')
    for i,(a,z,dl) in enumerate(((20,.5,2.2),(150,.62,2.),(265,.74,1.6),(80,.9,1.3),(210,.98,1.2))):
        with g.at(x+u*z,y+v*z,n*.8*z,a): 
            for q in range(3): g.b((.3+q*.55)*dl/1.6*k,0,q*.42*k,.8*k,(.42-.1*q)*k,(.5-.08*q)*k,'a4weg' if q%2 else 'a4baz')
            g.b(1.5*dl/1.6*k,0,1.2*k,.3*k,.3*k,.3,'a4lawj' if i%2 else 'a4law','glow')
def slupy(g,x,y,h=5.,k=1.):             # bazaltowe słupy jak plaster miodu
    g.obj()
    for i,(u,v,q) in enumerate(((0,0,1.),(1.1,.4,.74),(-1.05,.5,.86),(.5,-1.05,.5),(-.6,-.95,.62),(.4,1.3,.92),(-1.6,-.5,.36),(1.7,-.7,.3))):
        hh=max(.5,h*q); c=('a4baz','a4bazj','a4bazc')[i%3]; X,Y=x+u*k,y+v*k; g.b(X,Y,0,1.06*k,.6*k,hh,c); g.b(X,Y,0,.7*k,1.06*k,hh,c); g.b(X,Y,hh,.7*k,.7*k,.1,'a4popj')
def iglica(g,x,y,h=5.,k=1.):            # odłamy obsydianu: ostre, z jasną krawędzią
    g.obj()
    for i,(u,v,q,a,kt) in enumerate(((0,0,1.,20,4),(.9,.3,.62,60,-16),(-.9,.1,.7,-10,15),(.2,-.9,.42,35,-9),(-.5,.9,.5,80,10))):
        hh=h*q
        with g.at(x+u*k,y+v*k,0,a), pochyl(0,0,-.1,kt):
            for p,w in enumerate((1.,.8,.56,.3)): g.b(0,0,p*hh/4,w*k,w*.66*k,hh/4+.03,('a4obsj','a4obs')[(p+i)%2]); g.b(w*.3*k,-w*.34*k,p*hh/4,w*.26*k,.08,hh/4-.04,('a4obsb','a4lusj')[(p+i)%2])
def okruchy(g,x,y,n=6):                 # odłamki szkła na ziemi, bez kolizji
    g.obj(.3)
    for i in range(n):
        a=i*2.4; r=.3+.28*i
        with g.at(x+r*math.cos(a),y+r*math.sin(a),0,a*50), pochyl(0,0,0,g.los([-24,0,30])): g.b(0,0,0,.42,.26,.3+.3*(i%2),OB[i%3]); g.b(.16,-.1,.05,.08,.08,.3,'a4obsb')
def glaz(g,x,y,k=1.):                   # bazaltowy głaz ze szparą, w której świeci lawa
    g.obj(); g.b(x,y,0,2.2*k,1.7*k,1.*k,'a4bazc'); g.b(x,y,0,1.7*k,2.2*k,1.1*k,'a4baz'); g.b(x+.2*k,y+.1*k,1.*k,1.5*k,1.4*k,.7*k,'a4bazj'); g.b(x-1.3*k,y-.8*k,0,.8*k,.7*k,.5*k,'a4baz')
    if g.R()<.6: g.b(x-.2*k,y-1.12*k,.2*k,.9*k,.06,.16*k,'a4law','glow'); g.b(x+.2*k,y-1.12*k,.34*k,.2*k,.07,.5*k,'a4lawj','glow'); g.b(x+1.12*k,y+.2*k,.3*k,.06,.8*k,.16*k,'a4law','glow')
def pumeks(g,x,y,k=1.): g.obj(); g.b(x,y,0,1.3*k,1.*k,.7*k,'a4popj'); g.b(x,y,0,1.*k,1.3*k,.6*k,'a4pop'); g.b(x+.2*k,y-.1,.6*k,.7*k,.6*k,.4*k,'a4popj'); g.b(x-.3*k,y-.52*k,.3*k,.2*k,.06,.2*k,'a4popc')
def stozek(g,x,y,k=1.,sia=True,jas=True):   # kominek: stożek z siarkową obwódką i żarem w środku
    g.obj()
    for i,(w,c) in enumerate(((3.2,'a4bazc'),(2.6,'a4baz'),(2.1,'a4bazj'),(1.7,'a4baz'))): g.b(x,y,i*.62*k,w*k,w*.62*k,.66*k,c); g.b(x,y,i*.62*k,w*.62*k,w*k,.66*k,c); g.b(x,y,i*.62*k,w*.86*k,w*.86*k,.65*k,c)
    z=2.5*k
    for i in range(6): a=i*math.pi/3; g.b(x+.62*k*math.cos(a),y+.62*k*math.sin(a),z-.1,.5*k,.5*k,(.3+.16*(i%2))*k,'a4sia' if sia else 'a4bazj')
    g.b(x,y,z-.04,.9*k,.9*k,.12,'a4lawj','glow')
    for u,v,h in((-1.2,-.8,.9),(1.1,-.6,1.2),(.2,-1.2,.5)): g.b(x+u*k,y+v*k,0,.4*k,.4*k,h*k,'a4siac' if sia else 'a4popc')
    if jas: g.swiatlo(x,y-1,3.4*k,'a4lawr')
def para(g,x,y,z,k=1.):                 # zastygły kłąb pary
    for u,v,w,q in((0,0,0,1.),(.3,.1,.8,1.3),(-.2,0,1.7,1.),(.4,.2,2.4,.7)): g.b(x+u*k,y+v*k,z+w*k,1.1*q*k,.8*q*k,.8*k,'a4par'); g.b(x+u*k,y+v*k,z+w*k+.08,.8*q*k,1.1*q*k,.7*k,'papier')
def gejzer(g,x,y): stozek(g,x,y,.8); g.obj(.3); para(g,x,y,2.3,.8)
def jezor(g,x,y,k=1.):                  # zastygły jęzor lawy: skorupa i świecące szpary
    g.obj(.3)
    for i in range(5):
        with g.at(x-2.4*k+i*1.2*k,y+.4*math.sin(i*1.3),0,(i*37)%50-20): g.b(0,0,0,1.5*k,1.9*k-.2*abs(i-2),.1,'a4lawc' if i%2 else 'a4law','glow' if i%2==0 else 'plain'); g.b(.1,.1,.1,1.1*k,1.3*k-.2*abs(i-2),.12,'a4bazc'); g.b(-.2,-.1,.2,.6*k,.7*k,.06,'a4baz')
def zyla(g,x,y):                        # pęknięcie w ziemi z żarem
    g.obj(.3); u=v=0
    for i in range(6):
        a=(g.R()-.5)*1.4
        with g.at(x+u,y+v,0,math.degrees(a)): g.b(.35,0,0,.8,.3,.04,'a4lawc'); g.b(.35,0,.04,.7,.14,.02,'a4lawj' if i%2 else 'a4law','glow')
        u+=.7*math.cos(a); v+=.7*math.sin(a)
def popiol(g,x,y,k=1.): g.obj(.3); g.b(x,y,0,1.8*k,1.3*k,.24,'a4pop'); g.b(x,y,0,1.3*k,1.8*k,.22,'a4popc'); g.b(x+.1,y,.22,.9*k,.8*k,.22,'a4popj')
def trawka(g,x,y): g.obj(.3); [g.b(x+u,y+v,0,.12,.12,h,c) for u,v,h,c in((-.2,0,.5,'a4siac'),(0,.1,.8,'a4sia'),(.2,-.05,.55,'a4siac'),(.05,-.2,.4,'a4kakj'))]
def kwiat(g,x,y): g.kwiat(x,y,g.los(['aztroz','aztslo','papier','a4lawr']))
def twarz(g,x,y,z,s,k,kj,e,rot=0,ogien=False):   # maska kota na ścianie, patrzy na -y
    with g.at(x,y,z,rot):
        g.b(0,0,0,2*s,.5,1.5*s,k); g.b(0,-.12,1.12*s,1.9*s,.5,.3*s,kj)
        for q in(-1,1):
            g.b(q*.72*s,0,1.45*s,.5*s,.5,.5*s,k); g.b(q*.48*s,-.3,.68*s,.5*s,.14,.4*s,kj); g.b(q*.48*s,-.36,.72*s,.34*s,.1,.3*s,e,'glow' if ogien else 'plain'); g.b(q*.44*s,-.42,.72*s,.1*s,.08,.3*s,'tusz')
        g.b(0,-.34,.42*s,.5*s,.36,.3*s,kj); g.b(0,-.24,.06*s,1.2*s,.2,.3*s,'a4lawj' if ogien else 'tusz','glow' if ogien else 'plain')
        for q in(-.42,-.14,.14,.42): g.b(q*s,-.36,(.0 if abs(q)>.3 else .18)*s,.14*s,.1,(.34 if abs(q)>.3 else .18)*s,'a4obsb')
def posag(g,x,y,h=6.):                  # bożek góry: kot z bazaltu z ogniem w paszczy i misą na głowie
    g.obj(); g.b(x,y,0,4.2,3.4,.7,'a4bazc'); g.b(x,y,.7,3.4,2.8,h*.42,'a4baz')
    for q in(-1,1): g.b(x+q*1.1,y-1.6,.7,.9,1.,.8,'a4bazj'); g.b(x+q*1.1,y-2.02,.7,.7,.2,.3,'a4obsb'); g.b(x+q*1.9,y,.7,.5,2.2,h*.3,'a4bazj')
    twarz(g,x,y-1.,h*.42+.4,1.7,'a4baz','a4bazj','a4lawj',0,True); g.b(x,y+.2,h*.42+.4,3.2,2.2,2.6,'a4baz')
    z=h*.42+3.; g.b(x,y,z,2.6,2.2,.4,'a4bazc'); g.b(x,y,z+.4,1.8,1.6,.5,'a4law','glow'); g.b(x,y,z+.8,1.1,1.,.7,'a4lawj','glow'); g.b(x,y,z+1.4,.5,.5,.5,'a4lawb','glow'); g.swiatlo(x,y-2.4,5.4,'a4lawr')
def misa(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,.9*k,.9*k,1.1*k,'a4bazc'); g.b(x,y,1.1*k,1.8*k,1.8*k,.44*k,'a4obsj'); g.b(x,y,1.5*k,1.3*k,1.3*k,.4*k,'a4law','glow'); g.b(x,y,1.8*k,.8*k,.8*k,.6*k,'a4lawj','glow'); g.b(x+.1,y,2.3*k,.4*k,.4*k,.5*k,'a4lawb','glow'); g.swiatlo(x,y,3.8,'a4lawr')
def lustro(g,x,y,r=1.9,rot=0):          # okrągłe lustro z obsydianu w kamiennej ramie
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,3.,1.4,.6,'a4bazc'); g.b(0,.1,.5,1.6,.9,.5,'a4baz')
        for i in range(12):
            with pochyl(0,0,r+.9,i*30): g.b(0,0,r*.86,r*.56,.7,.42,('aztjad','aztcyn','aztkuk')[i%3])
        for w,h in((2*r*.86,r*1.),(r*1.,2*r*.86),(1.5*r,1.5*r)): g.b(0,-.08,r+.9-h/2,w,.5,h,'a4lus')
        g.b(-.4*r,-.36,r+1.2,.18,.06,r*.8,'a4lusj'); g.b(-.2*r,-.36,r+1.,.1,.06,r*.5,'a4lusj'); g.b(.45*r,-.36,r+.3,.3*r,.06,.12,'a4obsb')
        for q in(-1,1): g.b(q*r*.72,0,2*r+.6,.6,.6,.7,'a4bazj')
def stolO(g,x,y):                       # warsztat: łupanie obsydianu
    g.obj(); g.b(x,y,0,3.2,1.8,1.1,'a4baz'); g.b(x,y,1.1,3.5,2.,.2,'a4popj')
    with g.at(x-.7,y,1.3,20): g.b(0,0,0,1.,.8,.8,'a4obs'); g.b(.2,-.1,.7,.6,.5,.3,'a4obsj')
    for u,a in((.5,10),(1.,-14),(1.4,24)):
        with g.at(x+u,y-.2,1.3,a): g.b(0,0,0,.22,1.,.12,'a4obsj'); g.b(0,-.5,0,.12,.3,.1,'a4obsb')
    g.b(x-1.9,y-1.2,0,.7,.7,.4,'a4obs'); g.b(x+1.9,y-1.,0,.5,.6,.3,'a4obsj'); g.b(x+.4,y-1.6,0,.4,.4,.24,'a4obsj')
def piec(g,x,y):                        # dół do pieczenia agawy: kopiec, dym i piñas
    g.obj()
    for i,(w,c) in enumerate(((4.2,'a4zie'),(3.4,'a4ziec'),(2.4,'a4zie'))): g.b(x,y,i*.6,w,w*.7,.64,c); g.b(x,y,i*.6,w*.7,w,.64,c)
    g.b(x,y,1.7,1.4,1.4,.3,'a4law','glow'); g.b(x,y,1.9,.8,.8,.3,'a4lawj','glow'); g.swiatlo(x,y-1,3.6,'a4lawr')
    for u,v in((-2.6,-1.),(2.5,-1.4),(-1.8,-2.2),(1.2,-2.4)): pina(g,x+u,y+v,.6)
def pina(g,x,y,k=1.):                   # serce agawy, z wyglądu wielki ananas
    g.b(x,y,0,1.3*k,1.*k,1.1*k,'a4agaj'); g.b(x,y,.05*k,1.*k,1.3*k,1.*k,'a4agaj'); g.b(x,y,1.*k,.8*k,.8*k,.4*k,'a4aga')
    for i in range(6): a=i*math.pi/3; g.b(x+.6*k*math.cos(a),y+.6*k*math.sin(a),.3*k+.3*k*(i%2),.24*k,.24*k,.24*k,'papier')
def stosP(g,x,y): g.obj(); [pina(g,x+u,y+v,.9) for u,v in((-.8,.2),(.6,.3),(-.1,-.8))]; M.append(M[-1]@Matrix.Translation((0,0,1.1))); pina(g,x,y,.8); M.pop()
def zarna(g,x,y):                       # kamienne koło na ośle, bez osła
    g.obj(); g.b(x,y,0,5.,3.4,.5,'a4bazc'); g.b(x,y,0,3.4,5.,.5,'a4bazc'); g.b(x,y,.5,4.2,2.8,.12,'a4agaj'); g.b(x,y,.5,2.8,4.2,.12,'a4agaj'); g.b(x,y,.4,.6,.6,2.4,'wieko')
    for i in range(8):
        with pochyl(x,y-1.1,1.7,i*45): g.b(0,0,.7,1.1,.7,.6,'a4popj' if i%2 else 'a4pop')
    g.b(x,y-1.1,1.4,.6,.9,.6,'a4baz'); g.b(x,y-1.,1.6,.24,3.4,.24,'wieko')
def chata(g,x,y,h=5.):                  # chata zbieraczy agawy: glina i strzecha
    g.obj(); g.b(x,y,0,5.,4.,.4,'a4popj'); g.b(x,y,.4,4.4,3.4,2.4,'aztglinj'); g.b(x,y-1.74,.4,1.3,.1,1.9,'tusz'); g.b(x,y-1.8,2.3,1.7,.2,.24,'wieko'); g.b(x+1.4,y-1.74,1.3,.8,.1,.8,'tusz'); g.b(x+2.24,y+.2,1.3,.1,.9,.8,'tusz'); g.b(x,y-1.76,.4,4.4,.1,.4,'aztcyn')
    n=5
    for i in range(n): q=1-i/(n+.4); g.b(x,y,2.7+i*(h-2.7)/n,5.6*q,4.6*q,(h-2.7)/n+.06,'a4sia' if i%2 else 'a4siac')
    g.b(x-1.8,y-2.,.4,.8,.8,.9,'aztglin'); g.b(x-1.8,y-2.,1.3,.5,.5,.24,'aztglinj'); g.b(x+2.,y-2.2,0,.2,.2,2.4,'wieko'); g.b(x+2.,y-2.2,2.2,.8,.1,.5,'szaryj')
def beczki(g,x,y):
    g.obj()
    for u,v,z in((-.8,.1,0),(.8,.2,0),(0,.1,1.3)): g.b(x+u,y+v,z,1.3,1.,1.3,'wieko'); g.b(x+u,y+v,z,1.,1.3,1.3,'wieko'); g.b(x+u,y+v,z+.2,1.36,1.06,.16,'a4bazc'); g.b(x+u,y+v,z+.9,1.36,1.06,.16,'a4bazc'); g.b(x+u,y+v,z+1.28,.9,.9,.05,'skrzynia')
def dzbany(g,x,y):
    g.obj()
    for u,v,k,c in((-.7,.2,1.,'aztglin'),(.7,0,.8,'aztglinj'),(0,-.7,.6,'aztcync')):
        for z,w in((0,.8),(.35,1.2),(.8,1.2),(1.2,.7)): g.b(x+u*1.,y+v,z*k,w*k,w*.8*k,.42*k,c); g.b(x+u,y+v,z*k,w*.8*k,w*k,.42*k,c)
        g.b(x+u,y+v,1.6*k,.8*k,.8*k,.16,c); g.b(x+u,y+v,1.7*k,.5*k,.5*k,.05,'tusz'); g.b(x+u,y+v,.6*k,1.24*k,1.*k,.2*k,'aztkuk')
def kuznia(g,x,y):                      # piec szklarzy: ogień w paszczy, na dachu czerpak
    g.obj(); g.b(x,y,0,4.6,3.6,.6,'a4bazc'); g.b(x,y,.6,3.8,3.,3.,'a4baz'); g.b(x,y,3.6,4.2,3.4,.4,'a4bazj'); g.b(x+.7,y+.5,4.,1.5,1.5,2.2,'a4bazc'); g.b(x+.7,y+.5,6.2,1.8,1.8,.3,'a4bazj'); g.b(x+.7,y+.5,6.44,1.,1.,.1,'a4law','glow')
    g.b(x-.3,y-1.54,.9,2.,.1,1.5,'a4law','glow'); g.b(x-.3,y-1.58,.9,1.4,.1,1.,'a4lawj','glow'); g.b(x-.3,y-1.62,.9,.7,.1,.5,'a4lawb','glow'); g.b(x-.3,y-1.6,2.4,2.4,.24,.3,'aztcyn')
    for q in(-1.3,.7): g.b(x+q,y-1.6,.6,.3,.24,1.9,'aztcyn')
    g.b(x-2.7,y-.8,0,1.2,1.2,.9,'a4obs'); g.b(x-2.7,y-.8,.9,.8,.8,.5,'a4obsj'); g.swiatlo(x-.3,y-3,5,'a4lawr')
def dzwonT(g,x,y):                      # brama z wiszącym kamieniem: gdy góra mruczy, kamień dzwoni
    g.obj()
    for q in(-1.6,1.6): g.b(x+q,y,0,.8,.8,.4,'a4bazc'); g.b(x+q,y,.4,.5,.5,3.6,'aztcync')
    g.b(x,y,4.,4.4,.6,.4,'aztcync'); g.b(x,y,3.4,.14,.14,.7,'a4popj'); g.b(x,y,1.9,1.4,.7,1.5,'a4obsj'); g.b(x,y,2.1,1.,.9,1.1,'a4obs'); g.b(x-.3,y-.47,2.3,.12,.06,.7,'a4obsb')
def kolana(g,x,y,k=1.):                 # rzeźba łapy wystającej ze skały: góra jest kotem
    g.obj(); g.b(x,y+.8*k,0,3.4*k,2.*k,2.6*k,'a4baz'); g.b(x,y-.4*k,0,3.*k,2.4*k,1.7*k,'a4bazj'); g.b(x,y-1.4*k,0,3.4*k,1.4*k,1.1*k,'a4baz')
    for q in(-1.1,0,1.1): g.b(x+q*k,y-2.2*k,0,.9*k,.6*k,.9*k,'a4bazj'); g.b(x+q*k,y-2.6*k,.1*k,.4*k,.5*k,.4*k,'a4obsb')
    g.b(x-.6*k,y+.6*k,2.6*k,1.6*k,1.2*k,.4*k,'a4bazj'); g.b(x+1.52*k,y,.5*k,.06,1.2*k,.18*k,'a4law','glow')
def zebra(g,x,y): g.obj(); [g.b(x-1.6+i*.8,y,0,.34,.5,1.2+1.3*math.sin((i+1)*.55),'a4popj') for i in range(5)]; g.b(x,y+.5,0,4.2,.5,.4,'a4pop')
def czaszka(g,x,y):                     # głaz z miną
    g.obj(); g.b(x,y,0,1.8,1.5,1.4,'a4popj'); g.b(x,y,0,1.4,1.8,1.3,'a4popj'); g.b(x,y,1.3,1.2,1.2,.3,'a4pop'); [g.b(x+q*.4,y-.92,.6,.4,.06,.44,'tusz') for q in(-1,1)]; g.b(x,y-.94,.24,.6,.06,.16,'tusz')
def plyta(g,x,y,n=0):                   # wypolerowana płyta obsydianu w posadzce
    g.obj(.3)
    with g.at(x,y,0,n*22): g.b(0,0,0,2.8,2.8,.06,'a4obsc'); g.b(0,0,.06,2.4,2.4,.02,'a4obs'); g.b(-.4,.3,.08,.2,1.5,.02,'a4obsj'); g.b(0,.2,.08,.1,1.,.02,'a4obsb'); g.b(.6,-.5,.08,.7,.14,.02,'a4obsj')
def znak(g,x,y,n=0):                    # płyta z ogniem i kocim okiem
    g.obj(.3)
    with g.at(x,y,0,45*(n%2)): g.b(0,0,0,2.6,2.6,.06,'a4bazj'); g.b(0,0,.06,2.1,2.1,.02,'a4bazc'); g.b(0,0,.08,1.3,.7,.02,'a4lawj' if n else 'aztcyn'); g.b(0,0,.1,.24,.9,.02,'tusz')
def wejscie(g,x,y):                     # brama z obsydianu między dwiema łapami góry
    for q in(-1,1): 
        g.obj(); X=x+q*4.6; g.b(X,y+1.4,0,2.6,2.4,.7,'a4bazc'); [g.b(X,y+1.4,.7+i*1.1,2.-.1*(i%2),1.8,1.12,('a4baz','a4bazj')[i%2]) for i in range(4)]; twarz(g,X,y+.4,2.4,.86,'a4baz','a4bazj','a4lawj',0,True); g.b(X,y+1.4,5.1,2.6,2.3,.4,'a4bazc'); g.b(X,y+1.4,5.5,1.2,1.2,.4,'a4law','glow'); g.b(X,y+1.4,5.8,.7,.7,.6,'a4lawj','glow'); g.swiatlo(X,y-1,4.4,'a4lawr')
    iglica(g,x-7.,y+2.2,3.6,.9); iglica(g,x+7.,y+2.2,3.,.9); g.obj(.3); g.b(x,y-.4,0,4.4,3.2,.05,'aztcync'); g.b(x,y-.4,.05,3.8,2.6,.02,'aztkuk'); g.b(x,y-.4,.07,3.4,2.2,.02,'a4obsj')
BIOM=dict(wejscie=wejscie,fuga='a4popc',kreska='a4bazc')
def atlas(rz):
    S=lambda f,*q:[(lambda k:lambda g,x,y:f(g,x,y,*k))(k if isinstance(k,tuple) else (k,)) for k in q]
    rz('drzewo',*S(iglica,(5.,1.1),(6.4,1.2)),*S(spalone,(6.,1.),(7.6,1.15),(5.,.9)),*S(slupy,(5.4,1.1),(7.4,1.2)),*S(swieca,(5.,),(6.2,)))
    rz('iglice',*S(iglica,(3.2,.9),(4.4,1.),(2.2,.8),(5.6,1.15))); rz('slupy',*S(slupy,(3.,1.),(4.2,1.1),(5.6,1.1))); rz('spalone',*S(spalone,(4.6,.9),(6.4,1.05)))
    rz('niski',*S(glaz,.7,.9),*S(pumeks,.9,1.1),lambda g,x,y:opuncja(g,x,y,.62),lambda g,x,y:agawa(g,x,y,.7),lambda g,x,y:iglica(g,x,y,1.6,.66),lambda g,x,y:slupy(g,x,y,1.4,.7),lambda g,x,y:popiol(g,x,y,1.))
    rz('agawa',*S(agawa,.8,1.,1.15)); rz('agawak',*S(agawaK,(5.4,),(6.6,))); rz('zboze',*[rzadek(False,i) for i in range(6)]); rz('kuku',*[rzadek(True,i) for i in range(6)])
    rz('opuncja',*S(opuncja,.9,1.15,.75)); rz('swieca',*S(swieca,(3.6,),(4.8,),(2.6,))); rz('glaz',*S(glaz,1.,1.3,.8)); rz('okruchy',*S(okruchy,5,7,9,6)); rz('pumeks',*S(pumeks,.7,1.)); rz('glazl',*[lambda g,x,y:(g.obj(),g.b(x,y,-.4,1.5,1.2,.6,'a4bazc'),g.b(x,y,.1,1.1,.8,.3,'a4baz')) for _ in(0,1)])
    rz('komin',*S(stozek,(1.,),(1.3,),(.75,))); rz('gejzer',gejzer); rz('jezor',*S(jezor,1.,.8)); rz('zyla',zyla,zyla,zyla,zyla); rz('popiol',*S(popiol,.8,1.2)); rz('trawka',*ile(trawka,3)); rz('kwiat',*ile(kwiat,4))
    rz('posag',*S(posag,(6.,))); rz('misa',*S(misa,1.,.8)); rz('lustro',*[(lambda r,o:lambda g,x,y:lustro(g,x,y,r,o))(r,o) for r,o in((1.9,0),(1.6,38),(2.2,10))]); rz('stolo',stolO); rz('piec',piec); rz('stosp',stosP); rz('zarna',zarna); rz('chata',*S(chata,(5.,),(5.6,)))
    rz('beczki',beczki); rz('dzbany',dzbany); rz('kuznia',kuznia); rz('dzwont',dzwonT); rz('lapa',*S(kolana,1.,1.25)); rz('zebra',zebra); rz('czaszka',czaszka); rz('plyta',*[(lambda n:lambda g,x,y:plyta(g,x,y,n))(n) for n in(0,1,2)]); rz('znak',*[(lambda n:lambda g,x,y:znak(g,x,y,n))(n) for n in(0,1)])
