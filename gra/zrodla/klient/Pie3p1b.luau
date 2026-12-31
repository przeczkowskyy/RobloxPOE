--!native
--!optimize 2
-- Boss: MADAME PIROUETTE. Baletnica z lodu na łyżwach; tańczy dla pingwinów i dla siebie, głównie dla siebie.
-- Zwykły atak: piruet, z którego wyjeżdża po stycznej prosto w kotka. Jej pomysł: ślady łyżew. Każda linia, którą wyjeździ, zostaje w lodzie, a po ukłonie wszystko pęka wzdłuż linii. Pingwiny rzucają róże: kto wjedzie na różę, ten leży, a najczęściej wjeżdża ona.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.35 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SN, SNC, SNJ, LO, LOC, LOJ, LOK = PAL.i3sni, PAL.i3snic, PAL.i3snij, PAL.i3lod, PAL.i3lodc, PAL.i3lodj, PAL.i3lodk
local GL, GLC, GLJ, WDJ = PAL.i3gle, PAL.i3glec, PAL.i3glej, PAL.i3wodj
local ZO, ZOJ, ZF, ZFJ = PAL.i3zor, PAL.i3zorj, PAL.i3zof, PAL.i3zofj
local CZ, CZC, CZJ, ZL, ZLC, RO = PAL.i3czer, PAL.i3czec, PAL.i3czej, PAL.i3zlo, PAL.i3zloc, PAL.i3roz
local GR, GRJ, CH, CHJ, ME, MEJ = PAL.i3gra, PAL.i3graj, PAL.i3cho, PAL.i3choj, PAL.i3met, PAL.i3metj
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end

