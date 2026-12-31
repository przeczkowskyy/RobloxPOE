--!native
--!optimize 2
-- Boss: OLD MAN FROSTBITE. Diabelski dziadek w żółtym sztormiaku. Od wieków siedzi nad przeręblem na jednym i tym samym stołku i opowiada, jaka była duża.
-- Zwykły atak: zarzuca wędkę za kotka i ściąga hak do siebie. Jego pomysł: połów. Z przerębli wyskakują olbrzymie ryby, klapią w kotka i lecą do innej dziury. Gdy na drodze ryby leży jego czerwony spławik, ryba łapie przynętę i wciąga pod lód jego samego.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.4 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SN, SNC, SNJ, LO, LOC, LOJ, LOK = PAL.i3sni, PAL.i3snic, PAL.i3snij, PAL.i3lod, PAL.i3lodc, PAL.i3lodj, PAL.i3lodk
local GL, GLC, GLJ, WD, WDC, WDJ = PAL.i3gle, PAL.i3glec, PAL.i3glej, PAL.i3wod, PAL.i3wodc, PAL.i3wodj
local ZF, ZFJ, ZL, ZLC, CZ, CZC, CZJ, RO = PAL.i3zof, PAL.i3zofj, PAL.i3zlo, PAL.i3zloc, PAL.i3czer, PAL.i3czec, PAL.i3czej, PAL.i3roz
local DR, DRC, DRJ, GR, GRJ, CH, CHC, CHJ, ME, MEJ, KO = PAL.i3drz, PAL.i3drzc, PAL.i3drzj, PAL.i3gra, PAL.i3graj, PAL.i3cho, PAL.i3choc, PAL.i3choj, PAL.i3met, PAL.i3metj, PAL.i3kos
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end

