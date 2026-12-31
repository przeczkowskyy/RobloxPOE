--!native
--!optimize 2
-- Średniowiecze 1, poziom 2: MAYPOLE FAIR. Majowy jarmark: stragany, karuzela, girlandy i kwiaty na piaszczystych alejkach. Nowy potwór: MAY GOOSE. Rządzi THE MERRY MAYPOLE (Sre1p2b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local Bo = require(script.Parent.Sre1p2b)
local M = require(script.Parent.Sre1p2m)
local Z = require(script.Parent.Sre1z)
local L = {}
local floor, abs, sin, cos, pi, max, sqrt = math.floor, math.abs, math.sin, math.cos, math.pi, math.max, math.sqrt
local g = Random.new()
L.N, L.MO, L.WAGA = "MAYPOLE FAIR", 5.3, { 3.65, 2.5 }
L.T, L.RU, L.POC, L.SCENKI, L.SMIERC, L.STANY = Bo.T, Bo.RU, Bo.POC, Bo.SCENKI, Bo.SMIERC, Bo.STANY
L.T.s1ges = { n = "MAY GOOSE", hp = 215, exp = 100, zl = { 25, 40 }, r = .8, wys = 2.6, pas = 3.6, prog = 9, hoj = 2, od = 22, go = 44, re = .25, glos = { "g_kruk", .8, .8 }, odr = .5, zyw = 10, kol = { PAL.s1bial, PAL.s1bialc, PAL.s1zolt, PAL.s1roza } }
for _, s in { "s1ghonk", "s1gpog", "s1gdysz" } do table.insert(L.STANY, s) end
L.BOSS, L.WEJ = "s1slup", "may the force be ribbons"
L.RADA = "If his ribbon winds you up, run back around him the other way. Then he gets the knot."
L.KTO = {
	r = "s1mysz s1mysz s1ges", t = "s1ges s1ges", o = "s1kogut s1mysz", s = "s1bard s1ges", e = "s1namiot s1ges", f = "s1bard s1mysz s1mysz", g = "s1namiot", p = "s1ges s1ges s1mysz", N = "s1kurnik",
}
L.LOSUJ = { gr = { r = 5, t = 4, o = 2, s = 4, e = 3, f = 3, g = 3, p = 4 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 2, jez = 1 }
L.ODC = { PAL.s1roza, .1, 1.02 }
L.KRAJ = {
	rozstaw = 4.8, prog = 6.4,
	zie = function(x, y, q)
		if q.r then
			-- wydeptane kółko tancerzy: ślimak z piasku i trawy, w środku klomb
			local r = q.r
			if r < 2.4 then return "s1ziec", 0 end
			if r > 18 then return r < 19.2 and "s1bial" or q.k == 1 and "s1traw" or "s1trawj", r < 19.2 and 1 or 0 end
			local a = (math.atan2(q.dy, q.dx) / (2 * pi) * 6 + r / 3) % 6
			return a < .55 and "s1bial" or floor(a) % 2 == 0 and "s1pias" or "s1dep", 1
		end
		if q.sz < 2.1 then return floor(x + y + 400) % 5 == 0 and "s1dep" or "s1pias", 1 end
		if q.rd and q.rd < 10 then return floor(q.rd / 2) % 2 == 0 and "s1pias" or "s1trawj", floor(q.rd / 2) % 2 == 0 and 1 or 0 end
		if q.mokro then return "s1trawc", 0 end
		local f = sin(x * .33) * sin(y * .29) return f > .35 and "s1trawj" or q.k == 1 and "s1traw" or "s1trawj", 0
	end,
	brzeg = { "kwiat", .5, "sitowie", .2 }, naWodzie = { { "lilia", .14 }, { "kaczka", .05 } },
	sciany = { { "donica", 14, 7 }, { "stoisko", 10, 13 }, { "krzak", 12, 6 }, { "lampa", 12, 12 }, { "jablka", 9, 10 }, { "beczka", 8, 11 }, { "wozek", 5, 18 }, { "pacholek", 10, 9 } },
	luz = { { "konfetti", 130, 1.5 }, { "kwiat", 130, 1.2 }, { "kepa", 60, 1.6 } },
	jezioro = { "fontanna" },
	arena = { tyl = { "karuzela", "majek" }, mur = { { "stoisko", 3 }, { "donica", 6 }, { "lawa", 3 }, { "lampa", 4 }, { "majek", 1 } }, luz = { { "konfetti", 30 }, { "kwiat", 22 } } },
	duza = { tyl = { "karuzela" }, mur = { { "stoisko", 3 }, { "lampa", 3 }, { "lawa", 2 } }, luz = { { "konfetti", 22 } } },
	tematy = {
		{ mur = { { "stoisko", 4 }, { "jablka", 3 }, { "lampa", 1 } }, luz = { { "konfetti", 14 } } }, -- targ
		{ tyl = { "scena" }, mur = { { "lawa", 4 }, { "donica", 2 } }, luz = { { "konfetti", 24 } } }, -- teatrzyk
		{ tyl = { "majek", "majek" }, mur = { { "donica", 5 } }, luz = { { "kwiat", 34 } } },
		{ mur = { { "fontanna", 1 }, { "lawa", 3 }, { "krzak", 4 } }, luz = { { "kwiat", 22 } } },
		{ tyl = { "karuzela" }, mur = { { "pacholek", 4 }, { "stoisko", 1 } }, luz = { { "konfetti", 20 } } },
		{ mur = { { "lawa", 4 }, { "beczka", 4 }, { "ognisko", 1 } }, luz = { { "slomka", 10 }, { "konfetti", 8 } } }, -- piknik
		{ mur = { { "wozek", 2 }, { "jablka", 4 }, { "konik", 1 } }, luz = { { "slomka", 12 } } },
		{ mur = { { "krzak", 7 }, { "donica", 4 } }, luz = { { "kwiat", 40 } } }, -- ogród
	},
}
function L.start(N)
	Bo.start(N) L.kot = N.kot
	local G, Be, obrot, gonKota, nowyStan, sila, los, sypnij = N.G, N.Be, N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local PIO = { PAL.s1bial, PAL.s1bialc, PAL.s1stalj }
	-- MAY GOOSE: trąbi tak, że odrzuca, a potem goni z szyją przy ziemi i szczypie. Długo nie wytrzyma
	function L.RU.s1ges(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s1ghonk" then
			if w.t < .32 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
			if not w.bum and w.t > .06 then w.bum = true Be.stozek(w.x, w.y, G.cel(w, dx, dy), 34, 5.6, .5, sila(w, 17, 22), w, function() G.dzwiek("g_kruk", 1.1, .6) G.dzwiek("g_miech", .8, 1.8) G.wstrzas(2) Be.ciag(w.x, w.y, 6.5, -9, .28, w) end, { od = .5 }) end
			if w.t > .95 then w.bum = nil nowyStan(w, "s1gpog") end
		elseif w.stan == "s1gpog" then
			w.faza += dt * 14 obrot(w, G.cel(w, dx, dy), 460 * dt) if d > 1.1 then gonKota(w, dx, dy, 8.8, dt) end
			w.co = (w.co or .3) - dt
			if d < 1.9 and w.co <= 0 then w.co = .62 local x, y = G.kier(w.rot) Be.strefa(w.x + x * 1.2, w.y + y * 1.2, 1.2, .26, sila(w, 12, 16), w, function(X, Y) G.dzwiek("pyk", .8, .8) sypnij(X, Y, .3, 2, PIO, 3) end) end
			if g:NextNumber() < dt * 5 then sypnij(w.x, w.y, .5, 1, PIO, 3) end
			if w.t > 2.6 then w.co = nil nowyStan(w, "s1gdysz") end
		elseif w.stan == "s1gdysz" then if w.t > 1.4 then nowyStan(w, "stoi") w.odp = los(.4, 1.2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .6)) - dt) obrot(w, G.cel(w, dx, dy), 400 * dt)
			if w.odp <= 0 and d < 5 then w.bum = nil nowyStan(w, "s1ghonk") return end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) else w.stan = "stoi" end
		else return true end
	end
