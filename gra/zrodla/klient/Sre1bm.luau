--!native
--!optimize 2
-- SIR LOIN: wygląd. Ogromny byk w połowie zbroi (na drugą nie starczyło), z pasem mistrza i pióropuszem; do każdej konkurencji bierze inną broń. Walka jest w Sre1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO, ZLC = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc
local BY, BC, BJ, PY = PAL.s1byk, PAL.s1bykc, PAL.s1bykj, PAL.s1pysk
local ST, SC, SJ, CZ, CC, CJ, NI, NC, NJ, BI, BK = PAL.s1stal, PAL.s1stalc, PAL.s1stalj, PAL.s1czer, PAL.s1czerc, PAL.s1czerj, PAL.s1nieb, PAL.s1niebc, PAL.s1niebj, PAL.s1bial, PAL.s1bialc
local DR, DC, DJ, RO = PAL.s1drew, PAL.s1drewc, PAL.s1drewj, PAL.s1roza
local kr, tar, kula, oko, reka = H.kr, H.tar, H.kula, H.oko, H.reka

-- ---------- broń (rękojeść w zerze, koniec na -y) ----------
local function miecz(h, dl) dl = dl or 19 h:m(0, 2.6, -.8, 1.6, 6, 1.6, DC) h:m(0, 6, -1.2, 2.6, 2, 2.4, ZLO) h:m(0, -1, -1, 9.4, 1.8, 2, ZLO) for q = -1, 1, 2 do h:m(q * 4.8, -1.4, -1.2, 1.8, 2.4, 2.4, ZLC) end for i = 0, 5 do local l = dl / 6 h:m(0, -2 - (i + .5) * l, -.6, 3.2 - i * .16, l + .05, 1.2, SJ) h:m(0, -2 - (i + .5) * l, -.75, .9, l + .05, 1.5, ST) end h:m(0, -2.6 - dl, -.5, 1.6, 1.6, 1, SJ) end
local function topor(h, dl) dl = dl or 20 for i = 0, 4 do h:m(0, 3 - (i + .5) * dl / 5, -.8, 1.7, dl / 5 + .05, 1.7, i % 2 == 0 and DR or DC) end h:m(0, 3.6, -1.1, 2.4, 1.6, 2.4, ZLO) local y = 3 - dl for q = -1, 1, 2 do for i, u in { { 1.6, 4.6 }, { 3.2, 6.6 }, { 4.8, 9.2 } } do h:m(q * u[1], y + 2.6, -.7 + i * .02, 1.8, u[2], 1.4, i == 3 and SJ or ST) end h:m(q * 6.1, y + 2.6, -.45, 1.2, 10.8, .9, PAP) end h:m(0, y + 2.6, -1.1, 2.6, 4, 2.2, ZLO) h:m(0, y - .4, -.7, 1.4, 2.4, 1.4, SJ) end
-- rogata kula: h w środku
local function kulec(h, r) kula(h, 0, 0, -r / 2, r, SC, ST) for i = 0, 5 do local s = h:at(0, 0, 0, i * 60, 1, 90) s:m(0, 0, r * .42, 2.2, 2.2, 2, ST) s:m(0, 0, r * .42 + 2, 1.2, 1.2, 1.6, SJ) end h:m(0, 0, r * .46, 2.2, 2.2, 2, ST) h:m(0, 0, r * .46 + 2, 1.2, 1.2, 1.6, SJ) h:m(-r * .2, -r * .38, r * .12, 1.6, .8, 1.6, SJ) end
-- tarcza herbowa ze stekiem, twarzą do -y
local function tarcza(h) for i, w in { 2, 5, 8, 10, 11, 11.4, 11.4, 11.4 } do h:m(0, 0, -8 + i * 1.8, w, 1.6, 1.85, i == 8 and ZLO or (w > 9 and BI or BI)) h:m(0, -.6, -8 + i * 1.8 + (i == 1 and .8 or 0), max(1, w - 2.2), 1.2, 1.85, i == 8 and BI or NI) end
	h:m(-.4, -1.4, -.6, 6, .8, 5, CZ) h:m(.6, -1.4, -2, 4, .8, 7, CZ) h:m(0, -1.8, -.4, 4, .5, 4, CJ) h:m(.6, -2, -1, 1.1, .5, 5.4, PAP) h:m(.6, -2, 3.2, 3.6, .5, 1.2, PAP) for q = -1, 1, 2 do h:m(q * 4.6, -1.3, 4.6, 1, .5, 1, ZLO) end end
