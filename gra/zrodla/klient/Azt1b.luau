--!native
--!optimize 2
-- Boss krainy: TOTEM TOTO, słup z czterech głów, z których każda umie co innego. Bije zawsze ta na dole: jaguar kłapie, żaba pluje pestkami, papuga dmucha kółka dymu, byk tupie.
-- Pomysł, przestawianka: wybita dolna głowa wylatuje i ląduje na górze, więc zmienia się kolejność ataków. Co ćwierć życia jedna głowa odpada na dobre; ostatnia skacze sama.
-- Układ głów (od dołu) jedzie w w.fazaB jako numer z tablicy UK, więc gość widzi to samo.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local KA, KC, KJ = PAL.a1kam, PAL.a1kamc, PAL.a1kamj
local kr = Na.kr
local SK, WY = 2.3, 2.12 -- skala głowy i jej wysokość w klockach

-- wszystkie układy głów: 1 jaguar, 2 żaba, 3 papuga, 4 byk; pierwszy jest 1-2-3-4
local UK, NR = {}, {}
do
	local function dalej(l, ile) if #l == ile then UK[#UK + 1] = l NR[table.concat(l)] = #UK return end for g = 1, 4 do if not table.find(l, g) then local n = table.clone(l) n[#n + 1] = g dalej(n, ile) end end end
	for ile = 4, 1, -1 do dalej({}, ile) end
end
B.UK = UK
local function glowy(w) return UK[w.fazaB or 1] or UK[1] end

