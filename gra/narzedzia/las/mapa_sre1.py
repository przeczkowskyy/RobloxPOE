# Kraina średniowiecza 1: TOURNAMENT GREEN. Łąka turniejowa: namioty w pasy, proporce, trybuny, szranki i stoiska. Mapy są losowe, tu są tylko rzeczy (atlas) i farby ziemi.
import math
PARY=[('s1czer','s1bial'),('s1nieb','s1bial'),('s1zolt','s1zie'),('s1fio','s1zolt'),('s1zie','s1bial'),('s1czer','s1zolt'),('s1nieb','s1zolt'),('s1roza','s1bial')]
def dysk(g,x,y,z,w,h,c,kind='plain'):     # okrągła warstwa, w = średnica
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def pasy(g,x,y,z,r,h,n,a,b,gr=.3,k0=0.):  # okrągła ściana z n pasów na przemian
    w=2*r*math.tan(math.pi/n)*1.04
    for i in range(n):
        with g.at(x,y,z,k0+i*360/n): g.b(0,-r+gr/2,0,w,gr,h-(.02 if i%2 else 0),b if i%2 else a)
def stozek(g,x,y,z,r,h,n,a,b,k=5,wkl=.16,k0=0.): # dach namiotu: k pięter z klinów na przemian, lekko wklęsły
    prom=[r*(1-j/k)*(1-wkl*math.sin(j/k*math.pi)*1.6)+.1 for j in range(k+1)]
    for j in range(k):
        rr=prom[j]; r0=max(0,prom[j+1]-.22); w=2*rr*math.tan(math.pi/n)*1.02; dysk(g,x,y,z+h*j/k,max(.3,rr*1.5),h/k-.03,a)
        for i in range(n):
            with g.at(x,y,z+h*j/k,k0+i*360/n): g.b(0,-(r0+rr)/2,0,w*(1. if i%2 else .92),rr-r0,h/k+(0. if i%2 else .02),b if i%2 else a)
def proporzec(g,x,y,z,h,c,dl=1.5,maszt='s1drew'):  # maszt z trójkątną chorągiewką
    g.b(x,y,z,.18,.18,h,maszt); g.b(x,y,z+h,.34,.34,.3,'zloto')
    for i in range(4): g.b(x+.16+dl*(i+.5)/4,y-.02*i,z+h-.85+.09*i,dl/4+.02,.12,.78-.18*i,c)
def tarcza(g,x,y,z,k,a,b,zn=0):           # tarcza herbowa patrząca na -y; zn = krzyż, pas, romb, łapka
    g.b(x,y,z+.55*k,1.2*k,.16,.95*k,'s1stal'); g.b(x,y,z+.2*k,.9*k,.16,.4*k,'s1stal'); g.b(x,y,z,.45*k,.16,.25*k,'s1stal')
    g.b(x,y-.06,z+.6*k,1.02*k,.16,.8*k,a); g.b(x,y-.06,z+.28*k,.72*k,.16,.36*k,a); g.b(x,y-.06,z+.1*k,.3*k,.16,.2*k,a)
    if zn==0: g.b(x,y-.12,z+.3*k,.22*k,.16,1.05*k,b); g.b(x,y-.12,z+.85*k,.96*k,.16,.22*k,b)
    elif zn==1:
        for i in range(4): g.b(x-.36*k+i*.24*k,y-.12,z+.4*k+i*.22*k,.3*k,.16,.26*k,b)
    elif zn==2: g.b(x,y-.12,z+.5*k,.36*k,.16,.7*k,b); g.b(x,y-.12,z+.68*k,.66*k,.16,.34*k,b)
    else:
        g.b(x,y-.12,z+.46*k,.44*k,.16,.36*k,b); [g.b(x+q*k,y-.12,z+.9*k+(0 if abs(q)>.2 else .14*k),.18*k,.16,.2*k,b) for q in(-.34,-.12,.12,.34)]
def bela(g,x,y,rot=0,k=1.):               # okrągła bela siana
    g.obj()
    with g.at(x,y,0,rot,k):
        for q,w in((1.7,.85),(1.36,1.36),(.85,1.7)): g.b(0,0,.85-w/2,1.5,q,w,'s1siano')
        for s in(-1,1):
            for q,w in((1.1,.5),(.5,1.1),(.85,.85)): g.b(s*.74,0,.85-w/2,.1,q,w,'s1sianoc')
            g.b(s*.8,0,.7,.06,.3,.3,'s1siano')
        for s in(-.4,.4): g.b(s,0,.02,.1,1.5,1.72,'s1drew')
def kostka(g,x,y,rot=0):                  # dwie kostki siana, na nich trzecia
    g.obj()
    with g.at(x,y,0,rot):
        for a,b,z in((-.8,0,0),(.8,.1,0),(0,0,.9)): g.b(a,b,z,1.5,1.1,.88,'s1siano'); [g.b(a+q,b,z-.0,.1,1.14,.92,'s1drew') for q in(-.4,.4)]
def beczka(g,x,y,k=1.,c='s1drew',pelna=None):
    g.obj(); dysk(g,x,y,0,1.2*k,.35*k,c); dysk(g,x,y,.35*k,1.36*k,.6*k,c); dysk(g,x,y,.95*k,1.2*k,.35*k,c); dysk(g,x,y,.22*k,1.3*k,.13*k,'s1stalc'); dysk(g,x,y,1.*k,1.3*k,.13*k,'s1stalc'); dysk(g,x,y,1.3*k,1.*k,.04,pelna or 's1drewj')
    if pelna=='czer':
        for a,b in((-.2,.1),(.2,.2),(0,-.24),(.05,.02)): g.b(x+a*k,y+b*k,1.3*k,.36*k,.36*k,.3*k,g.los(['czer','s1czerj','s1ziej']))
def skrzynka(g,x,y,rot=0,co=None):
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,1.4,1.2,1.,'s1drewj'); [g.b(0,0,z,1.46,1.26,.16,'s1drew') for z in(0,.84)]; [g.b(a,b,0,.18,.18,1.02,'s1drewc') for a in(-.66,.66) for b in(-.56,.56)]
        if co: [g.b(a,b,.95,.42,.42,.36,c) for a,b,c in zip((-.36,.1,.42,-.2,.3),(.2,.3,-.1,-.26,-.34),co*5)]
def palisada(g,x,y,h=2.6,rot=0,n=5,c='s1drew'):   # zaostrzone pale, na nich czasem tarcza
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(n):
            a=(i-(n-1)/2)*.78; e=h+(i*37%5-2)*.1; g.b(a,(i%2)*.08,0,.72,.72,e,c if i%2 else 's1drewj'); g.b(a,(i%2)*.08,e,.46,.46,.26,'s1drewj'); g.b(a,(i%2)*.08,e+.26,.22,.22,.22,'s1drewj')
        g.b(0,-.42,h*.3,n*.78,.18,.26,'s1drewc'); g.b(0,-.42,h*.72,n*.78,.18,.26,'s1drewc')
