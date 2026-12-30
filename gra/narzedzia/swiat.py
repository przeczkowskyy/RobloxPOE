# Wspólne dla wszystkich plansz: klocki, kolizje i warstwy obrazu z Blendera.
# Plansza to skrypt: blender -b --factory-startup -P <plansza>.py -- <folder na warstwy>
import bpy, sys, os, math, random, json
import numpy as np
from mathutils import Matrix, Vector
OUT=sys.argv[sys.argv.index('--')+1]
K=15*2**.5; Q=2**-.5                  # pikseli na klocek (kafel = 30x18 px)
bpy.ops.wm.read_factory_settings(use_empty=True); sc=bpy.context.scene
def P(s,t): return ((s-t)*Q,(s+t)*Q)        # s: w prawo na ekranie, t: w głąb
def ST(x,y): return ((x+y)*Q,(y-x)*Q)
V=[];F=[];C=[];IDS=[];KL=[];BC={}           # BC: ściany bez cienia (wieżowce, które zasłoniłyby słońce) i takie, które rzucają go tylko na mur
M=[Matrix.Identity(4)]; GID=1;TYP=0.;NR=0;CIEN=True
def obj(t=.5):
    global GID,TYP
    GID+=1;TYP=t
def typ(t):
    global TYP
    TYP=t
def cien(c):                                # True: zwykły, False: żaden, 'mur': tylko na ścianach domów (osobna warstwa światła)
    global CIEN
    CIEN=c
def box(x,y,z,w,d,h,col,kind='plain'):
    global NR
    NR+=1; c=[int(col[i:i+2],16)/255 for i in(0,2,4)]+[1.]
    p=[tuple(M[-1]@Vector((x+i*w/2,y+j*d/2,z+k*h))) for k in(0,1) for i,j in((-1,-1),(1,-1),(1,1),(-1,1))]
    n=len(V); V.extend(p); KL.append([round(v,3) for v in p[0]+p[6]]+[col,TYP])
    for f in((0,3,2,1),(4,5,6,7),(0,1,5,4),(2,3,7,6),(1,2,6,5),(3,0,4,7)):
        if CIEN is not True: BC[len(F)]=CIEN
        F.append([n+i for i in f]); C.extend([c]*4); IDS.append((NR,GID,TYP,1. if kind=='glow' else 0.))
class at:
    def __init__(s,x,y,z=0,rot=0,sc=1): s.m=Matrix.Translation((x,y,z))@Matrix.Rotation(math.radians(rot),4,'Z')@Matrix.Scale(sc,4)
    def __enter__(s): M.append(M[-1]@s.m)
    def __exit__(s,*a): M.pop()
# kolizje: siatka co pół klocka, x,y od -85; 1 = nie da się wejść, 2 = zatrzymuje też pociski
N=340; B=np.zeros((N,N),np.uint8)
def zam(x0,y0,x1,y1,w=1):
    i0,i1,j0,j1=[int(v) for v in(math.floor((x0+85)*2),math.ceil((x1+85)*2),math.floor((y0+85)*2),math.ceil((y1+85)*2))]; o=np.s_[max(0,j0):max(0,j1),max(0,i0):max(0,i1)]; B[o]=np.maximum(B[o],w)
def kolizje(m=.55):                         # z rzeczy stojących na ziemi
    for x0,y0,z0,x1,y1,z1,c,ty in KL:
        if ty>.35 and z0<2 and z1>.3: zam(x0-m,y0-m,x1+m,y1+m)
        if ty>.35 and z0<1.2 and z1>1.7: zam(x0-.1,y0-.1,x1+.1,y1+.1,2)
