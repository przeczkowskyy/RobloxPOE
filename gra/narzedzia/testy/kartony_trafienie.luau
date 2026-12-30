-- napis, karta i statystyki po otwarciu kartonu, komputer
local Ta,Kr=require(X.Targ),require(X.Kartony) local PAN=Pa.PAN_() local p=PAN.targ
kot.x,kot.y=-.4,-1.2 kot.camx=nil kot.awans=9 kot.zl=20000 czasu(.4)
local function zn(t,id) for _,s in p.st do if s.typ==t and (id==nil or s.id==id) then return s end end end
local function kli(t,id) local s=zn(t,id) if not s then dane_..=` BRAK {t}` return end local x,y=p.x+s.x+s.w/2,p.y+s.y+s.h/2 _mx,_my=x*O.sk,y*O.sk mysz.jest=not dotyk palec=dotyk and {x,y} or nil czasu(.03) Pa.wcisk(x,y) czasu(.03) Pa.pusc(x,y) palec=nil czasu(.02) end
Ta.kto='sklep' Pa.otworz('targ') czasu(.5) kli('tz','kart') czasu(.1)
for nr,q in {{'dlugi',4,{.2,.43,.52,.6,.68,.8,1.3,2.2}},{'recez',3,{.17,.4,.66,2}}} do
 Kr.los=function() return q[1],q[2] end
 kli(nr==1 and 'kop' or 'kzn') Kr.scena().t=Kr.T.hop-.02
 local t=0 for _,c_ in q[3] do while t<c_ do czasu(1/60) t+=1/60 end kl(p.x-4,p.y-4,p.w+8,p.h+12) end
end
return gotowe(4)