def palisadaT(g,x,y,h=2.8,rot=0,nr=0):
    palisada(g,x,y,h,rot); a,b=PARY[nr%8]
    with g.at(x,y,0,rot): tarcza(g,0,-.62,h*.22,1.1,a,b,nr%4)
def namiot(g,x,y,h,c=None,r=None,otw=True):       # okrągły pawilon w pasy z falbaną i proporcem
    a,b=c or g.los(PARY); r=r or 1.35+h*.13; g.obj(); s=h*.4; n=12
    pasy(g,x,y,0,r,s,n,a,b); dysk(g,x,y,0,r*1.7,s,'s1drewc'); dysk(g,x,y,0,2*r+.3,.16,'s1drewc')
    for i in range(n):                     # falbana w ząbki
        with g.at(x,y,s,i*30): g.b(0,-r-.1,-.42,r*.5,.16,.55,b if i%2 else a); g.b(0,-r-.1,-.66,r*.24,.16,.3,b if i%2 else a)
    dysk(g,x,y,s+.08,2*r+.5,.16,'zloto'); stozek(g,x,y,s+.2,r+.3,h*.42,n,a,b); z=s+.2+h*.42
    dysk(g,x,y,z-.1,.5,.3,'zloto'); proporzec(g,x,y,z,h*.18+.5,a,1.3)
    if otw:                                # rozchylone wejście
        g.b(x,y-r-.02,0,r*.62,.2,s*.8,'s1czerc' if a!='s1czer' else 'mrok'); g.b(x,y-r-.05,0,r*.4,.2,s*.72,'mrok'); g.b(x-r*.4,y-r-.12,0,r*.2,.2,s*.84,b); g.b(x+r*.4,y-r-.12,0,r*.2,.2,s*.84,b)
    for i in(0,1,2,5): 
        k=math.radians(i*45-70); g.b(x+math.cos(k)*(r+.95),y+math.sin(k)*(r+.95),0,.2,.2,.4,'s1drewc')
def dlugi(g,x,y,h,c=None,rot=0):          # długi namiot rycerski: dwuspadowy, w pasy
    a,b=c or g.los(PARY); g.obj(); w=4.6; gl=3.2; s=h*.42; n=8
    with g.at(x,y,0,rot):
        for i in range(n):
            u=-w/2+(i+.5)*w/n; k=a if i%2 else b; g.b(u,0,0,w/n+.01,gl,s,k); g.b(u,-gl/2-.06,s-.4,w/n+.01,.2,.42,b if i%2 else a); g.b(u,-gl/2-.06,s-.62,w/n*.55,.2,.3,b if i%2 else a); g.b(u,gl/2+.06,s-.4,w/n+.01,.2,.42,b if i%2 else a)
            for j in range(6): t=j/6; g.b(u,0,s+h*.44*t,w/n+.01,(gl+.5)*(1-t),h*.44/6+.01,k)
        g.b(0,0,s+h*.44,w+.3,.3,.22,'zloto'); [g.b(q*(w/2+.12),0,0,.24,.24,s+h*.44+.5,'s1drew') for q in(-1,1)]; [g.b(q*(w/2+.12),0,s+h*.44+.5,.36,.36,.32,'zloto') for q in(-1,1)]
        g.b(.0,-gl/2-.06,0,1.5,.2,s*.8,'mrok'); g.b(-.8,-gl/2-.14,0,.4,.2,s*.8,b); g.b(.8,-gl/2-.14,0,.4,.2,s*.8,b); tarcza(g,w/2+.0,-gl/2-.2,s*.35,.8,a,b,2)
def wieza(g,x,y,h,c=None):                # drewniana wieża heroldów ze schodkami i daszkiem
    a,b=c or g.los(PARY); g.obj(); z=h*.52
    for p in(-1,1):
        for q in(-1,1): g.b(x+p*1.1,y+q*1.1,0,.34,.34,h*.8,'s1drew')
    for q in(0,1,2): g.b(x,y-1.12,.5+q*z*.3,2.4,.18,.2,'s1drewc'); g.b(x+1.12,y,.5+q*z*.3,.18,2.4,.2,'s1drewc')
    with g.at(x,y-1.14,.5,0): [g.b(-.9+i*.45,0,i*z*.2,.5,.16,.24,'s1drewj') for i in range(5)]
    g.b(x,y,z,3.1,3.1,.3,'s1drewj'); g.b(x,y,z-.2,2.8,2.8,.24,'s1drewc')
    for i in range(5):
        u=-1.24+i*.62; g.b(x+u,y-1.5,z+.3,.6,.16,.95,a if i%2 else b); g.b(x+1.5,y+u,z+.3,.16,.6,.95,a if i%2 else b)
    g.b(x,y-1.5,z+1.2,3.2,.24,.16,'zloto'); g.b(x+1.5,y,z+1.2,.24,3.2,.16,'zloto'); stozek(g,x,y,h*.8,2.15,h*.2,8,a,b,4,.1,22.5); proporzec(g,x,y,h-.1,1.5,b if b!='s1bial' else a,1.4)
def maszt(g,x,y,h,c=None):                # wysoki maszt z długą chorągwią
    a,b=c or g.los(PARY); g.obj(); dysk(g,x,y,0,1.5,.4,'skala'); dysk(g,x,y,.4,1.1,.25,'skalaj'); g.b(x,y,.6,.34,.34,h-.6,'s1drew')
    for i in range(int(h/1.2)): g.b(x,y,.9+i*1.2,.4,.4,.3,a)
    dysk(g,x,y,h,.7,.4,'zloto'); g.b(x,y,h+.4,.24,.24,.5,'zloto'); g.b(x+.9,y,h-.5,2.1,.2,.2,'s1drewc')
    for i in range(3): g.b(x+.35+i*.62,y,h-3.6-(.0 if i%2 else .4),.62,.14,3.1+(.0 if i%2 else .4),a if i%2==0 else b)
    g.b(x+.98,y-.1,h-1.9,.7,.1,.7,'zloto')
def kulak(g,x,y,h):                       # przystrzyżone drzewko: kule na pniu
    g.obj(); z=h*.36; g.b(x,y,0,.5,.5,z+.3,'pien'); r=1.15+h*.09
    for i,k in enumerate((1.,.74,.5)):
        w=2*r*k; hh=w*.62; dysk(g,x,y,z,w*.8,hh*.25,'s1ziec'); dysk(g,x,y,z+hh*.25,w,hh*.45,'s1zie'); dysk(g,x,y,z+hh*.7,w*.8,hh*.3,'s1ziej'); z+=hh*.98
        if z>h: break
