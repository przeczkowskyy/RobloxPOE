# 4 plansze w 4 stylach: blender -b -P plansze.py -- figurki|lowpoly|las|zima wynik.png procent
import bpy,bmesh,sys,math,random,json
import numpy as np
from mathutils import Matrix,Vector,noise
ST,OUT,PCT=sys.argv[sys.argv.index('--')+1:][:3]; PCT=int(PCT)
random.seed(5);R=random.random;ch=random.choice;Q=2**-.5;pi=math.pi
bpy.ops.wm.read_factory_settings(use_empty=True); sc=bpy.context.scene
P=lambda s,t:((s-t)*Q,(s+t)*Q); S_=lambda x,y:((x+y)*Q,(y-x)*Q); U=lambda a,b:a+(b-a)*R()
LOW=ST=='lowpoly'
def lin(h): return [((int(h[i:i+2],16)/255+.055)/1.055)**2.4 for i in(0,2,4)]
def ss(a,b,x): x=min(1,max(0,(x-a)/(b-a))); return x*x*(3-2*x)
# ---- siatki wzorcowe: szerokość 1, dół w z=0 ----
def proto(kind):
    b=bmesh.new(); n=7 if LOW else 28
    if kind=='ball': (bmesh.ops.create_icosphere(b,subdivisions=1,radius=.5) if LOW else bmesh.ops.create_uvsphere(b,u_segments=28,v_segments=18,radius=.5)); bmesh.ops.translate(b,verts=b.verts,vec=(0,0,.5))
    elif kind=='dome':
        bmesh.ops.create_uvsphere(b,u_segments=n+1,v_segments=6 if LOW else 24,radius=.5)
        for v in b.verts: v.co.z=max(0,v.co.z)*2 if v.co.z>0 else v.co.z*.16
    elif kind in('cyl','cone','frus'):
        bmesh.ops.create_cone(b,cap_ends=True,segments=n,radius1=.5,radius2={'cyl':.5,'cone':.015,'frus':.34}[kind],depth=1); bmesh.ops.translate(b,verts=b.verts,vec=(0,0,.5))
        if not LOW and kind!='cone': bmesh.ops.bevel(b,geom=[e for e in b.edges if abs(e.verts[0].co.z-e.verts[1].co.z)<.01],offset=.05,segments=3,affect='EDGES')
    elif kind=='box':
        bmesh.ops.create_cube(b,size=1); bmesh.ops.translate(b,verts=b.verts,vec=(0,0,.5))
        if not LOW: bmesh.ops.bevel(b,geom=b.edges[:],offset=.13 if ST=='figurki' else .08,segments=4,affect='EDGES')
    elif kind=='prism':
        v=[b.verts.new(p) for p in((-.5,-.5,0),(-.5,.5,0),(-.5,0,1),(.5,-.5,0),(.5,.5,0),(.5,0,1))]
        for f in((0,2,1),(3,4,5),(0,3,5,2),(1,2,5,4),(0,1,4,3)): b.faces.new([v[i] for i in f])
        if not LOW: bmesh.ops.bevel(b,geom=b.edges[:],offset=.03,segments=2,affect='EDGES')
    elif kind=='rock':
        bmesh.ops.create_icosphere(b,subdivisions=1 if LOW else 3,radius=.5)
        for v in b.verts: v.co*=1+.45*noise.noise(v.co*2.6+Vector((3,1,2))); v.co.z+=.42
    bmesh.ops.recalc_face_normals(b,faces=b.faces); m=bpy.data.meshes.new(kind); b.to_mesh(m); b.free()
    if not LOW and kind!='prism':
        for p in m.polygons: p.use_smooth=True
    m.materials.append(None); return m
PR={};MT={};M=[Matrix.Identity(4)]
def mat(c,glow=0,vcol=False,water=False):
    k=(c,glow,vcol,water)
    if k in MT: return MT[k]
    m=bpy.data.materials.new(str(k)); m.use_nodes=True; t=m.node_tree;L=t.links.new; b=t.nodes['Principled BSDF']; I=b.inputs
    def nd(ty): return t.nodes.new(ty)
    src=None; I['Base Color'].default_value=(lin(c) if c else [1,1,1])+[1]
    if vcol: a=nd('ShaderNodeVertexColor'); a.layer_name='Col'; src=a.outputs[0]; L(src,I['Base Color'])
    I['Roughness'].default_value={'figurki':.28,'lowpoly':.85,'las':.6,'zima':.9}[ST]
    if ST=='figurki': I['Coat Weight'].default_value=.0 if vcol else .5; I['Subsurface Weight'].default_value=0; I['Roughness'].default_value=.6 if vcol else .28
    if ST=='zima':   # plamy farby
        g=nd('ShaderNodeNewGeometry'); n=nd('ShaderNodeTexNoise'); n.inputs['Scale'].default_value=1.7; n.inputs['Detail'].default_value=3; L(g.outputs['Position'],n.inputs['Vector'])
        h=nd('ShaderNodeHueSaturation'); r=nd('ShaderNodeMapRange'); r.inputs[1].default_value=.35;r.inputs[2].default_value=.65;r.inputs[3].default_value=.86;r.inputs[4].default_value=1.12; L(n.outputs[0],r.inputs[0]); L(r.outputs[0],h.inputs['Value'])
        r2=nd('ShaderNodeMapRange'); r2.inputs[1].default_value=.3;r2.inputs[2].default_value=.7;r2.inputs[3].default_value=.47;r2.inputs[4].default_value=.53; se=nd('ShaderNodeSeparateColor'); L(n.outputs['Color'],se.inputs[0]); L(se.outputs[1],r2.inputs[0]); L(r2.outputs[0],h.inputs['Hue'])
        if src: L(src,h.inputs['Color'])
        else: h.inputs['Color'].default_value=lin(c)+[1]
        L(h.outputs[0],I['Base Color'])
    if water: I['Roughness'].default_value=.08 if not LOW else .3
    if glow: I['Emission Color'].default_value=lin(c)+[1]; I['Emission Strength'].default_value=glow
    MT[k]=m; return m
