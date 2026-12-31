--!native
--!optimize 2
-- TEMPLE OF THE SUN: wygląd potworów wszystkich trzech poziomów (0,1 klocka, przód patrzy na -y). Zachowanie jest w Azt5.luau i Azt5p2.luau.
local PAL = require(script.Parent.Paleta)
local R, W = require(script.Parent.Rysik), require(script.Parent.Azt4m)
local M = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local kr, kula, oko, brew = W.kr, W.kula, W.oko, W.brew
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZC, ZJ, TU, TC, TJ, PER = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuc, PAL.a5tuj, PAL.a5per
local K, KC, KJ, CY, CC, RO, KU, JA, JJ = PAL.aztkam, PAL.aztkamc, PAL.aztkamj, PAL.aztcyn, PAL.aztcync, PAL.aztroz, PAL.aztkuk, PAL.aztjad, PAL.aztjadj
local OB, OC, FI, FC, FJ, RU, RJ = PAL.a5ob, PAL.a5obc, PAL.a5fi, PAL.a5fic, PAL.a5fij, PAL.a5rub, PAL.a5rubj
M.kr, M.kula, M.oko, M.brew = kr, kula, oko, brew
local function krok(f) local a = f / 8 * 2 * pi return sin(a), abs(cos(a)) end
local ODD = { 0, .3, .5, .3 }
M.krok, M.ODD = krok, ODD
-- krążek stojący przodem do -y: z = środek, r = średnica, gr = grubość
local function tar(o, x, y, z, r, gr, k) o:m(x, y, z - r * .25, r, gr, r * .5, k) o:m(x, y, z - r * .5, r * .5, gr, r, k) o:m(x, y, z - r * .4, r * .8, gr, r * .8, k) end
M.tar = tar

-- żółtko w koronie z promieni. an: stoi 4, idzie 8, laduje 3 (promienie się rozchylają), lysy 8 (biega bez promieni, został sam jajeczny kołnierzyk)
function M.jajo(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, prze, ro = 0, 0, 0, 0
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = 4 elseif an == "laduje" then ro, prze = f * 1.1, -6 else s, bob = krok(f) s *= 1.3 prze = 14 end
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 2.3 - .5, max(0, s * q) * 1.8, 2.6, 3.4, 1.4, CY) o:m(q * 1.9, -s * q * 1.3, 1.2 + max(0, s * q), 1.1, 1.1, 2.4, ZC) end
	local b = o:at(0, 0, (8.4 + bob) * .1, 0, 1, prze)
	local lys = an == "lysy"
	if lys then -- białko sterczy nierówno
		for i = 0, 8 do local a = i * pi * 2 / 9 local r = 4.6 + (i * 5 % 3) * .5 b:m(cos(a) * r, .6, sin(a) * r - 1.6, 3.4, 1.6, 3.4, PAP) end tar(b, 0, .4, 0, 9.4, 1.6, PAP)
	else for i = 0, 7 do local a = i * pi / 4 + pi / 8 local r = 5.6 + ro local g = b:at(cos(a) * r * .1, .02, sin(a) * r * .1, 0, 1, 0, 90 - i * 45 - 22.5) g:m(0, 0, -.6, 2.6, 1.4, 1.6, i % 2 == 0 and ZL or CY) g:m(0, 0, 1, 1.7, 1.3, 1.4, i % 2 == 0 and ZJ or ZL) g:m(0, 0, 2.2 + ro * .5, .9, 1.2, 1.2, PER) end tar(b, 0, .3, 0, 10.4, 2, ZC) end
	tar(b, 0, -.2, 0, lys and 7.6 or 9, 3, ZL) tar(b, 0, -1.3, 0, lys and 6 or 7.4, 1.6, ZJ) b:m(-2, -2.2, 1.8, 1.6, .5, 1, PAP)
	for q = -1, 1, 2 do
		if lys then oko(b, q * 1.6, -2.2, -.2, 2.2, 2.6) b:m(q * 3.3, -1.9, 1.6 + f % 3 * .5, .8, .6, 1.2, TJ) else oko(b, q * 1.7, -2.2, -.2, 1.9, an == "laduje" and 2.4 or 1.7) brew(b, q * 1.7, -2.4, 1.7, 2.4, an == "laduje" and -q * 18 or q * 8, ZC) end
		b:m(q * 2.8, -2.2, -1.4, 1.2, .4, .7, RJ)
		-- łapki: łysy trzyma się za głowę
		local r = b:at(q * (lys and .36 or .44), -.04, lys and .06 or -.08, 0, 1, lys and -20 or an == "laduje" and -60 or q * s * 30, q * (lys and -158 or -24)) r:m(0, 0, -3.4, 1.1, 1.1, 3.4, ZC) r:m(0, 0, -4.4, 1.9, 1.9, 1.6, PAP)
	end
	if lys then b:m(0, -2.3, -2.4, 1.8, .5, 1.5, INK) b:m(0, -2.5, -2.4, 1, .4, .6, RJ) else b:m(0, -2.3, -1.4, 2.4, .5, .6, INK) for q = -1, 1, 2 do b:m(q * 1.3, -2.3, -1, .6, .5, .6, INK) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kubek kakao, któremu wszystko się wylewa. an: stoi 4, idzie 8 (chlapie), leci 3 (potyka się i leci na twarz), lezy 2 (leży na boku i macha nogami)
