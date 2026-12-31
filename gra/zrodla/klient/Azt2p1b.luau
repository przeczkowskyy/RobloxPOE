--!native
--!optimize 2
-- Zatopione studnie, poziom 1: boss AXEL O'LOTL, aksolotl szermierz w kapeluszu z piórem. Uśmiecha się zawsze, nawet gdy odpada mu noga.
-- Pomysł, odrastanie: co kawałek życia odcina mu się łapka, ogon albo noga. Kawałek ucieka na własnych nóżkach i chce wrócić: gdy wróci, leczy, a złapany już nie. Gdy zgubi wszystko naraz, nie ma czym walczyć.
-- Czego mu brakuje, jedzie w w.fazaB (1 + 1 łapka + 2 ogon + 4 noga), więc gość widzi to samo.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.krem
local A, AJ, AC, SK, NI, NJ, KO, MA = PAL.a2aks, PAL.a2aksj, PAL.a2aksc, PAL.a2korc, PAL.a2nie, PAL.a2niej, PAL.a2kor, PAL.a2mar
local WO, WJ, T, TC, TJ = PAL.a2wod, PAL.a2wodj, PAL.a2trz, PAL.a2trzc, PAL.a2trzj
local kr = Na.kr
local function brak(n, b) return floor((n - 1) / b) % 2 == 1 end

