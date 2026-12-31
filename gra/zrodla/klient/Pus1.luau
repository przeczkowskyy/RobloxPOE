--!native
--!optimize 2
-- Kraina pustyni 1: WHISPERING DUNES, złote wydmy w samo południe. Skoczek pustynny, krzak-kula bilardowa, rekin piaskowy (sama płetwa), niecierpliwy sęp, jaszczurka z balonem zamiast nerwów, skorpion, który lubi się przytulać, i lejek mrówkolwa.
-- Boss (czerw) mieszka w Pus1b.luau (walka) i Pus1c.luau (wygląd), rzeczy krainy w Pus1r.luau, dźwięki w Pus1g.luau, układ planszy w UkladPus1.luau, obraz planszy robi narzedzia/las/mapa_pus1.py.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Pus1b)
local Rz = require(script.Parent.Pus1r) -- skrzynie, krata, murek, schowki, kot z zadaniem, znajdźka, otoczenie
local L = {}
L.UKLAD = require(script.Parent.UkladPus1)
L.N, L.MO, L.MAPA = "WHISPERING DUNES", 3.7, "p1wydma"
L.WAGA = { 2.7, 2 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local PIA, PIJ, PIC, CIE = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac, PAL.p1cien
local KO, KC = PAL.p1kosc, PAL.p1koscc
local PL, PLC = PAL.p1plat, PAL.p1platc
local g = Random.new()
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function walec(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end
local function krag(o, r, n, f) for i = 0, n - 1 do local a = i / n * 2 * pi + .3 o:m(cos(a) * r, sin(a) * r, 0, r * .6, r * .6, 1 + (i * 3 + (f or 0)) % 4 * .5, i % 2 == 0 and PIA or PIC) end end

-- ---------- wygląd potworów (0,1 klocka, przód patrzy na -y) ----------
-- skoczek: wielkie uszy, wielkie stopy, oczy po trzech kawach. f: 0-3 stoi i drży, 4 przysiada, 5-6 w locie, 7-8 tyłem kopie piach, 9-10 dyszy z językiem
function L.skoczek(rot, f)
	local o = R.model(rot, 1.45)
	local c, cj, u = PAL.pterakc, PAL.pkosc, PAL.roz
	local lot, kop, dysz = f == 5 or f == 6, f == 7 or f == 8, f > 8
	local z = f == 4 and -1.2 or lot and 1.6 or dysz and f % 2 * .4 or ({ 0, .3, .5, .3 })[f % 4 + 1]
	for q = -1, 1, 2 do
		if kop then o:at(q * .22, .26, f == 7 and .14 or .34, 0, 1, f == 7 and -30 or -74):m(0, 0, -1, 2.2, 1.6, 6.6, cj)
		elseif lot then o:at(q * .22, .2, .3, 0, 1, f == 5 and -130 or -40):m(0, 0, 0, 1.9, 1.7, 6.8, cj)
		else o:m(q * 2.4, -1.6, 0, 2.2, 6.6, 1.2, cj) o:m(q * 2.5, 1.6, .8, 2.2, 3.4, 3.4 + min(0, z), c) end
	end
	local b = o:at(0, 0, (3 + z) * .1, 0, 1, kop and 34 or lot and (f == 5 and -14 or 20) or f == 4 and 18 or 6)
	b:m(0, .4, 0, 5.6, 5.6, 5, c) b:m(0, -2.2, .2, 4, 1.2, 4, cj) b:m(0, .8, 4.4, 4.2, 4.4, .8, c)
	for q = -1, 1, 2 do b:m(q * 1.6, -3, 2.2, 1, 2, 1, cj) end
	-- ogon z kitką jak pędzel
	local t = b:at(0, .3, .1, 0, 1, lot and -70 or -52 + (f % 4) * 4) for i = 0, 2 do t:m(0, 0, i * 2.4, 1 - i * .1, 1, 2.6, c) t = t:at(0, 0, 0, 0, 1, -7) end t:m(0, 0, 7, 2.2, 2.2, 2, PAP) t:m(0, 0, 8.8, 1.4, 1.4, 1.2, INK)
	local h = b:at(0, -.16, .46, 0, 1, (kop and -40 or 0) - 6)
	h:m(0, 0, 0, 5.8, 4.8, 4.6, c) h:m(0, -2.6, .1, 3.2, 1.6, 2, cj) h:m(0, -3.6, 1.2, 1, .6, .8, u)
	for q = -1, 1, 2 do
		h:m(q * 1.7, -2.4, 1.6, 2.4, .7, 2.6, PAP) h:m(q * 1.7 + (f % 2 * .5 - .25), -2.9, 2.2, .8, .3, .9, INK) h:m(q * 1.7, -2.5, .9, 2.4, .5, .6, PAL.fioletc) -- podkrążone oczy
		local e = h:at(q * .18, .06, .42, 0, 1, lot and -34 or -6 + f % 2 * 5, q * 16) e:m(q * .6, 0, 0, 2.8, 1, 6.6, c) e:m(q * .6, -.6, .8, 1.7, .4, 5, u)
	end
	if dysz then h:m(0, -3.6, -1.2, 1.4, .5, 2, PAL.czerj) end
	return R.duszek(o, { prog = .45 })
end
-- krzak: kula z suchych gałęzi z oczami w środku. f: 0-7 obrót w toczeniu, 8-9 buja się w miejscu i mierzy, 10-11 rozplótł się i leży
function L.krzak(rot, f)
	local o = R.model(rot, 1.65)
	local a_, b_, c_ = PAL.ppien, PAL.p1cienc, PAL.pskala
	if f > 9 then
		krag(o, 6, 6)
		for i = 0, 8 do local a = i * .7 o:at(cos(a) * .4, sin(a) * .4, 0, i * 40, 1, 60 + i % 3 * 10):m(0, 0, 0, 1.1, 1.1, 6 + i % 3 * 2, i % 2 == 0 and a_ or b_) end
		o:m(0, 0, 0, 7, 6.4, 3 + f % 2 * .3, b_) for q = -1, 1, 2 do o:m(q * 1.9, -3.4, 1.6, 2.6, .5, 2.4, PAP) for e = -1, 1, 2 do o:at(q * .19, -.38, .28, 0, 1, 0, e * 45):m(0, 0, -1.1, .5, .3, 2.2, INK) end end
		return R.duszek(o, { prog = .45 })
	end
	local kat = f < 8 and f * 45 or (f == 8 and -16 or 16)
	local b = o:at(0, 0, .62, 0, 1, kat)
	for i = 0, 5 do local c = b:at(0, 0, 0, i * 60, 1, i * 34) c:m(0, 0, -5.8, 2, 2, 11.6, i % 2 == 0 and a_ or b_) c:m(0, 5.2, -3.4, 5.4, 1.2, 6.8, i % 3 == 0 and c_ or a_) c:m(0, -5.2, -3, 4.6, 1.2, 6, b_) end
	b:m(0, 0, -4.4, 8, 8, 8.8, b_) b:m(0, 0, -3, 10, 7, 6, a_) b:m(0, 0, -3, 7, 10, 6, a_)
	for i = 0, 7 do local a = i * .785 b:m(cos(a) * 5.6, (i % 3 - 1) * 3, sin(a) * 5.6, 1, 2.6, 1, i % 2 == 0 and c_ or a_) end
	-- oczy świecą z ciemnej dziury
	b:m(0, -5, -1.8, 7, 1, 4, INK) for q = -1, 1, 2 do b:m(q * 1.8, -5.6, -.6, 1.9, .4, 1.9, PAL.blyskj) b:at(q * .18, -.59, .16, 0, 1, 0, q * 22):m(0, 0, 0, 2.6, .4, .8, INK) end
	return R.duszek(o, { prog = .55 })
end
-- rekin: 0-3 sama płetwa sunie, 4-6 wyskakuje z paszczą, 7-8 rzuca się na piasku
function L.rekin(rot, f)
	local o = R.model(rot, 1.75)
	local c, cj, cc = PAL.stal, PAL.stalj, PAL.niebc
	if f < 4 then
		for i = 0, 4 do for q = -1, 1, 2 do o:m(q * (1.8 + i * .8), 1 + i * 2.6 + (f + i) % 2 * .6, 0, 2, 2.4, 1.2 - i * .16, (i + f) % 2 == 0 and PIJ or PIC) end end
		o:m(0, -2.4, 0, 4.4, 4, 1.4, PIC) o:m(0, -4.4, 0, 2.4, 2, .8, PIJ) local k = ({ -7, 0, 7, 0 })[f + 1]
		local p = o:at(0, .1, 0, k) p:m(0, 1.2, 0, 2.2, 8, 3.4, c) p:m(0, 2.2, 3.4, 2, 6, 2.6, c) p:m(0, 3.2, 6, 1.7, 4.4, 2.4, c) p:m(0, 4.2, 8.4, 1.4, 2.8, 2, cj) p:m(0, 5, 10.4, 1.1, 1.6, 1.2, cj) p:m(0, -2.2, 1, 2.4, 1.4, 1.6, cc) p:m(0, 5, 3.6, 2.3, 1.4, 1.2, PAP) p:m(0, 1, 4.4, 2.3, 2.6, .8, PAP) p:m(0, 1, 3.4, 2.3, .8, 2.8, PAP) -- plaster na krzyż
		o:m(0, 9, 0, 1.4, 2.8, 4 + f % 2 * .5, c) o:m(0, 9.8, 4, 1.2, 1.6, 1.2, cj)
		return R.duszek(o, { prog = .45 })
	end
	local lezy = f > 6
	local b = o:at(0, 0, lezy and .1 or .5, lezy and (f == 7 and 10 or -10) or 0, 1, f == 4 and -46 or f == 5 and -8 or f == 6 and 34 or 0, lezy and (f == 7 and 76 or 96) or 0)
	if lezy then krag(o, 7, 7, f) end
	b:m(0, 0, 0, 6, 9, 5.4, c) b:m(0, 0, -.4, 5, 8, 1.4, PAP) b:m(0, 5.6, .8, 4, 4, 3.8, c) b:m(0, 8.4, 1.4, 2.2, 3.4, 2.4, c)
	local og = b:at(0, 1, .24, lezy and (f == 7 and 24 or -24) or 0) og:m(0, .4, -2.8, 1.2, 2, 8, c) og:m(0, 1.2, 3.8, 1, 1.8, 2.4, cj) og:m(0, 1.2, -4, 1, 1.8, 1.8, cj)
	b:m(0, .6, 5, 1.4, 4.4, 2.4, c) b:m(0, 1.6, 7.2, 1.2, 2.6, 2, cj) for q = -1, 1, 2 do b:at(q * .3, 0, .1, q * -20, 1, 0, q * 100):m(0, 0, 0, 1, 2.8, 4.6, cc) end
	b:m(0, -5.6, 2.2, 5.4, 4, 3.4, c) b:m(0, -8, 3, 3.6, 2, 2.2, c) b:m(0, -9.2, 3.4, 1.8, .8, 1.4, cj)
	-- paszcza: przy locie szeroko, na ziemi kłapie
	local s = b:at(0, -.36, .2, 0, 1, f == 5 and 40 or lezy and 14 or 26) s:m(0, -2, -1, 4.6, 5, 1.2, PAP) for i = -1, 1 do s:m(i * 1.5, -4, .1, .9, .8, 1.2, PAP) end s:m(0, -1.6, .1, 3.4, 4, .4, PAL.czerj)
	for i = -2, 2 do b:m(i * 1.1, -7.4 + abs(i) * .5, 1.2, .8, .8, 1.3, PAP) end
	for q = -1, 1, 2 do b:m(q * 2.8, -5.6, 3.8, .5, 1.6, 1.6, PAP) b:m(q * 3.1, -5.8, 4, .3, .8, .9, INK) for i = 0, 1 do b:m(q * 3.05, -2.6 + i * 1.2, 1.4, .3, .5, 2.4, cc) end end
	return R.duszek(o, { prog = .5 })
end
-- sęp w śliniaku, z widelcem w szponie. f: 0-3 leci, 4 puszcza kość, 5-6 siedzi i dłubie w kości, 7-8 stoi
function L.sep(rot, f)
	local o = R.model(rot, 1.6)
	local c, cj, l = PAL.pindygo, PAL.pindygoj, PAL.czerj
	local leci = f < 5
	local b = o:at(0, 0, leci and .3 or .42, 0, 1, leci and 26 or f < 7 and 30 or 8)
	b:m(0, .6, 0, 5.4, 6, 5.6, c) b:m(0, 4, .6, 4.4, 3.4, 2, cj) b:m(0, 5.8, .8, 5.4, 1.4, 1, c)
	-- śliniak w kratkę
	b:m(0, -2.7, .6, 4.2, .6, 4.4, PAP) for i = -1, 1, 2 do b:m(i * 1.2, -3.1, i == 1 and 1.2 or 2.8, 1.4, .3, 1.4, PAL.czer) end
	for q = -1, 1, 2 do
		if leci then
			local s = ({ 30, -4, -34, -4 })[f % 4 + 1]
			local w = b:at(q * .24, .08, .44, q * -8, 1, 0, -q * s) w:m(q * 3.4, 0, 0, 6.6, 5, 1.1, c) w:m(q * 8, .4, .1, 4, 5.6, .9, cj) for i = 0, 2 do w:m(q * 10.4, -1.4 + i * 1.9, .1, 2.6, 1.1, .8, c) end
			o:m(q * 1.4, 1, .6, 1, 1, 2.6, PAL.zlotoc)
		else b:m(q * 3, .6, .6, 1.2, 5.6, 5, cj) b:m(q * 3.1, 3.4, 0, 1, 2.6, 3.4, c) o:m(q * 1.5, 0, 0, 1.1, 1.1, 4.6, PAL.zlotoc) o:m(q * 1.6, -1, 0, 2, 3, .8, PAL.zlotoc) end
	end
	walec(b, 0, -1.4, 5.2, 6, 1.6, PAP) -- biała kryza
	local je = f == 5 or f == 6
	local s = b:at(0, -.18, .62, 0, 1, je and 50 + f % 2 * 22 or leci and 14 or -6) s:m(0, 0, 0, 1.8, 1.8, 3.4, l)
	local h = s:at(0, 0, .32, 0, 1, je and 10 or -10) h:m(0, -.6, 0, 3.6, 4, 3.4, l) h:m(0, -3.6, .6, 1.8, 2.8, 1.6, PAL.zloto) h:m(0, -4.9, -.4, 1.2, .9, 1.8, PAL.zlotoc)
	for q = -1, 1, 2 do h:m(q * 1.4, -2.4, 1.5, 1.4, .6, 1.4, PAP) h:m(q * 1.4, -2.8, 1.6, .7, .3, .8, INK) h:m(q * 1.4, -2.7, 2.7, 1.9, .5, .7, INK) end for i = 0, 2 do h:m(0, .2 + i * .6, 3.3, .5, .5, 1.4 - i * .3, c) end
	if je then krag(o, 6, 5) o:m(0, -7, .6, 1.6, 5.4, 1.4, KO) for e = -1, 1, 2 do o:m(e * .9, -9.6, .4, 1.4, 1.4, 1.8, KO) end
	elseif leci and f ~= 4 then o:m(0, 1, -.6, 5.4, 1.2, 1.2, KO) for e = -1, 1, 2 do o:m(e * 2.8, 1, -.9, 1.4, 1.9, 1.7, KO) end end
	return R.duszek(o, { prog = .45 })
end
-- jaszczurka: 0-3 stoi, 4-11 idzie, 12-14 nadyma się, 15 puff, 16-17 sflaczała
function L.jaszczur(rot, f)
	local o = R.model(rot, 1.6)
	local c, cj, br = PAL.pturkus, PAL.pturkusj, PAL.krem
	local idz, flak = f > 3 and f < 12, f > 15
	local k = f == 12 and 1.14 or f == 13 and 1.36 or f == 14 and 1.62 or f == 15 and 1.2 or flak and .86 or 1
	local fa = idz and (f - 4) / 8 * 2 * pi or 0
	for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local r = idz and sin(fa + (q * p > 0 and 0 or pi)) or 0 o:m(q * (3.6 * k + .4), p * 2.6 - r * 1.8, max(0, r), 2.2, 3, flak and 1 or 1.6, c) end
	local z = flak and .2 or 1.2 + (k - 1) * 2
	local b = o:at(0, 0, z * .1, idz and sin(fa) * 5 or 0)
	local W, H = 6.4 * k, (flak and 2.6 or 5) * k
	for _, q in OSM do b:m(0, .6, 0, W * 1.25 * q[1], W * 1.3 * q[2], H, c) end b:m(0, .6, -.3, W * .9, W, 1, br) b:m(0, .6, H, W * .7, W * .8, .8, cj)
	b:m(0, -W * .6, .3, W * .7, .8, H * .7, br)
	-- kolce: leżą płasko, a gdy się nadyma, stają dęba
	local st = f > 11 and f < 15
	for i = 0, 8 do if f ~= 15 or i % 2 == 0 then
		local a = i * .698 local r = W * .58 local s = b:at(cos(a) * r * .1, (sin(a) * r + .6) * .1, H * .07, 0, 1, -sin(a) * (st and 48 or 80), cos(a) * (st and 48 or 80)) s:m(0, 0, 0, 1.3, 1.3, st and 3.6 or 2, KO) s:m(0, 0, st and 3.6 or 2, .7, .7, 1, PAP)
	end end
	for i = -1, 1 do b:m(0, i * 2 + .6, H + .6, 1.2, 1.2, st and 2.8 or 1.4, KO) end
	local h = b:at(0, -W * .062, H * .02, 0, 1, flak and 14 or st and -8 or 0)
	h:m(0, -2.4, 0, 5.4, 5, 3.6, c) h:m(0, -4.8, .2, 4.2, 1.4, 2.4, c) h:m(0, -2.6, -.4, 4.6, 5, .9, br) h:m(0, -5.6, .9, 3.4, .4, .6, INK) if st then for q = -1, 1, 2 do h:m(q * 2.9, -3.4, .4, 1.8, 2.6, 2.4, PAL.p1kwiat) end end
	for q = -1, 1, 2 do h:m(q * 2, -3, 3.2, 2.2, 2.2, 1.9, cj) h:m(q * 2, -4.2, 3.4, 1.6, .5, 1.4, PAP) if flak then h:m(q * 2, -4.5, 3.6, 1.6, .3, .5, INK) else h:m(q * (st and 1.7 or 2), -4.5, 3.6, .8, .3, 1, INK) end end
	if flak then h:m(1, -6.4, .2, 1.2, 2.6, .5, PAL.czerj) end
	local t = b:at(0, W * .068, .1, idz and -sin(fa) * 16 or 0) for i = 0, 3 do t:m(0, 1, 0, 3.4 - i * .8, 2.6, 2.4 - i * .5, i % 2 == 0 and c or cj) t = t:at(0, .22, 0, i * 6) end
	return R.duszek(o, { prog = .45 })
end
-- skorpion: szczypce szeroko rozłożone do uścisku. an: stoi 4, idzie 8, lapie 2 (0 otwarte, 1 ścisk), kluje 3 (0-1 ogon w górze, 2 wbity)
function L.skorpion(rot, an, f)
	local o = R.model(rot, 1.75)
	local c, cj, cc = PAL.ppurpura, PAL.fiolet, PAL.fioletc
	local fa = an == "idzie" and f / 8 * 2 * pi or 0
	local bob = an == "idzie" and abs(sin(fa)) * .5 or an == "stoi" and ({ 0, .2, .4, .2 })[f + 1] or 0
	for i = -1, 1 do for q = -1, 1, 2 do local r = an == "idzie" and sin(fa + i * 2 + (q > 0 and pi or 0)) or 0 local n = o:at(q * .28, i * .24 + r * .1, .2, q * i * -14, 1, 0, q * 58) n:m(0, 0, 0, 1.2, 1.3, 3.6, cc) o:m(q * 6, i * 3 + r * 1.2, max(0, r) * .8, 1.2, 1.2, 2.6, c) end end
	local b = o:at(0, 0, (2 + bob) * .1)
	b:m(0, 0, 0, 6.2, 7.6, 3, c) b:m(0, .2, 3, 5, 6.4, .8, cj) for i = -1, 1 do b:m(0, i * 2.2, 3.7, 5.4, .7, .4, cc) end
	b:m(0, -4.4, .2, 5.2, 2.4, 2.8, c) for q = -1, 1, 2 do b:m(q * 1.4, -5.4, 2.2, 2, .8, 2.2, PAP) b:m(q * 1.2, -5.9, 2.4, 1, .3, 1.2, INK) end b:m(0, -5.8, .9, 2.4, .3, .5, INK) for q = -1, 1, 2 do b:m(q * 1.2, -5.8, 1.3, .5, .3, .5, INK) end -- uśmiech od serca
	for q = -1, 1, 2 do b:m(q * 2.6, -5.2, 1.2, 1, .5, .9, PAL.roz) end
	-- ramiona do przytulania
	local sc = an == "lapie" and f == 1
	for q = -1, 1, 2 do
		local r = b:at(q * .3, -.36, .12, q * (sc and 40 or an == "lapie" and -14 or -2 + bob * 6)) r:m(q * 1.4, -1.6, 0, 1.8, 4, 1.8, cc)
		local s = r:at(q * .16, -.36, 0, q * (sc and 22 or 16)) s:m(0, -1.6, -.4, 3.8, 4, 3, c) s:m(0, -1.6, 2.4, 2.8, 3, .7, cj)
		s:at(-q * .12, -.34, 0, q * (sc and 4 or 18)):m(0, -1.4, 0, 1.3, 3.4, 2.2, c) s:at(q * .12, -.34, 0, -q * (sc and 4 or 18)):m(0, -1.4, 0, 1.3, 3.6, 2.2, cj)
	end
	-- ogon łukiem nad głową, na końcu żądło
	local k = an == "kluje" and (f == 2 and 1 or -1) or 0
	local t = b:at(0, .36, .2, 0, 1, k == 1 and -6 or k == -1 and -40 or -30)
	for i = 0, 4 do t:m(0, 0, 0, 2.8 - i * .28, 2.6 - i * .24, 3, i % 2 == 0 and c or cj) t = t:at(0, 0, .27, an == "stoi" and (f - 1.5) * .6 or 0, 1, k == 1 and 38 or k == -1 and 19 + f * 2 or 27) end
	t:m(0, 0, 0, 3, 3, 2.8, PAL.p1kwiat) t:m(0, 0, 2.8, 1.6, 1.6, 1.6, KO) t:m(0, 0, 4.4, .8, .8, 1.6, PAP)
	return R.duszek(o, { prog = .5 })
end
-- lejek: krąg osuwającego się piasku, w środku szczęki i para oczu; f = 0..3, z = 2 gdy już słaby, w_ = wciąga
function L.lejek(f, z, w_)
	local o = R.model(20, 1.7)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 11.4, sin(a) * 11.4, 0, 6, 6, 2.4 + (i * 5 + f) % 4 * .5, i % 3 == 0 and PIJ or i % 3 == 1 and PIA or PIC) end
	for i = 0, 9 do local a = i * pi / 5 + f * (w_ and .15 or .05) o:m(cos(a) * 8, sin(a) * 8, 0, 4.4, 4.4, 1.5, i % 2 == 0 and PIC or CIE) end
	walec(o, 0, 0, 0, 14, .8, PAL.p1cienc) walec(o, 0, 0, .7, 9, .3, INK)
	local e = w_ and f % 2 * 26 or 12 + ({ 0, 3, 6, 3 })[f + 1]
	walec(o, 0, 1.4, .8, 7, 3.4, PAL.pterakc) walec(o, 0, 1.4, 4, 5.4, 1, PAL.pterak)
	for q = -1, 1, 2 do
		o:m(q * 1.7, -1.6, 3, 2, .8, 2.2, PAP) o:m(q * 1.5, -2.1, 3.3, 1, .3, 1.2, INK) o:at(q * .17, -.2, .56, 0, 1, 0, q * 24):m(0, 0, 0, 2.8, .8, .8, INK)
		-- szczęki jak dwa sierpy
		local s = o:at(q * .26, -.2, .14, q * -e) s:m(q * 1, -2, 0, 2.2, 4.4, 2, PLC) s:m(q * .8, -5, .1, 2, 3.4, 1.8, PLC) s:m(-q * .3, -7.2, .2, 1.7, 2.4, 1.6, PL) s:m(-q * 1.2, -8.6, .3, 1.4, 1.4, 1.3, PAP) s:m(-q * .4, -3.6, .3, 1.4, 1.2, 1.3, PAP)
	end
	-- resztki poprzednich gości
	o:at(.9, .8, .2, 30):m(0, 0, 0, 5, 1.1, 1, KO) if z == 1 then o:at(-1, .5, .2, -50):m(0, 0, 0, 1.2, 1.4, 5, PAL.ppien) o:m(-10, 5, 6, 5, .6, 3, PAL.czer) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- pociski ----------
L.POC = {}
for k, f in Bo.POC do L.POC[k] = f end
function L.POC.p1spada(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .4, 0, 1, f * 30) b:m(0, 0, -.8, 1.6, 6.4, 1.6, KO) for q = -1, 1, 2 do for e = -1, 1, 2 do b:m(e * 1, q * 3.6, -1, 1.9, 2, 2, KO) end end return R.duszek(o, { prog = .6 }) end
function L.POC.p1kolec(f) local o = R.model(f * 45, 1.9) local b = o:at(0, 0, .5, 0, 1, f % 2 == 0 and 70 or 110) b:m(0, 0, -3, 1.8, 1.8, 4, KO) b:m(0, 0, 1, 1.1, 1.1, 2.4, PAP) b:m(0, 0, -4, 2.6, 2.6, 1.2, PAL.pturkus) return R.duszek(o, { prog = .6 }) end

-- ---------- liczby ----------
L.T = {
	p1skoczek = { n = "JITTERY JERBOA", hp = 76, exp = 39, zl = { 10, 17 }, r = .6, wys = 1.9, pas = 3, prog = 7, hoj = 1, od = 24, go = 42, re = .15, glos = { "pisk", .5, 1.8 }, kol = { PAL.pterakc, PAL.pkosc, PAL.roz } },
	p1krzak = { n = "BOWLING BUSH", hp = 165, exp = 60, zl = { 15, 24 }, r = .95, wys = 2, pas = 3.2, prog = 9, hoj = 1, od = 22, go = 44, re = .3, glos = { "drewno", .5, 1.2 }, odr = .5, panc = 15, kol = { PAL.ppien, PAL.p1cienc, PAL.pskala } },
	p1rekin = { n = "JUST A FIN", hp = 235, exp = 76, zl = { 17, 30 }, r = 1, wys = 2, pas = 3.4, prog = 11, hoj = 2, od = 22, go = 42, re = .25, glos = { "cialo", .6, .8 }, odr = .3, panc = 20, kol = { PAL.stal, PAL.stalj, PIA } },
	p1sep = { n = "IMPATIENT VULTURE", hp = 170, exp = 66, zl = { 16, 26 }, r = .9, wys = 2.2, pas = 3.6, prog = 9, hoj = 1, od = 24, go = 46, re = .2, glos = { "pisk", .6, .5 }, odr = .6, kol = { PAL.pindygo, PAL.pindygoj, PAP } },
	p1jaszczur = { n = "TOUCHY LIZARD", hp = 215, exp = 72, zl = { 17, 28 }, r = .95, wys = 1.7, pas = 2.8, prog = 10, hoj = 1, od = 20, go = 40, re = .35, glos = { "pisk", .5, .7 }, odr = .4, panc = 25, kol = { PAL.pturkus, PAL.pturkusj, KO } },
	p1skorpion = { n = "HUGGY SCORPION", hp = 400, exp = 97, zl = { 24, 38 }, r = 1.2, wys = 2.6, pas = 4, prog = 13, hoj = 2, od = 18, go = 40, re = .4, glos = { "cialo", .7, .7 }, odr = .1, panc = 30, zyw = 10, kol = { PAL.ppurpura, PAL.fiolet, PAL.p1kwiat } },
	p1lejek = { n = "HUNGRY HOLE", hp = 590, exp = 120, zl = { 33, 52 }, r = 1.35, wys = 1.6, pas = 3, prog = 99, hoj = 2, od = 17, go = 24, re = 0, odr = 0, stoi = true, dud = true, rodzi = "p1skoczek", kon = "HOLE FILLED IN", kol = { PIA, PIC, PAL.pterakc, KO } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "p1hop", "p1odwraca", "p1kopie", "p1dyszy", "p1buja", "p1toczy", "p1rozpl", "p1krazy", "p1podpl", "p1skacze", "p1rzuca", "p1kolko", "p1laduje", "p1siedzi", "p1dmie", "p1flak", "p1lapie", "p1kluje", "p1utkn", "p1ciagnie" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	r = "p1skoczek p1skoczek p1skoczek p1skoczek", p = "p1krzak p1krzak", b = "p1rekin p1rekin", o = "p1sep p1sep",
	s = "p1jaszczur p1jaszczur", e = "p1skorpion p1skoczek", f = "p1jaszczur p1sep p1skoczek", g = "p1skorpion p1krzak p1krzak", N = "p1lejek",
}
L.BOSS, L.WEJ, L.SCENKI, L.SMIERC = "p1czerw", "someone is walking on his ceiling again", { p1czerw = Bo.SCENKA }, { p1czerw = Bo.PADA }
L.RADA = "Hide under his jump, leave the ring by the gap, and feed him a boom cactus when he inhales."

-- ---------- ruch ----------
L.RU = Bo.RU
local RU = L.RU
local G_, kot_, Be_ = nil, nil, nil
local function widac(x, y) return require(script.Parent.Kampania).widziane(x, y) end
function L.start(N)
	Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	G_, kot_, Be_ = G, kot, Be
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local PYL = { PIA, PIJ, PIC, CIE }
	local GAL = { PAL.ppien, PAL.p1cienc, PAL.pskala }
	local cP = R.u32(R.hx(PIC))
	local function jedz(w, v, dt) local x, y = w.x, w.y G.rusz(w, w.sx * v * dt, w.sy * v * dt) w.faza += dt * v * 1.5 return abs(w.x - x) < abs(w.sx) * v * dt * .4, abs(w.y - y) < abs(w.sy) * v * dt * .4 end

	-- skoczek: zygzak z susów, a pod nosem kotka odwraca się tyłem i kopie piachem w oczy
	function RU.p1skoczek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1hop" then
			local e = min(1, w.t / .3)
			w.z = sin(e * pi) * 1.3
			jedz(w, 11, dt)
			if e >= 1 then w.z = 0 nowyStan(w, "stoi") w.prz = los(.05, .16) sypnij(w.x, w.y, .4, 2, PYL, 3) end
		elseif w.stan == "p1odwraca" then
			if not w.bum then
				w.bum = true w.kier = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) w.rot = w.kier + 180
				Be.stozek(w.x, w.y, w.kier, 30, 4.6, .55, sila(w, 10, 14), w, function(X, Y)
					local u, v = G.kier(w.kier) for i = 1, 3 do sypnij(X + u * i * 1.2, Y + v * i * 1.2, .4 + i * .3, 5, PYL, 6) end G.dzwiek("szur", .7, 1.4)
				end, { ef = "lep", kolor = cP, od = .5 })
				G.dzwiek("pisk", .35, 2)
			end
			if w.t > .52 then w.bum = nil nowyStan(w, "p1kopie") end
		elseif w.stan == "p1kopie" then if w.t > .3 then nowyStan(w, "p1dyszy") end
		elseif w.stan == "p1dyszy" then if w.t > 1.1 then nowyStan(w, "stoi") w.odp = los(.7, 1.6) w.prz = 0 end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .9)) - dt) w.prz = max(0, (w.prz or los(0, .3)) - dt)
			obrot(w, G.cel(w, dx, dy), 700 * dt)
			if d < 3.7 and w.odp <= 0 then w.bum = nil nowyStan(w, "p1odwraca") return end
			if w.prz <= 0 then
				w.zig = -(w.zig or (g:NextInteger(0, 1) * 2 - 1))
				local a = G.cel(w, dx, dy) + w.zig * (d < 3 and 105 or los(38, 58)) w.sx, w.sy = G.kier(a) w.rot = a nowyStan(w, "p1hop")
			end
		else w.z = 0 return true end
	end

	-- krzak: buja się, rusza i odbija od skał jak bila; po czterech bandach się rozplata
	function RU.p1krzak(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1buja" then
			if w.t < .45 then obrot(w, G.kat(dx + G.zx(w, .5), dy + G.zy(w, .5)), 400 * dt)
			elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 13, 1.05, .5, 0, w) G.dzwiek("drewno", .5, .8) end
			if g:NextNumber() < dt * 12 then sypnij(w.x, w.y, .6, 1, GAL, 3) end
			if w.t > .95 then w.bum = nil nowyStan(w, "p1toczy") w.sx, w.sy = G.kier(w.rot) w.band, w.traf = 0, 0 G.dzwiek("przewrot", .7, 1.1) end
		elseif w.stan == "p1toczy" then
			local v = 13 + w.band * 1.2
			local bx, by = jedz(w, v, dt)
			if not widac(w.x + w.sx * 1.2, w.y) then bx = true end if not widac(w.x, w.y + w.sy * 1.2) then by = true end
			w.traf = max(0, w.traf - dt)
			if g:NextNumber() < dt * 22 then G.kostka(w.x, w.y, .2, PYL[g:NextInteger(1, 4)], 3) end
			if w.t > .08 and (bx or by) then
				if bx then w.sx = -w.sx end if by then w.sy = -w.sy end
				G.rusz(w, w.sx * .3, w.sy * .3)
				w.band += 1 w.t = .01 w.rot = G.kat(w.sx, w.sy) sypnij(w.x, w.y, .7, 8, GAL, 5) G.dzwiek("uderzenie", .5, 1.5)
			end
			if w.traf <= 0 and d < w.r + .75 then w.traf = 1 G.boli(sila(w, 17, 22), w.sx, w.sy, 13, w) end
			w.lacz = (w.lacz or 0) + dt
			if w.band >= 4 or w.lacz > 4.2 then w.lacz = nil nowyStan(w, "p1rozpl") sypnij(w.x, w.y, 1, 14, GAL, 6) G.dzwiek("drewno", .7, .6) end
		elseif w.stan == "p1rozpl" then if w.t > 2 then nowyStan(w, "stoi") w.odp = los(.5, 1.2) sypnij(w.x, w.y, .6, 5, GAL, 3) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.1, .8)) - dt)
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 and d < 12 then w.bum = nil nowyStan(w, "p1buja") return end
			if d > 5 then w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt) else w.stan = "stoi" end
		else return true end
	end

	-- rekin: pod piaskiem krąży dookoła, potem podpływa i wyskakuje; na wierzchu nie umie się ruszyć
	function RU.p1rekin(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1krazy" then
			w.pod = true
			local a = math.atan2(-dy, -dx) + (w.obr or 1) * .8 local r = 5.4
			local x, y = kot.x + cos(a) * r - w.x, kot.y + sin(a) * r - w.y
			obrot(w, G.kat(x, y), 500 * dt) gonKota(w, x, y, 9.4, dt)
			if g:NextNumber() < dt * 12 then G.kostka(w.x, w.y, .1, PYL[g:NextInteger(1, 4)], 3) end
			if w.t > w.ile then nowyStan(w, "p1podpl") w.bum = nil end
		elseif w.stan == "p1podpl" then
			w.pod = true
			if not w.bum then
				w.bum = true w.cx, w.cy = G.wolne(kot.x + G.zx(w, .7), kot.y + G.zy(w, .7)) w.x0, w.y0 = w.x, w.y w.rot = G.kat(w.cx - w.x, w.cy - w.y)
				Be.strefa(w.cx, w.cy, 2.3, .8, sila(w, 23, 29), w, function(X, Y) sypnij(X, Y, 1.6, 18, PYL, 8) G.dzwiek("wielkie", .6, 1.4) G.wstrzas(3) end)
				G.dzwiek("szur", .8, .8)
			end
			local e = min(1, w.t / .78) w.x, w.y = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e
			if w.t > .8 then w.bum, w.pod = nil, nil nowyStan(w, "p1skacze") w.sx, w.sy = G.kier(w.rot) end
		elseif w.stan == "p1skacze" then
			local e = min(1, w.t / .6) w.z = sin(e * pi) * 2.6 jedz(w, 5, dt)
			if e >= 1 then w.z = 0 nowyStan(w, "p1rzuca") sypnij(w.x, w.y, 1.2, 12, PYL, 5) G.dzwiek("cialo", .8, .8) end
		elseif w.stan == "p1rzuca" then
			if g:NextNumber() < dt * 8 then sypnij(w.x, w.y, .9, 1, PYL, 4) end
			if w.t > 2.4 then nowyStan(w, "p1krazy") w.ile = los(1.8, 3) w.obr = g:NextInteger(0, 1) * 2 - 1 sypnij(w.x, w.y, 1, 9, PYL, 5) G.dzwiek("szur", .6, 1) end
		elseif gon then nowyStan(w, "p1krazy") w.ile = los(1, 2.2) w.obr = g:NextInteger(0, 1) * 2 - 1
		else w.pod = nil return true end
	end

	-- sęp: kółka nad głową i trzy kości z góry, a potem musi usiąść, bo mu burczy w brzuchu
	function RU.p1sep(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1kolko" then
			w.z = min(2.3, w.z + dt * 4)
			local a = math.atan2(-dy, -dx) + (w.obr or 1) * .9
			local x, y = kot.x + cos(a) * 4.4 - w.x, kot.y + sin(a) * 4.4 - w.y
			obrot(w, G.kat(x, y), 420 * dt) gonKota(w, x, y, 8, dt)
			w.ileS = w.ileS or 0
			if w.t > .9 + w.ileS * 1.05 and d < 9 then
				w.ileS += 1 w.rzut = .25
				local X, Y = kot.x + G.zx(w, .8), kot.y + G.zy(w, .8)
				Be.strefa(X, Y, 1.45, .8, sila(w, 15, 20), w, function(u, v) sypnij(u, v, .8, 8, { KO, KC, PIA }, 5) G.dzwiek("drewno", .6, 1.5) end)
				table.insert(poc, { typ = "p1spada", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8 }) G.dzwiek("rzut", .4, 1.4)
			end
			w.rzut = max(0, (w.rzut or 0) - dt)
			if w.ileS >= 3 and w.t > 4.2 then w.ileS = nil nowyStan(w, "p1laduje") G.dzwiek("pisk", .5, .45) end
		elseif w.stan == "p1laduje" then w.z = max(0, w.z - dt * 5) if w.z <= 0 then nowyStan(w, "p1siedzi") sypnij(w.x, w.y, .6, 5, PYL, 3) end
		elseif w.stan == "p1siedzi" then if w.t > 2.6 then nowyStan(w, "p1kolko") w.obr = -(w.obr or 1) end
		elseif gon then
			obrot(w, G.cel(w, dx, dy), 400 * dt)
			if d < 8 then nowyStan(w, "p1kolko") w.obr = g:NextInteger(0, 1) * 2 - 1 else w.z = min(1.6, w.z + dt * 3) w.stan = "idzie" gonKota(w, dx, dy, 7, dt) end
		else w.z = max(0, w.z - dt * 4) return true end
	end

	-- jaszczurka: obraża się, puchnie i wystrzela kolce dookoła dwa razy, a potem lata jak puszczony balon
	function RU.p1jaszczur(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1dmie" then
			if not w.bum then w.bum = 0 G.dzwiek("wezel", .5, 1.2) Be.strefa(w.x, w.y, 2.2, 1.05, sila(w, 15, 20), w, nil) end
			if w.bum < 2 and w.t > 1.05 + w.bum * .4 then
				w.bum += 1
				for i = 0, 8 do local a = i * 40 + w.bum * 20 + w.rot local u, v = G.kier(a) table.insert(poc, { typ = "p1kolec", x = w.x + u, y = w.y + v, z = .7, vx = u * 8.4, vy = v * 8.4, t = 0, dl = 1.15, r = .7, dmg = sila(w, 13, 17), kto = w }) end
				G.dzwiek("strzal", .6, 1.4) sypnij(w.x, w.y, .8, 6, { KO, PAL.pturkusj }, 5)
			end
			if w.t > 1.6 then w.bum = nil nowyStan(w, "p1flak") local a = G.kat(-dx, -dy) + los(-40, 40) w.sx, w.sy = G.kier(a) w.rot = a + 180 G.dzwiek("g_p1balon", .7, 1) end
		elseif w.stan == "p1flak" then
			if w.t < .7 then local a = G.kat(w.sx, w.sy) + sin(w.t * 22) * 60 local u, v = G.kier(a) G.rusz(w, u * 9 * dt, v * 9 * dt) w.z = abs(sin(w.t * 9)) * .9 w.rot = a + 180 else w.z = 0 end
			if w.t > 2.3 then nowyStan(w, "stoi") w.odp = los(.8, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or los(0, .7)) - dt)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if d < 3.6 and w.odp <= 0 then w.bum = nil nowyStan(w, "p1dmie") return end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end

	-- skorpion: przytula szczypcami i trzyma (przewrót uwalnia), a po chwili kłuje z góry; żądło zostaje w piasku
	function RU.p1skorpion(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p1lapie" then
			if not w.bum then
				w.bum = true w.rot = G.cel(w, dx, dy)
				Be.stozek(w.x, w.y, w.rot, 38, 3.9, .6, sila(w, 9, 13), w, function() G.dzwiek("drewno", .8, 1.4) G.wstrzas(1.5) end, { ef = "korzen" }) G.dzwiek("pisk", .5, .6)
			end
			if w.t < .55 and d > 2.4 then G.rusz(w, dx / d * 3 * dt, dy / d * 3 * dt) end
			if w.t > .85 then w.bum = nil nowyStan(w, "p1kluje") end
		elseif w.stan == "p1kluje" then
			if not w.bum then
				w.bum = true w.rot = G.cel(w, dx, dy)
				-- dalej niż sięga ogon nie ukłuje
				local r = min(d, 3.6) local u, v = G.kier(w.rot) local X, Y = w.x + u * r, w.y + v * r
				Be.strefa(X, Y, 1.9, .95, sila(w, 28, 34), w, function(x, y) sypnij(x, y, 1.2, 14, PYL, 7) G.dzwiek("rzmiecz", .7, .6) G.dzwiek("uderzenie", .8, .8) G.wstrzas(4) end, nil, "jad")
			end
			if w.t > .95 then w.bum = nil nowyStan(w, "p1utkn") end
		elseif w.stan == "p1utkn" then if w.t > 1.5 then nowyStan(w, "stoi") w.odp = los(.6, 1.2) sypnij(w.x, w.y, .6, 5, PYL, 4) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.1, .6)) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 240 * dt)
			if d < 3.2 and w.odp <= 0 and abs(r) < 50 then w.bum = nil nowyStan(w, "p1lapie") return end
			-- podchodzi bokiem, z otwartymi ramionami
			local s = sin(G.czas() * 1.6 + w.x) * .5
			if d > 2.4 then w.stan = "idzie" gonKota(w, dx - dy * s, dy + dx * s, 4.4, dt) else w.stan = "stoi" end
		end
	end

	-- lejek: na zmianę wypluwa skoczka i wciąga wszystko, co stoi za blisko
	function RU.p1lejek(w, dt, dx, dy, d, gon)
		if w.stan ~= "p1ciagnie" then N.gniazdo(w, dt, dx, dy, d, gon) end
		w.wc = max(0, (w.wc or 2) - dt)
		if w.stan == "p1ciagnie" then
			w.t += dt w.kx, w.ky = 0, 0
			if g:NextNumber() < dt * 26 then local a, r = los(0, 2 * pi), los(3, 8) G.kostka(w.x + cos(a) * r, w.y + sin(a) * r, .2, PYL[g:NextInteger(1, 4)], 2) end
			if w.t > 2.5 then nowyStan(w, "stoi") w.wc = los(3.6, 5) end
		elseif gon and d < 8.4 and w.wc <= 0 then
			nowyStan(w, "p1ciagnie") Be.ciag(w.x, w.y, 9, 5.6, 2.4, w) G.dzwiek("grzeb", .8, .5)
			Be.strefa(w.x, w.y, 2.9, 2.3, sila(w, 24, 30), w, function(X, Y) sypnij(X, Y, 1.8, 14, PYL, 7) G.dzwiek("drewno", 1, .7) G.wstrzas(3) end)
		end
	end
