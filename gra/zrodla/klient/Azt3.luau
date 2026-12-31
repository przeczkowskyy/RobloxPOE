--!native
--!optimize 2
-- Strefa Azteków, kraina 3: THE BALL COURT. Kamienne miasto: schodkowe platformy, malowane domy, targ z kakao i papryką, boisko z obręczami. Potwory: TOO SPICY (papryczka, zostawia ogień), ROLLADILLO (pancernik kula),
-- MUG SHOT (kubek kakao), FEATHERWEIGHT (indyk bokser), gniazdo PINATA PARTY (rodzi SUGAR RUSH), a na poziomie 3 BENCH WARMER (rezerwowy z piłką). Boss krainy: COACH OCELOTL (Azt3b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Rz = require(script.Parent.Azt1n), require(script.Parent.Azt3c)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.krem
local TY, TC, TJ, TU, TUC, TUJ, ZO, ZOC, ZOJ = PAL.a3tyk, PAL.a3tykc, PAL.a3tykj, PAL.a3tur, PAL.a3turc, PAL.a3turj, PAL.a3zol, PAL.a3zolc, PAL.a3zolj
local PA, PC, PJ, KA, KC, KJ, RO, RJ, LI, LJ = PAL.a3pap, PAL.a3papc, PAL.a3papj, PAL.a3kak, PAL.a3kakc, PAL.a3kakj, PAL.a3roz, PAL.a3rozj, PAL.a3lis, PAL.a3lisj
local GU, GJ, GC = PAL.a3gum, PAL.a3gumj, PAL.a3gumc
local kr = Na.kr
L.N, L.MO, L.MAPA, L.WAGA = "THE BALL COURT", 7.6, "a3tyk", { 12, 3.5 }
local function oczy(b, x, y, z, s, zly, k) for q = -1, 1, 2 do b:m(q * x, y, z, 1.7 * s, .5, 1.9 * s, PAP) b:m(q * (x - .2 * s), y - .3, z + .2, .8 * s, .4, 1.2 * s, INK) if zly then b:at(q * x * .1, (y - .2) * .1, (z + 1.8 * s) * .1, 0, 1, 0, -q * 18):m(0, 0, 0, 2.3 * s, .6, .7 * s, k or INK) end end end
-- gumowa piłka; f obraca łaty
function L.pilka(o, x, y, z, r, f) kr(o, x, y, z, r * .66, r * .2, GU) kr(o, x, y, z + r * .16, r * .92, r * .22, GU) kr(o, x, y, z + r * .34, r, r * .34, GU) kr(o, x, y, z + r * .64, r * .9, r * .2, GU) kr(o, x, y, z + r * .8, r * .6, r * .16, GJ) for i = 0, 2 do local a = (f or 0) * .8 + i * 2.1 o:m(x + cos(a) * r * .46, y + sin(a) * r * .46, z + r * .3, r * .24, r * .24, r * .36, i == 0 and PA or GJ) end end

-- ---------- papryczka na nogach. an: stoi 4, biegnie 8, pali 2 (szarżuje z ogniem na czubku), dyszy 4 (język na wierzchu, para) ----------
function L.chili(rot, an, f)
	local o = R.model(rot, 1.4)
	local bob, bok, prze, l1, l2, ra = 0, 0, 0, 0, 0, 20
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "biegnie" then local q = f / 8 * 2 * pi bob, l1, l2, bok, ra = abs(sin(q)) * 1.8, sin(q) * 50, -sin(q) * 50, cos(q) * 9, 60 elseif an == "pali" then prze, l1, l2, ra, bob = 24, 40 - f * 80, f * 80 - 40, 150, f * .6 else prze, bob, ra = 20, ({ 0, .4, .8, .4 })[f + 1] - .4, -10 end
	for q = -1, 1, 2 do local n = o:at(q * .12, 0, .32 + bob * .1, 0, 1, q < 0 and l1 or l2) n:m(0, 0, -3.2, .9, .9, 3.4, LI) n:m(0, -.6, -3.4, 1.7, 2.4, .9, INK) end
	local b = o:at(0, 0, .3 + bob * .1, 0, 1, prze, bok)
	local K = an == "pali" and PJ or PA
	b:m(0, 0, 0, 2.4, 2.4, 1.4, PC) b:m(0, 0, 1.2, 3.8, 3.6, 2, K) b:m(0, 0, 3, 4.6, 4.2, 3.6, K) b:m(0, 0, 6.4, 3.8, 3.6, 1, K) b:m(-1.4, -1.9, 4.6, .8, .5, 1.6, PJ) -- strąk jest szeroki u góry
	kr(b, 0, 0, 7.3, 3.2, .7, LI) b:at(0, 0, .78, 0, 1, 10, 14):m(0, 0, 0, 1, 1, 2.4, LJ) for i = 0, 3 do local a = i * pi / 2 + .8 b:m(cos(a) * 2, sin(a) * 2, 6.9, 1.1, 1.1, .7, LJ) end
	oczy(b, 1.1, -2.2, 3.8, .95, an ~= "dyszy", PC) b:m(0, -2.3, 2.3, an == "stoi" and 1.8 or 2.2, .5, an == "stoi" and .5 or 1.2, INK) if an == "dyszy" then b:m(.2, -2.8, 1.2, 1.2, .5, 1.8, PJ) end
	for q = -1, 1, 2 do local r = b:at(q * .22, 0, .42, 0, 1, -ra * (q > 0 and 1 or .8), q * 24) r:m(q * .4, 0, -2.8, .9, .9, 3, LI) r:m(q * .4, 0, -3.4, 1.4, 1.4, 1.2, PAP) end
	if an == "pali" then for i = 0, 3 do local a = i * pi / 2 + f b:m(cos(a) * 1.3, sin(a) * 1.3, 8 + (i + f) % 2, 1.5, 1.5, 2.6, i % 2 == 0 and ZL or PA) end b:m(0, 0, 9, 1.5, 1.5, 2.6, PAL.blyskj) elseif an == "dyszy" then for i = 0, 2 do local e = (f + i * 1.4) % 4 b:m(i * 1.6 - 1.6, .4, 9 + e * 1.1, 1.5 - e * .2, 1.4, 1.2, PAP) end end
	return R.duszek(o, { prog = .55 })
end
-- ---------- pancernik. an: stoi 4, idzie 8, zwija 2, kula 4 (toczy się), plecy 2 (leży na grzbiecie, macha łapami) ----------
function L.panc(rot, an, f)
	local o = R.model(rot, 1.75)
	local S, SC, SJ, B = PAL.a3kam, PAL.a3kamc, PAL.a3kamj, TJ
	if an == "kula" then local b = o:at(0, 0, .42, 0, 1, f * 90) kr(b, 0, 0, -3.8, 5, .9, SC) kr(b, 0, 0, -3, 7.4, 6, S) kr(b, 0, 0, 2.9, 5, .9, SC) for i = -2, 2 do b:m(0, 0, i * 1.3 - .3, 8.2 - abs(i) * .7, 8.2 - abs(i) * .7, .6, i % 2 == 0 and SJ or TY) end b:m(3.9, 0, -.8, .5, 2, 1.8, ZO) return R.duszek(o, { prog = .55, hatch = true }) end
	if an == "plecy" then kr(o, 0, 0, 0, 7, 1.4, SC) kr(o, 0, 0, 1.2, 8, 1.6, S) kr(o, 0, 0, 2.7, 6, .8, B) for q = -1, 1, 2 do for e = -1, 1, 2 do o:at(q * .22, e * .2, .3, 0, 1, 0, q * (f == 0 and 24 or -6) * e):m(0, 0, 0, 1.5, 1.5, 2.6, TJ) end end o:m(0, -5, 1, 2.8, 3, 2.4, B) o:m(0, -7, 1.2, 1.4, 1.6, 1.2, RO) for q = -1, 1, 2 do o:at(q * .09, -.5, .36, 0, 1, 0, 45):m(0, 0, -.7, .5, .5, 1.5, INK) o:at(q * .09, -.5, .36, 0, 1, 0, -45):m(0, 0, -.7, .5, .5, 1.5, INK) end o:m(0, 5.4, 1, 1.2, 4, 1.2, B) return R.duszek(o, { prog = .55, hatch = true }) end
	local bob, s = 0, 0 if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(s) * .5 else bob = -.4 * f end
	for q = -1, 1, 2 do o:m(q * 2.2, -2 - s * q, 0, 1.7, 2.2, 1.8, B) o:m(q * 2.2, 2 + s * q, 0, 1.7, 2.2, 1.8, B) end
	local b = o:at(0, 0, .14 + bob * .1) b:m(0, 0, 0, 6, 7.6, 1.6, B)
	for i = -2, 2 do local w = 6.8 - abs(i) * .7 b:m(0, i * 1.7, .8, w, 1.6, 3.8 - abs(i) * .6, i % 2 == 0 and S or SC) b:m(0, i * 1.7, 4.4 - abs(i) * .6, w - 1.6, 1.5, .9, i == 0 and TY or SJ) end for q = -1, 1, 2 do b:m(q * 3.5, 0, 1.8, .5, 1.2, 1.4, ZO) end
	b:m(0, 4.8, .6, 1.4, 3, 1.4, B) b:m(0, 6.6, .4, 1, 2, 1, SC)
	local h = b:at(0, -.44 + (an == "zwija" and .2 or 0), .1, 0, 1, an == "zwija" and 40 or 0) h:m(0, -1, 0, 3.4, 3.4, 3, B) h:m(0, -.6, 2.6, 3.8, 3, 1, S) h:m(0, -3.4, 0, 1.8, 2.4, 1.6, B) h:m(0, -4.7, .5, 1.2, .5, .9, RO) for q = -1, 1, 2 do h:m(q * 1.2, -2.8, 1.5, .9, .4, 1.2, INK) h:m(q * 1.3, .2, 3.4, 1, .8, 2, B) h:m(q * 1.3, -.3, 3.7, .6, .4, 1.3, RO) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- ---------- kubek kakao. an: stoi 4, idzie 8, chlusta 2 (0 zamach, 1 przechył), dolewa 4 (miesza trzepaczką, pusty) ----------
function L.kubek(rot, an, f)
	local o = R.model(rot, 1.6)
	local bob, prze, bok, l1, l2 = 0, 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then local q = f / 8 * 2 * pi bob, l1, l2, bok = abs(sin(q)) * 1.1, sin(q) * 36, -sin(q) * 36, cos(q) * 7 elseif an == "chlusta" then prze, bob = f == 0 and -20 or 38, f == 0 and .6 or 0 end
	for q = -1, 1, 2 do local n = o:at(q * .18, 0, .22 + bob * .1, 0, 1, q < 0 and l1 or l2) n:m(0, 0, -2.2, 1.1, 1.1, 2.4, KC) n:m(0, -.6, -2.3, 2, 2.8, 1, TUC) end
	local b = o:at(0, 0, .2 + bob * .1, 0, 1, prze, bok)
	kr(b, 0, 0, 0, 5.4, 1, TC) kr(b, 0, 0, .9, 6.6, 6, TY) kr(b, 0, 0, 1.6, 6.8, .7, ZO) kr(b, 0, 0, 5.4, 6.8, .7, ZO) kr(b, 0, 0, 6.8, 7.2, .9, TC) kr(b, 0, 0, 7.4, 5.8, .4, an == "dolewa" and KC or KA)
	for i = 0, 3 do b:m(0, 3.3, 0, .1, .1, .1, TY) end b:m(4.2, .4, 2, 1.8, 1.3, 1.2, TY) b:m(4.9, .4, 3, 1.1, 1.3, 2, TY) b:m(4.2, .4, 4.8, 1.8, 1.3, 1.2, TY) -- ucho
	oczy(b, 1.5, -3.3, 3.4, 1, an ~= "dolewa", TC) b:m(0, -3.5, 2.3, an == "chlusta" and 2.4 or 1.8, .5, an == "chlusta" and 1 or .5, INK) for q = -1, 1, 2 do b:m(q * 2.6, -3, 2.6, 1, .5, .7, RO) end
	if an ~= "dolewa" then for i, p in { { -1.4, -.6 }, { 1.2, .8 }, { .6, -1.6 } } do b:m(p[1], p[2], 7.7 + (i + f) % 2 * .3, 1.7, 1.7, 1.3, PAP) end for i = 0, 1 do local e = (f + i * 2) % 4 b:m(i * 2 - 1, .6, 9.4 + e, 1.1, 1, 1.2, PAP) end end
	local a = an == "dolewa" and f * 90 or 30 local w = b:at(cos(math.rad(a)) * .12, sin(math.rad(a)) * .12, .7, 0, 1, sin(math.rad(a)) * 14, cos(math.rad(a)) * 14) w:m(0, 0, 0, .9, .9, 6, PAL.a3dre) kr(w, 0, 0, 5.4, 2, 1.6, PAL.a3drej) w:m(0, 0, 6.8, 1, 1, .7, ZO) -- drewniana trzepaczka
	return R.duszek(o, { prog = .55 })
end
-- ---------- indyk bokser. an: stoi 4 (garda, podskakuje), idzie 8, lewy, prawy, hak (po 1), pada 2 (gwiazdki) ----------
function L.indyk(rot, an, f)
	local o = R.model(rot, 1.85)
	local P1, P2 = PAL.a3kakc, KA local bob, prze, tw, l, p, lz, pz = 0, 0, 0, 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .5, .8, .3 })[f + 1] elseif an == "idzie" then local q = f / 8 * 2 * pi bob, tw = abs(sin(q)) * 1.2, sin(q) * 10 elseif an == "lewy" then l, tw, prze = 4.4, -26, 8 elseif an == "prawy" then p, tw, prze = 4.6, 30, 10 elseif an == "hak" then p, pz, tw, bob, prze = 2.6, 4.6, 40, 1.4, -10 else prze, l, p, lz, pz = -16, -1, -1, -3, -3 end
	local s = an == "idzie" and sin(f / 8 * 2 * pi) or 0
	for q = -1, 1, 2 do o:m(q * 1.5, -s * q * 1.6, 0, .9, .9, 3, ZO) o:m(q * 1.5, -.7 - s * q * 1.6, 0, 1.9, 2.4, .6, ZO) end
	local b = o:at(0, 0, .26 + bob * .1, tw, 1, prze)
	-- ogon jak wachlarz
	for i = -4, 4 do local t = b:at(0, .3, .3, 0, 1, -14, i * 21) t:m(0, 0, 0, 1.8, .9, 7.6, i % 2 == 0 and TU or P1) t:m(0, -.1, 6.4, 1.5, .8, 1.3, ZO) t:m(0, -.2, 7.2, .9, .8, .8, PA) end
	kr(b, 0, 0, 0, 6, 5.4, P1) kr(b, 0, -.5, .8, 5.4, 3.6, P2) b:m(0, 0, .2, 6.2, 5.8, 1.3, PA) b:m(0, -3, .3, 2.2, .5, 1.1, ZL) -- pas mistrza
	local h = b:at(0, -.12, .5) h:m(0, 0, 0, 2, 2, 3.4, RJ) h:m(0, -.2, 2.8, 3.2, 3, 2.8, TUJ) h:m(0, -2, 3.2, 1.4, 1.6, 1.1, ZO) h:m(.5, -2, 1.2, 1, .9, 2.6, PA) if an == "pada" then for q = -1, 1, 2 do h:m(q * .9, -1.8, 4, .9, .4, .5, INK) end for i = 0, 2 do local a = i * 2.1 + f h:m(cos(a) * 3, sin(a) * 3, 7, 1.1, 1.1, 1.1, ZL) end else oczy(h, .95, -1.7, 3.8, .7, true, TUC) end
	h:m(0, 0, 5.4, 3.5, 3.3, .8, PA) for i = -1, 1 do h:at(i * .1, .06, .6, 0, 1, -16, i * 20):m(0, 0, 0, .9, .8, 3 - abs(i) * .8, ({ RO, ZO, RO })[i + 2]) end
	for q = -1, 1, 2 do local e, z = q < 0 and l or p, q < 0 and lz or pz b:m(q * 3.1, -1 - e * .5, 2.4 + z * .5, 1.5, 2.6 + max(0, e), 1.5, P1) kr(b, q * 2.5, -3.2 - e, 2.2 + z, 3.4, 3, PA) b:m(q * 2.5, -3.2 - e, 3.4 + z, 3.5, 1.2, .7, PAP) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- ---------- cukierek z piniaty; k = kolor, f 0-3 skacze ----------
