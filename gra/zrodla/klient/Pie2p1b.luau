--!native
--!optimize 2
-- Boss: THE CHAINMASTER. Diabelski buldog w trzech obrożach naraz, owinięty łańcuchami, których sam już nie umie rozplątać.
-- Zwykły atak: krótki łańcuch trzaska w tę samą linię dwa razy, tam i z powrotem. Jego pomysł: rozpina łańcuchy przez całą salę, każdy zapięty na kłódkę. Szarpnięty tnie wzdłuż swojej linii, a po ostatnim boss sunie ręka za ręką. Dwie rozbite kłódki i łańcuchy wracają do właściciela.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.3 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local BL, BLC, BLJ, BLK, ZE, ZEC, ZEJ = PAL.i2bl, PAL.i2blc, PAL.i2blj, PAL.i2blk, PAL.i2zel, PAL.i2zelc, PAL.i2zelj
local LA, LAJ, LAC, ZR, ZRJ = PAL.i2law, PAL.i2lawj, PAL.i2lawc, PAL.i2zar, PAL.i2zarj
local PT, PTC, PTJ, MO, MOC = PAL.i2pat, PAL.i2patc, PAL.i2patj, PAL.i2mos, PAL.i2mosc
local FI, FIC, FIJ, SK, SKC, RO = PAL.i2fio, PAL.i2fioc, PAL.i2fioj, PAL.i2sko, PAL.i2skoc, PAL.i2roz
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
local function kolo(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, g, r * q[1], r * q[2], k) end end