def o(kind,x,y,z,w,d,h,c,rz=0,rx=0,ry=0,glow=0):
    if kind not in PR: PR[kind]=proto(kind)
    q=bpy.data.objects.new(kind,PR[kind]); sc.collection.objects.link(q); D=math.radians
    q.matrix_world=M[-1]@Matrix.Translation((x,y,z))@Matrix.Rotation(D(rz),4,'Z')@Matrix.Rotation(D(rx),4,'X')@Matrix.Rotation(D(ry),4,'Y')@Matrix.Diagonal((w,d,h,1))
    q.material_slots[0].link='OBJECT'; q.material_slots[0].material=mat(c,glow); return q
class at:
    def __init__(s,x,y,z=0,rot=0,k=1,rx=0,ry=0): D=math.radians; s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(D(rot),4,'Z')@Matrix.Rotation(D(rx),4,'X')@Matrix.Rotation(D(ry),4,'Y')@Matrix.Scale(k,4)
    def __enter__(s): M.append(M[-1]@s.m)
    def __exit__(s,*a): M.pop()
def terrain(hf,cf,step=.5,jit=0,ext=42):
    n=int(ext*2/step); pts=np.zeros((n+1,n+1,3))
    for i in range(n+1):
        for j in range(n+1):
            x=-ext+i*step+(R()-.5)*jit; y=-ext+j*step+(R()-.5)*jit; pts[i,j]=(x,y,hf(x,y))
    ix=lambda i,j:i*(n+1)+j; F=[];C=[]
    if not LOW:
        g0,g1=np.gradient(pts[...,2]); G=np.hypot(g0,g1); VC=np.array([[lin(cf(*pts[i,j],G[i,j]*1.3/step)) for j in range(n+1)] for i in range(n+1)]).reshape(-1,3)
    for i in range(n):
        for j in range(n):
            a,b,c,d=ix(i,j),ix(i+1,j),ix(i+1,j+1),ix(i,j+1)
            for f in(((a,b,c),(a,c,d)) if LOW else ((a,b,c,d),)):
                if LOW: p=pts.reshape(-1,3)[list(f)]; m=p.mean(0); sl=p[:,2].max()-p[:,2].min(); q=lin(cf(m[0],m[1],m[2],sl/step))
                k=1+(R()-.5)*(.12 if LOW else .03); C+= [[min(1,v*k) for v in q]+[1]]*len(f) if LOW else [[*VC[e],1] for e in f]; F.append(f)
    me=bpy.data.meshes.new('t'); me.from_pydata(pts.reshape(-1,3).tolist(),[],F); a=me.color_attributes.new('Col','FLOAT_COLOR','CORNER'); a.data.foreach_set('color',np.array(C,np.float32).ravel())
    if not LOW:
        for p in me.polygons: p.use_smooth=True
    me.materials.append(mat(None,vcol=True)); q=bpy.data.objects.new('t',me); sc.collection.objects.link(q)
def water(z,c,glow=0):
    me=bpy.data.meshes.new('w'); 
    if LOW:
        n=44; V=[(-44+i*2+U(-.6,.6),-44+j*2+U(-.6,.6),z+U(-.09,.09)) for i in range(n+1) for j in range(n+1)]; F=[]
        for i in range(n):
            for j in range(n): a=i*(n+1)+j; F+=[(a,a+n+1,a+n+2),(a,a+n+2,a+1)]
        me.from_pydata(V,[],F)
    else: me.from_pydata([(-60,-60,z),(60,-60,z),(60,60,z),(-60,60,z)],[],[(0,1,2,3)])
    me.materials.append(mat(c,glow,water=True)); sc.collection.objects.link(bpy.data.objects.new('w',me))
INK='2b2140'
def cat(cape='1f9a94',scarf='ef5545',fur='f79a3e',dk='cf632a',sword=True):
    for q in(-1,1): o('cyl',q*.2,0,0,.3,.36,.55,'3f5a8c');o('ball',q*.2,-.06,-.02,.36,.5,.26,'6b4030')
    o('frus',0,0,.42,.86,.66,.85,'fbe9c6');o('cyl',0,0,.55,.82,.64,.13,'7a4a30');o('frus',0,.24,.35,1.05,.5,.95,cape,0,8)
    o('ball',0,0,1.08,.86,.74,.28,scarf);o('box',.18,-.34,.8,.17,.1,.36,scarf)
    for i in range(5): o('ball',-.1-i*.1,.35+i*.1,.45+i*.17,.22,.22,.24,fur if i%2 else dk)
    o('cyl',-.5,-.05,.62,.24,.24,.52,'fbe9c6',0,0,18);o('ball',-.58,-.1,.48,.27,.27,.27,fur)
    o('cyl',.46,-.2,.75,.24,.24,.5,'fbe9c6',0,60);o('ball',.46,-.62,.78,.28,.28,.28,fur)
    if sword:
        with at(.46,-.64,.92,0,1,38): o('box',0,0,.12,.6,.16,.12,'f6c445');o('box',0,0,-.3,.1,.1,.4,'7a4a30');o('box',0,0,.24,.24,.09,1.25,'eef7ff');o('cone',0,0,1.48,.24,.09,.25,'eef7ff')
    with at(0,0,1.24,-48):
        o('box',0,0,0,1.24,1.06,1.02,fur);o('ball',0,-.42,.03,.66,.34,.4,'fff1da');o('ball',0,-.6,.27,.15,.1,.1,'ef7f80')
        for q in(-1,1):
            o('cone',q*.4,0,.92,.42,.34,.46,fur,0,0,q*10);o('cone',q*.4,-.1,.93,.24,.2,.3,'f7a9a0',0,0,q*10)
            o('ball',q*.33,-.5,.32,.22,.1,.36,INK);o('ball',q*.33-.05,-.55,.52,.08,.05,.09,'ffffff');o('ball',q*.5,-.49,.2,.18,.08,.1,'f58a78')
        for i in(-1,0,1): o('box',i*.2,-.52,.76,.09,.06,.22,dk)
def chest(c): o('box',0,0,0,1.1,.8,.55,'9a5a3a');o('box',0,0,.5,1.2,.9,.3,c);o('ball',0,-.45,.38,.22,.12,.24,'fff0a0')
def beam(x,y,z,c,h,g=3):
    with at(x,y,z,35): chest(c)
    o('cone',x,y,z+.9,.55,.55,h,c,glow=g)
    for i in range(9): a=R()*6.28;r=U(.5,1); o('ball',x+r*math.cos(a),y+r*math.sin(a),z+U(.6,h*.7),.14,.14,.14,c,glow=g)
