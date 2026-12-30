-- karta każdej rzeczy z kartonu
local Ta,Kr=require(X.Targ),require(X.Kartony) local PAN=Pa.PAN_() local p=PAN.targ
kot.x,kot.y=-.4,-1.2 kot.camx=nil kot.awans=9 kot.zl=20000 czasu(.4)
local function zn(t,id) for _,s in p.st do if s.typ==t and (id==nil or s.id==id) then return s end end end
local function kli(t,id) local s=zn(t,id) local x,y=p.x+s.x+s.w/2,p.y+s.y+s.h/2 _mx,_my=x*O.sk,y*O.sk mysz.jest=not dotyk palec=dotyk and {x,y} or nil czasu(.03) Pa.wcisk(x,y) czasu(.03) Pa.pusc(x,y) palec=nil czasu(.02) end
Ta.kto='sklep' Pa.otworz('targ') czasu(.5) kli('tz','kart') czasu(.1)
-- karta każdej rzeczy z kartonu w zwykłej wersji: sam prawy górny róg okna
for nr,q in Kr.CO do
 Kr.los=function() return q[1],1 end
 kli(nr==1 and 'kop' or 'kzn') Kr.scena().t=Kr.T.koniec+1.45 czasu(.05)
 kl(p.x+p.w-300,p.y+30,300,196) for i=1,Po.STR do Po.plecak[i]=nil end Po.wersja+=1 kot.zl=20000
end
return gotowe(7)
