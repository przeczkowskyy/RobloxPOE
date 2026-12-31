--!native
--!optimize 2
-- MIRAGE OASIS: rzeczy na planszy (0,1 klocka, przód patrzy na -y): skrzynie z lotosem, brama ze strumieni wody, malowany parawan zamiast muru, rupiecie, skarbonka-hipopotam, ołtarzyk z poduszką, schowki, zejście do cysterny, perła, kaczka i ratownik Paddles.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local E = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP, ZL, ZC, ZJ = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.blyskj
local KA, KC, WO, WJ, PL, PC = PAL.p2kaf, PAL.p2kafc, PAL.p2woda, PAL.p2wodaj, PAL.p2plyt, PAL.p2plytc
local function owal(o, x, y, z, w, d, h, c) o:m(x, y, z, w, d * .52, h, c) o:m(x, y, z, w * .56, d, h, c) o:m(x, y, z, w * .84, d * .84, h, c) end
local function zlotko(o, x, y, z) o:m(x, y, z, 2, 2, .9, ZL) o:m(x + 1.6, y + .8, z + .2, 1.6, 1.6, .8, ZJ) end
local function lisc(o, x, y, z, a, dl, op, k) local s = o:at(x * .1, y * .1, z * .1, a, 1, 0) s:m(0, -dl * .3, 0, 2.6, dl * .6, .8, k) local t = s:at(0, -dl * .055, 0, 0, 1, op) t:m(0, -dl * .3, 0, 2, dl * .6, .8, k) t:m(0, -dl * .62, 0, 1, dl * .2, .7, k) end -- liść palmy: a = w którą stronę, op = jak opada

-- ---------- skrzynie ----------
-- turkusowy kufer z kafelków z lotosem na wieku; ukryta = kokosowa skrzyneczka przykryta liściem; po bossie = złoty kwiat lotosu, który się rozchyla
function E.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.8 or 1.25)
	if zl then
		owal(o, 0, 0, 0, 21, 17, 1.4, KC) owal(o, 0, 0, 1.2, 18, 14.6, 1, WJ) owal(o, 0, 0, 2, 11, 9.4, 3, ZC) owal(o, 0, 0, 4.6, 8.4, 7.4, 1.4, ZL)
		if e > 0 then owal(o, 0, 0, 6, 5.6, 5.6, 4.8, PAP) o:m(-1.2, -1.6, 9.6, 1.8, 1.4, 1, WJ) for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 4.2, sin(a) * 3.6, 6, 1.8, 1.8, 1.2, i % 2 == 0 and ZL or ZJ) end end
		for w = 0, 1 do for i = 0, 7 do
			local a = i * 45 + w * 22.5 local q = o:at(sin(math.rad(a)) * (w == 0 and .42 or .3), -cos(math.rad(a)) * (w == 0 and .42 or .3), .36 + w * .1, a, 1, (w == 0 and 12 or -8) + e * (w == 0 and 15 or 17))
			q:m(0, 0, 0, 4.6, 1.2, 4.6, w == 0 and PAL.p2lotos or PAL.p2flamj) q:m(0, .1, 4.4, 3.4, 1.1, 2.4, PAL.p2flamj) q:m(0, .2, 6.6, 1.6, 1, 1.4, PAP)
		end end
		return R.duszek(o, { prog = .5, hatch = true })
	end
	local a, b = uk and PAL.pien or KA, uk and PAL.buryp or KC
	o:m(0, 0, 0, 15, 10, 7, a) o:m(0, 0, 0, 15.7, 10.7, 1.4, uk and PAL.skoraj or ZC)
	if uk then for i = -3, 3 do o:m(i * 2.1, -5.1, 1.4, .7, .5, 5, b) end else for i = -2, 2 do o:m(i * 2.7, -5.1, 2.1, 2.1, .5, 2, i % 2 == 0 and PAP or PAL.pindygo) o:m(i * 2.7, -5.1, 4.4, 2.1, .5, 1.8, i % 2 == 0 and PAL.pindygo or PAP) end end
	for q = -1, 1, 2 do o:m(q * 6.8, 0, 0, 1.7, 11, 7.3, uk and PAL.skoraj or ZL) end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, ZL) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and ZJ or ZC) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.6, 10.6, 1.8, a) w:m(0, -5, 1.7, 13.4, 8.4, 1.2, a) for q = -1, 1, 2 do w:m(q * 6.8, -5, 0, 1.8, 11.2, 2.6, uk and PAL.skoraj or ZL) end
	if uk then for i = -1, 1 do lisc(w, i * 2.4, -5, 3, i * 60 + 10, 9, 14, i == 0 and PAL.ppalma or PAL.drzewo2) end
	else for i = 0, 5 do local s = w:at(0, -.5, .28, i * 60, 1, -24) s:m(0, -2.4, 0, 2, 3.6, .9, i % 2 == 0 and PAL.p2lotos or PAL.p2flamj) end w:m(0, -5, 3, 2.2, 2.2, 1.6, ZL) end
	w:m(0, -10.6, -1.8, 3, .9, 3, ZL) w:m(0, -11, -1.2, 1, .4, 1.4, INK)
	return R.duszek(o, { prog = .5 })