function L.cukier(rot, f, k)
	local o = R.model(rot, 1.35) local z, q = ({ 0, 1.6, 2.4, 1.2 })[f + 1], ({ 1, .9, .96, 1.05 })[f + 1] local C = ({ RO, TUJ, ZO, PAL.a3fioj })[k]
	local b = o:at(0, 0, z * .1 + .06, 0, q, 0, f % 2 * 10 - 5) kr(b, 0, 0, 0, 4.4, 4, C) for i = 0, 2 do b:m(0, 0, .5 + i * 1.3, 4.6, 2.4, .6, PAP) end for s = -1, 1, 2 do b:m(s * 3, 0, 1.4, 1.6, 1, 1.4, C) b:m(s * 4.2, 0, .6, 1.2, 1.2, 3, C) end oczy(b, .9, -2.2, 1.8, .8, false) b:m(0, -2.4, .8, 1.6, .5, .9, INK) b:m(0, -2.6, 1.3, 1.2, .3, .4, PAP)
	return R.duszek(o, { prog = .55 })
end
-- gniazdo: piniata osioł na sznurku. f = buja się, z = 1 cała, 2 rozpruta
function L.pinata(f, z)
	local o = R.model(45, 1.75) local a = ({ 0, 9, 0, -9 })[f % 4 + 1]
	for q = -1, 1, 2 do o:m(q * 9, 2, 0, 3, 3, 1, PAL.a3kam) o:m(q * 9, 2, 1, 1.4, 1.4, 19, PAL.a3dre) for i = 0, 3 do o:m(q * 9, 2, 3 + i * 4, 1.7, 1.7, 1, i % 2 == 0 and RO or TU) end end o:m(0, 2, 19.4, 20, 1.6, 1.4, PAL.a3drej) for i = 0, 7 do o:m(-7.4 + i * 2.1, 1, 17.6 + i % 2 * .4, 1.4, .5, 1.9, ({ RO, ZO, TU, PAP })[i % 4 + 1]) end
	local b = o:at(0, .2, 1.95, 0, 1, 0, a) b:m(0, 0, -4.6, .7, .7, 5, KRE) local P = { RO, ZO, TU, PAP, PAL.a3fio }
	for i = 0, 4 do b:m(0, 0, -11.6 + i * 1.4, 10 + (i % 2) * .4, 5.4 + (i % 2) * .4, 1.3, P[i + 1]) end for q = -1, 1, 2 do for e = -1, 1, 2 do b:m(q * 3.6, e * 1.5, -15.4, 1.9, 1.9, 2, ZO) b:m(q * 3.6, e * 1.5, -13.6, 2, 2, 2.2, RO) end end
	b:m(-5.6, 0, -7, 3, 3.4, 3.4, TU) b:m(-6.8, 0, -4.6, 4.6, 3.8, 3.8, RO) b:m(-9, 0, -4.4, 1.6, 3, 2.4, KRE) for e = -1, 1, 2 do b:m(-5.8, e * 1.2, -1, 1.1, 1.1, 3, ZO) b:m(-7.6, e * 2, -2.6, 1.2, .5, 1.2, INK) end b:m(5.6, 0, -8.4, 1.4, 1.2, 4, ZO) b:m(-6.4, -2, -3, 2, .4, 1.6, PAP) b:m(-6.6, -2.2, -2.8, .9, .4, 1.2, INK)
	if z == 2 then b:m(1, -2.9, -11, 3.6, .6, 3.4, INK) for i = 0, 3 do b:m(i - .4, -3.3, -11.2 + i % 2 * 1.4, 1.2, .8, 1.2, P[i + 1]) o:m(-3 + i * 2.2, -3 - i % 2 * 1.4, 0, 1.4, 1.2, 1, P[i + 1]) end end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- ---------- rezerwowy z piłką. an: stoi 4 (podbija piłkę biodrem), idzie 8, kopie 2, szuka 4 (bez piłki, wypatruje) ----------
