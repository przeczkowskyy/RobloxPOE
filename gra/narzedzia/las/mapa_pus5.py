# Pustynia, kraina 5: grobowiec pierwszego kota (TOMB OF THE FIRST CAT). Wnętrze piramidy: hol z wielką bramą na trzy kryształy, trzy skrzydła ze strażnikami,
# komnata grobowca z Bramą Czasu (główny boss strefy) i zasypany skarbiec pod posadzką. Ściany robi funkcja mury: z tyłu komnat wysokie, z przodu ścięte, żeby nic nie zasłaniały.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(40,32); U.zejscia=True
# ---------- układ: litera = polana ----------
# a przedsionek (start), b korytarz z kolcami, e hol z bramą, g brama, f komnata grobowca (główny boss),
# zachód (RUBY): h sień, i sala kolumn, j korytarz z kulą, k warsztat malarzy, l komnata rubinowa
# południe (SAPPHIRE): q sala mleka, r komnata szafirowa; wschód (EMERALD): m sala sarkofagów, n korytarz strzałek, o schowek, p komnata szmaragdowa; z zasypany skarbiec pod posadzką
RYS='''


   llllllll      ffff  ff   ppppppppp
  llllllllll    fffffffff  ppppppppppp
  llllllllll   fffffffffff ppppppppppp
  llllllllll fffffffffffff ppppppppppp
  llllllllll fffffffffffff ppppppppppp
   llllllll  fffffffffffff  ppppppppp
     kk  jjj fffffffffffff  oo     nn
   kkkkk jjj fffffffffffff ooooo  nnn
  kkkkkk jjj fffffffffffff oooooo nnn
  kkkkkk jjj  fffffffffff  oooooo nnnn
  kk kkk jjj   fffffffff      o   nnnn
  kkkkkk jjj      ggg       mmmmm nnn
   kk    jjj      ggg      mmmmmm nnn
  iiiiii jjj eeeeeeeeeeeee mmmmmmnnnn
  iiiiii jjj eeeeeeeeeeeee mm mmmnnnn
  ii iii hhh eeeeeeeeeeeeemmmmmmm nnn
  iiiiiihhhhheeeeeeeeeeeeemmmmmmm nnn
  iiiiiihhhhheeeeeeeeeeeee
  ii iii hhh eeeeeeeeeeeee
     i       eeeeeeeeeeeee
  rrrrrr     qq   bbb
  rrrrrr     qq   bbb
  rrrrrr qqqqqq   bbb        zzz zzzzz
  rrrrrr qqqqqq aaaaaaa     zzzz zzzzz
  rrrrrrqqqqqqq aaaaaaa     zzzzzz zzz
  rrrrrrqqqqqqq aaaaaaa     zzzzzz zzz
  rrrrrr qqqqqq aaaaaaa      zzz zzzzz
   rrrr  qqqqq   aaaaa       zzz zzzz
'''.split('\n')[1:]
for j,r in enumerate(RYS):
    for i,l in enumerate(r):
        if l!=' ': U._d(l,i,j)
def nisza(i,j): return 13.<=i+.5 and 2<=j+.5 and 16.35<i+j<18.7 and i<16.6 or 20.5<=i<23.5 and 1.5<=j<2.5   # wnęki bez posadzki do chodzenia: Brama Czasu i sarkofag pierwszego kota
def daj(z,*m):
    for i,j in m: U.daj(z,i,j)
U.woda(11,27,1,.5)
# wydeptana droga: przez skrzydła
U.droga([(18,18.5),(12,18.5),(8,18.5),(5,18.4)]); U.droga([(10,18),(10,8)]); U.droga([(5,18.4),(4.4,16),(3.6,14),(5.4,12.4),(5.6,8)]); U.droga([(20,17.6),(27,17.6),(30,17),(31.6,15.4),(35,15.4),(35,8)]); U.droga([(13.5,20.4),(13.5,24),(12.6,25.6),(8,26.4)])
U.droga([(28.8,25.4),(29.6,26.6),(33,27),(35.4,26),(36.6,24.6)]); U.droga([(27.6,8),(27.8,9.6),(30,10.6)])
daj('S',(19,28)); daj('B',(19,6)); daj('G',*[(i,j) for i in(18,19,20) for j in(13,14)])
daj('Q',(17,26)); daj('k',(37,27)); daj('L',(5,21),(30,12)); daj('H',(29,9)); daj('E',(16,18)); daj('A',(22,18))
daj('D',(10,24)); daj('U',(29,25)); daj('Z',(37,24)); daj('H',(30,29))
daj('C',(2,10),(32,10),(37,12),(13,29)); daj('h',(7,15),(9,20),(13,15),(25,21),(2,28),(10,3),(36,3),(32,13),(35,29),(21,29))
# 1, 2, 3 = strażnicy kryształów (stawia ich hak buduj w Pus5.luau): RUBY, EMERALD, SAPPHIRE
daj('1',(6,4)); daj('2',(32,4)); daj('3',(4,25))
# r malunki, t łucznicy, g falanga, o obeliski, s dłonie, v urny, w urna z malunkami, c gwardia z łucznikiem, m dłoń z łucznikiem, y obelisk z urną, N sarkofag
daj('r',(7,11),(3,16),(14,20),(34,11)); daj('t',(3,6),(36,17),(27,10)); daj('g',(10,11),(5,19),(28,15)); daj('o',(9,5),(30,10),(35,25),(31,17)); daj('s',(3,13),(5,28),(12,24),(35,27)); daj('v',(30,14),(10,28),(24,15),(3,23))
daj('w',(6,17),(10,18)); daj('c',(35,14),(29,6),(6,23)); daj('m',(35,6),(24,20)); daj('y',(5,10),(29,27)); daj('N',(5,12),(29,18),(13,26))
WIDOK=(19,8); ZIARNO=7
# ---------- wygląd ----------
def K(i,j): return i*4+2-80,64-j*4-2       # środek kratki układu
AX,AY=K(19,7); HX,HY=K(19,18); GLOW='blyskj'
KRYSZT=dict(l=('czer','czerj','czerc','pterak'),p=('ziel','zielj','zielc','pturkus'),r=('nieb','niebj','niebc','pindygo'))
SRO=dict(l=K(6.5,4.6),p=K(32,4.6),r=K(4.5,25.4)) # środki komnat z kryształami
def kr(g,x,y,z,r,h,c,kind='plain'):       # okrągła warstwa z trzech klocków
    g.b(x,y,z,2*r,1.1*r,h,c,kind); g.b(x,y,z,1.1*r,2*r,h,c,kind); g.b(x,y,z,1.62*r,1.62*r,h-.01,c,kind)
class bryla:                              # obrócona rzecz: kolizje liczą się z podanych prostokątów (rx, ry od środka), a nie z obróconych klocków
    def __init__(s,x,y,*pr): s.x,s.y,s.pr=x,y,pr
    def __enter__(s): import swiat; s.KL=swiat.KL; s.n=len(s.KL)
    def __exit__(s,*a):
        for k in s.KL[s.n:]: k[7]=.3
        for u,v,rx,ry in s.pr: s.KL.append([s.x+u-rx,s.y+v-ry,0,s.x+u+rx,s.y+v+ry,2.4,'000000',.5])
# malowidła: k tusz, t terakota, u turkus, z złoto, i indygo, b biel
MAL=dict(kot=('....k..k......','....kkkk......','....kzkk......','....kkkk...kk.','.....zzz....k.','.....kkkk...k.','.....kkkkk..k.','.....kkkkkk.k.','.....k.kkkkkk.','.....k.kkkk...','....kk.kkkk...'),
 ryba=('..............','......i.......','.....iii...i..','...iiiiii.ii..','..iiuuuiiiii..','.ibiuuuuiii...','..iiuuuiiiii..','...iiiiii.ii..','.....iii...i..','......i.......','..............'),
 klebek=('.....tttt.....','...tttztttt...','..ttzztttztt..','..tzttttzttt..','..ttttzzttzt..','..tttzttttzt..','..tztttzzttt..','...tttztttt...','.....tttt..t..','.........tt...','......ttt.....'),
 lapa=('..............','....kk..kk....','....kk..kk....','.kk.kk..kk.kk.','.kk........kk.','.kk..kkkk..kk.','....kkkkkk....','...kkkkkkkk...','...kkkkkkkk...','....kkk.kk....','..............'),
 oko=('..............','.k...kkkk...k.','..kkkuuuukkk..','.kuuukkkkuuuk.','kuuukkzzkkuuuk','.kuuukkkkuuuk.','..kkkuuuukkk..','....k.kkk..k..','...kk..k...kk.','..k....kk.....','........kk....'),
 slonce=('.....zzzz.....','....zzzzzz....','....zttttz....','..k.zttttz.k..','..kk.zzzz.kk..','..kkkkkkkkkk..','..kkbkkkkbkk..','..kkkkttkkkk..','...kkkkkkkk...','....uuuuuu....','...uuuuuuuu...'),
 lodz=('......k..k....','......kkkk....','..z...kzkk....','..zt...kk.....','..zttt.kkk....','..ztttttkkk...','..z....kkkk.t.','tt..........tt','.tttttttttttt.','..tttttttttt..','iiiiiiiiiiiiii'),
 mysz=('..............','..ii...ii...ii','.iiiiiiiiiiiii','ibiiiiiiiiii.i','.iiiiiiiiiii..','..ii...ii.....','..tt...tt...tt','.tttt.tttt.ttt','ttbtttbtttbttt','.ttt..ttt..ttt','.t.t..t.t..t.t'))
