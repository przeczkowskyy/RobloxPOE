# Średniowiecze 5: CASTLE GRIMHOLD. Zamek od środka: sale z szachownicą i dywanami, kuchnia, piwnice, skarbiec, dziedzińce z żywopłotami, sala tronowa. Ściany układają się z klocków 2 na 2 („kuku” wysokie, „zboze” niskie bliżej kamery).
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sin,cos,pi=math.sin,math.cos,math.pi
def okr(g,x,y,z,w,h,c,kind='plain'): g.b(x,y,z,w,w*.52,h-.02,c,kind); g.b(x,y,z,w*.52,w,h-.01,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def tarcza(g,x,y,z,r,gr,c,kind='plain'):
    for a,b in((2,1),(1,2),(1.6,1.6)): g.b(x,y,z-b*r/2,a*r,gr,b*r,c,kind)
def plomyk(g,x,y,z,k=1.): g.b(x,y,z,.2*k,.2*k,.3*k,'s5ogi','glow'); g.b(x,y,z+.1*k,.12*k,.12*k,.36*k,'s5ogj','glow')
def ogien(g,x,y,z,k=1.): g.b(x,y,z,.8*k,.5*k,.4*k,'s5ogi','glow'); g.b(x-.1*k,y-.04,z+.1,.5*k,.4*k,.8*k,'s5ogj','glow'); g.b(x+.22*k,y,z+.1,.24*k,.3*k,.6*k,'s5ogi','glow')
def cegly(g,w,d,z,h,s=0,c=('s5mur','s5murj','s5murc','s5murg')): # ściana z ciosów
    g.b(0,0,z,w,d,h,c[0]); n=max(1,int(h/.62)); q=h/n
    for j in range(n):
        for i in range(int(w/1.)):
            if (i*3+j*5+s)%3: g.b(-w/2+.55+i*1.+(.24 if j%2 else -.04),-d/2-.03,z+.06+j*q,.82,.07,q-.13,(c[1],c[2],c[0])[(i+j*2+s)%3])
        for i in range(int(d/1.)):
            if (i*5+j*3+s)%3: g.b(w/2+.03,-d/2+.55+i*1.+(.24 if j%2 else -.04),z+.06+j*q,.07,.82,q-.13,(c[2],c[3],c[2])[(i*2+j+s)%3])
def herb(g,x,y,z,k=1.): g.b(x,y,z,.9*k,.1,1.*k,'s5zlo'); g.b(x,y-.03,z+.08*k,.72*k,.1,.84*k,'s5dyw'); g.b(x,y-.06,z+.3*k,.4*k,.1,.34*k,'s5zloj'); [g.b(x+q*.14*k,y-.06,z+.6*k,.12*k,.1,.16*k,'s5zloj') for q in(-1,1)]
def chorag(g,x,y,z,w=1.1,h=2.2,c='s5dyw',cc='s5dywc'):  # wisząca chorągiew z koroną, ścięta w ząb
    g.b(x,y,z+h,w+.3,.12,.12,'s5zlo'); g.b(x,y,z+.35,w,.08,h-.35,c); [g.b(x+q*w*.32,y,z,w*.34,.08,.4,c) for q in(-1,1)]; g.b(x,y-.03,z+.35,w*.7,.07,.08,cc); g.b(x,y-.05,z+h*.45,w*.5,.06,.2,'s5zlo'); [g.b(x+q*w*.19,y-.05,z+h*.45+.2,.13,.06,.22,'s5zlo') for q in(-1,0,1)]
def korona(g,x,y,z,k=1.): okr(g,x,y,z,1.*k,.36*k,'s5zlo'); [g.b(x+cos(i*1.257)*.42*k,y+sin(i*1.257)*.42*k,z+.34*k,.2*k,.2*k,.34*k,'s5zloj') for i in range(5)]; g.b(x,y-.52*k,z+.1*k,.18*k,.06,.18*k,'s5ogi')

# ---------- ściany 2 na 2 ----------
def sciana(g,x,y,v=0,h=2.8):
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,2.02,2.02,0,h-.3,v); g.b(0,0,0,2.1,2.1,.26,'s5murc'); g.b(0,0,h-.36,2.12,2.12,.2,'s5murj'); g.b(0,0,h-.18,2.02,2.02,.18,'s5murc')
        if v%2: g.b(-.5,.5,h,.9,.9,.03,'s5mur'); g.b(.5,-.5,h,.9,.9,.03,'s5mur')
        if v in(1,5): [g.b(a,b,h,.62,.62,.42,'s5mur') for a,b in((-.62,-.62),(.62,.62))]; [g.b(a,b,h+.42,.66,.66,.1,'s5murj') for a,b in((-.62,-.62),(.62,.62))]
        if v==2: g.b(0,-1.06,.9,.34,.08,1.1,'s5cie'); g.b(0,-1.08,.78,.6,.1,.12,'s5murj'); g.b(1.06,0,.9,.08,.34,1.1,'s5cie')
        if v==3: chorag(g,0,-1.1,.36,.95,1.9)
        if v==4: g.b(0,-1.12,1.,.2,.24,.5,'s5drec'); g.b(0,-1.22,1.44,.36,.3,.16,'s5zelc'); plomyk(g,0,-1.22,1.6,1.5); g.swiatlo(0,-1.8,3.4,'s5ogj')
        if v==6: g.b(0,-1.05,.8,.9,.08,1.2,'s5drec'); g.b(0,-1.08,.88,.7,.08,1.04,'s5okn','glow'); g.b(0,-1.12,.88,.08,.08,1.04,'s5drec'); g.b(0,-1.12,1.34,.7,.08,.08,'s5drec'); g.b(0,-1.12,.7,1.1,.2,.12,'s5murj'); g.swiatlo(0,-1.9,2.6,'s5okn')
        if v==7: chorag(g,0,-1.1,.36,.95,1.9,'s5dac','s5dacc')
def murek(g,x,y,v=0,h=1.36):
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,2.02,2.02,0,h-.24,v+3); g.b(0,0,0,2.08,2.08,.2,'s5murc'); g.b(0,0,h-.28,2.1,2.1,.16,'s5murj'); g.b(0,0,h-.14,2.02,2.02,.14,'s5murc')
        if v==1: [g.b(a,b,h,.6,.6,.24,'s5mur') for a in(-.64,.64) for b in(-.64,.64)]
        if v==2: g.b(.3,.3,h,.7,.6,.05,'s5mur'); g.b(-.5,-.4,h,.7,.6,.05,'s5mur')
        if v==3: g.b(0,-1.08,.3,.8,.12,.7,'s5dyw'); g.b(0,-1.11,.5,.36,.1,.3,'s5zlo')
        if v==4: okr(g,-.4,.3,h,.36,.2,'s5zloc'); g.b(-.4,.3,h+.2,.14,.14,.24,'s5swi'); plomyk(g,-.4,.3,h+.42,.6)