function M.kakao(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, prze, bok, z0 = 0, 0, 0, 0, 0
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = 6 bok = s * 7 elseif an == "leci" then prze = ({ 26, 58, 84 })[f + 1] z0 = ({ 3, 3, 0 })[f + 1] else prze = 84 end
	local lez = an == "lezy" or an == "leci" and f == 2
	if not lez then for q = -1, 1, 2 do local a = an == "leci" and 3 or 0 o:m(q * 2.1, -s * q * 2.3 - .5 + a, max(0, s * q) * 1.8 + z0 * .6, 2.8, 3.6, 1.5, CC) o:m(q * 2.1, -s * q * 1.3 + a, 1.3 + max(0, s * q) + z0 * .6, 1.2, 1.2, 1.8, INK) end end
	local b = o:at(0, lez and .5 or 0, lez and .5 or (2.8 + bob + z0) * .1, 0, 1, prze, bok)
	if lez then for q = -1, 1, 2 do local e = an == "lezy" and (f * 2 - 1) * q * 1.2 or 0 b:m(q * 2.1, e, -2.4, 1.2, 1.2, 2.6, INK) b:m(q * 2.1, e - .6, -3.6, 2.8, 3.4, 1.5, CC) end end
	-- naczynie: malowany kubek na wysokiej stopce, fryz z łapkami
	kr(b, 0, 0, 0, 7.4, 1.2, CC) kr(b, 0, 0, 1, 9, 3.4, PAL.aztglin) kr(b, 0, 0, 4.2, 9.6, 3.2, PER) kr(b, 0, 0, 7.2, 10, 3, PAL.aztglin) kr(b, 0, 0, 10, 10.6, .9, KU)
	for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 4.9, sin(a) * 4.9, 1.8, 1.3, 1.3, 1.3, KU) end for q = -1, 1, 2 do b:m(q * 4.9, 0, 4.8, .5, 2, 2, TU) end
	-- ucho z tyłu, na wierzchu pianka i dwie pianki-uszy
	b:m(0, 5.8, 3, 1.4, 2.4, 1.3, KU) b:m(0, 6.8, 3, 1.4, 1.3, 5, KU) b:m(0, 5.8, 7, 1.4, 2.4, 1.3, KU)
	if an == "lezy" then kr(b, 0, 0, 10.7, 8, .4, INK) else kr(b, 0, 0, 10.7, 8.6, .5, PAL.a5zlc) kr(b, 0, 0, 10.8, 8, .6, PAL.aztpien) for q = -1, 1, 2 do b:at(q * .24, .04, 1.1, 0, 1, 0, q * 16):m(0, 0, 0, 2.6, 2.2, 2.4, PAP) b:m(q * 2.4, -1, 11.4, 1.4, .4, 1.2, RJ) end b:m(0, -2, 11, 1.6, 1.6, .9, PER) end
	if an == "idzie" then for q = -1, 1, 2 do b:m(q * 5.4, -1, 10.4 + (f + q * 2) % 4 * .5, 1.2, 1.2, 1.4, PAL.aztpien) end end
	for q = -1, 1, 2 do
		if an == "lezy" then b:m(q * 1.9, -5, 5.4, 2.2, .5, .6, INK) b:m(q * 1.9, -5, 4.7, .6, .5, 2, INK) else oko(b, q * 1.9, -4.9, 4.8, 2.2, an == "leci" and 3 or 2.2) end
		local r = b:at(q * .5, 0, .74, 0, 1, an == "leci" and -150 or -20 + q * s * 40, q * (an == "leci" and -20 or -30)) r:m(0, 0, -4, 1.2, 1.2, 4, INK) r:m(0, 0, -5, 2.2, 2.2, 1.8, PAP)
	end
	if an == "leci" then b:m(0, -5, 1.8, 3, .5, 2.4, INK) b:m(0, -5.2, 1.8, 1.8, .4, 1, RJ) else b:m(0, -5, 3.4, 2.2, .5, .6, INK) b:m(1.4, -5, 3.8, .7, .5, .6, INK) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- wytworny płaszcz z piór, w środku nikogo nie ma. an: stoi 4, idzie 8 (płynie), strzela 3 (rozkłada poły), goly 2 (bez piór: podszewka w serduszka)