-- ---------- wygląd ----------
-- pr = prawa ręka (z wędką), le = lewa: { pochylenie, uniesienie, zgięcie }; wed = kąt wędki; co = co trzyma zamiast wędki; no = ile kopią nogi
local POZ = {
	stoi = function(f) local s = ({ 0, .4, .8, .4 })[f + 1] return { gl = 4 + s * 3, pr = { -54 - s * 4, 10, -30 }, le = { -40, 10, -56 }, wed = 48 + s * 4 } end,
	-- drepcze razem ze stołkiem
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { z = abs(s) * 1.6, chyl = 12, bok = s * 9, no = s * 30, pr = { -20, 20, -60 }, le = { 10, 16, -10 }, wed = 24 } end,
	zarzuca = function(f) return ({ { chyl = -16, tul = 18, pr = { -176, 14, 0 }, le = { -40, 30, -40 }, wed = -46, oko = "zly" }, { chyl = 22, tul = -10, pr = { -100, 4, 0 }, le = { 20, 40, -20 }, wed = 82, oko = "zly", ust = true }, { chyl = -26, gl = 14, no = -30, pr = { -80, 0, -70 }, le = { -90, -14, -50 }, wed = 34, gie = true, oko = "zly", ust = true } })[f + 1] end,
	-- połów: podryguje i pokazuje, jaka duża
	lowi = function(f) return { z = f * 1, gl = -10, pr = { -90, 40 + f * 34, 0 }, le = { -90, 40 + f * 34, 0 }, co = "nic", oko = "wielkie", ust = true, no = f * 20 } end,
	pila = function(f) local s = f % 2 return { chyl = 30, z = -.4 + s * .8, pr = { -60 - s * 30, -4, -20 }, le = { -60 - s * 30, -4, -20 }, co = "pila", ps = s * 1.6, oko = "zly", ust = s == 1 } end,
	pije = function(f) return { chyl = -10, gl = -20 - f * 8, pr = { -120, -8, -60 }, le = { -120, -8, -60 }, co = "kubek", oko = "zamk" } end,
	dmucha = function(f) return { chyl = 20, gl = -10, pr = { 10, 40, -10 }, le = { 10, 40, -10 }, co = "nic", oko = "zamk", dmu = f } end,
	siec = function(f) return ({ { chyl = -14, tul = 30, pr = { -140, 40, 0 }, le = { -90, -30, 0 }, co = "siec", oko = "zly" }, { chyl = 18, tul = -20, pr = { -80, -20, 0 }, le = { -80, 50, 0 }, co = "nic", oko = "wielkie", ust = true } })[f + 1] end,
	gniew = function(f) return { z = f * 1.4, chyl = f == 0 and 14 or -14, gl = -8, pr = { -170, 30, -20 }, le = { -170, 30, -20 }, co = "nic", oko = "zly", ust = true, no = f * 40, czer = true } end,
	-- ryba ciągnie: leci na wędce jak chorągiewka
	wciag = function(f) return { lata = true, chyl = 74, gl = -50, z = 2, pr = { -170, 6, 0 }, le = { -170, 6, 0 }, wed = 84, gie = true, no = f * 40 - 20, oko = "wielkie", ust = true, bezst = true } end,
	-- poparzył język
	opar = function(f) local s = ({ 0, 1, 0, 1 })[f + 1] return { z = s * 2.4, bok = f < 2 and 7 or -7, gl = -24, pr = { -150, 20 + s * 20, -60 }, le = { -150, 20 + s * 20, -60 }, co = "nic", oko = "x", ust = true, jez = true, no = s * 40, czer = true } end,
	spi = function(f) return { chyl = 10 + f * 3, gl = 20 + f * 4, pr = { -50, 10, -30 }, le = { -30, 10, -60 }, wed = 58, oko = "zamk", chr = f } end,
	szok = function(f) return { gl = -14, chyl = -8, z = f * .6, pr = { -90, 40, -30 }, le = { -90, 40, -30 }, co = "nic", oko = "wielkie", ust = true, no = f * 30 } end,
}
-- wędka od dłoni: k = pochylenie do przodu względem dłoni; gie = wygięta w pałąk
local function wedzisko(e, k, gie) local w = e:at(0, 0, -.5, 0, 1, k) for i = 0, 6 do local u = w:at(0, gie and -i * i * .022 or 0, i * .24, 0, 1, gie and i * 6 or 0) u:m(0, 0, 0, 1.1 - i * .1, 1.1 - i * .1, 2.6, i % 2 == 0 and DR or DRJ) if i == 1 then u:m(0, -1.2, 0, 1.6, 1.8, 1.8, ME) u:m(1.2, -1.2, .6, 1.2, .6, .6, CZ) end end end
function M.dziad(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f) local g = o:at(0, 0, (p.z or 0) * .1, p.tul or 0, 1, 0, p.bok or 0)
	-- stołek na trzech nogach
	if not p.bezst then for i = 0, 2 do local a = i * 2.09 + .5 g:at(cos(a) * .26, sin(a) * .26, 0, 0, 1, sin(a) * -10, cos(a) * 10):m(0, 0, 0, 1.3, 1.3, 4.6, DRC) end kr(g, 0, 0, 4, 8, 1.3, DR) kr(g, 0, 0, 5.1, 7, .5, DRJ) end
	local b = g:at(0, 0, .54, 0, 1, p.chyl or 0)
	-- nogi: uda do przodu, kalosze
	for q = -1, 1, 2 do local n = g:at(q * .2, -.1, .6, 0, 1, (p.lata and 60 or -84) - q * (p.no or 0) * .3) n:m(0, 0, -3.6, 3, 3, 4, GRJ) local e = n:at(0, 0, -.36, 0, 1, p.lata and 10 or 78 + q * (p.no or 0) * .5) e:m(0, 0, -3.2, 2.7, 2.8, 3.6, CH) e:m(0, 0, -4.8, 3.2, 3.2, 2.2, CH) e:m(0, -1.2, -5, 3.2, 4.8, 1.5, CHC) e:m(0, 0, -.2, 3.2, 3.2, .8, CHJ) end
	-- sztormiak
	b:m(0, 0, -.4, 9.6, 8, 2.4, ZLC) b:m(0, 0, .6, 10.2, 8, 4.8, ZL) b:m(0, 0, 1.4, 11, 7.2, 3.4, ZL) b:m(0, 0, 5.2, 9.4, 7, 2, ZL) b:m(0, -4.1, .2, .8, .5, 5.6, ZLC) for i = 0, 1 do b:m(1.4, -4.2, 1.4 + i * 2.2, 1.1, .5, 1.1, GR) end b:m(-3, -4.1, .8, 2.6, .5, 2.2, ZLC) b:m(-3, -4.4, 2, 1.6, .6, 1.4, MEJ) b:m(-3.4, -4.4, 3, .5, .5, .8, INK) -- rybka w kieszeni
	kr(b, 0, 0, 6.8, 9.6, 1.8, SNJ) b:at(0, .4, .1, 0, 1, -34, sin(f * 1.6) * 20):m(0, 0, 0, 1.3, 1.3, 6, ZF) b:at(0, .4, .1, 0, 1, -34, sin(f * 1.6) * 20):m(0, 0, 5.6, 2.6, 1, 1.8, CZ)
	local function reka(q, r) local a = b:at(q * .52, 0, .62, 0, 1, r[1], -q * r[2]) a:m(0, 0, -3.8, 3.2, 3.4, 4.6, ZL) a:m(0, 0, -.4, 3.6, 3.6, 1.2, ZL) local e = a:at(0, 0, -.36, 0, 1, r[3]) e:m(0, 0, -3.2, 2.9, 3, 3.6, ZL) e:m(0, 0, -3.6, 3.4, 3.4, 1, SNJ) e:m(0, 0, -5.8, 3.4, 3.4, 2.6, CZ) e:m(-q * 1.8, 0, -4.8, 1.2, 1.6, 1.4, CZ) return e end
	local pr = reka(-1, p.pr) reka(1, p.le)
	if not p.co then wedzisko(pr, (p.wed or 45) - p.pr[1] - p.pr[3] - (p.chyl or 0), p.gie)
	elseif p.co == "pila" then local s = b:at(0, -.94, .1 - p.ps * .1, 0, 1, -34) s:m(0, 0, 0, 5.4, 1.2, 1.4, DR) s:m(0, 0, 1.2, 1.2, 1.2, 1.4, DR) s:m(0, 0, -11, 2.4, .6, 11, MEJ) for i = 0, 4 do s:m(1.5, 0, -10.6 + i * 2.1, 1, .6, 1.1, ME) end
	elseif p.co == "kubek" then local k = b:at(0, -.72, .84, 0, 1, 30) kr(k, 0, 0, 0, 4.4, 4, CZ) k:m(0, -2.3, 1, 1.8, .4, 1.8, SNJ) kr(k, 0, 0, 3.8, 3.6, .5, ZLC) for i = 0, 1 do o:m(sin(f * 2 + i * 2) * 2, -5 - i, 23 + i * 2.4, 2 - i * .5, 1.6, 1.8, i == 0 and SNJ or PAP) end
	elseif p.co == "siec" then local s = pr:at(0, 0, -.6, 0, 1, 90) for i = -2, 2 do s:m(i * 1.8, 0, 0, .6, .6, 8, KO) s:m(0, 0, 1 + (i + 2) * 1.7, 8, .6, .6, KO) end end
	-- głowa: czapa z nausznikami, broda w soplach
	local h = b:at(0, -.1, .8, 0, 1, (p.gl or 0) - (p.lata and 0 or (p.chyl or 0) * .4))
	h:m(0, 0, 0, 7.6, 6.4, 6, ZF) h:m(0, 0, 1, 8.4, 5.8, 3.6, ZF)
	h:m(0, -2.8, -3.6, 5.4, 2.6, 4, SNJ) h:m(0, -2.6, -1.6, 7.6, 3.4, 3.4, SNJ) h:m(0, -2.4, -5, 3.4, 2, 1.8, SN) h:m(0, -2.2, -6, 1.6, 1.4, 1.4, SN) for q = -1, 1, 2 do h:m(q * 2.4, -2.8, -4, 1.4, 1.6, 1.6, SN) h:m(q * 1.8, -4.2, -4.4, .7, .6, 2.4, LOJ) h:m(q * 3.6, -1.6, .4, 1.4, 3.6, 2.6, SNJ) h:m(q * 1.7, -3.9, 1.2, 2.8, 1.2, 1.2, SNJ) h:m(q * 2.8, -3.9, .6, 1, 1, 1.2, SN) end h:m(0, -4.4, -3.4, .7, .6, 2.8, LOK)
	h:m(0, -4.2, 2, 2.6, 2.2, 2.2, p.czer and CZ or CZJ) h:m(-.5, -5.4, 3.2, .8, .3, .6, PAP) -- nos jak kartofel
	if p.ust then h:m(0, -4.2, -.4, 2.6, .5, 1.6, INK) if p.jez then h:m(0, -4.8, -2.4, 1.8, 1.4, 2.8, CZ) end elseif p.dmu then tarcza(h, 0, -4.4, .5, 2, .6, INK) for i = 0, 3 do h:m(sin(i * 2 + p.dmu * 2) * (.6 + i * .5), -6.4 - i * 2, -.2 + cos(i * 2 + p.dmu) * (.5 + i * .3), 1.8 + i * .5, 1.6, 1.6 + i * .4, i % 2 == 0 and SNJ or CZJ) end end
	for q = -1, 1, 2 do
		local ok = p.oko
		if ok == "x" then for c = -1, 1, 2 do h:at(q * .2, -.32, .42, 0, 1, 0, c * 45):m(0, 0, -1.1, .7, .4, 2.2, INK) end
		elseif ok == "zamk" then h:m(q * 2, -3.1, 3.8, 2, .4, .5, INK)
		elseif ok == "wielkie" then h:m(q * 2, -3.1, 3.2, 2.6, .5, 2.6, PAP) h:m(q * 1.9, -3.4, 4, 1, .4, 1.1, INK)
		else h:m(q * 2, -3.1, 3.4, 1.9, .5, 1.8, ZL) h:m(q * 1.8, -3.4, 3.5, .9, .4, 1.2, INK) end
		h:at(q * .21, -.36, ok == "wielkie" and .66 or .54, 0, 1, 0, q * (ok == "zly" and -24 or 10)):m(0, 0, 0, 3.4, 1.1, 1.3, SNJ) -- krzaczaste brwi
		h:m(q * 4.6, .2, -.6, 1.6, 4.4, 5.4, CHC) h:m(q * 5.2, .2, -.4, .8, 3.6, 4, SNJ) -- nauszniki
		local r = h:at(q * .34, 0, .8, 0, 1, 0, q * 30) r:m(0, 0, 0, 2, 2, 2.6, KO) r:m(q * .3, 0, 2.2, 1.4, 1.4, 2, KO) r:m(q * .3, 0, 3.8, .8, .8, 1.2, DRJ)
	end
	kr(h, 0, .2, 5.4, 10, 1.8, SNJ) kr(h, 0, .2, 6.8, 8.6, 2, CH) kr(h, 0, .2, 8.6, 6.4, 1, CH) h:m(0, -4.4, 6.4, 2.6, 1.2, 2, CHC) h:m(0, -5, 6.8, 1.4, .5, 1.2, ZL) h:m(1.6, .4, 9.4, 3.4, 3, .7, SNJ)
	if p.chr then for i = 0, 1 do h:m(5 + i * 2, -2, 8 + i * 3 + p.chr, 1.6 + i * .6, .6, .7, PAP) h:m(5 + i * 2, -2, 9.4 + i * 3 + p.chr + i * .6, 1.6 + i * .6, .6, .7, PAP) h:m(5.2 + i * 2, -2, 8.7 + i * 3 + p.chr, .8, .6, .9, PAP) end end
	return R.duszek(o, { prog = .65, hatch = true })