def slash(x,y,z,cols,r=2.7):
    for l,c in enumerate(cols):
        for i in range(34):
            q=i/33; a=math.radians(-110+155*q); rr=r-l*.2; s=.24*math.sin(pi*min(1,q*.62+.36)); px,py=P(rr*math.cos(a),rr*math.sin(a)); o('ball',x+px,y+py,z+q*.8,s,s,s,c,glow=1.4)
def burst(x,y,z,cols,n=36,kind='rock'):
    for _ in range(n): a=R()*6.28;d=R()**.7*2.2;s=U(.12,.36); o(kind,x+d*math.cos(a),y+d*math.sin(a),z+U(-.8,2.4),s,s,s,ch(cols),R()*360,R()*360,glow=ch([0,0,1]))
CX,CY=P(-4,-3.2);BX,BY=P(3.6,.4)
pts={}
# =====================================================================
if ST=='figurki':
    def coast(x,y): s,t=S_(x,y); return 6.5+.12*s*s*.18-t*-1-abs(s)*.0+1.3*math.sin(s*.45)+.7*math.sin(s*1.1+1)
    def hf(x,y):
        s,t=S_(x,y); d=t+10.5+1.3*math.sin(s*.45)+.7*math.sin(s*1.1+1)-.02*s*s*.4; h=-2.4+2.4*ss(-3.5,.6,d); u=t-6.5-1.2*math.sin(s*.4)+(3.2 if abs(s-9)<0 else 0); return h+3*ss(0,1.3,u)*(1-.0)+(.12*math.sin(x*.7)*math.sin(y*.6))
    def path(x,y): s,t=S_(x,y); return abs(s+1-1.8*math.sin(t*.28))<1.9 and t>-9 or math.hypot(s-.3,(t+1.4)*1.15)<7.6
    def cf(x,y,z,sl):
        s,t=S_(x,y); d=t+10.5+1.3*math.sin(s*.45)+.7*math.sin(s*1.1+1)-.008*s*s
        if d<3 : return 'ffe6ab'
        if sl>.9: return 'e9b27a'
        return 'ffe0a0' if path(x,y) else '86d95c' if (math.sin(x*.9)+math.sin(y*.8+x*.2))>.2 else '93e268'
    terrain(hf,cf,.45);water(-.55,'35c3e6')
    def palm(s,t,k=1):
        x,y=P(s,t);z=hf(x,y)
        with at(x,y,z,R()*360,k):
            for i in range(9): o('cyl',.02*i*i*1.3,0,i*.85,.85-i*.04,.85-i*.04,.95,'c98a52' if i%2 else 'b8763f',0,0,i*1.6)
            ex=.02*64*1.3
            for i in range(8):
                with at(ex+.1,0,7.6,i*45,1): o('ball',0,1.6,-.1,1.05,3.6,.35,'3fbf6a' if i%2 else '2fa85e',0,-24)
            for i in range(3): o('ball',ex+.4*math.cos(i*2.1),.4*math.sin(i*2.1),7,.6,.6,.6,'8a5a34')
    for a in((-13,-6.5,1),(-17,-3,1.1),(15.5,-7,1.05),(19,-3,1.1),(-20,4,1.1),(12,-9.5,.85),(-8.8,-8.4,.8)): palm(*a)
    def bush(s,t,k,c):
        x,y=P(s,t);z=hf(x,y); o('cyl',x,y,z,.7*k,.7*k,2.6*k,'a8693f')
        for a,b,h,w in((0,0,1.9,4),(1.3,.4,1.7,2.7),(-1.2,.7,1.8,2.7),(.2,-1.2,1.7,2.8),(0,0,3.8,2.7)): o('ball',x+a*k,y+b*k,z+h*k,w*k,w*k,w*.88*k,c)
    for s,t,k,c in((-18,9,1.4,'4fc36a'),(-13.5,12,1.3,'ff9db5'),(17,6.8,1.4,'4fc36a'),(21,3,1.3,'ffb347'),(12.6,4.2,1,'ff9db5'),(-14.5,2.8,1,'ffb347'),(-10,14.5,1.4,'4fc36a')): bush(s,t,k,c)
    # zamek na skarpie
    def tower(s,t,r,h,c):
        x,y=P(s,t);z=3; o('cyl',x,y,z,2*r,2*r,h,'fff3dc');o('cyl',x,y,z,2.25*r,2.25*r,.9,'e3cda6');o('cyl',x,y,z+h-.5,2.35*r,2.35*r,.8,'ffd9a0')
        o('cone',x,y,z+h+.2,2.9*r,2.9*r,2.7*r,c);o('ball',x,y,z+h+2.6*r,.5,.5,.5,'ffd23f')
        with at(x,y,z,45):
            for hh in(h*.3,h*.65): o('ball',0,-r+.02,hh,1,.3,1.5,'3f6fb0');o('ball',0,-r+.1,hh-.15,1.3,.3,1.85,'ffd9a0')
    for a in((1,11.5,2,9.5,'ff5d5d'),(9.4,10.2,2.2,8,'ff5d5d'),(5.2,14.5,2.8,13,'3f9fe8')): tower(*a)
    with at(*P(5.2,11.4),3,45):
        o('box',0,0,0,7,2,6,'fff3dc');o('box',0,-1,0,3.4,.6,4.4,'ffd9a0');o('ball',0,-1.1,-1.8,2.5,.6,5.4,'a8603c');o('ball',.6,-1.45,1.4,.25,.2,.25,'ffd23f')
        for i in range(5): o('box',-2.9+i*1.45,-.6,5.8,.95,.8,.9,'ffd9a0')
        for i in range(5): o('box',0,-2.2-i*.75,-.7-i*.6,3.4,.95,.8,'e3cda6')
    # domki
    def hut(s,t,c,rot,k=1):
        x,y=P(s,t)
        with at(x,y,hf(x,y),rot,k): o('cyl',0,0,0,5,5,3.4,'fff3dc');o('cyl',0,0,0,5.3,5.3,.5,'e3cda6');o('dome',0,0,3.2,6.6,6.6,3.2,c);o('ball',0,-2.4,-1,1.6,.5,3.7,'3f9fe8');o('cyl',1.4,1,5,.9,.9,1.8,'e3cda6');o('ball',1.6,-2,1.4,1,.5,1.1,'ffe98a',glow=.6);o('ball',-1.6,-2,1.4,1,.5,1.1,'ffe98a',glow=.6)
    hut(-12.6,6.4,'ff7f6e',50);hut(-9.2,-1.2,'ffc23f',70,.78);hut(11.6,-2.6,'3fc0b0',25,.8)
    # łódka, molo, skarby
    for i in range(9): x,y=P(-3.2+0*i,-10.4-i*.95); o('box',x,y,-.1,3,.85,.25,'c98a52',45)
    for i in(0,4,8):
        for q in(-1,1): x,y=P(-3.2+q*1.5,-10.4-i*.95); o('cyl',x,y,-1.6,.45,.45,2.3,'9a6238')
    with at(*P(3.4,-13.8),-.8,70): o('ball',0,0,-.3,2.2,4.6,1.7,'ff5d5d');o('ball',0,0,.45,1.8,4,.9,'c98a52');o('cyl',0,0,.6,.2,.2,4,'9a6238');o('cone',.6,0,1.4,2.2,.15,3,'fff8ea')
    for _ in range(60):
        s,t=U(-22,22),U(-8,16);x,y=P(s,t)
        if path(x,y) or cf(x,y,0,0)[0]=='f': continue
        c=ch(['ffffff','ffd23f','ff8fa8']); z=hf(x,y)
        for i in range(5): o('ball',x+.17*math.cos(i*1.26),y+.17*math.sin(i*1.26),z+.3,.22,.22,.16,c)
        o('ball',x,y,z+.33,.18,.18,.18,'ffb020')
    def crab(c,boss=False):
        o('ball',0,0,.6,4,2.9,2.2,c);o('ball',0,-.25,.5,3.5,2.6,1.2,'ffe6c8')
        for q in(-1,1):
            for i in range(3): o('ball',q*(1.9+i*.1),.7-i*.55,0,1.5,.4,.45,c,q*(20-i*18),0,q*25)
            o('ball',q*2.1,-1.2,.9,1.1,1,.9,c); o('ball',q*2.6,-2,1.1,1.9,1.5,1.7,c); o('cone',q*2.35,-2.6,2,.7,.6,1.3,'fff3dc',0,35,q*8);o('cone',q*3,-2.6,1.9,.6,.6,1.1,'fff3dc',0,35,q*22)
            o('cyl',q*.6,-.9,2.4,.25,.25,.8,c);o('ball',q*.6,-1,2.9,.9,.8,.95,'ffffff');o('ball',q*.55,-1.33,3.1,.42,.25,.52,INK);o('box',q*.6,-1.35,3.65,.8,.2,.18,'a8302f',0,0,q*18)
        o('ball',0,-1.45,1.15,1,.25,.3,INK)
        if boss:
            o('cyl',0,.3,2.6,1.9,1.9,.6,'ffd23f')
            for i in range(6): o('cone',.8*math.cos(i*1.047),.3+.8*math.sin(i*1.047),3,.5,.5,.95,'ffd23f');o('ball',.8*math.cos(i*1.047),.3+.8*math.sin(i*1.047),3.9,.25,.25,.25,'ff5d5d')
    with at(BX,BY,0,10,1.75): crab('ff6a4f',True)
    for s,t,r in((7.6,-5.6,-60),(9.8,-6.2,-70),(9,-4,-50)):
        with at(*P(s,t),0,r,.36): crab('ff9a4a')
    cols=('ffffff','bff2ff','5fd0f5'); BC=['bff2ff','ffffff','5fd0f5','ffd23f']; loot='ffb020'
