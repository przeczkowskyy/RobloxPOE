--!native
--!optimize 2
-- Boss: THE SOUL SNATCHER. Duch odkrywca w korkowym hełmie, z monoklem, siatką na motyle i pasem pełnym słoików. Zbiera dusze jak znaczki.
-- Zwykły atak: siatka zatrzymuje się w pół drogi i wraca. Jego pomysł: poza ciałem. Kto wpadnie pod siatkę, temu dusza wyskakuje na drugi koniec areny; ciało stoi, chwieje się i trzeba do niego wrócić, zanim się przewróci. Kto zdąży, zostawia łowcę z pustą siatką.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.3 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.i1zl, PAL.i1zlc
local DU, DUC, WDJ, WD = PAL.i1duch, PAL.i1duchc, PAL.i1duszj, PAL.i1dusz
local SZ, SZC, DR, DRJ, BO, CZ = PAL.i1szn, PAL.i1sznc, PAL.i1drz, PAL.i1drzj, PAL.i1bord, PAL.i1czer
local RO, PL, WO, GR = PAL.i1roz, PAL.i1plom, PAL.i1wosk, PAL.i1gran
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end

-- ---------- wygląd ----------
-- słoik z duszkiem: k = barwa ducha, r = grubość, h = wysokość
local function sloj(o, x, y, z, r, h, k, pust) kr(o, x, y, z, r, 1, ZLC) kr(o, x, y, z + .8, r * 1.06, h, pust and DUC or WDJ) kr(o, x, y, z + .8 + h, r * .8, .8, ZLC) kr(o, x, y, z + 1.4 + h, r * .95, 1.2, k) if not pust then o:m(x, y - r * .53, z + 1.4, r * .62, .4, h * .66, k) for q = -1, 1, 2 do o:m(x + q * r * .16, y - r * .56, z + 1.4 + h * .3, r * .14, .4, h * .2, INK) end end end
-- siatka: trzon wzdłuż +z od uchwytu, na końcu obręcz i worek; wor = w którą stronę zwisa worek (kąt), peł = ktoś w środku
local function siatka(s, wor, pel)
	s:m(0, 0, -5, 1.1, 1.1, 21, DRJ) for i = 0, 2 do s:m(0, 0, -3 + i * 6, 1.5, 1.5, 1.4, SZ) end s:m(0, 0, 15.6, 1.8, 1.8, 1.8, ZL)
	local h = s:at(0, 0, 1.68) for i = 0, 11 do local a = i * pi / 6 h:m(cos(a) * 5.6, 0, 6 + sin(a) * 5.6 - .7, 1.8, 1.5, 1.8, i % 2 == 0 and ZL or ZLC) end
	local w = h:at(0, 0, .6, 0, 1, wor or 0)
	for j = 0, 3 do local r = 5 - j * 1.1 local n = 10 for i = 0, n - 1 do if (i + j) % 2 == 0 or j == 3 then local a = i * 2 * pi / n w:m(cos(a) * r, 1.2 + j * 2.4, sin(a) * r - .5, 1.7, 2.4, 1.1, j % 2 == 0 and RO or PAL.i1dia) end end end
	if pel then w:m(0, 5, -3, 5, 5, 6, DU) for q = -1, 1, 2 do w:m(q * 1.2, 2.2, 0, 1, .5, 1.6, INK) w:m(q * 1.6, 5, 3, 1.4, 1.4, 1.6, DU) end end
