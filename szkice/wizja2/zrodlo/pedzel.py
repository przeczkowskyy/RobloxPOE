# efekt pędzla (filtr Kuwahary) na gotowym renderze
import sys,numpy as np
from PIL import Image
def box(a,r):   # średnia w oknie (r+1)x(r+1) zaczynającym się w pikselu
    p=np.pad(a,((0,r+1),(0,r+1))+((0,0),)*(a.ndim-2),'edge').astype(np.float64); c=np.pad(p.cumsum(0).cumsum(1),((1,0),(1,0))+((0,0),)*(a.ndim-2)); h,w=a.shape[:2]; k=r+1
    return (c[k:k+h,k:k+w]-c[:h,k:k+w]-c[k:k+h,:w]+c[:h,:w])/k/k
def kuw(a,r):
    m=box(a,r); v=box(a*a,r).sum(-1)-(m*m).sum(-1); best=None
    for dy,dx in((0,0),(-r,0),(0,-r),(-r,-r),(-r//2,-r//2)):
        M_,V_=np.roll(m,(-dy,-dx),(0,1)),np.roll(v,(-dy,-dx),(0,1))
        if best is None: best,bv=M_.copy(),V_.copy()
        else: k=V_<bv; best[k]=M_[k]; bv[k]=V_[k]
    return best
a=np.asarray(Image.open(sys.argv[1]).convert('RGB')).astype(float)/255
o=kuw(kuw(a,7),4); o=.82*o+.18*a
rng=np.random.default_rng(1); h,w=a.shape[:2]; t=rng.random((h,w)); t=(box(t[...,None],3)[...,0]+np.repeat(np.repeat(rng.random((h//2+1,w//14+1)),2,0),14,1)[:h,:w]*.12); t-=t.mean()
l=o.mean(-1,keepdims=True); o=l+(o-l)*1.18; o=np.clip(o*(1+t[...,None]*.55),0,1)
Image.fromarray((o*255).astype(np.uint8)).save(sys.argv[2])
