# Atlas krainy: wszystkie rzeczy osobno, na pustym tle. Z nich gra składa losową planszę (Skladak.luau).
# blender -b --factory-startup -P las/atlas.py -- <folder warstw> <kraina: 1..5 = las, dalej nazwa, np. pus1, sre2>; kształty są w mapa_lasN.py albo mapa_<nazwa>.py.
# Spis rzeczy: las 1..5 niżej, reszta w swoim pliku w funkcji atlas(rz); las też może tam coś dołożyć. W tej funkcji działają też: wys, obr, ile, ob3, R, los, KLODY, math.
import os,sys,math,json,importlib
sys.dont_write_bytecode=True; TU=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[TU,os.path.dirname(TU)]
NR=sys.argv[sys.argv.index('--')+2]; KRAJ_='las'+NR if NR.isdigit() else NR
from uklad import Uklad; MALY=Uklad(12,10); MALY._d('a',5,5); MALY._d('a',6,5)
src=open(TU+'/las.py',encoding='utf8').read(); exec(src[src.index('from swiat import *'):src.index('# ---------- ziemia ----------')].replace("sys.argv[sys.argv.index('--')+2]","'mapa_'+KRAJ_").replace('U=mapa.U','U=getattr(mapa,"U",None) or MALY'))
exec(src[src.index('def wejscie(g,x,y):'):src.index("for x,y in g.miejsca('S')")])
import swiat
NR=sys.argv[sys.argv.index('--')+2]; NR=int(NR) if NR.isdigit() else NR; m=mapa
for n in('wolno','blisko_wierzby','bliskoWiatraka'):
    if hasattr(m,n): setattr(m,n,(lambda *a:True) if n=='wolno' else (lambda *a:False))
if NR==3: m.REZ=[]
if NR==4: m.WOLNE=[]
if NR==2: m.WIERZBA=(-900,-900)
RZ=[]                                     # { n = nazwa, v0,v1 = wierzchołki, k0,k1 = klocki, sw = światła, dz }
def rz(n,*fs,dz=0.):                      # n = nazwa, fs = odmiany f(g,x,y); dz = o ile podnieść (rzeczy z wody)
    for f in fs:
        v0,k0,s0=len(swiat.V),len(swiat.KL),len(g.sw)
        with at(0,0,dz): f(g,0.,0.)
        RZ.append(dict(n=n,v0=v0,v1=len(swiat.V),k0=k0,k1=len(swiat.KL),sw=g.sw[s0:],dz=dz)); del g.sw[s0:]
def wys(f,*hs): return [(lambda h:lambda g,x,y:f(g,x,y,h))(h) for h in hs]
def obr(f,*rs): return [(lambda r:lambda g,x,y:f(g,x,y,r))(r) for r in rs]
def ob3(f): 
    def d(g,x,y): g.obj(.3); f(g,x,y)
    return d
def ile(f,n): return [f]*n
KLODY=[lambda g,x,y:g.kloda(x,y,3.4,0),lambda g,x,y:g.kloda(x,y,3.8,90),lambda g,x,y:g.kloda(x,y,3.,35),lambda g,x,y:g.kloda(x,y,3.4,130)]
def deska(pion):                          # jedna kratka kładki
    def d(g,x,y):
        g.obj(.3)
        for q in range(5):
            u=-1.6+q*.8; c=('wieko','skrzynia','wieko')[(q*2)%3]
            g.b(x+(0 if pion else u),y+(u if pion else 0),-.02,4.1 if pion else .72,.72 if pion else 4.1,.1,c)
    return d
