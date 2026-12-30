# Serca i przyciski umiejętności. Samodzielnie: python ui.py (podmienia dane w grze), używa go też pakuj.py
import os,re,base64,numpy as np
import compression.zstd as zs
G=os.path.dirname(os.path.dirname(os.path.abspath(__file__)));OUT=G+'/zrodla/klient/dane'
hx=lambda c:np.array([int(c[i:i+2],16) for i in(0,2,4)],float)
from paleta import P as PAL
INK,PAP=hx(PAL['tusz']),hx(PAL['papier'])
def dil(m,n=1):
    for _ in range(n):m=m|np.roll(m,1,0)|np.roll(m,-1,0)|np.roll(m,1,1)|np.roll(m,-1,1)
    return m
ero=lambda m,n=1:~dil(~m,n)
def przyciski(IK,w=58,h=60,p=3):
    yy,xx=np.mgrid[0:h,0:w];X=xx-(w-1)/2;B=[]
    el=lambda cy,a,b:(np.abs(X)/a)**5+(np.abs(yy-cy)/b)**5<=1
    for c,k in(('okno','bag'),('oknop','cat'),('oknod','tree'),('guzik','book'),('okno','bago')):
        c=hx(PAL[c]);cal=el((h-1)/2,w/2-1,h/2-1);wn=ero(cal,2);o=np.zeros((h,w,3));o[cal]=INK
        lico=wn&el((h-1)/2-5,w/2-1,h/2-5);o[wn]=c*.72;o[wn&~lico&((xx+yy)%4==0)]=INK
        o[lico]=c;o[lico&~np.roll(lico,2,0)]=c*.45+PAP*.55;o[lico&~np.roll(lico,-1,0)]=INK
        q=np.zeros((h,w),bool);r=IK[k].split('|');ly=(h-6-len(r)*p)//2+1;lx=(w-len(r[0])*p)//2
        for j,s in enumerate(r):
            for i,z in enumerate(s):
                if z=='#':q[ly+j*p:ly+j*p+p,lx+i*p:lx+i*p+p]=1
        o[dil(q,2)&lico]=INK;o[q]=PAP
        hal=dil(cal)&~cal;o[hal]=PAP;B.append(np.dstack([o,(cal|hal)*255.]).clip(0,255).astype(np.uint8))
    return np.concatenate(B),w,h
# serce: 1 tusz, 2 wnętrze, 3 blask, 4 cień, 5 papierowa obwódka
def serce(S=1.36):
    w,h=2*round(30*S),round(54*S);yy,xx=np.mgrid[0:h,0:w];x=(xx-(w-1)/2)/S;y=yy/S-4.
    m=((np.abs(x)-12.2)**2+(y-13.5)**2<=13.6**2)
    q=np.clip((y-16)/30,0,1);m|=(y>=13)&(y<=46)&(np.abs(x)<=25.6*np.clip(1-q**1.45,0,1)**.86)
    wn=ero(m,2);s=np.zeros((h,w),np.uint8);s[dil(m)]=5;s[m]=1;s[wn]=2;s[wn&~np.roll(np.roll(wn,-4,0),-4,1)]=4
    s[wn&(((x+15)/5.2)**2+((y-9)/3.4)**2<=1)]=3;s[wn&((x+20.5)**2+(y-15.5)**2<=3.4)]=3
    return s,w,h
# osłona: ten sam rozmiar i znaczenie pól co serce, kształt tarczy herbowej
def oslona(S=1.36):
    w,h=2*round(30*S),round(54*S);yy,xx=np.mgrid[0:h,0:w];x=(xx-(w-1)/2)/S;y=yy/S-4.
    q=np.clip((y-20)/27,0,1);m=(y>=1.5+np.abs(x)*.12)&(y<=47)&(np.abs(x)<=21.5*np.clip(1-q**2.1,0,1)**.8)
    wn=ero(m,2);s=np.zeros((h,w),np.uint8);s[dil(m)]=5;s[m]=1;s[wn]=2;s[wn&~np.roll(np.roll(wn,-4,0),-4,1)]=4
    s[wn&(((x+13)/3.2)**2+((y-9.5)/3.2)**2<=1)]=3;s[wn&(np.abs(x+14.5)<=1.2)&(y>14.5)&(y<20)]=3
    return s
# flaszka mikstury: 1 tusz, 2 płyn, 3 blask, 4 płyn w cieniu, 5 papierowa obwódka, 6 korek, 7 korek w cieniu, 8 szkło; zwraca też wiersze pełnej i pustej
def flaszka(S):
    w,h=2*round(20*S),round(49*S);yy,xx=np.mgrid[0:h,0:w];x=(xx-(w-1)/2)/S;y=yy/S-2.
    kor=(np.abs(x)<=5)&(y>=.5)&(y<=8);war=(np.abs(x)<=8.4)&(y>=7)&(y<=12);szy=(np.abs(x)<=5.6)&(y>=11)&(y<=24)
    b=(np.abs(x)/17.2)**2.3+(np.abs(y-31)/13.2)**2.3<=1;m=kor|war|szy|b;p=szy|b;g=2 if S>1 else 1
    s=np.zeros((h,w),np.uint8);s[dil(m)]=5;s[m]=1;wn=ero(p,g);s[wn]=2;s[wn&b&~np.roll(np.roll(wn,-g-1,0),-g-1,1)]=4
    s[ero(war,g)]=8;kw=ero(kor,g);s[kw]=6;s[kw&(x>1.2)]=7
    s[wn&(((x+10)/2.1)**2+((y-29)/4.6)**2<=1)]=3
    r=np.where((s==2).any(1))[0];return s,w,h,int(round((17+2)*S)),int(r[-1])
