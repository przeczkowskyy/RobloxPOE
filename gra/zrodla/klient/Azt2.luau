--!native
--!optimize 2
-- Strefa Azteków, kraina 2: THE SUNKEN CENOTE. Zatopione studnie, wapienne tarasy, pomosty i pływające ogrody. Potwory: SMALL FRY (rybka na nogach ze szpikulcem), POT LUCK (krab w garnku),
-- BLOWFISH & CHIPS (rozdymka), CAPYBARBARIAN (kapibara wojownik), gniazdo TADPOOL (wanna z kijankami), a na poziomie 3 OTTER CHAOS (wydra żonglerka). Boss krainy: QUETZALCATL (Azt2b.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na, Rz = require(script.Parent.Azt1n), require(script.Parent.Azt2c)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local WO, WJ, WC, WA, WAC, WAJ = PAL.a2wod, PAL.a2wodj, PAL.a2wodc, PAL.a2wap, PAL.a2wapc, PAL.a2wapj
local NI, NJ, KO, KC, MA, LIL, LJ = PAL.a2nie, PAL.a2niej, PAL.a2kor, PAL.a2korc, PAL.a2mar, PAL.a2lil, PAL.a2lilj
local kr = Na.kr
L.N, L.MO, L.MAPA, L.WAGA = "THE SUNKEN CENOTE", 7.15, "a2wod", { 12, 3.8 }

-- ---------- rybka na nogach. an: stoi 4, idzie 8, slizg 2 (na brzuchu), klapie 2 (rzuca się na boku), dzga 2 ----------
function L.rybka(rot, an, f)
	local o = R.model(rot, 1.35)
	local prze, bob, bok, w, l1, l2 = 0, 0, 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then local q = f / 8 * 2 * pi bob, l1, l2, bok = abs(sin(q)) * 1.6, sin(q) * 40, -sin(q) * 40, cos(q) * 8 elseif an == "slizg" then prze, l1, l2 = 78, 60 + f * 20, 80 - f * 20 elseif an == "klapie" then bok, bob, l1, l2 = 80, f * 1.4, f * 30, -f * 30 else w, prze = f == 0 and -2 or 3.4, f == 0 and -14 or 18 end
	for q = -1, 1, 2 do local n = o:at(q * .13, 0, .36 + bob * .1, 0, 1, q < 0 and l1 or l2) n:m(0, 0, -3.6, 1, 1, 3.8, KO) n:m(0, -.8, -3.8, 1.6, 2.6, .8, KC) end
	local b = o:at(0, 0, (an == "slizg" and .5 or .34) + bob * .1, 0, 1, prze, bok)
	b:m(0, .2, 0, 4.6, 4.4, 6.6, NI) b:m(0, -2.1, .4, 3.6, .8, 4.6, NJ) b:m(0, .3, 6.4, 3.4, 3.4, 1.2, NI) b:m(0, .6, 7.4, 1.2, 2.6, 1.4, KO) -- brzuch, czubek, płetwa
	b:m(0, 3, 1.4, 1, 1.8, 2.6, NI) b:m(0, 4.4, .6, .9, 1.6, 4.4, KO) -- ogon
	for q = -1, 1, 2 do b:m(q * 1.5, -2.5, 3.8, 1.9, .6, 2, PAP) b:m(q * 1.3, -2.8, 4.1, .9, .4, 1.2, INK) b:at(q * .15, -.27, .58, 0, 1, 0, -q * 18):m(0, 0, 0, 2.3, .6, .7, INK) end
	b:m(0, -2.7, 1.8, 2, .8, 1.1, LIL) b:m(0, -3, 2.2, 1, .4, .5, INK)
	b:at(-.25, 0, .3, 0, 1, 0, 40):m(-.6, 0, -.6, 2.2, .8, 1.4, KO)
	local r = b:at(.26, -.1, .3, 0, 1, an == "dzga" and 8 or -16) r:m(.7, 0, -.6, 1.8, .9, 1.2, KO) r:m(1.4, -2 - w, 0, .7, 9, .7, PAL.a2des) for q = -1, 1 do r:m(1.4 + q * .8, -7.4 - w, 0, .5, 2.4, .6, PAL.stalj) end r:m(1.4, -6.4 - w, 0, 2.2, .7, .6, PAL.stalj)
	return R.duszek(o, { prog = .55 })
end
-- ---------- krab pustelnik w garnku. an: stoi 4, idzie 8 (bokiem), zamach 1, szczypie 1, wir 4 (sam garnek kręci się), bez = garnek rozbity, w skarpetkach ----------
function L.krab(rot, an, f, bez)
	local o = R.model(rot, bez and 1.55 or 1.85)
	if an == "wir" then
		local b = o:at(0, 0, .1, f * 22, 1, 0, f % 2 == 0 and 9 or -9) kr(b, 0, 0, 0, 6, 1.2, PAL.a2garc) kr(b, 0, 0, 1, 10, 6, PAL.a2gar) kr(b, 0, 0, 3.4, 10.4, 1.4, ZL) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 5.1, sin(a) * 5.1, 5, 1.2, 1.2, 1.2, NI) end kr(b, 0, 0, 7, 7, 1.4, PAL.a2garc) kr(b, 0, 0, 8.2, 9, 1.3, PAL.a2gar) kr(b, 0, 0, 9.4, 6, .3, INK) for q = -1, 1, 2 do b:m(q * 1.4, -1.4, 9.2, 1.2, .8, 1.4, PAP) b:m(q * 1.4, -1.9, 9.5, .6, .4, .8, INK) end
		return R.duszek(o, { prog = .55 })
	end
	local bob = an == "stoi" and ({ 0, .3, .5, .3 })[f + 1] or an == "idzie" and abs(sin(f / 8 * 2 * pi)) * .9 or 0
	for q = -1, 1, 2 do for i = 0, 2 do local u = an == "idzie" and sin((f / 8 + i / 3) * 2 * pi) * 1.1 or 0 o:m(q * (3.8 + i * .2), -1.6 + i * 2.2, max(0, u), 3.4, 1.1, 1.4, KO) o:m(q * 5.6, -1.6 + i * 2.2, max(0, u), 1, 1.1, 1, KC) end end
	local b = o:at(0, 0, .12 + bob * .1)
	b:m(0, -2.6, 0, 6.4, 5, 3.4, KO) b:m(0, -5, .4, 4.6, .6, 2, LJ) b:m(0, -5.4, 1, 1.8, .4, .7, INK)
	for q = -1, 1, 2 do local u = q > 0 and .6 or 0 b:m(q * 1.7, -3.4, 3, .8, .8, 2.4 + u, KC) b:m(q * 1.7, -3.6, 5 + u, 2.2, 1.8, 2, PAP) b:m(q * 1.5, -4.6, 5.2 + u, 1, .4, 1.2, INK) b:at(q * .17, -.45, .68 + u * .1, 0, 1, 0, -q * 16):m(0, 0, 0, 2.6, .6, .7, KC) end
	if bez then b:m(0, 1.8, .4, 4.4, 4, 2.8, LJ) b:m(0, 4, 1, 2.6, 2, 2, LIL) b:m(0, -.2, 3.4, 5, .6, .5, NI) for q = -1, 1, 2 do b:m(q * 1.4, 1.6, 3.2, 1.2, 1.2, .5, KO) end -- groszki na gaciach
	else local g = b:at(0, .24, .16, 0, 1, -16) kr(g, 0, 1, 0, 8.6, 5.4, PAL.a2gar) kr(g, 0, 1, 1.8, 9, 1.2, ZL) for i = 0, 5 do local a = i * pi / 3 + .5 g:m(cos(a) * 4.4, 1 + sin(a) * 4.4, 3.4, 1.1, 1.1, 1.1, NI) end kr(g, 0, 1, 5.2, 6, 1.4, PAL.a2garc) kr(g, 0, 1, 6.4, 7.8, 1.2, PAL.a2gar) kr(g, 0, 1, 7.5, 5, .3, INK) g:m(2.4, 0, 7.4, .9, .9, 2.4, PAL.a2desj) g:m(2.4, 0, 9.4, 1.6, 1.2, 1.2, PAL.a2desj) end -- z garnka wystaje łyżka
	-- wielkie kleszcze i małe kleszcze
	local za, sz = an == "zamach", an == "szczypie"
	for q = -1, 1, 2 do
		local k = q > 0 and 1 or .7 local r = b:at(q * .36, -.36, .2, q * (sz and -8 or za and 44 or 18), 1, za and -34 or 0) r:m(q * .6, -1.6, 0, 1.6 * k, 3.4, 1.6 * k, KC) r:m(q * .6, -4.6, -.6, 4.2 * k, 3.6 * k, 3.4 * k, KO)
		local ot = sz and 0 or za and 1.4 or .5 r:m(q * .6 - 1.3 * k - ot * .4, -7.4 * (k + 1) / 2, -.4, 1.5 * k, 3.6 * k, 2.8 * k, KO) r:m(q * .6 + 1.3 * k + ot * .4, -7.4 * (k + 1) / 2, -.4, 1.5 * k, 3.6 * k, 2.8 * k, KO) r:m(q * .6 - .7 * k - ot * .3, -7.6 * (k + 1) / 2, .4, .5, 2.6 * k, 1, PAP) r:m(q * .6 + .7 * k + ot * .3, -7.6 * (k + 1) / 2, .4, .5, 2.6 * k, 1, PAP)
	end
	return R.duszek(o, { prog = .55 })
