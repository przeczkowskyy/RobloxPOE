--!native
--!optimize 2
-- ALLEY BABA, kocur z zaułka, herszt czterdziestu dzbanów. Walka, wejście na arenę i śmierć; wygląd jest w Pus2p2c.luau.
-- Pomysł: z rozbitych dzbanów zostaje oliwa, plamy się łączą, a jedna iskra zapala wszystko, co się styka. Jego też: kto stoi przy nim, gdy rzuca dzbanami, ten podpali mu ogon.
-- Od początku: wali dzbanem o ziemię, rzuca dzbanami i krzesze iskrę, OPEN SESAME, dzbany z łapkami. Od 66% życia: jeździ po oliwie i zostawia za sobą lont. Od 33%: sam zjeżdża na fali złota.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Pus2p2c)
local Bo = { T = {}, RU = {}, POC = W.POC, W = W }
local sin, cos, abs, pi, max, min, floor, sqrt, rad, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad, math.deg
local g = Random.new()
local PAP, ZL, CZ = PAL.papier, PAL.zloto, PAL.czer
local SKO = { PAL.pterak, PAL.pterakj, PAL.pterakc, PAL.pturkus }
local ZLO = { ZL, PAL.zlotoc, PAP }
local OLI = { PAL.p2oliw, PAL.p2oliwj, PAL.p2oliwc }
local OGN = { PAL.ogien, PAL.ogienj, PAP }
local PYL = { PAL.p2plytc, PAL.p2plyt, PAL.ppiasekj }
Bo.T = {
	p2ali = { n = "ALLEY BABA", hp = 126000, bije = 3.2, exp = 300, zl = { 450, 610 }, r = 1.6, wys = 5.8, pas = 8.8, prog = 34, hoj = 6, od = 34, odr = 0, panc = 26, zyw = 20, boss = true, dud = true, kol = { PAL.p2paw, CZ, ZL, PAL.pterak } },
	p2nozka = { n = "JAR ON THE RUN", hp = 26, exp = 0, zl = { 0, 0 }, r = .8, wys = 2.2, pas = 3.2, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = .7, kol = SKO },
}
Bo.STANY = { "p2wali", "p2zad", "p2chlusta", "p2krzesze", "p2pali", "p2haslo", "p2gwizd", "p2slizg", "p2surf", "p2krecz", "p2drzy" }
for _, k in { "p2oliwa", "p2plonie", "p2wrota", "p2slad" } do W.POC[k] = W.POC.p2znak2 end
local c = function(h) return R.u32(R.hx(h)) end
local cOL, cOJ, cOC, cOG, cOGJ, cZL, cZC, cCZ, cPAP = c(PAL.p2oliw), c(PAL.p2oliwj), c(PAL.p2oliwc), c(PAL.ogien), c(PAL.ogienj), c(ZL), c(PAL.zlotoc), c(CZ), c(PAP)
local Be_, G_, kot_ = nil, nil, nil
local boss_ = nil
local VZ, SW = 17, 3.2 -- fala złota: jak szybko biegnie, połowa szerokości
local function napis(t, k, p) require(script.Parent.Kampania).baner(t, p, k) end

function Bo.krok(dt)
	boss_ = nil
	if not Be_ then return end
	for _, w in G_.wrogowie do if w.typ == "p2ali" and w.hp > 0 then boss_ = w end end
	for _, p in Be_.poc do
		if (p.typ == "p2dz0" or p.typ == "p2dz1" or p.typ == "p2iskra") and p.X0 then
			local e = min(1, p.t / p.dl) p.x, p.y, p.z = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, 3 * (1 - e) + sin(e * pi) * 3.4
		elseif p.typ == "p2plonie" and p.t > p.X0 + .5 and not p.byl then
			-- spalona oliwa znika u każdego gracza
			p.byl = true for _, q in Be_.poc do if q.typ == "p2oliwa" and (q.x - p.x) ^ 2 + (q.y - p.y) ^ 2 < .1 then q.t = q.dl end end
		elseif p.typ == "p2oliwa" and not boss_ then p.t = p.dl end
	end
end

-- ---------- oliwa: wszystkie plamy naraz, najpierw obwódka, potem środek, więc stykające się zlewają się w jedną ----------
local function plama(O, X, Y, r, kol, z)
	local ry = r * 12.73
	for y = floor(Y - ry), floor(Y + ry), 2 do
		local v = (y + 1 - Y) / ry
		if y > 0 and y < O.FH and v * v < 1 then local s = r * 21.21 * sqrt(1 - v * v) * (1 + .05 * sin(v * 5 + z)) local x = floor(X - s) O.pkt(x, y, floor(X + s) - x, 2, kol) end
	end
