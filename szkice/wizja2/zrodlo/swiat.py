# Malowane drewno: blender -b -P swiat.py -- swiat|skala|kot|itemy wynik.png procent
import bpy,sys,math,random,json
import numpy as np
from mathutils import Matrix,Vector
from bpy_extras.object_utils import world_to_camera_view
MODE,OUT,PCT=sys.argv[sys.argv.index('--')+1:][:3]; PCT=int(PCT)
random.seed(11); R=random.random; ch=random.choice; Q=2**-.5
bpy.ops.wm.read_factory_settings(use_empty=True); sc=bpy.context.scene
P=lambda s,t:((s-t)*Q,(s+t)*Q); ST=lambda x,y:((x+y)*Q,(y-x)*Q)
def lin(h):
    c=[int(h[i:i+2],16)/255 for i in(0,2,4)]; return [v/12.92 if v<=.04045 else ((v+.055)/1.055)**2.4 for v in c]
BX=[];MM=[];C=[];MI=[];M=[Matrix.Identity(4)]
def box(x,y,z,w,d,h,col,a=1.,var=.05,glow=0):
    k=1+(R()-.5)*2*var; c=[min(1,v*k) for v in lin(col)]+[a]
    BX.append((x,y,z+h/2,w/2,d/2,h/2)); C.append(c); MI.append(glow); MM.append(M[-1])
class at:
    def __init__(s,x,y,z=0,rot=0,k=1,tx=0,ty=0): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(rot),4,'Z')@Matrix.Rotation(math.radians(tx),4,'X')@Matrix.Rotation(math.radians(ty),4,'Y')@Matrix.Scale(k,4)
    def __enter__(s): M.append(M[-1]@s.m)
    def __exit__(s,*a): M.pop()
# ---- maska farby ----
N=512;W=80.
def paint(x,y):
    s,t=ST(x,y); v=-s*.95-t*.12+3.2+1.6*math.sin(t*.42+.6)+.9*math.sin(t*1.1)+.6*math.sin(s*1.2)
    for a,b,r in((9.4,-8.2,2),(14,3,1.3),(5.5,-5.6,.9)): v=max(v,(r-math.hypot(s-a,t-b))*2)
    return v
mask=np.zeros((N,N,4),np.float32);mask[...,3]=1
if MODE!='swiat': mask[...,0]=1
if MODE=='swiat':
    for j in range(N):
        for i in range(N): mask[j,i,0]=paint((i+.5)/N*W-W/2,(j+.5)/N*W-W/2)*.12+.5
MASK=bpy.data.images.new('m',N,N,float_buffer=True); MASK.colorspace_settings.name='Non-Color'; MASK.pixels.foreach_set(mask.ravel()); MASK.update()
def material(glow):
    m=bpy.data.materials.new('g' if glow else 'p'); m.use_nodes=True; t=m.node_tree;n=t.nodes;L=t.links.new;n.clear()
    def nd(ty,**k):
        q=n.new(ty)
        for a,v in k.items(): setattr(q,a,v)
        return q
    def mt(op,a,b=0.):
        q=nd('ShaderNodeMath',operation=op)
        for i,v in enumerate((a,b)):
            if isinstance(v,(int,float)): q.inputs[i].default_value=v
            else: L(v,q.inputs[i])
        return q.outputs[0]
    def mix(f,a,b):
        q=nd('ShaderNodeMix',data_type='RGBA')
        for i,v in((0,f),(6,a),(7,b)):
            if isinstance(v,(int,float,list)): q.inputs[i].default_value=v
            else: L(v,q.inputs[i])
        return q.outputs[2]
    col=nd('ShaderNodeVertexColor',layer_name='Col'); g=nd('ShaderNodeNewGeometry'); al=col.outputs['Alpha']
    def vm(sc_,add=(0,0,0),src=None):
        q=nd('ShaderNodeVectorMath',operation='MULTIPLY_ADD'); L(src or g.outputs['Position'],q.inputs[0]); q.inputs[1].default_value=sc_; q.inputs[2].default_value=add; return q.outputs[0]
    no=nd('ShaderNodeTexNoise'); no.inputs['Scale'].default_value=1; no.inputs['Detail'].default_value=3; L(vm((1.1,8,8) if MODE=='swiat' else (3,22,22)),no.inputs['Vector']); grain=no.outputs[0]
    mk=nd('ShaderNodeTexImage',image=MASK,interpolation='Linear'); L(vm((1/W,1/W,0),(.5,.5,0)),mk.inputs[0]); sp=nd('ShaderNodeSeparateColor'); L(mk.outputs[0],sp.inputs[0])
    # brzeg farby: pędzel z włosiem
    br=nd('ShaderNodeTexNoise'); br.inputs['Scale'].default_value=1; br.inputs['Detail'].default_value=2; L(vm((3.2,.7,2)),br.inputs['Vector'])
    edge=mt('ADD',sp.outputs[0],mt('MULTIPLY',mt('SUBTRACT',br.outputs[0],.5),.35)); on=mt('GREATER_THAN',edge,.5)
    p=mt('ADD',mt('LESS_THAN',al,.25),mt('MULTIPLY',mt('GREATER_THAN',al,.75),on))
    bw=nd('ShaderNodeRGBToBW'); L(col.outputs[0],bw.inputs[0]); r=nd('ShaderNodeValToRGB'); L(bw.outputs[0],r.inputs[0]); e=r.color_ramp.elements; e[0].color=lin('8a6248')+[1]; e[1].position=.8; e[1].color=lin('f5e2c4')+[1]; k=e.new(.25); k.color=lin('dfbb90')+[1]
    gr=nd('ShaderNodeMapRange'); gr.inputs[1].default_value=.35; gr.inputs[2].default_value=.65; gr.inputs[3].default_value=.74; gr.inputs[4].default_value=1.1; L(grain,gr.inputs[0])
    def mul(a,f):
        q=nd('ShaderNodeVectorMath',operation='SCALE'); L(a,q.inputs[0]); L(f,q.inputs[3]); return q.outputs[0]
    raw=mul(r.outputs[0],gr.outputs[0]); g2=mt('ADD',mt('MULTIPLY',gr.outputs[0],.22),.78); pt=mul(col.outputs[0],g2)
    base=mix(p,raw,pt)
    smoke=mt('MULTIPLY',mt('GREATER_THAN',al,.3),mt('LESS_THAN',al,.45)); dk=nd('ShaderNodeMix',data_type='RGBA',blend_type='MULTIPLY'); dk.inputs[0].default_value=1; L(raw,dk.inputs[6]); dk.inputs[7].default_value=lin('8a6a8e')+[1]; base=mix(smoke,base,dk.outputs[2])
    b=nd('ShaderNodeBsdfPrincipled'); L(base,b.inputs['Base Color']); b.inputs['Roughness'].default_value=.55; b.inputs['Specular IOR Level'].default_value=.3
    if glow: L(base,b.inputs['Emission Color']); b.inputs['Emission Strength'].default_value=1.0
    o=nd('ShaderNodeOutputMaterial'); L(b.outputs[0],o.inputs[0]); return m