function M.plaszcz(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, prze, ro, goly = 0, 0, 0, 0, an == "goly"
	if an == "stoi" then bob = ODD[f + 1] * 1.6 elseif an == "idzie" then s, bob = krok(f) bob *= 1.4 prze = 14 elseif an == "strzela" then ro, prze = ({ .5, 1, .8 })[f + 1], ({ -10, -4, 12 })[f + 1] else bob = f * .4 end
	local b = o:at(0, 0, (3 + bob) * .1, 0, 1, prze)
	-- poły: rzędy piór od dołu, każdy rząd innej barwy
	if goly then
		for i, q in { { 0, 8.6 }, { 2.6, 7.6 }, { 5, 6.6 } } do b:m(0, .4, q[1], q[2], 5.4, 2.8, PER) end for i, q in { { -2.4, 1.4 }, { 1.8, 3.6 }, { -1, 5.8 }, { 2.8, .8 } } do b:m(q[1] - .5, -2.6, q[2] + .7, .9, .5, .9, RO) b:m(q[1] + .5, -2.6, q[2] + .7, .9, .5, .9, RO) b:m(q[1], -2.6, q[2], 1, .5, 1, RO) end
	else
		for i, k in { TC, CY, TU, KU, JJ } do local w = 11.6 - i * 1.1 + ro * 3 b:m(0, .6, (i - 1) * 1.7, w, 6.4 - i * .4, 2, k) for j = -2, 2 do b:m(j * w * .2 + s * (3 - i) * .3, -2.8 + i * .2, (i - 1) * 1.7 - .9 + abs(j) * .15, w * .15, .8, 1.6, j % 2 == 0 and k or PER) end end
		b:m(0, -2.9 + .3, .4, 2.4 + ro * 2, .6, 7.4, OC)
	end
	b:m(0, .2, 8, 7.4, 5, 1.6, goly and PER or TC) b:m(0, -2.6, 7.8, 1.8, .7, 1.8, ZL) b:m(0, -3, 8.2, .9, .4, 1, RU)
	-- wysoki kołnierz jak pióropusz, w nim ciemność i oczy
	for i = -3, 3 do local g = b:at(i * .11, .14 - abs(i) * .03, .9, 0, 1, 14, i * 13) g:m(0, 0, 0, 1.5, .8, 6.4 - abs(i) * .5, goly and PER or ({ JJ, TU, CY, KU })[abs(i) + 1]) if not goly then g:m(0, -.2, 5 - abs(i) * .5, .9, .7, 1, ZJ) end end
	b:m(0, -.5, 9.4, 5, 3.6, 3.8, OC) for q = -1, 1, 2 do b:m(q * 1.2, -2.5, goly and 11 or 10.8, 1.5, .5, goly and 1.9 or 1.2, ZJ) if goly then b:m(q * 1.2, -2.7, 11.2, .6, .4, 1, INK) else b:at(q * .12, -.27, 1.2, 0, 1, 0, q * 22):m(0, 0, 0, 2, .5, .7, OC) end end
	for q = -1, 1, 2 do -- rękawy: goły zakrywa się nimi
		local r = b:at(q * .4, 0, .86, 0, 1, goly and -58 or an == "strzela" and -30 or -14 + s * q * 16, q * (goly and 34 or -26 - ro * 56)) r:m(0, 0, -4.4, 2.4, 2.6, 4.6, goly and PER or TU) r:m(0, 0, -5.2, 3, 3.2, 1.4, goly and RO or CY) r:m(0, 0, -5.8, 1.8, 1.8, .8, OC) if not goly then for i = -1, 1 do r:m(i, .4, -7 + abs(i) * .4, .8, .6, 2, ({ KU, JJ, TU })[i + 2]) end end
	end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kamienny dzień tygodnia w bardzo złym humorze; n = ile kropek (4 = zaraz weekend). an: stoi 4, skok 4, bum 2 (pręt: piątka), piatek 4 (czapeczka i taniec)
function M.dzien(rot, an, f, n)
	local o = R.model(rot, 1.7)
	local z, w, h, bok, pt = 0, 0, 0, 0, an == "piatek"
	if an == "stoi" then h = ODD[f + 1] * .6 elseif an == "skok" then z = ({ 0, 4, 5, 1.5 })[f + 1] w = ({ .8, -.6, -.4, 0 })[f + 1] h = ({ -1.4, .8, .4, 0 })[f + 1] elseif an == "bum" then w, h = .6, -.8 + f * .5 else z = f % 2 * 1.6 bok = (f - 1.5) * 9 end
	for q = -1, 1, 2 do o:m(q * 2.7, -1 + (pt and q * (f % 2 - .5) * 2 or 0), z, 3.4, 4.4, 1.6, KC) end
	local b = o:at(0, 0, (1.4 + z) * .1, 0, 1, 0, bok)
	b:m(0, 0, 0, 10.6 + w, 6.6, 1.4, KC) b:m(0, 0, 1.2, 11.2 + w, 6.2, 9.4 + h, K) b:m(0, 0, 10 + h, 11.8 + w, 6.8, 1.4, KJ) b:m(0, 0, 11.4 + h, 8.4, 4.8, 1, KC) b:m(0, 0, 12.4 + h, 7.6, 4.2, .5, CY) for i = -1, 1 do b:m(i * 2.3, 0, 12.8 + h, 1.3, 2, .3, i == 0 and ZJ or TU) end b:m(0, -.3, 1.6, 9.8 + w, 6.4, 8.4 + h, KJ) for q = -1, 1, 2 do b:m(q * 5.7, 0, 3, .9, 3.8, 5, an == "bum" and CY or TU) end
	-- tablica z liczbą nad brwiami: kropki albo pręt
	b:m(0, -3.4, 7.6 + h, 8.6, .6, 2.6, CC) if an == "bum" or pt then b:m(0, -3.7, 8.2 + h, 7, .5, 1.3, ZJ) else for i = 1, 4 do b:m((i - 2.5) * 2, -3.7, 8.2 + h, 1.3, .5, 1.3, i <= n and ZJ or OC) end end
	for q = -1, 1, 2 do
		if pt then b:m(q * 2.4, -3.5, 5.4, 2.4, .5, .6, INK) b:m(q * 1.5, -3.5, 4.9, .6, .5, .6, INK) b:m(q * 3.3, -3.5, 4.9, .6, .5, .6, INK) else oko(b, q * 2.4, -3.4, 4.6, 2.6, an == "bum" and 2.6 or 1.6, an == "bum" and ZJ or PAP) brew(b, q * 2.4, -3.8, 6.4 + (an == "bum" and .8 or 0), 3.6, q * -20, KC) b:m(q * 2.4, -3.5, 3.9, 2.2, .4, .5, KC) end
		local r = b:at(q * .58, 0, .7, 0, 1, pt and 0 or -10, q * (pt and (f % 2 == 0 and -150 or -110) or -14)) r:m(0, 0, -3.6, 1.8, 1.8, 3.6, KC) r:m(0, 0, -5, 2.6, 2.6, 2, KJ)
	end
	b:m(0, -4, 3.6, 2.2, 1.2, 1.6, K)
	if pt then b:m(0, -3.6, 1.6, 4.6, .5, 1.8, INK) b:m(0, -3.8, 1.6, 2.6, .4, .8, RJ) local c = b:at(.18, 0, 1.3, 0, 1, 0, 12) for i = 0, 3 do kr(c, 0, 0, i * 1.5, 4.6 - i * 1.1, 1.6, ({ RO, KU, TU, RO })[i + 1]) end c:m(0, 0, 6, 1.6, 1.6, 1.4, PAP)
	else b:m(0, -3.6, 1.9, 5, .5, .7, INK) for q = -1, 1, 2 do b:m(q * 2.6, -3.6, 1.4, .8, .5, .8, INK) end if an == "bum" then b:m(0, -3.7, 1.8, 4.4, .5, 1.6, INK) for q = -1, 1 do b:m(q * 1.4, -3.9, 2.4, 1, .4, .9, PAP) end end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- gniazdo: sterta złota, która ma twarz i wydaje drobne; f = 0..3 jak daleko do następnej monety, z = 2 gdy mocno poobijana
function M.skarb(f, z)
	local o = R.model(45, 1.8) local p = f * .5
	kr(o, 0, 0, 0, 20, 3, ZC) kr(o, 0, 0, 2.4, 17 + p, 3.4, ZL) kr(o, 0, 0, 5.4, 13.6 + p, 3, ZL) kr(o, 0, 0, 8, 9.6 + p, 2.2, ZJ) kr(o, 0, 0, 10, 5.4, 1.4, ZJ)
	for i = 0, 15 do local a = i * 2.4 local r = 5 + i % 3 * 2 kr(o, cos(a) * r, sin(a) * r, ({ 8, 5.6, 2.8 })[i % 3 + 1], 2.6, .9, i % 2 == 0 and ZJ or ZC) end
	-- skarby wystają ze sterty: korona na czubku, kubek i kamienie
	kr(o, 0, 0, 11, 5.6, 1.6, RU) for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 2.4, sin(a) * 2.4, 12.4, 1.2, 1.2, 2.2, ZJ) end o:m(5.8, 1, 6.8, 2.4, 2.4, 3.4, TU) o:m(5.8, 1, 10, 3, 3, .8, ZJ) o:m(-6.4, -.6, 6.6, 2, 2, 2.4, RU) o:m(-5.4, 4, 6.8, 1.4, 1.4, 5, PER) o:m(-5.4, 4, 11, 3, 1.4, 1.2, ZL)
	for q = -1, 1, 2 do oko(o, q * 2.6, -6.6, 6.4, 3, z == 2 and 1.4 or 2.6, PAP) brew(o, q * 2.6, -7, 8.8, 3.6, q * (z == 2 and 18 or -8), ZC) o:m(q * 4.9, -7, 4.6, 1.8, .6, .9, RJ) end
	local u = 1.4 + f * .8 o:m(0, -7.6, 5.4 - u, 5 + f * .4, .7, u, INK) o:m(0, -7.9, 5.4 - u, 3.4, .5, u * .4, RU) if f > 1 then tar(o, 0, -8, 4.4, 2.6 + (f - 2), .8, ZJ) end
	-- tłuste łapki z pierścieniami liczą pieniądze
	for q = -1, 1, 2 do o:m(q * 7, -6, 2.6, 3.4, 3.4, 2.8, ZC) o:m(q * 7, -7.8, 2.8 + (f + (q > 0 and 1 or 0)) % 2 * .7, 2.8, 1.8, 2, ZJ) o:m(q * 7, -7.4, 3, 3.6, .8, 1, q > 0 and TU or RU) end
	if z == 2 then for _, q in { { 9, -4 }, { -9.6, -2 }, { 3, -10.4 } } do kr(o, q[1], q[2], 0, 2.6, .7, ZJ) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- drobniak: moneta na nóżkach. 0-7 biegnie, 8-9 kręci się w powietrzu jak rzucona na szczęście, 10 leży płasko
