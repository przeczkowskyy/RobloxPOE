--!native
--!optimize 2
-- Średniowiecze 4, poziom 2: STONEFEATHER GULCH. Wąwóz pełen posągów: każdy rycerz stoi tu w pozie, w której zerknął na BASILA (Sre4p2b.luau). Skamieniałe pióra, siarkowe oczka, na każdym posągu gołąb z uwagami.
-- Czego tu nie ma, bierze się z Sre4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre4n)
local Mo = require(script.Parent.Sre4m)
local Bo = require(script.Parent.Sre4p2b)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC }
local sin, cos, abs, floor, sqrt = math.sin, math.cos, math.abs, math.floor, math.sqrt
L.N, L.MO, L.WAGA = "STONEFEATHER GULCH", 5.85, { 7.4, 3.1 }
L.BOSS, L.WEJ = "s4basil", "wears shades for your safety"
L.RADA = "When the glasses come off, turn around. Or stand behind a polished shield and let him see himself."
L.KTO = {
	r = "s4smyk s4smyk s4smyk", p = "s4golab s4golab", o = "s4kurcz s4golab s4smyk", s = "s4bracia s4golab", e = "s4troll s4golab", f = "s4kurcz s4golab s4golab", g = "s4troll s4smyk s4smyk", b = "s4golab s4golab s4golab", N = "s4komin",
}
function L.start(N) L.kot = N.kot Bo.start(N) end
local WYG = Bo.M.WYG WYG.s4golab = Mo.WYG2.s4golab L.POC.s4kleks = Mo.POC.s4kleks
function L.rysuj(w, duszek, czas, r) local q = WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(WYG, l, duszek) H.pociski(Bo.POC, l, duszek, Bo.M.ILE) end

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 5, p = 5, o = 4, s = 4, e = 3, f = 3, g = 2, b = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 3, jez = 0, bagno = 0 }
L.ODC = { PAL.s4oko, .11, .98 }
L.KRAJ = {
	-- mchy i marmurowy pył; arena to wielkie oko ułożone z płyt, źrenicą do góry ekranu
	zie = function(x, y, q)
		if q.r then
			if q.r > 18.4 then return q.k == 1 and "s4traw" or "s4trawc", 0 end
			local u, v = (q.dx + q.dy) * .7071, (q.dy - q.dx) * .7071
			local po = 11.4 * (1 - (u / 17.6) ^ 2)
			if abs(v) > po then return "s4trawc", 0 end
			if abs(v) > po - 1.4 then return "s4sad", 1 end
			local r = sqrt(u * u + v * v)
			if r < 8.6 then
				if r > 7.6 then return "s4bazc", 1 end
				if abs(u) < 1.9 * (1 - (v / 7.4) ^ 2) then return "s4sad", 1 end
				return sin(math.atan2(v, u) * 16) > .2 and "s4szy" or "s4szyc", 1
			end
			return q.k == 1 and "s4gla" or "s4glac", 1
		end
		if q.sz < 1.7 then return q.k == 1 and "s4gla" or "s4glac", 1 end
		if q.rd and q.rd < 3.4 then return q.k == 1 and "s4gla" or "s4ziej", 1 end
		if q.s > .1 then return "s4traw", 0 end
		if q.s < -.5 then return "s4trawc", 0 end
		return q.dw < 1.8 and "s4trawc" or "s4ziec", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "s4trawc" or "s4bazc" end,
	woda = { "s4bazc", "s4bazc", "s4baz" }, brzeg = { "trawka", .5, "kamyk", .3 }, naWodzie = {},
	sciany = { { "rycerz", 17, 5 }, { "glaz", 14, 6 }, { "pioro", 12, 8 }, { "tarczownik", 5, 13 }, { "lampa", 9, 14 }, { "tablica", 4, 18 }, { "miecz", 5, 13 }, { "proporzec", 5, 14 } },
	luz = { { "pierze", 60, 1.8 }, { "trawka", 80, 1.6 }, { "kamyk", 50, 2 }, { "szarotka", 22, 3 }, { "kosc", 8, 6 } },
	arena = { tyl = { "gniazdoK" }, tron = false, mur = { { "rycerz", 6 }, { "pioro", 5 }, { "lustro", 3 }, { "lampa", 3 }, { "malarz", 1 } }, luz = { { "pierze", 24 }, { "kamyk", 12 } } },
	duza = { tyl = { "wieza" }, mur = { { "rycerz", 4 }, { "siarka", 1 }, { "pioro", 2 } }, luz = { { "pierze", 14 }, { "trawka", 10 } } },
	tematy = {
		{ mur = { { "rycerz", 7 } }, luz = { { "kamyk", 10 }, { "trawka", 10 } } }, -- galeria
		{ tyl = { "gniazdoK" }, mur = { { "pioro", 3 }, { "kosz", 1 } }, luz = { { "pierze", 24 } } }, -- kurnik
		{ mur = { { "malarz", 2 }, { "rycerz", 2 }, { "tablica", 1 } }, luz = { { "szarotka", 12 }, { "trawka", 10 } } }, -- plener malarski
		{ mur = { { "siarka", 3 }, { "gejzer", 3 } }, luz = { { "kamyk", 8 } } }, -- siarkowe źródła
		{ mur = { { "lustro", 3 }, { "tarczownik", 2 }, { "miecz", 2 } }, luz = { { "strzaly", 8 }, { "kosc", 6 } } }, -- sprytna drużyna z tarczami
		{ tyl = { "wieza" }, mur = { { "rycerz", 3 }, { "mur", 2 } }, luz = { { "popiol", 8 }, { "pierze", 10 } } }, -- strażnica, która patrzyła
		{ mur = { { "pioro", 6 }, { "glaz", 2 } }, luz = { { "pierze", 20 } } }, -- las piór
	},
}
L.TEREN = {
	mrok = PAL.s4skag, zasieg = 32, moc = .62, lip = 5, prog = 1, drzewa = { "sre4" }, drz = "drzewo",
	grunt = {
		{ b = { PAL.s4trawc, PAL.s4traw, PAL.s4ziec }, g = function(fx, fy, w, px, py) return (px * 7 + py * 13) % 29 == 0 and 3 or (floor(fx) + floor(fy)) % 2 == 0 and 1 or 2 end },
		{ b = { PAL.s4bazc, PAL.s4baz, PAL.s4bazj }, g = function(fx, fy, w, px, py) if w < 5 and py == 12 + w * 3 and px > 14 + w * 3 and px < 34 + w * 2 then return 3 end return w % 4 == 3 and 2 or 1 end },
		{ b = { PAL.s4gla, PAL.s4glac, PAL.s4glaj }, g = function(fx, fy, w) if (fx < .08 or fy < .08) and w % 3 == 0 then return 2 end return w == 5 and 3 or 1 end },
	},
	s = { { PAL.s4skac, 9 }, { PAL.s4skag, 2 }, { PAL.s4ska, 7 }, { PAL.s4skag, 3 } },
	h = function(a, b, d) local z, gr = L.baza.gory(a, b, d, .05, 4.6) return z, gr == 2 and 2 or z >= 4 and 3 or 1 end,
	r = function(a, b, d, z, gr, cap, ile) if gr == 2 or cap < 9 then return nil end local los = require(script.Parent.Krance).los if los(a, b, 21) > .1 then return nil end return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 18), floor((los(a, b, 24) - .5) * 10) end,
}
-- puch z piór kołysze się w powietrzu
local function puch(f) local o = R.model(45, 1) local b = o:at(0, 0, .1, 0, 1, 0, ({ -20, 0, 20, 0 })[f + 1]) b:m(0, 0, 0, 2.2, .6, .6, f % 2 == 0 and PAL.s4szy or PAL.s4glaj) b:m(1.2, 0, .1, .8, .4, .4, PAL.s4glac) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) if L.kot then H.pylki(dodaj, duszek, czas, L.kot, "s4puszek", puch, 4, { v = .15, rzad = 3, opada = true }) end end
if script.Parent:FindFirstChild("Sre4z") then for k, v in require(script.Parent.Sre4z).sre4p2 do L[k] = v end end
if script.Parent:FindFirstChild("Sre4g") then L.GLOSY = require(script.Parent.Sre4g).p2 end
return L
