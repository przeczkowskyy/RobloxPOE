--!native
--!optimize 2
-- Wygląd ALLEY BABY: szary kocur-złodziej z zaułka, w czarno-białe łaty, z opaską na oku, naderwanym uchem, czerwoną chustą i ogonem w pręgi. Na spodniach czerwona łata, na plecach siatka z dzbanami.
-- Tu są też: dzbany (zwykłe, z łapkami, z oczami, wielki), skalne drzwi, fala złota, płomienie i HOT TEAPOT (zwykły potwór).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local FU, FUC, FUJ = PAL.p2paw, PAL.p2pawc, PAL.p2pawj
local PY, PN = PAL.p2pysk, PAL.p2pyskn
local CZ, CZC, IN, INJ, KA, KAC = PAL.czer, PAL.czerc or PAL.p2flamc, PAL.pindygo, PAL.pindygoj, PAL.p2kaf, PAL.p2kafc
local TE, TEC, TEJ, TU, TUJ = PAL.pterak, PAL.pterakc, PAL.pterakj, PAL.pturkus, PAL.pturkusj
W.K = 2.6
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end

-- ---------- dzban: s = wielkość, b = barwy { ciało, pas, wzór }, zat = czy z zatyczką ----------
local BD = { { TE, TEJ, PAP }, { TU, TUJ, ZL }, { TEC, TE, ZL } }
W.BD = BD
local PROF = { { 3.4, 0, .9, 1 }, { 5.2, .9, 1.1, 1 }, { 6.4, 2, 1.5, 2 }, { 6.8, 3.5, 1.2, 3 }, { 6.4, 4.7, 1.3, 2 }, { 5, 6, 1, 1 }, { 3.2, 7, 1, 1 }, { 2.8, 8, .7, 3 }, { 4.2, 8.7, .8, 2 } }
local function dzb(o, x, y, z, s, b, zat)
	for _, q in PROF do kr(o, x, y, z + q[2] * s, q[1] * s, q[3] * s, b[q[4]]) end
	for i = 0, 5 do local a = i * pi / 3 o:m(x + cos(a) * 3.15 * s, y + sin(a) * 3.15 * s, z + 3.7 * s, 1 * s, 1 * s, .8 * s, b[1]) end
	for q = -1, 1, 2 do o:m(x + q * 2.9 * s, y, z + 6.6 * s, 2 * s, .8 * s, .7 * s, b[1]) o:m(x + q * 3.6 * s, y, z + 5.4 * s, .7 * s, .8 * s, 1.8 * s, b[1]) end
	if zat then kr(o, x, y, z + 9.3 * s, 2.6 * s, .9 * s, PAL.skora) else o:m(x, y, z + 9.4 * s, 2.4 * s, 2.4 * s, .2, INK) end
end
W.dzb = dzb

