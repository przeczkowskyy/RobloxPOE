# Kraina pustyni 4: miasto ze szkła (CITY OF GLASS). Noc pod gwiazdami, zasypane miasto, w którym słońce stopiło piasek. Pod wieżą zegarową jest warsztat zegarmistrza.
import os,sys,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad(40,32); U.zejscia=True
# ---------- układ: litera = polana; w każdym wierszu litera i kolumny od-do ----------
# a brama (start), b zaułek lamp i w wnęka, c targ, d przejście, e kopuły, f obserwatorium, g aleja łuków, h ogród luster, i plac mozaiki, l dziedziniec klepsydr, o wieża zegarowa z dziurą,
# p szklany sad (ołtarzyk), r tarcza zegara słonecznego (boss), u podwórko szklarzy, v ogród za murem; x warsztat i y skarbiec pod ziemią
RYS={2:'a4-7 w10-11 c14-20 e26-31 f34-36',3:'a3-8 w10-11 c13-21 e25-32 f34-37',4:'a2-9 b10-12 c13-21 d22-24 e25-32 f33-37',5:'a2-9 b10-12 c13-21 d22-24 e25-32 f33-37',6:'a2-8 c13-21 e25-32 f34-37',
 7:'a3-7 c13-21 v22-22 e25-32 f34-36',8:'g4-6 c14-20 v21-23 e26-31',9:'g4-7 u8-11 j16-18 v22-25 m28-30',10:'g4-7 u8-12 j16-18 v23-25 l28-31 o35-37',11:'g4-6 u9-12 i15-21 l27-32 o34-37',
 12:'h3-7 u10-11 i14-22 l25-32 o33-37',13:'h2-9 i13-22 n23-24 l25-32 o33-37',14:'h2-9 k10-12 i13-22 n23-24 l25-32 o34-37',15:'h2-9 k10-12 i13-22 l25-32 o34-36',16:'h2-9 i13-22 l26-30',17:'h3-9 i14-21',18:'h4-8 t17-19',
 19:'q4-6 r17-21',20:'q4-6 r15-23',21:'p4-9 r14-24',22:'p2-10 r14-24 x31-36',23:'p2-11 s12-13 r14-24 x30-37',24:'p2-11 s12-13 r14-24 x30-37',25:'p2-11 s12-13 r14-24 x30-37',26:'p2-11 r14-24 x30-37',27:'p2-10 r15-23 y34-34',28:'p3-9 r16-22 y32-36',29:'p5-8 r17-21 y32-36'}
for j,w in RYS.items():
    for q in w.split():
        a,b=q[1:].split('-')
        for i in range(int(a),int(b)+1): U._d(q[0],i,j)
for l in([(4,4),(9.5,4.5),(17,4.6),(24,4.5),(28.5,4.8),(35,4.5)],[(5,4.5),(5,11),(6,15),(11.5,14.5),(18,14.2)],[(5.5,9.5),(10.4,10)],[(17,5),(17,10),(18,14),(18,18.5),(19,24)],[(18,14),(24,13.5),(29,13.2),(34,12.5),(35.4,12.4)],[(29,5),(29,13)],[(6,15),(5,20),(6.4,25),(12,24.3),(19,24)],[(20.5,6.4),(22,8),(24,9.6)],[(31,24),(36,24)],[(34,24),(34,28.6)]): U.droga(l)
def daj(z,*m):
    for i,j in m: U.daj(z,i,j)
daj('S',(4,4)); daj('M',(19,24)); daj('E',(18,14)); daj('A',(6,25)); daj('D',(36,12)); daj('U',(31,23)); daj('L',(34,27)); daj('H',(35,28)); daj('Z',(36,25))
daj('Q',(15,3)); daj('k',(3,27))
daj('C',(36,3),(11,12),(25,9),(9,27))
daj('h',(7,2),(11,2),(20,2),(31,3),(8,17),(21,11),(31,11),(35,15),(3,22),(27,8),(35,22))
# r żołnierze z piasku, p dywany, b słoń i żołnierze, o klepsydra i żołnierze, s skarabeusze, e lustro i skarabeusz, f dywan, skarabeusz i klepsydra, g słoń i lustro, N huta szkła
daj('r',(5,9),(19,6),(28,3),(15,12),(26,14),(34,25)); daj('p',(12,4),(18,3),(30,6),(20,16),(8,23),(35,6)); daj('b',(27,6),(21,13),(4,17)); daj('o',(17,7),(31,14),(10,25))
daj('s',(3,14),(10,10),(30,12),(23,5),(5,20)); daj('e',(7,13),(24,14),(24,10),(5,28)); daj('f',(26,12),(16,16),(4,24)); daj('g',(34,5),(35,11)); daj('N',(9,14),(20,4),(27,15))
WIDOK=(18,14); ZIARNO=8
# ---------- wygląd ----------
KOP=[('p4kop','p4kopj'),('p4gra','p4graj'),('p4kop','p4kopj'),('p4fio','p4fioj')]   # kopuły: barwa i jaśniejszy czubek
SZKLO=[('p4szk','p4szkj'),('p4fioj','p4szkj'),('p4kopj','p4szkj'),('p4szk','p4blask')]
MUR=['p4mur','p4mur','p4murj','p4murc']
AX,AY=19*4+2-80,64-24*4-2                 # środek tarczy zegara słonecznego
IX,IY=18*4+2-80,64-14*4-2                 # środek placu mozaiki
def pod(x,y): return x>35 and y<-15       # podziemia: warsztat zegarmistrza
def dysk(g,x,y,z,w,h,c,kind='plain'):     # okrągła warstwa, w = średnica
    g.b(x,y,z,w,w*.5,h-.03,c,kind); g.b(x,y,z,w*.5,w,h-.015,c,kind); g.b(x,y,z,w*.8,w*.8,h,c,kind)
def koniec(g,x,y,z,k=1.):                 # złoty szpic z półksiężycem
    g.b(x,y,z,.5*k,.5*k,.4*k,'p4mosj'); g.b(x,y,z+.4*k,.2*k,.2*k,.5*k,'zloto'); g.b(x,y,z+.9*k,.8*k,.22*k,.22*k,'zloto'); g.b(x-.35*k,y,z+1.05*k,.22*k,.22*k,.45*k,'zloto'); g.b(x+.35*k,y,z+1.05*k,.22*k,.22*k,.45*k,'zloto')
def czasza(g,x,y,z,w,c,szpic=1.,okna=True):   # kopuła o średnicy w; zwraca wysokość czubka
    a,b=c; dysk(g,x,y,z,w*1.04,.28,'p4mosj'); z+=.28; h=w*.17
    if okna:
        dysk(g,x,y,z,w*.9,.55,'p4mur')
        for q in(-.28,0,.28): g.b(x+q*w,y-w*.42,z+.08,.4,.2,.38,'p4zlb','glow'); g.b(x+w*.42,y+q*w,z+.08,.2,.4,.38,'p4zlb','glow')
        z+=.55
    for q,e,k in((1.,1.,a),(.97,.9,a),(.86,.8,a),(.66,.7,b),(.4,.5,b)): dysk(g,x,y,z,w*q,h*e,k); z+=h*e
    for r in range(0,360,45): g.b(x+math.cos(math.radians(r))*w*.35,y+math.sin(math.radians(r))*w*.35,z-h*2.05,.26,.26,h*.55,'p4mosj')
    if szpic: koniec(g,x,y,z,szpic)
    return z
def zaspa(g,x,y,k=1.,c=('p4wydc','p4wyd')):     # piasek nawiany pod mur
    g.b(x,y,0,3.*k,1.8*k,.42*k,c[0]); g.b(x,y,0,1.9*k,2.6*k,.4*k,c[0]); g.b(x-.1*k,y+.1*k,.42*k,1.8*k,1.2*k,.34*k,c[1])
def okno(g,x,y,z,k=1.,bok=0,swiatlo=True): # okno z łukiem: bok 0 patrzy na -y, 1 na +x
    c,t=('p4zlb','glow') if swiatlo else ('p4gra','plain')
    if bok==0: g.b(x,y,z,.9*k,.14,1.5*k,'p4kop'); g.b(x,y-.05,z+.12*k,.6*k,.14,1.1*k,c,t); g.b(x,y,z+1.5*k,.5*k,.14,.3*k,'p4kop'); g.b(x,y-.1,z+.12*k,.1,.1,1.1*k,'p4kop')
    else: g.b(x,y,z,.14,.9*k,1.5*k,'p4kop'); g.b(x+.05,y,z+.12*k,.14,.6*k,1.1*k,c,t); g.b(x,y,z+1.5*k,.14,.5*k,.3*k,'p4kop'); g.b(x+.1,y,z+.12*k,.1,.1,1.1*k,'p4kop')
def dom(g,x,y,h,w=3.4,kop=False,swiatlo=True): # dom z płaskim dachem, do połowy w piasku; kop = z małą kopułą
    g.obj(); x,y=round(x),round(y); c=g.los(['p4mur','p4mur','p4murj']); d=g.los(['p4kop','p4gra','p4fio']); H=h-(w*.75 if kop else .4)
    g.b(x,y,0,w,w,H,c); g.b(x,y,H*.45,w+.12,w+.12,.22,d); g.b(x,y,H,w+.4,w+.4,.35,'p4murc'); g.b(x,y,H+.35,w-.3,w-.3,.06,'p4wyd')
    for a in(-1,0,1):
        for b in(-1,1): g.b(x+a*w*.42,y+b*w*.46,H+.35,.5,.36,.45,'p4murj'); g.b(x+b*w*.46,y+a*w*.42,H+.35,.36,.5,.45,'p4murj')
    if kop: czasza(g,x,y,H+.3,w*.82,g.los(KOP),.7,False)
    z=max(.9,H*.52)
    if H>2.6: okno(g,x-.7,y-w/2-.05,z,.8,0,swiatlo and g.R()<.8); okno(g,x+.75,y-w/2-.05,z,.8,0,swiatlo and g.R()<.5); okno(g,x+w/2+.05,y,z,.8,1,swiatlo and g.R()<.7)
    if g.R()<.5: g.b(x+w/2+.5,y,z+1.6,1.,2.2,.14,d); g.b(x+w/2+.5,y-.5,z+1.63,1.02,.4,.14,'papier'); g.b(x+w/2+.5,y+.5,z+1.63,1.02,.4,.14,'papier')
    zaspa(g,x-.6,y-w/2-.3,.8); zaspa(g,x+w/2+.2,y+.8,.7)
