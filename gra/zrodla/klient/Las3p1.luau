--!native
--!optimize 2
-- Stary las, poziom 1: wyjące wzgórza. Wrzosowe pagórki, na których gra wilcza orkiestra: pulpity z nutami, zarośnięte pianina, tuby jak kwiaty i dobosz RAT-A-TAIL z bębnem. Boss: Las3p1b.luau.
-- Czego tu nie ma, bierze się z Las3.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo, W = require(script.Parent.Las3p1b), require(script.Parent.Lasp)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, rysuj = Bo.rysuj }
local sin, cos, abs, floor = math.sin, math.cos, math.abs, math.floor
local INK, PAP, kr = PAL.tusz, PAL.papier, W.kr

L.KTO = {
	y = "l3pdobosz l3pdobosz l3pdobosz", e = "l3pdobosz l3pdobosz l3wilk l3wilk", j = "l3jez l3jez l3pdobosz", w = "l3wilk l3wilk l3wilk", s = "l3sowa l3sowa l3pdobosz", b = "l3borsuk l3pdobosz", m = "l3mis l3pdobosz",
}
L.N = "HOWLING HILLS"
L.BOSS, L.WEJ, L.SCENKI = "l3pwolf", "tonight: howling in four voices", { l3pwolf = Bo.SCENKA }
L.SMIERC = { l3pwolf = Bo.PADA }
L.RADA = "The pack runs exactly where you ran. Make a loop with your own trail and they tie themselves in a knot."

-- ---------- haki poziomu ----------
local G_, PO = nil, {} for _, n in Bo.POCISKI do PO[n] = true end
function L.start(N) G_ = N.G Bo.start(N) end
function L.krok(dt)
	Bo.krok(G_.wrogowie, G_, dt)
	for _, p in require(script.Parent.Bestie).poc do if PO[p.typ] and not p.fr then Bo.pocisk(p) end end
