--!native
--!optimize 2
-- Grzybowy jar, część trzecia: rzeczy krainy (skrzynie, kratę, ukryty mur, kociołek, ołtarzyk, schowki, drogowskaz) i kot z zadaniem. Dokłada je Las4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local C4 = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, TRZ, BL, BF, MAG, KAP = PAL.tusz, PAL.papier, PAL.l4trz, PAL.l4blask, PAL.l4blaskf, PAL.l4mag, PAL.l4kap
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- mały grzybek: r = szerokość kapelusza, h = wysokość nóżki
local function grz(o, x, y, z, r, h, c, cj, gl) o:m(x, y, z, r * .3, r * .3, h, TRZ) kr(o, x, y, z + h - .5, r * .82, .6, gl or BF) kr(o, x, y, z + h, r, r * .28, c) kr(o, x, y, z + h + r * .26, r * .62, r * .2, cj or c) o:m(x - r * .16, y - r * .16, z + h + r * .44, r * .16, r * .16, r * .06, PAP) end

-- skrzynia z grzyba: kapelusz jest wiekiem. e = uchylenie 0..4, uk = ukryta (turkusowa), zl = po wiedźmie
function C4.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.25)
	local a, b, c, cj = zl and PAL.drzewo7 or PAL.pien, zl and PAL.korona or PAL.wrogj, zl and MAG or uk and PAL.oslonac or KAP, zl and PAL.chaosj or uk and PAL.oslona or PAL.fiolet
	o:m(0, 0, 0, 15, 10, 7, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2, 10.8, 7.2, b) end o:m(0, 0, 0, 15.6, 10.6, 1.4, b)
	for q = -1, 1, 2 do grz(o, q * 8.6, 3.4, 0, 3.4, 2.6 + q * .8, uk and MAG or PAL.oslonac, nil, uk and BF or BL) end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, -.2, 14.6, 9.6, .8, uk and BL or BF) w:m(0, -5, .6, 17.4, 12, 1.8, c) w:m(0, -5, 2.3, 14.4, 9.6, 1.5, c) w:m(0, -5, 3.7, 9.6, 6, 1.1, cj)
	for _, q in { { -5.4, -8.4, 2.3 }, { 5, -8.8, 2.3 }, { -2, -3.4, 4.8 }, { 5.6, -2.4, 3.7 }, { 1.2, -7.2, 3.7 } } do w:m(q[1], q[2], q[3], 2.2, 2.2, .6, PAP) end
	w:m(0, -11.2, -1.8, 3, .9, 3.6, zl and PAP or PAL.zloto) w:m(0, -11.7, -.6, 1, .4, 1.3, INK)
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę zarasta korzeniami i świecącymi grzybami; e = wysokość 0..6
function C4.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .8, PAL.wrog) o:m(0, 0, .8, 3.2, 9, .4, PAL.l4turc)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.2
	for i = -1, 1 do
		for z = 0, h, 3.6 do local n = z // 3.6 o:m(((n + i) % 2) * 1.6 - .8, i * 3.2 + (n % 3 - 1) * .5, 1 + z, 2.4, 2.7, 4, (n + i) % 3 == 0 and PAL.fioletc or (n + i) % 3 == 1 and PAL.wrogj or PAL.wrog) end
		o:m(0, i * 3.2, h + 2, 1.5, 1.5, 2.6, TRZ)
	end
	-- na korzeniach rosną huby i małe lampki
	for z = 4, h, 5 do local q = floor(z) % 2 == 0 and 1 or -1 kr(o, q * 1.9, (z % 6) - 3, z, 3.4, 1, q > 0 and MAG or PAL.oslonac) o:m(q * 1.9, (z % 6) - 3, z - .5, 2, 2, .5, q > 0 and BF or BL) end
	if sr ~= false and e > 3 then grz(o, 0, 0, h + 4, 5.4, 1.6, KAP, PAL.fiolet, BL) end
	return R.duszek(o, { prog = .5 })
