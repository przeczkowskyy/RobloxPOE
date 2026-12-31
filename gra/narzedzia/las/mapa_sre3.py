# Kraina średniowiecza 3: RAVENGATE TOWN. Miasteczko o zmierzchu: kamieniczki z muru pruskiego, brukowane uliczki, targ, szyldy, latarnie; zaułek alchemików i ulica na kwarantannie. Mapy są losowe, tu są tylko rzeczy (atlas) i farby ziemi.
import math
from mapa_sre1 import dysk,stozek,szeroko
DA=dict(f=('s3dach','s3dachc','s3dachj'),r=('s3dacr','s3dacrc','s3dacrj'),t=('s3dact','s3dactc','s3dactj')); TY=['s3tynk','s3tynkr','s3tynkn','s3tynkz','s3tynkf']; AL=['s3cze','s3nie','s3zol','s3zii','s3fio']
def okienko(g,x,z,w=.9,h=1.1,lit=True,okien=None,kw=False,y=0.): # okno w belkach patrzące na -y; okiennice, skrzynka z kwiatami
    g.b(x,y+.02,z-.1,w+.3,.2,h+.24,'s3bel'); g.b(x,y-.06,z,w,.16,h,'s3okno' if lit else 's3zel','glow' if lit else 'plain'); g.b(x,y-.1,z,.1,.16,h,'s3belj'); g.b(x,y-.1,z+h*.52,w,.16,.1,'s3belj'); lit and g.b(x-w*.24,y-.1,z+h*.6,w*.24,.14,h*.24,'s3oknoj','glow')
    if okien: [(g.b(x+q*(w/2+.32),y-.08,z-.04,.42,.14,h+.1,okien),g.b(x+q*(w/2+.32),y-.14,z+h*.44,.42,.1,.1,'s3belc')) for q in(-1,1)]
    if kw: g.b(x,y-.26,z-.42,w+.5,.4,.3,'s3des'); [g.b(x-w/2+i*.28,y-.3,z-.14,.26,.36,.22+.1*(i%2),('s3kwi','s3ziej','s3tynkj','s3zie')[(i+int(z*3))%4]) for i in range(int(w/.28)+2)]
def rama(g,W,z,h,tynk,uklad,nr=0,okien=None,lit=(1,1,0,1)): # ściana muru pruskiego (lokalnie y=0): słupy, rygle, zastrzały, okna
    g.b(0,-.02,z,W,.16,.2,'s3bel'); g.b(0,-.02,z+h-.2,W,.16,.2,'s3bel'); n=uklad; s=W/n
    for i in range(n+1): g.b(-W/2+i*s+(.12 if i==0 else -.12 if i==n else 0),-.03,z,.19,.18,h,'s3bel')
    for i in range(n):
        a=-W/2+(i+.5)*s; c=(i+nr)%3
        if c!=1 and s>1.1: okienko(g,a,z+.72,min(.95,s-.62),h-1.24,lit[(i+nr)%4],okien if s>1.9 else None,nr%2==0,-.04)
        else:
            q=1 if (i+nr)%2 else -1; k=6
            for j in range(k): g.b(a+q*(-s/2+.24+(j+.5)*(s-.48)/k),-.05,z+.26+j*(h-.52)/k,(s-.48)/k+.02,.14,(h-.52)/k+.03,'s3belj' if j%3==1 else 's3bel')
            if c==1 and nr%3==1: [g.b(a-q*(-s/2+.24+(j+.5)*(s-.48)/k),-.05,z+.26+j*(h-.52)/k,(s-.48)/k+.12,.14,(h-.52)/k+.06,'s3bel') for j in range(k)]
def cegly(g,w,z,h,n,y=-.04):
    for _ in range(n): g.b((g.R()-.5)*(w-.6),y,z+g.R()*(h-.3),.46+g.R()*.3,.1,.24,g.los(['s3kamj','s3kamc','s3brukj']))
def drzwi(g,x,y=0.,k=0,c='s3dact'):       # drzwi pod kamiennym łukiem, kołatka i schodek
    g.b(x,y-.02,0,1.7,.2,2.1,'s3kamj'); g.b(x,y-.02,2.1,1.2,.2,.24,'s3kamj'); g.b(x,y-.1,.1,1.3,.16,1.9,c); [g.b(x+a,y-.16,.1,.06,.1,1.9,'s3belc') for a in(-.36,0,.36)]; [g.b(x,y-.17,z,1.3,.1,.14,'s3zel') for z in(.5,1.5)]; g.b(x+.42,y-.24,.95,.16,.14,.2,'zloto'); g.b(x,y-.5,0,1.8,.8,.16,'s3kam')
def szyldzik(g,x,y,z,co):                 # szyld na kutym ramieniu: ser, but, klucz, ryba, kolba, precel
    g.b(x,y-.5,z+.9,.12,1.2,.12,'s3zel'); g.b(x,y-.9,z+.72,.08,.08,.2,'s3zelj'); g.b(x,y-.7,z-.36,.18,1.2,1.1,'s3desc'); g.b(x+.06,y-.7,z-.28,.18,1.02,.94,'s3desj'); a=x+.18
    if co=='ser': [g.b(a,y-1.+i*.2,z-.14,.12,.22,.16+.14*i,'s3zol') for i in range(4)]
    elif co=='but': g.b(a,y-.6,z-.14,.12,.34,.66,'s3dacr'); g.b(a,y-.8,z-.14,.12,.6,.24,'s3dacr')
    elif co=='klucz': g.b(a,y-.7,z-.1,.12,.14,.6,'zloto'); g.b(a,y-.7,z+.34,.12,.44,.24,'zloto'); g.b(a,y-.54,z-.1,.12,.24,.14,'zloto')
    elif co=='kolba': g.b(a,y-.7,z-.16,.12,.64,.34,'s3zii','glow'); g.b(a,y-.7,z+.18,.12,.24,.3,'s3staj')
    elif co=='ryba': g.b(a,y-.7,z+.02,.12,.6,.3,'s3nie'); g.b(a,y-1.06,z-.04,.12,.16,.42,'s3nie')
    else: [g.b(a,y-.7+b,z+c,.12,.24,.2,'s3miedj') for b,c in((-.24,.2),(.24,.2),(0,.36),(-.14,-.04),(.14,-.04),(0,.1))]
def komin(g,x,y,z,h=1.6,dym=True):
    g.b(x,y,z,.8,.8,h,'s3kam'); g.b(x,y-.42,z+h*.4,.5,.06,.2,'s3kamc'); g.b(x,y,z+h,1.,1.,.22,'s3kamc')
    if dym: [dysk(g,x+.2*i+.1*math.sin(i*2),y,z+h+.3+i*.55,.5+.2*i,.4,'s3len') for i in range(3)]
def kruk(g,x,y,z,k=1.,rot=0):             # siedzący kruk
    with g.at(x,y,z,rot,k): g.b(0,0,.14,.4,.7,.42,'s3czr'); g.b(0,-.3,.44,.36,.36,.36,'s3czr'); g.b(0,-.6,.52,.14,.34,.14,'s3sier'); [g.b(a,-.46,.62,.06,.06,.08,'s3zol') for a in(-.12,.12)]; g.b(0,.48,.2,.26,.4,.12,'s3czr'); [g.b(a*.22,.04,.2,.06,.5,.28,'s3czrj') for a in(-1,1)]; [g.b(a*.1,0,0,.06,.06,.16,'s3zol') for a in(-1,1)]
