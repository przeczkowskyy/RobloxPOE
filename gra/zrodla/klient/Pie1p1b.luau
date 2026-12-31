--!native
--!optimize 2
-- Boss: PURRON THE FERRYMAN. Przewoźnik w kapturze, z wiosłem dłuższym od siebie i latarnią na wędzisku, jak u ryby z głębin.
-- Zwykły atak: wiosło zagarnia od boku, a za nim idzie ściągnięta woda. Jego pomysł: zapłać za przewóz. Wyciąga łapę i dzwoni; trzeba zebrać trzy monety i mu je przynieść, zanim dzwonek umilknie. Zapłacony siada i liczy (chwila na bicie), niezapłacony wzywa rzekę.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.35 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZLC = PAL.tusz, PAL.papier, PAL.i1zl, PAL.i1zlc
local GR, GRJ, DR, DRJ, WO, WOC = PAL.i1gran, PAL.i1granj, PAL.i1drz, PAL.i1drzj, PAL.i1wosk, PAL.i1woskc
local WD, WDJ, WDC, DU, DUC, AT = PAL.i1dusz, PAL.i1duszj, PAL.i1duszc, PAL.i1duch, PAL.i1duchc, PAL.i1atr
local BO, CZ, PL = PAL.i1bord, PAL.i1czer, PAL.i1plom
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end

-- ---------- wygląd ----------
local function moneta(o, x, y, z, r, k, kc) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], 1.4, r * q[2], k) o:m(x, y - .3, z - q[2] * r * .38, r * q[1] * .76, 1.4, r * q[2] * .76, kc) end end
-- łódź: dziób z kocią głową patrzy na -y; y0 = przesunięcie wzdłuż
local function lodka(o, y0, z)
	for i = -5, 5 do
		local q = abs(i) / 5 local w, u = 9 * (1 - q * q * .7), q * q * 3.4 local y = y0 + i * 2.6
		o:m(0, y, z + u, w * .8, 2.7, 1.2, DR) for s = -1, 1, 2 do o:m(s * w * .48, y, z + u + .8, 1.1, 2.7, 3.4, i % 2 == 0 and GRJ or GR) o:m(s * w * .52, y, z + u + 3.8, 1, 2.8, .8, ZL) end
	end
	local h = o:at(0, (y0 - 13.6) * .1, (z + 4) * .1, 0, 1, 10) h:m(0, 0, 0, 2.2, 2.2, 6, DR) h:m(0, -1, 5, 4.4, 4.6, 4, GR) for s = -1, 1, 2 do h:m(s * 1.5, -.4, 8.8, 1.4, 1.4, 2, GR) h:m(s * 1.1, -3.4, 6.4, 1, .5, 1.6, WDJ) end h:m(0, -3.6, 5.4, .9, .6, .7, PAL.i1roz) h:m(0, 0, 3, 3, 3, .8, ZL)
	o:m(0, y0 + 13.4, z + 3.4, 1.6, 1.6, 7, DR) o:m(0, y0 + 13, z + 9.6, 1.4, 2.4, 1.4, ZL) for _, q in { -5, 4 } do o:m(0, y0 + q, z + 2.6, 6.6, 1.8, .8, DRJ) end