BARM=dict(k='pnoc',t='pterak',u='pturkus',z='zloto',i='pindygo',b='papier')
def wzor(g,x,z,w,c):                       # obrazek z kratek na ścianie; x, z = lewy dolny róg, przed ścianą (y = -.05)
    n=len(w)
    for r,l in enumerate(w):
        i=0
        while i<len(l):
            q=i
            while q<len(l) and l[q]==l[i]: q+=1
            if l[i]!='.': g.b(x+(i+q)/2*c,-.09,z+(n-1-r)*c,(q-i)*c,.08,c,BARM[l[i]])
            i=q
def malowidlo(g,x,y,rot=0,w='kot',c=.32,z=1.2): # tynkowana tablica z malunkiem, w ramce
    g.obj(.4)
    with g.at(x,y,0,rot):
        g.b(0,-.03,z-.3,14*c+.9,.1,11*c+.9,'pterakc'); g.b(0,-.05,z-.12,14*c+.54,.12,11*c+.54,'p5tynk'); wzor(g,-7*c,z+.15,MAL[w],c)
ZNAK=(('k.k','kkk','k.k'),('.t.','ttt','t.t'),('uu.','.uu','uu.'),('kkk','k..','kkk'),('.z.','zzz','.z.'),('i.i','.i.','i.i'),('t..','ttt','..t'),('kk.','kk.','..k'),('u.u','u.u','uuu'))
def hieroglify(g,x,y,rot=0,h=4.,z=1.):     # wąska kolumna kocich znaków
    g.obj(.4)
    with g.at(x,y,0,rot):
        g.b(0,-.03,z,1.35,.1,h,'p5tynk'); n=int((h-.2)/1.)
        for i in range(n): wzor(g,-.39,z+.25+i*1.,g.los(ZNAK),.26)
def pochodnia(g,x,y,rot=0,z=2.9):          # pochodnia na ścianie z plamą światła na posadzce
    g.obj(.4)
    with g.at(x,y,0,rot):
        g.b(0,-.12,z-.5,.7,.24,.9,'zlotoc'); g.b(0,-.42,z,.4,.5,.3,'skrzynia'); g.b(0,-.6,z+.1,.42,.42,1.,'skrzynia'); g.b(0,-.6,z+1.1,.75,.75,.3,'zlotoc'); g.b(0,-.6,z+1.4,.62,.62,.45,'czerj','glow'); g.b(0,-.62,z+1.5,.44,.62,.75,'swiatlo','glow'); g.b(.05,-.62,z+2.,.26,.4,.62,GLOW,'glow')
    a=math.radians(rot); g.swiatlo(x+math.sin(a)*2.4,y-math.cos(a)*2.4,4.6)
