-- kartony i biżuteria: zakup, otwarcie, jeszcze raz, zamknięcie w trakcie, brak złota, pełny plecak
local Ta,Kr=require(X.Targ),require(X.Kartony) local PAN=Pa.PAN_() local p=PAN.targ
kot.x,kot.y=-.4,-1.2 kot.camx=nil kot.awans=9 kot.zl=20000 czasu(.5)
local function zn(t,id) for _,s in p.st do if s.typ==t and (id==nil or s.id==id) then return s end end end
local function na(t,id) local s=zn(t,id) if not s then dane_..=` BRAK {t}{tostring(id)}` return end local x,y=p.x+s.x+s.w/2,p.y+s.y+s.h/2 _mx,_my=x*O.sk,y*O.sk mysz.jest=not dotyk palec=dotyk and {x,y} or nil czasu(.05) return x,y end
local function kli(t,id) local x,y=na(t,id) if x then Pa.wcisk(x,y) czasu(.05) Pa.pusc(x,y) palec=nil czasu(.05) end end
local function ile() local n=0 for _,q in Po.plecak do if q then n+=1 end end return n end
Ta.kto='sklep' Pa.otworz('targ') czasu(.6) kli('tz','kart') czasu(.2) kl()
kli('kb',3) kli('ki',11) na('ki',11) czasu(.2) kl()
local a,z=ile(),kot.zl kli('kop') dane_..=` kupno {a}->{ile()} zl {z}->{kot.zl}` czasu(1.15) kl() czasu(1.2) kli('ks') czasu(.2) kl() czasu(.7) kl()
kli('kzn') czasu(.6) dane_..=` znowu {ile()} zl {kot.zl} trwa {tostring(Kr.trwa())}` Pa.zamknij('targ') czasu(.5) dane_..=` po zamknieciu trwa {tostring(Kr.trwa())} plecak {ile()}` for _,q in Po.plecak do if q and q.leci then dane_..=' LECI ZOSTALO' end end
Pa.otworz('targ') czasu(.4) kot.zl=10 kli('kop') czasu(.1) dane_..=` bez zlota {ile()} {kot.zl}`
kot.zl=9000 for i=1,30 do Po.dodaj(Rz.nowy('butys',1)) end Po.wersja+=1 local n=ile() kli('kop') dane_..=` pelny {n}->{ile()} {kot.zl} trwa {tostring(Kr.trwa())}`
Pa.zamknij('targ') kot.x,kot.y=5.8,-9.6 kot.camx=nil czasu(.4) Ta.kto='zaklinacz' Pa.otworz('targ') czasu(.4) kli('tz','biz') na('tow',4) czasu(.3) kl()
return gotowe(DOT_ and 2 or 2)
