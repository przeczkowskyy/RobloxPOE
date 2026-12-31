--!native
--!optimize 2
-- Wygląd LADY FENNEC BIG-EARS: malutka dama z największymi uszami na pustyni. Śliwkowa suknia, perły, diadem, zamknięte oczy z rzęsami i złota trąbka do ucha (przy takich uszach).
-- Tu są też: dzwon, nuty, pchły cyrkowe, echo kotka i CYMBAL CRICKET (zwykły potwór).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local F, FC, FJ, FD = PAL.p1fen, PAL.p1fenc, PAL.p1fenj, PAL.p1fend
local RO, ROC = PAL.roz, PAL.p1kwiat
local PL, PLC, PLJ = PAL.p1plat, PAL.p1platc, PAL.p1platj
local PIA, PIJ, PIC, CIE = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac, PAL.p1cien
local SO, SOJ = PAL.p1sol, PAL.p1solj
W.K = 2.3
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end

-- ---------- części damy ----------
-- ucho z pięciu kawałków. e = { w bok, w przód, skręt, zgięcie w bok na kawałek, zgięcie w przód na kawałek }
local SZE = { 5.2, 7.6, 8.6, 7.4, 4.4 }
local function ucho(h, q, e, kol)
	local c = h:at(q * .28, .08, .52, 0, 1, e[2] or 0, q * (e[1] or 16))
	if e[3] then c = c:at(0, 0, 0, q * e[3]) end
	for i = 1, 5 do
		local s = SZE[i]
		c:m(0, .2, -.5, s, 1.8, 5.1, i == 5 and FC or F) c:m(q * (s * .5 - .3), -.5, -.4, .9, 1.4, 4.8, i > 3 and FC or FJ) c:m(-q * (s * .5 - .3), -.5, -.4, .9, 1.4, 4.8, i > 3 and FC or F)
		if i < 5 then c:m(0, -.9, i == 1 and .8 or -.4, s * .74, .6, i == 1 and 3.8 or 4.9, ROC) c:m(q * -.3, -1.2, i == 1 and 1.4 or -.4, s * .36, .5, i == 1 and 3 or i == 4 and 3.4 or 4.9, RO) else c:m(0, -.9, -.4, 2.4, .6, 2.4, ROC) end
		if i == 1 then c:m(-q * 1.5, -1.5, .2, 1.5, .8, 3.4, FJ) c:m(q * .4, -1.5, .2, 1.2, .8, 2.2, FJ) end
		if i == 2 then c:m(q * 4.1, -.4, -.6, 1.4, 1.4, 1.4, ZL) c:m(q * 4.1, -.4, -2.6, 1.1, 1.1, 1.8, SO) end -- kolczyk
		c = c:at(0, 0, .45, 0, 1, e[5] or 0, q * (e[4] or 0))
	end
end
-- złota trąbka do ucha; idzie w górę osi
local function trabka(c) c:m(0, 0, -1, 1, 1, 6, ZLC) kr(c, 0, 0, 4.4, 2.2, 1.6, ZL) kr(c, 0, 0, 5.8, 3.4, 1.4, ZL) kr(c, 0, 0, 7, 4.8, 1, ZL) kr(c, 0, 0, 7.8, 3.6, .3, INK) c:m(0, 0, 1.6, 1.6, 1.6, .8, PL) end
-- głowa: us = usta 0..1, oc = 0 zamknięte z rzęsami, 1 zaciśnięte, 2 krzyżyki; l, p = uszy, tr = trąbka przy uchu
local function glowa(h, l, p, us, oc, tr)
	us = us or 0
	h:m(0, .2, 0, 8, 6.4, 6, F) h:m(0, .4, 5.6, 6, 5, .9, F)
	for q = -1, 1, 2 do h:m(q * 2.7, -2.3, -.1, 3, 2.6, 2.7, FJ) h:m(q * 4, .4, -.2, 1.6, 3, 2.4, FJ) h:m(q * 3, -3.5, 1.2, 1.1, .3, .8, RO) end
	h:m(0, -4, .5, 2.8, 3.2, 2, FJ) h:m(0, -5.4, 1.9, 1.5, .9, 1, INK) h:m(0, -3.2, 2.4, 1.8, 2.4, 1.2, F)
	if us > 0 then h:m(0, -3.8, -1.6 * us - .2, 1.6 + us * 1.2, 2.6, 1.6 * us + .8, INK) h:m(0, -4, -1.6 * us, 1 + us * .8, 2.6, .9 * us, PAL.czer) h:m(0, -3.6, -1.6 * us - 1, 2.2 + us, 2.6, 1, FJ) else h:m(0, -5.2, .3, .4, .3, .7, INK) end
	for q = -1, 1, 2 do
		if oc == 2 then for e = -1, 1, 2 do h:at(q * .23, -.34, .36, 0, 1, 0, e * 45):m(0, 0, -1.5, .6, .4, 3, INK) end
		else
			h:m(q * 2.3, -3.2, 3.5, 2.8, .5, 1.2, PLJ) h:m(q * 2.3, -3.4, 2.9, 2.6, .5, .7, INK)
			for e = -1, 1 do h:m(q * (2.5 + e * .9), -3.6, oc == 1 and 3.5 or 2, .5, .4, 1, INK) end
			if oc == 1 then h:m(q * 2.3, -3.5, 4.8, 2.6, .5, .6, FD) end
		end
	end
	h:m(3.1, -3.7, .6, .6, .3, .6, INK) -- pieprzyk
	-- diadem
	h:m(0, -1.4, 6.3, 5.4, .9, .9, ZL) for i = -1, 1 do h:m(i * 1.8, -1.5, 7, 1.1, .8, i == 0 and 2 or 1.1, ZL) end h:m(0, -1.9, 7.6, .8, .5, .8, SO)
	ucho(h, -1, l) ucho(h, 1, p)
	if tr then trabka(h:at(.44, -.1, .3, 0, 1, -8, tr)) end