end
-- wiosło: trzon wzdłuż z, pióro na dole
local function wioslo(w, mok) w:m(0, 0, -11, 1.1, 1.1, 27, DRJ) for _, z in { -2, 7 } do w:m(0, 0, z, 1.5, 1.5, 1.6, PAL.i1szn) end w:m(0, 0, 15.4, 2, 2, 1.6, ZL) w:m(0, 0, -13, 2.8, .9, 3, DR) w:m(0, 0, -19, 4, .9, 7, DR) w:m(0, 0, -20.4, 3, .9, 1.6, mok and WDJ or WDC) w:m(0, -.3, -18, 1.8, .9, 4.6, mok and WD or DRJ) end
-- pr = prawa łapa, le = lewa: { pochylenie (minus = do przodu), uniesienie w bok, zgięcie }
-- w = wiosło { x, y, z, obrót, pochylenie, bok } w klockach od pasa, brak = nie trzyma
local STO = { pr = { -34, 22, -40 }, le = { -10, 16, -30 }, w = { -.86, -.34, .5, 0, 2, -3 } }
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .6, pr = { -34 - s * 3, 22, -40 }, le = { -10, 16 + s * 4, -30 }, w = STO.w, lat = s * 6 - 3 } end,
	-- odpycha się wiosłem jak na łodzi
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { z = abs(cos(a)) * .8, chyl = 7, bok = s * 3, pr = { -50 + s * 22, 20, -30 }, le = { -40 + s * 26, 10, -44 }, w = { -.66, -.5 + s * .1, .4, 0, -16 + s * 22, -2 }, lat = -s * 12 } end,
	-- zagarnia: 0 zamach, 1 w połowie, 2 już po drugiej stronie; kier 1 albo -1
	zagarL = function(f) return { chyl = ({ -6, 10, 14 })[f + 1], gb = ({ 24, 0, -20 })[f + 1], tul = ({ 34, 0, -34 })[f + 1], z = -f * .4, pr = { -80, 10, -14 }, le = { -84, 6, -10 }, w = { 0, -.5, .56, ({ 96, 0, -92 })[f + 1], -78, 0 }, oko = "zly", mok = f > 0, lat = ({ 14, 0, -16 })[f + 1], ust = f > 0 } end,
	zagarP = function(f) return { chyl = ({ -6, 10, 14 })[f + 1], gb = ({ -24, 0, 20 })[f + 1], tul = ({ -34, 0, 34 })[f + 1], z = -f * .4, pr = { -84, 6, -10 }, le = { -80, 10, -14 }, w = { 0, -.5, .56, ({ -96, 0, 92 })[f + 1], -78, 0 }, oko = "zly", mok = f > 0, lat = ({ -14, 0, 16 })[f + 1], ust = f > 0 } end,
	-- wyciąga łapę po zapłatę, w drugiej dzwonek
	prosi = function(f) return { chyl = 10, gl = -4 + f * 4, z = f * .3, le = { -86, 4, 0 }, dlon = true, pr = { -112, 26, -20 }, dzw = f * 30 - 15, w = { .9, .5, .7, 0, 0, 8 }, oko = "skap", lat = f * 6 - 3 } end,
	-- siedzi i liczy
	liczy = function(f) return { sied = true, chyl = 12, gl = 12, z = -5.6, pr = { -64 - f % 2 * 16, 4, -40 }, le = { -64 - (f + 1) % 2 * 16, 4, -40 }, mon = f, oko = "monety", lat = f * 3 } end,
	tyka = function(f) return f == 0 and { chyl = 20, z = -2, pr = { -70, 4, -20 }, le = { -90, 4, -10 }, w = { 0, -1, .9, 0, 20, 0 }, lat = -14, oko = "zly" } or f == 1 and { chyl = -24, z = 2, pr = { -150, 6, 0 }, le = { -160, 6, 0 }, w = { 0, -.3, 1.6, 0, -8, 0 }, lat = 26, ust = true, rozw = 1 } or { chyl = 26, z = -2.6, pr = { -100, 10, 0 }, le = { -104, 10, 0 }, w = { 0, -1.3, .5, 0, 62, 0 }, lat = -22, oko = "zly", mok = true, rozw = .6 } end,
	-- latarnia w górę: dusze wychodzą
	swieci = function(f) return { chyl = -10, gl = -12, z = f * .4, pr = { -160, 14, -6 }, le = { -30, 30, -20 }, wreku = true, w = { .94, -.1, .5, 0, 0, 5 }, bl = true, ust = true, lat = f * 4 } end,
	gniew = function(f) return { chyl = f == 0 and -12 or 8, gl = -10, z = f == 0 and .8 or -.6, pr = { -150, 34, 0 }, le = { -150, 34, 0 }, w = { 0, .1, f == 0 and 2.4 or 1.9, 90, 0, 90 }, bl = true, ust = true, oko = "zly", lat = f * 20 - 10, mok = true, rozw = .5 } end,
	lodz = function(f) return { lodz = true, chyl = 14, z = 3.4 + f * .5, pr = { -60, 10, -30 }, le = { -96 + f * 10, 6, -10 }, w = { -.7, .1, .5, 0, 24 + f * 6, -14 }, bl = true, oko = "zly", ust = true, lat = 30 - f * 10, rozw = 1 } end,
	-- odpływa: siedzi w łodzi z tabliczką, macha
	koniec = function(f) return { lodz = true, sied = true, chyl = 6, z = -1 + f % 2 * .4, pr = { -20, 10, -50 }, le = { -150, 20 + f % 2 * 30, 0 }, tab = true, oko = "spi", lat = f % 2 * 8 - 4 } end,
	gubi = function(f) return { chyl = -14 + f * 8, bok = f * 6 - 3, z = -f, pr = { -140, 50, 0 }, le = { -140, 50, 0 }, sypie = f, oko = "x", ust = true, lat = f * 30 - 15 } end,
}
function M.purron(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f)
	if p.lodz then lodka(o, 0, 0) end
	local b0 = o:at(0, 0, (p.z or 0) * .1, p.tul or 0)
	-- płaszcz: coraz szersze pierścienie, na dole poszarpane i mokre
	local rz = p.rozw or 0
	if not p.sied then
		for i = 0, 11 do local a = i * pi / 6 b0:m(cos(a) * (5.6 + rz * 1.4), sin(a) * (5 + rz * 2) + rz * 2, i % 3 * .5 + rz * 1.4, 3, 3, 3.6, i % 2 == 0 and GR or AT) end
		kr(b0, 0, rz * 1.4, 1.6, 12.4, 2.4, GR) kr(b0, 0, rz, 3.8, 11, 2.4, GR) kr(b0, 0, rz * .5, 6, 9.6, 2.4, GR) for i = 0, 5 do local a = i * pi / 3 + .4 b0:m(cos(a) * 5, sin(a) * 4.8 + rz, 3.4, 1.2, 1.2, 5, GRJ) end
		for q = -1, 1, 2 do b0:m(q * 2.2, -4.6, 0, 3, 3.6, 1.6, DR) end
	else kr(b0, 0, 1, 4.6, 13, 2.4, GR) kr(b0, 0, .6, 6.6, 10.6, 2, GR) for q = -1, 1, 2 do b0:m(q * 3, -6, 4.6, 3.4, 7, 2.6, GR) b0:m(q * 3, -9.6, 4.4, 3, 2.4, 3.8, DR) end end
	local b = b0:at(0, 0, .8, 0, 1, p.chyl or 0, p.bok or 0)
	b:m(0, 0, 0, 8.4, 6.6, 7.4, GR) b:m(0, 0, 0, 9, 7.2, 1.4, BO) b:m(0, -3.8, -.2, 2.2, .8, 1.8, ZL) b:m(0, -3.4, 1.4, 1, .6, 5.6, AT) for q = -1, 1, 2 do b:m(q * 2.2, -3.4, 1.4, .8, .5, 5.8, GRJ) end
	-- sakiewki przy pasie i pęk kluczy
	b:m(-3.4, -3.8, -2.2, 2.4, 2, 2.6, PAL.i1sznc) b:m(-3.4, -3.8, .2, 1.4, 1.4, .8, ZL) b:m(3.6, -3.6, -1.6, .6, .6, 2, ZLC) b:m(3.6, -3.7, -2.4, 1.6, .5, 1.4, ZL)
	kr(b, 0, 0, 6.6, 10.6, 2, GR) kr(b, 0, 0, 7.8, 11.6, 1.2, GRJ) kr(b, 0, 0, 8.8, 8.4, 1.4, GR) -- pelerynka
	local function reka(q, r, dz)
		local a = b:at(q * .46, 0, .72, 0, 1, r[1], -q * r[2]) a:m(0, 0, -4.8, 3.2, 3.2, 5.6, GR) a:m(0, 0, -5, 3.8, 3.8, 1, GRJ)
		local e = a:at(0, 0, -.44, 0, 1, r[3]) e:m(0, 0, -4.2, 3, 3.2, 4.4, GR) e:m(0, 0, -4.6, 3.8, 4, 1.2, GRJ) e:m(0, 0, -6.4, 2.2, 2.2, 2.2, WO) e:m(0, 0, -7.4, 2.6, 2.6, 1.4, WO)
		return e
	end
	local pr, le = reka(-1, p.pr), reka(1, p.le)
	if p.dlon then le:m(0, -1.6, -8, 3.6, 1.4, 1.2, WO) for i = -1, 1 do le:m(i * 1.2, -1, -9, .8, 1.4, 1.4, WOC) end end
	if p.dzw then local d = pr:at(0, 0, -.8, 0, 1, 180 + p.dzw) d:m(0, 0, 0, .8, .8, 2, DR) d = d:at(0, 0, .4, 0, 1, 180) kr(d, 0, 0, 0, 4.4, 1, ZL) kr(d, 0, 0, 1, 3.4, 1.8, ZL) kr(d, 0, 0, 2.6, 2, .8, ZLC) end
	if p.w then local q = p.w wioslo(b:at(q[1], q[2], q[3], q[4], 1, q[5], q[6]), p.mok) end
	-- ---------- kaptur ----------
	local h = b:at(0, -.06, .92, 0, 1, p.gl or 0, p.gb or 0)
	h:m(0, .4, 0, 9, 7.6, 7, GR) h:m(0, .6, 6.4, 7.6, 6.4, 1.8, GR) h:m(0, 1.4, 7.8, 5, 4.6, 1.6, GR) h:m(0, 2.6, 8.8, 2.6, 3, 1.6, GR)
	for q = -1, 1, 2 do h:m(q * 3.2, .6, 7.2, 2.6, 2.2, 3, GR) h:m(q * 3.2, .6, 9.8, 1.4, 1.4, 1.6, GRJ) h:m(q * 3.8, -3.6, .4, 1.4, 1.2, 6.2, GRJ) end h:m(0, -3.6, 6, 8.6, 1.2, 1.3, GRJ)
	h:m(0, -3.2, .2, 6.4, .8, 6, AT) -- cień pod kapturem
	local ok = p.oko or "zwykle"
	for q = -1, 1, 2 do
		if ok == "spi" then h:m(q * 1.7, -3.8, 3.4, 2, .4, .6, WDJ)
		elseif ok == "x" then for s = -1, 1, 2 do h:at(q * .17, -.38, .38, 0, 1, 0, s * 45):m(0, 0, -1.2, .6, .4, 2.4, WDJ) end
		elseif ok == "monety" then h:m(q * 1.7, -3.8, 2.6, 2.4, .5, 2.4, ZL) h:m(q * 1.7, -4, 3, .7, .4, 1.6, ZLC)
		else h:m(q * 1.7, -3.8, 2.6, 2.1, .5, ok == "skap" and 1.4 or 2.4, WDJ) h:m(q * 1.5, -4, 3, .9, .4, ok == "skap" and .8 or 1.4, PAP) if ok == "zly" then h:at(q * .17, -.4, .5, 0, 1, 0, q * -20):m(0, 0, -.2, 2.8, .5, 1, AT) end end
	end
	-- białe wąsiska i broda, w środku pyszczek
	h:m(0, -4, 1.2, 1, .8, .8, PAL.i1roz) h:m(0, -3.8, -.6, 4.6, 1.4, 1.8, WO) h:m(0, -3.9, -2.4, 3.4, 1.4, 2, WO) h:m(0, -3.9, -4, 2, 1.3, 1.8, WOC) for q = -1, 1, 2 do h:at(q * .16, -.42, .1, 0, 1, 0, q * 104):m(0, 0, 0, .8, .7, 4, PAP) end
	if p.ust then h:m(0, -4.4, -.6, 2.2, .7, 1.4, INK) h:m(0, -4.6, -.6, 1.2, .6, .5, CZ) end
	-- latarnia na giętkim kiju nad głową
	if p.wreku then
		local l = pr:at(0, 0, -.8, 0, 1, 180) M.latarnia(l:at(0, 0, .1), true)
	else
		local l = h:at(0, .3, 1, 0, 1, -22) l:m(0, 0, 0, .8, .8, 5, DR) l = l:at(0, 0, .46, 0, 1, 42) l:m(0, 0, 0, .8, .8, 4.6, DR) l = l:at(0, 0, .44, 0, 1, 46) l:m(0, 0, 0, .7, .7, 4, DR) l = l:at(0, 0, .38, 0, 1, -66 - (p.gl or 0) - (p.chyl or 0) + (p.lat or 0)) M.latarnia(l:at(0, 0, -.64), p.bl)
	end
	if p.mon then for i = 0, 3 do for j = 0, ({ 3, 1, 4, 2 })[i + 1] do b0:m(-4.6 + i * 3, -13 + i % 2 * 1.4, 2 + j * .9, 2.4, 2.4, .8, (i + j) % 2 == 0 and ZL or ZLC) end end moneta(pr:at(0, -.1, -.8), 0, 0, -.6, 2.6, ZL, ZLC) end
	if p.sypie then for i = 0, 9 do local a = i * .7 + p.sypie * 2 local r = 3 + i % 4 * 2 + p.sypie * 2 b0:m(cos(a) * r, sin(a) * r - 2, i % 5 * 2 + 1, 1.8, 1.8, .9, i % 2 == 0 and ZL or ZLC) end end
	if p.tab then local t = pr:at(0, -.1, -.6, 0, 1, 120) t:m(0, 0, -1, .8, .8, 9, DR) t:m(0, -.4, 6, 9, .8, 5, WO) t:m(0, -.8, 9, 6.4, .3, .8, INK) t:m(0, -.8, 7.2, 4.4, .3, .8, CZ) end
	return R.duszek(o, { prog = .7 })
