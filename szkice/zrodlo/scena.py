# Szkic stylu "Świat, który stracił kolor": blender -b -P scena.py -- wynik.png [skala%]
import bpy, sys, math, random, json
import numpy as np
from mathutils import Matrix, Vector
from bpy_extras.object_utils import world_to_camera_view
OUT=sys.argv[sys.argv.index('--')+1]; PCT=int(sys.argv[sys.argv.index('--')+2])
random.seed(7); R=random.random
bpy.ops.wm.read_factory_settings(use_empty=True); sc=bpy.context.scene
Q=2**-.5
def P(s,t): return ((s-t)*Q,(s+t)*Q)        # s: w prawo na ekranie, t: w głąb
def ST(x,y): return ((x+y)*Q,(y-x)*Q)
def lin(h):
    c=[int(h[i:i+2],16)/255 for i in(0,2,4)]
    return [v/12.92 if v<=.04045 else ((v+.055)/1.055)**2.4 for v in c]
KINDS=['plain','brick','grass','wood','leaf','glow']
V=[];F=[];UV=[];C=[];MI=[]
M=[Matrix.Identity(4)]
def box(x,y,z,w,d,h,col,kind='plain',a=1.,var=.0,dens=1.,studs=False):
    """x,y środek, z dół; a: 1=maska świata, 0=zawsze kolor, .5=zawsze blade"""
    k=1+(R()-.5)*2*var; c=[min(1,v*k) for v in lin(col)]+[a]
    x0,x1,y0,y1,z0,z1=x-w/2,x+w/2,y-d/2,y+d/2,z,z+h
    p=[(x0,y0,z0),(x1,y0,z0),(x1,y1,z0),(x0,y1,z0),(x0,y0,z1),(x1,y0,z1),(x1,y1,z1),(x0,y1,z1)]
    n=len(V); V.extend([tuple(M[-1]@Vector(q)) for q in p])
    for f,ax in(((0,3,2,1),(0,1)),((4,5,6,7),(0,1)),((0,1,5,4),(0,2)),((2,3,7,6),(0,2)),((1,2,6,5),(1,2)),((3,0,4,7),(1,2))):
        F.append([n+i for i in f]); MI.append(KINDS.index(kind))
        for i in f: UV.append((p[i][ax[0]]*dens/4,p[i][ax[1]]*dens/4)); C.append(c)
    if studs:
        for i in range(int(w)):
            for j in range(int(d)):
                box(x0+.5+i+(w-int(w))/2,y0+.5+j+(d-int(d))/2,z1,.56,.56,.18,col,'plain',a,0,dens)
class at:
    def __init__(s,x,y,z=0,rot=0,sc=1,tilt=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(rot),4,'Z')@Matrix.Rotation(math.radians(tilt),4,'X')@Matrix.Scale(sc,4)
    def __enter__(s): M.append(M[-1]@s.m)
    def __exit__(s,*a): M.pop()
# ---------- maska koloru ----------
N=256; W=64.
def colored(x,y):
    s,t=ST(x,y)
    wob=1.5*math.sin(t*.55+1)+1.0*math.sin(t*1.3)+.8*math.sin(s*.8)
    v=-s*.95-t*.42+3.4+wob
    for a,b,r in((7.2,-5.6,2.2),(10,-1.8,1.1),(3.4,6.6,1.3)): v=max(v,(r-math.hypot(s-a,t-b))*2)
    return v
mask=np.zeros((N,N,4),np.float32); rng=np.random.default_rng(3)
for j in range(N):
    for i in range(N):
        v=colored((i+.5)/N*W-W/2,(j+.5)/N*W-W/2)+rng.uniform(-.55,.55)
        mask[j,i]=(1 if v>0 else 0, 1 if 0<v<.5 else 0,0,1)