-- ---------- kocur ----------
local function glowa(h, p)
	local us, oc = p.us or 0, p.oc or 0
	h:m(0, .4, 0, 7.8, 6.2, 6, FU) h:m(0, .2, .8, 9, 5.4, 4, FU) h:m(0, -.4, 1, 7.4, 6.2, 4, FU)
	-- czarna łata pod opaską, biały pysk, różowy nos
	h:m(2.6, -.7, 2.6, 3.4, 6, 3.6, FUC) h:m(-2.8, 2, 1.4, 3.6, 3.4, 4.4, FUC)
	h:m(0, -3.6, .6, 4.4, 1.4, 2.2, FUJ) for q = -1, 1, 2 do h:m(q * 1.2, -4.2, .8, 2.1, 1.4, 1.8, FUJ) end h:m(0, -3.5, 2.6, 1.3, 1, 2.4, FUJ) h:m(0, -4.9, 2.1, 1.4, .7, .9, PAL.roz)
	h:m(0, -3.2, -.5 - us * 1.4, 3.4, 2, 1.3, FUJ)
	if us > 0 then h:m(0, -3.7, .8 - us * 1.4, 2.8, 1.6, us * 1.4, INK) h:m(0, -4, .7 - us * 1.4, 1.6, 1.2, .4, PAL.roz) h:m(-1, -4.5, .9 - us * .8, .6, .5, us * .8, PAP) h:m(1, -4.5, .9 - us * .8, .6, .5, us * .8, ZL) else h:m(1.1, -4.9, .2, .6, .4, .9, PAP) end
	for q = -1, 1, 2 do for i = 0, 1 do h:at(q * .24, -.42, .13 + i * .07, q * 14, 1, 0, q * (6 - i * 16)):m(q * 1.6, 0, 0, 3.4, .35, .35, PAP) end end
	-- jedno oko złote, drugie pod opaską
	if oc == 2 then for e = -1, 1, 2 do h:at(-.19, -.38, .42, 0, 1, 0, e * 45):m(0, 0, -1.3, .7, .5, 2.6, INK) end
	elseif oc == 1 then h:m(-1.9, -3.8, 3.8, 2.4, .5, .7, INK)
	else h:m(-2.1, -3.6, 2.5, 2.8, .5, 2.6, ZL) h:m(-1.9 + (p.pat or 0), -3.9, 2.6, oc == 3 and .7 or 1.2, .4, 2.3, INK) h:m(-2.4 + (p.pat or 0), -4.1, 4, .7, .3, .7, PAP) end
	h:at(-.22, -.38, .53, 0, 1, 0, (p.brw or 12) * .7):m(0, 0, 0, 3, .8, .7, FUC)
	h:m(2, -3.8, 2.7, 2.8, .7, 2.6, INK) h:m(1.7, -4.2, 4.2, .7, .3, .6, PN) h:at(.38, -.34, .44, 0, 1, 0, -34):m(0, 0, 0, 2.4, .6, .7, INK) h:at(.04, -.36, .5, 0, 1, 0, 14):m(0, 0, 0, 1.6, .5, .6, INK)
	-- czerwona opaska na czole, nad nią łaciate czoło i duże uszy; prawe naderwane, z kolczykiem
	h:m(0, .3, 5.3, 8.4, 6.8, 1.3, CZ) for i = -1, 1 do h:m(i * 2.6, -3.1, 5.5, .8, .4, .8, PAP) end h:m(-1.6, .5, 6.6, 4, 5, .8, FU) h:m(1.8, .5, 6.6, 3.4, 5, .8, FUC)
	for q = -1, 1, 2 do local u = h:at(q * .28, .06, .62, 0, 1, 0, q * 14) local k = q > 0 and FUC or FU
		u:m(0, 0, 0, 3.8, 2, 1.8, k) u:m(q * .3, 0, 1.7, 3, 1.8, 1.4, k) u:m(0, -1, .4, 2.2, .4, 2.4, PAL.roz)
		if q < 0 then u:m(-.6, 0, 3, 2, 1.6, 1.4, k) u:m(-.9, 0, 4.3, 1, 1.4, 1.1, k) else u:m(-.7, 0, 3, 1, 1.4, 1.2, k) u:m(1.5, 0, 3, .8, 1.4, .6, k) kr(u, 2.2, -.4, .6, 1.4, 1.4, ZL) end end
	local w = h:at(0, .36, .57, 0, 1, -18, (p.ch or 0)) w:m(0, .4, 0, 2, 1.6, 1.6, CZ) for q = -1, 1, 2 do w:at(0, .1, 0, 0, 1, -14, q * 26):m(0, 0, -4.6, 1.7, .9, 4.8, q > 0 and CZ or PAL.p2flamc) end