end
-- ręka w długiej rękawiczce: a = w przód, b = w bok
local function reka(t, q, a, b, f) local r = t:at(q * .27, -.02, .42, 0, 1, -a, -q * b) r:m(0, 0, -3, 1.7, 1.7, 3.4, F) r:m(0, 0, -6.6, 2, 2, 4, PAP) r:m(0, 0, -7.6, 1.9, 2.2, 1.6, PAP) if f then f(r:at(0, 0, -.68)) end return r end
local function ogon(t, x, y, z, a, zg, b) local c = t:at(x * .1, y * .1, z * .1, 0, 1, a, b or 0) for i = 1, 5 do local s = ({ 2.6, 4, 5, 4.6, 2.6 })[i] c:m(0, 0, -.6, s, s, 4, i == 5 and FD or i == 4 and FC or F) if i > 1 and i < 5 then c:m(0, s * .4, 0, s * .6, .9, 3, FJ) end c = c:at(0, 0, .32, 0, 1, zg) end end
-- suknia: cztery falbany, sw = kołysanie, h = ile z niej widać (1 cała)
local function suknia(o, sw, h, k)
	for i = 0, 4 do
		local r, x = 13.4 - i * 2 + (i == 0 and .6 or 0), sw * (1 - i * .22)
		kr(o, x, 0, i * 1.9 * h, r * (k or 1), 2 * h + .1, i % 2 == 0 and PL or PLJ) if i % 2 == 0 then kr(o, x, 0, i * 1.9 * h, r * (k or 1) + .7, .5, i == 0 and ZL or PLC) end
	end
end
-- cała dama. p: z = ile nad ziemią, t, b = pochył, sw = suknia, l, p = uszy, h = { obrót głowy, w przód, w bok }, us, oc, rl, rp = ręce { w przód, w bok }, tr = trąbka: "ucho", "dlon" albo nic, og = ogon
local function dama(o, p)
	local s = p.t0 and o:at(0, 0, 0, 0, 1, p.t0, p.b0 or 0) or o
	s = s:at(0, 0, (p.z or 0) * .1)
	suknia(s, p.sw or 0, p.ks or 1)
	if p.st then for q = -1, 1, 2 do s:m(q * 2.6 + (p.st == q and 0 or 0), p.st == q and -6.6 or -5, 0, 2.6, 3.6, 1.6, F) end end
	ogon(s, 0, 4.4, 5, p.og or -66, p.ogz or 24, p.ogb or 0)
	local t = s:at((p.sw or 0) * .02, 0, .9 * (p.ks or 1), 0, 1, p.t or 0, p.b or 0)
	kr(t, 0, 0, 0, 5.4, 1.2, ZL) kr(t, 0, 0, 1, 5, 3.6, PL) t:m(0, -2.6, 1.2, 1.6, .6, 3, PLJ) for i = 0, 2 do t:m(0, -3, 1.4 + i, .6, .4, .5, ZL) end
	-- kołnierz z piór i perły
	for i = 0, 7 do local a = i * .785 + .39 t:m(cos(a) * 3.1, sin(a) * 2.8, 3.8 + i % 2 * .4, 2.2, 2.2, 1.7, i % 2 == 0 and PAP or FJ) end
	t:m(0, -3.6, 3, 3.4, .6, .8, PAP) t:m(0, -3.8, 2.2, 1, .6, 1, SO)
	local a, b = p.rl or { 24, 22 }, p.rp or { 24, 22 }
	reka(t, -1, a[1], a[2]) reka(t, 1, b[1], b[2], p.tr == "dlon" and function(c) trabka(c:at(0, 0, 0, 0, 1, 200)) end or nil)
	local g = p.h or { 0, 0, 0 }
	local h = t:at(0, -.04, .56, g[1], 1, g[2], g[3])
	glowa(h, p.l or { 16 }, p.p or { 16 }, p.us, p.oc or 0, p.tr == "ucho" and 72 or nil)
	return h, t, s