def img(name,arr):
    im=bpy.data.images.new(name,arr.shape[1],arr.shape[0],float_buffer=True); im.colorspace_settings.name='Non-Color'
    im.pixels.foreach_set(arr.astype(np.float32).ravel()); im.update(); im.pack(); return im
MASK=img('maska',mask)
def skin(kind):
    a=np.ones((32,32)); g=np.random.default_rng(len(kind))
    if kind in('plain','glow'): a+= (g.random((32,32))>.93)*.05-(g.random((32,32))>.94)*.05
    if kind=='grass':
        for _ in range(16):
            y,x=g.integers(0,31,2); a[y:y+2,x]=g.choice([.88,1.13])
        a[0,:]*=.93;a[:,0]*=.93;a[16,:]*=.95;a[:,16]*=.95
    if kind=='brick':
        for r in range(4):
            for b in range(2):
                o=b*16+(8 if r%2 else 0); y=r*8; t=g.choice([.95,1,1.05])
                for x in range(16):
                    X=(o+x)%32; a[y:y+8,X]=t; a[y+7,X]=t*1.17; a[y,X]=t*.68
                a[y:y+8,o%32]=t*1.12; a[y:y+8,(o+15)%32]=t*.72
        a*=1+(g.random((32,32))>.95)*.08
    if kind=='wood':
        for r in range(4):
            y=r*8; a[y:y+8]=g.choice([.94,1,1.06]); a[y]=.66; a[y+7]=1.16
            for _ in range(4): x=g.integers(0,26); a[y+g.integers(2,6),x:x+5]=.85
    if kind=='leaf':
        for y in range(0,32,4):
            for x in range(0,32,4): a[y:y+4,x:x+4]=g.choice([.86,.96,1,1.08,1.18])
        a[::8]*=.88
    o=np.ones((32,32,4)); o[...,:3]=np.clip(a,0,1.4)[...,None]; return img('s_'+kind,o)
def material(kind):
    m=bpy.data.materials.new(kind); m.use_nodes=True; t=m.node_tree; n=t.nodes; L=t.links.new; n.clear()
    def N_(ty,**k):
        q=n.new(ty)
        for a,b in k.items(): setattr(q,a,b)
        return q
    def math_(op,a,b):
        q=N_('ShaderNodeMath',operation=op)
        for i,v in enumerate((a,b)):
            if isinstance(v,(int,float)): q.inputs[i].default_value=v
            else: L(v,q.inputs[i])
        return q.outputs[0]
    col=N_('ShaderNodeVertexColor',layer_name='Col')
    tx=N_('ShaderNodeTexImage',image=skin(kind),interpolation='Closest')
    uv=N_('ShaderNodeUVMap',uv_map='UV'); L(uv.outputs[0],tx.inputs[0])
    mul=N_('ShaderNodeVectorMath',operation='MULTIPLY'); L(col.outputs[0],mul.inputs[0]); L(tx.outputs[0],mul.inputs[1])
    g=N_('ShaderNodeNewGeometry')
    off=N_('ShaderNodeVectorMath',operation='MULTIPLY_ADD'); L(g.outputs['Normal'],off.inputs[0]); off.inputs[1].default_value=(-.05,)*3; L(g.outputs['Position'],off.inputs[2])
    mp=N_('ShaderNodeVectorMath',operation='MULTIPLY_ADD'); L(off.outputs[0],mp.inputs[0]); mp.inputs[1].default_value=(1/W,1/W,0); mp.inputs[2].default_value=(.5,.5,0)
    mk=N_('ShaderNodeTexImage',image=MASK,interpolation='Closest'); L(mp.outputs[0],mk.inputs[0])
    sep=N_('ShaderNodeSeparateColor'); L(mk.outputs[0],sep.inputs[0])
    al=col.outputs['Alpha']
    isw=math_('GREATER_THAN',al,.75); isc=math_('LESS_THAN',al,.25)
    p=math_('ADD',isc,math_('MULTIPLY',isw,sep.outputs[0]))
    bw=N_('ShaderNodeRGBToBW'); L(mul.outputs[0],bw.inputs[0])
    r=N_('ShaderNodeValToRGB'); L(bw.outputs[0],r.inputs[0])
    e=r.color_ramp.elements; e[0].color=lin('6d5f98')+[1]; e[1].position=.85; e[1].color=lin('f1eafb')+[1]
    k=e.new(.3); k.color=lin('b9add6')+[1]
    mx=N_('ShaderNodeMix',data_type='RGBA'); L(p,mx.inputs[0]); L(r.outputs[0],mx.inputs[6]); L(mul.outputs[0],mx.inputs[7])
    ed=N_('ShaderNodeMix',data_type='RGBA'); L(math_('MULTIPLY',math_('MULTIPLY',isw,sep.outputs[1]),.75),ed.inputs[0]); L(mx.outputs[2],ed.inputs[6]); ed.inputs[7].default_value=lin('fff3a8')+[1]
    b=N_('ShaderNodeBsdfDiffuse'); L(ed.outputs[2],b.inputs[0]); out=N_('ShaderNodeOutputMaterial'); sh=b.outputs[0]
    if kind=='glow':
        em=N_('ShaderNodeEmission'); em.inputs[1].default_value=1.15; L(ed.outputs[2],em.inputs[0]); sh=em.outputs[0]
    L(sh,out.inputs[0]); return m
