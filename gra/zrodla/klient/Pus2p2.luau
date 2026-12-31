--!native
--!optimize 2
-- Kraina pustyni 2, poziom 2: wąwóz czterdziestu dzbanów, kryjówka rozbójników o zmierzchu: skalne drzwi, kopce złota, posągi kotów i dzbany większe od kota. Nowy potwór: HOT TEAPOT, imbryk na złotych łapkach.
-- Boss ALLEY BABA: walka w Pus2p2b.luau, wygląd w Pus2p2c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus2p2b)
local W = Bo.W
local L = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local g = Random.new()
local PAP, ZL, INK = PAL.papier, PAL.zloto, PAL.tusz

-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { i = 5, c = 4, e = 3, o = 3, w = 3, f = 3, g = 2 }, ile = 35, N = 2, staw = 1 }
L.ODC = { PAL.p2dym, .16, .99 }
L.KRAJ = {
	-- arena: posadzka skarbca z wielkim dzbanem z mozaiki
	zie = function(x, y, q)
		if q.r then
			if q.r > 20.6 then return "p2piasc", 1 end
			if q.r > 19.4 then return q.k == 1 and "zloto" or "p2kaf", 1 end
			local u, v = (q.dx + q.dy) * .7071, (q.dx - q.dy) * .7071
			local hw = v < -7 and 0 or v < -5.8 and 2.6 or v < -4 and 1.5 or v < 6.4 and max(1.7, 4.8 - ((v - .4) / 4.2) ^ 2 * 2.4) or v < 7.4 and 2.4 or 0
			if abs(u) < hw then return v < -5.8 and "zloto" or v > -.9 and v < 1.4 and (floor(u + 20) % 2 == 0 and "zloto" or "ppurpura") or "p2kaf", 1 end
			if abs(u) < hw + 2.6 and hw > 0 and v > -5 and v < -1.4 and abs(u) > hw + 1.2 then return "p2kaf", 1 end -- ucha
			return (floor(q.dx / 3 + 50) + floor(q.dy / 3 + 50)) % 2 == 0 and "p2plyt" or "p2plytc", 1
		end
		if q.sz < 1.3 and not (q.rd and q.rd < 11) then return "p2piasc", 1 end
		return L.baza.KRAJ.zie(x, y, q)
	end,
	sciany = { { "ostaniec", 20, 6 }, { "dzbanW", 14, 7 }, { "stosDz", 10, 8 }, { "glaz", 12, 7 }, { "koksownik", 8, 11 }, { "posag", 5, 15 }, { "agawa", 8, 9 }, { "palma", 5, 12 } },
	luz = { { "trawka", 130, 1.2 }, { "skorupy", 44, 2.8 }, { "dzban", 34, 3.4 }, { "worki", 10, 8 }, { "skrzynka", 8, 8 }, { "kwiat", 20, 2.4 } },
	arena = { tyl = { "sezam" }, mur = { { "dzbanW", 6 }, { "stosDz", 4 }, { "koksownik", 4 }, { "skarb", 2 } }, luz = { { "skorupy", 6 }, { "dzban", 4 } } },
	duza = { tyl = { "posag" }, mur = { { "dzbanW", 3 }, { "skarb", 2 }, { "koksownik", 2 } }, luz = { { "skorupy", 6 }, { "dzban", 4 } } },
	tematy = {
		{ tyl = { "sezam" }, mur = { { "skarb", 2 }, { "koksownik", 2 }, { "kufer", 1 } }, luz = { { "dzban", 4 } } }, -- skalne drzwi
		{ mur = { { "dzbanW", 5 }, { "stosDz", 1 } }, luz = { { "skorupy", 8 } } }, -- kryjówka w dzbanach
		{ tyl = { "namiot" }, mur = { { "koksownik", 1 }, { "stolik", 1 }, { "worki", 2 }, { "kufer", 1 } }, luz = { { "poduszka", 4 } } }, -- obóz rozbójników
		{ mur = { { "posag", 3 }, { "koksownik", 2 } }, luz = { { "skorupy", 5 } } }, -- strażnicy
		{ mur = { { "kufer", 2 }, { "skarb", 2 }, { "ostaniec", 2 } }, luz = { { "dzban", 5 } } }, -- łup
		{ mur = { { "stosDz", 5 }, { "waga", 1 } }, luz = { { "skorupy", 8 }, { "skrzynka", 2 } } }, -- skład garncarza
	},
}

