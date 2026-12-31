--!native
--!optimize 2
-- Boss wydm: THE GREAT GRUMBLE, czerw piaskowy, któremu ciągle ktoś chodzi po suficie. Prawie cały czas siedzi pod piaskiem, a jego długie ciało samo zmienia arenę: łuk, pierścień, wał, studnia.
-- Tu jest walka, wejście na arenę, śmierć i rysowanie długiego ciała (Bo.cialo). Obrazki są w Pus1c.luau.
-- Od początku: kłapnięcie spod ziemi, skok łukiem, pierścień, kule piasku i wielkie dmuchnięcie. Od 66% życia: paszcza-wir i ogon udający głowę. Od 33%: rytm ogona i tunele, w których sam się zaplątuje.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus1c)
local Bo = { T = {}, RU = {}, POC = {}, W = W }
for k, f in W.POC do Bo.POC[k] = f end
local sin, cos, abs, pi, max, min, floor, sqrt, rad, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad, math.deg
local g = Random.new()
local PIA, PIJ, PIC = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac
local PYL = { PIA, PIJ, PIC, PAL.p1cien }
local PROMIEN = 13 -- tyle klocków od środka arena jest na pewno pusta

Bo.T = {
	p1czerw = { n = "THE GREAT GRUMBLE", hp = 130000, bije = 3.3, exp = 290, zl = { 460, 610 }, r = 1.9, wys = 7, pas = 9.4, prog = 38, hoj = 6, od = 34, odr = 0, panc = 28, zyw = 20, boss = true, dud = true, kol = { PAL.p1plat, PAL.p1platj, PAL.p1brzuch, PIA } },
	p1bum = { n = "BOOM CACTUS", hp = 40, exp = 0, zl = { 0, 0 }, r = .8, wys = 2.4, pas = 3, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, stoi_ = true, kol = { PAL.p1kaktus, PAL.p1kaktusj, PAL.p1kwiat } },
}
Bo.STANY = { "p1gora", "p1nurek", "p1jedzie", "p1sunie", "p1klap", "p1luk", "p1zad", "p1krag", "p1supelek", "p1kule", "p1wdech", "p1dmucha", "p1wir", "p1czka", "p1dwie", "p1gryzie", "p1rytm", "p1pada", "p1supel", "p1wezel", "p1stoi" }

-- ---------- kształty ciała: te same u wszystkich graczy, bo liczą się z pocisku-znacznika ----------
local LOT, WYS, ODST, DLUG = .95, 6.4, 1.42, 13 -- skok: ile trwa lot głowy, jak wysoko, co ile klocków pierścień, ile pierścieni
Bo.LOT = LOT
local function kat(x, y) return deg(math.atan2(x, -y)) end
local KROKI = { 1.15, 2, 2.85 } -- kiedy pierścień się zaciska
local PROM = { 6.9, 5.2, 3.5, 1.9 }
-- promień pierścienia w chwili t; p.X0 = o ile szybciej
local function zacisk(p)
	local t = p.t * (p.X0 or 1)
	local r = PROM[1]
	for i, k in KROKI do if t > k then local e = min(1, (t - k) / .16) r = PROM[i] + (PROM[i + 1] - PROM[i]) * e end end
	return r, t
end
Bo.zacisk = zacisk
local ODDECH = 21 -- zasięg dmuchnięcia
-- czy punkt leży w cieniu któregoś kopczyka, patrząc od głowy w wx, wy
local function wCieniu(poc, wx, wy, x, y)
	for _, p in poc do
		if p.typ == "p1kopiec" and p.t < p.dl then
			local kx, ky = p.x - wx, p.y - wy local r = max(.1, sqrt(kx * kx + ky * ky))
			local u, b = ((x - wx) * kx + (y - wy) * ky) / r, abs((x - wx) * ky - (y - wy) * kx) / r
			if u > r - .8 and u < r + 7 and b < 2 then return true end
		end
	end
	return false
end
local PRZERWA = 34 -- połowa przerwy między głową a ogonem, w stopniach
local function sz16(r) return floor(r / 22.5 + .5) % 16 end
local d_, z_ = nil, nil -- dodaj i duszek z bieżącej klatki
local function poloz(k, f, x, y, z, ...) d_(z_(k, f, ...), { x = x, y = y }, z or 0) end
local function lot(x, y, z, rot, poch, co, nr)
	local r, k = sz16(rot), poch < 32 and 0 or poch < 70 and 1 or poch < 110 and 2 or poch < 148 and 3 or 4
	if co == 0 then poloz(`p1lotg{r}{k}`, W.lotg, x, y, z, r * 22.5, k, 1) elseif co == 2 then poloz(`p1lotk{r}{k}`, W.lotk, x, y, z, r * 22.5, k) else poloz(`p1lot{r}{k}{nr % 2}`, W.lot, x, y, z, r * 22.5, k, nr % 2) end
end
local function garb(x, y, rot, k, nr, z) local r = sz16(rot) poloz(`p1garb{r}{k}{nr % 2}`, W.garb, x, y, z or 0, r * 22.5, k, nr % 2) end
local function lej(x, y, czas) local f = floor(czas * 9) % 3 poloz("p1lej" .. f, W.lej, x, y, 0, f) end
local RYS = {}
-- łuk przez pół areny: głowa z przodu, za nią pierścienie jeden za drugim, na końcu grzechotka
function RYS.p1luk(p, czas)
	local dx, dy = p.X - p.x, p.Y - p.y
	local D = max(.1, sqrt(dx * dx + dy * dy)) local rot = kat(dx, dy)
	local e, wid = p.t / LOT, false
	for i = 0, DLUG do
		if e > .015 and e < .985 then
			wid = true
			lot(p.x + dx * e, p.y + dy * e, WYS * 4 * e * (1 - e) + .3, rot, deg(math.atan2(D, WYS * 4 * (1 - 2 * e))), i == 0 and 0 or i == DLUG and 2 or 1, i)
		end
		e -= (i == 0 and 1.8 or ODST) / sqrt(D * D + (WYS * 4 * (1 - 2 * min(1, max(0, e)))) ^ 2)
	end
	if e < .1 or wid then lej(p.x, p.y, czas) end
	if p.t > LOT * .85 then lej(p.X, p.Y, czas) end
