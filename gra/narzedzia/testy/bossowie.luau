-- walka z bossem krainy: gra bot. Wypełnia sucho/bossowie.py: KRAJ_ kraina, LV_ poziom kotka, BLAD_ jaką część zagrożeń przegapia, REAK_ po ilu sekundach reaguje, UM_ czy używa umiejętności
local KRAJ_, LV_, BLAD, REAK, UM_ = "@KRAJ", @LV, @BLAD, @REAK, @UM
przenies(KRAJ_) Mi.wszedl() trybProbny() kot.lvl, kot.exp, Po.lvl = 1, 0, 1
while kot.lvl < LV_ do kot.exp = math.max(kot.exp, potrzeba()) awans() end
-- drzewko: klasa miecza i wszystkie punkty po kolei tam, gdzie doradza gra
Po.punkty = @DRZ and LV_ or 0
for i, e in Po.WEZ do if e.kl and e.br == "miecz" then Po.kupuj(i) break end end
for _ = 1, 200 do local i = Po.polec() if not i or not Po.kupuj(i) then break end end
Po.licz() kot.hp, kot.mp, kot.os = kot.mhp, kot.mmp, Po.S.mos
local boss = nil for _, w in wrogowie do if w.bt and w.bt.boss then boss = w end end
for i = #wrogowie, 1, -1 do if wrogowie[i] ~= boss then table.remove(wrogowie, i) end end
kot.x, kot.y = wolne(boss.dx - 2, boss.dy - 9) kot.camx = nil czasu(.3)
local ZL={} -- co zabrało ile
local staty={ciosy=0,mikst=0,rolki=0,strata=0}
local function wP(s,x,y,m)
 x-=s.x y-=s.y local d=math.max(.1,math.sqrt(x*x+y*y))
 if not s.ks then return d<s.ro+.3+m end
 local u,v=kier(s.rot)
 if s.ks=="st" then return d<s.ro+.3+m and d>s.od-.3-m and (d<.8 or math.abs((kat(x,y)-s.rot+180)%360-180)<s.luk+14/d+m*40/d) end
 local w,b=x*u+y*v,x*v-y*u return w>s.od-.3-m and w<s.ro+.3+m and math.abs(b)<s.sz+.3+m