def minaret(g,x,y,h,c=None):              # smukła wieża z galeryjką i kopułką
    g.obj(); x,y=round(x*2)/2,round(y*2)/2; c=c or g.los(KOP); n=h-3.4
    g.b(x,y,0,2.4,2.4,1.,'p4murc'); dysk(g,x,y,1.,2.,n*.62-1,'p4mur'); dysk(g,x,y,n*.3,2.14,.22,c[0]); dysk(g,x,y,n*.34,2.14,.12,'p4mosj')
    dysk(g,x,y,n*.62,3.,.3,'p4murj'); dysk(g,x,y,n*.62+.3,2.8,.4,'p4kop' if c[0]!='p4kop' else 'p4gra'); dysk(g,x,y,n*.62+.3,1.5,n*.38,'p4mur')
    for q in(-.4,.4): g.b(x+q,y-.8,n*.62+1.,.36,.14,.9,'p4zlb','glow'); g.b(x+.8,y+q,n*.62+1.,.14,.36,.9,'p4zlb','glow')
    g.b(x,y-1.02,n*.44,.4,.14,.8,'p4zlb','glow')
    z=n; dysk(g,x,y,z,2.2,.25,'p4mosj'); dysk(g,x,y,z+.25,2.1,.6,c[0]); dysk(g,x,y,z+.85,1.8,.5,c[0]); dysk(g,x,y,z+1.35,1.2,.45,c[1]); koniec(g,x,y,z+1.8,.9)
    zaspa(g,x+.4,y-1.5,.8)
def kopula(g,x,y,w,c=None,szpic=1.):      # kopuła zasypanego pałacu: widać tylko bęben i dach
    g.obj(); c=c or g.los(KOP); dysk(g,x,y,0,w*1.1,.5,'p4murc'); dysk(g,x,y,.5,w,.6,'p4mur'); czasza(g,x,y,1.1,w,c,szpic)
    for r in(200,290,330,30): zaspa(g,x+math.cos(math.radians(r))*w*.55,y+math.sin(math.radians(r))*w*.55,w*.13)
def drzewo_szklane(g,x,y,h,c=None):       # szklane drzewo: skręcony pień i świecące liście jak kryształy
    a,b=c or g.los(SZKLO); g.obj(); p=(g.R()-.5)*.8
    for i in range(5): g.b(x+p*math.sin(i*1.3),y,i*h*.13,.95-.13*i,.95-.13*i,h*.14,'p4szkc' if i%2 else 'p4gra')
    g.b(x+p,y,h*.4,2.,.3,.3,'p4szkc'); g.b(x+p,y,h*.5,.3,1.8,.3,'p4szkc')
    for i in range(10):
        r=math.radians(i*47+g.R()*20); q=(1.7,1.2,.6,1.45)[i%4]*h/6.5; z=h*(.42+.07*(i%5)); X,Y=x+p+math.cos(r)*q,y+math.sin(r)*q; e=(1.25,1.,1.4,.95)[i%4]*h/6.5
        with g.at(X,Y,z,45*(i%2)): g.b(0,0,0,e*.55,e*.55,e*.3,a); g.b(0,0,e*.3,e*1.05,e*1.05,e*.45,a if i%3 else b); g.b(0,0,e*.75,e*.68,e*.68,e*.32,a); g.b(0,0,e*1.07,e*.34,e*.34,e*.36,b,'glow' if i%2 else 'plain')
    g.b(x+p,y,h*.72,1.1,1.1,h*.16,a); g.b(x+p,y,h*.88,.6,.6,h*.1,b,'glow')
def palma(g,x,y,h,c=None):                # szklana palma: wygięty pień, liście jak ostrza, świecące daktyle
    a,b=c or g.los([('p4szk','p4szkj'),('p4kopj','p4szkj'),('p4fioj','p4szkj')]); g.obj(); p=(g.R()-.5)*2.
    for i in range(6): t=i/5; g.b(x+p*t*t,y,i*h*.13,.8-.06*i,.8-.06*i,h*.14,'p4fio' if i%2 else 'p4graj')
    X,z=x+p,h*.76
    for i in range(7):
        with g.at(X,y,z,i*51+10): g.b(.7,0,.5,1.3,.55,.22,a); g.b(1.7,0,.32,1.1,.5,.2,a); g.b(2.4,0,-.1,.7,.4,.42,b)
    g.b(X,y,z+.3,.7,.7,.5,b)
    for q,e in((-.4,-.4),(.45,-.35),(.1,.45)): g.b(X+q,y+e,z-.25,.34,.34,.4,'p4zlb','glow')
def iglice(g,x,y,h,c=None):               # piasek stopiony na szkło: sterczące ostrza
    a,b=c or g.los(SZKLO); g.obj()
    for i in range(6):
        r=math.radians(i*63+g.R()*25); q=0 if i==5 else .75; e=h if i==5 else h*(.35+.35*g.R()); w=.75 if i==5 else .5
        with g.at(x+math.cos(r)*q,y+math.sin(r)*q,0,i*29): g.b(0,0,0,w,w,e*.78,a); g.b(0,0,e*.78,w*.55,w*.55,e*.22,b,'glow' if i in(0,3,5) else 'plain')
def mur(g,x,y,h):                         # resztka miejskiego muru z zębami
    g.obj(); x,y=round(x),round(y); r=g.los([0,1]); w=lambda a,b,z,p,q,e,c:g.b(x+(b if r else a),y+(a if r else b),z,q if r else p,p if r else q,e,c)
    w(0,0,0,3.6,1.2,h*.5,'p4murc'); w(-.5,0,h*.5,2.6,1.1,h*.26,'p4mur'); w(-1.3,0,h*.76,.8,1.1,h*.24,'p4murj'); w(0,0,h*.76,.8,1.1,h*.18,'p4mur'); w(.3,0,h*.36,3.,1.26,.22,g.los(['p4kop','p4gra','p4fio']))
    zaspa(g,x+.6,y-1.,.7)
def kolumna(g,x,y,h=4.,cala=True):        # kolumna z paskami; przy niej kotek chowa się przed południem
    g.obj(); g.b(x,y,0,2.2,2.2,.45,'p4murc'); dysk(g,x,y,.45,1.6,h-.9,'p4mur')
    for z in(.24,.5,.76): dysk(g,x,y,h*z,1.72,.24,'p4kop' if z!=.5 else 'p4mosj')
    if cala: g.b(x,y,h-.45,2.1,2.1,.45,'p4murj'); g.b(x,y,h,1.5,1.5,.2,'p4mosj')
    else: g.b(x+.2,y-.1,h-.45,1.,1.,.5,'p4mur'); g.b(x-.4,y+.2,h-.45,.6,.7,.9,'p4murj')
def latarnia(g,x,y,c='p4zlb',r=4.2):      # wysoka latarnia z kolorowym szkłem
    g.obj(); g.b(x,y,0,.9,.9,.35,'p4mosc'); g.b(x,y,.35,.3,.3,2.3,'p4mos'); g.b(x,y,2.6,.8,.8,.18,'p4mosj'); g.b(x,y,2.78,.62,.62,.8,c,'glow'); g.b(x,y,3.58,.9,.9,.2,'p4mos'); g.b(x,y,3.78,.5,.5,.25,'p4mosj'); g.b(x,y,4.03,.16,.16,.3,'zloto'); g.swiatlo(x,y,r,c)
