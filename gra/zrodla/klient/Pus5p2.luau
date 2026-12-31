--!native
--!optimize 2
-- Kraina pustyni 5, poziom 2: PYRAMID IN PROGRESS, wielka budowa w podziemiach: składy bloków, murarze, malarze, biuro z planami i próbna piramida. Nowy potwór: kura, która znosi cegły.
-- BLOCK BOSS mieszka w Pus5p2b.luau, wygląd w Pus5p2d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local D, M, Bo, W = require(script.Parent.Pus4p1d), require(script.Parent.Pus5p2d), require(script.Parent.Pus5p2b), require(script.Parent.Pus5w)
local L = { POC = Bo.POC, RU = {} }
local sin, cos, abs, max, min, floor, pi, sqrt = math.sin, math.cos, math.abs, math.max, math.min, math.floor, math.pi, math.sqrt
local INK, PAP, KRE, ZLO, KOSC = PAL.tusz, PAL.papier, PAL.krem, PAL.zloto, PAL.pkosc
L.N, L.MO = "PYRAMID IN PROGRESS", 4.9

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 4, g = 5, o = 4, s = 3, t = 3, c = 3 }, ile = 36, N = 2 }
L.ODC = { PAL.ppiasekj, .22, 1.08 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r and q.dw > 2.5 then
			-- plan budowy: szachownica 8 na 8 pól po 3 klocki, na której układają się spadające klocki
			local a, b = max(abs(q.dx), abs(q.dy)), (floor(q.dx / 3) + floor(q.dy / 3)) % 2
			if a < 12 then return b == 0 and "p5szlak" or "p5pos", b == 0 and 1 or 0 elseif a < 13 then return "pindygo", 1 elseif a < 14 then return (floor(q.dx) + floor(q.dy)) % 2 == 0 and "zlotoc" or "p5tynk", 1 end
			return q.k == 1 and "p5pos" or "p5posc", 0
		end
		if q.sz < 1.5 and q.dw > 2.5 then return "ppiasek", 1 end
		if q.rd and q.rd < 6.6 then local a = max(abs(floor(x)), abs(floor(y))) return (floor(x / 2) + floor(y / 2)) % 2 == 0 and "p5tynk" or "p5pos", 1 end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "stos", 12, 9 }, { "pacholek", 14, 6 }, { "znakr", 7, 12 }, { "sanie", 5, 14 }, { "zaprawa", 7, 11 }, { "misa", 5, 16 } },
	luz = { { "kreda", 22, 5 }, { "okruch", 90, 1.6 }, { "piach", 30, 5 }, { "lapka", 10, 6 } },
	arena = { tyl = { "piramidka", "dzwig" }, mur = { { "stos", 3 }, { "zaprawa", 2 }, { "znakr", 2 }, { "misa", 3 }, { "pacholek", 3 } } },
	duza = { tyl = { "dzwig" }, pole = "zboze", mur = { { "rusztowanie", 2 }, { "stos", 3 }, { "rampa", 1 } }, luz = { { "kreda", 4 } } },
	tematy = {
		{ pole = "zboze", mur = { { "stos", 3 }, { "sanie", 1 } }, luz = { { "kreda", 2 } } }, -- skład bloków
		{ pole = "kuku", mur = { { "rusztowanie", 2 }, { "farby", 2 } } }, -- malarze
		{ pole = "zboze", tyl = { "dzwig" }, mur = { { "zaprawa", 2 }, { "stos", 1 } } }, -- murarze
		{ pole = "zboze", mur = { { "plany", 2 }, { "znakr", 1 }, { "pacholek", 2 } }, luz = { { "kreda", 4 } } }, -- biuro budowy
		{ pole = "zboze", tyl = { "piramidka" }, mur = { { "rampa", 1 }, { "sanie", 1 } } }, -- próbna piramida
		{ pole = "kuku", mur = { { "kolumna", 2 }, { "zlamana", 2 }, { "pacholek", 2 } } }, -- poprawki
		{ pole = "zboze", mur = { { "rampa", 2 }, { "stos", 2 } }, luz = { { "okruch", 8 } } }, -- pochylnie
	},
}