elif ST=='lowpoly':
    def riv(x,y): s,t=S_(x,y); return abs(s+13.5+2.6*math.sin(t*.24)+t*.25)
    def hf(x,y):
        s,t=S_(x,y); h=.25*noise.noise(Vector((x*.25,y*.25,0)))
        wob=2.2*noise.noise(Vector((s*.14,t*.14,4)))
        for k in range(4): h+=2.6*ss(0,.5,t-9.5-k*2.6+wob*1.6+(-5 if abs(s-3)<5.6 else 0)); h+=2.4*ss(0,.5,s-14.5-k*2.3+wob*1.5)
        h+=2.4*ss(0,.5,-s-21+wob)
        return h-2.6*(1-ss(2,4,riv(x,y)))
    def cf(x,y,z,sl):
        s,t=S_(x,y)
        if sl>.75: return ch(['e07a4a','d96b42','eb8d55','c95d3f'])
        if riv(x,y)<5.6 and z<1: return ch(['8fc95a','a4d468','7dbd55'])
        if z>1.2: return ch(['f4b26a','f7bd78'])
        if math.hypot(s+.4,(t+1.4)*1.1)<7.4: return ch(['fbdca0','ffe7b5','f7d08e'])
        return ch(['f9c983','fbd291','f6bf75'])
    terrain(hf,cf,1.15,.7);water(-.8,'2cc4c0')
    def palm(s,t,k):
        x,y=P(s,t);z=max(-.3,hf(x,y))
        with at(x,y,z,R()*360,k):
            for i in range(6): o('frus',.05*i*i,0,i*1.2,.8-i*.05,.8-i*.05,1.35,ch(['a86a44','96593a']),i*20,0,i*2.4)
            for i in range(7):
                with at(1.6,0,7.3,i*51.4): o('cone',0,.1,.2,1.3,.3,2.3,ch(['3fae6a','57c276']),0,-68);o('cone',0,2.1,1.0,1.1,.25,2.1,ch(['2f9a5e','3fae6a']),0,-118)
    for a in((-9.4,-7,1),(-17.6,-5.6,1.1),(-10.8,1.6,1),(-18.4,2.4,1.15),(-9.6,8,1.1),(-16.6,9.6,1.1),(-5.6,-11.4,.9)): palm(*a)
    # świątynia z kocim sfinksem
    with at(*P(3,11),0,45):
        for k in range(4): o('box',0,-2.8+k*.9,0,11-k*.6,2,.45*(k+1),ch(['f3cf8f','ecc27d']))
        for i in range(6): o('box',0,2+i*.7,1.6+i*1.7,13-i*2,8-i*1.2,1.75,ch(['f0c680','f6d394','e8b870']))
        for q in(-1,1):
            for u in(3,5): o('frus',q*u,-2,1.6,1.5,1.5,6,'f9deaa');o('box',q*u,-2,7.4,1.9,1.9,.6,'2cb3b0');o('box',q*u,-2,1.6,1.9,1.9,.5,'2cb3b0')
        o('box',0,-2,8,13,2.2,1,'f3cf8f');o('box',0,-3.1,8.2,12.4,.2,.6,'2cb3b0');o('box',0,-1.95,1.6,3.2,.4,5.4,'3b2a56')
        o('rock',0,-2.9,7.3,2,1,2,'ffcf4a')
    for q,s in((-1,-6),(1,11.6)):
        with at(*P(s,6.9),0,45+q*12,1.25):
            c='e9b768'; o('box',0,0,0,2.8,5,.8,'d99a58');o('box',0,.6,.8,2,3.4,1.9,c);o('box',0,-.7,.8,1.7,1.5,3,c);o('box',0,-1,3.3,2.2,1.9,1.9,'f3c87c')
            for u in(-1,1): o('cone',u*.7,-.9,5,.8,.7,1.1,'f3c87c');o('box',u*.7,-2,.8,.7,1.6,.6,c);o('box',u*.45,-1.97,4.2,.4,.1,.35,'2cb3b0')
            o('box',0,-.7,3.05,2,1.8,.4,'2cb3b0')
    for s,t,k in((13.5,-6,1.3),(12.4,3.8,1),(-3.4,7.2,.8),(16,-10,1.5),(7.6,-11.5,1.1),(-6.4,4.6,.7)):
        x,y=P(s,t); z=hf(x,y); o('rock',x,y,z-.3,2.6*k,2.2*k,1.9*k,ch(['e07a4a','eb9a62']),R()*360); o('rock',x+1.5*k,y,z-.2,1.3*k,1.2*k,k,'c95d3f',R()*360)
    for s,t,k in((11.2,-8.6,1),(14.4,-2.6,1.2),(9.9,5.6,1),(-6.6,-8.8,.8),(-3.6,5.4,1)):
        x,y=P(s,t); z=hf(x,y)
        with at(x,y,z,R()*90,k): o('cyl',0,0,0,.9,.9,3.2,'4fae62');o('ball',0,0,2.9,.9,.9,.7,'4fae62');o('cyl',.8,0,1.3,.5,.5,1.6,'62c072');o('box',.5,0,1.2,1,.45,.45,'62c072');o('cyl',-.8,0,1.7,.5,.5,1.2,'62c072');o('box',-.5,0,1.6,1,.45,.45,'62c072');o('rock',0,0,3.3,.6,.6,.5,'ff6f91')
    for i in range(70):
        s,t=U(-22,16),U(-13,9);x,y=P(s,t);z=hf(x,y)
        if 4<riv(x,y)<6.5:
            for _ in range(3): o('cone',x+U(-.3,.3),y+U(-.3,.3),z,.22,.22,U(.6,1.2),ch(['5fae46','8fd05c']),0,U(-14,14),U(-14,14))
        elif riv(x,y)>7 and i%3==0: o('rock',x,y,z-.05,.5,.4,.35,ch(['e8a868','d98a55']),R()*360)
    def scorp(c,c2):
        for i in range(4): o('ball',0,-1+i*1.05,.7,2.6-i*.35,1.6,1.5-i*.12,c if i%2 else c2)
        for i in range(6): a=i*.42; o('ball',0,2.4+1.9*math.sin(a*1.15),1.2+i*.85,1.05-i*.09,1.05-i*.09,1.1,c2 if i%2 else c)
        o('cone',0,2.1,6.3,.7,.7,1.6,'2cc4c0',0,115,glow=.8)
        for q in(-1,1):
            for i in range(3): o('box',q*1.9,-.6+i*1.1,.5,2,.35,.35,c2,q*(-10+i*12),0,q*-28);o('cone',q*2.8,-.75+i*1.3,0,.4,.4,1.3,c)
            o('box',q*1.7,-1.9,.8,.6,2,.6,c2,q*30);o('rock',q*2.4,-3.2,.5,1.7,1.9,1.5,c);o('cone',q*2.05,-4.1,.9,.6,.6,1.6,'fbe3b4',0,95);o('cone',q*2.85,-4.1,.9,.6,.6,1.6,'fbe3b4',0,95)
            o('ball',q*.5,-1.85,1.6,.5,.3,.5,'ffe95a',glow=1.5);o('box',q*.5,-1.95,2,.8,.25,.18,INK,0,0,q*18)
        o('rock',0,.2,1.9,1.1,1.1,1.1,'ffcf4a')
    with at(BX+.6,BY+.8,0,12,1.55): scorp('7a4fb0','9a6ad0')
    for s,t,r in((7.8,-6,-60),(9.8,-5.4,-70),(9,-3.4,-50)):
        with at(*P(s,t),0,r,.33): scorp('c9465a','e8667a')
    cols=('fff6cf','ffd45a','ff9440'); BC=['ffd45a','ff9440','9a6ad0','fff6cf']; loot='ff8a3c'
