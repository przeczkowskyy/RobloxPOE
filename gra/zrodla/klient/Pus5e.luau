--!native
--!optimize 2
-- Kraina pustyni 5, trzej strażnicy kryształów: SEKHMEOW (rubin), CROC MONSIEUR (szmaragd) i HORUSTLE (szafir). Wygląd, ataki i to, co po nich zostaje. Kryształy do bramy obsługuje Pus5f.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Pus5c)
local E = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, NOC, KOSC, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.pnoc, PAL.pkosc, PAL.blyskj
local kr = M.kr
local g = Random.new()

-- ---------- kryształy ----------
E.KR = { { typ = "p5rubin", n = "RUBY", c = PAL.czer, j = PAL.czerj, d = PAL.czerc }, { typ = "p5szmar", n = "EMERALD", c = PAL.ziel, j = PAL.zielj, d = PAL.zielc }, { typ = "p5szafir", n = "SAPPHIRE", c = PAL.nieb, j = PAL.niebj, d = PAL.niebc } }
-- oszlifowany kamień; o = gdzie, k = skala, f = 0..3 błysk
function E.kamien(o, i, f)
	local q = E.KR[i]
	for _, w in { { 0, 2.6, 1.6, q.d }, { 1.6, 5, 2, q.d }, { 3.4, 7, 3, q.c }, { 6.4, 6, 1.6, q.c }, { 8, 4.2, 1.2, q.j }, { 9.2, 2.6, .5, PAP } } do o:m(0, 0, w[1], w[2], w[2] * .8, w[3], w[4]) end
	o:m(-1.6, -2.7, 4, 1.2, .5, 2, f % 2 == 0 and PAP or q.j) o:m(1.9, -2.5, 6.4, 1.2, .5, 1, q.j)
	if f > 1 then o:m((f - 2) * 5 - 2, -3, 8 - (f - 2) * 4, .8, .5, 2.6, PAP) o:m((f - 2) * 5 - 2, -3, 8.9 - (f - 2) * 4, 2.6, .5, .8, PAP) end
end
function E.krysztal(i, f) local o = R.model(45, 1.5) E.kamien(o:at(0, 0, .5 + ({ 0, .1, .2, .1 })[f % 4 + 1]), i, f % 4) for q = 0, 5 do local a = q * pi / 3 + f * .25 o:m(cos(a) * 7, sin(a) * 7, .2, 1, 1, .6, E.KR[i].j) end return R.duszek(o, { prog = .5 }) end

-- ---------- RUBY: lwica ze słońcem na głowie ----------
local LW = { b = 1.35, c = PAL.buryb, cj = KOSC, cc = PAL.bialyp, sz = PAL.czer, pas = ZL, kol = PAL.czerc }
-- an: spi (siedzi jak posąg), stoi 4, idzie 8, szpon 4 (0-1 zamach, 2-3 krzyż), dysk 3 (0-1 unosi, 2 rzut), pusta 4 (bez dysku), sklad 2, skok 1, dyszy 2; zla = połowa życia
function E.lwica(rot, an, f, zla)
	local o = R.model(rot, 2)
	local pose = (an == "pusta" or an == "dyszy" or an == "szpon" or an == "dysk") and "stoi" or an
	LW.roz = an == "skok" and 44 or an == "szpon" and 18 or an == "sklad" and 24 or 0
	local z = an == "skok" and o:at(0, 0, .3, 0, 1, 34) or an == "sklad" and o:at(0, 0, -.12, 0, 1, 0) or o
	local b = M.cialo(z, LW, pose == "stoi" and "stoi" or pose, pose == "stoi" and f % 4 or f, an == "idzie" and 10 or an == "sklad" and 30 or an == "dyszy" and 26 or an == "szpon" and (f < 2 and -6 or 14) or 0, 38)
	local v = sin(f * pi / 2)
	local og = b:at(0, .34, 0, 0, 1, 40) og:m(0, 3, 0, 1.6, 6.4, 1.6, LW.c) og:m(v * 1, 7, 0, 3, 2.6, 2.6, PAL.czerc)
	-- naszyjnik z rubinami
	b:m(0, -3.4, 5.6, 5.4, 1, 3, ZL) for i = -1, 1 do b:m(i * 1.8, -4, 6 - (i == 0 and .8 or 0), 1.2, .5, 1.6, PAL.czer) end
	local h = b:at(0, -.04, .94, 0, 1.12, an == "dyszy" and 14 or an == "sklad" and -26 or an == "skok" and -30 or 2)
	-- grzywa z płomieni
	for i = 0, 8 do local a = (i - 4) * .42 h:at(sin(a) * .44, .08, .34 + cos(a) * .36, 0, 1, 0, a * 57):m(0, 0, -.6, 2.6, 3, (zla and 4 or 3) + (i + f) % 2, i % 2 == 0 and PAL.czerc or PAL.czer) end
	h:m(0, 0, 0, 7, 5.6, 6, LW.c) h:m(0, -3, .3, 4.4, 1.6, 2.8, LW.cj) h:m(0, -3.9, 2, 1.8, .6, 1.1, PAL.czerc) h:m(0, -3.6, -.4, 2.6, .8, .9, an == "dysk" and INK or LW.cj)
	for q = -1, 1, 2 do h:m(q * 2.7, .2, 5.8, 2, 1.6, 2, LW.c) h:m(q * 2.7, -.7, 6, 1, .4, 1.2, PAL.roz) h:m(q * 1.9, -2.9, 3, 1.8, .5, 1.2, INK) h:m(q * 1.7, -3.2, 3.2, 1, .4, .9, zla and PAL.czer or ZL) h:at(q * .2, -.31, .46, 0, 1, 0, q * 24):m(0, 0, 0, 2.6, .5, .7, LW.cc) h:m(q * 3, -2.9, 1.6, .5, .4, 2, INK) end
	h:m(0, 0, 6, 7.4, 6, 1, ZL) h:m(0, -3.2, 5.8, 1.6, .8, 2, PAL.czer)
	-- tarcza słońca z rubinem
	if an ~= "pusta" and not (an == "dysk" and f == 2) and an ~= "dyszy" then local w = an == "dysk" and h:at(0, 0, .3 + f * .16) or h E.slonce(w, 0, .4, 7, f) end
	-- ręce i szpony
	local function lapa(q, t, bk) local r = M.reka(b, LW, q, t, bk) for i = -1, 1 do r:m(i * .9, -.8, -2.2, .7, .9, 2, PAP) end return r end
	if an == "szpon" then lapa(-1, f < 2 and -150 or -44, f < 2 and -30 or 40) lapa(1, f < 2 and -150 or -44, f < 2 and 30 or -40) elseif an == "dysk" then lapa(-1, f < 2 and -168 or -60, 10) lapa(1, f < 2 and -168 or -80, -10) elseif an == "skok" then lapa(-1, -130, 6) lapa(1, -130, -6) elseif an == "sklad" then lapa(-1, -20, 10) lapa(1, -20, -10) elseif an == "dyszy" then lapa(-1, 14, 4) lapa(1, 14, -4) else local s = an == "idzie" and sin(f / 8 * 2 * pi) * 26 or 0 lapa(-1, -8 - s, 12) lapa(1, -8 + s, -12) end
	return R.duszek(o, { prog = .7, hatch = true })
