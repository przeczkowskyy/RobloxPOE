--!native
--!optimize 2
-- Średniowiecze 5, poziom 1: GRIMHOLD CELLARS. Zaplecze zamku: królewska kuchnia, piwnice z sokiem jabłkowym, spiżarnie, zapomniany loch, na końcu skarbiec. Rządzi CHESTER THE MIMIC (Sre5p1b.luau).
-- Czego tu nie ma, bierze się z Sre5.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local Bo = require(script.Parent.Sre5p1b)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, podloga = Bo.podloga, krok = Bo.krok }
local floor, abs = math.floor, math.abs
L.N, L.MO, L.WAGA = "GRIMHOLD CELLARS", 6.2, { 6.5, 3.7 }
L.BOSS, L.WEJ = "s5chest", "please do not feed the furniture"
L.RADA = "Read the label before you grab it. Hit him hard while he pretends to be furniture and he is busted."
L.KTO = { r = "s5paz s5paz s5paz", p = "s5swiecz s5paz s5paz", o = "s5straz s5paz s5paz", s = "s5swiecz s5swiecz", e = "s5stol s5paz", f = "s5straz s5swiecz", g = "s5stol s5swiecz", b = "s5straz s5straz", N = "s5gniaz" }
function L.start(N) L.kot = N.kot Bo.start(N) end
function L.rysuj(w, duszek, czas, r) if w.typ == "s5chest" then return Bo.rysuj(w, duszek, czas, r) end local q = Bo.M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(Bo.M.WYG, l, duszek) H.pociski(Bo.POC, l, duszek, Bo.M.ILE) Bo.zadania(l, duszek) end

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 6, p = 5, o = 4, s = 3, e = 3, f = 3, g = 2, b = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0, jez = 0 }
L.ODC = { PAL.s5chl, .12, .98 }
L.KRAJ = {
	rozstaw = 4.6, prog = 5.2, areny = "kuku",
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			if r < 6.4 then return r > 5.6 and "s5zlo" or H.lapa(q.dx, q.dy, 5) and "s5zlo" or "s5mag", 1 end
			if r > 12.4 and r < 13.2 then return "s5zlo", 1 end
			if r > 17.4 then return (floor(x) + floor(y)) % 2 == 0 and "s5zlo" or "s5mag", 1 end
			return (floor((x + 200) / 2) + floor((y + 200) / 2)) % 2 == 0 and "s5mag" or "s5magj", 1
		end
		local s = H.szlak(x, y, q)
		if q.pole == "kuchnia" then
			if q.dw < 1.5 then return "s5dywc", 1 end
			return (floor(x) + floor(y)) % 2 == 0 and "s5pla" or "s5plac", 1
		end
		if s < 1.5 then return s > 1 and "s5drec" or (q.l or 0) % 3 == 1 and "s5bru" or "s5dre", 1 end   -- pomost z desek na beczki
		if q.rd and q.rd < 5 then return q.rd > 4.2 and "s5drec" or q.k == 1 and "s5pla" or "s5plac", 1 end
		if q.dw < 1.5 then return "s5bruc", 1 end
		local m = (q.l or 0) % 3
		if m == 1 then return (floor(y) + floor(x / 4) * 2) % 3 == 0 and "s5drec" or "s5dre", 1 end     -- podłoga z desek
		if m == 2 then return q.k == 1 and "s5mag" or "s5bruc", 1 end
		return (floor(x) * 3 + floor(y) * 5) % 7 < 2 and "s5bruc" or "s5bru", 1
	end,
	spod = function() return "s5bruc" end,
	sciany = { { "beczki", 18, 6 }, { "worki", 16, 7 }, { "swiecznik", 12, 9 }, { "zbroja", 5, 14 }, { "kociol", 4, 16 }, { "slup", 5, 14 }, { "dyby", 3, 20 } },
	luz = { { "okruch", 44, 2.2 }, { "swieczki", 26, 3 }, { "kamyk", 40, 2 }, { "monetki", 24, 3 } },
	arena = { tyl = { "wrota" }, tron = false, mur = { { "zloto", 9 }, { "swiecznik", 4 }, { "zbroja", 2 }, { "beczki", 2 } }, luz = { { "monetki", 44 }, { "swieczki", 6 } } },
	duza = { tyl = { "piec", "kominek" }, pole = "kuku", mur = { { "stol", 2 }, { "kociol", 1 }, { "worki", 2 }, { "beczki", 1 } }, luz = { { "okruch", 14 } } },
	tematy = {
		{ pole = "kuchnia", tyl = { "piec" }, mur = { { "stol", 1 }, { "kociol", 2 }, { "worki", 2 } }, luz = { { "okruch", 16 } } }, -- królewska kuchnia
		{ pole = "kuku", mur = { { "beczki", 6 }, { "swiecznik", 1 } }, luz = { { "swieczki", 4 } } }, -- piwnica z sokiem jabłkowym
		{ pole = "kuku", mur = { { "worki", 5 }, { "tort", 1 }, { "beczki", 1 } }, luz = { { "okruch", 10 } } }, -- spiżarnia
		{ pole = "kuku", tyl = { "wrota" }, mur = { { "zloto", 4 }, { "zbroja", 2 } }, luz = { { "monetki", 20 } } }, -- skarbczyk
		{ pole = "kuku", mur = { { "dyby", 3 }, { "slup", 2 }, { "lampa", 2 } }, luz = { { "kamyk", 14 } } }, -- loch za niezjedzone buraki
		{ pole = "kuku", tyl = { "schody" }, mur = { { "manekin", 3 }, { "zbroja", 3 } }, luz = { { "kamyk", 8 } } }, -- izba straży
	},
}
L.TEREN = H.teren({ dach = { PAL.s5dyw, PAL.s5dywc, PAL.s5dywj } })
-- pył w świetle świec
function L.duszki(dodaj, duszek, czas) if L.kot then H.pylki(dodaj, duszek, czas, L.kot, "s5pylek", L.baza.pylek, 4, { v = .1, rzad = 3 }) end Bo.duszki(dodaj, duszek, czas) end
if script.Parent:FindFirstChild("Sre5z") then for k, v in require(script.Parent.Sre5z).sre5p1 do L[k] = v end end
if script.Parent:FindFirstChild("Sre5g") then L.GLOSY = require(script.Parent.Sre5g).p1 end
return L
