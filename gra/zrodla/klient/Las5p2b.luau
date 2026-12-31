--!native
--!optimize 2
-- Boss drugiego poziomu serca lasu: FOXY LOXLEY, srebrny lis złodziej z łukiem i workiem. Jeździ po sznurku za własną strzałą, kradnie kotkowi umiejętność z paska, rozrzuca łup z niespodzianką i chowa się w liściach, z których wystaje mu ogon. Nowy potwór: RASCOON.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Um, Rz = require(script.Parent.Umiejetnosci), require(script.Parent.Rzeczy)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local FU, FC, ZI, ZC, KO, ZL, CR = PAL.l5psier, PAL.l5psierc, PAL.l5pziel, PAL.l5pzielc, PAL.l5kora, PAL.zloto, PAL.l5lis -- futro, kubrak, buty, złoto, piórko
local LISC = { PAL.l5lis, PAL.l5zlo, PAL.l5lisj, PAL.fiolet }
local WO = PAL.l5ppergc -- worek
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- puszysty ogon: zaczyna się w (0,0,0) i idzie do tyłu; a = uniesienie, m = machnięcie na bok
local function ogon(b, a, m)
	local o = b for i, q in { { 2.4, 2.6, FC }, { 3.6, 2.6, FU }, { 4.4, 2.8, FU }, { 3.8, 2.4, PAP }, { 2.2, 1.6, PAP } } do o = o:at(0, i == 1 and 0 or .2, 0, m * .5, 1, i == 1 and a or 9) o:m(0, q[2] * .5, -q[1] * .5, q[1], q[2] + .6, q[1], q[3]) o:m(0, q[2] * .5, -q[1] * .35, q[1] * 1.14, q[2], q[1] * .7, q[3]) end
end
local function worek(b, pe) local s = pe and 1.15 or 1 kr(b, 0, 0, -5 * s, 6 * s, 4.4 * s, WO) kr(b, 0, 0, -.8 * s, 4 * s, 1, WO) kr(b, 0, 0, 0, 1.8, .9, ZL) b:m(0, 0, .8, 2.8, 2.8, .7, WO) b:m(0, -3 * s, -3.4 * s, 2, .4, 2, ZL) end
local function luk(d, na) -- łuk w dłoni: łęczysko i cięciwa; na = napięty
	d:m(0, 0, -.5, .8, .9, 2, KO) for q = -1, 1, 2 do local a = d:at(0, 0, .04, 0, 1, 0, 0) a:m(q * 2.2, na and .7 or .3, 0, 3.2, .8, .9, CR) a:m(q * 4.4, na and 1.9 or 1, 0, 1.8, .8, .8, CR) a:m(q * 5.3, na and 2.6 or 1.5, 0, .7, .8, .8, ZL) a:m(q * 2.6, na and 3.6 or 1.7, .2, 5.4, .25, .3, PAP) end
	if na then d:m(0, .6, .1, .4, 8, .4, KO) d:m(0, -3.6, 0, .8, 1, .7, PAL.stalj) d:m(0, 4.4, 0, 1, 1.2, .8, PAP) end
end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local P = { z = 0, pr = 6, tu = 0, no = 0, gt = -8, gb = 0, oc = 0, us = 0, r = { 24, 26, 70 }, l = { 40, 22, 60 }, nr = { 12, 9, 20 }, nl = { -10, 9, 22 }, og = 30 + s4 * 6, om = s4 * 16, luk = true, wor = true }
	if an == "idzie" then P.pr = 26 P.nr, P.nl = { s4 * 52, 3, 14 + max(0, -s4) * 60 }, { -s4 * 52, 3, 14 + max(0, s4) * 60 } P.z = abs(s4) * .8 P.r, P.l = { 30 - s4 * 40, 14, 60 }, { 40 + s4 * 30, 14, 40 } P.gt = -24 P.og = 12 P.om = -s4 * 20
	elseif an == "celuje" then P.tu = 40 P.nap = f == 0 P.l = { 92, 34, 0 } P.r = f == 0 and { 84, 30, 70 } or { 40, 80, 20 } P.nr, P.nl = { -26, 8, 10 }, { 30, 8, 16 } P.oc = 1 P.og = 40 P.z = -.5 P.glo = -40
	elseif an == "sunie" then P.pr = -52 P.z = 5.5 P.nr, P.nl = { 60, 4, 0 }, { 24, 6, 60 } P.r, P.l = { 170, 10, 0 }, { 170, 4, 20 } P.oc = 1 P.us = .8 P.og = -10 P.gt = 40
	elseif an == "krad" then P.luk = false P.wor = false P.ot = true if f == 0 then P.pr = 34 P.z = -2 P.nr, P.nl = { 70, 14, 110 }, { 40, 14, 100 } P.r, P.l = { 60, 40, 30 }, { 60, 40, 30 } P.oc = 1 P.og = 50 P.om = 20 P.gt = -34 else P.pr = 50 P.z = 1 P.nr, P.nl = { -50, 6, 10 }, { 40, 6, 30 } P.r, P.l = { 120, -4, 0 }, { 120, -4, 0 } P.us = 1 P.gt = -46 P.og = -4 end
	elseif an == "ma" then P.r = { 150 + s4 * 6, 16, 10 } P.l = { 30, 50, 100 } P.oc = 4 P.us = 1 P.luk = false P.pr = -6 P.z = abs(s4) * 1.2 P.om = s4 * 30 P.og = 50 P.nr, P.nl = { s4 * 26, 9, 30 }, { -s4 * 26, 9, 30 }
	elseif an == "rzuca" then P.luk = false P.r = f == 0 and { 190, 20, 30 } or { 84, 0, 0 } P.l = { 60, 50, 20 } P.pr = f == 0 and -14 or 22 P.us = 1 P.oc = 1
	elseif an == "sypie" then P.luk = false P.wor = false P.tr = true P.tu = f * 90 P.r, P.l = { 92, 6, 0 }, { 92, 6, 0 } P.pr = -12 P.us = .8 P.oc = 4 P.nr, P.nl = { 24, 16, 30 }, { -10, 16, 20 }
	elseif an == "salto" then P.nr, P.nl = { 110, 8, 120 }, { 110, 8, 120 } P.r, P.l = { 70, 20, 60 }, { 70, 20, 60 } P.oc = 4 P.wor = false P.og = 70
	elseif an == "wiruje" then P.tu = f * 45 P.nr = { 100, 10, 90 } P.nl = { 0, 0, 0 } P.l = { 92, 0, 0 } P.nap = f % 2 == 0 P.r = { 84, 10, 60 } P.pr = 0 P.oc = 1 P.us = .6 P.og = 60 P.wor = false P.z = .6
	elseif an == "klania" then P.pr = f == 0 and 14 or 48 P.r = { f == 0 and 150 or 40, 40, 30 } P.l = { 20, 70, 10 } P.bezk = true P.kap = true P.oc = 4 P.nr, P.nl = { 24, 6, 0 }, { -24, 6, 0 } P.luk = false P.og = 60 P.gt = -30
	elseif an == "ryczy" then P.r = { 60, 40, 90 } P.l = { 60, 40, 90 } P.us = 1.2 P.oc = 4 P.pr = -14 + s4 * 5 P.gt = -20 P.om = s4 * 40 P.og = 60 P.z = abs(s4) * .5 P.luk = false
	elseif an == "potk" then P.nag = true P.r, P.l = { 110 + s4 * 10, 40, 10 }, { 110 - s4 * 10, 40, 10 } P.nr, P.nl = { s4 * 34, 12, 30 }, { -s4 * 34, 12, 30 } P.no = s4 * 10 P.luk = false P.wor = false P.og = 70
	elseif an == "oglusz" then P.z = -5 P.nr, P.nl = { 84, 20, 0 }, { 88, 16, 10 } P.r, P.l = { 0, 26, 0 }, { 0, 26, 0 } P.pr = -10 P.oc = 2 P.us = .8 P.gb = f == 0 and 16 or -16 P.no = f == 0 and 4 or -4 P.luk = false P.og = 6 P.om = f * 20 P.krz = true
	elseif an == "wisi" then P.nr = { 0, 2, 0 } P.nl = { 70, 20, 90 } P.r, P.l = { 176, 14 + s4 * 6, 0 }, { 176, 14 - s4 * 6, 0 } P.oc = f % 2 == 0 and 3 or 2 P.us = .8 P.bezk = true P.luk = false P.wor = false P.pr = 0 P.og = 70 P.gt = 10 end
	return P
