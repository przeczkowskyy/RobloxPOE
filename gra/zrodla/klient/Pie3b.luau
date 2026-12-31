--!native
--!optimize 2
-- Boss: KRAMPURR. Rogaty zrzęda w swetrze i różowych kapciach. Zbiera do worka zabawki, bo nikt nigdy nie dał mu żadnej, a kotki, które hałasują, wpisuje na listę.
-- Zwykły atak: miotełka ze świerku, trzy świsty, każdy szerszy. Jego pomysł: gołoledź. Dmucha na podłogę i wszystko ślizga się tam, gdzie biegło: kotek też, ale rozpędzony kotek potrafi go podciąć.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.7 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SN, SNC, SNJ, LO, LOC, LOJ, LOK = PAL.i3sni, PAL.i3snic, PAL.i3snij, PAL.i3lod, PAL.i3lodc, PAL.i3lodj, PAL.i3lodk
local SK, SKC, SKJ, WDJ, ZO, ZOJ = PAL.i3ska, PAL.i3skac, PAL.i3skaj, PAL.i3wodj, PAL.i3zor, PAL.i3zorj
local ZF, ZFJ, ZL, ZLC, CZ, CZC, CZJ, RO = PAL.i3zof, PAL.i3zofj, PAL.i3zlo, PAL.i3zloc, PAL.i3czer, PAL.i3czec, PAL.i3czej, PAL.i3roz
local DR, DRC, DRJ, GR, GRJ, CH, CHC, CHJ, ME, MEJ, KO = PAL.i3drz, PAL.i3drzc, PAL.i3drzj, PAL.i3gra, PAL.i3graj, PAL.i3cho, PAL.i3choc, PAL.i3choj, PAL.i3met, PAL.i3metj, PAL.i3kos
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end

-- ---------- wygląd ----------
-- pr = prawa ręka, le = lewa: { pochylenie, uniesienie, zgięcie }; mio = kąt miotełki (brak = nie trzyma); wor = gdzie worek (plecy, otw = otwarty przed nim, kij = wywija nim, pod = pod pachą, nie); no = kroki; siad = siedzi na lodzie
local POZ = {
	stoi = function(f) local s = ({ 0, .4, .8, .4 })[f + 1] return { z = -s * .4, gl = 2 + s * 3, pr = { -30 - s * 4, 22, -54 }, le = { -8, 26 + s * 4, -30 }, mio = 14 + s * 3, jez = s * 14 } end,
	-- człapie, bo kapcie za duże
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { z = abs(cos(a)) * .8, chyl = 10, bok = s * 5, no = s * 34, pr = { -30 - s * 18, 22, -50 }, le = { s * 34, 24, -24 }, mio = 26, jez = s * 26 } end,
	miota = function(f) return ({ { chyl = -12, tul = 34, pr = { -150, 40, -10 }, le = { -40, 40, -40 }, mio = -34, oko = "zly" }, { chyl = 22, tul = -34, pr = { -84, -40, 0 }, le = { 30, 50, -20 }, mio = 92, oko = "zly", ust = true }, { chyl = 22, tul = 40, pr = { -84, 60, 0 }, le = { 20, 60, -20 }, mio = 92, oko = "zly", ust = true } })[f + 1] end,
	-- gołoledź: nabiera powietrza, dmucha na podłogę
	chucha = function(f) return f == 0 and { chyl = -20, gl = -14, z = 1, pr = { -60, 50, -70 }, le = { -60, 50, -70 }, pol = true, oko = "zamk" } or { chyl = 34, gl = 22, z = -1, pr = { 30, 40, -20 }, le = { 30, 40, -20 }, pol = true, dmu = f, oko = "zly" } end,
	-- jedzie w kapciach i macha rękami
	slizg = function(f) local s = f * 2 - 1 return { chyl = 26, bok = s * 9, no = 40, pr = { -90 + s * 50, 60, -10 }, le = { -90 - s * 50, 60, -10 }, oko = "wielkie", ust = true, jez = -60 } end,
	hamuje = function(f) local s = f * 2 - 1 return { chyl = -16 + s * 8, bok = s * 12, no = s * 20, pr = { -90, 86 + s * 20, 0 }, le = { -90, 86 - s * 20, 0 }, oko = "wielkie", ust = true, jez = s * 40 } end,
	worek = function(f) return f == 0 and { chyl = -10, pr = { -76, 20, -20 }, le = { -76, 20, -20 }, wor = "otw", oko = "zly", ust = true } or { chyl = 34, z = -1, no = 30, pr = { -100, 14, 0 }, le = { -100, 14, 0 }, wor = "otw", oko = "zly", ust = true } end,
	kreci = function(f) return { chyl = -18, z = f, no = f * 24 - 12, pr = { -96, -8, 0 }, le = { -96, -8, 0 }, wor = "kij", wf = f, oko = "zly", ust = true, jez = -70 } end,
	rzuca = function(f) return { chyl = 30, tul = -20, no = -26, pr = { -110, 30, 0 }, le = { -110, 0, 0 }, wor = "otw", oko = "zly", ust = true } end,
	-- pusto? zagląda z głową w środku
	zaglada = function(f) return { chyl = 26, gl = 40, pr = { -60, 18, -30 }, le = { -60, 18, -30 }, wor = "otw", oko = "wielkie", jez = f * 20 } end,
	hojny = function(f) return f == 0 and { chyl = -6, tul = 24, pr = { -20, 30, -90 }, le = { 60, 40, -40 }, oko = "zly" } or { chyl = 12, tul = -18, z = 1, pr = { -160, 30, 0 }, le = { -60, 50, -20 }, oko = "wielkie", ust = true, jez = -30 } end,
	-- czyta w okularach
	lista = function(f) return { gl = 14, pr = { -70, 14, -40 }, le = { -120 - f * 20, 50, 0 }, lista = true, oku = true, wor = "plecy", ust = f == 1 } end,
	-- otrzepuje się jak mokry pies
	strzep = function(f) local s = ({ 1, -1, 1, -1 })[f + 1] local d = f < 2 and 1 or -1 return { z = -1, tul = s * 24, chyl = 24, gl = d * 14, bok = s * 6, pr = { -30, 46 + s * 24, 0 }, le = { -30, 46 - s * 24, 0 }, oko = "zamk", jez = s * 80, snieg = true, wor = "nie" } end,
	lampki = function(f) return { z = f * .6, gl = -10, pr = { -168, 30, 0 }, le = { -168, 30, 0 }, sznur = f, oko = "wielkie", ust = true, jez = f * 20 } end,
	-- podcięty: siedzi na lodzie, a nad głową latają dzwonki
	lezyk = function(f) local s = ({ 0, 1, 0, -1 })[f + 1] return { siad = true, bok = s * 7, chyl = -12, gl = -8, pr = { 24, 50, 0 }, le = { 24, 50, 0 }, oko = "x", ust = true, jez = s * 30, gwi = f, wor = "nie", no = s * 10 } end,
	gniew = function(f) return { z = f * 2, chyl = f == 0 and 16 or -14, gl = -8, pr = { -160, 50, -30 }, le = { -160, 50, -30 }, oko = "zly", ust = true, no = f * 30 - 15, jez = f * 40, para = f } end,
	szok = function(f) return { chyl = -14, gl = -10, z = f * .6, pr = { -70, 60, -40 }, le = { -70, 60, -40 }, oko = "wielkie", ust = true, jez = 0 } end,
}
-- zabawki, wspólne dla worka, prezentów i scenek: 0 miś, 1 piłka, 2 kaczka, 3 trąbka, 4 robot
function M.zab(o, k, f)
	if k == 0 then o:m(0, 0, 0, 3.4, 2.8, 3.4, DRJ) o:m(0, -1.5, .6, 2, .4, 2, KO) o:m(0, -.2, 3.2, 3.2, 2.8, 2.8, DRJ) o:m(0, -1.7, 3.6, 1.6, .8, 1.2, KO) o:m(0, -2.2, 4.2, .7, .4, .5, INK) for q = -1, 1, 2 do o:m(q * 1.4, 0, 5.6, 1.3, 1, 1.3, DRJ) o:m(q * .8, -1.7, 4.8, .5, .3, .6, INK) o:m(q * 2, -.4, 1.8 + (f or 0) * q * .6, 1.4, 1.4, 1.6, DRJ) o:m(q * 1.1, -1.4, -.2, 1.4, 1.8, 1.2, DRJ) end o:m(0, -1.6, 2.8, 2, .5, .8, CZ)
	elseif k == 1 then kr(o, 0, 0, .4, 4.6, 3.4, CZ) kr(o, 0, 0, 0, 3.4, 4.2, CZ) kr(o, 0, 0, 1.6, 4.9, 1.1, SNJ) o:m(-1, -2.2, 2.8, 1, .4, .7, PAP)
	elseif k == 2 then o:m(0, .4, 0, 3.4, 4.6, 2.4, ZL) o:m(0, 2.6, 1.6, 2, 1.4, 1.6, ZL) o:m(0, -1.4, 2, 2.6, 2.6, 2.8, ZL) o:m(0, -3.1, 2.6, 1.8, 1.2, .8, CZJ) for q = -1, 1, 2 do o:m(q * 1.3, -2.2, 3.6, .4, .6, .8, INK) o:m(q * 1.8, .6, .8, .5, 2.6, 1.4, ZLC) end
	elseif k == 3 then o:m(0, 1.6, 1.6, 1.2, 5, 1.2, ZL) o:m(0, -1.6, 1.2, 2.2, 1.4, 2.2, ZL) tarcza(o, 0, -2.8, 2.2, 4, 1, ZL) tarcza(o, 0, -3.4, 2.2, 2.6, .3, ZLC) for i = 0, 2 do o:m(0, i * 1.2, 2.8, .7, .7, .9, CZ) end
	else o:m(0, 0, 1, 3.4, 2.6, 3.2, MEJ) o:m(0, -1.4, 1.8, 2, .4, 1.4, ZO) o:m(0, 0, 4.2, 2.8, 2.4, 2.2, ME) o:m(0, -1.3, 5, 2, .4, .8, CZ) o:m(0, 0, 6.4, .5, .5, 1.4, INK) o:m(0, 0, 7.6, 1, 1, 1, CZJ) for q = -1, 1, 2 do o:m(q * 2.2, 0, 1.6 + (f or 0) * q * .6, .9, 1.2, 2.6, ME) o:m(q * .9, 0, 0, 1.2, 1.6, 1.2, ME) end end
