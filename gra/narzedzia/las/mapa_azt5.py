# Azt 5: TEMPLE OF THE SUN. Wnętrze i tarasy wielkiej piramidy: mury ze schodkowych bloków, złote dyski, kalendarze, wiszące ogrody i skarbce.
# Rzeczy do losowych plansz: atlas(rz). Poziom 1 = ogrody na tarasach, poziom 2 = turkusowe skarbce, poziom 3 = szczyt w cieniu zaćmienia.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
ZIE=('aztplyt aztplytc aztzie aztziec a5zl a5zlc a5tu a5tuc a5tuj a5fi a5fic a5fij aztcync aztkamc','aztplyt aztplytc a5zl a5zlc a5tuj aztkamc','aztkamc','aztmech',['swiatlo','a5kor'],'aztwoda aztwodaj')
try:                                    # poza Blenderem (mapka, sucho) potrzebne są tylko barwy ziemi
    from swiat import M
    from mathutils import Matrix
except ImportError: pass
class pochyl:
    def __init__(s,x,y,z,kat=0,kx=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(kat),4,'Y')@Matrix.Rotation(math.radians(kx),4,'X')
    def __enter__(s): M.append(M[-1]@s.m)
    def __exit__(s,*a): M.pop()
KA,KC,KJ='aztkam','aztkamc','aztkamj'
def lisc(g,x,y,z,a,dl,c,c2,sz=.9,op=.55):
    with g.at(x,y,z,a):
        zz=[.05,.14,-.32*op*dl*.55,-op*dl*.44]
        for i in range(4): g.b((i+.55)*dl/4,0,zz[i],dl/4+.16,sz*(1-.2*i),.24 if i<2 else zz[i-1]-zz[i]+.12,c if i%2 else c2)
def krag(g,x,y,z,r,h,k,**w): [g.b(x,y,z,2*r*a,2*r*b,h,k) for a,b in((1,.5),(.5,1),(.8,.8))]
def tarcza(g,x,y,z,r,gr,k): [g.b(x,y,z-r*b,2*r*a,gr,2*r*b,k) for a,b in((1,.5),(.5,1),(.8,.8))]  # koło stojące przodem do -y, z = środek
def greka(g,x,y,z,n,w,k):
    for i in range(n): X=x+(i-(n-1)/2)*w; g.b(X-w*.28,y,z,w*.2,.1,w*.72,k); g.b(X,y,z+w*.52,w*.4,.1,w*.2,k); g.b(X+w*.16,y,z+w*.22,w*.2,.1,w*.4,k); g.b(X+w*.3,y,z,w*.3,.1,w*.2,k)
def obie(g,x,y,w,f):                    # to samo na dwóch widocznych bokach bloku (przód -y i prawy +x)
    with g.at(x,y-w/2,0,0): f()
    with g.at(x+w/2,y,0,90): f()
def slonce(g,x,y,z,r,mina=True):        # złoty dysk słońca z kocim pyszczkiem
    for i in range(12):
        a=i*math.pi/6; q=r*(1.24 if i%2 else 1.1); g.b(x+q*math.cos(a),y+.06,z+q*math.sin(a)-r*.12,r*.3,.2,r*.3,'a5zl' if i%2 else 'a5zlc')
    tarcza(g,x,y,z,r,.3,'a5zlc'); tarcza(g,x,y-.08,z,r*.86,.3,'a5zl'); tarcza(g,x,y-.16,z,r*.6,.3,'a5zlj')
    if mina:
        for q in(-1,1): g.b(x+q*r*.26,y-.34,z+r*.02,r*.16,.08,r*.26,'tusz'); g.b(x+q*r*.36,y-.3,z+r*.44,r*.26,.2,r*.26,'a5zl')
        g.b(x,y-.34,z-r*.16,r*.16,.08,r*.12,'aztcyn'); g.b(x,y-.34,z-r*.3,r*.34,.08,r*.07,'tusz')
def maska(g,x,y,z,s,k,kj,e):            # kocia maska z mozaiki
    g.b(x,y,z,2*s,.4,1.7*s,k); g.b(x,y-.1,z+1.3*s,1.9*s,.4,.3*s,kj)
    for q in(-1,1): g.b(x+q*.7*s,y,z+1.6*s,.5*s,.4,.5*s,k); g.b(x+q*.7*s,y-.16,z+1.66*s,.24*s,.2,.28*s,'aztcyn'); g.b(x+q*.46*s,y-.24,z+.8*s,.54*s,.12,.42*s,'a5per'); g.b(x+q*.42*s,y-.32,z+.8*s,.22*s,.1,.42*s,e); g.b(x+q*.94*s,y-.1,z+.2*s,.24*s,.4,.8*s,'a5zl')
    g.b(x,y-.24,z+.5*s,.44*s,.2,.24*s,'aztcyn'); g.b(x,y-.2,z+.1*s,1.2*s,.14,.24*s,'tusz'); [g.b(x+q*s,y-.28,z+.12*s,.16*s,.08,.2*s,'a5per') for q in(-.42,-.14,.14,.42)]