def zywoplot(g,x,y,k=1.,kwiat=None):      # przystrzyżony żywopłot
    g.obj(); g.b(x,y,0,2.6*k,1.5*k,.5*k,'s1ziec'); g.b(x,y,.5*k,2.5*k,1.4*k,.6*k,'s1zie'); g.b(x,y,1.1*k,2.2*k,1.1*k,.2*k,'s1ziej')
    if kwiat: [g.b(x+a*k,y-.76*k+b*.1,z*k,.26,.2,.26,kwiat) for a,b,z in((-.9,0,.4),(-.3,0,.8),(.3,0,.35),(.9,0,.75))]; [g.b(x+a*k,y+b*k,1.3*k,.28,.28,.14,kwiat) for a,b in((-.7,.2),(0,-.2),(.7,.3))]
def plotek(g,x,y,rot=0,c=0):              # biały płotek z chorągiewkami
    g.obj()
    with g.at(x,y,0,rot):
        for a in(-1.3,0,1.3): g.b(a,0,0,.24,.24,1.4,'s1bial'); g.b(a,0,1.4,.32,.32,.2,'zloto')
        for z in(.45,.95): g.b(0,0,z,2.9,.16,.2,'s1bial')
        for i in range(6): g.b(-1.1+i*.44,-.14,.62,.3,.06,.34,PARY[(c+i)%8][0])
# ---------- duże rzeczy ----------
def widz(g,x,y,z,fut,kol,rece=False,rot=0):       # kot na trybunie
    with g.at(x,y,z,rot):
        g.b(0,0,0,.7,.56,.62,kol); g.b(0,-.04,.6,.8,.66,.58,fut); [g.b(q*.27,0,1.16,.2,.24,.24,fut) for q in(-1,1)]; [g.b(q*.17,-.36,.86,.13,.06,.17,'tusz') for q in(-1,1)]; g.b(0,-.37,.68,.24,.06,.14,'s1bial')
        if rece: [g.b(q*.42,-.05,.5,.18,.2,.7,fut) for q in(-1,1)]
FUT=['popiel','czarny','bialy','bury','popielp','bialyp']; KOL=['s1czer','s1nieb','s1zolt','s1zie','s1fio','s1roza','s1bial']
def trybuna(g,x,y,k=0):                   # trybuna z daszkiem w pasy, pełna kotów
    a,b=PARY[k%8]; g.obj(); W=9.
    for i in range(3): g.b(x,y+i*1.25,0,W,1.3,.9+i*.95,'s1drew'); g.b(x,y+i*1.25-.5,.9+i*.95,W,.5,.12,'s1drewj')
    for i in range(9): g.b(x-W/2+.5+i,y-.72,0,.94,.16,.95,a if i%2 else b); g.b(x-W/2+.5+i,y-.8,.2,.4,.1,.36,'zloto' if i%2 else a)
    for i in range(3): [widz(g,x-W/2+.7+j*1.08+(.3 if i%2 else 0),y+i*1.25+.1,.95+i*.95,g.los(FUT),g.los(KOL),g.R()<.3) for j in range(8) if g.R()<.86]
    for q in(-1,0,1): g.b(x+q*(W/2-.1),y+3.3,0,.3,.3,6.2,'s1drewc'); g.b(x+q*(W/2-.1),y-.5,.9,.24,.24,4.5,'s1drewc')
    n=12
    for i in range(n):
        u=x-W/2-.2+(i+.5)*(W+.4)/n; c=a if i%2 else b
        for j in range(5): g.b(u,y-.7+j*.95,5.2+j*.2,(W+.4)/n+.01,1.,.24,c)
        g.b(u,y-1.2,4.86,(W+.4)/n+.01,.14,.5,c); g.b(u,y-1.2,4.6,(W+.4)/n*.5,.14,.3,c)
    for q in(-1,1): proporzec(g,x+q*(W/2),y+3.3,6.2,1.5,a,1.4)
def loza(g,x,y):                          # loża królewska: baldachim, tron i dwie chorągwie
    g.obj(); g.b(x,y,0,7.4,4.2,.7,'s1drew'); g.b(x,y,.7,7.,3.8,.7,'s1drewj'); g.b(x,y-.4,1.4,6.6,3.,.1,'s1czer'); [g.b(x,y-2.2-i*.5,0,2.,.6,1.05-i*.35,'s1czer') for i in range(3)]
    g.b(x,y+.7,1.4,1.7,1.3,.8,'s1czerc'); g.b(x,y+1.25,1.4,1.9,.3,2.9,'zloto'); g.b(x,y+1.08,1.7,1.4,.2,2.2,'s1czer'); [g.b(x+q*.95,y+.6,1.4,.26,1.4,1.3,'zloto') for q in(-1,1)]; g.b(x,y+1.2,4.3,.7,.3,.5,'zloto'); widz(g,x,y+.45,2.2,'bialy','s1fio'); g.b(x,y+.45,3.62,.6,.5,.14,'zloto'); [g.b(x+q,y+.3,3.74,.12,.12,.2,'zloto') for q in(-.22,0,.22)]
    for q in(-1,1): widz(g,x+q*2.2,y+.5,1.5,g.los(FUT),g.los(KOL),True); [g.b(x+q*3.4,y+p,0,.34,.34,6.4 if p>0 else 5.6,'zloto') for p in(-1.8,1.8)]
    for i in range(10):
        u=x-3.6+(i+.5)*.72; c='s1czer' if i%2 else 's1zolt'
        for j in range(4): g.b(u,y-1.5+j*1.05,5.6+j*.24,.73,1.1,.3,c)
        g.b(u,y-2.1,5.15,.73,.14,.6,c); g.b(u,y-2.1,4.86,.36,.14,.34,c)
    for i in range(6): g.b(x+3.68,y-1.7+i*.68,5.2+i*.18,.14,.66,.6,'s1czer' if i%2 else 's1zolt')
    dysk(g,x,y+.2,6.5,1.1,.5,'zloto'); g.b(x,y+.2,7.,.4,.4,.7,'zloto'); [proporzec(g,x+q*3.4,y+1.8,6.4,1.6,'s1nieb',1.5) for q in(-1,1)]
def katapulta(g,x,y,r=0):                 # katapulta, która ciska pierogami
    g.obj()
    with g.at(x,y,0,r):
        for q in(-1,1):
            g.b(q*1.3,0,.6,.4,5.2,.5,'s1drew')
            for p in(-1,1): 
                for w,h_ in((1.5,.75),(1.1,1.1),(.75,1.5)): g.b(q*1.7,p*1.8,.75-h_/2,.3,w,h_,'s1drewc')
                g.b(q*1.9,p*1.8,.6,.2,.3,.3,'s1stal')
            g.b(q*1.2,.4,1.,.36,.5,2.9,'s1drewj'); g.b(q*1.2,-.6,1.,.3,.3,1.6,'s1drew')
        g.b(0,.4,3.6,2.9,.5,.45,'s1drew'); g.b(0,2.2,.6,2.6,.4,.4,'s1drew'); g.b(0,-2.2,.6,2.6,.4,.4,'s1drew')
        for i in range(7): g.b(0,2.3-i*.62,1.1+i*.55,.42,.75,.34,'s1drewj')
        dysk(g,0,-1.9,4.8,1.7,.3,'s1drewc'); dysk(g,0,-1.9,5.1,1.3,.5,'skala'); g.b(0,1.9,1.1,1.1,.9,.9,'s1stalc')