-- ---------- wygląd ----------
-- pr/le = ręce { pochylenie (minus = do przodu), uniesienie w bok, zgięcie }, np/nl = nogi tak samo; tut = o ile faluje spódniczka
local POZ = {
	stoi = function(f) local s = ({ 0, .5, 1, .5 })[f + 1] return { z = s * .3, pr = { -20, 46 + s * 6, -50 }, le = { -20, 46 + s * 6, -50 }, np = { 0, 6, 0 }, nl = { 14, 10, 10 }, tut = s } end,
	-- jedzie: raz jedna, raz druga noga z tyłu
	idzie = function(f) local a = f / 8 * 2 * pi local s = sin(a) return { chyl = 16, bok = s * 10, z = abs(cos(a)) * .3, pr = { -30 - s * 30, 60, -20 }, le = { -30 + s * 30, 60, -20 }, np = { max(0, s) * 52, 8, 0 }, nl = { max(0, -s) * 52, 8, 0 }, tut = s } end,
	-- piruet: noga przy kolanie, ręce w kółko nad głową; f = ćwierć obrotu
	kreci = function(f) return { tul = f * 45, z = .4, pr = { -172, 22, -34 }, le = { -172, 22, -34 }, np = { 0, 0, 0 }, nl = { -60, 40, 110 }, tut = f % 2, oko = "zamk", wir = f } end,
	-- wyjazd: jaskółka, noga prosto do tyłu, ręce jak skrzydła
	mknie = function(f) return { chyl = 58, gl = -46, z = -.6 + f * .2, pr = { -20, 92, 0 }, le = { -20, 92, 0 }, np = { -54, 0, 0 }, nl = { 34 + f * 4, 0, 0 }, tut = f, oko = "zly", ust = true } end,
	-- ukłon: noga z tyłu, głowa w dół, ręce szeroko
	uklon = function(f) return ({ { chyl = -8, gl = -10, pr = { -150, 40, 0 }, le = { -150, 40, 0 }, np = { 0, 4, 0 }, nl = { 20, 12, 10 }, ust = true }, { chyl = 52, gl = 20, z = -1.6, pr = { 20, 76, 0 }, le = { -90, 10, -30 }, np = { -30, 4, 40 }, nl = { 46, 6, 30 }, oko = "zamk" } })[f + 1] end,
	-- skok: 0 przysiad, 1 rozkręca się w powietrzu, 2 szpagat w powietrzu
	axel = function(f) return ({ { chyl = 22, z = -2.4, pr = { 40, 40, 0 }, le = { 40, 40, 0 }, np = { -60, 12, 90 }, nl = { -60, 12, 90 }, oko = "zly" }, { lata = true, tul = 60, pr = { -50, -14, -90 }, le = { -50, -14, -90 }, np = { 0, 2, 0 }, nl = { 4, 2, 0 }, oko = "zamk", wir = 1 }, { lata = true, chyl = -10, gl = -14, pr = { -160, 50, 0 }, le = { -160, 50, 0 }, np = { -84, 0, 0 }, nl = { 84, 0, 0 }, ust = true } })[f + 1] end,
	-- woła publiczność: jedna ręka do nieba, druga na sercu
	wola = function(f) return { chyl = -10, gl = -16, z = f * .4, pr = { -168, 16 + f * 14, 0 }, le = { -70, -20, -80 }, np = { 0, 4, 0 }, nl = { 16, 14, 20 }, ust = true, oko = f == 1 and "zamk" or nil } end,
	-- tupie ze złości
	gniew = function(f) return { chyl = f == 0 and 12 or -6, gl = 4, bok = f == 0 and -5 or 5, pr = { 10, 26, -20 }, le = { 10, 26, -20 }, np = { f == 0 and -50 or 0, 8, f == 0 and 70 or 0 }, nl = { f == 1 and -50 or 0, 8, f == 1 and 70 or 0 }, oko = "zly", ust = true, czer = true } end,
	-- leży jak długa, nogi się plączą
	lezy = function(f) return { lezy = true, pr = { -160 + ({ 0, 8, 0, -8 })[f + 1], 40, 0 }, le = { -160 - ({ 0, 8, 0, -8 })[f + 1], 50, 0 }, np = { 6 + f % 2 * 24, 10, 20 + f % 2 * 40 }, nl = { 6 + (f + 1) % 2 * 24, 14, 20 + (f + 1) % 2 * 40 }, oko = "x", ust = true, gw = f } end,
	-- płacze ze wzruszenia
	placz = function(f) return { chyl = 8, gl = 16, z = f * .2, pr = { -110, -24, -84 }, le = { -110, -24, -84 }, np = { 0, 4, 0 }, nl = { 0, 4, 0 }, oko = "zamk", lzy = f } end,
}
function M.prima(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = POZ[an](f)
	local b
	if p.lezy then b = o:at(0, .3, .3, 0, 1, 84) else b = o:at(0, 0, .76 + (p.z or 0) * .1, p.tul or 0, 1, 0, (p.bok or 0) * .4) end
	-- nogi z bioder: białe rajstopy, łyżwy z czerwoną wstążką
	local function noga(q, n)
		local a = b:at(q * .15, 0, 0, 0, 1, n[1], -q * n[2]) a:m(0, 0, -3.8, 2, 2.1, 4.2, LOJ) local e = a:at(0, 0, -.36, 0, 1, n[3] or 0) e:m(0, 0, -2.4, 1.7, 1.8, 2.8, LOJ) e:m(0, 0, -3, 2.4, 2.5, 1.8, SNJ) e:m(0, 0, -1.4, 2.7, 2.8, .6, CZ) e:m(0, -.6, -3.4, 2.2, 3.6, 1.2, SNJ) e:m(0, -.4, -4.2, .7, 4.8, .9, MEJ) e:m(0, -2.9, -3.9, .7, .8, .9, SNJ)
	end
	noga(-1, p.np) noga(1, p.nl)
	local t = b:at(0, 0, -.02, 0, 1, p.lezy and 0 or (p.chyl or 0), (p.bok or 0) * .6)
	-- spódniczka: cztery warstwy, każda faluje osobno
	local tt = p.tut or 0
	kr(t, 0, 0, -.6, 9.4, 1, CZJ) for i = 0, 7 do local a = i * pi / 4 + tt * .3 local u = sin(i * 2.4 + tt * 2) * .5 t:m(cos(a) * 5.6, sin(a) * 5.6, -.4 + u, 4, 4, .8, i % 2 == 0 and SNJ or RO) t:m(cos(a + .39) * 7.4, sin(a + .39) * 7.4, .1 + u, 2.6, 2.6, .6, i % 2 == 0 and LOK or SNJ) end kr(t, 0, 0, .5, 9.8, .8, RO) kr(t, 0, 0, 1.1, 6, .8, CZJ)
	-- gorset ze śnieżynką, ramiona
	t:m(0, 0, 1.6, 4.6, 3.4, 2.4, CZ) t:m(0, 0, 3.6, 5.6, 3.8, 2.6, CZ) t:m(0, -2, 1.8, 1.2, .4, 4, CZJ) t:m(0, -2.2, 4, 2, .3, .6, SNJ) t:m(0, -2.2, 3.4, .6, .3, 1.8, SNJ) t:m(0, 0, 6, 6.4, 3.4, 1.4, LOJ) t:m(0, 0, 5.8, 6, 4, .7, SNJ) t:m(0, 0, 7.2, 2, 2, 1.6, LOJ)
	local function reka(q, r) local a = t:at(q * .34, 0, .68, 0, 1, r[1], -q * r[2]) a:m(0, 0, -3.4, 1.6, 1.6, 3.8, LOJ) a:m(0, 0, -.8, 2.4, 2.4, 1.6, RO) local e = a:at(0, 0, -.32, 0, 1, r[3]) e:m(0, 0, -3, 1.4, 1.4, 3.2, LOJ) e:m(0, 0, -3.2, 1.8, 1.8, .9, CZJ) e:m(0, -.2, -4.4, 1.5, 1.2, 1.5, LOK) end
	reka(-1, p.pr) reka(1, p.le)
	-- głowa: kok, korona, rzęsy, bardzo zadarty nos
	local h = t:at(0, -.02, .86, 0, 1, (p.gl or 0) - (p.lezy and 0 or (p.chyl or 0) * .55))
	h:m(0, 0, 0, 6.2, 5.4, 5.4, LOJ) h:m(0, 0, .8, 6.8, 5, 3.4, LOJ) h:m(-1.8, -2.8, 3.6, 1.6, .3, 1, LOK) h:m(0, .4, 4.4, 6.8, 5.6, 1.4, GLJ) h:m(0, 1.8, 1, 7, 2.6, 4.4, GLJ) for q = -1, 1, 2 do h:m(q * 3.3, -1.2, 2.4, 1, 2, 2.6, GLJ) h:m(q * 2.2, 0, 5.4, 1.5, 1.5, 1.6, CZJ) h:m(q * 2.4, 0, 6.8, .9, .9, 1, RO) end -- małe różki
	kr(h, 0, 1.4, 5.6, 3.4, 2.8, GLJ) kr(h, 0, 1.4, 5.8, 3.8, .7, CZ) for i = -2, 2 do h:m(i * 1.1, -2, 5.6, .8, .8, i == 0 and 2.6 or abs(i) == 1 and 1.8 or 1.2, i == 0 and ZL or ZLC) end h:m(0, -2.2, 7.6, .9, .5, .9, CZJ) h:m(0, -2, 5.4, 5.6, 1, .6, ZL)
	for q = -1, 1, 2 do
		local ok = p.oko
		if ok == "x" then for c = -1, 1, 2 do h:at(q * .16, -.29, .26, 0, 1, 0, c * 45):m(0, 0, -1, .6, .4, 2, INK) end
		elseif ok == "zamk" then h:m(q * 1.6, -2.8, 2.2, 1.9, .4, .5, INK) for i = 0, 1 do h:m(q * (1.2 + i * 1), -2.9, 1.7, .4, .4, .6, INK) end h:m(q * 1.6, -2.7, 2.7, 2, .4, .9, ZF)
		else h:m(q * 1.6, -2.8, 1.8, 1.8, .4, 2, PAP) h:m(q * 1.5, -3, 1.9, .9, .4, 1.4, INK) h:m(q * 1.6, -2.9, 3.6, 2.2, .5, .5, INK) h:m(q * 2.7, -2.9, 3.9, .8, .5, .6, INK) if ok == "zly" then h:at(q * .16, -.3, .46, 0, 1, 0, q * -24):m(0, 0, 0, 2.4, .4, .6, GLC) else h:m(q * 1.7, -2.9, 4.8, 1.8, .4, .4, GL) end end
		h:m(q * 2.3, -2.7, .9, 1.4, .4, .9, p.czer and CZ or RO)
		if p.lzy then h:m(q * 2, -3, 1.2 - p.lzy * .6, .7, .4, 1.4, WDJ) end
	end
	h:m(0, -3.2, 1.6, .9, 1.1, .8, LOJ) h:m(0, -3.6, 2, .8, .6, .6, CZJ) if p.ust then h:m(0, -2.9, .1, 1.6, .4, 1.3, CZC) else h:m(0, -2.9, .5, 1.3, .4, .5, CZ) end
	if p.wir then for i = 0, 5 do local a = i * pi / 3 + p.wir * .8 local r = 9 + i % 3 * 1.4 b:m(cos(a) * r, sin(a) * r, -5 + i * 2.6, 2.2, 2.2, .6, i % 2 == 0 and LOK or SNJ) end end
	if p.gw then for i = 0, 2 do local a = p.gw * pi / 2 + i * 2.1 o:m(cos(a) * 5, -9 + sin(a) * 5, 9, 1.4, 1.4, 1.4, i == 0 and PAP or ZL) end end
	return R.duszek(o, { prog = .6 })
end
-- partner z kostek lodu: kwadratowy, dumny, monokl. f: 0-1 czeka, 2-3 jedzie
function M.ksiaze(rot, f)
	local o = R.model(rot, 2.1) local jed = f >= 2 local e = f % 2
	for q = -1, 1, 2 do o:m(q * 1.7, jed and q * (1 + e) or 0, 0, .8, 4.6, .9, MEJ) o:m(q * 1.7, jed and q * (1 + e) or 0, .8, 2.4, 3.2, 1.4, GR) o:m(q * 1.7, jed and q * (.6 + e * .6) or 0, 2, 2, 2, 4, GLJ) end
	local b = o:at(0, 0, .58, 0, 1, jed and 22 or 0) b:m(0, 0, 0, 7.4, 5, 7, LO) b:m(0, -2.6, .4, 6.6, .3, 6.2, LOJ) b:m(-2.4, -2.8, 4, .8, .3, 2.2, LOK) b:m(0, -2.8, 0, 1.6, .4, 6.6, GR) for i = 0, 2 do b:m(0, -3.1, .8 + i * 2, .8, .3, .8, ZL) end for q = -1, 1, 2 do b:m(q * 3.8, 0, 5.8, 3, 3.4, 1.2, ZL) b:m(q * 3.8, 0, 5, 2.4, 2.8, .8, ZLC) end b:m(0, 2.8, -2, 8, .6, 9, CZ)
	for q = -1, 1, 2 do local r = b:at(q * .44, 0, .6, 0, 1, jed and (q < 0 and -150 or 20) or -20, -q * (jed and 30 or 34)) r:m(0, 0, -5, 1.9, 1.9, 5.4, LO) r:m(0, 0, -6.2, 2.3, 2.3, 1.7, SNJ) end
	local h = b:at(0, -.04, .72, 0, 1, jed and -16 or e * -4) h:m(0, 0, 0, 6.4, 5.8, 6.2, LO) h:m(0, -3, .3, 5.8, .3, 5.6, LOJ) h:m(-2, -3.2, 4, .7, .3, 1.4, LOK) for q = -1, 1, 2 do h:m(q * 1.5, -3.3, 2.8, 1.4, .3, 1.7, PAP) h:m(q * 1.4, -3.5, 2.9, .7, .3, 1.2, INK) h:m(q * 1.6, -3.3, 5, 2, .4, .6, GR) h:m(q * 1.2, -3.6, 1.4, 2, .6, .8, GR) h:m(q * 2.4, -3.6, 1.9, .8, .6, .8, GR) end h:m(1.5, -3.6, 2.4, 2, .2, .4, ZL) h:m(0, .2, 6.2, 5.6, 4.4, .8, ZL) for i = -1, 1 do h:m(i * 1.9, -1.4, 7, 1.1, 1.1, 1.4, ZL) end
	return R.duszek(o, { prog = .55 })
end
-- ślad łyżwy: osobny typ na każdy kierunek; 0 świeża rysa, 1-2 świeci i zaraz pęknie
for k = 0, 7 do B.POC["i3slad" .. k] = function(f)
	local o = R.model(k * 22.5, 1.25) for q = -1, 1, 2 do o:m(q * .7, 0, 0, f == 0 and .7 or 1.1, 17, .3, f == 0 and LOK or f == 1 and CZJ or SNJ) end for i = -2, 2 do local s = i % 2 * 2 - 1 o:m(s * (f == 0 and 1.8 or 2.6), i * 3.4, 0, f == 0 and 1.2 or 3, .7, .3, f == 0 and LOJ or i % 2 == 0 and SNJ or CZJ) end
	return R.duszek(o, { prog = .4, cien = false })
end end
-- lodowa róża: 0-1 leci, 2 wbita w lód
function B.POC.i3rozal(f)
	local o = R.model(45, 1.85) if f == 2 then kr(o, 0, 0, 0, 7, .7, SNJ) for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 4.4, sin(a) * 4.4, 0, 1.8, 1.8, 1 + i % 2, LOK) end end
	local b = f == 2 and o:at(0, 0, .02, 0, 1, 0, 10) or o:at(0, 0, .6, 0, 1, f * 90) b:m(0, 0, 0, .9, .9, 7, CHJ) b:m(1.4, 0, 2.6, 2.2, 1, 1, CHJ) b:m(-1.4, 0, 4, 2.2, 1, 1, CHJ) kr(b, 0, 0, 6.6, 5, 2.6, CZ) kr(b, 0, 0, 8.4, 4, 2, CZJ) kr(b, 0, 0, 10, 2.2, 1, RO) b:m(-1.4, -2.2, 7.4, 1, .5, 1, LOK) return R.duszek(o, { prog = .4 })
