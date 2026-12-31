--!native
--!optimize 2
-- Boss: NINE LIVES, demon z dziewięcioma ogonami. Ginie dziewięć razy; za każdym razem wstaje mniejszy, szybszy i umie co innego, a duch poprzedniego życia siada na pieczęci i patrzy.
-- Zwykły atak: bije łapą po tej stronie, gdzie ma mniej ogonów, więc ucieka się na stronę, gdzie jest ich więcej. Ogony mówią też, ile żyć mu zostało. Jego pomysł: dziewięć żyć, w każdym inny popisowy atak.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, M = require(script.Parent.Pie4n), require(script.Parent.Pie5p2m)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {}, M = M }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, NI, NIJ, ZL, DU, DUJ, WE, WEJ = PAL.papier, PAL.i5nin, PAL.i5ninj, PAL.i5slo, PAL.i0dusz, PAL.i0duszj, PAL.i0law, PAL.i0lawj
local FUT, DUS, BRU, CER = { NI, NIJ, PAL.i5futj }, { DU, DUJ, PAP }, { PAL.i5mur, PAL.i5murj, PAL.i5murc }, { PAP, PAL.i5ton, PAL.i5tonj }
for k, f in M.POC do B.POC[k] = f end
B.T = { i5nine = { n = "NINE LIVES", hp = 520000, bije = 4.7, exp = 410, zl = { 1850, 2400 }, r = 1.9, wys = 6, pas = 8, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, zyw = 15, boss = true, dud = true, kol = { NI, NIJ, ZL, PAL.i5zlo } } }
B.STANY = { "i5lapsko", "i5swoj", "i5ginie", "i5wstaje", "i5ogony", "i5klaki", "i5pazury", "i5wazony", "i5ogorek", "i5welna", "i5bochen", "i5wir", "i5dziewiec", "i5siada", "i5niema" }
-- popisowy atak każdego życia, od dziewiątego (największy kot) do pierwszego
local SWOJE = { [9] = "i5ogony", [8] = "i5klaki", [7] = "i5pazury", [6] = "i5wazony", [5] = "i5ogorek", [4] = "i5welna", [3] = "i5bochen", [2] = "i5wir", [1] = "i5dziewiec" }
-- na co umarł
local POWOD = { [9] = "curiosity", [8] = "a very big hairball", [7] = "the new sofa", [6] = "gravity", [5] = "a cucumber", [4] = "one loose thread", [3] = "a nap that was too good", [2] = "spinning too much" }
local ZR = 13.4 -- jak w Pie5p2.luau: pieczęcie w kole
local function piecz(i) local a = i * 2 * pi / 9 + pi * .75 return cos(a) * ZR, sin(a) * ZR end
local G_ = nil
local function mozg(w) return type(w.wol) == "table" and w.wol or {} end