def smok(g,x,y):                          # smok na kółkach z przedstawienia: łuski z desek
    g.obj()
    for i,(w,h_,z) in enumerate(((2.2,1.8,.8),(2.8,2.4,.8),(2.6,2.2,.8),(1.8,1.6,.9),(1.1,1.,1.1))):
        X=x-2.6+i*1.5; g.b(X,y,z,1.5,w,h_,'s1zie'); g.b(X,y,z+h_,1.3,w*.6,.25,'s1ziej'); g.b(X,y,z+h_+.2,.6,.24,.55,'s1zolt'); [g.b(X,y+q*w*.4,0,.9,.3,.9,'s1drewc') for q in(-1,1)]; g.b(X,y-w/2-.04,z+.3,.9,.1,.6,'s1ziec')
    g.b(x-3.7,y,2.4,1.2,1.2,2.4,'s1zie'); g.b(x-4.4,y-.1,4.,2.4,1.7,1.3,'s1zie'); g.b(x-5.2,y-.1,3.6,1.6,1.4,.5,'s1ziej'); g.b(x-5.,y-.1,4.05,1.5,1.45,.16,'s1czer'); [g.b(x-5.7+i*.4,y-.86,3.95,.2,.12,.3,'s1bial') for i in range(4)]
    for q in(-1,1): g.b(x-3.9,y-.1+q*.6,5.2,.5,.4,.5,'s1bial'); g.b(x-4.1,y-.1+q*.62,5.3,.2,.2,.3,'tusz'); g.b(x-3.4,y+q*.5,5.3,.3,.24,.9,'s1zolt')
    for i in range(3): g.b(x-6.2-i*.5,y-.1,3.8-i*.1,.5,.7-i*.1,.5,('s1zolt','s1czer','s1czerj')[i])
    for i in range(4): g.b(x-.4+i*.5,y,3.2+i*.34,.55,.3,1.7-i*.3,'s1czer')
    g.b(x+4.4,y,1.4,1.4,.7,.6,'s1zie'); g.b(x+5.3,y,1.7,.8,.9,.7,'s1zolt')
def karuzela(g,x,y):                      # drewniana karuzela z konikami
    g.obj(); dysk(g,x,y,0,7.,.5,'s1drewc'); dysk(g,x,y,.5,6.6,.2,'s1drewj'); dysk(g,x,y,.7,1.4,4.2,'s1czer'); [dysk(g,x,y,1.4+i*1.2,1.5,.2,'zloto') for i in range(3)]
    for i in range(6):
        a=math.radians(i*60+15); X,Y=x+math.cos(a)*2.4,y+math.sin(a)*2.4; z=1.1+(i%2)*.5; g.b(X,Y,.7,.14,.14,4.2,'zloto')
        with g.at(X,Y,z,i*60+15): k=('s1bial','s1nieb','s1roza')[i%3]; g.b(0,0,.4,.6,1.5,.7,k); g.b(0,-.8,.8,.44,.6,.9,k); g.b(0,-1.15,1.2,.4,.5,.42,k); g.b(0,-.1,1.05,.66,.6,.16,'zloto'); g.b(0,-.5,1.3,.2,.2,.7,'s1czerc'); [g.b(p*.2,q*.5,0,.16,.16,.5,k) for p in(-1,1) for q in(-1,1)]
    n=12
    for i in range(n):
        with g.at(x,y,4.6,i*30): g.b(0,-3.5,0,1.95,.2,.7,'s1czer' if i%2 else 's1bial'); g.b(0,-3.55,-.3,.9,.2,.4,'s1zolt')
    stozek(g,x,y,5.2,3.7,2.2,12,'s1czer','s1bial',4,.08); dysk(g,x,y,7.3,.6,.4,'zloto'); proporzec(g,x,y,7.6,1.3,'s1nieb',1.3)
def bramaT(g,x,y,rot=0,k=0):              # brama z dwóch słupów i szarfy
    a,b=PARY[k%8]; g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*2.6,0,0,.8,.8,4.6,b); [g.b(q*2.6,0,.3+i*.95,.84,.84,.45,a) for i in range(5)]; dysk(g,q*2.6,0,4.6,1.,.3,'zloto'); proporzec(g,q*2.6,0,4.9,1.6,a,1.3)
        for i in range(7): u=-2.4+i*.8; g.b(u,0,3.4+abs(i-3)*.14,.82,.2,1.,a if i%2 else b)
        tarcza(g,0,-.16,3.,1.3,a,b,3)
# ---------- średnie rzeczy ----------
def stoisko(g,x,y,k=0):                   # kram: 0 pierogi, 1 precle, 2 hełmy, 3 lemoniada, 4 nagrody
    a,b=PARY[(k*2+1)%8]; g.obj(); g.b(x,y,0,3.6,1.5,1.05,'s1drew'); g.b(x,y,1.05,3.8,1.7,.16,'s1drewj'); [g.b(x-1.5+i*.6,y-.8,.05,.56,.1,.95,a if i%2 else b) for i in range(6)]
    for p in(-1,1): g.b(x+p*1.75,y-.8,0,.18,.18,3.1,'s1drewc'); g.b(x+p*1.75,y+.9,0,.18,.18,3.6,'s1drewc')
    for i in range(8):
        u=x-2.+(i+.5)*.5; c=a if i%2 else b
        for j in range(4): g.b(u,y-1.1+j*.62,3.+j*.17,.51,.68,.2,c)
        g.b(u,y-1.42,2.72,.51,.1,.42,c); g.b(u,y-1.42,2.54,.26,.1,.24,c)
    if k==0: [ (dysk(g,x+u,y+v,1.2,.8,.24,'s1zoltc'),dysk(g,x+u,y+v,1.44,.6,.12,'s1siano')) for u,v in((-1.2,-.2),(-.3,.2),(.5,-.3),(1.3,.2))]
    elif k==1:
        g.b(x,y,1.2,.12,.12,1.2,'s1drewc'); g.b(x,y,2.1,2.,.12,.12,'s1drewc')
        for u in(-.8,-.1,.6): g.b(x+u,y-.1,1.5,.6,.16,.14,'s1zoltc'); g.b(x+u-.24,y-.1,1.6,.14,.16,.4,'s1zoltc'); g.b(x+u+.24,y-.1,1.6,.14,.16,.4,'s1zoltc'); g.b(x+u,y-.1,1.92,.5,.16,.14,'s1zoltc')
    elif k==2: [(dysk(g,x+u,y,1.2,.8,.6,'s1stal'),dysk(g,x+u,y,1.8,.5,.2,'s1stalj'),g.b(x+u,y-.36,1.4,.6,.1,.14,'tusz'),g.b(x+u,y+.1,1.95,.16,.5,.4,('s1czer','s1nieb','s1zolt')[i])) for i,u in enumerate((-1.2,0,1.2))]
    elif k==3: dysk(g,x-.9,y,1.2,1.1,.9,'s1stalj'); dysk(g,x-.9,y,2.05,.9,.08,'s1zolt'); [(g.b(x+u,y+v,1.2,.3,.3,.44,'s1zolt'),g.b(x+u,y+v,1.6,.34,.34,.08,'s1bial')) for u,v in((.2,-.3),(.7,.1),(1.2,-.3),(.3,.4),(1.3,.4))]
    else: [(g.b(x+u,y,1.2,.6,.44,.55,c),g.b(x+u,y,1.75,.5,.4,.4,c),[g.b(x+u+q*.16,y,2.1,.14,.2,.18,c) for q in(-1,1)],[g.b(x+u+q*.12,y-.22,1.9,.08,.06,.1,'tusz') for q in(-1,1)]) for u,c in((-1.3,'s1roza'),(-.45,'s1niebj'),(.4,'s1zolt'),(1.25,'s1fioj'))]
