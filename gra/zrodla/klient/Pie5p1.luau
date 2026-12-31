--!native
--!optimize 2
-- Piekło 5, poziom 1: BRIDGE OF HISSES, mosty nad przepaścią, które prowadzą do twierdzy. Po obu stronach wielkie kocie posągi, w szczelinach świeci koci świat. Drogę zagradzają HISS & HERS (Pie5p1b.luau).
local PAL = require(script.Parent.Paleta)
local Bo, Rz = require(script.Parent.Pie5p1b), require(script.Parent.Pie5c)
local L = {}
local floor = math.floor
L.N, L.MO = "BRIDGE OF HISSES", 8.8
L.LOSUJ = { gr = { r = 6, p = 4, b = 3, o = 4, s = 3, e = 2, f = 5, g = 2 }, ile = 34, N = 3, staw = 7, jez = 2 }
L.ODC = { PAL.i5tonc, .14, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena na dwie połowy: czerwona HISS i błękitna HERS, a między nimi jasny most
			local r = q.r
			if r < 18.6 then
				local s = (q.dx + q.dy) * .707 if r > 17.2 then return "i5zlo", 1 end
				if math.abs(s) < 1.3 then return math.abs(s) > .8 and "i5zlo" or q.k == 1 and "i5pla" or "i5plac", 1 end
				local v = (q.dy - q.dx) * .707 local h = s < 0 and s + 8.2 or s - 8.2 -- wielkie serce po każdej stronie
				local a, b = math.abs(h) / 3.9, (v + .6) / 3.9 if (a * a + b * b - 1) ^ 3 - a * a * b * b * b < 0 then return "i5pla", 1 end
				if r > 13.4 and r < 15 then return "i5murc", 1 end
				return s < 0 and "i5sztc" or "i5tonc", 1
			end
			return q.k == 1 and "i5zie" or "i5ziec", 0
		end
		if q.sz < 1.7 then return floor(x + y + 400) % 3 == 0 and "i5plac" or "i5pla", 1 elseif q.sz < 2.3 then return "i5murc", 1 end -- most z jasnych płyt
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return q.k == 1 and "i5mur" or "i5murc", 1 end
		return L.baza.ziemia(q)
	end,
	sciany = { { "posag", 9, 11 }, { "lancX", 9, 8 }, { "lancY", 9, 8 }, { "kolumna", 9, 9 }, { "lampa", 10, 13 }, { "kratX", 7, 9 }, { "kratY", 7, 9 }, { "iglica", 8, 9 }, { "krysztal", 8, 9 }, { "kolumnaL", 5, 12 }, { "pekn", 6, 15 }, { "gruz", 7, 9 } },
	luz = { { "okruch", 100, 1.5 }, { "drapy", 60, 1.9 }, { "iskry", 50, 2.2 }, { "kostki", 40, 2.4 }, { "trawa", 34, 2.6 } },
	jezioro = {},
	arena = { tron = false, tyl = { "luk" }, mur = { { "posag", 2 }, { "znicz", 4 }, { "lancX", 1 }, { "lancY", 1 }, { "kolumna", 2 }, { "krysztal", 2 } }, luz = { { "drapy", 10 }, { "okruch", 8 } } },
	duza = { mur = { { "posag", 4 }, { "znicz", 2 }, { "kolumna", 2 } }, luz = { { "okruch", 14 }, { "trawa", 8 } } },
	tematy = {
		{ mur = { { "posag", 4 }, { "lampa", 1 } }, luz = { { "okruch", 12 } } }, -- aleja posągów
		{ mur = { { "pekn", 4 }, { "krysztal", 3 } }, luz = { { "trawa", 32 } } },
		{ mur = { { "lapa", 2 }, { "leb", 1 }, { "gruz", 4 } }, luz = { { "okruch", 24 } } },
		{ tyl = { "luk" }, mur = { { "kolumnaL", 2 }, { "kolumna", 2 } }, luz = { { "okruch", 14 } } },
		{ mur = { { "lancX", 3 }, { "lancY", 3 }, { "klodka", 3 } }, luz = { { "iskry", 10 } } }, -- kłódki zakochanych
		{ mur = { { "iglica", 5 }, { "krysztal", 5 } }, luz = { { "iskry", 16 } } },
		{ mur = { { "dzwon", 1 }, { "kratX", 2 }, { "kratY", 2 }, { "sztX", 1 }, { "sztY", 1 } }, luz = { { "drapy", 12 } } },
	},
}
L.KTO = {
	r = "i5kic i5kic i5kic", p = "i5zjawa i5kic", b = "i5straz i5kic i5kic", o = "i5garg i5kic i5kic", s = "i5garg i5zjawa", e = "i5straz i5garg", f = "i5kic i5zjawa i5garg", g = "i5straz i5zjawa", N = "i5klapa",
}

-- ---------- bliźniaczki ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i5hiss", "one burns, one freezes, both scratch"
L.RADA = "When they stretch the thread, run away from its middle. It snaps, and both sisters fall over."
function L.start(N) Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
L.podloga = Bo.podloga
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P1.MOWA, Rz.P1.KOT, Rz.P1.RADAK, Rz.KLODKA
return L