end
-- krąg światła na lodzie
function M.swiatlo(f) local m = R.model(45, 2) local o = m:at(0, -1.131, 0) for i = 0, 15 do local a = i * pi / 8 + f * .1 o:at(cos(a) * 1.42, sin(a) * 1.42, 0, a * 57.3 + 90):m(0, 0, 0, 4.4, 1.2, .3, i % 2 == 0 and ZL or SNJ) end for i = 0, 5 do local a = i * 1.05 - f * .2 local r = 4 + i % 3 * 3.4 o:m(cos(a) * r, sin(a) * r, 0, 1.2, 1.2, .3, ZL) end return R.duszek(m, { prog = .3, cien = false }) end
B.M = M

-- ---------- lista ----------
B.T = { i3prima = { n = "MADAME PIROUETTE", hp = 330000, bije = 4, exp = 380, zl = { 1100, 1450 }, r = 1.5, wys = 5.4, pas = 7.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 20, boss = true, dud = true, kol = { LOJ, LOK, CZJ, SNJ, CZ } } }
B.STANY = { "i3pir", "i3fig", "i3uklon", "i3axel", "i3roze", "i3upad", "i3spot", "i3duet", "i3gniewb", "i3zjezd", "i3placz", "i3wierc" }
local LOD, PLA = { LOJ, LOK, LO }, { CZ, CZJ, RO, SNJ }
B.LOD = LOD
local SILA = { 1, 1.1, 1.22 }
local G_, Be_, K_ = nil, nil, nil
local function klot(r) return floor((r + 720) / 22.5 + .5) % 8 end
local RA = 15.6

