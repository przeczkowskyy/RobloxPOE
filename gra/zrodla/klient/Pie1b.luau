--!native
--!optimize 2
-- Boss krainy: JUDGE MEWNOS. Sędzia w todze, z młotkiem większym od głowy i wagą w drugiej łapie. Jego peruka to śpiąca owca, tylko nikt mu tego nie powiedział.
-- Zwykły atak: dwa stuknięcia młotkiem, a trzecie, wielkie, dopiero po słowie ORDER! Jego pomysł: szala. Cała arena jest wagą, on rzuca odważniki tam, gdzie stoi kotek, i cięższa połowa płonie. Trzy odważniki na jednej stronie wyrzucają sędziego w górę i peruka zjeżdża mu na oczy.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.55 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.i1zl, PAL.i1zlc
local TO, TOJ, AT, BO, BOC, CZ = PAL.i1gran, PAL.i1granj, PAL.i1atr, PAL.i1bord, PAL.i1bordc, PAL.i1czer
local FU, FUC, FUJ = PAL.i1bru, PAL.i1bruc, PAL.i1popj
local MA, MAC, WO, WOC, PL, RO = PAL.i1mar, PAL.i1marc, PAL.i1wosk, PAL.i1woskc, PAL.i1plom, PAL.i1roz
local DR, SZ = PAL.i1drz, PAL.i1szn
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function lok(o, x, y, z, r, k) kr(o, x, y, z + r * .16, r, r * .68, k) kr(o, x, y, z, r * .74, r, k) end -- jeden lok wełny

-- ---------- wygląd ----------
-- owca-peruka: ocz 0 śpi, 1 patrzy; nogi widać dopiero, gdy schodzi (f = klatka chodu)
function M.owca(o, ocz, nogi, f)
	if nogi then for i, q in { { -2.6, -2.6 }, { 2.6, -2.6 }, { -2.6, 3 }, { 2.6, 3 } } do local u = sin(f * pi / 2 + i * pi) o:m(q[1], q[2] + u, -3.6 + max(0, u) * .8, 1.6, 1.6, 4, AT) end end
	for _, q in { { 0, 1.4, 0, 9.4 }, { -3, 0, .6, 5.4 }, { 3, 0, .6, 5.4 }, { 0, -1.4, 1.6, 6 }, { -2, 3, 2.4, 5 }, { 2, 3, 2.4, 5 }, { 0, 1.4, 4.4, 6 } } do lok(o, q[1], q[2], q[3], q[4], q[3] > 2 and WO or MA) end
	for i = 0, 5 do local a = i * pi / 3 + .3 lok(o, cos(a) * 4.4, 1.4 + sin(a) * 4.2, 1.4 + i % 2 * 1.4, 2.8, i % 2 == 0 and MAC or MA) end
	local h = o:at(0, -.42, .42, 0, 1, ocz == 1 and -6 or 14) h:m(0, -1, 0, 3.8, 3.4, 3.6, AT) h:m(0, -2.6, 0, 3, 1.2, 2, TO) lok(h, 0, -.4, 3, 3, WO) for q = -1, 1, 2 do h:at(q * .2, -.08, .24, 0, 1, 0, q * 70):m(0, 0, 0, 1.4, 1.2, 2.6, AT) if ocz == 1 then h:m(q * 1.1, -2.9, 1.7, 1.3, .4, 1.5, PAP) h:m(q * .9, -3.1, 2, .6, .3, .7, INK) else h:m(q * 1.1, -2.9, 1.9, 1.2, .4, .4, MAC) end end h:m(0, -3.3, .7, .9, .3, .5, RO)
