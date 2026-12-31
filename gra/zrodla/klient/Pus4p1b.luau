--!native
--!optimize 2
-- Boss pustyni 4, poziom 1: MAESTRO GLASSPAW. Szklarz, który uważa się za artystę: wydmuchuje kule, które pękają w gwiazdę, zamyka kotka w bańce i wali w nią piszczelą jak kijem.
-- Jego własny pomysł to soczewki: słońce pali przez nie ruchomą plamę, a trafiona soczewka obraca się i plama biegnie za nim. Od 66 % pryzmat bije tęczą po kolei barw, od 33 % wysoki ton rozsadza szkło wbite w posadzkę.
-- Wygląd jest w Pus4p1d.luau.
local PAL = require(script.Parent.Paleta)
local O = require(script.Parent.Obraz)
local M, W = require(script.Parent.Pus4p1d), require(script.Parent.Pus4w)
local B = { POC = M.POC, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local PAP, ZLO, SZ, SZJ, ZB, CZ, CZJ = PAL.papier, PAL.zloto, PAL.p4szk, PAL.p4szkj, PAL.p4zlb, PAL.czer, PAL.czerj
local g = Random.new()

B.T = {
	p4maestro = { n = "MAESTRO GLASSPAW", hp = 128000, bije = 3.6, exp = 280, zl = { 440, 590 }, r = 1.9, wys = 6.4, pas = 9.4, prog = 40, hoj = 6, od = 40, odr = 0, panc = 26, zyw = 15, boss = true, dud = true, kol = { SZ, SZJ, PAL.krem, CZ, PAP } },
	p4msocz = { n = "BURNING LENS", hp = 14000, exp = 6, zl = { 1, 4 }, r = 1.1, wys = 3.2, pas = 4.8, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, dud = true, kol = { SZJ, PAL.p4mosj, PAL.p4mos, PAP } },
}
B.STANY = { "p4mdmucha", "p4msoczew", "p4mparzy", "p4mbanka", "p4mkij", "p4mpodloga", "p4mpryzmat", "p4mspiew", "p4mkreci", "p4mokno", "p4mprzest" }
local SILA = { 1, 1.12, 1.25 } -- o ile mocniej bije w kolejnych fazach
local TON = { .8, .9, 1, 1.07, 1.2, 1.35, 1.5, 1.6 } -- szklana harmonijka: do re mi
local SZKLO, ZAR = { SZ, SZJ, PAP, PAL.p4blask }, { CZ, CZJ, ZB }
local G_, Be_, N_, kot = nil, nil, nil, nil
local ba = nil -- kotek w bańce: { t, x, y, x1, y1 = dokąd niesie, sil = ile jeszcze wytrzyma, w }
local function krzyk(t, pod, k) pcall(function() require(script.Parent.Kampania).baner(t, pod, k) end) end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot = G, Be, N, N.kot
	local cBL, cZL, cCZ = O.c(PAL.p4blask), O.c(ZB), O.c(CZ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	-- pamięć walki: ozyw i uspokoj zerują w.wol
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, blisko = 0, kula = 0, slad = {} } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .75, .6, .45 })[w.fazaB or 1] end
	local function okno(w, dl) stan(w, "p4mokno") mozg(w).okno = dl w.z = 0 G.dzwiek("g_p4para", 1, .6) G.dzwiek("g_miech", 1, 1.2) sypnij(w.x, w.y, 2, 12, SZKLO, 6) end
	local function kasuj(w) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, 1.2, 18, SZKLO, 7) end end end
	local function sprzataj(typ) for i = #poc, 1, -1 do if poc[i].typ == typ then table.remove(poc, i) end end end
	-- punkt na arenie: nie dalej niż r od środka
	local function naArenie(w, x, y, r) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a / d * r, w.dy + b / d * r end return x, y end
	-- kula pękła: okruchy lecą ramionami gwiazdy, a między nimi jest pusto
	local function gwiazda(w, X, Y, n, a0, kolec)
		G.dzwiek("g_p4szklo", .9, 1.1) G.wstrzas(2) sypnij(X, Y, 1.2, 14, SZKLO, 7)
		for i = 0, n - 1 do
			local rot = a0 + i * 360 / n
			Be.pas(X, Y, rot, 9.4, .5, .44, 0, w, function()
				local x, y = G.kier(rot) if i == 0 then G.dzwiek("g_p4brzdek", .8, 1.3) end
				table.insert(poc, { typ = "p4mokruch", x = X + x * .8, y = Y + y * .8, z = .6, vx = x * 21, vy = y * 21, t = 0, dl = .42, r = .85, dmg = sila(w, 20, 25), kto = w })
			end, { od = .6, kolor = cBL })
		end
		if kolec then table.insert(poc, { typ = "p4mkolec", x = X, y = Y, z = 0, t = 0, dl = 60, stoi = true, kto = w }) end
	end
	local function dmuchnij(w, X, Y, lot, n, a0, kolec)
		local x, y = G.kier(w.rot) x, y = w.x + x * 3.4, w.y + y * 3.4
		G.dzwiek("g_p4banka", 1.1, .7) G.dzwiek("rzut", .6, 1.2)
		Be.strefa(X, Y, 2.1, lot, sila(w, 22, 27), w, nil, cCZ)
		table.insert(poc, { typ = "p4mkula", x = x, y = y, z = 3.6, X0 = x, Y0 = y, X = X, Y = Y, t = 0, dl = lot, kto = w, po = function(a, b) gwiazda(w, a, b, n, a0, kolec) end })
	end
	local S = {} -- S[stan](w, dt, dx, dy, d, q, fa)

	-- STAR BURST: nabiera powietrza, wydmuchuje kulę, a ta pęka gwiazdą. Każda następna gwiazda jest obrócona, więc puste miejsca wypadają gdzie indziej. Od trzeciej fazy zostaje po niej wbite szkło
	function S.p4mdmucha(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum = 1 G.dzwiek("g_p4para", .9, 1 + q.kula * .15) if q.kula == 0 then q.a0 = los(0, 60) end end
		if w.bum == 1 and w.t > .66 then
			w.bum = 2 local n = ({ 5, 6, 8 })[fa]
			local X, Y = naArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 17)
			dmuchnij(w, X, Y, .58, n, q.a0 + q.kula * 180 / n, fa == 3)
		end
		if w.t > ({ 1.02, .94, .86 })[fa] then
			q.kula += 1
			if q.kula < (fa == 1 and 2 or 3) then stan(w, "p4mdmucha") else q.kula = 0 wolny(w) end
		end
	end
	-- LENSES: stawia soczewki, przez które słońce pali plamę. Plama goni kotka; trafiona soczewka obraca się i plama biegnie za nim samym
	function S.p4msoczew(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.trafiony, q.nas = true, nil, 3.4
			G.dzwiek("g_p4blask", 1.1, 1) G.dzwiek("g_p4gong", .7, 1.5)
			local n, a0 = fa == 3 and 3 or 2, G.kat(dx, dy) + los(-20, 20)
			for i = 1, n do
				local x, y = G.kier(a0 + (i - (n + 1) / 2) * (n == 2 and 130 or 105)) x, y = naArenie(w, kot.x + x * 7.4, kot.y + y * 7.4, 15)
				local v = N.przywolaj(w, 1, "p4msocz") if v then v.x, v.y = x, y v.dx, v.dy, v.el, v.t, v.nr = x, y, nil, -.15 * i, i sypnij(x, y, 1.4, 16, SZKLO, 6) G.krag(x, y, 2.4, .5, cZL) end
			end
		end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if q.trafiony then
			q.trafiony = nil w.hp = max(1, w.hp - w.mhp * .025) w.bl = .15 kasuj(w) stan(w, "p4mparzy")
			G.dzwiek("ogien", 1.2, 1) G.dzwiek("g_piskK", 1.3, .6) G.wstrzas(7) G.krag(w.x, w.y, 4, .5, cCZ) sypnij(w.x, w.y, 2, 34, ZAR, 9) return
		end
		-- w późniejszych fazach dorzuca kulę, żeby nie było za łatwo dojść do soczewki
		if fa > 1 and w.t > q.nas and w.t < 8 then q.nas += 2.6 local X, Y = naArenie(w, kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), 17) dmuchnij(w, X, Y, .8, 5, los(0, 72)) end
		if w.t > 9 then kasuj(w) wolny(w) end
	end
	function RU.p4msocz(w, dt)
		w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi"
		local p = w.pan
		if not p or p.hp <= 0 or p.stan ~= "p4msoczew" then if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 return end
		if w.t < .9 then w.px, w.py = w.x, w.y w.nab = w.hp return end
		if not w.obr and w.hp < w.nab - 1 then w.obr = true G.dzwiek("g_p4klik", 1.3, .7) G.dzwiek("g_p4brzdek", 1, .8) G.krag(w.x, w.y, 3, .4, cZL) sypnij(w.x, w.y, 1.4, 14, ZAR, 7) end
		if w.obr then w.hp = max(w.hp, w.mhp * .3) end
		-- plama jedzie za celem ze stałą prędkością, więc biegnący kotek ucieka
		local cx, cy, v = kot.x, kot.y, ({ 4.7, 5.2, 5.6 })[p.fazaB or 1] - (w.nr or 1) * .35
		if w.obr then cx, cy, v = p.x, p.y, 17 end
		local a, b = cx - w.px, cy - w.py local e = sqrt(a * a + b * b)
		if e > .1 then local k = min(1, v * dt / e) w.px += a * k w.py += b * k end
		local c1, c2 = w.px - w.x, w.py - w.y if abs(c1) + abs(c2) > .4 then obrot(w, G.kat(c1, c2), 420 * dt) end
		if los(0, 1) < dt * 22 then G.kostka(w.px + los(-1, 1), w.py + los(-1, 1), .2, ZAR[g:NextInteger(1, 3)], 4) end
		if w.obr and e < 2.2 then local q = p.wol if type(q) == "table" then q.trafiony = true end return end
		w.co = (w.co or .5) - dt
		if w.co <= 0 then w.co = .3 Be.strefa(w.px, w.py, 1.7, .36, w.obr and 0 or sila(w, 19, 24), w, nil, cZL, "ogien") G.dzwiek("ogien", .16, 1.7) end
	end
	-- plama go dopadła: skacze i dmucha sobie na ogon
	function S.p4mparzy(w, dt, dx, dy, d, q)
		w.z = abs(sin(w.t * 9)) * .9 w.rot = (w.rot + 260 * dt) % 360
		if los(0, 1) < dt * 26 then G.kostka(w.x + los(-1.4, 1.4), w.y + los(-1.4, 1.4), 1.6, ZAR[g:NextInteger(1, 3)], 5) end
		if floor(w.t / .7) ~= floor((w.t - dt) / .7) then G.dzwiek("g_piskK", .8, .7) end
		if w.t > 3 then wolny(w, .4) end
	end
	-- BUBBLE: wydmuchuje wielką bańkę, która powoli goni kotka. Kogo złapie, tego niesie pod piszczel; trzy ciosy albo turlnięcia rozbijają szkło od środka
	function S.p4mbanka(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 240 * dt)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_p4para", 1.2, .7) end
		local n = fa == 1 and 1 or fa == 2 and 2 or 3
		if q.ile < n and w.t > 1 + q.ile * .7 then
			q.ile += 1 local a = w.rot + (n == 1 and 0 or (q.ile - (n + 1) / 2) * 60) local x, y = G.kier(a)
			G.dzwiek("g_p4banka", 1.3, .6) sypnij(w.x + x * 3, w.y + y * 3, 1, 8, SZKLO, 4)
			table.insert(poc, { typ = "p4mbania", x = w.x + x * 3.4, y = w.y + y * 3.4, z = .1, vx = x * ({ 6.4, 6.6, 7 })[fa], vy = y * ({ 6.4, 6.6, 7 })[fa], goni = 95, przez = true, t = 0, dl = 4.6 + q.ile * .3, r = 0, dmg = 0, kto = w })
		end
		if ba and ba.t > .8 then q.ofiara = true stan(w, "p4mkij") return end
		if w.t > 2 + n * .7 then local jest = ba ~= nil for _, p in poc do if p.typ == "p4mbania" then jest = true end end if not jest then wolny(w, .3) end end
		if w.t > 9 then wolny(w) end
	end
	-- zamach piszczelą w bańkę; gdy kotek zdąży się wydostać, trafia w powietrze i sam się przewraca
	function S.p4mkij(w, dt, dx, dy, d, q)
		if ba then obrot(w, G.kat(ba.x1 - w.x, ba.y1 - w.y), 500 * dt) end
		if not w.bum then w.bum = true sprzataj("p4mbania") G.dzwiek("g_smiechM", 1, .9) end
		if w.t < 1.9 and not ba and q.ofiara then q.ofiara = nil w.t = 1.9 end
		if w.t > 1.9 and w.bum == true then
			w.bum = 2 G.dzwiek("zryw", 1.2, .6) G.dzwiek("rzut", 1, .5)
			if ba then ba.cios = true q.ofiara = nil else q.pudlo = true end
		end
		if w.t > 2.25 then if q.pudlo then q.pudlo = nil okno(w, 2.4) else wolny(w, .7) end end
	end
	-- CRACKING FLOOR: szkli posadzkę, a ta pęka pod śladami kotka. Na koniec ślady pękają jeszcze raz, od najstarszego
	function S.p4mpodloga(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.slad, q.nas, q.jeszcze = true, 0, {}, 1.35, 0 end
		if q.ile < 2 and w.t > .3 + q.ile * .5 then q.ile += 1 G.wstrzas(5) G.dzwiek("wielkie", .8, 1.2) G.dzwiek("g_p4szklo", 1, .6 + q.ile * .1) G.krag(w.x, w.y, 6 + q.ile * 6, .6, cBL) sypnij(w.x, w.y, 2.4, 20, SZKLO, 9) end
		local kon = ({ 5, 5.6, 6.2 })[fa]
		if w.t > q.nas and w.t < kon then
			q.nas += ({ .36, .32, .28 })[fa] local x, y = kot.x, kot.y table.insert(q.slad, { x, y }) G.dzwiek("g_p4brzdek", .4, .8 + #q.slad % 5 * .1)
			Be.strefa(x, y, 1.6, .74, sila(w, 20, 25), w, function(a, b) sypnij(a, b, 1.3, 9, SZKLO, 6) G.dzwiek("g_p4szklo", .45, 1.3) end, cBL)
			if fa > 1 and #q.slad % 6 == 0 then local X, Y = naArenie(w, kot.x + G.zx(w, .7), kot.y + G.zy(w, .7), 17) dmuchnij(w, X, Y, .8, 5, los(0, 72)) end
		end
		if w.t > kon + .35 then
			-- druga fala po starych śladach
			while q.jeszcze < #q.slad and w.t > kon + .35 + q.jeszcze * .07 do
				q.jeszcze += 1 local o = q.slad[q.jeszcze]
				Be.strefa(o[1], o[2], 2.1, .6, sila(w, 22, 27), w, function(a, b) sypnij(a, b, 1.6, 8, SZKLO, 8) G.dzwiek("g_p4szklo", .4, 1.5) end, cCZ)
			end
			obrot(w, G.cel(w, dx, dy), 200 * dt)
			if w.t > kon + 1.2 + #q.slad * .07 then okno(w, 1.6) end
		end
	end
	-- PRISM: pryzmat rozszczepia słońce na siedem pasów. Zapalają się w kolejności tęczy, od czerwonego; potem jeszcze raz z drugiej strony i od końca
	local cTE = {} for i, k in M.TE do cTE[i] = O.c(k) end
	function S.p4mpryzmat(w, dt, dx, dy, d, q, fa)
		local n, co = fa == 3 and 3 or 2, 2.35
		if not w.bum then w.bum, q.ile = true, 0 end
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if q.ile < n and w.t > .25 + q.ile * co then
			q.ile += 1 local nr = q.ile
			-- pryzmat wisi naprzeciw: raz z jednej strony kotka, raz z drugiej
			if nr == 1 then q.kat = G.kat(dx, dy) + 180 + (los(0, 1) < .5 and 80 or -80) else q.kat += nr == 2 and 170 or 100 end
			local x, y = G.kier(q.kat) x, y = naArenie(w, kot.x + x * 7.5, kot.y + y * 7.5, 17)
			local a = G.kat(kot.x - x, kot.y - y)
			table.insert(poc, { typ = "p4mpryz", x = x, y = y, z = 1.6, t = 0, dl = co + .1, stoi = true, kto = w }) G.dzwiek("g_p4blask", 1.1, 1.2) sypnij(x, y, 1, 14, SZKLO, 6)
			for i = 1, 7 do
				local k = nr % 2 == 1 and i or 8 - i local rot = a + (i - 4) * 23
				Be.pas(x, y, rot, 21, 1.25, .75 + k * .17, sila(w, 24, 29), w, function(X, Y)
					G.dzwiek("g_p4brzdek", .9, TON[k]) G.wstrzas(2) local u, v = G.kier(rot) for s = 1, 5 do sypnij(X + u * s * 3.6, Y + v * s * 3.6, 1, 3, { M.TE[i], PAP }, 6) end
				end, { od = 1.4, kolor = cTE[i] })
			end
		end
		if w.t > .25 + n * co + .2 then okno(w, 1.8) end
	end
	-- HIGH NOTE: wbite szkło pęka, gdy dosięgnie go wysoki ton. Pierścień trzeba przeturlać, i to nie obok kolca
	function S.p4mspiew(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum, q.ile = 1, 0 G.dzwiek("g_p4para", 1.2, .8)
			local n, a0 = 0, los(0, 360) for _, p in poc do if p.typ == "p4mkolec" then n += 1 end end
			for i = 1, max(0, 8 - n) do -- dosypuje, żeby było co rozsadzić
				local x, y = G.kier(a0 + i * 137) local r = 5 + i % 3 * 4.4 local X, Y = naArenie(w, w.dx + x * r, w.dy + y * r, 16)
				Be.strefa(X, Y, 1.3, .7, sila(w, 16, 20), w, nil, cBL)
				table.insert(poc, { typ = "p4mokruch", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .7, kto = w, po = function(a, b) G.dzwiek("g_p4brzdek", .4, 1.2) table.insert(poc, { typ = "p4mkolec", x = a, y = b, z = 0, t = 0, dl = 60, stoi = true, kto = w }) end })
			end
		end
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		if q.ile < 3 and w.t > 1.1 + q.ile * 1.25 then
			q.ile += 1 q.r = q.r or {} G.dzwiek("g_upior", 1.1, 1.5 + q.ile * .15) G.dzwiek("g_p4blask", .8, 1.6) G.wstrzas(4)
			table.insert(q.r, { Be.fala(w.x, w.y, 1.6, 21, 8.6, sila(w, 20, 25), w, { kolor = cBL }), q.ile })
		end
		-- pierścień dzwoni o szkło
		for _, f in q.r or {} do for i = #poc, 1, -1 do local p = poc[i] if p.typ == "p4mkolec" and p.stoi then
			local e = sqrt((p.x - f[1].x) ^ 2 + (p.y - f[1].y) ^ 2)
			if e < f[1].r + .4 and f[1].r < 20.5 and (i + f[2]) % 3 == 0 or e < f[1].r and f[2] == 3 then
				table.remove(poc, i) local X, Y = p.x, p.y G.dzwiek("g_p4brzdek", .7, 1.6)
				table.insert(poc, { typ = "p4mdrga", x = X, y = Y, z = 0, t = 0, dl = .5, stoi = true, kto = w })
				Be.strefa(X, Y, 2.7, .5, sila(w, 24, 29), w, function(a, b) G.dzwiek("g_p4szklo", .8, 1.1) G.wstrzas(3) sypnij(a, b, 2, 16, SZKLO, 9) end, cCZ)
			end
		end end end
		if w.t > 5.6 then q.r = nil sprzataj("p4mkolec") okno(w, 2.5) end
	end
	-- kto za długo siedzi mu pod wąsem, tego odgania rozżarzonym szkłem: najpierw koło, potem pierścień
	function S.p4mkreci(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			w.bum = 1 G.dzwiek("ogien", 1, .8) G.dzwiek("g_p4para", .8, 1.3)
			Be.strefa(w.x, w.y, 5, .7, sila(w, 22, 27), w, function(x, y) G.wstrzas(4) G.dzwiek("ogien", 1.1, .7) for i = 0, 11 do local a = i * pi / 6 sypnij(x + cos(a) * 4, y + sin(a) * 4, .8, 3, ZAR, 7) end end, cCZ, "ogien")
			Be.stozek(w.x, w.y, 0, 180, 9.4, 1.35, sila(w, 22, 27), w, function(x, y) G.wstrzas(3) G.dzwiek("g_p4szklo", 1, .8) for i = 0, 15 do local a = i * pi / 8 sypnij(x + cos(a) * 7.4, y + sin(a) * 7.4, .8, 3, SZKLO, 7) end end, { od = 5, kolor = cBL })
		end
		if w.t > 1.7 then wolny(w, .4) end
	end
	function S.p4mokno(w, dt, dx, dy, d, q) if floor(w.t / .8) ~= floor((w.t - dt) / .8) then G.dzwiek("g_p4para", .5, .7) end if w.t > (q.okno or 2) then wolny(w, .35) end end
	-- nowa faza: śpiewa tak, że pęka wszystko, co jeszcze zostało całe
	function S.p4mprzest(w, dt, dx, dy, d, q)
		if not w.bum then
			w.bum, w.pod, w.z, q.nr, q.sp, q.kula, q.trafiony, q.ofiara, q.pudlo, q.r, q.ile = true, true, 0, 1, 0, 0, nil, nil, nil, nil, 0 kasuj(w) sprzataj("p4mbania") sprzataj("p4mpryz")
			for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 12, -10, .7, w)
		end
		obrot(w, 45, 300 * dt)
		if q.ile < 5 and w.t > .2 + q.ile * .3 then q.ile += 1 G.dzwiek("g_upior", .9, 1 + q.ile * .16) G.dzwiek("g_p4szklo", 1, .7 + q.ile * .1) G.wstrzas(2 + q.ile * 1.4) G.krag(w.x, w.y, 3 + q.ile * 3, .5, cBL) sypnij(w.x, w.y, 3, 16, SZKLO, 10) end
		if w.t > 1.9 then w.pod = nil wolny(w, .25) end
	end
	-- popisowe ataki po kolei, między nimi zawsze kule
	local POPIS = { { "p4msoczew", "p4mbanka", "p4mpodloga" }, { "p4mpryzmat", "p4msoczew", "p4mbanka", "p4mpryzmat", "p4mpodloga" }, { "p4mspiew", "p4msoczew", "p4mpryzmat", "p4mbanka", "p4mspiew", "p4mpodloga" } }
	function RU.p4maestro(w, dt, dx, dy, d, gon)
		w.t += dt w.kx, w.ky = 0, 0
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "p4mprzest" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "p4mprzest") return end
		q.blisko = max(0, q.blisko + (d < 5 and dt or -1.6 * dt))
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then w.stan = "stoi" return end
		w.odp = max(0, (w.odp or .8) - dt)
		if w.odp > 0 then
			-- przechadza się jak po scenie: nie podchodzi za blisko
			if d > 9 then obrot(w, G.cel(w, dx, dy), 360 * dt) w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) else obrot(w, G.cel(w, dx, dy), 360 * dt) w.stan = "stoi" end
			return
		end
		if q.blisko > 5 then q.blisko = 0 stan(w, "p4mkreci") return end
		q.nr += 1
		if q.nr % 2 == 1 then q.kula = 0 stan(w, "p4mdmucha") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- bańka-więzienie: każdy gracz pilnuje u siebie swojego kotka ----------
local function maestro() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "p4maestro" then return w end end return nil end
local FR = {
	p4mkula = function(p) return min(7, floor(p.t / max(.1, p.dl) * 8)) end,
	p4mbania = function(p) return floor(p.t * 6) % 4 end,
	p4mkolec = function(p) return floor(p.t * 3 + p.x) % 2 end,
	p4mdrga = function(p) return floor(p.t * 24) % 2 end,
	p4mpryz = function(p) return floor(p.t * 9) % 8 end,
}
-- Razem.luau pyta o klatkę samym { t = 1 }: taki pocisk nie ma ani rodzaju, ani kierunku
for k, f in FR do FR[k] = function(p) return p.typ and f(p) or 0 end end
local GOSC = { p4mbania = { p4mkij = true, p4mprzest = true }, p4mpryz = { p4mprzest = true }, p4mkolec = function(st, byl, p)
	if st == "p4mokno" and byl == "p4mspiew" then return true end
	if st == "p4mspiew" then for _, s in Be_.strefy do if s.ro == 2.7 and abs(s.x - p.x) + abs(s.y - p.y) < .3 then return true end end end
	return false
end }
function B.krok(dt)
	for _, p in Be_.poc do if FR[p.typ] and not p.fr then p.fr = FR[p.typ] end end
	local w = maestro()
	W.uGoscia(G_, Be_, w, GOSC, { p4mprzest = true })
	local zywy = w and w.hp > 0 and not w.umar
	if not ba then
		if not zywy or kot.hp <= 0 or kot.scena or kot.niet > 0 or kot.anim == "zryw" then return end
		for i = #Be_.poc, 1, -1 do local p = Be_.poc[i] if p.typ == "p4mbania" and p.t > .25 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 3.4 then
			table.remove(Be_.poc, i)
			local a, b = kot.x - w.x, kot.y - w.y local e = max(.1, sqrt(a * a + b * b))
			ba = { t = 0, w = w, x = kot.x, y = kot.y, x1 = w.x + a / e * 4.6, y1 = w.y + b / e * 4.6, sil = 3, an = kot.anim, kt = kot.t }
			G_.dzwiek("g_p4banka", 1.4, .6) G_.dzwiek("g_p4szklo", .5, 1.6) krzyk("GLASS BUBBLE!", "smash your way out", O.c(PAL.p4blask)) return
		end end
		return
	end
	ba.t += dt
	local function wolnosc(huk) kot.zz = 0 for _ = 1, 26 do G_.kostka(kot.x + g:NextNumber(-1, 1), kot.y + g:NextNumber(-1, 1), 1.6, SZKLO[g:NextInteger(1, 4)], 8) end G_.dzwiek("g_p4szklo", huk or 1.2, 1) ba = nil end
	if kot.hp <= 0 or kot.scena or not zywy or w.stan == "p4mprzest" or ba.t > 6 then wolnosc(.6) return end
	-- każdy nowy cios i każde turlnięcie to jedno pęknięcie
	local rusza = (kot.anim == "tnie" or kot.anim == "zryw" or kot.anim == "skill") and (ba.an ~= kot.anim or kot.t < ba.kt - .02)
	ba.an, ba.kt = kot.anim, kot.t
	if rusza and ba.t > .15 then ba.sil -= 1 ba.trz = .25 G_.dzwiek("g_p4brzdek", 1, 1.6 - ba.sil * .2) for _ = 1, 8 do G_.kostka(kot.x, kot.y, 1.8, SZKLO[g:NextInteger(1, 4)], 6) end if ba.sil <= 0 then wolnosc(1.4) G_.wstrzas(4) kot.niet = max(kot.niet, .6) return end end
	ba.trz = max(0, (ba.trz or 0) - dt)
	if ba.cios then -- piszczelą prosto w bańkę
		local a, b = kot.x - w.x, kot.y - w.y local e = max(.1, sqrt(a * a + b * b))
		wolnosc(1.4) G_.wstrzas(9) G_.dzwiek("wielkie", 1, 1.1) kot.niet = 0 G_.boli(N_.sila(w, 36, 42) * SILA[w.fazaB or 1], a / e, b / e, 26, w) return
	end
	local e = min(1, max(0, ba.t - .3) / .9) e = e * e * (3 - 2 * e)
	kot.x, kot.y = ba.x + (ba.x1 - ba.x) * e + sin(ba.trz * 80) * ba.trz * .5, ba.y + (ba.y1 - ba.y) * e
	kot.vx, kot.vy, kot.kx, kot.ky = 0, 0, 0, 0
	kot.zz = min(1, ba.t / .5) * 1.5 + sin(ba.t * 4) * .15 kot.niet = max(kot.niet, .12)
end
function B.czysc() if ba and kot then kot.zz = 0 end ba = nil end

-- ---------- scenki ----------
-- Na arenie stoi wielka butla. Coś się w niej rusza, rozpłaszcza nos o szkło i zaczyna śpiewać. Butla tego nie wytrzymuje.
B.SCENKI.p4maestro = { dl = 5.6, im = 3.3, f = function(w, t, N)
	local G = N.G
	w.rot, w.fazaB, w.wol, w.stan, w.z = 45, 1, nil, "scena", 0
	if t < .7 then w.an, w.fr = "butla", 0 if N.raz("kap") then G.dzwiek("g_p4brzdek", .8, .8) end
	elseif t < 1.7 then
		w.an, w.fr = "butla", 1 + floor((t - .7) / .28) % 2 if N.raz("p" .. floor(t / .28)) then G.dzwiek("g_p4brzdek", 1, .8 + t * .3) G.wstrzas(1.5) end
	elseif t < 2.5 then
		w.an, w.fr = "butla", t < 2.1 and 1 or 3
		if N.raz("ton") then G.dzwiek("g_upior", 1.2, 1.5) end if t > 2.1 and N.raz("rysa") then G.dzwiek("g_p4brzdek", 1.2, .6) G.wstrzas(4) end
		if N.raz("k" .. floor(t / .16)) then G.krag(w.x, w.y, 2 + (t - 1.7) * 9, .3, O.c(PAL.p4blask)) end
	elseif t < 3.9 then
		w.an, w.fr = "spiew", floor(t * 8) % 4
		if N.raz("bum") then G.dzwiek("g_p4szklo", 1.5, .7) G.dzwiek("wielkie", 1, 1.1) G.wstrzas(11) G.krag(w.x, w.y, 7, .6) for i = 1, 6 do N.pyl(w.x, w.y, 2.2, 12, SZKLO, 10, i) end end
		if t > 3.1 and N.raz("spiew") then G.dzwiek("g_upior", 1.2, 1.2) G.wstrzas(5) end
	elseif t < 4.6 then w.an, w.fr = "ukl", 0 if N.raz("ukl") then G.dzwiek("szmata", 1, .8) G.dzwiek("g_p5brawo", .8, 1) end
	else w.an, w.fr = "ukl", 1 if N.raz("bat") then G.dzwiek("zryw", 1, 1.2) G.dzwiek("g_p4gong", 1, 1.4) G.wstrzas(5) end end
end }
-- Ostatnie dzieło: dmucha i dmucha, kula rośnie, połyka jego samego, a na posadzce zostaje pamiątka ze śniegiem i kimś bardzo małym w środku.
B.SMIERC = { p4maestro = { dl = 6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G
	w.x, w.y, w.z, w.pod, w.stan, w.rot = w.sx, w.sy, 0, nil, "scena", 45
	if t < 2.4 then
		w.an, w.fr = "pada", min(7, floor(t / .3))
		if N.raz("d" .. w.fr) then G.dzwiek("g_p4para", 1, .7 + w.fr * .12) G.wstrzas(1 + w.fr * .5) N.pyl(w.x + 1.5, w.y - 1.5, 1.4, 5, ZAR, 4, 2) end
	else
		w.an, w.fr = "pamiatka", t < 3 and 0 or t < 4.6 and 1 + floor(t * 4) % 2 or 3
		if N.raz("lyk") then G.dzwiek("g_p4banka", 1.5, .5) G.dzwiek("wielkie", 1, 1.2) G.wstrzas(10) G.krag(w.x, w.y, 6, .6) for i = 1, 5 do N.pyl(w.x, w.y, 2, 14, SZKLO, 9, i) end end
		w.z = max(0, sin(min(1, (t - 2.4) / .5) * pi)) * 1.2 + (t > 2.9 and t < 3.2 and sin((t - 2.9) / .3 * pi) * .4 or 0)
		if t > 2.9 and N.raz("lad") then G.dzwiek("uderzenie", 1, .8) G.wstrzas(5) end
		if t > 3 and N.raz("puk" .. floor(t / .45)) then G.dzwiek("g_p4brzdek", .8, 1.5) end
		if t > 5.8 and N.raz("pa") then N.pyl(w.x, w.y, 2, 40, SZKLO, 9, 2) N.pyl(w.x, w.y, 2, 20, { PAP, ZLO }, 7, 1) G.dzwiek("g_p4szklo", 1.2, 1.1) end
	end
end } }

-- ---------- rysowanie ----------
-- stan -> poza i klatka
function B.poza(w, czas)
	local st, t = w.stan, w.t
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "scena" then return w.an or "stoi", w.fr or 0
	elseif st == "ryczy" then return "spiew", floor(czas * 8) % 4
	elseif st == "p4mdmucha" then return "dmucha", t < .16 and 0 or t < .34 and 1 or t < .5 and 2 or t < .66 and 3 or 4
	elseif st == "p4msoczew" then return "dyryguje", floor(t * 1.6) % 2
	elseif st == "p4mparzy" then return "parzy", floor(t * 7) % 2
	elseif st == "p4mbanka" then if t < 1.1 then return "dmucha", t < .2 and 0 or t < .5 and 1 or t < .8 and 2 or t < 1 and 3 or 4 end return "kij", floor(t * 3) % 2
	elseif st == "p4mkij" then return "kij", t < 1.9 and floor(t * 5) % 2 or 2
	elseif st == "p4mpodloga" then if t > 1.4 then return "dyryguje", floor(t * 2) % 2 end return "stuk", (t < .3 or t > .55 and t < .8) and 0 or 1
	elseif st == "p4mpryzmat" then return "dyryguje", floor(t / 1.17) % 2
	elseif st == "p4mspiew" then if t < .9 then return "dmucha", 0 end return "spiew", floor(t * 8) % 4
	elseif st == "p4mkreci" then return "kreci", floor(t * 12) % 4
	elseif st == "p4mokno" or st == "oglusz" then return "okno", floor(t * 5) % 4
	elseif st == "p4mprzest" then return "spiew", floor(t * 10) % 4 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { okno = true, spiew = true, stuk = true, kreci = true, kij = true, parzy = true, dyryguje = true, ukl = true } -- te pozy starczy mieć w ośmiu kierunkach
function B.rysuj(w, duszek, czas, r)
	if w.typ == "p4msocz" then local f = floor(czas * 3 + w.x) % 2 r = floor((r + 1) / 2) % 8 * 2 local u = w.obr and 1 or 0 return duszek(`p4msocz{r}{f}{u}`, M.soczew, r * 22.5, f, u) end
	local an, f = B.poza(w, czas)
	if an == "butla" then return duszek("p4mbutla" .. f, M.butla, f) elseif an == "pamiatka" then return duszek("p4mpam" .. f, M.pamiatka, f) end
	if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`p4m{an}{r}/{f}`, M.maestro, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 3 do d("p4mbutla" .. f, M.butla, f) end
	for f = 0, 7 do d("bep4mkula" .. f, M.POC.p4mkula, f) d("bep4mokruch" .. f, M.POC.p4mokruch, f) d("bep4mpryz" .. f, M.POC.p4mpryz, f) if f < 7 then d("bep4mbania" .. f, M.POC.p4mbania, f) end end
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, dmucha = 5 } do for f = 0, n - 1 do d(`p4m{an}{r}/{f}`, M.maestro, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { okno = 4, spiew = 4, stuk = 2, kreci = 4, kij = 3, parzy = 2, dyryguje = 2 } do for f = 0, n - 1 do d(`p4m{an}{r}/{f}`, M.maestro, r * 22.5, an, f) end end end
	end
	for f = 0, 7 do d(`p4mpada2/{f}`, M.maestro, 45, "pada", f) end for f = 0, 3 do d("p4mpam" .. f, M.pamiatka, f) end
end
local cSZ, cPA, cZL, cBJ, cCZ = nil, nil, nil, nil, nil
local function pasek(ekran, x, y, a, b, od, za, sz, f, k, j) local X, Y = ekran(x, y) a, b = a * .7071, b * .7071 O.pasmo(X, Y, a + b, a - b, od, za, sz, f, k, j) end
function B.podloga(ekran)
	local w = maestro()
	if not w or w.hp <= 0 or w.umar then return end
	if not cSZ then cSZ, cPA, cZL, cBJ, cCZ = O.c(SZ), O.c(PAP), O.c(ZB), O.c(SZJ), O.c(CZ) end
	-- pęknięta posadzka: rysa biegnie za kotkiem
	local q = type(w.wol) == "table" and w.wol or nil
	if w.stan == "p4mpodloga" and q and q.slad then
		for i, o in q.slad do
			local X, Y = ekran(o[1], o[2])
			if i > 1 then local p = q.slad[i - 1] local X0, Y0 = ekran(p[1], p[2]) O.rysa(X0, Y0, X, Y, 2, cBJ) end
			for k = 0, 2 do local a = i * 1.9 + k * 2.1 O.rysa(X, Y, X + cos(a) * 26, Y + sin(a) * 15, 1, cBJ) end
		end
	end
	-- promień od soczewki do plamy, którą prowadzi
	for _, v in G_.wrogowie do if v.typ == "p4msocz" and v.hp > 0 then
		local s = nil for _, p in Be_.strefy do if p.kto == v then s = p end end
		if s then
			local a, b = s.x - v.x, s.y - v.y local e = max(.1, sqrt(a * a + b * b))
			pasek(ekran, v.x, v.y, a / e, b / e, 1, e, .26 + sin(v.t * 20) * .06, 1, cZL, cPA)
			local X, Y = ekran(s.x, s.y) O.krag(X, Y, 1, 1, v.obr and cCZ or cPA)
		end
	end end
end
function B.duszki(dodaj, duszek, czas)
	-- plamy pod soczewkami i bańka z kotkiem w środku
	for _, v in G_.wrogowie do if v.typ == "p4msocz" and v.hp > 0 then
		local s = nil for _, p in Be_.strefy do if p.kto == v then s = p end end
		if s then
			local f = floor(czas * 10) % 4 dodaj(duszek("bep4mplama" .. f, M.POC.p4mplama, f), { x = s.x, y = s.y }, 0)
			-- promień leci od szkła w dół: koraliki światła, jeden za drugim
			local a, b = s.x - v.x, s.y - v.y local n = max(3, floor(sqrt(a * a + b * b) / .62))
			for i = 0, n - 1 do local e = (i + czas * 6 % 1) / n if e > .1 then local h = (i + floor(czas * 6)) % 6 dodaj(duszek("bep4mprom" .. h, M.POC.p4mprom, h), { x = v.x + a * e, y = v.y + b * e }, 1.7 * (1 - e)) end end
		end
	end end
	if ba then local f = 4 + min(2, 3 - ba.sil) dodaj(duszek("bep4mbania" .. f, M.POC.p4mbania, f), { x = kot.x + .06, y = kot.y - .06 }, max(0, kot.zz - .5)) end
end
B.ba = function() return ba end
return B
