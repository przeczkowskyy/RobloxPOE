--!native
--!optimize 2
-- MAYPOLE FAIR: wygląd nowego potwora (MAY GOOSE) i bossa THE MERRY MAYPOLE: żywy słup majowy, tancerze, dzwonki, stołki i płatki. Walka jest w Sre1p2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local CZ, CC, CJ, NI, NJ, ZO, ZC, BI, BC = PAL.s1czer, PAL.s1czerc, PAL.s1czerj, PAL.s1nieb, PAL.s1niebj, PAL.s1zolt, PAL.s1zoltc, PAL.s1bial, PAL.s1bialc
local ZI, ZD, ZJ, FI, FJ, RO, DR, DC, DJ = PAL.s1zie, PAL.s1ziec, PAL.s1ziej, PAL.s1fio, PAL.s1fioj, PAL.s1roza, PAL.s1drew, PAL.s1drewc, PAL.s1drewj
local kr, tar, oko, nogi, reka, chod = H.kr, H.tar, H.oko, H.nogi, H.reka, H.chod
local WST = { CZ, NI, ZO, ZI, FI, RO, CZ, NI } -- barwy wstążek
M.WST = WST
-- kwiatek: płatki dookoła środka
local function kwiat(o, x, y, z, r, k, s) for i = 0, 4 do local a = i * 1.257 o:m(x + cos(a) * r, y + sin(a) * r, z, r * 1.1, r * 1.1, r * .8, k) end o:m(x, y, z + r * .2, r, r, r * .9, s or ZO) end
M.kwiat = kwiat

-- ---------- gęś z wiankiem ----------
-- an: stoi 4, idzie 8, honk 3 (wdech, HONK, HONK), pogon 8 (szyja przy ziemi)
function M.ges(rot, an, f)
	local o = R.model(rot, 1.6) local s, bob, sz, pr, dz = 0, 0, 0, 4, 0
	if an == "honk" then sz, pr, dz = ({ -24, 26, 20 })[f + 1], ({ -8, 10, 6 })[f + 1], f > 0 and 1 or 0 elseif an == "pogon" then s, bob = sin(f / 8 * 2 * pi), abs(cos(f / 8 * 2 * pi)) * 1.4 sz, pr, dz = 78, 10, f % 4 < 2 and 1 or 0 else s, bob = chod(an, f, .7) sz = an == "idzie" and s * 9 or bob * 5 end
	nogi(o, 1.7, s, 1.2, 2.4, ZO, ZO, 3.8)
	local b = o:at(0, 0, (2.2 + bob) * .1, 0, 1, pr, an == "idzie" and s * 9 or 0)
	b:m(0, .6, 0, 6.6, 9, 4.6, BI) b:m(0, 0, .6, 7.4, 6.4, 3.4, BI) b:m(0, 5, 2.4, 4.2, 3, 2.6, BI) b:m(0, 6.4, 4, 2.4, 2, 1.8, BI) b:m(0, -.4, 4.4, 5, 5, .9, BC)
	for q = -1, 1, 2 do local w = b:at(q * .36, -.06, .4, 0, 1, 0, -q * ((an == "honk" and f > 0 or an == "pogon") and 40 + f % 2 * 20 or 6)) w:m(q * .5, .8, -3, 1.2, 6.6, 3.8, BC) w:m(q * .5, 3, -2.4, 1.2, 4.6, 2.2, PAL.s1stalj) end
	-- szyja jak wąż i wianek
	local n = b:at(0, -.3, .36, 0, 1, sz) for i = 0, 3 do n:m(0, -i * .3, i * 2, 3 - i * .2, 3 - i * .2, 2.1, BI) end for i = 0, 5 do kwiat(n, cos(i * 1.047) * 2.4, sin(i * 1.047) * 2.4 - .2, 1.2, .9, WST[i % 6 + 1], PAP) end
	local h = n:at(0, -.12, .78, 0, 1, -sz * .8) h:m(0, -.4, 0, 3.8, 4.6, 3.6, BI) h:m(0, .2, 3.2, 2.8, 3, .7, BI)
	h:m(0, -3.6, 1.2, 2.4, 3, 1.1, ZO) h:m(0, -3.4, dz > 0 and -.6 or .4, 2.2, 2.6, .9, ZC) if dz > 0 then h:m(0, -3, .4, 1.8, 2, .7, CC) end h:m(0, -2.2, 1.6, 2.6, .8, 1.4, ZC)
	for q = -1, 1, 2 do h:m(q * 1.95, -1.2, 1.7, .4, 1.3, 1.4, INK) h:m(q * 2.1, -1.4, 2.4, .3, .5, .5, PAP) h:at(q * .2, -.13, .34, 0, 1, 34):m(0, 0, 0, .5, 2, .6, INK) end
	return R.duszek(o, { prog = .4, hatch = true })