end
-- palmowy pień, który leży na ziemi (tylko jako miraż)
function E.pien()
	local o = R.model(24, 1.3)
	for i = 0, 6 do owal(o:at((i - 3) * .32, 0, .3, 0, 1, 0, 90), 0, 0, -1.6, 6 - i % 2 * .7, 6 - i % 2 * .7, 3.3, i % 2 == 0 and PAL.pien or PAL.skoraj) end
	for i = 0, 3 do lisc(o, 11, 0, 4, 50 + i * 34, 9, 24, i % 2 == 0 and PAL.ppalma or PAL.drzewo2) end for q = -1, 1, 2 do owal(o, 9 + q, q * 2.4 - 2, 0, 3.4, 3.4, 3, PAL.buryp) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę zamykają strumienie wody z rynienki; e = wysokość 0..6
function E.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 5.4, 10, 1.4, PL) o:m(0, 0, 1.3, 3.2, 10, .3, e > 0 and WJ or KC) for i = -1, 1 do o:m(0, i * 3.3, 1.2, 2.6, 2, .9, ZC) end
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -1, 1 do
		local q = h + (i == 0 and 2 or 0)
		o:m(0, i * 3.3, 2, 2, 2, q, WO) o:m(.6, i * 3.3 - .6, 2, .8, .8, q, PAP) o:m(0, i * 3.3, 2 + q * .55, 2.6, 2.6, q * .3, WJ) o:m(0, i * 3.3, 1.6 + q, 3.6, 3.6, 1.6, PAP) o:m(0, i * 3.3 + 1.6, 1 + q, 1.4, 1.2, 1.4, WJ) o:m(0, i * 3.3 - 1.6, .4 + q, 1.4, 1.2, 1.4, WJ)
	end
	return R.duszek(o, { prog = .5 })
end
-- ukryte przejście zasłania malowany parawan: udaje mur, ale palma na nim jest płaska, a słońce ma uśmiech; u = ile razy oberwał
function E.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for i = -1, 1 do
		local s = o:at((i % 2 == 0 and .12 or -.12), i * 1.33, 0, i * 9, 1, 0) local dz = u > 0 and i == 0 or u > 1
		for q = -1, 1, 2 do s:m(0, q * 6.2, 0, 2, 1.4, u > 1 and i ~= 0 and 13 or 23, PAL.pien) end s:m(0, 0, 1, 1.4, 12, 1.4, PAL.pien)
		if u < 2 then s:m(0, 0, 21.4, 1.8, 13.4, 1.8, PAL.skoraj) end
		if not dz then
			-- malowidło jest z obu stron: niebo, piasek, uśmiechnięte słońce i dwie palmy
			s:m(0, 0, 2.2, .9, 11.4, 19.4, PAL.p2wodaj)
			for v = -1, 1, 2 do
				s:m(v * .5, 0, 2.2, .5, 11.4, 5, PAL.p2pias) s:m(v * .6, 2 * i, 6.4, .5, 7, 1.6, PAL.p2pias) s:m(v * .6, -3 * i, 7, .5, 4, 1.4, PAL.p2woda)
				if i == 0 then s:m(v * .7, 0, 12, .5, 7, 5, PAL.ppiasekj) s:m(v * .7, 0, 11, .5, 5, 7, PAL.ppiasekj) for q = -1, 1, 2 do s:m(v, q * 1.4, 14.6, .5, 1, 1.4, INK) s:m(v, q * 1.8, 13, .5, .9, .9, INK) end s:m(v, 0, 12.2, .5, 3, .9, INK)
				else s:m(v * .8, -i, 3, .5, 1.6, 11, PAL.pien) for q = -1, 1 do s:m(v * .9, -i + q * 3, 13.6 - abs(q) * 1.8, .5, 3.4, 2, PAL.ppalma) end s:m(v, -i, 12.6, .5, 1.6, 1.6, PAL.buryp) end
			end
		else
			-- podarte płótno zwisa z ramy
			if u < 2 or i == 0 then s:m(0, -4, 12, .8, 3, 9, PAL.p2wodaj) s:m(.2, 3.6, 15, .8, 3.4, 6.6, PAL.p2wodaj) end s:m(0, 0, 2.2, .8, 11, 3, PAL.p2pias) s:at(.06, .1, .2, 0, 1, 0, 40):m(0, 0, 0, 5, 3, .7, PAL.ppiasekj)
		end
	end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- rupiecie: 1 kokosy, 2 donica z lotosem, 3 stos poduszek, 4 arbuz ----------