end
function L.zginal(w) if w.typ == "p1bum" then Bo.sciety(w) end end

-- ---------- który obrazek ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local f4, f8 = floor(czas * 4 + w.faza) % 4, floor(w.faza) % 8
	local f = f4
	if ty == "p1lejek" then
		local wc = st == "p1ciagnie" local z = w.hp < w.mhp * .5 and 2 or 1 f = floor(czas * (wc and 12 or w.drzy and w.drzy > 0 and 16 or 3)) % 4
		return duszek(`p1lejek{f}{z}{wc}`, L.lejek, f, z, wc)
	elseif ty == "p1skoczek" then
		f = st == "p1hop" and (t < .05 and 4 or t < .17 and 5 or 6) or st == "p1odwraca" and 4 or st == "p1kopie" and 7 + floor(t * 20) % 2 or st == "p1dyszy" and 9 + floor(t * 6) % 2 or st == "idzie" and 4 + f8 % 3 or floor(czas * 9 + w.x) % 4
		return duszek(`p1skoczek{r}{f}`, L.skoczek, r * 22.5, f)
	elseif ty == "p1krzak" then
		f = st == "p1toczy" and floor(w.faza * .8) % 8 or st == "idzie" and floor(w.faza * .6) % 8 or st == "p1rozpl" and 10 + floor(t * 4) % 2 or st == "p1buja" and 8 + floor(t * 12) % 2 or 8 + floor(czas * 1.2 + w.x) % 2
		return duszek(`p1krzak{r}{f}`, L.krzak, r * 22.5, f)
	elseif ty == "p1rekin" then
		f = st == "p1skacze" and (t < .18 and 4 or t < .42 and 5 or 6) or st == "p1rzuca" and 7 + floor(t * 7) % 2 or floor(czas * 6 + w.x) % 4
		return duszek(`p1rekin{r}{f}`, L.rekin, r * 22.5, f)
	elseif ty == "p1sep" then
		f = (w.z > .15 or st == "p1kolko" or st == "idzie") and ((w.rzut or 0) > 0 and 4 or floor(czas * 7 + w.x) % 4) or st == "p1siedzi" and 5 + floor(t * 5) % 2 or 7
		return duszek(`p1sep{r}{f}`, L.sep, r * 22.5, f)
	elseif ty == "p1jaszczur" then
		f = st == "idzie" and 4 + f8 or st == "p1dmie" and (t < .3 and 12 or t < .65 and 13 or t < 1.05 and 14 or t < 1.15 and 15 or t < 1.4 and 14 or 15) or st == "p1flak" and 16 + floor(t * 9) % 2 or f4
		return duszek(`p1jaszczur{r}{f}`, L.jaszczur, r * 22.5, f)
	end
	local an = "stoi"
	if st == "idzie" then an, f = "idzie", f8 elseif st == "p1lapie" then an, f = "lapie", t < .58 and 0 or 1 elseif st == "p1kluje" then an, f = "kluje", floor(t * 8) % 2 elseif st == "p1utkn" then an, f = "kluje", 2 end
	return duszek(`p1skorpion{an}{r}{f}`, L.skorpion, r * 22.5, an, f)
