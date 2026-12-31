--!native
--!optimize 2
-- Kraina pustyni 1, poziom 2: śpiewające wydmy o zmierzchu, skały z dziurami jak we flecie, dzwonki na wietrze i norki fenków. Nowy potwór: CYMBAL CRICKET, świerszcz z talerzami.
-- Boss LADY FENNEC BIG-EARS: walka w Pus1p2b.luau, wygląd w Pus1p2c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus1p2b)
local W = Bo.W
local L = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local PAP, ZL, INK = PAL.papier, PAL.zloto, PAL.tusz

-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { r = 4, b = 4, p = 3, c = 6, f = 4, g = 3, e = 3 }, ile = 35, N = 2, staw = 1 }
L.ODC = { PAL.fiolet, .2, 1.02 }
L.KRAJ = {
	-- arena to wielka kamienna płyta, a piasek ułożył się na niej od śpiewu
	zie = function(x, y, q)
		if q.r then
			if q.r > 20.4 then return "p1ubite", 1 end
			local v = abs(Bo.drga(3, 5, q.dx, q.dy))
			return v < .2 and "p1wydmaj" or v < .42 and "p1wydma" or v < .95 and "pskalaj" or "pskala", 1
		end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "spiewak", 14, 8 }, { "glaz", 12, 6 }, { "dzwonki", 10, 11 }, { "beczulek", 8, 9 }, { "opuncja", 7, 9 }, { "nora", 7, 14 }, { "kaktus", 5, 10 } },
	arena = { tyl = { "uszysko" }, mur = { { "dzwonnica", 2 }, { "gong", 1 }, { "spiewak", 6 }, { "dzwonki", 5 }, { "beben", 3 } }, luz = { { "kamyki", 6 } } },
	duza = { tyl = { "zebra" }, mur = { { "spiewak", 4 }, { "dzwonki", 3 } }, luz = { { "trawka", 10 } } },
	tematy = {
		{ tyl = { "uszysko" }, mur = { { "nora", 2 }, { "dzwonki", 2 }, { "glaz", 2 } }, luz = { { "kostka", 6 } } }, -- posąg z uszami
		{ mur = { { "spiewak", 4 }, { "dzwonki", 2 } }, luz = { { "kamyki", 12 } } }, -- skały, które grają
		{ mur = { { "beben", 3 }, { "gong", 1 }, { "dzwonnica", 1 }, { "tabliczka", 1 } } }, -- orkiestra bez muzyków
		{ tyl = { "zebra" }, mur = { { "czaszka", 1 }, { "dzwonki", 2 } }, luz = { { "kostka", 12 } } },
		{ mur = { { "kolumna", 5 }, { "kolumnal", 1 }, { "dzwonnica", 1 } }, luz = { { "trawka", 10 } } }, -- ruiny filharmonii
		{ mur = { { "nora", 3 }, { "opuncja", 3 }, { "tabliczka", 1 } }, luz = { { "sucharek", 8 } } },
		{ mur = { { "kaktus", 4 }, { "beczulek", 4 }, { "spiewak", 1 } }, luz = { { "sucharek", 8 } } },
	},
}