E.RUP = { 1, 3, 2, 4, 1 }
E.RUPKOL = { { PAL.buryp, PAP, PAL.skoraj }, { KA, PAL.p2lotos, WJ }, { PAL.czer, PAP, PAL.pindygo }, { PAL.czerj, PAL.drzewo2, INK } }
function E.rupiec(typ, f)
	local o = R.model(f * 17 - 20, 1.1)
	local function kokos(x, y, z, r, p) owal(o, x, y, z, r * .8, r * .8, r * .25, PAL.buryp) owal(o, x, y, z + r * .22, r, r, r * .45, PAL.pien) if p then owal(o, x, y, z + r * .6, r * .9, r * .9, .6, PAP) owal(o, x, y, z + r * .68, r * .55, r * .55, .4, WJ) else owal(o, x, y, z + r * .64, r * .7, r * .7, r * .2, PAL.pien) for q = -1, 1, 2 do o:m(x + q * .9, y - r * .5, z + r * .5, .8, .3, .8, INK) end o:m(x, y - r * .5, z + r * .3, .8, .3, .7, INK) end end
	if typ == 1 then
		kokos(-3.6, 1, 0, 7.4) kokos(3.8, .4, 0, 7) kokos(.2, -4, 0, 6.6, f == 2) if f ~= 1 then kokos(.4, .6, 5.4, 6.6, f == 3) end
	elseif typ == 2 then
		local a = ({ KA, PAL.pindygo, PAP })[f] owal(o, 0, 0, 0, 9, 9, 1.6, KC) owal(o, 0, 0, 1.4, 13, 13, 5, a) owal(o, 0, 0, 3, 13.4, 13.4, 1.4, ZL) owal(o, 0, 0, 6.2, 14, 14, 1.2, KC) owal(o, 0, 0, 7.2, 11.4, 11.4, .3, WO) owal(o, -2.4, 1.6, 7.4, 5.6, 5, .5, PAL.ppalma) owal(o, 3, 2.4, 7.4, 4, 4, .5, PAL.drzewo2)
		for i = 0, 5 do local s = o:at(.06, -.12, .78, i * 60 + f * 20, 1, -38) s:m(0, -2, 0, 2.2, 3.4, .9, i % 2 == 0 and PAL.p2lotos or PAL.p2flamj) end o:m(.6, -1.2, 8.4, 1.8, 1.8, 1.8, ZL)
	elseif typ == 3 then
		for i = 0, 3 do local k = ({ PAL.czer, PAL.pindygo, PAL.p2lotos, PAL.pturkus })[(i + f) % 4 + 1] local s = o:at((i % 2) * .1 - .05, 0, i * .33, i * 26 - 20, 1, 0) owal(s, 0, 0, 0, 13 - i, 12 - i, 1.2, k) s:m(0, 0, .8, 12 - i, 11 - i, 1.9, k) owal(s, 0, 0, 2.4, 10 - i, 9 - i, .9, k) for a = -1, 1, 2 do for b = -1, 1, 2 do s:m(a * (6 - i * .5), b * (5.5 - i * .5), 1, 1.4, 1.4, 1.4, ZL) end end end o:m(0, 0, 13, 2.4, 2.4, .7, ZL)
	else
		if f == 3 then owal(o, 0, 0, 0, 12, 11, 1.4, PAL.drzewo2) owal(o, 0, 0, 1.3, 11, 10, .7, PAP) owal(o, 0, 0, 1.9, 10, 9, 1.4, PAL.czerj) for i = 0, 4 do o:m(cos(i * 1.3) * 3, sin(i * 1.3) * 2.6, 3.2, .8, .8, .3, INK) end
		else owal(o, 0, 0, 0, 9, 8, 1.6, PAL.drzewo1) owal(o, 0, 0, 1.4, 13, 11, 2.4, PAL.drzewo2) owal(o, 0, 0, 3.6, 13.6, 11.6, 3, PAL.drzewo2) owal(o, 0, 0, 6.4, 11, 9.4, 2, PAL.drzewo2) for i = -2, 2 do o:m(i * 2.4, -(5.6 - abs(i) * .8), 2, 1, .6, 5, PAL.drzewo1) o:m(i * 2.4, 0, 8.2, .9, 7 - abs(i), .5, PAL.drzewo1) end o:m(.4, 0, 8.6, .8, .8, 2, PAL.pien) end
	end
	return R.duszek(o, { prog = .5 })