def szczyt(g,W,z,h,tynk,c,G,okno=True,nr=0): # trójkątny szczyt patrzący na -y i dach dwuspadowy wzdłuż y; lokalnie ściana w y=0, dom w głąb G
    k=7; a,b,j_=DA[c]
    for j in range(k):
        t=j/k; w=W*(1-t); hh=h/k; g.b(0,G/2,z+j*hh,w,G-.1,hh+.02,tynk)
        for q in(-1,1): g.b(q*(w/2+.06),G/2,z+j*hh,.62,G+.7,hh+.12,a if j%2 else b); g.b(q*(w/2+.06),-.36,z+j*hh,.66,.12,hh+.14,'s3belj' if j%2 else 's3bel'); g.b(q*(w/2+.2),G/2,z+j*hh+hh,.34,G+.72,.06,j_)
    g.b(0,G/2,z+h,.7,G+.8,.22,j_); g.b(0,-.4,z+h-.1,.3,.2,.6,'s3belj'); g.b(0,-.04,z,.24,.14,h*.8,'s3bel'); g.b(0,-.05,z+h*.42,W*.52,.14,.2,'s3bel')
    if okno: okienko(g,0,z+.42,.8,h*.3,nr%2==0,None,False,-.06)
def dom(g,x,y,W=4.4,p=2,ty=0,c='f',nr=0,szy=None,rot=0): # kamieniczka szczytem do ulicy: kamienny parter, piętra coraz szersze
    g.obj(); T=TY[ty%5]; D=4.2; ok=('s3dact','s3dacr','s3dach')[nr%3]
    with g.at(x,y-2.1,0,rot):
        g.b(0,D/2,0,W,D,2.5,'s3kam'); g.b(0,D/2,0,W+.14,D+.14,.4,'s3kamc'); cegly(g,W,.5,1.9,8); s=1 if nr%2 else -1; drzwi(g,s*W*.24,0,nr,ok); okienko(g,-s*W*.24,.95,1.,1.05,True,None,True)
        with g.at(W/2,D/2,0,90): cegly(g,D,.5,1.9,6); okienko(g,.4,.95,.9,1.,nr%3!=0)
        z=2.5
        for f in range(p):
            w=W+.36*(f+1); d=D+.3*(f+1); h=2.35; yy=-.16*(f+1); g.b(0,D/2,z,w+.1,d+.1,.24,'s3belc'); [g.b(-w/2+.3+i*.55,yy-.02,z-.2,.24,.3,.24,'s3bel') for i in range(int(w/.55))]; g.b(0,D/2,z+.2,w,d,h,T)
            with g.at(0,yy+.06,0,0): rama(g,w,z+.2,h,T,3 if w>4.6 else 2,nr+f,ok)
            with g.at(w/2-.04,D/2,0,90): rama(g,d,z+.2,h,T,3,nr+f+1,None)
            z+=h+.2
        with g.at(0,-.16*p-.02,0,0): szczyt(g,W+.36*p,z,2.9+.1*(nr%3),T,c,D+.3*p,True,nr)
        komin(g,-W*.22,D*.7,z+1.2,1.9,nr%2==0); (nr%3==1) and kruk(g,0,-.3,z+3.1,1.1,-20)
        if szy: szyldzik(g,W/2-.3,-.2,2.2,szy)
        g.swiatlo(0,-1.8,3.2,'s3okno')
def dlugi(g,x,y,W=6.6,p=1,ty=1,c='r',nr=0,rot=0): # dom okapem do ulicy: spadzisty dach z lukarnami
    g.obj(); T=TY[ty%5]; D=3.8; a,b,j_=DA[c]; ok=('s3dach','s3dact','s3dacr')[nr%3]
    with g.at(x,y-1.9,0,rot):
        g.b(0,D/2,0,W,D,2.4,'s3kam'); g.b(0,D/2,0,W+.14,D+.14,.4,'s3kamc'); cegly(g,W,.5,1.8,12); drzwi(g,0,0,nr,ok); [okienko(g,q*W*.32,.95,1.1,1.05,q==1 or nr%2==0,None,True) for q in(-1,1)]
        with g.at(W/2,D/2,0,90): cegly(g,D,.5,1.8,6)
        z=2.4
        for f in range(p):
            w=W+.3*(f+1); d=D+.3*(f+1); g.b(0,D/2,z,w+.1,d+.1,.24,'s3belc'); g.b(0,D/2,z+.2,w,d,2.3,T)
            with g.at(0,-.15*(f+1)+.06,0,0): rama(g,w,z+.2,2.3,T,5,nr+f,None)
            with g.at(w/2-.04,D/2,0,90): rama(g,d,z+.2,2.3,T,3,nr+f,None)
            z+=2.5
        w=W+.3*p; d=D+.3*p; h=3.2; k=8
        for j in range(k): t=j/k; g.b(0,D/2,z+h*t,w-.2,d*(1-t),h/k+.02,T); g.b(-.0,D/2-d*(1-t)/2+.2,z+h*t,w+.7,.7,h/k+.1,a if j%2 else b); g.b(0,D/2-d*(1-t)/2-.14,z+h*t+h/k,w+.72,.16,.06,j_); g.b(0,D/2+d*(1-t)/2-.2,z+h*t,w+.7,.7,h/k+.1,b)
        g.b(0,D/2,z+h,w+.8,.6,.22,j_)
        for q in((-1,1) if W>6 else (0,)): # lukarny
            g.b(q*W*.24,.7,z+.7,1.3,1.6,1.2,T); 
            with g.at(q*W*.24,-.1,0,0): okienko(g,0,z+.86,.8,.8,True)
            for j in range(4): g.b(q*W*.24,.6,z+1.9+j*.22,1.7*(1-j/4),2.,.24,a if j%2 else b)
        komin(g,W*.36,D*.62,z+h*.6,1.9,nr%2==1); kruk(g,-W*.3,D/2,z+h+.2,1.1,30); g.swiatlo(0,-1.8,3.4,'s3okno')
def baszta(g,x,y,h=8.,c='f'):             # okrągła baszta z hełmem i proporcem
    g.obj(); dysk(g,x,y,0,4.,.6,'s3kamc'); dysk(g,x,y,.6,3.5,h-.6,'s3kam')
    for i in range(12): a=-2.6+i*.28; g.b(x+math.cos(a)*1.68,y+math.sin(a)*1.68,.9+((i*37)%7)/7*(h-1.8),.5,.36,.26,('s3kamj','s3kamc','s3brukj')[i%3])
    [g.b(x+math.cos(a)*1.9,y+math.sin(a)*1.9,h,.6,.6,.5,'s3kamj') for a in [i*math.pi/4+.2 for i in range(8)]]; dysk(g,x,y,h-.1,4.2,.36,'s3kamj'); dysk(g,x,y,h+.3,3.1,1.1,'s3kam')
    for z in(h*.34,h*.7):
        with g.at(x+.1,y-1.74,0,0): okienko(g,0,z,.7,1.1,True)
        with g.at(x+1.74,y+.1,0,90): okienko(g,0,z+.3,.7,1.1,z>3)
    a,b,j_=DA[c]; stozek(g,x,y,h+1.3,2.2,3.6,8,a,b,7,.1,22.5); g.b(x,y,h+4.8,.16,.16,1.3,'s3zel'); [g.b(x+.2+i*.3,y,h+5.4+.05*i,.32,.1,.62-.14*i,'s3dacr') for i in range(4)]; g.swiatlo(x+.6,y-2.6,3.,'s3okno')