end
W.dama = dama

local POZA = {}
-- stoi: uszy chodzą osobno, jak dwa radary; f 0..5
function POZA.stoi(f) local e = sin(f * pi / 3) return { sw = e * .3, l = { 18 + e * 3, 0, f % 6 < 3 and 0 or 26 }, p = { 18 - e * 3, 0, f % 6 < 3 and 26 or 0 }, h = { e * 6, 0, e * 2 }, tr = "dlon", og = -66 + e * 6 } end
function POZA.idzie(f) local e = sin(f * pi / 4) return { z = abs(e) * .9, st = f % 8 < 4 and 1 or -1, sw = e * 1.1, b = e * 3, l = { 20 + e * 5, -10 - abs(e) * 8, 0, 0, -3 }, p = { 20 - e * 5, -10 - abs(e) * 8, 0, 0, -3 }, h = { 0, 4, -e * 4 }, rl = { 30 + e * 26, 24 }, rp = { 30 - e * 26, 24 }, tr = "dlon", og = -60 + e * 10 } end
-- klaśnięcie uszami: 0-1 zamach (uszy w górę i do tyłu), 2 plaśnięcie na boki, 3 leżą rozłożone, 4 zbiera je z ziemi
function POZA.klask(f)
	if f < 2 then return { z = f, t = -8 - f * 4, l = { 4 - f * 4, -24 - f * 8, 0, 0, -5 }, p = { 4 - f * 4, -24 - f * 8, 0, 0, -5 }, h = { 0, -10, 0 }, rl = { 40, 60 }, rp = { 40, 60 }, oc = 1 } end
	local q = ({ [2] = 0, [3] = 2, [4] = -14 })[f]
	return { z = 0, ks = .82, t = 8, l = { 100 + q, 4, 0, f == 4 and -12 or 6, 0 }, p = { 100 + q, 4, 0, f == 4 and -12 or 6, 0 }, h = { 0, 8, 0 }, rl = { 10, 80 }, rp = { 10, 80 }, us = f == 2 and 1 or .3, oc = 1 }
end
-- nasłuchuje z trąbką; f 0..5: głowa i uszy powoli się obracają
function POZA.slucha(f) local e = sin(f * pi / 3) return { t = 4, sw = e * .2, l = { 12, 8, 30 + e * 30 }, p = { 34 + e * 6, 8, 40 - e * 30 }, h = { e * 26, 2, -8 }, tr = "ucho", rl = { 60, -10 }, rp = { 20, 128 }, og = -50 + (f % 2) * 6 } end
-- kuca przed skokiem i kręci kuprem
function POZA.kuca(f) local e = f % 2 == 0 and 1 or -1 return { ks = .6, sw = e * 1.6, t = 16, l = { 10, 34, 0, 0, 3 }, p = { 10, 34, 0, 0, 3 }, h = { 0, 6, 0 }, rl = { 70, 10 }, rp = { 70, 10 }, og = -30, ogb = e * 24, ogz = 8 } end
-- w locie: 0 wzbija się, 1 na szczycie, 2-3 pikuje głową w dół
function POZA.leci(f)
	if f == 0 then return { t0 = -24, z = 2, l = { 14, -46, 0, 0, -9 }, p = { 14, -46, 0, 0, -9 }, rl = { 150, 20 }, rp = { 150, 20 }, h = { 0, -10, 0 }, us = .5, og = -120, ogz = 4 } end
	return { t0 = 40, z = 2, l = { 26, -30, 0, 0, -8 }, p = { 26, -30, 0, 0, -8 }, rl = { 150, 10 }, rp = { 150, 10 }, h = { 0, 20, 0 }, og = -100, ogz = -6 }
