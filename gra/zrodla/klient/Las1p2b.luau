--!native
--!optimize 2
-- Boss drugiego poziomu słonecznych łąk: QUEEN BUZZABETH, królowa pszczół w koronie i kryzie. Wytańcowuje rojowi drogę po ziemi, zalewa plastry miodem, posyła całusy i nie znosi, gdy ktoś depcze jej suknię.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local Z1, Z2, FI = PAL.zloto, PAL.buryp, PAL.fioletc -- pasy sukni i gorset
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- skrzydło pszczoły: płaska łezka na zewnątrz (+x)
local function skrzydlo(w, k) w:m(3.4 * k, 0, 0, 6.6 * k, 3 * k, .7, PAL.zimnoj) w:m(7 * k, 0, 0, 3.4 * k, 4.2 * k, .7, PAL.zimnoj) w:m(4.4 * k, 0, .6, 8 * k, .7, .4, PAP) w:m(8.6 * k, 0, 0, 1.4 * k, 2.4 * k, .7, PAL.oslonaj) end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	-- z = zawis, od = odwłok (suknia) w przód, r/l = ręce { w przód, na bok, zgięcie }, wa = otwarty wachlarz, po = powieki, us = usta
	local P = { z = 7 + s4 * .5, pr = 4, tu = 0, no = 0, od = -14, r = { 14, 48, 44 }, l = { 24, 20, 96 }, gt = -14, gr = 0, gb = 0, wa = true, po = .5, us = .5, ko = 0 }
	if an == "stoi" then P.gr = s4 * 5
	elseif an == "idzie" then P.pr = 16 P.od = -34 + s4 * 4 P.gt = -22 P.no = s4 * 3
	elseif an == "kluje" then -- 0 odgina suknię w tył, 1 żądło leci w przód
		if f == 0 then P.od, P.pr, P.z = -58, 22, 8 P.gt = -30 else P.od, P.pr, P.z = 74, -34, 9 P.gt = 16 P.us = 1.2 end P.wa = false P.r, P.l = { 20, 60, 20 }, { 20, 60, 20 }
	elseif an == "tanczy" then -- pszczeli taniec: kołysze odwłokiem i kręci się w kółko
		local s = sin(f / 8 * 2 * pi) P.no = s * 16 P.od = -10 P.tu = s * 26 P.gb = -s * 14 P.z = 7 + abs(s) * 1.6 P.r, P.l = { 150, 20 + s * 20, 20 }, { 150, 20 - s * 20, 20 } P.us = 1 P.po = 1 P.wa = f % 4 < 2
	elseif an == "miod" then P.r = { 170, 6, 0 } P.l = { 30, 50, 40 } P.gt = -30 P.z = 8.6 + s4 * .4 P.us = 1.1 P.kap = f % 4
	elseif an == "calus" then -- 0 łapie całusa, 1 posyła z wachlarza
		P.r = { 10, 54, 40 } if f == 0 then P.l = { 70, -14, 100 } P.gt = -8 P.po = 1 P.us = .2 else P.l = { 88, 10, 6 } P.pr = 16 P.gt = -20 P.po = 1 P.us = 0 end P.wa = false P.cal = f == 0
	elseif an == "rozkaz" then P.r = { 96, 6 + s4 * 3, 0 } P.l = { 10, 46, 90 } P.pr = 12 P.gt = -18 P.us = 1.4 P.po = .2 P.z = 8
	elseif an == "walc" then P.tu = f * 45 P.r, P.l = { 80, 50, 10 }, { 80, 50, 10 } P.od = -4 P.fal = 1.24 P.z = 6.4 + abs(s4) P.po = 1 P.us = .8
	elseif an == "ryczy" then P.r, P.l = { 150, 40 + s4 * 10, 0 }, { 150, 40 - s4 * 10, 0 } P.gt = -34 P.us = 1.8 P.po = 0 P.z = 9 + abs(s4) * 1.2 P.no = s4 * 4 P.fal = 1.12
	elseif an == "oglusz" then P.z = 1.6 P.od = -26 P.pr = 14 P.no = f == 0 and 6 or -5 P.gb = f == 0 and -18 or 16 P.gt = 0 P.r, P.l = { 8, 20, 6 }, { 8, 20, 6 } P.po = 2 P.us = .9 P.ko = 22 P.wa = false P.sie = true
	elseif an == "siedzi" then P.z = 2.4 P.od = -20 P.pr = -2 P.r = { 14, 50, 40 } P.l = { 40, 20, 100 } P.po = f == 0 and 2 or .5 P.gt = -10 P.sie = true end
	return P
