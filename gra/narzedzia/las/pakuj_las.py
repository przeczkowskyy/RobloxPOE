# Pakuje planszę lasu do gry: python las/pakuj_las.py <nazwa planszy> <folder warstw>  → zrodla/klient/dane/<nazwa>. Interfejsu i ikon nie rusza.
import sys,os,json,base64,struct,shutil,subprocess,numpy as np
sys.dont_write_bytecode=True; TU=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[TU,os.path.dirname(TU)]
import compression.zstd as zs
from PIL import Image
from paleta import rgb
DANE=os.path.join(os.path.dirname(os.path.dirname(TU)),'zrodla','klient','dane'); nazwa,D=sys.argv[1:3]; P=DANE+'/'+nazwa; J=json.load(open(D+'/klocki.json'))
def zapisz(n,b):
    s=base64.b64encode(zs.compress(bytes(b),level=19)).decode(); cz=[s[i:i+190000] for i in range(0,len(s),190000)]
    for i,c in enumerate(cz): open(f'{P}/{n}{i+1}.luau','w',newline='\n').write('return "'+c+'"\n')
    print(n,len(b),'->',len(s)); return len(cz)
n=np.load(D+'/plansza.npz'); o,hz,fl=n['o'],n['hz'],n['fl'].astype(np.uint8); H,W=hz.shape
kod=(o[...,0].astype(np.int32)<<16)|(o[...,1].astype(np.int32)<<8)|o[...,2]; u,iv,ile=np.unique(kod,return_inverse=True,return_counts=True)
barwy=np.stack([u>>16,(u>>8)&255,u&255],1).astype(np.float32); top=np.argsort(-ile)[:256]
naj=np.concatenate([((barwy[i:i+2000,None]-barwy[None,top])**2).sum(-1).argmin(1) for i in range(0,len(u),2000)]); idx=naj[iv.ravel()].reshape(H,W).astype(np.uint8); pal=barwy[top].astype(np.uint8)
if os.path.isdir(P): shutil.rmtree(P)
os.makedirs(P)
# polany: do której należy każdy piksel (mgła zapala je w całości); brzegi są poszarpane
dod=''
if os.path.exists(D+'/pok.npz') and nazwa.startswith(('las','oboz','pus','karawan','n')):
    q=np.load(D+'/pok.npz'); nr,mg,sx,sy=q['nr'],int(q['mg']),int(q['sx']),int(q['sy']); gen=np.random.default_rng(2); lista={}
    for y0 in range(0,H,320):
        h=min(320,H-y0); b=subprocess.run(['ffmpeg','-v','error','-i',f'{D}/poz.png','-vf',f'crop={W}:{h}:0:{y0}','-f','rawvideo','-pix_fmt','rgb48le','-'],capture_output=True).stdout
        po=np.frombuffer(b,'<u2').reshape(h,W,3)/np.float32(65535); jest=po[...,2]>0
        dr=(gen.random((h,W,2))-.5)*1.8; a=np.floor((po[...,0]-.5)*176+dr[...,0]+sx).astype(int)+mg; c=np.floor((po[...,1]-.5)*176+dr[...,1]+sy).astype(int)+mg
        m=np.where(jest&(a>=0)&(a<nr.shape[0])&(c>=0)&(c<nr.shape[1]),nr[a.clip(0,nr.shape[0]-1),c.clip(0,nr.shape[1]-1)],0)
        for r in range(h):
            w=m[r]; g=np.flatnonzero(np.diff(w))+1; g=np.concatenate([[0],g,[W]])
            for x0,x1 in zip(g[:-1],g[1:]):
                k=int(w[x0])
                if k: lista.setdefault(k,[]).append((y0+r,int(x0),int(x1)))
    n_=max(lista); b=bytearray(); ilo=[]
    for k in range(1,n_+1): l=lista.get(k,[]); ilo.append(len(l)); b+=b''.join(struct.pack('<HHH',*e) for e in l)
    dod=f",obszary={{{','.join(map(str,ilo))}}},obcz={zapisz('obszary',b)}"
cz={nm:zapisz(nm,b) for nm,b in(('kolor',idx.tobytes()),('wys',hz.tobytes()),('znak',fl.tobytes()),('kolizje',open(D+'/kolizje.bin','rb').read()),('paleta',pal.tobytes()))}
# mały obrazek krainy na mapę: wycinek planszy przycięty do kształtu wyspy (jak w pakuj.py)
def mapka():
    KO,WI=J['kratki']; ci,cj=J['widok']; x,y=ci*4+2-KO*2,WI*2-cj*4-2; sx_,sy_=int(W/2+(x+y)*15),int(H/2-(y-x)*9); m,rx,ry=(4,98,76) if nazwa in('las5','pus5') else (5,80,62)
    BR=9;w,h=2*rx+13,2*ry+13+BR;cx,cy=w//2,6+ry;W2,H2=w*m,h*m;x0=min(max(0,sx_-cx*m),W-W2);y0=min(max(0,sy_-cy*m),H-H2);zr=o[y0:y0+H2,x0:x0+W2].astype(float);p=pal.astype(float)
    kw=zr.reshape(h,m,w,m,3).transpose(0,2,1,3,4).reshape(h,w,m*m,3);sr=kw.mean(2);j=kw.sum(3).argsort(2)[:,:,:max(1,m*m//6)];ci_=np.take_along_axis(kw,j[...,None],2).mean(2)
    ob=sr*.8+ci_*.2;ob=ob+(ob-np.array(Image.fromarray(ob.clip(0,255).astype(np.uint8)).resize((w//2,h//2),Image.BOX).resize((w,h),Image.BILINEAR),float))*.5
    ob=p[((ob[:,:,None]-p[None,None])**2).sum(-1).argmin(2)]
    yy,xx=np.mgrid[0:h,0:w].astype(float);a=np.arctan2((yy-cy)/ry,(xx-cx)/rx);f=1-.035+.035*np.sin(3*a+1)+.03*np.sin(5*a+2.4)+.02*np.sin(11*a);gora=((xx-cx)/rx)**2+((yy-cy)/ry)**2<=f*f
    def roz(b,g):
        r_=b.copy()
        for q in range(-g,g+1):
            for r in range(-g,g+1):
                if q*q+r*r<=g*g+1: r_|=np.roll(np.roll(b,q,0),r,1)
        return r_
    brz=np.zeros_like(gora)
    for d in range(BR+1): brz|=np.roll(gora,d,0)
    wyn=np.zeros((h,w,4),np.uint8);K=lambda n:rgb(n)+[255];wyn[roz(brz,3)]=K('papier');wyn[roz(brz,2)]=K('tusz');bok=brz&~gora;wyn[bok]=K('skora');wyn[bok&((xx+2*yy)%4==0)]=K('pien')
    wyn[roz(gora,1)&~gora]=K('tusz');wyn[gora]=np.concatenate([ob[gora],np.full((gora.sum(),1),255)],1).astype(np.uint8);wyn[gora&~np.roll(gora,1,0)]=K('papier')
    Image.fromarray(wyn).save(D+'/mapka.png');cz['mapka']=zapisz('mapka',wyn.tobytes());return w,h
mw,mh=mapka()
open(P+'/init.luau','w',newline='\n').write(f"return {{W={W},H={H},mapka={{{mw},{mh}}},czesci={{{','.join(f'{k}={v}' for k,v in cz.items())}}}{dod}}}\n")
print('spakowane',nazwa,W,H,'razem KB',sum(os.path.getsize(P+'/'+f) for f in os.listdir(P))//1024)
