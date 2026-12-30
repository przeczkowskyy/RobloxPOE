"""Stary styl | Haft | Karton."""
from PIL import Image, ImageDraw, ImageFont
W=1500; G=36; T=88; f=ImageFont.truetype('C:/Windows/Fonts/segoeuib.ttf',50)
def fit(p): i=Image.open(p).convert('RGB'); return i.resize((W,round(i.height*W/i.width)),Image.LANCZOS)
rows=[[fit(p) for p in r] for r in(('oryginal.png','podglad_4k.png','ekran_karton_podglad_4k.png'),('oryginal_okno.png','okno_podglad_4k.png','okno_karton_podglad_4k.png'))]
hs=[max(i.height for i in r) for r in rows]; o=Image.new('RGB',(3*W+4*G,T+sum(hs)+2*G),(38,26,36)); d=ImageDraw.Draw(o)
for n,t in enumerate(('Stary styl','Haft','Karton')): d.text((G+n*(W+G),14),t,font=f,fill=(255,241,214))
y=T
for r,h in zip(rows,hs):
    for n,i in enumerate(r): o.paste(i,(G+n*(W+G),y+(h-i.height)//2))
    y+=h+G
o.save('zestawienie_3_style.png')
