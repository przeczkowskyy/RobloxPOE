-- otwieranie kartonu klatka po klatce
local Kr=require(X.Kartony) Kr.start({X={dzwiek=function() end},PAN=Pa.PAN_(),wpadlo=function() end},tostring)
local W,H=592,282
local function scena(nr,it,cz)
 Kr.nowaScena(nr,it) local t=0
 for _,c_ in cz do while t<c_ do Kr.krok(1/60) t+=1/60 Kr.rysuj(0,0,W,H,1/60,t) end kl(100,0,392,H) end
end
scena(1,Rz.nowy("helmz",3),{.2,.34,.5,.66,.86,1.02,1.2,1.3,1.44,1.7,1.8,1.86,1.92,1.98,2.04,2.1,2.16,2.22,2.28,2.36,2.7,3.4,4.3,4.9})
return gotowe(6)
