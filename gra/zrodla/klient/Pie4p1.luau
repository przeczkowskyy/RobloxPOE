--!native
--!optimize 2
-- Piekło 4, poziom 1: THE MIDWAY, aleja budek o zmierzchu. Kaczki, wata cukrowa, girlandy i diabelski młyn. Tu występuje BOOMBOOM BORIS (Pie4p1b.luau).
local PAL = require(script.Parent.Paleta)
local Bo, Rz = require(script.Parent.Pie4p1b), require(script.Parent.Pie4c)
local L = {}
local floor = math.floor
L.N, L.MO = "THE MIDWAY", 8.5
L.LOSUJ = { gr = { r = 6, p = 4, b = 3, o = 4, s = 3, e = 2, f = 5, g = 2 }, ile = 35, N = 3, staw = 3, jez = 1 }
L.ODC = { PAL.i4wat, .14, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena jak tarcza strzelnicza: deski w kołach, cienkie fioletowe obręcze i złoty środek
			local r = q.r
			if r < 18.4 then if r < 1.8 then return "i4zlo", 1 end local n = floor((r + 1.6) / 4.2) if (r + 1.6) % 4.2 < 1 then return "i4fioc", 1 end return n % 2 == 0 and "i4desc" or "i4des", 1 end
			return q.k == 1 and "i4zie" or "i4ziec", 0
		end
		if q.sz < 1.9 then return floor(x + 200) % 3 == 0 and "i4desc" or "i4des", 1 end -- pomost z desek
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return q.k == 1 and "i4des" or "i4desc", 1 end
		return L.baza.ziemia(q)
	end,
	sciany = { { "budka", 13, 7 }, { "girX", 9, 7 }, { "girY", 9, 7 }, { "lampa", 11, 13 }, { "strzalka", 6, 14 }, { "balony", 7, 11 }, { "lawka", 6, 12 }, { "kupka", 9, 8 }, { "laska", 9, 7 }, { "plotX", 6, 10 }, { "plotY", 6, 10 }, { "wycinanka", 3, 20 } },
	luz = { { "prazona", 100, 1.5 }, { "bilet", 60, 1.8 }, { "konfetti", 56, 2 }, { "cukierek", 46, 2 } },
	jezioro = { "labedz" },
	arena = { tron = false, tyl = { "mlyn" }, mur = { { "armata", 2 }, { "kule", 4 }, { "skrzynka", 4 }, { "girX", 1 }, { "girY", 1 }, { "balony", 2 } }, luz = { { "konfetti", 16 }, { "bilet", 8 } } },
	duza = { tyl = { "karuzela" }, mur = { { "girX", 2 }, { "girY", 2 }, { "lawka", 2 }, { "balony", 2 } }, luz = { { "cukierek", 14 }, { "prazona", 10 } } },
	tematy = {
		{ tyl = { "mlyn" }, mur = { { "budka", 1 }, { "lawka", 2 }, { "balony", 2 } }, luz = { { "bilet", 12 } } },
		{ mur = { { "budka", 4 }, { "girX", 1 }, { "girY", 1 } }, luz = { { "prazona", 14 } } }, -- strzelnice
		{ tyl = { "karuzela" }, mur = { { "lampa", 1 }, { "plotX", 1 }, { "plotY", 1 } }, luz = { { "cukierek", 14 } } },
		{ tyl = { "kolej" }, mur = { { "strzalka", 1 }, { "plotX", 2 }, { "plotY", 2 } }, luz = { { "bilet", 10 } } },
		{ mur = { { "silomierz", 1 }, { "kule", 2 }, { "wycinanka", 2 }, { "lawka", 1 } }, luz = { { "konfetti", 12 } } }, -- pokaż, co potrafisz
		{ tyl = { "statek" }, mur = { { "girX", 1 }, { "girY", 1 }, { "beczka", 2 } }, luz = { { "prazona", 10 } } },
		{ mur = { { "wata", 4 }, { "lizak", 4 }, { "laska", 5 } }, luz = { { "cukierek", 22 } } }, -- cukrowy zagajnik
	},
}
L.KTO = {
	r = "i4klaun i4klaun i4klaun", p = "i4balon i4balon", b = "i4popc i4klaun i4klaun", o = "i4noga i4klaun i4klaun", s = "i4noga i4balon", e = "i4popc i4noga", f = "i4klaun i4balon i4noga", g = "i4popc i4balon", N = "i4lapa",
}

-- ---------- niedźwiedź armata ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i4boris", "please keep your arms, legs and tail inside the cannon"
L.RADA = "When Boris climbs into the cannon, hit the cannon. It turns around, and so does his luck."
function L.start(N) Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P1.MOWA, Rz.P1.KOT, Rz.P1.RADAK, Rz.RYBKA
return L
