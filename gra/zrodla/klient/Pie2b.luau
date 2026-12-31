--!native
--!optimize 2
-- Boss krainy: THE MOLTEN MAW. Kolos z wielkiego pieca: zamiast brzucha ma paszczę pełną lawy, na głowie blaszane uszy i kominy, a na czole termometr.
-- Zwykły atak: z formy odlewniczej spada żeliwna pięść i zostaje w podłodze jak słup. Jego pomysł: rozgrzany bije mocniej i mało co czuje, ale wystarczy przeprowadzić go pod prysznicem, żeby cały popękał. Nie kąpał się dziewięćset lat.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {}, BOSS = "i2paszcza", WEJ = "nine hundred years without a bath" }
B.RADA = "When he glows, your hits bounce off. Walk him under a shower. Hot iron and cold water do the rest."
local M = { SK = 3 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local BL, BLC, BLJ, BLK, ZE, ZEC, ZEJ = PAL.i2bl, PAL.i2blc, PAL.i2blj, PAL.i2blk, PAL.i2zel, PAL.i2zelc, PAL.i2zelj
local LA, LAJ, LAC, ZR, ZRJ = PAL.i2law, PAL.i2lawj, PAL.i2lawc, PAL.i2zar, PAL.i2zarj
local PT, PTJ, MO, MOC = PAL.i2pat, PAL.i2patj, PAL.i2mos, PAL.i2mosc
local RO, PR, PRC, WE, WEJ, WO, WOJ = PAL.i2roz, PAL.i2par, PAL.i2parc, PAL.i2weg, PAL.i2wegj, PAL.i2wod, PAL.i2wodj
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
local function klab(o, x, y, z, r, k) kr(o, x, y, z, r, r * .7, k or PR) o:m(x, y, z - r * .16, r * .66, r * .66, r, k or PR) end

-- ---------- pozy ----------
-- pr, le = łapy { pochylenie (minus = do przodu), w bok, zgięcie }; otw = rozwarcie paszczy 0-1; gor: 0 zimny, 1 rozgrzany, 2 popękany; dym = klatka dymu
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .4, otw = .12 + s * .1, pr = { -8, 20 + s * 2, -22 }, le = { -8, 20 + s * 2, -22 }, dym = f } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { s = s, z = abs(cos(a)) * .8, bok = s * 7, chyl = 5, otw = .15, pr = { s * 26, 22, -20 }, le = { -s * 26, 22, -20 }, dym = floor(f / 2) } end,
	-- zamawia odlew: jedna łapa w górę, potem w dół
	odlew = function(f) return f == 0 and { chyl = -8, pr = { -168, 16, 0 }, le = { -30, 40, -60 }, otw = .5, oko = "zly", dym = 1 } or { chyl = 16, pr = { -70, 6, 0 }, le = { 10, 40, -30 }, otw = .2, oko = "zly", dym = 3, z = -.5 } end,
	-- klaszcze nad głową, pięści w podłodze ruszają się razem z nim
	lapy = function(f) return f == 0 and { chyl = -10, pr = { -150, 60, -10 }, le = { -150, 60, -10 }, otw = .6, oko = "zly" } or { chyl = 14, z = -.6, pr = { -96, -14, -8 }, le = { -96, -14, -8 }, otw = .15, oko = "zly" } end,
	-- wali obiema w ruszt
	ruszt = function(f) return f == 0 and { chyl = -12, z = .6, pr = { -174, 10, -10 }, le = { -174, 10, -10 }, otw = .7, oko = "zly" } or { chyl = 26, z = -1, pr = { -54, 6, 0 }, le = { -54, 6, 0 }, otw = .1, oko = "zly" } end,
	-- rozgrzany: człapie z łapami przed siebie jak we śnie
	marsz = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { gor = 1, s = s * 1.2, z = abs(cos(a)) * 1.2, bok = s * 9, chyl = 10, otw = .5 + abs(s) * .3, pr = { -84 + s * 12, 8, -10 }, le = { -84 - s * 12, 8, -10 }, oko = "zly", dym = floor(f / 2), kap = f } end,
	kipi = function(f) return { gor = 1, chyl = -8, z = f * .8, bok = f * 6 - 3, otw = 1, pr = { -60, 70 + f * 10, -60 }, le = { -60, 70 + f * 10, -60 }, oko = "zly", dym = f * 2, kap = f, duzo = true } end,
	-- pora karmienia: paszcza na oścież, łapy wołają do siebie
	karmi = function(f) return { chyl = 6, otw = f == 0 and 1 or .85, pr = { -76, 40, f == 0 and -50 or -100 }, le = { -76, 40, f == 0 and -100 or -50 }, oko = "wielkie", dym = f } end,
	-- wgryza się w podłogę: 0 zamach, 1 chaps, 2 żuje
	kes = function(f) return ({ { chyl = -20, z = .6, otw = 1, pr = { -40, 60, -50 }, le = { -40, 60, -50 }, oko = "zly" }, { chyl = 52, z = -1, otw = .3, pr = { 40, 50, -20 }, le = { 40, 50, -20 }, oko = "zly" }, { chyl = 0, otw = .35, zuj = true, pr = { -30, 10, -90 }, le = { -30, 10, -90 }, oko = "blogo" } })[f + 1] end,
	-- odkręca własny zawór i kręci się jak zraszacz
	spust = function(f) return { chyl = -4, bok = f * 8 - 4, otw = .9, pr = { -90, 80, 0 }, le = { -90, 80, 0 }, oko = "wielkie", dym = f * 2, kap = f } end,
	glod = function(f) return { chyl = 12, bok = ({ -5, 0, 5, 0 })[f + 1], z = -.8, otw = .3, pr = { -40, -8, -84 }, le = { -40, -8, -84 }, oko = "smutne" } end,
	-- popękany pod prysznicem
	pek = function(f) return { gor = 2, chyl = 8, bok = ({ -6, 0, 6, 0 })[f + 1], z = -1.2, otw = .55, pr = { -20, 8 + f % 2 * 6, -20 }, le = { -20, 8 + (f + 1) % 2 * 6, -20 }, oko = "x", gwi = f, dym = 9 } end,
	gniew = function(f) return { gor = f, chyl = f == 0 and -10 or 6, z = f == 0 and .6 or -.6, otw = 1, pr = { -140, 62 - f * 14, -30 }, le = { -140, 62 - f * 14, -30 }, oko = "zly", dym = f * 2, duzo = true } end,
	stygnie = function(f) return { gor = f == 0 and 1 or 0, otw = f == 0 and .05 or 1, pr = { -4, f == 0 and 6 or 40, 0 }, le = { -4, f == 0 and 6 or 40, 0 }, oko = f == 0 and "blogo" or "wielkie", dym = f } end,
	-- fontanna: siedzi zadowolony, z paszczy leci woda, a w niej kaczka
	font = function(f) return { gor = 2, nogi = true, z = -3.6, otw = .8, chyl = -4, pr = { -40, 10, -70 }, le = { -40, 10, -70 }, oko = "blogo", woda = f + 1, dym = 9 } end,
}
function M.paszcza(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f)
	local s, otw, gor = p.s or 0, p.otw or .1, p.gor or 0
	local K1, K2, K3, K4, PEK = ZEC, ZE, ZEJ, BL, LA
	if gor == 1 then K1, K2, K3, K4, PEK = LAC, LA, LA, LAJ, ZR elseif gor == 2 then K1, K2, K3, K4, PEK = BLC, BL, BLJ, BLK, INK end
	if p.woda then kr(o, 0, -6, 0, 22, .8, BLC) kr(o, 0, -6, .5, 20, .6, WO) kr(o, p.woda - 1.5, -8, .9, 9, .4, WOJ) end
	local b0 = o:at(0, 0, (p.z or 0) * .1, p.tul or 0)
	for q = -1, 1, 2 do
		if p.nogi then b0:m(q * 5, -5, 3.6, 5, 7, 4, K2) b0:m(q * 5, -9, 3.6, 6, 2.4, 5.6, K4) b0:m(q * 5, -10.3, 4.6, 4, .4, 3.6, K1)
		else local k = -s * q * 3 local u = max(0, s * q) * 2 b0:m(q * 4.4, k - .6, u - (p.z or 0), 6.4, 7.6, 2, K4) b0:m(q * 4.4, k - .6, u + 1.8 - (p.z or 0), 6.8, 8, .8, MOC) b0:m(q * 4.4, k * .5, 2.4 + u, 4.8, 5, 3.2, K2) b0:m(q * 4.4, k * .5, 3 + u, 5.2, 5.4, .8, PEK) end
	end
	local b = b0:at(0, 0, .5, 0, 1, p.chyl or 0, p.bok or 0)
	-- ---------- kadłub: baryła z paszczą ----------
	b:m(0, .6, 0, 13, 9.6, 2.4, K1) b:m(0, .8, 2, 17, 11, 9.4, K2) b:m(0, .8, 3, 18.4, 9, 7.2, K2) b:m(0, 1.2, 3.4, 15, 13, 6.4, K2) b:m(0, .8, 11, 16, 10.4, 1.6, K3) b:m(0, .8, 12.4, 12.4, 8.6, 1.4, K3)
	for _, z in { 2.2, 10.4 } do b:m(0, .8, z, 17.6, 11.6, .9, MOC) for i = -3, 3 do b:m(i * 2.6, -5.2, z, 1, .5, .9, MO) end end
	-- paszcza: czarna jama, w środku lawa (albo woda), górne zęby w wardze, dolne w szczęce, która opada
	local h = 1.8 + otw * 6 local d = 9.4 - h
	b:m(0, -4.9, d, 13.6, 1.4, h, INK)
	if p.woda then b:m(0, -5.3, d, 12.6, 1, h * .5, WO) b:m(0, -8, d - 4, 6, 5, 4.6 + h * .3, WO) b:m((p.woda - 1.5) * 1.4, -10.6, d - 5, 3.6, 1, 5 + h * .3, WOJ)
		local k = b:at(.36, -.66, (d + h * .5) * .1 + (p.woda - 1) * .06, 60) k:m(0, 0, 0, 3.4, 4, 2, ZR) k:m(0, -1.4, 1.6, 2.4, 2.4, 2.2, ZR) k:m(0, -3, 2, 1.4, 1.2, .8, LAJ) for q = -1, 1, 2 do k:m(q * .8, -2.7, 3, .6, .3, .7, INK) end -- kaczka
	elseif gor == 2 then b:m(0, -5.2, d, 11, .9, h * .3, WEJ)
	else b:m(0, -5.2, d, 12.8, 1, h * .62, LA) b:m(0, -5.5, d, 11, .9, h * .42, LAJ) b:m((p.dym or 0) % 2 - .5, -5.8, d, 8, .8, h * .26, ZR) if otw > .7 then b:m(0, -6, d + .4, 4.4, .7, h * .2, ZRJ) klab(b, -3.4, -5.6, d + h * .5, 1.6, LAJ) klab(b, 3.8, -5.6, d + h * .4, 1.3, ZR) end end
	b:m(0, -5.4, 9.2, 15, 2.6, 1.8, K4) for i = -2, 2 do b:m(i * 2.8, -5.9, 8, 1.8, 1.4, 1.4, BLK) b:m(i * 2.8, -5.9, 7.2 + (i % 2) * .4, 1, 1.2, 1, BLK) end
	local zu = p.zuj and .8 or 0 b:m(zu, -6, d - 2.2, 14.6, 4, 2.4, K4) b:m(zu, -6.2, d - 2.6, 11, 3.4, .8, K3) for i = -1, 2 do b:m(zu + (i - .5) * 3.2, -6.8, d, 2, 1.4, 1.4, BLK) b:m(zu + (i - .5) * 3.2, -6.8, d + 1.2, 1, 1.2, 1, BLK) end
	for q = -1, 1, 2 do b:m(q * 7.4, -4.8, d - 1.6, 1.6, 2.6, h + 3, K3) b:m(q * 7.4, -6.2, d - .8, 1.4, .8, 1.4, MO) end -- zawiasy szczęki
	-- szczeliny, z których widać żar
	for _, q in { { -8.6, 1, 4, .8, 2.6, 4 }, { 9, 2.4, 5, .8, 1.4, 5 }, { -8.9, 3.6, 7, .8, 3, 1 }, { 4, 7.4, 3.6, 1.2, .6, 5 }, { -3.6, 7.4, 5.4, 4.6, .6, 1 }, { 0, 7.4, 2.8, .9, .6, 3 } } do b:m(q[1], q[2], q[3], q[4], q[5], q[6], PEK) end
	if gor == 2 then for _, q in { { -5, -5.3, 10.8, .7, .6, 2 }, { -4, -5.3, 11.8, 2, .6, .6 }, { 5.6, -5.3, 10.8, .6, .6, 1.6 }, { -6.6, -7.4, d - 2, .6, .7, 2 }, { 3, -8.1, d - 1.6, 2.6, .4, .6 } } do b:m(q[1], q[2], q[3], q[4], q[5], q[6], INK) end end
	if p.kap then for i = -1, 1 do local e = (p.kap + i * 2) % 4 b:m(i * 4, -8, d - 3 - e * .9, 1.2, 1.2, 1.4, i == 0 and ZR or LAJ) end end
	-- ---------- łapy: rury, a na nich żeliwne pięści ----------
	local function reka(q, r)
		local a = b:at(q * 1, .06, 1.04, 0, 1, r[1], -q * r[2]) a:m(0, 0, -1.6, 5.6, 5.6, 3.8, K3) a:m(0, 0, -1, 6, 6, .8, MOC) a:m(0, 0, -5.6, 3.6, 3.6, 4.4, K1) a:m(0, 0, -4.4, 4, 4, .8, PEK)
		local e = a:at(0, 0, -.54, 0, 1, r[3]) e:m(0, 0, -4.6, 5, 5, 5, K2) e:m(0, 0, -4.8, 5.6, 5.6, 1, MOC) e:m(0, -.2, -9.6, 6.8, 6.6, 5, K4) e:m(0, -.4, -10, 5.6, 5.4, .8, K3) for i = -1, 1 do e:m(i * 2.2, -3.4, -9.2, 1.8, 1, 3.8, K3) end e:m(-q * 3.6, -1.2, -7.6, 1.6, 2.8, 2.4, K4)
	end
	reka(-1, p.pr) reka(1, p.le)
	-- ---------- łeb: kopuła, blaszane uszy, kominy, termometr ----------
	local h_ = b:at(0, -.04, 1.34, 0, 1, -(p.chyl or 0) * .4)
	h_:m(0, .4, 0, 10.4, 8, 2.6, K2) h_:m(0, .4, 2.4, 9, 7, 2.4, K2) h_:m(0, .4, 4.6, 6.4, 5, 1, K3) h_:m(0, -3.8, 0, 9.6, 1, 1, MOC)
	for q = -1, 1, 2 do
		local u = h_:at(q * .38, .04, .42, 0, 1, 0, q * 14) u:m(0, 0, 0, 3.6, 1.8, 2, K4) u:m(0, 0, 1.8, 2.4, 1.6, 1.6, K4) u:m(0, 0, 3.2, 1.2, 1.4, 1.2, K4) u:m(0, -1, .4, 1.8, .4, 1.8, PEK)
		local ok = p.oko or "zwykle" local x, y = q * 2.7, -4
		if ok == "x" then for c = -1, 1, 2 do h_:at(x * .1, y * .1, .26, 0, 1, 0, c * 45):m(0, 0, -1.4, .8, .5, 2.8, INK) end
		elseif ok == "blogo" then h_:m(x, y, 2.2, 2.6, .5, .8, INK) for c = -1, 1, 2 do h_:m(x + c * 1.2, y, 1.6, .8, .5, .8, INK) end
		else
			tarcza(h_, x, y + .2, 2.4, 3.6, .8, MO) tarcza(h_, x, y - .2, 2.4, 2.6, .7, gor == 1 and ZRJ or ZR) h_:m(x - q * .3, y - .6, ok == "wielkie" and 1.8 or 1.5, ok == "wielkie" and .9 or 1.1, .4, ok == "wielkie" and 1 or 1.6, INK)
			if ok ~= "wielkie" then h_:at(q * .28, -.46, .4, 0, 1, 0, q * (ok == "zly" and -24 or ok == "smutne" and 22 or -8)):m(0, 0, -.2, 4.4, 1.2, 1.4, K4) end
		end
		-- kominy na barkach
		local c = b:at(q * .56, .46, 1.16, 0, 1, 8, q * 10) kr(c, 0, 0, 0, 4, 5.4, K1) kr(c, 0, 0, 1, 4.6, .9, MO) kr(c, 0, 0, 5, 5, 1.2, K3) kr(c, 0, 0, 5.8, 3, .6, INK)
		if p.dym ~= 9 then local e = ((p.dym or 0) + (q > 0 and 2 or 0)) % 4 klab(c, e * .4, 0, 6.6 + e * .8, 2.2 + e * .5, gor == 1 and LAJ or PRC) if p.duzo or gor == 1 then klab(c, -e * .5, .4, 9 + e * .6, 3, gor == 1 and ZR or PR) end end
	end
	tarcza(h_, 0, -4, 4.2, 2.4, .6, PAP) h_:at(0, -.45, .42, 0, 1, 0, gor == 1 and 60 or gor == 2 and -90 or -40):m(0, 0, 0, .5, .3, 1.2, LA) -- termometr
	if p.gwi then for i = 0, 2 do local a = p.gwi * pi / 2 + i * 2.1 h_:m(cos(a) * 8, sin(a) * 8, 6, 1.4, 1.4, 1.4, i == 0 and WOJ or PAP) end for i = 0, 3 do local a = i * pi / 2 + p.gwi * .7 klab(b, cos(a) * 9, sin(a) * 7, 10 + (i + p.gwi) % 3, 2.8, PR) end end
	return R.duszek(o, { prog = .7 })
