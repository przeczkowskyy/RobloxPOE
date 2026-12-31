--!native
--!optimize 2
-- LADY FENNEC BIG-EARS, dama, która nie widzi, ale słyszy wszystko. Walka, wejście na arenę i śmierć; wygląd jest w Pus1p2c.luau.
-- Pomysł: bieg i ciosy hałasują (miernik wokół łap kotka), a ona nurkuje głową w dół tam, gdzie było najgłośniej. Uderzony dzwon jest głośniejszy od kotka: wpada prosto w niego.
-- Od początku: klaśnięcie uszami, nasłuch i nurkowanie, echo jak sonar, cyrk pcheł. Od 66% życia: aria (piasek układa się w figury, spokojne są tylko jasne linie). Od 33%: kokon z uszu, który oddaje cały zebrany hałas.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus1p2c)
local Bo = { T = {}, RU = {}, POC = W.POC, W = W }
local sin, cos, abs, pi, max, min, floor, sqrt, rad, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad, math.deg
local g = Random.new()
local PIA, PIJ, PIC = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac
local PYL = { PIA, PIJ, PIC, PAL.p1cien }
local ZLO = { PAL.zloto, PAL.zlotoc, PAL.papier }
local NUT = { PAL.p1plat, PAL.p1platj, PAL.p1kwiat }
Bo.T = {
	p1lady = { n = "LADY FENNEC BIG-EARS", hp = 102000, bije = 2.05, exp = 280, zl = { 400, 540 }, r = 1.6, wys = 6.4, pas = 9.2, prog = 34, hoj = 6, od = 34, odr = 0, panc = 26, zyw = 20, boss = true, dud = true, kol = { PAL.p1plat, PAL.p1fen, PAL.p1kwiat, PAL.zloto } },
	p1dzwon = { n = "LOUD BELL", hp = 90, exp = 0, zl = { 0, 0 }, r = 1.1, wys = 3.4, pas = 4.4, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, stoi = true, kol = ZLO },
}
Bo.STANY = { "p1klask", "p1zbiera", "p1slucha", "p1skok", "p1nurek", "p1podzwonem", "p1wola", "p1drapie", "p1aria", "p1kokon", "p1huk", "p1cisza" }
local PV, PO, PC = 15, .55, .72 -- echo: jak szybko biegnie, kiedy rusza pierwsze, co ile następne
local function kat(x, y) return deg(math.atan2(x, -y)) end
local Be_, G_, kot_ = nil, nil, nil

-- ---------- figury na piasku (jak na drgającej płycie): ziarna zbierają się na liniach, które stoją w miejscu ----------
local POL = 17 -- połowa boku płyty
local function drga(n, m, x, y) local a, b = (x + POL) / (2 * POL) * pi, (y + POL) / (2 * POL) * pi return cos(n * a) * cos(m * b) - cos(m * a) * cos(n * b) end
Bo.drga = drga
local FIG = {}
for _, q in { { 2, 4 }, { 1, 5 }, { 3, 5 }, { 2, 6 } } do
	local n, m = q[1], q[2]
	local f = { linie = {}, pola = {} }
	-- linie: kratka co pół klocka, punkt tam, gdzie wartość zmienia znak
	for i = -34, 34 do for j = -34, 34 do
		local x, y = i * .5, j * .5
		if x * x + y * y < 272 then
			local v = drga(n, m, x, y) local vx, vy = drga(n, m, x + .5, y), drga(n, m, x, y + .5)
			if v * vx <= 0 and v ~= vx then table.insert(f.linie, { x + .5 * v / (v - vx), y }) end
			if v * vy <= 0 and v ~= vy then table.insert(f.linie, { x, y + .5 * v / (v - vy) }) end
		end
	end end
	-- pola, które skaczą: od najdalszego od linii, każde następne nie wchodzi na poprzednie
	local kand = {}
	for i = -16, 16 do for j = -16, 16 do
		local x, y = i, j
		if x * x + y * y < 230 then
			local d = 99 for k = 1, #f.linie, 2 do local l = f.linie[k] d = min(d, (l[1] - x) ^ 2 + (l[2] - y) ^ 2) end
			d = sqrt(d) if d > 1.7 then table.insert(kand, { x, y, min(4.3, d - .35) }) end
		end
	end end
	table.sort(kand, function(a, b) if a[3] ~= b[3] then return a[3] > b[3] end if a[1] ~= b[1] then return a[1] < b[1] end return a[2] < b[2] end)
	for _, k in kand do
		local ok = #f.pola < 18
		for _, p in f.pola do if (p[1] - k[1]) ^ 2 + (p[2] - k[2]) ^ 2 < (p[3] + k[3] * .72) ^ 2 then ok = false break end end
		if ok then table.insert(f.pola, k) end
	end
	table.insert(FIG, f)