-- ---------- głowa. poz: 0 spokojna, 1 krzyczy albo robi swoje, 2 zamroczona, 3 śpi ----------
function B.glowa(rot, kto, poz, mala)
	local o = R.model(rot, mala and .8 or SK)
	local function oczy(x, y, z, sz, ob)
		for q = -1, 1, 2 do
			if poz == 2 then o:at(q * x * .1, (y - .3) * .1, (z + 1) * .1, 0, 1, 0, 45):m(0, 0, -1.5, .9, .5, 3, INK) o:at(q * x * .1, (y - .3) * .1, (z + 1) * .1, 0, 1, 0, -45):m(0, 0, -1.5, .9, .5, 3, INK)
			elseif poz == 3 then o:m(q * x, y, z + .3, sz, .5, .7, INK)
			else o:m(q * x, y, z, sz, .5, 2.2, PAP) o:m(q * (x - .4), y - .3, z + .2, 1, .4, 1.5, INK) o:at(q * x * .1, (y - .2) * .1, (z + 2.2) * .1, 0, 1, 0, -q * (poz == 1 and 26 or 14)):m(0, 0, 0, sz + .9, .9, .9, ob) end
		end
	end
	o:m(0, 0, 0, 11.6, 10.6, 1, KJ) o:m(0, 0, 8.4, 11.2, 10.2, .9, KA) -- kamienne listwy między głowami
	local b1, b2 = ({ ZC, PAL.a1venj, PAL.a1turj, PAL.a1pys })[kto], ({ ZL, PAL.a1venc, PAL.a1mag, PAL.a1magj })[kto]
	kr(o, 0, 0, 9.3, 8, .3, KC) kr(o, 0, 0, 9.6, 4.8, .3, b1) o:m(0, 0, 9.9, 1.6, 1.6, .4, KJ) -- znak na czubku
	o:m(0, 4.9, 2.2, 6, .5, 5.4, b1) o:m(0, 5.1, 3.2, 4, .5, 3.4, b2) o:m(0, 5.3, 4.2, 1.8, .5, 1.5, b1) for q = -1, 1, 2 do o:m(q * 4.2, 4.9, 3.6, 1, .5, 2.6, b1) end -- płaskorzeźba z tyłu
	if kto == 1 then -- jaguar: złoty, w cętki, szczęka na pół głowy
		local u = poz == 1 and 1.6 or 0
		o:m(0, 0, 1, 10.4, 9.6, 2.4, ZC) o:m(0, .8, 3.4, 9.6, 8, 1.4 + u, PAL.czer) o:m(0, 0, 3.8 + u, 10.6, 9.8, 4.8, ZL)
		o:m(0, -5.4, 3.6 + u, 5.4, 1.6, 2.2, KRE) o:m(0, -6.3, 5 + u, 1.8, .6, 1, PAL.a1mag) oczy(3.3, -5.1, 5.8 + u, 2.4, PAL.a1czr)
		for q = -1, 1, 2 do o:m(q * 4.4, 1.6, 8.6 + u, 2.6, 2, 2.6, ZL) o:m(q * 4.4, .7, 8.8 + u, 1.4, .4, 1.6, PAL.a1mag) o:m(q * 3.6, -5, 3.4 - (poz == 1 and 0 or .4), 1.2, 1, 1.4 + u * .8, PAP) o:m(q * 1.4, -4.9, 3.2, .9, .8, 1 + u * .4, PAP) for i = 0, 2 do o:m(q * 5.35, -2.4 + i * 2.8, 4.6 + u + (i % 2) * 1.8, .4, 1.5, 1.3, PAL.a1czr) end end
		for i = -1, 1 do o:m(i * 2.6, 1 + abs(i) * 1.2, 8.7 + u, 1.5, 1.7, .4, PAL.a1czr) end
		if poz == 1 then o:m(0, -5, 3.3, 3.4, 2.6, .7, PAL.a1pys) end
	elseif kto == 2 then -- żaba: oczy na wierzchu, usta od ucha do ucha
		o:m(0, 0, 1, 10.8, 10, 3.2, PAL.a1venc) o:m(0, 0, 4.2, 10.4, 9.6, 4.4, PAL.a1ven) o:m(0, -5.1, 1.4, 7.6, .4, 1.8, PAL.l1zboze)
		if poz == 1 then o:m(0, -5.1, 2.8, 5, .6, 4.4, PAL.czer) o:m(0, -5.4, 2.4, 6.4, .6, 1, PAL.a1venj) o:m(0, -5.4, 6.6, 6.4, .6, 1, PAL.a1venj) for q = -1, 1, 2 do o:m(q * 2.9, -5.4, 2.8, .9, .6, 4.4, PAL.a1venj) end else o:m(0, -5.1, 4, 8.6, .5, .8, INK) for q = -1, 1, 2 do o:m(q * 4.2, -5.1, 4.4, .9, .5, 1.2, INK) end end
		for q = -1, 1, 2 do
			kr(o, q * 3.9, -2.8, 8.2, 4, 3, PAL.a1ven)
			if poz == 2 then o:at(q * .39, -.5, .98, 0, 1, 0, 45):m(0, 0, -1.3, .8, .5, 2.6, INK) o:at(q * .39, -.5, .98, 0, 1, 0, -45):m(0, 0, -1.3, .8, .5, 2.6, INK) elseif poz == 3 then o:m(q * 3.9, -4.9, 9.2, 2.8, .5, .7, INK) else o:m(q * 3.9, -4.8, 8.8, 2.8, .5, 2, PAP) o:m(q * 3.7, -5.1, 9, 1.2, .4, 1.4, INK) end
			o:m(q * 5.3, 1, 5, .5, 2.4, 1.6, PAL.a1venj) o:m(q * 5.3, 3.6, 2.4, .5, 1.6, 1.4, PAL.a1venj) o:m(q * 1.2, -5.1, 6.6 + (poz == 1 and .8 or 0), .7, .4, .6, INK)
		end
	elseif kto == 3 then -- papuga: skrzydła na boki, dziób i wielkie policzki
		local u = poz == 1 and 1.4 or 0
		o:m(0, 0, 1, 10.2, 9.4, 7.5, PAL.a1tur) o:m(0, -4.8, 1.2, 9, .5, 3.2, PAL.a1turj)
		for q = -1, 1, 2 do kr(o, q * 3.8, -4.2, 2 - u * .3, 3.4 + u, 3 + u * .8, poz == 1 and PAL.a1pys or PAL.a1turj) end
		if poz == 1 then o:m(0, -6, 3.2, 3.6, 3, 2.6, ZL) o:m(0, -7.6, 3.6, 2.2, .4, 1.8, INK) else o:at(0, -.5, .58, 0, 1, 24):m(0, -1.4, -2.2, 3.4, 3.4, 2.4, ZL) o:m(0, -5.6, 2, 2.4, 1.6, 1.6, ZC) end
		oczy(2.9, -5, 5.6, 2.4, PAL.a1mag)
		for i = -1, 1 do o:at(i * .2, .1, .9, 0, 1, -14, i * 18):m(0, 0, 0, 1.6, 1.2, 3.4 - abs(i), i == 0 and PAL.a1mag or ZL) end
		local f = poz == 1 and -24 or poz == 2 and 26 or poz == 3 and 34 or 6
		for q = -1, 1, 2 do local s = o:at(q * .5, .15, .62, 0, 1, 0, q * f) s:m(q * 3.2, 0, -1.8, 6.4, 1.6, 3.2, PAL.a1tur) s:m(q * 4.6, 0, -3.4, 5.4, 1.4, 1.8, PAL.a1mag) s:m(q * 6.6, 0, -1.6, 2.6, 1.3, 3.6, ZL) for n = 0, 2 do s:m(q * (2.6 + n * 1.9), 0, -5 + n * .3, 1.2, 1.2, 1.8, n % 2 == 0 and PAL.a1turj or PAL.a1pys) end end
	else -- byk: rogi, kółko w nosie i kamienne stopy
		o:m(0, 0, 1, 10.4, 9.6, 7.5, PAL.a1mag) o:m(0, -5.2, 1.4, 6.8, 1.8, 3.8, PAL.a1pys) for q = -1, 1, 2 do o:m(q * 1.7, -6.3, 3, 1.2, .5, 1.3, INK) end
		o:m(0, -6.5, .9, 2.6, .6, .7, ZL) for q = -1, 1, 2 do o:m(q * 1.2, -6.5, 1.4, .7, .6, 1.4, ZL) end
		oczy(3.1, -5, 5.7, 2.5, PAL.a1czr) o:m(0, -4.9, 6.8, 2, .5, 1.6, PAL.a1magj)
		for q = -1, 1, 2 do o:m(q * 6.2, .4, 6.2, 2.6, 2.2, 2.2, KRE) o:m(q * 7.2, .4, 8, 1.7, 1.8, 2.4, KRE) o:m(q * 7.2, .4, 10.2, 1, 1.1, 1.2, PAP) o:m(q * 5.4, 2.6, 4.4, 1.6, 2, 1.6, PAL.a1magj)
			o:m(q * (poz == 1 and 4.6 or 3.4), -4.6, 0, 3.6, 4.6, 1.5, KA) for n = -1, 1 do o:m(q * (poz == 1 and 4.6 or 3.4) + n * 1.1, -6.8, 0, .9, .7, 1, KC) end end
		if poz == 1 then for q = -1, 1, 2 do o:m(q * 2.6, -7.2, 3, 1.4, 1.4, 1.2, PAP) o:m(q * 3.8, -7.8, 3.6, 1, 1, .9, PAP) end end
	end
	if poz == 3 then o:m(-3, 3.4, 9.3, 5, 3, .8, PAL.a1mch) o:m(3, -1, 9.3, 3, 4, .7, PAL.a1trawj) end
	return R.duszek(o, { prog = .5 })