# ---------- wieże i dachy (na dziedzińcach i wokół zamku) ----------
def baszta(g,x,y,h=8.,v=0):               # okrągła wieża ze spiczastym dachem
    g.obj(); r=3.; okr(g,x,y,0,r+.4,.4,'s5murc'); okr(g,x,y,.4,r,h-3.4,'s5mur')
    for j in range(int((h-3.4)/.8)):
        for i in range(3): 
            if (i+j*2+v)%3: g.b(x-.7+i*.7,y-r/2-.02,.5+j*.8,.5,.08,.5,('s5murj','s5murc')[(i+j)%2])
        if j%2: g.b(x+r/2+.02,y-.2,.5+j*.8,.08,.5,.5,'s5murc')
    z=h-3.; okr(g,x,y,z-.2,r+.5,.5,'s5murj'); [g.b(x+cos(i*pi/4)*1.6,y+sin(i*pi/4)*1.6,z+.3,.6,.6,.4,'s5mur') for i in range(8)]
    for i in range(5): okr(g,x,y,z+.3+i*.56,r+.3-i*.66,.58,('s5dac','s5dacc')[i%2])
    g.b(x,y,z+3.,.14,.14,.7,'s5zlo'); g.b(x+.4,y,z+3.3,.8,.08,.36,'s5dyw')
    g.b(x,y-r/2-.06,h*.36,.5,.1,.9,'s5okn','glow'); g.b(x,y-r/2-.08,h*.36-.14,.8,.16,.14,'s5murj')
def donzon(g,x,y,h=7.,v=0):               # kwadratowa wieża z blankami i chorągwią
    g.obj()
    with g.at(x,y,0,0):
        g.b(0,0,0,3.5,3.5,.36,'s5murc'); cegly(g,3.1,3.1,.36,h-1.5,v); z=h-1.14; g.b(0,0,z,3.6,3.6,.34,'s5murj'); g.b(0,0,z+.3,3.1,3.1,.08,'s5murc')
        [g.b(a,b,z+.3,.64,.64,.6,'s5mur') for a in(-1.46,0,1.46) for b in(-1.46,0,1.46) if a or b]; [g.b(a,b,z+.9,.68,.68,.1,'s5murj') for a in(-1.46,0,1.46) for b in(-1.46,0,1.46) if a or b]
        if v%2: chorag(g,0,-1.62,h*.3,1.3,2.6,'s5dyw' if v==1 else 's5fio','s5dywc')
        else: g.b(0,-1.6,h*.4,.7,.1,1.2,'s5okn','glow'); g.b(0,-1.64,h*.4,.08,.1,1.2,'s5drec'); g.b(0,-1.66,h*.4-.16,1.1,.2,.16,'s5murj')
        g.b(1.6,0,h*.42,.1,.5,1.1,'s5cie')
def dach(g,x,y,v=0):                      # dwuspadowy dach skrzydła zamku, komin z dymem albo gołębie
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,3.6,2.8,0,2.2,v)
        for i in range(5): g.b(0,0,2.2+i*.42,4.1-i*.1,3.3-i*.62,.44,('s5dac','s5dacc')[i%2] if v<2 else ('s5dyw','s5dywc')[i%2])
        g.b(0,0,4.26,3.7,.3,.14,'s5zloc'); g.b(-.8,-1.44,.6,.6,.08,.9,'s5okn','glow'); g.b(.8,-1.44,.6,.6,.08,.9,'s5cie')
        if v%2==0: g.b(1.1,.4,3.,.8,.8,2.2,'s5mur'); g.b(1.1,.4,5.2,1.,1.,.2,'s5murj'); g.b(1.1,.4,5.5,.6,.6,.4,'s5kap'); g.b(1.3,.5,6.,.5,.5,.36,'s5swi')
        else: [(g.b(-1.+i*.7,0,4.4,.26,.4,.3,'s5kap'),g.b(-1.+i*.7,-.2,4.6,.2,.2,.2,'s5zelj')) for i in range(3)]
def drzewko(g,x,y,h=5.4,v=0):             # przystrzyżone drzewo: kule jedna nad drugą, korona z chłopca do bicia
    g.obj(); g.b(x,y,0,.5,.5,h*.4,'s5drec'); okr(g,x,y,0,1.8,.36,'s5murc'); z=h*.26
    for i,(r,k) in enumerate(((2.9,1.5),(2.2,1.2),(1.4,.9))): 
        zz=z+i*h*.24; okr(g,x,y,zz,r*.8,.34,'s5trac'); okr(g,x,y,zz+.3,r,k*.6,'s5tra'); okr(g,x,y,zz+.3+k*.6,r*.7,.32,'s5traj'); [g.b(x+cos(j*1.6+i)*r*.42,y+sin(j*1.6+i)*r*.42,zz+.4,.4,.4,.4,('s5trac','s5traj')[j%2]) for j in range(4)]
    if v: korona(g,x,y,z+h*.62,.9)
def zywoplot(g,x,y,v=0):                  # kwadratowy żywopłot
    g.obj(); g.b(x,y,0,1.9,1.9,1.1+v*.3,'s5tra'); g.b(x,y,1.1+v*.3,1.8,1.8,.16,'s5traj'); g.b(x,y,0,2.,2.,.2,'s5trac')
    for i in range(7): g.b(x+(g.R()-.5)*1.6,y-.98,.2+g.R()*.7,.3,.1,.26,g.los(['s5trac','s5traj'])); g.b(x+.98,y+(g.R()-.5)*1.6,.2+g.R()*.7,.1,.3,.26,'s5trac')
    if v==1: [g.b(x-.6+i*.6,y-.99,.5+i%2*.4,.24,.12,.24,('s5roz','s5dyw','s5swi')[i]) for i in range(3)]; [g.b(x-.5+i*.8,y+.3-i*.7,1.5,.26,.26,.16,('s5roz','s5dyw')[i]) for i in range(2)]
def kot(g,x,y):                           # krzew przystrzyżony w siedzącego kota; nożyce zostały w uchu
    g.obj(); okr(g,x,y,0,2.3,.4,'s5murc'); g.b(x,y+.2,.4,1.5,1.7,1.4,'s5tra'); g.b(x,y-.4,.4,1.2,.7,1.1,'s5traj'); g.b(x+.9,y+.8,.4,.5,.5,1.8,'s5trac'); g.b(x,y-.2,1.8,1.6,1.4,1.2,'s5tra'); [g.b(x+q*.55,y-.1,3.,.44,.44,.5,'s5traj') for q in(-1,1)]; [g.b(x+q*.36,y-.92,2.3,.24,.06,.3,'s5cie') for q in(-1,1)]; g.b(x,y-.95,2.1,.24,.08,.16,'s5roz'); g.b(x+.55,y-.1,3.5,.1,.1,.7,'s5zelj'); g.b(x+.7,y-.1,3.6,.1,.1,.6,'s5zelj'); g.b(x+.6,y-.1,3.44,.4,.14,.14,'s5dyw')