-- ---------- wygląd ----------
-- n ogniw w dół osi z od punktu
local function lanc(o, x, y, z, n, k) for i = 0, n - 1 do if i % 2 == 0 then o:m(x, y, z - (i + 1) * 1.7, 1.9, .8, 2, k or BLJ) else o:m(x, y, z - (i + 1) * 1.7, .8, 1.9, 2, ZEJ) end end end
local function klodka(o, x, y, z, k) o:m(x, y, z, 3.4 * k, 1.6 * k, 3 * k, MO) o:m(x, y - .3 * k, z + .4 * k, 2.6 * k, 1.6 * k, 2.2 * k, MOC) for q = -1, 1, 2 do o:m(x + q * 1.1 * k, y, z + 3 * k, .7 * k, .8 * k, 1.4 * k, BLJ) end o:m(x, y, z + 4.2 * k, 2.9 * k, .8 * k, .7 * k, BLJ) o:m(x, y - 1.1 * k, z + .8 * k, .7 * k, .4 * k, 1.3 * k, INK) end
-- pr = prawa łapa, le = lewa: { pochylenie (minus = do przodu), uniesienie w bok, zgięcie }; lp, ll = ile ogniw zwisa z nadgarstka; bic = łańcuch prosto z prawej łapy
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .5, pr = { -8, 24 + s * 3, -34 }, le = { -8, 24 + s * 3, -34 }, og = f, dysz = s } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { s = s, z = abs(cos(a)) * 1, chyl = 8, bok = s * 4, pr = { s * 34, 26, -30 }, le = { -s * 34, 26, -30 }, og = f } end,
	-- trzask: 0 zamach, 1 łańcuch prosto, 2 ściąga z powrotem
	trzask = function(f) return ({ { chyl = -14, tul = 24, pr = { -168, 30, -30 }, le = { -40, 30, -40 }, wind = true, oko = "zly" }, { chyl = 20, tul = -16, pr = { -92, 0, 0 }, le = { 20, 40, -30 }, bic = 13, oko = "zly", ust = true, z = -.6 }, { chyl = -6, tul = 6, pr = { -70, 16, -50 }, le = { -50, 20, -60 }, bic = 5, oko = "zly" } })[f + 1] end,
	-- rozpina: obie łapy w bok, łańcuchy lecą
	rzuca = function(f) return { chyl = -6, gl = -10, z = f * .5, pr = { -80, 84 + f * 8, 0 }, le = { -80, 84 + f * 8, 0 }, lp = 2, ll = 2, ust = true, oko = "zly" } end,
	-- szarpie wszystkie naraz
	ciagnie = function(f) return { chyl = f == 0 and 16 or -20, z = -1.2, gl = f == 0 and 0 or 14, pr = f == 0 and { -100, 10, 0 } or { -60, 26, -90 }, le = f == 0 and { -100, 10, 0 } or { -60, 26, -90 }, bic = f == 0 and 6 or 4, bic2 = f == 0 and 6 or 4, oko = "zly", ust = f == 1, roz = true } end,
	-- ręka za ręką
	wspin = function(f) local a = f / 4 * 2 * pi local s = sin(a) return { s = s, chyl = 34, gl = -26, z = -1, pr = { -120 + s * 40, 6, -20 }, le = { -120 - s * 40, 6, -20 }, bic = 4, oko = "zly", ust = true, og = f } end,
	-- kula: 0 kręci nad głową, 1 puszcza, 2 leci za nią na łańcuchu
	kula = function(f) return ({ { chyl = -8, pr = { -172, 14, 0 }, le = { -20, 50, -60 }, oko = "zly", ust = true }, { chyl = 22, pr = { -96, 0, 0 }, le = { 10, 50, -30 }, bic = 5, oko = "zly", ust = true }, { chyl = -34, z = 2.6, gl = 20, pr = { -100, 6, 0 }, le = { -100, 6, 0 }, bic = 4, lata = true, oko = "wielkie", ust = true, s = 1 } })[f + 1] end,
	-- obroża: trzyma ją nad głową, potem zaciska pięści
	obroza = function(f) return f < 2 and { chyl = -8, gl = -8, z = f * .6, pr = { -160, 24, 0 }, le = { -160, 24, 0 }, wreku = true, ust = true, oko = "zly" } or { chyl = 14, pr = { -86, -12, -40 + f % 2 * 10 }, le = { -86, -12, -40 + f % 2 * 10 }, oko = "zly", ust = true } end,
	gniew = function(f) return { chyl = f == 0 and -14 or 4, gl = -14, z = f == 0 and .8 or -.8, pr = { -140, 60 - f * 20, -30 }, le = { -140, 60 - f * 20, -30 }, lp = 3, ll = 3, oko = "zly", ust = true, roz = true } end,
	-- zaplątany we własne łańcuchy
	splat = function(f) return { chyl = 6, bok = ({ -7, 0, 7, 0 })[f + 1], z = -1.6, gb = ({ 12, 0, -12, 0 })[f + 1], pr = { -14, 4, -24 }, le = { -14, 4, -24 }, kokon = true, oko = "x", ust = true, lp = 0, ll = 0 } end,
	-- zjeżdża z góry na łańcuchu
	zjazd = function(f) return { chyl = 0, bok = f * 8 - 4, pr = { -176, 4, 0 }, le = { -20, 60 + f * 20, -40 }, gora = true, lata = true, s = f - .5, oko = "zwykle", og = f } end,
	-- obroże puszczają jedna po drugiej: f = ile już spadło
	pusc = function(f) return { chyl = -8 + f * 3, z = -f * .4, gl = -16 + f * 6, pr = { -60, 60, -70 }, le = { -60, 60, -70 }, bez = f, oko = "wielkie", ust = true, lp = 0, ll = 0 } end,
}
function M.mistrz(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f)
	local s, bez = p.s or 0, p.bez or 0
	local b0 = o:at(0, 0, (p.z or 0) * .1 + (p.lata and .12 or 0), p.tul or 0)
	for q = -1, 1, 2 do
		local x = q * (p.roz and 4 or 3) local k = -s * q * 3 local u = p.lata and 1 or max(0, s * q) * 1.8
		b0:m(x, k - .8, u - (p.lata and 0 or p.z or 0), 4.2, 5.6, 1.6, ZEC) b0:m(x, k - 2.4, u + .9 - (p.lata and 0 or p.z or 0), 4.4, 2.4, 1.4, MO) b0:m(x, k * .6, 1.4 + u, 3.6, 3.8, 3, FIC) b0:m(x, k * .5, 1.2 + u, 4, 4.2, 1, ZEJ)
	end
	local b = b0:at(0, 0, .42, 0, 1, p.chyl or 0, p.bok or 0)
	-- spodnie, pas z łańcucha i kłódka jak pępek
	b:m(0, 0, 0, 10, 7.4, 2.6, SKC) b:m(0, 0, 2, 10.8, 8, 1.2, ZEJ) for i = -2, 2 do if i ~= 0 then b:m(i * 2, -4.1, 2, 1.4, .8, 1.3, BLJ) end end
	b:m(0, .2, 2.8, 10.6, 7.6, 3, FI) b:m(0, -.4, 2.8, 7.4, 7.6, 3.6, FIJ) b:m(0, .2, 5.4, 12.6, 8, 4.4, FI) b:m(0, .2, 6.2, 13.8, 7, 2.8, FI) for q = -1, 1, 2 do b:m(q * 2.8, -3.9, 6, 4.6, .8, 2.6, FIJ) end
	if bez < 1 then
		for i = -4, 4 do for q = -1, 1, 2 do local t = (i + 4) / 8 b:m(q * i * 1.45, -4.4 - (q > 0 and .5 or 0), 2.8 + t * 6.6, i % 2 == 0 and 1.8 or 1, .8, i % 2 == 0 and 1.1 or 1.9, i % 2 == 0 and BLJ or ZEJ) end end klodka(b, 0, -5, 4.2, 1)
		-- na plecach bęben z zapasem
		for q = -1, 1, 2 do kolo(b, q * 4.4, 5.6, 6, 6.8, 1, MO) end for i = -1, 1 do kolo(b, i * 2.4, 5.6, 6, 5, 2.2, i == 0 and BLC or ZEJ) end lanc(b, 2, 8, 4, 3)
	end
	-- ogonek: obcięty, ale merda
	b:at(0, .4, .24, 0, 1, -40, sin((p.og or 0) * 1.6) * 24):m(0, 0, 0, 1.8, 1.8, 3, FI)
	if p.kokon then for i = 0, 4 do kr(b, 0, 0, .6 + i * 2, 14.6 - abs(i - 2) * .6, 1.2, i % 2 == 0 and BLJ or ZEJ) end klodka(b, 0, -7.4, 3.4, 1.4) end
	local function reka(q, r, ile, prosty)
		local a = b:at(q * .62, 0, .84, 0, 1, r[1], -q * r[2]) a:m(0, 0, -4.6, 4.2, 4.4, 5.6, FI) a:m(0, 0, -.6, 4.8, 4.6, 1.8, FIJ)
		local e = a:at(0, 0, -.44, 0, 1, r[3]) e:m(0, 0, -4, 3.6, 3.8, 4.4, FI) e:m(0, 0, -4, 4.6, 4.6, 2.2, ZE) for c = -1, 1, 2 do e:m(c * 2.5, 0, -3.4, .9, .9, 1, BLK) e:m(0, c * 2.5, -3.4, .9, .9, 1, BLK) end e:m(0, 0, -7.2, 4.4, 4.2, 3.4, FI) e:m(0, -1.8, -7, 3.6, 1, 1.4, FIJ)
		if prosty then lanc(e, 0, 0, -7, prosty) elseif bez < 2 then lanc(e, 1.6, 1.8, -3.6, ile or 4) end
		return e
	end
	local pr, le = reka(-1, p.pr, p.lp, p.bic), reka(1, p.le, p.ll, p.bic2)
	if p.wind then local c = pr:at(0, 0, -.72, 0, 1, 100) lanc(c, 0, 0, 0, 5) local c2 = c:at(0, 0, -.85, 0, 1, 60) lanc(c2, 0, 0, 0, 4) end
	if p.gora then local c = pr:at(0, 0, -.7, 0, 1, 0, 0) lanc(c, 0, 0, 0, 8) end
	if p.wreku then local c = b:at(0, -.2, 1.9) for i = 0, 11 do local a = i * pi / 6 c:m(cos(a) * 6, sin(a) * 4.6, 0, 2.8, 2.8, 2, LA) if i % 2 == 0 then c:m(cos(a) * 7.6, sin(a) * 6, .5, 1, 1, 1, BLK) end end c:m(0, -5.6, -.4, 2.8, 1.4, 2.8, MO) end
	-- ---------- trzy obroże, jedna na drugiej ----------
	local n = b:at(0, -.06, .94, 0, 1, (p.gl or 0) * .4) kr(n, 0, 0, 0, 7.4, 3.6, FIC)
	if bez < 1 then kr(n, 0, 0, -.2, 10.4, 1.7, LA) for i = 0, 7 do local a = i * pi / 4 + .39 n:m(cos(a) * 5.4, sin(a) * 5.4, .2, 1.1, 1.1, 1, BLK) end end
	if bez < 2 then kr(n, 0, 0, 1.4, 9.4, 1.5, PT) n:m(0, -5.2, -.6, 1.4, .7, 2.4, PAP) for q = -1, 1, 2 do n:m(q * .9, -5.2, 1.4, 1.1, .7, 1, PAP) n:m(q * .9, -5.2, -1.2, 1.1, .7, 1, PAP) end end
	if bez < 3 then kr(n, 0, 0, 2.8, 8.4, 1.4, ZR) kr(n, 2.8, -4, 1.4, 2, 1.8, MO) n:m(2.8, -4.9, 1.6, .6, .4, .8, INK) end
	-- ---------- buldog ----------
	local h = n:at(0, -.08, .4, 0, 1, (p.gl or 0) * .6, p.gb or 0)
	h:m(0, 0, 0, 9.6, 7.4, 6.4, FI) h:m(0, 0, 1, 10.6, 6.6, 3.6, FI) h:m(0, -.2, 6, 7.6, 6, 1.2, FI)
	for q = -1, 1, 2 do
		h:m(q * 2.4, -4.2, .8, 4, 2.6, 3, FIJ) h:m(q * 2.8, -4.6, .2, 3, 2, 1.4, FIJ) h:m(q * 1.6, -5.6, 1.6, .5, .3, .5, FIC) h:m(q * 3, -5.6, 1.4, .5, .3, .5, FIC) -- fafle
		local u = h:at(q * .42, .06, .58, 0, 1, -10, q * 34) u:m(0, 0, 0, 3, 1.4, 2.4, FI) u:m(q * .9, -.6, 1.6, 2.6, 1.4, 1.6, FIC) -- oklapnięte uszy
		local r = h:at(q * .22, -.06, .7, 0, 1, -12, q * 16) r:m(0, 0, 0, 2, 2, 1.8, PAP) r:m(q * .3, 0, 1.6, 1.3, 1.3, 1.6, PAL.i2parc)
		local ok = p.oko or "zwykle"
		if ok == "x" then for c = -1, 1, 2 do h:at(q * .22, -.38, .5, 0, 1, 0, c * 45):m(0, 0, -1.3, .7, .4, 2.6, INK) end
		elseif ok == "wielkie" then h:m(q * 2.2, -3.8, 3.9, 2.6, .5, 2.6, PAP) h:m(q * 2.2, -4, 4.6, 1, .4, 1.1, INK)
		else h:m(q * 2.2, -3.8, 4, 2.2, .5, 1.9, ZR) h:m(q * 1.9, -4, 4.2, .9, .4, 1.4, INK) h:at(q * .23, -.4, .6, 0, 1, 0, q * (ok == "zly" and -22 or -8)):m(0, 0, -.3, 3.6, .9, 1.2, FIC) end
	end
	-- wielki nos z kółkiem, dolna szczęka wysunięta, dwa kły do góry
	h:m(0, -5.2, 3, 2.8, 1.6, 1.8, INK) h:m(-.6, -6.1, 4, .7, .3, .5, FIJ) for q = -1, 1, 2 do h:m(q * 1, -6, 1.6, .6, .6, 1.8, MO) end h:m(0, -6, 1, 2.4, .6, .8, MO)
	local dz = p.ust and -2.2 or -.8 h:m(0, -4, dz, 6.6, 3.4, 1.6, FI) h:m(0, -4.2, dz + 1.4, 5.4, 2.6, p.ust and 1.8 or .4, PAL.i2lawc) if p.ust then h:m(0, -5, dz + 1.4, 2.4, 1.8, .7, RO) end for q = -1, 1, 2 do h:m(q * 2.6, -5.4, dz + 1.4, 1.1, .9, 2.4, PAP) end
	if p.kokon then for i = 0, 2 do local a = f * pi / 2 + i * 2.1 h:m(cos(a) * 6, sin(a) * 6, 9, 1.4, 1.4, 1.4, i == 0 and PAP or ZR) end end
	return R.duszek(o, { prog = .7 })