end
-- wyłowiony: dziadek w kostce lodu, widać tylko oczy i czapkę. 0-1 drży, 2 pęka
function M.kostka(f, st)
	local o = R.model(45, 2.4) local b = o:at(0, 0, .05, 0, 1, 0, f == 1 and 3 or f == 0 and -3 or 0) kr(o, 0, 0, 0, 15, .6, WDJ)
	b:m(0, 0, 0, 12, 10, 14, LO) b:m(0, -5.1, .4, 11.2, .4, 13.2, LOJ) b:m(6.1, 0, .4, .4, 9.2, 13.2, LOC) b:m(0, 0, 13.8, 11.4, 9.4, .6, LOK) for _, q in { { -4.4, 3, 1, 8 }, { -3.2, 9.6, 2.2, 1 }, { 4.4, 1, .8, 4 } } do b:m(q[1], -5.4, q[2], q[3], .3, q[4], LOK) end
	b:m(0, -5.4, 1.4, 6.6, .3, 4.4, ZL) b:m(0, -5.5, 4.2, 4.4, .3, 3, SNJ) b:m(0, -5.6, 7, 5.4, .3, 2.6, ZF) b:m(0, -5.8, 7, 1.8, .4, 1.6, CZJ) for q = -1, 1, 2 do b:m(q * 1.8, -5.8, 8.2, 1.8, .3, 1.8, PAP) b:m(q * (f == 1 and 2 or 1.6), -6, 8.5, .8, .3, 1, INK) b:at(q * .19, -.58, 1.04, 0, 1, 0, q * 16):m(0, 0, 0, 2.4, .4, .8, SNJ) end b:m(0, -5.6, 10.6, 6.4, .3, 1.8, CH) b:m(0, -5.8, 5.8, 1.6, .3, .8, INK)
	if st then for _, q in { { -2, 10, 24, 5 }, { 1, 7, -20, 6 }, { 3, 3, 30, 4 }, { -3, 2, -26, 4 } } do b:at(q[1] * .1, -.61, q[2] * .1, 0, 1, 0, q[3]):m(0, 0, 0, .6, .3, q[4], INK) end end
	local r = b:at(-.7, -.2, 1.44, 0, 1, 0, -30) r:m(0, 0, 0, 1, 1, 9, DR) r:m(0, 0, 8, .7, .7, 4, DRJ) -- wędka sterczy
	return R.duszek(o, { prog = .6 })
end
-- przerębel, leży płasko: 0-1 fale, 2-3 bulgocze, zaraz coś wyskoczy
function M.dziura(f)
	local m = R.model(45, 2) local o = m:at(0, -1.131, 0) for i = 0, 11 do local a = i * pi / 6 o:at(cos(a) * .92, sin(a) * .92, 0, a * 57.3 + 90):m(0, 0, 0, 5.2, 3, 1 + i % 3 * .5, i % 2 == 0 and LOJ or LOK) end kr(o, 0, 0, 0, 17, .4, WDC) kr(o, 0, 0, .2, 13 - f % 2 * 2, .3, WD) kr(o, .4, -.4, .4, 7 + f % 2 * 2, .2, f >= 2 and WDJ or WDC)
	if f >= 2 then for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * 4.6, sin(a) * 4.6, .4 + (i + f) % 3 * 1.4, 2 - i % 2 * .6, 2 - i % 2 * .6, 1.4, i % 2 == 0 and LOK or WDJ) end end
	return R.duszek(m, { prog = .4, cien = false })
end
-- olbrzymia ryba: osobny typ na każdy kierunek; 0-1 macha ogonem w locie, 2 ma w pysku spławik
function M.ryba(rot, f)
	local o = R.model(rot, 2.2) local b = o:at(0, 0, .5, 0, 1, f == 1 and 14 or -14) b:m(0, 0, 0, 6, 12, 6, GLJ) b:m(0, 0, 1, 7.4, 10, 4, GLJ) b:m(0, 0, 5.6, 4.4, 9, 1.4, GL) b:m(0, 0, -.8, 4.6, 10, 1.6, MEJ) b:m(0, -6.4, .8, 5.4, 3, 4.6, GLJ) for i = 0, 3 do for q = -1, 1, 2 do b:m(q * 3.8, -2 + i * 2.2, 1.8 + i % 2 * 1.6, .4, 1.4, 1.2, WDJ) end end
	b:m(0, -7.8, .4, 5, 1.4, f == 2 and 3.4 or 2.6, CZC) b:m(0, -7.6, 3.4, 5.4, 2, 1.4, GLJ) b:m(0, -7.8, -.4, 5.4, 2, 1.2, MEJ) for i = -1, 1 do b:m(i * 1.6, -8.6, .8, .8, .5, 1, PAP) b:m(i * 1.6, -8.6, 2.6, .8, .5, 1, PAP) end
	for q = -1, 1, 2 do tarcza(b, q * 3.2, -5.6, 4.6, 3, 1, PAP) b:m(q * 3.2, -6.3, 3.9, 1.2, .5, 1.4, INK) b:m(q * 3.6, -5.6, 6, .8, 2.6, .8, GL) b:at(q * .38, .1, .2, 0, 1, 0, q * (f == 1 and 70 or 30)):m(0, 0, 0, 1.2, 3.4, 4.4, ZF) end
	b:m(0, 1, 6.6, 1.2, 6, 2.6, ZF) b:m(0, 2.6, 8.8, 1.2, 3, 1.4, ZFJ) local t = b:at(0, .6, .3, f == 1 and 24 or -24) t:m(0, 1, -1, 3, 3.4, 3.4, GLJ) t:m(0, 3.6, -3.4, 1.4, 3, 8.4, ZF) t:m(0, 5, -4.4, 1.2, 1.6, 3, ZFJ) t:m(0, 5, 3.4, 1.2, 1.6, 3, ZFJ)
	if f == 2 then kr(b, 0, -9.4, .6, 3.4, 1.6, CZ) kr(b, 0, -9.4, 2.2, 3, 1.4, SNJ) end
	return R.duszek(o, { prog = .55 })
