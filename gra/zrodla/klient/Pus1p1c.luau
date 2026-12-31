--!native
--!optimize 2
-- Wygląd SIR SPITSALOT: obrażony wielbłąd rycerz. Dwa garby pod rycerską kapą, hełm z przyłbicą i pióropuszem, na grzbiecie za dużo tobołów. Garby puchną od wody i kurczą się, gdy leje.
-- Tu są też: glut, błoto, mur z zaschniętego błota, toboły, zamek z piasku i uciekający tobół (zwykły potwór).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local F, FC, FJ = PAL.p1sir, PAL.p1sirc, PAL.p1sirj
local K1, K1C, K2 = PAL.pindygoj, PAL.pindygo, PAL.papier -- kapa w pola: granat i biel
local ST, STJ, STC = PAL.stal, PAL.stalj, PAL.niebc
local PIA, PIJ, PIC, CIE = PAL.p1wydma, PAL.p1wydmaj, PAL.p1wydmac, PAL.p1cien
local MO, MOC = PAL.p1mok, PAL.p1mokc
local WO, WOJ = PAL.p2woda, PAL.p2wodaj
local SL, SLJ, SLC = PAL.p1slina, PAL.p1slinaj, PAL.p1slinac
W.K = 2.35
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end

-- ---------- części rycerza ----------
-- noga: a = wymach w biodrze, z = zgięcie w kolanie
local function noga(t, x, y, a, z, przod)
	local l = t:at(x * .1, y * .1, .16, 0, 1, a)
	l:m(0, 0, -7, 3.6, przod and 3.8 or 4.6, 7.6, F)
	local d = l:at(0, 0, -.64, 0, 1, z)
	d:m(0, 0, -6, 2.4, 2.6, 6.6, FC) d:m(0, -.4, -1.4, 3.6, 3.6, 2.6, ST) d:m(0, -2, -.8, 1.4, .8, 1.4, ZL) d:m(0, -.9, -7.4, 4.6, 5.8, 1.6, FC) d:m(0, -3.2, -7.4, 4.2, 1.6, 1.2, INK)
end
-- garb pod kapą: s = ile w nim wody (.5 pusty … 1 zwykły … 1.7 pełny)
local function garb(t, y, s, k)
	local pel = s > 1.25
	local a, b = k and K1 or K2, k and K2 or K1
	kr(t, 0, y, 10.4, 9.4 * s, 3.4 * s, a) kr(t, 0, y, 10.4 + 3.2 * s, 7.6 * s, 2.8 * s, a) kr(t, 0, y, 10.4 + 5.8 * s, 4.8 * s, 1.9 * s, a) kr(t, 0, y, 10.4 + 7.4 * s, 2.4, 1.6, ZL)
	kr(t, 0, y, 10.4 + 2.6 * s, 9 * s + .5, .8, ZL)
	-- tarcza z kroplą na boku garbu
	for q = -1, 1, 2 do t:m(q * 4.6 * s, y, 10.8 + 3.4 * s, 1, 3 * s, 3 * s, pel and WOJ or b) t:m(q * 4.9 * s, y, 11.4 + 3.4 * s, .8, 1.2 * s, 1.6 * s, pel and WO or ZL) end