# ---------- siatka i warstwy ----------
# zs: ile klocków wysokości mieści się w warstwie położenia (od -2); WARSTWY=kolor,swiatlo... w środowisku: tylko te, żeby kilka procesów liczyło naraz
def renderuj(MW,MH,zs=18,**wiecej):
    TYLKO=os.environ.get('WARSTWY','').split(',') if os.environ.get('WARSTWY') else None
    if not TYLKO or 'kolor' in TYLKO: json.dump(dict(klocki=[k for k in KL if k[7]!=0.],MW=MW,MH=MH,zs=zs,**wiecej),open(OUT+'/klocki.json','w')); B.tofile(OUT+'/kolizje.bin')
    I=np.array(IDS,np.float64); I[:,0]=(I[:,0]*7919%16381)/16381; I[:,1]=(I[:,1]*37%1021)/1021; FC=np.array(C,np.float32).reshape(-1,16)
    def siatka(nm,ktore):
        me=bpy.data.meshes.new(nm); me.from_pydata(V,[],[F[i] for i in ktore])
        c=me.color_attributes.new('Col','FLOAT_COLOR','CORNER'); c.data.foreach_set('color',FC[ktore].ravel())
        for k,n in enumerate(('nr','gid','typ','glow')): q=me.attributes.new(n,'FLOAT','FACE'); q.data.foreach_set('value',I[ktore,k].astype(np.float32))
        ob=bpy.data.objects.new(nm,me); sc.collection.objects.link(ob); return ob
    def mat(nm,f):
        m_=bpy.data.materials.new(nm); m_.use_nodes=True; t=m_.node_tree; t.nodes.clear(); o=t.nodes.new('ShaderNodeOutputMaterial')
        def geo(w,i,mul,add):
            g=t.nodes.new('ShaderNodeNewGeometry'); x=t.nodes.new('ShaderNodeSeparateXYZ'); t.links.new(g.outputs[w],x.inputs[0]); q=t.nodes.new('ShaderNodeMath'); q.operation='MULTIPLY_ADD'; q.inputs[1].default_value=mul; q.inputs[2].default_value=add; t.links.new(x.outputs[i],q.inputs[0]); return q.outputs[0]
        def A(n):
            if n in('nx','ny','nz'): return geo('True Normal','xyz'.index(n[1]),.5,.5)
            if n in('px','py'): return geo('Position','xy'.index(n[1]),1/176,.5)
            if n=='pz': return geo('Position',2,1/zs,2/zs)
            a=t.nodes.new('ShaderNodeAttribute'); a.attribute_name=n; return a.outputs['Color' if n=='Col' else 'Fac']
        if f is None: b=t.nodes.new('ShaderNodeBsdfDiffuse'); b.inputs[0].default_value=(1,1,1,1)
        else:
            b=t.nodes.new('ShaderNodeEmission')
            if f=='Col': t.links.new(A('Col'),b.inputs[0])
            else: q=t.nodes.new('ShaderNodeCombineColor'); [t.links.new(A(n),q.inputs[i]) for i,n in enumerate(f)]; t.links.new(q.outputs[0],b.inputs[0])
        t.links.new(b.outputs[0],o.inputs[0]); return m_
    obs=[siatka('swiat',[i for i in range(len(F)) if i not in BC])]
    if BC:
        obs.append(siatka('bezcienia',[i for i in sorted(BC) if not BC[i]])); obs[1].visible_shadow=False
        obs.append(siatka('namurze',[i for i in sorted(BC) if BC[i]]))
    for ob in obs: ob.data.materials.append(mat('kolor','Col'))
    w=bpy.data.worlds.new('w'); sc.world=w; w.color=(0,0,0); w.use_nodes=True; bg=w.node_tree.nodes.get('Background')
    if bg: bg.inputs[0].default_value=(0,0,0,1); bg.inputs[1].default_value=0
    su=bpy.data.lights.new('s','SUN'); su.energy=3; su.angle=0; so=bpy.data.objects.new('s',su); so.rotation_euler=Vector((.42,.95,-1.15)).to_track_quat('-Z','Y').to_euler(); sc.collection.objects.link(so)
    ca=bpy.data.cameras.new('c'); co=bpy.data.objects.new('c',ca); sc.collection.objects.link(co); sc.camera=co; ca.type='ORTHO'; ca.ortho_scale=max(MW,MH)/K; ca.clip_end=400
    d=Vector((Q*.8,-Q*.8,.6)); co.location=d*150; co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler()
    r=sc.render; r.resolution_x,r.resolution_y=MW,MH; r.resolution_percentage=100; r.engine='CYCLES'; sc.cycles.samples=1; sc.cycles.use_denoising=False; sc.cycles.pixel_filter_type='BOX'; sc.cycles.filter_width=.01; sc.cycles.max_bounces=0; sc.view_settings.view_transform='Raw'; r.image_settings.color_depth='16'
    for nm,f in(('kolor','Col'),('swiatlo',None),('id',('nr','nr','gid')),('typ',('nx','nz','typ')),('glow',('glow','ny','typ')),('poz',('px','py','pz')),*([('swiatlo_ziemia',None)] if BC else [])):
        if TYLKO and nm not in TYLKO: continue
        m=mat(nm,f)
        if nm=='swiatlo_ziemia': obs[2].visible_shadow=False
        for ob in obs: ob.data.materials[0]=m
        r.filepath=f'{OUT}/{nm}.png'; bpy.ops.render.render(write_still=True)
    print('OK sciany',len(F),'klocki',len(KL))