rz('kladkaY',deska(True)); rz('kladkaX',deska(False)); rz('wejscie',BIOM.get('wejscie',wejscie))
if NR==1:
    L=[('drzewo1','drzewo2'),('drzewo2','l1laka'),('drzewo3','drzewo4')]
    rz('drzewo',*[(lambda h,r,c:lambda g,x,y:g.drzewo(x,y,h,r,c))(h,r,c) for h,r,c in((2.2,2.,L[0]),(2.5,2.4,L[1]),(3,2.5,L[2]),(3.,2.,L[1]),(3.5,2.4,L[0]),(3.5,2.5,L[2]))]); rz('jablon',*wys(m.jablon,1.8,2.4))
    rz('niski',*[(lambda k,c:lambda g,x,y:g.krzak(x,y,k,c))(k,c) for k,c in((.8,('drzewo5','drzewo6')),(1.,('drzewo3','drzewo4')),(1.15,('drzewo1','drzewo2')),(1.2,('drzewo5','drzewo6')))],lambda g,x,y:g.kamien(x,y,.9),*ile(m.kepa,2))
    KZ_=['l1siano','l1siano','l1siano','l1siano','l1zbozec']; KU=['l1kuku','l1kuku','l1kukuc']
    # łan zboża i kukurydzy w kawałkach 2 na 2 klocki, bez obwódki
    def kawal(kuku,nr):
        def d(g,x,y):
            g.obj(.3)
            for a in(-.5,.5):
                for b in(-.5,.5):
                    if kuku:
                        h=2.05+.3*R(); g.b(x+a,y+b,0,1,1,h,los(KU)); r=R(); u,v=x+a+(R()-.5)*.5,y+b+(R()-.5)*.5
                        if r<.62: g.b(u,v,h,.18,.18,.75,'l1kukuc'); g.b(u,v,h+.6,.34,.34,.4,'l1zboze')
                        if r<.4:
                            with g.at(u,v,h+.12,R()*360): g.b(.4,0,0,.8,.3,.14,'l1kuku'); g.b(-.4,0,.14,.8,.3,.14,'l1laka')
                    else:
                        h=1.2+.25*R(); g.b(x+a,y+b,0,1,1,h,los(KZ_))
                        if R()<.62: m.klos(g,x+a+(R()-.5)*.6,y+b+(R()-.5)*.6,h-.1)
            if kuku and nr%2:
                for u,v in((1.12,.3),(-.3,-1.12)): g.b(x+u,y+v,.9,.34,.34,.7,'zloto'); g.b(x+u,y+v,.76,.42,.42,.34,'l1laka')
        return d
    rz('zboze',*[kawal(False,i) for i in range(6)]); rz('kuku',*[kawal(True,i) for i in range(6)])
    rz('wiatrak',m.wiatrak); rz('studnia',m.studnia); rz('woz',*obr(m.woz,8,90)); rz('kostki',*obr(m.kostki,0,30,90)); rz('bela',*obr(m.bela,20,80,-30,120)); rz('snopek',*ile(m.snopek,3))
    rz('ulik',*[(lambda c:lambda g,x,y:m.ulik(g,x,y,c))(c) for c in('niebj','roz','zielj')]); rz('koryto',*obr(m.koryto,0,90)); rz('strach',lambda g,x,y:m.straszek(g,x,y,-12,'czerc'),lambda g,x,y:m.straszek(g,x,y,14,'nieb')); rz('drogowskaz',lambda g,x,y:g.drogowskaz(x,y))
    rz('plotX',lambda g,x,y:g.plotek(x,y,4.,0)); rz('plotY',lambda g,x,y:g.plotek(x,y,4.,90)); rz('lampa',lambda g,x,y:g.latarnia(x,y,4.))
    rz('kamien',lambda g,x,y:g.kamien(x,y,.6),lambda g,x,y:g.kamien(x,y,.9)); rz('krzak',lambda g,x,y:g.krzak(x,y,.85),lambda g,x,y:g.krzak(x,y,.9,('drzewo3','drzewo4')))
    rz('trzcina',*ile(lambda g,x,y:g.trzcina(x,y),3)); rz('kepa',*ile(m.kepa,5)); rz('mak',*[(lambda c:lambda g,x,y:g.kwiat(x,y,c))(c) for c in('czer','czer','niebj','papier','roz','fioletj')]); rz('slonecznik',lambda g,x,y:m.slonecznik(g,x,y,1.7),lambda g,x,y:m.slonecznik(g,x,y,1.4))
    def scier(g,x,y): g.obj(.3); [g.b(x+a,y,0,.14,.14,.3+R()*.2,'l1zbozec') for a in(-.4,0,.4)]
    rz('scier',*ile(scier,3)); rz('jablko',ob3(lambda g,x,y:(g.b(x,y,0,.42,.42,.4,'czer'),g.b(x,y,.4,.1,.1,.16,'pien'))))
    def widly(g,x,y):
        g.obj(); g.b(x,y,0,.2,.2,2.2,'pien'); g.b(x,y,2.1,1.1,.2,.2,'stal'); [g.b(x+a,y,2.2,.16,.16,.8,'stalj') for a in(-.45,0,.45)]
    rz('widly',widly)