end
-- młotek: trzon wzdłuż +z od uchwytu
local function mlot(o, k) o:m(0, 0, -3, 1.3, 1.3, 15, DR) o:m(0, 0, -3.6, 1.9, 1.9, 1.4, ZL) o:m(0, 0, 9.4, 1.9, 1.9, 1.2, ZL) for _, q in { { 6.6, 3.4 }, { 3.4, 6.6 }, { 5.6, 5.6 } } do o:m(0, 0, 13.6 - q[2] / 2, 9.4, q[1], q[2], k or PAL.i1drzj) for s = -1, 1, 2 do o:m(s * 4.6, 0, 13.6 - q[2] * .53, 1.4, q[1] * 1.06, q[2] * 1.06, ZL) end end end
-- waga w łapie: p = przechył belki w stopniach
local function wazka(o, p, s) s = s or 1 o:m(0, 0, -1.4, 1.2, 1.2, 9 * s, ZLC) o:m(0, 0, 7.4 * s, 2, 2, 1.4, ZL) local b = o:at(0, 0, .78 * s, 0, 1, 0, p) b:m(0, 0, 0, 13 * s, 1, 1.1, ZL) for q = -1, 1, 2 do local z = o:at(cos(math.rad(p)) * q * .62 * s, 0, (7.8 * s - sin(math.rad(p)) * q * 6.2 * s) * .1) for i = -1, 1, 2 do z:m(i * 1.3 * s, 0, -4 * s, .4, .4, 4.2 * s, ZLC) end kr(z, 0, 0, -4.8 * s, 4.6 * s, .9, ZL) z:m(0, 0, -4 * s, 1.8 * s, 1.6 * s, 1.2 * s, q > 0 and CZ or PAL.i1duszj) end end
-- pr, le = łapy { pochylenie, w bok, zgięcie }; m = młotek { x, y, z, obrót, pochylenie, bok } od pasa; w = przechył wagi (w lewej łapie)
local MS = { -.88, -.2, .4, 0, 14, -14 }
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .5, pr = { -30 - s * 3, 24, -40 }, le = { -64, 16, -30 }, m = MS, w = s * 14 - 7 } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { krok = s, z = abs(cos(a)), chyl = 5, bok = s * 3, pr = { -34 + s * 12, 24, -36 }, le = { -64, 16, -30 }, m = { -.88, -.2 + s * .1, .4, 0, 14 + s * 8, -14 }, w = s * 16 } end,
	-- 0 nad głową, 1 uderzył, 2 uderzył z całej siły
	mlot = function(f) return f == 0 and { z = 1, chyl = -14, pr = { -168, 8, 0 }, le = { -50, 30, -40 }, m = { -.4, .1, .95, 0, -26, 0 }, w = 20, oko = "zly" } or { z = f == 2 and -2 or -1, chyl = f == 2 and 26 or 16, pr = { -86, 4, 0 }, le = { -30, 50, -40 }, m = { -.34, -.8, .56, 0, 98, 0 }, w = -26, oko = "zly", ust = true } end,
	order = function(f) return { z = 1.4 + f * .6, chyl = -12, gl = -12, pr = { -168, 20, 0 }, le = { -160, 30, 0 }, m = { -.5, .1, .95, 0, f * 14 - 20, f * 10 }, w = f * 40 - 20, oko = "zly", ust = true, wlos = f } end,
	-- waga wysoko w obu łapach
	szala = function(f) return { z = 1, chyl = -6, gl = -6, pr = { -166, 6, 0 }, le = { -166, 6, 0 }, duza = ({ 0, 22, -22 })[f + 1], oko = "surowe" } end,
	skok = function() return { z = 4, chyl = 10, krok = 1, pr = { -150, 40, 0 }, le = { -150, 40, 0 }, m = { -.8, .1, 1.3, 0, -10, -30 }, oko = "zly", rozw = 1 } end,
	akta = function(f) return { z = f * .6, chyl = f == 0 and -8 or 12, pr = { -60, 30, -40 }, le = f == 0 and { -150, 30, 0 } or { -88, 0, 0 }, m = MS, kart = true, oko = "zly", ust = f == 1 } end,
	-- „ten tam!”
	wskaz = function(f) return { z = f * .5, chyl = 12, tul = -14, pr = { -40, 26, -30 }, le = { -92, 0, 0 }, m = MS, palec = true, ust = true, oko = "zly" } end,
	pisze = function(f) return { z = .4, chyl = 10, gl = 6, tul = f * 16 - 8, pr = { -96 - f * 20, 10, -10 }, le = { -50, 20, -50 }, m = { -.3, -.7, .8 + f * .3, f * 40 - 20, 70 - f * 20, 0 }, oko = "surowe" } end,
	-- peruka zjechała na oczy
	zdziw = function(f) return { siad = true, z = -4, bok = ({ -7, 0, 7, 0 })[f + 1], pr = { -140, 20, -60 }, le = { -140, 20, -60 }, zjazd = true, gb = ({ 8, 0, -8, 0 })[f + 1], ust = true, gwi = f } end,
	gniew = function(f) return { z = 1 + f, chyl = -10, gl = -10, pr = { -160, 36, 0 }, le = { -160, 36, 0 }, m = { -.9, .1, .9, 0, 0, -20 + f * 20 }, oko = "zly", ust = true, wlos = f, rozw = f } end,
	-- bez peruki: zakrywa łapami łysinę
	lysy = function(f) return { siad = true, z = -3.6, chyl = 8, gl = 10, pr = { -168, -4, -70 }, le = { -168, -4, -70 }, lysy = true, oko = "lzy", gb = f * 4 - 2 } end,
}
function M.sedzia(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f)
	local b0 = o:at(0, 0, (p.z or 0) * .1, p.tul or 0)
	local rz = p.rozw or 0
	-- toga do ziemi, z karminowym brzegiem
	if p.siad then kr(b0, 0, 0, 4, 15, 2.6, TO) kr(b0, 0, 0, 3.8, 15.6, 1, BO) kr(b0, 0, 0, 6.4, 12, 2, TO) for q = -1, 1, 2 do b0:m(q * 3.2, -8, 4, 3.6, 4, 3, FU) b0:m(q * 3.2, -10, 4.4, 3, .8, 2, FUJ) end
	else
		local k = p.krok or 0 for q = -1, 1, 2 do b0:m(q * 2.6, -1.4 - k * q * 2.6, -(p.z or 0) * .6 + max(0, k * q) * 1.4, 3.6, 5, 2, FU) end
		kr(b0, 0, rz, 1.4, 13.6 + rz * 2, 1.2, BO) kr(b0, 0, rz * .6, 2.4, 13 + rz, 2.4, TO) kr(b0, 0, 0, 4.6, 11.6, 2.4, TO) kr(b0, 0, 0, 6.8, 10.4, 2.2, TO) for i = 0, 7 do local a = i * pi / 4 + .2 b0:m(cos(a) * 5.7, sin(a) * 5.7, 2.4, 1.2, 1.2, 5, i % 2 == 0 and TOJ or AT) end
	end
	local b = b0:at(0, 0, .84, 0, 1, p.chyl or 0, p.bok or 0)
	b:m(0, 0, 0, 9.4, 6.8, 7.6, TO) b:m(0, 0, 0, 10, 7.4, 1.5, BO) b:m(0, -3.9, 0, 2, .7, 1.6, ZL) for q = -1, 1, 2 do b:m(q * 2.7, -3.5, 1.4, 1.8, .7, 6, BO) b:m(q * 2.7, -3.8, 1.4, .6, .5, 6, ZL) b:m(q * 4.8, 0, 6, 3.6, 6, 2, TO) b:m(q * 4.8, 0, 5.6, 4, 6.4, .8, BO) end
	-- żabot
	b:m(0, -3.7, 5.6, 4, 1, 2, WO) b:m(0, -4, 3.8, 3.2, .9, 2, PAP) b:m(0, -4.2, 2.2, 2.2, .8, 1.8, WO) b:m(0, -4.4, 6.2, 1.4, .6, 1.2, CZ)
	local t = b:at(0, .34, .06, 0, 1, -36, (p.bok or 0) * 4) for i = 0, 3 do t:m(0, .6, i * 1.9, 2, 2, 2.1, i == 3 and FUJ or i % 2 == 0 and FU or FUC) t = t:at(0, 0, .02, 0, 1, 8) end
	local function reka(q, r)
		local a = b:at(q * .52, 0, .74, 0, 1, r[1], -q * r[2]) a:m(0, 0, -5, 3.6, 3.8, 6, TO) a:m(0, 0, -5.2, 4.2, 4.4, 1.1, BO)
		local e = a:at(0, 0, -.44, 0, 1, r[3]) e:m(0, 0, -3.4, 3, 3, 3.6, WO) e:m(0, 0, -3.8, 3.6, 3.6, 1, WOC) e:m(0, 0, -6, 3, 3, 2.4, FU) return e
	end
	local pr, le = reka(-1, p.pr), reka(1, p.le)
	if p.m then local q = p.m mlot(b:at(q[1], q[2], q[3], q[4], 1, q[5], q[6])) end
	if p.w then wazka(le:at(0, 0, -.5, 0, .72, -(p.le[1] + p.le[3]) - (p.chyl or 0), 0), p.w) end
	if p.duza then wazka(b:at(0, -.1, 1.7), p.duza, 1.25) end
	if p.palec then le:m(0, -.6, -8.4, 1.4, 1.4, 2.6, FU) le:m(0, -.6, -9, 1, 1, .8, PAP) end
	if p.kart then local c = le:at(0, 0, -.66) for i = -1, 1 do c:at(i * .1, 0, 0, i * 20, 1, 0, i * 16):m(0, 0, -2, 4, .7, 4.6, i == 0 and PAP or WO) c:at(i * .1, -.06, 0, i * 20, 1, 0, i * 16):m(0, 0, -.6, 2.6, .3, .6, CZ) end end
	-- ---------- głowa ----------
	local h = b:at(0, -.08, .8, 0, 1, p.gl or 0, p.gb or 0)
	h:m(0, 0, 0, 10, 8, 7.4, FU) h:m(0, 0, .8, 10.8, 7.4, 4.8, FU) h:m(0, -4.1, .2, 5.4, 1, 3, FUJ) for q = -1, 1, 2 do h:m(q * 2, -4.5, .6, 2.6, 1, 2.2, FUJ) for i = 0, 1 do h:m(q * 5.6, -3.8, 1 + i * 1.4, 2.4, .4, .5, PAP) end end h:m(0, -5, 2.4, 1.6, .7, 1, RO)
	if p.ust then h:m(0, -4.8, -.8, 3.4, .7, 2, INK) h:m(0, -5, -.8, 2, .6, .8, CZ) for q = -1, 1, 2 do h:m(q * 1.2, -5, .5, .7, .4, .8, PAP) end else h:m(0, -5.1, .4, 1.6, .4, .5, INK) end
	local ok = p.oko or "zwykle"
	if not p.zjazd then
		for q = -1, 1, 2 do
			h:m(q * 2.4, -4.2, 3.4, 2.8, .5, ok == "surowe" and 1.7 or 2.6, ok == "lzy" and PAP or PL) h:m(q * 2.2, -4.5, 3.5, 1.1, .4, ok == "surowe" and 1.4 or 2, INK)
			if ok == "zly" or ok == "surowe" then h:at(q * .24, -.45, .6, 0, 1, 0, q * -20):m(0, 0, 0, 3.6, .6, 1.2, FUC) end if ok == "lzy" then h:m(q * 2.6, -4.7, 1.4, 1.2, .5, 2.4, PAL.i1duszj) end
			for i = 0, 3 do h:m(q * 2.3 + (i - 1.5) * 1, -5, 2.8 + ((i == 0 or i == 3) and .4 or 0) - .4, 1.1, .4, .6, ZL) end -- okulary połówki
		end h:m(0, -5, 3, 1.4, .4, .5, ZL)
	end
	if p.lysy then for q = -1, 1, 2 do h:m(q * 3.8, .4, 7.2, 3, 2.2, 3, FU) h:m(q * 4, .4, 10, 1.6, 1.4, 1.6, FU) h:m(q * 3.8, -.8, 7.6, 1.4, .4, 1.8, RO) end h:m(0, 0, 7.4, 6, 5, .7, FUJ) for i = -1, 1 do h:m(i * 1.6, .4, 8, .5, .5, 1.6 + i % 2, FUC) end
	else
		-- peruka: loki przy policzkach w dwóch rzędach, na czubku śpi owca
		local w = h:at(0, p.zjazd and -.3 or 0, p.zjazd and .34 or .62, 0, 1, p.zjazd and 12 or 0, 0)
		for q = -1, 1, 2 do for i = 0, 3 do lok(w, q * (5.6 + i * .3), .6, -1.2 - i * 2.5, 3.4 + i * .1, i % 2 == 0 and MA or MAC) if i < 3 then lok(w, q * 5.2, 3.4, -.8 - i * 2.5, 3.2, i % 2 == 0 and MAC or MA) end end w:m(q * 5.4, .6, -10.6, 1.6, 1.6, 1.6, AT) end for i = -2, 2 do lok(w, i * 2.1, 4.4, -2.4 - abs(i) % 2 * 1.4, 3.2, i % 2 == 0 and MA or MAC) end
		kr(w, 0, .6, .4, 12.6, 1.6, MA) for i = 0, 6 do local a = pi + (i + .5) * pi / 7 lok(w, cos(a) * 5, .4 + sin(a) * 4.6, .4, 2.8, i % 2 == 0 and WO or MA) end
		M.owca(w:at(0, .06, .2, 0, 1, 0, p.wlos and p.wlos * 10 - 5 or 0), p.wlos and 1 or 0)
	end
	if p.gwi then for i = 0, 2 do local a = p.gwi * pi / 2 + i * 2.1 h:m(cos(a) * 9, sin(a) * 7, 14, 1.8, 1.8, 1.8, PL) end end
	return R.duszek(o, { prog = .7 })
