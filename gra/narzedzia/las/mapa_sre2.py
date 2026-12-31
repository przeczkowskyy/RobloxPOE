# Kraina średniowiecza 2: BLACKBRIAR ABBEY. Opactwo: mury z witrażami, krużganki, cmentarz, ogród ziołowy, skryptorium i mnóstwo świec. Mapy są losowe, tu są tylko rzeczy (atlas) i farby ziemi.
import math
from mapa_sre1 import dysk,stozek,szeroko
SZ=['s2szcz','s2szni','s2szzl','s2szzi','s2szfi']; KSI=['s2dyw','s2dach','s2cis','s2hab','s2jez','s2braz','s2atrj','s2perg']
def okno(g,x,y,z,w,h,K=None,nr=0,ram='s2murj'): # ostrołukowe okno z witrażem, patrzy na -y
    K=K or SZ; n=max(4,int(h/.46)); e=h/n
    for i in range(n):
        t=(i+.5)/n; ww=w if t<.55 else w*math.sqrt(max(.02,1-((t-.55)/.46)**2)); k=3 if ww>w*.6 else 2 if ww>w*.35 else 1
        g.b(x,y+.02,z+i*e,ww+.34,.2,e+.01,ram); g.b(x,y-.06,z+i*e,ww+.08,.2,e+.01,'tusz')
        for j in range(k): g.b(x-ww/2+(j+.5)*ww/k,y-.12,z+i*e+.04,ww/k-.07,.16,e-.07,K[(i+j*2+nr+(i//2)*j)%len(K)],'glow')
    g.b(x,y-.16,z+h*.56,w*.42,.16,w*.42,K[(nr+2)%len(K)],'glow'); g.b(x,y-.2,z+h*.56+w*.11,w*.2,.16,w*.2,'s2wosk','glow'); g.b(x,y-.12,z-.16,w+.6,.36,.18,ram)
def cegly(g,x,y,z,w,h,n):                 # wystające kamienie na ścianie -y i +x
    for _ in range(n): g.b(x+(g.R()-.5)*(w-.7),y,z+g.R()*(h-.4),.5+g.R()*.3,.1,.26,g.los(['s2murj','s2murc','s2pod']))
def spad(g,x,y,z,w,gl,h,k=4):             # dach dwuspadowy wzdłuż x
    for j in range(k): t=j/k; g.b(x,y,z+h*t,w,(gl+.4)*(1-t),h/k+.02,'s2dach' if j%2==0 else 's2dachc'); g.b(x,y-(gl+.4)*(1-t)/2,z+h*t,w,.12,.12,'s2dachj')
    g.b(x,y,z+h,w+.1,.3,.2,'s2dachj')
def przypora(g,x,y,h):                    # przypora ze stopniami
    g.b(x,y,0,.95,1.5,h*.5,'s2mur'); g.b(x,y,h*.5,1.05,1.6,.16,'s2murj'); g.b(x,y+.2,h*.5,.8,1.05,h*.32,'s2mur'); g.b(x,y+.2,h*.82,.95,1.2,.16,'s2murj'); g.b(x,y+.3,h*.84,.5,.6,h*.14,'s2murc'); g.b(x,y+.3,h*.98,.26,.3,.5,'s2murj')
def bluszcz(g,x,y,w,h,n=9,c=('s2jez','s2jezc','s2jezj'),kwiat='s2roz'): # czarne jeżyny pnące się po murze
    for i in range(n): a=(g.R()-.5)*w; z=g.R()**1.6*h; g.b(x+a,y-.02,z,.42+g.R()*.3,.2,.3,g.los(c)); (g.R()<.28 and kwiat) and g.b(x+a,y-.14,z+.1,.24,.14,.22,kwiat)
def mur(g,x,y,h,nr=0,w=5.2,rot=0):        # kawał nawy: mur, przypory, witraż, dach z łupka
    g.obj()
    with g.at(x,y,0,rot):
        s=h*.78; g.b(0,.5,0,w,1.6,s,'s2mur'); g.b(0,.45,0,w+.1,1.7,.55,'s2murc'); g.b(0,.45,.55,w+.1,1.72,.12,'s2murj'); cegly(g,0,-.3,.8,w-1,s-1,9); g.b(0,.44,s,w+.3,1.9,.24,'s2murj'); [g.b(-w/2+.35+i*.62,-.52,s-.26,.3,.16,.26,'s2murj') for i in range(int(w/.62))]
        for q in(-1,1): przypora(g,q*(w/2-.1),-.55,s)
        if nr<5: okno(g,0,-.36,1.2,1.7+h*.05,s-1.9,None,nr)
        else: [okno(g,q*1.05,-.36,1.4,.95,s-2.2,None,nr+q) for q in(-1,1)]
        spad(g,0,.6,s+.24,w+.2,2.2,h*.24); bluszcz(g,-w*.28,-.42,1.6,s*.62,8)
        g.swiatlo(0,-2.6,2.6,('s2szni','s2szcz','s2plom')[nr%3])
def wieza(g,x,y,h):                       # wieżyczka z ostrym hełmem
    g.obj(); s=h*.56; g.b(x,y,0,3.1,3.1,.7,'s2murc'); g.b(x,y,.7,2.7,2.7,s-.7,'s2mur'); [g.b(x+a*1.3,y+b*1.3,0,.6,.6,s+.3,'s2murj') for a in(-1,1) for b in(-1,1)]; cegly(g,x,y-1.36,.9,2.2,s-1.6,7)
    for z in(s*.5,s): g.b(x,y,z,3.1,3.1,.22,'s2murj')
    okno(g,x,y-1.4,1.,1.,s*.5-1.2,None,1); okno(g,x,y-1.4,s*.5+.5,1.1,s*.5-.9,['s2plom','s2wosk'],0)
    with g.at(x+1.4,y,0,90): okno(g,0,0,s*.5+.5,1.1,s*.5-.9,['s2plom','s2wosk'],1)
    stozek(g,x,y,s+.2,2.25,h*.44,8,'s2dach','s2dachc',7,.12,22.5); [g.b(x+a*1.3,y+b*1.3,s+.3,.4,.4,.7,'s2murj') for a in(-1,1) for b in(-1,1)]; g.b(x,y,s+h*.44,.2,.2,1.1,'s2zel'); dysk(g,x,y,s+h*.44+.6,.6,.4,'zloto')
def arkada(g,x,y,h,rot=0,n=2):            # krużganek: kolumny, ostre łuki, daszek
    g.obj(); W=2.5
    with g.at(x,y,0,rot):
        L=n*W; g.b(0,1.,0,L+.8,.5,h*.72,'s2murc'); [g.b(-L/2+(i+.5)*W,.72,1.1,1.2,.12,h*.36,'mrok') for i in range(n)]
        for i in range(n+1): a=-L/2+i*W; dysk(g,a,-.5,0,1.1,.4,'s2murj'); dysk(g,a,-.5,.4,.66,h*.42,'s2mur'); dysk(g,a,-.5,h*.42+.3,1.05,.34,'s2murj')
        for i in range(n):
            a=-L/2+(i+.5)*W
            for j in range(4): u=W/2*(1-(j/4)**1.5)*.86; [g.b(a+q*(W/2-(W/2-u)/2),-.5,h*.42+.6+j*.36,W/2-u+.04,.5,.38,'s2mur') for q in(-1,1)]
        z=h*.42+2.; g.b(0,-.5,z,L+.8,.62,.4,'s2mur'); g.b(0,-.5,z+.36,L+1.,.8,.2,'s2murj')
        for j in range(4): g.b(0,-.6+j*.5,z+.5+j*.32,L+1.1,.62,.36,'s2dach' if j%2==0 else 's2dachc'); g.b(0,-.94+j*.5,z+.5+j*.32,L+1.1,.1,.12,'s2dachj')
def cis(g,x,y,h):                         # cis: ciemny, wąski, warstwami
    g.obj(); g.b(x,y,0,.5,.5,1.,'s2deskac'); r=1.3+h*.05; n=9
    for i in range(n): k=math.sin(min(1,(i+1.2)/2.2)*math.pi/2)*(1-(i/n)**1.5*.95); dysk(g,x,y,.6+i*(h-.6)/n,2*r*k,(h-.6)/n+.05,('s2cisc','s2cis','s2cis')[i%3]); dysk(g,x+.1,y-.16,.6+(i+.8)*(h-.6)/n,1.62*r*k,.16,'s2cisj' if i%2 else 's2cis')
def jezyny(g,x,y,k=1.,roz=True):          # krzak czarnej jeżyny: łuki pędów, kolce, róże
    g.obj(); dysk(g,x,y,0,2.3*k,.5*k,'s2jezc'); dysk(g,x+.1*k,y,.4*k,1.8*k,.5*k,'s2jez'); dysk(g,x,y+.1*k,.8*k,1.1*k,.34*k,'s2jezj')
    for i in range(6):
        a=i*1.05+g.R()*.5; r=1.1*k
        for t in range(6): e=t/5; g.b(x+math.cos(a)*r*(.3+e*1.05),y+math.sin(a)*r*(.3+e*1.05),k*(.4+math.sin(e*math.pi*.9)*1.15),.2*k,.2*k,.26*k,'s2jezc' if t%2 else 's2jez')
        if roz and i%2==0: dysk(g,x+math.cos(a+.5)*r*.62,y+math.sin(a+.5)*r*.62,.86*k,.52*k,.3*k,'s2roz'); g.b(x+math.cos(a+.5)*r*.62,y+math.sin(a+.5)*r*.62,1.14*k,.22*k,.22*k,.14*k,'s2rozj')
def murek(g,x,y,rot=0,k=0,L=3.2):         # niski murek, k = wyszczerbiony
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,L,.9,1.1 if not k else .8,'s2mur'); g.b(0,0,0,L+.1,1.,.3,'s2murc')
        if not k: g.b(0,0,1.1,L+.2,1.1,.24,'s2murj'); [g.b(q*(L/2-.1),0,1.3,.6,.7,.4,'s2murj') for q in(-1,1)]
        else: [g.b(-L/2+.4+i*.8,0,.8,.7,.8,h_,'s2mur') for i,h_ in enumerate((.7,.3,.5,.12))]; g.b(L/2+.3,-.7,0,.7,.6,.45,'s2murj')
        cegly(g,0,-.46,.3,L-.4,.8,4)
def kolumna(g,x,y,h=3.4,zl=False):        # kolumna z kapitelem albo złamana
    g.obj(); g.b(x,y,0,1.7,1.7,.4,'s2murc'); dysk(g,x,y,.4,1.4,.3,'s2murj'); dysk(g,x,y,.7,1.05,h-.9,'s2mur'); [g.b(x+a,y-.5,.8,.14,.12,h-1.2,'s2murj') for a in(-.2,.2)]
    if not zl: dysk(g,x,y,h-.3,1.4,.34,'s2murj'); g.b(x,y,h,1.8,1.8,.4,'s2murj'); g.b(x,y,h+.4,1.5,1.5,.2,'s2murc')
    else: g.b(x-.1,y+.1,h-.3,.7,.7,.34,'s2mur'); dysk(g,x+1.5,y-.7,0,1.05,.6,'s2mur'); g.b(x+1.5,y-.7,.6,.6,.6,.1,'s2murj')
def regal(g,x,y,rot=0,h=4.6,w=4.2):       # regał pełen ksiąg, na górze świeca i zwoje
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.3,0,w,1.,h,'s2deskac'); g.b(0,-.2,0,w+.2,.3,.34,'s2deska'); g.b(0,.2,h,w+.4,1.4,.26,'s2deskaj'); [g.b(q*(w/2),-.05,0,.26,.9,h,'s2deska') for q in(-1,1)]; g.b(0,-.05,0,.2,.9,h,'s2deska'); n=int(h/1.05)
        for r in range(n):
            z=.4+r*(h-.5)/n; g.b(0,-.12,z-.1,w,.8,.14,'s2deskaj'); a=-w/2+.32
            while a<w/2-.3:
                d=.18+g.R()*.16; hh=.5+g.R()*.28
                if g.R()<.86 and abs(a)>.16: c=g.los(KSI); g.b(a,-.3,z+.04,d,.42,hh,c); g.b(a,-.53,z+hh*.6,d*.7,.06,.08,'s2braz')
                a+=d+.03
        [g.b(-w*.3+i*.3,.1,h+.26,.24,1.,.24,'s2perg') for i in range(3)]; swieca(g,w*.3,.1,h+.26,.5)
def swieca(g,x,y,z,h,r=.26):              # sama świeczka z płomykiem
    g.b(x,y,z,r,r,h,'s2wosk'); g.b(x+r*.4,y-r*.3,z+h*.4,r*.4,r*.4,h*.3,'s2pergc'); g.b(x,y,z+h,.07,.07,.08,'tusz'); g.b(x,y,z+h+.06,.17,.17,.24,'s2plom','glow'); g.b(x,y,z+h+.28,.09,.09,.12,'s2wosk','glow')
def pulpit(g,x,y,rot=0,k=0):              # pulpit skryby: księga, pióro, kałamarz, stołek
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(a,b,0,.24,.24,1.3,'s2deskac') for a in(-1,1) for b in(-.5,.5)]; g.b(0,0,1.3,2.6,1.6,.2,'s2deska')
        for i in range(4): g.b(0,-.5+i*.36,1.5+i*.16,2.4,.4,.16+.02*i,'s2deskaj')
        for q in(-1,1): 
            for i in range(3): g.b(q*.42,-.34+i*.34,1.72+i*.16,.8,.36,.1,'s2perg'); g.b(q*.42,-.34+i*.34,1.83+i*.16,.5,.07,.02,'s2atr')
        g.b(-.42,.2,2.1,.24,.2,.06,('s2szcz','s2szni','s2szzi')[k%3]); dysk(g,.98,.42,1.9,.44,.34,'s2atr'); g.b(1.02,.42,2.2,.08,.08,.5,'s2pergc'); [g.b(1.02+i*.1,.42,2.5+i*.2,.24,.08,.26,'s2wosk') for i in range(4)]
        g.b(0,-1.5,0,.9,.7,.8,'s2deskac'); g.b(0,-1.5,.8,1.,.8,.16,'s2dyw'); swieca(g,-1.02,.5,1.9,.5); g.swiatlo(-.6,-.8,2.4,'s2plom')
def swiecznik(g,x,y,h=3.):                # kuty świecznik na siedem świec
    g.obj(); dysk(g,x,y,0,1.3,.2,'s2zel'); g.b(x,y,.2,.2,.2,h-.4,'s2zel'); dysk(g,x,y,h*.5,.46,.3,'s2braz'); g.b(x,y,h-.3,2.5,.18,.18,'s2zel'); g.b(x,y,h-.3,.18,1.6,.18,'s2zel')
    for a,b,z in((-1.2,0,0),(1.2,0,0),(-.6,0,.16),(.6,0,.16),(0,0,.4),(0,-.76,0),(0,.76,0)): dysk(g,x+a,y+b,h-.2+z,.4,.12,'s2braz'); swieca(g,x+a,y+b,h-.08+z,.42,.2)
    g.swiatlo(x,y,4.2,'s2plom')
def swiece(g,x,y,n=6):                    # kupka świec stopionych razem
    g.obj(.3); dysk(g,x,y,0,1.7,.08,'s2pergc')
    for i in range(n): a=i*2.4; r=.16+.12*i; swieca(g,x+math.cos(a)*r,y+math.sin(a)*r,.05,.3+((i*37)%5)*.16,.24)
    g.swiatlo(x,y,3.,'s2plom')
def witraz(g,x,y,rot=0,nr=0,h=4.4):       # witraż w kamiennej ramie, światło kładzie się przed nim
    g.obj()
    with g.at(x,y,0,rot): g.b(0,.2,0,3.2,1.2,.6,'s2murc'); g.b(0,.2,.6,3.,1.,.16,'s2murj'); okno(g,0,0,.9,2.,h,None,nr); [g.b(q*1.35,.2,.7,.4,.6,h*.62,'s2mur') for q in(-1,1)]; [g.b(q*1.35,.2,h*.62+.7,.5,.7,.3,'s2murj') for q in(-1,1)]; g.swiatlo(0,-2.2,3.,('s2szcz','s2szni','s2plom')[nr%3])
def nagrob(g,x,y,k=0,rot=0):              # nagrobek: płyta, łuk, krzywy, rybka albo łapka na wierzchu
    g.obj(.6)
    with g.at(x,y,0,rot):
        g.b(0,-1.1,0,1.6,2.2,.16,'s2trawac'); g.b(0,0,0,1.8,.8,.3,'s2murc'); t=(0,6,-8,3)[k%4]; h=(1.7,1.4,1.9,1.2)[k%4]
        with g.at(0,0,.3,0): 
            g.b(t*.012,0,0,1.4,.46,h,'s2mur'); g.b(t*.016,0,h,1.1,.46,.24,'s2mur'); g.b(t*.018,0,h+.24,.66,.46,.18,'s2murj')
            if k%2: [g.b(q*.2,-.26,h*.72,.16,.06,.2,'s2murc') for q in(-1,0,1)]; g.b(0,-.26,h*.42,.42,.06,.32,'s2murc')
            else: g.b(-.06,-.26,h*.6,.6,.06,.26,'s2murc'); g.b(.36,-.26,h*.56,.16,.06,.36,'s2murc'); g.b(-.22,-.3,h*.66,.1,.06,.1,'s2murj')
            g.b(0,-.26,h*.2,.9,.06,.1,'s2murc'); g.b(-.5,-.2,0,.4,.3,.5,'s2cis')
        if k==2: swieca(g,.6,-.7,.1,.3,.2)
def grobowiec(g,x,y):                     # mała krypta z żelaznymi drzwiami
    g.obj(); g.b(x,y,0,5.,4.2,.5,'s2murc'); g.b(x,y,.5,4.4,3.6,2.8,'s2mur'); cegly(g,x,y-1.84,.8,4.,2.2,8); [g.b(x+q*1.7,y-1.9,.5,.6,.6,2.8,'s2murj') for q in(-1,1)]; g.b(x,y,3.3,5.,4.2,.3,'s2murj')
    for i in range(5): g.b(x,y,3.6+i*.36,4.8-i*.95,3.9,.38,'s2dach' if i%2==0 else 's2dachc'); g.b(x,y-1.96,3.6+i*.36,4.4-i*.95,.1,.3,'s2mur')
    g.b(x,y-1.84,.5,1.6,.1,2.1,'tusz'); [g.b(x-.6+i*.3,y-1.92,.5,.1,.08,2.1,'s2zelj') for i in range(5)]; g.b(x,y-1.94,1.4,1.5,.1,.14,'s2zel'); dysk(g,x,y-2.,4.3,.8,.3,'zloto'); okno(g,x,y-1.98,3.9,.7,1.,['s2szfi','s2szni']); [swieca(g,x+q*1.1,y-2.3,.5,.5) for q in(-1,1)]; g.swiatlo(x,y-3.4,3.4,'s2plom')
def posag(g,x,y,k=0,h=3.6):               # kamienny kot w kapturze: czyta (0) albo trzyma świecę (1)
    g.obj(); g.b(x,y,0,2.2,2.2,.5,'s2murc'); g.b(x,y,.5,1.8,1.8,.8,'s2mur'); g.b(x,y,1.3,2.1,2.1,.2,'s2murj'); g.b(x,y-.92,.7,.9,.08,.4,'s2murc'); z=1.5
    dysk(g,x,y,z,1.5,.5,'s2mur'); dysk(g,x,y,z+.5,1.25,h*.32,'s2mur'); g.b(x,y,z+.5+h*.32,1.2,1.,.3,'s2murj'); q=z+.7+h*.32; g.b(x,y,q,1.,.9,.85,'s2mur'); g.b(x,y-.4,q+.1,.7,.2,.6,'s2murj'); [g.b(x+a*.2,y-.52,q+.34,.14,.06,.08,'s2murc') for a in(-1,1)]; [g.b(x+a*.34,y,q+.85,.28,.3,.34,'s2mur') for a in(-1,1)]; g.b(x,y+.1,q+.7,1.1,.9,.2,'s2murj')
    if k==0: [g.b(x+a*.3,y-.72,z+h*.26+.4,.58,.44,.1,'s2murj') for a in(-1,1)]; [g.b(x+a*.62,y-.36,z+h*.24+.2,.3,.7,.3,'s2mur') for a in(-1,1)]
    else: g.b(x+.6,y-.4,z+h*.24,.3,.8,.3,'s2mur'); swieca(g,x+.6,y-.8,z+h*.24+.2,.6); g.swiatlo(x,y-1.6,3.,'s2plom')
    bluszcz(g,x-.5,y-1.05,.9,1.2,4,('s2cis','s2cisc','s2cisj'),None)
def lawka(g,x,y,rot=0):                   # ława kościelna
    g.obj()
    with g.at(x,y,0,rot): g.b(0,0,.7,3.4,1.,.2,'s2deskaj'); g.b(0,.5,.5,3.4,.2,1.7,'s2deska'); g.b(0,.5,2.2,3.6,.34,.18,'s2deskaj'); [g.b(q*1.65,.06,0,.26,1.3,1.6,'s2deskac') for q in(-1,1)]; [g.b(q*1.65,.06,1.6,.34,.4,.3,'s2deskaj') for q in(-1,1)]; g.b(.6,0,.9,.6,.4,.18,'s2dyw')
def ksiazki(g,x,y,n=5,sw=False):          # stos ksiąg
    g.obj(); z=0
    for i in range(n): a=(g.R()-.5)*.3; h=.24+g.R()*.14; c=KSI[(i*3+n)%7]; g.b(x+a,y+a*.5,z,1.3-i*.06,1.-i*.05,h,c); g.b(x+a,y+a*.5-.03,z+.05,1.16-i*.06,1.-i*.05,h-.1,'s2perg'); g.b(x+a+.02,y+a*.5,z,1.2-i*.06,1.03-i*.05,.05,c); z+=h
    if sw: swieca(g,x,y,z,.4); g.swiatlo(x,y,2.6,'s2plom')
    else: g.b(x+1.1,y-.5,0,1.,.8,.26,'s2atrj'); g.b(x+1.1,y-.54,.05,.9,.8,.16,'s2perg')
def globus(g,x,y):                        # globus nieba w drewnianej obręczy
    g.obj(); [g.b(x+math.cos(a)*.7,y+math.sin(a)*.7,0,.22,.22,1.3,'s2deskac') for a in(.8,2.4,3.9,5.5)]; dysk(g,x,y,1.2,2.2,.2,'s2braz')
    for z,r in((.5,1.1),(.8,1.6),(1.4,1.75),(2.,1.5),(2.4,.9)): dysk(g,x,y,z,r,.42,'s2dach' if r<1.7 else 's2dachj')
    [g.b(x+a,y-.86,1.4+b,.14,.08,.14,'s2wosk') for a,b in((-.4,.1),(.2,.3),(.5,0))]; g.b(x,y,2.8,.16,.16,.4,'s2braz')
def organy(g,x,y):                        # organy: rzędy piszczałek
    g.obj(); g.b(x,y,0,7.4,2.6,1.6,'s2deskac'); g.b(x,y-1.1,1.,5.,1.2,.5,'s2deska'); [g.b(x-2.2+i*.3,y-1.4,1.5,.26,.6,.12,'s2wosk' if i%3 else 'tusz') for i in range(16)]; g.b(x,y+.3,1.6,7.6,1.6,.4,'s2deskaj')
    for i in range(17):
        a=(i-8)*.42; h=2.4+3.6*(1-abs(math.cos(i*math.pi/8))*.55)*(.7+.3*(1-abs(i-8)/8)); dysk(g,x+a,y+.2,2.,.4,h,'s2brazj' if i%2 else 's2braz'); g.b(x+a,y-.02,2.5,.2,.08,.3,'tusz')
    for q in(-1,1): g.b(x+q*3.9,y+.2,0,.7,1.8,6.4,'s2deska'); g.b(x+q*3.9,y+.2,6.4,.9,2.,.3,'s2deskaj'); dysk(g,x+q*3.9,y+.2,6.7,.7,.5,'zloto'); swieca(g,x+q*2.9,y-1.3,1.5,.5)
    g.b(x,y+.2,5.2,6.6,.9,.3,'s2deskaj'); g.b(x,y-1.9-.5,0,1.8,.8,.8,'s2dyw'); g.swiatlo(x,y-3.,4.,'s2plom')
def rozeta(g,x,y,h=9.):                   # fasada z wielkim okrągłym witrażem
    g.obj(); g.b(x,y+.4,0,9.,1.6,h*.74,'s2mur'); g.b(x,y+.35,0,9.2,1.8,.6,'s2murc'); [przypora(g,x+q*4.3,y-.3,h*.8) for q in(-1,1)]; [przypora(g,x+q*2.9,y-.4,h*.42) for q in(-1,1)]
    for j in range(6): t=j/6; g.b(x,y+.4,h*.74+j*.42,9.*(1-t),1.6,.44,'s2mur'); [g.b(x+q*4.5*(1-t),y+.35,h*.74+j*.42,.5,1.8,.5,'s2dachj') for q in(-1,1)]
    cegly(g,x,y-.42,.8,8.,h*.7,14); cx,cz=x,h*.58; R=2.5
    for q,w in((1,.42),(.92,.74),(.72,.94),(.4,1.)): g.b(cx,y-.44,cz-R*w-.16,2*R*q+.3,.2,2*R*w+.32,'s2murj'); g.b(cx,y-.5,cz-R*w,2*R*q,.2,2*R*w,'tusz')
    for ring,(r,n) in enumerate(((.9,8),(1.75,12))):
        for i in range(n): a=i*2*math.pi/n+ring*.26; g.b(cx+math.cos(a)*r,y-.6,cz+math.sin(a)*r-.26,.5+.12*ring,.16,.5+.12*ring,SZ[(i+ring)%5],'glow')
    for i in range(16): a=i*math.pi/8; g.b(cx+math.cos(a)*2.24,y-.58,cz+math.sin(a)*2.24-.14,.28,.16,.28,'s2wosk','glow')
    g.b(cx,y-.62,cz-.32,.64,.16,.64,'s2wosk','glow')
    for i in range(5): t=i/5; ww=2.6*math.sqrt(1-t**2*.9); g.b(x,y-.5,i*.56,ww+.4,.3,.58,'s2murj'); g.b(x,y-.6,i*.56,ww,.3,.58,'s2deskac'); 
    g.b(x,y-.78,0,.1,.1,2.4,'tusz'); [g.b(x+q*.3,y-.8,1.1,.16,.12,.3,'s2braz') for q in(-1,1)]; dysk(g,x,y+.3,h*.74+2.5,.8,.7,'zloto'); [g.swiatlo(x+q*2.6,y-3.4,3.4,c) for q,c in((-1,'s2szni'),(0,'s2szcz'),(1,'s2plom'))]
def dzwon(g,x,y,z,k=1.,pek=False):        # dzwon z brązu
    for a,r,h in((0,2.,.24),(.24,1.75,.3),(.54,1.5,.5),(1.04,1.3,.4),(1.44,.95,.26)): dysk(g,x,y,z+a*k,r*k,h*k,'s2braz' if r!=1.75 else 's2brazj')
    dysk(g,x,y,z+1.66*k,.4*k,.3*k,'s2brazc'); g.b(x-.3*k,y-.68*k,z+.5*k,.5*k,.12*k,.5*k,'s2brazj')
    if pek: [g.b(x+.36*k+i*.07*k,y-.76*k,z+.06+i*.24*k,.12*k,.12*k,.26*k,'tusz') for i in range(4)]
def dzwonnica(g,x,y,h=10.):               # wieża z trzema dzwonami
    g.obj(); s=h*.5; g.b(x,y,0,6.,4.6,.8,'s2murc'); g.b(x,y,.8,5.4,4.,s-.8,'s2mur'); cegly(g,x,y-2.04,1.,4.6,s-1.6,14); g.b(x,y,s,6.,4.6,.36,'s2murj'); g.b(x,y-2.04,.8,1.6,.12,2.2,'tusz'); g.b(x,y-2.1,.8,1.4,.12,2.1,'s2deskac'); okno(g,x,y-2.06,3.4,1.1,s-4.,['s2plom','s2wosk'])
    [g.b(x+a*2.4,y+b*1.7,s+.36,.8,.8,h*.26,'s2mur') for a in(-1,1) for b in(-1,1)]; g.b(x,y+1.6,s+.36,4.4,.3,h*.26,'mrok'); [dzwon(g,x+a,y-.4,s+1.,k,False) for a,k in((-1.5,.62),(0,.9),(1.5,.62))]; g.b(x,y-.4,s+h*.23,5.,.3,.3,'s2deskac'); g.b(x,y,s+.36+h*.26,6.2,4.8,.4,'s2murj')
    for j in range(5): t=j/5; g.b(x,y,s+.76+h*.26+j*.5,6.*(1-t),4.7*(1-t),.52,'s2dach' if j%2==0 else 's2dachc')
    g.b(x,y,s+3.2+h*.26,.2,.2,1.4,'s2zel'); dysk(g,x,y,s+4.2+h*.26,.8,.5,'zloto'); [g.b(x+q*.9,y-2.7,0,.12,.12,s+1.,'s2pergc') for q in(-1,1)]; g.swiatlo(x,y-4.,3.6,'s2plom')
def dzwonek(g,x,y): g.obj(); dzwon(g,x,y,0,1.,True)
def dzwonr(g,x,y):                        # dzwon na drewnianej ramie
    g.obj(); [g.b(x+q*1.5,y,0,.36,.5,3.2,'s2deskac') for q in(-1,1)]; g.b(x,y,3.1,3.8,.5,.36,'s2deska'); [g.b(x+q*1.5,y-.5,0,.3,.9,.3,'s2deskac') for q in(-1,1)]; dzwon(g,x,y,1.1,.95); g.b(x+.9,y-.4,.5,.1,.1,2.7,'s2pergc'); [g.b(x+q*1.9,y,3.46,.3,.5,.3,'s2deskaj') for q in(-1,1)]
def grzadka(g,x,y,k=0):                   # grządka ziół w ramie z desek, z podpisami
    g.obj(); g.b(x,y,0,3.6,2.6,.5,'s2deska'); g.b(x,y,.5,3.2,2.2,.04,'s2habc')
    for i in range(3):
        for j in range(2):
            a,b=x-1.05+i*1.05,y-.5+j*1.; c=((k+i)%4)
            if c==0: dysk(g,a,b,.5,.7,.3,'s2cisj'); [g.b(a+u,b+v,.8,.12,.12,.4,'s2szfi') for u,v in((-.16,0),(.1,.14),(.12,-.14))]
            elif c==1: dysk(g,a,b,.5,.76,.36,'s2trawaj'); g.b(a,b,.86,.3,.3,.14,'s2wosk')
            elif c==2: [g.b(a+u,b,.5,.14,.14,.9-abs(u),'s2cis') for u in(-.22,0,.22)]; g.b(a,b,1.3,.3,.3,.24,'s2roz')
            else: dysk(g,a,b,.5,.66,.44,'s2jezj'); g.b(a,b-.2,.9,.24,.24,.12,'s2rozj')
    g.b(x-1.5,y-1.36,.3,.1,.1,.9,'s2deskac'); g.b(x-1.5,y-1.42,1.,.6,.1,.36,'s2perg')
def studnia(g,x,y):                       # studnia z daszkiem na dziedzińcu
    g.obj(); dysk(g,x,y,0,2.8,1.1,'s2mur'); dysk(g,x,y,1.1,3.,.2,'s2murj'); dysk(g,x,y,1.26,2.2,.06,'s2dachj'); [g.b(x+q*1.2,y,1.2,.26,.26,2.3,'s2deskac') for q in(-1,1)]; g.b(x,y,3.,2.6,.2,.2,'s2deska'); spad(g,x,y,3.4,3.4,2.4,1.1,3); g.b(x+.3,y,2.,.08,.08,1.,'s2pergc'); dysk(g,x+.3,y,1.6,.6,.4,'s2deska'); bluszcz(g,x-.6,y-1.4,1.2,1.,5,('s2cis','s2cisc','s2cisj'),None)
def kadz(g,x,y):                          # kadź z atramentem, chochla i kleksy
    g.obj(); dysk(g,x,y,0,2.3,.3,'s2deskac'); dysk(g,x,y,.3,2.5,1.1,'s2deska'); [dysk(g,x,y,z,2.56,.14,'s2zel') for z in(.4,1.1)]; dysk(g,x,y,1.4,2.2,.05,'s2atr'); g.b(x-.3,y+.2,1.42,.6,.4,.05,'s2atrj'); g.b(x+.4,y,1.4,.12,.12,1.4,'s2deskaj'); dysk(g,x+1.7,y-.8,0,1.1,.06,'s2atr')
def ksiega(g,x,y):                        # wielka otwarta księga na stojaku w kształcie orła
    g.obj(); dysk(g,x,y,0,1.5,.3,'s2brazc'); g.b(x,y,.3,.4,.4,1.5,'s2braz'); [g.b(x+q*.7,y+.1,1.7,1.1,.3,.6,'s2braz') for q in(-1,1)]; [g.b(x+q*1.2,y+.1,2.1,.5,.24,.5,'s2brazj') for q in(-1,1)]
    for q in(-1,1): [g.b(x+q*.62,y-.5+i*.34,2.1+i*.18,1.16,.36,.16,'s2perg') for i in range(4)]; [g.b(x+q*.62,y-.5+i*.34,2.27+i*.18,.8,.07,.02,'s2atr') for i in range(4)]; g.b(x+q*.62,y+.1,2.02+.3,1.3,1.5,.1,'s2dyw')
    g.b(x-.95,y+.5,2.98,.3,.26,.05,'s2szcz'); swieca(g,x+1.5,y+.5,1.9,.5); g.swiatlo(x,y-1.4,3.,'s2plom')
def kartki(g,x,y):                        # rozsypane pergaminy
    g.obj(.3); [(lambda a,b,r: g.b(x+a,y+b,.02*i,.5+.2*g.R(),.4+.2*g.R(),.04,'s2perg'))(((g.R()-.5)*1.6),((g.R()-.5)*1.4),0) for i in range(4)]; g.b(x+.2,y,.1,.3,.05,.02,'s2atr')
def pioro(g,x,y):
    g.obj(.3); [g.b(x-.4+i*.18,y-.1+i*.08,.02,.22,.16+.06*(2-abs(i-2)),.06,'s2wosk' if i else 's2atr') for i in range(5)]
def kleks(g,x,y,k=1.):
    g.obj(.3); dysk(g,x,y,0,1.2*k,.03,'s2atr'); [dysk(g,x+math.cos(a)*r*k,y+math.sin(a)*r*k,0,s*k,.03,'s2atr') for a,r,s in((.4,.8,.3),(2.1,.76,.4),(3.6,.9,.24),(5.2,.74,.34))]; g.b(x-.2*k,y+.1*k,.03,.3*k,.16*k,.02,'s2atrj')
def swieczka(g,x,y): g.obj(.3); dysk(g,x,y,0,.7,.05,'s2pergc'); swieca(g,x,y,.04,.36); g.swiatlo(x,y,1.8,'s2plom')
def lisc(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.6,y+(g.R()-.5)*1.6,0,.24,.18,.05,g.los(['s2roz','s2jezj','s2rozj'])) for _ in range(5)]
def kepa(g,x,y): g.obj(.3); [g.b(x+a+(g.R()-.5)*.1,y+b,0,.16,.16,.28+g.R()*.3,g.los(['s2trawaj','s2cisj','s2cis'])) for a,b in((-.3,0),(-.1,.16),(.1,-.1),(.3,.1))]
def dzwoneczki(g,x,y): g.obj(.3); [(g.b(x+a,y+b,0,.1,.1,.4,'s2cis'),g.b(x+a,y+b-.04,.34,.24,.24,.2,c)) for a,b,c in((-.3,0,'s2szfi'),(.1,.2,'s2dachj'),(.26,-.16,'s2szfi'))]
def grzyb(g,x,y): g.obj(.3); [(g.b(x+a,y+b,0,.14,.14,h,'s2perg'),dysk(g,x+a,y+b,h,.42,.14,'s2roz'),g.b(x+a,y+b,h+.12,.14,.14,.04,'s2wosk')) for a,b,h in((0,0,.3),(.4,.2,.2),(-.3,.26,.16))]
def kamyki(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.4,y+(g.R()-.5)*1.4,0,.24+g.R()*.2,.2+g.R()*.16,.12,g.los(['s2mur','s2murj','s2pod'])) for _ in range(5)]
def lampion(g,x,y,h=3.2):                 # latarnia na kutym słupku
    g.obj(); g.b(x,y,0,.9,.9,.4,'s2murc'); g.b(x,y,.4,.2,.2,h,'s2zel'); g.b(x+.4,y,h+.3,.9,.14,.14,'s2zel'); g.b(x+.75,y,h-.6,.62,.62,.8,'s2plom','glow'); [g.b(x+.75+a*.3,y+b*.3,h-.64,.12,.12,.88,'s2zel') for a in(-1,1) for b in(-1,1)]; g.b(x+.75,y,h+.2,.8,.8,.16,'s2zel'); g.b(x+.75,y,h-.76,.7,.7,.14,'s2zel'); g.swiatlo(x+.5,y,4.4,'s2plom')
