--!native
--!optimize 2
-- Wygląd TUSKERA: słoń kolejarz w czapce maszynisty w paski, ogrodniczkach i czerwonej chustce, z zegarkiem na łańcuszku i mosiężnymi okuciami na kłach.
-- Tu są też: głazy i skrzynie, które zjeżdżają po pochyłości, obrzeże wielkiej obrotnicy, ekspres, znaki stacji i HANDCAR GOPHERS (zwykły potwór).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZLC, CZ = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.czer
local SL, SLC, SLJ = PAL.p3slon, PAL.p3slonc, PAL.p3slonj
local DR, DRC, DRJ = PAL.p3dren, PAL.p3drenc, PAL.p3drenj
local DW, DWC, DWJ, ST, STJ = PAL.p3drew, PAL.p3drewc, PAL.p3drewj, PAL.stal, PAL.stalj
W.K = 2.7
local OSM = { { 1, .5 }, { .5, 1 }, { .8, .8 } }
local function kr(o, x, y, z, r, h, k) for _, q in OSM do o:m(x, y, z, r * q[1], r * q[2], h, k) end end
-- głaz: s = wielkość
local function glaz(o, x, y, z, s) o:m(x, y, z, 8.6 * s, 7 * s, 7 * s, PAL.p3skala) o:m(x, y, z + 1.2 * s, 9.8 * s, 6 * s, 4.6 * s, PAL.p3skala) o:m(x, y, z + 1 * s, 6.4 * s, 8.6 * s, 4.8 * s, PAL.p3skalac) o:m(x, y, z + 2.4 * s, 9.9 * s, 6.2 * s, 1.2 * s, PAL.p3krem) o:m(x, y, z + 2.4 * s, 6.6 * s, 8.8 * s, 1.2 * s, PAL.p3krem) o:m(x + .4 * s, y, z + 6.6 * s, 5.4 * s, 4.8 * s, 1.4 * s, PAL.p3skalaj) end

-- ---------- słoń ----------
-- trąba: a = o ile stopni unosi się pierwszy człon, da = o ile każdy następny, bok = skręt, f = co na końcu
local function traba(h, a, da, bok, f)
	local c = h:at(0, -.4, .2, 0, 1, -a, bok or 0)
	for i = 0, 6 do local w = 3.6 - i * .24 c:m(0, 0, -2, w, w, 2.3, i % 2 == 0 and SL or SLC) if i < 6 then c = c:at(0, 0, -.18, 0, 1, -da, (bok or 0) * .4) end end
	c:m(0, -.9, -2.8, 1.6, 1.2, 1.2, SLJ) if f then f(c:at(0, 0, -.24)) end
