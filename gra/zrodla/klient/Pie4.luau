--!native
--!optimize 2
-- Piekło 4: SINNERS' CARNIVAL, wesołe miasteczko dla grzeszników. Każda gra jest ustawiona, każda nagroda gryzie, a obsługa ma rogi.
-- Tu są: krajobraz trzeciego poziomu (pod wielkim namiotem) i zachowania potworów krainy. Wygląd potworów: Pie4m.luau, dyrektor cyrku: Pie4b.luau, rzeczy i koty z zadaniami: Pie4c.luau, głosy: Pie4g.luau, wspólne narzędzia: Pie4n.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, M = require(script.Parent.Pie4n), require(script.Parent.Pie4m)
local L = { RU = {}, T = {}, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, KAR, KRE, TU, ZL, ZA, WA, FI, GR = PAL.papier, PAL.i4kar, PAL.i4kre, PAL.i4tur, PAL.i4zlo, PAL.i4zar, PAL.i4wat, PAL.i4fio, PAL.i4gra
L.N, L.MO, L.MAPA, L.WAGA = "SINNERS' CARNIVAL", 8.7, "i4zie", { 7, 3.9 }

-- ---------- krajobraz ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 2, f = 4, g = 2, j = 4, y = 3 }, ile = 36, N = 3, boss = "M", duze = "EAE", staw = 0 }
L.ODC = { PAL.i4zar, .1, 1.03 }
-- udeptana ziemia w kratkę, gdzieniegdzie jaśniejsza plama trocin
function L.ziemia(q) if q.s > .5 then return q.k == 1 and "i4ziej" or "i4zie", 0 elseif q.s < -.62 then return q.k == 1 and "i4mur" or "i4ziec", 0 end return q.k == 1 and "i4zie" or "i4ziec", 0 end
-- trzy kręgi cyrku: środki względem środka areny; z tego samego korzysta dyrektor
L.KREGI = { { -6.4, -6.4 }, { 8.7, -2.3 }, { -2.3, 8.7 } }
L.KRO = 6.2
L.KRAJ = {
	rozstaw = 4.4, prog = 5.4,
	zie = function(x, y, q)
		if q.r then
			for i, k in L.KREGI do
				local d = sqrt((q.dx - k[1]) ^ 2 + (q.dy - k[2]) ^ 2)
				if d < L.KRO then if d > L.KRO - 1.1 then return floor(math.atan2(q.dy - k[2], q.dx - k[1]) * 12 / (2 * pi) + 20) % 2 == 0 and "i4kar" or "i4kre", 1 end if d < 1.2 then return "i4zlo", 1 end return ({ "i4desc", "i4des", "i4desc" })[i], 1 end
			end
			return q.r < 19 and (q.k == 1 and "i4ziej" or "i4zie") or q.k == 1 and "i4zie" or "i4ziec", 0
		end
		if q.sz < 1 then return "i4kar", 1 elseif q.sz < 1.9 then return (floor(x + 200) + floor(y + 200)) % 2 == 0 and "i4kre" or "i4zlo", 1 end -- czerwony chodnik do namiotu
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.3) then return q.k == 1 and "i4kar" or "i4kre", 1 end
		return L.ziemia(q)
	end,
	spod = function(_, _, q) return q.k == 1 and "i4mur" or "i4ziec" end,
	woda = { "i4wat", "i4wat", "i4wat", "i4karj" }, brzeg = { "laseczka", .16 }, naWodzie = { { "kaczka", .08 }, { "pianka", .06 } },
	sciany = { { "girX", 7, 9 }, { "girY", 7, 9 }, { "lampa", 11, 13 }, { "pilka", 7, 9 }, { "podest", 6, 10 }, { "obrecz", 4, 16 }, { "woz", 4, 18 }, { "skrzynka", 9, 8 }, { "balony", 6, 12 }, { "strzalka", 5, 16 }, { "plotX", 6, 10 }, { "plotY", 6, 10 } },
	luz = { { "konfetti", 110, 1.4 }, { "prazona", 60, 1.8 }, { "bilet", 46, 2.2 }, { "serpentyna", 40, 2.2 }, { "cukierek", 24, 3 } },
	jezioro = {},
	arena = { tron = true, mur = { { "podest", 3 }, { "pilka", 3 }, { "lampa", 2 }, { "armata", 1 }, { "woz", 1 } }, luz = { { "konfetti", 26 }, { "serpentyna", 10 } } },
	duza = { tyl = { "bigtop" }, mur = { { "girX", 2 }, { "girY", 2 }, { "lampa", 1 }, { "podest", 2 } }, luz = { { "konfetti", 20 }, { "bilet", 10 } } },
	tematy = {
		{ tyl = { "bigtop" }, mur = { { "podest", 2 }, { "woz", 1 } }, luz = { { "konfetti", 14 } } },
		{ mur = { { "obrecz", 3 }, { "podest", 3 }, { "pilka", 2 } }, luz = { { "konfetti", 10 } } }, -- plac prób
		{ mur = { { "woz", 3 }, { "beczka", 3 }, { "skrzynka", 2 } }, luz = { { "bilet", 8 } } }, -- zwierzyniec na kołach
		{ tyl = { "karuzela" }, mur = { { "girX", 1 }, { "girY", 1 }, { "lawka", 2 } }, luz = { { "cukierek", 14 } } },
		{ mur = { { "organy", 1 }, { "balony", 3 }, { "lawka", 2 } }, luz = { { "serpentyna", 14 } } },
		{ mur = { { "lustro", 6 }, { "lampa", 1 } }, luz = { { "konfetti", 6 } } }, -- gabinet krzywych luster
		{ mur = { { "armata", 1 }, { "kule", 3 }, { "skrzynka", 3 } }, luz = { { "prazona", 10 } } },
	},
}