end
local function reka(t, q, a, b, f) local r = t:at(q * .46, -.02, .74, 0, 1, -a, -q * b) kr(r, 0, 0, -3.4, 3.6, 4, FU) r:m(0, 0, -7, 2.6, 2.6, 3.8, FU) kr(r, 0, 0, -2.4, 3.8, 1, q > 0 and FUC or FU) r:m(0, 0, -5.6, 3, 3, 1, ZL) kr(r, 0, 0, -9, 3.4, 2.4, FUJ) if f then f(r:at(0, 0, -.84)) end return r end
-- ogon: wysoko w górę, w czarne pręgi, z białym końcem; m = jak bardzo macha
local function ogon(o, x, y, z, mch, og) local c = o:at(x, y, z, 0, 1, -118) for i = 0, 9 do kr(c, 0, 0, 0, 1.9, 2, i > 7 and FUJ or i % 3 == 2 and FUC or FU) if i == 6 then kr(c, 0, 0, .4, 2.4, 1, ZL) end c = c:at(0, 0, .17, 0, 1, i < 5 and 18 or -20, mch) end kr(c, 0, 0, 0, 1.7, 1.2, FUJ) if og then kr(c, 0, 0, 1, 3, 2, PAL.ogien) kr(c, 0, 0, 2.4, 2, 2, PAL.ogienj) end end
-- p: t, b = pochył, n = krok nóg, rl, rp = ręce { w przód, w bok }, fl, fp = co w ręce, siat = siatka z dzbanami, c4 = na czterech
local function kocur(o, p)
	local s = p.t0 and o:at(0, 0, p.z0 or 0, 0, 1, p.t0, p.b0 or 0) or o
	s = s:at(0, 0, (p.z or 0) * .1)
	local n = p.n or { 0, 0 }
	for q = -1, 1, 2 do local e = q < 0 and n[1] or n[2] local u = max(0, e) * 1.4
		local g = s:at(q * .26, 0, .36, 0, 1, -e * 34 - (p.kuc or 0), q * (p.roz or 0))
		kr(g, 0, 0, -1.6, 4.4, 3, IN) g:m(0, 0, -2.2, 3.4, 3.4, .9, ZL) g:m(0, 0, -3.4, 2, 2, 1.6, FU) g:m(0, -.7, -4.1 + u * .3, 3, 4, 1.4, FUJ) end
	local t = s:at(0, 0, p.bz or .42, 0, 1, p.t or 0, p.b or 0)
	kr(t, 0, .2, -.6, 7.4, 3, IN) kr(t, 0, .2, 2.2, 7.2, 1.4, CZ) t:m(2.4, -3.8, .4, 1.6, .7, 2.4, CZ)
	kr(t, 0, 0, 3.4, 7.4, 3, FU) kr(t, 0, 0, 6.2, 8, 2.4, FU) t:m(0, -3.2, 3.6, 3.6, 1.4, 4.4, FUJ) for q = -1, 1, 2 do t:m(q * 3.3, -.4, 3.4, 2, 7, 5.2, KAC) t:m(q * 2.4, -4, 3.4, .7, .6, 5, ZL) end t:m(0, 3.6, 3.4, 7, 1, 5.2, KAC)
	-- spodnie z wielką czerwoną łatą na szwach
	for q = -1, 1, 2 do t:m(q * 1.6, 3.8, -.8, 3, 1.8, 3, IN) end t:m(.3, 4.8, -.4, 4, .5, 2.6, PY) for i = -1, 1 do t:m(.3 + i * 1.4, 5.1, -.6, .4, .3, .7, PAP) t:m(.3 + i * 1.4, 5.1, 1.8, .4, .3, .7, PAP) end
	ogon(t, 0, .42, .24, p.mch or 6, p.og)
	if p.siat ~= false then local k = t:at(0, .5, .34, 0, 1, -8) for _, q in { { -2.6, 2.4, 0, 1 }, { 2.6, 2.4, 0, 2 }, { 0, 2.6, 4.4, 3 } } do dzb(k, q[1], q[2], q[3], .62, BD[q[4]], true) end for i = -1, 1 do k:m(i * 3, 5, 0, .5, .6, 8, PAL.skora) end for i = 0, 2 do k:m(0, 5, i * 3 + .6, 8.4, .6, .5, PAL.skora) end end
	local a, b = p.rl or { 18, 18 }, p.rp or { 18, 18 }
	reka(t, -1, a[1], a[2], p.fl) reka(t, 1, b[1], b[2], p.fp)
	local h = p.h or { 0, 0, 0 }
	glowa(t:at(0, p.hy or -.22, p.hz or .82, h[1], 1, h[2], h[3]), p)
	return s, t