-- ---------- potwory ----------
L.T = {
	p5kura = { n = "BRICK LAYER", hp = 235, exp = 98, zl = { 26, 40 }, r = .85, wys = 2.5, pas = 3.5, prog = 9, hoj = 1, od = 23, go = 38, re = .3, glos = { "g_sowa", .6, 1.7 }, odr = .8, zyw = 14, kol = { PAP, KRE, PAL.pgrimb } },
}
for k, t in Bo.T do L.T[k] = t end
L.STANY = { "p5kkuca", "p5kjajo", "p5kkop", "p5kdyszy" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	r = "p5kura p5mal p5mal", g = "p5gwa p5kura", o = "p5obe p5kura", s = "p5dlon p5kura", t = "p5luk p5luk p5kura", c = "p5kura p5kura", N = "p5gniazdo",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p5bawol", "no hard hat, no entry", Bo.SCENKI, Bo.SMIERC
L.RADA = "Stand in the gap in his wall, let the gold block pick you, then run. A full row goes boom, and he is standing in it."

local G_, N_ = nil, nil
function L.start(N)
	G_, N_ = N.G, N
	Bo.start(N, L.RU) W.start(N)
	local G, Be, obrot, idz, gonKota, sila, los, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.sila, N.los, N.sypnij, N.poc
	local cCZ = O.c(PAL.czer)
	local CEG, PIO = { PAL.pterak, PAL.pterakj, PAL.pterakc }, { PAP, KRE }
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	-- kura: trzyma się na dystans, kuca, stęka i znosi cegłę. Sama jest zdziwiona, ale kopie ją w stronę kotka, a cegła pęka tam, gdzie spadnie
	function L.RU.p5kura(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p5kkuca" then
			if floor(w.t / .16) ~= floor((w.t - dt) / .16) then sypnij(w.x, w.y, .7, 1, PIO, 4) end
			if w.t > .6 then stan(w, "p5kjajo") G.dzwiek("pyk", 1, .7) G.dzwiek("g_p5stuk", .7, 1.3) end
		elseif w.stan == "p5kjajo" then
			obrot(w, G.cel(w, dx, dy) + 180, 700 * dt)
			if w.t > .32 then
				stan(w, "p5kkop") local X, Y = w.x + dx + G.zx(w, .55), w.y + dy + G.zy(w, .55) local a, b = X - w.x, Y - w.y local e = max(.1, sqrt(a * a + b * b)) if e > 11 then X, Y = w.x + a / e * 11, w.y + b / e * 11 end
				local dl = .5 + min(11, e) * .035 Be.strefa(X, Y, 1.9, dl, sila(w, 19, 24), w, nil, cCZ)
				table.insert(poc, { typ = "p5bceg", x = w.x, y = w.y, z = .5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = dl, kto = w, po = function(x, y)
					G.dzwiek("rozpad", .7, 1.2) sypnij(x, y, 1.4, 12, CEG, 7)
					-- odłamki lecą na krzyż
					for i = 0, 3 do local r = i * pi / 2 + pi / 4 table.insert(poc, { typ = "p5bceg", x = x + cos(r), y = y + sin(r), z = .6, vx = cos(r) * 9, vy = sin(r) * 9, t = 0, dl = .5, r = .7, dmg = sila(w, 9, 12), kto = w }) end
				end }) G.dzwiek("szur", .8, 1.4) sypnij(w.x, w.y, .7, 4, PIO, 6)
			end
		elseif w.stan == "p5kkop" then
			if w.t > .3 then w.nr = (w.nr or 0) + 1 if w.nr >= 2 then w.nr = 0 stan(w, "p5kdyszy") else stan(w, "stoi") w.odp = los(.5, .9) end end
		elseif w.stan == "p5kdyszy" then
			if w.t > 1.9 then stan(w, "stoi") w.odp = los(.4, .9) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.3, 1)) - dt)
			if w.odp <= 0 and d < 10 then stan(w, "p5kkuca") G.dzwiek("g_sowa", .6, 1.9) return end
			-- za blisko ucieka, za daleko podbiega
			if d < 4.2 then w.stan = "idzie" idz(w, -dx, -dy, 6.4, dt) w.rot = G.kat(-dx, -dy) elseif d > 7.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) obrot(w, G.cel(w, dx, dy), 420 * dt) else w.stan = "stoi" obrot(w, G.cel(w, dx, dy), 420 * dt) end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = floor(czas * 3 + w.x) % 2
	if st == "idzie" then f = 2 + floor(w.faza) % 4 elseif st == "p5kkuca" then f = 6 + floor(t * 14) % 2 elseif st == "p5kjajo" then f = 8 elseif st == "p5kkop" then f = t < .2 and 9 or 0 elseif st == "p5kdyszy" then f = 10 + floor(t * 7) % 2 end
	return duszek(`p5kur{r}/{f}`, M.kura, r * 22.5, f)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, a[1], a[2], a[3]) end) end
	for r = 0, 15 do for f = 0, 11 do d(`p5kur{r}/{f}`, M.kura, r * 22.5, f) end end
	for f = 0, 5 do d("bep5bceg" .. f, M.POC.p5bceg, f) end
	Bo.zadania(d)
end

-- ---------- haki poziomu ----------
local function frCeg(p) return floor(p.t * 14) % 4 end
function L.krok(dt) if not G_ then return end for _, p in N_.poc do if p.typ == "p5bceg" and not p.fr then p.fr = frCeg end end Bo.krok(dt) end
function L.czysc() Bo.czysc() end
function L.podloga(ekran) W.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.duszki(dodaj, duszek, czas) W.pyl(dodaj, duszek, czas, "p5pylb", PAL.ppiasekj, PAP) if G_ then Bo.duszki(dodaj, duszek, czas) end end