end
local function glowa(h, p)
	local oc = p.oc or 0
	kr(h, 0, .2, 0, 8, 7, SL) h:m(0, -.6, 5.6, 6.4, 6, 2.2, SL) h:m(0, -3.8, 1, 4.6, 1.6, 4, SL)
	if (p.us or 0) > 0 then h:m(0, -3.6, -1 - p.us, 3, 2.4, 1.6 + p.us, INK) h:m(0, -4, -1.2 - p.us, 2, 1.8, .8, PAL.roz) end
	for q = -1, 1, 2 do
		-- uszy: wielkie wachlarze
		local u = h:at(q * .38, .14, .36, q * (p.uch or 16)) u:m(q * 3.6, 0, -3.2, 6.6, 1.5, 8.4, SL) u:m(q * 4.2, 0, -1.6, 7, 1.3, 5.6, SL) u:m(q * 3.6, -.7, -2.2, 4.6, .6, 6.2, PAL.p3panj) u:m(q * 3.2, 0, -4.6, 3.6, 1.3, 1.6, SLC)
		-- kły z okuciem
		h:m(q * 2.7, -4.6, -.4, 1.4, 3, 1.4, PAP) h:m(q * 2.7, -6.2, -.2, 1.5, 1.2, 1.6, ZL) h:m(q * 2.7, -7.2, .4, 1.2, 1.4, 1.6, PAP) h:m(q * 2.7, -7.8, 1.6, 1, 1, 1.2, PAP)
		if oc == 2 then for e = -1, 1, 2 do h:at(q * .2, -.46, .48, 0, 1, 0, e * 45):m(0, 0, -1.2, .7, .5, 2.4, INK) end
		elseif oc == 1 then h:m(q * 2, -4.6, 4.5, 2.2, .5, .7, INK)
		else h:m(q * 2, -4.4, 3.8, 2, .5, 2, PAP) h:m(q * 1.8 + (p.pat or 0), -4.7, 3.9, 1.1, .4, oc == 3 and .9 or 1.4, INK) end
		h:at(q * .2, -.46, .62, 0, 1, 0, -q * (p.brw or 12)):m(0, 0, 0, 3, .9, 1.1, SLC)
	end
	-- czapka maszynisty: paski, daszek i odznaka
	local c = h:at((p.cx or 0) * .1, .02, .76 + (p.cz or 0), 0, 1, 4, p.cb or 0)
	kr(c, 0, 0, 0, 8.2, 1.6, DR) kr(c, 0, 0, 1.6, 9.2, 2.6, PAP) for i = -3, 3, 2 do c:m(i * 1.25, 0, 1.7, 1.1, 8.4 - abs(i) * .5, 2.7, DRJ) end kr(c, 0, 0, 4.2, 6.6, .8, DRJ) c:m(0, -5, 0, 6.4, 3, .7, DRC) c:m(0, -4.4, .8, 1.8, .6, 1.6, ZL)
	traba(h, p.ta or 14, p.td or 6, p.tb, p.tf)
end
local function reka(t, q, a, b, f) local r = t:at(q * .66, -.04, .84, 0, 1, -a, -q * b) kr(r, 0, 0, -3.6, 4.6, 4.4, SL) r:m(0, 0, -6.6, 3.4, 3.4, 3.4, SL) kr(r, 0, 0, -8.4, 4.4, 2.2, SLC) for i = -1, 1 do r:m(i * 1.2, -2.1, -8.4, 1, .5, .9, SLJ) end if f then f(r:at(0, 0, -.84)) end end
-- p: t, b = pochył, n = krok, rl, rp = ręce, h = głowa { obrót, w przód, w bok }
local function slon(o, p)
	local s = p.t0 and o:at(0, 0, p.z0 or 0, 0, 1, p.t0, p.b0 or 0) or o
	s = s:at(0, 0, (p.z or 0) * .1)
	local n = p.n or { 0, 0 }
	for q = -1, 1, 2 do local e = q < 0 and n[1] or n[2] local u = max(0, e) * 2.2
		local g = s:at(q * .3, 0, .52, 0, 1, -e * 26 - (p.kuc or 0), -q * (p.roz or 0)) kr(g, 0, 0, -3, 5.4, 4, DR) g:m(0, 0, -3.4, 4.6, 4.6, .8, DRJ) kr(g, 0, -.2, -5.2 + u * .2, 5.2, 2.2, SLC) for i = -1, 1 do g:m(i * 1.5, -2.6, -5.2 + u * .2, 1.2, .6, 1.1, SLJ) end end
	local t = s:at(0, 0, .5, 0, 1, p.t or 0, p.b or 0)
	kr(t, 0, 0, -.4, 10.6, 2, DR) kr(t, 0, 0, 1.4, 12.2, 5, DR) kr(t, 0, 0, 6.2, 11.4, 2.4, SL) kr(t, 0, 0, 8.2, 9.4, 1.6, SL)
	-- szelki, kieszeń z kluczem, zegarek na łańcuszku
	t:m(0, -5.4, 4.4, 6.6, 1.2, 4, DR) t:m(0, -6, 5, 3.4, .5, 2.4, DRJ) t:m(.9, -6.2, 6.4, .8, .5, 2.6, ST) t:m(.9, -6.2, 8.4, 1.6, .5, 1, STJ)
	for q = -1, 1, 2 do t:m(q * 3, -5.2, 8, 1.4, 1.2, 1.6, DR) t:m(q * 3, -5.9, 7.6, 1.2, .5, 1.2, ZL) t:m(q * 3, 0, 9.4, 1.4, 9, .8, DR) t:m(q * 3, 5, 5, 1.4, 1.2, 4.8, DR) end
	for i = 0, 3 do t:m(-3.2 - i * .9, -5.9 + i * .3, 4.2 - abs(i - 1.5) * .5, .7, .5, .6, ZL) end if not p.zeg then kr(t, -6, -4, 2, 2.2, 2, ZL) end
	-- chustka
	kr(t, 0, 0, 9.4, 8.4, 1.4, CZ) t:m(0, -4.6, 7.6, 3, 1, 2.2, CZ) for q = -1, 1 do t:m(q * 1.6, -4.7, 9.7, .6, .4, .6, PAP) end
	local e = t:at(0, .6, .2, 0, 1, 40, p.ogo or 0) e:m(0, 0, -5, 1, 1, 5, SLC) e:m(0, 0, -6.6, 1.8, 1.8, 2, INK)
	local a, b = p.rl or { 12, 16 }, p.rp or { 12, 16 }
	reka(t, -1, a[1], a[2], p.fl) reka(t, 1, b[1], b[2], p.fp)
	local h = p.h or { 0, 0, 0 }
	glowa(t:at(0, -.14, 1.04, h[1], 1, h[2] - 8, h[3]), p)
	return s, t