end
function M.latarnia(l, bl)
	l:m(0, 0, 6, .5, .5, .8, ZLC) l:m(0, 0, 5, 3.4, 3.4, .9, ZL) for q = -1, 1, 2 do l:m(q * .9, 0, 5.8, .8, 1, 1.2, ZL) for s = -1, 1, 2 do l:m(q * 1.4, s * 1.4, 1, .5, .5, 4.2, ZLC) end end l:m(0, 0, .4, 3.4, 3.4, .8, ZL)
	l:m(0, 0, 1.2, 2.4, 2.4, 3.8, bl and PAP or WDJ) l:m(0, -.3, 1.6, 1.4, 2.4, 2.4, bl and WDJ or DU) for q = -1, 1, 2 do l:m(q * .6, -1.5, 2.8, .4, .3, .8, GR) end
	if bl then kr(l, 0, 0, 2, 5.4, 1.6, DU) end
end
-- moneta z łapką: 0-7 obraca się; falsz = z zębami: 8 mruga, 9-10 rozdziawiona
function M.obol(f, fal)
	local g = f > 7
	local o = R.model(g and 45 or f * 22.5, 1.6)
	local b = o:at(0, 0, (g and 5 or 6 + sin(f * pi / 4) * .8) * .1 + .15)
	if g then
		local e = f - 8 b:at(0, 0, .1, 0, 1, -e * 26):m(0, 0, 0, 8, 1.8, 4, ZL) local u = b:at(0, 0, .1, 0, 1, -e * 26) u:m(0, 0, 3.4, 5.4, 1.8, 1.6, ZL) u:m(0, -.6, .8, 6, 1.6, 2.8, ZLC) for q = -1, 1, 2 do u:m(q * 1.8, -1.2, 1.4, 1.9, .5, e == 0 and .5 or 2, PAL.i1roz) if e > 0 then u:m(q * 1.6, -1.4, 1.6, .8, .4, 1.1, INK) end end
		b:m(0, 0, -3.4, 8, 1.8, 3.6, ZL) b:m(0, 0, -4.8, 5.4, 1.8, 1.6, ZL) b:m(0, -.6, -2.8, 6, 1.6, 2.6, ZLC) if e > 0 then b:m(0, .2, -.6, 7, 1.8, 1.4, BO) for i = -2, 2 do b:m(i * 1.5, -.6, .4, .8, .8, 1.2, PAP) u:m(i * 1.5, -.6, -.8, .8, .8, 1.2, PAP) end b:at(0, -.1, 0, 0, 1, 40):m(0, 0, 0, 2, .9, 3.4, PAL.i1roz) end
		for q = -1, 1, 2 do o:m(q * 1.6, -.6, 0, 1.8, 2.6, 1, ZLC) end
		return R.duszek(o, { prog = .5 })
	end
	moneta(b, 0, 0, 0, 9, ZL, fal and PAL.i1szn or ZLC)
	for s = -1, 1, 2 do b:m(0, s * 1, -2, 3, .9, 2.2, ZL) for _, q in { { -2.2, .2 }, { -.8, 1.2 }, { .8, 1.2 }, { 2.2, .2 } } do b:m(q[1], s * 1, q[2], 1.1, .9, 1.4, ZL) end end
	b:m(-3, -.8, 2.2, .8, .6, 1.8, PAP)
	return R.duszek(o, { prog = .5 })