def mury(g):                               # ściany z wielkich bloków
    import __main__ as L
    D,HM,W,H,MG=L.D,L.HM,L.W_,L.H_,L.MG; X0,Y0=-MG-L.SX,-MG-L.SY; R=g.R; po=L.podl.copy()
    for a in range(W):
        for b in range(H):
            if not po[a,b] and nisza((X0+a+.5+78)/4,(62-Y0-b-.5)/4): po[a,b]=True; g.obj(.3); g.b(X0+a+.5,Y0+b+.5,0,1,1,.04,'pindygo')
    ST={}
    for a in range(3,W-3):
        for b in range(3,H-3):
            if po[a,b] or D[a,b]>6: continue
            blisko=any(po[a+u,b-v] for u in(0,1,2) for v in(0,1,2) if u or v); hm=HM[a,b]
            ST[a,b]=(7.2 if hm>=7.2 else 4.9 if hm>=4.9 else 2.8 if hm>=2.8 else 1.3) if blisko else 1.3
    def bloki(kom,n,off):                  # kratki zebrane w większe bloki, przesunięte co warstwę
        gr={}
        for a,b in kom: gr.setdefault(((a+off)//n,(b+off)//n),[]).append((a,b))
        for q in gr.values():
            a0,a1,b0,b1=min(a for a,_ in q),max(a for a,_ in q),min(b for _,b in q),max(b for _,b in q)
            if (a1-a0+1)*(b1-b0+1)==len(q): yield a0,b0,a1,b1
            else:
                for b in sorted({b for _,b in q}):
                    r=sorted(a for a,c in q if c==b); s=r[0]
                    for i,a in enumerate(r):
                        if i+1==len(r) or r[i+1]!=a+1:
                            yield s,b,a,b
                            if i+1<len(r): s=r[i+1]
    def kl(q,z,h,c,o=0.): a0,b0,a1,b1=q; g.b(X0+(a0+a1+1)/2,Y0+(b0+b1+1)/2,z,a1-a0+1+o,b1-b0+1+o,h,c)
    piw=lambda q:g.litera(X0+q[0]+.5+1.5,Y0+q[1]+.5-1.5)=='z' or X0+q[0]>28 and Y0+q[1]<-26
    for hh in(1.3,2.8,4.9,7.2):
        kom=[k for k,v in ST.items() if v==hh]; g.obj(.4)
        if hh==1.3:                        # ścięte mury: ciemny wierzch, jasna krawędź przy posadzce
            br=[k for k in kom if D[k]==1]; re=[k for k in kom if D[k]>1]
            for q in bloki(br,3,0): kl(q,0,1.3,('p5sciana' if piw(q) else 'p5murj' if R()<.8 else 'p5mur'))
            for q in bloki(re,4,1): kl(q,0,1.2,'p5gora')
            continue
        war=[]; z=.8
        gora={2.8:2.2,4.9:3.7,7.2:5.8}[hh]
        while z<gora-.05: h=min(1.25,gora-z); h=h if gora-z-h>.4 or gora-z-h<.05 else gora-z; war.append((z,h)); z+=h
        for q in bloki(kom,3,0): kl(q,0,.8,'p5gora' if piw(q) else 'p5murc',.24)
        for i,(z,h) in enumerate(war):
            for q in bloki(kom,3,i*2%3): u=R(); kl(q,z,h,('p5sciana' if u<.8 else 'p5piwc') if piw(q) else 'p5mur' if u<.82 else 'p5murj' if u<.92 else 'p5murc')
        if hh>4:                           # malowany pas i gzyms
            for q in bloki(kom,1,0):
                s=(q[0]+q[1])%4; kl(q,gora,.55,'p5sciana' if piw(q) else('pturkus','p5tynk','pterak','p5tynk')[s],.06)
            z=gora+.55
        else: z=gora
        for q in bloki(kom,4,1): kl(q,z,hh-z-.12,'p5sciana' if piw(q) else 'p5murj',.3)
        for q in bloki(kom,4,1): kl(q,hh-.12,.12,'p5gora')
    # co wisi na ścianach: na przemian malowidła, pochodnie i kolumny znaków
    los=['kot','ryba','slonce','klebek','oko','lodz','lapa','mysz']; nr=0
    def odcinki(kier):
        for s in range(3,(H if kier else W)-3):
            o=[]
            for t in range(3,(W if kier else H)-3):
                k=(t,s) if kier else (s,t); prz=(t,s-1) if kier else (s+1,t); v=ST.get(k,0)
                if v>4 and po[prz] and (not o or ST[o[-1]]==v): o.append(k)
                else:
                    if len(o)>2: yield o
                    o=[k] if v>4 and po[prz] else []
            if len(o)>2: yield o
    for kier in(True,False):
        for o in odcinki(kier):
            hh=ST[o[0]]; n=len(o); t0=(X0+o[0][0]) if kier else (Y0+o[0][1]); s=(Y0+o[0][1]) if kier else (X0+o[0][0]+1); rot=0 if kier else 90
            def P(t): return (t0+t,s) if kier else (s,t0+t)
            x,y=P(n/2); l=g.litera(x+(0 if kier else 1.5),y-(1.5 if kier else 0))
            if l=='g' or piw((x-X0,y-Y0)):
                if l!='g' and n>5: pochodnia(g,*P(n/2),rot,2.2)
                continue
            c=.32 if hh>6 else .2; szer=14*c+1.4
            if n<szer+.4:
                if n>=5: pochodnia(g,*P(n/2),rot,2.9 if hh>6 else 1.9)
                elif n>=3: hieroglify(g,*P(n/2),rot,3.7 if hh>6 else 2.4)
                continue
            m=max(1,int((n+1.8)//(szer+2.6))); kr_=n/m
            for i in range(m):
                malowidlo(g,*P(kr_*(i+.5)),rot,los[nr%8],c,1.35 if hh>6 else 1.15); nr+=1
                if i: (pochodnia if i%2 or hh<6 else hieroglify)(g,*P(kr_*i),rot,**({} if not(i%2 or hh<6) else dict(z=2.9 if hh>6 else 1.9)))
# ---------- rzeczy ----------
def posag(g,x,y,k=1.,rot=45,c='zloto',cj='zlotoc',cok=True): # siedzący egipski kot z obrożą i dyskiem słońca
    g.obj()
    with bryla(x,y,(0,0,1.25*k,1.25*k)),g.at(x,y,0,rot,k):
        z=0
        if cok: g.b(0,0,0,2.7,2.9,.6,'p5murc'); g.b(0,0,.6,2.3,2.5,.45,'p5murj'); g.b(0,-1.28,.68,1.7,.06,.28,'pturkus'); z=1.05
        g.b(0,.35,z,1.5,1.7,.9,c); g.b(0,.25,z+.9,1.3,1.3,.8,c); g.b(0,.05,z+1.7,1.1,1.,.9,c); g.b(.95,.7,z,.35,1.3,.35,cj)
        for q in(-1,1): g.b(q*.32,-.72,z,.4,.55,1.9,c); g.b(q*.32,-1.,z,.42,.5,.28,cj)
        g.b(0,0,z+2.45,1.25,1.15,.42,'pturkus'); g.b(0,-.55,z+2.3,.4,.2,.4,'czer')
        g.b(0,-.1,z+2.85,1.35,1.15,1.05,c); g.b(0,-.78,z+2.95,.62,.3,.4,c); g.b(0,-.94,z+3.2,.2,.08,.14,'tusz')
        for q in(-1,1): g.b(q*.46,.05,z+3.9,.42,.34,.75,c); g.b(q*.46,-.13,z+3.95,.2,.04,.45,'pterak'); g.b(q*.36,-.69,z+3.35,.32,.06,.2,'tusz')
def czarny(g,x,y,k=1.,rot=45): posag(g,x,y,k,rot,'czarny','czarnyp')
def lezacy(g,x,y,k=1.,rot=0,c='zloto',c2='pindygo'): # sarkofag w kształcie śpiącego, zwiniętego kota
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,5.2,3.2,.5,'p5murc'); g.b(0,0,.5,4.8,2.8,.7,'p5murj')
        for i in range(6): g.b(-2+i*.8,-1.42,.62,.4,.06,.42,('pturkus','pterak')[i%2])
        g.b(.35,.1,1.2,3.6,2.1,.8,c); g.b(.5,.15,2.,3.,1.6,.45,c)
        for i in range(4): g.b(-.4+i*.75,.1,1.22,.34,2.16,1.26-.1*i,c2)       # pasy jak na sarkofagu
        g.b(-1.55,-.25,1.2,1.5,1.7,1.15,c); g.b(-2.,-.45,1.2,.8,.9,.55,c)                  # głowa na łapach
        for q in(-.62,.32): g.b(-1.3,q-.05,2.35,.45,.42,.5,c)
        g.b(-1.72,-1.12,1.75,.7,.06,.12,'tusz'); g.b(-.9,-1.,1.2,1.7,.5,.4,'zlotoc'); g.b(1.4,-1.1,1.2,2.,.45,.42,c2); g.b(.2,-1.15,1.2,.6,.45,.42,c)
def skarb(g,x,y,k=1.):                     # kopiec monet z klejnotami i kocimi zabawkami ze złota
    g.obj()
    for u,v,r,h in((0,0,1.5,.35),(-.75,.35,.95,.5),(.65,.5,1.,.75),(.2,-.55,1.,.45),(.35,.25,.75,1.15),(-.35,.1,.6,.85)): kr(g,x+u*k,y+v*k,0,r*k,h*k,'zlotoc' if h<.4 else 'zloto')
    kr(g,x+.35*k,y+.25*k,1.15*k,.4*k,.2*k,'zloto')
    for _ in range(9): a=R_(g); r=(1.2+.7*g.R())*k; g.b(x+math.cos(a)*r,y+math.sin(a)*r,0,.34,.3,.3,g.los(['czer','pturkus','zielj','niebj','zloto','zloto','zlotoc']))
    q=g.los([0,1,2,3])
    if q==0: g.b(x+.35*k,y+.25*k,1.35*k,.85*k,.7*k,.3*k,'zlotoc'); [g.b(x+(.35+u)*k,y+(.25+v)*k,1.65*k,.18*k,.18*k,.28*k,'zloto') for u,v in((-.32,-.25),(.32,-.25),(.32,.25),(-.32,.25))]; g.b(x+.35*k,y-.12*k,1.42*k,.2*k,.06,.16,'czer')
    elif q==1: kr(g,x-.6*k,y-.4*k,.45*k,.45*k,.8*k,'pterak'); g.b(x-.6*k,y-.86*k,.8*k,.7*k,.06,.12,'pterakj')
    elif q==2: g.b(x+.35*k,y+.25*k,1.35*k,.2*k,.2*k,.45*k,'zlotoc'); g.b(x+.35*k,y+.25*k,1.8*k,.65*k,.65*k,.4*k,'zlotoc'); g.b(x+.35*k,y+.25*k,2.1*k,.4*k,.4*k,.12*k,'czer')
    else: g.b(x-.4*k,y-.2*k,.5*k,1.1*k,.8*k,.65*k,'skrzynia'); g.b(x-.4*k,y-.2*k,1.15*k,1.*k,.7*k,.16*k,'zloto'); g.b(x-.4*k,y+.2*k,1.1*k,1.1*k,.24*k,.8*k,'wieko')
def R_(g): return g.R()*math.tau
def misa(g,x,y,k=1.):                     # wielka misa z ogniem na lwich nogach
    g.obj(); g.b(x,y,0,1.5*k,1.5*k,.35*k,'p5murc')
    for u,v in((-.5,-.5),(.5,-.5),(.5,.5),(-.5,.5)): g.b(x+u*k,y+v*k,.35*k,.28*k,.28*k,1.2*k,'zlotoc')
    kr(g,x,y,1.4*k,.8*k,.35*k,'pterakc'); kr(g,x,y,1.75*k,1.12*k,.42*k,'pterakc'); kr(g,x,y,2.*k,1.18*k,.16*k,'zlotoc'); kr(g,x,y,2.17*k,.86*k,.1*k,'pnoc')
    for u,v,w,h,c in((0,0,.95,.55,'czerj'),(-.32,.1,.5,.95,'czerj'),(.32,-.12,.5,1.15,'czerj'),(.02,0,.66,1.3,'swiatlo'),(-.28,-.28,.34,.7,'swiatlo'),(.05,-.05,.36,1.85,GLOW)): g.b(x+u*k,y+v*k,2.2*k,w*k,w*k,h*k,c,'glow')
    g.swiatlo(x,y,6.2*k)
def kolumna(g,x,y,h=5.,k=1.,c='pturkus'): # malowana kolumna z kielichem lotosu
    g.obj(); g.b(x,y,0,2.4*k,2.4*k,.5,'p5murc'); kr(g,x,y,.5,.88*k,h-1.9,'p5murj')
    for z,q in((.9,c),(1.35,'zloto'),(h*.5,'pterak'),(h*.5+.4,'p5tynk'),(h-2.1,c)): kr(g,x,y,z,.95*k,.32,q)
    kr(g,x,y,h-1.4,1.05*k,.45,'zielj'); kr(g,x,y,h-.95,1.3*k,.5,c); g.b(x,y,h-.45,2.2*k,2.2*k,.45,'p5murj')
def zlamana(g,x,y,k=1.):                  # przewrócona kolumna
    kr_=kr; g.obj(); g.b(x,y,0,2.4*k,2.4*k,.5,'p5murc'); kr_(g,x,y,.5,.88*k,1.1,'p5murj'); kr_(g,x,y,.9,.95*k,.3,'pturkus'); g.b(x+.2,y,1.6,.9*k,.8*k,.35,'p5mur')
    g.obj()
    for i in range(3): X=x+2.4*k+i*1.25*k; g.b(X,y-.9*k-.2*i,.1,1.2*k,1.7*k,1.1*k,'p5murj' if i%2 else 'p5mur'); g.b(X,y-.9*k-.2*i,-.05,1.2*k,1.2*k,1.5*k,'p5murj' if i%2 else 'p5mur')
def waza(g,x,y,k=1.,c='pterak',c2='p5tynk'): # gliniana waza z pasem i kocią pokrywką
    g.obj(); kr(g,x,y,0,.5*k,.3*k,c); kr(g,x,y,.3*k,.85*k,.75*k,c); kr(g,x,y,.65*k,.88*k,.26*k,c2); kr(g,x,y,1.05*k,.62*k,.4*k,c); kr(g,x,y,1.45*k,.45*k,.25*k,c2)
    g.b(x,y,1.7*k,.75*k,.75*k,.5*k,c2)
    for q in(-1,1): g.b(x+q*.26*k,y,2.2*k,.2*k,.24*k,.28*k,c2)
def wazy(g,x,y): [waza(g,x+u,y+v,k,g.los(['pterak','pindygo','pturkus','p5murc']),g.los(['p5tynk','zloto'])) for u,v,k in((-.9,.3,.9),(.7,.6,1.05),(.2,-.9,.7))]
def gruz(g,x,y,k=1.):                     # odłupane bloki
    g.obj(); g.b(x,y,0,1.5*k,1.2*k,.9*k,'p5mur'); g.b(x+.3*k,y+.1*k,.9*k,.9*k,.8*k,.5*k,'p5murj')
    with g.at(x-1.*k,y-.6*k,0,25): g.b(0,0,0,.8*k,.7*k,.55*k,'p5murj')
    with g.at(x+1.*k,y-.7*k,0,-20): g.b(0,0,0,.5*k,.6*k,.4*k,'p5murc')
def okruch(g,x,y):
    g.obj(.3)
    for _ in range(g.los([2,3])): g.b(x+g.R()*1.4-.7,y+g.R()*1.4-.7,0,.2+.2*g.R(),.2+.2*g.R(),.16,g.los(['p5murj','p5mur','p5murc']))
def piach(g,x,y,k=1.):                    # zaspa piasku, który sypie się ze stropu
    g.obj(.3); kr(g,x,y,0,1.8*k,.16,'ppiasekc'); kr(g,x+.1,y,.16,1.35*k,.2,'ppiasek'); kr(g,x,y+.1,.36,.8*k,.2,'ppiasekj')
def monety(g,x,y):
    g.obj(.3)
    for _ in range(g.los([2,3,5])): g.b(x+g.R()*1.8-.9,y+g.R()*1.8-.9,0,.3,.3,.1,g.los(['zloto','zloto','zlotoc','blyskj']))
def osc(g,x,y,k=1.,rot=0):                # ość ryby: czyjś obiad sprzed trzech tysięcy lat
    g.obj(.3)
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,1.7,.14,.12,'pkosc'); g.b(-1.,0,0,.5,.5,.2,'pkosc'); g.b(.95,0,0,.2,.7,.14,'pkosc')
        for i in range(4): g.b(-.45+i*.36,0,0,.12,.75-.12*i,.12,'pkosc')
def lapka(g,x,y,k=1.,rot=0,c='zlotoc'):   # łapka wykuta w posadzce
    g.obj(.3)
    with g.at(x,y,0,rot):
        g.b(0,0,0,.72*k,.56*k,.05,c)
        for q,e in((-.48,.44),(-.17,.68),(.17,.68),(.48,.44)): g.b(q*k,e*k,0,.22*k,.3*k,.05,c)
def klebek(g,x,y,k=1.,c='pterak',cj='pterakj'): # kamienny kłębek wełny wielkości kotka
    g.obj(); kr(g,x,y,0,.8*k,.35*k,c); kr(g,x,y,.35*k,1.15*k,1.1*k,c); kr(g,x,y,1.45*k,.8*k,.4*k,c)
    for z in(.5,.95): kr(g,x,y,z*k,1.19*k,.16*k,cj)
    g.b(x,y,1.8*k,1.2*k,.2*k,.12*k,cj); g.b(x+1.5*k,y-.8*k,0,1.1*k,.2,.14,cj)
def farby(g,x,y):                         # garnki malarzy: stąd wzięły się malowane koty
    g.obj()
    for u,v,c in((-.8,.2,'pterak'),(.1,.6,'pturkus'),(.8,-.1,'pindygo'),(-.1,-.7,'zloto')): g.b(x+u,y+v,0,.75,.75,.7,'pskala'); g.b(x+u,y+v,.7,.55,.55,.1,c); g.b(x+u*1.7,y+v*1.6,0,.5,.4,.05,c)
    g.b(x+.8,y-.1,.75,.1,.1,.9,'skrzynia'); g.b(x+.8,y-.1,1.65,.2,.2,.2,'pkosc')
def rusztowanie(g,x,y,rot=0):             # rusztowanie pod niedokończonym malowidłem
    g.obj()
    with g.at(x,y,0,rot):
        for u in(-2,2):
            for v in(-.6,.6): g.b(u,v,0,.3,.3,3.4,'ppien')
        g.b(0,0,2.1,4.8,1.6,.22,'karton'); g.b(0,-.6,1.1,4.2,.16,.2,'ppien'); g.b(-1.2,0,2.32,.6,.6,.5,'pterak'); g.b(.8,.1,2.32,.5,.5,.4,'pturkus')
def fontanna(g,x,y,rot=0):                # głowa kota, z której leci święte mleko
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.4,0,3.2,1.6,2.2,'p5murj'); g.b(0,-.3,1.2,2.,1.2,1.7,'zloto'); g.b(0,-1.,1.4,.9,.5,.6,'zloto'); g.b(0,-1.3,.1,.5,.3,1.4,'papier')
        for q in(-1,1): g.b(q*.7,-.2,2.9,.6,.5,.8,'zloto'); g.b(q*.5,-.94,2.2,.36,.06,.26,'pnoc')
def swiatlik(g,x,y,r=4.5):                # studnia światła: jasna plama na posadzce pod otworem w stropie
    g.obj(.3)
    for i in range(8):
        with g.at(x,y,0,i*45+22.5): g.b(r*.62,0,0,.9,.22,.05,'blyskj','glow')
    kr(g,x,y,0,.7,.05,'blyskj','glow'); g.swiatlo(x,y,r,'blyskj'); g.swiatlo(x,y,r*.6,'blyskj')
def grob(g,x,y,rot=0,k=1.):               # sarkofag pierwszego kota: schody, złoty kot, cztery świece
    g.obj()
    with g.at(x,y,0,rot,k): g.b(0,0,0,8.4,6.4,.5,'p5murc'); g.b(0,0,.5,7.2,5.2,.45,'p5murj'); [g.b(q*3.1,-2.1,.95,.35,.35,1.1,'pkosc') or g.b(q*3.1,-2.1,2.05,.24,.24,.35,'swiatlo','glow') for q in(-1,1)]
    a=math.radians(rot)
    M=g.at(x,y,.95*k,rot,k)
    with M: lezacy(g,0,.3,1.12,0,'zloto','pturkus')
    g.swiatlo(x,y,6)
def podest(g,x,y,k=1.):                   # stopnie pod Bramę Czasu; sam pierścień rysuje gra, bo się rusza
    g.obj()
    with bryla(x,y),g.at(x,y,0,45,k):
        g.b(0,.2,0,12.6,5.,.45,'p5murc'); g.b(0,.45,.45,11.2,3.9,.45,'p5murj'); g.b(0,.6,.9,9.6,2.8,.4,'pnoc'); g.b(0,-2.32,.1,8,.06,.24,'zloto')
        for q in(-1,1):
            g.b(q*6.5,.6,0,2.3,2.6,5.6,'p5mur'); g.b(q*6.5,.6,5.6,2.7,3.,.5,'zloto'); g.b(q*6.5,.6,6.1,1.5,1.7,1.2,'p5murj'); g.b(q*6.5,.6,7.3,.7,.8,1.2,'zloto')
            for z,c in((1.2,'pturkus'),(2.5,'pindygo'),(3.8,'pterak')): g.b(q*6.5,-.72,z,1.5,.08,.8,c); g.b(q*6.5,-.78,z+.2,.7,.06,.4,'zloto')
    g.swiatlo(x+3*.7,y-3*.7,8,'fioletj')
def pylon(g,x,y,k=1.):                    # słup przy wielkiej bramie: malowane pasy i głowa kota
    g.obj(); g.b(x,y,0,3.2*k,3.,.9,'p5murc'); g.b(x,y,.9,2.7*k,2.5,5.6,'p5murj')
    for z,c in((1.5,'pindygo'),(2.9,'pterak'),(4.3,'pturkus')): g.b(x,y,z,2.78*k,2.58,.9,c); g.b(x,y-1.31,z+.25,1.2*k,.06,.4,'zloto'); g.b(x+1.41*k,y,z+.25,.06,1.2,.4,'zloto')
    g.b(x,y,6.5,3.1*k,2.9,.5,'zloto'); g.b(x,y,7.,1.9,1.9,1.7,'czarny'); g.b(x,y-1.05,7.2,.9,.4,.6,'czarny')
    for q in(-1,1): g.b(x+q*.65,y,8.7,.55,.5,.9,'czarny'); g.b(x+q*.42,y-.97,7.95,.4,.06,.28,GLOW,'glow')
    g.b(x+.97,y-.4,7.95,.06,.4,.28,GLOW,'glow')
def podstawa(g,x,y,b,k=1.):               # cokół kryształu: stopnie i szpony, które go trzymały
    a,j,c,_=KRYSZT[b]; g.obj(.3); kr(g,x,y,0,3.*k,.1,'p5murj'); kr(g,x,y,.1,2.3*k,.08,c); kr(g,x,y,.18,1.7*k,.06,a)
    for i in range(8):
        with g.at(x,y,0,i*45): g.b(3.9*k,0,0,1.1*k,.3,.06,j,'glow')
def ziemia(g,x,y):
    q=(int(x+200)//2+int(y+200)//2)%2; l=g.litera(x,y); s=g.szum(x,y); brz=not g.odScian(x,y,1.)
    if l=='z': return ('ppiasek',.1) if s>.18 else (('p5piw' if q else 'p5piwc'),0.)
    if l=='f':                             # posadzka grobowca: tarcza zegara z dwunastoma godzinami
        dx,dy=x-AX,y-AY; d=math.hypot(dx,dy); a=(math.degrees(math.atan2(dy,dx))+360)%30
        if brz: return 'pindygo',.1
        if d<2.4: return 'zlotoc',.1
        if 7.6<d<8.6 or 16.4<d<17.6: return 'p5szlak',.1
        if 13<d<16.4 and min(a,30-a)<3.4: return 'zlotoc',.1
        if d<17: return ('p5pos' if q else 'p5posc'),0.
        return ('p5posd' if q else 'p5posc'),0.
    if l in'eg' and abs(x-HX)<6 or l=='b' and abs(x-HX)<4:                 # droga do bramy
        w=6 if l!='b' else 4; d=abs(x-HX)
        return ('pindygo' if d>w-1 else 'zlotoc' if d>w-1.99 else 'p5szlak'),.1
    if l in'lpr':
        cx,cy=SRO[l]; d=math.hypot(x-cx,y-cy); c=KRYSZT[l][3]
        if brz: return c,.1
        if 6.6<d<7.8: return c,.1
        if d<6.6: return ('p5szlak' if q else 'p5tynk'),.1
        return ('p5pos' if q else 'p5posc'),0.
    if l=='j':                             # koleina kuli
        d=abs(x-K(10,0)[0]); return ('p5posd' if d<2.6 else 'p5pos' if q else 'p5posc'),(.1 if d<2.6 else 0.)
    if brz: return 'p5posd',0.
    if s>.72: return 'ppiasek',.1
    if g.odSzlaku(x,y)<1.5: return 'p5szlak',.1
    if l=='k' and s<-.5: return g.los(['p5pos','p5posc','pturkusj','pterakj']),0.
    return ('p5pos' if q else 'p5posc'),0.
def spod(g,x,y): return 'p5spod'
def brzeg(g,x,y): g.obj(.3); g.b(x,y,0,.98,.98,.3,'p5murj' if g.R()<.7 else 'pturkus')
def wejscie(g,x,y):                       # wyjście na pustynię: jasny otwór między dwoma kotami
    for q in(-1,1): czarny(g,x+q*5.4,y+3.4,1.05,45)
    g.obj(.3); g.b(x,y-1.6,0,3.4,.5,.05,'blyskj','glow'); g.swiatlo(x,y,6,'blyskj')
    for q in(-1.1,0,1.1): lapka(g,x+q*1.4,y+3+abs(q),.9,0,'blyskj')
def drobne(g):
    mury(g); Kr=g.kratka
    def st(f,i,j,r,*a,**k):
        x,y=Kr(i,j); f(g,x,y,*a,**k); g.zajmij(x,y,r)
    def moze(f,i,j,r,od,*a,**k):
        x,y=Kr(i,j)
        if g.wolne(x,y,od): f(g,x,y,*a,**k); g.zajmij(x,y,r); return True
        print('nie weszło',f.__name__,i,j)
    # hol: słupy bramy, szpaler posągów, misy
    for q in(-1,1): x,y=HX+q*8.1,Kr(0,15)[1]+1.75; pylon(g,x,y,1.); g.zajmij(x,y,2.4); misa(g,HX+q*13.9,y-.9,1.05); g.zajmij(HX+q*13.9,y-.9,1.8)
    for i,j in((13.1,16.6),(13.1,20.3),(24.9,16.4),(24.9,20.3)): moze(posag,i,j,2.2,.8,1.05,45)
    for i in(16.3,21.7): moze(kolumna,i,21.1,1.8,.6,5.2)
    # grobowiec
    st(podest,14.35,3.05,3.); st(grob,22,2.15,4.4,0,.86)
    for i,j in((12.9,6.5),(12.9,9.5),(25.3,5.6),(25.3,9.4)): moze(czarny,i,j,2.2,.7,1.2,45)
    for i,j in((15,12.2),(23.1,12.2)): moze(misa,i,j,1.8,.6,1.1)
    for i,j,k in((18.5,1.9,1.),(24.6,3.6,.9),(24.6,10.5,1.1)): moze(skarb,i,j,2,.7,k)
    for i in range(12): a=math.radians(i*30+15); lapka(g,AX+math.cos(a)*12.,AY+math.sin(a)*12.,1.1,i*30-75)
    # komnaty z kryształami
    for l in'lpr': podstawa(g,*SRO[l],l)
    for i,j,k in((2.4,3.9,1.),(8.9,2.4,1.),(11,5.6,.95),(27.3,3.8,1.),(34.8,2.4,1.),(37.2,6.1,.9),(2.05,23.5,.95),(6.9,22.5,.95)): moze(posag,i,j,2.1,.8,k,45)
    for i,j in((5.5,2.),(11.2,3.5),(30.5,2.),(37.2,4.4),(28.5,7.2),(3.5,7.),(2.,26.5),(5.5,29.),(7.2,24.5)): moze(misa,i,j,1.6,.6,.9)
    for i,j,k in((3.5,2.3,1.),(28.5,2.4,1.),(35.5,7.1,.9),(2.5,22.1,.9),(3.5,28.9,.85)): moze(skarb,i,j,2,.7,k)
    # sala kolumn, sień, warsztat malarzy
    for i,j in((2.1,15.5),(7.2,16.5),(2.1,19.5),(6.5,20.4),(4.5,14.9)): moze(kolumna,i,j,1.9,.7,5.)
    for i,j in((4.6,18.2),): moze(zlamana,i,j,2.8,1.2)
    st(rusztowanie,4.6,9.1,2.8,0)
    for i,j in((3.2,9.9),(6.9,10.4),(2.4,12.8),(6.8,13)): moze(farby,i,j,1.6,.7)
    moze(wazy,9.2,17.2,1.8,.7)
    # sala mleka
    st(fontanna,11,26.35,1.8,0)
    for i,j in((9.,25.5),(14.1,25.5),(9.,28.5),(14.1,27.5)): moze(posag,i,j,2.1,.7,.9,45)
    pass
    # przedsionek
    for i,j in((16.2,25.3),(22,25.3)): moze(misa,i,j,1.6,.6,.95)
    moze(klebek,16.3,28.2,1.7,.8,1.2,'pindygo','pindygoj'); moze(wazy,21.9,27.3,1.8,.7); moze(gruz,17.3,29.2,1.6,.6)
    # sala sarkofagów, korytarz strzałek, schowek
    for i,j,r in((30.6,18.3,0),(32.1,16.4,90),(26.9,15.5,90)): moze(lezacy,i,j,3.,1.4,.95,r,*g.los([('zloto','pindygo'),('p5murj','pterak'),('zloto','pturkus')]))
    for i,j in((32.3,14.5),(30.5,18.2)): moze(misa,i,j,1.6,.6,.9)
    for i,j in((33.9,9.4),(36.4,14.5),(33.9,17.5)): moze(czarny,i,j,1.9,.6,.85,45)
    for i,j,k in((27.5,11.4,.9),(31.5,11.4,.9),(29.5,10.5,.8)): moze(skarb,i,j,2,.7,k)
    moze(wazy,30.5,9.,1.6,.5)
    # zasypany skarbiec
    for i,j,k in((29.5,27.9,1.),(34.5,23.9,1.),(37.2,25.5,1.1),(34.5,28.5,.9),(28.,27.5,.85)): moze(skarb,i,j,2.2,.7,k)
    for i,j in((31.5,25.6),(36.1,23.7),(31.5,24.6)): moze(misa,i,j,1.6,.6,.85)
    moze(zlamana,31.2,27.8,2.6,1.1)
    # studnie światła
    for i,j,r in((19,20.6,5.),(4.6,10.7,4.6),(30.4,14.6,4.6),(11.7,24.5,4.2),(35,12,4.2),(19,26.6,4.6)): x,y=Kr(i,j); swiatlik(g,x,y,r)
    # szkielety obiadów, monety, okruchy, piasek
    nie=lambda x,y:g.litera(x,y) not in 'fgbj' and not(g.litera(x,y)=='e' and abs(x-HX)<7)
    waz=lambda x,y:sum(g.podloga(x+u,y) for u in range(-8,9))>12 and sum(g.podloga(x,y+u) for u in range(-8,9))>12 # nie w wąskich przejściach
    wsz=lambda x,y:g.litera(x,y) not in 'fgbj'
    brz=lambda x,y:nie(x,y) and waz(x,y) and not g.odScian(x,y,2.6)
    g.rozrzuc(22,lambda g,x,y:waza(g,x,y,g.los([.8,1.,1.15]),g.los(['pterak','pindygo','pturkus','p5murc'])),1.,3,brz); g.rozrzuc(16,lambda g,x,y:gruz(g,x,y,g.los([.7,.9,1.1])),1.1,4,brz)
    g.rozrzuc(10,lambda g,x,y:skarb(g,x,y,g.los([.55,.7])),1.1,5,brz); g.rozrzuc(26,lambda g,x,y:piach(g,x,y,g.los([.7,1.,1.3])),1.3,3,brz); g.rozrzuc(14,lambda g,x,y:osc(g,x,y,1.,g.R()*360),.9,4,wsz)
    g.rozrzuc(34,lambda g,x,y:lapka(g,x,y,.9,g.R()*360,'p5posd'),.8,2.5,nie); g.rozrzuc(110,okruch,.5,1.,wsz); g.rozrzuc(60,monety,.6,1.4,lambda x,y:g.litera(x,y) in'lprzoe')
    g.rozrzuc(26,okruch,.5,2.,lambda x,y:g.litera(x,y)=='f' and math.hypot(x-AX,y-AY)>17)
# ---------- atlas do losowych map (poziomy 1 i 2): mur z kawałków 2 na 2 klocki, który sam układa się w korytarze i sale ----------
def lico(g,x,y,w,f):                      # f(b) maluje obie widoczne ściany bloku o boku w; b(u, z, szer, wys, barwa, grubość) = płytka, u = w bok od środka
    f(lambda u,z,a,h,c,d=.08,t='plain':g.b(x+u,y-w/2-d/2+.02,z,a,d,h,c,t)); f(lambda u,z,a,h,c,d=.08,t='plain':g.b(x+w/2+d/2-.02,y+u,z,d,a,h,c,t))
def cegly(g,x,y,w,z,gora):                # warstwy wielkich cegieł na przemian
    i=0; L_=['p5mur','p5mur','p5mur','p5murj','p5murc']
    while z<gora-.05:
        h=min(.95,gora-z)
        if i%2: g.b(x-w/4,y,z,w/2,w,h,g.los(L_)); g.b(x+w/4,y,z,w/2,w,h,g.los(L_))
        else: g.b(x,y,z,w,w,h,g.los(L_))
        z+=h; i+=1
def blokm(g,x,y,h=3.7,co='',w=2.):        # wysoki mur: cokół, cegły, malowany pas, gzyms i ciemny wierzch
    g.obj(.4); g.b(x,y,0,w+.04,w+.04,.7,'p5murc'); gora=h-1.05; cegly(g,x,y,w,.7,gora)
    g.b(x,y,gora,w+.03,w+.03,.42,'p5tynk'); n=int(w/.5)
    lico(g,x,y,w,lambda b:[b(-w/2+.25+i*.5,gora+.08,.3,.26,('pturkus','pterak')[i%2]) for i in range(n)])
    g.b(x,y,gora+.42,w+.16,w+.16,.3,'p5murj'); g.b(x,y,h-.33,w,w,.33,'p5gora')
    if co=='znak':
        q=g.los(ZNAK)
        def f(b):
            b(0,.95,1.5,gora-1.1,'p5tynk')
            for r,l in enumerate(q):
                for i,c in enumerate(l):
                    if c!='.': b(-.4+i*.4,1.1+(2-r)*.4,.4,.4,BARM[c],.16)
        lico(g,x,y,w,f)
    elif co=='nisza': lico(g,x,y,w,lambda b:(b(0,.9,1.1,1.5,'pnoc'),b(0,.9,.7,.2,'zlotoc',.36),b(0,1.1,.5,.6,'zloto',.3),b(0,1.6,.46,.4,'zloto',.34),b(-.15,1.95,.14,.2,'zloto',.3),b(.15,1.95,.14,.2,'zloto',.3)))
    elif co=='oczy': lico(g,x,y,w,lambda b:(b(0,1.35,1.3,.7,'pnoc'),b(-.3,1.55,.26,.26,'blyskj',.14,'glow'),b(.3,1.55,.26,.26,'blyskj',.14,'glow')))
    elif co=='pochodnia': lico(g,x,y,w,lambda b:(b(0,1.2,.5,.8,'zlotoc',.16),b(0,1.6,.4,.7,'skrzynia',.44),b(0,2.2,.6,.24,'zlotoc',.6),b(0,2.4,.5,.4,'czerj',.5,'glow'),b(0,2.6,.3,.5,'swiatlo',.44,'glow'))); g.swiatlo(x,y-2.2,3.2); g.swiatlo(x+2.2,y,3.2)
    elif co=='lapa': lico(g,x,y,w,lambda b:(b(0,.95,1.3,gora-1.1,'pindygo'),b(0,1.15,.6,.45,'zloto',.12),b(-.4,1.55,.22,.36,'zloto',.12),b(-.13,1.7,.22,.36,'zloto',.12),b(.13,1.7,.22,.36,'zloto',.12),b(.4,1.55,.22,.36,'zloto',.12)))
    elif co=='dziura': lico(g,x,y,w,lambda b:(b(-.3,1.,.9,.8,'p5murc'),b(.2,1.5,.7,.5,'p5gora'),b(-.5,1.9,.4,.4,'p5gora')))
def bloczek(g,x,y,h=1.7,co='',w=2.):      # niski mur bliżej kamery
    g.obj(.4); g.b(x,y,0,w+.04,w+.04,.5,'p5murc'); cegly(g,x,y,w,.5,h-.5); g.b(x,y,h-.5,w+.12,w+.12,.24,'p5murj'); g.b(x,y,h-.26,w,w,.26,'p5gora')
    if co=='pas': lico(g,x,y,w,lambda b:[b(-.75+i*.5,.65,.3,.4,('pturkus','pterak')[i%2]) for i in range(4)])
    elif co=='piach': kr(g,x-.1,y+.1,h,.75,.16,'ppiasek'); g.b(x+.2,y-.2,h+.16,.6,.5,.12,'ppiasekj')
def plaski(g,x,y,h=1.1,w=1.9): g.obj(.4); g.b(x,y,0,w,w,h-.42,g.los(['p5mur','p5mur','p5murj'])); g.b(x,y,h-.42,w+.1,w+.1,.2,'p5murj'); g.b(x,y,h-.22,w-.04,w-.04,.22,'p5gora')
def kolos(g,x,y,k=1.5,c='p5murj',cj='p5murc'): # posąg wielki jak dom, w chuście w pasy
    posag(g,x,y,k,45,c,cj)
    with g.at(x,y,0,45,k):
        for q in(-1,1): [g.b(q*.84,.12,1.05+2.5+i*.3,.3,1.,.3,('zloto','pindygo')[i%2]) for i in range(5)]
        g.b(0,-.2,1.05+3.9,1.7,.9,.22,'zloto'); g.b(0,-.75,1.05+4.05,.24,.2,.5,'czer')
def wrota(g,x,y,k=1.):                    # zapieczętowane wrota: dwa słupy, skrzydlate słońce, zamek w kształcie łapy
    g.obj()
    with bryla(x,y,(0,0,2.1,2.1)),g.at(x,y,0,45,k):
        g.b(0,.2,0,7.6,2.6,.4,'p5murc'); g.b(0,.5,.4,4.4,1.2,4.6,'pnoc')
        for q in(-1,1):
            g.b(q*2.8,.2,.4,1.9,2.,5.4,'p5mur'); [g.b(q*2.8,-.84,1.+j*1.5,1.3,.1,.9,c) for j,c in enumerate(('pturkus','pterak','pindygo'))]; g.b(q*2.8,.2,5.8,2.2,2.3,.4,'zloto')
            g.b(q*1.,-.16,.4,1.8,.2,4.,'pterakc'); [g.b(q*1.,-.28,.8+j*.95,1.4,.1,.6,'pterak') for j in range(4)]
        g.b(0,-.4,1.9,1.1,.2,1.,'zloto'); [g.b(u,-.4,v,.26,.2,.4,'zloto') for u,v in((-.5,2.85),(-.18,3.05),(.18,3.05),(.5,2.85))]
        g.b(0,.1,5.,4.2,1.8,1.1,'p5murj'); g.b(0,-.85,5.2,1.,.12,.8,'czer'); [g.b(q*1.2,-.82,5.35,1.3,.1,.5,'zloto') for q in(-1,1)]; g.b(0,.2,6.1,5.4,2.,.4,'zloto'); g.b(0,.2,6.5,4.6,1.6,.3,'p5gora')
    g.swiatlo(x+2.6,y-2.6,5.)
def skarbiec(g,x,y):
    with bryla(x,y,(0,0,2.,2.)): skarb(g,x,y,1.9); posag(g,x-.6,y+.6,.7,45)
def stolb(g,x,y,rot=0):                   # stół balsamisty: ktoś już prawie owinięty, obok haki i miska
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1.7,1.7): g.b(q,0,0,.5,1.6,1.,'p5murc'); g.b(q,-.82,.2,.4,.1,.5,'zloto')
        g.b(0,0,1.,4.6,2.1,.35,'p5murj'); g.b(.1,0,1.35,2.6,1.1,.7,'pkosc'); [g.b(-.9+i*.5,0,1.33,.2,1.16,.78,'krem') for i in range(5)]; g.b(-1.6,0,1.35,1.,1.1,1.,'pkosc'); g.b(-1.6,-.56,1.75,.8,.06,.2,'tusz')
        for q in(-1,1): g.b(-1.6,q*.36,2.35,.4,.3,.4,'pkosc')
        g.b(1.9,-.5,1.35,.6,.6,.4,'pturkus'); g.b(1.9,.5,1.35,.3,.3,.8,'pterak'); g.b(1.5,.3,2.,.8,.12,.12,'zlotoc')
def urny(g,x,y,rot=0):                    # półka z czterema urnami, każda ma inną głowę
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,4.4,1.3,.7,'p5murc'); g.b(0,0,.7,4.7,1.5,.2,'p5murj')
        for i,c in enumerate(('czer','pturkus','zielj','fiolet')):
            X=-1.65+i*1.1; g.b(X,0,.9,.8,.8,.9,'p5tynk'); g.b(X,0,1.2,.86,.86,.24,c); g.b(X,0,1.8,.6,.6,.2,'zlotoc'); g.b(X,-.05,2.,.62,.6,.55,'czarny' if i%2 else 'zloto')
            if i<3: [g.b(X+q*.2,0,2.55,.16,.2,.3,'czarny' if i%2 else 'zloto') for q in(-1,1)]
            g.b(X,-.4,2.1,.24,.2,.2,'tusz')