end
-- worek: ile = jak wypchany, otw = widać środek
local function wor(s, ile, zab)
	kr(s, 0, 0, 0, 9.6 * ile, 2, DR) kr(s, 0, 0, 1.4, 11.4 * ile, 5, DRJ) kr(s, 0, 0, 6, 9.6 * ile, 2.4, DRJ) kr(s, 0, 0, 8, 6.6, 1.4, DR) kr(s, 0, 0, 8.8, 5.2, .8, CZ) kr(s, 0, 0, 9.4, 7, 1.6, DRJ)
	for q = -1, 1, 2 do s:m(q * 3.2, q * 5.3 * ile, 2.6, 3.2, .8, 3, q == 1 and ZF or CHJ) for i = -1, 1 do s:m(q * 3.2 + i * 1.2, q * 5.8 * ile, 2.2 + abs(i), .4, .4, 1, PAP) end s:m(q * 5.6 * ile, -1, 3.4, .8, 2.8, 2.6, q == 1 and CZJ or ZLC) end
	if zab then M.zab(s:at(-.2, -.1, 1, 24, .9, 0, -14), 0, 0) M.zab(s:at(.26, .12, 1, -30, .8, 0, 24), 3, 0) end
end
-- otwarty worek: paszczą do przodu
local function worOtw(s, zab)
	local w = s:at(0, 0, 0, 0, 1, 0) for _, q in { { 0, 10, 8 }, { -3, 11.4, 9.6 }, { -6, 11, 9.4 } } do tarcza(w, 0, q[1] + 3, 0, q[2], 3.2, DRJ) end tarcza(w, 0, 6.6, 0, 6.4, 2, DR) tarcza(w, 0, -5, 0, 12.4, 1.4, DR) tarcza(w, 0, -5.8, 0, 10, .4, GR) tarcza(w, 0, -6.1, 0, 7.6, .3, INK) for q = -1, 1, 2 do w:m(q * 5.9, 0, -1, .5, 3, 3, q == 1 and ZF or CHJ) if not zab then w:m(q * 1.7, -6.4, -.2, 1.3, .3, 1.5, ZL) end end
end
local function miotla(e, k) local w = e:at(0, 0, -.62, 0, 1, k) w:m(0, 0, -4, 1.4, 1.4, 13, DR) w:m(0, 0, 2, 1.5, 1.5, 1, CZ) w:m(0, 0, 8, 2.6, 2.6, 1.4, CZ) kr(w, 0, 0, 9, 5, 2, CHC) kr(w, 0, 0, 10.6, 7.4, 3, CH) kr(w, 0, 0, 13.2, 6.6, 2.4, CHJ) kr(w, 0, 0, 15.4, 4.8, 2, CH) kr(w, 0, 0, 17.2, 2.8, 1.6, SNJ) for i = 0, 4 do w:m(cos(i * 1.26) * 3.8, sin(i * 1.26) * 3.8, 10.4 + i % 2 * 2.6, 1.3, 1.3, 1.3, i % 2 == 0 and ZL or CZ) end end
-- róg barani: zakręcony do tyłu, w dół i znowu do przodu
local function rog(h, q) local r = h:at(q * .3, .06, .66, 0, 1, -8, q * 34) for i = 0, 8 do local g = 3.3 - i * .27 r:m(0, 0, 0, g, g, 2.2, i % 2 == 0 and KO or DRJ) r = r:at(0, 0, .18, 0, 1, -31, q * 13) end end
function M.kramp(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f) local g = o:at(0, 0, (p.z or 0) * .1 - (p.siad and .62 or 0), p.tul or 0, 1, 0, p.bok or 0)
	local wo = p.wor or "plecy"
	-- nogi w futrze i kapcie z uszami
	for q = -1, 1, 2 do
		local n = g:at(q * .34, 0, 1, 0, 1, p.siad and -84 or (p.no or 0) * -q, p.siad and -q * 16 or 0) n:m(0, 0, -5, 4.6, 4.8, 6.4, SK) n:m(0, .2, -6.6, 5.2, 5.2, 2.6, SKC) for i = -1, 1, 2 do n:m(i * 1.8, -2, -7.2, 1.2, 1, 1.4, SK) end
		local k = n:at(0, 0, -.68, 0, 1, (p.siad and 0 or -(p.no or 0) * -q * .7)) k:m(0, -1.4, -3, 5, 8, 2.4, RO) k:m(0, -3, -1, 4.6, 4.4, 1.6, RO) k:m(0, -5.4, -2.4, 2, .5, 1.2, PAP) k:m(0, -5.7, -1.6, 1, .4, .8, CZ) for i = -1, 1, 2 do k:m(i * 1.5, -5.5, -.9, .8, .4, .9, INK) local u = k:at(i * .13, -.3, .06, 0, 1, -24 - f % 2 * 10, i * 14) u:m(0, 0, 0, 1.4, .9, 3.4, RO) u:m(0, -.5, .5, .7, .2, 2.4, CZJ) end k:m(0, -1.4, -3.4, 5.2, 8.2, .6, CZC)
	end
	local b = g:at(0, 0, .92, 0, 1, p.chyl or 0)
	-- brzuch i sweter w zygzak, na dole dzwonki
	b:m(0, 0, -1.4, 12, 9.4, 3, SK) b:m(0, 0, 0, 14, 11, 5.4, CH) b:m(0, 0, 1, 15, 10, 3.6, CH) b:m(0, 0, 5, 13, 9.6, 5, CH) b:m(0, 0, -.8, 14.4, 11.2, 1.4, CZ)
	for i = -3, 3 do local u = i % 2 == 0 and 0 or 1.1 b:m(i * 1.9, -5.65, 2 + u, 1.9, .3, 1, SNJ) b:m(i * 1.9, 5.55, 2 + u, 1.9, .3, 1, SNJ) b:m(i * 1.9, -5, 5.6, 1, .3, 1, CZJ) end for i = -2, 2 do local u = i % 2 == 0 and 0 or 1.1 for q = -1, 1, 2 do b:m(q * 7.6, i * 1.9, 2 + u, .3, 1.9, 1, SNJ) end end
	for i = -2, 2 do b:m(i * 2.7, -6, -2.2 - (i + f) % 2 * .3, 1.8, 1.6, 1.8, ZL) b:m(i * 2.7, -6.9, -2 - (i + f) % 2 * .3, .7, .2, .6, INK) end for q = -1, 1, 2 do for i = -1, 1 do b:m(q * 7.4, i * 3, -2.2, 1.6, 1.8, 1.8, ZL) end end
	if p.snieg then for i = 0, 7 do local a = i * .8 + f b:m(cos(a) * 7, sin(a) * 5.4, 1 + i % 3 * 3, 3, 2.6, 2.2, SNJ) end end
	-- worek na plecach z zabawkami
	if wo == "plecy" then b:at(0, 0, .5, 0, 1, 0, -36):m(0, -5.2, -7, 1.5, .5, 13.4, DRC) wor(b:at(.12, .86, -.02, 0, 1, 12), 1, true) end
	kr(b, 0, 0, 9.2, 12.4, 2.4, SKJ) for i = 0, 7 do local a = i * pi / 4 + .3 b:m(cos(a) * 5.4, sin(a) * 4.6, 8.4 + i % 2 * .5, 2, 1.8, 1.6, SKJ) end
	local function reka(q, r)
		local a = b:at(q * .68, 0, .82, 0, 1, r[1], -q * r[2]) a:m(0, 0, -4.8, 4.2, 4.4, 5.8, CH) a:m(0, 0, -.2, 4.8, 4.8, 1.6, CH) a:m(0, 0, -5, 4.7, 4.9, 1.2, CZ)
		local e = a:at(0, 0, -.48, 0, 1, r[3]) e:m(0, 0, -4, 3.9, 4, 4.4, SK) e:m(0, .3, -4.6, 4.6, 4.8, 1.8, SKC) e:m(0, 0, -5.4, 4.6, 4.6, 1.4, SNJ) e:m(0, 0, -8.4, 4.4, 4.4, 3.2, ZL) e:m(-q * 2.5, -.4, -7.4, 1.6, 2, 2, ZL) e:m(0, -2.3, -7.4, 1.6, .3, 1.4, SNJ) return e
	end
	local pr, le = reka(-1, p.pr), reka(1, p.le)
	if p.mio then miotla(pr, p.mio - p.pr[1] - p.pr[3] - (p.chyl or 0)) end
	if wo == "otw" then worOtw(b:at(0, -1.12, an == "zaglada" and .3 or .56, 0, 1, an == "zaglada" and 50 or -(p.chyl or 0) * .6), an == "zaglada")
	elseif wo == "kij" then local s = b:at(0, -1.2, .78, 0, 1, 92) kr(s, 0, 0, -2, 4, 3, DR) kr(s, 0, 0, 0, 5, 1.4, CZ) kr(s, 0, 0, 1, 8.4, 3, DRJ) kr(s, 0, 0, 3.6, 12, 7, DRJ) kr(s, 0, 0, 10.4, 9, 2, DR) for i = 0, 3 do local a = i * 1.57 + (p.wf or 0) * .8 s:m(cos(a) * 5.4, sin(a) * 5.4, 5 + i % 2 * 2.4, 2.8, 2.8, 2.8, DRJ) end for q = -1, 1, 2 do s:m(q * 1.8, 6, 6.4 + (p.wf or 0), 1.6, 1.4, 2, DRJ) end end -- ktoś się w nim wierci
	if p.lista then local s = b:at(0, -1.24, .2, 0, 1, -6) s:m(0, 0, 0, 8.4, .5, 9, PAP) s:m(0, 0, 8.6, 9.6, 1.6, 1.6, DRJ) s:m(0, .1, -5, 8, .5, 5.4, PAP) s:m(0, -.6, -6, 8.6, 2.4, 1.6, SNC) for i = 0, 5 do s:m(-.8, .35, 7 - i * 2, 4.4 - i % 2, .2, .7, INK) s:m(2.8, .35, 6.8 - i * 2, 1.1, .2, 1.1, i % 3 == 1 and ZO or CZ) s:m(.8, -.4, 7 - i * 1.9, 4.6 - i % 2 * 1.4, .2, .7, SNC) s:m(-2.8, -.4, 6.8 - i * 1.9, 1.2, .2, 1.2, i % 3 == 1 and ZO or CZ) end end
	if p.sznur then for i = 0, 6 do local u = i / 6 * 2 - 1 o:m(u * 12, -3, 32 - (1 - u * u) * 4, .8, .8, .8, CHC) o:m(u * 12, -3.4, 29.4 - (1 - u * u) * 4, 1.8, 1.6, 2.4, ({ CZ, ZL, WDJ })[(i + p.sznur) % 3 + 1]) end end
	-- głowa
	local h = b:at(0, -.16, 1.12, 0, 1, (p.gl or 0) - (p.chyl or 0) * .5)
	h:m(0, .2, 0, 9.4, 7.8, 7.6, SK) h:m(0, 0, .8, 10.6, 6.8, 4.6, SK) h:m(0, .2, 7.2, 6, 5.4, 1, SKC) for q = -1, 1, 2 do h:m(q * 4.8, -.4, -.6, 2, 5, 2.6, SKJ) h:m(q * 5.4, 0, .4, 1.4, 3.4, 1.8, SKJ) end
	h:m(0, -4.6, .4, 6.4, 3, 3, SKJ) h:m(0, -6, 2.2, 2.2, 1, 1.5, RO) for q = -1, 1, 2 do h:m(q * 2.4, -4.9, .2, 2.4, 2.8, 2.4, SKJ) h:m(q * 4.4, -5, 1.2, 2.6, .4, .4, SNJ) end
	h:m(0, -3.6, -3.2, 5, 2.6, 4, SNC) h:m(0, -3.4, -5, 3.2, 2, 2.4, SN) h:m(0, -3.2, -6.2, 1.6, 1.4, 1.4, SNJ) -- kozia bródka
	if p.dmu then tarcza(h, 0, -6.2, 1, 2.4, .6, INK) elseif p.ust then h:m(0, -6.1, -1, 4.2, .6, 1.8, INK) for q = -1, 1, 2 do h:m(q * 1.5, -6.4, -.1, .9, .4, 1, PAP) end end
	if p.pol then for q = -1, 1, 2 do h:m(q * 4.4, -3.2, .6, 3.4, 3.6, 3.4, SKJ) h:m(q * 5.4, -4, 1.4, 1, 1.4, 1.4, CZJ) end end
	if not p.dmu and not p.pol then local t = h:at(.06, -.6, .02, 0, 1, (p.ust and -16 or 0) + ((p.jez or 0) < -20 and p.jez * .7 or 0), (p.jez or 0) > -20 and (p.jez or 0) * .5 or 0) t:m(0, 0, -3.4, 2.4, 1, 3.8, CZJ) t:m(0, -.1, -5, 2, .9, 2, CZJ) t:m(0, -.6, -3, .4, .2, 2.6, CZ) end -- jęzor
	for q = -1, 1, 2 do
		local ok = p.oko
		if ok == "x" then for c = -1, 1, 2 do h:at(q * .23, -.4, .5, 0, 1, 0, c * 45):m(0, 0, -1.4, .8, .4, 2.8, PAP) end
		elseif ok == "zamk" then h:m(q * 2.3, -3.9, 4.6, 2.6, .5, .6, INK)
		elseif ok == "wielkie" then h:m(q * 2.4, -3.9, 3.8, 3.2, .6, 3.2, PAP) h:m(q * 2.2, -4.2, 4.8, 1.1, .4, 1.3, INK)
		else h:m(q * 2.4, -3.9, 4, 2.7, .6, 2.3, ZL) h:m(q * 2.1, -4.2, 4.2, 1.1, .4, 1.7, INK) end
		h:at(q * .25, -.42, ok == "wielkie" and .76 or .66, 0, 1, 0, q * (ok == "zly" and -24 or ok == "wielkie" and 14 or -8)):m(0, 0, 0, 3.8, 1.4, 1.4, SKC)
		local u = h:at(q * .52, .02, .46, 0, 1, 0, q * (96 + f % 2 * 6)) u:m(0, 0, 0, 2.6, 1.4, 3.4, SK) u:m(0, -.5, .4, 1.4, .6, 2.4, RO) u:m(0, 0, 3.2, 1.4, 1.2, 1.4, SK)
		rog(h, q)
	end
	h:m(0, -.6, 7.6, 2.6, 2.4, 1.6, SKC) h:m(.6, -1.6, 8.4, 1.6, 1.6, 1.6, SKC) -- czupryna
	if p.oku then for q = -1, 1, 2 do tarcza(h, q * 2.3, -4.7, 4.2, 3.6, .3, ZL) tarcza(h, q * 2.3, -4.95, 4.2, 2.4, .2, LOK) h:m(q * 2.2, -5.1, 3.8, .8, .2, .9, INK) end h:m(0, -4.8, 4.2, 1.4, .3, .5, ZL) end
	if p.gwi then for i = 0, 3 do local a = i * 1.57 + p.gwi * .4 local x = h:at(cos(a) * .9, sin(a) * .9, 1.36 + sin(a * 2) * .06) x:m(0, 0, 0, 2.2, 2.2, 2, ZL) x:m(0, 0, 2, 1, 1, .7, ZLC) x:m(0, -.9, -.6, .9, .6, .6, INK) end end
	if p.para then for q = -1, 1, 2 do for i = 0, 1 do h:m(q * (6 + i * 2.4), -1, 5 + i * 2 + p.para, 2.6 + i * .8, 2.2, 2.2 + i * .6, SNJ) end end end
	return R.duszek(o, { prog = .65, hatch = true })