end
-- ---------- rozdymka: k = nadęcie 0..3. an: stoi 4, pusta 2 (sflaczała, leci na wszystkie strony), padla 2 ----------
function L.rozdym(rot, k, an, f)
	local o = R.model(rot, 1.6)
	local s = an == "stoi" and 5.6 + k * 2.2 or 4.4 local bob = an == "stoi" and ({ 0, .5, .9, .5 })[f + 1] or 0
	local b = o:at(0, 0, (an == "padla" and .1 or .5) + bob * .1, 0, 1, an == "pusta" and -10 or 0, an == "padla" and 78 or an == "pusta" and (f == 0 and 20 or -20) or 0)
	kr(b, 0, 0, 0, s * .8, s * .2, PAL.a2wapj) kr(b, 0, 0, s * .16, s, s * .34, PAL.a2wapj) kr(b, 0, 0, s * .48, s * 1.02, s * .3, MA) kr(b, 0, 0, s * .76, s * .74, s * .16, PAL.a2marc)
	for i = 0, 7 do local a = i * pi / 4 + .4 b:m(cos(a) * s * .5, sin(a) * s * .5, s * .55, k > 1 and 1.4 or .8, k > 1 and 1.4 or .8, k > 1 and 1.4 or .8, KC) if k > 1 then b:m(cos(a) * (s * .5 + 1), sin(a) * (s * .5 + 1), s * .6, .9, .9, .9, INK) b:m(cos(a + .4) * s * .4, sin(a + .4) * s * .4, s * .92, .8, .8, 1.4, INK) end end
	for q = -1, 1, 2 do b:m(q * s * .22, -s * .5, s * .5, 2.2, .7, 2.2, PAP) b:m(q * s * .2, -s * .5 - .3, s * .52, 1.1, .5, 1.3, INK) if k > 1 then b:m(q * s * .34, -s * .47, s * .26, 1.8, 1, 1.4, LIL) end b:at(q * s * .05, 0, s * .05, 0, 1, 0, q * (f % 2 == 0 and 20 or -14)):m(q * 1, 0, 0, 2.6, .8, 2, KO) end
	b:m(0, -s * .5 - .2, s * .24, an == "pusta" and 1.2 or 2.6 - k * .5, .9, 1.2, KO) b:m(0, -s * .5 - .5, s * .24 + .3, 1, .5, .6, INK) b:m(0, s * .5 + .6, s * .3, .9, 2, 2.4, KO) b:m(0, s * .5 + 2, s * .24, .8, 1.4, 3.4, MA)
	b:m(0, 0, s * .92, 1, 2.6, 1.4, KO)
	if an == "stoi" and k == 0 then kr(b, 0, -.4, s * .92, 3.4, 1, PAP) for i = -1, 1 do b:m(i * .9, -.4, s * .92 + .8, .7, .7, 2 + i % 2, MA) end end -- frytki w papierku
	return R.duszek(o, { prog = .55 })