end
-- co policzyć zawczasu po wejściu do krainy
function L.zadania(l, duszek)
	for r = 0, 15 do
		for _, q in { { "skoczek", 10 }, { "krzak", 11 }, { "rekin", 8 }, { "sep", 7 }, { "jaszczur", 17 } } do for f = 0, q[2] do table.insert(l, function() duszek(`p1{q[1]}{r}{f}`, L[q[1]], r * 22.5, f) end) end end
		for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "lapie", 2 }, { "kluje", 3 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`p1skorpion{q[1]}{r}{f}`, L.skorpion, r * 22.5, q[1], f) end) end end
	end
	for f = 0, 3 do table.insert(l, function() duszek(`p1lejek{f}1false`, L.lejek, f, 1, false) end) end
	Bo.zadania(l, duszek)
end

-- ---------- przeszkody: ruchome piaski i gejzery ----------
-- te same miejsca są namalowane na planszy (mapa_pus1.py: PIACHY, GEJZERY); kratka układu na klocki świata
local function KR(i, j) return i * 4 + 2 - 80, 64 - j * 4 - 2 end
local PIACHY, GEJZERY = {}, {}
for _, q in { { 21.4, 24.6, 4.6 }, { 23.4, 27, 3.6 }, { 24, 18.2, 3.4 } } do local x, y = KR(q[1], q[2]) table.insert(PIACHY, { x = x, y = y, r = q[3] }) end
for i, q in { { 31.4, 15.4 }, { 34.4, 14.1 }, { 34.6, 16.2 }, { 32.6, 13.4 }, { 12.6, 8.2 }, { 16.6, 12 }, { 5, 11.6 }, { 22.4, 12 } } do local x, y = KR(q[1], q[2]) table.insert(GEJZERY, { x = x, y = y, od = i * 1.9 }) end
L.PIACHY, L.GEJZERY = PIACHY, GEJZERY
local OKR, DRZY, TRY = 6.2, 1.3, .55 -- gejzer: co ile sekund, ile drży przed wybuchem, ile tryska
local zeg, wpadl, lot, topi, lotW = 0, nil, nil, 0, {}
local function faza(q) return (zeg + q.od) % OKR end -- 0..OKR-DRZY-TRY spokój, potem drżenie, na końcu słup piasku
-- lot kotka wyrzuconego przez gejzer
local function krokLotu(dt)
	if not lot then return end
	lot.t += dt
	local e = lot.t / .62
	if e >= 1 or kot_.hp <= 0 or kot_.scena then kot_.zz = 0 lot = nil if G_ and e >= 1 then G_.dzwiek("krok", .8, .8) end return end
	kot_.zz = sin(e * pi) * 3.4 G_.rusz(kot_, lot.x * dt, lot.y * dt)