end
function E.slonce(o, x, y, z, f) for _, q in { { 8, 4 }, { 4, 8 }, { 6.6, 6.6 } } do o:m(x, y, z + 4 - q[2] / 2, q[1], 1.6, q[2], ZL) o:m(x, y - .2, z + 4 - q[2] / 2 * .72, q[1] * .72, 1.7, q[2] * .72, PAL.czerj) end o:m(x, y - 1, z + 3, 2, .6, 2, f % 2 == 0 and PAP or BL) end
function E.p5tarcza(f) local o = R.model(f * 45, 1.9) local b = o:at(0, 0, .3, 0, 1, 90) E.slonce(b, 0, 0, -4, f) for i = 0, 5 do local a = i * pi / 3 + f * .6 b:at(cos(a) * .5, 0, sin(a) * .5, 0, 1, 0, -i * 60 - f * 34):m(0, 0, 0, 2.4, 1, 1, i % 2 == 0 and PAL.czer or BL) end return R.duszek(o, { prog = .5 }) end

-- ---------- EMERALD: krokodyl w fartuchu kucharza ----------
local KRO = { b = 1.6, c = PAL.ziel, cj = PAL.zielj, cc = PAL.zielc, sz = PAP, pas = PAL.czer, kol = ZC }
-- an: spi, stoi 4, idzie 8, klap 4 (0-1 paszcza otwarta, 2-3 zamknięta), walek 8 (turla się), placze 4, dyszy 2
function E.krokodyl(rot, an, f, zla)
	local o = R.model(rot, 2)
	if an == "walek" then -- leży wzdłuż i kręci się wokół osi ciała
		local b = o:at(0, 0, .5, 0, 1, f * 45)
		b:m(0, 0, -4, 16, 6, 8, KRO.c) b:m(0, 0, -3, 16, 8, 6, KRO.c) b:m(0, -3.8, -2.4, 14, 1, 4.8, KRO.cj) for i = -3, 3 do b:m(i * 2.4, 3.8, -.8, 1.4, 1.6, 1.8, KRO.cc) end
		b:m(-11, 0, -2.4, 7, 5, 4, KRO.c) b:m(-11, -2.6, -.6, 6, .6, 1, PAP) for q = -1, 1, 2 do b:m(-8, 1.6, q * 2 - .8, 2, 2, 1.6, PAL.czer) b:m(q * 5, -1, 4, 2.4, 2.4, 2.4, KRO.cc) b:m(q * 5, -1, -6.4, 2.4, 2.4, 2.4, KRO.cc) end b:m(11, 0, -2, 7, 4, 4, KRO.c) b:m(15.6, 0, -1, 4, 2.4, 2, KRO.cc)
		return R.duszek(o, { prog = .7, hatch = true })
	end
	local pose = (an == "idzie") and "idzie" or "stoi"
	KRO.roz = an == "klap" and 16 or 0
	local b = M.cialo(o, KRO, pose, pose == "stoi" and f % 4 or f, an == "klap" and 12 or an == "dyszy" and 24 or an == "placze" and -6 or 4, 26)
	b:m(0, -3.8, 3.6, 6.8, 1, 6, PAP) b:m(0, -4.4, 6, 1, .5, 1, ZL) b:m(0, -4.4, 4, 1, .5, 1, ZL)  -- kucharski kitel
	b:m(0, -.6, 9, 7.6, 6.6, 1.6, PAL.czer) b:m(0, -4.4, 8, 2.8, 1, 2, PAL.czer) -- apaszka
	local v = sin(f * pi / 2)
	for i = 0, 3 do b:at(v * i * .04, .36 + i * .26, -.1 - i * .12, 0, 1, 0):m(0, 0, 0, 5 - i, 4, 4 - i * .7, KRO.c) b:m(v * i * .4, 3.6 + i * 2.6, 3 - i * 1.9, 1.4, 2, 1.8, KRO.cc) end
	-- głowa: długi pysk, zęby jak szmaragdy, oczy na wierzchu, wąsik i czapka
	local otw = an == "klap" and f < 2 or an == "placze"
	local h = b:at(0, -.1, 1.02, 0, 1.12, an == "klap" and (f < 2 and -22 or 14) or an == "dyszy" and 18 or an == "placze" and -14 or 0)
	h:m(0, .4, 0, 7, 5.4, 4.6, KRO.c)
	local d = h:at(0, -.2, .08, 0, 1, otw and 26 or 4) d:m(0, -3.6, -.6, 5, 8, 1.6, KRO.cj) for i = 0, 3 do for q = -1, 1, 2 do d:m(q * 2, -1.4 - i * 1.8, 1, .7, .8, 1.2, PAP) end end if otw then d:m(0, -3, 1, 3, 5, .5, PAL.roz) end
	local g_ = h:at(0, -.2, .2, 0, 1, otw and -16 or 0) g_:m(0, -3.8, 0, 5.4, 8.4, 2.2, KRO.c) g_:m(0, -7, 1.6, 4, 2.2, 1.2, KRO.cc) for q = -1, 1, 2 do g_:m(q * 1.2, -7.6, 2.4, .9, .9, .5, INK) for i = 0, 3 do g_:m(q * 2.3, -1.6 - i * 1.8, -1, .7, .8, 1.2, PAP) end g_:at(q * .1, -.86, .06, 0, 1, 0, q * -20):m(q * 1.9, 0, 0, 3.4, .8, .8, INK) end
	for q = -1, 1, 2 do h:m(q * 2.2, -.8, 4, 2.6, 2.6, 2.4, KRO.c) h:m(q * 2.2, -2.2, 4.4, 1.8, .5, an == "placze" and .7 or 1.6, zla and PAL.czer or BL) h:m(q * 2.1, -2.5, 4.4, .6, .4, 1.5, INK) if an == "placze" then h:m(q * 2.6, -2.6, 1 + (f + q) % 3, 1.2, .8, 1.8, PAL.zimnoj) h:m(q * 3.2, -2.6, -1.4 - f % 2, 1.2, .8, 1.6, PAL.zimnoj) end end
	h:m(0, 1.2, 4.4, 5.6, 4.6, 2.4, PAP) h:m(0, 1.2, 6.6, 7.4, 6.4, 3.4, PAP) h:m(1, .8, 9.6, 5, 4.6, 1.4, PAP) h:m(0, -1.4, 5, 1.6, .7, 1.8, PAL.ziel)
	local function lapa(q, t, bk) local r = M.reka(b, KRO, q, t, bk) for i = -1, 1 do r:m(i * 1, -.8, -2.1, .8, .9, 1.6, PAP) end return r end
	if an == "klap" then lapa(-1, -70, 30) lapa(1, -70, -30) elseif an == "placze" then lapa(-1, -140, 24) lapa(1, -140, -24) elseif an == "dyszy" then lapa(-1, 16, 6) lapa(1, 16, -6)
	else local s = an == "idzie" and sin(f / 8 * 2 * pi) * 22 or 0 lapa(-1, -14 - s, 12) local r = lapa(1, -40 + s, -8) local w = r:at(0, 0, -.06, 0, 1, 70) w:m(0, 0, 0, 1.2, 1.2, 7, PAL.ppien) w:m(0, 0, 7, 5.6, .9, 5.6, PAL.stalj) w:m(0, 0, 8, 4, 1.1, .8, PAL.stal) end -- tasak do ciasta
	return R.duszek(o, { prog = .7, hatch = true })