def lampiony(g,x,y,dl=8.,rot=0,z=4.4):    # sznur kolorowych lampionów między dwoma słupkami
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*dl/2,0,0,.7,.7,.3,'p4mosc'); g.b(q*dl/2,0,.3,.28,.28,z,'p4mos'); g.b(q*dl/2,0,z+.3,.5,.5,.2,'p4mosj')
        n=int(dl/.9)
        for i in range(1,n):
            t=i/n*2-1; w=z+.2-.8*(1-t*t); g.b(t*dl/2,0,w,dl/n+.05,.1,.1,'tusz')
            if i%2: g.b(t*dl/2,0,w-.25,.1,.1,.25,'tusz'); g.b(t*dl/2,0,w-.85,.5,.5,.6,('p4zlb','p4blask','p4fioj','p4zlb')[i//2%4],'glow'); g.b(t*dl/2,0,w-.28,.36,.36,.1,'p4mosj')
    g.swiatlo(x,y,4.6)
PASY=[('czerc','papier'),('p4gra','p4murj'),('p4kop','p4murj'),('p4fio','p4zlb')]
def stragan(g,x,y,rot=0,c=0,towar='dzbany'):  # stragan z pasiastym daszkiem
    a,b=PASY[c%4]; g.obj()
    with g.at(x,y,0,rot):
        for p in(-1.9,1.9):
            for q in(-1.2,1.2): g.b(p,q,0,.26,.26,3.6 if q>0 else 3.1,'p4mosc')
        g.b(0,-.6,0,4.2,1.3,1.2,'p4mosc'); g.b(0,-.6,1.2,4.4,1.5,.18,'p4mos'); g.b(0,-1.27,.2,3.9,.1,.7,a)
        for i in range(7): k=a if i%2==0 else b; g.b(-1.95+i*.65,.55,3.62,.64,1.6,.22,k); g.b(-1.95+i*.65,-.75,3.3,.64,1.4,.22,k); g.b(-1.95+i*.65,-1.5,2.85,.64,.16,.6,k)
        for i in range(5):
            X=-1.6+i*.8; k=g.los(['p4szk','p4fioj','p4kopj','zloto','czerj','papier'])
            if towar=='dzbany': g.b(X,-.6,1.38,.5,.5,.55,k); g.b(X,-.6,1.93,.26,.26,.3,k); g.b(X,-.6,2.2,.36,.36,.1,'p4mosj')
            elif towar=='lampy': g.b(X,-.6,1.38,.44,.44,.5,k,'glow'); g.b(X,-.6,1.88,.54,.54,.14,'p4mos')
            else: g.b(X,-.6,1.38,.7,.9,.3+.1*(i%3),k); g.b(X,-.6,1.68+.1*(i%3),.6,.8,.1,'papier')
def stragan_lezy(g,x,y,rot=0,c=1):        # przewrócony stragan: daszek na ziemi, towar rozsypany
    a,b=PASY[c%4]; g.obj()
    with g.at(x,y,0,rot):
        for i in range(7): g.b(-1.95+i*.65,.2,.9+.06*(i%2),.64,2.6,.2,a if i%2==0 else b); g.b(-1.95+i*.65,-1.1,.35,.64,.3,.7,a if i%2==0 else b)
        g.b(0,1.4,0,4.2,.8,1.1,'p4mosc'); g.b(-1.9,1.9,1.1,.26,.26,1.4,'p4mosc'); g.b(1.6,2.1,0,.26,2.4,.26,'p4mosc'); g.b(.2,.3,0,3.4,1.8,.9,'p4mosc')
    g.obj(.3)
    for _ in range(7): q=math.radians(g.R()*360); r=2.6+g.R()*1.6; k=g.los(['p4szk','p4fioj','czerj','zloto','p4kopj']); g.b(x+math.cos(q)*r,y+math.sin(q)*r,0,.42,.42,.34,k); g.b(x+math.cos(q)*r,y+math.sin(q)*r,.34,.2,.2,.1,'papier')
def dywan(g,x,y,rot=0,k=1.,c=0):          # dywan na ziemi, bez kolizji
    a,b,d=(('czerc','zloto','p4gra'),('p4fio','p4zlb','p4kop'),('p4gra','p4mosj','czerc'),('p4kop','papier','p4fio'))[c%4]; g.obj(.3)
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,5.2,3.2,.06,a); g.b(0,0,.06,4.6,2.6,.02,b); g.b(0,0,.08,4.2,2.2,.02,d)
        with g.at(0,0,.1,45): g.b(0,0,0,1.3,1.3,.02,b); g.b(0,0,.02,.8,.8,.02,a)
        for q in(-1.5,1.5): g.b(q,0,.1,.5,.5,.02,b)
        for i in range(7): g.b(-2.75,-1.35+i*.45,0,.3,.14,.05,b); g.b(2.75,-1.35+i*.45,0,.3,.14,.05,b)
def dzban(g,x,y,k=1.,c=None,lezy=False):
    c=c or g.los(['pterak','p4gra','p4kop','p4mur']); g.obj()
    if lezy: g.b(x,y,0,1.3*k,.9*k,.85*k,c); g.b(x+.8*k,y,.15*k,.4*k,.5*k,.5*k,c); g.b(x+1.05*k,y,.1*k,.16*k,.7*k,.65*k,'p4mosj'); return
    g.b(x,y,0,.7*k,.7*k,.2*k,c); g.b(x,y,.2*k,1.1*k,1.1*k,.9*k,c); g.b(x,y,.55*k,1.16*k,1.16*k,.2*k,'p4mosj'); g.b(x,y,1.1*k,.6*k,.6*k,.3*k,c); g.b(x,y,1.4*k,.85*k,.85*k,.16*k,c); g.b(x,y,1.5*k,.5*k,.5*k,.08*k,'tusz')
def banki(g,x,y,k=1.,n=4):                # szklane butle i bańki
    g.obj()
    for i in range(n): r=math.radians(i*100+g.R()*30); q=0 if i==0 else .75*k; a,b=g.los(SZKLO); e=(1.,.7,.85,.6)[i%4]*k; X,Y=x+math.cos(r)*q,y+math.sin(r)*q; g.b(X,Y,0,.8*e,.8*e,.75*e,a); g.b(X,Y,.75*e,.5*e,.5*e,.2*e,a); g.b(X,Y,.95*e,.24*e,.24*e,.5*e,b); g.b(X,Y,1.4*e,.36*e,.36*e,.1*e,'p4mosj')
def odlamki(g,x,y,k=1.):                  # garść szkła w piasku, bez kolizji
    g.obj(.3); a,b=g.los(SZKLO)
    for i in range(g.los([2,3,4])):
        with g.at(x+g.R()*1.2-.6,y+g.R()*1.2-.6,0,g.R()*90): g.b(0,0,0,.36*k,.2*k,.2+.3*k*g.R(),a); g.b(.05,0,0,.14*k,.14*k,.5*k*g.R()+.15,b,'glow' if i==0 else 'plain')
def zylka(g,x,y,dl=3.,rot=0):             # szklana żyłka stopiona w ziemi
    g.obj(.3); q=0; a=0
    with g.at(x,y,0,rot):
        for i in range(int(dl/.8)): g.b(-dl/2+i*.8,q,0,.95,.2,.05,'p4blask','glow'); b=g.los([-.35,0,.35]); g.b(-dl/2+i*.8+.42,q+b/2,0,.18,abs(b)+.2,.05,'p4blask','glow'); q+=b
def gruz(g,x,y,k=1.):
    g.obj(); c=g.los(MUR); g.b(x,y,0,1.5*k,1.1*k,.7*k,'p4murc'); g.b(x+.3*k,y+.15*k,.7*k,.8*k,.7*k,.45*k,c); g.b(x-.95*k,y-.5*k,0,.7*k,.5*k,.4*k,c); g.b(x+.9*k,y-.6*k,0,.5*k,.6*k,.3*k,g.los(['p4kop','p4gra','p4mur']))
def wydma(g,x,y,k=1.): g.obj(); zaspa(g,x,y,k)
def soczewka(g,x,y,k=1.,rot=45,blask=True):   # wielka soczewka w mosiężnym stojaku
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,2.4,2.,.4,'p4mosc'); g.b(0,0,.4,1.6,1.3,.3,'p4mos')
        for q in(-1.55,1.55): g.b(q,0,.4,.36,.5,3.2,'p4mos'); g.b(q,0,3.6,.6,.7,.3,'p4mosj')
        for z,w in((.95,1.1),(1.25,2.),(1.75,2.6),(2.95,2.),(3.45,1.1)): g.b(0,0,z,w,.42,.32 if w<2.5 else 1.2,'p4mosj')
        for z,w in((1.3,.9),(1.55,1.6),(1.9,2.1),(2.85,1.6),(3.15,.9)): g.b(0,-.06,z,w,.42,.28 if w<2 else .95,'p4szkj' if blask else 'p4szk','glow' if blask else 'plain')
        g.b(-.45,-.3,2.5,.5,.06,.24,'papier')
    if blask: g.swiatlo(x,y,4.4,'p4blask')
def lustro(g,x,y,k=1.,rot=45,pekle=False):    # wysokie lustro w złotej ramie
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,.1,0,2.6,1.4,.35,'p4mosc'); g.b(0,.1,.35,2.4,.4,3.9,'zloto'); g.b(0,.1,4.25,1.5,.4,.5,'zloto'); g.b(0,.1,4.75,.6,.4,.35,'p4mosj')
        g.b(0,-.08,.75,1.8,.14,3.1,'p4lus'); g.b(0,-.08,3.85,1.1,.14,.45,'p4lus'); g.b(-.4,-.16,2.6,.3,.06,1.,'papier'); g.b(-.05,-.16,2.3,.2,.06,.7,'papier'); g.b(.5,-.16,1.,.3,.06,1.2,'p4lusc')
        if pekle:
            for a,b,c,d in((0,2.4,1.6,.08),(.2,1.6,.08,1.6),(-.4,1.2,.08,1.2),(.45,2.8,.8,.08)): g.b(a,-.2,b,c,.06,d,'tusz')
def klepsydra(g,x,y,k=1.,rot=45,lezy=False):  # olbrzymia klepsydra ze złotym piaskiem
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,3.4,3.,.5,'p4mosc'); g.b(0,0,.5,3.,2.6,.25,'p4mosj'); g.b(0,0,6.05,3.,2.6,.25,'p4mosj'); g.b(0,0,6.3,3.4,3.,.5,'p4mosc'); g.b(0,0,6.8,1.6,1.4,.3,'p4mos')
        for a in(-1.35,1.35):
            for b in(-1.1,1.1): g.b(a,b,.75,.3,.3,5.3,'p4mos'); g.b(a,b,3.2,.44,.44,.4,'p4mosj')
        for z,w,h_ in((.75,2.3,.95),(1.7,2.1,.5),(2.2,1.5,.42),(2.62,.95,.36),(2.98,.55,.84),(3.82,.95,.36),(4.18,1.5,.42),(4.6,2.1,.5),(5.1,2.3,.95)): dysk(g,0,0,z,w,h_,'p4szkj')
        dysk(g,0,0,.78,2.38,.8,'zloto'); dysk(g,0,0,1.6,1.7,.5,'p4zlb','glow'); dysk(g,0,0,4.62,2.16,.34,'zloto'); dysk(g,0,0,4.2,1.56,.38,'zloto'); g.b(0,-.3,2.3,.16,.1,1.6,'p4zlb','glow'); g.b(-.7,-1.2,5.2,.3,.1,.7,'papier')
    g.swiatlo(x,y,5)
def luk(g,x,y,dl=9.,h=6.5,rot=0,c='p4kop'):   # łuk nad aleją
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1):
            g.b(q*dl/2,0,0,1.8,2.,.6,'p4murc'); g.b(q*dl/2,0,.6,1.4,1.6,h-1.6,'p4mur'); g.b(q*dl/2,0,h*.5,1.52,1.72,.3,c); g.b(q*(dl/2-1),0,h-1.8,1.,1.5,.6,'p4mur'); g.b(q*(dl/2-1.7),0,h-1.3,1.2,1.5,.5,'p4mur')
        g.b(0,0,h-1.,dl+1.8,1.7,1.,'p4mur'); g.b(0,0,h,dl+2.2,2.,.35,'p4murj'); g.b(0,-.88,h-.7,dl+1.,.1,.3,c); n=int(dl/1.4)
        for i in range(n+1): g.b(-dl/2+i*dl/n,0,h+.35,.6,1.6,.5,'p4murj' if i%2 else c)
        g.b(0,-.1,h-1.5,.1,.1,.6,'tusz'); g.b(0,-.1,h-2.3,.7,.7,.8,'p4zlb','glow'); g.b(0,-.1,h-1.5,.5,.5,.14,'p4mosj')
    g.swiatlo(x,y,4.4)
def fontanna(g,x,y,k=1.):                 # fontanna, w której woda zamieniła się w szkło
    g.obj(); dysk(g,x,y,0,6.4*k,.7,'p4murc'); dysk(g,x,y,.7,6.6*k,.25,'p4murj'); dysk(g,x,y,.62,5.4*k,.4,'p4szk'); dysk(g,x,y,.98,4.4*k,.08,'p4szkj'); dysk(g,x,y,1.,1.6*k,1.6,'p4mur'); dysk(g,x,y,2.6,3.2*k,.4,'p4kop'); dysk(g,x,y,3.,2.6*k,.15,'p4szkj','glow'); dysk(g,x,y,3.1,.8*k,1.4,'p4szkj'); dysk(g,x,y,4.4,1.4*k,.3,'p4szk')
    for i in range(8): r=math.radians(i*45); g.b(x+math.cos(r)*1.7*k,y+math.sin(r)*1.7*k,1.6,.32,.32,1.3,'p4szkj'); g.b(x+math.cos(r)*2.1*k,y+math.sin(r)*2.1*k,1.,.3,.3,1.1,'p4szk')
    g.swiatlo(x,y,6,'p4blask')
