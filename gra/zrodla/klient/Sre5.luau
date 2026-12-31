--!native
--!optimize 2
-- Średniowiecze 5: CASTLE GRIMHOLD, trzeci poziom i cała kraina. Komnaty króla: szachownica z marmuru, czerwone dywany, biblioteka, sala uczt, galeria portretów, na końcu sala tronowa.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre5n)
local M = require(script.Parent.Sre5m)
local L = { RU = {}, POC = {}, SCENKI = {} }
L.N, L.MO, L.MAPA, L.WAGA = "CASTLE GRIMHOLD", 6.4, "s5dyw", { 6, 2.7 }
local floor, abs, atan2 = math.floor, math.abs, math.atan2
local sin, cos, pi, max, min, sqrt = math.sin, math.cos, math.pi, math.max, math.min, math.sqrt
local PAP = PAL.papier
local g = Random.new()

-- ---------- lista (opis pól w Bestie.luau) ----------
L.T = {
	s5paz = { n = "ERRAND PAGE", hp = 122, exp = 84, zl = { 23, 38 }, r = .7, wys = 2.3, pas = 3, prog = 7, hoj = 1, od = 21, go = 38, re = .2, glos = { "g_mysz", .5, 1.3 }, odr = .8, zyw = 10, kol = { PAL.s5dyw, PAL.s5dac, PAL.s5mys, PAL.s5swi } },
	s5straz = { n = "NIGHT SHIFT GUARD", hp = 262, exp = 134, zl = { 36, 57 }, r = .95, wys = 3, pas = 3.9, prog = 9, hoj = 2, od = 20, go = 40, re = .3, glos = { "g_goliat", .6, 1.4 }, odr = .3, panc = 18, zyw = 15, kol = { PAL.s5zel, PAL.s5zelj, PAL.s5dyw, PAL.s5chl } },
	s5swiecz = { n = "GRUMPY CANDELABRA", hp = 168, exp = 116, zl = { 30, 48 }, r = .8, wys = 2.7, pas = 3.6, prog = 8, hoj = 2, od = 24, go = 42, re = .3, glos = { "rzmetal", .5, 1.5 }, odr = .6, panc = 10, zyw = 20, kol = { PAL.s5zlo, PAL.s5zloj, PAL.s5swi, PAL.s5ogi } },
	s5stol = { n = "TABLE FOR TWELVE", hp = 440, exp = 162, zl = { 48, 74 }, r = 1.3, wys = 2.4, pas = 3.6, prog = 12, hoj = 2, od = 20, go = 38, re = .3, glos = { "drewno", .8, .7 }, odr = .1, panc = 12, zyw = 10, dud = true, kol = { PAL.s5dre, PAL.s5drej, PAL.s5swi, PAL.s5dyw } },
	s5krzak = { n = "ROYAL TOPIARY", hp = 205, exp = 118, zl = { 34, 54 }, r = .9, wys = 2.5, pas = 3.6, prog = 9, hoj = 2, od = 20, go = 38, re = .3, glos = { "g_drzewo", .5, 1.6 }, odr = .4, zyw = 25, kol = { PAL.s5tra, PAL.s5traj, PAL.s5trac, PAL.s5roz } },
	s5herold = { n = "HERALD HERON", hp = 215, exp = 128, zl = { 38, 60 }, r = .8, wys = 3.3, pas = 4.1, prog = 8, hoj = 2, od = 24, go = 42, re = .3, glos = { "g_kruk", .6, 1.5 }, odr = .5, zyw = 10, kol = { PAL.s5kap, PAL.s5zlo, PAL.s5dyw, PAP } },
	s5zabaw = { n = "WIND-UP KNIGHT", hp = 62, exp = 26, zl = { 8, 13 }, r = .55, wys = 1.7, pas = 2.4, prog = 5, hoj = 1, od = 22, go = 40, re = .2, glos = { "g_zebatka", .4, 1.9 }, odr = 1, panc = 10, zyw = 0, tar = nil, kol = { PAL.s5zelj, PAL.s5zel, PAL.s5zlo, PAL.s5dyw } },
	s5gniaz = { n = "TOY CASTLE", hp = 720, exp = 224, zl = { 66, 102 }, r = 1.5, wys = 3.4, pas = 4.8, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "s5zabaw", kon = "PLAYTIME IS OVER", kol = { PAL.s5roz, PAL.s5swi, PAL.s5rozc, PAL.s5zlo } },
}
L.KTO = {
	r = "s5paz s5paz s5paz", p = "s5swiecz s5paz s5paz", o = "s5straz s5paz s5paz", s = "s5herold s5herold", e = "s5stol s5herold", f = "s5straz s5swiecz s5herold", g = "s5stol s5straz", b = "s5swiecz s5swiecz", N = "s5gniaz",
}
for k, f in M.POC do L.POC[k] = f end
L.STANY = { "s5dzga", "s5kleks", "s5potyk", "s5zamach", "s5ciach", "s5mierzy", "s5pchniecie", "s5spi", "s5rzut", "s5ciemno", "s5pali", "s5wierzga", "s5bryka", "s5tupie", "s5galop", "s5tnie", "s5zwis", "s5czai", "s5skok", "s5laduje", "s5otrzep", "s5nabiera", "s5trabi", "s5kaszle", "s5czyta" }

