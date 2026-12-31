--!native
--!optimize 2
-- Boss ruin 4, poziom 2: LAVA LLAMA, gorąca diwa. Zwykły atak: pluje lawą i zanim plwocina spadnie, jest już dwa susy obok.
-- Jej pomysł: THE FLOOR IS LAVA! Cała arena zalewa się lawą, zostaje kilka kamieni z kocią łapką, za każdym razem mniejszych, a ona surfuje w ciemnych okularach. Gdy długo stoi, zastyga na własny pomnik: rozbity na czas zostawia ją zupełnie gołą.
-- Od 66 % przez arenę skacze pochód małych lam, od 33 % goni kotka kłębek wełny, a pociągnięta nić wybucha na całej długości. Wygląd jest w Azt4p2d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, H = require(script.Parent.Azt4p2d), require(script.Parent.Azt4h)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local LA, LJ, LB, LC, LR, BA, BC, BJ, PO = PAL.a4law, PAL.a4lawj, PAL.a4lawb, PAL.a4lawc, PAL.a4lawr, PAL.a4baz, PAL.a4bazc, PAL.a4bazj, PAL.a4pop
B.T = { a4lama = { n = "LAVA LLAMA", hp = 270000, bije = 3.4, exp = 440, zl = { 780, 1000 }, r = 1.9, wys = 6, pas = 9.4, prog = 40, hoj = 6, od = 40, odr = 0, panc = 28, zyw = 5, boss = true, dud = true, kol = { BA, BC, BJ, LA, LJ, LR } } }
B.STANY = { "a4lpluj", "a4lpodloga", "a4lotrz", "a4lskala", "a4ldrama", "a4lklebek", "a4ltup", "a4lokno", "a4lprzest" }
local LAWA, ZUZ, PYL = { LA, LJ, LB, LC }, { BA, BC, BJ, LA }, { PO, PAL.a4popj, PAL.a4popc }
local G_, Be_, N_, kot, T = nil, nil, nil, nil, nil
local cA, cJ, cR = O.c(LA), O.c(LJ), O.c(LR)
local ZAL = 2.5 -- tyle sekund stoi lawa
local KAM = { a = 2.6, b = 2.2, c = 1.8 }

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	T = H.boss(N, { typ = "a4lama", okno = "a4lokno", przest = "a4lprzest", bliskoS = "a4ltup", poOkno = function(w) G.dzwiek("g_wielblad", .9, 1.2) sypnij(w.x, w.y, 2, 14, ZUZ, 6) end })
	local sila, stan, wolny, okno, za, naArenie = T.sila, T.stan, T.wolny, T.okno, T.za, T.naArenie
	-- plwocina leci łukiem, zostawia kałużę
	local function plun(w, X, Y, dl, r)
		table.insert(poc, { typ = "a4lplwo", X0 = w.x, Y0 = w.y, X = X, Y = Y, x = w.x, y = w.y, z = 4, t = 0, dl = dl, kto = w })
		Be.strefa(X, Y, r, dl, sila(w, 17, 22), w, function(x, y) sypnij(x, y, 1.2, 12, LAWA, 6) G.dzwiek("g_plusk", .7, .8) G.dzwiek("ogien", .5, 1.2) G.wstrzas(2) T.kaluza(w, x, y, r * .8, 3, { dmg = sila(w, 5, 6), ef = "ogien", kolor = cA }) end)
	end
	local S = {}
	function S.a4lokno(w, dt, dx, dy, d, q) if w.t > (q.okno or 2) then q.gola = nil wolny(w, .35) end end
	-- ZWYKŁY: plunięcie i sus w bok, na koniec serii potrójny wachlarz
	function S.a4lpluj(w, dt, dx, dy, d, q, fa)
		local n, t1, t2 = fa + 1, .42, ({ 1.06, .96, .86 })[fa]
		if w.t < t1 + .06 then obrot(w, G.cel(w, dx, dy), 460 * dt) end
		if not w.bum and w.t > t1 then
			w.bum = 1 G.dzwiek("g_p5kamlot", .9, 1.3) G.dzwiek("rzut", .8, .8) q.ile += 1
			local X, Y = w.x + dx + G.zx(w, .5), w.y + dy + G.zy(w, .5)
			if q.ile >= n then local a, e = G.kat(X - w.x, Y - w.y), max(4, sqrt((X - w.x) ^ 2 + (Y - w.y) ^ 2)) for i = -1, 1 do local u, v = G.kier(a + i * 27) plun(w, w.x + u * e, w.y + v * e, .62, 2) end else plun(w, X, Y, .56, 2.1) end
			-- sus: w tę stronę, gdzie więcej miejsca
			local u, v = -dy / max(d, .1), dx / max(d, .1) if ((w.x + u * 5 - w.dx) ^ 2 + (w.y + v * 5 - w.dy) ^ 2 > (w.x - u * 5 - w.dx) ^ 2 + (w.y - v * 5 - w.dy) ^ 2) ~= (los(0, 1) < .25) then u, v = -u, -v end
			q.sx, q.sy = w.x, w.y q.px, q.py = naArenie(w, w.x + u * 5.4 + dx * .12, w.y + v * 5.4 + dy * .12, 14.5)
		end
		if w.bum and w.t > t1 + .1 then
			local e = min(1, (w.t - t1 - .1) / .36) if w.bum == 1 then w.bum = 2 G.dzwiek("zryw", .6, 1.2) end
			if e < 1 then w.x, w.y, w.z = q.sx + (q.px - q.sx) * e, q.sy + (q.py - q.sy) * e, sin(e * pi) * 2.2 elseif w.bum == 2 then w.bum, w.z = 3, 0 G.dzwiek("g_kamien", .6, 1) G.wstrzas(2) sypnij(w.x, w.y, 1.4, 6, ZUZ, 4) end
		end
		if w.t > t2 then if q.ile < n then stan(w, "a4lpluj") else wolny(w) end end
	end
	-- POMYSŁ: PODŁOGA TO LAWA. Trzy zalania, za każdym razem kamieni jest mniej i są mniejsze
	function S.a4lpodloga(w, dt, dx, dy, d, q, fa)
		local zap = ({ 2.2, 2, 1.8 })[fa] local c = zap + ZAL + .5
		if not w.bum then w.bum, q.ile, q.kat = true, 0, G.kat(w.x - w.dx, w.y - w.dy) G.dzwiek("g_byk", 1, 1.2) G.dzwiek("g_babelki", 1, .6) G.wstrzas(5) H.krzyk("THE FLOOR IS LAVA!", "get on a paw stone", cR) end
		if q.ile < 3 and w.t > .5 + q.ile * c then
			q.ile += 1 q.pl = 0 local k = ({ "a", "b", "c" })[q.ile] local n, l = 6 - q.ile, {}
			G.dzwiek("grzeb", 1, .7) G.wstrzas(4)
			-- pierwszy kamień zawsze w zasięgu kotka
			for i = 1, n do
				local bx, by, bo = w.dx, w.dy, -1
				for _ = 1, 14 do
					local a, r = los(0, 6.28), i == 1 and los(3.6, 5.4) or los(4, 14.4) local x, y = (i == 1 and kot.x or w.dx) + cos(a) * r, (i == 1 and kot.y or w.dy) + sin(a) * r x, y = naArenie(w, x, y, 14.6)
					local o = 99 for _, p in l do o = min(o, (p[1] - x) ^ 2 + (p[2] - y) ^ 2) end if o > bo then bx, by, bo = x, y, o end
				end
				table.insert(l, { bx, by }) table.insert(poc, { typ = "a4lkam" .. k, x = bx, y = by, z = 0, t = 0, dl = zap + ZAL + .3, stoi = true, kto = w, wyspa = KAM[k], zap = zap }) sypnij(bx, by, 1.6, 8, ZUZ, 4)
			end
		end
		local t = w.t - .5 - (q.ile - 1) * c
		-- surfuje dookoła, od drugiej fazy pluje na kamień, na którym stoi kotek
		if w.t > .9 then
			local r = 12.4 q.kat += dt * (q.ile > 0 and t > zap and 46 or 26) local u, v = G.kier(q.kat) local X, Y = w.dx + u * r, w.dy + v * r local e = min(1, dt * 5) w.x += (X - w.x) * e w.y += (Y - w.y) * e w.rot = (q.kat + 90) % 360 w.z = 0
			if los(0, 1) < dt * 14 then sypnij(w.x, w.y, 1.6, 1, LAWA, 4) end
			if fa > 1 and q.pl < fa - 1 and t > zap + .4 + q.pl * .95 then q.pl += 1 plun(w, kot.x, kot.y, .82, 1.25) G.dzwiek("rzut", .7, .9) end
		end
		if q.ile == 3 and t > zap + ZAL + .4 then okno(w, 1.6) end
	end
	-- OTRZĄSA SIĘ: żużel spada trzema kręgami, coraz dalej od niej
	function S.a4lotrz(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_grzechot", 1, .6) end
		if q.ile < 4 and w.t > .45 + q.ile * .62 then
			q.ile += 1 local r, n = ({ 4.2, 8, 11.8, 6 })[q.ile], ({ 7, 11, 15, 9 })[q.ile] local a0 = los(0, 6.28) G.dzwiek("rzut", .8, .6 + q.ile * .1)
			for i = 1, n do
				local a = a0 + i / n * 2 * pi local X, Y = w.x + cos(a) * r, w.y + sin(a) * r
				if (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 < 330 then
					table.insert(poc, { typ = "a4lzuzel", X0 = w.x, Y0 = w.y, X = X, Y = Y, x = w.x, y = w.y, z = 4, t = 0, dl = .92, kto = w })
					Be.strefa(X, Y, 1.45, .92, sila(w, 16, 21), w, function(x, y) sypnij(x, y, .9, 5, ZUZ, 5) if i % 5 == 1 then G.dzwiek("g_kamien", .5, .8 + i * .02) G.wstrzas(1.5) end if fa > 1 and i % 3 == q.ile % 3 then T.kaluza(w, x, y, 1.1, 2.4, { dmg = sila(w, 5, 6), ef = "ogien", kolor = cA }) end end)
				end
			end
		end
		if w.t > 3.5 then okno(w, 1.1) end
	end
	-- ZASTYGA: pozuje na pomnik samej siebie; kto go rozbije, zanim się napręży, ten widzi, co jest pod runem
	function S.a4lskala(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.zyc = true, 0, w.hp G.dzwiek("g_kamien", 1, .6) G.dzwiek("g_syk", .7, .8) obrot(w, 45, 999) if not q.posag then q.posag = true H.krzyk("LIVING STATUE", "crack it before it pops", O.c(PAL.a4popj)) end end
		q.pek = (q.zyc - w.hp) / w.mhp / .05
		if w.t > .9 + q.ile * 1.3 and q.ile < 3 then q.ile += 1 G.dzwiek("g_gong", .7, .8) Be.fala(w.x, w.y, 2.2, 15, 8.4, sila(w, 16, 20), w, { ef = "ogien" }) end
		if q.pek >= 1 then
			q.pek, q.gola = 0, true for i = 1, 3 do sypnij(w.x, w.y, 2, 22, PYL, 6 + i * 2) end G.dzwiek("rozbicie", 1.2, .8) G.dzwiek("g_wielblad", 1, 1.6) G.wstrzas(9) G.krag(w.x, w.y, 5, .5)
			H.krzyk("DON'T LOOK!", "she is not wearing any wool", cR) okno(w, 3.6)
		elseif w.t > 5.1 then
			q.pek = 0 G.dzwiek("wielkie", 1.2, .8) G.wstrzas(10) for i = 1, 2 do sypnij(w.x, w.y, 2, 24, PYL, 12) end
			local a0 = los(0, 20) for i = 0, 17 do local u, v = G.kier(a0 + i * 20) table.insert(poc, { typ = "a4lskor", x = w.x + u * 2, y = w.y + v * 2, z = .9, vx = u * 11.5, vy = v * 11.5, t = 0, dl = 1.5, r = .75, dmg = sila(w, 20, 25), kto = w }) end
			wolny(w, .7)
		elseif w.t > 4.3 and w.bum == true then w.bum = 2 G.dzwiek("g_miech", 1, .7) Be.strefa(w.x, w.y, 5.2, .8, sila(w, 26, 32), w) end
	end
	-- LLAMA DRAMA (od 66 %): śpiewa na środku, a pasami skacze pochód małych lam; w połowie piosenki pasy obracają się w poprzek
	function S.a4ldrama(w, dt, dx, dy, d, q, fa)
		local v = fa == 3 and 10.5 or 9
		if not w.bum then w.bum, q.ile, q.os, q.sx, q.sy = true, 0, los(0, 1) < .5 and 0 or 1, w.x, w.y G.dzwiek("g_p3slon", 1, 1.1) H.krzyk("LLAMA DRAMA!", "mind the parade", cJ) end
		local e = min(1, w.t / .6) w.x, w.y, w.z = q.sx + (w.dx - q.sx) * e, q.sy + (w.dy - q.sy) * e, e < 1 and sin(e * pi) * 3 or 0 w.rot = 45
		if q.ile < 2 and w.t > .7 + q.ile * 3.3 then
			q.ile += 1 local os = (q.os + q.ile) % 2
			for l = -2, 2 do
				if l ~= 0 or fa == 3 then
				local p, str = l * 5.6 + (l == 0 and 2.8 or 0), (l + q.ile) % 2 == 0 and 1 or -1 local pol = sqrt(362 - p * p) local kol = (l + 2 + q.ile) % 4
				local x0, y0 = w.dx + (os == 1 and -pol * str or p), w.dy + (os == 1 and p or -pol * str) local rot = os == 1 and (str > 0 and 90 or 270) or (str > 0 and 180 or 0)
				Be.pas(x0, y0, rot, pol * 2, 1.05, .85, 0, w, nil, { kolor = cJ })
				local od = los(0, .5)
				for i = 0, 3 do za(w, .85 + od + i * .78, function() table.insert(poc, { typ = `a4lm{kol}{os}`, x = x0, y = y0, z = 0, vx = os == 1 and v * str or 0, vy = os == 1 and 0 or v * str, t = 0, dl = pol * 2 / v, r = 1.05, dmg = sila(w, 20, 25), kto = w, przez = true }) if l == 1 then G.dzwiek("g_nozki", .7, 1) G.dzwiek("g_p4slon", .3, 1.8) end end) end
				end
			end
		end
		if w.t > 7.2 then okno(w, 1.8) end
	end
	-- KŁĘBEK (od 33 %): goni kotka i rozwija nić; pociągnięta nić wybucha na całej długości naraz
	function S.a4lklebek(w, dt, dx, dy, d, q, fa)
		local kon = 5
		if not w.bum then w.bum, q.kro, q.kl = true, 0, {} G.dzwiek("g_lopot", 1, .7) H.krzyk("YARN BALL!", "do not stand on the thread", cR) end
		if w.t < .7 then obrot(w, G.kat(dx, dy), 500 * dt)
		elseif #q.kl == 0 then
			G.dzwiek("rzut", 1, .7) local a = G.kat(dx, dy)
			for i = -1, 1, 2 do local u, v = G.kier(a + i * 38) local p = { typ = "a4lklebek", x = w.x + u * 2, y = w.y + v * 2, z = 0, vx = u * 7.4, vy = v * 7.4, t = 0, dl = kon - .7, r = 1, goni = i < 0 and 105 or 74, dmg = sila(w, 18, 23), kto = w, przez = true } table.insert(poc, p) table.insert(q.kl, { p, p.x, p.y, p.x, p.y }) end
		else
			q.kro += dt
			for _, k in q.kl do
				local p = k[1] k[4], k[5] = p.x, p.y local a, b = p.x - k[2], p.y - k[3] local e = sqrt(a * a + b * b)
				if e > 1.7 and w.t < kon - .35 then Be.pas(k[2], k[3], G.kat(a, b), e + .15, .42, kon - w.t, sila(w, 24, 29), w, function(x, y) sypnij(x, y, .5, 4, LAWA, 6) end) k[2], k[3] = p.x, p.y end
			end
			if w.t > kon - .5 and w.bum == true then w.bum = 2 G.dzwiek("g_miech", 1, 1.2) end
			if w.t > kon and w.bum == 2 then w.bum = 3 G.dzwiek("wielkie", 1.2, .9) G.dzwiek("ogien", 1, .7) G.wstrzas(9) T.sprzataj(w, "a4lklebek") okno(w, 2) end
		end
	end
	function S.a4ltup(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = 1 G.dzwiek("g_byk", .8, 1.4) Be.strefa(w.x, w.y, 5, .75, sila(w, 22, 27), w, function(x, y) G.dzwiek("wielkie", .8, 1) G.wstrzas(6) for i = 0, 11 do local a = i * pi / 6 sypnij(x + cos(a) * 4, y + sin(a) * 4, .7, 3, LAWA, 6) end end) end
		if w.t > 1.2 then wolny(w, .4) end
	end
	function S.a4lprzest(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, w.pod, w.z, q.nr, q.sp, q.ile, q.gola, q.pek = true, true, 0, 1, 0, 0, nil, 0 T.sprzataj(w, nil, true) Be.ciag(w.x, w.y, 12, -10, .7, w) end
		obrot(w, 45, 300 * dt)
		if q.ile < 5 and w.t > .2 + q.ile * .3 then q.ile += 1 G.dzwiek("g_wielblad", 1, .8 + q.ile * .1) G.dzwiek("ogien", .8, .7 + q.ile * .1) G.wstrzas(2 + q.ile * 1.4) G.krag(w.x, w.y, 3 + q.ile * 3, .5, cR) sypnij(w.x, w.y, 3, 16, LAWA, 10) end
		if w.t > 1.9 then w.pod = nil wolny(w, .25) end
	end
	local POPIS = { { "a4lpodloga", "a4lotrz", "a4lskala" }, { "a4ldrama", "a4lskala", "a4lpodloga", "a4lotrz" }, { "a4lklebek", "a4lpodloga", "a4lskala", "a4ldrama", "a4lotrz" } }
	RU.a4lama = T.petla(S, POPIS, "a4lpluj", function(w, dt, dx, dy, d)
		obrot(w, G.cel(w, dx, dy), 320 * dt)
		if d > 9 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.6, dt) else w.stan = "stoi" end
	end)
end

-- ---------- lawa na podłodze: liczona z zegara kamieni, więc u każdego gracza taka sama ----------
local FR = { a4lplwo = function(p) return floor(p.t * 18) % 8 end, a4lzuzel = function(p) return floor(p.t * 14 + p.X0 * 3) % 8 end, a4lskor = function(p) return floor(p.t * 20) % 8 end, a4lklebek = function(p) return floor(p.t * 12) % 8 end }
for k in KAM do FR["a4lkam" .. k] = function(p) local o = p.dl - p.t return p.t < .16 and 0 or p.t < .32 and 1 or o < .12 and 5 or o < .26 and 4 or o < ZAL + .3 and 3 or 2 end end
local LAMA = function(p) return ((p.vy > 0 or p.vx < 0) and 4 or 0) + floor(p.t / .13) % 4 end
local bol, KAMY = 0, {}
local plyn = H.plyn(LA, LJ, LC, PAL.a4lawc)
function B.krok(dt)
	table.clear(KAMY) bol = max(0, bol - dt)
	for _, p in Be_.poc do
		if p.typ:sub(1, 3) == "a4l" then
			p.fr = FR[p.typ] or p.typ:sub(1, 4) == "a4lm" and LAMA or p.fr
			if p.typ:sub(1, 6) == "a4lkam" then table.insert(KAMY, p) elseif p.typ:sub(1, 4) == "a4lm" then p.z = abs(sin(p.t / .52 * pi)) * 1.1 end
		end
	end
	local p = KAMY[1]
	if p and p.dl - p.t < ZAL + .3 and p.dl - p.t > .35 and kot.hp > 0 and bol <= 0 and kot.niet <= 0 then
		for _, k in KAMY do if (k.x - kot.x) ^ 2 + (k.y - kot.y) ^ 2 < (KAM[k.typ:sub(7, 7)] + .35) ^ 2 then return end end
		local w = H.szukaj(G_, "a4lama")
		if w and w.hp > 0 and (kot.x - w.dx) ^ 2 + (kot.y - w.dy) ^ 2 < 380 then bol = .5 G_.boli(N_.sila(w, 11, 14), 0, 0, 0, w, "ogien") G_.dzwiek("g_syk", .7, 1.2) for i = 1, 6 do G_.kostka(kot.x, kot.y, .5, LAWA[i % 4 + 1], 6) end end
	end
end
function B.czysc() table.clear(KAMY) end
function B.podloga(ekran)
	local p = KAMY[1] if not p then return end
	local w = H.szukaj(G_, "a4lama") if not w then return end
	local o = p.dl - p.t - .3
	if o > ZAL then
		-- podłoga się nagrzewa
		local X, Y = ekran(w.dx, w.dy) O.krag(X, Y, 19, min(1, p.t / (p.dl - .3 - ZAL)), cA) for _, k in KAMY do local x, y = ekran(k.x, k.y) O.krag(x, y, KAM[k.typ:sub(7, 7)] + .5, 0, cJ) end
	else plyn(ekran, w.dx, w.dy, 19.4, o > ZAL - .25 and (ZAL - o) / .25 or o < 0 and max(0, 1 + o / .3) or 1, G_.czas()) end
end

-- ---------- scenki ----------
-- Wpływa na arenę na płycie, w ciemnych okularach, zeskakuje z obrotem, zarzuca grzywką i pluje w bok, żeby było wiadomo, kto tu rządzi.
B.SCENKI.a4lama = { dl = 5.4, im = 3.3, f = function(w, t, N)
	local G = N.G
	w.fazaB, w.wol, w.stan, w.z = 1, nil, "scena", 0
	if t < 2 then
		local e = t / 2 local k = 1 - (1 - e) ^ 2 w.x, w.y = w.dx - 15 * (1 - k) + sin(e * 9) * 1.6 * (1 - e), w.dy + 5 * (1 - k) + sin(e * 9) * 1.6 * (1 - e) w.rot = 90 + cos(e * 9) * 24 w.an, w.fr = "surf", floor(t * 8) % 2
		if N.raz("pl" .. floor(t / .09)) then N.pyl(w.x - 1.4, w.y, 1.2, 3, LAWA, 5) end if N.raz("szum" .. floor(t / .5)) then G.dzwiek("g_plusk", .7, .7) G.dzwiek("g_babelki", .6, .8) end
	elseif t < 2.7 then local e = (t - 2) / .7 w.x, w.y, w.z = w.dx, w.dy, sin(e * pi) * 4 w.rot = 90 + e * 675 w.an, w.fr = "hop", 1 if N.raz("sk") then G.dzwiek("zryw", 1, 1) N.pyl(w.x, w.y, 2.4, 20, LAWA, 8) G.dzwiek("g_plusk", 1, .6) end
	else
		w.x, w.y, w.rot = w.dx, w.dy, 45
		if t < 2.95 then w.an, w.fr = "hop", 2 if N.raz("lad") then G.dzwiek("wielkie", 1, .9) G.wstrzas(9) N.pyl(w.x, w.y, 2.6, 24, ZUZ, 7) G.krag(w.x, w.y, 6, .5, cR) end
		elseif t < 3.9 then w.an, w.fr = "ryk", floor(t * 7) % 2 if N.raz("ryk") then G.dzwiek("g_wielblad", 1.3, 1) G.dzwiek("ogien", 1, .7) G.wstrzas(6) end
		elseif t < 4.2 then w.rot = 90 w.an, w.fr = "pluj", 0 elseif t < 4.5 then w.rot = 90 w.an, w.fr = "pluj", 1 if N.raz("tfu") then G.dzwiek("g_p5kamlot", 1, 1.3) G.dzwiek("rzut", 1, .8) for i = 1, 5 do N.pyl(w.x + i, w.y, .4, 4, LAWA, 5, 3 - i * .4) end end
		else w.rot = 45 w.an, w.fr = "pluj", 2 end
	end
end }
-- Koniec: stygnie, sztywnieje, całe runo spada z niej na raz. Stoi goła, orientuje się, chowa się pod derką i wymyka na palcach.
B.SMIERC.a4lama = { dl = 6.4, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if t < 1.6 then w.an, w.fr = "pada", t < .8 and 0 or 1 w.x += sin(t * 60) * .06 if N.raz("s" .. floor(t / .4)) then G.dzwiek("g_syk", .7, 1 - t * .2) G.dzwiek("g_kamien", .6, 1.2 - t * .2) N.pyl(w.x, w.y, 1.6, 6, PYL, 4, 3) end
	elseif t < 3.2 then w.an, w.fr = "pada", 2 if N.raz("bum") then G.dzwiek("rozbicie", 1.2, .8) G.dzwiek("rozpad", 1, .8) G.wstrzas(11) G.krag(w.x, w.y, 6, .6, cR) for i = 1, 6 do N.pyl(w.x, w.y, 2.2, 16, ZUZ, 8, i) end end if t > 2.4 and N.raz("oj") then G.dzwiek("g_wielblad", .9, 1.9) end
	else
		w.an, w.fr = "pada", 3 if N.raz("der") then G.dzwiek("g_lopot", 1, 1.2) end
		if t > 4 then local e = t - 4 w.rot = 90 w.x, w.y = w.sx + e * 5, w.sy + e * .6 w.z = abs(sin(e * 11)) * .5 if N.raz("tup" .. floor(t / .28)) then G.dzwiek("g_nozki", .5, 1.4) end end
	end
end }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8 elseif st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" or st == "a4lprzest" then return "ryk", floor(czas * 7) % 2
	elseif st == "a4lpluj" then if t < .42 then return "pluj", 0 elseif t < .52 then return "pluj", 1 elseif t < .88 then return "hop", 1 elseif t < .94 then return "hop", 2 end return "pluj", 2
	elseif st == "a4lpodloga" then if t < .9 then return "deba", t < .4 and floor(t / .2) or t < .6 and 1 or 2 end return "surf", floor(czas * 7) % 2
	elseif st == "a4lotrz" then return "otrzas", floor(czas * 14) % 4
	elseif st == "a4lskala" then local p = q and q.pek or 0 return "skala", t < .3 and 0 or t < .6 and 1 or (p > .66 or t > 4.3) and 4 or p > .3 and 3 or 2
	elseif st == "a4ldrama" then if t < .6 then return "hop", 1 end return "taniec", floor(t * 5) % 4
	elseif st == "a4lklebek" then if t < .7 then return "pluj", 0 elseif t < .95 then return "pluj", 1 elseif t > 4.5 then return "deba", t < 5 and floor(t * 10) % 2 or 2 end return "pluj", 2
	elseif st == "a4ltup" then return "deba", t < .72 and floor(t * 6) % 2 or 2
	elseif st == "a4lokno" or st == "oglusz" then if q and q.gola then return "gola", floor(t * 7) % 4 end return "otrzas", floor(t * 5) % 4 end
	return "stoi", floor(czas * 3) % 4
end
local SZESN = { stoi = true, idzie = true, hop = true, surf = true, pluj = true }
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas)
	if not SZESN[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`a4l{an}{r}/{f}`, M.lama, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, hop = 3, surf = 2, pluj = 3 } do for f = 0, n - 1 do d(`a4l{an}{r}/{f}`, M.lama, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { otrzas = 4, skala = 5, gola = 4, deba = 3, taniec = 4, ryk = 2 } do for f = 0, n - 1 do d(`a4l{an}{r}/{f}`, M.lama, r * 22.5, an, f) end end end
	end
	for f = 0, 3 do d(`a4lpada2/{f}`, M.lama, 45, "pada", f) end
	for _, k in { "a4lplwo", "a4lzuzel", "a4lskor", "a4lklebek" } do for f = 0, 7 do d("be" .. k .. f, M.POC[k], f) end end
	for k in KAM do for f = 0, 5 do d(`bea4lkam{k}{f}`, M.POC["a4lkam" .. k], f) end end
	for k = 0, 3 do for q = 0, 1 do for f = 0, 7 do d(`bea4lm{k}{q}{f}`, M.POC[`a4lm{k}{q}`], f) end end end
end
return B