end
-- pod spodem, bez łańcuchów i obroży, był mały, szczęśliwy piesek
function M.piesek(rot, f)
	local o = R.model(rot, 1.9) local a = f / 4 * 2 * pi local s = sin(a)
	for q = -1, 1, 2 do for c = -1, 1, 2 do o:m(q * 1.6, c * 2.2 - s * q * c * 1.6, max(0, s * q * c) * 1.2, 1.6, 1.9, 3, FI) end end
	local b = o:at(0, 0, .28 + abs(cos(a)) * .16) b:m(0, 0, 0, 4.4, 7, 3.6, FI) b:m(0, -.6, -.2, 3.2, 5, 1, FIJ) b:at(0, .34, .3, s * 50, 1, -30):m(0, 0, 0, 1.2, 1.2, 3.6, FI)
	local h = b:at(0, -.4, .3, 0, 1, -8, s * 6) h:m(0, 0, 0, 5.8, 4.8, 4.6, FI) h:m(0, -2.8, .3, 3.6, 1.8, 2, FIJ) h:m(0, -3.8, 1.8, 1.4, .6, 1, INK) h:m(0, -3.6, -.8, 1.8, .6, 1.5, RO) for q = -1, 1, 2 do h:m(q * 1.5, -2.5, 2.4, 1.6, .4, 1.8, PAP) h:m(q * 1.4, -2.7, 2.6, .8, .3, 1.3, INK) h:at(q * .28, 0, .4, 0, 1, 0, q * (30 + s * 20)):m(0, 0, 0, 1.8, 1.4, 2.8, FIC) h:m(q * 1.2, -.6, 4.4, 1, 1, 1, PAP) end
	return R.duszek(o, { prog = .5 })