end
-- owca idzie sobie do domu
function M.wedruje(rot, f) local o = R.model(rot, 2.2) M.owca(o:at(0, 0, .4), 1, true, f) return R.duszek(o, { prog = .5 }) end
-- odważnik: 0 stoi, 1-4 leci
function B.POC.i1odwaz(f) local o = R.model(45, 2) local b = f == 0 and o or o:at(0, 0, .4, 0, 1, f * 45, f * 20) for i = 0, 3 do kr(b, 0, 0, i * 2, 9.4 - i * 1.2, 2.1, i % 2 == 0 and ZL or ZLC) end kr(b, 0, 0, 8, 3, 1.4, ZL) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 2, 0, 11 + sin(a) * 2 - .5, 1.3, 1.2, 1.3, ZLC) end b:m(0, -4.4, 2, 5.4, .6, 3, WO) for q = -1, 1 do b:m(q * 1.5, -4.8, 2.6, 1, .3, 1.8, INK) end return R.duszek(o, { prog = .5 }) end
function B.POC.i1akt(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .5, f * 45, 1, 20, f * 12) b:m(0, 0, 0, 6, 1.4, 4.4, SZ) b:m(0, -.5, .5, 5.4, 1, 4.2, PAP) b:m(0, -1, 0, 6, .6, 3.6, SZ) b:m(-1.4, 0, 4.2, 2.4, 1.2, .9, SZ) b:m(1, -1.4, .8, 2.4, .3, 1.8, CZ) return R.duszek(o, { prog = .4 }) end
-- wielka księga praw: leży na ziemi, kartka przeskakuje z jednej strony na drugą. f 0..4: 0 kartka po lewej, 2 stoi, 4 po prawej
function B.POC.i1tom(f)
	local o = R.model(45, 2.2) o:m(0, 0, 0, 52, 38, 1.6, BO) o:m(0, 0, .3, 50, 36.4, 1.5, ZLC) for q = -1, 1, 2 do o:m(q * 12.4, 0, 1, 24, 35, 1.8, WO) for i = 0, 6 do o:m(q * 12.4 + (i % 3 - 1) * 1.2, 13 - i * 4.4, 2.6, 17 - i % 3 * 3, 1.1, .4, i == 0 and CZ or MAC) end end o:m(0, 0, 1, 2.4, 36, 2, BOC)
	local k = o:at(0, 0, .28, 0, 1, 0, ({ -86, -44, 0, 44, 86 })[f + 1]) k:m(0, 0, 0, 1.2, 34, 23, PAP) for i = 0, 5 do for s = -1, 1, 2 do k:m(s * .6, 12 - i * 4.6, 4, .4, 1.2, 15 - i % 3 * 3, i == 0 and CZ or MAC) end end
	return R.duszek(o, { prog = .3 })