end
local function lisW(o, P)
	local b = o:at(0, 0, P.z * .1, P.tu, 1, P.pr, P.no)
	for q = -1, 1, 2 do local a = q > 0 and P.nr or P.nl local d = reka(b, q, .14, 0, .68, a[1], a[2], -a[3], 2.9, 2.9, 1.9, ZC, KO) d:m(0, 0, -.6, 2.4, 2.4, .9, PAL.l5koraj) d:m(0, -.6, -4.4, 2.2, 3.4, 1.6, KO) end
	-- kubrak z pasem, ząbkowany dół, peleryna
	kr(b, 0, 0, 5.4, 5.6, 1.6, ZC, 4.4) for i = 0, 5 do local a = i * 1.05 b:m(cos(a) * 2.4, sin(a) * 2, 4.6, 1.6, 1.4, 1.4, i % 2 == 0 and ZI or ZC) end kr(b, 0, 0, 6.8, 4.8, 1, KO, 4) b:m(0, -2.2, 6.7, 1.4, .5, 1.3, ZL) kr(b, 0, 0, 7.8, 5.2, 3.6, ZI, 4.2) b:m(0, -2.1, 8.8, 1.8, .5, 2.6, FU) b:m(0, -2.3, 10.4, 2.8, .5, .7, ZC)
	b:m(0, 2.3, 5.6, 5, .7, 5.6, ZC) kr(b, 0, 0, 11, 5.4, 1, ZC, 4.8)
	-- kołczan na plecach
	local ko = b:at(.1, .3, .8, 0, 1, 0, 24) ko:m(0, 0, 0, 1.8, 1.6, 4.4, CR) ko:m(0, 0, 4, 2, 1.8, .5, ZL) for i = -1, 1 do ko:m(i * .6, 0, 4.4, .4, .4, 1.6, KO) ko:m(i * .6, 0, 5.6, .8, .8, .9, PAP) end
	ogon(b:at(0, .2, .6), P.og, P.om)
	-- ręce
	local rr, ll
	for q = -1, 1, 2 do local a = q > 0 and P.r or P.l local d = reka(b, q, .3, 0, 1.06, a[1], a[2], a[3], 2.6, 2.6, 1.6, ZI, ZI) d:m(0, 0, -1.4, 2, 2, 1.3, KO) kr(d, 0, 0, -4, 2, 1.7, FU) if q > 0 then rr = d else ll = d end end
	if P.luk then luk(ll:at(0, 0, -.32, 0, 1, 90), P.nap) end
	if P.wor then worek(b:at(-.34, .3, .92, 0, 1, 0, -14)) end
	if P.tr then worek(b:at(0, -.9, .9, 0, 1, -90), true) end -- trzyma worek otworem do przodu i sypie
	if P.ot then local w = b:at(0, -.64, .98, 0, 1, 60) kr(w, 0, 0, -1, 5.6, 4, WO) kr(w, 0, 0, 2.8, 6.4, .9, ZL) kr(w, 0, 0, 3.5, 5, .3, INK) end
	-- głowa: wąski pysk, maska złodzieja, wielkie uszy
	local h = b:at(0, -.05, 1.2, (P.glo or 0), 1, P.gt, P.gb)
	kr(h, 0, 0, 0, 5.4, 4.6, FU, 4.8) for q = -1, 1, 2 do h:m(q * 2.7, -.6, .2, 1.2, 2.4, 2.2, PAP) end
	h:m(0, -3.2, .5, 2.6, 2.6, 1.7, FU) h:m(0, -3.2, 0, 2.2, 2.4, .9, PAP) h:m(0, -4.7, 1.1, 1.2, 1, 1, INK) if P.us > 0 then h:m(0, -3.4, -.4 - P.us * .7, 1.8, 2, .4 + P.us * .7, INK) h:m(0, -3.4, -.6 - P.us * .7, 1.9, 2.2, .5, PAP) end
	h:m(0, -.3, 1.9, 5.7, 4.9, 1.6, INK) -- maska
	for q = -1, 1, 2 do
		if P.oc == 2 then for i = -1, 1, 2 do h:at(q * .14, -.28, .27, 0, 1, 0, i * 45):m(0, 0, -.8, .5, .4, 1.6, PAP) end elseif P.oc == 4 then for i = -1, 1, 2 do h:at(q * .14 + i * .04, -.28, .27, 0, 1, 0, i * 40):m(0, 0, -.5, .5, .4, 1, PAP) end else h:m(q * 1.4, -2.7, 2.2, P.oc == 3 and 1.5 or 1.2, .5, P.oc == 1 and .7 or P.oc == 3 and 1.5 or 1.1, PAP) h:m(q * 1.3, -2.95, 2.3, .5, .3, P.oc == 1 and .5 or .7, INK) end
		local u = h:at(q * .19, .04, .44, 0, 1, 0, q * 14) u:m(0, 0, 0, 2.2, 1.2, 1.6, FU) u:m(0, 0, 1.5, 1.6, 1, 1.4, FC) u:m(0, 0, 2.8, .9, .9, 1, INK) u:m(0, -.6, .2, 1.2, .3, 1.4, PAL.unikj)
	end
	-- kapelusz z piórkiem
	local function kap(k) kr(k, 0, 0, 0, 6.6, .8, ZC, 6) k:m(0, -3.6, .1, 2.2, 1.8, .6, ZC) kr(k, 0, .2, .7, 4.4, 1.6, ZI, 4) k:m(0, .8, 2.2, 2.6, 2.4, 1, ZI) local p = k:at(.24, .1, .1, 0, 1, -34, 24) p:m(0, 0, 0, .9, .5, 4.6, CR) p:m(0, 0, 3.4, .6, .4, 2, PAL.l5lisj) end
	if P.nag then local w = b:at(0, 0, 1.96, 0, 1, 180) worek(b:at(0, -.04, 1.72)) else if not P.bezk then kap(h:at(0, .02, .46)) end end
	if P.kap then kap(rr:at(0, -.1, -.5, 0, 1, 70)) end
	return b