end
function L.krok(dt)
	if not G_ or not kot_ then return end
	zeg += dt
	krokLotu(dt) Bo.krok(dt)
	for i = #lotW, 1, -1 do local q = lotW[i] q.t += dt local e = q.t / .6 if e >= 1 or q.w.hp <= 0 then q.w.z = 0 table.remove(lotW, i) else q.w.z = sin(e * pi) * 2.8 end end
	local ja = G_.kot or kot_ -- kotek, którym steruje ten gracz
	-- ruchome piaski: kto wejdzie, zwalnia i osuwa się do środka; przewrót na chwilę uwalnia
	wpadl = nil
	if ja.hp > 0 and ja.zz < .3 and not ja.scena then
		for _, q in PIACHY do
			local x, y = q.x - ja.x, q.y - ja.y local d = sqrt(x * x + y * y)
			if d < q.r then
				wpadl = q
				if ja.anim ~= "zryw" then
					topi += dt
					-- im bliżej środka, tym mocniej ciągnie; idąc prosto na zewnątrz da się wyjść, tylko powoli
					if d > .3 then local v = (2.6 + 2.4 * (1 - d / q.r)) * dt G_.rusz(ja, x / d * v - (ja.vx or 0) * .35 * dt, y / d * v - (ja.vy or 0) * .35 * dt) end
					if g:NextNumber() < dt * 9 then G_.kostka(ja.x, ja.y, .1, g:NextNumber() < .5 and PIC or CIE, 2) end
					if topi > 2.4 and d < 1.4 then topi = 1.2 G_.boli(9 * L.MO, 0, 0, 0, nil) end
				else topi = 0 end
				break
			end
		end
	end
	if not wpadl then topi = max(0, topi - dt * 2) end
	-- gejzery
	for _, q in GEJZERY do
		local f = faza(q) local s = f - (OKR - DRZY - TRY)
		local blisko = (ja.x - q.x) ^ 2 + (ja.y - q.y) ^ 2 < 900
		if s > 0 and s < DRZY then q.gra = nil if blisko and g:NextNumber() < dt * 16 then G_.kostka(q.x + g:NextNumber(-1, 1), q.y + g:NextNumber(-1, 1), .1, PIC, 3) end
		elseif s >= DRZY and not q.gra then
			q.gra = true
			if blisko then G_.dzwiek("g_p1gejzer", .6, 1) for _ = 1, 18 do G_.kostka(q.x, q.y, g:NextNumber(.2, 3), g:NextNumber() < .5 and PIA or PIJ, 8) end end
			if ja.hp > 0 and ja.anim ~= "zryw" and ja.zz < .3 and not ja.scena and (ja.x - q.x) ^ 2 + (ja.y - q.y) ^ 2 < 3.4 then
				local x, y = ja.x - q.x, ja.y - q.y local d = max(.3, sqrt(x * x + y * y))
				G_.boli(11 * L.MO, 0, 0, 0, nil) lot = { t = 0, x = x / d * 5, y = y / d * 5 }
			end
			-- podrzuca też potwory (liczy gospodarz)
			if not (G_.gosc and G_.gosc()) then for _, w in G_.wrogowie do if w.hp > 0 and not w.pod and not w.ukr and w.z < .3 and not w.bt.boss and not w.bt.stoi and (w.x - q.x) ^ 2 + (w.y - q.y) ^ 2 < 4 then table.insert(lotW, { w = w, t = 0 }) end end end
		end
	end