end
-- głowa: pr = przyłbica (0 zamknięta … 1 podniesiona), us = usta (0..1), oc = oczy (0 zblazowane, 1 zamknięte, 2 krzyżyki, 3 wytrzeszcz), pol = policzki pełne wody, hel = 0 bez hełmu, 1 w hełmie, 2 hełm pełen wody, 3 hełm na bakier
local function glowa(h, pr, us, oc, pol, hel, f)
	f = f or 0
	h:m(0, .4, 0, 6.6, 7.4, 6.4, F)
	-- pysk z wiecznie obrażoną wargą
	h:m(0, -5.8, .2, 5.4, 6.4, 4, F) h:m(0, -6.4, 3.8, 4.4, 4.4, 1, FJ)
	for q = -1, 1, 2 do h:m(q * 1.5, -9.4, us > .5 and 1.2 or .2, 2.7, 2.2, 3.6, FJ) h:m(q * 1.3, -10.6, 2.2, 1, .3, 1, INK) end
	local d = h:at(0, -.34, .04, 0, 1, us * 34) d:m(0, -3, -1.8, 4.8, 6.4, 2, FC) d:m(0, -6.4, -1.4 - us, 4.2, 1.8, 2.4, FJ) if us > .3 then d:m(0, -3.4, .1, 3.8, 5, .5, PAL.czerj) d:m(0, -5.8, .2, 3, .9, .9, PAP) h:m(0, -6, -.4, 4, 5, .8, PAL.bordo or PAL.czerc) end
	d:m(0, -2.6, -4, 2.2, 2.4, 2.4, FC)
	if pol then for q = -1, 1, 2 do h:m(q * 3.6, -4.4, -.6, 3.4, 5, 4.6, FJ) h:m(q * 5, -4.4, .4, .8, 3, 2.4, F) end end
	-- oczy
	for q = -1, 1, 2 do
		local X = q * 3.3
		if oc == 1 then h:m(X, -1.8, 3.6, .8, 3, .8, INK) h:m(q * 3.6, -3.2, 3, .7, .7, .7, INK) h:m(q * 3.6, -.8, 3, .7, .7, .7, INK)
		elseif oc == 2 then for e = -1, 1, 2 do h:at(q * .35, -.18, .42, 0, 1, e * 45):m(0, 0, -1.8, .7, .8, 3.6, INK) end
		else h:m(X, -1.8, 2.6, .9, 3.2, 3.2, PAP) h:m(q * 3.6, oc == 3 and -1.8 or -2.4, oc == 3 and 3.6 or 2.8, .7, 1.4, oc == 3 and 1.4 or 1.8, INK) if oc == 0 then h:m(q * 3.5, -1.8, 4.2, 1.1, 3.8, 1.8, FC) for e = 0, 2 do h:m(q * 4.2, -3.2 + e * 1.2, 3.8, .8, .5, .5, INK) end end end
	end
	-- uszy wystają bokami spod hełmu
	for q = -1, 1, 2 do local e = h:at(q * .4, .18, .56, 0, 1, 0, q * 58) e:m(0, 0, 0, 1.8, 2.6, 4, F) e:m(0, -1, .6, 1, .8, 2.6, FJ) end
	if hel == 0 then h:m(0, .6, 6.2, 5, 5.4, 1.2, FC) h:m(.3, -.6, 7, 3, 3, 1.4, FC) h:m(-.4, 0, 8.2, 1.4, 1.4, 1.2, FC) return end
	local m = hel == 3 and h:at(.14, .1, .1, 24, 1, -12, 16) or h
	-- hełm: garnek ze stali, złoty grzbiet, czerwony pióropusz
	kr(m, 0, .8, 5, 9.4, 2.4, ST) kr(m, 0, .8, 7.2, 8.6, 1.8, STJ) kr(m, 0, .8, 8.8, 5.6, 1.4, STJ) m:m(0, .6, 5.2, 1.4, 9.8, 4.4, ZL) m:m(0, .6, 9.4, 1.2, 5.6, 1.4, ZL)
	for q = -1, 1, 2 do m:m(q * 4, 1.8, 1, 1, 5, 4.4, ST) m:m(q * 4.4, 0, 5.2, 1.2, 1.8, 1.8, ZL) end
	local p = m:at(0, .16, 1.02, 0, 1, -24 - f % 2 * 6) for i = 0, 4 do p:m(0, i * .5, i * 2, 2.2 + i * .4, 3.2 - i * .1, 2.4, i % 2 == 0 and PAL.czer or PAL.czerj) p = p:at(0, 0, 0, 0, 1, -13) end p:m(0, 2.4, 9.6, 1.8, 2, 1.6, PAL.czerc)
	-- przyłbica chodzi na zawiasach
	local v = m:at(0, 0, .56, 0, 1, -pr * 62) v:m(0, -4.4, -2.6, 8.4, 1.4, 4.2, STJ) v:m(0, -5.4, -1.8, 4, 1.4, 3, STJ) for q = -1, 1, 2 do v:m(q * 4, -2.4, -2.4, 1.2, 4.4, 3.6, ST) v:m(q * 2.6, -5.3, -.6, 2.2, .5, .9, INK) for i = 0, 2 do v:m(q * (1 + i), -5.9 + i * .4, -1.8 + i % 2 * .2, .4, .5, .9, INK) end end
	if hel == 2 then -- hełm pełen wody, a w nim rybka
		v:m(0, -4.7, -2.4, 8, 1.4, 2.6, WOJ) kr(m, 0, .8, 9.6, 8, .9, WO) for i = 0, 3 do local a = i * 1.57 + .6 m:m(cos(a) * 4.8, sin(a) * 4.8 + .8, 2 - (f + i) % 4 * 1.6, 1.2, 1.2, 2.6, WOJ) end
		local z = 11.4 + ({ 0, 2.4, 3.4, 1.6 })[f % 4 + 1] m:m(1, 0, z, 1.2, 3, 1.8, PAL.p1kwiat) m:m(1, 2, z + .2, .8, 1.4, 1.6, PAL.czerj) m:m(1.7, -.8, z + .9, .3, .5, .5, INK)
	end
