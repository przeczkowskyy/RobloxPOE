--!native
--!optimize 2
-- Grzybowy wąwóz, poziom 2: sprężyste kapelusze. Trampoliny z grzybów, trybuny, worki treningowe i ring pod gołym niebem; na polanach trenują ślimaki bokserzy (SLUGGER). Bossowie: Las4p2b.luau.
-- Czego tu nie ma, bierze się z Las4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las4p2b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	b = "l4pslug l4pslug l4pslug", c = "l4pslug l4pslug l4cma", k = "l4kret l4kret l4pslug", g = "l4pslug l4pufek l4pufek l4pufek", p = "l4plujka l4pslug l4pufek l4pufek", s = "l4slimak l4slimak l4pslug", r = "l4pufek l4pufek l4pufek l4pufek", N = "l4grzybnia",
}
L.N = "BOUNCY CAPS"
L.BOSS, L.WEJ, L.SCENKI = "l4ppuff", "round one. one of them is heavy, one of them is fast", { l4ppuff = Bo.SCENKA }
L.SMIERC = { l4ppuff = Bo.PADA }
L.RADA = "They share one life, so hit the closer one. When Puff's belly glows, hop on it and land on his brother."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 12 do table.insert(l, function() duszek(`l4pslug{r}{f}`, Bo.slug, r * 22.5, f) end) end end
	for r = 0, 15 do
		for _, q in { { "stoi", 4 }, { "idzie", 4 }, { "wdech", 3 }, { "brzuch", 1 }, { "lezy", 5 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l4ppuff{q[1]}{r}{f}`, Bo.puff, r * 22.5, q[1], f) end) end end
		for _, q in { { "stoi", 4 }, { "idzie", 4 }, { "kop", 6 }, { "salto", 4 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l4pchamp{q[1]}{r}{f}`, Bo.champ, r * 22.5, q[1], f) end) end end
	end
end

