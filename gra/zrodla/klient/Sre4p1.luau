--!native
--!optimize 2
-- Średniowiecze 4, poziom 1: SIEGE PASS. Przełęcz, na której rycerze szykowali szturm na smoka i nie wrócili: namioty, katapulty, kosze głazów, krowy w kolejce do wystrzelenia. Rządzi BIG BERTHA (Sre4p1b.luau).
-- Czego tu nie ma, bierze się z Sre4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local Bo = require(script.Parent.Sre4p1b)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC }
local sin, cos, abs, floor, sqrt = math.sin, math.cos, math.abs, math.floor, math.sqrt
L.N, L.MO, L.WAGA = "SIEGE PASS", 5.8, { 5.2, 3.4 }
L.BOSS, L.WEJ = "s4berta", "the cow was her idea"
L.RADA = "Look at the spoon: what they load is what will land. Hit her hard while they load and the crew falls out."
L.KTO = {
	r = "s4smyk s4smyk s4smyk", p = "s4bracia s4smyk s4smyk", o = "s4kurcz s4smyk s4smyk", s = "s4bracia s4bracia", e = "s4troll s4smyk", f = "s4kurcz s4bracia", g = "s4troll s4bracia", b = "s4kurcz s4kurcz", N = "s4komin",
}
function L.start(N) L.kot = N.kot Bo.start(N) end
local WYG = Bo.M.WYG
function L.rysuj(w, duszek, czas, r) local q = WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(WYG, l, duszek) H.pociski(Bo.POC, l, duszek, Bo.M.ILE) end

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 6, p = 5, o = 4, s = 3, e = 3, f = 3, g = 2, b = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0, jez = 0 }
L.ODC = { PAL.s4brz, .1, 1.04 }
L.KRAJ = {
	-- wydeptana przełęcz: suche trawy na skale, środkiem koleiny; arena to plan ostrzału z łukami odległości
	zie = function(x, y, q)
		if q.r then
			if q.r > 18.6 then return q.k == 1 and "s4zie" or "s4ziec", 0 end
			local a, b = q.dx + 15, q.dy - 15 local D = sqrt(a * a + b * b)
			if D % 5.4 < .8 then return "s4ziej", 1 end
			local k = math.deg(math.atan2(b, a)) + 45 if k % 15 < 1.6 and D > 10 then return "s4ziej", 1 end
			return floor(D / 5.4) % 2 == 0 and "s4ziec" or "s4zie", 1
		end
		if q.sz < 1.8 then return abs(q.sz - 1) < .3 and "s4ziec" or "s4ziej", 1 end
		if q.rd and q.rd < 3.6 then return q.k == 1 and "s4ziej" or "s4zie", 1 end
		if q.s > .3 then return "s4traw", 0 end
		if q.s < -.55 then return "s4trawc", 0 end
		return q.dw < 1.6 and "s4trawc" or "s4zie", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "s4trawc" or "s4ziec" end,
	sciany = { { "glaz", 16, 5 }, { "pale", 12, 8 }, { "tarczownik", 9, 10 }, { "proporzec", 10, 11 }, { "kosz", 6, 12 }, { "beczka", 8, 10 }, { "lampa", 8, 15 }, { "krowa", 5, 16 }, { "tablica", 4, 18 } },
	luz = { { "trawka", 110, 1.4 }, { "szarotka", 40, 2 }, { "kamyk", 50, 2 }, { "strzaly", 26, 3 }, { "kosc", 10, 5 } },
	arena = { tyl = { "katapulta", "namiot", "katapulta" }, tron = false, mur = { { "kosz", 4 }, { "krowa", 3 }, { "ul", 3 }, { "beczka", 4 }, { "pale", 4 }, { "lampa", 3 } }, luz = { { "kamyk", 20 }, { "trawka", 14 }, { "strzaly", 8 } } },
	duza = { tyl = { "wieza", "namiot" }, mur = { { "katapulta", 1 }, { "kosz", 2 }, { "pale", 2 }, { "ognisko", 1 } }, luz = { { "strzaly", 10 }, { "trawka", 10 } } },
	tematy = {
		{ tyl = { "namiot" }, mur = { { "namiot", 1 }, { "ognisko", 1 }, { "tarczownik", 2 }, { "beczka", 1 } }, luz = { { "trawka", 10 } } }, -- obóz
		{ mur = { { "krowa", 5 }, { "tablica", 1 } }, luz = { { "trawka", 20 }, { "szarotka", 8 } } }, -- poczekalnia dla krów
		{ mur = { { "ul", 5 }, { "kosz", 1 } }, luz = { { "szarotka", 16 }, { "trawka", 12 } } }, -- pasieka
		{ mur = { { "balista", 2 }, { "strzaly", 4 }, { "tarczownik", 2 } }, luz = { { "strzaly", 8 } } }, -- bateria balist
		{ tyl = { "katapulta" }, mur = { { "kosz", 3 }, { "glaz", 3 } }, luz = { { "kamyk", 14 } } }, -- skład głazów
		{ tyl = { "wieza" }, mur = { { "mur", 2 }, { "proporzec", 2 } }, luz = { { "popiol", 10 } } }, -- strażnica
		{ mur = { { "miecz", 3 }, { "kosci", 3 }, { "zebra", 1 } }, luz = { { "kosc", 8 } } }, -- ci, którym się nie udało
	},
}
L.TEREN = {
	mrok = PAL.s4skag, zasieg = 32, moc = .64, lip = 5, prog = 1, drzewa = { "sre4" }, drz = "drzewo",
	grunt = {
		{ b = { PAL.s4zie, PAL.s4ziec, PAL.s4traw }, g = function(fx, fy, w, px, py) return (floor(fx) + floor(fy)) % 2 == 0 and 1 or (px * 7 + py * 13) % 37 == 0 and 3 or 2 end },
		{ b = { PAL.s4trawc, PAL.s4traw, PAL.s4trawj }, g = function(fx, fy, w, px, py) return (px * 7 + py * 13) % 23 == 0 and 3 or (floor(fx) + floor(fy)) % 2 == 0 and 1 or 2 end },
		{ b = { PAL.s4ska, PAL.s4skac, PAL.s4skaj }, g = function(fx, fy, w) if (fx < .08 or fy < .08) and w % 3 == 0 then return 2 end return w == 5 and 3 or 1 end },
	},
	s = { { PAL.s4skac, 9 }, { PAL.s4skag, 2 }, { PAL.s4ska, 7 }, { PAL.s4skag, 3 } },
	h = function(a, b, d) local z, gr = L.baza.gory(a, b, d, .03, 5) return z, gr == 2 and 2 or z >= 6 and 3 or 1 end,
	r = function(a, b, d, z, gr, cap, ile) if cap < 9 then return nil end local los = require(script.Parent.Krance).los if los(a, b, 21) > (gr == 2 and .2 or .06) then return nil end return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 18), floor((los(a, b, 24) - .5) * 10) end,
}
-- nad przełęczą niesie się puch z traw
local function puch(f) local o = R.model(45, 1) local q = ({ .8, 1.1, .8, .6 })[f + 1] o:m(0, 0, 0, q, q, q, PAL.papier) o:m(0, 0, q, .4, .4, .8, PAL.s4trawj) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) if L.kot then H.pylki(dodaj, duszek, czas, L.kot, "s4puch", puch, 4, { v = .16, rzad = 3 }) end end
if script.Parent:FindFirstChild("Sre4z") then for k, v in require(script.Parent.Sre4z).sre4p1 do L[k] = v end end
if script.Parent:FindFirstChild("Sre4g") then L.GLOSY = require(script.Parent.Sre4g).p1 end
return L
