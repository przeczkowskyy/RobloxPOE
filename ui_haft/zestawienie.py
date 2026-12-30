"""Stary styl (lewo) kontra haft (prawo)."""
from PIL import Image, ImageDraw, ImageFont
W=1600; G=40; T=90; f=ImageFont.truetype('C:/Windows/Fonts/segoeuib.ttf',50)
def fit(p):
    i=Image.open(p).convert('RGB'); return i.resize((W,round(i.height*W/i.width)),Image.LANCZOS)
rows=[(fit('oryginal.png'),fit('podglad_4k.png')),(fit('oryginal_okno.png'),fit('okno_podglad_4k.png'))]
hs=[max(a.height,b.height) for a,b in rows]
o=Image.new('RGB',(2*W+3*G,T+sum(hs)+G*2),(38,26,36)); d=ImageDraw.Draw(o)
for x,t in((G,'Stary styl'),(2*G+W,'Haft')): d.text((x,14),t,font=f,fill=(255,241,214))
y=T
for (a,b),h in zip(rows,hs):
    o.paste(a,(G,y+(h-a.height)//2)); o.paste(b,(2*G+W,y+(h-b.height)//2)); y+=h+G
o.save('zestawienie_stary_vs_haft.png')
