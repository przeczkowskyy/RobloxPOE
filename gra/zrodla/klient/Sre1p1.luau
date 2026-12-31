--!native
--!optimize 2
-- Średniowiecze 1, poziom 1: ARCHERS' MEADOW. Łąka łuczników: tory do strzelania, bele słomy, stawy z kaczkami i pełno kwiatów. Rządzi BULLSEYE BERTIE (Sre1p1b.luau).
local PAL = require(script.Parent.Paleta)
local H = require(script.Parent.Sre1n)
local Bo = require(script.Parent.Sre1p1b)
local M = require(script.Parent.Sre1p1m)
local Z = require(script.Parent.Sre1z)
local L = {}
local floor, abs, sin = math.floor, math.abs, math.sin
L.N, L.MO, L.WAGA = "ARCHERS' MEADOW", 5.2, { 3.6, 2.5 }
L.T, L.RU, L.POC, L.SCENKI, L.SMIERC, L.STANY = Bo.T, Bo.RU, Bo.POC, Bo.SCENKI, Bo.SMIERC, Bo.STANY
L.BOSS, L.WEJ = "s1jez", "never misses. ask his foot"
L.RADA = "The flags show the wind: arrows land where it blows them. And he can't resist a perfect bullseye."
L.KTO = {
	r = "s1mysz s1mysz s1mysz", t = "s1mysz s1mysz", o = "s1kogut s1mysz", s = "s1bard s1mysz s1mysz", e = "s1namiot", f = "s1kogut s1bard", g = "s1namiot s1mysz", N = "s1kurnik",
}
L.LOSUJ = { gr = { r = 6, t = 3, o = 5, s = 4, e = 3, f = 3, g = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 3, jez = 1 }
L.ODC = { PAL.s1zolt, .06, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- arena to wielka tarcza strzelecka wykoszona w trawie: jasne koła i złoty środek
			local r = q.r
			if r < 2.2 then return "s1czer", 1 end
			if r < 3 or r > 8.2 and r < 9 or r > 14.4 and r < 15.2 then return "s1bial", 1 end
			if r > 18 and r < 19 then return "s1dep", 1 end
			return (floor(r / 3) % 2 == 0 and "s1traw" or "s1trawj"), 0
		end
		if q.sz < 1.5 then return "s1dep", 1 end
		if q.rd and q.rd > 10.8 and q.rd < 11.8 then return "s1bial", 1 end
		if q.mokro then return "s1trawc", 0 end
		-- dzika łąka: plamy jasnej i ciemnej trawy
		local f = sin(x * .5 + 1.7 * sin(y * .23)) + sin(y * .41 + 1.3 * sin(x * .19))
		return f > .7 and "s1trawj" or f > -.6 and "s1traw" or "s1trawc", 0
	end,
	brzeg = { "sitowie", .5, "kwiat", .3 }, naWodzie = { { "lilia", .1 }, { "kaczka", .035 } },
	sciany = { { "bela", 14, 6 }, { "krzak", 16, 5 }, { "cel", 10, 9 }, { "lukw", 8, 10 }, { "donica", 8, 10 }, { "beczka", 5, 14 }, { "lampa", 9, 15 } },
	luz = { { "kepa", 130, 1.3 }, { "kwiat", 150, 1.1 }, { "strzala", 46, 2.4 }, { "slomka", 40, 2 } },
	jezioro = { "wozek" },
	arena = { tyl = { "trybuna", "trybuna" }, mur = { { "bela", 7 }, { "cel", 5 }, { "lawa", 2 }, { "lukw", 2 } }, luz = { { "strzala", 26 }, { "kwiat", 16 } } },
	duza = { tyl = { "trybuna" }, mur = { { "cel", 4 }, { "bela", 4 } }, luz = { { "strzala", 14 } } },
	tematy = {
		{ mur = { { "cel", 5 }, { "bela", 3 } }, luz = { { "strzala", 16 } } }, -- tor łuczniczy
		{ mur = { { "krzak", 5 }, { "donica", 3 } }, luz = { { "kwiat", 34 } } }, -- kwietna polana
		{ tyl = { "katapulta" }, mur = { { "bela", 4 }, { "skrzynka", 1 } }, luz = { { "slomka", 18 } } },
		{ mur = { { "ognisko", 1 }, { "lawa", 2 }, { "lukw", 3 } }, luz = { { "strzala", 10 } } }, -- obóz łuczników
		{ tyl = { "trybuna" }, mur = { { "quintain", 2 }, { "lawa", 2 } }, luz = { { "slomka", 12 }, { "konfetti", 10 } } },
		{ mur = { { "wozek", 1 }, { "jablka", 3 }, { "bela", 2 } }, luz = { { "slomka", 10 }, { "kwiat", 10 } } },
		{ mur = { { "konik", 1 }, { "beczka", 3 }, { "krzak", 2 } }, luz = { { "podkowa", 6 }, { "kwiat", 12 } } },
	},
}
function L.start(N) Bo.Be_ = N.Be Bo.start(N) L.kot = N.kot end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, M.ILE) end
L.podloga = Bo.podloga
-- motyle nad łąką
local R = require(script.Parent.Rysik)
local function motyl(f) local o = R.model(f < 4 and 30 or -40, 1.1) local k = f < 4 and PAL.s1bial or PAL.s1niebj local e = ({ 10, 40, 66, 40 })[f % 4 + 1] o:m(0, 0, 0, .6, 2.4, .7, PAL.tusz) for q = -1, 1, 2 do o:at(0, 0, .04, 0, 1, 0, -q * e):m(q * 1.6, 0, 0, 2.6, 2.6, .5, k) end return R.duszek(o, { prog = .4, hatch = false }) end
function L.duszki(dodaj, duszek, czas)
	H.pylki(dodaj, function(k, f, n) return duszek(k, f, n) end, czas, L.kot, "s1motyl", function(f) return motyl(f % 8) end, 4, { co = 9, rzad = 4, v = .35 })
	Bo.duszki(dodaj, duszek, czas)
end
for k, v in Z.sre1p1 do L[k] = v end
L.GLOSY = {
	P = {}, B = { s1jez = { ryczy = { "g_borsuk", 1.2, 1.1 }, s1luk = { "drewno", .5, 1.4 }, s1kula = { "g_turla", 1, 1.2 }, s1robin = { "g_borsuk", .7, 1.5 }, s1cele = { "g_borsuk", .7, 1.7 }, s1celownik = { "g_wdech", .8, 1.4 }, s1uklon = { "g_smiechM", .7, 1.1 }, s1utkn = { "g_borsuk", .8, 2 }, oglusz = { "g_borsuk", .8, 1.6 } } },
	
}
H.rejestr(L.POC, M.ILE, Bo.FR)
function L.krok() H.goscie() end
return L