end
local cPIC, cCIE, cJAS, cCIC = R.u32(R.hx(PIC)), R.u32(R.hx(CIE)), R.u32(R.hx(PIJ)), R.u32(R.hx(PAL.p1cienc))
local czP = 0
function L.podloga(ekran, O)
	if not G_ then return end
	czP = G_.czas()
	local kx, ky = kot_ and kot_.x or 0, kot_ and kot_.y or 0
	for _, q in PIACHY do if (q.x - kx) ^ 2 + (q.y - ky) ^ 2 < 900 and widac(q.x, q.y) then
		-- leniwy wir: łuki obracają się i schodzą do środka
		for k = 0, 3 do
			local ro = q.r * .95 * (1 - ((czP * .16 + k / 4) % 1))
			if ro > .5 then for i = 0, 2 do local a = math.rad(i * 120 + czP * 40 + k * 50) local X, Y = ekran(q.x + sin(a) * ro, q.y - cos(a) * ro) O.tor(X, Y, math.deg(a) + 98, -.25 - ro * .2, .25 + ro * .2, .17, 1, k % 2 == 0 and cCIE or cJAS) end end
		end
	end end
	for _, q in GEJZERY do if (q.x - kx) ^ 2 + (q.y - ky) ^ 2 < 900 and widac(q.x, q.y) then
		local s = faza(q) - (OKR - DRZY - TRY)
		if s > 0 and s < DRZY then local X, Y = ekran(q.x, q.y) O.krag(X, Y, 1.8, s / DRZY, cCIC) end
	end end
	Bo.podloga(ekran, O)