end
-- kłódka na końcu łańcucha: 0-1 pilnuje, 2 aż podskakuje
function M.klod(f, r)
	local o = R.model(45, 1.8) kr(o, 0, 0, 0, 9, 1.2, ZEC) local b = o:at(0, 0, .12 + (f == 2 and .1 or 0), 0, 1, 0, f == 2 and 6 or 0)
	b:m(0, 0, 0, 8.4, 4.4, 7.6, MO) b:m(0, 0, 0, 9, 5, 1, MOC) b:m(0, 0, 6.8, 9, 5, 1, MOC) for q = -1, 1, 2 do b:m(q * 2.6, 0, 7.6, 1.6, 1.8, 3.4, BLJ) b:m(q * 2, -2.4, 4, 2, .5, 1.6, PAP) b:m(q * 1.8, -2.6, 4.2, .9, .4, 1.2, INK) b:at(q * .2, -.26, .58, 0, 1, 0, q * -20):m(0, 0, 0, 2.6, .5, .7, INK) end b:m(0, 0, 10.8, 6.8, 1.8, 1.6, BLJ)
	b:m(0, -2.5, 2.2, 1.6, .5, 1.4, INK) b:m(0, -2.5, 1, .9, .5, 1.6, INK) if r then b:m(3, -2.4, 2, .5, .4, 3, LA) b:m(2.4, -2.4, 4.4, 1.4, .4, .5, LA) end
	return R.duszek(o, { prog = .5 })
end
-- leżące ogniwa: osobny typ na każdy kierunek; 0 luźne, 1-2 napięte aż do czerwoności
for k = 0, 7 do B.POC["i2og" .. k] = function(f)
	local o = R.model(k * 22.5, 1.25) for i = -2, 2 do local x = f == 0 and sin(i * 1.7) * 1.6 or f == 2 and (i % 2 - .5) * .8 or 0 local z = f == 0 and .1 or 1.4 if i % 2 == 0 then o:m(x, i * 3.2, z, 3, 4.2, 1.2, f == 0 and BLJ or LAJ) o:m(x, i * 3.2, z + .5, 1.2, 2.2, .9, f == 0 and ZEC or ZR) else o:m(x, i * 3.2, z - .1, 1.2, 4.2, 2, f == 0 and ZEJ or LA) end end
	return R.duszek(o, { prog = .4 })
end end
function B.POC.i2kula(f) local o = R.model(45, 1.7) local b = o:at(0, 0, .5, 0, 1, f * 45) b:box(0, 0, -.4, .74, .74, .74, ZEC) b:box(0, 0, -.4, .9, .56, .56, ZEC) b:box(0, 0, -.4, .56, .9, .56, ZEC) b:box(0, 0, -.52, .56, .56, .94, ZEC) for i = 0, 3 do local a = i * pi / 2 b:m(cos(a) * 5, 0, sin(a) * 5 - 1, 1.6, 1.6, 1.6, BLK) end b:m(-1.6, -3.8, 1, 1.4, .4, 1, BLK) return R.duszek(o, { prog = .5 }) end
-- kula, która wylądowała: 0-1 z wgniecioną ziemią, 2 mruga
function B.POC.i2kulas(f) local o = R.model(45, 1.9) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 6.4, sin(a) * 6.4, 0, 3, 2.6, 1 + i % 3 * .7, i % 2 == 0 and ZEJ or BLC) end kr(o, 0, 0, 0, 9, 7.4, ZEC) kr(o, 0, 0, 1.6, 10.4, 4.4, ZEC) kr(o, 0, 0, 7, 6.6, 1.2, ZE) for q = -1, 1, 2 do o:m(q * 2, -5.2, 3.8, 2, .5, f == 2 and .5 or 1.8, ZR) if f < 2 then o:m(q * 2, -5.4, 3.9, .8, .4, 1.4, INK) end o:m(q * 5.6, 0, 3, 1.4, 1.4, 1.4, BLK) end o:m(0, -5.2, 2, 2, .5, .6, INK) o:m(0, 0, 8, 2.4, 2.4, 1.6, BLJ) return R.duszek(o, { prog = .5 }) end
-- obroża na ziemi: zaciska się o trzy dziurki
local OBR = { 5.1, 3.5, 1.8 }
function B.POC.i2obr(f)
	local r = OBR[min(2, f) + 1] * 10 local n = f == 0 and 26 or f == 1 and 18 or 10 local o = R.model(45, 1) for i = 0, n - 1 do local a = i / n * 2 * pi local h = o:at(cos(a) * r * .1, sin(a) * r * .1, 0, a * 57.3 + 90) h:m(0, 0, 0, r * 6.6 / n, 2, 3.4, i % 2 == 0 and LA or LAC) if i % 2 == 0 then h:m(0, -1.4, .9, 1.7, 1.2, 1.7, ZR) h:m(0, -2, 1, .6, .4, .7, INK) end end
	local s = o:at(r * .0707, -r * .0707, 0, 45) s:m(0, 0, 0, 7, 3, 5, MO) s:m(0, -.6, 1, 4.4, 3, 3, MOC) kr(s, 0, -3, -.1, 4, 2.6, ZR)
	return R.duszek(o, { prog = .4 })
end
-- obroża w locie i dzwonek
function B.POC.i2obl(f) local o = R.model(45, 1.6) local b = o:at(0, 0, .5, f * 30, 1, 30 + f * 45) for i = 0, 9 do local a = i * pi / 5 b:m(cos(a) * 4.4, sin(a) * 4.4, -1, 2.6, 2.6, 2, i % 2 == 0 and LA or LAJ) if i % 2 == 0 then b:m(cos(a) * 6, sin(a) * 6, -.5, 1, 1, 1, BLK) end end return R.duszek(o, { prog = .4 }) end
function M.ogniwo(f) local o = R.model(45, 1.5) if f == 0 then o:m(0, 0, 0, 2.6, 1.2, 1.8, BLJ) o:m(0, 0, .5, 1.2, 1.4, .8, ZEC) else o:m(0, 0, 0, 1.2, 2.6, 1.8, ZEJ) end return R.duszek(o, { prog = .4 }) end
B.M = M

-- ---------- lista ----------
B.T = {
	i2lanc = { n = "THE CHAINMASTER", hp = 300000, bije = 3.9, exp = 350, zl = { 980, 1300 }, r = 1.8, wys = 5, pas = 7.4, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, zyw = 25, boss = true, dud = true, kol = { FI, FIC, BLJ, LA, MO } },
	i2klod = { n = "PADLOCK", hp = 900, exp = 8, zl = { 2, 5 }, r = 1, wys = 2.2, pas = 3.2, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, kol = { MO, MOC, BLJ } },
}
B.STANY = { "i2trzask", "i2sala", "i2wspin", "i2kula", "i2obroza", "i2splat", "i2gniew", "i2zjazd", "i2pusc", "i2piesek" }
local ISK, ZEL = { ZR, LAJ, BLK }, { BLJ, ZEJ, MO }
local SILA = { 1, 1.1, 1.22 }
local G_, Be_ = nil, nil
local function klot(r) return floor((r + 720) / 22.5 + .5) % 8 end

