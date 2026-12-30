"""Drugi styl: karton i wycinanka z papieru (gladki, bez pikseli). Tworzy okno_karton.html i PNG przez Edge."""
import ksztalty as K, subprocess, os, random, math
random.seed(4); h=lambda c:'#%02x%02x%02x'%tuple(c)
def art(n,size,flat=None,cls='cut',st=''):
    a,sh=K.S[n]; o=''
    for s in sh:
        f=flat or h(s[1])
        if s[0]=='p': o+=f'<polygon points="{" ".join(f"{x:.1f},{y:.1f}" for x,y in s[2])}" fill="{f}" stroke="{f}" stroke-width="{0 if len(s[2])==4 and K.S[n][0] in(32,35) else 2}" stroke-linejoin="round"/>'
        elif s[0]=='c': o+=f'<ellipse cx="{s[2]:.1f}" cy="{s[3]:.1f}" rx="{s[4]:.1f}" ry="{s[5]:.1f}" fill="{f}"/>'
        else: o+=f'<polyline points="{" ".join(f"{x:.1f},{y:.1f}" for x,y in s[3])}" fill="none" stroke="{f}" stroke-width="{s[2]:.1f}" stroke-linecap="round" stroke-linejoin="round"/>'
    return f'<svg class="{cls}" style="{st}" width="{size}" height="{size}" viewBox="-60 -60 120 120"><g transform="rotate({a})">{o}</g></svg>'
def rays(c): return '<svg class="rays" viewBox="-100 -100 200 200" preserveAspectRatio="xMidYMid slice">'+''.join(f'<polygon fill="{c}" points="0,0 {300*math.cos(i*math.pi/7):.0f},{300*math.sin(i*math.pi/7):.0f} {300*math.cos((i+.5)*math.pi/7):.0f},{300*math.sin((i+.5)*math.pi/7):.0f}"/>' for i in range(14))+'</svg>'
RAR=[('#aeb4bd','#c3c8cf','#59606b'),('#86bd62','#9dcd7b','#3d6b2c'),('#6fb1dc','#8dc4e8','#25587f'),('#f2ac3c','#f8c264','#8f4f0c')]
cards=''
for i,(n,ic,o,r,new,b,bc) in enumerate(K.CARDS):
    g,g2,d=RAR[r]
    cards+=f'<div class="card" style="background-color:{g};transform:rotate({random.uniform(-1,1):.2f}deg)">{rays(g2)}{art(ic,142)}<i class="tape" style="transform:rotate({random.uniform(-4,4):.1f}deg)"></i><b class="name">{n.title()}</b><span class="odds" style="background-color:{d}">{o.replace("IN","in")}</span>{"<em>New</em>" if new else ""}<u style="background-color:{h(bc)}">{art(b,46,cls="flat")}</u></div>'
