--!native
--!optimize 2
-- Serce lasu, poziom 2: gaj zbójców. Szałasy z liści, listy gończe, tarcze strzelnicze i skrytki w pniach, a w krzakach szopy z lassem (RASCOON). Arena to wielka mapa skarbu. Boss: Las5p2b.luau.
-- Czego tu nie ma, bierze się z Las5.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las5p2b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	z = "l5pszop l5pszop l5pszop", c = "l5pszop l5pszop l5dzialo", r = "l5duch l5duch l5duch l5pszop", e = "l5jelen l5pszop l5pszop", p = "l5dzialo l5dzialo l5pszop", b = "l5drzewiec l5pszop l5pszop", o = "l5korzen l5korzen l5korzen", N = "l5totem",
}
L.N = "OUTLAW'S GROVE"
L.BOSS, L.WEJ, L.SCENKI = "l5pfoxy", "he steals from everyone and gives to himself", { l5pfoxy = Bo.SCENKA }
L.SMIERC = { l5pfoxy = Bo.PADA }
L.RADA = "Roll away from his sack or he takes your best skill. A few good hits and he drops it."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 11 do table.insert(l, function() duszek(`l5pszo{r}{f}`, Bo.szop, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 4 }, { "celuje", 2 }, { "sunie", 1 }, { "krad", 2 }, { "ma", 4 }, { "rzuca", 2 }, { "wiruje", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l5pfox{q[1]}{r}{f}`, Bo.lis, r * 22.5, q[1], f) end) end end end
end

-- ---------- mapa ----------
L.ODC = { PAL.zloto, .08 }
L.LOSUJ = { gr = { z = 6, c = 4, r = 4, e = 3, p = 3, b = 2, o = 3 }, ile = 35, N = 2, staw = 1, boss = "M", duze = "EAE" }
-- droga na mapie skarbu: kropki prowadzą pętlą do krzyżyka
local function droga(a, b)
	local r = math.sqrt(a * a + b * b) local k = math.deg(math.atan2(b, a)) % 360
	local ro = 15.5 - k / 360 * 10
	return abs(r - ro) < .75 and floor(k * ro / 60) % 3 ~= 0
end
L.KRAJ = {
	-- leśna droga z liśćmi; arena to pergamin rozłożony na polanie: ramka, kropkowana droga, krzyżyk i róża wiatrów
	zie = function(x, y, q)
		if q.r then
			local a, b = floor(q.dx + .5), floor(q.dy + .5)
			if q.r > 20.8 then return q.k == 1 and "l5ziem" or "l5ziemc", 0 end
			if q.r > 19.6 then return "l5sciolc", 1 elseif q.r > 18.2 then return "l5ppergc", 1 end
			if (abs(a - b) <= 0 or abs(a + b) <= 0) and math.max(abs(a), abs(b)) <= 2 then return "l5sciol", 1 end
			if droga(q.dx, q.dy) then return "l5sciol", 1 end
			-- róża wiatrów w rogu i kępka gór
			local c, d = a - 11, b + 9 if (c == 0 or d == 0) and abs(c) + abs(d) <= 3 then return "l5sciol", 1 end
			local e, f = a + 8, b - 11 if f <= 2 and f >= 0 and (abs(e) == 2 - f or abs(e - 4) == 2 - f) then return "l5sciol", 1 end
			return (a // 4 + b // 4) % 2 == 0 and "l5pperg" or "l5ppergc", 0
		end
		if q.sz < 1.7 then return q.los() < .18 and "l5lisj" or "l5sciez", 1 end
		if q.rd and q.rd < 3 then return "l5sciez", 1 end
		if q.s > .3 then return q.k == 1 and "l5lisj" or "l5ziemc", 0 end
		if q.s < -.4 then return q.k == 1 and "l5zlo" or "l5ziem", 0 end
		return q.k == 1 and "l5ziem" or "l5ziemc", 0
	end,
	spod = function(_, _, q) return q.los() < .2 and "l5lis" or q.k == 1 and "l5sciol" or "l5sciolc" end,
	sciany = { { "kamien", 8, 6 }, { "krzew", 24, 5 }, { "wezel", 8, 9 }, { "pniak", 10, 10 }, { "tarczaS", 7, 12 }, { "listG", 8, 12 }, { "namiotL", 7, 14 }, { "lampa", 7, 13 } },
	luz = { { "liscie", 170, 1.3 }, { "grzybek", 50, 2 } },
	jezioro = {},
	arena = { tyl = { "domekZ" }, mur = { { "tarczaS", 3 }, { "listG", 2 }, { "skarbiec", 2 }, { "namiotL", 2 }, { "pniak", 2 }, { "wozL", 1 } } },
	duza = { tyl = { "domekZ" }, mur = { { "tarczaS", 2 }, { "kociolek", 1 }, { "namiotL", 2 } }, luz = { { "liscie", 10 } } },
	tematy = {
		{ mur = { { "namiotL", 2 }, { "kociolek", 1 } }, luz = { { "liscie", 8 } } },
		{ mur = { { "tarczaS", 4 } }, luz = { { "liscie", 8 } } },
		{ mur = { { "wozL", 1 }, { "skarbiec", 2 }, { "listG", 1 } } },
		{ mur = { { "pniak", 3 }, { "krzew", 3 } }, luz = { { "grzybek", 8 } } },
		{ tyl = { "domekZ" }, mur = { { "listG", 1 } }, luz = { { "liscie", 10 } } },
		{ tyl = { "gniazdo" }, mur = { { "wezel", 2 }, { "pniak", 1 } } },
	},
}

-- ---------- zadanie od kota ----------
-- skarbonka: gliniana świnka z łatą na boku
local function skarbonka(f)
	local o = R.model(35, 1.6)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	for q = -1, 1, 2 do for e = -1, 1, 2 do o:m(q * 1.8, e * 2, z, 1.5, 1.5, 1.6, PAL.unik) end end
	kr(o, 0, 0, z + 1.2, 6.4, 4.6, PAL.unikj, 7.6) o:m(0, -4.2, z + 2.4, 2.4, 1.4, 1.9, PAL.unik) for q = -1, 1, 2 do o:m(q * .6, -5, z + 3, .5, .3, .7, INK) o:m(q * 1.7, -3.4, z + 4.6, .7, .7, .8, INK) o:m(q * 2, -2, z + 5.8, 1.3, .8, 1.3, PAL.unik) end o:m(0, 0, z + 5.8, .6, 2.6, .3, INK) o:m(3.1, .6, z + 2.4, .5, 2, 1.8, PAL.blysk) o:m(0, 4, z + 3, .7, 1.2, .7, PAL.unik)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 6.8, sin(a) * 6.8, z + 2 + (i + f) % 2 * 2, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l5pbiedak", n = "PENNY PURRSE",
	nowe = "He robs the rich.\nHe robs the poor.\nHe robbed my PIGGY!", ma = "Pink. Round. Brave.\nHer name is Dora.\nPlease do not shake.", gotowe = "Dora! You are heavy.\nNot one coin gone!\nBless your whiskers.", koniec = "I keep Dora\nunder my hat now.\nDo not tell him.",
	ile = function() return require(script.Parent.Kampania).st.l5p2swi and 1 or 0 end, trzeba = 1, zl = 3600, exp = 2000,
	rzecz = { k = "l5p2swi", tab = "PIGGY BANK", n = "PIGGY FOUND", m = skarbonka }, nag = "reces", jak = 4,
}
L.RADAK = "Oink. Something pink waits on one of the side glades."
L.KOT = { "l5pbiedak", function(fut)
	return { fut = fut("czarny"), stroj = { t = PAL.l5psierc, n = PAL.l5kora, b = PAP, szal = PAL.unik },
		-- łatana kamizelka i pusta kieszeń wywrócona na wierzch
		tulow = function(b) b:m(-1.8, -3.3, 1.4, 1.9, .5, 1.9, PAL.fiolet) b:m(2, -3.4, .2, 1.7, .9, 1.6, PAP) for i = 0, 1 do b:m(-1.8 + i * 1.2 - .6, -3.6, 3.2, .3, .3, .6, PAP) end b:m(1.9, -3.3, 3.4, 1.4, .5, 1.2, PAL.l5zlo) end,
		-- za duży cylinder z łatą
		glowa = function(h) kr(h, 0, .4, 9.2, 11, 1, PAL.l5kora) kr(h, 0, .4, 10.1, 7.4, 5, PAL.l5kora) kr(h, 0, .4, 10.4, 7.8, 1.2, PAL.unik) h:m(1.6, -3.5, 12, 2.2, .6, 2, PAL.l5zlo) h:m(-2, .4, 15, 2.6, 2.4, .8, PAL.l5koraj) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l5pszop = { cz = { "g_mysz", .3, .7 }, at = { "rzut", .5, 1.2 }, st = { l5ppal = { "zryw", .4, 1.4 } } } },
	B = { l5pfoxy = { ryczy = { "g_smiechK", 1.1, .8 }, scena = { "g_liscie", .5, 1 }, l5plina = { "bron", .7, 1.3 }, l5pkrad = { "g_smiechK", .8, 1.1 }, l5plup = { "g_smiechK", 1, .9 }, l5plisc = { "g_liscie", 1, .9 }, l5prozg = { "bron", .8, 1.1 }, l5pspir = { "g_smiechK", 1, 1.2 }, oglusz = { "g_piskK", 1, .8 } } },
}
return L