-- ---------- potwory ----------
L.T = {
	p1swier = { n = "CYMBAL CRICKET", hp = 210, exp = 46, zl = { 12, 22 }, r = .75, wys = 2.1, pas = 2.6, prog = 12, hoj = 1.2, od = 12, odr = .9, kol = { PAL.p1kaktus, PAL.p1kaktusj, ZL } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p1hop", "p1mierzy", "p1brzdek", "p1dzwoni" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC = Bo.POC
L.KTO = {
	r = "p1skoczek p1skoczek p1skoczek p1skoczek", b = "p1rekin p1rekin", p = "p1krzak p1krzak", c = "p1swier p1swier p1swier",
	f = "p1swier p1swier p1skoczek", g = "p1rekin p1swier p1swier", e = "p1skorpion p1swier", N = "p1lejek",
}
L.N, L.WAGA = "THE SINGING DUNES", { 3.3, 2.6 }
L.MO = 3.6
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p1lady", "she can hear you blink. please stop blinking", { p1lady = Bo.SCENKA }, { p1lady = Bo.PADA }
L.RADA = "She hears, she does not see. Hit a bell, step aside, and she dives right into it."

L.RU = Bo.RU
local RU = L.RU
function L.start(N)
	Bo.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	-- świerszcz: hop, hop, hop, talerze szeroko… BRZDĘK; potem sam się trzęsie od hałasu
	function RU.p1swier(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1hop" then
			local e = w.t / .34
			if e < 1 then w.z = sin(e * pi) * 1.5 G.rusz(w, (w.hx or 0) * dt, (w.hy or 0) * dt) else
				w.z = 0
				if w.t > .5 then w.hopy = (w.hopy or 0) + 1 if w.hopy >= 3 and d < 6 or w.hopy >= 6 then w.hopy = 0 w.bum = nil nowyStan(w, "p1mierzy") else nowyStan(w, "stoi") w.odp = 0 end end
			end
		elseif w.stan == "p1mierzy" then
			if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("rzmetal", .4, 1.6) end
			if w.t > .56 then w.bum = nil nowyStan(w, "p1brzdek") G.dzwiek("g_p1talerz", .9, los(.95, 1.15)) G.wstrzas(1.5) Be.fala(w.x, w.y, .7, 4.6, 7.5, sila(w, 13, 17), w) sypnij(w.x, w.y, .7, 6, { ZL, PAP }, 6) end
		elseif w.stan == "p1brzdek" then if w.t > .25 then nowyStan(w, "p1dzwoni") end
		elseif w.stan == "p1dzwoni" then if w.t > 1.5 then w.odp = los(.2, .8) nowyStan(w, "stoi") end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .7)) - dt)
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.odp <= 0 then local a = G.kat(dx, dy) + los(-24, 24) local u, v = G.kier(a) local s = min(11, max(3, d * 2.6)) w.hx, w.hy = u * s, v * s nowyStan(w, "p1hop") G.dzwiek("zryw", .25, los(1.3, 1.6)) end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local f = st == "p1hop" and (t < .06 and 4 or t < .2 and 5 or t < .34 and 6 or 4) or st == "p1mierzy" and 7 + floor(t * 12) % 2 or st == "p1brzdek" and 9 or st == "p1dzwoni" and 10 + floor(t * 14) % 2 or floor(czas * 5 + w.x) % 4
	return duszek(`p1swier{r}{f}`, W.swierszcz, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 11 do table.insert(l, function() duszek(`p1swier{r}{f}`, W.swierszcz, r * 22.5, f) end) end end
	Bo.zadania(l, duszek)
end
L.krok, L.podloga, L.czysc, L.duszki = Bo.krok, Bo.podloga, Bo.czysc, Bo.cialo

-- ---------- kot z zadaniem: bibliotekarka, która szepcze tak głośno, że słychać ją w sąsiedniej krainie ----------
L.MOWA = {
	kot = "p1cicha", n = "LIBRARIAN HUSHPAWS",
	nowe = "SHHH! She hears us!\nLADY BIG-EARS has my book:\nSILENCE, VOLUME TWO.", ma = "Tiptoe over the dunes.\nThe book is purple.\nIt is two years overdue.", gotowe = "VOLUME TWO! At last!\n...sorry. volume two.\nHere. It does not jingle.", koniec = "Quiet, please.\nThis dune is\na reading room now.",
	ile = function() return require(script.Parent.Kampania).st.p1ksiega and 1 or 0 end, trzeba = 1, zl = 4100, exp = 2950,
	rzecz = { k = "p1ksiega", tab = "SILENCE, VOLUME TWO", n = "BOOK FOUND", m = W.ksiega }, nag = "piere", jak = 4,
}
L.RADAK = "The purple book lies among the singing rocks."
L.KOT = { "p1cicha", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.p1platj, n = PAL.p1platc, b = PAL.skora, szal = PAL.p1solj },
		-- sweter na guziki, książka pod pachą
		tulow = function(b) b:m(0, -3.5, .4, 1.2, .5, 6.4, PAP) for i = 0, 2 do b:m(0, -3.8, 1.2 + i * 2, .8, .4, .8, ZL) end local k = b:at(.46, -.1, .16, 10, 1, 0, 8) k:m(0, 0, 0, 1.6, 6, 4.6, PAL.p1kwiat) k:m(.2, -.3, .5, 1.4, 5.8, 3.6, PAP) k:m(.9, 0, 0, .5, 6, 4.6, PAL.p1kwiat) end,
		-- okulary, kok i ołówek w koku
		glowa = function(h) for q = -1, 1, 2 do h:m(q * 2.7, -5.4, 3.4, 4, .4, .7, ZL) h:m(q * 2.7, -5.4, 6.4, 4, .4, .7, ZL) for e = -1, 1, 2 do h:m(q * 2.7 + e * 1.8, -5.4, 3.4, .6, .4, 3.6, ZL) end end h:m(0, -5.5, 5.4, 1.4, .4, .6, ZL) h:m(0, 1.6, 9.4, 5.4, 5.4, 3.4, PAL.p1fend) h:m(0, 1.6, 12.4, 3.6, 3.6, 1.6, PAL.p1fend) h:at(0, .16, 1.1, 0, 1, 0, 64):m(0, 0, -6, 1, 1, 11, ZL) h:at(0, .16, 1.1, 0, 1, 0, 64):m(0, 0, 5, 1, 1, 1.4, PAL.roz) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	dzwieki = {
		g_p1talerz = { { { 9114630316, 0, .35, 2.4, .8 }, { 9113860586, 0, .5, 1.5, .6 } }, { { 9114630316, 0, .35, 2.7, .8 }, { 9113860767, 0, .5, 1.6, .6 } } }, -- talerze: gong wyżej i metal
	},
	P = { p1swier = { cz = { "g_piskK", .2, 2.1 }, at = { "rzmetal", .4, 1.7 }, st = { p1dzwoni = { "g_grzechot", .5, 1.6 } } } },
	B = {
		p1lady = {
			ryczy = { "g_upior", 1.2, 1.2 }, p1klask = { "g_lopot", 1, 1.1 }, p1slucha = { "g_wdech", .6, 1.6 }, p1skok = { "g_piskK", .8, 1.5 }, p1podzwonem = { "g_piskK", 1.1, .8 }, p1wola = { "g_wdech", .9, 1.4 },
			p1drapie = { "g_smiechK", .7, 1.5 }, p1aria = { "g_upior", .9, 1.6 }, p1kokon = { "g_lopot", 1, .8 }, p1cisza = { "g_piskK", .7, .9 }, oglusz = { "g_piskK", .9, .8 },
		},
	},
	petla = { 9114057104, .4 },
}
return L