end
-- szpilka na motyle, wielka jak oszczep: czubek w dole
local function szpila(o, k) for i = 0, 3 do o:m(0, 0, i * 4, .7 + i * .12, .7 + i * .12, 4.1, i == 0 and PAP or PAL.i1mar) end kr(o, 0, 0, 15.6, 4.6, 1.4, k) kr(o, 0, 0, 16.8, 3.6, 2, k) o:m(-.8, -.9, 18, 1.2, 1, 1, PAP) end
-- pr = prawa łapa, le = lewa: { pochylenie (minus = do przodu), uniesienie w bok, zgięcie }; s = siatka { x, y, z, obrót, pochylenie, bok, worek }
local POZ = {
	stoi = function(f) local a = f / 4 * 2 * pi return { z = sin(a) * .8, og = a, pr = { -50, 20, -50 }, le = { -14, 16 + sin(a) * 4, -26 }, s = { -.5, .2, .66, 0, -30, -16, -20 } } end,
	leci = function(f) local a = f / 8 * 2 * pi return { z = sin(a) * 1.2, chyl = 18, bok = sin(a) * 4, og = a, dlg = 1, pr = { -60, 20, -40 }, le = { 20, 20 + cos(a) * 6, -20 }, s = { -.5, .3, .66, 0, -46, -16, -10 } } end,
	-- zamach siatką: 0 daleko z prawej … 2 na wprost … 4 daleko z lewej
	mach = function(f) local q = f - 2 return { chyl = 8, gl = -8, tul = q * -34, bok = q * 4, og = f, pr = { -86, 8, 0 }, le = { -80, 14, -10 }, s = { 0, -.7, .4, q * -14, 82, 0, -70 }, oko = "zly", ust = f ~= 2 } end,
	lapie = function(f) return f == 0 and { z = 2, chyl = -20, pr = { -165, 8, 0 }, le = { -160, 10, 0 }, s = { 0, .1, .75, 0, -34, 0, -40 }, oko = "zly", ust = true } or { z = -1, chyl = 16, gl = -14, pr = { -84, 6, 0 }, le = { -88, 6, 0 }, s = { 0, -.7, .5, 0, 74, 0, -74, f == 2 }, oko = "zly" } end,
	-- ogląda zdobycz pod światło
	trzyma = function(f) return { z = f * .5, chyl = -8, gl = -14, og = f * 2, pr = { -110, 20, -50 }, le = { -160, 20, 0 }, dlon = "sloj", s = { -.9, .1, .3, 0, 8, -10, 30 }, ust = true, oko = "wielkie" } end,
	rzuca = function(f) return f == 0 and { chyl = -16, tul = 30, pr = { -160, 24, 0 }, le = { -70, 20, 0 }, szp = true, oko = "zly", s = { .6, .3, .3, 0, -8, 24, 0 } } or { chyl = 22, tul = -26, pr = { -70, 6, 0 }, le = { 10, 30, 0 }, oko = "zly", ust = true, s = { .6, .3, .3, 0, -8, 24, 0 } } end,
	-- otwiera gablotę: wielki motyl
	gablota = function(f) return { z = 1 + f * .5, chyl = -10, pr = { -150, 46, 0 }, le = { -150, 46, 0 }, og = f * 3, ust = true, oko = "wielkie", gab = true } end,
	-- siatka spadła mu na głowę
	zdziw = function(f) return { z = -3, bok = ({ -8, 0, 8, 0 })[f + 1], gb = ({ 10, 0, -10, 0 })[f + 1], og = f, pr = { -20, 30, -90 }, le = { -20, 30, -90 }, czapka = f, oko = "kreci" } end,
	gniew = function(f) return { z = 2 + f, chyl = -10, gl = -10, og = f * 3, pr = { -165, 30, 0 }, le = { -165, 30, 0 }, s = { -.4, 0, 1.15, 0, 0, f * 50 - 25, 40 }, oko = "zly", ust = true, bl = true } end,
	-- skrada się na paluszkach, których nie ma
	skrada = function(f) local a = f / 4 * 2 * pi return { z = -2 + sin(a), chyl = 24, og = a, pr = { -120, 10, -20 }, le = { -130, 20, -10 }, s = { -.3, 0, 1, 0, -16, -8, -30 } } end,
	-- wciąga go własny słoik
	ssie = function(f) return { z = 0, bok = f * 24 - 12, wir = f, pr = { -170, 30, 0 }, le = { -170, 30, 0 }, oko = "wielkie", ust = true } end,
}
function M.lowca(rot, an, f, sk)
	local o = R.model(rot, M.SK * (sk or 1))
	local p = POZ[an](f)
	local b0 = o:at(0, 0, .7 + (p.z or 0) * .1, p.tul or 0)
	-- ogon ducha: zwęża się i faluje
	local og = p.og or 0 for i = 0, 4 do local e = i / 4 kr(b0, sin(og + i * .8) * e * 2.2, e * (p.dlg and 7 or 2.4), .8 - i * 1.7, 8.4 - i * 1.5, 2.3, i % 2 == 0 and DU or DUC) end
	local b = b0:at(0, 0, .24, 0, 1, p.chyl or 0, p.bok or 0)
	-- kurtka safari
	b:m(0, 0, 0, 8, 5.8, 8, SZ) kr(b, 0, 0, -1.4, 10, 2, SZ) kr(b, 0, 0, -1.8, 10.4, .8, SZC) b:m(0, 0, .4, 8.6, 6.4, 1.5, DR) b:m(0, -3.4, .2, 1.8, .6, 1.8, ZL)
	for q = -1, 1, 2 do b:m(q * 2.4, -3.1, 4.6, 2.8, .6, 2.2, SZC) b:m(q * 2.4, -3.4, 5.8, 2.8, .4, .7, SZ) b:m(q * 4.2, 0, 6.6, 3.2, 5, 1.6, SZC) end b:m(0, -3, 6.2, 4, .8, 1.8, CZ) b:m(0, -3.4, 5, 1.6, .6, 1.6, CZ) -- apaszka
	-- pas ze słoikami przez pierś
	for i = 0, 3 do local u = i / 3 b:at((3.4 - u * 6.6) * .1, -.34, (6.2 - u * 4.6) * .1, 0, 1, 0, 34):m(0, 0, -1, 2.8, .8, 1.8, DR) end
	for i, q in { { 1.8, 4 }, { -.6, 2.4 }, { -3, .8 } } do sloj(b, q[1], -4.2, q[2] - .8, 2, 1.7, p.bl and PAP or ({ RO, PL, WDJ })[i]) end
	local function reka(q, r)
		local a = b:at(q * .46, 0, .7, 0, 1, r[1], -q * r[2]) a:m(0, 0, -4, 2.8, 2.8, 4.6, SZ) a:m(0, 0, -4.3, 3.2, 3.2, 1.1, SZC)
		local e = a:at(0, 0, -.38, 0, 1, r[3]) e:m(0, 0, -4, 2.2, 2.2, 4, DU) e:m(0, 0, -5.4, 2.8, 2.6, 2, DU) return e
	end
	local pr, le = reka(-1, p.pr), reka(1, p.le)
	if p.dlon == "sloj" then sloj(le:at(0, 0, -.5, 0, 1, 180), 0, 0, 0, 4.4, 4, RO) end
	if p.szp then szpila(pr:at(0, -.1, -1.1, 0, 1, -76), CZ) end
	if p.s then local q = p.s siatka(b:at(q[1], q[2], q[3], q[4], 1, q[5], q[6]), q[7], q[8]) end
	-- ---------- głowa ----------
	local h = b:at(0, -.05, .86, 0, 1, p.gl or 0, p.gb or 0)
	h:m(0, 0, 0, 8.4, 6.8, 7, DU) h:m(0, 0, .8, 9.2, 6.2, 4.4, DU) for q = -1, 1, 2 do h:m(q * 3.6, -3.1, .6, 1.8, .6, 1.2, RO) end
	-- długi nos poszukiwacza i sumiaste wąsy
	h:m(0, -4, 1.8, 2, 2, 1.8, DUC) h:m(0, -5, 1.6, 1.6, 1.2, 1.4, RO) for q = -1, 1, 2 do h:at(q * .1, -.4, .14, 0, 1, 0, q * 72):m(0, 0, 0, 1.6, 1, 3.6, SZC) h:at(q * .42, -.4, .08, 0, 1, 0, q * 28):m(0, 0, 0, 1.2, .9, 2, SZC) end
	if p.ust then h:m(0, -3.5, -.4, 3, .6, 1.6, INK) h:m(0, -3.7, -.4, 1.6, .5, .6, CZ) for q = -1, 1, 2 do h:m(q * .8, -3.8, .6, .7, .4, .7, PAP) end end
	local ok = p.oko or "zwykle"
	-- lewe oko zmrużone, prawe ogromne w monoklu
	if ok == "kreci" then for q = -1, 1, 2 do h:m(q * 2, -3.6, 3, 2.6, .4, 2.6, PAP) h:m(q * 2, -3.9, 3.8, 1, .3, 1, INK) h:m(q * 2 + .8, -3.9, 4.8, 1, .3, .6, INK) h:m(q * 2 - .8, -3.9, 3.2, .6, .3, 1, INK) end
	else h:m(-2, -3.5, 3, 2, .5, ok == "wielkie" and 2.6 or 1.5, PAP) h:m(-1.9, -3.8, 3.1, 1, .4, ok == "wielkie" and 1.4 or 1, INK) h:at(-.2, -.38, ok == "zly" and .46 or .5, 0, 1, 0, ok == "zly" and 18 or -10):m(0, 0, 0, 2.6, .5, .8, SZC) end
	local w = ok == "wielkie" and 1.15 or 1
	for i = 0, 7 do local a = i * pi / 4 h:m(2.1 + cos(a) * 2 * w, -3.9, 3.5 + sin(a) * 2 * w, 1.3, .9, 1.3, ZL) end h:m(2.1, -3.7, 2.4, 3, .5, 3.2, ok == "zly" and PL or PAP) if ok ~= "kreci" then h:m(2, -4, 3, 1.5, .4, 1.8, INK) h:m(1.7, -4.2, 4.2, .6, .3, .6, PAP) end for i = 0, 2 do h:m(4.2 + i * .3, -3.4 + i * .6, 1.6 - i * 1.4, .5, .5, 1.3, ZLC) end
	-- hełm korkowy, uszy wystają przez dziurki, na wstążce przypięty motyl
	kr(h, 0, .4, 6.8, 11.6, 1.1, SZ) kr(h, 0, .4, 6.5, 10.2, .5, SZC) kr(h, 0, .4, 7.8, 9.4, 3, SZ) kr(h, 0, .4, 7.8, 9.8, 1.2, BO) kr(h, 0, .4, 10.6, 7, 1.6, SZ) kr(h, 0, .4, 12, 3.4, .9, SZ) kr(h, 0, .4, 12.8, 1.8, .9, ZL)
	for q = -1, 1, 2 do h:m(q * 3.4, .8, 10.2, 2.4, 1.8, 2.6, DU) h:m(q * 3.6, .8, 12.6, 1.3, 1.3, 1.4, DU) h:m(q * 3.4, -.2, 10.6, 1.2, .4, 1.6, RO) h:at(q * .02, -.5, .84, 0, 1, 0, q * 30):m(q * 1, 0, 0, 1.8, .4, 2, WDJ) end h:m(0, -5.3, 8.2, .6, .4, 2, INK)
	if p.czapka then local s = h:at(0, .1, 1.5, 0, 1, 0, 0) for i = 0, 11 do local a = i * pi / 6 s:m(cos(a) * 6.6, sin(a) * 6, -9 - p.czapka % 2 * .4, 1.8, 1.8, 1.4, ZL) end for j = 0, 3 do local r = 6 - j * 1.2 for i = 0, 9 do if (i + j) % 2 == 0 then local a = i * pi / 5 s:m(cos(a) * r, sin(a) * r * .9, -6.4 + j * 2.2, 1.6, 1.6, 2, j % 2 == 0 and RO or PAL.i1dia) end end end s:at(.6, 0, -.8, 0, 1, 0, 80):m(0, 0, 0, 1.2, 1.2, 16, DRJ)
		for i = 0, 2 do local a = p.czapka * pi / 2 + i * 2.1 s:m(cos(a) * 8, sin(a) * 6, 4, 1.6, 1.6, 1.6, PL) end end
	if p.gab then local g = b:at(0, -.2, 2.35, 0, 1, 10) g:m(0, 0, -4, 17, 2, 8, DRJ) g:m(0, -.8, -3, 15, 1.4, 6, WO) for q = -1, 1, 2 do g:at(0, 0, 0, 0, 1, 0, q * 6):m(q * 3.4, -1.8, -1.4, 5, .5, 4, WDJ) g:m(q * 2.6, -1.8, -2.6, 3, .5, 2, WD) end g:m(0, -2, -2.4, 1, .6, 5, INK) end
	if p.wir then for i = 0, 11 do local a = i * .8 + p.wir local r = 3 + i * .5 o:m(cos(a) * r, sin(a) * r, i * 1.6, 1.6, 1.6, 1.2, i % 2 == 0 and DU or WDJ) end end
	return R.duszek(o, { prog = .7 })