end
-- sam worek: 0-1 coś się w nim rusza, 2 wystają rogi, 3 wychyla się głowa, 4-5 wystają kapcie i kopią
function M.worek(f)
	local o = R.model(45, M.SK) local s = o:at(0, 0, 0, 0, 1.24, 0, f == 0 and -5 or f == 1 and 5 or f == 4 and -8 or f == 5 and 8 or 0) if f < 2 then wor(s, 1.1, false) return R.duszek(o, { prog = .65, hatch = true }) end
	kr(s, 0, 0, 0, 10.4, 2, DR) kr(s, 0, 0, 1.4, 12.4, 5, DRJ) kr(s, 0, 0, 6, 11.4, 3, DRJ) kr(s, 0, 0, 8.6, 12.4, 1.2, DR) kr(s, 0, 0, 9.7, 10.4, .3, INK) s:m(3.2, -5.9, 2.6, 3.2, .8, 3, CHJ) s:m(-3.6, -5.8, 3.6, 2.8, .8, 2.6, ZF) for i = -1, 1 do s:m(3.2 + i * 1.2, -6.4, 2.2 + abs(i), .4, .4, 1, PAP) end
	if f >= 4 then for q = -1, 1, 2 do local n = s:at(q * .3, 0, .9, 0, 1, q * (f * 2 - 9) * 24, q * 8) n:m(0, 0, 0, 4, 4, 5, SK) n:m(0, 0, 4, 4.6, 4.6, 1.6, SKC) local k = n:at(0, 0, .56) k:m(0, 1, 0, 4.6, 7.4, 2.2, RO) k:m(0, 1, 2, 4.8, 7.6, .6, CZC) for i = -1, 1, 2 do k:m(i * 1.2, -2.8, .6, .7, .4, .8, INK) k:m(i * 1.4, 2.4, -2.6, 1.3, .9, 3, RO) end end
	else
		local h = s:at(0, 0, f == 2 and .42 or .92) for q = -1, 1, 2 do rog(h, q) end h:m(0, .2, 0, 9.4, 7.8, 7.6, SK) h:m(0, 0, .8, 10.6, 6.8, 4.6, SK)
		if f == 3 then h:m(0, -4.6, .4, 6.4, 3, 3, SKJ) h:m(0, -6, 2.2, 2.2, 1, 1.5, RO) h:m(0, -6.3, -1.6, 1.8, .5, 2, CZJ) end for q = -1, 1, 2 do h:m(q * 2.4, -3.9, 4, 3, .6, 2.8, PAP) h:m(q * 2.2 + (f == 2 and .5 or 0), -4.2, 4.6, 1.1, .4, 1.3, INK) h:at(q * .25, -.42, .72, 0, 1, 0, q * 8):m(0, 0, 0, 3.8, 1.4, 1.4, SKC) end
	end
	return R.duszek(o, { prog = .65, hatch = true })
end

