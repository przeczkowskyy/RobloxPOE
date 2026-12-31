--!native
--!optimize 2
-- Kraina pustyni 2, poziom 1: wielki bazar dywanów, stragany, namioty i sterty rolek, a wszystko na sprzedaż. Nowy potwór: CARPET MOTH, mól z dywanikami zamiast skrzydeł.
-- Boss HAGGLEBEARD: walka w Pus2p1b.luau, wygląd w Pus2p1c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus2p1b)
local W = Bo.W
local L = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local PAP, ZL, INK = PAL.papier, PAL.zloto, PAL.tusz

-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { f = 4, t = 5, e = 3, o = 3, c = 4, s = 2, w = 3 }, ile = 35, N = 2, staw = 1 }
L.ODC = { PAL.zloto, .1, 1.02 }
L.KRAJ = {
	-- arena to jeden ogromny dywan: brzeg, złoty pas, romby i gwiazda na środku
	zie = function(x, y, q)
		if q.r then
			if q.r > 20.6 then return "p2plyt", 1 end
			if q.r > 19 then return "ppurpura", 1 end
			if q.r > 18.2 then return "zloto", 1 end
			if q.r < 6.2 then
				local a = math.atan2(q.dy, q.dx) local gw = 3.4 + 2 * abs((a / (pi / 4)) % 1 * 2 - 1) -- ośmioramienna gwiazda
				return q.r > 5.5 and "zloto" or q.r < 1.8 and "zloto" or q.r < gw and "ppurpura" or "p2kaf", 1
			end
			local u, v = (q.dx + q.dy) * .7071, (q.dx - q.dy) * .7071
			local a, b = u % 5 - 2.5, v % 5 - 2.5 local d = abs(a) + abs(b)
			return d < .9 and "zloto" or d < 1.9 and "pindygo" or d > 4.3 and "p2kaf" or q.k == 1 and "p2plyt" or "p2plytc", 1
		end
		-- alejki bazaru są brukowane
		if q.sz < 1.9 then return q.k == 1 and "p2plyt" or "p2plytc", 1 end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "stragan", 14, 8 }, { "rolki", 10, 8 }, { "wieszak", 10, 9 }, { "palma", 10, 8 }, { "sterta", 8, 9 }, { "krzak", 8, 6 }, { "waga", 4, 16 }, { "szyld", 7, 12 } },
	luz = { { "trawka", 130, 1.2 }, { "kwiat", 40, 2.2 }, { "rolka", 26, 4 }, { "poduszka", 24, 4 }, { "worki", 14, 7 }, { "skrzynka", 14, 7 }, { "dywanL", 12, 9 } },
	arena = { tyl = { "pawilon" }, mur = { { "wieszak", 5 }, { "rolki", 4 }, { "stragan", 3 }, { "beczkaR", 3 }, { "waga", 1 } }, luz = { { "rolka", 5 } } },
	duza = { tyl = { "namiotP" }, mur = { { "stragan", 3 }, { "wieszak", 2 }, { "szyld", 1 } }, luz = { { "dywanL", 4 }, { "poduszka", 6 } } },
	tematy = {
		{ tyl = { "namiotP" }, mur = { { "rolki", 2 }, { "wieszak", 2 } }, luz = { { "dywanL", 2 }, { "poduszka", 5 } } }, -- salon
		{ mur = { { "stragan", 4 }, { "waga", 1 }, { "worki", 2 } }, luz = { { "skrzynka", 4 } } }, -- targ
		{ tyl = { "namiot" }, mur = { { "stolik", 2 }, { "koksownik", 2 } }, luz = { { "poduszka", 6 } } }, -- herbaciarnia
		{ mur = { { "beczkaR", 4 }, { "sterta", 2 }, { "szyld", 1 } }, luz = { { "rolka", 6 } } }, -- skład
		{ mur = { { "wieszak", 5 }, { "studnia", 1 } }, luz = { { "dywanL", 2 } } }, -- pranie dywanów
		{ mur = { { "siodlo", 2 }, { "palma", 3 }, { "worki", 2 } }, luz = { { "trawka", 10 } } }, -- parking wielbłądów
	},
}