function M.drobne(rot, f)
	local o = R.model(rot, 1.4)
	if f == 10 then kr(o, 0, 0, 0, 7.6, 1.2, ZC) kr(o, 0, 0, 1, 7, .5, ZL) for q = -1, 1, 2 do o:m(q * 1.4, -.6, 1.5, 1.6, .5, .2, INK) o:m(q * 4.6, 0, 0, 1.6, 1.2, .8, CC) end return R.duszek(o, { prog = .8 }) end
	local s, b = 0, nil
	if f > 7 then b = o:at(0, 0, .5, 0, 1, f == 8 and 50 or -40) else s = sin(f / 8 * 2 * pi) for q = -1, 1, 2 do o:m(q * 1.4, -s * q * 1.8 - .4, max(0, s * q) * 1.6, 1.8, 2.6, 1.2, CC) o:m(q * 1.4, -s * q, 1, .8, .8, 1.6, INK) end b = o:at(0, 0, (5.6 + abs(cos(f / 8 * 2 * pi))) * .1, 0, 1, 8, s * 9) end
	tar(b, 0, 0, 0, 8, 1.6, ZC) tar(b, 0, -.5, 0, 7, 1.4, ZL) tar(b, 0, -.8, 0, 5.4, 1, ZJ)
	for q = -1, 1, 2 do oko(b, q * 1.2, -1.4, -.2, 1.3, 1.5) b:m(q * 2, 0, 3.2, 1.6, 1.2, 1.4, ZL) end b:m(0, -1.4, -1.4, 1.8, .4, .7, INK)
	return R.duszek(o, { prog = .7 })