-- ---------- zadanie od kota ----------
-- czubek piramidy: złoty, z buźką, bardzo dumny z siebie
local function czubek(f)
	local o = R.model(45, 1.7) local z = ({ 0, .6, 1, .6 })[f % 4 + 1]
	local b = o:at(0, 0, .06 + z * .1)
	for i = 0, 6 do local w = 13 - i * 1.9 b:m(0, 0, i * 1.7, w, w, 1.8, i % 2 == 0 and ZLO or PAL.blyskj) end b:m(0, 0, 0, 13.8, 13.8, 1, PAL.zlotoc)
	for q = -1, 1, 2 do b:m(q * 2, -5.7, 3.4, 1.5, .5, 2, INK) b:m(q * 1.7, -6, 4.4, .6, .4, .7, PAP) end b:m(0, -6, 2.2, 1.6, .5, .6, INK)
	for i = 0, 3 do local a = i * pi / 2 + f * .4 o:m(cos(a) * 10, sin(a) * 10, 6 + (i * 2 + f * 1.5) % 6, 1.2, 1.2, i % 2 == 0 and 2.2 or 1.2, i % 2 == 0 and PAL.blyskj or PAP) end
	return R.duszek(o, { prog = .55 })
end
L.MOWA = {
	kot = "p5imho", n = "IMHO-TEP",
	nowe = "IMHO, this pyramid has\nno point. Literally!\nSomeone lost the tip.", ma = "Small, gold, pointy.\nTry the side rooms.\nPlease don't sit on it.", gotowe = "The point! At last!\nNow it all makes sense.\nHere, you earned it.", koniec = "IMHO it looks great.\nOnly 200 years to go.",
	ile = function() return require(script.Parent.Kampania).st.p5p2czub and 1 or 0 end, trzeba = 1, zl = 4900, exp = 4300,
	rzecz = { k = "p5p2czub", tab = "GOLDEN TIP", n = "TIP FOUND", m = czubek }, nag = "amus", jak = 4,
}
L.RADAK = "The golden tip of the pyramid is in one of the side rooms. It is the only thing here with a point."
-- architekt: okrągłe okulary, peleryna z rulonów i zwinięty plan zamiast czapki
L.KOT = { "p5imho", function(fut) return {
	fut = fut("popiel"), stroj = { t = PAL.pturkus, n = KRE, b = PAL.zlotoc, szal = PAL.pindygo },
	tulow = function(b) b:m(0, -3.3, -1, 3, .5, 6, PAP) for i = 0, 2 do b:m(0, -3.6, i * 1.7, 2, .4, .7, PAL.pindygo) end for q = -1, 1 do b:at(q * .16, .36, .1, 0, 1, 0, 16 + q * 6):m(0, 0, 0, 1.6, 1.6, 9, q == 0 and KRE or PAL.pindygoj) end end,
	glowa = function(h)
		for q = -1, 1, 2 do h:m(q * 3.8, -6.7, 3.6, 5.4, .5, 5.2, PAL.zlotoc) h:m(q * 3.8, -6.9, 4.2, 4.2, .4, 4, PAL.zimnoj) h:m(q * 3.6, -7.1, 4.8, 1.9, .4, 2.6, INK) end h:m(0, -6.7, 5.8, 2.4, .4, .8, PAL.zlotoc)
		-- na głowie rozłożony plan jak papierowa czapka, za uchem cyrkiel
		h:m(0, .2, 11.4, 15.4, 13.4, 1.4, PAL.pindygo) h:m(0, .2, 12.7, 13, 11, .5, PAL.pindygoj) for i = 0, 3 do h:m(0, .2, 12.8 + i * 1.3, 10 - i * 2.6, 10 - i * 2.6, 1.4, i % 2 == 0 and PAP or PAL.pturkusj) end
		h:at(.78, -.2, .8, 0, 1, 0, 14):m(0, 0, -3, .9, .9, 9, PAL.stalj) h:at(.78, -.2, .8, 0, 1, 0, -10):m(0, 0, -3, .9, .9, 9, PAL.stal) h:m(8, -2, 14.4, 1.8, 1.8, 1.8, ZLO)
	end,
} end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { p5kura = { cz = { "g_sowa", .4, 1.8 }, at = { "g_piskK", .4, 1.6 }, st = { p5kkuca = { "g_brzuch", .5, 1.8 }, p5kdyszy = { "g_miech", .4, 1.9 } } } },
	B = { p5bawol = {
		ryczy = { "g_byk", 1.4, .7 }, scena = { "g_kamien", .8, 1 }, p5bmur = { "g_byk", .8, 1 }, p5btetris = { "g_p5budzi", 1, 1.1 }, p5brampa = { "g_byk", 1, .85 }, p5bzmiana = { "g_p2flet", 1.3, 2 }, p5bplan = { "papier", 1.2, .8 },
		p5bbodz = { "g_byk", 1.2, .8 }, p5blunch = { "g_babelki", .8, 1.3 }, p5bszok = { "rzmetal", 1, 1.5 }, p5bprzest = { "g_byk", 1.5, .65 }, oglusz = { "rzmetal", .9, 1.5 },
	} },
}
return L
