--!native
--!optimize 2
-- Wygląd bossa z SUN TERRACES (KEEPER OF THE LONG COUNT) i rzeczy z jego walki. Ruch i ataki są w Azt5p1b.luau.
-- Bardzo stary żółw: na skorupie nosi kamienne koło kalendarza, które kręci się samo, wąsy ma do ziemi, brwi zasłaniają mu pół świata, a na głowie trzyma trzy pióra, bo tyle zostało.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt5m)
local M = { SK = 2.35, POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZC, ZJ, TU, TC, TJ, PER = PAL.a5zl, PAL.a5zlc, PAL.a5zlj, PAL.a5tu, PAL.a5tuc, PAL.a5tuj, PAL.a5per
local K, KC, KJ, CY, CC, RO, KU, JA, JC, JJ = PAL.aztkam, PAL.aztkamc, PAL.aztkamj, PAL.aztcyn, PAL.aztcync, PAL.aztroz, PAL.aztkuk, PAL.aztjad, PAL.aztjadc, PAL.aztjadj
local SK, SKC, SKJ = PAL.aztlisj, PAL.aztlis, PAL.aztmechj -- skóra żółwia
local kr = A.kr

-- ---------- pozy: n = łapy { przednia lewa, przednia prawa, tylna lewa, tylna prawa }, pz = uniesienie łapy, sz = jak daleko wystawia szyję, gl = pochylenie głowy, kk = pochylenie koła ----------
local POZ = {
	stoi = function(f) return { z = ({ 0, .2, .3, .1 })[f + 1], sz = ({ 0, .4, .8, .4 })[f + 1], gl = ({ -4, -2, 0, -2 })[f + 1], oko = f == 3 and "zamk" or "senne" } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s, c = sin(a), cos(a) return { z = abs(c) * .7, obr = s * 3, n = { s * 20, -s * 20, -s * 18, s * 18 }, pz = { max(0, c) * 1.6, max(0, -c) * 1.6, max(0, -c) * 1.2, max(0, c) * 1.2 }, sz = 1 + c * .8, gl = -4 + c * 3, oko = "senne" } end,
	-- tupnięcie: 0 podnosi łapę, 1 wysoko, 2 uderza, 3 trzyma
	lapa = function(f) return ({ { prze = -5, pz = { 2.4, 0, 0, 0 }, n = { 24, 0, 0, 0 }, sz = 1, gl = -6, oko = "patrzy" }, { prze = -13, z = 1, pz = { 6, 0, 0, 0 }, n = { 48, 0, -8, -8 }, sz = 2, gl = -10, oko = "patrzy", ust = "o" }, { prze = 9, z = -.6, n = { 8, 0, 0, 0 }, sz = 1, gl = 10, oko = "zlosc", ust = "zeby" }, { prze = 5, z = -.3, sz = .5, gl = 6, oko = "zlosc" } })[f + 1] end,
	-- kręci kołem: szyja w górę, oczy świecą
	znaki = function(f) return { z = .5 + f % 2 * .3, prze = -6, sz = 2.6, gl = -26, oko = "swieci", ust = "o", kk = 6, wlos = f } end,
	-- liczy na pazurach
	licz = function(f) return { prze = -12, z = .8, pz = { 5 + f % 2, 0, 0, 0 }, n = { 66, 0, -6, -6 }, sz = 1.6, gl = 4, gb = -14, oko = "patrzy", ust = f % 2 == 0 and "mina" or "o", palce = f + 1 } end,
	-- tylko skorupa
	skorupa = function(f) return { z = -2.8, schowany = true, kk = 0, obr = f % 2 * 2 - 1 } end,
	-- na plecach: macha łapami
	plecy = function(f) return { plecy = true, obr = ({ -9, 0, 9, 0 })[f + 1], n = ({ { 40, -30, -30, 40 }, { 10, 10, -10, -10 }, { -30, 40, 40, -30 }, { 10, 10, -10, -10 } })[f + 1], sz = 2, gl = -30, gb = ({ -16, 0, 16, 0 })[f + 1], oko = "wir", ust = "jezyk", kk = 0 } end,
	-- pomylił się w rachunkach: zasłania się łapą
	wstyd = function(f) return { z = -.6, pz = { 4.4, 0, 0, 0 }, n = { 58, 0, 0, 0 }, sz = -.6, gl = 14, gb = f % 2 * 5 - 2, oko = "zamk", ust = "krzywo", rum = true } end,
	ryk = function(f) return { prze = -12, z = .8, sz = 3, gl = -20 + f * 7, oko = "swieci", ust = "krzyk", wlos = f + 1 } end,
	-- koniec: 0 ziewa, 1 zasypia, 2 śpi w skorupie, koło jeszcze się kręci
	pada = function(f) return ({ { sz = 2, gl = -24, oko = "zamk", ust = "krzyk" }, { z = -1.6, n = { 30, 30, -20, -20 }, sz = 1.4, gl = 24, oko = "zamk", ust = "mina" }, { z = -2.8, schowany = true, kk = 0 } })[f + 1] end,
}
local function glowa(h, p)
	h:m(0, 0, 0, 7.4, 6.6, 5.4, SK) h:m(0, -.3, -.4, 6.4, 6.4, 1.4, SKJ) h:m(0, -3.2, .2, 5.4, 2.4, 2.8, SKJ) h:m(0, .6, 5, 6, 5, .8, SKC)
	for q = -1, 1, 2 do h:m(q * 1, -4.5, 2, .6, .4, .6, INK) end
	-- oczy w wysokich oczodołach, wyżej niż pysk, żeby było je widać z góry
	local e = p.oko or "senne"
	for q = -1, 1, 2 do
		local x = q * 2.3
		h:m(x, -2.2, 3.4, 3.2, 2.6, 3.4, SK)
		if e == "swieci" then h:m(x, -3.6, 3.8, 2.4, .5, 2.4, ZJ) h:m(x, -3.8, 4.4, 1, .4, 1.2, PAP)
		elseif e == "wir" then h:m(x, -3.6, 3.8, 2.6, .5, 2.6, PAP) for i = 0, 1 do h:at(x * .1, -.39, .51, 0, 1, 0, i * 90 + q * 30):m(0, 0, -.35, 2.2, .4, .7, INK) end
		elseif e == "zamk" then h:m(x, -3.6, 4.6, 2.6, .5, .6, INK) h:m(x - q * .9, -3.6, 4.1, .6, .5, .6, INK)
		else h:m(x, -3.6, 3.8, 2.4, .5, e == "senne" and 1.4 or 2.3, PAP) h:m(x + (e == "patrzy" and .4 or 0), -3.8, 3.9, 1.1, .4, e == "senne" and 1.1 or 1.6, INK) if e == "senne" then h:m(x, -3.7, 5.1, 2.8, .7, 1, SKC) end end
		-- krzaczaste białe brwi
		local b = h:at(x * .1, -.36, .68, 0, 1, 0, q * (e == "zlosc" and -22 or e == "swieci" and 18 or 8)) b:m(q * .3, 0, 0, 4, 1.6, 1.2, PAP) b:m(q * 2, -.2, -1, 1.2, 1.2, 1.4, PER)
		-- wąsy do ziemi
		local v = h:at(q * .22, -.42, .14, 0, 1, 0, q * ((p.wlos and 60 + p.wlos % 2 * 14 or 24))) v:m(0, 0, -2.2, 1.7, 1.1, 2.6, PAP) v:m(q * .3, 0, -4.8, 1.3, .9, 3, PAP) v:m(q * .7, 0, -6.6, .8, .8, 2, PER)
		if p.rum then h:m(q * 3, -3.4, 1.6, 1.4, .5, 1, RO) end
	end
	local u = p.ust or "mina"
	if u == "o" then h:m(0, -4.5, .2, 1.8, .5, 1.6, INK) elseif u == "krzyk" then h:m(0, -3.2, -1.6, 4.6, 2.4, 1.8, SKC) h:m(0, -4.5, -.8, 3.8, .5, 2.2, INK) h:m(0, -4.7, -.8, 2.2, .4, .9, RO)
	elseif u == "zeby" then h:m(0, -4.5, .2, 4, .5, 1.3, PAP) h:m(0, -4.7, .7, 4, .3, .3, INK) elseif u == "jezyk" then h:m(0, -4.5, .3, 3.4, .5, .8, INK) h:at(.12, -.46, .05, 0, 1, 0, 30):m(0, 0, -2.6, 1.6, .6, 2.8, RO)
	elseif u == "krzywo" then for i = -1, 1 do h:m(i * 1.2, -4.5, .7 + abs(i) * -.4, 1.2, .4, .5, INK) end else h:m(0, -4.5, .6, 3.4, .4, .5, INK) end
	-- trzy pióra i złota opaska
	h:m(0, 0, 5.4, 6.6, 5.6, .9, ZL) h:m(0, -2.9, 5.2, 1.6, .7, 1.4, PAL.a5rub) for i = -1, 1 do local g = h:at(i * .13, .12, .6, 0, 1, 12, i * 20) g:m(0, 0, 0, 1.3, .7, 5.4 - abs(i) * .8, ({ TU, CY, JA })[i + 2]) g:m(0, -.2, 3.8 - abs(i) * .8, .8, .7, 1.1, KU) end
end
-- koło kalendarza: k = faza obrotu 0..3
local function kolo(c, k)
	kr(c, 0, 0, 0, 16.4, 1.8, KC) kr(c, 0, 0, 1.6, 15.6, .9, KJ) kr(c, 0, 0, 2.2, 10.4, .7, CC) kr(c, 0, 0, 2.7, 9, .5, KJ)
	for i = 0, 11 do local a = (i * 30 + k * 7.5) * pi / 180 local x, y = cos(a) * 6.5, sin(a) * 6.5 c:at(x * .1, y * .1, .24, i * 30 + k * 7.5):m(0, 0, 0, 1.9, 2.2, .7, i % 3 == 0 and ZJ or i % 3 == 1 and TU or CY) end
	for i = 0, 5 do local a = (i * 60 - k * 15) * pi / 180 c:m(cos(a) * 3.4, sin(a) * 3.4, 3, 1.3, 1.3, .5, i % 2 == 0 and TC or KU) end
	-- w środku złota kocia buzia, patrzy w górę
	kr(c, 0, 0, 3, 5, 1.1, ZL) for q = -1, 1, 2 do c:m(q * 1.1, .1, 4, .7, 1.1, .3, INK) c:m(q * 1.7, 2.2, 3.1, 1.3, 1.3, 1, ZL) end c:m(0, -1, 4, .8, .6, .3, CY) c:m(0, -1.7, 4, 1.8, .4, .3, INK)
end
function M.zolw(rot, an, f, k)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f) local z, n, pz = p.z or 0, p.n or { 0, 0, 0, 0 }, p.pz or { 0, 0, 0, 0 }
	local b
	if p.plecy then b = o:at(0, 0, 1.25, 0, 1, 180, p.obr) else b = o:at(0, 0, (3.4 + z) * .1, 0, 1, p.prze or 0, p.obr) end
	if not p.schowany then
		for i, q in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do
			local x, y = q[1] * 6.4, q[2] * 5.4
			local l = (p.plecy or p.prze and i < 3) and b:at(x * .1, y * .1, .16 + pz[i] * .04, 0, 1, -n[i], q[1] * -6) or o:at(x * .1, y * .1, .5 + pz[i] * .1, 0, 1, -n[i], 0)
			l:m(0, 0, -4.8, 4.6, 4.8, 5.4, SK) l:m(0, 0, -5, 5, 5.2, 1.6, SKC) l:m(0, 0, -2.4, 4.9, 5.1, 1, ZL) for u = -1, 1 do l:m(u * 1.5, -2.6, -5, 1, .9, 1.2, PAP) end
			if i == 1 and p.palce then for u = 1, p.palce do l:m((u - 2.5) * 1.2, -1.6, -7.6, 1, 1.2, 3, SKJ) l:m((u - 2.5) * 1.2, -1.8, -8.2, .8, .9, .9, PAP) end end
		end
		b:at(0, .86, .1, 0, 1, -20):m(0, 1, 0, 2.4, 4, 1.8, SKC)
	else for i, q in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do b:m(q[1] * 6.6, q[2] * 6, .2, 3.6, 3.6, 2.4, INK) b:m(q[1] * 6.4, q[2] * 5.8, .5, 3, 3, 1.4, SKC) end b:m(0, -8, .6, 5, 1.4, 3, INK) for q = -1, 1, 2 do b:m(q * 1.2, -8.8, 1.8, 1.3, .4, 1.2, ZJ) end end
	kr(b, 0, 0, -.4, 14.6, 2, PER) kr(b, 0, 0, 1.2, 19, 2.8, JC) kr(b, 0, 0, 3.8, 17.4, 2.6, JA) kr(b, 0, 0, 6.2, 14, 2, JA)
	for i = 0, 11 do local a = i * pi / 6 + .26 b:m(cos(a) * 8.6, sin(a) * 8.6, 1.4, 2.4, 2.4, 1.8, i % 2 == 0 and KU or ZC) b:m(cos(a) * 7.7, sin(a) * 7.7, 4.2, 2.6, 2.6, 1.6, i % 2 == 0 and JJ or JA) end
	kolo(b:at(0, .02, .8, 0, 1, p.kk or -7), k or 0)
	if not p.schowany then
		local s = p.sz or 0 local y = -8.4 - s
		b:m(0, -7.4 - s * .5, 1.4, 4.4, 4 + max(0, s), 4, SKC) b:m(0, -7.6 - s * .5, 3, 4.8, 3 + max(0, s), 1.4, CY)
		glowa(b:at((p.gb or 0) * .004, y * .1, .36 + s * .06, p.gb or 0, 1.12, p.gl or 0), p)
	end
	return R.duszek(o, { prog = .45, hatch = true })
