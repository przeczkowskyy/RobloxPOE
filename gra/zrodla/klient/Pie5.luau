--!native
--!optimize 2
-- Piekło 5: THE LAST GATE, ostatnia kraina gry. Twierdza nad przepaścią, za nią portal do kociego świata, a przed portalem pies o trzech głowach.
-- Tu są: krajobraz trzeciego poziomu (dziedziniec przed bramą) i zachowania potworów krainy. Wygląd potworów: Pie5m.luau, CERBERUS: Pie5b.luau (etapy: Pie5b1, Pie5b2, Pie5b3), rzeczy i koty z zadaniami: Pie5c.luau, głosy: Pie5g.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, M = require(script.Parent.Pie4n), require(script.Parent.Pie5m)
local L = { RU = {}, T = {}, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, CZ, CZJ, ISK, FI, FIJ, FIC, MU, MUJ, MUC, LA, LAJ, DU, DUJ, FU = PAL.papier, PAL.i0law, PAL.i0lawj, PAL.i0iskr, PAL.i5fio, PAL.i5fioj, PAL.i5fioc, PAL.i5mur, PAL.i5murj, PAL.i5murc, PAL.i5lan, PAL.i5lanj, PAL.i0dusz, PAL.i0duszj, PAL.i5fut
L.N, L.MO, L.MAPA, L.WAGA = "THE LAST GATE", 9, "i5zie", { 7.6, 3.8 }

-- ---------- krajobraz ----------
L.LOSUJ = { gr = { r = 4, p = 3, b = 3, o = 3, s = 2, e = 2, f = 4, g = 2, j = 3, y = 2, c = 5, d = 3 }, ile = 36, N = 3, boss = "B", duze = "EAE", staw = 3, jez = 1 }
L.ODC = { PAL.i5fio, .1, 1 }
-- bruk twierdzy, a gdzie świat pękł, wyrasta trawa z tamtej strony
function L.ziemia(q) if q.s > .8 then return q.k == 1 and "i5tra" or "i5trac", 0 elseif q.s > .46 then return q.k == 1 and "i5ziej" or "i5zie", 0 elseif q.s < -.6 then return q.k == 1 and "i5murc" or "i5ziec", 0 end return q.k == 1 and "i5zie" or "i5ziec", 0 end
-- trzy pieczęcie przed portalem, po jednej na głowę: lewa czerwona, dolna zielona, prawa ciemna (względem środka areny); korzysta z nich Cerberus
L.PIECZ = { { -8.2, -8.2 }, { 8.2, -8.2 }, { 8.2, 8.2 } }
-- łapa narysowana na ziemi: u, v = odległość od jej środka, k = wielkość
function L.lapa(u, v, k) if (u / 1.15) ^ 2 + ((v + .5 * k) / .85) ^ 2 < (.9 * k) ^ 2 then return true end for i, p in { { -1.25, .35 }, { -.45, 1.15 }, { .45, 1.15 }, { 1.25, .35 } } do if (u - p[1] * k) ^ 2 + (v - p[2] * k) ^ 2 < (.4 * k) ^ 2 then return true end end return false end
-- znaki na posadzce rysowane w ekranie: a = w prawo, b = w dół, a środek zawsze na środku kratki, żeby każdy wyszedł taki sam
function L.znak(x, y, q, X, Y) local u, v = floor(x) - floor(x - q.dx + X), floor(y) - floor(y - q.dy + Y) return (u + v) * .7071, (u - v) * .7071 end
function L.serce(a, b, k) local u, v = a / k, (.3 - b) / (k * 1.4) return (u * u + v * v - 1) ^ 3 - u * u * v ^ 3 <= 0 end
local PK = { "i5sztc", "i5trac", "i5fioc" }
L.KRAJ = {
	rozstaw = 4.4, prog = 5.4,
	zie = function(x, y, q)
		if q.r then
			local r = q.r
			for i, p in L.PIECZ do
				local a, b = q.dx - p[1], q.dy - p[2]
				if a * a + b * b < 20 then local A, B = L.znak(x, y, q, p[1], p[2]) local d = A * A + B * B if d < 4.05 ^ 2 then return (d > 3.45 ^ 2 or abs(A) + abs(B) < 1.9) and "i5zlo" or PK[i], 1 end end
			end
			if r < 19 then
				-- wielka psia łapa pośrodku
				if r < 7 then local A, B = L.znak(x, y, q, 0, 0) A = abs(A) if (A / 2.7) ^ 2 + ((B - 1.7) / 2.5) ^ 2 < 1 or (A - 1.4) ^ 2 + ((B + 3) / 1.45) ^ 2 < 1 or (A - 3.6) ^ 2 + ((B + .9) / 1.4) ^ 2 < 1 then return "i5zlo", 1 end end
				if r > 17.6 then return "i5zlo", 1 elseif r > 16.4 then return "i5plac", 1 elseif r > 6.6 and r < 7.4 then return "i5plac", 1 end
				return (floor(x / 2 + 100) + floor(y / 2 + 100)) % 2 == 0 and "i5mur" or "i5murc", 1
			end
			return q.k == 1 and "i5zie" or "i5ziec", 0
		end
		if q.sz < 1.5 then return q.k == 1 and "i5pla" or "i5plac", 1 elseif q.sz < 2.1 then return "i5zlo", 1 end -- jasna droga do bramy
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.3) then return q.k == 1 and "i5mur" or "i5murc", 1 end
		return L.ziemia(q)
	end,
	spod = function(_, _, q) return q.k == 1 and "i5murc" or "i5otch" end,
	woda = { "i5otch", "i5otch", "i5otc", "i5fio" }, brzeg = { "okruch", .3 }, naWodzie = { { "kepa", .16 }, { "duszek", .05 } },
	sciany = { { "kolumna", 9, 9 }, { "sztX", 8, 9 }, { "sztY", 8, 9 }, { "lampa", 10, 13 }, { "znicz", 8, 13 }, { "misa", 5, 14 }, { "pilka", 6, 13 }, { "koscd", 6, 13 }, { "lancX", 6, 10 }, { "lancY", 6, 10 }, { "gruz", 6, 9 }, { "krysztal", 6, 10 }, { "klodka", 4, 16 } },
	luz = { { "kostki", 90, 1.6 }, { "okruch", 70, 1.8 }, { "drapy", 50, 2.2 }, { "slina", 34, 2.6 }, { "iskry", 40, 2.4 }, { "trawa", 26, 3 } },
	jezioro = {},
	arena = { tron = true, mur = { { "znicz", 3 }, { "sztX", 1 }, { "sztY", 1 }, { "klodka", 2 }, { "koscd", 2 }, { "kolumna", 2 } }, luz = { { "kostki", 14 }, { "drapy", 12 } } },
	duza = { tyl = { "buda" }, mur = { { "misa", 3 }, { "koscd", 2 }, { "pilka", 2 }, { "hydrant", 1 } }, luz = { { "kostki", 24 }, { "slina", 12 } } },
	tematy = {
		{ tyl = { "buda" }, mur = { { "misa", 2 }, { "koscd", 2 } }, luz = { { "kostki", 18 } } }, -- buda na trzy głowy
		{ mur = { { "pilka", 4 }, { "mysz", 2 }, { "hydrant", 2 } }, luz = { { "slina", 16 } } }, -- plac zabaw Cerberusa
		{ mur = { { "posag", 3 }, { "znicz", 2 } }, luz = { { "okruch", 10 } } },
		{ mur = { { "pekn", 4 }, { "gruz", 2 } }, luz = { { "trawa", 30 } } }, -- tu widać koci świat
		{ mur = { { "leb", 1 }, { "lapa", 2 }, { "kolumnaL", 2 }, { "gruz", 3 } }, luz = { { "okruch", 22 } } }, -- rozbity posąg
		{ tyl = { "wieza" }, mur = { { "widly", 2 }, { "skrzynka", 3 }, { "beczka", 3 } }, luz = { { "kostki", 8 } } }, -- koszary
		{ mur = { { "dzwon", 1 }, { "lancX", 2 }, { "lancY", 2 }, { "klodka", 2 } }, luz = { { "iskry", 12 } } },
	},
}