end
-- słój z duszą: f 0-3 dusza puka w szkło, z = jak bardzo popękany 0..2
function M.sloik(f, z)
	local o = R.model(35, 1.75) local d = f % 2 * .4 - .2
	kr(o, 0, 0, 0, 11, 1.4, ZLC) kr(o, d, 0, 1.2, 11.4, 9.4, WDJ) kr(o, d, 0, 10.4, 9, 1, DUC) kr(o, d, 0, 11.2, 10.4, 1.6, BO) o:m(d, 0, 12.6, 3, 3, 1, ZL)
	local g = o:at(d * .1, 0, .18 + abs(sin(f * pi / 2)) * .12) g:m(0, -5.4, 0, 5.6, .6, 5, DU) g:m(0, -5.4, 4.8, 4, .6, 1, DU) for q = -1, 1, 2 do g:m(q * 1.9, -5.4, 5.4, 1.4, .6, 1.6, DU) g:m(q * 1.3, -5.8, 2.4, 1, .4, 1.6, INK) g:m(q * 3.2, -5.8, .8 + f % 2 * 2, 1.4, .5, 1.4, PAP) end g:m(0, -5.8, .9, 1.2, .4, f % 2 == 0 and 1.2 or .6, INK)
	if z > 0 then for i = 0, z * 2 do o:at((i * 1.7 - 2.6) * .1, -.6, .5 + i % 2 * .3, 0, 1, 0, i * 50 - 60):m(0, 0, 0, .5, .4, 3.4, PAP) end end
	return R.duszek(o, { prog = .5 })
end
-- wielki motyl z gabloty: f 0..3 = jak złożone skrzydła
function M.motyl(f)
	local o = R.model(45, 2.6) local a = ({ 8, 26, 58, 26 })[f + 1]
	o:m(0, 0, 0, 1.6, 8, 1.6, INK) o:m(0, -4.4, .2, 2.2, 2, 2, INK) for q = -1, 1, 2 do
		o:at(q * .05, -.54, .16, 0, 1, -40, q * 24):m(0, 0, 0, .5, .5, 4, INK) o:m(q * .7, -5.4, .9, .7, .4, .9, PAP)
		local s = o:at(0, 0, .08, 0, 1, 0, 0):at(0, 0, 0, 0, 1, 0, -q * a) s:m(q * 5.4, -3.6, 0, 9, 7, .7, WDJ) s:m(q * 8, -5.6, 0, 5, 5, .7, WDJ) s:m(q * 4.4, 3.6, 0, 7, 6, .7, WD) s:m(q * 6.4, 5.8, 0, 4, 3.4, .7, WD) s:m(q * 7, -4.6, .6, 4, 4, .3, DU) s:m(q * 7, -4.6, .9, 2, 2, .3, INK) s:m(q * 5, 4, .6, 2.6, 2.6, .3, RO) for i = 0, 2 do s:m(q * 10.4, -7 + i * 2.6, .1, 1, 1.4, .8, PAP) end
	end
	return R.duszek(o, { prog = .5 })