end

-- ---------- rzeczy z walki ----------
-- płytka ze znakiem na obracającym się pierścieniu: pi_ = pierścień 1..3, zn = znak 0..4 (0 = złote słońce), sw = świeci
function M.plytka(rot, pi_, zn, sw)
	local o = R.model(rot, 1) local s = ({ 1, 1.12, 1.24 })[pi_]
	local k, j = ({ CY, TU, JA })[pi_], ({ KU, TJ, JJ })[pi_] if zn == 0 then k, j = sw and ZJ or ZL, sw and PAP or ZJ end
	o:m(0, 0, 0, 23 * s, 19 * s, .9, KC) o:m(0, 0, .9, 20 * s, 16 * s, .5, KJ) o:m(0, 0, 1.3, 15.6 * s, 12 * s, .5, k)
	local function b(x, y, w, d, c) o:m(x * s, y * s, 1.7, w * s, d * s, .4, c) end
	if zn == 0 then b(0, 0, 9, 8, sw and ZL or j) for q = -1, 1, 2 do b(q * 3.4, 4.6, 2.6, 2.4, j) o:m(q * 2 * s, .4 * s, 2, 1.4 * s, 2.2 * s, .4, INK) end o:m(0, -1.8 * s, 2, 1.4 * s, 1 * s, .4, CY) for q = -1, 1, 2 do b(q * 6.2, 0, 1.4, 6, PER) end
	elseif zn == 1 then for i = -1, 1 do b(i * 4, 0, 2.6, 2.6, j) end b(0, -4, 11, 1.6, PER) elseif zn == 2 then b(0, 0, 8, 7, j) b(0, 0, 4, 3.4, k) b(0, 0, 1.6, 1.6, PER) elseif zn == 3 then b(-3, 1.4, 5, 2, j) b(-3, -1.4, 2, 5, j) b(3, -1.4, 5, 2, PER) b(3, 1.4, 2, 5, PER) else for q = -1, 1, 2 do b(q * 3, 0, 3.6, 6.4, j) o:m(q * 3 * s, 0, 2, 1.4 * s, 3.4 * s, .4, INK) end end
	return R.duszek(o, { prog = .6 })