end
W.slon = slon
local POZA = {}
function POZA.stoi(f) local e = sin(f * pi / 2) return { b = e * 1.5, rl = { 14 + e * 4, 18 }, rp = { 14 - e * 4, 18 }, h = { e * 4, 0, 0 }, ta = 14 + e * 6, td = 5 + e * 3, uch = 16 + e * 12, pat = f == 3 and .4 or 0, oc = f == 4 and 1 or 0, ogo = e * 20 } end
function POZA.idzie(f) local e = sin(f * pi / 4) return { n = { e, -e }, z = abs(e) * 1.2, b = e * 6, t = 6, rl = { 14 + e * 34, 16 }, rp = { 14 - e * 34, 16 }, h = { 0, 0, -e * 5 }, ta = 20, td = 6, tb = e * 14, uch = 16 + abs(e) * 16, ogo = e * 30 } end
-- żwir: 0 trąba w ziemi, 1 zamach w tył, 2-3 miota
function POZA.miota(f)
	if f == 0 then return { t = 22, h = { 0, 10, 0 }, ta = -6, td = -4, rl = { 30, 30 }, rp = { 30, 30 }, oc = 3, uch = 4 }
	elseif f == 1 then return { t = -8, h = { 24, -8, 0 }, ta = 120, td = 18, tb = 24, rl = { -20, 40 }, rp = { 40, 30 }, oc = 3, brw = 18, uch = 30 } end
	return { t = 10, h = { f == 2 and 0 or -22, 0, 0 }, ta = 84, td = -6, tb = f == 2 and 8 or -24, us = 1.4, rl = { 30, 30 }, rp = { -20, 40 }, brw = 18, uch = 40 }