end
Bo.FIG = FIG

-- ---------- hałas ----------
-- kotek hałasuje, gdy biegnie i tnie; stoi albo idzie wolno = cichnie
local function halas(h, v, tnie, dt) return min(1, max(0, h + ((v > 3 and v < 40) and dt * .62 or v <= 3 and not tnie and -dt * 1.15 or 0) + (tnie and dt * .8 or 0))) end
local hal, px, py, fala_ = 0, nil, nil, 0
local boss_ = nil
function Bo.krok(dt)
	boss_ = nil
	if not Be_ then return end
	for _, w in G_.wrogowie do if w.typ == "p1lady" and w.hp > 0 then boss_ = w end end
	local ja = G_.kot or kot_
	if not boss_ or ja.hp <= 0 or ja.scena or (boss_.x - ja.x) ^ 2 + (boss_.y - ja.y) ^ 2 > 900 then hal, px = 0, nil return end
	if px and dt > 0 then hal = halas(hal, sqrt((ja.x - px) ^ 2 + (ja.y - py) ^ 2) / dt, ja.anim == "tnie", dt) end
	px, py = ja.x, ja.y
	fala_ -= dt
	if fala_ <= 0 and hal > .3 and boss_.stan == "p1slucha" then fala_ = .34 - hal * .12 G_.krag(ja.x, ja.y, 1.4 + hal * 1.8, .4, hal > .66 and R.u32(R.hx(PAL.czer)) or R.u32(R.hx(PAL.zloto))) end
end
local c = function(h) return R.u32(R.hx(h)) end
local cCI, cSR, cGL, cSO, cSOJ, cPIJ, cPAP, cPIC, cKW = c(PAL.p1kaktusj), c(PAL.zloto), c(PAL.czer), c(PAL.p1sol), c(PAL.p1solj), c(PAL.p1wydmaj), c(PAL.papier), c(PAL.p1cien), c(PAL.p1kwiat)
function Bo.podloga(ekran, O)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p1figura" then
			local f = FIG[p.X or 1] local e = min(1, p.t / .7)
			local kon = p.t > p.dl - .3
			for i, l in f.linie do
				-- ziarna zbiegają się na linie z boków
				local s = (1 - e) * 2.4 local a = i * 2.4 local dr = kon and sin(i * 7 + p.t * 60) * .12 or 0
				local X, Y = ekran(p.x + l[1] + cos(a) * s + dr, p.y + l[2] + sin(a) * s)
				O.pkt(floor(X - O.cx) - 2, floor(Y - O.cy) - 1, i % 3 == 0 and 7 or 5, i % 3 == 0 and 4 or 3, i % 4 == 0 and cPAP or cPIJ)
			end
			-- na polach piasek podskakuje
			for _, k in f.pola do for i = 0, 7 do
				local a, r = i * 2.4 + k[1], k[3] * (.25 + i % 4 * .2) local X, Y = ekran(p.x + k[1] + cos(a) * r, p.y + k[2] + sin(a) * r)
				O.pkt(floor(X - O.cx), floor(Y - O.cy - abs(sin(p.t * 14 + i * 1.7)) * (4 + e * 9)), 3, 3, i % 2 == 0 and cPIJ or cPIC)
			end end
		elseif p.typ == "p1dzwoni" then
			local X, Y = ekran(p.x, p.y) for i = 0, 1 do local r = (p.t * 1.5 + i * .5) % 1 O.krag(X, Y, 1.4 + r * 5, 0, r < .5 and cSR or cPAP) end
		end
	end
	local w = boss_
	if not w then return end
	if w.stan == "p1wola" then
		local X, Y = ekran(w.x, w.y)
		for i = 0, 8 do local r = (w.t - PO - i * PC) * PV if r > .5 and r < 24 and i < (w.ileS or 0) then O.krag(X, Y, r, 0, cSOJ) O.krag(X, Y, r - .35, 0, cSO) end end
	end
	-- miernik hałasu wokół łap
	local ja = G_.kot or kot_
	if hal > .02 and not ja.scena then
		local X, Y = ekran(ja.x, ja.y)
		O.luk(X, Y, 180, 178 * hal, 1.05, 1.36, 1, hal > .66 and cGL or hal > .33 and cSR or cCI)
	end