end
-- tancerz: króliczek w wianku i dzwoneczkach. an: stoi 4, idzie 8 (skoczny krok), lezy 2
function M.tancerz(rot, an, f)
	local o = R.model(rot, 1.35) local k = WST[1]
	local s, bob = chod(an == "lezy" and "stoi" or an, f, .6, 2.4)
	if an == "lezy" then local b = o:at(0, 0, .1, 0, 1, 84) b:m(0, 0, 0, 5, 4, 4, BI) b:m(0, 0, 0, 5.6, 4.6, 2, FJ) local h = b:at(0, 0, .42) h:m(0, 0, 0, 5, 4.6, 4.4, BI) for q = -1, 1, 2 do H.iks(h, q * 1.3, -2.5, 2.6, 1.5) h:m(q * 1.4, .4, 4, 1.3, 1, 4.6, BI) end for i = 0, 2 do o:m(cos(f * 1.6 + i * 2.1) * 4, -7 + sin(f * 1.6 + i * 2.1) * 3, 6, 1.2, 1.2, 1.2, ZLO) end return R.duszek(o, { prog = .4 }) end
	nogi(o, 1.4, s, 1.7, 2.4, BI, RO, 3) for q = -1, 1, 2 do o:m(q * 1.4, s * q * -1.4, 1.8, 2.3, 2.3, .8, ZLO) end
	local b = o:at(0, 0, (2.4 + bob) * .1, 0, 1, 0, s * 12) kr(b, 0, 0, 0, 7, 1.6, FJ) b:m(0, 0, 1, 4.8, 4, 3.6, FI) b:m(0, -2.1, 1.4, 1.6, .4, 2.6, PAP) b:m(0, 2.4, .6, 2.2, 1.6, 2, BI)
	for q = -1, 1, 2 do reka(b, q, 2.8, 3.6, an == "idzie" and -150 + s * q * 20 or -30, 24, BI, BI, 1.5, 2.8) end
	local h = b:at(0, 0, .46) h:m(0, 0, 0, 5.4, 4.8, 4.4, BI) h:m(0, -2.6, .6, 2, .8, 1.4, PAP) h:m(0, -3, 1.4, 1, .5, .7, RO) for q = -1, 1, 2 do oko(h, q * 1.5, -2.4, 1.8, 1.2, 1.7) h:m(q * 2.4, -2.4, .8, 1, .4, .8, RO) local u = h:at(q * .14, .05, .42, 0, 1, -8 - bob * 5, -q * (8 + bob * 4)) u:m(0, 0, 0, 1.6, 1.1, 5.4, BI) u:m(0, -.5, .6, .8, .4, 4, RO) end
	for i = 0, 6 do kwiat(h, cos(i * .9) * 2.8, sin(i * .9) * 2.5, 3.8, .85, WST[i % 6 + 1], PAP) end
	return R.duszek(o, { prog = .4, hatch = true })