# ---------- świat ----------
def path(x,y):
    s,t=ST(x,y); return abs(s*.55+1.2-t*.0+1.6*math.sin(t*.22))<2.1 or abs(t+.12*s+.5)<1.7
def pond(x,y): s,t=ST(x,y); return ((s+10.5)/4.6)**2+((t+5.2)/2.9)**2<1
for i in range(-14,14):
    for j in range(-14,14):
        x,y=i*2+1,j*2+1
        for a in(-.5,.5):
            for b in(-.5,.5):
                X,Y=x+a,y+b
                if pond(X,Y): box(X,Y,-1,1,1,.55,random.choice(['2fc4d6','3bd0df','2fc4d6','8cecf0']),'plain')
                elif path(X,Y): box(X,Y,-1,1,1,1.03+R()*.05,'f3d9a6','plain',1,.05)
                else: box(X,Y,-1,1,1,1,'7be39a' if (i+j)%2 else '70da92','grass',1,.02)
for i in range(-28,28):
    for j in range(-28,28):
        x,y=i+.5,j+.5
        if not pond(x,y) and any(pond(x+a,y+b) for a,b in((1,0),(-1,0),(0,1),(0,-1))): box(x,y,0,.96,.96,.3+.25*(R()>.6),'f6ead2','brick',1,.06)
def flower(x,y):
    c=random.choice(['ff7f8f','ffd34d','ffffff','b98cff','ff9a5c'])
    box(x,y,0,.1,.1,.4,'3a9c62'); box(x,y,.4,.42,.14,.14,c); box(x,y,.4,.14,.42,.14,c); box(x,y,.42,.15,.15,.17,'ffc83d')
def tuft(x,y):
    for _ in range(4): box(x+(R()-.5)*.6,y+(R()-.5)*.6,0,.13,.13,.25+R()*.4,random.choice(['3fae6b','7fe09b','48b974']))
def tree(s,t,cols,h=3,r=2.4):
    x,y=P(s,t); x,y=round(x),round(y)
    box(x,y,0,1.4,1.4,.4,'8a5a44','wood'); box(x,y,0,1,1,h+1,'9b6750','wood')
    z=h
    for q,hh in((.72,1),(1,1),(1,1),(.8,1),(.45,.8)):
        w=round(r*2*q); c=cols[0] if q>.9 else cols[1]
        top=q<.9 and z>h
        box(x,y,z,w,max(1,w-2),hh,c,'leaf',1,.04,1,z>h+1.5); box(x,y,z,max(1,w-2),w,hh,c,'leaf',1,.04,1,z>h+1.5)
        if w>2: box(x,y,z,w-1,w-1,hh-.01,c,'leaf',1,.04)
        z+=hh