end
function Bo.podloga(ekran, O)
	if not Be_ then return end
	local l = {}
	for _, p in Be_.poc do if p.typ == "p2oliwa" then
		local X, Y = ekran(p.x, p.y) X -= O.cx Y -= O.cy
		if X > -80 and X < O.FW + 80 and Y > -50 and Y < O.FH + 50 then table.insert(l, { X, Y, p.X * min(1, .3 + p.t * 5) * min(1, (p.dl - p.t) * 1.2), p.x + p.y }) end
	end end
	for _, q in l do plama(O, q[1], q[2], q[3] + .13, cOC, q[4]) end
	for _, q in l do plama(O, q[1], q[2], q[3], cOL, q[4]) end
	-- połysk: dwie kreski i kropka na każdej plamie
	for _, q in l do local r = q[3] * 21 local x, y = floor(q[1] - r * .55), floor(q[2] - q[3] * 6.4) O.pkt(x, y, floor(r * .6), 2, cOJ) O.pkt(x - 5, y + 4, floor(r * .24), 2, cOJ) O.pkt(floor(q[1] + r * .35), floor(q[2] + q[3] * 5), 6, 2, cOJ) end
	for _, p in Be_.poc do
		if p.typ == "p2wrota" then
			local f = min(p.X, (p.t - p.X0) * VZ)
			if f > 0 then
				local X, Y = ekran(p.x, p.y) local ku, kv = (p.vx + p.vy) * .7071, (p.vx - p.vy) * .7071
				O.pasmo(X, Y, ku, kv, max(0, f - 9), f, SW - .2, 1, cZC, cZL)
			end
		elseif p.typ == "p2slad" then local X, Y = ekran(p.x, p.y) O.luk(X, Y, 180, 179.5, p.X - 1, p.X + 1, min(1, p.t / p.dl), cCZ) end
	end
end
function Bo.cialo(dodaj, duszek, czas)
	if not Be_ then return end
	for _, p in Be_.poc do
		if p.typ == "p2plonie" and p.t > p.X0 + .42 then
			local e = p.t - p.X0 - .42 local k = min(1, e * 6) * min(1, (p.dl - p.t) * 3) local n = p.X > 1.6 and 4 or 2
			if k > .25 then for i = 0, n do local a = i * 2.4 + p.x local r = i == 0 and 0 or p.X * .62 local f = floor(czas * 11 + i * 1.7) % 6 dodaj(duszek("p2plom" .. f, W.plomien, f), { x = p.x + cos(a) * r, y = p.y + sin(a) * r }, .02) end end
		elseif p.typ == "p2wrota" then
			local t = p.t local f = t < .12 and 0 or t < p.X0 * .7 and 1 or t < p.X0 and 2 or t > p.dl - .12 and 0 or 3
			local r = floor(deg(math.atan2(p.vx, -p.vy)) / 22.5 + .5) % 16
			dodaj(duszek(`p2wrota{r}{f}`, W.wrota, r * 22.5, f), { x = p.x - p.vx * .8, y = p.y - p.vy * .8 }, 0)
			local s = (t - p.X0) * VZ
			if s > 0 and s < p.X + 1 then
				for q = 0, 1 do for i = -2, 2 do local a, b = s - .4 - q * 1.7 - abs(i) * .3, i * 1.35 + q * .5 if a > 0 then local k = (floor(czas * 10) + i + q * 3) % 6 dodaj(duszek(`p2zlo{r}{k}`, W.zloto, r * 22.5, k), { x = p.x + p.vx * a - p.vy * b, y = p.y + p.vy * a + p.vx * b }, .05 + abs(sin(czas * 14 + i * 2)) * .35) end end end
			end
		end
	end
	-- wejście: dookoła stoją inne dzbany i z niektórych też ktoś patrzy
	local w = boss_
	if w and w.stan == "scena" and w.dzb then
		for i = 0, 6 do if w.dzb < 4.5 + i * .13 then local a = i * .898 + .5 local x, y = w.dx + cos(a) * 5.4, w.dy + sin(a) * 5.4 local f = i % 2 == 1 and ({ 0, 1, 2, 1, 0 })[(floor(w.dzb * 2) + i) % 5 + 1] or 0 local b = i % 3 + 1 local ja = G_.kot or kot_ if (ja.x - x) ^ 2 + (ja.y - y) ^ 2 > 7 then dodaj(duszek(`p2dzbW{b}{f}`, W.dzban, 45, f, b), { x = x, y = y }, 0) end end end
	end
end
function Bo.czysc() boss_ = nil end