end
-- dzwonek na słupku. an: stoi 4, dzwoni 4
function M.dzwonek(rot, an, f)
	local o = R.model(135, 2.1) kr(o, 0, 0, 0, 7, 1.4, PAL.s1trawc) for i = 0, 1 do o:m(0, i * 4 - 2, 1, 1.6, 1.6, 14, i == 0 and DR or DR) end o:m(0, 0, 14, 2, 7.4, 1.8, DC) o:m(0, 0, 15.6, 3, 9, 1, ZI) for i = -2, 2 do kwiat(o, -.4, i * 1.9, 16, .8, WST[i + 3], PAP) end
	local b = o:at(0, 0, 1.38, 0, 1, 0, an == "dzwoni" and ({ 0, 34, 0, -34 })[f + 1] or 0) b:m(0, 0, -1.4, 1, 1, 1.6, DC) kr(b, 0, 0, -3.4, 3.6, 2.2, ZLO) kr(b, 0, 0, -6, 5, 2.8, ZLO) kr(b, 0, 0, -7, 6.2, 1.2, ZLC) b:m(0, 0, -8, 1.6, 1.6, 1.6, INK) if an == "dzwoni" then for q = -1, 1, 2 do o:m(1, q * (6 + f % 2 * 1.4), 7, .8, .8, 2.4, PAP) o:m(1, q * (7.6 + f % 2 * 1.4), 6.4, .8, .8, 3.6, ZLO) end end
	return R.duszek(o, { prog = .5 })
end