end
-- tupie: 0 noga w górze, 1 noga na ziemi
function POZA.tupie(f) return f == 0 and { b = -10, n = { 0, 2.6 }, z = .6, rl = { 60, 60 }, rp = { 60, 60 }, h = { 0, -8, 8 }, ta = 110, td = 20, brw = 18, uch = 34 } or { z = -.8, t = 10, n = { -.3, .4 }, rl = { -20, 40 }, rp = { -20, 40 }, h = { 0, 12, 0 }, ta = 30, td = 10, us = 1, oc = 1, brw = 18, uch = -4 } end
-- ciska głaz: 0 trzyma nad głową, 1 wyrzut
function POZA.ciska(f) return f == 0 and { t = -10, h = { 0, -10, 0 }, ta = 150, td = 6, rl = { 150, 10 }, rp = { 150, 10 }, brw = 18, uch = 30, tf = function(c) glaz(c:at(0, 0, 0, 0, 1, 180), 0, 0, -1, .92) end } or { t = 18, h = { 0, 4, 0 }, ta = 76, td = -8, us = 1.2, rl = { 60, 10 }, rp = { 60, 10 }, brw = 18, uch = 6 } end
-- przechyla: 0 skok z rękami w górze, 1-2 stoi w rozkroku na brzegu i napiera
function POZA.napiera(f) if f == 0 then return { z = 0, kuc = 40, roz = 14, rl = { 160, 20 }, rp = { 160, 20 }, h = { 0, -10, 0 }, ta = 130, td = 16, us = 1.4, uch = 44 } end local e = f - 1.5 return { b = e * 12, roz = 16, rl = { 20, 80 + e * 20 }, rp = { 20, 80 - e * 20 }, h = { 0, 0, e * 8 }, ta = 40, td = 14, tb = e * 30, us = .6, brw = -14, pat = e, uch = 26 } end
-- zegarek: sprawdza godzinę i gwiżdże
function POZA.zegarek(f) local e = f % 2 return { zeg = true, h = { -14, 12, 0 }, rl = { 86, -16 }, rp = { 20, 30 }, ta = 100, td = -4 + e * 4, tb = -10, oc = 3, brw = 20, uch = 10 + e * 8, z = e * .3, fl = function(c) kr(c, 0, -.4, -2.4, 4.4, 1.6, ZL) kr(c, 0, -.4, -2.8, 3.4, .5, PAP) c:m(0, -.6, -3.1, .5, 1.6, .4, INK) c:m(.5, -.4, -3.1, 1.2, .5, .4, CZ) end } end
function POZA.przew(f) local e = sin(f * pi / 2) return { t0 = -84, z0 = .62, b0 = e * 5, n = { e * 1.6, -e * 1.6 }, rl = { 90 + e * 30, 50 }, rp = { 90 - e * 30, 50 }, h = { e * 12, 12, 0 }, ta = 90, td = 16, tb = e * 24, us = 1, oc = 2, brw = -18, uch = 44, cb = 20, cz = .1 } end
function POZA.oglusz(f) local e = sin(f * pi / 2) return { b = e * 7, rl = { 6, 10 }, rp = { 6, 10 }, h = { e * 14, 8, e * 10 }, ta = 10, td = 2, tb = e * 20, us = .6, oc = 2, brw = -18, cb = e * 14, cz = .06, uch = 4 } end
-- trąbi jak parowóz
function POZA.ryczy(f) local e = f % 2 return { t = -10, z = .4, rl = { 60, 60 + e * 20 }, rp = { 60, 60 + e * 20 }, h = { 0, -16, 0 }, ta = 150 + e * 8, td = 4, us = 1.8, oc = 1, brw = 18, uch = 48 - e * 20 } end
-- zjeżdża na siedzeniu
function POZA.zjezdza(f) local e = f % 2 return { t = -20, z = -3.6, kuc = 78, roz = 18, rl = { 150 + e * 16, 40 }, rp = { 134 - e * 16, 40 }, h = { e * 8, 10, 0 }, ta = 110, td = 16, us = 1.4, brw = -22, uch = 46, cz = .3 + e * .1, cb = 10 } end
-- pompuje na za małej drezynie (wejście); f 0..3
local function wozek(o, k)
	for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 4.6, b * 4.6, 0, 1.2, 3.4, 3.4, INK) o:m(a * 5.1, b * 4.6, 1, .5, 1.4, 1.4, STJ) end end
	o:m(0, 0, 2.8, 10, 13, 1.6, DWJ) for i = -2, 2 do o:m(0, i * 2.6, 4.2, 10.2, .4, .3, DWC) end o:m(0, -4.6, 4.2, 1.6, 1.6, 6, CZ)
	local c = o:at(0, -.46, 1, 0, 1, k) c:m(0, 0, -.4, 1, 10, 1, ZL) c:m(0, -4.8, -.5, 6, 1, 1.2, ZLC) c:m(0, 4.8, -.5, 6, 1, 1.2, ZLC)
end
W.wozek = wozek
function W.pompuje(rot, f)
	local o = R.model(rot, W.K) local e = sin(f * pi / 2) wozek(o, e * 14)
	slon(o:at(0, .3, .44), { t = 14 + e * 10, kuc = 20 + e * 10, z = -1 - e * .8, rl = { 74 - e * 20, -10 }, rp = { 74 - e * 20, -10 }, h = { 0, -6, 0 }, ta = 60, td = 10, oc = 3, brw = 14, uch = 16 + e * 14 })
	return R.duszek(o, { prog = .5, hatch = true })