PK=('ff8fa8','ffabba');CO=('ff8a5f','ffa677');MI_=('38bfa4','5dd6b6');LI=('b58cf2','caa6ff')
for s,t,c,h,r in((-14,7.5,CO,3,2.6),(-10.5,11,PK,4,2.5),(-16.5,1,PK,3,2.5),(-15.5,-9.5,MI_,2,2),(14.5,6.5,PK,3,2.6),(16.5,.5,CO,3,2.5),(11.5,10.5,MI_,4,2.5),(14,-8.6,LI,2,2.2),(-7,14.5,MI_,4,2.5),(18.5,11,LI,4,2.6),(-19,12,MI_,4,2.6)): tree(s,t,c,h,r)
def pick(n,f):
    k=0
    while k<n:
        s,t=(R()-.5)*36,(R()-.5)*30; x,y=P(s,t)
        if path(x,y) or pond(x,y) or (abs(s-.5)<8 and t>6.5): continue
        f(x,y);k+=1
pick(95,flower);pick(150,tuft)
# ---------- ruiny kaplicy: róg dwóch ścian ----------
G={'R':'ff5f6d','Y':'ffd23f','B':'35b6f0','P':'a06bff','T':'2fd2b0','O':'ff9440'}
W1=["....SS....SS....",
    "...SSSS..SSSS...",
    "..SSSSSSSSSSSS..",
    ".SSSSSLLLLSSSSS.",
    "SSSSSLRYYBLSSSSS",
    "SSSSLRYYYYBLSSSS",
    "SSSLRROYYTBBLSSS",
    "SSSLROOYYTTBLSSS",
    "SSSLPOOYYTTPLSSS",
    "SSSLPPOYYTPPLSSS",
    "SSSLRPPYYPPBLSSS",
    "SSSLRRPYYPBBLSSS",
    "SSSLLLLLLLLLLSSS",
    "SSSSSSSSSSSSSSSS"]
def wall(rows,axis,o):
    H=len(rows)
    for r,row in enumerate(rows):
        for i,ch in enumerate(row):
            if ch=='.':continue
            z=(H-1-r)*.72; u=i*.72+.36
            x,y=(o[0]+u,o[1]) if axis=='x' else (o[0],o[1]+u)
            if ch in G: k=dict(col=G[ch],kind='glow',a=0,var=.06);d=.3
            elif ch=='L': k=dict(col='fff2d6',kind='plain');d=1.7
            else: k=dict(col='ecd9c4',kind='brick',var=.05);d=1.25
            w,dd=(.72,d) if axis=='x' else (d,.72)
            box(x,y,z,w,dd,.72,studs=False,**k)
            if ch=='S' and (r==0 or rows[r-1][i]=='.'): box(x,y,z+.72,.45,.45,.16,'f8ead8')
cx,cy=-11,9
wall(W1,'x',(cx,cy))
W2=[".............","SS...........","SSS..........","SSSS.........","SSSSS...S....","SSSSS..SSS...","SSS....SSSS..","SSL....LSSSS.","SSL....LSSSS.","SSL....LSSSSS","SSL....LSSSSS","SSL....LSSSSS","SSL....LSSSSS","SSL....LSSSSS"]
wall([r[::-1] for r in W2],'y',(cx-.2,cy-13*.72+.3))
for i in range(6):
    for j in range(5): box(cx+1.8+i*2,cy-1.6-j*2,0,1.94,1.94,.16,random.choice(['f7e6cf','e8cfe0']),'plain',1,.04)
def ivy(x,y,z,n):
    for _ in range(n): box(x+(R()-.5)*1.5,y-.75,z+(R()-.5)*3,.36,.3,.36,random.choice(['45c07a','6bdb93','ff9fb4']))