def astrolabium(g,x,y,k=1.):              # mosiężne kręgi obserwatorium
    g.obj()
    with g.at(x,y,0,0,k):
        dysk(g,0,0,0,4.6,.5,'p4murc'); dysk(g,0,0,.5,3.4,.5,'p4mur'); g.b(0,0,1.,.6,.6,1.,'p4mos')
        for i in range(16): r=math.radians(i*22.5); g.b(math.cos(r)*2.2,0,4.3+math.sin(r)*2.2,.75,.35,.5,'p4mosj'); g.b(0,math.cos(r)*1.9,4.3+math.sin(r)*1.9,.35,.7,.45,'zloto'); g.b(math.cos(r)*2.5,math.sin(r)*2.5,4.2+math.cos(r)*.7,.65,.65,.32,'p4mos')
        g.b(0,0,3.7,1.2,1.2,1.2,'p4ksi','glow'); g.b(0,0,3.5,.8,.8,1.6,'p4ksi','glow')
    g.swiatlo(x,y,6,'p4ksi')
def teleskop(g,x,y,k=1.,rot=0):
    g.obj()
    with g.at(x,y,0,rot,k):
        for a in(0,120,240):
            with g.at(0,0,0,a): g.b(.9,0,0,.3,.3,1.,'p4mosc'); g.b(.55,0,.9,.3,.3,1.,'p4mosc')
        g.b(0,0,1.8,.7,.7,.6,'p4mos')
        for i in range(6): g.b(-1.6+i*.7,0,2.1+i*.42,.9,.8+.06*i,.75+.06*i,'p4gra' if i%2 else 'p4mosj')
        g.b(2.4,0,4.7,.3,1.2,1.1,'p4mosj'); g.b(2.55,0,4.85,.12,.9,.8,'p4blask','glow'); g.b(-2.1,0,2.,.4,.5,.45,'p4mos')
def piec(g,x,y,k=1.,rot=0):               # piec szklarza z żarem i rurą
    g.obj()
    with g.at(x,y,0,rot,k):
        g.b(0,0,0,4.,3.4,.5,'p4murc'); g.b(0,.2,.5,3.4,2.8,2.2,'pterakc'); g.b(0,.2,2.7,2.8,2.3,.6,'pterakc'); g.b(0,.2,3.3,1.9,1.6,.5,'p4murc'); g.b(.5,.4,3.8,.9,.9,2.2,'p4murc'); g.b(.5,.4,6.,1.2,1.2,.3,'p4mur')
        g.b(0,-1.25,.7,1.5,.14,1.4,'tusz'); g.b(0,-1.3,.7,1.2,.14,.9,'czerj','glow'); g.b(0,-1.35,.7,.8,.14,.6,'p4zlb','glow'); g.b(1.75,.2,1.,.14,.9,.9,'p4zlb','glow')
        g.b(-2.6,-.9,0,1.1,1.1,1.,'p4mosc'); g.b(-2.6,-.9,1.,.8,.8,.7,'p4szk'); g.b(-2.6,-.9,1.7,.4,.4,.3,'p4szkj'); g.b(2.7,-1.2,0,.3,.3,3.,'p4mos'); g.b(2.7,-1.2,3.,.7,.7,.7,'p4zlb','glow')
    g.swiatlo(x,y-2.6*k,4.6)
def wieza_zegarowa(g,x,y,h=14.,k=1.):     # zawalona wieża z tarczą zegara
    g.obj()
    with g.at(x,y,0,0,k):
        g.b(0,0,0,5.4,5.4,1.,'p4murc'); g.b(0,0,1.,4.6,4.6,h-5.4,'p4mur'); g.b(0,0,3.,4.8,4.8,.35,'p4gra'); g.b(0,0,h-7.6,4.8,4.8,.3,'p4mosj'); g.b(0,0,h-4.4,5.2,5.2,.4,'p4murj')
        for a in(-1,1): g.b(a*1.9,-1.9,h-4.,1.,1.,1.1,'p4mur'); g.b(a*1.9,1.9,h-4.,1.,1.,2.2,'p4mur')
        g.b(1.9,1.9,h-1.8,1.1,1.1,.4,'p4murj'); g.b(-.4,.6,h-4.,2.,1.6,.7,'p4murc'); g.b(.4,.2,h-3.3,.9,.9,.6,'p4mos')
        z=h-6.
        for r_ in(0,1):
            f=(lambda a,d,zz,w,hh,c,t='plain':g.b(a,-2.3-d,zz,w,.16,hh,c,t)) if r_==0 else (lambda a,d,zz,w,hh,c,t='plain':g.b(2.3+d,a,zz,.16,w,hh,c,t))
            f(0,.05,z-1.35,2.,2.7,'zloto'); f(0,.07,z-1.,2.7,2.,'zloto'); f(0,.13,z-1.1,1.6,2.2,'p4ksi','glow'); f(0,.16,z-.8,2.2,1.6,'p4ksi','glow'); f(0,.24,z-.1,.24,.9,'tusz'); f(.35,.26,z-.1,.9,.24,'tusz')
            for a,b in((0,.95),(0,-1.05),(.9,0),(-.9,0)): f(a,.2,z+b-.05,.24,.24,'p4gra')
        okno(g,-1.,-2.35,1.4,.9,0); okno(g,1.1,-2.35,3.8,.8,0,False); okno(g,2.35,.6,1.6,.9,1)
    zaspa(g,x-1.6*k,y-3.*k,1.2); zaspa(g,x+3.*k,y-.8*k,1.1); g.swiatlo(x+3.4*k,y-3.4*k,5)
def kolo(g,x,y,r,z=0.,h=.5,rot=0,c='p4mos',zeby=None): # koło zębate leżące na ziemi
    n=zeby or max(8,int(r*5)); dysk(g,x,y,z,r*1.74,h,c); dysk(g,x,y,z+h,r*1.1,.1,'p4mosc'); dysk(g,x,y,z+h+.08,r*.5,.18,'p4mosj')
    for i in range(n):
        with g.at(x,y,z,rot+i*360/n): g.b(r,0,0,r*.34 if r<1.5 else .55,2*math.pi*r/n*.5,h-.05,c)
def kolo_stoi(g,x,y,r,z=0.,rot=0,c='p4mos',gr=.5):   # koło zębate oparte pionowo o ścianę
    n=max(10,int(r*4.4)); m=24
    with g.at(x,y,z,rot):
        for i in range(m): a=math.radians(i*360/m); g.b(math.cos(a)*r*.82,0,r*1.15+math.sin(a)*r*.82-.22*r,r*.38,gr,r*.44,c)
        for i in range(n): a=math.radians(i*360/n); g.b(math.cos(a)*r*1.05,0,r*1.15+math.sin(a)*r*1.05-.14*r,r*.26,gr*.9,r*.28,c)
        g.b(0,0,r*.42,r*.2,gr*.8,r*1.46,c); g.b(0,0,r*1.05,r*1.5,gr*.8,r*.2,c); g.b(0,-.06,r*.85,r*.6,gr*1.2,r*.6,'p4mosj'); g.b(0,-.1,r*1.,r*.26,gr*1.3,r*.28,'p4mosc')
def zebatka(g,x,y,r=2.,rot=0,c='p4mos'):  # wolno stojące koło (ozdoba warsztatu)
    g.obj(); kolo_stoi(g,x,y,r,0,rot,c); g.b(x,y,0,1.2,1.2,.4,'p4mosc')
def warsztat(g,x,y,rot=0):                # stół zegarmistrza: lampka, zegar bez dekla, śrubokręty
    g.obj()
    with g.at(x,y,0,rot):
        for p in(-1.9,1.9): g.b(p,0,0,.4,1.4,1.3,'p4warc')
        g.b(0,0,1.3,4.6,1.9,.24,'p4mosc'); g.b(-1.2,0,1.54,1.2,1.2,.3,'p4mosj'); g.b(-1.2,0,1.84,.9,.9,.08,'p4ksi','glow'); g.b(-1.2,.1,1.92,.1,.5,.05,'tusz'); g.b(-1.05,0,1.92,.4,.1,.05,'tusz')
        g.b(.6,.3,1.54,.5,.5,.12,'p4mos'); g.b(.6,.3,1.66,.14,.14,1.1,'p4mos'); g.b(.6,0,2.66,.7,.7,.3,'p4kop'); g.b(.6,0,2.5,.44,.44,.18,'p4zlb','glow'); kolo(g,1.5,-.3,.42,1.54,.16); g.b(1.7,.5,1.54,.8,.14,.12,'stalj'); g.b(-.2,-.6,1.54,.6,.12,.1,'stalj')
    g.swiatlo(x,y-1.5,4.2)