end
-- ukryte przejście: głazy porośnięte hubami, w szparach świeci; u = ile razy oberwały
function C4.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
			local y, z = -15 + i * 10 + (w % 2) * 5, w * 7.4
			o:m((w + i) % 2 - .5, y, z, 13, 10, 7.6, (w + i) % 3 == 0 and PAL.popielp or PAL.l4zie)
			if (w * 2 + i) % 3 == 0 then o:m((w + i) % 2 - .5, y, z + 7.6, 9, 7, 1, PAL.oslonac) end
			if (w + i) % 2 == 0 then for q = -1, 1, 2 do o:m(q * 7.4, y + 1, z + 3, 3, 5, 1, i % 2 == 0 and MAG or KAP) o:m(q * 7.2, y + 1, z + 2.6, 2.2, 4, .5, BF) end end
		end
	end end
	for _, q in { { -10, 6 }, { -.4, 12 }, { 4.8, 3 }, { 10, 11 } } do for s = -1, 1, 2 do o:m(s * 6.9, q[1], q[2], .5, 1.1, 5, INK) o:m(s * 7.1, q[1], q[2] + .8, .4, .6, 3.4, BL) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- co pęka pod kotkiem: 1 = kępka grzybków, 2 = kryształki, 3 = stara purchawka
C4.RUP = { 1, 1, 2, 3, 1 }
C4.RUPKOL = { { MAG, BF, TRZ }, { BL, PAL.oslonac, PAP }, { PAP, PAL.fioletj, PAL.szlamj } }
function C4.rupiec(typ, f)
	local o = R.model(f * 37, 1.05)
	if typ == 1 then
		local A = ({ { MAG, PAL.chaosj, BF }, { PAL.oslonac, PAL.oslona, BL }, { KAP, PAL.fiolet, BF } })[f]
		grz(o, 0, 0, 0, 10, 7, A[1], A[2], A[3]) grz(o, 5.4, -2, 0, 6.4, 3.4, A[1], A[2], A[3]) grz(o, -4.6, 3.6, 0, 5.4, 4.4, A[1], A[2], A[3]) grz(o, -4.4, -4, 0, 4, 1.8, A[1], A[2], A[3])
	elseif typ == 2 then
		kr(o, 0, 0, 0, 11, 1.6, PAL.l4zie)
		for i, q in { { 0, 0, 11, 0, 4 }, { 3.6, -1, 7.4, 20, 9 }, { -3.4, .6, 8, -18, -6 }, { .4, 3.6, 6, 4, -20 }, { -1, -3.6, 5, -6, 22 } } do local k = o:at(q[1] * .1, q[2] * .1, .1, i * 30, 1, q[5], q[4]) k:m(0, 0, 0, 3, 3, q[3], i % 2 == f % 2 and PAL.oslonac or PAL.oslona) k:m(0, 0, q[3], 1.8, 1.8, 1.4, BL) end
	else
		kr(o, 0, 0, 0, 9, 2, PAL.fioletj) kr(o, 0, 0, 1.6, 11.6, 5.4, PAP) kr(o, 0, 0, 6.8, 8.6, 1.6, PAP) kr(o, .6, 0, 8.2, 4, .8, PAL.fioletj) kr(o, .6, 0, 8.8, 2.4, .3, INK) for i = 0, 4 do local a = i * 1.26 + f o:m(cos(a) * 4, sin(a) * 4, 7, 1.7, 1.7, .8, PAL.fioletj) end
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia jako kociołek z pokrywką: stan 0 = zamknięty, 1 = trwa walka (kipi i patrzy), 2..5 = otwiera się; f = klatka 0..3
function C4.strongbox(stan, f)
	local o = R.model(0, 1.8)
	local A, J, w1 = PAL.latarnia, PAL.mrokj, stan == 1
	for i = 0, 4 do local a = i * 1.26 + .4 o:m(cos(a) * 7.4, sin(a) * 6.6, 0, 4, 4, 2.4 + i % 2, i % 2 == 0 and PAL.popielp or PAL.l4zie) end
	kr(o, 0, 0, 1, 9, 1.6, w1 and (f % 2 == 0 and BL or PAL.szlamj) or INK)
	-- brzuch: wąski dół, szeroki środek, szyjka i złota obręcz
	kr(o, 0, 0, 2.2, 10.4, 1.6, A) kr(o, 0, 0, 3.6, 14.6, 1.8, A) kr(o, 0, 0, 5.2, 17.4, 3.4, A) kr(o, 0, 0, 8.4, 15, 1.6, A) kr(o, 0, 0, 9.8, 12.4, 1.2, A) kr(o, 0, 0, 10.8, 15.4, 1.4, PAL.zlotoc)
	for q = -1, 1, 2 do o:m(q * 9.2, 0, 7.4, 1.6, 4.4, 1.3, PAL.zlotoc) o:m(q * 9.8, -1.7, 4.6, 1, 1, 3, PAL.zlotoc) o:m(q * 9.8, 1.7, 4.6, 1, 1, 3, PAL.zlotoc) o:m(q * 9.8, 0, 4, 1, 4.4, 1, PAL.zlotoc) o:m(q * 2.7, -8.6, w1 and 5.4 or 6.4, 3, .6, w1 and 3 or 1, INK) if w1 then o:m(q * 2.7, -8.9, 5.8, 2, .4, 2, f % 2 == 0 and BL or PAL.zielj) end end -- oczy otwiera dopiero w walce
	for q = -1, 1 do o:m(q * 1.2, -8.6, q == 0 and 4.2 or 4.7, 1.3, .6, .8, INK) end
	if stan > 1 then kr(o, 0, 0, 11.8, 12.6, .6, PAL.zloto) for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 3.4, sin(a) * 3.4, 12.2, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	-- pokrywka z kocimi uszami i grzybkiem zamiast gałki
	local w = o:at(0, .7, 1.2 + (w1 and f % 2 * .06 or 0), w1 and (f - 1.5) * 1.4 or 0, 1, max(0, stan - 1) * -24)
	kr(w, 0, -7, 0, 15, 1.4, J) kr(w, 0, -7, 1.3, 11, 1.4, A) for q = -1, 1, 2 do w:m(q * 4.8, -7, 1.3, 3.2, 2.6, 2.8, A) w:m(q * 4.8, -7, 4, 1.8, 1.6, 1.6, A) w:m(q * 4.8, -8.4, 1.8, 1.6, .4, 1.8, PAL.roz) end grz(w, 0, -7, 2.4, 5.4, 1.6, MAG, PAL.chaosj, BF)
	if w1 then for i = 0, 2 do local a = i * 2.1 + f o:m(cos(a) * 7.6, sin(a) * 7.6, 9 - (f + i) % 4 * 1.4, 2, 2, 2.4, i % 2 == 0 and PAL.szlamj or PAL.zielj) end end
	return R.duszek(o, { prog = .5 })
