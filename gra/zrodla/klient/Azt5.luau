--!native
--!optimize 2
-- Kraina ruin 5: świątynia słońca (TEMPLE OF THE SUN), finał strefy. Tu są wspólne potwory krainy i jej ostatni poziom.
-- Wygląd potworów: Azt5m.luau, okolica i teren: Azt5o.luau, zadania: Azt5z.luau, głosy: Azt5g.luau, GRIMALKIN: Azt5b.luau (walka) i Azt5d.luau (wygląd).
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local M, Ok = require(script.Parent.Azt5m), require(script.Parent.Azt5o)
local Bo = require(script.Parent.Azt5b)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
L.N, L.MO, L.MAPA, L.WAGA = "TEMPLE OF THE SUN", 7.8, "a5spod", { 5.2, 3.2 }
L.OTOCZ, L.TEREN, L.MINI = Ok.OTOCZ, Ok.TEREN, Ok.MINI
-- ---------- losowa mapa ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 36, N = 2, boss = "B", duze = "EAE", staw = 0, jez = 0, bagno = 0 }
L.ODC = { PAL.a5fi, .24, .94 }
-- piramida od środka: sale mają kwadratowe tarasy (pas i linia stopnia na przemian), dookoła mury z bloków
-- m = odległość od środka „po kwadracie”; w planszy kwadrat z kratek daje na ekranie romb, więc sale czyta się jak stopnie widziane z góry
function L.taras(m, k) local e = m % k return e < 1 and 2 or e < 2 and 1 or 0 end
L.KRAJ = {
	rozstaw = 2.5, prog = 3.2, areny = "kuku",
	zie = function(x, y, q)
		if q.r then
			local r, m = q.r, max(abs(q.dx), abs(q.dy))
			if r > 19.6 then return "a5fic", 0 end
			if r > 18.4 then return "a5zlc", 1 end
			if r > 17 then return ({ "a5fi", "a5zl", "a5fi", "a5fij" })[floor(math.atan2(q.dy, q.dx) / pi * 12 + 24.5) % 4 + 1], 1 end
			if r > 16 then return "a5zlc", 1 end
			-- zaćmione słońce w posadzce: czarna tarcza, złoty rąbek i osiem promieni
			if r < 6.4 then return r > 5.2 and "a5zl" or q.k == 1 and "a5fic" or "a5fi", 1 end
			local a = math.atan2(q.dy, q.dx) / pi * 4 local e = abs(a - floor(a + .5)) * r
			if r < 14.4 and e < (14.4 - r) * .3 then return floor(a + .5) % 2 == 0 and "a5zl" or "a5fij", 1 end
			if r > 11 and r < 12 then return "a5fi", 1 end
			return q.k == 1 and "aztplytc" or "aztkamc", 1
		end
		if q.sz < 1.7 then return q.k == 1 and "aztplyt" or "aztplytc", 1 end
		if q.sz < 2.6 then return "a5zlc", 1 end
		if q.rd then
			local t = L.taras(max(abs(q.dx or 0), abs(q.dy or 0)), 4) if q.rd < 2.4 then return "a5zl", 1 end
			if q.rd > 6 and q.rd < 7 or q.rd > 11 and q.rd < 12 then return "a5zlc", 1 end
		end
		local e = floor(y / 6) + floor(x / 6)
		if floor(x) % 6 == 0 or floor(y) % 6 == 0 then return "a5fic", 0 end
		return e % 2 == 0 and (q.k == 1 and "a5fi" or "a5fij") or q.k == 1 and "aztkamc" or "a5fi", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a5fic" or "a5fi" end,
	sciany = { { "misa", 14, 10 }, { "filar", 12, 9 }, { "sztandar", 8, 12 }, { "posag", 5, 16 }, { "dzbany", 5, 14 } },
	luz = { { "platki", 10, 5 }, { "pioro", 10, 6 }, { "monety", 10, 6 }, { "plyta", 12, 7 }, { "lapka", 6, 9 } },
	arena = { tyl = { "dysk" }, mur = { { "misa", 6 }, { "sztandar", 2 }, { "posag", 2 } } },
	duza = { tyl = { "tron" }, mur = { { "posag", 2 }, { "misa", 2 }, { "sztandar", 2 } }, luz = { { "plyta", 3 }, { "monety", 3 } }, pole = "kuku" },
	tematy = {
		{ tyl = { "tron" }, mur = { { "sztandar", 2 }, { "misa", 2 } }, luz = { { "mata", 2 } }, pole = "kuku" }, -- sala tronowa
		{ tyl = { "dysk" }, mur = { { "misa", 2 }, { "posag", 1 } }, luz = { { "krpl", 1 } }, pole = "kuku" }, -- sala słońca
		{ mur = { { "filar", 5 } }, luz = { { "plyta", 3 } }, pole = "kuku" }, -- sala kolumn
		{ tyl = { "oltarz" }, mur = { { "gong", 1 }, { "misa", 2 } }, luz = { { "platki", 4 } }, pole = "zboze" }, -- ołtarz
		{ tyl = { "dmaska" }, mur = { { "skarb", 1 }, { "dzbany", 2 } }, luz = { { "monety", 4 } }, pole = "kuku" }, -- maska
		{ mur = { { "kalendarz", 1 }, { "zebatka", 2 } }, luz = { { "plyta", 3 } }, pole = "zboze" }, -- kalendarz
	},
}