-- ---------- boss ----------
-- p: bob, prze, bok, obr (obrót słupa wokół osi), roz (rozchył wstążek 0..1), l, lb, r, rb (ręce ze wstążek: pochylenie i odchylenie), oczy ("wes", "zly", "iks", "zam"), usta, sku (o ile przysiadł), owin (wstążki dookoła)
local POZ = {
	stoi = function(f) local b = ({ 0, .7, 1.2, .7 })[f + 1] return { bob = b * .5, roz = .12 + b * .06, l = -14 - b * 6, r = -10 + b * 5, bok = ({ -2, 0, 2, 0 })[f + 1] } end,
	idzie = function(f) local e = f / 4 local h = sin(e * 2 * pi) return { bob = max(0, h) * 5, sku = max(0, -h) * 1.4, roz = .2 + max(0, h) * .4, l = -50 - h * 30, r = -50 - h * 30, prze = 7, bok = h * 4 } end,
	strzep = function(f) return ({ { prze = -14, r = 150, rb = 30, l = -30, oczy = "zam", roz = .2 }, { prze = -20, r = 190, rb = 20, l = -50, oczy = "zam", roz = .3, obr = -20 }, { prze = 22, r = -84, rb = 4, l = 30, roz = .5, usta = 1, obr = 26 }, { prze = 12, r = -60, rb = 8, l = 10, roz = .3, usta = 1 } })[f + 1] end,
	nawija = function(f) return { prze = -10 + f % 2 * 5, r = -90 + f * 8, l = -80 - f * 8, rb = 4, lb = 4, obr = f * 90, twarz = true, roz = .25, usta = 1, oczy = "wes" } end,
	tance = function(f) return { obr = f * 45, twarz = true, bob = f % 2 * 2, roz = .92, r = -150, l = -150, rb = 40, lb = 40, usta = 1, oczy = "zam", bok = ({ -6, 0, 6, 0 })[f + 1] } end,
	kwiat = function(f) return ({ { prze = 6, l = -76, lb = -6, r = -40, stokr = 5, oczy = "wes" }, { prze = 8, l = -76, lb = -6, r = -86, rb = -12, stokr = 5, oczy = "zam" }, { prze = -4, l = -76, lb = -6, r = 150, rb = 30, stokr = 4, usta = 1, oczy = "wes" }, { prze = 2, l = -76, lb = -6, r = 100, rb = 40, stokr = 3, oczy = "zly" } })[f + 1] end,
	siedzi = function(f) return { sku = 1.6, l = -30, r = -30 - f * 10, bob = f % 2 * .6, oczy = "zam", roz = .1, bok = f % 2 * 6 - 3 } end,
	pada = function(f) return { prze = 0, bok = ({ 40, 76 })[f + 1], l = -150, r = -160, lb = 40, rb = 50, usta = 1, oczy = "iks", roz = .3, px = ({ -.5, -1.5 })[f + 1] } end,
	warkocz = function(f) return { obr = f * 45, bob = 1, roz = 1.05, r = -120, l = -120, rb = 60, lb = 60, oczy = "zly", usta = 1 } end,
	ryczy = function(f) return { bob = f % 2 * 2, roz = .8 + f % 2 * .2, r = -168, l = -168, rb = 30 + f % 2 * 14, lb = 30 + f % 2 * 14, usta = 1, oczy = "wes", prze = -6 } end,
	oglusz = function(f) local s = sin(f / 4 * 2 * pi) return { bok = s * 11, prze = 4, roz = .1, l = 10, r = 10, lb = 30, rb = 30, oczy = "iks", sku = 1 } end,
	zapl = function(f) local s = sin(f / 4 * 2 * pi) return { bok = s * 13, owin = true, roz = .02, l = 0, r = 0, lb = -10, rb = -10, oczy = "iks", sku = 1 } end,
}
-- an jak w POZ: idzie 4, pada 2, siedzi 2, reszta 4
function M.slup(rot, an, f)
	local o = R.model(rot, 2.25) local p = POZ[an](f) local sk = p.sku or 0
	-- darń z nóżkami w bucikach
	for q = -1, 1, 2 do for u = -1, 1, 2 do local z = (p.bob or 0) > 3 and 1.6 or 0 o:m(q * 3.4, u * 2.6 - .6, z, 2.6, 4, 1.8, u < 0 and CZ or NI) o:m(q * 3.4, u * 2.6 - 2.4, z + .8, 1.6, 1.2, 1.6, ZLO) o:m(q * 3.4, u * 2.6, z + 1.4, 1.8, 1.8, 2.4, DC) end end
	local b0 = o:at(p.px or 0, 0, (3 + (p.bob or 0) - sk) * .1, 0, 1, p.prze or 0, p.bok or 0)
	kr(b0, 0, 0, 0, 13, 1.6, PAL.s1depc) kr(b0, 0, 0, 1.4, 14, 1.8, ZI) kr(b0, 0, 0, 2.8, 11, 1.2, ZJ) for i = 0, 6 do local a = i * .9 + .4 kwiat(b0, cos(a) * 5.4, sin(a) * 5.4, 3.4, .95, WST[i % 6 + 1], i % 2 == 0 and PAP or ZO) end
	local b = b0:at(0, 0, 0, p.obr or 0) local t = p.twarz and b0 or b -- twarz nie musi się kręcić ze słupem
	-- słup w pasy: dół gruby jak beczka, góra cienka
	for i = 0, 12 do local gr = i < 9 and 10.4 or i < 10 and 8.4 or 5.4 kr(b, 0, 0, 3 + i * 2.5, gr, 2.55, i % 3 == 0 and CZ or BI) end
	for i = 0, 7 do local a = i * .785 + .4 b:m(cos(a) * 4.6, sin(a) * 4.6, 25.2, 2, 2, 1.3, ZLO) end
	-- duża twarz wyrzeźbiona w drewnie
	t:m(0, -4.4, 7.6, 9.4, 2.6, 16.4, DJ) t:m(0, -4.4, 9, 10.6, 2.2, 13, DJ) t:m(0, -5.4, 8.4, 8, 1.6, 14.6, DJ) t:m(0, -5.4, 20.6, 9.6, 1.8, 1.7, DR) t:m(0, -7.4, 13, 3, 3, 3.8, DR) t:m(0, -7.6, 13.4, 3.4, 3.4, 2.2, CJ) t:m(-.6, -9.4, 14.6, .9, .4, .7, PAP)
	for q = -1, 1, 2 do
		if p.oczy == "iks" then H.iks(t, q * 2.6, -6.5, 18, 3) elseif p.oczy == "zam" then t:m(q * 2.6, -6.4, 17, 3, .5, .8, INK) t:m(q * 3.7, -6.4, 17.6, .8, .5, 1, INK) t:m(q * 1.5, -6.4, 17.6, .8, .5, 1, INK) else oko(t, q * 2.6, -6.4, 16.2, 2.8, 3.8) if p.oczy == "zly" then t:at(q * .26, -.66, 1.98, 0, 1, 0, q * 18):m(0, 0, 0, 3.8, .7, 1, DC) else t:m(q * 2.6, -6.5, 20.4, 3, .6, .8, DC) end end
		t:m(q * 4.2, -6.4, 12.8, 1.8, .5, 1.8, RO)
		-- wąsy zakręcone jak kokardka
		t:m(q * 2.4, -7, 11.2, 4.6, 1.5, 1.6, DC) t:m(q * 5, -7, 12, 1.8, 1.5, 2.2, DC) t:m(q * 5.4, -7, 13.8, 1.2, 1.3, 1, DC)
	end
	if p.usta then t:m(0, -6.6, 8.2, 4.4, .6, 2.8, INK) t:m(0, -6.9, 8.2, 2.8, .4, 1.1, CZ) t:m(0, -6.9, 10.2, 3, .4, .7, PAP) else t:m(0, -6.6, 9.4, 3.4, .5, .7, INK) end
	-- ręce ze wstążek z kokardą
	for q = -1, 1, 2 do
		local a = b:at(q * .54, 0, 1.7, 0, 1, q > 0 and (p.r or 0) or (p.l or 0), -q * (q > 0 and (p.rb or 16) or (p.lb or 16))) local k, k2 = q > 0 and FI or NI, q > 0 and FJ or NJ
		for i = 0, 4 do a:m(sin(i * 1.1) * .7, 0, -1.6 - i * 1.7, 2.6, 1.6, 1.8, i % 2 == 0 and k or k2) end local d = a:at(0, 0, -1) for s = -1, 1, 2 do d:m(s * 1.6, 0, -1, 2.4, 1.6, 2.4, k) end d:m(0, 0, -.6, 1.4, 2, 1.6, ZLO)
		if q < 0 and p.stokr then local s = d:at(0, 0, 0, 0, 1, 80) s:m(0, 0, -4, .9, .9, 14, ZI) s:m(0, 0, 8, 3.4, 3.4, 1.6, ZO) for i = 0, p.stokr do local e = i * 1.047 s:m(cos(e) * 3.4, sin(e) * 3.4, 8.2, 3, 3, 1, PAP) end end
	end
	-- korona z kwiatów i wstążki spod niej
	kr(b, 0, 0, 35.4, 12, 1.2, ZD) kr(b, 0, 0, 36.2, 13.4, 1.6, ZI) for i = 0, 9 do local a = i * .628 kwiat(b, cos(a) * 5.6, sin(a) * 5.6, 37, 1.25, WST[i % 6 + 1], i % 2 == 0 and PAP or ZO) end
	b:m(0, 0, 37.6, 2.2, 2.2, 3, DR) H.kula(b, 0, 0, 40, 4, ZLO, ZLO) b:m(1.6, 0, 44, 3.4, .6, 2, CZ) b:m(0, 0, 43.4, .7, .7, 3, DC)
	if p.owin then for i = 0, 5 do local zz = 4 + i * 4.6 for j = 0, 9 do local a = j * .628 + i b:m(cos(a) * 5.6, sin(a) * 5.6, zz + j * .36, 3.6, 3.6, 1.6, WST[i + 1]) end end
	else for i = 0, 7 do local a = i * pi / 4 + .3 local ca, sa = cos(a), sin(a) local rz = p.roz or .15 for j = 0, (sa < -.6 and rz < .5) and 3 or 9 do -- z przodu krótkie, żeby nie zasłaniały twarzy
			 local e = j / 9 local rr = 6 + e * (3 + rz * 15) + sin(e * 5 + f * 1.57 + i) * .8 local z = 35.4 - e * (24 - rz * 22) + sin(e * pi) * rz * 3 b:m(ca * rr, sa * rr, z, 1.7, 1.7, 2.8, j % 2 == 0 and WST[i + 1] or WST[i + 1]) end end end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- rzeczy i pociski ----------