end
-- cały wielbłąd. p: z = wysokość grzbietu, t = pochył tułowia (ujemny = przód w górę), b = przechył na bok, n = { przód l, przód p, tył l, tył p } po { biodro, kolano }, s = trzy zgięcia szyi, h = pochył głowy, hb = obrót głowy, pr, us, oc, pol, hel, g = { garb, garb }, tob = toboły na grzbiecie, og = ogon, f
local STOJ = { { 0, 0 }, { 0, 0 }, { 6, -12 }, { 6, -12 } }
local function sir(o, p)
	local z = p.z or 14
	local t = o:at(0, (p.y or 0) * .1, z * .1, 0, 1, p.t or 0, p.b or 0)
	local n = p.n or STOJ
	noga(t, -3.6, -8, n[1][1], n[1][2], true) noga(t, 3.6, -8, n[2][1], n[2][2], true) noga(t, -3.6, 9.4, n[3][1], n[3][2]) noga(t, 3.6, 9.4, n[4][1], n[4][2])
	t:m(0, .5, 0, 10.6, 25, 9.6, F) t:m(0, -10.6, .4, 9, 6, 8.4, F) t:m(0, .5, -.8, 8.4, 21, 1.4, FC)
	-- kapa: pola na zmianę, złota lamówka, zęby na dole
	for i = 0, 4 do
		local y = -9.4 + i * 5 local k = i % 2 == 0
		t:m(0, y, 8.6, 11.2, 5, 2, k and K1 or K2)
		for q = -1, 1, 2 do
			local c = (k == (q > 0)) and K1 or K2
			t:m(q * 5.7, y, -.6, 1.2, 5, 10.6, c) t:m(q * 5.7, y, -2.2, 1.1, 3.4, 1.8, c) t:m(q * 5.8, y, -3.2, 1, 1.6, 1.2, ZL) t:m(q * 6, y, .2, 1, 5, .9, ZL)
		end
	end
	t:m(0, 13, -.4, 10.4, 1, 10, K1) t:m(0, 13.2, .2, 10.8, 1, .9, ZL) t:m(0, 13.3, 4, 3, .9, 3.6, K2)
	-- na boku herb: korona nad kroplą
	for q = -1, 1, 2 do t:m(q * 6.4, .6, 2.6, .5, 3.8, 3.8, ZL) t:m(q * 6.6, .6, 3, .5, 2, 2, WO) t:m(q * 6.6, .6, 5, .5, .9, 1, WOJ) end
	local g = p.g or { 1, 1 }
	garb(t, -4.4, g[1], true) garb(t, 6.6, g[2], false)
	-- toboły: zwinięty dywan w poprzek, garnek i kufer z tyłu
	if p.tob ~= false then
		local a = t:at(0, .11, 1.16) for i = -2, 2 do a:m(i * 3.6, 0, 0, 3.7, 3.2, 3.2, i % 2 == 0 and PAL.czer or ZL) end for q = -1, 1, 2 do a:m(q * 9.2, 0, .5, .5, 2, 2, PAP) end
		t:m(0, 12.4, 9.8, 7.4, 4.4, 4, PAL.skrzynia) t:m(0, 12.4, 13, 7.8, 4.8, 1.2, PAL.wieko) t:m(0, 14.8, 11.6, 1.6, .6, 1.8, ZL)
		for q = -1, 1, 2 do local w = t:at(q * .84, .12, .98, 0, 1, 0, q * ((p.f or 0) % 2 * 8 - 4)) kr(w, 0, 0, -5.4, 3.6, 2.8, q > 0 and PAL.pturkus or PAL.pterak) w:m(0, 0, -2.8, .5, .5, 3, INK) end
	end
	local og = t:at(0, 1.3, .84, 0, 1, -(p.og or 150)) og:m(0, 0, 0, 1.2, 1.2, 7, F) og:m(0, 0, 6.6, 2.2, 2.2, 3.2, FC)
	-- szyja w esie, na dole kolczuga i dzwonek
	local s = p.s or { 62, -26, -34 }
	local c = t:at(0, -1.16, .5, 0, 1, s[1]) c:m(0, 0, -1, 6.6, 6.8, 7.4, ST) for i = 0, 2 do c:m(0, 0, i * 2.2, 7, 7.2, .7, i == 0 and ZL or STJ) end
	c = c:at(0, 0, .56, 0, 1, s[2]) c:m(0, 0, -.6, 5.6, 5.8, 7, F) c:m(0, 0, 0, 6.2, 6.4, 1.4, PAL.czer) c:m(0, -3.6, -1.6, 2.2, 1.6, 2.2, ZL) c:m(0, 3, 1, 2, 1, 5.4, FC)
	c = c:at(0, 0, .58, 0, 1, s[3]) c:m(0, 0, -.6, 5, 5.2, 6.4, F) c:m(0, 2.8, 0, 1.8, 1, 5.6, FC)
	local h = c:at(0, -.06, .54, p.hb or 0, 1, p.h or 0)
	glowa(h, p.pr or .15, p.us or 0, p.oc or 0, p.pol, p.hel or 1, p.f)
	return h