def brama(g,x,y,rot=0):                   # brama do ogrodu: dwa słupy i kute skrzydła
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*2.4,0,0,1.,1.,3.4,'s2mur'); g.b(q*2.4,0,3.4,1.3,1.3,.3,'s2murj'); dysk(g,q*2.4,0,3.7,.8,.6,'s2murj'); [g.b(q*(1.9+.0)-q*i*.36,-.5-i*.34,0,.1,.1,2.4+.3*math.sin(i),'s2zel') for i in range(4)]; g.b(q*1.34,-1.,1.9,.1,1.5,.12,'s2zel')
def wejscie(g,x,y):                       # brama opactwa: ostry łuk między dwiema wieżyczkami (wieże stoją między kratkami układu, inaczej zatykają podłogę)
    for q in(-1,1): wieza(g,x+q*6.1,y+2.,9.)
    g.obj()
    for i in range(9): u=i-4; k=1-(u/4.4)**2; g.b(x+u*1.02,y+2.2,4.+k*1.7,1.04,1.,1.5,'s2mur'); g.b(x+u*1.02,y+2.2,5.4+k*1.7,1.1,1.2,.26,'s2murj'); g.b(x+u*1.02,y+2.2,3.8+k*1.7,1.04,1.1,.24,'s2murj')
    dysk(g,x,y+2.2,7.3,1.,.8,'zloto'); bluszcz(g,x-1.8,y+1.66,2.4,6.4,0); [lampion(g,x+q*3.2,y-1.4) for q in(-1,1)]
