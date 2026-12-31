--!native
--!optimize 2
-- Średniowiecze 5, poziom 2: GRIMHOLD COURTYARDS. Dziedzińce wieczorem: ogrody z żywopłotów, fontanna króla, dzień prania, plac z dybami, na końcu scena w romby. Rządzi JINGLES THE JESTER (Sre5p2b.luau).
-- Czego tu nie ma, bierze się z Sre5.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local Bo = require(script.Parent.Sre5p2b)
local L = { POC = Bo.POC, T = Bo.T, RU = Bo.RU, STANY = Bo.STANY, SCENKI = Bo.SCENKI, SMIERC = Bo.SMIERC, podloga = Bo.podloga }
local floor, abs = math.floor, math.abs
L.N, L.MO, L.WAGA = "GRIMHOLD COURTYARDS", 6.3, { 7, 3.15 }
L.BOSS, L.WEJ = "s5jing", "tough crowd, nice knees"
L.RADA = "Sad mask means opposite day: stand on red. And hit the boxes, so they punch him instead of you."
L.KTO = { r = "s5paz s5paz s5paz", p = "s5swiecz s5paz s5paz", o = "s5straz s5paz s5paz", s = "s5krzak s5krzak", e = "s5stol s5krzak", f = "s5straz s5krzak", g = "s5stol s5swiecz", b = "s5krzak s5swiecz", N = "s5gniaz" }
function L.start(N) L.kot = N.kot Bo.start(N) end
function L.rysuj(w, duszek, czas, r) local q = Bo.M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(Bo.M.WYG, l, duszek) H.pociski(Bo.POC, l, duszek, Bo.M.ILE) end

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 6, p = 5, o = 4, s = 3, e = 3, f = 3, g = 2, b = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0, jez = 0 }
L.ODC = { PAL.srnie2, .13, 1 }
L.KRAJ = {
	rozstaw = 4.6, prog = 5.2, areny = "kuku",
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, (math.atan2(q.dy, q.dx) / math.pi + 1) * 8
			if r > 17.8 then return "s5bruc", 1 end
			if r > 17 or r > 6 and r < 6.7 then return "s5zlo", 1 end
			local u = (floor((q.dx + q.dy + 60) / 4) + floor((q.dy - q.dx + 60) / 4)) % 2
			if r < 6 then return floor(a) % 2 == 0 and "s5dywc" or "s5zlo", 1 end
			return u == 0 and "s5magj" or "s5fio", 1                                    -- arlekin w romby
		end
		local s = H.szlak(x, y, q)
		if s < 1.7 then return (floor(x) * 3 + floor(y) * 5) % 7 < 2 and "s5bruc" or "s5bru", 1 end
		if q.dw < 1.5 then return "s5bruc", 1 elseif q.dw < 2.5 and q.pole == "kuku" then return "s5mar", 1 end
		if q.rd and q.rd < 6.4 then return q.rd > 5.6 and "s5mar" or (floor(x) + floor(y)) % 2 == 0 and "s5bru" or "s5bruc", 1 end
		return q.s > .4 and "s5trac" or "s5tra", 0
	end,
	spod = function() return "s5trac" end,
	sciany = { { "zywoplot", 14, 6 }, { "kwiaty", 12, 7 }, { "lampa", 12, 9 }, { "kot", 5, 13 }, { "budka", 5, 14 }, { "posag", 4, 14 }, { "slup", 5, 13 } },
	luz = { { "trawka", 120, 1.3 }, { "kwiatek", 60, 1.8 }, { "platki", 24, 3 }, { "kamyk", 20, 3 } },
	arena = { tyl = { "scena" }, tron = false, mur = { { "lampa", 5 }, { "kwiaty", 4 }, { "manekin", 2 }, { "slup", 3 } }, luz = { { "konfetti", 40 } } },
	duza = { tyl = { "okna", "schody" }, pole = "kuku", mur = { { "kot", 2 }, { "kwiaty", 2 }, { "lampa", 2 } }, luz = { { "platki", 10 }, { "kwiatek", 10 } } },
	tematy = {
		{ pole = "ogrod", mur = { { "zywoplot", 6 }, { "kot", 2 }, { "kwiaty", 2 } }, luz = { { "kwiatek", 20 }, { "trawka", 10 } } }, -- ogród żywopłotów
		{ pole = "kuku", mur = { { "fontanna", 1 }, { "kwiaty", 3 } }, luz = { { "platki", 12 } } }, -- fontanna króla
		{ pole = "kuku", mur = { { "pranie", 3 }, { "studnia", 1 }, { "worki", 1 } }, luz = { { "trawka", 12 } } }, -- dzień prania
		{ pole = "ogrod", mur = { { "manekin", 4 }, { "slup", 2 }, { "budka", 1 } }, luz = { { "kamyk", 8 } } }, -- plac musztry
		{ pole = "kuku", tyl = { "schody" }, mur = { { "budka", 2 }, { "lampa", 2 }, { "posag", 1 } }, luz = { { "kwiatek", 8 } } }, -- wartownia
		{ pole = "kuku", tyl = { "okna" }, mur = { { "dyby", 3 }, { "slup", 2 } }, luz = { { "okruch", 12 } } }, -- plac z dybami
	},
}
L.TEREN = H.teren({ moc = .5 })
-- płatki róż niesione wiatrem
local function platek(f) local o = R.model(45 + f * 30, 1) o:at(0, 0, .1, 0, 1, f * 30):m(0, 0, 0, 1.5, 1, .4, f % 2 == 0 and PAL.s5roz or PAL.s5dywj) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) if L.kot then H.pylki(dodaj, duszek, czas, L.kot, "s5platek", platek, 4, { v = .16, rzad = 2, opada = true, wx = 2, wy = 1 }) end Bo.duszki(dodaj, duszek, czas) end
if script.Parent:FindFirstChild("Sre5z") then for k, v in require(script.Parent.Sre5z).sre5p2 do L[k] = v end end
if script.Parent:FindFirstChild("Sre5g") then L.GLOSY = require(script.Parent.Sre5g).p2 end
return L