end
-- koci ołtarzyk z ośćmi na pniu olbrzymiego grzyba: stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function C4.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 20, 1.6, PAL.wrog) kr(o, 0, 0, 1.4, 14, 7, TRZ) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 6.4, sin(a) * 6.4, 1.4, 1.2, 1.2, 6.4, PAL.l4zie) end
	kr(o, 0, 0, 7.8, 17, .8, stan == 2 and PAL.fioletc or BF) kr(o, 0, 0, 8.4, 19.4, 2, KAP) for i = 0, 5 do local a = i * pi / 3 + .2 o:m(cos(a) * 8.6, sin(a) * 8.6, 9.4, 1.8, 1.8, 1.2, PAP) end
	-- świecące grzybki zamiast świec
	for q = -1, 1, 2 do local c = stan == 1 and PAL.czer or stan == 0 and PAL.oslona or PAL.mrokj grz(o, q * 6.8, 2.4, 10.4, 4.4, 4 + (stan == 1 and (f + (q > 0 and 1 or 0)) % 2 or 0), c, nil, stan == 2 and PAL.fioletc or stan == 1 and PAL.zloto or BL) end
	-- rybia ość na talerzu
	kr(o, 0, -2, 10.4, 11, .7, PAL.niebj) o:m(0, -2, 11.1, 9, 1, 1, PAP) for i = -2, 2 do o:m(i * 1.6, -2, 11.1, .7, 4.6 - abs(i) * .6, .8, PAP) end o:m(-5, -2, 11.1, 2.6, 2.6, 1.6, PAP) o:m(-5.4, -3.4, 11.8, .7, .3, .7, INK) o:m(5, -2, 11.1, 1, 4, 1, PAP)
	-- posążek kota z grzybnią na głowie
	local s, e = stan == 1 and PAL.mrokj or PAL.popielp, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.czerj) or stan == 0 and BL or INK
	o:m(0, 4.6, 10.4, 6, 4.4, 6, s) o:m(0, 4, 16, 7.4, 5.6, 5, s) for q = -1, 1, 2 do o:m(q * 2.6, 4, 21, 2, 2, 2.6, s) o:m(q * 1.7, 1, 18, 1.6, .5, 1.6, e) o:m(q * 1.7, 2.2, 10.4, 1.8, 2, 1.6, s) end o:m(0, .9, 17, 1, .4, .7, PAL.roz) grz(o, 0, 4.4, 21, 4.6, 1.4, MAG, PAL.chaosj, BF)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do obozu z lampką z kapelusza