-- ---------- potwory ----------
L.T = {
	p2imbr = { n = "HOT TEAPOT", hp = 215, exp = 64, zl = { 15, 26 }, r = .9, wys = 2.5, pas = 3.8, prog = 9, hoj = 1.2, od = 20, go = 38, re = .3, glos = { "rozbicie", .5, 1.4 }, odr = .5, panc = 15, dud = true, kol = { PAL.pturkus, ZL, PAL.p2wodaj } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p2gwizda", "p2leje", "p2pusty" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.POC = Bo.POC
L.KTO = {
	i = "p2imbr p2imbr p2imbr", c = "p2krab p2krab p2imbr", e = "p2fen p2flam", o = "p2zakl p2imbr", w = "p2wiel p2imbr", f = "p2flam p2flam p2flam", g = "p2hipo", N = "p2dzban",
}
L.N, L.WAGA = "THE FORTY JARS", { 3.7, 3 }
L.MO = 3.9
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p2ali", "forty jars. guess which one bites", { p2ali = Bo.SCENKA }, { p2ali = Bo.PADA }
L.RADA = "Oil burns together, and he is not careful. Stay close when he throws jars and his own tail catches fire."

L.RU = Bo.RU
local RU = L.RU
function L.start(N)
	Bo.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, nowyStan, sila, los, sypnij = N.obrot, N.nowyStan, N.sila, N.los, N.sypnij
	local WRZ = { PAL.p2wodaj, PAL.p2woda, PAP }
	local cWR = R.u32(R.hx(PAL.p2wodaj))
	-- imbryk: przechyla się w tył, gwiżdże i leje wrzątek długim łukiem w trzy miejsca; potem jest pusty i czeka, aż się zagotuje
	function RU.p2imbr(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p2gwizda" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 380 * dt)
			elseif not w.bum then
				w.bum = true G.dzwiek("g_piskK", .5, 2) local u, v = G.kier(w.rot) local dmg = sila(w, 14, 18)
				for i = 1, 3 do Be.strefa(w.x + u * (1 + i * 2.1), w.y + v * (1 + i * 2.1), 1.25, .5 + i * .13, dmg, w, function(X, Y) sypnij(X, Y, .8, 7, WRZ, 5) G.dzwiek("g_syk", .5, 1.3 + i * .1) Be.kaluza(X, Y, 1.15, 2.2, { dmg = sila(w, 3, 4), kolor = cWR }) end) end
			end
			if w.t > .72 then
				local u, v = G.kier(w.rot) nowyStan(w, "p2leje") w.bum = nil G.dzwiek("g_p2chlup", .6, 1.4)
				for i = 1, 3 do table.insert(N.poc, { typ = "p2wrz", x = w.x + u * 1.6, y = w.y + v * 1.6, z = 1.4, X0 = w.x + u * 1.6, Y0 = w.y + v * 1.6, X = w.x + u * (1 + i * 2.1), Y = w.y + v * (1 + i * 2.1), vx = 0, vy = 0, t = 0, dl = .08 + i * .13, stoi = true, dmg = 0, kto = w }) end
			end
		elseif w.stan == "p2leje" then if w.t > .5 then nowyStan(w, "p2pusty") end
		elseif w.stan == "p2pusty" then
			local n = floor(w.t / .5) if n ~= w.bum then w.bum = n G.dzwiek("g_grzechot", .25, 1.8) end
			if w.t > 1.6 then w.bum = nil w.odp = los(.7, 1.5) nowyStan(w, "stoi") end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, 1)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 340 * dt)
			if d < 7 and w.odp <= 0 and abs(r) < 30 then w.bum = nil nowyStan(w, "p2gwizda") return end
			if d > 6 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) elseif d < 3.4 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 3.6, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r)
	if Bo.T[w.typ] then return Bo.rysuj(w, duszek, czas, r) end
	local st, t = w.stan, w.t
	local f = st == "idzie" and floor(w.faza or 0) % 8 or st == "p2gwizda" and 8 or st == "p2leje" and 9 or st == "p2pusty" and 10 + floor(t * 7) % 2 or 0
	return duszek(`p2imb{r}{f}`, W.imbryk, r * 22.5, f)