end
W.kocur = kocur
local function nad(o, b, e) dzb(o:at(0, -.1, 1.9 + (e or 0), 0, 1, 0, 0), 0, 0, 0, 1.15, BD[b or 1], true) end -- wielki dzban nad głową
local POZA = {}
function POZA.stoi(f) local e = sin(f * pi / 2) return { t = 14, b = e * 2, rl = { 24 + e * 4, 16 }, rp = { 24 - e * 4, 16 }, h = { e * 7, -8, 0 }, pat = f == 3 and .3 or 0, oc = f == 4 and 1 or 0, mch = 6 + e * 7 } end
-- na czterech łapach, w podskokach
function POZA.idzie(f) local e = sin(f * pi / 4) local u = cos(f * pi / 4) return { t = 58 + u * 7, bz = .46, z = abs(e) * 1.4, n = { e, -e }, kuc = 10, rl = { 62 - e * 36, 6 }, rp = { 62 + e * 36, 6 }, h = { 0, -50 - u * 7, 0 }, hy = -.16, mch = e * 12, ch = e * 20 } end
-- wali dzbanem: 0-1 dzban nad głową, 2 cios, 3 stoi z uchem w łapie
function POZA.wali(f)
	if f < 2 then return { t = -8 - f * 4, rl = { 172, -8 }, rp = { 172, -8 }, h = { 0, -6, 0 }, us = .7, brw = 18, oc = 3, dz = 1, dzh = f * .06 }
	elseif f == 2 then return { t = 52, bz = .4, n = { 1, -.6 }, rl = { 64, -6 }, rp = { 64, -6 }, h = { 0, -30, 0 }, us = 1, brw = 18, oc = 1 } end
	return { t = 22, rl = { 40, 20 }, rp = { 80, 10 }, h = { 12, -4, 8 }, us = .3, brw = -14, fp = function(c) c:m(0, 0, -2, 1, 1, 2.6, TE) c:m(1, 0, -2, 1.6, 1, .8, TE) end }
end
-- rzuca: 0 zamach zza pleców, 1 wyrzut
function POZA.rzuca(f) return f == 0 and { t = -12, b = 6, rl = { 60, 30 }, rp = { 214, 14 }, h = { 14, 0, 0 }, brw = 16, fp = function(c) dzb(c:at(0, 0, -.1, 0, 1, 180), 0, 0, -4, .8, BD[2], true) end } or { t = 30, b = -6, n = { .8, -.8 }, rl = { -20, 40 }, rp = { 74, -16 }, h = { -10, -14, 0 }, us = .8, brw = 16 } end
-- iskra: 0-1 krzesze krzesiwem, 2 pstryka zapaloną iskrę
local function krzes(c) c:m(0, 0, -1.4, 2.4, 1.4, 1.4, PAL.p2cyst) end
function POZA.iskra(f) if f < 2 then return { t = 20, rl = { 74, -30 + f * 12 }, rp = { 74, -30 + f * 12 }, h = { 0, 6, 0 }, us = .4, oc = 3, brw = -18, fl = krzes, fp = krzes } end return { t = 6, rl = { 20, 40 }, rp = { 130, 10 }, h = { 0, -10, 0 }, us = 1, brw = 18, fp = function(c) kr(c, 0, 0, -2.6, 3.4, 2, PAL.ogien) kr(c, 0, 0, -3.8, 2.2, 2, PAL.ogienj) end } end
-- OPEN SESAME: 0-1 ręce w górę i ryczy hasło, 2-3 rozsuwa niewidzialne drzwi
function POZA.sezam(f) local e = f % 2 return f < 2 and { t = -10, z = e * .6, rl = { 150 + e * 10, 20 }, rp = { 150 + e * 10, 20 }, h = { 0, -16, 0 }, us = 1, brw = -16, mch = 14 } or { t = 4, rl = { 88, 70 + e * 12 }, rp = { 88, 70 + e * 12 }, h = { 0, -6, 0 }, us = 1, brw = 16 } end
-- gwiżdże na dzbany z łapkami, dwa palce w pysku
function POZA.gwizd(f) local e = f % 2 return { t = 4, z = e * .4, rl = { 120, -34 }, rp = { 120, -34 }, h = { 0, -8, e * 6 - 3 }, us = .2, oc = 1, brw = -14 } end
-- wypina się i klepie po łacie
function POZA.zad(f) local e = f % 2 return { t = 44, bz = .46, b = e * 8 - 4, rl = { -58 + e * 24, 6 }, rp = { 60, 30 }, h = { 34, -30, 0 }, us = .7, oc = 1, brw = -20, siat = false, mch = e * 24 - 12 } end
-- jedzie na oliwie jak na łyżwach
function POZA.slizg(f) local e = f % 2 return { t = 34, b = e * 14 - 7, n = { e * 1.4 - .4, 1 - e * 1.4 }, rl = { -40, 60 }, rp = { 50, 60 }, h = { 0, -20, 0 }, us = .8, oc = 3, brw = -16, mch = 0 } end
-- zjeżdża na fali złota, siedząc na wieku kufra
function POZA.surf(f) local e = f % 2 return { t = -6, b = e * 16 - 8, z = 3, bz = .3, kuc = 74, roz = 16, rl = { 100, 60 + e * 14 }, rp = { 100, 74 - e * 14 }, h = { 0, -8, 0 }, us = 1, oc = 0, brw = -20, wieko = true } end
-- pali mu się ogon: siedzi, dmucha i macha
function POZA.pali(f) local e = f % 2 return { t = -4 + e * 10, z = e * 1.2, n = { e, 1 - e }, rl = { 150 - e * 40, 40 }, rp = { 110 + e * 40, 40 }, h = { e * 40 - 20, -10, 0 }, us = 1, oc = 2, brw = -24, mch = e * 20 - 10, og = true, siat = false } end
function POZA.oglusz(f) local e = sin(f * pi / 2) return { t = 12, b = e * 8, rl = { 8, 10 }, rp = { 8, 10 }, h = { e * 16, 8, e * 12 }, us = .4, oc = 2, brw = -20 } end
-- bije się w pierś
function POZA.ryczy(f) local e = f % 2 return { t = -8, z = .4, rl = { e == 0 and 100 or 60, e == 0 and -34 or 70 }, rp = { e == 0 and 60 or 100, e == 0 and 70 or -34 }, h = { 0, -14, 0 }, us = 1, oc = 1, brw = 18, mch = 14 } end
function W.ali(rot, an, f)
	local o = R.model(rot, W.K) local p = POZA[an](f)
	if p.wieko then o:m(0, 0, 0, 13, 9, 1.6, PAL.skrzynia) o:m(0, 0, 1.4, 13.6, 9.6, .8, ZL) for q = -1, 1, 2 do o:m(q * 4, 0, 1.5, 1.4, 9.8, 1, ZLC) end end
	kocur(o, p) if p.dz then nad(o, p.dz, p.dzh) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- wejście i śmierć ----------