def regal(g,x,y,rot=0):                   # regał z belami bandaży
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.5,0,3.6,.2,3.4,'skrzynia'); [g.b(q*1.75,0,0,.2,1.2,3.5,'wieko') for q in(-1,1)]
        for j in range(3):
            g.b(0,0,.3+j*1.05,3.5,1.2,.16,'wieko')
            for i in range(4):
                if (i*3+j)%5: g.b(-1.25+i*.82,-.1,.46+j*1.05,.66,.8,.62,('pkosc','krem','pkosc','pterakj')[(i+j)%4]); g.b(-1.25+i*.82,-.52,.62+j*1.05,.26,.06,.26,'p5murc')
        g.b(1.1,-.7,.46,.3,.08,1.5,'krem')
def wanna(g,x,y):                         # kąpiel w soli: na wierzchu widać tylko uszy i łapy
    g.obj(); g.b(x,y,0,4.,2.4,.4,'p5murc'); g.b(x,y,.4,4.2,2.6,.8,'p5murj'); g.b(x,y,1.2,3.6,2.,.06,'papier'); [g.b(x+u,y+v,1.24,.8,.6,.14,'krem') for u,v in((-.9,.4),(.4,-.3),(1.1,.5))]
    g.b(x-1.2,y,1.2,.8,.8,.5,'bury'); [g.b(x-1.2,y+q*.28,1.7,.24,.2,.36,'bury') for q in(-1,1)]; g.b(x-.78,y,1.4,.06,.5,.14,'tusz'); [g.b(x+1.2,y+q*.35,1.2,.36,.34,.6,'bury') for q in(-1,1)]
    lico(g,x,y,2.6,lambda b:None); g.b(x,y-1.34,.6,2.6,.08,.36,'pturkus')
