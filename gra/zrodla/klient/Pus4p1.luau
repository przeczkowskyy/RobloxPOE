--!native
--!optimize 2
-- Kraina pustyni 4, poziom 1: GLASSBLOWER ROW, dzielnica szklarzy o zachodzie słońca. Nowy potwór: szklana armatka, która boi się własnych strzałów.
-- Boss MAESTRO GLASSPAW (szklarz-artysta) mieszka w Pus4p1b.luau, wygląd w Pus4p1d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local M, Bo, W = require(script.Parent.Pus4p1d), require(script.Parent.Pus4p1b), require(script.Parent.Pus4w)
local L = { POC = Bo.POC, T = {}, RU = {} }
local sin, cos, abs, max, min, floor, pi, sqrt = math.sin, math.cos, math.abs, math.max, math.min, math.floor, math.pi, math.sqrt
local INK, PAP, ZLO, MOJ = PAL.tusz, PAL.papier, PAL.zloto, PAL.p4mosj
local SZKLO, ZAR = { PAL.p4szk, PAL.p4szkj, PAP }, { PAL.czerj, PAL.p4zlb, PAP }
local g = Random.new()
L.N, L.MO = "GLASSBLOWER ROW", 4.5

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 35, N = 2 }
L.ODC = { PAL.roz, .34, 1.08 }
L.KRAJ = {
	-- arena to jedna wielka szyba: pierścienie w kratę, w środku gwiazda
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.atan2(q.dy, q.dx)
			local g = 4.6 + 2.6 * cos(a * 5 + .6)
			if r < g then return q.k == 1 and "p4mozj" or "p4moz", 1 end
			if r < 8.4 then return "p4szkc", 1 end
			if r < 9.6 then return "p4mozj", 1 end
			if r < 16 then return q.k == 1 and "p4mozc" or "p4szkc", 1 end
			if r < 17.2 then return "p4mozj", 1 end
			return q.k == 1 and "p4noc" or "p4nocc", 0
		end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "lampa", 13, 12 }, { "dzban", 8, 8 }, { "banki", 10, 10 }, { "iglice", 9, 9 }, { "piec", 4, 20 }, { "szyby", 5, 15 } },
	luz = { { "odlamki", 60, 2 }, { "zylka", 22, 4 }, { "kolo", 4, 12 } },
	arena = { tyl = { "hutaw" }, mur = { { "piec", 2 }, { "butla", 2 }, { "szyby", 3 }, { "banki", 3 }, { "lustro", 2 } }, krag = { { "plyta", 12.8, 10 } } },
	duza = { tyl = { "palac" }, mur = { { "butla", 2 }, { "sad", 3 }, { "lampa", 2 } }, luz = { { "odlamki", 6 } } },
	tematy = {
		{ tyl = { "hutaw" }, mur = { { "piec", 1 }, { "banki", 3 }, { "szyby", 2 } }, luz = { { "odlamki", 8 } } }, -- huta
		{ mur = { { "sad", 6 }, { "iglice", 2 } }, luz = { { "odlamki", 5 } } }, -- szklany sad
		{ mur = { { "witraz", 3 }, { "lustro", 2 }, { "stol", 1 } } }, -- pracownia witraży
		{ mur = { { "butla", 3 }, { "banki", 2 } }, luz = { { "odlamki", 6 } } }, -- butle ze statkami
		{ mur = { { "soczewka", 2 }, { "teleskop", 1 }, { "lustro", 1 }, { "klepsydra", 1 } } }, -- szlifiernia soczewek
		{ tyl = { "palac" }, mur = { { "fontanna", 1 }, { "dzban", 3 }, { "lampa", 1 } } }, -- podwórko
		{ mur = { { "stol", 2 }, { "stragan", 1 }, { "banki", 2 } }, luz = { { "odlamki", 8 } } }, -- sklep ze szkłem
	},
}