function L.gracz(rot, an, f)
	local o = R.model(rot, 1.75)
	local F, FC, FJ = PAL.a3oce, PAL.a3ocec, PAL.a3ocej local bob, tw, l, p, s = 0, 0, 14, 14, 0
	if an == "stoi" then bob, tw = f % 2 * .5, ({ 14, 0, -14, 0 })[f + 1] elseif an == "idzie" then local q = f / 8 * 2 * pi s, bob = sin(q), abs(sin(q)) * 1.2 l, p = 20 + s * 40, 20 - s * 40 elseif an == "kopie" then tw, l, p = f == 0 and 50 or -60, 80, 80 bob = f * .8 else tw, l = ({ 30, 0, -30, 0 })[f + 1], 150 end
	for q = -1, 1, 2 do o:m(q * 1.5, -.4 - s * q * 1.8, max(0, s * q), 1.9, 2.8, 1.2, FC) o:m(q * 1.5, 0 - s * q, 1, 1.8, 1.8, 1.8, F) o:m(q * 1.5, 0 - s * q, 1.4, 2.1, 2.1, .8, KRE) end
	local b = o:at(0, 0, .26 + bob * .1, tw) b:m(0, 0, 0, 5, 3.8, 4.8, F) kr(b, 0, 0, .3, 6.6, 1.9, TU) kr(b, 0, 0, .8, 6.9, .7, ZO) b:m(0, -2, 2.4, 3.2, .5, 2.4, FJ) b:at(0, .2, .1, 0, 1, -50):m(0, 0, 0, 1.3, 1.3, 5, FC) -- pas biodrowy
	local h = b:at(0, 0, .48, -tw * .6) h:m(0, 0, 0, 5.2, 4.4, 4, F) h:m(0, -2.4, .2, 2.8, 1, 1.6, FJ) h:m(0, -3, 1.2, 1.1, .5, .8, INK) oczy(h, 1.4, -2.3, 1.7, .85, false) for q = -1, 1, 2 do h:m(q * 1.9, .2, 3.8, 1.5, 1.2, 1.5, F) h:m(q * 1.9, -.5, 3.9, .8, .4, .9, RO) h:m(q * 2.7, -.6, 1.2, .3, 1, .8, PAL.a3cet) end for i = -1, 1 do h:m(i * 1.4, .8, 4, .8, .8, .3, PAL.a3cet) end h:m(0, -.1, 3, 5.5, 4.7, .9, TY) h:m(0, .6, 3.8, 1.4, 1.2, 1.8, TU)
	for q = -1, 1, 2 do local r = b:at(q * .27, 0, .42, 0, 1, -(q < 0 and l or p), q * 14) r:m(q * .4, 0, -3.2, 1.4, 1.4, 3.6, F) r:m(q * .4, 0, -3.6, 1.7, 1.7, 1.2, KRE) end
	if an == "stoi" then L.pilka(o, sin(f * pi / 2) * 4.6, -2, ({ 4, 9, 4, 9 })[f + 1], 3.4, f) elseif an == "idzie" then L.pilka(b, 4.6, -.6, 1.6, 3.4, 0) elseif an == "kopie" and f == 0 then L.pilka(o, 4.2, -2.6, 4, 3.4, 1) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- ---------- pociski i ślady ----------
