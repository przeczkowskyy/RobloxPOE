"""Ekran glowny w stylu kartonu. Tworzy ekran_karton.html i PNG."""
import re, ksztalty as K
from ksztalty import *
import okno_karton as O
from okno_karton import art, rays, subprocess, tempfile, E_, d
BOX=(214,152,86); PLUM2=(98,58,130)
def cat(k,k2,x=0,y=0,s=1):
    q=lambda *a:[(x+i*s,y+j*s) for i,j in a]
    return [p(k,*q((-38,-6),(-34,-46),(-8,-28))),p(k,*q((38,-6),(34,-46),(8,-28))),p(ROSE,*q((-31,-20),(-29,-36),(-18,-27))),p(ROSE,*q((31,-20),(29,-36),(18,-27))),c(k,x,y+4*s,40*s,34*s),
    *[l(k2,5*s,*q((a,-27),(a,-15))) for a in(-10,0,10)],c(WH,x,y+19*s,15*s,12*s),*[c(INK,x+a*s,y+3*s,6.5*s,8.5*s) for a in(-18,18)],*[c(WH,x+a*s,y,2.4*s) for a in(-20,16)],c(ROSE2,x,y+13*s,4*s,3*s),l(INK,2.5*s,*q((-7,19),(-3,22),(0,18),(3,22),(7,19))),c(ROSE,x-28*s,y+16*s,5*s,3.5*s),c(ROSE,x+28*s,y+16*s,5*s,3.5*s)]