end
function B.POC.i1szpila(f) local o = R.model(45, 1.5) szpila(o:at(0, 0, .3, 0, 1, 0, 8), f % 2 == 0 and CZ or RO) return R.duszek(o, { prog = .4 }) end
function B.POC.i1wolna(f) -- uwolniona dusza leci oddać łowcy głową
	local o = R.model(45, 1.7) local b = o:at(0, 0, .4) kr(b, 0, 0, 0, 5.6, 4, DU) for q = -1, 1, 2 do b:m(q * 1.7, 0, 4, 1.4, 1.4, 1.8, DU) b:m(q * 1.1, -2.9, 1.8, 1, .4, 1.4, INK) b:m(q * 3.2, -1.4, 1 + f % 2, 1.4, 1.4, 1.4, DU) end b:m(0, -2.9, .8, 1.6, .4, .8, CZ) for i = 0, 2 do b:m(sin(f + i) * 1.2, 2.4 + i * 1.8, 1 + i * .4, 3 - i * .8, 1.8, 2.2 - i * .5, DUC) end
	return R.duszek(o, { prog = .4 })
end
-- słój, który zabiera łowcę: e 0 = otwarty, 1 = zakręcony, z podpisem
function M.wielki(e)
	local o = R.model(35, 2.4) kr(o, 0, 0, 0, 13, 1.4, ZLC) kr(o, 0, 0, 1.2, 13.4, 11, WDJ) kr(o, 0, 0, 12, 10.6, 1, DUC)
	if e == 1 then kr(o, 0, 0, 13, 12, 1.8, BO) o:m(0, 0, 14.6, 3, 3, 1, ZL) o:m(0, -6.6, 1.8, 6.4, .5, 5.6, DU) o:m(0, -6.8, 6.8, 9, .8, 1, SZ) o:m(0, -6.8, 7.6, 6.4, .8, 1.8, SZ) for q = -1, 1, 2 do o:m(q * 1.4, -7, 4.2, 1.4, .4, 1.8, INK) end o:m(0, -7, 2.8, 2, .4, .7, INK) o:m(0, -7.4, -.4, 6, .5, 2, WO) o:m(0, -7.7, .2, 4, .3, .6, INK)
	else for i = 0, 4 do kr(o, sin(i) * .8, 0, 13 + i * 1.4, 4 + i * 1.2, .8, i % 2 == 0 and DU or WDJ) end o:m(8, -5, 0, 8, 7, 1.4, BO) end
	return R.duszek(o, { prog = .5 })
end
B.M = M