def trumna(g,x,y,rot=0,c='pindygo',ot=False): # stojąca skrzynia mumii; ot = uchylona, ktoś zerka
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,2.2,1.4,.3,'p5murc')
        for z,w,h in((.3,1.5,.8),(1.1,1.9,1.4),(2.5,1.6,.5),(3.,1.3,1.)): g.b(0,.1,z,w,1.1,h,'pnoc' if ot else 'zloto')
        if ot:
            g.b(0,-.1,.5,1.1,.9,2.2,'pkosc'); g.b(0,-.15,2.7,1.,.9,.9,'pkosc'); g.b(0,-.62,3.05,.7,.06,.22,'tusz'); [g.b(q*.2,-.66,3.1,.14,.06,.14,'blyskj','glow') for q in(-1,1)]; [g.b(q*.3,-.1,3.6,.26,.3,.36,'pkosc') for q in(-1,1)]
            with g.at(1.5,-.5,0,55): [g.b(0,0,z,w,.24,h,'zloto') for z,w,h in((.3,1.5,.8),(1.1,1.9,1.4),(2.5,1.6,.5),(3.,1.3,1.))]
        else:
            [g.b(0,-.48,.5+i*.5,1.3,.1,.24,c) for i in range(4)]; g.b(0,-.5,3.1,.9,.1,.7,'czarny'); [g.b(q*.22,-.58,3.4,.2,.06,.2,'zloto') for q in(-1,1)]; [g.b(q*.36,.1,4.,.3,.4,.4,'zloto') for q in(-1,1)]; g.b(0,-.52,2.5,1.5,.1,.2,'pturkus')