end
-- ---------- kapibara barbarzyńca. an: stoi 4, idzie 8, przysiad 2, lot 1, plask 2, trzesie 4, relaks 4 ----------
function L.kapi(rot, an, f)
	local o = R.model(rot, 2.15)
	local K, C, J = PAL.a2kap, PAL.a2kapc, PAL.a2kapj
	local prze, bob, l, p, nog, gl, spi = 0, 0, 12, 12, 0, 0, false
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then local q = f / 8 * 2 * pi bob, nog, l, p = abs(sin(q)) * .7, sin(q), 12 + sin(q) * 20, 12 - sin(q) * 20 elseif an == "przysiad" then bob, prze, l, p = -.6, -8 - f * 6, 120, 120 elseif an == "lot" then prze, l, p, nog = 72, 160, 160, 1 elseif an == "plask" then prze, l, p, bob = 84, 150, 150, -.6 + f * .3 elseif an == "trzesie" then gl, l, p = (f % 2 == 0 and 1 or -1) * 16, 60, 60 elseif an == "relaks" then prze, bob, spi, l, p = -6, ({ 0, .1, .2, .1 })[f + 1] - .6, true, 4, 4 end
	local lez = an == "lot" or an == "plask"
	for q = -1, 1, 2 do local u = nog * q o:m(q * 2.2, (lez and 3 or 0) + u * 1.6, max(0, u) * .8, 2.6, 3.4, 2.4, C) o:m(q * 2.2, (lez and 3 or -.8) + u * 1.6, 0, 2.8, 2, .8, INK) end
	local b = o:at(0, 0, (lez and .3 or .2) + bob * .1, 0, 1, prze, gl * .3)
	kr(b, 0, .2, 0, 8.4, 2.4, C) b:m(0, 0, 1.6, 7.6, 6.6, 6, K) b:m(0, -3.2, 1.8, 5.6, .8, 4.6, J) b:m(0, 0, 1.2, 8, 7, 1.6, PAL.a2garc) b:m(0, -3.8, 1.2, 1.8, .6, 1.8, ZL) for i = -1, 1 do b:m(i * 2.4, -3.5, 0, 1.8, .7, 1.6, PAL.a2desj) end -- futrzana spódnica i pas
	b:at(0, -.36, .5, 0, 1, 0, 40):m(0, 0, -4, 1.4, .6, 7.4, PAL.a2garc)
	-- głowa: kwadratowy pysk, hełm z rogami, a na nim żółty owoc
	local h = b:at(0, -.06, .74, gl, 1, -prze * .6, gl * .5)
	h:m(0, 0, 0, 6.8, 6, 4.6, K) h:m(0, -4, .2, 4.4, 3.4, 2.9, J) h:m(0, -5.8, 1.7, 3.4, .6, 1.3, C) for q = -1, 1, 2 do h:m(q * .9, -6.2, 1.9, .8, .4, .7, INK) if spi then h:m(q * 2.5, -3.2, 3.1, 1.8, .6, .6, INK) else h:m(q * 2.5, -3.2, 2.5, 1.7, .6, 1.8, PAP) h:m(q * 2.4, -3.6, 2.6, 1, .5, 1.3, INK) end h:m(q * 3.3, 1.6, 3.8, 1.2, 1.4, 1.8, C) end
	h:m(0, -5.9, .8, 1.4, .5, .7, an == "relaks" and LIL or INK) if an == "przysiad" or an == "lot" then h:m(0, -5.8, .4, 2.6, .5, 1.6, INK) end
	kr(h, 0, .2, 4.4, 6.8, 1.4, PAL.stal) kr(h, 0, .2, 5.6, 5, 1.2, PAL.stalj) for q = -1, 1, 2 do h:m(q * 4, .2, 5, 2, 1.6, 1.6, KRE) h:m(q * 5, .2, 6.2, 1.2, 1.2, 2, KRE) end kr(h, 0, .2, 6.8, 2.8, 2.2, MA) h:m(.4, .2, 8.8, .5, .5, .7, PAL.a2des) h:m(1.2, .2, 9.2, 1.6, .9, .4, PAL.a2lisj)
	for q = -1, 1, 2 do local r = b:at(q * .38, -.02, .68, 0, 1, -(q < 0 and l or p), q * 12) r:m(q * .6, 0, -4.4, 2.2, 2.4, 4.8, K) r:m(q * .6, -.2, -5.4, 2.4, 2.8, 1.4, C) end
	if an == "trzesie" then for i = 0, 7 do local a = i * pi / 4 + f * .3 o:m(cos(a) * (6 + f), sin(a) * (6 + f), 4 + (i * 3 + f * 2) % 7, .9, .9, .9, WJ) end elseif spi then o:m(4, -2, 14 + f, .8, .8, .8, PAP) o:m(5.4, -2, 16.4 + f, 1.2, 1.2, 1.2, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- ---------- gniazdo: gliniana wanna pełna kijanek. f 0..3, z 1 cała, 2 pęknięta ----------
function L.wanna(f, z)
	local o = R.model(45, 2)
	for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 5, b * 3, 0, 2, 2, 1.6, ZL) end end
	o:m(0, 0, 1.2, 13, 8, 5, WAJ) o:m(0, 0, 1, 11, 6.6, 1, WAC) o:m(0, 0, 5.8, 14.4, 9.4, 1.4, NI) o:m(0, 0, 6.6, 12.4, 7.4, .8, WO) for i = -2, 2 do o:m(i * 2.4, -4.2, 2.6, 1.2, .5, 1.6, i % 2 == 0 and KO or NI) end
	for i, q in { { -4, -1.6 }, { -1.4, 1.6 }, { 1.4, -1.8 }, { 4, 1 } } do local h = (f + i) % 4 == 0 and 1.6 or (f + i) % 2 * .6 o:m(q[1], q[2], 7 + h, 2.4, 2.4, 2, i % 2 == 0 and NI or NJ) for s = -1, 1, 2 do o:m(q[1] + s * .6, q[2] - 1.3, 7.8 + h, .8, .4, .9, PAP) o:m(q[1] + s * .55, q[2] - 1.5, 7.9 + h, .4, .3, .5, INK) end end
	o:m(5.6, 3, 6.6, 1.2, 1.2, 6, ZL) o:m(5.6, 1.4, 11.8, 1.2, 4, 1.2, ZL) o:m(5.6, -.2, 10.4 - f % 2, .9, .9, 1.6, WJ) -- kran
	for i = 0, 3 do o:m(-5 + i * 1.3, 2.6 - i % 2, 7.2, 1.6, 1.6, 1.4 + (i + f) % 2 * .5, PAP) end -- piana
	if z == 2 then o:at(.1, -.41, .2, 0, 1, 0, 20):m(0, 0, 0, .7, .5, 4, INK) o:at(-.3, -.41, .3, 0, 1, 0, -30):m(0, 0, 0, .6, .5, 3, INK) o:m(1.6, -5.2, 0, 3.4, 2, .4, WO) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- ---------- wydra żonglerka. an: stoi 4 (żongluje), idzie 8, rzuca 2, ogon 2, plecy 4 (leży na wodzie); m = ile muszli zostało ----------
