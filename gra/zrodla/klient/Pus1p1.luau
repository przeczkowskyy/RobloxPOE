--!native
--!optimize 2
-- Kraina pustyni 1, poziom 1: WHISPERING DUNES, szlak karawan i pole turniejowe w środku niczego. Nowy potwór: RUNAWAY LUGGAGE, tobół, który uciekł właścicielowi.
-- Boss SIR SPITSALOT (wielbłąd rycerz): walka w Pus1p1b.luau, wygląd w Pus1p1c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus1p1b)
local W = Bo.W
local L = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local PAP, ZL, INK = PAL.papier, PAL.zloto, PAL.tusz

-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { r = 4, t = 6, s = 4, o = 3, e = 3, f = 4, g = 3 }, ile = 35, N = 2, staw = 2 }
L.ODC = { PAL.zloto, .05, 1.02 }
L.KRAJ = {
	-- na środku areny leży herb: cztery pola w kole, dookoła udeptany tor
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r < 7.6 then return (q.dx > 0) == (q.dy > 0) and "p1wydmaj" or "pskala", 1 end
			if r < 8.8 then return "p1ubite", 1 end
			if r > 15.6 and r < 18.8 then return "p1ubite", 1 end
		end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "glaz", 12, 6 }, { "beczulek", 9, 8 }, { "kaktus", 9, 9 }, { "palma", 8, 10 }, { "toboly", 9, 13 }, { "kolo", 6, 15 }, { "tarcza", 6, 15 } },
	arena = { tyl = { "namiotD", "namiot" }, mur = { { "bariera", 8 }, { "tarcza", 5 }, { "kopie", 2 }, { "koryto", 1 } }, luz = { { "trawka", 10 } } },
	duza = { tyl = { "namiot" }, mur = { { "tarcza", 3 }, { "kukla", 1 }, { "kopie", 1 }, { "dzban", 2 } }, luz = { { "trawka", 10 } } },
	tematy = {
		{ tyl = { "namiot", "namiot" }, mur = { { "bariera", 3 }, { "kopie", 1 }, { "kukla", 2 }, { "tarcza", 2 } } }, -- plac ćwiczeń
		{ tyl = { "woz", "woz" }, mur = { { "skrzynki", 2 }, { "toboly", 3 }, { "kolo", 2 } }, luz = { { "kostka", 5 } } }, -- wrak karawany
		{ mur = { { "studnia", 1 }, { "koryto", 2 }, { "siodlo", 2 }, { "palma", 3 } }, luz = { { "trawka", 14 } } }, -- wodopój
		{ mur = { { "stragan", 1 }, { "dzban", 4 }, { "skrzynki", 1 }, { "toboly", 2 }, { "tabliczka", 1 } } }, -- stragan bez kupca
		{ tyl = { "zebra" }, mur = { { "czaszka", 1 }, { "kregoslup", 2 } }, luz = { { "kostka", 14 } } },
		{ mur = { { "kaktus", 5 }, { "beczulek", 4 }, { "opuncja", 3 } }, luz = { { "sucharek", 8 } } },
		{ tyl = { "wiatrnia" }, mur = { { "wiatrowskaz", 4 }, { "tabliczka", 1 }, { "siodlo", 1 } } },
	},
}