end

-- ---------- strzeżona skrzynia: skarbonka-hipopotam z kafelków, w kole ratunkowym ----------
function E.strongbox(stan, f)
	local o = R.model(0, 1.95)
	owal(o, 0, 0, 0, 23, 19, 1.6, PC) owal(o, 0, 0, 1.4, 20, 16, .6, WJ)
	for q = -1, 1, 2 do o:m(q * 5, -4, 1.6, 4, 4.4, 3, KC) o:m(q * 5, 4, 1.6, 4, 4, 3, KC) end
	owal(o, 0, 1, 4, 17, 14.6, 6, KA) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 9.4, 1 + sin(a) * 7.8, 5, 4.8, 4.2, 3.6, i % 2 == 0 and PAL.czer or PAP) end
	for i = -1, 1 do o:m(i * 4, 5.4, 10, 2.6, 2.6, .8, i == 0 and PAL.pindygo or PAP) end
	-- paszcza: dolna szczęka, górna otwiera się jak wieko
	local roz = max(0, stan - 1)
	o:m(0, -5.6, 3.4, 12.6, 8.4, 3.2, KA) o:m(0, -9.6, 4.6, 11, .8, 2, WJ) for q = -1, 1, 2 do o:m(q * 4.2, -9.4, 6.2, 1.7, 1.4, 1.8, PAP) end
	if roz > 0 then o:m(0, -5.4, 6.4, 11, 7, .6, PAL.p2flamc) o:m(0, -5, 6.8, 9, 5.6, .8 + roz * .3, ZL) for i = 0, 4 do o:m(-3.4 + i * 1.7, (i % 2) * 2.6 - 6.4, 7.6 + roz * .3, 1.6, 1.6, .9, i % 2 == 0 and ZJ or ZC) end end
	local w = o:at(0, .1, .7, 0, 1, roz * -17)
	w:m(0, -5.4, 0, 14, 11, 4, KA) w:m(0, -5.2, 3.8, 12, 9.4, 1.6, KA) w:m(0, -11, .6, 11, .8, 2.6, WJ) for q = -1, 1, 2 do w:m(q * 3, -11.4, 1.8, 1.8, .6, 1.4, INK) w:m(q * 3.6, -4, 5.2, 3.6, 3, 2.6, KA) w:m(q * 3.6, -5.6, 5.6, 2.4, .5, 1.8, stan == 1 and (f % 2 == 0 and PAL.czer or PAL.czerj) or stan == 0 and INK or ZL) if stan == 0 then w:m(q * 3.6, -5.7, 6.4, 2.6, .5, .9, KC) end w:m(q * 6, -.4, 4.6, 2, 1.6, 3, KC) w:m(q * 6, -1.1, 5.2, 1, .4, 1.6, PAL.p2flamj) end
	w:m(0, -6, 5.4, 5, 1.2, .5, INK) w:m(0, -6, 5.3, 7, 2.4, .4, ZC) -- szpara na monety
	return R.duszek(o, { prog = .5, hatch = true })