end
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 11 do table.insert(l, function() duszek(`p2imb{r}{f}`, W.imbryk, r * 22.5, f) end) end end
	Bo.zadania(l, duszek)
end
local Be = nil
function L.krok(dt)
	L.baza.pociski(dt) Bo.krok(dt)
	Be = Be or require(script.Parent.Bestie)
	for _, p in Be.poc do if p.typ == "p2wrz" and p.X0 then local e = min(1, p.t / p.dl) p.x, p.y, p.z = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, 1.4 * (1 - e) + sin(e * pi) * 1.3 end end
end
function L.podloga(ekran, O) L.baza.balony(ekran, O) Bo.podloga(ekran, O) end
L.czysc, L.duszki, L.zginal = Bo.czysc, Bo.cialo, Bo.zginal

-- ---------- kot z zadaniem: rachmistrz, który liczy dzbany i zawsze gubi ostatni ----------
L.MOWA = {
	kot = "p2licznik", n = "COUNTING CLARENCE",
	nowe = "Thirty-eight, thirty-nine...\nWHERE IS FORTY?!\nI have not slept in a week.", ma = "Shh, I am counting!\nLook for the lid.\nOne, two, thr... argh.", gotowe = "FORTY! That is all of them!\nTake this. I am going\nto bed for a month.", koniec = "Zzz...\n...forty-one?!\nWHO PUT THAT THERE?",
	ile = function() return require(script.Parent.Kampania).st.p2pokrywka and 1 or 0 end, trzeba = 1, zl = 4600, exp = 3200,
	rzecz = { k = "p2pokrywka", tab = "LID NUMBER FORTY", n = "LID FOUND", m = W.pokrywka }, nag = "reces", jak = 4,
}
L.RADAK = "The fortieth lid rolled off behind the big jars."
L.KOT = { "p2licznik", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.p2kafc, n = PAL.pindygo, b = PAL.skora, szal = ZL },
		-- liczydło na brzuchu
		tulow = function(b)
			for q = -1, 1, 2 do b:m(q * 2.8, -4.2, 1, .8, .8, 5.6, PAL.pien) end for i = 0, 2 do b:m(0, -4.2, 1.8 + i * 1.7, 5.4, .4, .4, INK) for k = 0, 2 do b:m(-1.8 + k * 1.1 + (i == 1 and 1.4 or 0), -4.4, 1.4 + i * 1.7, .9, .9, 1.2, ({ PAL.czer, ZL, PAL.pturkus })[i + 1]) end end
		end,
		-- fez, podkrążone oczy, gęsie pióro za uchem
		glowa = function(h)
			h:m(0, .4, 9.4, 6.4, 6.4, 1.2, PAL.czer) h:m(0, .4, 10.6, 5.6, 5.6, 2.6, PAL.czer) h:m(0, .4, 13.2, 1, 1, .8, INK) h:m(2.4, -.6, 12, .6, .6, 1.8, ZL) h:m(1.2, 0, 13.2, 2.6, .5, .5, ZL)
			for q = -1, 1, 2 do h:m(q * 2.6, -5.2, 2.9, 2.4, .4, .9, PAL.p2dymj) end
			h:at(.5, 0, .8, 0, 1, 30, 14):m(0, 0, 0, .9, 1.6, 7, PAP)
		end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { p2imbr = { cz = { "g_babelki", .4, 1.5 }, at = { "g_babelki", .8, 1.2 }, st = { p2pusty = { "g_p2chich", .4, 1.7 } } }, p2nozka = { cz = { "g_nozki", .5, 1.4 } } },
	B = {
		p2ali = {
			ryczy = { "g_lew", 1.1, 1.5 }, p2wali = { "g_lew", .6, 1.9 }, p2zad = { "g_smiechK", .9, .8 }, p2chlusta = { "g_piskK", .9, 1.1 }, p2krzesze = { "g_smiechK", .8, .7 }, p2pali = { "g_piskK", 1.2, .7 }, p2haslo = { "g_lew", 1, 1.4 },
			p2gwizd = { "g_wdech", .7, 1.6 }, p2slizg = { "g_smiechK", 1.1, .9 }, p2surf = { "g_lew", .9, 1.7 }, p2krecz = { "g_piskK", .7, .8 }, oglusz = { "g_piskK", .8, .7 },
		},
	},
	petla = { 9114057104, .25 },
}
return L
