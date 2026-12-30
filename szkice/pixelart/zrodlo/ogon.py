# wspólne zakończenie: render w małej rozdzielczości + drugi obraz (głębia, postacie, normalne) do konturów
import mathutils
RES={'las':(480,270,34),'lowpoly':(320,180,29),'figurki':(640,360,37),'miasto':(480,270,36)}[PIXNAME]
r=sc.render; r.resolution_x,r.resolution_y=RES[:2]; r.resolution_percentage=100; r.filter_size=.01; sc.cycles.pixel_filter_type='BOX'; sc.cycles.filter_width=.01
ca.type='ORTHO'; ca.ortho_scale=RES[2]; ca.dof.use_dof=False
r.engine='CYCLES'; sc.cycles.samples=500; sc.cycles.use_denoising=False; sc.cycles.max_bounces=3; r.film_transparent=False
r.filepath=OUT; bpy.ops.render.render(write_still=True)
m=bpy.data.materials.new('dane'); m.use_nodes=True; t=m.node_tree; t.nodes.clear(); L=t.links.new; N_=t.nodes.new
cd=N_('ShaderNodeCameraData'); mr=N_('ShaderNodeMapRange'); mr.inputs[1].default_value=20; mr.inputs[2].default_value=110; L(cd.outputs['View Z Depth'],mr.inputs[0])
oi=N_('ShaderNodeObjectInfo'); sp=N_('ShaderNodeSeparateColor'); L(oi.outputs['Color'],sp.inputs[0]); at_=N_('ShaderNodeAttribute'); at_.attribute_name='Act'; ad=N_('ShaderNodeMath'); L(sp.outputs[0],ad.inputs[0]); L(at_.outputs['Fac'],ad.inputs[1])
g=N_('ShaderNodeNewGeometry'); sn=N_('ShaderNodeSeparateXYZ'); L(g.outputs['Normal'],sn.inputs[0]); a2=N_('ShaderNodeMath'); a2.operation='MULTIPLY_ADD'; a2.inputs[1].default_value=.5; a2.inputs[2].default_value=.5; L(sn.outputs[2],a2.inputs[0])
cc=N_('ShaderNodeCombineColor'); L(mr.outputs[0],cc.inputs[0]); L(ad.outputs[0],cc.inputs[1]); L(a2.outputs[0],cc.inputs[2]); em=N_('ShaderNodeEmission'); L(cc.outputs[0],em.inputs[0]); o_=N_('ShaderNodeOutputMaterial'); L(em.outputs[0],o_.inputs[0])
sc.view_layers[0].material_override=m; sc.cycles.samples=1; sc.view_settings.view_transform='Raw'; r.image_settings.color_depth='16'; r.filepath=OUT.replace('.png','_dane.png'); bpy.ops.render.render(write_still=True); print('OK',PIXNAME)