-- ---------- walka ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	Be_, G_, kot_ = Be, G, kot
	local obrot, nowyStan, sila, los, sypnij, przywolaj = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij, N.przywolaj
	local function mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0 } w.wol = m end if not m.cz then m.cz, m.nr = {}, m.nr or 0 end return m end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	local function naArenie(w, r, x, y) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a * r / d, w.dy + b * r / d end return G.wolne(x, y) end
	local function stan(w, s) w.bum = nil nowyStan(w, s) end
	local function dalej(w, zw) mozg(w).czeka = zw stan(w, "stoi") end
	local function znacz(w, typ, x, y, dl, q) local p = { typ = typ, x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = dl, stoi = true, dmg = 0, kto = w } for k, v in q or {} do p[k] = v end table.insert(poc, p) return p end
	-- za chwilę: małe zdarzenia bossa (dzban doleciał, iskra spadła)
	local function potem(w, t, f) table.insert(mozg(w).cz, { t = t, f = f }) end
	local function oliwa(w, x, y, r, dl)
		local n, st = 0, nil for _, p in poc do if p.typ == "p2oliwa" then n += 1 st = st or p end end if n > 40 and st then st.t = st.dl end
		znacz(w, "p2oliwa", x, y, dl or 22, { X = r }) sypnij(x, y, r * .7, 8, OLI, 5)
	end
	local function skorupy(x, y, w, rot, dmg)
		G.dzwiek("rozbicie", 1, .8) G.dzwiek("g_p2kokos", .8, .7) sypnij(x, y, 1.2, 16, SKO, 9)
		if rot then for q = -1, 1, 2 do for i = -1, 1 do local u, v = G.kier(rot + q * 90 + i * 24) table.insert(poc, { typ = "p2skor", x = x + u * 1.6, y = y + v * 1.6, z = .6, vx = u * 11, vy = v * 11, t = 0, dl = .85, r = .6, dmg = dmg, kto = w }) end end end
	end
	-- iskra: pali się plama pod nią, potem po kolei wszystkie, które się z nią stykają; oddaje, ile ich było
	local function zapal(w, x, y, hop)
		local m, l, kol = mozg(w), {}, {}
		for _, p in poc do if p.typ == "p2oliwa" and not p.plo and p.dl - p.t > .3 then table.insert(l, p) end end
		local naj, bl = 9, nil for _, p in l do local d = (p.x - x) ^ 2 + (p.y - y) ^ 2 - p.X * p.X if d < naj then naj, bl = d, p end end
		if not bl then return 0 end
		bl.plo = 0 table.insert(kol, bl) local i = 1
		while kol[i] do
			local p = kol[i] i += 1
			for _, q in l do if not q.plo and (q.x - p.x) ^ 2 + (q.y - p.y) ^ 2 < (q.X + p.X + .3) ^ 2 then q.plo = p.plo + hop table.insert(kol, q) end end
		end
		local dmg = sila(w, 25, 30)
		for n, p in kol do
			p.dl = max(p.dl, p.t + p.plo + 1) znacz(w, "p2plonie", p.x, p.y, p.plo + 2.05, { X = p.X, X0 = p.plo })
			Be.strefa(p.x, p.y, p.X, p.plo + .5, dmg, w, function(X, Y)
				if n % 3 == 1 then G.dzwiek("ogien", .9, los(.8, 1.1)) G.wstrzas(3) end sypnij(X, Y, p.X * .6, 6, OGN, 8)
				Be.kaluza(X, Y, p.X * .92, 1.5, { dmg = sila(w, 5, 7), ef = "ogien", kolor = cOG, moc = w.mo })
			end, cOG, "ogien")
			if w.hp > 0 and not m.palT and (p.x - w.x) ^ 2 + (p.y - w.y) ^ 2 < (p.X + 1.6) ^ 2 then m.palT = p.plo + .5 end
		end
		return #kol, kol[#kol].plo
	end

	local ATAK, ZACZNIJ = {}, {}
	-- ---------- wybór ----------
	local function wybierz(w, fa)
		local m = mozg(w)
		if m.nast then local n = m.nast m.nast = nil return n end
		m.nr += 1
		if m.nr % 2 == 1 then return "p2wali" end
		if m.nr == 2 then m.ost = "p2chlusta" return "p2chlusta" end
		local l = {}
		local function daj(n, q) if m.ost ~= n and m.ost2 ~= n then for _ = 1, q do table.insert(l, n) end end end
		local noz = 0 for _, v in G.wrogowie do if v.typ == "p2nozka" and v.hp > 0 then noz += 1 end end
		daj("p2chlusta", 6) daj("p2haslo", 3) if noz == 0 then daj("p2gwizd", 3) end
		if fa > 1 then daj("p2slizg", 4) end
		if fa > 2 then daj("p2surf", 4) end
		local n = l[g:NextInteger(1, #l)]
		m.ost2, m.ost = m.ost, n
		return n
	end

	-- ---------- 1. zwykły atak: dzban o ziemię; skorupy lecą na boki, a pod spodem zostaje oliwa ----------
	function ZACZNIJ.p2wali(w, fa) local m = mozg(w) m.ile, m.idz = fa, 1.7 stan(w, "p2wali") end
	function ATAK.p2wali(w, dt, dx, dy, d, fa)
		local m = mozg(w)
		if not w.bum then
			obrot(w, G.cel(w, dx, dy), 480 * dt)
			if m.idz > 0 and d > 4 then m.idz -= dt w.t = 0 G.rusz(w, dx / d * 11 * dt, dy / d * 11 * dt) w.faza = (w.faza or 0) + dt * 20 return end
			w.bum = true w.rot = G.cel(w, dx, dy) w.t = 0 m.idz = .5
			m.kd = ({ .7, .62, .54 })[fa]
			local x, y = w2(w.x, w.y, w.rot, min(3.6, max(2.6, d))) local r, dmg = w.rot, sila(w, 14, 17)
			Be.strefa(x, y, 2.7, m.kd, sila(w, 26, 31), w, function(X, Y) skorupy(X, Y, w, r, dmg) G.dzwiek("uderzenie", 1, .7) G.wstrzas(5) oliwa(w, X, Y, 2) end)
			G.dzwiek("g_wdech", .6, 1.2)
			return
		end
		if w.t > m.kd + .36 then m.ile -= 1 if m.ile > 0 then w.bum = nil w.t = 0 else stan(w, "p2zad") end end
	end
	-- odwraca się i klepie po czerwonym: najlepsza chwila, żeby mu oddać
	function ATAK.p2zad(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = 0 w.rot = G.kat(-dx, -dy) end
		local n = floor(w.t / .3) if n ~= w.bum and w.t < 1 then w.bum = n G.dzwiek("g_p2klask", .7, 1.5) end
		if w.t > ({ 1.35, 1.15, .95 })[fa] then dalej(w, .3) end
	end

	-- ---------- 2. oliwa i iskra ----------
	function ZACZNIJ.p2chlusta(w, fa) local m = mozg(w) m.rz, m.palT = 0, nil m.px, m.py = nil, nil stan(w, "p2chlusta") if fa > 1 then m.sk = { x = w.x, y = w.y } end end
	function ATAK.p2chlusta(w, dt, dx, dy, d, fa)
		local m = mozg(w) local n = 3 + fa
		-- od drugiej fazy odskakuje, zanim zacznie rzucać
		if m.sk then
			if not m.sk.X then local a = G.kat(-dx, -dy) m.sk.X, m.sk.Y = naArenie(w, 15, w2(w.x, w.y, a + los(-30, 30), 7)) G.dzwiek("zryw", .9, 1) end
			local e = min(1, w.t / .4) w.kx, w.ky = 0, 0 w.x, w.y, w.z = m.sk.x + (m.sk.X - m.sk.x) * e, m.sk.y + (m.sk.Y - m.sk.y) * e, 4 * 2 * e * (1 - e) w.rot = G.kat(dx, dy)
			if e >= 1 then w.z = 0 m.sk = nil w.t = 0 end
			return
		end
		obrot(w, G.cel(w, dx, dy), 400 * dt)
		if m.rz < n and w.t > .35 + m.rz * .27 then
			m.rz += 1
			-- pierwszy leci w kotka, następne tak, żeby plamy się zetknęły
			local x, y
			if m.rz == 1 then x, y = kot.x, kot.y else x, y = w2(m.px, m.py, G.kat(kot.x - m.px, kot.y - m.py) + los(-95, 95), 3.5) end
			x, y = naArenie(w, 17, x, y) m.px, m.py = x, y
			znacz(w, "p2dz" .. m.rz % 2, w.x, w.y, .62, { X0 = w.x, Y0 = w.y, X = x, Y = y }) G.dzwiek("rzut", .7, 1 + m.rz * .06)
			Be.strefa(x, y, 1.7, .62, sila(w, 15, 18), w, function(X, Y) skorupy(X, Y) oliwa(w, X, Y, 2.05) end)
		end
		if m.rz >= n and w.t > .35 + n * .27 + .45 then stan(w, "p2krzesze") end
	end
	function ATAK.p2krzesze(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum = 0 end
		local n = floor(w.t / .16) if w.t < .6 and n ~= w.bum then w.bum = n G.dzwiek("rzmetal", .5, 2) local x, y = w2(w.x, w.y, w.rot, 1.6) G.kostka(x, y, 2.6, PAL.ogienj, 5) G.kostka(x, y, 2.6, PAP, 4) end
		if w.t > .72 and not m.isk then
			-- w plamę najbliższą kotka
			local naj, bl = 1e9, nil for _, p in poc do if p.typ == "p2oliwa" and p.dl - p.t > 1 then local e = (p.x - kot.x) ^ 2 + (p.y - kot.y) ^ 2 if e < naj then naj, bl = e, p end end end
			m.isk = true
			if bl then
				local x, y = bl.x, bl.y znacz(w, "p2iskra", w.x, w.y, .36, { X0 = w.x, Y0 = w.y, X = x, Y = y }) G.dzwiek("rzut", .8, 1.6)
				potem(w, .36, function() local _, kon = zapal(w, x, y, .2) m.kon = (kon or 0) + .6 end)
			else m.kon = .2 end
		end
		if m.palT then m.palT -= dt if m.palT <= 0 then m.isk, m.palT, m.kon = nil, nil, nil stan(w, "p2pali") return end
		elseif m.kon then m.kon -= dt if m.kon <= 0 then m.isk, m.kon = nil, nil dalej(w, .5) end end
		if w.t > 6 then m.isk, m.kon, m.palT = nil, nil, nil dalej(w, .3) end
	end
	-- ogon w ogniu
	function ATAK.p2pali(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum = 0 napis("HOT! HOT! HOT!", cOGJ) G.dzwiek("g_piskK", 1.3, .8) G.dzwiek("ogien", 1, 1) G.wstrzas(5) end
		local n = floor(w.t / .45) if n ~= w.bum then w.bum = n G.dzwiek("g_piskK", .6, 1 + n % 2 * .2) end
		if g:NextNumber() < dt * 12 then sypnij(w.x, w.y, .8, 1, OGN, 7) end
		if w.t > ({ 3.7, 3.4, 3.1 })[fa] then G.dzwiek("g_syk", 1, 1) sypnij(w.x, w.y, 1, 14, { PAP, PAL.szary }, 5) dalej(w, .4) end
	end

	-- ---------- 3. OPEN SESAME: w brzegu areny wyrastają skalne drzwi, a ze środka wylewa się złoto ----------
	-- r = kierunek fali, q = o ile w bok od środka areny; oddaje, po ilu sekundach dobiegnie
	local function wrota(w, r, q, T0)
		local u, v = G.kier(r) q = max(-13, min(13, q)) local s = sqrt(18.8 * 18.8 - q * q) local L = 2 * s
		local x, y = w.dx - u * s - v * q, w.dy - v * s + u * q
		znacz(w, "p2wrota", x, y, T0 + L / VZ + .45, { vx = u, vy = v, X = L, X0 = T0 }) sypnij(x, y, 3, 14, PYL, 6) G.dzwiek("g_kamien", 1, .7) G.wstrzas(4)
		local dmg = sila(w, 25, 30) local n = math.ceil(L / 5)
		for i = 0, n - 1 do Be.pas(x, y, r, min(L, (i + 1) * 5), SW, T0 + (i * 5 + 2) / VZ, dmg, w, i % 2 == 0 and function() G.dzwiek("g_p2monety", .8, los(.8, 1.1)) G.wstrzas(2) end or nil, { od = i * 5 }) end
		return T0 + L / VZ, x, y, u, v, L
	end
	-- gdzie jest kotek w bok od osi o kierunku r
	local function wbok(w, r) local u, v = G.kier(r) return -(kot.x - w.dx) * v + (kot.y - w.dy) * u end
	function ZACZNIJ.p2haslo(w, fa) local m = mozg(w) m.wr, m.wt = 0, .55 m.wo = g:NextInteger(0, 3) * 45 + 45 stan(w, "p2haslo") napis("OPEN SESAME!", cZL) G.dzwiek("g_p2wielb", 1, .7) end
	function ATAK.p2haslo(w, dt, dx, dy, d, fa)
		local m = mozg(w) local n = fa + 1 w.kx, w.ky = 0, 0
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if m.wr < n and w.t > m.wt then
			local r = m.wo + m.wr * 180 + (m.wr == 2 and 90 or 0) m.wr += 1
			local t = wrota(w, r, wbok(w, r), ({ 1.05, .95, .85 })[fa]) m.wt = w.t + ({ 1.1, .95, .8 })[fa] m.kon = w.t + t
		end
		if m.wr >= n and w.t > (m.kon or 0) - .7 then m.kon = nil dalej(w, .8) end
	end

	-- ---------- 4. gwiżdże na dzbany z łapkami: biegną, drżą i pękają; rozbite wcześniej też zostawiają oliwę ----------
	function ZACZNIJ.p2gwizd(w, fa) stan(w, "p2gwizd") end
	function ATAK.p2gwizd(w, dt, dx, dy, d, fa)
		w.kx, w.ky = 0, 0
		if not w.bum and w.t > .45 then
			w.bum = true G.dzwiek("wezel", 1, 1.9) G.dzwiek("g_nozki", 1, 1.2) local a0 = los(0, 360) local n = 2 + fa
			for i = 1, n do local v = przywolaj(w, 1, "p2nozka") if v then v.x, v.y = naArenie(w, 17, w2(w.x, w.y, a0 + i * 360 / n, 5)) v.dx, v.dy, v.rot, v.zyl, v.pan = v.x, v.y, G.kat(kot.x - v.x, kot.y - v.y), los(0, 2), w sypnij(v.x, v.y, .8, 8, PYL, 5) end end
		end
		if w.t > 1.3 then dalej(w, .3) end
	end
	local function peka(w) if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 end
	function RU.p2nozka(w, dt, dx, dy, d, gon)
		w.t += dt w.zyl = (w.zyl or 0) + dt
		if w.stan == "p2drzy" then
			w.kx, w.ky = 0, 0
			if not w.bum then w.bum = true G.dzwiek("g_grzechot", .6, 1.5) Be.strefa(w.x, w.y, 2.1, .6, sila(w, 9, 11), w) end
			if w.t > .62 then local b = w.pan and w.pan.hp > 0 and w.pan or w skorupy(w.x, w.y) if b ~= w then oliwa(b, w.x, w.y, 1.9) end peka(w) end
		elseif d < 1.9 or w.zyl > 9 then nowyStan(w, "p2drzy") w.bum = nil
		elseif gon then
			obrot(w, G.cel(w, dx, dy), 420 * dt) w.stan = "idzie" local a = sin(w.zyl * 7) * .5 N.gonKota(w, dx - dy * a, dy + dx * a, 7, dt)
		else return true end
	end
	-- kotek rozbił go sam: oliwa zostaje tam, gdzie padł
	function Bo.zginal(w) if w.typ == "p2nozka" and w.pan and w.pan.hp > 0 and not w.umar and not (G.gosc and G.gosc()) then oliwa(w.pan, w.x, w.y, 1.9) G.dzwiek("rozbicie", .8, 1) end end

	-- ---------- 5. od 66%: jeździ na oliwie dookoła kotka i zostawia lont ----------
	local RS = 6
	function ZACZNIJ.p2slizg(w, fa)
		local m = mozg(w) m.cx, m.cy = naArenie(w, 10.5, kot.x, kot.y) m.a0 = G.kat(w.x - m.cx, w.y - m.cy) m.x0, m.y0, m.kr = w.x, w.y, 0 m.kie = g:NextNumber() < .5 and 1 or -1 m.palT = nil
		stan(w, "p2slizg") w.ileS = 0 znacz(w, "p2slad", m.cx, m.cy, .55, { X = RS }) G.dzwiek("zryw", 1, .9)
	end
	function ATAK.p2slizg(w, dt, dx, dy, d, fa)
		local m = mozg(w) local cz = ({ 2.5, 2.5, 2.1 })[fa] w.kx, w.ky = 0, 0
		if not m.a0 then dalej(w, .3) return end
		if w.t < .5 then
			local e = w.t / .5 local x, y = w2(m.cx, m.cy, m.a0, RS) w.x, w.y, w.z = m.x0 + (x - m.x0) * e, m.y0 + (y - m.y0) * e, 4 * 2 * e * (1 - e) w.rot = m.a0 + 90 * m.kie
		elseif w.t < .5 + cz then
			w.z = 0 local e = (w.t - .5) / cz local a = m.a0 + m.kie * 372 * e
			local x, y = w2(m.cx, m.cy, a, RS + sin(e * 30) * .35) w.x, w.y = x, y w.rot = a + 90 * m.kie
			local n = floor(e * 17) while m.kr <= n do local x2, y2 = w2(m.cx, m.cy, m.a0 + m.kie * 372 * m.kr / 17, RS) oliwa(w, x2, y2, 1.4, 9) m.kr += 1 if m.kr % 3 == 0 then G.dzwiek("szur", .6, 1.4) end end
			if (kot.x - w.x) ^ 2 + (kot.y - w.y) ^ 2 < 4.4 and (m.trT or 0) < w.t then m.trT = w.t + .8 local l = max(.1, d) G.boli(sila(w, 20, 24), dx / l, dy / l, 12, w) end
		elseif w.ileS == 0 then
			w.ileS = 1 m.trT = nil m.x0, m.y0 = w.x, w.y local a = G.kat(w.x - m.cx, w.y - m.cy) m.X, m.Y = naArenie(w, 18, w2(w.x, w.y, a, 4.4)) w.rot = a + 180 G.dzwiek("zryw", .9, 1.1)
			-- wielki dzban do środka pierścienia
			local x, y = m.cx, m.cy znacz(w, "p2dz1", w.x, w.y, 1.15, { X0 = w.x, Y0 = w.y, X = x, Y = y })
			Be.strefa(x, y, 3.3, 1.15, sila(w, 28, 34), w, function(X, Y) skorupy(X, Y) sypnij(X, Y, 2, 18, OGN, 9) G.dzwiek("wybuch", .8, 1.1) G.wstrzas(6) end)
		else
			local t = w.t - .5 - cz local e = min(1, t / .4) w.x, w.y, w.z = m.x0 + (m.X - m.x0) * e, m.y0 + (m.Y - m.y0) * e, 4 * 1.8 * e * (1 - e)
			if e >= 1 and w.ileS == 1 then w.ileS = 2 w.z = 0 local x, y = m.x0, m.y0 znacz(w, "p2iskra", w.x, w.y, .3, { X0 = w.x, Y0 = w.y, X = x, Y = y }) potem(w, .3, function() zapal(w, x, y, .07) end) end
			if m.palT then m.palT -= dt if m.palT <= 0 then m.palT, m.a0, w.ileS = nil, nil, nil stan(w, "p2pali") return end end
			if t > 2.6 then w.ileS, m.a0 = nil, nil dalej(w, .7) end
		end
	end

	-- ---------- 6. od 33%: siada na wieku kufra i sam zjeżdża na fali złota ----------
	function ZACZNIJ.p2surf(w, fa) local m = mozg(w) m.wr, m.wo = 0, g:NextInteger(0, 7) * 45 m.x0, m.y0, m.jaz = w.x, w.y, nil stan(w, "p2surf") napis("OPEN SESAME!", cZL, "and hold on tight") G.dzwiek("g_p2wielb", 1.1, .9) end
	function ATAK.p2surf(w, dt, dx, dy, d, fa)
		local m = mozg(w) w.kx, w.ky = 0, 0
		local j = m.jaz
		if not j then
			if m.wr >= 3 then stan(w, "p2krecz") w.z = 0 sypnij(w.x, w.y, 2, 34, ZLO, 10) G.dzwiek("wielkie", 1, .9) G.dzwiek("g_p2monety", 1.3, .8) G.wstrzas(8) return end
			local r = m.wo + m.wr * 135 m.wr += 1 local T0 = m.wr == 1 and 1.1 or .8
			local _, x, y, u, v, L = wrota(w, r, wbok(w, r), T0) m.jaz = { t = 0, x = x, y = y, u = u, v = v, L = L, r = r, T0 = T0, x0 = w.x, y0 = w.y }
			return
		end
		j.t += dt w.rot = j.r
		local sk = min(1, j.t / (j.T0 - .1))
		if sk < 1 then w.x, w.y, w.z = j.x0 + (j.x + j.u - j.x0) * sk, j.y0 + (j.y + j.v - j.y0) * sk, 4 * 3.4 * sk * (1 - sk)
		else
			local s = max(1, (j.t - j.T0) * VZ) if s >= j.L - 1.5 then m.jaz = nil return end
			w.x, w.y, w.z = j.x + j.u * s, j.y + j.v * s, .7 + abs(sin(j.t * 9)) * .5
		end
	end
	function ATAK.p2krecz(w, dt, dx, dy, d, fa) w.kx, w.ky = 0, 0 w.z = 0 if w.t > 2.1 then dalej(w, .3) end end

	-- ---------- ryk między fazami ----------
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .35 then w.bum = true G.dzwiek("g_lew", 1, 1.6) G.dzwiek("werbel", .8, 1.2) G.wstrzas(8) sypnij(w.x, w.y, 3, 26, SKO, 9) Be.ciag(w.x, w.y, 10, -11, .5, w) end
		if w.t > 1.5 then dalej(w, .1) end
	end
	local CZEKA = { p2wali = true, p2zad = true, p2chlusta = true, p2krzesze = true, p2pali = true, p2haslo = true, p2gwizd = true, p2slizg = true, p2surf = true, p2krecz = true }
	function RU.p2ali(w, dt, dx, dy, d, gon)
		w.t += dt
		local m = mozg(w)
		for i = #m.cz, 1, -1 do local q = m.cz[i] q.t -= dt if q.t <= 0 then table.remove(m.cz, i) q.f() end end
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and not CZEKA[w.stan] then
			w.fazaB = fa w.ileS = nil m.nast = fa == 2 and "p2slizg" or "p2surf" m.ost = m.nast w.z = 0 stan(w, "ryczy") return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.z = 0
		m.czeka = (m.czeka or .5) - dt
		obrot(w, G.cel(w, dx, dy), 320 * dt)
		if d > 5 then if w.stan ~= "idzie" then w.stan = "idzie" end N.gonKota(w, dx, dy, 6.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if m.czeka <= 0 then ZACZNIJ[wybierz(w, fa)](w, fa) end
	end
end

-- ---------- który obrazek ----------
local ILE = { { "stoi", 5 }, { "idzie", 8 }, { "wali", 4 }, { "rzuca", 2 }, { "iskra", 3 }, { "sezam", 4 }, { "gwizd", 2 }, { "zad", 2 }, { "slizg", 2 }, { "surf", 2 }, { "pali", 2 }, { "oglusz", 4 }, { "ryczy", 2 } }
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "p2nozka" then local f = st == "p2drzy" and 8 + floor(czas * 14) % 2 or floor(w.faza or 0) % 8 local b = floor(w.dx) % 2 + 1 return duszek(`p2noz{b}{r}{f}`, W.nozka, r * 22.5, f, b) end
	local function s(an, f) return duszek(`p2ali{an}{r}{f}`, W.ali, r * 22.5, an, f) end
	if st == "scena" then
		if w.an == "dzban" then return duszek(`p2dzbA{r}{w.fr}`, W.dzban, r * 22.5, w.fr) elseif w.an == "wdzbanie" then return duszek(`p2wdz{r}{w.fr}`, W.wdzbanie, r * 22.5, w.fr) end
		return s(w.an or "stoi", w.fr or 0)
	elseif st == "idzie" then return s("idzie", floor(w.faza * .8) % 8)
	elseif st == "p2wali" then
		if not w.bum then return t == 0 and s("idzie", floor((w.faza or 0) * .6) % 8) or s("stoi", 0) end
		local kd = ({ .7, .62, .54 })[w.fazaB or 1] return s("wali", t < kd - .08 and floor(t * 9) % 2 or t < kd + .16 and 2 or 3)
	elseif st == "p2zad" then return s("zad", floor(t / .15) % 2)
	elseif st == "p2chlusta" then return s("rzuca", t < .3 and 0 or floor((t - .35) / .135) % 2 == 0 and 1 or 0)
	elseif st == "p2krzesze" then return s("iskra", t < .62 and floor(t * 12) % 2 or t < 1.1 and 2 or 2)
	elseif st == "p2pali" then return s("pali", floor(t * 9) % 2)
	elseif st == "p2haslo" then return s("sezam", (t < .55 and 0 or 2) + floor(t * 9) % 2)
	elseif st == "p2gwizd" then return s("gwizd", floor(t * 8) % 2)
	elseif st == "p2slizg" then if w.ileS and w.ileS > 0 then return s("iskra", 2) end return s(t < .5 and "rzuca" or "slizg", t < .5 and 1 or floor(t * 6) % 2)
	elseif st == "p2surf" then return s("surf", floor(t * 8) % 2)
	elseif st == "p2krecz" or st == "oglusz" then return s("oglusz", floor(t * 6) % 4)
	elseif st == "ryczy" then return s("ryczy", floor(t * 10) % 2) end
	return s("stoi", floor(czas * 4) % 4)
end
function Bo.zadania(l, duszek)
	for r = 0, 15 do
		for _, q in ILE do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p2ali{q[1]}{r}{f}`, W.ali, r * 22.5, q[1], f) end) end end
		for f = 0, 9 do for b = 1, 2 do table.insert(l, function() duszek(`p2noz{b}{r}{f}`, W.nozka, r * 22.5, f, b) end) end end
	end
	for f = 0, 3 do table.insert(l, function() duszek(`p2dzbA2{f}`, W.dzban, 45, f) end) table.insert(l, function() duszek(`p2wdz2{f}`, W.wdzbanie, 45, f) end) end
	for f = 0, 5 do table.insert(l, function() duszek("p2plom" .. f, W.plomien, f) end) end
end

-- ---------- wejście: na środku stoi osiem dzbanów. W jednym uchyla się pokrywka… ----------
Bo.SCENKA = { dl = 5.6, im = 4, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.dx, w.dy
	w.dzb = t
	if t < 2.7 then
		w.an, w.fr = "dzban", t < .7 and 0 or t < 1.2 and 1 or t < 1.7 and 2 or t < 2 and 0 or 3
		if N.raz("o" .. w.fr .. floor(t)) then G.dzwiek(w.fr == 0 and "g_kamien" or "g_pop", .7, 1.3) end
		if t > 2 and N.raz("glowa") then G.dzwiek("g_smiechK", 1, .7) end
	elseif t < 3.2 then
		local e = (t - 2.7) / .5 w.an, w.fr, w.z = "wali", 0, sin(e * pi) * 3
		if N.raz("hop") then G.dzwiek("rozbicie", 1.2, .8) G.dzwiek("g_piskK", 1, .8) G.wstrzas(5) N.pyl(w.x, w.y, 2, 34, SKO, 10) end
	elseif t < 3.55 then w.an, w.fr = "wali", 2 if N.raz("bum") then G.dzwiek("wielkie", 1, .9) G.dzwiek("rozbicie", 1, .9) G.wstrzas(8) N.pyl(w.x, w.y, 3, 30, SKO, 9) end
	elseif t < 4.5 then w.an, w.fr = "ryczy", floor(t * 10) % 2 if N.raz("ryk") then G.dzwiek("g_lew", 1.1, 1.5) G.dzwiek("werbel", .9, 1.2) G.wstrzas(6) end
	else w.an, w.fr = "zad", floor(t / .15) % 2 w.rot = 225 if N.raz("k" .. floor(t / .3)) then G.dzwiek("g_p2klask", .8, 1.5) end end
	-- pozostałe dzbany pękają po kolei, jakby ktoś po nich przebiegł
	for i = 0, 6 do if t > 4.5 + i * .13 and N.raz("d" .. i) then local a = i * .898 + .5 G.dzwiek("rozbicie", .5, 1 + i * .06) N.pyl(w.dx + cos(a) * 5.4, w.dy + sin(a) * 5.4, 1, 10, SKO, 7) end end
end }
-- ---------- pokonany: poślizgnął się na własnej oliwie, a dzban numer 41 tylko na to czekał ----------
Bo.PADA = { dl = 5, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	if t < .7 then w.an, w.fr = "slizg", floor(t * 9) % 2 if N.raz("a") then G.dzwiek("g_piskK", 1.1, .8) G.dzwiek("szur", 1, .8) N.pyl(w.x, w.y, 2, 14, OLI, 5) end
	elseif t < 1.6 then
		local e = (t - .7) / .9 w.an, w.fr, w.z = "pali", floor(t * 9) % 2, sin(e * pi) * 4.6 w.rot = 45 + floor(e * 8) * 45 w.x, w.y = w.sx + e * 1.2, w.sy + e * 1.2
		if N.raz("hop") then G.dzwiek("zryw", 1.1, .8) end
	else
		w.x, w.y = w.sx + 1.2, w.sy + 1.2 w.an, w.fr = "wdzbanie", t < 3.6 and floor(t * 8) % 4 or floor(t * 2) % 4
		if N.raz("plum") then G.dzwiek("g_gong", 1, 1.4) G.dzwiek("cialo", 1.2, .7) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 26, PYL, 8) end
		if t < 3.6 and N.raz("n" .. floor(t / .4)) then G.dzwiek("g_piskK", .5, 1.2) end
		if t > 3.7 and N.raz("cisza") then G.dzwiek("g_pop", .9, .7) N.pyl(w.x, w.y, 1.6, 12, ZLO, 5) end
	end
end }
return Bo