end
-- pierścień: X = kąt przerwy, Y = w którą stronę patrzy głowa
function RYS.p1krag(p, czas)
	local r, t = zacisk(p)
	local st = p.Y or 1
	local ile = 360 - 2 * PRZERWA
	local n = max(3, floor(rad(ile) * r / ODST))
	local wyl = min(1, t / .55) -- ciało wypełza po kolei, od ogona do głowy
	local kon = p.dl - p.t < .3 and (p.dl - p.t) / .3 or 1
	local mruga = 0
	for i, k in KROKI do if t > k - .3 and t < k then mruga = sin(t * 40) * .1 end end
	for i = 0, n do
		local u = i / n
		if u <= wyl then
			local a = (p.X or 0) + st * (PRZERWA + ile * u)
			local x, y = sin(rad(a)) * (r + mruga), -cos(rad(a)) * (r + mruga)
			local tr = a + st * 90
			if i == n then local q = sz16(tr) poloz(`p1lezg{q}{t % 1 < .5 and 1 or 0}`, W.lezg, p.x + x, p.y + y, -1.2 * (1 - kon), q * 22.5, t % 1 < .5 and 1 or 0)
			elseif i == 0 then local q = sz16(tr) poloz("p1kon" .. q, W.kon, p.x + x, p.y + y, 0, q * 22.5)
			else garb(p.x + x, p.y + y, tr, i < 2 and 2 or i < 4 and 1 or 0, i, .18 * max(0, sin(czas * 7 - i * .8))) end
		end
	end
end
-- tunel: przez chwilę mknie nim ciało, potem zostaje wał spulchnionej ziemi
function RYS.p1tunel(p, czas)
	local dx, dy = p.X - p.x, p.Y - p.y
	local D = max(.1, sqrt(dx * dx + dy * dy)) local rot = kat(dx, dy)
	local cz = min(1, p.t / .32) local kon = min(1, (p.dl - p.t) * 2)
	if p.t < .52 then local q = sz16(rot) poloz(`p1lezg{q}1`, W.lezg, p.x + dx * cz, p.y + dy * cz, p.t < .32 and 0 or (.32 - p.t) * 13, q * 22.5, 1) end
	for i = 0, floor(D / 1.7) do
		local s = i * 1.7
		if s <= D * cz then
			local za = D * p.t / .32 - s
			if za < 12 then garb(p.x + dx * s / D, p.y + dy * s / D, rot, za > 10 and 2 or za > 8 and 1 or 0, i) elseif kon > 0 then poloz("p1wal" .. i % 4, W.wal, p.x + dx * s / D, p.y + dy * s / D, -.4 * (1 - kon), i % 4) end
		end
	end
end
-- wypad: szyja wyciąga się po ziemi od dziury do celu i wraca; Y0 = 1: to ogon w masce
function RYS.p1wypad(p, czas)
	local dx, dy = p.X - p.x, p.Y - p.y
	local D = max(.1, sqrt(dx * dx + dy * dy)) local rot = kat(dx, dy)
	local e = p.t < .13 and p.t / .13 or p.t < p.dl - .3 and 1 or max(0, (p.dl - p.t) / .3)
	local s = D * e
	for i = 0, floor(s / ODST) - 1 do garb(p.x + dx / D * i * ODST, p.y + dy / D * i * ODST, rot, p.Y0 == 1 and (s - i * ODST < 5 and 2 or 1) or 0, i, .2) end
	if p.Y0 == 1 then local q = sz16(rot + 180) poloz("p1kon" .. q, W.kon, p.x + dx / D * s, p.y + dy / D * s, .3, q * 22.5) else local q = sz16(rot) poloz(`p1lezg{q}{1}`, W.lezg, p.x + dx / D * s, p.y + dy / D * s, .1, q * 22.5, 1) end
end
-- ogon w masce: X, Y = gdzie jest kotek w chwili wyjścia
function RYS.p1udaje(p, czas)
	local q = sz16(kat(p.X - p.x, p.Y - p.y)) local f = floor(czas * 6) % 4
	if p.t < p.dl - .25 then poloz(`p1ogonudaje{q}{f}`, W.ogon, p.x, p.y, -7 * max(0, 1 - p.t / .35), q * 22.5, "udaje", f) end
end
local Be_, G_, kot_ = nil, nil, nil
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	d_, z_ = dodaj, duszek
	for _, p in Be_.poc do local f = RYS[p.typ] if f and p.t >= 0 then f(p, czas) end end
end
-- pierścień jest ścianą: kotek nie przejdzie przez ciało, tylko przez przerwę (każdy gracz liczy to dla siebie)
function Bo.krok(dt)
	if not Be_ or kot_.hp <= 0 then return end
	for _, s in Be_.strefy do if s.ro == ODDECH and s.dl - s.t < .12 and s.kto and s.kto.typ == "p1czerw" and wCieniu(Be_.poc, s.x, s.y, kot_.x, kot_.y) then kot_.niet = max(kot_.niet or 0, .25) end end
	if kot_.zz > .6 then return end
	for _, p in Be_.poc do
		if p.typ == "p1kopiec" and p.t < p.dl - .1 then
			local x, y = kot_.x - p.x, kot_.y - p.y local d = sqrt(x * x + y * y)
			if d < 1.35 then if d < .1 then x, y, d = 0, -1, 1 end local v = min(10 * dt, 1.35 - d) G_.rusz(kot_, x / d * v, y / d * v) end
		elseif p.typ == "p1krag" then
			local r, t = zacisk(p)
			local x, y = kot_.x - p.x, kot_.y - p.y
			local d = sqrt(x * x + y * y)
			if t > .5 and d > .3 and abs(d - r) < 1.25 and abs((kat(x, y) - (p.X or 0) + 180) % 360 - 180) > PRZERWA - 4 then
				local v = (d < r and -1 or 1) * min(9 * dt, 1.25 - abs(d - r))
				G_.rusz(kot_, x / d * v, y / d * v)
			end
		end
	end