-- ---------- rzeczy, które lecą i leżą ----------
local WST = { CZ, WDJ, ZL } -- wstążka mówi, co jest w środku: czerwona rękawica, niebieska śnieżki, żółta kolejka
-- prezent: 0-1 trzęsie się, 2 otwarty
for c = 0, 2 do B.POC["i3prez" .. c] = function(f)
	local k = WST[c + 1] local o = R.model(45, 1.9) local b = o:at(0, 0, f == 1 and .12 or 0, 0, 1, 0, f == 0 and -5 or f == 1 and 6 or 0) b:m(0, 0, 0, 11, 11, 8, c == 1 and ZF or CH) b:m(0, 0, 0, 2.6, 11.4, 8.2, k) b:m(0, 0, 0, 11.4, 2.6, 8.2, k)
	if f < 2 then b:m(0, 0, 8, 12, 12, 2.4, c == 1 and ZFJ or CHJ) b:m(0, 0, 8, 2.8, 12.4, 2.6, k) b:m(0, 0, 8, 12.4, 2.8, 2.6, k) for q = -1, 1, 2 do b:at(q * .12, 0, 1.06, 0, 1, 0, q * 50):m(0, 0, 0, 2, 2.4, 3.8, k) end b:m(0, 0, 10.4, 2, 2, 1.6, SNJ)
	else b:m(0, 0, 7.8, 9.4, 9.4, .5, INK) b:at(.7, .4, .8, 0, 1, 0, 58):m(0, 0, 0, 2, 12, 11, c == 1 and ZFJ or CHJ) for i = 0, 4 do o:m(cos(i * 1.26) * 5, sin(i * 1.26) * 5, 11 + i % 3 * 2.4, 1.4, 1.4, 1.4, ({ ZL, CZJ, SNJ, WDJ, ZO })[i + 1]) end end
	return R.duszek(o, { prog = .45 })
end end
-- rękawica na sprężynie i zwoje sprężyny za nią
for k = 0, 7 do B.POC["i3rek" .. k] = function(f) local o = R.model(k * 45, 2) local b = o:at(0, 0, .5) b:m(0, -1, 0, 7, 7, 6.4, CZ) b:m(0, -3, .6, 7.8, 5, 5, CZ) b:m(0, -5.6, 1.2, 5.6, .8, 3.6, CZJ) b:m(4, -1.4, 2.4, 2, 4, 2.6, CZ) b:m(0, 3, .4, 5.4, 2, 5.4, SNJ) b:m(0, 4.6, 1, 3.4, 1.6, 4, MEJ) b:m(-1.6, -3, 6, 2.4, 2, .5, CZJ) return R.duszek(o, { prog = .5 }) end end
function B.POC.i3zwoj(f) local o = R.model(45, 1.5) local b = o:at(0, 0, .5 + f % 3 * .06, f * 40) kr(b, 0, 0, 0, 5, 1.3, MEJ) kr(b, 0, 0, 2.4, 5, 1.3, ME) return R.duszek(o, { prog = .3 }) end
function B.POC.i3kula(f) local o = R.model(45, 1.8) local b = o:at(0, 0, .3, f * 34, 1, f * 20) kr(b, 0, 0, 0, 5.4, 5, SNJ) kr(b, 0, 0, 1, 6.4, 3, SNJ) b:m(-1.6, -3, 1, 2, .6, 1.4, SNC) b:m(1.4, -2.8, 3, 1.4, .6, 1, LOK) b:m(0, 0, -.4, 3, 3, .6, SNC) return R.duszek(o, { prog = .4 }) end
-- kolejka nakręcana: parowóz i wagonik
for k = 0, 7 do
	B.POC["i3loko" .. k] = function(f) local o = R.model(k * 45, 1.9) local b = o:at(0, 0, .16 + f % 2 * .04) b:m(0, -1.4, .6, 5, 8, 4.4, CZ) kr(b, 0, -5.6, .8, 3.6, 3.8, GRJ) b:m(0, 3.4, .6, 6, 4.4, 7, CZ) b:m(0, 3.4, 7.6, 7, 5.4, 1.2, ZL) b:m(0, -3.6, 5, 2, 2, 3 + f % 2, GR) b:m(0, -3.6, 8 + f % 2, 3, 3, 1, ZL) for q = -1, 1, 2 do for i = -1, 1 do b:m(q * 2.8, i * 3, -1.4, 1, 2.6, 2.6, ZL) end b:m(q * 3.1, 3.4, 4, .4, 2, 2, LOK) b:m(q * 1.2, -6.2, 2.4, 1, .4, 1.2, PAP) end o:m(sin(f) * 1.4, -1, 12 + f % 2, 3, 3, 2.4, SNJ) return R.duszek(o, { prog = .5 }) end
	B.POC["i3wag" .. k] = function(f) local o = R.model(k * 45, 1.9) local b = o:at(0, 0, .16 + f % 2 * .04) b:m(0, 0, .6, 5.4, 7, 3, CH) b:m(0, 0, 3.4, 6, 7.6, .8, ZL) for q = -1, 1, 2 do for i = -1, 1, 2 do b:m(q * 2.8, i * 2.2, -1.4, 1, 2.4, 2.4, ZL) end end M.zab(b:at(0, 0, .36, 0, .9), k % 3, 0) return R.duszek(o, { prog = .5 }) end
end
-- bryłka węgla z miną: spada na niegrzeczną połowę
function B.POC.i3wegiel(f) local o = R.model(45, 1.9) local b = o:at(0, 0, .2, f * 30, 1, f * 14) b:m(0, 0, 0, 6, 5, 5, GR) b:m(.6, .4, 1, 5, 6, 3.4, GR) b:m(-1.4, -1, 4, 3, 3, 1.6, GRJ) b:m(1.8, -2.8, 2.6, 2, .6, 1.6, GRJ) for q = -1, 1, 2 do b:m(q * 1.2, -2.8, 2, 1, .4, 1, PAP) end b:m(0, -2.8, .8, 1.8, .4, .5, PAP) return R.duszek(o, { prog = .45 }) end
-- znaki na podłodze, leżą płasko: 0 grzeczna strona, 1 niegrzeczna
B.POC.i3znak0 = function(f) local m = R.model(45, 2.4) local o = m:at(0, -.943, 0) kr(o, 0, 0, 0, 30, .2, CHC) kr(o, 0, 0, .1, 26, .2, f % 2 == 0 and ZO or ZOJ) o:at(-.5, -.15, .03, 45):m(0, 0, 0, 3, 8, .3, SNJ) o:at(.28, .12, .03, -42):m(0, 0, 0, 3, 16, .3, SNJ) return R.duszek(m, { prog = .4, cien = false }) end
B.POC.i3znak1 = function(f) local m = R.model(45, 2.4) local o = m:at(0, -.943, 0) kr(o, 0, 0, 0, 30, .2, CZC) kr(o, 0, 0, .1, 26, .2, f % 2 == 0 and CZ or CZJ) for q = -1, 1, 2 do o:at(0, 0, .03, q * 45):m(0, 0, 0, 3.4, 18, .3, SNJ) end return R.duszek(m, { prog = .4, cien = false }) end
-- gołoledź: znacznik na środku mówi każdemu, że podłoga jest śliska; połysk rozkłada u siebie każdy gracz
function M.polysk(f) local m = R.model(45, 2.2) local o = m:at(0, -1.029, 0) local s = f % 4 for i = 0, 2 do o:at((i - 1) * .5, (i - 1) * -.2, 0, 42):m(0, (i - 1) * 2, 0, i == 1 and 1.6 or .9, 5 + (i * 5 + s * 3) % 7, .2, i == 1 and PAP or LOK) end if s == 1 then o:at(.6, .5, 0, 42):m(0, 0, 0, .9, 3.4, .2, PAP) end return R.duszek(m, { prog = .2, cien = false }) end
function B.POC.i3szkli(f) return M.polysk(f) end
for k = 0, 4 do B.POC["i3zab" .. k] = function(f) local o = R.model(45, 2) M.zab(o:at(0, 0, f % 2 * .2, 0, 1.2, 0, f % 2 * 16 - 8), k, f % 2) return R.duszek(o, { prog = .4 }) end end
-- lampki choinkowe: 0 zgaszona, 1 zaraz pęknie
function M.zarowka(c, f) local o = R.model(45, 1.7) local k = ({ CZ, ZL, WDJ })[c + 1] o:m(0, 0, 7, 2.4, 2.4, 2, CHC) o:m(0, 0, 9, .7, .7, 3, CHC) kr(o, 0, 0, 2, 4.6, 5, k) kr(o, 0, 0, 3, 5.6, 3, k) kr(o, 0, 0, .6, 2.8, 1.8, k) o:m(-1.2, -2.9, 4, 1.2, .5, 2, PAP) if f == 1 then for i = 0, 5 do local a = i * 1.05 o:m(cos(a) * 6.4, -2, 4.4 + sin(a) * 6.4, 1.3, .8, 1.3, PAP) end kr(o, 0, 0, 2.6, 6.8, 4, ({ CZJ, SNJ, LOJ })[c + 1]) end return R.duszek(o, { prog = .35, cien = f == 0 }) end
function M.drut(f) local o = R.model(45, 1.3) o:m(0, 0, 0, 1, 1, 1, f == 0 and CHC or CH) return R.duszek(o, { prog = .2, cien = false }) end
B.M = M