end
-- słup piasku z gejzeru; f = 0..3
local function slup(f)
	local o = R.model(20, 1.5)
	local h = ({ 16, 30, 34, 18 })[f + 1]
	for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * 5, sin(a) * 5, 0, 4, 4, 3 + (i + f) % 3 * 1.6, i % 2 == 0 and PIA or PIC) end
	walec(o, 0, 0, 0, 6.4, h * .4, PIC) walec(o, 0, 0, h * .4, 5, h * .35, PIA) walec(o, 0, 0, h * .75, 7, h * .16, PIJ) walec(o, 0, 0, h * .9, 4, 3, PIA)
	for i = 0, 5 do local a = i * 1.05 + f * .6 o:m(cos(a) * 6.4, sin(a) * 6.4, h * (.62 + i % 3 * .12), 2, 2, 2, i % 2 == 0 and PIJ or PIA) end
	return R.duszek(o, { prog = .6 })
end
local function drzenie(f) local o = R.model(f * 40, 1.5) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 4.4, sin(a) * 4.4, 0, 3.4, 3.4, .8 + (i + f) % 3, i % 2 == 0 and PIA or PIC) end o:m(0, 0, 0, 3.4, 3.4, 1.4 + f % 2, PIJ) return R.duszek(o, { prog = .6 }) end
-- nad wydmami wędrują drobne wiry piasku
local function wirek(f)
	local o = R.model(0, 1.15)
	for i = 0, 6 do local a = f * 1.05 + i * .8 walec(o, cos(a) * (.4 + i * .22), sin(a) * (.4 + i * .22), i * 2.3, 1.6 + i * 1.15, 1.3, i % 3 == 0 and PIC or i % 3 == 1 and PIJ or PAP) end
	for i = 0, 3 do local a = i * 1.57 - f * .7 o:m(cos(a) * 5, sin(a) * 5, 1 + i * 3.4, 1.4, 1.4, 1, PIJ) end
	return R.duszek(o, { prog = .8, cien = false })