end
-- znaki na ziemi, których nie ma żaden inny boss
local cPAP, cZLO, cJAS, cCIE, cTUS = R.u32(R.hx(PAL.papier)), R.u32(R.hx(PAL.zloto)), R.u32(R.hx(PIJ)), R.u32(R.hx(PAL.p1cien)), R.u32(R.hx(PAL.tusz))
local cBEZ = R.u32(R.hx(PAL.pturkusj))
function Bo.podloga(ekran, O)
	if not Be_ then return end
	local cz = G_.czas()
	for _, s in Be_.strefy do
		if s.ro == ODDECH and s.kto and s.kto.typ == "p1czerw" then -- za kopczykami widać bezpieczne cienie
			for _, p in Be_.poc do if p.typ == "p1kopiec" and p.t < p.dl then local X, Y = ekran(p.x, p.y) O.tor(X, Y, kat(p.x - s.x, p.y - s.y), .6, 6.4, 1.6, 1, cBEZ) end end
		end
		if s.zeby then -- szczęki: białe zęby zbiegają się do środka
			local X, Y = ekran(s.x, s.y) local e = s.t / s.dl
			for i = 0, 7 do O.luk(X, Y, i * 45 + 10, 8, s.ro * (1 - .55 * e), s.ro, 1, cPAP) end
		end
	end
	for _, p in Be_.poc do
		if p.typ == "p1luk" and p.t < LOT * 1.6 then
			-- cień lecącego ciała
			local X, Y = ekran(p.x, p.y) local D = sqrt((p.X - p.x) ^ 2 + (p.Y - p.y) ^ 2)
			O.tor(X, Y, kat(p.X - p.x, p.Y - p.y), 0, D * min(1, p.t / LOT), .9, .99, cCIE)
		elseif p.typ == "p1krag" then
			-- przerwa świeci: tędy się ucieka
			local r, t = zacisk(p) local X, Y = ekran(p.x, p.y)
			if t < KROKI[3] + .1 then O.luk(X, Y, p.X or 0, PRZERWA - 8, max(.5, r - 1.6), r + 2 + sin(cz * 8) * .4, 1, cBEZ) end
		elseif p.typ == "p1kopiec" and p.t < p.dl then
			local X, Y = ekran(p.x, p.y) O.krag(X, Y, 1.9, 0, cCIE)
		end
	end
	for _, w in G_.wrogowie do
		if w.typ == "p1czerw" and w.hp > 0 and w.stan == "p1wir" then
			-- piasek kręci się do środka: cztery ramiona wiru
			local X, Y = ekran(w.x, w.y)
			for i = 0, 3 do for k = 0, 6 do local a = rad(i * 90 + cz * 150 - k * 24) local ro = 4.9 + k * 1.7 local X, Y = ekran(w.x + sin(a) * ro, w.y - cos(a) * ro) O.tor(X, Y, deg(a) + 104, -.7 - k * .22, .7 + k * .22, .34, 1, k % 2 == 0 and cJAS or cCIE) end end
		end
	end