M.miecz, M.topor, M.kulec = miecz, topor, kulec

-- ---------- pozy ----------
local POZ = {
	stoi = function(f) local b = ({ 0, .6, 1, .6 })[f + 1] return { bob = b, l = -46 - b * 3, lb = 10, p = -24 + b * 4, pb = 16, br = "miecz", wr = 24, ta = true, para = f == 2 } end,
	idzie = function(f) local s = sin(f / 8 * 2 * pi) return { s = s, bob = abs(cos(f / 8 * 2 * pi)) * 1.8, l = -54 + s * 8, lb = 8, p = -20 - s * 22, pb = 14, br = "miecz", wr = 26, ta = true, bok = s * 6, prze = 8 } end,
	-- 0 tarcza cofnięta, 1 uderza tarczą, 2 miecz za głową, 3 szerokie cięcie
	tarcza = function(f) return ({ { sk = -34, prze = -6, l = -40, lb = 20, p = 20, pb = 20, br = "miecz", wr = 40, ta = true, s = -.8, zly = true }, { sk = 26, prze = 18, l = -96, lb = -12, p = 34, pb = 26, br = "miecz", wr = 50, ta = true, tk = -10, s = .9, usm = true }, { sk = 40, prze = -8, l = -30, lb = 30, p = -136, pb = 34, br = "miecz", wr = 8, ta = true, s = .4, zly = true }, { sk = -46, prze = 16, l = -10, lb = 40, p = -84, pb = -30, br = "miecz", wr = 88, ta = true, s = -.9, usm = true } })[f + 1] end,
	-- oburącz: 0 zamach w lewo, 1 cięcie w prawo, 2 zamach w prawo, 3 cięcie w lewo
	szpada = function(f) return ({ { sk = 62, prze = 4, l = -70, lb = -20, p = -88, pb = -26, br = "miecz", wr = 86, dl = 23, s = .6, zly = true }, { sk = -50, prze = 14, l = -76, lb = -20, p = -86, pb = -10, br = "miecz", wr = 88, dl = 23, s = -.7, usm = true }, { sk = -62, prze = 4, l = -74, lb = -20, p = -88, pb = 10, br = "miecz", wr = 86, dl = 23, s = -.6, zly = true }, { sk = 50, prze = 14, l = -76, lb = -20, p = -86, pb = -10, br = "miecz", wr = 88, dl = 23, s = .7, usm = true } })[f + 1] end,
	topor = function(f) return ({ { sk = 20, prze = -18, l = -70, lb = 6, p = -168, pb = 16, br = "topor", wr = 6, dl = 16, s = .8, zly = true }, { sk = -20, prze = 28, l = 20, lb = 20, p = -70, pb = 0, s = -.9, usm = true }, { sk = 0, prze = -4, l = -66, lb = -34, p = -66, pb = -34, s = 0, usm = true, dum = true } })[f + 1] end,
	-- kręci kulą na łańcuchu, który rysuje Sre1b.luau
	kula = function(f) local s = f % 2 return { prze = -14, l = -92, lb = -12, p = -92, pb = -12, br = "lanc", s = s == 0 and .7 or -.7, bob = s, zly = true, usm = true } end,
	fleks = function(f) return ({ { l = 0, lb = 84, lx = 112, p = 0, pb = 84, px = 112, gl = -8, usm = true, dum = true, bob = 1 }, { sk = 34, l = -60, lb = -26, lz = -40, p = -60, pb = -26, pz = -40, gl = -6, bok = -6, usm = true, dum = true }, { l = 0, lb = 120, lx = 14, p = 0, pb = 84, px = 118, gl = -8, bok = 12, usm = true, dum = true, bob = .6 }, { sk = -34, l = -40, lb = 40, lz = 60, p = -40, pb = 40, pz = 60, prze = 16, gl = -14, usm = true, dum = true } })[f + 1] end,
	grzebie = function(f) return { prze = 34, gl = 18, l = 20, lb = 22, p = 20, pb = 22, s = f == 0 and .9 or -.2, zly = true, para = true, red = true, bob = -.6 } end,
	szarza = function(f) local s = sin(f / 4 * 2 * pi) return { prze = 58, gl = 24, s = s * 1.4, bob = abs(cos(f / 4 * 2 * pi)) * 2.4, l = 60 - s * 20, lb = 14, p = 60 + s * 20, pb = 14, zly = true, para = true, red = true } end,
	tup = function(f) return ({ { prze = -12, l = -130, lb = 40, p = -130, pb = 40, nog = 6.5, usm = true, zly = true }, { prze = 14, l = -20, lb = 60, p = -20, pb = 60, bob = -1, s = .5, usm = true, zly = true }, { prze = 0, l = -60, lb = 40, p = -60, pb = 40, s = 0 } })[f + 1] end,
	ryczy = function(f) local b = f % 2 return { prze = -12, bob = b * 1.2, gl = -18, l = -120, lb = 46 + b * 8, p = -120, pb = 46 + b * 8, br = "miecz", wr = 80, ta = true, usm = true, zly = true, para = true } end,
	-- wjazd na koniku z kijka
	konik = function(f) local s = sin(f / 4 * 2 * pi) return { s = s, bob = abs(s) * 3, prze = 10, l = -62, lb = -18, p = -62, pb = -18, kon = true, dum = true } end,
	oglusz = function(f) local s = sin(f / 4 * 2 * pi) return { sie = true, bok = s * 10, gl = s * 8, l = 14, lb = 34 + s * 8, p = 14, pb = 34 - s * 8, iks = true } end,
	puchar = function(f) local s = sin(f / 4 * 2 * pi) return { s = s, bok = s * 13, prze = 6 + abs(s) * 4, l = -90, lb = 40 + s * 24, p = -90, pb = 40 - s * 24, cup = true } end,
	-- po walce: zbroja spadła, zostały gacie w serca
	gacie = function(f) local b = f % 2 return { goly = true, prze = -10, gl = -6, bok = b * 4 - 2, l = -26, lb = -8, lx = -60, p = -26, pb = -8, px = -60, wst = true, bob = 1.4 + b * .5, s = .15 } end,
	ucieka = function(f) local s = sin(f / 4 * 2 * pi) return { goly = true, s = s * 1.3, bob = abs(cos(f / 4 * 2 * pi)) * 2.4, prze = 20, l = -130 + s * 20, lb = 30, p = -130 - s * 20, pb = 30, wst = true, usm = true } end,
}
local function roga(h) for q = -1, 1, 2 do for i, u in { { 5.6, 7.2, 3.4 }, { 7.6, 7.4, 3.1 }, { 9.4, 8.2, 2.8 }, { 10.6, 9.8, 2.4 }, { 11.1, 11.6, 2 }, { 11, 13.2, 1.6 } } do h:m(q * u[1], .4 - i * .3, u[2], 2.5, u[3], u[3], i >= 5 and ZLO or i % 2 == 0 and BK or BI) end end end
-- puchar na głowie: dnem do góry
local function kubek(h) kr(h, 0, 0, 2.4, 15.6, 2, ZLO) kr(h, 0, 0, 4.2, 14.2, 7, ZLO) kr(h, 0, 0, 11, 12, 2, ZLC) kr(h, 0, 0, 12.8, 5, 3, ZLO) kr(h, 0, 0, 15.6, 9, 2.2, ZLC) h:m(-4.4, -5.4, 5, 1.6, .8, 5, PAP) h:m(0, -7.4, 5.2, 5, .5, 4, PAP) h:m(0, -7.7, 6, 1.2, .5, 2.4, CZ) for q = -1, 1, 2 do for i, u in { { 8.6, 4.4 }, { 10, 6 }, { 10, 8 }, { 8.6, 9.6 } } do h:m(q * u[1], 0, u[2], 1.8, 2, 2, ZLC) end end end
M.kubek = kubek
-- an: stoi 4, idzie 8, tarcza 4, szpada 4, topor 3, kula 2, fleks 4, grzebie 2, szarza 4, tup 3, konik 4, puchar 4, pad 2, wlecz 2, gacie 2, ucieka 4, ryczy 4, oglusz 4
function M.byk(rot, an, f)
	local o = R.model(rot, 2.5)
	local pada = an == "pad" or an == "wlecz"
	local p = pada and { goly = false } or POZ[an](f)
	local s, bob = p.s or 0, p.bob or 0
	local b
	if pada then
		-- rozpłaszczony na brzuchu, zadek w górze; wlecz = łańcuch ciągnie go za ręce
		local w = f % 2 b = o:at(0, an == "wlecz" and .1 or 0, .3 + w * .04, 0, 1, 84) for q = -1, 1, 2 do local n = o:at(q * .42, .9, .5, 0, 1, -64 - w * q * 12, q * 8) n:m(0, 0, -7, 4.4, 4.4, 7, BC) n:m(0, 0, -9, 5, 5, 2.4, INK) end
	elseif p.sie then for q = -1, 1, 2 do o:m(q * 4.4, -6, 0, 4.6, 8, 4.4, q > 0 and ST or BC) o:m(q * 4.6, -10.6, 0, 5, 2.4, 6, INK) end b = o:at(0, 0, .12, 0, 1, 0, p.bok or 0)
	else
		for q = -1, 1, 2 do
			local u, z = -s * q * 3, max(0, s * q) * 2.2 + (p.nog and q > 0 and p.nog or 0) local y = p.nog and q > 0 and -4 or 0
			o:m(q * 4, u - .8 + y, z, 5.6, 6.4, 2.6, INK) o:m(q * 4, u - 1 + y, z + .5, 1, 6.6, 1.8, BC)
			o:m(q * 4, u + y, z + 2.4, 4.4, 4.6, 5.6, p.goly and BY or q > 0 and ST or BC) if q > 0 and not p.goly then o:m(4, u - 2.4 + y, z + 5.6, 3.6, 1.4, 3, SJ) o:m(4, u - 2.6 + y, z + 3, 1, .8, 2.6, SC) end
		end
		b = o:at(0, 0, (7 + bob) * .1, p.sk or 0, 1, p.prze or 0, p.bok or 0)
	end
	-- biodra i pas mistrza
	if p.goly then
		b:m(0, 0, -1.4, 13.4, 9.8, 5, PAP) for q = -1, 1, 2 do b:m(q * 3.6, 0, -4, 6.2, 8.6, 3.4, PAP) b:m(q * 3.6, -4.5, -3.2, 2, .4, 1.8, CZ) end for i = -2, 2 do b:m(i * 2.7, -5, i % 2 == 0 and 1 or -.6, 1.8, .4, 1.8, CZ) b:m(6.5, i * 1.8, i % 2 == 0 and -.2 or 1.2, .4, 1.4, 1.4, CZ) end b:m(0, 0, 3.2, 13.6, 10.2, 1, CJ)
	else
		for i = -2, 2 do b:m(i * 2.9, -4.6, -3.6, 2.9, .9, 5, i % 2 == 0 and BI or NI) b:m(i * 2.9, 4.6, -3.6, 2.9, .9, 5, i % 2 == 0 and BI or NI) end b:m(0, 0, -1, 14, 9, 4, BC)
		for q = -1, 1, 2 do for i = -1, 1 do b:m(q * 7, i * 3, -3, .9, 2.8, 5, i == 0 and BI or NI) end end
		b:m(0, 0, 2.2, 15, 10.4, 2.8, ZLC) for q = -1, 1, 2 do b:m(q * 4.8, -5.4, 2.4, 2.6, .8, 2.4, ZLO) end tar(b, 0, -5.8, 3.6, 6.4, 1.2, ZLO) tar(b, 0, -6.5, 3.6, 4.2, .6, CZ) b:m(0, -6.9, 2.2, .9, .4, 2.8, PAP) b:m(0, -6.9, 4.2, 2.6, .4, .9, PAP)
	end
	-- tors: lewa połowa futrzana, prawa w blasze
	b:m(0, 0, 4.6, 14.6, 9.6, 4, BY) b:m(0, 0, 8, 18, 11, 6.6, BY) b:m(0, .6, 14, 16, 9.6, 2.4, BY) b:m(-3.4, -4.6, 5, 5.6, .8, 3.4, PY) b:m(-4.4, -5.4, 8.6, 7.4, 1.2, 5, BJ) b:m(-4.4, -5.9, 8.2, 6.4, .8, .8, BC)
	if not p.goly then
		b:m(4.8, 0, 4.4, 6.6, 10.6, 4, ST) b:m(5, 0, 8, 9, 12.2, 6.8, ST) b:m(5, -6.1, 9, 7, .8, 4.6, SJ) b:m(.9, -.2, 4.4, 1, 12.4, 10.4, ZLO) b:m(5, 0, 14.4, 8, 10.6, 1.6, SC) for i = 0, 2 do b:m(8.4, -6.4, 8.8 + i * 2, 1, .5, 1, ZLO) end
		-- pasek przez włochatą pierś
		H.lina(b, -8.6, -5.8, 14.6, 0, -6.2, 6.4, 0, 8, 1.6, DC, DR) b:m(-4.4, -6.7, 10, 2.4, .7, 2.4, ZLO)
	else for q = -1, 1, 2 do b:m(q * 4.4, -5.4, 8.6, 7.2, 1.2, 5, BJ) end b:m(0, -5.8, 5.2, 1.4, .6, 1.4, BC) end
	-- ogon
	local og = b:at(0, .5, .2, 0, 1, -30 - abs(s) * 20) og:m(0, 0, -8, 1.4, 1.4, 9, BC) og:m(0, 0, -11, 3, 3, 3.6, INK)
	-- głowa
	local h = b:at(0, -.36, 1.36, p.gs or 0, 1, (p.gl or 0) - (p.prze or 0) * .55 + (pada and -46 or 0))
	h:m(0, 2.4, -.6, 9, 7, 5, BC) h:m(0, 0, 0, 10.6, 9.4, 9, BY) h:m(0, .4, 8.6, 8.8, 8, 1.4, BC)
	h:m(0, -5.8, -1, 8.6, 5.4, 5, PY) h:m(0, -8.6, -.2, 7, 1, 3.4, PY) for q = -1, 1, 2 do h:m(q * 2.1, -9, 1.8, 1.7, .6, 1.3, INK) end
	-- kolczyk w nosie
	tar(h, 0, -9.7, -.2, 3.4, .7, ZLO) h:m(0, -10.1, -.8, 1.2, .5, 1.3, PY)
	if p.usm then h:m(0, -7.4, -2, 6, 3, 1.4, INK) h:m(0, -8.6, -1.4, 4.4, .8, .7, PAP) else h:m(0, -8.4, -1, 5.4, 1, .6, INK) end
	for q = -1, 1, 2 do
		h:m(q * 6.4, 1, 4.4, 3.6, 2, 2.4, BC) h:m(q * 6.8, .2, 4.8, 2.4, .8, 1.4, RO)
		if p.iks then H.iks(h, q * 2.7, -5, 6.4, 3) elseif p.dum then h:at(q * .27, -.5, .52, 0, 1, 0, 0):m(0, 0, 0, 2.6, .5, .8, INK) h:m(q * 2.7, -5, 6, 1, .5, .6, INK) else oko(h, q * 2.7, -4.9, 4.4, 2.5, 3, an == "stoi" and f == 3, p.red and CJ) end
		h:at(q * .28, -.52, p.wst and .84 or .74, 0, 1, 0, q * (p.zly and -26 or p.wst and 22 or p.iks and 14 or -8)):m(0, 0, 0, 3.6, .9, 1.1, INK)
		if p.wst then h:m(q * 3.9, -5, 2.8, 2, .5, 1.4, CJ) end
	end
	if p.para then for q = -1, 1, 2 do for i = 0, 2 do h:m(q * (2.4 + i * 1.4), -10.4 - i * 1.8, 1.4 + i * 1.2, 1.6 + i * .5, 1.4, 1.4 + i * .4, PAP) end end end
	roga(h)
	if p.cup then kubek(h:at(0, 0, .3))
	elseif not p.goly then -- pół hełmu z pióropuszem
		h:m(3, .4, 7.4, 6, 9.6, 3.2, ST) h:m(3, .4, 10.4, 4.4, 7.4, 1.4, SC) h:m(0, .2, 7, 1.2, 10.2, 4.6, ZLO) h:m(4, -4.6, 7, 4.4, 1, 1.4, SJ) for i = 0, 5 do h:m(0, 1 + i * 1.5, 11.4 + ({ 2.4, 3.6, 3.8, 3, 1.4, -.8 })[i + 1] + sin(f * 1.6 + i) * .5, 2.2, 1.9, 4, i % 2 == 0 and NI or NJ) end
	else h:m(0, -1.4, 9.8, 4, 4, 2, BJ) h:m(-1, -3, 11, 2, 2, 1.6, BJ) end
	-- ręce: lewa włochata z tarczą, prawa w blasze z bronią
	for q = -1, 1, 2 do
		local r, bo, zg = q < 0 and p.l or p.p, q < 0 and p.lb or p.pb, q < 0 and p.lz or p.pz
		if pada then r, bo, zg = an == "wlecz" and -176 or -150, an == "wlecz" and 4 or 40, nil end
		local bl = q > 0 and not p.goly local k = bl and ST or BY
		local a = b:at(q * .92, 0, 1.3, 0, 1, r, -q * bo)
		if bl then kula(a, 0, 0, -4, 8.6, ST, SJ) kr(a, 0, 0, -4.4, 8.8, 1, ZLO) a:m(q * 2.6, 0, 3.4, 1.8, 1.8, 2.4, SJ) else kula(a, 0, 0, -3.6, 7.4, BY, BY) end
		a:m(0, 0, -7, 4.6, 4.6, 6, k)
		local zx = q < 0 and p.lx or q > 0 and p.px local l = (zg or zx) and a:at(0, 0, -.62, 0, 1, zg or 0, zx and -q * zx or 0) or a:at(0, 0, -.62) if zg or zx then l:m(0, 0, -2.6, 5.4, 5.4, 4.4, k) end
		l:m(0, 0, -5.4, 5.2, 5.2, 5.6, bl and SC or BC) l:m(0, 0, -6, 5.8, 5.8, 1.6, bl and ZLO or DC) l:m(0, 0, -9.4, 4.6, 4.6, 3.8, bl and SJ or INK)
		local d = l:at(0, 0, -.78)
		if q < 0 and p.ta then tarcza(d:at(-.1, -.3, .1, (p.tk or 0) - (p.sk or 0) * .4, 1, -r - (p.prze or 0))) end
		if q > 0 and p.br then local w = d:at(0, 0, 0, 0, 1, p.wr or 0) if p.br == "miecz" then miecz(w, p.dl) elseif p.br == "topor" then topor(w, p.dl) else w:m(0, 0, -3, 2, 2, 8, DR) w:m(0, 0, -5, 1.4, 1.4, 2, ST) end end
	end
	if p.kon then -- konik z kijka: łebek nad rękami, kij między nogami
		local k = o:at(0, -.7, .42 + bob * .1, 0, 1, 62) k:m(0, 0, -11, 1.8, 1.8, 26, DR) for q = -1, 1, 2 do tar(k:at(q * .16, 0, -1.1, 90), 0, 0, 0, 4, 1.2, CZ) end local g_ = k:at(0, 0, 1.4, 0, 1.05, -62) g_:m(0, -1.4, 0, 4.4, 5, 7, BI) g_:m(0, -5, 2.4, 3.8, 5, 3.6, BI) g_:m(0, -7.6, 2.6, 4, 1, 2.6, RO) for q = -1, 1, 2 do g_:m(q * 1.6, -1.6, 7, 1.2, 1.4, 2, BI) g_:m(q * 2.3, -3.4, 5, .4, 1, 1.4, INK) end for i = 0, 3 do g_:m(0, 1.6, 6.4 - i * 2, 1.6, 2, 2, i % 2 == 0 and CZ or CC) end g_:m(0, -3.8, 4.4, 4.8, 1, .8, CZ)
	end
	if p.goly and an == "gacie" then for i = 0, 1 do h:m(6 + i * 1.6, -3, 9 - i * 3 + f % 2, 1.4, 1, 2, NJ) end end
	return H.d(o, { prog = .55 })
