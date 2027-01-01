--!native
--!optimize 2
-- Główny boss strefy ruin: GRIMALKIN w dwóch etapach.
-- Etap 1, kot mag. Zwykły atak: laska wydłuża się i pełznie po ziemi jak wąż, a na koniec zwija się wokół kotka. Jego pomysł to pierścienie: wkłada łapę w jeden, a wychodzi z innego. Kotek też może przejść i wyskoczyć mu za plecami; mag wpada wtedy do środka i utyka.
-- Poza tym kapelusz z niespodziankami (na końcu zawsze wypada wanna i to na niego), teatr cieni z łapek, a od połowy życia FETCH: pies biegnie za laską i kręci panem na smyczy; bezpiecznie jest tylko przy psie.
-- Etap 2, olbrzym z cienia ze słońcem w brzuchu. Zwykły atak: półksiężyce pazurów, raz bliskie, raz dalekie. Jego pomysł to zaćmienie: arena dzieli się na dzień i noc, granica się przesuwa, a po oczach widać, co zaraz ugryzie (złote = dzień, błękitne = noc).
-- Poza tym czkawka małymi słońcami, dwie łapy z pierścieni klaszczą w kotka, od 66 % korona, która się zaciska, od 33 % dokładka: wciąga wszystko, aż się zakrztusi. Wygląd jest w Azt5d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, H, Ps = require(script.Parent.Azt5d), require(script.Parent.Azt4h), require(script.Parent.Piesek)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {}, PRZEM = {} }
local sin, cos, abs, pi, max, min, floor, ceil, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.ceil, math.sqrt
local F, FJ, OK, Z, C, CJ, CB, FI, KO, KJ, TU, TJ, PAP, RU_, CY = PAL.pgrim, PAL.pgrimj, PAL.pgrimb, PAL.zloto, PAL.a5cie, PAL.a5ciej, PAL.a5cieb, PAL.a5fij, PAL.a5kor, PAL.a5korj, PAL.a5tu, PAL.a5tuj, PAL.papier, PAL.a5rub, PAL.aztcyn
B.T = {
	a5grim = { n = "GRIMALKIN", hp = 440000, bije = 3.4, exp = 680, zl = { 1250, 1600 }, r = 1.6, wys = 7.4, pas = 10.6, prog = 40, hoj = 8, od = 60, odr = 0, panc = 30, boss = true, dud = true, druga = "a5grim2", kol = { F, FJ, OK, Z } },
	a5grim2 = { n = "GRIMALKIN, EATER OF THE SUN", hp = 650000, bije = 3.6, exp = 680, zl = { 1250, 1600 }, r = 2.9, wys = 8.4, pas = 12.4, prog = 60, hoj = 9, od = 60, odr = 0, panc = 30, boss = true, dud = true, pierw = "a5grim", kol = { C, CJ, CB, KO } },
}
B.STANY = { "a5glaska", "a5gport", "a5gutkn", "a5gkap", "a5gwanna", "a5gcien", "a5gap1", "a5gap2", "a5glezy", "a5gsio", "a5gokno", "a5gprzest", "a5gpazL", "a5gpazP", "a5gpazO", "a5gzac", "a5ghik", "a5gklask", "a5gkorona", "a5gwciaga", "a5gkrztusi", "a5gblask", "a5gokno2", "a5gprzest2" }
local MAG, ZLOTO, ISK, CIEN, SLO, PIANA = { F, FJ, OK, Z }, { Z, PAL.blyskj, PAP }, { OK, FJ, PAP }, { C, CJ, CB, FI }, { KO, KJ, Z }, { PAP, TJ, PAL.a5per }
local G_, Be_, N_, kot, T1, T2 = nil, nil, nil, nil, nil, nil
local cF, cO, cZ, cT, cR, cC, cB = O.c(FJ), O.c(OK), O.c(KO), O.c(TJ), O.c(PAL.a5rubj), O.c(C), O.c(CB)
local PSA = { -1.5, 12.5 } -- gdzie siedzi pies (od środka areny)
local SC = nil -- { co, t, x, y }: rzeczy dorysowywane w scenkach
local function lin(a, b, e) return a + (b - a) * e end
local function gl(e) e = max(0, min(1, e)) return e * e * (3 - 2 * e) end

-- ---------- wąż z laski: tor w kształcie litery S ----------
local WL = 16 -- jak daleko sięga
local function tor(x, y, a, s, e) local u, v = G_.kier(a) local b, d = sin(e * 2 * pi * 1.25) * s * 2.7 * min(1, e * 2.6), 1.4 + e * (WL - 1.4) return x + u * d - v * b, y + v * d + u * b end
local ZW = .95 -- po ilu sekundach zwój się zaciska
-- ---------- zaćmienie: wszystko liczone ze znacznika, więc każdy gracz widzi to samo ----------
-- znacznik: vx = kąt początkowy / 10, vy = wzór, spad = bity (1 = rani noc), r = tempo
local RAR, IMP0 = 17.8, 2.3 -- promień areny i kiedy bije pierwszy raz
local WZ = { { 15, 0 }, { 26, 1 }, { 17, 2 } }
-- u = w prawo, v = w dół ekranu (klocki); true = noc
local function noc(p, t, u, v)
	local k = p.vy local a = (p.vx * 10 + t * WZ[k][1]) * pi / 180
	if k == 1 then return u * cos(a) + v * sin(a) > 0
	elseif k == 2 then return (u - cos(a) * 7.4) ^ 2 + (v - sin(a) * 7.4) ^ 2 < 118 end
	for i = 0, 2 do local e = a + i * 2.0944 if (u - cos(e) * 9.6) ^ 2 + (v - sin(e) * 9.6) ^ 2 < 21 then return false end end
	return true
end
-- numer najbliższego uderzenia, czy bije w noc, ile z oczekiwania minęło
local function impuls(p, t)
	local n = floor((p.dl - IMP0 - .9) / p.r + .5) + 1
	local k = max(0, ceil((t - IMP0) / p.r)) if k >= n then return nil end
	local od, za = k == 0 and .7 or IMP0 + (k - 1) * p.r, IMP0 + k * p.r
	return k, bit32.btest(floor(p.spad + .5), bit32.lshift(1, k)), max(0, min(1, (t - od) / (za - od))), za - t
end
B.noc, B.impuls = noc, impuls
local ZAC, KOR = nil, nil -- trwające zaćmienie i korona
local function promKor(p) local t = p.t - .65 return t < 0 and 5.4 or max(.7, 5.4 - t * p.r) end
B.promKor = promKor