end
local function idz(f, m) local l = {} for i, q in { 0, pi, pi * .5, pi * 1.5 } do local a = f * pi / 4 + q l[i] = { sin(a) * 26 * (m or 1), -max(0, cos(a)) * 40 * (m or 1) } end return l end
-- an = poza, f = klatka
local POZA = {}
function POZA.stoi(f) local e = ({ 0, .5, .8, .4 })[f % 4 + 1] return { z = 14 - e * .4, f = f, s = { 62 - e * 2, -26, -34 + e * 2 }, us = f % 4 == 2 and .22 or 0, oc = f == 4 and 1 or 0, g = { 1 + e * .02, 1 } } end
function POZA.idzie(f) return { z = 14 + abs(sin(f * pi / 4)) * .8, n = idz(f), f = f, s = { 60 + sin(f * pi / 4) * 6, -24, -36 }, og = 150 + f % 2 * 14 } end
-- 0-1 nabiera flegmy (głowa w tył, policzki pełne), 2 pluje, 3 dyszy z wargą na wierzchu
function POZA.pluje(f) if f < 2 then return { f = f, t = -5, s = { 30 - f * 6, -30, -14 }, h = -16, pr = .9, pol = true, oc = f == 1 and 1 or 0 } elseif f == 2 then return { f = f, t = 5, z = 13.4, s = { 84, -22, -34 }, h = -10, pr = 1, us = 1, oc = 3 } end return { f = f, s = { 74, -26, -38 }, pr = .8, us = .45, oc = 0 } end
-- pije: łeb w piachu, garby rosną; f 0..5
function POZA.pije(f) local g = 1 + f * .12 return { f = f, z = 12.4, t = 9, n = { { -20, 0 }, { -20, 0 }, { 8, -14 }, { 8, -14 } }, s = { 112, 8 + f % 2 * 5, 12 }, h = -26, pr = .7, us = .5, oc = 1, pol = f % 2 == 1, g = { g, g + (f % 2) * .08 }, og = 120 } end
-- leje: zaparty nogami; f = 0..7: para klatek drgań razy cztery stopnie pustki
function POZA.leje(f) local q = 1.6 - (f // 2) * .3 local e = f % 2 return { f = f, z = 12.6 + e * .3, t = -4, n = { { 24, 0 }, { 20, 0 }, { -16, -4 }, { -22, -4 } }, s = { 58 + e * 2, -14, -24 }, h = -6 - e * 2, pr = 1, us = 1, oc = 3, pol = e == 0, g = { q + e * .06, q - e * .06 }, og = 80 + e * 20 } end
-- zadem do przodu: f 0-3 cofa się i kręci kuprem, 4 siada, 5-8 siedzi rozpłaszczony, 9 wstaje
function POZA.siada(f)
	if f < 4 then local b = f % 2 == 0 and 7 or -7 return { f = f, z = 13.6, b = b, t = 5, n = idz(f * 2, .6), s = { 70, -30, -32 }, hb = b * 5, oc = f < 2 and 0 or 1, us = .2, og = 60 + f * 14 }
	elseif f == 4 then return { f = f, z = 16, t = -30, n = { { 34, -10 }, { 34, -10 }, { 60, -86 }, { 60, -86 } }, s = { 72, -30, -14 }, oc = 1, og = 40 } end
	local e = f == 9 and 3 or 0
	return { f = f, z = 7.4 + e, t = -20 + e, n = { { 22, -4 }, { 18, -4 }, { 74, -76 }, { 74, -76 } }, s = { 76, -30, -26 + (f % 2) * 4 }, oc = f == 5 and 3 or f % 2, us = f == 5 and .6 or .15, og = 100, g = { 1 + (f == 5 and -.2 or 0), 1 + (f == 5 and -.24 or 0) } }
end
-- trzęsie się jak mokry pies: toboły lecą; f 0..3, 4 = już bez tobołów
function POZA.trzesie(f) local b = f % 2 == 0 and 11 or -11 return { f = f, z = 13.4, b = b, s = { 58, -26, -30 }, hb = -b * 2.4, oc = 1, us = .3, tob = f < 2, og = 60 + f * 20, g = { 1, 1 } } end
-- a… a… a… psik: f 0-2 coraz dalej w tył, 3 psik, 4 odrzucony na zadzie
function POZA.apsik(f)
	if f < 3 then return { f = f, z = 14, t = -4 - f * 5, s = { 40 - f * 16, -26, -18 + f * 2 }, h = -20 - f * 8, pr = .4 + f * .3, us = .3 + f * .3, oc = f == 2 and 1 or 0 }
	elseif f == 3 then return { f = f, z = 12, t = 12, s = { 96, 0, -14 }, h = 0, pr = 1, us = 1, oc = 1, og = 30 } end
	return { f = f, z = 12.4, t = -14, n = { { 40, -8 }, { 34, -8 }, { 20, -30 }, { 20, -30 } }, s = { 60, -26, -20 }, pr = .9, us = .4, oc = 3, og = 30 }
end
-- hełm pełen wody: chwieje się z rybką na czubku
function POZA.zalany(f) local a = sin(f * pi / 2) return { f = f, z = 12.6, b = a * 6, n = { { 14, -8 }, { -14, -4 }, { 14, -18 }, { -6, -10 } }, s = { 70, -20 + a * 6, -30 }, hb = a * 22, pr = 0, us = .3, oc = 2, hel = 2, g = { .8, .8 }, og = 160 } end
POZA.oglusz = function(f) local a = sin(f * pi / 2) return { f = f, z = 12.8, b = a * 5, n = { { 12, -8 }, { -12, -4 }, { 12, -18 }, { -6, -10 } }, s = { 78, -20 + a * 6, -34 }, hb = a * 24, pr = .3, us = .4, oc = 2, hel = 3, og = 160 } end
-- staje dęba i ryczy
function POZA.ryczy(f) local e = f % 2 return { f = f, z = 16.4, y = 2, t = -30, n = { { 60 + e * 24, -70 }, { 86 - e * 24, -70 }, { 30, -10 }, { 30, -10 } }, s = { 62, -26, -20 + e * 4 }, h = -8, pr = 1, us = 1, oc = 3, og = 60 + e * 30 } end
-- ukłon na wejście: f 0-2 coraz niżej, 3 przyłbica z trzaskiem na nosie
function POZA.klania(f) local e = min(f, 2) return { f = f, z = 14 - e * 2.6, t = e * 9, n = { { 10 + e * 26, -e * 40 }, { -e * 14, 0 }, { 6, -12 }, { 6, -12 } }, s = { 70 + e * 14, -20 + e * 10, -30 + e * 16 }, pr = f == 3 and 0 or .9, oc = 1, og = 150 } end
-- bez wody: garby jak skarpety; f 0..3 coraz mniejsze
function POZA.pusty(f) local q = ({ .9, .65, .45, .3 })[min(3, f) + 1] return { f = f, z = 13.6 - f, t = f * 2, s = { 72 + f * 6, -22, -34 }, pr = .6, us = .5, oc = f % 2 == 0 and 3 or 1, g = { q, q }, tob = false } end
function W.sir(rot, an, f) local o = R.model(rot, W.K) sir(o, POZA[an](f)) return R.duszek(o, { prog = .5, hatch = true }) end
-- pokonany: f 0 klęka przodem, 1 klęka cały, 2 leży, 3 leży, a hełm spadł i siedzi na zadzie
function W.pada(rot, f)
	local o = R.model(rot, f > 1 and W.K * .93 or W.K)
	local n = { { { 40, -110 }, { 40, -110 }, { 10, -14 }, { 10, -14 } }, { { 60, -130 }, { 60, -130 }, { 66, -130 }, { 66, -130 } } }
	local p = f == 0 and { z = 10, t = 16, n = n[1], s = { 70, -26, -34 }, oc = 0, us = .3 } or { z = 5.6, b = f == 1 and 4 or 0, n = n[2], s = f == 1 and { 70, -30, -30 } or { 96, 4, 0 }, h = f > 1 and -14 or 0, oc = f == 1 and 0 or 1, us = .2 }
	p.g, p.tob, p.hel, p.f, p.pr = { .35, .35 }, false, f == 3 and 0 or 1, f, .4
	sir(o, p)
	if f == 3 then local m = o:at(.1, 1.24, 1.5, 200, 1, -26, 14) kr(m, 0, 0, 0, 9.4, 2.4, ST) kr(m, 0, 0, 2.2, 8.6, 1.8, STJ) kr(m, 0, 0, 3.8, 5.6, 1.4, STJ) m:m(0, 0, .2, 1.4, 9.8, 4.4, ZL) local q = m:at(0, .1, .5, 0, 1, -30) for i = 0, 4 do q:m(0, i * .5, i * 2, 2.2 + i * .4, 3.2, 2.4, i % 2 == 0 and PAL.czer or PAL.czerj) q = q:at(0, 0, 0, 0, 1, -13) end end
	return R.duszek(o, { prog = .5, hatch = true })
end


-- ---------- co lata i co zostaje ----------
local PO = W.POC
function PO.p1glut(f)
	local o = R.model(f * 45, 2.3) local b = o:at(0, 0, .5, 0, 1, f * 45)
	for _, q in OSM do b:m(0, 0, -3, 7.4 * q[1], 7.4 * q[2], 6, SL) end b:m(0, 0, -3.8, 4, 4, 7.6, SL) b:m(-1, -1.6, 1.4, 3, 3, 2.6, SLJ) b:m(2.6, 2.4, -2, 2.6, 2.6, 2.4, SLC)
	o:m(0, 5 + f % 3, 5, 2.4, 2.4, 2.4, SL) o:m(1.4, 8 + f % 2, 6.4, 1.4, 1.4, 1.4, SLJ)
	return R.duszek(o, { prog = .7 })
end
-- rozpłaszczony glut w miejscu, od którego się odbił
function PO.p1odbitka(f) local o = R.model(20, 2) for i = 0, 7 do local a = i * .785 local r = 5 + i % 3 * 1.6 o:m(cos(a) * r, sin(a) * r, 0, 4 - i % 2, 4 - i % 2, 1 + i % 2 * .6, i % 3 == 0 and SLJ or SL) end kr(o, 0, 0, 0, 9, 1.4, SL) o:m(1, -1, 1.2, 3.4, 3, .8, SLJ) return R.duszek(o, { prog = .7 }) end
local function sterta(f) local o = R.model(f * 40, 1.7) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 5, sin(a) * 5, 0, 5, 5, 1 + (i + f) % 3 * .5, i % 2 == 0 and MO or MOC) end return R.duszek(o, { prog = .7 }) end
PO.p1mur = sterta
-- toboły: w locie i na ziemi (trzęsą się, zanim pękną)
local function pakunek(o, z, a, b_, f, wz)
	local b = o:at(0, 0, z, 0, 1, a, b_)
	if wz == 0 then -- kufer
		b:m(0, 0, 0, 10, 7, 5.6, PAL.skrzynia) b:m(0, 0, 5.4, 10.6, 7.6, 1.8, PAL.wieko) for q = -1, 1, 2 do b:m(q * 3.2, 0, 0, 1.2, 7.8, 7.6, ZL) end b:m(0, -3.8, 3.6, 2, .8, 2.4, ZL)
	elseif wz == 1 then -- węzełek w grochy
		kr(b, 0, 0, 0, 9.4, 5, PAL.czer) kr(b, 0, 0, 5, 6.4, 1.8, PAL.czer) b:m(0, 0, 6.6, 2, 2, 1.6, PAL.czerj) b:m(2, 0, 7.4, 3.4, 1.4, 2, PAL.czerj) b:m(-2, 0, 7.4, 3.4, 1.4, 2, PAL.czerj) for i = 0, 5 do local e = i * 1.05 b:m(cos(e) * 4.6, sin(e) * 4.6, 1 + i % 2 * 2, 1.2, 1.2, 1.2, PAP) end
	else -- garnek
		kr(b, 0, 0, 0, 7.6, 5.4, PAL.pturkus) kr(b, 0, 0, 5.2, 8.4, 1, PAL.pturkusj) kr(b, 0, 0, 6.2, 5.4, .9, PAL.pturkus) b:m(0, 0, 7, 1.6, 1.6, 1.2, ZL) for q = -1, 1, 2 do b:m(q * 4.8, 0, 3, 2, 1.4, 1.4, ZL) end
	end