end

-- ---------- pociski i rzeczy na arenie ----------
local POC, ILE = M.POC, M.ILE
-- kula z łańcuchem i ogniwo
function M.kulka(f) local o = R.model(f * 30, 2.7) kulec(o:at(0, 0, .5), 9) return R.duszek(o, { prog = .55 }) end
function M.ogniwo(f) local o = R.model(f * 45, 2.2) o:m(0, 0, 0, 2.6, 1, 1, ST) o:m(0, 0, 0, 1, 2.6, 1.4, SC) return R.duszek(o, { prog = .5, cien = false }) end
-- topór w locie (młynek) i wbity w ziemię; kład{kierunek 0..7} = przewraca się
function POC.s1topl(f) local o = R.model(45, 2.6) topor(o:at(0, 0, .8, 0, 1, f * 45), 20) return R.duszek(o, { prog = .55 }) end ILE.s1topl = 8
local function toporW(rot, tilt) local o = R.model(rot, 3) kr(o, 0, 0, 0, 7, .8, PAL.s1depc) local h = o:at(0, 0, .3, 0, 1, tilt) local w = h:at(0, 0, 1.4, 0, 1, 90) topor(w, 16) for i = 0, 4 do o:m(cos(i * 1.26) * 4, sin(i * 1.26) * 4, 0, 2, 2, 1.4, PAL.s1trawc) end return R.duszek(o, { prog = .55 }) end
function POC.s1topw(f) return toporW(45, ({ 0, 5, -5 })[f % 3 + 1]) end ILE.s1topw = 3
for r = 0, 7 do POC["s1topk" .. r] = function(f) return toporW(r * 45, ({ 30, 62, 84 })[f % 3 + 1]) end ILE["s1topk" .. r] = 3 end
-- róża: leci i leży
local function roza(o, z, a) local b = o:at(0, 0, z, 0, 1, 0, a) b:m(0, 0, 0, 1, 1, 7, PAL.s1zie) b:m(1.2, 0, 3, 2.2, .8, 1.2, PAL.s1ziej) kula(b, 0, 0, 6.4, 5, CZ, CJ) b:m(0, -1.6, 8.6, 1.6, 1.6, 2.2, CC) end
function POC.s1roz(f) local o = R.model(45, 1.7) roza(o, .4, f * 45) return R.duszek(o, { prog = .5 }) end ILE.s1roz = 8
function POC.s1rozl(f) local o = R.model(45, 1.8) roza(o, .25 + ({ 0, .06, .12, .06 })[f % 4 + 1], 62) for i = 0, 2 do local a = f * pi / 2 + i * 2.1 o:m(cos(a) * 6, sin(a) * 6, 3 + sin(a * 2) * 2, 1, 1, 1.8, i == 0 and PAP or PAL.blyskj) end return R.duszek(o, { prog = .5 }) end ILE.s1rozl = 4
-- pomidor: leci; plama zostaje na ziemi
function POC.s1pomi(f) local o = R.model(f * 45, 1.9) kula(o:at(0, 0, .1, 0, 1, f * 30), 0, 0, 0, 6.4, CZ, CJ) o:m(0, 0, 6.6, 3.4, 1, .8, PAL.s1zie) o:m(0, 0, 6.6, 1, 3.4, .8, PAL.s1zie) return R.duszek(o, { prog = .5 }) end ILE.s1pomi = 8
function POC.s1klek(f) local o = R.model(45, 2) kr(o, 0, 0, 0, 11, .4, CZ) kr(o, 1, -1, .3, 7, .4, CJ) for i = 0, 4 do o:m(cos(i * 1.3) * 6.6, sin(i * 1.3) * 6.6, 0, 2, 2, .5, CZ) end o:m(1.4, .8, .6, 1, 1, .4, PAL.s1zolt) o:m(-2, -.6, .6, 1, 1, .4, PAL.s1zolt) return R.duszek(o, { prog = .4, cien = false }) end ILE.s1klek = 1
-- puchar spadający na głowę i konik z kijka porzucony na trawie
function POC.s1puch(f) local o = R.model(45, 2.5) kubek(o) return R.duszek(o, { prog = .55 }) end ILE.s1puch = 1
function POC.s1kij(f) local o = R.model(20, 2.5) o:m(0, 0, 0, 24, 1.8, 1.8, DR) o:m(-13, 0, 0, 7, 4.4, 4.4, BI) o:m(-15, -3, 0, 3.6, 5, 3.8, BI) for i = 0, 2 do o:m(-10.6 - i * 2, 2.4, .4, 2, 1.6, 2, CZ) end tar(o, 11, 0, 2, 4, 1.4, CZ) return R.duszek(o, { prog = .55 }) end ILE.s1kij = 1
-- spadające kawałki zbroi
function POC.s1zbr(f) local o = R.model(f * 45, 2.2) f %= 4 if f == 0 then kula(o, 0, 0, 0, 7, ST, SJ) elseif f == 1 then o:m(0, 0, 0, 8, 6, 2.4, ST) o:m(0, 0, 2.2, 6, 1, 1, ZLO) elseif f == 2 then kr(o, 0, 0, 0, 7, 2, ZLO) kr(o, 0, 0, 1.8, 4, .8, CZ) else o:m(0, 0, 0, 5, 5, 3.4, SC) for i = 0, 3 do o:m(0, i * 1.5, 3.4, 1.8, 1.6, 2.6, i % 2 == 0 and NI or NJ) end end return R.duszek(o, { prog = .5 }) end ILE.s1zbr = 8
-- płachta przy kotku
function M.plachta(f) local o = R.model(45, 2) o:m(0, 0, 9.4, 11, 1.2, 1.2, DR) for i = -4, 4 do local e = sin(i * .9 + f * 1.57) o:m(i * 1.2, e * .9, abs(i) > 3 and .6 or 0, 1.25, 1, 9.6, i % 2 == 0 and CZ or CJ) o:m(i * 1.2, e * .9, .2, 1.25, 1.2, 1, ZLO) end return R.duszek(o, { prog = .5 }) end
-- kibic na skraju areny: k = barwa, f = 0 siedzi, 1 łapy w górze
local KIB = { { PAL.popiel, NI }, { PAL.s1bial, CZ }, { PAL.s1bykj, PAL.s1zie }, { PAL.s1stalc, PAL.s1fio } }
function M.kibic(k, f) local q = KIB[k + 1] local o = R.model(45, 1.7) o:m(0, 0, 0, 5.4, 4.4, 5, q[2]) o:m(0, 0, 5, 6.4, 5.4, 5, q[1]) for s = -1, 1, 2 do o:m(s * 2.2, 0, 10, 1.8, 1.8, 1.8, q[1]) o:m(s * 1.4, -2.7, 7, 1, .4, 1.6, INK) if f == 1 then o:m(s * 3.8, 0, 4, 1.7, 1.7, 8, q[2]) o:m(s * 3.8, 0, 11.6, 2, 2, 2, q[1]) else o:m(s * 3.2, -1, 1.4, 1.6, 1.8, 3.6, q[2]) end end if f == 1 then o:m(0, -2.8, 5.4, 2, .4, 1.4, INK) end return R.duszek(o, { prog = .5 }) end
M.WYG = { s1byk = { f = M.byk, n = { stoi = 4, idzie = 8, tarcza = 4, szpada = 4, topor = 3, kula = 2, fleks = 4, grzebie = 2, szarza = 4, tup = 3, konik = 4, puchar = 4, pad = 2, wlecz = 2, gacie = 2, ucieka = 4, ryczy = 4, oglusz = 4 }, osiem = { tarcza = true, szpada = true, topor = true, kula = true, fleks = true, grzebie = true, szarza = true, tup = true, konik = true, puchar = true, pad = true, wlecz = true, gacie = true, ucieka = true, ryczy = true, oglusz = true }, st = {} } }
return M
