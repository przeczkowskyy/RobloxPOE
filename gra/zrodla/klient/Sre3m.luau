--!native
--!optimize 2
-- RAVENGATE TOWN, część druga: wygląd potworów miasteczka. Zachowanie jest w Sre3.luau, wspólne kształty w Sre1n.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local SI, SJ, SC, CZ, CJ, CC = PAL.s3sier, PAL.s3sierj, PAL.s3sierc, PAL.s3czr, PAL.s3czrj, PAL.s3czrc
local BE, BJ, BC, DE, DJ, DC = PAL.s3bel, PAL.s3belj, PAL.s3belc, PAL.s3des, PAL.s3desj, PAL.s3desc
local ZE, ZJ, ST, SS, OK, OJ = PAL.s3zel, PAL.s3zelj, PAL.s3sta, PAL.s3staj, PAL.s3okno, PAL.s3oknoj
local RO, RJ, RC, MI, MJ, MC, SK = PAL.s3dacr, PAL.s3dacrj, PAL.s3dacrc, PAL.s3mied, PAL.s3miedj, PAL.s3miedc, PAL.s3skora
local TY, TJ, TC = PAL.s3tynk, PAL.s3tynkj, PAL.s3tynkc
local kr, tar, oko, nogi, reka, chod, dus = H.kr, H.tar, H.oko, H.nogi, H.reka, H.chod, H.d

