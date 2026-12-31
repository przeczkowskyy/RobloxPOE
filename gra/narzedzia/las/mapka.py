# Podgląd losowej planszy i obrazek krainy do okna mapy. Z folderu narzedzia:
#   python -B las/mapka.py sre2p1 [ziarno]          → $TEMP/plansze/sre2p1.png = cała plansza (zmniejszona 3 razy) i sre2p1_arena.png = sala bossa piksel w piksel
#   python -B las/mapka.py sre2 [ziarno] zapisz     → to samo i dane/sre2 (obrazek w oknie mapy, jeden na krainę)
import sys,os,subprocess,base64,shutil,struct,numpy as np
sys.dont_write_bytecode=True; TU=os.path.dirname(os.path.abspath(__file__)); N=os.path.dirname(TU); sys.path[:0]=[TU,N]
import compression.zstd as zs
from PIL import Image
from paleta import rgb,P as PAL
n=sys.argv[1]; z=next((a for a in sys.argv[2:] if a.isdigit()),'7'); W=os.environ['TEMP'].replace('\\','/')+'/plansze'; os.makedirs(W,exist_ok=True)
sc=f'{W}/{n}.scena.luau'; open(sc,'w',encoding='utf8').write('''O.ziarno["%s"]=%s przenies("%s") local q=O.zlozona("%s") local w,h=q.w,q.h
local s=3 local W,H=w//s,h//s local b=buffer.create(W*H*4)
for y=0,H-1 do for x=0,W-1 do local k=buffer.readu8(q.kol,(y*s+1)*w+x*s+1)*3 buffer.writeu32(b,(y*W+x)*4,buffer.readu8(q.pal,k)+buffer.readu8(q.pal,k+1)*256+buffer.readu8(q.pal,k+2)*65536+0xFF000000) end end
_ZAPISZ(b,W,H,"PLAN") 
local ax,ay=math.floor(w/2+(q.arena.x+q.arena.y)*15),math.floor(h/2-(q.arena.y-q.arena.x)*9)
print("ARENA",ax,ay,w,h,"rzeczy",q.ileRzeczy)
return "" '''%(n,z,n,n))
def wez(plik):
    r=subprocess.run(['node','sucho/sucho.mjs',f'{sc}|{plik}'],cwd=N,env=dict(os.environ,KRAJE=os.environ.get('KRAJE') or n[:4],MIEJSCE='zaulek'),capture_output=True,text=True,encoding='utf8',errors='replace'); return r.stdout+r.stderr
t=wez(f'{W}/{n}.png'); l=[q for q in t.splitlines() if 'ARENA' in q or 'rror' in q or 'BŁ' in q or 'OBRAZ' in q]; print(' | '.join(l)[:600] or t[-800:])
ax,ay,w,h=map(int,next(q for q in l if 'ARENA' in q).split('ARENA')[1].split()[:4])
# sala bossa piksel w piksel
CW,CH=min(w,1500),min(h,1000); x0=min(max(0,ax-CW//2),w-CW); y0=min(max(0,ay-CH//2-60),h-CH)
s=open(sc,encoding='utf8').read(); i=s.index('local s=3'); j=s.index('_ZAPISZ'); s=s[:i]+f'local W,H={CW},{CH} local b=buffer.create(W*H*4) for y=0,H-1 do for x=0,W-1 do local k=buffer.readu8(q.kol,(y+{y0})*w+x+{x0})*3 buffer.writeu32(b,(y*W+x)*4,buffer.readu8(q.pal,k)+buffer.readu8(q.pal,k+1)*256+buffer.readu8(q.pal,k+2)*65536+0xFF000000) end end\n'+s[j:]
open(sc,'w',encoding='utf8').write(s); wez(f'{W}/{n}_arena.png'); os.remove(sc)
print('OBRAZKI',f'{W}/{n}.png',f'{W}/{n}_arena.png')
if 'zapisz' not in sys.argv: sys.exit()
im=np.array(Image.open(f'{W}/{n}_arena.png').convert('RGB'),float); H2_,W2_=im.shape[:2]; fin=n.endswith('5'); m,rx,ry=(4,98,76) if fin else (5,80,62)
BR=9;w_,h_=2*rx+13,2*ry+13+BR;cx,cy=w_//2,6+ry; X0=min(max(0,ax-x0-cx*m),W2_-w_*m); Y0=min(max(0,ay-y0-cy*m),H2_-h_*m); zr=im[Y0:Y0+h_*m,X0:X0+w_*m]
u,ile=np.unique(im.reshape(-1,3),axis=0,return_counts=True); p=u[np.argsort(-ile)[:256]]
kw=zr.reshape(h_,m,w_,m,3).transpose(0,2,1,3,4).reshape(h_,w_,m*m,3);sr=kw.mean(2);jj=kw.sum(3).argsort(2)[:,:,:max(1,m*m//6)];ci_=np.take_along_axis(kw,jj[...,None],2).mean(2)
ob=sr*.8+ci_*.2;ob=ob+(ob-np.array(Image.fromarray(ob.clip(0,255).astype(np.uint8)).resize((w_//2,h_//2),Image.BOX).resize((w_,h_),Image.BILINEAR),float))*.5
ob=p[((ob[:,:,None]-p[None,None])**2).sum(-1).argmin(2)]
yy,xx=np.mgrid[0:h_,0:w_].astype(float);a=np.arctan2((yy-cy)/ry,(xx-cx)/rx);f=1-.035+.035*np.sin(3*a+1)+.03*np.sin(5*a+2.4)+.02*np.sin(11*a);gora=((xx-cx)/rx)**2+((yy-cy)/ry)**2<=f*f
def roz(b,g):
    r_=b.copy()
    for q in range(-g,g+1):
        for r in range(-g,g+1):
            if q*q+r*r<=g*g+1: r_|=np.roll(np.roll(b,q,0),r,1)
    return r_
brz=np.zeros_like(gora)
for d in range(BR+1): brz|=np.roll(gora,d,0)
wyn=np.zeros((h_,w_,4),np.uint8);K=lambda q:rgb(q)+[255];wyn[roz(brz,3)]=K('papier');wyn[roz(brz,2)]=K('tusz');bok=brz&~gora;wyn[bok]=K('skora');wyn[bok&((xx+2*yy)%4==0)]=K('pien')
wyn[roz(gora,1)&~gora]=K('tusz');wyn[gora]=np.concatenate([ob[gora],np.full((gora.sum(),1),255)],1).astype(np.uint8);wyn[gora&~np.roll(gora,1,0)]=K('papier')
Image.fromarray(wyn).save(f'{W}/{n}_mapka.png')
D=os.path.join(os.path.dirname(N),'zrodla','klient','dane',n)
if os.path.exists(D+'/kolor1.luau'): sys.exit('ta kraina ma stałą planszę, obrazek robi zbuduj.sh')
os.makedirs(D,exist_ok=True)
b=base64.b64encode(zs.compress(wyn.tobytes(),level=19)).decode(); cz=[b[i:i+190000] for i in range(0,len(b),190000)]
for i,c in enumerate(cz): open(f'{D}/mapka{i+1}.luau','w',newline='\n').write('return "'+c+'"\n')
open(D+'/init.luau','w',newline='\n').write(f'return {{mapka={{{w_},{h_}}},czesci={{mapka={len(cz)}}}}}\n')
print('zapisane',D,'KB',len(b)//1024,'obrazek',f'{W}/{n}_mapka.png')