end
-- krzyk echa: uszy jak talerze do przodu, pyszczek do góry
function POZA.wola(f) return { t = -8, l = { 34, 14 + f % 2 * 4, -14, 6, 4 }, p = { 34, 14 + f % 2 * 4, -14, 6, 4 }, h = { 0, f % 2 == 0 and -24 or -30, 0 }, us = 1, oc = 1, rl = { 120, 26 }, rp = { 120, 26 }, og = -40 } end
-- aria: ręka na sercu, druga w górze, pióra drżą
function POZA.aria(f) local e = f % 2 return { t = -10, sw = (e - .5) * .6, l = { 44 + e * 5, -6, 0, 9, 0 }, p = { 44 - e * 5, -6, 0, 9, 0 }, h = { f < 2 and -12 or 12, -20, 0 }, us = 1, oc = 0, rl = { 74, -34 }, rp = { 40, 130 + e * 6 }, og = -30, ogz = 30 } end
-- owinięta uszami: f 0 zamyka, 1-2 oddycha w kokonie, 3 rozkłada z hukiem
function POZA.kokon(f)
	if f == 3 then return { t = -12, z = .6, l = { 74, -8, 0, 4 }, p = { 74, -8, 0, 4 }, h = { 0, -14, 0 }, us = 1, oc = 1, rl = { 60, 90 }, rp = { 60, 90 }, og = -20 } end
	local e = f == 2 and .5 or 0
	return { ks = .84, t = 6, l = { f == 0 and 30 or 26, f == 0 and 50 or 96, f == 0 and 10 or 34, f == 0 and 0 or -5, f == 0 and 14 or 17 + e * 2 }, p = { f == 0 and 30 or 26, f == 0 and 50 or 92, f == 0 and 10 or 34, f == 0 and 0 or -5, f == 0 and 14 or 17 + e * 2 }, h = { 0, 10 + e * 4, 0 }, oc = 1, rl = { 80, -30 }, rp = { 80, -30 }, og = -80, ogz = 40 }
end
-- ogłuszona albo zmęczona: uszy oklapły
function POZA.oglusz(f) local e = sin(f * pi / 2) return { b = e * 5, sw = e, l = { 72, 10, 0, 22, 2 }, p = { 72, 10, 0, 22, 2 }, h = { e * 12, 10, e * 10 }, us = .3, oc = 2, rl = { 10, 20 }, rp = { 10, 20 }, og = -96, ogz = 6 } end
function POZA.ryczy(f) local e = f % 2 return { z = .6, t = -10, l = { 40 + e * 8, 0, 0, 6 }, p = { 40 + e * 8, 0, 0, 6 }, h = { 0, -12, 0 }, us = 1, oc = 1, rl = { 50, 80 }, rp = { 50, 80 }, og = -20, ogz = 34 } end
-- palec na ustach: ćśś
function POZA.cicho(f) return { t = 6, l = { 14, 4, 20 }, p = { 14, 4, 20 }, h = { 0, 6, 0 }, rl = { 104, -26 }, rp = { 24, 30 }, tr = "dlon" } end
-- mdleje: 0 ręka na czole, 1 przechyla się
function POZA.mdleje(f) return { t0 = f == 0 and -4 or -26, b0 = f == 0 and 0 or 8, t = -8 - f * 6, l = { 50 + f * 20, -20, 0, 16 }, p = { 50 + f * 20, -20, 0, 16 }, h = { -10, -18, 10 }, us = .6, rl = { 20, 60 }, rp = { 120, -30 }, og = -60 } end
function W.lady(rot, an, f) local o = R.model(rot, W.K) dama(o, POZA[an](f)) return R.duszek(o, { prog = .5, hatch = true }) end

-- drapie się tylną łapą za uchem, siedząc; f 0..3
function W.drapie(rot, f)
	local o = R.model(rot, W.K) local e = f % 2
	local h, t, s = dama(o, { ks = .62, b = -8, l = { 20, 0 }, p = { 58 + e * 6, 6, 0, 12 }, h = { 14, 6, 14 }, oc = 1, us = .5, rl = { 20, 30 }, rp = { 10, 30 }, og = -80, ogb = e * 14 })
	local n = s:at(.62, -.3, .34, 0, 1, -20, 24 + e * 16) n:m(0, 0, 0, 2.6, 3, 6, F) n:m(0, 0, 5.2, 2.2, 2.4, 5, F) n:m(-.6, -.8, 9.4, 3, 3.4, 1.8, FJ) n:m(0, 0, -.6, 4, 4, 2.4, PAP) for i = -1, 1 do n:m(i * 1.1, -2, 0, .9, .3, .9, ROC) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- głowa w piachu: kiecka na wierzchu, pantalony w serduszka i łapy w górze; f 0..3 wierzga, uszy leżą na piasku