end
function PO.p1tobl(f) local o = R.model(f * 30, 1.9) pakunek(o, .3, f * 45, f * 20, f, 0) return R.duszek(o, { prog = .7 }) end
function PO.p1toblb(f) local o = R.model(f * 30, 1.9) pakunek(o, .3, f * 45, f * 20, f, 1) return R.duszek(o, { prog = .7 }) end
function PO.p1toblc(f) local o = R.model(f * 30, 1.9) pakunek(o, .3, f * 45, f * 20, f, 2) return R.duszek(o, { prog = .7 }) end
PO.p1pak = sterta
function W.pak(wz, f) local o = R.model(24 + wz * 30, 1.9) o:m(0, 0, 0, 12, 9, .5, CIE) pakunek(o, f > 0 and .06 or 0, f > 0 and (f % 2 * 10 - 5) or 0, f > 0 and (f % 2 * 8 - 4) or 0, f, wz) return R.duszek(o, { prog = .6 }) end
-- co wyskakuje z pękniętego tobołu: czajnik, sandał, świecznik
function PO.p1czaj(f) local o = R.model(f * 45, 1.8) local b = o:at(0, 0, .5, 0, 1, 0, f * 45) kr(b, 0, 0, -2.4, 6.4, 5, ZL) kr(b, 0, 0, 2.4, 4, 1.2, ZLC) b:m(0, 0, 3.4, 1.4, 1.4, 1.2, PAL.czer) b:m(4.4, 0, 0, 3.4, 1.4, 1.4, ZL) b:m(5.8, 0, 1, 1.4, 1.4, 2.4, ZL) b:m(-4.4, 0, -1, 1.2, 1.2, 4, PAL.latarnia) return R.duszek(o, { prog = .7 }) end
function PO.p1sand(f) local o = R.model(f * 45, 1.8) local b = o:at(0, 0, .5, 0, 1, f * 45) b:m(0, 0, 0, 3.6, 8, 1.2, PAL.skora) b:m(0, -1.4, 1.2, 3.8, 2, 1.6, PAL.czer) b:m(0, 3, 1.2, 3.8, 1.4, 2, PAL.czer) return R.duszek(o, { prog = .7 }) end
-- mur z zaschniętego błota: s = 0 rośnie, 1 stoi, 2 pęka
function W.mur(rot, s)
	local o = R.model(rot, 2)
	local h = s == 0 and 6 or 11.5
	for i = -2, 2 do
		local e = h - abs(i) * 1.1 + (i * 7 % 3) * .9
		o:m(i * 3, 0, 0, 3.2, 5 - abs(i) * .5, e, s == 0 and MOC or i % 2 == 0 and PAL.pskala or MO)
		if s > 0 then o:m(i * 3, 0, e, 2.6, 3.6 - abs(i) * .4, .9, PIJ) o:m(i * 3 + .6, -2.7 + abs(i) * .25, e * .45, 1.4, .4, .8, MOC) end
	end
	for i = 0, 6 do o:m(-8 + i * 2.7, i % 2 * 6 - 3, 0, 3.2, 3, 1.4 + i % 3 * .5, s == 0 and MO or i % 2 == 0 and MO or PIC) end
	if s == 0 then for i = -1, 1 do o:m(i * 4, -2.4, h * .5, 1, .8, 2.6, WOJ) end end
	if s == 2 then for _, q in { { -4, 3, 30 }, { 0, 6, -24 }, { 4.4, 2.4, 40 } } do o:at(q[1] * .1, -.27, q[2] * .1, 0, 1, 0, q[3]):m(0, 0, -2, .7, .5, 5, INK) end end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- strumień wody: k = 0 tuż za pyskiem … 2 na końcu; 3-4 rozbryzg