function L.POC.a3kakao(f) local o = R.model(0, 1.4) local q = f % 2 * .5 kr(o, 0, 0, q, 3.4, 2.6, KA) o:m(0, 0, 2.4 + q, 1.8, 1.8, 1.2, KJ) o:m(-.6, -.8, 1 + q, 1.2, 1.2, 1.2, PAP) return R.duszek(o, { prog = .5 }) end
function L.POC.a3cuk(f) return L.cukier(f * 45, 1, f % 4 + 1) end
function L.POC.a3pilk(f) local o = R.model(45, 1.75) L.pilka(o, 0, 0, 0, 3.6, f) return R.duszek(o, { prog = .5 }) end

-- ---------- dane ----------
L.T = {
	a3chili = { n = "TOO SPICY", hp = 112, exp = 66, zl = { 29, 47 }, r = .7, wys = 1.9, pas = 3.2, prog = 7, hoj = 1, od = 21, go = 38, re = .2, glos = { "pisk", .4, 1.6 }, odr = .8, zyw = 10, kol = { PA, PJ, LI } },
	a3panc = { n = "ROLLADILLO", hp = 235, exp = 104, zl = { 38, 62 }, r = 1, wys = 1.9, pas = 3.4, prog = 10, hoj = 1, od = 22, go = 40, re = .3, glos = { "g_turla", .5, 1.4 }, odr = .3, panc = 35, kol = { PAL.a3kam, PAL.a3kamj, TJ, TY } },
	a3kubek = { n = "MUG SHOT", hp = 150, exp = 88, zl = { 33, 54 }, r = .85, wys = 2.3, pas = 3.8, prog = 11, hoj = 1, od = 24, go = 42, re = .3, glos = { "g_p1talerz", .4, 1.4 }, odr = .6, zyw = 20, kol = { TY, ZO, KA, PAP } },
	a3indyk = { n = "FEATHERWEIGHT", hp = 290, exp = 132, zl = { 48, 80 }, r = 1.05, wys = 3, pas = 4.2, prog = 10, hoj = 2, od = 20, go = 36, re = .3, glos = { "g_p2ptak", .5, .7 }, odr = .3, panc = 10, kol = { PAL.a3kakc, TU, PA, ZO } },
	a3cukier = { n = "SUGAR RUSH", hp = 74, exp = 30, zl = { 10, 18 }, r = .6, wys = 1.3, pas = 2.4, prog = 8, hoj = 0, od = 24, go = 40, re = .2, glos = { "g_p2chich", .4, 1.8 }, odr = 1, kol = { RO, TUJ, ZO, PAP } },
	a3pinata = { n = "PINATA PARTY", hp = 700, exp = 205, zl = { 78, 122 }, r = 1.6, wys = 3.4, pas = 6, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "a3cukier", kon = "PARTY OVER", kol = { RO, ZO, TU, PAP } },
	a3gracz = { n = "BENCH WARMER", hp = 215, exp = 124, zl = { 45, 74 }, r = .95, wys = 2.6, pas = 3.8, prog = 11, hoj = 2, od = 23, go = 40, re = .3, glos = { "g_p2chich", .5, .9 }, odr = .5, kol = { PAL.a3oce, TU, ZO, GU } },
}
L.KTO = { r = "a3chili a3chili a3chili", p = "a3panc a3panc", s = "a3panc a3chili a3chili", c = "a3kubek a3kubek a3chili", i = "a3indyk a3chili a3chili", j = "a3indyk a3kubek", m = "a3kubek a3panc a3chili", o = "a3gracz a3chili a3chili", w = "a3gracz a3gracz", x = "a3gracz a3indyk a3kubek", N = "a3pinata" }
L.STANY = { "a3zapal", "a3pali", "a3dyszy", "a3gryzie", "a3zwija", "a3toczy", "a3plecy", "a3chlust", "a3dolewa", "a3lewy", "a3prawy", "a3hak", "a3pada", "a3skok", "a3kopie", "a3szuka" }