end
-- zęby wychodzące z posadzki po obu stronach (część ataku paszczą); f 0..3 wysokość
function E.p5zab(f) local o = R.model(45, 1.9) local h = ({ .25, .7, 1, .6 })[f + 1] for i = -1, 1 do o:m(i * 3.4, 0, 0, 3, 3, 5 * h, PAL.zielj) o:m(i * 3.4, 0, 5 * h, 1.9, 1.9, 3.4 * h, PAP) o:m(i * 3.4, 0, 8.4 * h, .9, .9, 2 * h, PAP) end return R.duszek(o, { prog = .5 }) end
function E.p5lza(f) local o = R.model(0, 2.2) o:m(0, 0, 0, 3, 3, 2.4, PAL.zimnoj) o:m(0, 0, 2.4, 2, 2, 1.6, PAL.zimnoj) o:m(0, 0, 4, 1, 1, 1.4, PAP) if f % 2 == 0 then o:m(-1, -1.6, .8, .8, .4, 1, PAP) end return R.duszek(o, { prog = .5 }) end

-- ---------- SAPPHIRE: sokół ----------
local SO = { b = 1.25, c = PAL.nieb, cj = PAL.niebj, cc = PAL.niebc, sz = KOSC, pas = PAL.pindygo, kol = ZL }
-- an: spi, stoi 4, idzie 8, dziob 3, wachlarz 3 (0-1 rozkłada skrzydła, 2 zamach), przyzywa 2, leci 4, pika 1, dyszy 2
function E.sokol(rot, an, f, zla)
	local o = R.model(rot, 2)
	local lot = an == "leci" or an == "pika"
	SO.roz = lot and 14 or an == "dziob" and 22 or 0
	local z = an == "pika" and o:at(0, 0, .3, 0, 1, 74) or an == "leci" and o:at(0, 0, .1, 0, 1, 14) or o
	local b = M.cialo(z, SO, an == "idzie" and "idzie" or "stoi", an == "idzie" and f or f % 4, an == "dziob" and ({ -12, 30, 38 })[f + 1] or an == "dyszy" and 24 or an == "wachlarz" and (f < 2 and -8 or 14) or 2, 32)
	b:m(0, -3.2, 3.6, 5, 1, 2.4, KOSC) for i = -1, 1 do b:m(i * 1.6, -3.8, 4, 1, .4, 1.4, SO.cc) end
	for i = -1, 1 do b:at(i * .16, .3, 0, 0, 1, 34, i * 10):m(0, 2, -.4, 2.2, 6.4, .9, i == 0 and SO.c or SO.cc) end
	local h = b:at(0, -.04, .94, 0, 1.12, an == "dziob" and -12 or an == "pika" and -40 or an == "dyszy" and 14 or 0)
	h:m(0, 0, 0, 6.6, 5.6, 5.8, SO.c) h:m(0, -.3, .2, 6.8, 5, 2, PAP) h:m(0, .3, 5.4, 5, 4.4, 1.2, SO.c) h:m(0, -3.4, 1.8, 2.6, 1.8, 2, ZL) h:m(0, -4.6, 1.2, 1.8, 1.2, 2.2, ZL) h:m(0, -5.1, .4, 1.2, .8, 1.4, ZC)
	for q = -1, 1, 2 do h:m(q * 2.2, -2.7, 2.8, 2, .6, 1.8, PAP) h:m(q * 2, -3, 3, 1.1, .5, 1.5, zla and PAL.czer or INK) h:at(q * .22, -.3, .48, 0, 1, 0, q * 22):m(0, 0, 0, 3, .7, .9, SO.cc) h:m(q * 3, -2.6, 0, .9, .6, 3, INK) h:m(q * 3.4, .4, -1.6, 1.4, 3.6, 6, SO.cc) for i = 0, 2 do h:m(q * 3.4, .4, -1.4 + i * 2, 1.6, 3.8, .7, ZL) end end
	h:m(0, .2, 6.4, 5.2, 4.6, .9, ZL) h:m(0, .2, 7.2, 3.6, 3.2, 2, PAP) h:m(0, .2, 9.2, 2.4, 2.2, 2, PAP) h:m(0, .2, 11, 1.6, 1.6, 1.2, PAP) h:m(0, -2.2, 6.6, 1.6, .8, 2.2, PAL.nieb)
	-- skrzydła: kryte pióra i trzy rzędy lotek
	local roz = an == "wachlarz" and ({ 60, 78, 30 })[f + 1] or lot and ({ 76, 40, 8, 40 })[f % 4 + 1] or an == "przyzywa" and 96 + f * 8 or an == "dyszy" and 26 or 6
	local wprz = an == "wachlarz" and ({ 20, 40, -64 })[f + 1] or an == "pika" and 54 or 14
	if an == "pika" then roz = 34 end
	for q = -1, 1, 2 do
		local w = b:at(q * .42, .14, .78, q * -wprz, 1, 0, q * roz)
		local dl = (lot or an == "wachlarz" or an == "przyzywa") and 1.35 or 1
		w:m(q * 1, 0, -2, 2.4, 2, 3, SO.c)
		for i = 0, 4 do w:at(q * (.06 + i * .07) * dl, .02 * i, -.1 - i * .13 * dl, 0, 1, 0, -q * i * 7):m(0, 0, -5 - i * .5, 1.7, 1.2, 5.6 + i * .5, i % 2 == 0 and SO.c or SO.cc) end
		for i = 0, 4 do w:at(q * (.1 + i * .09) * dl, .05, -.5 - i * .16 * dl, 0, 1, 0, -q * i * 7):m(0, 0, -5.6, 1.5, .9, 4.4, i % 2 == 0 and SO.cj or PAP) end
	end
	return R.duszek(o, { prog = .7, hatch = true })