-- pociski z ujemnym czasem czekają tu na swoją kolej (silnik ruszyłby je od razu)
local cze = {}
local function puszczaj(poc, dt) for i = #cze, 1, -1 do local p = cze[i] p.cz -= dt if p.cz <= 0 then table.remove(cze, i) if p.kto.hp > 0 and p.dl > 0 then table.insert(poc, p) end end end end
function B.start(N, RU)
	local G, Be, obrot, los, sypnij, poc = N.G, N.Be, N.obrot, N.los, N.sypnij, N.poc
	local function rzuc(p) if p.t < 0 then p.cz, p.t = -p.t, 0 table.insert(cze, p) else table.insert(poc, p) end end
	G_, Be_, K_ = G, Be, N.kot
	local cRO, cLK, cZL, cCZ = O.c(CZJ), O.c(LOK), O.c(ZL), O.c(CZ)
	local function sila(w, a, b) return N.sila(w, a, b) * SILA[w.fazaB or 1] end
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, sl = {}, rzT = 1.5 } w.wol = q end return q end
	local function stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	local function wolny(w, odp) stan(w, "stoi") w.z = 0 w.odp = odp or ({ .6, .45, .3 })[w.fazaB or 1] end
	local function wsrod(w, X, Y, r) local a, b = X - w.dx, Y - w.dy local l = sqrt(a * a + b * b) if l > r then return w.dx + a / l * r, w.dy + b / l * r end return X, Y end
	local function kasuj(w, q) table.clear(cze) for _, p in poc do if p.lz == w then p.dl = 0 end end q.sl = {} end

	-- ---------- ślady: linia od (x, y) w kierunku rot ----------
	local function slad(w, q, x, y, rot, dl, V)
		local a, b = G.kier(rot) local s = { x = x, y = y, rot = rot, dl = dl, l = {} }
		for i = 1, max(1, floor(dl / 2 + .5)) do local e = (i - .5) * dl / max(1, floor(dl / 2 + .5)) local p = { typ = "i3slad" .. klot(rot), x = x + a * e, y = y + b * e, z = 0, t = -e / (V or 20), dl = 60, stoi = true, kto = w, lz = w, fr = function() return s.pek and floor(G.czas() * 12) % 2 + 1 or 0 end } rzuc(p) table.insert(s.l, p) end
		table.insert(q.sl, s) while #q.sl > 16 do local z = table.remove(q.sl, 1) for _, p in z.l do p.dl = 0 end end
		return s
	end
	-- wszystko pęka po liniach
	local function peka(w, q, op)
		local lista = q.sl q.sl = {} if #lista == 0 then return end
		G.dzwiek("g_p5peka", 1, .8)
		for i, s in lista do
			s.pek = true local a, b = G.kier(s.rot)
			Be.pas(s.x, s.y, s.rot, s.dl, .95, op, sila(w, 26, 32), w, function()
				for _, p in s.l do p.dl = 0 end if i % 2 == 1 then G.dzwiek("g_lod", .7, .8 + i % 5 * .1) end if i == 1 then G.wstrzas(7) G.dzwiek("rozbicie", 1, .8) end
				for k = 0, floor(s.dl / 2.4) do sypnij(s.x + a * k * 2.4, s.y + b * k * 2.4, .6, 5, LOD, 7) end
			end, { kolor = cRO })
		end
	end
	-- pierwsza róża na drodze od (x, y): zwraca odległość
	local function nadrodze(x, y, a, b, dl)
		local naj, kt = nil, nil for _, p in poc do if p.typ == "i3rozal" and p.lezy and p.t < p.dl then local u, v = p.x - x, p.y - y local l, bok = u * a + v * b, abs(u * b - v * a) if l > 1.2 and l < dl and bok < 1.25 and (not naj or l < naj) then naj, kt = l, p end end end
		return naj, kt
	end
	-- róża spada na (X, Y); zostaje, gdy zost
	local function roza(w, X, Y, T, zost, dmg)
		rzuc({ typ = "i3rozal", x = X, y = Y, z = 7, t = 0, dl = T, stoi = true, kto = w, fr = function(p) p.z = max(0, 7 * (1 - p.t / T)) return floor(p.t * 8) % 2 end })
		Be.strefa(X, Y, 1.35, T, dmg or sila(w, 16, 21), w, function(a, b)
			G.dzwiek("g_p4brzdek", .4, 1.4) sypnij(a, b, .8, 6, PLA, 5) if not zost or w.hp <= 0 then return end
			local n = 0 for _, p in poc do if p.typ == "i3rozal" and p.lezy then n += 1 end end if n >= 6 then return end
			rzuc({ typ = "i3rozal", x = a, y = b, z = 0, t = 0, dl = 26, stoi = true, lezy = true, kto = w, lz = w, fr = function() return 2 end })
		end, cRO)
	end
	-- jedzie prosto: szkodę niesie pył spod łyżew
	local function pyl(w, a, b, dl, V, sz) rzuc({ typ = "i3pryz", x = w.x, y = w.y, z = .1, vx = a * V, vy = b * V, t = 0, dl = dl / V, dmg = sila(w, sz or 22, (sz or 22) + 5), kto = w, r = 1.25, przez = true, fr = function(p) return floor(p.t * 18) % 4 end }) end
	local function potknij(w, q, p) if p then p.dl = 0 sypnij(p.x, p.y, 1, 16, PLA, 7) end w.hp = max(w.mhp * .02, w.hp - w.mhp * .015) stan(w, "i3upad") end
	local S = {}

	-- PIROUETTE: kręci się w miejscu, potem wyjeżdża po stycznej; w następnych fazach zaraz drugi i trzeci raz
	function S.i3pir(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.ile, q.et, q.etT = true, 0, d > 8 and "dojazd" or "kreci", 0 q.kreT = nil end
		q.etT += dt
		if q.et == "dojazd" then obrot(w, G.cel(w, dx, dy), 600 * dt) N.gonKota(w, dx, dy, 10, dt) if d < 6 or q.etT > .9 then q.et, q.etT = "kreci", 0 end return end
		w.kx, w.ky = 0, 0
		if q.et == "kreci" then
			local T = q.ile == 0 and .85 or .6
			if not q.kreT then q.kreT = true G.dzwiek("g_p3smig", .7, 1.2 + q.ile * .2) Be.strefa(w.x, w.y, 2.6, T - .15, sila(w, 18, 23), w, function(X, Y) sypnij(X, Y, 2, 12, LOD, 6) G.dzwiek("g_lod", .5, 1.4) end) end
			if q.etT > T - .42 and not q.lin then
				q.lin = true w.rot = G.cel(w, dx, dy) local a, b = G.kier(w.rot) local dl = 0 local mx = min(12, d + 4.5) for i = 1, floor(mx * 2) do local X, Y = w.x + a * i * .5, w.y + b * i * .5 if (X - w.dx) ^ 2 + (Y - w.dy) ^ 2 > RA * RA then break end dl = i * .5 end
				q.a, q.b, q.dl, q.prz = a, b, max(1, dl), 0 q.na, q.kt = nadrodze(w.x, w.y, a, b, q.dl) if q.na then q.dl = q.na end
				Be.pas(w.x, w.y, w.rot, q.dl + .6, 1.1, .6, 0, w, nil, {})
			end
			if q.etT > T + .18 then q.et, q.etT, q.lin = "mknie", 0, nil q.ile += 1 slad(w, q, w.x, w.y, w.rot, q.dl, 21) pyl(w, q.a, q.b, q.dl, 21) G.dzwiek("g_p3smig", .9, 1.5) G.dzwiek("g_p5sypie", .5, 1.4) end
		elseif q.et == "mknie" then
			local s = min(21 * dt, q.dl - q.prz) q.prz += s w.x += q.a * s w.y += q.b * s
			if q.prz >= q.dl - .01 then
				if q.na then q.na = nil potknij(w, q, q.kt) return end
				if q.ile < fa then q.et, q.etT, q.kreT = "kreci", 0, nil else q.et, q.etT = "koniec", 0 end
			end
		elseif q.etT > .3 then wolny(w) end
	end
	-- FIGURE SKATING: wyjeżdża cały wzór, a potem się kłania
	local function wzor(w, fa, dx, dy)
		local l, a0 = {}, los(0, 6.28)
		if fa == 1 then for i = 0, 5 do local u = -13 + i * 5.2 local v = (i % 2 * 2 - 1) * sqrt(max(4, 210 - u * u)) l[i + 1] = { cos(a0) * u - sin(a0) * v, sin(a0) * u + cos(a0) * v } end -- zygzak przez całe lodowisko
		elseif fa == 2 then for i = 0, 9 do local r = 15 - i * 1.35 local a = a0 + i * 1.12 l[i + 1] = { cos(a) * r, sin(a) * r } end -- ślimak
		else for k = 0, 1 do local c, z = cos(a0 + k * pi / 2), sin(a0 + k * pi / 2) for i = 0, 3 do local u, v = i < 2 and -5.6 or 5.6, (i == 1 or i == 2) and 13.4 or -13.4 l[#l + 1] = { c * u - z * v, z * u + c * v } end end end -- krata jak do gry w kółko i krzyżyk: dziewięć kieszeni
		return l
	end
	function S.i3fig(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum, q.P, q.i, q.doj = true, wzor(w, fa, dx, dy), 1, true G.dzwiek("g_skrzypce", 1, 1.1)
			-- cały wzór widać z góry, bardzo krótko
			for i = 2, #q.P do local a, b = q.P[i - 1], q.P[i] Be.pas(w.dx + a[1], w.dy + a[2], G.kat(b[1] - a[1], b[2] - a[2]), sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2), .35, .75 + i * .12, 0, w, nil, { kolor = cLK }) end
		end
		local p = q.P[q.i] if not p then q.P = nil stan(w, "i3uklon") return end
		local X, Y = w.dx + p[1], w.dy + p[2] local a, b = X - w.x, Y - w.y local l = sqrt(a * a + b * b) local V = q.doj and 18 or 23 + fa * 3
		if q.n ~= q.i then
			q.n = q.i w.rot = G.kat(a, b) if not q.doj and l > .5 then slad(w, q, w.x, w.y, w.rot, l, V) pyl(w, a / l, b / l, l, V, 20) G.dzwiek("g_p3smig", .6, 1.2 + q.i % 3 * .15) end
		end
		local s = min(l, V * dt) if l > .01 then w.x += a / l * s w.y += b / l * s end
		if l - s < .05 then q.i += 1 q.doj = nil end
		-- róże na torze figury zgarnia bez potknięcia: to w końcu artystka
		for _, z in poc do if z.typ == "i3rozal" and z.lezy and (z.x - w.x) ^ 2 + (z.y - w.y) ^ 2 < 1 then z.dl = 0 sypnij(z.x, z.y, .6, 6, PLA, 5) end end
	end
	function S.i3uklon(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky, w.z = 0, 0, 0 q.n = nil
		if not w.bum then w.bum = true w.rot = 45 G.dzwiek("g_p5brawo", .9, 1.1) peka(w, q, fa == 1 and 1.25 or 1.1) end
		if w.t > 2.7 then wolny(w, .3) end
	end
	-- DOUBLE AXEL: znika w górze, na lodzie dwa cienie; ląduje najpierw w jednym, potem w drugim
	function S.i3axel(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.L, q.nl = true, nil, 0 obrot(w, G.cel(w, dx, dy), 720) end
		if w.t < .35 then return end
		if not q.L then
			local kx, ky = w.x + dx, w.y + dy local a = los(0, 6.28) local l = { { kx, ky } } for i = 2, fa + 1 do a += los(1.7, 2.6) local X, Y = wsrod(w, kx + cos(a) * 4.6, ky + sin(a) * 4.6, 14.5) l[i] = { X, Y } end
			q.L, q.x0, q.y0, q.t0 = l, w.x, w.y, w.t G.dzwiek("zryw", .9, 1.2)
			q.cT = {} for i, p in l do local T = 1.15 + (i - 1) * .55 q.cT[i] = T Be.strefa(p[1], p[2], 2.6, T, sila(w, 25, 31), w, function(X, Y) G.wstrzas(6) G.dzwiek("wielkie", .9, 1.2) G.dzwiek("g_lod", 1, .9) sypnij(X, Y, 2.2, 22, LOD, 8) if i == 1 or fa == 3 then Be.fala(X, Y, 2.4, 9, 8.6, sila(w, 14, 18), w, {}) end end, i % 2 == 1 and cRO or cLK) end
		end
		local t = w.t - q.t0 local i = 1 while q.L[i] and t > q.cT[i] do i += 1 end
		local p = q.L[i] if not p then w.z = 0 q.L = nil wolny(w, .5) return end
		local ta = i == 1 and 0 or q.cT[i - 1] local e = min(1, (t - ta) / (q.cT[i] - ta)) local A = i == 1 and { q.x0, q.y0 } or q.L[i - 1]
		w.x, w.y, w.z = A[1] + (p[1] - A[1]) * e, A[2] + (p[2] - A[2]) * e, 4 * e * (1 - e) * (i == 1 and 6.5 or 2.6) q.h = i
	end
	-- ENCORE: publiczność rzuca róże, część zostaje w lodzie
	function S.i3roze(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 200 * dt)
		if not w.bum then w.bum, q.ile = true, 0 end
		local n = 8 + fa * 3
		if q.ile < n and w.t > .5 + q.ile * .17 then
			q.ile += 1 local X, Y if q.ile % 4 == 1 then X, Y = w.x + dx, w.y + dy else local a, r = los(0, 6.28), los(2, 7) X, Y = wsrod(w, w.x + dx + cos(a) * r, w.y + dy + sin(a) * r, 15) end roza(w, X, Y, .85, q.ile % 4 == 2)
			if q.ile % 5 == 1 then G.dzwiek("g_p2klask", .7, 1.1) end
		end
		if w.t > .5 + n * .17 + 1 then wolny(w, .3) end
	end
	-- STAY IN THE SPOTLIGHT: gasną światła, bezpiecznie jest tylko w reflektorze; ona oczywiście też tam jedzie
	function S.i3spot(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.nT = true, 0, .7 end
		local n = fa == 3 and 4 or 3
		if q.ile < n and w.t > q.nT then
			q.ile += 1 local T = 1.55 - q.ile * .1 local X, Y local a = los(0, 6.28) if q.ile == 1 then X, Y = w.x + dx + cos(a) * 4, w.y + dy + sin(a) * 4 else X, Y = q.sx + cos(a) * 6.4, q.sy + sin(a) * 6.4 end X, Y = wsrod(w, X, Y, 11.5)
			q.sx, q.sy, q.sT, q.x0, q.y0, q.T = X, Y, w.t, w.x, w.y, T q.nT = w.t + T + .3 G.dzwiek("g_p4tik", 1, .8) w.rot = G.kat(X - w.x + .01, Y - w.y)
			Be.stozek(X, Y, 0, 180, 34, T, sila(w, 28, 34), w, function() G.dzwiek("g_p4blask", .9, .8) G.wstrzas(5) for i = 1, 16 do local e, r = los(0, 6.28), los(4, 15) sypnij(X + cos(e) * r, Y + sin(e) * r, .7, 4, LOD, 7) end end, { od = 3, kolor = O.c(GLJ) })
		end
		if q.sT then local e = min(1, (w.t - q.sT) / (q.T * .7)) e = e * e * (3 - 2 * e) w.x, w.y = q.x0 + (q.sx - q.x0) * e, q.y0 + (q.sy - q.y0) * e w.faza = (w.faza or 0) + dt * 10 end
		if q.ile >= n and w.t > q.nT + .2 then q.sT = nil wolny(w, .4) end
	end
	-- PAS DE DEUX: wjeżdża partner z kostek; mijają się na dwóch równoległych torach, a na finał podrzuca ją prosto w kotka
	function S.i3duet(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.et, q.etT, q.ka = true, 0, "ustaw", 0, los(0, 360) G.dzwiek("g_skrzypce", 1, 1.4) end
		q.etT += dt local n = 4
		if q.et == "ustaw" then
			if not q.S then
				local r = q.ka + q.ile * 65 local a, b = G.kier(r) local kx, ky = w.x + dx - w.dx, w.y + dy - w.dy local s = q.ile % 2 == 0 and 1 or -1
				local function tor(ox) local px, py = kx - b * ox, ky + a * ox local l0 = sqrt(px * px + py * py) if l0 > 11 then px, py = px * 11 / l0, py * 11 / l0 end local e = px * a + py * b local s2 = sqrt(max(4, e * e - (px * px + py * py) + RA * RA)) return px - a * (e + s2), py - b * (e + s2), 2 * s2 end
				local X, Y, l = tor(0) local X2, Y2, l2 = tor(s * 4.8)
				q.S = { X = w.dx + X, Y = w.dy + Y, l = l, r = r, X2 = w.dx + X2 + a * l2, Y2 = w.dy + Y2 + b * l2, l2 = l2, x0 = w.x, y0 = w.y }
				Be.pas(q.S.X, q.S.Y, r, l, 1.15, .95, 0, w, nil, {}) Be.pas(q.S.X2, q.S.Y2, r + 180, l2, 1.15, .95, 0, w, nil, { kolor = cLK })
				rzuc({ typ = "i3ksiaz" .. floor((r + 180 + 720) / 45 + .5) % 8, x = q.S.X2, y = q.S.Y2, z = 0, t = 0, dl = .95, stoi = true, kto = w, lz = w, fr = function(p) return floor(p.t * 5) % 2 end }) sypnij(q.S.X2, q.S.Y2, .8, 10, LOD, 5)
			end
			local c, e = q.S, min(1, q.etT / .6) e = e * e * (3 - 2 * e) w.x, w.y = c.x0 + (c.X - c.x0) * e, c.y0 + (c.Y - c.y0) * e w.rot = e < 1 and G.kat(c.X - c.x0 + .01, c.Y - c.y0) or c.r w.z = sin(e * pi) * 1.6
			if q.etT > .95 then
				q.et, q.etT, q.prz, w.z, w.rot = "mknie", 0, 0, 0, c.r local a, b = G.kier(c.r) slad(w, q, c.X, c.Y, c.r, c.l, 26) slad(w, q, c.X2, c.Y2, c.r + 180, c.l2, 26) pyl(w, a, b, c.l, 26, 24)
				rzuc({ typ = "i3ksiaz" .. floor((c.r + 180 + 720) / 45 + .5) % 8, x = c.X2, y = c.Y2, z = 0, vx = -a * 26, vy = -b * 26, t = 0, dl = c.l2 / 26, dmg = sila(w, 24, 29), kto = w, r = 1.3, przez = true, fr = function(p) return 2 + floor(p.t * 10) % 2 end }) G.dzwiek("g_p3smig", 1, 1.2)
			end
		elseif q.et == "mknie" then
			local c = q.S local a, b = G.kier(c.r) local s = min(26 * dt, c.l - q.prz) q.prz += s w.x += a * s w.y += b * s
			if q.prz >= c.l - .01 then q.S = nil q.ile += 1 q.et, q.etT = q.ile < n and "ustaw" or "rzut", 0 end
		elseif q.et == "rzut" then
			if not q.R then local X, Y = wsrod(w, w.x + dx, w.y + dy, 14) q.R = { X, Y, w.x, w.y } G.dzwiek("rzut", 1, .8) peka(w, q, 1.5) Be.strefa(X, Y, 3.2, 1.15, sila(w, 30, 36), w, function(x, y) G.wstrzas(8) G.dzwiek("wielkie", 1.1, 1) sypnij(x, y, 2.8, 30, LOD, 9) end) end
			local e = min(1, q.etT / 1.15) w.x, w.y, w.z = q.R[3] + (q.R[1] - q.R[3]) * e, q.R[4] + (q.R[2] - q.R[4]) * e, 4 * e * (1 - e) * 6 if e >= 1 then w.z = 0 end
			if q.etT > 1.9 then q.R = nil wolny(w, .8) end
		end
	end
	-- leży: róża pod łyżwą to nie żarty
	function S.i3upad(w, dt) w.kx, w.ky, w.z = 0, 0, 0 if not w.bum then w.bum = true G.dzwiek("g_p1plask", 1.2, .8) G.dzwiek("g_p2smiech", .9, 1.1) G.wstrzas(5) sypnij(w.x, w.y, 1.6, 20, LOD, 7) end if w.t > 4.3 then sypnij(w.x, w.y, 1, 8, LOD, 5) wolny(w, .3) end end
	function S.i3gniewb(w, dt, dx, dy, d, q)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, w.pod, q.sp, q.nr, q.ile, w.z = true, true, 0, 1, 0, 0 q.S, q.L, q.R, q.P, q.sT, q.kreT, q.lin, q.na, q.n = nil, nil, nil, nil, nil, nil, nil, nil, nil for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end kasuj(w, q) Be.ciag(w.x, w.y, 11, -11, .6, w) end
		if q.ile < 4 and w.t > .15 + q.ile * .32 then q.ile += 1 G.dzwiek("g_lod", 1, 1.3 - q.ile * .15) G.wstrzas(2 + q.ile * 2) G.krag(w.x, w.y, 3 + q.ile * 3, .5, cLK) sypnij(w.x, w.y, 2 + q.ile, 22, LOD, 8) end
		if w.t > 1.6 then w.pod = nil for i = 1, 2 do local a = los(0, 6.28) roza(w, w.dx + cos(a) * 7, w.dy + sin(a) * 7, .8, true) end wolny(w, .2) end
	end
	local POPIS = { { "i3fig", "i3axel", "i3roze" }, { "i3spot", "i3fig", "i3axel", "i3roze" }, { "i3duet", "i3axel", "i3spot", "i3fig", "i3roze" } }
	function RU.i3prima(w, dt, dx, dy, d, gon)
		w.t += dt
		puszczaj(poc, dt)
		local fa, q = w.fazaB or 1, mozg(w)
		if w.stan ~= "i3gniewb" and not w.pod and w.hp > 0 and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then w.fazaB = fa + 1 stan(w, "i3gniewb") return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt) obrot(w, G.cel(w, dx, dy), 300 * dt)
		-- gdy na lodzie nie ma ani jednej róży, ktoś z trybun rzuca następną, blisko kotka
		q.rzT -= dt if q.rzT <= 0 then q.rzT = 5 local n = 0 for _, p in poc do if p.typ == "i3rozal" and p.lezy then n += 1 end end if n < 2 then local a = G.kat(dx, dy) + los(-60, 60) local u, v = G.kier(a) local X, Y = wsrod(w, w.x + dx + u * 2.6, w.y + dy + v * 2.6, 14) roza(w, X, Y, .8, true) end end
		if d > 5 then w.stan = "idzie" N.gonKota(w, dx, dy, 6.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then stan(w, "i3pir") return end
		local l = POPIS[fa] q.sp += 1 stan(w, l[(q.sp - 1) % #l + 1])
	end
end
for k = 0, 7 do B.POC["i3ksiaz" .. k] = function(f) return M.ksiaze(k * 45, f) end end

-- ---------- napisy, każdy u siebie ----------
local function szukaj() if not G_ then return nil end for _, w in G_.wrogowie do if w.typ == "i3prima" then return w end end return nil end
local st_ = nil
function B.krok(dt)
	local w = szukaj() local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if st ~= st_ then st_ = st
		local Ka = require(script.Parent.Kampania)
		if st == "i3uklon" then pcall(function() Ka.napis("STAND BETWEEN THE LINES!", O.c(LOJ)) end)
		elseif st == "i3upad" then pcall(function() Ka.baner("WHOOPS!", "nobody saw that. hit her", O.c(CZJ)) end)
		elseif st == "i3spot" then pcall(function() Ka.baner("STAY IN THE SPOTLIGHT!", "everything else freezes", O.c(ZL)) end)
		elseif st == "i3duet" then pcall(function() Ka.napis("HER PARTNER IS HERE!", O.c(LOJ)) end) end
	end
end
function B.czysc() table.clear(cze) st_ = nil end

-- ---------- scenki ----------
-- Zjeżdża z góry w piruecie jak figurka z pozytywki, staje na czubku łyżwy, pingwiny szaleją. Kłania się. Bardzo długo się kłania.
B.SCENKI.i3prima = { dl = 5.2, im = 3.4, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol = 1, nil w.x, w.y, w.rot = w.dx, w.dy, 45
	if t < 2.2 then w.stan, w.t = "i3zjezd", t local e = min(1, t / 2.1) w.z = (1 - e) ^ 1.6 * 9 if N.raz("g") then G.dzwiek("g_skrzypce", 1, 1.2) end if N.raz("d" .. floor(t / .35)) then G.dzwiek("g_p4brzdek", .5, 1.2 + floor(t / .35) % 4 * .15) end
	elseif t < 3.2 then w.z, w.stan, w.t = 0, "i3roze", t if N.raz("lad") then G.dzwiek("g_lod", 1, 1.3) G.dzwiek("g_p5brawo", 1.2, 1) G.wstrzas(5) N.pyl(w.x, w.y, 2.4, 30, LOD, 7, 2) end
	elseif t < 4.6 then w.z = 0 w.stan, w.t = "i3uklon", t < 3.45 and 0 or 1 if N.raz("r") then G.dzwiek("g_p2klask", 1, 1) N.pyl(w.x, w.y, 4, 24, PLA, 6, 5) end if t > 4 and N.raz("r2") then G.dzwiek("g_p2klask", .7, 1.2) N.pyl(w.x, w.y, 4, 16, PLA, 6, 5) end
	else w.stan, w.t = "stoi", t end
end }
local function bezSladow() if Be_ then for _, p in Be_.poc do if p.lz then p.dl = 0 end end end end
-- Ostatni ukłon: łzy wzruszenia, lecą róże, a potem piruet coraz szybszy, aż wywierca się przez lód. Zostaje dziura i korona; ręka jeszcze macha.
B.SMIERC = { i3prima = { dl = 5.6, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.x, w.y, w.rot, w.pod = w.sx, w.sy, 45, nil
	if t < 1.4 then w.z, w.stan, w.t = 0, "i3placz", t if N.raz("o") then bezSladow() G.dzwiek("g_p5brawo", 1.2, .9) end if N.raz("p" .. floor(t / .3)) then N.pyl(w.x, w.y, 3, 8, PLA, 4, 5) end
	elseif t < 3.4 then local e = (t - 1.4) / 2 w.stan, w.t = "i3wierc", t w.z = e < .45 and sin(e / .45 * pi) * .6 or -((e - .45) / .55) ^ 2 * 6.5 if N.raz("w" .. floor((t - 1.4) / .25)) then G.dzwiek("g_p3smig", .7, 1 + e) N.pyl(w.x, w.y, 1.8, 3, LOD, 5 + e * 4, .4) G.wstrzas(1 + e * 3) end
	else w.stan, w.t, w.z = "i3dziura", t - 3.4, 0 if N.raz("pl") then G.dzwiek("g_p2chlup", 1.2, .8) G.wstrzas(5) N.pyl(w.x, w.y, 2, 12, { WDJ, LOJ, LOK }, 9, .4) end if t > 4 and N.raz("br") then G.dzwiek("g_p2klask", 1, 1) end if t > 4.8 then w.gl = min(1, (t - 4.8) / .7) end end
end } }
-- dziura w lodzie, korona na brzegu i ręka, która macha
function M.dziura(f) local o = R.model(45, 2.2) for i = 0, 9 do local a = i * pi / 5 o:m(cos(a) * 7, sin(a) * 7, 0, 3.4, 3, 1 + i % 3 * .6, i % 2 == 0 and LOK or LOJ) end kr(o, 0, 0, 0, 12, .4, PAL.i3wodc) kr(o, .4, .4, .3, 8, .2, WDJ) local r = o:at(-.05, 0, .02, 0, 1, 0, ({ -24, 0, 24, 0 })[f + 1]) r:m(0, 0, 0, 1.6, 1.6, 6.4, LOJ) r:m(0, 0, 5.4, 2, 2, .9, CZJ) r:m(0, 0, 6.4, 2.6, 1.3, 2, LOK) for i = -1, 1 do r:m(i * .9, 0, 8.2, .7, 1, 1.4, LOK) end local k = o:at(.66, -.5, .08, 20, 1, 0, 14) kr(k, 0, 0, 0, 4.4, 1, ZL) for i = 0, 4 do local a = i * 1.26 k:m(cos(a) * 1.8, sin(a) * 1.8, 1, .9, .9, 1.4, i % 2 == 0 and ZL or ZLC) end return R.duszek(o, { prog = .5 }) end

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza * .7) % 8
	elseif st == "i3pir" then local et = q and q.et or "kreci" if et == "dojazd" then return "idzie", floor(czas * 9) % 8 end return et == "mknie" and "mknie" or et == "koniec" and "uklon" or "kreci", et == "mknie" and floor(czas * 10) % 2 or et == "koniec" and 0 or floor(czas * 18) % 4
	elseif st == "i3fig" then return "mknie", floor(czas * 9) % 2
	elseif st == "i3uklon" then return "uklon", t < .3 and 0 or 1
	elseif st == "i3axel" then return "axel", (t < .35 or not q) and 0 or w.z > 2.4 and 1 or w.z > .1 and 2 or 0
	elseif st == "i3roze" or st == "ryczy" then return "wola", floor(czas * 5) % 2
	elseif st == "i3spot" then return (not q or not q.sT or t - q.sT > q.T * .7) and "kreci" or "idzie", (not q or not q.sT or t - q.sT > q.T * .7) and floor(czas * 14) % 4 or floor(czas * 9) % 8
	elseif st == "i3duet" then local et = q and q.et or "mknie" if et == "rzut" then return "axel", w.z > 3 and 1 or w.z > .1 and 2 or 0 end return et == "ustaw" and (q.etT < .6 and "axel" or "wola") or "mknie", et == "ustaw" and (q.etT < .6 and 2 or 0) or floor(czas * 10) % 2
	elseif st == "i3upad" or st == "oglusz" then return "lezy", floor(czas * 6) % 4
	elseif st == "i3gniewb" then return "gniew", floor(t * 6) % 2
	elseif st == "i3zjezd" then return "kreci", floor(t * 12) % 4 elseif st == "i3wierc" then return "kreci", floor(t * 22) % 4 elseif st == "i3placz" then return "placz", floor(t * 5) % 2 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { kreci = true, uklon = true, wola = true, lezy = true, gniew = true, axel = true, placz = true }
function B.rysuj(w, duszek, czas, r)
	if w.stan == "i3dziura" then local f = floor(czas * 7) % 4 return duszek("i3dziura" .. f, M.dziura, f) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i3pr{an}{r}/{f}`, M.prima, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, mknie = 2 } do for f = 0, n - 1 do d(`i3pr{an}{r}/{f}`, M.prima, r * 22.5, an, f) end end
		if r % 2 == 0 then for an, n in { kreci = 4, uklon = 2, axel = 3, wola = 2, lezy = 4, gniew = 2 } do for f = 0, n - 1 do d(`i3pr{an}{r}/{f}`, M.prima, r * 22.5, an, f) end end end
	end
	for f = 0, 1 do d(`i3prplacz2/{f}`, M.prima, 45, "placz", f) end for f = 0, 3 do d("i3dziura" .. f, M.dziura, f) end
end
function B.podloga() end
-- światło reflektora; narysowane kawałek za swoim miejscem, żeby zawsze leżało pod nogami
function B.duszki(dodaj, duszek, czas)
	local w = szukaj() if not w or w.hp <= 0 then return end
	local q = type(w.wol) == "table" and w.wol or nil
	if q and w.stan == "i3spot" and q.sT and w.t < q.sT + q.T + .1 then local f = floor(czas * 6) % 4 dodaj(duszek("i3swi" .. f, M.swiatlo, f), { x = q.sx - 1.6, y = q.sy + 1.6 }, 0) end
end
return B