# ---------- mury: schodkowe bloki 2 na 2 ----------
def blok(g,x,y,h=3.7,co='',w=2.):
    g.obj(); g.b(x,y,0,w,w,.5,KC); g.b(x,y,.5,w-.1,w-.1,h-1.4,KA); g.b(x,y,.5,w-.04,w-.04,.5,'aztcync'); g.b(x,y,h-.9,w+.06,w+.06,.22,'a5zlc' if co in('dysk','maska','ogien') else KC); g.b(x,y,h-.68,w-.02,w-.02,.5,KJ); g.b(x,y,h-.18,w+.04,w+.04,.18,KA)
    s=w/2; z=.7
    def lico():
        if co=='greka': g.b(0,-.02,h-1.75,1.7,.1,.74,'aztcync'); greka(g,0,-.1,h-1.7,2,.84,'aztkuk')
        elif co=='dysk': slonce(g,0,-.04,h*.5,.62,True)
        elif co=='maska': maska(g,0,-.04,z+.1,.72,'aztjad','aztjadj','a5zlj')
        elif co=='nisza': g.b(0,-.02,z,1.1,.1,1.5,'tusz'); g.b(0,-.08,z+1.5,1.4,.16,.2,'a5zl'); g.b(0,-.1,z,.5,.2,.26,'a5zlc'); g.b(0,-.12,z+.26,.34,.12,.5,'ogienj','glow'); g.swiatlo(x+.6,y-1.6,3.)
        elif co=='pasy': [g.b(0,-.03,z+i*.42,1.9,.1,.3,k) for i,k in enumerate(('a5tuc','aztkuk','aztcyn','a5tu'))]
        elif co=='kolka': [ (tarcza(g,q,-.04,h*.52,.34,.12,'aztcyn'),tarcza(g,q,-.1,h*.52,.18,.1,'a5zlj')) for q in(-.5,.5)]
        elif co=='drzwi': g.b(0,-.02,.5,1.2,.1,1.9,'tusz'); g.b(0,-.08,2.35,1.6,.2,.3,'aztcyn'); [g.b(q*.7,-.08,.5,.24,.2,1.9,KJ) for q in(-1,1)]
        else: [g.b(q,-.02,zz,.9,.06,.06,KC) for q,zz in((-.5,1.1),(.4,1.7),(-.3,2.2))]; g.b(.3,-.02,.5,.06,.06,.6,KC); g.b(-.6,-.02,1.1,.06,.06,.6,KC)
    obie(g,x,y,w-.1,lico)
    if co=='bluszcz':
        for q,d in((-.6,1.6),(-.1,2.2),(.5,1.3)): g.b(x+q,y-s,h-.2-d,.4,.2,d,'aztlis' if d>1.5 else 'aztlisj'); g.b(x+s,y+q,h-.2-d*.8,.2,.4,d*.8,'aztlisj' if d>1.5 else 'aztlis'); g.b(x+q,y-s-.1,h-.4-d,.3,.3,.3,'aztroz')
        g.b(x,y,h-.06,w*.9,w*.9,.3,'aztlis'); [g.b(x+u,y+v,h+.2,.5,.5,.3,c) for u,v,c in((-.5,-.4,'aztroz'),(.4,.3,'aztlisj'),(.5,-.5,'aztkuk'))]
    if co=='ogien': krag(g,x,y,h,.6,.3,'a5zlc'); g.b(x,y,h+.3,.8,.8,.4,'ogien','glow'); g.b(x,y,h+.6,.5,.5,.5,'ogienj','glow'); g.b(x,y,h+1.,.26,.26,.3,'zloto','glow'); g.swiatlo(x,y-1,3.6)
def stop(g,x,y,co=''):                  # niski mur: dwa stopnie tarasu
    g.obj(); g.b(x,y,0,2.,2.,.8,KA); g.b(x,y,.0,2.05,2.05,.3,'aztcync'); g.b(x,y,.8,2.04,2.04,.14,KC); g.b(x+.0,y+.12,.94,1.8,1.76,.5,KJ if co!='ciemny' else KA); g.b(x,y+.12,1.44,1.86,1.8,.12,KC)
    if co=='wzor': obie(g,x,y,2.,lambda:[g.b(q,-.03,.2,.44,.08,.44,k) for q,k in((-.6,'aztcyn'),(0,'aztkuk'),(.6,'a5tu'))])
    elif co=='trawa': g.b(x,y+.12,1.5,1.6,1.5,.16,'aztmech'); [lisc(g,x+u,y+v,1.6,a,.9,'aztlisj','aztlis',.36,.4) for u,v,a in((-.3,.2,200),(.3,0,-30),(0,.3,80),(.2,-.2,270))]; g.b(x-.4,y-.3,1.6,.3,.3,.36,'aztroz')
    elif co=='mech': g.b(x-.3,y-.95,.5,1.1,.2,.4,'aztmech'); g.b(x+.98,y+.2,.4,.12,.9,.5,'aztmechj'); g.b(x-.4,y+.3,1.52,.8,.8,.1,'aztmech')
    elif co=='schody': [g.b(x,y-1.1-i*.0,0,1.2,.3,.44,KJ) for i in(0,)]; g.b(x,y-.86,.44,1.2,.4,.52,KJ); g.b(x,y-1.02,.4,1.2,.06,.08,'aztcyn')
    elif co=='lampka': krag(g,x,y+.1,1.5,.4,.24,'a5zlc'); g.b(x,y+.1,1.74,.4,.4,.4,'ogienj','glow'); g.swiatlo(x,y-.6,2.6)