ivy(cx+1.4,cy,6,16);ivy(cx+10.4,cy,5,20)
def pillar(x,y,h,broken=False):
    box(x,y,0,1.8,1.8,.5,'f8ead8','brick');box(x,y,.5,1.2,1.2,h,'ecd9c4','brick')
    if broken: box(x+.2,y,h+.5,.7,.9,.45,'ecd9c4','brick')
    else: box(x,y,h+.5,1.8,1.8,.5,'f8ead8','brick',studs=True); box(x,y,h+1.18,.9,.9,.8,'ffc94a','glow');box(x,y,h+1.98,1.2,1.2,.25,'ff7466')
pillar(cx+3,cy-7,3.6);pillar(cx+4,cy-11.5,1.4,True);pillar(cx+12.8,cy-1.4,3.6)
def lamp(s,t):
    x,y=P(s,t); box(x,y,0,.8,.8,.3,'6a4a9c'); box(x,y,.3,.3,.3,2.3,'6a4a9c'); box(x,y,2.6,.9,.9,.15,'ff7466'); box(x,y,2.75,.66,.66,.7,'ffd65a','glow'); box(x,y,3.45,1,1,.22,'ff7466'); box(x,y,3.67,.5,.5,.2,'ff7466')
for s,t in((-5.4,-4.8),(-8.2,3.6),(8.8,3.6),(5.2,-7.8)): lamp(s,t)
def mush(s,t,k,c):
    x,y=P(s,t)
    with at(x,y,0,0,k):
        box(0,0,0,.7,.7,1.1,'fff1dc');box(0,0,1,2,2,.45,c);box(0,0,1.45,1.5,1.5,.35,c);box(0,0,1.8,.8,.8,.2,c)
        for a,b in((.6,-.6),(-.4,-.75),(.75,.3)): box(a,b,1.2,.42,.42,.3,'ffffff')
for a in((-12.6,-.9,.9,'ff6675'),(-11.4,-1.3,.6,'ff9a5c'),(12.2,-4.2,1.1,'8d6cf0'),(-3.8,-8.3,.8,'ff6675'),(13,3.4,.8,'ff6675')): mush(*a)
for s,t in((-9.6,-4.6),(-11.6,-6),(-8.4,-6)):
    x,y=P(s,t); box(x,y,-.45,.9,.9,.1,'54cf7e'); box(x+.15,y,-.35,.3,.3,.22,'ff9fc0')