# ================= POSTACIE (przód = -y) =================
INK='33213a'
def m(x,y,z,w,d,h,c,a=0,glow=0): box(x*.1,y*.1,z*.1,w*.1,d*.1,h*.1,c,a,.02,glow)
def cat(fur='f39a45',dark='c9632b',tunic='f6e3bd',cloak='1f8f8c',scarf='e8533f',rot=0,head=0,hero=True,arm=-75,a=0):
    for q in(-1,1):
        m(q*1.8,0,0,2.5,3.6,1.5,'6b4030');m(q*1.8,.2,1.5,2.2,2.6,3.2,'3f5a86' if hero else '7a5a86')
    m(0,0,4.4,6.8,4.4,6,tunic);m(0,0,5,7.1,4.7,1,'7a4a30');m(0,-2.4,4.9,1.3,.4,1.2,'f6c445')
    if hero:
        for i in range(5): m(0,2.6+i*.55,9-i*1.9,7.4+i*.7,.9,2.1,cloak if i<4 else 'f6c445')
        m(-3,-.2,8.8,2.4,5.2,1.9,cloak);m(3,-.2,8.8,2.4,5.2,1.9,cloak)
    m(0,-.1,10,6.6,5.4,1.2,scarf);m(1.6,-2.8,7.6,1.4,.6,2.6,scarf)
    for i in range(6): m(-1.8-i*.75,3+i*.7,4+i*1.35,1.5,1.5,1.7,fur if i%2 else dark)
    # lewa łapa z latarenką
    m(-4.4,-.4,5.4,2,2.4,4.6,tunic);m(-4.4,-.6,4.1,2.1,2.4,1.6,fur)
    if hero: m(-4.4,-1.8,3.2,.4,.4,1.4,'7a4a30');m(-4.4,-1.8,2.9,2,2,.5,'e8a92c');m(-4.4,-1.8,1.1,1.5,1.5,1.8,'fff0a0',0,1);m(-4.4,-1.8,.7,2,2,.4,'e8a92c')
    with at(.44,-.03,.9,0,1,arm if hero else 0):
        m(0,0,-4.4,2,2.4,4.6,tunic);m(0,0,-5.8,2.1,2.4,1.6,fur)
        if hero:
            with at(0,0,-.5,0,1,90):
                m(0,0,-1.8,.9,.9,3.6,'7a4a30');m(0,0,-2.6,1.4,1.4,.9,'f6c445');m(0,0,1.8,4.2,1.3,1,'f6c445')
                m(0,0,2.8,1.9,.7,8,'f3f8ff');m(0,0,10.8,1.3,.7,1,'f3f8ff');m(0,0,11.8,.7,.7,.8,'f3f8ff')
                for i,c in enumerate(('ef5b45','2fb7c9','f6c445')): m(0,0,3.4+i*2.1,.95,1,1.2,c,0,1)
    with at(0,0,1.12,head,1):
        m(0,0,0,10.6,9,8.4,fur);m(0,0,.8,11.1,8,6.4,fur)
        m(0,-4.6,.2,5.6,.6,2.8,'fff1da');m(0,-4.95,2.1,1.2,.4,.8,'ef7f80');m(-.8,-4.95,1.2,1.1,.3,.4,INK);m(.8,-4.95,1.2,1.1,.3,.4,INK)
        for q in(-1,1):
            m(q*3.4,0,8.4,3.4,2.2,1.5,fur);m(q*3.6,0,9.9,2.3,2.2,1.3,fur);m(q*3.8,0,11.2,1.2,2.2,.9,fur);m(q*3.5,-1.15,8.5,1.8,.3,1.9,'f7a9a0')
            m(q*3,-4.6,2.9,1.8,.4,2.9,INK);m(q*3-.4,-4.8,4.7,.7,.3,.7,'ffffff');m(q*4.4,-4.6,1.7,1.4,.3,.8,'f58a78')
            m(q*5.5,-.8,1.8,.3,3.6,.8,dark);m(q*5.5,-.8,4.2,.3,3.6,.8,dark)
        for i in(-1,0,1): m(i*2,-1.6,8.3,.9,3.6,.4,dark);m(i*2,-4.6,6.8,.9,.3,1.6,dark)
