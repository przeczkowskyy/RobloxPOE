--!native
--!optimize 2
-- BIG BERTHA: boss poziomu SIEGE PASS. Chodząca katapulta z załogą szczurów. Wygląd jest w Sre4p1m.luau.
-- Zwykły atak: łyżka wali w ziemię przed nią i podrzuca grudę. Pomysł: DOSTAWA AMUNICJI. Szczury wciągają na łyżkę to, co widać, i po tym wiadomo, co nadlatuje: krowa się ślizga, z ula leci rój, beczka toczy się i leje smołę, głaz robi krater.
-- Kto przyłoży jej porządnie podczas ładowania, temu załoga wypada, a ładunek ląduje jej na głowie.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local H = require(script.Parent.Sre4n)
local M = require(script.Parent.Sre4p1m)
local B = { POC = M.POC, SCENKI = {}, SMIERC = {}, RU = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZL = PAL.papier, PAL.s4zlo
local g = Random.new()
local ZIE, KAM, DRZ, ISK, MIOD = { PAL.s4zie, PAL.s4ziec, PAL.s4ziej }, { PAL.s4ska, PAL.s4skaj, PAL.s4skac }, { PAL.srdre, PAL.srdrej, PAL.srdrec }, { PAL.s4law, PAL.s4lawj, PAP }, { PAL.s4zlo, PAL.srslo, PAL.srsloc }

B.T = {
	s4berta = { n = "BIG BERTHA", boss = true, hp = 202000, bije = 2.35, exp = 500, zl = { 720, 960 }, r = 2.2, wys = 5.6, pas = 8.2, prog = 40, hoj = 6, od = 36, go = 60, re = 0, glos = { "g_drzewo", 1, .6 }, odr = 0, panc = 36, zyw = 8, dud = true, kol = { PAL.srdre, PAL.srdrej, PAL.srher, PAP } },
	s4zaloga = { n = "FLYING CREW", hp = 62, exp = 8, zl = { 2, 5 }, r = .6, wys = 2, pas = 3, prog = 6, hoj = 0, od = 60, go = 90, re = 0, glos = { "g_szczur", .7, 1.6 }, odr = 1, kol = { PAL.szczur, PAL.srzie, PAP } },
}
B.STANY = { "s4lyzka", "s4dost", "s4strzela", "s4zasieg", "s4ratap", "s4czeka", "s4wielki", "s4tupie", "s4przest", "s4wali" }
local NAZ = { "krowa", "ul", "beczka", "glaz" }
M.WYG.s4berta.st = {
	s4lyzka = function(w) local t = w.t % 1.75 return "lyzka", t < .32 and 0 or t < .82 and 1 or t < 1.22 and 2 or 3 end,
	s4dost = function(w, czas) return "ladunek", (w.am or 1) % 6 * 2 + floor(czas * 6) % 2 end,
	s4strzela = { "strzal", 3, .13 }, s4zasieg = function(w) if w.t < .35 then return "krzyk", 0 end return "strzal", min(2, floor((w.t - .35) % .6 / .13)) end,
	s4ratap = function(w, czas) if w.t < 1.05 then return "ladunek", 10 + floor(czas * 6) % 2 end return "strzal", min(2, floor((w.t - 1.05) / .13)) end,
	s4czeka = function(w, czas) local e = w.tup and w.t - w.tup if e and e < .9 then return "tupie", e < .6 and 0 or 1 end return "oglusz", 2 end,
	s4wielki = function(w, czas) if w.t < 2.3 then return "ladunek", floor(czas * 8) % 2 end return "strzal", min(2, floor((w.t - 2.3) / .13)) end,
	s4tupie = function(w) return "tupie", w.t < .62 and 0 or 1 end, s4przest = { "krzyk", 4, tempo = 9 }, ryczy = { "krzyk", 4, tempo = 9 }, oglusz = { "oglusz", 4, tempo = 5 },
}

function B.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, los, sypnij = N.obrot, N.gonKota, N.los, N.sypnij
	local cHE, cZL, cPA, cSM, cLA = O.c(PAL.srherj), O.c(ZL), O.c(PAP), O.c(PAL.s4sad), O.c(PAL.s4law)
	local S, Bo = {}, nil
	local function kulka(p) return floor(p.t * 12) % 8 end
	local function flaga(w, X, Y, dl) local p = { typ = "s4cel", x = X, y = Y, z = 0, t = 0, dl = dl, stoi = true, kto = w, fr = function(q) return q.t < .5 and 4 + floor(q.t * 8) % 2 or floor(q.t * 8) % 4 end } table.insert(poc, p) G.dzwiek("wbita", .7, 1.3) return p end
	local function lec(w, typ, X, Y, dl, po, fr) local x, y = G.kier(w.rot) table.insert(poc, { typ = typ, x = w.x + x * 2, y = w.y + y * 2, z = 6, X0 = w.x + x * 2, Y0 = w.y + y * 2, X = X, Y = Y, t = 0, dl = dl, kto = w, fr = fr or kulka, po = po }) end
	local function rusz(typ, x, y, a, v, o) local p = { typ = typ, x = x, y = y, z = 0, vx = cos(a) * v, vy = sin(a) * v, t = 0, kto = o.kto } for k, q in o do p[k] = q end table.insert(poc, p) return p end

	-- co robi ładunek po upadku
	local PAD = {
		-- krowa: ląduje na brzuchu i sunie dalej w tę samą stronę, wirując
		krowa = function(w, X, Y, a)
			G.dzwiek("uderzenie", 1, .8) G.dzwiek("g_byk", 1, 1.35) G.wstrzas(5) sypnij(X, Y, 1.6, 16, ZIE, 7)
			rusz("s4krowa", X, Y, a, 17, { kto = w, dl = .85, r = 1.5, przez = true, dmg = Bo.sila(w, 24, 29), ef = "podrzut", fr = function(p) return 4 + floor(p.t * 16) % 4 end,
				po = function(x, y) rusz("s4krowa", x, y, a, 1.6, { kto = w, dl = 3.4, r = .01, dmg = 0, przez = true, fr = function(p) return p.t < 1 and 8 + floor(p.t * 3) % 2 or 10 + floor(p.t * 5) % 2 end }) G.dzwiek("g_byk", .5, 1.7) end })
		end,
		-- ul: pęka, pszczoły gonią, a na ziemi zostaje miód
		ul = function(w, X, Y, a, fa)
			G.dzwiek("rozpad", .9, 1.2) G.dzwiek("g_ul", 1, 1.2) G.wstrzas(3) sypnij(X, Y, 1.4, 16, MIOD, 7) Be.kaluza(X, Y, 1.9, 3.2, { dmg = 0, ef = "lep", kolor = cZL })
			for i = 1, 4 + fa do local b = i / (4 + fa) * 2 * pi rusz("s4pszcz", X + cos(b) * 1.2, Y + sin(b) * 1.2, b, 6.1 + i % 3 * .5, { kto = w, z = 1, dl = 3.6 + i * .2, goni = 118, r = .7, przez = true, dmg = Bo.sila(w, 9, 12), fr = function(p) return (p.vx - p.vy > 0 and 0 or 2) + floor(p.t * 14 + i) % 2 end }) end
		end,
		-- beczka: toczy się za kotkiem i leje smołę; na końcu się rozbija
		beczka = function(w, X, Y, a, fa)
			G.dzwiek("drewno", 1, .7) G.dzwiek("g_turla", 1, 1) G.wstrzas(3)
			local pali = fa == 3 and 1 or 0 local b = math.atan2(kot.y + G.zy(w, .4) - Y, kot.x + G.zx(w, .4) - X)
			Be.pas(X, Y, math.deg(b) + 90, 9, 1.1, .4, 0, w, nil, { kolor = cSM }) -- znak, w którą stronę ruszy
			table.insert(Bo.mozg(w).becz, rusz("s4bec" .. pali .. "_0", X, Y, b, .4, { kto = w, dl = 2.6, r = 1.25, goni = 34, dmg = Bo.sila(w, 24, 29), pali = pali, smo = 0, a0 = b, fr = kulka, po = function(x, y) G.dzwiek("rozpad", 1, .9) G.wstrzas(4) sypnij(x, y, 1.6, 18, DRZ, 8) Be.strefa(x, y, 2.5, .4, Bo.sila(w, 20, 25), w, function(p, r) sypnij(p, r, 2, 12, pali == 1 and ISK or { PAL.s4sad }, 7) end, pali == 1 and cLA or cSM, pali == 1 and "ogien" or "lep") end }))
		end,
		-- głaz: krater i pierścień
		glaz = function(w, X, Y, a, fa)
			G.dzwiek("wielkie", 1.1, .8) G.dzwiek("g_kamien", 1, .6) G.wstrzas(10) sypnij(X, Y, 3, 34, KAM, 10) G.krag(X, Y, 5, .5)
			table.insert(poc, { typ = "s4krater", x = X, y = Y, z = 0, t = 0, dl = 5, stoi = true, kto = w, fr = function() return 0 end })
			Be.fala(X, Y, 3.6, fa == 1 and 7.5 or 10, 8.4, Bo.sila(w, 20, 25), w, { kolor = cPA })
		end,
	}

	-- 1. zwykły atak: łyżką w ziemię, a przy podnoszeniu gruda leci w kotka
	function S.s4lyzka(w, dt, dx, dy, d, q, fa)
		local n = fa == 1 and 1 or 2 local i = floor(w.t / 1.75) local t = w.t - i * 1.75
		if i >= n then Bo.wolny(w) return end
		if t < .34 then obrot(w, G.cel(w, dx, dy), 420 * dt)
		elseif Bo.raz(w, "a" .. i) then local x, y = G.kier(w.rot) Be.strefa(w.x + x * 5.2, w.y + y * 5.2, 3, .5, Bo.sila(w, 27, 33), w, function(X, Y) G.wstrzas(7) G.dzwiek("uderzenie", 1.1, .6) G.dzwiek("drewno", 1, .6) sypnij(X, Y, 2.2, 20, ZIE, 8) end) G.dzwiek("g_drzewo", .7, .8) end
		if t > 1.24 and Bo.raz(w, "g" .. i) then
			local X, Y = Bo.wArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 18) G.dzwiek("rzut", .9, .8)
			for k = 0, fa == 3 and 2 or 0 do local a, r = k * 2.4 + los(0, 6), k == 0 and 0 or 3.4 local tx, ty = X + cos(a) * r, Y + sin(a) * r Be.strefa(tx, ty, 1.6, .62 + k * .12, Bo.sila(w, 15, 19), w, function(p, s) sypnij(p, s, 1, 8, ZIE, 5) G.dzwiek("g_kamien", .5, 1.4) end) lec(w, "s4gruz", tx, ty, .62 + k * .12, nil, function(p) return floor(p.t * 10) % 2 * 4 end) end
		end
	end
	-- 2. dostawa: ładują, wbijają chorągiewkę tam, gdzie poleci, i strzał
	local KOLEJ = { { 1, 3, 4, 2 }, { 2, 1, 3, 4 }, { 4, 3, 1, 2 } }
	local NAPIS = { "COW!", "BEES!", "BARREL!", "BOULDER!" }
	local function laduj(w, q, fa) q.ai = (q.ai or 0) + 1 w.am = KOLEJ[fa][(q.ai - 1) % 4 + 1] w.t, w.bum = 0, nil q.hp0 = w.hp G.dzwiek("g_zebatka", .8, 1) G.dzwiek("g_szczur", .7, 1.4) H.napis(NAPIS[w.am], w.am == 1 and PAP or w.am == 2 and ZL or w.am == 3 and PAL.srdrej or PAL.s4skaj) end
	function S.s4dost(w, dt, dx, dy, d, q, fa)
		if not q.d.ile then q.d.ile = 0 laduj(w, q, fa) end
		local L = ({ 1.2, 1.05, .95 })[fa]
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		-- porządny łomot przy ładowaniu: załoga leci na wszystkie strony, a ładunek spada jej na głowę
		if q.hp0 - w.hp > w.mhp * .042 and G.czas() > (q.wol or 0) then
			q.wol = G.czas() + 11 w.hp = max(1, w.hp - w.mhp * .015) w.bl = .15 G.dzwiek("puszka", 1.2, .7) G.dzwiek("g_szczur", 1, 1.7) G.wstrzas(7) sypnij(w.x, w.y, 2, 22, DRZ, 9) H.napis("CREW OVERBOARD!", ZL)
			for i = 0, 2 do local a = i * 2.1 + .6 table.insert(poc, { typ = "s4szczP", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * 6, Y = w.y + sin(a) * 6, t = 0, dl = .8, kto = w, fr = function(p) return floor(p.t * 10) % 2 end }) end
			if q.d.fl then q.d.fl.t = 99 end Bo.okno(w, 3.4) return
		end
		if w.t > .3 and not w.bum then
			w.bum = true local X, Y
			if w.am == 3 then local x, y = G.kier(w.rot) X, Y = w.x + x * 5, w.y + y * 5 else X, Y = Bo.wArenie(w, kot.x + G.zx(w, .7), kot.y + G.zy(w, .7), 17) end
			q.d.X, q.d.Y = X, Y local dl = L - .3 + .72 local a = math.atan2(Y - w.y, X - w.x) q.d.a = a
			q.d.fl = flaga(w, X, Y, dl) if w.am == 1 then Be.pas(X, Y, math.deg(a) + 90, 14.4, 1.35, dl, 0, w, nil, { od = 1 }) end
			Be.strefa(X, Y, ({ 2.3, 2.2, 2, 4.1 })[w.am], dl, Bo.sila(w, w.am == 4 and 36 or 24, w.am == 4 and 43 or 29), w)
		end
		if w.t > L then
			local am, X, Y, a = w.am, q.d.X, q.d.Y, q.d.a G.dzwiek("strzal", .9, .5) G.dzwiek("rzut", 1.2, .6) G.wstrzas(4) sypnij(w.x, w.y, 1.4, 8, DRZ, 6)
			lec(w, ({ "s4krowa", "s4ulP", "s4bec" .. (fa == 3 and 1 or 0) .. "_2", "s4glazP" })[am], X, Y, .72, function(x, y) PAD[NAZ[am]](w, x, y, a, fa) end, function(p) return am == 1 and floor(p.t * 11) % 4 or am == 3 and 0 or floor(p.t * 12) % 8 end)
			w.stan, w.t = "s4strzela", 0
		end
	end
	function S.s4strzela(w, dt, dx, dy, d, q, fa)
		if w.t > ({ .85, .7, .6 })[fa] then q.d.ile = (q.d.ile or 0) + 1 if q.d.ile >= (fa == 1 and 2 or 3) then Bo.wolny(w, .5) else w.stan = "s4dost" laduj(w, q, fa) end end
	end
	-- 3. wstrzeliwanie: gruz spada pierścieniami coraz dalej, a potem z powrotem; trzeba przejść tam, gdzie już spadł
	local PIER = { { 0, 4.4 }, { 4.4, 8.4 }, { 8.4, 12.4 }, { 12.4, 16.6 } }
	function S.s4zasieg(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "n") and (q.zn or 0) < 2 then q.zn = (q.zn or 0) + 1 H.napis("STEP WHERE IT ALREADY HIT", ZL) end
		local LI = fa == 1 and { 1, 2, 3, 4 } or fa == 2 and { 1, 2, 3, 4, 3, 2, 1 } or { 4, 3, 2, 1, 2, 3, 4, 3, 1 } local co = fa == 3 and .56 or .6
		for i, k in LI do if Bo.raz(w, "r" .. i, .35 + (i - 1) * co) then
			local p = PIER[k] G.dzwiek("rzut", .8, .7) sypnij(w.x, w.y, 1.4, 5, DRZ, 5)
			Be.stozek(w.x, w.y, 0, 180, k == 4 and 44 or p[2], .85, Bo.sila(w, 24, 30), w, function(X, Y) G.wstrzas(4) G.dzwiek("g_kamien", .9, .9 + k * .08) for j = 0, 9 + k * 2 do local a = j / (10 + k * 2) * 2 * pi local r = (p[1] + p[2]) / 2 + los(-1, 1) sypnij(X + cos(a) * r, Y + sin(a) * r, .5, 2, KAM, 6) end end, { od = p[1] })
			for j = 0, 5 + k * 2 do local a = j / (6 + k * 2) * 2 * pi + k local r = (p[1] + p[2]) / 2 + (j % 2 - .5) * 1.6 lec(w, "s4gruz", w.x + cos(a) * r, w.y + sin(a) * r, .85, nil, function(z_) return (j % 4 + floor(z_.t * 9) % 2 * 4) % 8 end) end
		end end
		if w.t > .35 + #LI * co + .7 then Bo.wolny(w, .5) end
	end
	-- 4. od 66%: strzela własną załogą. Szczury lądują przy kotku i biegną z powrotem; kto wyłapie wszystkie, zostawi ją bez obsługi
	function S.s4ratap(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 240 * dt)
		if Bo.raz(w, "a") then G.dzwiek("g_szczur", 1, 1.1) G.dzwiek("werbel", .7, 1.2) H.napis("CATCH THE CREW!", ZL) end
		if w.t > 1.05 and Bo.raz(w, "s") then
			G.dzwiek("strzal", 1, .6) G.dzwiek("g_piskK", 1, 1.5) G.wstrzas(5) q.wr, q.ub = 0, 0 local n = fa == 3 and 4 or 3 q.lec = n local a0 = los(0, 6.28)
			for i = 1, n do
				local a = a0 + i / n * 2 * pi local X, Y = Bo.wArenie(w, kot.x + cos(a) * 3.6, kot.y + sin(a) * 3.6, 16) local dl = 1 + i * .12
				Be.strefa(X, Y, 1.7, dl, Bo.sila(w, 18, 23), w, function(x, y) q.lec = max(0, (q.lec or 0) - 1) local v = Bo.postaw(w, "s4zaloga", x, y) if v then v.t = 0 v.licz = true end sypnij(x, y, .8, 8, ZIE, 5) G.dzwiek("g_szczur", .7, 1.6) end)
				lec(w, "s4szczP", X, Y, dl, nil, function(p) return p.t < dl * .6 and floor(p.t * 12) % 2 or 2 + floor(p.t * 6) % 2 end)
			end
		end
		if w.t > 1.7 then Bo.stan(w, "s4czeka") end
	end
	function S.s4czeka(w, dt, dx, dy, d, q, fa)
		-- bez załogi tylko się wierci i tupie, gdy ktoś podejdzie
		if d < 4.6 and w.t - (w.tup or -9) > 2.1 then w.tup = w.t Be.strefa(w.x, w.y, 4.4, .62, Bo.sila(w, 24, 29), w, function(x, y) G.wstrzas(6) G.dzwiek("uderzenie", 1, .6) sypnij(x, y, 3, 18, ZIE, 7) end) end
		local zyje = #Bo.sludzy(w, "s4zaloga")
		if zyje == 0 and (q.lec or 0) == 0 and w.t > .6 then
			w.tup = nil if (q.wr or 0) == 0 then H.napis("NO CREW LEFT!", ZL) G.dzwiek("wiwat", .8, 1.1) Bo.okno(w, 4) else Bo.wolny(w, .4) end return
		end
		if w.t > 11 then w.tup = nil for _, v in Bo.sludzy(w) do Bo.usun(v) end Bo.wolny(w, .3) end
	end
	B.RU.s4zaloga = function(v, dt, dx, dy, d, gon)
		v.t += dt local p = v.pan
		if not p or p.hp <= 0 or p.stan ~= "s4czeka" and p.stan ~= "s4ratap" then v.hp, v.umar, v.t = 0, true, 0 return end
		if v.stan == "s4wali" then
			if not v.bum then v.bum = true Be.stozek(v.x, v.y, v.rot, 60, 2.2, .26, N.sila(v, 10, 13), v) end
			if v.t > .5 then v.stan, v.t, v.odp = "stoi", 0, 1.6 end return
		end
		v.odp = max(0, (v.odp or 1.1) - dt) v.wiek = (v.wiek or 0) + dt
		if v.wiek < 1 then obrot(v, G.kat(dx, dy), 500 * dt) v.stan = "stoi" return end
		if d < 1.7 and v.odp <= 0 then v.stan, v.t, v.bum = "s4wali", 0, nil v.rot = G.kat(dx, dy) return end
		local x, y = p.x - v.x, p.y - v.y
		if x * x + y * y < 9 then local q = Bo.mozg(p) q.wr = (q.wr or 0) + 1 G.dzwiek("g_szczur", .7, 1.3) if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 return end
		obrot(v, G.kat(x, y), 700 * dt) v.stan = "idzie" N.idz(v, x, y, 4.3, dt)
	end
	-- 5. od 33%: wszystko naraz. Cel idzie za kotkiem, zatrzymuje się i spada na niego cała sterta
	function S.s4wielki(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 220 * dt)
		if Bo.raz(w, "a") then
			H.napis("EVERYTHING AT ONCE!", PAL.srherj) G.dzwiek("g_zebatka", 1, .7) G.dzwiek("werbel", 1, .9) G.dzwiek("g_byk", .8, 1.3)
			q.d.X, q.d.Y = Bo.wArenie(w, kot.x, kot.y, 16) q.d.fl = flaga(w, q.d.X, q.d.Y, 3.1) q.d.st = Be.strefa(q.d.X, q.d.Y, 6, 3.1, Bo.sila(w, 40, 48), w)
		end
		if w.t < 1.7 then
			local X, Y = Bo.wArenie(w, kot.x, kot.y, 16) local e = min(1, dt * 3.4) q.d.X += (X - q.d.X) * e q.d.Y += (Y - q.d.Y) * e for _, p in { q.d.fl, q.d.st } do p.x, p.y = q.d.X, q.d.Y end
		elseif Bo.raz(w, "stop") then G.dzwiek("wbita", 1, .8) G.krag(q.d.X, q.d.Y, 6, .4, cHE) end
		if w.t > 2.3 and Bo.raz(w, "s") then
			G.dzwiek("strzal", 1.2, .4) G.dzwiek("wielkie", .7, 1.3) G.wstrzas(8) local X, Y = q.d.X, q.d.Y local a = math.atan2(Y - w.y, X - w.x)
			for i, typ in { "s4glazP", "s4bec1_2", "s4krowa", "s4ulP" } do lec(w, typ, X, Y, .72 + i * .02, i == 1 and function(x, y) PAD.glaz(w, x, y, a, 3) PAD.krowa(w, x, y, a + 1.9) PAD.beczka(w, x, y, a, 3) PAD.ul(w, x, y, a, 1) end or nil, function(p) return i == 3 and floor(p.t * 11) % 4 or i == 2 and 0 or floor(p.t * 12 + i) % 8 end) end
		end
		if w.t > 3.5 then Bo.okno(w, 3) end
	end
	-- pod nogami nie wolno stać za długo
	function S.s4tupie(w, dt, dx, dy, d, q, fa)
		if Bo.raz(w, "a") then G.dzwiek("g_drzewo", 1, .5) Be.strefa(w.x, w.y, 4.6, .66, Bo.sila(w, 26, 32), w, function(x, y) G.wstrzas(8) G.dzwiek("uderzenie", 1.2, .5) sypnij(x, y, 3.4, 26, ZIE, 8) if fa > 1 then Be.fala(x, y, 4.4, 9.5, 8.6, Bo.sila(w, 18, 22), w, { kolor = cPA }) end end) end
		if w.t > 1.3 then Bo.wolny(w, .3) end
	end
	Bo = H.boss(N, B.RU, "s4berta", {
		S = S, za = "s4lyzka", popis = { { "s4dost", "s4zasieg" }, { "s4ratap", "s4dost", "s4zasieg" }, { "s4wielki", "s4dost", "s4ratap", "s4zasieg" } },
		odp = { .85, .65, .45 }, v = 4.2, do_ = 6, przest = "s4przest", dlP = 1.7, start = function(q) q.becz = {} end, faza = function(w, fa, q) w.am, w.tup, q.bl, q.lec = nil, nil, 0, 0 end,
		stale = function(w, dt, dx, dy, d, q, fa)
			q.bl = max(0, (q.bl or 0) + (d < 4.6 and dt or -1.4 * dt))
			if q.bl > 4.2 and (w.stan == "stoi" or w.stan == "idzie") then q.bl = 0 Bo.stan(w, "s4tupie") end
			-- toczące się beczki: obrazek patrzy tam, dokąd się toczą, a za nimi zostaje smoła
			for i = #q.becz, 1, -1 do local p = q.becz[i]
				if p.t > p.dl or not table.find(poc, p) then table.remove(q.becz, i) else
					if p.t > .42 and not p.jed then p.jed = true p.vx, p.vy = cos(p.a0) * 11, sin(p.a0) * 11 elseif not p.jed then p.vx, p.vy = cos(p.a0) * .4, sin(p.a0) * .4 end
					local r = floor(G.kat(p.vx, p.vy) / 22.5 + .5) % 16 p.typ = `s4bec{p.pali}_{p.pali == 1 and r or floor((r + 1) / 2) % 8 * 2}`
					p.smo -= dt if p.jed and p.smo <= 0 then p.smo = .2 Be.kaluza(p.x, p.y, .95, p.pali == 1 and 2.6 or 3.4, { dmg = p.pali == 1 and N.sila(w, 8, 11) or 0, ef = p.pali == 1 and "ogien" or "lep", kolor = p.pali == 1 and cLA or cSM }) end
				end
			end
		end,
	})