slots=''.join(f'<div class="slot {"on" if i==0 else ""}">{art(n,122 if i==0 else 112,None if i==0 else "#6d4526","cut" if i==0 else "hole")}<b>{t.capitalize()}</b></div>' for i,(n,t) in enumerate(K.SLOTS))
html=f'''<!DOCTYPE html><html lang="en"><meta charset="utf-8"><title>Weapons</title><link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Fredoka:wght@600;700&display=block"><style>
*{{box-sizing:border-box}}body{{margin:0;width:1904px;height:946px;overflow:hidden;position:relative;font:700 28px/1 Fredoka;color:#4a2c1a;background:#222}}
.bg{{position:absolute;inset:-10px;background:url(tlo.png) center/cover;filter:blur(5px) brightness(.5)}}
.a{{position:absolute}}
.win{{left:36px;top:16px;width:1832px;height:914px;border-radius:26px;background:#cf9f68;box-shadow:0 5px 0 #b07f4c,0 8px 0 #e0b884,0 11px 0 #9c6d3e,0 26px 40px #0008}}
.win:before{{content:"";position:absolute;inset:0;border-radius:26px;background:repeating-linear-gradient(90deg,#0000 0 9px,#8a5a2c14 9px 11px)}}
.sheet{{left:22px;top:22px;right:22px;bottom:22px;border-radius:14px;background:#8f78c4;box-shadow:inset 0 5px 9px #3b205a80,inset 0 0 0 2px #7a62b2}}
svg{{display:block;overflow:visible}}.cut{{filter:url(#cut)}}.hole{{filter:url(#hole)}}
h1{{margin:0;font-size:92px;letter-spacing:1px;color:#fffaf0;filter:drop-shadow(0 3px 0 #d9c9ae) drop-shadow(0 7px 4px #2a124888)}}
h1 span{{display:inline-block}}
.x{{right:-14px;top:-12px;width:112px;height:104px;border-radius:22px;background:#e2524c;box-shadow:0 4px 0 #b53a38,0 7px 0 #ee8d84,0 10px 0 #a53232,0 16px 12px #0006;display:grid;place-items:center;color:#fffaf0;font-size:78px;transform:rotate(3deg)}}
.left{{left:44px;top:138px;width:450px;height:574px;border-radius:16px;background:#fbeed6;overflow:hidden;box-shadow:0 3px 0 #dcc6a0,0 10px 12px #2a124870;text-align:center}}
.pic{{position:absolute;inset:14px 14px auto;height:292px;border-radius:10px;overflow:hidden;background:#f3b9c4}}.rays{{position:absolute;inset:0;width:100%;height:100%}}
.btn{{border-radius:18px;text-align:center;color:#fffaf0}}
.btn small{{display:flex;justify-content:center;align-items:center;gap:4px;font-size:32px}}
.go{{left:22px;right:22px;bottom:30px;height:126px;background:#62a746;box-shadow:0 4px 0 #4a8433,0 8px 0 #a3d182,0 12px 0 #3f742b,0 18px 10px #0003;font-size:62px;padding-top:14px}}
.cards{{left:514px;top:138px;width:1284px;display:grid;grid-template-columns:repeat(4,306px);gap:18px 20px}}
.card{{position:relative;height:222px;border-radius:14px;border:8px solid #fffaf0;box-shadow:0 3px 0 #dccfb8,0 9px 10px #2a124878}}
.card>.cut{{position:absolute;left:74px;top:33px}}.card .rays{{border-radius:7px;overflow:hidden}}
.tape{{position:absolute;left:92px;top:-19px;width:106px;height:24px;background:repeating-linear-gradient(45deg,#ffe08ae8 0 8px,#ffd163e8 8px 16px);clip-path:polygon(0 0,4% 20%,0 40%,4% 60%,0 80%,3% 100%,100% 100%,96% 80%,100% 60%,96% 40%,100% 20%,97% 0);z-index:2}}
.name{{position:absolute;left:50%;top:7px;transform:translateX(-50%);white-space:nowrap;background:#fffaf0;border-radius:7px;padding:5px 13px 6px;font-size:28px;box-shadow:0 2px 3px #0004}}
.odds{{position:absolute;left:0;right:0;bottom:0;height:43px;border-radius:0 0 6px 6px;color:#fffaf0;font-size:33px;text-align:center;padding-top:4px}}
.card em{{position:absolute;left:-16px;bottom:48px;background:#e2524c;color:#fffaf0;font:700 27px/1 Fredoka;padding:6px 13px 7px;border-radius:7px;transform:rotate(-7deg);box-shadow:0 3px 3px #0005}}
.card u{{position:absolute;right:-17px;bottom:20px;width:68px;height:68px;border-radius:50%;border:6px solid #fffaf0;display:grid;place-items:center;box-shadow:0 4px 5px #0005}}
.hint{{left:514px;top:622px;width:776px;height:90px;border-radius:10px;background:#fbeed6;box-shadow:0 3px 0 #dcc6a0,0 8px 9px #2a124866;font-size:31px;line-height:1.12;display:flex;align-items:center;gap:26px;padding-left:28px}}
.all{{left:1310px;top:618px;width:478px;height:82px;background:#a9a4ad;box-shadow:0 4px 0 #827c88,0 8px 0 #cbc6ce,0 12px 0 #726c78,0 17px 9px #0004;font-size:42px;padding-top:7px;color:#fffaf0}}.all small{{font-size:27px}}
.shelf{{left:44px;top:734px;width:1744px;height:150px;border-radius:14px;background:#c08d55;box-shadow:0 3px 0 #9c6d3e,0 9px 10px #2a124870;display:flex;justify-content:space-between;padding:0 26px}}
.shelf:before{{content:"";position:absolute;inset:0;border-radius:14px;background:repeating-linear-gradient(90deg,#0000 0 9px,#7a4a2018 9px 11px)}}
.slot{{position:relative;width:268px;text-align:center}}.slot svg{{position:absolute;left:78px;top:-2px}}.slot b{{position:absolute;left:0;right:0;bottom:10px;font-size:30px;color:#4a2c1a}}
.slot b{{width:max-content;margin:auto;background:#e4bd8a;border-radius:8px;padding:4px 14px 5px}}
.on{{background:#8dc4e8;border:8px solid #ffd163;border-radius:16px;margin:-8px 0;box-shadow:0 4px 0 #d9a93a,0 10px 9px #0005}}.on svg{{left:66px;top:-8px}}.on b{{background:#fffaf0;bottom:6px}}
.grain{{inset:0;filter:url(#grain);mix-blend-mode:multiply;opacity:.3;pointer-events:none;clip-path:inset(10px 24px 6px 36px round 26px)}}
</style><svg width="0" height="0" style="position:absolute"><filter id="cut" x="-20%" y="-20%" width="140%" height="150%"><feMorphology in="SourceAlpha" operator="dilate" radius="4.5" result="d"/><feGaussianBlur in="d" stdDeviation="1.6"/><feComponentTransfer result="r"><feFuncA type="linear" slope="9" intercept="-3.5"/></feComponentTransfer><feFlood flood-color="#fffaf0"/><feComposite in2="r" operator="in" result="w"/><feDropShadow in="w" dx="0" dy="6" stdDeviation="3.5" flood-color="#2a1230" flood-opacity=".5" result="s"/><feMerge><feMergeNode in="s"/><feMergeNode in="SourceGraphic"/></feMerge></filter>
<filter id="hole" x="-20%" y="-20%" width="140%" height="140%"><feOffset in="SourceAlpha" dy="7" result="o"/><feGaussianBlur in="o" stdDeviation="3" result="o2"/><feComposite in="SourceAlpha" in2="o2" operator="out" result="i"/><feFlood flood-color="#2b1508" flood-opacity=".85"/><feComposite in2="i" operator="in" result="sh"/><feOffset in="SourceAlpha" dy="2.5" result="l"/><feFlood flood-color="#f0cf9f"/><feComposite in2="l" operator="in" result="li"/><feMerge><feMergeNode in="li"/><feMergeNode in="SourceGraphic"/><feMergeNode in="sh"/></feMerge></filter>
<filter id="grain" x="0" y="0" width="100%" height="100%"><feTurbulence type="fractalNoise" baseFrequency=".55 .7" numOctaves="3" seed="3"/><feColorMatrix values="0 0 0 0 .45  0 0 0 0 .32  0 0 0 0 .25  1.6 0 0 0 -.55"/></filter></svg>
<div class="bg"></div><div class="a win"><div class="a sheet"></div>
<div class="a" style="left:560px;top:-24px">{art('shelf',176)}</div><h1 class="a" style="left:760px;top:24px">{''.join(f'<span style="transform:rotate({random.uniform(-4,4):.1f}deg) translateY({random.uniform(-3,3):.1f}px)">{q}</span>' for q in 'Weapons')}</h1><div class="a x">×</div>
<div class="a left"><div class="pic">{rays('#f8ced5')}<div class="a" style="left:66px;top:0">{art('mug',290)}</div></div><div class="a" style="top:320px;width:100%;font-size:46px">Kitchen Shelf</div><div class="a" style="top:376px;width:100%;font-size:25px;font-weight:600">Pick a mug. Push it. Say sorry.</div><div class="a btn go">Push a Mug<small>100 {art('b_fish',46,cls='flat')}</small></div></div>
<div class="a cards">{cards}</div><div class="a hint">{art('shelf',96)}<span>Pick one, push it off, keep the weapon!</span></div><div class="a btn all">Push All 5<small>Level 25</small></div><div class="a shelf">{slots}</div></div><div class="a grain"></div></html>'''
open('okno_karton.html','w',encoding='utf8').write(html)
E_=r'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'; d=os.getcwd()
import tempfile
for s,o in((1,'okno_karton_podglad.png'),(2,'okno_karton_podglad_4k.png')):
    subprocess.run([E_,'--headless=new','--disable-gpu','--hide-scrollbars','--no-first-run',f'--user-data-dir={tempfile.gettempdir()}\\karton_edge',f'--force-device-scale-factor={s}','--window-size=1904,946','--virtual-time-budget=8000',f'--screenshot={d}\\{o}','file:///'+d.replace('\\','/')+'/okno_karton.html'],check=True,capture_output=True)