end
-- wielka maska kotka wyklejana turkusem, która lubi kłapać. an: stoi 4, idzie 8 (kłapie i skacze), rzuca 3 (odchyla się i pluje szczęką), bez 4 (szczęki nie ma: smutek)
function M.czacha(rot, an, f)
	local o = R.model(rot, 1.75)
	local z, uch, prze = 0, 0, 0
	if an == "stoi" then uch = f % 2 * .8 elseif an == "idzie" then local a = f / 8 * pi * 2 z = max(0, sin(a)) * 4 uch = max(0, sin(a)) * 2.4 prze = -cos(a) * 8 elseif an == "rzuca" then prze = ({ -14, -30, 20 })[f + 1] uch = f == 1 and 3.4 or 1 z = f == 2 and 2 or 0 else prze = ({ 0, 4, 8, 4 })[f + 1] end
	local bez = an == "bez" or an == "rzuca" and f == 2
	local b = o:at(0, .1, (bez and .4 or 3 + uch * .5) * .1 + z * .1, 0, 1, prze)
	if not bez then local j = o:at(0, .2, .28 + z * .1, 0, 1, prze + uch * 9) j:m(0, -2, -2.4, 7, 6, 1.8, TC) j:m(0, -2.2, -2.4, 5.4, 6.4, 1.6, PER) for i = -2, 2 do j:m(i * 1.3, -5, -1, .9, .8, abs(i) == 1 and 2 or 1.2, PAP) end for q = -1, 1, 2 do j:m(q * 3.2, -2.4, -1, .8, 4.4, 1, PAP) end j:m(0, -2, -.8, 3, 4, .5, RU) end
	-- mozaika: jasne i ciemne płytki na przemian
	b:m(0, 0, 0, 8.6, 8.6, 7, TU) b:m(0, -.2, 1.4, 9.6, 7.4, 4.8, TU) b:m(0, 0, 6.6, 7.4, 7.2, 1.4, TJ) b:m(0, -4.4, .2, 5.4, 1.6, 3, PER) b:m(0, -4.2, 6, 7.4, .8, 1.2, TJ)
	for i, q in { { -3.4, 6.2, TC }, { 0, 7.2, TJ }, { 3.4, 6.2, TC }, { -4, 2.2, TJ }, { 4, 2.2, TJ }, { -2, 7.4, TU }, { 2, 7.4, TU } } do b:m(q[1], -4.1, q[2] - .6, 1.4, 1, 1.4, q[3]) end for q = -1, 1, 2 do for i = 0, 2 do b:m(q * 4.7, -1.8 + i * 2, 2.6 + i % 2 * 1.6, .6, 1.5, 1.4, i % 2 == 0 and TJ or TC) end end
	for q = -1, 1, 2 do b:m(q * 3, .2, 7.4, 2.6, 2.4, 2, TU) b:m(q * 3, .2, 9.2, 1.4, 1.4, 1.2, TJ) b:m(q * 3, -1.1, 7.6, 1.4, .5, 1.6, RU)
		b:m(q * 2.2, -4.5, 2.8, 2.9, .9, bez and 2 or 3, INK) if bez then b:m(q * 2.2, -5, 2.6, 2.4, .5, .6, TJ) b:m(q * 2.2, -5, 3.2, .9, .4, .9, ZJ) b:m(q * 2.6, -5.2, 1 - f % 2 * .6, .8, .5, 1.2, PAL.oslonaj) else b:m(q * 2.2, -5, 3.6, 1.4, .4, 1.4, ZJ) b:m(q * 2.2, -5.2, 3.8, .6, .4, .8, RU) end end
	b:m(0, -5.4, 2, 1.3, .6, 1, INK) for i = -2, 2 do b:m(i * 1.1, -5.2, -.8, .9, .8, abs(i) == 2 and 1.8 or 1.1, PAP) end kr(b, 0, 0, 7.8, 3, .8, ZL)
	return R.duszek(o, { prog = .5, hatch = true })