end
function W.tus(rot, an, f) local o = R.model(rot, W.K) slon(o, POZA[an](f)) return R.duszek(o, { prog = .5, hatch = true }) end
-- koniec trasy: leży na grzbiecie, na brzuchu skrzynia i tabliczka LAST STOP; f 0..1
function W.koniec(rot, f)
	local o = R.model(rot, W.K) slon(o, POZA.przew(f == 0 and 0 or 1)) local b = o:at(0, .1, 1.24, 12) b:m(0, 0, 0, 7, 6, 5, DWJ) for _, z in { 0, 4.2 } do b:m(0, 0, z, 7.3, 6.3, .9, DW) end b:m(0, 0, 5, 1, 1, 7, PAP) b:m(0, 0, 7, 1.1, 1.1, 1.6, CZ)
	b:m(0, -.6, 10.6, 9, 1, 4.4, CZ) b:m(0, -1, 11, 8, .6, 3.6, PAP) for i = 0, 3 do b:m(-2.7 + i * 1.8, -1.4, 13, 1, .3, 1.1, INK) b:m(-2.7 + i * 1.8, -1.4, 11.4, 1, .3, 1.1, CZ) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- rzeczy na pochyłości ----------
-- rodzaj 1, 2 = głaz, 3 = skrzynia, 4 = kufer; f 0..7 obrót przy toczeniu, k = kierunek w ósemkach
function W.bryla(r, f, k)
	local o = R.model(r < 3 and k * 45 or 20 + r * 15, 1.9)
	if r < 3 then local s = r == 1 and 1.5 or 1.3 glaz(o:at(0, 0, .52 * s, 0, 1, f * 45), 0, 0, -3.8 * s, s)
	elseif r == 3 then o:m(0, 0, 0, 12, 12, 11, DWJ) for _, z in { 0, 9.6 } do o:m(0, 0, z, 12.6, 12.6, 1.6, DW) end for q = -1, 1, 2 do o:m(q * 5, 0, 1, 1.6, 12.6, 9, DW) end o:at(0, -.61, .56, 0, 1, 0, 45):m(0, 0, -7, 1.4, .5, 14, DW) o:m(0, -6.3, 4, 5, .5, 3.4, PAP) o:m(0, -6.6, 4.8, 3, .4, 1.6, CZ)
	else o:m(0, 0, 0, 14, 8, 8, PAL.pindygo) o:m(0, 0, 3.4, 14.4, 8.4, 1, ZL) for q = -1, 1, 2 do o:m(q * 4.4, 0, 0, 1.4, 8.6, 8.4, PAL.skora) end o:m(0, -4.4, 4.6, 2.4, .6, 2, ZL) o:m(0, 0, 8.4, 5, 1.4, 1.4, PAL.skora) end
	return R.duszek(o, { prog = .6 })