-- schowany w dzbanie: 0 zamknięty, 1 pokrywka uchylona i jedno oko, 2 oko patrzy w bok, 3 cała głowa z pokrywką na czubku
function W.dzban(rot, f, b)
	local o = R.model(rot, W.K) dzb(o, 0, 0, 0, 1.36, BD[b or 1], false)
	local h = f == 0 and 12.6 or f < 3 and 14 or 20
	if f == 1 or f == 2 then kr(o, 0, 0, 12.6, 4.2, 1.6, INK) o:m(-.8 + (f == 2 and 1.2 or 0), -2, 12.8, 1.7, .5, 1.3, ZL) o:m(-.8 + (f == 2 and 1.6 or 0), -2.3, 12.9, .6, .3, 1.1, INK) end
	if f == 3 then glowa(o:at(0, 0, 1.24, 0, .9, 0, 0), { us = .8, brw = -16 }) end
	kr(o, 0, 0, h, 5.4, 1.2, BD[b or 1][2]) kr(o, 0, 0, h + 1.2, 3, 1, BD[b or 1][1]) kr(o, 0, 0, h + 2.2, 1.6, 1.2, ZL)
	return R.duszek(o, { prog = .5, hatch = true })
end
-- wbity głową w wielki dzban numer 41: nogi i ogon machają; f 0..3
function W.wdzbanie(rot, f)
	local o = R.model(rot, W.K) local e = sin(f * pi / 2)
	local c = o:at(0, 0, 0, 0, 1, 0, e * 4) dzb(c, 0, 0, 0, 1.7, BD[2], false)
	c:m(0, -6, 4.6, 6.4, .5, 5, PAP) for _, q in { { -1.6, 6.4, .8, 3 }, { -.9, 6.4, .8, 1.6 }, { -.7, 5.4, 1.6, .7 }, { -.3, 5, .8, 3 }, { 1.5, 5, .8, 4.4 }, { .9, 8.2, .7, .8 } } do c:m(q[1], -6.3, q[2], q[3], .4, q[4] or 1, CZ) end
	local t = c:at(0, 0, 1.5) kr(t, 0, 0, 0, 4.6, 2, IN) t:m(.2, 2.6, .8, 3.2, .5, 2.2, PY) for q = -1, 1, 2 do t:m(q * 1.4, 1.5, .4, 2.7, 1.8, 2.8, IN)
		local g = t:at(q * .18, -.05, .2, 0, 1, e * q * 26, q * (16 + e * 10)) kr(g, 0, 0, 0, 3.6, 2.6, IN) g:m(0, 0, 2.4, 2.8, 2.8, .8, ZL) g:m(0, 0, 3, 1.8, 1.8, 2, FU) g:m(0, -.7, 4.8, 3, 3.8, 1.4, FUJ) end
	ogon(t, 0, .24, .24, e * 12)
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- pociski i rzeczy ----------
local PO = W.POC
for i = 0, 1 do PO["p2dz" .. i] = function(f) local o = R.model(45, 1.9) dzb(o:at(0, 0, .4, 0, 1, f * 45), 0, 0, -4.4, .84, BD[i + 1], true) return R.duszek(o, { prog = .6 }) end end
function PO.p2skor(f) local o = R.model(f * 45, 1.8) local b = o:at(0, 0, .16, 0, 1, f * 45) b:m(0, 0, -1, 3.4, 1.2, 3, TE) b:m(1.2, 0, .6, 2, 1.2, 1.8, TEJ) b:m(-.6, 0, -1.8, 1.6, 1.1, 1.2, PAP) return R.duszek(o, { prog = .6 }) end
function PO.p2iskra(f) local o = R.model(f * 45, 1.8) kr(o, 0, 0, 1, 3.4 + f % 2, 2.4, PAL.ogien) kr(o, 0, 0, 2.6, 2.2, 2, PAL.ogienj) o:m(0, 0, 1.6, 1.4, 1.4, 3.6, PAP) for i = 0, 3 do local a = i * 1.57 + f * .8 o:m(cos(a) * 3.4, sin(a) * 3.4, 1 + (i + f) % 3, .8, .8, .8, PAL.ogienj) end return R.duszek(o, { prog = .7, cien = false }) end
function PO.p2wrz(f) local o = R.model(45, 1.7) kr(o, 0, 0, .6, 3.6 + f % 2 * .6, 2.6, PAL.p2wodaj) kr(o, 0, 0, 1.8, 2.2, 1.8, PAP) o:m(0, 0, 0, 1.6, 1.6, 1, PAL.p2woda) return R.duszek(o, { prog = .7 }) end
function PO.p2znak2() local o = R.model(0, 1) o:m(0, 0, 0, 1, 1, .4, PAL.p2plyt) return R.duszek(o, { cien = false }) end
-- płomień na oliwie: f 0..5
function W.plomien(f) local o = R.model(45, 2.5) local h = ({ 1, 1.25, 1.5, 1.3, 1.1, .85 })[f + 1] kr(o, 0, 0, 0, 4.4, 2 * h, PAL.ogienc or PAL.czer) kr(o, .4 * (f % 3 - 1), 0, 1.6 * h, 3.4, 2.4 * h, PAL.ogien) kr(o, -.4 * (f % 3 - 1), 0, 3.6 * h, 2, 2 * h, PAL.ogienj) o:m(0, 0, .4, 1.6, 2.6, 2.4 * h, PAL.ogienj) o:m(.4 * (f % 2 * 2 - 1), 0, 5.6 * h, .9, .9, 1.4 * h, PAL.ogien) return R.duszek(o, { prog = .8, cien = false }) end
-- skalne drzwi w brzegu areny: f 0 dopiero wystają, 1 zamknięte, 2 uchylone, 3 otwarte i pełne złota
function W.wrota(rot, f)
	local o = R.model(rot, 2.3) local g = f == 0 and -5 or 0
	local function b(x, y, z, w, d, h, k) local a = max(0, z + g) local e = z + g + h - a if e > .1 then o:m(x, y, a, w, d, e, k) end end
	for q = -1, 1, 2 do for i = 0, 3 do b(q * (7.6 - i * .4), 1 + i % 2 * .5, i * 2.9, 5 - i * .5, 6, 3, ({ PAL.pskala, PAL.pskalaj, PAL.pskalac })[(i + (q > 0 and 1 or 0)) % 3 + 1]) end b(q * 5, -2.4, 0, 1.6, 1.4, 9, PAL.p2plytc) b(q * 5, -2.4, 9, 2.2, 1.8, .8, ZL) end
	for i = 0, 1 do b(0, 1, 10.4 + i * 1.8, 14 - i * 4, 5.4, 2, i == 0 and PAL.pskalaj or PAL.pskala) end
	-- wykuty kot z opaską nad wejściem
	b(0, -2.2, 10.2, 6, .8, 2.2, PAL.p2plyt) b(0, -2.7, 10.3, 3.4, .6, 1.9, FUC) for q = -1, 1, 2 do b(q * 1.2, -2.7, 12.2, .9, .6, .9, FUC) end b(-.8, -3, 11.2, .7, .3, .6, ZL) b(.8, -3, 11.2, 1, .3, .8, PAP) b(0, -3.1, 10.6, .6, .3, .4, PAL.roz)
	local s = f < 2 and 0 or f == 2 and 1.6 or 3.4
	if f >= 2 then b(0, 0, 0, 9, 1, 9.6, INK) for i = 0, 6 do b(-3.6 + i * 1.2, -.8 - i % 2 * .6, 0, 1.8, 1.8, (f == 3 and 4.4 or 2.4) + i * 7 % 3, i % 2 == 0 and ZL or ZLC) end end
	for q = -1, 1, 2 do b(q * (2.2 + s), -1.2, 0, max(1, 4.4 - s), 1.4, 9.8, PAL.p2plytc) b(q * (2.2 + s), -2, 1.2, max(.8, 3 - s), .5, 3, PAL.pskalac) b(q * (2.2 + s), -2, 5.4, max(.8, 3 - s), .5, 3, PAL.pskalac) b(q * (.7 + s), -2.2, 4.4, .7, .5, 1.2, ZL) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- grzywa fali złota: kopka monet, kielich, korona; f 0..5