# drugie pismo (Pixelify 18) do kart i paneli, znaki 32..126: szerokość, 18 wierszy po 16 bitów; zwraca też wiersz góry wielkich liter
def pismo2(rozm=18,wys=18):
    from PIL import Image,ImageFont,ImageDraw
    f=ImageFont.truetype(os.path.join(os.path.dirname(os.path.abspath(__file__)),'pismo','Pixelify.ttf'),rozm);zn=bytearray();T=[]
    for c in range(32,127):
        i=Image.new('1',(20,wys+8));ImageDraw.Draw(i).text((1,0),chr(c),font=f,fill=1);T.append(np.array(i))
    g=np.where(T[ord('H')-32].any(1))[0][0]-2
    for c,r in zip(range(32,127),T):
        w=max(4,int(round(f.getlength(chr(c)))));r=r[g:g+wys]
        k=np.where(r.any(0))[0]
        if len(k):r=np.roll(r,-k[0],1);w=k[-1]-k[0]+3
        assert w<=17,(chr(c),w);zn+=bytes([w])+b''.join(int(sum(1<<b for b in range(16) if r[j,b])).to_bytes(2,'little') for j in range(wys))
    # cyfry z tego kroju mylą się ze sobą (8 i 3, 5 i 2), więc są własne, 6x10
    H=np.where(T[ord('H')-32].any(1))[0];od=H[0]-g
    for n,d in enumerate(CYFRY.split()):
        p=(16+n)*(1+2*wys);w=d.split('|');b=bytearray([8])
        for j in range(wys): b+=int(sum(1<<i for i,z in enumerate(w[j-od]) if z=='#') if 0<=j-od<10 else 0).to_bytes(2,'little')
        zn[p:p+1+2*wys]=b
    p=(ord('%')-32)*(1+2*wys);w=PROC.split('|');b=bytearray([13]) # procent z kroju ma krzywą kropkę
    for j in range(wys): b+=int(sum(1<<i for i,z in enumerate(w[j-od]) if z=='#') if 0<=j-od<10 else 0).to_bytes(2,'little')
    zn[p:p+1+2*wys]=b
    return bytes(zn)
PROC='.##.....##.|####...##..|####...##..|.##...##...|.....##....|....##.....|...##...##.|..##...####|..##...####|.##.....##.'
CYFRY='''.####.|##..##|##..##|##..##|##..##|##..##|##..##|##..##|##..##|.####. ..##..|.###..|####..|..##..|..##..|..##..|..##..|..##..|..##..|######
.####.|##..##|....##|....##|...##.|..##..|.##...|##....|##....|###### .####.|##..##|....##|....##|..###.|....##|....##|....##|##..##|.####.
....##|...###|..####|.##.##|##..##|##..##|######|....##|....##|....## ######|##....|##....|#####.|....##|....##|....##|....##|##..##|.####.
..###.|.##...|##....|##....|#####.|##..##|##..##|##..##|##..##|.####. ######|....##|....##|...##.|...##.|..##..|..##..|.##...|.##...|.##...
.####.|##..##|##..##|##..##|.####.|##..##|##..##|##..##|##..##|.####. .####.|##..##|##..##|##..##|.#####|....##|....##|....##|...##.|.###..'''
# wszystko, co należy do interfejsu; zwraca wpisy do dane/init.luau
def zrob(zapisz):
    from ikony import IK
    import ikony2d
    b,bw,bh=przyciski(IK);s,sw,sh=serce();m,d,z=ikony2d.zrob();(f1,*a1),(f2,*a2)=flaszka(1.3),flaszka(.92)
    cz=dict(ikony=zapisz('ikony',b.tobytes()),serce=zapisz('serce',s.tobytes()),oslona=zapisz('oslona',oslona().tobytes()),flaszka=zapisz('flaszka',f1.tobytes()+f2.tobytes()),pismo2=zapisz('pismo2',pismo2()),rzeczy=zapisz('rzeczy',b''.join(x.tobytes() for x in(*m.values(),*d.values(),*z.values()))))
    lista=lambda l:'{'+','.join(f'"{x}"' for x in l)+'}'
    return cz,f'ikonaW={bw},ikonaH={bh},serceW={sw},serceH={sh},fl={{{','.join(map(str,a1))}}},flm={{{','.join(map(str,a2))}}},rzeczy={lista(m)},duze={lista(d)},male={lista(z)}',(b,bw,bh,s,sw,sh)
def spis(cz,reszta): open(OUT+'/init.luau','w').write(f"return {{{reszta},czesci={{{','.join(f'{k}={v}' for k,v in cz.items())}}}}}\n")
if __name__=='__main__':
    import sys;sys.dont_write_bytecode=True
    def zapisz(n,b):open(f'{OUT}/{n}1.luau','w').write('return "'+base64.b64encode(zs.compress(bytes(b),level=19)).decode()+'"\n');return 1
    t=open(OUT+'/init.luau').read();stare={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',t.split('czesci=')[1])}
    cz,reszta,(b,bw,bh,s,sw,sh)=zrob(zapisz);stare.update(cz)
    spis(stare,reszta);print(open(OUT+'/init.luau').read())
    if len(sys.argv)>1:
        from PIL import Image
        i=Image.new('RGB',(bw*4+sw+8,max(bh,sh)),(150,200,130))
        for n in range(4):i.paste(Image.fromarray(b[n*bh:n*bh+bh]),(n*bw,0),Image.fromarray(b[n*bh:n*bh+bh,:,3]))
        Q=np.array([[150,200,130],INK,hx(PAL['czer']),PAP,hx(PAL['czerc']),PAP],np.uint8);i.paste(Image.fromarray(Q[s]),(bw*4+8,0));i.resize((i.width*2,i.height*2),0).save(sys.argv[1])