end
-- ---------- koci ołtarzyk: ość na poduszce pod małym białym pawilonem, za nią kot w fezie; 0 = czeka, 1 = fale, 2 = zgasł ----------
function E.oltarz(stan, f)
	local o = R.model(0, 1.75)
	o:m(0, 0, 0, 23, 21, 1.6, PC) o:m(0, 0, 1.6, 19, 17, 5, PL) for i = -3, 3 do o:m(i * 2.6, -8.6, 2.6, 2, .5, 2.8, i % 2 == 0 and KA or PAL.pindygo) o:m(9.6, i * 2.4, 2.6, .5, 1.8, 2.8, i % 2 == 0 and KA or PAL.pindygo) end o:m(0, 0, 6.6, 20, 18, 1, PAP)
	owal(o, 0, -3.4, 7.4, 11.6, 8, 1, PAL.czer) o:m(0, -3.4, 8, 10.4, 7, 1.6, PAL.czer) for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 5.2, -3.4 + b * 3.4, 8, 1.3, 1.3, 1.3, ZL) end end
	o:m(0, -3.4, 9.6, 8, 1, 1, PAP) for i = -1, 2 do o:m(i * 1.6 - .4, -3.4, 9.6, .7, 4.2 - abs(i) * .5, .8, PAP) end o:m(-4.2, -3.4, 9.6, 2.2, 2.4, 1.5, PAP) o:m(4, -3.4, 9.6, 1, 3.4, 1, PAP)
	local K, S = stan == 1 and PAL.p2dymc or PAL.czarnyp, stan == 1 and (f % 2 == 0 and PAL.czerj or ZJ) or stan == 0 and WJ or INK
	o:m(0, 4.6, 7.6, 7, 5.4, 7.6, K) o:m(0, 1.9, 11, 5.4, .8, 1.4, ZL) o:m(0, 4, 15, 7.8, 5.8, 5.2, K) for q = -1, 1, 2 do o:m(q * 2.7, 4.4, 20, 2.2, 2, 2.4, K) o:m(q * 1.9, .9, 17, 1.8, .5, 1.6, S) o:m(q * 4.8, 1.4, 16, 2, .4, .4, PAP) end o:m(0, .9, 15.8, 1, .5, .7, PAL.roz)
	o:m(0, 4, 20, 4, 4, 3.4, PAL.czer) o:m(0, 4, 23.4, 1, 1, .8, ZL) o:m(2.4, 3.4, 20.6, .6, .6, 2.8, ZL)
	for q = -1, 1, 2 do
		o:m(q * 8, 5.6, 7.6, 1.8, 1.8, 20, PL) o:m(q * 8, 5.6, 26, 3, 3, 1.2, ZC)
		o:m(q * 7.6, -4, 7.6, 3, 3, .7, ZC) local k = stan == 1 and PAL.czer or stan == 0 and PAL.ppiasekj or KC o:m(q * 7.6, -4, 8.3, 2.4, 2.4, 3 + (stan < 2 and (f + q) % 2 * .5 or 0), k) o:m(q * 7.6, -4, 11.4, 3, 3, .8, ZC) o:m(q * 7.6, -4, 12.2, 1, 1, .9, ZL)
	end
	owal(o, 0, 5.6, 27, 20, 9, 1.4, KA) owal(o, 0, 5.6, 28.2, 15, 8, 2, WO) owal(o, 0, 5.6, 30, 9, 6, 1.8, KA) o:m(0, 5.6, 31.6, 1.4, 1.4, 2.4, ZL)
	return R.duszek(o, { prog = .5, hatch = stan ~= 0 })
end