-- ---------- lista ----------
B.T = {
	i1lowca = { n = "THE SOUL SNATCHER", hp = 262000, bije = 3.9, exp = 330, zl = { 950, 1250 }, r = 1.6, wys = 5, pas = 7.4, prog = 40, hoj = 6, od = 40, odr = 0, panc = 15, zyw = 30, boss = true, dud = true, kol = { DU, DUC, SZ, RO, ZL } },
	i1sloj = { n = "SOUL JAR", hp = 1050, exp = 10, zl = { 2, 5 }, r = 1, wys = 2.2, pas = 3.2, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, kol = { WDJ, DU, PAP } },
}
B.STANY = { "i1siatka", "i1lapie", "i1goni", "i1sloje", "i1motyle", "i1szpilki", "i1zdziw", "i1gniewl", "i1skrada", "i1ssie" }
local DUSZ, SZKL, CIAL = { DU, WDJ, PAP }, { WDJ, PAP, DUC }, 6 -- CIAL = ile sekund ciało ustoi bez duszy
local SILA = { 1, 1.1, 1.2 }
local G_, Be_, kot_, N_ = nil, nil, nil, nil
local PRO = 2.37 -- promień siatki; po nim każdy gracz poznaje, że to ona spada
function B.start(N, RU)
	local G, Be, kot, obrot, los, sypnij, poc = N.G, N.Be, N.kot, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_, kot_ = G, Be, N, kot
	local cRO, cWD, cPA = O.c(RO), O.c(WDJ), O.c(PAP)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.odp = odp or ({ .5, .35, .22 })[w.fazaB or 1] end
	local function wArenie(w, x, y, r) return (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < r * r end
	local S = {}

	-- NET SWING: siatka zagarnia połowę pola, zatrzymuje się przed nosem i wraca albo leci dalej
	function S.i1siatka(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.po = true, 0, los(0, 1) < .5 and 2 or -2 q.t0 = nil end
		if not q.t0 then obrot(w, G.cel(w, dx, dy), 500 * dt) if d > 5 and w.t < 1 then N.gonKota(w, dx, dy, 9, dt) return end q.t0 = w.t q.nast = w.t w.rot = G.cel(w, dx, dy) end
		local n = fa + 1
		if q.ile < n and w.t >= q.nast then
			q.ile += 1 q.z = q.po q.cT = w.t
			-- 1. dolatuje do środka, 2. zatrzymana wraca na swoją stronę albo rusza dalej
			local str if q.po ~= 0 then str = q.po > 0 and 1 or -1 q.po = 0 else str = los(0, 1) < .5 and 1 or -1 q.po = str * 2 end
			q.cz = q.ile == 1 and .6 or fa == 3 and .36 or .42
			G.dzwiek("rzut", .7, .6 + q.ile * .1)
			Be.stozek(w.x, w.y, w.rot - str * 48, 47, 7, q.cz, sila(w, 21, 27), w, function(X, Y) G.wstrzas(2) G.dzwiek("g_lopot", .9, 1.1) for i = -1, 1 do local a, b = G.kier(w.rot - str * (48 + i * 26)) sypnij(X + a * 5, Y + b * 5, .8, 4, DUSZ, 5) end end, { kolor = cRO })
			q.nast = w.t + q.cz + (q.ile == 1 and .2 or .1)
			if q.ile == 2 and d > 3 then local a, b = G.kier(w.rot) G.rusz(w, a * .6, b * .6) end
		end
		-- pęd siatki wyrywa z niej to, co w niej siedziało: na koniec trzy duszki lecą przed siebie
		if q.ile >= n and w.t > q.nast then
			for i = -1, 1 do local a, b = G.kier(w.rot + i * (fa == 1 and 30 or 24)) table.insert(poc, { typ = "i1wolna", x = w.x + a * 2, y = w.y + b * 2, z = .5, vx = a * 10.5, vy = b * 10.5, t = 0, dl = 1.35, dmg = sila(w, 15, 19), kto = w, r = .8, goni = fa > 1 and 40 or nil }) end
			wolny(w)
		end
	end
	-- CATCH: siatka spada z góry; kto nie odskoczy, wyskakuje z ciała (resztę liczy u siebie każdy gracz: B.krok)
	function S.i1lapie(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.nast, q.cial = true, 0, .3, nil G.dzwiek("g_smiechM", .7, 1.1) end
		q.kx, q.ky = w.x + dx, w.y + dy
		if w.t < q.nast - .05 or q.ile == 0 then obrot(w, G.cel(w, dx, dy), 500 * dt) if d > 5.4 then N.gonKota(w, dx, dy, 10, dt) end end
		if q.ile < fa and w.t > q.nast then
			q.ile += 1 q.lT = w.t local X, Y = G.za(w, .4) if not wArenie(w, X, Y, 18) or G.zajete(X, Y) then X, Y = q.kx, q.ky end
			w.rot = G.kat(X - w.x, Y - w.y) q.lapT = w.t + .8 G.dzwiek("zryw", .7, .7)
			Be.strefa(X, Y, PRO, .8, 0, w, function(a, b)
				G.wstrzas(4) G.dzwiek("g_lopot", 1.1, .8) sypnij(a, b, 2, 14, DUSZ, 6)
				if w.hp > 0 and w.stan == "i1lapie" and (q.kx - a) ^ 2 + (q.ky - b) ^ 2 < (PRO + .3) ^ 2 and not ((q.kx - kot.x) ^ 2 + (q.ky - kot.y) ^ 2 < .5 and (kot.anim == "zryw" or kot.niet > 0)) then q.cial = { a, b } end
			end, cRO)
			q.nast = w.t + 1
		end
		if q.cial and w.t > (q.lapT or 0) + .1 then q.dal = false stan(w, "i1goni") q.sw = 1.3 return end
		if q.ile >= fa and w.t > q.nast + .5 then wolny(w, .5) end
	end
	-- chwali się zdobyczą i goni duszę, która chce wrócić do ciała
	function S.i1goni(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum = true G.dzwiek("g_smiechK", 1, .7) end
		local X, Y = w.x + dx, w.y + dy
		local r2 = (X - q.cial[1]) ^ 2 + (Y - q.cial[2]) ^ 2
		if r2 > 16 then q.dal = true elseif q.dal and r2 < 3.4 then stan(w, "i1zdziw") return end
		obrot(w, G.cel(w, dx, dy), 300 * dt) q.lT = q.lT or 0
		if w.t > 1 then
			if d > 3 and (q.swT or 9) > .7 then N.gonKota(w, dx, dy, 3.6 + fa * .4, dt) end
			q.sw -= dt q.swT = (q.swT or 9) + dt
			if q.sw < 0 then q.sw, q.swT = 1.7 - fa * .15, 0 local a, b = G.za(w, .3) Be.strefa(a, b, 1.9, .75, sila(w, 15, 20), w, function(e, f) G.dzwiek("g_lopot", .8, 1.1) sypnij(e, f, 1.4, 8, DUSZ, 5) end, cRO) end
		end
		if w.t > CIAL + 1 then wolny(w, .6) end
	end
	-- pusta siatka: stoi zdumiony z siatką na głowie
	function S.i1zdziw(w, dt, dx, dy, d, q) w.kx, w.ky = 0, 0 if not w.bum then w.bum = true G.dzwiek("g_smiechK", .6, .5) G.dzwiek("g_p4spr", .8, .8) end if w.t > 3.6 then wolny(w, .4) end end
	-- SOUL JARS: trzy słoje z duszami. Rozbite w porę oddają łowcy głową, nierozbite wypija
	function S.i1sloje(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if not w.bum then
			w.bum, q.sl, q.wyp = true, {}, 0 G.dzwiek("g_p4brzdek", 1, .8)
			local a0 = los(0, 6.28) for i = 0, 2 do local v = N.przywolaj(w, 1, "i1sloj") if v then local X, Y for pr = 0, 9 do local a = a0 + i * 2.094 + pr * .4 X, Y = w.dx + cos(a) * 9.5, w.dy + sin(a) * 9.5 if not G.zajete(X, Y) then break end end v.x, v.y, v.dx, v.dy, v.zly, v.t = X, Y, X, Y, true, 0 sypnij(X, Y, 1, 10, SZKL, 6) table.insert(q.sl, v) end end
		end
		if w.t > 1.1 then wolny(w, .3) end
	end
	-- GIANT PINS: szpilki spadają jedna po drugiej za kotkiem, potem między nimi napina się nitka
	function S.i1szpilki(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.p = true, 0, {} end
		obrot(w, G.cel(w, dx, dy), 400 * dt)
		local n, co = 4 + fa, .38 - fa * .02
		if q.ile < n and w.t > .35 + q.ile * co then
			q.ile += 1 q.rz = w.t local X, Y = G.za(w, .3) if G.zajete(X, Y) then X, Y = w.x + dx, w.y + dy end
			local l = q.p[#q.p] if l and (X - l[1]) ^ 2 + (Y - l[2]) ^ 2 < 7 then local a = los(0, 6.28) for i = 0, 7 do local x, y = l[1] + cos(a + i * .8) * 3.6, l[2] + sin(a + i * .8) * 3.6 if not G.zajete(x, y) and wArenie(w, x, y, 18) then X, Y = x, y break end end end
			table.insert(q.p, { X, Y }) local st = .35 + n * co + 1.15 - w.t local nr = q.ile
			G.dzwiek("rzut", .5, 1.2)
			Be.strefa(X, Y, 1.4, .62, sila(w, 17, 22), w, function(a, b) G.dzwiek("g_p4klik", .9, .8) G.wstrzas(2) sypnij(a, b, .8, 8, SZKL, 6) table.insert(poc, { typ = "i1szpila", x = a, y = b, z = 0, t = 0, dl = st, stoi = true, kto = w, fr = function() return nr % 2 end }) end, cRO)
		end
		if q.ile >= n and not q.nit and w.t > .35 + n * co + .35 then
			q.nit = true G.dzwiek("g_p2lina", .9, 1.3)
			for i = 1, #q.p - 1 do local a, b = q.p[i], q.p[i + 1] Be.pas(a[1], a[2], G.kat(b[1] - a[1], b[2] - a[2]), sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2), .7, .75, sila(w, 19, 24), w, function() if i == 1 then G.dzwiek("g_p2lina", 1, .8) G.wstrzas(3) end sypnij((a[1] + b[1]) / 2, (a[2] + b[2]) / 2, 1.6, 10, { RO, PAP }, 6) end, { kolor = cRO }) end
		end
		if q.nit and w.t > .35 + n * co + 1.5 then q.nit = nil wolny(w, .6) end
	end
	-- BUTTERFLY PRESS: cień wielkiego motyla: najpierw biją skrzydła (bezpiecznie przy tułowiu), potem się składają (bezpiecznie na boku)
	function S.i1motyle(w, dt, dx, dy, d, q, fa)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_skrzydelka", 1.2, .5) end
		local n, co = fa == 3 and 3 or 2, 1.85
		if q.ile < n and w.t > .5 + q.ile * co then
			q.ile += 1 local X, Y = w.x + dx, w.y + dy q.mx, q.my = X, Y local a = q.ile % 2 == 1 and 0 or 45 local ux, uy = G.kier(a + 90) local vx, vy = G.kier(a)
			G.dzwiek("g_skrzydelka", 1, .7)
			for s = -1, 1, 2 do for k, z in { { 4, 2.5, 3.1 }, { 3.7, -2.7, 2.7 } } do Be.strefa(X + ux * s * z[1] + vx * z[2], Y + uy * s * z[1] + vy * z[2], z[3], .95, sila(w, 20, 25), w, function(e, f) if s == 1 and k == 1 then G.wstrzas(4) G.dzwiek("g_lopot", 1.2, .6) end sypnij(e, f, 2, 9, DUSZ, 7) end, cWD) end end
			Be.pas(X - vx * 6.4, Y - vy * 6.4, a, 12.8, 1.7, 1.72, sila(w, 24, 30), w, function() G.wstrzas(5) G.dzwiek("g_p5klap", 1.2, .7) sypnij(X, Y, 2.4, 20, DUSZ, 8) end, { kolor = cRO })
			table.insert(poc, { typ = "i1motyl", x = X, y = Y, z = 3.4, t = 0, dl = 1.75, stoi = true, kto = w, fr = function(p) return (a == 0 and 0 or 4) + (p.t < .85 and floor(p.t * 7) % 2 or p.t < 1.05 and 2 or p.t < 1.5 and 0 or 2) end })
		end
		if w.t > .5 + n * co then wolny(w, .7) end
	end
	-- nowa faza: potrząsa siatką, słoiki na pasie świecą
	function S.i1gniewl(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, q.cial = true, true, 0, 1, 0, nil for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 3 and w.t > .2 + q.ile * .42 then q.ile += 1 G.dzwiek("g_smiechK", 1, .9 - q.ile * .12) G.wstrzas(3 + q.ile) G.krag(w.x, w.y, 4 + q.ile * 3.2, .5, cRO) sypnij(w.x, w.y, 3 + q.ile, 24, DUSZ, 9) end
		if w.t > 1.6 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i1lapie", "i1szpilki", "i1sloje" }, { "i1motyle", "i1lapie", "i1szpilki", "i1sloje" }, { "i1lapie", "i1motyle", "i1sloje", "i1szpilki" } }
	local function sloje(w, dt, q)
		if not q.sl then return end
		local wol = 0
		for i = #q.sl, 1, -1 do local v = q.sl[i]
			if v.hp <= 0 or v.umar then
				table.remove(q.sl, i) q.wolne = (q.wolne or 0) + 1 G.dzwiek("g_p4szklo", 1.1, 1) G.dzwiek("g_smiechK", .6, 1.6) sypnij(v.x, v.y, 1.2, 22, SZKL, 8)
				local x, y = w.x - v.x, w.y - v.y local l = max(.5, sqrt(x * x + y * y)) table.insert(poc, { typ = "i1wolna", x = v.x, y = v.y, z = 1, vx = x / l * 13, vy = y / l * 13, t = 0, dl = l / 13, stoi = true, fr = function(p) return floor(p.t * 10) % 4 end })
				table.insert(q.kto or (function() q.kto = {} return q.kto end)(), l / 13)
			end
		end
		if q.kto then for i = #q.kto, 1, -1 do q.kto[i] -= dt if q.kto[i] <= 0 then table.remove(q.kto, i) if w.hp > 0 and not w.pod then w.hp = max(w.mhp * .02, w.hp - w.mhp * .022) sypnij(w.x, w.y, 1.6, 20, DUSZ, 8) G.dzwiek("wielkie", .7, 1.4) G.wstrzas(4) if q.wolne >= 3 then q.wolne = 0 if not S[w.stan] or w.stan ~= "i1gniewl" then stan(w, "i1zdziw") end end end end end end
		if #q.sl == 0 and (not q.kto or #q.kto == 0) then q.sl, q.wolne = nil, 0 return end
		-- wypija, co zostało
		q.slT = (q.slT or 0) + dt
		if q.slT > 12 then
			for _, v in q.sl do if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, 1, 14, DUSZ, 6) end
			w.hp = min(w.mhp, w.hp + #q.sl * w.mhp * .015) G.krag(w.x, w.y, 4, .5, cWD) G.dzwiek("g_p2chlup", 1, .7) q.sl, q.wolne = nil, 0
		end
	end
	function RU.i1lowca(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.35 + sin(G.czas() * 2) * .2 - w.z) * min(1, dt * 5)
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i1gniewl" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i1gniewl") return end
		if q.sl then sloje(w, dt, q) else q.slT = 0 end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4.4 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i1siatka") return end
		local l = POPIS[fa] for _ = 1, #l do q.sp += 1 local s = l[(q.sp - 1) % #l + 1] if s ~= "i1sloje" or not q.sl then stan(w, s) return end end
		stan(w, "i1siatka")
	end
	-- słój: dusza w środku kicha ze złości i co jakiś czas wypluwa bańkę zimna w kotka
	function RU.i1sloj(w, dt, dx, dy, d)
		w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi" if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		w.odl = (w.odl or los(1, 2)) - dt if w.odl < 0 then w.odl = los(2, 2.8) G.dzwiek("g_p5kaszel", .4, 1.7) local l = max(.5, sqrt(dx * dx + dy * dy)) table.insert(poc, { typ = "i1dusza", x = w.x + dx / l, y = w.y + dy / l, z = .9, vx = dx / l * 9, vy = dy / l * 9, t = 0, dl = 1.7, dmg = N.sila(w, 13, 17), kto = w.pan, r = .75, goni = 35 }) end
	end
end

-- ---------- poza ciałem: każdy gracz liczy to dla swojego kotka ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i1lowca" then return w end end return nil end
local du, st_ = nil, nil
local function nap(t, k) pcall(function() require(script.Parent.Kampania).napis(t, k) end) end
local function ban(a, b, k) pcall(function() require(script.Parent.Kampania).baner(a, b, k) end) end
-- obrazki pustego ciała: kotek w tym, co miał na sobie, coraz mocniej przechylony
local function cialo()
	local ok, l = pcall(function()
		local K, Po = require(script.Parent.Kotek), require(script.Parent.Postac) local r = {}
		for i = 0, 4 do local p = table.clone(kot_.st.p) p.noga, p.nogaR, p.poch, p.pel, p.pelb, p.skr, p.spin, p.rol, p.pada, p.czyta, p.z, p.b = 0, nil, 0, 0, 0, 0, 0, nil, nil, nil, 0, 0 p.bok = (i - 2) * 11 r[i] = K.rysuj({ p = p, s = {} }, 45, Po.wyglad) end return r
	end)
	return ok and l or nil
end
local function wroc() if du then du = nil kot_.zz = 0 end end
function B.krok(dt)
	local w = szukaj()
	local zywy = w and w.hp > 0 and not w.czeka
	local s = zywy and w.stan or nil
	if s ~= st_ then st_ = s if s == "i1zdziw" then nap("WHERE DID IT GO?", O.c(PL)) elseif s == "i1sloje" then nap("BREAK THE JARS!", O.c(WDJ)) end end
	if not du then
		if not zywy or kot_.hp <= 0 or kot_.scena then return end
		for _, q in Be_.strefy do
			if q.kto == w and abs(q.ro - PRO) < .01 and not q.byl and q.t >= q.dl - dt * 1.6 then
				q.byl = true
				if kot_.niet <= 0 and kot_.anim ~= "zryw" and (kot_.x - q.x) ^ 2 + (kot_.y - q.y) ^ 2 < (PRO + .3) ^ 2 then
					-- w bok od łowcy, na tę stronę, gdzie jest więcej miejsca
					local a, bx, by, naj = math.atan2(kot_.y - w.y, kot_.x - w.x), kot_.x, kot_.y, 1e9
					for _, r in { 1.57, -1.57, 1.1, -1.1, 2, -2, .5, -.5, 2.7 } do local X, Y = kot_.x + cos(a + r) * 10, kot_.y + sin(a + r) * 10 local k = sqrt((X - w.dx) ^ 2 + (Y - w.dy) ^ 2) + abs(abs(r) - 1.57) * 6 if k < naj and k < 24 and not G_.zajete(X, Y) and (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 < 290 then bx, by, naj = X, Y, k end end
					du = { t = 0, X = kot_.x, Y = kot_.y, bx = bx, by = by, ob = cialo() } G_.dzwiek("g_wdech", 1.2, 1.3) G_.dzwiek("g_upior", .8, 1.5) N_.sypnij(kot_.x, kot_.y, 1, 20, DUSZ, 8)
					ban("OUT OF BODY!", "run back before it tips over", O.c(WDJ))
				end
			end
		end
		return
	end
	du.t += dt
	if not zywy or kot_.hp <= 0 or kot_.scena then wroc() return end
	if du.t < .5 then
		local e = 1 - (1 - du.t / .5) ^ 2 kot_.x, kot_.y, kot_.vx, kot_.vy = du.X + (du.bx - du.X) * e, du.Y + (du.by - du.Y) * e, 0, 0 kot_.zz = .6 + sin(e * pi) * 3 kot_.niet = max(kot_.niet, .3)
	else
		kot_.zz = .6 + sin(du.t * 5) * .15
		local d2 = (kot_.x - du.X) ^ 2 + (kot_.y - du.Y) ^ 2
		if d2 < 2 then -- zdążył
			kot_.x, kot_.y = du.X, du.Y kot_.niet = max(kot_.niet, .8) G_.krag(du.X, du.Y, 3.4, .4, O.c(WDJ)) G_.dzwiek("poziom", .5, 1.4) N_.sypnij(du.X, du.Y, 1.2, 26, DUSZ, 8) nap("BACK IN BODY!", O.c(WDJ)) wroc()
		elseif du.t > CIAL then
			kot_.x, kot_.y = du.X, du.Y N_.sypnij(du.X, du.Y, 1.2, 16, DUSZ, 6) G_.dzwiek("cialo", 1.2, .8) nap("TIMBER!", O.c(CZ)) wroc() kot_.niet = 0 G_.boli(N_.sila(w, 34, 42), 0, 0, 0, w)
		end
	end
end
function B.czysc() wroc() st_ = nil end
B.gdzie = function() return du end

-- ---------- scenki ----------
-- Skrada się za motylem, macha i nie trafia. Motyl siada mu na hełmie. Wtedy zauważa coś lepszego.
B.SCENKI.i1lowca = { dl = 5.2, im = 3.3, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol = 1, nil
	if t < 2 then
		local e = t / 2 w.stan, w.t, w.rot, w.z = "i1skrada", t, 135, .3 w.x, w.y = w.dx - (1 - e) * 8, w.dy - (1 - e) * 8 if N.raz("s" .. floor(t / .4)) then G.dzwiek("g_kroki", .4, 1.6) end
	elseif t < 2.7 then w.x, w.y, w.rot, w.stan, w.t = w.dx, w.dy, 135, "i1lapie", t - 2 < .35 and .1 or 9 if t > 2.35 and N.raz("lap") then G.dzwiek("g_lopot", 1.1, .8) G.wstrzas(3) N.pyl(w.x + 2, w.y + 2, 2, 14, DUSZ, 6, 2) end
	elseif t < 3.6 then w.stan, w.t, w.rot = "stoi", t, 135 - min(1, (t - 2.7) / .5) * 90 if N.raz("hm") then G.dzwiek("g_smiechM", .7, 1.2) end
	elseif t < 4.6 then w.rot = 45 N.ryk(w, "ryk", 1.1) if N.raz("ha") then G.dzwiek("g_smiechK", 1.1, .7) G.wstrzas(5) N.pyl(w.x, w.y, 4, 34, DUSZ, 9, 3) end
	else w.stan, w.t = "stoi", t end
end }
-- Ostatni słoik spada mu z pasa, otwiera się i wciąga właściciela. Wieczko, etykieta, koniec.
B.SMIERC = { i1lowca = { dl = 4.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.pod = nil w.x, w.y = w.sx, w.sy
	if t < 1 then w.stan, w.t, w.rot, w.z = "i1zdziw", t, 45, .3 if N.raz("br") then G.dzwiek("g_p4brzdek", 1.1, .9) end
	elseif t < 2.6 then w.stan, w.t, w.rot, w.z = "i1ssie", t - 1, (t - 1) * 700, .6 if N.raz("wc" .. floor(t / .2)) then G.dzwiek("g_p5wdech", .6, 1 + t * .2) N.pyl(w.x, w.y, 2.6, 7, DUSZ, 6, 2) end
	else w.stan, w.t, w.z = "i1ssie", t - 1, 0 if N.raz("kl") then G.dzwiek("puszka", 1.3, .8) G.wstrzas(4) N.pyl(w.x, w.y, 2, 24, SZKL, 7, 2) end if t > 3.4 and N.raz("puk" .. floor(t / .45)) then G.dzwiek("g_p4klik", .8, 1.2) end if t > 4 then w.gl = min(1, (t - 4) / .5) end end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "leci", floor(czas * 9) % 8
	elseif st == "i1siatka" then
		if not q or not q.cT or t < q.cT then return q and "leci" or "mach", q and floor(czas * 9) % 8 or floor(czas * 4) % 5 end
		local e = min(1, max(0, (t - q.cT - q.cz + .1) / .12)) return "mach", floor(2.5 + (q.z + (q.po - q.z) * e))
	elseif st == "i1lapie" then local e = q and q.lapT and t - q.lapT or -1 if t == 9 then return "lapie", 1 end return "lapie", e > -.12 and e < .45 and (q.cial and 2 or 1) or 0
	elseif st == "i1goni" then if t < 1 then return "trzyma", floor(czas * 6) % 2 end local e = q and q.swT or 9 return e < .6 and "lapie" or "leci", e < .6 and 0 or floor(czas * 9) % 8
	elseif st == "i1sloje" then return "trzyma", floor(czas * 6) % 2
	elseif st == "i1motyle" then return "gablota", floor(czas * 5) % 2
	elseif st == "i1szpilki" then return "rzuca", q and q.rz and t - q.rz < .2 and 1 or 0
	elseif st == "i1zdziw" or st == "oglusz" then return "zdziw", floor(czas * 6) % 4
	elseif st == "i1gniewl" or st == "ryczy" then return "gniew", floor(czas * 9) % 2
	elseif st == "i1skrada" then return "skrada", floor(czas * 7) % 4 end
	return "stoi", floor(czas * 4) % 4
end
local OSIEM = { trzyma = true, gablota = true, zdziw = true, gniew = true, skrada = true }
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i1sloj" then local z = w.hp < w.mhp * .35 and 2 or w.hp < w.mhp * .7 and 1 or 0 local f = floor(czas * 6 + w.dx) % 4 return duszek(`i1sloj{f}{z}`, M.sloik, f, z) end
	if w.stan == "i1ssie" then
		if w.t > 1.6 then return duszek("i1wielki1", M.wielki, 1) end
		local e = floor(w.t / .2) return duszek(`i1ssie{r}{e}`, M.lowca, r * 22.5, "ssie", e % 2, max(.3, 1 - e * .1))
	end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i1lo{an}{r}/{f}`, M.lowca, r * 22.5, an, f)
end
-- motyl leży na wprost albo na ukos (f > 3)
function B.POC.i1motyl(f) return M.motyl(f % 4) end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, leci = 8, mach = 5, lapie = 3, rzuca = 2 } do for f = 0, n - 1 do d(`i1lo{an}{r}/{f}`, M.lowca, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { trzyma = 2, gablota = 2, zdziw = 4, gniew = 2 } do for f = 0, n - 1 do d(`i1lo{an}{r}/{f}`, M.lowca, r * 22.5, an, f) end end end
	end
	for f = 0, 3 do d(`i1loskrada6/{f}`, M.lowca, 135, "skrada", f) for z = 0, 2 do d(`i1sloj{f}{z}`, M.sloik, f, z) end end d("i1wielki1", M.wielki, 1)
end
function B.podloga(ekran)
	if not du then return end
	-- pod ciałem krąg z czasem, od duszy nitka w stronę ciała
	local X, Y = ekran(du.X, du.Y) local z = max(0, 1 - du.t / CIAL) local c = O.c(z < .35 and floor(du.t * 6) % 2 == 0 and CZ or WDJ)
	O.krag(X, Y, 2.3, 0, c) O.krag(X, Y, .4 + 1.9 * z, .5, c)
	if du.t > .5 then local dx, dy = du.X - kot_.x, du.Y - kot_.y local l = sqrt(dx * dx + dy * dy) for i = 1, floor(l / 1.4) do local e = (i - du.t * 2 % 1) * 1.4 if e > 1 and e < l - 1 then local a, b = ekran(kot_.x + dx / l * e, kot_.y + dy / l * e) O.krag(a, b, .22, 1, O.c(DU)) end end end
end
local function nimb(f) local o = R.model(45, 1) for i = 0, 2 do local a = i * 2.1 + f * .52 local x, y = cos(a) * 3.6, sin(a) * 3.6 o:m(x, y, 0, 1.2, 1.2, 1.8, i == 0 and PAP or PL) o:m(x, y, .5, 2.2, 2.2, .7, i == 0 and PAP or PL) end return R.duszek(o, { prog = .8 }) end
local function smuga(f) local o = R.model(45, 1) kr(o, 0, 0, 0, 3.4 - f * .8, 2.6 - f * .6, f % 2 == 0 and DU or WDJ) return R.duszek(o, { prog = .8 }) end
function B.duszki(dodaj, duszek, czas)
	if not du then return end
	local z = max(0, 1 - du.t / CIAL) local moc = (1 - z) * 2 + .3
	local i = floor(2.5 + sin(du.t * (5 + (1 - z) * 6)) * min(2, moc)) if du.ob then dodaj(du.ob[max(0, min(4, i))], { x = du.X, y = du.Y }, 0) end
	dodaj(duszek("i1nimb" .. floor(czas * 6) % 4, nimb, floor(czas * 6) % 4), { x = kot_.x, y = kot_.y }, kot_.zz + 2.9)
	for k = 0, 3 do local a = czas * 5 - k * .8 dodaj(duszek("i1smuga" .. k, smuga, k), { x = kot_.x + cos(a) * .8, y = kot_.y + sin(a) * .8 }, max(0, kot_.zz - .3 - k * .1)) end
end
return B