# ---------- postacie (jednostka 0.1) ----------
def m(x,y,z,w,d,h,c,a=0,kind='plain'): box(x*.1,y*.1,z*.1,w*.1,d*.1,h*.1,c,kind,a,0,2)
OR,DO,CR='ff9f3f','e8742a','fff0d8'
def cat(x,y,rot,head,k):
    with at(x,y,.05,rot,k):
        m(-2.4,-1.5,0,3,3.4,4.6,'3d4fb0');m(2.4,2,0,3,3.4,4.6,'3d4fb0');m(-2.4,-2.2,0,3.4,4.6,1.6,'a8603c');m(2.4,1.3,0,3.4,4.6,1.6,'a8603c')
        m(0,0,4.4,8,5.4,7,'19b7b0');m(0,-.2,4.6,8.4,5.8,1.2,'a8603c');m(0,-3,4.6,1.6,.6,1.3,'ffd23f');m(0,-2.8,6.8,3.4,.4,3.2,CR)
        for i in range(5): m(0,3.6+i*.7,10-i*2,9+i*.9,1.1,2.2,'ff5f6d' if i<4 else 'ffd23f')
        m(0,-.1,10.8,9.4,6.8,1.6,'ff5f6d')
        for i in range(5): m(-3.2-i*.9,4+i*.9,4+i*1.5,1.8,1.8,2,OR if i%2 else DO)
        m(-5.2,-.6,5.4,2.4,3,5.6,OR);m(-5.2,-.6,7.6,2.8,3.4,3.6,'19b7b0')
        m(5,-2.4,8,2.6,5.4,2.6,'19b7b0');m(5,-5.4,7.8,2.8,2.4,2.9,OR)
        with at(.5,-.62,.92,0,1,72):    # miecz z trzema klejnotami
            m(0,0,-2.6,1.2,1.2,5,'a8603c');m(0,0,-3.6,2,2,1.4,'ffd23f');m(0,0,2.4,6,2,1.6,'ffd23f')
            m(0,0,4,3.6,1.1,13,'e4f7ff');m(-1.3,0,4,1,1.3,13,'8fd8f5');m(0,0,17,2.4,1.1,1.4,'e4f7ff');m(0,0,18.4,1.2,1.1,1.2,'e4f7ff')
            for i,c in enumerate(('ff4f68','35c8ff','8be04e')): m(0,0,5+i*3.4,2,2.4,2,c,0,'glow')
        with at(0,0,1.2,head-rot,1):
            m(0,0,0,14,12,11.6,OR);m(0,-6.1,0,8,.5,4.4,CR);m(0,-6.1,4.4,4,.5,1,CR)
            for q in(-1,1):
                m(q*4.6,0,11.6,4.4,3,2,OR);m(q*4.8,0,13.6,3,3,1.6,OR);m(q*5,0,15.2,1.6,3,1.2,OR);m(q*4.7,-1.6,11.8,2.2,.4,2.4,'ff9fb4')
                m(q*3.9,-6.2,4.2,2.6,.5,4,'2a1b4d');m(q*3.9-.6,-6.4,6.8,1,.4,1,'ffffff');m(q*5.9,-6.2,2.4,2,.4,1.2,'ff8f8f')
                m(q*7.1,-1,3,.4,5,1.1,DO);m(q*7.1,-1,6,.4,5,1.1,DO);m(q*7.1,-1,9,.4,4,1.1,DO)
                m(q*1.1,-6.5,1.6,1.4,.3,.6,'7a3f2a')
            m(0,-6.5,3,1.5,.5,1,'ff7f93')
            for a in(-3,0,3): m(a,-3.6,11.4,1.3,5,.4,DO);m(a,-6.1,9.2,1.3,.4,2.3,DO)
def bunny(x,y,z,rot,c,free,k=1.25):
    a=0 if free else .5; D='2a1b4d'
    with at(x,y,z,rot,k,-10 if free else 0):
        m(0,0,1,9,8,7.4,c,a);m(0,0,2,10,6.8,5,c,a)
        for q in(-1,1):
            m(q*2.6,1,8,2.2,1.8,6 if free else 4,c,a);m(q*2.6,0,8.4,1.1,.4,4 if free else 2.6,'ffb3c4',a)
            m(q*2.4,-4.1,4,1.6,.4,2.6,D,a);m(q*2.4-.4,-4.3,5.6,.7,.3,.7,'ffffff',a);m(q*3.8,-4.1,2.8,1.3,.3,.8,'ff8fa0',a)
            m(q*2.5,-1,0,2.4,4,1.2,c,a)
            if not free: m(q*2.2,-4.4,6.4,2.8,.4,.9,D,a)
        m(0,-4.2,3,1,.3,.6 if free else .4,D,a);m(0,4.4,3,2.6,1.6,2.6,'ffffff',a)