function L.wydra(rot, an, f, m)
	local o = R.model(rot, 1.7)
	local K, C, J = PAL.a2kapc, PAL.pien, KRE
	if an == "plecy" then
		local z = ({ 0, .3, .5, .3 })[f + 1] kr(o, 0, 0, 0, 13, .4, WO) kr(o, 0, 0, .3, 9, .2, WJ)
		o:m(0, 1, 1 + z, 5, 8, 3.4, K) o:m(0, 1, 4 + z, 3.8, 6.6, .8, J) o:m(0, 6.4, 1.4 + z, 2, 4, 1.4, K) o:m(0, -5, 1.4 + z, 4.8, 4.4, 4, K) o:m(0, -4.6, 5.2 + z, 3, 2.4, .8, J) for q = -1, 1, 2 do o:m(q * 1.2, -4.2, 5.8 + z, .9, .9, .4, INK) o:m(q * 1.6, 3.6, 4.6 + z, 1.4, 1.6, 1.2, C) o:m(q * 1.8, -.4 + f % 2, 4.6 + z, 1.4, 1.6, 1.4, K) end o:m(0, -.6, 5.4 + z + f % 2, 2.4, 2, 1.2, LIL)
		return R.duszek(o, { prog = .55 })
	end
	local bob, l, p, tw, prze, u1 = 0, 70, 70, 0, 0, 0
	if an == "stoi" then l, p, bob = 60 + (f % 2) * 34, 60 + ((f + 1) % 2) * 34, f % 2 * .3 elseif an == "idzie" then local q = f / 8 * 2 * pi bob, u1, l, p = abs(sin(q)) * 1.2, sin(q), 60 + sin(q) * 20, 60 - sin(q) * 20 elseif an == "rzuca" then p, prze = f == 0 and 170 or 40, f == 0 and -10 or 14 else tw = f == 0 and 60 or -70 end
	for q = -1, 1, 2 do o:m(q * 1.4, -.4 + u1 * q * 1.4, max(0, u1 * q), 1.9, 3, 1, C) end
	local b = o:at(0, 0, .08 + bob * .1, tw, 1, prze) b:m(0, .4, 0, 4.6, 4, 7.4, K) b:m(0, -1.7, .4, 3.4, .6, 6, J) b:at(0, .24, .1, 0, 1, 64):m(0, 0, 0, 2.2, 1.4, 6.4, K) b:m(0, -1.9, 5.6, 4, .6, 1.4, KO) b:m(0, 0, 5.8, 4.9, 4.2, 1, KO)
	local h = b:at(0, 0, .74) h:m(0, 0, 0, 4.8, 4, 4, K) h:m(0, -2.2, .2, 3, 1.2, 1.8, J) h:m(0, -2.9, 1.4, 1.2, .5, .8, INK) for q = -1, 1, 2 do h:m(q * 1.4, -2.1, 2, 1.2, .4, 1.4, PAP) h:m(q * 1.3, -2.4, 2.2, .7, .3, .9, INK) h:m(q * 2.2, .4, 3.2, 1.2, 1, 1.4, C) for i = 0, 1 do h:m(q * 2.6, -2.3, .5 + i * .8, 1.8, .3, .3, PAP) end end h:m(0, .2, 3.8, 3.4, 2.6, 1, NI) h:m(.8, .2, 4.8, .8, .8, 1.6, MA) -- błazeńska czapeczka
	for q = -1, 1, 2 do local r = b:at(q * .24, -.04, .58, 0, 1, -(q < 0 and l or p), q * 10) r:m(q * .5, 0, -3.6, 1.4, 1.4, 4, K) end
	for i = 0, m - 1 do local a = (i / 3 + f / 4) * 2 * pi b:m(cos(a) * 3.4, -3.2, 11.6 + sin(a) * 2.4, 2, 1.4, 1.6, i % 2 == 0 and LIL or LJ) b:m(cos(a) * 3.4, -3.2, 12.8 + sin(a) * 2.4, 1.2, 1.2, .6, PAP) end
	return R.duszek(o, { prog = .55 })
end
function L.POC.a2kolec(f) local o = R.model(f * 45, 1.4) o:m(0, 0, 0, 1.2, 4, 1.2, INK) o:m(0, -2.4, .1, .8, 1.6, .9, PAP) return R.duszek(o, { prog = .55 }) end
for r = 0, 7 do L.POC["a2kol" .. r] = function() local o = R.model(r * 45, 1.4) o:m(0, .4, 0, 1.4, 4, 1.4, KC) o:m(0, -2.2, .1, 1, 1.8, 1, PAP) return R.duszek(o, { prog = .55 }) end end
function L.POC.a2kropla(f) local o = R.model(0, 1.2) local q = f % 2 * .5 kr(o, 0, 0, q, 3.2, 2.4, WO) o:m(0, 0, 2.2 + q, 1.6, 1.6, 1.2, WJ) o:m(-.6, -.8, 1 + q, .9, .9, 1, PAP) return R.duszek(o, { prog = .5 }) end
function L.POC.a2muszla(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .2, 0, 1, f * 45) kr(b, 0, 0, -1.2, 4, 1.4, LIL) kr(b, 0, 0, .2, 4, 1.2, LJ) for i = -1, 1 do b:m(i * 1.1, 0, 1.2, .5, 3.4, .4, PAP) end return R.duszek(o, { prog = .55 }) end

-- ---------- dane ----------
L.T = {
	a2rybka = { n = "SMALL FRY", hp = 108, exp = 62, zl = { 27, 44 }, r = .7, wys = 1.7, pas = 3, prog = 7, hoj = 1, od = 21, go = 38, re = .2, glos = { "g_babelki", .5, 1.6 }, odr = .8, kol = { NI, NJ, KO } },
	a2krab = { n = "POT LUCK", hp = 200, exp = 92, zl = { 34, 56 }, r = .95, wys = 2.2, pas = 3.8, prog = 10, hoj = 1, od = 21, go = 38, re = .3, glos = { "g_grzechot", .5, 1.4 }, odr = .4, panc = 20, zyw = 20, kol = { PAL.a2gar, ZL, KO, NI } },
	a2rozdym = { n = "BLOWFISH & CHIPS", hp = 140, exp = 82, zl = { 31, 52 }, r = .85, wys = 2.4, pas = 3.2, prog = 8, hoj = 1, od = 23, go = 40, re = .3, glos = { "g_p1balon", .4, 1.5 }, odr = .7, zyw = 20, kol = { MA, WAJ, KO } },
	a2kapi = { n = "CAPYBARBARIAN", hp = 450, exp = 156, zl = { 58, 94 }, r = 1.3, wys = 3.4, pas = 4.8, prog = 13, hoj = 2, od = 18, go = 34, re = .5, glos = { "g_borsuk", .6, .8 }, odr = .1, panc = 25, dud = true, kol = { PAL.a2kap, PAL.a2kapj, MA, PAL.stalj } },
	a2wanna = { n = "TADPOOL", hp = 680, exp = 196, zl = { 74, 116 }, r = 1.6, wys = 2.8, pas = 4.6, prog = 99, hoj = 2, od = 18, go = 20, re = 0, odr = 0, stoi = true, dud = true, rodzi = "a2rybka", kon = "POOL CLOSED", kol = { WAJ, NI, WO, ZL } },
	a2wydra = { n = "OTTER CHAOS", hp = 230, exp = 118, zl = { 43, 70 }, r = .9, wys = 2.8, pas = 3.8, prog = 10, hoj = 2, od = 23, go = 40, re = .3, glos = { "pisk", .5, 1.4 }, odr = .5, zyw = 10, kol = { PAL.a2kapc, KRE, LIL, KO } },
}
L.KTO = { r = "a2rybka a2rybka a2rybka", p = "a2krab a2krab", s = "a2krab a2rybka a2rybka", b = "a2rozdym a2rozdym a2rybka", c = "a2kapi a2rybka a2rybka", g = "a2kapi a2rozdym", m = "a2rozdym a2krab a2rybka", o = "a2wydra a2rybka a2rybka", w = "a2wydra a2wydra", x = "a2wydra a2krab a2rozdym", N = "a2wanna" }