end
-- obrzeże obrotnicy: kawałek belki; f 0 zwykły, 1 z czerwoną lampą
function W.obrzeze(rot, f) local o = R.model(rot, 1.9) o:m(0, 0, 0, 22, 4, 5, PAL.p3kopc) o:m(0, 0, 4.6, 22, 3, 1.6, STJ) for i = -1, 1 do o:m(i * 7, -2.2, 1.4, 1.6, .6, 1.6, ZLC) end if f > 0 then o:m(0, 0, 6, 4, 4, 1, ZLC) kr(o, 0, 0, 7, 3.4, 3, f == 1 and CZ or PAL.p3kakj) end return R.duszek(o, { prog = .6 }) end
-- ekspres: f 0 lokomotywa, 1 wagonik z węglem, 2 wagonik ze złotem; k = dym
function W.ekspres(rot, f, k)
	local o = R.model(rot, 2.1)
	for a = -1, 1, 2 do for i = -1, 1 do o:m(a * 4, i * 4.6, 0, 1, 3.6, 3.6, INK) o:m(a * 4.4, i * 4.6, 1.1, .6, 1.4, 1.4, ZL) end end
	if f == 0 then
		o:m(0, 0, 2.6, 7.6, 16, 1.6, CZ) kr(o, 0, -2.4, 4, 6.6, 6.6, PAL.p3kopc) o:m(0, -2.4, 5, 7, 11, 4.4, PAL.p3kopc) for i = 0, 2 do o:m(0, -6 + i * 3.6, 4.2, 7.4, .9, 6.6, ZL) end
		o:m(0, -8.2, 5, 5.4, .8, 5, ZLC) o:m(0, -8.8, 6.2, 2.6, .6, 2.6, PAL.blyskj) o:m(0, -9, 2, 7, 1.6, 2.4, CZ) o:m(0, -10, 1.2, 5, 1.4, 1.8, CZ)
		kr(o, 0, -5.6, 10, 2.8, 4, PAL.p3kopc) kr(o, 0, -5.6, 13.6, 4.4, 1.8, CZ) o:m(0, 5.6, 4, 8, 6, 8, CZ) for q = -1, 1, 2 do o:m(q * 4.1, 5.6, 8, .4, 3, 2.8, PAL.blyskj) end o:m(0, 5.6, 12, 9.4, 7.4, 1.2, PAL.p3kopc)
		for i = 0, 2 do kr(o, sin(k + i) * .8, -4.4 + i * 2.4 + k % 2, 16 + i * 2.4, 3 + i * 1.3, 2.6, i % 2 == 0 and PAP or STJ) end
	else o:m(0, 0, 2.4, 7, 12, 1.4, DWC) o:m(0, 0, 3.6, 8.4, 13, 5, f == 1 and DR or ST) o:m(0, 0, 8, 8.8, 13.4, 1, PAL.p3kopj) for i = 0, 4 do o:m(sin(i * 2) * 2, -4.6 + i * 2.2, 8.6, 3.6, 3.4, 2 + i % 2, f == 1 and PAL.p3kopc or i % 2 == 0 and ZL or ZLC) end end
	return R.duszek(o, { prog = .55 })
end
-- znak stacji z numerem 1..6
local CYF = { { { 0, 0, 1, 5 } }, { { 0, 4, 3, 1 }, { 1, 2, 1, 3 }, { 0, 2, 3, 1 }, { -1, 0, 1, 3 }, { 0, 0, 3, 1 } }, { { 0, 4, 3, 1 }, { 1, 0, 1, 5 }, { 0, 2, 3, 1 }, { 0, 0, 3, 1 } }, { { -1, 2, 1, 3 }, { 0, 2, 3, 1 }, { 1, 0, 1, 5 } }, { { 0, 4, 3, 1 }, { -1, 2, 1, 3 }, { 0, 2, 3, 1 }, { 1, 0, 1, 3 }, { 0, 0, 3, 1 } }, { { 0, 4, 3, 1 }, { -1, 0, 1, 5 }, { 0, 2, 3, 1 }, { 1, 0, 1, 3 }, { 0, 0, 3, 1 } } }
function W.stacja(n) local o = R.model(45, 2) o:m(0, 0, 0, 4, 4, 1, PAL.p3kopc) o:m(0, 0, 1, 1.2, 1.2, 9, PAP) o:m(0, 0, 3, 1.3, 1.3, 2, CZ) kr(o, 0, 0, 9, 0, 0, CZ) o:m(0, 0, 9, 9, 1.4, 9.4, CZ) o:m(0, -.6, 9.6, 8, 1, 8.2, PAP) for _, q in CYF[n] do o:m(q[1] * 1.3, -1.3, 10.4 + q[2] * 1.3, q[3] * 1.3, .5, q[4] * 1.3, INK) end return R.duszek(o, { prog = .55 }) end

-- ---------- pociski i znaczniki ----------
local PO = W.POC
function PO.p3zwir(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .12, 0, 1, f * 45) b:m(0, 0, -1.2, 3, 2.4, 2.4, PAL.p3skalaj) b:m(1.4, 1, -.8, 1.8, 1.8, 1.6, PAL.p3skala) b:m(-1.4, -.6, -.6, 1.4, 1.6, 1.4, PAL.p3krem) return R.duszek(o, { prog = .7 }) end
function PO.p3glz(f) return W.bryla(1, f % 8, 1) end
function PO.p3znak() local o = R.model(0, 1) o:m(0, 0, 0, 1, 1, .4, PAL.p3scc) return R.duszek(o, { cien = false }) end
function PO.p3lapT(f) local o = R.model(30 + f % 2 * 10, 1.8) kr(o, 0, 0, 0, 5, 1, ZL) return R.duszek(o) end