function B.start(N, RU)
	local G, Be, obrot, idz, los, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	T1 = H.boss(N, { typ = "a5grim", okno = "a5gokno", przest = "a5gprzest", bliskoS = "a5gsio", blisko = 4.4, bliskoT = 6, progi = { .5 }, moc = { 1, 1.12 } })
	T2 = H.boss(N, { typ = "a5grim2", okno = "a5gokno2", przest = "a5gprzest2", bliskoS = "a5gblask", blisko = 5.6, bliskoT = 8, odp = { .8, .65, .5 } })
	local function nowy(typ, w, x, y, z, o) o.typ, o.kto, o.x, o.y, o.z, o.t = typ, w, x, y, z, 0 table.insert(poc, o) return o end
	local function stoi(typ, w, x, y, dl, a, b) return nowy(typ, w, x, y, 0, { stoi = true, dl = dl, vx = a or 0, vy = b or 0 }) end
	local function lukiem(typ, w, X, Y, dl, x0, y0, po) return nowy(typ, w, x0 or w.x, y0 or w.y, 2, { X0 = x0 or w.x, Y0 = y0 or w.y, X = X, Y = Y, dl = dl, po = po }) end
	-- pierścień: r = w którą stronę patrzy, X, Y = gdzie się z niego wychodzi
	local function pier(w, x, y, r, dl, X, Y, zl) return nowy(zl and "a5gportz" or "a5gport", w, x, y, 0, { stoi = true, dl = dl, vx = r, vy = 0, X0 = x, Y0 = y, X = X, Y = Y }) end
	local function zostaw(w, typ) for i = #poc, 1, -1 do if poc[i].kto == w and poc[i].typ == typ then table.remove(poc, i) end end end

	-- ================= ETAP 1 =================
	local S, sila, stan, wolny, za = {}, T1.sila, T1.stan, T1.wolny, T1.za
	local function cios(w, ile) w.hp = max(1, w.hp - w.mhp * ile) w.bl = .12 end
	function S.a5gokno(w, dt, dx, dy, d, q) if w.t > (q.okno or 2) then wolny(w, .4) end end
	-- ZWYKŁY: laska-wąż. Dwa albo trzy razy pełznie esem (w zakolach jest bezpiecznie), ostatni raz okrąża kotka i się zaciska
	function S.a5glaska(w, dt, dx, dy, d, q, fa)
		local n, zap = fa + 2, fa == 1 and .74 or .64 local ost = q.ile == n - 1
		if w.t < .14 then obrot(w, G.cel(w, dx, dy), 800 * dt) end
		if not w.bum and w.t >= .14 then
			w.bum = 1 G.dzwiek("rzut", .8, .6) G.dzwiek("g_grzechot", .8, 1.2)
			if ost then
				local X, Y = T1.naArenie(w, w.x + dx + G.zx(w, .4), w.y + dy + G.zy(w, .4), 15) stoi("a5gzwoj", w, X, Y, ZW + .5, G.kat(w.x - X, w.y - Y) / 10)
				Be.strefa(X, Y, 3.5, ZW, sila(w, 27, 33), w, function(x, y) G.dzwiek("g_p5klep", 1, .7) G.dzwiek("g_wilk", 1, .6) G.wstrzas(6) sypnij(x, y, 2, 20, MAG, 7) end, cO)
			else
				local a, s = w.rot, (q.ile + q.nr // 2) % 2 == 0 and 1 or -1
				stoi("a5gwaz", w, w.x, w.y, zap + .72, a / 10, s)
				local px, py = w.x, w.y
				for i = 1, 7 do local x, y = tor(w.x, w.y, a, s, i / 7) local u, v = x - px, y - py local l = sqrt(u * u + v * v)
					Be.pas(px, py, G.kat(u, v), l + .3, 1, zap + i * .055, sila(w, 21, 26), w, function() sypnij(x, y, .7, 4, MAG, 5) if i == 1 then G.dzwiek("ciecie1", 1, .7) elseif i == 7 then G.dzwiek("g_trzask", 1, .9) G.dzwiek("g_wilk", .7, 1) G.wstrzas(3) end end, { kolor = cF, od = i == 1 and 1.4 or 0 }) px, py = x, y end
			end
		end
		if w.t > (ost and ZW + .75 or zap + .8) then q.ile += 1 if ost then wolny(w) else stan(w, "a5glaska") end end
	end
	-- POMYSŁ: PIERŚCIENIE. Z przodu osłania go kołnierz (tar), więc najlepiej wejść w pierścień i wyskoczyć za nim
	local ZLO = { -2.5, -.7 } -- złoty pierścień względem maga, a wychodzi się po jego drugiej stronie
	function S.a5gport(w, dt, dx, dy, d, q, fa)
		local n, co, zap = fa == 1 and 5 or 7, fa == 1 and 1.05 or .9, fa == 1 and .85 or .74
		local kon = 1.5 + n * co + .5
		if not w.bum then
			w.bum, q.ile, q.dal = 1, 0, nil q.sx, q.sy = w.x, w.y G.dzwiek("g_portal", 1, .8) H.krzyk("MIND THE GAP!", "go in one, come out behind him", cO)
			local a0, X, Y = los(0, 120), w.dx + ZLO[1] - 1.7, w.dy + ZLO[2] q.pie = {}
			for i = 0, 2 do local u, v = G.kier(a0 + i * 120) local x, y = G.wolne(w.dx + u * 10, w.dy + v * 10) pier(w, x, y, i % 2 == 0 and 2 or 3, kon, X, Y) sypnij(x, y, 1, 10, MAG, 5) table.insert(q.pie, { x, y, 0 }) end
			pier(w, w.dx + ZLO[1], w.dy + ZLO[2], 4, kon, lin(w.dx, q.pie[1][1], .8), lin(w.dy, q.pie[1][2], .8), true)
		end
		local e = gl(w.t / .7) w.x, w.y, w.rot = lin(q.sx, w.dx, e), lin(q.sy, w.dy, e), 45
		w.tar = w.t > .7 or nil
		if q.ile < n and w.t > 1 + q.ile * co then
			q.ile += 1 local kx, ky = w.x + dx, w.y + dy
			-- bije z tych pierścieni, z których dosięgnie; ten sam dwa razy pod rząd tylko, gdy nie ma innego
			local l = {} for i, p in q.pie do local r = (p[1] - kx) ^ 2 + (p[2] - ky) ^ 2 table.insert(l, { r + (p[3] == q.ile - 1 and 60 or 0), p }) end table.sort(l, function(a, b) return a[1] < b[1] end)
			for j = 1, fa == 2 and q.ile % 2 == 0 and 2 or 1 do
				local p = l[j][2] p[3] = q.ile local x, y = p[1], p[2] local a = G.kat(kx + G.zx(w, .4) - x, ky + G.zy(w, .4) - y)
				stoi("a5grek", w, x, y, zap + .5, a / 10, zap) G.dzwiek("g_portal", .6, 1.4)
				Be.pas(x, y, a, 11, 1.45, zap, sila(w, 24, 30), w, function(X, Y) local u, v = G.kier(a) G.dzwiek("uderzenie", 1, .7) G.dzwiek("g_p5lapa", .9, .8) G.wstrzas(4) for i = 3, 11, 2 do sypnij(X + u * i, Y + v * i, .9, 4, MAG, 6) end end, { kolor = cF, od = .6 })
			end
		end
		-- ktoś nagle pojawił się za plecami: kopniak
		local X, Y = w.dx + ZLO[1] - 1.7, w.dy + ZLO[2] local r = sqrt((w.x + dx - X) ^ 2 + (w.y + dy - Y) ^ 2)
		if r > 6.4 then q.dal = w.t elseif r < 2.8 and q.dal and w.t - q.dal < .3 and w.t > 1 then
			T1.sprzataj(w, nil, true) q.pot = {} w.tar = nil cios(w, .025) stan(w, "a5gutkn") w.x, w.y, w.rot = w.dx + ZLO[1], w.dy + ZLO[2], 225
			G.dzwiek("g_p5klep", 1.3, .6) G.dzwiek("g_piskK", .9, .7) G.dzwiek("g_portal", 1, .6) G.wstrzas(9) sypnij(w.x, w.y, 1.6, 26, ISK, 8) H.krzyk("STUCK!", "kick the end that is still here", cZ)
			local p = q.pie[1] for _, o in q.pie do if (o[2] - o[1]) > (p[2] - p[1]) then p = o end end
			pier(w, w.x, w.y, 2, 4.3, w.x + 1.6, w.y - 1.6, true) .X0 = nil pier(w, p[1], p[2], 2, 4.3, p[1], p[2]) .X0 = nil stoi("a5gprz", w, p[1], p[2], 4.2)
		end
		if w.stan == "a5gport" and w.t > kon then w.tar = nil wolny(w, .9) end
	end
	function S.a5gutkn(w, dt, dx, dy, d, q)
		w.rot = 225 if floor(w.t / .5) ~= floor((w.t - dt) / .5) then G.dzwiek("g_piskK", .5, .8 + los(0, .3)) sypnij(w.x, w.y, 1, 4, ISK, 4) end
		if w.t > 4.3 then G.dzwiek("g_pop", 1.2, .7) sypnij(w.x, w.y, 1.4, 20, MAG, 8) G.krag(w.x, w.y, 3, .3, cF) wolny(w, .7) end
	end
	-- KAPELUSZ: rękawica na sprężynie, ciastka, królik. Ostatnia zawsze jest wanna i spada na niego
	local function pudlo(w, X, Y)
		lukiem("a5gpudl", w, X, Y, .7, nil, nil, function(x, y)
			if w.hp <= 0 then return end stoi("a5gpud", w, x, y, 2.5) G.dzwiek("drewno", .8, 1.2) sypnij(x, y, .6, 5, MAG, 4)
			for k = 0, 1 do for i = 0, 3 do local a = 45 + k * 45 + i * 90 local dl = .85 + k * .85
				Be.pas(x, y, a, 5.6, .95, dl, sila(w, 20, 25), w, function() if i == 0 then G.dzwiek("g_p5klep", 1, 1 + k * .2) G.dzwiek("g_pop", 1, .7) G.wstrzas(3) end if w.hp > 0 then stoi("a5gpie", w, x, y, .4, a / 10) end end, { kolor = cR })
			end end
		end)
	end
	local function krolik(w, x0, y0, n)
		local kx, ky = w.kotx or kot.x, w.koty or kot.y
		local a, b = kx - x0, ky - y0 local r = max(.1, sqrt(a * a + b * b)) local e = min(r, 5.6) / r local X, Y = T1.naArenie(w, x0 + a * e, y0 + b * e, 17)
		local rr = floor(G.kat(a, b) / 22.5 + .5) % 16
		nowy("a5gkro", w, x0, y0, 0, { X0 = x0, Y0 = y0, X = X, Y = Y, dl = .62, vx = rr, vy = 0 }) G.dzwiek("zryw", .7, 1.5)
		Be.strefa(X, Y, 1.95, .62, sila(w, 19, 24), w, function(p, l) sypnij(p, l, 1.2, 8, PIANA, 6) G.dzwiek("uderzenie", .8, 1.2) G.wstrzas(2.5) if w.hp > 0 and w.stan ~= "scena" then if n > 1 then stoi("a5gkros", w, p, l, .24, rr) za(w, .22, function() krolik(w, p, l, n - 1) end) else G.dzwiek("g_pop", .9, 1.4) sypnij(p, l, 1, 14, ISK, 7) end end end, cR)
	end
	local function torty(w, dx, dy)
		G.dzwiek("g_plusk", .7, 1.3) local a0 = los(0, 6.28)
		for i = 0, 6 do local r = i == 0 and 0 or 3.4 local X, Y = T1.naArenie(w, w.x + dx + cos(a0 + i * pi / 3) * r, w.y + dy + sin(a0 + i * pi / 3) * r, 17.4) lukiem("a5gtort", w, X, Y, .85 + i * .07)
			Be.strefa(X, Y, 1.35, .85 + i * .07, sila(w, 14, 18), w, function(x, y) sypnij(x, y, .9, 7, PIANA, 6) G.dzwiek("g_plusk", .6, 1 + i * .05) T1.kaluza(w, x, y, 1.1, 2.6, { dmg = 0, ef = "lep", kolor = O.c(PAL.a5per) }) end, cR) end
	end
	function S.a5gkap(w, dt, dx, dy, d, q, fa)
		local L = fa == 1 and { 1, 3, 1 } or { 1, 2, 3, 1, 2 } local co = 1.25 local kon = .5 + #L * co
		if not w.bum then w.bum, q.ile = 1, 0 G.dzwiek("szmata", 1, 1) if not q.kapW then q.kapW = true H.krzyk("PICK A SURPRISE!", "he never cleans that hat", cR) end end
		w.rot = 45 + max(-45, min(45, T1.kat(G.kat(dx, dy), 45)))
		if q.ile < #L and w.t > .5 + q.ile * co then
			q.ile += 1 local k = L[q.ile] G.dzwiek("g_pop", .9, .8 + q.ile * .1) sypnij(w.x + .7, w.y - .7, .5, 8, ISK, 6)
			if k == 1 then local X, Y = T1.naArenie(w, w.x + dx * .72 + los(-1.4, 1.4), w.y + dy * .72 + los(-1.4, 1.4), 15) pudlo(w, X, Y) elseif k == 2 then torty(w, dx, dy) else krolik(w, w.x + .7, w.y - .7, 3 + fa) end
		end
		if w.bum == 1 and w.t > kon + .5 then w.bum = 2 G.dzwiek("g_wdech", 1, .7) nowy("a5gwan", w, w.x, w.y, 17, { X0 = w.x, Y0 = w.y, X = w.x, Y = w.y, spad = 17, dl = 1 }) Be.strefa(w.x, w.y, 3.4, 1, sila(w, 22, 27), w) H.krzyk("NOT THE BATHTUB!", "anything but the bathtub", cT) end
		if w.bum == 2 and w.t > kon + 1.5 then stan(w, "a5gwanna") cios(w, .02) G.dzwiek("g_plusk", 1.3, .6) G.dzwiek("g_patelnia", 1, .6) G.dzwiek("g_piskK", .8, .7) G.wstrzas(9) for i = 1, 3 do sypnij(w.x, w.y, 2, 14, PIANA, 5 + i * 2) end end
	end
	function S.a5gwanna(w, dt, dx, dy, d, q)
		w.rot = 45 if floor(w.t / .3) ~= floor((w.t - dt) / .3) then sypnij(w.x, w.y, 1.6, 3, PIANA, 4) if floor(w.t / .3) % 3 == 0 then G.dzwiek("g_babelki", .7, 1.2) end end
		if w.t > 3.7 then G.dzwiek("g_plusk", 1, 1) sypnij(w.x, w.y, 2, 22, PIANA, 8) wolny(w, .5) end
	end
	-- TEATR CIENI: 1 ptak (skrzydła), 2 krokodyl (szczęki, potem środek), 3 pies (kłapie tam, gdzie stoi kotek)
	local CZ = { 1.15, 1.05, 1.1 }
	local function cien(w, k, dx, dy, op)
		local a = G.kat(dx, dy) local dl = CZ[k] + (op or 0) G.dzwiek("g_upior", .7, .8 + k * .15)
		if k == 1 then stoi("a5gcien1", w, w.x, w.y, dl + .25, a / 10) for s = -1, 1, 2 do Be.stozek(w.x, w.y, a + s * 66, 36, 14, dl, sila(w, 24, 29), w, function(X, Y) G.dzwiek("g_skrzydelka", 1, .6) G.wstrzas(4) for i = 3, 12, 3 do local u, v = G.kier(a + s * 66) sypnij(X + u * i, Y + v * i, 1.6, 6, CIEN, 6) end end, { kolor = cF, od = 1.4 }) end
		elseif k == 2 then stoi("a5gcien2", w, w.x, w.y, dl + .8, a / 10)
			for s = -1, 1, 2 do Be.stozek(w.x, w.y, a + s * 25, 11, 15, dl, sila(w, 23, 28), w, function(X, Y) if s == 1 then G.dzwiek("g_aligator", 1, 1) G.wstrzas(3) end local u, v = G.kier(a + s * 25) for i = 3, 14, 3 do sypnij(X + u * i, Y + v * i, .8, 4, CIEN, 5) end end, { kolor = cF, od = 1.4 }) end
			Be.stozek(w.x, w.y, a, 15, 15, dl + .58, sila(w, 27, 33), w, function(X, Y) G.dzwiek("g_aligator", 1.2, .7) G.dzwiek("g_trzask", 1, .8) G.wstrzas(6) local u, v = G.kier(a) for i = 3, 14, 2 do sypnij(X + u * i, Y + v * i, 1.2, 5, CIEN, 6) end end, { kolor = cR, od = 1.4 })
		else local X, Y = T1.naArenie(w, w.x + dx + G.zx(w, .6), w.y + dy + G.zy(w, .6), 16) stoi("a5gcien3", w, X, Y, dl + .25, a / 10) Be.strefa(X, Y, 3.3, dl, sila(w, 25, 30), w, function(p, l) G.dzwiek("g_wilk", 1.2, .6) G.dzwiek("g_trzask", 1, .7) G.wstrzas(6) sypnij(p, l, 2.4, 18, CIEN, 7) end, cF) end
	end
	function S.a5gcien(w, dt, dx, dy, d, q, fa)
		local L = fa == 1 and { { 1 }, { 2 }, { 3 } } or { { 1, 3 }, { 2 }, { 3, 1 }, { 2, 3 } } local co = 1.75
		if not w.bum then w.bum, q.ile = 1, 0 G.dzwiek("g_smiechM", .7, 1.2) if not q.cieW then q.cieW = true H.krzyk("SHADOW PUPPETS!", "mind the bird, the croc and the pup", cF) end end
		if q.ile < #L and w.t > .45 + q.ile * co then q.ile += 1 w.rot = G.kat(dx, dy) for i, k in L[q.ile] do cien(w, k, dx, dy, (i - 1) * .3) end end
		if w.t > .45 + #L * co + .5 then T1.okno(w, 1.5) end
	end
	-- FETCH (od połowy): laska leci, pies za nią, a mag na końcu smyczy zatacza koło. Pies jest dobry i przy nim nic nie grozi
	function S.a5gap1(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = 1 if q.apn == nil then q.apn = 0 q.psx, q.psy = w.dx + PSA[1], w.dy + PSA[2] H.krzyk("FETCH!", "stay close to the good boy", cZ) G.dzwiek("g_wilk", 1, 1.2) end
			w.rot = G.kat(dx, dy) G.dzwiek("rzut", 1, .7)
			local a = los(0, 6.28) q.cx, q.cy = T1.naArenie(w, w.x + dx + cos(a) * 1.8, w.y + dy + sin(a) * 1.8, 10)
			Be.strefa(q.cx, q.cy, 1.2, .8, sila(w, 12, 16), w, function(x, y) G.dzwiek("drewno", .9, .8) sypnij(x, y, .7, 7, MAG, 5) end, cO)
			lukiem("a5gkij", w, q.cx, q.cy, .8, nil, nil, function(x, y) if w.hp > 0 then stoi("a5gkijst", w, x, y, .9) end end)
		end
		-- pies rusza tak, żeby być przy lasce chwilę po niej
		if w.bum == 1 and w.t > .45 then w.bum = 2 local a, b = q.cx - q.psx, q.cy - q.psy local l = max(.1, sqrt(a * a + b * b)) local dl = max(.5, l / 19) q.psd = dl nowy("a5gpsb", w, q.psx, q.psy, 0, { vx = a / dl, vy = b / dl, r = 0, dl = dl, przez = true }) G.dzwiek("g_wilk", 1, 1.3) end
		if w.bum == 2 and w.t > .45 + q.psd then w.bum = 3 q.psx, q.psy = q.cx, q.cy stoi("a5gpss", w, q.cx, q.cy, 2.25) stan(w, "a5gap2") end
	end
	local SMY = 5.4 -- długość smyczy
	function S.a5gap2(w, dt, dx, dy, d, q, fa)
		local zap, co = .6, .1
		if not w.bum then
			w.bum, q.sx, q.sy, q.sa, q.kr = 1, w.x, w.y, G.kat(w.x - q.cx, w.y - q.cy), los(0, 1) < .5 and 1 or -1 G.dzwiek("g_piskK", 1, .6) G.dzwiek("g_p5wlocz", 1, 1.2)
			for i = 0, 7 do Be.stozek(q.cx, q.cy, q.sa + q.kr * (i + .5) * 45, 24, 8, zap + i * co, sila(w, 24, 30), w, function(X, Y) local u, v = G.kier(q.sa + q.kr * (i + .5) * 45) sypnij(X + u * SMY, Y + v * SMY, 1.2, 6, MAG, 7) if i % 3 == 0 then G.dzwiek("ciecie1", .9, .6) G.wstrzas(3) end end, { kolor = cR, od = 2.7 }) end
		end
		local e, r = w.t - zap, 1
		if e < 0 then local a = q.sa local u, v = G.kier(a) local f = gl(w.t / zap) w.x, w.y = lin(q.sx, q.cx + u * SMY, f), lin(q.sy, q.cy + v * SMY, f) w.rot = (a + 180) % 360 w.z = 0
		elseif e < .9 then local a = q.sa + q.kr * e / .8 * 360 local u, v = G.kier(a) w.x, w.y = q.cx + u * SMY, q.cy + v * SMY w.z = .7 w.rot = (a + 180) % 360 if floor(e / .15) ~= floor((e - dt) / .15) then sypnij(w.x, w.y, .7, 4, MAG, 5) end
		else w.z = max(0, .7 - (e - .9) * 4) end
		if e > 1.15 then
			q.apn += 1 w.z = 0
			if q.apn < 3 then stan(w, "a5gap1") else q.apn = nil stan(w, "a5glezy") cios(w, .015) G.dzwiek("przewrot", 1.1, .7) G.dzwiek("g_wilk", .8, 1.4) G.wstrzas(6) sypnij(w.x, w.y, 1.6, 18, MAG, 7) H.krzyk("GOOD BOY!", "bad day for Grimalkin", cZ) stoi("a5gpss", w, q.cx, q.cy, 3.6) end
		end
	end
	function S.a5glezy(w, dt) w.rot = 45 if w.t > 3.7 then wolny(w, .4) end end
	-- z bliska: stuka laską i dookoła kłapią psie głowy
	function S.a5gsio(w, dt, dx, dy, d, q)
		if not w.bum then w.bum = 1 G.dzwiek("g_wilk", .9, .7) Be.strefa(w.x, w.y, 4.9, .8, sila(w, 24, 29), w, function(X, Y) G.dzwiek("g_trzask", 1.2, .7) G.dzwiek("g_wilk", 1, .8) G.wstrzas(6) Be.ciag(X, Y, 8, -13, .35, w) for i = 0, 7 do local u, v = G.kier(i * 45) sypnij(X + u * 3.6, Y + v * 3.6, .7, 4, MAG, 7) if w.hp > 0 then stoi("a5gpsi", w, X + u * 3.4, Y + v * 3.4, .45, i * 2) end end end, cO) end
		if w.t > 1.35 then wolny(w, .3) end
	end
	function S.a5gprzest(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, w.pod, w.z, w.tar, q.nr, q.sp, q.ile, q.apn = true, true, 0, nil, 1, 0, 0, nil T1.sprzataj(w, nil, true) Be.ciag(w.x, w.y, 14, -11, .8, w) G.dzwiek("g_smiechM", 1.3, .8) G.dzwiek("g_portal", 1, .5) G.wstrzas(8) H.krzyk("LAUGH IT UP!", "he still has a dog", cF) end
		obrot(w, 45, 300 * dt) if q.ile < 4 and w.t > .2 + q.ile * .3 then q.ile += 1 G.krag(w.x, w.y, 3 + q.ile * 3, .45, cF) sypnij(w.x, w.y, 2, 16, MAG, 10) end
		if w.t > 1.8 then w.pod = nil wolny(w, .2) end
	end
	local P1 = T1.petla(S, { { "a5gport", "a5gkap", "a5gcien" }, { "a5gap1", "a5gport", "a5gcien", "a5gkap" } }, "a5glaska", function(w, dt, dx, dy, d)
		-- sunie nad ziemią i trzyma się na długość laski
		obrot(w, G.cel(w, dx, dy), 260 * dt) w.stan = "stoi" local a, b, v = dx, dy, 0 if d > 6.5 then v = 6 elseif d < 3.4 then a, b, v = -dx - dy * .5, -dy + dx * .5, 4.6 end
		if (w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2 > 150 then a, b, v = w.dx - w.x, w.dy - w.y, 5.6 end if v > 0 then w.stan = "idzie" idz(w, a, b, v, dt) end
	end)
	function RU.a5grim(w, dt, dx, dy, ...) w.kotx, w.koty = w.x + dx, w.y + dy if w.stan ~= "a5gport" then w.tar = nil end return P1(w, dt, dx, dy, ...) end

	-- ================= ETAP 2 =================
	local D = {} local sila2, stan2, wolny2, okno2, za2 = T2.sila, T2.stan, T2.wolny, T2.okno, T2.za
	local function przodem(w, dt, dx, dy) obrot(w, 45 + max(-50, min(50, T2.kat(G.kat(dx, dy), 45))), 170 * dt) end
	function D.a5gokno2(w, dt, dx, dy, d, q) obrot(w, 45, 200 * dt) if w.t > (q.okno or 2) then wolny2(w, .45) end end
	-- ZWYKŁY: półksiężyce. Bliski i daleki na zmianę, na koniec oba, jeden po drugim
	local function pazur(w, a, dal, dl, dm)
		Be.stozek(w.x, w.y, a, 62, dal and 14.4 or 7.8, dl, dm, w, function(X, Y)
			G.dzwiek("ciecie1", 1.1, dal and .5 or .7) G.dzwiek("g_lew", .6, 1) G.wstrzas(dal and 5 or 4) if w.hp > 0 then stoi("a5gluk", w, X, Y, .24, a / 10, dal and 1 or 0) end
			for i = -2, 2 do local u, v = G.kier(a + i * 25) local r = dal and 11 or 5.4 sypnij(X + u * r, Y + v * r, 1.4, 5, CIEN, 7) end
		end, { od = dal and 7.2 or 2.4, kolor = cB })
	end
	local function ciach(w, dt, dx, dy, d, q, fa)
		local n, dl = ({ 3, 4, 5 })[fa], ({ .86, .76, .68 })[fa]
		if not w.bum then
			w.bum = 1 local a = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) G.dzwiek("rzut", .9, .5) q.ile += 1
			if w.stan == "a5gpazO" then local dal = d > 7.4 pazur(w, a, dal, dl + .1, sila2(w, 26, 31)) pazur(w, a, not dal, dl + .62, sila2(w, 26, 31)) else pazur(w, a, d > 7.4 == (q.ile % 3 ~= 0), dl, sila2(w, 23, 28)) end
		end
		przodem(w, dt, dx, dy)
		if w.t > dl + (w.stan == "a5gpazO" and 1.05 or .36) then if q.ile >= n then wolny2(w) else stan2(w, q.ile == n - 1 and "a5gpazO" or q.ile % 2 == 0 and "a5gpazL" or "a5gpazP") end end
	end
	D.a5gpazL, D.a5gpazP, D.a5gpazO = ciach, ciach, ciach
	-- POMYSŁ 2: ZAĆMIENIE
	function D.a5gzac(w, dt, dx, dy, d, q, fa)
		local n, co = ({ 4, 5, 5 })[fa], ({ 2.35, 2.1, 1.95 })[fa] local dl = IMP0 + (n - 1) * co + .9
		if not w.bum then
			w.bum, q.ile = 1, 0 q.zn = ((q.zn or 0)) % 3 + 1
			-- co najmniej jedna zmiana oczu na trzy uderzenia
			local b, o, z = 0, los(0, 1) < .5 and 1 or 0, 0 for k = 0, n - 1 do b += o * 2 ^ k if los(0, 1) < .6 or z >= 1 then o, z = 1 - o, 0 else z += 1 end end
			stoi("a5gzacm", w, w.dx, w.dy, dl, los(0, 36), min(fa, q.zn)) local p = poc[#poc] p.spad, p.r = b, co
			G.dzwiek("g_gong", 1.1, .6) G.dzwiek("g_smiechM", 1, .6) G.wstrzas(6) H.krzyk("ECLIPSE!", "gold eyes: run from the light. blue eyes: run from the dark", cZ)
		end
		przodem(w, dt, dx, dy)
		-- w trzeciej fazie dorzuca małe słońca
		if fa == 3 and q.ile < n - 1 and w.t > IMP0 + .5 + q.ile * co then q.ile += 1 local X, Y = T2.naArenie(w, w.x + dx + G.zx(w, .5), w.y + dy + G.zy(w, .5), 17) lukiem("a5gslo", w, X, Y, 1) Be.strefa(X, Y, 1.7, 1, sila2(w, 16, 20), w, function(x, y) sypnij(x, y, 1, 10, SLO, 7) G.dzwiek("ogien", .6, 1.3) end, cR) end
		if w.t > dl then okno2(w, 3.8) G.dzwiek("g_brzuch", 1.2, .7) H.krzyk("TUMMY ACHE!", "the sun does not agree with him", cZ) end
	end
	-- CZKAWKA: nierówny rytm; każde hik to fala i małe słońca
	local PRZ = { .85, .5, .95, .32, .32, .8, .4 }
	function D.a5ghik(w, dt, dx, dy, d, q, fa)
		local n = ({ 4, 5, 7 })[fa]
		if not w.bum then w.bum = 1 if q.ile == 0 and not q.hikW then q.hikW = true H.krzyk("HIC!", "sun sandwiches are spicy", cZ) end end
		przodem(w, dt, dx, dy)
		if w.bum == 1 and w.t > .42 then
			w.bum = 2 q.ile += 1 G.dzwiek("g_pop", 1.2, .5 + q.ile * .05) G.dzwiek("g_piskK", .7, .5) G.wstrzas(5) if q.ile % 2 == 1 then Be.fala(w.x, w.y, 3, 17.5, 9.5, sila2(w, 18, 23), w, { ef = "ogien", kolor = cZ }) end
			for i = 0, 3 + fa do local X, Y if i == 0 then X, Y = w.x + dx + G.zx(w, .5), w.y + dy + G.zy(w, .5) else local a, r = los(0, 6.28), los(5, 16) X, Y = w.dx + cos(a) * r, w.dy + sin(a) * r end X, Y = T2.naArenie(w, X, Y, 17)
				local dl = .95 + i * .05 lukiem("a5gslo", w, X, Y, dl) Be.strefa(X, Y, 1.5, dl, sila2(w, 17, 21), w, function(x, y) sypnij(x, y, .9, 7, SLO, 6) if i < 2 then G.dzwiek("ogien", .5, 1.3) end T2.kaluza(w, x, y, 1.1, 2.4, { dmg = sila2(w, 5, 6), ef = "ogien", kolor = cZ }) end, cR) end
		end
		if w.t > .8 + (PRZ[q.ile] or .5) then if q.ile >= n then okno2(w, 1.6) else stan2(w, "a5ghik") end end
	end
	-- KLAŚNIĘCIE: po obu stronach kotka otwierają się pierścienie, a z nich naraz dwie łapy. Przez pierścienie wciąż można uciec
	function D.a5gklask(w, dt, dx, dy, d, q, fa)
		local n, zap = ({ 3, 4, 5 })[fa], ({ 1.05, .95, .85 })[fa] local co = zap + .55
		if not w.bum then w.bum, q.ile, q.a = 1, 0, los(0, 180) G.dzwiek("g_portal", 1, .6) if not q.klW then q.klW = true H.krzyk("CLAP CLAP!", "you are the thing in between", cF) end end
		przodem(w, dt, dx, dy)
		if q.ile < n and w.t > .4 + q.ile * co then
			q.ile += 1 q.a += 68 local X, Y = T2.naArenie(w, w.x + dx + G.zx(w, .35), w.y + dy + G.zy(w, .35), 12) local u, v = G.kier(q.a) local P = {} G.dzwiek("g_portal", .8, 1.1 + q.ile * .06)
			for s = -1, 1, 2 do local x, y = T2.naArenie(w, X + u * s * 10, Y + v * s * 10, 18) P[s] = { x, y } end
			for s = -1, 1, 2 do
				local x, y, p = P[s][1], P[s][2], P[-s] local a, b = X - x, Y - y local l = sqrt(a * a + b * b) local k = G.kat(a, b)
				pier(w, x, y, floor(k / 22.5 + .5) % 8 == 6 and 5 or floor(k / 22.5 + .5) % 8, zap + .6, p[1] + (p[1] - X) * .17, p[2] + (p[2] - Y) * .17) stoi("a5greka", w, x, y, zap + .45, k / 10, zap)
				Be.pas(x, y, k, l, 1.6, zap, sila2(w, 24, 29), w, function() if s == 1 then G.dzwiek("g_p5klep", 1.3, .6) G.dzwiek("wielkie", .9, .8) G.wstrzas(8) sypnij(X, Y, 1.6, 20, CIEN, 9) if fa > 1 then Be.fala(X, Y, .8, 7, 9, sila2(w, 15, 19), w, { kolor = cF }) end end end, { kolor = cF, od = .6 })
			end
		end
		if w.t > .4 + n * co + .4 then okno2(w, 1.5) end
	end
	-- KORONA (od 66 %): spada dookoła kotka i się zaciska; trzeba przeturlać się przez jej brzeg
	function D.a5gkorona(w, dt, dx, dy, d, q, fa)
		local n = fa == 3 and 3 or 2 local v = fa == 3 and 3.6 or 3.1 local co = .65 + 4.7 / v + .5
		if not w.bum then w.bum, q.ile = 1, 0 H.krzyk("TRY IT ON!", "roll out before the crown shrinks", cZ) G.dzwiek("g_dzwon", 1, .7) end
		przodem(w, dt, dx, dy)
		if q.ile < n and w.t > .5 + q.ile * co then
			q.ile += 1 local X, Y = T2.naArenie(w, w.x + dx, w.y + dy, 13.5) stoi("a5gkorm", w, X, Y, .65 + 4.7 / v + .2) poc[#poc].r = v G.dzwiek("rzut", 1, .5) G.dzwiek("g_dzwon", .8, 1.2)
			Be.strefa(X, Y, 1.9, .65 + 4.7 / v, sila2(w, 28, 34), w, function(x, y) sypnij(x, y, 1.6, 26, SLO, 9) G.dzwiek("wielkie", .9, 1) G.dzwiek("g_dzwon", 1, .8) G.wstrzas(7) G.krag(x, y, 4, .35, cZ) end, cR)
			if fa == 3 then local a = G.kat(X - w.x, Y - w.y) za2(w, .8, function() pazur(w, a, (X - w.x) ^ 2 + (Y - w.y) ^ 2 > 56, .9, sila2(w, 20, 25)) end) end
		end
		if w.t > .5 + n * co + .3 then okno2(w, 1.7) end
	end
	-- DOKŁADKA (od 33 %): wciąga wszystko, co jest na arenie. Kto nie da się wciągnąć pod zęby, zobaczy, jak się krztusi
	function D.a5gwciaga(w, dt, dx, dy, d, q, fa)
		local kon = 5.4
		if not w.bum then w.bum, q.ile = 1, 0 G.dzwiek("g_wdech", 1.4, .5) G.dzwiek("g_smok", .8, .5) H.krzyk("SECOND HELPING!", "do not end up on the menu", cR) Be.ciag(w.x, w.y, 21, 3.6, kon - .3, w) Be.strefa(w.x, w.y, 6, kon, sila2(w, 34, 41), w, function(X, Y) G.dzwiek("g_aligator", 1.3, .5) G.dzwiek("wielkie", 1.2, .6) G.wstrzas(12) for i = 1, 3 do sypnij(X, Y, 3, 14, CIEN, 5 + i * 3) end end, cR) end
		przodem(w, dt, dx, dy)
		if q.ile < 11 and w.t > .7 + q.ile * .38 then
			q.ile += 1 local a = q.ile % 2 == 0 and G.kat(dx, dy) + los(-7, 7) or los(0, 360) local u, v = G.kier(a) local s = 10.5
			nowy("a5gsm" .. q.ile % 4, w, w.dx + u * 17.6, w.dy + v * 17.6, .3, { vx = -u * s, vy = -v * s, r = .95, dmg = sila2(w, 17, 21), dl = 14 / s, przez = true }) Be.pas(w.dx + u * 17.6, w.dy + v * 17.6, a + 180, 13, .8, .5, 0, w, nil, { kolor = cR }) if q.ile % 3 == 0 then G.dzwiek("g_wiatr", .9, .7) G.wstrzas(2) end
		end
		if floor(w.t / .12) ~= floor((w.t - dt) / .12) then local a = los(0, 360) local u, v = G.kier(a) sypnij(w.x + u * los(6, 15), w.y + v * los(6, 15), .5, 1, CIEN, 3) end
		if w.t > kon + .35 then stan2(w, "a5gkrztusi") cios(w, .025) G.dzwiek("g_piskK", 1, .5) H.krzyk("WRONG PIPE!", "he swallowed the bathtub", cT) end
	end
	function D.a5gkrztusi(w, dt, dx, dy, d, q) obrot(w, 45, 200 * dt) if floor(w.t / .45) ~= floor((w.t - dt) / .45) then G.dzwiek("g_p5kaszel", 1, .6) G.wstrzas(3) sypnij(w.x + 1.6, w.y - 1.6, .8, 8, PIANA, 6) end if w.t > 4.2 then G.dzwiek("g_pop", 1.2, .5) G.dzwiek("g_plusk", 1, .7) sypnij(w.x + 2, w.y - 2, 1.4, 22, PIANA, 9) wolny2(w, .5) end end
	-- z bliska: słońce w brzuchu daje mu po żołądku i wszystkim dookoła
	function D.a5gblask(w, dt, dx, dy, d, q) if not w.bum then w.bum = 1 G.dzwiek("g_brzuch", 1, .8) Be.strefa(w.x, w.y, 6.5, 1.15, sila2(w, 22, 27), w, function(X, Y) G.dzwiek("g_p5laser", .9, .6) G.dzwiek("wielkie", .9, .9) G.wstrzas(7) for i = 1, 3 do sypnij(X, Y, 3.4, 12, SLO, 5 + i * 3) end G.krag(X, Y, 6.9, .4, cZ) end, cZ, "ogien") end obrot(w, 45, 200 * dt) if w.t > 1.8 then wolny2(w, .4) end end
	function D.a5gprzest2(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, w.pod, w.z, q.nr, q.sp, q.ile = true, true, 0, 1, 0, 0 T2.sprzataj(w, nil, true) Be.ciag(w.x, w.y, 14, -11, .8, w) end
		obrot(w, 45, 200 * dt) if q.ile < 5 and w.t > .2 + q.ile * .32 then q.ile += 1 G.dzwiek("g_lew", 1.1, .5 + q.ile * .05) G.dzwiek("wielkie", .8, .6) G.wstrzas(4 + q.ile * 1.6) G.krag(w.x, w.y, 4 + q.ile * 3, .5, q.ile % 2 == 0 and cZ or cF) sypnij(w.x, w.y, 4, 18, q.ile % 2 == 0 and SLO or CIEN, 11) end
		if w.t > 2 then w.pod = nil wolny2(w, .25) end
	end
	local POPIS = { { "a5gzac", "a5ghik", "a5gklask" }, { "a5gkorona", "a5gzac", "a5gklask", "a5ghik" }, { "a5gwciaga", "a5gzac", "a5gkorona", "a5gklask", "a5ghik" } }
	RU.a5grim2 = T2.petla(D, POPIS, "a5gpazP", function(w, dt, dx, dy, d)
		przodem(w, dt, dx, dy) w.stan = "stoi" local x, y = T2.naArenie(w, w.x + dx, w.y + dy, 3.6) local a, b = x - w.x, y - w.y if a * a + b * b > .3 and d > 5 then idz(w, a, b, 2.4, dt) end
	end)
	B.zostaw = zostaw
end
function B.czysc() SC, ZAC, KOR = nil, nil, nil end

-- ---------- pociski ----------
local function strona(a) return floor(a / 22.5 + .5) % 16 end
-- łapa z pierścienia: najpierw tylko pazurki, potem nagle cała
local function wysun(p) local o = p.t - (p.vy or .8) return strona((p.vx or 0) * 10) * 3 + (o < -.05 and 0 or o < .02 and 1 or o < .26 and 2 or o < .36 and 1 or 0) end
local function pierK(p) local o = p.dl - p.t return floor((p.vx or 2) + .5) % 16 * 9 + (p.t < .08 and 0 or p.t < .16 and 1 or p.t < .26 and 2 or o < .08 and 8 or o < .16 and 7 or 3 + floor(p.t * 9) % 4) end
local function kreci(v, n) return function(p) return floor(p.t * v) % n end end
local FR = {
	a5gport = pierK, a5gportz = pierK, a5grek = wysun, a5greka = wysun, a5gkij = kreci(16, 8), a5gpudl = kreci(10, 2), a5gpud = function(p) return p.t < .78 and floor(p.t * 14) % 2 or p.t < 1.2 and 2 or p.t < 1.62 and floor(p.t * 14) % 2 or 2 end,
	a5gpie = function(p) return strona((p.vx or 0) * 10) * 3 + (p.t < .05 and 1 or p.t < .2 and 2 or p.t < .3 and 1 or 0) end, a5gkro = function(p) local e = p.t / p.dl return floor(p.vx or 0) * 4 + (e < .5 and 1 or e < .85 and 2 or 3) end, a5gkros = function(p) return floor(p.vx or 0) * 4 + 3 end,
	a5gtort = kreci(12, 8), a5gwan = kreci(8, 4), a5gprz = function(p) return 8 + floor(p.t * 8) % 4 end, a5gslo = kreci(12, 4), a5gpsb = function(p) return strona(G_.kat(p.vx, p.vy)) * 4 + floor(p.t * 14) % 4 end, a5gpss = function(p) return floor(p.t * 7) % 4 end, a5gpsi = function(p) return floor(p.vx or 0) * 2 + (p.t < .16 and 1 or 0) end,
}
for i = 0, 3 do FR["a5gsm" .. i] = kreci(13, 8) end
local P = M.POC
P.a5gpudl, P.a5gkros = P.a5gpud, P.a5gkro P.a5gpsb = function(f) return M.pies(f // 4 * 22.5, "idzie", f % 4, .9) end P.a5gpss = function(f) return M.pies(45, "siedzi", f, .76) end -- w FETCH pies jest mniejszy, bo kotek musi stać tuż przy nim i być widoczny
 P.a5gpsi = function(f) return M.psia(f // 2, f % 2) end
for _, k in { "a5gwaz", "a5gzwoj", "a5gcien1", "a5gcien2", "a5gcien3", "a5gluk", "a5gzacm", "a5gkorm" } do P[k] = P.a5gnic end -- same znaczniki: rysuje je walka
local bolP, bol, bolK = 0, 0, 0
function B.krok(dt)
	ZAC, KOR = nil, nil bolP, bol, bolK = max(0, bolP - dt), max(0, bol - dt), max(0, bolK - dt)
	if SC then SC.zyje -= dt if SC.zyje < 0 then SC = nil end end
	local zyw = kot.hp > 0 and not kot.scena
	for _, p in Be_.poc do
		local f = FR[p.typ] if f then p.fr = f end
		if p.typ == "a5gport" or p.typ == "a5gportz" then
			-- każdy gracz przenosi tylko swojego kotka
			if zyw and bolP <= 0 and p.X0 and p.t > .3 and p.dl - p.t > .2 and (p.x - kot.x) ^ 2 + (p.y - kot.y) ^ 2 < 1.7 then
				bolP = 1.4 for i = 1, 14 do G_.kostka(kot.x, kot.y, .5 + i * .1, MAG[i % 4 + 1], 6) end kot.x, kot.y = G_.wolne(p.X, p.Y) kot.niet = max(kot.niet or 0, .35) G_.dzwiek("g_portal", 1, 1.5) G_.krag(kot.x, kot.y, 1.6, .3, cO) for i = 1, 14 do G_.kostka(kot.x, kot.y, .5 + i * .1, MAG[i % 4 + 1], 6) end
			end
		elseif p.typ == "a5gzacm" then
			ZAC = p local w = p.kto
			local k, wN, _, zo = impuls(p, p.t) local k0, n0 = impuls(p, p.t - dt)
			if k and zo < .4 and p.a5k ~= k then p.a5k = k G_.dzwiek("g_p5znak", .9, wN and .7 or 1.4) end
			if k0 and k0 ~= k and w and w.hp > 0 then
				G_.dzwiek(n0 and "g_upior" or "g_p5laser", 1, n0 and .6 or 1.2) G_.dzwiek("wielkie", .7, n0 and .7 or 1.2) G_.wstrzas(5) p.a5b = { n0, .22 }
				local X, Y = kot.x - w.dx, kot.y - w.dy
				if zyw and kot.niet <= 0 and X * X + Y * Y < RAR * RAR and noc(p, p.t, (X + Y) * .7071, (X - Y) * .7071) == n0 then G_.boli(N_.sila(w, 25, 31), 0, 0, 0, w, n0 and "mroz" or "ogien") for i = 1, 14 do G_.kostka(kot.x, kot.y, .4 + i * .08, n0 and CIEN[i % 4 + 1] or SLO[i % 3 + 1], 7) end end
			end
			if p.a5b then p.a5b[2] -= dt if p.a5b[2] <= 0 then p.a5b = nil end end
		elseif p.typ == "a5gkorm" then
			KOR = p local w, r = p.kto, promKor(p) local d = sqrt((kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2)
			if zyw and w and p.t > .65 and p.dl - p.t > .2 and bolK <= 0 and kot.niet <= 0 and abs(d - r) < .5 then bolK = .8 G_.boli(N_.sila(w, 19, 24), 0, 0, 0, w, "ogien") G_.dzwiek("g_syk", .8, 1.2) end
		end
	end
end

-- ---------- podłoga ----------
-- płaska plama w kształcie wielokąta: pkt = { w bok, do przodu } od (x, y) w stronę rot; co = ile z trzech wierszy zapełnia
local function plama(ekran, x, y, rot, pkt, k, co, sk)
	local u, v = G_.kier(rot) local XY, y0, y1 = {}, 1e9, -1e9 sk = sk or 1
	for i, p in pkt do local a, b = p[1] * sk, p[2] * sk local X, Y = ekran(x + u * b - v * a, y + v * b + u * a) X, Y = X - O.cx, Y - O.cy XY[i] = { X, Y } y0, y1 = min(y0, Y), max(y1, Y) end
	for r = max(0, floor(y0)), min(O.FH - 1, floor(y1)) do
		if co == 3 or (r + floor(O.cy)) % 3 < co then
			local l, s = {}, r + .5
			for i = 1, #XY do local a, b = XY[i], XY[i % #XY + 1] if (a[2] <= s) ~= (b[2] <= s) then table.insert(l, a[1] + (s - a[2]) / (b[2] - a[2]) * (b[1] - a[1])) end end
			table.sort(l) for i = 1, #l - 1, 2 do local a, b = floor(l[i] + .5), floor(l[i + 1] + .5) if b > a then O.pkt(a, r, b - a, 1, k) end end
		end
	end
end
-- cienie z łapek (przód do góry)
local PTAK = { { 0, 3.4 }, { .9, 2.6 }, { 1, 1.4 }, { 3.4, 3.8 }, { 7, 5.8 }, { 11.4, 5.6 }, { 13.4, 3.4 }, { 11, 3.2 }, { 11.4, 1.4 }, { 8.6, 1.6 }, { 8.2, -.6 }, { 5.6, .2 }, { 4.6, -1.8 }, { 1.6, -.6 }, { 1.4, -3.4 }, { 0, -2.8 }, { -1.4, -3.4 }, { -1.6, -.6 }, { -4.6, -1.8 }, { -5.6, .2 }, { -8.2, -.6 }, { -8.6, 1.6 }, { -11.4, 1.4 }, { -11, 3.2 }, { -13.4, 3.4 }, { -11.4, 5.6 }, { -7, 5.8 }, { -3.4, 3.8 }, { -1, 1.4 }, { -.9, 2.6 } }
local function szczeka(s, o) -- s = strona, o = rozwarcie 1..0
	local l = {} for _, p in { { 0, .6 }, { 2.2 + o * 1.4, 2 }, { 3 + o * 2.2, 4.6 }, { 2.6 + o * 5, 14.6 }, { 1.4 + o * 4.6, 15.2 }, { .6 + o * 4.2, 13.4 }, { 1.6 + o * 3.6, 12.4 }, { .5 + o * 3.4, 11 }, { 1.5 + o * 2.9, 10 }, { .4 + o * 2.6, 8.6 }, { 1.4 + o * 2, 7.6 }, { .3 + o * 1.8, 6.2 }, { 1.2 + o * 1.2, 5.2 }, { 0, 3.4 } } do table.insert(l, { p[1] * s, p[2] }) end return l
end
local PYSK = { { 0, -3.2 }, { 2, -3 }, { 3, -1.4 }, { 3, .6 }, { 4.6, .2 }, { 4.8, 2.6 }, { 3.2, 3.6 }, { 1.4, 3 }, { 1.2, 3.8 }, { 0, 4.2 }, { -1.2, 3.8 }, { -1.4, 3 }, { -3.2, 3.6 }, { -4.8, 2.6 }, { -4.6, .2 }, { -3, .6 }, { -3, -1.4 }, { -2, -3 } }
-- cień Cerbera: jeden tułów, trzy głowy
local TRZY = { { -1.2, 0 }, { -1.6, 2.4 }, { -2.8, 3 }, { -4.2, 2.6 }, { -5.2, 3.4 }, { -4.8, 4.6 }, { -5.2, 5.8 }, { -4.2, 5.2 }, { -3.2, 5.6 }, { -2.8, 6.6 }, { -2.2, 5 }, { -1.4, 4.6 }, { -1.5, 6.2 }, { -2, 7 }, { -1.3, 8.8 }, { -.8, 7.8 }, { .8, 7.8 }, { 1.3, 8.8 }, { 2, 7 }, { 1.5, 6.2 }, { 1.4, 4.6 }, { 2.2, 5 }, { 2.8, 6.6 }, { 3.2, 5.6 }, { 4.2, 5.2 }, { 5.2, 5.8 }, { 4.8, 4.6 }, { 5.2, 3.4 }, { 4.2, 2.6 }, { 2.8, 3 }, { 1.6, 2.4 }, { 1.2, 0 } }

-- ---------- dzień i noc na posadzce ----------
-- cztery gotowe obrazy całej areny: 1 noc, 2 noc, która zaraz ugryzie, 3 dzień, 4 dzień, który zaraz ugryzie. Co klatkę tylko wybieramy z nich odcinki wierszy.
local TW, TH = ceil(RAR * 21.21) * 2, ceil(RAR * 12.73) * 2
local TEK = {}
local function tekstura(n)
	if TEK[n] then return TEK[n] end
	local b = buffer.create(TW * TH * 4)
	local k0, k1, k2 = cC, O.c(CJ), O.c(CB) if n == 2 then k0, k1, k2 = O.c(TU), O.c(PAL.a5tuc), cT elseif n == 3 then k0, k1, k2 = O.c(KJ), O.c(PAL.a5zlj), O.c(PAL.krem) elseif n == 4 then k0, k1, k2 = O.c(KO), O.c(PAL.a5rubj), O.c(PAL.a5rub) end
	for y = 0, TH - 1 do
		local v = (y + .5 - TH / 2) / 12.73
		for x = 0, TW - 1 do
			local u, k = (x + .5 - TW / 2) / 21.21, k0
			if n < 3 then
				local e = sin(u * .9 + sin(v * .7) * 1.4) + sin(v * 1.1 - u * .35) if e > 1.15 then k = k1 elseif e > .85 and (x + y) % 2 == 0 then k = k1 end
				if n == 2 and (x + y * 2) % 14 < 3 then k = k2 end
			else
				local a, r = math.atan2(v, u) / pi * 12, sqrt(u * u + v * v) local s = floor(a + 24) % 2 if s == 1 then k = k1 end
				if r > 6 and r < 6.3 or r > 12 and r < 12.3 then k = k2 end if n == 4 and (x - y * 2) % 14 < 3 then k = k2 end
			end
			buffer.writeu32(b, (y * TW + x) * 4, k)
		end
	end
	if n < 3 then -- gwiazdy
		local g = Random.new(7) local function pk(x, y, k) if x >= 0 and y >= 0 and x < TW and y < TH then buffer.writeu32(b, (y * TW + x) * 4, k) end end
		for i = 1, 260 do local x, y = g:NextInteger(2, TW - 3), g:NextInteger(2, TH - 3) local k = i % 3 == 0 and cT or i % 3 == 1 and O.c(PAP) or cZ pk(x, y, k) pk(x + 1, y, k) if i % 5 == 0 then for d = -2, 2 do pk(x + d, y, k) pk(x, y + d, k) end end end
	end
	TEK[n] = { col = b, w = TW, h = TH, odc = {} } return TEK[n]
end
local function zacmienie(ekran, p)
	local w = p.kto if not w then return end local t = p.t
	local R_ = RAR * gl(min(t / .7, (p.dl - t) / .5)) if R_ < .5 then return end
	local X, Y = ekran(w.dx, w.dy) X, Y = floor(X - O.cx - TW / 2), floor(Y - O.cy - TH / 2)
	local _, wN, f = impuls(p, t) local Rg = wN ~= nil and R_ * max(0, f) ^ 1.3 or 0
	-- granice: prosta albo koła
	local k, a = p.vy, (p.vx * 10 + t * WZ[p.vy][1]) * pi / 180 local kola = {}
	if k == 2 then kola = { { cos(a) * 7.4, sin(a) * 7.4, 118 } } elseif k == 3 then for i = 0, 2 do table.insert(kola, { cos(a + i * 2.0944) * 9.6, sin(a + i * 2.0944) * 9.6, 21 }) end end
	local L, n, brz = { {}, {}, {}, {} }, { 0, 0, 0, 0 }, {}
	for r = max(0, -Y), min(TH - 1, O.FH - 1 - Y) do
		local v = (r + .5 - TH / 2) / 12.73 local q = R_ * R_ - v * v
		if q > 0 then
			local U = sqrt(q) local c = { -U, U }
			local function dod(u) if u > -U and u < U then table.insert(c, u) end end
			if Rg * Rg > v * v then local e = sqrt(Rg * Rg - v * v) dod(-e) dod(e) end
			if k == 1 then if abs(cos(a)) > .01 then dod(-v * sin(a) / cos(a)) end else for _, o in kola do local e = o[3] - (v - o[2]) ^ 2 if e > 0 then e = sqrt(e) dod(o[1] - e) dod(o[1] + e) end end end
			table.sort(c) local pop
			for i = 1, #c - 1 do
				local a0, b0 = floor(c[i] * 21.21 + TW / 2 + .5), floor(c[i + 1] * 21.21 + TW / 2 + .5)
				if b0 > a0 then
					local m = (c[i] + c[i + 1]) / 2 local no = noc(p, t, m, v) local gro = no == wN and m * m + v * v < Rg * Rg local j = (no and 1 or 3) + (gro and 1 or 0)
					local l, z = L[j], n[j] l[z + 1], l[z + 2], l[z + 3] = r, max(0, a0), min(TW, b0) n[j] = z + 3
					if pop ~= nil and pop ~= no then table.insert(brz, { a0 + X, r + Y }) end pop = no
				end
			end
		end
	end
	for j = 1, 4 do if n[j] > 0 then local s = tekstura(j) s.odc = L[j] O.plat(s, X, Y) end end
	-- złota granica i błysk uderzenia
	for _, o in brz do O.pkt(o[1] - 2, o[2], 4, 1, cZ) end
	if p.a5b and p.a5b[2] > .1 then for r = max(0, Y), min(O.FH - 1, Y + TH - 1), 2 do local v = (r - Y + .5 - TH / 2) / 12.73 local q = R_ * R_ - v * v if q > 0 then local U = sqrt(q) for i = 0, 23 do local u = -U + (i + .5) / 24 * 2 * U if noc(p, t, u, v) == p.a5b[1] then O.pkt(floor(X + TW / 2 + u * 21.21 - U / 24 * 21.21), r, ceil(U / 12 * 21.21), 1, p.a5b[1] and cT or O.c(PAP)) end end end end end
	local X0, Y0 = ekran(w.dx, w.dy) O.krag(X0, Y0, R_, 0, cZ)
end
B.tekstura = tekstura
-- smuga pazurów w kształcie półksiężyca
local function sierp(ekran, p)
	local a0, e = p.vx * 10, p.t / .24 local ro = p.vy > .5 and 11 or 5.3
	for i = -1, 1 do local l = {} for j = 0, 10 do local b = math.rad(-58 + j * 11.6) table.insert(l, { sin(b) * (ro + i * 1.9 + 1), cos(b) * (ro + i * 1.9 + 1) }) end for j = 10, 0, -1 do local b = math.rad(-58 + j * 11.6) local g = (1 - e) * 1.5 * cos(b * 1.5) table.insert(l, { sin(b) * (ro + i * 1.9 + 1 - g), cos(b) * (ro + i * 1.9 + 1 - g) }) end plama(ekran, p.x, p.y, a0, l, i == 0 and cZ or cF, 3) end
end
function B.podloga(ekran)
	local w1, w2 = H.szukaj(G_, "a5grim"), H.szukaj(G_, "a5grim2") local w = w1 or w2 if not w or (w.dx - kot.x) ^ 2 + (w.dy - kot.y) ^ 2 > 1300 then return end
	local pon = false
	-- po zjedzeniu słońca wszystko poza areną tonie w mroku
	if (w2 and w2.hp > 0 and not w2.umar) or SC and SC.noc then local X, Y = ekran(w.dx, w.dy) O.noc(X, Y, 18.6 + (SC and SC.noc or 0), 0, cC) end
	if ZAC then zacmienie(ekran, ZAC) pon = true end
	for _, p in Be_.poc do
		if p.typ == "a5gcien1" then local e = min(1, p.t / .25) plama(ekran, p.x, p.y, p.vx * 10, PTAK, cC, p.t > 1.12 and 3 or 2, e) pon = true
		elseif p.typ == "a5gcien2" then local o = p.t < 1.05 and 1 or max(0, 1 - (p.t - 1.05) / .55) local e = min(1, p.t / .25) for s = -1, 1, 2 do plama(ekran, p.x, p.y, p.vx * 10, szczeka(s, o), cC, 2, e) end pon = true
		elseif p.typ == "a5gcien3" then plama(ekran, p.x, p.y, p.vx * 10, PYSK, cC, 2, min(1, p.t / .9) * .86) pon = true
		elseif p.typ == "a5gluk" then sierp(ekran, p) end
	end
	if pon then for _, s in Be_.strefy do local X, Y = ekran(s.x, s.y) if s.ks == "st" then O.luk(X, Y, s.rot, s.luk, s.od, min(s.ro, 21), s.t / s.dl, s.kolor or cR) elseif s.ks == "pas" then O.tor(X, Y, s.rot, s.od, s.ro, s.sz, s.t / s.dl, s.kolor or cR) else O.krag(X, Y, s.ro, s.t / s.dl, s.kolor or cR) end end end
	-- tarcza z kołnierza: z przodu nie przejdzie
	if w1 and w1.tar then local X, Y = ekran(w1.x, w1.y) O.luk(X, Y, 45, 62, 2.3, 2.9, 1, cO) end
	-- smycz
	if w1 and w1.stan == "a5gap2" and w1.hp > 0 then for _, p in Be_.poc do if p.typ == "a5gpss" then local X, Y = ekran(p.x, p.y) local A, D = ekran(w1.x, w1.y) -- złota nić: tusz, złoto i światło, które biegnie od maga do psa
		local x0, y0, x1, y1 = A - O.cx, D - O.cy - 14 - (w1.z or 0) * 16, X - O.cx, Y - O.cy - 24 local function pt(e) return { lin(x0, x1, e), lin(y0, y1, e) + sin(e * pi) * 7 } end
		local l = {} for i = 0, 8 do l[i + 1] = pt(i / 8) end O.lamana(l, O.c(PAP), 6) O.lamana(l, O.c(PAL.zloto), 3) local e = w1.t * 3 % 1 * .86 O.lamana({ pt(e), pt(e + .07), pt(e + .14) }, O.c(PAP), 3) end end end
	if SC then
		if SC.dziura and SC.dziura > 0 then local r = SC.dziura local X, Y = ekran(SC.px, SC.py) for i = 3, 1, -1 do local l = {} for j = 0, 15 do local a = j * pi / 8 local q = r * (.55 + i * .18) + (j % 2 == 0 and i == 3 and .25 or 0) table.insert(l, { cos(a) * q, sin(a) * q }) end plama(ekran, SC.px, SC.py, 45, l, i == 3 and O.c(PAL.czer) or i == 2 and cZ or cC, 3) end end
		if SC.trzy and SC.trzy > 0 then plama(ekran, SC.px, SC.py, 225, TRZY, cC, 3, SC.trzy) local u, v = G_.kier(225) local s = SC.trzy if s > .7 then for _, q in { { 0, 6.6 }, { -3.9, 4 }, { 3.9, 4 } } do for i = -1, 1, 2 do local a, b = (q[1] + i * .5) * s, q[2] * s local X, Y = ekran(SC.px + u * b - v * a, SC.py + v * b + u * a) O.pkt(floor(X - O.cx) - 3, floor(Y - O.cy) - 2, 6, 3, O.c(PAL.czer)) end end end end
	end
end

-- ---------- rysowanie ----------
-- cień z silnika odsłania zwykłą posadzkę, więc w czasie zaćmienia duszki walki rzucają go tylko poza areną, czyli wcale
local function bezc(s) if not ZAC then return s end if not s.a5bz then local k = table.clone(s) k.sh = nil s.a5bz = k end return s.a5bz end
function B.poza(w, czas)
	local st, t = w.stan, w.t local w4 = function(v) return floor(czas * v) % 4 end
	if w.typ == "a5grim" then
		if st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" or st == "a5gprzest" then return "smieje", w4(8)
		elseif st == "idzie" then return "idzie", floor(czas * 5) % 4 * 2
		elseif st == "a5glaska" then return "laska", t < .62 and 0 or t < 1.2 and 1 or 2
		elseif st == "a5gport" then return t < .7 and "czaruje" or "siega", w4(t < .7 and 9 or 5)
		elseif st == "a5gkap" then local c = (t - .5) % 1.25 local kon = w.fazaB == 2 and 6.75 or 4.25 if t > kon then return "kap", 2 + floor(czas * 12) % 2 end return "kap", t > .5 and c < .3 and 1 or 0
		elseif st == "a5gcien" then local c = floor(max(0, t - .45) / 1.75) return "cien", c % 3
		elseif st == "a5gap1" then return "aport", t < .2 and 0 or 1 elseif st == "a5gap2" then return "lina", floor(czas * 12) % 2
		elseif st == "a5gokno" or st == "a5glezy" then return "oglusz", w4(6) elseif st == "a5gsio" then return t < .8 and "czaruje" or "smieje", w4(9) end
		return "stoi", w4(4)
	end
	if st == "scena" then return w.an or "stoi", w.fr or 0 elseif st == "ryczy" or st == "a5gprzest2" then return "ryk", floor(czas * 8) % 4
	elseif st == "a5gpazL" or st == "a5gpazP" then local c = ({ .86, .76, .68 })[w.fazaB or 1] return st == "a5gpazL" and "lapaL" or "lapaP", t < c - .06 and 0 or t < c + .16 and 1 or 2
	elseif st == "a5gpazO" then local c = ({ .96, .86, .78 })[w.fazaB or 1] return "obie", t < c - .06 and 0 or t < c + .2 and 1 or t < c + .46 and 0 or t < c + .74 and 1 or 2
	elseif st == "a5gzac" then return "czaruje", w4(5) elseif st == "a5ghik" then return "hik", t < .42 and 0 or t < .78 and 1 or 2
	elseif st == "a5gklask" then return "siega", w4(5) elseif st == "a5gkorona" then return "rzut", t < .5 and 0 or t < .9 and 1 or 2
	elseif st == "a5gwciaga" then return "wciaga", floor(czas * 10) % 2 elseif st == "a5gkrztusi" then return "krztusi", floor(czas * 7) % 2
	elseif st == "a5gblask" then return "puchnie", min(3, floor(t / .25)) elseif st == "a5gokno2" then return "okno", w4(5) end
	return "stoi", w4(4)
end
function B.rysuj(w, duszek, czas, r)
	local an, f = B.poza(w, czas)
	if w.typ == "a5grim" or w.stan == "scena" and w.mag then
		if w.stan == "a5gutkn" then f = floor(czas * 9) % 4 return duszek(`a5gtyl{r}{f}`, M.tyl, r * 22.5, f) elseif w.stan == "a5gwanna" then f = floor(czas * 6) % 4 return duszek(`a5gwann{f}`, M.wanna, f, true) end
		local bez = w.stan == "scena" and w.bezk or false
		return duszek(`a5grim{an}{r}{f}{bez and 1 or 0}`, M.grim, r * 22.5, an, f, bez)
	end
	-- jest wielki, więc wystarczą mu trzy strony: obrazki tej wielkości dużo ważą
	r = max(1, min(3, r > 9 and 1 or r)) local ok = 1 if ZAC then local k, wN = impuls(ZAC, ZAC.t) if wN then ok = 2 end end
	local k = w.stan == "scena" and w.ros or 1
	return bezc(duszek(`a5golb{an}{r}{f}{ok}{k}`, M.olbrzym, r * 22.5, an, f, ok, k))
end
-- złota smycz między psem a punktem (bx, by, bz): klucz, miejsce i obrazek nici
local function smycz(x, y, z, rot, an, f, bx, by, bz, luz, cz) local a, b, c = Ps.obroza(rot, an, f, 5, M.PSK) return Ps.smyczk(bx, by, bz, x + a, y + b, z + c, luz, cz * 8) end
-- w walce nikt jej nie trzyma: leży przy psie i świeci
local function luzem(x, y, f, cz, rot, an) return Ps.luznak(x, y, rot or 45, an or "siedzi", f, 5, M.PSK, cz * 6) end
local function lezy(dodaj, duszek, x, y, f, cz) local function po(k, a, b, c, fn, ...) dodaj(duszek(k, fn, ...), { x = a, y = b }, c) end po(luzem(x, y, f, cz)) end
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	if SC then for _, q in SC.l do dodaj(duszek(q[1], q[2], table.unpack(q[3])), { x = q[4], y = q[5] }, q[6] or 0) end return end
	local w1, w2 = H.szukaj(G_, "a5grim"), H.szukaj(G_, "a5grim2") local w = w1 or w2 if not w or w.hp <= 0 or w.umar then return end
	local X, Y = w.dx + PSA[1], w.dy + PSA[2] local f = floor(czas * 5) % 4
	-- pies pilnuje swojego miejsca; w drugim etapie siedzi pod kapeluszem, który na niego spadł
	if w2 then dodaj(bezc(duszek("a5gkpi" .. f, M.kappies, f, true)), { x = X, y = Y }, 0) lezy(dodaj, duszek, X, Y, f, czas) else local jest = false for _, p in Be_.poc do if p.typ == "a5gpsb" or p.typ == "a5gpss" then jest = true end end if jest then X = nil end local wes = w1.stan == "a5gutkn" or w1.stan == "a5gwanna" if X then dodaj(duszek(`a5gpi{wes}{f}`, M.pies, 45, wes and "wyje" or "siedzi", f), { x = X, y = Y }, wes and abs(sin(czas * 9)) * .3 or 0) lezy(dodaj, duszek, X, Y, f, czas) end end
	for _, p in Be_.poc do
		if p.typ == "a5gwaz" and p.kto then
			-- pełznie dopiero wtedy, gdy zaczyna bić; wcześniej z ziemi wystaje sam pysk
			local zap = p.dl - .72 local e = p.t < zap and .1 or p.t < zap + .4 and .1 + (p.t - zap) / .4 * .9 or p.t < zap + .5 and 1 or max(.05, 1 - (p.t - zap - .5) / .2) local n = floor(e * 17)
			for i = 0, n do local a, b = tor(p.x, p.y, p.vx * 10, p.vy, i / 17) local c, d = tor(p.x, p.y, p.vx * 10, p.vy, i / 17 + .02) local s = strona(G_.kat(c - a, d - b)) if i == n then local o = p.t > zap and 1 or 0 dodaj(duszek(`a5gpsi{s * 2 + o}`, M.psia, s, o), { x = a, y = b }, .15) else dodaj(duszek(`a5gseg{s}{i % 4 == 0}`, M.seg, s, i % 4 == 0), { x = a, y = b }, .1 + sin(i * 1.3 + czas * 9) * .06) end end
		elseif p.typ == "a5gzwoj" and p.kto then
			local w0 = p.kto local e = min(1, p.t / .55) local a0 = p.vx * 10 local r = p.t < ZW - .08 and 3.2 or max(1, 3.2 - (p.t - ZW + .08) * 14) if p.t > ZW + .25 then e = max(0, 1 - (p.t - ZW - .25) / .25) end
			local x0, y0 = w0.x, w0.y local u, v = G_.kier(a0) local xk, yk = p.x + u * r, p.y + v * r local l = sqrt((xk - x0) ^ 2 + (yk - y0) ^ 2) local n1 = floor(max(0, l - 1.4)) local n2 = floor(2 * pi * r / 1.05) local n = floor((n1 + n2) * e)
			for i = 0, n do local x, y, s if i < n1 then x, y = lin(x0, xk, (i + 1.4) / l), lin(y0, yk, (i + 1.4) / l) s = strona(G_.kat(xk - x0, yk - y0)) else local a = a0 + (i - n1) / n2 * 345 local c, d = G_.kier(a) x, y = p.x + c * r, p.y + d * r s = strona(a + 90) end if i == n then dodaj(duszek(`a5gpsi{s * 2 + 1}`, M.psia, s, 1), { x = x, y = y }, .15) else dodaj(duszek(`a5gseg{s}{i % 4 == 0}`, M.seg, s, i % 4 == 0), { x = x, y = y }, .1) end end
		elseif p.typ == "a5gkorm" then
			local r, z = promKor(p), p.t < .65 and 9 * (1 - (p.t / .65) ^ 2) or 0 local n = max(6, floor(r * 3.2)) for i = 0, n - 1 do local a = i * 360 / n + p.t * 70 local u, v = G_.kier(a) local s = strona(a) % 8 dodaj(duszek(`a5gkol{s}{i % 2}`, M.kolec, s, i % 2), { x = p.x + u * r, y = p.y + v * r }, z) end
		end
	end
end

-- ---------- scenki ----------
local function rekw(t0) SC = { zyje = .35, l = {}, t = t0 } return SC end
local function daj(k, f, a, x, y, z) table.insert(SC.l, { k, f, a, x, y, z }) end
local function piesek(an, f, x, y, z, rot) rot = rot or 45 daj(`a5gpi{an}{rot}{f}`, M.pies, { rot, an, f }, x, y, z) end
local function nic(...) local k, x, y, z, f = ... daj(k, f, { select(6, ...) }, x, y, z) end
local function obrecz(f, x, y, z, r, zl) r = r or 2 daj(`a5gpr{r}{f}{zl}`, M.port, { r, f, zl or false }, x, y, z) end
local function ob(t, a, b) return t < a + .1 and 0 or t < a + .2 and 1 or t < a + .3 and 2 or t > b - .1 and 8 or t > b - .2 and 7 or 3 + floor(t * 9) % 4 end
-- Stoi tyłem i podziwia świątynię, pies obok. Odwraca się, ogłasza życzenie i wchodzi w pierścień. Wychodzi z drugiego, ale bez kapelusza: rondo się nie zmieściło. Sięga po niego z powrotem.
B.SCENKI.a5grim = { dl = 8, im = 6.3, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.rot, w.fazaB, w.wol, w.stan, w.bezk = w.dx, w.dy, 0, 45, 1, nil, "scena", false rekw(t)
	local LX, LY, PX, PY = w.dx - 4, w.dy - 4, w.dx + 3.4, w.dy + 3.4
	local px, py = w.dx + PSA[1], w.dy + PSA[2] local DX, DY = w.dx + 8.4, w.dy + 4 local bieg = t > 6.4 and t < 7.7 local pr = bieg and strona(G.kat(px - DX, py - DY)) * 22.5 or 45 if t < 6.4 then px, py = DX, DY else local e = gl((t - 6.4) / 1.3) px, py = lin(DX, px, e), lin(DY, py, e) end
	local ps, pf = bieg and "idzie" or "siedzi", floor(t * (t > 6.4 and 10 or 5)) % 4 piesek(ps, pf, px, py, 0, pr)
	if t < 1.1 then w.rot, w.an, w.fr = 225, "stoi", floor(t * 4) % 4
	elseif t < 2.9 then w.rot = 45 + 180 * max(0, 1 - (t - 1.1) / .35) w.an, w.fr = "mowi", floor(t * 6) % 4 if N.raz("mow") then G.dzwiek("g_smiechM", .8, 1.2) end
	elseif t < 3.5 then w.an, w.fr = "czaruje", floor(t * 9) % 4 if N.raz("cz") then G.dzwiek("g_portal", 1, .8) N.pyl(LX, LY, 1.2, 16, MAG, 6) N.pyl(PX, PY, 1.2, 16, MAG, 6) end
	elseif t < 4.1 then local e = (t - 3.5) / .6 w.x, w.y = lin(w.dx, LX, e), lin(w.dy, LY, e) w.rot, w.an, w.fr = 315, "idzie", floor(t * 12) % 8
	elseif t < 4.5 then w.pod, w.x, w.y, w.z = true, PX, PY, -20 if N.raz("we") then G.dzwiek("g_portal", 1, 1.3) G.dzwiek("g_pop", .9, 1) N.pyl(LX, LY, 1, 18, ISK, 6) end
	elseif t < 6.2 then
		w.pod, w.bezk = nil, t < 5.85 local e = gl((t - 4.5) / .4) w.x, w.y = lin(PX, w.dx + 1.5, e), lin(PY, w.dy + 1.5, e) w.rot = 45 w.an, w.fr = "stoi", floor(t * 4) % 4
		if N.raz("wy") then G.dzwiek("g_portal", 1, 1.5) N.pyl(PX, PY, 1, 18, ISK, 6) end if t > 4.95 and t < 5.3 then w.an, w.fr = "mowi", 0 if N.raz("oj") then G.dzwiek("g_p5klep", .8, 1.5) end end
	end
	w.pod = t >= 4.1 and t < 4.5 or nil
	-- trzyma psa na złotej smyczy, a gdy idzie do pierścienia, puszcza ją na ziemię
	if t < 3.5 then local a, b, c = M.lapa(strona(w.rot) * 22.5, w.an, w.fr) nic(smycz(px, py, 0, pr, ps, pf, w.x + a, w.y + b, c, .9, t)) else nic(luzem(px, py, pf, t, pr, ps)) end
	if t > 3 and t < 6 then obrecz(ob(t, 3, 6), LX - .8, LY - .8, 0, 2, true) obrecz(ob(t, 3, 6), PX + .8, PY + .8, 0, 2) end
	-- kapelusz zostaje przed pierścieniem, aż wyciągnie się po niego łapa
	if t > 4.1 and t < 5.85 then local e = t < 5.5 and 0 or (t - 5.5) / .35 daj("a5gkapz", M.kappies, { 0, false }, LX + 1 - 1.4 * e, LY - .6 - .2 * e, t < 4.4 and max(0, 2 - (t - 4.1) * 7) or e * 1.2) end
	if t > 5.3 and t < 5.85 then w.an, w.fr = "siega", 0 w.x, w.y = PX - .9, PY - .5 daj("a5gsig", M.ramie, { 45, 0 }, LX - .3, LY - .9, 0) if N.raz("si") then G.dzwiek("g_portal", .7, 1.6) end end
	if t >= 5.85 and N.raz("ka") then G.dzwiek("szmata", 1, 1.2) G.dzwiek("g_pop", .8, 1.2) N.pyl(w.x, w.y, 1, 14, ISK, 6, 5) end
	if t >= 6.2 then local e = gl((t - 6.2) / .4) w.x, w.y = lin(w.dx + 1.5, w.dx, e), lin(w.dy + 1.5, w.dy, e) w.an, w.fr = "smieje", floor(t * 8) % 4 if N.raz("ha") then G.dzwiek("g_smiechM", 1.4, .8) G.wstrzas(6) G.krag(w.x, w.y, 5, .5, cF) end end
end }
-- Przegrywa i robi to, czego nie zrobiłby nikt rozsądny: otwiera pierścień nad głową, wyjmuje przez niego słońce i zjada je w całości.
local W3 = { 2.2, 1.5, .9 }
B.PRZEM.a5grim = { dl = 9.4, zm = 6, im = 7.6, pod = "he did not even chew", f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.rot, w.z, w.stan, w.bezk, w.tar = w.sx, w.sy, 45, 0, "scena", true, nil rekw(t)
	local X, Y = w.dx + PSA[1], w.dy + PSA[2]
	-- kapelusz spada prosto na psa
	if t < .9 then local e = t / .9 daj("a5gkapl" .. floor(t * 12) % 8, M.kaplec, { floor(t * 12) % 8 }, lin(w.x, X, e), lin(w.y, Y, e), 5 * (1 - e) + sin(e * pi) * 3) piesek("siedzi", floor(t * 5) % 4, X, Y) else if N.raz("hop") then G.dzwiek("szmata", .9, .9) G.dzwiek("g_wilk", .7, 1.6) N.pyl(X, Y, .8, 10, MAG, 4) end local f = floor(t * 5) % 4 daj("a5gkpi" .. f, M.kappies, { f, true }, X, Y, 0) end
	nic(luzem(X, Y, floor(t * 5) % 4, t))
	if w.typ == "a5grim" then
		if t < 1.7 then w.an, w.fr = "kleczy", t < 1 and 0 or 1 if N.raz("kl") then G.dzwiek("przewrot", 1, .7) G.dzwiek("rozpad", .7, 1) N.pyl(w.x, w.y, 1.4, 20, MAG, 6) end
		elseif t < 3.4 then w.an, w.fr = "czaruje", floor(t * 9) % 4 if N.raz("ot") then G.dzwiek("g_portal", 1.2, .5) G.dzwiek("g_smiechM", 1, .7) G.wstrzas(5) end
		elseif t < 4.3 then w.an, w.fr = "lyka", t < 3.9 and 0 or 1 if N.raz("wd") then G.dzwiek("g_wdech", 1.3, .6) end
		elseif t < 5 then w.an, w.fr = "lyka", t < 4.7 and 2 or 3 if N.raz("ly") then G.dzwiek("g_p5klep", 1.2, .5) G.dzwiek("g_brzuch", 1, .8) G.wstrzas(9) end
		else w.an, w.fr = "swieci", floor(t * 10) % 4 w.x += sin(t * 60) * .08 w.z = (t - 5) * .8 if N.raz("sw" .. floor(t * 7)) then G.krag(w.x, w.y, 2 + (t - 5) * 5, .3, cZ) G.wstrzas(3 + (t - 5) * 6) N.pyl(w.x, w.y, 1.6, 8, SLO, 8, 2) G.dzwiek("g_brzuch", .8, .8 + (t - 5) * .6) end end
		if t > 1.8 and t < 4.3 then
			obrecz(ob(t, 1.8, 4.2), w.x - .4, w.y + .4, 9.4, 2, true)
			-- słońce spało i jeszcze nie wie, co się dzieje
			if t > 2.2 then local k, m = t < 3.6 and 1 or t < 4 and 2 or 3, t < 3 and 0 or 1 local z = t < 3 and lin(9.8, 8.6, gl((t - 2.2) / .8)) or t < 3.6 and 8.6 + sin(t * 30) * .1 or lin(8.6, 4.4, ((t - 3.6) / .7) ^ 2) local f = floor(t * 8) % 4 daj(`a5gsl{k}{m}{f}`, M.slonce, { f, W3[k], m }, w.x + .2, w.y - .2, z) if N.raz("sl") then G.dzwiek("g_p5blask", 1, .8) end if t > 3 and N.raz("oj") then G.dzwiek("g_piskK", .9, 1.2) end end
		end
		if t > 4.4 then SC.noc = max(0, 16 * (1 - (t - 4.4) / 1.2)) end
	else
		SC.noc = 0 w.fazaB = 1 w.ros = t < 6.25 and .45 or t < 6.5 and .7 or t < 6.75 and .88 or 1
		if N.raz("bum") then G.dzwiek("wielkie", 1.3, .6) G.dzwiek("g_smok", 1.2, .5) G.wstrzas(14) N.pyl(w.x, w.y, 3, 60, CIEN, 12, 3) N.pyl(w.x, w.y, 2, 40, SLO, 12, 4) for i = 1, 3 do G.krag(w.x, w.y, 4 + i * 4, .4 + i * .12, i == 2 and cZ or cF) end end
		if w.ros < 1 then w.an, w.fr = "puchnie", 0 if N.raz("ro" .. w.ros) then G.dzwiek("g_kroki", 1, .6 + w.ros * .3) G.wstrzas(8) end
		elseif t < 8.6 then w.an, w.fr = "ryk", floor(t * 8) % 4 if N.raz("ryk") then G.dzwiek("g_lew", 1.4, .45) G.dzwiek("g_smiechM", 1.2, .5) G.wstrzas(13) end if N.raz("r" .. floor(t * 5)) then G.krag(w.x, w.y, 6 + (t % 1) * 8, .45, cF) N.pyl(w.x, w.y, 4, 8, CIEN, 8, 1) end
		else w.an, w.fr = "stoi", floor(t * 4) % 4 end
	end
end }
-- Koniec. Słońce ma dość: wylatuje z wielkim beknięciem i wraca na niebo. Zostaje mały, mokry od potu kot, a kapelusz schodzi z psa. Pies wącha swojego pana, siada i patrzy na gracza. Jego cień ma trzy głowy. A potem ziemia się otwiera, jakby ktoś na niego czekał na dole.
B.SMIERC.a5grim2 = { dl = 11.6, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot, w.ros, w.mag = w.sx, w.sy, 0, nil, "scena", 45, 1, nil rekw(t)
	local X0, Y0 = w.dx + PSA[1], w.dy + PSA[2] -- stąd rusza pies
	local PX, PY = w.x + 10, w.y + 4.6 -- a tu siada, z prawej strony maga
	SC.px, SC.py = PX, PY
	if t < 1.5 then w.an, w.fr = "puchnie", min(3, floor(t / .4)) w.x += sin(t * 70) * .1 SC.noc = 0 if N.raz("p" .. floor(t * 6)) then G.dzwiek("g_brzuch", 1, .6 + t * .4) G.wstrzas(3 + t * 4) N.pyl(w.x, w.y, 3, 7, SLO, 7, 3) end
	elseif t < 2.7 then w.an, w.fr = "bek", floor(t * 9) % 2 SC.noc = (t - 1.5) * 14 if N.raz("bek") then G.dzwiek("g_lew", 1.5, .4) G.dzwiek("g_brzuch", 1.4, .4) G.dzwiek("g_p5blask", 1, .8) G.wstrzas(16) H.krzyk("BUUUUURP!", "and the sun is back", cZ) for i = 1, 4 do G.krag(w.x, w.y, 4 + i * 4, .4 + i * .1, cZ) end N.pyl(w.x, w.y, 3, 60, SLO, 13, 5) end
	else
		if t < 3 then w.an, w.fr, w.ros = "bek", 0, t < 2.8 and .7 or t < 2.9 and .45 or .3 if N.raz("ma") then G.dzwiek("g_pop", 1.2, .5) N.pyl(w.x, w.y, 3, 50, CIEN, 10, 3) end
		else
			w.ros = nil w.mag = true w.bezk = true
			if t < 3.5 then local e = (t - 3) / .5 w.z = 6 * (1 - e * e) w.an, w.fr = "pada", 0 else w.an, w.fr, w.rot = "pada", 1 + floor(t * 3) % 2, 315 if N.raz("bec") then G.dzwiek("przewrot", 1.2, .7) G.dzwiek("uderzenie", 1, .7) G.wstrzas(8) N.pyl(w.x, w.y, 1.6, 26, MAG, 7) end end
		end
	end
	if t > 1.5 and t < 4.6 then local e = (t - 1.5) / 3.1 local f = floor(t * 9) % 4 local k = t < 1.7 and 3 or t < 1.95 and 2 or 1 daj(`a5gsl{k}2{f}`, M.slonce, { f, W3[k], 2 }, w.sx - e * 2, w.sy + e * 2, 5 + e * 3 + e * e * 26) end
	-- pies: spod kapelusza, do pana, siada
	local ps, pf, px, py, pz, pr = "siedzi", floor(t * 5) % 4, X0, Y0, 0, 45
	if t < 3.9 then local f = floor(t * 5) % 4 daj("a5gkpi" .. f, M.kappies, { f, true }, X0, Y0, 0) nic(luzem(X0, Y0, f, t))
	else
		if t < 5.4 then local e = (t - 3.9) / 1.5 px, py = lin(X0, PX, e), lin(Y0, PY, e) ps, pf = "idzie", floor(t * 11) % 4 pr = floor(G.kat(PX - X0, PY - Y0) / 22.5 + .5) % 16 * 22.5 if N.raz("tup" .. floor(t * 4)) then G.dzwiek("g_nozki", .4, 1.2) end
		else px, py = PX, PY if t < 6.2 then pr, ps, pf = 315, "stoi", floor(t * 8) % 4 if N.raz("wa") then G.dzwiek("g_p5kaszel", .4, 1.7) end elseif t < 7 then ps, pf = "warczy", floor(t * 14) % 4 px += sin(t * 46) * .12 elseif t > 9 and t < 9.8 then ps = "wyje" end end
		if t < 10.8 then
			if t > 9.8 then local e = (t - 9.8) / 1 pz = -5.4 * e * e end piesek(ps, pf, px, py, pz, pr)
		end
		-- złota smycz wlecze się za psem, sama owija się magowi na łapie, napina i pęka: teraz nikt go już nie trzyma
		local a, b, c = M.lapa(strona(w.rot) * 22.5, w.an, w.fr) a, b, c = w.x + a, w.y + b, c + w.z
		if t < 7 then
			local l = sqrt((PX - X0) ^ 2 + (PY - Y0) ^ 2) + .01 local e = gl((t - 5.4) / .5) nic(smycz(px, py, pz, pr, ps, pf, lin(px - (PX - X0) / l * 4, a, e), lin(py - (PY - Y0) / l * 4, b, e), lin(.1, c, e), t > 6.2 and .05 or .6, t))
			if t > 6.2 and N.raz("na" .. floor(t * 8)) then G.dzwiek("g_grzechot", .5, 1.2 + (t - 6.2) * .6) G.wstrzas(1 + (t - 6.2) * 4) N.pyl(lin(a, PX, .5), lin(b, PY, .5), 1.2, 4, ZLOTO, 4, 2) end
		else
			if N.raz("pek") then G.dzwiek("g_trzask", 1.3, 1.5) G.dzwiek("g_p5blask", .9, 1.5) G.wstrzas(10) G.krag(lin(a, PX, .5), lin(b, PY, .5), 3.4, .4, cZ) for i = 0, 8 do N.pyl(lin(a, PX, i / 8), lin(b, PY, i / 8), 1.3, 6, ZLOTO, 5, 3) end end
			if t < 7.7 then local e = (t - 7) / .7 local f = floor(t * 14) % 4 local z = sin(min(1, e * 1.2) * pi * .8) * 1.6 daj("a5gstr" .. f, Ps.strzep, { f }, a + e * .8, b + e * .4, max(0, c + z - e)) daj("a5gstr" .. (f + 2) % 4, Ps.strzep, { (f + 2) % 4 }, PX - 1 - e, PY - .6 - e * .6, max(0, 2.2 + z - e * 2)) end
		end
		daj("a5gkapz", M.kappies, { 0, false }, X0 + .9, Y0 - .9, 0)
	end
	-- cień rośnie, przybywa mu głów
	if t > 7 and t < 9.9 then SC.trzy = t < 9.7 and gl((t - 7.1) / 1.4) * 1.75 * (1 + sin(t * 9) * .02) or 0 if N.raz("cie") then G.dzwiek("g_upior", 1, .5) end if t > 7.9 and N.raz("trz") then G.dzwiek("g_wilk", 1.2, .45) G.wstrzas(5) end end
	if t > 9 then SC.dziura = 4 * (t < 11 and gl((t - 9) / .6) or max(0, 1 - (t - 11) / .4)) if N.raz("dz") then G.dzwiek("grzeb", 1, .5) G.dzwiek("g_kruk", .6, .5) G.dzwiek("wielkie", .9, .5) G.wstrzas(8) end if t < 11 and N.raz("is" .. floor(t * 8)) then N.pyl(PX, PY, 1.6, 5, { PAL.czer, KO, C }, 6) G.wstrzas(2) end if t > 11.2 and N.raz("zam") then G.dzwiek("g_kamien", 1, .6) G.wstrzas(5) N.pyl(PX, PY, 1.2, 16, CIEN, 6) end end
end }

-- obrazki liczone zawczasu
function B.zadania(d, l)
	for r = 0, 15 do for f = 0, 3 do d(`a5grimstoi{r}{f}0`, M.grim, r * 22.5, "stoi", f, false) end for f = 0, 6, 2 do d(`a5grimidzie{r}{f}0`, M.grim, r * 22.5, "idzie", f, false) end for f = 0, 2 do d(`a5grimlaska{r}{f}0`, M.grim, r * 22.5, "laska", f, false) end end
	for r = 1, 3 do for f = 0, 3 do d(`a5golbstoi{r}{f}11`, M.olbrzym, r * 22.5, "stoi", f, 1, 1) end for f = 0, 2 do for _, k in { "lapaL", "lapaP", "obie", "hik" } do d(`a5golb{k}{r}{f}11`, M.olbrzym, r * 22.5, k, f, 1, 1) end end for f = 0, 3 do for ok = 1, 2 do d(`a5golbczaruje{r}{f}{ok}1`, M.olbrzym, r * 22.5, "czaruje", f, ok, 1) end end end
	for s = 0, 15 do d(`a5gseg{s}false`, M.seg, s, false) d(`a5gseg{s}true`, M.seg, s, true) for o = 0, 1 do d(`a5gpsi{s * 2 + o}`, M.psia, s, o) end end
	for i = 1, 4 do table.insert(l, function() tekstura(i) end) end
end
return B