function C4.powrot()
	local o = R.model(20, 1.3)
	kr(o, 0, 0, 0, 7, 1.6, PAL.wrog) o:m(0, 0, 0, 2.8, 2.8, 9, TRZ) o:m(.4, 0, 9, 2.6, 2.6, 14, TRZ) o:m(1, -1.8, 13, 15, 1.4, 5.4, PAL.pien) o:m(9, -1.8, 14, 2.6, 1.4, 3.4, PAL.pien) o:m(1, -1.8, 18.2, 13, 1.6, .8, PAL.oslonac)
	o:m(-1, -2.7, 14, 3, .5, 2, PAL.krem) for i = -1, 1 do o:m(-1 + i * 1.5, -2.7, 16.3, 1, .5, 1, PAL.krem) end
	kr(o, .4, 0, 22.4, 9, .8, BL) kr(o, .4, 0, 23, 11, 2, KAP) kr(o, .4, 0, 24.8, 7, 1.6, KAP) for i = 0, 3 do local a = i * pi / 2 + .4 o:m(.4 + cos(a) * 3.6, sin(a) * 3.6, 24.4, 1.6, 1.6, 1, PAP) end
	grz(o, -4, -2.4, 0, 4.4, 2.4, MAG, PAL.chaosj, BF)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C4.SCHOWKI = {
	{ n = "MUSHROOM BASKET", dz = "karton", rys = function(e)
		local o = R.model(-18, 1.25)
		if e == 0 then
			kr(o, 0, 0, 0, 11, 2, PAL.kartonc) kr(o, 0, 0, 1.8, 13, 2, PAL.karton) kr(o, 0, 0, 3.6, 14.4, 2.2, PAL.kartonc) kr(o, 0, 0, 5.4, 12, .5, INK)
			grz(o, -2.6, 1.4, 4, 6.4, 3, PAL.czerc, PAL.czerc, PAP) grz(o, 3, .6, 4, 5.6, 2.4, PAL.oslonac, PAL.oslona, BL) grz(o, .2, -3, 4, 4.6, 1.8, KAP, PAL.fiolet, BF)
			for q = -1, 1, 2 do o:m(q * 6.6, 0, 5, 1.2, 1.4, 6, PAL.wieko) end o:m(0, 0, 10.6, 14.4, 1.4, 1.3, PAL.wieko)
		else
			local b = o:at(.1, .2, .62, 0, 1, 78) kr(b, 0, 0, -5, 11, 2, PAL.kartonc) kr(b, 0, 0, -3.2, 13, 2, PAL.karton) kr(b, 0, 0, -1.4, 14.4, 2.2, PAL.kartonc) kr(b, 0, 0, .6, 11.6, .4, INK)
			grz(o, -6, -6, 0, 5, 1.6, PAL.czerc, PAL.czerc, PAP) grz(o, 3.6, -8.4, 0, 4.4, 1.6, PAL.oslonac, PAL.oslona, BL) o:m(-1, -7, 0, 2.4, 2.4, .8, PAL.zloto) o:m(1, -9.6, 0, 1.8, 1.8, .6, PAL.zlotoc)
		end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "FRESH MOLEHILL", dz = "grzeb", rys = function(e)
		local o = R.model(14, 1.25)
		if e == 0 then
			kr(o, 0, 0, 0, 16, 2.6, PAL.wrog) kr(o, 0, .4, 2.4, 12.4, 2.6, PAL.wrogj) kr(o, .4, .4, 4.8, 8, 2.2, PAL.wrog) kr(o, .4, .4, 6.8, 4, 1.2, PAL.wrogj)
			-- wbita łopatka z czerwoną rączką
			local l = o:at(.44, -.1, .34, 0, 1, -10, 14) l:m(0, 0, 0, 3.4, 1, 4, PAL.stalj) l:m(0, 0, 3.6, 1.1, 1.1, 7, PAL.pien) l:m(0, 0, 10.4, 4, 1.4, 1.4, PAL.czer)
		else
			for i = 0, 8 do local a = i * .7 o:m(cos(a) * 7, sin(a) * 6.4, 0, 4.6, 4.4, 2 + i % 3, i % 2 == 0 and PAL.wrog or PAL.wrogj) end kr(o, 0, 0, 0, 10, .8, INK) o:m(0, .6, .8, 5, 4, 1.4, PAL.skora) o:m(0, .6, 2.2, 3.4, 2.6, .8, PAL.zloto)
			local l = o:at(-.9, -.8, .06, 40, 1, 90) l:m(0, 0, 0, 3.4, 1, 4, PAL.stalj) l:m(0, 0, 3.6, 1.1, 1.1, 7, PAL.pien) l:m(0, 0, 10.4, 4, 1.4, 1.4, PAL.czer)
		end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "TOADSTOOL PANTRY", dz = "drewno", rys = function(e)
		local o = R.model(8, 1.25)
		kr(o, 0, 0, 0, 10, 1.6, PAL.wrog) kr(o, 0, 0, 1, 9.4, 9.4, TRZ) kr(o, 0, 0, 10, 13, .8, BF) kr(o, 0, 0, 10.6, 16.4, 2.6, MAG) kr(o, 0, 0, 13, 12.4, 2, MAG) kr(o, 0, 0, 14.8, 7, 1.6, PAL.chaosj) for i = 0, 4 do local a = i * 1.26 + .6 o:m(cos(a) * 5.6, sin(a) * 5.6, 13, 2.2, 2.2, .7, PAP) end
		o:m(0, -4.4, 1, 5.6, 1, 7.4, e == 1 and INK or PAL.wieko)
		if e == 0 then for i = -1, 1 do o:m(i * 1.8, -5, 1.4, .4, .3, 6.4, PAL.pien) end o:m(1.7, -5.2, 4, 1, .5, 1, PAL.zloto)
		else local d = o:at(-.28, -.46, .1, -70) d:m(2.8, 0, 0, 5.6, .9, 7.4, PAL.wieko) d:m(4.6, -.6, 3, 1, .5, 1, PAL.zloto) o:m(0, -5, 1, 4.4, .4, 2, PAL.zloto) o:m(-.6, -5.2, 3, 2, .4, 2.6, PAL.szlamj) end
		o:m(3, -4.4, 5.4, 1.4, .8, 1.8, PAL.oknod)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "EMPTY SNAIL SHELL", dz = "puszka", rys = function(e)
		local o = R.model(e == 1 and 20 or -38, 1.25)
		local b = e == 0 and o or o:at(0, .2, .1, 0, 1, 0, 64)
		for i, q in { { 11, 7.6 }, { 7.6, 11 }, { 9.8, 9.8 } } do b:m(0, 0, 5.6 - q[2] / 2, 6 - i * .02, q[1], q[2], PAL.duch) end
		for s = -1, 1, 2 do b:m(s * 3.4, 0, 1.6, 1.4, 8, 8, TRZ) b:m(s * 4.2, 0, 2.8, 1.2, 5.6, 5.6, PAL.duch) b:m(s * 4.8, .2, 4, 1.2, 3.2, 3.2, TRZ) b:m(s * 5.3, .2, 4.8, .8, 1.4, 1.4, MAG) end
		b:m(0, -5.4, .4, 4.6, 1, 4.4, INK) o:m(5, 5, 0, 3, 3, 2, PAL.l4zie) grz(o, -5.6, 4, 0, 4, 2.4, PAL.oslonac, PAL.oslona, BL)
		if e == 1 then o:m(-6, -4, 0, 2.4, 2.4, .8, PAL.zloto) o:m(-3, -7, 0, 2, 2, .7, PAL.zlotoc) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SILK COCOON", dz = "szmata", rys = function(e)
		local o = R.model(-10, 1.25)
		-- kokon wisi na zgiętym patyku
		o:m(-6, 2, 0, 2.2, 2.2, 15, PAL.pien) o:m(-2, 2, 14.4, 10, 2, 2, PAL.pien) kr(o, -6, 2, 0, 7, 1.4, PAL.wrog) o:m(2, 2, 12.4, .8, .8, 2.4, PAP)
		if e == 0 then for i, w in { 3, 6, 7.4, 7, 5, 2.6 } do kr(o, 2, 2, 13 - i * 2, w, 2.1, i % 2 == 0 and PAP or PAL.fioletj) end o:m(2, -1.6, 5.4, 1.4, .5, 3, BF)
		else for i, w in { 3, 6, 6.6 } do kr(o, 2, 2, 13 - i * 2, w, 2.1, i % 2 == 0 and PAP or PAL.fioletj) end o:m(2, 2, 6.6, 4.4, 4.4, .5, INK) for q = -1, 1, 2 do o:at(.2 + q * .3, .2, .64, 0, 1, 0, q * 24):m(0, 0, -4.4, 1, 4, 4.4, PAP) end o:m(2, 0, 0, 3, 3, .9, PAL.zloto) o:m(4.6, 2, 0, 2, 2, .7, PAL.zlotoc) o:m(0, -2, 0, 4, 1, .5, PAP) end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- kot z zadaniem ----------
-- złota trufla, która jeszcze pachnie
local function trufla(f)
	local o = R.model(f * 6, 1.5)
	kr(o, 0, 0, 0, 12, 1, PAL.wrog) kr(o, 0, 0, 1 + f * .4, 7.6, 2, PAL.zlotoc) kr(o, 0, 0, 2.8 + f * .4, 9, 3.2, PAL.zloto) kr(o, 0, 0, 5.8 + f * .4, 6.4, 1.6, PAL.zloto) for i = 0, 6 do local a = i * .9 o:m(cos(a) * 3.8, sin(a) * 3.8, 2.4 + i % 3 * 1.4 + f * .4, 1.7, 1.7, 1.5, i % 2 == 0 and PAL.zlotoc or PAL.blyskj) end
	for q = -1, 1 do o:m(q * 3.4, 0, 10 + (q + f) % 2 * 1.6, .8, .8, 2.4, q == 0 and PAP or PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
C4.trufla = trufla
C4.MOWA = {
	kot = "l4kucharz", n = "CHEF PORCINI",
	nowe = "Bonjour! The moles stole\nmy golden truffle!\nMy ONE. GOOD. TRUFFLE.", ma = "Past the molehills, then\nsouth west. Sniff for gold.\nAnd NO LICKING.", gotowe = "Snif... still perfect!\nPsst: right by the molehills\none mossy wall GLOWS.", koniec = "Her soup is better than mine.\nPlease don't tell her.",
	ile = function() return require(script.Parent.Kampania).st.l4tru and 1 or 0 end, trzeba = 1, zl = 3000, exp = 2600,
	rzecz = { k = "l4tru", tab = "GOLDEN TRUFFLE", n = "TRUFFLE FOUND", m = trufla }, nag = "helms", jak = 4,
}
C4.RADAK = "The moles hid the truffle in their den, south west of the molehills."
-- popielaty kucharz: borowik zamiast czapki, zakręcone wąsy, fartuch i łyżka
C4.KOT = { "l4kucharz", function(fut) return {
	fut = fut("popiel"), stroj = { t = PAP, n = PAL.guzik, b = PAL.skora, szal = PAL.l4mag }, prawa = { m = "lyzka" },
	tulow = function(b) b:m(0, -2.95, -1, 6.8, .5, 7, PAL.papier) for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 1.3, -3.3, 1 + i * 1.9, .9, .4, .9, PAL.zloto) end end b:m(-2, -3.4, -.6, 2, .4, 1.6, PAL.szlamj) end,
	glowa = function(h)
		-- borowik: gruby trzon na czubku głowy i brązowy kapelusz
		kr(h, 0, .3, 10.4, 12.6, 2.2, TRZ) kr(h, 0, .3, 12.4, 17.4, 1, PAL.krem) kr(h, 0, .3, 13.2, 20.4, 2.8, PAL.bury) kr(h, 0, .3, 15.8, 16, 2.4, PAL.bury) kr(h, 0, .3, 18, 9.6, 1.6, PAL.buryb)
		grz(h, 7.4, -4.6, 15.4, 4.6, 1.8, PAL.oslonac, PAL.oslona, BL)
		-- wąsy
		for q = -1, 1, 2 do h:m(q * 2.6, -6.9, 1.4, 4.2, .8, 1.3, PAL.guzik) h:m(q * 5.1, -6.9, 2, 1.3, .8, 1.9, PAL.guzik) end
	end,
} end }
return C4
