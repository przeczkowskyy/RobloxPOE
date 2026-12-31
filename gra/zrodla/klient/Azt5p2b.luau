--!native
--!optimize 2
-- Boss ruin 5, poziom 2: THE THREE WISE IDOLS, trzy złote koty z jednym wspólnym życiem: cios w którykolwiek boli wszystkie. Zwykły atak każdego jest inny: pierwszy bije na ślepo, drugi słyszy z opóźnieniem, trzeci uderza bez żadnego dźwięku.
-- Ich pomysł: pokazują kolejność, w jakiej trzeba je uderzyć. Dobra otwiera im drzwiczki w brzuchach (w środku siedzą myszy przy dźwigniach), zła zamyka je na kłódkę.
-- Poza tym zamieniają się miejscami po łuku i ślizgają po podłodze wielkim wiekiem. Od 66 % trzeci nie wytrzymuje i zaczyna gadać, od 33 % wszystkie trzy zapominają o manierach. Wygląd jest w Azt5p2d.luau.
-- Główny boss (a5tri) to zawsze pierwszy bożek; dwa pozostałe to a5tb2 i a5tb3, a ich rany co klatkę przechodzą na niego.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, H = require(script.Parent.Azt5p2d), require(script.Parent.Azt4h)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local ZL, ZC, ZJ, TU, TJ, CY, KU, JA, JJ, PAP = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuj, PAL.aztcyn, PAL.aztkuk, PAL.aztjad, PAL.aztjadj, PAL.papier
local KOL = { ZL, ZC, ZJ, TU, TJ, CY }
B.T = { a5tri = { n = "THE THREE WISE IDOLS", hp = 300000, bije = 3.2, exp = 480, zl = { 850, 1100 }, r = 1.9, wys = 6, pas = 9, prog = 40, hoj = 7, od = 40, odr = 0, panc = 30, boss = true, dud = true, kol = KOL },
	a5tb2 = { n = "HEAR NO MEOW", hp = 90, exp = 0, zl = { 0, 0 }, r = 1.9, wys = 6, pas = 9, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, panc = 30, stoi = true, dud = true, kol = KOL },
	a5tb3 = { n = "SPEAK NO MEOW", hp = 90, exp = 0, zl = { 0, 0 }, r = 1.9, wys = 6, pas = 9, prog = 99, hoj = 0, od = 60, go = 90, re = 0, odr = 0, panc = 30, stoi = true, dud = true, kol = KOL } }
