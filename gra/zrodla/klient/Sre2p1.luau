--!native
--!optimize 2
-- Średniowiecze 2, poziom 1: THE SCRIPTORIUM. Drewniane sale pełne regałów, pulpitów i rozlanego atramentu; arena to rozłożona księga. Rządzi BROTHER INKWELL (Sre2p1b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local Bo = require(script.Parent.Sre2p1b)
local M = require(script.Parent.Sre2p1m)
local Z = require(script.Parent.Sre2z)
local L = {}
local floor, abs, sin = math.floor, math.abs, math.sin
L.N, L.MO, L.WAGA = "THE SCRIPTORIUM", 5.6, { 3.8, 2.55 }
L.T, L.RU, L.POC, L.SCENKI, L.SMIERC, L.STANY = Bo.T, Bo.RU, Bo.POC, Bo.SCENKI, Bo.SMIERC, Bo.STANY
L.BOSS, L.WEJ = "s2skr", "one more typo and he snaps"
L.RADA = "His lines only cut when he adds the full stop. Destroy his drawings and he will cry over them."
L.KTO = {
	r = "s2knot s2knot s2knot", t = "s2knot s2knot s2ksieg", o = "s2ksieg s2ksieg", s = "s2ksieg s2knot s2knot", e = "s2gar", f = "s2kret s2ksieg", g = "s2kret s2knot s2knot", N = "s2kalam",
}
L.LOSUJ = { gr = { r = 5, t = 4, o = 5, s = 4, e = 2, f = 4, g = 3 }, ile = 34, N = 3, boss = "M", duze = "EAE", staw = 2, jez = 1 }
L.ODC = { PAL.s2dach, .1, 1.02 }
L.MAPA = "s2klep"
L.KRAJ = {
	rozstaw = 4.9, prog = 6.4,
	zie = function(x, y, q)
		if q.r then
			-- arena to otwarta księga: dwie strony z tekstem, czerwony inicjał, grzbiet i oprawa
			local a, b = q.dx, q.dy local u, v = abs(a), abs(b)
			if u > 16.4 or v > 15.4 then return u < 17.6 and v < 16.6 and "s2dyw" or floor(y) % 4 == 0 and "s2klep" or "s2klepj", 1 end
			if u < .9 then return "s2podj", 1 end
			if a < -8 and a > -14 and b > 5.4 and b < 11.4 then return (u > 13 or a > -9 or b < 6.4 or b > 10.4) and "s2szni" or (abs(a + 11) + abs(b - 8.4) < 1.6) and "s2perg" or "s2szcz", 1 end -- inicjał
			if u > 2 and u < 15 and v < 13.6 then local w = floor(b + 200) if w % 3 == 0 and floor(a + 200 + w * 1.7) % 7 > 0 and not (a < -7 and b > 4.6) then return "s2podj", 1 end end
			return "s2perg", 1
		end
		if q.sz < 1.2 then return "s2dyw", 1 end
		if q.rd and q.rd < 5 then return q.rd > 4 and "s2perg" or (floor(x) + floor(y)) % 2 == 0 and "s2dyw" or "s2szni", 1 end
		-- deski: szerokie klepki, co kawałek jaśniejsza
		return (floor(y / 2 + 200) * 5 + floor((x + floor(y / 2 + 200) * 3) / 6 + 200) * 3) % 4 == 0 and "s2klep" or "s2klepj", 1
	end,
	spod = function() return "s2klep" end,
	brzeg = { "sitowie", .35, "pioro", .2 }, naWodzie = { { "lilia", .05 } },
	sciany = { { "regal", 18, 8 }, { "pulpit", 14, 8 }, { "ksiazki", 18, 5 }, { "globus", 8, 13 }, { "swiecznik", 12, 11 }, { "kadz", 7, 14 }, { "swiece", 10, 9 } },
	luz = { { "kartki", 130, 1.4 }, { "pioro", 40, 2.8 }, { "kleks", 34, 3 }, { "swieczka", 34, 3.2 } },
	jezioro = { "kadz" },
	arena = { tyl = { "regal", "regal", "regal" }, mur = { { "regal", 4 }, { "ksiazki", 6 }, { "globus", 1 }, { "swiecznik", 4 }, { "kadz", 2 } }, luz = { { "kartki", 16 }, { "pioro", 5 }, { "kleks", 5 } } },
	duza = { tyl = { "regal", "regal" }, mur = { { "pulpit", 4 }, { "regal", 3 } }, luz = { { "kartki", 22 } } },
	tematy = {
		{ tyl = { "regal", "regal" }, mur = { { "ksiazki", 5 }, { "globus", 1 } }, luz = { { "kartki", 18 } } }, -- biblioteka
		{ mur = { { "pulpit", 6 }, { "swiecznik", 2 } }, luz = { { "kartki", 24 }, { "pioro", 8 } } }, -- sala pisarzy
		{ mur = { { "kadz", 4 }, { "ksiazki", 1 } }, luz = { { "kleks", 14 }, { "pioro", 4 } } }, -- warzelnia atramentu
		{ mur = { { "globus", 2 }, { "regal", 3 }, { "posag", 1 } }, luz = { { "kartki", 12 } } }, -- gabinet map
		{ tyl = { "organy" }, mur = { { "lawka", 3 }, { "swiecznik", 2 } }, luz = { { "swieczka", 8 }, { "kartki", 8 } } },
		{ mur = { { "witraz", 2 }, { "pulpit", 2 }, { "swiece", 3 } }, luz = { { "swieczka", 12 } } },
		{ mur = { { "regal", 6 } }, luz = { { "kartki", 10 }, { "kleks", 4 } } }, -- labirynt półek
	},
}
function L.start(N) Bo.start(N) L.kot = N.kot end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, M.ILE) end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, M.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- kartki krążące w powietrzu
local function kart(f) local o = R.model(f * 60, 1.1) o:at(0, 0, .1, 0, 1, ({ 10, 50, 80, 40 })[f % 4 + 1], f * 20):m(0, 0, 0, 2.6, 3.4, .4, f % 2 == 0 and PAL.s2perg or PAL.s2wosk) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s2kart", kart, 4, { co = 9, rzad = 4, v = .16, opada = true, wx = 2, wy = 1 }) Bo.duszki(dodaj, duszek, czas) end
for k, v in Z.sre2p1 do L[k] = v end
L.GLOSY = {
	P = {
		s2slim = { cz = { "g_slina", .5, .8 }, at = { "bron", .5, 1.1 }, st = {} }, s2zaj = { cz = { "pisk", .5, 1.1 }, at = { "g_wdech", .5, 1.7 }, st = {} }, s2ryb = { cz = { "g_slina", .5, 1.6 }, at = { "g_plusk", .5, 1.6 }, st = {} },
	},
	B = { s2skr = { ryczy = { "g_borsuk", 1.2, .8 }, s2kreska = { "papier", .8, 1.2 }, s2rysuje = { "g_borsuk", .6, 1.3 }, s2kleksy = { "g_borsuk", .6, 1 }, s2gumka = { "g_borsuk", .8, .8 }, s2abc = { "ksiega", 1, .8 }, s2podpis = { "g_smiechM", .7, 1 }, oglusz = { "g_borsuk", .8, 1.4 } } },
}
return L