# ---------- duże rzeczy za salą ----------
def kominek(g,x,y,v=0):                   # kominek wielki jak brama, nad nim portret króla w złotej ramie
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,7.,2.4,0,5.4,1); g.b(0,0,5.4,7.4,2.8,.3,'s5murj'); [g.b(-3.2+i*1.6,-.9,5.7,.8,.8,.6,'s5mur') for i in range(5)]
        g.b(0,-1.3,0,4.4,.6,2.6,'s5murc'); g.b(0,-1.56,0,3.2,.3,2.1,'s5cie'); g.b(0,-1.5,2.6,5.,.9,.3,'s5drej'); [g.b(q*1.9,-1.62,0,.6,.3,2.6,'s5murj') for q in(-1,1)]; g.b(0,-1.7,0,2.6,.5,.3,'s5drec'); [g.b(-.7+i*.7,-1.76,.24,.26,.7,.26,'s5dre') for i in range(3)]; ogien(g,0,-1.76,.36,1.7)
        if v==0: g.b(0,-1.26,3.05,2.3,.16,2.2,'s5zlo'); g.b(0,-1.32,3.2,1.94,.14,1.9,'s5dacc'); g.b(0,-1.38,3.2,1.3,.12,.8,'s5dyw'); g.b(0,-1.4,3.8,.9,.12,.24,'s5swi'); g.b(0,-1.4,3.95,.86,.12,.7,'s5mysc'); [g.b(q*.2,-1.46,4.24,.2,.08,.2,'papier') for q in(-1,1)]; [g.b(q*.18,-1.5,4.26,.08,.06,.14,'tusz') for q in(-1,1)]; g.b(.05,-1.42,4.62,.8,.12,.2,'s5zloj'); [g.b(.05+q*.28,-1.42,4.8,.16,.12,.2,'s5zloj') for q in(-1,0,1)]
        else: tarcza(g,0,-1.3,4.1,.9,.16,'s5zelj'); herb(g,0,-1.42,3.6,1.); [g.b(q*1.,-1.34,3.2,.14,.12,1.9,'s5zelj') for q in(-1,1)]
        [chorag(g,q*2.7,-1.3,2.,1.2,2.8) for q in(-1,1)]; [okr(g,q*1.7,-1.62,2.9,.3,.2,'s5zloc') or g.b(q*1.7,-1.62,3.1,.14,.14,.3,'s5swi') or plomyk(g,q*1.7,-1.62,3.4,.7) for q in(-1,1)]
        g.swiatlo(0,-3.,7.,'s5ogj')
def okna(g,x,y):                          # ściana z trzema wysokimi oknami, za nimi księżycowa noc
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,7.4,2.,0,5.2,4); g.b(0,0,5.2,7.8,2.4,.3,'s5murj'); [g.b(-3.4+i*1.7,-.8,5.5,.8,.7,.6,'s5mur') for i in range(5)]
        for i in(-1,0,1):
            u=i*2.3; g.b(u,-1.04,1.2,1.5,.1,3.1,'s5murj'); g.b(u,-1.08,1.34,1.2,.1,2.5,'s5noc','glow'); g.b(u,-1.08,3.84,.8,.1,.34,'s5noc','glow'); g.b(u,-1.12,1.34,.1,.1,2.8,'s5zelc'); g.b(u,-1.12,2.4,1.2,.1,.1,'s5zelc'); g.b(u,-1.2,1.06,1.7,.3,.16,'s5mar')
            for q in(-1,1): g.b(u+q*.84,-1.16,.7,.36,.16,3.5,'s5dyw' if q<0 else 's5dywc')
            g.b(u,-1.2,4.24,2.3,.2,.3,'s5zlo'); g.swiatlo(u+.4,-3.2,2.6,'s5noc')
        g.b(0,-1.14,3.2,.5,.08,.5,'s5swi','glow')
def schody(g,x,y):                        # schody z dywanem do drzwi na wyższe piętro
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,7.,2.,0,5.4,2); g.b(0,0,5.4,7.4,2.4,.3,'s5murj'); [g.b(-3.2+i*1.6,-.8,5.7,.8,.7,.6,'s5mur') for i in range(5)]
        for i in range(6): g.b(0,-1.4-i*.5,0,4.4,.52,2.2-i*.36,'s5mar'); g.b(0,-1.4-i*.5,2.2-i*.36,2.,.54,.06,'s5dyw'); [g.b(q*1.06,-1.4-i*.5,2.2-i*.36,.16,.54,.07,'s5zlo') for q in(-1,1)]
        g.b(0,-1.04,2.2,2.2,.12,2.7,'s5zloc'); g.b(0,-1.1,2.2,1.8,.12,2.4,'s5dre'); g.b(0,-1.14,2.2,.08,.12,2.4,'s5drec'); [g.b(q*.3,-1.2,3.3,.16,.12,.3,'s5zloj') for q in(-1,1)]
        for q in(-1,1): 
            for i in range(3): g.b(q*2.34,-1.6-i*1.1,0,.44,.44,3.2-i*.8,'s5murj'); okr(g,q*2.34,-1.6-i*1.1,3.2-i*.8,.6,.2,'s5zlo')
            chorag(g,q*2.6,-1.1,2.6,1.1,2.2)