def sznurb(g,x,y,rot=0):                  # bandaże schną na sznurze
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*2.8,0,0,.6,.6,.3,'p5murc'); g.b(q*2.8,0,.3,.26,.26,3.4,'ppien')
        g.b(0,0,3.4,5.6,.1,.1,'tusz')
        for i in range(6): h=(2.2,1.2,2.7,1.6,2.4,.9)[i]; g.b(-2.1+i*.84,0,3.5-h,.5,.14,h,('pkosc','krem')[i%2]); g.b(-2.1+i*.84,-.1,3.3-h*.5,.5,.06,.2,'p5murc')
def dzwig(g,x,y,k=1.):                    # drewniany dźwig z kołem do chodzenia, na haku wisi blok
    g.obj()
    with bryla(x,y,(0,0,1.8,1.8)),g.at(x,y,0,45,k):
        g.b(0,.6,0,5.4,3.,.4,'ppien'); [g.b(q*1.6,.6,.4,.5,.5,5.,'skrzynia') for q in(-1,1)]; g.b(0,.6,5.4,4.2,.7,.5,'wieko'); g.b(0,-1.4,5.9,.5,5.6,.5,'skrzynia'); g.b(0,.9,5.6,.9,.9,1.4,'wieko')
        for i in range(10): a=i*math.pi/5; g.b(1.95,.6+math.cos(a)*1.5,2.+math.sin(a)*1.5,.7,.9,.5,('wieko','ppien')[i%2])
        g.b(1.95,.6,1.4,.8,.5,1.4,'skrzynia'); g.b(0,-3.9,3.2,.12,.12,2.7,'tusz'); g.b(0,-3.9,1.6,1.9,1.9,1.6,'p5mur'); g.b(0,-3.9,1.55,2.,.3,1.7,'pterak'); g.b(0,-3.9,3.2,.5,.5,.3,'stal')
