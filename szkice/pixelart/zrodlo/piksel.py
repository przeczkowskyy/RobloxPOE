# kontury + paleta + stemple + interfejs: python piksel.py miasto|las|lowpoly|figurki wynik.png
import sys,math,numpy as np
from PIL import Image,ImageDraw,ImageFont,ImageFilter
n,out=sys.argv[1:3]; rng=np.random.default_rng(2)
h2=lambda s:np.array([int(s[i:i+2],16) for i in(0,2,4)])
CFG=dict(miasto=dict(k=44,sat=1.22,con=1.1,line=.30,tint='2a1f4a',dith=5),las=dict(k=48,sat=1.25,con=1.12,line=.32,tint='0c0f38',dith=7),
 lowpoly=dict(pal='1a1c2c 4a2a5c 7a3fa0 b86ad8 b83a44 ef6a3c ffa14a ffd27a fff3c8 1f6a5c 3fae5a a8dc5a 1f8fa8 4fd8d8 8a4a3c c9764a'.split(),sat=1.15,con=1.1,line=.0,tint='1a1c2c',dith=20),
 figurki=dict(k=56,sat=.95,con=.95,line=.55,tint='5a4a8a',dith=0,lift=1))[n]
a=np.asarray(Image.open(n+'.png').convert('RGB')).astype(float); d=np.asarray(Image.open(n+'_dane.png')).astype(float); d=d/(65535 if d.max()>255 else 255); H,W=a.shape[:2]
z=d[...,0]*90;act=d[...,1];up=d[...,2]
fx=(act>.1)&(act<.3); act=np.where(fx,0,act)
sh=lambda q,dy,dx:np.roll(q,(dy,dx),(0,1)); N4=((1,0),(-1,0),(0,1),(0,-1))
edge=np.zeros((H,W),bool); ae=edge.copy(); crease=edge.copy()
for dy,dx in N4:
    f=sh(z,dy,dx); edge|=(f-z)>{'lowpoly':1.6,'figurki':1.7}.get(n,1.35); ae|=(act>.05)&(np.abs(sh(act,dy,dx)-act)>.1)
crease=((sh(up,1,0)-up)>.3)&~edge
edge|=ae; edge&=~fx; edge[0]=edge[-1]=edge[:,0]=edge[:,-1]=False
# stemple na płaskiej ziemi
flat=(up>.97)&(act<.05)&~fx; r,g,b=a[...,0],a[...,1],a[...,2]
grass=flat&(g>r*1.12)&(g>b*1.15); sand=flat&(r>g*1.05)&(g>b*1.12); water=flat&(b>r*1.6)&(g>r*1.3)&((np.arange(H)[:,None]>H*.78) if n=='figurki' else True)
def stamp(mask,cells,cnt,fac):
    ys,xs=np.nonzero(mask); 
    if len(ys)<50: return
    for q in rng.integers(0,len(ys),cnt):
        y,x=ys[q],xs[q]
        if not(3<y<H-4 and 4<x<W-5) or edge[y-2:y+3,x-3:x+4].any() or not mask[max(0,y-4):y+5,max(0,x-5):x+6].all(): continue
        for dy,dx,k in cells: a[y+dy,x+dx]*=fac[k]