L.STANY = { "a2skok", "a2slizg", "a2klapie", "a2dzga", "a2zamach", "a2szczyp", "a2wir", "a2puchnie", "a2pusta", "a2padla", "a2przys", "a2lot", "a2plask", "a2trzes", "a2relaks", "a2rzuca", "a2ogonw", "a2plecy" }

-- ---------- ruch ----------
local RU = L.RU
local WODA, GAR = { WO, WJ, PAP }, { PAL.a2gar, PAL.a2garc, ZL }
L.WODA = WODA
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local stan, odp = Na.stan, Na.odp
	local cKO, cWO, cMA, cLI = O.c(KO), O.c(PAL.a2wodj), O.c(MA), O.c(LIL)
	-- rybka: biegnie i dźga widelcem; co jakiś czas rzuca się na brzuch i ślizga, po czym chwilę trzepocze
	function RU.a2rybka(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a2skok" then
			if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) w.sx, w.sy = G.kier(w.rot) w.wol2 = Na.wolno(G, w.x, w.y, w.sx, w.sy, 7) Be.pas(w.x, w.y, w.rot, max(2, w.wol2), .75, .5, sila(w, 16, 21), w, function() G.dzwiek("g_plusk", .5, 1.5) end, { kolor = cKO }) end
			w.z = sin(min(1, w.t / .42) * pi) * .7 if w.t > .42 then w.z = 0 stan(w, "a2slizg") end
		elseif w.stan == "a2slizg" then local v = (w.wol2 or 5) / .34 G.rusz(w, w.sx * v * dt, w.sy * v * dt) if los(0, 1) < dt * 30 then sypnij(w.x, w.y, .4, 2, WODA, 4) end if w.t > .34 then stan(w, "a2klapie") end
		elseif w.stan == "a2klapie" then if floor(w.t / .22) ~= w.kro then w.kro = floor(w.t / .22) G.dzwiek("g_p1plask", .4, 1.7) end if w.t > 1 then stan(w, "stoi") w.odp, w.lot = los(.2, .5), los(2.6, 4.4) end
		elseif w.stan == "a2dzga" then
			if w.t > .28 and w.kro == 0 then w.kro = 1 w.sx, w.sy = G.kier(w.rot) if d < 2.1 then G.boli(sila(w, 12, 16), w.sx, w.sy, 6, w) end G.dzwiek("ciecie1", .5, 1.6) end
			if w.t > .28 and w.t < .4 then G.rusz(w, w.sx * 8 * dt, w.sy * 8 * dt) end if w.t > .65 then stan(w, "stoi") w.odp = los(.35, .8) end
		elseif gon then
			local got = odp(w, dt, .3) w.lot = (w.lot or los(.4, 2.4)) - dt obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.lot <= 0 and d > 2.6 and d < 7.5 then stan(w, "a2skok") return end
			if d < 1.9 and got then stan(w, "a2dzga") return end
			if d > 1.5 then w.stan = "idzie" local a = sin(G.czas() * 6 + w.dx * 3) * .4 gonKota(w, dx - dy * a, dy + dx * a, 5.8, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- krab: chodzi tylko bokiem, więc krąży dookoła; szczypie z doskoku, a ranny chowa się do garnka i kręci jak bąk. Garnek pęka i zostaje goły, szybki krab w kąpielówkach
	function RU.a2krab(w, dt, dx, dy, d, gon)
		w.t += dt
		if not w.bez and w.hp < w.mhp * .4 then w.bez = true sypnij(w.x, w.y, 1.4, 18, GAR, 8) G.dzwiek("g_p1talerz", .9, 1.1) stan(w, "stoi") w.odp = .5 end
		if w.stan == "a2zamach" then
			if w.t < .25 then obrot(w, G.cel(w, dx, dy), 420 * dt) elseif w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 76, 3.4, .4, sila(w, 21, 27), w, function() G.dzwiek("g_p2klask", .6, 1.5) local x, y = G.kier(w.rot) sypnij(w.x + x * 2, w.y + y * 2, .6, 6, { PAP, KO }, 5) end, { kolor = cKO }) end
			if w.t > .65 then stan(w, "a2szczyp") end
		elseif w.stan == "a2szczyp" then if w.t < .12 then local x, y = G.kier(w.rot) G.rusz(w, x * 8 * dt, y * 8 * dt) end if w.t > .5 then stan(w, "stoi") w.odp = w.bez and los(.2, .5) or los(.6, 1.1) end
		elseif w.stan == "a2wir" then
			local x, y = dx / max(d, .1), dy / max(d, .1) w.sx, w.sy = (w.sx or x) + (x - (w.sx or x)) * min(1, dt * 2.2), (w.sy or y) + (y - (w.sy or y)) * min(1, dt * 2.2) if w.t > .5 then G.rusz(w, w.sx * 6.4 * dt, w.sy * 6.4 * dt) end
			local k = floor((w.t - .5) / .5) if k >= w.kro and w.t < 2.4 then w.kro = k + 1 Be.strefa(w.x + w.sx * 1.6, w.y + w.sy * 1.6, 1.7, .3, sila(w, 14, 18), w, function() G.dzwiek("g_turla", .4, 1.5) end, cMA) end
			if w.t > 2.6 then stan(w, "a2szczyp") w.odp = .9 end
		elseif gon then
			local got, r = odp(w, dt, .4), obrot(w, G.cel(w, dx, dy), 380 * dt)
			if got and d < 3.3 and abs(r) < 40 then stan(w, "a2zamach") return end
			w.kwir = (w.kwir or los(2, 4)) - dt if not w.bez and w.kwir <= 0 and d < 8 and w.hp < w.mhp * .85 then w.kwir = los(5, 7) w.sx = nil stan(w, "a2wir") G.dzwiek("g_p1talerz", .5, 1.4) return end
			-- bokiem po łuku, coraz bliżej
			local s = w.stro or (los(0, 1) < .5 and -1 or 1) w.stro = s if los(0, 1) < dt * .5 then w.stro = -s end
			local k = d > 6 and 40 or d > 2.6 and 62 or 95 local x, y = G.kier(G.kat(dx, dy) + k * s) if G.zajete(w.x + x * 1.6, w.y + y * 1.6) then w.stro = -s end
			w.stan = "idzie" idz(w, x, y, w.bez and 7.2 or 5, dt)
		else return true end
	end
	-- rozdymka: nadyma się przed kotkiem, strzela kolcami na wszystkie strony i flaczeje; wtedy lata jak wypuszczony balon i pada
	function RU.a2rozdym(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a2puchnie" then
			w.z = min(.9, w.t) obrot(w, G.cel(w, dx, dy), 120 * dt)
			if w.kro == 0 then w.kro = 1 Be.strefa(w.x, w.y, 2.6, .95, sila(w, 19, 25), w, function(X, Y)
				local n = 8 local a0 = los(0, 45) for i = 0, n - 1 do local a = a0 + i * 45 local x, y = G.kier(a) table.insert(poc, { typ = "a2kol" .. floor(a / 45 + .5) % 8, x = X + x, y = Y + y, z = .9, vx = x * 9, vy = y * 9, t = 0, dl = 1.1, dmg = sila(w, 13, 17), kto = w, r = .7 }) end
				G.dzwiek("g_pop", .9, .9) G.dzwiek("g_p5strzaly", .4, 1.5) sypnij(X, Y, 1.4, 10, { MA, WAJ }, 7) stan(w, "a2pusta") end, cMA) end
			if w.t > 1.3 then stan(w, "a2pusta") end
		elseif w.stan == "a2pusta" then
			if w.kro ~= floor(w.t / .2) + 1 then w.kro = floor(w.t / .2) + 1 w.sx, w.sy = G.kier(los(0, 360)) if w.kro == 1 then G.dzwiek("g_p1pierd", .7, 1.5) end end
			w.z = 1 + sin(w.t * 9) * .6 w.rot = (w.rot + dt * 900) % 360 G.rusz(w, w.sx * 11 * dt, w.sy * 11 * dt) if w.t > 1 then w.z = 0 stan(w, "a2padla") G.dzwiek("g_p1plask", .6, 1.2) end
		elseif w.stan == "a2padla" then w.z = 0 if w.t > 1.2 then stan(w, "stoi") w.odp = los(.6, 1.2) end
		elseif gon then
			local got = odp(w, dt, .4) obrot(w, G.cel(w, dx, dy), 300 * dt) w.z = .5 + sin(G.czas() * 3 + w.dx) * .25
			if got and d < 3.2 then stan(w, "a2puchnie") G.dzwiek("g_p1balon", .8, 1.1) return end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) else w.stan = "stoi" end
		else w.z = .5 return true end
	end
	-- kapibara: brzuchem na kotka (rozchodzi się fala), potem otrząsa się z wody; po dwóch ciosach siada i odpoczywa
	function RU.a2kapi(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "a2przys" then obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.t > .5 then stan(w, "a2lot") w.x0, w.y0 = w.x, w.y local X, Y = G.za(w, .6) local a, b = X - w.x, Y - w.y local q = min(1, 7 / max(.1, sqrt(a * a + b * b))) w.cx, w.cy = G.wolne(w.x + a * q, w.y + b * q) w.rot = G.kat(a, b)
				Be.strefa(w.cx, w.cy, 2.9, .75, sila(w, 32, 40), w, function(u, v) G.wstrzas(6) G.dzwiek("g_plusk", 1, .7) G.dzwiek("uderzenie", .8, .7) sypnij(u, v, 2.4, 24, WODA, 8) Be.fala(u, v, 2.6, 6.4, 7, sila(w, 14, 18), w, { kolor = cWO }) end, cWO) end
		elseif w.stan == "a2lot" then local e = min(1, w.t / .75) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 2.6 if e >= 1 then w.z = 0 stan(w, "a2plask") end
		elseif w.stan == "a2plask" then if w.t > .9 then w.ciosy = (w.ciosy or 0) + 1 stan(w, w.ciosy % 2 == 0 and "a2relaks" or "a2trzes") if w.stan == "a2trzes" then G.dzwiek("g_p1psik", .7, .8) end end
		elseif w.stan == "a2trzes" then
			if w.kro < 2 and w.t > .35 + w.kro * .4 then w.kro += 1 for i = 0, 7 do local x, y = G.kier(i * 45 + w.kro * 22.5) table.insert(poc, { typ = "a2kropla", x = w.x + x * 1.4, y = w.y + y * 1.4, z = 1.2, vx = x * 8, vy = y * 8, t = 0, dl = 1.2, dmg = sila(w, 13, 17), kto = w, r = .7 }) end G.dzwiek("g_p1chlup", .6, 1.3) end
			if w.t > 1.2 then stan(w, "stoi") w.odp = los(.3, .7) end
		elseif w.stan == "a2relaks" then if w.kro == 0 then w.kro = 1 G.dzwiek("g_wdech", .5, .7) end if w.t > 2 then stan(w, "stoi") w.odp = .3 end
		elseif gon then
			local got = odp(w, dt, .5) obrot(w, G.cel(w, dx, dy), 200 * dt)
			if got and d < 7.5 then stan(w, "a2przys") G.dzwiek("g_borsuk", .7, .7) return end
			if d > 2.2 then w.stan = "idzie" gonKota(w, dx, dy, 3.8, dt) else w.stan = "stoi" end
		else w.z = 0 return true end
	end
	-- wydra: trzyma dystans, rzuca po kolei trzy muszle łukiem, a potem kładzie się na plecach i klaszcze; z bliska chlasta ogonem
	function RU.a2wydra(w, dt, dx, dy, d, gon)
		w.t += dt w.fazaB = w.fazaB or 4
		if w.stan == "a2rzuca" then
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.kro == 0 and w.t > .25 then w.kro = 1 w.fazaB = max(1, w.fazaB - 1) local X, Y = G.za(w, .7) local a = los(0, 2 * pi) if w.fazaB == 2 then X += cos(a) * 1.6 Y += sin(a) * 1.6 end table.insert(poc, { typ = "a2muszla", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .75, kto = w }) G.dzwiek("rzut", .5, 1.4)
				Be.strefa(X, Y, 1.7, .75, sila(w, 20, 26), w, function(u, v) sypnij(u, v, 1.2, 10, { LIL, LJ, PAP }, 6) G.dzwiek("g_p1talerz", .5, 1.6) end, cLI) end
			if w.t > .5 then if w.fazaB <= 1 then stan(w, "a2plecy") else stan(w, "a2rzuca") end end
		elseif w.stan == "a2ogonw" then
			if w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 150, 3, .42, sila(w, 20, 25), w, function() G.dzwiek("g_p1plask", .7, .9) sypnij(w.x, w.y, 1.8, 10, WODA, 6) end, { kolor = cWO }) end if w.t > .9 then stan(w, "stoi") w.odp = .5 end
		elseif w.stan == "a2plecy" then if floor(w.t / .3) ~= w.kro then w.kro = floor(w.t / .3) G.dzwiek("g_p2klask", .3, 1.8) end if w.t > 1.7 then w.fazaB = 4 stan(w, "stoi") w.odp = los(.5, 1) end
		elseif gon then
			local got, r = odp(w, dt, .4), obrot(w, G.cel(w, dx, dy), 360 * dt)
			if got and abs(r) < 40 then if d < 2.7 then stan(w, "a2ogonw") return elseif d < 10 then stan(w, "a2rzuca") return end end
			if d > 7 then w.stan = "idzie" gonKota(w, dx, dy, 5.2, dt) elseif d < 4 and d > 2.7 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.a2wanna = N.gniazdo
	if L.startBossa then L.startBossa(N, RU) end