-- ---------- schowki: wygląd nie mówi, jak dobry jest łup ----------
E.SCHOWKI = {
	{ n = "FAT TEAPOT", dz = "puszka", rys = function(e)
		local o = R.model(20, 1.3)
		owal(o, 0, 0, 0, 16, 15, 1, PC) owal(o, 0, 0, .8, 8, 7.4, 1.4, KC) owal(o, 0, 0, 2, 12.4, 11.4, 2.4, KA) owal(o, 0, 0, 4.2, 13.6, 12.6, 3, KA) owal(o, 0, 0, 5, 14, 13, 1.2, PAP) owal(o, 0, 0, 7, 10.6, 10, 1.6, KA)
		o:m(7.4, 0, 4, 3.4, 2.2, 2, KA) o:m(9.2, 0, 5.4, 2.2, 2, 3.4, KA) o:m(10.2, 0, 8.4, 2.6, 2.2, .8, ZL) o:m(-7.6, 0, 3.6, 1.4, 1.6, 5.4, ZL) o:m(-6.4, 0, 8.2, 3.4, 1.6, 1.2, ZL)
		if e == 1 then owal(o, 0, 0, 8.6, 7, 6.6, .3, INK) zlotko(o, -.6, -.6, 8.8) o:at(.8, -.9, .1, 30, 1, 40):m(0, 0, 0, 7, 6.4, 1.2, KA) else owal(o, 0, 0, 8.5, 7.4, 7, 1.2, ZL) owal(o, 0, 0, 9.6, 5, 4.8, 1, KA) o:m(0, 0, 10.5, 2, 2, 1.8, ZL) for i = 0, 1 do o:m(10.6 + i * .6, 0, 10 + i * 2.2, 1.6, 1.6, 1.4, PAP) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "GIANT COCONUT", dz = "drewno", rys = function(e)
		local o = R.model(-14, 1.35)
		owal(o, 0, 0, 0, 15, 14, .8, PAL.p2piasc) owal(o, 0, 0, .4, 9, 8.6, 2, PAL.buryp) owal(o, 0, 0, 2, 13, 12.4, 3, PAL.pien) owal(o, 0, 0, 4.8, 14, 13.4, 2, PAL.pien)
		if e == 1 then owal(o, 0, 0, 6.6, 13.4, 12.8, .7, PAP) owal(o, 0, 0, 7.1, 10, 9.6, .3, WJ) zlotko(o, -1.4, -1, 7.3) zlotko(o, 1.4, 1, 7.3) local w = o:at(-.9, .9, .1, 20, 1, 0, -70) owal(w, 0, 0, 0, 13, 12, 2, PAP) owal(w, 0, 0, 1.6, 12, 11, 2.6, PAL.pien)
		else owal(o, 0, 0, 6.6, 13.4, 12.8, 2.4, PAL.pien) owal(o, 0, 0, 8.8, 10, 9.6, 2, PAL.buryp) for i = 0, 6 do o:at(cos(i * 2.2) * .3, sin(i * 2.2) * .3, 1.02, i * 70, 1, 20 + i * 4):m(0, 0, 0, .8, .8, 2.4, PAL.skoraj) end for q = -1, 1, 2 do o:m(q * 2.2, -6.3, 6.4, 1.8, .6, 1.8, INK) end o:m(0, -6.3, 4, 1.8, .6, 1.6, INK) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "PICNIC BASKET", dz = "szur", rys = function(e)
		local o = R.model(16, 1.25)
		for i = 0, 3 do for j = 0, 2 do o:m(-8 + i * 5.2, -5.4 + j * 5.2, 0, 5.2, 5.2, .5, (i + j) % 2 == 0 and PAL.czer or PAP) end end
		o:m(0, 1, .5, 13, 8.6, 6.4, PAL.skoraj) for i = 0, 2 do o:m(0, 1, 1.4 + i * 2, 13.4, 9, .9, PAL.karton) end o:m(0, 1, 6.6, 13.8, 9.4, .9, PAL.skora)
		if e == 1 then o:m(0, 1, 7.2, 11.6, 7.4, .4, INK) zlotko(o, -2, 0, 7.4) zlotko(o, 2.4, 1, 7.4) end
		for q = -1, 1, 2 do local w = o:at(0, .1, .75, 0, 1, 0, e * q * 62) w:m(q * 3.3, 0, 0, 6.6, 9.2, 1.1, PAL.karton) w:m(q * 3.3, 0, 1, 5, 7, .4, PAL.skoraj) end
		o:m(0, -3.4, 5, 1, 1, 8, PAL.skora) o:m(0, 5.4, 5, 1, 1, 8, PAL.skora) o:m(0, 1, 12.4, 1.1, 9.6, 1.1, PAL.skora) o:m(9, -4, .5, 2.4, 2.4, 5, PAL.p2lotos) o:m(9, -4, 5.4, 1.2, 1.2, 1.6, PAP)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SLEEPY LOTUS", dz = "szmata", rys = function(e)
		local o = R.model(0, 1.35)
		owal(o, 0, 0, 0, 19, 17, .8, WO) owal(o, 0, 0, .6, 16, 14, .6, PAL.ppalma) o:m(4, -4.8, .7, 1, 5, .5, WO) owal(o, 0, 0, 1.1, 6, 6, 2, PAL.drzewo2)
		if e == 1 then owal(o, 0, 0, 2.4, 5, 5, 1.8, ZL) zlotko(o, -1, -.6, 4.2) end
		for w = 0, 1 do for i = 0, 5 do local a = i * 60 + w * 30 local q = o:at(sin(math.rad(a)) * .26, -cos(math.rad(a)) * .24, .24, a, 1, e == 1 and 58 - w * 20 or -9 - w * 4) q:m(0, 0, 0, 4, 1, 4.4, w == 0 and PAL.p2lotos or PAL.p2flamj) q:m(0, .1, 4.2, 2.8, .9, 2.6, PAL.p2flamj) q:m(0, .2, 6.6, 1.4, .8, 1.4, PAP) end end
		if e == 0 then for q = -1, 1, 2 do o:m(q * 1.8, -3.4, 5.4, 1.8, .4, .5, INK) end o:m(0, -3.5, 4, 1, .4, .5, INK) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LOST SLIPPER", dz = "szmata", rys = function(e)
		local o = R.model(78, 1.5)
		local b = e == 1 and o:at(0, .1, .36, 0, 1, 62) or o:at(0, 0, 0)
		b:m(0, 0, 0, 7, 17, 1.4, PAL.skora) b:m(0, 4.6, 1.2, 6, 6.6, .5, PAL.czerj) b:m(0, -3.6, 1.2, 7.4, 8.6, 3.6, PAL.czer) b:m(0, -3.2, 4.4, 6, 6.4, 1.4, PAL.czer) b:m(0, -8.4, 1.6, 5.4, 2.6, 2.4, PAL.czer) b:m(0, -9.8, 3.4, 3.6, 2, 2.4, PAL.czer) b:m(0, -9.6, 5.4, 2.2, 2, 2, PAL.czer) b:m(0, -8.2, 6.8, 2.4, 2.2, 2.2, ZL) b:m(0, .4, 1.2, 7.7, .9, 3.9, ZL) for i = -1, 1 do b:m(i * 2, -4, 5.7, 1.2, 1.2, .5, i == 0 and PAL.pturkusj or ZL) end
		if e == 1 then zlotko(o, -2, -8, 0) zlotko(o, 3, -9, 0) else b:m(0, 3.4, 1.6, 3.4, 3, 2, INK) for q = -1, 1, 2 do b:m(q * .9, 2, 2.4, .7, .5, .7, ZJ) end end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- zejście do cysterny: okrągła studnia z kafelków, na dole świeci woda ----------
function E.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 15 do local a = i * pi / 8 o:m(cos(a) * 17, sin(a) * 17, 0, 7.4, 7.4, 2.6, i % 2 == 0 and PL or PC) o:m(cos(a) * 17, sin(a) * 17, 2.6, 3.4, 3.4, .5, i % 2 == 0 and KA or PAL.pindygo) end
	for _, q in { { 30, 14 }, { 14, 30 }, { 24, 24 } } do o:m(0, 0, .2, q[1], q[2], .1, PAL.p2cystc) end
	for _, q in { { 22, 9 }, { 9, 22 }, { 16, 16 } } do o:m(0, 0, .35, q[1] - f % 2, q[2] - f % 2, .1, KC) o:m(0, 0, .5, q[1] * .66 + f % 2, q[2] * .66 + f % 2, .1, WO) end
	for i = 0, 2 do local a = i * 2.1 + f * pi / 2 o:m(cos(a) * 4, sin(a) * 3, .65, 4.4, 1, .1, WJ) end
	for q = -1, 1, 2 do o:m(q * 4, 12, 0, 1.4, 1.4, 16, ZC) end for i = 0, 2 do o:m(0, 12, 4 + i * 4, 8, 1.2, 1.2, ZL) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka: perła wielkości księżyca w otwartej muszli
function E.perla(f)
	local o = R.model(25, 1.5)
	owal(o, 0, 0, 0, 11, 9.4, 1.6, PAL.p2lotos) owal(o, 0, 0, 1.4, 9.4, 8, .5, PAL.p2flamj)
	local w = o:at(0, .36, .12, 0, 1, -68) for i = -2, 2 do w:at(i * .13, 0, 0, 0, 1, 0, i * 13):m(0, 0, 0, 2.6, 1.6, 8 - abs(i) * .8, i % 2 == 0 and PAL.p2lotos or PAL.p2flamj) end
	local z = 1.8 + ({ 0, .3, .6, .3 })[f + 1] owal(o, 0, -.6, z, 4.4, 4.4, 1.2, PC) owal(o, 0, -.6, z + 1, 6, 6, 3.2, PAP) owal(o, 0, -.6, z + 4, 4.4, 4.4, 1.2, PAP) o:m(-1.2, -3.4, z + 2.6, 1.2, .8, 1.6, WJ) o:m(1.4, -3.3, z + 1.8, 1, .6, 1, PAL.p2dymj)
	if f % 2 == 0 then o:m(3.6, -3, z + 5.4, 1, 1, 2.6, ZJ) o:m(3.6, -3, z + 6.2, 2.6, 1, 1, ZJ) end
	return R.duszek(o, { prog = .5 })
end
E.ZNAJ = { n = "MOON PEARL", rys = E.perla }
-- ---------- SIR QUACK: gumowa kaczka w pelerynie i z medalem ----------
function E.kaczka(f)
	local o = R.model(30, 1.45)
	owal(o, 0, 0, 0, 16 + f, 14 + f, .5, WO) owal(o, 0, 0, .4, 12.4 + f, 10.6 + f, .3, WJ)
	local b = o:at(0, 0, .04 + f * .05, 0, 1, f * 4 - 2, f * 6 - 3)
	owal(b, 0, .6, 0, 9, 11, 2, ZC) owal(b, 0, .6, 1.8, 10, 12, 3, ZL) b:m(0, 6.4, 3.6, 4, 3, 2.4, ZL) b:m(0, 7.6, 5.2, 2.6, 2, 1.6, ZL) for q = -1, 1, 2 do b:m(q * 4.8, 1, 2.6, 1.4, 6, 2.4, ZC) end
	owal(b, 0, -2.6, 4.6, 7.6, 7.4, 2, ZL) owal(b, 0, -2.6, 6.4, 8.2, 8, 3.4, ZL) owal(b, 0, -2.6, 9.6, 6, 6, 1.2, ZL) b:m(0, -7.4, 6.4, 4.4, 3, 1.3, PAL.czerj) b:m(0, -7, 5.6, 3.4, 2, .9, PAL.czer)
	for q = -1, 1, 2 do b:m(q * 2.2, -6.3, 8, 1.6, .6, 1.8, INK) b:m(q * 2 - .3, -6.6, 9, .6, .4, .6, PAP) end
	-- czerwona peleryna i medal
	b:m(0, -1, 4.6, 8.4, 6.4, 1, PAL.czer) b:at(0, .2, .54, 0, 1, 64):m(0, 0, -7, 8, 1, 8, PAL.czer) b:m(0, -5.6, 2.6, 2, .6, 2, ZJ) b:m(0, -5.7, 4.2, .8, .5, 1, PAL.pindygo)
	return R.duszek(o, { prog = .5 })
end
-- ---------- LIFEGUARD PADDLES: ratownik, który nie umie pływać ----------
E.KOT = { "p2ratownik", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.czer, n = PAL.czer, b = PAL.skoraj, szal = PAP },
		-- biały krzyż i dmuchane koło w pasie; na wszelki wypadek
		tulow = function(b)
			b:m(0, -2.95, 1.8, 1.5, .5, 4.4, PAP) b:m(0, -2.95, 3.2, 4.2, .5, 1.5, PAP)
			for i = 0, 11 do local a = i * pi / 6 b:m(cos(a) * 6.2, sin(a) * 5.4, -1.6, 3.8, 3.4, 3.2, i % 3 == 0 and PAL.czer or PAP) end
		end,
		-- daszek, biała maść na nosie i gwizdek
		glowa = function(h)
			h:m(0, .2, 9.6, 15.2, 13.2, 1.6, PAP) h:m(0, -7.8, 9.4, 11.4, 4, .9, PAL.czer) h:m(0, -6.8, 10.2, 3, .6, .9, PAL.czer)
			h:m(0, -7, 2.5, 4.4, .9, 1.5, PAP) h:m(3.4, -8, .4, 3, 2.4, 1.3, ZL) h:m(1.8, -7.6, .6, 1.4, 1, .8, ZL)
			for q = -1, 1, 2 do h:m(q * 4, 1.6, 11, 3.6, 5, 1.4, PAL.pindygo) end
		end }
end }