function W.zloto(rot, f)
	local o = R.model(rot, 2) local e = f % 2
	for i = 0, 6 do local a = i * .9 + f o:m(sin(a) * 4.4, cos(a * 1.7) * 2.6, 0, 3.4, 3.4, 2 + (i + f) % 3 * 1.4, i % 2 == 0 and ZL or ZLC) end
	kr(o, 0, 0, 0, 8, 3 + e, ZL) kr(o, 0, -.6, 3 + e, 5, 1.6, ZLC) for i = 0, 3 do local a = i * 1.57 + f * .5 o:m(cos(a) * 3, -1.4 + sin(a) * 2, 4.6 + (i + f) % 2, 1.6, .7, 1.6, i == 1 and PAP or ZL) end
	if f == 1 then kr(o, 0, 0, 5, 3, 1.4, ZL) for i = 0, 3 do local a = i * 1.57 o:m(cos(a) * 1.2, sin(a) * 1.2, 6.4, .8, .8, 1.2, ZL) end o:m(0, -1.6, 5.4, .8, .4, .8, CZ)
	elseif f == 3 then o:m(0, 0, 5, .8, .8, 1.6, ZL) kr(o, 0, 0, 6.4, 2.8, 1.8, ZL) o:m(0, 0, 8.2, 1.4, 1.4, .3, PAL.ppurpura) elseif f == 5 then o:m(.4, 0, 5, 1.6, 1.6, 1.6, TU) o:m(-1.8, -.6, 4.6, 1.2, 1.2, 1.2, PAL.p2lotos) end
	return R.duszek(o, { prog = .7 })