end
-- liczba spada z nieba: kropka i pręt
function M.POC.a5kdot(f) local o = R.model(45 + f * 20, 1.6) kr(o, 0, 0, 0, 13, 3, KC) kr(o, 0, 0, 2.6, 13.6, 3.4, KJ) kr(o, 0, 0, 5.8, 9.6, .9, CY) kr(o, 0, 0, 6.5, 5, .5, ZJ) return R.duszek(o, { prog = .5, hatch = true }) end
function M.POC.a5kbar(f) local o = R.model(-45, 1.6) for i = -3, 3 do o:m(0, i * 9, 0, 9.4, 8.8, 5, i % 2 == 0 and K or KJ) o:m(0, i * 9, 5, 5.4, 5.4, .8, i % 2 == 0 and TU or KU) end o:m(0, 0, 0, 10.4, 64, 1.4, KC) return R.duszek(o, { prog = .5, hatch = true }) end
-- iskry na brzegu zatrzymanego pierścienia
function M.POC.a5kiskra(f) local o = R.model(45, 1.5) local r = ({ 5, 7, 6, 8 })[f + 1] kr(o, 0, 0, 0, r, 2, CY) kr(o, 0, 0, 1.4, r * .8, 2.6, ZL) kr(o, 0, 0, 3.4, r * .5, 2 + f % 2 * 2, ZJ) for i = 0, 3 do local a = i * 1.57 + f o:m(cos(a) * r * .7, sin(a) * r * .7, 1 + (i + f) % 3 * 2, 1.2, 1.2, 1.2, i % 2 == 0 and PAP or ZJ) end return R.duszek(o, { prog = .9 }) end
-- kamienna łapka wetknięta w pierścień: tu czas stoi
function M.POC.a5kzat(f) local o = R.model(45, 1.8) local z = ({ -6, -2, 0, 0 })[f + 1] local b = o:at(0, 0, z * .1) kr(b, 0, 0, 0, 13, 2, KC) kr(b, 0, 0, 1.8, 9, 8, TJ) kr(b, 0, 0, 5, 9.6, 1.2, TU) kr(b, 0, 0, 9.4, 11, 3.4, PAP) for i = -1, 1 do b:m(i * 3.4, -4.6, 9.4, 3, 2.4, 4.4, PAP) b:m(i * 3.4, -5.9, 10.2, 1.4, .4, 1.6, RO) end return R.duszek(o, { prog = .5, hatch = true }) end
-- odcisk łapki w zegarze: tu kotek wróci. f = 0..7 wskazówka biegnie do tyłu
function M.POC.a5kcof(f) local o = R.model(45, 1.5) kr(o, 0, 0, 0, 15, .6, TC) kr(o, 0, 0, .5, 13.4, .5, TJ) kr(o, 0, 0, .9, 11, .4, PAP) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 5.6, sin(a) * 5.6, 1.2, 1, 1, .3, TC) end o:at(0, 0, .14, -f * 45):m(0, 2, 0, 1, 5, .4, CY) o:at(0, 0, .14, f * 20):m(0, 1.2, 0, 1.2, 3.4, .4, INK) o:m(0, 0, 1.4, 1.8, 1.8, .6, ZL) return R.duszek(o, { prog = .7 }) end
return M