-- ---------- potwory ----------
L.T = {
	-- wal = za ile ciosów huk ją rozsypie; hp dobrane tak, żeby dało się ją dobić po dwóch strzałach
	p4armata = { n = "GLASS CANNON", hp = 200, exp = 86, zl = { 22, 35 }, r = 1, wys = 2.3, pas = 3.4, prog = 9, hoj = 1, od = 23, go = 38, re = .2, glos = { "g_p4brzdek", .7, .8 }, odr = .4, zyw = 15, kol = { PAL.p4szk, PAL.p4szkj, PAL.p4mos } },
}
for k, t in Bo.T do L.T[k] = t end
L.STANY = { "p4mierzy", "p4wali", "p4uciek" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.LOSUJ.gr = { r = 4, p = 3, a = 5, o = 3, s = 3, e = 2, f = 4, g = 2 }
L.KTO = {
	r = "p4piach p4piach p4armata", p = "p4dywan p4dywan", a = "p4armata p4piach p4piach", o = "p4klep p4armata p4piach", s = "p4skarab p4skarab",
	e = "p4lustro p4armata", f = "p4armata p4skarab p4dywan", g = "p4slon p4armata", N = "p4huta",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p4maestro", "every shard is a signed original", Bo.SCENKI, Bo.SMIERC
L.RADA = "Smack his burning lenses: they turn around and roast him. Trapped in a bubble? Keep swinging until it cracks."

local G_ = nil
function L.start(N)
	G_ = N.G
	Bo.start(N, L.RU) W.start(N)
	local G, Be, obrot, gonKota, sila, los, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.sila, N.los, N.sypnij, N.poc
	local cBL, cCZ = O.c(PAL.p4blask), O.c(PAL.czer)
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	-- armatka: celuje, zaciska oczy i strzela przez całą ulicę. Huk odrzuca ją i za każdym razem trochę bardziej pęka; po trzecim strzale boi się już wszystkiego
	function L.RU.p4armata(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p4mierzy" then
			if w.t < .62 then obrot(w, G.cel(w, dx + G.zx(w, .3), dy + G.zy(w, .3)), 230 * dt)
			elseif not w.bum then
				w.bum = true G.dzwiek("g_p4brzdek", .6, 1.5)
				Be.pas(w.x, w.y, w.rot, 14, 1, .52, sila(w, 21, 27), w, function(X, Y)
					local x, y = G.kier(w.rot) G.dzwiek("strzal", 1, .7) G.dzwiek("g_p4szklo", .5, 1.4) G.wstrzas(3)
					for i = 1, 6 do sypnij(X + x * i * 2.2, Y + y * i * 2.2, .7, 3, ZAR, 6) end
					table.insert(poc, { typ = "p4mstrzal", x = X + x * 1.6, y = Y + y * 1.6, z = .3, vx = x * 44, vy = y * 44, t = 0, dl = .28, r = 0, dmg = 0, kto = w, przez = true })
				end, { od = .8, kolor = cBL })
			end
			if w.t > 1.14 then stan(w, "p4wali") w.ox, w.oy = G.kier(w.rot) w.peka = min(3, (w.peka or 0) + 1) w.hp = max(w.mhp * .05, w.hp - w.mhp * .24) sypnij(w.x, w.y, .9, 10, SZKLO, 6) end
		elseif w.stan == "p4wali" then
			if w.t < .28 then G.rusz(w, -w.ox * 12 * dt, -w.oy * 12 * dt) end
			if w.t > .8 then stan(w, "stoi") w.odp = los(1.1, 1.9) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.3, .9)) - dt)
			if (w.peka or 0) >= 3 then -- cała popękana: ucieka przed wszystkim, co głośne
				w.rot = G.kat(-dx, -dy) if d < 9 then w.stan = "p4uciek" gonKota(w, -dx, -dy, 5, dt) else w.stan = "stoi" end
				return
			end
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 12 then stan(w, "p4mierzy") G.dzwiek("g_p4klik", .8, 1.2) return end
			if d < 5 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.2, dt) elseif d > 10 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else return true end
	end
	-- pęka w pierścień okruchów
	function L.zginal(w)
		if w.typ ~= "p4armata" or G.gosc and G.gosc() then return end
		Be.strefa(w.x, w.y, 2.5, .55, sila(w, 14, 18), nil, function(x, y) sypnij(x, y, 2, 16, SZKLO, 8) G.dzwiek("g_p4szklo", .8, 1.2) end, cBL)
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = st == "idzie" and 4 + floor(w.faza) % 8 or st == "p4mierzy" and 12 + min(3, floor(t / .29)) or st == "p4wali" and (t < .12 and 16 or t < .3 and 17 or 12) or st == "p4uciek" and 18 + floor(w.faza) % 2 or floor(czas * 7 + w.x) % 4
	local p = w.peka or min(3, floor((1 - w.hp / w.mhp) * 3.99))
	return duszek(`p4armata{r}/{f}/{p}`, M.armata, r * 22.5, f, p)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, a[1], a[2], a[3]) end) end
	for r = 0, 15 do for f = 0, 17 do d(`p4armata{r}/{f}/0`, M.armata, r * 22.5, f, 0) end end
	Bo.zadania(d)
end

-- ---------- haki poziomu ----------
function L.krok(dt) if G_ then Bo.krok(dt) end end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) W.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) W.pyl(dodaj, duszek, czas, "p4pyl", PAL.p4szkj, PAL.p4zlb) if G_ then Bo.duszki(dodaj, duszek, czas) end end