hx,hy=P(-3.1,-1.2); cat(hx,hy,128,58,1.75)
bunny(*P(-7.4,-1.2),.9,20,'ffd34d',True);bunny(*P(-1.2,-6.2),.7,60,'7fd8ff',True);bunny(*P(-6.6,-7.4),0,75,'ff9fc0',True,1.1)
bunny(*P(8.6,-1.2),0,-35,'e8e0f0',False);bunny(*P(9.9,-3.8),0,-45,'e8e0f0',False,1.1);bunny(*P(1.2,5.2),0,20,'e8e0f0',False,1.1)
def golem(x,y,rot,k):
    with at(x,y,0,rot,k):
        def g(X,Y,Z,w,d,h,c='d9cdea',a=.5,s=False,kind='brick'): box(X,Y,Z,w,d,h,c,kind,a,.05,1.6,s)
        for q in(-1,1): g(q*.95,0,0,1.3,1.5,1.3);g(q*.95,-.2,0,1.5,1.9,.5)
        g(0,0,1.2,3.6,2.2,1);g(0,0,2.1,4.4,2.6,1.7,s=True)
        g(0,-.5,3.4,2.7,2.2,1.8,'e6dcf2',s=True)
        for q in(-1,1):
            g(q*.65,-1.62,4.15,.5,.1,.55,'2a1b4d',.5,kind='plain');g(q*.65,-1.66,4.25,.3,.1,.3,'fff27a',0,kind='glow');g(q*.62,-1.68,4.7,.85,.16,.22,'8574ac',.5,kind='plain')
        g(0,-1.62,3.7,1.1,.1,.25,'2a1b4d',.5,kind='plain')
        # lewa (uderzona) strona odzyskuje kolor
        g(-2.9,-.1,2.7,1.5,1.7,1.4,'ff8a5f',0,True);g(-3,-.5,1.5,1.2,1.3,1.3,'ffd34d',0);g(-3,-.8,.4,1.6,1.8,1.3,'2fcfb4',0)
        g(-1.95,-1.33,2.2,.5,.12,.5,'ff8a5f',0,kind='plain');g(-1.45,-1.33,2.7,.5,.12,.5,'ffd34d',0,kind='plain');g(-1.95,-1.33,3.2,.5,.12,.5,'2fcfb4',0,kind='plain');g(-1.45,-1.13,1.7,.5,.12,.5,'ff7f9f',0,kind='plain')
        with at(2.9,0,3,0,1,-28): g(0,0,-.3,1.5,1.7,1.4,s=True)
        g(3,-.9,1.7,1.2,1.3,1.3);g(3.1,-1.3,.6,1.7,1.9,1.4)
        g(.6,-.2,5.2,.3,.3,.4,'fff',.5,kind='plain') if 0 else None
        for X,c in((-.7,'ff6675'),(.75,'c9bce6')): g(X,0,5.2,.3,.3,.5,'fff1dc',0 if X<0 else .5,kind='plain');g(X,0,5.65,.95,.95,.35,c,0 if X<0 else .5,kind='plain');g(X,0,6,.5,.5,.2,c,0 if X<0 else .5,kind='plain')
gx,gy=P(4.6,1.0); golem(gx,gy,24,1.2)
# ---------- efekty ----------
RB=['ff4f68','ff9440','ffd83d','5fdc6a','2cc4f2','a06bff']
for r in range(6):      # tęczowy zamach
    for i in range(46):
        q=i/45; a=math.radians(-120+165*q); rad=3.6-r*.24; sz=.27*(.25+.75*math.sin(math.pi*min(1,q*.55+.45))) if q<.98 else .1
        s,t=-3.1+rad*math.cos(a)*1.02,-1.2+rad*math.sin(a); x,y=P(s,t)
        box(x,y,1.35+q*.9,sz,sz,sz*.8,RB[r],'glow',0)
hit=P(1.6,.2)
for _ in range(90):
    a=R()*6.28; d=R()**.7*3; s=.1+R()*.22
    with at(hit[0]+math.cos(a)*d,hit[1]+math.sin(a)*d,1+R()*3.6,R()*90): box(0,0,0,s,s,s,random.choice(RB+['fff3a8','ffffff']),'glow' if R()>.5 else 'plain',0)