end
-- pociski: dusza z latarni, spiętrzona woda przed dziobem
function B.POC.i1dusza(f)
	local o = R.model(45, 1.35) local a = sin(f / 8 * 2 * pi) local b = o:at(0, 0, .3 + a * .06) kr(b, 0, 0, 0, 5, 3.4, DU) b:m(0, 0, 3.2, 4, 3.4, 1.4, DU) for q = -1, 1, 2 do b:m(q * 1.6, 0, 4.4, 1.2, 1.2, 1.6, DU) b:m(q * 1.1, -2.6, 1.8, 1, .4, 1.4, GR) end b:m(0, -2.6, .8, 1.4, .4, .7, CZ) for i = 0, 2 do b:m(a * (i + 1) * .6, 2 + i * 1.8, .8 + i * .5, 3 - i * .8, 1.8, 2 - i * .5, DUC) end
	return R.duszek(o, { prog = .4 })
end
function B.POC.i1fala(f)
	local o = R.model(45, 1.6) for i = 0, 6 do local a = i * .9 + f * .8 local r = 5.5 o:m(cos(a) * r, sin(a) * r, 0, 4, 4, 2.6 + (i + f) % 3 * 1.4, i % 2 == 0 and WD or WDC) o:m(cos(a) * r, sin(a) * r, 2.6 + (i + f) % 3 * 1.4, 2.6, 2.6, 1.2, i % 3 == 0 and PAP or WDJ) end
	return R.duszek(o, { prog = .4 })
end
-- tratwa ze skrzyni i dwóch beczek, wypływa podczas powodzi
function M.tratwa(f)
	local o = R.model(12, 1.6) local b = o:at(0, 0, f % 2 * .06, 0, 1, f % 2 * 2 - 1) for i = -3, 3 do b:m(i * 4.4, 0, .6, 4.1, 27, 1.8, i % 2 == 0 and DRJ or PAL.i1sznc) end for _, y in { -9, 9 } do b:m(0, y, 2.2, 31, 2, .8, DR) end for _, q in { { -13, -12 }, { 13, 12 }, { -13, 12 }, { 13, -12 } } do kr(b, q[1], q[2], 1, 4, 3, ZLC) end
	for i = 0, 9 do local a = i * pi / 5 + f * .2 o:m(cos(a) * 18, sin(a) * 17, 0, 3, 3, .5, WDJ) end
	return R.duszek(o, { prog = .5 })
end
B.M = M

-- ---------- lista ----------
B.T = {
	i1purron = { n = "PURRON THE FERRYMAN", hp = 225000, bije = 3.5, exp = 320, zl = { 900, 1200 }, r = 1.7, wys = 4.8, pas = 7.2, prog = 40, hoj = 6, od = 40, odr = 0, panc = 25, zyw = 25, boss = true, dud = true, kol = { GR, GRJ, WDJ, ZL, WD } },
	i1obol = { n = "FARE", hp = 60, exp = 2, zl = { 1, 3 }, r = .9, wys = 1.8, pas = 2.6, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, kol = { ZL, ZLC, PAL.i1plom } },
	i1falsz = { n = "BAD CHANGE", hp = 260, exp = 6, zl = { 1, 4 }, r = .8, wys = 1.6, pas = 2.4, prog = 99, hoj = 0, od = 40, go = 60, re = .1, odr = .6, kol = { ZL, ZLC, PAL.i1roz } },
}
B.STANY = { "i1wioslo", "i1prosi", "i1licz", "i1powodz", "i1lodz", "i1dusze", "i1tyka", "i1gniew", "i1wplywa", "i1odplywa", "i1gubi", "i1gryz" }
local WODA, MON = { WD, WDJ, PAP }, { ZL, ZLC, PL }
local SILA = { 1, 1.1, 1.22 }
local CZAS = { 12, 11, 10 } -- ile sekund dzwoni
local G_, Be_, kot_, N_ = nil, nil, nil, nil
-- trzy tratwy zawsze w tych samych miejscach areny
local function tratwy(w) local l = {} for i = 0, 2 do local a = pi / 2 + i * 2 * pi / 3 l[i + 1] = { w.dx + cos(a) * 10, w.dy + sin(a) * 10 } end return l end
B.tratwy = tratwy