-- an: stoi 4, idzie 8, celuje 1, pchn 1, parada 2, ziewa 1, chlapie 2 (tyłem, ogonem), zet 2, dmucha 2, oglusz 2, salut 2; br = w.fazaB
function B.axel(rot, an, f, br)
	local o = R.model(rot, 2.15)
	local prze, bok, bob, sz, sw, l, n1, n2, og, gl = 0, 0, 0, 40, 10, 30, 0, 0, 0, 0 -- pochylenie, bok, wysokość, szpada w górę i w bok, druga łapka, nogi, ogon, głowa
	if an == "stoi" then bob, og = ({ 0, .3, .5, .3 })[f + 1], ({ -10, 0, 10, 0 })[f + 1] sz = 60 + ({ 0, 4, 8, 4 })[f + 1] elseif an == "idzie" then local q = f / 8 * 2 * pi bob, n1, n2, og, sz, l = abs(sin(q)) * 1, sin(q) * 34, -sin(q) * 34, cos(q) * 22, 62, 40 elseif an == "celuje" then prze, sz, sw, l, n1, n2, og = -10, 84, 26, 120, -30, 20, 20 elseif an == "pchn" then prze, sz, sw, l, n1, n2, og = 22, 92, -6, -60, 58, -46, -20
	elseif an == "parada" then sz, sw, l, bob, og = 172 - f * 8, 14, -34, f * .3, f * 20 - 10 elseif an == "ziewa" then sz, l, prze, gl = 8, 150, -8, -16 elseif an == "chlapie" then prze, og, l, sz, bob = 16, f == 0 and 70 or -40, 100, 100, f * -.4 elseif an == "zet" then prze, sz, sw, l, n1, n2 = 10, f == 0 and 150 or 60, f == 0 and 40 or -40, 100, 40, -30 elseif an == "dmucha" then prze, sz, l, gl = f == 0 and -8 or 8, 20, 150, f == 0 and -8 or 6 elseif an == "oglusz" then prze, gl, sz, l, bob = 14, f == 0 and 12 or -12, 6, 4, -.4 elseif an == "salut" then prze, sz, l, gl = f == 0 and 0 or 34, f == 0 and 178 or 90, f == 0 and 20 or 130, f == 0 and 0 or -14 end
	-- nogi w butach z mankietem
	for q = -1, 1, 2 do
		if q > 0 and brak(br, 4) then o:m(1.7, .2, 2.4 + bob, 2, 2, 1, AJ) else local n = o:at(q * .17, .02, .36 + bob * .1, 0, 1, q < 0 and n1 or n2) n:m(0, 0, -1.6, 2.2, 2.2, 2, A) n:m(0, 0, -2.6, 3, 3, 1.3, KRE) n:m(0, -.3, -3.6, 2.6, 3.2, 1.3, NI) end
	end
	local b = o:at(0, 0, (.32 + bob * .1), 0, 1, prze, brak(br, 4) and 7 or 0)
	-- ogon z płetwą
	if not brak(br, 2) then local g = b:at(0, .24, .12, an == "chlapie" and 0 or og, an == "chlapie" and 1.6 or 1, an == "chlapie" and (f == 0 and 62 or -8) or 24) g:m(0, 2, -1, 2.6, 4.4, 2.8, A) g:m(0, 5.4, -.4, 2, 4, 2.4, A) g:m(0, 8.4, .2, 1.4, 3, 2, AC) g:m(0, 5, 1.8, .7, 8, 2, AC) g:m(0, 9.6, 1, .7, 2.4, 2, SK) else b:m(0, 2.8, .8, 1.8, .8, 1.8, AJ) end
	b:m(0, 0, 0, 6, 4.4, 6.4, A) b:m(0, 0, .2, 6.6, 5, 5.4, NI) b:m(0, -2.6, .6, 2.6, .5, 5, PAP) b:m(0, 0, .8, 6.9, 5.2, 1.2, PAL.a2garc) b:m(0, -2.9, .6, 1.8, .5, 1.6, ZL) kr(b, 0, 0, 5.4, 7.4, .9, PAP) b:m(0, -2.9, 2.6, 1, .4, 1, KO)
	local pl = b:at(0, .26, .58, 0, 1, an == "chlapie" and 96 or an == "pchn" and 44 or an == "idzie" and 22 or 10) pl:m(0, .4, -5.8, 6.6, .8, 5.8, KO) pl:m(0, .5, -6.8, 5, .8, 1.2, SK) -- peleryna
	-- głowa: szeroka, płaska, z uśmiechem od skrzela do skrzela
	local h = b:at(0, -.04, .62, 0, 1, -prze * .5 + gl * .4, gl)
	h:m(0, 0, 0, 9.4, 6.8, 6.8, A) h:m(0, -.6, .6, 10.4, 5, 5, A) h:m(0, -3.5, 0, 7.4, .5, 2, AJ)
	h:m(0, -3.8, 1.1, 5, .5, .8, INK) for q = -1, 1, 2 do h:m(q * 2.9, -3.8, 1.7, 1, .5, .9, INK) h:m(q * 3.7, -3.7, 2.2, .8, .5, .8, INK) h:m(q * 4.3, -3.3, 1, 1.3, .5, 1, PAL.a2lil) end if an == "ziewa" or an == "dmucha" then h:m(0, -4, .3, 2.8, .6, 2.4, an == "ziewa" and INK or KO) else h:m(0, -4, .7, 3, .4, .5, AC) end
	h:m(0, -3.4, 3.4, 9.8, .5, 2.4, NI) for q = -1, 1, 2 do if an == "oglusz" then h:m(q * 2.5, -3.8, 4.3, 2.2, .4, .7, PAP) else h:m(q * 2.5, -3.8, 3.5, 2.3, .4, 2.1, PAP) h:m(q * 2.2, -4.1, 3.7, 1.1, .3, 1.5, INK) h:m(q * 2.5, -4.2, 4.7, .6, .2, .6, PAP) end end
	for q = -1, 1, 2 do for i = 0, 2 do local g = h:at(q * .47, .06, .14 + i * .2, 0, 1, 14, q * (62 - i * 26) + sin(f * 1.6 + i) * 5) g:m(0, 0, 0, 1.4, 1.2, 4.6, AC) g:m(0, .4, 1.4, 2.8, .7, 3.6, SK) g:m(0, .4, 4.4, 1.6, .7, 1.4, KO) end end
	-- kapelusz z piórem
	local k = h:at(.06, .06, .68, 0, 1, -8, 8) kr(k, 0, 0, 0, 9.6, .8, NI) kr(k, 0, 0, .7, 5.6, 2.4, NI) kr(k, 0, 0, .8, 5.8, .8, ZL) local p = k:at(.26, .12, .12, 20, 1, 50, 24) p:m(0, 0, 0, 1, .8, 3.4, PAP) p:m(0, .3, 1, 2.2, .8, 4.6, PAP) p:m(0, .3, 5, 1.4, .8, 1.6, NJ)
	-- szpada z trzciny i druga łapka
	local r = b:at(.36, 0, .52, 0, 1, -sz, sw) r:m(.5, 0, -4, 1.8, 1.8, 4.6, A) r:m(.5, 0, -4.4, 2.4, 2.4, 1.4, PAP) kr(r, .5, 0, -5.4, 3.4, .9, ZL) r:m(.5, 0, -6, 1.6, 1.6, 1.2, A) r:m(.5, 0, -15.4, .9, .9, 10, T) for i = 0, 2 do r:m(.5, 0, -8.4 - i * 2.8, 1.3, 1.3, .6, TC) end r:m(.5, 0, -17, .6, .6, 1.8, TJ) r:m(1.6, 0, -8, 2, .5, .7, TJ)
	if not brak(br, 1) then local q = b:at(-.36, 0, .52, 0, 1, -l, -14) q:m(-.5, 0, -4, 1.8, 1.8, 4.6, A) q:m(-.5, 0, -4.4, 2.4, 2.4, 1.4, PAP) q:m(-.5, 0, -5.4, 2, 2, 1.4, A) for i = -1, 1 do q:m(-.5 + i * .8, -.3, -6.2, .6, .8, 1, AJ) end else b:m(-3.4, 0, 3.8, .8, 2, 1.8, AJ) end
	if an == "oglusz" then for i = 0, 2 do local a = f * .9 + i * 2.1 o:m(cos(a) * 5, sin(a) * 5, 19, 1.2, 1.2, 1.2, i % 2 == 0 and ZL or PAP) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kawałek na własnych nóżkach: 1 łapka, 2 ogon, 4 noga; f 0..5 (biegnie), też się uśmiecha