def wieza(g,x,y,h=5.6,k='aztcyn'):      # świątynka na bloku: wejście, malowany fryz, grzebień
    g.obj(); z=h-3.2; g.b(x,y,0,2.8,2.8,z,KA); g.b(x,y,z-.3,3.,3.,.3,KC); obie(g,x,y,2.8,lambda:greka(g,0,-.04,z-1.3,3,.86,KC)); g.b(x,y,z,2.3,2.3,1.3,KJ); obie(g,x,y,2.3,lambda:(g.b(0,-.03,z,.8,.08,1.,'tusz'),[g.b(q*.7,-.03,z+.3,.24,.08,.5,'a5tu') for q in(-1,1)]))
    g.b(x,y,z+1.3,2.6,2.6,.6,k); obie(g,x,y,2.6,lambda:[g.b(q*.8,-.04,z+1.42,.4,.08,.36,'a5zlj') for q in(-1,0,1)]); g.b(x,y,z+1.9,2.7,2.7,.18,KC)
    for i in range(3): g.b(x,y+.3,z+2.08+i*.4,2.-i*.5,.6,.42,KJ if i%2 else KA)
    slonce(g,x,y-.1,z+2.6,.42,False)
def plaski(g,x,y,h=.9,w=2.): g.obj(); g.b(x,y,0,w,w,h-.2,KA); g.b(x,y,h-.2,w+.04,w+.04,.2,KJ); g.b(x-.2,y-w/2,h*.3,w*.5,.06,.06,KC)
def ruina(g,x,y,k=1.):
    g.obj()
    for u,v,z,w,d,h,a in((0,0,0,1.6,1.1,.9,14),(1.1,-.6,0,.9,.8,.6,40),(-1.,-.7,0,.8,.7,.5,-20),(.1,.1,.9,.9,.8,.5,30)):
        with g.at(x+u*k,y+v*k,z*k,a,k): g.b(0,0,0,w,d,h,KA if u else KJ); g.b(0,0,h-.1,w*.98,d*.98,.12,KC if u else KA)
    g.b(x-.2*k,y-.4*k,1.3*k,.6*k,.6*k,.12,'aztmech')
# ---------- skarby i święte rzeczy ----------
def dysk(g,x,y,r=1.9):                  # wielki dysk na kamiennym stojaku
    g.obj(); g.b(x,y+.2,0,r*1.7,1.2,.5,KC); g.b(x,y+.2,.5,r*1.3,.9,.5,KA); slonce(g,x,y,r+1.15,r); g.swiatlo(x,y-1.2,r*2.2,'a5kor')
def kalendarz(g,x,y,r=2.2):             # stojący kamień z kalendarzem: pierścienie znaków
    g.obj(); g.b(x,y+.3,0,r*1.8,1.3,.6,KC); [g.b(x+q*r*.9,y+.2,.6,.5,.9,1.1,KA) for q in(-1,1)]; z=r+.8; tarcza(g,x,y,z,r,.5,KC); tarcza(g,x,y-.1,z,r*.92,.5,KA); tarcza(g,x,y-.18,z,r*.66,.5,'aztcyn'); tarcza(g,x,y-.26,z,r*.56,.5,KJ); tarcza(g,x,y-.34,z,r*.3,.5,'a5zl')
    for i in range(12): a=i*math.pi/6; g.b(x+r*.79*math.cos(a),y-.4,z+r*.79*math.sin(a)-.16,.34,.1,.34,('a5tu','aztkuk','aztcyn')[i%3])
    for i in range(4): a=i*math.pi/2+.785; g.b(x+r*.44*math.cos(a),y-.52,z+r*.44*math.sin(a)-.12,.3,.08,.3,'a5tu')
    for q in(-1,1): g.b(x+q*.18*r*.6,y-.62,z,.12,.06,.2,'tusz')
def krpl(g,x,y,r=2.6):                  # kalendarz w posadzce
    g.obj(.3); [krag(g,x,y,z,r*q,.05,k) for q,z,k in((1,0,KC),(.92,.04,KJ),(.72,.08,'aztcyn'),(.62,.1,KA),(.34,.14,'a5zlc'),(.26,.16,'a5zl'))]
    for i in range(12): a=i*math.pi/6; g.b(x+r*.82*math.cos(a),y+r*.82*math.sin(a),.09,.36,.36,.04,('a5tu','aztkuk','aztcync')[i%3])
    for i in range(4): a=i*math.pi/2; g.b(x+r*.48*math.cos(a),y+r*.48*math.sin(a),.14,.4,.4,.04,'a5tuc')