def piec(g,x,y):                          # kuchnia: piec z trzema garnkami, z pieca wygląda ciasto
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,7.,2.4,0,4.,5); g.b(0,0,4.,7.4,2.8,.26,'s5murj'); g.b(.2,-.2,4.2,3.2,2.2,1.4,'s5mur'); g.b(.2,-.2,5.6,2.4,1.7,.5,'s5murc'); g.b(.2,-.2,6.1,1.6,1.3,.5,'s5mur')
        g.b(0,-1.7,0,6.6,1.6,1.3,'s5dywc'); [g.b(-2.7+i*1.08,-2.52,.1+j*.42,.9,.08,.32,('s5dyw','s5dywc','s5dywj')[(i+j)%3]) for i in range(6) for j in range(3)]; g.b(0,-1.7,1.3,6.9,1.8,.2,'s5zelc')
        for i,(c,cc) in enumerate((('s5zloc','s5ziej'),('s5zel','s5swi'),('s5dyw','s5chl'))): u=-2.2+i*2.2; okr(g,u,-1.7,1.5,1.3,.9,c); okr(g,u,-1.7,2.36,1.1,.1,cc); g.b(u+.8,-1.7,2.,.6,.2,.16,c); g.b(u,-1.6,2.7,.4,.4,.4,'s5kap'); g.b(u+.2,-1.6,3.2,.3,.3,.3,'s5swi')
        g.b(-1.4,-2.56,.16,1.7,.1,.9,'s5cie'); ogien(g,-1.4,-2.6,.16,.9); g.b(1.5,-2.56,.16,1.5,.1,.9,'s5cie'); okr(g,1.5,-2.7,.2,.9,.4,'s5chl'); g.b(1.5,-2.7,.6,.4,.4,.16,'s5roz')
        g.b(0,-1.3,3.4,6.4,.14,.14,'s5drec')
        for i in range(6): u=-2.7+i*1.08; g.b(u,-1.36,2.9 if i%2 else 2.7,.1,.1,.5 if i%2 else .7,'s5zelj'); (tarcza(g,u,-1.4,2.7,.34,.1,('s5zlo','s5zel')[i//2%2]) if i%2 else g.b(u,-1.4,2.1,.24,.16,.7,('s5szy','s5chlc','s5swi')[i//2]))
        g.swiatlo(-1.4,-3.8,5.,'s5ogj')
def wrota(g,x,y):                         # drzwi skarbca: okrągłe jak w banku, uchylone; z szpary sypie się złoto
    g.obj()
    with g.at(x,y,0,0):
        cegly(g,7.,2.4,0,5.4,3); g.b(0,0,5.4,7.4,2.8,.3,'s5murj'); [g.b(-3.2+i*1.6,-.9,5.7,.8,.8,.6,'s5mur') for i in range(5)]; tarcza(g,0,-1.24,2.6,2.3,.2,'s5zelc'); tarcza(g,0,-1.34,2.6,1.9,.2,'s5zlo','glow')
        with g.at(-.5,-1.6,0,-16): tarcza(g,0,0,2.6,1.95,.4,'s5zel'); tarcza(g,0,-.24,2.6,1.5,.12,'s5zelj'); tarcza(g,0,-.32,2.6,.5,.2,'s5zlo'); [g.b(cos(i*1.05)*.8,-.36,2.5+sin(i*1.05)*.8,.24,.14,.24,'s5zlo') for i in range(6)]; [g.b(cos(i*.785+.4)*1.7,-.26,2.5+sin(i*.785+.4)*1.7,.22,.14,.22,'s5zelc') for i in range(8)]
        for i in range(14): g.b(1.+(i*7%10)*.22,-1.7-(i*3%5)*.3,(i%3)*.14,.4,.36,.12,('s5zlo','s5zloj','s5zloc')[i%3])
        [chorag(g,q*2.9,-1.3,2.6,1.,2.4,'s5zloc','s5dyw') for q in(-1,1)]; g.swiatlo(1.4,-3.,4.4,'s5zloj')
def scena(g,x,y):                         # scena błazna: kurtyna, deski, wielka maska
    g.obj()
    with g.at(x,y,0,0):
        g.b(0,0,0,7.6,3.,1.,'s5drec'); g.b(0,0,1.,7.8,3.2,.18,'s5drej'); [g.b(-3.4+i*.98,-1.54,.06,.8,.08,.84,('s5fio','s5zie')[i%2]) for i in range(8)]
        [g.b(q*3.5,.9,1.1,.4,.4,4.6,'s5drec') for q in(-1,1)]; g.b(0,.9,1.1,7.,.3,4.4,'s5fioc'); [g.b(-3.1+i*.62,.7,1.1,.4,.2,4.4,('s5fio','s5fioc')[i%2]) for i in range(11)]; g.b(0,.6,5.2,7.6,.6,.7,'s5dyw'); [g.b(-3.3+i*1.1,.3,4.9,.9,.12,.5,('s5zlo','s5dyw')[i%2]) for i in range(7)]
        tarcza(g,0,.2,6.3,1.,.3,'s5swi'); [g.b(q*.4,.02,6.4,.3,.1,.4,'tusz') for q in(-1,1)]; g.b(0,.02,5.8,.9,.1,.16,'tusz'); [g.b(q*.5,.02,5.92,.16,.1,.16,'tusz') for q in(-1,1)]; [(g.b(q*.9,.2,6.9,.8,.3,.7,('s5zie','s5fio')[q>0]),g.b(q*1.4,.2,6.8,.34,.34,.34,'s5zlo')) for q in(-1,1)]
        [okr(g,-3.+i*1.5,-1.4,1.18,.4,.24,'s5zlo') or plomyk(g,-3.+i*1.5,-1.4,1.4,.8) for i in range(5)]; g.swiatlo(0,-2.6,6.,'s5ogj')
def tron(g,x,y):                          # podwyższenie pod tron: stopnie, baldachim, złote kotary. Samego tronu nie ma: chodzi po sali
    g.obj()
    for i in range(3): g.b(x,y-.4-i*.5,0,9.4-i*-.7,5.6,1.2-i*.4,'s5mar'); g.b(x,y-.4-i*.5,1.2-i*.4,3.,5.62,.05,'s5dyw')
    g.b(x,y+2.6,0,10.4,1.4,7.2,'s5mur'); g.b(x,y+2.6,7.2,10.8,1.8,.3,'s5murj'); [g.b(x-4.8+i*1.6,y+2.2,7.5,.9,.8,.7,'s5mur') for i in range(7)]
    g.b(x,y+1.84,1.2,7.,.14,5.4,'s5dywc'); [g.b(x-3.2+i*.8,y+1.74,1.2,.5,.14,5.4,'s5dyw') for i in range(9)]; [g.b(x+q*3.9,y+1.5,1.2,.5,.5,5.6,'s5zlo') for q in(-1,1)]; [okr(g,x+q*3.9,y+1.5,6.8,.8,.5,'s5zloj') for q in(-1,1)]
    g.b(x,y+1.,5.8,7.6,1.8,.4,'s5dyw'); [g.b(x-3.4+i*.85,y+.06,5.2+(i%2)*.16,.8,.1,.7,('s5zlo','s5dywj')[i%2]) for i in range(9)]; korona(g,x,y+.9,6.2,2.2); herb(g,x,y+1.6,3.2,1.9)
    for q in(-1,1): [g.b(x+q*(2.4+i*.4),y+1.4,1.2,.44,.4,4.2-i*1.,'s5dywj' if i%2 else 's5dyw') for i in range(3)]; swiecznik(g,x+q*4.9,y-1.4)
    g.b(x,y+.6,1.24,2.6,2.2,.05,'s5dywc'); [g.b(x+a,y+b,1.26,.5,.5,.05,'s5cie') for a in(-.9,.9) for b in(-.1,1.3)]; g.b(x+1.6,y-.6,1.24,.8,.6,.06,'papier'); g.swiatlo(x,y-3,9.,'s5zloj')
def fontanna(g,x,y):                      # fontanna: król pluje wodą
    g.obj(); okr(g,x,y,0,4.8,.7,'s5murj'); okr(g,x,y,.62,4.1,.12,'s5noc'); okr(g,x,y,.6,1.6,1.1,'s5mur'); okr(g,x,y,1.7,2.4,.3,'s5murj'); okr(g,x,y,1.96,1.9,.08,'s5noc'); g.b(x,y,2.,.9,.8,1.,'s5mar'); g.b(x,y-.1,3.,1.,.9,.86,'s5mar'); [g.b(x+q*.36,y,3.8,.26,.26,.3,'s5mar') for q in(-1,1)]; [g.b(x+q*.22,y-.56,3.4,.16,.06,.18,'s5cie') for q in(-1,1)]; korona(g,x,y,3.9,.9)
    [g.b(x,y-.7-i*.22,3.1-i*i*.12,.16,.26,.16,'s5noc') for i in range(4)]; [g.b(x+cos(i*1.05)*1.2,y+sin(i*1.05)*1.2,1.1+i%2*.3,.12,.12,.8,'s5noc') for i in range(6)]

# ---------- rzeczy przy ścianach ----------
def swiecznik(g,x,y,k=1.):
    g.obj(); okr(g,x,y,0,1.1*k,.16,'s5zloc'); g.b(x,y,.16,.2*k,.2*k,2.1*k,'s5zlo'); okr(g,x,y,1.1*k,.36*k,.2,'s5zloj'); g.b(x,y,2.1*k,1.5*k,.16,.14,'s5zlo'); g.b(x,y,2.1*k,.16,1.5*k,.14,'s5zlo')
    for a,b in((-.68,0),(.68,0),(0,-.68),(0,.68),(0,0)): z=2.24*k+(.2 if a==b else 0); okr(g,x+a*k,y+b*k,z,.3*k,.1,'s5zloj'); g.b(x+a*k,y+b*k,z+.1,.16*k,.16*k,.36*k,'s5swi'); plomyk(g,x+a*k,y+b*k,z+.44*k,.8*k)
    g.swiatlo(x,y,4.6,'s5ogj')
def kolumna(g,x,y,v=0):
    g.obj(); g.b(x,y,0,1.7,1.7,.3,'s5marc'); okr(g,x,y,.3,1.3,.24,'s5mar'); okr(g,x,y,.5,1.,3.7,'s5mar'); [g.b(x+(i-1)*.3,y-.52,.6,.1,.06,3.5,'s5marc') for i in range(3)]; okr(g,x,y,4.1,1.3,.24,'s5zlo'); g.b(x,y,4.3,1.7,1.7,.3,'s5marc')
    if v: chorag(g,x,y-.72,1.5,.95,2.3,('s5dyw','s5dac','s5fio')[v%3],'s5dywc')
def zbroja(g,x,y,v=0):                    # zbroja na cokole; v=1 trzyma bukiet, v=2 bez głowy (mysz wygląda)
    g.obj(); g.b(x,y,0,1.5,1.4,.4,'s5marc'); g.b(x,y,.4,1.3,1.2,.14,'s5mar'); [g.b(x+q*.28,y,.54,.36,.44,1.,'s5zel') for q in(-1,1)]; g.b(x,y,1.5,1.1,.7,1.1,'s5zelj'); g.b(x,y-.36,1.6,.5,.1,.8,'s5zel'); [g.b(x+q*.74,y,1.6,.34,.44,1.,'s5zel') for q in(-1,1)]; [g.b(x+q*.7,y,2.4,.5,.6,.3,'s5zelj') for q in(-1,1)]
    if v==2: okr(g,x,y,2.6,.6,.14,'s5cie'); g.b(x,y-.1,2.66,.4,.36,.36,'s5mys'); [g.b(x+q*.2,y,2.94,.2,.1,.2,'s5roz') for q in(-1,1)]; [g.b(x+q*.1,y-.3,2.84,.08,.05,.1,'tusz') for q in(-1,1)]
    else: g.b(x,y,2.64,.8,.76,.8,'s5zelj'); g.b(x,y-.4,2.96,.6,.06,.16,'tusz'); g.b(x,y-.42,2.7,.08,.08,.5,'s5zel'); g.b(x,y+.1,3.44,.2,.7,.4,'s5dyw')
    if v==1: g.b(x+.74,y-.4,1.7,.24,.24,.4,'s5trac'); [g.b(x+.74+a,y-.44+b,2.1,.26,.26,.24,c) for a,b,c in((-.16,0,'s5roz'),(.16,.04,'s5dyw'),(0,-.16,'s5zloj'))]
    else: g.b(x+.9,y-.36,.5,.12,.12,3.6,'s5drej'); g.b(x+.9,y-.36,3.2,.6,.1,.7,'s5zelj'); g.b(x+.9,y-.36,4.1,.16,.12,.5,'s5zelj')
def stol(g,x,y,rot=0,v=0):                # stół po uczcie
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,.9,4.6,1.7,.16,'s5drej'); g.b(0,0,.7,4.8,1.9,.3,'s5swi'); g.b(0,0,1.,1.,1.92,.05,'s5dyw'); [g.b(a*2.,b*.6,0,.24,.24,.9,'s5drec') for a in(-1,1) for b in(-1,1)]; [g.b(-1.9+i*.76,-.98,.42,.5,.06,.4,('s5swi','s5dywj')[i%2]) for i in range(6)]
        for a,b in((-1.6,-.4),(1.5,.4),(1.6,-.5)): okr(g,a,b,1.02,.6,.08,'s5kap'); g.b(a,b,1.1,.3,.3,.14,('s5chl','s5szy','s5ziej')[int(a*b*10)%3])
        if v==0: okr(g,-.4,.1,1.02,1.1,.12,'s5zlo'); g.b(-.4,.1,1.14,.8,.56,.44,'s5chlc'); g.b(-.4,-.3,1.3,.2,.4,.2,'s5chl'); g.b(-.05,-.2,1.36,.16,.16,.3,'papier')
        else: okr(g,-.3,0,1.02,1.,.1,'s5zlo'); [okr(g,-.3,0,1.12+i*.34,.9-i*.24,.36,('s5roz','s5swi','s5roz')[i]) for i in range(3)]; g.b(-.3,0,2.14,.16,.16,.2,'s5ogi')
        okr(g,.7,.1,1.02,.36,.1,'s5zlo'); g.b(.7,.1,1.1,.12,.12,.3,'s5zlo'); okr(g,.7,.1,1.36,.4,.3,'s5zlo'); g.b(-1.,.5,1.02,.2,.2,.5,'s5swi'); plomyk(g,-1.,.5,1.52,.7)
        [(g.b(q*1.2,1.5,0,.9,.8,.7,'s5dre'),g.b(q*1.2,1.86,.7,.9,.14,1.1,'s5drec')) for q in(-1,1)]
def regal(g,x,y,v=0):                     # regał z księgami, na górze śpi kot z brązu
    g.obj(); g.b(x,y,0,3.,1.,3.5,'s5drec'); g.b(x,y,3.5,3.2,1.2,.2,'s5drej')
    for j in range(3):
        g.b(x,y-.5,.2+j*1.08,2.7,.08,.92,'s5cie'); u=-1.2
        for i in range(8): w=.24+(i*5+j*3+v)%3*.06; h=.6+(i*7+j)%3*.12; g.b(x+u+w/2,y-.54,.22+j*1.08,w,.12,h,('s5dyw','s5dac','s5zie','s5zloc','s5fio','s5drej')[(i*3+j*2+v)%6]); u+=w+.04
    if v==0: g.b(x,y,3.7,1.1,.6,.4,'s5zloc'); g.b(x-.6,y-.1,3.8,.5,.5,.44,'s5zlo'); [g.b(x-.6+q*.14,y-.1,4.24,.12,.14,.14,'s5zlo') for q in(-1,1)]
    else: okr(g,x+.7,y,3.7,.6,.7,'s5noc'); g.b(x-.6,y,3.7,.8,.6,.3,'papier')
def beczki(g,x,y,v=0):                    # beczki z sokiem jabłkowym ułożone w piramidę
    g.obj()
    def b(a,z): 
        tarcza(g,x+a,y-.1,z+.7,.7,1.6,'s5dre'); tarcza(g,x+a,y-.12,z+.7,.72,1.,'s5drej'); [tarcza(g,x+a,y+q,z+.7,.74,.12,'s5zelc') for q in(-.6,.4)]; tarcza(g,x+a,y-.94,z+.7,.5,.06,'s5drec'); g.b(x+a,y-1.04,z+.6,.18,.24,.18,'s5zlo')
    b(-.75,0); b(.75,0); (b(0,1.22) if v==0 else None)
    if v: okr(g,x-.75,y-.1,1.4,.5,.2,'s5zlo'); g.b(x+.6,y-.2,1.4,.5,.4,.5,'s5mys'); [g.b(x+.6+q*.2,y-.1,1.86,.24,.1,.24,'s5roz') for q in(-1,1)]; [g.b(x+.6+q*.12,y-.42,1.64,.08,.05,.1,'tusz') for q in(-1,1)]
    g.b(x+.8,y-1.5,0,.7,.6,.04,'s5ogj'); okr(g,x-1.2,y-1.4,0,.4,.36,'s5dyw'); g.b(x-1.2,y-1.4,.34,.1,.1,.14,'s5drec')
def kociol(g,x,y):
    g.obj(); [g.b(x+cos(i*2.09)*.8,y+sin(i*2.09)*.8,0,.2,.2,.6,'s5zelc') for i in range(3)]; ogien(g,x,y,0,1.3); okr(g,x,y,.6,1.9,1.,'s5zelc'); okr(g,x,y,1.56,2.1,.2,'s5zel'); okr(g,x,y,1.72,1.7,.08,'s5ziej'); [g.b(x+a,y+b,1.78,.3,.3,.16,c) for a,b,c in((-.4,.1,'s5swi'),(.3,-.3,'s5szy'),(.2,.4,'s5traj'))]; g.b(x+.5,y+.2,1.7,.14,.14,1.2,'s5drej'); g.b(x,y,2.3,.5,.5,.4,'s5kap'); g.b(x+.3,y,2.9,.36,.36,.36,'s5swi'); g.swiatlo(x,y-.6,3.6,'s5ogj')
def worki(g,x,y,v=0):
    g.obj(); [(g.b(x+a,y+b,0,1.*k,.9*k,.9*k,c),g.b(x+a,y+b,.9*k,.4*k,.4*k,.24*k,'s5drec')) for a,b,k,c in((-.5,.1,1.,'s5chlc'),(.6,.3,1.1,'s5drej'),(.1,-.6,.8,'s5chl'))]
    if v: [okr(g,x+1.+i*.1,y-.8+i*.5,0,.6,.4,'s5dyw') for i in range(2)]; okr(g,x-.9,y-.8,0,.7,.5,'s5ziej')
    else: g.b(x-.9,y-.9,0,.8,.3,.3,'s5chl'); g.b(x-.8,y-.6,0,.7,.3,.3,'s5chlc')
def zloto(g,x,y,v=0):                     # królewski skarb: monety, kufer, korony na zapas
    g.obj(); okr(g,x,y,0,3.,.4,'s5zloc'); okr(g,x,y,.36,2.2,.4,'s5zlo'); okr(g,x,y,.74,1.3,.34,'s5zloj'); [g.b(x+cos(i*1.7)*1.3,y+sin(i*1.7)*1.3,.3+i%3*.14,.36,.3,.14,('s5zloj','s5zlo')[i%2]) for i in range(11)]
    if v==0: korona(g,x-.1,y,1.06,1.); g.b(x+.9,y-.8,.4,.4,.4,.4,'s5ogi'); g.b(x-1.,y-.7,.4,.36,.36,.4,'s5noc')
    else: okr(g,x,y,1.06,.5,.12,'s5zlo'); g.b(x,y,1.16,.14,.14,.4,'s5zlo'); okr(g,x,y,1.5,.7,.5,'s5zlo'); g.b(x+.8,y-.9,.36,.16,.16,1.3,'s5zelj'); g.b(x+.8,y-.9,1.1,.6,.16,.14,'s5zlo')
def posag(g,x,y,v=0):                     # król w marmurze, w każdej pozie zadowolony z siebie
    g.obj(); g.b(x,y,0,1.9,1.9,.7,'s5marc'); g.b(x,y,.7,1.6,1.6,.16,'s5mar'); g.b(x,y-.98,.16,1.1,.06,.36,'s5zlo'); g.b(x,y,.86,1.2,.9,1.5,'s5mar'); g.b(x,y+.44,.86,1.5,.2,1.5,'s5marc'); g.b(x,y-.1,2.36,1.2,1.1,1.,'s5mar'); [g.b(x+q*.42,y,3.34,.3,.3,.32,'s5mar') for q in(-1,1)]; [g.b(x+q*.26,y-.66,2.8,.2,.06,.22,'s5murc') for q in(-1,1)]; g.b(x,y-.68,2.56,.3,.08,.12,'s5murc'); korona(g,x+.1,y,3.36,1.)
    if v==0: g.b(x+.8,y-.3,1.5,.4,.9,.36,'s5mar'); g.b(x+.8,y-.8,1.3,.14,.14,1.6,'s5zlo'); okr(g,x+.8,y-.8,2.9,.4,.36,'s5zloj')
    else: [g.b(x+q*.8,y-.1,1.3+(q>0)*.8,.36,.4,1.1,'s5mar') for q in(-1,1)]
def strazK(g,x,y):                        # budka wartownika w pasy, w środku pusto, kartka „zaraz wracam”
    g.obj(); g.b(x,y,0,1.8,1.7,3.,'s5dac'); [g.b(x-.9+.1,y-.87,.2+i*.8,.24,.06,.4,'s5swi') or g.b(x+.8,y-.87,.6+i*.8,.24,.06,.4,'s5swi') for i in range(3)]; g.b(x,y-.86,0,1.1,.08,2.4,'s5cie'); g.b(x,y-.9,1.3,.6,.06,.4,'papier'); g.b(x,y,3.,2.2,2.1,.24,'s5dyw'); g.b(x,y,3.24,1.5,1.4,.4,'s5dywc'); g.b(x,y,3.6,.8,.7,.4,'s5dyw'); g.b(x,y,4.,.24,.24,.3,'s5zlo')
def dyby(g,x,y):                          # dyby: ktoś zapomniał o buraku
    g.obj(); g.b(x,y,0,2.6,1.6,.5,'s5dre'); g.b(x,y,.5,2.7,1.7,.1,'s5drej'); [g.b(x+q*1.,y,.6,.3,.3,1.8,'s5drec') for q in(-1,1)]; g.b(x,y-.02,1.4,2.3,.3,.9,'s5drej'); g.b(x,y-.06,1.82,2.32,.3,.06,'s5drec'); okr(g,x,y-.2,1.56,.7,.6,'s5rozc'); [g.b(x+(i-1)*.16,y,2.16,.1,.1,.4+i%2*.16,'s5traj') for i in range(3)]; [g.b(x+q*.8,y-.18,1.7,.3,.1,.3,'s5cie') for q in(-1,1)]; g.b(x+.9,y-1.1,0,.4,.36,.3,'s5dyw')
def pranie(g,x,y):                        # królewskie gacie w korony na sznurze
    g.obj(); [g.b(x+q*2.,y,0,.24,.24,3.,'s5drec') for q in(-1,1)]; g.b(x,y,2.8,4.,.08,.08,'s5swi'); g.b(x-1.1,y,1.5,1.3,.12,1.3,'s5roz'); [g.b(x-1.1+q*.36,y,1.,.5,.12,.6,'s5roz') for q in(-1,1)]; [g.b(x-1.4+i*.3,y-.08,1.8+i%2*.4,.16,.06,.16,'s5zlo') for i in range(3)]; g.b(x+.4,y,1.6,.5,.12,1.2,'s5swi'); g.b(x+.5,y,1.4,.7,.12,.3,'s5dyw'); g.b(x+1.3,y,1.3,.9,.12,1.5,'s5dac'); g.b(x+1.3,y-.06,1.9,.4,.08,.4,'s5zloj')
def kwiaty(g,x,y,v=0):
    g.obj(); g.b(x,y,0,2.4,1.5,.4,'s5murj'); g.b(x,y,.36,2.1,1.2,.1,'s5drec'); [ (g.b(x-.8+i%4*.52,y-.3+i//4*.56,.4,.1,.1,.5+i%3*.14,'s5trac'),g.b(x-.8+i%4*.52,y-.3+i//4*.56,.88+i%3*.14,.36,.36,.24,(('s5roz','s5dyw','s5swi'),('s5fioj','s5zloj','s5noc'))[v][i%3])) for i in range(8)]
def studnia(g,x,y):
    g.obj(); okr(g,x,y,0,2.2,1.,'s5murj'); okr(g,x,y,.96,1.6,.08,'s5cie'); [g.b(x+q*.95,y,.9,.2,.2,1.9,'s5drec') for q in(-1,1)]; g.b(x,y,2.5,2.2,.2,.2,'s5dre'); g.b(x,y,1.7,.06,.06,.8,'s5swi'); okr(g,x,y,1.3,.6,.5,'s5drej'); [g.b(x,y+(q-.5)*.9,2.9+(0),2.6,1.,.2,('s5dac','s5dacc')[q]) for q in(0,1)]; g.b(x,y,3.08,2.5,.5,.24,'s5dacj')
def wozek(g,x,y):                         # tort urodzinowy króla, urodziny są co tydzień
    g.obj(); g.b(x,y,.6,2.4,1.5,.2,'s5zlo'); [okr(g,x+a,y+b,.0,.5,.6,'s5zelc') for a in(-.9,.9) for b in(-.6,.6)]; okr(g,x,y,.8,1.9,.6,'s5roz'); okr(g,x,y,1.36,2.,.14,'s5swi'); okr(g,x,y,1.5,1.4,.6,'s5swi'); okr(g,x,y,2.06,1.5,.14,'s5roz'); okr(g,x,y,2.2,.9,.5,'s5roz'); [(g.b(x+cos(i*1.257)*.3,y+sin(i*1.257)*.3,2.7,.1,.1,.4,('s5noc','s5zloj')[i%2]),plomyk(g,x+cos(i*1.257)*.3,y+sin(i*1.257)*.3,3.1,.5)) for i in range(5)]
def slup(g,x,y,v=0):                      # tarcza herbowa na słupku albo zarządzenie królewskie
    g.obj(); g.b(x,y,0,.7,.7,.2,'s5marc'); g.b(x,y,.2,.22,.22,2.4,'s5drec')
    if v==0: herb(g,x,y-.2,1.3,1.3)
    else: g.b(x,y-.16,1.,1.5,.14,1.7,'s5drej'); g.b(x,y-.26,1.1,1.2,.06,1.44,'papier'); [g.b(x-.1*(i%2),y-.3,1.4+i*.24,.8-.2*(i%2),.04,.08,'s5zelc') for i in range(4)]; g.b(x+.36,y-.32,1.16,.24,.05,.24,'s5ogi')
def lampa(g,x,y):                         # żelazny kosz z ogniem na dziedziniec
    g.obj(); [g.b(x+a*.36,y+b*.36,0,.16,.16,1.5,'s5zelc') for a in(-1,1) for b in(-1,1)]; okr(g,x,y,1.4,1.3,.16,'s5zelc'); [g.b(x+cos(i*1.05)*.56,y+sin(i*1.05)*.56,1.5,.14,.14,.6,'s5zel') for i in range(6)]; ogien(g,x,y,1.56,1.4); g.swiatlo(x,y,5.2,'s5ogj')
def manekin(g,x,y): g.obj(); g.b(x,y,0,.9,.9,.2,'s5drec'); g.b(x,y,.2,.24,.24,1.,'s5dre'); g.b(x,y,1.,1.,.7,1.2,'s5chl'); tarcza(g,x,y-.38,1.6,.4,.08,'s5swi'); tarcza(g,x,y-.42,1.6,.2,.08,'s5dyw'); g.b(x,y,2.2,.7,.6,.6,'s5chlc'); g.b(x,y,1.7,2.4,.2,.2,'s5drej'); g.b(x+1.2,y-.1,1.4,.16,.7,.7,'s5dac'); g.b(x-1.,y-.3,2.1,.1,.1,.8,'s5zelj')

# ---------- drobiazgi pod nogami ----------
def dekret(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*.9,y+(g.R()-.5)*.9,.0+i*.03,.5,.4,.05,'papier') for i in range(3)]; g.b(x+.1,y,.1,.14,.14,.05,'s5ogi')
def monetki(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.2,y+(g.R()-.5)*1.2,0,.3,.26,.1,g.los(['s5zlo','s5zloj','s5zloc'])) for _ in range(4)]
def okruch(g,x,y): g.obj(.3); okr(g,x,y,0,.7,.08,'s5kap'); g.b(x+.1,y,.08,.24,.2,.1,g.los(['s5chl','s5szy','s5roz'])); g.b(x+.6,y-.2,0,.1,.5,.06,'s5zelj')
def platki(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.3,y+(g.R()-.5)*1.3,0,.2,.16,.06,g.los(['s5roz','s5dywj','s5swi'])) for _ in range(5)]
def konfetti(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.4,y+(g.R()-.5)*1.4,0,.18,.14,.06,g.los(['s5fioj','s5ziej','s5zloj','s5dywj'])) for _ in range(6)]
def swieczki(g,x,y): g.obj(.3); [(g.b(x+a,y+b,0,.3,.3,.06,'s5zloc'),g.b(x+a,y+b,.06,.16,.16,h,'s5swi'),plomyk(g,x+a,y+b,.06+h,.6)) for a,b,h in((-.3,.1,.4),(.2,-.1,.6),(.1,.4,.24))]; g.swiatlo(x,y,1.8,'s5ogj')
def trawka(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*.8,y+(g.R()-.5)*.8,0,.12,.12,.26+.3*g.R(),('s5traj','s5tra','s5trac')[i%3]) for i in range(5)]
def kwiatek(g,x,y): g.obj(.3); g.b(x,y,0,.1,.1,.34,'s5trac'); g.b(x,y,.32,.34,.34,.12,g.los(['s5roz','s5swi','s5zloj'])); g.b(x+.4,y+.2,0,.1,.1,.24,'s5trac'); g.b(x+.4,y+.2,.24,.26,.26,.1,g.los(['s5dywj','s5fioj']))
def kamyk(g,x,y): g.obj(.3); [g.b(x+(g.R()-.5)*1.1,y+(g.R()-.5)*1.1,0,.24+.3*g.R(),.2+.3*g.R(),.12+.12*g.R(),g.los(['s5mur','s5murj','s5murc'])) for _ in range(3)]
def wejscie(g,x,y):                       # brama zamkowa: dwie baszty, podniesiona krata i napis z herbem
    for q in(-1,1): baszta(g,x+q*5.8,y+3.6,8.8,q+1)
    g.obj(); g.b(x,y+3.6,4.2,9.,1.8,1.5,'s5mur'); g.b(x,y+3.6,5.7,9.2,2.,.22,'s5murj'); [g.b(x-3.6+i*1.2,y+3.,5.9,.7,.6,.6,'s5mur') for i in range(7)]; [g.b(x-2.6+i*.74,y+3.4,3.2-(i%2)*.2,.16,.16,1.2,'s5zelc') for i in range(8)]; g.b(x,y+3.4,3.7,5.6,.14,.14,'s5zelc'); herb(g,x,y+2.6,4.3,1.3); [chorag(g,x+q*2.6,y+2.6,3.4,1.1,2.1) for q in(-1,1)]
    [lampa(g,x+q*3.3,y+.6) for q in(-1,1)]