end
local function bot(boss,pref)
 local D={} for _,s in Be.strefy do if s.slep==nil then s.slep=math.random()<BLAD end if not s.slep and s.t>REAK and ((s.dmg or 0)>0 or s.ks=="pas") then table.insert(D,s) end end
 local V=7
 local cel=boss for _,w in wrogowie do if w.pan==boss and w.hp>0 and (cel==boss or (w.x-kot.x)^2+(w.y-kot.y)^2<(cel.x-kot.x)^2+(cel.y-kot.y)^2) then cel=w end end
 local function koszt(x,y,k)
  local c=0 for _,s in D do if wP(s,x,y,.35) then c+=20+10/(s.dl-s.t+.2) end end
  for _,q in Be.prom do local kk=q.a+(q.t>q.uprz-.3 and q.da*.35 or 0) local c1,s1=math.cos(kk),math.sin(kk) local u,b=(x-q.x)*c1+(y-q.y)*s1,math.abs((y-q.y)*c1-(x-q.x)*s1) if u>0 and b<2 then c+=16 end
   local c2,s2=math.cos(q.a+q.da*.8),math.sin(q.a+q.da*.8) local u,b=(x-q.x)*c2+(y-q.y)*s2,math.abs((y-q.y)*c2-(x-q.x)*s2) if u>0 and b<1.6 then c+=6 end end
  for _,p in Be.poc do if p.vx then for i=1,3 do local X_,Y_=p.x+p.vx*i*.13,p.y+p.vy*i*.13 if (X_-x)^2+(Y_-y)^2<1.7 then c+=7 end end end end
  for _,ka in Be.kal do if (x-ka.x)^2+(y-ka.y)^2<(ka.ro+.4)^2 then c+=8 end end
  local r=math.sqrt((x-cel.x)^2+(y-cel.y)^2) c+=math.abs(r-(cel.r+1.6))*.55+(r<cel.r+.8 and 4 or 0)
  local dd=math.sqrt((x-boss.dx)^2+(y-boss.dy)^2) if dd>17 then c+=(dd-17)*4 end
  return c+k*.35
 end
 local naj,bx,by,bk=koszt(kot.x,kot.y,0)-.4,kot.x,kot.y,0
 for a=0,23 do local c,s=math.cos(a*math.pi/12),math.sin(a*math.pi/12) for _,r in {1,2,3.4,5,7.5,10,13} do local x,y=kot.x+c*r,kot.y+s*r if wysokie(x,y) then break end local v=koszt(x,y,r) if v<naj then naj,bx,by,bk=v,x,y,r end end end
 -- czas do trafienia w miejscu, gdzie stoi
 local tl=9 for _,s in D do if wP(s,kot.x,kot.y,.1) and (s.dmg or 0)>0 then tl=math.min(tl,s.dl-s.t) end end
 local rol=false
 if tl<.3 and bk/V>tl-.05 then rol=true end
 for _,f in Be.fale do if not f.slep then f.slep=math.random()<BLAD and 1 or 2 end if f.slep==2 then local d=math.sqrt((kot.x-f.x)^2+(kot.y-f.y)^2) local gap=d-f.r if gap>-.3 and gap/f.v<.16 and (not f.luk or math.abs((kat(kot.x-f.x,kot.y-f.y)-f.rot+180)%360-180)<f.luk+4) then rol=true if tl>1 then bx,by=f.x,f.y end end end end
 for _,q in Be.prom do if q.t>q.uprz-.1 then local c1,s1=math.cos(q.a+q.da*.15),math.sin(q.a+q.da*.15) local u,b=(kot.x-q.x)*c1+(kot.y-q.y)*s1,math.abs((kot.y-q.y)*c1-(kot.x-q.x)*s1) if u>0 and b<1.1 then rol=true end end end
 if (boss.stan=="l5szarza" or boss.stan=="l5tuli") then local X_,Y_=kot.x-boss.x,kot.y-boss.y local x,y=kier(boss.rot) local u,b=X_*x+Y_*y,math.abs(X_*y-Y_*x) if u>0 and u<5.5 and b<3.2 then rol=true bx,by=boss.x,boss.y end end
 if Ef.ma("korzen") then rol=true end
 local dx,dy=bx-kot.x,by-kot.y local d=math.sqrt(dx*dx+dy*dy)
 local Q_=.70710678
 if d>.35 then local ix,iy=(dx+dy)*Q_/d,(dy-dx)*Q_/d joyv=Vector2.new(ix,-iy) else joyv=Vector2.zero end
 if kot.rx and rol then kot.rx,kot.ry=dx/math.max(d,.1),dy/math.max(d,.1) local s=kot.anim if s~="zryw" then if s=="tnie" and kot.t>.1 then kot.anim="stoi" end zryw() if kot.anim=="zryw" then staty.rolki+=1 end end end
 local r=math.sqrt((cel.x-kot.x)^2+(cel.y-kot.y)^2)
 if not rol and tl>.45 and r<cel.r+2.7 and not cel.pod and naj<16 then mysz.jest=false kot.rot=kat(cel.x-kot.x,cel.y-kot.y) atakuj() end
 if CZARY_ and not cel.pod and r<8 and tl>.6 then for i=1,4 do local id=Um.wSlocie(i) if id and (kot.cd[id] or 0)<=0 and kot.mp>=Um.koszt(id) then czaruj(i) break end end end
 if kot.hp<kot.mhp*.5 and MIK.hp.n>=1 then local a=MIK.hp.n pij("hp") if MIK.hp.n<a then staty.mikst+=1 end end
 if kot.mp<kot.mmp*.3 and MIK.mp.n>=1 then pij("mp") end
end
local function walcz(boss,maks,opis)
 _szyb=true local t,fa,tf=0,1,0 local php,os_=kot.hp,kot.os local st0
 while t<maks and boss.hp>0 and kot.hp>0 do
  bot(boss) local h0,o0,sta=kot.hp,kot.os,boss.stan czasu(1/60) t+=1/60
  local str=math.max(0,h0-kot.hp)+math.max(0,o0-kot.os-.01) if str>1.5 then staty.ciosy+=1 staty.strata+=str ZL[sta]=(ZL[sta] or 0)+math.floor(str) end
  if (boss.fazaB or 1)~=fa then print(opis,"koniec fazy",fa,"po",math.floor(t),"s, hp kotka",math.floor(kot.hp)) fa=boss.fazaB end
 end
 joyv=Vector2.zero local l={} for k,v in ZL do table.insert(l,k..":"..v) end
 print(opis,boss.hp<=0 and "WYGRANA" or kot.hp<=0 and "PRZEGRANA" or "CZAS",math.floor(t).." s, boss",math.floor(boss.hp).."/"..boss.mhp,"kotek",math.floor(kot.hp).."/"..kot.mhp,"trafień",staty.ciosy,"strata",math.floor(staty.strata),"mikstur",staty.mikst,"przewrotów",staty.rolki,"|",table.concat(l," "))
 _szyb=false
end
CZARY_ = false _szyb = true czasu(6)
if UM_ then WS:SetAttribute("Daj", "umie:wir:10 umie:fala:8 umie:skok:8 umie:szarza:8") czasu(.2) CZARY_ = true end
print("KOT lv", kot.lvl, "wolne pkt", Po.punkty, "dmg", S.amin, S.amax, "tempo", S.tempo, "hp", kot.mhp, "os", S.mos, "red", S.red, "um", Um.wSlocie(1), Um.wSlocie(2))
walcz(boss, 420, KRAJ_) kl(300, 0, 788, 690) return gotowe(1)