B.STANY = { "a5tza1", "a5tza2", "a5tza3", "a5tpokaz", "a5tczeka", "a5tzle", "a5tzam", "a5twieko", "a5tgada", "a5tszal", "a5tklask", "a5tokno", "a5tprzest" }
local ISK, GRUZ = { ZL, ZJ, PAP }, { PAL.aztkam, PAL.aztkamj, PAL.aztkamc }
local G_, Be_, N_, kot, T = nil, nil, nil, nil, nil
local cJ, cT, cC, cZ, cG = O.c(ZJ), O.c(TJ), O.c(CY), O.c(ZL), O.c(JJ)
local PR = 7.6 -- jak daleko od środka stoją cokoły
local PERM = { { 1, 2, 3 }, { 1, 3, 2 }, { 2, 1, 3 }, { 2, 3, 1 }, { 3, 1, 2 }, { 3, 2, 1 } }
local function cokol(w, i) local a = (i * 120 - 165) * pi / 180 return w.dx + cos(a) * PR, w.dy + sin(a) * PR end
-- wszystkie trzy: { pierwszy, drugi, trzeci }
local function trojka(w) local l = { w } for _, v in G_.wrogowie do if v.pan == w and v.hp > 0 then if v.typ == "a5tb2" then l[2] = v elseif v.typ == "a5tb3" then l[3] = v end end end return l end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	T = H.boss(N, { typ = "a5tri", okno = "a5tokno", przest = "a5tprzest", odp = { .8, .65, .5 } })
	local sila, stan, wolny, okno, za = T.sila, T.stan, T.wolny, T.okno, T.za
	local function blask(v, n) sypnij(v.x, v.y, 1.6, n or 10, ISK, 6) end
	-- dostawia brakujących braci, przenosi ich rany na wspólne życie; oddaje trójkę i listę, kto w tej klatce oberwał
	local function razem(w, q)
		local l, bit = trojka(w), {}
		for i = 2, 3 do if not l[i] and w.stan ~= "scena" then local x, y = cokol(w, i) local v = N.przywolaj(w, 1, "a5tb" .. i) if v then v.x, v.y, v.dx, v.dy, v.jalowy, v.rot = x, y, x, y, true, 45 v.mhp = w.mhp v.hp = v.mhp l[i] = v end end end
		local ub = (w.hpB or w.hp) - w.hp if ub > 1 then bit[1] = true end
		for i = 2, 3 do local v = l[i] if v and v.hp < v.mhp then bit[i] = true
			if not w.nieczula then w.hp = max(1, w.hp - (v.mhp - v.hp)) end v.hp = v.mhp
			-- ostatni cios musi paść w pierwszego: zamienia się miejscem z tym, którego bije kotek
			if w.hp <= w.mhp * .004 and w.stan ~= "a5tzam" then blask(w) blask(v) w.x, w.y, v.x, v.y = v.x, v.y, w.x, w.y q.mie[1], q.mie[i] = q.mie[i], q.mie[1] end
		end end
		w.hpB = w.hp return l, bit
	end
	local function mie(q) if not q.mie then q.mie = { 1, 2, 3 } end return q.mie end
	local S = {}
	function S.a5tokno(w, dt, dx, dy, d, q) if w.t > (q.okno or 2) then blask(w) G.dzwiek("g_p5klep", 1, .8) wolny(w, .4) end end
	-- ZWYKŁY 1: nie widzi, więc bije dwiema łapami naraz, na oślep; ostatni raz podgląda przez palce
	function S.a5tza1(w, dt, dx, dy, d, q, fa)
		local n, c = fa + 2, ({ .95, .85, .75 })[fa]
		if q.ile < n and w.t > .3 + q.ile * c then
			q.ile += 1 local a = G.kat(dx, dy) local ost = q.ile == n w.rot = a
			for i = 1, 2 do local k = ost and a + (i == 1 and -9 or 9) or i == 1 and a + los(-34, 34) or a + los(45, 150) * (los(0, 1) < .5 and -1 or 1)
				Be.pas(w.x, w.y, k, 17, 1.35, .8, sila(w, 19, 25), w, function() local x, y = G.kier(k) for e = 2, 16, 2 do sypnij(w.x + x * e, w.y + y * e, .8, 3, GRUZ, 6) end if i == 1 then G.dzwiek("uderzenie", .9, .8) G.wstrzas(3) end end, { od = 1.4, kolor = ost and cC or cT }) end
			G.dzwiek("g_wdech", .5, .8)
		end
		if w.t > .75 + n * c + .3 then wolny(w) end
	end
	-- ZWYKŁY 2: słyszy kroki z opóźnieniem. Odbija je w podłodze tam, gdzie kotek był przed chwilą
	function S.a5tza2(w, dt, dx, dy, d, q, fa)
		local n = 5 + fa * 2
		if q.ile < n and w.t > .25 + q.ile * .3 then
			q.ile += 1 local nr = q.ile local x, y = kot.x, kot.y G.dzwiek("g_kroki", .5, 1.3)
			Be.strefa(x, y, 1.9, 1.5, sila(w, 16, 21), w, function(X, Y) sypnij(X, Y, 1.4, 7, { CY, KU, PAP }, 6) G.dzwiek("g_kroki", .9, .6 + nr * .04) G.dzwiek("g_p5klaps", .5, .7) G.wstrzas(1.5) end, cC)
		end
		if w.t > .25 + n * .3 + 1.6 then wolny(w) end
	end
	-- ZWYKŁY 3: nadyma policzki i dmucha pierścieniami. Nie wydaje przy tym żadnego dźwięku, trzeba patrzeć na jego buzię
	function S.a5tza3(w, dt, dx, dy, d, q, fa)
		local v = trojka(w)[3] if not v then wolny(w) return end
		local n, c = fa + 1, ({ 1.35, 1.2, 1.05 })[fa]
		if q.ile < n and w.t > .7 + q.ile * c then
			q.ile += 1 Be.fala(v.x, v.y, 1.6, 21, 8.5 + fa * .5, sila(w, 17, 22), w, { kolor = cG }) sypnij(v.x, v.y, 1.6, 10, { JJ, PAP }, 6)
			if fa > 1 then local a = G.kat(kot.x - v.x, kot.y - v.y) Be.stozek(v.x, v.y, a, 24, 12, .7, sila(w, 17, 22), w, nil, { kolor = cG, od = 1.5 }) end
		end
		if w.t > .7 + n * c + .4 then wolny(w) end
	end
	-- POMYSŁ: kolejność. Najpierw pokazują numery, potem czekają na ciosy
	function S.a5tpokaz(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = 1 q.per = PERM[floor(los(1, 6.99))] q.ile = 0 q.do_ = 0 G.dzwiek("g_dzwon", 1, .8) H.krzyk("WHO GOES FIRST?", "hit them in the order they show", cJ) end
		if q.ile < 3 and w.t > .7 + q.ile * .65 then
			q.ile += 1 local v = trojka(w)[q.per[q.ile]] if v then
				table.insert(poc, { typ = "a5tnr" .. q.ile, x = v.x, y = v.y, z = 7.2, stoi = true, t = 0, dl = fa == 1 and 11 or 2.1 - q.ile * .3, kto = w }) blask(v) G.dzwiek("g_dzwon", .9, .8 + q.ile * .25) G.krag(v.x, v.y, 3, .4, cJ) q.akt = q.per[q.ile] end
		end
		if w.t > 2.9 then stan(w, "a5tczeka") q.krok, q.zad, q.prz = 1, 1.2, 0 end
	end
	function S.a5tczeka(w, dt, dx, dy, d, q, fa)
		q.prz = max(0, q.prz - dt)
		local bit = q.bit or {}
		if q.prz <= 0 then for i = 1, 3 do if bit[i] then
			q.prz = .35 local v = trojka(w)[i] or w
			if i == q.per[q.krok] then
				q.krok += 1 G.dzwiek("g_dzwon", 1, .9 + q.krok * .2) G.krag(v.x, v.y, 4, .4, cJ) blask(v, 18) q.prz = .1
				for j = #poc, 1, -1 do if poc[j].typ == "a5tnr" .. (q.krok - 1) then table.remove(poc, j) end end
				if q.krok > 3 then T.sprzataj(w, nil, true) q.pot = {} w.hp = max(1, w.hp - w.mhp * .025) w.hpB = w.hp for _, u in trojka(w) do u.bl = .12 blask(u, 22) end G.dzwiek("rozbicie", 1, 1.2) G.dzwiek("g_mysz", 1, 1) G.wstrzas(7) H.krzyk("THEY ARE HOLLOW!", "three mice and a lot of levers", cT) q.dobrze = true okno(w, 4.4) return end
				break
			elseif i ~= q.per[max(1, q.krok - 1)] or q.krok == 1 then -- drugi cios w tego samego się nie liczy
				T.sprzataj(w, nil, true) q.pot = {} G.dzwiek("g_gong", 1.2, .6) G.wstrzas(6) H.krzyk("WRONG ORDER!", "the doors stay shut", cC) stan(w, "a5tzle") return
			end
		end end end
		-- w czasie zagadki przeszkadza tylko echo kroków
		q.zad -= dt if q.zad <= 0 then q.zad = ({ 1.9, 1.6, 1.3 })[fa] Be.strefa(kot.x, kot.y, 1.9, 1.3, sila(w, 14, 18), w, function(X, Y) sypnij(X, Y, 1.4, 7, { CY, KU, PAP }, 6) G.dzwiek("g_kroki", .8, .7) end, cC) end
		if w.t > 9 then H.krzyk("TOO SLOW!", "the doors stay shut", cC) G.dzwiek("g_gong", 1, .6) stan(w, "a5tzle") end
	end
	-- zamknięte na kłódkę: przez chwilę nic ich nie rusza, a z każdego idzie pierścień
	function S.a5tzle(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = 1 w.nieczula = true q.ile = 0 for j = #poc, 1, -1 do if poc[j].typ:sub(1, 5) == "a5tnr" then table.remove(poc, j) end end G.dzwiek("g_p4klik", 1, .6) end
		if q.ile < 3 and w.t > .5 + q.ile * .55 then q.ile += 1 local v = trojka(w)[q.per and q.per[q.ile] or q.ile] if v then Be.fala(v.x, v.y, 1.6, 17, 9, sila(w, 17, 22), w, { kolor = cC }) G.dzwiek("g_gong", .6, .8 + q.ile * .1) end end
		if w.t > 2.6 then w.nieczula = nil wolny(w) end
	end
	-- zamieniają się miejscami: raz karuzelą po okręgu, raz skokiem po łuku na cudzy cokół
	function S.a5tzam(w, dt, dx, dy, d, q, fa)
		local m, l = mie(q), trojka(w) local n, c = ({ 2, 3, 4 })[fa], ({ 1.75, 1.6, 1.45 })[fa] local U = .95
		if not w.bum then w.bum = 1 q.ile = 0 q.kto = nil G.dzwiek("g_kamien", .9, .8) if fa == 1 then H.krzyk("SWITCH!", "mind the round trip", cJ) end end
		if q.ile < n and w.t > .3 + q.ile * c then
			q.ile += 1 q.tz, q.typ = w.t, q.ile % 2 q.st = (q.ile + q.sp) % 3 == 0 and -1 or 1 G.dzwiek("g_kamien", .8, 1)
			if q.typ == 1 then Be.stozek(w.dx, w.dy, 0, 180, PR + 2.5, U, sila(w, 20, 26), w, function(X, Y) for e = 0, 11 do local a = e * pi / 6 sypnij(X + cos(a) * PR, Y + sin(a) * PR, .8, 3, ISK, 7) end G.dzwiek("g_turla", 1, 1.4) G.wstrzas(4) end, { od = PR - 2.5 })
			else for i = 1, 3 do local x, y = cokol(w, (m[i] - 1 + q.st) % 3 + 1) Be.strefa(x, y, 3.7, U + .3 + i * .08, sila(w, 22, 28), w, function(X, Y) sypnij(X, Y, 2.6, 12, GRUZ, 7) G.dzwiek("wielkie", .7, .9 + i * .1) G.wstrzas(4) end) end end
		end
		if q.tz then
			local e = q.typ == 1 and (w.t - q.tz - U + .1) / .42 or (w.t - q.tz - .55) / (U - .2) e = math.clamp(e, 0, 1)
			if q.typ == 1 then e = e * e * (3 - 2 * e) end
			for i = 1, 3 do local v = l[i] if v then
				local x1, y1 = cokol(w, m[i]) local x2, y2 = cokol(w, (m[i] - 1 + q.st) % 3 + 1)
				if q.typ == 1 then local a = (m[i] * 120 - 165 + 120 * q.st * e) * pi / 180 v.x, v.y, v.z = w.dx + cos(a) * PR, w.dy + sin(a) * PR, 0 else v.x, v.y, v.z = x1 + (x2 - x1) * e, y1 + (y2 - y1) * e, sin(e * pi) * 5 end
			end end
			if e >= 1 then for i = 1, 3 do m[i] = (m[i] - 1 + q.st) % 3 + 1 if l[i] then l[i].z = 0 end end q.tz = nil end
		end
		if w.t > .4 + n * c + .5 then wolny(w) end
	end
	-- wieko wielkiej skrzyni: spada na kotka, a potem ślizga się po podłodze tam, gdzie kotek ucieka
	function S.a5twieko(w, dt, dx, dy, d, q, fa)
		local n, P1 = fa + 1, 1.15 local c = ({ 1.35, 1.2, 1.1 })[fa]
		if not w.bum then
			w.bum = 1 q.ile = 0 q.wx, q.wy = T.naArenie(w, kot.x, kot.y, 14) q.wr = 135 G.dzwiek("g_kamien", .8, .5) H.krzyk("PUT A LID ON IT!", "it slides, too", cJ)
			local x, y = G.kier(q.wr) Be.pas(q.wx - x * 4.2, q.wy - y * 4.2, q.wr, 8.4, 2.9, P1, sila(w, 26, 32), w, function() G.dzwiek("wielkie", 1, .8) G.wstrzas(8) sypnij(q.wx, q.wy, 3.6, 24, GRUZ, 7) end, { kolor = cZ })
			table.insert(poc, { typ = "a5twie", x = q.wx, y = q.wy, z = 14, X0 = q.wx, Y0 = q.wy, X = q.wx, Y = q.wy, spad = 14, t = 0, dl = P1, a5r = 6, kto = w })
		end
		local function lez(dl) table.insert(poc, { typ = "a5twie", x = q.wx, y = q.wy, z = 0, stoi = true, t = 0, dl = dl, a5r = floor(q.wr / 22.5 + .5) % 16, kto = w }) end
		if q.ile == 0 and w.t > P1 and w.bum == 1 then w.bum = 2 lez(.35) end
		if q.ile < n and w.t > P1 + .3 + q.ile * c then
			q.ile += 1 local a, b = kot.x - q.wx, kot.y - q.wy local e = max(1, sqrt(a * a + b * b)) q.wr = G.kat(a, b) local x, y = a / e, b / e local r = min(20, e + 5) local X, Y = T.naArenie(w, q.wx + x * r, q.wy + y * r, 17) r = sqrt((X - q.wx) ^ 2 + (Y - q.wy) ^ 2) local zap = c - .42
			lez(zap) G.dzwiek("g_p5wlocz", .8, 1.2)
			Be.pas(q.wx, q.wy, q.wr, r + 3, 2.7, zap + .12, sila(w, 22, 28), w, function() G.dzwiek("g_p5wlocz", 1, .7) G.wstrzas(4) end, { kolor = cZ })
			local x0, y0 = q.wx, q.wy za(w, zap, function() table.insert(poc, { typ = "a5twie", x = x0, y = y0, z = 0, vx = (X - x0) / .36, vy = (Y - y0) / .36, r = 0, przez = true, t = 0, dl = .36, a5r = floor(q.wr / 22.5 + .5) % 16, kto = w }) end)
			za(w, zap + .36, function() q.wx, q.wy = X, Y if q.ile >= n then lez(.7) end sypnij(X, Y, 2, 10, GRUZ, 5) end)
		end
		if w.t > P1 + .4 + n * c + .8 then wolny(w) end
	end
	-- OD 66 %: trzeci tyle lat nic nie mówił, że teraz nie może przestać. Litery lecą całymi słowami
	function S.a5tgada(w, dt, dx, dy, d, q, fa)
		local v = trojka(w)[3] if not v then wolny(w) return end
		local n, c = fa == 2 and 5 or 6, ({ .8, .8, .7 })[fa]
		if not w.bum then w.bum = 1 q.ile = 0 G.dzwiek("g_pop", 1, .7) H.krzyk("HE TALKED!", "he has been saving it up", cG) end
		if q.ile < n and w.t > .9 + q.ile * c then
			q.ile += 1 local a = G.kat(kot.x - v.x, kot.y - v.y) local pr = q.ile % 2 * 15
			for j = -3, 3 do for i = 1, 3 do local k = a + j * 30 + pr - 7 za(w, (i - 1) * .13, function() local x, y = G.kier(k) table.insert(poc, { typ = "a5tlit" .. i, x = v.x + x * 1.8, y = v.y + y * 1.8, z = 1.4, vx = x * 7.6, vy = y * 7.6, r = .72, dmg = sila(w, 12, 16), t = 0, dl = 2.8, kto = w }) end) end end
			G.dzwiek("g_p5kamlot", .8, 1.2 + q.ile % 3 * .15) sypnij(v.x, v.y, 1, 5, { JJ, PAP }, 5)
		end
		if w.t > 1.2 + n * c + .8 then wolny(w) end
	end
	-- OD 33 %: koniec dobrych manier, każdy odsłania swoje i wszystkie robią wszystko naraz
	function S.a5tszal(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = 1 q.ile = 0 q.e, q.f, q.g = .9, 1.3, 1.8 G.dzwiek("g_lew", 1.3, 1.2) G.wstrzas(8) H.krzyk("NO MORE MANNERS!", "they look, they listen, they yell", cC) end
		if w.t < 6 then
			local l = trojka(w)
			q.e -= dt if q.e <= 0 then q.e = 1.35 local a = G.kat(dx, dy) Be.pas(w.x, w.y, a, 18, 1.4, .8, sila(w, 19, 24), w, function() G.dzwiek("uderzenie", .9, .8) G.wstrzas(3) end, { od = 1.4 }) end
			q.f -= dt if q.f <= 0 then q.f = .55 Be.strefa(kot.x, kot.y, 1.8, 1.25, sila(w, 15, 19), w, function(X, Y) sypnij(X, Y, 1.4, 6, { CY, KU, PAP }, 6) G.dzwiek("g_kroki", .8, .8) end, cC) end
			q.g -= dt if q.g <= 0 and l[3] then q.g = 1.8 Be.fala(l[3].x, l[3].y, 1.6, 21, 8.5, sila(w, 17, 21), w, { kolor = cG }) end
		end
		if w.t > 7.4 then G.dzwiek("g_wdech", 1, .7) q.dobrze = nil okno(w, 2.6) end
	end
	-- z bliska: ten, przy którym stoi kotek, klaszcze
	function S.a5tklask(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = 1 local naj, o = w, 1e9 for i, v in trojka(w) do local e = (v.x - kot.x) ^ 2 + (v.y - kot.y) ^ 2 if e < o then naj, o, q.akt = v, e, i end end
			for i = 1, fa > 1 and 2 or 1 do Be.stozek(naj.x, naj.y, 0, 180, 1.2 + i * 3.4, .62 + (i - 1) * .4, sila(w, 20, 26), w, function(X, Y) sypnij(X, Y, 1 + i * 2, 14, ISK, 7) G.dzwiek("g_p5klep", 1.1, .7 + i * .1) G.wstrzas(4) end, { od = i == 1 and 0 or 4.4 }) end G.dzwiek("g_wdech", .7, 1.1)
		end
		if w.t > 1.3 then wolny(w, .3) end
	end
	function S.a5tprzest(w, dt)
		if not w.bum then w.bum = 1 w.nieczula = true T.sprzataj(w, nil, true) local q = T.mozg(w) mie(q) q.tz = nil for _, v in trojka(w) do v.z = 0 blask(v, 16) end G.dzwiek("g_gong", 1.3, .5) G.wstrzas(7) H.krzyk(w.fazaB == 2 and "ONE OF THEM HAS NEWS" or "THEY HAVE HAD ENOUGH", w.fazaB == 2 and "guess which one" or "paws off everything", cJ) end
		if w.t > 1.9 then w.nieczula = nil wolny(w, .3) end
	end
	local POPIS = { { "a5tpokaz", "a5tzam", "a5twieko" }, { "a5tgada", "a5tpokaz", "a5tzam", "a5twieko" }, { "a5tszal", "a5tpokaz", "a5tzam", "a5tgada", "a5twieko" } }
	local petla = T.petla(S, POPIS, "a5tza", function(w, dt, dx, dy) obrot(w, G.cel(w, dx, dy), 200 * dt) w.stan = "stoi" end)
	-- trzy zwykłe ataki na zmianę
	function S.a5tza(w, dt, dx, dy, d, q) q.zw = (q.zw or 0) % 3 + 1 q.ile = 0 stan(w, "a5tza" .. q.zw) end
	function RU.a5tri(w, dt, dx, dy, d, gon)
		local q = T.mozg(w) local m = mie(q) local l, bit = razem(w, q) q.bit = bit
		-- długo pod czyimś nosem: klaśnięcie (liczy się najbliższy bożek, nie tylko pierwszy)
		local naj = 1e9 for _, v in l do naj = min(naj, (v.x - kot.x) ^ 2 + (v.y - kot.y) ^ 2) end q.nos = max(0, (q.nos or 0) + (naj < 20 and dt or -1.5 * dt))
		if w.stan == "stoi" and gon and q.nos > 5 and (w.odp or 1) < .1 then q.nos = 0 stan(w, "a5tklask") end
		local r = petla(w, dt, dx, dy, d, gon)
		if w.stan ~= "a5tzam" and w.stan ~= "scena" then for i = 1, 3 do local v = l[i] if v then v.x, v.y = cokol(w, m[i]) v.z = 0 if i > 1 then v.stan = "stoi" end end end end
		-- posągi są przodem do widza, tylko trochę odwracają się za kotkiem: całe miny widać z przodu
		if w.stan ~= "scena" then for i = 1, 3 do local v = l[i] if v then v.rot = 45 + math.clamp(T.kat(G.kat(kot.x - v.x, kot.y - v.y), 45) * .4, -45, 45) end end end
		w.hpB = w.hp return r
	end
	-- bracia nie mają własnego rozumu; gdy pierwszy zniknie, znikają też
	local function brat(w, dt) w.kx, w.ky = 0, 0 w.t += dt local p = w.pan if not p or p.hp <= 0 or p.czeka then if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 end end
	RU.a5tb2, RU.a5tb3 = brat, brat
end

local cien, OST = {}, {} -- dwaj bracia na czas scenek (rysuje ich hak duszki) i miejsca, w których stali ostatnio
local FR = { a5twie = function(p) return p.a5r or 6 end }
for i = 1, 3 do FR["a5tnr" .. i] = function(p) return floor(p.t * 6) % 4 end FR["a5tlit" .. i] = function(p) return floor(p.t * 8) % 4 end end
function B.krok(dt) for _, p in Be_.poc do local f = FR[p.typ] if f then p.fr = f end end
	for _, v in G_.wrogowie do if v.hp > 0 and (v.typ == "a5tb2" or v.typ == "a5tb3") then OST[v.typ == "a5tb2" and 2 or 3] = { v.x, v.y, v.pan } end end
end
function B.czysc() table.clear(cien) table.clear(OST) end
function B.podloga(ekran)
	local w = H.szukaj(G_, "a5tri") if not w then return end
	-- w czasie zagadki pod bożkami palą się kręgi
	if w.stan == "a5tpokaz" or w.stan == "a5tczeka" then for _, v in trojka(w) do local X, Y = ekran(v.x, v.y) O.krag(X, Y, 2.9 + sin(w.t * 5) * .2, 0, cJ) end end
end

-- ---------- scenki ----------
-- Trzy cokoły. Na środku stoi jedna wielka złota bryła i nic. Pierwszy bożek podgląda przez palce, drugi nastawia ucha, trzeci już, już miał coś powiedzieć i zatyka sobie buzię. Rozskakują się po kątach.
B.SCENKI.a5tri = { dl = 6.2, im = 3.6, f = function(w, t, N)
	local G = N.G
	w.fazaB, w.wol, w.stan, w.z, w.hpB = 1, nil, "scena", 0, nil
	local e = math.clamp((t - 4) / .7, 0, 1) local k = e * e * (3 - 2 * e)
	for i = 1, 3 do local x, y = cokol(w, i) local a = (i * 120 - 165) * pi / 180 local x0, y0 = w.dx + cos(a) * 2.6, w.dy + sin(a) * 2.6
		local X, Y, z = x0 + (x - x0) * k, y0 + (y - y0) * k, sin(k * pi) * 4 + max(0, .7 - t) * (22 + i * 4) local an, f = "stoi", floor(t * 3) % 2
		if i == 1 and t > 1.4 and t < 2.2 then an, f = "akt", 0 elseif i == 2 and t > 2.2 and t < 3 then an, f = "akt", 0 elseif i == 3 and t > 3 and t < 3.4 then an, f = "mowi", 0 elseif i == 3 and t < 4 and t > 3.4 then an, f = "akt", 0 end
		if e > 0 and e < 1 then an, f = "hop", 0 elseif t > 4.8 then an, f = "numer", floor(t * 6) % 2 end
		if i == 1 then w.x, w.y, w.z, w.rot, w.an, w.fr = X, Y, z, 45, an, f else cien[i] = { x = X, y = Y, z = z, an = an, f = f, n = 4 } end
	end
	for i = 1, 3 do if t > .7 and N.raz("ld" .. i) then G.dzwiek("wielkie", .8, .8 + i * .1) G.wstrzas(6) N.pyl(w.dx, w.dy, 3.4, 16, GRUZ, 6) end end
	if t > 1.4 and N.raz("a") then G.dzwiek("g_wdech", .6, 1.4) end if t > 2.2 and N.raz("b") then G.dzwiek("g_kroki", .8, 1) end if t > 3 and N.raz("c") then G.dzwiek("g_p5kamlot", .9, 1.3) end if t > 3.4 and N.raz("d") then G.dzwiek("g_p5klep", .8, 1.2) end
	if t > 4.7 and N.raz("e") then G.dzwiek("g_gong", 1.2, .7) G.wstrzas(8) for i = 1, 3 do local x, y = cokol(w, i) N.pyl(x, y, 2.4, 14, ISK, 7) G.krag(x, y, 4, .5, cJ) end end
end }
-- Koniec: drzwiczki otwierają się same, trzy myszy patrzą na siebie, pakują walizki i uciekają gęsiego. Złote koty zostają puste i wreszcie mogą się zdrzemnąć.
B.SMIERC.a5tri = { dl = 6.4, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot, w.wol = w.sx, w.sy, 0, nil, "scena", 45, nil
	w.an, w.fr = t < 1.4 and "pada" or t < 2.6 and "otw" or "pada", t < 1.4 and 0 or t < 2.6 and floor(t * 6) % 2 or 1
	if t < 1.4 then w.x += sin(t * 60) * .06 if N.raz("s" .. floor(t / .35)) then G.dzwiek("rzmetal", .8, 1 - t * .3) N.pyl(w.x, w.y, 1.6, 6, ISK, 5, 3) end end
	if t > 1.4 and N.raz("dr") then G.dzwiek("g_p4klik", 1, .7) G.dzwiek("g_mysz", 1, 1) G.krag(w.x, w.y, 4, .5, cJ) end
	for i = 2, 3 do local o = OST[i] if o and (o[1] - w.sx) ^ 2 + (o[2] - w.sy) ^ 2 < 400 then cien[i] = { x = o[1], y = o[2], z = 0, an = w.an, f = w.fr, n = 4 } end end
	cien.my = t > 2.6 and { x = w.sx, y = w.sy, e = t - 2.6, n = 4 } or nil
	if t > 2.6 and N.raz("m" .. floor(t / .3)) then G.dzwiek("g_nozki", .5, 1.6) G.dzwiek("g_mysz", .3, 1.3 + sin(t * 9) * .2) end
	if t > 4.6 and N.raz("zz") then G.dzwiek("g_wdech", .8, .6) end
end }

-- ---------- rysowanie ----------
-- co robi bożek numer n; reszta stoi i zasłania to, co zwykle
function B.poza(w, n, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" then return "szal", floor(czas * 6) % 2
	elseif st == "a5tza" .. n then
		if n == 1 then local c = ({ .95, .85, .75 })[w.fazaB or 1] local e = (t - .3) % c return "akt", t < .3 and 0 or e < c - .3 and 0 or 1 elseif n == 2 then return "akt", floor(t * 4) % 3 end
		local c = ({ 1.35, 1.2, 1.05 })[w.fazaB or 1] local e = (t - .7) % c return "akt", (t < .7 and t or e) < .2 and t > .7 and 1 or 0
	elseif st == "a5tpokaz" then if q and q.per then for i = 1, 3 do if q.per[i] == n and t > .7 + (i - 1) * .65 then return "numer", floor(t * 6) % 2 end end end return "stoi", 0
	elseif st == "a5tczeka" then return "stoi", floor(czas * 3) % 2 elseif st == "a5tzle" then return "zamk", 0
	elseif st == "a5tzam" then local z = w.z return "hop", (z or 0) > .3 and 0 or 1
	elseif st == "a5twieko" then if n == 1 then return "akt", t % 1.3 < .8 and 0 or 1 end return "stoi", floor(czas * 3) % 2
	elseif st == "a5tgada" then return "mowi", floor(t * 7) % 2 elseif st == "a5tszal" or st == "a5tprzest" then return "szal", floor(czas * 6) % 2
	elseif st == "a5tklask" then if not q or q.akt == n then return "klask", t < .56 and 0 or 1 end
	elseif st == "a5tokno" or st == "oglusz" then if q and not q.dobrze then return "pada", 0 end return "otw", floor(t * 6) % 2 end
	return "stoi", floor(czas * 2) % 2
end
function B.rysuj(w, duszek, czas, r)
	local n = w.typ == "a5tb2" and 2 or w.typ == "a5tb3" and 3 or 1 local b = n == 1 and w or w.pan or H.szukaj(G_, "a5tri") or w
	local an, f = B.poza(b, n, czas) if b.stan == "a5tzam" and n > 1 then f = (w.z or 0) > .3 and 0 or 1 end
	if an ~= "stoi" then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`a5t{n}{an}{r}/{f}`, M.bozek, r * 22.5, n, an, f)
end
function B.duszki(dodaj, duszek, czas)
	for i = 2, 3 do local c = cien[i] if c then c.n -= 1 if c.n < 0 then cien[i] = nil else dodaj(duszek(`a5t{i}{c.an}2/{c.f}`, M.bozek, 45, i, c.an, c.f), c, c.z) end end end
	local m = cien.my if m then m.n -= 1 if m.n < 0 then cien.my = nil else for i = 0, 2 do local e = m.e - i * .3 if e > 0 then local f = floor(e * 14) % 4 local s = max(0, e - .5) dodaj(duszek("a5tmy" .. f, M.mysz, 100, f), { x = m.x + s * 5.4 + .4 * i, y = m.y + 1.6 + s * 1 }, abs(sin(e * 12)) * .3) end end end end
end
function B.zadania(d)
	for n = 1, 3 do for r = 0, 15 do for f = 0, 1 do d(`a5t{n}stoi{r}/{f}`, M.bozek, r * 22.5, n, "stoi", f) end if r % 2 == 0 then for an, i in { akt = 3, numer = 2, hop = 2, klask = 2 } do for f = 0, i - 1 do d(`a5t{n}{an}{r}/{f}`, M.bozek, r * 22.5, n, an, f) end end end end end
	for i = 1, 3 do for f = 0, 3 do d(`bea5tlit{i}{f}`, M.POC["a5tlit" .. i], f) d(`bea5tnr{i}{f}`, M.POC["a5tnr" .. i], f) end end
end
return B