elif NR==2:
    rz('drzewo',*wys(m.wierzba,6.,6.6,7.4,8.),*wys(m.suche,6,7.5,9),*wys(m.cypr,8,9.5,11)); rz('niski',*wys(m.krzak,1.4,1.6,1.8,1.8),*wys(m.omszaly,1.3,1.6),*wys(m.korzen,.9,.9,.9),lambda g,x,y:m.palki(g,x,y,1.8,6))
    rz('wielka',m.wielka); rz('stojak',m.stojak); rz('beczka',m.beczka,lambda g,x,y:m.beczka(g,x,y,'l2woda')); rz('skrzynka',m.skrzynka); rz('kotwica',m.kotwica); rz('jajo',lambda g,x,y:(m.jajo(g,x,y),m.jajo(g,x+1.1,y+.7,.8)))
    rz('lodka',m.lodka,dz=.45); rz('chatka',m.chatka,dz=.45); rz('muchomor',*[(lambda k:lambda g,x,y:m.wielkigrzyb(g,x,y,k))(k) for k in(.7,.85,1.)]); rz('kly',lambda g,x,y:(g.obj(),g.b(x,y,0,.5,.5,1.5,'papier'),g.b(x+.7,y+.2,0,.4,.4,1.1,'krem'),g.b(x-.7,y-.1,0,.4,.4,.9,'krem')))
    rz('lampa',lambda g,x,y:(g.obj(),g.b(x,y,0,.42,.42,2.6,'pien'),g.b(x+.45,y,2.4,1.1,.3,.24,'pien'),g.b(x+.8,y,2.1,.08,.08,.35,'tusz'),m.lampion(g,x+.8,y,1.3,3.8))); rz('ognik',m.ognik,lambda g,x,y:m.ognik(g,x,y,2.,1.1))
    rz('palki',*ile(lambda g,x,y:m.palki(g,x,y,2.,5),4)); rz('turzyca',*ile(m.turzyca,5)); rz('kloda',*KLODY); rz('pniak',lambda g,x,y:g.pniak(x,y,.8),lambda g,x,y:g.pniak(x,y,1.)); rz('kamien',lambda g,x,y:m.omszaly(g,x,y,1.),lambda g,x,y:m.omszaly(g,x,y,1.3)); rz('krzak',lambda g,x,y:m.krzak(g,x,y,1.3))
    rz('grzyb',*[(lambda k,c:lambda g,x,y:g.grzyb(x,y,k,c,'l2sluz'))(k,c) for k,c in((.6,'fiolet'),(.8,'fioletc'),(.5,'kosz'))]); rz('paproc',*ile(lambda g,x,y:g.paproc(x,y,.9,'l2liscc'),2)); rz('kwiat',*[(lambda c:lambda g,x,y:g.kwiat(x,y,c))(c) for c in('fioletj','papier','niebj')])
    rz('lilia',*[(lambda c,k:lambda g,x,y:g.lilia(x,y,c,k))(c,k) for c,k in(('l2skorj',None),('l2lisc',None),('l2skorj','roz'),('l2lisc','papier'),('l2skorj','fioletj'))],dz=.45); rz('wpien',*[(lambda h:lambda g,x,y:(g.obj(.3),g.b(x,y,-.45,.6,.6,h,'l2kora'),g.b(x,y,h-.47,.4,.4,.12,'mechj')))(h) for h in(.8,1.3)],dz=.45)
    t0=g.typ; g.typ=lambda t:typ(.3); rz('kepa',lambda g,x,y:m.kepa(g,x,y,1.)); g.typ=t0