end
function Bo.lis(rot, an, f)
	local o = R.model(rot, 2.1)
	local P = poza(an, f)
	if an == "salto" then lisW(o:at(0, 0, 1, 0, 1, f * 90):at(0, 0, -1), P)
	elseif an == "wisi" then
		-- wisi na sznurze głową w dół, buja się
		local s = ({ 0, 12, 0, -12 })[f % 4 + 1] local b = o:at(0, 0, 9, 0, 1, 0, s) b:m(0, 0, -6, .5, .5, 6, PAL.krem) b:m(0, 0, -34, .5, .5, 30, PAL.krem) b:m(0, 0, -36.4, 2.6, 2.6, 1, PAL.krem) lisW(b:at(0, 0, -3.6, 0, 1, 180), P)
	else lisW(o, P) if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 o:m(cos(a) * 6, sin(a) * 6, 16 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.blyskj or PAP) end end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- kupa liści; og = wystaje z niej ogon, sz = szeleści
function Bo.kupa(f, og)
	local o = R.model(45, 2.1) local s = f % 2 * .4
	kr(o, 0, 0, 0, 13, 2, LISC[1], 11) kr(o, .4, .3, 1.8, 10.4, 1.9, LISC[3], 9.4) kr(o, -.3, 0, 3.5, 7.4 + s, 1.8, LISC[1], 6.8) kr(o, .2, .2, 5.1, 4.2, 1.2 + s, LISC[3])
	for i = 0, 25 do local a = i * 2.4 local r = 1.2 + i * .2 o:at(cos(a) * r * .1, sin(a) * r * .1, (6.6 - r * 1.02) * .1 + .06, i * 50, 1, i % 3 * 14 + 8, i % 2 * 36 - 18):m(0, 0, 0, 2.5, 1.7, .5, LISC[({ 2, 4, 1, 2, 3 })[i % 5 + 1]]) end
	if og then local m = ({ -24, 0, 24, 0 })[f % 4 + 1] ogon(o:at(.2, -.1, .5, 200), 78, m) end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- RASCOON: szop z lassem i pałką. f 0-3 stoi, 4-7 biegnie, 8 kręci lassem, 9 rzuca, 10 zamach pałką, 11 cios
function Bo.szop(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1] if f > 7 then s4 = 0 end
	local bieg = f > 3 and f < 8 local SZ, SC = PAL.kanalj, PAL.latarnia
	local b = o:at(0, 0, bieg and abs(s4) * .1 or 0, f == 10 and 40 or f == 11 and -40 or 0, 1, bieg and 18 or f == 9 and 16 or f == 8 and -8 or 4)
	for q = -1, 1, 2 do local n = bieg and s4 * q * 2 or 0 b:m(q * 1.7, n - .3, max(0, n) * .5, 2.2, 3, 1.6, INK) b:m(q * 1.7, n * .6, 1.4 + max(0, n) * .4, 1.9, 1.9, 1.6, SC) end
	kr(b, 0, 0, 2.6, 6, 4, SZ, 5) b:m(0, -2.5, 3, 3.4, .5, 3, PAL.krem) kr(b, 0, 0, 6.4, 5.2, 1.1, PAL.fiolet, 4.8) b:m(1.4, -2.7, 5.2, 1.6, .6, 1.8, PAL.fiolet)
	local t = b:at(0, .24, .34, s4 * 12, 1, 34) for i = 0, 4 do t:m(0, 1 + i * 1.7, i * .3, 2.6 + (i == 2 and .5 or 0), 1.9, 2.4, i % 2 == 0 and SZ or SC) end
	local h = b:at(0, -.08, .74, 0, 1, -8) kr(h, 0, 0, 0, 6.4, 4.2, SZ, 5.4) h:m(0, -2.7, .2, 2.4, 1.2, 1.6, PAP) h:m(0, -3.4, 1.2, 1, .7, .8, INK) h:m(0, -.4, 1.8, 6.7, 5.6, 1.5, INK) h:m(0, -2.8, 3.4, 3.4, .5, .7, PAP) for q = -1, 1, 2 do h:m(q * 1.5, -3.2, 2, 1.1, .5, 1.1, PAP) h:m(q * 1.4, -3.4, 2.1, .5, .3, .7, INK) h:m(q * 2.3, 0, 4, 1.8, 1.2, 1.5, SC) h:m(q * 2.3, -.5, 4.2, 1, .4, .9, PAL.unikj) end
	for q = -1, 1, 2 do
		local v = q > 0 and { 30, 30, 60 } or { 40, 26, 50 } if bieg then v = { 30 + s4 * q * 40, 20, 40 } elseif f == 8 and q > 0 then v = { 176, 20, 0 } elseif f == 9 and q > 0 then v = { 92, 0, 0 } elseif f == 10 and q < 0 then v = { 120, 60, 20 } elseif f == 11 and q < 0 then v = { 80, -30, 0 } end
		local d = reka(b, q, .28, 0, .6, v[1], v[2], v[3], 2, 1.9, 1.5, SZ, SC)
		if q < 0 then local p = d:at(0, 0, -.2, 0, 1, f > 9 and 0 or 70) p:m(0, 0, -5, 1.2, 1.2, 4, PAL.wieko) p:m(0, 0, -7.6, 2, 2, 3, PAL.wieko) for i = 0, 2 do p:m(cos(i * 2.1) * 1.1, sin(i * 2.1) * 1.1, -6.8, .7, .7, .7, PAL.stalj) end
		elseif f == 8 then for i = 0, 7 do local a = i * pi / 4 d:m(cos(a) * 3.6, sin(a) * 3.6, -3, 1.6, 1.6, .5, PAL.krem) end elseif f ~= 9 then kr(d, 0, 0, -3.4, 2.6, .6, PAL.krem) end
	end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