def regal(g,x,y,h=5.,rot=0):              # regał pełen zegarów, każdy pokazuje inną godzinę
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,.3,0,3.6,1.1,h,'p4warc'); n=int(h//1.5)
        for i in range(n):
            g.b(0,-.3,.2+i*1.5,3.4,.3,.14,'p4mosc')
            for q in(-1.05,0,1.05):
                k=g.los(['zegar','zegar','butla','klepsydra','kolo'])
                if k=='zegar': c=g.los(['zloto','p4kop','p4mosj','pterak']); g.b(q,-.32,.34+i*1.5,.8,.36,.9,c); g.b(q,-.52,.48+i*1.5,.56,.08,.56,'p4ksi','glow' if g.R()<.5 else 'plain'); g.b(q,-.58,.72+i*1.5,.08,.05,.26,'tusz'); g.b(q+.1,-.58,.72+i*1.5,.24,.05,.08,'tusz')
                elif k=='butla': a,b=g.los(SZKLO); g.b(q,-.32,.34+i*1.5,.5,.4,.55,a); g.b(q,-.32,.89+i*1.5,.22,.22,.3,b)
                elif k=='kolo': g.b(q,-.4,.4+i*1.5,.8,.2,.4,'p4mos'); g.b(q,-.4,.34+i*1.5,.4,.2,.8,'p4mos'); g.b(q,-.52,.62+i*1.5,.24,.1,.24,'p4mosc')
                else: g.b(q,-.32,.34+i*1.5,.6,.4,.12,'p4mosj'); g.b(q,-.32,.46+i*1.5,.4,.3,.3,'zloto'); g.b(q,-.32,.76+i*1.5,.18,.2,.12,'p4szkj'); g.b(q,-.32,.88+i*1.5,.4,.3,.3,'p4szkj'); g.b(q,-.32,1.18+i*1.5,.6,.4,.12,'p4mosj')
        g.b(0,.3,h,3.9,1.3,.25,'p4mosc')
def wahadlo(g,x,y,h=7.):                  # stojący zegar szafkowy z wahadłem
    g.obj(); g.b(x,y,0,2.4,1.8,.6,'p4mosc'); g.b(x,y,.6,1.8,1.4,h-3.4,'p4warj'); g.b(x,y-.72,.9,1.2,.1,h-4.2,'p4ton'); g.b(x,y-.8,1.4,.12,.1,h-5.,'p4mosj'); g.b(x-.1,y-.84,1.1,.7,.12,.7,'zloto'); g.b(x+.92,y,1.4,.1,.8,h-5.4,'p4mos')
    g.b(x,y,h-2.8,2.3,1.7,2.2,'p4mosc'); g.b(x,y-.86,h-2.6,1.7,.12,1.7,'zloto'); g.b(x,y-.93,h-2.4,1.3,.12,1.3,'p4ksi','glow'); g.b(x,y-1.,h-1.8,.12,.08,.6,'tusz'); g.b(x+.2,y-1.,h-1.8,.5,.08,.12,'tusz'); g.b(x,y,h-.6,1.7,1.3,.5,'p4mos'); koniec(g,x,y,h-.1,.5); g.swiatlo(x,y-1.8,3.4)
def rura(g,x,y,dl=5.,rot=0):              # mosiężna rura z zaworem przy ścianie
    g.obj()
    with g.at(x,y,0,rot): g.b(0,0,.5,dl,.6,.6,'p4mos'); g.b(-dl/2,0,0,.7,.7,2.6,'p4mos'); g.b(dl/2,0,0,.7,.7,1.8,'p4mos'); g.b(-dl/2,0,1.9,.9,.9,.3,'p4mosj'); g.b(0,-.4,.4,.8,.3,.8,'czerc'); g.b(0,-.1,.4,.9,.8,.2,'p4mosj'); g.b(dl/4,0,.4,.3,.8,.8,'p4mosj')
# ściany podziemi: skała, stare tryby, regały
def skala(g,x,y,h):
    h=min(h,g.los([4.2,5.,5.8])); g.obj(); x,y=round(x),round(y); c=g.los(['mrokj','mrokj','mrok']); g.b(x,y,0,3.,2.6,h*.5,c); g.b(x-.2,y+.2,h*.5,2.3,2.1,h*.3,c); g.b(x+.1,y+.3,h*.8,1.3,1.3,h*.2,'p4gra')
    if g.R()<.5: g.b(x+.6,y-1.35,h*.2,.8,.2,.5,'p4szk'); g.b(x+1.52,y,h*.35,.2,.6,.5,'p4blask','glow')
def skala_zeb(g,x,y,h): h=min(h,5.4); skala(g,x,y,h); kolo_stoi(g,round(x),round(y)-1.5,min(1.7,h*.32),.2,0,g.los(['p4mos','p4mosc','p4mosj']),.3)
def sciana_zegarow(g,x,y,h):              # kawałek ściany z desek, na niej zegary i rury
    h=min(h,5.2); g.obj(); x,y=round(x),round(y); g.b(x,y,0,3.6,3.4,h,'p4warc'); g.b(x,y,h,3.9,3.7,.3,'p4mosc'); g.b(x,y,.0,3.8,3.6,.5,'p4mosc')
    for a,b in((-.9,h*.52),(.85,h*.3),(.7,h*.66)):
        c=g.los(['zloto','p4kop','p4mosj','pterak']); g.b(x+a,y-1.78,b,1.1,.16,1.1,c); g.b(x+a,y-1.86,b+.16,.8,.12,.8,'p4ksi','glow'); g.b(x+a,y-1.93,b+.5,.1,.1,.34,'tusz'); g.b(x+a+.12,y-1.94,b+.5,.36,.1,.1,'tusz')
    g.b(x+1.86,y,h*.4,.16,1.6,1.6,'p4mos'); g.b(x+1.94,y,h*.4+.3,.14,1.,1.,'p4ksi','glow'); g.b(x+2.02,y,h*.4+.75,.1,.1,.4,'tusz'); g.b(x+1.9,y+1.2,0,.36,.36,h*.8,'p4mos')
def kamien(g,x,y,k=1.): g.kamien(x,y,k,('mrokj','p4gra'))
CYF={1:'I',2:'II',3:'III',4:'IV',5:'V',6:'VI',7:'VII',8:'VIII',9:'IX',10:'X',11:'XI',12:'XII'}
def cyfra(g,x,y,n,rot,k=1.,c='zloto',kind='plain'):     # rzymska cyfra płasko na ziemi, czubkiem na zewnątrz
    g.obj(.3); t=CYF[n]; W=dict(I=.55,V=1.15,X=1.15); sz=sum(W[q] for q in t); u=-sz/2
    with g.at(x,y,0,rot,k):
        for q in t:
            m=u+W[q]/2; u+=W[q]
            if q=='I': g.b(m,0,0,.26,2.2,.06,c,kind)
            else:
                for e in(-1,1):
                    with g.at(m+(e*.27 if q=='V' else 0),0,.004*(e+1),-e*(14.5 if q=='V' else 23)): g.b(0,0,0,.26,2.3,.06,c,kind)
def ziemia(g,x,y):
    q=(int(x+200)//2+int(y+200)//2)%2; l=g.litera(x,y)
    if l in'xy':                          # warsztat: deski i mosiężne listwy
        if int(x+200)%8==0: return 'p4mosc',.1
        return ('p4war','p4warc','p4war','p4warj')[(int(y+200)//2+int(x+200)//8*2)%4 if (int(x+200)*7+int(y+200)//2*13)%11 else 3],.1
    if l=='r':
        d=math.hypot(x-AX,y-AY)
        if d<4.6: return 'p4mozc' if q else 'p4moz',.1
        if 14.2<d<18.6: return 'p4nocj',.1
        if d<=14.2: return ('p4noc' if q else 'p4nocc'),0.
        if d<20: return 'p4moz',.1
        return ('p4noc' if q else 'p4nocc'),0.
    if l=='i':                            # gwiazda z mozaiki
        dx,dy=abs(x-IX),abs(y-IY); d=math.hypot(dx,dy)
        if max(dx,dy)<6 or dx+dy<8.5:
            return ('p4mozj' if max(dx,dy)<6 and dx+dy<8.5 else 'p4mozc' if q else 'p4moz'),.1
        if 11.5<d<13: return 'p4mozj',.1
    if g.odSzlaku(x,y)<1.7: return ('p4moz','p4mozc','p4moz','p4mozj')[(int(x+200)*5+int(y+200)*3)%7%4],.1
    s=g.szum(x,y)
    if s>.5: return ('p4wydc' if s<.72 else 'p4wyd'),0.
    if s<-.62: return ('p4mozc' if q else 'p4moz'),.1
    if s>.34 and q: return 'p4nocj',0.
    return ('p4noc' if q else 'p4nocc'),0.
def spod(g,x,y):
    q=(int(x+200)//2+int(y+200)//2)%2
    if pod(x,y): return 'p4ton' if q else 'mrokc'
    return 'p4wydc' if g.szum(x,y)>.45 else 'p4spod' if q else 'p4spodc'
def wejscie(g,x,y):                       # brama miasta: dwa minarety i łuk ze szkła
    d=2. if x==y==0 else 3.4            # w atlasie słupy stoją między kratkami, żeby losowa mapa miała przejście z boku
    luk(g,x,y+d,9.4,7.6,0,'p4gra'); g.obj()
    for q in(-1,1): czasza(g,x+q*4.7,y+d,8.1,2.6,KOP[0 if q>0 else 1],.8,False)
    czasza(g,x,y+d,8.3,3.4,('p4fio','p4fioj'),1.,False)
    for q in(-1,1): latarnia(g,x+q*6.2,y-1.4,"p4blask"); g.zajmij(x+q*6.2,y-1.4,1.2)
def drobne(g):
    K=g.kratka
    def st(f,i,j,r,*a):
        x,y=K(i,j); f(g,x,y,*a); g.zajmij(x,y,r)
    def moze(f,i,j,r,*a):
        x,y=K(i,j)
        if g.wolne(x,y,r*.55): f(g,x,y,*a); g.zajmij(x,y,r)
    # promienie księżyca: soczewka świeci na lustro, które obraca kotek (miejsca luster są też w Pus4.luau, tabela PROM)
    for i,j in((5,16),(5,13),(28,12),(28,15),(28,5)): x,y=K(i,j); dysk(g,x,y,0,3.2,.08,'p4mosj'); dysk(g,x,y,.08,2.4,.05,'p4moz'); g.zajmij(x,y,1.5)
    for i,j in((12.5,23.4),(33,12.4),(28,10),(27,7.6)): g.zajmij(*K(i,j),3.)
    for i,j in((9.1,16),(24.9,12),(32.1,5)): st(soczewka,i,j,1.8,.95,90)
    # tarcza zegara słonecznego: dwanaście godzin, kreski minut, cztery kolumny i widownia lamp
    for n in range(1,13):
        rot=225-30*n; a=math.radians(rot-90); X,Y=AX+math.cos(a)*16.4,AY+math.sin(a)*16.4; cyfra(g,X,Y,n,rot+180,1.35)
        g.obj(.3)
        with g.at(AX,AY,0,rot-90): g.b(10.4,0,0,6.4,.22,.05,'p4mosj')
        for m in(1,2,3,4):
            with g.at(AX,AY,0,rot-90+m*6): g.b(19.,0,0,.9,.2,.05,'p4zlb')
    for i in range(24):
        with g.at(AX,AY,0,i*15): g.b(4.9,0,0,.3,1.1,.06,'zloto')
    for a in(0,90,180,270): X,Y=AX+math.cos(math.radians(a))*10,AY+math.sin(math.radians(a))*10; kolumna(g,X,Y,4.2); g.zajmij(X,Y,2)
    for i,j,c in((14.1,21.3,'p4blask'),(17,19.1,'p4zlb'),(21.4,19.4,'p4blask'),(24,21.6,'p4zlb'),(24.1,26.6,'p4blask')): moze(latarnia,i,j,1.2,c)
    # plac mozaiki: środek wolny, rzeczy przy brzegu
    moze(klepsydra,14,11.9,2.6,.85); moze(kolumna,13.1,16.3,1.6,3.4,False); moze(kolumna,22,16.2,1.6,3.,False); moze(kolumna,22.1,11.7,1.6,4.); moze(kolumna,14.2,17.2,1.5,2.4,False)
    # brama
    moze(palma,8.2,6.1,1.4,6.); moze(dzban,2.2,5.6,1.,1.1); moze(gruz,8.1,3.2,1.5,1.1); moze(latarnia,9.2,3.5,1.)
    # zaułek lamp
    st(stragan,10.6,1.2,2.8,0,3,'lampy'); moze(lampiony,11,6.1,1.,9.,0,3.4)
    # targ
    st(stragan,17.5,1.3,3.,0,0); st(stragan,14,1.25,3.,0,1,'kostki'); st(stragan,21,4,2.8,90,2,'lampy') ; moze(stragan_lezy,19.6,7.4,3.2,30,1)
    for i,j,r,c in((16.3,6.2,12,0),(18.6,3.2,90,1),(14.6,4.9,-8,2),(20,5.9,60,3)): x,y=K(i,j); dywan(g,x,y,r,1.,c)
    for i,j in((13.2,5.9),(15.3,8.1),(21.2,6.9),(17.2,8.2)): moze(dzban,i,j,1.1,1.1)
    moze(lampiony,17,5.6,.5,11.,90,4.2)
    # kopuły
    st(kopula,26.1,.55,4.,8.,KOP[0],1.2); st(kopula,29.7,.25,5.,10.,KOP[1],1.4); st(minaret,32.9,1.9,2.,12.5,KOP[3]); moze(kopula,31.6,7.4,2.6,4.4,KOP[2],.7); moze(kopula,25.4,7.4,2.4,3.8,KOP[3],.7); moze(latarnia,26.4,6.2,1.); moze(palma,32.4,3.6,1.3,5.6)
    # obserwatorium
    st(astrolabium,35.2,.95,3.4,1.05); moze(teleskop,37.2,4.6,2.,.95,200); moze(soczewka,37,6.6,1.8,.8,45)
    # aleja łuków
    for j in(8.6,11.2): x,y=K(5,j); luk(g,x,y,12.6,6.6,0,'p4kop' if j<9 else 'p4fio'); [g.zajmij(x+q*6.3,y,1.4) for q in(-1,1)]
    # podwórko szklarzy
    st(piec,10,8,3.,1.05); moze(banki,8.6,8.7,1.5,1.); moze(banki,12.3,10.6,1.4,.9); moze(banki,10,12.2,1.2,.8,3)
    # ogród za murem: szklane drzewa
    moze(drzewo_szklane,25.4,8.4,1.5,6.2,SZKLO[1]); moze(drzewo_szklane,22,8.5,1.4,5.6,SZKLO[0]); moze(drzewo_szklane,25.3,10.4,1.4,4.6,SZKLO[3]); x,y=K(24,9.3); g.swiatlo(x,y,6,'p4fioj')
    # ogród luster
    st(lustro,2.1,12.7,1.8,1.1,90); moze(lustro,9.2,12.7,1.8,1.05,30,True); moze(lustro,1.9,16.2,1.8,1.05,90); moze(lustro,3.3,17.9,1.8,.95,0,True); moze(lustro,8.6,18,1.6,.9,45)
    # dziedziniec klepsydr
    st(klepsydra,30.5,9.5,2.6,1.1); st(fontanna,29.5,13.5,2.6,.7); moze(klepsydra,32,15.4,2.4,.75); moze(klepsydra,25,15.6,2.2,.62)
    # wieża zegarowa
    st(wieza_zegarowa,38.1,9.2,4.,14.5,1.05); moze(gruz,37.2,14.2,1.6,1.3); moze(gruz,34.2,15.2,1.4,1.)
    # szklany sad: drzewa przy brzegach, środek wolny
    for i,j,h,c in((2.2,22.6,6.6,0),(1.7,24.8,7.,1),(9.8,21.6,6.,3),(10.8,26.6,5.,1),(8.6,28.7,4.4,0),(3.4,28.8,4.6,3),(2.1,26.6,5.4,1),(7.2,21,5.6,0),(11.1,22.7,5.2,3)): moze(drzewo_szklane,i,j,1.4,h,SZKLO[c])
    x,y=K(6,25); g.swiatlo(x,y,9,'p4fioj'); moze(palma,5.4,29.3,1.3,3.6)
    # warsztat zegarmistrza
    st(zebatka,32.4,21.3,2.6,2.3,0); st(regal,35.2,21.2,2.4,5.4); moze(warsztat,34.6,22.4,2.6); st(wahadlo,37.7,23.4,1.6,6.6); moze(regal,29.7,24.6,2.,4.6,90); moze(rura,36,26.4,2.,4.,0); moze(zebatka,30.4,26.3,1.8,1.4,40,'p4mosc')
    for i,j,r in((33,25.2,1.6),(35.4,24.3,1.),(31.6,24.9,.8)): x,y=K(i,j); g.obj(.3); kolo(g,x,y,r,0,.07); g.zajmij(x,y,r*.5)
    moze(klepsydra,32.2,28.4,1.8,.6); moze(banki,36.3,29.1,1.2,.8); x,y=K(34,24); g.swiatlo(x,y,8); x,y=K(34,28.6); g.swiatlo(x,y,5,'p4blask')
    nad=lambda x,y:not pod(x,y); nie=lambda x,y:nad(x,y) and g.litera(x,y)!='r' and g.odSzlaku(x,y)>2.3 and not (g.litera(x,y)=='i' and math.hypot(x-IX,y-IY)<11)
    g.rozrzuc(20,lambda g,x,y:gruz(g,x,y,g.los([.7,.9,1.1])),1.3,4,nie); g.rozrzuc(16,lambda g,x,y:wydma(g,x,y,g.los([.8,1.1])),1.8,4,nie); g.rozrzuc(16,lambda g,x,y:iglice(g,x,y,g.los([1.6,2.2,2.8])),1.1,4,nie); g.rozrzuc(16,lambda g,x,y:dzban(g,x,y,g.los([.8,1.]),None,g.R()<.35),1.,4,nie); g.rozrzuc(9,lambda g,x,y:latarnia(g,x,y,g.los(['p4zlb','p4blask']),3.6),1.,7,nie); g.rozrzuc(9,lambda g,x,y:banki(g,x,y,.8),1.1,5,nie)
    g.rozrzuc(60,lambda g,x,y:zylka(g,x,y,g.los([2.4,3.2,4.8]),g.los([0,90,45,20])),1.2,1.,lambda x,y:nad(x,y) and g.litera(x,y) not in'r'); g.rozrzuc(150,lambda g,x,y:odlamki(g,x,y,g.los([.7,1.,1.2])),.5,.9,lambda x,y:nad(x,y) and math.hypot(x-AX,y-AY)>20 and math.hypot(x-IX,y-IY)>9)
    g.rozrzuc(8,lambda g,x,y:(g.obj(.3),kolo(g,x,y,g.los([.4,.6]),0,.08)),.6,1.5,lambda x,y:pod(x,y))
WOLNE=[(26.1,.55,5.),(29.7,.25,6.),(32.9,1.9,2.6),(35.2,.95,4.),(10.6,1.5,3.2),(17.5,1.3,3.4),(14,1.25,3.4),(21,4,2.6),(10,8,3.),(30.5,9.5,3.2),(28.6,9.8,3.4),(38.1,9.2,4.),(2.1,12.7,2.),(32.4,21.3,3.),(35.2,21.2,3.),(37.7,23.4,2.),(34,27,1.),(4,3,8.)]    # tu stoją duże rzeczy, więc ściana miasta się odsuwa
def sciana(f,dol=None):                   # w mieście domy i szkło, pod ziemią skała i tryby
    def d(g,x,y,h):
        if any(math.hypot(x-g.kratka(i,j)[0],y-g.kratka(i,j)[1])<r for i,j,r in WOLNE): return
        if pod(x,y): (dol or skala)(g,x,y,h)
        else: f(g,x,y,h)
    return d
def z_blask(f): return lambda g,x,y,h:(f(g,x,y,h),g.swiatlo(x+1.4,y-1.6,3.4,g.los(['p4zlb','p4blask','p4fioj'])) if g.R()<.2 else None)
BIOM=dict(ziemia=ziemia,spod=spod,wejscie=wejscie,drobne=drobne,fuga='p4fuga',kreska='p4nocj',rozstaw=4.1,prog=4.6,
    drzewa=[(w,sciana(z_blask(f),d)) for w,f,d in((2.6,lambda g,x,y,h:dom(g,x,y,min(h,g.los([4.6,5.4,6.4]))),sciana_zegarow),(2.2,lambda g,x,y,h:dom(g,x,y,min(h,g.los([6.4,7.4,8.4])),3.2,h>6.2),skala_zeb),(1.3,lambda g,x,y,h:minaret(g,x,y,min(h,g.los([8.,10.,12.]))) if h>7.6 else palma(g,x,y,min(h,6.)),sciana_zegarow),(1.3,lambda g,x,y,h:kopula(g,x,y,min(4.6,h*.72),None,.8),skala_zeb),(1.5,lambda g,x,y,h:drzewo_szklane(g,x,y,min(h,g.los([5.4,6.4,7.4]))),sciana_zegarow),(1.,lambda g,x,y,h:palma(g,x,y,min(h,g.los([5.4,6.4,7.4]))),skala))],
    niskie=[(w,sciana(f,lambda g,x,y,h:kamien(g,x,y,min(h/1.3,g.los([.8,1.,1.2]))))) for w,f in((1.8,lambda g,x,y,h:gruz(g,x,y,min(h/1.2,g.los([.8,1.,1.2])))),(1.6,lambda g,x,y,h:iglice(g,x,y,min(2.6,h*1.3))),(1.8,lambda g,x,y,h:wydma(g,x,y,min(1.2,.5+h*.4))),(1.,lambda g,x,y,h:dzban(g,x,y,min(1.1,h*.7),None,g.R()<.3)),(.8,lambda g,x,y,h:banki(g,x,y,min(1.,h*.6))),(.8,lambda g,x,y,h:mur(g,x,y,min(2.4,h*1.2))))])
# ---------- atlas: rzeczy na losowe mapy poziomów 1 (dzielnica szklarzy) i 2 (nocny bazar) ----------
def butla(g,x,y,k=1.,co='statek',c=0):    # olbrzymia butla, a w niej ktoś zamknął kawałek świata
    a,b=SZKLO[c%4]; g.obj()
    for z,w,h_ in((0,2.6,.3),(.3,3.,1.9),(2.2,2.7,.35),(2.55,2.1,.3),(2.85,1.4,.3)): dysk(g,x,y,z*k,w*k,h_*k,a if z<.3 else b)
    dysk(g,x,y,3.15*k,.95*k,1.1*k,b); dysk(g,x,y,3.75*k,1.12*k,.2*k,'p4mosj'); dysk(g,x,y,4.25*k,.8*k,.5*k,'p4mosc')
    f=lambda u,z,w,h_,q:(g.b(x+u*k,y-1.52*k,z*k,w*k,.12,h_*k,q),g.b(x+1.52*k,y+u*k,z*k,.12,w*k,h_*k,q))
    if co=='statek': f(0,.55,1.3,.28,'p4mosc'); f(0,.4,.9,.2,'p4mosc'); f(0,.8,.1,1.05,'p4mosc'); f(.3,.95,.5,.75,'papier'); f(-.28,.95,.4,.5,'czer'); f(0,.32,1.4,.12,'p4szkc')
    elif co=='ksiezyc': f(0,.8,.9,.9,'p4ksi'); f(.18,1.,.6,.6,b); f(-.5,1.5,.14,.14,'papier'); f(.5,.6,.14,.14,'papier'); f(.45,1.7,.12,.12,'papier')
    elif co=='palma': f(0,.35,1.4,.3,'p4wyd'); f(0,.6,.14,.9,'p4mosc'); f(0,1.45,1.1,.18,'p4kop'); f(-.45,1.25,.2,.24,'p4kop'); f(.45,1.25,.2,.24,'p4kop'); f(0,1.6,.6,.16,'p4kopj')
    else: f(0,.35,1.5,.3,'p4wyd'); f(0,.65,.9,.7,'p4mur'); f(0,1.35,.7,.2,'p4kop'); f(0,1.55,.4,.2,'p4kop'); f(0,.65,.26,.4,'tusz'); f(-.55,.65,.24,1.1,'p4mur'); f(-.55,1.75,.16,.2,'zloto')
    g.b(x-.9*k,y-1.53*k,1.3*k,.22*k,.1,.7*k,'papier')
def szyby(g,x,y,rot=0):                   # stojak z taflami kolorowego szkła
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1.5,1.5): g.b(q,0,0,.3,2.2,.3,'p4mosc'); g.b(q,.7,.3,.28,.28,2.7,'p4mos')
        g.b(0,.7,2.7,3.3,.3,.26,'p4mosj'); g.b(0,0,.3,3.2,1.6,.14,'p4mosc')
        for i,(c,h,u) in enumerate((('p4szkj',2.,-.3),('p4fioj',2.3,.25),('p4kopj',1.7,-.1),('p4zlb',1.3,.5))): g.b(u,.5-i*.4,.44,2.1-.2*i,.14,h,c); g.b(u-.5,.42-i*.4,.44+h*.5,.2,.06,h*.35,'papier')
def witraz(g,x,y,h=4.2,wz=0,rot=0):       # stojące okno z witrażem w mosiężnej ramie
    g.obj(); K=[('p4szk','p4fioj','p4zlb'),('czerj','p4zlb','p4szkj'),('p4kopj','p4ksi','p4fio')][wz%3]
    with g.at(x,y,0,rot):
        g.b(0,0,0,3.4,1.2,.4,'p4murc'); g.b(0,0,.4,3.,.5,h-1.3,'p4mosc'); g.b(0,0,h-.9,2.2,.5,.6,'p4mosc'); g.b(0,0,h-.3,1.2,.5,.4,'p4mosc'); g.b(0,0,h+.1,.4,.4,.5,'zloto')
        n=int((h-1.5)/.62)
        for j in range(n):
            for i in range(4): g.b(-1.02+i*.68,-.22,.6+j*.62,.58,.14,.52,K[(i*(wz+1)+j*2+(i*j)%2)%3],'glow' if (i+j)%3==0 else 'plain')
        g.b(0,-.22,.6+n*.62,1.5,.14,.5,K[1],'glow'); g.b(0,-.3,.6+n*.31-.3,.9,.1,.9,K[2]); g.b(0,-.34,.6+n*.31-.05,.45,.1,.4,'papier')
    g.swiatlo(x,y-1.2,3.4,'p4blask')
def hutaw(g,x,y,k=1.):                    # wielka huta: kopuła pieca z trzema paszczami i kominem
    g.obj(); dysk(g,x,y,0,8.6*k,.7*k,'p4murc'); dysk(g,x,y,.7*k,7.8*k,2.6*k,'pterakc'); dysk(g,x,y,2.2*k,8.*k,.3*k,'p4mosj'); dysk(g,x,y,3.3*k,7.*k,1.*k,'pterakc'); dysk(g,x,y,4.3*k,5.6*k,.9*k,'pterak'); dysk(g,x,y,5.2*k,4.*k,.7*k,'pterakc')
    g.b(x+.5*k,y+.6*k,5.6*k,2.2*k,2.2*k,5.2*k,'p4murc'); g.b(x+.5*k,y+.6*k,8.*k,2.36*k,2.36*k,.3*k,'p4mos'); g.b(x+.5*k,y+.6*k,10.6*k,2.8*k,2.8*k,.5*k,'p4mur'); g.b(x+.5*k,y+.6*k,11.1*k,1.5*k,1.5*k,.2*k,'czerj','glow')
    for f in(0,1):
        w=(lambda u,d,z,a,h_,c,t='plain':g.b(x+u*k,y-(3.86+d)*k,z*k,a*k,.2*k,h_*k,c,t)) if f==0 else (lambda u,d,z,a,h_,c,t='plain':g.b(x+(3.86+d)*k,y+u*k,z*k,.2*k,a*k,h_*k,c,t))
        w(0,.05,.7,2.6,2.2,'p4mos'); w(0,.12,.8,2.1,1.8,'tusz'); w(0,.18,.8,1.8,1.2,'czer','glow'); w(0,.24,.8,1.3,.8,'czerj','glow'); w(0,.3,.8,.7,.5,'p4zlb','glow')
    for q in(-1,1): g.b(x+q*2.9*k,y-3.*k,.7*k,.5*k,.5*k,3.6*k,'p4mos'); g.b(x+q*2.9*k,y-3.*k,4.3*k,.9*k,.9*k,.3*k,'p4mosj')
    g.swiatlo(x+.4,y-5.4*k,5.4,'swiatlo'); g.swiatlo(x+5.4*k,y-.4,5.)
def stolszkl(g,x,y,rot=0):                # stół szklarza: kot ze szkła, lampka, piszczel
    g.obj()
    with g.at(x,y,0,rot):
        for p in(-1.7,1.7): g.b(p,0,0,.4,1.5,1.2,'p4mosc')
        g.b(0,0,1.2,4.2,1.9,.24,'p4mos'); g.b(-1.1,0,1.44,.8,.6,.7,'p4szkj'); g.b(-1.1,-.15,2.14,.75,.65,.55,'p4szk'); g.b(-1.35,-.15,2.69,.2,.3,.25,'p4szkj'); g.b(-.85,-.15,2.69,.2,.3,.25,'p4szkj'); g.b(.9,.4,1.44,.5,.5,1.1,'p4fioj'); g.b(.9,.4,2.54,.22,.22,.4,'p4szkj'); g.b(1.5,-.3,1.44,.4,.4,.5,'p4kopj'); g.b(.1,-.6,1.44,2.6,.14,.14,'stalj'); g.b(1.5,-.6,1.4,.4,.3,.3,'p4zlb','glow')
def namiot(g,x,y,k=1.,c=0):               # pasiasty namiot bazaru, wejście rozchylone na -y
    a,b=PASY[c%4]; g.obj()
    for i in range(6): z=a if i%2==0 else b; g.b(x+(-2.5+i)*k,y,0,1.*k,5.6*k,3.1*k,z)
    for i in range(6): z=b if i%2==0 else a; g.b(x+2.95*k,y+(-2.3+i*.92)*k,0,.2*k,.92*k,3.08*k,z)
    for j,(s,z,h_) in enumerate(((6.6,3.1,.5),(5.4,3.6,.7),(4.,4.3,.7),(2.6,5.,.7),(1.3,5.7,.7))):
        n=6 if j<3 else 4 if j<4 else 2
        for i in range(n): g.b(x+(-s/2+s/n*(i+.5))*k,y,z*k,s/n*k,s*.94*k,h_*k,a if (i+j)%2==0 else b)
    for i in range(11): g.b(x+(-3.3+i*.66)*k,y-3.12*k,2.75*k,.6*k,.16*k,.55*k,b if i%2 else a); g.b(x+3.32*k,y+(-3.05+i*.61)*k,2.75*k,.16*k,.56*k,.55*k,b if i%2 else a)
    g.b(x,y,6.4*k,.24*k,.24*k,.9*k,'p4mos'); g.b(x+.45*k,y,6.9*k,.9*k,.12*k,.45*k,'zloto')
    g.b(x-.4*k,y-2.86*k,0,1.9*k,.16*k,2.5*k,'tusz'); g.b(x-.4*k,y-2.9*k,0,1.2*k,.16*k,1.6*k,'p4zlb','glow'); g.b(x-1.5*k,y-3.*k,0,.5*k,.4*k,2.7*k,b); g.b(x+.7*k,y-3.*k,0,.5*k,.4*k,2.7*k,b)
    g.swiatlo(x-.4*k,y-4.4*k,3.8)
def kosz(g,x,y,k=1.,c=None,co=None):      # wiklinowy kosz: zamknięty, z wężem albo z szablami
    c=c or g.los(['czer','p4kop','p4fio']); g.obj()
    for z,w,q in((0,1.7,'p4mosc'),(.25,2.,'p4mos'),(.55,2.2,'p4mosj'),(.85,2.3,'p4mos'),(1.15,2.2,'p4mosj'),(1.45,2.,'p4mos')): dysk(g,x,y,z*k,w*k,.3*k,q)
    dysk(g,x,y,.78*k,2.36*k,.16*k,c)
    if co=='waz':
        dysk(g,x,y,1.75*k,1.7*k,.08*k,'tusz'); g.b(x,y,1.5*k,.5*k,.5*k,1.7*k,'zielj'); g.b(x,y-.2*k,3.2*k,.5*k,.7*k,.5*k,'zielj'); g.b(x,y-.1*k,2.4*k,1.1*k,.34*k,1.,'ziel'); g.b(x,y-.3*k,2.6*k,.5*k,.2*k,.7*k,'p4zlb')
        for q in(-1,1): g.b(x+q*.18*k,y-.58*k,3.42*k,.14*k,.08,.18*k,'tusz')
        g.b(x,y-.66*k,3.22*k,.1*k,.3*k,.08*k,'czer')
    else:
        dysk(g,x,y,1.75*k,2.2*k,.22*k,'p4mosc'); dysk(g,x,y,1.97*k,1.7*k,.24*k,'p4mos'); dysk(g,x,y,2.2*k,.6*k,.3*k,c)
        if co=='szable':
            for r in(20,140,250):
                with g.at(x,y,.7*k,r): g.b(1.5*k,0,.1*k,1.1*k,.14*k,.3*k,'stalj'); g.b(2.1*k,0,-.1*k,.18*k,.6*k,.7*k,'zloto'); g.b(2.4*k,0,.1*k,.5*k,.24*k,.26*k,'czerc')
def loze(g,x,y,rot=0):                    # łoże z gwoździ z poduszką
    g.obj()
    with g.at(x,y,0,rot):
        g.b(0,0,0,4.4,2.4,.5,'p4mosc'); g.b(0,0,.5,4.6,2.6,.22,'p4mos')
        for a in range(8):
            for b in range(4): g.b(-1.9+a*.55,-.9+b*.6,.72,.16,.16,.5,'stalj')
        g.b(1.8,0,.9,1.,1.7,.5,'czerc'); g.b(1.8,0,1.4,.7,1.3,.16,'czer'); g.b(-2.3,0,.72,.24,2.6,1.1,'p4mosc')
def sznur(g,x,y,rot=0,c=0):               # dywany suszą się na sznurze
    g.obj()
    with g.at(x,y,0,rot):
        for q in(-1,1): g.b(q*3.1,0,0,.6,.6,.3,'p4mosc'); g.b(q*3.1,0,.3,.26,.26,3.6,'p4mos'); g.b(q*3.1,0,3.9,.44,.44,.2,'p4mosj')
        g.b(0,0,3.6,6.2,.1,.1,'tusz')
        for i,(u,w,h_) in enumerate(((-1.75,2.4,2.5),(1.1,2.7,2.9))):
            a,b,d=(('czerc','zloto','p4gra'),('p4fio','p4zlb','p4kop'),('p4gra','p4mosj','czerc'),('p4kop','papier','p4fio'))[(c+i)%4]
            g.b(u,0,3.7-h_,w,.2,h_,a); g.b(u,-.1,3.9-h_,w-.5,.08,h_-.45,b); g.b(u,-.14,4.05-h_,w-.8,.08,h_-.75,d); g.b(u,-.18,3.55-h_/2,.7,.08,.7,b); g.b(u,-.22,3.7-h_/2,.35,.08,.35,a)
            for e in range(int(w/.4)): g.b(u-w/2+.2+e*.4,0,3.5-h_,.2,.14,.24,b)
def herbata(g,x,y,rot=0,c=0):             # niski stolik z czajnikiem, dookoła poduszki
    g.obj(); dysk(g,x,y,0,1.2,.5,'p4mosc'); dysk(g,x,y,.5,2.4,.2,'p4mos'); dysk(g,x,y,.7,2.,.04,'p4mosj'); g.b(x-.2,y+.1,.74,.7,.7,.55,'zloto'); g.b(x-.2,y+.1,1.29,.35,.35,.25,'p4mosj'); g.b(x+.3,y+.1,.95,.4,.16,.16,'zloto'); g.b(x+.55,y-.5,.74,.28,.28,.3,'p4szkj'); g.b(x-.5,y-.6,.74,.28,.28,.3,'p4szkj')
    for i in range(3):
        a=math.radians(rot+i*120); u,v=x+math.cos(a)*2.3,y+math.sin(a)*2.3; q=('czer','p4fio','p4kop','p4gra')[(c+i)%4]; g.b(u,v,0,1.5,1.5,.45,q); g.b(u,v,.45,1.1,1.1,.12,q); g.b(u,v,.57,.25,.25,.1,'zloto')
        for e in(-1,1): g.b(u+e*.8,v-.8,0,.24,.24,.3,'zloto')
def lampka(g,x,y,c='p4zlb'):              # świeczka w kolorowym szkle, bez kolizji
    g.obj(.3); g.b(x,y,0,.6,.6,.12,'p4mosc'); g.b(x,y,.12,.42,.42,.5,c,'glow'); g.b(x,y,.62,.52,.52,.1,'p4mosj'); g.swiatlo(x,y,1.6,c)
def plyta(g,x,y,c='p4blask'):             # świecąca płytka w posadzce
    g.obj(.3)
    with g.at(x,y,0,45): g.b(0,0,0,1.5,1.5,.06,'p4mosj'); g.b(0,0,.06,1.1,1.1,.03,c,'glow')
def dom_szklarza(g,x,y,h):                # dom z kominem i oknem z witrażem
    g.obj(); x,y=round(x),round(y); w=3.6; H=h-2.2; c=g.los(['p4mur','p4murj']); g.b(x,y,0,w,w,H,c); g.b(x,y,H*.5,w+.12,w+.12,.24,'p4mosj'); g.b(x,y,H,w+.5,w+.5,.4,'p4kop'); g.b(x,y,H+.4,w-.4,w-.4,.5,'p4kopj'); g.b(x,y,H+.9,w-1.6,w-1.6,.3,'p4kop')
    g.b(x+.8,y+.8,H+.4,1.1,1.1,1.6,'pterakc'); g.b(x+.8,y+.8,H+2.,1.4,1.4,.2,'p4murc'); g.b(x+.8,y+.8,H+2.2,.7,.7,.08,'czerj','glow')
    K=('p4fioj','p4zlb','p4szk','czerj')
    for f in(0,1):
        for j in range(3):
            for i in range(3):
                q=K[(i+j*2+f)%4]; u=-.62+i*.62; z=H*.22+j*.62
                if f==0: g.b(x+u,y-w/2-.06,z,.54,.14,.54,q,'glow' if (i+j)%2 else 'plain')
                else: g.b(x+w/2+.06,y+u,z,.14,.54,.54,q,'glow' if (i+j)%2 else 'plain')
    zaspa(g,x-.8,y-w/2-.3,.8)
ZIE=('p4noc p4nocc p4nocj p4moz p4mozc p4mozj p4wydc p4spod p4spodc p4szkc czerc','p4moz p4mozc p4mozj p4szkc czerc','p4fuga','p4nocj',['swiatlo','p4blask','p4zlb'])
def atlas(rz):
    A=lambda f,*a:lambda g,x,y:f(g,x,y,*a)
    rz('drzewo',*wys(dom,3.6,5.4),A(dom,6.8,3.2,True),A(minaret,8.4),A(minaret,11.),A(kopula,4.6,None,.7),A(drzewo_szklane,5.6,SZKLO[1]),A(drzewo_szklane,6.6,SZKLO[0]),A(palma,5.4),dom_szklarza_h(5.8))
    rz('niski',A(mur,2.2),A(mur,1.7),A(gruz,.8),A(gruz,1.05),A(iglice,2.),A(wydma,.9),A(wydma,1.1),A(dzban,1.),A(banki,.9))
    rz('wieza',A(wieza_zegarowa,11.4,.88)); rz('palac',A(kopula,7.,KOP[1],1.2)); rz('hutaw',A(hutaw,.9)); rz('namiot',A(namiot,.9,0),A(namiot,.8,3))
    rz('piec',A(piec,.95)); rz('butla',A(butla,1.,'statek',0),A(butla,1.15,'ksiezyc',1),A(butla,1.,'palma',2)); rz('szyby',A(szyby,0),A(szyby,90)); rz('witraz',A(witraz,4.4,0,0),A(witraz,3.8,1,90)); rz('stol',A(stolszkl,0))
    rz('soczewka',A(soczewka,.9,45)); rz('lustro',A(lustro,1.,45)); rz('klepsydra',A(klepsydra,.66)); rz('teleskop',A(teleskop,.9,200)); rz('fontanna',A(fontanna,.72)); rz('kolumna',A(kolumna,3.6),A(kolumna,2.4,False)); rz('sad',A(drzewo_szklane,4.2,SZKLO[0]),A(drzewo_szklane,4.8,SZKLO[1]))
    rz('stragan',A(stragan,0,0),A(stragan,0,1,'lampy'),A(stragan,90,3)); rz('straganl',A(stragan_lezy,20,1)); rz('kosz',A(kosz,.85),A(kosz,1.05)); rz('waz',A(kosz,1.,'czer','waz')); rz('szable',A(kosz,1.,'p4fio','szable')); rz('loze',A(loze,0),A(loze,90)); rz('sznur',A(sznur,0,0),A(sznur,90,2)); rz('herbata',A(herbata,30,0))
    rz('lampiony',A(lampiony,7.,0,3.6),A(lampiony,7.,90,3.6)); rz('lampa',A(latarnia),A(latarnia,'p4blask',3.8))
    rz('iglice',A(iglice,2.5)); rz('dzban',A(dzban,1.1),A(dzban,.9,None,True)); rz('banki',A(banki,1.05))
    rz('zylka',*[A(zylka,a,r) for a,r in((2.4,0),(3.2,90),(4.4,20))]); rz('odlamki',*ile(A(odlamki,1.),4)); rz('dywan',*[A(dywan,r,1.,c) for r,c in((12,0),(80,1),(-14,2))]); rz('lampka',A(lampka),A(lampka,'p4blask'),A(lampka,'p4fioj')); rz('plyta',A(plyta),A(plyta,'p4zlb')); rz('kolo',ob3(lambda g,x,y:kolo(g,x,y,.8,0,.08)))
def dom_szklarza_h(h): return lambda g,x,y:dom_szklarza(g,x,y,h)
if __name__=='__main__':
    if U.sprawdz(): U.zapisz(KLIENT+'/UkladPus4.luau')