-- ---------- potwory ----------
L.T = {
	p2mol = { n = "CARPET MOTH", hp = 215, exp = 58, zl = { 14, 24 }, r = .8, wys = 3, pas = 4, prog = 9, hoj = 1.1, od = 20, go = 38, re = .25, glos = { "szmata", .5, 1.6 }, odr = .9, kol = { PAL.ppurpura, ZL, PAL.p2pias } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p2trzep", "p2kicha" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC = Bo.POC
L.KTO = {
	f = "p2flam p2flam p2mol", t = "p2mol p2mol p2mol", e = "p2fen p2mol", o = "p2zakl p2mol", c = "p2krab p2krab p2krab", s = "p2duch p2duch p2duch p2duch", w = "p2wiel p2mol", N = "p2dzban",
}
L.N, L.WAGA = "CARPET BAZAAR", { 3.7, 3 }
L.MO = 3.8
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p2kupiec", "everything must go. including you", { p2kupiec = Bo.SCENKA }, { p2kupiec = Bo.PADA }
L.RADA = "He rolls up whatever is on his carpet. Stand behind a pile of pillows and let him have it."

L.RU = Bo.RU
local RU = L.RU
function L.start(N)
	Bo.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local KURZ = { PAL.p2pias, PAL.ppiasekj, PAL.p2piasc }
	-- mól: trzepocze nad kotkiem i otrzepuje swoje dywaniki; kto wejdzie w kurz, ten kicha. On zresztą też
	function RU.p2mol(w, dt, dx, dy, d, gon)
		w.t += dt
		local hoj = 1.1 + sin(G.czas() * 5 + w.dx) * .2
		if w.stan == "p2trzep" then
			w.z = hoj + min(.6, w.t * 2)
			if not w.bum then w.bum = true Be.strefa(w.x, w.y, 2.3, .62, sila(w, 16, 20), w, function(X, Y)
				sypnij(X, Y, 1.7, 14, KURZ, 5) G.dzwiek("szmata", .9, 1.2) Be.kaluza(X, Y, 1.9, 2.8, { dmg = sila(w, 3, 4), ef = "pieprz", kolor = R.u32(R.hx(PAL.p2piasc)), moc = w.mo })
			end) end
			if w.t > .8 then w.bum = nil nowyStan(w, "p2kicha") end
		elseif w.stan == "p2kicha" then
			w.z = max(0, hoj + .6 - w.t * 7)
			local n = floor(w.t / .5) if n ~= w.bum and w.t < 1.4 then w.bum = n G.dzwiek("g_slina", .4, 1.9) sypnij(w.x, w.y, .5, 3, KURZ, 4) end
			if w.t > 1.6 then w.bum = nil w.odp = los(.8, 1.6) nowyStan(w, "stoi") end
		elseif gon then
			w.z = (w.z or 0) + (hoj - (w.z or 0)) * min(1, dt * 6)
			w.odp = max(0, (w.odp or los(0, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 1.6 and w.odp <= 0 then w.bum = nil nowyStan(w, "p2trzep") return end
			local a = sin(G.czas() * 3 + w.dx * 3) * .8 local r = w.odp > 0 and d < 4 and -.5 or 1
			w.stan = "idzie" N.gonKota(w, dx * r - dy * a, dy * r + dx * a, 6.6, dt)
		else w.z = hoj return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = st == "p2trzep" and 4 + floor(t * 13) % 2 or st == "p2kicha" and 6 or floor(czas * 11 + w.dx) % 4
	return duszek(`p2mol{r}{f}`, W.mol, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 6 do table.insert(l, function() duszek(`p2mol{r}{f}`, W.mol, r * 22.5, f) end) end end
	Bo.zadania(l, duszek)
end
function L.krok(dt) L.baza.pociski(dt) Bo.krok(dt) end
function L.podloga(ekran, O) L.baza.balony(ekran, O) Bo.podloga(ekran, O) end
L.czysc, L.duszki = Bo.czysc, Bo.cialo

-- ---------- kot z zadaniem: turysta, który kupił latający dywan i już wie, że nie lata ----------
L.MOWA = {
	kot = "p2turysta", n = "TOURIST TIMOTHY",
	nowe = "I bought a flying carpet!\nI jumped off a roof.\nI want a refund.", ma = "No receipt, no refund!\nThe wind took it.\nIt is very, very long.", gotowe = "My receipt! It says:\n\"FLYING NOT INCLUDED\".\n...Oh. Keep this.", koniec = "It is a nice carpet.\nVery flat.\nVery much on the floor.",
	ile = function() return require(script.Parent.Kampania).st.p2paragon and 1 or 0 end, trzeba = 1, zl = 4500, exp = 3100,
	rzecz = { k = "p2paragon", tab = "A VERY LONG RECEIPT", n = "RECEIPT FOUND", m = W.paragon }, nag = "amus", jak = 4,
}
L.RADAK = "The receipt blew away between the stalls."
L.KOT = { "p2turysta", function(fut)
	return { fut = fut("bury"), stroj = { t = PAL.pturkus, n = PAL.ppurpura, b = PAL.skora, szal = PAL.czer },
		-- koszula w palmy, aparat na brzuchu, zwinięty dywan pod pachą
		tulow = function(b)
			for i = 0, 5 do b:m(({ -3, 2.4, -1, 3.2, -2.6, .8 })[i + 1], -3.5, 1 + i * 1.2, 1.2, .4, 1.2, i % 2 == 0 and ZL or PAL.p2lotos) end
			b:m(0, -4.4, 2.4, 4, 1.8, 2.8, INK) b:m(0, -5.4, 2.9, 1.9, 1, 1.9, PAL.stalj) b:m(0, -5.9, 3.3, 1.1, .5, 1.1, PAL.zimno) b:m(1.4, -4.4, 5.2, 1, 1, .7, PAL.czer)
			for q = -1, 1, 2 do b:m(q * 1.8, -3.7, 5, .6, .5, 4, PAL.skora) end
		end,
		-- słomkowy kapelusz, okulary przeciwsłoneczne i zaklejony nos (był za długo na słońcu)
		glowa = function(h)
			h:m(0, 0, 9.2, 13, 13, .9, PAL.p2wiel) h:m(0, 0, 10, 7.6, 7.6, 3, PAL.p2wiel) h:m(0, 0, 10.1, 8, 8, 1.1, PAL.czer) h:m(0, 0, 13, 6, 6, .8, PAL.ppiasekj)
			for q = -1, 1, 2 do h:m(q * 2.7, -5.4, 4.2, 4, .5, 2.8, INK) h:m(q * 2.2, -5.7, 5.6, 1.2, .2, .7, PAL.p2wodaj) end h:m(0, -5.4, 6, 2, .4, .7, INK)
			h:m(0, -6, 2.4, 2.4, .5, 1.6, PAP)
		end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { p2mol = { cz = { "g_lopot", .3, 1.9 }, at = { "g_lopot", .7, 1.6 }, st = { p2kicha = { "g_slina", .6, 1.7 } } } },
	B = {
		p2kupiec = {
			ryczy = { "g_owca", 1.4, .6 }, p2trz = { "g_owca", .8, .75 }, p2dywan = { "g_owca", 1, .65 }, p2zasyp = { "g_owca", 1.2, 1.2 }, p2poduchy = { "g_smiechK", .7, .7 }, p2targ = { "g_smiechK", 1, .6 }, p2rozp = { "g_owca", 1.3, 1.35 },
			p2brzeg = { "g_owca", .9, .9 }, p2fald = { "g_owca", 1, .6 }, p2loki = { "g_wdech", 1, 1.1 }, oglusz = { "g_owca", 1, 1.1 },
		},
	},
	petla = { 9114057104, .2 },
}
return L