-- ---------- lista (opis pól w Bestiach) ----------
L.T = {
	i4klaun = { n = "JUST KIDDING", hp = 126, exp = 66, zl = { 40, 62 }, r = .85, wys = 2.9, pas = 4, prog = 8, hoj = 1, od = 21, go = 40, re = .25, glos = { "g_smiechK", .5, 1.6 }, odr = .6, kol = { KAR, ZL, KRE, FI } },
	i4balon = { n = "POP IDOL", hp = 132, exp = 84, zl = { 46, 70 }, r = .85, wys = 3, pas = 4.1, prog = 8, hoj = 1, od = 24, go = 42, re = .35, glos = { "g_pop", .5, .8 }, odr = 1, kol = { KAR, FI, ZL, WA } },
	i4noga = { n = "HIGH & MIGHTY", hp = 178, exp = 98, zl = { 52, 80 }, r = .8, wys = 4.4, pas = 5.6, prog = 10, hoj = 1, od = 22, go = 40, re = .35, glos = { "g_smiechM", .5, 1.4 }, odr = .4, kol = { FI, KAR, KRE, PAL.i4ski } },
	i4popc = { n = "KERNEL PANIC", hp = 420, exp = 142, zl = { 76, 116 }, r = 1.3, wys = 3.4, pas = 4.8, prog = 14, hoj = 2, od = 22, go = 40, re = .45, glos = { "g_pop", .7, .6 }, odr = .1, panc = 25, dud = true, kol = { KAR, KRE, ZA, ZL } },
	i4lapa = { n = "CLAW OF ATTRACTION", hp = 620, exp = 180, zl = { 100, 152 }, r = 1.45, wys = 4.4, pas = 5.8, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "i4plusz", kon = "PRIZES SOLD OUT", kol = { KAR, FI, ZL, PAL.i4watb } },
	i4plusz = { n = "STUFFED BULLY", hp = 40, exp = 14, zl = { 7, 14 }, r = .5, wys = 1.6, pas = 2.3, prog = 5, hoj = 0, od = 24, go = 42, re = .1, glos = { "g_piskK", .4, 1.6 }, kol = { TU, PAP, KAR } },
	i4krolik = { n = "BAD HARE DAY", hp = 168, exp = 104, zl = { 56, 86 }, r = .75, wys = 2.8, pas = 4, prog = 9, hoj = 1, od = 22, go = 42, re = .3, glos = { "g_piskK", .5, 1.1 }, odr = .6, kol = { KRE, GR, KAR, PAP } },
}
L.KTO = {
	r = "i4klaun i4klaun i4klaun", p = "i4balon i4balon", b = "i4popc i4klaun i4klaun", o = "i4noga i4klaun i4klaun", s = "i4noga i4balon", e = "i4popc i4noga", f = "i4klaun i4balon i4noga", g = "i4popc i4balon", j = "i4krolik i4klaun i4klaun", y = "i4krolik i4krolik", N = "i4lapa",
}
L.STANY = { "i4kuli", "i4bije", "i4zwisa", "i4dmucha", "i4flak", "i4tup", "i4pada", "i4lezy", "i4strzela", "i4para", "i4dymi", "i4kuca", "i4skok", "i4rzuca", "i4nurek", "i4niema", "i4wyskok", "i4dyszy" }
for k, f in M.POC do L.POC[k] = f end

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz = nil -- kotek tego gracza, dla konfetti w powietrzu
L.KONF, L.ZIEM = { KAR, ZL, TU, WA, KRE }, { PAL.i4ziej, PAL.i4zie, PAL.i4des }
local KONF, ZIEM, PRAZ = L.KONF, L.ZIEM, { KRE, ZA, PAP }
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	widz = N.kot
	local stan, odp = Na.stan, Na.odp
	local cTU, cZA, cKRE = O.c(TU), O.c(ZA), O.c(KRE)

	-- JUST KIDDING: skacze w swoim pudełku, chowa się, pudełko się trzęsie i głowa wystrzeliwuje na sprężynie. Potem zwisa i kręci mu się przed oczami
	function RU.i4klaun(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i4kuli" then
			if w.t < .24 then obrot(w, G.cel(w, dx, dy), 700 * dt) elseif w.kro == 0 then w.kro = 1 G.dzwiek("g_smiechK", .6, 1.8) Be.pas(w.x, w.y, w.rot, 6.1, .85, .46, sila(w, 16, 22), w, function() G.dzwiek("g_pop", .9, .7) G.wstrzas(1.5) end, { od = .6 }) end
			if w.t > .66 then stan(w, "i4bije") local x, y = G.kier(w.rot) sypnij(w.x + x * 4, w.y + y * 4, .8, 8, KONF, 7) end
		elseif st == "i4bije" then if w.t > .34 then stan(w, "i4zwisa") end
		elseif st == "i4zwisa" then if w.t > 1.35 then stan(w, "stoi") w.odp = los(.7, 1.4) end
		elseif gon then
			local got = odp(w, dt, .4) obrot(w, G.cel(w, dx, dy), 420 * dt)
			if got and d < 5.4 then stan(w, "i4kuli") G.dzwiek("puszka", .4, 1.6) return end
			-- porusza się tylko w powietrzu, więc jedzie szarpnięciami
			if d > 3.2 then w.stan = "idzie" w.hop = ((w.hop or los(0, 1)) + dt * 1.9) % 1 if w.hop < .5 then gonKota(w, dx, dy, 11.5, dt) end elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- POP IDOL: trzyma się z daleka i nadmuchuje złośliwe baloniki, które powoli płyną za kotkiem. Po występie schodzi z niego powietrze i lata po całej polanie jak wariat
	function RU.i4balon(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.35 + sin(G.czas() * 2 + w.dx) * .2 + (w.stan == "i4flak" and .5 or 0) - w.z) * min(1, dt * 5)
		local st = w.stan
		if st == "i4dmucha" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.kro < 2 and w.t > .55 + w.kro * .45 then
				w.kro += 1 local a = G.zar(w, .2) + (w.kro == 1 and -.5 or .5) G.dzwiek("g_pop", .6, 1.4)
				local mo = sila(w, 15, 20)
				table.insert(poc, { typ = "i4balonik", x = w.x + cos(a) * 1.2, y = w.y + sin(a) * 1.2, z = .7, vx = cos(a) * 5, vy = sin(a) * 5, t = 0, dl = 3.6, dmg = mo, kto = w, r = .75, goni = 85, po = function(X, Y) G.dzwiek("g_pop", .7, 1.1) sypnij(X, Y, .7, 9, { TU, PAL.i4turj, PAP }, 7) end })
			end
			if w.t > 1.35 then stan(w, "i4flak") w.kfl = los(0, 6.28) w.str = los(0, 1) < .5 and 1 or -1 G.dzwiek("g_miech", .6, 1.9) end
		elseif st == "i4flak" then
			w.kfl += dt * w.str * (6 + sin(w.t * 5) * 7) local x, y = cos(w.kfl), sin(w.kfl) w.rot = G.kat(x, y) G.rusz(w, x * 10 * dt, y * 10 * dt)
			if floor(w.t / .09) ~= floor((w.t - dt) / .09) then sypnij(w.x, w.y, .3, 1, { PAP, KAR }, 3) end
			if w.t > 1.3 then stan(w, "stoi") w.odp = los(1, 1.8) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 320 * dt)
			if got and d < 11 then stan(w, "i4dmucha") G.dzwiek("g_wdech", .5, 1.6) return end
			local q = sin(G.czas() * 1.3 + w.dx * 3) w.stan = "idzie"
			if d > 8 then gonKota(w, dx, dy, 5.4, dt) elseif d < 4.6 then gonKota(w, -dx, -dy, 5, dt) else gonKota(w, -dy * q, dx * q, 3.2, dt) end
		else return true end
	end
	-- HIGH & MIGHTY: trzy razy tupie szczudłem w kotka, za trzecim traci równowagę i pada przed siebie jak drzewo
	function RU.i4noga(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i4tup" then
			local te = .46
			if w.kro < 3 and w.t > .1 + w.kro * te then
				w.kro += 1 w.rot = G.cel(w, dx, dy) local X, Y = G.za(w, .35) local a, b = X - w.x, Y - w.y local q = sqrt(a * a + b * b) if q > 5 then a, b = a / q * 5, b / q * 5 end
				Be.strefa(w.x + a, w.y + b, 1.35, .56, sila(w, 13, 18), w, function(x, y) sypnij(x, y, .8, 7, ZIEM, 5) G.dzwiek("drewno", .8, .8) G.wstrzas(1.4) end)
			end
			if d > 3 then gonKota(w, dx, dy, 3.6, dt) end
			if w.t > .1 + 3 * te + .3 then stan(w, "i4pada") end
		elseif st == "i4pada" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif w.kro == 0 then
				w.kro = 1 G.dzwiek("g_piskK", .6, .7) Be.pas(w.x, w.y, w.rot, 6, 1.15, .66, sila(w, 22, 29), w, function() local x, y = G.kier(w.rot) for i = 1, 5 do sypnij(w.x + x * i, w.y + y * i, .7, 5, ZIEM, 5) end G.dzwiek("uderzenie", .9, .8) G.wstrzas(3) end)
			end
			if w.t > .86 then stan(w, "i4lezy") end
		elseif st == "i4lezy" then if w.t > 1.6 then stan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 260 * dt)
			if got and d < 6 then stan(w, "i4tup") return end
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- KERNEL PANIC: strzela salwą prażonej kukurydzy; kto podejdzie, dostaje parą. Po salwie musi ostygnąć
	function RU.i4popc(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i4strzela" then
			obrot(w, G.cel(w, dx, dy), 180 * dt)
			if w.kro < 7 and w.t > .4 + w.kro * .13 then
				w.kro += 1 local X, Y = G.za(w, .6) local a, r = los(0, 6.28), w.kro == 1 and 0 or los(.8, 3) X, Y = X + cos(a) * r, Y + sin(a) * r if G.wysokie(X, Y) then X, Y = w.x + dx, w.y + dy end
				local x, y = G.kier(w.rot) G.dzwiek("g_pop", .7, los(.8, 1.3)) w.strz = w.t
				table.insert(poc, { typ = "i4ziarno", x = w.x, y = w.y, z = 2, X0 = w.x + x * 1.4, Y0 = w.y + y * 1.4, X = X, Y = Y, t = 0, dl = .85 })
				Be.strefa(X, Y, 1.15, .85, sila(w, 13, 18), w, function(p, q) sypnij(p, q, .8, 7, PRAZ, 6) end, cZA)
			end
			if w.t > 1.75 then stan(w, "i4dymi") end
		elseif st == "i4para" then
			if w.kro == 0 then w.kro = 1 G.dzwiek("g_miech", .8, 1.2) Be.strefa(w.x, w.y, 3.3, .7, sila(w, 20, 27), w, function(x, y) sypnij(x, y, 2.6, 26, PRAZ, 9) G.dzwiek("wybuch", .5, 1.4) G.wstrzas(3) end, cKRE) end
			if w.t > .95 then stan(w, "i4dymi") end
		elseif st == "i4dymi" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.5, 1) end
		elseif gon then
			local got = odp(w, dt, .6) obrot(w, G.cel(w, dx, dy), 170 * dt)
			if got then if d < 3.4 then stan(w, "i4para") return elseif d < 13 then stan(w, "i4strzela") return end end
			if d > 6 then w.stan = "idzie" gonKota(w, dx, dy, 4.2, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	RU.i4lapa = N.gniazdo
	-- STUFFED BULLY: podskakuje, kuca i rzuca się z zębami
	function RU.i4plusz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "i4kuca" then
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.t > .36 then stan(w, "i4skok") w.sx, w.sy = G.kier(w.rot) G.dzwiek("g_piskK", .4, 1.9) end
		elseif w.stan == "i4skok" then
			if w.t < .24 then G.rusz(w, w.sx * 14 * dt, w.sy * 14 * dt) w.z = sin(w.t / .24 * pi) * .9 else w.z = 0 end
			if w.kro == 0 and d < 1.3 then w.kro = 1 G.boli(sila(w, 8, 12), dx / max(d, .1), dy / max(d, .1), 5, w) end
			if w.t > .5 then w.z = 0 stan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then
			local got = odp(w, dt, .2)
			if got and d < 2.9 then stan(w, "i4kuca") return end
			obrot(w, G.cel(w, dx, dy), 460 * dt) if d > 1.6 then w.stan = "idzie" local a = sin(G.czas() * 3 + w.dx * 4) * .5 gonKota(w, dx - dy * a, dy + dx * a, 6.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- BAD HARE DAY: rzuca kapelusz koło kotka, sam wskakuje w drugi i wyskakuje z tamtego. Kapelusz trzęsie się, zanim ktoś z niego wyskoczy
	function RU.i4krolik(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i4rzuca" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 400 * dt)
			elseif w.kro == 0 then
				w.kro = 1 local X, Y = G.za(w, .5) if G.zajete(X, Y) then X, Y = G.wolne(w.x + dx, w.y + dy) end w.hx, w.hy = X, Y
				table.insert(poc, { typ = "i4kapel", x = w.x, y = w.y, z = 2.6, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .55, fr = function(p) return 4 + floor(p.t * 14) % 4 end }) G.dzwiek("rzut", .7, 1)
				table.insert(poc, { typ = "i4kapel", x = X, y = Y, z = 0, t = -.55, dl = 1.05, stoi = true, kto = w, fr = function(p) return p.t > .4 and floor(p.t * 16) % 2 or 0 end })
			end
			if w.t > .75 then stan(w, "i4nurek") G.dzwiek("g_pop", .6, 1.5) end
		elseif st == "i4nurek" then if w.t > .3 then stan(w, "i4niema") w.pod = true end
		elseif st == "i4niema" then
			w.kx, w.ky = 0, 0
			if w.kro == 0 then w.kro = 1 Be.strefa(w.hx, w.hy, 2.3, .6, sila(w, 18, 24), w, function(x, y) sypnij(x, y, 1.4, 14, KONF, 8) G.dzwiek("g_pop", .9, .9) G.wstrzas(2) end) end
			if w.t > .55 then w.x, w.y, w.pod = w.hx, w.hy, nil stan(w, "i4wyskok") w.rot = G.cel(w, 0, 0) end
		elseif st == "i4wyskok" then w.z = sin(min(1, w.t / .4) * pi) * 1.5 if w.t > .42 then w.z = 0 stan(w, "i4dyszy") end
		elseif st == "i4dyszy" then if w.t > 1.2 then stan(w, "stoi") w.odp = los(.8, 1.5) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 400 * dt)
			if got and d < 12 then stan(w, "i4rzuca") return end
			if d > 8 then w.stan = "idzie" gonKota(w, dx, dy, 6.4, dt) elseif d < 4 then w.stan = "idzie" gonKota(w, -dx, -dy, 5.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	if L.Bo then L.Bo.start(N, RU) end
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if L.Bo and L.Bo.T[ty] then return L.Bo.rysuj(w, duszek, czas, r) end
	local bieg, an, f = floor(w.faza) % 8, "stoi", floor(czas * 5 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", bieg end
	if ty == "i4klaun" then
		if st == "idzie" then f = floor((w.hop or 0) * 8) % 8 elseif st == "i4kuli" then an, f = "kuli", floor(czas * 18) % 2 elseif st == "i4bije" then an, f = "bije", min(3, floor(t / .07)) elseif st == "i4zwisa" or st == "oglusz" then an, f = "zwisa", floor(czas * 6) % 2 end
		return duszek(`i4klaun{an}{r}{f}`, M.klaun, r * 22.5, an, f)
	elseif ty == "i4balon" then
		an, f = "leci", floor(czas * 7 + w.faza) % 8 if st == "i4dmucha" then an, f = "dmucha", min(3, floor((t % .5) / .125)) elseif st == "i4flak" then an, f = "flak", floor(czas * 14) % 4 end
		return duszek(`i4balon{an}{r}{f}`, M.balon, r * 22.5, an, f)
	elseif ty == "i4noga" then
		if st == "i4tup" then local k = max(0, t - .1) an, f = "tup", floor(k / .46) % 2 * 2 + (k % .46 < .3 and 0 or 1) elseif st == "i4pada" then an, f = "pada", t < .5 and 0 or t < .7 and 1 or 2 elseif st == "i4lezy" or st == "oglusz" then an, f = "lezy", floor(czas * 6) % 2 end
		return duszek(`i4noga{an}{r}{f}`, M.noga, r * 22.5, an, f)
	elseif ty == "i4popc" then
		if st == "i4strzela" then an, f = "strzela", w.strz and t - w.strz >= 0 and t - w.strz < .09 and 1 or t < .4 and 0 or 2 elseif st == "i4para" or st == "i4dymi" then an, f = "para", floor(czas * 8) % 4 end
		return duszek(`i4popc{an}{r}{f}`, M.popc, r * 22.5, an, f)
	elseif ty == "i4lapa" then
		local z = w.hp < w.mhp * .5 and 2 or 1 f = max(0, floor(min(3.9, t / (w.co or 2.4) * 4))) return duszek(`i4lapa{f}{z}`, M.lapa, f, z)
	elseif ty == "i4krolik" then
		if st == "i4rzuca" then an, f = "rzuca", t < .4 and 0 or 1 elseif st == "i4nurek" then an, f = "nurkuje", t < .15 and 0 or 1 elseif st == "i4niema" then an, f = "nurkuje", 2 elseif st == "i4wyskok" then an, f = "wyskok", min(2, floor(t / .14)) elseif st == "i4dyszy" or st == "oglusz" then an, f = "dyszy", floor(czas * 5) % 2 end
		return duszek(`i4krolik{an}{r}{f}`, M.krolik, r * 22.5, an, f)
	end
	an, f = "idzie", st == "idzie" and bieg or 0 if st == "i4kuca" then an, f = "kuca", 0 elseif st == "i4skok" then an, f = "gryzie", 0 end
	return duszek(`i4plusz{an}{r}{f}`, M.plusz, r * 22.5, an, f)
end
-- co policzyć zawczasu; królik i dyrektor są tylko na trzecim poziomie
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	local LI = {
		{ "i4klaun", M.klaun, { stoi = 4, idzie = 8, kuli = 2, bije = 4, zwisa = 2 } }, { "i4noga", M.noga, { stoi = 4, idzie = 8, tup = 4, pada = 3, lezy = 2 } }, { "i4balon", M.balon, { leci = 8, dmucha = 4, flak = 4 } }, { "i4popc", M.popc, { stoi = 4, idzie = 8, strzela = 3, para = 4 } }, { "i4plusz", M.plusz, { idzie = 8, kuca = 1, gryzie = 1 } },
	}
	if O.gdzie == "pie4" then table.insert(LI, { "i4krolik", M.krolik, { stoi = 4, idzie = 8, rzuca = 2, nurkuje = 3, wyskok = 3, dyszy = 2 } }) end
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for f = 0, 3 do d(`i4lapa{f}1`, M.lapa, f, 1) end
	if O.gdzie == "pie4" then L.Bo.zadania(d) end
end
-- w powietrzu: konfetti opada, a co któryś balonik ucieka w górę
local function platek(f)
	local o = R.model(45, 1)
	if f < 5 then o:at(0, 0, .1, f * 30, 1, f * 40):m(0, 0, 0, 1.5 - f % 2 * .5, .4, 1, KONF[f + 1]) else Na.kula(o, 0, 0, 1.6, 4.4, f == 5 and KAR or TU, f == 5 and PAL.i4karc or PAL.i4turc) o:m(-1.2, -1.6, 4.4, .8, .6, 1, PAP) for i = 0, 3 do o:m(sin(i + f) * .4, 0, -2 + i * .9, .4, .4, .9, KRE) end end
	return R.duszek(o, { prog = .9 })
end
function L.pyl(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 8 + .5), floor(widz.y / 8 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local t = czas * (.2 + h * .01) + h
		local bal = h % 9 == 4 local f = bal and 5 + h % 2 or (h + floor(czas * 3 + h)) % 5
		dodaj(duszek("i4pyl" .. f, platek, f), { x = a * 8 + sin(t * 1.3) * 2.6 + h % 5 - 2, y = b * 8 + cos(t) * 2.2 + h % 3 }, bal and (t * 1.3) % 9 or 5.4 - (t * 1.6) % 5.2)
	end end
end
L.duszki = L.pyl

-- ---------- rzeczy krainy, kot z zadaniem, głosy ----------
local Rz = require(script.Parent.Pie4c)
for _, k in { "krata", "RUP", "RUPKOL", "rupiec", "oltarz", "SCHOWKI" } do L[k] = Rz[k] end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P3.MOWA, Rz.P3.KOT, Rz.P3.RADAK, Rz.NOS
L.GLOSY = require(script.Parent.Pie4g)
-- ---------- dyrektor cyrku ----------
L.BOSS, L.WEJ = "i4razzle", "ladies and gentlekittens"
L.FIN = { baner = "CARNIVAL CLOSED!", pod = "no refunds. no encores.", tab = "BOX OFFICE", wej = "ladies and gentlekittens, the show must never end" }
L.RADA = "The spotlight shows which ring blows up next. Run to another one. And when he strikes, step sideways: the whip lands behind you."
L.Bo = require(script.Parent.Pie4b)
for k, v in L.Bo.T do L.T[k] = v end
for k, f in L.Bo.POC do L.POC[k] = f end
for _, s in L.Bo.STANY do table.insert(L.STANY, s) end
L.SCENKI, L.SMIERC, L.podloga, L.czysc = L.Bo.SCENKI, L.Bo.SMIERC, L.Bo.podloga, L.Bo.czysc
return L