function W.nurek(rot, f)
	local o = R.model(rot, W.K) local e = sin(f * pi / 2)
	for i = 0, 8 do local a = i * .7 kr(o, cos(a) * 7, sin(a) * 7, 0, 5 + i % 3, 1.6 + i % 2, i % 2 == 0 and PIA or PIJ) end kr(o, 0, 0, 0, 13, 2.2, PIC)
	for q = -1, 1, 2 do local c = o:at(q * .5, .1, .22, q * -12, 1, 0, q * (84 + e * 4 * q)) for i = 1, 5 do local s = SZE[i] c:m(0, 0, 0, s, 1.8, 4.6, i == 5 and FC or F) if i < 5 then c:m(0, -1, 0, s * .6, .6, 4.6, ROC) end c = c:at(0, 0, .42, 0, 1, 0, q * (i % 2 == 0 and 5 or -3)) end end
	local t = o:at(0, 0, .2, 0, 1, e * 5, e * 4)
	-- suknia opadła jak odwrócony parasol
	for i = 0, 3 do kr(t, 0, 0, 2 + i * 1.7, 7 + i * 2.1, 1.8, i % 2 == 0 and PL or PLJ) end kr(t, 0, 0, 8.6, 14, .6, ZL)
	kr(t, 0, 0, 8, 8.6, 5, PAP) for i = 0, 5 do local a = i * 1.047 + .3 t:m(cos(a) * 4.2, sin(a) * 4.2, 9 + i % 2 * 1.6, 1.4, 1.4, 1.3, ROC) end
	for q = -1, 1, 2 do local n = t:at(q * .22, 0, 1.26, 0, 1, q * e * 34, q * 10) n:m(0, 0, -.6, 3.6, 3.8, 3.6, PAP) n:m(0, 0, 2.8, 4, 4.2, .8, RO) n:m(0, 0, 3.4, 2.2, 2.2, 4.6, F) n:m(0, -1, 7.6, 2.6, 4.4, 1.8, FJ) n:m(0, -1, 9.2, 1.6, 2, .4, RO) end
	ogon(t, 0, 3.4, 11, -50, 20, e * 16)
	return R.duszek(o, { prog = .5, hatch = true })
end
-- dzwon na głowie: f 0..3 buja się, uszy wystają spod spodu
local function dzwon(c, k, s) -- c = środek dołu dzwonu
	kr(c, 0, 0, 0, 15 * k, 2 * k, ZLC) kr(c, 0, 0, 1.8 * k, 13.4 * k, 3 * k, ZL) kr(c, 0, 0, 4.6 * k, 11.8 * k, 4 * k, ZL) kr(c, 0, 0, 8.4 * k, 9.8 * k, 2.6 * k, ZL) kr(c, 0, 0, 10.8 * k, 6 * k, 1.4 * k, ZLC) c:m(0, 0, 12 * k, 2 * k, 2 * k, 2 * k, ZLC)
	kr(c, 0, 0, 4.4 * k, 12.4 * k, .8 * k, PL) for i = 0, 3 do local a = i * 1.571 + .785 c:m(cos(a) * 5.6 * k, sin(a) * 5.6 * k, 6 * k, 1.8 * k, 1.8 * k, 1.8 * k, SO) end
	if s then local d = c:at(0, 0, .4 * k, 0, 1, 0, s) d:m(0, 0, -6 * k, 1.2 * k, 1.2 * k, 7 * k, INK) kr(d, 0, 0, -7.6 * k, 3.6 * k, 2.8 * k, PAL.stal) end
end
function W.podDzwonem(rot, f)
	local o = R.model(rot, W.K) local e = sin(f * pi / 2)
	suknia(o, e * .8, .9) ogon(o, 0, 4.4, 5, -76, 20, e * 10)
	local t = o:at(e * .06, 0, .84, 0, 1, 0, e * 6) kr(t, 0, 0, 0, 5.4, 1.2, ZL) kr(t, 0, 0, 1, 5, 3, PL)
	reka(t, -1, 20, 86 + e * 20) reka(t, 1, 20, 86 - e * 20)
	for q = -1, 1, 2 do local c = t:at(q * .5, 0, .5, 0, 1, 6, q * (112 + e * q * 6)) for i = 1, 4 do local s = SZE[i + 1] * .9 c:m(0, 0, 0, s, 1.8, 4.6, i == 4 and FC or F) c:m(0, -1, 0, s * .6, .6, i == 4 and 2.4 or 4.6, ROC) c = c:at(0, 0, .42, 0, 1, 0, q * 8) end end
	dzwon(t:at(e * .05, 0, .36, 0, 1, 0, e * 9), .92)
	-- drży od brzęku
	for i = 0, 3 do local a = i * 1.571 + f * .4 t:m(cos(a) * 11, sin(a) * 11, 9 + i % 2 * 4, 2.6, .6, .6, SOJ) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- wejście i koniec: f 0-3 same uszy nad piaskiem (kręcą się jak peryskopy), 4 wystaje głowa