-- ---------- fontanny ----------
function E.strumien(f) -- kłąb strumienia w locie; f 0..3
	local o = R.model(f * 23, 1) local s = 5 + f % 2 * 1.4
	owal(o, 0, 0, 0, s, s, s * .8, WO) owal(o, .4, -.4, s * .3, s * .7, s * .7, s * .6, WJ) o:m(-1, -s * .4, s * .7, 1.8, 1.8, 1.8, PAP) o:m(s * .6, 1, f, 1.6, 1.6, 1.6, PAP)
	return R.duszek(o, { prog = .7, cien = false })
end
function E.bulgot(f) -- woda wzbiera na szczycie fontanny
	local o = R.model(0, 1.2)
	for i = 0, 5 do local a = i * pi / 3 + f * .4 local z = (i * 3 + f * 2) % 7 o:m(cos(a) * (3 + z * .3), sin(a) * (3 + z * .3), z, 2.6, 2.6, 2.6, i % 2 == 0 and WJ or PAP) end owal(o, 0, 0, 0, 7, 7, 3 + f % 2, WJ)
	return R.duszek(o, { prog = .7, cien = false })
end

E.RZECZY = { skrzynia = E.skrzynia, krata = E.krata, murek = E.murek, RUP = E.RUP, RUPKOL = E.RUPKOL, rupiec = E.rupiec, strongbox = E.strongbox, oltarz = E.oltarz, SCHOWKI = E.SCHOWKI, dziura = E.dziura, ZNAJ = E.ZNAJ, KOT = E.KOT }
return E