def posag(g,x,y,k=1.,zl=True,rot=45):   # siedzący kot ze złota (albo z kamienia) z pióropuszem
    a,b,c=('a5zl','a5zlj','a5zlc') if zl else (KA,KJ,KC); g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.8,2.8,.6,KC); g.b(0,0,.6,2.4,2.4,.3,KJ); g.b(0,.1,.9,1.7,1.5,1.7,a); g.b(0,-.3,.9,1.5,1.2,1.2,b); [g.b(q*.5,-.85,.9,.5,.8,.4,b) for q in(-1,1)]; g.b(0,-.2,2.5,1.9,1.6,1.3,a); g.b(0,-.4,2.6,1.6,1.4,.9,b)
        for q in(-1,1): g.b(q*.65,-.1,3.8,.5,.5,.5,a); g.b(q*.42,-1.12,2.95,.4,.08,.4,'a5tuc'); g.b(q*.42,-1.17,3.,.14,.06,.3,'tusz'); g.b(q*1.05,-.1,2.7,.2,.6,.6,'a5tu')
        g.b(0,-1.14,2.75,.24,.1,.16,'aztcyn'); g.b(0,-.75,2.2,1.4,.5,.3,'aztcyn'); g.b(0,-1.02,2.1,.4,.1,.4,'a5tuj')
        for i in range(-2,3): 
            with g.at(0,.1,3.7,0), pochyl(0,0,0,i*22): g.b(0,0,.2,.34,.24,1.5-.1*abs(i),('aztcyn','a5tu','aztkuk')[abs(i)])
def misa(g,x,y,k=1.):
    g.obj(); g.b(x,y,0,1.5*k,1.5*k,.4*k,KC); g.b(x,y,.4*k,.9*k,.9*k,1.1*k,KA); g.b(x,y,.8*k,1.*k,1.*k,.24*k,'aztcyn'); krag(g,x,y,1.5*k,.9*k,.4*k,'a5zlc'); krag(g,x,y,1.8*k,.96*k,.16*k,'a5zl'); g.b(x,y,1.9*k,1.1*k,1.1*k,.4*k,'ogien','glow'); g.b(x,y,2.2*k,.7*k,.7*k,.6*k,'ogienj','glow'); g.b(x,y,2.7*k,.34*k,.34*k,.4*k,'zloto','glow'); g.swiatlo(x,y-.6,4.6*k)
def filar(g,x,y,h=4.6,k='a5tu'):        # kolumna z pierzastym kotem
    g.obj(); g.b(x,y,0,1.7,1.7,.5,KC); g.b(x,y,.5,1.2,1.2,h-1.3,KA)
    for i in range(int((h-1.6)/.9)): z=.7+i*.9; g.b(x,y,z,1.3,1.3,.36,(k,'aztcyn','aztkuk')[i%3]); 
    g.b(x,y,h-.8,1.5,1.5,.3,'a5zl'); g.b(x,y,h-.5,1.9,1.9,.5,KJ)
def waz(g,x,y,rot=0):                   # balustrada: pierzasty kot, głowa przy ziemi
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(4): g.b(1.6-i*.8,0,0,.86,.9,2.4-i*.5,('a5tu','a5tuc')[i%2]); g.b(1.6-i*.8,0,2.4-i*.5,.7,1.,.2,('aztcyn','aztkuk')[i%2])
        g.b(-1.7,0,0,1.5,1.4,1.2,'a5tu'); g.b(-2.5,0,.1,.7,1.1,.7,'a5tuj'); [g.b(-1.9,q*.66,.7,.5,.14,.44,'a5per') for q in(-1,1)]; [g.b(-1.95,q*.74,.7,.2,.08,.44,'tusz') for q in(-1,1)]; g.b(-2.88,0,.3,.08,.9,.16,'tusz'); [g.b(-1.2,q*.5,1.2,.5,.4,.5,'a5tu') for q in(-1,1)]
        for i in range(-2,3): g.b(-.9,i*.42,.8,.2,.3,1.3-.2*abs(i),('aztcyn','aztkuk','aztroz')[abs(i)])
def skarb(g,x,y,k=1.):                  # sterta złota
    g.obj(.4); krag(g,x,y,0,1.7*k,.5*k,'a5zlc'); krag(g,x,y,.4*k,1.3*k,.5*k,'a5zl'); krag(g,x,y,.8*k,.8*k,.5*k,'a5zlj')
    for i in range(9): a=i*2.4; r=(.6+i%4*.36)*k; g.b(x+r*math.cos(a),y+r*math.sin(a),(1.15-.2*(i%4))*k,.4*k,.4*k,.2*k,'a5zlj' if i%2 else 'a5zl')
    g.b(x+.5*k,y-.6*k,.8*k,.4*k,.4*k,.5*k,'a5rub'); g.b(x-.7*k,y-.2*k,.8*k,.36*k,.36*k,.44*k,'a5tuj')
    with g.at(x-.2*k,y+.3*k,1.2*k,20): g.b(0,0,0,.7*k,.5*k,.7*k,'a5tu'); g.b(0,0,.7*k,.9*k,.7*k,.16*k,'a5zl')