end

-- ---------- dzban z łapkami ----------
-- f 0-7 biegnie, 8-9 trzęsie się przed wybuchem
function W.nozka(rot, f, b)
	local o = R.model(rot, 1.75) local e = f < 8 and sin(f * pi / 4) or 0
	local c = o:at(0, 0, .3 + (f < 8 and abs(e) * .05 or 0), 0, f < 8 and 1 or f == 8 and 1.08 or .96, f < 8 and 10 or 0, f < 8 and e * 9 or f == 8 and 7 or -7)
	for q = -1, 1, 2 do local n = o:at(q * .16, -(e * q) * .14, 0, 0, 1, e * q * 24) n:m(0, 0, .8, 1, 1, 2.8, TEC) n:m(0, -.6, 0, 1.7, 2.8, .9, INK) end
	dzb(c, 0, 0, 0, .92, BD[b or 1], true)
	for q = -1, 1, 2 do c:m(q * 1.3, -3.2, 4.2, 1.7, .5, 1.8, PAP) c:m(q * 1.1, -3.5, 4.4, .8, .4, 1.1, INK) c:at(q * .13, -.34, .64, 0, 1, 0, q * 18):m(0, 0, 0, 1.9, .5, .6, INK) end c:m(0, -3.4, 2.6, f < 8 and 1.6 or 2.6, .4, f < 8 and .6 or 1, INK)
	return R.duszek(o, { prog = .5 })
