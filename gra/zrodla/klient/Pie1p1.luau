--!native
--!optimize 2
-- Piekło 1, poziom 1: SOUL RIVER, brzeg rzeki dusz. Stare pomosty, łodzie na mieliźnie i lampiony puszczone na wodę. Tu rządzi PURRON THE FERRYMAN (Pie1p1b.luau), a kot z zadaniem czeka na prom.
local PAL = require(script.Parent.Paleta)
local Bo, Rz = require(script.Parent.Pie1p1b), require(script.Parent.Pie1c)
local L = {}
local floor = math.floor
L.N, L.MO = "SOUL RIVER", 8
L.LOSUJ = { gr = { r = 6, p = 5, b = 3, o = 4, s = 3, e = 2, f = 4, g = 2 }, ile = 35, N = 2, staw = 5, jez = 2, bagno = 7 }
L.ODC = { PAL.i1dusz, .13, 1 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- wielki pomost: deski w kole, dookoła mokry popiół
			local r = q.r
			if r < 17.4 then if r > 16.2 or r > 5.4 and r < 6.2 then return "i1bruc", 1 end return floor((q.dx + q.dy) * .5 + 200) % 2 == 0 and "i1popc" or "i1bruj", 1 end
			return r < 19 and "i1zar" or q.k == 1 and "i1pop" or "i1popc", 0
		end
		if q.mokro then return q.k == 1 and "i1zar" or "i1popc", 0 end
		if q.sz < 1.7 then return floor(x + 200) % 3 == 0 and "i1bruc" or "i1drzj", 1 end -- kładka z desek
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "i1bru", 1 end
		return L.baza.popiol(q)
	end,
	brzeg = { "szuwar", .5, "trawka", .15 }, naWodzie = { { "lampion", .14 }, { "duszaw", .09 }, { "boja", .02 } },
	sciany = { { "glaz", 14, 6 }, { "lampa", 13, 13 }, { "bagaz", 7, 14 }, { "swieczki", 12, 8 }, { "drapak", 6, 12 }, { "dzwon", 3, 24 }, { "tablica", 4, 18 }, { "urna", 6, 12 } },
	luz = { { "szuwar", 60, 1.8 }, { "trawka", 80, 1.5 }, { "rybka", 34, 3 }, { "iskry", 10, 4 } },
	jezioro = { "lodzw" },
	arena = { tron = false, tyl = { "lodz", "pomost" }, mur = { { "lampa", 4 }, { "dzwon", 1 }, { "bagaz", 2 }, { "pomost", 2 }, { "swieczki", 4 } }, luz = { { "szuwar", 12 } } },
	duza = { tyl = { "osc" }, mur = { { "lampa", 2 }, { "glaz", 3 }, { "bagaz", 2 } }, luz = { { "rybka", 8 } } },
	tematy = {
		{ tyl = { "lodz", "lodz" }, mur = { { "pomost", 1 }, { "bagaz", 2 }, { "lampa", 1 } }, luz = { { "rybka", 8 } } }, -- cmentarzysko łodzi
		{ tyl = { "osc" }, mur = { { "glaz", 3 } }, luz = { { "rybka", 14 } } },
		{ mur = { { "pomost", 2 }, { "dzwon", 1 }, { "lawka", 2 }, { "tablica", 1 } }, luz = { { "bilety", 6 } } }, -- przystań
		{ mur = { { "swieczki", 7 }, { "swiece", 2 } }, luz = { { "szuwar", 10 } } },
		{ mur = { { "drapak", 4 }, { "glaz", 2 } }, luz = { { "trawka", 16 } } },
		{ mur = { { "bagaz", 6 }, { "lawka", 1 }, { "duch", 2 } }, luz = { { "bilety", 5 } } }, -- biuro rzeczy zgubionych
		{ tyl = { "kolumna", "kolumna" }, mur = { { "kolumnaL", 2 }, { "urna", 3 } }, luz = { { "szuwar", 10 } } },
	},
}
L.KTO = {
	r = "i1diab i1diab i1diab", p = "i1waliz i1waliz", b = "i1cerb i1diab i1diab", o = "i1swiec i1diab i1diab", s = "i1swiec i1waliz", e = "i1cerb i1swiec", f = "i1diab i1waliz i1swiec", g = "i1cerb i1waliz", N = "i1auto",
}

-- ---------- przewoźnik ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i1purron", "exact change only. no refunds"
L.RADA = "When the bell rings, touch three coins and bring them to his paw. The ones that blink are not coins."
function L.start(N) Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P1.MOWA, Rz.P1.KOT, Rz.P1.RADAK, Rz.BUTELKA
return L