-- ---------- lista (opis pól w Bestiach) ----------
local ZL, ZC, ZJ, TU, TJ, PER, CY, RO, KU, KAK = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuj, PAL.a5per, PAL.aztcyn, PAL.aztroz, PAL.aztkuk, PAL.aztpien
L.T = {
	a5jajo = { n = "SUNNY SIDE", hp = 300, exp = 74, zl = { 21, 33 }, r = .8, wys = 2.6, pas = 3.6, prog = 8, hoj = 1, od = 23, go = 40, re = .2, glos = { "zryw", .5, 1.5 }, odr = .7, zyw = 40, kol = { ZL, ZJ, CY } },
	a5kakao = { n = "SPILL BILL", hp = 330, exp = 78, zl = { 21, 33 }, r = .85, wys = 2.6, pas = 3.6, prog = 8, hoj = 1, od = 23, go = 40, re = .25, glos = { "g_babelki", .5, 1.3 }, odr = .6, zyw = 20, kol = { PAL.aztglin, KAK, KU, PER } },
	a5plaszcz = { n = "FEATHER BOASTER", hp = 350, exp = 92, zl = { 24, 38 }, r = .85, wys = 2.8, pas = 3.9, prog = 9, hoj = 1, od = 23, go = 40, re = .3, glos = { "szmata", .6, 1 }, odr = .5, zyw = 60, kol = { TU, TJ, CY, KU } },
	a5dzien = { n = "MONDAY", hp = 560, exp = 112, zl = { 28, 44 }, r = 1.1, wys = 2.6, pas = 3.8, prog = 11, hoj = 2, od = 21, go = 38, re = .3, glos = { "g_kamien", .6, .7 }, odr = .15, panc = 25, dud = true, kol = { PAL.aztkam, PAL.aztkamj, PAL.aztcync } },
	a5skarb = { n = "BIG SPENDER", hp = 1350, exp = 178, zl = { 60, 90 }, r = 1.5, wys = 2.6, pas = 4, prog = 99, hoj = 3, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "a5drobne", kon = "FLAT BROKE", kol = { ZL, ZJ, ZC, PAL.a5rub } },
	a5drobne = { n = "LOOSE CHANGE", hp = 84, exp = 14, zl = { 5, 9 }, r = .5, wys = 1.2, pas = 1.9, prog = 5, hoj = 0, od = 24, go = 40, re = .1, glos = { "rzmetal", .3, 1.8 }, kol = { ZL, ZJ, ZC } },
	a5cien = { n = "THROWING SHADE", hp = 420, exp = 108, zl = { 27, 42 }, r = .8, wys = 2.8, pas = 4, prog = 10, hoj = 1, od = 23, go = 40, re = .3, glos = { "g_upior", .4, 1.5 }, odr = .5, zyw = 10, kol = { PAL.a5ob, PAL.a5obc, PAL.a5fi, ZL } },
}
-- cień z parasolką chodzi tylko po szczycie: uczy, że na tym poziomie cienie gryzą
L.KTO = { r = "a5kakao a5kakao a5jajo", p = "a5jajo a5jajo", b = "a5dzien a5kakao", o = "a5plaszcz a5jajo a5kakao", s = "a5cien a5cien", e = "a5cien a5jajo a5jajo", f = "a5plaszcz a5plaszcz a5cien", g = "a5dzien a5plaszcz", N = "a5skarb" }
L.STANY = { "a5laduje", "a5lysy", "a5leci", "a5lezy", "a5strzela", "a5goly", "a5dz1", "a5dz2", "a5dz3", "a5dz4", "a5bum", "a5piatek", "a5rzut", "a5plask", "a5rzuca", "a5kryje" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz, G_, poc_ = nil, nil, nil
local SLO, KAKAO, PIORA, GRUZ, CIEN = { ZL, ZJ, CY }, { KAK, PAL.aztglin, PER }, { TU, CY, KU, TJ }, { PAL.aztkam, PAL.aztkamj, PAL.aztkamc }, { PAL.a5ob, PAL.a5obc, PAL.a5fij }
local g = Random.new()
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local cZL, cZJ, cKA, cTU, cKJ, cFI, cCY = O.c(ZL), O.c(ZJ), O.c(PAL.aztglin), O.c(TJ), O.c(PAL.aztkamj), O.c(PAL.a5fij), O.c(CY)
	G_, widz, poc_ = G, N.kot, N.poc
	Bo.start(N, L.RU)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function odp(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end

	-- żółtko rozkłada promienie i odpala wszystkie naraz: osiem prostych smug. Zostaje bez korony i ucieka ze wstydu, aż odrosną
	function RU.a5jajo(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a5laduje" then
			if w.kro == 0 then w.kro = 1 local a = G.kat(dx, dy) w.rot = a G.dzwiek("g_p4blask", .5, 1.5)
				for i = 0, 7 do Be.pas(w.x, w.y, a + i * 45, 7, .5, .75, sila(w, 15, 20), w, i == 0 and function() G.dzwiek("strzal", .7, 1.4) end or nil, { kolor = cZJ, ef = "ogien", od = .9 }) end
			elseif w.kro == 1 and w.t > .74 then w.kro = 2 for i = 0, 7 do local x, y = G.kier(w.rot + i * 45) table.insert(poc, { typ = "a5promyk", x = w.x, y = w.y, z = .9, vx = x * 17, vy = y * 17, r = 0, t = 0, dl = .4 }) end sypnij(w.x, w.y, .8, 12, SLO, 7) end
			if w.t > .8 then stan(w, "a5lysy") w.bok = g:NextNumber() < .5 and 1 or -1 G.dzwiek("g_piskK", .6, 1.7) end
		elseif w.stan == "a5lysy" then
			local q = sin(w.t * 5) * .7 * w.bok local a, b = -dx - dy * q, -dy + dx * q obrot(w, G.kat(a, b), 700 * dt) if d < 8 then idz(w, a, b, 6, dt) end w.faza += dt * 9
			if w.t > 2.3 then stan(w, "stoi") w.odp = los(.3, .8) sypnij(w.x, w.y, .8, 8, SLO, 5) G.dzwiek("g_pop", .5, 1.3) end
		elseif gon then
			local got = odp(w, dt, los(.1, .8)) obrot(w, G.cel(w, dx, dy), 380 * dt)
			if got and d < 5.4 then stan(w, "a5laduje") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- kubek pędzi, potyka się o własne nogi i wylewa przed siebie całe kakao. Lepi się do łap, a on leży i nie umie wstać
	function RU.a5kakao(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a5leci" then
			if w.kro == 0 then w.kro = 1 G.dzwiek("g_skrzypce", .5, 1.8)
				Be.stozek(w.x, w.y, w.rot, 27, 5.4, .55, sila(w, 17, 23), w, function(X, Y) local x, y = G.kier(w.rot) for i = 1, 3 do local a, b = X + x * (i * 1.6), Y + y * (i * 1.6) sypnij(a, b, .5 + i * .3, 7, KAKAO, 6) Be.kaluza(a, b, .7 + i * .3, 4.5, { dmg = 0, ef = "lep", kolor = O.c(KAK) }) end G.dzwiek("g_plusk", 1, .8) table.insert(poc, { typ = "a5pianka", x = X, y = Y, z = 1.5, X0 = X, Y0 = Y, X = X + x * 5, Y = Y + y * 5, t = 0, dl = .5 }) end, { kolor = cKA, ef = "lep", od = .6 }) end
			if w.t < .3 then local x, y = G.kier(w.rot) G.rusz(w, x * 5 * dt, y * 5 * dt) end
			if w.t > .55 then stan(w, "a5lezy") G.dzwiek("g_patelnia", .6, 1.2) end
		elseif w.stan == "a5lezy" then if w.t > 2 then stan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif gon then
			local got = odp(w, dt, .3) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 3.8 then w.rot = G.kat(dx, dy) stan(w, "a5leci") return end
			if d > 1.8 then w.stan = "idzie" gonKota(w, dx, dy, 7, dt) else w.stan = "stoi" end
		else return true end
	end
	-- płaszcz wbija w posadzkę wachlarz własnych piór. Po chwili wszystkie wracają do niego po prostej, a on tymczasem stoi w samej podszewce
	function RU.a5plaszcz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a5strzela" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 300 * dt) end
			if w.kro == 0 and w.t > .42 then w.kro = 1 w.pio = {} G.dzwiek("g_p5pior", .8, 1)
				for i = -2, 2 do local a = G.kat(dx, dy) + i * 17 local r = min(8.5, d + 1.6 - abs(i) * .4) local x, y = G.kier(a) local X, Y = w.x + x * r, w.y + y * r
					table.insert(poc, { typ = "a5pioro", x = w.x, y = w.y, z = 1.8, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .55, a5 = floor((a + 11.25) / 22.5) % 16, po = function(p, q) table.insert(poc, { typ = "a5pioro", x = p, y = q, z = 0, stoi = true, t = 0, dl = 1.45, a5 = 16 }) end })
					Be.strefa(X, Y, 1, .55, sila(w, 11, 15), w, function(p, q) sypnij(p, q, .4, 3, PIORA, 4) if i == 0 then G.dzwiek("rzut", .5, 1.4) end end, cTU) w.pio[i + 3] = { X, Y } end
			end
			if w.t > .75 then stan(w, "a5goly") G.dzwiek("g_smiechK", .5, 1.6) end
		elseif w.stan == "a5goly" then
			if w.t > .75 and w.kro == 0 and w.pio then w.kro = 1 for _, p in w.pio do local a, b = w.x - p[1], w.y - p[2] Be.pas(p[1], p[2], G.kat(a, b), sqrt(a * a + b * b), .5, .75, sila(w, 13, 17), w, nil, { kolor = cTU }) end G.dzwiek("g_skrzydelka", .7, 1.2)
			elseif w.kro == 1 and w.t > 1.44 then w.kro = 2 for i, p in w.pio do local a = floor((G.kat(w.x - p[1], w.y - p[2]) + 11.25) / 22.5) % 16 table.insert(poc, { typ = "a5pioro", x = p[1], y = p[2], z = 1, X0 = p[1], Y0 = p[2], X = w.x, Y = w.y, luk = 0, t = 0, dl = .22, a5 = a }) end G.dzwiek("g_p5pior", .8, 1.4) w.pio = nil end
			if w.t > 1.75 then stan(w, "stoi") w.odp = los(.9, 1.5) sypnij(w.x, w.y, .8, 8, PIORA, 4) end
		elseif gon then
			local got = odp(w, dt, los(.2, .9)) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 8.5 then stan(w, "a5strzela") return end
			if d > 6 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx - dy * .6, -dy + dx * .6, 4.8, dt) else w.stan = "idzie" gonKota(w, -dy, dx, 3, dt) end
		else return true end
	end
	-- poniedziałek skacze i odlicza: po każdym skoku ma o kropkę więcej. Po czwartej kropce wali na piątkę, a potem jest piątek i nie zrobi już nic
	function RU.a5dzien(w, dt, dx, dy, d, gon)
		w.t += dt
		local n = tonumber(w.stan:match("^a5dz(%d)$"))
		if n then
			if w.kro == 0 then w.kro = 1 local a = G.cel(w, dx, dy) w.rot = a local r = min(3.4, max(.4, d - .6)) local x, y = G.kier(a) w.sx, w.sy = x * r / .5, y * r / .5
				Be.strefa(w.x + x * r, w.y + y * r, 1.9, .55, sila(w, 14, 18), w, function(X, Y) sypnij(X, Y, 1.4, 9, GRUZ, 6) G.dzwiek("uderzenie", .7, .7 + n * .1) G.wstrzas(1.2) end, cKJ) end
			if w.t < .5 then G.rusz(w, w.sx * dt, w.sy * dt) w.z = sin(w.t / .5 * pi) * 1.5 else w.z = 0 end
			if w.t > .95 then if n < 4 then stan(w, "a5dz" .. n + 1) else stan(w, "a5bum") end end
		elseif w.stan == "a5bum" then
			if w.kro == 0 then w.kro = 1 G.dzwiek("g_gong", .7, .8) Be.strefa(w.x, w.y, 3.7, .95, sila(w, 28, 34), w, function(X, Y) sypnij(X, Y, 3, 26, GRUZ, 9) G.dzwiek("wielkie", .8, .9) G.wstrzas(5) G.krag(X, Y, 4.2, .35, cZJ) end, cCY) end
			if w.t > 1.05 then stan(w, "a5piatek") G.dzwiek("g_p3slon", .6, 1.4) end
		elseif w.stan == "a5piatek" then
			if g:NextNumber() < dt * 12 then sypnij(w.x, w.y, .9, 1, { RO, KU, TJ }, 6) end
			if w.t > 2.6 then stan(w, "stoi") w.odp = los(.5, 1) G.dzwiek("g_wielblad", .4, .7) end
		elseif gon then
			w.z = 0 local got = odp(w, dt, .3) obrot(w, G.cel(w, dx, dy), 200 * dt) w.stan = "stoi"
			if got then stan(w, "a5dz1") end
		else w.z = 0 return true end
	end
	RU.a5skarb = N.gniazdo
	-- drobniak rzuca się jak moneta: orzeł, reszka, plask
	function RU.a5drobne(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a5rzut" then
			if w.kro == 0 then w.kro = 1 local r = min(d, 2.4) w.sx, w.sy = dx / max(d, .1) * r / .5, dy / max(d, .1) * r / .5 Be.strefa(w.x + w.sx * .5, w.y + w.sy * .5, 1.05, .52, sila(w, 8, 11), w, function(X, Y) sypnij(X, Y, .6, 4, SLO, 4) G.dzwiek("rzmetal", .4, 1.6) end, cZJ) end
			if w.t < .5 then G.rusz(w, w.sx * dt, w.sy * dt) w.z = sin(w.t / .5 * pi) * 2 else w.z = 0 stan(w, "a5plask") end
		elseif w.stan == "a5plask" then w.z = 0 if w.t > .9 then stan(w, "idzie") w.odp = los(.5, 1.1) end
		elseif gon then
			local got = odp(w, dt, .2) obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" if got and d < 2.7 then stan(w, "a5rzut") return end
			local a = sin(G.czas() * 2.6 + w.dx * 3) * .5 gonKota(w, dx - dy * a, dy + dx * a, 6, dt)
		else w.z = 0 return true end
	end
	-- cień strząsa z parasolki trzy plamy: leżą w rzędzie, otwierają oczy i po kolei kłapią. Potem chowa się za parasolką; trzeba go obejść
	function RU.a5cien(w, dt, dx, dy, d, gon)
		w.t += dt w.tar = w.stan == "a5kryje" or nil
		if w.stan == "a5rzuca" then
			if w.t < .34 then obrot(w, G.cel(w, dx, dy), 360 * dt)
			elseif w.kro == 0 then w.kro = 1 local x, y = G.kier(w.rot) G.dzwiek("g_upior", .6, 1.3)
				for i = 1, 3 do local r = max(1.6, d - 2.6) + (i - 1) * 2.4 local X, Y = w.x + x * r, w.y + y * r
					table.insert(poc, { typ = "a5plama", x = X, y = Y, z = 0, stoi = true, t = 0, dl = .75 + i * .22 + .25, a5k = .75 + i * .22 })
					Be.strefa(X, Y, 1.55, .75 + i * .22, sila(w, 15, 20), w, function(p, q) sypnij(p, q, .8, 7, CIEN, 5) G.dzwiek("g_trzask", .5, 1 + i * .15) end, cFI) end
			end
			if w.t > .7 then stan(w, "a5kryje") end
		elseif w.stan == "a5kryje" then
			obrot(w, G.kat(dx, dy), 95 * dt) if d > 2.4 then gonKota(w, dx, dy, 2.6, dt) end if w.t > 2 then stan(w, "stoi") w.odp = los(.5, 1) end
		elseif gon then
			local got = odp(w, dt, los(.2, .8)) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 8 then stan(w, "a5rzuca") return end
			if d > 5.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.8, dt) elseif d < 3 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.6, dt) else w.stan = "idzie" gonKota(w, dy, -dx, 3, dt) end
		else return true end
	end
	-- z rozbitej sterty wylatują ostatnie monety
	function L.zginal(w) if w.typ ~= "a5skarb" or G.gosc and G.gosc() then return end for i = 0, 7 do local a = i * pi / 4 local X, Y = w.x + cos(a) * 3.2, w.y + sin(a) * 3.2 Be.strefa(X, Y, 1.1, .8, sila(w, 11, 15), nil, function(x, y) sypnij(x, y, .8, 6, SLO, 7) end, cZJ) end G.dzwiek("rozbicie", 1, .8) sypnij(w.x, w.y, 1.6, 40, SLO, 12) end
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if ty == "a5grim" or ty == "a5grim2" then return Bo.rysuj(w, duszek, czas, r) end
	local an, f = "stoi", floor(czas * 5 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8 end
	if ty == "a5jajo" then
		if st == "a5laduje" then an, f = "laduje", min(2, floor(t / .2)) elseif st == "a5lysy" then an, f = "lysy", floor(czas * 16) % 8 end
		return duszek(`a5jajo{an}{r}{f}`, M.jajo, r * 22.5, an, f)
	elseif ty == "a5kakao" then
		if st == "a5leci" then an, f = "leci", t < .16 and 0 or t < .36 and 1 or 2 elseif st == "a5lezy" then an, f = "lezy", t > 1.8 and 0 or floor(czas * 7) % 2 end
		return duszek(`a5kakao{an}{r}{f}`, M.kakao, r * 22.5, an, f)
	elseif ty == "a5plaszcz" then
		if st == "a5strzela" then an, f = "strzela", t < .2 and 0 or t < .44 and 1 or 2 elseif st == "a5goly" then an, f = "goly", floor(czas * 6) % 2 end
		return duszek(`a5plaszcz{an}{r}{f}`, M.plaszcz, r * 22.5, an, f)
	elseif ty == "a5dzien" then
		local n = tonumber(st:match("^a5dz(%d)$")) or 0
		if n > 0 then local p = t < .08 and 0 or t < .28 and 1 or t < .5 and 2 or 3 if t > .5 then n += 0 else n -= 1 end an, f = "skok", p elseif st == "a5bum" then an, f, n = "bum", floor(czas * 10) % 2, 4 elseif st == "a5piatek" then an, f, n = "piatek", floor(czas * 7) % 4, 4 end
		return duszek(`a5dzien{an}{r}{f}{n}`, M.dzien, r * 22.5, an, f, n)
	elseif ty == "a5skarb" then
		f = min(3, max(0, floor(t / (w.co or 2.4) * 4))) local z = w.hp < w.mhp * .5 and 2 or 1
		return duszek(`a5skarb{f}{z}`, M.skarb, f, z)
	elseif ty == "a5drobne" then
		f = st == "a5rzut" and 8 + floor(czas * 16) % 2 or st == "a5plask" and 10 or floor(czas * 10 + w.x) % 8
		return duszek(`a5drobne{r}{f}`, M.drobne, r * 22.5, f)
	end
	if st == "a5rzuca" then an, f = "rzuca", t < .2 and 0 or t < .36 and 1 or 2 elseif st == "a5kryje" then an, f = "kryje", floor(czas * 4) % 2 end
	return duszek(`a5cien{an}{r}{f}`, M.cien, r * 22.5, an, f)
end
for _, m in { M.POC, Bo.POC } do for k, f in m do L.POC[k] = f end end
local LI = {
	{ "a5jajo", M.jajo, { stoi = 4, idzie = 8, laduje = 3, lysy = 8 } }, { "a5kakao", M.kakao, { stoi = 4, idzie = 8, leci = 3, lezy = 2 } }, { "a5plaszcz", M.plaszcz, { stoi = 4, idzie = 8, strzela = 3, goly = 2 } },
}
-- obrazki potworów krainy liczone zawczasu
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for r = 0, 15 do for f = 0, 10 do d(`a5drobne{r}{f}`, M.drobne, r * 22.5, f) end for f = 0, 3 do d(`a5dzienskok{r}{f}{1}`, M.dzien, r * 22.5, "skok", f, 1) end end
	for f = 0, 3 do d(`a5skarb{f}1`, M.skarb, f, 1) end
end
local zadKr = L.zadania
function L.zadania(l, duszek) zadKr(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end, l) end
-- klatki pocisków: pióro ma swoją stronę świata, plama wie, kiedy ma kłapnąć
local FR = {
	a5promyk = function(p) return floor((G_.kat(p.vx or 0, p.vy or 1) + 11.25) / 22.5) % 16 end, a5pioro = function(p) return p.a5 == 16 and 16 + floor(p.t * 20) % 4 or p.a5 or 0 end, a5pianka = function(p) return floor(p.t * 14) % 8 end,
	a5plama = function(p) local k = p.a5k or 1 if p.t > k then return p.t < k + .1 and 6 or 7 end return p.t < .24 and floor(p.t * 16) or 4 + floor(p.t * 5) % 2 end,
}
L.FR = FR

-- ---------- haki krainy ----------
function L.krok(dt) if not G_ then return end for _, p in poc_ do local f = FR[p.typ] if f then p.fr = f end end Bo.krok(dt) end
function L.podloga(ekran) if G_ then Bo.podloga(ekran) end end
function L.czysc() Bo.czysc() end
-- w powietrzu złoty pył, płatki i (na szczycie) drobinki cienia
local function pylek(f) local o = R.model(45, 1) local q = ({ .8, 1.2, 1.5, 1.2 })[f % 4 + 1] local k = f // 4 o:m(0, 0, 0, q, k == 1 and q * .6 or q, k == 1 and .5 or q, ({ ZJ, RO, PAL.a5fij })[k + 1]) return R.duszek(o, { prog = .95 }) end
function L.pyl(dodaj, duszek, czas, ile)
	if not widz then return end
	local a0, b0 = floor(widz.x / 7 + .5), floor(widz.y / 7 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local ro = h % 3 == 0 and ile or 0
		local t = czas * (.2 + h * .012) + h local f = floor(czas * 4 + h) % 4 + ro * 4 local z = (t * 1.3) % 5
		dodaj(duszek("a5pyl" .. f, pylek, f), { x = a * 7 + sin(t) * 2 + h % 5 - 2, y = b * 7 + cos(t * .7) * 2 + h % 3 }, ro == 1 and 5 - z or z)
	end end
end
function L.duszki(dodaj, duszek, czas) L.pyl(dodaj, duszek, czas, 2) if G_ then Bo.duszki(dodaj, duszek, czas) end end
for _, t in L.T do t.bije = 2.5 end
L.GLOSY = require(script.Parent.Azt5g)
local Z = require(script.Parent.Azt5z) L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Z.P3.MOWA, Z.P3.KOT, Z.P3.RADAK, Z.ZNAJ
for k, t in Bo.T do L.T[k] = t end
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC, L.PRZEM = "a5grim", "I wish for EVERYTHING", Bo.SCENKI, Bo.SMIERC, Bo.PRZEM
L.FIN = { baner = "SUN EMPIRE CLEARED!", pod = "the sun is back, but where is the little dog?", tab = "GRIMALKIN'S HOARD", wej = "I wish for EVERYTHING" }
L.RADA = "His rings work both ways: go in one and come out behind him. When he grows, look at his eyes: gold means run from the light, blue means run from the dark."
return L