elif ST=='las':
    def riv(x,y): s,t=S_(x,y); return abs(t+11.6+1.5*math.sin(s*.3)-.03*s) if s<40 else 9
    def hf(x,y): s,t=S_(x,y); return .5*noise.noise(Vector((x*.16,y*.16,0)))*ss(5,10,math.hypot(s-.3,t+1.2))+2.6*ss(0,2.4,t-8.6+1.6*math.sin(s*.5))+2*ss(0,2.4,abs(s)-17+math.sin(t))-2.2*(1-ss(1.3,3.2,riv(x,y)))
    def cf(x,y,z,sl):
        s,t=S_(x,y)
        if math.hypot(s-.3,(t+1.4)*1.1)<7.2+.6*math.sin(s*2)+.5*math.sin(t*2.3) or abs(s+.5-1.5*math.sin(t*.3))<1.5 and t>0: return '6f6aa8' if (int(x*.8)+int(y*.8))%2 else '655f9e'
        return '2f7a78' if math.sin(x*.8)+math.sin(y*.7)>0 else '296a72'
    terrain(hf,cf,.5);water(-1,'25d3d8',.9)
    def shroom(s,t,h,w,c,g=1.1,lean=0):
        x,y=P(s,t);z=hf(x,y)-.15
        with at(x,y,z,R()*360,1,lean):
            o('frus',0,0,0,w*.3,w*.3,h,'d9c8f0');o('ball',0,0,h*.55,w*.34,w*.34,.5,'b9a4e0');o('dome',0,0,h-.25,w,w,w*.42,c,glow=g*.33);o('cyl',0,0,h-.38,w*.86,w*.86,.2,'ffe9c2',glow=g)
            for i in range(7): a=i*2.4;r=w*(.12+.045*i); o('ball',r*math.cos(a),r*math.sin(a),h-.35+w*.42*math.sqrt(max(0,1-(2*r/w)**2)),w*.12,w*.12,w*.06,'fff6d8',glow=g*1.2)
    for a in((-13,7.4,9,7,'ff5f9e'),(-18.5,1.5,11,8,'8f6bff'),(14,7.6,10,7.6,'2fc4ff'),(19.5,1.6,9,7,'ff7a4a'),(-15.6,-5.6,5.5,4.6,'2fc4ff'),(12.6,-3,4.8,4,'ff5f9e'),(17.6,-7,7,5.6,'8f6bff'),(-10.6,2.4,4,3.4,'ff9a4a'),(9.6,11.5,7,5.4,'8f6bff'),(-7.4,12.6,9,6.4,'2fc4ff')): shroom(*a)
    for _ in range(46):
        s,t=U(-22,22),U(-9,12)
        if math.hypot(s-.3,t+1.4)<7.8: continue
        shroom(s,t,U(.5,1.5),U(.6,1.4),ch(['ff5f9e','2fc4ff','ffb04a','8f6bff']),1.6)
    for _ in range(170):
        s,t=U(-23,23),U(-9.5,14)
        if math.hypot(s-.3,t+1.4)<7.6: continue
        x,y=P(s,t);z=hf(x,y)
        for _ in range(4): o('cone',x+U(-.35,.35),y+U(-.35,.35),z-.05,.16,.16,U(.5,1.2),ch(['3fb59a','2f9a8c','57cfa8']),0,U(-18,18),U(-18,18))
    # brama-księżyc z ruin
    with at(*P(3,8.4),1.0,45):
        for i in range(21):
            a=-.62+i*(pi+1.24)/20; o('box',5.2*math.cos(a),0,4.6+5.2*math.sin(a),1.75,1.9,1.45,ch(['8a86c8','9a96d6','7c78ba']),0,0,90-math.degrees(a)+90)
        for q in(-1,1): o('box',q*4.8,0,-1,3,2.8,2,'7c78ba');o('box',q*4.8,-1.3,1,.9,.9,1.4,'ffd36a',glow=2.4)
        o('cyl',0,.2,4.9,8,8,.15,'7ff0ff',0,90,glow=.75)
        for i in range(5): o('box',0,-1.6-i*.8,.5-i*.42,4.6,1,.7,'8a86c8')
        for i in range(12): a=i*.6-.4; o('ball',5.2*math.cos(a)+U(-.4,.4),-1,4.6+5.2*math.sin(a),.8,.6,.7,ch(['2f9a8c','3fb59a']))
    # most i latarnie
    for i in range(11): x,y=P(-4.6,-15.6+i*.85); o('box',x,y,-.25+.7*math.sin(i/10*pi),3.4,.8,.3,'8a5a78',45)
    for s,t in((-6.6,-7.4),(-2.4,-8),(7.8,-7.6),(-8,-2.6),(8.8,3.4)):
        x,y=P(s,t);z=hf(x,y); o('cyl',x,y,z,.25,.25,3.2,'4a3a6a');o('box',x,y,z+3.1,.8,.8,.95,'ffc95a',45,glow=3);o('cone',x,y,z+4,1.3,1.3,.7,'6a4a8a')
    for _ in range(90): s,t=U(-22,22),U(-13,12);x,y=P(s,t);w=U(.07,.17); o('ball',x,y,hf(x,y)+U(.8,6),w,w,w,ch(['fff08a','a8ffea','ffc0e8']),glow=5)
    def frog(c,b2):
        o('ball',0,.3,.1,5,4.6,3.6,c);o('ball',0,-.9,.1,4.3,2.8,2.6,b2);o('ball',0,-.9,1.55,4.5,3,1.7,c)
        for q in(-1,1):
            o('ball',q*2.4,.9,0,2,2.8,2.1,c);o('ball',q*2.5,-1.4,-.05,1.5,2.1,.6,c);o('ball',q*1.3,-1.1,2.6,1.6,1.5,1.6,c);o('ball',q*1.35,-1.6,2.95,1.05,.8,1.05,'ffe95a',glow=1.3);o('ball',q*1.35,-1.98,3.1,.35,.2,.75,INK);o('ball',q*1.7,-2.15,1.75,.6,.25,.35,'ff8fb0')
        o('ball',0,-2.36,1.72,2.6,.3,.16,INK)
        for x,y,z,w,cc in((0,.9,3.2,2.6,'ff5f9e'),(-1.4,1.5,2.7,1.7,'ffb04a'),(1.4,1.6,2.6,1.9,'2fc4ff'),(.6,2.2,2.2,1.2,'8f6bff')): o('frus',x,y,z,w*.3,w*.3,1.4,'d9c8f0');o('dome',x,y,z+1.3,w,w,w*.45,cc,glow=.6);o('cyl',x,y,z+1.2,w*.85,w*.85,.12,'ffe9c2',glow=1.4)
    with at(BX,BY,.05,8,1.35): frog('4fbf7a','d8f0a8')
    for s,t,r in((7.4,-5.4,-60),(9.4,-6,-70),(9.2,-3.6,-50)):
        with at(*P(s,t),.3,r,1.1):
            o('ball',0,0,0,1.1,1.1,1.2,'b8a0ff',glow=.5);o('cone',0,.1,.95,.6,.6,.9,'b8a0ff',0,-18,glow=.5)
            for q in(-1,1): o('ball',q*.24,-.5,.5,.22,.12,.34,INK)
    cols=('ffffff','fff08a','ffb04a'); BC=['fff08a','7ff0ff','ff5f9e','ffffff']; loot='ff9a3c'