def stos(g,x,y,k=1.):                     # paleta kamiennych bloków
    g.obj(); g.b(x,y,0,3.*k,2.4*k,.3*k,'ppien')
    for u,v,z,c in((-.7,-.5,.3,'p5mur'),(.7,-.5,.3,'p5murj'),(-.7,.6,.3,'p5murj'),(.7,.6,.3,'p5mur'),(-.4,0,1.3,'p5murj'),(.8,.3,1.3,'p5mur')): g.b(x+u*k,y+v*k,z*k,1.3*k,1.04*k,.98*k,c)
    g.b(x-.4*k,y-.54*k,1.6*k,.4*k,.06,.4*k,'pterak')
def sanie(g,x,y,rot=0):                   # blok na saniach i lina, którą nikt nie chce ciągnąć
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-.8,.8): g.b(0,q,0,4.4,.34,.4,'skrzynia'); g.b(-2.3,q,.2,.5,.34,.5,'skrzynia')
        g.b(0,0,.4,3.4,2.2,.2,'wieko'); g.b(.2,0,.6,2.6,2.,1.9,'p5mur'); g.b(.2,0,1.2,2.68,2.08,.24,'pterakj'); g.b(.2,-1.03,1.6,.9,.06,.6,'p5tynk'); g.b(-3.1,-.3,0,1.6,.18,.16,'krem'); g.b(-3.8,.2,0,.18,1.1,.16,'krem')