end
function Bo.krolowa(rot, an, f, fa, sk)
	local o = R.model(rot, 2.25)
	local P = poza(an, f)
	local n = o:at(0, 0, P.z * .1, 0, 1, 0, P.no)
	local ps = n:at(0, 0, 1.12, P.tu, 1, P.pr)
	-- suknia w pasy, która jest odwłokiem; na dole żądło
	local d, kf = ps:at(0, .02, 0, 0, 1, P.od), P.fal or 1
	for i, q in { { 5, 1.4 }, { 7, 1.6 }, { 8.8, 1.8 }, { 9.8, 1.8 }, { 9.4, 1.6 }, { 7.4, 1.4 }, { 4.4, 1.2 } } do
		local z = -({ 1.2, 2.7, 4.4, 6.1, 7.6, 8.9, 10 })[i]
		kr(d, 0, 0, z, q[1] * (i > 2 and kf or 1), q[2] + .1, i % 2 == 0 and Z2 or Z1)
		if i % 2 == 1 and i < 6 then d:m(0, -q[1] * .5 * (i > 2 and kf or 1), z + .3, q[1] * .34, .5, q[2] * .6, PAL.blyskj) end
	end
	d:m(0, 0, -11, 2.2, 2.2, 1.2, Z2) d:m(0, 0, -12.2, 1.4, 1.4, 1.4, PAL.latarnia) d:m(0, 0, -13.6, .8, .8, 1.6, PAL.stalj)
	-- szarfa orderowa i kokarda
	kr(d, 0, 0, -.7, 5.4, .9, PAL.czer) d:m(0, 2.9, -2, 2.6, .8, 2.2, PAL.czer) d:m(-1.4, 3.1, -4.4, 1, .6, 3, PAL.czerc) d:m(1.4, 3.1, -4, 1, .6, 2.6, PAL.czerc)
	-- gorset
	ps:m(0, 0, 0, 5, 4, 5.2, FI) ps:m(0, 0, 3, 6.2, 4.6, 2.4, FI) ps:m(0, -2.1, .4, 1.8, .5, 4.6, PAP) for i = 0, 2 do ps:m(0, -2.4, .8 + i * 1.5, 1.6, .4, .5, Z1) end
	-- kryza: biały plisowany kołnierz
	local kz = ps:at(0, 0, .55, 0, 1, -10)
	for i = 0, 13 do kz:at(0, 0, 0, i * 25.7):m(0, -3.6, i % 2 * .5, 1.8, 5.2, .9, i % 2 == 0 and PAP or PAL.krem) end kz:m(0, 0, .8, 5, 5, .7, PAP) kz:m(0, -5.2, .9, 1, .8, .8, PAL.czer)
	-- skrzydła: górna i dolna para; ogłuszona ma je opuszczone
	local mach = P.sie and -34 or ({ 30, 4, -18, 6 })[sk % 4 + 1]
	for q = -1, 1, 2 do
		local a = ps:at(q * .14, .24, .4, q > 0 and 24 or 156, 1, q > 0 and 0 or 0, -mach) skrzydlo(a, 1.15)
		local b = ps:at(q * .12, .22, .16, q > 0 and 10 or 170, 1, 0, -mach * .7 + 16) skrzydlo(b, .8)
	end
	-- ręce: bufiaste rękawy, białe rękawiczki; w prawej berło, w lewej wachlarz
	for q = -1, 1, 2 do
		local c = q > 0 and P.r or P.l
		local rk, u = reka(ps, q, .33, 0, .48, c[1], c[2], c[3], 3, 3.4, 1.5, Z2, PAP)
		kr(u, 0, 0, -1.6, 3.4, 2.4, PAL.fioletj) u:m(0, 0, -2, 2.4, 2.4, .6, Z1) rk:m(0, 0, -.5, 1.7, 1.8, 1.6, PAP)
		if q > 0 then
			-- berło z kroplą miodu
			local b = rk:at(0, -.04, 0, 0, 1, 0) b:m(0, -1.6, -.1, .8, 8.6, .8, Z1) b:m(0, -6.2, -.6, 1.8, 1, 1.8, PAL.zlotoc) b:m(0, -7.8, -.8, 2.4, 2.4, 2.4, PAL.swiatlo) b:m(0, -7.8, -.3, 1.4, 2.8, 1.4, PAL.blyskj) b:m(0, -9.4, -.3, 1.2, 1, 1.2, Z1) b:m(0, 2.8, -.4, 1.4, .8, 1.4, PAL.zlotoc)
			if P.kap then b:m(0, -7.8, -2.4 - P.kap * .8, 1, 1, 1.6, PAL.swiatlo) end
		elseif P.wa then for i = -2, 2 do rk:at(0, -.06, .02, i * 17):m(0, -2.8, 0, 1.3, 4.6, .6, i % 2 == 0 and PAL.roz or PAL.czerj) end end
	end
	-- głowa: puchaty kok z perłami, korona, czułki, rzęsy i pieprzyk
	local h = ps:at(0, -.04, .66, P.gr, 1.12, P.gt, P.gb)
	h:m(0, 0, 0, 6, 5.2, 5, PAL.blyskj) h:m(0, 0, .8, 6.6, 5.4, 3.2, PAL.blyskj) h:m(0, .6, 3.6, 7.2, 5.6, 2.4, Z2) h:m(0, 1.6, 1, 6.8, 4.2, 4, Z2) for q = -1, 1, 2 do h:m(q * 3.2, .4, 2.4, 1.6, 4, 2.4, Z2) h:m(q * 3.6, -1.4, .2, .9, .9, 1.4, PAP) h:m(q * 3.6, -1.4, -.5, 1.1, 1.1, .8, Z1) end
	for i = -2, 2 do h:m(i * 1.4, -2.4, 4.6 - abs(i) * .3, .7, .5, .7, PAP) end
	for q = -1, 1, 2 do
		h:m(q * 1.6, -2.8, 1.7, 1.9, .5, 2, PAP)
		if P.po >= 2 then for e = -1, 1, 2 do h:at(q * .16, -.31, .27, 0, 1, 0, e * 45):m(0, 0, -1, .55, .4, 2, INK) end
		elseif P.po < 1 then h:m(q * 1.4, -3.1, 1.7, 1.1, .4, 1.4, an == "ryczy" and PAL.czer or PAL.fioletc) h:m(q * 1.4, -3.3, 1.9, .6, .3, .8, INK) end
		if P.po > 0 and P.po < 2 then h:m(q * 1.6, -3.2, 3.7 - P.po * 1.9, 2.3, .5, P.po * 1.9, PAL.fioletj) end
		h:m(q * 1.7, -3.4, 3.8 - (P.po == 1 and 1.9 or P.po == .5 and .9 or 0), 2.6, .5, .5, INK) h:m(q * 2.9, -3.4, 3.2 - (P.po == 1 and 1.2 or 0), .5, .5, .9, INK)
		h:m(q * 2.4, -2.9, .9, 1.3, .4, .8, PAL.roz)
	end
	h:m(0, -2.9, .3, P.us > 1 and 2 or 1.6, .5, .6, PAL.czer) if P.us > .3 then h:m(0, -2.8, .3 - P.us * .7, P.us > 1 and 2.2 or 1.4, .5, P.us * .8, P.us > 1 and PAL.czerc or PAL.czer) end h:m(1.5, -2.9, .2, .4, .4, .4, INK)
	for q = -1, 1, 2 do local a = h:at(q * .12, -.1, .6, 0, 1, 14, q * 22) a:m(0, 0, 0, .6, .6, 3.6, Z2) a:at(0, 0, .34, 0, 1, 26, q * 20):m(0, 0, 0, .6, .6, 2.6, Z2) a:at(0, 0, .34, 0, 1, 26, q * 20):m(0, 0, 2.4, 1.4, 1.4, 1.4, Z1) end
	local k = h:at(P.ko * .008, .06, .58, 0, 1, -4, P.ko)
	kr(k, 0, 0, 0, 5, 1.2, Z1) for i = 0, 5 do local a = i * pi / 3 k:m(cos(a) * 2.1, sin(a) * 2.1, 1, 1, 1, 1.8, Z1) k:m(cos(a) * 2.1, sin(a) * 2.1, 2.7, .8, .8, .7, i % 2 == 0 and PAL.czer or PAL.oslonaj) end k:m(0, 0, .6, 3.4, 3.4, 1.6, PAL.czerc) k:m(0, -2.4, .2, 1.2, .5, 1, PAL.oslona)
	if P.cal then h:m(-3, -5, 0, 1.6, .8, 1.4, PAL.czer) end
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .6 h:m(cos(a) * 6, sin(a) * 5.4, 8 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and Z1 or PAP) end end
	-- złość: w trzeciej fazie suknia w plamach miodu, a kryza pogięta
	if fa > 2 then d:m(2.4, -4.6, -5.4, 2, .6, 2.6, PAL.swiatlo) d:m(-3, -4.4, -6.8, 1.6, .6, 2, PAL.swiatlo) d:m(2.6, -4.8, -6.8, 1, .5, 1.6, PAL.swiatlo) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- pokonana: 0-3 wiruje i spada, 4, 5 siedzi w sukni rozlanej jak plama, 6 mdleje na bok, 7 leży, z korony wychodzi mała pszczółka (8)
