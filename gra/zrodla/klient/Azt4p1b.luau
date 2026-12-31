--!native
--!optimize 2
-- Boss ruin 4, poziom 1: TEZCATLIPAWKA, czarny jaguar z dymiącego lustra. Rządzi nim jedna zasada: błękitne to odbicie, a prawda jest po drugiej stronie.
-- Zwykły atak: obok kotka staje płyta lustra, za nią widać błękitne pazury, a chwilę później prawdziwe tną po tej stronie, odwrotnie. Jego pomysł: wielkie lustro wypuszcza odbicie kotka, które robi wszystko na odwrót;
-- jaguar nie wie, kto jest prawdziwy, więc można mu podstawić odbicie. Od 66 % błękitna połowa areny kłamie, od 33 % posadzka pęka na wylot. Wygląd jest w Azt4p1d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, H = require(script.Parent.Azt4p1d), require(script.Parent.Azt4h)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local OB, OJ, OK, LUJ, PAP = PAL.a4obs, PAL.a4obsj, PAL.a4obsb, PAL.a4lusj, PAL.papier
B.T = { a4tez = { n = "TEZCATLIPAWKA", hp = 262000, bije = 3.4, exp = 420, zl = { 760, 980 }, r = 1.9, wys = 5.4, pas = 8.2, prog = 40, hoj = 6, od = 40, odr = 0, panc = 28, zyw = 15, boss = true, dud = true, kol = { OB, OJ, OK, LUJ, PAL.aztkuk } } }
B.STANY = { "a4tlapa", "a4todbicie", "a4tmgla", "a4tplytka", "a4tpolowa", "a4trysa", "a4togon", "a4tokno", "a4tprzest" }
local SZK, DYM = { OB, OJ, OK, LUJ, PAP }, { OB, OJ, PAL.a4pop }
local G_, Be_, kot, T = nil, nil, nil, nil
local cL, cP, cZ = O.c(LUJ), O.c(PAP), O.c(PAL.aztkuk)
local LAP = { { 0, .34 }, { .34, .72 }, { .72, .92 } } -- klatki łapy: podnosi, zamach, cięcie

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, kot = G, Be, N.kot
	T = H.boss(N, { typ = "a4tez", okno = "a4tokno", przest = "a4tprzest", bliskoS = "a4togon", poOkno = function(w) G.dzwiek("g_lew", .7, 1.3) sypnij(w.x, w.y, 2, 14, SZK, 6) end })
	local sila, stan, wolny, okno, za, naArenie = T.sila, T.stan, T.wolny, T.okno, T.za, T.naArenie
	local function lustro(w, x, y, o, dl) table.insert(poc, { typ = "a4tszyba" .. o, x = x, y = y, z = 0, t = 0, dl = dl, stoi = true, kto = w }) sypnij(x, y, .8, 6, SZK, 4) end
	-- cięcie widziane w lustrze: najpierw błękitne za szkłem, potem prawdziwe przed nim
	local function ciecie(w, X, Y, o, str, kat, dl)
		local nx, ny = G.kier(o * 45) nx, ny = nx * str, ny * str
		local mx, my = X + nx * 2.7, Y + ny * 2.7 lustro(w, mx, my, o, dl + .62)
		local a, b = G.kier(kat) local il = a * nx + b * ny local a2, b2 = a - 2 * il * nx, b - 2 * il * ny local kat2 = G.kat(a2, b2)
		for i = -1, 1 do
			local px, py = X - b * i * 1.75, Y + a * i * 1.75 local u = (mx - px) * nx + (my - py) * ny local qx, qy = px + 2 * u * nx, py + 2 * u * ny
			Be.pas(qx - a2 * 3.7, qy - b2 * 3.7, kat2, 7.4, .5, dl, 0, w, i == 0 and function() G.dzwiek("g_p5skrz", .4, 1.6) end or nil, { kolor = cL })
			za(w, dl - .02, function() Be.pas(px - a * 3.7, py - b * 3.7, kat, 7.4, .6, .44, sila(w, 18, 23), w, function() for s = -2, 2 do sypnij(px + a * s * 1.5, py + b * s * 1.5, .3, 2, SZK, 6) end if i == 0 then G.dzwiek("ciecie1", 1, .7) G.dzwiek("g_p4szklo", .4, 1.3) G.wstrzas(2.5) end end) end)
		end
	end
	local S = {}
	function S.a4tokno(w, dt, dx, dy, d, q) if w.t > (q.okno or 2) then wolny(w, .35) end end
	-- ZWYKŁY: seria cięć z lustra, każda w innym rytmie i z innej strony
	function S.a4tlapa(w, dt, dx, dy, d, q, fa)
		local co = ({ 1.18, 1, .86 })[fa] + (q.ile % 2 == 1 and .22 or 0)
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
		if not w.bum then w.bum = true G.dzwiek("g_p4blask", .5, 1.5)
			local X, Y = w.x + dx + G.zx(w, .4), w.y + dy + G.zy(w, .4) q.o = (floor(G.kat(dx, dy) / 45 + .5) + (q.ile % 2 == 0 and 1 or 3)) % 4
			ciecie(w, X, Y, q.o, los(0, 1) < .5 and 1 or -1, q.o * 45 + 90 + los(-46, 46), ({ .5, .46, .42 })[fa]) end
		if w.t > co then q.ile += 1 if q.ile < fa + 1 then stan(w, "a4tlapa") else q.ile = 0 wolny(w) end end
	end
	-- POMYSŁ: TWOJE ODBICIE. Lustro na środku, po drugiej stronie biega odbicie. Jaguar skacze w zaznaczone koło; gdy stoi w nim odbicie, pęka lustro i jego łapa
	local function skoki(w, dt, q, fa, n, co, X0, Y0)
		local t = w.t - 1.5 - q.ile * co
		if t < 0 then return end
		if not q.cel then
			-- celuje obok odbicia: kotek musi przeprowadzić je kilka kroków
			local tx, ty = w.dx * 2 - X0, w.dy * 2 - Y0 local a = los(0, 6.28) local r = ({ 3.4, 4, 4.4 })[fa]
			for _ = 1, 8 do local x, y = tx + cos(a) * r, ty + sin(a) * r if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < 230 and (x - w.dx) ^ 2 + (y - w.dy) ^ 2 > 12 then break end a += .8 end
			local x, y = naArenie(w, tx + cos(a) * r, ty + sin(a) * r, 15.4)
			q.cel, q.ox, q.oy = { x, y }, w.x, w.y
			Be.strefa(x, y, 2.9, co - .34, sila(w, 24, 30), w, function(p, e) sypnij(p, e, 2, 18, SZK, 8) G.dzwiek("wielkie", .8, 1.2) G.wstrzas(5) end) G.dzwiek("g_lew", .5, 1.5)
		end
		local c, lot = q.cel, .46 local od = co - .34 - lot
		if t < od then w.stan = "a4todbicie" w.z = 0 obrot(w, G.kat(c[1] - w.x, c[2] - w.y), 500 * dt) q.poza = 0
		elseif t < od + lot then local e = (t - od) / lot if q.poza == 0 then G.dzwiek("zryw", 1, .7) end w.x, w.y, w.z = q.ox + (c[1] - q.ox) * e, q.oy + (c[2] - q.oy) * e, sin(e * pi) * 3.6 q.poza = e < .6 and 1 or 2
		elseif q.poza ~= 3 then
			q.poza, w.z, w.x, w.y = 3, 0, c[1], c[2]
			local x, y = w.dx * 2 - X0 - c[1], w.dy * 2 - Y0 - c[2]
			local x2, y2 = w.dx * 2 - kot.x - c[1], w.dy * 2 - kot.y - c[2]
			if min(x * x + y * y, x2 * x2 + y2 * y2) < 9.6 then
				-- trafił w odbicie
				q.traf = true T.sprzataj(w, "a4twielkie") table.insert(poc, { typ = "a4twielkie", x = w.dx, y = w.dy, z = 0, t = 0, dl = 1.1, stoi = true, kto = w, pek = true, fr = function() return 6 end })
				for i = 1, 3 do sypnij(w.dx, w.dy, 2.4, 24, SZK, 8 + i) sypnij(w.x, w.y, 2, 14, SZK, 8) end G.dzwiek("g_p4szklo", 1.4, .7) G.dzwiek("rozbicie", 1, .8) G.wstrzas(9) G.krag(w.x, w.y, 5, .5, cL)
				w.hp = max(1, w.hp - w.mhp * .04) w.bl = .15 q.pot = {} okno(w, 3.4) H.krzyk("WRONG CAT!", "he hit your reflection", cL) return true
			end
			-- pudło: trzy noże z odprysków
			local a = G.kat(X0 - w.x, Y0 - w.y) for i = -1, 1 do local u, v = G.kier(a + i * 26) Be.pas(w.x, w.y, a + i * 26, 9, .45, .34, 0, w, function(p, e) table.insert(poc, { typ = "a4tnoz", x = p + u * 1.6, y = e + v * 1.6, z = .6, vx = u * 19, vy = v * 19, t = 0, dl = .62, r = .8, dmg = sila(w, 16, 20), kto = w }) if i == 0 then G.dzwiek("rzut", .8, 1.2) end end, { od = 1.6, kolor = O.c(OK) }) end
		end
		if t > co - .02 then q.ile += 1 q.cel = nil if q.ile >= n then return false end end
	end
	function S.a4todbicie(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.ile, q.cel, q.poza = true, 0, nil, 9 table.insert(poc, { typ = "a4twielkie", x = w.dx, y = w.dy, z = 0, t = 0, dl = 60, stoi = true, kto = w })
			G.dzwiek("g_gong", 1, .7) G.dzwiek("g_p4blask", 1, .8) G.wstrzas(5) sypnij(w.dx, w.dy, 3, 24, SZK, 7) if q.widzial ~= true then q.widzial = true H.krzyk("YOUR REFLECTION", "it does everything backwards", cL) end
		end
		if w.t < 1.5 then obrot(w, G.kat(w.dx - w.x, w.dy - w.y), 260 * dt) return end
		local n = ({ 4, 5, 5 })[fa]
		local r = skoki(w, dt, q, fa, n, ({ 2.05, 1.85, 1.65 })[fa], w.x + dx, w.y + dy)
		if r == false then
			-- nikt mu nie pomógł: lustro pęka samo, w promieniach z przerwami
			T.sprzataj(w, "a4twielkie") table.insert(poc, { typ = "a4twielkie", x = w.dx, y = w.dy, z = 0, t = 0, dl = 1, stoi = true, kto = w, fr = function() return 6 end })
			local a0 = los(0, 36) for i = 0, 9 do Be.pas(w.dx, w.dy, a0 + i * 36, 19, .8, .95, sila(w, 20, 25), w, i == 0 and function(x, y) G.dzwiek("g_p4szklo", 1.3, .8) G.wstrzas(6) for k = 0, 9 do local u, v = G.kier(a0 + k * 36) sypnij(x + u * 6, y + v * 6, 1, 5, SZK, 9) end end or nil, { od = 1.4 }) end
			okno(w, 1.5)
		end
	end
	-- DYM: rozpływa się, okrąża kotka smugą i wypada z niej z pazurami
	function S.a4tmgla(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.krok = 1, 0, 0 G.dzwiek("g_wdech", 1, .7) G.dzwiek("g_syk", .7, .6) end
		if w.bum == 1 then
			if w.t > .5 then w.bum, w.pod, w.t = 2, true, 0 q.sx, q.sy = naArenie(w, w.x + dx, w.y + dy, 13) q.a0, q.kr = los(0, 6.28), los(0, 1) < .5 and 1 or -1 q.krok, q.pas = 0, nil sypnij(w.x, w.y, 2, 16, DYM, 4) G.dzwiek("g_wiatr", .8, 1.2) end
		elseif w.bum == 2 then
			local r = 6.4 local a = q.a0 + q.kr * w.t * 5.4 local x, y = q.sx + cos(a) * r, q.sy + sin(a) * r w.x, w.y = x, y
			while q.krok < w.t do q.krok += .085 local e = q.a0 + q.kr * q.krok * 5.4 table.insert(poc, { typ = "a4tdym", x = q.sx + cos(e) * r, y = q.sy + sin(e) * r, z = .1, t = 0, dl = .75, stoi = true, kto = w }) end
			if w.t > .95 then
				w.bum, w.t = 3, 0 w.rot = G.kat(kot.x + G.zx(w, .35) - x, kot.y + G.zy(w, .35) - y)
				Be.pas(x, y, w.rot, 13.5, 1.5, .52, sila(w, 24, 29), w, function() G.dzwiek("ciecie1", 1, .6) G.dzwiek("g_lew", .8, 1.2) G.wstrzas(5) end) G.dzwiek("wezel", .8, .7)
			end
		elseif w.bum == 3 then
			if w.t > .4 then w.pod = nil end
			if w.t > .46 then local u, v = G.kier(w.rot) local e = min(dt, .74 - w.t) if e > 0 then G.rusz(w, u * 46 * e, v * 46 * e) if los(0, 1) < dt * 50 then sypnij(w.x, w.y, .8, 3, DYM, 4) end end end
			if w.t > .98 then q.ile += 1 if q.ile < (fa == 1 and 2 or 3) then w.bum, w.t = 1, .28 else okno(w, 1.3) end end
		end
	end
	-- PŁYTKI: trzy lustra dookoła kotka i nóż, który odbija się od jednego do drugiego. Cała droga jest narysowana, zapala się po kolei
	local function tor(w, l, op, dmg)
		local s = 0
		for i = 1, #l - 1 do
			local x, y, x2, y2 = l[i][1], l[i][2], l[i + 1][1], l[i + 1][2] local a, b = x2 - x, y2 - y local e = max(.1, sqrt(a * a + b * b)) a, b = a / e, b / e
			local kiedy = op + s / 27 local rot = G.kat(a, b)
			Be.pas(x, y, rot, e, .55, kiedy + e / 54, dmg, w, nil, { kolor = i % 2 == 0 and cL or nil })
			za(w, kiedy, function() table.insert(poc, { typ = "a4tnoz", x = x, y = y, z = 1, vx = a * 27, vy = b * 27, t = 0, dl = e / 27, r = 0, dmg = 0, kto = w, przez = true }) G.dzwiek(i == 1 and "rzut" or "g_p4brzdek", .9, 1 + i * .12) if i > 1 then sypnij(x, y, .6, 8, SZK, 7) end end)
			s += e
		end
		return op + s / 27
	end
	function S.a4tplytka(w, dt, dx, dy, d, q, fa)
		if w.t < .7 then obrot(w, G.cel(w, dx, dy), 360 * dt) end
		if not w.bum then
			w.bum = true G.dzwiek("g_p4blask", .8, 1.2)
			local X, Y = w.x + dx, w.y + dy local a0, m = G.kat(dx, dy) + los(30, 60), {}
			for i = 0, 2 do local u, v = G.kier(a0 + i * 120) local x, y = naArenie(w, X + u * 7.4, Y + v * 7.4, 17.4) m[i + 1] = { x, y } lustro(w, x, y, floor((a0 + i * 120) / 45 + .5) % 4, fa == 1 and 4 or 3.4) end
			local u, v = G.kier(w.rot) local st = { w.x - u, w.y - v } local kon = { X, Y }
			local function dalej(p) local a, b = X - p[1], Y - p[2] local e = max(.1, sqrt(a * a + b * b)) return { X + a / e * 7, Y + b / e * 7 } end
			local dm = sila(w, 20, 25)
			q.kon = tor(w, { st, m[1], m[2], m[3], dalej(m[3]) }, .95, dm)
			if fa == 1 then q.kon = tor(w, { st, m[3], m[2], m[1], dalej(m[1]) }, 2.1, dm) else tor(w, { st, m[2], m[1], m[3], dalej(m[3]) }, 1.35, dm) if fa == 3 then q.kon = tor(w, { st, m[3], m[1], m[2], dalej(m[2]) }, 1.9, dm) end end
		end
		if w.t > max(q.kon or 2, 1.6) + .3 then wolny(w) end
	end
	-- NA ODWRÓT (od 66 %): błękitna połowa tylko udaje, wybucha ta druga
	function S.a4tpolowa(w, dt, dx, dy, d, q, fa)
		local n, co = fa == 3 and 5 or 4, fa == 3 and 1.32 or 1.5
		if not w.bum then w.bum, q.ile, q.a = true, 0, los(0, 360) G.dzwiek("g_lew", 1, .8) if not q.polW then q.polW = true H.krzyk("BACKWARDS!", "blue is only the reflection", cL) end end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if q.ile < n and w.t > .3 + q.ile * co then
			q.ile += 1 local a = q.a q.a += 90 + los(-40, 60) local X, Y = w.dx, w.dy
			Be.stozek(X, Y, a, 90, 19.4, .56, 0, w, nil, { kolor = cL }) G.dzwiek("g_p4blask", .8, 1.4)
			za(w, .54, function() Be.stozek(X, Y, a + 180, 90, 19.4, .52, sila(w, 25, 31), w, function() G.dzwiek("g_p4szklo", 1, .8) G.dzwiek("uderzenie", .7, .8) G.wstrzas(5) for i = -2, 2 do for r = 5, 15, 5 do local u, v = G.kier(a + 180 + i * 34) sypnij(X + u * r, Y + v * r, 1.4, 4, SZK, 8) end end end) end)
		end
		if w.t > .3 + n * co + .3 then okno(w, 1.7) end
	end
	-- RYSA (od 33 %): posadzka pęka przez całą arenę, z każdej rysy pryskają odłamki na dwie strony, z przerwami
	function S.a4trysa(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.a = true, 0, los(0, 180) G.dzwiek("g_lew", 1, .7) end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if q.ile < 6 and w.t > .4 + q.ile * .62 then
			q.ile += 1 q.a += 57 + los(-14, 14) local u, v = G.kier(q.a) local K, L = w.x + dx + G.zx(w, .4), w.y + dy + G.zy(w, .4) G.dzwiek("g_p4brzdek", .8, .7 + q.ile * .1)
			-- od brzegu do brzegu areny
			local p = (K - w.dx) * u + (L - w.dy) * v local hx, hy = K - w.dx - u * p, L - w.dy - v * p local pol = sqrt(max(4, 370 - hx * hx - hy * hy)) local x0, y0 = w.dx + hx - u * pol, w.dy + hy - v * pol
			Be.pas(x0, y0, q.a, pol * 2, .7, .82, sila(w, 24, 29), w, function()
				G.dzwiek("g_p4szklo", .9, .9) G.wstrzas(4)
				for s = 3, pol * 2 - 1, 4.6 do local x, y = x0 + u * s, y0 + v * s sypnij(x, y, .5, 2, SZK, 7) for e = -1, 1, 2 do table.insert(poc, { typ = "a4todl", x = x, y = y, z = .5, vx = -v * e * 10, vy = u * e * 10, t = 0, dl = .6, r = .55, dmg = sila(w, 13, 17), kto = w }) end end
			end)
		end
		if w.t > 5.3 then okno(w, 2) end
	end
	-- gdy ktoś długo stoi mu pod łapami: ogon z kolcami dookoła
	function S.a4togon(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = 1 G.dzwiek("g_lopot", .8, .6) Be.strefa(w.x, w.y, 4.9, .7, sila(w, 22, 27), w, function(x, y) G.dzwiek("ciecie1", 1, .5) G.wstrzas(4) for i = 0, 11 do local a = i * pi / 6 sypnij(x + cos(a) * 4, y + sin(a) * 4, .6, 3, SZK, 7) end end) end
		if w.t > 1.2 then wolny(w, .4) end
	end
	function S.a4tprzest(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, w.pod, w.z, q.nr, q.sp, q.ile, q.cel = true, true, 0, 1, 0, 0, nil T.sprzataj(w, nil, true) Be.ciag(w.x, w.y, 12, -10, .7, w) end
		obrot(w, 45, 300 * dt)
		if q.ile < 5 and w.t > .2 + q.ile * .3 then q.ile += 1 G.dzwiek("g_lew", .9, .7 + q.ile * .1) G.dzwiek("g_p4szklo", .7, .7 + q.ile * .1) G.wstrzas(2 + q.ile * 1.4) G.krag(w.x, w.y, 3 + q.ile * 3, .5, cL) sypnij(w.x, w.y, 3, 16, SZK, 10) end
		if w.t > 1.9 then w.pod = nil wolny(w, .25) end
	end
	local POPIS = { { "a4todbicie", "a4tplytka", "a4tmgla" }, { "a4tpolowa", "a4todbicie", "a4tplytka", "a4tmgla" }, { "a4trysa", "a4todbicie", "a4tpolowa", "a4tmgla", "a4trysa", "a4tplytka" } }
	RU.a4tez = T.petla(S, POPIS, "a4tlapa", function(w, dt, dx, dy, d)
		-- krąży jak kot wokół ofiary
		obrot(w, G.cel(w, dx, dy), 360 * dt) local k = sin(w.dx + floor(G.czas() / 5) * 2) > 0 and 1 or -1
		if d > 9 then w.stan = "idzie" N.gonKota(w, dx, dy, 6.4, dt) elseif d > 4 then w.stan = "idzie" N.gonKota(w, dx * .2 - dy * k, dy * .2 + dx * k, 4.6, dt) else w.stan = "stoi" end
	end)
end

-- ---------- odbicie kotka: każdy gracz widzi swoje ----------
local FR = { a4tdym = function(p) return min(3, floor(p.t / .19)) + (floor(p.x * 3) % 5 == 0 and 4 or 0) end, a4tnoz = function(p) return floor(p.t * 24) % 8 end, a4todl = function(p) return floor(p.t * 20) % 8 end, a4twielkie = function(p) return p.pek and 6 or p.t < .8 and floor(p.t / .2) or 4 + floor(p.t * 1.5) % 2 end }
for i = 0, 3 do FR["a4tszyba" .. i] = function(p) return p.t < .18 and floor(p.t / .06) or p.dl - p.t < .1 and 5 or p.dl - p.t < .22 and 4 or 3 end end
local lus = nil -- wielkie lustro, które teraz stoi
function B.krok(dt)
	lus = nil
	for _, p in Be_.poc do if FR[p.typ] then p.fr = FR[p.typ] end if p.typ == "a4twielkie" and p.t > .7 and p.dl > 2 then lus = p end end
end
function B.czysc() lus = nil end
function B.podloga(ekran)
	local w = lus and H.szukaj(G_, "a4tez")
	if not w then return end
	-- pod odbiciem świeci krążek; robi się żółty, gdy stoi tam, gdzie zaraz spadnie jaguar
	local x, y = lus.x * 2 - kot.x, lus.y * 2 - kot.y local X, Y = ekran(x, y) local w_ = false
	for _, s in Be_.strefy do if s.kto == w and s.ro > 2.8 and s.ro < 3 and (s.x - x) ^ 2 + (s.y - y) ^ 2 < 9 then w_ = true end end
	O.krag(X, Y, 1.1, w_ and .7 or .25, w_ and cZ or cL)
	-- nić od kotka przez środek lustra do odbicia
	local a, b = x - kot.x, y - kot.y local e = max(.1, sqrt(a * a + b * b)) H.pasek(ekran, kot.x, kot.y, a / e, b / e, 1.2, max(1.3, e - 1.2), .07, .3, cL, cL)
end
function B.duszki(dodaj, duszek, czas)
	if not lus or kot.hp <= 0 then return end
	local x, y = lus.x * 2 - kot.x, lus.y * 2 - kot.y local r = floor(((kot.rot or 0) + 180) / 22.5 + .5) % 16
	local an, f = "stoi", floor(czas * 3) % 2
	if kot.anim == "zryw" then an, f = "tur", floor(czas * 14) % 4 elseif kot.anim == "bieg" or kot.anim == "idzie" then an, f = "bieg", floor(czas * 14) % 8 end
	dodaj(duszek(`a4odb{an}{r}{f}`, M.odb, r * 22.5, an, f), { x = x, y = y }, 0)
end

-- ---------- scenki ----------
-- Z posadzki wyrasta wielkie lustro. W środku zapala się para oczu, lustro pęka i wypada z niego jaguar.
B.SCENKI.a4tez = { dl = 5.2, im = 3.3, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB, w.wol, w.stan, w.z = 45, 1, nil, "scena", 0
	if t < 2.5 then
		w.x, w.y, w.an, w.fr = w.dx, w.dy, "lustro", t < 1 and min(3, floor(t / .25)) or t < 1.5 and 4 or 7 + floor(t * 3) % 2
		if N.raz("ros" .. floor(t / .25)) and t < 1 then G.dzwiek("grzeb", .9, .6 + t * .2) G.wstrzas(4) N.pyl(w.x, w.y, 2.6, 10, DYM, 5) end
		if t > 1.5 and N.raz("oko") then G.dzwiek("g_lew", .8, .7) G.dzwiek("g_p4blask", .8, .8) end
		if t > 2.1 and N.raz("puk" .. floor(t / .14)) then G.dzwiek("g_p4brzdek", 1, .7 + t * .2) G.wstrzas(3) end
	elseif t < 3.2 then
		local e = min(1, (t - 2.5) / .6) w.an, w.fr = "skok", e < .7 and 1 or 2 w.x, w.y, w.z = w.dx + 3.4 * e, w.dy - 3.4 * e, sin(e * pi) * 4.4 + (1 - e) * 1
		if N.raz("bum") then G.dzwiek("g_p4szklo", 1.5, .7) G.dzwiek("rozbicie", 1, .8) G.wstrzas(11) G.krag(w.dx, w.dy, 7, .6, cL) for i = 1, 6 do N.pyl(w.dx, w.dy, 2.4, 14, SZK, 10, i) end end
	else
		w.x, w.y = w.dx + 3.4, w.dy - 3.4 if t < 3.5 then w.an, w.fr = "skok", 3 if N.raz("lad") then G.dzwiek("wielkie", 1, .8) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 20, DYM, 6) end
		elseif t < 4.6 then w.an, w.fr = "ryk", floor(t * 10) % 2 if N.raz("ryk") then G.dzwiek("g_lew", 1.5, .65) G.wstrzas(9) G.krag(w.x, w.y, 7, .6, cL) G.krag(w.x, w.y, 5, .45) end
		else w.an, w.fr = "stoi", floor(t * 5) % 4 end
	end
end }
-- Koniec: patrzy w swoją łapę, a tam pęknięcie. Pęka on cały, bo cały był tylko odbiciem. Pod odłamkami siedzi malutki czarny kotek w za dużym pióropuszu, widzi się w okruchu lustra i ucieka.
B.SMIERC.a4tez = { dl = 6.6, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if t < 2.3 then
		w.an, w.fr = "pada", min(4, floor(t / .46)) if N.raz("p" .. w.fr) then G.dzwiek("g_p4brzdek", 1, 1.4 - w.fr * .15) G.wstrzas(1 + w.fr) N.pyl(w.x, w.y, 1.4, 6, SZK, 4, 2) end
	elseif t < 3.1 then
		w.an, w.fr = "maly", 0 if N.raz("bum") then G.dzwiek("g_p4szklo", 1.5, .8) G.dzwiek("rozpad", 1, 1) G.wstrzas(10) G.krag(w.x, w.y, 6, .6, cL) for i = 1, 6 do N.pyl(w.x, w.y, 2, 16, SZK, 9, i) end end
	elseif t < 4.6 then w.an, w.fr = "maly", 1 + floor(t * 2.4) % 2 if N.raz("miau") then G.dzwiek("g_piskK", 1, 1.7) end
	elseif t < 5.1 then w.an, w.fr = "maly", 3 w.z = abs(sin((t - 4.6) * 12)) * .8 if N.raz("boi") then G.dzwiek("g_piskK", 1.2, 2) G.dzwiek("zryw", .8, 1.6) end
	else
		local e = t - 5.1 w.an, w.fr = "maly", 4 + floor(t * 14) % 2 w.x, w.y = w.sx + e * 9, w.sy + e * 1.5 if N.raz("tup" .. floor(t / .1)) then G.dzwiek("g_nozki", .4, 1.6) N.pyl(w.x, w.y, .4, 2, DYM, 2) end
	end
end }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8 elseif st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" then return "ryk", floor(czas * 10) % 2
	elseif st == "a4tlapa" then return "lapa", t < LAP[1][2] and 0 or t < LAP[2][2] + .16 and 1 or t < 1.04 and 2 or 3
	elseif st == "a4todbicie" then if t < 1.5 then return "siad", floor(czas * 2) % 4 end local p = q and q.poza if not p then p = w.z > .3 and 1 or 0 end if p == 9 then p = 0 end return "skok", p
	elseif st == "a4tmgla" then if w.pod then return "mgla", 3 end if w.bum == 3 or t > .4 and w.bum ~= 1 then return "skok", 1 end return "mgla", min(3, floor(t / .13))
	elseif st == "a4tplytka" then return "ogon", t < .9 and 0 or t < 1.15 and 1 or 2
	elseif st == "a4togon" then return "ogon", t < .7 and 0 or t < .95 and 1 or 2
	elseif st == "a4tpolowa" or st == "a4tprzest" or st == "a4trysa" then return "ryk", floor(czas * 9) % 2
	elseif st == "a4tokno" or st == "oglusz" then return "okno", floor(t * 5) % 4 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { okno = true, ryk = true, siad = true, ogon = true, lapa = true, mgla = true }
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas)
	if an == "lustro" then return duszek("a4twi" .. f, M.wielkie, f) elseif an == "maly" then return duszek("a4tmaly" .. f, M.maly, f) end
	if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`a4t{an}{r}/{f}`, M.jag, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, skok = 4 } do for f = 0, n - 1 do d(`a4t{an}{r}/{f}`, M.jag, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { lapa = 4, ryk = 2, siad = 4, ogon = 3, okno = 4, mgla = 4 } do for f = 0, n - 1 do d(`a4t{an}{r}/{f}`, M.jag, r * 22.5, an, f) end end end
		for f = 0, 7 do d(`a4odbbieg{r}{f}`, M.odb, r * 22.5, "bieg", f) end
	end
	for f = 0, 8 do d("a4twi" .. f, M.wielkie, f) if f < 7 then d("bea4twielkie" .. f, M.POC.a4twielkie, f) end end for f = 0, 4 do d(`a4tpada2/{f}`, M.jag, 45, "pada", f) end
	for i = 0, 3 do for f = 0, 5 do d(`bea4tszyba{i}{f}`, M.POC["a4tszyba" .. i], f) end end for f = 0, 7 do d("bea4tdym" .. f, M.POC.a4tdym, f) d("bea4tnoz" .. f, M.POC.a4tnoz, f) d("bea4todl" .. f, M.POC.a4todl, f) end
end
return B
