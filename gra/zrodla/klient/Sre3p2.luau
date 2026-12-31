--!native
--!optimize 2
-- Średniowiecze 3, poziom 2: QUARANTINE LANE. Ulica na kwarantannie: drzwi zabite deskami, barykady, kadzidła, namioty z łóżkami, zielarskie stragany i słoje z pijawkami. Dochodzi MEASLY WEASEL, a rządzi DOCTOR CORVUS (Sre3p2b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local Bo = require(script.Parent.Sre3p2b)
local M = require(script.Parent.Sre3p2m)
local Z = require(script.Parent.Sre3z)
local L = {}
local floor, abs, sin, cos, pi, sqrt = math.floor, math.abs, math.sin, math.cos, math.pi, math.sqrt
L.N, L.MO, L.WAGA, L.MAPA = "QUARANTINE LANE", 6.1, { 4.05, 2.7 }, "s3tynkc"
L.T, L.RU, L.POC, L.SCENKI, L.SMIERC, L.STANY = Bo.T, Bo.RU, Bo.POC, Bo.SCENKI, Bo.SMIERC, Bo.STANY
L.T.s3lasic = { n = "MEASLY WEASEL", hp = 290, exp = 126, zl = { 33, 53 }, r = .85, wys = 2.9, pas = 3.7, prog = 9, hoj = 2, od = 23, go = 42, re = .3, glos = { "g_mysz", .8, .8 }, odr = .5, zyw = 10, kol = { PAL.s3chlj, PAL.s3niem, PAL.s3szal, PAL.s3cze } }
L.BOSS, L.WEJ = "s3dok", "the cure is worse than the cold"
L.RADA = "Roll to shake off his leeches, then catch the fat ones before they crawl back to him."
L.KTO = {
	r = "s3lasic s3lasic", t = "s3zlod s3zlod s3zlod", o = "s3sowa s3sowa", s = "s3lasic s3piek", e = "s3drzw", f = "s3lasic s3sowa", g = "s3drzw s3lasic", w = "s3zlod s3zlod s3lasic", N = "s3krat",
}
L.LOSUJ = { gr = { r = 5, t = 4, o = 3, s = 4, e = 3, f = 4, g = 3, w = 4 }, ile = 35, N = 3, boss = "M", duze = "EAE", staw = 0, jez = 0 }
L.ODC = { PAL.s3zie, .13, 1.02 }
L.KRAJ = {
	rozstaw = 4.6, prog = 5,
	zie = function(x, y, q)
		if q.r then
			-- arena podzielona na trzy części, w środku krzyż medyka
			local r, a, b = q.r, q.dx, q.dy
			if abs(a) < 1 and abs(b) < 3 or abs(b) < 1 and abs(a) < 3 then return "s3ala", 1 end
			if r < 4.6 then return "s3plytj", 1 end if r < 5.6 then return "s3plyt", 1 end
			if r > 17 and r < 18.4 then return "s3plyt", 1 end
			local k = (math.deg(math.atan2(b, a)) + 360) % 120 if abs((k + 60) % 120 - 60) * r < 46 then return "s3plytj", 1 end
			local s = floor(((math.deg(math.atan2(b, a)) + 360) % 360) / 120) local sza = (floor(x / 2 + 200) + floor(y / 2 + 200)) % 2 == 0
			if s == 0 then return sza and "s3bruk" or "s3brukc", 1 elseif s == 1 then return sza and "s3brukf" or "s3bloj", 1 end return sza and "s3des" or "s3desc", 1
		end
		if q.sz < 1.1 then return floor(x + y + 400) % 3 == 0 and "s3desc" or "s3des", 1 end -- kładka z desek
		if q.rd and q.rd < 2.4 then return "s3plytj", 1 end
		if q.sz > 5 and q.s > .1 then return (floor(x) * 5 + floor(y) * 3) % 9 < 2 and "s3zie" or "s3brukf", (floor(x) * 5 + floor(y) * 3) % 9 < 2 and 0 or 1 end
		return (floor(x) * 3 + floor(y) * 7) % 13 < 2 and "s3plyt" or (floor(x + floor(y / 2) % 2 + 200) // 2 + floor(y / 2 + 200)) % 2 == 0 and "s3brukf" or "s3bloj", 1
	end,
	spod = function() return "s3bloc" end,
	woda = { "s3woda", "s3ala", "s3wodaj" }, brzeg = { "sitowie", .4, "kamyki", .2 }, naWodzie = { { "lilia", .1 } },
	sciany = { { "zabity", 14, 9 }, { "barykada", 16, 7 }, { "kadzidlo", 14, 8 }, { "namiocik", 10, 10 }, { "lozko", 12, 7 }, { "ziolarz", 8, 11 }, { "sloj", 10, 8 }, { "strach", 6, 14 }, { "latarnia", 8, 13 } },
	luz = { { "piorka", 60, 2.2 }, { "ziele", 60, 2.4 }, { "papier", 26, 3.4 }, { "butelka", 30, 3 }, { "kaluza", 30, 3.6 }, { "kepa", 40, 2.4 }, { "kamyki", 40, 2.2 } },
	jezioro = { "sloj" },
	arena = { tyl = { "zabity", "dom" }, mur = { { "barykada", 5 }, { "kadzidlo", 4 }, { "namiocik", 3 }, { "sloj", 4 }, { "lozko", 3 }, { "strach", 1 } }, luz = { { "piorka", 14 }, { "ziele", 8 }, { "papier", 6 } } },
	duza = { tyl = { "zabity" }, mur = { { "namiocik", 3 }, { "lozko", 3 }, { "kadzidlo", 2 } }, luz = { { "ziele", 10 }, { "piorka", 8 } } },
	tematy = {
		{ mur = { { "namiocik", 3 }, { "lozko", 4 }, { "kadzidlo", 1 } }, luz = { { "papier", 10 }, { "ziele", 6 } } }, -- lazaret
		{ mur = { { "ziolarz", 3 }, { "sloj", 1 }, { "latarnia", 1 } }, luz = { { "ziele", 18 } } }, -- zielarka
		{ mur = { { "sloj", 6 }, { "stolik", 2 } }, luz = { { "butelka", 10 }, { "kaluza", 5 } } }, -- skład pijawek
		{ mur = { { "barykada", 6 }, { "beczka", 3 } }, luz = { { "papier", 12 }, { "kamyki", 8 } } }, -- barykada
		{ tyl = { "zabity" }, mur = { { "zabity", 1 }, { "kadzidlo", 4 } }, luz = { { "piorka", 14 }, { "kaluza", 4 } } }, -- zabite domy
		{ mur = { { "strach", 3 }, { "ziolarz", 1 }, { "wozek", 2 } }, luz = { { "piorka", 18 }, { "kepa", 10 } } }, -- podwórko kruków
		{ mur = { { "pranie", 2 }, { "lozko", 2 }, { "studnia", 1 } }, luz = { { "kaluza", 8 }, { "ziele", 8 } } }, -- pralnia
	},
}
function L.start(N)
	Bo.start(N) L.kot = N.kot
	local G, Be, RU = N.G, N.Be, L.RU
	local u32 = function(k) return R.u32(R.hx(k)) end local cSM, KIC = u32(PAL.s3ziej), { PAL.s3ziej, PAL.s3tynkz, PAL.papier }
	-- MEASLY WEASEL: nabiera powietrza i KICHA na kilka kroków do przodu; samą ją przy tym odrzuca i ląduje na grzbiecie
	function RU.s3lasic(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s3kicha" then
			if w.t < .2 then N.obrot(w, G.cel(w, dx, dy), 700 * dt) elseif not w.bum then w.bum = true G.dzwiek("g_wdech", .5, 1.8) Be.stozek(w.x, w.y, w.rot, 30, 6.6, .44, N.sila(w, 21, 27), w, function() G.dzwiek("g_pop", .8, .7) G.dzwiek("g_syk", .4, 1.8) local x, y = G.kier(w.rot) for i = 1, 5 do N.sypnij(w.x + x * i * 1.2, w.y + y * i * 1.2, i * .3, 4, KIC, 5) end end, { od = .5, kolor = cSM }) end
			if w.t > .64 and w.t < .96 then local x, y = G.kier(w.rot) G.rusz(w, -x * 13 * dt, -y * 13 * dt) w.z = math.sin((w.t - .64) / .32 * pi) * 1.1 end
			if w.t > .98 then w.z, w.bum = 0, nil N.nowyStan(w, "s3upada") end
		elseif w.stan == "s3upada" then
			if not w.bum then w.bum = true G.dzwiek("cialo", .5, 1.4) N.sypnij(w.x, w.y, .7, 6, KIC, 3) end
			if w.t > 1.5 then w.bum = nil N.nowyStan(w, "stoi") w.odp = N.los(.5, 1) end
		else
			if not gon then return true end
			w.odp = math.max(0, (w.odp or .4) - dt) N.obrot(w, G.kat(dx, dy), 420 * dt)
			if w.odp <= 0 and d < 5.6 then w.bum = nil N.nowyStan(w, "s3kicha") return end
			if d > 4.6 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		end
	end
end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(L.POC, l, duszek, M.ILE) end
L.podloga, L.czysc = Bo.podloga, Bo.czysc
H.rejestr(L.POC, M.ILE, Bo.FR)
function L.krok(dt) H.goscie() Bo.krok(dt) end
-- krucze piórka i pasemka dymu
local function pyl(f) if f < 4 then return M.POC.s3pior(f) end local o = R.model(45, 1) local s = ({ 1.4, 2, 2.4, 1.8 })[f % 4 + 1] o:m(0, 0, 0, s, s, s, PAL.s3tynkz) return R.duszek(o, { prog = .4, hatch = false, cien = false }) end
function L.duszki(dodaj, duszek, czas) H.pylki(dodaj, duszek, czas, L.kot, "s3pylk", pyl, 8, { co = 8, rzad = 3, v = .2, opada = true }) Bo.duszki(dodaj, duszek, czas) end
for k, v in Z.sre3p2 do L[k] = v end
L.GLOSY = {
	P = { s3lasic = { cz = { "g_mysz", .3, .7 }, at = { "g_mysz", .6, .8 }, st = { s3upada = { "g_piskK", .4, 1.3 } } }, s3pij = { cz = { "g_slina", .2, 1.5 }, at = { "g_slina", .5, 1.3 } } },
	B = { s3dok = { ryczy = { "g_kruk", 1.2, .7 }, s3dziob = { "g_kruk", .6, 1.1 }, s3hop = { "g_lopot", .7, 1.1 }, s3pijaw = { "g_babelki", .9, .8 }, s3kwar = { "g_kruk", .8, .8 }, s3recep = { "papier", .9, .9 }, s3stado = { "g_kruk", 1.1, 1 }, s3lyz = { "g_kruk", 1.1, .8 }, s3boi = { "g_kruk", 1.1, 1.5 }, oglusz = { "g_kruk", .8, .6 } } },
}
return L
