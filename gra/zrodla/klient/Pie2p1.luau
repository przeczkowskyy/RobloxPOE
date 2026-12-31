--!native
--!optimize 2
-- Piekło 2, poziom 1: THE CHAIN YARD, plac łańcuchów. Bębny, żurawie, klatki i wózki na torach; wszystko tu do czegoś przykute. Rządzi THE CHAINMASTER (Pie2p1b.luau).
local PAL = require(script.Parent.Paleta)
local Bo, Rz = require(script.Parent.Pie2p1b), require(script.Parent.Pie2c)
local L = {}
local floor, atan2, pi = math.floor, math.atan2, math.pi
L.N, L.MO = "THE CHAIN YARD", 8.3
L.LOSUJ = { gr = { r = 6, p = 4, b = 3, o = 5, s = 4, e = 2, f = 4, g = 2 }, ile = 35, N = 2, staw = 3, bagno = 2 }
L.ODC = { PAL.i2fioc, .1, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena jak wielkie ogniwo: stalowe płyty, dookoła krąg ogniw i ostrzegawczy brzeg
			local r = q.r
			if r > 20 then return q.k == 1 and "i2zuz" or "i2zuzc", 0 elseif r > 18.8 then return floor(atan2(q.dy, q.dx) / pi * 22 + 50) % 2 == 0 and "i2mosc" or "i2zelc", 1 end
			if r > 13 and r < 16 then local a = (atan2(q.dy, q.dx) / pi * 9 + 40) % 1 return (r > 14.9 or r < 14.1 or a < .16 or a > .84) and "i2blj" or "i2zelj", 1 end
			if r < 3 then return r > 2 and "i2mosc" or "i2blc", 1 end
			return (floor(x + 200) // 3 + floor(y + 200) // 3) % 2 == 0 and "i2bl" or "i2blc", 1
		end
		-- drogi to tory: podkłady i dwie szyny
		if q.sz < .6 then return floor(x + y + 400) % 3 == 0 and "i2zelj" or "i2zuzc", 1 elseif q.sz < 1.7 then return "i2blj", 1 elseif q.sz < 2.5 then return floor(x + y + 400) % 3 == 0 and "i2zelj" or "i2sad", 1 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "i2blc", 1 end
		return L.baza.zuzel(q)
	end,
	sciany = { { "beben", 13, 8 }, { "lancX", 10, 9 }, { "lancY", 10, 9 }, { "klatka", 9, 12 }, { "wozek", 8, 12 }, { "lampa", 13, 13 }, { "skrzynia", 9, 8 }, { "glaz", 9, 7 }, { "tablica", 5, 18 }, { "sztabki", 7, 12 }, { "dzwig", 2, 34 } },
	luz = { { "trawka", 60, 1.8 }, { "sruby", 70, 2 }, { "iskry", 34, 2.4 }, { "narzedzia", 14, 6 }, { "puszka", 14, 6 } },
	arena = { tron = false, tyl = { "dzwig", "beben" }, mur = { { "beben", 4 }, { "klatka", 3 }, { "lancX", 2 }, { "lancY", 2 }, { "lampa", 2 }, { "skrzynia", 2 } }, luz = { { "sruby", 10 } } },
	duza = { tyl = { "dzwig" }, mur = { { "beben", 2 }, { "wozek", 2 }, { "lampa", 2 }, { "klatka", 1 } }, luz = { { "sruby", 10 } } },
	tematy = {
		{ tyl = { "beben", "beben" }, mur = { { "lancX", 2 }, { "lancY", 2 }, { "beben", 2 } }, luz = { { "sruby", 10 } } }, -- skład łańcuchów
		{ mur = { { "klatka", 7 }, { "lampa", 1 } }, luz = { { "puszka", 10 } } }, -- areszt dla niegrzecznych narzędzi
		{ mur = { { "wozek", 5 }, { "sztabki", 3 } }, luz = { { "iskry", 10 } } }, -- bocznica
		{ tyl = { "dzwig" }, mur = { { "skrzynia", 6 }, { "sztabki", 2 } }, luz = { { "sruby", 14 } } }, -- przeładunek
		{ mur = { { "zebatka", 5 }, { "halda", 2 } }, luz = { { "sruby", 20 } } },
		{ mur = { { "wegiel", 5 }, { "wozek", 2 }, { "piecyk", 1 } }, luz = { { "iskry", 14 } } },
		{ mur = { { "stojak", 4 }, { "manekin", 3 } }, luz = { { "narzedzia", 5 } }, pole = "kuku" }, -- plantacja halabard
	},
}
L.KTO = {
	r = "i2iskr i2iskr i2iskr", p = "i2miech i2miech", b = "i2kow i2iskr i2iskr", o = "i2wozek i2iskr", s = "i2wozek i2miech", e = "i2kow i2miech", f = "i2iskr i2miech i2iskr", g = "i2kow i2wozek", N = "i2hut",
}
-- ---------- boss i kot ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i2lanc", "he lost the key. he lost all the keys"
L.RADA = "Every chain hangs on a padlock. Break two of them and he gets all of it back in the face."
function L.start(N) Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P1.MOWA, Rz.P1.KOT, Rz.P1.RADAK, Rz.Z1
return L