end
function L.duszki(dodaj, duszek, czas)
	Bo.cialo(dodaj, duszek, czas)
	local kx, ky = kot_ and kot_.x or 0, kot_ and kot_.y or 0
	for _, q in GEJZERY do if (q.x - kx) ^ 2 + (q.y - ky) ^ 2 < 900 and widac(q.x, q.y) then
		local s = faza(q) - (OKR - DRZY - TRY)
		if s >= DRZY then local f = min(3, floor((s - DRZY) / TRY * 4)) dodaj(duszek("p1slup" .. f, slup, f), q, 0) elseif s > .3 then local f = floor(czas * 12) % 3 dodaj(duszek("p1drze" .. f, drzenie, f), q, 0) end
	end end
	-- dwa małe wiry piasku wędrują obok kotka
	for i = 0, 1 do
		local a0, b0 = floor(kx / 26 + .5), floor(ky / 26 + .5) local h = (a0 * 37 + b0 * 91 + i * 53) % 23
		local t = czas * .35 + h local x, y = a0 * 26 + cos(t + i * 3) * 8 + h - 11, b0 * 26 + sin(t * .8 + i) * 7
		if widac(x, y) and y > -30 and (x - 50) ^ 2 + (y - 38) ^ 2 > 700 then dodaj(duszek("p1wirek" .. floor(czas * 10) % 6, wirek, floor(czas * 10) % 6), { x = x, y = y }, 0) end
	end
