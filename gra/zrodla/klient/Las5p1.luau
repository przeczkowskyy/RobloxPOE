--!native
--!optimize 2
-- Serce lasu, poziom 1: aleja menhirów. Kamienne bramy, głowy wystające z ziemi, dolmeny i kręgle wielkości psa; między głazami siedzą kamienne homary (ROCK LOBSTER). Boss: Las5p1b.luau.
-- Czego tu nie ma, bierze się z Las5.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las5p1b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	h = "l5phomar l5phomar l5phomar", c = "l5phomar l5phomar l5duch l5duch", s = "l5posag l5posag l5phomar", r = "l5duch l5duch l5duch l5duch", o = "l5korzen l5korzen l5phomar", b = "l5drzewiec l5phomar", p = "l5dzialo l5phomar l5duch", N = "l5totem",
}
L.N = "MENHIR ROW"
L.BOSS, L.WEJ, L.SCENKI = "l5pgolem", "he has not moved for a thousand years. until now", { l5pgolem = Bo.SCENKA }
L.SMIERC = { l5pgolem = Bo.PADA }
L.RADA = "Without his head he cannot see you. During the dominoes, hit the glowing stone and it will fall on him."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 10 do table.insert(l, function() duszek(`l5phom{r}{f}`, Bo.homar, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 4 }, { "zdejmuje", 1 }, { "zamach", 1 }, { "puszcza", 1 }, { "maca", 4 }, { "tupie", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l5pgol{q[1]}{r}{f}00`, Bo.golem, r * 22.5, q[1], f, 0, false) end) end end end
	for r = 0, 15 do for f = 0, 8 do table.insert(l, function() duszek(`l5pglo{r}{f}`, Bo.glowa, r * 22.5, f) end) end end
end

-- ---------- mapa ----------
L.ODC = { PAL.zimnoj, .12 }
L.LOSUJ = { gr = { h = 6, c = 4, s = 3, r = 4, o = 3, b = 2, p = 3 }, ile = 34, N = 2, staw = 1, boss = "M", duze = "EAE" }
L.KRAJ = {
	-- ścieżki z płyt; arena to wielka tarcza słońca ułożona z kamieni, z torem, po którym stają menhiry
	zie = function(x, y, q)
		if q.r then
			if q.r > 19.6 and q.r < 21.2 then return (floor(q.dx + .5) + floor(q.dy + .5)) % 4 < 2 and "skalaj" or "skala", 1 end
			if q.r > 21.2 then return q.k == 1 and "l5ziem" or "l5ziemc", 0 end
			if q.r < 1.7 then return "krem", 1 elseif q.r < 3 then return "l5zlo", 1 end
			if q.r > 7.9 and q.r < 9.3 then return "skalaj", 1 end
			local a = math.deg(math.atan2(q.dy, q.dx)) % 45
			if q.r > 10.4 and q.r < 17 and math.min(a, 45 - a) * q.r < 62 then return "l5sciez", 1 end
			if q.r > 17.4 and q.r < 18.4 then return "l5sciez", 1 end
			return q.k == 1 and "l5ziem" or "l5ziemc", 0
		end
		if q.sz < 1.9 then return (floor(x) % 3 == 0 or floor(y) % 3 == 0) and "l5ziemc" or "skalaj", 1 end
		if q.rd and (q.rd < 2 or q.rd > 9 and q.rd < 10.2) then return "l5sciez", 1 end
		if q.s > .5 then return q.k == 1 and "l5lisj" or "l5ziemc", 0 end
		if q.s < -.55 then return q.k == 1 and "l5zlo" or "l5ziem", 0 end
		return q.k == 1 and "l5ziem" or "l5ziemc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "l5sciol" or "l5sciolc" end,
	sciany = { { "kamien", 14, 6 }, { "krzew", 14, 6 }, { "wezel", 6, 9 }, { "menhirR", 26, 6 }, { "kopczyk", 12, 8 }, { "glowaM", 7, 12 }, { "trylit", 6, 13 }, { "lampa", 5, 14 } },
	luz = { { "liscie", 120, 1.5 }, { "grzybek", 40, 2 }, { "runa", 14, 4 } },
	jezioro = {},
	arena = { tyl = { "kragT" }, mur = { { "menhirR", 9 }, { "trylit", 3 }, { "glowaM", 2 }, { "dolmen", 1 } }, luz = { { "liscie", 10 } } },
	duza = { mur = { { "trylit", 3 }, { "menhirR", 5 } }, luz = { { "runa", 5 }, { "liscie", 10 } } },
	tematy = {
		{ mur = { { "menhirR", 6 } }, luz = { { "runa", 4 } } },
		{ mur = { { "kregle", 2 }, { "kopczyk", 2 } } },
		{ mur = { { "glowaM", 3 }, { "krzew", 2 } }, luz = { { "liscie", 8 } } },
		{ mur = { { "dolmen", 1 }, { "misa", 2 }, { "menhirR", 2 } }, luz = { { "runa", 3 } } },
		{ tyl = { "gniazdo" }, mur = { { "wezel", 2 }, { "kopczyk", 2 } } },
		{ mur = { { "trylit", 2 }, { "ruina", 2 } }, luz = { { "liscie", 8 } } },
	},
}

-- ---------- zadanie od kota ----------
-- kamienna kula do kręgli z trzema dziurkami
local function kulka(f)
	local o = R.model(35, 1.6)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	kr(o, 0, 0, z, 5.6, 1.6, PAL.fioletc) kr(o, 0, 0, z + 1.5, 7.6, 4, PAL.fiolet) kr(o, 0, 0, z + 5.4, 5.6, 1.5, PAL.fiolet) kr(o, 0, 0, z + 6.8, 3, .5, PAL.fioletj)
	for i = 0, 2 do o:m(({ -1, 1, 0 })[i + 1], ({ -1.6, -1.6, .2 })[i + 1], z + 6.6, 1.1, 1.1, .9, INK) end o:m(0, -3.8, z + 2.6, 2.6, .5, 1.2, PAL.blyskj)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 6.6, sin(a) * 6.6, z + 2 + (i + f) % 2 * 3, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l5pkregle", n = "GRANNY STRIKE",
	nowe = "Bowling on Sundays!\nThen that big rock\nstole my ball.", ma = "It is purple.\nThree holes.\nVery good at rolling.", gotowe = "Come to granny!\nNot you, the ball.\nHere, a new helmet.", koniec = "He throws his own\nhead, you know.\nNice form, though.",
	ile = function() return require(script.Parent.Kampania).st.l5p1kul and 1 or 0 end, trzeba = 1, zl = 3200, exp = 1900,
	rzecz = { k = "l5p1kul", tab = "BOWLING BALL", n = "BALL FOUND", m = kulka }, nag = "helmz", jak = 4,
}
L.RADAK = "A purple ball rolled off to one of the side glades."
L.KOT = { "l5pkregle", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.niebj, n = PAL.fioletc, b = PAP, szal = PAL.niebj },
		-- koszulka klubu kręglarskiego z numerem i korale
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 3.6, -1, .4, .7, 4.6, 4.8, PAP) end b:m(1.6, -3.3, 2.2, 1.8, .5, 2, PAP) b:m(1.6, -3.6, 2.6, .8, .3, 1.2, PAL.fiolet) for i = -2, 2 do b:m(i * 1.3, -3.5 + abs(i) * .4, 5 + abs(i) * .5, 1.1, 1.1, 1.1, i % 2 == 0 and PAP or PAL.unikj) end end,
		-- siwy kok i okulary na łańcuszku
		glowa = function(h) kr(h, 0, 2.4, 9, 5.6, 2.6, PAP) kr(h, 0, 2.6, 11.4, 3.6, 1.6, PAP) h:m(3, 2.4, 11, 3.4, .6, .6, PAL.fiolet) for q = -1, 1, 2 do h:m(q * 2.4, -6.7, 2.6, 3, .4, .5, PAL.unik) h:m(q * 2.4, -6.7, 5.2, 3, .4, .5, PAL.unik) h:m(q * 3.9, -6.7, 2.6, .5, .4, 3, PAL.unik) h:m(q * 1, -6.7, 2.6, .5, .4, 3, PAL.unik) end h:m(0, -6.7, 4, 1.6, .4, .5, PAL.unik) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l5phomar = { cz = { "g_nozki", .3, .8 }, at = { "g_trzask", .5, 1.2 }, st = { l5pogon = { "zryw", .5, 1.3 } } } },
	B = { l5pgolem = { ryczy = { "g_goliat", 1.2, .9 }, scena = { "g_kamien", .6, 1.2 }, l5pkula = { "g_kamien", .9, 1.1 }, l5pdsr = { "g_goliat", .9, 1.2 }, l5pskl = { "rozpad", .9, .8 }, l5prun = { "g_portal", .7, 1.1 }, l5prek = { "g_goliat", .9, 1.3 }, l5porb = { "g_goliat", 1.1, .7 }, oglusz = { "g_goliat", .9, .6 } } },
}
return L
