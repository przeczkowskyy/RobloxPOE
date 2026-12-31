--!native
--!optimize 2
-- Średniowiecze 2, poziom 2: BELL YARD. Cmentarz pod dzwonnicą: ciemna trawa, nagrobki, cisy, jeżyny i stare dzwony. Nowy potwór: GRAVE MISTAKE. Rządzi QUASIMEOWDO (Sre2p2b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local Bo = require(script.Parent.Sre2p2b)
local M = require(script.Parent.Sre2p2m)
local Z = require(script.Parent.Sre2z)
local L = {}
local floor, abs, sin, cos, pi, max, sqrt = math.floor, math.abs, math.sin, math.cos, math.pi, math.max, math.sqrt
local g = Random.new()
L.N, L.MO, L.WAGA, L.MAPA = "BELL YARD", 5.7, { 3.85, 2.6 }, "s2trawa"
L.T, L.RU, L.POC, L.SCENKI, L.SMIERC, L.STANY = Bo.T, Bo.RU, Bo.POC, Bo.SCENKI, Bo.SMIERC, Bo.STANY
L.T.s2nagrob = { n = "GRAVE MISTAKE", hp = 335, exp = 125, zl = { 32, 50 }, r = 1, wys = 3, pas = 4.2, prog = 8, hoj = 2, od = 18, go = 34, re = .3, glos = { "g_kamien", .8, .7 }, odr = .15, dud = true, zyw = 10, kol = { PAL.s2mur, PAL.s2murj, PAL.s2murc, PAL.s2cisj } }
for _, s in { "s2udaje", "s2pada", "s2wstaje" } do table.insert(L.STANY, s) end
L.BOSS, L.WEJ = "s2dzw", "does the name ring a bell?"
L.RADA = "When bells drop, hit one before his head does, and only when he is close. The midnight clock hand shows the gap."
L.KTO = {
	r = "s2knot s2knot s2nagrob", t = "s2nagrob s2nagrob", o = "s2kret s2kret", s = "s2kret s2knot s2knot", e = "s2gar s2knot", f = "s2kret s2nagrob", g = "s2gar", p = "s2nagrob s2knot s2knot", b = "s2ksieg s2ksieg", N = "s2kalam",
}
L.LOSUJ = { gr = { r = 4, t = 4, o = 3, s = 3, e = 3, f = 4, g = 3, p = 5, b = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 1, jez = 0 }
L.ODC = { PAL.s2szfi, .1, .98 }
L.KRAJ = {
	rozstaw = 5.3, prog = 6.8,
	zie = function(x, y, q)
		if q.r then
			-- arena: wydeptany krąg pod wieżą, w środku kamienna tarcza zegara
			local r = q.r local a = (math.atan2(q.dy, q.dx) / (2 * pi) * 12 + 24.5) % 1
			if r < 2 then return "s2perg", 1 end
			if r < 3 then return "s2podj", 1 end
			if r > 11.4 and r < 12.8 then return abs(a - .5) < .16 and "s2perg" or "s2podj", 1 end
			if r > 17 and r < 18.2 then return "s2podj", 1 end
			if r < 11.4 then return (floor(q.dx / 2 + 200) + floor(q.dy / 2 + 200)) % 2 == 0 and "s2pod" or (r > 7 and "s2trawac" or "s2pod"), 1 end
			return sin(x * .5 + 1.6 * sin(y * .24)) > .1 and "s2trawa" or "s2trawac", 0
		end
		if q.sz < 1.3 then return (floor(x) * 3 + floor(y) * 5) % 7 < 2 and "s2trawac" or "s2podj", 1 end
		if q.rd and q.rd > 5.4 and q.rd < 6.8 then return "s2pod", 1 end
		if q.mokro then return "s2trawac", 0 end
		return sin(x * .42 + 1.7 * sin(y * .2)) + sin(y * .36 + 1.3 * sin(x * .16)) > .3 and "s2trawa" or "s2trawac", 0
	end,
	spod = function() return "s2trawac" end,
	brzeg = { "kepa", .5, "dzwoneczki", .3 }, naWodzie = { { "lilia", .1 } },
	sciany = { { "nagrob", 40, 3.4 }, { "cis", 14, 8 }, { "jezyny", 16, 6 }, { "grobowiec", 9, 13 }, { "posag", 8, 12 }, { "lampion", 12, 12 }, { "dzwonek", 5, 18 }, { "kolumna", 8, 10 } },
	luz = { { "kepa", 150, 1.2 }, { "lisc", 100, 1.7 }, { "dzwoneczki", 60, 1.8 }, { "grzyb", 34, 2.4 }, { "swieczka", 36, 3 }, { "kamyki", 40, 2.2 } },
	jezioro = { "posag" },
	arena = { tyl = { "dzwonnica", "dzwonnica" }, mur = { { "nagrob", 7 }, { "cis", 4 }, { "jezyny", 4 }, { "dzwonr", 2 }, { "lampion", 4 } }, luz = { { "lisc", 24 }, { "kepa", 16 } } },
	duza = { tyl = { "dzwonnica" }, mur = { { "nagrob", 5 }, { "grobowiec", 1 }, { "jezyny", 3 } }, luz = { { "lisc", 18 } } },
	tematy = {
		{ mur = { { "nagrob", 8 }, { "jezyny", 2 } }, luz = { { "dzwoneczki", 18 }, { "swieczka", 5 } } }, -- kwatera
		{ tyl = { "brama" }, mur = { { "grobowiec", 2 }, { "cis", 2 }, { "lampion", 2 } }, luz = { { "lisc", 20 } } }, -- aleja grobowców
		{ tyl = { "dzwonnica" }, mur = { { "dzwonek", 2 }, { "dzwonr", 1 } }, luz = { { "kamyki", 12 }, { "kepa", 12 } } },
		{ mur = { { "jezyny", 8 }, { "cis", 2 } }, luz = { { "grzyb", 10 }, { "lisc", 14 } } }, -- czarne jeżyny
		{ mur = { { "posag", 3 }, { "lawka", 2 }, { "kolumna", 2 } }, luz = { { "dzwoneczki", 14 }, { "swieczka", 6 } } },
		{ tyl = { "arkada" }, mur = { { "nagrob", 5 }, { "swiece", 2 } }, luz = { { "swieczka", 10 }, { "lisc", 12 } } },
		{ mur = { { "studnia", 1 }, { "cis", 3 }, { "nagrob", 3 } }, luz = { { "kepa", 20 }, { "grzyb", 6 } } },
	},
}
function L.start(N)
	Bo.start(N) L.kot = N.kot
	local G, Be, obrot, gonKota, nowyStan, sila, los, sypnij = N.G, N.Be, N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local KAM = { PAL.s2mur, PAL.s2murj, PAL.s2trawac }
	-- GRAVE MISTAKE: udaje nagrobek, aż kotek podejdzie. Potem przewraca się na niego całą płytą i nie umie szybko wstać
	function L.RU.s2nagrob(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s2pada" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 4.9, 1.05, .44, sila(w, 29, 36), w, function() local x, y = G.kier(w.rot) sypnij(w.x + x * 2.6, w.y + y * 2.6, 1.6, 14, KAM, 6) G.dzwiek("g_kamien", 1, .6) G.dzwiek("uderzenie", .9, .7) G.wstrzas(4) end, { od = .3 }) end
			if w.t > 2 then w.bum = nil nowyStan(w, "s2wstaje") end
		elseif w.stan == "s2wstaje" then if w.t > .7 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.5, 1) end
		elseif gon and (w.obudz or d < 3.4 or w.hp < w.mhp) then
			if not w.obudz then w.obudz = true w.odp = 0 G.krag(w.x, w.y, 2, .4) sypnij(w.x, w.y, 1, 10, KAM, 5) G.dzwiek("g_kamien", .8, .9) nowyStan(w, "s2pada") w.bum = nil return end
			w.odp = max(0, (w.odp or .4) - dt) local r = obrot(w, G.cel(w, dx, dy), 300 * dt)
			if d < 4.2 and w.odp <= 0 and abs(r) < 40 then w.bum = nil nowyStan(w, "s2pada") return end
			if d > 2.4 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else if w.stan ~= "s2udaje" then nowyStan(w, "s2udaje") end w.obudz = nil if not gon then return true end end
	end
end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, M.ILE) for f = 0, 1 do table.insert(l, function() duszek("s2szn" .. f, M.sznur, f) end) end end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, M.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- świetliki nad trawą
local function swietl(f) local o = R.model(45, 1) local s = ({ 1, 1.6, 2, 1.4 })[f % 4 + 1] o:m(0, 0, 0, s, s, s, f % 4 == 2 and PAL.papier or PAL.s2plom) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s2swtl", swietl, 4, { co = 7, rzad = 3, v = .22 }) Bo.duszki(dodaj, duszek, czas) end
for k, v in Z.sre2p2 do L[k] = v end
L.GLOSY = {
	P = {},
	B = { s2dzw = { ryczy = { "g_borsuk", 1.2, .6 }, s2ser = { "rzut", .7, .8 }, s2dzwony = { "g_smiechM", .8, .7 }, s2bieg = { "g_smiechM", .6, .9 }, s2lina = { "g_smiechM", .7, 1.1 }, s2hust = { "g_lopot", 1, .8 }, s2kuranty = { "g_borsuk", .6, 1 }, s2polnoc = { "g_wdech", 1, .6 }, s2dysz = { "g_wdech", .8, 1.2 }, oglusz = { "g_borsuk", .8, 1.6 } } },
}
return L