M.POC, M.ILE = {}, {}
function M.POC.s1stolek(f) local o = R.model(45, 1.7) for i = 0, 2 do local a = i * 2.1 + .5 o:m(cos(a) * 2.6, sin(a) * 2.6, 0, 1.3, 1.3, 5, DC) end kr(o, 0, 0, 4.6, 8, 1.6, DR) kr(o, 0, 0, 6, 7, 1.4, f % 2 == 0 and CZ or CJ) o:m(0, 0, 7.2, 1.6, 1.6, .6, ZLO) for q = -1, 1, 2 do o:m(q * 3.6, 0, 4, 1, 1, 2.6, ZLO) end return R.duszek(o, { prog = .5 }) end
-- nutka nad stołkiem i znak SIT (strzałka w dół)
function M.POC.s1strz(f) local o = R.model(45, 1.6) local z = ({ 0, 1, 2, 1 })[f % 4 + 1] o:m(0, 0, 4 + z, 1.8, 1.8, 4, ZLO) for i = 0, 2 do o:m(0, 0, 1 + i + z, 1.4 + i * 1.8, 1.4 + i * 1.8, 1.1, ZLO) end return R.duszek(o, { prog = .5, cien = false }) end
function M.POC.s1plk(f) local o = R.model(f * 45, 1.35) o:m(0, 0, 0, 4.4, 3, 1, WST[f % 6 + 1]) o:m(1.4, 0, .4, 2, 2, 1, PAP) return R.duszek(o, { prog = .5 }) end
function M.POC.s1serce(f) local o = R.model(45, 1.7) local z = ({ 0, .6, 1.2, .6 })[f % 4 + 1] for i, w in { 1.6, 3.6, 5.4, 6.4, 6 } do o:m(0, 0, 2 + z + i * 1.1, w, 2.4, 1.15, RO) end for q = -1, 1, 2 do o:m(q * 1.6, 0, 8.6 + z, 2.4, 2.4, 1, RO) end o:m(-1.6, -1.3, 7.4 + z, 1.2, .4, 1.2, PAP) return R.duszek(o, { prog = .5 }) end
M.ILE.s1stolek, M.ILE.s1strz, M.ILE.s1serce = 2, 4, 4
-- kawałek wstążki, k = barwa 1..6
function M.wstega(k, f) local o = R.model(45, 1.25) o:m(0, 0, 0, 3.4, 3.4, 1.4 + f % 2 * .8, WST[k]) o:m(0, 0, 1 + f % 2 * .8, 2, 2, .8, ({ CJ, NJ, PAP, ZJ, FJ, PAP })[k]) return R.duszek(o, { prog = .5 }) end
-- co zostaje po słupie: korona z kwiatów na trawie
function M.POC.s1koro() local o = R.model(45, 2.25) kr(o, 0, 0, 0, 9, .8, PAL.s1depc) kr(o, 0, 0, .6, 12, 1.2, ZD) kr(o, 0, 0, 1.4, 13.4, 1.6, ZI) for i = 0, 9 do local a = i * .628 kwiat(o, cos(a) * 5.6, sin(a) * 5.6, 2.2, 1.25, WST[i % 6 + 1], i % 2 == 0 and PAP or ZO) end o:m(0, 0, 2.6, 2.2, 2.2, 3, DR) H.kula(o, 0, 0, 5, 4, ZLO, ZLO) o:m(1.6, 0, 9, 3.4, .6, 2, CZ) o:m(0, 0, 8.4, .7, .7, 3, DC) return R.duszek(o, { prog = .5 }) end
-- królik do scenek: 0-7 biegnie w prawo
function M.POC.s1krol(f) return M.tancerz(45, "idzie", f % 8) end
M.ILE.s1koro = 1
M.WYG = {
	s1ges = { f = M.ges, n = { stoi = 4, idzie = 8, honk = 3, pogon = 8 }, st = { s1ghonk = function(w) return "honk", w.t < .5 and 0 or floor(w.t * 10) % 2 + 1 end, s1gpog = { "pogon", 8, tempo = 16 }, s1gdysz = { "honk", 3, tempo = 4 } } },
	s1tanc = { f = M.tancerz, n = { stoi = 4, idzie = 8, lezy = 2 }, st = { s1tlez = { "lezy", 2, tempo = 5 }, s1tkrok = { "idzie", 8, tempo = 14 } } },
	s1dzwon = { f = M.dzwonek, n = { stoi = 1, dzwoni = 4 }, nie = {}, st = { s1ding = { "dzwoni", 4, tempo = 12 } } },
	s1slup = { f = M.slup, n = { stoi = 4, idzie = 4, strzep = 4, nawija = 4, tance = 4, kwiat = 4, siedzi = 2, pada = 2, warkocz = 4, ryczy = 4, oglusz = 4, zapl = 4 }, osiem = true, st = {} },
}
return M