end
-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	local stoi, bieg = floor(czas * 3 + w.faza) % 4, floor(w.faza * .8) % 8
	if ty == "a2rybka" then
		local an, f = "stoi", stoi if st == "idzie" then an, f = "idzie", floor(w.faza * 1.1) % 8 elseif st == "a2skok" or st == "a2slizg" then an, f = "slizg", floor(czas * 12) % 2 elseif st == "a2klapie" then an, f = "klapie", floor(t / .22) % 2 elseif st == "a2dzga" then an, f = "dzga", t < .28 and 0 or 1 end
		return duszek(`a2ryb{an}{r}{f}`, L.rybka, r * 22.5, an, f)
	elseif ty == "a2krab" then
		local an, f = "stoi", stoi if st == "idzie" then an, f = "idzie", bieg elseif st == "a2zamach" then an, f = "zamach", 0 elseif st == "a2szczyp" then an, f = "szczypie", 0 elseif st == "a2wir" then an, f = "wir", floor(t * 18) % 4 end
		if an == "wir" then return duszek(`a2krwir{f}`, L.krab, 45, an, f, false) end return duszek(`a2kr{an}{r}{f}{w.bez and 1 or 0}`, L.krab, r * 22.5, an, f, w.bez)
	elseif ty == "a2rozdym" then
		if st == "a2puchnie" then local k = min(3, 1 + floor(t / .25)) return duszek(`a2roz{k}stoi{r}{k == 3 and floor(czas * 14) % 2 or 0}`, L.rozdym, r * 22.5, k, "stoi", k == 3 and floor(czas * 14) % 2 or 0) elseif st == "a2pusta" or st == "a2padla" then local an, f = st == "a2pusta" and "pusta" or "padla", floor(czas * 10) % 2 return duszek(`a2roz0{an}{r}{f}`, L.rozdym, r * 22.5, 0, an, f) end
		return duszek(`a2roz0stoi{r}{stoi}`, L.rozdym, r * 22.5, 0, "stoi", stoi)
	elseif ty == "a2kapi" then
		local an, f = "stoi", stoi if st == "idzie" then an, f = "idzie", bieg elseif st == "a2przys" then an, f = "przysiad", t < .25 and 0 or 1 elseif st == "a2lot" then an, f = "lot", 0 elseif st == "a2plask" then an, f = "plask", floor(t * 4) % 2 elseif st == "a2trzes" then an, f = "trzesie", floor(t * 14) % 4 elseif st == "a2relaks" then an, f = "relaks", floor(czas * 2) % 4 end
		return duszek(`a2kap{an}{r}{f}`, L.kapi, r * 22.5, an, f)
	elseif ty == "a2wanna" then local f, z = w.drzy and w.drzy > 0 and floor(czas * 12) % 4 or floor(czas * 2.4) % 4, w.hp < w.mhp * .5 and 2 or 1 return duszek(`a2wan{f}{z}`, L.wanna, f, z)
	elseif ty == "a2wydra" then
		local an, f, m = "stoi", floor(czas * 7 + w.faza) % 4, max(0, (w.fazaB or 4) - 1) if st == "idzie" then an, f = "idzie", bieg elseif st == "a2rzuca" then an, f = "rzuca", t < .25 and 0 or 1 elseif st == "a2ogonw" then an, f = "ogon", t < .4 and 0 or 1 elseif st == "a2plecy" then return duszek(`a2wydplecy{r}{floor(czas * 4) % 4}`, L.wydra, r * 22.5, "plecy", floor(czas * 4) % 4, 0) end
		return duszek(`a2wyd{an}{r}{f}{m}`, L.wydra, r * 22.5, an, f, m)
	end
	return L.rysujBossa(w, duszek, czas, r)