def skrzynie(g,x,y):
    g.obj()
    for u,v,a,k in((0,0,12,1.),(1.6,-.7,-24,.74)):
        with g.at(x+u,y+v,0,a,k): g.b(0,0,0,1.9,1.3,.9,'aztcync'); [g.b(q*.7,0,0,.2,1.36,.92,'a5zl') for q in(-1,1)]; g.b(0,0,.9,1.7,1.1,.3,'a5zlj'); g.b(0,.75,.8,1.9,.24,1.1,'aztcync'); g.b(0,.74,1.7,2.,.3,.2,'a5zl'); g.b(0,-.68,.4,.34,.1,.4,'a5zlj')
def polka(g,x,y,rot=0):                 # regał z maskami i figurkami
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.2,0,3.2,.8,.4,KC); [g.b(q*1.5,.2,.4,.24,.8,2.8,KA) for q in(-1,1)]; [g.b(0,.2,z,3.1,.8,.16,KJ) for z in(1.5,2.9)]; g.b(0,.56,.4,3.,.1,2.6,'aztcync')
        for i,(k,e) in enumerate((('aztjad','a5zlj'),('a5zl','a5tuc'),('aztcyn','a5per'))): X=-.95+i*.95; g.b(X,.1,.4,.66,.4,.7,k); [g.b(X+q*.16,-.12,.7,.14,.06,.16,e) for q in(-1,1)]; g.b(X,-.12,.5,.3,.06,.08,'tusz')
        for i,k in enumerate(('a5tu','a5zl','aztkuk','a5rub')): g.b(-1.05+i*.7,.1,1.66,.36,.36,.5+.2*(i%2),k); g.b(-1.05+i*.7,.1,2.16+.2*(i%2),.24,.24,.24,'a5zlj')
        g.b(0,.2,3.06,1.4,.6,.4,'a5zl'); g.b(0,.2,3.4,.8,.5,.3,'a5zlj')
def dmaska(g,x,y): g.obj(); g.b(x,y+.4,0,4.2,1.2,.6,KC); maska(g,x,y+.1,.6,1.9,'aztjad','aztjadj','a5zl'); [g.b(x+i*.6,y+.3,4.4,.44,.3,1.5-.16*abs(i),('aztcyn','a5tu','aztkuk')[abs(i)%3]) for i in range(-3,4)]; g.swiatlo(x,y-1.4,3.4,'a5kor')
def tron(g,x,y):
    g.obj(); g.b(x,y,0,4.,3.4,.5,KC); g.b(x,y+.2,.5,3.4,2.8,.4,KJ); g.b(x,y+.5,.9,2.4,1.6,.8,'aztcyn'); g.b(x,y+1.4,.9,2.8,.6,3.,KA); slonce(g,x,y+1.,3.2,1.,True); [g.b(x+q*1.4,y+.4,.9,.6,1.8,1.3,'a5zl') for q in(-1,1)]; [g.b(x+q*1.4,y-.6,1.7,.7,.5,.6,'a5zlj') for q in(-1,1)]; g.b(x,y+.3,1.7,1.8,1.2,.16,'aztroz')
def oltarz(g,x,y): g.obj(); g.b(x,y,0,3.2,2.2,.4,KC); g.b(x,y,.4,2.6,1.6,.9,KA); obie(g,x,y,1.6,lambda:None); [g.b(x+q*.8,y-.84,.55,.5,.1,.5,k) for q,k in((-1,'a5tu'),(0,'a5zlj'),(1,'a5tu'))]; g.b(x,y,1.3,3.,2.,.24,KJ); g.b(x-.7,y,1.54,.6,.6,.7,'aztcyn'); g.b(x-.7,y,2.2,.4,.4,.2,'a5zlj'); g.b(x+.6,y,1.54,.9,.7,.16,'a5zl'); g.b(x+.6,y,1.7,.5,.4,.3,'aztkuk'); [g.b(x+q*1.2,y-.6,1.54,.2,.2,.5,'a5per') for q in(-1,1)]; [g.b(x+q*1.2,y-.6,2.04,.14,.14,.24,'ogienj','glow') for q in(-1,1)]; g.swiatlo(x,y-1,3.)
def sztandar(g,x,y,k='aztcyn',h=5.): g.obj(); g.b(x,y,0,.9,.9,.4,KC); g.b(x,y,.4,.2,.2,h,'aztpien'); g.b(x,y-.1,h-2.6,1.5,.12,2.2,k); g.b(x,y-.18,h-2.,.8,.08,.8,'a5zlj'); g.b(x,y-.1,h-2.9,1.1,.1,.3,'aztkuk'); g.b(x,y,h-.4,1.8,.24,.2,'a5zl'); [g.b(x+i*.34,y,h-.2,.26,.2,1.1-.2*abs(i),('a5tu','aztroz','aztkuk')[abs(i)]) for i in range(-2,3)]
def gong(g,x,y): g.obj(); [g.b(x+q*1.5,y,0,.4,.6,3.6,'aztcync') for q in(-1,1)]; g.b(x,y,3.4,3.8,.7,.4,'aztcyn'); tarcza(g,x,y,1.9,1.1,.2,'a5zlc'); tarcza(g,x,y-.1,1.9,.9,.2,'a5zl'); tarcza(g,x,y-.18,1.9,.36,.2,'a5zlj'); [g.b(x+q*.5,y,2.8,.1,.1,.7,'a5per') for q in(-1,1)]
def dzbany(g,x,y):
    g.obj()
    for u,v,k,c,d in((0,0,1.1,'aztglin','aztkuk'),(1.2,-.5,.8,'a5tu','a5zlj'),(-.9,-.8,.7,'aztcyn','a5per')): krag(g,x+u,y+v,0,.6*k,.5*k,d); krag(g,x+u,y+v,.4*k,.78*k,.7*k,c); krag(g,x+u,y+v,.7*k,.8*k,.16*k,d); krag(g,x+u,y+v,1.1*k,.5*k,.3*k,c); krag(g,x+u,y+v,1.4*k,.6*k,.16*k,d)