function W.zPiachu(rot, f)
	local o = R.model(rot, W.K) local e = sin(f * pi / 2)
	kr(o, 0, 0, 0, 14, 1, PIC) kr(o, 0, 0, .8, 10, 1.2, PIA) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 6.6, sin(a) * 6.6, 0, 3.4, 3.4, 1.8 + i % 3 * .6, i % 2 == 0 and PIJ or PIA) end
	if f < 4 then for q = -1, 1, 2 do ucho(o:at(0, 0, f == 0 and -1 or -.5), q, { 10, 0, (q > 0 and e or -e) * 50 }) end
	else glowa(o:at(0, 0, f == 4 and .1 or .3, 0, 1, 0, f == 5 and 6 or 0), { 18 }, { 18 }, 0, f == 4 and 1 or 0) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- pokonana: leży na wznak, uszy jak kołdra; f 0 pada, 1 leży, 2 przykryta uchem, 3 pchła z białą flagą
local pchla
function W.lezy(rot, f)
	local o = R.model(rot, W.K)
	local t = o:at(0, .7, f == 0 and .5 or .26, 0, 1, f == 0 and -62 or -88)
	suknia(t:at(0, 0, 0), 0, 1, .74) ogon(o, 3, 8, 1.4, -92, 3, 40)
	for q = -1, 1, 2 do local n = t:at(q * .24, 0, .06, 0, 1, q * 10) n:m(0, 0, -4, 2.2, 2.2, 4.4, F) n:m(0, -1, -5, 2.6, 4, 1.8, FJ) end
	local h = t:at(0, 0, .9) kr(h, 0, 0, 0, 5, 4, PL) for i = 0, 7 do local a = i * .785 + .39 h:m(cos(a) * 3.1, sin(a) * 2.8, 3.8, 2.2, 2.2, 1.7, i % 2 == 0 and PAP or FJ) end
	reka(h, -1, 10, f == 0 and 120 or 96) reka(h, 1, f > 1 and 60 or 150, f > 1 and -30 or 20)
	glowa(h:at(0, 0, .56, 0, 1, 14), { 50, f > 1 and 46 or -6, f > 1 and 40 or 0, f > 1 and 20 or 14, f > 1 and 20 or 0 }, { 60, -6, 0, 12 }, f == 0 and 1 or .3, f == 0 and 0 or 2)
	if f == 3 then pchla(o:at(0, -.6, .92, 20, .62), 0, true) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- rzeczy ----------
-- pchła w cylindrze; f = klatka, fl = z białą flagą
function pchla(o, f, fl)
	o:m(0, 0, 2.4, 5, 6.4, 5, PAL.czerc) o:m(0, 1, 6.8, 4, 4, 1.2, PAL.czer) o:m(0, -2.6, 2.6, 4.4, 3, 4.4, PAL.czer)
	for q = -1, 1, 2 do o:m(q * 1.4, -4.2, 4, 1.7, .5, 2.2, PAP) o:m(q * 1.3, -4.5, 4.4, .8, .3, 1.2, INK) o:at(q * .26, .2, .3, 0, 1, f % 2 == 0 and -40 or 30, q * 30):m(0, 0, -4, 1, 1, 5, INK) o:at(q * .24, -.1, .3, 0, 1, 0, q * 40):m(0, 0, -3.4, .8, .8, 4, INK) end
	kr(o, 0, -1.6, 7.4, 5.4, .8, INK) kr(o, 0, -1.6, 8, 3.6, 3.6, INK) kr(o, 0, -1.6, 8.4, 3.8, 1, ZL)
	if fl then local m = o:at(.4, -.2, .4, 0, 1, 0, 14) m:m(0, 0, 0, .8, .8, 16, PAL.pien) m:m(3.6, 0, 10, 6.4, .6, 5, PAP) end