end
-- forma, z której wychodzi: dwie połówki na śruby, 0-1 trzęsie się
function M.kokila(f)
	local o = R.model(45, 2.7) local b = o:at((f * 2 - 1) * .02, 0, 0, 0, 1, 0, f * 2 - 1)
	b:m(0, 0, 0, 24, 14, 2, ZEC) b:m(0, 0, 1.6, 22, 13, 22, ZEJ) b:m(0, 0, 22.6, 23, 14, 2, ZE) b:m(0, -6.8, 1.6, 1.2, .8, 21, LAJ) for q = -1, 1, 2 do b:m(q * 7, -6.8, 2, 1.6, .9, 20, ZE) for i = 0, 2 do b:m(q * 2.4, -7, 4 + i * 7, 3.4, 1, 2, MO) kr(b, q * 11.4, 0, 5 + i * 6, 3, 1.6, MO) end end
	b:m(-6, -7.2, 12, 5.4, .5, 4.4, PAP) b:m(-6, -7.5, 13.6, 3.8, .3, .7, LA) b:m(-6, -7.5, 12.6, 3, .3, .6, INK) kr(b, 0, 0, 24, 6, 1.6, LA) kr(b, 0, 0, 25, 4, .8, ZR) for i = 0, 2 do klab(b, (i - 1) * 7, 0, 25 + (i + f) % 2, 2.6, PR) end
	return R.duszek(o, { prog = .7 })