end
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	for r = 0, 15 do local q = r * 22.5
		for an, n in { stoi = 4, idzie = 8, slizg = 2, klapie = 2, dzga = 2 } do for f = 0, n - 1 do d(`a2ryb{an}{r}{f}`, L.rybka, q, an, f) end end
		for an, n in { stoi = 4, idzie = 8, zamach = 1, szczypie = 1 } do for f = 0, n - 1 do d(`a2kr{an}{r}{f}0`, L.krab, q, an, f, nil) end end
		for f = 0, 3 do d(`a2roz0stoi{r}{f}`, L.rozdym, q, 0, "stoi", f) end for k = 1, 3 do d(`a2roz{k}stoi{r}0`, L.rozdym, q, k, "stoi", 0) end d(`a2roz3stoi{r}1`, L.rozdym, q, 3, "stoi", 1) for f = 0, 1 do d(`a2roz0pusta{r}{f}`, L.rozdym, q, 0, "pusta", f) d(`a2roz0padla{r}{f}`, L.rozdym, q, 0, "padla", f) end
	end
	for f = 0, 3 do d(`a2krwir{f}`, L.krab, 45, "wir", f, false) for z = 1, 2 do d(`a2wan{f}{z}`, L.wanna, f, z) end end
	for r = 0, 15 do local q = r * 22.5
		for an, n in { stoi = 4, idzie = 8, przysiad = 2, lot = 1, plask = 2, trzesie = 4, relaks = 4 } do for f = 0, n - 1 do d(`a2kap{an}{r}{f}`, L.kapi, q, an, f) end end
		for an, n in { stoi = 4, idzie = 8, zamach = 1, szczypie = 1 } do for f = 0, n - 1 do d(`a2kr{an}{r}{f}1`, L.krab, q, an, f, true) end end
		if O.gdzie == "azt2" then for f = 0, 3 do d(`a2wydstoi{r}{f}3`, L.wydra, q, "stoi", f, 3) d(`a2wydplecy{r}{f}`, L.wydra, q, "plecy", f, 0) end for f = 0, 7 do d(`a2wydidzie{r}{f}3`, L.wydra, q, "idzie", f, 3) end for m = 0, 3 do for f = 0, 1 do d(`a2wydrzuca{r}{f}{m}`, L.wydra, q, "rzuca", f, m) end end end
	end
	if L.zadaniaBossa then L.zadaniaBossa(d) end