BIOM=dict(wejscie=wejscie)
#      wszystkie farby ziemi | te na ścieżkach | spoiny | trawka | światło | woda
ZIE=('s2pod s2podj s2trawa s2trawac s2klep s2klepj s2perg s2dyw s2szni s2szcz s2rozn s2rozc s2rozz','s2pod s2podj s2klep s2klepj s2perg s2dyw s2szni s2szcz s2rozn s2rozc s2rozz','s2podc','s2cis',['s2plom','s2szni','s2szcz'],'s2atr s2atrj')
def sciana(rz):                          # rzeczy ze ścian mapy kolidują tylko do granicy podłogi: szerokie domy i mury nie zatykają przejść (inaczej Skladak zdejmuje z mapy wszystko, co stoi luzem)
    import swiat
    def rz2(n,*fs,dz=0.):
        L=dict(drzewo=2.2,niski=.9).get(n)
        def ob(f):
            def w(g,x,y):
                k0=len(swiat.KL); f(g,x,y)
                for i in range(k0,len(swiat.KL)):
                    a,b,c,d,e,q,kol,ty=swiat.KL[i]; a,d=sorted((a,d)); b,e=sorted((b,e)); a,d=max(a,x-L),min(d,x+L); b,e=max(b,y-L),min(e,y+L); swiat.KL[i]=(a,b,c,d,e,q,kol,ty if a<d and b<e else .3)
            return w
        rz(n,*[ob(f) if L else f for f in fs],dz=dz)
    return rz2