elif NR==3:
    rz('drzewo',*wys(m.swierk,7,9,10.5,12,13),*wys(m.dab,7.,8.5,9.5,10.5),*wys(m.suche,7,9))
    rz('niski',*[(lambda k:lambda g,x,y:m.krzew(g,x,y,k))(k) for k in(.9,1.1,1.28,1.28)],*[(lambda k:lambda g,x,y:m.glaz(g,x,y,k))(k) for k in(.7,1.)],*[(lambda k:lambda g,x,y:m.paproc(g,x,y,k))(k) for k in(1.,1.3)],lambda g,x,y:m.huby(g,x,y,.9),lambda g,x,y:m.krzew(g,x,y,1.,'niebc'))
    rz('lesniczowka',m.lesniczowka); rz('ambona',m.ambona); rz('krypta',m.krypta); rz('olbrzym',*obr(m.olbrzym,14,90)); rz('namiot',m.namiot); rz('ognisko',m.ognisko); rz('bale',*obr(m.bale,0,90)); rz('koziol',m.koziol); rz('siekiera',m.pien_siekiera)
    rz('nora',*[(lambda c:lambda g,x,y:m.nora(g,x,y,c))(c) for c in('czer','niebc','guzik')]); rz('menhir',*wys(m.menhir,1.4,2.2,2.7,3.2)); rz('pajeczyna',*obr(m.pajeczyna,0,90)); rz('kokon',lambda g,x,y:m.kokon(g,x,y,.8),lambda g,x,y:m.kokon(g,x,y,1.1))
    rz('lampa',lambda g,x,y:g.latarnia(x,y,3.6)); rz('jagody',lambda g,x,y:m.krzew(g,x,y,.8,'niebc'),lambda g,x,y:m.krzew(g,x,y,1.,'fioletc'),lambda g,x,y:m.krzew(g,x,y,.95,'niebc')); rz('paproc',*[(lambda k:lambda g,x,y:m.paproc(g,x,y,k))(k) for k in(.7,.8,.9,1.,1.25)])
    rz('kamien',*[(lambda k:lambda g,x,y:m.glaz(g,x,y,k))(k) for k in(.6,.8,1.05,1.25)]); rz('huby',lambda g,x,y:m.huby(g,x,y,.8),lambda g,x,y:m.huby(g,x,y,1.)); rz('kloda',*KLODY); rz('grzybek',*[(lambda c:lambda g,x,y:m.maly_grzyb(g,x,y,c))(c) for c in('grzyb','czer','fiolet')]); rz('szyszka',*ile(m.szyszka,1)); rz('patyk',*ile(m.patyk,4))
    def kosci(r):
        def d(g,x,y):
            g.obj(.3)
            with g.at(x,y,0,r): g.b(0,0,0,1.3,.24,.24,'papier'); [g.b(s*.7,e*.16,0,.32,.28,.28,'papier') for s in(-1,1) for e in(-1,1)]
        return d
    rz('kosc',kosci(20),kosci(80),kosci(140)); rz('swieca',lambda g,x,y:(g.obj(),g.b(x,y,0,.9,.9,.2,'latarnia'),g.b(x-.15,y,.2,.35,.35,.9,'krem'),g.b(x-.15,y,1.1,.22,.22,.3,'swiatlo','glow'),g.b(x+.28,y+.1,.2,.28,.28,.5,'krem'),g.swiatlo(x,y,2.6)))
elif NR==4:
    rz('drzewo',*wys(m.muchomor,5.5,6.,6.5,7.5,8.5,9.5),*wys(m.dzwonek,6,7.5,9),*wys(m.smardz,5.5,7),*wys(m.huby,5.5,7,8))
    rz('niski',*[(lambda k:lambda g,x,y:m.grzybki(g,x,y,k,.5,4))(k) for k in(.9,1.2,1.5)],*[(lambda k:lambda g,x,y:m.glaz(g,x,y,k))(k) for k in(.8,1.1)],*wys(m.koral,1.6,1.8),lambda g,x,y:m.krysztal(g,x,y,.8),m.paprotka,m.slepia,lambda g,x,y:m.korzen(g,x,y,1.4,20),lambda g,x,y:m.korzen(g,x,y,1.4,110))
    rz('olbrzym',m.olbrzym,lambda g,x,y:m.olbrzym(g,x,y,13.,9.5,('oslonac','oslona')),lambda g,x,y:m.olbrzym(g,x,y,12.,9.,('l4mag','chaosj'))); rz('domek',lambda g,x,y:m.domek(g,x,y,1.1),lambda g,x,y:m.domek(g,x,y,.9,('l4kap','oknod'),'swiatlo',False),lambda g,x,y:m.domek(g,x,y,1.,('oslonac','oslona')))
    rz('studnia',lambda g,x,y:(g.obj(),m.dysk(g,x,y,0,2.4,.8,'skala'),m.dysk(g,x,y,.8,2.,.1,'l4blask','glow'),[g.b(x+q,y,0,.3,.3,2.6,'pien') for q in(-1.15,1.15)],g.b(x,y,2.6,3.1,2.,.3,'l4mag'),g.b(x,y,2.9,2.,1.3,.3,'chaosj'),g.swiatlo(x,y,3.4,'l4blask')))
    rz('kopiec',lambda g,x,y:m.kopiec(g,x,y,.95),lambda g,x,y:m.kopiec(g,x,y,1.1,True)); rz('misa',m.misa); rz('skorupa',lambda g,x,y:m.skorupa(g,x,y,1.),lambda g,x,y:m.skorupa(g,x,y,1.2)); rz('kokon',lambda g,x,y:m.kokon(g,x,y,4.6))
    rz('krysztal',*[(lambda k:lambda g,x,y:m.krysztal(g,x,y,k))(k) for k in(.6,.8,1.1,1.1)]); rz('grzyby',*[(lambda k:lambda g,x,y:m.grzybki(g,x,y,k,.5,4))(k) for k in(1.,1.3,1.6)]); rz('grzybek',*[(lambda k,n:lambda g,x,y:m.grzybki(g,x,y,k,.3,n))(k,n) for k,n in((.45,1),(.5,2),(.55,3),(.7,2),(.7,3),(.6,1))]); rz('paproc',*ile(m.paprotka,4)); rz('kamien',*[(lambda k:lambda g,x,y:m.glaz(g,x,y,k))(k) for k in(.7,.9,1.1)])
    rz('lilia',*[(lambda c,k:lambda g,x,y:g.lilia(x,y,c,k))(c,k) for c,k in(('guzik','l4blaskf'),('oslonac',None),('guzik','papier'))],dz=.45); rz('lampa',lambda g,x,y:(m.grzybki(g,x,y,1.4,.5,4),g.swiatlo(x,y,4,'l4blask')))
