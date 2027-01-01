-- przejście krainy: bot chodzi od potwora do potwora przez CZAS_ sekund. Wypełnia sucho/bossowie.py (KRAINA=1)
local KRAJ_, LV_, BLAD, REAK, UM_ = "@KRAJ", @LV, @BLAD, @REAK, @UM
-- prosty bot: ucieka z czerwonych pól po czasie reakcji, turla się przez fale i pociski, bije, gdy jest bezpiecznie
local Q=.7071
local function wS(s,x,y)
	local dx,dy=x-s.x,y-s.y local d=math.sqrt(dx*dx+dy*dy)
	if not s.ks then return d<s.ro+.5 end
	local a=math.rad((s.rot or 0)-90) local ux,uy=math.cos(a),math.sin(a)
	if s.ks=="st" then if d>s.ro+.5 or d<s.od-.5 then return false end local k=math.abs((math.deg(math.atan2(dy,dx))+90-s.rot+180)%360-180) return d<.8 or k<s.luk+18/math.max(d,.5) end
	local w,b=dx*ux+dy*uy,dx*uy-dy*ux return w>s.od-.5 and w<s.ro+.5 and math.abs(b)<s.sz+.5
end
local function zle(x,y,za) -- za ile sekund coś tu uderzy (albo nil)
	local naj=nil
	local function m(t) if t<za and (not naj or t<naj) then naj=t end end
	for _,s in Be.strefy do if s.dmg and s.dmg>0 and s.t>REAK and wS(s,x,y) then m(s.dl-s.t) end end
	for _,f in Be.fale do local d=math.sqrt((x-f.x)^2+(y-f.y)^2) if d>f.r-.6 and d<f.ro and (not f.luk or math.abs((math.deg(math.atan2(y-f.y,x-f.x))+90-f.rot+180)%360-180)<f.luk+6) then m(math.max(0,(d-f.r-.6)/f.v)) end end
	for _,p in Be.poc do if not p.X0 and not p.stoi and (p.dmg or 0)>0 then for t=0,.4,.08 do if (p.x+p.vx*t-x)^2+(p.y+p.vy*t-y)^2<((p.r or .84)+.5)^2 then m(t) break end end end end
	for _,k in Be.kal do if (k.x-x)^2+(k.y-y)^2<k.ro^2 then m(.15) end end
	for _,q in Be.prom do if q.dz then local c,s=math.cos(q.a),math.sin(q.a) local dx,dy=x-q.x,y-q.y local u=dx*c+dy*s if u>-1 and u<q.dz+1 and math.abs(dy*c-dx*s)<q.sz+.7 then m(math.max(0,q.uprz-q.t)) end end end
	return naj
end
local function idz_(ux,uy) joyv=Vector2.new((ux+uy)*Q,-(uy-ux)*Q) end
local turlal=0
local function bot(cel,okno)
	local x,y=kot.x,kot.y
	local dx,dy=cel.x-x,cel.y-y local d=math.max(.1,math.sqrt(dx*dx+dy*dy))
	local t=zle(x,y,.75)
	if kot.hp<kot.mhp*.45 then pij("hp") end
	if kot.mp<20 then pij("mp") end
	if t then
		local naj,bx,by=-1e9,0,0
		for i=0,15 do local a=i*math.pi/8 local ux,uy=math.cos(a),math.sin(a)
			local w=0
			for _,r in {1.5,3,4.5} do local px,py=x+ux*r,y+uy*r if wysokie(px,py) then w-=6 end local z=zle(px,py,.9) if not z then w+=2 elseif r>4 then w-=2 end end
			w-=math.abs(math.sqrt((x+ux*4-cel.x)^2+(y+uy*4-cel.y)^2)-4)*.12
			if w>naj then naj,bx,by=w,ux,uy end
		end
		idz_(bx,by)
		if t<.3 then czasu(.017) zryw() turlal+=1 end
		return
	end
	if UM_ and d<7 then for i=1,4 do local id=Um.wSlocie(i) if id and (kot.cd[id] or 0)<=0 and kot.mp>=Um.koszt(id) then kot.rot=kat(dx,dy) czaruj(i) break end end end
	if okno or d<cel.r+2.4 then
		if d>cel.r+1.9 then idz_(dx/d,dy/d) else idz_(0,0) joyv=Vector2.zero atakuj() end
	else idz_(dx/d,dy/d) end
end
przenies(KRAJ_) Mi.wszedl() trybProbny() kot.lvl, kot.exp, Po.lvl = 1, 0, 1
while kot.lvl < LV_ do kot.exp = math.max(kot.exp, potrzeba()) awans() end
Po.punkty = @DRZ and LV_ or 0
for i, e in Po.WEZ do if e.kl and e.br == "miecz" then Po.kupuj(i) break end end
for _ = 1, 200 do local i = Po.polec() if not i or not Po.kupuj(i) then break end end
Po.licz() kot.hp, kot.mp, kot.os = kot.mhp, kot.mmp, Po.S.mos
_szyb = true czasu(6)
if UM_ then WS:SetAttribute("Daj", "umie:wir:10 umie:fala:8 umie:skok:8 umie:szarza:8") czasu(.2) end
print("KOT lv", kot.lvl, "dmg", math.floor(S.amin), math.floor(S.amax), "tempo", S.tempo, "hp", kot.mhp, "red", S.red)
local t, utr, ph, uderz, ulecz, stx, sty, krok, gdzie = 0, 0, kot.hp + kot.os, 0, 0, 0, 0, 0, 0
local function zywe() local n = 0 for _, w in wrogowie do if w.hp > 0 and not w.bt.boss then n += 1 end end return n end
local zyje0, walka = zywe(), 0
while t < 75 do
	local cel, naj = nil, 1e9
	for _, w in wrogowie do if w.hp > 0 and not w.bt.boss and not w.pod then local d = (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 if d < naj then naj, cel = d, w end end end
	if not cel then break end
	if naj > 200 then kot.x, kot.y = wolne(cel.x + 9, cel.y + 6) end
	bot(cel, false) czasu(.05) t += .05 krok += 1
	if naj < 60 then walka += .05 end
	if krok % 30 == 0 then if (kot.x - stx) ^ 2 + (kot.y - sty) ^ 2 < .5 and naj > 9 then kot.x, kot.y = wolne(cel.x + 2, cel.y + 2) end stx, sty = kot.x, kot.y end
	local h = kot.hp + kot.os
	if h < ph - 3 then utr += ph - h uderz += 1 end
	if kot.hp < kot.mhp * .25 then ulecz += 1 kot.hp = kot.mhp MIK.hp.n = 3 h = kot.hp + kot.os end
	ph = h
end
print("CZAS", math.floor(t), "w walce", math.floor(walka), "pokonane", zyje0 - zywe(), "z", zyje0, "utracone", math.floor(utr), "ciosów", uderz, "uratowany", ulecz, "turli", turlal)
_szyb = false kl(0, 0, O.FW, O.FH) return gotowe(1)