-- ---------- zadanie od kota ----------
-- szklane oko: toczy się i rozgląda
local function oko(f)
	local o = R.model(45, 1.5)
	local z = ({ 0, .6, 1, .6 })[f % 4 + 1]
	M.kula(o, 0, 0, 6 + z, 11, PAL.p4mur, PAP)
	local x = ({ -1.4, 0, 1.4, 0 })[f % 4 + 1]
	M.tarcza(o, x, -4.4, 6 + z, 7, 2.2, PAL.p4kop) M.tarcza(o, x * 1.3, -5, 6 + z, 5, 2.2, PAL.p4kopj) M.tarcza(o, x * 1.5, -5.4, 6 + z, 3.2, 2.2, INK) o:m(x * 1.5 - 1.2, -7, 7.4 + z, 1.3, .4, 1.3, PAP)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 9, sin(a) * 9, 3 + (i + f) % 4 * 1.8, .9, .9, .9, PAL.p4blask) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "p4kapitan", n = "CAPTAIN WINK",
	nowe = "My glass eye rolled off!\nIt still sees things.\nMostly feet. Help it?", ma = "I can see... a wall.\nA nice wall. Look near\na wall on a side square!", gotowe = "I see you! And me!\nI look dashing from here.\nTake this, sharp eyes.", koniec = "Both eyes on the road!\nWell. One and a half.",
	ile = function() return require(script.Parent.Kampania).st.p4p1oko and 1 or 0 end, trzeba = 1, zl = 4200, exp = 3600,
	rzecz = { k = "p4p1oko", tab = "GLASS EYE", n = "EYE FOUND", m = oko }, nag = "helms", jak = 4,
}
L.RADAK = "The captain's glass eye rolled off to one of the side squares. It blinks."
-- kot żeglarz: opaska na oku, granatowa czapka z daszkiem i luneta w łapie
L.KOT = { "p4kapitan", function(fut) return {
	fut = fut("popiel"), stroj = { t = PAL.p4gra, n = PAL.papier, b = PAL.czerc, szal = PAL.czer },
	tulow = function(b) for q = -1, 1, 2 do for i = 0, 2 do b:m(q * 1.7, -3.2, .4 + i * 2, 1, .5, 1, ZLO) end b:m(q * 4.2, -.4, 5.6, 2.6, 4, 1.2, ZLO) end b:m(0, -3, -.6, 6.8, .6, 1.4, PAL.p4mosc) b:m(0, -3.4, -.6, 1.8, .5, 1.4, ZLO) end,
	glowa = function(h)
		h:m(-3.1, -6.6, 3, 4.6, .6, 3.8, INK) h:at(0, -.63, .56, 0, 1, 0, -22):m(0, 0, 0, 12, .5, .9, INK) -- opaska
		h:m(0, .4, 9.6, 13.4, 11.4, 2, PAL.p4gra) h:m(0, .8, 11.4, 15, 13, 2.6, PAP) h:m(0, 1, 13.8, 12, 10.4, 1.2, PAP) h:m(0, -6, 9.4, 10, 3.4, .9, INK) h:m(0, -5.9, 11, 3, .6, 2.6, ZLO) h:m(0, -6.2, 11.6, 1.2, .5, 1.4, PAL.p4szk)
		for q = -1, 1, 2 do h:m(q * 2.2, -6.8, .6, 4, 1, 1.4, PAL.bialyp) end
	end,
} end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = {
		p4armata = { cz = { "g_p4brzdek", .4, 1.4 }, at = { "g_p4brzdek", .7, .9 }, st = { p4mierzy = { "g_p4para", .6, 1.4 }, p4uciek = { "g_piskK", .5, 1.5 } } },
		p4msocz = { cz = { "g_p4brzdek", .5, 1.2 }, at = { "g_p4brzdek", 1, .8 } },
	},
	B = { p4maestro = {
		ryczy = { "g_upior", 1.3, 1.3 }, scena = { "g_p4brzdek", 1, .7 }, p4mdmucha = { "g_p4para", .9, 1.1 }, p4msoczew = { "g_p4blask", 1.1, .9 }, p4mparzy = { "g_piskK", 1.3, .6 }, p4mbanka = { "g_p4para", 1.2, .7 }, p4mkij = { "g_smiechM", 1, .95 },
		p4mpodloga = { "g_smiechM", .9, .8 }, p4mpryzmat = { "g_p4blask", 1, 1.3 }, p4mspiew = { "g_upior", 1.3, 1.5 }, p4mkreci = { "ogien", 1, .8 }, p4mokno = { "g_miech", 1, 1.1 }, p4mprzest = { "g_upior", 1.3, 1.1 }, oglusz = { "g_miech", 1, 1 },
	} },
}
return L