-- pociski z ujemnym czasem czekają tu na swoją kolej (silnik ruszyłby je od razu)
local cze = {}
local function puszczaj(poc, dt) for i = #cze, 1, -1 do local p = cze[i] p.cz -= dt if p.cz <= 0 then table.remove(cze, i) if p.kto.hp > 0 and p.dl > 0 then table.insert(poc, p) end end end end
function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	local function rzuc(p) if p.t < 0 then p.cz, p.t = -p.t, 0 table.insert(cze, p) else table.insert(poc, p) end end
	G_, Be_ = G, Be
	local cZR, cBL = O.c(ZR), O.c(BLK)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .5, .35 })[w.fazaB or 1] end
	local function kasuj(w) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, .8, 8, ZEL, 6) end end table.clear(cze) for _, p in poc do if p.lz == w then p.dl = 0 end end end
	-- ogniwa wzdłuż linii; f(p) = klatka
	local function linia(w, X, Y, rot, dl, cz, op, f) local a, b = G.kier(rot) local l = {} for i = 1, floor(dl / 2 + .5) do local p = { typ = "i2og" .. klot(rot), x = X + a * (i * 2 - 1), y = Y + b * (i * 2 - 1), z = 0, t = -(op or 0) * i, dl = cz, stoi = true, kto = w, lz = w, fr = f } rzuc(p) table.insert(l, p) end return l end
	local function zywa(p) return floor(p.t * 30) % 2 + 1 end
	-- prosta przez punkt (px, py) od brzegu do brzegu areny
	local function cieciwa(w, px, py, rot, RR) local x, y = G.kier(rot) local b = px * x + py * y local s = sqrt(max(0, b * b - (px * px + py * py) + RR * RR)) return w.dx + px + x * (-b - s), w.dy + py + y * (-b - s), 2 * s end
	local S = {}

	-- DOUBLE CRACK: łańcuch trzaska w linię, a po chwili ta sama linia obrywa drugi raz, od końca do niego
	function S.i2trzask(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.t0 = true, 0, nil end
		if q.ile == 0 and d > 6 and w.t < .9 then obrot(w, G.cel(w, dx, dy), 500 * dt) N.gonKota(w, dx, dy, 9, dt) q.t0 = w.t return end
		local n, tem, u = fa == 3 and 2 or 1, 1.25, w.t - (q.t0 or 0)
		if q.ile < n and u > q.ile * tem then
			q.ile += 1 q.cT = w.t w.rot = G.cel(w, dx, dy) local r = w.rot local a, b = G.kier(r) local X, Y = w.x, w.y
			G.dzwiek("g_p3smig", .8, .8)
			Be.pas(X, Y, r, 9.6, .95, .56, sila(w, 20, 25), w, function()
				q.ct2 = w.t linia(w, X + a, Y + b, r, 8.4, .3, .012, zywa) G.dzwiek("g_p5lancuch", .9, 1.3) G.dzwiek("g_p3kolt", .5, 1.6) G.wstrzas(3) sypnij(X + a * 9, Y + b * 9, 1, 14, ISK, 8)
				Be.pas(X + a * 9.6, Y + b * 9.6, r + 180, 9, .95, .44, sila(w, 18, 23), w, function() linia(w, X + a, Y + b, r, 8.4, .22, 0, zywa) G.dzwiek("g_p5lancuch", .8, .9) G.wstrzas(2) for i = 1, 4 do sypnij(X + a * i * 2, Y + b * i * 2, .6, 4, ISK, 6) end end, { kolor = cZR })
			end, { od = .8 })
		end
		if u > n * tem + .1 then q.t0 = nil wolny(w) end
	end
	-- CHAINS ACROSS THE HALL: rozpina łańcuchy od ściany do ściany, każdy na kłódce; potem szarpie jeden po drugim
	function S.i2sala(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		local n = fa == 1 and 3 or 4
		if not w.bum then
			w.bum, q.ch, q.zer, q.nas = true, {}, 0, 1
			G.dzwiek("g_p5lancuch", 1.1, .8) G.dzwiek("g_lew", .6, .7)
			local a0 = los(0, 180)
			for i = 1, n do
				local rot = a0 + (i - 1) * 180 / n + los(-10, 10) if los(0, 1) < .5 then rot += 180 end
				local px, py = w.x + dx - w.dx, w.y + dy - w.dy if i > 1 then local a, r = los(0, 6.28), los(1, 6.5) px, py = cos(a) * r, sin(a) * r end
				local l = px * px + py * py if l > 100 then l = 10 / sqrt(l) px, py = px * l, py * l end
				local X, Y, dl = cieciwa(w, px, py, rot, 16.4) local a, b = G.kier(rot)
				local kx, ky = X + a * 2.2, Y + b * 2.2 if G.zajete(kx, ky) then kx, ky = X + a * (dl - 2.2), Y + b * (dl - 2.2) end if G.zajete(kx, ky) then kx, ky = X + a * dl * .5, Y + b * dl * .5 end
				local c = { X = X, Y = Y, rot = rot, dl = dl } q.ch[i] = c
				c.l = linia(w, X, Y, rot, dl, 9, .03, function() return c.nap and floor(G.czas() * 24) % 2 + 1 or 0 end)
				local v = N.przywolaj(w, 1, "i2klod") if v then v.x, v.y, v.dx, v.dy, v.el, v.zly = kx, ky, kx, ky, nil, true c.v = v sypnij(kx, ky, .8, 10, ZEL, 6) end
			end
		end
		-- rozbita kłódka: łańcuch strzela z powrotem w niego
		for _, c in q.ch do if c.v and not c.pek and not c.cie and (c.v.hp <= 0 or c.v.umar) then
			c.pek = true for _, p in c.l do p.dl = 0 sypnij(p.x, p.y, .5, 2, ZEL, 5) end q.zer += 1
			rzuc({ typ = "i2obl", x = c.v.x, y = c.v.y, z = .6, X0 = c.v.x, Y0 = c.v.y, X = w.x, Y = w.y, t = 0, dl = .5, fr = function(p) return floor(p.t * 18) % 8 end }) q.wT = .5 G.dzwiek("g_p5lancuch", 1, 1.6)
		end end
		if q.wT then q.wT -= dt if q.wT <= 0 then q.wT = nil w.hp = max(w.mhp * .02, w.hp - w.mhp * .015) sypnij(w.x, w.y, 1.6, 18, ZEL, 8) G.dzwiek("rzmetal", 1, .8) G.wstrzas(4) if q.zer >= 2 then kasuj(w) stan(w, "i2splat") return end end end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		-- szarpanie
		local t0 = 2.7 + (q.nas - 1) * .66
		if q.nas <= n and w.t > t0 then
			local c = q.ch[q.nas] q.nas += 1
			if not c.pek then
				c.cie, c.nap, q.szT = true, true, w.t G.dzwiek("g_p5lancuch", .9, 1.1)
				Be.pas(c.X, c.Y, c.rot, c.dl, 1.05, .62, sila(w, 26, 32), w, function()
					G.wstrzas(5) G.dzwiek("g_p3smig", 1, .7) G.dzwiek("rzmetal", .9, .7) local a, b = G.kier(c.rot) for i = 1, floor(c.dl / 3) do sypnij(c.X + a * i * 3, c.Y + b * i * 3, .5, 4, ISK, 7) end
					if c.v and c.v.hp > 0 then if G.znikl then G.znikl(c.v) end c.v.hp, c.v.umar, c.v.t = 0, true, 0 end q.ost = c if q.nas <= n then for _, p in c.l do p.dl = p.t + .12 end end
				end)
			end
		end
		if q.nas > n and w.t > 2.7 + (n - 1) * .66 + .8 then
			local c = q.ost if c then q.ost = nil q.wc = c stan(w, "i2wspin") else kasuj(w) wolny(w, .4) end
		end
	end
	-- ręka za ręką: wskakuje na koniec ostatniego łańcucha i sunie po nim przez całą salę
	function S.i2wspin(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		local c = q.wc if not c then wolny(w) return end
		if not w.bum then
			w.bum, q.ox, q.oy, q.prz = true, w.x, w.y, 0 local a, b = G.kier(c.rot)
			-- z tego końca, który bliżej
			if (w.x - c.X) ^ 2 + (w.y - c.Y) ^ 2 > (w.x - c.X - a * c.dl) ^ 2 + (w.y - c.Y - b * c.dl) ^ 2 then c.X, c.Y, c.rot = c.X + a * c.dl, c.Y + b * c.dl, (c.rot + 180) % 360 a, b = -a, -b end
			q.sx, q.sy = a, b c.X, c.Y, c.dl = c.X + a * 1.6, c.Y + b * 1.6, c.dl - 3.2
			for _, p in c.l do p.dl = p.t + 2.6 end c.nap = true G.dzwiek("zryw", .9, .6) Be.pas(c.X, c.Y, c.rot, c.dl + 1.6, 1.9, .95, 0, w, nil, {})
		end
		if w.t < .5 then local e = w.t / .5 w.x, w.y, w.z = q.ox + (c.X - q.ox) * e, q.oy + (c.Y - q.oy) * e, 3 * 4 * e * (1 - e) w.rot = c.rot return end
		w.z = 0 if w.t < .95 then w.x, w.y, w.rot = c.X, c.Y, c.rot return end
		local V = 19
		if q.prz == 0 then G.dzwiek("g_p5lancuch", 1.2, 1.4) rzuc({ typ = "i2zderz", x = c.X + q.sx, y = c.Y + q.sy, z = .2, vx = q.sx * V, vy = q.sy * V, t = 0, dl = c.dl / V, dmg = sila(w, 27, 33), kto = w, r = 1.9, przez = true, fr = function(p) return floor(p.t * 16) % 4 end }) end
		local s = min(V * dt, c.dl - q.prz) q.prz += s w.x, w.y = c.X + q.sx * q.prz, c.Y + q.sy * q.prz
		q.sl = (q.sl or 0) + s if q.sl > 2.8 then q.sl = 0 G.dzwiek("rzmetal", .5, 1.4) for k = -1, 1, 2 do local x, y = w.x - q.sy * k * 3.2, w.y + q.sx * k * 3.2 Be.strefa(x, y, 1.3, .5, sila(w, 13, 17), w, function(X, Y) sypnij(X, Y, .8, 6, ISK, 6) end, cZR) end end
		if q.prz >= c.dl - .01 then G.wstrzas(6) G.dzwiek("wielkie", 1, .8) sypnij(w.x, w.y, 2, 22, ISK, 8) q.wc, q.sl = nil, nil kasuj(w) wolny(w, 1.3) end
	end
	-- BALL AND CHAIN: rzuca kulą, a że kula cięższa od niego, to on lata dookoła niej
	function S.i2kula(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.et, q.etT = true, "kreci", 0 G.dzwiek("g_p3smig", .8, .5) end
		q.etT += dt
		if q.et == "kreci" then
			obrot(w, G.cel(w, dx, dy), 500 * dt) if floor(q.etT / .22) ~= floor((q.etT - dt) / .22) then G.dzwiek("g_p3smig", .7, .6 + q.etT * .6) end
			if q.etT > .75 then
				local X, Y = G.za(w, .3) if G.zajete(X, Y) or (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 > 170 then local l = max(1, sqrt((w.x + dx - w.dx) ^ 2 + (w.y + dy - w.dy) ^ 2) / 11) X, Y = w.dx + (w.x + dx - w.dx) / l, w.dy + (w.y + dy - w.dy) / l end
				q.et, q.etT, q.lx, q.ly = "rzut", 0, X, Y
				rzuc({ typ = "i2kula", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, fr = function(p) return floor(p.t * 14) % 8 end }) G.dzwiek("rzut", 1, .5)
				Be.strefa(X, Y, 2.7, .8, sila(w, 28, 34), w, function(a, b) G.wstrzas(7) G.dzwiek("wielkie", 1, .7) G.dzwiek("g_kamien", 1, .7) sypnij(a, b, 2.4, 26, ZEL, 8) if w.hp > 0 and w.stan == "i2kula" then rzuc({ typ = "i2kulas", x = a, y = b, z = 0, t = 0, dl = 4, stoi = true, kto = w, lz = w, fr = function(p) return p.t % 1.2 > 1.06 and 2 or 0 end }) end end)
			end
		elseif q.et == "rzut" then
			if q.etT > .85 then
				-- lina napięta: ustala okrąg i kładzie po nim krąg za kręgiem
				local ax, ay = w.x - q.lx, w.y - q.ly local r = max(.1, sqrt(ax * ax + ay * ay)) q.r0, q.a0, q.rr = r, math.atan2(ay, ax), 5.6 q.str = los(0, 1) < .5 and 1 or -1
				q.et, q.etT, q.ilr, q.ob = "lata", 0, 0, (fa == 3 and 1.6 or 1.2) * 2 * pi G.dzwiek("g_p5lancuch", 1.1, .7)
			end
		elseif q.et == "lata" then
			local V, op = 4.6, .62 -- radiany na sekundę; o ile wcześniej widać krąg
			local kr0 = .38
			while q.ilr * kr0 < q.ob and q.etT * V > q.ilr * kr0 do local a = q.a0 + q.str * q.ilr * kr0 q.ilr += 1 local x, y = q.lx + cos(a) * q.rr, q.ly + sin(a) * q.rr Be.strefa(x, y, 1.65, op, sila(w, 20, 25), w, function(X, Y) sypnij(X, Y, .7, 4, ISK, 6) end) end
			local e = q.etT - op local a = q.a0 + q.str * min(q.ob, max(0, e) * V) local r = q.r0 + (q.rr - q.r0) * min(1, q.etT / op)
			w.x, w.y, w.z = q.lx + cos(a) * r, q.ly + sin(a) * r, min(.8, q.etT * 2) w.rot = G.kat(q.lx - w.x, q.ly - w.y)
			if e > 0 and floor(e / .3) ~= floor((e - dt) / .3) then G.dzwiek("g_p3smig", .8, .7) end
			if e * V > q.ob + .1 then q.et, q.etT, w.z = "pada", 0, 0 G.wstrzas(5) G.dzwiek("wielkie", .8, 1) sypnij(w.x, w.y, 2, 18, ZEL, 7) kasuj(w) end
		elseif q.etT > 1.1 then wolny(w, .3) end
	end
	-- THE COLLAR: obroża kładzie się dookoła kotka i zaciska o trzy dziurki, od zewnątrz do środka
	function S.i2obroza(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_dzwon", .8, 1.7) end
		obrot(w, G.cel(w, dx, dy), 240 * dt)
		local n, tem = fa, 1.05
		if q.ile < n and w.t > .5 + q.ile * tem then
			q.ile += 1 local X, Y = w.x + dx, w.y + dy local T = { .78, 1.2, 1.62 }
			rzuc({ typ = "i2obr", x = X, y = Y, z = 0, t = 0, dl = T[3] + .1, stoi = true, kto = w, lz = w, fr = function(p) return p.t < T[1] and 0 or p.t < T[2] and 1 or 2 end }) G.dzwiek("g_p5klam", .8, .9)
			for i = 1, 3 do
				local ro, od = ({ 5.4, 3.7, 2 })[i], ({ 3.7, 2, 0 })[i]
				local function trz(a, b) G.dzwiek("g_p5klam", .9, .8 + i * .2) G.wstrzas(1 + i) for k = 0, 5 do local g = k * pi / 3 sypnij(a + cos(g) * ro * .8, b + sin(g) * ro * .8, .5, 3, ISK, 5) end end
				if i < 3 then Be.stozek(X, Y, 0, 180, ro, T[i], sila(w, 19, 24), w, trz, { od = od }) else Be.strefa(X, Y, ro, T[i], sila(w, 24, 29), w, trz) end
			end
		end
		if w.t > .5 + (n - 1) * tem + 1.7 then wolny(w, .5) end
	end
	-- zaplątał się: chwila na bicie
	function S.i2splat(w, dt) w.kx, w.ky, w.z = 0, 0, 0 if not w.bum then w.bum = true G.dzwiek("g_borsuk", 1, .8) G.dzwiek("g_p5lancuch", 1.2, .7) G.wstrzas(5) end if floor(w.t / .6) ~= floor((w.t - dt) / .6) then G.dzwiek("rzmetal", .4, 1.3) end if w.t > 4.4 then wolny(w, .4) end end
	function S.i2gniew(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, w.z, q.wc = true, true, 0, 1, 0, 0, nil kasuj(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 3 and w.t > .2 + q.ile * .42 then q.ile += 1 G.dzwiek("g_dzwon", 1, 1.2 - q.ile * .2) G.dzwiek("g_p5lancuch", 1, .8) G.wstrzas(3 + q.ile * 2) G.krag(w.x, w.y, 4 + q.ile * 3.4, .5, cBL) sypnij(w.x, w.y, 3 + q.ile, 26, ZEL, 9) end
		if w.t > 1.65 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i2sala", "i2obroza" }, { "i2kula", "i2sala", "i2obroza" }, { "i2obroza", "i2sala", "i2kula" } }
	function RU.i2lanc(w, dt, dx, dy, d, gon)
		w.t += dt
		puszczaj(poc, dt)
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i2gniew" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i2gniew") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4.4 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i2trzask") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
	function RU.i2klod(w, dt) w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi" if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 end end
end

-- ---------- napisy, każdy u siebie ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i2lanc" then return w end end return nil end
local st_ = nil
function B.krok(dt)
	local w = szukaj() local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if st ~= st_ then st_ = st
		if st == "i2sala" then pcall(function() require(script.Parent.Kampania).baner("CHAIN REACTION!", "break two padlocks", O.c(ZR)) end)
		elseif st == "i2splat" then pcall(function() require(script.Parent.Kampania).napis("ALL TIED UP!", O.c(ZR)) end) end
	end
end
function B.czysc() table.clear(cze) st_ = nil end

-- ---------- scenki ----------
-- Zjeżdża z góry na łańcuchu, macha, ląduje z hukiem, pręży się. Dzwoneczek przy obroży psuje efekt.
B.SCENKI.i2lanc = { dl = 4.8, im = 3, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol = 1, nil w.x, w.y, w.rot = w.dx, w.dy, 45
	if t < 1.8 then
		w.stan, w.t = "i2zjazd", t w.z = (1 - min(1, t / 1.7)) * 9 if N.raz("l" .. floor(t / .25)) then G.dzwiek("g_p5lancuch", .7, .8 + t * .2) end
	elseif t < 3 then w.z, w.stan, w.t = 0, "stoi", t if N.raz("lad") then G.dzwiek("wielkie", 1.2, .7) G.wstrzas(8) N.pyl(w.x, w.y, 3, 34, ZEL, 8, 3) end if t > 2.3 and N.raz("dz") then G.dzwiek("g_dzwon", .9, 2) end if t > 2.6 and N.raz("dz2") then G.dzwiek("g_dzwon", .7, 2.2) end
	elseif t < 4.2 then w.z = 0 N.ryk(w, "ryk", .8) if N.raz("gn") then G.dzwiek("g_lew", 1.1, .7) G.dzwiek("g_p5lancuch", 1.2, .7) G.wstrzas(6) N.pyl(w.x, w.y, 4, 30, ISK, 9, 3) end
	else w.stan, w.t = "stoi", t end
end }
-- Obroże pękają jedna po drugiej, łańcuchy opadają, a spod nich wybiega mały piesek i merda ogonem aż za kadr.
B.SMIERC = { i2lanc = { dl = 5.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.pod = 0, nil
	if t < 2 then
		w.x, w.y, w.stan, w.t, w.rot = w.sx, w.sy, "i2pusc", t, 45
		for i = 1, 3 do if t > .1 + i * .5 and N.raz("ob" .. i) then G.dzwiek("g_p5klam", 1, 1 + i * .2) G.dzwiek("g_dzwon", .8, 1 + i * .3) G.wstrzas(2) N.pyl(w.x, w.y, 2, 18, ZEL, 8, 4) end end
	else
		local e = t - 2 w.stan, w.t = "i2piesek", t
		if N.raz("b") then G.dzwiek("g_pop", 1, .8) G.dzwiek("g_p5lancuch", 1.2, .6) G.wstrzas(5) N.pyl(w.sx, w.sy, 3, 60, ZEL, 8, 5) end
		if e < .9 then w.x, w.y, w.rot = w.sx, w.sy, 45 w.z = abs(sin(e * 9)) * .5 if N.raz("h" .. floor(e / .4)) then G.dzwiek("g_wilk", .7, 1.9) end
		else local s = (e - .9) * 6 w.rot, w.z = 135, 0 w.x, w.y = w.sx + s * .7071, w.sy + s * .7071 w.gl = min(1, max(0, e - 2.2) / .9) if N.raz("k" .. floor(e / .5)) then G.dzwiek("g_wilk", .5, 2) end end
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i2trzask" then if q and q.ile == 0 then return "idzie", floor(czas * 12) % 8 end local e = q and q.cT and t - q.cT or t return "trzask", e < .54 and 0 or e < .8 and 1 or 2
	elseif st == "i2sala" then if t < .9 then return "rzuca", floor(czas * 8) % 2 end if q and q.szT then return "ciagnie", t - q.szT < .5 and 0 or 1 end return t < 2.6 and "rzuca" or "ciagnie", t < 2.6 and floor(czas * 3) % 2 or 0
	elseif st == "i2wspin" then return t < .5 and "zjazd" or "wspin", t < .5 and 0 or t < .95 and 0 or floor(czas * 14) % 4
	elseif st == "i2kula" then local et = q and q.et or "kreci" return et == "pada" and "splat" or "kula", et == "pada" and floor(czas * 6) % 4 or et == "kreci" and 0 or et == "rzut" and 1 or 2
	elseif st == "i2obroza" then return "obroza", t < .5 and floor(czas * 8) % 2 or 2 + floor(czas * 6) % 2
	elseif st == "i2splat" or st == "oglusz" then return "splat", floor(czas * 6) % 4
	elseif st == "i2gniew" or st == "ryczy" then return "gniew", (t < .3 or floor(t * 5) % 2 == 0) and 0 or 1
	elseif st == "i2zjazd" then return "zjazd", floor(czas * 4) % 2 elseif st == "i2pusc" then return "pusc", t < .6 and 0 or t < 1.1 and 1 or t < 1.6 and 2 or 3 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { rzuca = true, ciagnie = true, obroza = true, splat = true, gniew = true, zjazd = true, pusc = true, kula = true }
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i2klod" then local z = w.hp < w.mhp * .5 local f = w.hp < w.mhp and floor(czas * 9) % 3 or floor(czas * 2 + w.dx) % 2 return duszek(`i2klod{f}{z and 1 or 0}`, M.klod, f, z) end
	if w.stan == "i2piesek" then local f = floor(czas * 11) % 4 return duszek(`i2piesek{r}{f}`, M.piesek, r * 22.5, f) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i2la{an}{r}/{f}`, M.mistrz, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, trzask = 3, wspin = 4 } do for f = 0, n - 1 do d(`i2la{an}{r}/{f}`, M.mistrz, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { rzuca = 2, ciagnie = 2, obroza = 4, splat = 4, gniew = 2, kula = 3 } do for f = 0, n - 1 do d(`i2la{an}{r}/{f}`, M.mistrz, r * 22.5, an, f) end end end
	end
	for f = 0, 1 do d(`i2lazjazd2/{f}`, M.mistrz, 45, "zjazd", f) end for f = 0, 3 do d(`i2lapusc2/{f}`, M.mistrz, 45, "pusc", f) for _, r in { 2, 6 } do d(`i2piesek{r}{f}`, M.piesek, r * 22.5, f) end end for f = 0, 2 do for z = 0, 1 do d(`i2klod{f}{z}`, M.klod, f, z == 1) end end
end
function B.podloga() end
-- łańcuch między kulą a latającym bossem
function B.duszki(dodaj, duszek, czas)
	local w = szukaj() if not w or w.hp <= 0 or w.stan ~= "i2kula" then return end
	for _, p in Be_.poc do if p.typ == "i2kulas" and p.kto == w then for i = 1, 9 do local e = i / 10 dodaj(duszek("i2ogn" .. i % 2, M.ogniwo, i % 2), { x = p.x + (w.x - p.x) * e, y = p.y + (w.y - p.y) * e }, .9 + e * 1.6 - 4 * e * (1 - e) * .3) end return end end
end
return B