def kopie(g,x,y):                         # stojak kopii turniejowych
    g.obj(); [g.b(x+q*1.2,y,0,.24,.9,.2,'s1drewc') for q in(-1,1)]; [g.b(x+q*1.2,y,0,.2,.2,1.9,'s1drewc') for q in(-1,1)]; g.b(x,y,1.5,2.7,.2,.2,'s1drew'); g.b(x,y,.5,2.7,.2,.2,'s1drew')
    for i in range(5):
        a,b=PARY[i]; u=x-1.+i*.5
        for j in range(6): g.b(u,y-.2+j*.04,.1+j*.72,.22,.22,.74,a if j%2 else b)
        g.b(u,y+.04,4.4,.14,.14,.5,'s1stal'); g.b(u,y-.18,.9,.42,.42,.16,'s1stal')
def zbroja(g,x,y,c=0):                    # zbroja na stojaku
    a,b=PARY[c%8]; g.obj(); g.b(x,y,0,1.1,1.1,.18,'s1drewc'); g.b(x,y,.18,.24,.24,1.,'s1drew'); g.b(x,y,.9,1.1,.8,.5,a); g.b(x,y,1.3,1.3,.86,1.1,'s1stal'); g.b(x,y-.4,1.5,.5,.12,.7,'s1stalj'); [g.b(x+q*.82,y,1.9,.5,.7,.5,'s1stalj') for q in(-1,1)]; [g.b(x+q*.86,y,1.1,.3,.36,.8,'s1stalc') for q in(-1,1)]
    g.b(x,y,2.4,.9,.86,.8,'s1stal'); g.b(x,y-.42,2.7,.7,.1,.16,'tusz'); g.b(x,y-.44,2.45,.12,.1,.5,'s1stalj'); g.b(x,y+.1,3.2,.26,.9,.5,a); g.b(x,y+.45,2.9,.2,.3,.8,b)
def cel(g,x,y,r=0,k=1.):                  # tarcza łucznicza ze słomy na trójnogu
    g.obj()
    with g.at(x,y,0,r,k):
        for q in(-1,1): g.b(q*.8,.3,0,.2,.2,2.8,'s1drew')
        g.b(0,.9,0,.2,.2,2.4,'s1drew')
        for w,h_ in((2.6,1.3),(2.1,2.1),(1.3,2.6)): g.b(0,0,1.75-h_/2,w,.5,h_,'s1siano')
        for i,(q,c) in enumerate(((2.1,'s1bial'),(1.6,'s1nieb'),(1.05,'s1czer'),(.5,'s1zolt'))):
            for w,h_ in((1,.5),(.8,.8),(.5,1)): g.b(0,-.27-i*.05,1.75-q*h_/2,q*w,.08,q*h_,c)
        for u,z in((.35,2.1),(-.2,1.7),(.6,1.2)): g.b(u,-.9,z,.08,1.1,.08,'s1drewj'); g.b(u,-1.4,z-.08,.2,.3,.2,'s1czer')
def quintain(g,x,y,r=0):                  # obrotowy przeciwnik do ćwiczeń: worek na ramieniu
    g.obj(); g.b(x,y,0,1.7,.4,.3,'s1drewc'); g.b(x,y,0,.4,1.7,.3,'s1drewc'); g.b(x,y,.3,.34,.34,3.1,'s1drew')
    with g.at(x,y,3.2,r):
        g.b(0,0,0,3.8,.3,.3,'s1drewj'); g.b(1.5,0,-1.1,.1,.1,1.1,'tusz'); dysk(g,1.5,0,-2.,.9,.9,'s1siano'); tarcza(g,-1.3,-.2,-1.4,1.3,'s1czer','s1zolt',2)
    dysk(g,x,y,3.5,.9,.7,'s1siano'); g.b(x,y,4.1,1.,1.,.3,'s1stal'); g.b(x,y,4.4,.6,.6,.3,'s1stal'); [g.b(x+q*.2,y-.46,3.8,.14,.08,.16,'tusz') for q in(-1,1)]
def kowal(g,x,y):                         # kuźnia polowa
    g.obj(); g.b(x-1.,y+.3,0,1.9,1.6,1.1,'skala'); g.b(x-1.,y+.3,1.1,1.5,1.2,.12,'mrok'); g.b(x-1.,y+.3,1.2,1.1,.8,.14,'czer','glow'); g.b(x-1.,y+.3,1.32,.6,.4,.12,'s1zolt','glow'); g.b(x-1.4,y+.9,1.1,.9,.5,2.,'skalaj'); g.swiatlo(x-1.,y,2.6,'czerj')
    dysk(g,x+1.2,y-.2,0,1.,.8,'s1drewc'); g.b(x+1.2,y-.2,.8,.7,.6,.3,'s1stalc'); g.b(x+1.2,y-.2,1.1,1.3,.7,.35,'s1stal'); g.b(x+2.,y-.2,1.2,.5,.4,.2,'s1stal'); g.b(x+1.1,y-.2,1.46,.9,.16,.12,'s1drewj'); g.b(x+1.5,y-.2,1.46,.3,.5,.3,'s1stalc')