-- ---------- lista (opis pól w Bestiach) ----------
L.T = {
	i5kic = { n = "HELL KITTEN", hp = 134, exp = 72, zl = { 44, 66 }, r = .7, wys = 2.4, pas = 3.6, prog = 8, hoj = 1, od = 22, go = 42, re = .25, glos = { "g_smiechK", .5, 1.8 }, odr = .8, kol = { CZ, PAL.i5roz, PAL.i0lawc, ISK } },
	i5straz = { n = "PURRGATORY GUARD", hp = 430, exp = 150, zl = { 80, 122 }, r = 1.1, wys = 3.8, pas = 5.2, prog = 14, hoj = 2, od = 21, go = 40, re = .4, glos = { "bron", .6, .8 }, odr = .1, panc = 30, dud = true, kol = { LA, LAJ, FI, PAL.i5zlo } },
	i5zjawa = { n = "CAT-O'-NINE-WAILS", hp = 182, exp = 104, zl = { 56, 84 }, r = .85, wys = 3, pas = 4.4, prog = 10, hoj = 1, od = 23, go = 42, re = .35, glos = { "g_upior", .5, 1.3 }, odr = .8, kol = { DU, DUJ, PAL.i0duszc, PAL.i5nie } },
	i5garg = { n = "GARGLE-OYLE", hp = 320, exp = 128, zl = { 68, 104 }, r = 1.15, wys = 3.2, pas = 4.6, prog = 12, hoj = 1, od = 21, go = 40, re = .4, glos = { "g_babelki", .8, .7 }, odr = .15, panc = 20, dud = true, kol = { MU, MUJ, MUC, FI } },
	i5klapa = { n = "THE CAT FLAP", hp = 660, exp = 190, zl = { 106, 160 }, r = 1.5, wys = 4.2, pas = 5.8, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "i5brat", kon = "FLAP NAILED SHUT", kol = { FI, FIJ, MU, PAL.i0kosc } },
	i5brat = { n = "BRAT OUT OF HELL", hp = 44, exp = 15, zl = { 8, 15 }, r = .5, wys = 2, pas = 2.8, prog = 5, hoj = 0, od = 24, go = 42, re = .1, glos = { "g_piskK", .4, 1.9 }, kol = { FU, PAL.i5futj, FI } },
}
L.KTO = {
	r = "i5kic i5kic i5kic", p = "i5zjawa i5kic", b = "i5straz i5kic i5kic", o = "i5garg i5kic i5kic", s = "i5garg i5zjawa", e = "i5straz i5garg", f = "i5kic i5zjawa i5garg", g = "i5straz i5zjawa", j = "i5garg i5kic", y = "i5zjawa i5zjawa", c = "i5boks i5kic", d = "i5boks i5zjawa", N = "i5klapa",
}
L.STANY = { "i5gwizd", "i5mierzy", "i5dzgie", "i5smieje", "i5zamach", "i5rab", "i5utknal", "i5wyje", "i5smark", "i5gulgo", "i5pluje", "i5wzbija", "i5sunie", "i5kamien", "i5czai", "i5pik" }
for k, f in M.POC do L.POC[k] = f end

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz = nil -- kotek tego gracza, dla iskier w powietrzu
L.ZIEM, L.KAM = { PAL.i5ziej, PAL.i5zie, MUC }, { MU, MUJ, MUC }
local ZIEM, KAM, OLEJ, LZY, OGN = L.ZIEM, L.KAM, { FI, FIJ, FIC }, { DUJ, PAL.i5nie, DU }, { CZ, CZJ, ISK }
function L.start(N)
	local G, Be, obrot, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	widz = N.kot
	local stan, odp = Na.stan, Na.odp
	local cFI, cDU = O.c(FIJ), O.c(DU)
	-- o ile stopni kotek musiałby się obrócić, żeby spojrzeć na potwora
	local function patrzy(dx, dy) return abs((G.kat(-dx, -dy) - (N.kot.rotp or 0) + 180) % 360 - 180) end

	-- HELL KITTEN: gdy kotek patrzy, stoi i niewinnie pogwizduje; gdy się odwróci, skrada się i dźga widłami od tyłu
	function RU.i5kic(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i5mierzy" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 700 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 3.9, .7, .26, sila(w, 17, 23), w, nil, { od = .4 }) end
			if w.t > .4 then stan(w, "i5dzgie") w.sx, w.sy = G.kier(w.rot) G.dzwiek("bron", .5, 1.6) end
		elseif st == "i5dzgie" then if w.t < .12 then G.rusz(w, w.sx * 10 * dt, w.sy * 10 * dt) end if w.t > .4 then stan(w, "i5smieje") G.dzwiek("g_smiechK", .5, 1.9) end
		elseif st == "i5smieje" then if w.t > 1.15 then stan(w, "stoi") w.odp = los(.6, 1.2) w.cier = 0 end
		elseif gon then
			local got = odp(w, dt, .4) local p = patrzy(dx, dy) obrot(w, G.cel(w, dx, dy), 560 * dt)
			if d < 2.7 and got and (p > 95 or (w.cier or 0) > 1.5) then stan(w, "i5mierzy") return end
			if p < 50 and d < 7.5 and (w.cier or 0) < 1.6 then -- przyłapany: nic nie robię, tylko gwiżdżę
				w.cier = (w.cier or 0) + dt if st ~= "i5gwizd" then stan(w, "i5gwizd") end
				return
			end
			if d > 2.3 then w.stan = "idzie"
				local kx, ky = G.kier((N.kot.rotp or 0) + 180) local x, y = dx + kx * 2.2, dy + ky * 2.2 -- cel: dwa klocki za plecami kotka
				if d < 6 and p < 80 then local s = (w.dx + w.dy) % 2 < 1 and 1 or -1 x, y = -dy * s + dx * .25, dx * s + dy * .25 end gonKota(w, x, y, 8.2, dt)
			else w.stan = "stoi" w.cier = (w.cier or 0) + dt end
		else return true end
	end
	-- PURRGATORY GUARD: szeroki zamach halabardą, potem rąbnięcie z góry. Ostrze wbija się w ziemię, a hełm zjeżdża mu na nos
	function RU.i5straz(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i5zamach" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 82, 4.9, .5, sila(w, 19, 25), w, function() G.dzwiek("zryw", .8, .6) G.dzwiek("bron", .7, .7) G.wstrzas(2) end, { od = .8 }) end
			if w.t > 1 then stan(w, "i5rab") end
		elseif st == "i5rab" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 5.9, .95, .5, sila(w, 24, 31), w, function() local x, y = G.kier(w.rot) for i = 2, 5 do sypnij(w.x + x * i, w.y + y * i, .7, 5, ZIEM, 6) end G.dzwiek("uderzenie", .9, .7) G.dzwiek("bron", .8, .5) G.wstrzas(3.5) end) end
			if w.t > .95 then stan(w, "i5utknal") G.dzwiek("puszka", .8, .8) end
		elseif st == "i5utknal" then if floor(w.t / .4) ~= floor((w.t - dt) / .4) then G.dzwiek("rzmetal", .35, 1.3) end if w.t > 1.9 then stan(w, "stoi") w.odp = los(.5, 1) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 240 * dt)
			if got and d < 4.2 then stan(w, "i5zamach") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else return true end
	end
	-- CAT-O'-NINE-WAILS: zawodzi trzy razy, a w każdej fali jest inna przerwa. Potem musi wydmuchać nos
	function RU.i5zjawa(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.4 + sin(G.czas() * 1.8 + w.dx) * .2 - w.z) * min(1, dt * 4)
		local st = w.stan
		if st == "i5wyje" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 300 * dt) end
			if w.kro < 3 and w.t > .6 + w.kro * .62 then
				w.kro += 1 w.kat = (w.kro == 1 and G.kat(dx, dy) + 180 or w.kat) + (w.kro == 1 and los(-40, 40) or (w.kro == 2 and 1 or -1) * los(70, 120)) G.dzwiek("g_upior", .8, .8 + w.kro * .25)
				Be.fala(w.x, w.y, .8, 11, 6.4, sila(w, 15, 20), w, { kolor = cDU, rot = w.kat, luk = 142 }) sypnij(w.x, w.y, .8, 6, LZY, 6)
			end
			if w.t > 2.4 then stan(w, "i5smark") G.dzwiek("g_p5placz", .7, 1.3) end
		elseif st == "i5smark" then if w.kro == 0 and w.t > .7 then w.kro = 1 G.dzwiek("g_miech", .8, .7) sypnij(w.x, w.y, 1, 8, LZY, 5) end if w.t > 1.8 then stan(w, "stoi") w.odp = los(1, 1.8) end
		elseif gon then
			local got = odp(w, dt, .6) obrot(w, G.cel(w, dx, dy), 300 * dt)
			if got and d < 8.5 then stan(w, "i5wyje") return end
			w.stan = "idzie" local q = sin(G.czas() * .9 + w.dy)
			if d > 7 then gonKota(w, dx, dy, 5.6, dt) elseif d < 4 then gonKota(w, -dx, -dy, 5, dt) else gonKota(w, -dy * q, dx * q, 3.4, dt) end
		else return true end
	end
	-- GARGLE-OYLE: płucze gardło olejem i pluje, albo wzbija się i sunie nisko po linii. Po ślizgu wbija się głową w bruk i kamienieje
	function RU.i5garg(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i5gulgo" then
			obrot(w, G.cel(w, dx, dy), 300 * dt) if floor(w.t / .16) ~= floor((w.t - dt) / .16) then G.dzwiek("g_babelki", .5, 1 + w.t * .5) end
			if w.t > .95 then stan(w, "i5pluje") end
		elseif st == "i5pluje" then
			if w.kro == 0 then w.kro = 1 G.dzwiek("g_slina", .9, .7)
				for i = -1, 1 do local X, Y = G.za(w, .4) local a, b = X - w.x, Y - w.y X, Y = X - b * i * .42, Y + a * i * .42 local q = sqrt((X - w.x) ^ 2 + (Y - w.y) ^ 2) if q > 9 then X, Y = w.x + (X - w.x) / q * 9, w.y + (Y - w.y) / q * 9 end
					table.insert(poc, { typ = "i5olej", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .75, fr = function(p) return floor(p.t * 9) % 4 end })
					Be.strefa(X, Y, 1.4, .75, sila(w, 16, 21), w, function(p, q_) Be.kaluza(p, q_, 1.4, 4, { dmg = sila(w, 4, 6), ef = "lep", kolor = cFI }) sypnij(p, q_, 1, 10, OLEJ, 5) G.dzwiek("g_plusk", .7, .8) end, cFI) end
			end
			if w.t > .9 then stan(w, "stoi") w.odp = los(.5, 1) end
		elseif st == "i5wzbija" then
			w.z = min(1, w.t / .5) * 1.4 if w.t < .4 then obrot(w, G.cel(w, dx, dy), 500 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 9.4, 1.25, .5, sila(w, 22, 29), w, nil) G.dzwiek("g_lopot", 1, .8) end
			if w.t > .85 then stan(w, "i5sunie") w.sx, w.sy = G.kier(w.rot) G.dzwiek("g_kamien", .8, 1.2) end
		elseif st == "i5sunie" then
			local x, y = w.x, w.y G.rusz(w, w.sx * 24 * dt, w.sy * 24 * dt) w.z = 1.4 * (1 - w.t / .38) sypnij(w.x, w.y, .6, 1, ZIEM, 3)
			if w.t > .37 or abs(w.x - x) + abs(w.y - y) < 4 * dt then w.z = 0 stan(w, "i5kamien") sypnij(w.x + w.sx, w.y + w.sy, 1.2, 14, KAM, 7) G.dzwiek("rozpad", .8, 1.1) G.wstrzas(4) end
		elseif st == "i5kamien" then if w.t > 1.9 then stan(w, "stoi") w.odp = los(.6, 1.2) G.dzwiek("g_kamien", .5, 1.4) sypnij(w.x, w.y, .8, 5, KAM, 4) end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 220 * dt)
			if got and d < 9.5 then w.co_ = not w.co_ stan(w, w.co_ and d > 3 and "i5gulgo" or "i5wzbija") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.i5klapa = N.gniazdo
	-- BRAT OUT OF HELL: lata zygzakiem i pikuje z zębami
	function RU.i5brat(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "i5czai" then
			obrot(w, G.cel(w, dx, dy), 600 * dt) if w.t > .4 then stan(w, "i5pik") w.sx, w.sy = G.kier(w.rot) G.dzwiek("g_piskK", .4, 2) end
		elseif w.stan == "i5pik" then
			if w.t < .3 then G.rusz(w, w.sx * 15 * dt, w.sy * 15 * dt) end
			if w.kro == 0 and d < 1.3 then w.kro = 1 G.boli(sila(w, 9, 13), dx / max(d, .1), dy / max(d, .1), 5, w) end
			if w.t > .5 then stan(w, "stoi") w.odp = los(.7, 1.3) end
		elseif gon then
			local got = odp(w, dt, .3) if got and d < 3.4 then stan(w, "i5czai") return end
			obrot(w, G.cel(w, dx, dy), 500 * dt) w.stan = "idzie" local a = sin(G.czas() * 4 + w.dx * 4) * 1.1 if d > 2.2 then gonKota(w, dx - dy * a, dy + dx * a, 7.6, dt) else gonKota(w, -dy, dx, 5, dt) end
		else return true end
	end
	if L.Re then L.Re.start(N, RU) end
	if L.Bo then L.Bo.start(N, RU) end
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if L.Bo and L.Bo.T[ty] then return L.Bo.rysuj(w, duszek, czas, r) end
	if L.Re and L.Re.T[ty] then return L.Re.rysuj(w, duszek, czas, r) end
	local bieg, an, f = floor(w.faza) % 8, "stoi", floor(czas * 4 + w.faza) % 4
	if st == "idzie" then an, f = "idzie", bieg end
	if ty == "i5kic" then
		if st == "i5gwizd" then an, f = "gwizd", floor(czas * 3 + w.faza) % 2 elseif st == "i5mierzy" then an, f = "mierzy", 0 elseif st == "i5dzgie" then an, f = "dzgie", t < .14 and 0 or 1 elseif st == "i5smieje" then an, f = "smieje", floor(czas * 7) % 2 end
		return duszek(`i5kic{an}{r}{f}`, M.kic, r * 22.5, an, f)
	elseif ty == "i5straz" then
		if st == "i5zamach" then an, f = "zamach", t < .66 and 0 or t < .74 and 1 or 2 elseif st == "i5rab" then an, f = "rab", t < .76 and 0 or 1 elseif st == "i5utknal" or st == "oglusz" then an, f = "utknal", floor(czas * 4) % 2 end
		return duszek(`i5straz{an}{r}{f}`, M.straz, r * 22.5, an, f)
	elseif ty == "i5zjawa" then
		an, f = "leci", floor(czas * 7 + w.faza) % 8 if st == "i5wyje" then an, f = "wyje", t < .5 and floor(t / .25) or 2 + floor(czas * 12) % 2 elseif st == "i5smark" or st == "oglusz" then an, f = "smark", t > .7 and t < 1.1 and 1 or 0 end
		return duszek(`i5zjawa{an}{r}{f}`, M.zjawa, r * 22.5, an, f)
	elseif ty == "i5garg" then
		if st == "i5gulgo" then an, f = "gulgo", floor(czas * 10) % 4 elseif st == "i5pluje" then an, f = "pluje", t < .16 and 0 or 1 elseif st == "i5wzbija" then an, f = "wzbija", floor(t * 7) % 2 elseif st == "i5sunie" then an, f = "sunie", floor(czas * 14) % 2 elseif st == "i5kamien" or st == "oglusz" then an, f = "kamien", floor(czas * 5) % 2 elseif an == "stoi" then f = 0 end
		return duszek(`i5garg{an}{r}{f}`, M.garg, r * 22.5, an, f)
	elseif ty == "i5klapa" then
		local z = w.hp < w.mhp * .5 and 2 or 1 f = max(0, floor(min(3.9, t / (w.co or 2.4) * 4))) if (w.drzy or 0) > .2 then f = 2 elseif f == 2 then f = 1 end return duszek(`i5klapa{f}{z}`, M.klapa, f, z)
	end
	an, f = "leci", floor(czas * 11 + w.faza) % 4 if st == "i5czai" then an, f = "mierzy", 0 elseif st == "i5pik" then an, f = "pik", 0 end
	return duszek(`i5brat{an}{r}{f}`, M.brat, r * 22.5, an, f)
end
-- co policzyć zawczasu; Cerberus i bokser są tylko na trzecim poziomie
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for _, q in {
		{ "i5kic", M.kic, { stoi = 4, idzie = 8, gwizd = 2, mierzy = 1, dzgie = 2, smieje = 2 } }, { "i5straz", M.straz, { stoi = 4, idzie = 8, zamach = 3, rab = 2, utknal = 2 } }, { "i5zjawa", M.zjawa, { leci = 8, wyje = 4, smark = 2 } },
		{ "i5garg", M.garg, { stoi = 1, idzie = 8, gulgo = 4, pluje = 2, wzbija = 2, sunie = 2, kamien = 2 } }, { "i5brat", M.brat, { leci = 4, mierzy = 1, pik = 1 } },
	} do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for f = 0, 3 do d(`i5klapa{f}1`, M.klapa, f, 1) end
	if O.gdzie == "pie5" then if L.Re then L.Re.zadania(d) end if L.Bo then L.Bo.zadania(d) end end
end
-- w powietrzu: iskry i popiół lecą w górę, a co któryś motyl z tamtej strony błądzi między nimi
local function platek(f)
	local o = R.model(45, 1)
	if f < 4 then o:m(0, 0, 0, 1.3 - f % 2 * .3, 1, 1.3 - f % 2 * .3, ({ CZJ, ISK, FIJ, PAL.i5niej })[f + 1]) if f > 1 then o:m(.8, 0, 1.4, .6, .6, .6, ({ CZJ, ISK, FIJ, PAL.i5niej })[f + 1]) end
	else local q = f % 2 == 0 and 40 or 76 for s = -1, 1, 2 do local u = o:at(0, 0, 0, 0, 1, 0, s * q) u:m(0, 0, .2, 1, 2.2, 2.6, f < 6 and PAL.i5niej or PAL.i5slo) u:m(0, -.6, 2.4, 1, 1.4, 1.2, f < 6 and PAL.i5nie or PAL.i5roz) end o:m(0, 0, -.2, .7, 2.6, .8, PAL.tusz) end
	return R.duszek(o, { prog = .9 })
end
function L.pyl(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 8 + .5), floor(widz.y / 8 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local t = czas * (.2 + h * .01) + h
		local mot = h % 6 == 4 local f = mot and 4 + h % 2 * 2 + floor(czas * 7 + h) % 2 or h % 4
		dodaj(duszek("i5pyl" .. f, platek, f), { x = a * 8 + sin(t * (mot and 2 or 1.1)) * 2.8 + h % 5 - 2, y = b * 8 + cos(t * 1.3) * 2.4 + h % 3 }, mot and 2 + sin(t * 3) * .8 or (t * 1.5 + h) % 6)
	end end
end
L.duszki = L.pyl

-- ---------- CERBERUS i bokser: tylko trzeci poziom ----------
local Bo, Re = require(script.Parent.Pie5b), require(script.Parent.Pie5r)
L.Bo, L.Re, L.SCENKI, L.SMIERC, L.PRZEM = Bo, Re, Bo.SCENKI, Bo.SMIERC, Bo.PRZEM
for _, q in { Bo, Re } do for k, t in q.T do L.T[k] = t end for k, f in q.POC do L.POC[k] = f end for _, s in q.STANY do table.insert(L.STANY, s) end end
L.BOSS, L.WEJ = "i5cer", "three heads. SPIKE always goes first"
L.RADA = "Three heads, three turns. Lead the fire back to Spike, make Drooler slip on his own drool, and slam the locks when Old Growl howls."
L.FIN = { baner = "THE UNDERWORLD CLEARED!", pod = "who is a good boy? all of him", tab = "THREE BOWLS OF LOOT", wej = L.WEJ }
function L.duszki(dodaj, duszek, czas) L.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
function L.podloga(ekran) Re.podloga(ekran) Bo.podloga(ekran) end
function L.czysc() Bo.czysc() end

-- ---------- rzeczy krainy, kot z zadaniem, głosy ----------
local Rz = require(script.Parent.Pie5c)
for _, k in { "krata", "RUP", "RUPKOL", "rupiec", "oltarz", "SCHOWKI" } do L[k] = Rz[k] end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P3.MOWA, Rz.P3.KOT, Rz.P3.RADAK, Rz.OBROZA
L.GLOSY = require(script.Parent.Pie5g)
return L