function B.kawalek(rot, co, f)
	local o = R.model(rot, 2.9) local q = f / 6 * 2 * pi local bob = abs(sin(q)) * 1.2
	for s = -1, 1, 2 do local n = o:at(s * .1, 0, .2 + bob * .1, 0, 1, sin(q) * 44 * s) n:m(0, 0, -2, .9, .9, 2.2, AC) n:m(0, -.4, -2.2, 1.2, 1.8, .7, SK) end
	local b = o:at(0, 0, .18 + bob * .1, 0, 1, 10, sin(q) * 8)
	if co == 1 then b:m(0, 0, 0, 2.8, 2.8, 1.6, PAP) b:m(0, 0, 1.4, 2.6, 2.6, 4, A) for i = -1, 1 do b:m(i * .9, 0, 5.2, .8, 1.4, 1.6 - abs(i) * .4, AJ) end
	elseif co == 2 then b:m(0, 0, 0, 3.2, 3, 3, A) b:m(0, .6, 2.6, 2.4, 2.4, 3, A) b:m(0, 1.4, 5.2, 1.6, 1.8, 2.4, AC) b:m(0, 2, 1, .7, 1.8, 6.4, SK)
	else b:m(0, 0, 0, 3, 3.6, 1.6, NI) b:m(0, .2, 1.4, 3.2, 3, 1.4, KRE) b:m(0, .2, 2.6, 2.6, 2.4, 3, A) b:m(0, .2, 5.4, 1.8, 1.6, .4, AJ) end
	for s = -1, 1, 2 do b:m(s * .7, -1.7, 3, .7, .5, .9, INK) end b:m(0, -1.7, 2, 1.4, .5, .4, INK)
	return R.duszek(o, { prog = .55 })
end
function B.babel(f)
	local o = R.model(45, 1.5) local s = 9 + ({ 0, .5, 0, -.5 })[f + 1]
	for i = 0, 11 do local a = i * pi / 6 for _, q in { { .5, 0 }, { .42, .3 }, { .28, .44 } } do for z = -1, 1, 2 do if (i + floor(q[2] * 10)) % 2 == 0 then o:m(cos(a) * s * q[1], sin(a) * s * q[1], s * (.5 + z * q[2]), 1.6, 1.6, 1.2, z > 0 and PAP or WJ) end end end end
	kr(o, 0, 0, 0, s * .4, .8, WJ) kr(o, 0, 0, s * .94, s * .4, .8, PAP) o:m(-1.6, -2.4, s * .7, 1.8, .9, 1.4, PAP) o:m(0, 0, s * .4, 1.6, 1.6, 1.6, PAL.a2lil)
	return R.duszek(o, { prog = .7 })
end
function B.POC.a2plusk(f) local o = R.model(0, 1.2) local q = f % 2 * .5 kr(o, 0, 0, q, 3.2, 2.4, WO) o:m(0, 0, 2.2 + q, 1.6, 1.6, 1.2, WJ) return R.duszek(o, { prog = .5 }) end