-- CAT BURGLAR: kot włamywacz w pasiastej koszulce i masce, z workiem. an: stoi 4, idzie 8 (na paluszkach), mija 2 (susem obok), macha 3 (workiem), liczy 4 (przelicza łup)
function M.zlod(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, prze, l, p, lb, pb = 0, 0, 6, -40, -30, 6, 10
	if an == "idzie" then s, bob = sin(f / 8 * 2 * pi), abs(cos(f / 8 * 2 * pi)) * 1.6 prze = 14 l, p = -90 + s * 14, -90 - s * 14 elseif an == "mija" then prze = 50 l, p = 70, 80 bob = f == 0 and .6 or 2 elseif an == "macha" then prze = ({ -14, 22, 10 })[f + 1] p = ({ -200, -80, -30 })[f + 1] l = ({ -40, 30, 10 })[f + 1] elseif an == "liczy" then prze = 20 l, p, lb, pb = -70 + (f % 2) * 14, -70 - (f % 2) * 14, 20, -20 bob = -.8 else bob = ({ 0, .3, .5, .3 })[f + 1] end
	nogi(o, 1.6, an == "mija" and (f == 0 and 1 or -1) or s, 2, 2.6, SC, CZ, 3)
	local b = o:at(0, 0, (2.2 + bob) * .1, 0, 1, prze, 0)
	-- koszulka w paski, pasek, wytrychy
	for i = 0, 3 do kr(b, 0, 0, i * 1.2, 5 - (i == 3 and .6 or 0), 1.25, i % 2 == 0 and CZ or TJ) end b:m(0, -2.5, .2, 1.4, .5, 1, ZLO) for q = -1, 1, 2 do b:m(q * 1.6, -2.5, -1, .4, .4, 1.4, ST) end
	local h = b:at(0, -.04, .48, 0, 1, -prze * .7 + (an == "liczy" and 16 or 0)) h:m(0, 0, 0, 5.6, 4.8, 4.4, SI) h:m(0, -2.5, .4, 2.4, .8, 1.4, SJ) h:m(0, -3, 1.3, .8, .4, .5, RJ)
	h:m(0, -2.35, 1.8, 5.8, .5, 1.7, CC) for q = -1, 1, 2 do h:m(q * 1.4, -2.6, 2, 1.4, .4, 1.2, an == "liczy" and OK or PAP) h:m(q * (an == "liczy" and 1 or 1.2), -2.8, 2.1, .6, .3, 1, INK) h:m(q * 2.2, .2, 4.2, 1.5, 1.5, 1.8, SI) h:m(q * 2.2, -.5, 4.4, .8, .4, 1, RJ) h:m(q * 2.8, -2, .8, 2, .3, .3, PAP) end
	kr(h, 0, .3, 4, 5, 1, CZ) kr(h, 0, .3, 4.8, 3.8, 1.2, CJ) h:m(0, .3, 5.8, 1, 1, .7, CZ)
	reka(b, -1, 2.6, 3.8, l, lb, CZ, SI, 1.5, 2.8) local r = reka(b, 1, 2.6, 3.8, p, pb, CZ, SI, 1.5, 2.8)
	-- worek: w łapie albo na plecach
	local w = an == "macha" and r:at(.02, -.04, -.4, 0, 1, 20) or b:at(.1, .36, .14, 0, 1, an == "mija" and -30 or 10) kr(w, 0, 0, 0, 5, 1.4, DE) kr(w, 0, 0, 1.2, 5.6, 2.4, DE) kr(w, 0, 0, 3.4, 4, 1, DJ) kr(w, 0, 0, 4.2, 1.8, .7, BC) kr(w, 0, 0, 4.8, 2.6, .8, DJ) w:m(0, -2.9, 1.6, 1.6, .4, 1.8, ZLO) w:m(0, -3.1, 2, .6, .3, 1, INK)
	if an == "liczy" then for i = 0, 2 do b:m(-1 + i, -4.6, 2.6 + ((f + i) % 4) * .7, 1.1, .5, 1.1, ZLO) end end
	for i = 0, 3 do b:m(-1 + sin(i + f * .5) * .8, 2.6 + i, .4 + i * 1.2, 1.2, 1.4, 1.2, i == 3 and CZ or SI) end
	return dus(o, { prog = .45 })
end
-- OWL'S WELL: sowa z nocnej straży, halabarda i latarnia. an: stoi 4, idzie 8, dzga 3, swieci 2
local function latarka(b, x, y, z, on) b:m(x, y, z, 2.6, 2.6, .6, ZE) b:m(x, y, z + .5, 2, 2, 2.4, on and OJ or OK) for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(x + q, y + p, z + .4, .5, .5, 2.6, ZE) end end b:m(x, y, z + 2.9, 2.8, 2.8, .6, ZE) b:m(x, y, z + 3.4, 1.4, 1.4, .8, ZJ) end
function M.sowa(rot, an, f)
	local o = R.model(rot, 1.8)
	local s, bob, prze, l, p, wys = 0, 0, 2, -58, -40, 0
	if an == "idzie" then s, bob = chod(an, f, .5, 1) prze = 8 l = -58 + s * 10 elseif an == "dzga" then prze = ({ -14, 22, 10 })[f + 1] p = ({ 40, -88, -80 })[f + 1] elseif an == "swieci" then l = -96 prze = f == 0 and -8 or 10 else bob = ({ 0, .3, .5, .2 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 2.2 - .8, max(0, s * q) * 1.2, 2.6, 3.4, .9, OK) o:m(q * 1.9, -s * q * 2.2, .6, 1.2, 1.2, 1.4, OK) end
	local b = o:at(0, 0, (1.6 + bob) * .1, 0, 1, prze, s * 5)
	-- pękaty tułów, tunika straży z krukiem, pióra
	kr(b, 0, 0, 0, 7, 1.4, BJ) kr(b, 0, 0, 1.2, 8, 3.8, DE) kr(b, 0, 0, 4.8, 7, 1.8, DE) b:m(0, -3.6, .6, 5.4, 1, 5.6, PAL.s3dact) b:m(0, -3.7, .2, 3.4, 1, 1, PAL.s3dact) b:m(0, -4.2, 2.6, 2.4, .4, 1.6, CZ) b:m(.9, -4.3, 3.8, 1.4, .3, .8, CZ) b:m(0, -3.9, 5.4, 5.8, .8, .8, ZLO) for i = -1, 1 do b:m(i * 2.4, 3.6, 1, 2, .8, 3.4, BJ) end b:m(0, 3.8, -.6, 3.4, 1.4, 2.4, BE)
	local h = b:at(0, 0, .64, 0, 1, -prze * .6) kr(h, 0, 0, 0, 7, 3.6, DJ) for q = -1, 1, 2 do h:m(q * 1.7, -3.2, .5, 3, .8, 3, TY) oko(h, q * 1.6, -3.7, 1, 2.2, an == "swieci" and 1 or 2.4, an == "stoi" and f == 3) h:at(q * .2, -.36, .34, 0, 1, 0, q * -24):m(0, 0, 0, 3, .7, .8, BE) h:m(q * 3, 0, 5.4, 1.2, 1.2, 1.8, DE) end h:m(0, -4, .2, 1.1, 1.2, 1.5, ZLO)
	-- hełm z szerokim rondem
	kr(h, 0, 0, 3.6, 9, .7, ST) kr(h, 0, 0, 4.2, 6, 1.6, ST) kr(h, 0, 0, 5.7, 4, .8, SS) h:m(-1.6, -2.7, 4.4, 1, .4, 1, SS)
	local a = reka(b, -1, 3.4, 5.4, l, 10, DE, OK, 2, 2.8) latarka(a, 0, 0, -3.4, an == "swieci")
	local r = reka(b, 1, 3.4, 5.4, p, -6, DE, OK, 2, 2.8)
	local t = r:at(0, 0, 0, 0, 1, an == "dzga" and (f == 0 and -124 or 0) or -p + 4 - prze) local k = an == "dzga" and f > 0 and -1 or 1
	if k < 0 then t:m(0, 0, -13, .8, .8, 17, BJ) t:m(0, 0, -16.6, .8, 1.4, 4, SS) t:m(0, -1.6, -13.4, .6, 2.8, 3, ST) t:m(0, 1.4, -12.6, .6, 1.6, 1, ST) else t:m(0, 0, -5, .8, .8, 18, BJ) t:m(0, 0, 13, .8, 1.4, 4, SS) t:m(-1.6, 0, 9.4, 2.8, .6, 3.4, ST) t:m(-3, 0, 9, .8, .6, 4.2, SS) t:m(1.4, 0, 10.4, 1.8, .6, 1, ST) t:m(0, 0, 8.6, 1.4, 1.4, .7, ZLO) end
	return dus(o, { prog = .5 })
end
-- BREADWINNER: świnia piekarz z koszem bułek i bagietką. an: stoi 4, idzie 8, rzuca 3, pala 3 (bagietką), je 2
local function bula(o, x, y, z, k) o:m(x, y, z, 2.6 * k, 2 * k, 1.2 * k, PAL.s3chl) o:m(x, y, z + 1 * k, 2 * k, 1.6 * k, .6 * k, PAL.s3chlj) o:m(x, y - .1, z + 1.4 * k, .5 * k, 1.4 * k, .3 * k, TJ) end
function M.piek(rot, an, f)
	local o = R.model(rot, 1.75)
	local s, bob = chod(an, f, .8) local prze, l, p, lb, pb = an == "idzie" and 8 or 2, -50, -26 + s * 26, 10, 8
	if an == "rzuca" then prze = ({ -16, 20, 8 })[f + 1] p = ({ -210, -70, -20 })[f + 1] elseif an == "pala" then prze = ({ -18, 26, 16 })[f + 1] p = ({ -190, -76, -40 })[f + 1] elseif an == "je" then p = -128 + f * 10 pb = -26 end
	nogi(o, 2, s, 2.6, 2.4, DC, SK, 3.6)
	local b = o:at(0, 0, (2 + bob) * .1, 0, 1, prze, s * 5)
	kr(b, 0, 0, 0, 8, 1.4, PAL.s3niem) kr(b, 0, 0, 1.2, 8.8, 3.2, PAL.s3tynkn) kr(b, 0, 0, 4.2, 7.4, 1.8, PAL.s3tynkn) b:m(0, -4, .2, 6, 1, 5, TJ) b:m(0, -4.4, 1.6, 2.6, .4, 1.8, TY) b:m(0, 3.9, 2.4, 3, .8, .8, TJ) for q = -1, 1, 2 do b:m(q * 2, -3.7, 5, .9, 1, 1.4, TJ) b:m(q * 1.4, 4.2, 1, 1, .6, 1.8, TJ) end b:m(-1.4, -4.6, .8, 1.4, .3, .9, TC) b:m(0, 4, 1.4, .8, 1, 1.6, SK) b:m(.6, 4.8, 2.2, .8, .8, .8, SK)
	local h = b:at(0, -.06, .6, 0, 1, -prze * .6) h:m(0, 0, 0, 6.8, 5.6, 5, SK) h:m(0, -3.1, 1, 3.4, 1.4, 2.4, PAL.s3kwi) for q = -1, 1, 2 do h:m(q * .8, -3.9, 1.8, .7, .3, 1, RC) oko(h, q * 2, -2.9, 3, 1.3, 1.4, an == "je" or an == "stoi" and f == 3) h:m(q * 2.6, -2.9, 1, 1, .4, .8, PAL.s3kwi) h:at(q * .3, -.04, .44, 0, 1, 0, q * 34):m(0, 0, 0, 2.2, 1, 2.6, SK) end h:m(0, -3, .2, an == "je" and 2.6 or 1.8, .5, an == "je" and .5 + f * .6 or .5, INK) h:m(0, -3.2, 4.2, .4, .4, .2, INK)
	-- czapka piekarza i wąs z mąki
	kr(h, 0, .2, 4.6, 5.6, 1.2, TJ) kr(h, 0, .2, 5.7, 7, 1.8, TJ) kr(h, .3, .4, 7.4, 5, 1, TJ) h:m(-2.4, -2.4, 6, 1, .5, 1.2, TY)
	local a = reka(b, -1, 3.6, 5.4, l, lb, PAL.s3tynkn, SK, 2.2, 2.8) a:m(-.4, -.6, -2.2, 5, 4, 2, DE) a:m(-.4, -.6, -.6, 5.4, 4.4, .6, DJ) for i = 0, 2 do bula(a, -1.8 + i * 1.5, -.8 + (i % 2) * .8, 0, .8) end
	local r = reka(b, 1, 3.6, 5.4, p, pb, PAL.s3tynkn, SK, 2.2, 2.8)
	if an == "rzuca" then if f == 0 then bula(r, 0, 0, -2, 1.1) end elseif an == "je" then bula(r, 0, -1, -2, 1.1) else local t = r:at(0, 0, 0, 0, 1, an == "pala" and 0 or 76) t:m(0, 0, -10, 1.8, 1.8, 11, PAL.s3chl) t:m(0, -.3, -9.6, 1.2, 1.8, 10, PAL.s3chlj) for i = 0, 3 do t:m(0, -1, -9 + i * 2.4, 1.6, .5, .5, TJ) end t:m(0, 0, -11, 1.2, 1.2, 1.2, PAL.s3chl) end
	return dus(o, { prog = .5 })
end
-- KNOCK KNOCK: drzwi na nóżkach, kołatka zamiast nosa, wycieraczka zamiast języka. an: stoi 4, idzie 8, otwiera 3 (uchyla, wciąga, TRZASK), otwarte 4 (obluzowane po trzaśnięciu)
function M.drzw(rot, an, f)
	local o = R.model(rot, 1.9)
	local s, bob, prze, ot = 0, 0, 0, 0
	if an == "idzie" then s, bob = chod(an, f, .6, 1) prze = 5 elseif an == "otwiera" then ot = ({ 40, 118, 0 })[f + 1] prze = ({ -4, 12, -8 })[f + 1] elseif an == "otwarte" then ot = 96 + ({ 0, 14, 0, -14 })[f + 1] prze = -5 end
	for q = -1, 1, 2 do o:m(q * 2.6, -s * q * 2.2 - .5, max(0, s * q) * 1.4, 3, 4, 1.4, BC) o:m(q * 2.6, -s * q * 2.2, 1.2, 1.6, 1.6, 1.8, BJ) end
	local b = o:at(0, 0, (2.4 + bob) * .1, 0, 1, prze, an == "otwarte" and sin(f * pi / 2) * 6 or s * 7)
	-- kamienna futryna z łukiem, daszek, numer, doniczka
	b:m(0, 1, 0, 10.6, 3.4, 1.4, PAL.s3kamc) for q = -1, 1, 2 do for i = 0, 5 do b:m(q * 4.6, .8, 1.2 + i * 1.9, 1.9 + (i % 2) * .4, 3.6, 1.8, i % 2 == 0 and PAL.s3kam or PAL.s3kamj) end b:m(q * 3.4, .8, 12.2, 2.4, 3.6, 1.6, PAL.s3kamj) end b:m(0, .8, 13, 6, 3.6, 1.7, PAL.s3kam) b:m(0, .4, 13.4, 2, 3.6, 1.8, PAL.s3kamj) for i = 0, 2 do b:m(0, .2, 14.8 + i * .8, 12.4 - i * 3, 5.4 - i * 1.2, .9, i % 2 == 0 and RO or RC) end
	b:m(0, 1.8, 1.2, 7.4, 1, 11.8, CC)
	if ot > 10 then -- ciemność z zębatą paszczą, oczami i wycieraczką
		for i = 0, 3 do b:m(-2.6 + i * 1.8, .8, 1.2, 1.2, .8, 1.6, PAP) b:m(-2.6 + i * 1.8, .8, 10.4, 1.2, .8, 1.6, PAP) end for q = -1, 1, 2 do b:m(q * 1.7, .9, 7, 1.8, .4, 1.8, an == "otwarte" and f % 2 == 1 and PAL.s3zol or OK) b:m(q * 1.5, .6, 7.2, .7, .3, 1, INK) end
		local t = b:at(0, -.06, .1, 0, 1, an == "otwarte" and 10 or -8) t:m(0, -2.4, 0, 5, 6, .7, RJ) t:m(0, -5.4, -.3, 4.4, 1.4, .7, RJ) t:m(0, -2.6, .7, 3.4, 3.6, .15, TJ)
	end
	-- skrzydło drzwi na lewym zawiasie
	local d = b:at(-.36, -.1, .12, -ot) for i = 0, 4 do d:m(.8 + i * 1.45, 0, 0, 1.4, 1.2, 11.6, i % 2 == 0 and PAL.s3dact or PAL.s3dactc) end for i = 0, 1 do d:m(3.6, -.4, 1.6 + i * 7.6, 7.2, 1.1, .9, ZE) end d:m(6.6, -1, 4.6, .9, .9, 1.1, ZLO)
	for q = -1, 1, 2 do d:m(3.6 + q * 1.8, -.7, 6.8, 2.4, .5, 2.4, OK) d:m(3.6 + q * 1.8 - q * .4, -1, 7, .9, .4, 1.6, INK) d:at(.36 + q * .18, -.09, .95, 0, 1, 0, an == "otwarte" and q * 18 or q * -22):m(0, 0, 0, 3, .6, .9, BC) end
	local kn = an == "stoi" and ({ 0, 26, 0, 26 })[f + 1] or 0 d:m(3.6, -.9, 5.6, 1.6, .8, 1.2, ZLO) local n = d:at(.36, -.12, .58, 0, 1, -kn) n:m(0, 0, -2.8, 2.6, .6, .7, ZLO) for q = -1, 1, 2 do n:m(q * 1.1, 0, -2.4, .6, .6, 2.6, ZLO) end
	return dus(o, { prog = .55 })
end
-- MINOR PEST: mała myszka z kanału w kasku z orzecha. an: stoi 4, idzie 8, gryzie 3
function M.mysz(rot, an, f)
	local o = R.model(rot, 1.4)
	local s, bob, prze = 0, 0, 6 if an == "idzie" then s, bob = chod(an, f, 1, 1) prze = 16 elseif an == "gryzie" then prze = ({ -20, 34, 12 })[f + 1] bob = ({ 0, 1.4, 0 })[f + 1] else bob = ({ 0, .2, .4, .2 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 1.3, -s * q * 1.6 - .4, max(0, s * q), 1.6, 2.4, .8, RJ) end
	local b = o:at(0, 0, (.8 + bob) * .1, 0, 1, prze) kr(b, 0, .4, 0, 5, 2.6, SJ) kr(b, 0, .4, 2.4, 4, 1, SJ) b:m(0, -1.9, .3, 2.6, .6, 2, PAP)
	local h = b:at(0, -.1, .3, 0, 1, -prze * .5) h:m(0, 0, 0, 4, 3.6, 3, SJ) h:m(0, -2.2, .3, 2, 1.4, 1.4, SJ) h:m(0, -3, 1, .8, .6, .7, RJ) for q = -1, 1, 2 do oko(h, q * 1, -1.9, 1.5, .9, 1.2, an == "stoi" and f == 3) h:m(q * 2.2, .3, 2, 2.2, .7, 2.2, SI) h:m(q * 2.2, -.1, 2.3, 1.4, .3, 1.5, RJ) h:m(q * .4, -3, -.4, .6, .4, 1, PAP) end kr(h, 0, .1, 2.8, 3.8, 1, MI) kr(h, 0, .1, 3.7, 2.6, .7, MC) h:m(0, .1, 4.3, .5, .5, .9, BE)
	for q = -1, 1, 2 do b:m(q * 2, -1.6, 1.4, .8, 1.6, .8, RJ) end for i = 0, 4 do b:m(sin(i * .9 + f * .8) * .9, 2.8 + i * 1.1, .4 + i * .4, .7, 1.3, .7, RJ) end
	return dus(o, { prog = .45 })
end
-- gniazdo THE GRATE ESCAPE: krata kanału, spod której wyłażą myszy. f = 0..3, z = 1 cała, 2 pęknięta
function M.krat(f, z)
	local o = R.model(45, 1.9) for i = 0, 11 do local a = i * pi / 6 o:at(cos(a) * .66, sin(a) * .66, 0, math.deg(a) + 90):m(0, 0, 0, 3.6, 2.6, i % 3 == 0 and 2 or 1.6, i % 2 == 0 and PAL.s3kam or PAL.s3kamj) end
	kr(o, 0, 0, 0, 12.4, .4, CC) for i = 0, 3 do local e = ({ 0, .5, 1, .5 })[(f + i) % 4 + 1] for q = -1, 1, 2 do o:m(({ -3, 2.6, -1.4, 3.4 })[i + 1] + q * .7, ({ 1, 2.4, 3.6, -.6 })[i + 1], .5, .9, .5, 1 + e * .4, OK) end end
	-- krata uchylona, mysz ją podpiera
	local k = o:at(0, .56, .16, 0, 1, z == 2 and -44 or -14 - ({ 0, 4, 8, 4 })[f + 1]) for i = -2, 2 do k:m(i * 2.3, -5.6, 0, .9, 11.4 - abs(i) * 1.6, .9, i % 2 == 0 and ZJ or ZE) end for i = 0, 2 do k:m(0, -2 - i * 3.4, .1, 10.4 - abs(i - 1) * 1.4, .9, .8, ZE) end if z == 2 then k:m(2.4, -8, -.2, 3, 2, 1.3, CC) end
	local h = o:at(0, -.36, ({ .1, .2, .34, .2 })[f + 1]) h:m(0, 0, 0, 4, 3.6, 3, SJ) h:m(0, -2.2, .4, 2, 1.2, 1.4, SJ) h:m(0, -2.9, 1, .8, .5, .6, RJ) for q = -1, 1, 2 do oko(h, q, -1.9, 1.6, .9, 1.1, f == 3) h:m(q * 2.2, .4, 2, 2, .6, 2, SI) h:m(q * 2.6, -1.8, 1.6, 1, 1, 1.2, RJ) end
	for i = 0, 2 do o:m(-5 + i * .9, -5.6 - i * .4, 0, 1.4, 1.2, 1 + i * .5, PAL.s3zie) end o:m(5.4, -4.6, 0, 3, 2, .4, PAL.s3zii) o:m(6.4, -5.4, 0, 1.6, 1.4, .5, PAL.s3zii)
	return dus(o)
end
-- CRY WOLF: wilk herold w trójgraniastym kapeluszu, z dzwonkiem i ogłoszeniem. an: stoi 4 (czyta), idzie 8, dzwoni 4, wyje 3, skok 3
function M.wilk(rot, an, f)
	local o = R.model(rot, 1.8)
	local s, bob = chod(an, f, .9) local prze, l, p, lb, pb, gl = an == "idzie" and 8 or 0, -64, -30 - s * 24, 8, 12, 0
	if an == "dzwoni" then p = -150 pb = ({ -10, 24, -10, 24 })[f + 1] l = -80 elseif an == "wyje" then gl = ({ 10, -44, -30 })[f + 1] prze = ({ 12, -12, -8 })[f + 1] l, p = ({ -30, 30, 20 })[f + 1], ({ -30, 30, 20 })[f + 1] elseif an == "skok" then prze = ({ 26, 40, 20 })[f + 1] bob = ({ -1, 2.4, -.4 })[f + 1] l, p = ({ 30, -130, -70 })[f + 1], ({ 30, -140, -60 })[f + 1] elseif an == "stoi" then gl = ({ 6, 6, -4, -4 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 2.6 - .8, max(0, s * q) * 1.4, 2.4, 3.6, 1.2, SI) o:m(q * 1.9, -s * q * 2.6, 1, 2, 2, 2.6, SI) o:m(q * 1.9, -s * q * 2.6, 2.8, 2.6, 2.6, 1.6, TJ) end
	local b = o:at(0, 0, (4 + bob) * .1, 0, 1, prze, s * 4)
	-- czerwony surdut ze złotymi guzikami, żabot, ogon
	b:m(0, 0, 0, 6.4, 4.6, 5.4, RO) b:m(0, 0, 4.6, 7.2, 5, 1.6, RO) for q = -1, 1, 2 do b:m(q * 2.2, .8, -2.4, 2.4, 4, 2.8, RC) b:m(q * 1.2, -2.5, .6, .6, .4, 4.6, ZLO) for i = 0, 2 do b:m(q * 2.1, -2.5, 1 + i * 1.5, .6, .4, .6, ZLO) end end b:m(0, -2.6, .4, 1.8, .4, 5, TJ) for i = 0, 2 do b:m(0, -3 - i * .1, 5 - i, 2.4 - i * .5, .7, 1, PAP) end for i = 0, 3 do b:m(sin(f * .8 + i * .5) * .8, 3 + i * 1.2, 1 - i * .5, 2 - (i == 3 and .6 or 0), 1.6, 2, i == 3 and PAP or SI) end
	local h = b:at(0, -.06, .62, 0, 1, gl - prze * .6) h:m(0, 0, 0, 5.8, 5, 4.6, SI) h:m(0, -3.4, .6, 3, 3.4, 1.7, SJ) h:m(0, -5.2, 1.8, 1.3, .8, .9, INK) h:m(0, -3.2, -.4 - (an == "wyje" and f > 0 and 1 or an == "dzwoni" and f % 2 == 0 and .9 or 0), 2.6, 3, .9, PAP) for q = -1, 1, 2 do oko(h, q * 1.6, -2.6, 2.6, 1.3, 1.4, an == "wyje" and f > 0 or an == "stoi" and f == 3) h:m(q * 1.6, -2.7, 4, 1.8, .6, .6, SC) h:m(q * 3.1, -.6, .4, .8, 3, 2.6, PAP) h:m(q * 2.2, .8, 4.2, 1.6, 1.4, 2.6, SI) h:m(q * .9, -4.8, .2, .6, .5, .9, PAP) end
	-- trójgraniasty kapelusz z piórem
	h:m(0, 0, 4.4, 7.4, 6.4, .7, CZ) kr(h, 0, .2, 5, 4.4, 1.8, CZ) h:m(0, 2.6, 5, 7, 1, 1.8, CJ) for q = -1, 1, 2 do h:at(q * .24, -.16, .5, q * 32):m(0, 0, 0, 5, .9, 1.7, CJ) h:at(q * .24, -.16, .66, q * 32):m(0, 0, 0, 5.2, 1, .5, ZLO) end h:at(.26, .1, .6, 0, 1, 10, 26):m(0, 0, 0, 1, 1.4, 5, RJ)
	local a = reka(b, -1, 3.2, 5.6, l, lb, RO, SI, 2, 3) local z = a:at(0, -.02, 0, 0, 1, an == "wyje" and 0 or -l - prze - 6) z:m(.6, -.8, -3.6, 4.6, .4, 6.4, TJ) for q = 0, 1 do z:m(.6, -.8, -4 + q * 6.6, 5.2, 1, 1, TC) end for i = 0, 3 do z:m(.6, -1.1, -2.2 + i * 1.2, 3.2 - i % 2, .2, .4, CZ) end
	local r = reka(b, 1, 3.2, 5.6, p, pb, RO, SI, 2, 3) local d = r:at(0, 0, 0, 0, 1, an == "dzwoni" and 150 or 0, an == "dzwoni" and -pb * 2 or 0) d:m(0, 0, -1.6, .8, .8, 2, BE) kr(d, 0, 0, -3, 2, 1.4, ZLO) kr(d, 0, 0, -4.4, 3, 1.5, ZLO) kr(d, 0, 0, -5, 3.6, .7, MJ) d:m(0, 0, -5.8, 1, 1, .9, ZE)
	return dus(o, { prog = .5 })
end
local function kulka(f, k, c, j) local o = R.model(45 + f * 30, 1.5) kr(o, 0, 0, 0, 2 * k, .8 * k, c) kr(o, 0, 0, .7 * k, 2.6 * k, 1.2 * k, c) kr(o, 0, 0, 1.8 * k, 1.8 * k, .7 * k, j) return dus(o, { prog = .45 }) end M.kulka = kulka
M.POC = {
	s3bula = function(f) local o = R.model(45 + f * 50, 1.5) local b = o:at(0, 0, .1, 0, 1, f * 40) bula(b, 0, 0, 0, 1.1) return dus(o, { prog = .45 }) end,
	s3okrz = function(f) local o = R.model(f * 40, 1.2) o:m(0, 0, 0, 1.6, 1.3, 1.2, f % 2 == 0 and PAL.s3chl or PAL.s3chlj) return dus(o, { prog = .45 }) end,
	-- HEAR YE: latająca nutka i zwitek
	s3nuta = function(f) local o = R.model(45, 1.4) local b = o:at(0, 0, ({ 0, .1, .2, .1 })[f + 1], 0, 1, 0, ({ -12, 0, 12, 0 })[f + 1]) b:m(0, 0, 0, 2.2, 1, 1.6, ZLO) b:m(.9, 0, .8, .6, .8, 4.4, ZLO) b:m(1.8, 0, 4.2, 2.2, .8, 1.2, ZLO) return dus(o, { prog = .45 }) end,
}
M.WYG = {
	s3zlod = { f = M.zlod, n = { stoi = 4, idzie = 8, mija = 2, macha = 3, liczy = 4 }, osiem = { mija = true, macha = true }, st = { s3mija = { "mija", 2, .28 }, s3worek = { "macha", 3, .3 }, s3liczy = { "liczy", 4, tempo = 6 } } },
	s3sowa = { f = M.sowa, n = { stoi = 4, idzie = 8, dzga = 3, swieci = 2 }, osiem = { dzga = true, swieci = true }, st = { s3dzga = { "dzga", 3, .36 }, s3swie = { "swieci", 2, .5 } } },
	s3piek = { f = M.piek, n = { stoi = 4, idzie = 8, rzuca = 3, pala = 3, je = 2 }, osiem = { rzuca = true, pala = true }, st = { s3rzuc = function(w) return "rzuca", min(2, floor((w.t % .5) / .17)) end, s3pala = function(w) return "pala", min(2, floor((w.t % .62) / .24)) end, s3je = { "je", 2, tempo = 7 } } },
	s3drzw = { f = M.drzw, n = { stoi = 4, idzie = 8, otwiera = 3, otwarte = 4 }, osiem = { otwiera = true, otwarte = true }, st = { s3wcia = function(w) return "otwiera", w.t < .3 and 0 or w.t < 1.15 and 1 or 2 end, s3luzne = { "otwarte", 4, tempo = 5 } } },
	s3mysz = { f = M.mysz, n = { stoi = 4, idzie = 8, gryzie = 3 }, osiem = { gryzie = true }, st = { s3gryz = { "gryzie", 3, .2 } } },
	s3krat = { f = M.krat, gniazdo = true },
	s3wilk = { f = M.wilk, n = { stoi = 4, idzie = 8, dzwoni = 4, wyje = 3, skok = 3 }, osiem = { skok = true, dzwoni = true }, st = { s3hear = { "dzwoni", 4, tempo = 10 }, s3wyje = { "wyje", 3, .3 }, s3skok = { "skok", 3, .32 } } },
}
return M