def atlas(rz):
    rz=szeroko(sciana(rz)); P=lambda f,*l:[(lambda a:lambda g,x,y:f(g,x,y,*a))(a) for a in l]
    rz('drzewo',*P(mur,(6.2,0),(7.,1),(6.6,2),(7.4,5),(6.,3)),*P(wieza,(8.6,),(9.6,)),*P(arkada,(4.4,),(4.8,)),*P(cis,(5.2,),(6.2,)))
    rz('niski',*P(murek,(0,0),(90,1),(0,1),(90,0)),*P(jezyny,(1.,),(1.15,)),*P(kolumna,(2.,True)),lambda g,x,y:(nagrob(g,x-1.,y+.3,0,-6),nagrob(g,x+1.1,y-.2,2,5)),lambda g,x,y:(lawka(g,x,y,0),jezyny(g,x+1.6,y+1.2,.8)))
    rz('regal',*P(regal,(0,4.6),(90,4.6),(0,5.4),(90,3.8))); rz('pulpit',*P(pulpit,(0,0),(20,1),(-25,2))); rz('swiecznik',*P(swiecznik,(3.,),(3.6,))); rz('witraz',*P(witraz,(0,0),(0,1),(90,2))); rz('nagrob',*P(nagrob,(0,0),(1,0),(2,8),(3,-10)))
    rz('grobowiec',grobowiec); rz('posag',*P(posag,(0,),(1,))); rz('lawka',*P(lawka,(0,),(90,))); rz('ksiazki',*P(ksiazki,(5,),(7,True),(4,))); rz('globus',globus); rz('organy',organy); rz('rozeta',rozeta); rz('dzwonnica',dzwonnica); rz('dzwonek',dzwonek); rz('dzwonr',dzwonr)
    rz('grzadka',*P(grzadka,(0,),(1,),(2,))); rz('studnia',studnia); rz('kadz',kadz); rz('ksiega',ksiega); rz('lampion',lampion); rz('brama',*P(brama,(0,))); rz('cis',*P(cis,(3.8,),(4.6,))); rz('kolumna',*P(kolumna,(3.6,),(4.2,),(2.2,True))); rz('jezyny',*P(jezyny,(.9,),(1.1,),(1.,False))); rz('arkada',*P(arkada,(4.2,),(4.2,90))); rz('swiece',*P(swiece,(6,),(9,)))
    rz('kartki',*ile(kartki,3)); rz('pioro',pioro); rz('kleks',*P(kleks,(1.,),(.7,),(1.4,))); rz('swieczka',swieczka); rz('lisc',*ile(lisc,3)); rz('kepa',*ile(kepa,4)); rz('dzwoneczki',dzwoneczki); rz('grzyb',grzyb); rz('kamyki',*ile(kamyki,3))
    rz('sitowie',*P(kleks,(.8,))); rz('lilia',lambda g,x,y:(g.obj(.3),g.b(x,y,0,.7,.5,.06,'s2perg'),g.b(x,y,.06,.4,.06,.02,'s2atr')),pioro,dz=.45)