end
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p1skacze" then
			local e = min(1, p.t / p.dl) local f = floor(czas * 10) % 4
			dodaj(duszek("bep1pchla" .. f, W.POC.p1pchla, f), { x = p.x + (p.X - p.x) * e, y = p.y + (p.Y - p.y) * e }, .1 + sin(e * pi) * 2.6)
		end
	end
	local w = boss_
	if not w then return end
	local ja = G_.kot or kot_
	if w.stan == "p1slucha" and not ja.scena and ja.hp > 0 then local k = hal > .66 and 2 or hal > .33 and 1 or 0 dodaj(duszek("p1uszko" .. k, W.uszko, k), { x = ja.x, y = ja.y }, 3.3 + (k == 2 and floor(czas * 12) % 2 * .15 or 0)) end
	if w.stan == "p1kokon" and (w.ileS or 0) > 0 then
		-- zebrane nuty krążą wokół kokonu
		for i = 1, min(12, w.ileS) do local a = i * 2 * pi / min(12, w.ileS) + czas * 3 local f = (floor(czas * 8) + i) % 8 dodaj(duszek("bep1nuta" .. f, W.POC.p1nuta, f), { x = w.x + cos(a) * 2.9, y = w.y + sin(a) * 2.9 }, 1.6 + sin(a * 2 + czas * 4) * .5) end
	end
