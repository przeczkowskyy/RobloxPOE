--!native
--!optimize 2
-- CHESTER THE MIMIC: boss poziomu GRIMHOLD CELLARS. Skrzynia z zębami i w białych rękawiczkach. Wygląd jest w Sre5p1m.luau.
-- Zwykły atak: kłapnięcie, a zaraz potem wieko odlatuje na sprężynie i wraca tą samą drogą.
-- Pomysł: PRZEBRANIA. Znika w dymie i udaje rzecz z areny; każde przebranie bije po swojemu. Beczka skacze i chlapie sokiem, zbroja rąbie halabardą, tron wywala język-dywan, a łup leży z tabliczką i czeka, aż ktoś go podniesie (obok leżą prawdziwe smakołyki).
-- Kto porządnie uderzy go, gdy udaje, ten go zdemaskuje: długa chwila na bicie.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre5n)
local M = require(script.Parent.Sre5p1m)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZL = PAL.papier, PAL.s5zlo
local DYM, MON, DRE, SOK, MET = { PAP, PAL.s5kap, PAL.s5swi }, { PAL.s5zlo, PAL.s5zloj, PAL.s5zloc }, { PAL.s5dre, PAL.s5drej, PAL.s5zlo }, { PAL.s5ogj, PAL.s5zloj, PAP }, { PAL.s5zelj, PAL.s5zel, PAP }

B.T = {
	s5chest = { n = "CHESTER THE MIMIC", boss = true, hp = 258000, bije = 2.75, exp = 540, zl = { 780, 1040 }, r = 1.9, wys = 4.6, pas = 6.6, prog = 40, hoj = 6, od = 36, go = 60, re = 0, glos = { "drewno", 1, .6 }, odr = 0, panc = 30, zyw = 10, dud = true, kol = { PAL.s5dre, PAL.s5drej, PAL.s5zlo, PAP } },
	s5klucz = { n = "RUNAWAY KEY", hp = 190, exp = 8, zl = { 2, 5 }, r = .8, wys = 2.8, pas = 3.6, prog = 6, hoj = 0, od = 60, go = 90, re = 0, glos = { "rzmetal", .5, 1.8 }, odr = .4, lata = true, kol = { PAL.s5zlo, PAL.s5zloj, PAP } },
}
B.STANY = { "s5klap", "s5przeb", "s5ubecz", "s5uzbro", "s5utron", "s5ulup", "s5beczka", "s5zbroja", "s5tron", "s5lup", "s5monety", "s5zamek", "s5szybko", "s5przest" }
-- zwykły atak: chwile kłapnięcia, celowania, wystrzału i powrotu wieka
local KL = { cykl = 2.15, klap = .72, cel = .95, st = 1.42, wraca = 1.85, dal = 13 }
-- jak daleko jest wieko (0, gdy siedzi na miejscu)
local function wieko(t) t = t % KL.cykl if t < KL.st or t > KL.cykl - .08 then return 0 end if t < KL.st + .16 then return (t - KL.st) / .16 end if t < KL.wraca then return 1 end return max(0, 1 - (t - KL.wraca) / .2) end
local FORMA = { s5ubecz = "beczka", s5uzbro = "zbroja", s5utron = "tron", s5beczka = "beczka", s5zbroja = "zbroja", s5tron = "tron" }
local LIZ = 1.95 -- jedno liźnięcie tronu
local function udaje(w, czas) return w.t < .9 and 0 or floor(czas * 5) % 3 end
M.WYG.s5chest.st = {
	s5klap = function(w) local t = w.t % KL.cykl if t < KL.klap - .3 then return "stoi", 0 elseif t < KL.klap then return "gryz", 0 elseif t < KL.cel then return "gryz", 1 elseif t < KL.st then return "bezw", 0 elseif wieko(t) > 0 then return "bezw", 1 end return "gryz", 2 end,
	s5przeb = { "krzyk", 4, tempo = 12 }, s5monety = function(w, czas) if w.t < 1.1 then return "polyka", floor(czas * 9) % 3 end local t = (w.t - 1.1) % .46 return "pluje", t < .12 and 0 or t < .3 and 1 or 2 end,
	s5zamek = { "zamk", 4, tempo = 11 }, s5szybko = { "krzyk", 4, tempo = 12 }, s5przest = { "krzyk", 4, tempo = 9 }, ryczy = { "krzyk", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 5 },
}
function B.rysuj(w, duszek, czas, r)
	local st = w.stan local fo = FORMA[st] or w.stan == "scena" and w.forma
	if st == "s5ulup" or st == "s5lup" then local f = st == "s5lup" and 2 or w.t < 1.2 and 0 or floor(czas * 4) % 2 return duszek("bes5lup1" .. f, M.POC.s5lup1, f) end
	if not fo then return H.rysuj(M.WYG[w.typ], w, duszek, czas, r) end
	local an, f = "udaje", udaje(w, czas)
	if st == "s5beczka" then local t = w.t % .95 an, f = "skok", t < .3 and 0 or t < .82 and 1 or 2 elseif st == "s5zbroja" then local t = w.t % 1.15 if t < .74 then an, f = "zamach", t < .3 and 0 or 1 else an, f = "tnie", t < .84 and 0 or 1 end elseif st == "s5tron" then local t = w.t % LIZ an, f = "liz", t < .8 and 0 or t < 1.3 and 1 or 2 end
	r = floor((r + 1) / 2) % 8 * 2
	return duszek(`{w.typ}{fo}{an}{r}/{f}`, M.PRZEB[fo].f, r * 22.5, an, f)