function W.woda(k, f)
	local o = R.model(f * 45, 1.9)
	if k > 2 then for i = 0, 7 do local a = i * .785 + f * .3 local r = 3 + (i + f) % 3 * 2.2 o:m(cos(a) * r, sin(a) * r, (i * 5 + f * 3) % 7 * 1.3, 2.2, 2.2, 2.2, i % 2 == 0 and WOJ or WO) end o:m(0, 0, 1, 4, 4, 4, PAP) return R.duszek(o, { prog = .8, cien = false }) end
	local r = 4.6 + k * 1.3 kr(o, 0, 0, -r * .5, r, r, WO) o:m(-.8, -.8, r * .1, r * .6, r * .6, r * .5, WOJ) for i = 0, 2 do local a = i * 2.1 + f * .8 o:m(cos(a) * r * .8, sin(a) * r * .8, (i + f) % 3 - 1, 1.6, 1.6, 1.6, i == 0 and PAP or WOJ) end
	return R.duszek(o, { prog = .8, cien = false })
end
function PO.p1krop(f) local o = R.model(f * 45, 2) kr(o, 0, 0, 1, 4.4, 4.4, WO) o:m(0, 0, 5, 2, 2, 2, WOJ) o:m(-.8, -1, 2.6, 1.6, 1.6, 1.6, PAP) return R.duszek(o, { prog = .8 }) end
-- baszta zamku z piasku: u = ile razy pękła (0..2), f = chorągiewka
function W.baszta(nr, u, f)
	local o = R.model(18 + nr * 60, 2.15)
	for i = 0, 7 do local a = i * .785 o:m(cos(a) * 6.4, sin(a) * 6.4, 0, 5, 5, 1.6 + i % 3 * .6, i % 2 == 0 and PIA or PIC) end
	kr(o, 0, 0, 0, 12, 7, PIC) kr(o, 0, 0, 7, 10.6, 5 - u * 1.4, PIA) local h = 12 - u * 1.4
	kr(o, 0, 0, h, 12.4, 1.6, PIC)
	for i = 0, 5 do if not (u > 0 and i == 2 or u > 1 and i < 4) then local a = i * 1.047 + .2 o:m(cos(a) * 5, sin(a) * 5, h + 1.6, 3, 3, 2.6, PIJ) end end
	o:m(0, -5.8, 0, 4, 1.6, 5, PAL.p1cienc) o:m(0, -5.6, 5, 2.6, 1.4, 1, PAL.p1cienc) for q = -1, 1, 2 do o:m(q * 5.6, 0, 7.6, 1, 1.6, 2.4, INK) end
	o:m(0, 0, h, .8, .8, 9, PAL.ppien) o:m(2.4 + f % 2 * .4, 0, h + 6 + f % 2 * .4, 4.4, .6, 2.6, nr % 2 == 0 and K1 or PAL.czer) -- muszelka i łopatka: to przecież zamek z piasku
	if nr % 3 == 0 then o:at(.6, -.5, .4, 30, 1, -30):m(0, 0, 0, 1.2, 1.2, 9, PAL.czerj) end o:m(-3, -5.8, 8.4, 2.4, .8, 2, PAL.p1kwiat)
	if u > 0 then for _, q in { { -3, 4, 30 }, { 2, 8, -30 }, { 4, 3, 36 } } do o:at(q[1] * .1, -.6, q[2] * .1, 0, 1, 0, q[3]):m(0, 0, -2, .8, .5, 4 + u, INK) end end
	return R.duszek(o, { prog = .55, hatch = true })
