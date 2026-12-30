-- wszystkie zdarzenia zadań prawdziwą drogą: śmierć potwora, łup, włóczka, księga; potem nagrody, limity, powtórki
local Qu,Ks,Lu_=require(X.Questy),require(X.Ksiegi),require(X.Lupy) local PAN=Pa.PAN_()
local function krok(n) for _=1,n or 1 do _krok(1/60) end end
local function mysza(x,y) _mx,_my=x*O.sk,y*O.sk mysz.jest=not dotyk palec=dotyk and {x,y} or nil end
local function klik(x,y,pr) mysza(x,y) krok() Pa.wcisk(x,y,pr) krok() Pa.pusc(x,y) krok() palec=nil end
local function el(n,f) for _,s in PAN[n].st do if f(s) then return PAN[n].x+s.x+s.w/2,PAN[n].y+s.y+s.h/2,s end end end
local function wEl(n,typ,id,pr) local x,y=el(n,function(s) return s.typ==typ and (id==nil or s.id==id) end) if x then klik(x,y,pr) return true end dane_..=` BRAK {n}.{typ}.{tostring(id)}` end
local function w(t) dane_..='\n'..t end
local function st() local s='' for i,z in Qu.Z do s..=(' %s%d:%d/%d'):format(z.st or '-',z.s,z.n,Qu.ileTrzeba(i)) end return s end
local function odb(i) local a,b,l=kot.zl,kot.exp,kot.lv local pr=#Po.inne Qu.odbierz(i) krok(5) w(('odbior %d: zl %d->%d exp %d->%d inne %d->%d'):format(i,a,kot.zl,b,kot.exp,pr,#Po.inne)..st()) end
kot.awans=9 krok(20)
Qu.wez(3) Qu.wez(5) Qu.wez(6)
local LP={} for id in Rz.B do table.insert(LP,id) end table.sort(LP)
-- włóczka
for i=1,4 do
 table.clear(Po.plecak) table.clear(Po.inne) Po.plecak[1]=Rz.nowy(LP[i],1) Po.inne[1]=Rz.nowy('wl2') Po.inne[1].ile=3 Po.wersja+=1
 if not PAN.ekw.otw then Pa.przelacz('ekw') end krok(14) wEl('ekw','zakl','in') krok(2) wEl('ekw','in',1,true) krok(4) dane_..=` {LP[i]} wyb {PAN.ekw.wyb and #PAN.ekw.wyb.lista}` if PAN.ekw.wyb and #PAN.ekw.wyb.lista>0 then wEl('ekw','pl',1) krok(4) if el('ekw',function(s) return s.typ=='ul' end) then wEl('ekw','ul',1) end end krok(200)
 Pa.przelacz('ekw') krok(14)
end w('4 wloczki'..st()) kl()
-- księga
table.clear(Um.tomy) table.insert(Um.tomy,1) table.insert(Um.tomy,1) Um.wersja+=1
for i=1,2 do Pa.przelacz('um') krok(14) Ks.otworz(1) local k=0 while not PAN.tom.otw and k<400 do krok() k+=1 end krok(24)
 local x,y=el('tom',function(s) return s.typ=='uk' end) local kt=0 x,y=el('tom',function(s) if s.typ=='uk' then kt+=1 return kt==i end end) klik(x,y) krok(2) wEl('tom','ok') k=0 while Ks.zajety() and k<400 do krok() k+=1 end krok(20) if PAN.um.otw then Pa.przelacz('um') end krok(14) end w('2 tomy'..st())
Qu.zdarzenie('duzy') local function il(id) local s=0 for _,z in Po.inne do if z and z.id==id then s+=z.ile or 1 end end return s end local a4,a3=il('wl4'),il('wl3')
for i=1,6 do if Qu.Z[i].st=='gotowe' then odb(i) end end
w(`wl4 {a4}->{il('wl4')} wl3 {a3}->{il('wl3')}`)
-- przejście jednego zadania do końca
for r=1,6 do if not Qu.Z[6].st then Qu.wez(6) Qu.zdarzenie('tom',99) end if Qu.Z[6].st=='gotowe' then odb(6) end end
Pa.otworz('quest') krok(20) kl()
return gotowe(1)