-- ---------- ruch ----------
local RU = L.RU
local PARA, CUK = { PAP, KJ, KA }, { RO, TUJ, ZO, PAP }
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local stan, odp = Na.stan, Na.odp
	local cPA, cZO, cKA, cRO = O.c(PA), O.c(ZO), O.c(KJ), O.c(RO)
	-- papryczka: zapala się i szarżuje zakosami, zostawiając ogień; potem dyszy z językiem na wierzchu
	function RU.a3chili(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a3zapal" then
			obrot(w, G.cel(w, dx, dy), 400 * dt) w.z = abs(sin(w.t * 16)) * .2 if w.kro == 0 then w.kro = 1 G.dzwiek("ogien", .5, 1.5) end if w.t > .5 then w.z = 0 w.stro = los(0, 1) < .5 and -1 or 1 w.kr0 = G.kat(dx, dy) stan(w, "a3pali") end
		elseif w.stan == "a3pali" then
			local x, y = G.kier(w.kr0 + sin(w.t * 9) * 46 * w.stro) w.rot = G.kat(x, y) idz(w, x, y, 9, dt)
			if w.t > w.kro * .17 and w.kro < 7 then w.kro += 1 Be.kaluza(w.x, w.y, .95, 2.4, { dmg = sila(w, 5, 7), ef = "ogien", kolor = cPA, moc = w.mo }) sypnij(w.x, w.y, .5, 3, { ZL, PA, PAL.blyskj }, 4) end
			if d < 1.4 and not w.traf then w.traf = true G.boli(sila(w, 15, 20), x, y, 6, w, "ogien", w.mo) end if w.t > 1.2 then w.traf = nil stan(w, "a3dyszy") end
		elseif w.stan == "a3dyszy" then if w.kro == 0 then w.kro = 1 G.dzwiek("g_p4para", .4, 1.6) end if w.t > 1.3 then stan(w, "stoi") w.odp, w.lot = los(.2, .5), los(3, 5) end
		elseif w.stan == "a3gryzie" then
			if w.t > .25 and w.kro == 0 then w.kro = 1 w.sx, w.sy = G.kier(w.rot) if d < 1.9 then G.boli(sila(w, 11, 15), w.sx, w.sy, 5, w) end G.dzwiek("g_p3mlask", .4, 1.7) end if w.t > .55 then stan(w, "stoi") w.odp = los(.4, .8) end
		elseif gon then
			local got = odp(w, dt, .3) w.lot = (w.lot or los(.5, 3)) - dt obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.lot <= 0 and d > 2.4 and d < 8 then stan(w, "a3zapal") return end
			if d < 1.7 and got then stan(w, "a3gryzie") return end
			if d > 1.4 then w.stan = "idzie" local a = sin(G.czas() * 5 + w.dx * 3) * .4 gonKota(w, dx - dy * a, dy + dx * a, 6, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- pancernik: zwija się, kręci w miejscu i toczy prosto; gdy trafi w ścianę albo chybi, ląduje na grzbiecie
	function RU.a3panc(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a3zwija" then
			obrot(w, G.cel(w, dx, dy), 500 * dt) if w.kro < 3 and w.t > .1 + w.kro * .2 then w.kro += 1 G.dzwiek("g_turla", .4, 1 + w.kro * .2) sypnij(w.x, w.y, .7, 4, { PAL.a3krec, PAL.a3ziec }, 5) end
			if w.t > .6 then local X, Y = G.za(w, .4) w.rot = G.kat(X - w.x, Y - w.y) w.sx, w.sy = G.kier(w.rot) w.ln = Na.wolno(G, w.x, w.y, w.sx, w.sy, 11) Be.pas(w.x, w.y, w.rot, max(2, w.ln), 1.05, .42, sila(w, 22, 28), w, function() G.wstrzas(3) end, { kolor = cZO }) stan(w, "a3toczy") end
		elseif w.stan == "a3toczy" then
			if w.t > .38 then local v = max(2, w.ln) / .45 G.rusz(w, w.sx * v * dt, w.sy * v * dt) if los(0, 1) < dt * 40 then sypnij(w.x, w.y, .5, 2, { PAL.a3krec, PAL.a3kam }, 5) end end
			if w.t > .85 then w.vod = w.ln < 10.5 G.dzwiek(w.vod and "uderzenie" or "g_turla", .7, .9) if w.vod then G.wstrzas(3) sypnij(w.x, w.y, .8, 10, { PAL.a3kam, ZO }, 7) end stan(w, "a3plecy") end
		elseif w.stan == "a3plecy" then w.z = w.t < .4 and sin(w.t / .4 * pi) * .8 or 0 if floor(w.t / .3) ~= w.kro then w.kro = floor(w.t / .3) G.dzwiek("g_nozki", .3, 1.4) end if w.t > (w.vod and 1.9 or 1.1) then w.z = 0 stan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then
			local got, r = odp(w, dt, .5), obrot(w, G.cel(w, dx, dy), 300 * dt)
			if got and d < 8.5 and abs(r) < 50 then stan(w, "a3zwija") return end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, 4.4, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- kubek: chlusta gorącym kakao (trzy placki w rzędzie, coraz dalej), po dwóch razach jest pusty i miesza nowe
	function RU.a3kubek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a3chlust" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 360 * dt) end
			if w.kro == 0 and w.t > .4 then w.kro = 1 w.ile2 = (w.ile2 or 0) + 1 G.dzwiek("g_p1chlup", .7, 1) local x, y = G.kier(w.rot) local r0 = max(2, d - 2.2)
				for i = 0, 2 do local X, Y = w.x + x * (r0 + i * 2.1), w.y + y * (r0 + i * 2.1) local t = .55 + i * .16 table.insert(poc, { typ = "a3kakao", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = t, kto = w }) Be.strefa(X, Y, 1.25, t, sila(w, 17, 22), w, function(u, v) sypnij(u, v, .9, 8, PARA, 5) G.dzwiek("g_plusk", .4, 1.4) Be.kaluza(u, v, 1.1, 3, { dmg = sila(w, 3, 4), ef = "ogien", kolor = cKA, moc = w.mo }) end, cKA) end end
			if w.t > .95 then if w.ile2 >= 2 then w.ile2 = 0 stan(w, "a3dolewa") else stan(w, "stoi") w.odp = los(.7, 1.2) end end
		elseif w.stan == "a3dolewa" then if floor(w.t / .25) ~= w.kro then w.kro = floor(w.t / .25) G.dzwiek("g_drzewo", .3, 1.6) end if w.t > 1.7 then stan(w, "stoi") w.odp = .3 end
		elseif gon then
			local got, r = odp(w, dt, .5), obrot(w, G.cel(w, dx, dy), 320 * dt)
			if got and d < 9.5 and abs(r) < 40 then stan(w, "a3chlust") return end
			if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 4.8, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) else w.stan = "stoi" end
		else return true end
	end
	-- indyk: lewy, prawy, a potem podbródkowy z doskoku; po haku traci równowagę
	function RU.a3indyk(w, dt, dx, dy, d, gon)
		w.t += dt
		local function cios(luk, ro, dl, a, b, nast, co)
			if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) Be.stozek(w.x, w.y, w.rot, luk, ro, dl, sila(w, a, b), w, function() G.dzwiek("uderzenie", .6, nast == "a3pada" and .8 or 1.3) if nast == "a3pada" then G.wstrzas(4) end local x, y = G.kier(w.rot) sypnij(w.x + x * 2, w.y + y * 2, .5, 5, { PA, PAP, ZO }, 5) end, { kolor = cPA }) end
			if w.t > dl * .6 and w.t < dl + .05 and d > 1.7 then local x, y = G.kier(w.rot) G.rusz(w, x * 8 * dt, y * 8 * dt) end if w.t > co then stan(w, nast) end
		end
		if w.stan == "a3lewy" then cios(60, 3.2, .4, 15, 19, "a3prawy", .55) elseif w.stan == "a3prawy" then cios(60, 3.4, .36, 15, 19, "a3hak", .6) elseif w.stan == "a3hak" then cios(84, 3.9, .6, 28, 35, "a3pada", .95) w.z = w.t > .5 and w.t < .9 and sin((w.t - .5) / .4 * pi) * .9 or 0
		elseif w.stan == "a3pada" then w.z = 0 if w.kro == 0 then w.kro = 1 G.dzwiek("g_p2ptak", .5, .6) end if w.t > 1.3 then stan(w, "stoi") w.odp = los(.4, .9) end
		elseif gon then
			local got, r = odp(w, dt, .4), obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 3.1 and abs(r) < 45 then stan(w, "a3lewy") return end
			if d > 2.1 then w.stan = "idzie" local a = sin(G.czas() * 4 + w.dx) * .5 gonKota(w, dx - dy * a, dy + dx * a, 5.2, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- cukierek: skacze na kotka; zlepia łapy, a trafiony pęka w okruchy
	function RU.a3cukier(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a3skok" then
			if w.kro == 0 then w.kro = 1 w.x0, w.y0 = w.x, w.y local q = min(1, 3.6 / max(.1, d)) w.cx, w.cy = G.wolne(w.x + dx * q, w.y + dy * q) Be.strefa(w.cx, w.cy, 1, .45, sila(w, 11, 15), w, function(X, Y) G.dzwiek("g_pop", .3, 1.6) sypnij(X, Y, .6, 5, CUK, 4) end, cRO) end
			local e = min(1, w.t / .45) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 1.3 if w.t > .5 then w.z = 0 stan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then local got = odp(w, dt, .3) obrot(w, G.cel(w, dx, dy), 420 * dt) if got and d < 4 then stan(w, "a3skok") return end if d > 1.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- rezerwowy: kopie piłkę, która skacze trzy razy po linii; potem wypatruje, gdzie poleciała, i dostaje nową
	function RU.a3gracz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a3kopie" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
			if w.kro == 0 and w.t > .4 then w.kro = 1 G.dzwiek("g_p1balon", .8, .7) G.dzwiek("rzskora", .6, .8) local X, Y = G.za(w, .5) local a, b = X - w.x, Y - w.y local r = max(1, sqrt(a * a + b * b)) a, b = a / r, b / r r = max(3, min(r, 8))
				local function skok(x, y, k, dl) local X1, Y1 = x + a * (k == 1 and r or 3.2), y + b * (k == 1 and r or 3.2) if G.wysokie(X1, Y1) then sypnij(x, y, .6, 8, { GU, GJ }, 6) return end table.insert(poc, { typ = "a3pilk", x = x, y = y, z = 2, X0 = x, Y0 = y, X = X1, Y = Y1, t = 0, dl = dl, kto = w }) Be.strefa(X1, Y1, 1.7 - k * .12, dl, sila(w, 22, 28), w, function(u, v) G.wstrzas(2) G.dzwiek("g_p1balon", .7, .8 + k * .15) sypnij(u, v, .9, 7, { PAL.a3krec, GJ }, 5) if k < 3 then skok(u, v, k + 1, .42) end end, cZO) end
				skok(w.x, w.y, 1, .7) end
			if w.t > .8 then stan(w, "a3szuka") end
		elseif w.stan == "a3szuka" then if w.t > 1.9 then stan(w, "stoi") w.odp = los(.3, .7) G.dzwiek("g_p2pstryk", .4, 1.2) end
		elseif gon then
			local got, r = odp(w, dt, .5), obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 10 and abs(r) < 40 then stan(w, "a3kopie") return end
			if d > 7.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) elseif d < 3.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.8, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.a3pinata = N.gniazdo
	if L.startBossa then L.startBossa(N, RU) end
end
-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	local an, f = "stoi", floor(czas * 3 + w.faza) % 4
	if ty == "a3chili" then
		if st == "idzie" then an, f = "biegnie", floor(w.faza * 1.1) % 8 elseif st == "a3zapal" or st == "a3pali" then an, f = "pali", floor(czas * 12) % 2 elseif st == "a3dyszy" then an, f = "dyszy", floor(czas * 6) % 4 elseif st == "a3gryzie" then an, f = "biegnie", 2 end
		return duszek(`a3chi{an}{r}{f}`, L.chili, r * 22.5, an, f)
	elseif ty == "a3panc" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .9) % 8 elseif st == "a3zwija" then if t < .16 then an, f = "zwija", t < .08 and 0 or 1 else an, f = "kula", floor(t * 20) % 4 end elseif st == "a3toczy" then an, f = "kula", floor(t * 18) % 4 elseif st == "a3plecy" then an, f = "plecy", floor(czas * 7) % 2 end
		return duszek(`a3pan{an}{r}{f}`, L.panc, r * 22.5, an, f)
	elseif ty == "a3kubek" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "a3chlust" then an, f = "chlusta", t < .4 and 0 or 1 elseif st == "a3dolewa" then an, f = "dolewa", floor(t * 8) % 4 end
		return duszek(`a3kub{an}{r}{f}`, L.kubek, r * 22.5, an, f)
	elseif ty == "a3indyk" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "a3lewy" then an, f = t > .3 and t < .5 and "lewy" or "stoi", 0 elseif st == "a3prawy" then an, f = t > .26 and t < .5 and "prawy" or "stoi", 0 elseif st == "a3hak" then an, f = t > .5 and "hak" or "prawy", 0 elseif st == "a3pada" then an, f = "pada", floor(czas * 5) % 2 end
		return duszek(`a3ind{an}{r}{f}`, L.indyk, r * 22.5, an, f)
	elseif ty == "a3cukier" then local k = floor(w.dx * 7) % 4 + 1 f = (st == "idzie" or st == "a3skok") and floor(czas * 9 + w.dx) % 4 or floor(czas * 4 + w.dx) % 4 return duszek(`a3cuk{r}{f}{k}`, L.cukier, r * 22.5, f, k)
	elseif ty == "a3pinata" then local z = w.hp > w.mhp * .5 and 1 or 2 f = floor(czas * 4) % 4 return duszek(`a3pin{f}{z}`, L.pinata, f, z)
	elseif ty == "a3gracz" then
		if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8 elseif st == "a3kopie" then an, f = "kopie", t < .4 and 0 or 1 elseif st == "a3szuka" then an, f = "szuka", floor(czas * 3) % 4 else f = floor(czas * 5) % 4 end
		return duszek(`a3gra{an}{r}{f}`, L.gracz, r * 22.5, an, f)
	end
	return L.rysujBossa(w, duszek, czas, r)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	local function seria(k, fn, l2) for r = 0, 15 do for an, n in l2 do for f = 0, n - 1 do d(`{k}{an}{r}{f}`, fn, r * 22.5, an, f) end end end end
	seria("a3chi", L.chili, { stoi = 4, biegnie = 8, pali = 2, dyszy = 4 }) seria("a3pan", L.panc, { stoi = 4, idzie = 8, kula = 4, zwija = 2, plecy = 2 }) seria("a3kub", L.kubek, { stoi = 4, idzie = 8, chlusta = 2, dolewa = 4 }) seria("a3ind", L.indyk, { stoi = 4, idzie = 8, lewy = 1, prawy = 1, hak = 1, pada = 2 })
	for f = 0, 3 do for z = 1, 2 do d(`a3pin{f}{z}`, L.pinata, f, z) end for r = 0, 15 do for k = 1, 4 do d(`a3cuk{r}{f}{k}`, L.cukier, r * 22.5, f, k) end end end
	if O.gdzie == "azt3" then seria("a3gra", L.gracz, { stoi = 4, idzie = 8, kopie = 2, szuka = 4 }) end
	if L.zadaniaBossa then L.zadaniaBossa(d) end
end
-- ---------- losowa mapa: wielkie boisko, trybuny, mury z obręczami ----------
L.ODC = { PAL.a3kre, .08 }
L.LOSUJ = { gr = { r = 3, p = 3, s = 3, c = 3, i = 4, j = 2, m = 3, o = 4, w = 2, x = 3 }, ile = 36, N = 2, boss = "M", duze = "EAE", staw = 2, jez = 1, bagno = 0 }
L.KRAJ = {
	rozstaw = 5.6, prog = 6.2,
	-- kamienny bruk w pasy, przy ścianach ziemia; na arenie boisko z liniami
	zie = function(x, y, q)
		if q.r then
			local a, b, r = abs(q.dx), abs(q.dy), q.r
			if r < 3 then return r > 2 and "a3kre" or "a3tyk", 1 end
			if b < .6 and r < 17 then return "a3kre", 1 end
			if r > 16 and r < 17.2 then return "a3kre", 1 end
			if r < 16 then if a > 7.4 and a < 8.6 then return "a3zol", 1 end return (floor(x / 2) + floor(y / 2)) % 2 == 0 and "a3tyk" or "a3zie", 1 end
			return q.k == 1 and "a3kamj" or "a3kam", 1
		end
		if q.mokro then return "a3kamc", 0 end
		if q.sz < 1.7 then return q.sz < .6 and "a3kre" or q.k == 1 and "a3kamj" or "a3krec", 1 end
		if q.rd and q.rd > 9 and q.rd < 10.4 then return "a3tur", 1 end
		if q.rd and q.rd < 2.6 then return "a3tyk", 1 end
		if q.dw < 1.6 then return q.k == 1 and "a3lis" or "a3ziec", 0 end
		return q.s > .3 and "a3zie" or q.s < -.4 and (q.k == 1 and "a3kamj" or "a3krec") or q.k == 1 and "a3kam" or "a3ziej", 1
	end,
	spod = function(_, _, q) return q.k == 1 and "a3ziec" or "a3lis" end,
	woda = { "a3wod", "a3wodc", "a3wod" }, brzeg = { "kwietnik", .1, "blok", .12 }, naWodzie = { { "lotos", .1 } },
	sciany = { { "ognisko", 12, 12 }, { "maszt", 12, 11 }, { "blok", 14, 7 }, { "kwietnik", 12, 8 }, { "stela", 8, 11 }, { "gracz", 5, 15 }, { "pilki", 6, 14 }, { "obrecz", 6, 13 }, { "suszarka", 5, 13 } },
	luz = { { "glif", 26, 4.4 }, { "platki", 46, 2.4 }, { "kepa", 36, 2.2 }, { "dywanik", 8, 7 }, { "ziarna", 14, 4 } },
	jezioro = { "fontannaD" },
	arena = { tyl = { "trybunaD", "piramidaD" }, mur = { { "obrecz", 4 }, { "maszt", 5 }, { "ognisko", 4 }, { "pilki", 2 }, { "gracz", 2 } }, luz = { { "platki", 6 } }, krag = {}, tron = true },
	duza = { tyl = { "piramidaD" }, mur = { { "maszt", 3 }, { "ognisko", 2 }, { "obrecz", 2 } }, krag = { { "glif", 6.4, 8 } } },
	tematy = {
		{ tyl = { "piramidaD" }, mur = { { "stela", 2 }, { "ognisko", 2 } }, luz = { { "glif", 4 } } }, -- platforma
		{ tyl = { "trybunaD" }, mur = { { "pilki", 1 }, { "maszt", 3 } }, luz = { { "platki", 6 } } }, -- trybuna
		{ mur = { { "obrecz", 3 }, { "pilki", 1 }, { "gracz", 1 } }, luz = { { "dywanik", 1 } } }, -- boisko treningowe
		{ tyl = { "domD" }, mur = { { "kwietnik", 2 }, { "suszarka", 1 }, { "czekolada", 1 } }, luz = { { "dywanik", 2 } } }, -- dom
		{ tyl = { "fontannaD" }, mur = { { "kwietnik", 4 } }, luz = { { "platki", 10 } } }, -- fontanna
		{ mur = { { "gracz", 4 }, { "ognisko", 2 } }, luz = { { "glif", 6 } } }, -- aleja mistrzów
	},
}
-- ---------- kot z zadaniem: sędzia liniowy bez chorągiewki ----------
local function flaga(f)
	local o = R.model(35, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local w = ({ 0, .5, 0, -.5 })[f % 4 + 1] local b = o:at(0, 0, .2 + z * .1, 0, 1, 0, -14)
	b:m(-3, 0, 0, 1.2, 1.2, 12, PAL.a3drej) b:m(-3, 0, -.6, 1.8, 1.8, 3, PAL.a3dre) b:m(-3, 0, 11.6, 1.9, 1.9, 1.2, ZL)
	for i = 0, 3 do for j = 0, 2 do b:m(-1.4 + i * 2, w * i * .5, 5 + j * 2, 2.1, .7, 2.1, (i + j) % 2 == 0 and PA or ZO) end end
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8.4, sin(a) * 8.4, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a3kot3", n = "LINUS MANN",
	nowe = "I am the line judge.\nSomebody took my flag.\nNow nobody is offside.\nIt is chaos out there!", ma = "Red and yellow squares.\nWithout it I just stand\nhere and point. People\nthink I am lost.", gotowe = "My flag! You, sir, are\noffside. Sorry, habit.\nThank you.", koniec = "The coach always argues.\nI always win. I have a flag.",
	ile = function() return require(script.Parent.Kampania).st.a3kon and 1 or 0 end, trzeba = 1, zl = 13300, exp = 1700,
	rzecz = { k = "a3kon", tab = "LINE FLAG", n = "FLAG FOUND", m = flaga }, nag = "helms", jak = 5,
}
L.RADAK = "The line flag glitters on one of the side glades."
L.KOT = { "a3kot3", function(fut)
	return { fut = fut("czarny"), stroj = { t = PAP, n = INK, b = PAP, szal = PA },
		-- koszulka w pionowe pasy, gwizdek i zegarek
		tulow = function(b) for i = -2, 2 do if i % 2 == 0 then b:m(i * 1.7, -3.1, -.2, 1.5, .5, 7, INK) b:m(i * 1.7, 3.1, -.2, 1.5, .5, 7, INK) end end b:m(0, -3.6, 4.2, 1.6, 1, 1.4, ZL) b:m(3.4, -3.4, 1.4, 1.8, .5, 1.8, PAL.a3niej) b:m(3.4, -3.7, 1.8, .6, .4, 1, INK) end,
		glowa = function(h) h:m(0, .2, 9.6, 9.4, 8.6, 1.8, INK) h:m(0, .2, 11.2, 7.6, 6.8, 1.4, INK) h:m(0, -5, 9.6, 8, 3.4, .7, PA) h:m(0, -4.4, 10.3, 2, .5, 1.4, ZO) for q = -1, 1, 2 do h:m(q * 2.6, -5.3, 5.4, 2.6, .5, .5, PAP) end end }
end }

local Bo = require(script.Parent.Azt3b)
for k, q in Bo.T do L.T[k] = q end for k, f in Bo.POC do L.POC[k] = f end for _, q in Bo.STANY do table.insert(L.STANY, q) end
L.startBossa, L.rysujBossa, L.zadaniaBossa, L.duszki, L.GLOSY = Bo.start, Bo.rysuj, Bo.zadania, Bo.duszki, require(script.Parent.Azt3g)
L.SCENKI, L.SMIERC = Bo.SCENKI, Bo.SMIERC
L.BOSS, L.WEJ = "a3coach", "never lost a match. he also keeps the score"
L.RADA = "Keep hitting the ball back until it turns gold, then send it through a stone ring. Never touch him while he whistles."
function L.podloga(ekran) Na.napisy(ekran, O) end
for k, q in Rz do L[k] = q end -- skrzynie, krata, rupiecie, schowki, teren
return L