elif NR==5:
    rz('drzewo',*[(lambda h,c,r:lambda g,x,y:m.prastare(g,x,y,h,c,r))(h,c,r) for h,c,r in((6.5,'czer',2.5),(7.5,'zlo',2.9),(8.5,'fio',3.2),(8.5,'czer',3.2),(7.,'bor',2.7),(6.5,'zlo',2.5),(7.5,'fio',2.9))],*[(lambda h,c:lambda g,x,y:m.smukle(g,x,y,h,c))(h,c) for h,c in((7,'czer'),(8.5,'zlo'),(10,'fio'),(10,'czer'))],*wys(m.suche,6,7.5))
    rz('niski',*[(lambda k,c:lambda g,x,y:m.krzew(g,x,y,k,c))(k,c) for k,c in((.9,'czer'),(1.2,'czer'),(1.1,'zlo'),(1.2,'fio'),(.9,'zlo'))],*[(lambda k:lambda g,x,y:g.kamien(x,y,k,('l5kam','skalaj')))(k) for k in(.8,1.1)],*[(lambda r:lambda g,x,y:m.korzen(g,x,y,2.6,r,1.1,.55))(r) for r in(10,70,130)])
    rz('tron',lambda g,x,y:m.tron(g,x,y,1.12)); rz('posagD',lambda g,x,y:m.posag(g,x,y,2.05,45)); rz('posag',lambda g,x,y:m.posag(g,x,y,1.1,45)); rz('menhir',*[(lambda h:lambda g,x,y:m.menhir(g,x,y,h,1.6,45))(h) for h in(2.2,3.,3.8)]); rz('menhirek',lambda g,x,y:m.menhir(g,x,y,1.6,1.4,45),lambda g,x,y:m.menhir(g,x,y,2.1,1.4,45,False))
    rz('runa',*[(lambda r:lambda g,x,y:m.runa(g,x,y,1.1,r))(r) for r in(-67,-22,23,68,113,158,203,248)]); rz('totem',lambda g,x,y:m.totem(g,x,y,1.),lambda g,x,y:m.totem(g,x,y,1.2)); rz('gniazdo',lambda g,x,y:m.gniazdo(g,x,y,1.),lambda g,x,y:m.gniazdo(g,x,y,1.2)); rz('kolumna',lambda g,x,y:m.kolumna(g,x,y,2.2),lambda g,x,y:m.kolumna(g,x,y,2.8),lambda g,x,y:m.kolumna(g,x,y,3.4,True))
    rz('ruina',lambda g,x,y:m.ruina(g,x,y,6,0),lambda g,x,y:m.ruina(g,x,y,5,90)); rz('misa',lambda g,x,y:m.misa(g,x,y,.9)); rz('lampa',lambda g,x,y:m.misa(g,x,y,.8)); rz('wezel',*ile(lambda g,x,y:m.wezel(g,x,y,.9),3)); rz('krzew',*[(lambda c:lambda g,x,y:m.krzew(g,x,y,.8,c))(c) for c in('czer','zlo','fio')]); rz('kamien',*[(lambda k:lambda g,x,y:g.kamien(x,y,k,('l5kam','skalaj')))(k) for k in(.7,.9)])
    rz('liscie',*ile(m.liscie,6)); rz('grzybek',lambda g,x,y:m.grzybek(g,x,y,.5),lambda g,x,y:m.grzybek(g,x,y,.7)); rz('lilia',lambda g,x,y:g.lilia(x,y,'l5lis',None),lambda g,x,y:g.lilia(x,y,'l5zlo','papier'),dz=.45)
    def kreska(r,d):
        def f(g,x,y):
            g.obj(.3)
            with g.at(x,y,0,r): g.b(0,0,0,.26,d,.06,m.GLOW,'glow')
        return f
    rz('kreska',*[kreska(i*15,1.5 if i%2 else .7) for i in range(12)])