end

-- ---------- uciekający tobół: kufer na dwóch nóżkach ----------
-- f: 0-3 stoi i rozgląda się przez szparę, 4-11 biegnie, 12-13 przysiada i dygoce, 14-15 otwarty strzela, 16-17 zatrzaśnięty dyszy
function W.tobol(rot, f)
	local o = R.model(rot, 1.75)
	local bieg, dyg, str, dysz = f >= 4 and f < 12, f == 12 or f == 13, f == 14 or f == 15, f > 15
	local fa = (f - 4) * pi / 4
	local z = bieg and abs(sin(fa)) * 1.8 or dyg and -1.6 or dysz and -1 + f % 2 * .5 or ({ 0, .3, .5, .3 })[f % 4 + 1]
	for q = -1, 1, 2 do
		local s = bieg and sin(fa + (q > 0 and pi or 0)) or 0
		local l = o:at(q * .26, 0, .42, 0, 1, s * 42, dyg and q * -14 or 0) l:m(0, 0, -3.6, 1.5, 1.5, 4.4, FJ) l:m(0, -.8, -4.4, 2.8, 4.2, 1.8, PAL.czer) l:m(0, -.6, -2.8, 2.2, 2.4, .8, PAP)
	end
	local b = o:at(0, 0, .4 + z * .1, 0, 1, bieg and 14 or str and -14 or 0, dyg and (f % 2 * 10 - 5) or bieg and sin(fa) * 8 or 0)
	b:m(0, 0, 0, 11, 7.4, 5.6, PAL.skrzynia) for q = -1, 1, 2 do b:m(q * 3.6, 0, -.2, 1.5, 8, 6, PAL.skora) b:m(q * 5.6, 0, 2, .8, 2.6, 1.6, ZL) end
	b:m(2, -3.9, 1.4, 2.6, .5, 2, PAL.pturkusj) b:at(-.14, -.39, .2, 0, 1, 0, 12):m(0, 0, 0, 2.6, .5, 2.2, PAP) b:m(-1.4, -4.2, 2.6, 1.2, .4, .8, PAL.czer) -- naklejki z podróży
	-- wieko na zawiasach z tyłu, w szparze oczy
	local o_ = str and -(f == 14 and 58 or 82) or dyg and -16 - f % 2 * 8 or dysz and -10 or bieg and -8 - abs(sin(fa)) * 8 or -14
	b:m(0, .2, 5.4, 10, 6.4, 1.4, INK)
	if not str then for q = -1, 1, 2 do b:m(q * 1.9, -3.2, 5.7, 2, .6, dysz and .8 or 1.9, PAL.blyskj) b:m(q * 1.9 + (f % 4 == 1 and .4 or 0), -3.5, 5.9, .8, .4, dysz and .6 or 1.3, INK) end end
	local w = b:at(0, .37, .58, 0, 1, o_) w:m(0, -3.7, 0, 11.4, 7.8, 2.6, PAL.wieko) w:m(0, -3.7, 2.6, 9.4, 5.6, 1, PAL.wieko) for q = -1, 1, 2 do w:m(q * 3.6, -3.7, 0, 1.6, 8.2, 3.8, PAL.skora) end w:m(0, -7.8, -1.4, 2.2, .8, 2.6, ZL)
	for i = -2, 2 do w:m(i * 2, -7, -.9, .9, .8, 1, PAP) end -- ząbki zamka
	if str then b:m(-2.4, 0, 5.6, 3, 3, 3 + f % 2, PAP) b:m(1.6, .4, 5.6, 3.4, 2.6, 2.2, PAL.p1kwiat) b:m(3.6, -1, 5.6, 1.4, 1.4, 4, ZL) end
	-- skarpeta wystaje bokiem jak język
	b:at(.3, -.36, .54, 0, 1, dysz and 24 or 10):m(0, 0, -4.4 - (dysz and 1.6 or 0), 2, .8, 4.8, PAL.czerj)
	if dysz then b:m(0, -3.9, 4.4, 1, .4, 1, WOJ) end
	return R.duszek(o, { prog = .5 })