function Bo.padl(rot, f)
	if f < 4 then return Bo.krolowa(rot, "walc", f * 2 % 8, 3, f) end
	local o = R.model(rot, 2.25)
	local h_ = ({ 1, .8, .6, .5, .5 })[f - 3]
	-- rozlana suknia
	for i, q in { { 15, 1.6 }, { 12.6, 1.6 }, { 10, 1.6 }, { 7.4, 1.8 } } do kr(o, 0, 0, (i - 1) * 1.5 * h_, q[1] * (1.24 - h_ * .24), q[2], i % 2 == 0 and Z2 or Z1) end
	local ps = o:at(0, f > 5 and -.1 or 0, .6 * h_ + .1, 0, 1, f < 5 and -6 or f == 5 and 10 or 20, f > 5 and 46 or f == 5 and 14 or 0)
	ps:m(0, 0, 0, 5, 4, 5.2, FI) ps:m(0, 0, 3, 6.2, 4.6, 2.4, FI) ps:m(0, -2.1, .4, 1.8, .5, 4.6, PAP)
	for q = -1, 1, 2 do local a = ps:at(q * .14, .24, .4, q > 0 and 24 or 156, 1, 0, 42) skrzydlo(a, 1.15) end
	for i = 0, 13 do ps:at(0, 0, .55, i * 25.7, 1, i % 3 * 8 - 8):m(0, -3.6, i % 2 * .5, 1.8, 5.2, .9, i % 2 == 0 and PAP or PAL.krem) end
	-- wierzch dłoni przy czole: omdlenie na pokaz
	local a = f < 7 and { 150, -30, 60 } or { 60, 80, 0 }
	local rk, u = reka(ps, 1, .33, 0, .48, a[1], a[2], a[3], 3, 3.4, 1.5, Z2, PAP) kr(u, 0, 0, -1.6, 3.4, 2.4, PAL.fioletj) rk:m(0, 0, -.5, 1.7, 1.8, 1.6, PAP)
	rk, u = reka(ps, -1, .33, 0, .48, 10, 70, 10, 3, 3.4, 1.5, Z2, PAP) kr(u, 0, 0, -1.6, 3.4, 2.4, PAL.fioletj) rk:m(0, 0, -.5, 1.7, 1.8, 1.6, PAP)
	local h = ps:at(0, -.04, .66, 0, 1.12, -12, f > 5 and 16 or 0)
	h:m(0, 0, 0, 6, 5.2, 5, PAL.blyskj) h:m(0, 0, .8, 6.6, 5.4, 3.2, PAL.blyskj) h:m(0, .6, 3.6, 7.2, 5.6, 2.4, Z2) h:m(0, 1.6, 1, 6.8, 4.2, 4, Z2)
	for q = -1, 1, 2 do h:m(q * 1.6, -3, 1.8, 2.4, .5, .6, INK) h:m(q * 2.7, -3.1, 1.2, .5, .5, .8, INK) h:m(q * 2.4, -2.9, .7, 1.3, .4, .8, PAL.roz) end h:m(0, -2.9, -.3, 1.6, .5, 1.2, PAL.czerc) h:m(0, -3, -.9, 1, .4, .9, PAL.czerj)
	-- korona zsuwa się i ląduje obok
	local k = f < 6 and h:at(.1, .04, .6, 0, 1, 0, 16 + (f - 4) * 14) or o:at(.72, -.84, 0, 20, 1, 0, 0)
	kr(k, 0, 0, 0, 5, 1.2, Z1) for i = 0, 5 do local b = i * pi / 3 k:m(cos(b) * 2.1, sin(b) * 2.1, 1, 1, 1, 1.8, Z1) k:m(cos(b) * 2.1, sin(b) * 2.1, 2.7, .8, .8, .7, i % 2 == 0 and PAL.czer or PAL.oslonaj) end
	if f == 8 then k:m(0, 0, 3, 2.6, 2.6, 2.4, Z1) k:m(0, 0, 3.8, 2.8, 2.8, .7, Z2) for q = -1, 1, 2 do k:m(q * .7, -1.4, 4.2, .5, .3, .7, INK) k:m(q * 2, .4, 4.6, 2, 1.4, .4, PAL.zimnoj) end else k:m(0, 0, .6, 3.4, 3.4, 1.6, PAL.czerc) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- dworski truteń w wysokiej futrzanej czapie, z halabardą: f 0-3 leci, 4, 5 mierzy, 6 pikuje, 7, 8 ugrzązł w miodzie, 9, 10 wbił halabardę i nie może jej wyrwać
function Bo.truten(rot, f)
	local o = R.model(rot, 1.7)
	local pik, wb = f == 6, f > 8
	local lepi = f == 7 or f == 8
	local b = o:at(0, 0, lepi and .3 or wb and .95 or .5, 0, 1, pik and 40 or wb and 78 or f > 3 and f < 6 and -16 or 6, lepi and (f == 7 and 10 or -10) or wb and (f == 9 and 9 or -9) or 0)
	b:m(0, 1.4, 0, 5, 6.6, 4.4, Z1) b:m(0, 2.6, -.1, 5.2, 1.6, 4.7, Z2) b:m(0, .2, -.1, 5.2, 1.5, 4.7, Z2) b:m(0, 5, .8, 1.2, 1.4, 1.2, PAL.latarnia)
	b:m(0, -3.4, .4, 5, 4, 4.6, PAL.czer) b:m(0, -5.5, 1, 3.4, .4, .7, PAP) b:m(0, -5.6, 1.6, 4.4, .4, .5, Z1)
	local h = b:at(0, -.36, .5, 0, 1, (pik or wb) and -40 or -8) h:m(0, 0, 0, 5, 4.6, 3.4, PAL.blyskj) kr(h, 0, .2, 2.8, 5.4, 5, INK) h:m(0, .2, 7.6, 3.4, 3.2, .8, INK) h:m(2, -2.6, 3.4, .8, .5, 2.4, PAL.czer)
	for q = -1, 1, 2 do h:m(q * 1.2, -2.5, 1.2, 1.1, .4, lepi and .4 or 1.3, INK) h:m(q * 2, -2.4, -.2, 1, .5, .6, PAL.roz) end h:m(0, -2.6, .2, 2, .5, .6, Z2)
	local m = (lepi or wb and f == 9) and -20 or wb and 30 or ({ 34, 8, -18, 8 })[f % 4 + 1] for q = -1, 1, 2 do skrzydlo(b:at(q * .1, .04, .46, q > 0 and 14 or 166, 1, 0, -m), .75) end
	local w = b:at(.3, -.2, .1, 0, 1, pik and 70 or wb and 100 or f > 3 and f < 6 and 40 or 4) w:m(0, 0, -4, .7, .7, 13, PAL.pien) w:m(0, 0, 9, .9, .9, 2.6, PAL.stalj) w:m(0, -1.2, 7.4, .6, 2.4, 2, PAL.stal)
	if lepi then for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 3.4, sin(a) * 3.4, 0, 3, 3, 1.2, PAL.swiatlo) end o:m(0, 0, 0, 5, 5, 2.4, PAL.swiatlo) end
	return R.duszek(o, { prog = .6 })