A=H*W
if n!='las': stamp(grass,((0,-2,0),(-1,-2,0),(0,0,0),(-1,0,0),(-2,0,1),(0,2,0),(-1,2,0),(1,-1,0),(1,1,0),(1,0,0)),A//180,(.74,1.2))
else: stamp(flat&~water&(a.max(-1)<120)&(b>r*1.12),((0,-1,0),(-1,-1,1),(0,1,0),(-1,1,1),(-2,0,1)),A//260,(1.5,1.9))
stamp(sand,((0,0,0),(0,1,0),(1,2,0),(-1,0,1)),A//320,(.86,1.1))
stamp(water,((0,-3,0),(0,-2,0),(0,-1,0),(0,0,0),(0,1,0),(1,3,0),(1,2,0)),A//260,(1.35,1))
a[crease]=np.minimum(255,a[crease]*1.16+8)
l=a.mean(-1,keepdims=True); a=l+(a-l)*CFG['sat']; a=(a-128)*CFG['con']+132
if CFG.get('lift'): a=a*.86+36
t=h2(CFG['tint']); bay=np.array([[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]])/16-.47
a=np.clip(a+np.tile(bay,(H//4+1,W//4+1))[:H,:W,None]*CFG['dith'],0,255)
if 'pal' in CFG: pal=np.array([h2(c) for c in CFG['pal']],float)
else:
    X=a.reshape(-1,3)[rng.integers(0,A,14000)]; pal=X[rng.integers(0,len(X),1)]
    for _ in range(CFG['k']-1): dd=((X[:,None]-pal[None])**2).sum(-1).min(1)**.7; pal=np.vstack([pal,X[rng.choice(len(X),p=dd/dd.sum())]])
    for _ in range(9):
        j=((X[:,None]-pal[None])**2).sum(-1).argmin(1)
        for c in range(len(pal)):
            if (j==c).any(): pal[c]=X[j==c].mean(0)
wt=np.array([.9,1.2,.75]); I=((a.reshape(-1,1,3)*wt-pal[None]*wt)**2).sum(-1).argmin(1).reshape(H,W)
if CFG['dith']<15:
    for _ in range(2):  # samotne piksele
        nb=np.stack([sh(I,*q) for q in N4]); lone=(nb!=I).all(0)&(nb[0]==nb[1])&(act<.5); I[lone]=nb[0][lone]
o=pal[I]; o[edge]=o[edge]*CFG['line']+t*(1-CFG['line'])*(1 if n!='figurki' else .8); im=Image.fromarray(np.clip(o,0,255).astype(np.uint8)).convert('RGBA')
# ---------------- kotek, narysowany ręcznie ----------------
def kotek(cx,fy):
    p=Image.new('RGBA',(64,56)); d_=ImageDraw.Draw(p); K=lambda s:tuple(h2(s))+(255,)
    def r(x,y,w,h,c): d_.rectangle((x,y,x+w-1,y+h-1),fill=K(c))
    O,OL,OD='f79a3e','ffbe62','cf632c'
    for x,y in((10,37),(8,35),(7,32),(7,29),(8,27)): r(x,y,4,4,OD if (y//2)%2 else O)      # ogon
    for i in range(13): r(13-i//3,31+i,15+i//2,1,'17847f' if i<11 else 'ffd23f')            # peleryna
    r(16,42,5,5,'3f5a8c');r(24,42,5,5,'3f5a8c');r(15,46,7,3,'6b4030');r(24,46,7,3,'6b4030')  # nogi
    r(15,31,15,12,'fbe9c6');r(15,39,15,2,'7a4a30');r(23,39,3,2,'ffd23f');r(15,41,15,2,'e3c89a')
    for i in range(14): r(33+i,31-i,3,3,'ffffff' if i%2==0 or i>3 else 'ffffff');r(35+i,32-i,1,2,'9fd0ea')  # miecz
    for i,c in enumerate(('ef5545','35b0dc','ffd23f')): r(36+i*3,29-i*3,2,2,c)
    for i in range(6): r(30+i,28+i,2,2,'f0a92c')
    r(29,34,5,4,'fbe9c6');r(30,33,4,4,O);r(12,33,4,6,'fbe9c6');r(12,38,4,3,O)
    r(13,29,19,3,'e8483f');r(25,31,3,5,'e8483f')
    for q in(11,26):                                                                       # uszy
        for i in range(5): r(q+i//2+(0),7-i+1,7-i,1,O)
        r(q+2,5,3,3,'f7a9a0')
    r(10,8,24,20,O);r(9,10,26,16,O);r(10,8,24,2,OL);r(9,10,2,14,OL);r(10,26,24,2,OD);r(33,11,2,15,OD)  # głowa
    for q in(17,21,25): r(q,8,2,4,OD)
    r(9,17,3,1,OD);r(9,20,3,1,OD)
    r(16,21,14,6,'fff3df');r(22,21,3,2,'ef7f80');r(20,24,3,1,'5a2f3a');r(24,24,3,1,'5a2f3a');r(23,23,1,1,'5a2f3a')
    for q in(14,28): r(q,14,4,7,'2b2140');r(q,14,2,2,'ffffff');r(q+3,19,1,1,'6a5a9a')
    r(11,21,3,2,'f58a78');r(31,21,3,2,'f58a78')
    al=np.asarray(p)[...,3]>0; g=al.copy()
    for q in N4: g|=np.roll(al,q,(0,1))
    b_=np.zeros((56,64,4),np.uint8); b_[g&~al]=(*h2(CFG['tint']),255); b_=Image.fromarray(b_); b_.alpha_composite(p)
    s_=Image.new('RGBA',im.size); ImageDraw.Draw(s_).ellipse((cx-13,fy-4,cx+19,fy+4),fill=(*h2(CFG['tint']),110)); im.alpha_composite(s_); im.alpha_composite(b_,(cx-22,fy-49))
kotek(*dict(miasto=(186,200),las=(176,190),lowpoly=(110,134),figurki=(246,250))[n])
# ---------------- interfejs ----------------
D=ImageDraw.Draw(im); D.fontmode='1'; C=lambda s:tuple(h2(s))+(255,)
F=lambda f,s,w=None:(lambda q:(q.set_variation_by_axes([w]) if w else None,q)[1])(ImageFont.truetype(f+'.ttf',s))
def T(x,y,s,f,c,ink=None,anc='la'):
    if ink:
        for i in(-1,0,1):
            for j in(-1,0,1,2): D.text((x+i,y+j),s,font=f,fill=C(ink),anchor=anc)
    D.text((x,y),s,font=f,fill=C(c),anchor=anc)
def R(x,y,w,h,c,r=0):
    for q in range(r+1): D.rectangle((x+r-q,y+q*(1 if r else 0),x+w-1-r+q,y+h-1-q),fill=C(c))
ART=dict(sword="..........##|........####|.......####.|......####..|.....####...|#...####....|##.####.....|.#####......|..###.......|.##.##......|##...##.....",star=".....##.....|.....##.....|....####....|....####....|############|.##########.|...######...|..########..|..###..###..|.##......##.",
 wind="..######....|.......##...|........#...|#########...|............|##########..|..........#.|..........#.|.#####...##.|......###...",pot="....####....|.....##.....|.....##.....|....#..#....|...#....#...|..#......#..|.#.######.#.|.#########..|..#######...|...#####....",bolt=".....####...|....####....|...####.....|..########..|.....####...|....####....|...###......|..###.......|.##.........",
 heart=".##.##.|#######|#######|.#####.|..###..|...#...",drop="...#...|..###..|.#####.|#######|#######|.#####.")
def art(x,y,k,c,hi=None,ink=None):
    rows=ART[k].split('|')
    for ps in((1,0) if ink else (0,)):
        for j,r_ in enumerate(rows):
            for i,q in enumerate(r_):
                if q=='#':
                    if ps: D.rectangle((x+i-1,y+j-1,x+i+1,y+j+1),fill=C(ink))
                    else: D.point((x+i,y+j),fill=C(hi if hi and j<2 else c))
def face(x,y):
    m="oo......oo..|opo....opo..|oooooooooo..|oodoodoodo..|oooooooooo..|okkooookko..|okwoooowko..|okkooookko..|rowwppwwor..|oowwwwwwoo..|.owwkkwwo...".split('|'); c=dict(o='f79a3e',p='f7a9a0',d='c9602c',k='2b2140',w='fff3dc',r='f58a78')
    for j,r_ in enumerate(m):
        for i,q in enumerate(r_):
            if q!='.': D.point((x+i,y+j),fill=C(c[q]))
SK=(('sword','e5484d'),('star','f0a52a'),('wind','3f8fe0'),('pot','3fae5f'),('bolt','8f5fd8'))
def tone(c,k): return '%02x%02x%02x'%tuple(int(min(255,v*k)) for v in h2(c))
def mini(x,y,w,rnd):
    s=im.crop((W//2-H//2+10,10,W//2+H//2-10,H-10)).resize((w,w),0); m=Image.new('L',(w,w)); (ImageDraw.Draw(m).ellipse if rnd else ImageDraw.Draw(m).rectangle)((0,0,w-1,w-1),fill=255); return s,m,(x,y)
if n=='miasto':
    def win(x,y,w,h): R(x-3,y-3,w+6,h+6,'2a1f4a');R(x-2,y-2,w+4,h+4,'e8b45a');R(x-1,y-1,w+2,h+2,'8a4f2c');R(x,y,w,h,'f7e3b4');R(x,y+h-3,w,3,'e3c184')
    mn=mini(W-66,14,52,0)
    for i in range(10): art(12+i%5*10,12+i//5*9,'heart','e5484d' if i<8 else '6b5470','ff9a92' if i<8 else None,'2a1f4a')
    for i in range(6): art(66+i*9,12,'drop','3f9fe8' if i<4 else '6b5470','a8e0ff' if i<4 else None,'2a1f4a')
    win(W//2-74,H-32,148,24)
    for i,(k,c) in enumerate(SK): x=W//2-70+i*29; R(x,H-29,24,18,tone(c,.62));R(x,H-29,24,16,c);R(x,H-29,24,2,tone(c,1.3)); art(x+6,H-27,k,'ffffff',ink='2a1f4a')
    win(W-68,12,56,56); im.paste(mn[0],mn[2],mn[1])
    T(W//2,16,'The Bell Warden',F('Pixelify',16,700),'fff3c8','2a1f4a','mt'); R(W//2-82,32,164,9,'2a1f4a');R(W//2-80,34,160,5,'5a2f4a');R(W//2-80,34,104,5,'e5484d');R(W//2-80,34,104,1,'ff9a92')
elif n=='las':
    def orb(cx,cy,r,lv,c):
        for y in range(-r-4,r+5):
            for x in range(-r-4,r+5):
                q=math.hypot(x,y)
                if q<r+3.5: D.point((cx+x,cy+y),fill=C('0c0f38' if q>r+2.4 or r<=q<r+1 else 'c9b8ff' if q>=r+1 and x+y<0 else '7a6ad0' if q>=r+1 else '1a2058' if y<r-2*r*lv+math.sin(x*.4) else tone(c,1.35) if x+y<-r*.7 else c if x+y<r*.6 else tone(c,.75)))
    mn=mini(W-66,12,54,1); orb(32,H-32,22,.8,'e8487a'); orb(W-33,H-32,22,.6,'2f9fe8')
    T(32,H-32,'860',F('Pixelify',16,700),'ffffff','0c0f38','mm');T(W-33,H-32,'310',F('Pixelify',16,700),'ffffff','0c0f38','mm')
    for i,(k,c) in enumerate(SK):
        x=W//2-76+i*31
        R(x,H-33,25,25,'0c0f38',2);R(x+1,H-32,23,23,'7a6ad0',2);R(x+2,H-31,21,21,tone(c,.45),1);R(x+2,H-14,21,4,tone(c,.7)); art(x+6,H-26,k,tone(c,1.5),'ffffff','0c0f38')
    D.ellipse((W-69,9,W-10,68),fill=C('c9b8ff'));D.ellipse((W-67,11,W-12,66),fill=C('0c0f38')); im.paste(mn[0],mn[2],mn[1])
    T(W//2,12,'Old Croaker',F('Pixelify',16,700),'d8f8a8','0c0f38','mt'); R(W//2-91,28,182,6,'0c0f38',1);R(W//2-89,30,178,2,'2f3a78');R(W//2-89,30,116,2,'8fe86a')
elif n=='lowpoly':
    f=F('Press',8); R(5,5,19,18,'1a1c2c');R(6,6,17,16,'4fd8d8');face(9,9)
    for y,c,v in((6,'b83a44',52),(15,'1f8fa8',38)): R(25,y-1,64,8,'1a1c2c');R(26,y,62,6,'4a2a5c');R(26,y,v,6,c);R(26,y,v,1,'ffa14a' if y<9 else '4fd8d8')
    for i,(k,c) in enumerate(zip(('sword','star','wind','pot'),('b83a44','ffa14a','1f8fa8','3fae5a'))): x=W-82+i*19; R(x,H-22,18,17,'1a1c2c');R(x+1,H-21,16,15,c);R(x+1,H-21,16,1,'fff3c8'); art(x+3,H-19,k,'fff3c8',ink='1a1c2c')
    T(W//2+34,7,'DUSKSTINGER',f,'ffd27a','1a1c2c','mt'); R(W//2-18,17,104,6,'1a1c2c');R(W//2-17,18,102,4,'4a2a5c')
    for i in range(13): R(W//2-16+i*5,18,4,4,'ef6a3c')
else:
    ink='5a4a8a'
    def card(x,y,w,h): R(x-1,y+1,w+2,h+2,'8f7fc0',4);R(x-1,y-1,w+2,h+2,ink,4);R(x,y,w,h,'fff8ea',4)
    mn=mini(W-84,16,66,1); card(12,12,150,42); R(18,18,30,30,'a8e4e0',3)
    p=Image.new('RGBA',(12,11)); k0=D; D=ImageDraw.Draw(p); face(0,0); D=k0; p=p.crop((0,0,10,11)).resize((20,22),0); im.paste(p,(23,23),p)
    T(54,14,'Ginger',F('Pixelify',16,600),ink)
    for y,c,v in((33,'f07a8a',82),(42,'6fb8f0',60)): R(54,y,100,7,'d8cde8',2);R(54,y,v,7,c,2);R(57,y+1,v-8,1,'ffffff')
    for i,(k,c) in enumerate(zip([s[0] for s in SK],('f07a8a','f8b85a','6fb8f0','7acb8a','b094e8'))):
        x,y=((W-58,H-54),(W-100,H-42),(W-88,H-82),(W-46,H-94),(W-138,H-36))[i]; q=17 if i==0 else 14; D.ellipse((x-q-1,y-q-1,x+q+1,y+q+3),fill=C(ink));D.ellipse((x-q+1,y-q+1,x+q-1,y+q-1),fill=C(c));D.arc((x-q+3,y-q+3,x+q-3,y+q-3),190,280,fill=C('ffffff')); art(x-6,y-5,k,'ffffff',ink=tone(c,.7))
    D.ellipse((W-89,11,W-14,88),fill=C(ink));D.ellipse((W-87,13,W-16,84),fill=C('fff8ea')); im.paste(mn[0],mn[2],mn[1])
    card(W//2-104,14,208,32);T(W//2,15,'King Pinch',F('Pixelify',16,600),ink,anc='mt');R(W//2-92,34,184,7,'d8cde8',2);R(W//2-92,34,118,7,'f07a8a',2);R(W//2-88,35,108,1,'ffffff')
s=1920//W; big=im.convert('RGB').resize((W*s,H*s),0)
if n=='las':   # miękka poświata nad ostrymi pikselami
    e=np.asarray(big).astype(float); br=np.where((e.max(-1)>215)[...,None],e,0); gl=np.asarray(Image.fromarray(br.astype(np.uint8)).resize((480,270)).filter(ImageFilter.GaussianBlur(9)).resize(big.size,2)).astype(float); big=Image.fromarray(np.clip(255-(255-e)*(1-gl/255*.75),0,255).astype(np.uint8))
big.save(out)