end
-- grudka węgla z drugiej zmiany: kask, lampka i mała szufla. f: 0-7 idzie
function M.wegl(rot, f)
	local o = R.model(rot, 1.7) local a = f / 8 * 2 * pi local s = sin(a)
	for q = -1, 1, 2 do o:m(q * 1.6, -s * q * 1.8, max(0, s * q) * 1.2, 1.8, 2.4, 2, LAC) end
	local b = o:at(0, 0, .18 + abs(cos(a)) * .1, 0, 1, 4, s * 8) b:m(0, 0, 0, 6, 5, 4.6, WE) b:m(.4, .2, .6, 6.8, 4, 3, WEJ) b:m(-.6, -.2, 1, 5, 5.8, 3, WE) b:m(2.4, -2.8, .8, 1.4, .5, 1, LAJ) b:m(-2.6, -2.6, 3.4, 1, .5, .8, LAJ)
	for q = -1, 1, 2 do b:m(q * 1.3, -3, 2.2, 1.8, .5, 1.8, PAP) b:m(q * 1.1, -3.3, 2.4, .8, .3, 1, INK) end b:m(0, -3.1, 1, 1.8, .4, .6, LA)
	kr(b, 0, 0, 4.4, 6.6, .9, MOC) kr(b, 0, 0, 5, 5, 1.8, MO) b:m(0, -2.6, 5.2, 1.8, 1, 1.6, ZRJ)
	local c = b:at(.36, -.16, .2, 0, 1, -30 + s * 14, 10) c:m(0, 0, -1, .8, .8, 7, PAL.i2sko) c:m(0, 0, 5.4, 3, 1.2, 3, BLJ) c:m(0, -.6, 6.4, 2, 1.4, 1.6, WE)
	return R.duszek(o, { prog = .5 })