else:
    def lake(x,y): s,t=S_(x,y); return math.hypot((s-12)/1.35,t+11.5)
    def hf(x,y):
        s,t=S_(x,y); return .35*noise.noise(Vector((x*.2,y*.2,1)))+2.6*ss(0,1.6,t-6.8+1.2*math.sin(s*.42)-(3 if abs(s+2)<0 else 0))+2.4*ss(0,2,t-15)-.9*(1-ss(5.2,6.2,lake(x,y)))
    def path(x,y): s,t=S_(x,y); return abs(s+1.5-2*math.sin(t*.25))<1.7 or math.hypot(s-.3,(t+1.4)*1.1)<7
    def cf(x,y,z,sl):
        if lake(x,y)<5.3: return '86cdea' if noise.noise(Vector((x*.35,y*.35,2)))>-.05 else 'c4ecf7'
        if sl>.85: return '8c8fc0'
        return ch(['d9bd9f','cfae94','e3cbb0']) if path(x,y) else ch(['f6f8ff','e6edff','fffaf4','dfe6fb'])
    terrain(hf,cf,.5)
    def pine(s,t,k):
        x,y=P(s,t);z=hf(x,y); o('cyl',x,y,z,.9*k,.9*k,2*k,'7a4a3c')
        for i in range(5): w=(5-i*.85)*k; o('cone',x,y,z+(1.1+i*1.45)*k,w,w,2.7*k,ch(['2f7a6a','3a8c74','286a62']),R()*40);o('cone',x+.1,y-.05,z+(1.95+i*1.45)*k,w*.72,w*.72,2*k,'f2f6ff',R()*40)
    for a in((-18,-4,1.15),(-15,-7.6,1),(-20.5,2,1.3),(17.6,-3.6,1.15),(20.8,.8,1.3),(16,3.8,1.1),(-9.4,14,1.3),(20,8,1.3),(-21,9,1.3),(-10.4,-10.6,.8),(12.5,12,1.2)): pine(*a)
    def house(s,t,rot,w,h,c,rf):
        x,y=P(s,t)
        with at(x,y,hf(x,y)-.1,rot):
            o('box',0,0,0,w+.5,5.5,.8,'9a94b4');o('box',0,0,.5,w,5,h,c);o('prism',0,0,h+.4,w+1.3,6.8,3.6,rf);o('prism',0,0,h+.95,w+1.1,6.2,3.5,'f7f9ff')
            for q in(-1,1): o('box',q*(w/2-.15),-2.5,.5,.4,.3,h,'7a4a3c')
            o('box',0,-2.55,h/2+.5,w,.25,.35,'7a4a3c');o('box',-w*.2,-2.6,.3,1.6,.3,3,'2f6f8c');o('ball',-w*.2+.5,-2.8,1.5,.18,.18,.18,'ffd23f')
            for u,z in((w*.27,1.4),(-w*.25,h/2+1.2),(w*.25,h/2+1.2)): o('box',u,-2.55,z,1.5,.25,1.6,'fff0d8');o('box',u,-2.64,z+.2,1.05,.25,1.15,'ffd25a',glow=1.6);o('box',u,-2.75,z-.15,1.6,.5,.3,'f7f9ff')
            o('box',w*.3,1,h+1.6,1.1,1.1,3,'a86a5c');o('box',w*.3,1,h+4.5,1.3,1.3,.35,'f7f9ff')
            for i in range(9): o('ball',-w/2+w*i/8,-3,h+.15-.35*math.sin(i%4/4*pi*1.0),.3,.3,.35,ch(['ff6a4a','ffd23f','5fd0a0','6fb0ff']),glow=2)
    house(-13.4,5.2,55,7,5.4,'e8b090','c94a42');house(-6,9.4,45,7,6,'f0cf9a','b8473f');house(3.2,10.2,45,8,6.6,'dd8f7f','a83f4a');house(11,8,35,7,5.4,'f0cf9a','c94a42')
    # wieża zegarowa
    with at(*P(-1.4,14.5),4.5,45): o('box',0,0,0,4.6,4.6,13,'b8a8d0');o('box',0,0,12.6,5.4,5.4,.8,'f7f9ff');o('cyl',0,-2.4,9,3,3,.3,'fff0d0',0,90,glow=1)
    # wielka choinka-latarnia, stragany, lampy
    with at(*P(-9.6,.6),0,0,1):
        o('cyl',0,0,0,1,1,1.6,'7a4a3c')
        for i in range(5): w=5-i*.9;o('cone',0,0,1+i*1.35,w,w,2.6,'2f8a68' if i%2 else '37976f',i*20)
        for i in range(46): q=i/45;a=i*.95;r=2.35*(1-q)+.12;o('ball',r*math.cos(a),r*math.sin(a),1.2+q*6.9,.32,.32,.32,ch(['ffd23f','ff5a5a','6fd0ff','ffffff']),glow=1.8)
        for i in range(5): o('cone',0,0,8.5,.4,.3,1,'ffe05a',0,0,i*72,glow=3)
    def stall(s,t,r,c):
        with at(*P(s,t),.05,r):
            o('box',0,0,0,3.8,1.7,1.4,'a8694a')
            for q in(-1,1): o('box',q*1.8,-.7,1.2,.2,.2,2,'7a4a3c');o('box',q*1.8,.7,1.2,.2,.2,2.6,'7a4a3c')
            for i in range(8): o('box',-1.9+i*.54,0,3.1,.56,2.6,.3,c if i%2 else 'fff6ea',0,12)
            for i in range(10): o('ball',-1.5+i%5*.75,-.4+(i//5)*.6,1.35,.5,.5,.5,ch(['ff7a4a','ffd23f','c94a62','8fd05c']))
    stall(-9,-4.6,75,'d9484a');stall(9.4,2.6,-15,'2f8f9a')
    for s,t in((-5.6,-8),(7.6,-6.6),(-6.6,5.4),(10.6,-2)):
        x,y=P(s,t);z=hf(x,y); o('cyl',x,y,z,.28,.28,3.4,'3f3a5a');o('box',x,y,z+3.3,.85,.85,1,'ffc95a',45,glow=3);o('cone',x,y,z+4.25,1.4,1.4,.7,'f7f9ff')
    for s,t in((-7.6,-7.2),(12.8,-4.2)):
        with at(*P(s,t),.0,40,.95): o('ball',0,0,0,1.8,1.8,1.6,'f7f9ff');o('ball',0,0,1.3,1.3,1.3,1.2,'f7f9ff');o('ball',0,0,2.2,.95,.95,.9,'f7f9ff');o('cone',0,-.4,2.55,.18,.18,.7,'ff8a3c',0,90);o('cyl',0,0,3,.8,.8,.5,INK);o('cyl',0,0,2.2,1.05,1.05,.22,'d9484a')
    def yeti():
        c='cfd8ff';d='8f9be0'
        for q in(-1,1): o('ball',q*1.15,0,0,2,2.2,2,c);o('ball',q*1.15,-.7,-.05,1.7,1.8,.8,d)
        o('ball',0,0,1,5,3.8,4.6,c);o('ball',0,-.8,1.4,3.6,2.7,3.2,'eef2ff');o('ball',0,-.5,4.3,3.5,3.1,3,c);o('ball',0,-1.45,4.6,2.6,1.5,2,d)
        for q in(-1,1):
            o('ball',q*2.8,-.2,2.5,1.9,2,3,c,0,0,q*-22);o('ball',q*3.4,-1,1,2.1,2.1,2.2,c);o('ball',q*3.45,-1.6,.9,1.6,1.3,1.2,d)
            o('ball',q*.58,-2.1,5.55,.55,.3,.7,'ffffff');o('ball',q*.55,-2.25,5.65,.3,.2,.42,INK);o('ball',q*.62,-2.15,6.25,1,.4,.32,'ffffff',0,0,q*20)
            o('cone',q*1.35,-.3,6.5,.8,.8,1.5,'f0d9a8',0,0,q*32);o('cone',q*.4,-2.25,4.85,.25,.2,.42,'ffffff')
        o('ball',0,-2.15,4.8,1.3,.3,.32,INK);o('cyl',0,-.2,4,3.5,3.1,.75,'d9484a');o('box',1,-1.9,2.5,.9,.35,1.9,'d9484a')
        for i in range(26): a=R()*6.28;o('cone',2.1*math.cos(a),1.5*math.sin(a),U(1.6,3.4),.7,.7,.9,c,math.degrees(a)+90,125)
    with at(BX,BY,0,12,1.12): yeti()
    for s,t,r in((7,-5,-60),(9,-5.6,-70),(8.6,-3.2,-50)):
        with at(*P(s,t),.05,r,1.05):
            o('ball',0,0,0,1.1,1,1.2,'5f7fe0');o('ball',0,-.25,.05,.8,.65,.8,'eef2ff')
            for q in(-1,1): o('cone',q*.35,0,.95,.3,.3,.6,'c4ecf7',0,0,q*18);o('ball',q*.22,-.48,.65,.2,.1,.26,INK)
    for _ in range(150): s,t=U(-24,24),U(-15,14);x,y=P(s,t);w=U(.09,.2);o('ball',x,y,U(1,14),w,w,w,'ffffff',glow=.4)
    cols=('ffffff','ffe08a','ff8a4a'); BC=['ffffff','c4ecf7','ffe08a','8f9be0']; loot='ff8a3c'
# ---- wspólna akcja ----
with at(CX,CY,.05,112,1.22): cat()
slash(CX,CY,1.2,cols); hx,hy=P(.1,-1.4); burst(hx,hy,1.8,BC,34,'ball' if ST in('figurki','las') else 'rock')
beam(*P(6.4,-8.4),.05,loot,6,2.2); beam(*P(-1.4,-7.6),.05,'ffd23f',3.2,2)
# ---- światło ----
W=dict(figurki=('8fd0ff',.85,'ffe9c4',3.4),lowpoly=('b9b4ff',.72,'ffd9a0',3.5),las=('3a4aa6',.7,'a9bcff',1.0),zima=('a3aef0',.72,'ffcb98',3.1))[ST]
w=bpy.data.worlds.new('w');sc.world=w;w.use_nodes=True;nt=w.node_tree;bg=nt.nodes.get('Background')
if not bg: bg=nt.nodes.new('ShaderNodeBackground');nt.links.new(bg.outputs[0],(nt.nodes.get('World Output') or nt.nodes.new('ShaderNodeOutputWorld')).inputs[0])
bg.inputs[0].default_value=lin(W[0])+[1];bg.inputs[1].default_value=W[1]
su=bpy.data.lights.new('s','SUN');su.energy=W[3];su.color=lin(W[2]);su.angle=.05;so=bpy.data.objects.new('s',su);so.rotation_euler=Vector((.38,.88,-1.1 if ST!='zima' else -.8)).to_track_quat('-Z','Y').to_euler();sc.collection.objects.link(so)
if ST=='las':
    for s,t,z,c,e in((-13,3,7,'ff5f9e',900),(13,3,7,'2fc4ff',900),(-4,-3,5,'ffd08a',420),(2,5,6,'7ff0ff',700),(8,-7,4,'ffa04a',350),(-16,-5,5,'8f6bff',700),(-6.6,-7.4,4,'ffc95a',250)):
        l=bpy.data.lights.new('p','POINT');l.energy=e;l.color=lin(c);l.shadow_soft_size=1;q=bpy.data.objects.new('p',l);q.location=(*P(s,t),z);sc.collection.objects.link(q)
ca=bpy.data.cameras.new('c');co=bpy.data.objects.new('c',ca);sc.collection.objects.link(co);sc.camera=co;ca.clip_end=400
d=Vector((.51,-.51,.66)).normalized();tg=Vector((*P(.2,.6),1.6));co.location=tg+d*60;co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler();ca.angle=math.radians(38)
if ST=='figurki': ca.dof.use_dof=True;ca.dof.focus_distance=60;ca.dof.aperture_fstop=.03
r=sc.render;r.resolution_x,r.resolution_y=1920,1080;r.resolution_percentage=PCT;r.engine='CYCLES';sc.cycles.samples=110 if PCT>=100 else 40;sc.cycles.use_denoising=True;sc.cycles.max_bounces=4;sc.view_settings.view_transform='Standard'
try:
    pr=bpy.context.preferences.addons['cycles'].preferences;pr.compute_device_type='OPTIX';pr.get_devices()
    for q in pr.devices:q.use=q.type=='OPTIX'
    sc.cycles.device='GPU'
except Exception as e:print(e)
r.filepath=OUT;bpy.ops.render.render(write_still=True);print('OK',ST,len(sc.objects))
