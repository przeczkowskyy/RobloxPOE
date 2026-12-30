-- lista zadań pod przyciskami i strzałka do chowania
local Qu=require(X.Questy) local PAN=Pa.PAN_()
local function klikS() local q=Qu.guzik local x,y=q.x+q.w-14,q.y+q.h/2 _mx,_my=x*O.sk,y*O.sk mysz.jest=not dotyk czasu(.05) dane_..=` nad {tostring(Pa.nad(x,y))} wcisk {tostring(Pa.wcisk(x,y))}` Pa.pusc(x,y) end
kot.x,kot.y=17,3 kot.camx=nil czasu(1)
Qu.wez(1) Qu.wez(5) Qu.wez(4) czasu(1.2) for i=1,5 do Qu.zdarzenie('krolik') end czasu(1) kl()
Qu.zdarzenie('wlo') Qu.zdarzenie('wlo') Qu.zdarzenie('wlo') czasu(1.2) kl()
klikS() czasu(.08) kl() czasu(.6) kl()
Pa.nowe=true Pa.wpadlo(Rz.nowy('helmz',3),'IRON HELMET',3) czasu(.3) kl() klikS() czasu(.7) kl()
Pa.otworz('ekw') czasu(.8) kl() Pa.zamknijWszystko() Pa.otworz('skryt') czasu(.8) kl()
return gotowe(2)