-- ---------- zachowania ----------
function L.start(N)
	local G, Be, poc, RU = N.G, N.Be, N.poc, L.RU
	local obrot, gonKota, sila, los, sypnij = N.obrot, N.gonKota, N.sila, N.los, N.sypnij
	local cOG, cZL, cLI = O.c(PAL.s5ogi), O.c(PAL.s5zlo), O.c(PAL.s5traj)
	local ISK, MET, LIS, DRE, INKA = { PAL.s5ogi, PAL.s5ogj, PAL.s5swi }, { PAL.s5zelj, PAL.s5zel, PAP }, { PAL.s5tra, PAL.s5traj, PAL.s5trac }, { PAL.s5dre, PAL.s5drej, PAL.s5swi }, { PAL.tusz, PAL.s5dacc }
	local function dalej(w, s) w.stan, w.t, w.kro, w.bum = s, 0, 0, nil end
	local function odpocz(w, a, b) dalej(w, "stoi") w.odp = los(a, b) end

	-- ERRAND PAGE: dźga zwojem jak kopią, z daleka strzepuje atrament z pióra. Co trzeci raz potyka się o własny zwój
	function RU.s5paz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5dzga" then
			if w.t < .24 then obrot(w, G.cel(w, dx, dy), 460 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 3.7, .7, .24, sila(w, 19, 24), w, function() G.dzwiek("rzut", .6, 1.5) end, { od = .4 }) end
			if w.t > .34 and w.t < .48 then local x, y = G.kier(w.rot) G.rusz(w, x * 10 * dt, y * 10 * dt) end
			if w.t > .7 then w.nr = (w.nr or 0) + 1 if w.nr % 3 == 0 then dalej(w, "s5potyk") G.dzwiek("g_piskK", .5, 1.5) else odpocz(w, .5, 1) end end
		elseif w.stan == "s5kleks" then
			if w.t < .4 then obrot(w, G.cel(w, dx + G.zx(w, .3), dy + G.zy(w, .3)), 420 * dt)
			elseif not w.bum then w.bum = true local x, y = G.kier(w.rot) G.dzwiek("rzskora", .5, 1.7) local r = min(8, max(3, d)) local X, Y = w.x + x * r, w.y + y * r
				Be.strefa(X, Y, 1.25, .55, sila(w, 13, 17), w, function(a, b) G.dzwiek("pyk", .5, .6) sypnij(a, b, .9, 8, INKA, 4) Be.kaluza(a, b, 1.2, 1.8, { dmg = 0, ef = "lep", kolor = O.c(PAL.s5dacc) }) end)
				table.insert(poc, { typ = "s5atrament", x = w.x + x, y = w.y + y, z = 1.6, vx = (X - w.x - x) / .55, vy = (Y - w.y - y) / .55, t = 0, dl = .55, r = .1, dmg = 0, kto = w, wy = true, fr = function(p) p.z = 1.6 * (1 - p.t / .55) + sin(min(1, p.t / .55) * pi) * 2.2 return floor(p.t * 10) % 2 end }) end
			if w.t > .8 then w.nr = (w.nr or 0) + 1 odpocz(w, .8, 1.4) end
		elseif w.stan == "s5potyk" then if w.t < .16 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) end if w.t > 1.4 then odpocz(w, .2, .5) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 460 * dt)
			if w.odp <= 0 then if d < 3.1 then dalej(w, "s5dzga") return elseif d > 4.6 and d < 8 and (w.nr or 0) % 2 == 1 then dalej(w, "s5kleks") return end end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, w.odp > 0 and d < 4 and 3 or 6.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- NIGHT SHIFT GUARD: młynek halabardą, zaraz potem pchnięcie. Po dwóch atakach zasypia na stojąco, bo jest po dwunastu godzinach
	function RU.s5straz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5zamach" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 340 * dt)
			elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 78, 4.6, .36, sila(w, 27, 34), w, function() G.dzwiek("rzmiecz", .9, .7) G.wstrzas(3) end, { od = .5 }) end
			if w.t > .56 then dalej(w, "s5ciach") end
		elseif w.stan == "s5ciach" then if w.t > .4 then if d < 7.4 then dalej(w, "s5mierzy") else odpocz(w, .3, .6) end end
		elseif w.stan == "s5mierzy" then
			if w.t < .26 then obrot(w, G.cel(w, dx, dy), 420 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 7, .7, .34, sila(w, 25, 31), w, function() G.dzwiek("rzmiecz", .7, 1.1) end, { od = .5 }) end
			if w.t > .6 then dalej(w, "s5pchniecie") end
		elseif w.stan == "s5pchniecie" then
			if w.t < .12 then local x, y = G.kier(w.rot) G.rusz(w, x * 13 * dt, y * 13 * dt) end
			if w.t > .46 then w.nr = (w.nr or 0) + 1 dalej(w, "s5spi") G.dzwiek("g_miech", .5, .6) end
		elseif w.stan == "s5spi" then if w.t > 1.9 then odpocz(w, .4, .9) G.dzwiek("rzmetal", .5, 1.4) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt)
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.odp <= 0 and d < 4.1 then dalej(w, "s5zamach") G.dzwiek("g_goliat", .5, 1.6) return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else return true end
	end
	-- GRUMPY CANDELABRA: pluje płomykiem z każdej z trzech świec, a potem jest ciemno i on się boi ciemności. Ucieka, trzęsie się i szuka zapałek
	function RU.s5swiecz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5rzut" then
			obrot(w, G.cel(w, dx + G.zx(w, .4), dy + G.zy(w, .4)), 340 * dt)
			local i = floor(max(0, w.t - .26) / .46) + (w.t > .26 and 1 or 0)
			if i > w.kro and i <= 3 then w.kro = i local x, y = G.kier(w.rot) G.dzwiek("ogien", .4, 1.6) table.insert(poc, { typ = "s5ogienek", x = w.x + x, y = w.y + y, z = 1.5, vx = x * 14.5, vy = y * 14.5, t = 0, dl = .95, r = .75, dmg = sila(w, 17, 22), ef = "ogien", kto = w, fr = function(p) return floor(p.t * 12) % 4 end }) end
			if w.t > 1.38 then dalej(w, "s5ciemno") G.dzwiek("g_piskK", .5, 1.8) end
		elseif w.stan == "s5ciemno" then
			obrot(w, G.cel(w, dx, dy), 200 * dt) if d < 7 then gonKota(w, -dx, -dy, 2.6, dt) end
			if w.t > 1.9 then dalej(w, "s5pali") G.dzwiek("g_syk", .4, 1.8) end
		elseif w.stan == "s5pali" then if w.t > .7 then odpocz(w, .4, .9) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1.1)) - dt)
			obrot(w, G.cel(w, dx, dy), 400 * dt)
			if w.odp <= 0 and d < 11 then dalej(w, "s5rzut") G.dzwiek("g_syk", .5, 1.3) return end
			if d > 9 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) elseif d < 5 then w.stan = "idzie" gonKota(w, -dx - dy * .5, -dy + dx * .5, 4.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- TABLE FOR TWELVE: tupie nogą i galopuje przed siebie, a na końcu bryka i cała zastawa leci dookoła. Kto stoi z tyłu, dostaje kopniaka
	function RU.s5stol(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5tupie" then
			if w.t < .34 then obrot(w, G.cel(w, dx, dy), 260 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 10.4, 1.35, .46, sila(w, 32, 40), w, function() G.dzwiek("uderzenie", .9, .8) G.wstrzas(5) end, { od = .8, ef = "podrzut" }) end
			if w.t > .76 then dalej(w, "s5galop") G.dzwiek("drewno", 1, .8) end
		elseif w.stan == "s5galop" then
			local x, y = G.kier(w.rot) G.rusz(w, x * 21 * dt, y * 21 * dt)
			if floor(w.t / .08) ~= floor((w.t - dt) / .08) then sypnij(w.x, w.y, .9, 3, DRE, 4) end
			if w.t > .4 then dalej(w, "s5bryka") end
		elseif w.stan == "s5bryka" then
			if not w.bum and w.t > .2 then w.bum = true G.dzwiek("rozbicie", .7, 1.4) for i = 0, 6 do local a = i * pi * 2 / 7 + w.dx table.insert(poc, { typ = "s5talerz", x = w.x + cos(a), y = w.y + sin(a), z = 1.2, vx = cos(a) * 9.6, vy = sin(a) * 9.6, t = 0, dl = .95, r = .75, dmg = sila(w, 15, 19), kto = w, fr = function(p) return floor(p.t * 14) % 8 end }) end end
			if w.t > 1.5 then odpocz(w, .8, 1.3) end
		elseif w.stan == "s5wierzga" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot + 180, 60, 4.2, .5, sila(w, 28, 35), w, function() G.dzwiek("uderzenie", .9, 1.1) G.wstrzas(4) end, { od = .6 }) end
			if w.t > 1.1 then odpocz(w, .4, .9) end
		elseif gon then
			w.odp = max(0, (w.odp or .5) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 170 * dt)
			if w.odp <= 0 then if abs(r) > 105 and d < 4 then dalej(w, "s5wierzga") return elseif d < 9 and abs(r) < 40 then dalej(w, "s5tupie") G.dzwiek("drewno", .8, 1.2) return end end
			if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- WIND-UP KNIGHT: dziarsko maszeruje, póki kręci się kluczyk
	function RU.s5zabaw(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5tnie" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 55, 2.2, .36, sila(w, 12, 16), w, function() G.dzwiek("rzmiecz", .4, 1.8) end) end
			if w.t > .6 then odpocz(w, .7, 1.2) end
		elseif w.stan == "s5zwis" then if w.t > 1.7 then w.nakr = 0 odpocz(w, .1, .3) G.dzwiek("g_zebatka", .4, 2) end
		elseif gon then
			w.nakr = (w.nakr or los(0, 2.5)) + dt if w.nakr > 5.5 then dalej(w, "s5zwis") return end
			w.odp = max(0, (w.odp or 0) - dt) obrot(w, G.cel(w, dx, dy), 500 * dt)
			if d < 1.7 and w.odp <= 0 then dalej(w, "s5tnie") return end
			if d > 1.3 then w.stan = "idzie" gonKota(w, dx, dy, 6.2, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.s5gniaz = N.gniazdo
	-- ROYAL TOPIARY: kuli się jak zwykły krzaczek, skacze i zostawia cierniste gałązki, potem otrzepuje się z liści i te liście też drapią
	function RU.s5krzak(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5czai" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true local x, y = G.kier(w.rot) local r = min(9, max(2.5, d + .4)) w.X, w.Y, w.x0_, w.y0_ = w.x + x * r, w.y + y * r, w.x, w.y Be.strefa(w.X, w.Y, 2.1, .6, sila(w, 26, 32), w, function(a, b) G.dzwiek("g_drzewo", .9, 1.2) G.wstrzas(4) sypnij(a, b, 1.6, 12, LIS, 6) Be.kaluza(a, b, 1.9, 2.4, { dmg = sila(w, 5, 7), ef = "korzen", kolor = cLI }) end) end
			if w.t > .5 then dalej(w, "s5skok") G.dzwiek("g_lopot", .5, .8) end
		elseif w.stan == "s5skok" then local e = min(1, w.t / .5) w.x, w.y, w.z = w.x0_ + (w.X - w.x0_) * e, w.y0_ + (w.Y - w.y0_) * e, 8 * e * (1 - e) if e >= 1 then w.z = 0 dalej(w, "s5laduje") end
		elseif w.stan == "s5laduje" then if w.t > .5 then dalej(w, "s5otrzep") end
		elseif w.stan == "s5otrzep" then
			if w.t > .3 and w.kro < 2 and w.t > .3 + w.kro * .4 then w.kro += 1 G.dzwiek("g_lopot", .4, 1.6) for i = 0, 5 do local a = i * pi / 3 + w.kro * .52 table.insert(poc, { typ = "s5lisc", x = w.x + cos(a), y = w.y + sin(a), z = 1, vx = cos(a) * 8.4, vy = sin(a) * 8.4, t = 0, dl = .75, r = .6, dmg = sila(w, 11, 14), kto = w, fr = function(p) return floor(p.t * 12 + i) % 8 end }) end end
			if w.t > 1.5 then odpocz(w, .5, 1) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 and d < 8.4 then dalej(w, "s5czai") return end
			if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, 5.8, dt) else w.stan = "stoi" end
		else return true end
	end
	-- HERALD HERON: fanfara odpycha wszystko przed trąbą, za nią lecą trzy nuty. Po drugiej fanfarze nuta staje w gardle
	function RU.s5herold(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "s5nabiera" then
			if w.t < .26 then obrot(w, G.cel(w, dx, dy), 400 * dt)
			elseif not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 32, 7.6, .4, sila(w, 24, 30), w, function(X, Y) G.dzwiek("wiwat", .5, 1.3) G.dzwiek("g_owca", .3, 1.8) G.wstrzas(3)
				for i = -1, 1 do local x, y = G.kier(w.rot + i * 24) table.insert(poc, { typ = "s5nuta", x = w.x + x * 2, y = w.y + y * 2, z = 1.4, vx = x * 11, vy = y * 11, t = 0, dl = 1.15, r = .75, dmg = sila(w, 14, 18), kto = w, fr = function(p) return floor(p.t * 10) % 4 + (i == 0 and 4 or 0) end }) end end, { od = 1, kolor = cZL, ef = "podrzut" }) end
			if w.t > .66 then dalej(w, "s5trabi") end
		elseif w.stan == "s5trabi" then if w.t > .5 then w.nr = (w.nr or 0) + 1 if w.nr % 2 == 0 then dalej(w, "s5kaszle") G.dzwiek("g_kruk", .7, 1.9) else odpocz(w, .8, 1.3) end end
		elseif w.stan == "s5kaszle" then if w.t > 1.8 then odpocz(w, .3, .7) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt)
			obrot(w, G.cel(w, dx, dy), 380 * dt)
			if w.odp <= 0 and d < 7 then dalej(w, "s5nabiera") G.dzwiek("g_wdech", .5, 1.3) return end
			if d > 5.6 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 3 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	if L.startb then L.startb(N) end
end

-- ---------- wygląd ----------
for _, q in { M.WYG2, M.WYG3 } do for k, v in q do M.WYG[k] = v end end
function L.rysuj(w, duszek, czas, r) local q = M.WYG[w.typ] return q and H.rysuj(q, w, duszek, czas, r) end
function L.zadania(l, duszek) H.zadania(M.WYG, l, duszek) H.pociski(M.POC, l, duszek, M.ILE) end

-- ---------- mapa ----------
L.LOSUJ = { gr = { r = 5, p = 4, o = 4, s = 4, e = 3, f = 3, g = 3, b = 3 }, ile = 35, N = 2, boss = "B", duze = "EAE", staw = 0, jez = 0 }
L.ODC = { PAL.srnie3, .1, 1 }
L.KRAJ = {
	rozstaw = 4.6, prog = 5.2, areny = "kuku",
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, atan2(q.dy, q.dx)
			if H.korona(q.dx, q.dy, 4.6) then return "s5zlo", 1 end
			if r > 6.4 and r < 7.2 then return "s5zlo", 1 end
			local u = q.dx + q.dy
			if r > 6 and abs(u) < 3.4 then return abs(u) > 2.2 and "s5zlo" or "s5dyw", 1 end      -- dywan prosto do tronu
			if r > 17.4 and r < 18.3 then return "s5zlo", 1 end
			return r < 6.4 and "s5dywc" or (floor((x + 200) / 2) + floor((y + 200) / 2)) % 2 == 0 and "s5mag" or "s5magj", 1
		end
		local d = H.dywan(x, y, q, 1.35) if d then return d, 1 end
		if q.dw < 1.5 then return "s5zlo", 1 elseif q.dw < 2.5 then return "s5magj", 1 end
		if q.rd and q.rd < 5 then return q.rd > 4.3 and "s5zlo" or "s5dyw", 1 end
		-- każda sala ma swoją posadzkę
		local m = q.pole == "ksiegi" and 2 or (q.l or 0) % 4
		if m == 2 then return (floor(x) + floor(y / 3) * 2) % 4 == 0 and "s5drec" or "s5dre", 1 end
		if m == 1 then return q.k == 1 and "s5mag" or "s5magj", 1 end
		if m == 3 then return (floor(x) % 4 == 0 or floor(y) % 4 == 0) and "s5fio" or q.k == 1 and "s5mar" or "s5marc", 1 end
		return q.k == 1 and "s5mar" or "s5marc", 1
	end,
	spod = function() return "s5marc" end,
	sciany = { { "kolumna", 14, 7 }, { "zbroja", 12, 8 }, { "swiecznik", 14, 8 }, { "posag", 7, 12 }, { "regal", 6, 12 }, { "slup", 6, 12 } },
	luz = { { "dekret", 40, 2.4 }, { "swieczki", 26, 3 }, { "platki", 22, 3 }, { "monetki", 14, 4 } },
	arena = { tyl = {}, tron = true, mur = { { "kolumna", 5 }, { "swiecznik", 5 }, { "zbroja", 4 }, { "posag", 2 } }, luz = { { "platki", 24 }, { "dekret", 12 } } },
	duza = { tyl = { "schody", "okna" }, pole = "kuku", mur = { { "kolumna", 4 }, { "swiecznik", 2 }, { "posag", 2 } }, luz = { { "platki", 12 }, { "dekret", 6 } } },
	tematy = {
		{ pole = "kuku", tyl = { "kominek" }, mur = { { "stol", 3 }, { "swiecznik", 2 }, { "tort", 1 } }, luz = { { "okruch", 14 } } }, -- sala uczt
		{ pole = "ksiegi", mur = { { "regal", 6 }, { "swiecznik", 1 } }, luz = { { "dekret", 16 } } }, -- biblioteka
		{ pole = "kuku", tyl = { "okna" }, mur = { { "zbroja", 6 } }, luz = { { "swieczki", 4 } } }, -- zbrojownia
		{ pole = "kuku", mur = { { "posag", 5 }, { "kwiaty", 2 } }, luz = { { "platki", 16 } } }, -- galeria: sam król
		{ pole = "kuku", tyl = { "schody" }, mur = { { "kolumna", 3 }, { "zbroja", 2 }, { "swiecznik", 2 } }, luz = { { "platki", 8 } } }, -- westybul
		{ pole = "kuku", tyl = { "kominek" }, mur = { { "tort", 5 }, { "stol", 1 } }, luz = { { "konfetti", 20 }, { "okruch", 8 } } }, -- urodziny co tydzień
	},
}
L.TEREN = H.teren({})

-- w powietrzu konfetti i kurz ze starych gobelinów
local function pylek(f) local o = R.model(45, 1) local q = ({ .8, 1.1, .8, .5 })[f % 4 + 1] o:m(0, 0, 0, q, q, q, PAL.s5zloj) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
L.pylek = pylek
function L.duszki(dodaj, duszek, czas) if L.kot then H.pylki(dodaj, duszek, czas, L.kot, "s5pylek", pylek, 4, { v = .14, rzad = 3 }) end if L.duszkib then L.duszkib(dodaj, duszek, czas) end end
local start0 = L.start
function L.start(N) L.kot = N.kot start0(N) end

if script.Parent:FindFirstChild("Sre5b") then require(script.Parent.Sre5b).daj(L) end
if script.Parent:FindFirstChild("Sre5z") then for k, v in require(script.Parent.Sre5z).sre5 do L[k] = v end end
if script.Parent:FindFirstChild("Sre5g") then L.GLOSY = require(script.Parent.Sre5g) end
return L