def zebatka(g,x,y,rot=0):               # zapasowe koło kalendarza oparte o ścianę
    g.obj()
    with g.at(x,y,0,rot): tarcza(g,0,0,1.7,1.7,.5,KC); tarcza(g,0,-.1,1.7,1.4,.5,KA); tarcza(g,0,-.18,1.7,.7,.5,'aztcyn'); tarcza(g,0,-.24,1.7,.34,.5,'tusz'); [g.b(1.75*math.cos(a),0,1.6+1.75*math.sin(a)-.2,.5,.5,.5,KJ) for a in[i*math.pi/4 for i in range(8)] if math.sin(a)>-.9]; [g.b(1.05*math.cos(a),-.36,1.7+1.05*math.sin(a)-.14,.3,.08,.3,('a5tu','a5zl')[i%2]) for i,a in enumerate([j*math.pi/3 for j in range(6)])]
# ---------- ogrody ----------
def donica(g,x,y,co=0):
    g.obj(); g.b(x,y,0,1.7,1.7,.9,'aztglin' if co%2 else KA); g.b(x,y,.7,1.8,1.8,.24,'a5tu' if co%2 else 'aztcyn'); g.b(x,y,.9,1.4,1.4,.14,'aztpien')
    for i,a in enumerate(range(0,360,60)): lisc(g,x,y,1.+.2*(i%2),a+g.R()*20,1.5,'aztlisj' if i%2 else 'aztmechj','aztlis',.6,.5)
    [g.b(x+u,y+v,1.2+w,.44,.44,.4,c) for u,v,w,c in((-.4,-.3,.2,'aztroz'),(.4,-.1,.4,'aztkuk' if co>1 else 'aztroz'),(0,.3,.7,'aztcyn'),(-.2,.1,.5,'a5per'))]
def rabata(g,x,y,co=0):                 # grządka w kamiennej ramie
    g.obj(); g.b(x,y,0,3.6,2.4,.5,KA); g.b(x,y,.4,3.7,2.5,.14,KJ); g.b(x,y,.5,3.2,2.,.12,'aztpien')
    for i in range(10): u=-1.3+i%5*.65; v=-.5+i//5; c=('aztroz','aztkuk','aztcyn','a5fij','a5per')[(i*(2+co)+co)%5]; g.b(x+u,y+v,.6,.14,.14,.6+.2*(i%3),'aztlis'); g.b(x+u,y+v,1.1+.2*(i%3),.5,.5,.34,c); g.b(x+u,y+v,1.4+.2*(i%3),.22,.22,.14,'aztslo'); g.b(x+u+.2,y+v-.1,.6,.4,.3,.24,'aztlisj')
def palma(g,x,y,h=5.4):
    g.obj(); n=int(h/.7); krag(g,x,y,0,1.1,.4,KA); krag(g,x,y,.3,.9,.16,'aztpien')
    for i in range(n): g.b(x+i*.05,y,.4+i*.7,.6-.02*i,.6-.02*i,.78,'aztpien' if i%2 else 'wieko')
    for q,a in enumerate(range(0,360,45)): lisc(g,x+n*.05,y,.4+n*.7,a+12,2.9,'aztlisj','aztlis' if q%2 else 'aztlisc',.9,.7)
    for a,b in((.3,.3),(-.3,-.2),(.2,-.4)): g.b(x+n*.05+a,y+b,n*.7,.4,.4,.44,'a5zl')
def drzewo(g,x,y,k=1.):                 # kwitnące drzewko w kwadratowej donicy
    g.obj(); g.b(x,y,0,2.,2.,.7,KA); g.b(x,y,.6,2.1,2.1,.2,'aztcyn'); g.b(x,y,.7,.5,.5,2.*k,'aztpien')
    for u,v,z,r,c in((0,0,2.2,1.5,'aztlis'),(-.7,.2,2.9,1.1,'aztroz'),(.7,-.2,3.,1.1,'aztroz'),(0,.1,3.6,1.1,'a5rubj')): krag(g,x+u*k,y+v*k,z*k,r*k,.9*k,c)
    for i in range(7): a=i*2.4; g.b(x+1.2*k*math.cos(a),y+1.2*k*math.sin(a),(2.4+.3*(i%4))*k,.4,.4,.36,('a5per','aztroz','aztkuk')[i%3])