B.T = {
	a2axel = { n = "AXEL O'LOTL", hp = 225000, bije = 3.7, exp = 156, zl = { 312, 410 }, r = 1.5, wys = 5.4, pas = 9, prog = 32, hoj = 6, od = 30, odr = .02, panc = 30, boss = true, dud = true, kol = { A, AC, NI, KO } },
	a2kawal = { n = "SPARE PART", hp = 900, exp = 6, zl = { 2, 5 }, r = .8, wys = 1.8, pas = 3, prog = 99, hoj = 0, od = 60, re = 0, odr = .9, kol = { A, AJ, AC } },
	a2babel = { n = "BUBBLE", hp = 380, exp = 3, zl = { 1, 2 }, r = 1, wys = 1.8, pas = 2.4, prog = 99, hoj = 0, od = 60, re = 0, odr = 1, kol = { WJ, PAP, WO } },
}
B.STANY = { "a2pchn", "a2dmuch", "a2chlap", "a2parad", "a2ripo", "a2ziew", "a2zet", "a2wraca" }
local TALIA = {
	{ "a2pchn", "a2pchn", "a2pchn", "a2chlap", "a2dmuch", "a2parad" },
	{ "a2pchn", "a2pchn", "a2pchn", "a2pchn", "a2chlap", "a2dmuch", "a2parad", "a2zet", "a2zet" },
	{ "a2pchn", "a2pchn", "a2pchn", "a2pchn", "a2chlap", "a2dmuch", "a2parad", "a2zet", "a2zet", "a2zet" },
}
local WODA, SOK = { WO, WJ, PAP }, { A, AJ, AC }
-- pchnięcia: kiedy zapowiedź, jak długo, jak daleko
local PCH = function(i, n) local o = i * .62 return .35 + o + (i == n - 1 and .12 or 0), i == n - 1 and .55 or .42, i == n - 1 and 8 or 5.4 end
local PR, PD = .7071, .7071

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	local stan, napis = Na.stan, Na.napis
	local cKO, cWO, cZL, cLI = O.c(PAL.a2korc), O.c(WJ), O.c(ZL), O.c(PAL.a2lil)
	local gosc = function() return G.gosc and G.gosc() end
	local At = {}
	-- trzy pchnięcia trzciną: cel, wypad, krok; ostatnie najdłuższe
	function At.a2pchn(w, dt, dx, dy, d, fa, m)
		local n = fa > 2 and 4 or 3 local i = w.kro
		if i < n then local od, dl, dal = PCH(i, n)
			if w.t < od then obrot(w, G.cel(w, dx, dy), 520 * dt)
			else w.kro += 1 w.cx, w.cy = G.kier(w.rot) w.pc = { w.t + dl, dal } Be.pas(w.x, w.y, w.rot, dal, .85, dl, sila(w, i == n - 1 and 30 or 23, i == n - 1 and 37 or 29), w, function() G.dzwiek("g_p3smig", .8, 1.2 + i * .12) G.dzwiek("ciecie2", .6, 1.4) end, { kolor = cKO }) end
		end
		if w.pc and w.t >= w.pc[1] - .04 then local e = w.t - w.pc[1] + .04 if e < .14 then G.rusz(w, w.cx * w.pc[2] * .5 / .14 * dt, w.cy * w.pc[2] * .5 / .14 * dt) end end
		local od, dl = PCH(n - 1, n) if w.t > od + dl + .5 then w.pc = nil stan(w, "stoi") w.odp = .3 end
	end
	-- bąble: płyną powoli do kotka; można je przebić, zanim dopłyną
	function At.a2dmuch(w, dt, dx, dy, d, fa, m)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.kro < 1 + fa and w.t > .45 + w.kro * .35 then w.kro += 1 G.dzwiek("g_babelki", .9, .9 + w.kro * .1)
			if not gosc() then local x, y = G.kier(w.rot + (w.kro - 1 - fa / 2) * 40) local v = G.nowy("a2babel", w.x + x * 2, w.y + y * 2, w.mo) v.zly, v.pan, v.bezl, v.zyje, v.pch = true, w, true, 0, { x * 7, y * 7 } end end
		if w.t > .8 + fa * .35 then stan(w, "stoi") w.odp = .3 end
	end
	-- odwraca się i wali ogonem w wodę: fala za falą, tylko w stronę kotka
	function At.a2chlap(w, dt, dx, dy, d, fa, m)
		if brak(w.fazaB, 2) then stan(w, "a2pchn") return end
		local n = 1 + fa if w.t < .3 or w.kro < n then obrot(w, G.cel(w, dx, dy) + 180, 600 * dt) end
		if w.kro < n and w.t > .55 + w.kro * .6 then w.kro += 1 local x, y = G.kier(w.rot + 180) local X, Y = w.x + x * 2.4, w.y + y * 2.4 G.wstrzas(4) G.dzwiek("g_p1plask", 1, .7) G.dzwiek("g_plusk", .8, .8) sypnij(X, Y, 1.6, 18, WODA, 8) Be.fala(X, Y, .8, 13, 9, sila(w, 20, 26), w, { rot = w.rot + 180, luk = 170, kolor = cWO }) end
		if w.t > .55 + n * .6 + .3 then stan(w, "stoi") w.odp = .3 end
	end
	-- parada: kto uderzy teraz, dostanie ripostę; kto poczeka, zobaczy ziewanie i ma okazję
	function At.a2parad(w, dt, dx, dy, d, fa, m)
		obrot(w, G.cel(w, dx, dy), 500 * dt)
		if w.kro == 0 then w.kro = 1 G.dzwiek("rzmiecz", .8, 1.4) napis(G, "ON GUARD: DO NOT HIT!", PAL.a2lil, 1.4) end
		if w.kro == 1 and w.t > .45 then w.kro, m.hpp = 2, w.hp end
		if w.kro == 2 and m.hpp - w.hp > w.mhp * .004 then stan(w, "a2ripo") return end
		if w.t > 1.5 then stan(w, "a2ziew") G.dzwiek("g_wdech", .9, 1.2) end
	end
	function At.a2ripo(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) w.cx, w.cy = G.kier(w.rot) G.dzwiek("rzmetal", .9, 1.5) Be.pas(w.x, w.y, w.rot, 7, 1, .42, sila(w, 27, 34), w, function() G.dzwiek("ciecie3", .8, 1.3) G.wstrzas(4) end, { kolor = cKO }) end
		if w.t > .4 and w.t < .52 then G.rusz(w, w.cx * 26 * dt, w.cy * 26 * dt) end if w.t > 1 then stan(w, "stoi") w.odp = .3 end
	end
	function At.a2ziew(w) if w.t > 1.5 then stan(w, "stoi") w.odp = .2 end end
	-- podpis: literę Z widać na ziemi, potem Axel przelatuje jej trzy kreski
	function At.a2zet(w, dt, dx, dy, d, fa, m)
		if brak(w.fazaB, 4) and w.kro == 0 and w.t < .02 then stan(w, "a2pchn") return end
		if w.kro == 0 then w.kro = 1 local X, Y = kot.x, kot.y local a, b = 4.6 + fa * .3, 3.4 local function p(u, v) return { G.wolne(X + (u * a + v * b) * PR, Y + (u * a - v * b) * PD) } end m.z = { p(-1, -1), p(1, -1), p(-1, 1), p(1, 1) } G.dzwiek("g_smiechK", .8, 1.3)
			for i = 1, 3 do local p, q = m.z[i], m.z[i + 1] local u, v = q[1] - p[1], q[2] - p[2] Be.pas(p[1], p[2], G.kat(u, v), sqrt(u * u + v * v), .95, .75 + i * .24, sila(w, 24, 30), w, function() G.dzwiek("g_p3smig", .8, 1 + i * .15) G.dzwiek("ciecie1", .7, 1.1) for e = 0, 5 do sypnij(p[1] + u * e / 5, p[2] + v * e / 5, .5, 3, WODA, 6) end end, { kolor = cKO }) end
			w.x0, w.y0 = w.x, w.y end
		local t = w.t local p, q, e
		if t < .72 then p, q, e = { w.x0, w.y0 }, m.z[1], Na.gl(t / .6) w.z = sin(min(1, t / .6) * pi) * 2 else w.z = 0 local i = min(3, floor((t - .75) / .24) + 1) i = max(1, i) p, q, e = m.z[i], m.z[i + 1], math.clamp((t - .75 - (i - 1) * .24) / .24, 0, 1) end
		w.x, w.y = p[1] + (q[1] - p[1]) * e, p[2] + (q[2] - p[2]) * e w.rot = G.kat(q[1] - p[1], q[2] - p[2])
		if t > 2.1 then w.z = 0 stan(w, "stoi") w.odp = .4 end
	end
	-- kawałek: najpierw ucieka, potem pędzi do Axela
	function RU.a2kawal(v, dt, dx, dy, d)
		v.t += dt local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end
		v.zyje = (v.zyje or 0) + dt local x, y
		if v.zyje < 3.2 then x, y = -dx, -dy if G.zajete(v.x + x / max(d, .1) * 1.5, v.y + y / max(d, .1) * 1.5) then x, y = y, -x end else x, y = w.x - v.x, w.y - v.y end
		local r = max(.1, sqrt(x * x + y * y)) v.stan = "idzie" v.rot = G.kat(x, y) idz(v, x / r, y / r, v.zyje < 3.2 and 5.6 or 4.4, dt)
		if v.zyje > 3.2 and (w.x - v.x) ^ 2 + (w.y - v.y) ^ 2 < 4 and not gosc() then
			w.hp = min(w.mhp, w.hp + w.mhp * .025) if brak(w.fazaB, v.fazaB) then w.fazaB -= v.fazaB end G.dzwiek("g_pop", .9, 1.3) G.dzwiek("mikstura", .8, 1.2) G.krag(w.x, w.y, 2.6, .5, cLI) sypnij(w.x, w.y, 1.4, 16, SOK, 6, 2) napis(G, "IT GREW BACK!", PAL.a2aks, 1.4) Na.zgas(G, v)
		end
	end
	function RU.a2babel(v, dt, dx, dy, d)
		v.t += dt v.zyje = (v.zyje or 0) + dt local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end
		v.z = .7 + sin(G.czas() * 3 + v.dx) * .3 v.stan = "idzie"
		if v.pch and v.zyje < .5 then G.rusz(v, v.pch[1] * dt, v.pch[2] * dt) else local r = max(.1, d) G.rusz(v, dx / r * 3 * dt, dy / r * 3 * dt) end
		if d < 1.5 or v.zyje > 8 then if d < 1.9 then G.boli(sila(w, 19, 24), dx / max(d, .1), dy / max(d, .1), 9, w) end G.dzwiek("g_pop", .9, 1) G.dzwiek("g_plusk", .6, 1.3) sypnij(v.x, v.y, 1.4, 16, WODA, 7, 1) Na.zgas(G, v) end
	end
	RU.a2axel = Na.boss({ N = N, A = At, TALIA = TALIA, rykT = 1.2, ogl = 2, faza = true, blisko = { a2pchn = 8, a2parad = 6, a2chlap = 11 },
		zawsze = function(w, dt, dx, dy, d, fa, m)
			if not w.fazaB then w.fazaB = 1 end if gosc() or w.pod or w.hp <= 0 then return end
			m.hpk, m.odr, m.trup = m.hpk or w.hp, m.odr or {}, m.trup or {}
			local zyja = {} for _, v in G.wrogowie do if v.typ == "a2kawal" and v.pan == w and v.hp > 0 then zyja[v.fazaB] = true end end
			for _, k in { 1, 2, 4 } do if brak(w.fazaB, k) and not zyja[k] then m.odr[k] = (m.odr[k] or 13) - dt if m.odr[k] <= 0 then m.odr[k] = nil w.fazaB -= k G.dzwiek("g_pop", .6, 1.5) sypnij(w.x, w.y, 1, 8, SOK, 5, 2) end else m.odr[k] = nil end end
			if w.stan == "ryczy" or w.stan == "oglusz" or w.stan == "a2zet" then return end
			if w.fazaB == 8 and not next(zyja) then m.odr, m.hpk = { [1] = 2.9, [2] = 3.2, [4] = 3.5 }, w.hp Na.posprzataj(Be, w) napis(G, "NOTHING LEFT TO GROW BACK!", ZL, 2.6) G.dzwiek("g_wycie", .7, 1.6) G.dzwiek("rozpad", .7, 1.3) G.wstrzas(6) stan(w, "oglusz") w.ile = 4 return end
			if m.hpk - w.hp > w.mhp * .085 then
				m.hpk = w.hp local l = {} for _, k in { 1, 2, 4 } do if not brak(w.fazaB, k) then l[#l + 1] = k end end if #l == 0 then return end
				local k = l[floor(los(1, #l + .99))] w.fazaB += k local x, y = G.kier(G.kat(-dx, -dy) + los(-60, 60)) local v = G.nowy("a2kawal", w.x + x * 1.6, w.y + y * 1.6, w.mo) v.zly, v.pan, v.bezl, v.fazaB, v.zyje = true, w, true, k, 0
				G.dzwiek("ciecie3", .9, 1.2) G.dzwiek("g_pop", .9, .9) G.dzwiek("g_smiechK", .6, 1.8) sypnij(w.x, w.y, 1.2, 16, SOK, 8, 1.6) if not m.info then m.info = true napis(G, "CATCH IT BEFORE IT GROWS BACK!", ZL, 2.8) end
			end
		end,
		czysc = function(w) Na.posprzataj(Be, w) w.pc = nil end,
		ryk = function(w, fa, m) G.dzwiek("g_smiechK", 1.1, .9) G.dzwiek("rzmiecz", .9, 1) G.wstrzas(6) G.krag(w.x, w.y, 6, .6, cKO) sypnij(w.x, w.y, 2.6, 26, WODA, 9) end,
		-- krok szermierza: trzyma odległość szpady i krąży
		idz = function(w, dt, dx, dy, d, r, fa, m)
			local v = brak(w.fazaB, 4) and 4 or 5.6 + fa * .4
			if d > 5 then w.stan = "idzie" N.gonKota(w, dx, dy, v, dt) elseif d < 2.6 then w.stan = "idzie" N.gonKota(w, -dx, -dy, v * .7, dt) else w.stan = "idzie" m.str = m.str or 1 if los(0, 1) < dt * .6 then m.str = -m.str end local x, y = -dy / d * m.str, dx / d * m.str if G.zajete(w.x + x * 1.6, w.y + y * 1.6) then m.str = -m.str end local rot = w.rot idz(w, x, y, v * .5, dt) w.rot = rot end
		end })
end
-- przebity bąbel obok Axela oblewa go i na chwilę zatrzymuje
function B.zginal(v) end

function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a2kawal" then local f = floor(czas * 14) % 6 return duszek(`a2kaw{r}{w.fazaB or 1}{f}`, B.kawalek, r * 22.5, w.fazaB or 1, f) end
	if w.typ == "a2babel" then local f = floor(czas * 6 + w.dx) % 4 return duszek("a2bab" .. f, B.babel, f) end
	local an, f, br = "stoi", floor(czas * 4) % 4, math.clamp(w.fazaB or 1, 1, 8)
	if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8
	elseif st == "a2pchn" then an, f = "celuje", 0 local n = 3 for i = 0, 3 do local od, dl = PCH(i, 3) if i < 3 and t > od + dl - .04 and t < od + dl + .2 then an = "pchn" end end
	elseif st == "a2dmuch" then an, f = "dmucha", (t < .4 or (t - .45) % .35 > .2) and 0 or 1 elseif st == "a2chlap" then an, f = "chlapie", (t > .5 and (t - .55) % .6 < .22) and 1 or 0
	elseif st == "a2parad" then an, f = "parada", floor(czas * 6) % 2 elseif st == "a2ripo" then an, f = t < .38 and "celuje" or "pchn", 0 elseif st == "a2ziew" then an, f = "ziewa", 0 elseif st == "a2zet" then an, f = "zet", t < .75 and 0 or floor((t - .75) / .12) % 2
	elseif st == "oglusz" then an, f = "oglusz", floor(czas * 5) % 2 elseif st == "ryczy" or st == "scena" then an, f = "salut", (t < .55 or t > 1.1) and 0 or 1 end
	return duszek(`a2ax{an}{r}{f}{br}`, B.axel, r * 22.5, an, f, br)
end
function B.zadania(d)
	for f = 0, 3 do d("a2bab" .. f, B.babel, f) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, celuje = 1, pchn = 1, parada = 2, ziewa = 1, chlapie = 2, zet = 2, dmucha = 2, oglusz = 2, salut = 2 } do for f = 0, n - 1 do d(`a2ax{an}{r}{f}1`, B.axel, r * 22.5, an, f, 1) end end end
	for r = 0, 15 do for _, k in { 1, 2, 4 } do for f = 0, 5 do d(`a2kaw{r}{k}{f}`, B.kawalek, r * 22.5, k, f) end for f = 0, 7 do d(`a2axidzie{r}{f}{k + 1}`, B.axel, r * 22.5, "idzie", f, k + 1) end d(`a2axceluje{r}0{k + 1}`, B.axel, r * 22.5, "celuje", 0, k + 1) d(`a2axpchn{r}0{k + 1}`, B.axel, r * 22.5, "pchn", 0, k + 1) end end
end

-- ---------- wejście: z bąbla wyskakuje aksolotl, macha szpadą, kłania się ----------
B.SCENKI.a2axel = { dl = 4, im = 2.6, f = function(w, t, N)
	local G = N.G w.rot = 45
	if t < 1.1 then w.pod, w.z = true, -3 if N.raz(floor(t / .16)) then G.dzwiek("g_babelki", .7, .8 + t * .4) N.pyl(w.x, w.y, 1.6, 5, WODA, 4) end
	elseif t < 1.8 then local e = (t - 1.1) / .7 w.pod, w.stan, w.t = nil, "a2zet", .2 w.z = sin(e * pi) * 3.4 w.rot = 45 + e * 720 if N.raz("hop") then G.dzwiek("g_plusk", 1, .8) G.wstrzas(5) N.pyl(w.x, w.y, 2, 30, WODA, 9) end
	elseif t < 2.6 then w.z, w.stan, w.t = 0, "a2pchn", (t - 1.8) % .4 < .2 and .8 or .3 if N.raz(floor((t - 1.8) / .4) + 50) then G.dzwiek("g_p3smig", .8, 1.3) end
	else w.z = 0 if t < 3.3 then w.stan, w.t = "scena", (t - 2.6) if N.raz("uklon") then G.dzwiek("rzmiecz", .8, 1.2) G.dzwiek("g_smiechK", .7, 1.4) end else N.ryk(w, "ryk", 1.5) w.stan = "stoi" end end
end }
-- ---------- koniec: rozpada się na kawałki, wszystkie biorą nogi za pas, a kapelusz opada ostatni ----------
B.SMIERC.a2axel = { dl = 3.6, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.tar, w.pod = 0, nil, nil
	if N.raz("bok") then w.bokS = (G.kot.x + G.kot.y - w.sx - w.sy) > 0 and -1 or 1 end
	local s = w.bokS * 2.6 * min(1, max(0, t - .3)) w.x, w.y, w.rot = w.sx + s, w.sy + s, 45
	if t < .8 then w.fazaB, w.stan = 1, "oglusz" elseif t < 1.2 then w.fazaB, w.stan = 2, "scena" w.t = 0 elseif t < 1.6 then w.fazaB, w.stan = 4, "scena" w.t = 0 elseif t < 2.1 then w.fazaB, w.stan = 8, "oglusz" else w.pod, w.stan = true, "scena" w.z = -4 end
	for i, q in { .8, 1.2, 1.6 } do if t > q and N.raz("k" .. i) then G.dzwiek("g_pop", 1, .9 + i * .15) N.pyl(w.x, w.y, 1.2, 14, SOK, 8, 1.4) local x, y = sin(i * 2.1), -cos(i * 2.1) table.insert(G.poc(), { wy = true, typ = "a2kawl" .. i, x = w.x + x, y = w.y + y, z = 0, vx = x * 7, vy = y * 7, r = 0, t = 0, dl = 2, kto = w, przez = true }) end end
	if t > 2.1 and N.raz("bum") then G.dzwiek("g_plusk", 1.2, .7) G.dzwiek("rozpad", .8, 1.3) G.wstrzas(7) N.pyl(w.x, w.y, 2, 40, { A, AJ, NI, KO, WJ }, 10, 1.4) table.insert(G.poc(), { wy = true, typ = "a2kapel", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = w.x + .1, Y = w.y + .1, r = 0, t = 0, dl = 1.5, kto = w, przez = true }) end
	if t > 2.9 and N.raz("ha") then G.dzwiek("g_smiechK", .7, 1.8) end
end }
for i, k in { 1, 2, 4 } do B.POC["a2kawl" .. i] = function(f) return B.kawalek(i * 120, k, f % 6) end end
function B.POC.a2kapel(f) local o = R.model(f * 30, 2) local k = o:at(0, 0, .2, 0, 1, 0, ({ -14, -8, 0, 8, 14, 8, 0, -8 })[f % 8 + 1]) kr(k, 0, 0, 0, 9.6, .8, NI) kr(k, 0, 0, .7, 5.6, 2.4, NI) kr(k, 0, 0, .8, 5.8, .8, ZL) k:m(3, 1, 1, 1.4, 4, 1.4, PAP) return R.duszek(o, { prog = .5 }) end

B.GLOSY = {
	P = { a2kawal = { cz = { "pisk", .4, 1.6 }, at = { "pisk", .5, 1.5 } }, a2babel = { cz = { "g_babelki", .3, 1.4 }, at = { "g_babelki", .4, 1.2 } } },
	B = { a2axel = { ryczy = { "g_smiechK", 1.1, .9 }, scena = { "g_smiechK", .6, 1.2 }, a2pchn = { "g_p5smiech", .5, 1.6 }, a2dmuch = { "g_wdech", .8, 1.5 }, a2chlap = { "g_smiechK", .7, 1.3 }, a2parad = { "g_p5pyta", .7, 1.4 }, a2ziew = { "g_wdech", 1, 1.1 }, a2zet = { "g_smiechK", .8, 1.6 }, oglusz = { "g_p5placz", .7, 1.6 } } },
}
return B