def mouse(a,c='e9b04a'):
    m(0,0,.8,5,7,4,c,a);m(0,-4,1,4,2.4,3,c,a);m(0,-5.3,1.4,1.3,.8,1.1,'ef7f80',a)
    for q in(-1,1): m(q*2.1,-2.6,3.9,2.4,.8,2.4,c,a);m(q*2.1,-3.05,4.3,1.3,.3,1.4,'f7a9a0',a);m(q*1.2,-5.25,2.8,.7,.3,1,INK if a==0 else 'fff0a0',0,0 if a==0 else 1);m(q*1.8,-1.6,0,1.4,2,.9,c,a);m(q*1.8,2,0,1.4,2,.9,c,a)
    with at(0,.36,.25,0,1,-55): m(0,0,0,3,1.2,4,'9a6a48',a);m(0,0,4,1.6,1.4,1.3,'f6c445',a)
def nut(a,coat='e8533f'):
    for q in(-1,1): m(q*2,0,0,3,4,2,'33304e',a);m(q*2,0,2,2.4,2.8,6,'f6f0e0',a);m(q*5.6,-.3,9,2.2,2.8,7.4,coat,a);m(q*5.6,-.3,7.2,2.2,2.8,1.8,'f8d9b8',a);m(q*5.3,0,16,3.4,3.8,1.2,'f6c445',a)
    m(0,0,8,8.4,5.6,8.6,coat,a);m(0,0,8.4,8.7,5.9,1.2,'33304e',a)
    for i in range(3): m(-1.8,-2.9,10.6+i*1.8,2,.4,.8,'f6c445',a);m(1.8,-2.9,10.6+i*1.8,2,.4,.8,'f6c445',a)
    m(0,0,16.8,7.6,6.4,3,'f8d9b8',a);m(0,-3.3,17.4,5,.5,1.9,'ffffff',a);m(0,-3.5,18.2,5,.3,.3,INK,a);m(0,0,19.8,7.8,6.6,4.2,'f8d9b8',a);m(0,-3.6,20,5.6,.6,1,'f6f0e0',a);m(0,-3.7,21,1.2,.9,1.3,'ef9a80',a)
    for q in(-1,1): m(q*2.1,-3.4,21.6,1.3,.4,1.5,INK if a==0 else 'fff0a0',0,0 if a==0 else 1);m(q*2.1,-3.5,23.2,2,.5,.6,'6b4030',a)
    m(0,0,24,8.6,7.2,1.1,'33304e',a);m(0,0,25,7,5.8,6,'33304e',a);m(0,-3,26.5,2.4,.5,2.4,'f6c445',a);m(0,0,31,1.8,1.8,3,coat,a)
    m(7,-1.4,2,1,1,20,'8a5a3a',a);m(7,-1.4,22,1.6,1,3.6,'dfe9f5',a)
def bell(part=True):
    """dzwonnik: chodząca dzwonnica, 9-10 jednostek"""
    a=.4; b=lambda x,y,z,w,d,h,c='b9c9de',aa=a,g=0: box(x,y,z,w,d,h,c,aa,.06,g)
    for q in(-1,1):
        b(q*1.25,-.2,0,1.9,2.4,.7);b(q*1.25,0,.7,1.4,1.5,1.5)
    for i in range(4):
        for j in range(3): b(-1.65+i*1.1,-.8+j*.8,2.1,1.08,.78,.8,'a8bad4')
    for z in range(3):
        for i in range(5):
            for y in(-1,1):
                if y==-1 and i==2 and z<3: continue
                b(-1.9+i*.95,y*.95,2.9+z*.9,.93,.8,.88)
        for q in(-1,1): b(q*1.9,0,2.9+z*.9,.93,1.1,.88)
    b(0,-.55,2.9,.9,.3,2.6,'ef5b45',0,1);b(0,-1.3,2.9,.18,.2,2.6,'6d5a7c',a);b(0,-1.3,4,.9,.2,.18,'6d5a7c',a)
    b(0,0,5.6,5.2,2.9,.5,'dfe7f2',.5)
    for q in(-1,1):
        for y in(-1,1): b(q*1.35,y*.85,6.1,.42,.42,2.5,'dfe7f2')
    for z,w,h in((6.15,2.75,.4),(6.55,2.35,.5),(7.05,2.1,.6),(7.65,1.6,.45),(8.1,.8,.3)): b(0,-.15,z,w,w*.9,h,'f0b83c',0);b(0,-.15,z,w*.7,w*1.02,h,'f0b83c',0)
    for q in(-1,1): b(q*.52,-1.32,6.85,.42,.2,.5,'fff6b0',0,1);b(q*.52,-1.36,7.38,.66,.2,.16,'a86a1c',0)
    b(0,-1.42,6.2,.4,.4,.45,'c98a28',0)
    for i in range(7): b(0,0,8.6+i*.38,3.9-i*.58,3.2-i*.46,.4,'e8533f',0 if part and i%3!=1 else a)
    b(0,0,11.2,.25,.25,.8,'f6c445',0)
    for q in(-1,1):
        aa=0 if(part and q<0) else a
        b(q*3.1,0,4.5,1.7,1.9,1.5,'2aa39a',aa);b(q*3.1,0,6,1.3,1.5,.35,'f6c445',aa)
        b(q*3.35,-.3,3.1,1.15,1.2,1.4,'f3b13f',aa);b(q*3.45,-.6,1.9,1.25,1.3,1.25,'2aa39a',aa);b(q*3.5,-.8,.5,1.9,2,1.5,'ef6a4a',aa)
        for i in(-1,0,1): b(q*3.5+i*.6,-1.9,.55,.52,.5,.8,'ef6a4a',aa)