K.S.update({'fishL':(0,fishy()),'star':(0,[star(GOLD,0,2,48,5,.52),p(MUS,(0,2),(28,41),(0,27),(-28,41))]),
'shop':(0,[p(WOOD,(-38,-8),(38,-8),(38,42),(-38,42)),p(WOOD2,(-30,-8),(30,-8),(30,16),(-30,16)),c(ORG,-13,10,9),c(ROSE,12,10,9),p(GOLD,(-44,16),(44,16),(44,26),(-44,26))]+[q for i in range(6) for q in(p((RED,WH)[i%2],(-48+i*16,-42),(-32+i*16,-42),(-32+i*16,-12),(-48+i*16,-12)),c((RED,WH)[i%2],-40+i*16,-11,8))]),
'map':(-5,[p(ECRU,(-42,-36),(42,-36),(42,36),(-42,36)),l((226,196,146),12,(-44,-37),(44,-37)),l((226,196,146),12,(-44,37),(44,37)),c(LEAF,-20,-12,13),l(RED,9,(10,-22),(30,-2)),l(RED,9,(30,-22),(10,-2)),*[c(WOOD2,x,y,3) for x,y in((-18,10),(-8,18),(4,20),(15,13))]]),
'gear':(0,[l((236,232,242),19,(-math.cos(i*math.pi/4)*36,-math.sin(i*math.pi/4)*36),(math.cos(i*math.pi/4)*36,math.sin(i*math.pi/4)*36)) for i in range(4)]+[c((236,232,242),0,0,34),c(PLUM2,0,0,17),c(GOLD,0,0,9)]),
'blaster':(35,[l(PLUM2,14,(0,18),(0,44)),p(RED,(-13,12),(13,12),(9,-34),(-9,-34)),p((255,160,150),(-8,10),(-2,10),(-2,-32),(-6,-32)),p(WH,(-9,-34),(9,-34),(0,-52)),l(GOLD,11,(-22,15),(22,15)),c(ROSE,18,-8,9),star(GOLD,-30,-22,11,4,.3),star(GOLD,34,-34,10,4,.3)]),
'gift':(0,[p(ROSE,(-36,-10),(36,-10),(36,44),(-36,44)),p((250,160,184),(-44,-22),(44,-22),(44,-4),(-44,-4)),p(GOLD,(-8,-22),(8,-22),(8,44),(-8,44)),c(GOLD,-17,-34,17,12),c(GOLD,17,-34,17,12),c(MUS2,-17,-34,8,5),c(MUS2,17,-34,8,5),c(MUS,0,-27,8)]),
'box':(0,[p(WOOD,(-36,-22),(-56,-34),(-52,-14),(-36,-8)),p(WOOD,(36,-22),(56,-34),(52,-14),(36,-8)),p(BOX,(-38,-24),(38,-24),(38,40),(-38,40)),p((236,186,122),(-38,-32),(38,-32),(38,-20),(-38,-20)),p(ECRU,(-8,-32),(8,-32),(8,-10),(-8,-10)),p(INK,(-22,4),(-19,-12),(-6,-3)),p(INK,(22,4),(19,-12),(6,-3)),c(INK,0,14,24,19),c(GOLD,-9,12,7),c(GOLD,9,12,7),c(INK,-9,12,2,6),c(INK,9,12,2,6)]),
'team':(0,cat((176,172,186),(120,114,132),-32,-8,.62)+cat(WH,(232,209,170),32,-8,.62)+cat(ORG,ORG2,0,12,.8)),'cat':(0,cat(ORG,ORG2,0,0,1.05)),
'hero':(0,[p(RED,(-20,10),(20,10),(38,50),(-38,50)),p(SKY2,(-19,14),(19,14),(19,50),(-19,50)),c(GOLD,0,38,7),*cat(ORG,ORG2,0,-14,.8)]),
'tree':(0,[p(WOOD,(-9,10),(9,10),(13,50),(-13,50)),c(LEAF2,-24,8,25,20),c(LEAF2,24,8,25,20),c(LEAF,0,-20,32,29),c(LEAF,-24,1,23,18),c(LEAF,24,1,23,18),star(GOLD,0,-26,13),star(GOLD,-24,2,12),star(GOLD,22,5,12)]),
'skull':(0,[p(PLUM,(-42,0),(-40,-48),(-10,-28)),p(PLUM,(42,0),(40,-48),(10,-28)),c(PLUM,0,-2,43,33),p(PLUM,(-24,18),(24,18),(21,46),(-21,46)),p(INK,(-32,-12),(-7,4),(-10,15),(-28,11)),p(INK,(32,-12),(7,4),(10,15),(28,11)),c(GOLD,-18,5,4.5),c(GOLD,18,5,4.5),p(INK,(-4,22),(0,14),(4,22)),*[l(PLUM2,4,(a,33),(a,46)) for a in(-10,0,10)]]),
'tools':(0,[l(WOOD,11,(-28,36),(16,-14)),c(WOOD,25,-27,17,19),c(WOOD2,25,-27,10,12),l(WOOD2,11,(28,36),(-14,-14)),c((120,112,132),-22,-24,24),c((74,64,92),-22,-24,17)])})
css=re.search(r'<style>.*?</style>.*?</svg>',O.html,re.S).group(0)
X=lambda x,y,s:f'style="left:{x}px;top:{y}px;{s}"'
sh=lambda k:f'background-color:{k[0]};box-shadow:0 4px 0 {k[1]},0 7px 0 {k[2]},0 10px 0 {k[1]},0 16px 10px #2a124866;'
C={'r':('#e2524c','#b53a38','#f0948b'),'t':('#35a69c','#23786f','#86d2ca'),'s':('#6fb1dc','#437fa8','#a9d6f0'),'m':('#f2ac3c','#bd7c1e','#fbd48c'),'p':('#8f78c4','#654f96','#bba9e2'),'o':('#ec9145','#b8642a','#f7c08f'),'k':('#ef86a8','#bb5578','#f9bccf'),'g':('#62a746','#427a2e','#a3d182')}
bang=lambda x,y:f'<b class="a bang" {X(x,y,"")}>!</b>'
def tile(x,y,w,h,k,ic,z,t,r=0,b=0): return f'<div class="a tile" {X(x,y,f"width:{w}px;height:{h}px;transform:rotate({r}deg);"+sh(C[k]))}><i class="tape" style="left:{w/2-42}px;top:-14px;width:84px;height:21px"></i><div class="a" style="left:{(w-z)/2}px;top:{6}px">{art(ic,z)}</div><span class="lab">{t}</span>{bang(w-34,-22) if b else ""}</div>'
def big(x,w,k,ic,z,t,b=0): return f'<div class="a tile" {X(x,790,f"width:{w}px;height:136px;"+sh(C[k]))}><div class="a clip">{rays("#ffffff26")}</div><div class="a" style="left:{(w-z)/2}px;top:{84-z}px">{art(ic,z)}</div><span class="lab" style="font-size:37px;bottom:9px">{t}</span>{bang(w-40,-26) if b else ""}</div>'
body=f'''
<div class="a paper" {X(44,68,'width:330px;height:80px')}><span {X(0,0,'position:absolute;left:74px;top:12px;font-size:58px')}>699</span><b class="a" {X(252,9,'width:62px;height:58px;border-radius:16px;display:grid;place-items:center;color:#fffaf0;font-size:56px;'+sh(C['g']).replace('10px 0','8px 0'))}>+</b></div><div class="a" {X(-8,42,'')}>{art('fishL',132)}</div>
<div class="a paper" {X(434,68,'width:192px;height:80px')}><span class="a" {X(84,12,'font-size:58px')}>1</span></div><div class="a" {X(384,44,'')}>{art('star',126)}</div>
<div class="a lab2" {X(116,156,'background:#d3eeb0')}>+5/min</div>
{tile(20,222,142,138,'r','shop',112,'Shop',-2)}{tile(22,392,142,138,'t','map',112,'Map',1.5)}
<div class="a tile" {X(1500,58,'width:272px;height:96px;'+sh(C['s']))}><div class="a" style="left:4px;top:-6px">{art('cat',108)}</div><span class="a" style="left:116px;top:13px;font-size:44px;color:#fffaf0">Invite</span><span class="a" style="left:116px;top:57px;font-size:29px;color:#fff2b0">+10% fish</span></div>
<div class="a tile" {X(1790,58,'width:98px;height:96px;'+sh(C['p']))}><div class="a" style="left:2px;top:1px">{art('gear',94,cls='flat')}</div></div>
{tile(1524,196,168,150,'s','blaster',120,'Weapon Crate',-1.5)}{tile(1722,196,148,150,'m','gift',118,'Claim!',2,1)}
<div class="a tile" {X(1484,384,'width:398px;height:88px;'+sh(C['s']))}><div class="a" style="left:-22px;top:-16px">{art('fishL',118)}</div><span class="a" style="left:100px;top:8px;font-size:37px;color:#fffaf0">Fish Rain!</span><span class="a" style="left:100px;top:48px;font-size:31px;color:#173f5c">0:22 left</span></div>
<div class="a tile" {X(1484,494,'width:398px;height:92px;'+sh(C['g']))}><div class="a" style="left:-20px;top:-12px">{art('tools',112)}</div><span class="a" style="left:100px;top:7px;font-size:37px;color:#fffaf0">Claim!</span><span class="a bar">3/3</span></div>
<div class="a paper" {X(640,688,'width:640px;height:62px;border-radius:10px;font-size:37px;text-align:center;padding:11px 0 0 40px')}>Level 5: New look!</div><div class="a" {X(588,648,'')}>{art('hero',122)}</div>
{big(152,262,'o','box',132,'Cat Boxes',1)}{big(424,262,'p','shelf',146,'Weapons',1)}{big(1214,262,'s','team',150,'My Team',1)}{big(1486,262,'k','tree',138,'Cat Tree')}
<div class="a tile" {X(698,772,'width:504px;height:154px;border-radius:26px;'+sh(C['r']))}><div class="a clip" style="border-radius:26px">{rays("#ffffff1f")}</div><div class="a" style="left:30px;right:0;top:2px;text-align:center;font-size:112px;line-height:104px;color:#fffaf0;letter-spacing:3px;filter:drop-shadow(0 3px 0 #e2cfae) drop-shadow(0 6px 3px #5a101088)">PLAY</div><span class="lab" style="font-size:34px;bottom:8px">Level 5</span></div><div class="a" {X(706,716,'')}>{art('skull',116)}</div>'''
html=f'''<!DOCTYPE html><html lang="en"><meta charset="utf-8"><title>Karton</title><link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Fredoka:wght@600;700&display=block">{css}<style>
.scene{{position:absolute;inset:0;background:url(tlo.png) 0 0/1904px 946px}}.tile{{border-radius:18px}}.paper{{background:#fbeed6;border-radius:16px;box-shadow:0 3px 0 #dcc6a0,0 6px 0 #fff8e8,0 9px 0 #cdb488,0 14px 9px #2a124866}}
.lab{{position:absolute;left:50%;bottom:-12px;transform:translateX(-50%);white-space:nowrap;background:#fffaf0;border-radius:8px;padding:4px 13px 6px;font-size:29px;box-shadow:0 2px 4px #0005}}.lab2{{border-radius:8px;padding:5px 14px 7px;font-size:32px;box-shadow:0 3px 4px #0004;transform:rotate(-1deg)}}
.bang{{width:58px;height:58px;border-radius:50%;background:#e2524c;border:6px solid #fffaf0;color:#fffaf0;display:grid;place-items:center;font-size:40px;box-shadow:0 4px 5px #0005;z-index:3}}.clip{{inset:0;overflow:hidden;border-radius:18px}}
.bar{{left:100px;right:18px;bottom:9px;height:32px;border-radius:9px;background:#ffd163;border:4px solid #fffaf0;text-align:center;font-size:25px;line-height:23px}}
</style><div class="scene"></div>{body}</html>'''
open('ekran_karton.html','w',encoding='utf8').write(html)
for s,o in((1,'ekran_karton_podglad.png'),(2,'ekran_karton_podglad_4k.png')):
    subprocess.run([E_,'--headless=new','--disable-gpu','--hide-scrollbars','--no-first-run',f'--user-data-dir={tempfile.gettempdir()}\\karton_edge',f'--force-device-scale-factor={s}','--window-size=1904,946','--virtual-time-budget=8000',f'--screenshot={d}\\{o}','file:///'+d.replace('\\','/')+'/ekran_karton.html'],check=True,capture_output=True)
