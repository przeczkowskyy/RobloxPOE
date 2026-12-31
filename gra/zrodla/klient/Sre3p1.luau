--!native
--!optimize 2
-- Średniowiecze 3, poziom 1: ALCHEMIST ROW. Zaułek alchemików: ciemny bruk, rynsztok ze świecącą miksturą, alembiki, kotły, regały kolb i miedziane rury. Rządzi PROFESSOR FIZZWICK (Sre3p1b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local Bo = require(script.Parent.Sre3p1b)
local M = require(script.Parent.Sre3p1m)
local Z = require(script.Parent.Sre3z)
local L = {}
local floor, abs, sin, cos, pi, sqrt = math.floor, math.abs, math.sin, math.cos, math.pi, math.sqrt
L.N, L.MO, L.WAGA, L.MAPA = "ALCHEMIST ROW", 6, { 4, 2.65 }, "s3blo"
L.T, L.RU, L.POC, L.SCENKI, L.SMIERC, L.STANY = Bo.T, Bo.RU, Bo.POC, Bo.SCENKI, Bo.SMIERC, Bo.STANY
L.BOSS, L.WEJ = "s3fiz", "don't try this at home"
L.RADA = "Two puddles of different colours react when they touch. Make it happen next to him."
L.KTO = {
	r = "s3zlod s3zlod s3zlod", t = "s3zlod s3zlod s3piek", o = "s3sowa s3sowa", s = "s3piek s3piek", e = "s3drzw", f = "s3sowa s3zlod s3zlod", g = "s3drzw s3zlod", N = "s3krat",
}
L.LOSUJ = { gr = { r = 5, t = 5, o = 4, s = 4, e = 3, f = 4, g = 3 }, ile = 34, N = 3, boss = "M", duze = "EAE", staw = 1, jez = 0 }
L.ODC = { PAL.s3dact, .12, 1 }
-- odległość punktu od odcinka: do rysowania kredowego koła
local function odc(x, y, x0, y0, x1, y1) local a, b = x1 - x0, y1 - y0 local t = math.max(0, math.min(1, ((x - x0) * a + (y - y0) * b) / (a * a + b * b))) return sqrt((x - x0 - a * t) ^ 2 + (y - y0 - b * t) ^ 2) end
local W3 = {} for i = 0, 2 do local a = i * 2 * pi / 3 + 2.356 W3[i + 1] = { cos(a) * 11.6, sin(a) * 11.6 } end
L.KRAJ = {
	rozstaw = 4.4, prog = 5.4,
	zie = function(x, y, q)
		if q.r then
			-- wielkie koło przemiany: dwa okręgi, trójkąt i trzy barwne tarcze w jego rogach
			local r, a, b = q.r, q.dx, q.dy
			if r > 16.6 and r < 17.8 or r > 14.8 and r < 15.6 then return "s3plytj", 1 end
			for i, k in W3 do local d = sqrt((a - k[1]) ^ 2 + (b - k[2]) ^ 2) if d < 2.6 then return ({ "s3czem", "s3niem", "s3zolm" })[i], 1 end if d < 3.7 then return "s3plytj", 1 end end
			if r < 2 then return "s3plytj", 1 end if r > 4.2 and r < 5.2 then return "s3plyt", 1 end
			for i = 1, 3 do local k, l = W3[i], W3[i % 3 + 1] if odc(a, b, k[1], k[2], l[1], l[2]) < .6 then return "s3plyt", 1 end end
			return (floor(x / 2 + 200) + floor(y / 2 + 200)) % 2 == 0 and "s3blo" or "s3bloc", 1
		end
		if q.sz < 1 then return (floor(x) * 3 + floor(y) * 5) % 7 < 2 and "s3plyt" or "s3bloj", 1 end
		if q.sz > 2.4 and q.sz < 3.3 then return "s3ala", 1 end -- rynsztok z miksturą
		if q.rd and q.rd > 4 and q.rd < 5 then return "s3plyt", 1 end
		return (floor(x + floor(y / 2) % 2 + 200) // 2 + floor(y / 2 + 200)) % 2 == 0 and "s3blo" or (floor(x) * 5 + floor(y) * 3) % 11 < 2 and "s3bloj" or "s3bloc", 1
	end,
	spod = function() return "s3bloc" end,
	woda = { "s3ala", "s3ala", "s3wodaj" }, brzeg = { "butelki", .3, "kamyki", .2 }, naWodzie = { { "lilia", .04 } },
	sciany = { { "kolbka", 16, 8 }, { "alembik", 12, 10 }, { "kociol", 12, 9 }, { "regalf", 12, 9 }, { "stolik", 10, 9 }, { "rury", 12, 9 }, { "latarnia", 10, 12 }, { "beczka", 10, 7 } },
	luz = { { "butelka", 70, 2 }, { "butelki", 40, 2.6 }, { "barwna", 60, 2.4 }, { "papier", 40, 2.8 }, { "kreda", 26, 4 }, { "kamyki", 40, 2.2 } },
	jezioro = { "kociol" },
	arena = { tyl = { "dom", "baszta" }, mur = { { "alembik", 4 }, { "kolbka", 5 }, { "regalf", 3 }, { "kociol", 3 }, { "rury", 3 }, { "stolik", 2 } }, luz = { { "butelka", 12 }, { "papier", 10 }, { "barwna", 6 } } },
	duza = { tyl = { "dom" }, mur = { { "kociol", 2 }, { "regalf", 3 }, { "kolbka", 3 } }, luz = { { "barwna", 10 }, { "butelki", 8 } } },
	tematy = {
		{ mur = { { "alembik", 4 }, { "beczka", 3 }, { "latarnia", 1 } }, luz = { { "butelki", 12 }, { "barwna", 6 } } }, -- gorzelnia mikstur
		{ mur = { { "regalf", 5 }, { "stolik", 2 } }, luz = { { "papier", 16 }, { "butelka", 8 } } }, -- skład kolb
		{ mur = { { "kociol", 4 }, { "drewno", 2 } }, luz = { { "barwna", 14 }, { "kamyki", 6 } } }, -- kuchnia kotłów
		{ mur = { { "rury", 5 }, { "alembik", 2 } }, luz = { { "barwna", 8 }, { "kamyki", 8 } } }, -- kotłownia
		{ tyl = { "baszta" }, mur = { { "stolik", 3 }, { "kolbka", 3 } }, luz = { { "kreda", 8 }, { "papier", 12 } } }, -- pracownia w baszcie
		{ mur = { { "kolbka", 7 } }, luz = { { "butelka", 18 }, { "barwna", 6 } } }, -- wielkie kolby
		{ tyl = { "dom" }, mur = { { "kram", 3 }, { "latarnia", 2 }, { "skrzynki", 2 } }, luz = { { "butelki", 14 } } }, -- targ z miksturami
	},
}
function L.start(N) Bo.start(N) L.kot = N.kot end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, M.ILE) end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, M.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- barwne bąble unoszące się z rynsztoków
local function babel(f) local o = R.model(45, 1) local s = ({ 1, 1.7, 2.2, 1.4 })[f % 4 + 1] o:m(0, 0, 0, s, s, s, ({ PAL.s3alaj, PAL.s3zii, PAL.s3fio, PAL.papier })[f % 4 + 1]) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s3babl", babel, 4, { co = 7, rzad = 3, v = .24 }) Bo.duszki(dodaj, duszek, czas) end
for k, v in Z.sre3p1 do L[k] = v end
L.GLOSY = {
	P = {},
	B = { s3fiz = { ryczy = { "g_smiechM", 1.2, 1.3 }, s3butl = { "g_szczur", .7, 1.1 }, s3miesz = { "g_babelki", 1, 1 }, s3rosnie = { "mikstura", 1, .8 }, s3maly = { "g_piskK", 1, 1.5 }, s3domino = { "g_smiechM", .6, 1.6 }, s3kocio = { "g_smiechM", .9, 1.2 }, s3wywrot = { "g_babelki", 1, .6 }, s3kokt = { "g_smiechM", 1.1, 1.1 }, oglusz = { "g_szczur", .9, .6 } } },
}
return L