-- ---------- mapa ----------
L.ODC = { PAL.niebc, .1 }
L.LOSUJ = { gr = { b = 6, c = 3, k = 3, g = 4, p = 3, s = 3, r = 3 }, ile = 35, N = 2, staw = 1 }
L.KRAJ = {
	-- ścieżki w pasy jak bieżnia; arena to kwadratowy ring: mata, narożniki i kółko na środku
	zie = function(x, y, q)
		if q.r then
			local a, b = abs(floor(q.dx + .5)), abs(floor(q.dy + .5)) local m = math.max(a, b)
			if m <= 14 then
				if m >= 13 then return "l4psukc", 1 elseif m == 11 then return "krem", 1 end
				if q.r > 5.4 and q.r < 6.6 or q.r < 1.6 then return "krem", 1 elseif q.r < 2.7 then return "l4psukc", 1 end
				return (floor(q.dx + .5) // 3 + floor(q.dy + .5) // 3) % 2 == 0 and "l4tur" or "l4turc", 1
			end
			if q.r > 20.4 and q.r < 21.4 then return "l4trz", 1 end
			return q.r < 20.4 and "l4kap" or q.k == 1 and "l4zie" or "l4ziec", q.r < 20.4 and 1 or 0
		end
		if q.sz < 1.7 then return floor(x + y) % 4 < 2 and "l4ppod" or "l4ppodc", 1 end
		if q.rd and (q.rd > 10.4 and q.rd < 11.6 or q.rd < 2.2) then return "l4trz", 1 end
		if q.rd and q.rd < 3.4 then return "l4ppod", 1 end
		if q.s > .42 then return q.k == 1 and "l4tur" or "l4turc", 0 end
		return q.k == 1 and "l4zie" or "l4ziec", 0
	end,
	spod = function(_, _, q) return q.s > .3 and "l4kap" or q.k == 1 and "l4turc" or "l4las" end,
	sciany = { { "kamien", 9, 6 }, { "krysztal", 7, 8 }, { "grzyby", 22, 5 }, { "worekT", 8, 11 }, { "trampolina", 14, 9 }, { "hantle", 9, 9 }, { "trybuna", 5, 15 }, { "lampa", 6, 13 } },
	luz = { { "grzybek", 90, 1.6 }, { "paproc", 60, 1.8 } },
	jezioro = {},
	arena = { tyl = { "lukR" }, mur = { { "trybuna", 6 }, { "gongR", 1 }, { "worekT", 2 }, { "puchar", 1 } }, krag = { { "naroznik", 19.8, 4 } } },
	duza = { mur = { { "trybuna", 2 }, { "trampolina", 4 }, { "puchar", 1 } }, luz = { { "grzybek", 8 } } },
	tematy = {
		{ mur = { { "trampolina", 5 } }, luz = { { "grzybek", 8 } } },
		{ mur = { { "worekT", 3 }, { "hantle", 2 } } },
		{ tyl = { "olbrzym" }, mur = { { "trampolina", 3 } }, luz = { { "grzybek", 12 } } },
		{ mur = { { "trybuna", 2 }, { "gongR", 1 } } },
		{ tyl = { "misa" }, mur = { { "krysztal", 3 }, { "hantle", 1 } }, luz = { { "paproc", 8 } } },
		{ mur = { { "puchar", 1 }, { "worekT", 1 }, { "trampolina", 2 } } },
	},
}

-- ---------- zadanie od kota ----------
-- gwizdek trenera na sznurku
local function gwizdek(f)
	local o = R.model(35, 1.6)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1] + 1
	kr(o, 0, 1.4, z, 5, 4, PAL.stalj) o:m(0, -2.6, z + 2.2, 2.6, 5, 1.8, PAL.stalj) o:m(0, -5.2, z + 2, 2.8, .8, 2.2, PAL.stal) o:m(0, -1.2, z + 3.9, 1.6, 1.4, .4, INK) kr(o, 0, 1.4, z + .8, 5.2, .9, PAL.l4mag) o:m(0, 4.4, z + 2.4, .8, 1.6, 1.6, PAL.zloto)
	for i = 0, 5 do local a = i * .5 o:m(sin(a) * 2.6, 5.4 + cos(a) * 1.6, z + 2 - i * .5, .9, .9, .9, i % 2 == 0 and PAL.l4blask or PAP) end
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 6.8, sin(a) * 6.8, z + 2 + (i + f) % 2 * 2, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l4ptrener", n = "COACH LEFTY",
	nowe = "Those two never\nlisten to me.\nThey hid my whistle!", ma = "No whistle, no rules.\nFind it before\nround two.", gotowe = "My whistle! TWEEET!\nThat felt good.\nHere, you earned it.", koniec = "Hop on the belly.\nLand on the brother.\nThat is the plan.",
	ile = function() return require(script.Parent.Kampania).st.l4p2gwi and 1 or 0 end, trzeba = 1, zl = 3000, exp = 1800,
	rzecz = { k = "l4p2gwi", tab = "COACH'S WHISTLE", n = "WHISTLE FOUND", m = gwizdek }, nag = "butyz", jak = 4,
}
L.RADAK = "Something shiny on a string lies on one of the side glades."
L.KOT = { "l4ptrener", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.l4psuk, n = PAL.l4psuk, b = PAP, szal = PAP },
		-- dres z lampasami, ręcznik na szyi
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 3.4, -1, -1, .6, 4.4, 6, PAP) b:m(q * 2.4, -3, 2, 1.8, 1, 4.2, PAP) b:m(q * 2.4, -3.2, 2.6, 1.9, .9, .7, PAL.l4mag) end b:m(0, -3.4, 0, .6, .5, 5.4, PAL.stalj) end,
		-- opaska na czoło i siwe brwi
		glowa = function(h) h:m(0, 0, 7.4, 11.4, 9.4, 1.7, PAL.l4mag) h:m(0, -4.8, 7.7, 2.4, .5, 1.1, PAP) for q = -1, 1, 2 do h:m(q * 2.6, -5.2, 6.2, 2.8, .7, .9, PAP) end end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l4pslug = { cz = { "g_slina", .3, 1.4 }, at = { "rzut", .5, 1.5 }, st = { l4phak = { "zryw", .5, 1.2 } } } },
	B = { l4ppuff = { ryczy = { "g_smiechM", 1.1, 1.2 }, scena = { "g_smiechM", .6, 1.4 }, l4pkomb = { "g_wdech", .7, 1 }, l4ppilk = { "g_smiechM", .8, 1.3 }, l4pklot = { "g_miech", .9, 1.2 }, oglusz = { "g_piskK", 1, .8 } } },
}
return L