end
-- cień z parasolką i ciemnymi okularami. an: stoi 4, idzie 8, rzuca 3 (strząsa cień z parasolki), kryje 2 (chowa się pod nią)
function M.cien(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, prze, r1, pz = 0, 0, 0, 0, 0
	if an == "stoi" then bob = ODD[f + 1] elseif an == "idzie" then s, bob = krok(f) prze = -4 elseif an == "rzuca" then prze = ({ -14, 8, 24 })[f + 1] r1 = ({ -40, 30, 74 })[f + 1] else r1, pz = 34, 1 bob = -1.6 + f * .3 end
	for q = -1, 1, 2 do o:m(q * 1.6, -s * q * 2.6 - .5, max(0, s * q) * 1.4, 2, 3, 1.2, OC) o:m(q * 1.6, -s * q * 1.4, 1 + max(0, s * q), 1.4, 1.4, 3.6, OB) end
	local b = o:at(0, 0, (4.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 5, 3.6, 3, OB) b:m(0, 0, 2.6, 4.2, 3.2, 3, OB) b:m(0, -1.8, .6, 2.6, .5, 4.6, FC) b:m(0, -1.9, 4.6, 2, .6, 1, RO) b:m(0, 2, -.4, 1.1, 1.6, 1.1, OB) b:m(0, 3.4, 0, 1, 2, 1, OB) b:m(0, 4.4, .8, .9, .9, 3.4 + s * .5, OC)
	local h = b:at(0, -.06, .56, 0, 1, -6) h:m(0, 0, 0, 6, 5, 4.8, OB) h:m(0, -2.4, .3, 3, .8, 1.6, FC) for q = -1, 1, 2 do h:m(q * 2.1, .2, 4.6, 1.7, 1.3, 1.9, OB) h:m(q * 2.1, -.5, 4.8, .8, .4, 1, FI) h:m(q * 1.5, -2.7, 2, 2.4, .6, 1.8, INK) h:m(q * 1.5 - .5, -3, 2.9, .7, .3, .6, FJ) end h:m(0, -2.7, 3, 1.2, .6, .6, INK) h:m(0, -2.9, 1.5, .9, .4, .5, RO) h:m(.7, -2.9, .8, 1.8, .3, .4, PAP)
	local l = b:at(-.26, 0, .52, 0, 1, s * 24, 24) l:m(0, 0, -3.8, 1.2, 1.2, 4, OB) l:m(0, 0, -4.6, 1.6, 1.6, 1.4, OC)
	-- parasolka z frędzlami: fiolet i złoto
	local r = b:at(.26, -.06, .52, 0, 1, -100 + r1, -10) r:m(0, 0, -3.8, 1.2, 1.2, 4, OB) r:m(0, 0, -4.8, 1.8, 1.8, 1.6, OC)
	local p = b:at(.34, pz * -.16 - .36 + r1 * -.004, .66 + (pz > 0 and .1 or 0), 0, 1, pz > 0 and 46 or r1 * .8 - 6, pz > 0 and 0 or 8) p:m(0, 0, -3, .7, .7, 13, ZC)
	for i, q in { { 8, 13, FC }, { 9.2, 10.4, FI }, { 10.4, 7, FC }, { 11.6, 3.6, FI } } do kr(p, 0, 0, q[1], q[2], 1.4, q[3]) end for i = 0, 7 do local a = i * pi / 4 p:m(cos(a) * 6, sin(a) * 6, 6.8, 1, 1, 1.6, i % 2 == 0 and ZL or RO) end p:m(0, 0, 13, 1.2, 1.2, 1.6, ZJ)
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- pociski ----------
function M.POC.a5promyk(f) local o = R.model(f * 22.5, 1.1) o:m(0, 0, 0, 2.6, 5, 1.6, ZL) o:m(0, -2.6, .2, 1.6, 3, 1.4, ZJ) o:m(0, 3, .2, 1.6, 2, 1.2, CY) return R.duszek(o, { prog = .9 }) end
-- pióro: 0-15 leci w tę stronę, 16-19 stoi wbite i drży
function M.POC.a5pioro(f)
	local o = f < 16 and R.model(f * 22.5, 1.2) or R.model(40, 1.2) local b = f < 16 and o:at(0, 0, .2, 0, 1, 90) or o:at(0, 0, 0, 0, 1, (f - 17.5) * 5)
	local k, j = ({ TU, CY, JA })[f % 3 + 1], ({ TJ, KU, JJ })[f % 3 + 1] b:m(0, 0, 0, .7, .7, 9, PER) b:m(0, 0, 3, 2.8, .7, 5.6, k) b:m(0, -.1, 4.4, 1.6, .7, 3.6, j) b:m(0, 0, 8.4, 1.4, .7, 1.6, KU) return R.duszek(o, { prog = .6 })
end
function M.POC.a5pianka(f) local o = R.model(f * 45, 1.2) o:m(0, 0, f % 2, 3, 3, 3, PAP) o:m(0, 0, f % 2 + 3, 2.4, 2.4, .5, RJ) return R.duszek(o, { prog = .8 }) end
-- szczęka: 0-7 koziołkuje w locie, 8 leży rozwarta, 9 zatrzaśnięta, 10-11 podryguje w drodze do domu
function M.POC.a5szczeka(f)
	local o = R.model(f < 8 and f * 45 or 30, 1.6) local b = f < 8 and o:at(0, 0, .3, 0, 1, f * 45) or o:at(0, 0, f > 9 and .2 or 0)
	b:m(0, 0, 0, 7, 6.4, 1.6, TC) b:m(0, -.2, .3, 5.4, 6.6, 1.5, PER) for i = -2, 2 do b:m(i * 1.3, -3, 1.6, .9, .8, abs(i) == 1 and 2.2 or 1.3, PAP) end for q = -1, 1, 2 do b:m(q * 3, .4, 1.6, .9, 4.6, 1, PAP) end b:m(0, .4, 1.4, 3.2, 4, .6, RU)
	if f == 9 then b:m(0, 0, 2.8, 7, 6.4, 1.2, TC) end return R.duszek(o, { prog = .6 })
end
-- plama cienia z otwartą paszczą: 0-3 rośnie, 4-5 patrzy, 6-7 kłapie
function M.POC.a5plama(f)
	local o = R.model(45, 1.3) local r = ({ 5, 8, 11, 13, 13.6, 13, 12, 12 })[f + 1] kr(o, 0, 0, 0, r, .8, OC) kr(o, 0, 0, .3, r * .84, .7, OB)
	if f > 3 and f < 6 then for q = -1, 1, 2 do o:m(q * 2.4, -1, 1, 2, .8, 1.4, ZJ) o:m(q * 2.4, -1.4, 1.1, .7, .5, 1.1, RU) end end
	if f > 5 then local z = f == 6 and 9 or 5 for i = -3, 3 do for q = -1, 1, 2 do o:at(i * .18, q * .4, .1, 0, 1, q * (f == 6 and 12 or 40)):m(0, 0, 0, 1.4, 1, z - abs(i), i % 2 == 0 and FJ or OB) end end for q = -1, 1, 2 do o:m(q * 6, 0, 0, 2, 3, z * .7, OB) end end
	return R.duszek(o, { prog = .55 })
end
return M