end
function W.POC.p1pchla(f) local o = R.model(45 + (f % 2) * 8 - 4, 1.6) pchla(o:at(0, 0, 0, 0, 1, f % 4 < 2 and -14 or 14), f) return R.duszek(o, { prog = .5 }) end
-- nuta
function W.POC.p1nuta(f) local o = R.model(45 + f * 45, 1.8) local b = o:at(0, 0, .3 + (f % 2) * .06, 0, 1, 0, f % 2 * 14 - 7) kr(b, -1.6, 0, 0, 4.4, 3, PL) kr(b, 2.6, 0, 1, 4.4, 3, PL) b:m(.2, 0, 1.6, 1, 1.4, 8, PLC) b:m(4.4, 0, 2.6, 1, 1.4, 8, PLC) b:m(2.3, 0, 9, 5.2, 1.6, 2.2, ROC) return R.duszek(o, { prog = .6 }) end
-- echo kotka: niebieski cień z kropek
function W.POC.p1echo(f)
	local o = R.model(45, 1.9) local z = f % 2 * .4
	for i = 0, 2 do o:m(0, 0, .6 + i * 2 + z, 5.4, 4.4, 1.1, i % 2 == 0 and SO or SOJ) end for i = 0, 2 do o:m(0, -.4, 7 + i * 1.9 + z, 7, 6, 1.1, i % 2 == 0 and SOJ or SO) end for q = -1, 1, 2 do o:m(q * 2.4, 0, 12.6 + z, 2, 1.6, 2.2, SO) end
	return R.duszek(o, { prog = .8, cien = false })
end
function W.POC.p1skacze(f) local o = R.model(f * 30, 1.6) for i = 0, 4 do local a = i * 1.257 + f o:m(cos(a) * 4, sin(a) * 4, 0, 2.4, 2.4, 1 + i % 2, i % 2 == 0 and PIJ or PIC) end return R.duszek(o, { prog = .7, cien = false }) end
function W.POC.p1figura() local o = R.model(0, 1) o:m(0, 0, 0, 1, 1, .4, PIJ) return R.duszek(o, { cien = false }) end
-- dzwon na trójnogu: s = wychylenie, z = dzwoni
function W.stojak(f)
	local o = R.model(30, 2)
	for i = 0, 2 do local a = i * 2.094 + .5 local n = o:at(cos(a) * .75, sin(a) * .75, 0, i * 120 - 61, 1, 24) n:m(0, 0, -.6, 1.7, 1.7, 21, PAL.pien) n:m(0, 0, 3, 2.2, 2.2, 1, ZL) end
	o:m(0, 0, 17, 3.4, 3.4, 2.2, PAL.czer) o:m(0, 0, 19, 2, 2, 1.4, ZL)
	local s = ({ 0, 3, 0, -3, 30, 0, -30, 0 })[f + 1]
	dzwon(o:at(0, 0, 1.68, 0, 1, 0, s):at(0, 0, -1.02), .66, -s * 1.4)
	return R.duszek(o, { prog = .5, hatch = true })
end
function W.POC.p1dzwoni(f) return W.stojak(4 + f % 4) end
-- uszko nad kotkiem: jak głośno (0 cisza, 1 słychać, 2 za głośno)
function W.uszko(k)
	local o = R.model(45, 1.5) local c = k == 0 and PAL.p1kaktusj or k == 1 and ZL or PAL.czer
	o:m(0, 0, 0, 4, 2, 2, F) o:m(0, 0, 1.6, 5.4, 2, 3.4, F) o:m(0, 0, 4.6, 4.4, 2, 2, F) o:m(0, 0, 6.4, 2.6, 2, 1.4, FC) o:m(0, -1.2, 1.4, 2.8, .6, 4.2, ROC)
	for i = 0, k do o:m(4.2 + i * 2, 0, 3 - i * 1.1, .9, 1.4, 1.6 + i * 2.2, c) end
	return R.duszek(o, { prog = .6, cien = false })
end

