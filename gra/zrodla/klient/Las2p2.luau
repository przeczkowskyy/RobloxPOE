--!native
--!optimize 2
-- Bagno, poziom 2: moczary latarń. Krzywe latarnie morskie, wraki kutrów, szkielety ryb i sznury światełek; po błocie chodzą bokiem kraby z latarnią zamiast muszli (LAMP CRAB). Boss: Las2p2b.luau.
-- Czego tu nie ma, bierze się z Las2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las2p2b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	c = "l2pkrab l2pkrab l2pkrab", d = "l2pkrab l2pkrab l2kijanka l2kijanka", s = "l2komar l2komar l2komar", r = "l2kijanka l2kijanka l2kijanka l2kijanka", g = "l2kloda l2pkrab", b = "l2mul l2pkrab",
	p = "l2waz l2waz", o = "l2zaba l2zaba", e = "l2zaba l2komar l2komar", f = "l2kloda l2kloda", N = "l2skrzek",
}
L.N = "LANTERN MIRE"
L.BOSS, L.WEJ, L.SCENKI = "l2pjack", "do not follow the light. it has teeth", { l2pjack = Bo.SCENKA }
L.SMIERC = { l2pjack = Bo.PADA }
L.RADA = "In the fog trust only the light that never blinks. Before the flash, turn your back!"

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 11 do table.insert(l, function() duszek(`l2pkrab{r}{f}`, Bo.krab, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "kis", 4 }, { "zarzuca", 2 }, { "blysk", 4 }, { "oglusz", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l2pjack{q[1]}{r}{f}10`, Bo.jack, r * 22.5, q[1], f, 1) end) end end end
end

-- ---------- mapa ----------
L.ODC = { PAL.niebc, .16 }
L.LOSUJ = { gr = { c = 5, d = 4, s = 4, r = 2, g = 3, b = 3, p = 2, o = 2, e = 2, f = 1 }, ile = 35, N = 2, staw = 4, jez = 1, bagno = 11 }
L.KRAJ = {
	-- odpływ: pasy mułu i kałuże; na arenie róża wiatrów ze starych kamieni
	zie = function(x, y, q)
		if q.r then
			if q.r > 20.6 then return "l2lisc", 0 end
			local a = math.deg(math.atan2(q.dy, q.dx)) % 90
			local gw = 2.2 + 6.4 * (1 - math.min(1, math.min(a, 90 - a) / 26))
			if q.r < gw and q.r > 1.1 then return a < 45 and "skala" or "mrokj", 1 end
			if q.r > 10.4 and q.r < 11.5 or q.r > 12.2 and q.r < 12.9 then return "skala", 1 end
			if q.r > 13.4 and q.s < -.55 then return q.los() < .15 and "l2wodaj" or "l2woda", 0 end
			return sin(q.dy * .9 + q.dx * .25 + q.s * 2) > .45 and "l2blotoc" or "l2bloto", 1
		end
		if q.sz < 1.6 or q.mokro then return q.los() < .3 and "l2blotoc" or "l2bloto", 1 end
		if q.rd and (q.rd < 2.8 or q.rd > 11 and q.rd < 12.2) then return "skala", 1 end
		if q.s > .5 then return sin(y * .9 + x * .25) > 0 and "l2blotoc" or "l2bloto", 1 end
		if q.s < -.66 and q.sz > 3 then return "l2woda", 0 end
		return q.s < -.2 and "l2lisc" or q.k == 1 and "l2trawac" or "l2liscc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "l2liscc" or "drzewo7" end,
	sciany = { { "kamien", 12, 6 }, { "krzak", 6, 6 }, { "slupL", 14, 10 }, { "siecR", 8, 10 }, { "rybosc", 7, 11 }, { "beczka", 6, 10 }, { "skrzynka", 6, 10 }, { "kotwica", 5, 13 }, { "lampa", 10, 14 } },
	luz = { { "turzyca", 100, 1.5 }, { "palki", 40, 1.8 }, { "ognik", 26, 6 }, { "paproc", 14, 2 } },
	jezioro = { "wrak", "lodka" },
	arena = { tyl = { "latarnik", "wrak" }, mur = { { "slupL", 5 }, { "rybosc", 3 }, { "siecR", 3 }, { "beczka", 3 }, { "kotwica", 2 } }, luz = { { "turzyca", 10 } } },
	duza = { tyl = { "latarnik" }, mur = { { "slupL", 3 }, { "beczka", 2 }, { "skrzynka", 2 } }, luz = { { "ognik", 4 } } },
	tematy = {
		{ tyl = { "wrak" }, mur = { { "kotwica", 1 }, { "beczka", 2 }, { "skrzynka", 2 } } },
		{ tyl = { "latarnik" }, mur = { { "slupL", 2 } } },
		{ mur = { { "rybosc", 4 } }, luz = { { "turzyca", 14 } } },
		{ mur = { { "siecR", 3 }, { "beczka", 2 }, { "stojak", 1 } } },
		{ mur = { { "slupL", 4 } }, luz = { { "ognik", 8 }, { "palki", 8 } } },
		{ tyl = { "chatka" }, mur = { { "stojak", 1 }, { "skrzynka", 2 } } },
	},
}

-- ---------- zadanie od kota ----------
-- żarówka z latarni morskiej: szklana bańka w mosiężnym gwincie
local function zarowka(f)
	local o = R.model(35, 1.5)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	kr(o, 0, 0, z, 3, 2.6, PAL.stal) kr(o, 0, 0, z + .5, 3.4, .5, PAL.latarnia) kr(o, 0, 0, z + 1.5, 3.4, .5, PAL.latarnia) kr(o, 0, 0, z + 2.6, 4, .8, PAL.zlotoc)
	kr(o, 0, 0, z + 3.4, 5, 1.4, PAL.oslonaj) kr(o, 0, 0, z + 4.8, 6.6, 3.4, f % 2 == 0 and PAL.blyskj or PAL.oslonaj) kr(o, 0, 0, z + 8.2, 4.8, 1.2, PAL.oslonaj) o:m(-1.8, -3, z + 5.6, .8, .6, 2, PAP) o:m(0, -3.3, z + 5, 1.6, .4, 1.8, PAL.zloto)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 7.4, sin(a) * 7.4, z + 5 + (i + f) % 2 * 2, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l2platarnik", n = "KEEPER BARNABY",
	nowe = "Forty years I kept light.\nThen the light kept me.\nFind my spare bulb?", ma = "The bulb rolled off\nto a side glade.\nIt still glows a bit.", gotowe = "Click. Beautiful!\nNow ships can see where\nthey are sinking.", koniec = "Never trust a lantern\nwith a smile.",
	ile = function() return require(script.Parent.Kampania).st.l2p2zar and 1 or 0 end, trzeba = 1, zl = 2300, exp = 1400,
	rzecz = { k = "l2p2zar", tab = "LIGHTHOUSE BULB", n = "BULB FOUND", m = zarowka }, nag = "piere", jak = 4,
}
L.RADAK = "The bulb glows on one of the side glades."
L.KOT = { "l2platarnik", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.niebc, n = PAL.latarnia, b = INK, szal = PAL.krem },
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 1.4, -3.3, 3.4, .9, .5, .9, PAL.zloto) b:m(q * 1.4, -3.3, 1, .9, .5, .9, PAL.zloto) end b:m(0, -3.1, -.4, .6, .5, 6, PAL.latarnia) end,
		-- czapka kapitańska, siwa broda i fajka
		glowa = function(h) h:m(0, .6, 10.2, 13.6, 11.6, 2, PAL.niebc) h:m(0, .8, 12, 14.6, 12.4, 2, PAP) h:m(0, -6.4, 10, 8.6, 2.4, .8, INK) h:m(0, -5.8, 11, 2.4, .8, 1.8, PAL.zloto)
			for i = -2, 2 do h:m(i * 2, -6.2, -1.6 - (2 - abs(i)) * .8, 2.1, 1.2, 3 + (2 - abs(i)) * .8, PAP) end h:m(3.8, -7.6, .9, .8, 3, .8, PAL.pien) h:m(3.8, -9, .9, 1.7, 1.7, 2, PAL.skora) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l2pkrab = { cz = { "g_nozki", .4, 1.2 }, at = { "g_trzask", .5, 1.6 }, st = { l2pzar = { "puszka", .6, 1.3 } } } },
	B = { l2pjack = { ryczy = { "g_upior", 1.4, .6 }, scena = { "g_wiatr", .8, .7 }, l2pkis = { "g_aligator", .8, 1.1 }, l2pmgla = { "g_smiechM", 1.1, .7 }, l2phak = { "g_turla", .8, 1.4 }, l2pblys = { "g_prad", .8, 1.1 }, l2pmors = { "g_zebatka", 1, .9 }, l2pgwiz = { "g_piskK", 1, 1.6 }, oglusz = { "g_aligator", 1, 1.4 } } },
}
return L
