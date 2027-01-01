# Obrazki na karty poziomów w oknie mapy: python karty.py <folder z obrazkami 756x630, po jednym na poziom (las1p1.png…)>
# Każdy to arena bossa pomniejszona trzy razy, do 48 barw. Trafiają do zrodla/klient/dane/karty/<poziom>.luau
import sys,os,glob,base64,numpy as np
import compression.zstd as zs
from PIL import Image
TU=os.path.dirname(os.path.abspath(__file__));P=os.path.dirname(TU)+'/zrodla/klient/dane/karty';os.makedirs(P,exist_ok=True)
W,H,M,N=252,210,3,48;suma=ile=0
for f in sorted(glob.glob(sys.argv[1]+'/*.png')):
    a=Image.open(f).convert('RGB')
    if a.size!=(W*M,H*M): continue
    k=np.array(a,float).reshape(H,M,W,M,3).transpose(0,2,1,3,4).reshape(H,W,M*M,3)
    # średnia, a na niej mocniej to, co ciemne: kreska nie ginie (tak jak wyspy w pakuj.py)
    j=k.sum(3).argsort(2)[:,:,:1];ob=k.mean(2)*.78+np.take_along_axis(k,j[...,None],2).mean(2)*.22
    q=Image.fromarray(ob.clip(0,255).astype(np.uint8)).quantize(N,Image.MEDIANCUT,kmeans=2,dither=Image.Dither.NONE)
    pal=bytes(q.getpalette()[:N*3]).ljust(N*3,b'\0')
    s=base64.b64encode(zs.compress(pal+q.tobytes(),level=19)).decode();assert len(s)<190000
    open(f'{P}/{os.path.basename(f)[:-4]}.luau','w',newline='\n').write('return "'+s+'"\n');suma+=len(s);ile+=1
open(P+'/init.luau','w',newline='\n').write(f'return {{ w = {W}, h = {H}, barw = {N} }}\n');print('kart',ile,'razem KB',suma//1024)