-- ---------- lista ----------
B.T = { i3kramp = { n = "KRAMPURR", hp = 1240000, bije = 4.4, exp = 620, zl = { 1900, 2500 }, r = 2, wys = 6.4, pas = 8.6, prog = 40, hoj = 8, od = 40, odr = 0, panc = 25, boss = true, dud = true, kol = { SK, CH, SNJ, DRJ, ZL } } }
B.STANY = { "i3miot", "i3golo", "i3worek", "i3wsad", "i3rzut", "i3pusto", "i3prez", "i3lista", "i3strzep", "i3lampki", "i3lezyk", "i3gniewu", "i3sam", "i3czyta", "i3szokk", "i3sam2" }
B.BOSS, B.WEJ = "i3kramp", "you are on his list. so is everybody"
B.RADA = "On black ice you slide wherever you were running. Get up to speed, slide right into him, and he goes down."
local SNI, ZAB, CIE = { SNJ, LOK, SN }, { ZL, CZJ, ZO, WDJ, SNJ }, { CHJ, CH, SNJ }
local SILA = { 1, 1.1, 1.22 }
local G_, Be_, K_, Bo_ = nil, nil, nil, nil
local function k8(r) return floor((r + 720) / 45 + .5) % 8 end
-- lampki wiszą w równej siatce: sąsiednie są zawsze w innym kolorze
local lam_, lamX, lamY = nil, nil, nil
local function lampki(x, y)
	if lam_ and lamX == x and lamY == y then return lam_ end
	local l = {} for i = -8, 8 do for j = -5, 5 do local a, b = 4.4 * (i + j * .5), 4.4 * .866 * j if a * a + b * b < 246 then table.insert(l, { x = x + a, y = y + b, c = (i - j + 90) % 3, i = i, j = j }) end end end
	lam_, lamX, lamY = l, x, y return l
end