end
function B.zadania(l, duszek)
	for fo, q in M.PRZEB do for an, n in q.n do for r = 0, 14, 2 do for f = 0, n - 1 do table.insert(l, function() duszek(`s5chest{fo}{an}{r}/{f}`, q.f, r * 22.5, an, f) end) end end end end
	for r = 0, 15 do for f = 0, 2 do table.insert(l, function() duszek(`s5dywan{r}/{f}`, M.dywan, r * 22.5, f) end) end if r % 2 == 0 then for f = 0, 1 do table.insert(l, function() duszek(`s5wieko{r}/{f}`, M.wiekoL, r * 22.5, f) end) end end end
	for f = 0, 1 do table.insert(l, function() duszek("s5sprez" .. f, M.sprez, f) end) end
end

-- tabliczki nad łupem: prawdziwe mówią prawdę, fałszywa zawsze się czymś zdradzi
local PRAWDA = { s5lup2 = { "SILVER SARDINE", 4 }, s5lup3 = { "SPARE CROWN", 5 } }
local KLAMIE = { "NOT A TRAP", "FREE STUFF", "TOTALLY A SWORD", "DO NOT BITE BACK" }
local G_, kot_, sypnij_, poc_
local function boss() return H.szukaj(G_, "s5chest") end
local function lupy(f) if not poc_ then return end for _, p in poc_ do if PRAWDA[p.typ] then f(p) end end end
local function tab(ekran, x, y, z, t, jak, czas)
	local X, Y = ekran(x, y)
	O.slup(X, Y - 2, 12, 90 + floor(sin(czas * 3) * 6), O.c(PAL.s5zloj), O.c(jak == 5 and PAL.s5zlo or PAL.s5fioj), czas)
	local sz = O.wymLup(t, jak) O.tabLup(t, jak, X - O.cx - sz // 2, Y - O.cy - z, czas, false)
end
function B.podloga(ekran)
	local czas = os.clock() local w = boss()
	lupy(function(p) if p.t > .3 then tab(ekran, p.x, p.y, 74, PRAWDA[p.typ][1], PRAWDA[p.typ][2], czas) end end)
	if w and w.stan == "s5ulup" and w.t > .3 then tab(ekran, w.x, w.y, 84, KLAMIE[floor(abs(w.x * 7 + w.y * 3)) % 4 + 1], 5, czas) end
	if w and w.stan == "scena" and w.napis then tab(ekran, w.x, w.y, 92, w.napis, 5, czas) end
end
-- smakołyki podnosi ten, kto do nich dobiegnie
function B.krok(dt)
	if not kot_ then return end
	lupy(function(p) if not p.wziety and p.t > .4 and (p.x - kot_.x) ^ 2 + (p.y - kot_.y) ^ 2 < 1.9 then p.wziety = true p.t = max(p.t, p.dl - .02) if kot_.hp > 0 then kot_.hp = min(kot_.mhp, kot_.hp + kot_.mhp * .06) end G_.dzwiek("zloto", .8, 1.3) sypnij_(p.x, p.y, 1, 16, SOK, 6) end end)
end
function B.duszki(dodaj, duszek, czas)
	local w = boss() if not w or w.hp <= 0 and not w.kona then return end
	if w.stan == "s5klap" then
		local e = wieko(w.t) if e <= 0 then return end
		local x, y = G_.kier(w.rot) local d = 1 + e * KL.dal local r = floor(floor(w.rot / 22.5 + .5) % 16 / 2 + .5) % 8 * 2
		for i = 1, floor(d / .8) do dodaj(duszek("s5sprez" .. i % 2, M.sprez, i % 2), { x = w.x + x * i * .8, y = w.y + y * i * .8 }, 1.5 + sin(i * 1.3 + czas * 30) * .12) end
		dodaj(duszek(`s5wieko{r}/{e < 1 and 0 or 1}`, M.wiekoL, r * 22.5, e < 1 and 0 or 1), { x = w.x + x * d, y = w.y + y * d }, 1.5)
	elseif w.stan == "s5tron" or w.stan == "scena" and w.liz then
		local t = w.stan == "scena" and w.liz or w.t % LIZ if t < .8 then return end
		local e = t < .95 and (t - .8) / .15 or t < 1.3 and 1 or max(0, 1 - (t - 1.3) / .3) if e <= 0 then return end
		local x, y = G_.kier(w.rot) local r = floor(w.rot / 22.5 + .5) % 16 + 0 local n = max(1, floor(e * 12))
		for i = 0, n do local f = i == n and 2 or i % 2 dodaj(duszek(`s5dywan{r}/{f}`, M.dywan, r * 22.5, f), { x = w.x + x * (2 + i * 1.3), y = w.y + y * (2 + i * 1.3) }, .04 + (t > 1.3 and abs(sin(i * 1.4 + t * 22)) * .3 or 0)) end
	end
end

function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	G_, kot_, sypnij_, poc_ = G, kot, N.sypnij, poc
	local obrot, gonKota, los, sypnij = N.obrot, N.gonKota, N.los, N.sypnij
	local cZL, cPA, cOJ, cRO = O.c(ZL), O.c(PAP), O.c(PAL.s5ogj), O.c(PAL.s5roz)
	local S, Bo = {}, nil
	local function kulka(p) return floor(p.t * 12) % 4 end
	local function moneta(w, a, v, dl, dmg) table.insert(poc, { typ = "s5moneta", x = w.x + cos(a) * 1.8, y = w.y + sin(a) * 1.8, z = 1.5, vx = cos(a) * v, vy = sin(a) * v, t = 0, dl = dl, r = .65, dmg = dmg, kto = w, fr = kulka }) end
	local function dym(x, y, k) sypnij(x, y, 1.8 * (k or 1), 26, DYM, 7) G.dzwiek("pyk", 1, .6) end

	-- 1. zwykły atak: kłap, a potem wieko na sprężynie: tam i z powrotem
	function S.s5klap(w, dt, dx, dy, d, q, fa)
		local n = fa == 1 and 1 or 2 local i = floor(w.t / KL.cykl) local t = w.t - i * KL.cykl
		if i >= n then Bo.wolny(w) return end
		if t < .26 then obrot(w, G.cel(w, dx, dy), 460 * dt) if t < .2 and d > 4 then gonKota(w, dx, dy, 11, dt) end
		elseif Bo.raz(w, "k" .. i) then Be.stozek(w.x, w.y, w.rot, 56, 5.4, KL.klap - .26, Bo.sila(w, 26, 32), w, function() G.dzwiek("drewno", 1.2, .6) G.dzwiek("uderzenie", .9, 1.1) G.wstrzas(6) end, { od = .6 }) G.dzwiek("g_drzewo", .7, 1.3) end
		if t > KL.klap + .06 and t < KL.cel then obrot(w, G.cel(w, dx + G.zx(w, .3), dy + G.zy(w, .3)), 620 * dt) end
		if t >= KL.cel and Bo.raz(w, "c" .. i) then
			G.dzwiek("g_zebatka", .9, 1.3) local rot = w.rot
			Be.pas(w.x, w.y, rot, KL.dal + 1.6, 1.25, KL.st - KL.cel, Bo.sila(w, 24, 30), w, function(X, Y) G.dzwiek("rzut", 1.1, .8) G.dzwiek("rzmetal", .8, 1.6) G.wstrzas(4) local x, y = G.kier(rot) sypnij(X + x * KL.dal, Y + y * KL.dal, 1.2, 10, DRE, 6) end, { od = 1 })
		end
		if t >= KL.st + .06 and Bo.raz(w, "w" .. i) then Be.pas(w.x, w.y, w.rot, KL.dal + 1, 1.25, KL.wraca + .08 - t, Bo.sila(w, 16, 20), w, function() G.dzwiek("drewno", 1, 1.2) end, { od = 1 }) end
	end

	-- 2. przebrania: dym, nowe miejsce, udawanie, atak. Porządne uderzenie w trakcie udawania demaskuje
	local KOLEJ = { "s5ubecz", "s5uzbro", "s5utron", "s5ulup" }
	local ATAK = { s5ubecz = "s5beczka", s5uzbro = "s5zbroja", s5utron = "s5tron" }
	local function gdzie(w, r) local x, y = kot.x, kot.y for _ = 1, 12 do local a = los(0, 6.28) local X, Y = Bo.wArenie(w, kot.x + cos(a) * r, kot.y + sin(a) * r, 13) if (X - kot.x) ^ 2 + (Y - kot.y) ^ 2 > (r - 2) ^ 2 then return X, Y end x, y = X, Y end return x, y end
	function S.s5przeb(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("g_smiechM", .9, 1.3) if (q.zn or 0) < 2 then q.zn = (q.zn or 0) + 1 H.napis("WHICH ONE BITES?", ZL) end end
		if w.t > ((q.szyb or 0) > 0 and .3 or .55) then
			q.fo = (q.fo or 0) % 4 + 1 if (q.szyb or 0) > 0 and q.fo == 4 then q.fo = 1 end
			dym(w.x, w.y, 1.2) local s = KOLEJ[q.fo]
			if s == "s5ulup" then -- trzy rzeczy dookoła kotka: jedna gryzie
				local a0 = los(0, 6.28) for i = 0, 2 do local X, Y = Bo.wArenie(w, kot.x + cos(a0 + i * 2.09) * 6, kot.y + sin(a0 + i * 2.09) * 6, 15) dym(X, Y, .6) if i == 0 then w.x, w.y = X, Y else table.insert(poc, { typ = "s5lup" .. i + 1, x = X, y = Y, z = 0, t = 0, dl = 7, stoi = true, kto = w, fr = function(p) return floor(p.t * 3) % 2 end }) end end
			else w.x, w.y = gdzie(w, 8) dym(w.x, w.y, 1.2) end
			Bo.stan(w, s) q.hp0 = w.hp w.rot = G.kat(kot.x - w.x, kot.y - w.y) w.rot = floor(w.rot / 45 + .5) * 45
		end
	end
	local function zdemaskowany(w, q)
		if q.hp0 and q.hp0 - w.hp > w.mhp * .016 then
			q.hp0, q.szyb = nil, 0 dym(w.x, w.y, 1.2) G.dzwiek("g_piskK", 1.1, 1.1) G.wstrzas(6) H.napis("BUSTED!", ZL)
			for i = 0, 11 do table.insert(poc, { typ = "s5moneta", wy = true, x = w.x, y = w.y, z = 2, vx = cos(i * .52) * 6, vy = sin(i * .52) * 6, t = 0, dl = .7, r = .01, dmg = 0, kto = w, fr = kulka }) end
			for i = #poc, 1, -1 do if poc[i].typ == "s5lup2" or poc[i].typ == "s5lup3" then poc[i].dl = min(poc[i].dl, poc[i].t + 3) end end
			Bo.okno(w, 3.3) return true
		end
		return false
	end
	for s, atak in ATAK do S[s] = function(w, dt, dx, dy, d, q, fa)
		if zdemaskowany(w, q) then return end
		if w.t > ((q.szyb or 0) > 0 and .85 or ({ 2.1, 1.85, 1.6 })[fa]) then q.hp0 = nil G.dzwiek("drewno", .9, 1.4) Bo.stan(w, atak) end
	end end
	local function poAtaku(w, q) if (q.szyb or 0) > 1 then q.szyb -= 1 Bo.stan(w, "s5przeb") else q.szyb = 0 dym(w.x, w.y) Bo.wolny(w) end end
	-- beczka: trzy susy na kotka, przy każdym sok leci na boki i robi się ślisko
	function S.s5beczka(w, dt, dx, dy, d, q, fa)
		local n = (q.szyb or 0) > 0 and 2 or 3 local i = floor(w.t / .95) local t = w.t - i * .95
		if i >= n then w.z = 0 poAtaku(w, q) return end
		local e = q.d
		if Bo.raz(w, "s" .. i) then e.X0, e.Y0 = w.x, w.y e.X, e.Y = Bo.wArenie(w, kot.x + G.zx(w, .5), kot.y + G.zy(w, .5), 17) w.rot = G.kat(e.X - w.x + .01, e.Y - w.y)
			Be.strefa(e.X, e.Y, 2.8, .82, Bo.sila(w, 25, 31), w, function(X, Y) G.dzwiek("uderzenie", 1, .7) G.dzwiek("g_plusk", 1, .9) G.wstrzas(6) sypnij(X, Y, 2, 22, SOK, 8) Be.kaluza(X, Y, 2.3, 3.4, { dmg = 0, ef = "lep", kolor = cOJ })
				for k = 0, 7 do local a = k * pi / 4 + i * .4 table.insert(poc, { typ = "s5sok", x = X + cos(a) * 2, y = Y + sin(a) * 2, z = 1, vx = cos(a) * 9, vy = sin(a) * 9, t = 0, dl = .85, r = .7, dmg = Bo.sila(w, 14, 18), kto = w, fr = function(p) return floor(p.t * 10) % 2 end }) end end) end
		if t > .3 then local u = min(1, (t - .3) / .52) w.x, w.y, w.z = e.X0 + (e.X - e.X0) * u, e.Y0 + (e.Y - e.Y0) * u, 13 * u * (1 - u) if u >= 1 then w.z = 0 end end
	end
	-- zbroja: jedno cięcie, potem dwa naraz, potem trzy
	local CIECIA = { { 0 }, { -26, 26 }, { -52, 0, 52 } }
	function S.s5zbroja(w, dt, dx, dy, d, q, fa)
		local n = (q.szyb or 0) > 0 and 2 or 3 local i = floor(w.t / 1.15) local t = w.t - i * 1.15
		if i >= n then poAtaku(w, q) return end
		if t < .2 then obrot(w, G.cel(w, dx + G.zx(w, .4), dy + G.zy(w, .4)), 700 * dt)
		elseif Bo.raz(w, "c" .. i) then G.dzwiek("rzmetal", .8, .8) for k, b in CIECIA[(q.szyb or 0) > 0 and i + 2 or i + 1] do Be.pas(w.x, w.y, w.rot + b, 17, 1.35, .56, Bo.sila(w, 27, 33), w, k == 1 and function(X, Y) G.dzwiek("rzmiecz", 1.2, .6) G.dzwiek("g_kamien", .8, 1) G.wstrzas(8) for _, c in CIECIA[i + 1] or { 0 } do local x, y = G.kier(w.rot + c) for r = 2, 16, 2 do sypnij(X + x * r, Y + y * r, .6, 3, MET, 6) end end end or nil, { od = 1 }) end end
	end
	-- tron: język-dywan rozwija się pod łapy, zwija się razem z kotkiem i kłap
	function S.s5tron(w, dt, dx, dy, d, q, fa)
		local n = (q.szyb or 0) > 0 and 1 or 2 local i = floor(w.t / LIZ) local t = w.t - i * LIZ
		if i >= n then poAtaku(w, q) return end
		if t < .2 then obrot(w, G.cel(w, dx + G.zx(w, .4), dy + G.zy(w, .4)), 700 * dt)
		elseif Bo.raz(w, "l" .. i) then G.dzwiek("g_slina", 1, .7) Be.pas(w.x, w.y, w.rot, 17.5, 1.5, .6, Bo.sila(w, 14, 18), w, function() G.dzwiek("szmata", 1.1, .7) G.wstrzas(3) end, { od = 1.6, kolor = cRO, ef = "smycz" }) end
		if t > 1.28 and Bo.raz(w, "z" .. i) then G.dzwiek("g_zaba", .9, .9) local x, y = G.kier(w.rot) Be.strefa(w.x + x * 1.6, w.y + y * 1.6, 3.9, .56, Bo.sila(w, 25, 31), w, function(X, Y) G.dzwiek("drewno", 1.2, .5) G.dzwiek("uderzenie", 1, .9) G.wstrzas(7) sypnij(X, Y, 1.6, 14, MON, 8) end) end
	end
	-- łup: kto podejdzie, tego kłapie; kto nie podejdzie, do tego przyskoczy sam
	function S.s5ulup(w, dt, dx, dy, d, q, fa)
		if zdemaskowany(w, q) then return end
		if w.t > .6 and (d < 2.7 or w.t > ({ 4.6, 4.2, 3.8 })[fa]) then q.hp0 = nil local bl = d < 2.7 Bo.stan(w, "s5lup") q.d.bl = bl end
	end
	function S.s5lup(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "k") then
			G.dzwiek("g_smiechM", 1, 1.5) q.d.X, q.d.Y = w.x, w.y if not q.d.bl then q.d.X, q.d.Y = Bo.wArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 17) end
			q.d.dl = q.d.bl and .42 or .72 Be.strefa(q.d.X, q.d.Y, 3.4, q.d.dl, Bo.sila(w, 30, 37), w, function(X, Y) G.dzwiek("drewno", 1.3, .5) G.dzwiek("uderzenie", 1, .8) G.wstrzas(8) sypnij(X, Y, 2, 22, MON, 9) for k = 0, 9 do moneta(w, k * .628, 9, .9, Bo.sila(w, 12, 15)) end end)
		end
		if not q.d.bl then Bo.skok(w, .1, .6, q.d.X, q.d.Y, 3.4) end
		if w.t > q.d.dl + .5 then w.z = 0 dym(w.x, w.y) Bo.wolny(w) end
	end

	-- 3. monety: zgarnia je do paszczy i pluje seriami, a na koniec toczy największą
	function S.s5monety(w, dt, dx, dy, d, q, fa)
		local n = ({ 4, 5, 6 })[fa] obrot(w, G.cel(w, dx, dy), (w.t < 1.1 and 400 or 150) * dt)
		if w.t < 1.1 then w.kro += dt if w.kro > .07 then w.kro -= .07 local a, r = los(0, 6.28), los(3, 6) table.insert(poc, { typ = "s5moneta", wy = true, x = w.x + cos(a) * r, y = w.y + sin(a) * r, z = .3, vx = -cos(a) * r * 2.6, vy = -sin(a) * r * 2.6, t = 0, dl = .36, r = .01, dmg = 0, kto = w, fr = function(p) p.z = .3 + p.t * 6 return kulka(p) end }) end if Bo.raz(w, "g") then G.dzwiek("g_wdech", 1, .8) end if Bo.raz(w, "z", .5) then G.dzwiek("zloto", 1, .8) end return end
		for i = 0, n - 1 do if Bo.raz(w, "p" .. i, 1.22 + i * .46) then
			local a = math.atan2(dy, dx) G.dzwiek("zloto", .8, 1.2 + i * .06) G.dzwiek("rzut", .8, 1.3)
			if fa == 3 and i % 2 == 1 then for k = 0, 15 do moneta(w, a + (k + .5) * pi / 8, 10, 1.7, Bo.sila(w, 14, 18)) end
			else local il = i % 2 == 0 and 7 or 8 for k = 0, il - 1 do moneta(w, a + (k - (il - 1) / 2) * .235, 12.5, 1.4, Bo.sila(w, 14, 18)) end end
		end end
		local tk = 1.22 + n * .46 + .2
		if w.t > tk and Bo.raz(w, "W") then q.d.a = math.atan2(dy + G.zy(w, .5), dx + G.zx(w, .5)) Be.pas(w.x, w.y, math.deg(q.d.a) + 90, 19, 1.5, .55, 0, w, nil, { od = 1.6 }) end
		if w.t > tk + .55 and Bo.raz(w, "T") then
			local a = q.d.a local bok = abs(sin(a - pi / 4)) > .7 and 0 or 8 G.dzwiek("g_turla", 1.1, 1.2) G.dzwiek("zloto", 1.2, .6) G.wstrzas(4)
			table.insert(poc, { typ = "s5monetaW", x = w.x + cos(a) * 2, y = w.y + sin(a) * 2, z = 0, vx = cos(a) * 17, vy = sin(a) * 17, t = 0, dl = 1.02, r = 1.5, przez = true, dmg = Bo.sila(w, 27, 33), kto = w, fr = function(p) return bok + floor(p.t * 16) % 8 end, po = function(X, Y) G.dzwiek("zloto", 1.2, .8) G.dzwiek("rozbicie", .7, 1.2) sypnij(X, Y, 1.4, 16, MON, 8) for k = 0, 7 do table.insert(poc, { typ = "s5moneta", x = X, y = Y, z = .8, vx = cos(k * pi / 4) * 9, vy = sin(k * pi / 4) * 9, t = 0, dl = .8, r = .65, dmg = Bo.sila(w, 12, 15), kto = w, fr = kulka }) end end })
		end
		if w.t > tk + 1.3 then Bo.wolny(w, .5) end
	end

	-- 4. od 66%: zatrzaskuje się na kłódkę, a klucz dostaje skrzydeł. Kto go zbije, otworzy skrzynię
	function S.s5zamek(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then
			w.pod = true G.dzwiek("rzmetal", 1.2, .6) G.dzwiek("g_zebatka", 1, .8) H.napis("GET THE KEY!", ZL) dym(w.x, w.y, .8)
			local a = math.atan2(-dy, -dx) + los(-.8, .8) local v = Bo.postaw(w, "s5klucz", Bo.wArenie(w, w.x + cos(a) * 5, w.y + sin(a) * 5, 14)) q.klucz = v
		end
		w.kro += dt local co = fa == 3 and 1.35 or 1.7
		if w.kro > co then w.kro -= co G.dzwiek("drewno", 1, .7) G.dzwiek("rzmetal", .7, .7) G.wstrzas(4) sypnij(w.x, w.y, 1.6, 12, DRE, 5) Be.fala(w.x, w.y, 1.6, 15, 8.6, Bo.sila(w, 18, 22), w, { kolor = cZL }) end
		if w.t > .6 and #Bo.sludzy(w, "s5klucz") == 0 and not q.d.kon then
			w.pod, q.d.kon = nil, true G.dzwiek("puszka", 1, 1.4) G.dzwiek("zloto", 1.2, .9) G.wstrzas(8) H.napis("UNLOCKED!", ZL) sypnij(w.x, w.y, 2, 26, MON, 9) Bo.sprzataj(w) Bo.okno(w, 4) return
		end
		if w.t > 9 then w.pod = nil for _, v in Bo.sludzy(w, "s5klucz") do Bo.usun(v) end G.dzwiek("g_miech", 1, .7) G.dzwiek("g_smiechM", .8, 1.2) Be.fala(w.x, w.y, 1.6, 17, 12, Bo.sila(w, 22, 27), w, { kolor = cZL }) Bo.wolny(w, .7) end
	end
	B.RU.s5klucz = function(w, dt, dx, dy, d, gon)
		w.t += dt local p = w.pan or w local k = w.dx + w.dy
		local a = math.atan2(-dy, -dx) + sin(w.t * 2.6 + k) * 1.1 local X, Y = w.x + cos(a) * 4, w.y + sin(a) * 4
		local ox, oy = X - p.dx, Y - p.dy if ox * ox + oy * oy > 210 then a = math.atan2(p.dy - w.y, p.dx - w.x) + (k % 2 < 1 and 1.15 or -1.15) end
		w.stan = "idzie" w.rot = G.kat(cos(a), sin(a)) local v = d < 5 and 7.4 or 3.6 G.rusz(w, cos(a) * v * dt, sin(a) * v * dt)
	end

	-- 5. od 33%: trzy przebrania raz za razem
	function S.s5szybko(w, dt, dx, dy, d, q, fa) if Bo.raz(w, "a") then H.napis("QUICK CHANGE!", PAL.s5roz) G.dzwiek("werbel", .8, 1.4) q.szyb = 3 end if w.t > .7 then Bo.stan(w, "s5przeb") end end

	Bo = H.boss(N, B.RU, "s5chest", {
		S = S, za = "s5klap", do_ = 4.4, v = 6.2, odp = { .75, .55, .4 },
		popis = { { "s5przeb", "s5monety" }, { "s5zamek", "s5przeb", "s5monety", "s5przeb" }, { "s5szybko", "s5monety", "s5zamek", "s5przeb" } },
		faza = function(w, fa, q) w.pod = nil q.szyb, q.hp0 = 0, nil if fa == 2 then H.napis("MINE. ALL MINE.", ZL) else H.napis("I CONTAIN MULTITUDES!", PAL.s5roz) end end,
	})
end

-- ---------- scenki ----------
-- Na środku skarbca stoi skrzynia i świeci. Mysz goniec podchodzi na palcach, a tabliczka zmienia zdanie
B.SCENKI.s5chest = { dl = 6, im = 4.4, f = function(w, t, N)
	local G = N.G w.rot, w.stan, w.z, w.fazaB, w.wol, w.napis, w.forma, w.liz = 45, "scena", 0, 1, nil, nil, nil, nil
	if N.raz("mysz") then table.insert(G.poc(), { wy = true, typ = "s5goniec", x = w.x + 5.6, y = w.y - 5.6, z = 0, vx = -2.75, vy = 2.75, t = 0, dl = 2.42, r = .01, dmg = 0, przez = true, fr = function(p) if p.t > 1.35 then p.vx, p.vy = 0, 0 return 16 + floor(p.t * 5) % 4 end return floor(p.t * 9) % 8 end }) end
	if t < 1.4 then w.an, w.fr = "skrzynia", 0 w.napis = "TREASURE CHEST" if N.raz("tup" .. floor(t / .22)) then G.dzwiek("g_mysz", .25, 1.8) end
	elseif t < 2 then w.an, w.fr = "skrzynia", t > 1.65 and 1 or 0 w.napis = t > 1.65 and "NOT A TRAP" or "TREASURE CHEST" if t > 1.65 and N.raz("oko") then G.dzwiek("g_drzewo", .6, 1.6) end
	elseif t < 2.4 then w.an, w.fr = "gryz", 0 if N.raz("ot") then G.dzwiek("g_drzewo", 1, .8) end
	elseif t < 3.3 then w.an, w.fr = "gryz", floor((t - 2.4) / .16) % 2 == 0 and 1 or 2 if N.raz("kl" .. floor((t - 2.4) / .32)) then G.dzwiek("drewno", 1.1, .6) G.wstrzas(5) end if N.raz("pi") then G.dzwiek("g_piskK", 1, 1.6) N.pyl(w.x + 1.4, w.y - 1.4, 1, 16, DYM, 6, 1) end
	elseif t < 3.9 then w.an, w.fr = "pluje", t < 3.45 and 0 or t < 3.7 and 1 or 2 if t > 3.45 and N.raz("bek") then G.dzwiek("g_zaba", 1.1, .5) table.insert(G.poc(), { wy = true, typ = "s5zguba", x = w.x + 1.4, y = w.y - 1.4, z = 3, vx = 3, vy = -3, t = 0, dl = 2.4, r = .01, dmg = 0, przez = true, fr = function(p) p.z = max(0, 3 + p.t * 5 - p.t * p.t * 9) if p.t > .95 then p.vx, p.vy = 0, 0 end return 4 end }) end
	elseif t < 4.6 then w.an, w.fr = "stoi", floor(t * 6) % 4 if N.raz("wst") then G.dzwiek("uderzenie", 1, .7) G.wstrzas(6) N.pyl(w.x, w.y, 2, 20, MON, 7) end
	else w.an, w.fr = "krzyk", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("wielkie", 1, .8) G.dzwiek("g_smiechM", 1.2, .9) G.wstrzas(9) G.krag(w.x, w.y, 6, .6) N.pyl(w.x, w.y, 3, 30, MON, 10, 2) end end
end }
-- Kaszle, aż odda wszystko, co kiedykolwiek połknął. Na końcu wychodzi mysz i zamyka za sobą wieko
B.SMIERC.s5chest = { dl = 6.6, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot, w.forma = w.sx, w.sy, 0, nil, "scena", 45, nil
	if t < 1 then w.an, w.fr = "kaszle", 0 if N.raz("bul" .. floor(t / .25)) then G.dzwiek("g_zaba", .8, .5 + t * .3) G.wstrzas(2 + t * 3) end
	elseif t < 3.6 then
		local i = floor((t - 1) / .4) local e = (t - 1) % .4 w.an, w.fr = "kaszle", e < .14 and 1 or e < .28 and 2 or 0
		if N.raz("kh" .. i) then local a = -pi / 4 + sin(i * 2.3) * 1.5 G.dzwiek("g_miech", 1, 1.2) G.dzwiek(i % 2 == 0 and "puszka" or "drewno", .8, 1.3) G.wstrzas(4) N.pyl(w.x + 1.4, w.y - 1.4, 1, 8, MON, 7, 2)
			table.insert(G.poc(), { wy = true, typ = "s5zguba", x = w.x + 1.2, y = w.y - 1.2, z = 3, vx = cos(a) * 5, vy = sin(a) * 5, t = 0, dl = 6, r = .01, dmg = 0, przez = true, fr = function(p) p.z = max(0, 3 + p.t * 6 - p.t * p.t * 11) if p.t > .86 then p.vx, p.vy = 0, 0 end return i % 5 end }) end
	elseif t < 4.2 then w.an, w.fr = "kaszle", t < 3.85 and 1 or 2
		if N.raz("mysz") then G.dzwiek("g_piskK", 1, 1.4) G.wstrzas(6) table.insert(G.poc(), { wy = true, typ = "s5goniec", x = w.x + 1, y = w.y - 1, z = 3, vx = 2.6, vy = -2.6, t = 0, dl = 3, r = .01, dmg = 0, przez = true, fr = function(p) p.z = max(0, 3 + p.t * 5 - p.t * p.t * 11) if p.t < .8 then return 20 elseif p.t < 1.25 then p.vx, p.vy = -2.4, 2.4 return floor(p.t * 10) % 8 elseif p.t < 1.9 then p.vx, p.vy = 0, 0 return 16 end p.vx, p.vy = 4, -4 return 8 + floor(p.t * 12) % 8 end }) end
	else w.an, w.fr = "skrzynia", t < 5.2 and 2 or 0
		if t > 5 and N.raz("trz") then G.dzwiek("drewno", 1.3, .6) G.dzwiek("rzmetal", .8, 1.2) G.wstrzas(7) N.pyl(w.x, w.y, 2, 20, DRE, 6) end
		if t > 6.2 and N.raz("koniec") then N.pyl(w.x, w.y, 2.4, 40, MON, 10, 2) G.dzwiek("zloto", 1.2, .8) end
	end
end }
B.M = M
return B