end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, M.ILE) for k = 1, 6 do for f = 0, 1 do table.insert(l, function() duszek("s1ws" .. k .. f, M.wstega, k, f) end) end end end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, M.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- płatki kwiatów lecą nad jarmarkiem
local function platek(f) local o = R.model(f * 40, 1) o:m(0, 0, 0, 1.8, 1 + f % 2 * .6, .5, f < 2 and PAL.s1roza or PAL.s1bial) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas)
	H.pylki(dodaj, duszek, czas, L.kot, "s1pl2", platek, 4, { co = 7, v = .16, opada = true, wx = 5, wy = -5 })
	Bo.duszki(dodaj, duszek, czas)
end
for k, v in Z.sre1p2 do L[k] = v end
L.GLOSY = {
	P = { s1tanc = { cz = { "pisk", .3, 1.7 }, at = { "g_dzwon", .3, 2 } }, s1dzwon = {} },
	B = { s1slup = { ryczy = { "g_drzewo", 1.2, .6 }, s1strzep = { "g_drzewo", .6, 1.2 }, s1nawija = { "g_smiechM", .8, .7 }, s1tance = { "wiwat", .5, 1.2 }, s1kwiat = { "g_smiechM", .7, .8 }, s1krzesla = { "g_smiechM", .7, .9 }, s1warkocz = { "g_turla", 1, 1 }, s1zapl = { "g_drzewo", 1, 1.4 }, s1pad = { "g_drzewopada", 1, 1.1 }, oglusz = { "g_drzewo", .8, 1.3 } } },
	
}
return L