end

-- ---------- scenki ----------
-- Na przełęczy leży zapomniana sterta drewna i chrapie. Załoga wskakuje, sterta otwiera oczy, wstaje i na dzień dobry wystrzeliwuje krowę. Krowa jeszcze wróci.
B.SCENKI.s4berta = { dl = 5.8, im = 3.3, f = function(w, t, N)
	local G = N.G w.rot, w.stan, w.z, w.fazaB, w.wol, w.am = 45, "scena", 0, 1, nil, nil
	if t < 1.3 then w.an, w.fr = "stos", 0 if N.raz("chr" .. floor(t / .65)) then G.dzwiek("g_drzewo", .7, .45) end
	elseif t < 2 then w.an, w.fr = "stos", 2 if N.raz("hop") then G.dzwiek("g_szczur", 1, 1.4) G.dzwiek("drewno", 1, 1) G.wstrzas(4) N.pyl(w.x, w.y, 2.4, 18, DRZ, 6, 1) end
	elseif t < 2.7 then w.an, w.fr = "tupie", t < 2.4 and 0 or 1 if N.raz("wst") then G.dzwiek("g_drzewopada", .8, 1.4) N.pyl(w.x, w.y, 3, 26, ZIE, 7) end if t > 2.4 and N.raz("tup") then G.dzwiek("uderzenie", 1.2, .5) G.wstrzas(9) G.krag(w.x, w.y, 6, .5) end
	elseif t < 4 then w.an, w.fr = "ladunek", 2 + floor(t * 7) % 2 if N.raz("lad") then G.dzwiek("g_zebatka", 1, 1) G.dzwiek("g_byk", .8, 1.4) end
	elseif t < 4.7 then w.an, w.fr = "strzal", min(2, floor((t - 4) / .13)) if N.raz("ognia") then G.dzwiek("strzal", 1.1, .5) G.dzwiek("rzut", 1.2, .6) G.dzwiek("g_byk", 1, 1.6) G.wstrzas(8) table.insert(G.poc(), { wy = true, typ = "s4krowa", x = w.x, y = w.y, z = 7, vx = -8, vy = 8, t = 0, dl = 1.6, r = .01, dmg = 0, przez = true, fr = function(p) p.z = 7 + p.t * 15 return floor(p.t * 11) % 4 end }) end
	else w.an, w.fr = "krzyk", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("wielkie", 1, .7) G.dzwiek("g_drzewo", 1.2, .6) G.wstrzas(9) G.krag(w.x, w.y, 6, .6) end end
end }
-- Ramię pęka, załoga ucieka pod parasolkami. A potem spada krowa z początku walki.
B.SMIERC.s4berta = { dl = 6.2, tempo = .4, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.z, w.pod, w.stan, w.rot, w.am = w.sx, w.sy, 0, nil, "scena", 45, nil
	if t < 1 then w.an, w.fr = "ladunek", 8 + floor(t * 16) % 2 if N.raz("sk" .. floor(t / .25)) then G.dzwiek("g_drzewo", .8, .7 + t * .4) G.wstrzas(2 + t * 3) N.pyl(w.x, w.y, 1.6, 4, DRZ, 4, 3) end
	elseif t < 1.9 then
		w.an, w.fr = "pada", 0
		if N.raz("trz") then G.dzwiek("rozpad", 1.2, .7) G.dzwiek("g_drzewopada", 1, 1) G.wstrzas(10) N.pyl(w.x, w.y, 2, 30, DRZ, 10, 4)
			for i = 0, 2 do local a = i * 2.1 + .4 table.insert(G.poc(), { wy = true, typ = "s4szczP", x = w.x + cos(a) * 1.6, y = w.y + sin(a) * 1.6, z = 6 + i, vx = cos(a) * 2.6, vy = sin(a) * 2.6, t = 0, dl = 3.6 + i * .2, r = .01, dmg = 0, przez = true, fr = function(p) p.z = max(0, 6 + i - p.t * 1.9) return 2 + floor(p.t * 6) % 2 end }) end G.dzwiek("g_szczur", 1, 1.6) end
	elseif t < 2.5 then w.an, w.fr = "pada", 1 if N.raz("sia") then G.dzwiek("uderzenie", 1.1, .6) G.wstrzas(7) N.pyl(w.x, w.y, 3, 26, ZIE, 7) end
	else
		w.an, w.fr = "pada", 2
		if t > 3 and N.raz("krowa") then G.dzwiek("g_byk", 1, 1.7) local X, Y = w.x + .3, w.y - .3 local p = { wy = true, typ = "s4krowa", x = X, y = Y, z = 20, t = 0, dl = 2.9, stoi = true, fr = function(q) local e = min(1, q.t / .8) q.z = max(4.2, 20 - 15.8 * e * e) return e < 1 and floor(q.t * 11) % 4 or q.t < 1.4 and 4 or 8 + floor(q.t * 3) % 2 end } table.insert(G.poc(), p) end
		if t > 3.8 and N.raz("bum") then G.dzwiek("wielkie", 1.2, .8) G.dzwiek("puszka", 1, .6) G.wstrzas(13) G.krag(w.x, w.y, 7, .6) N.pyl(w.x, w.y, 3, 40, DRZ, 11, 2) N.pyl(w.x, w.y, 3, 20, ZIE, 9) end
		if t > 4.6 and N.raz("mu") then G.dzwiek("g_byk", .9, 1.2) end
		if t > 5.8 and N.raz("koniec") then N.pyl(w.x, w.y, 2.6, 40, { PAL.s4zlo, PAP, PAL.srherj }, 10, 2) end
	end
end }
B.M = M
return B