end
function B.POC.a1pest(f) local o = R.model(f * 45, 1.3) local b = o:at(0, 0, .3, 0, 1, 90) b:m(0, 0, -1.4, 2, 1.5, 2.8, PAL.a1czr) b:m(0, 0, 1.2, 1.2, 1, .9, KRE) return R.duszek(o, { prog = .55 }) end
function B.POC.a1dym(f) local o = R.model(f * 22, 1.4) local s = ({ 2.6, 3.2, 3, 2.4 })[f % 4 + 1] kr(o, 0, 0, 0, s, s * .8, PAP) o:m(.6, .5, s * .6, s * .5, s * .5, s * .5, PAL.niebj) return R.duszek(o, { prog = .5 }) end
for g = 1, 4 do B.POC["a1leci" .. g] = function(f) return B.glowa(f * 90 + 45, g, 2) end end

B.T.a1toto = { n = "TOTEM TOTO", hp = 540000, bije = 2.25, exp = 210, zl = { 440, 560 }, r = 1.7, wys = 9.6, pas = 12, prog = 30, hoj = 8, od = 32, odr = .01, panc = 34, boss = true, dud = true, kol = { KA, KC, ZL, PAL.a1tur, PAL.a1mag } }
B.STANY = { "a1tklap", "a1tpluj", "a1tdmuch", "a1ttup", "a1twyb", "a1tkrzyk", "a1twir", "a1tprze", "a1tskok", "a1tsap", "a1tglowa" }
local ZA = { "a1tklap", "a1tpluj", "a1tdmuch", "a1ttup" }
local TALIA = {
	{ "a1tglowa", "a1tglowa", "a1tglowa", "a1tkrzyk", "a1tprze" },
	{ "a1tglowa", "a1tglowa", "a1tglowa", "a1tglowa", "a1tkrzyk", "a1tprze", "a1twir" },
	{ "a1tglowa", "a1tglowa", "a1tkrzyk", "a1twir", "a1twir", "a1tskok" },
}
local GRUZ = { KA, KC, KJ, PAL.a1gli }
-- wirujące głowy: w którą stronę zatrzyma się i-ta głowa (szesnastki koła od kierunku słupa); kiedy staje i kiedy wszystkie strzelają
local function strona(w, i) return i == 1 and 0 or ((w.fazaB or 1) * 5 + i * i * 3 + i * 4) % 16 * 22.5 end
local STAJE, STRZAL = function(i) return .55 + i * .24 end, 2.25
-- przeprowadzka: kiedy i-ta głowa od góry ląduje na nowym miejscu, i jak daleko ono jest
local LAD, DAL = function(i) return .5 + i * .56 end, 6.6
local WYB = 1.05 -- ile leci wybita głowa
local G_, Be_

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_, Be_ = G, Be
	local stan, napis = Na.stan, Na.napis
	local cMA, cZL, cTU = O.c(PAL.a1mag), O.c(ZL), O.c(PAL.a1turj)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	function A.a1tglowa(w) stan(w, ZA[glowy(w)[1]]) end
	-- jaguar: rozdziawia paszczę i kłapie, za każdym razem doskakując bliżej
	function A.a1tklap(w, dt, dx, dy, d, fa)
		local n, co = 1 + fa, .72 - fa * .05
		local k = w.t - .3 - w.kro * co
		if k < 0 or w.kro >= n then if w.kro < n then obrot(w, G.cel(w, dx, dy), 420 * dt) end
		else w.kro += 1 local ost = w.kro == n Be.stozek(w.x, w.y, w.rot, ost and 100 or 74, ost and 6.2 or 5.2, co * .8, sila(w, ost and 30 or 24, ost and 37 or 30), w, function() G.dzwiek("g_p2klask", .9, .8) G.dzwiek("uderzenie", .5, 1.2) G.wstrzas(ost and 5 or 3) local x, y = G.kier(w.rot) sypnij(w.x + x * 2.4, w.y + y * 2.4, 1, 10, { PAP, ZL, KC }, 7) end, { kolor = cMA }) end
		-- doskok w chwili kłapnięcia
		local e = (w.t - .3) % co if w.kro > 0 and w.t < .3 + n * co then if e > co * .62 then local x, y = G.kier(w.rot) idz(w, x, y, 7.5, dt) w.z = sin((e / co - .62) / .38 * pi) * .5 else w.z = 0 end end
		if w.t > .3 + n * co + .55 then w.z = 0 stan(w, "stoi") w.odp = .25 end
	end
	-- żaba: pluje pestkami w wachlarz, a drugi wachlarz leci w przerwy pierwszego
	function A.a1tpluj(w, dt, dx, dy, d, fa)
		local n = 1 + fa if w.kro < n then obrot(w, G.cel(w, dx, dy), 300 * dt) end
		if w.kro < n and w.t > .5 + w.kro * .5 then
			w.kro += 1 local ile = w.kro % 2 == 1 and 5 or 6 G.dzwiek("g_slina", .9, 1.1 + w.kro * .1) G.dzwiek("g_p3prad", .3, 1.6)
			for i = 1, ile do local a = w.rot + (i - (ile + 1) / 2) * 17 local x, y = G.kier(a) table.insert(poc, { typ = "a1pest", x = w.x + x * 1.9, y = w.y + y * 1.9, z = .9, vx = x * 10.5, vy = y * 10.5, t = 0, dl = 1.7, dmg = sila(w, 17, 22), kto = w, r = .75, po = function(X, Y) sypnij(X, Y, .4, 4, { PAL.a1czr, KRE }, 5) end }) end
		end
		if w.t > .5 + n * .5 + .5 then stan(w, "stoi") w.odp = .3 end
	end
	-- papuga: nabiera powietrza i puszcza kółka dymu; w środku kółka jest bezpiecznie
	function A.a1tdmuch(w, dt, dx, dy, d, fa, m)
		local n = 1 + fa if w.kro < n then obrot(w, G.cel(w, dx, dy), 200 * dt) end
		if w.kro == 0 and not m.info3 then m.info3 = true napis(G, "STAND INSIDE THE RING!", PAL.a1turj, 2.4) end
		if w.kro < n and w.t > .7 + w.kro * .7 then
			w.kro += 1 G.dzwiek("g_wiatr", .9, 1.2 + w.kro * .1) G.dzwiek("g_p4para", .7, 1.1) local x, y = G.kier(w.rot) local v = 7 + fa * .6
			for i = 0, 13 do local a = i * pi / 7 local u, q = cos(a), sin(a) table.insert(poc, { typ = "a1dym", x = w.x + x * 2.6 + u * .7, y = w.y + y * 2.6 + q * .7, z = .5, vx = x * v + u * 1.75, vy = y * v + q * 1.75, t = i * .01, dl = 2.3, dmg = sila(w, 19, 24), kto = w, r = .62 }) end
		end
		if w.t > .7 + n * .7 + .5 then stan(w, "stoi") w.odp = .3 end
	end
	-- byk: trzy podskoki w miejscu, po każdym rozchodzi się krąg; ostatni jest podwójny
	function A.a1ttup(w, dt, dx, dy, d, fa)
		local n, co = fa > 1 and 4 or 3, .78 - fa * .06
		local k = floor((w.t - .35) / co)
		if w.t < .35 then w.z = 0 elseif k < n then local e = ((w.t - .35) % co) / co w.z = sin(e * pi) * 2.2 else w.z = 0 end
		if k >= 0 and k < n and w.kro == k then
			w.kro = k + 1 local ost = k == n - 1 local s = min(1.7, max(0, d - 2) / 2) local X, Y = G.wolne(w.x + dx / max(d, .1) * s, w.y + dy / max(d, .1) * s) w.hx, w.hy, w.cx, w.cy = w.x, w.y, X, Y
			Be.strefa(X, Y, 3, co, sila(w, ost and 28 or 24, ost and 35 or 30), w, function(a, b)
				G.wstrzas(ost and 8 or 5) G.dzwiek("wielkie", .8, 1.1 + k * .05) G.dzwiek("g_p5stuk", .8, .7) sypnij(a, b, 2.2, 18, GRUZ, 8)
				Be.fala(a, b, 3, 12, 8.5, sila(w, 17, 22), w, { kolor = cMA }) if ost then Be.fala(a, b, 1, 12, 6, sila(w, 17, 22), w, { kolor = cMA }) end
			end, cMA)
		end
		if w.cx and k >= 0 and k < n then local e = min(1, ((w.t - .35) % co) / co) w.x, w.y = w.hx + (w.cx - w.hx) * e, w.hy + (w.cy - w.hy) * e end
		if k >= n and w.t > .35 + n * co + .7 then w.cx = nil stan(w, "stoi") w.odp = .3 end
	end
	-- wszystkie głowy naraz: każda w swoją stronę, potem obrót o pół kąta i jeszcze raz w przerwy
	function A.a1tkrzyk(w, dt, dx, dy, d, fa, m)
		local g = glowy(w) local n = #g if n < 2 then stan(w, "a1tskok") return end
		local raz = fa > 1 and 3 or 2 if w.t < .5 then obrot(w, G.cel(w, dx, dy), 300 * dt) end
		if w.kro < raz and w.t > .5 + w.kro * 1.15 then
			w.kro += 1 if w.kro > 1 then w.rot += 180 / n end
			for i = 0, n - 1 do Be.stozek(w.x, w.y, w.rot + i * 360 / n, n == 4 and 48 or n == 3 and 62 or 86, 13, .95, sila(w, 26, 33), w, i == 0 and function() G.wstrzas(6) G.dzwiek("g_lew", 1, .8) G.dzwiek("g_smiechM", .8, .7) G.dzwiek("g_gong", .6, 1.2) for j = 0, n - 1 do local x, y = G.kier(w.rot + j * 360 / n) for q = 1, 3 do sypnij(w.x + x * q * 3.4, w.y + y * q * 3.4, q * .7, 5, { PAP, ZL, PAL.a1turj }, 8) end end end or function() end, { kolor = cMA }) end
			if w.kro == 1 then G.dzwiek("g_wdech", 1, .7) end
		end
		if w.t > .5 + raz * 1.15 + .4 then stan(w, "stoi") w.odp = .4 end
	end
	-- wirujące głowy: kręcą się i po kolei stają; gdzie patrzą, tam pójdzie promień
	function A.a1twir(w, dt, dx, dy, d, fa, m)
		local n = #glowy(w) if n < 2 then stan(w, "a1tskok") return end
		if w.t < .7 then obrot(w, G.cel(w, dx, dy), 500 * dt) if w.kro == 0 and floor(w.t / .09) ~= m.tyk then m.tyk = floor(w.t / .09) G.dzwiek("g_p2pstryk", .3, 1.4) end end
		if w.kro < n and w.t > STAJE(w.kro + 1) then w.kro += 1 G.dzwiek("g_p4brzdek", .9, .8 + w.kro * .15) local dl = STRZAL - w.t local a = w.rot + strona(w, w.kro) Be.pas(w.x, w.y, a, 19, 1.2, dl, sila(w, 28, 35), w, function() local x, y = G.kier(a) for q = 1, 6 do sypnij(w.x + x * q * 3, w.y + y * q * 3, .6, 4, { ZL, PAP, PAL.a1turj }, 6) end end, { kolor = cZL }) end
		if w.kro == n and w.t > STRZAL then w.kro = n + 1 G.wstrzas(8) G.dzwiek("g_p5laser", 1, .8) G.dzwiek("g_gong", .7, 1.2) end
		if w.t > STRZAL + .7 then m.wirN = (m.wirN or 0) + 1 if fa > 2 and m.wirN % 2 == 1 then w.rot += 45 stan(w, "a1twir") else stan(w, "stoi") w.odp = .4 end end
	end
	-- przeprowadzka: głowy przeskakują jedna po drugiej na nowe miejsce, od góry; słup staje tam do góry nogami, więc bije już inna głowa
	function A.a1tprze(w, dt, dx, dy, d, fa, m)
		local g = glowy(w) local n = #g if n < 3 then stan(w, n < 2 and "a1tskok" or "a1tkrzyk") return end
		if w.t < .35 then obrot(w, G.cel(w, dx, dy), 700 * dt) return end
		if w.kro == 0 then
			w.kro = 1 for _, k in { 0, 30, -30, 60, -60, 90, -90, 180 } do local x, y = G.kier(w.rot + k) local ok = true for i = 1, 4 do if G.wysokie(w.x + x * DAL * i / 4, w.y + y * DAL * i / 4) or G.zajete(w.x + x * DAL * i / 4, w.y + y * DAL * i / 4) then ok = false end end if ok then w.rot += k m.pr = true break end end
			if not m.pr then stan(w, "a1tkrzyk") return end
			m.pr = nil local x, y = G.kier(w.rot) m.nx, m.ny = w.x + x * DAL, w.y + y * DAL G.dzwiek("g_p2chich", .8, .8)
		end
		if w.kro <= n and w.t > LAD(w.kro) - .5 then
			local k = w.kro w.kro += 1 G.dzwiek("g_p3smig", .6, .9 + k * .1)
			Be.strefa(m.nx, m.ny, k == 1 and 2.8 or 2.2, .5, sila(w, 26, 33), w, function(a, b) G.wstrzas(4 + k) G.dzwiek("uderzenie", .9, .6 + k * .1) G.dzwiek("g_kamien", .7, .8 + k * .1) sypnij(a, b, 1.8, 14, GRUZ, 7) Be.fala(a, b, 2, 7.5 + k, 8, sila(w, 16, 21), w, { kolor = cMA }) end, cMA)
		end
		if w.t > LAD(n) + .12 then
			local l = {} for i = n, 1, -1 do l[#l + 1] = g[i] end w.x, w.y, w.fazaB = m.nx, m.ny, NR[table.concat(l)] stan(w, "stoi") w.odp = .5
		end
	end
	-- ostatnia głowa skacze sama; po czterech skokach sapie
	function A.a1tskok(w, dt, dx, dy, d, fa, m)
		if #glowy(w) > 1 then stan(w, "a1tkrzyk") return end
		local n, co = 5, .62 local k = floor((w.t - .2) / co)
		if k >= 0 and k < n then
			if w.kro == k then
				w.kro = k + 1 local X, Y = G.za(w, co * .8) local a, b = X - w.x, Y - w.y local r = max(.1, sqrt(a * a + b * b)) local q = min(r, 7.5) / r w.hx, w.hy = w.x, w.y w.cx, w.cy = G.wolne(w.x + a * q, w.y + b * q) w.rot = G.kat(a, b) G.dzwiek("g_p1guma", .7, 1.1 + k * .06)
				Be.strefa(w.cx, w.cy, 2.5, co, sila(w, 25, 32), w, function(x, y) G.wstrzas(5) G.dzwiek("g_p5stuk", 1, .9) sypnij(x, y, 1.8, 14, GRUZ, 7) if k % 2 == 1 then Be.fala(x, y, 2, 7, 8, sila(w, 16, 21), w, { kolor = cMA }) end end, cMA)
			end
			local e = min(1, ((w.t - .2) - k * co) / co) if w.cx then w.x, w.y, w.z = w.hx + (w.cx - w.hx) * e, w.hy + (w.cy - w.hy) * e, sin(e * pi) * 2.8 end
		elseif k >= n then w.z, w.cx = 0, nil stan(w, "a1tsap") G.dzwiek("g_wdech", .9, 1.3) end
	end
	function A.a1tsap(w) if w.t > 1.5 then stan(w, "stoi") w.odp = .3 end end
	-- wybita głowa leci na górę słupa
	function A.a1twyb(w) w.z = 0 if w.kro == 0 and w.t > WYB then w.kro = 1 G.dzwiek("uderzenie", 1, .8) G.dzwiek("g_kamien", .8, 1.2) G.wstrzas(4) sypnij(w.x, w.y, 1.6, 12, GRUZ, 6, 5) Be.fala(w.x, w.y, 1.4, 6, 7, sila(w, 13, 17), w, { kolor = cMA }) end if w.t > WYB + .55 then stan(w, "stoi") w.odp = .2 end end

	local WOLNO = { stoi = true, idzie = true, a1tklap = true, a1tpluj = true, a1tdmuch = true, a1ttup = true, a1tsap = true }
	RU.a1toto = Na.boss({ N = N, A = A, TALIA = TALIA, rykT = 1.2, ogl = 2.6, faza = true, blisko = { a1tglowa = 11 },
		zawsze = function(w, dt, dx, dy, d, fa, m)
			if gosc() or w.pod or w.hp <= 0 then return end
			local g = glowy(w) if not w.fazaB then w.fazaB = 1 g = UK[1] end
			local ile = w.hp > w.mhp * .75 and 4 or w.hp > w.mhp * .5 and 3 or w.hp > w.mhp * .25 and 2 or 1
			if not WOLNO[w.stan] then if w.stan == "oglusz" then m.hp0 = w.hp end return end
			m.hp0 = max(m.hp0 or w.hp, w.hp)
			if #g > ile then -- odpada na dobre
				local l = table.clone(g) local k = table.remove(l, 1) w.fazaB, m.hp0, m.tal = NR[table.concat(l)], w.hp, nil Na.posprzataj(Be, w)
				local a = G.kat(-dx, -dy) + los(-40, 40) local x, y = G.kier(a) table.insert(poc, { typ = "a1leci" .. k, x = w.x, y = w.y, z = 1, X0 = w.x, Y0 = w.y, X = w.x + x * 15, Y = w.y + y * 15, r = 0, t = 0, dl = 1.3, kto = w, przez = true, po = function(X, Y) sypnij(X, Y, 1.6, 26, GRUZ, 8) G.dzwiek("rozpad", .8, .9) G.wstrzas(5) end })
				G.dzwiek("rozbicie", 1, .8) G.dzwiek("g_wycie", .7, 1.4) G.wstrzas(8) sypnij(w.x, w.y, 2, 24, GRUZ, 9) napis(G, #l == 1 and "ONE HEAD LEFT!" or "HEADS OFF! " .. #l .. " TO GO", ZL, 2.2) w.z = 0 stan(w, "oglusz") w.ile = 2.6
			elseif #g > 1 and m.hp0 - w.hp > w.mhp * .07 then -- wybita na górę
				local l = table.clone(g) local k = table.remove(l, 1) l[#l + 1] = k w.fazaB, m.hp0 = NR[table.concat(l)], w.hp Na.posprzataj(Be, w)
				if not m.info then m.info = true napis(G, "BOTTOM HEAD OUT! NEW ONE UP", ZL, 2.4) end
				G.dzwiek("ciecie3", .8, .7) G.dzwiek("g_pop", 1, .7) G.wstrzas(4) sypnij(w.x, w.y, 1.6, 12, GRUZ, 8) w.z = 0 stan(w, "a1twyb")
			end
		end,
		czysc = function(w) Na.posprzataj(Be, w) end,
		ryk = function(w, fa, m) G.dzwiek("g_lew", 1.1, .7) G.dzwiek("g_gong", 1, .8) G.wstrzas(8) G.krag(w.x, w.y, 7, .6, cMA) sypnij(w.x, w.y, 3, 26, GRUZ, 9) end,
		idz = function(w, dt, dx, dy, d, r, fa, m)
			-- słup podskakuje, żeby iść
			if d > 3.6 then w.stan = "idzie" local x, y = G.kier(w.rot) local h = sin((w.t % .5) / .5 * pi) w.z = h * .55 idz(w, x, y, (3.4 + fa * .6) * (h > .15 and 1.3 or .1), dt) if floor(w.t / .5) ~= m.kr then m.kr = floor(w.t / .5) G.dzwiek("g_p5krok", .5, .8) G.wstrzas(1.2) end else w.stan, w.z = "stoi", 0 end
		end })
end

-- ---------- rysowanie: dolna głowa jest obrazkiem potwora, resztę dokłada hak duszki ----------
local function poza(w, i, n, czas)
	local st, t = w.stan, w.t
	if st == "oglusz" or st == "a1tsap" then return 2 elseif st == "a1twyb" then return i == n and 2 or 0
	elseif st == "a1tkrzyk" or st == "ryczy" then return t > .3 and 1 or 0
	elseif st == "a1twir" then return t > STRZAL - .25 and 1 or 0
	elseif st == "a1tprze" then return 1
	elseif i > 1 then return 0
	elseif st == "a1tklap" then local co = .72 - .05 * 2 local e = (t - .3) % co return (t < .3 or e < co * .72) and 1 or 0
	elseif st == "a1tpluj" then return t > .4 and 1 or 0 elseif st == "a1tdmuch" then return t > .25 and 1 or 0 elseif st == "a1ttup" or st == "a1tskok" then return 1 end
	return 0
end
-- kierunek głowy i jej miejsce względem słupa
local function gdzie(w, i, n, czas)
	local st, t = w.stan, w.t local x, y, z, rot = w.x, w.y, w.z + (i - 1) * WY, w.rot
	local chw = (st == "idzie" and .16 or st == "oglusz" and .2 or .05) * (i - 1) x += sin(czas * (st == "idzie" and 9 or 3) - i * .7) * chw * .5 y -= sin(czas * (st == "idzie" and 9 or 3) - i * .7) * chw * .5
	if st == "idzie" or st == "a1ttup" then z += max(0, sin(czas * 11 - i * .8)) * .1 * (i - 1) end
	if st == "a1tkrzyk" then rot += (i - 1) * 360 / n * Na.gl(t / .4)
	elseif st == "a1twir" then if t < STAJE(i) then rot = floor(czas * 26 + i * 5) % 16 * 22.5 else rot += strona(w, i) end
	elseif st == "ryczy" then rot += sin(czas * 30 + i * 2) * 14
	elseif st == "oglusz" then rot += sin(czas * 3 + i) * 30
	elseif st == "a1twyb" then
		if i == n then local e = Na.gl(min(1, t / WYB)) local x0, y0 = sin(math.rad(rot + 90)), -cos(math.rad(rot + 90)) local b = sin(e * pi) * 3.4 x += x0 * b y += y0 * b z = (i - 1) * WY * e + sin(e * pi) * 3 rot += t * 900 else z += WY * max(0, 1 - (t / .3) ^ 2) end
	elseif st == "a1tprze" and t > .35 then
		local k = n - i + 1 local kon = LAD(k) local fx, fy = sin(math.rad(rot)), -cos(math.rad(rot))
		if t > kon - .5 then local e = min(1, (t - kon + .5) / .5) x += fx * DAL * e y += fy * DAL * e z = (i - 1) * WY + ((k - 1) * WY - (i - 1) * WY) * e + sin(e * pi) * 2.6 end
	end
	return x, y, z, rot
end
function B.kamyk() local o = R.model(0, 1) o:m(0, 0, 0, 1, 1, .6, KA) return R.duszek(o, { prog = .5 }) end
local function klucz(rot, g, p) local r = floor(rot / 22.5 + .5) % 16 return `a1tg{r}{g}{p}`, r * 22.5 end
function B.rysuj(w, duszek, czas, r)
	local g = glowy(w) local n = #g local x, y, z, rot = gdzie(w, 1, n, czas)
	if w.stan == "a1tprze" or w.stan == "scena" then return duszek("a1tgk", B.kamyk) end -- wtedy wszystkie głowy rysuje hak
	local p = poza(w, 1, n, czas) local k, kat = klucz(rot, g[1], p) return duszek(k, B.glowa, kat, g[1], p)
end
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	for _, w in G_.wrogowie do if w.typ == "a1toto" and w.hp > 0 and not w.ukr and (w.x - G_.kot.x) ^ 2 + (w.y - G_.kot.y) ^ 2 < 1600 then
		local g = glowy(w) local n = #g local bl = w.bl > 0 and 2 or nil
		if w.stan == "scena" then
			-- wejście: najpierw śpiący byk, potem po kolei spadają pozostałe
			for i = 1, n do local od = i == 1 and -9 or 1 + (i - 2) * .55 local e = w.t - od if e > 0 then local z = (i - 1) * WY + max(0, 1 - e / .3) * 9 local p = w.t > 2.9 and 0 or 3 local k, kat = klucz(45 + (i == n and w.t < 2.7 and 90 or 0), g[i], p) dodaj(duszek(k, B.glowa, kat, g[i], p), { x = w.x, y = w.y }, z) end end
		else
			for i = w.stan == "a1tprze" and 1 or 2, n do local x, y, z, rot = gdzie(w, i, n, czas) local p = poza(w, i, n, czas) local k, kat = klucz(rot, g[i], p) dodaj(duszek(k, B.glowa, kat, g[i], p), { x = x + i * .004, y = y + i * .004 }, z, bl) end
		end
	end end
end
function B.zadania(d) for r = 0, 15 do for g = 1, 4 do for p = 0, 2 do d(`a1tg{r}{g}{p}`, B.glowa, r * 22.5, g, p) end end end for g = 1, 4 do d(`a1tg2{g}3`, B.glowa, 45, g, 3) d(`a1tg6{g}3`, B.glowa, 135, g, 3) end end

-- ---------- wejście: na placu śpi jedna głowa, z koron spadają kolejne, ostatnia krzywo ----------
B.SCENKI.a1toto = { dl = 4.6, im = 3, f = function(w, t, N)
	local G = N.G w.rot, w.z = 45, 0
	if t < 3 then
		w.stan, w.t = "scena", t
		for i = 0, 2 do if t > 1.3 + i * .55 and N.raz("spad" .. i) then G.dzwiek("uderzenie", 1, .7 + i * .12) G.dzwiek("g_kamien", .9, .8 + i * .1) G.wstrzas(6) N.pyl(w.x, w.y, 2.2, 16, GRUZ, 7, 1 + i * 2) end end
		if t > .3 and N.raz("spi") then G.dzwiek("g_wdech", .6, .6) end
		if t > 2.7 and N.raz("skret") then G.dzwiek("g_zebatka", .8, 1.2) end
	else N.ryk(w, "ryk", 3) if N.raz("gong") then G.dzwiek("g_gong", 1, .8) G.dzwiek("g_lew", 1, .8) end end
end }
-- ---------- koniec: ostatnia głowa kręci się coraz szybciej i wkręca się w ziemię jak śruba ----------
B.SMIERC.a1toto = { dl = 4, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.tar, w.pod = nil, nil
	if N.raz("bok") then w.bokS = (G.kot.x + G.kot.y - w.sx - w.sy) > 0 and -1 or 1 end
	local s = w.bokS * 2.6 * min(1, max(0, t - .3)) w.x, w.y = w.sx + s, w.sy + s
	w.stan, w.t = "oglusz", 0
	if t < 1.6 then w.z = abs(sin(t * 6)) * max(0, .8 - t * .5) w.rot = 45 + sin(t * 5) * 40 + max(0, t - .7) ^ 2 * 500 if N.raz(floor(t / .26)) then G.dzwiek("g_p5stuk", .6, 1.3 - t * .2) end
	elseif t < 2.9 then
		local e = (t - 1.6) / 1.3 w.rot += 24 + e * 22 w.z = -e * e * 2.9
		if N.raz(floor(t / .1)) then G.dzwiek("g_turla", .5, .8 + e) G.wstrzas(2 + e * 4) N.pyl(w.x, w.y, 1.9, 9, GRUZ, 8) end
	else w.bez = true w.z = -3 if N.raz("pop") then G.dzwiek("g_pop", 1.2, .7) G.dzwiek("wybuch", .5, 1.5) G.wstrzas(6) N.pyl(w.x, w.y, 1.4, 34, { KA, KC, ZL, PAL.a1mag, PAL.a1tur }, 11, 1) end if t > 3.4 and N.raz("gong") then G.dzwiek("g_gong", .7, 1.6) end end
end }

B.GLOSY = { P = {}, B = { a1toto = { ryczy = { "g_lew", 1, .7 }, scena = { "g_wdech", .6, .6 }, a1tklap = { "g_kruk", .8, .7 }, a1tpluj = { "g_zaba", 1, .7 }, a1tdmuch = { "g_p2ptak", 1, .7 }, a1ttup = { "g_byk", 1, .8 }, a1tkrzyk = { "g_smiechM", 1, .7 }, a1twir = { "g_p5buczy", .5, 1.4 }, a1tprze = { "g_p2chich", 1, .8 }, a1tskok = { "g_smiechK", .8, .8 }, a1tsap = { "g_wdech", .8, 1.2 }, oglusz = { "g_wycie", .8, 1 } } } }
return B