-- ---------- CYMBAL CRICKET: świerszcz w muszce, z talerzami ----------
-- f 0-3 stoi i cyka, 4 przysiada, 5-6 w skoku, 7-8 talerze szeroko, 9 brzdęk, 10-11 trzęsie się od własnego hałasu
function W.swierszcz(rot, f)
	local o = R.model(rot, 1.8)
	local G1, G2, G3 = PAL.p1kaktus, PAL.p1kaktusc, PAL.p1kaktusj
	local lot, sz, brz, tr = f == 5 or f == 6, f == 7 or f == 8, f == 9, f > 9
	local z = f == 4 and -1.4 or lot and 2 or ({ 0, .3, .5, .3 })[f % 4 + 1]
	local dr = tr and (f % 2 == 0 and .5 or -.5) or 0
	for q = -1, 1, 2 do -- wielkie tylne nogi z kolanem wyżej niż głowa
		local n = o:at(q * .32, .2, .34 + z * .1, 0, 1, lot and -120 or -26, q * 16) n:m(0, 0, 0, 1.7, 2.4, lot and 5 or 7.4, G1) local m = n:at(0, 0, lot and .5 or .72, 0, 1, lot and 10 or 196) m:m(0, 0, 0, 1.1, 1.1, lot and 7 or 9.4, G2) if not lot then o:m(q * 4.4, 2, 0, 1.6, 3.4, .9, G2) end
		o:m(q * 1.6, -2, 0, 1, 1.4, 3.4 + max(0, z), G2)
	end
	local b = o:at(dr * .1, .04, (3 + z) * .1, 0, 1, lot and 18 or sz and -16 or brz and 14 or 2)
	b:m(0, 1.6, 0, 4.6, 7, 4.4, G1) b:m(0, 4.6, .6, 3.4, 3.4, 3, G2) b:m(0, 1.8, 4.2, 3.6, 7.4, 1, G3) b:m(0, -1.8, 1, 4.4, 3, 6, G1) b:m(0, -3.4, 1.6, 3, .5, 4.4, G3)
	for q = -1, 1, 2 do b:m(q * 1.4, -3.7, 5, 1.6, .6, 1.3, PAL.czer) end b:m(0, -3.9, 5.1, 1, .6, 1, PAL.czerj) -- muszka
	local h = b:at(dr * .12, -.2, .7, 0, 1, sz and -14 or 0, tr and dr * 24 or 0) h:m(0, 0, 0, 5.6, 4.8, 4.6, G1) h:m(0, -2.5, .4, 2.6, .5, .8, brz and INK or G2)
	for q = -1, 1, 2 do h:m(q * 1.9, -2.2, 1.6, 2.5, 1, 2.7, PAP) if tr then h:m(q * 1.9, -2.9, 2, 1.4, .3, 1.4, INK) h:m(q * 1.9, -3, 2.3, .7, .3, .7, PAP) else h:m(q * 1.7, -2.9, brz and 2.6 or 1.9, 1, .3, brz and .5 or 1.3, INK) end local a = h:at(q * .14, 0, .44, 0, 1, 26 + (tr and dr * 30 or 0), q * (22 + f % 2 * 6)) a:m(0, 0, 0, .6, .6, 5, G2) a:at(0, 0, .48, 0, 1, 40):m(0, 0, 0, .6, .6, 4, G2) end
	-- ręce z talerzami
	for q = -1, 1, 2 do
		local a = b:at(q * .26, -.2, .58, 0, 1, sz and 0 or 0, 0)
		local x, y, zz, kr_ = q * 3.6, -4.6, 1, 62
		if sz then x, y, zz, kr_ = q * 9, -1, 4 + f % 2 * .6, 30 elseif brz then x, y, zz, kr_ = q * .8, -6, 2, 90 elseif tr then x, y, zz, kr_ = q * 5 + dr, -4, -1, 50 end
		for i = 0, 3 do local e = i / 3 a:m(x * e, y * e, zz * e, 1.1, 1.1, 1.1, G2) end
		local t = a:at(x * .1, y * .1, zz * .1, 0, 1, 0, q * -kr_) kr(t, 0, 0, 0, 7.4, .7, ZL) kr(t, 0, 0, .5, 3.4, .9, ZLC) t:m(0, 0, 1.2, 1, 1, 1, PAL.czer)
	end
	if brz then for i = 0, 5 do local a = i * 1.047 b:m(cos(a) * 6.4, -7, 7 + sin(a) * 6, 1.4, .6, 1.4, i % 2 == 0 and ZL or PAP) end end
	return R.duszek(o, { prog = .5 })
end
-- zgubiona książka o ciszy
function W.ksiega(f)
	local o = R.model(30, 1.9) local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	kr(o, 0, 0, 0, 11, .8, PIC) local b = o:at(0, 0, .1 + z * .05, 0, 1, -22, 8) b:m(0, 0, 0, 8, 10, 1, PL) b:m(.4, 0, 1, 7.2, 9.4, 2.2, PAP) b:m(0, 0, 3.1, 8, 10, 1, PL) b:m(-3.9, 0, 0, .8, 10, 4.1, PLC) b:m(.4, -1, 4.1, 4, 2.4, .3, ZL) for q = -1, 1, 2 do b:m(q * 1.2 + .4, 2, 4.1, 1.4, 2.8, .3, ZL) end b:m(1.6, 5.2, 1.6, 1.2, 1.4, .4, PAL.czer)
	return R.duszek(o, { prog = .5 })
end
return W