end
for k = 0, 7 do B.POC["i3ryba" .. k] = function(f) return M.ryba(k * 45, f % 3) end end
-- spławik: 0-1 buja się, 2 ryba już go widzi
function B.POC.i3splaw(f) local o = R.model(45, 2) kr(o, 0, 0, 0, 10, .4, LOK) kr(o, 0, 0, .2, 7 - f % 2, .4, WD) local b = o:at(0, 0, f == 2 and .1 or f * .05, 0, 1, 0, f % 2 * 16 - 8) kr(b, 0, 0, 0, 5, 2.2, SNJ) kr(b, 0, 0, 2, 5.6, 2, CZ) kr(b, 0, 0, 3.9, 4, 1.4, CZ) b:m(-1.4, -2.4, 2.8, 1, .6, 1, CZJ) b:m(0, 0, 5, 1, 1, 3, ZL) for q = -1, 1, 2 do b:m(q * 1.2, -2.7, 1, .9, .4, 1.2, INK) end if f == 2 then b:m(0, -.4, 9, 1.2, .8, 3, CZ) b:m(0, -.4, 7.6, 1.2, .8, 1, CZ) end return R.duszek(o, { prog = .4 }) end
-- hak z robakiem w hełmie
function B.POC.i3hak(f) local o = R.model(45, 1.7) local b = o:at(0, 0, .3, f * 40) b:m(0, 0, 2, 1.3, 1.3, 6, MEJ) kr(b, 0, 0, 7.4, 2.6, 1, ME) b:m(1.4, 0, 0, 4, 1.3, 1.4, MEJ) b:m(3, 0, .6, 1.3, 1.3, 3.4, MEJ) b:m(3.4, 0, 3.6, 2, 1.3, 1, MEJ) for i = 0, 2 do b:m(i % 2 * 1 - .5, -.4, 1.4 + i * 1.7, 2.2, 2.2, 1.8, i == 1 and RO or CZJ) end for q = -1, 1, 2 do b:m(q * .5, -1.6, 5, .5, .3, .8, INK) end return R.duszek(o, { prog = .4 }) end
-- płetwa piły, która tnie lód od spodu
function B.POC.i3zeby(f) local o = R.model(45, 1.8) for i = 0, 5 do local a = i * 1.05 + f o:m(cos(a) * 3.6, sin(a) * 3.6, (i + f) % 3, 1.6, 1.6, 1.4, i % 2 == 0 and LOK or SNJ) end local b = o:at(0, 0, f % 2 * .14) b:m(0, 0, 0, 5, 1, 4, MEJ) b:m(-.6, 0, 3.8, 3.4, 1, 2.4, MEJ) b:m(-1.2, 0, 6, 1.8, 1, 1.6, MEJ) for i = 0, 2 do b:m(2.8 - i * .7, 0, i * 2.2, 1.2, 1, 1.4, ME) end return R.duszek(o, { prog = .4 }) end
-- wycięta kra: woda i pływające kawałki
function B.POC.i3kolo(f) local m = R.model(45, 2.1) local o = m:at(0, -1.078, 0) kr(o, 0, 0, 0, 28, .3, WDC) kr(o, 0, 0, .2, 25, .2, WD) for i = 0, 5 do local a = i * 1.05 + f * .05 local r = 4 + i % 3 * 3 o:at(cos(a) * r * .1, sin(a) * r * .1, .03, i * 34 + f * 4):m(0, 0, 0, 4.4 - i % 2, 3.6, .8, i % 2 == 0 and LOJ or LOK) end return R.duszek(m, { prog = .35, cien = false }) end
-- sieć: osobny typ na każdy kierunek
for k = 0, 7 do B.POC["i3siat" .. k] = function(f) local o = R.model(k * 22.5, 1.7) local d = f % 2 * .6 for i = -1, 1 do o:m(i * 3.4, 0, 1, .8, .8, 11, KO) end for i = 0, 3 do o:m(0, -d, 1 + i * 3.4, 10, .8, .8, i == 3 and DRJ or KO) end for q = -1, 1 do kr(o, q * 3.4, 0, 0, 2.4, 1.6, ME) end kr(o, 0, 0, 11.6, 3, 2, CZ) return R.duszek(o, { prog = .35 }) end end
-- cień pod lodem i sama wielka: pierwszy leży płasko
for k = 0, 7 do B.POC["i3cienw" .. k] = function(f) local o = R.model(k * 45, 2.3) o:m(0, 0, 0, 8, 22, .3, INK) o:m(0, -2, 0, 12, 15, .3, INK) o:m(0, -2, .1, 9, 12, .3, GLC) local t = f % 2 * 2 - 1 o:m(t * 1, 13, 0, 3.4, 5, .3, INK) o:m(t * 2, 16, 0, 11, 3, .3, INK) for q = -1, 1, 2 do o:at(q * .7, -.1, 0, q * -40):m(0, 0, 0, 3, 7, .3, INK) o:m(q * 3, -8, .3, 1.4, 1.4, .2, ZL) end return R.duszek(o, { prog = .3, cien = false }) end end
function M.wielka(f)
	local o = R.model(45, 2.6) local b = o:at(0, 0, f == 0 and .2 or .4, 0, 1, f == 0 and -62 or f == 1 and -20 or 30) b:m(0, 0, 0, 10, 16, 8, GLJ) b:m(0, 0, 1, 12, 13, 6, GLJ) b:m(0, 0, 7.4, 8, 12, 1.6, GL) b:m(0, -1, -1, 9, 14, 2, SNJ) for i = -1, 1 do b:m(i * 2.4, -2, -1.4, .7, 10, .6, SNC) end b:m(0, -8.4, 0, 9, 2, 1.6, SNJ) b:m(0, -8.6, 1.4, 8, 1, 1.4, CZC) b:m(0, -8.4, 2.6, 9.4, 2, 4, GLJ)
	for q = -1, 1, 2 do b:m(q * 6, -4.6, 3, .6, 1.8, 1.8, PAP) b:m(q * 6.3, -4.8, 3.2, .4, 1, 1.2, INK) b:at(q * .56, -.1, .1, 0, 1, 0, q * 60):m(0, 0, 0, 1.8, 5, 7, GL) b:m(q * 2, -9.5, 4, .7, .4, .7, INK) end b:at(.3, -.3, .9, 0, 1, 0, 30):m(0, 0, 0, 1, 1, 7, DR) kr(b, 3, -1, 8.8, 3, 1.4, CZ) -- stara wędka w grzbiecie i czyjś spławik
	local t = b:at(0, .8, .3, 0, 1, 20) t:m(0, 2, 0, 6, 5, 5, GLJ) t:m(0, 5.4, 1, 3.6, 4, 3, GLJ) for q = -1, 1, 2 do t:at(q * .1, .78, .2, q * -30):m(q * 2, 0, 0, 6, 3.4, 1.4, GL) end for i = 0, 4 do o:m(cos(i * 1.26) * 13, sin(i * 1.26) * 10, i % 2 * 3, 3, 3, 3, i % 2 == 0 and LOK or WDJ) end
	return R.duszek(o, { prog = .7 })
end
function B.POC.i3wielka(f) return M.wielka(f % 3) end
-- mała rybka w jego czapce, siedzi na stołku z wędką
function M.nowy(f)
	local o = R.model(45, 2.2) for i = 0, 2 do local a = i * 2.09 + .5 o:at(cos(a) * .26, sin(a) * .26, 0, 0, 1, sin(a) * -10, cos(a) * 10):m(0, 0, 0, 1.3, 1.3, 4.6, DRC) end kr(o, 0, 0, 4, 8, 1.3, DR) kr(o, 0, 0, 5.1, 7, .5, DRJ) local b = o:at(0, 0, .56 + f % 2 * .04) b:m(0, 0, 0, 3.4, 3, 6, ZL) b:m(0, 0, 1, 4.4, 2.6, 4, ZL) b:m(0, 1.6, 0, 1, 2, 3, ZLC) for q = -1, 1, 2 do b:m(q * 1.2, -1.7, 3.4, 1.4, .4, 1.6, PAP) b:m(q * 1.1, -1.9, 3.5, .7, .3, 1.1, INK) b:at(q * .22, 0, .2, 0, 1, 0, q * 60):m(0, 0, 0, 1, 1.8, 2.4, ZLC) end b:m(0, -1.7, 1.8, 1.4, .4, .8, CZ) kr(b, 0, 0, 5.4, 6.4, 1.4, SNJ) kr(b, 0, 0, 6.6, 5.4, 2, CH) for q = -1, 1, 2 do b:m(q * 2.8, 0, 2.4, .9, 2, 3.4, CHC) end
	local w = b:at(-.3, -.1, .3, 0, 1, 40) for i = 0, 4 do w:m(0, 0, i * 2.6, .8, .8, 2.7, i % 2 == 0 and DR or DRJ) end return R.duszek(o, { prog = .5 })
end
function M.linka(f) local o = R.model(45, 1.4) o:m(0, 0, 0, .9, .9, .9, f == 0 and SNJ or LOJ) return R.duszek(o, { prog = .2, cien = false }) end
B.M = M