def zaprawa(g,x,y):                       # koryto z zaprawą i kielnia
    g.obj(); g.b(x,y,0,2.8,1.9,.8,'ppien'); g.b(x,y,.7,2.4,1.5,.16,'pskalaj'); g.b(x+.4,y+.1,.86,.9,.7,.3,'pskala'); g.b(x-.5,y-.1,.86,.7,.5,.08,'stalj'); g.b(x-.9,y-.1,.9,.5,.16,.5,'skrzynia')
def plany(g,x,y,rot=0):                   # stół z planem piramidy, przyciśniętym dzbankiem
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1.3,1.3): g.b(q,0,0,.2,1.4,1.3,'ppien')
        g.b(0,0,1.3,3.4,1.9,.2,'wieko'); g.b(0,-.05,1.5,2.7,1.5,.05,'pindygoj'); [g.b(0,-.5+i*.3,1.55,1.6-i*.4,.1,.03,'papier') for i in range(4)]; g.b(1.3,.5,1.5,.5,.5,.7,'pterak'); g.b(-1.1,.55,1.55,.9,.2,.2,'krem')
def znakr(g,x,y):                         # znak: uwaga, robota
    g.obj(); g.b(x,y,0,1.2,1.2,.24,'p5murc'); g.b(x,y,.2,.24,.24,1.7,'ppien')
    with g.at(x,y,0,45): g.b(0,-.14,1.5,2.,.16,1.6,'czer'); g.b(0,-.24,1.66,1.66,.1,1.28,'papier'); g.b(0,-.32,1.8,.5,.06,.4,'tusz'); [g.b(u,-.32,v,.2,.06,.28,'tusz') for u,v in((-.38,2.2),(-.12,2.36),(.14,2.36),(.4,2.2))]
def pacholek(g,x,y): g.obj(); [g.b(x,y,z,w,w,h,c) for z,w,h,c in((0,1.,.16,'czerc'),(.16,.72,.3,'czer'),(.46,.56,.26,'papier'),(.72,.42,.3,'czer'),(1.02,.26,.3,'papier'))]
def piramidka(g,x,y):                     # nieskończona piramida z rusztowaniem i flagą
    g.obj(); W_=7.6
    for i in range(5): w=W_-i*1.4; g.b(x,y,i*1.2,w,w,1.2,('p5mur','p5murj')[i%2]); g.b(x,y,i*1.2+1.1,w+.06,w+.06,.12,'p5murc')
    g.b(x-.4,y+.4,6.,.9,1.2,.9,'p5mur'); lico(g,x,y,W_,lambda b:(b(0,0,1.7,1.9,'pnoc'),b(0,1.9,2.2,.3,'zloto',.2)))
    for q in(-2.6,-.9): g.b(x+q,y-4.3,0,.2,.2,5.,'ppien'); g.b(x+4.3,y+q,0,.2,.2,5.,'ppien')
    for z in(1.9,3.9): g.b(x-1.7,y-4.2,z,2.4,.9,.16,'wieko'); g.b(x+4.2,y-1.7,z,.9,2.4,.16,'wieko')
    g.b(x+.6,y-.4,6.,.14,.14,2.4,'skrzynia'); g.b(x+1.2,y-.4,7.6,1.1,.1,.7,'czer')
def rampa(g,x,y,rot=0):                   # pochylnia z ubitej ziemi
    g.obj()
    with g.at(x,y,0,rot): [g.b(-1.6+i*.8,0,0,.8,2.4,.4+i*.42,('p5mur','p5murj')[i%2]) for i in range(5)]; g.b(2.3,0,0,.6,2.6,2.6,'p5murc'); [g.b(-1.6+i*.8,0,.4+i*.42,.24,2.,.08,'ppien') for i in range(5)]
def kreda(g,x,y,rot=0,d=3.):              # kreski budowniczych na posadzce
    g.obj(.3)
    with g.at(x,y,0,rot): g.b(0,0,0,d,.14,.04,'papier'); [g.b(q*d/2,0,0,.14,.7,.04,'papier') for q in(-1,1)]; g.b(0,.5,0,.5,.14,.04,'papier')
def rolka(g,x,y,rot=0):                   # rozwinięty bandaż
    g.obj(.3)
    with g.at(x,y,0,rot): g.b(0,0,0,2.6,.42,.06,'pkosc'); g.b(1.5,0,0,.6,.5,.5,'krem'); g.b(-1.3,.3,0,.5,.7,.06,'pkosc')
def obelisk(g,x,y,h=6.): g.obj(); g.b(x,y,0,2.2,2.2,.5,'p5murc'); g.b(x,y,.5,1.6,1.6,h-1.6,'p5murj'); g.b(x,y,h-1.1,1.1,1.1,.6,'zloto'); g.b(x,y,h-.5,.6,.6,.5,'zloto'); lico(g,x,y,1.6,lambda b:[b(0,.9+i*.8,.8,.5,('pindygo','pterak','pturkus')[i%3]) for i in range(int((h-2.4)/.8))])
def grobm(g,x,y):
    with bryla(x,y,(0,0,2.,2.)): grob(g,x,y,45,.8)
ZIE=('p5pos p5posc p5posd p5szlak p5tynk ppiasek pindygo zlotoc p5spod pturkus','p5szlak ppiasek pindygo zlotoc','p5posd','p5posd',['swiatlo','blyskj'])
def atlas(rz):
    A=lambda f,*a:lambda g,x,y:f(g,x,y,*a)
    rz('kuku',*[A(blokm,3.7,co) for co in('','','','znak','znak','znak','nisza','oczy','pochodnia','lapa','dziura')]); rz('zboze',*[A(bloczek,1.7,co) for co in('','','','pas','pas','piach')])
    rz('drzewo',A(blokm,4.2,'',2.6),A(blokm,4.2,'znak',2.6),A(blokm,5.2,'',2.6),A(blokm,5.2,'lapa',2.6),A(blokm,6.2,'',2.6),A(obelisk,6.4),A(kolumna,5.2)); rz('niski',A(plaski),A(plaski),A(plaski,1.),A(plaski,1.1,1.6),A(gruz,.8))
    rz('kolos',A(kolos,1.75),A(kolos,1.6,'czarny','czarnyp')); rz('wrota',wrota); rz('skarbiec',skarbiec); rz('grob',grobm); rz('piramidka',piramidka); rz('dzwig',A(dzwig,1.))
    rz('posag',A(posag,1.,45),A(posag,.85,45),A(czarny,1.,45)); rz('lezacy',A(lezacy,.95,0),A(lezacy,.95,90,'p5murj','pterak')); rz('skarb',A(skarb,1.),A(skarb,.8)); rz('misa',A(misa,.95)); rz('kolumna',A(kolumna,5.),A(kolumna,4.2,1.,'pterak')); rz('zlamana',zlamana)
    rz('waza',A(waza,1.,'pterak'),A(waza,1.15,'pindygo','zloto'),A(waza,.85,'pturkus')); rz('wazy',wazy); rz('gruz',A(gruz,.8),A(gruz,1.1)); rz('farby',farby); rz('rusztowanie',A(rusztowanie,0),A(rusztowanie,90)); rz('klebek',A(klebek,1.2),A(klebek,1.,'pindygo','pindygoj')); rz('fontanna',A(fontanna,0))
    rz('stolb',A(stolb,0),A(stolb,90)); rz('urny',A(urny,0),A(urny,90)); rz('regal',A(regal,0),A(regal,90)); rz('wanna',wanna); rz('trumna',A(trumna,0),A(trumna,90,'pterak'),A(trumna,20,'pindygo',True)); rz('sznurb',A(sznurb,0),A(sznurb,90))
    rz('stos',A(stos,1.),A(stos,.8)); rz('sanie',A(sanie,0),A(sanie,90)); rz('zaprawa',zaprawa); rz('plany',A(plany,0),A(plany,90)); rz('znakr',znakr); rz('pacholek',pacholek); rz('rampa',A(rampa,0),A(rampa,90))
    rz('swiatlik',A(swiatlik,4.5)); rz('piach',A(piach,.8),A(piach,1.2)); rz('osc',A(osc,1.,20),A(osc,1.,110)); rz('lapka',*[A(lapka,.9,r,'p5posd') for r in(0,60,140)]); rz('lapkaz',*[A(lapka,1.1,i*30-75) for i in range(12)]); rz('okruch',*ile(okruch,3)); rz('monety',*ile(monety,3)); rz('kreda',A(kreda,0),A(kreda,90,4.)); rz('rolka',A(rolka,20),A(rolka,110))
def nic(g,x,y,h): pass
BIOM=dict(ziemia=ziemia,spod=spod,woda=['papier','papier','krem'],brzegwody=brzeg,wejscie=wejscie,drobne=drobne,fuga='p5posd',kreska='p5posd',rozstaw=4.4,prog=5.6,drzewa=[(1,nic)],niskie=[(1,nic)])
if __name__=='__main__':
    if U.sprawdz(): U.zapisz(KLIENT+'/UkladPus5.luau')