end
-- ---------- obrazki tego, co lata ----------
-- kawałek roju: pięć pszczół w kupie; f = kierunek 0..15 * 2 + skrzydła
function Bo.POC.l1proj(f)
	local o = R.model(f // 2 * 22.5, 1.5)
	for i, q in { { 0, -5, 3 }, { -4.4, .4, 5 }, { 4.2, 1.4, 1.4 }, { -.6, 5.4, 0 } } do
		local b = o:at(q[1] * .1, q[2] * .1, q[3] * .1, (i * 9) % 20 - 10) b:m(0, -.2, 0, 3.2, 4.2, 3, PAL.zloto) b:m(0, .9, -.1, 3.4, 1.2, 3.2, PAL.latarnia) b:m(0, -2.6, .2, 2.8, 1.2, 2.4, PAL.latarnia) for e = -1, 1, 2 do b:m(e * .8, -3.3, 1, .7, .3, .9, PAP) b:m(e * 1.7, .2, 2.9 + ((f + i) % 2) * .7, 1.8, 1.8, .4, PAL.zimnoj) end
	end
	return R.duszek(o, { prog = .5 })
end
-- całus: czerwone usta, pulsują
function Bo.POC.l1pcalus(f)
	local o = R.model(45, 1.7 + f % 2 * .2)
	o:m(0, 0, 0, 5, 1.6, 1.8, PAL.czerj) o:m(0, 0, .4, 6.4, 1.4, 1, PAL.czerj) o:m(0, -.3, 1.8, 6.6, 1.4, .5, PAL.czerc) for q = -1, 1, 2 do o:m(q * 1.6, 0, 2.2, 2.8, 1.6, 1.8, PAL.czer) o:m(q * 1.7, 0, 3.8, 1.6, 1.4, .7, PAL.czer) end o:m(-1.4, -.9, .9, 1.4, .3, .5, PAP)
	return R.duszek(o, { prog = .4 })
end
function Bo.POC.l1pkropla(f) local o = R.model(20, 1.8) o:m(0, 0, 0, 2.6, 2.6, 2.6, PAL.swiatlo) o:m(0, 0, .5, 3.2, 3.2, 1.4, PAL.swiatlo) o:m(0, 0, 2.4, 1.6, 1.6, 1.6, PAL.swiatlo) o:m(0, 0, 3.8, .8, .8, 1, PAL.blyskj) o:m(-.8, -1.7, .9, .7, .3, 1, PAP) return R.duszek(o, { prog = .4 }) end
-- pszczółka, która wychodzi z korony, i halabardnicy przy wejściu
function Bo.POC.l1ptrut(f) return Bo.truten(f // 16 * 22.5, f % 16) end
-- ---------- liczby ----------
Bo.T = {
	l1pkrol = { n = "QUEEN BUZZABETH", hp = 52000, bije = 1.9, exp = 120, zl = { 190, 250 }, r = 1.6, wys = 6.4, pas = 8, prog = 32, hoj = 5, od = 30, odr = .01, panc = 15, zyw = 10, boss = true, kol = { PAL.zloto, PAL.latarnia, PAL.papier, PAL.swiatlo } },
	l1ptruten = { n = "ROYAL DRONE", hp = 175, exp = 17, zl = { 5, 9 }, r = .75, wys = 2.4, pas = 3, prog = 8, od = 22, go = 40, re = .25, glos = { "pisk", .35, 1.4 }, kol = { PAL.zloto, PAL.czer, PAL.latarnia } },
}
Bo.STANY = { "l1pzad", "l1ptaniec", "l1pplas", "l1pcal", "l1pgwar", "l1pwalc", "l1pwalcu", "l1pcelu", "l1ppiku", "l1pwbity" }
local u32 = function(k) return R.u32(R.hx(k)) end
local MIOD, DR1, DR2 = u32(PAL.swiatlo), u32(PAL.czer), u32(PAL.fioletc) -- kolory: zalany plaster, droga pierwszego i drugiego roju
local BOK, PSZ = 3, { PAL.zloto, PAL.latarnia, PAL.blyskj } -- od środka plastra do krawędzi
-- plastry na podłodze areny (dx, dy liczone od jej środka): środek najbliższego i jak daleko do krawędzi (0..BOK)
function Bo.plaster(dx, dy)
	local h = BOK * sqrt(3) local X, Y, D = 0, 0, 1e9
	local r0 = floor(dy / h + .5)
	for r = r0 - 1, r0 + 1 do
		local c = floor((dx - r * BOK) / (2 * BOK) + .5) local x, y = c * 2 * BOK + r * BOK, r * h
		local d = (dx - x) ^ 2 + (dy - y) ^ 2 if d < D then X, Y, D = x, y, d end
	end
	local a, b = dx - X, dy - Y
	return X, Y, max(abs(a), abs(a * .5 + b * .866), abs(a * .5 - b * .866))
end

-- ---------- ruch ----------
local ND = { { 1 }, { 1 }, { 1, 2 } } -- ile rojów w fazie
local V = 12.5 -- szybkość roju
local SEKT = { { -30, 0, 30 }, { -30, 0, 30 }, { -30, 0, 30, 15, -15 } }
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local KRO = { PAL.swiatlo, PAL.zloto, PAL.blyskj }
	local A = {}
	Bo.sila, Bo.Be, Bo.kot, Bo.czas = sila, Be, kot, G.czas
	local function miod(w, x, y, ro, dl) Be.kaluza(x, y, ro, dl, { dmg = sila(w, 2, 3), ef = "lep", kolor = MIOD, moc = w.mo }) end
	local function wMiodzie(x, y) for _, k in Be.kal do if k.kolor == MIOD and k.t < k.dl - .2 and (k.x - x) ^ 2 + (k.y - y) ^ 2 < (k.ro - .3) ^ 2 then return true end end return false end
	Bo.wMiodzie = wMiodzie
	-- zwykły atak: żądło kłuje trzy razy w wachlarz co 30 stopni, raz od lewej, raz od prawej
	function A.l1pzad(w, dt, dx, dy, d, fa, p)
		if not p.a then
			obrot(w, G.cel(w, dx, dy), 600 * dt)
			if w.t > .16 then
				p.a, p.q, p.i, w.t = G.cel(w, dx, dy), los(0, 1) < .5 and -1 or 1, 0, 0
				Z.start(w, dojdzie(w.x, w.y, w2(w.x, w.y, p.a, max(-2, min(3, d - 4.4))))) G.dzwiek("g_pszczola", .9, 1.3)
				for i, q in SEKT[fa] do
					local b = p.a + q * p.q
					Be.pas(p.cx, p.cy, b, 7.6, .95, .42 + i * .24, sila(w, 21, 27), w, function(X, Y) p.i = i G.dzwiek("bron", .8, 1.2 + i * .1) G.dzwiek("rzut", .7, 1.2) G.wstrzas(2) local x, y = w2(X, Y, b, 6.4) sypnij(x, y, .5, 5, { PAL.stalj, PAP, PAL.zloto }, 5) end)
				end
			end
			return
		end
		Z.lec(w, w.t / .5, 0)
		local n = SEKT[fa][min(#SEKT[fa], p.i + 1)] w.rot = p.a + n * p.q
		if w.t > .42 + #SEKT[fa] * .24 + .4 then odpocznij(w, .25) end
	end
	-- TANIEC PSZCZÓŁ: wytańcowuje rojowi drogę (ósemki, koniczyny, pętle wokół kotka); rój leci dokładnie po niej, a jej kręci się w głowie
	local function droga(w, nr, fa)
		local x0, y0 = w.x, w.y if nr == 2 then x0, y0 = 2 * kot.x - w.x, 2 * kot.y - w.y end
		local cx, cy = kot.x + G.zx(w, .3), kot.y + G.zy(w, .3)
		local a = math.rad(los(0, 360)) local ca, sa = cos(a), sin(a)
		local l, ks = { { x0, y0 } }, nr == 2 and 1 or fa == 1 and g:NextInteger(1, 2) or fa == 2 and 3 or g:NextInteger(2, 3)
		for i = 0, 90 do
			local t, x, y = i / 90 * 2 * pi, 0, 0
			if ks == 1 then x, y = 8 * sin(t), 5.6 * sin(2 * t) -- ósemka
			elseif ks == 2 then local r = 2.6 + 6 * i / 90 x, y = cos(t * 1.6) * r, sin(t * 1.6) * r -- ślimak
			else local r = 8.4 * sin(1.5 * t) x, y = cos(t * .5) * r, sin(t * .5) * r end -- koniczyna o trzech listkach
			table.insert(l, { cx + x * ca - y * sa, cy + x * sa + y * ca })
		end
		-- na koniec rój wraca do królowej i okrąża ją
		if nr == 1 then for i = 0, 14 do local b = a + i / 14 * 2 * pi table.insert(l, { w.x + cos(b) * 3.4, w.y + sin(b) * 3.4 }) end end
		-- co kawałek jeden punkt
		local s, zap = {}, 0
		for i = 2, #l do
			local p, q = l[i - 1], l[i] local dl = sqrt((q[1] - p[1]) ^ 2 + (q[2] - p[2]) ^ 2) local o = 0
			while zap + dl - o >= 1.3 do o += 1.3 - zap zap = 0 local e = o / dl local x, y = p[1] + (q[1] - p[1]) * e, p[2] + (q[2] - p[2]) * e if not G.wysokie(x, y) then table.insert(s, { x, y }) end end
			zap += dl - o
		end
		return s
	end
	function A.l1ptaniec(w, dt, dx, dy, d, fa, p)
		if not p.dr then p.dr = {} for _, nr in ND[fa] do p.dr[nr] = droga(w, nr, fa) end p.n = 0 G.dzwiek("g_skrzypce", 1, 1.3) end
		local T = 1.7
		p.n += dt / T
		for nr, s in p.dr do
			while (s.i or 0) < #s and (s.i or 0) / #s < p.n do
				s.i = (s.i or 0) + 1 local q = s[s.i]
				Be.strefa(q[1], q[2], .75, max(.3, T + .55 + (nr - 1) * .6 + s.i * 1.3 / V - w.t), 0, w, nil, nr == 1 and DR1 or DR2)
				if s.i % 4 == 0 then G.dzwiek("wezel", .35, 1 + s.i / #s) end
			end
		end
		w.rot += sin(w.t * 9) * 200 * dt
		if w.t > T + .5 then G.dzwiek("g_ul", 1.3, 1) Z.ogl(w, ({ 3.6, 3.4, 3 })[fa]) end
	end
	-- miód zalewa podłogę plaster po plastrze i idzie jej śladem za kotkiem; kto stanie na zalanym, ten się lepi, jej pszczoły też
	function A.l1pplas(w, dt, dx, dy, d, fa, p)
		if not p.w then p.w = {} p.zaj = {} for i = 1, fa > 1 and 2 or 1 do p.w[i] = { n = 0, od = .55 + (i - 1) * .3 } end G.dzwiek("g_slina", 1, .6) end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local ile, co, gotowe = ({ 7, 6, 8 })[fa], ({ .46, .42, .36 })[fa], true
		for i, q in p.w do
			if q.n < ile then
				gotowe = false
				if w.t > q.od + q.n * co then
					q.n += 1
					local X, Y
					if q.n == 1 then
						local bx, by = w2(w.x, w.y, G.cel(w, dx, dy) + (i == 1 and (#p.w > 1 and 50 or 0) or -50), 4) X, Y = Bo.plaster(bx - w.dx, by - w.dy)
					else
						-- sąsiad, z którego najbliżej do kotka i który jeszcze suchy
						local B = 1e9
						for k = 0, 5 do
							local b = k * pi / 3 local x, y = Bo.plaster(q.x + cos(b) * 2 * BOK, q.y + sin(b) * 2 * BOK)
							local e = (x + w.dx - kot.x - G.zx(w, .5)) ^ 2 + (y + w.dy - kot.y - G.zy(w, .5)) ^ 2
							if not p.zaj[floor(x + .5) .. "," .. floor(y + .5)] and not G.wysokie(x + w.dx, y + w.dy) and e < B then B, X, Y = e, x, y end
						end
					end
					if not X then q.n = 99 else
						q.x, q.y = X, Y p.zaj[floor(X + .5) .. "," .. floor(Y + .5)] = true
						Be.strefa(X + w.dx, Y + w.dy, BOK - .1, .8, sila(w, 20, 25), w, function(x, y) G.dzwiek("g_plusk", .8, .7) G.dzwiek("g_babelki", .5, .8) sypnij(x, y, 2.4, 14, KRO, 7) G.wstrzas(1.5) miod(w, x, y, BOK - .1, 7) end, MIOD)
					end
				end
			end
		end
		if gotowe and w.t > ile * co + 1 then odpocznij(w, .2) end
	end
	-- całusy lecą za kotkiem; kto zaprowadzi całusa z powrotem do królowej, ten ją zawstydzi
	function A.l1pcal(w, dt, dx, dy, d, fa, p)
		p.n = p.n or 0
		obrot(w, G.cel(w, dx, dy), 340 * dt)
		if w.t > .5 and not w.bum then
			w.bum = true p.n += 1 G.dzwiek("g_pop", 1, 1.3) G.dzwiek("wezel", .5, 1.8)
			for i = 1, fa > 2 and 2 or 1 do
				local a = w.rot + (fa > 2 and (i * 2 - 3) * 26 or 0) local u, v = G.kier(a) local x, y = w2(w.x, w.y, a, 2)
				Z.poc({ typ = "l1pcalus", x = x, y = y, z = 2, vx = u * 7.6, vy = v * 7.6, dl = 5.4, r = 1, dmg = sila(w, 18, 23), kto = w, goni = 105, ef = "oglusz" })
			end
		end
		if w.t > .95 then if p.n < 1 + fa then dalej(w, "l1pcal") w.t = .1 else odpocznij(w, .3) end end
	end
	-- wołanie gwardii
	function A.l1pgwar(w, dt, dx, dy, d, fa, p)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.t > .45 and not w.bum then
			w.bum = true G.dzwiek("g_gong", .7, 1.5) G.dzwiek("g_pszczola", 1.2, .8)
			for i = 1, 1 + fa - #Z.slugi(w) do
				local x, y = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot + i * 100 - 150, 4))
				local v = N.przywolaj(w, 1, "l1ptruten")
				if v then v.x, v.y, v.rot = x, y, w.rot v.odp = .6 + i * .7 sypnij(x, y, .6, 8, PSZ, 5) end
			end
		end
		if w.t > 1.1 then odpocznij(w) end
	end
	-- walc: sunie dookoła kotka i zostawia za sobą miód, a kiedy koło się zamknie, wpada z rozmachem w środek
	function A.l1pwalc(w, dt, dx, dy, d, fa, p)
		if not p.a then
			p.cx, p.cy, p.a, p.q, p.s = kot.x, kot.y, G.kat(w.x - kot.x, w.y - kot.y), los(0, 1) < .5 and -1 or 1, 0 p.a0 = p.a G.dzwiek("g_skrzypce", 1, .9)
			p.x0, p.y0 = w.x, w.y
		end
		local T = fa > 2 and 2.1 or 2.5
		if w.t < .45 then local X, Y = dojdzie(p.cx, p.cy, w2(p.cx, p.cy, p.a, 6.4)) local e = w.t / .45 w.x, w.y = p.x0 + (X - p.x0) * e, p.y0 + (Y - p.y0) * e return end
		local e = (w.t - .45) / T
		p.a = p.a0 + p.q * 360 * min(1, e)
		w.x, w.y = dojdzie(p.cx, p.cy, w2(p.cx, p.cy, p.a, 6.4)) w.z = abs(sin(w.t * 4)) * .5
		if e > p.s / 11 and p.s < 11 then p.s += 1 miod(w, w.x, w.y, 1.75, T + 2.8 - w.t + p.s * .1) G.dzwiek("g_slina", .4, 1.2) sypnij(w.x, w.y, .8, 4, KRO, 4) if p.s % 3 == 1 then G.dzwiek("wezel", .6, .8) else G.dzwiek("wezel", .35, 1.2) end end
		if d < 2.4 and (p.boli or 0) < w.t then p.boli = w.t + .8 G.boli(sila(w, 20, 25), dx / max(.1, d), dy / max(.1, d), 9, w) end
		if e >= 1 then w.z = 0 w.p = { cx = p.cx, cy = p.cy, x0 = w.x, y0 = w.y } dalej(w, "l1pwalcu") end
	end
	function A.l1pwalcu(w, dt, dx, dy, d, fa, p)
		if not w.bum then
			w.bum = true
			Be.strefa(p.cx, p.cy, 4.6, .85, sila(w, 30, 36), w, function(X, Y) G.dzwiek("wielkie", 1, .9) G.dzwiek("g_plusk", 1, .6) G.wstrzas(7) sypnij(X, Y, 3.6, 30, KRO, 9) if fa > 2 then N.odlamki(w, 10, los(0, 1), sila(w, 14, 18), 9) end end)
		end
		Z.lec(w, w.t / .85, 4)
		if w.t >= .85 then w.z = 0 end
		if w.t > 1.5 then odpocznij(w, .4) end
	end
	Bo.RU.l1pkrol = Z.boss({
		A = A, v = 5, stop = 4.8, nie = { oglusz = true, l1pwalc = true, l1pwalcu = true },
		-- całus, który trafi w królową
		tik = function(w, dt, dx, dy, d, fa)
			w.wst = max(0, (w.wst or 0) - dt)
			for i = #poc, 1, -1 do local p = poc[i]
				if p.typ == "l1pcalus" and p.t > 1.1 and p.kto == w and w.z < 1.5 and (p.x - w.x) ^ 2 + (p.y - w.y) ^ 2 < 4 then
					table.remove(poc, i) sypnij(w.x, w.y, 1.4, 16, { PAL.czerj, PAL.roz, PAP }, 7) G.dzwiek("g_pop", 1, .9)
					if w.wst <= 0 and w.stan ~= "oglusz" and w.stan ~= "l1ptaniec" and w.stan ~= "ryczy" then w.wst = 14 w.p = {} Z.ogl(w, 2.6) end
				end
			end
		end,
		po = { [2] = "l1pwalc", [3] = "l1ptaniec" }, ryk = function(w) G.dzwiek("g_pszczola", 1.5, .6) end,
		L = { { "l1pzad", 0, 8.5, 6 }, { "l1ptaniec", 0, 40, 9, 1, 19, 5 }, { "l1pplas", 3, 40, 4, 1, 9, 0 }, { "l1pcal", 4, 40, 4 }, { "l1pgwar", 0, 40, 3, 1, 22, 9 }, { "l1pwalc", 0, 40, 5, 2, 15 } },
	})
	-- halabardnik: leci w szyku obok kotka, mierzy, pikuje halabardą w zaznaczone miejsce i nie może jej potem wyrwać; w miodzie grzęźnie na dłużej
	function Bo.RU.l1ptruten(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l1pcelu" then
			w.z += (3 - w.z) * min(1, dt * 7) obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.t > .42 then
				w.p = {} Z.start(w, dojdzie(w.x, w.y, kot.x + G.zx(w, .45), kot.y + G.zy(w, .45))) w.rot = G.kat(w.p.cx - w.x, w.p.cy - w.y)
				Be.strefa(w.p.cx, w.p.cy, 1.5, .56, sila(w, 15, 20), w, function(X, Y) sypnij(X, Y, .9, 7, N.ZIEM, 5) G.dzwiek("rzdeska", .7, 1.3) G.dzwiek("uderzenie", .5, 1.4) end) nowyStan(w, "l1ppiku")
			end
		elseif w.stan == "l1ppiku" then
			local p = w.p local e = min(1, w.t / .54) if not p.x0 then nowyStan(w, "stoi") w.z = 0 return end
			w.x, w.y, w.z = p.x0 + (p.cx - p.x0) * e, p.y0 + (p.cy - p.y0) * e, 3 * (1 - e * e * e)
			if e >= 1 then w.z = 0 w.klej = wMiodzie(w.x, w.y) or nil nowyStan(w, "l1pwbity") end
		elseif w.stan == "l1pwbity" then
			if wMiodzie(w.x, w.y) then w.klej = true end
			if w.t > (w.klej and 4 or 1.5) then w.klej = nil nowyStan(w, "stoi") w.odp = los(1, 1.8) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, 1)) - dt) w.z += (.6 + sin(w.faza * .5) * .2 - w.z) * min(1, dt * 5) w.faza += dt * 10
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.odp <= 0 and d < 9 then nowyStan(w, "l1pcelu") G.dzwiek("g_pszczola", .5, 1.6) return end
			-- trzyma się z boku kotka, każdy po swojej stronie
			w.bok = w.bok or (los(0, 1) < .5 and -1 or 1)
			if d > 6.4 then w.stan = "idzie" gonKota(w, dx, dy, 6, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 5, dt) else w.stan = "idzie" gonKota(w, -dy * w.bok, dx * w.bok, 3.4, dt) end
		else w.z = max(0, w.z - dt * 3) return true end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local sk = floor(czas * 22) % 4 -- skrzydła
	if w.typ == "l1ptruten" then
		local f = st == "l1pcelu" and 4 + floor(t * 14) % 2 or st == "l1ppiku" and 6 or st == "l1pwbity" and (Bo.wMiodzie(w.x, w.y) and 7 or 9) + floor(t * 7) % 2 or sk
		return duszek(`l1ptruten{r}{f}`, Bo.truten, r * 22.5, f)
	end
	local an, f = "stoi", floor(czas * 4) % 4
	if st == "idzie" then an = "idzie"
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "pada" then return duszek(`l1pkrolpada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l1pzad" then an, f = "kluje", 0 for i = 1, #SEKT[fa] do if t > .42 + i * .24 and t < .42 + i * .24 + .13 then f = 1 end end
	elseif st == "l1ptaniec" then an, f = "tanczy", floor(t * 10) % 8
	elseif st == "l1pplas" then an = "miod"
	elseif st == "l1pcal" then an, f = "calus", t < .5 and 0 or 1
	elseif st == "l1pgwar" then an = "rozkaz"
	elseif st == "l1pwalc" or st == "l1pwalcu" and t < .85 then an, f = "walc", floor(t * 11) % 8
	elseif st == "l1pwalcu" then an, f = "siedzi", 1
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 sk = 0 end
	return duszek(`l1pkrol{an}{r}{f}{fa}{sk}`, Bo.krolowa, r * 22.5, an, f, fa, sk)
end
-- ---------- rój: każdy gracz prowadzi go u siebie po punktach, które wytańcowała królowa ----------
local pat, drogi, boli = W.patrz("l1pkrol"), {}, 0
local OGON, ODST = 8, .1 -- z ilu kup pszczół jest rój i co ile sekund leci następna
function Bo.czysc() Bo.w = nil table.clear(drogi) end
local function gdzie(d, T)
	local n = #d
	if T <= d[1].T then return d[1].x, d[1].y, 0 end
	if T >= d[n].T then return nil end
	while (d.k or 1) > 1 and d[d.k].T > T do d.k -= 1 end
	local k = d.k or 1 while d[k + 1].T < T do k += 1 end d.k = k
	local a, b = d[k], d[k + 1] local e = (T - a.T) / max(.001, b.T - a.T)
	return a.x + (b.x - a.x) * e, a.y + (b.y - a.y) * e, math.deg(math.atan2(b.y - a.y, b.x - a.x))
end
function Bo.krok(wrogowie, G)
	local s = pat(wrogowie) local w = s.w
	Bo.w = w
	if not w or w.hp <= 0 then table.clear(drogi) return end
	local Be, kot, czas = Bo.Be, Bo.kot, G.czas()
	for _, q in Be.strefy do
		if (q.kolor == DR1 or q.kolor == DR2) and not q.ks and not q.zn then
			q.zn = true local nr = q.kolor == DR1 and 1 or 2
			local d = drogi[nr] if not d or d.kon then d = { st = {} } drogi[nr] = d end
			table.insert(d, { x = q.x, y = q.y, T = czas + q.dl - q.t })
		end
	end
	for nr, d in drogi do
		if #d > 4 and czas > d[#d].T + OGON * ODST then d.kon = true drogi[nr] = nil
		elseif #d > 4 then
			for j = 1, OGON do
				if not d.st[j] and czas - (j - 1) * ODST > d[1].T then
					local x, y = gdzie(d, czas - (j - 1) * ODST)
					if x then
						if kot.hp > 0 and kot.niet <= 0 and kot.zz < 1.4 and boli < czas and (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < 1.1 then boli = czas + .7 local a, b = gdzie(d, czas - (j - 1) * ODST + .1) a, b = (a or x) - x, (b or y) - y local e = max(.1, sqrt(a * a + b * b)) G.boli(Bo.sila(w, 26, 32), a / e, b / e, 9, w) end
						if Bo.wMiodzie(x, y) then d.mi = d.mi or {} d.mi[j] = (d.mi[j] or 0) + 1 if d.mi[j] > 5 then d.st[j] = true for _ = 1, 5 do G.kostka(x, y, .6, PSZ[g:NextInteger(1, 3)], 5) end G.dzwiek("g_slina", .5, 1.7) end end
					end
				end
			end
		end
	end
	if s.nowy then
		if s.st == "l1ptaniec" then W.baner("BEE DANCE!", "the swarm will fly that way", PAL.zloto)
		elseif s.st == "l1pgwar" then W.baner("GUARDS!", nil, PAL.czerj)
		elseif s.st == "oglusz" and s.byl ~= "l1ptaniec" then W.baner("OH MY!", "she kissed herself", PAL.roz) end
	end
end
function Bo.duszki(dodaj, duszek, czas)
	for _, d in drogi do
		if #d > 0 then
			for j = 1, OGON do
				if not d.st[j] then
					local T = Bo.czas() - (j - 1) * ODST local x, y, a = gdzie(d, T)
					if x then
						local f = floor(czas * 20 + j) % 2
						-- przed startem kłębią się nad pierwszym punktem
						if T <= d[1].T then local b = czas * 7 + j * 2.2 x, y = x + cos(b) * 1.5, y + sin(b) * 1.5 a = math.deg(b) + 90 end
						local k = floor(((a + 90) % 360) / 22.5 + .5) % 16
						dodaj(duszek("bel1proj" .. k * 2 + f, Bo.POC.l1proj, k * 2 + f), { x = x + sin(j * 2.4 + czas * 9) * .35, y = y + cos(j * 1.7 + czas * 8) * .35 }, .9 + sin(j * 3 + czas * 11) * .4)
					end
				end
			end
		end
	end
end
-- na ziemi: droga roju łączona kreskami i strzałki, zalane plastry dostają sześć boków
function Bo.podloga(ekran, O)
	if not Bo.w then return end
	for nr, d in drogi do
		local k = nr == 1 and DR1 or DR2
		for i = 2, #d do local a, b = d[i - 1], d[i] if (a.x - b.x) ^ 2 + (a.y - b.y) ^ 2 < 9 and b.T > Bo.czas() then local X, Y = ekran(a.x, a.y) local X1, Y1 = ekran(b.x, b.y) O.rysa(X, Y, X1, Y1, 3, k) end end
	end
	local cR, h = O.c(PAL.skora), BOK * 2 / sqrt(3)
	for _, q in Bo.Be.kal do
		if q.kolor == MIOD and q.ro > 2.5 then
			local X0, Y0 for i = 0, 6 do local a = pi / 6 + i * pi / 3 local X, Y = ekran(q.x + cos(a) * h, q.y + sin(a) * h) if X0 then O.rysa(X0, Y0, X, Y, 4, cR) O.rysa(X0, Y0, X, Y, 2, MIOD) end X0, Y0 = X, Y end
		end
	end
end
function Bo.pocisk(p) p.fr = p.typ == "l1pcalus" and function(q) return floor(q.t * 7) % 2 end or function() return 0 end end
Bo.POCISKI = { "l1pcalus", "l1pkropla" }

-- ---------- wejście na arenę ----------
-- dwóch halabardników staje na baczność, królowa zjeżdża z góry z wachlarzem, macha od niechcenia, po czym posyła rój
Bo.SCENKA = { dl = 4.4, im = 2.7, f = function(w, t, N)
	local G = N.G
	w.rot, w.stan, w.x, w.y = 45, "scena", w.dx, w.dy
	if N.raz("gwar") then
		G.dzwiek("g_pszczola", 1, 1.2)
		for q = -1, 1, 2 do table.insert(G.poc(), { wy = true, typ = "l1ptrut", x = w.x + q * 3 - 1, y = w.y + q * 3 + 1, z = 0, t = 0, dl = 4.3, stoi = true, fr = function(p) return 2 * 16 + (p.t > .5 and p.t < 1.6 and 4 or 0) + floor(p.t * 20) % (p.t > .5 and p.t < 1.6 and 2 or 4) end }) end
	end
	w.z = t < 1.5 and 11 * (1 - t / 1.5) ^ 2 or 0
	if t < 1.5 then w.an, w.fr = "siedzi", 1
	elseif t < 2.1 then w.an, w.fr = "calus", t < 1.8 and 0 or 1 if N.raz("oto") then G.dzwiek("g_gong", .8, 1.5) G.wstrzas(2) N.pyl(w.x, w.y, 2, 16, PSZ, 6) end if t > 1.8 and N.raz("cal") then G.dzwiek("g_pop", 1, 1.3) end
	elseif t < 2.6 then w.an, w.fr = "stoi", floor(t * 6) % 4
	else w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_pszczola", 1.5, .6) G.dzwiek("g_ul", 1.3, .8) G.wstrzas(8) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2, 26, PSZ, 9) end if N.raz("s" .. floor(t * 6)) then N.pyl(w.x, w.y, 1.4, 5, PSZ, 6, 5) end end
end }
-- ---------- pokonana ----------
-- wiruje coraz wolniej, siada w rozlanej sukni, przykłada dłoń do czoła i mdleje; z korony wychodzi mała pszczółka i odlatuje
Bo.PADA = { dl = 4.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.x, w.y, w.an = "scena", 45, w.sx, w.sy, "pada"
	w.z = t < 1.1 and sin(t / 1.1 * pi) * 1.6 or 0
	w.fr = t < 1.1 and floor(t * (9 - t * 4)) % 4 or t < 1.7 and 4 or t < 2.05 and 5 or t < 2.5 and 6 or t < 3 and 7 or t < 3.45 and 8 or 7
	if N.raz("au") then G.dzwiek("g_pszczola", 1.3, .7) end
	if t > 1.1 and N.raz("siad") then G.dzwiek("g_plusk", 1, .7) G.dzwiek("cialo", .9, .9) G.wstrzas(5) N.pyl(w.x, w.y, 2.6, 26, { PAL.swiatlo, PAL.zloto, PAP }, 8) end
	if t > 1.7 and N.raz("ach") then G.dzwiek("g_wdech", 1, 1.5) end
	if t > 2.05 and N.raz("bec") then G.dzwiek("cialo", 1, 1) G.wstrzas(3) G.dzwiek("rzmetal", .7, 1.5) N.pyl(w.x + 1, w.y - 1, 1.2, 12, { PAL.zloto, PAL.blyskj }, 6) end
	if t > 3 and N.raz("mala") then G.dzwiek("g_pop", .8, 1.7) end
	if t > 3.45 and N.raz("leci") then G.dzwiek("g_pszczola", .6, 2) table.insert(G.poc(), { wy = true, typ = "l1proj", x = w.x + 1.6, y = w.y - 1.9, z = 1.6, X0 = w.x + 1.6, Y0 = w.y - 1.9, X = w.x + 7, Y = w.y + 2, t = 0, dl = 1.1, fr = function(q) return 8 + floor(q.t * 20) % 2 end }) end
end }
return Bo
