--!native
--!optimize 2
-- Piekło 5, poziom 2: THE NINTH LIFE, sale twierdzy, w których koty czekają na następne życie. Drapaki jak drzewa, czerwone dywany, dzwony i zegar z dziewięcioma łapami. Rządzi tu NINE LIVES (Pie5p2b.luau), a po korytarzach toczy się BALL & CHAIN (Pie5p2r.luau).
local PAL = require(script.Parent.Paleta)
local Bo, Re, Rz = require(script.Parent.Pie5p2b), require(script.Parent.Pie5p2r), require(script.Parent.Pie5c)
local L = {}
local floor, atan2, pi, sqrt, cos, sin = math.floor, math.atan2, math.pi, math.sqrt, math.cos, math.sin
L.N, L.MO = "THE NINTH LIFE", 8.9
L.LOSUJ = { gr = { r = 4, p = 3, b = 3, o = 3, s = 3, e = 2, f = 4, g = 2, c = 5, d = 3 }, ile = 35, N = 3, staw = 2 }
L.ODC = { PAL.i5fioj, .14, .98 }
L.ZYC, L.ZR = 9, 13.4 -- dziewięć serc w kole, po jednym na życie: siadają na nich duchy poprzednich żyć bossa
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r < 18.6 then
				for i = 1, 9 do local a = i * 2 * pi / 9 + pi * .75 local u, v = q.dx - cos(a) * L.ZR, q.dy - sin(a) * L.ZR if u * u + v * v < 3.75 ^ 2 then local A, B = L.baza.znak(x, y, q, cos(a) * L.ZR, sin(a) * L.ZR) local d = A * A + B * B if d < 3.6 ^ 2 then return d > 3.1 ^ 2 and "i5zlo" or L.baza.serce(A, B, 2) and "i5roz" or "i5fioc", 1 end end end
				if r > 17.4 then return "i5zlo", 1 elseif r > 9.2 and r < 9.9 then return "i5zlo", 1 elseif r < 5 then local A, B = L.baza.znak(x, y, q, 0, 0) if L.baza.serce(A, B, 3.1) then return "i5roz", 1 end end
				-- wskazówka po wskazówce: jasne i ciemne kliny, jak na tarczy zegara
				return floor(atan2(q.dy, q.dx) / (2 * pi) * 18 + 36.75) % 2 == 0 and "i5mur" or "i5murc", 1
			end
			return q.k == 1 and "i5zie" or "i5ziec", 0
		end
		if q.sz < 1.5 then return "i5sztc", 1 elseif q.sz < 2.2 then return "i5zlo", 1 end -- czerwony dywan
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return q.k == 1 and "i5sztc" or "i5murc", 1 end
		-- posadzka w kratę, tam gdzie sala się nie zawaliła
		if q.s > .12 then return (floor(x / 3 + 100) + floor(y / 3 + 100)) % 2 == 0 and "i5mur" or "i5murc", 1 end
		return L.baza.ziemia(q)
	end,
	sciany = { { "drapak", 14, 7 }, { "sztX", 10, 8 }, { "sztY", 10, 8 }, { "kolumna", 9, 9 }, { "znicz", 9, 12 }, { "lampa", 8, 14 }, { "klodka", 5, 13 }, { "skrzynka", 6, 10 }, { "beczka", 6, 10 }, { "kratX", 6, 9 }, { "kratY", 6, 9 }, { "misa", 4, 16 } },
	luz = { { "drapy", 100, 1.5 }, { "kostki", 50, 2 }, { "okruch", 50, 2 }, { "iskry", 40, 2.4 }, { "trawa", 16, 3 } },
	arena = { tron = false, tyl = { "wieza" }, mur = { { "drapak", 4 }, { "sztX", 2 }, { "sztY", 2 }, { "znicz", 4 }, { "posag", 1 } }, luz = { { "drapy", 12 } } },
	duza = { tyl = { "wieza" }, mur = { { "drapak", 3 }, { "sztX", 1 }, { "sztY", 1 }, { "misa", 1 } }, luz = { { "drapy", 16 } } },
	tematy = {
		{ mur = { { "drapak", 7 } }, luz = { { "drapy", 26 } } }, -- drapakowy las
		{ mur = { { "kratX", 4 }, { "kratY", 4 }, { "klodka", 2 } }, luz = { { "kostki", 14 } } }, -- cele
		{ tyl = { "wieza" }, mur = { { "widly", 2 }, { "skrzynka", 2 }, { "sztX", 1 } }, luz = { { "drapy", 10 } } },
		{ mur = { { "dzwon", 3 }, { "znicz", 2 } }, luz = { { "iskry", 14 } } }, -- dzwon na każde życie
		{ mur = { { "skrzynka", 5 }, { "beczka", 4 }, { "mysz", 1 } }, luz = { { "kostki", 10 } } }, -- spiżarnia
		{ mur = { { "posag", 2 }, { "misa", 2 }, { "znicz", 2 } }, luz = { { "iskry", 12 } } },
		{ mur = { { "pekn", 3 }, { "drapak", 2 } }, luz = { { "trawa", 28 } } }, -- pokój z widokiem
	},
}
L.KTO = {
	r = "i5kic i5kic i5kic", p = "i5zjawa i5kic", b = "i5straz i5kic i5kic", o = "i5garg i5kic i5kic", s = "i5garg i5zjawa", e = "i5straz i5garg", f = "i5kic i5zjawa i5garg", g = "i5straz i5zjawa", c = "i5kula i5kic", d = "i5kula i5kula", N = "i5klapa",
}

-- ---------- kot o dziewięciu życiach ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i5nine", "you will have to win nine times"
L.RADA = "Count his tails. He swipes on the side that has fewer of them, so stand on the other one."
L.T.i5kula, L.POC.i5hak = Re.T.i5kula, Re.POC.i5hak for _, s in Re.STANY do table.insert(L.STANY, s) end
function L.start(N) Bo.start(N, L.RU) Re.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return (w.typ == "i5kula" and Re or Bo).rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) for _, q in { Re, Bo } do q.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end end
function L.podloga(ekran) Re.podloga(ekran) Bo.podloga(ekran) end
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P2.MOWA, Rz.P2.KOT, Rz.P2.RADAK, Rz.ZYCIE
return L
