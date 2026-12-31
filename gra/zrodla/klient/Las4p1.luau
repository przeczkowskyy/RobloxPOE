--!native
--!optimize 2
-- Grzybowy wąwóz, poziom 1: migocząca sala balowa. Pałac z grzybów, żyrandole na stojakach, stoły z ponczem i lustra w lesie; w rytm poloneza pełznie gąsienica w muszce (CONGA CATERPILLAR). Boss: Las4p1b.luau.
-- Czego tu nie ma, bierze się z Las4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las4p1b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	g = "l4pgasien l4pgasien l4pgasien", h = "l4pgasien l4pgasien l4pufek l4pufek l4pufek", c = "l4cma l4cma l4pgasien", p = "l4plujka l4plujka l4pgasien", n = "l4nornica l4nornica l4nornica", s = "l4slimak l4pgasien", r = "l4pufek l4pufek l4pufek l4pufek", N = "l4grzybnia",
}
L.N = "GLIMMER BALLROOM"
L.BOSS, L.WEJ, L.SCENKI = "l4pcma", "you are late. the last guest is still dancing", { l4pcma = Bo.SCENKA }
L.SMIERC = { l4pcma = Bo.PADA }
L.RADA = "Hit a lamp to light it and run to the next one. A lamp that had time to get hot burns her wings."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 11 do table.insert(l, function() duszek(`l4pgas{r}{f}`, Bo.gas, r * 22.5, f) end) end end
	for s = 0, 3 do for f = 0, 1 do table.insert(l, function() duszek(`l4plam{s}{f}`, Bo.lampa, s, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 4 }, { "trzepot", 4 }, { "leci", 2 }, { "gasi", 4 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l4pcma{q[1]}{r}{f}1`, Bo.ksiezna, r * 22.5, q[1], f, 1) end) end end end
end

-- ---------- mapa ----------
L.ODC = { PAL.fioletj, .1 }
L.LOSUJ = { gr = { g = 6, h = 4, c = 3, p = 3, n = 3, s = 3, r = 3 }, ile = 34, N = 2, staw = 1 }
L.KRAJ = {
	-- parkiet wychodzi z lasu: jasne płyty w karo, na arenie wielka gwiazda z rozetą
	zie = function(x, y, q)
		if q.r then
			if q.r > 20 and q.r < 21.2 then return "l4trz", 1 end
			if q.r > 21.2 then return q.k == 1 and "l4zie" or "l4ziec", 0 end
			if q.r < 1.6 then return "krem", 1 elseif q.r < 2.7 then return "l4psukc", 1 end
			local a = math.deg(math.atan2(q.dy, q.dx)) % 45
			local gw = 4.6 + 9.2 * (1 - math.min(a, 45 - a) / 22.5)
			if q.r < gw then return a < 22.5 and "l4trz" or "l4kap", 1 end
			if q.r > 14.6 and q.r < 15.8 then return "l4psukc", 1 end
			return (floor(q.dx + .5) // 2 + floor(q.dy + .5) // 2) % 2 == 0 and "l4sci" or "l4zie", 1
		end
		if q.sz < 1.5 then return (floor(x) // 2 + floor(y) // 2) % 2 == 0 and "l4trz" or "l4sci", 1 end
		if q.rd and (q.rd < 3.4 or q.rd > 10.6 and q.rd < 12) then return (floor(x) + floor(y)) % 4 < 2 and "l4trz" or "l4sci", 1 end
		if q.s > .5 then return q.k == 1 and "l4tur" or "l4turc", 0 end
		return q.k == 1 and "l4zie" or "l4ziec", 0
	end,
	spod = function(_, _, q) return q.s < .3 and "l4las" or q.k == 1 and "l4turc" or "l4las" end,
	sciany = { { "kamien", 8, 6 }, { "krysztal", 10, 8 }, { "grzyby", 20, 5 }, { "kolumnaS", 14, 9 }, { "lustro", 7, 11 }, { "zyrandol", 10, 14 }, { "poncz", 5, 13 }, { "lampa", 5, 14 } },
	luz = { { "grzybek", 120, 1.4 }, { "paproc", 50, 1.9 } },
	jezioro = {},
	arena = { tyl = { "palac" }, mur = { { "kolumnaS", 6 }, { "zyrandol", 3 }, { "poncz", 2 }, { "lustro", 3 } }, krag = { { "grzybek", 18.4, 24 } } },
	duza = { mur = { { "zyrandol", 3 }, { "kolumnaS", 3 } }, luz = { { "grzybek", 8 } } },
	tematy = {
		{ tyl = { "palac" }, mur = { { "kolumnaS", 2 } } },
		{ mur = { { "poncz", 2 }, { "lustro", 1 }, { "zyrandol", 1 } } },
		{ mur = { { "pantofel", 1 }, { "kolumnaS", 3 } }, luz = { { "grzybek", 8 } } },
		{ tyl = { "olbrzym" }, mur = { { "grzyby", 4 } }, luz = { { "grzybek", 14 } } },
		{ mur = { { "kokon", 3 }, { "grzyby", 2 } }, luz = { { "paproc", 10 } } },
		{ tyl = { "misa" }, mur = { { "krysztal", 3 } }, luz = { { "paproc", 8 } } },
	},
}

-- ---------- zadanie od kota ----------
-- szklany but do pary
local function but(f)
	local o = R.model(35, 1.6)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	o:m(0, 0, z, 3, 8, .8, PAL.oslonaj) o:m(0, 3, z + .8, 3, 2.2, 3, PAP) o:m(0, 3.4, z + 3.6, 2.8, 1.4, 1.8, PAL.oslonaj) o:m(0, -2, z + .8, 3, 4, 1.6, PAL.oslonaj) o:m(0, -3, z + 1.4, 2.6, 2, 1.2, PAP) o:m(0, -2, z + 2.6, 1.6, 1.2, 1.2, PAL.l4blask) o:m(-1.2, -1, z + 1, .5, 4, 1, PAP)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 6.4, sin(a) * 6.4, z + 2 + (i + f) % 2 * 2, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l4phrabina", n = "MISS TWINKLETOES",
	nowe = "I ran at midnight.\nI lost my shoe!\nNow I walk in circles.", ma = "One glass shoe.\nSize: very small.\nDo not dance in it.", gotowe = "It fits! Of course.\nIt was mine.\nHere, for your paws.", koniec = "Next ball I wear\nrunning shoes.",
	ile = function() return require(script.Parent.Kampania).st.l4p1but and 1 or 0 end, trzeba = 1, zl = 2800, exp = 1700,
	rzecz = { k = "l4p1but", tab = "GLASS SHOE", n = "SHOE FOUND", m = but }, nag = "amus", jak = 4,
}
L.RADAK = "Something glass sparkles on one of the side glades."
L.KOT = { "l4phrabina", function(fut)
	return { fut = fut("bialy"), stroj = { t = PAL.l4mag, n = PAL.l4mag, b = PAP, szal = PAL.oslonaj },
		-- balowa spódnica i kokarda
		tulow = function(b) kr(b, 0, 0, -3.4, 9.6, 1.6, PAL.l4mag) kr(b, 0, 0, -2, 8.4, 1.8, PAL.unikj) kr(b, 0, 0, -.4, 7, 1.6, PAL.l4mag) for i = 0, 5 do local a = i * 1.05 b:m(cos(a) * 4.4, sin(a) * 4.4, -3, 1, 1, 1, PAP) end b:m(0, -3.4, 3.6, 3.4, .8, 1.4, PAL.oslonaj) b:m(0, -3.8, 3.7, 1, .7, 1.2, PAP) end,
		-- diadem i kolczyki
		glowa = function(h) for i = -2, 2 do h:m(i * 2, -4.6, 9.8, 1.4, .8, 3 - abs(i) * .6, PAL.oslonaj) end h:m(0, -4.6, 9.4, 10.4, 1, .9, PAL.zloto) h:m(0, -5, 10.6, 1.2, .5, 1.2, PAL.unik) for q = -1, 1, 2 do h:m(q * 6.4, -1, .6, 1, 1, 1.8, PAL.oslonaj) end end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l4pgasien = { cz = { "g_babelki", .3, 1.6 }, at = { "g_pop", .5, 1.2 }, st = { l4pje = { "g_brzuch", .5, 1.7 } } } },
	B = { l4pcma = { ryczy = { "g_upior", 1.1, 1.4 }, scena = { "g_skrzydelka", .7, .9 }, l4pskrz = { "g_wdech", .8, 1.4 }, l4plamp = { "g_smiechK", 1, 1.1 }, l4psukn = { "g_smiechK", .9, 1.3 }, l4pkrok = { "g_smiechK", .9, 1 }, l4ptren = { "g_skrzydelka", 1, .8 }, oglusz = { "g_piskK", 1, 1.1 } } },
}
return L