def fontanna(g,x,y):                    # woda spływa po schodkach z kociej paszczy
    g.obj(); g.b(x,y+1.4,0,3.4,1.2,3.2,KA); g.b(x,y+1.4,3.2,3.6,1.4,.3,KC); maska(g,x,y+.7,1.6,.86,'a5tu','a5tuj','a5zlj')
    for i in range(3): g.b(x,y+.2-i*.8,0,2.8+i*.3,.9,1.3-i*.44,KJ); g.b(x,y+.2-i*.8,1.3-i*.44,1.6+i*.2,.92,.08,'aztwodaj'); g.b(x,y-.26-i*.8,1.3-i*.44-.4,1.5+i*.2,.06,.44,'aztwoda')
    g.b(x,y+.56,1.3,1.,.1,.5,'aztwodaj'); [g.b(x+q*1.9,y-.4,0,.6,2.6,.6,KA) for q in(-1,1)]; [g.b(x+q*1.9,y-.4,.6,.5,2.2,.4,'aztlis') for q in(-1,1)]; [g.b(x+q*1.9,y-.4+v,.9,.34,.34,.3,'aztroz') for q in(-1,1) for v in(-.8,0,.8)]
def stol(g,x,y):                        # uczta: kakao, kukurydza, owoce
    g.obj(); g.b(x,y,0,3.4,1.6,.3,KC); [g.b(x+q*1.3,y,.3,.5,1.2,.7,KA) for q in(-1,1)]; g.b(x,y,1.,3.8,1.9,.24,KJ); g.b(x,y,1.24,3.,1.,.06,'aztcyn'); g.b(x-1.,y,1.3,.6,.6,.7,'aztglin'); g.b(x-1.,y,2.,.4,.4,.14,'aztpien'); g.b(x,y+.1,1.3,.9,.7,.2,'a5zl'); [g.b(x+u,y+.1+v,1.5,.3,.3,.4,c) for u,v,c in((-.2,0,'aztcyn'),(.2,.1,'aztkuk'),(0,-.2,'aztlisj'))]; [g.b(x+1.+i*.3,y-.1,1.3,.2,.7,.2,'aztkuk') for i in range(3)]
def szklarnia(g,x,y): donica(g,x-1.,y,1); donica(g,x+1.2,y-.4,2)
# ---------- płaskie i drobne ----------
def lapka(g,x,y,k=1.,rot=0,c='a5zlc'):
    g.obj(.3)
    with g.at(x,y,0,rot,k): g.b(0,.2,0,1.1,.9,.05,c); g.b(0,.3,0,.8,1.1,.05,c); [g.b(q,-.55+abs(q)*.3,0,.4,.5,.05,c) for q in(-.7,0,.7)]
def plyta(g,x,y,n=0):                   # rzeźbiona płyta
    g.obj(.3); c=('a5tu','aztcyn','a5zl','aztjad')[n%4]; g.b(x,y,0,2.8,2.8,.06,KC); g.b(x,y,.06,2.4,2.4,.03,KJ); g.b(x,y,.09,1.7,1.7,.02,c)
    if n%2: [g.b(x+u*.5,y+v*.5,.11,.36,.36,.02,KJ) for u in(-1,1) for v in(-1,1)]; g.b(x,y,.11,.4,.4,.02,'a5zlj')
    else: [g.b(x+q*.4,y+.1,.11,.4,.5,.02,'a5per') for q in(-1,1)]; [g.b(x+q*.36,y+.1,.13,.16,.44,.02,'tusz') for q in(-1,1)]; g.b(x,y-.4,.11,.8,.16,.02,'tusz')
def mata(g,x,y,rot=0,p=('aztcyn','aztkuk','a5tu','aztroz')):
    g.obj(.3)
    with g.at(x,y,0,rot): [g.b(-1.5+i*.5,0,0,.5,2.,.07,p[i%len(p)]) for i in range(7)]; [g.b(q*1.86,-.8+i*.4,0,.24,.14,.05,'a5per') for q in(-1,1) for i in range(5)]
def monety(g,x,y,n=8): g.obj(.3); [g.b(x+(.3+i*.17)*math.cos(i*2.4),y+(.3+i*.17)*math.sin(i*2.4),0,.36,.36,.1+.08*(i%3),('a5zl','a5zlj','a5zlc')[i%3]) for i in range(n)]
def platki(g,x,y): g.obj(.3); [g.b(x+(.3+i*.2)*math.cos(i*2.4+x),y+(.3+i*.2)*math.sin(i*2.4+x),0,.26,.2,.05,('aztroz','a5rubj','a5per')[i%3]) for i in range(7)]
def pioro(g,x,y,rot=0,c='a5tu'):
    g.obj(.3)
    with g.at(x,y,0,rot): g.b(0,0,0,1.8,.08,.06,'a5per'); g.b(.3,0,.02,1.1,.44,.06,c); g.b(.8,0,.04,.4,.3,.06,'aztkuk')