def lawa(g,x,y,r=0):                      # stół z ławami i ucztą
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,0,.9,3.4,1.3,.18,'s1drewj'); [g.b(q*1.3,0,0,.24,1.,.9,'s1drewc') for q in(-1,1)]; [(g.b(0,q*1.15,.5,3.2,.5,.14,'s1drew'),g.b(-1.2,q*1.15,0,.2,.4,.5,'s1drewc'),g.b(1.2,q*1.15,0,.2,.4,.5,'s1drewc')) for q in(-1,1)]; g.b(0,0,1.08,.8,1.34,.03,'s1czer')
        dysk(g,-.9,0,1.08,.8,.1,'s1stalj'); g.b(-.9,0,1.18,.5,.4,.3,'s1sianoc'); [ (g.b(u,v,1.08,.28,.28,.4,'s1drewc'),g.b(u,v,1.48,.26,.26,.1,'s1bial')) for u,v in((.2,-.3),(.8,.3),(1.3,-.2))]
def podium(g,x,y):                        # podium zwycięzców
    g.obj()
    for u,h_,c in((-1.3,.9,'s1nieb'),(0,1.4,'s1czer'),(1.3,.6,'s1zie')): g.b(x+u,y,0,1.26,1.3,h_,'s1bial'); g.b(x+u,y,h_,1.3,1.34,.14,c)
    g.b(x,y-.68,.4,.2,.08,.7,'zloto'); [g.b(x-1.3+q,y-.68,.24,.12,.08,.5,'zloto') for q in(-.12,.12)]; [g.b(x+1.3+q,y-.68,.14,.1,.08,.36,'zloto') for q in(-.18,0,.18)]
    g.b(x,y,1.54,.5,.5,.16,'zloto'); g.b(x,y,1.7,.18,.18,.3,'zloto'); g.b(x,y,2.,.6,.6,.55,'zloto'); [g.b(x+q*.42,y,2.1,.16,.16,.36,'zloto') for q in(-1,1)]
def konik(g,x,y,r=0,c='s1bial'):          # koń na biegunach w kropierzu
    g.obj()
    with g.at(x,y,0,r):
        for q in(-1,1): [g.b(q*.5,-1.2+i*.6,.05+abs(i-2)*.12,.2,.64,.18,'s1drewc') for i in range(5)]; [g.b(q*.42,p*.6,.2,.2,.24,.9,'s1drewj') for p in(-1,1)]
        g.b(0,0,1.,1.,1.9,.9,c); g.b(0,.1,.75,1.14,1.5,.8,'s1czer'); [g.b(0,-.5+i*.4,.62,1.16,.2,.2,'zloto') for i in range(4)]; g.b(0,-.9,1.6,.6,.7,1.2,c); g.b(0,-1.35,2.4,.56,1.,.6,c); g.b(0,-.6,1.9,.24,.3,1.2,'s1drewc'); [g.b(q*.2,-.95,3.,.14,.14,.26,c) for q in(-1,1)]; g.b(0,-1.5,2.5,.62,.2,.14,'s1czer'); g.b(0,.1,1.9,.8,.7,.2,'s1drew'); g.b(0,1.05,1.,.24,.3,.9,'s1drewc')
def ognisko(g,x,y):                       # rożen z kiełbaskami
    g.obj(); dysk(g,x,y,0,2.1,.24,'skala'); dysk(g,x,y,.1,1.5,.2,'mrok'); [g.b(x+a,y+b,.26,.24,.24,e,c,'glow') for a,b,e,c in((0,0,.9,'s1zolt'),(-.25,.1,.6,'czer'),(.26,-.08,.66,'czerj'),(.05,-.3,.44,'czer'))]
    for q in(-1,1): g.b(x+q*1.25,y,0,.18,.18,1.9,'s1drewc')
    g.b(x,y,1.75,2.8,.14,.14,'s1stalc'); [g.b(x+u,y,1.45,.28,.3,.6,'s1czerc') for u in(-.7,-.2,.3,.8)]; g.swiatlo(x,y,4,'s1zolt')
def lampa(g,x,y):                         # słup z koszem ognia i herbem
    g.obj(); dysk(g,x,y,0,.9,.24,'skala'); g.b(x,y,.2,.26,.26,2.7,'s1drew'); dysk(g,x,y,2.8,1.,.3,'s1stalc'); [g.b(x+a*.4,y+b*.4,3.05,.12,.12,.3,'s1stalc') for a in(-1,1) for b in(-1,1)]; g.b(x,y,3.05,.55,.55,.5,'s1zolt','glow'); g.b(x,y,3.5,.3,.3,.35,'czerj','glow'); tarcza(g,x,y-.2,1.3,.8,*g.los([('s1czer','s1bial'),('s1nieb','s1zolt'),('s1zie','s1bial')]),2); g.swiatlo(x,y,4.)
def jablka(g,x,y):                        # balia z jabłkami do łowienia
    g.obj(); dysk(g,x,y,0,2.3,.9,'s1drew'); dysk(g,x,y,.25,2.4,.14,'s1stalc'); dysk(g,x,y,.9,2.,.06,'s1woda'); [g.b(x+a,y+b,.88,.36,.36,.3,c) for a,b,c in((-.5,.2,'czer'),(.1,.5,'s1ziej'),(.5,-.1,'czer'),(-.1,-.4,'s1czerj'),(-.6,-.4,'s1ziej'))]
def wozek(g,x,y,r=0):                     # wózek z kapustą
    g.obj()
    with g.at(x,y,0,r):
        g.b(0,0,.7,2.,2.8,.24,'s1drew'); [g.b(q*.95,0,.9,.14,2.8,.6,'s1drewj') for q in(-1,1)]; [g.b(0,q*1.36,.9,2.,.14,.6,'s1drewj') for q in(-1,1)]; [g.b(q*.7,-2.3,.8,.16,2.,.16,'s1drewc') for q in(-1,1)]
        for q in(-1,1): [g.b(q*1.2,.3,.75-b/2,.22,a,b,'s1drewc') for a,b in((1.5,.75),(1.1,1.1),(.75,1.5))]; g.b(q*1.34,.3,.62,.1,.26,.26,'s1stal')
        [(dysk(g,a,b,.95+c,.9,.55,'s1ziej'),dysk(g,a,b,1.5+c,.5,.1,'s1zie')) for a,b,c in((-.45,-.8,0),(.45,-.7,0),(-.4,.1,.05),(.45,.2,0),(0,.9,0),(0,-.3,.5))]
def majek(g,x,y,h=5.):                    # mały słup majowy z wieńcem
    g.obj(); dysk(g,x,y,0,1.6,.3,'s1zie'); [g.b(x+math.cos(i)*.7,y+math.sin(i)*.7,.26,.26,.26,.2,('s1roza','s1zolt','s1bial')[i%3]) for i in range(6)]; [g.b(x,y,.3+i*.5,.34,.34,.5,'s1czer' if i%2 else 's1bial') for i in range(int(h*2)-1)]; z=h*.78
    for i in range(10): a=i*.628; g.b(x+math.cos(a)*1.,y+math.sin(a)*1.,z,.62,.62,.46,'s1zie' if i%2 else 's1ziej'); g.b(x+math.cos(a)*1.3,y+math.sin(a)*1.3,z+.12,.28,.28,.28,('s1roza','s1zolt','s1fioj','s1bial')[i%4])
    for i in range(6): a=i*1.047+.3; c=('s1nieb','s1roza','s1zolt')[i%3]; [g.b(x+math.cos(a)*(1.+j*.24),y+math.sin(a)*(1.+j*.24),z-.7-j*.7,.2,.2,.75,c) for j in range(4)]
    g.b(x,y,h-.2,.5,.5,.4,'zloto')