-- ---------- potwory ----------
L.T = {
	p1tobol = { n = "RUNAWAY LUGGAGE", hp = 205, exp = 46, zl = { 14, 24 }, r = .8, wys = 1.9, pas = 1.8, prog = 14, hoj = 1.3, od = 12, odr = .8, kol = { PAL.skrzynia, PAL.wieko, PAL.czer, PAP } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p1wierci", "p1otwarty", "p1zatrzas", "p1panika" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC = Bo.POC
L.KTO = {
	r = "p1skoczek p1skoczek p1skoczek p1skoczek", s = "p1jaszczur p1jaszczur", o = "p1sep p1sep", e = "p1skorpion p1skoczek", t = "p1tobol p1tobol",
	f = "p1tobol p1skoczek p1jaszczur", g = "p1skorpion p1tobol p1tobol", N = "p1lejek",
}
L.N, L.WAGA = "TOURNAMENT DUNES", { 2.9, 2.6 }
L.MO = 3.45
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p1sir", "he bows, then he spits. always in that order", { p1sir = Bo.SCENKA }, { p1sir = Bo.PADA }
L.RADA = "Wet sand dries into walls. Stand behind one up close and his own hose floods his helmet."

L.RU = Bo.RU
local RU = L.RU
function L.start(N)
	Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local RZECZY = { PAP, PAL.czer, ZL, PAL.pturkus }
	-- tobół: podbiega, przysiada, otwiera wieko i strzela tym, co ma w środku, potem łapie oddech; mocno pobity ucieka zygzakiem
	function RU.p1tobol(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1wierci" then
			if not w.bum then
				w.bum = true w.rot = G.kat(dx + G.zx(w, .7), dy + G.zy(w, .7)) G.dzwiek("g_p1brzek", .5, 1.4)
				for i = -1, 1 do Be.pas(w.x, w.y, w.rot + i * 24, 7.5, .42, .62, 0, w, nil, { od = .8 }) end
			end
			if w.t > .62 then
				w.bum = nil nowyStan(w, "p1otwarty") G.dzwiek("g_pop", .8, 1.1)
				for i = -1, 1 do local u, v = G.kier(w.rot + i * 24) table.insert(poc, { typ = i == 0 and "p1czaj" or "p1sand", x = w.x + u, y = w.y + v, z = .9, vx = u * 11, vy = v * 11, t = 0, dl = .68, r = .75, dmg = sila(w, 13, 17), kto = w }) end
				sypnij(w.x, w.y, .6, 5, RZECZY, 6)
			end
		elseif w.stan == "p1otwarty" then if w.t > .4 then nowyStan(w, "p1zatrzas") G.dzwiek("drewno", .7, 1.5) end
		elseif w.stan == "p1zatrzas" then
			if w.t > 1.5 then w.odp = los(.8, 1.5) if w.hp < w.mhp * .45 and not w.ucieka then w.ucieka = true nowyStan(w, "p1panika") G.dzwiek("g_piskK", .6, 1.4) else nowyStan(w, "stoi") end end
		elseif w.stan == "p1panika" then
			local a = G.kat(-dx, -dy) + sin(w.t * 6) * 55 local u, v = G.kier(a)
			obrot(w, a, 600 * dt) G.rusz(w, u * 8.4 * dt, v * 8.4 * dt) w.faza += dt * 20
			if g:NextNumber() < dt * 7 then sypnij(w.x, w.y, .4, 1, RZECZY, 5) end
			if w.t > 1.9 then nowyStan(w, "stoi") w.odp = 0 end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 6.4 and w.odp <= 0 then w.bum = nil nowyStan(w, "p1wierci") return end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 6.4, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local f = st == "idzie" and 4 + floor(w.faza) % 8 or st == "p1panika" and 4 + floor(t * 20) % 8 or st == "p1wierci" and 12 + floor(t * 16) % 2 or st == "p1otwarty" and (t < .1 and 14 or 15) or st == "p1zatrzas" and 16 + floor(t * 5) % 2 or floor(czas * 4 + w.x) % 4
	return duszek(`p1tobol{r}{f}`, W.tobol, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 17 do table.insert(l, function() duszek(`p1tobol{r}{f}`, W.tobol, r * 22.5, f) end) end end
	Bo.zadania(l, duszek)
end
L.krok, L.podloga, L.czysc, L.duszki = Bo.krok, Bo.podloga, Bo.czysc, Bo.cialo

-- ---------- kot z zadaniem: giermek, którego rycerz zwolnił ----------
L.MOWA = {
	kot = "p1giermek", n = "SQUIRE BISCUIT",
	nowe = "I serve SIR SPITSALOT!\nServed. He fired me.\nHe kept my lunchbox!", ma = "Blue box, red cross.\nSomewhere on the dunes.\nThe tuna is still good.", gotowe = "My sandwich! Unspat!\nTake this. A knight\nmust look the part.", koniec = "New plan: I will serve\nsomeone shorter.\nAnd much, much drier.",
	ile = function() return require(script.Parent.Kampania).st.p1sniad and 1 or 0 end, trzeba = 1, zl = 3900, exp = 2800,
	rzecz = { k = "p1sniad", tab = "BISCUIT'S LUNCHBOX", n = "LUNCHBOX FOUND", m = W.sniad }, nag = "helms", jak = 4,
}
L.RADAK = "The lunchbox lies in the sand, away from the caravan trail."
L.KOT = { "p1giermek", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.pindygoj, n = PAL.pindygo, b = PAL.skora, szal = PAL.czer },
		-- tunika w pola, pas i za duży miecz z drewna na plecach
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 1.9, -3.3, .6, 3.6, .7, 3.4, q > 0 and PAP or PAL.pindygoj) b:m(q * 1.9, -3.3, 4, 3.6, .7, 3.4, q > 0 and PAL.pindygoj or PAP) end b:m(0, -3.5, 0, 7.6, .8, 1.3, PAL.skora) b:m(0, -4, .1, 1.6, .4, 1.1, ZL) local m = b:at(0, .4, .1, 0, 1, 0, 28) m:m(0, 0, -3, 2, 1.2, 13, PAL.wieko) m:m(0, 0, 9, 5.4, 1.4, 1.2, PAL.pien) m:m(0, 0, 10, 1.4, 1.4, 3, PAL.skora) end,
		-- garnek zamiast hełmu i jedno pióro
		glowa = function(h) h:m(0, .2, 9, 13.4, 11.6, 1.2, PAL.stalj) h:m(0, .2, 10.2, 12.4, 10.6, 4, PAL.stal) h:m(0, .2, 14.2, 10.4, 8.6, 1, PAL.stalj) h:m(0, 6.4, 10.6, 1.6, 4.4, 1.2, PAL.latarnia) h:m(0, 8.8, 10.4, 2, 1.4, 1.6, PAL.latarnia) h:m(-3, -5.3, 11.6, 1.2, .4, .8, INK) h:at(.3, .2, 1.5, 0, 1, -20, 12):m(0, 0, 0, 1.6, .8, 6, PAL.czer) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	dzwieki = {
		g_p1wiel = { { { 9113666460, 0, .9, .8, 1.8 } }, { { 9125423531, 0, .9, .8, 1.8 } }, { { 9125423413, 0, .9, .8, 1.8 } } }, -- obrażony wielbłąd
		g_p1ptui = { { { 9125892982, 0, .9, 1.3, .8 }, { 9119668796, 0, .5, .8 } }, { { 9125892884, 0, .9, 1.2, .8 }, { 9119668788, 0, .5, .8 } } }, -- pluje
		g_p1plask = { { { 9125892884, 0, .8, .7, 1 }, { 9119477468, 0, .4, 1.3 } }, { { 9125892982, 0, .8, .7, 1 }, { 9120585530, 0, .4, 1.4 } } },
		g_p1siorb = { { { 9120736369, 0, .9, .8, 1.8 } }, { { 9120735678, 0, .9, .8, 1.8 } } }, -- wciąga wodę
		g_p1waz = { { { 9119677305, 0, .8, 1.15, 4 } }, { { 9119677135, 0, .8, 1.15, 4 } } }, -- leje
		g_p1chlup = { { { 9120585252, 0, .9, 1.1, 1.6 } }, { { 9120589559, 0, .9, 1.1, 1.6 } } },
		g_p1pierd = { { { 9120003207, 0, .9, .6, 1 } }, { { 9120003461, 0, .9, .6, 1 } } }, -- siadł
		g_p1brzek = { { { 9116683954, 0, .4, 1.4, .7 }, { 9113860586, 0, .3, 1, .6 } }, { { 9116886322, 0, .4, 1.4, .7 }, { 9113860767, 0, .3, 1, .6 } } }, -- garnki w tobołach
		g_p1psik = { { { 9114554949, 0, .7, .8, .5 }, { 9125892982, .06, .8, .8, .8 } } },
	},
	P = { p1tobol = { cz = { "g_p1brzek", .35, 1.2 }, at = { "g_p1brzek", .8, 1 }, st = { p1panika = { "g_piskK", .7, 1.5 } } } },
	B = {
		p1sir = {
			ryczy = { "g_p1wiel", 1.4, .75 }, p1plu = { "g_slina", .8, .7 }, p1pije = { "g_babelki", .8, .7 }, p1tylem = { "g_p1wiel", .8, 1.2 }, p1trzesie = { "g_p1brzek", 1.2, .9 },
			p1apsik = { "g_wdech", .8, 1.2 }, p1buduje = { "g_kamien", .8, 1.1 }, p1zalany = { "g_babelki", 1.2, .9 }, p1gruz = { "g_p1wiel", .9, .6 }, p1zadek = { "g_p1wiel", .8, .9 }, oglusz = { "g_p1wiel", .9, .65 },
		},
	},
	petla = { 9114057104, .35 },
}
return L