-- pociski z ujemnym czasem czekają tu na swoją kolej (silnik ruszyłby je od razu)
local cze = {}
local function puszczaj(poc, dt) for i = #cze, 1, -1 do local p = cze[i] p.cz -= dt if p.cz <= 0 then table.remove(cze, i) if p.kto.hp > 0 and p.dl > 0 then table.insert(poc, p) end end end end
function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	local function rzuc(p) if p.t < 0 then p.cz, p.t = -p.t, 0 table.insert(cze, p) else table.insert(poc, p) end end
	G_, Be_, K_, Bo_ = G, Be, N.kot, N
	local cRO, cLK, cWD, cZL, cSN = O.c(CZJ), O.c(LOK), O.c(WDJ), O.c(ZL), O.c(SNJ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .7, .5, .35 })[w.fazaB or 1] end
	local function wsrod(w, X, Y, r) local a, b = X - w.dx, Y - w.dy local l = sqrt(a * a + b * b) if l > r then return w.dx + a / l * r, w.dy + b / l * r end return X, Y end
	local function kasuj(w) table.clear(cze) for _, p in poc do if p.lz == w then p.dl = 0 end end end
	local function slisko(w) for _, p in poc do if p.typ == "i3szkli" and p.kto == w and p.t < p.dl then return p end end return nil end
	local function dzwonki(g) G.dzwiek("g_dzwon", g or .5, 2) end
	local S = {}

	-- FIR BRUSH: trzy świsty, każdy szerszy i dłuższy; w ostatniej fazie na koniec pełny młynek
	function S.i3miot(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.nT, q.doj = true, 0, .12, 0 end
		if q.ile == 0 and d > 4.8 and q.doj < 1.1 then q.doj += dt w.t = 0 obrot(w, G.cel(w, dx, dy), 500 * dt) N.gonKota(w, dx, dy, 8.6, dt) return end
		w.kx, w.ky = 0, 0
		local n = fa == 3 and 4 or 3
		if q.ile < n and w.t > q.nT then
			q.ile += 1 local i = q.ile local T = ({ .55, .5, .6, .8 })[i] local pol, ro = ({ 28, 50, 78, 180 })[i], ({ 5.8, 6.6, 7.6, 6.2 })[i] w.rot = G.cel(w, dx, dy) q.cT, q.nT = w.t + T, w.t + T + .16
			Be.stozek(w.x, w.y, w.rot, pol, ro, T, sila(w, 16 + i * 2, 20 + i * 2), w, function(X, Y) G.dzwiek("g_p3smig", .9, 1.2 - i * .12) dzwonki(.3) for u = -4, 4 do local a, b = G.kier(w.rot + u / 4 * pol) sypnij(X + a * ro * .8, Y + b * ro * .8, .7, 4, CIE, 5) end if i >= 3 then G.wstrzas(4) end end, { od = i == 4 and 1.6 or .6, ef = i == 3 and "mroz" or nil })
			local a, b = G.kier(w.rot) w.kx, w.ky = a * 5, b * 5
		end
		if q.ile >= n and w.t > q.nT + .3 then wolny(w) end
	end
	-- BLACK ICE: podłoga zamarza dla wszystkich. On jeździ na kapciach, kotek też jedzie; kto się rozpędzi i w niego wjedzie, ten go kładzie
	function S.i3golo(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.nT, q.jT, q.sli = true, 0, 2.1, nil, nil G.dzwiek("g_wdech", 1, .6) end
		if w.t < 1.15 then obrot(w, G.cel(w, dx, dy), 160 * dt) return end
		if not q.sli then
			q.sli = true for _, p in poc do if p.typ == "i3szkli" and p.kto == w then p.dl = 0 end end
			rzuc({ typ = "i3szkli", x = w.dx, y = w.dy, z = 0, t = 0, dl = (fa == 3 and 13 or 3.2) + (fa + 2) * 1.75, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 4) % 3 end })
			G.dzwiek("g_lod", 1.2, .6) G.krag(w.x, w.y, 16, .8, cLK) G.wstrzas(5) for i = 0, 11 do local a = i * pi / 6 sypnij(w.x + cos(a) * 5, w.y + sin(a) * 5, .8, 4, SNI, 6) end
		end
		local n = fa + 2
		if q.jT then
			local e = min(1, (w.t - q.jT) / .5) local s = e * e * (3 - 2 * e) w.x, w.y = q.x0 + (q.x1 - q.x0) * s, q.y0 + (q.y1 - q.y0) * s
			if floor(w.t / .06) ~= floor((w.t - dt) / .06) then sypnij(w.x, w.y, .9, 3, SNI, 6) end
			if e >= 1 then q.jT = nil G.dzwiek("g_p3smig", .7, .7) end return
		end
		if q.lT and w.t >= q.lT then q.lT, q.jT = nil, w.t G.dzwiek("g_p3smig", 1.1, .8) return end
		if not q.lT and q.ile < n and w.t > q.nT then
			q.ile += 1 local T = fa == 3 and .85 or 1 local X, Y = wsrod(w, w.x + dx, w.y + dy, 14) local u, v = X - w.x, Y - w.y local l = max(.5, sqrt(u * u + v * v)) u, v = u / l, v / l
			-- dojeżdża kawałek za kotka, ale nie w ścianę
			local L = min(l + 5, 20) while L > 4 and (w.x + u * L - w.dx) ^ 2 + (w.y + v * L - w.dy) ^ 2 > 200 do L -= .5 end
			w.rot = G.kat(u, v) q.x0, q.y0, q.x1, q.y1, q.lT, q.nT = w.x, w.y, w.x + u * L, w.y + v * L, w.t + T, w.t + T + 1.25
			Be.pas(w.x, w.y, w.rot, L + 1, 1.7, T + .12, sila(w, 30, 36), w, nil, {})
		end
		if q.ile >= n and not q.lT and w.t > q.nT + .2 then wolny(w, .5) end
	end
	-- podcięty: odjeżdża na siedzeniu i kręci bączka, z kieszeni lecą zabawki
	function S.i3lezyk(w, dt, dx, dy, d, q)
		w.kx, w.ky, w.z = 0, 0, 0
		if not w.bum then
			w.bum = true G.wstrzas(8) G.dzwiek("g_lod", 1.1, .7) G.dzwiek("g_p5brawo", .8, 1.2) dzwonki(1) sypnij(w.x, w.y, 2, 26, SNI, 8) w.hp = max(w.mhp * .02, w.hp - w.mhp * .02) kasuj(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end
			for i = 0, 4 do local a = i * 1.26 + .4 rzuc({ typ = "i3zab" .. i, x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = w.x + cos(a) * 4.4, Y = w.y + sin(a) * 4.4, t = 0, dl = .7, kto = w, lz = w, fr = function(p) return floor(p.t * 10) % 2 end }) rzuc({ typ = "i3zab" .. i, x = w.x + cos(a) * 4.4, y = w.y + sin(a) * 4.4, z = 0, t = -.7, dl = 3.6, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 4 + i * .5) % 2 end }) end
		end
		local e = max(0, 1 - w.t / 1.1) w.x, w.y = wsrod(w, w.x + (q.ux or 0) * 9 * e * dt, w.y + (q.uy or 0) * 9 * e * dt, 14.5) w.rot = (w.rot + 900 * e * dt) % 360
		if e <= 0 then obrot(w, 45, 200 * dt) end
		if w.t > 4.4 then q.vk = nil G.dzwiek("g_p5kaszel", .8, .6) wolny(w, .4) end
	end
	-- IN THE SACK: paszcza worka rusza na kotka. Złapany wiruje w środku i wylatuje; gdy worek pusty, Krampurr musi to sprawdzić osobiście
	function S.i3worek(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.nT, q.doj = true, 0, .1, 0 end
		if q.ile == 0 and d > 6.4 and q.doj < 1.2 then q.doj += dt w.t = 0 obrot(w, G.cel(w, dx, dy), 500 * dt) N.gonKota(w, dx, dy, 8.6, dt) return end
		w.kx, w.ky = 0, 0
		if q.wT and w.t >= q.wT then
			q.wT = nil G.dzwiek("g_p3smig", 1.1, .6) local r = G.kat(dx, dy) local od = abs((r - w.rot + 540) % 360 - 180)
			if d < 8.6 and od < 34 and not (w.cel == nil and K_.niet > 0) then stan(w, "i3wsad") return end
			q.nT = w.t + .3 if q.ile >= (fa == 1 and 1 or 2) then stan(w, "i3pusto") return end
		end
		if not q.wT and w.t > q.nT then
			q.ile += 1 w.rot = G.cel(w, dx, dy) local T = fa == 3 and .75 or .9 q.wT = w.t + T Be.stozek(w.x, w.y, w.rot, 32, 8.2, T, 0, w, function() end, { od = .8, kolor = cZL }) Be.ciag(w.x, w.y, 9, 3.2, T, w) G.dzwiek("g_wdech", .9, .8)
		end
	end
	function S.i3wsad(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 if not w.bum then w.bum, q.ile = true, 0 dzwonki(1) G.wstrzas(4) end
		local e = min(1, w.t / 1.2) w.rot = (w.rot + (300 + 700 * e) * dt) % 360
		if q.ile < 2 and w.t > .1 + q.ile * .95 then q.ile += 1 Be.strefa(w.x, w.y, 5, .85, sila(w, 22, 27), w, function(X, Y) sypnij(X, Y, 4.4, 14, SNI, 5) G.dzwiek("g_p3smig", 1, .7) end) end
		if floor(w.t / .3) ~= floor((w.t - dt) / .3) then G.dzwiek("g_p3smig", .7, .9 + e * .4) end
		if w.t > 2.1 then w.rot = G.kat(w.dx - w.x, w.dy - w.y) + los(-50, 50) stan(w, "i3rzut") end
	end
	function S.i3rzut(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 if not w.bum then w.bum = true G.dzwiek("rzut", 1.1, .6) G.wstrzas(5) end
		if w.t > 1.3 then wolny(w, .6) end
	end
	function S.i3pusto(w, dt) w.kx, w.ky = 0, 0 if not w.bum then w.bum = true G.dzwiek("g_borsuk", .8, .6) end if w.t > 2 then wolny(w, .3) end end
	-- SPECIAL DELIVERY: prezenty dookoła kotka; wstążka zdradza, co wyskoczy
	function S.i3prez(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 200 * dt)
		if not w.bum then w.bum, q.ile, q.a0, q.c0 = true, 0, los(0, 6.28), floor(los(0, 3)) q.pre = {} end
		local n = 2 + fa
		if q.ile < n and w.t > .3 + q.ile * .34 then
			q.ile += 1 local a = q.a0 + q.ile * 2.4 local r = q.ile == 1 and 2.6 or los(4.2, 7) local X, Y = wsrod(w, w.x + dx + cos(a) * r, w.y + dy + sin(a) * r, 13.5) local c = (q.c0 + q.ile) % 3 local T = 1.35
			G.dzwiek("rzut", .7, 1.1) rzuc({ typ = "i3prez" .. c, x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .6, kto = w, lz = w, fr = function(p) return floor(p.t * 12) % 2 end })
			Be.strefa(X, Y, 1.6, .6, sila(w, 15, 19), w, function(x, y) sypnij(x, y, 1.2, 8, SNI, 5) G.dzwiek("g_p1plask", .6, .9) end)
			rzuc({ typ = "i3prez" .. c, x = X, y = Y, z = 0, t = -.6, dl = T + 2.2, stoi = true, kto = w, lz = w, fr = function(p) return p.t > T and 2 or floor(p.t * (5 + p.t * 6)) % 2 end })
			table.insert(q.pre, { x = X, y = Y, c = c, T = w.t + .6 + T })
		end
		local zyje = q.ile < n
		for i, e in q.pre do
			if not e.cel and w.t > e.T - .9 and e.c == 0 then
				-- rękawica celuje chwilę wcześniej i potem już nie skręca
				e.cel = true local r = G.kat(w.x + dx - e.x, w.y + dy - e.y) + (fa == 3 and 45 or 0) for k = 0, (fa == 1 and 0 or fa == 2 and 1 or 3) do
					local r2 = r + k * (fa == 3 and 90 or 180) local a, b = G.kier(r2) local X, Y = e.x, e.y
					Be.pas(X, Y, r2, 9, 1.05, .95, sila(w, 27, 32), w, function() local kk = k8(r2) rzuc({ typ = "i3rek" .. kk, x = X, y = Y, z = .2, vx = a * 50, vy = b * 50, t = 0, dl = .17, dmg = 0, r = 0, przez = true, kto = w, lz = w }) rzuc({ typ = "i3rek" .. kk, x = X + a * 8.5, y = Y + b * 8.5, z = .2, t = -.17, dl = .35, stoi = true, kto = w, lz = w, fr = function() return 0 end }) for i2 = 1, 7 do rzuc({ typ = "i3zwoj", x = X + a * i2 * 1.08, y = Y + b * i2 * 1.08, z = 0, t = -i2 * .02, dl = .5 - i2 * .01, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 20 + i2) % 3 end }) end end, {})
				end
			end
			if not e.bum and w.t > e.T then
				e.bum = true G.dzwiek("g_pop", 1.1, 1) sypnij(e.x, e.y, 1, 14, ZAB, 8)
				if e.c == 1 then local m = fa == 1 and 8 or 11 local a0 = los(0, 6.28) for k = 0, m - 1 do local a = a0 + k * 2 * pi / m rzuc({ typ = "i3kula", x = e.x + cos(a) * .8, y = e.y + sin(a) * .8, z = .3, vx = cos(a) * 7.6, vy = sin(a) * 7.6, t = 0, dl = 1.7, dmg = sila(w, 19, 24), kto = w, lz = w, r = .8, fr = function(p) return floor(p.t * 12) % 3 end }) end
				elseif e.c == 2 then
					-- kolejka jeździ po ośmiokącie, każdy odcinek to osobny kawałek drogi
					G.dzwiek("g_ptero", .5, 1.6) local V, bk = 8.4, 2.7 local RR = bk / (2 * sin(pi / 8)) local a0, st = floor(los(0, 8)), bk / V for k = 0, 11 do local a, b = (a0 + k) * pi / 4, (a0 + k + 1) * pi / 4 local x, y, x2, y2 = e.x + cos(a) * RR, e.y + sin(a) * RR, e.x + cos(b) * RR, e.y + sin(b) * RR local u, v = (x2 - x) / bk, (y2 - y) / bk local kk = k8(G.kat(u, v)) for c = 0, 2 do rzuc({ typ = (c == 0 and "i3loko" or "i3wag") .. kk, x = x, y = y, z = 0, vx = u * V, vy = v * V, t = -k * st - c * .2, dl = st, dmg = sila(w, 20, 25), kto = w, lz = w, r = .95, przez = true, fr = function(p) return floor(p.t * 12) % 2 end }) end end
				end
			end
			if not e.bum or w.t < e.T + (e.c == 2 and 2.6 or .7) then zyje = true end
		end
		if not zyje then wolny(w, .4) end
	end
	-- NAUGHTY OR NICE: czyta listę. Jedna połowa jest grzeczna, na drugą sypie się węgiel; strony zmieniają się coraz szybciej
	function S.i3lista(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.nT, q.ka = true, 0, 1, floor(los(0, 8)) * 45 G.dzwiek("g_p5kaszel", .6, .8) end
		-- z brzegu najpierw wraca bliżej środka, żeby obie strony były równe
		if w.t < .9 then local a, b = w.dx - w.x, w.dy - w.y local l = sqrt(a * a + b * b) if l > 4 then w.x += a / l * 11 * dt w.y += b / l * 11 * dt w.rot = G.kat(a, b) else obrot(w, 45, 400 * dt) end return end
		obrot(w, 45, 400 * dt)
		local n = fa == 2 and 4 or 5
		if q.ile < n and w.t > q.nT then
			q.ile += 1 local T = max(1, 1.5 - q.ile * .1 - (fa - 2) * .1) q.ka += ({ 90, 135, 180, 225, 270 })[floor(los(0, 4.99)) + 1] local r = q.ka % 360 local a, b = G.kier(r) q.nT = w.t + T + .22
			G.dzwiek("g_dzwon", .7, 1.3)
			Be.stozek(w.x, w.y, r, 90, 22, T, sila(w, 30, 35), w, function(X, Y) G.wstrzas(5) G.dzwiek("g_p1plask", 1, .6) end, { od = 0 })
			for k = 0, 1 do local s = k == 1 and 1 or -1 local X, Y = w.x + a * 6 * s, w.y + b * 6 * s rzuc({ typ = "i3znak" .. k, x = X - 1.6, y = Y + 1.6, z = 0, t = 0, dl = T, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 6) % 2 end }) end
			for i = 1, 13 do local v, u = los(-13, 13), los(1.4, 14) local X, Y = w.x + a * u - b * v, w.y + b * u + a * v if (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 < 256 then local t0 = los(0, .12) rzuc({ typ = "i3wegiel", x = X, y = Y, z = 9, spad = 9, X0 = X, Y0 = Y, X = X, Y = Y, t = -(T - .55 + t0), dl = .55, kto = w, lz = w, fr = function(p) return floor(p.t * 10) % 3 end }) end end
		end
		if q.ile >= n and w.t > q.nT + .5 then wolny(w, .4) end
	end
	-- SHAKE IT OFF: otrzepuje się ze śniegu jak mokry pies; grudki idą spiralą raz w jedną, raz w drugą stronę
	function S.i3strzep(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.a0, q.nT = true, 0, los(0, 360), .55 G.dzwiek("g_p2deszcz", .9, 1.2) end
		if floor(w.t / .1) ~= floor((w.t - dt) / .1) then sypnij(w.x, w.y, 2, 3, SNI, 7) end
		local n, ram = 17, fa == 3 and 3 or 2
		if q.ile < n and w.t > .55 + q.ile * .15 then
			q.ile += 1 local r = q.a0 + (q.ile <= 9 and q.ile or 18 - q.ile) * 19 for k = 0, ram - 1 do local a, b = G.kier(r + k * 360 / ram) rzuc({ typ = "i3kula", x = w.x + a * 1.4, y = w.y + b * 1.4, z = .5, vx = a * 8.6, vy = b * 8.6, t = 0, dl = 1.9, dmg = sila(w, 18, 23), kto = w, lz = w, r = .8, fr = function(p) return floor(p.t * 12) % 3 end }) end
			if q.ile % 4 == 1 then local X, Y = wsrod(w, w.x + dx, w.y + dy, 15.5) rzuc({ typ = "i3kula", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = -.25, dl = .75, kto = w, lz = w, fr = function(p) return floor(p.t * 12) % 3 end }) Be.strefa(X, Y, 2, 1, sila(w, 22, 27), w, function(x, y) sypnij(x, y, 1.6, 12, SNI, 6) G.dzwiek("g_p1plask", .8, .9) end) end
			if q.ile % 2 == 0 then G.dzwiek("g_p1plask", .4, 1.4) end
		end
		if w.t > .55 + n * .15 + .5 then wolny(w, .4) end
	end
	-- LIGHTS OUT: lampki nad całą areną; zapala się jeden kolor i wszystkie takie żarówki pękają
	function S.i3lampki(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, 45, 300 * dt)
		if not w.bum then w.bum, q.ile, q.nT, q.ko = true, 0, 1.3, nil G.dzwiek("g_prad", .8, .8) dzwonki(.8) end
		if q.ile < 6 and w.t > q.nT then
			q.ile += 1 local c = floor(los(0, 3)) % 3 if c == q.ko then c = (c + 1 + floor(los(0, 2)) % 2) % 3 end q.ko = c local T = max(.95, 1.35 - q.ile * .08) q.nT = w.t + T - .05
			G.dzwiek("g_dzwon", .8, 1 + c * .3) local gl = true
			for _, e in lampki(w.dx, w.dy) do if e.c == c then local g = gl gl = false Be.strefa(e.x, e.y, 2.75, T, sila(w, 27, 32), w, function(x, y) if g then G.dzwiek("rozbicie", 1.1, 1.3) G.wstrzas(4) end sypnij(x, y, 1, 4, c == 0 and { CZJ, SNJ } or c == 1 and { ZL, SNJ } or { LOJ, SNJ }, 6) end, c == 0 and cRO or c == 1 and cZL or cLK) end end
		end
		if q.ile >= 6 and w.t > q.nT + .7 then wolny(w, .4) end
	end
	function S.i3gniewu(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, w.gl, q.sp, q.nr, q.ile, w.z = true, true, nil, 0, 1, 0, 0 q.lT, q.jT, q.wT, q.vk = nil, nil, nil, nil kasuj(w) for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 5 and w.t > .2 + q.ile * .26 then q.ile += 1 local a = q.ile * 2.4 G.wstrzas(5) dzwonki(.9) G.krag(w.x, w.y, 3 + q.ile * 2.4, .4, cLK) sypnij(w.x + cos(a) * 2, w.y + sin(a) * 2, 1.4, 12, SNI, 8) end
		if w.t > 1.65 then w.pod = nil wolny(w, .2) end
	end
	local POPIS = { { "i3golo", "i3worek", "i3prez" }, { "i3lista", "i3golo", "i3strzep", "i3worek", "i3prez" }, { "i3lampki", "i3golo", "i3lista", "i3prez", "i3strzep", "i3worek" } }
	local STOI = { stoi = true, idzie = true, i3golo = true, i3prez = true, i3lista = true, i3strzep = true, i3miot = true, i3worek = true }
	function RU.i3kramp(w, dt, dx, dy, d, gon)
		w.t += dt
		puszczaj(poc, dt)
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i3gniewu" and w.stan ~= "i3wsad" and w.stan ~= "i3rzut" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i3gniewu") return end
		-- rozpędzony kotek na lodzie: liczy się droga kotka, nie to, co trzyma na klawiszach
		if dt > 0 and STOI[w.stan] and slisko(w) and not (w.stan == "i3golo" and (q.jT or w.t < 2.4)) then
			local X, Y = w.x + dx, w.y + dy
			if q.vk and q.kX then local a, b = (X - q.kX) / dt, (Y - q.kY) / dt if a * a + b * b < 900 then local h = min(1, dt * 14) q.vk[1] += (a - q.vk[1]) * h q.vk[2] += (b - q.vk[2]) * h end else q.vk = { 0, 0 } end
			q.kX, q.kY = X, Y local v = sqrt(q.vk[1] ^ 2 + q.vk[2] ^ 2)
			if d < 3 and v > 10.4 and -(q.vk[1] * dx + q.vk[2] * dy) > v * d * .5 then q.ux, q.uy, q.lT, q.jT, q.wT, q.vk = q.vk[1] / v, q.vk[2] / v, nil, nil, nil, nil stan(w, "i3lezyk") return end
		else q.vk = nil end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 260 * dt)
		if d > 4.6 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i3miot") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end

-- ---------- ślizganie, worek i napisy, każdy u siebie ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i3kramp" then return w end end return nil end
local st_, mj, sx, sy, lod, ja = nil, nil, 0, 0, 0, nil
local function puszczony() if K_ and K_.scena and K_.scena.i3w then K_.scena = nil end if K_ then K_.zz = 0 end ja = nil end
function B.krok(dt)
	local w = szukaj() local zyje = w and w.hp > 0 and not w.czeka local st = zyje and w.stan or nil
	if w then mj = mj or { dx = w.dx, dy = w.dy } end
	if not K_ or not G_ then return end
	-- lód: ruch goni za rozpędem, więc kotek jedzie tam, gdzie biegł
	local sl = false if zyje and Be_ then for _, p in Be_.poc do if p.typ == "i3szkli" and p.t >= 0 and p.t < p.dl then sl = true break end end end
	lod = max(0, min(1, lod + (sl and dt * 4 or -dt * 2.4)))
	if sl and K_.hp > 0 and not K_.scena and not ja then
		local h = 1 - math.exp(-1.9 * dt) sx += (K_.vx * 1.35 - sx) * h sy += (K_.vy * 1.35 - sy) * h
		local x, y = K_.x, K_.y G_.rusz(K_, (sx - K_.vx) * .8 * dt, (sy - K_.vy) * .8 * dt)
		-- na ścianie rozpęd się kończy
		if dt > 0 and abs(K_.x - x) < abs(sx - K_.vx) * .8 * dt * .3 then sx = K_.vx end if dt > 0 and abs(K_.y - y) < abs(sy - K_.vy) * .8 * dt * .3 then sy = K_.vy end
	else sx, sy = K_.vx or 0, K_.vy or 0 end
	if st ~= st_ then
		local Ka = require(script.Parent.Kampania)
		if st == "i3golo" then pcall(function() Ka.baner("BLACK ICE!", "slide into him at full speed", O.c(LOJ)) end)
		elseif st == "i3lezyk" then pcall(function() Ka.baner("WIPEOUT!", "he is down. hit him now", O.c(ZL)) end)
		elseif st == "i3prez" then pcall(function() Ka.napis("SPECIAL DELIVERY!", O.c(CHJ)) end)
		elseif st == "i3lista" then pcall(function() Ka.baner("NAUGHTY OR NICE?", "run to the green side", O.c(ZO)) end)
		elseif st == "i3lampki" then pcall(function() Ka.baner("LIGHTS OUT!", "one colour bursts at a time", O.c(CZJ)) end) end
		if st == "i3wsad" and K_.hp > 0 and not K_.scena and not ja and (K_.niet or 0) <= 0 then
			local x, y = K_.x - w.x, K_.y - w.y local l = sqrt(x * x + y * y)
			if l < 9.2 and abs((G_.kat(x, y) - w.rot + 540) % 360 - 180) < 42 then ja = { x0 = K_.x, y0 = K_.y, t = 0 } K_.scena = { v = 0, i3w = true } pcall(function() Ka.napis("IN THE SACK!", O.c(CZJ)) end) end
		end
		st_ = st
	end
	if not ja then return end
	if K_.hp <= 0 or not zyje or K_.scena and not K_.scena.i3w then puszczony() return end
	ja.t += dt K_.vx, K_.vy, K_.kx, K_.ky, sx, sy = 0, 0, 0, 0, 0, 0
	if ja.leci then
		local e = min(1, ja.t / .8) K_.x, K_.y, K_.zz = ja.x0 + (ja.X - ja.x0) * e, ja.y0 + (ja.Y - ja.y0) * e, 3 * (1 - e) + sin(e * pi) * 3.6 K_.niet = max(K_.niet, .1)
		if e >= 1 then local x, y = ja.X - ja.x0, ja.Y - ja.y0 local l = max(.1, sqrt(x * x + y * y)) puszczony() K_.niet = 0 Bo_.sypnij(K_.x, K_.y, .9, 14, SNI, 6) G_.dzwiek("g_p1plask", .9, 1.1) G_.boli(Bo_.sila(w, 27, 32) * SILA[w.fazaB or 1], x / l, y / l, 6, w) end
		return
	end
	K_.niet = max(K_.niet, .2)
	if st == "i3wsad" then local e = min(1, ja.t / .2) K_.x, K_.y, K_.zz = ja.x0 + (w.x - .62 - ja.x0) * e, ja.y0 + (w.y + .62 - ja.y0) * e, 2 * sin(e * pi)
	else
		local a, b = G_.kier(w.rot) local x, y = w.x + a * 2, w.y + b * 2 ja.leci, ja.t, ja.x0, ja.y0 = true, 0, x, y
		local X, Y = w.x + a * 10.5, w.y + b * 10.5 if mj then local u, v = X - mj.dx, Y - mj.dy local l = sqrt(u * u + v * v) if l > 14.5 then X, Y = mj.dx + u / l * 14.5, mj.dy + v / l * 14.5 end end ja.X, ja.Y = X, Y
	end
end
function B.czysc() table.clear(cze) if ja then puszczony() end st_, mj, sx, sy, lod, lam_ = nil, nil, 0, 0, 0, nil end

-- ---------- scenki ----------
-- Z góry spada worek. Coś się w nim kręci, wystają rogi, potem głowa. Krampurr wyłazi, zakłada okulary i szuka kotka na liście. Jest!
B.SCENKI.i3kramp = { dl = 7.6, im = 6.3, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol, w.z = 1, nil, 0 w.x, w.y, w.rot = w.dx, w.dy, 45
	if t < .7 then w.stan, w.t = "i3sam", 0 w.z = (1 - (t / .7) ^ 2) * 14 if N.raz("sw") then G.dzwiek("g_p3smig", .8, .6) end
	elseif t < 3.3 then w.stan, w.t = "i3sam", t if N.raz("up") then G.wstrzas(8) G.dzwiek("g_p1plask", 1.3, .5) N.pyl(w.x, w.y, 2.6, 28, SNI, 8, 1) end if t < 1.8 and N.raz("k" .. floor(t / .3)) then G.dzwiek("g_borsuk", .4, .8) end if t > 1.8 and N.raz("ro") then G.dzwiek("g_pop", 1, .8) end if t > 2.6 and N.raz("gl") then G.dzwiek("g_pop", 1.1, .6) N.pyl(w.x, w.y, 1.4, 12, SNI, 6, 2) end
	elseif t < 4 then w.stan, w.t = "i3szokk", t w.z = sin((t - 3.3) / .7 * pi) * 1.6 if N.raz("hop") then G.dzwiek("rzut", 1, .7) end
	elseif t < 5.6 then w.stan, w.t = "i3czyta", t if N.raz("cz") then G.wstrzas(4) G.dzwiek("g_dzwon", .8, 1.6) G.dzwiek("g_p5kaszel", .7, .7) end if t > 5 and N.raz("aha") then G.dzwiek("g_dzwon", 1, 2) end
	elseif t < 7.1 then N.ryk(w, "ryk", .55) if N.raz("ry") then G.dzwiek("g_goliat", 1.2, .55) G.wstrzas(8) N.pyl(w.x, w.y, 3.4, 30, SNI, 9, 2) end
	else w.stan, w.t = "stoi", t end
end }
-- Chce uciec z zabawkami, ale wpada do własnego worka głową w dół. Kapcie kopią, zabawki wychodzą na wolność, a worek odskakuje w siną dal.
B.SMIERC = { i3kramp = { dl = 6.2, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.rot, w.pod = w.sx, w.sy, 45, nil
	if t < 1.2 then w.z, w.stan, w.t = 0, "i3lezyk", t if N.raz("b") then G.dzwiek("g_owca", 1.2, .5) for _, p in Be_.poc do if p.lz then p.dl = 0 end end end w.x = w.sx + sin(t * 34) * .06
	elseif t < 1.9 then w.stan, w.t, w.z = "i3szokk", t, sin((t - 1.2) / .7 * pi) * 2.6 if N.raz("h") then G.dzwiek("rzut", 1, .7) end
	else
		w.stan, w.t = "i3sam2", t w.z = 0 if N.raz("pl") then G.dzwiek("g_p1plask", 1.3, .5) G.wstrzas(7) N.pyl(w.x, w.y, 1.6, 12, SNI, 7, 1) end if t < 4.2 and N.raz("ko" .. floor(t / .35)) then G.dzwiek("g_borsuk", .5, .7) end
		-- zabawki wyskakują z dziury po jednej
		for i = 0, 4 do local a = 2.4 + i * .75 local X, Y = w.sx + cos(a) * 4.6, w.sy + sin(a) * 4.6 if t > 2.8 + i * .3 and N.raz("s" .. i) then table.insert(Be_.poc, { typ = "i3zab" .. i, x = X, y = Y, z = 0, t = 0, dl = 4, stoi = true, fr = function(p) return floor(p.t * 5 + i * .5) % 2 end }) end if t > 2.2 + i * .3 and N.raz("z" .. i) then G.dzwiek("g_pop", .9, 1 + i * .15) table.insert(Be_.poc, { typ = "i3zab" .. i, x = w.sx, y = w.sy, z = 2, X0 = w.sx, Y0 = w.sy, X = X, Y = Y, t = 0, dl = .6, fr = function(p) return floor(p.t * 10) % 2 end }) end end
		if t > 4.2 then local e = t - 4.2 w.x, w.y, w.z = w.sx + e * 5, w.sy + e * 5, abs(sin(e * pi * 2)) * 1.4 if N.raz("sk" .. floor(e * 2)) then G.dzwiek("g_pop", .7, .7) N.pyl(w.x, w.y, 1, 6, SNI, 5, .5) end w.gl = e > 1.5 and min(1, (e - 1.5) / .4) or nil if N.raz("br") then G.dzwiek("g_p5brawo", .8, 1.4) end end
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza * .8) % 8
	elseif st == "i3miot" then if q and q.ile == 0 and (q.doj or 0) > 0 and t == 0 then return "idzie", floor(czas * 12) % 8 end local e = q and q.cT and t - q.cT or -.1 return "miota", e < -.08 and 0 or (q and q.ile or 1) % 2 == 1 and 1 or 2
	elseif st == "i3golo" then if t < .75 then return "chucha", 0 elseif t < 1.35 then return "chucha", 1 end return q and q.jT and "slizg" or "hamuje", floor(czas * 7) % 2
	elseif st == "i3worek" then if q and q.ile == 0 and (q.doj or 0) > 0 and t == 0 then return "idzie", floor(czas * 12) % 8 end return "worek", (not q or q.wT) and 0 or 1
	elseif st == "i3wsad" then return "kreci", floor(czas * 10) % 2 elseif st == "i3rzut" then return "rzuca", 0 elseif st == "i3pusto" then return "zaglada", floor(t * 3) % 2
	elseif st == "i3prez" then return "hojny", floor(t / .17) % 2 == 0 and t < 2.4 and 1 or 0
	elseif st == "i3lista" or st == "i3czyta" then return "lista", floor(t * 3) % 2 elseif st == "i3strzep" then return "strzep", floor(czas * 16) % 4 elseif st == "i3lampki" then return "lampki", floor(czas * 4) % 2
	elseif st == "i3lezyk" or st == "oglusz" then return "lezyk", floor(czas * 6) % 4 elseif st == "i3gniewu" or st == "ryczy" then return "gniew", floor(t * 7) % 2 elseif st == "i3szokk" then return "szok", floor(czas * 8) % 2 end
	return "stoi", floor(czas * 2.4) % 4
end
local OSIEM = { chucha = true, hojny = true, lista = true, strzep = true, gniew = true, zaglada = true, hamuje = true, kreci = true, rzuca = true, lezyk = true, szok = true, lampki = true }
function B.rysuj(w, duszek, czas, r)
	if w.stan == "i3sam" then local t = w.t local f = t < 1.8 and floor(t * 6) % 2 or t < 2.6 and 2 or 3 return duszek("i3krw" .. f, M.worek, f) elseif w.stan == "i3sam2" then local f = 4 + floor(czas * 7) % 2 return duszek("i3krw" .. f, M.worek, f) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i3kr{an}{r}/{f}`, M.kramp, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, miota = 3, slizg = 2, worek = 2 } do for f = 0, n - 1 do d(`i3kr{an}{r}/{f}`, M.kramp, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { chucha = 2, hojny = 2, strzep = 4, gniew = 2, zaglada = 2, hamuje = 2, kreci = 2, rzuca = 1, lezyk = 4 } do for f = 0, n - 1 do d(`i3kr{an}{r}/{f}`, M.kramp, r * 22.5, an, f) end end end
	end
	for f = 0, 1 do for _, an in { "lista", "lampki", "szok" } do d(`i3kr{an}2/{f}`, M.kramp, 45, an, f) end for c = 0, 2 do d(`i3zar{c}{f}`, M.zarowka, c, f) end d("i3drut" .. f, M.drut, f) end for f = 0, 5 do d("i3krw" .. f, M.worek, f) end for f = 0, 3 do d("i3polysk" .. f, M.polysk, f) end
end
function B.podloga() end
-- połysk na śliskiej podłodze i lampki na drutach
function B.duszki(dodaj, duszek, czas)
	if not mj or not K_ then return end
	if lod > .05 then for i = 0, 35 do if i / 36 < lod then local a, r = i * 2.4, 2.62 * sqrt(i + .5) local x, y = mj.dx + cos(a) * r, mj.dy + sin(a) * r if (K_.x - x) ^ 2 + (K_.y - y) ^ 2 < 500 then local f = (i * 3 + floor(czas * 3 + i * .37)) % 4 dodaj(duszek("i3polysk" .. f, M.polysk, f), { x = x - 1.6, y = y + 1.6 }, 0) end end end end
	local w = szukaj() if not w or w.hp <= 0 or w.stan ~= "i3lampki" or not Be_ then return end
	local l, z = lampki(mj.dx, mj.dy), .5 + max(0, 1 - w.t / .7) ^ 2 * 9
	local pali = { false, false, false } for _, s in Be_.strefy do if s.x then for c = 0, 2 do if not pali[c + 1] then for _, e in l do if e.c == c then if abs(e.x - s.x) < .1 and abs(e.y - s.y) < .1 then pali[c + 1] = true end break end end end end end end
	for _, e in l do if (K_.x - e.x) ^ 2 + (K_.y - e.y) ^ 2 < 420 then
		local f = pali[e.c + 1] and floor(czas * 9) % 2 == 0 and 1 or 0 local h = z + sin(czas * 2 + e.i + e.j) * .12
		dodaj(duszek(`i3zar{e.c}{f}`, M.zarowka, e.c, f), { x = e.x, y = e.y }, h)
		for i = 1, 2 do dodaj(duszek("i3drut" .. i % 2, M.drut, i % 2), { x = e.x + i * 1.46, y = e.y }, h + 1.5) end
	end end
end
return B