function B.start(N, RU)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	G_ = G
	local cZL, cDU, cWE = O.c(ZL), O.c(DU), O.c(WEJ)
	local S = {}
	local U = Na.boss({ N = N, S = S, ZA = "i5lapsko", SILA = { 1, 1.08, 1.15 }, odp = { .7, .5, .35 }, POPIS = { { "i5swoj" }, { "i5swoj" }, { "i5swoj" } },
		zajety = function() return true end, -- fazy liczą się tu w życiach, nie w trzecich częściach paska
		idz = function(w, dt, dx, dy, d, q) local v = 5 + (9 - (q.zyc or 9)) * .5 obrot(w, G.cel(w, dx, dy), 320 * dt) if d > 2 + (q.zyc or 9) * .3 then w.stan = "idzie" N.gonKota(w, dx, dy, v, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	local function skala(q) return M.skala(q.zyc or 9) / M.skala(9) end
	local function huk(x, y, r, k, gl) sypnij(x, y, r * .7, floor(r * 8), k or BRU, 7) G.dzwiek("uderzenie", gl or .8, los(.8, 1)) G.wstrzas(r) end

	-- FEWER TAILS: łapa spada po tej stronie, gdzie ogonów jest mniej
	function S.i5lapsko(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = true q.ile = (q.ile or 0) + 1 q.bok = los(0, 1) < .5 and 1 or -1 q.cios = nil G.dzwiek("g_kroki", .7, .8) end
		local te = .62 - fa * .06
		if w.t < te then obrot(w, G.cel(w, dx, dy), 520 * dt) if d > 3 then N.gonKota(w, dx, dy, 5, dt) end
		elseif not q.cios then
			q.cios = true w.kx, w.ky = 0, 0 local ro = 3.4 + 3.6 * skala(q)
			Be.stozek(w.x, w.y, w.rot + q.bok * 62, 68, ro, .5, sila(w, 22, 28), w, function() local x, y = G.kier(w.rot + q.bok * 50) huk(w.x + x * ro * .6, w.y + y * ro * .6, 2.2, BRU) end, { od = .3 })
		end
		if w.t > te + .85 then if q.ile < fa then stan(w, "i5lapsko") else q.bok = 0 wolny(w) end end
	end
	function S.i5swoj(w, _, _, _, _, q) q.bok = 0 stan(w, SWOJE[q.zyc or 9]) end
	-- życie 9, TAIL FAN: ogony spadają wachlarzem, najpierw co drugi, potem reszta
	function S.i5ogony(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 600 * dt) return end
		if not w.bum then w.bum = true q.kat = w.rot G.dzwiek("g_lopot", 1, .6)
			for i = 1, 9 do local po = i % 2 == 0 local a = q.kat + (i - 5) * 21 Be.pas(w.x, w.y, a, 14, .95, po and 1.75 or .95, sila(w, 22, 28), w, function() local x, y = G.kier(a) for k = 3, 12, 3 do sypnij(w.x + x * k, w.y + y * k, .7, 4, BRU, 6) end if i > 7 then G.wstrzas(5) G.dzwiek("wielkie", .9, po and 1 or .8) end end) end
		end
		if w.t > 2.5 then wolny(w, .5) end
	end
	-- życie 8, HAIRBALL: trzy kłaki, które powoli toczą się za kotkiem i pękają
	function S.i5klaki(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum, q.nr_ = true, 0 end
		if q.nr_ < 3 and w.t > .5 + q.nr_ * .55 then
			q.nr_ += 1 local a = G.zar(w, .2) + (q.nr_ - 2) * .5 G.dzwiek("g_p5kaszel", 1, .8 + q.nr_ * .1)
			local bum = function(X, Y) sypnij(X, Y, 1.2, 14, FUT, 7) G.dzwiek("g_pop", .8, .6) end
			table.insert(poc, { typ = "i5klak", x = w.x + cos(a) * 2, y = w.y + sin(a) * 2, z = .4, vx = cos(a) * 6.4, vy = sin(a) * 6.4, t = 0, dl = 3.4, dmg = sila(w, 20, 26), kto = w, r = 1.1, goni = 70, po = bum, fr = function(p) return floor(p.t * 9) % 8 end })
		end
		if w.t > 2.5 then wolny(w, .6) end
	end
	-- życie 7, NEW SOFA: cztery równe rysy przez pół areny, potem drugie pod skosem
	function S.i5pazury(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.nr_ = true, 0 end if w.t < .3 then obrot(w, G.cel(w, dx, dy), 600 * dt) end
		if q.nr_ < 3 and w.t > .3 + q.nr_ * .85 then
			q.nr_ += 1 local X, Y = G.za(w, .2) local a = G.cel(w, dx, dy) + (q.nr_ - 1) * 55 local x, y = G.kier(a) local px, py = G.kier(a + 90) G.dzwiek("grzeb", .9, .8)
			for i = 0, 3 do local e = (i - 1.5) * 2.9 + (q.nr_ % 2) * .9 Be.pas(X + px * e - x * 9, Y + py * e - y * 9, a, 18, .72, .8, sila(w, 18, 24), w, function() for k = 2, 16, 4 do sypnij(X + px * e + x * (k - 9), Y + py * e + y * (k - 9), .5, 3, BRU, 5) end if i == 0 then G.dzwiek("szmata", 1, .8) G.wstrzas(2.5) end end) end
		end
		if w.t > 3.1 then wolny(w, .5) end
	end
	-- życie 6, GRAVITY CHECK: strąca wazony; skorupy lecą na sześć stron
	function S.i5wazony(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum, q.nr_, q.od_ = true, 0, floor(los(0, 8.99)) end
		if q.nr_ < 6 and w.t > .35 + q.nr_ * .42 then
			q.nr_ += 1 local a, b = piecz(q.od_ + q.nr_ * 2) local X, Y = G.za(w, .3 + (q.nr_ % 3) * .25) X, Y = Na.przytnij(w, X, Y, 16.5) G.dzwiek("g_kroki", .7, 1.3)
			table.insert(poc, { typ = "i5wazon", x = w.dx + a, y = w.dy + b, z = 3, X0 = w.dx + a, Y0 = w.dy + b, X = X, Y = Y, t = 0, dl = .95, fr = function(p) return floor(p.t * 12) % 8 end })
			Be.strefa(X, Y, 1.9, .95, sila(w, 20, 26), w, function(p, r) G.dzwiek("rozbicie", .9, los(.8, 1.1)) sypnij(p, r, 1.4, 16, CER, 8) G.wstrzas(2) local a0 = los(0, 1) for i = 0, 5 do local k = a0 + i * pi / 3 table.insert(poc, { typ = "i5skor", x = p + cos(k), y = r + sin(k), z = .5, vx = cos(k) * 8, vy = sin(k) * 8, t = 0, dl = .75, dmg = sila(w, 11, 15), kto = w, r = .6 }) end end)
		end
		if w.t > 3.6 then wolny(w, .5) end
	end
	-- życie 5, CUCUMBER!: ktoś podłożył ogórek; ze strachu skacze pod sam sufit, a po lądowaniu idą trzy fale
	function S.i5ogorek(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.nr_, q.lad = true, 0, nil q.ox, q.oy = w.x, w.y local x, y = G.kier(w.rot) table.insert(poc, { typ = "i5ogor", x = w.x - x * 2.4, y = w.y - y * 2.4, z = 0, t = 0, dl = 3.6, stoi = true, kto = w }) G.dzwiek("g_pop", .8, 1.3) q.lx, q.ly = Na.przytnij(w, w.x + dx, w.y + dy, 14) end
		if w.t < .6 then return end
		if q.nr_ == 0 then q.nr_ = 1 G.dzwiek("g_kruk", 1, 1.7) G.dzwiek("zryw", 1, 1.2) q.lx, q.ly = Na.przytnij(w, w.x + dx, w.y + dy, 14) Be.strefa(q.lx, q.ly, 3.1, 1.05, sila(w, 24, 30), w, nil) end
		local e = min(1, (w.t - .6) / 1.05) if e < 1 then w.x, w.y, w.z = q.ox + (q.lx - q.ox) * e, q.oy + (q.ly - q.oy) * e, 30 * e * (1 - e) return end
		w.z = 0
		if q.nr_ < 4 and w.t > 1.65 + (q.nr_ - 1) * .42 then q.nr_ += 1 Be.fala(w.x, w.y, 1.4, 15, 8.6 + q.nr_, sila(w, 17, 22), w, { kolor = cZL }) huk(w.x, w.y, 3.4 - q.nr_ * .4, BRU, 1) end
		if w.t > 3.7 then oglusz(w, 1) end
	end
	-- życie 4, YARN: kłębki przelatują między pieczęciami i zostawiają naciągnięte nitki
	function S.i5welna(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 400 * dt)
		if not w.bum then w.bum, q.nr_ = true, 0 end
		if q.nr_ < 3 and w.t > .3 + q.nr_ * 1.05 then
			q.nr_ += 1 local od = floor(los(0, 8.99)) local ks = ({ 4, 3, 4 })[q.nr_] G.dzwiek("wezel", .9, 1 + q.nr_ * .15)
			for i = 0, 3 do
				local a, b = piecz(od + i * 2 + (i > 1 and 1 or 0)) local c, e = piecz(od + i * 2 + (i > 1 and 1 or 0) + ks) local x, y = c - a, e - b local dl = sqrt(x * x + y * y) x, y = x / dl, y / dl
				Be.pas(w.dx + a, w.dy + b, G.kat(x, y), dl, .75, .85, sila(w, 19, 25), w, function() if i == 0 then G.dzwiek("wezel", 1, .7) G.wstrzas(2.5) end for k = 1, 5 do sypnij(w.dx + a + x * dl * k / 6, w.dy + b + y * dl * k / 6, .4, 2, { WE, WEJ }, 5) end end, { kolor = cWE })
				table.insert(poc, { typ = "i5kleb", x = w.dx + a, y = w.dy + b, z = .3, t = -.6, dl = .5, stoi = true, kto = w, fr = function(p) local u = math.clamp(p.t / .5, 0, 1) p.x, p.y = w.dx + a + x * dl * u, w.dy + b + y * dl * u return floor(u * 12) end })
			end
		end
		if w.t > 4 then wolny(w, .5) end
	end
	-- życie 3, THE LOAF: zwija się w bochenek i mruczy; mruczenie idzie na zmianę w środek i w pierścień
	function S.i5bochen(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.nr_ = true, 0 G.dzwiek("g_brzuch", .8, 1.6) end
		if q.nr_ < 5 and w.t > .5 + q.nr_ * .72 then
			q.nr_ += 1 G.dzwiek("g_brzuch", .7, 1.3 + q.nr_ * .1) local bum = function() G.wstrzas(3) G.dzwiek("g_borsuk", .5, 1.8) for i = 0, 7 do local r = q.nr_ % 2 == 1 and 3 or 8 sypnij(w.x + cos(i * .785) * r, w.y + sin(i * .785) * r, .8, 2, { ZL, PAP }, 5) end end
			if q.nr_ % 2 == 1 then Be.strefa(w.x, w.y, 5.4, .72, sila(w, 20, 26), w, bum, cZL) else Be.stozek(w.x, w.y, 0, 180, 12.5, .72, sila(w, 20, 26), w, bum, { od = 5, kolor = cZL }) end
		end
		if w.t > 4.7 then wolny(w, .5) end
	end
	-- życie 2, TAIL CHASE: goni własny ogon, kręci się coraz szybciej i sypie pazurami, aż mu się zakręci w głowie
	function S.i5wir(w, dt, dx, dy, d, q)
		if not w.bum then w.bum, q.tik, q.a = true, .3, los(0, 2 * pi) G.dzwiek("g_wiatr", 1, 1.4) end
		if w.t < 3.4 then
			local a, b = Na.przytnij(w, w.x + dx, w.y + dy, 16) N.gonKota(w, a - w.x, b - w.y, 5 + w.t * .9, dt) w.stan = "i5wir" q.tik -= dt q.a += dt * 5
			if q.tik < 0 then q.tik = .2 for i = 0, 1 do local k = q.a + i * pi table.insert(poc, { typ = "i5paz", x = w.x + cos(k), y = w.y + sin(k), z = .6, vx = cos(k) * 9, vy = sin(k) * 9, t = 0, dl = 1.6, dmg = sila(w, 13, 17), kto = w, r = .7, fr = function() return floor((math.deg(k) + 90) / 45 + .5) % 8 end }) end G.dzwiek("zryw", .35, 1.6) end
			if d < 1.7 and w.t > (q.zd or 0) then q.zd = w.t + .9 G.boli(sila(w, 17, 22), dx / max(d, .1), dy / max(d, .1), 9, w) end
		else q.zd = nil oglusz(w, 2.2) end
	end
	-- ostatnie życie, ALL NINE: kociak robi wielkie oczy, a duchy ośmiu poprzednich żyć przelatują przez arenę po kolei, jak wskazówka zegara
	function S.i5dziewiec(w, dt, dx, dy, d, q)
		w.kx, w.ky, w.rot = 0, 0, 45
		if not w.bum then w.bum, q.nr_, q.od_, q.str = true, 0, floor(los(0, 8.99)), los(0, 1) < .5 and 1 or -1 G.dzwiek("g_dzwon", 1, .7) Na.baner("ALL NINE!", "his other lives are coming to help", DU) end
		if q.nr_ < 9 and w.t > .7 + q.nr_ * .42 then
			q.nr_ += 1 local i = q.od_ + q.nr_ * q.str local a, b = piecz(i) local x, y = -a / ZR, -b / ZR local ox, oy = w.dx + a, w.dy + b G.dzwiek("g_upior", .5, 1.2 + q.nr_ * .06)
			Be.pas(ox, oy, G.kat(x, y), 27, 1, .85, sila(w, 19, 25), w, nil, { kolor = cDU }) table.insert(poc, { typ = "i5duchl", x = ox, y = oy, z = .2, t = -.55, dl = .7, stoi = true, kto = w, fr = function(p) local u = math.clamp(p.t / .7, 0, 1) p.x, p.y = ox + x * 27 * u, oy + y * 27 * u return (i % 8) * 4 + floor(u * 8) % 4 end })
		end
		if w.t > 5.8 then oglusz(w, 1.8) end
	end

	-- śmierć jednego życia: pada na grzbiet, duch leci na swoją pieczęć, a z dymu wstaje mniejszy kot
	function S.i5ginie(w, dt, dx, dy, d, q)
		w.kx, w.ky, w.z, w.pod = 0, 0, 0, true
		if not w.bum then
			w.bum, q.lot = true, nil Na.sprzataj(Be, w) q.bok = 0 G.dzwiek("g_piskK", 1, 1 + (9 - q.zyc) * .08) G.dzwiek("g_dzwon", .9, 1.2) G.wstrzas(5) sypnij(w.x, w.y, 2, 24, FUT, 8)
			Na.baner(`{q.zyc - 1} {q.zyc == 2 and "LIFE" or "LIVES"} LEFT`, POWOD[q.zyc], ZL)
		end
		if not q.lot and w.t > .55 then local a, b = piecz(9 - q.zyc + 1) q.lot = { x = w.x, y = w.y, X = w.dx + a, Y = w.dy + b, z = q.zyc, t = G.czas() } G.dzwiek("g_upior", .6, 1.6) end
		if w.t > 1.15 then q.zyc -= 1 w.fazaB = q.zyc > 6 and 1 or q.zyc > 3 and 2 or 3 w.r = 1.9 * skala(q) sypnij(w.x, w.y, 1.6, 22, DUS, 7) G.dzwiek("g_pop", 1, 1.6 - q.zyc * .08) stan(w, "i5wstaje") end
	end
	function S.i5wstaje(w, dt, dx, dy, d, q) w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 700 * dt) if w.t > .5 then q.nr, q.ile = 1, 0 wolny(w, .15) end end

	function RU.i5nine(w, dt, dx, dy, d, gon)
		local q = U.mozg(w)
		if not q.zyc then q.zyc, q.bok, w.r = 9, 0, 1.9 w.fazaB = 1 end
		if q.zyc > 1 and w.stan ~= "i5ginie" and w.stan ~= "i5wstaje" and w.hp > 0 and w.hp <= w.mhp * (q.zyc - 1) / 9 then
			w.hp = max(w.hp, w.mhp * (q.zyc - 1.6) / 9) stan(w, "i5ginie") -- jeden cios nie zabierze dwóch żyć naraz
		end
		return U.mysl(w, dt, dx, dy, d, gon)
	end
end

-- ---------- duchy na pieczęciach ----------
function B.POC.i5duchl(f) return M.duch(9 - floor(f / 4) % 8, f % 4) end
function B.duszki(dodaj, duszek, czas)
	local w = Na.szukaj(G_, "i5nine") if not w or w.hp <= 0 then return end
	local q = mozg(w) if not q.zyc then return end
	for z = 9, q.zyc + (w.stan == "i5ginie" and q.lot and q.lot.z == q.zyc and 0 or 1), -1 do
		local a, b = piecz(10 - z) local X, Y, h = w.dx + a, w.dy + b, .2 local l = q.lot
		if l and l.z == z then local e = Na.gl((G_.czas() - l.t) / 1.1) X, Y, h = l.x + (l.X - l.x) * e, l.y + (l.Y - l.y) * e, .2 + sin(e * pi) * 4 end
		local f = floor(czas * 3 + z) % 4 if not (w.stan == "i5dziewiec" and w.t > .7) then dodaj(duszek(`i5du{z}{f}`, M.duch, z, f), { x = X, y = Y }, h) end
	end
end

-- ---------- scenki ----------
-- Dzwon bije, wielki kot ziewa, siada i rozkłada ogony: jeden, dwa, trzy... dziewięć.
B.SCENKI.i5nine = { dl = 5, im = 3.3, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.pod, w.z, w.rot = 1, nil, nil, 0, 45
	if t < 1.3 then local e = t / 1.3 w.x, w.y, w.stan, w.t, w.faza = w.dx - 7 * (1 - e), w.dy + 7 * (1 - e), "idzie", t, t * 9 if N.raz("kr" .. floor(t / .22)) then G.dzwiek("g_kroki", .7, .6) G.wstrzas(1.2) end
	elseif t < 3.2 then local n = min(9, floor((t - 1.3) / .2)) w.x, w.y, w.stan, w.t = w.dx, w.dy, "i5siada", t B.ogonow = n if n > 0 and N.raz("og" .. n) then G.dzwiek("g_dzwon", .5, .7 + n * .1) N.pyl(w.x - 1, w.y + 1, 1.4, 4, { ZL, PAP }, 6, 4) end
	else N.ryk(w, "ryk", .8) B.ogonow = nil if N.raz("ra") then G.dzwiek("g_lew", 1.2, .7) N.pyl(w.x, w.y, 4, 40, FUT, 10, 2) end end
end }
-- Ostatni kociak macha białą chusteczką. Duchy ustawiają się w rządku, dostaje aureolkę i odlatuje z nimi, pyk, pyk, pyk.
B.SMIERC = { i5nine = { dl = 5.2, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.pod, w.rot = nil, 45 w.x, w.y = w.sx, w.sy
	if N.raz("st") then w.wol = { zyc = 1, bok = 0 } end
	if t < 1.2 then w.z, w.stan, w.t = 0, "oglusz", t if N.raz("pi") then G.dzwiek("g_piskK", 1, 1.4) end
	elseif t < 2.2 then w.z, w.stan, w.t = 0, "i5dziewiec", 0 if N.raz("du") then G.dzwiek("g_dzwon", 1, 1) N.pyl(w.x, w.y, 2, 24, DUS, 7, 1) end
	else
		w.stan, w.t, w.z = "i5niema", t, 0
		if N.raz("lo") then G.dzwiek("wiwat", 1, 1) G.dzwiek("g_upior", .6, 1.8)
			for i = 0, 8 do table.insert(G.poc(), { wy = true, typ = "i5duchl", x = w.sx, y = w.sy, z = 0, t = -i * .05, dl = 1.2, stoi = true, fr = function(p) local u = max(0, p.t) * 2.8 local a = i * 2 * pi / 9 + u * 1.2 local r = 2.4 + sin(min(1, u / 3) * pi) * 1.6 p.x, p.y, p.z = w.sx + cos(a) * r, w.sy + sin(a) * r, u * u * 2.2 return (i % 8) * 4 + floor(u * 6) % 4 end }) end end
		for i = 1, 9 do if t > 3.2 + i * .16 and N.raz("pk" .. i) then G.dzwiek("g_pop", .7, .9 + i * .1) N.pyl(w.sx + cos(i * 2.4) * 2.4, w.sy + sin(i * 2.4) * 2.4, 1, 7, DUS, 6, 8) end end
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = mozg(w)
	if st == "idzie" then return "idzie", floor(w.faza) % 8 elseif st == "i5lapsko" then return q.cios and t > .95 and "bije" or "zamach", q.cios and t > 1.04 and 1 or 0, q.bok or 0
	elseif st == "i5ogony" or st == "ryczy" then return "ryczy", floor(czas * 8) % 2 elseif st == "i5klaki" then return "kaszle", floor(t * 4) % 2 elseif st == "i5pazury" then return "bije", floor(t * 2.4) % 2, floor(t * 1.2) % 2 == 0 and 1 or -1
	elseif st == "i5wazony" then return "bije", floor(t * 4.6) % 2, 1 elseif st == "i5ogorek" then return t < .45 and "siad" or w.z > .1 and "skok" or t < .7 and "skok" or "ryczy", floor(czas * 9) % 2 elseif st == "i5welna" then return "wir", floor(czas * 8) % 4
	elseif st == "i5bochen" then return "bochen", floor(czas * 7) % 2 elseif st == "i5wir" then return "wir", floor(czas * (8 + t * 3)) % 4 elseif st == "i5dziewiec" then return "oczy", floor(czas * 3) % 4 elseif st == "i5ginie" then return "lezy", 0
	elseif st == "i5wstaje" then return "ryczy", floor(czas * 9) % 2 elseif st == "oglusz" then return "oglusz", floor(czas * 5) % 4 elseif st == "i5siada" then return "siad", 0 end
	return "stoi", floor(czas * 3) % 2
end
local OSIEM = { zamach = true, bije = true, siad = true, kaszle = true, skok = true, bochen = true, wir = true, oglusz = true, ryczy = true }
local LICZ = { stoi = 2, idzie = 8, zamach = 1, bije = 2, ryczy = 2, oglusz = 4 }
local nast = {} -- klatki następnego życia: liczą się po trochu, kiedy poprzednie leży
function M.nic() local o = R.model(0, 1) o:m(0, 0, 0, .2, .2, .2, PAP) return R.duszek(o, { prog = .9 }) end
function M.siada(n) return M.nine(45, max(1, n), "siad", 0, 0) end
function B.rysuj(w, duszek, czas, r)
	local q = mozg(w) local z = q.zyc or 9
	if w.stan == "i5niema" then return duszek("i5nic_", M.nic) end
	if w.stan == "i5siada" then return duszek(`i5nisi{B.ogonow or 9}`, B.rosnie, B.ogonow or 9) end
	if w.stan == "i5ginie" and z > 1 then
		if q.licz ~= z then q.licz = z table.clear(nast) for k = 0, 15 do for an, n in LICZ do if not OSIEM[an] or k % 2 == 0 then for f = 0, n - 1 do for _, b in (an == "zamach" or an == "bije") and { -1, 1 } or { 0 } do table.insert(nast, { an, k, f, b }) end end end end end end
		for _ = 1, 3 do local c = table.remove(nast) if c then duszek(`i5ni{z - 1}{c[1]}{c[2]}/{c[3]}/{c[4]}`, M.nine, c[2] * 22.5, z - 1, c[1], c[3], c[4]) end end
	end
	local an, f, b = B.poza(w, czas) b = b or 0 if an == "lezy" or an == "oczy" then r = 2 elseif OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i5ni{z}{an}{r}/{f}/{b}`, M.nine, r * 22.5, z, an, f, b)
end
-- w scence siedzi wielki kot, a ogonów przybywa
function B.rosnie(n) return M.rosnie(n) end
function B.zadania(d)
	for z = 9, 8, -1 do for r = 0, 15 do for an, n in LICZ do if not OSIEM[an] or r % 2 == 0 then for f = 0, n - 1 do for _, b in (an == "zamach" or an == "bije") and { -1, 1 } or { 0 } do d(`i5ni{z}{an}{r}/{f}/{b}`, M.nine, r * 22.5, z, an, f, b) end end end end end end
	for n = 0, 9 do d(`i5nisi{n}`, B.rosnie, n) end
	for z = 9, 2, -1 do for f = 0, 3 do d(`i5du{z}{f}`, M.duch, z, f) end d(`i5ni{z}lezy2/0/0`, M.nine, 45, z, "lezy", 0, 0) end
end
function B.podloga(ekran) Na.napisy(ekran) end
return B