BIOM=dict(wejscie=wejscie)
ZIE=('s5mar s5marc s5mag s5magj s5dyw s5dywc s5zlo s5dre s5drec s5tra s5trac s5bru s5bruc s5pla s5plac s5fio','s5dyw s5zlo s5bru s5bruc s5mar s5pla','s5murg','s5traj',['swiatlo','s5okn'])
def ile(f,n): return [(lambda i:lambda g,x,y:f(g,x,y))(i) for i in range(n)]
def atlas(rz):
    P=lambda f,*l:[(lambda a:lambda g,x,y:f(g,x,y,*a))(a) for a in l]
    rz('kuku',*P(sciana,(0,),(1,),(2,),(3,),(4,),(5,),(6,),(0,),(7,))); rz('zboze',*P(murek,(0,),(1,),(2,),(0,),(3,),(1,),(4,)))
    rz('drzewo',*P(baszta,(8.4,0),(9.2,1)),*P(donzon,(6.6,0),(7.6,1),(7.,3)),*P(dach,(0,),(1,),(2,)),*P(drzewko,(5.4,0),(6.2,1)))
    rz('niski',*P(zywoplot,(0,),(1,)),*P(murek,(1,)),*P(kot,()),*P(zywoplot,(0,)))
    rz('kominek',*P(kominek,(0,),(1,))); rz('okna',okna); rz('schody',schody); rz('piec',piec); rz('wrota',wrota); rz('scena',scena); rz('tron',tron); rz('fontanna',fontanna)
    rz('swiecznik',swiecznik); rz('kolumna',*P(kolumna,(0,),(1,),(3,))); rz('zbroja',*P(zbroja,(0,),(1,),(2,))); rz('stol',*P(stol,(0,0),(90,1),(0,1))); rz('regal',*P(regal,(0,),(1,))); rz('beczki',*P(beczki,(0,),(1,))); rz('kociol',kociol); rz('worki',*P(worki,(0,),(1,)))
    rz('zloto',*P(zloto,(0,),(1,))); rz('posag',*P(posag,(0,),(1,))); rz('budka',strazK); rz('dyby',dyby); rz('pranie',pranie); rz('kwiaty',*P(kwiaty,(0,),(1,))); rz('studnia',studnia); rz('tort',wozek); rz('slup',*P(slup,(0,),(1,))); rz('lampa',lampa); rz('manekin',manekin); rz('kot',kot); rz('zywoplot',*P(zywoplot,(1,)))
    rz('dekret',*ile(dekret,3)); rz('monetki',*ile(monetki,3)); rz('okruch',*ile(okruch,3)); rz('platki',*ile(platki,3)); rz('konfetti',*ile(konfetti,3)); rz('swieczki',swieczki); rz('trawka',*ile(trawka,3)); rz('kwiatek',*ile(kwiatek,3)); rz('kamyk',*ile(kamyk,3))