end
function E.p5pioro(f) local o = R.model(f * 45, 2.1) local b = o:at(0, 0, .5, 0, 1, 90) b:m(0, 0, -4, .7, .7, 8, PAP) b:m(0, 0, -2, 2.4, .5, 5.4, PAL.nieb) b:m(0, 0, 3, 1.6, .5, 1.6, PAL.niebj) b:m(0, 0, -5, 1, .9, 1.6, ZL) return R.duszek(o, { prog = .4 }) end
function E.p5piorow(f) local o = R.model(25 + f * 40, 2.1) local b = o:at(0, 0, 0, 0, 1, f % 2 * 6 - 14) b:m(0, 0, 0, .8, .8, 9, PAP) b:m(0, 0, 2.6, 3, .6, 5.6, PAL.nieb) b:m(0, 0, 7.6, 2, .6, 1.8, PAL.niebj) o:m(0, 0, 0, 3, 2.4, .7, PAL.p5murc) return R.duszek(o, { prog = .4 }) end

E.POC = { p5tarcza = E.p5tarcza, p5zab = E.p5zab, p5lza = E.p5lza, p5pioro = E.p5pioro, p5piorow = E.p5piorow }
E.T = {
	p5rubin = { n = "SEKHMEOW", hp = 2500, exp = 250, zl = { 170, 230 }, r = 1.3, wys = 4, pas = 7, prog = 26, hoj = 6, od = 20, go = 36, re = .1, glos = { "ryk", .8, 1.5 }, odr = .02, panc = 30, zyw = 25, dud = true, kol = { PAL.czer, ZL, PAL.buryb, PAL.czerj } },
	p5szmar = { n = "CROC MONSIEUR", hp = 3100, exp = 250, zl = { 170, 230 }, r = 1.5, wys = 4, pas = 7.4, prog = 26, hoj = 6, od = 20, go = 36, re = .1, glos = { "ryk", .8, .7 }, odr = .01, panc = 40, zyw = 20, dud = true, kol = { PAL.ziel, PAL.zielj, PAP, PAL.czer } },
	p5szafir = { n = "HORUSTLE", hp = 2300, exp = 250, zl = { 170, 230 }, r = 1.25, wys = 4.2, pas = 7.4, prog = 26, hoj = 6, od = 20, go = 36, re = .1, glos = { "pisk", .9, .6 }, odr = .02, panc = 25, zyw = 25, dud = true, kol = { PAL.nieb, PAL.niebj, PAP, ZL } },
}
E.STANY = { "p5czuwa", "p5budzi", "p5dyszy", "p5szpon", "p5dysk", "p5pusta", "p5przysiad", "p5skok", "p5klap", "p5walkuj", "p5walek", "p5placz", "p5dziob", "p5wach", "p5zwraca", "p5wzlot", "p5krazy", "p5pikuje", "p5gasnie" }
E.OPIS = { p5rubin = "keeper of the ruby", p5szmar = "keeper of the emerald. today's special: you", p5szafir = "keeper of the sapphire" }
E.RU = {}
function E.start(N)
	local RU, G, kot, Be, poc = E.RU, N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local u32 = function(k) return R.u32(R.hx(k)) end
	local cR, cS, cN = u32(PAL.czer), u32(PAL.zielj), u32(PAL.niebj)
	local OGN, ZIE, PIO, KAM = { PAL.czer, PAL.czerj, ZL }, { PAL.ziel, PAL.zielj, PAP }, { PAL.nieb, PAL.niebj, PAP }, { PAL.p5mur, PAL.p5murj, PAL.p5murc }
	local function przed(w, r, bok) local x, y = G.kier(w.rot + (bok or 0)) return w.x + x * r, w.y + y * r end
	local function dalej(w, s) w.bum = nil nowyStan(w, s) end
	local function odpocz(w, a, b) w.bum, w.z = nil, 0 nowyStan(w, "stoi") w.odp = los(a, b or a) end
	-- wspólne: siedzi na cokole, budzi się, wraca na miejsce; oddaje prawdę, gdy strażnik ma walczyć sam z siebie
	local function wspolne(w, dt, dx, dy, d, gon, kol)
		w.t += dt w.k = 1.3 w.fazaB = w.hp < w.mhp * .5 and 2 or 1
		if w.stan == "p5budzi" then
			if not w.bum then w.bum = true G.dzwiek("rozpad", .9, .8) G.dzwiek("g_p5budzi", 1, 1) G.wstrzas(5) sypnij(w.x, w.y, 2, 22, KAM, 7) G.krag(w.x, w.y, 5, .5) end
			obrot(w, G.cel(w, dx, dy), 200 * dt) if w.t > 1.1 then w.zbud = true odpocz(w, .1, .3) end return false
		elseif w.stan == "p5dyszy" then if w.t > (w.ileD or 1.5) then odpocz(w, .2, .4) end return false end
		if w.stan ~= "stoi" and w.stan ~= "idzie" and w.stan ~= "p5czuwa" then return true end
		if not gon then w.zbud = nil if (w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2 < 1 then w.stan, w.rot = "p5czuwa", 45 return false end return nil end
		if not w.zbud then dalej(w, "p5budzi") return false end
		w.odp = max(0, (w.odp or .3) - dt)
		return true
	end
	local function dyszy(w, s) dalej(w, "p5dyszy") w.ileD = s w.z = 0 end
	-- lwica: krzyż z pazurów (stać tam, gdzie nie ma ramion), dysk, który wraca, i trzy skoki zostawiające płonące łapy
	function RU.p5rubin(w, dt, dx, dy, d, gon)
		local q = wspolne(w, dt, dx, dy, d, gon) if q == nil then return true elseif not q then return end
		local zla = w.fazaB == 2
		if w.stan == "p5szpon" then
			if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) local X, Y = przed(w, min(d, 4.6)) for _, a in { 45, -45 } do local r = w.rot + a local u, v = G.kier(r) Be.pas(X - u * 5, Y - v * 5, r, 10, .95, .62, sila(w, 17, 22), w, a > 0 and function() G.dzwiek("ciecie1", 1, .7) G.wstrzas(3) for i = -2, 2 do sypnij(X + u * i * 2, Y + v * i * 2, .6, 3, OGN, 5) end end or function(x, y) for i = 0, 4 do sypnij(x + u * i * 2, y + v * i * 2, .6, 3, OGN, 5) end end, { ef = "ogien" }) end end
			if w.t > .95 then w.ser = (w.ser or 0) + 1 if zla and w.ser % 2 == 1 then dalej(w, "p5szpon") else odpocz(w, .5, .9) end end
		elseif w.stan == "p5dysk" then
			if w.t < .55 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif not w.bum then
				w.bum = true local rot = w.rot
				for _, a in zla and { -22, 22 } or { 0 } do local r = rot + a
					Be.pas(w.x, w.y, r, 13, 1.1, .4, 0, w, function() local u, v = G.kier(r) table.insert(poc, { typ = "p5tarcza", x = w.x + u * 1.4, y = w.y + v * 1.4, z = .8, vx = u * 14, vy = v * 14, t = 0, dl = 2.3, dmg = sila(w, 20, 25), kto = w, ef = "ogien", r = 1.35, wraca = true, przez = true }) if a <= 0 then G.dzwiek("g_p5dysk", 1, 1) end end, { od = 1 }) end
			end
			if w.t > .98 then dalej(w, "p5pusta") end
		elseif w.stan == "p5pusta" then obrot(w, G.cel(w, dx, dy), 120 * dt) if w.t > 2.1 then odpocz(w, .3, .5) G.dzwiek("bron", .7, .9) end
		elseif w.stan == "p5przysiad" then
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.t > .45 then w.x0, w.y0 = w.x, w.y w.cx, w.cy = G.wolne(kot.x + G.zx(w, .5), kot.y + G.zy(w, .5)) dalej(w, "p5skok") G.dzwiek("zryw", .9, .7)
				local a0 = G.kat(w.cx - w.x, w.cy - w.y)
				Be.strefa(w.cx, w.cy, 2.7, .55, sila(w, 20, 26), w, function(x, y) sypnij(x, y, 2, 16, OGN, 7) G.wstrzas(5) G.dzwiek("wielkie", .8, 1.2) Be.kaluza(x, y, 1.7, 4.5, { dmg = sila(w, 4, 6), ef = "ogien", kolor = cR }) for i = -1.5, 1.5 do local u, v = G.kier(a0 + i * 30) Be.kaluza(x + u * 2.9, y + v * 2.9, .95, 4.5, { dmg = sila(w, 4, 6), ef = "ogien", kolor = cR }) end end) end
		elseif w.stan == "p5skok" then
			local e = min(1, w.t / .55) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 3.6
			if e >= 1 then w.z = 0 w.ile_ = (w.ile_ or 1) - 1 if w.ile_ > 0 then dalej(w, "p5przysiad") w.t = .1 else dyszy(w, 1.5) end end
		else
			local r = obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.odp <= 0 and abs(r) < 60 then w.nr = (w.nr or 0) + 1 local k = w.nr % 4 if k == 2 then dalej(w, "p5dysk") elseif k == 0 then w.ile_ = zla and 4 or 3 dalej(w, "p5przysiad") elseif d < 7 then dalej(w, "p5szpon") else w.nr -= 1 end if w.stan ~= "stoi" and w.stan ~= "idzie" then return end end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, zla and 6.4 or 5.4, dt) else w.stan = "stoi" end
		end
	end
	-- krokodyl: paszcza z posadzki (najpierw boki, potem środek), walec w dwie strony i krokodyle łzy
	function RU.p5szmar(w, dt, dx, dy, d, gon)
		local q = wspolne(w, dt, dx, dy, d, gon) if q == nil then return true elseif not q then return end
		local zla = w.fazaB == 2
		if w.stan == "p5klap" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif not w.bum then
				w.bum = true local u, v = G.kier(w.rot) local rot = w.rot
				local function zeby(b, z) for i = 1, 5 do local x, y = w.x + u * (i * 2.1) - v * b, w.y + v * (i * 2.1) + u * b table.insert(poc, { typ = "p5zab", x = x, y = y, z = 0, t = 0, dl = z + .5, stoi = true, zz = z, fr = function(p) return p.t < z - .1 and 0 or p.t < z and 1 or p.t < z + .25 and 2 or 3 end }) end end
				for _, b in { -2.7, 2.7 } do Be.pas(w.x - v * b, w.y + u * b, rot, 11.4, 1.1, .5, sila(w, 18, 23), w, function() G.dzwiek("g_p5klap", .8, 1.1) G.wstrzas(2) end) zeby(b, .5) end
				Be.pas(w.x, w.y, rot, 11.4, 1.5, 1.05, sila(w, 24, 30), w, function() G.dzwiek("g_p5klap", 1, .8) G.wstrzas(5) for i = 1, 5 do sypnij(w.x + u * i * 2, w.y + v * i * 2, .8, 4, ZIE, 6) end end) zeby(0, 1.05)
			end
			if w.t > 1.55 then w.ser = (w.ser or 0) + 1 if zla and w.ser % 2 == 1 then dalej(w, "p5klap") w.t = .1 else odpocz(w, .6, 1) end end
		elseif w.stan == "p5walkuj" then -- celuje: szeroki tor
			if w.t < .35 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, 15, 2.5, .55, 0, w, nil, { kolor = cS }) G.dzwiek("g_p5kro", .9, 1.1) end
			if w.t > .9 then dalej(w, "p5walek") w.sx, w.sy = G.kier(w.rot) w.traf = false end
		elseif w.stan == "p5walek" then
			local x, y = w.x, w.y G.rusz(w, w.sx * 17 * dt, w.sy * 17 * dt) w.faza += dt * 20
			local bok = abs(dx * w.sy - dy * w.sx) local wz = dx * w.sx + dy * w.sy
			if not w.traf and bok < 2.5 and abs(wz) < 1.4 then w.traf = true G.boli(sila(w, 24, 30), w.sx, w.sy, 16, w) end
			if g:NextNumber() < dt * 26 then sypnij(w.x, w.y, 1.6, 1, KAM, 4) end
			if w.t > .85 or w.t > .06 and abs(w.x - x) + abs(w.y - y) < 17 * dt * .4 then w.ile_ = (w.ile_ or 1) - 1 G.wstrzas(5) G.dzwiek("wielkie", .8, 1) sypnij(w.x, w.y, 1.6, 12, KAM, 6) if w.ile_ > 0 then dalej(w, "p5walkuj") else dyszy(w, 1.8) end end
		elseif w.stan == "p5placz" then
			w.ile_ = w.bum and w.ile_ or 0 if not w.bum then w.bum = true G.dzwiek("g_p5placz", 1, .8) end
			local n = zla and 16 or 11
			if w.ile_ < n and w.t > .35 + w.ile_ * .16 then
				w.ile_ += 1 local a, r = los(0, 6.28), w.ile_ % 3 == 1 and .3 or los(2, 6.5) local X, Y = G.wolne(kot.x + G.zx(w, .7) + cos(a) * r, kot.y + G.zy(w, .7) + sin(a) * r)
				table.insert(poc, { typ = "p5lza", x = X, y = Y, z = 12, X0 = X, Y0 = Y, X = X, Y = Y, spad = 12, t = 0, dl = .95 })
				Be.strefa(X, Y, 1.6, .95, sila(w, 14, 18), w, function(x, y) sypnij(x, y, 1.1, 6, { PAL.zimnoj, PAL.niebj, PAP }, 5) G.dzwiek("g_p5kap", .6, los(.9, 1.3)) Be.kaluza(x, y, 1.5, 3.4, { dmg = sila(w, 3, 4), ef = "mroz", kolor = cN }) end, cS)
			end
			if w.t > .35 + n * .16 + .5 then dyszy(w, 1.2) end
		else
			local r = obrot(w, G.cel(w, dx, dy), 220 * dt)
			if w.odp <= 0 and abs(r) < 60 then w.nr = (w.nr or 0) + 1 local k = w.nr % 4 if k == 2 then w.ile_ = zla and 3 or 2 dalej(w, "p5walkuj") elseif k == 0 then dalej(w, "p5placz") elseif d < 9.5 then dalej(w, "p5klap") else w.nr -= 1 end if w.stan ~= "stoi" and w.stan ~= "idzie" then return end end
			if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, zla and 5.4 or 4.6, dt) else w.stan = "stoi" end
		end
	end
	-- sokół: potrójne dziobnięcie, wachlarz piór, które wbijają się w posadzkę i wracają do niego, oraz pikowanie na krzyż
	function RU.p5szafir(w, dt, dx, dy, d, gon)
		local q = wspolne(w, dt, dx, dy, d, gon) if q == nil then return true elseif not q then return end
		local zla = w.fazaB == 2
		if w.stan == "p5dziob" then
			w.ile_ = w.bum and w.ile_ or 0
			if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) local u, v = G.kier(w.rot) for i = 1, zla and 4 or 3 do local r = 1 + i * 1.9 local X, Y = w.x + u * r, w.y + v * r Be.strefa(X, Y, 1.55, .32 + i * .24, sila(w, 14, 18), w, function(x, y) sypnij(x, y, .9, 7, KAM, 6) G.dzwiek("g_p5stuk", .8, .9 + i * .1) end) end w.sx, w.sy = u, v end
			if w.t > .3 and w.t < 1.1 then G.rusz(w, w.sx * 5.5 * dt, w.sy * 5.5 * dt) end
			if w.t > (zla and 1.6 or 1.35) then odpocz(w, .5, .8) end
		elseif w.stan == "p5wach" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif not w.bum then
				w.bum = true local rot, n = w.rot, zla and 9 or 7 G.dzwiek("g_p5skrz", 1, .9)
				w.pio = {}
				for i = 1, n do
					local a = rot + (i - (n + 1) / 2) * 15 local u, v = G.kier(a) local dl = .42 + i % 2 * .22
					table.insert(poc, { typ = "p5pioro", x = w.x + u * 1.4, y = w.y + v * 1.4, z = 1, vx = u * 19, vy = v * 19, t = 0, dl = dl, dmg = sila(w, 15, 19), kto = w, r = .8, fr = function() return floor(a / 45 + .5) % 8 end, po = function(x, y)
						if w.hp <= 0 or w.stan ~= "p5wach" and w.stan ~= "p5zwraca" then return end
						sypnij(x, y, .4, 3, KAM, 3) table.insert(poc, { typ = "p5piorow", x = x, y = y, z = 0, t = 0, dl = 1.15, stoi = true, kto = w, fr = function(p) return p.t > .7 and floor(p.t * 16) % 2 or 0 end }) if w.pio then table.insert(w.pio, { x, y }) end
					end })
				end
			end
			if w.t > 1.3 then dalej(w, "p5zwraca") end
		elseif w.stan == "p5zwraca" then
			if not w.bum and w.t > .45 then
				w.bum = true G.dzwiek("g_p5skrz", 1, 1.3)
				for _, p in w.pio or {} do local x, y = w.x - p[1], w.y - p[2] local l = max(.1, sqrt(x * x + y * y)) local a = G.kat(x, y) table.insert(poc, { typ = "p5pioro", x = p[1], y = p[2], z = 1, vx = x / l * 17, vy = y / l * 17, t = 0, dl = l / 17, dmg = sila(w, 15, 19), kto = w, r = .85, przez = true, fr = function() return floor(a / 45 + .5) % 8 end }) end w.pio = nil
			end
			if w.t > 1.5 then dyszy(w, 1.3) end
		elseif w.stan == "p5wzlot" then
			local e = min(1, w.t / .4) w.z = e * 6 w.pod = w.t > .35 or nil if w.t < .1 and not w.bum then w.bum = true G.dzwiek("g_p5skrz", 1, .7) sypnij(w.x, w.y, 1.4, 10, PIO, 6) end
			if w.t > .5 then dalej(w, "p5krazy") end
		elseif w.stan == "p5krazy" then
			-- cień krąży, a tor lotu wskazuje, skąd spadnie
			w.pod = true w.z = 6
			if not w.bum then w.bum = true local a = los(0, 360) local u, v = G.kier(a) local x, y = kot.x + G.zx(w, .5), kot.y + G.zy(w, .5) w.cx, w.cy, w.ca = x - u * 8, y - v * 8, a Be.pas(w.cx, w.cy, a, 16, 1.7, .72, sila(w, 20, 25), w, function() end, { kolor = cN }) end
			w.x += (w.cx - w.x) * min(1, dt * 9) w.y += (w.cy - w.y) * min(1, dt * 9)
			if w.t > .55 then w.x, w.y, w.rot = w.cx, w.cy, w.ca w.x0, w.y0 = w.x, w.y dalej(w, "p5pikuje") w.pod = nil G.dzwiek("g_p5sok", 1, 1) end
		elseif w.stan == "p5pikuje" then
			local e = min(1, w.t / .36) local u, v = G.kier(w.rot) w.x, w.y = w.x0 + u * 16 * e, w.y0 + v * 16 * e w.z = 6 * abs(1 - 2 * e) ^ 1.6 + .3
			if e >= 1 then w.ile_ = (w.ile_ or 1) - 1 if w.ile_ > 0 then dalej(w, "p5krazy") else local x, y = G.wolne(w.x, w.y) if (x - w.dx) ^ 2 + (y - w.dy) ^ 2 > 400 then x, y = G.wolne(kot.x - u * 4, kot.y - v * 4) end w.x, w.y = x, y sypnij(x, y, 1.4, 14, PIO, 6) G.wstrzas(4) G.dzwiek("uderzenie", .9, .9) dyszy(w, 1.7) end end
		else
			local r = obrot(w, G.cel(w, dx, dy), 280 * dt)
			if w.odp <= 0 and abs(r) < 60 then w.nr = (w.nr or 0) + 1 local k = w.nr % 4 if k == 2 then dalej(w, "p5wach") elseif k == 0 then w.ile_ = zla and 4 or 3 dalej(w, "p5wzlot") elseif d < 7.5 then dalej(w, "p5dziob") else w.nr -= 1 end if w.stan ~= "stoi" and w.stan ~= "idzie" then return end end
			if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, zla and 6.6 or 5.8, dt) else w.stan = "stoi" end
		end
	end