-- ---------- lista ----------
B.T = { i3dziad = { n = "OLD MAN FROSTBITE", hp = 450000, bije = 4.1, exp = 400, zl = { 1150, 1500 }, r = 1.7, wys = 5, pas = 7.2, prog = 40, hoj = 6, od = 40, odr = 0, panc = 25, boss = true, dud = true, kol = { ZL, ZLC, SNJ, CH, ZF } } }
B.STANY = { "i3haki", "i3polow", "i3pila", "i3zupa", "i3dmuch", "i3siec", "i3ten", "i3wciag", "i3kostka", "i3opar", "i3gniewd", "i3spi", "i3szok", "i3nowy" }
local LOD, WOD = { LOJ, LOK, LO }, { WDJ, LOK, WD }
local SILA = { 1, 1.1, 1.22 }
local G_, Be_, K_ = nil, nil, nil
local function klot(r) return floor((r + 720) / 22.5 + .5) % 8 end
local function k8(r) return floor((r + 720) / 45 + .5) % 8 end
-- sześć przerębli dookoła, zawsze w tych samych miejscach
local function dziura(m, i) local a = math.rad(25 + i * 60) return m.dx + cos(a) * 11.4, m.dy + sin(a) * 11.4 end

-- pociski z ujemnym czasem czekają tu na swoją kolej (silnik ruszyłby je od razu)
local cze = {}
local function puszczaj(poc, dt) for i = #cze, 1, -1 do local p = cze[i] p.cz -= dt if p.cz <= 0 then table.remove(cze, i) if p.kto.hp > 0 and p.dl > 0 then table.insert(poc, p) end end end end
function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	local function rzuc(p) if p.t < 0 then p.cz, p.t = -p.t, 0 table.insert(cze, p) else table.insert(poc, p) end end
	G_, Be_, K_ = G, Be, N.kot
	local cRO, cLK, cWD = O.c(CZJ), O.c(LOK), O.c(WDJ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .5, .35 })[w.fazaB or 1] end
	local function wsrod(w, X, Y, r) local a, b = X - w.dx, Y - w.dy local l = sqrt(a * a + b * b) if l > r then return w.dx + a / l * r, w.dy + b / l * r end return X, Y end
	local function kasuj(w) table.clear(cze) for _, p in poc do if p.lz == w then p.dl = 0 end end end
	local function plusk(x, y, g) sypnij(x, y, 1.4, 14, WOD, 7) G.dzwiek("g_p2chlup", g or .8, .8) end
	local S = {}

	-- CAST AND YANK: hak leci za kotka, a potem po tej samej linii wraca do dziadka i zgarnia, co po drodze
	function S.i3haki(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.nT = true, 0, .3 end
		if q.ile == 0 and d > 8 and w.t < .8 then w.t = min(w.t, .2) q.doj = (q.doj or 0) + dt if q.doj < 1 then obrot(w, G.cel(w, dx, dy), 500 * dt) N.gonKota(w, dx, dy, 8, dt) return end end
		q.doj = nil w.kx, w.ky = 0, 0
		if q.ile < fa and w.t > q.nT then
			q.ile += 1 w.rot = G.cel(w, dx, dy) q.cT = w.t q.nT = w.t + 1.05 G.dzwiek("g_p3smig", .8, .9)
			local il = fa == 3 and q.ile == 3 and 1 or 0
			for k = -il, il do
				local r = w.rot + k * 24 local a, b = G.kier(r) local l = min(13, d + 2.8) local X, Y = wsrod(w, w.x + a * l, w.y + b * l, 16.4) local u, v = w.x - X, w.y - Y l = max(1, sqrt(u * u + v * v)) local r2 = G.kat(u, v) a, b = u / l, v / l
				rzuc({ typ = "i3hak", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .42, kto = w, lz = w, linka = true, fr = function(p) return floor(p.t * 14) % 3 end })
				rzuc({ typ = "i3hak", x = X, y = Y, z = .1, t = -.42, dl = .5, stoi = true, kto = w, lz = w, linka = true, fr = function() return 0 end })
				Be.strefa(X, Y, 1.15, .42, sila(w, 15, 19), w, function(x, y) sypnij(x, y, .7, 6, LOD, 5) G.dzwiek("g_lod", .4, 1.5) end)
				Be.pas(X, Y, r2, l, .85, .9, 0, w, function() if w.hp <= 0 or w.stan ~= "i3haki" then return end G.dzwiek("g_p3smig", 1, 1.3) rzuc({ typ = "i3hak", x = X, y = Y, z = .2, vx = a * 24, vy = b * 24, t = 0, dl = l / 24, dmg = sila(w, 23, 28), kto = w, lz = w, r = 1, przez = true, linka = true, fr = function(p) return floor(p.t * 20) % 3 end }) end, {})
			end
		end
		if q.ile >= fa and w.t > q.nT + .45 then wolny(w) end
	end
	-- THE BIG CATCH: ryba za rybą, a spławik leży i czeka na frajera
	function S.i3polow(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum, q.ile, q.nT, q.zl, q.ry = true, 0, 1.1, nil, nil
			local a = los(0, 6.28) local X, Y = wsrod(w, w.x + dx + cos(a) * 3.6, w.y + dy + sin(a) * 3.6, 8) q.sx, q.sy = X, Y
			rzuc({ typ = "i3splaw", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .5, kto = w, lz = w, linka = true, fr = function(p) return floor(p.t * 10) % 2 end })
			rzuc({ typ = "i3splaw", x = X, y = Y, z = 0, t = -.5, dl = 30, stoi = true, kto = w, lz = w, linka = true, spl = true, fr = function(p) return q.zl and 2 or floor(p.t * 3) % 2 end }) G.dzwiek("rzut", .7, 1.2)
		end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local n = 3 + fa
		if q.ile < n and w.t > q.nT and not q.zl then
			q.ile += 1 q.nT = w.t + (fa == 1 and 1.7 or fa == 2 and 1.45 or 1.25)
			-- dziura: im dalej od kotka, tym chętniej; nie ta, z której skoczyła poprzednia
			local kx, ky = w.x + dx, w.y + dy local naj, nr = -1, 0 for i = 0, 5 do local x, y = dziura(w, i) local l = sqrt((x - kx) ^ 2 + (y - ky) ^ 2) + los(0, 8) if i ~= q.ost and l > naj and (x - kx) ^ 2 + (y - ky) ^ 2 > 20 then naj, nr = l, i end end q.ost = nr
			local hx, hy = dziura(w, nr) local u, v = kx - hx, ky - hy local l = max(1, sqrt(u * u + v * v)) u, v = u / l, v / l
			-- dokąd potem: dziura najbardziej na przedłużeniu lotu
			local np, cel = -9, 0 for i = 0, 5 do if i ~= nr then local x, y = dziura(w, i) local a, b = x - kx, y - ky local m = max(.1, sqrt(a * a + b * b)) local c = (a * u + b * v) / m if c > np then np, cel = c, i end end end
			local tx, ty = dziura(w, cel) local T, r = 1.02, G.kat(u, v)
			q.bul = nr q.bulT = w.t
			-- czy na drodze leży spławik
			local sa, sb = q.sx - hx, q.sy - hy local po, bo = sa * u + sb * v, abs(sa * v - sb * u) local zje = po > 1 and po < l + .8 and bo < 1.5
			G.dzwiek("g_babelki", .8, .7) Be.pas(hx, hy, r, l, .55, T, 0, w, nil, { kolor = zje and cRO or cWD })
			local function leci(x, y, X, Y, dl, t0, sp) rzuc({ typ = "i3ryba" .. k8(G.kat(X - x, Y - y)), x = x, y = y, z = .4, X0 = x, Y0 = y, X = X, Y = Y, t = t0, dl = dl, kto = w, lz = w, fr = function(p) return sp and 2 or floor(p.t * 10) % 2 end }) end
			if zje then
				q.zl = { hx = hx, hy = hy, tx = tx, ty = ty, T = w.t + T - .5 + .45 } local e = max(.2, po / l) leci(hx, hy, q.sx, q.sy, .5, -(T - .5), false)
			else
				leci(hx, hy, kx, ky, .56, -(T - .56), false)
				Be.strefa(kx, ky, 2.3, T, sila(w, 26, 32), w, function(x, y) G.wstrzas(5) G.dzwiek("g_p1plask", 1.1, .7) plusk(x, y, .6) if w.hp > 0 then leci(x, y, tx, ty, .5, 0, false) Be.strefa(tx, ty, 1.9, .5, sila(w, 15, 19), w, function(a, b) plusk(a, b) end, cWD) end end)
			end
			Be.strefa(hx, hy, 1.7, T - .56, sila(w, 14, 18), w, function(x, y) plusk(x, y) end, cWD)
		end
		if q.zl and w.t > q.zl.T then for _, p in poc do if p.spl and p.lz == w then p.dl = 0 end end stan(w, "i3wciag") return end
		if q.ile >= n and w.t > q.nT + .5 then for _, p in poc do if p.spl and p.lz == w then p.dl = 0 end end wolny(w, .4) end
	end
	-- przynęta zadziałała: ryba ciągnie jego
	function S.i3wciag(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		local z = q.zl if not z then wolny(w) return end
		if not w.bum then w.bum, q.x0, q.y0 = true, w.x, w.y w.rot = G.kat(q.sx - w.x, q.sy - w.y) G.dzwiek("g_p5skrz", 1, 1.4) rzuc({ typ = "i3ryba" .. k8(G.kat(z.tx - q.sx, z.ty - q.sy)), x = q.sx, y = q.sy, z = .4, X0 = q.sx, Y0 = q.sy, X = z.tx, Y = z.ty, t = 0, dl = .7, kto = w, lz = w, linka = true, fr = function() return 2 end }) end
		if w.t > .7 and not q.plu then q.plu = true plusk(z.tx, z.ty, 1.1) G.krag(z.tx, z.ty, 3, .4, cWD) end
		if w.t > .35 then local e = min(1, (w.t - .35) / .75) e = e * e w.x, w.y = q.x0 + (z.tx - q.x0) * e, q.y0 + (z.ty - q.y0) * e w.rot = G.kat(z.tx - q.x0, z.ty - q.y0) w.z = sin(e * pi) * 1.4 end
		if w.t > 1.12 and not q.pod2 then q.pod2 = true plusk(z.tx, z.ty, 1.3) G.wstrzas(5) end
		if w.t > 1.1 then w.gl, w.pod = 1, true end
		if w.t > 1.9 then w.gl, w.pod, q.plu, q.pod2, q.zl = nil, nil, nil, nil, nil local X, Y = w.dx + (z.tx - w.dx) * .62, w.dy + (z.ty - w.dy) * .62 w.x, w.y = X, Y w.hp = max(w.mhp * .02, w.hp - w.mhp * .02) plusk(z.tx, z.ty, 1) stan(w, "i3kostka") end
	end
	function S.i3kostka(w, dt) w.kx, w.ky = 0, 0 if not w.bum then w.bum = true G.wstrzas(6) G.dzwiek("rozbicie", .7, .7) sypnij(w.x, w.y, 1.8, 20, LOD, 7) end if w.t > 4.6 then G.dzwiek("rozbicie", 1.1, 1) sypnij(w.x, w.y, 2, 34, LOD, 9) G.wstrzas(4) wolny(w, .4) end end
	-- CUTTING ICE: piła tnie krąg pod nogami; gdy zrobi pełne koło, kra się przewraca
	function S.i3pila(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 160 * dt)
		if not w.bum then w.bum, q.ile = true, 0 end
		local n, tem = fa == 1 and 2 or 3, fa == 3 and 1.15 or 1.45
		if q.ile < n and w.t > .35 + q.ile * tem then
			q.ile += 1 local X, Y = wsrod(w, w.x + dx, w.y + dy, 14.5) local T, a0, s, RO_ = 1.5, los(0, 6.28), los(0, 1) < .5 and 1 or -1, 3
			for i = 0, 15 do local a = a0 + s * i * 2 * pi / 16 local x, y = X + cos(a) * RO_, Y + sin(a) * RO_ local t0 = i * T / 16
				rzuc({ typ = "i3zeby", x = x, y = y, z = 0, t = -t0, dl = .16, stoi = true, kto = w, lz = w, fr = function(p) return i % 3 end }) if i % 2 == 0 and i > 2 then Be.strefa(x, y, .95, t0 + .05, sila(w, 13, 17), w, nil, cWD) end end
			G.dzwiek("g_p5skrz", .9, .8)
			Be.strefa(X, Y, RO_, T + .1, sila(w, 32, 38), w, function(x, y) G.wstrzas(6) plusk(x, y, 1.2) G.dzwiek("g_lod", 1, .7) sypnij(x, y, 2.8, 24, LOD, 7) rzuc({ typ = "i3kolo", x = x - 1.6, y = y + 1.6, z = 0, t = 0, dl = 4.5, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 3) % 2 end }) Be.kaluza(x, y, RO_, 4.5, { ef = "mroz", dmg = sila(w, 5, 7), kolor = cWD, moc = .15 }) end)
		end
		if floor(w.t / .3) ~= floor((w.t - dt) / .3) then G.dzwiek("g_p5skrz", .35, 1.3) end
		if w.t > .35 + (n - 1) * tem + 1.9 then wolny(w, .4) end
	end
	-- HOT SOUP: pije; kto go w tym czasie porządnie szturchnie, ten widzi, jak dziadek parzy sobie język
	function S.i3zupa(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 if not w.bum then w.bum, q.hp = true, w.hp end
		if w.t > .3 and w.hp < q.hp - w.mhp * .016 then stan(w, "i3opar") return end
		if w.t > 2.5 then stan(w, "i3dmuch") end
	end
	function S.i3opar(w, dt) w.kx, w.ky = 0, 0 if not w.bum then w.bum = true G.dzwiek("g_p1plask", 1, 1.2) sypnij(w.x, w.y, 1.4, 16, { ZLC, SNJ, CZJ }, 6) end w.z = abs(sin(w.t * 7)) * .5 if w.t > 3.4 then wolny(w, .3) end end
	-- wypił do dna: zieje parą, w lewo, w prawo i z powrotem
	function S.i3dmuch(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.r0, q.str = true, 0, G.cel(w, dx, dy), los(0, 1) < .5 and 1 or -1 end
		local n, tem = 3 + fa, fa == 3 and .5 or .6
		if q.ile < n and w.t > .15 + q.ile * tem then
			q.ile += 1 if q.ile == 4 then q.r0, q.str = G.cel(w, dx, dy), -q.str end local k = (q.ile - 1) % 3 - 1 local r = q.r0 + q.str * k * 44 w.rot = r
			Be.stozek(w.x, w.y, r, 23, 11, .72, sila(w, 24, 29), w, function(X, Y) G.dzwiek("g_p2deszcz", .7, 1.5) local a, b = G.kier(r) for i = 1, 4 do sypnij(X + a * i * 2.4, Y + b * i * 2.4, .5 + i * .3, 5, { SNJ, PAP, CZJ }, 4) end end, { od = 1, kolor = cRO, ef = "ogien" })
		end
		if w.t > .15 + n * tem + .7 then wolny(w, .4) end
	end
	-- MIND THE NET: sieć przez całe jezioro, ale stara i dziurawa
	function S.i3siec(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 if not w.bum then w.bum, q.ile, q.ka = true, 0, floor(los(0, 16)) * 22.5 G.dzwiek("g_p1wir", .8, .8) end
		local n = fa
		if q.ile < n and w.t > .4 + q.ile * 2.1 then
			q.ile += 1 local r = q.ka + q.ile * 90 local a, b = G.kier(r) local V, T0 = 7.6, 1.05 local typ = "i3siat" .. klot(r)
			-- dwie dziury, jedna zawsze w pobliżu kotka
			local kx, ky = w.x + dx - w.dx, w.y + dy - w.dy local g1 = max(-12, min(12, -kx * b + ky * a + (los(0, 1) < .5 and -1 or 1) * los(3, 5))) local g2 = g1 > 0 and g1 - los(9, 12) or g1 + los(9, 12)
			for i = -10, 10 do local u = i * 1.65 if abs(u - g1) > 2 and abs(u - g2) > 2 then
				local X, Y = w.dx - a * 16.5 - b * u, w.dy - b * 16.5 + a * u if u * u < 280 then
					rzuc({ typ = typ, x = X, y = Y, z = 0, t = 0, dl = T0, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 6 + i) % 2 end })
					rzuc({ typ = typ, x = X, y = Y, z = 0, vx = a * V, vy = b * V, t = -T0, dl = 33 / V, dmg = sila(w, 25, 30), kto = w, lz = w, r = 1, przez = true, fr = function(p) return floor(p.t * 8 + i) % 2 end })
				end end end
			for _, g in { g1, g2 } do Be.pas(w.dx - a * 16.5 - b * g, w.dy - b * 16.5 + a * g, r, 33, 1.5, 1.5, 0, w, nil, { kolor = cLK }) end
			q.cT = w.t G.dzwiek("g_p2fala", .8, .8)
		end
		if w.t > .4 + (n - 1) * 2.1 + 3.6 then wolny(w, .3) end
	end
	-- THE ONE THAT GOT AWAY: ta największa. Najpierw tylko cień pod lodem, który wybrzusza podłogę, potem cała
	function S.i3ten(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 160 * dt)
		if not w.bum then w.bum, q.ile, q.ka = true, 0, los(0, 360) end
		local n, tem = 3, 1.5
		if q.ile < n and w.t > .5 + q.ile * tem then
			q.ile += 1 local r = q.ka + q.ile * 110 local a, b = G.kier(r) local kx, ky = w.x + dx - w.dx, w.y + dy - w.dy local e = kx * a + ky * b local s2 = sqrt(max(9, e * e - (kx * kx + ky * ky) + 268)) local X, Y, l = w.dx + kx - a * (e + s2), w.dy + ky - b * (e + s2), 2 * s2
			G.dzwiek("g_wieloryb", .8, .9) local V = 19
			rzuc({ typ = "i3cienw" .. k8(r), x = X, y = Y, z = 0, vx = a * V, vy = b * V, t = -.5, dl = l / V, dmg = 0, r = 0, kto = w, lz = w, przez = true, fr = function(p) return floor(p.t * 6) % 2 end })
			for i = 0, floor(l / 3) do local u = i * 3 Be.strefa(X + a * u, Y + b * u, 2.05, .85 + u / V, sila(w, 24, 29), w, function(x, y) sypnij(x, y, 1.6, 9, LOD, 7) if i % 2 == 0 then G.dzwiek("g_lod", .6, .7 + i * .04) G.wstrzas(3) end end, i % 2 == 0 and cWD or nil) end
		end
		if q.ile == n and not q.fin and w.t > .5 + n * tem + .5 then
			q.fin = true local X, Y = wsrod(w, w.x + dx, w.y + dy, 13) G.dzwiek("g_wieloryb", 1.2, .6)
			rzuc({ typ = "i3cienw2", x = X, y = Y, z = 0, t = 0, dl = 1.3, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 8) % 2 end })
			Be.strefa(X, Y, 4.7, 1.45, sila(w, 36, 42), w, function(x, y) G.wstrzas(10) plusk(x, y, 1.4) G.dzwiek("wielkie", 1.2, .6) sypnij(x, y, 4, 50, LOD, 10) rzuc({ typ = "i3wielka", x = x, y = y, z = .4, X0 = x, Y0 = y, X = x + 1.2, Y = y - 1.2, t = 0, dl = 1.1, kto = w, lz = w, fr = function(p) return p.t < .4 and 0 or p.t < .75 and 1 or 2 end }) Be.fala(x, y, 4.6, 14, 9, sila(w, 18, 22), w, {}) end)
		end
		if q.fin and w.t > .5 + n * tem + 4.4 then q.fin = nil wolny(w, .4) end
	end
	function S.i3gniewd(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, w.gl, q.sp, q.nr, q.ile, w.z = true, true, nil, 0, 1, 0, 0 q.zl, q.fin, q.plu, q.pod2, q.doj = nil, nil, nil, nil, nil kasuj(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 6 and w.t > .2 + q.ile * .2 then local x, y = dziura(w, q.ile) q.ile += 1 plusk(x, y, .7) G.krag(x, y, 2.6, .4, cWD) sypnij(x, y, 1.4, 16, WOD, 10) G.wstrzas(3) end
		if w.t > 1.65 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i3polow", "i3pila", "i3zupa" }, { "i3siec", "i3polow", "i3zupa", "i3pila" }, { "i3ten", "i3polow", "i3siec", "i3pila", "i3zupa" } }
	function RU.i3dziad(w, dt, dx, dy, d, gon)
		w.t += dt
		puszczaj(poc, dt)
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i3gniewd" and w.stan ~= "i3wciag" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i3gniewd") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4.6 then w.stan = "idzie" N.gonKota(w, dx, dy, 5, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i3haki") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- napisy i przeręble, każdy u siebie ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i3dziad" then return w end end return nil end
local st_, mj = nil, nil
local function odepchnij(x, y, r) local a, b = K_.x - x, K_.y - y local l = a * a + b * b if l < r * r and l > .0001 then l = sqrt(l) G_.rusz(K_, a / l * (r - l), b / l * (r - l)) end end
function B.krok(dt)
	local w = szukaj() local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if w then mj = mj or { dx = w.dx, dy = w.dy } end
	if st ~= st_ then st_ = st
		local Ka = require(script.Parent.Kampania)
		if st == "i3polow" then pcall(function() Ka.baner("THE BIG CATCH!", "put the red float in the way", O.c(CZJ)) end)
		elseif st == "i3wciag" then pcall(function() Ka.napis("HE GOT A BITE!", O.c(WDJ)) end)
		elseif st == "i3zupa" then pcall(function() Ka.napis("SPILL HIS SOUP!", O.c(ZL)) end)
		elseif st == "i3ten" then pcall(function() Ka.baner("THE ONE THAT GOT AWAY!", "it came back", O.c(WDJ)) end) end
	end
	if K_ and K_.hp > 0 and G_ and mj then for i = 0, 5 do local x, y = dziura(mj, i) odepchnij(x, y, 1.15) end end
end
function B.czysc() table.clear(cze) st_, mj = nil, nil end

-- ---------- scenki ----------
-- Drzemie nad wędką i chrapie. Bierze! Wyciąga but. Potem zauważa kotka i pokazuje mu, jaka była duża.
function B.POC.i3but(f) local o = R.model(45, 2) local b = o:at(0, 0, .2, f * 40, 1, 0, 14) b:m(0, .6, 1, 3.4, 3.4, 6, DR) b:m(0, -1.4, 0, 3.4, 5.4, 2.6, DR) b:m(0, -1, -.6, 3.8, 7, .9, INK) b:m(0, .6, 6.6, 4, 4, 1, DRJ) b:m(1.4, -3.4, 2, 1.4, 1, 1, MEJ) for i = 0, 2 do b:m(i * 1.4 - 1.4, -.8, -2.4 - i % 2, .7, .7, 1.4, WDJ) end return R.duszek(o, { prog = .45 }) end
B.SCENKI.i3dziad = { dl = 5.8, im = 4, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.z = 1, nil, 0 w.x, w.y, w.rot = w.dx, w.dy, 45
	if t < 1.5 then w.stan, w.t = "i3spi", t if N.raz("ch" .. floor(t / .75)) then G.dzwiek("g_borsuk", .5, .5) end
	elseif t < 2.5 then w.stan, w.t = "i3haki", 9 if N.raz("bie") then G.dzwiek("g_dzwon", .9, 1.8) G.dzwiek("g_p5skrz", .8, 1.2) end if t > 2.1 and N.raz("but") then G.dzwiek("g_p2chlup", 1, 1) N.pyl(w.x + .8, w.y - 1.6, 1.4, 20, WOD, 7, 1) table.insert(Be_.poc, { typ = "i3but", x = w.x + 1, y = w.y - 2.6, z = .4, X0 = w.x + 1, Y0 = w.y - 2.6, X = w.x - 1.8, Y = w.y - 2.4, t = 0, dl = 1.1, fr = function(p) return floor(p.t * 6) % 3 end }) end
	elseif t < 3.4 then w.stan, w.t = "i3szok", t if N.raz("hm") then G.dzwiek("g_p5kaszel", .8, .8) end
	elseif t < 5.2 then N.ryk(w, "ryk", .7) if N.raz("ry") then G.dzwiek("g_p5kaszel", 1.1, .6) G.wstrzas(5) N.pyl(w.x, w.y, 3, 26, LOD, 8, 2) end
	else w.stan, w.t = "stoi", t end
end }
-- Nareszcie bierze naprawdę! Ryba wciąga go do przerębla razem z wędką. Na stołku siada mała rybka w jego czapce i zarzuca wędkę.
B.SMIERC = { i3dziad = { dl = 5.4, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.rot, w.pod = w.sx, w.sy, 45, nil
	if t < 1.4 then w.z, w.stan, w.t = 0, "i3haki", 9 if N.raz("b") then G.dzwiek("g_dzwon", 1, 1.8) for _, p in Be_.poc do if p.lz then p.dl = 0 end end end if N.raz("t" .. floor(t / .35)) then G.dzwiek("g_p5skrz", .7, 1.1 + t * .2) G.wstrzas(1 + t) end w.x = w.sx + sin(t * 40) * .05
	elseif t < 2.4 then local e = (t - 1.4) w.stan, w.t, w.rot = "i3wciag", t, 45 w.x, w.y, w.z = w.sx + e * 1.8, w.sy - e * 1.8, sin(e * pi) * 2 w.gl = max(0, e - .75) * 4 if e > .8 and N.raz("pl") then G.dzwiek("g_p2chlup", 1.3, .7) G.wstrzas(6) N.pyl(w.sx + 1.8, w.sy - 1.8, 1.6, 22, WOD, 9, .5) end
	else w.stan, w.t, w.z, w.gl = "i3nowy", t, 0, t > 4.7 and min(1, (t - 4.7) / .6) or nil if N.raz("no") then G.dzwiek("g_pop", 1, 1.6) N.pyl(w.x, w.y, 1, 8, WOD, 5, 1) end if t > 3.4 and N.raz("se") then G.dzwiek("g_p2smiech", .5, 1.8) end end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza * .8) % 8
	elseif st == "i3haki" then if q and q.ile == 0 and q.doj then return "idzie", floor(czas * 12) % 8 end local e = q and q.ile and q.ile > 0 and q.cT and t - q.cT or t if t == 9 then return "zarzuca", 2 end return "zarzuca", (not q or q.ile == 0) and 0 or e < .5 and 1 or 2
	elseif st == "i3polow" then return t < .5 and "zarzuca" or "lowi", t < .5 and 1 or floor(czas * 4) % 2
	elseif st == "i3pila" then return "pila", floor(czas * 9) % 4 elseif st == "i3zupa" then return "pije", floor(czas * 4) % 2 elseif st == "i3dmuch" then return "dmucha", floor(czas * 12) % 2
	elseif st == "i3siec" then return "siec", (t < .5 or q and q.cT and t - q.cT > 1.4 and t - q.cT < 2.1 and (q.ile or 0) < (w.fazaB or 1)) and 0 or 1
	elseif st == "i3ten" then return "lowi", floor(czas * 5) % 2 elseif st == "i3wciag" then return t < .3 and "zarzuca" or "wciag", t < .3 and 2 or floor(czas * 12) % 2
	elseif st == "i3opar" or st == "oglusz" then return "opar", floor(czas * 8) % 4
	elseif st == "i3gniewd" or st == "ryczy" then return "gniew", floor(t * 7) % 2
	elseif st == "i3spi" then return "spi", floor(t * 2.4) % 2 elseif st == "i3szok" then return "szok", floor(t * 8) % 2 end
	return "stoi", floor(czas * 2.4) % 4
end
local OSIEM = { lowi = true, pila = true, pije = true, siec = true, gniew = true, opar = true, szok = true, spi = true, wciag = true }
function B.rysuj(w, duszek, czas, r)
	if w.stan == "i3kostka" then local f, st = floor(czas * 14) % 2, w.t > 2.6 return duszek(`i3dzkostka{f}{st and 1 or 0}`, M.kostka, f, st) end
	if w.stan == "i3nowy" then local f = floor(czas * 4) % 2 return duszek("i3nowy" .. f, M.nowy, f) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i3dz{an}{r}/{f}`, M.dziad, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, zarzuca = 3, dmucha = 2 } do for f = 0, n - 1 do d(`i3dz{an}{r}/{f}`, M.dziad, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { lowi = 2, pila = 4, pije = 2, siec = 2, gniew = 2, opar = 4, wciag = 2 } do for f = 0, n - 1 do d(`i3dz{an}{r}/{f}`, M.dziad, r * 22.5, an, f) end end end
	end
	for f = 0, 1 do d(`i3dzspi2/{f}`, M.dziad, 45, "spi", f) d(`i3dzszok2/{f}`, M.dziad, 45, "szok", f) d("i3nowy" .. f, M.nowy, f) for s = 0, 1 do d(`i3dzkostka{f}{s}`, M.kostka, f, s == 1) end end for f = 0, 3 do d("i3przer" .. f, M.dziura, f) end
end
function B.podloga() end
-- przeręble i żyłka od wędziska do wszystkiego, co na niej wisi
function B.duszki(dodaj, duszek, czas)
	if not mj or not K_ then return end
	local w = szukaj() local q = w and type(w.wol) == "table" and w.wol or nil
	for i = 0, 5 do local x, y = dziura(mj, i) if (K_.x - x) ^ 2 + (K_.y - y) ^ 2 < 900 then local bul = q and w.stan == "i3polow" and q.bul == i and w.t < (q.bulT or 0) + .7 local f = (bul and 2 or 0) + floor(czas * (bul and 9 or 2) + i) % 2 dodaj(duszek("i3przer" .. f, M.dziura, f), { x = x - 1.6, y = y + 1.6 }, 0) end end
	if not w or w.hp <= 0 or not Be_ then return end
	local a, b = G_.kier(w.rot) local X, Y, Z = w.x + a * 2.6, w.y + b * 2.6, 3.4 + (w.z or 0)
	for _, p in Be_.poc do if p.linka and p.kto == w and p.t >= 0 and p.t < p.dl then for i = 1, 11 do local e = i / 12 dodaj(duszek("i3linka" .. i % 2, M.linka, i % 2), { x = X + (p.x - X) * e, y = Y + (p.y - Y) * e }, Z + ((p.z or 0) + .6 - Z) * e - 4 * e * (1 - e) * .5) end end end
end
return B