function B.start(N, RU)
	local G, Be, kot, obrot, los, sypnij, poc = N.G, N.Be, N.kot, N.obrot, N.los, N.sypnij, N.poc
	G_, Be_, N_ = G, Be, N
	kot_ = kot
	local cWDJ, cZL = O.c(WDJ), O.c(ZL)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .5, .35 })[w.fazaB or 1] end
	local function kasuj(w) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, .8, 8, MON, 6) end end end
	local function wArenie(w, x, y, r) return (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < r * r end
	local S = {}

	-- OAR SWEEP: wiosło zagarnia raz z lewej, raz z prawej, a woda, którą ściągnęło, biegnie dalej łukiem
	function S.i1wioslo(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.str = true, 0, los(0, 1) < .5 and 1 or -1 end
		local n, tem = fa == 1 and 2 or 3, fa == 3 and .84 or .95
		if q.ile == 0 and d > 5 and w.t < .9 then obrot(w, G.cel(w, dx, dy), 500 * dt) N.gonKota(w, dx, dy, 9, dt) q.t0 = w.t return end
		local u = w.t - (q.t0 or 0)
		if q.ile < n and u > q.ile * tem then
			q.ile += 1 q.str = -q.str q.cT = w.t w.rot = G.cel(w, dx, dy) local s, r, ost = q.str, w.rot, q.ile == n and fa > 1
			G.dzwiek("rzut", .8, .6)
			Be.stozek(w.x, w.y, r + s * 26, ost and 96 or 66, 6.4, .58, sila(w, ost and 25 or 21, ost and 30 or 26), w, function(X, Y)
				G.wstrzas(3) G.dzwiek("g_p2chlup", .9, .9) for i = -2, 2 do local a, b = G.kier(r + i * 24) sypnij(X + a * 4.4, Y + b * 4.4, 1, 5, WODA, 6) end
				Be.fala(X, Y, 3.4, 15, 10.5, sila(w, 15, 19), w, { rot = r - s * 18, luk = 42, kolor = cWDJ })
			end)
		end
		if q.cT and w.t - q.cT < .3 then local x, y = G.kier(w.rot) if d > 3 then G.rusz(w, x * 5 * dt, y * 5 * dt) end end
		if u > n * tem + .25 then q.t0 = nil wolny(w) end
	end
	-- PAY THE FARE: trzy prawdziwe monety i kilka z zębami. Trzy zebrane trzeba mu przynieść do łapy
	function S.i1prosi(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum, q.ma, q.mon, q.tik = true, 0, {}, 0
			G.dzwiek("g_dzwon", 1.2, 1) G.krag(w.x, w.y, 4, .6, cZL)
			local a0 = los(0, 6.28) local n = 3 + fa + 1
			for i = 0, n - 1 do
				local pr = i % 2 == 0 and i < 6 or n - i <= 0
				local X, Y = w.x, w.y
				for pro = 0, 14 do local a, r = a0 + (i + los(-.3, .3)) * 2 * pi / n + pro * .3, los(8, 14.5) X, Y = w.dx + cos(a) * r, w.dy + sin(a) * r if not G.zajete(X, Y) and (X - w.x) ^ 2 + (Y - w.y) ^ 2 > 30 then break end end
				local v = N.przywolaj(w, 1, i % 2 == 0 and #q.mon < 3 and "i1obol" or "i1falsz")
				if v then v.x, v.y, v.dx, v.dy, v.el, v.zly = X, Y, X, Y, nil, true sypnij(X, Y, .8, 8, MON, 6) if v.typ == "i1obol" then table.insert(q.mon, v) end end
			end
			while #q.mon < 3 do local v = N.przywolaj(w, 1, "i1obol") if not v then break end local a = los(0, 6.28) v.x, v.y = w.dx + cos(a) * 10, w.dy + sin(a) * 10 v.dx, v.dy = v.x, v.y table.insert(q.mon, v) end
		end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		q.tik -= dt local zost = CZAS[fa] - w.t
		if q.tik < 0 then q.tik = zost < 4 and .5 or 1 G.dzwiek("g_dzwon", .6, zost < 4 and 1.7 or 1.4) G.krag(w.x, w.y, 3, .3, cZL) end
		for i = #q.mon, 1, -1 do local v = q.mon[i] if v.hp <= 0 or v.umar then table.remove(q.mon, i) q.ma += 1 G.dzwiek("zloto", 1, .8 + q.ma * .2) sypnij(v.x, v.y, .8, 12, MON, 7) end end
		if #q.mon == 0 and d < w.r + 2.6 and w.t > .5 then
			kasuj(w) stan(w, "i1licz") G.dzwiek("g_p2monety", 1.2, 1) G.dzwiek("g_smiechM", .7, .8) sypnij(w.x, w.y, 2, 30, MON, 8) return
		end
		if zost < 0 then kasuj(w) stan(w, "i1powodz") G.dzwiek("g_dzwon", 1.2, .6) end
	end
	-- zapłacone: siada i liczy; długa chwila na bicie
	function S.i1licz(w, dt, dx, dy, d, q) w.kx, w.ky = 0, 0 if floor(w.t / .5) ~= floor((w.t - dt) / .5) then G.dzwiek("zloto", .4, 1.4) end if w.t > 4.4 then wolny(w, .3) end end
	-- niezapłacone: rzeka wchodzi na arenę, sucho jest tylko na tratwach (resztę liczy u siebie każdy gracz: B.krok)
	function S.i1powodz(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum = true G.wstrzas(7) G.dzwiek("g_p2fala", 1.2, .7) G.dzwiek("g_smok", .8, .8) end
		if w.t > 1.5 and los(0, 1) < dt * 26 then local a, r = los(0, 6.28), los(2, 18) sypnij(w.dx + cos(a) * r, w.dy + sin(a) * r, .8, 3, WODA, 6) end
		if w.t > 5.6 then wolny(w, .4) end
	end
	-- FERRY CROSSING: wskakuje do łodzi i przepływa przez arenę, prosto po kotku; spod burt zostają fale
	function S.i1lodz(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.et, q.etT = true, 0, "celuj", 0 G.dzwiek("g_dzwon", .8, .7) G.dzwiek("g_p2chlup", 1, .7) sypnij(w.x, w.y, 2.4, 24, WODA, 7) end
		local n, V = fa, 27
		q.etT += dt
		if q.et == "celuj" then
			obrot(w, G.cel(w, dx, dy), 700 * dt)
			if q.etT > (q.ile == 0 and .5 or .28) then
				w.rot = G.cel(w, dx, dy) local x, y = G.kier(w.rot)
				-- do przeciwległego brzegu areny
				local px, py = w.x - w.dx, w.y - w.dy local b = px * x + py * y local dl = -b + sqrt(max(0, b * b - (px * px + py * py) + 16.4 ^ 2))
				q.dl, q.sx, q.sy = max(5, dl), x, y q.et, q.etT = "czeka", 0
				Be.pas(w.x, w.y, w.rot, q.dl + 2, 2, .72, 0, w, nil, { kolor = cWDJ })
			end
		elseif q.et == "czeka" then
			if q.etT > .72 then
				q.et, q.etT, q.prz, q.sl = "plynie", 0, 0, 0 q.ile += 1 G.dzwiek("g_p2fala", .9, 1.2) G.wstrzas(3)
				table.insert(poc, { typ = "i1fala", x = w.x + q.sx * 2, y = w.y + q.sy * 2, z = 0, vx = q.sx * V, vy = q.sy * V, t = 0, dl = q.dl / V, dmg = sila(w, 25, 31), kto = w, r = 2, przez = true })
			end
		elseif q.et == "plynie" then
			local s = min(V * dt, q.dl - q.prz) q.prz += s w.x += q.sx * s w.y += q.sy * s q.sl += s
			if q.sl > 3.4 then q.sl = 0 sypnij(w.x, w.y, 2, 5, WODA, 6) for k = -1, 1, 2 do Be.strefa(w.x - q.sy * k * 3.4, w.y + q.sx * k * 3.4, 1.5, .55, sila(w, 13, 17), w, function(X, Y) sypnij(X, Y, 1, 7, WODA, 6) end, cWDJ) end end
			if q.prz >= q.dl - .01 then G.wstrzas(4) G.dzwiek("g_p2chlup", 1, .8) sypnij(w.x, w.y, 2.4, 20, WODA, 8) q.etT = 0 q.et = q.ile < n and "celuj" or "dobil" end
		elseif q.etT > .5 then w.dop = nil wolny(w, .9) end
	end
	-- SOUL LANTERN: dusze stają w kręgu dookoła kotka i schodzą się do środka; w kręgu jest jedna furtka
	function S.i1dusze(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile = true, 0 G.dzwiek("g_upior", 1, .8) end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local n, co = fa == 1 and 2 or 3, 1.25
		if q.ile < n and w.t > .5 + q.ile * co then
			q.ile += 1 local X, Y = w.x + dx, w.y + dy local ro, ka = 6.6, 11 local fu = los(0, 6.28)
			G.dzwiek("g_upior", .7, 1.2) G.krag(X, Y, ro, .4, cWDJ)
			for i = 1, ka - 1 do
				local a = fu + (i + .5) * 2 * pi / (ka + .6) + .3 local x, y = X + cos(a) * ro, Y + sin(a) * ro
				table.insert(poc, { typ = "i1dusza", x = x, y = y, z = .3, t = 0, dl = 1, stoi = true, kto = w, fr = function(p) return floor(p.t * 9 + i) % 8 end })
				Be.pas(x, y, G.kat(X - x, Y - y), ro - 1.2, .45, 1, 0, w, function() table.insert(poc, { typ = "i1dusza", x = x, y = y, z = .3, vx = -cos(a) * 9.4, vy = -sin(a) * 9.4, t = 0, dl = 1.15, dmg = sila(w, 16, 21), kto = w, r = .75 }) end, { od = .4, kolor = cWDJ })
			end
		end
		if w.t > .5 + n * co + .5 then wolny(w, .6) end
	end
	-- POLE VAULT: odbija się wiosłem od ziemi i spada na kotka razem z falą
	function S.i1tyka(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.et, q.etT = true, 0, "napina", 0 end
		q.etT += dt
		if q.et == "napina" then
			obrot(w, G.cel(w, dx, dy), 600 * dt)
			if q.etT > .45 then
				local X, Y = G.za(w, .55) if not wArenie(w, X, Y, 17.5) or G.zajete(X, Y) then X, Y = w.x + dx, w.y + dy end
				q.et, q.etT, q.ox, q.oy, q.lx, q.ly = "leci", 0, w.x, w.y, X, Y q.ile += 1 G.dzwiek("zryw", 1, .6)
				Be.strefa(X, Y, 3.6, .82, sila(w, 27, 33), w, function(a, b) G.wstrzas(7) G.dzwiek("wielkie", .8, 1.2) G.dzwiek("g_plusk", 1, .7) sypnij(a, b, 3, 34, WODA, 9) Be.fala(a, b, 3.2, 12.5, 9.5, sila(w, 16, 20), w, { kolor = cWDJ }) end)
			end
		elseif q.et == "leci" then local u = min(1, q.etT / .82) w.x, w.y, w.z = q.ox + (q.lx - q.ox) * u, q.oy + (q.ly - q.oy) * u, 5.6 * 4 * u * (1 - u) if u >= 1 then w.z, q.et, q.etT = 0, "stoi", 0 end
		elseif q.etT > (q.ile < (fa == 3 and 2 or 1) and .45 or 1) then if q.ile < (fa == 3 and 2 or 1) then q.et, q.etT = "napina", 0 else wolny(w, .5) end end
	end
	-- nowa faza: podnosi wiosło nad głowę, woda bucha dookoła
	function S.i1gniew(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, w.z = true, true, 0, 1, 0, 0 kasuj(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 3 and w.t > .2 + q.ile * .42 then q.ile += 1 G.dzwiek("g_dzwon", 1.1, .5 + q.ile * .1) G.wstrzas(3 + q.ile * 2) G.krag(w.x, w.y, 4 + q.ile * 3.4, .5, cWDJ) sypnij(w.x, w.y, 3 + q.ile, 26, WODA, 9) G.dzwiek("g_plusk", .8, .8) end
		if w.t > 1.65 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i1dusze", "i1prosi", "i1lodz", "i1tyka" }, { "i1lodz", "i1tyka", "i1prosi", "i1dusze" }, { "i1lodz", "i1dusze", "i1prosi", "i1tyka" } }
	function RU.i1purron(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i1gniew" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i1gniew") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i1wioslo") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
	-- moneta: wystarczy w nią wejść (albo ją trącić)
	function RU.i1obol(w, dt, dx, dy, d)
		w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi"
		if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		if d < 1.7 and w.t > .3 then if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 end
	end
	-- fałszywa moneta: udaje, dopóki ktoś nie podejdzie, potem kłapie i skacze za kotkiem
	function RU.i1falsz(w, dt, dx, dy, d)
		w.t += dt
		if not w.pan or w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		if w.stan == "i1gryz" then
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if not w.bum then w.bum = true Be.strefa(w.x + dx * .4, w.y + dy * .4, 1.8, .5, N.sila(w, 13, 17), w, function(X, Y) G.dzwiek("g_p5klap", .8, 1.5) sypnij(X, Y, 1, 8, MON, 6) end) end
			if w.t > .4 and w.t < .56 then N.idz(w, dx, dy, 9, dt) end
			if w.t > 1.2 then w.bum, w.stan, w.t, w.zn_ = nil, "idzie", 0, true end
		elseif w.zn_ or w.hp < w.mhp then
			w.zn_ = true obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" if d > 1.8 then N.gonKota(w, dx, dy, 4.6, dt) end if d < 2.4 and w.t > .8 then w.stan, w.t, w.bum = "i1gryz", 0, nil end
		else w.kx, w.ky, w.stan = 0, 0, "stoi" if d < 2.3 and w.t > .4 then w.stan, w.t, w.bum = "i1gryz", 0, nil G.dzwiek("g_smiechK", .8, 1.6) end end
	end
end

-- ---------- powódź: każdy gracz liczy ją dla swojego kotka ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i1purron" then return w end end return nil end
local st_ = { st = nil, wt = 0 }
local function nap(t, k) pcall(function() require(script.Parent.Kampania).napis(t, k) end) end
function B.krok(dt)
	local w = szukaj()
	local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if st ~= st_.st then
		if st == "i1prosi" then pcall(function() require(script.Parent.Kampania).baner("PAY THE FERRYMAN!", "3 coins, straight to his paw", O.c(ZL)) end)
		elseif st == "i1licz" then nap("EXACT CHANGE!", O.c(ZL)) elseif st == "i1powodz" then nap("NO FARE? HIGH TIDE! GET ON A RAFT!", O.c(WDJ)) end
		st_.st = st st_.wt = 0
	end
	if st == "i1powodz" and w.t > 1.5 and w.t < 5.1 and kot_.hp > 0 and not kot_.scena then
		local suchy = kot_.zz > .3 for _, q in tratwy(w) do if (kot_.x - q[1]) ^ 2 + (kot_.y - q[2]) ^ 2 < 7 then suchy = true end end
		if not suchy and (kot_.x - w.dx) ^ 2 + (kot_.y - w.dy) ^ 2 < 420 then
			st_.wt -= dt if st_.wt <= 0 and kot_.niet <= 0 then st_.wt = .75 G_.boli(N_.sila(w, 13, 17), 0, 0, 0, w) N_.sypnij(kot_.x, kot_.y, .8, 8, WODA, 6) end
		end
	end
end
function B.czysc() st_.st, st_.wt = nil, 0 end

-- ---------- scenki ----------
-- Dzwonek, z mgły wypływa łódź. Wysiada, wyciąga łapę, czeka. Nikt nie płaci.
B.SCENKI.i1purron = { dl = 5, im = 3, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol = 1, nil
	if t < 1.9 then
		local e = 1 - (1 - min(1, t / 1.8)) ^ 2 w.stan, w.t, w.rot = "i1wplywa", t, 135 w.x, w.y = w.dx - (1 - e) * 11, w.dy - (1 - e) * 11
		if N.raz("d" .. floor(t / .6)) then G.dzwiek("g_dzwon", .9, .8) end if N.raz("w" .. floor(t / .12)) then N.pyl(w.x, w.y, 2.4, 4, WODA, 4, 2) end
	elseif t < 3.4 then w.x, w.y, w.rot, w.stan, w.t = w.dx, w.dy, 45, "i1prosi", t if N.raz("wys") then G.dzwiek("g_plusk", 1, .8) G.wstrzas(3) N.pyl(w.x, w.y, 2.6, 24, WODA, 7, 3) end if t > 2.4 and N.raz("dz" .. floor((t - 2.4) / .35)) then G.dzwiek("g_dzwon", .7, 1.5) end
	elseif t < 4.3 then N.ryk(w, "ryk", .7) if N.raz("gn") then G.dzwiek("g_smok", 1, .7) G.wstrzas(6) N.pyl(w.x, w.y, 4, 40, WODA, 9, 3) end
	else w.stan, w.t = "stoi", t end
end }
-- Monety sypią się z rękawów, przypływa pusta łódź, Purron siada do niej z tabliczką „nieczynne” i odpływa we mgłę.
B.SMIERC = { i1purron = { dl = 5.2, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.pod = 0, nil
	if t < 1.7 then
		w.x, w.y, w.stan, w.t, w.rot = w.sx, w.sy, "i1gubi", t, 45 if N.raz("m" .. floor(t / .14)) then G.dzwiek("zloto", .6, .7 + t * .3) N.pyl(w.x, w.y, 2.4, 9, MON, 8, 4) end if N.raz("p") then G.dzwiek("g_smiechM", .8, .5) end
	else
		local e = t - 1.7 w.stan, w.t, w.rot = "i1odplywa", t, 135
		if N.raz("l") then G.dzwiek("g_plusk", 1.1, .7) G.wstrzas(5) N.pyl(w.sx, w.sy, 3, 36, WODA, 8, 3) end if N.raz("dz" .. floor(e / .9)) then G.dzwiek("g_dzwon", .8, .8) end if N.raz("w" .. floor(e / .15)) then N.pyl(w.x, w.y, 2, 3, WODA, 3, 1) end
		local s = max(0, e - .7) ^ 1.5 * 2.2 w.x, w.y = w.sx + s, w.sy + s w.gl = min(1, max(0, e - 2) / 1.3)
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i1wioslo" then
		local e = q and q.cT and t - q.cT or t % .95 local a = q and q.str == -1 and "zagarP" or "zagarL"
		if q and q.ile == 0 then return "idzie", floor(czas * 12) % 8 end return a, e < .5 and 0 or e < .6 and 1 or 2
	elseif st == "i1prosi" then return "prosi", floor(czas * 7) % 2 elseif st == "i1licz" or st == "oglusz" then return "liczy", floor(czas * 5) % 4
	elseif st == "i1powodz" or st == "i1gniew" or st == "ryczy" then return "gniew", (t < .3 or floor(t * 4) % 2 == 0) and 0 or 1
	elseif st == "i1lodz" or st == "i1wplywa" then return "lodz", floor(czas * 6) % 2 elseif st == "i1dusze" then return "swieci", floor(czas * 6) % 2
	elseif st == "i1tyka" then return "tyka", (w.z or 0) > .4 and 1 or (q and q.et == "stoi") and 2 or 0
	elseif st == "i1gubi" then return "gubi", floor(czas * 9) % 2 elseif st == "i1odplywa" then return "koniec", floor(czas * 4) % 2 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { prosi = true, liczy = true, swieci = true, gniew = true, tyka = true, koniec = true, gubi = true }
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i1obol" then return duszek(`i1obol{floor(czas * 8 + w.dx) % 8}`, M.obol, floor(czas * 8 + w.dx) % 8, false)
	elseif w.typ == "i1falsz" then
		if w.stan == "i1gryz" then local f = w.t > .4 and w.t < .62 and 8 or 10 return duszek(`i1falsz{f}`, M.obol, f, true) end
		if w.stan == "idzie" then local f = 9 + floor(czas * 8) % 2 return duszek(`i1falsz{f}`, M.obol, f, true) end
		local e = (czas + w.dx) % 1.7 local f = e < .16 and 8 or floor(czas * 8 + w.dx) % 8 return duszek(`i1falsz{f}`, M.obol, f, true)
	end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i1pu{an}{r}/{f}`, M.purron, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 1 do d(`i1pulodz6/{f}`, M.purron, 135, "lodz", f) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, zagarL = 3, zagarP = 3 } do for f = 0, n - 1 do d(`i1pu{an}{r}/{f}`, M.purron, r * 22.5, an, f) end end
		for an, n in { prosi = 2, liczy = 4, swieci = 2, gniew = 2, tyka = 3 } do if r % 2 == 0 then for f = 0, n - 1 do d(`i1pu{an}{r}/{f}`, M.purron, r * 22.5, an, f) end end end for f = 0, 1 do d(`i1pulodz{r}/{f}`, M.purron, r * 22.5, "lodz", f) end end
	for f = 0, 1 do d(`i1pugubi2/{f}`, M.purron, 45, "gubi", f) d(`i1pukoniec6/{f}`, M.purron, 135, "koniec", f) d(`i1tratwa{f}`, M.tratwa, f) end for f = 0, 7 do d(`i1obol{f}`, M.obol, f, false) end for f = 0, 10 do d(`i1falsz{f}`, M.obol, f, true) end
end
local cW, cJ, cC, cZ = nil, nil, nil, nil
function B.podloga(ekran)
	local w = szukaj() if not w or w.hp <= 0 or w.umar then return end
	if not cW then cW, cJ, cC, cZ = O.c(WD), O.c(WDJ), O.c(WDC), O.c(ZL) end
	local st, X, Y = w.stan, ekran(w.x, w.y)
	if st == "i1prosi" then -- ile zostało czasu: krąg pod jego łapą się kurczy
		local z = max(0, 1 - w.t / CZAS[w.fazaB or 1]) O.krag(X, Y, 4.3, 0, cZ) O.krag(X, Y, 1.2 + 3.1 * z, .5, z < .34 and floor(w.t * 6) % 2 == 0 and O.c(CZ) or cZ)
	elseif st == "i1powodz" then
		local A, D = ekran(w.dx, w.dy) local r = min(1, max(0, w.t - .5) / 1) * min(1, max(0, 5.6 - w.t) / .5) * 19.5
		if r > .5 then O.krag(A, D, r, .62, cW) O.krag(A, D, r * (.5 + w.t * .3 % .5), 0, cJ) O.krag(A, D, r * (.2 + w.t * .3 % .5), 0, cC) end
		for _, q in tratwy(w) do local a, b = ekran(q[1], q[2]) O.krag(a, b, 2.9, w.t < 1.5 and floor(w.t * 8) % 2 * .5 or 0, cJ) end
	end
end
function B.duszki(dodaj, duszek, czas)
	local w = szukaj() if not w or w.hp <= 0 then return end
	if w.stan == "i1powodz" then for i, q in tratwy(w) do dodaj(duszek("i1tratwa" .. (floor(czas * 3) + i) % 2, M.tratwa, (floor(czas * 3) + i) % 2), { x = q[1], y = q[2] }, -.5 + min(.4, w.t * .4)) end
	elseif w.stan == "i1prosi" then -- ile monet już jest w łapie
		local n, sa = 3, false for _, v in G_.wrogowie do if v.typ == "i1obol" and v.hp > 0 then n -= 1 sa = true elseif v.typ == "i1falsz" then sa = true end end if not sa then n = 0 end
		for i = 1, n do local f = floor(czas * 8) % 8 dodaj(duszek("i1obol" .. f, M.obol, f, false), { x = w.x + (i - 2) * 1.1, y = w.y + (i - 2) * 1.1 }, 6.6) end
	end
end
return B