end
function L.czysc() if lot and kot_ then kot_.zz = 0 end lot, wpadl, topi = nil, nil, 0 table.clear(lotW) end
-- ---------- losowa mapa poziomów 1 i 2 (trzeci poziom ma stałą planszę UkladPus1) ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 4, e = 3, f = 3, g = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
-- zmarszczki na piasku biegną tak samo jak grzbiety wydm
local function fala(x, y) return sin((x * .34 + y * .94) * .62 + 1.5 * sin((x * .94 - y * .34) * .13) + .9 * sin(x * .21)) end
L.KRAJ = {
	rozstaw = 4.1, prog = 3.3,
	zie = function(x, y, q)
		if q.sz < 1.5 and not q.r then return "p1ubite", 1 end
		if q.mokro then return "p1mok", 1 end
		if q.rd and q.rd > 10.6 and q.rd < 11.8 then return "p1cien", 1 end
		if q.rd and q.rd < 3 then return q.k == 1 and "pskala" or "pskalaj", 1 end
		local f = fala(x, y)
		return f > .72 and "p1wydmaj" or f > -.15 and "p1wydma" or f > -.7 and "ppiasek" or "p1wydmac", 0
	end,
	spod = function(x, y) return fala(x, y) < .3 and "p1wydmac" or "p1wydma" end,
	woda = { "p2woda", "p2woda", "p2wodaj" }, brzeg = { "trawka", .5, "kamyki", .2 },
	sciany = { { "glaz", 16, 6 }, { "beczulek", 12, 8 }, { "kaktus", 10, 9 }, { "opuncja", 8, 9 }, { "kolumna", 5, 16 } },
	luz = { { "trawka", 170, 1.2 }, { "kamyki", 80, 1.9 }, { "kostka", 46, 2.4 }, { "sucharek", 44, 2.6 } },
	jezioro = {},
	arena = { mur = { { "glaz", 5 } } },
	duza = { mur = { { "kolumna", 4 }, { "kolumnal", 1 }, { "dzban", 3 } }, luz = { { "kamyki", 10 } } },
	tematy = {
		{ tyl = { "zebra" }, mur = { { "czaszka", 1 }, { "kregoslup", 2 } }, luz = { { "kostka", 14 } } },
		{ mur = { { "kaktus", 5 }, { "beczulek", 4 }, { "opuncja", 3 } }, luz = { { "sucharek", 8 } } },
	},
}
for k, v in Rz do L[k] = v end
L.GLOSY = require(script.Parent.Pus1g)
return L