end
-- prysznic: rura z sitkiem i łańcuszkiem, obok mydło na sznurku. f 0-1 kapie
function M.prysznic(f)
	local o = R.model(45, 2.1) kr(o, 7, 3, 0, 4.6, 1, MOC) kr(o, 7, 3, .8, 2, 25, PT) for i = 0, 3 do kr(o, 7, 3, 3 + i * 6.4, 2.8, 1, MO) end o:m(3.6, 1.5, 24.6, 8, 2, 2, PT) o:m(3.4, 1.4, 24.8, 1.2, 2.6, 2.6, MO) o:m(0, 0, 23.4, 2.2, 2.2, 2.6, PT) kr(o, 0, 0, 21.6, 6.4, 1.8, PTJ) kr(o, 0, 0, 21.2, 5.4, .6, BLK)
	o:m(3.4, 0, 15.4, .5, .5, 9, BLJ) kr(o, 3.4, 0, 14, 1.6, 1.4, LA) tarcza(o, 7, 1.6, 12, 4, .8, WO) o:m(7, 1, 11.6, 3, .4, .8, WOJ) o:m(9.4, 1.4, 6.6, .4, .4, 4, PAP) o:m(9.4, 1.4, 4.6, 2.2, 1.4, 2.4, RO)
	for i = 0, 1 do o:m(i * 2 - 1, i - .4, 17 - ((f + i) % 2) * 6, .7, .7, 1.4, WOJ) end
	return R.duszek(o, { prog = .5 })
end

-- niebieska kratka odpływu; narysowana kawałek za swoim miejscem, żeby zawsze leżała pod nogami
function M.kratka() local o = R.model(45, 2.1) local c = o:at(0, -1.078, 0) kr(c, 0, 0, 0, 21, .5, WO) kr(c, 0, 0, .3, 17, .4, WOJ) for i = -3, 3 do c:m(i * 2.4, 0, .6, .9, 15 - abs(i) * 2.2, .4, WO) end return R.duszek(o, { prog = .4, cien = false }) end

-- ---------- obrazki pocisków ----------
-- skrzynka odlewnicza w powietrzu: 0 zamknięta, 1 otwarta
function B.POC.i2forma(f) local o = R.model(45, 2) for q = -1, 1, 2 do local c = o:at(q * (f == 0 and .24 or .6), 0, 0, 0, 1, 0, f == 0 and 0 or q * -20) c:m(0, 0, 0, 4.6, 9, 8, ZEJ) c:m(0, 0, 7.4, 5, 9.6, 1.2, ZE) c:m(q * -2.2, 0, .4, .8, 7, 6.6, LA) c:m(0, -4.7, 2.6, 2.4, .6, 2.4, MO) end if f == 0 then o:m(0, -4.8, 0, .8, .6, 8, ZR) end return R.duszek(o, { prog = .5, hatch = false }) end
local function piesc(c, K, J, C) c:m(0, 0, 0, 7.4, 7.2, 5.4, K) c:m(0, 0, .8, 8.4, 6.4, 3.6, K) for i = -1, 1 do c:m(i * 2.4, -3.8, .4, 2, 1, 4.4, J) end c:m(-4.2, -1, 2, 1.8, 3, 2.6, J) c:m(0, 0, 5.2, 5.4, 5.4, 1, MO) c:m(0, 0, 6, 4.6, 4.6, 7, C) c:m(0, 0, 8, 5.2, 5.2, .9, MOC) end
function B.POC.i2pada() local o = R.model(45, 2.1) piesc(o, LAJ, ZR, LA) return R.duszek(o, { prog = .5, hatch = false }) end
-- pięść wbita w podłogę: 0 świeża i czerwona, 1 wystygła, 2 zaraz runie
function B.POC.i2slup(f) local o = R.model(45, 2.1) kr(o, 0, 0, 0, 12, .8, WEJ) local c = o:at(f == 2 and .06 or 0, 0, -.1, 0, 1, 0, f == 2 and 7 or 0) piesc(c, f == 1 and BL or LAJ, f == 1 and BLJ or ZR, f == 1 and ZEJ or LA) kr(c, 0, 0, 13, 3.6, .7, f == 1 and LA or ZR) return R.duszek(o, { prog = .5 }) end
-- przewrócona, w ośmiu kierunkach
for k = 0, 7 do B.POC["i2lezy" .. k] = function() local o = R.model(k * 45, 2.3) local c = o:at(0, -.24, .36, 0, 1, -90) piesc(c, BL, BLJ, ZEJ) return R.duszek(o, { prog = .5 }) end end
function B.POC.i2woda(f) local o = R.model(45, 2.2) for i = 0, 5 do local a = i * pi / 3 + f * .5 o:m(cos(a) * 3.4, sin(a) * 3.4, (i + f) % 3 * 1.6, 1.6, 1.6, 19, i % 2 == 0 and WO or WOJ) end kr(o, 0, 0, 0, 13 + f, .8, WO) for i = 0, 4 do local a = i * 1.26 + f klab(o, cos(a) * 6, sin(a) * 6, 1 + (i + f) % 3 * 2, 3.4, PR) end return R.duszek(o, { prog = .45, hatch = false, cien = false }) end
function B.POC.i2lawka(f) local o = R.model(45, 1.8) local e = f % 2 kr(o, 0, 0, 0, 8.6, .6, LAC) kr(o, 0, 0, .4, 7 - e, .7, LA) kr(o, .6, .4, .9, 4 + e, .6, LAJ) if f > 0 then klab(o, 1 - e * 2, 0, 1.4 + e, 2.4, ZR) end return R.duszek(o, { prog = .45, cien = false }) end

-- ---------- lista ----------
B.T = {
	i2paszcza = { n = "THE MOLTEN MAW", hp = 900000, bije = 4.3, exp = 760, zl = { 2100, 2800 }, r = 2.4, wys = 6.6, pas = 8.8, prog = 60, hoj = 8, od = 40, odr = 0, panc = 35, zyw = 30, boss = true, dud = true, kol = { ZE, BL, LA, ZR, MO } },
	i2wegl = { n = "NIGHT SHIFT", hp = 1500, exp = 10, zl = { 3, 6 }, r = .7, wys = 1.7, pas = 2.6, prog = 99, hoj = 0, od = 40, re = 0, odr = .6, kol = { WE, MO, LAJ } },
}
B.STANY = { "i2odlew", "i2lapy", "i2ruszt", "i2goraco", "i2kipi", "i2karmi", "i2kes", "i2spust", "i2glod", "i2kap", "i2gniewp", "i2kok", "i2stygnie", "i2font", "i2ssie" }
local ISK, PAR = { ZR, LAJ, LA }, { PR, WOJ, PRC }
local SILA = { 1, 1.1, 1.22 }
local G_, K_, Be_ = nil, nil, nil
-- cztery prysznice nad niebieskimi kratkami
local RP = 11
local function prysz(w, i) local a = i * pi / 2 return w.dx + cos(a) * RP, w.dy + sin(a) * RP end
local function klot(r) return floor((r + 720) / 45 + .5) % 8 end