def mech(g,x,y): g.obj(.3); krag(g,x,y,0,.9+g.R()*.4,.08,'aztmech'); g.b(x+.3,y-.2,.08,.8,.6,.06,'aztmechj'); [g.b(x+u,y+v,.1,.12,.12,.4,'aztlisj') for u,v in((-.4,.2),(.2,.4),(.5,-.3))]
def trawka(g,x,y): g.obj(.3); [lisc(g,x,y,.05,a+g.R()*20,.8,'aztlisj','aztlis',.24,.3) for a in(30,150,270)]
def kwiat(g,x,y): g.obj(.3); c=g.los(['aztroz','aztkuk','aztcyn','a5fij']); g.b(x,y,0,.1,.1,.6,'aztlis'); g.b(x,y,.5,.5,.5,.2,c); g.b(x,y,.7,.2,.2,.12,'aztslo'); g.b(x+.24,y,.1,.4,.2,.1,'aztlisj')
def lotos(g,x,y): g.obj(.3); krag(g,x,y,-.3,.8,.1,'aztlis'); g.b(x,y,-.2,.6,.6,.24,'aztroz'); g.b(x,y,0,.34,.34,.2,'a5per')
def wejscie(g,x,y):                     # brama świątyni: dwa filary z pierzastymi kotami i słońce
    for q in(-1,1): g.obj(); X=x+q*4.4; g.b(X,y+1.4,0,2.6,2.4,.7,KC); [g.b(X,y+1.4,.7+i*1.1,2.,1.8,1.12,(KA,KJ)[i%2]) for i in range(4)]; maska(g,X,y+.4,2.3,.9,'a5zl','a5zlj','a5tuc'); greka(g,X,y+.46,1.,2,.9,'aztcyn'); g.b(X,y+1.4,5.1,2.7,2.4,.4,KC); g.b(X,y+1.4,5.5,1.2,1.2,.4,'ogien','glow'); g.b(X,y+1.4,5.8,.7,.7,.6,'ogienj','glow'); g.swiatlo(X,y-1,4.6)
    misa(g,x-6.8,y+1.6,1.); misa(g,x+6.8,y+1.6,1.); mata(g,x,y-.4)
BIOM=dict(wejscie=wejscie,fuga='aztkamc',kreska='aztkamc')
def atlas(rz):
    A=lambda f,*a:lambda g,x,y:f(g,x,y,*a)
    ile=lambda f,n:[f]*n
    rz('kuku',*[A(blok,3.7,co) for co in('','','','greka','dysk','maska','nisza','pasy','kolka','bluszcz','drzwi','ogien')]); rz('zboze',*[A(stop,co) for co in('','','','wzor','trawa','mech','schody','lampka')])
    rz('drzewo',A(blok,4.4,'',2.6),A(blok,4.4,'greka',2.6),A(blok,5.4,'dysk',2.6),A(blok,5.4,'bluszcz',2.6),A(blok,6.4,'maska',2.6),A(wieza,5.8),A(wieza,7.,'a5tuc'),A(palma,5.4))
    rz('niski',A(plaski),A(plaski,1.2,1.6),A(plaski,.7),A(ruina,.8),A(donica,0),A(stop,'trawa'))
    rz('dysk',A(dysk,1.9),A(dysk,1.5)); rz('kalendarz',A(kalendarz,2.2)); rz('krpl',A(krpl,2.6)); rz('posag',A(posag,1.),A(posag,.9,False)); rz('misa',A(misa,1.),A(misa,.85)); rz('filar',A(filar,4.6),A(filar,3.8,'aztcyn')); rz('waz',A(waz,0),A(waz,90))
    rz('skarb',A(skarb,1.),A(skarb,.75)); rz('skrzynie',skrzynie); rz('polka',A(polka,0),A(polka,90)); rz('dmaska',dmaska); rz('tron',tron); rz('oltarz',oltarz); rz('sztandar',A(sztandar),A(sztandar,'a5tuc'),A(sztandar,'a5fi')); rz('gong',gong); rz('dzbany',dzbany); rz('zebatka',A(zebatka,0),A(zebatka,90),A(zebatka,40)); rz('ruina',A(ruina,1.),A(ruina,.8))
    rz('donica',*[A(donica,i) for i in range(3)]); rz('rabata',*[A(rabata,i) for i in range(3)]); rz('palma',A(palma,5.2),A(palma,4.)); rz('drzewko',A(drzewo,1.),A(drzewo,.85)); rz('fontanna',fontanna); rz('stol',stol)
    rz('lapka',*[A(lapka,1.,r) for r in(0,60,140)]); rz('plyta',*[A(plyta,i) for i in range(4)]); rz('mata',A(mata,0),A(mata,90,('a5tu','a5zlj','a5tuc','a5per')),A(mata,45)); rz('monety',A(monety,8),A(monety,5)); rz('platki',platki,platki,platki); rz('pioro',A(pioro,20),A(pioro,110,'aztcyn'),A(pioro,70,'aztkuk')); rz('mech',mech,mech); rz('trawka',*ile(trawka,3)); rz('kwiat',*ile(kwiat,4)); rz('lotos',lotos,lotos)