end

-- ---------- śmierć strażników ----------
-- słabnie, drży, a z piersi bije coraz mocniej blask kryształu; potem rozpryskuje się na okruchy w jego barwie, a kryształ zostaje
E.SMIERC = {}
for i, q in E.KR do
	local OD = { q.c, q.j, PAP, q.d }
	E.SMIERC[q.typ] = { dl = 2.5, tempo = .35, cicho = true, f = function(w, t, N)
		local G = N.G
		w.x, w.y, w.stan, w.t = w.sx, w.sy, "p5gasnie", t w.z = (w.z or 0) > .3 and max(0, 4 - t * 9) or 0
		if N.raz("a") then G.dzwiek("g_p5peka", .8, 1.3) G.wstrzas(5) N.pyl(w.x, w.y, 1.4, 16, OD, 7, 1.6) end
		if t < 2 then
			w.x = w.sx + (floor(t * 24) % 2 - .5) * .12 * min(1, t)
			if N.raz("b" .. floor(t / .16)) then N.pyl(w.x, w.y, .8, 3 + floor(t * 4), OD, 5 + t * 2, 1.8) end
			if N.raz("c" .. floor(t / .5)) then G.krag(w.x, w.y, 2 + t * 1.4, .4, R.u32(R.hx(q.c))) G.dzwiek("g_p5skrz", .5, .9 + t * .25) end
		elseif N.raz("d") then
			w.x = w.sx G.dzwiek("rozbicie", 1, .8) G.dzwiek("wielkie", .9, 1.2) G.wstrzas(11) for k = 1, 3 do G.krag(w.x, w.y, 2 + k * 1.8, .35 + k * .12, R.u32(R.hx(q.j))) end
			N.pyl(w.x, w.y, 1.4, 70, OD, 11, 1.8) N.pyl(w.x, w.y, 1, 20, w.bt.kol, 8, 1)
		end
		if t > 2.02 then w.pod = true end -- zostają tylko okruchy
	end }