function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	G_, K_, Be_ = G, N.kot, Be
	local cLA = O.c(LAJ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, sl = {} } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .8, .6, .4 })[w.fazaB or 1] end
	local function dojdz(w, X, Y, v, dt) local a, b = X - w.x, Y - w.y local l = sqrt(a * a + b * b) if l < .6 then return true end obrot(w, G.kat(a, b), 600 * dt) w.faza = (w.faza or 0) + dt * 12 G.rusz(w, a / l * min(l, v * dt), b / l * min(l, v * dt)) return false end
	local function slupy(q) for i = #q.sl, 1, -1 do local p = q.sl[i] if p.t >= p.dl then table.remove(q.sl, i) end end return q.sl end
	local S = {}

	-- CAST IRON: nad kotkiem zawisa forma, spada z niej pięść i zostaje w podłodze
	function S.i2odlew(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = true q.ile, q.pt = 0, nil G.dzwiek("g_p3wagon", .7, .7) end
		if d > 7 then obrot(w, G.cel(w, dx, dy), 260 * dt) N.gonKota(w, dx, dy, 3.6, dt) else w.kx, w.ky = 0, 0 end
		local n, tem = fa + 1, ({ .72, .6, .5 })[fa]
		if q.ile < n and w.t > .25 + q.ile * tem then
			q.ile += 1 q.pt = w.t w.rot = G.cel(w, dx, dy) local X, Y = w.x + dx, w.y + dy local cz = .76
			local l = sqrt((X - w.dx) ^ 2 + (Y - w.dy) ^ 2) if l > 16 then X, Y = w.dx + (X - w.dx) * 16 / l, w.dy + (Y - w.dy) * 16 / l end
			table.insert(poc, { typ = "i2forma", x = X, y = Y, z = 5.4, t = 0, dl = cz, stoi = true, kto = w, lz = w, fr = function(p) return p.t < cz - .24 and 0 or 1 end }) G.dzwiek("g_p3zamek", .7, .8)
			table.insert(poc, { typ = "i2pada", x = X, y = Y, z = 5.2, t = -(cz - .18), dl = .18, stoi = true, kto = w, lz = w, fr = function(p) p.z = p.t < 0 and 5.2 or max(0, 5.2 * (1 - (p.t / .17) ^ 2)) return 0 end })
			Be.strefa(X, Y, 2.3, cz, sila(w, 24, 30), w, function(x, y)
				if w.hp <= 0 then return end G.wstrzas(6) G.dzwiek("wielkie", .9, .8) G.dzwiek("g_kamien", .8, .6) sypnij(x, y, 1.8, 20, ISK, 7) sypnij(x, y, 2.4, 8, { WEJ, WE }, 5)
				for _, p in slupy(q) do if (p.x - x) ^ 2 + (p.y - y) ^ 2 < 5 then p.t = p.dl end end if #slupy(q) >= 6 then q.sl[1].t = q.sl[1].dl table.remove(q.sl, 1) end
				local p = { typ = "i2slup", x = x, y = y, z = 0, t = 0, dl = 26, stoi = true, kto = w, lz = w } p.fr = function(e) return p.trz and 2 or e.t < 1.2 and 0 or 1 end table.insert(poc, p) table.insert(q.sl, p)
			end, cLA)
		end
		if w.t > .5 + n * tem + .5 then wolny(w) end
	end
	-- HANDS DOWN: klaszcze, a wszystkie pięści w podłodze przewracają się na kotka
	function S.i2lapy(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum = true G.dzwiek("g_p5klaps", 1, .6) q.kon = 1.6
			for i, p in slupy(q) do
				p.trz = true local r = G.kat(w.x + dx - p.x, w.y + dy - p.y) local a, b = G.kier(r) local cz, X, Y, k = 1 + (i - 1) * .16, p.x, p.y, klot(r) q.kon = max(q.kon, cz + .7)
				Be.pas(X, Y, r, 7.6, 1.15, cz, sila(w, 26, 32), w, function() p.t = p.dl if w.hp <= 0 then return end G.wstrzas(5) G.dzwiek("wielkie", .7, .9) G.dzwiek("g_kamien", .7, .7) for e = 1, 3 do sypnij(X + a * e * 2.3, Y + b * e * 2.3, .9, 7, { BLJ, WEJ, LAJ }, 6) end table.insert(poc, { typ = "i2lezy" .. k, x = X + a * 2.4, y = Y + b * 2.4, z = 0, t = 0, dl = .7, stoi = true, kto = w, lz = w }) end, { kolor = cLA })
			end
			q.sl = {}
		end
		if w.t > q.kon then wolny(w) end
	end
	-- UNDER THE GRATE: ruszt żarzy się na przemian, raz jedne pasy, raz drugie
	function S.i2ruszt(w, dt, dx, dy, d, q, fa)
		if not w.bum then if not dojdz(w, w.dx, w.dy, 12, dt) and w.t < 1.4 then return end w.bum = true q.t0, q.ile, q.pt, q.par = w.t, 0, nil, los(0, 1) < .5 and 0 or 1 end
		w.kx, w.ky = 0, 0 obrot(w, 45, 400 * dt)
		local u, n, tem = w.t - q.t0, fa + 2, ({ 1.3, 1.12, .95 })[fa]
		if q.ile < n and u > .3 + q.ile * tem then
			local par, rot = (q.par + q.ile) % 2, G.kat(-1, 1) q.ile += 1 q.pt = w.t G.dzwiek("g_kamien", .8, .8) G.dzwiek("ogien", .5, .7) G.wstrzas(3)
			for i = 0, 13 do if i % 2 == par then
				local uc = -19.5 + i * 3 local c = sqrt(max(0, 18.2 * 18.2 - uc * uc))
				if c > 3 then
					local X, Y = w.dx + (uc + c) * .7071, w.dy + (uc - c) * .7071
					Be.pas(X, Y, rot, c * 2, 1.36, tem, sila(w, 25, 31), w, function() if i // 2 % 3 == 0 then G.dzwiek("ogien", .7, 1.1) G.wstrzas(3) end for e = 1, floor(c / 1.7) do sypnij(X - .7071 * e * 3.4, Y + .7071 * e * 3.4, .8, 3, ISK, 8) end end, { kolor = cLA, ef = "ogien" })
				end
			end end
		end
		if u > .3 + n * tem + .5 then wolny(w, .5) end
	end
	-- OVERHEATED: rozgrzany człapie za kotkiem i tupie ogniem; ciosy prawie po nim spływają. Pod prysznicem pęka
	function S.i2goraco(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = true q.hp, q.kro, q.lt = w.hp, .9, 0 G.dzwiek("ogien", 1.2, .6) G.dzwiek("g_smok", 1, .6) G.wstrzas(5) sypnij(w.x, w.y, 2.6, 40, ISK, 9) end
		q.lt -= dt if w.hp < q.hp then w.hp = min(q.hp, w.hp + (q.hp - w.hp) * .65) q.hp = w.hp if q.lt <= 0 then q.lt = .5 G.dzwiek("blokd", .4, .7) sypnij(w.x, w.y, 2, 4, ISK, 5) end end
		if w.t < .8 then w.kx, w.ky = 0, 0 return end
		obrot(w, G.cel(w, dx, dy), 200 * dt) if d > 1.4 then N.gonKota(w, dx, dy, 4.7 + fa * .35, dt) end w.stan = "i2goraco"
		for i = 0, 3 do local x, y = prysz(w, i) if (w.x - x) ^ 2 + (w.y - y) ^ 2 < 5.6 then
			w.x, w.y = x, y G.dzwiek("g_p2deszcz", 1.3, .8) G.dzwiek("g_p5wieko", 1.2, .8) G.dzwiek("rozbicie", 1.1, .6) G.wstrzas(10) sypnij(x, y, 3, 60, PAR, 10)
			table.insert(poc, { typ = "i2woda", x = x + .9, y = y - .9, z = 0, t = 0, dl = 1.7, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 10) % 3 end }) stan(w, "i2kap") return
		end end
		q.kro -= dt
		if q.kro <= 0 then
			q.kro = ({ 1.05, .95, .8 })[fa] local a, b = G.kier(w.rot) local X, Y = w.x + a * 2.6, w.y + b * 2.6
			Be.strefa(X, Y, 2.7, .55, sila(w, 27, 34), w, function(x, y) if w.hp <= 0 then return end G.wstrzas(4) G.dzwiek("wielkie", .6, .8) G.dzwiek("ogien", .5, 1.2) sypnij(x, y, 2.2, 16, ISK, 7) table.insert(poc, { typ = "i2lawka", x = x, y = y, z = 0, t = 0, dl = 2.6, stoi = true, kto = w, fr = function(p) return floor(p.t * 6) % 3 end }) Be.kaluza(x, y, 1.5, 2.6, { dmg = sila(w, 6, 9), ef = "ogien", kolor = cLA }) end, cLA)
			for _, p in slupy(q) do if (p.x - X) ^ 2 + (p.y - Y) ^ 2 < 9 then p.t = p.dl sypnij(p.x, p.y, 1, 16, ISK, 7) end end
		end
		if w.t > 11 then stan(w, "i2kipi") end
	end
	-- nikt go nie ostudził: wykipiał
	function S.i2kipi(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum = true G.dzwiek("g_babelki", 1.2, .7) Be.strefa(w.x, w.y, 8, 1.25, sila(w, 36, 44), w, function(x, y) G.dzwiek("wybuch", 1.2, .6) G.wstrzas(10) for i = 0, 11 do local a, b = G.kier(i * 30) sypnij(x + a * 5.6, y + b * 5.6, 1.8, 7, ISK, 9) end Be.fala(x, y, 8, 15, 9, sila(w, 16, 21), w, {}) end, cLA) end
		if w.t > 1.9 then wolny(w, 1) end
	end
	-- popękany: przez chwilę wszystko wchodzi mocniej
	function S.i2kap(w, dt, dx, dy, d, q) w.kx, w.ky, w.z = 0, 0, 0 if not w.bum then w.bum = true q.hp = w.hp end if w.hp < q.hp then w.hp = max(w.mhp * .02, w.hp - (q.hp - w.hp) * .4) q.hp = w.hp end if floor(w.t / .7) ~= floor((w.t - dt) / .7) then G.dzwiek("g_p2deszcz", .4, 1.2) sypnij(w.x, w.y, 2.4, 8, { BLJ, BLK, WOJ }, 5) end if w.t > 5.2 then wolny(w, .5) end end
	-- FEEDING TIME: otwiera paszczę, a druga zmiana niesie mu węgiel. Zjedzony węgiel leczy i rozgrzewa, a bez niego burczy mu w brzuchu
	function S.i2karmi(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			if not dojdz(w, w.dx, w.dy, 12, dt) and w.t < 1.4 then return end w.bum = true q.t0, q.zj, q.gry = w.t, 0, 1.4 local n = fa + 1 local a0 = los(0, 360) G.dzwiek("g_dzwon", 1, .8)
			for i = 1, n do local v = N.przywolaj(w, 1, "i2wegl") if v then local a, b = G.kier(a0 + i * 360 / n) v.x, v.y = w.dx + a * 15, w.dy + b * 15 v.dx, v.dy, v.zly = v.x, v.y, true sypnij(v.x, v.y, 1, 12, { WE, MO, LAJ }, 6) end end
		end
		local u = w.t - q.t0 w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 90 * dt)
		q.gry -= dt
		if q.gry <= 0 then q.gry = 1.7 Be.ciag(w.x, w.y, 13, 4.4, .7, w) G.dzwiek("g_wdech", .8, .6) local r = w.rot Be.stozek(w.x, w.y, r, 56, 6, .85, sila(w, 25, 31), w, function() G.wstrzas(4) G.dzwiek("g_p5klap", 1.1, .5) local a, b = G.kier(r) sypnij(w.x + a * 3.6, w.y + b * 3.6, 1.4, 14, ISK, 6) end, { od = 1, kolor = cLA }) end
		local ile = 0
		for _, v in G.wrogowie do if v.typ == "i2wegl" and v.hp > 0 and v.pan == w then
			if (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 8 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 q.zj += 1 w.hp = min(w.mhp, w.hp + w.mhp * .008) G.dzwiek("g_p5klap", 1, .7) G.dzwiek("g_brzuch", .8, .7) sypnij(w.x, w.y, 1.6, 16, { WE, LAJ, ZR }, 7) else ile += 1 end
		end end
		if u > .6 and ile == 0 or u > 9 then stan(w, q.zj > 0 and "i2goraco" or "i2glod") end
	end
	function S.i2glod(w, dt) w.kx, w.ky = 0, 0 if not w.bum then w.bum = true G.dzwiek("g_brzuch", 1.2, .5) end if floor(w.t / 1.1) ~= floor((w.t - dt) / 1.1) then G.dzwiek("g_brzuch", .9, .5 + w.t * .05) end if w.t > 3.6 then wolny(w, .4) end end
	-- A BITE OF THE FLOOR: dobiega i wygryza kawał podłogi; przez chwilę jest tam lawa
	function S.i2kes(w, dt, dx, dy, d, q, fa)
		if not w.bum then
			obrot(w, G.cel(w, dx, dy), 500 * dt) if d > 5.4 and w.t < 1.1 then N.gonKota(w, dx, dy, 10, dt) w.stan = "i2kes" return end
			w.bum = true q.t0, q.il = w.t, q.il or 0 w.rot = G.cel(w, dx, dy) G.dzwiek("g_smok", .8, .8)
			local X, Y, r = w.x, w.y, w.rot
			Be.stozek(X, Y, r, 50, 9.6, 1.05, sila(w, 32, 40), w, function()
				if w.hp <= 0 then return end G.wstrzas(9) G.dzwiek("rozbicie", 1.1, .5) G.dzwiek("g_p5klap", 1.2, .4)
				for i = -1, 1 do for e = 1, 2 do if e == 2 or i == 0 then
					local a, b = G.kier(r + i * 30) local x, y = X + a * (e * 3.4 + .6), Y + b * (e * 3.4 + .6)
					sypnij(x, y, 1.6, 12, { ZEJ, BL, LAJ }, 9) table.insert(poc, { typ = "i2lawka", x = x, y = y, z = 0, t = 0, dl = 5, stoi = true, kto = w, fr = function(p) return floor(p.t * 6) % 3 end }) Be.kaluza(x, y, 1.7, 5, { dmg = sila(w, 6, 9), ef = "ogien", kolor = cLA })
				end end end
			end, { kolor = cLA })
		end
		w.kx, w.ky = 0, 0 local u = w.t - q.t0 if u > 1.2 and floor(u / .3) ~= floor((u - dt) / .3) then G.dzwiek("g_p5kro", .6, .6) end
		if u > 2.1 then if fa == 3 and q.il == 0 then q.il = 1 w.bum = nil w.t = 0 return end q.il = 0 wolny(w) end
	end
	-- SPILLWAY: odkręca zawór i kręci się, lawa kapie w ramiona wiatraka, a potem w drugą stronę
	function S.i2spust(w, dt, dx, dy, d, q, fa)
		if not w.bum then if not dojdz(w, w.dx, w.dy, 12, dt) and w.t < 1.4 then return end w.bum = true q.t0, q.ile = w.t, 0 G.dzwiek("g_p3zamek", 1, .6) end
		w.kx, w.ky = 0, 0 local u, n = w.t - q.t0, fa w.rot = (w.rot + dt * 260 * (q.ile % 2 == 0 and 1 or -1)) % 360
		if q.ile < n and u > .3 + q.ile * 1.5 then
			q.ile += 1 local ram, kie, a0 = fa == 3 and 5 or 4, q.ile % 2 == 0 and -1 or 1, los(0, 360) G.dzwiek("g_p1gejzer", .8, .7)
			for j = 0, ram - 1 do for k = 1, 8 do local a, b = G.kier(a0 + j * 360 / ram + k * 15 * kie) local ro = 1.6 + k * 1.95 Be.strefa(w.dx + a * ro, w.dy + b * ro, 1.25 + k * .06, .75 + k * .1, sila(w, 22, 28), w, function(x, y) if j == 0 then G.dzwiek("g_plusk", .5, .7) G.wstrzas(1) end sypnij(x, y, 1, 5, ISK, 7) end, cLA) end end
		end
		if u > .3 + n * 1.5 + .7 then wolny(w, .6) end
	end
	local function kasuj(w) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end end for _, p in poc do if p.lz == w then p.t = max(p.t, p.dl) end end for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end end
	function S.i2gniewp(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, q.il, w.z = true, true, 0, 0, 0, 0, 0 kasuj(w) q.sl = {} Be.ciag(w.x, w.y, 12, -11, .6, w) end
		if q.ile < 3 and w.t > .2 + q.ile * .42 then q.ile += 1 G.dzwiek("g_smok", 1.1, .8 - q.ile * .1) G.dzwiek("ogien", 1, .7) G.wstrzas(4 + q.ile * 2) G.krag(w.x, w.y, 4 + q.ile * 3.6, .5, cLA) sypnij(w.x, w.y, 3 + q.ile, 28, ISK, 10) end
		if w.t > 1.8 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i2goraco", "i2ruszt", "i2kes" }, { "i2karmi", "i2spust", "i2goraco", "i2ruszt", "i2kes" }, { "i2ruszt", "i2goraco", "i2spust", "i2kes", "i2karmi" } }
	function RU.i2paszcza(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i2gniewp" and w.stan ~= "i2kap" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i2gniewp") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 220 * dt)
		if d > 5 then w.stan = "idzie" N.gonKota(w, dx, dy, 4.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, #slupy(q) >= 3 and "i2lapy" or "i2odlew") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
	-- niesie węgiel prosto do paszczy
	function RU.i2wegl(w, dt)
		w.t += dt if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		local a, b = w.pan.x - w.x, w.pan.y - w.y local l = max(.1, sqrt(a * a + b * b)) w.stan = "idzie" obrot(w, G.kat(a, b), 500 * dt) N.idz(w, a / l, b / l, 2.7, dt)
	end
end

-- ---------- napisy, prysznice i słupy, każdy u siebie ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i2paszcza" then return w end end return nil end
local st_, mj = nil, nil
local function odepchnij(x, y, r) local a, b = K_.x - x, K_.y - y local l = a * a + b * b if l < r * r and l > .0001 then l = sqrt(l) G_.rusz(K_, a / l * (r - l), b / l * (r - l)) end end
function B.krok(dt)
	local w = szukaj() local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if w then mj = mj or { dx = w.dx, dy = w.dy } end
	if st ~= st_ then st_ = st
		local Ka = require(script.Parent.Kampania)
		if st == "i2goraco" then pcall(function() Ka.baner("OVERHEATED!", "walk him under a shower", O.c(ZR)) end)
		elseif st == "i2kap" then pcall(function() Ka.baner("BATH TIME!", "he cracked. hit him now", O.c(WOJ)) end)
		elseif st == "i2karmi" then pcall(function() Ka.napis("FEEDING TIME! STOP THE COAL!", O.c(LAJ)) end)
		elseif st == "i2glod" then pcall(function() Ka.napis("SO HUNGRY...", O.c(WOJ)) end) end
	end
	if K_ and K_.hp > 0 and G_ and mj then for i = 0, 3 do local x, y = prysz(mj, i) odepchnij(x + 1.3, y + .4, .7) end for _, p in Be_.poc do if p.typ == "i2slup" and p.t < p.dl then odepchnij(p.x, p.y, 1.25) end end end
end
function B.czysc() st_, mj = nil, nil end

-- ---------- scenki ----------
-- Na środku stoi zakręcona forma i się trzęsie. Pęka na pół, a z niej wychodzi świeży kolos, stygnie, ziewa całą paszczą i beka kółkiem dymu.
B.SCENKI.i2paszcza = { dl = 6.4, im = 4.4, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.z = 1, nil, 0 w.x, w.y, w.rot = w.dx, w.dy, 45
	if t < 1.9 then w.stan, w.t = "i2kok", t if N.raz("k" .. floor(t / .3)) then G.dzwiek("g_kamien", .7, .7 + t * .2) G.wstrzas(1 + t) N.pyl(w.x, w.y, 2.4, 6, PAR, 4, 5) end
	elseif t < 3.4 then w.stan, w.t = "i2stygnie", t - 1.9 if N.raz("pek") then G.dzwiek("wielkie", 1.2, .6) G.dzwiek("g_p5wieko", 1.2, .6) G.wstrzas(9) N.pyl(w.x, w.y, 3.4, 70, { ZEJ, ZE, MO, PR }, 10, 4) end if t > 2.9 and N.raz("ps") then G.dzwiek("g_p2deszcz", .8, .9) N.pyl(w.x, w.y, 2.4, 20, PAR, 5, 5) end
	elseif t < 4.4 then w.stan, w.t = "i2ssie", t if N.raz("zi") then G.dzwiek("g_wdech", 1.2, .5) end
	elseif t < 5.9 then N.ryk(w, "ryk", .6) if N.raz("be") then G.dzwiek("g_smok", 1.2, .5) G.dzwiek("g_p1bek", 1.2, .6) G.wstrzas(8) N.pyl(w.x, w.y, 4, 40, ISK, 10, 3) end
	else w.stan, w.t = "stoi", t end
end }
-- Odkręcają się wszystkie prysznice naraz. Kolos pęka, siada i zostaje najładniejszą fontanną w piekle, z kaczką.
B.SMIERC = { i2paszcza = { dl = 6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.pod = 0, nil w.x, w.y, w.rot = w.sx, w.sy, 45
	if t < 2 then w.stan, w.t = "i2kap", t if N.raz("p") then G.dzwiek("g_p2deszcz", 1.4, .8) G.dzwiek("g_p5wieko", 1.2, .7) G.wstrzas(9) N.pyl(w.x, w.y, 3, 60, PAR, 9, 5) end if N.raz("c" .. floor(t / .5)) then G.dzwiek("rozbicie", .7, .8 + t * .2) N.pyl(w.x, w.y, 2.6, 16, { BLJ, BLK, WOJ }, 7, 3) end
	else w.stan, w.t = "i2font", t - 2 if N.raz("s") then G.dzwiek("g_kamien", 1.1, .5) G.wstrzas(6) N.pyl(w.x, w.y, 3, 40, { WO, WOJ, PR }, 7, 1) end if t > 2.8 and N.raz("kw") then G.dzwiek("g_ptero", .5, 2.2) end if N.raz("pl" .. floor(t / .6)) then G.dzwiek("g_plusk", .4, 1.2) end end
	w.gl = min(1, max(0, t - 5.1) / .8)
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	local function bieg() return "idzie", floor(czas * 12) % 8 end
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i2odlew" then if q then return "odlew", q.pt and t - q.pt < .2 and 1 or 0 end return "odlew", floor(t * 4) % 2
	elseif st == "i2lapy" then return "lapy", t < .9 and 0 or 1
	elseif st == "i2ruszt" then if q and not w.bum then return bieg() end return "ruszt", q and (q.pt and t - q.pt < .3 and 1 or 0) or floor(czas * 2) % 2
	elseif st == "i2goraco" then if t < .8 then return "kipi", floor(czas * 10) % 2 end return "marsz", floor(czas * 9) % 8
	elseif st == "i2kipi" then return "kipi", floor(czas * 14) % 2
	elseif st == "i2karmi" then if q and not w.bum then return bieg() end return "karmi", floor(czas * 4) % 2
	elseif st == "i2ssie" then return "karmi", 0
	elseif st == "i2kes" then if q and not w.bum then return bieg() end local u = q and q.t0 and t - q.t0 or t return "kes", u < 1.02 and 0 or u < 1.36 and 1 or 2
	elseif st == "i2spust" then if q and not w.bum then return bieg() end return "spust", floor(czas * 8) % 2
	elseif st == "i2glod" then return "glod", floor(czas * 3) % 4
	elseif st == "i2kap" or st == "oglusz" then return "pek", floor(czas * 6) % 4
	elseif st == "i2gniewp" or st == "ryczy" then return "gniew", (t < .3 or floor(t * 5) % 2 == 0) and 0 or 1
	elseif st == "i2stygnie" then return "stygnie", t < 1 and 0 or 1 elseif st == "i2font" then return "font", floor(czas * 4) % 2 end
	return "stoi", floor(czas * 3) % 4
end
local PELNE = { stoi = true, idzie = true }
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i2wegl" then local f = floor(czas * 12 + w.faza) % 8 return duszek(`i2wegl{r}/{f}`, M.wegl, r * 22.5, f) end
	if w.stan == "i2kok" then local f = floor(czas * 16) % 2 return duszek("i2kokila" .. f, M.kokila, f) end
	local an, f = B.poza(w, czas) if not PELNE[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i2pa{an}{r}/{f}`, M.paszcza, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8 } do for f = 0, n - 1 do d(`i2pa{an}{r}/{f}`, M.paszcza, r * 22.5, an, f) end end for f = 0, 7 do d(`i2wegl{r}/{f}`, M.wegl, r * 22.5, f) end
		if r % 2 == 0 then for an, n in { odlew = 2, lapy = 2, ruszt = 2, marsz = 8, kipi = 2, karmi = 2, kes = 3, spust = 2, glod = 4, pek = 4, gniew = 2 } do for f = 0, n - 1 do d(`i2pa{an}{r}/{f}`, M.paszcza, r * 22.5, an, f) end end end
	end
	d("i2kratka", M.kratka) for f = 0, 1 do d("i2kokila" .. f, M.kokila, f) d("i2prysz" .. f, M.prysznic, f) d(`i2pastygnie2/{f}`, M.paszcza, 45, "stygnie", f) d(`i2pafont2/{f}`, M.paszcza, 45, "font", f) end
end
-- niebieskie kółka pod prysznicami mrugają, kiedy boss jest rozgrzany
function B.podloga(ekran)
	local w = szukaj() if not w or w.hp <= 0 or w.stan ~= "i2goraco" then return end
	local f = .5 + .5 * sin(w.t * 7) for i = 0, 3 do local x, y = prysz(w, i) local X, Y = ekran(x, y) O.krag(X, Y, 2.4 + f * .3, 1, O.c(WOJ)) end
end
function B.duszki(dodaj, duszek, czas)
	if not mj then return end
	for i = 0, 3 do local x, y = prysz(mj, i) if (K_.x - x) ^ 2 + (K_.y - y) ^ 2 < 900 then local f = floor(czas * 3 + i) % 2 dodaj(duszek("i2kratka", M.kratka), { x = x - 1.6, y = y + 1.6 }, 0) dodaj(duszek("i2prysz" .. f, M.prysznic, f), { x = x, y = y }, 0) end end
end
B.M = M
return B