end
-- ---------- pudełko śniadaniowe giermka ----------
function W.sniad(f)
	local o = R.model(25, 1.8) local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	for i = 0, 7 do local a = i * .785 o:m(cos(a) * 6.4, sin(a) * 6.4, 0, 4.6, 4.6, 1.6 + i % 3 * .6, i % 2 == 0 and PIA or PIC) end kr(o, 0, 0, 0, 12, 1.8, PIA)
	local b = o:at(0, 0, .3 + z * .1, 10, 1, -14)
	b:m(0, 0, 0, 11, 7, 5, K1) b:m(0, 0, 2, 11.4, 7.4, 1, ZL) b:m(0, -3.6, .6, 4, .5, 3.6, PAP) b:m(0, -3.9, 1.2, 1.2, .4, 2.4, PAL.czer) b:m(0, -3.9, 2, 2.8, .4, .9, PAL.czer)
	local w = b:at(0, .34, .5, 0, 1, -34) w:m(0, -3.4, 0, 11.4, 7.4, 1.6, K1) w:m(0, -3.4, 1.6, 4, 1, 1.4, ZL) b:m(0, 0, 4.6, 8, 4.6, 1.4, PAL.krem) b:m(0, -1.4, 5.6, 8.4, 3, .8, PAL.drzewo2) b:m(0, -1, 6.2, 7, 3.6, 1.2, PAL.krem) b:m(3, -2.4, 5.4, 2, 1.6, 1, PAL.niebj)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 9, sin(a) * 9, 3 + (i + f) % 4 * 1.6, .9, .9, .9, ZL) end
	return R.duszek(o, { prog = .5 })
end
return W