-- strzała: f = kierunek 0-15; f + 16 = wbita, drży
function Bo.POC.l5pstrz(f) local o = R.model(f % 16 * 22.5, 2.1) local b = o:at(0, 0, f > 15 and .1 or .3, 0, 1, f > 15 and 16 or 0) b:m(0, 0, 0, .7, 9, .7, KO) b:m(0, -5, -.2, 1.5, 1.6, 1.1, PAL.stalj) b:m(0, -6, 0, .8, 1, .7, PAL.stalj) b:m(0, 4, -.5, .6, 2.4, 1.8, PAP) b:m(0, 4, .1, 2, 2.4, .5, CR) return R.duszek(o, { prog = .4 }) end
function Bo.POC.l5pszn(f) local o = R.model(45, 1.8) kr(o, 0, 0, 0, 1.3, .8, PAL.krem) return R.duszek(o, { prog = 0 }) end
-- łup: 0, 1 sakiewka, 2, 3 klejnot
function Bo.POC.l5pskar(f) local o = R.model(45, 2) if f < 2 then kr(o, 0, 0, 0, 4.6, 3, WO) kr(o, 0, 0, 2.9, 2.6, .8, ZL) o:m(0, -2.3, .8, 1.6, .5, 1.5, ZL) for i = 0, 2 do o:m(cos(i * 2.1) * 3, sin(i * 2.1) * 3, 0, 1.4, 1.4, .5, ZL) end else kr(o, 0, 0, 0, 2.6, 1.2, PAL.oslonaj) kr(o, 0, 0, 1.1, 4.4, 1.4, PAL.oslonaj) kr(o, 0, 0, 2.4, 3, .7, PAP) end if f % 2 == 1 then o:m(2.4, -1, 4, .8, .8, .8, PAL.blyskj) o:m(-2, 1, 5, .8, .8, .8, PAP) end return R.duszek(o, { prog = .4 }) end
-- pułapka udająca sakiewkę: zęby, czerwone oczka i syczący lont
function Bo.POC.l5ppul(f) local o = R.model(45, 2) local s = f % 2 * .5 kr(o, 0, 0, 0, 4.8, 2 + s, PAL.fioletc) kr(o, 0, 0, 2.2 + s, 5, 1.2, PAL.fioletc) kr(o, 0, 0, 3.3 + s, 2.6, .8, INK) for i = -2, 2 do o:m(i * .8, -2.4, 1.6 + s, .5, .5, .9, PAP) end for q = -1, 1, 2 do o:m(q * 1, -2.5, 2.7 + s, .8, .4, .6, PAL.czerj) end o:m(.4, 0, 4 + s, .5, .5, 1.4, PAL.krem) o:m(.4 + s, 0, 5.4 + s, 1.3 - s, 1.3 - s, 1.2, PAL.blyskj) return R.duszek(o, { prog = .4 }) end
-- skradziona moc: karta z gwiazdą
function Bo.POC.l5pkar(f) local o = R.model(f * 45, 2) o:m(0, 0, 0, 4, .8, 5, PAL.fiolet) o:m(0, -.3, .4, 3.2, .6, 4.2, PAL.fioletj) o:m(0, -.6, 1.4, 2.4, .4, .9, PAL.blyskj) o:m(0, -.6, .8, .9, .4, 2.4, PAL.blyskj) return R.duszek(o, { prog = .4 }) end
function Bo.POC.l5pwis(f) return Bo.lis(45, "wisi", f) end
-- ---------- liczby ----------
Bo.T = {
	l5pfoxy = { n = "FOXY LOXLEY", hp = 112000, bije = 3.3, exp = 170, zl = { 260, 340 }, r = 1.5, wys = 5, pas = 7.4, prog = 32, hoj = 6, od = 30, odr = .03, panc = 18, zyw = 25, boss = true, kol = { FU, ZI, ZC, PAP } },
	l5pszop = { n = "RASCOON", hp = 240, exp = 60, zl = { 18, 28 }, r = .85, wys = 2.4, pas = 3.4, prog = 10, hoj = 2, od = 21, go = 40, re = .25, odr = .6, zyw = 10, glos = { "g_mysz", .5, .8 }, kol = { PAL.kanalj, PAL.latarnia, PAL.fiolet } },
}
Bo.STANY = { "l5plina", "l5pkrad", "l5pzlod", "l5ppotk", "l5plup", "l5plisc", "l5pbuch", "l5prozg", "l5pspir", "l5plas", "l5ppal" }
local u32 = function(k) return R.u32(R.hx(k)) end
local TL, IL = { 1.7, 1.55, 1.4 }, { 1, 2, 3 } -- sznurek: ile trwa jeden przejazd i ile ich jest
local TZ, DOST = 6, .032 -- złodziej: jak długo ma umiejętność i ile życia trzeba mu zabrać, żeby ją upuścił
local NK, RK, TK = 6, 8, 1.9 -- liście: ile kup, jak daleko od środka, co ile się przekrada
local TS = 4.4 -- karuzela strzał
local function punkt(x, y, a, r) local q = math.rad(a) return x + sin(q) * r, y - cos(q) * r end
local function kupaG(w, i) return punkt(w.dx, w.dy, i * 360 / NK + 30, RK) end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, idz, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.idz, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local PYL = { KO, PAP, PAL.l5sciez }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sila, Bo.sypnij, Bo.Z = G, kot, Be, sila, sypnij, Z
	local function strzala(x, y, a, v, dl, dmg) local u, q = G.kier(a) return Z.poc({ typ = "l5pstrz", x = x + u * 1.4, y = y + q * 1.4, z = 1, vx = u * v, vy = q * v, dl = dl, r = .7, dmg = dmg }) end
	-- zwykły atak: strzała na sznurku; wbija się, a lis przyjeżdża po sznurku z kopniakiem
	function A.l5plina(w, dt, dx, dy, d, fa, p)
		local T = TL[fa] / 1.7
		if w.t < .28 * T then obrot(w, G.cel(w, dx, dy), 700 * dt) return end
		if not p.dl then
			w.rot = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) p.dl = max(4, min(d + 4, Z.brzeg(w.x, w.y, w.rot, 14))) p.x0, p.y0 = w.x, w.y G.dzwiek("bron", .6, 1.4)
			Be.pas(w.x, w.y, w.rot, p.dl + .6, .6, .34 * T, sila(w, 18, 22), w, function() G.dzwiek("strzal", .9, 1) end)
			Be.pas(w.x, w.y, w.rot, p.dl, 1.3, .84 * T, sila(w, 24, 29), w) local X, Y = w2(w.x, w.y, w.rot, p.dl) Be.strefa(X, Y, 2.6, 1.22 * T, sila(w, 22, 27), w, function(X, Y) G.dzwiek("uderzenie", .9, 1.1) G.wstrzas(3) sypnij(X, Y, 2, 12, PYL, 8) end)
		end
		if w.t > .64 * T and not p.w then p.w = true G.dzwiek("wbita", 1, 1.2) end
		if w.t > .98 * T then
			if not p.j then p.j = true G.dzwiek("zryw", 1, 1.3) end
			local e = min(1, (w.t - .98 * T) / (.3 * T)) w.x, w.y = w2(p.x0, p.y0, w.rot, p.dl * e) w.z = sin(e * pi) * .6 + (e < 1 and .5 or 0)
		end
		if w.t > TL[fa] then w.z = 0 p.k = (p.k or 0) + 1 if p.k < IL[fa] then p.dl, p.w, p.j = nil, nil, nil dalej(w, "l5plina") else odpocznij(w) end end
	end
	-- KRADZIEŻ: skacze z otwartym workiem; kto się nie odturla, traci umiejętność z paska, a lis rzuca nią, dopóki nie oberwie
	function A.l5pkrad(w, dt, dx, dy, d, fa, p)
		if w.t < .45 then obrot(w, G.cel(w, dx, dy), 600 * dt) return end
		if not p.dl then w.rot = G.kat(dx + G.zx(w, .35), dy + G.zy(w, .35)) p.dl = max(4, min(d + 3, Z.brzeg(w.x, w.y, w.rot, 13))) p.x0, p.y0 = w.x, w.y w.odd = p.dl Be.pas(w.x, w.y, w.rot, p.dl, 1.5, .55, sila(w, 16, 20), w) end
		if w.t < .85 then return end
		if not p.s then p.s = true G.dzwiek("zryw", 1.1, .9) p.zl = false end
		local e = min(1, (w.t - .85) / .28) w.x, w.y = w2(p.x0, p.y0, w.rot, p.dl * e)
		local a, b = kot.x - w.x, kot.y - w.y if a * a + b * b < 3.4 and kot.hp > 0 and kot.anim ~= "zryw" then p.zl = true end
		if e >= 1 then
			if p.zl then p.hp0, p.n = w.hp, 0 G.dzwiek("kasa", 1, 1.3) G.dzwiek("g_smiechK", 1, 1.3) dalej(w, "l5pzlod")
			else G.dzwiek("szmata", 1, .8) G.dzwiek("g_piskK", .8, 1.2) dalej(w, "l5ppotk") end
		end
	end
	function A.l5ppotk(w, dt, dx, dy, d, fa, p) -- nie trafił: worek spadł mu na głowę
		local i = floor(w.t / .35) if i ~= p.i then p.i = i p.r = los(0, 360) end w.rot = (w.rot + 200 * dt) % 360 local u, v = G.kier(p.r) G.rusz(w, u * 2.4 * dt, v * 2.4 * dt)
		if w.t > 2.1 then odpocznij(w, .1) end
	end
	function A.l5pzlod(w, dt, dx, dy, d, fa, p)
		p.hp0 = p.hp0 or w.hp p.n = p.n or 0
		if p.hp0 - w.hp > w.mhp * DOST then G.dzwiek("g_piskK", 1.1, 1) G.dzwiek("rzmetal", .9, 1.4) sypnij(w.x, w.y, 1.6, 20, { PAL.fioletj, PAL.blyskj, PAP }, 9) Z.ogl(w, 3.4) return end
		if w.t > TZ then odpocznij(w, .2) return end
		obrot(w, G.cel(w, dx, dy), 500 * dt)
		local q = (w.t - .5) % 1.35
		if d > 6.5 then gonKota(w, dx, dy, 4, dt) w.stan = "l5pzlod" elseif d < 3 and q > .7 then local u, v = G.kier(w.rot) G.rusz(w, -u * 3 * dt, -v * 3 * dt) end
		local n = floor((w.t - .5) / 1.35)
		if w.t > .5 and n >= p.n and q > .3 then
			p.n = n + 1 G.dzwiek("rzrozdzka", 1, 1) local a = G.kat(dx + G.zx(w, .35), dy + G.zy(w, .35)) local c = u32(PAL.fiolet)
			if n % 3 == 0 then for i = -2, 2 do local u, v = G.kier(a + i * 17) Z.poc({ typ = "l5pkar", x = w.x + u, y = w.y + v, z = 1, vx = u * 11, vy = v * 11, dl = 1.4, r = .8, dmg = sila(w, 18, 22), kto = w }) end
			elseif n % 3 == 1 then for i = 0, 2 do local x, y = kot.x + G.zx(w, .4 * i), kot.y + G.zy(w, .4 * i) if i > 0 then x, y = w2(x, y, los(0, 360), 2.4) end Be.strefa(x, y, 2.2, .7 + i * .22, sila(w, 20, 25), w, function(X, Y) G.dzwiek("grom", .7, 1.3) sypnij(X, Y, 1.4, 12, { PAL.fiolet, PAL.fioletj, PAL.blyskj }, 9) end, c) end
			else Be.fala(w.x, w.y, 1, 11, 9, sila(w, 18, 23), w, { kolor = c }) end
		end
	end
	-- ŁUP: wysypuje worek; wśród sakiewek leżą pułapki z zębami, po chwili wybuchają
	function A.l5plup(w, dt, dx, dy, d, fa, p)
		if w.t < .5 then return end
		if not p.g then
			p.g = true G.dzwiek("kasa", 1.2, .9) G.dzwiek("rzmetal", .8, 1.3) local n, zl = 9 + fa, 4 + fa local a0 = los(0, 360) local L = {}
			for i = 1, n do L[i] = i <= zl end for i = n, 2, -1 do local j = g:NextInteger(1, i) L[i], L[j] = L[j], L[i] end
			for i = 1, n do
				local x, y = dojdzie(w.x, w.y, w2(w.x, w.y, a0 + i * 137, 3.2 + sqrt(i) * 2.4)) local t = L[i] and "l5ppul" or "l5pskar"
				Z.poc({ typ = t, x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = x, Y = y, dl = .55, po = function() Z.poc({ typ = t, x = x, y = y, dl = L[i] and 3.9 or 4.6, stoi = true, kto = w }) end })
				if L[i] then table.insert(p, { x, y }) end
			end
		end
		w.rot = w.t < 1.2 and (w.rot + 700 * dt) % 360 or w.rot
		if w.t > 1.2 then obrot(w, G.cel(w, dx, dy), 500 * dt) local n = floor((w.t - 1.2) / .95) if n ~= p.n and n < 4 then p.n = n p.s = w.t + .3 end if p.s and w.t > p.s then p.s = nil G.dzwiek("strzal", .8, 1.1) for i = fa > 1 and -1 or 0, fa > 1 and 1 or 0 do strzala(w.x, w.y, G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) + i * 13, 14, 1.2, sila(w, 17, 21)) end end end
		if w.t > 3.9 and not p.b then p.b = true G.dzwiek("g_syk", 1, 1.4) for i = 1, #p do local q = p[i] Be.strefa(q[1], q[2], 3, .95 + (i - 1) * .1, sila(w, 24, 29), w, function(X, Y) G.dzwiek("wielkie", .7, 1.2) G.wstrzas(3) sypnij(X, Y, 2, 16, { PAL.fiolet, ZL, PAL.kanalj }, 10) end) end end
		if w.t > 5.6 then odpocznij(w, .1) end
	end
	-- LIŚCIE: chowa się w jednej z kup i przekrada do następnej, a ogon zawsze wystaje; trafiony w kupę wylatuje z krzykiem
	function A.l5plisc(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g, p.n, p.hp0 = true, 0, w.hp G.dzwiek("g_liscie", 1.2, 1) sypnij(w.x, w.y, 2, 24, LISC, 9) p.i = g:NextInteger(0, NK - 1) end
		w.x, w.y = kupaG(w, p.i) w.z = 0
		if w.t > .5 and p.hp0 - w.hp > w.mhp * .004 then G.dzwiek("g_piskK", 1.2, 1.1) G.dzwiek("g_liscie", 1.2, 1.2) sypnij(w.x, w.y, 2, 30, LISC, 10) Z.ogl(w, 3.2) return end
		if w.t < .5 then p.hp0 = w.hp end
		if w.t > 1 and not p.s then p.s = true G.dzwiek("strzal", .8, 1) local a = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) for i = -1, 1 do strzala(w.x, w.y, a + i * 16, 12, 1.4, sila(w, 17, 21)) end end
		if w.t > TK then
			p.n += 1 if p.n >= 3 then dalej(w, "l5pbuch") return end
			p.s = nil G.dzwiek("g_liscie", .9, 1.2) sypnij(w.x, w.y, 1.4, 10, LISC, 6) p.i = (p.i + g:NextInteger(1, NK - 1)) % NK dalej(w, "l5plisc")
		end
	end
	-- nikt go nie znalazł: ze wszystkich kup naraz lecą strzały w kotka
	function A.l5pbuch(w, dt, dx, dy, d, fa, p)
		if not p.bu then p.bu = true G.dzwiek("g_smiechK", 1.1, 1.1) for i = 0, NK - 1 do local x, y = kupaG(w, i) local a = G.kat(kot.x - x, kot.y - y) Be.pas(x, y, a, 15, .75, .8 + i * .12, sila(w, 19, 23), w, function() G.dzwiek("strzal", .6, 1 + i * .06) strzala(x, y, a, 36, .4, 0) sypnij(x, y, 1, 6, LISC, 7) end) end end
		if w.t > 1.7 then odpocznij(w, .3) end
	end
	-- STRZAŁA, KTÓRA SIĘ DZIELI: jedna, potem trzy, potem dziewięć; ścieżki widać na ziemi
	function A.l5prozg(w, dt, dx, dy, d, fa, p)
		if w.t < .25 then obrot(w, G.cel(w, dx, dy), 700 * dt) return end
		if not p.g then
			p.g = true w.rot = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) G.dzwiek("bron", .7, 1.2) p.l = {}
			local function galaz(x, y, a, st) local L = ({ 4.6, 4.4, 4.4 })[st] Be.pas(x, y, a, L, .7, .7 + (st - 1) * .2, sila(w, 22, 27), w) table.insert(p.l, { .95 + (st - 1) * .2, x, y, a, L }) if st < 3 then local X, Y = w2(x, y, a, L) for i = -1, 1 do galaz(X, Y, a + i * (st == 1 and 36 or 24), st + 1) end end end
			galaz(w.x, w.y, w.rot, 1)
		end
		for i = #p.l, 1, -1 do local q = p.l[i] if w.t >= q[1] - .12 then table.remove(p.l, i) if #p.l % 3 == 0 then G.dzwiek("strzal", .6, 1.1) end strzala(q[2], q[3], q[4], 32, q[5] / 32, 0) end end
		if w.t > 1.65 then p.k = (p.k or 0) + 1 if p.k < fa then p.g = nil dalej(w, "l5prozg") else odpocznij(w, .1) end end
	end
	-- KARUZELA: na środku polany kręci się na jednej nodze i sieje strzały spiralą, raz w lewo, raz w prawo; na koniec kręci mu się w głowie
	function A.l5pspir(w, dt, dx, dy, d, fa, p)
		if not p.ok then
			local X, Y = w.dx - w.x, w.dy - w.y local e = sqrt(X * X + Y * Y)
			if e > .5 and (p.id or 0) < 1.2 then p.id = (p.id or 0) + dt w.t = 0 w.rot = G.kat(X, Y) G.rusz(w, X / e * min(15, e / dt) * dt, Y / e * min(15, e / dt) * dt) return end
			p.ok, p.t, p.a, p.s = true, .6, los(0, 360), los(0, 1) < .5 and -1 or 1 w.t = 0 G.dzwiek("g_smiechK", 1.1, 1.2)
		end
		w.rot = (w.rot + 900 * p.s * dt) % 360
		while p.t < w.t and p.t < TS do
			p.t += .13 p.a += 11 * p.s if p.t > TS / 2 + .3 and not p.od then p.od = true p.s = -p.s p.t += .3 end
			for i = 0, 2 do strzala(w.x, w.y, p.a + i * 120, 8.5, 1.9, sila(w, 17, 21)) end if floor(p.t / .13) % 3 == 0 then G.dzwiek("strzal", .5, 1.2) end
		end
		if w.t > TS + .3 then Z.ogl(w, 2.4) end
	end
	Bo.RU.l5pfoxy = Z.boss({
		A = A, v = 5.4, stop = 5, ob = 380, krok = function(w) G.dzwiek("g_kroki", .35, 1.5) end,
		nie = { oglusz = true, l5plina = true, l5pkrad = true, l5pzlod = true, l5ppotk = true, l5plup = true, l5plisc = true, l5pbuch = true, l5pspir = true }, sprz = function(w) w.z = 0 end,
		po = { [2] = "l5prozg", [3] = "l5pspir" }, ryk = function(w) G.dzwiek("g_smiechK", 1.2, .9) G.dzwiek("g_wilk", .6, 1.6) end,
		L = { { "l5plina", 0, 40, 6 }, { "l5pkrad", 0, 16, 9, 1, 24, 5 }, { "l5plup", 0, 40, 5, 1, 24, 13 }, { "l5plisc", 0, 40, 5, 1, 26, 18 }, { "l5prozg", 0, 40, 6, 2, 13 }, { "l5pspir", 0, 40, 6, 3, 20 } },
	})
	-- RASCOON: z daleka zarzuca lasso, z bliska wali pałką
	function Bo.RU.l5pszop(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l5plas" then
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 400 * dt)
			elseif not w.bum then w.bum = true w.rot = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) Be.pas(w.x, w.y, w.rot, 7, .75, .5, sila(w, 13, 17), w, function() G.dzwiek("rzut", .6, 1.3) end, { ef = "korzen" }) end
			if w.t > 1.35 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.6, 1.2) end
		elseif w.stan == "l5ppal" then
			if not w.bum then w.bum = true w.rot = G.kat(dx, dy) Be.stozek(w.x, w.y, w.rot, 60, 3.2, .45, sila(w, 19, 24), w, function() G.dzwiek("uderzenie", .7, 1.2) end) end
			if w.t > .9 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.6, 1.1) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .8)) - dt) obrot(w, G.cel(w, dx, dy), 380 * dt)
			if d < 2.8 and w.odp <= 0 then w.bum = nil nowyStan(w, "l5ppal") return end
			if d > 4 and d < 7 and w.odp <= 0 then w.bum = nil nowyStan(w, "l5plas") return end
			if d > 2.2 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) else w.stan = "stoi" end
		end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if w.typ == "l5pszop" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l5plas" and (t < .76 and 8 or t < 1.15 and 9 or 0) or st == "l5ppal" and (t < .42 and 10 or t < .75 and 11 or 0) or floor(czas * 4 + w.x) % 4
		return duszek(`l5pszo{r}{f}`, Bo.szop, r * 22.5, f)
	end
	local an, f = "stoi", floor(czas * 4) % 4
	if st == "idzie" then an, f = "idzie", floor(czas * 12) % 4
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "kupa" then return duszek("l5pkupo" .. f, Bo.kupa, f, true) end
	elseif st == "l5plina" then local T = TL[fa] / 1.7 an, f = t < .6 * T and "celuje" or t < .96 * T and "celuje" or t < 1.3 * T and "sunie" or "stoi", t < .6 * T and 0 or t < .96 * T and 1 or t < 1.3 * T and 0 or f
	elseif st == "l5pkrad" then an, f = "krad", t < .85 and 0 or 1
	elseif st == "l5ppotk" then an, f = "potk", floor(t * 8) % 4
	elseif st == "l5pzlod" then local q = (t - .5) % 1.35 if t > .5 and q < .3 then an, f = "rzuca", 0 elseif t > .5 and q < .6 then an, f = "rzuca", 1 else an, f = "ma", floor(t * 7) % 4 end
	elseif st == "l5plup" then if t < 1.2 then an, f = "sypie", 0 else local q = (t - 1.2) % .95 an, f = "celuje", q < .3 and 0 or 1 if t > 4.9 then an, f = "ryczy", floor(t * 6) % 4 end end
	elseif st == "l5plisc" then local q = floor(t * 7) % 4 return duszek("l5pkupo" .. q, Bo.kupa, q, true)
	elseif st == "l5pbuch" then if t < .4 then an, f = "salto", floor(t * 12) % 4 else an, f = "ryczy", floor(t * 7) % 4 end
	elseif st == "l5prozg" then an, f = "celuje", t < .85 and 0 or 1
	elseif st == "l5pspir" then an, f = "wiruje", floor(czas * 14) % 2 r = floor(t * 34) % 16
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l5pfox{an}{r}{f}`, Bo.lis, r * 22.5, an, f)
end
-- ---------- u każdego gracza: skradziona umiejętność, łup, kupy liści i sznurki ----------
local pat, WR = W.patrz("l5pfoxy"), {}
local skr -- skradziona: { id, t }; IKO = obrazek umiejętności unoszący się nad łapą lisa
local IKO = {}
local function ikona(id)
	if IKO[id] == nil then
		IKO[id] = false
		local s = Rz.ik("u_" .. id)
		if s and s.col then
			local z = buffer.create(s.w * s.h) for i = 0, s.w * s.h - 1 do if buffer.readu32(s.col, i * 4) ~= 0 then buffer.writeu8(z, i, 90) end end
			IKO[id] = { w = s.w, h = s.h, col = s.col, z = z, ox = -(s.w // 2), oy = -s.h }
		end
	end
	return IKO[id]
end
function Bo.czysc() Bo.w, skr, WR = nil, nil, {} end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w, WR = w, wrogowie
	if not w or w.hp <= 0 then skr = nil return end
	local st = s.st
	if s.nowy then
		if st == "l5pzlod" then
			-- czy to mnie okradł: stałem na jego drodze i mam coś na pasku
			local u, v = G.kier(w.rot) local x, y = kot.x - w.x, kot.y - w.y local wz, bk = -(x * u + y * v), abs(x * v - y * u)
			local id, naj = nil, -1 for i = 1, 5 do local q = Um.wSlocie(i) if q then local c = (kot.cd and kot.cd[q] or 0) > 0 and 0 or Um.cd(q) if c > naj then id, naj = q, c end end end
			if kot.hp > 0 and bk < 2.6 and wz > -3.5 and wz < 14 then
				skr = { id = id } W.baner("YOUR SKILL IS MINE!", "hit him until he drops it", PAL.fioletj)
			end
		elseif st == "oglusz" and s.byl == "l5pzlod" and skr then if skr.id and kot.cd then kot.cd[skr.id] = 0 end skr = nil W.baner("GOT IT BACK!", "it is ready again", PAL.l4blask) G.dzwiek("rzrozdzka", 1, 1.4)
		elseif st == "l5ppotk" then W.baner("MISSED!", nil, PAL.l5zlo)
		elseif st == "l5plup" then W.baner("FINDERS KEEPERS!", "bags heal you. bags with teeth explode", PAL.l5zlo)
		elseif st == "l5plisc" and s.byl ~= "l5plisc" then W.baner("WHERE DID HE GO?", "watch for the tail", PAL.l5zlo) end
	end
	if skr and st ~= "l5pzlod" then skr = nil end
	if skr and skr.id and kot.cd then kot.cd[skr.id] = max(kot.cd[skr.id] or 0, TZ - s.t + .2) end
	-- łup na ziemi: sakiewka leczy, pułapka wybucha pod łapami
	if kot.hp > 0 and (kot.zz or 0) < .5 then for _, p in Bo.Be.poc do if p.stoi and not p.wz and p.t > .15 and (p.typ == "l5pskar" or p.typ == "l5ppul") and (p.x - kot.x) ^ 2 + (p.y - kot.y) ^ 2 < 1.7 then
		p.wz = true p.dl = 0
		if p.typ == "l5pskar" then kot.hp = min(kot.mhp, kot.hp + kot.mhp * .04) kot.puls = 1 G.dzwiek("kasa", .8, 1.4) Bo.sypnij(p.x, p.y, .8, 10, { ZL, PAL.blyskj, PAP }, 7)
		elseif kot.niet <= 0 then G.dzwiek("g_sidla", 1, 1.1) G.wstrzas(3) Bo.sypnij(p.x, p.y, 1.2, 14, { PAL.fiolet, PAL.kanalj, PAP }, 8) G.boli(Bo.sila(w, 15, 19), 0, 0, 0, w) end
	end end end
end
local function sznur(dodaj, duszek, x, y, a, od, l, z0, z1) local n = floor((l - od) / .55) for i = 0, n do local e = i / max(1, n) local X, Y = punkt(x, y, a, od + (l - od) * e) dodaj(duszek("bel5pszn0", Bo.POC.l5pszn, 0), { x = X, y = Y }, z0 + (z1 - z0) * e - sin(e * pi) * .15) end end
function Bo.duszki(dodaj, duszek, czas)
	for _, v in WR do if v.typ == "l5pszop" and v.hp > 0 and v.stan == "l5plas" and v.t > .78 and v.t < 1.15 then sznur(dodaj, duszek, v.x, v.y, v.rot, .8, 7 * min(1, (v.t - .76) / .12), 1.1, .3) end end
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if st == "l5plina" then
		-- strzała już tkwi, sznurek napięty; gdy lis jedzie, sznurek jest coraz krótszy
		local T = TL[fa] / 1.7 if t > .6 * T and t < 1.3 * T then
			local L = Bo.lina if not L or L.t > t then L = { x = w.x, y = w.y, a = w.rot, l = max(4, min(sqrt((Bo.kot.x - w.x) ^ 2 + (Bo.kot.y - w.y) ^ 2) + 4, Bo.Z.brzeg(w.x, w.y, w.rot, 14))) } for _, s in Bo.Be.strefy do if s.ks == "pas" and s.kto == w and abs(s.x - w.x) + abs(s.y - w.y) < .3 then L.l = s.ro end end Bo.lina = L end L.t = t
			local X, Y = punkt(L.x, L.y, L.a, L.l) local e = min(1, (t - .6 * T) / .1) local x, y = punkt(L.x, L.y, L.a, L.l * e) local f = 16 + floor(L.a / 22.5 + .5) % 16
			local od = max(1, (w.x - L.x) * sin(math.rad(L.a)) - (w.y - L.y) * cos(math.rad(L.a)) + 1) if od < L.l * e then sznur(dodaj, duszek, L.x, L.y, L.a, od, L.l * e, 1.4, .8) end dodaj(duszek("bel5pstrz" .. f, Bo.POC.l5pstrz, f), { x = x, y = y }, .5)
		elseif Bo.lina then Bo.lina = nil end
	elseif st == "l5pzlod" then
		local x, y = punkt(w.x, w.y, w.rot + 60, .9) local s = skr and skr.id and ikona(skr.id) local z = 5.3 + abs(sin(t * 6)) * .5
		if s then dodaj(s, { x = x, y = y }, z) else local f = floor(czas * 8) % 8 dodaj(duszek("bel5pkar" .. f, Bo.POC.l5pkar, f), { x = x, y = y }, z) end
	elseif st == "l5plisc" or st == "l5pbuch" then
		for i = 0, NK - 1 do local x, y = kupaG(w, i) if st == "l5pbuch" or (x - w.x) ^ 2 + (y - w.y) ^ 2 > 1.5 then local f = st == "l5pbuch" and floor(t * 9) % 2 or 0 dodaj(duszek("l5pkupa" .. f, Bo.kupa, f, false), { x = x, y = y }, 0) end end
	end
end
function Bo.podloga() end
Bo.POCISKI = { "l5pstrz", "l5pskar", "l5ppul", "l5pkar" }
function Bo.pocisk(p)
	if p.typ == "l5pstrz" then local f = floor(math.deg(math.atan2(p.vx or 0, -(p.vy or 0))) / 22.5 + .5) % 16 p.fr = function() return f end
	elseif p.typ == "l5pskar" then local k = floor(p.x * 7 + p.y * 3) % 3 == 0 and 2 or 0 p.fr = function(q) return k + floor(q.t * 4) % 2 end
	elseif p.typ == "l5ppul" then p.fr = function(q) return q.stoi and q.t % 1.1 > .7 and floor(q.t * 14) % 2 or 0 end
	else p.fr = function(q) return floor(q.t * 14) % 8 end end
end

-- ---------- wejście na arenę ----------
-- pusta polana i kupa liści, z której wystaje ogon; ogon zamiera, strzała wbija się przed kotkiem, lis wyskakuje saltem i kłania się kapeluszem
Bo.SCENKA = { dl = 5, im = 3, f = function(w, t, N)
	local G = N.G
	w.stan, w.x, w.y, w.z, w.rot, w.ukr = "scena", w.dx, w.dy, 0, 45, nil
	if t < 1.5 then w.an, w.fr = "kupa", t < .9 and floor(t * 7) % 4 or 1 if N.raz("sz" .. floor(t / .4)) and t < .9 then G.dzwiek("g_liscie", .5, 1.2) end
	elseif t < 2.3 then
		local e = (t - 1.5) / .8 w.an, w.fr, w.z = "salto", floor(t * 11) % 4, sin(e * pi) * 5
		if N.raz("hop") then G.dzwiek("g_liscie", 1.3, 1) G.dzwiek("zryw", .9, 1.2) G.wstrzas(3) N.pyl(w.x, w.y, 2.2, 40, LISC, 11) end
	elseif t < 3.4 then w.an, w.fr = "klania", t < 2.6 and 0 or 1 if N.raz("lad") then G.dzwiek("g_kroki", .8, 1) G.dzwiek("kasa", .7, 1.1) end
	else w.an, w.fr = "ryczy", floor(t * 7) % 4 if N.raz("ryk") then G.dzwiek("g_smiechK", 1.2, .9) G.wstrzas(4) G.krag(w.x, w.y, 7, .7) end end
	if t > .85 and N.raz("strz") then G.dzwiek("strzal", 1, 1) G.dzwiek("wbita", .9, 1) table.insert(G.poc(), { wy = true, typ = "l5pstrz", x = w.x + 1.6, y = w.y - 3.4, z = 0, t = 0, dl = 3.4, stoi = true, fr = function() return 16 + 6 end }) end
end }
-- ---------- pokonany ----------
-- chce uciec z workiem, ale nadeptuje na własną pętlę: sznur porywa go za nogę w górę i lis buja się głową w dół, a z kieszeni sypią się monety
Bo.PADA = { dl = 5.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.ukr = "scena", 45, 0, w.sx, w.sy, nil
	if t < 1 then w.an, w.fr = "oglusz", floor(t * 6) % 2
	elseif t < 1.7 then w.rot = 112 w.an, w.fr = "idzie", floor(t * 14) % 4 w.x, w.y = w.sx + (t - 1) * 3.4, w.sy + (t - 1) * 1.4 if N.raz("b") then G.dzwiek("g_kroki", .8, 1.5) end
	elseif t < 4.95 then
		w.x, w.y = w.sx + 2.4, w.sy + 1 w.an, w.fr = "wisi", floor(t * 5) % 4 w.z = min(2, (t - 1.7) * 9)
		if N.raz("ziu") then G.dzwiek("g_sidla", 1.2, 1) G.dzwiek("g_piskK", 1.1, .9) G.wstrzas(5) N.pyl(w.x, w.y, 1.6, 20, LISC, 9) end
		local i = floor((t - 1.9) / .25) if t > 1.9 and i < 9 and N.raz("m" .. i) then G.dzwiek("kasa", .35, 1.3 + i * .05) N.pyl(w.x + sin(i * 2) * .6, w.y + cos(i * 2) * .6, .8, 4, { ZL, PAL.blyskj }, 6) if i % 2 == 0 then local a = i * 80 local X, Y = w.x + sin(a) * 1.8, w.y + cos(a) * 1.8 table.insert(G.poc(), { wy = true, typ = "l5pskar", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .5, po = function(x, y) table.insert(G.poc(), { wy = true, typ = "l5pskar", x = x, y = y, z = 0, t = 0, dl = 8, stoi = true, wz = true, fr = function() return i % 4 == 0 and 0 or 2 end }) end, fr = function() return i % 4 == 0 and 0 or 2 end }) end end
	else w.ukr = true if N.raz("zost") then table.insert(G.poc(), { wy = true, typ = "l5pwis", x = w.sx + 2.4, y = w.sy + 1, z = 2, t = 0, dl = 8, stoi = true, fr = function(q) return floor(q.t * 5) % 4 end }) end end
end }
return Bo