end
-- ---------- losowa mapa: słońce w zenicie, tarasy, studnie i wielka misa węża ----------
L.ODC = { PAL.a2wapj, .1 }
L.LOSUJ = { gr = { r = 3, s = 4, b = 3, c = 3, g = 2, m = 3, p = 3, o = 4, w = 2, x = 3 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 6, jez = 2, bagno = 8 }
L.KRAJ = {
	rozstaw = 5.4, prog = 6.2,
	-- jasne tarasy z wapienia, ścieżki z desek i płyt; na arenie mozaika fali
	zie = function(x, y, q)
		if q.r then
			local r, a = q.r, math.atan2(q.dy, q.dx)
			if r < 2.6 then return "a2nie", 1 end
			if r < 4 then return "a2wapj", 1 end
			if r > 12.6 and r < 14 then return floor(a * 9) % 2 == 0 and "a2nie" or "a2wapj", 1 end
			if r < 12.6 then local s = sin(a * 4 + r * .75) if s > .72 then return "a2nie", 1 elseif s > .3 then return "a2wodj", 1 end return q.k == 1 and "a2wap" or "a2wapj", 1 end
			if r < 18 then return q.k == 1 and "a2wapc" or "a2wap", 1 end
			return q.k == 1 and "a2trz" or "a2lisj", 0
		end
		if q.mokro then return "a2wapm", 0 end
		if q.sz < 1.6 then return q.k == 1 and "a2wapj" or "a2wap", 1 end
		if q.rd and (q.rd < 2.4 or q.rd > 9.6 and q.rd < 11) then return "a2nie", 1 end
		if q.dw < 1.8 then return "a2pia", 0 end
		return q.s > .35 and "a2mch" or q.s < -.45 and "a2wapc" or q.k == 1 and "a2wap" or "a2pia", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "a2trzc" or "a2lis" end,
	woda = { "a2wod", "a2wodc", "a2wod" }, brzeg = { "trzcinki", .4, "kamien", .14 }, naWodzie = { { "lilia", .1 }, { "kaczka", .012 } },
	sciany = { { "perla", 12, 12 }, { "taro", 14, 6 }, { "trzcina", 16, 6 }, { "kamien", 10, 7 }, { "kolumna", 6, 12 }, { "nurek", 5, 14 }, { "dzbany", 8, 9 }, { "koncha", 6, 11 } },
	luz = { { "kepa", 50, 2 }, { "muszelki", 40, 2.4 }, { "kwiatki", 26, 2.6 }, { "glif", 18, 5 }, { "kaluza", 26, 3 }, { "paproc", 20, 3 } },
	jezioro = { "nurekD" },
	arena = { tyl = { "tarasyD", "cenoteD" }, mur = { { "nurek", 4 }, { "perla", 5 }, { "kolumna", 4 }, { "koncha", 3 } }, krag = { { "glif", 15.6, 14 } }, tron = true },
	duza = { tyl = { "cenoteD" }, mur = { { "perla", 3 }, { "nurek", 2 }, { "kolumna", 2 } }, krag = { { "glif", 7.2, 8 } } },
	tematy = {
		{ tyl = { "cenoteD" }, mur = { { "perla", 2 }, { "taro", 3 } }, luz = { { "kaluza", 6 } } }, -- studnia
		{ tyl = { "tarasyD" }, mur = { { "taro", 3 }, { "perla", 2 } }, luz = { { "kaluza", 6 }, { "muszelki", 4 } } }, -- tarasy
		{ tyl = { "nurekD" }, mur = { { "nurek", 2 }, { "dzbany", 2 } }, luz = { { "muszelki", 6 } } }, -- skoczek
		{ mur = { { "kolumna", 5 }, { "perla", 2 } }, luz = { { "glif", 5 } } }, -- zalane ruiny
		{ mur = { { "grzadka", 3 }, { "pal", 2 } }, luz = { { "kwiatki", 10 } } }, -- ogród
		{ mur = { { "koc", 1 }, { "siec", 2 }, { "dzbany", 2 } }, luz = { { "muszelki", 6 } } }, -- rybacy
		{ mur = { { "koncha", 3 }, { "perla", 3 } }, luz = { { "muszelki", 10 } } }, -- muszle
	},
}
-- ---------- kot z zadaniem: nurek bez rurki ----------
local function rurka(f)
	local o = R.model(35, 1.4) local z = ({ 0, .5, 1, .5 })[f % 4 + 1] local b = o:at(0, 0, .3 + z * .1, 0, 1, 0, -10)
	b:m(0, 0, 0, 9, 2, 5, KO) b:m(0, -.8, .8, 7.4, 1, 3.4, WJ) b:m(-1.6, -1.2, 2.4, 2, .5, 1, PAP) b:m(0, 1.4, 1.6, 10, 1, 1.6, KC) b:m(5.4, 0, -1, 1.3, 1.3, 9, MA) b:m(5.4, 0, 8, 1.6, 1.6, 1.4, KO) b:m(4, 0, -1.4, 3, 1.3, 1.3, MA)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 8.4, sin(a) * 8.4, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "a2kot3", n = "DEE P. WATERS",
	nowe = "I dive for treasure!\nWell, I used to. My\nsnorkel sank. I can\nnot swim. Awkward.", ma = "Red mask, yellow pipe.\nPlease hurry, I have\nbeen holding my breath\nsince Tuesday.", gotowe = "My snorkel! Now I can\nput my face in the\nwater and be brave.", koniec = "Found this at the bottom.\nThe bottom is very shallow.",
	ile = function() return require(script.Parent.Kampania).st.a2kon and 1 or 0 end, trzeba = 1, zl = 12000, exp = 1550,
	rzecz = { k = "a2kon", tab = "SNORKEL", n = "SNORKEL FOUND", m = rurka }, nag = "helms", jak = 5,
}
L.RADAK = "The snorkel glitters on one of the side glades."
L.KOT = { "a2kot3", function(fut)
	return { fut = fut("popiel"), stroj = { t = NI, n = PAL.a2weg, b = MA, szal = KO },
		-- pianka z żółtym pasem, muszla na szyi i kółko do pływania w kształcie kaczki
		tulow = function(b) b:m(0, -.05, 2, 8.4, 7, 1.2, MA) kr(b, 0, 0, 0, 12.4, 2.4, MA) b:m(0, -6.6, .6, 2.6, 2.6, 4.4, MA) b:m(0, -8.2, 2.6, 1.6, 1.2, 1, KO) for q = -1, 1, 2 do b:m(q * 1.2, -8, 3.8, .7, .4, .8, INK) end end,
		glowa = function(h) h:m(0, .2, 8.6, 10.6, 9.6, 1.8, NI) h:m(0, .2, 10.2, 9, 8, .8, PAL.a2niej) for q = -1, 1, 2 do h:m(q * 5.4, .4, 3, .8, 2, 6, NI) end end }
end }

local Bo = require(script.Parent.Azt2b)
for k, q in Bo.T do L.T[k] = q end for k, f in Bo.POC do L.POC[k] = f end for _, q in Bo.STANY do table.insert(L.STANY, q) end
L.startBossa, L.rysujBossa, L.zadaniaBossa, L.duszki, L.GLOSY = Bo.start, Bo.rysuj, Bo.zadania, Bo.duszki, require(script.Parent.Azt2g)
L.SCENKI, L.SMIERC = Bo.SCENKI, Bo.SMIERC
L.BOSS, L.WEJ = "a2wonsz", "the feathered serpent. mostly serpent, a little bit house cat"
L.RADA = "His body is as soft as his head. Kick the sun balls across his tail and he will bite himself."
function L.podloga(ekran) Na.napisy(ekran, O) end
for k, q in Rz do L[k] = q end -- skrzynie, krata, rupiecie, schowki, teren
return L
