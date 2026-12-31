--!native
--!optimize 2
-- Bossowie: HISS & HERS, bliźniacze kocie demonice z jednym wspólnym życiem. HISS pali, HERS mrozi.
-- Zwykły atak: drapią w tej samej chwili z dwóch stron, więc ucieka się w bok. Ich pomysł: rozciągają między sobą płonącą nić i zamiatają nią arenę; kto odbiegnie dość daleko, naciągnie ją tak, że pęknie i obie się przewrócą.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, M = require(script.Parent.Pie4n), require(script.Parent.Pie5p1m)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {}, M = M }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, CZ, CZJ, ISK, TO, TOJ, TOC, ZL = PAL.papier, PAL.i0law, PAL.i0lawj, PAL.i0iskr, PAL.i5ton, PAL.i5tonj, PAL.i5tonc, PAL.i5zlo
local OGN, LOD, OBA = { CZ, CZJ, ISK }, { TO, TOJ, PAP }, { CZ, TO, PAP, ISK }
for k, f in M.POC do B.POC[k] = f end
function B.POC.i5nitka(f) local o = R.model(45, 1.4) local g = f > 3 Na.kr(o, 0, 0, 6 + f % 2 * .4, 2.4, 2.2, g and PAP or f % 4 < 2 and CZ or TO) o:m(0, 0, 8 + f % 2, 1.4, 1.4, 1.8, g and CZ or f % 4 < 2 and ISK or TOJ) return R.duszek(o, { prog = .5 }) end
B.T = {
	i5hiss = { n = "HISS & HERS", hp = 450000, bije = 4.6, exp = 380, zl = { 1700, 2200 }, r = 1.1, wys = 5, pas = 7, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, zyw = 15, boss = true, dud = true, kol = OBA },
	i5hers = { n = "HERS", hp = 450000, exp = 0, zl = { 0, 0 }, r = 1.1, wys = 5, pas = 7, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, dud = true, kol = LOD },
}
B.STANY = { "i5drap", "i5nic", "i5zamiana", "i5tango", "i5duet", "i5zalew", "i5lezy", "i5calus", "i5niema" }
local G_ = nil
local AR = 16