if hasattr(m,'atlas'):                    # krainy spoza lasu i dodatki do lasu
    for n_ in('wys','obr','ile','ob3','R','los','KLODY','math'): m.__dict__.setdefault(n_,globals()[n_])
    m.atlas(rz)
# ---------- rozstawienie na arkuszu ----------
KZ=15*2**.5*.8; SL=(.42/1.15,.95/1.15)
for q in RZ:
    X=[];Y=[]
    for x,y,z in swiat.V[q['v0']:q['v1']]:
        X+=[(x+y)*15,(x+z*SL[0]+y+z*SL[1])*15]; Y+=[-(y-x)*9-z*KZ,-(y+z*SL[1]-x-z*SL[0])*9]
    q['r']=[math.floor(min(X))-7,math.floor(min(Y))-7,math.ceil(max(X))+7,math.ceil(max(Y))+7]
SZ=4000; x=y=rz_=0; MW=SZ
for q in sorted(RZ,key=lambda q:-(q['r'][3]-q['r'][1])):
    a,b,c,d=q['r']; w,h=c-a,d-b
    if x+w+30>SZ: x=0; y+=rz_+4; rz_=0
    q['p']=[x,y]; x+=w+16; rz_=max(rz_,h+18)
MH=int(math.ceil((y+rz_+20)/2)*2)
for q in RZ:
    a,b,c,d=q['r']; px,py=q['p'][0]-a-MW/2,q['p'][1]-b-MH/2          # gdzie na obrazie ma być punkt 0,0 rzeczy
    A,B_=math.ceil(px/15),math.ceil(py/9); A+=(A+B_)%2                # x+y = A, x-y = B
    X,Y=(A+B_)/2,(A-B_)/2; q['a']=[int(MW/2+A*15),int(MH/2+B_*9)]      # kotwica: piksel punktu 0,0
    for i in range(q['v0'],q['v1']): v=swiat.V[i]; swiat.V[i]=(v[0]+X,v[1]+Y,v[2])
# kolizje rzeczy: klocki stojące na ziemi, względem jej środka (x0,y0,x1,y1,2 = zatrzymuje też pociski)
for q in RZ:
    k=[]
    for x0,y0,z0,x1,y1,z1,c,ty in swiat.KL[q['k0']:q['k1']]:
        x0,x1=min(x0,x1),max(x0,x1); y0,y1=min(y0,y1),max(y0,y1); z0-=q['dz'];z1-=q['dz']
        if ty>.35 and z0<2 and z1>.3: k.append([x0,y0,x1,y1,2 if z0<1.2 and z1>1.7 else 1])
    q['kol']=k; q['h']=max(v[2] for v in swiat.V[q['v0']:q['v1']])-q['dz']
del swiat.KL[:]
typ(0.); box(0,0,-1,900,900,1,PAL['trawa'])
os.makedirs(OUT,exist_ok=True)
if 'kolor' in os.environ.get('WARSTWY','kolor'): json.dump([dict(n=q['n'],a=q['a'],r=[q['a'][0]+q['r'][0],q['a'][1]+q['r'][1],q['a'][0]+q['r'][2],q['a'][1]+q['r'][3]],h=round(q['h'],2),dz=q['dz'],kol=q['kol'],sw=q['sw']) for q in RZ],open(OUT+'/rzeczy.json','w'))
print('rzeczy',len(RZ),'arkusz',MW,MH)
renderuj(MW,MH,zs=18,las=1,swiatla=[],szlakc=BIOM.get('fuga','piasekc'),trawk=BIOM.get('kreska','drzewo3'),swiatlaz=[],widok=[0,0],kratki=[40,26])