end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, gonKota, nowyStan, sila, los, sypnij, przywolaj = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij, N.przywolaj
	local cP = R.u32(R.hx(PIC))
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0 } w.wol = m end return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function brzeg(x, y, a, za) local u, v = G.kier(a) local n = 0 while n < za and not G.wysokie(x + u * (n + 1.2), y + v * (n + 1.2)) do n += .5 end return n end
	-- punkt na arenie: nie dalej niż r od środka i nie w ścianie
	local function naArenie(w, x, y, r) r = r or 16 local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function wynurz(w, moc) w.pod = nil sypnij(w.x, w.y, 2.4, 22, PYL, 8) G.wstrzas(moc or 4) end
	-- po ataku głowa zostaje na wierzchu: czas na bicie
	local function gora(w, ile) w.pod = nil w.gl = 0 mozg(w).okno = ile stan(w, "p1gora") end
	-- pod piaskiem do punktu, potem stan po
	local function jedz(w, x, y, po) local m = mozg(w) m.cx, m.cy, m.po = x, y, po w.pod = true stan(w, "p1jedzie") end
	local function kasuj(w, typ) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and v.typ == typ then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, .8, 8, PYL, 5) end end end

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		-- co drugi ruch to zwykłe kłapanie, a między nim wielkie ataki, nigdy dwa razy z rzędu ten sam
		if m.nr % 2 == 1 then return "p1klap" end
		local l = {}
		local function daj(n, ile) if m.ost ~= n and m.ost2 ~= n then for _ = 1, ile do table.insert(l, n) end end end
		daj("p1luk", 3) daj("p1krag", 3) daj("p1kule", 3)
		if fa > 1 then daj("p1wir", 4) daj("p1dwie", 4) end
		if fa > 2 then daj("p1rytm", 5) daj("p1supel", 5) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end

	-- ---------- głowa na wierzchu i nurkowanie ----------
	function ATAK.p1gora(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 130 * dt)
		if w.t > (mozg(w).okno or 1.5) then stan(w, "p1nurek") end
	end
	function ATAK.p1nurek(w, dt, dx, dy, d, fa)
		w.gl = max(0, (w.t - .3) / .22)
		if not w.bum then w.bum = true G.dzwiek("szur", .8, .6) end
		if w.t > .52 then sypnij(w.x, w.y, 2, 14, PYL, 5) w.gl = 0 w.pod = true local n = wybierz(w, fa) ZACZNIJ[n](w, fa, dx, dy, d) end
	end
	function ATAK.p1jedzie(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		w.pod = true
		local x, y = m.cx - w.x, m.cy - w.y
		local r = sqrt(x * x + y * y)
		if r > .3 then local v = min(r, 19 * dt) w.x += x / r * v w.y += y / r * v end
		if g:NextNumber() < dt * 20 then G.kostka(w.x + los(-1, 1), w.y + los(-1, 1), .3, PYL[g:NextInteger(1, 4)], 4) end
		if r < .5 or w.t > 1.3 then w.x, w.y = m.cx, m.cy stan(w, m.po) end
	end

	-- ---------- 1. kłapnięcie spod ziemi: zwykły atak ----------
	function ZACZNIJ.p1klap(w, fa) mozg(w).kl = ({ 2, 3, 3 })[fa] w.pod = true stan(w, "p1sunie") end
	function ATAK.p1sunie(w, dt, dx, dy, d, fa)
		w.pod = true
		w.rot = G.cel(w, dx, dy)
		local X, Y = dx + G.zx(w, .6), dy + G.zy(w, .6)
		if d > .5 then gonKota(w, X, Y, 10 + fa, dt) end
		if g:NextNumber() < dt * 26 then G.kostka(w.x + los(-1, 1), w.y + los(-1, 1), .3, PYL[g:NextInteger(1, 4)], 4) end
		if w.t > .3 and d < 1.4 or w.t > 1.5 then
			w.x, w.y = naArenie(w, w.x, w.y, 17)
			mozg(w).cz = mozg(w).kl == 1 and fa > 1 and los(.62, .95) or ({ .74, .66, .6 })[fa]
			stan(w, "p1klap")
		end
	end
	function ATAK.p1klap(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then
			w.bum = true G.dzwiek("grzeb", .9, .6)
			local s = Be.strefa(w.x, w.y, 3.1, m.cz, sila(w, 25, 30), w, function(X, Y) G.dzwiek("wielkie", .9, 1.1) G.dzwiek("uderzenie", .9, .6) wynurz(w, 5) end)
			s.zeby = true
		end
		if w.t < m.cz then w.pod = true if g:NextNumber() < dt * 40 then G.kostka(w.x + los(-1.6, 1.6), w.y + los(-1.6, 1.6), .3, PYL[g:NextInteger(1, 4)], 5) end return end
		w.pod = nil
		local po = w.t - m.cz
		if m.kl > 1 then if po > .62 then m.kl -= 1 sypnij(w.x, w.y, 2, 12, PYL, 5) w.pod = true stan(w, "p1sunie") end
		elseif po > ({ 2.3, 2, 1.8 })[fa] then stan(w, "p1nurek") end
	end

	-- ---------- 2. skok łukiem: bezpiecznie jest pod środkiem ----------
	local function rozbieg(w)
		-- kotek ma być w połowie drogi, a oba końce na arenie
		local bx, by, cx, cy, naj = w.x, w.y, w.dx, w.dy, -1
		for i = 0, 11 do
			local a = i * 30
			local x, y = naArenie(w, w2(kot.x, kot.y, a, 9)) local X, Y = naArenie(w, w2(kot.x, kot.y, a + 180, 9))
			local v = min((x - kot.x) ^ 2 + (y - kot.y) ^ 2, (X - kot.x) ^ 2 + (Y - kot.y) ^ 2) - ((x - w.x) ^ 2 + (y - w.y) ^ 2) * .04
			if v > naj then naj, bx, by, cx, cy = v, x, y, X, Y end
		end
		return bx, by, cx, cy
	end
	function ZACZNIJ.p1luk(w, fa) local m = mozg(w) m.sk = ({ 1, 2, 2 })[fa] local a, b, c, d = rozbieg(w) m.lx, m.ly = c, d jedz(w, a, b, "p1luk") end
	function ATAK.p1luk(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		local prz = ({ .85, .75, .68 })[fa]
		if not w.bum then
			w.bum = 1 w.pod = true w.rot = G.kat(m.lx - w.x, m.ly - w.y) G.dzwiek("grzeb", 1, .5) G.wstrzas(2)
			Be.strefa(w.x, w.y, 4.4, prz, sila(w, 30, 36), w, function(X, Y) sypnij(X, Y, 3, 34, PYL, 11) G.wstrzas(7) G.dzwiek("wielkie", 1, .7) end)
			Be.strefa(m.lx, m.ly, 5.2, prz + LOT, sila(w, 36, 42), w, function(X, Y) sypnij(X, Y, 3.6, 40, PYL, 11) G.wstrzas(9) G.dzwiek("wielkie", 1, .55) end)
		end
		if w.t > prz and w.bum == 1 then
			w.bum = 2
			table.insert(poc, { typ = "p1luk", x = w.x, y = w.y, z = 0, X = m.lx, Y = m.ly, t = 0, dl = LOT + 1.25, stoi = true, dmg = 0, kto = w })
			G.dzwiek("zryw", 1, .5)
		end
		if w.t > prz + LOT and w.bum == 2 then w.bum = 3 w.x, w.y = m.lx, m.ly end
		if w.t > prz + LOT + ({ .9, .75, .6 })[fa] and w.bum == 3 then
			m.sk -= 1
			if m.sk > 0 then local a, b, c, e = rozbieg(w) m.lx, m.ly = c, e jedz(w, a, b, "p1luk")
			else -- ogon utknął: wierzga, a głowa jest pod ziemią i nic nie widzi
				w.x, w.y = naArenie(w, w.x, w.y, 16) wynurz(w, 3) G.dzwiek("pyk", 1, .6) stan(w, "p1zad")
			end
		end
	end
	function ATAK.p1zad(w, dt, dx, dy, d, fa)
		if g:NextNumber() < dt * 10 then sypnij(w.x, w.y, 1.8, 1, PYL, 5) end
		if w.t > ({ 3, 2.7, 2.4 })[fa] then sypnij(w.x, w.y, 2, 16, PYL, 6) G.dzwiek("pyk", .9, .5) w.pod = true local n = wybierz(w, fa) ZACZNIJ[n](w, fa, dx, dy, d) end
	end

	-- ---------- 3. pierścień: ucieka się przez przerwę między głową a ogonem ----------
	function ZACZNIJ.p1krag(w, fa) w.pod = true w.gl = 0 stan(w, "p1krag") end
	function ATAK.p1krag(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		w.pod = true
		local tem = ({ 1, 1.12, 1.25 })[fa]
		if not w.bum then
			w.bum = 1
			m.kx, m.ky = naArenie(w, kot.x, kot.y, 10)
			m.kr, m.ks = los(0, 360), g:NextInteger(0, 1) * 2 - 1
			m.zc = 0
			w.x, w.y = m.kx, m.ky
			m.pk = { typ = "p1krag", x = m.kx, y = m.ky, z = 0, X = m.kr, Y = m.ks, X0 = tem, t = 0, dl = KROKI[3] / tem + .45, stoi = true, dmg = 0, kto = w }
			table.insert(poc, m.pk)
			sypnij(m.kx, m.ky, 1, 6, PYL, 4) G.dzwiek("szur", 1, .5) G.wstrzas(3)
			local x, y = w2(m.kx, m.ky, m.kr, 5) G.krag(x, y, 2.4, .8, cBEZ)
		end
		w.x, w.y = w2(m.kx, m.ky, m.kr - m.ks * PRZERWA, zacisk(m.pk) + .4)
		-- każde zaciśnięcie zapowiada się dopiero wtedy, gdy poprzednie minęło
		local n = m.zc + 1
		if n <= 3 and w.t * tem > KROKI[n] - .85 then
			m.zc = n
			local dl = KROKI[n] / tem - w.t + .06
			local ost = n == 3
			Be.stozek(m.kx, m.ky, m.kr + 180, ost and 180 or 180 - PRZERWA + 4, PROM[n] + 1.3, dl, ost and sila(w, 38, 44) or sila(w, 27, 32), w, function(X, Y)
				G.dzwiek("uderzenie", 1, .5) G.wstrzas(ost and 8 or 4) for i = 0, 9 do local x, y = w2(X, Y, i * 36, PROM[n + 1] + .8) sypnij(x, y, .6, 2, PYL, 6) end
			end, { od = ost and 0 or max(0, PROM[n + 1] - .2) })
		end
		if w.t > KROKI[3] / tem + .4 then w.x, w.y = naArenie(w, m.kx, m.ky, 15) wynurz(w, 5) G.dzwiek("pyk", 1, .5) stan(w, "p1supelek") end
	end
	-- ściska samego siebie, aż mu się kręci w głowie
	function ATAK.p1supelek(w, dt, dx, dy, d, fa) if w.t > ({ 2.8, 2.5, 2.2 })[fa] then stan(w, "p1nurek") end end

	-- ---------- 4. kule piasku i wielkie dmuchnięcie: chowa się za kopczykiem ----------
	function ZACZNIJ.p1kule(w, fa)
		local a = G.kat(w.dx - kot.x, w.dy - kot.y) + los(-40, 40)
		local x, y = naArenie(w, w2(kot.x, kot.y, a, 10.5)) jedz(w, x, y, "p1kule")
	end
	function ATAK.p1kule(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then w.bum = true wynurz(w) G.dzwiek("grzeb", .9, .8) w.rot = G.cel(w, dx, dy) w.ileS = 0 m.ba = w.rot end
		w.gl = max(0, 1 - w.t / .3)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local n = 3 + fa
		if w.ileS < n and w.t > .7 + w.ileS * .3 then
			w.ileS += 1
			local i = w.ileS
			local X, Y
			if i == 1 then X, Y = kot.x, kot.y else X, Y = w2(w.x, w.y, m.ba + ({ 0, 34, -34, 64, -64, 12 })[i], los(7, 10.5)) end
			X, Y = naArenie(w, X, Y, 16)
			table.insert(poc, { typ = "p1kula", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95 })
			G.dzwiek("strzal", .8, .5)
			Be.strefa(X, Y, 2, .95, sila(w, 24, 29), w, function(x, y)
				sypnij(x, y, 1.6, 14, PYL, 6) G.dzwiek("rozpad", .6, .7) G.wstrzas(2)
				table.insert(poc, { typ = "p1kopiec", x = x, y = y, z = 0, t = 0, dl = 6.5, stoi = true, dmg = 0, kto = w, fr = function() return 0 end })
			end)
		end
		if w.t > .7 + n * .3 + 1 then w.ileS = nil stan(w, "p1wdech") end
	end
	function ATAK.p1wdech(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		local dl = ({ 1.9, 1.7, 1.55 })[fa]
		if not w.bum then
			-- uderza w całą arenę naraz, a schować się można tylko za kopczykiem (cienie liczy wCieniu, każdy gracz u siebie)
			w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("ogien", .9, .4)
			Be.stozek(w.x, w.y, 0, 180, ODDECH, dl, sila(w, 40, 46), w, nil)
		end
		if g:NextNumber() < dt * 60 then local x, y = w2(w.x, w.y, w.rot + los(-70, 70), los(5, 13)) G.kostka(x, y, los(.3, 2), PYL[g:NextInteger(1, 4)], 2) end
		if w.t > dl then stan(w, "p1dmucha") G.dzwiek("wielkie", 1, .5) G.dzwiek("ogien", 1, .5) G.wstrzas(8) end
	end
	function ATAK.p1dmucha(w, dt, dx, dy, d, fa)
		w.rot += dt * 440 -- kręci głową dookoła, żeby nikogo nie pominąć
		if w.t < .8 then for _ = 1, 2 do local x, y = w2(w.x, w.y, w.rot + los(-30, 30), los(3, 19)) G.kostka(x, y, los(.2, 2.4), PYL[g:NextInteger(1, 4)], 7) end end
		if w.t > .9 then gora(w, ({ 1.7, 1.5, 1.2 })[fa]) end
	end

	-- ---------- 5. paszcza-wir: wciąga wszystko, także wybuchowy kaktus ----------
	function ZACZNIJ.p1wir(w, fa) jedz(w, w.dx, w.dy, "p1wir") end
	function ATAK.p1wir(w, dt, dx, dy, d, fa)
		local CALY = 7.2
		if not w.bum then
			w.bum = true w.ileS = 0 w.kes = 0 wynurz(w, 7) w.gl = 0 G.dzwiek("wielkie", 1, .45) G.dzwiek("chaos", .7, .4)
			Be.ciag(w.x, w.y, 20, 6 + fa * .3, CALY - .4, w)
			kasuj(w, "p1bum")
			local a0 = los(0, 360)
			for i = 0, 2 do local v = przywolaj(w, 1, "p1bum") if v then v.x, v.y = naArenie(w, w2(w.x, w.y, a0 + i * 120, 8.6)) v.dx, v.dy, v.jalowy = v.x, v.y, true end end
		end
		-- przy samych zębach gryzie co chwilę
		if w.t > .5 + w.kes * .95 and w.t < CALY - 1 then w.kes += 1 Be.strefa(w.x, w.y, 3.7, .9, sila(w, 28, 34), w, function(X, Y) G.dzwiek("uderzenie", .7, .8) G.wstrzas(2) end) end
		if g:NextNumber() < dt * 50 then local a, r = los(0, 360), los(5, 15) local x, y = w2(w.x, w.y, a, r) G.kostka(x, y, .3, PYL[g:NextInteger(1, 4)], 3) end
		-- co jakiś czas odbija mu się wszystkim, co wciągnął: wachlarz z dziurą
		if w.ileS < 3 and w.t > 1.7 + w.ileS * 1.75 then
			w.ileS += 1
			local a0, n, dz = G.cel(w, dx, dy), 6 + fa, g:NextInteger(-2, 2)
			G.dzwiek("pyk", 1, .4) G.wstrzas(4) sypnij(w.x, w.y, 2.4, 20, PYL, 10)
			for i = -n, n do if abs(i - dz) > 1 then
				local u, v = G.kier(a0 + i * 13)
				table.insert(poc, { typ = i % 3 == 0 and "p1kolo" or "p1gnat", x = w.x + u * 3, y = w.y + v * 3, z = .8, vx = u * 8.6, vy = v * 8.6, t = 0, dl = 2.1, r = .85, dmg = sila(w, 21, 26), kto = w })
			end end
		end
		if w.t > CALY then w.ileS, w.kes = nil, nil kasuj(w, "p1bum") gora(w, 1.6) end
	end
	-- kaktus ścięty: leci prosto do paszczy
	function Bo.sciety(v)
		local w = v.pan
		if not w or w.hp <= 0 or w.stan ~= "p1wir" or G.gosc and G.gosc() then return end
		table.insert(poc, { typ = "p1kakt", x = v.x, y = v.y, z = 1, X0 = v.x, Y0 = v.y, X = w.x, Y = w.y, t = 0, dl = .65, po = function(x, y)
			if w.hp <= 0 or w.stan ~= "p1wir" then return end
			G.dzwiek("wybuch", 1, .7) G.wstrzas(10) sypnij(x, y, 2.4, 40, { PAL.p1kaktus, PAL.p1kwiat, PAL.zloto, PIJ, PAL.latarnia }, 12)
			for i = #Be.cia, 1, -1 do if Be.cia[i].kto == w then table.remove(Be.cia, i) end end
			for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end
			w.ileS, w.kes = nil, nil kasuj(w, "p1bum") stan(w, "p1czka")
		end })
		G.dzwiek("rzut", 1, .7)
	end
	function ATAK.p1czka(w, dt, dx, dy, d, fa)
		local n = floor(w.t / .7) if n ~= w.kes then w.kes = n G.dzwiek("pyk", 1, .5 + n % 2 * .2) sypnij(w.x, w.y, 1.6, 6, { PAL.latarnia, PAL.stal, PIJ }, 6) end
		if w.t > 5 then w.kes = nil stan(w, "p1nurek") end
	end

	-- ---------- 6. dwie głowy naraz: jedna jest z deski ----------
	function ZACZNIJ.p1dwie(w, fa)
		local m = mozg(w) local a, b, c, d = rozbieg(w)
		m.ox, m.oy = c, d jedz(w, a, b, "p1dwie")
	end
	function ATAK.p1dwie(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then
			w.bum = 0 wynurz(w, 5) w.rot = G.cel(w, dx, dy) G.dzwiek("grzeb", 1, .6)
			m.ile = fa > 2 and 4 or 3 m.kto = g:NextInteger(0, 1)
			sypnij(m.ox, m.oy, 2.2, 20, PYL, 8)
			table.insert(poc, { typ = "p1udaje", x = m.ox, y = m.oy, z = 0, X = kot.x, Y = kot.y, t = 0, dl = .7 + m.ile * .8 + .75, stoi = true, dmg = 0, kto = w })
		end
		w.gl = max(0, 1 - w.t / .3)
		-- wypady na zmianę, raz głowa, raz ogon; każdy celuje na nowo
		if w.bum < m.ile and w.t > .55 + w.bum * .8 then
			local ogon = (w.bum + m.kto) % 2 == 1
			w.bum += 1
			local x, y = w.x, w.y if ogon then x, y = m.ox, m.oy end
			local a = G.kat(kot.x - x, kot.y - y) local n = max(4, min(15, brzeg(x, y, a, 15)))
			if not ogon then w.rot = a end
			local X, Y = w2(x, y, a, n)
			Be.pas(x, y, a, n + 1.2, ogon and 1.25 or 1.7, .8, ogon and sila(w, 26, 31) or sila(w, 34, 40), w, function()
				table.insert(poc, { typ = "p1wypad", x = x, y = y, z = 0, X = X, Y = Y, Y0 = ogon and 1 or 0, t = 0, dl = .62, stoi = true, dmg = 0, kto = w })
				G.dzwiek("zryw", 1, ogon and .9 or .55) G.wstrzas(4) for i = 1, 5 do local u, v = w2(x, y, a, n * i / 5) sypnij(u, v, .8, 3, PYL, 6) end
			end)
		end
		if w.t > .55 + m.ile * .8 + .85 then G.dzwiek("uderzenie", 1, .7) G.dzwiek("pisk", .8, .4) sypnij(w.x, w.y, 2, 14, PYL, 6) w.gl = 0 stan(w, "p1gryzie") end
	end
	-- z rozpędu ugryzł własny ogon
	function ATAK.p1gryzie(w, dt, dx, dy, d, fa) if w.t > ({ 3, 2.8, 2.4 })[fa] then stan(w, "p1nurek") end end

	-- ---------- 7. rytm ogona: raz w lewo, raz w prawo, raz w lewo, DWA dookoła ----------
	function ZACZNIJ.p1rytm(w, fa)
		local x, y = naArenie(w, w2(kot.x, kot.y, G.kat(w.dx - kot.x, w.dy - kot.y), 5.5)) jedz(w, x, y, "p1rytm")
	end
	local TAKT = .8
	function ATAK.p1rytm(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then w.bum = 0 wynurz(w, 5) m.os = G.cel(w, dx, dy) m.st = g:NextInteger(0, 1) * 2 - 1 w.rot = m.os end
		w.gl = max(0, 1 - w.t / .3)
		-- takt: trzy uderzenia w połówki i jedno w całość; drugi takt odbity w lustrze
		local n = w.bum
		if n < 8 and w.t > .4 + n * TAKT then
			w.bum += 1
			local q, s = n % 4, n < 4 and m.st or -m.st
			if q == 0 then m.os = G.cel(w, dx, dy) end
			if q < 3 then
				local bok = q % 2 == 0 and s or -s
				w.rot = m.os
				Be.stozek(w.x, w.y, m.os + bok * 90, 88, 11, TAKT, sila(w, 25, 30), w, function(X, Y) G.dzwiek("wielkie", .8, .9 + q * .12) G.wstrzas(4) for i = 2, 9, 2 do local x, y = w2(X, Y, m.os + bok * 70, i) sypnij(x, y, .8, 3, PYL, 6) end end, { od = 1 })
			else G.dzwiek("wezel", 1, .6) end
		end
		if n > 0 and n % 4 == 0 and m.dwa ~= n and w.t > .4 + n * TAKT then m.dwa = n end
		if (w.bum == 4 or w.bum == 8) and w.t > .4 + w.bum * TAKT - .06 and m.fal ~= w.bum then
			m.fal = w.bum G.dzwiek("wielkie", 1, .5) G.wstrzas(8) sypnij(w.x, w.y, 2.4, 24, PYL, 9)
			Be.fala(w.x, w.y, 1.2, 15, 10, sila(w, 26, 31), w)
		end
		if w.t > .4 + 8 * TAKT + .35 then m.fal, m.dwa = nil, nil w.gl = 0 stan(w, "p1pada") G.dzwiek("cialo", 1, .5) sypnij(w.x, w.y, 2, 14, PYL, 5) end
	end
	function ATAK.p1pada(w, dt, dx, dy, d, fa) if w.t > 2.6 then sypnij(w.x, w.y, 2, 14, PYL, 5) w.pod = true local n = wybierz(w, fa) ZACZNIJ[n](w, fa, dx, dy, d) end end

	-- ---------- 8. tunele przez całą arenę, aż się zaplącze ----------
	function ZACZNIJ.p1supel(w, fa) mozg(w).tun = 5 w.pod = true w.gl = 0 stan(w, "p1supel") end
	function ATAK.p1supel(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		w.pod = true
		local prz = m.tun == 5 and .9 or .62
		if not w.bum then
			w.bum = 1
			local a = G.kat(kot.x + G.zx(w, .4) - w.x, kot.y + G.zy(w, .4) - w.y) local n = max(5, min(25, brzeg(w.x, w.y, a, 25)))
			w.rot = a m.tx, m.ty = w2(w.x, w.y, a, n)
			local x0, y0 = w.x, w.y m.sx, m.sy = x0, y0
			Be.pas(x0, y0, a, n, 1.7, prz, sila(w, 29, 35), w, function()
				table.insert(poc, { typ = "p1tunel", x = x0, y = y0, z = 0, X = m.tx, Y = m.ty, t = 0, dl = 6, stoi = true, dmg = 0, kto = w })
				G.dzwiek("przewrot", 1, .5) G.dzwiek("grzeb", 1, .7) G.wstrzas(4)
			end)
		end
		if w.t > prz then local e = min(1, (w.t - prz) / .32) w.x, w.y = m.sx + (m.tx - m.sx) * e, m.sy + (m.ty - m.sy) * e end
		if w.t > prz + .36 then
			w.x, w.y = m.tx, m.ty m.tun -= 1 w.bum = nil
			if m.tun > 0 then stan(w, "p1supel") else jedz(w, w.dx, w.dy, "p1wezel") end
		end
	end
	function ATAK.p1wezel(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true wynurz(w, 9) G.dzwiek("uderzenie", 1, .4) G.dzwiek("pisk", 1, .35) end
		if w.t > 4.6 then sypnij(w.x, w.y, 2.4, 20, PYL, 7) stan(w, "p1nurek") end
	end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		w.gl = max(0, 1 - w.t / .25)
		if not w.bum and w.t > .5 then w.bum = true G.dzwiek("wielkie", 1, .4) G.dzwiek("chaos", .8, .5) G.wstrzas(9) sypnij(w.x, w.y, 3, 34, PYL, 11) Be.ciag(w.x, w.y, 10, -12, .5, w) end
		if w.t > 1.7 then gora(w, .6) end
	end
	-- w tych stanach ciało jest w połowie ataku i nie wolno go przerwać rykiem
	local CZEKA = { p1luk = true, p1krag = true, p1dwie = true, p1supel = true, p1jedzie = true, p1kule = true, p1wdech = true, p1wir = true, p1rytm = true }
	function RU.p1czerw(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.pod, w.ileS, w.kes = nil, nil, nil m.nast, m.ost = fa == 2 and "p1wir" or "p1supel", fa == 2 and "p1wir" or "p1supel" wynurz(w, 6) stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then w.pod = nil return true end
		gora(w, 1)
	end
	-- wybuchowy kaktus tylko stoi i syczy
	function RU.p1bum(w, dt) w.kx, w.ky = 0, 0 w.t += dt if g:NextNumber() < dt * 3 then G.kostka(w.x, w.y, 2.5, PAL.blyskj, 2) end end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "p1bum" then local f = floor(czas * 7) % 2 return duszek("p1bum" .. f, W.bum, f) end
	local f4 = floor(czas * 5) % 4
	local function cz(an, f) return duszek(`p1cz{an}{r}{f}`, W.czerw, r * 22.5, an, f) end
	local function og(an, f) return duszek(`p1ogon{an}{r}{f}`, W.ogon, r * 22.5, an, f) end
	if st == "scena" then
		if w.an == "kopa" then return duszek("p1kopa" .. floor(czas * 10) % 4, W.kopa, floor(czas * 10) % 4) elseif w.an == "pada" then return duszek(`p1czpada{r}{w.fr}`, W.pada, r * 22.5, w.fr) end
		return cz(w.an or "stoi", w.fr or f4)
	elseif w.pod or st == "idzie" then w.kt_ = nil return duszek("p1kopa" .. floor(czas * 10) % 4, W.kopa, floor(czas * 10) % 4)
	elseif st == "p1nurek" then return cz("nurek", min(2, floor(t / .14)))
	elseif st == "p1klap" then
		-- pierwsza chwila po wyjściu z ziemi: szczęki w górę i trzask
		w.kt_ = w.kt_ or t local e = t - w.kt_ if e < 0 then w.kt_ = t e = 0 end
		return cz("klap", e < .05 and 0 or e < .15 and 1 or e < .24 and 2 or 3 + floor(t * 7) % 2)
	elseif st == "p1zad" then return og("macha", floor(t * 9) % 4)
	elseif st == "p1supelek" or st == "oglusz" then return cz("oglusz", f4)
	elseif st == "p1kule" then local e = t - .7 return cz("pluje", e > 0 and e % .3 < .13 and 2 or floor(t * 10) % 2)
	elseif st == "p1wdech" then return cz("wdech", floor(t * 6) % 2)
	elseif st == "p1dmucha" then return cz("dmucha", floor(t * 16) % 2)
	elseif st == "p1wir" then return duszek("p1wir" .. floor(czas * 14) % 8, W.wir, floor(czas * 14) % 8)
	elseif st == "p1czka" then return cz("czka", t % .7 < .3 and 1 or 0)
	elseif st == "p1dwie" then return cz("wola", floor(t * 3) % 2)
	elseif st == "p1gryzie" then return cz("gryzie", f4)
	elseif st == "p1rytm" then
		-- zamach w stronę, w którą zaraz uderzy; ostatnie uderzenie z góry
		local k = (t - .4) / .8 local n = max(0, floor(k)) local e = k - n local q = n % 4
		if k < 0 then return og("gora", 0) end
		if q == 3 then return og(e > .9 and "klepie" or "gora", e > .9 and 0 or floor(t * 12) % 2) end
		if q > 0 and e < .12 then return og("bije", q % 2 == 1 and 2 or 5) end
		return og("bije", (q % 2 == 0 and 0 or 3) + (e > .5 and 1 or 0))
	elseif st == "p1pada" then return og("lezy", floor(t * 4) % 4)
	elseif st == "p1wezel" then return duszek("p1wezel" .. floor(t * 5) % 4, W.wezel, floor(t * 5) % 4)
	elseif st == "ryczy" then return cz("ryczy", floor(t * 14) % 4) end
	return cz("stoi", t % 2.6 > 2.45 and 6 or f4)
end
-- co policzyć zawczasu: głowa, ogon i pierścienie ciała
function Bo.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for f = 0, 3 do d("p1kopa" .. f, W.kopa, f) d("p1wal" .. f, W.wal, f) d("p1wezel" .. f, W.wezel, f) end
	for f = 0, 2 do d("p1lej" .. f, W.lej, f) end for f = 0, 7 do d("p1wir" .. f, W.wir, f) end
	for r = 0, 15 do for nr = 0, 1 do d(`p1garb{r}0{nr}`, W.garb, r * 22.5, 0, nr) end d(`p1garb{r}10`, W.garb, r * 22.5, 1, 0) d(`p1garb{r}20`, W.garb, r * 22.5, 2, 0) d("p1kon" .. r, W.kon, r * 22.5) for o = 0, 1 do d(`p1lezg{r}{o}`, W.lezg, r * 22.5, o) end end
	for r = 0, 15 do
		for k = 0, 4 do d(`p1lotg{r}{k}`, W.lotg, r * 22.5, k, 1) for nr = 0, 1 do d(`p1lot{r}{k}{nr}`, W.lot, r * 22.5, k, nr) end end
		for _, q in { { "stoi", 4 }, { "klap", 5 }, { "nurek", 3 }, { "oglusz", 4 }, { "pluje", 3 }, { "wdech", 2 }, { "dmucha", 2 }, { "ryczy", 4 } } do for f = 0, q[2] - 1 do d(`p1cz{q[1]}{r}{f}`, W.czerw, r * 22.5, q[1], f) end end
		for f = 0, 3 do d(`p1ogonmacha{r}{f}`, W.ogon, r * 22.5, "macha", f) end
	end
end

-- ---------- wejście: garb krąży po arenie, cisza, wybuch piasku, odbija mu się kołem od wozu ----------
local WOZ = { PAL.wieko, PAL.skrzynia, PIJ }
Bo.SCENKA = { dl = 4.6, im = 2.9, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot = "scena", 45
	if t < 1.5 then
		-- krąży coraz ciaśniej
		w.an, w.gl = "kopa", 0 local a, r = t * 5.2, 8 * (1 - t / 1.7) w.x, w.y = w.dx + cos(a) * r, w.dy + sin(a) * r
		if N.raz(floor(t / .14)) then G.dzwiek("grzeb", .5 + t * .3, .7) N.pyl(w.x, w.y, 1.4, 5, PYL, 4) G.wstrzas(1 + t * 2) end
	elseif t < 1.95 then w.x, w.y, w.an = w.dx, w.dy, "kopa" w.gl = min(1, (t - 1.5) / .25) if N.raz("cisza") then G.dzwiek("szur", .5, .5) end
	elseif t < 2.75 then
		w.x, w.y = w.dx, w.dy w.gl = max(0, 1 - (t - 1.95) / .16) w.an, w.fr = t < 2.12 and "klap" or "ryczy", t < 2.12 and 1 or floor(t * 14) % 4
		if N.raz("bum") then G.dzwiek("wielkie", 1, .5) G.dzwiek("wybuch", .7, .6) G.wstrzas(12) G.krag(w.x, w.y, 7, .7) N.pyl(w.x, w.y, 3.4, 60, PYL, 13, 4) end
	elseif t < 3.5 then
		w.an, w.fr, w.gl = "klap", 3 + floor(t * 7) % 2, 0 -- żuje
		if N.raz("zuje") then G.dzwiek("rozpad", .7, .8) end
	elseif t < 3.75 then
		w.an, w.fr = "pluje", 2
		if N.raz("bek") then
			G.dzwiek("pyk", 1, .35) G.wstrzas(4) N.pyl(w.x + 1.4, w.y - 1.4, 1, 12, WOZ, 8, 4)
			table.insert(G.poc(), { wy = true, typ = "p1kolo", x = w.x, y = w.y, z = 5, X0 = w.x + 1.5, Y0 = w.y - 1.5, X = w.x + 6, Y = w.y - 7, t = 0, dl = .9, dmg = 0 })
		end
	else w.an, w.fr = "stoi", t > 4.2 and t < 4.35 and 6 or floor(t * 5) % 4 if N.raz("mru") then G.dzwiek("chaos", .6, .45) end end
end }

-- ---------- pokonany: czkawka oddaje wszystko, co połknął, a ciało składa się jak harmonijka ----------
Bo.PADA = { dl = 4.6, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.gl, w.pod, w.x, w.y = "scena", 45, 0, 0, nil, w.sx, w.sy
	if t < 1.7 then
		-- trzy czknięcia: koło, but-kość, kaktus
		local n, e = floor(t / .56), t % .56
		w.an, w.fr = "czka", e < .3 and 0 or 1
		if e > .3 and n < 3 and N.raz("cz" .. n) then
			G.dzwiek("pyk", 1, .4 + n * .1) G.wstrzas(4 + n) N.pyl(w.x + 1.4, w.y - 1.4, 1, 14, WOZ, 8, 4)
			for i = -1, 1 do local a = (i * 40 + n * 25) * pi / 180 table.insert(G.poc(), { wy = true, typ = ({ "p1kolo", "p1gnat", "p1kula" })[(n + i) % 3 + 1], x = w.x, y = w.y, z = 5, X0 = w.x + 1.2, Y0 = w.y - 1.2, X = w.x + sin(a + .8) * 8, Y = w.y - cos(a + .8) * 8, t = 0, dl = .9, dmg = 0 }) end
		end
	else
		local f = min(7, floor((t - 1.7) / .23))
		w.an, w.fr = "pada", f
		if N.raz("h" .. f) and t < 3.5 then G.dzwiek("karton", .9, 1.1 - f * .09) G.wstrzas(2 + f * .6) N.pyl(w.x, w.y, 2.4, 12, PYL, 6) end
		if f == 7 and N.raz("lup") then G.dzwiek("wielkie", 1, .5) G.dzwiek("cialo", 1, .4) G.wstrzas(9) N.pyl(w.x, w.y, 3.2, 40, PYL, 9) end
		if t > 3.95 then w.gl = min(1, (t - 3.95) / .6) * .5 if N.raz("zap") then G.dzwiek("szur", 1, .5) N.pyl(w.x, w.y, 2.6, 24, PYL, 5) end end
	end
end }
return Bo
