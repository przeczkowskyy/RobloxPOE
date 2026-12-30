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
Qu.wez(1) Qu.wez(2) Qu.wez(3) Qu.wez(4) w('po 4 wzieciach'..st())
Qu.porzuc(2) Qu.wez(2) w('porzuc i wez'..st())
local n={krolik=0,golem=0,duzy=0}
for _,p in table.clone(wrogowie) do local t=p.typ=='golem' and p.k>1 and 'duzy' or p.typ if p.typ~='kulka' and n[t]<(t=='krolik' and 9 or 3) then p.hp=0 smierc(p) smierc(p) n[t]+=1 end end
krok(30) w(('zabite k%d g%d d%d'):format(n.krolik,n.golem,n.duzy)..st()) kl()
for i=1,3 do if Qu.Z[i].st=='gotowe' then odb(i) end end
Qu.porzuc(1) if Qu.Z[2].st then Qu.porzuc(2) end Qu.wez(4) Qu.wez(5) Qu.wez(6) w('wez 4 5 6'..st())
-- łup: z potwora i własny wyrzucony
table.clear(Lu_.lista) table.clear(Po.plecak) Po.wersja+=1
for i=1,4 do upusc(Rz.nowy('miecz' and next(Rz.B),1),kot.x+1,kot.y,i==4) end krok(60)
for i=#Lu_.lista,1,-1 do local l=Lu_.lista[i] Lu_.idz(l) krok(60) end w('3 lupy + 1 swoj, zostalo na ziemi '..#Lu_.lista..st())
-- włóczka
for i=1,4 do
 table.clear(Po.plecak) table.clear(Po.inne) Po.plecak[1]=Rz.nowy('helmz' and 'helmz',2) Po.inne[1]=Rz.nowy('wl2') Po.inne[1].ile=3 Po.wersja+=1
 if not PAN.ekw.otw then Pa.przelacz('ekw') end krok(14) wEl('ekw','zakl','in') krok(2) wEl('ekw','in',1,true) krok(4) if PAN.ekw.wyb then wEl('ekw','pl',1) krok(4) if el('ekw',function(s) return s.typ=='ul' end) then wEl('ekw','ul',1) end end krok(200)
 Pa.przelacz('ekw') krok(14)
end w('4 wloczki'..st()) kl()
-- księga
table.clear(Um.tomy) table.insert(Um.tomy,1) table.insert(Um.tomy,1) Um.wersja+=1
for i=1,2 do Pa.przelacz('um') krok(14) Ks.otworz(1) local k=0 while not PAN.tom.otw and k<400 do krok() k+=1 end krok(24)
 local x,y=el('tom',function(s) return s.typ=='uk' end) klik(x,y) krok(2) wEl('tom','ok') k=0 while Ks.zajety() and k<400 do krok() k+=1 end krok(20) if PAN.um.otw then Pa.przelacz('um') end krok(14) end w('2 tomy'..st())
for i=1,6 do if Qu.Z[i].st=='gotowe' then odb(i) end end
-- przejście jednego zadania do końca
for r=1,6 do if not Qu.Z[6].st then Qu.wez(6) Qu.zdarzenie('tom',99) end if Qu.Z[6].st=='gotowe' then odb(6) end end
Pa.otworz('quest') krok(20) kl()
return gotowe(1)