end
L.podloga, L.duszki, L.czysc = Bo.podloga, Bo.duszki, Bo.czysc
function L.zadania(l, duszek)
	for r = 0, 15 do for f = 0, 12 do table.insert(l, function() duszek(`l3pdob{r}{f}`, Bo.dobosz, r * 22.5, f) end) end end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "bieg", 4 }, { "klap", 2 }, { "dyryguj", 8 }, { "wskazuje", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l3pwolf{q[1]}{r}{f}10`, Bo.wolf, r * 22.5, q[1], f, 1) end) end end end
	for f = 0, 63 do table.insert(l, function() duszek("bel3pwilk" .. f, Bo.POC.l3pwilk, f) end) end
end

-- ---------- mapa ----------
L.ODC = { PAL.niebj, .12 }
L.LOSUJ = { gr = { y = 7, e = 4, j = 4, w = 4, s = 3, b = 3, m = 2 }, ile = 34, N = 1, staw = 0, jez = 0 }
L.KRAJ = {
	-- wrzosowiska: każde wzgórze ma swoje pasy, ciemniejsze ku szczytowi; na arenie pięciolinia z nutami
	zie = function(x, y, q)
		if q.r then
			if q.r > 20.4 and q.r < 21.3 then return "krem", 1 end
			if q.r > 21.3 then return q.k == 1 and "l3trawc" or "l3traw", 0 end
			-- linie idą wzdłuż jednej osi i falują, więc składają się z całych kratek
			local a, b = floor(q.dx + .5), floor(q.dy + .5) local f = floor(sin(a * .24) * 2.6 + .5)
			if abs(a) < 18 then
				for i = -2, 2 do if b == f + i * 3 then return "krem", 1 end end
				for i = 0, 4 do
					local u, v = a - (i - 2) * 7, b - floor(sin((i - 2) * 7 * .24) * 2.6 + .5) - ({ -3, 1, 4, -1, 3 })[i + 1]
					if abs(u) < 2 and abs(v) < 1 or u == 1 and v < 0 and v > -7 or i % 2 == 1 and v == -6 and u > 0 and u < 4 then return "l3kora", 0 end
				end
			end
			return (q.r % 7 < 3.5) == (q.k == 1) and "l3pwrz" or "l3pwrzc", 0
		end
		if q.sz < 1.7 then return q.los() < .2 and "krem" or "skoraj", 1 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12) then return "krem", 1 end
		local h = q.s * 4
		if h - floor(h) < .16 then return "l3smuga", 0 end
		h = floor(h)
		return h > 1 and "l3pwrzc" or h > 0 and (q.k == 1 and "l3pwrz" or "l3pwrzc") or h > -2 and (q.k == 1 and "l3traw" or "l3trawc") or "l3trawc", 0
	end,
	spod = function(_, _, q) return q.los() < .4 and "l3pwrzc" or q.k == 1 and "l3iglyc" or "l3dab" end,
	sciany = { { "kamien", 14, 6 }, { "jagody", 8, 6 }, { "huby", 6, 8 }, { "lawka", 7, 9 }, { "traba", 8, 10 }, { "pianino", 4, 13 }, { "ksiezyc", 14, 13 } },
	luz = { { "paproc", 70, 1.8 }, { "pulpit", 46, 3 }, { "grzybek", 20, 2 }, { "patyk", 24, 2 } },
	jezioro = {},
	arena = { tyl = { "muszla" }, mur = { { "lawka", 6 }, { "ksiezyc", 5 }, { "pianino", 1 }, { "traba", 3 } }, luz = { { "pulpit", 9 } } },
	duza = { tyl = { "posagW" }, mur = { { "menhir", 5 }, { "ksiezyc", 2 } }, luz = { { "paproc", 10 } } },
	tematy = {
		{ tyl = { "muszla" }, mur = { { "lawka", 4 } }, luz = { { "pulpit", 5 } } },
		{ mur = { { "pianino", 2 }, { "traba", 2 } }, luz = { { "pulpit", 8 } } },
		{ tyl = { "posagW" }, mur = { { "kamien", 3 } }, luz = { { "kosc", 6 } } },
		{ mur = { { "nora", 2 }, { "lawka", 2 } }, luz = { { "kosc", 5 } } },
		{ mur = { { "traba", 4 }, { "ksiezyc", 1 } }, luz = { { "paproc", 10 } } },
		{ tyl = { "ambona" }, mur = { { "bale", 1 }, { "siekiera", 1 } } },
	},
}

-- ---------- zadanie od kota ----------
-- kamerton: stalowe widełki, dzwoni i świeci
local function kamerton(f)
	local o = R.model(35, 1.5)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local s = f % 2 * .3
	kr(o, 0, 0, z, 2, 1, PAL.zlotoc) o:m(0, 0, z + 1, 1, 1, 3.6, PAL.zloto) o:m(0, 0, z + 4.6, 4.6, 1.1, 1.1, PAL.stalj) for q = -1, 1, 2 do o:m(q * (1.8 + s), 0, z + 5.6, 1.1, 1.1, 5.4, PAL.stalj) o:m(q * (1.8 + s) - .3, -.6, z + 6, .3, .2, 4.4, PAP) o:m(q * (3.6 + s * 4), 0, z + 9 - s * 3, .7, .7, 1.4, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l3pskrzyp", n = "FIDDLES THE CAT",
	nowe = "I played first violin.\nThe wolves played me:\nfetch! My fork is gone!", ma = "It is a tuning fork,\nnot for soup.\nListen for a hum.", gotowe = "Hmmm! Perfect A.\nNow I can hear exactly\nhow bad they sing.", koniec = "The critics were eaten.\nGood reviews only.",
	ile = function() return require(script.Parent.Kampania).st.l3p1kam and 1 or 0 end, trzeba = 1, zl = 2500, exp = 1550,
	rzecz = { k = "l3p1kam", tab = "TUNING FORK", n = "TUNING FORK FOUND", m = kamerton }, nag = "spodnies", jak = 4,
}
L.RADAK = "Something hums on one of the side glades."
L.KOT = { "l3pskrzyp", function(fut)
	return { fut = fut("bury"), stroj = { t = INK, n = INK, b = PAP, szal = PAP },
		-- frak, biała muszka, skrzypce na plecach
		tulow = function(b) b:m(0, -3.2, 0, 3, .6, 5.8, PAP) for q = -1, 1, 2 do b:m(q * 1.1, -3.7, 4.8, 1.6, .7, 1.6, PAP) b:m(q * 1.8, 3.4, -2.6, 1.8, .7, 4, INK) end b:m(0, -4, 5.2, .8, .6, .8, PAL.pustka) kr(b, .6, 4.4, .4, 4, 2.6, PAL.skora, 1.6) kr(b, .6, 4.4, 2.8, 2.8, 2.4, PAL.skora, 1.6) b:m(.6, 4.4, 5, .8, .8, 4.4, INK) b:m(.6, 5.4, .8, .4, .3, 6, PAP) end,
		-- rozwiana siwa czupryna i okulary bez jednego szkła
		glowa = function(h) for i = -3, 3 do h:at(i * .16, .12, .96, 0, 1, -8 - abs(i) * 4, i * 22):m(0, 0, 0, 2.2, 4, 3.4 - abs(i) * .3, PAL.pustka) end for q = -1, 1, 2 do h:m(q * 2.6, -6.4, 3.6, 3, .4, .5, PAL.zlotoc) h:m(q * 2.6, -6.4, 6.4, 3, .4, .5, PAL.zlotoc) h:m(q * 4, -6.4, 3.6, .5, .4, 3.2, PAL.zlotoc) h:m(q * 1.2, -6.4, 3.6, .5, .4, 3.2, PAL.zlotoc) end h:m(0, -6.4, 5, 2, .4, .5, PAL.zlotoc) end }
end }

-- ---------- dźwięki ----------
L.GLOSY = {
	P = { l3pdobosz = { cz = { "g_piskK", .4, 1.5 }, at = { "werbel", .6, 1.2 } } },
	B = { l3pwolf = { ryczy = { "g_wycie", 1.4, .8 }, scena = { "g_skrzypce", .7, 1 }, l3pklap = { "g_wilk", 1, .8 }, l3ptrop = { "g_wilk", 1.1, 1 }, l3pwycie = { "g_wdech", .8, .8 }, l3pbat = { "g_wilk", .8, 1.2 }, l3puklon = { "g_liscie", .5, 1 }, l3pbis = { "g_miech", .9, 1.2 }, oglusz = { "g_wilk", 1, 1.5 } } },
}
return L
