import sys,json,math
from PIL import Image,ImageDraw,ImageFont
src,out=sys.argv[1:3]; S=4; W,H=480,270
im=Image.open(src).convert('RGBA'); pts=json.load(open(src+'.json'))
o=Image.new('RGBA',(W,H)); d=ImageDraw.Draw(o); INK=(36,26,78,255); CR=(255,240,214,255)
h=lambda s:tuple(int(s[i:i+2],16) for i in(0,2,4))+(255,)
def f(n,b=0): return ImageFont.truetype('Silkscreen-%s.ttf'%('Bold' if b else 'Regular'),n)
d.fontmode='1'
def frame(x,y,w,hh,c,hi,lo,fill=INK,studs=0):
    d.rectangle((x+1,y-1,x+w-2,y+hh),fill=INK); d.rectangle((x-1,y+1,x+w,y+hh-2),fill=INK)
    d.rectangle((x,y,x+w-1,y+hh-1),fill=h(c)); d.rectangle((x,y,x+w-1,y),fill=h(hi)); d.rectangle((x,y+hh-1,x+w-1,y+hh-1),fill=h(lo))
    for q in range(8,w-1,9): d.line((x+q,y,x+q,y+hh-1),fill=h(lo))
    for i in range(studs): X=x+int((i+.5)*w/studs)-3; d.rectangle((X-1,y-4,X+6,y-1),fill=INK); d.rectangle((X,y-3,X+5,y-1),fill=h(hi))
    d.rectangle((x+3,y+3,x+w-4,y+hh-4),fill=fill)
def text(x,y,t,n,c,b=0,anc='mm'):
    for a in(-1,0,1):
        for e in(-1,0,1,2): d.text((x+a,y+e),t,font=f(n,b),fill=INK,anchor=anc)
    d.text((x,y),t,font=f(n,b),fill=c if isinstance(c,tuple) else h(c),anchor=anc)
def globe(cx,cy,r,lvl,a,b,c):
    for y in range(-r-5,r+6):
        for x in range(-r-5,r+6):
            q=math.hypot((x//2)*2+1,(y//2)*2+1)
            if q<r+5: col=INK
            else: continue
            if q<r+4:
                ang=int((math.atan2(y,x)+math.pi)/(math.pi/6)); col=h('b98cff') if y+x<-r*.4 else h('9a5cf0') if ang%2 else h('8547dc')
            if q<r: col=INK
            if q<r-1:
                s=r-2*r*lvl+round(1.5*math.sin(x*.35)); col=h('3a2a72') if y<s else h(c) if y<s+2 else h(a) if x+y<r*.5 else h(b)
                if (x//2,y//2) in((-6,-6),(-7,-5),(-5,-7),(-7,-4)): col=(255,255,255,255)
            o.putpixel((cx+x,cy+y),col)
globe(38,H-37,26,.86,'ff5a72','dc3560','ffb0b8');globe(W-39,H-37,26,.62,'3fb4ff','2a83e6','b4ecff')
text(38,H-38,'860',8,CR);text(W-39,H-38,'310',8,CR)
ART={'star':['.....##.....','.....##.....','....####....','....####....','############','.##########.','...######...','..########..','..###..###..','.##......##.','............'],
'sword':["..........##","........####",".......####.","......####..",".....####...","#...####....","##.####.....",".#####......","..###.......",".##.##......","##...##....."],
'nova':["....####....","..##....##..",".#..####..#.",".#.#....#.#.","#.#..##..#.#","#.#.####.#.#","#.#..##..#.#",".#.#....#.#.",".#..####..#.","..##....##..","....####...."],
'roll':["....#####...","..##.....##.",".#.........#",".#....##...#","......###..#","..########.#","......###...","......##....","#..........#",".##......##.","...######..."],
'pot':["....####....",".....##.....",".....##.....","....#..#....","...#....#...","..#......#..",".#.######.#.",".#########..",".#########..","..#######...","...#####...."]}
def icon(x,y,k,c):
    for j,r in enumerate(ART[k]):
        for i,ch in enumerate(r):
            if ch=='#': d.point((x+i,y+j+1),fill=INK)
    for j,r in enumerate(ART[k]):
        for i,ch in enumerate(r):
            if ch=='#': d.point((x+i,y+j),fill=c)
x0=W//2-62
frame(x0-5,H-36,134,31,'9a5cf0','c49bff','6f38c4',INK,9)
for i,(k,c,hi,lo,key) in enumerate((('sword','ff5a68','ff9aa0','c52f52','1'),('nova','ffc62e','ffe88a','d8901c','2'),('roll','35b6f0','9be4ff','1f7fc8','3'),('pot','4fcf6a','a6f0a8','2b9a50','4'),('star','a874ff','d3b6ff','7440d0','5'))):
    x=x0+1+i*25; d.rectangle((x,H-31,x+21,H-11),fill=h(c)); d.rectangle((x,H-31,x+21,H-30),fill=h(hi));d.rectangle((x,H-12,x+21,H-11),fill=h(lo)); d.rectangle((x,H-31,x,H-11),fill=h(hi)); icon(x+5,H-27,k,(255,255,255,255))
d.rectangle((x0-2,H-9,x0+125,H-8),fill=h('3a2a72'));d.rectangle((x0-2,H-9,x0+82,H-8),fill=h('ffd23f'))
frame(W//2-70,20,140,13,'ffc62e','fff0a0','d8901c'); d.rectangle((W//2-66,24,W//2+20,28),fill=h('ff5a72'));d.rectangle((W//2-66,24,W//2+20,24),fill=h('ffa6b0'))
text(W//2,11,'MOSSBACK GRUMBLER',8,'ffd83d')
def label(k,t,c,studs,dy):
    X,Y=pts[k]; X=int(X*W);Y=int((1-Y)*H)+dy; w=int(d.textlength(t,font=f(8)))+12
    d.rectangle((X-w//2-1,Y-7,X+w//2+1,Y+7),fill=h(c)); d.rectangle((X-w//2,Y-6,X+w//2,Y+6),fill=INK)
    for i in range(studs): q=X-studs*4+i*8; d.rectangle((q+1,Y-10,q+6,Y-8),fill=h(c))
    d.text((X+1,Y),t,font=f(8),fill=h(c),anchor='mm')
label('orange','DAWNPAINTER','ff9d52',4,16);label('gold','SUNNY HELM','ffdf52',3,15);label('blue','BRIGHT BOOTS','6fd0ff',2,-32)
X,Y=pts['hit']; text(int(X*W)-6,int((1-Y)*H)-4,'1284!',16,'fff07a',1)
im.alpha_composite(o.resize((W*S,H*S),0).resize(im.size,0)); im.convert('RGB').save(out)