end

-- ---------- który obrazek ----------
local FN = { p5rubin = { "lwica", E.lwica }, p5szmar = { "krokodyl", E.krokodyl }, p5szafir = { "sokol", E.sokol } }
local function poza(w, czas)
	local st, t, ty = w.stan, w.t, w.typ
	if st == "idzie" then return "idzie", floor(w.faza) % 8 elseif st == "p5czuwa" then return "stoi", 0 elseif st == "p5budzi" then return "stoi", floor(czas * 10) % 4
	elseif st == "p5dyszy" or st == "p5gasnie" then return "dyszy", floor(czas * 6) % 2 elseif st == "p5szpon" then return "szpon", t < .6 and min(1, floor(t / .3)) or min(3, 2 + floor((t - .6) / .12))
	elseif st == "p5dysk" then return "dysk", t < .95 and min(1, floor(t / .3)) or 2 elseif st == "p5pusta" then return "pusta", floor(czas * 4) % 4 elseif st == "p5przysiad" then return "sklad", floor(czas * 10) % 2 elseif st == "p5skok" then return "skok", 0
	elseif st == "p5klap" then return "klap", (t < .8 and floor(czas * 8) % 2 or t < 1.3 and floor(czas * 14) % 2) or 2 elseif st == "p5walkuj" then return "klap", floor(czas * 8) % 2 elseif st == "p5walek" then return "walek", floor(w.faza) % 8 elseif st == "p5placz" then return "placze", floor(czas * 7) % 4
	elseif st == "p5dziob" then local e = (t - .3) / .24 return "dziob", t < .3 and 0 or 1 + floor(e * 2) % 2 elseif st == "p5wach" then return "wachlarz", t < .5 and min(1, floor(t / .25)) or 2 elseif st == "p5zwraca" then return "przyzywa", floor(czas * 8) % 2
	elseif st == "p5wzlot" or st == "p5krazy" then return "leci", floor(czas * 12) % 4 elseif st == "p5pikuje" then return "pika", 0 end
	return "stoi", floor(czas * 4 + w.faza) % 4
end
function E.rysuj(w, duszek, czas, r)
	if w.pod then return nil end
	local an, f = poza(w, czas) local q = FN[w.typ]
	if an ~= "idzie" and an ~= "stoi" then r = floor((r + 1) / 2) % 8 * 2 end
	local z = w.fazaB == 2
	return duszek(`p5{q[1]}{an}{r}/{f}{z and 1 or 0}`, q[2], r * 22.5, an, f, z)
end
return E