def donica(g,x,y,c='s1roza'):
    g.obj(); g.b(x,y,0,1.3,1.3,.7,'s1drewj'); g.b(x,y,.6,1.4,1.4,.16,'s1drew'); g.b(x,y,.7,1.1,1.1,.4,'s1zie'); [g.b(x+a,y+b,1.05,.34,.34,.3,c) for a,b in((-.3,-.3),(.3,-.25),(0,.1),(-.3,.35),(.35,.35))]
def lukw(g,x,y,rot=0):                    # łuk z kwiatów
    g.obj()
    with g.at(x,y,0,rot):
        for i in range(13):
            a=math.pi*i/12; X,Z=math.cos(a)*2.3,1.7+math.sin(a)*2.1; g.b(X,0,Z,.75,.7,.7,'s1zie' if i%2 else 's1ziej'); g.b(X+.1,-.4,Z+.2,.3,.16,.3,('s1roza','s1bial','s1zolt','s1fioj')[i%4])
        for q in(-1,1): [g.b(q*2.3,0,j*.6,.7,.66,.62,'s1zie' if j%2 else 's1ziej') for j in range(3)]; g.b(q*2.3,-.36,.7,.28,.16,.28,'s1roza')
def tarczownik(g,x,y,k=0):                # stojak z trzema tarczami
    g.obj(); g.b(x,y,0,3.4,.5,.2,'s1drewc'); g.b(x,y+.1,1.5,3.4,.2,.2,'s1drew'); [g.b(x+q*1.5,y+.1,0,.2,.2,1.8,'s1drew') for q in(-1,1)]; [tarcza(g,x-1.05+i*1.05,y-.12,.25,.95,*PARY[(k+i*3)%8],(k+i)%4) for i in range(3)]
def szranki(g,x,y,rot=0,k=0):             # bariera, przy której jeżdżą rycerze
    a,b=PARY[k%8]; g.obj()
    with g.at(x,y,0,rot):
        for i in range(6): g.b(-1.67+i*.667,0,.12,.667,.3,1.15,a if i%2 else b)
        g.b(0,0,1.27,4.04,.44,.16,'zloto'); g.b(0,0,0,4.04,.5,.14,'s1drewc'); [g.b(q*2.,0,0,.3,.5,1.7,'s1drew') for q in(-1,1)]; [g.b(q*2.,0,1.7,.36,.36,.24,'zloto') for q in(-1,1)]
def scena_(g,x,y):                        # scena trubadurów z kotarą
    g.obj(); g.b(x,y,0,6.,3.6,1.,'s1drew'); g.b(x,y,1.,6.2,3.8,.16,'s1drewj'); [g.b(x-2.7+i*.6,y-1.86,.1,.56,.1,.8,'s1fio' if i%2 else 's1zolt') for i in range(10)]; [g.b(x+q*2.9,y+1.6,1.,.3,.3,4.2,'zloto') for q in(-1,1)]
    [g.b(x-2.6+i*.4,y+1.5,1.1,.42,.24+.14*(i%2),3.7,'s1fio' if i%2 else 's1fioc') for i in range(14)]; g.b(x,y+1.4,4.7,6.2,.5,.5,'zloto'); dysk(g,x,y+1.3,5.1,1.2,.5,'zloto')
    widz(g,x-1.3,y,1.15,'bury','s1zie',True); g.b(x-1.3,y-.5,1.6,.8,.2,.5,'s1drewj'); g.b(x-.8,y-.5,1.8,.7,.12,.14,'s1drewc'); widz(g,x+1.3,y,1.15,'popiel','s1czer'); g.b(x+1.3,y-.62,1.8,.12,.8,.12,'zloto'); g.b(x+1.3,y-1.,1.72,.3,.2,.3,'zloto')
def studniaP(g,x,y):                      # herbowa fontanna z kamienia
    g.obj(); dysk(g,x,y,0,3.6,.7,'skalaj'); dysk(g,x,y,.7,3.,.05,'s1woda'); dysk(g,x,y,.5,.9,1.4,'skala'); dysk(g,x,y,1.9,1.8,.3,'skalaj'); dysk(g,x,y,2.2,1.4,.05,'s1wodaj'); g.b(x,y,2.2,.4,.4,.7,'skala'); g.b(x,y,2.8,.6,.6,.5,'zloto'); [g.b(x+a*.86,y+b*.86,.7,.12,.12,1.3,'s1wodaj') for a,b in((-1,0),(1,0),(0,-1),(0,1))]
# ---------- drobiazgi ----------
def kwiaty(g,x,y,c):
    g.obj(.3)
    for a,b in((0,0),(.42,.22),(-.32,.36)): g.b(x+a,y+b,0,.12,.12,.3,'s1ziec'); g.b(x+a,y+b,.28,.32,.32,.16,c); g.b(x+a,y+b,.42,.14,.14,.08,'s1zolt' if c!='s1zolt' else 's1bial')
def kepa(g,x,y):
    g.obj(.3); [g.b(x+a+(g.R()-.5)*.1,y+b,0,.16,.16,.3+g.R()*.3,g.los(['s1trawj','s1ziej','s1zie'])) for a,b in((-.3,0),(-.1,.16),(.1,-.1),(.3,.1))]
def strzala(g,x,y,c='s1czer'):
    g.obj(.3); g.b(x,y,0,.12,.12,1.,'s1drewj'); g.b(x,y,.9,.34,.1,.4,c); g.b(x,y,.9,.1,.34,.4,c)
def konfetti(g,x,y):
    g.obj(.3); [g.b(x+(g.R()-.5)*1.8,y+(g.R()-.5)*1.8,0,.2,.2,.06,g.los(['s1czer','s1nieb','s1zolt','s1fio','s1roza','s1bial'])) for _ in range(7)]
def slomka(g,x,y):
    g.obj(.3)
    for _ in range(5):
        with g.at(x+(g.R()-.5)*1.2,y+(g.R()-.5)*1.2,0,g.R()*180): g.b(0,0,0,.6,.09,.06,g.los(['s1siano','s1sianoc']))
def podkowa(g,x,y,r=0):
    g.obj(.3)
    with g.at(x,y,0,r): g.b(-.28,0,0,.16,.6,.1,'s1stal'); g.b(.28,0,0,.16,.6,.1,'s1stal'); g.b(0,.3,0,.6,.16,.1,'s1stal')