-- ---------- HANDCAR GOPHERS: dwa susły na drezynie, jeden pompuje w dół, drugi w górę ----------
local function susel(o, y, r, z, f, k)
	local s = o:at(0, y, .4 + z, r) kr(s, 0, 0, 0, 3.6, 3.4, PAL.p3sur) s:m(0, -1.8, .4, 2, .8, 2.4, PAL.p3surj) s:m(0, 0, 3.2, 3.6, 3.4, 3.2, PAL.p3sur) s:m(0, -1.9, 3.4, 2, 1, 1.4, PAL.p3surj) s:m(0, -2.5, 4.2, .8, .4, .7, INK) s:m(0, -2.5, 3, 1, .3, .8, PAP)
	for q = -1, 1, 2 do s:m(q * 1, -1.9, 4.8, .8, .4, f and .4 or .9, INK) s:m(q * 1.7, .4, 6.2, 1, .8, 1, PAL.p3surc) s:at(q * .18, -.06, .28, 0, 1, -(f and 20 or 76 + z * 60), 0):m(0, 0, -3, 1.1, 1.1, 3.2, PAL.p3surc) end
	s:m(0, .1, 6.2, 4, 3.8, 1.1, k) s:m(0, -2.2, 6.2, 2.6, 1.4, .5, k) s:m(0, .1, 7.2, 3, 2.8, .7, k)
end
-- f 0-3 jedzie i pompuje, 4-5 kłócą się
function W.drezyna(rot, f)
	local o = R.model(rot, 1.9) local e = f < 4 and sin(f * pi / 2) or 0
	for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 3, b * 3.6, 0, .9, 2.8, 2.8, INK) o:m(a * 3.4, b * 3.6, .8, .5, 1.2, 1.2, STJ) end end
	o:m(0, 0, 2.2, 6.6, 11.6, 1.3, DWJ) for i = -2, 2 do o:m(0, i * 2.3, 3.3, 6.8, .4, .3, DWC) end o:m(0, 0, 3.4, 1, 1, 4, CZ) local c = o:at(0, 0, .74, 0, 1, e * 20) c:m(0, 0, 0, .8, 6.4, .8, ZL) for q = -1, 1, 2 do c:m(0, q * 3.2, 0, 3.6, .8, .8, ZLC) end
	o:m(0, -6.2, 2.4, 3, 1, 2, ZL) o:m(0, -6.8, 2.8, 1.4, .4, 1.2, PAL.blyskj) -- latarka z przodu
	if f < 4 then susel(o, -.42, 180, e * .1, false, DR) susel(o, .42, 0, -e * .1, false, CZ) else local u = f % 2 susel(o, -.34, 180, u * .12, true, DR) susel(o, .34, 0, (1 - u) * .12, true, CZ) for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 2, sin(a) * 2, 13 + i, .9, .9, .9, CZ) end end
	return R.duszek(o, { prog = .55 })
end
-- zgubiony rozkład jazdy
function W.rozklad(f) local o = R.model(30, 1.9) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] kr(o, 0, 0, 0, 10, .6, PAL.p3skalac) local b = o:at(0, 0, .1 + z * .05, 0, 1, -24, 6) b:m(0, 0, 0, 8, 1.4, 9, PAL.p3kopc) b:m(0, -.6, .4, 7.2, .6, 8.2, PAP) b:m(0, -1, 6.8, 6, .4, 1.2, CZ) for i = 0, 3 do b:m(-1.6, -1, 5.4 - i * 1.4, 2.4, .3, .6, INK) b:m(1.8, -1, 5.4 - i * 1.4, 1.6, .3, .6, i == 1 and CZ or PAL.p3kak) end return R.duszek(o, { prog = .6 }) end
return W