end

-- ---------- HOT TEAPOT: imbryk na kurzych łapkach, w środku wrze ----------
-- f 0-7 idzie, 8 przechyla się w tył i gwiżdże, 9 leje, 10-11 pusty, pokrywka podskakuje
function W.imbryk(rot, f)
	local o = R.model(rot, 1.9) local e = f < 8 and sin(f * pi / 4) or 0
	for q = -1, 1, 2 do local n = o:at(q * .22, -(e * q) * .18, max(0, e * q) * .1) n:m(0, 0, .6, .9, .9, 3.4, ZLC) n:m(0, -.9, 0, 2.6, 2.6, .7, ZL) n:m(0, 1, 0, .8, 1.4, .6, ZL) end
	local c = o:at(0, 0, .36, 0, 1, f == 8 and -26 or f == 9 and 34 or 0, f < 8 and e * 8 or f > 9 and (f % 2 * 6 - 3) or 0)
	kr(c, 0, 0, 0, 5, 1, TUJ) kr(c, 0, 0, .8, 7.4, 1.2, TU) kr(c, 0, 0, 2, 8.6, 3, TU) kr(c, 0, 0, 3, 8.9, .9, ZL) kr(c, 0, 0, 5, 7.4, 1.2, TU) kr(c, 0, 0, 6.2, 5, .8, TUJ)
	-- pokrywka
	local p = c:at(0, 0, .7 + (f == 8 and .06 or f == 10 and .22 or f == 11 and .1 or 0), 0, 1, 0, f == 10 and 16 or f == 11 and -10 or 0) kr(p, 0, 0, 0, 4.6, 1, ZL) kr(p, 0, 0, 1, 2.6, .8, TU) kr(p, 0, 0, 1.8, 1.4, 1.2, CZ)
	-- dziób z przodu jak trąba, ucho z tyłu
	c:m(0, -5, 2.4, 1.8, 3, 1.8, TU) c:m(0, -6.6, 3.4, 1.6, 1.8, 2, TU) c:m(0, -7.4, 4.8, 1.8, 1.8, 1.2, ZL) c:m(0, -7.6, 5.9, 1, 1, .2, INK)
	c:m(0, 5, 5, 1, 2.4, 1, ZL) c:m(0, 6.2, 2, 1, 1, 3.6, ZL) c:m(0, 5, 1.4, 1, 2.2, 1, ZL)
	for q = -1, 1, 2 do c:m(q * 1.9, -4, 3.9, 1.8, .7, 2, PAP) if f > 9 then c:m(q * 1.9, -4.4, 4.6, 1.8, .4, .6, INK) else c:m(q * 1.7, -4.4, 4.1, .9, .4, 1.2, INK) end c:at(q * .19, -.42, .62, 0, 1, 0, q * (f > 9 and -16 or 18)):m(0, 0, 0, 2.1, .6, .7, ZLC) c:m(q * 3.2, -3.4, 2.6, 1.6, .8, 1, PAL.p2lotos) end
	-- para
	if f < 9 then for i = 0, f == 8 and 3 or 1 do kr(c, sin(i * 2 + f) * .8, -7.6 - i * .3, 6.6 + i * 1.7, 1.8 + i * .5, 1.4, PAP) end elseif f == 9 then c:m(0, -8.4, 4, 1.4, 2, 1.4, PAL.p2wodaj) c:m(0, -9.4, 2.6, 1.6, 1.4, 2, PAL.p2wodaj) end
	return R.duszek(o, { prog = .5 })
end
-- pokrywka numer 40
function W.pokrywka(f) local o = R.model(20, 1.9) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] kr(o, 0, 0, 0, 10, .6, PAL.p2piasc) local b = o:at(0, 0, .16 + z * .05, 0, 1, 50) kr(b, 0, 0, 0, 7, 1, TE) kr(b, 0, 0, 1, 5.4, .6, TEJ) kr(b, 0, 0, 1.6, 2, 1.4, ZL) return R.duszek(o, { prog = .6 }) end
return W