end
-- świadek: przejęty duszek kotka z tabliczką. an: stoi 4, wskaz 2
function M.swiadek(rot, an, f)
	local o = R.model(rot, 1.5) local a = f / 4 * 2 * pi local b = o:at(0, 0, .3 + sin(a) * .06, 0, 1, an == "wskaz" and 14 or 4)
	for i = 0, 5 do local q = i * pi / 3 + a * .3 b:m(cos(q) * 2.2, sin(q) * 2, -1.4 - (i + f) % 2 * .6, 1.8, 1.8, 2.4, PAL.i1duchc) end kr(b, 0, 0, 0, 7, 3.4, PAL.i1duch) kr(b, 0, 0, 3, 6.4, 2.6, PAL.i1duch) b:m(0, -3.2, 3.6, 3, .6, 1.4, CZ)
	local h = b:at(0, 0, .52) h:m(0, 0, 0, 7, 5.8, 5, PAL.i1duch) for q = -1, 1, 2 do h:m(q * 2.4, .2, 4.8, 1.8, 1.6, 2, PAL.i1duch) h:m(q * 1.6, -3, 1.8, 2, .5, 2.4, PAP) h:m(q * 1.6, -3.3, 2.2, .8, .4, 1.2, INK) h:at(q * .16, -.31, .5, 0, 1, 0, q * 16):m(0, 0, 0, 2, .4, .6, PAL.i1duszc) end h:m(0, -3.1, .4, an == "wskaz" and 2 or 1, .5, an == "wskaz" and 1.4 or .7, INK)
	local r = b:at(-.3, -.1, .4, 0, 1, an == "wskaz" and -92 or -20, 10) r:m(0, 0, -3.8, 1.6, 1.6, 4, PAL.i1duch) if an == "wskaz" then r:m(0, 0, -5.4, .9, .9, 1.8, PAL.i1duch) end
	local l = b:at(.36, -.14, .3) l:m(0, 0, -2, .7, .7, 9, DR) l:m(0, -.3, 6, 6.4, .7, 4, WO) l:m(0, -.7, 8, 4.4, .3, .7, INK) l:m(0, -.7, 6.7, 3, .3, .7, CZ)
	return R.duszek(o, { prog = .5 })
end
B.M = M