function B.start(N, RU)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	G_ = G
	local cCZ, cTO, cPA = O.c(CZ), O.c(TO), O.c(PAP)
	local S = {}
	local function bliz(q) return q.v and q.v.hp > 0 and q.v or nil end
	local function dym(x, y, k) table.insert(poc, { typ = "i5obl", x = x, y = y, z = 0, t = 0, dl = .4, stoi = true, fr = function(p) return min(3, floor(p.t * 10)) + (k == 2 and 4 or 0) end }) sypnij(x, y, 1, 12, k == 2 and LOD or OGN, 6) end
	local function skacz(v, x, y, k) dym(v.x, v.y, k) v.x, v.y = x, y dym(x, y, k) end
	local U
	U = Na.boss({ N = N, S = S, ZA = "i5drap", SILA = { 1, 1.1, 1.2 }, odp = { .75, .55, .4 },
		POPIS = { { "i5nic", "i5zamiana", "i5tango" }, { "i5duet", "i5nic", "i5tango", "i5zamiana" }, { "i5zalew", "i5nic", "i5duet", "i5tango", "i5zalew", "i5zamiana" } },
		gniew = function(w) G.dzwiek("g_smiechK", 1.2, .7) G.dzwiek("wielkie", 1, .9) G.wstrzas(7) sypnij(w.x, w.y, 3, 36, OBA, 10) end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 360 * dt) if d > 4 then w.stan = "idzie" N.gonKota(w, dx, dy, 6.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	-- HERS staje naprzeciw siostry, po drugiej stronie kotka
	local function naprzeciw(w, dx, dy, r) local d = max(.1, sqrt(dx * dx + dy * dy)) local X, Y = Na.przytnij(w, w.x + dx + dx / d * r, w.y + dy + dy / d * r, AR) return X, Y end

	-- DOUBLE SCRATCH: jedna drapie od przodu, druga w tej samej chwili od tyłu
	function S.i5drap(w, dt, dx, dy, d, q, fa)
		local v = bliz(q)
		if not w.bum then
			w.bum, q.ile, q.et = true, (q.ile or 0) + 1, .34
			if d > 4.4 then local cx, cy = G.kier(G.cel(w, dx, dy)) local X, Y = Na.przytnij(w, w.x + dx - cx * 3.2, w.y + dy - cy * 3.2, AR) skacz(w, X, Y, 1) end
			if v then local X, Y = naprzeciw(w, G.kot.x - w.x, G.kot.y - w.y, 3.2) skacz(v, X, Y, 2) end G.dzwiek("g_pop", .7, 1.3)
		end
		if w.t < q.et then obrot(w, G.cel(w, dx, dy), 900 * dt) if v then v.rot = G.kat(G.kot.x - v.x, G.kot.y - v.y) end
		elseif not q.cios then
			q.cios = true Be.stozek(w.x, w.y, w.rot, 40, 5.4, .55, sila(w, 20, 26), w, function() G.dzwiek("bron", .9, 1.3) G.wstrzas(2.5) end, { kolor = cCZ })
			if v then Be.stozek(v.x, v.y, v.rot, 40, 5.4, .55, sila(w, 20, 26), w, function() G.dzwiek("bron", .8, 1.6) end, { kolor = cTO }) end
		end
		if w.t > q.et + .95 then q.cios = nil if q.ile < (fa == 1 and 1 or 2) then stan(w, "i5drap") else wolny(w) end end
	end
	-- THE HOT LINE: nić kręci się wokół kotka; im dalej on ucieka, tym mocniej się napina
	function S.i5nic(w, dt, dx, dy, d, q, fa)
		local v = bliz(q) if not v then wolny(w) return end
		w.kx, w.ky, v.kx, v.ky = 0, 0, 0, 0
		local kx, ky = w.x + dx, w.y + dy
		if not w.bum then
			w.bum = true q.mx, q.my = Na.przytnij(w, kx, ky, 9) q.a, q.str, q.len, q.nap = los(0, 2 * pi), los(0, 1) < .5 and 1 or -1, 7, 0 G.dzwiek("g_smiechK", .9, 1) G.dzwiek("wezel", 1, 1.4) Na.baner("THE HOT LINE!", "run away from it until it snaps", ISK)
			skacz(w, q.mx + cos(q.a) * 7, q.my + sin(q.a) * 7, 1) skacz(v, q.mx - cos(q.a) * 7, q.my - sin(q.a) * 7, 2)
			q.kor = {} for i = 1, 11 do table.insert(q.kor, Na.obraz(N, w, "i5nitka", w.x, w.y, 0, 12, function(p) local e = i / 12 * 2 - 1 p.x, p.y = q.mx + (w.x - q.mx) * e, q.my + (w.y - q.my) * e if e < 0 then p.x, p.y = q.mx + (v.x - q.mx) * -e, q.my + (v.y - q.my) * -e end return (q.nap > .6 and floor(p.t * 12) % 2 == 0 and 4 or e > 0 and 0 or 2) + floor(p.t * 10 + i) % 2 end)) end
		end
		local function koniec() for _, p in q.kor or {} do p.t = 99 end q.kor = nil end
		q.koniec = koniec
		if w.t > .9 then
			q.a += dt * q.str * (.95 + fa * .15) local ox, oy = kx - q.mx, ky - q.my local od = sqrt(ox * ox + oy * oy)
			q.mx += ox * .5 * dt q.my += oy * .5 * dt
			-- naciąg rośnie, gdy kotek jest daleko od środka nici
			q.nap = math.clamp(q.nap + (od > 5 and dt * .55 or -dt * .35), 0, 1) q.len = 7 + q.nap * 3.6
			if floor(w.t / .35) ~= floor((w.t - dt) / .35) and q.nap > .3 then G.dzwiek("wezel", .6, 1 + q.nap) end
			local c, s = cos(q.a), sin(q.a) local wz, po = ox * c + oy * s, abs(-ox * s + oy * c)
			if po < .75 and abs(wz) < q.len and w.t > (q.zd or 0) then q.zd = w.t + .8 G.boli(sila(w, 17, 22), -s * q.str, c * q.str, 8, w, wz > 0 and "ogien" or "mroz") end
			if q.nap >= 1 then
				koniec() q.zd = nil G.dzwiek("g_p5peka", 1.2, 1.3) G.dzwiek("g_piskK", 1, .8) G.wstrzas(7) sypnij(q.mx, q.my, 3, 40, OBA, 10) Na.nap("SNAP!", ISK, 1.6) stan(w, "i5lezy") return
			end
		end
		w.x, w.y = Na.przytnij(w, q.mx + cos(q.a) * q.len, q.my + sin(q.a) * q.len, 18) v.x, v.y = Na.przytnij(w, q.mx - cos(q.a) * q.len, q.my - sin(q.a) * q.len, 18)
		w.rot, v.rot = G.kat(q.mx - w.x, q.my - w.y), G.kat(q.mx - v.x, q.my - v.y)
		if w.t > 6.4 then koniec() q.zd = nil wolny(w, .5) end
	end
	function S.i5lezy(w) w.kx, w.ky = 0, 0 if w.t > 3.4 then wolny(w, .4) end end
	-- SWITCHEROO: znikają w dymie i zamieniają się miejscami; tam, gdzie się pojawią, wybucha ogień i mróz
	function S.i5zamiana(w, dt, dx, dy, d, q, fa)
		local v = bliz(q) if not v then wolny(w) return end
		if not w.bum then w.bum, q.nr_ = true, 0 end
		local n, te = 2 + fa, .85
		if q.nr_ < n and w.t > .15 + q.nr_ * te then
			q.nr_ += 1 local X, Y = G.za(w, .3) X, Y = Na.przytnij(w, X, Y, AR) local a = los(0, 2 * pi) local r = 3.2
			local c, s = cos(a) * r, sin(a) * r if q.nr_ % 2 == 0 then c, s = -c, -s end
			q.cx, q.cy, q.vx, q.vy, q.sk = X + c, Y + s, X - c, Y - s, w.t + .5 dym(w.x, w.y, 1) dym(v.x, v.y, 2) w.pod, v.pod = true, true G.dzwiek("g_pop", .8, 1.2 + q.nr_ * .1)
			Be.strefa(q.cx, q.cy, 2.9, .62, sila(w, 19, 25), w, function(x, y) sypnij(x, y, 2.2, 18, OGN, 8) G.dzwiek("ogien", .8, 1.4) G.wstrzas(2.5) end, cCZ, "ogien") Be.strefa(q.vx, q.vy, 2.9, .62, sila(w, 19, 25), w, function(x, y) sypnij(x, y, 2.2, 18, LOD, 8) G.dzwiek("lod", .8, 1.2) end, cTO, "mroz")
		end
		if q.sk and w.t > q.sk then q.sk, w.pod, v.pod = nil, nil, nil w.x, w.y, v.x, v.y = q.cx, q.cy, q.vx, q.vy w.rot, v.rot = G.kat(G.kot.x - w.x, G.kot.y - w.y), G.kat(G.kot.x - v.x, G.kot.y - v.y) end
		if w.t > .15 + n * te + .5 then w.pod, v.pod = nil, nil wolny(w, .8) end
	end
	-- LAST TANGO: tańczą w spirali od środka do brzegu, zostawiają ogień i lód, a na końcu wracają
	function S.i5tango(w, dt, dx, dy, d, q, fa)
		local v = bliz(q) if not v then wolny(w) return end
		w.kx, w.ky, v.kx, v.ky = 0, 0, 0, 0
		if not w.bum then w.bum, q.a, q.str, q.tik = true, los(0, 2 * pi), los(0, 1) < .5 and 1 or -1, 0 G.dzwiek("g_smiechK", .8, 1.2) skacz(w, w.dx + cos(q.a) * 2, w.dy + sin(q.a) * 2, 1) skacz(v, w.dx - cos(q.a) * 2, w.dy - sin(q.a) * 2, 2) end
		if w.t < .7 then return end
		local e = (w.t - .7) / 3.6 local r = 2 + 12.5 * (1 - abs(min(1, e) * 2 - 1) ^ 1.5) q.a += dt * q.str * (2.5 - r * .07)
		w.x, w.y, v.x, v.y = w.dx + cos(q.a) * r, w.dy + sin(q.a) * r, w.dx - cos(q.a) * r, w.dy - sin(q.a) * r local kie = math.deg(q.a) + 90 + 90 * q.str w.rot, v.rot = kie, kie + 180
		q.tik -= dt
		if q.tik < 0 then
			q.tik = .24 - fa * .02 G.dzwiek("krok", .5, 1.3) Be.kaluza(w.x, w.y, 1.15, 2.3, { dmg = sila(w, 5, 7), ef = "ogien", kolor = cCZ }) Be.kaluza(v.x, v.y, 1.15, 2.3, { dmg = sila(w, 5, 7), ef = "mroz", kolor = cTO })
			local k = floor(w.t / .24) if k % 3 == 0 then for i, z in { w, v } do local a = q.a + (i - 1) * pi + pi / 2 * -q.str table.insert(poc, { typ = "i5serce", x = z.x, y = z.y, z = .6, vx = cos(a) * 7, vy = sin(a) * 7, t = 0, dl = 2, dmg = sila(w, 14, 19), kto = w, r = .8, fr = function(p) return i - 1 + floor(p.t * 6) % 2 * 2 end }) end end
		end
		for i, z in { w, v } do local a, b = G.kot.x - z.x, G.kot.y - z.y if a * a + b * b < 2.6 and w.t > (q.zd or 0) then q.zd = w.t + 1 local s = max(.1, sqrt(a * a + b * b)) G.boli(sila(w, 16, 21), a / s, b / s, 9, w, i == 1 and "ogien" or "mroz") end end
		if e >= 1 then q.zd = nil oglusz(w, 1.6) end
	end
	-- DUET (od 66%): śpiewają na zmianę, każda wysyła swoją połowę pierścienia; trzeba przechodzić na stronę tej, która milczy
	function S.i5duet(w, dt, dx, dy, d, q, fa)
		local v = bliz(q) if not v then wolny(w) return end
		w.kx, w.ky, v.kx, v.ky = 0, 0, 0, 0
		if not w.bum then w.bum, q.nr_ = true, 0 local X, Y = w.dx, w.dy skacz(w, X - 1.6, Y - 1.6, 1) skacz(v, X + 1.6, Y + 1.6, 2) q.kto = floor(los(0, 1.99)) Na.baner("THE DUET!", "stand on the side that is not singing", TOJ) end
		w.rot, v.rot = 45, 45
		local n, te = 5 + fa, .95 - fa * .07
		if q.nr_ < n and w.t > .9 + q.nr_ * te then
			q.nr_ += 1 q.kto = q.nr_ % 3 == 0 and q.kto or 1 - q.kto local sinu = q.kto == 0 local z = sinu and w or v q.spi = q.kto G.dzwiek(sinu and "g_wycie" or "g_upior", .8, sinu and 1.6 or 1.8) G.krag(z.x, z.y, 2, .4, sinu and cCZ or cTO)
			Be.fala(w.dx, w.dy, 1.5, 18, 9.5, sila(w, 17, 22), w, { kolor = sinu and cCZ or cTO, rot = sinu and G.kat(-1, -1) or G.kat(1, 1), luk = 88, ef = sinu and "ogien" or "mroz" }) sypnij(z.x, z.y, 1.4, 10, sinu and OGN or LOD, 7)
		end
		if w.t > .9 + n * te + .6 then q.spi = nil wolny(w, .6) end
	end
	-- FIRE OR ICE (od 33%): jedna z nich zalewa połowę areny ogniem albo lodem; bezpieczna jest zawsze ta druga
	function S.i5zalew(w, dt, dx, dy, d, q, fa)
		local v = bliz(q) if not v then wolny(w) return end
		w.kx, w.ky, v.kx, v.ky = 0, 0, 0, 0
		if not w.bum then w.bum, q.nr_, q.kto = true, 0, floor(los(0, 1.99)) skacz(w, w.dx - 5.8, w.dy - 5.8, 1) skacz(v, w.dx + 5.8, w.dy + 5.8, 2) Na.baner("FIRE OR ICE?", "only one half of the floor is safe", ISK) G.dzwiek("g_p5czar", 1, 1.2) end
		w.rot, v.rot = 45, 45
		if q.nr_ < 4 and w.t > .9 + q.nr_ * 1.5 then
			q.nr_ += 1 if q.nr_ ~= 3 then q.kto = 1 - q.kto end local sinu = q.kto == 0 q.spi = q.kto G.dzwiek("g_babelki", 1, sinu and .8 or 1.3)
			Be.stozek(w.dx, w.dy, sinu and G.kat(-1, -1) or G.kat(1, 1), 88, 18, 1.25, sila(w, 27, 34), w, function() G.dzwiek("g_p2fala", 1, 1) G.dzwiek(sinu and "ogien" or "lod", 1, .8) G.wstrzas(5) local s = sinu and -1 or 1 for i = 1, 9 do sypnij(w.dx + s * los(1, 11), w.dy + s * los(1, 11), 2, 7, sinu and OGN or LOD, 8) end end, { kolor = sinu and cCZ or cTO, ef = sinu and "ogien" or "mroz" })
		end
		if w.t > .9 + 4 * 1.5 + .5 then q.spi = nil oglusz(w, 1.8) end
	end

	function RU.i5hiss(w, dt, dx, dy, d, gon)
		local q = U.mozg(w)
		if not bliz(q) and gon and not w.czeka then
			local v = N.przywolaj(w, 1, "i5hers") if v then v.x, v.y = naprzeciw(w, dx, dy, 3.5) v.dx, v.dy, v.el, v.mhp = w.dx, w.dy, nil, w.mhp v.hp = v.mhp q.v = v dym(v.x, v.y, 2) end
		end
		if q.kor and w.stan ~= "i5nic" and q.koniec then q.koniec() end
		U.mysl(w, dt, dx, dy, d, gon)
		local v = bliz(q) if not v then return end
		-- życie jest wspólne: co dostanie HERS, traci HISS
		if v.hp < v.mhp then w.hp = max(1, w.hp - (v.mhp - v.hp)) v.hp = v.mhp end
		if w.stan == "ryczy" or w.stan == "oglusz" or w.stan == "i5lezy" then v.kx, v.ky = 0, 0 v.pod = w.stan == "ryczy" and w.pod or nil
		elseif w.stan == "idzie" or w.stan == "stoi" then v.pod = nil
			local X, Y = naprzeciw(w, dx, dy, 3.6) local a, b = X - v.x, Y - v.y obrot(v, G.kat(G.kot.x - v.x, G.kot.y - v.y), 420 * dt) if a * a + b * b > 1 then v.idz_ = true N.gonKota(v, a, b, 6.8, dt) else v.idz_ = nil end
		end
	end
	function RU.i5hers(w) if not w.pan or w.pan.hp <= 0 then Na.zgas(G, w) end end
end

-- ---------- scenki ----------
-- Na moście stoi HISS, sama. Mówi do kotka, a HERS puka go od tyłu. Kotek się odwraca, one już stoją razem.
B.SCENKI.i5hiss = { dl = 5, im = 3.4, f = function(w, t, N)
	local G = N.G w.fazaB, w.rot, w.z, w.pod = 1, 45, 0, nil w.x, w.y = w.dx - 1.7, w.dy - 1.7
	local function druga(an, f) table.insert(G.poc(), { wy = true, typ = "i5dr", x = w.dx + 1.7, y = w.dy + 1.7, z = 0, t = 0, dl = .034, stoi = true, fr = function() return an * 8 + f end }) end
	if t < .6 then w.stan, w.t = "i5niema", t if N.raz("dy") then N.pyl(w.x, w.y, 1.6, 30, OGN, 8, 1) G.dzwiek("ogien", 1, 1.2) end
	elseif t < 2 then w.stan, w.t = "i5calus", t - .6 if N.raz("sm") then G.dzwiek("g_smiechK", 1, .9) end
	elseif t < 3.3 then w.stan, w.t = "stoi", t if N.raz("to") then G.dzwiek("lod", 1, 1.2) G.dzwiek("g_smiechK", 1, 1.3) N.pyl(w.dx + 1.7, w.dy + 1.7, 1.6, 34, LOD, 8, 1) end druga(1, floor(t * 3) % 2)
	else N.ryk(w, "ryk", .7) druga(2, floor(t * 9) % 2) if N.raz("ra") then G.dzwiek("g_wycie", .9, 1.6) G.dzwiek("g_upior", .9, 1.7) N.pyl(w.dx, w.dy, 4, 44, OBA, 10, 2) end end
end }
-- Obie padają jedna na drugą, obrażają się na siebie i odchodzą każda w swoją stronę, w dwóch obłokach dymu.
B.SMIERC = { i5hiss = { dl = 4.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.pod, w.z = nil, 0 B.czasS = t
	local function druga(an, f, x) table.insert(G.poc(), { wy = true, typ = "i5dr", x = w.sx + x, y = w.sy + x, z = 0, t = 0, dl = .02, stoi = true, fr = function() return an * 8 + f end }) end
	if t < 1.3 then w.x, w.y, w.rot, w.stan, w.t = w.sx - 1.2, w.sy - 1.2, 45, "oglusz", t druga(3, floor(t * 5) % 4, 1.2) if N.raz("p") then G.dzwiek("g_piskK", 1, .8) end
	elseif t < 2.6 then w.x, w.y, w.rot, w.stan, w.t = w.sx - 1.2, w.sy - 1.2, 45, "ryczy", t druga(2, floor(t * 8) % 2, 1.2) if N.raz("kl") then G.dzwiek("g_kruk", .8, 1.6) G.dzwiek("g_piskK", 1, 1.3) end if N.raz("ks" .. floor(t / .3)) then N.pyl(w.sx, w.sy, 1, 6, OBA, 6, 2) end
	elseif t < 3.7 then local e = (t - 2.6) * 3 w.x, w.y, w.rot, w.stan, w.t = w.sx - 1.2 - e, w.sy - 1.2 - e, 225, "idzie", t w.faza = t * 12 druga(4, floor(t * 12) % 8, 1.2 + e)
	else w.stan, w.t = "i5niema", t if N.raz("bu") then G.dzwiek("g_pop", 1.2, .8) G.dzwiek("wiwat", .9, 1) for i, k in { OGN, LOD } do local s = i == 1 and -4.5 or 4.5 N.pyl(w.sx + s, w.sy + s, 1.8, 34, k, 9, 1) end end end
end } }
-- siostra w scenkach: numer = poza * 8 + klatka
local DR = { { 45, "stoi" }, { 45, "ryczy" }, { 45, "oglusz" }, { 45, "idzie" } }
function B.POC.i5dr(f) local d = DR[floor(f / 8)] or DR[1] return M.siostra(floor(f / 8) == 4 and 45 + 0 or d[1], 2, d[2], f % 8 % ({ stoi = 4, ryczy = 2, oglusz = 4, idzie = 8 })[d[2]]) end

-- ---------- rysowanie ----------
function B.poza(w, kto, czas)
	local p = kto == 2 and w.pan or w local st, t = p.stan, p.t local q = type(p.wol) == "table" and p.wol or {}
	if st == "i5drap" then local e = q.et or .34 return "drapie", t < e + .5 and 0 or t < e + .62 and 1 or 2
	elseif st == "i5nic" then return "nic", (q.nap or 0) > .5 and floor(czas * 9) % 2 or 0 elseif st == "i5tango" then return "tango", floor(czas * 9) % 8
	elseif st == "i5duet" then if q.spi == kto - 1 then return "spiew", floor(czas * 8) % 2 end return "stoi", floor(czas * 3) % 4 elseif st == "i5zalew" then if q.spi == kto - 1 then return "podnosi", floor(czas * 6) % 2 end return "stoi", floor(czas * 3) % 4
	elseif st == "i5lezy" then return "lezy", floor(czas * 5) % 2 elseif st == "oglusz" then return "oglusz", floor(czas * 5) % 4 elseif st == "ryczy" then return "ryczy", floor(czas * 9) % 2 elseif st == "i5calus" then return "calus", t < .6 and 0 or 1 end
	if kto == 1 and st == "idzie" or kto == 2 and w.idz_ then return "idzie", floor(w.faza) % 8 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { nic = true, tango = true, lezy = true, oglusz = true, ryczy = true, drapie = true }
local JEDEN = { spiew = true, podnosi = true, calus = true }
function M.nic() local o = R.model(0, 1) o:m(0, 0, 0, .2, .2, .2, PAP) return R.duszek(o, { prog = .9 }) end
function B.rysuj(w, duszek, czas, r)
	if w.pod and w.stan ~= "ryczy" or w.stan == "i5niema" or w.typ == "i5hers" and w.pan and w.pan.stan == "i5zamiana" and w.pan.pod then return duszek("i5nic_", M.nic) end
	local kto = w.typ == "i5hers" and 2 or 1 local an, f = B.poza(w, kto, czas) if JEDEN[an] then r = 2 elseif OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i5si{kto}{an}{r}/{f}`, M.siostra, r * 22.5, kto, an, f)
end
function B.zadania(d)
	for k = 1, 2 do for r = 0, 15 do for an, n in { stoi = 4, idzie = 8 } do for f = 0, n - 1 do d(`i5si{k}{an}{r}/{f}`, M.siostra, r * 22.5, k, an, f) end end
		if r % 2 == 0 then for an, n in { drapie = 3, nic = 2, tango = 8, lezy = 2, oglusz = 4, ryczy = 2 } do for f = 0, n - 1 do d(`i5si{k}{an}{r}/{f}`, M.siostra, r * 22.5, k, an, f) end end end end
		for an, n in { spiew = 2, podnosi = 2, calus = 2 } do for f = 0, n - 1 do d(`i5si{k}{an}2/{f}`, M.siostra, 45, k, an, f) end end end
end
-- nić na podłodze: dwa kolory, które bieleją, gdy zaraz pęknie, i pasek naciągu przy środku
function B.podloga(ekran)
	Na.napisy(ekran)
	local w = Na.szukaj(G_, "i5hiss") if not w or w.hp <= 0 or w.stan ~= "i5nic" then return end
	local q = type(w.wol) == "table" and w.wol or nil if not q or not q.v or not q.mx then return end
	local bl = q.nap > .6 and floor(w.t * 12) % 2 == 0
	for i = -14, 14 do local e = i / 14 local z = e > 0 and w or q.v local X, Y = ekran(q.mx + (z.x - q.mx) * abs(e), q.my + (z.y - q.my) * abs(e)) O.krag(X, Y, .34 + q.nap * .1, 1, O.c(bl and PAP or e > 0 and CZ or TO)) end
	local X, Y = ekran(q.mx, q.my) O.krag(X, Y, 5, 0, O.c(PAP)) O.krag(X, Y, 5 * q.nap, .15, O.c(ISK))
end
return B