def beam(s,t,c,h,w,item):
    x,y=P(s,t)
    for i in range(int(h/.5)):
        q=1-i/(h/.5); ww=w*(.35+.65*q)
        if i%3!=2 or i<4: box(x,y,.9+i*.5,ww*.42,ww*.42,.42,c,'glow',0)
    for i in range(16):
        a=i/16*6.283; box(x+math.cos(a)*w*1.5,y+math.sin(a)*w*1.5,.1,.22,.22,.12,c,'glow',0)
    for i in range(9): a=R()*6.28; box(x+math.cos(a)*w,y+math.sin(a)*w,.6+R()*h*.7,.13,.13,.13,c,'glow',0)
    box(x,y,.12,.9,.9,.5,item,'plain',0,studs=False); box(x,y,.62,.5,.5,.16,'fff3a8','plain',0)
beam(7.2,-5.6,'ff9440',8.5,.75,'ff7a45');beam(1.9,-3.9,'ffd83d',4.2,.55,'ffc62e');beam(-9.6,1.6,'45bdf5',2.6,.45,'3aa8ec')
# ---------- siatka ----------
me=bpy.data.meshes.new('swiat'); me.from_pydata(V,[],F)
u=me.uv_layers.new(name='UV'); u.data.foreach_set('uv',np.array(UV,np.float32).ravel())
c=me.color_attributes.new('Col','FLOAT_COLOR','CORNER'); c.data.foreach_set('color',np.array(C,np.float32).ravel())
for k in KINDS: me.materials.append(material(k))
me.polygons.foreach_set('material_index',MI); me.update(); ob=bpy.data.objects.new('swiat',me); sc.collection.objects.link(ob)
# ---------- światło, kamera, render ----------
w=bpy.data.worlds.new('w'); sc.world=w; w.use_nodes=True; bg=w.node_tree.nodes.get('Background') or w.node_tree.nodes.new('ShaderNodeBackground'); bg.inputs[0].default_value=lin('c3c0ff')+[1]; bg.inputs[1].default_value=.75
su=bpy.data.lights.new('s','SUN'); su.energy=2.75; su.color=(1,.9,.74); su.angle=.03; so=bpy.data.objects.new('s',su); so.rotation_euler=Vector((.35,.9,-1.25)).to_track_quat('-Z','Y').to_euler(); sc.collection.objects.link(so)
ca=bpy.data.cameras.new('c'); co=bpy.data.objects.new('c',ca); sc.collection.objects.link(co); sc.camera=co
tx,ty=P(.3,1.9); tgt=Vector((tx,ty,1.2)); d=Vector((Q*.72,-Q*.72,.70)).normalized(); co.location=tgt+d*46; co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler(); ca.angle=math.radians(43); ca.clip_end=300
sc.render.resolution_x,sc.render.resolution_y=1920,1080; sc.render.resolution_percentage=PCT
sc.render.engine='CYCLES'; sc.cycles.samples=24 if PCT<100 else 96; sc.cycles.use_denoising=PCT>=100; sc.cycles.max_bounces=4
try:
    pr=bpy.context.preferences.addons['cycles'].preferences
    for ty_ in('OPTIX','CUDA','HIP','ONEAPI'):
        try: pr.compute_device_type=ty_; pr.get_devices()
        except Exception: continue
        if any(q.type==ty_ for q in pr.devices):
            for q in pr.devices: q.use=q.type==ty_
            sc.cycles.device='GPU'; print('GPU',ty_); break
except Exception as e: print(e)
sc.view_settings.view_transform='Standard'
bpy.context.view_layer.update()
pts={'golem':(gx,gy,9),'orange':(*P(7.2,-5.6),1.2),'gold':(*P(1.9,-3.9),1.1),'blue':(*P(-9.6,1.6),1.1),'hit':(*P(1.4,.6),6)}
json.dump({k:[*world_to_camera_view(sc,co,Vector(v))][:2] for k,v in pts.items()},open(OUT+'.json','w'))
sc.render.filepath=OUT; bpy.ops.render.render(write_still=True); print('OK',len(F))