end
function Bo.czysc() hal, px, boss_ = 0, nil, nil end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, nowyStan, sila, los, sypnij, przywolaj = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij, N.przywolaj
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0, hal = 0, glos = 0, pch = {}, dzw = {} } w.wol = m elseif not m.hal then m.nr, m.hal, m.glos, m.pch, m.dzw = m.nr or 0, 0, 0, {}, {} end return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function naArenie(w, r, x, y) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function dalej(w, zw) mozg(w).czeka = zw stan(w, "stoi") end

	-- ---------- uszy: co i gdzie było najgłośniej ----------
	local function slysz(w, dt)
		local m = mozg(w)
		if m.kx and dt > 0 then m.hal = halas(m.hal, sqrt((kot.x - m.kx) ^ 2 + (kot.y - m.ky) ^ 2) / dt, false, dt) end
		m.kx, m.ky = kot.x, kot.y
		if m.php and w.hp < m.php then m.hal = min(1, m.hal + .14) m.traf = (m.traf or 0) + 1 end
		m.php = w.hp
		if m.hal > .12 and m.hal >= m.glos - .04 then m.gx, m.gy, m.glos = kot.x, kot.y, m.hal else m.glos = max(0, m.glos - dt * .16) end
		if m.dz then m.dz.t -= dt if m.dz.t <= 0 then m.dz = nil end end
	end
	-- w bok ostatniego hałasu
	local function skad(w) local m = mozg(w) local x, y = (m.dz and m.dz.x or m.gx or kot.x) - w.x, (m.dz and m.dz.y or m.gy or kot.y) - w.y return x, y, max(.1, sqrt(x * x + y * y)) end

	-- ---------- dzwony: trzy na brzegach areny; uderzony dzwoni i wabi, po pół minuty wisi nowy ----------
	local function dzwony(w, dt)
		local m = mozg(w)
		for i = 1, 3 do
			local q = m.dzw[i]
			if not q then
				local v = przywolaj(w, 1, "p1dzwon")
				if v then local x, y = w2(w.dx, w.dy, i * 120 - 45, 12.5) v.x, v.y = G.wolne(x, y) v.dx, v.dy, v.jalowy, v.rot = v.x, v.y, true, 45 m.dzw[i] = { v = v, x = v.x, y = v.y } end
			elseif q.v then
				if q.v.hp <= 0 then
					q.v, q.t = nil, 30
					table.insert(poc, { typ = "p1dzwoni", x = q.x, y = q.y, z = 0, t = 0, dl = 4.6, stoi = true, dmg = 0, kto = w })
					m.dz = { x = q.x, y = q.y, t = 4.4 } G.dzwiek("g_dzwon", 1.3, 1.1) G.dzwiek("g_gong", .7, 1.5) sypnij(q.x, q.y, .8, 10, ZLO, 7) G.wstrzas(3)
				end
			else q.t -= dt if q.t <= 0 then m.dzw[i] = nil end end
		end
	end
	-- ---------- pchły skaczą do rytmu, każda cztery razy ----------
	local function pchly(w, dt)
		local m = mozg(w)
		for i = #m.pch, 1, -1 do
			local q = m.pch[i] q.t -= dt
			if q.t <= 0 then
				if q.ile <= 0 then
					local x, y = w2(q.x, q.y, los(0, 360), 5) table.insert(poc, { typ = "p1skacze", x = q.x, y = q.y, z = 0, X = x, Y = y, t = 0, dl = .7, stoi = true, dmg = 0, kto = w }) table.remove(m.pch, i)
				else
					q.ile -= 1
					local a, b = kot.x - q.x, kot.y - q.y local d = max(.1, sqrt(a * a + b * b))
					local x, y = naArenie(w, 18, w2(q.x, q.y, G.kat(a, b) + los(-38, 38), min(3.6, d + .6)))
					table.insert(poc, { typ = "p1skacze", x = q.x, y = q.y, z = 0, X = x, Y = y, t = 0, dl = .56, stoi = true, dmg = 0, kto = w })
					Be.strefa(x, y, 1.15, .56, sila(w, 14, 17), w, function(X, Y) sypnij(X, Y, .4, 3, PYL, 5) end)
					q.x, q.y, q.t = x, y, .66
				end
				if i == 1 then G.dzwiek("zryw", .4, los(1.6, 1.9)) end
			end
		end
	end

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		if m.nr % 2 == 1 then return "p1klask" end
		if m.nr == 2 then m.ost = "p1slucha" return "p1slucha" end
		local l = {}
		local function daj(n, q) if m.ost ~= n and m.ost2 ~= n then for _ = 1, q do table.insert(l, n) end end end
		daj("p1slucha", 5) daj("p1wola", 3) if #m.pch == 0 then daj("p1drapie", 3) end
		if fa > 1 then daj("p1aria", 4) end
		if fa > 2 then daj("p1kokon", 5) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end

	-- ---------- 1. zwykły atak: podbiega na słuch i klaszcze uszami; biją dwa łuki po bokach, z przodu i z tyłu jest cicho ----------
	function ZACZNIJ.p1klask(w, fa) mozg(w).kl = fa > 1 and 2 or 1 mozg(w).idz = 1.6 stan(w, "p1klask") end
	function ATAK.p1klask(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		local x, y, r = skad(w)
		if not w.bum then
			obrot(w, G.kat(x, y), 420 * dt)
			if m.idz > 0 and r > 4 then m.idz -= dt w.t = 0 local u, v = x / r, y / r G.rusz(w, u * 9 * dt, v * 9 * dt) w.faza = (w.faza or 0) + dt * 18 return end
			-- staje bokiem do hałasu, żeby trafić uchem
			w.bum = true w.rot = G.kat(x, y) + (m.kl == 2 and 0 or 90) * (g:NextNumber() < .5 and 1 or -1) + los(-14, 14)
			if m.kl == 1 and fa > 1 then w.rot = (m.rk or w.rot) + 90 end m.rk = w.rot
			local dl = ({ .66, .6, .54 })[fa] m.kd = dl
			for _, q in { -90, 90 } do Be.stozek(w.x, w.y, w.rot + q, 60, 7, dl, sila(w, 24, 29), w, q < 0 and function()
				G.dzwiek("szmata", 1.2, .7) G.dzwiek("uderzenie", 1, .8) G.wstrzas(4)
				for i = -2, 2 do for e = -1, 1, 2 do local X, Y = w2(w.x, w.y, w.rot + e * 90 + i * 24, 5.4) sypnij(X, Y, .6, 3, PYL, 6) end end
			end or nil) end
			G.dzwiek("g_lopot", .8, 1.2)
			return
		end
		if w.t > m.kd + .34 then
			m.kl -= 1
			if m.kl > 0 then w.bum = nil w.t = 0 m.idz = 0 else stan(w, "p1zbiera") end
		end
	end
	function ATAK.p1zbiera(w, dt, dx, dy, d, fa) if w.t > ({ 1.1, .95, .8 })[fa] then dalej(w, .3) end end

	-- ---------- 2. nasłuchuje i nurkuje głową w dół tam, gdzie było najgłośniej ----------
	function ZACZNIJ.p1slucha(w, fa) local m = mozg(w) m.sk = ({ 2, 3, 4 })[fa] m.sd = ({ 2.1, 1.8, 1.6 })[fa] m.glos *= .3 stan(w, "p1slucha") end
	function ATAK.p1slucha(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then w.bum = 0 G.dzwiek("wezel", .5, 1.6) end
		local x, y = skad(w) obrot(w, G.kat(x, y), 120 * dt)
		if m.dz and w.t > .35 then m.sd = min(m.sd, w.t) end
		if w.t > m.sd then
			local X, Y, dz
			if m.dz then X, Y, dz = m.dz.x, m.dz.y, true elseif m.glos > .2 then X, Y = m.gx, m.gy m.pus = false else X, Y = w2(w.x, w.y, los(0, 360), los(5, 8)) m.pus = true end
			X, Y = naArenie(w, 17, X, Y)
			m.x0, m.y0, m.cx, m.cy, m.cdz = w.x, w.y, X, Y, dz
			m.lot = ({ .95, .86, .78 })[fa]
			w.rot = G.kat(X - w.x, Y - w.y) stan(w, "p1skok") w.kx, w.ky = 0, 0
			G.dzwiek("zryw", 1, .8) G.dzwiek("g_piskK", .7, 1.5)
			Be.strefa(X, Y, 3.1, m.lot, sila(w, 30, 36), w)
		end
	end
	function ATAK.p1skok(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if m.lot == nil then dalej(w, .3) return end
		local e = min(1, w.t / m.lot) w.kx, w.ky = 0, 0
		w.x, w.y, w.z = m.x0 + (m.cx - m.x0) * e, m.y0 + (m.cy - m.y0) * e, 5.4 * 4 * e * (1 - e)
		if e >= 1 then
			w.z = 0 sypnij(w.x, w.y, 2.6, 30, PYL, 10) G.wstrzas(7) G.dzwiek("wielkie", .9, .8) G.dzwiek("grzeb", 1, .7)
			if m.cdz then
				for _, p in poc do if p.typ == "p1dzwoni" and (p.x - w.x) ^ 2 + (p.y - w.y) ^ 2 < 16 then p.t = p.dl end end
				m.dz = nil m.glos = 0 G.dzwiek("g_dzwon", 1.5, .7) G.dzwiek("g_gong", 1.2, .7) sypnij(w.x, w.y, 2, 24, ZLO, 9) stan(w, "p1podzwonem")
			else
				if fa > 2 then Be.fala(w.x, w.y, 2.8, 7.5, 9, sila(w, 17, 21), w) end
				m.glos *= .4 m.sk -= 1 stan(w, "p1nurek")
			end
		end
	end
	-- głowa w piachu: po ostatnim skoku albo gdy nikt nie hałasował, siedzi dłużej
	function ATAK.p1nurek(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		if g:NextNumber() < dt * 6 then sypnij(w.x, w.y, 1.4, 1, PYL, 5) end
		if w.t > (m.pus and 2.7 or m.sk <= 0 and ({ 2.1, 1.9, 1.7 })[fa] or .5) then
			G.dzwiek("g_pop", .9, .8) sypnij(w.x, w.y, 1.4, 10, PYL, 7)
			if m.sk > 0 and not m.pus then m.sd = .62 stan(w, "p1slucha") else m.pus = false dalej(w, .3) end
		end
	end
	function ATAK.p1podzwonem(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0
		local n = floor(w.t / .55) if n ~= w.bum then w.bum = n G.dzwiek("g_dzwon", .5, 1.3 + n % 2 * .2) G.krag(w.x, w.y, 2.4, .4, cSR) end
		if w.t > ({ 3.8, 3.4, 3.1 })[fa] then G.dzwiek("rzmetal", 1, .8) sypnij(w.x, w.y, 1.6, 18, ZLO, 9) mozg(w).dz = nil dalej(w, .5) end
	end

	-- ---------- 3. echo jak sonar: samo echo nie boli, ale gdzie dotknie kotka, tam zaraz strzela dźwięk ----------
	function ZACZNIJ.p1wola(w, fa) stan(w, "p1wola") w.ileS = 3 + fa mozg(w).pz = 0 end
	function ATAK.p1wola(w, dt, dx, dy, d, fa)
		local m = mozg(w) local n = 3 + fa w.ileS = n
		local k = floor((w.t - PO) / PC) if w.t > PO and k < n and k ~= w.bum then w.bum = k G.dzwiek("g_piskK", .8, 1.7 - k * .08) G.dzwiek("wezel", 1, 1.9) w.rot = G.kat(dx, dy) end
		if m.pz < n and (w.t - PO - m.pz * PC) * PV >= max(1, d) then
			m.pz += 1 local x, y = kot.x, kot.y
			table.insert(poc, { typ = "p1echo", x = x, y = y, z = 0, t = 0, dl = .92, stoi = true, dmg = 0, kto = w }) G.dzwiek("wezel", .9, 2.2)
			Be.strefa(x, y, 2.15, .92, sila(w, 22, 27), w, function(X, Y) sypnij(X, Y, 1.2, 14, { PAL.p1sol, PAL.p1solj, PAL.papier }, 9) G.dzwiek("g_piskK", .7, 2) G.dzwiek("rozpad", .5, 1.6) G.wstrzas(3) end, cSO)
		end
		if w.t > PO + n * PC + .9 then w.ileS = nil dalej(w, .7) end
	end

	-- ---------- 4. swędzi: drapie się tylną łapą i wypuszcza cyrk pcheł ----------
	function ZACZNIJ.p1drapie(w, fa) stan(w, "p1drapie") w.ileS = 0 end
	function ATAK.p1drapie(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then w.bum = true G.dzwiek("grzeb", .7, 1.5) end
		if g:NextNumber() < dt * 14 then sypnij(w.x, w.y, 1, 1, { PAL.p1fen, PAL.p1fenj }, 6) end
		local n = 3 + fa
		if w.t > .8 and w.ileS == 0 then
			w.ileS = 1 G.dzwiek("g_pop", 1, 1.5)
			for i = 1, n do
				local x, y = w2(w.x, w.y, w.rot + i * 360 / n, 3.2) table.insert(m.pch, { x = x, y = y, t = .5, ile = 4 })
				table.insert(poc, { typ = "p1skacze", x = w.x, y = w.y, z = 0, X = x, Y = y, t = 0, dl = .45, stoi = true, dmg = 0, kto = w })
			end
		end
		if w.t > 2.6 then w.ileS = nil dalej(w, .2) end
	end

	-- ---------- 5. od 66%: aria. Piasek układa się w figurę, a potem wszystko poza jasnymi liniami skacze w górę ----------
	function ZACZNIJ.p1aria(w, fa) mozg(w).fi = 0 mozg(w).fo = g:NextInteger(0, #FIG - 1) stan(w, "p1aria") end
	function ATAK.p1aria(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		obrot(w, 45, 420 * dt) -- śpiewa do widowni
		local ile, co, dl = fa > 2 and 4 or 3, fa > 2 and 1.95 or 2.1, fa > 2 and 1.5 or 1.65
		-- najpierw wraca na środek
		if w.t < .6 then local a, b = w.dx - w.x, w.dy - w.y local r = sqrt(a * a + b * b) if r > .4 then local v = min(1, dt * 7) w.x += a * v w.y += b * v end end
		if m.fi < ile and w.t > .6 + m.fi * co then
			m.fi += 1 local k = (m.fo + m.fi) % #FIG + 1
			G.dzwiek("g_upior", 1.1, 1.3 + m.fi * .12)
			table.insert(poc, { typ = "p1figura", x = w.dx, y = w.dy, z = 0, X = k, Y = 0, t = 0, dl = dl, stoi = true, dmg = 0, kto = w })
			local dmg = sila(w, 26, 31)
			for i, q in FIG[k].pola do Be.strefa(w.dx + q[1], w.dy + q[2], q[3], dl, dmg, w, function(X, Y)
				sypnij(X, Y, q[3] * .7, 6, PYL, 11) if i == 1 then G.dzwiek("wielkie", 1, .9) G.dzwiek("grzeb", 1, .8) G.wstrzas(7) end
			end) end
		end
		if w.t > .6 + ile * co + .2 then dalej(w, 1) end
	end

	-- ---------- 6. od 33%: owija się uszami i zbiera hałas ciosów; potem oddaje go nutami. Kto nie bił, ten ją zaskoczył ----------
	function ZACZNIJ.p1kokon(w, fa) mozg(w).traf = 0 stan(w, "p1kokon") w.ileS = 0 G.dzwiek("g_lopot", 1.1, .7) end
	function ATAK.p1kokon(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		m.zc = (m.zc or 0) - dt obrot(w, 45, 420 * dt)
		if m.traf > 0 then m.traf = 0 if m.zc <= 0 and w.t > .4 then m.zc = .2 w.ileS = min(12, w.ileS + 1) G.dzwiek("wezel", .8, 1 + w.ileS * .08) end end
		if w.t > 3.3 then
			if w.ileS < 3 then stan(w, "p1cisza") G.dzwiek("g_piskK", .8, .8) require(script.Parent.Kampania).baner("...HELLO?", "too quiet, she lost you", cPAP)
			else m.fali = 1 + math.ceil(w.ileS / 4) m.rk = los(0, 360) stan(w, "p1huk") G.dzwiek("g_upior", 1.3, 1.6) G.wstrzas(7) Be.ciag(w.x, w.y, 9, -10, .4, w) end
			w.ileS = 0
		end
	end
	function ATAK.p1huk(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if w.ileS < m.fali and w.t > .15 + w.ileS * .55 then
			w.ileS += 1 local luka = g:NextInteger(0, 17) local dmg = sila(w, 18, 22)
			for i = 0, 17 do local k = (i - luka) % 18 if k > 2 and (k < 9 or k > 10) then local u, v = G.kier(m.rk + i * 20 + w.ileS * 10) table.insert(poc, { typ = "p1nuta", x = w.x + u * 2, y = w.y + v * 2, z = .7, vx = u * 8.4, vy = v * 8.4, t = 0, dl = 1.9, r = .7, dmg = dmg, kto = w }) end end
			G.dzwiek("rozpad", .8, 1.4) G.dzwiek("g_skrzypce", .9, 1 + w.ileS * .15) G.wstrzas(4)
		end
		if w.t > .15 + m.fali * .55 + .7 then w.ileS = nil dalej(w, .8) end
	end
	function ATAK.p1cisza(w, dt, dx, dy, d, fa) if w.t > 3 then dalej(w, .2) end end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .35 then w.bum = true G.dzwiek("g_upior", 1.3, 1.1) G.dzwiek("g_piskK", 1.2, .7) G.wstrzas(8) sypnij(w.x, w.y, 3, 26, PYL, 9) Be.ciag(w.x, w.y, 10, -11, .5, w) end
		if w.t > 1.5 then dalej(w, .1) end
	end
	local CZEKA = { p1klask = true, p1slucha = true, p1skok = true, p1nurek = true, p1podzwonem = true, p1wola = true, p1aria = true, p1kokon = true, p1huk = true, p1cisza = true }
	function RU.p1lady(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		if gon then slysz(w, dt) dzwony(w, dt) pchly(w, dt) end
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.ileS = nil m.nast = fa == 2 and "p1aria" or "p1kokon" m.ost = m.nast w.z = 0 stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		-- dzwon nie daje jej spokoju
		if m.dz and w.t > .15 then ZACZNIJ.p1slucha(w, fa) m.sk, m.sd = 1, .4 return end
		-- między atakami idzie za ostatnim hałasem
		m.czeka = (m.czeka or .5) - dt
		local x, y, r = skad(w)
		obrot(w, G.kat(x, y), 260 * dt)
		if r > 5 then if w.stan ~= "idzie" then w.stan = "idzie" end G.rusz(w, x / r * 5.8 * dt, y / r * 5.8 * dt) w.faza = (w.faza or 0) + dt * 14 elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if m.czeka <= 0 then ZACZNIJ[wybierz(w, fa)](w, fa) end
	end
	function RU.p1dzwon(w, dt) w.kx, w.ky = 0, 0 w.t += dt end
end

-- ---------- który obrazek ----------
local ILE = { { "stoi", 6 }, { "idzie", 8 }, { "klask", 5 }, { "slucha", 6 }, { "kuca", 2 }, { "leci", 2 }, { "wola", 2 }, { "aria", 4 }, { "kokon", 4 }, { "oglusz", 4 }, { "ryczy", 2 } }
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "p1dzwon" then local f = floor(czas * 2 + w.x) % 4 return duszek("p1stojak" .. f, W.stojak, f) end
	local function s(an, f) return duszek(`p1lady{an}{r}{f}`, W.lady, r * 22.5, an, f) end
	local function i(n, f) return duszek(`p1la{n}{r}{f}`, W[n], r * 22.5, f) end
	if st == "scena" then
		if W[w.an] and w.an ~= "dama" then return i(w.an, w.fr) end
		return s(w.an or "stoi", w.fr or 0)
	elseif st == "idzie" then return s("idzie", floor(w.faza * .5) % 8)
	elseif st == "p1klask" then
		if not w.bum then return t == 0 and s("idzie", floor((w.faza or 0) * .5) % 8) or s("klask", 0) end
		return s("klask", t < .3 and 0 or t < .52 and 1 or t < .75 and 2 or 3)
	elseif st == "p1zbiera" then return s("klask", t < .5 and 3 or 4)
	elseif st == "p1slucha" then return t < .3 and s("kuca", floor(t * 14) % 2) or s("slucha", floor(t * 5) % 6)
	elseif st == "p1skok" then return s("leci", t < .34 and 0 or 1)
	elseif st == "p1nurek" then return i("nurek", floor(t * 9) % 4)
	elseif st == "p1podzwonem" then return i("podDzwonem", floor(t * 7) % 4)
	elseif st == "p1wola" then return s("wola", floor(t * 12) % 2)
	elseif st == "p1drapie" then return i("drapie", floor(t * 13) % 2)
	elseif st == "p1aria" then return s("aria", floor(t * 1.2) % 2 * 2 + floor(t * 14) % 2)
	elseif st == "p1kokon" then return s("kokon", t < .25 and 0 or 1 + floor(t * 2.4) % 2)
	elseif st == "p1huk" then return s("kokon", 3)
	elseif st == "p1cisza" or st == "oglusz" then return s("oglusz", floor(t * 5) % 4)
	elseif st == "ryczy" then return s("ryczy", floor(t * 10) % 2) end
	return s("stoi", floor(czas * 4) % 6)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do
		for _, q in ILE do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p1lady{q[1]}{r}{f}`, W.lady, r * 22.5, q[1], f) end) end end
		for _, q in { { "nurek", 4 }, { "podDzwonem", 4 }, { "drapie", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p1la{q[1]}{r}{f}`, W[q[1]], r * 22.5, f) end) end end
	end
	for f = 0, 3 do table.insert(l, function() duszek("p1stojak" .. f, W.stojak, f) end) end
end

-- ---------- wejście: z piasku wystają same uszy i kręcą się jak peryskopy; potem głowa, palec na ustach… i klaśnięcie ----------
Bo.SCENKA = { dl = 5.2, im = 3.7, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.dx, w.dy
	if t < 1.5 then
		w.an, w.fr = "zPiachu", floor(t * 5) % 4
		if N.raz("s" .. floor(t / .5)) then G.dzwiek("wezel", .5, 1.4 + t * .2) N.pyl(w.x, w.y, 1, 4, PYL, 3) end
	elseif t < 2.2 then w.an, w.fr = "zPiachu", t < 1.9 and 4 or 5 if N.raz("glowa") then G.dzwiek("g_pop", 1, .8) N.pyl(w.x, w.y, 1.4, 14, PYL, 6) end
	elseif t < 2.6 then local e = (t - 2.2) / .4 w.z = sin(e * pi) * 2.4 w.an, w.fr = "leci", 0 if N.raz("hop") then G.dzwiek("zryw", .9, .9) N.pyl(w.x, w.y, 2, 24, PYL, 8) end
	elseif t < 3.6 then w.an, w.fr = "cicho", 0 if N.raz("lad") then G.dzwiek("cialo", .7, 1.4) G.dzwiek("g_syk", .7, 1.3) end
	elseif t < 4.1 then w.an, w.fr = "klask", t < 3.9 and 0 or 1 if N.raz("wd") then G.dzwiek("g_wdech", .8, 1.5) end
	else
		w.an, w.fr = "klask", t < 4.7 and 2 or 3
		if N.raz("klask") then G.dzwiek("szmata", 1.3, .6) G.dzwiek("wielkie", .8, 1) G.dzwiek("g_dzwon", .8, 1.1) G.wstrzas(8) N.pyl(w.x, w.y, 4, 30, PYL, 9) G.krag(w.x, w.y, 9, .6, cSOJ) G.krag(w.x, w.y, 6, .5, cPAP) end
	end
end }
-- ---------- pokonana: mdleje jak w operze, przykrywa się własnym uchem, a pchła wywiesza białą flagę ----------
Bo.PADA = { dl = 5, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	if t < 1.3 then w.an, w.fr = "mdleje", 0 if N.raz("a") then G.dzwiek("g_upior", 1.1, 1.5) end if N.raz("n" .. floor(t / .25)) then N.pyl(w.x, w.y, 1.6, 3, NUT, 5, 4) end
	elseif t < 1.7 then w.an, w.fr = "mdleje", 1 if N.raz("b") then G.dzwiek("g_upior", .8, .9) end
	else
		local f = t < 1.95 and 0 or t < 2.9 and 1 or t < 3.7 and 2 or 3
		w.an, w.fr = "lezy", f
		if N.raz("l" .. f) then
			if f == 1 then G.dzwiek("wielkie", 1, .7) G.wstrzas(8) N.pyl(w.x, w.y, 3, 34, PYL, 9) G.dzwiek("g_dzwon", .7, .8)
			elseif f == 2 then G.dzwiek("szmata", .9, .8) N.pyl(w.x, w.y, 1.4, 8, PYL, 3)
			elseif f == 3 then G.dzwiek("g_pop", .9, 1.6) G.dzwiek("g_piskK", .5, 2) end
		end
	end
end }
return Bo