def pacholek(g,x,y,c=0):                  # mała chorągiewka w trawie
    a=PARY[c%8][0]; g.obj(.3); g.b(x,y,0,.12,.12,1.5,'s1bial'); [g.b(x+.14+i*.26,y,.95+i*.07,.28,.08,.5-i*.14,a) for i in range(3)]
def kreska(g,x,y,r=0,d=2.2,c='s1bial'):   # biała linia na trawie
    g.obj(.3)
    with g.at(x,y,0,r): g.b(0,0,0,d,.3,.05,c)
def lilia(g,x,y,k=None):
    g.obj(.3); dysk(g,x,y,0,1.1,.08,'s1zie'); 
    if k: g.b(x,y,.08,.5,.5,.2,k); g.b(x,y,.26,.26,.26,.16,'s1zolt')
def kaczka(g,x,y,c='s1zolt'):             # kaczka z jarmarcznej zabawy
    g.obj(.3); g.b(x,y,0,.7,1.1,.45,c); g.b(x,y-.35,.4,.5,.5,.5,c); g.b(x,y-.7,.5,.3,.3,.16,'s1czer'); [g.b(x+q*.18,y-.61,.66,.1,.05,.12,'tusz') for q in(-1,1)]; g.b(x,y+.55,.3,.3,.3,.3,c)
def sitowie(g,x,y):
    g.obj(.3); [g.b(x+(g.R()-.5)*.9,y+(g.R()-.5)*.6,0,.14,.14,.9+g.R()*.8,g.los(['s1zie','s1ziec','s1ziej'])) for _ in range(6)]
def wejscie(g,x,y):                       # brama turnieju: dwie drewniane wieże, między nimi herb i chorągwie
    for q in(-1,1): wieza(g,x+q*4.9,y+3.2,7.6,PARY[0 if q<0 else 1])
    g.obj(); 
    for i in range(9): u=-3.2+i*.8; g.b(x+u,y+3.2,4.3+abs(i-4)*.12,.82,.24,1.1,'s1czer' if i%2 else 's1bial'); g.b(x+u,y+3.2,4.02+abs(i-4)*.12,.4,.24,.34,'s1czer' if i%2 else 's1bial')
    tarcza(g,x,y+2.95,3.6,2.,'s1nieb','zloto',3)
    for q in(-1,1): lampa(g,x+q*6.4,y-1.2)
BIOM=dict(wejscie=wejscie)
#      wszystkie farby ziemi | te na ścieżkach | spoiny | trawka | światło | woda
ZIE=('s1traw s1trawc s1trawj s1dep s1pias s1bial s1czer s1ziec','s1dep s1pias s1bial s1czer','s1depc','s1zie',['swiatlo','s1zolt'],'s1woda s1wodaj')
def szeroko(rz):                          # poszerza obrys rzeczy na arkuszu o 7 pikseli z boków (klocek pod ziemią, niewidoczny): inaczej kotwice przesuwają sąsiadów na siebie i na mapie zostają skrawki cudzych rzeczy
    import swiat
    def rz2(n,*fs,dz=0.):
        def ob(f):
            def w(g,x,y):
                v0=len(swiat.V); f(g,x,y); X=[]
                for a,b,z in swiat.V[v0:]: X+=[(a+b)*15,(a+b+z*(.42+.95)/1.15)*15]
                for px in(min(X)-7,max(X)+7): g.b(px/30,px/30,-dz-.3,.02,.02,.1,'tusz')
            return w
        rz(n,*[ob(f) for f in fs],dz=dz)
    return rz2
def atlas(rz):
    rz=szeroko(rz)
    P=lambda f,*l:[(lambda a:lambda g,x,y:f(g,x,y,*a))(a) for a in l]
    rz('drzewo',*P(namiot,*[(h,PARY[i]) for h,i in((4.6,0),(5.4,1),(6.2,2),(7.,3),(5.,4))]),*P(dlugi,(4.6,PARY[1]),(5.4,PARY[0],90)),*P(wieza,(8.4,PARY[2])),*P(maszt,(8.6,PARY[1]),(9.6,PARY[5])),*P(kulak,(5.,)))
    rz('niski',*P(palisada,(1.5,),(1.7,14),(1.4,90)),*P(zywoplot,(.9,),(1.,'s1roza')),*P(bela,(20,.9),(100,.95)),*P(plotek,(0,0),(90,3)),lambda g,x,y:beczka(g,x,y,.9))
    rz('palisada',*P(palisadaT,(2.6,0,0),(2.8,90,1),(2.6,0,3),(2.8,90,5))); rz('trybuna',*P(trybuna,(0,),(1,))); rz('loza',loza); rz('katapulta',katapulta); rz('smok',smok); rz('karuzela',karuzela); rz('bramaT',*P(bramaT,(0,0),(90,1)))
    rz('stoisko',*P(stoisko,(0,),(1,),(2,),(3,))); rz('kopie',kopie); rz('zbroja',zbroja); rz('cel',*P(cel,(0,),(40,))); rz('quintain',*P(quintain,(0,),(50,))); rz('kowal',kowal); rz('lawa',*P(lawa,(0,),(90,))); rz('podium',podium)
    rz('konik',*P(konik,(20,),(110,'s1drewj'))); rz('ognisko',ognisko); rz('lampa',lampa); rz('jablka',jablka); rz('wozek',*P(wozek,(0,),(70,))); rz('majek',*P(majek,(4.6,),(5.6,))); rz('donica',*P(donica,('s1roza',),('s1zolt',))); rz('lukw',*P(lukw,(0,),(90,)))
    rz('tarczownik',tarczownik); rz('szrankiX',*P(szranki,(0,0))); rz('szrankiY',*P(szranki,(90,0))); rz('scena',scena_); rz('fontanna',studniaP); rz('bela',*P(bela,(20,),(80,),(-30,))); rz('kostka',kostka); rz('beczka',*P(beczka,(1.,),(1.,'s1drewj','czer'))); rz('skrzynka',*P(skrzynka,(80,['s1zolt','s1zoltc']),(30,['czer','s1ziej'])))
    rz('krzak',*P(zywoplot,(.9,'s1roza'),(.95,'s1zolt'))); rz('kwiat',*P(kwiaty,('s1bial',),('s1roza',),('s1niebj',),('s1zolt',),('s1fioj',))); rz('kepa',*ile(kepa,4)); rz('strzala',*P(strzala,('s1czer',),('s1nieb',),('s1zolt',))); rz('konfetti',*ile(konfetti,4)); rz('slomka',*ile(slomka,3)); rz('podkowa',*P(podkowa,(20,),(140,))); rz('pacholek',*P(pacholek,(0,),(1,),(2,),(3,)))
    rz('kreska',*P(kreska,*[(r,1.7) for r in range(0,180,15)])); rz('lilia',lilia,*P(lilia,('s1roza',),('s1bial',)),dz=.45); rz('kaczka',*P(kaczka,('s1zolt',),('s1bial',)),dz=.45); rz('sitowie',*ile(sitowie,3))