def latarnia(g,x,y,h=3.4):                # uliczna latarnia: kamienna stopa, kuty słup, ciepłe światło
    g.obj(); g.b(x,y,0,.9,.9,.5,'s3kamc'); g.b(x,y,.5,.6,.6,.2,'s3kamj'); g.b(x,y,.7,.22,.22,h-.7,'s3zel'); dysk(g,x,y,h*.5,.46,.16,'s3zelj'); g.b(x,y,h-.2,1.,.14,.14,'s3zel'); g.b(x,y,h,.7,.7,.16,'s3zel'); g.b(x,y,h+.16,.62,.62,.9,'s3okno','glow'); g.b(x,y-.06,h+.36,.3,.56,.5,'s3oknoj','glow'); [g.b(x+a*.32,y+b*.32,h+.12,.12,.12,1.,'s3zel') for a in(-1,1) for b in(-1,1)]
    for j in range(3): g.b(x,y,h+1.08+j*.2,1.-j*.28,1.-j*.28,.22,'s3zel' if j%2==0 else 's3zelj')
    g.b(x,y,h+1.66,.16,.16,.3,'zloto'); g.swiatlo(x,y,5.2,'s3okno')
def kram(g,x,y,k=0,rot=0):                # stragan z pasiastym daszkiem: ser, ryby, dynie i kapusta, materiały, chleb
    g.obj(); a,b=(('s3cze','s3tynkj'),('s3nie','s3tynkj'),('s3zie','s3tynkj'),('s3fio','s3zol'),('s3dacr','s3zol'))[k%5]
    with g.at(x,y,0,rot):
        [g.b(p*2.,q,0,.22,.22,3.1+(q>0)*.6,'s3desc') for p in(-1,1) for q in(-.9,.9)]; g.b(0,0,0,4.2,1.9,1.,'s3des'); [g.b(-1.9+i*.55,-.98,.06,.44,.1,.86,'s3desj' if i%2 else 's3des') for i in range(8)]; g.b(0,-.1,1.,4.4,2.2,.16,'s3desj')
        for i in range(8):
            u=-2.1+i*.6; cc=a if i%2==0 else b
            for j in range(4): g.b(u,-1.3+j*.62,3.05+j*.2,.62,.66,.2,cc)
            g.b(u,-1.62,2.72,.6,.1,.46-.1*(i%2),cc)
        if k==0: [dysk(g,-1.5+i*.98,-.3+.4*(i%2),1.16,.86,.42,'s3zol') for i in range(4)]; [g.b(-1.5+i*.98+.12,-.3+.4*(i%2)-.42,1.26,.14,.1,.14,'s3zolm') for i in range(4)]; dysk(g,-.4,.4,1.5,.7,.34,'s3okno')
        elif k==1: [(g.b(-1.6+i*.8,-.2,1.16,.3,1.,.22,('s3sta','s3nie','s3kwi')[i%3]),g.b(-1.6+i*.8,-.78,1.16,.46,.2,.2,('s3sta','s3nie','s3kwi')[i%3]),g.b(-1.6+i*.8+.06,.18,1.32,.08,.08,.08,'tusz')) for i in range(5)]
        elif k==2: [dysk(g,-1.5+(i%4)*1.,-.5+(i//4)*.8,1.16,.74,.5,('s3ziej','s3dacr','s3zie','s3zii')[(i*3)%4]) for i in range(8)]
        elif k==3: [(g.b(-1.4+i*.95,0,1.16,.8,1.4,.34,AL[i%5]),g.b(-1.4+i*.95,.1,1.5,.7,1.2,.3,AL[(i+2)%5])) for i in range(4)]
        else: [(g.b(-1.5+(i%4)*1.,-.4+(i//4)*.8,1.16,.8,.44,.36,'s3miedj'),g.b(-1.5+(i%4)*1.,-.4+(i//4)*.8,1.5,.5,.3,.08,'s3tynkj')) for i in range(8)]
        g.b(1.5,-1.,2.2,.3,.3,.4,'s3okno','glow'); g.swiatlo(1.,-1.6,2.8,'s3okno')
def studnia(g,x,y):                       # miejska studnia z daszkiem i kołowrotem
    g.obj(); dysk(g,x,y,0,3.,.3,'s3kamc'); dysk(g,x,y,.3,2.7,.9,'s3kam'); [g.b(x+math.cos(a)*1.3,y+math.sin(a)*1.3,.3+.3*(i%3),.5,.4,.26,'s3kamj' if i%2 else 's3kamc') for i,a in enumerate([-2.6+j*.42 for j in range(7)])]; dysk(g,x,y,1.2,2.9,.2,'s3kamj'); dysk(g,x,y,1.36,2.1,.06,'s3wodaj'); [g.b(x+q*1.2,y,1.3,.26,.3,2.3,'s3bel') for q in(-1,1)]; g.b(x,y,3.,2.7,.24,.24,'s3belj'); dysk(g,x,y,2.9,.5,.4,'s3desj')
    for j in range(5): t=j/5; g.b(x,y,3.6+j*.3,3.4,2.6*(1-t),.32,'s3dacr' if j%2 else 's3dacrc'); g.b(x,y-1.3*(1-t),3.6+j*.3+.26,3.42,.12,.08,'s3dacrj')
    g.b(x,y,5.1,3.5,.3,.18,'s3dacrj'); g.b(x+.3,y,2.,.08,.08,1.,'s3len'); dysk(g,x+.3,y,1.6,.6,.44,'s3des'); g.b(x+1.5,y,2.96,.3,.1,.5,'s3zel')
def fontanna(g,x,y):                      # fontanna z krukiem na szczycie
    g.obj(); dysk(g,x,y,0,5.4,.4,'s3kamc'); dysk(g,x,y,.4,5.,.7,'s3kam'); [g.b(x+math.cos(a)*2.4,y+math.sin(a)*2.4,.3,.5,.5,.9,'s3kamj') for a in [i*math.pi/6 for i in range(12)]]; dysk(g,x,y,1.05,4.4,.1,'s3woda'); [g.b(x+math.cos(a)*r,y+math.sin(a)*r,1.13,.6,.2,.04,'s3wodaj') for a,r in((.4,1.6),(1.7,1.8),(3.,1.5),(4.4,1.8),(5.4,1.4))]
    dysk(g,x,y,1.1,1.5,1.3,'s3kam'); dysk(g,x,y,2.4,2.8,.3,'s3kamj'); dysk(g,x,y,2.66,2.3,.08,'s3wodaj'); [g.b(x+math.cos(a)*1.3,y+math.sin(a)*1.3,1.1,.18,.18,1.5,'s3wodaj') for a in [i*math.pi/3+.3 for i in range(6)]]; dysk(g,x,y,2.7,.8,1.,'s3kam'); dysk(g,x,y,3.7,1.1,.2,'s3kamj'); kruk(g,x,y,3.9,2.4,10)
def ratusz(g,x,y):                        # ratusz: podcienia, wielki szczyt i wieża z zegarem
    y-=2.; g.obj(); W=8.; D=4.; g.b(x,y+D/2,0,W,D,3.,'s3kam'); g.b(x,y+.3,0,W-.6,.2,2.5,'mrok')
    for i in range(5): a=x-3.6+i*1.8; g.b(a,y-.1,0,.62,.8,2.2,'s3kamj'); g.b(a,y-.1,2.1,.9,1.,.3,'s3kamc'); i<4 and [g.b(a+.9+q*.62,y-.1,2.2,.4,.7,.3,'s3kam') for q in(-1,1)]
    g.b(x,y+D/2-.1,2.5,W+.2,D+.3,.5,'s3kam'); [okienko(g,x-2.7+i*1.8,.7,1.,1.4,True,None,False,y+.2) for i in range(4)]; g.b(x,y+D/2,3.,W+.4,D+.4,.3,'s3belc'); g.b(x,y+D/2,3.3,W+.3,D+.3,2.6,'s3tynk')
    with g.at(x,y-.1,0,0): rama(g,W+.3,3.3,2.6,'s3tynk',7,0,None,(1,1,1,1))
    with g.at(x+W/2+.12,y+D/2,0,90): rama(g,D+.3,3.3,2.6,'s3tynk',3,1)
    a,b,j_=DA['t']; k=8
    for j in range(k): t=j/k; g.b(x,y+D/2,5.9+j*.38,W+.2,D*(1-t)+.2,.4,'s3tynk'); g.b(x,y+D/2*t+.0,5.9+j*.38,W+.9,.6,.44,a if j%2 else b); g.b(x,y+D/2*t-.3,5.9+j*.38+.38,W+.92,.14,.08,j_)
    g.b(x,y+D/2,8.96,W+1.,.5,.24,j_); g.b(x,y+1.,5.8,3.,2.6,6.4,'s3tynk'); g.b(x,y+1.,8.2,3.3,2.9,.26,'s3bel'); g.b(x,y+1.,12.,3.4,3.,.3,'s3belc'); [g.b(x+q*1.4,y-.3,5.8,.26,.2,6.3,'s3bel') for q in(-1,1)]; [g.b(x+1.5,y+1.+q*1.2,5.8,.2,.26,6.3,'s3bel') for q in(-1,1)]
    for q,w in((1.9,.9),(1.5,1.5),(.9,1.9)): g.b(x,y-.4,9.95-w/2,q+.4,.16,w+.4,'zloto'); g.b(x,y-.46,9.95-w/2+.2,q,.16,w,'s3oknoj','glow')
    g.b(x,y-.58,10.1,.14,.1,.8,'tusz'); g.b(x+.24,y-.58,10.1,.56,.1,.14,'tusz'); stozek(g,x,y+1.,12.3,1.9,3.2,4,a,b,7,.12,45.); g.b(x,y+1.,15.4,.18,.18,.9,'s3zel'); kruk(g,x,y+1.,16.2,1.3)
    [latarenka(g,x+q*2.7,y-.7,2.2) for q in(-1,1)]; [g.b(x+q*2.7,y-.24,3.5,.9,.1,2.1,'s3dacr') for q in(-1,1)]; [g.b(x+q*2.7,y-.3,4.4,.5,.1,.5,'zloto') for q in(-1,1)]; g.swiatlo(x,y-2.4,5.,'s3okno')
def latarenka(g,x,y,z): g.b(x,y,z,.44,.44,.56,'s3okno','glow'); g.b(x,y,z+.56,.6,.6,.14,'s3zel'); g.b(x,y,z-.1,.56,.56,.12,'s3zel')
def bramam(g,x,y):                        # brama miejska: dwie baszty, brona i kruki (baszty stoją między kratkami układu, inaczej zatykają podłogę)
    [baszta(g,x+q*6.2,y+2.,6.6,'r' if q<0 else 't') for q in(-1,1)]; g.obj(); g.b(x,y+2.2,3.6,9.4,2.2,2.4,'s3kam'); [g.b(x-4.+i*1.14,y+1.2,6.,.62,.6,.6,'s3kamj') for i in range(8)]; g.b(x,y+2.,3.4,9.4,2.5,.24,'s3kamj'); [g.b(x-3.8+i*.76,y+1.8,2.5,.16,.16,1.1,'s3zel') for i in range(11)]; g.b(x,y+1.8,2.9,8.4,.16,.16,'s3zel')
    with g.at(x,y+1.1,0,0): cegly(g,8.6,3.8,2.,14)
    g.b(x,y+1.,3.9,1.7,.16,1.8,'s3dacr'); kruk(g,x,y+.9,4.2,1.1); [g.b(x+q*2.6,y+1.,4.3,1.,.12,1.2,'s3dact') for q in(-1,1)]; [kruk(g,x+a,y+1.2,6.6 if i%2 else 6.,1.1,-30+40*i) for i,a in enumerate((-2.3,-.6,1.7))]
def murek(g,x,y,rot=0,k=0,L=3.4):         # niski murek z kwiatami albo kuta barierka
    g.obj()
    with g.at(x,y,0,rot):
        if k==0: g.b(0,0,0,L,.9,1.,'s3kam'); g.b(0,0,0,L+.1,1.,.28,'s3kamc'); g.b(0,0,1.,L+.2,1.1,.22,'s3kamj'); cegly(g,L,.3,.6,4,-.48); [g.b(-L/2+.4+i*.5,0,1.2,.44,.5,.3+.14*(i%2),('s3zie','s3kwi','s3ziej')[i%3]) for i in range(6)]
        else: [g.b(q*L/2,0,0,.5,.5,1.5,'s3kamj') for q in(-1,1)]; g.b(0,0,1.1,L,.14,.14,'s3zel'); g.b(0,0,.3,L,.12,.12,'s3zel'); [g.b(-L/2+.4+i*.36,0,0,.12,.12,1.4+.14*(i%2),'s3zelj' if i%2 else 's3zel') for i in range(8)]; [dysk(g,q*L/2,0,1.5,.6,.4,'s3kam') for q in(-1,1)]
def beczka(g,x,y,k=1.,co=None):
    g.obj(); dysk(g,x,y,0,1.2*k,.35*k,'s3desc'); dysk(g,x,y,.35*k,1.36*k,.6*k,'s3des'); dysk(g,x,y,.95*k,1.2*k,.35*k,'s3des'); [dysk(g,x,y,z*k,1.32*k,.13*k,'s3zel') for z in(.22,1.)]; dysk(g,x,y,1.3*k,1.*k,.04,co or 's3desj')
    if co=='s3cze': [g.b(x+a*k,y+b*k,1.3*k,.36*k,.36*k,.3*k,g.los(['s3cze','s3dacrj','s3ziej'])) for a,b in((-.2,.1),(.2,.2),(0,-.24),(.05,.02))]
def skrzynki(g,x,y,k=0,rot=12):           # skrzynki z towarem, jedna na drugiej
    g.obj()
    with g.at(x,y,0,rot):
        for a,b,z,s in((-.8,0,0,1.),(.8,.1,0,1.),(-.1,.1,1.05,.9)):
            g.b(a,b,z,1.4*s,1.3*s,1.*s,'s3des'); [g.b(a,b,z+q*s,1.46*s,1.36*s,.16,'s3desj') for q in(0,.84)]; [g.b(a+u*.64*s,b-.62*s,z,.18,.18,1.*s,'s3desc') for u in(-1,1)]
        c=(['s3ziej','s3zie'],['s3cze','s3dacrj'],['s3zol','s3okno'])[k%3]; [g.b(-.1+(g.R()-.5)*.7,.1+(g.R()-.5)*.6,1.9,.4,.4,.34,g.los(c)) for _ in range(6)]; [g.b(.8+(g.R()-.5)*.7,.1+(g.R()-.5)*.6,.95,.4,.4,.3,g.los(c)) for _ in range(3)]
def wozek(g,x,y,k=0,rot=10):              # wózek na dwóch kołach: siano, dynie albo butle doktora
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,.9,3.2,1.8,.2,'s3desj'); [g.b(0,q*.9,.9,3.2,.16,.8,'s3des') for q in(-1,1)]; g.b(-1.6,0,.9,.16,1.8,.8,'s3des'); [g.b(2.3,q*.6,.8,1.6,.16,.16,'s3desc') for q in(-1,1)]
        for q in(-1,1): 
            for u,w in((1.5,.8),(1.2,1.2),(.8,1.5)): g.b(-.4,q*1.1,.8-w/2,u,.2,w,'s3desc')
            g.b(-.4,q*1.24-(q<0)*0,.66,.34,.1,.34,'zloto')
        if k==0: dysk(g,-.2,0,1.1,2.2,.6,'s3zolm'); dysk(g,-.3,0,1.6,1.5,.5,'s3okno')
        elif k==1: [dysk(g,-1.+i*.8,(i%2)*.5-.25,1.1,.9,.6,'s3dacr') for i in range(4)]; [g.b(-1.+i*.8,(i%2)*.5-.25,1.7,.14,.14,.2,'s3zie') for i in range(4)]
        else: [kolba(g,-1.+i*.62,(i%2)*.7-.35,1.1,.5,AL[i%5]) for i in range(5)]
def drewno(g,x,y,rot=0):                  # stos drewna na opał z siekierką
    g.obj()
    with g.at(x,y,0,rot):
        for r,n in enumerate((5,4,3)):
            for i in range(n): a=-(n-1)*.36+i*.72; g.b(a,0,r*.6,.66,1.8,.56,'s3bel' if (i+r)%2 else 's3belj'); g.b(a,-.92,r*.6+.08,.48,.06,.4,'s3miedj'); g.b(a,-.96,r*.6+.2,.2,.04,.16,'s3des')
        g.b(1.9,-.6,0,.9,.9,.7,'s3bel'); g.b(1.9,-.6,.7,.76,.76,.06,'s3miedj'); g.b(1.9,-.6,.7,.12,.12,1.2,'s3desj'); g.b(2.1,-.6,.76,.5,.14,.44,'s3sta')
def pranie(g,x,y,rot=0):                  # pranie na sznurze
    g.obj()
    with g.at(x,y,0,rot):
        [(g.b(q*2.3,0,0,.22,.22,3.2,'s3bel'),g.b(q*2.3,0,3.1,.7,.18,.18,'s3bel')) for q in(-1,1)]; g.b(0,0,3.,4.6,.08,.08,'s3len')
        for i,(c,w,h) in enumerate((('s3tynkj',.9,1.5),('s3cze',.7,1.),('s3tynkn',1.1,1.3),('s3zol',.5,.7),('s3tynkf',.8,1.4))): a=-1.8+i*.92; g.b(a,0,3.-h,w*.86,.1,h,c); g.b(a,-.06,3.-h*.3,w*.86,.06,.1,'s3tynkc'); [g.b(a+q*w*.3,0,2.94,.1,.16,.2,'s3des') for q in(-1,1)]
def slup(g,x,y,k=0):                      # drogowskaz albo tablica ogłoszeń
    g.obj()
    if k==0: g.b(x,y,0,.7,.7,.3,'s3kamc'); g.b(x,y,.3,.28,.28,3.2,'s3bel'); [(g.b(x+q*.8,y-.1,z,1.5,.14,.5,'s3desj'),g.b(x+q*1.62,y-.1,z+.1,.24,.14,.3,'s3desj'),g.b(x+q*.8,y-.2,z+.2,.9,.05,.1,'tusz')) for q,z in((1,2.7),(-1,2.),(1,1.3))]; kruk(g,x,y,3.5,1.1,20)
    else: [g.b(x+q*1.3,y,0,.26,.26,2.9,'s3bel') for q in(-1,1)]; g.b(x,y,.9,2.8,.2,1.7,'s3des'); g.b(x,y,2.8,3.3,.8,.2,'s3dacr'); g.b(x,y,3.,2.6,.5,.18,'s3dacrj'); [g.b(x+a,y-.14,z,w,.06,h,c) for a,z,w,h,c in((-.8,1.5,.7,.8,'s3tynkj'),(.1,1.2,.8,1.1,'s3tynk'),(.95,1.6,.5,.6,'s3okno'),(-.75,1.05,.5,.36,'s3tynkr'))]; g.b(x+.1,y-.18,1.7,.4,.04,.4,'s3czr')
def kolba(g,x,y,z,k,c):                   # szklana kolba z barwnym płynem
    dysk(g,x,y,z,1.1*k,.3*k,c,'glow'); dysk(g,x,y,z+.3*k,1.3*k,.5*k,c,'glow'); dysk(g,x,y,z+.8*k,1.*k,.24*k,'s3staj'); g.b(x,y,z+1.*k,.44*k,.44*k,.6*k,'s3staj'); g.b(x,y,z+1.6*k,.56*k,.56*k,.16*k,'s3len'); g.b(x-.3*k,y-.62*k,z+.4*k,.2*k,.1*k,.3*k,'s3oknoj','glow'); g.b(x,y,z+1.7*k,.32*k,.32*k,.26*k,'s3des')
def kolbka(g,x,y,k=0,s=1.5):              # wielka kolba na trójnogu nad palnikiem
    g.obj(); [g.b(x+math.cos(a)*.9,y+math.sin(a)*.9,0,.16,.16,1.5,'s3zel') for a in(.9,3.,5.1)]; dysk(g,x,y,1.4,1.9,.16,'s3zelj'); dysk(g,x,y,0,.9,.3,'s3miedc'); g.b(x,y,.3,.4,.4,.5,'s3fio','glow'); g.b(x,y,.7,.2,.2,.4,'s3oknoj','glow'); kolba(g,x,y,1.5,s,AL[k%5]); g.swiatlo(x,y,3.2,AL[k%5])
def alembik(g,x,y,k=0):                   # miedziany alembik ze spiralą i kapiącą butelką
    g.obj(); dysk(g,x,y,0,2.4,.8,'s3kamc'); g.b(x,y-1.16,.1,.9,.1,.5,'s3cze','glow'); dysk(g,x,y,.8,2.2,.4,'s3miedc'); dysk(g,x,y,1.2,2.5,1.,'s3mied'); dysk(g,x,y,2.2,2.,.4,'s3mied'); dysk(g,x,y,2.6,1.2,.5,'s3miedj'); dysk(g,x,y,3.1,1.5,.5,'s3mied'); dysk(g,x,y,3.6,.7,.3,'s3miedj'); [g.b(x-.6+i*.4,y-1.24,1.5,.12,.08,.12,'s3miedj') for i in range(4)]
    for i in range(5): t=i/4; g.b(x+.6+i*.42,y-.1*i,3.4-t*t*.5,.46,.26,.26,'s3miedj')
    for i in range(6): a=i*1.05; g.b(x+2.5+math.cos(a)*.42,y-.4+math.sin(a)*.42,2.6-i*.26,.4,.4,.2,'s3mied' if i%2 else 's3miedj')
    dysk(g,x+2.5,y-.4,.0,1.,.3,'s3desc'); kolba(g,x+2.5,y-.4,.3,.6,AL[k%5]); g.swiatlo(x,y-1.6,2.6,'s3cze')
def kociol(g,x,y,k=0):                    # kocioł: bąble i para nad żarem
    g.obj(); c=AL[(3,4,1)[k%3]]; [g.b(x+math.cos(a)*1.,y+math.sin(a)*1.,0,.3,.3,.8,'s3zel') for a in(.8,2.4,3.9,5.5)]; [g.b(x+math.cos(a)*.6,y+math.sin(a)*.6,0,.7,.24,.24,'s3belc') for a in(0,1.6,3.1,4.7)]; g.b(x,y,.2,.8,.8,.3,'s3cze','glow'); g.b(x,y,.4,.4,.4,.36,'s3okno','glow')
    for z,r in((.7,1.8),(1.,2.4),(1.6,2.5),(2.1,2.2)): dysk(g,x,y,z,r,.5,'s3zel')
    dysk(g,x,y,2.55,2.5,.2,'s3zelj'); dysk(g,x,y,2.7,2.1,.08,c,'glow'); [dysk(g,x+a,y+b,2.76,s,s*.7,c,'glow') for a,b,s in((-.5,.1,.5),(.4,-.3,.4),(.2,.5,.6))]; [dysk(g,x+.3*math.sin(i*2),y,3.5+i*.6,.4+.16*i,.4,c) for i in range(3)]; g.b(x+.7,y+.3,2.6,.14,.14,1.8,'s3desj'); g.swiatlo(x,y,3.8,c)
def regalf(g,x,y,rot=0):                  # regał z kolbami i słojami
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.3,0,3.8,.9,4.2,'s3desc'); [g.b(q*1.9,0,0,.24,1.1,4.3,'s3bel') for q in(-1,1)]; g.b(0,.1,4.2,4.2,1.3,.24,'s3belj')
        for r in range(3):
            z=.3+r*1.3; g.b(0,-.1,z-.1,3.7,.8,.16,'s3desj')
            for i in range(5): c=AL[(i*2+r*3)%5]; a=-1.45+i*.72; h=.4+.16*((i+r)%3); g.b(a,-.24,z+.06,.46,.44,h,c,'glow'); g.b(a,-.24,z+.06+h,.24,.24,.24,'s3staj'); g.b(a,-.24,z+.3+h,.3,.3,.1,'s3des')
        kolba(g,-1.,.1,4.44,.6,'s3nie'); dysk(g,.9,.1,4.44,.8,.6,'s3dzi'); [g.b(.9+q*.2,-.32,4.7,.18,.06,.2,'tusz') for q in(-1,1)]; g.swiatlo(0,-1.4,3.,'s3nie')
def stolik(g,x,y,k=0,rot=0):              # stół alchemika: probówki, księga, moździerz, waga
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(a,b,0,.24,.24,1.2,'s3bel') for a in(-1.5,1.5) for b in(-.6,.6)]; g.b(0,0,1.2,3.6,1.8,.22,'s3des'); g.b(0,-.86,1.24,3.6,.1,.14,'s3desj')
        g.b(-1.,.2,1.42,1.2,.3,.16,'s3bel'); [g.b(-1.4+i*.27,.2,1.5,.18,.18,.6+.1*(i%2),AL[i],'glow') for i in range(4)]; [g.b(.3+q*.36,-.2,1.42,.7,.9,.1,'s3tynkj') for q in(-1,1)]; g.b(.0,-.1,1.52,.4,.06,.03,'s3cze'); g.b(.66,-.3,1.52,.4,.3,.03,'s3nie'); dysk(g,1.3,.3,1.42,.6,.4,'s3kamj'); g.b(1.4,.3,1.7,.14,.14,.5,'s3kam'); kolba(g,1.2,-.5,1.42,.4,AL[k%5]); g.swiatlo(0,-1.,2.6,AL[k%5])
def rury(g,x,y,rot=0):                    # miedziane rury z zaworem i parą
    g.obj()
    with g.at(x,y,0,rot):
        for q,h in((-1.4,2.6),(-.5,3.4),(.5,2.2)): g.b(q,0,0,.6,.6,.3,'s3miedc'); g.b(q,0,.3,.42,.42,h,'s3mied'); [g.b(q,0,z,.6,.6,.16,'s3miedj') for z in(1.,h)]
        g.b(-.95,0,2.7,1.3,.42,.42,'s3mied'); g.b(0,0,2.3,1.3,.42,.42,'s3mied'); g.b(1.2,0,2.2,1.6,.42,.42,'s3mied'); g.b(1.9,0,0,.42,.42,2.5,'s3mied'); g.b(.5,-.36,1.4,.7,.12,.16,'s3cze'); g.b(.5,-.36,1.14,.16,.12,.7,'s3cze'); [dysk(g,-.5+.2*i,0,3.8+i*.5,.5+.24*i,.4,'s3len') for i in range(3)]; dysk(g,1.9,-.1,1.2,.8,.3,'s3okno','glow')
def zabity(g,x,y,W=4.4,ty=0,c='f',nr=0):  # dom na kwarantannie: okna zabite deskami, znak kruka, żadnego światła
    g.obj(); T=('s3tynkc','s3tynkf')[ty%2]; D=4.; a,b,j_=DA[c]
    with g.at(x,y-2.,0,0):
        g.b(0,D/2,0,W,D,2.6,'s3kam'); g.b(0,D/2,0,W+.14,D+.14,.4,'s3kamc'); cegly(g,W,.5,1.9,8); drzwi(g,-.8,0,0,'s3belj'); [g.b(-.8,-.3,.5+i*.7,2.,.12,.26,'s3desj') for i in range(2)]; g.b(-.8,-.38,1.1,.7,.06,.7,'s3tynkj'); g.b(-.8,-.42,1.24,.34,.05,.34,'s3czr'); g.b(-.66,-.42,1.4,.3,.05,.12,'s3czr')
        okienko(g,1.2,.95,1.,1.05,False); [g.b(1.2,-.22,.95+i*.42,1.5,.1,.24,'s3desj' if i%2 else 's3des') for i in range(3)]
        g.b(0,D/2,2.6,W+.4,D+.4,.24,'s3belc'); g.b(0,D/2,2.8,W+.3,D+.3,2.4,T)
        with g.at(0,-.1,0,0): rama(g,W+.3,2.8,2.4,T,3,0,None,(0,0,0,0)); [g.b(q*1.56,-.26,3.5+i*.44,1.4,.1,.24,'s3desj' if i%2 else 's3des') for q in(-1,1) for i in range(3)]
        with g.at(W/2+.12,D/2,0,90): rama(g,D+.3,2.8,2.4,T,3,1,None,(0,0,0,0))
        with g.at(0,-.16,0,0): szczyt(g,W+.3,5.2,2.8,T,c,D+.3,False,1)
        g.b(0,-.5,5.7,1.1,.08,1.3,'s3tynkj'); g.b(0,-.56,6.,.6,.06,.5,'s3czr'); g.b(.3,-.56,6.3,.5,.06,.16,'s3czr'); [kruk(g,q,1.2+q,7.9-abs(q)*.7,1.1,40*q) for q in(-1,.0,1.)]
def barykada(g,x,y,rot=0):                # zasieki ze skrzyżowanych desek i szmat
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1.2,1.2): [g.b(q+(i-2.5)*.24*s,.2*s,i*.36,.3,.24,.42,'s3des' if s>0 else 's3desj') for s in(-1,1) for i in range(6)]
        g.b(0,0,1.,4.,.24,.3,'s3desj'); g.b(0,-.1,1.7,3.4,.2,.26,'s3des'); [g.b(-1.2+i*.6,-.18,.9-.1*(i%2),.34,.08,.6,'s3zol' if i%2 else 's3czr') for i in range(5)]; g.b(.2,-.26,1.6,1.,.08,.6,'s3tynkj'); g.b(.2,-.31,1.74,.6,.05,.1,'s3cze'); g.b(.2,-.31,1.94,.6,.05,.1,'s3cze')
def kadzidlo(g,x,y,h=1.8):                # kosz z dymiącymi ziołami
    g.obj(); [g.b(x+math.cos(a)*.6,y+math.sin(a)*.6,0,.16,.16,h,'s3zel') for a in(.5,2.6,4.7)]; dysk(g,x,y,h-.3,1.5,.3,'s3zel'); [g.b(x+math.cos(a)*.7,y+math.sin(a)*.7,h,.16,.16,.5,'s3zelj') for a in [i*math.pi/4 for i in range(8)]]; dysk(g,x,y,h,1.1,.3,'s3zie'); g.b(x,y,h+.2,.5,.5,.24,'s3zii','glow'); [dysk(g,x+.36*math.sin(i*1.5),y,h+.7+i*.6,.6+.26*i,.5,('s3ziej','s3tynkz','s3len')[min(2,i//2)]) for i in range(5)]; g.swiatlo(x,y,3.6,'s3zii')
def namiocik(g,x,y,k=0):                  # biały namiot doktora
    g.obj(); g.b(x,y,0,4.,3.4,1.9,'s3len'); [g.b(x-1.6+i*.8,y-1.72,0,.36,.08,1.9,'s3tynkc') for i in range(5)]; g.b(x-.1,y-1.74,0,1.3,.1,1.7,'mrok'); g.b(x+.7,y-1.8,0,.5,.12,1.7,'s3tynkj')
    for j in range(5): t=j/5; g.b(x,y,1.9+j*.36,4.4*(1-t*.2),3.8*(1-t),.38,'s3len' if j%2 else 's3tynkc')
    g.b(x,y,3.7,3.6,.3,.16,'s3bel'); g.b(x+1.2,y-1.84,1.,.8,.06,.8,'s3zii'); g.b(x+1.2,y-1.9,1.3,.6,.05,.2,'s3tynkj'); g.b(x+1.2,y-1.9,1.1,.2,.05,.6,'s3tynkj'); kolba(g,x-1.5,y-2.2,0,.6,'s3zii'); latarenka(g,x-1.2,y-1.9,1.5); g.swiatlo(x-1.,y-2.6,3.,'s3zii')
def lozko(g,x,y,rot=0):                   # prycze z kocem i termofor
    g.obj()
    with g.at(x,y,0,rot): [g.b(a,b,0,.22,.22,.7,'s3bel') for a in(-1.5,1.5) for b in(-.6,.6)]; g.b(0,0,.6,3.4,1.5,.24,'s3des'); g.b(0,0,.84,3.2,1.4,.26,'s3tynkj'); g.b(.4,0,1.,2.2,1.5,.24,'s3tynkz'); [g.b(-.3+i*.7,0,1.02,.24,1.52,.24,'s3szal') for i in range(3)]; g.b(-1.2,0,1.08,.7,1.1,.3,'s3tynkj'); g.b(-1.7,0,.6,.2,1.6,1.1,'s3belj'); dysk(g,.9,-.2,1.24,.5,.2,'s3cze')
def ziolarz(g,x,y,rot=0):                 # stojak z suszonymi ziołami i czosnkiem
    g.obj()
    with g.at(x,y,0,rot):
        [g.b(q*1.5,0,0,.22,.22,2.8,'s3bel') for q in(-1,1)]; g.b(0,0,2.7,3.6,.2,.2,'s3belj')
        for i in range(6): a=-1.3+i*.52; c=('s3zie','s3tynkf','s3ziej','s3kwi','s3dzi','s3zie')[i]; g.b(a,0,2.2,.12,.12,.5,'s3len'); g.b(a,-.02,1.5,.4,.36,.5,c); g.b(a,-.02,1.2,.56,.44,.36,c); g.b(a,-.02,2.,.24,.24,.2,'s3zol')
def sloj(g,x,y,k=0):                      # słój z uśmiechniętymi pijawkami
    g.obj(); dysk(g,x,y,0,1.9,.3,'s3desc'); dysk(g,x,y,.3,1.6,1.7,'s3tynkz' if k else 's3szal','glow'); dysk(g,x,y,2.,1.3,.2,'s3staj'); dysk(g,x,y,2.2,1.5,.3,'s3des')
    for i,(a,z) in enumerate(((-.36,.6),(.3,1.1),(-.1,1.5))): g.b(x+a,y-.82,z,.5,.14,.24,'s3fio'); g.b(x+a+.22,y-.84,z+.16,.2,.14,.24,'s3fio'); g.b(x+a+.24,y-.92,z+.26,.07,.05,.08,'s3tynkj')
    g.swiatlo(x,y-.6,2.4,'s3zii')
def strach(g,x,y):                        # strach na katar: maska kruka na kiju
    g.obj(); g.b(x,y,0,.24,.24,3.,'s3bel'); g.b(x,y,1.9,2.6,.24,.24,'s3bel'); g.b(x,y,.7,1.4,.8,1.5,'s3czr'); [g.b(x+a,y-.1,.4,.4,.5,.5,'s3czr') for a in(-.5,0,.5)]; [g.b(x+q*.95,y,1.5,.8,.5,.6,'s3czrj') for q in(-1,1)]; g.b(x,y,2.4,.9,.8,.8,'s3dzi'); [g.b(x,y-.5-i*.24,2.5-i*.08,.34-.06*i,.3,.36-.06*i,'s3dzic') for i in range(3)]; [g.b(x+q*.28,y-.42,2.8,.26,.1,.24,'s3cze') for q in(-1,1)]; g.b(x,y,3.2,1.6,1.4,.16,'s3czr'); g.b(x,y,3.3,.9,.8,.7,'s3czr'); g.b(x,y,3.4,.96,.86,.16,'s3fio')
def pniak(g,x,y):                         # pniak do rąbania, wióry
    g.obj(); dysk(g,x,y,0,2.2,.3,'s3belc'); dysk(g,x,y,.3,1.9,.9,'s3bel'); dysk(g,x,y,1.2,1.7,.1,'s3miedj'); dysk(g,x,y,1.3,1.,.03,'s3des'); dysk(g,x,y,1.32,.5,.02,'s3miedj'); [g.b(x+a,y+b,0,.4,.16,.08,'s3miedj') for a,b in((1.3,-.6),(-1.2,-.8),(.3,-1.4),(1.5,.3))]
# ---------- drobiazgi pod łapy ----------
def kamyki(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.4,y+(g.R()-.5)*1.4,0,.26+g.R()*.2,.22+g.R()*.16,.12,g.los(['s3kam','s3kamj','s3brukj'])) for _ in range(5)]
def kaluza(g,x,y,k=1.,c=None): g.obj(.3); g.b(x,y,0,1.6*k,.8*k,.03,c or 's3wodaj'); g.b(x+.2*k,y,0,.9*k,1.2*k,.025,c or 's3wodaj'); g.b(x-.3*k,y+.1*k,.03,.4*k,.14*k,.02,'s3staj')
def kepa(g,x,y): g.obj(.3); [g.b(x+a+(g.R()-.5)*.1,y+b,0,.14,.14,.24+g.R()*.26,g.los(['s3zie','s3ziej','s3ziec'])) for a,b in((-.3,0),(-.1,.16),(.1,-.1),(.3,.1))]
def lisc(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.6,y+(g.R()-.5)*1.6,0,.24,.18,.05,g.los(['s3dacr','s3dacrj','s3zolm'])) for _ in range(5)]
def doniczka(g,x,y): g.obj(.4); dysk(g,x,y,0,.6,.4,'s3miedc'); dysk(g,x,y,.4,.7,.14,'s3mied'); dysk(g,x,y,.5,.7,.3,'s3zie'); [g.b(x+a,y+b,.76,.24,.24,.2,g.los(['s3kwi','s3zol','s3tynkj'])) for a,b in((-.2,0),(.2,.1),(0,-.2))]
def papier(g,x,y): g.obj(.3); g.b(x,y,0,.7,.5,.04,'s3tynkj'); g.b(x,y,.04,.4,.06,.02,'s3czr'); g.b(x+.6,y+.4,0,.5,.4,.04,'s3tynk')
def siano(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.3,y+(g.R()-.5)*1.3,0,.5,.1,.06,g.los(['s3zolm','s3okno'])) for _ in range(6)]
def butelka(g,x,y,k=0): g.obj(.3); g.b(x,y,0,.36,.36,.36,AL[k%5],'glow'); g.b(x,y,.36,.18,.18,.24,'s3staj'); g.b(x,y,.58,.24,.24,.1,'s3des')
def butelki(g,x,y): g.obj(.3); [(g.b(x+a,y+b,0,.34,.34,.3+.1*i,AL[(i*2)%5],'glow'),g.b(x+a,y+b,.3+.1*i,.16,.16,.2,'s3staj')) for i,(a,b) in enumerate(((-.3,0),(.2,.24),(.3,-.24)))]
def kreda(g,x,y): g.obj(.3); [g.b(x+math.cos(a)*.7,y+math.sin(a)*.7,0,.3,.12,.02,'s3tynkj') for a in [i*math.pi/5 for i in range(10)]]; g.b(x,y,0,.7,.1,.02,'s3tynkj'); g.b(x,y,0,.1,.7,.02,'s3tynkj')
def ziele(g,x,y): g.obj(.3); [(g.b(x+a,y+b,0,.1,.1,.4,'s3ziec'),g.b(x+a,y+b,.34,.26,.26,.22,c)) for a,b,c in((-.3,0,'s3tynkf'),(.1,.2,'s3ziej'),(.26,-.16,'s3tynkf'))]
def piorka(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.3,y+(g.R()-.5)*1.1,0,.5,.14,.05,'s3czr') for _ in range(3)]
def wejscie(g,x,y): bramam(g,x,y)
BIOM=dict(wejscie=wejscie)
#      wszystkie farby ziemi | te na ścieżkach | spoiny | trawka | światło | woda
ZIE=('s3bruk s3brukj s3brukc s3brukf s3plyt s3plytj s3blo s3bloc s3bloj s3ala s3czem s3niem s3zolm s3kam s3des s3desc s3zie','s3bruk s3brukj s3brukc s3brukf s3plyt s3plytj s3blo s3bloc s3bloj s3ala s3czem s3niem s3zolm s3kam s3des s3desc s3zie','s3brukc','s3ziec',['s3okno','s3zii','s3nie','s3cze','s3zol','s3fio'],'s3woda s3wodaj')
def ile(f,n): return [f]*n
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
    rz('drzewo',*P(dom,(4.4,2,0,'f',0,'ser'),(4.,2,1,'t',1),(4.6,1,2,'r',2,'klucz'),(4.2,2,3,'f',3,'but'),(4.2,1,0,'r',5,'precel')),*P(dlugi,(6.6,1,0,'r',0),(6.,1,2,'f',1)),*P(baszta,(7.,'t')))
    rz('niski',*P(murek,(0,0),(90,1),(0,1),(90,0)),*P(skrzynki,(0,),(1,-14)),*P(drewno,(0,)),lambda g,x,y:(beczka(g,x-1.,y),beczka(g,x+.6,y+.5,1.,'s3cze'),beczka(g,x+.3,y-1.,.8)))
    rz('dom',*P(dom,(4.4,2,1,'t',7,'ryba'))); rz('ratusz',ratusz); rz('fontanna',fontanna); rz('studnia',studnia); rz('latarnia',*P(latarnia,(3.2,),(3.6,))); rz('kram',*P(kram,(0,),(1,),(2,),(3,),(4,))); rz('beczka',*P(beczka,(1.,),(1.,'s3cze'),(1.,'s3wodaj'))); rz('skrzynki',*P(skrzynki,(0,),(1,-14),(2,30)))
    rz('wozek',*P(wozek,(0,),(1,-20),(2,14))); rz('drewno',*P(drewno,(0,))); rz('pranie',*P(pranie,(0,))); rz('slup',*P(slup,(0,),(1,))); rz('pniak',pniak); rz('baszta',*P(baszta,(6.4,'r'),))
    rz('kolbka',*P(kolbka,(0,),(1,),(2,),(3,))); rz('alembik',*P(alembik,(0,),(3,))); rz('kociol',*P(kociol,(0,),(1,),(2,))); rz('regalf',*P(regalf,(0,),(90,))); rz('stolik',*P(stolik,(0,),(3,12))); rz('rury',*P(rury,(0,),(90,)))
    rz('zabity',*P(zabity,(4.4,0,'f',0),(4.6,1,'t',1))); rz('barykada',*P(barykada,(0,),(90,))); rz('kadzidlo',kadzidlo); rz('namiocik',namiocik); rz('lozko',*P(lozko,(0,),(90,))); rz('ziolarz',*P(ziolarz,(0,),(90,))); rz('sloj',*P(sloj,(0,),(1,))); rz('strach',strach)
    rz('kamyki',*ile(kamyki,3)); rz('kaluza',*P(kaluza,(1.,),(.7,))); rz('kepa',*ile(kepa,3)); rz('lisc',*ile(lisc,3)); rz('doniczka',*ile(doniczka,2)); rz('papier',papier); rz('siano',*ile(siano,2)); rz('butelka',*P(butelka,(0,),(1,),(2,),(3,))); rz('butelki',butelki); rz('kreda',kreda); rz('ziele',ziele); rz('piorka',*ile(piorka,2)); rz('barwna',*P(kaluza,(.8,'s3zii'),(.8,'s3cze'),(.7,'s3nie'),(.9,'s3fio')))
    rz('sitowie',kepa); rz('lilia',lambda g,x,y:(g.obj(.3),g.b(x,y,0,.8,.6,.06,'s3ziej'),g.b(x+.1,y,.06,.3,.3,.14,'s3kwi')),dz=.45)