# ================= ŚWIAT =================
pts={}
def tree(x,y,z,c,h=8,r=3.3,tw=13):
    box(x,y,z,1.5,1.5,.6,'8a5a3a');box(x,y,z,1,1,h*.5,'9a6844')
    n=6
    for i in range(n):
        w=r*2*(1-i/n*.82)*(1 if i else .86)
        with at(x,y,z+h*.34+i*h*.12,i*tw+R()*4):
            k=max(1,round(w/1.05)); e=w/k
            for a in range(k):
                for b in range(k):
                    if k>3 and a in(0,k-1) and b in(0,k-1): continue
                    if 0<a<k-1 and 0<b<k-1 and i<n-1 and k>4 and R()<.0: continue
                    box((a+.5)*e-w/2,(b+.5)*e-w/2,(R()-.5)*.16,e*.98,e*.98,h*.125,c[min(len(c)-1,i//2)],1,.09)
def house(x,y,z,w,d,h,wall,roof,rot=0):
    with at(x,y,z,rot):
        box(0,0,0,w+.5,d+.5,.7,'9fb2cf',1,.05)
        for i in range(int(w)):
            for q in(-1,1): 
                for k in range(int(h)): box(-w/2+.5+i,q*(d/2-.3),.7+k,.99,.6,.99,wall,1,.05)
        for i in range(1,int(d)-1):
            for q in(-1,1):
                for k in range(int(h)): box(q*(w/2-.3),-d/2+.5+i,.7+k,.6,.99,.99,wall,1,.05)
        T='7a4a34'
        for i in(-1,1):
            for j in(-1,1): box(i*(w/2-.1),j*(d/2-.1),.7,.5,.5,h+.1,T)
        for zz in(.7+h/2-.1,.7+h-.2): box(0,0,zz,w+.3,d+.3,.3,T)
        # drzwi i okna: przód -y oraz bok +x
        f=-d/2-.12; box(-w*.18,f,.6,1.7,.3,2.9,'c94a3c');box(-w*.18,f-.08,.6,1.25,.3,2.5,'3f8f9a');box(-w*.18+.4,f-.26,1.7,.16,.16,.16,'f6c445');box(-w*.18,f-.5,.2,1.9,.9,.4,'b7c6dc')
        for u,zz in((w*.27,1.5),(-w*.25,h/2+1.3),(w*.25,h/2+1.3)):
            box(u,f,zz,1.35,.3,1.6,'fff0cf');box(u,f-.06,zz+.2,.95,.3,1.2,'ffdf7a',1,0,1);box(u,f-.12,zz+.2,.12,.3,1.2,T);box(u,f-.3,zz-.25,1.5,.6,.25,T)
            for i in range(4): box(u-.55+i*.36,f-.4,zz-.02,.3,.3,.3,ch(['ef5b45','f6c445','f4a0b0']))
        for u,zz in((-d*.2,1.6),(d*.2,h/2+1.3)):
            box(w/2+.1,u,zz,.3,1.35,1.6,'fff0cf');box(w/2+.16,u,zz+.2,.3,.95,1.2,'ffdf7a',1,0,1);box(w/2+.22,u,zz+.2,.3,.12,1.2,T)
        n=int((d/2+.9)/.5)
        for i in range(n):
            yy=d/2+.7-i*.5
            for j in range(int(w)+1):
                for q in(-1,1): box(-w/2+j,q*yy,.7+h+i*.52,.97,.62,.6,roof,1,.1)
            if i: box(-w/2,0,.7+h+i*.52-.5,.5,max(.1,2*yy-.3),.55,wall);box(w/2,0,.7+h+i*.52-.5,.5,max(.1,2*yy-.3),.55,wall)
        box(0,0,.7+h+n*.52-.1,w+1.1,.6,.35,T)
        box(w*.28,d*.2,.7+h+.6,1,1,3,'b7c6dc',1,.05);box(w*.28,d*.2,h+4.3,1.3,1.3,.35,'9fb2cf')
def world():
    PC=(-1.2,-.8)
    riv=lambda x,y: -16.5+1.2*math.sin(x*.3)<y<-10.5+1.2*math.sin(x*.3)
    for i in range(-36,34):
        for j in range(-34,34):
            x,y=i+.5,j+.5; s,t=ST(x,y)
            if abs(s)>31 or t<-27 or t>36: continue
            r=math.hypot(x-PC[0],y-PC[1]); br=abs(x+3)<2.6
            if riv(x,y): box(x,y,-3.2,1,1,1+.12*math.sin(x*1.3+y),ch(['2fa9c4','35b4cc','2fa9c4','7fd8e2']),1,.03);continue
            pathy=r<9.3 or abs(x+3)<2.4 and y<9 or abs(y+1+.8*math.sin(x*.4))<1.7 and abs(x)<30
            if pathy:
                if r<9.3: k=int(r/1.32); c=['f3b13f','fdf0d2','4aa7b5','cfdcec','ef7a5e','cfdcec','fdf0d2'][k%7]
                else: c=ch(['cfdcec','bccde2','dde6f1'])
                box(x,y,-3,.985,.985,3+R()*.07,c,1,.06)
            else: box(x,y,-3,1,1,3-.08+R()*.13,ch(['8fce5c','86c655','98d565']),1,.05)
    # most
    for j in range(-19,-7):
        z=.35+.9*math.cos((j+13.5)/6.5*1.5)
        for i in range(5): box(-5+i,j+.5,z-.5,.98,.98,.6,ch(['b9764a','c98556','a96a42']),1,.05)
        for q in(-1,1): box(-3+q*2.7,j+.5,z,.6,.98,.9,'cfdcec',1,.05)
        if j%4==0:
            for q in(-1,1): box(-3+q*2.7,j+.5,z+.9,.8,.8,1.1,'b7c6dc');box(-3+q*2.7,j+.5,z+2,.55,.55,.6,'ffd95e',1,0,1);box(-3+q*2.7,j+.5,z+2.6,.9,.9,.25,'e8533f')
    # ---- katedra: fasada y=11, oś x=-4 ----
    X0,Y0=-3.0,11.5; S=['b9cae2','c6d4e8','aebfdb']
    for k in range(3): box(X0,Y0-2.6+k*.8,0,9-k*1.2,2,.35*(k+1),'dde6f1',1,.03)
    for i in range(-9,9):
        for k in range(17):
            u=i+.5; z=k; top=17-abs(u)*.95
            if k>top+3: continue
            pr=abs(u)<2.6 and z<7.2-max(0,abs(u)-.2)*1.25
            ro=math.hypot(u,z+.5-11.2)<2.75
            wi=4.6<abs(u)<6.4 and 2.5<z<9-abs(abs(u)-5.5)*1.6
            if pr or ro or wi: continue
            box(X0+u,Y0+.5,z,.99,1,.99,ch(S),1,.04)
    for lay in range(3):  # stopniowany portal
        rr=2.7+lay*.45
        for i in range(26):
            u=-rr+i*rr*2/25; zt=7.4+lay*.55-abs(u)*1.28
            box(X0+u,Y0-.15-lay*.28,max(0,zt-.4),.42,.5,.75,['fdf0d2','ef7a5e','f3b13f'][lay],1,.03)
        for q in(-1,1): box(X0+q*rr,Y0-.15-lay*.28,0,.5,.55,4.1,['fdf0d2','ef7a5e','f3b13f'][lay],1,.03)
    box(X0,Y0+.9,0,5.6,.3,7.6,'43294a',.5)
    for q in(-1,1):
        for i in range(3): box(X0+q*(.42+i*.75),Y0+.55,0,.72,.3,6.6-i*1.05,'2a8f94',1,.05)
        for z in(1.2,3.6): box(X0+q*1.2,Y0+.35,z,2.2,.2,.3,'f3b13f')
        box(X0+q*.3,Y0+.3,2.6,.25,.3,.6,'f6c445')
    G=['ef5b45','f6c445','2fb7c9','5cc46a','f08a3c','9a6fe0']
    for i in range(-8,8):
        for k in range(-8,8):
            u,z=(i+.5)*.36,(k+.5)*.36; r=math.hypot(u,z); a=math.atan2(z,u)+math.pi
            if r<2.75: sp=abs((a*12/6.283)%1-.5)>.42 and r>.8; box(X0+u,Y0+.45,11.2+z-.18,.35,.35 if not sp else .6,.35,'fff3d8' if sp or 1.55<r<1.8 else 'f6c445' if r<.7 else G[int(a*12/6.283)%6] if r<1.6 else G[(int(a*12/6.283)+3)%6],0,.05,0 if sp or 1.55<r<1.8 else 1)
    for i in range(32): a=i/32*6.283; box(X0+3*math.cos(a),Y0-.1,11.2+3*math.sin(a)-.3,.62,.6,.62,'fdf0d2',1,.03)
    for q in(-1,1):
        for k in range(18): box(X0+q*5.5,Y0+.5,2.6+k*.36,1.8 if k<14 else 1.8-(k-13)*.4,.3,.35,G[(k//2+(q>0))%6],0,.05,1)
        box(X0+q*5.5,Y0-.1,2.2,2.6,.7,.4,'fdf0d2');box(X0+q*5.5,Y0+.3,2.6,.15,.3,6,'fff3d8')
        # przypory i wieże
        for zz,dd in((0,2.4),(4,1.8),(8,1.2)):
            for k in range(4): box(X0+q*3.65,Y0-dd/2,zz+k,.95,dd,.98,ch(S),1,.04)
            box(X0+q*3.65,Y0-dd/2,zz+4,1.2,dd+.3,.3,'fdf0d2')
        tx=X0+q*11
        for k in range(19):
            for i in range(5):
                for j in range(5):
                    if i in(0,4) or j in(0,4):
                        if j==0 and i==2 and k in(4,5,6,11,12,13) : box(tx,Y0-.1,k,.9,.4,1,ch(G),0,.05,1);continue
                        box(tx-2+i,Y0-.8+j,k,.99,.99,.99,ch(S),1,.04)
            if k in(0,8,15): box(tx,Y0+1.2,k,5.7,5.7,.45,'fdf0d2')
        for i in range(9): box(tx,Y0+1.2,19+i*.8,6-i*.62,6-i*.62,.8,'e8533f' if i%2 else 'd9452f')
        # chorągiew
        bx=X0+q*8.1
        box(bx,Y0-.3,9.6,2.3,.2,.2,'7a4a34')
        for i in range(8): box(bx,Y0-.3+.08*math.sin(i),9.3-i*.6,1.8 if i<7 else 1,.14,.62,'ef5b45' if q<0 else '2aa39a',1,.03)
        box(bx,Y0-.42,6.8,.9,.14,.9,'f6c445')
    # domy
    house(-17.5,-3.2,0,7,5,5,'fbe7bf','e8633f',90);house(-17,5.6,0,6,5,5,'f6c9a8','2a8f94',0);house(15.5,-14.5,0,7,5,4,'fbe7bf','2a8f94',0);house(-19,-21.5,0,7,5,4,'f6c9a8','e8a92c',90)
    PG=['2f9a7c','3fb08a','6fcf9a'];SA=['e88a2c','f3a93c','fbcf62'];RO=['d9506a','ec7484','f7a3a8'];
    for x,y,c,h,r in((14,8.5,PG,11,3.7),(18.5,2,SA,10,3.6),(17.5,-7,RO,8.5,3),(21,-6,PG,11,3.7),(8,-19,SA,9,3.2),(-9.8,-8,RO,8,2.9),(-22,1,PG,11,3.6),(-13.5,-17,PG,9,3.2),(20,9.5,RO,11,3.6),(-24,9,SA,11,3.6),(5,-23,PG,9,3)): tree(x,y,0,c,h,r)
    # studnia, stragan, skrzynie, płotki, latarnie
    wx,wy=-8.8,2.2
    for i in range(12): a=i/12*6.283; box(wx+1.25*math.cos(a),wy+1.25*math.sin(a),0,.62,.62,1.1,'cfdcec')
    box(wx,wy,0,1.9,1.9,.7,'2fa9c4')
    for q in(-1,1): box(wx+q*1.3,wy,1,.3,.3,2.6,'7a4a34')
    for i in range(4): box(wx,wy,3.5+i*.35,3.6,2.6-i*.7,.36,'e8a92c')
    sx,sy=-12.2,-1.9
    with at(sx,sy,0,60):
        box(0,0,0,3.6,1.6,1.3,'b9764a')
        for q in(-1,1): box(q*1.7,-.7,1.3,.2,.2,2,'7a4a34');box(q*1.7,.7,1.3,.2,.2,2.6,'7a4a34')
        for i in range(8): box(-1.75+i*.5,0,3.2,.5,2.5,.25,'ef5b45' if i%2 else 'fdf0d2')
        for i in range(12): box(-1.5+i%6*.6,-.4+(i//6)*.6,1.3,.42,.42,.4,ch(['ef5b45','f6c445','8fce5c','e88a2c']))
    for x,y in((7.6,-4.4),(-6,-8.6),(4.8,-9),(-10.8,6.6),(8.2,6.4)):
        box(x,y,0,.9,.9,.4,'9fb2cf');box(x,y,.4,.3,.3,3.3,'43566f');box(x,y,3.7,1,1,.2,'43566f');box(x,y,3.9,.72,.72,.85,'ffd95e',0,0,1);box(x,y,4.75,1.1,1.1,.25,'e8533f');box(x,y,5,.6,.6,.25,'e8533f')
    for x,y,k in((8.6,-8.6,1.2),(9.7,-8.3,.9),(8.9,-8.6,0),(-13.6,-6.4,1.1),(6.2,8.6,1.2),(7.5,8.8,1)):
        if k: box(x,y,0,k,k,k,'c98556');box(x,y,k*.42,k+.06,k+.06,.14,'7a4a34')
    n=0
    while n<230:
        x,y=R()*56-28,R()*52-27; r=math.hypot(x-PC[0],y-PC[1])
        if r<9.8 or abs(x+3)<3 or abs(y+1)<3 or -18<y<-9 or y>9 : continue
        n+=1; f=R()
        if f<.55:
            for _ in range(4): box(x+R()*.5,y+R()*.5,-.05,.12,.12,.25+R()*.35,ch(['5fae46','a9e077']))
        elif f<.93: box(x,y,0,.08,.08,.35,'5fae46');box(x,y,.35,.32,.32,.16,ch(['ef5b45','f6c445','ffffff','f4a0b0','7f8ff0']));box(x,y,.45,.13,.13,.12,'fff0a0')
        else: box(x,y,-.1,1.1,.9,.6,'b7c6dc');box(x+.5,y+.4,-.1,.7,.6,.4,'cfdcec')
    # ---- akcja ----
    cx,cy=P(-3.6,-3.4); bx,by=P(3.1,.6)
    with at(cx,cy,.05,118,1.4): cat(head=-52)
    with at(bx,by,.05,16,1.0): bell()
    for s,t,r in((5.4,-5.2,-60),(7,-6,-70),(6.7,-3.7,-65),(8.6,-4.9,-60)): 
        with at(*P(s,t),.05,r,1.5): mouse(.4)
    for s,t,r,k in((10.6,-1.9,-55,1.0),(12.3,.2,-50,1.0)):
        with at(*P(s,t),.05,r,k): nut(.4)
    with at(*P(-8.3,-1.6),.05,50,1.0): nut(0,'2a8f94')
    with at(*P(-6.6,-6.6),.05,85,1.2): mouse(0)
    with at(*P(-7.7,-7),.05,60,1.2): mouse(0,'f4a0b0')
    with at(*P(-10.6,4.2),.05,30,1.05): cat('9aa4bd','6f7a98','f4a0b0','','f6c445',hero=False)
    with at(*P(-12,2.9),.05,70,.9): cat('f7efe0','d9c4a6','8fce5c','','ef5b45',hero=False)
    # cięcie: pociągnięcie pędzla
    for r in range(5):
        for i in range(44):
            q=i/43; a=math.radians(-105+150*q); rad=3-r*.2; sz=.21*math.sin(math.pi*min(1,q*.62+.36))
            if R()<.12*(1-q)*r: continue
            box(*P(-3.6+rad*math.cos(a),-3.4+rad*math.sin(a)),1.1+q*.8,sz,sz,sz*.7,['ef5b45','f3813f','f6c445','ffe695','fffaf0'][r],0,.03,1)
    hx,hy=P(.4,-.9)
    for _ in range(70):
        a=R()*6.28;d=R()**.8*2.2;z=.8+R()*3;s=.1+R()*.2
        with at(hx+math.cos(a)*d,hy+math.sin(a)*d,z,R()*90,1,R()*60): box(0,0,0,s*1.8,s,s*.5,ch(['ef5b45','f6c445','2aa39a','f3e0bf','f3e0bf']),0,.03,0)
    for k,s,t,c,h in(('orange',9.4,-8.2,'ef6a2c',6.5),('gold',.6,-6.6,'f6c445',3.6),('blue',-9.6,-3.6,'3fb4e0',2)):
        x,y=P(s,t); box(x,y,.05,1,.7,.5,'9a5a3a',0);box(x,y,.55,1.1,.8,.28,c,0);box(x,y-.38,.4,.25,.12,.3,'fff0a0',0)
        for i in range(int(h/.42)): w=.34*(1-i/(h/.42))+.05; box(x+.12*math.sin(i*.9),y+.12*math.cos(i*.9),1+i*.42,w,w,.36,c,0,0,1)
        pts[k]=(x,y,1)
    pts['hit']=(hx,hy,5); pts['cat']=(cx,cy,3.4); pts['boss']=(bx,by,12)
# ================= PRZEDMIOTY =================
IT={
'sword':("........WW,.......WSW,......WSW.,.....WRW..,....WSW...,Y..WBW....,YYWSW.....,.YYW......,.NYY......,NN..YY....",{}),
'axe':("...WSS....,..WSSSN...,..WSSNN...,..WSN.....,...N......,..N.......,..N.......,.N........,.N........,N.........",{}),
'bow':("..NNN.....,.N...W....,N....W....,N.....W...,N.....W...,N.....W...,N....W....,.N...W....,..NNN.....,..........",{}),
'shield':("TTTTTTTT..,TYYYYYYT..,TTTYYTTT..,TTTYYTTT..,TYYYYYYT..,TTTYYTTT..,.TTYYTT...,.TTYYTT...,..TTTT....,...TT.....",{}),
'helm':("....R.....,...RR.....,..SSSS....,.SSSSSS...,SSSYYSSS..,SYYYYYYS..,SKKYYKKS..,SSSYYSSS..,.SSYYSS...,..S..S....",{}),
'armor':("SS....SS..,SSSYYSSS..,SSSSSSSS..,S.TTTT.S..,..TYYT....,..TTTT....,..NNNN....,..TTTT....,.TTTTTT...,..........",{}),
'gloves':("..........,.O.O......,.OOO..O.O.,.OOO..OOO.,.OOOO.OOO.,.OOO.OOOO.,.YYY..OOO.,.NNN..YYY.,......NNN.,..........",{}),
'boots':("..........,.RR...RR..,.RR...RR..,.YY...YY..,.RR...RR..,.RR...RR..,.RRRR.RRRR,.RRRR.RRRR,.NNNN.NNNN,..........",{}),
'bell':("....Y.....,...YYY....,..YYYYY...,..YYWYY...,..YWYYY...,..YYYYY...,.YYYYYYY..,YYYYYYYYY.,....N.....,....N.....",{}),
'ring':("...BB.....,..BWBB....,...BB.....,..YYYY....,.YY..YY...,.Y....Y...,.Y....Y...,.YY..YY...,..YYYY....,..........",{}),
'potR':("...NN.....,...NN.....,...WW.....,..W..W....,.WRRRRW...,.RRWRRR...,.RWRRRR...,.RRRRRR...,..RRRR....,..........",{}),
'potB':("...NN.....,...NN.....,...WW.....,..W..W....,.WBBBBW...,.BBWBBB...,.BWBBBB...,.BBBBBB...,..BBBB....,..........",{}),
'gemR':("..........,...RR.....,..RWRR....,.RWRRRR...,.RRRRRR...,.RRRRRR...,..RRRR....,...RR.....,..........,..........",{}),
'gemB':("..........,..BBBB....,.BWWBBB...,.BWBBBB...,.BBBBBB...,.BBBBBB...,.BBBBBB...,..BBBB....,..........,..........",{}),
'gemG':("..........,...GG.....,...GG.....,..GWGG....,..GWGG....,.GWGGGG...,.GGGGGG...,.GGGGGG...,..GGGG....,..........",{}),
'fish':("..........,..........,.BB..BBB..,.BBBBBBBB.,..BBWBBKB.,.BBBBBBBB.,.BB..BBB..,..........,..........,..........",{}),
'key':("..YYY.....,.Y...Y....,.Y.R.Y....,.Y...Y....,..YYY.....,...Y......,...Y......,...YY.....,...Y......,...YYY....",{}),
'scroll':("..........,NCCCCCCN..,NCCCCCCN..,.CKKKKC...,.CCCCCC...,.CKKKCC...,.CCCRRC...,NCCRRCCN..,NCCCCCCN..,..........",{})}
CM=dict(W='f7fbff',S='b7cbe2',N='8a5234',Y='f6c445',R='ef5b45',B='35b0dc',G='5cc46a',T='1f9a94',K='33213a',O='ef8a3c',C='fdf0d2')
def items():
    for n,(k,(s,_)) in enumerate(IT.items()):
        rows=s.split(','); ox,oy=(n%6)*1.6,-(n//6)*1.6
        us=[i for r in rows for i,c in enumerate(r) if c!='.'];zs=[j for j,r in enumerate(rows) if r.strip('.')]
        cu,cv=(min(us)+max(us)+1)/2,(min(zs)+max(zs)+1)/2
        with at(ox,0,oy,-18,.12,8):
            for j,r in enumerate(rows):
                for i,c in enumerate(r):
                    if c!='.': box(i+.5-cu,0,cv-j-1,1,1.7 if c not in 'YRK' else 2.1,1,CM[c],0,.05)
# ================= WYBÓR =================
co=bpy.data.objects.new('c',bpy.data.cameras.new('c')); ca=co.data; sc.collection.objects.link(co); sc.camera=co; ca.clip_end=400
def cam(tgt,d,dist,fov=None,orth=None):
    d=Vector(d).normalized(); co.location=Vector(tgt)+d*dist; co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler()
    if orth: ca.type='ORTHO';ca.ortho_scale=orth
    else: ca.angle=math.radians(fov)
res=(1920,1080); sun=(.38,.88,-1.15)
if MODE=='swiat': world(); cam((*P(.2,1.6),1.5),(.51,-.51,.74),60,39)
elif MODE=='skala':
    for i in range(-16,22):
        for j in range(-4,5): box(i,j,-1,.98,.98,1+R()*.04,ch(['8fce5c','86c655','98d565']) if j>-2 else ch(['cfdcec','bccde2']),0,.05)
    with at(-11.6,0,0,8,1.25): mouse(0)
    with at(-8.6,0,0,8,1.18): cat(arm=-35)
    with at(-5,0,0,8,1): nut(0)
    with at(1.2,0,0,8,1): bell(True)
    house(9.2,1,0,6,5,5,'fbe7bf','e8633f',0); tree(16,1.6,0,['2f9a7c','3fb08a','6fcf9a'],11,3.4)
    cam((2.4,0,5.4),(.0,-1,.16),70,28.5); sun=(.45,.8,-.9)
    for k,x,h in(('mouse',-11.6,1),('cat',-8.6,2.9),('nut',-5,3.4),('boss',1.2,12),('house',9.2,8.8),('tree',16,10)): pts[k]=(x,-1,0);pts[k+'T']=(x,-1,h)
elif MODE=='kot':
    with at(0,0,0,24,1): cat(arm=-28,head=-10)
    cam((0,0,1.12),(0,-1,.12),20,orth=2.9); res=(900,1100); sun=(.5,.8,-.8)
else: items(); cam((4,0,-1.6),(0,-1,0),20,orth=9.6); res=(1920,960); sun=(.5,.8,-.8)
# każdy klocek dostaje ścięte, jaśniejsze (przetarte) krawędzie
BX=np.array(BX); n=len(BX); A=np.array([[list(r) for r in q] for q in MM]); H=BX[:,3:]; k=np.linalg.norm(A[:,:3,0],axis=1)
bv=np.minimum(H.min(1)*.24,.065/k)
sg=np.array([[i,j,l] for i in(-1,1) for j in(-1,1) for l in(-1,1)]); vi=lambda c,a:c*3+a
loc=np.zeros((n,24,3))
for c in range(8):
    for a in range(3):
        for x in range(3): loc[:,vi(c,a),x]=BX[:,x]+sg[c,x]*(H[:,x]-(0 if x==a else bv))
W_=np.einsum('nij,nvj->nvi',A[:,:3,:3],loc)+A[:,None,:3,3]
ci=lambda t:int((t[0]>0)*4+(t[1]>0)*2+(t[2]>0)); T=[]
def face(vs,edge):
    p=np.array([sg[v//3]*np.where(np.arange(3)==v%3,1,.8) for v in vs]); nn=np.cross(p[1]-p[0],p[2]-p[0])
    T.append((vs if nn@p.mean(0)>0 else vs[::-1],edge))
for a in range(3):
    u,v=[q for q in range(3) if q!=a]
    for q in(-1,1):
        f=[]
        for i,j in((-1,-1),(1,-1),(1,1),(-1,1)): t=[0]*3;t[a]=q;t[u]=i;t[v]=j;f.append(vi(ci(t),a))
        face(f,0)
    for i in(-1,1):
        for j in(-1,1):
            t=[0]*3;t[u]=i;t[v]=j;t[a]=-1;c0=ci(t);t[a]=1;c1=ci(t); face([vi(c0,u),vi(c1,u),vi(c1,v),vi(c0,v)],1)
for c in range(8): face([vi(c,0),vi(c,1),vi(c,2)],1)
base=(np.arange(n)*24)[:,None]; LV=(base+np.concatenate([t[0] for t in T])[None]).ravel(); sz=np.array([len(t[0]) for t in T]); LT=np.tile(sz,n)
me=bpy.data.meshes.new('s'); me.vertices.add(n*24); me.vertices.foreach_set('co',W_.astype(np.float32).ravel()); me.loops.add(len(LV)); me.loops.foreach_set('vertex_index',LV.astype(np.int32)); me.polygons.add(len(LT)); me.polygons.foreach_set('loop_start',np.concatenate([[0],np.cumsum(LT)[:-1]]).astype(np.int32))
C=np.array(C); E=C.copy(); E[:,:3]=C[:,:3]*.72+np.array(lin('fff3d8'))*.28; ed=np.concatenate([[t[1]]*len(t[0]) for t in T]).astype(bool)
CL=np.where(ed[None,:,None],E[:,None,:],C[:,None,:]).astype(np.float32)
MI=np.repeat(np.array(MI,np.int32),len(T)); F=LT; me.update(calc_edges=True)
c=me.color_attributes.new('Col','FLOAT_COLOR','CORNER'); c.data.foreach_set('color',CL.ravel())
me.materials.append(material(0));me.materials.append(material(1)); me.polygons.foreach_set('material_index',MI); me.update(); sc.collection.objects.link(bpy.data.objects.new('s',me))
w=bpy.data.worlds.new('w'); sc.world=w; w.use_nodes=True; bg=w.node_tree.nodes.get('Background')
if not bg: bg=w.node_tree.nodes.new('ShaderNodeBackground'); o=w.node_tree.nodes.get('World Output') or w.node_tree.nodes.new('ShaderNodeOutputWorld'); w.node_tree.links.new(bg.outputs[0],o.inputs[0])
bg.inputs[0].default_value=lin('a9c8f5')+[1]; bg.inputs[1].default_value=.72
su=bpy.data.lights.new('s','SUN'); su.energy=3.1; su.color=(1,.87,.68); su.angle=.04; so=bpy.data.objects.new('l',su); so.rotation_euler=Vector(sun).to_track_quat('-Z','Y').to_euler(); sc.collection.objects.link(so)
r=sc.render; r.resolution_x,r.resolution_y=res; r.resolution_percentage=PCT; r.film_transparent=MODE in('kot','itemy'); r.engine='CYCLES'; sc.cycles.samples=64 if PCT>=100 else 32; sc.cycles.use_denoising=True; sc.cycles.max_bounces=4; sc.view_settings.view_transform='Standard'
try:
    pr=bpy.context.preferences.addons['cycles'].preferences; pr.compute_device_type='OPTIX'; pr.get_devices()
    for q in pr.devices: q.use=q.type=='OPTIX'
    sc.cycles.device='GPU'
except Exception as e: print(e)
bpy.context.view_layer.update(); json.dump({k:[round(v,4) for v in world_to_camera_view(sc,co,Vector(p))][:2] for k,p in pts.items()},open(OUT+'.json','w'))
r.filepath=OUT; bpy.ops.render.render(write_still=True); print('OK',MODE,len(F))
