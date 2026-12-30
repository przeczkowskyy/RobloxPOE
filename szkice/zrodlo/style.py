# Ta sama miniatura w 5 stylach: blender -b -P style.py -- katalog plastelina papier witraz porcelana komiks
import bpy,sys,math,random
from mathutils import Vector
OUT=sys.argv[sys.argv.index('--')+1]
def lin(h): return [((int(h[i:i+2],16)/255+.055)/1.055)**2.4 for i in(0,2,4)]+[1]
def run(ST):
    random.seed(4); bpy.ops.wm.read_factory_settings(use_empty=True); sc=bpy.context.scene; mats={}
    paper=ST=='papier'
    def mat(c,glow=0):
        if (c,glow) in mats: return mats[c,glow]
        m=bpy.data.materials.new(c); m.use_nodes=True; t=m.node_tree; n=t.nodes; L=t.links.new
        b=n.get('Principled BSDF'); out=n.get('Material Output'); b.inputs['Base Color'].default_value=lin(c); I=b.inputs
        def nd(ty,**k):
            q=n.new(ty)
            for a,v in k.items(): setattr(q,a,v)
            return q
        if ST=='plastelina':
            I['Roughness'].default_value=.55; I['Subsurface Weight'].default_value=.12; I['Subsurface Scale'].default_value=.1
            tc=nd('ShaderNodeTexCoord'); a=nd('ShaderNodeTexNoise'); a.inputs['Scale'].default_value=3.2; a.inputs['Detail'].default_value=4
            w=nd('ShaderNodeTexWave',bands_direction='DIAGONAL'); w.inputs['Scale'].default_value=9; w.inputs['Distortion'].default_value=9
            for q in(a,w): L(tc.outputs['Object'],q.inputs['Vector'])
            b1=nd('ShaderNodeBump'); b1.inputs['Strength'].default_value=.55; b1.inputs['Distance'].default_value=.12; L(a.outputs[0],b1.inputs['Height'])
            b2=nd('ShaderNodeBump'); b2.inputs['Strength'].default_value=.18; b2.inputs['Distance'].default_value=.03; L(w.outputs[0],b2.inputs['Height']); L(b1.outputs[0],b2.inputs['Normal']); L(b2.outputs[0],I['Normal'])
        elif paper:
            I['Roughness'].default_value=.95; a=nd('ShaderNodeTexNoise'); a.inputs['Scale'].default_value=60; bb=nd('ShaderNodeBump'); bb.inputs['Strength'].default_value=.25; bb.inputs['Distance'].default_value=.02; L(a.outputs[0],bb.inputs['Height']); L(bb.outputs[0],I['Normal'])
        elif ST=='porcelana':
            I['Roughness'].default_value=.12; I['Coat Weight'].default_value=.6
            tc=nd('ShaderNodeTexCoord'); no=nd('ShaderNodeTexNoise'); no.inputs['Scale'].default_value=2; L(tc.outputs['Object'],no.inputs['Vector'])
            ad=nd('ShaderNodeVectorMath',operation='MULTIPLY_ADD'); L(no.outputs['Color'],ad.inputs[0]); ad.inputs[1].default_value=(.35,)*3; L(tc.outputs['Object'],ad.inputs[2])
            vo=nd('ShaderNodeTexVoronoi',feature='DISTANCE_TO_EDGE'); vo.inputs['Scale'].default_value=.85; L(ad.outputs[0],vo.inputs['Vector'])
            lt=nd('ShaderNodeMath',operation='LESS_THAN'); lt.inputs[1].default_value=.02; L(vo.outputs['Distance'],lt.inputs[0])
            if c!='2a1b4d':
                mx=nd('ShaderNodeMix',data_type='RGBA'); L(lt.outputs[0],mx.inputs[0]); mx.inputs[6].default_value=lin(c); mx.inputs[7].default_value=lin('f0b429'); L(mx.outputs[2],I['Base Color']); L(lt.outputs[0],I['Metallic'])
        elif ST in('witraz','komiks'):
            d=nd('ShaderNodeBsdfDiffuse'); s2=nd('ShaderNodeShaderToRGB'); L(d.outputs[0],s2.inputs[0]); r=nd('ShaderNodeValToRGB'); r.color_ramp.interpolation='CONSTANT'; L(s2.outputs[0],r.inputs[0])
            base=lin(c); sh=[base[0]*.42,base[1]*.36,base[2]*.62,1]; e=r.color_ramp.elements; e[0].color=sh; e[1].position=.2; e[1].color=base; k=e.new(.72); k.color=[min(1,v*1.18+.07) for v in base[:3]]+[1]
            em=nd('ShaderNodeEmission'); L(r.outputs[0],em.inputs[0]); col=r.outputs[0]
            if ST=='komiks' and c!='2a1b4d':
                tc=nd('ShaderNodeTexCoord'); mp=nd('ShaderNodeMapping'); mp.inputs['Scale'].default_value=(96,72,0); mp.inputs['Rotation'].default_value=(0,0,.6); L(tc.outputs['Window'],mp.inputs[0]); v=nd('ShaderNodeTexVoronoi'); v.inputs['Scale'].default_value=1; v.inputs['Randomness'].default_value=0; L(mp.outputs[0],v.inputs['Vector'])
                lt=nd('ShaderNodeMath',operation='LESS_THAN'); lt.inputs[1].default_value=.3; L(v.outputs['Distance'],lt.inputs[0])
                g=nd('ShaderNodeRGBToBW'); L(s2.outputs[0],g.inputs[0]); da=nd('ShaderNodeMath',operation='LESS_THAN'); da.inputs[1].default_value=.42; L(g.outputs[0],da.inputs[0]); mu=nd('ShaderNodeMath',operation='MULTIPLY'); L(lt.outputs[0],mu.inputs[0]); L(da.outputs[0],mu.inputs[1])
                mx=nd('ShaderNodeMix',data_type='RGBA'); L(mu.outputs[0],mx.inputs[0]); L(r.outputs[0],mx.inputs[6]); mx.inputs[7].default_value=sh; col=mx.outputs[2]; L(col,em.inputs[0])
            if ST=='witraz' and c not in ('2a1b4d','ffffff','ff8f9f','ff7f93','ffe95a','fff0d8','ffe9b8'):
                tc=nd('ShaderNodeTexCoord'); v=nd('ShaderNodeTexVoronoi'); v.inputs['Scale'].default_value=1.5; L(tc.outputs['Object'],v.inputs['Vector']); hs=nd('ShaderNodeHueSaturation'); se=nd('ShaderNodeSeparateColor'); L(v.outputs['Color'],se.inputs[0])
                mr=nd('ShaderNodeMapRange'); mr.inputs[3].default_value=.45; mr.inputs[4].default_value=1.35; L(se.outputs[0],mr.inputs[0]); L(mr.outputs[0],hs.inputs['Value']); m2=nd('ShaderNodeMapRange'); m2.inputs[3].default_value=.46; m2.inputs[4].default_value=.54; L(se.outputs[1],m2.inputs[0]); L(m2.outputs[0],hs.inputs['Hue']); hs.inputs['Color'].default_value=base
                ed=nd('ShaderNodeTexVoronoi',feature='DISTANCE_TO_EDGE'); ed.inputs['Scale'].default_value=1.5; L(tc.outputs['Object'],ed.inputs['Vector']); lt=nd('ShaderNodeMath',operation='LESS_THAN'); lt.inputs[1].default_value=.035; L(ed.outputs['Distance'],lt.inputs[0])
                mx=nd('ShaderNodeMix',data_type='RGBA'); L(lt.outputs[0],mx.inputs[0]); L(hs.outputs[0],mx.inputs[6]); mx.inputs[7].default_value=lin('1d1438'); L(mx.outputs[2],em.inputs[0]); em.inputs[1].default_value=1.1
            L(em.outputs[0],out.inputs[0])
        if glow and ST not in('witraz','komiks'): I['Emission Color'].default_value=lin(c); I['Emission Strength'].default_value=.6
        mats[c,glow]=m; return m
    def ink():
        if 'ink' in mats: return mats['ink']
        m=bpy.data.materials.new('ink'); m.use_nodes=True; m.use_backface_culling=True; t=m.node_tree; e=t.nodes.new('ShaderNodeEmission'); e.inputs[0].default_value=lin('1d1438'); t.links.new(e.outputs[0],t.nodes['Material Output'].inputs[0]); mats['ink']=m; return m
    def obj(kind,x,y,z,w,d,h,c,rot=0,glow=0,small=0):
        """środek w x,y,z"""
        if paper:
            if kind=='ball': bpy.ops.mesh.primitive_cylinder_add(vertices=48,radius=.5,depth=1,rotation=(math.pi/2,0,0)); bpy.ops.object.transform_apply(rotation=True)
            elif kind=='cone':
                bpy.ops.mesh.primitive_cone_add(vertices=4,radius1=.7071,depth=1,rotation=(0,0,math.pi/4)); bpy.ops.object.transform_apply(rotation=True)
                me=bpy.context.object.data
                for v in me.vertices: v.co.y=0 if v.co.z>0 else v.co.y
            else: bpy.ops.mesh.primitive_cube_add(size=1)
            o=bpy.context.object; o.scale=(w,.05,h); o.location=(x,y-d*.5,z)
        else:
            if kind=='ball': bpy.ops.mesh.primitive_uv_sphere_add(segments=40,ring_count=24,radius=.5)
            elif kind=='cone': bpy.ops.mesh.primitive_cone_add(vertices=32,radius1=.5,radius2=.06,depth=1)
            elif kind=='cyl': bpy.ops.mesh.primitive_cylinder_add(vertices=40,radius=.5,depth=1)
            else: bpy.ops.mesh.primitive_cube_add(size=1)
            o=bpy.context.object; o.scale=(w,d,h); o.location=(x,y,z)
        o.rotation_euler=(0,math.radians(rot),0)
        rt,lc=o.rotation_euler.copy(),o.location.copy(); o.rotation_euler=(0,0,0); o.location=(0,0,0); bpy.ops.object.transform_apply(scale=True); o.rotation_euler=rt; o.location=lc
        mn=min(w,d,h)
        if kind!='ball' and not paper:
            b=o.modifiers.new('b','BEVEL'); b.width=mn*{'plastelina':.34,'porcelana':.22,'komiks':.12,'witraz':.05}[ST]; b.segments=5 if ST!='witraz' else 1; b.limit_method='ANGLE'
        if ST!='witraz':
            for p in o.data.polygons: p.use_smooth=not paper
        o.data.materials.append(mat(c,glow))
        if ST in('witraz','komiks') and not small:
            o.data.materials.append(ink()); s=o.modifiers.new('o','SOLIDIFY'); s.thickness=.085 if ST=='komiks' else .1; s.offset=1; s.use_flip_normals=True; s.material_offset=1; s.use_rim=False
        if ST=='plastelina' and not small and kind!='ball':
            pass
        if paper and not small:
            q=o.copy(); q.data=o.data.copy(); q.data.materials.clear(); q.data.materials.append(mat('fffaf0')); sc.collection.objects.link(q); q.location.y+=.055; k=.16; q.scale=((w+k)/w,1,(h+k)/h)
        return o
    pal=dict(g='7ddc86',g2='54bf78',cat='ff9a3c',dk='e06a28',cr='fff0d8',st='cdbfe8',st2='b3a0da',tr='ff7f9a',tr2='ffa9b4',wd='9a6048',sky='8fdcf2',red='ff5468',gold='ffcf3a',te='1fb8b0')
    if ST=='witraz': pal.update(g='2fae6a',g2='1f8f64',st='9b86e6',st2='7f66d6',sky='2a1f66',tr='ff5d8a',cr='ffe9b8')
    if ST=='porcelana': pal.update(g='dff3ea',g2='9fd8c4',st='f7f4ff',st2='a9bdf0',cat='fff6ea',dk='f08a4a',tr='f7a8b8',tr2='fbd3da',wd='e9d8c8',sky='f3dfe6',te='3f7fd8',red='e8566a')
    p=pal; D='2a1b4d'
    # ziemia i tło
    if paper:
        for i,(y,z,c) in enumerate(((6.5,2.3,'bfe9f5'),(5.2,1.7,'c7b5ee'),(3.9,1.0,'8fd9c0'))):
            for k in range(6): obj('ball',-11+k*4.4+i*1.3,y,z-1.8,5.6,.1,5.2-i*.5,c)
        for i,(y,c) in enumerate(((2.6,'6fd08a'),(1,'7ddc86'),(-.6,'94e89a'),(-2.2,'f3d49a'))): obj('box',0,y,-1.1-i*.28,30,.1,2.3,c)
        obj('ball',7.6,7.2,6.6,2.4,.1,2.4,'ffd23f')
    else:
        obj('cyl',0,.6,-.5,17,12,1,p['g']); obj('cyl',0,.6,-1.3,15.4,10.6,1,p['wd']); 
        for x,y,w in((-1,-3,3),(1.6,-2.6,2.4),(-3.4,-2.2,2.2),(4,-3.2,2)): obj('cyl',x,y,.04,w,w*.7,.16,'f6d8a0' if ST!='porcelana' else 'fbe9c8')
    # ruina: łuk i słupy
    for x,h in((-2.1,4.4),(2.1,4.4)):
        obj('box',x,2.6,h/2,1.1,1.1,h,p['st']); obj('box',x,2.6,.3,1.5,1.4,.6,p['st2']); obj('box',x,2.6,h,1.5,1.4,.5,p['st2'])
    for i in range(7):
        a=math.radians(180-i*30); obj('box',2.1*math.cos(a),2.6,4.7+2.3*math.sin(a),1.05,1.15,1.05,p['st'] if i%2 else p['st2'],90-math.degrees(a))
    obj('ball',0,2.7,5.0,1.5,.5,1.5,p['gold'],glow=1)
    # drzewa
    for x,y,k,c,c2 in((-5.9,2,1.05,p['tr'],p['tr2']),(6.2,2.3,.9,'ffb545' if ST!='porcelana' else '8fc7f0','ffd074' if ST!='porcelana' else 'c4e2fa')):
        obj('cyl',x,y,1.3*k,.7*k,.7*k,2.6*k,p['wd'])
        for a,b,z,w in((0,0,3.7,3.4),(-1.1,-.2,3.1,2.3),(1.1,-.25,3.2,2.2),(.2,-.3,4.8,2.1)): obj('ball',x+a*k,y+b*k,z*k,w*k,w*k*.9,w*.88*k,c if w>2.25 else c2)
    # kot
    X,Y=-2.7,-1.5
    for q in(-1,1): obj('box',X+q*.42,Y,.35,.6,.7,.7,p['te']); obj('ball',X+q*.95,Y-.15,1.25,.55,.6,.8,p['cat'],q*-25)
    obj('box',X,Y,1.15,1.5,1.0,1.2,p['te']); obj('ball',X-1.2,Y+.6,1.2,.5,.5,1.5,p['dk'],-40)
    for q in(-1,1): obj('cone',X+q*.85,Y,4.05,.95,.7,1.1,p['cat'],q*14); obj('cone',X+q*.84,Y-.3,3.98,.5,.4,.65,'ff9fb4',q*14,small=1)
    obj('box',X,Y,2.75,2.7,2.1,2.15,p['cat']); obj('box',X,Y-.15,1.72,1.9,1.5,.42,p['red'])
    f=Y-1.06
    obj('ball',X,f,2.22,1.35,.3,.8,p['cr'],small=1)
    for q in(-1,1):
        obj('ball',X+q*.72,f-.02,2.85,.5,.22,.74,D,small=1);obj('ball',X+q*.72-.1,f-.15,3.03,.18,.1,.2,'ffffff',small=1);obj('ball',X+q*1.02,f-.02,2.32,.4,.14,.24,'ff8f9f',small=1)
    obj('ball',X,f-.16,2.45,.26,.16,.18,'ff7f93',small=1)
    for a in(-.4,0,.4): obj('box',X+a,f,3.6,.17,.1,.42,p['dk'],small=1)
    # miecz
    obj('box',X+1.45,Y-.5,2.35,.42,.3,2.7,'dff6ff',28); obj('box',X+.83,Y-.5,1.2,1.0,.4,.28,p['gold'],28)
    for i,c in enumerate(('ff4f68','35c8ff','8be04e')): obj('ball',X+1.02+i*.32,Y-.72,1.55+i*.6,.32,.2,.32,c,glow=1,small=1)
    # golem
    X,Y=2.9,-.5; s,s2=p['st'],p['st2']
    for q in(-1,1): obj('box',X+q*.8,Y,.5,1.1,1.2,1,s2); obj('box',X+q*2,Y-.3,1.55,1.0,1.1,2.1,s2,q*-10); obj('ball',X+q*2.1,Y-.4,.75,1.35,1.3,1.1,s)
    obj('box',X,Y,1.95,3.1,1.8,2.1,s); obj('box',X,Y-.35,3.35,2.2,1.7,1.5,s)
    for q in(-1,1): obj('ball',X+q*.55,Y-1.22,3.45,.55,.2,.5,D,small=1); obj('ball',X+q*.55,Y-1.32,3.42,.28,.14,.28,'ffe95a',glow=1,small=1); obj('box',X+q*.55,Y-1.25,3.86,.8,.2,.2,s2,q*-14,small=1)
    obj('box',X,Y-1.22,2.9,.9,.12,.16,D,small=1)
    obj('cyl',X+.6,Y,4.4,.35,.35,.7,p['cr']); obj('ball',X+.6,Y,4.8,1.2,1.1,.7,p['red']); obj('ball',X-1.2,Y-.1,3.15,1.1,1.2,.5,p['g2'])
    # łup, grzyby, kwiaty
    obj('box',.2,-3.4,.4,.95,.7,.65,p['wd']); obj('box',.2,-3.4,.78,1.05,.8,.24,p['gold']); obj('ball',.2,-3.82,.55,.24,.14,.28,p['gold'],small=1)
    for x,y in((-6,-1.4),(6.2,-1.2)): obj('cyl',x,y,.4,.35,.35,.8,p['cr']); obj('ball',x,y,.95,1.2,1.1,.75,p['red']); obj('ball',x-.2,y-.5,1.02,.22,.14,.2,'ffffff',small=1)
    for x,y,c in((-4.7,-2.7,'ffd23f'),(5,-2.6,'ff7f9a'),(-.4,-.6,'ffffff'),(-7,-.2,'b98cff'),(7.2,.2,'ffd23f')):
        obj('box',x,y,.25,.09,.09,.5,p['g2'],small=1)
        for a in range(5): obj('ball',x+.2*math.cos(a*1.256),y,.58+.2*math.sin(a*1.256),.24,.14,.24,c,small=1)
    # światło
    w=bpy.data.worlds.new('w'); sc.world=w; w.use_nodes=True; nt=w.node_tree; bg=nt.nodes.get('Background'); 
    if not bg: bg=nt.nodes.new('ShaderNodeBackground'); nt.links.new(bg.outputs[0],(nt.nodes.get('World Output') or nt.nodes.new('ShaderNodeOutputWorld')).inputs[0])
    skyc={'plastelina':'9fdcf0','papier':'d9f3f7','witraz':'2a1f66','porcelana':'f3dfe6','komiks':'ffd84a'}[ST]
    bg.inputs[0].default_value=lin(skyc); bg.inputs[1].default_value=1 if ST in('komiks','witraz') else .75
    su=bpy.data.lights.new('s','SUN'); su.energy={'komiks':3.2,'witraz':3.2,'porcelana':2,'papier':2.4}.get(ST,2.8); su.color=(1,.94,.85) ; su.angle=.05; so=bpy.data.objects.new('s',su); so.rotation_euler=Vector((.55,.75,-.95)).to_track_quat('-Z','Y').to_euler(); sc.collection.objects.link(so)
    ca=bpy.data.cameras.new('c'); co=bpy.data.objects.new('c',ca); sc.collection.objects.link(co); sc.camera=co
    d=Vector((0,-1,.16 if paper else .42)).normalized(); tg=Vector((0,0,3.0)); co.location=tg+d*30; co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler(); ca.angle=math.radians(34)
    sc.render.resolution_x,sc.render.resolution_y=1280,800
    sc.view_settings.view_transform='Standard'
    if ST in('komiks','witraz'):
        sc.render.engine='BLENDER_EEVEE'
    else:
        sc.render.engine='CYCLES'; sc.cycles.samples=80; sc.cycles.use_denoising=True
        try:
            pr=bpy.context.preferences.addons['cycles'].preferences; pr.compute_device_type='OPTIX'; pr.get_devices()
            for q in pr.devices: q.use=q.type=='OPTIX'
            sc.cycles.device='GPU'
        except Exception as e: print(e)
    sc.render.filepath=f'{OUT}/{ST}.png'; bpy.ops.render.render(write_still=True); print('OK',ST)
for s in sys.argv[sys.argv.index('--')+2:]:
    try: run(s)
    except Exception:
        import traceback; traceback.print_exc()
