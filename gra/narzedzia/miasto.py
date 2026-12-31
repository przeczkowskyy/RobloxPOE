# Miejskie wzory starego druku: cegły, tynk, szyby, asfalt, ciemne pokoje i ciepłe światło lamp. Wołane z druk.py.
import numpy as np
def wzory(G):
    B,mix,daj,X,Y,J=[G[k] for k in('B','mix','daj','X','Y','J')]
    base,typ,nr,top,bok,gl,rzuc,mur,ciem,wx,wy,wz,ziem,H,W,lit=[G[k] for k in('base','typ','nr','top','bok','gl','rzuc','mur','ciem','wx','wy','wz','ziem','H','W','lit')]
    o=G['o'];INK,PAP=G['INK'],G['PAP']
    ma=lambda n:np.abs(base-B(n)).sum(-1)<2
    los=np.random.default_rng(8).random((H,W))
    u=np.where(bok,wy,wx);sc=mur&~top&~gl
    # cegły: rysowane kępami, jak w starych rycinach, reszta muru zostaje gładka
    rz=np.floor(wz/.52+.01);ko=np.floor((u+(rz%2)*.65)/1.3+.01)
    h=np.modf(np.abs(np.sin(rz*12.9898+ko*78.233)*43758.5453))[0]
    pn=np.sin(u*.47+wz*.23+.6)*np.sin(wz*.41-u*.17+1.3)+.35*np.sin(u*1.3)*np.sin(wz*.9+2)
    ceg=sc&(ma('cegla')|ma('ceglac'));wid=(pn>.34)&(h<.8)|(h<.03)
    daj(ceg&(h>.93)&(pn>-.2),mix(o,B('ceglaj') ,.4));daj(ceg&(h<.06),mix(o,B('ceglac'),.5))
    kr=((rz!=np.roll(rz,1,0))|(ko!=np.roll(ko,1,1)))&(nr==np.roll(nr,1,0))&(nr==np.roll(nr,1,1))
    daj(ceg&wid&kr,mix(o,ciem,.55))
    # tynk i beton: drobne kropki w plamach
    gl_=sc&(ma('tynk')|ma('beton'));daj(gl_&(pn>.5)&(X%4==0)&(Y%4==0),mix(o,ciem,.4));daj(gl_&(pn>.72)&((X+2)%4==0)&((Y+2)%4==0),mix(o,ciem,.4))
    # szyby: ukośne odbicia
    sz=ma('szyba')&~top;daj(sz&((X+Y*2)%34<9),B('szybaj'));daj(sz&((X+Y*2)%34>=12)&((X+Y*2)%34<14),B('szybaj'))
    # jezdnia i płyty
    a=ma('asfalt')&ziem;daj(a&(los<.045),B('asfaltc'));daj(a&(los>.988),mix(o,PAP,.25))
    p=(np.abs(typ-.1)<.03)&~a;pp=np.sin(X*.021+1)*np.sin(Y*.037+2)+.6*np.sin(X*.05+Y*.03)
    daj(p&lit&(pp>.45)&(X%4==0)&(Y%4==0),mix(o,ciem,.3))
    # ciemne pokoje przeciętego domu
    m=np.abs(typ-.15)<.02;daj(m&((X+Y)%10==0),mix(o,B('mrokj'),.55))
    # światło lamp i ogniska: ciepły raster na ziemi, gęstszy przy źródle
    for x,y,r in J['swiatla']:
        d=np.hypot(wx-x,wy-y)/r;k=ziem&(typ<.14)
        daj(k&(d<1)&(X%4==0)&(Y%4==0),B('swiatlo'));daj(k&(d<.74)&((X+2)%4==0)&((Y+2)%4==0),B('swiatlo'))
        daj(k&(d<.5)&(X%2==0)&(Y%2==0)&((X+Y)%4==0),B('swiatlo'));daj(k&(d<.9),mix(o,B('swiatlo'),.1))
    # zimna poświata telewizora
    for x,y,r in J.get('swiatlaz',[]):
        d=np.hypot(wx-x,wy-y)/r;k=ziem&(typ<.14)
        daj(k&(d<1)&((X+2)%4==0)&(Y%4==0),B('niebj'));daj(k&(d<.7)&(X%4==0)&((Y+2)%4==0),B('niebj'));daj(k&(d<.9),mix(o,B('niebj'),.16))