-- ---------- lista ----------
B.T = {
	i1sedzia = { n = "JUDGE MEWNOS", hp = 860000, bije = 3.5, exp = 520, zl = { 1500, 1950 }, r = 1.9, wys = 5.6, pas = 8, prog = 40, hoj = 8, od = 40, odr = 0, panc = 30, zyw = 30, boss = true, dud = true, kol = { TO, BO, MA, ZL, WO } },
	i1swiad = { n = "KEY WITNESS", hp = 900, exp = 14, zl = { 3, 7 }, r = .8, wys = 2.6, pas = 3.6, prog = 99, hoj = 0, od = 40, go = 60, re = .2, odr = .4, kol = { PAL.i1duch, PAL.i1duchc, WO } },
}
B.STANY = { "i1mlotek", "i1order", "i1szala", "i1werdykt", "i1akta", "i1wolaj", "i1ksiega", "i1odrzut", "i1gniews", "i1lysy", "i1wskaz", "i1siedzi" }
local KART, OGN, WELN = { PAP, WO, CZ }, { PL, RO, CZ }, { MA, WO, MAC }
local SILA = { 1, 1.1, 1.2 }
local G_, Be_, kot_, N_ = nil, nil, nil, nil
-- ekran: u = w prawo, v = w górę; z nich punkt na ziemi
local function nau(x, y) return (x + y) * .7071, (y - x) * .7071 end
local function nax(u, v) return (u - v) * .7071, (u + v) * .7071 end
-- litery wyroku z kresek w kwadracie 0..1
local LIT = {
	T = { { 0, 1, 1, 1 }, { .5, 1, .5, 0 } }, A = { { .5, 1, 0, 0 }, { .5, 1, 1, 0 }, { .26, .42, .74, .42 } }, X = { { 0, 1, 1, 0 }, { 1, 1, 0, 0 } }, V = { { 0, 1, .5, 0 }, { 1, 1, .5, 0 } }, N = { { 0, 0, 0, 1 }, { 0, 1, 1, 0 }, { 1, 0, 1, 1 } },
	E = { { 0, 0, 0, 1 }, { 0, 1, .9, 1 }, { 0, .5, .7, .5 }, { 0, 0, .9, 0 } }, Y = { { 0, 1, .5, .5 }, { 1, 1, .5, .5 }, { .5, .5, .5, 0 } }, H = { { 0, 0, 0, 1 }, { 1, 0, 1, 1 }, { 0, .5, 1, .5 } },
}
local SLOWA = { { "T", "A", "X" }, { "V", "E", "T" }, { "N", "A", "Y" }, { "H", "E", "Y" } }
function B.start(N, RU)
	local G, Be, kot, obrot, los, sypnij, poc = N.G, N.Be, N.kot, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot_ = G, Be, N, kot
	local cCZ, cZL, cPL, cRO = O.c(CZ), O.c(ZL), O.c(PL), O.c(RO)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .6, .45, .3 })[w.fazaB or 1] end
	local function wArenie(w, x, y, r) return (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < r * r end
	local S = {}

	-- GAVEL: stuk, stuk… trzecie idzie dopiero po słowie ORDER! (osobny stan)
	function S.i1mlotek(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.nast = true, 0, .3 end
		if w.t < q.nast then obrot(w, G.cel(w, dx, dy), 500 * dt) if d > 4 then N.gonKota(w, dx, dy, 10, dt) end end
		if q.ile < 2 and w.t > q.nast then
			q.ile += 1 q.mT = w.t local X, Y = G.za(w, .25) local a, b = X - w.x, Y - w.y local l = max(.1, sqrt(a * a + b * b)) if l > 5 then X, Y = w.x + a / l * 5, w.y + b / l * 5 end w.rot = G.kat(a, b)
			Be.strefa(X, Y, 2.3, .5, sila(w, 19, 24), w, function(e, f) G.wstrzas(4) G.dzwiek("drewno", 1.3, .6) G.dzwiek("wielkie", .6, 1.5) sypnij(e, f, 1.8, 12, { ZL, MAC, PAP }, 6) end, cCZ)
			q.nast = w.t + .82
		end
		if q.ile >= 2 and w.t > q.nast then stan(w, "i1order") end
	end
	function S.i1order(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = true q.uT = nil G.dzwiek("g_goliat", 1.1, .9) G.dzwiek("g_lew", .7, .8) end
		if w.t < .55 then obrot(w, G.cel(w, dx, dy), 400 * dt) if d > 5 then N.gonKota(w, dx, dy, 8, dt) end
		elseif not q.uT then
			q.uT = w.t w.rot = G.cel(w, dx, dy) local a, b = G.kier(w.rot) local l = min(4, max(2, d))
			Be.strefa(w.x + a * l, w.y + b * l, 4.6, .8, sila(w, 32, 40), w, function(e, f)
				G.wstrzas(9) G.dzwiek("wielkie", 1.1, .7) G.dzwiek("drewno", 1.3, .4) sypnij(e, f, 4, 40, { ZL, MAC, PAP, BO }, 9)
				Be.fala(e, f, 4, 14, 10, sila(w, 16, 21), w, { kolor = cZL }) if fa == 3 then Be.fala(e, f, 1, 14, 7.4, sila(w, 16, 21), w, { kolor = cZL }) end
			end, cCZ)
		end
		if q.uT and w.t > q.uT + 1.3 then q.uT = nil wolny(w, .5) end
	end
	-- THE SCALES: skacze na środek, rzuca trzy odważniki pod kotka; płonie ta połowa, na której więcej waży
	local function waga(w, q) local l, p = 0, 0 for _, o in q.odw or {} do if nau(o[1] - w.dx, o[2] - w.dy) < 0 then l += 2 else p += 2 end end
		for _, v in G.wrogowie do if v.typ == "i1swiad" and v.hp > 0 then if nau(v.x - w.dx, v.y - w.dy) < 0 then l += 1 else p += 1 end end end local X, Y = q.kx or w.x, q.ky or w.y if nau(X - w.dx, Y - w.dy) < 0 then l += 1 else p += 1 end return l, p end
	function S.i1szala(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.odw, q.et, q.ox, q.oy, q.poz = true, 0, {}, 0, w.x, w.y, 0 G.dzwiek("zryw", 1, .6) end
		q.kx, q.ky = w.x + dx, w.y + dy
		if w.t < .7 then local e = w.t / .7 w.x, w.y, w.z = q.ox + (w.dx - q.ox) * e, q.oy + (w.dy - q.oy) * e, 18 * e * (1 - e) return
		elseif q.et == 0 then q.et = 1 w.z = 0 w.x, w.y = w.dx, w.dy w.rot = 45 G.wstrzas(5) G.dzwiek("wielkie", .8, 1) G.dzwiek("g_p2monety", .8, .7) sypnij(w.x, w.y, 2, 16, { ZL, ZLC }, 7) end
		w.rot = 45 local n, co = 3, .95 - fa * .07
		if q.ile < n and w.t > 1.1 + q.ile * co then
			q.ile += 1 local X, Y = q.kx, q.ky local u, v = nau(X - w.dx, Y - w.dy) if abs(u) < 1.2 then u = u < 0 and -1.2 or 1.2 local a, b = nax(u, v) X, Y = w.dx + a, w.dy + b end
			G.dzwiek("rzut", .8, .6) table.insert(poc, { typ = "i1odwaz", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, dmg = 0, kto = w, luk = 4, fr = function(p) return 1 + floor(p.t * 12) % 4 end })
			Be.strefa(X, Y, 1.8, .8, sila(w, 20, 26), w, function(e, f) table.insert(q.odw, { e, f }) G.wstrzas(5) G.dzwiek("wielkie", .8, 1.3) G.dzwiek("rzmetal", .9, .6) sypnij(e, f, 1.4, 14, { ZL, ZLC, MAC }, 6) table.insert(poc, { typ = "i1odwaz", x = e, y = f, z = 0, t = 0, dl = 1.1 + n * co + 2.2 - w.t, stoi = true, kto = w, fr = function() return 0 end }) end, cZL)
		end
		local l, p = waga(w, q) q.poz += (math.clamp((p - l) / 4, -1, 1) - q.poz) * min(1, dt * 6)
		local kon = 1.1 + n * co + .35
		if w.t > kon and not q.pal then
			q.pal = p >= l and 1 or -1 q.roz = abs(#q.odw - 0) == 3 and (function() local a, b = 0, 0 for _, o in q.odw do if nau(o[1] - w.dx, o[2] - w.dy) < 0 then a += 1 else b += 1 end end return a == 3 or b == 3 end)() or false
			G.dzwiek("g_p2lina", 1, .5) G.dzwiek("g_smok", .7, .9)
			Be.stozek(w.dx, w.dy, q.pal > 0 and 135 or 315, 90, 19.4, 1.45, sila(w, 36, 44), w, function(X, Y)
				G.wstrzas(9) G.dzwiek("wybuch", 1.1, .7) for _ = 1, 26 do local a, b = nax(q.pal * los(1, 18), los(-12, 12)) if a * a + b * b < 340 then sypnij(w.dx + a, w.dy + b, 1, 4, OGN, 9) end end
			end, { kolor = cCZ, ef = "ogien", od = .5 })
		end
		if w.t > kon + 1.6 then q.pal, q.odw = nil, nil if q.roz then stan(w, "i1odrzut") else wolny(w, .5) end end
	end
	-- trzy odważniki po jednej stronie: szala wystrzeliła sędziego, peruka siadła na oczy
	function S.i1odrzut(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.lad = true, false G.dzwiek("g_p4spr", 1.2, .7) G.dzwiek("g_owca", .9, 1.2) sypnij(w.x, w.y, 2, 20, WELN, 9) end
		if w.t < .9 then local e = w.t / .9 w.z = 26 * e * (1 - e) elseif not q.lad then q.lad = true w.z = 0 G.wstrzas(8) G.dzwiek("cialo", 1.3, .6) sypnij(w.x, w.y, 2.6, 30, WELN, 8) end
		if w.t > 5 then wolny(w, .3) end
	end
	-- THE VERDICT: trzy litery z kresek na ziemi, zapalają się po kolei; bezpiecznie jest między kreskami
	function S.i1werdykt(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_kruk", .7, .8) end
		local n = fa == 3 and 2 or 1
		if q.ile < n and w.t > .3 + q.ile * 1.9 then
			q.ile += 1 q.sl = (q.sl or floor(los(0, 3.99))) % #SLOWA + 1 local X, Y = w.x + dx, w.y + dy local SZ_, WY, OD = 4, 6.4, 1.5
			for i, z in SLOWA[q.sl] do for k, s in LIT[z] do
				local u0 = (i - 2) * (SZ_ + OD) - SZ_ / 2 local x1, y1 = nax(u0 + s[1] * SZ_, (s[2] - .5) * WY) local x2, y2 = nax(u0 + s[3] * SZ_, (s[4] - .5) * WY)
				Be.pas(X + x1, Y + y1, G.kat(x2 - x1, y2 - y1), sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2), .62, 1 + i * .2, sila(w, 22, 28), w, function() if k == 1 then G.wstrzas(4) G.dzwiek("drewno", 1.1, .5 + i * .12) G.dzwiek("ogien", .8, 1) end sypnij(X + (x1 + x2) / 2, Y + (y1 + y2) / 2, 1.4, 9, OGN, 8) end, { kolor = cCZ, od = -.3 })
			end end
		end
		if w.t > .3 + n * 1.9 + .2 then wolny(w) end
	end
	-- CASE FILES: teczki krążą dookoła niego i ruszają jedna po drugiej
	function S.i1akta(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 400 * dt)
		local n, co = 5 + fa * 2, .3 - fa * .03
		if not w.bum then
			w.bum, q.ile = true, 0 G.dzwiek("papier", 1.1, .7)
			for i = 1, n do local a = i / n * 2 * pi table.insert(poc, { typ = "i1akt", x = w.x + cos(a) * 3.4, y = w.y + sin(a) * 3.4, z = 1.4, t = 0, dl = .7 + i * co, stoi = true, kto = w, fr = function(p) return floor(p.t * 8 + i) % 8 end }) end q.ax, q.ay = w.x, w.y
		end
		if q.ile < n and w.t > .7 + q.ile * co then
			q.ile += 1 q.rT = w.t local a = q.ile / n * 2 * pi local x, y = q.ax + cos(a) * 3.4, q.ay + sin(a) * 3.4 local X, Y = G.za(w, .3) local k = G.kat(X - x, Y - y) local u, v = G.kier(k)
			Be.pas(x, y, k, 13, .4, .34, 0, w, function() G.dzwiek("rzut", .6, 1.4) table.insert(poc, { typ = "i1akt", x = x, y = y, z = 1, vx = u * 17, vy = v * 17, t = 0, dl = 1, dmg = sila(w, 16, 21), kto = w, r = .85, fr = function(p) return floor(p.t * 18) % 8 end }) end, { kolor = cPL })
		end
		if w.t > .7 + n * co + .6 then wolny(w) end
	end
	-- WITNESSES: świadkowie pokazują kotka palcem; na szali każdy waży tyle co kotek
	function S.i1wolaj(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if not w.bum then
			w.bum = true G.dzwiek("g_goliat", .8, 1.2) local jest = 0 for _, v in G.wrogowie do if v.typ == "i1swiad" and v.hp > 0 then jest += 1 end end
			for i = 1, min(1 + fa, 4 - jest) do local v = N.przywolaj(w, 1, "i1swiad") if v then local X, Y for pr = 0, 9 do local a = i * 2.1 + pr * .7 + w.dx X, Y = w.dx + cos(a) * 11, w.dy + sin(a) * 11 if not G.zajete(X, Y) then break end end v.x, v.y, v.dx, v.dy, v.zly, v.t = X, Y, X, Y, true, 0 sypnij(X, Y, 1, 10, { PAL.i1duch, PAP }, 6) end end
		end
		if w.t > 1 then wolny(w, .3) end
	end
	-- THE BOOK: pod kotkiem otwiera się wielka księga praw, a kartka trzaska raz na jedną, raz na drugą stronę
	function S.i1ksiega(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		local n = 1 + fa
		if not w.bum then
			w.bum, q.ile = true, 0 q.bx, q.by = w.x + dx, w.y + dy q.str = los(0, 1) < .5 and 1 or -1 G.dzwiek("ksiega", 1.2, .6)
			local s0, T = q.str, { 1.05 } for i = 2, n do T[i] = T[i - 1] + .85 - fa * .05 end q.T = T
			table.insert(poc, { typ = "i1tom", x = q.bx, y = q.by, z = 0, t = 0, dl = T[n] + .35, stoi = true, kto = w, fr = function(p) local s, k = s0, 1 for i = 1, n do if p.t > T[i] then s, k = -s, i + 1 end end local e = k > n and 0 or max(0, p.t - T[k] + .2) / .2 local od, do_ = s > 0 and 0 or 4, s > 0 and 4 or 0 return floor(od + (do_ - od) * min(1, e) + .5) end })
		end
		if q.ile < n then
			q.ile += 1 local s = q.ile % 2 == 1 and q.str or -q.str local a, b = nax(s * 2.75, -4.1)
			Be.pas(q.bx + a, q.by + b, 225, 8.2, 2.65, q.T[q.ile], sila(w, 25, 31), w, function() G.wstrzas(6) G.dzwiek("g_p5klaps", 1.2, .6) local e, f = nax(s * 2.75, 0) sypnij(q.bx + e, q.by + f, 2.6, 18, KART, 8) end, { kolor = cCZ })
		end
		if w.t > q.T[n] + .5 then wolny(w) end
	end
	-- nowa faza
	function S.i1gniews(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, w.z, q.pal, q.odw, q.uT = true, true, 0, 1, 0, 0, nil, nil, nil for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 3 and w.t > .2 + q.ile * .42 then q.ile += 1 G.dzwiek("drewno", 1.3, .7 - q.ile * .1) G.dzwiek("g_owca", .7, .8 + q.ile * .2) G.wstrzas(3 + q.ile * 2) G.krag(w.x, w.y, 4 + q.ile * 3.4, .5, cZL) sypnij(w.x, w.y, 3 + q.ile, 24, WELN, 9) end
		if w.t > 1.65 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i1szala", "i1akta", "i1ksiega" }, { "i1werdykt", "i1szala", "i1wolaj", "i1ksiega", "i1akta" }, { "i1szala", "i1werdykt", "i1akta", "i1wolaj", "i1ksiega" } }
	function RU.i1sedzia(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i1gniews" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i1gniews") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4.4 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i1mlotek") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
	-- świadek: trzyma się z daleka, czasem staje i oskarża (pas światła w stronę kotka)
	function RU.i1swiad(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.2 + sin(G.czas() * 3 + w.dx) * .12 - w.z) * min(1, dt * 5)
		if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		if w.stan == "i1wskaz" then
			if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("g_piskK", .5, 1.5) Be.pas(w.x, w.y, w.rot, 12, .5, .75, N.sila(w, 14, 18), w, function() G.dzwiek("g_p5laser", .5, 1.4) local a, b = G.kier(w.rot) for i = 1, 5 do sypnij(w.x + a * i * 2.2, w.y + b * i * 2.2, .5, 2, { PL, PAP }, 5) end end, { od = .8, kolor = cPL }) end
			if w.t > 1.1 then w.stan, w.t, w.bum = "stoi", 0, nil w.odp = los(1.4, 2.2) end return
		end
		w.odp = max(0, (w.odp or los(.4, 1.2)) - dt) obrot(w, G.cel(w, dx, dy), 400 * dt)
		if w.odp <= 0 then w.stan, w.t, w.bum = "i1wskaz", 0, nil return end
		if d < 6 then w.stan = "idzie" N.gonKota(w, -dx, -dy, 3.4, dt) else w.stan = "stoi" w.kx, w.ky = 0, 0 end
	end
end

-- ---------- napisy i szala na podłodze ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i1sedzia" then return w end end return nil end
local st_, licz = nil, { 0, 0 }
local function nap(t, k) pcall(function() require(script.Parent.Kampania).napis(t, k) end) end
function B.krok()
	local w = szukaj() local s = w and w.hp > 0 and not w.czeka and w.stan or nil
	if s ~= st_ then
		st_ = s
		if s == "i1order" then nap("ORDER!", O.c(CZ)) elseif s == "i1odrzut" then nap("CASE OVERTURNED!", O.c(PL)) elseif s == "i1werdykt" then nap("THE VERDICT!", O.c(CZ))
		elseif s == "i1szala" then pcall(function() require(script.Parent.Kampania).baner("THE SCALES!", "the heavier side burns", O.c(ZL)) end) end
	end
end
function B.czysc() st_ = nil end

-- ---------- scenki ----------
-- Siedzi za stołem sędziowskim, stuka trzy razy, schodzi skokiem na arenę. Owca nawet nie drgnie.
B.SCENKI.i1sedzia = { dl = 5.4, im = 3.4, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol = 1, nil
	local X, Y = w.dx - 8.6, w.dy + 8.6
	if t < 2.2 then
		w.x, w.y, w.z, w.rot = X, Y, 1.4, 45 w.stan, w.t = "i1siedzi", t for i = 0, 2 do if t > .5 + i * .55 and N.raz("st" .. i) then G.dzwiek("drewno", 1.3, .6) G.wstrzas(3) N.pyl(w.x + 1, w.y - 1, 1, 6, KART, 5, 3) end end
	elseif t < 3 then local e = (t - 2.2) / .8 w.x, w.y, w.z = X + (w.dx - X) * e, Y + (w.dy - Y) * e, 1.4 * (1 - e) + 22 * e * (1 - e) w.stan, w.t, w.rot = "i1skok", t, 45 if N.raz("sk") then G.dzwiek("zryw", 1, .6) end
	elseif t < 4.5 then w.x, w.y, w.z, w.rot = w.dx, w.dy, 0, 45 if N.raz("la") then G.wstrzas(7) G.dzwiek("wielkie", 1, .8) N.pyl(w.x, w.y, 3, 30, { MAC, ZL, PAP }, 8, 1) end if t > 3.4 then N.ryk(w, "ryk", .8) if N.raz("or") then G.dzwiek("g_lew", 1, .8) nap("ORDER!", O.c(CZ)) end else w.stan, w.t = "stoi", t end
	else w.stan, w.t = "stoi", t end
end }
-- Peruka otwiera oczy, beczy, zeskakuje i idzie do domu. Sędzia zakrywa łysinę i znika ze wstydu.
B.SMIERC = { i1sedzia = { dl = 5.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.pod = nil w.x, w.y, w.z, w.rot = w.sx, w.sy, 0, 45
	if t < .9 then w.stan, w.t = "i1odrzut", 2 + t if N.raz("a") then G.dzwiek("drewno", 1.2, .5) end
	else
		w.stan, w.t = "i1lysy", t if N.raz("be") then G.dzwiek("g_owca", 1.3, 1) G.dzwiek("g_pop", 1, 1) N.pyl(w.x, w.y, 2, 24, WELN, 7, 5) end if t > 2.4 and N.raz("be2") then G.dzwiek("g_owca", .9, 1.15) end if t > 1.6 and N.raz("pl" .. floor(t / .9)) then G.dzwiek("g_piskK", .6, .8) end
		w.gl = min(1, max(0, t - 4.6) / .9)
	end
end } }
-- owca w scenie śmierci: skok z głowy i spacer w prawo
local function wedrowka(w) local t = w.t - .9 if t < .5 then local e = t / .5 return w.x + 1.6 * e, w.y - 1.2 * e, 5.2 * (1 - e * e) + 6 * e * (1 - e), 45 end local s = (t - .5) * 2.4 return w.x + 1.6 + s, w.y - 1.2 + s * .5, 0, 118 end

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i1mlotek" then local e = q and q.ile and q.ile > 0 and t - (q.mT or 0) or t % .8 return "mlot", e > .44 and 1 or 0
	elseif st == "i1order" then if not q then return t < .55 and "order" or "mlot", t < .55 and floor(czas * 10) % 2 or t < 1.32 and 0 or 2 end if not q.uT then return "order", floor(czas * 10) % 2 end return "mlot", t - q.uT > .74 and 2 or 0
	elseif st == "i1szala" then if t < .7 then return "skok", 0 end local p = q and q.poz or 0 return "szala", p > .25 and 1 or p < -.25 and 2 or 0
	elseif st == "i1skok" then return "skok", 0 elseif st == "i1siedzi" then return "mlot", t > .5 and (t - .5) % .55 < .25 and t < 2 and 1 or 0
	elseif st == "i1odrzut" or st == "oglusz" then return "zdziw", floor(czas * 6) % 4
	elseif st == "i1werdykt" then return "pisze", floor(czas * 7) % 2 elseif st == "i1akta" then return "akta", q and q.rT and t - q.rT < .14 and 1 or 0
	elseif st == "i1wolaj" then return "wskaz", floor(czas * 6) % 2 elseif st == "i1ksiega" then return "szala2", 0
	elseif st == "i1gniews" or st == "ryczy" then return "gniew", floor(czas * 8) % 2 elseif st == "i1lysy" then return "lysy", floor(czas * 5) % 2 end
	return "stoi", floor(czas * 3) % 4
end
POZ.szala2 = function() return { z = 1, chyl = -8, gl = -6, pr = { -120, 50, 0 }, le = { -120, 50, 0 }, m = { -1, .1, 1, 0, 0, -40 }, oko = "zly", ust = true } end
local OSIEM = { order = true, szala = true, szala2 = true, skok = true, zdziw = true, pisze = true, wskaz = true, akta = true, gniew = true, lysy = true }
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i1swiad" then local an = w.stan == "i1wskaz" and "wskaz" or "stoi" local f = floor(czas * 5 + w.dx) % 4 return duszek(`i1swiad{an}{r}{f}`, M.swiadek, r * 22.5, an, f) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i1se{an}{r}/{f}`, M.sedzia, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, mlot = 3 } do for f = 0, n - 1 do d(`i1se{an}{r}/{f}`, M.sedzia, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { order = 2, akta = 2, wskaz = 2, pisze = 2, gniew = 2, zdziw = 4, szala2 = 1 } do for f = 0, n - 1 do d(`i1se{an}{r}/{f}`, M.sedzia, r * 22.5, an, f) end end end
		for f = 0, 3 do d(`i1swiadstoi{r}{f}`, M.swiadek, r * 22.5, "stoi", f) end
	end
	for f = 0, 2 do d(`i1seszala2/{f}`, M.sedzia, 45, "szala", f) end d("i1seskok2/0", M.sedzia, 45, "skok", 0) for f = 0, 1 do d(`i1selysy2/{f}`, M.sedzia, 45, "lysy", f) end for f = 0, 3 do d(`i1wedr{f}`, M.wedruje, 118, f) end
end
function B.podloga(ekran)
	local w = szukaj() if not w or w.stan ~= "i1szala" or w.t < .7 or w.hp <= 0 then return end
	-- dwie szale: im cięższa, tym mocniej się jarzy i większą ma liczbę (każdy liczy to z tego, co widzi)
	local l, p = 0, 0 for _, q in Be_.poc do if q.typ == "i1odwaz" and not q.X0 then if nau(q.x - w.dx, q.y - w.dy) < 0 then l += 2 else p += 2 end end end
	for _, v in G_.wrogowie do if v.typ == "i1swiad" and v.hp > 0 then if nau(v.x - w.dx, v.y - w.dy) < 0 then l += 1 else p += 1 end end end if kot_.hp > 0 then if nau(kot_.x - w.dx, kot_.y - w.dy) < 0 then l += 1 else p += 1 end end
	for s = -1, 1, 2 do
		local ile, inna = s < 0 and l or p, s < 0 and p or l local a, b = nax(s * 9.9, 0) local X, Y = ekran(w.dx + a, w.dy + b) local c = ile > inna and O.c(CZ) or O.c(ZL)
		O.krag(X, Y, 8.8, ile > inna and .16 + .1 * sin(w.t * 9) or 0, c) O.krag(X, Y, 8.2, 0, c)
		local a2, b2 = nax(s * 9.9, 4.6) local X2, Y2 = ekran(w.dx + a2, w.dy + b2) O.napis(tostring(ile), floor(X2 - O.cx), floor(Y2 - O.cy), c, 4)
	end
end
function B.duszki(dodaj, duszek, czas)
	local w = szukaj() if not w or w.stan ~= "i1lysy" then return end
	local x, y, z, rot = wedrowka(w) local f = floor(czas * 7) % 4 dodaj(duszek(`i1wedr{f}`, M.wedruje, rot, f), { x = x, y = y }, z)
end
return B
