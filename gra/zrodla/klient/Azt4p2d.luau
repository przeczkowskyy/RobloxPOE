--!native
--!optimize 2
-- Wygląd bossa z BLACK GLASS PASS (LAVA LLAMA) i rzeczy z jej walki. Ruch i ataki są w Azt4p2b.luau.
-- Lama z zastygłej lawy: runo z bazaltowych kłębków, między nimi świeci żar, na grzbiecie derka z frędzlami, pompony w uszach i mina, że nikt na świecie nie jest piękniejszy. Pod runem jest całkiem goła i różowa.
local PAL = require(script.Parent.Paleta)
local R, A = require(script.Parent.Rysik), require(script.Parent.Azt4m)
local M = { SK = 2.1, POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local LA, LJ, LB, LC, LR = PAL.a4law, PAL.a4lawj, PAL.a4lawb, PAL.a4lawc, PAL.a4lawr
local BA, BC, BJ, OB, OJ, LUJ = PAL.a4baz, PAL.a4bazc, PAL.a4bazj, PAL.a4obs, PAL.a4obsj, PAL.a4lusj
local PO, PC, PJ, SC, SCC = PAL.a4pop, PAL.a4popc, PAL.a4popj, PAL.a4sc, PAL.a4scc
local CY, RO, KU, JA = PAL.aztcyn, PAL.aztroz, PAL.aztkuk, PAL.aztjad
local kr, kula, plomien = A.kr, A.kula, A.plomien
local function pompon(o, x, y, z, r, k, j) o:m(x, y, z, r, r, r, k) o:m(x, y, z + .3, r * 1.25, r * .7, r * .6, k) o:m(x, y, z + .3, r * .7, r * 1.25, r * .6, k) o:m(x - r * .2, y - r * .2, z + r * .8, r * .5, r * .5, r * .4, j or PAP) end

-- ---------- pozy: n = biodra { przednia lewa, przednia prawa, tylna lewa, tylna prawa }, sz = szyja, gl = głowa ----------
local POZ = {
	stoi = function(f) return { z = ({ 0, .3, .5, .2 })[f + 1], sz = ({ 0, 1, 2, 1 })[f + 1], gl = -8, ust = "zuje", zu = ({ -1, 0, 1, 0 })[f + 1], og = f } end,
	idzie = function(f) local a = f / 8 * 2 * pi local s, c = sin(a), cos(a) return { z = abs(c) * 1.4, n = { s * 26, -s * 26, -s * 24, s * 24 }, sz = 4 + c * 5, gl = -8 - c * 4, og = f, ust = "mina" } end,
	-- 0 nadyma policzki, 1 pluje, 2 z satysfakcją
	pluj = function(f) return ({ { sz = -22, gl = -14, ust = "nadyma", oko = "zlosc" }, { sz = 34, gl = 6, chyl = 5, ust = "pluje", oko = "zlosc" }, { sz = -8, gl = -22, ust = "mina", oko = "duma" } })[f + 1] end,
	-- susy w bok: 0 przysiad, 1 w locie, 2 ląduje
	hop = function(f) return ({ { z = -2.6, n = { 24, 24, -24, -24 }, k = true, sz = 10, gl = -4, ust = "mina" }, { z = 1, n = { 60, 40, -50, -34 }, sz = -12, gl = -10, ust = "smiech", oko = "duma", og = 5 }, { z = -1.6, n = { 20, 20, -20, -20 }, sz = 14, gl = 2, ust = "zeby" } })[f + 1] end,
	otrzas = function(f) return { z = f % 2 * .6, tw = ({ -16, 14, -14, 16 })[f + 1], obr = ({ 12, -12, 10, -10 })[f + 1], sz = 8, gb = ({ 24, -24, 20, -20 })[f + 1], ust = "jezyk", oko = "zamk", og = f * 2, luzno = f + 1 } end,
	-- zastyga na posąg samej siebie: 0-1 szarzeje, 2 cały kamień, 3-4 pęka
	skala = function(f) return { n = { 74, 0, 0, 0 }, sz = -8, gl = -20, ust = "mina", oko = "duma", ska = min(f + 1, 3), rysy = f > 2 and f - 2 or 0, wien = f > 1 } end,
	-- goła i zawstydzona
	gola = function(f) return { z = -1 + f % 2 * .3, n = { -12, 14, 10, -10 }, sz = ({ -6, 0, 8, 2 })[f + 1], gb = ({ -12, 0, 12, 0 })[f + 1], gl = 6, ust = "o", oko = "wir", gola = true, og = f, gw = f } end,
	-- staje dęba i tupie: zaraz będzie lawa
	deba = function(f) return f < 2 and { z = 1, chyl = -34, n = { 74 + f * 22, 48 - f * 22, -30, -30 }, sz = 26, gl = 4, ust = "smiech", oko = "zlosc", og = f * 3 } or { z = -1, chyl = 9, n = { 6, 6, -8, -8 }, sz = 8, gl = -6, ust = "zeby", oko = "zlosc" } end,
	-- surfuje po lawie na płycie, w ciemnych okularach
	surf = function(f) return { z = 1 + f % 2 * .5, tw = 0, n = { 34, -20, 24, -30 }, sz = -4 + f % 2 * 5, gl = -14, ust = "mina", oko = "okulary", deska = f, og = 3 + f, plusz = f > 1 } end,
	-- tańczy w rytm własnej piosenki
	taniec = function(f) return { z = ({ 0, 1.6, 0, 1.6 })[f + 1], obr = ({ -10, 0, 10, 0 })[f + 1], n = ({ { 46, 0, 0, 0 }, { 10, 10, -10, -10 }, { 0, 46, 0, 0 }, { 10, 10, -10, -10 } })[f + 1], sz = f % 2 * 10, gb = ({ -16, 0, 16, 0 })[f + 1], gl = -16, ust = "smiech", oko = "zamk", og = f * 2 } end,
	ryk = function(f) return { chyl = -6, sz = 6 + f * 8, gl = -26, ust = "smiech", oko = "zlosc", plusz = true, og = f * 4 } end,
	-- koniec: 0-1 stygnie i sztywnieje, 2 goła, 3 z własną derką na głowie
	pada = function(f) return f < 2 and { n = { 0, 0, 0, 0 }, sz = 0, gl = -4 + f * 10, ust = "o", oko = "duze", ska = f + 1 } or { gola = true, z = -1, sz = 10, gl = f == 2 and 10 or 20, ust = "o", oko = f == 2 and "duze" or "zamk", derka = f == 3 and "glowa" or "brak", og = 0, n = { -8, 12, 8, -8 } } end,
}
local function glowa(h, p, f)
	local gola, ska = p.gola, p.ska or 0
	local k1, k2 = gola and LR or ska > 2 and PJ or SC, gola and LC or ska > 2 and PO or SCC
	h:m(0, .3, 0, 6, 6, 6.4, k1) h:m(0, -3.8, -.9, 4.8, 3.6, 2.6, k1) h:m(0, -.2, 5.8, 5.4, 4.4, .9, k1) h = h:at(0, 0, -.1)
	-- nozdrza i wargi, górna rozcięta na pół
	for q = -1, 1, 2 do h:m(q * 1.1, -5.9, 1.9, .8, .5, .7, INK) end
	local u, zu = p.ust, p.zu or 0
	if u == "pluje" then h:m(0, -5.8, -1, 3.8, 1.6, 2.8, INK) h:m(0, -6.4, -.6, 2.8, 2.6, 2, LA) h:m(0, -7.6, -.2, 1.8, 2.4, 1.2, LJ)
	elseif u == "nadyma" then for q = -1, 1, 2 do h:m(q * 2.7, -3.6, -.6, 2.6, 3.6, 3.4, ska > 0 and k1 or LR) h:m(q * 3.6, -3.8, .2, 1, 2, 1.8, LJ) end h:m(0, -5.8, .3, 1.6, .5, .8, INK)
	elseif u == "smiech" then h:m(0, -3.6, -1.8, 4.2, 4, 1.6, k2) h:m(0, -5.8, -.8, 3.6, .5, 1.6, INK) h:m(0, -6, .1, 3, .5, .8, PAP) h:m(0, -5.2, -.9, 2.2, 1.4, .7, LR)
	elseif u == "zeby" then h:m(0, -5.8, -.2, 3.8, .5, 1.5, PAP) for q = -1, 1 do h:m(q * 1, -6, -.2, .4, .4, 1.5, INK) end h:m(0, -6, .4, 3.8, .3, .3, INK)
	elseif u == "o" then h:m(0, -5.8, -.2, 1.6, .5, 1.7, INK)
	elseif u == "jezyk" then h:m(zu, -5.8, .2, 3.4, .5, .6, INK) h:at(.1, -.58, .04, 0, 1, 0, 40):m(0, 0, -2.8, 1.5, .7, 3, LR)
	elseif u == "zuje" then h:m(zu * .7, -3.8, -.9, 3.8, 3.2, 1.3, k2) h:m(zu * .7, -5.7, .3, 2.6, .4, .6, INK)
	else h:m(0, -5.8, .4, 2.8, .4, .6, INK) for q = -1, 1, 2 do h:m(q * 1.9, -5.5, .8, .7, .8, .8, INK) end end
	-- oczy: domyślnie półprzymknięte z wyższością, z rzęsami
	local e = p.oko or "duma"
	for q = -1, 1, 2 do
		local x = q * 1.75 local h = h:at(0, 0, .17)
		if e == "okulary" then h:m(q * 1.7, -2.9, 2.2, 2.9, .7, 2.1, INK) h:m(q * 1.4 - .4, -3.3, 3.2, .9, .3, .7, LUJ) h:m(q * 2.9, -.4, 3, .5, 5, .7, INK)
		elseif e == "wir" then local a = (p.gw or 0) * 90 + q * 40 h:m(x, -2.8, 2, 2.6, .4, 2.6, PAP) for i = 0, 1 do h:at(x * .1, -.31, .33, 0, 1, 0, a + i * 90):m(0, 0, -.35, 2, .4, .7, INK) end
		elseif e == "zamk" then h:at(x * .1, -.29, .28, 0, 1, 0, q * 12):m(0, 0, 0, 2.6, .5, .7, INK)
		elseif e == "duze" then h:m(x, -2.8, 1.8, 2.8, .4, 3.2, PAP) h:m(x, -3.1, 2.6, 1, .4, 1.2, INK)
		else
			h:m(x, -2.8, 1.9, 2.6, .4, 2.4, ska > 2 and PO or PAP) h:m(x + q * .1, -3.1, 2, 1.2, .4, 1.5, ska > 2 and PC or INK)
			-- ciężka powieka
			h:at(x * .1, -.3, .36, 0, 1, 0, e == "zlosc" and -q * 18 or q * 6):m(0, 0, -.1, 3, .8, e == "zlosc" and 1 or 1.2, k2) for i = 0, 2 do h:m(q * (2.2 + i * .7), -3.2, 3.3 - i * .45, .5, .8, .5, INK) end
		end
	end
	-- uszy jak banany, z pomponami
	for q = -1, 1, 2 do
		local s = gola and 62 or p.ust == "smiech" and 26 or 12
		local w = h:at(q * .21, .14, .6, 0, 1, 0, q * s) w:m(0, 0, -.2, 1.7, 1.4, 3, k1) w:m(q * .3, 0, 2.6, 1.3, 1.2, 1.8, k1) w:m(0, -.7, .4, .8, .4, 2.6, LR)
		if ska < 3 and not gola then pompon(w, q * 1.1, 0, -.6, 2, q < 0 and CY or RO) end
	end
	-- grzywka: płomień; goła ma jeden włosek
	h = h:at(0, 0, .16)
	if gola then h:m(.4, .2, 5, .5, .5, 2.6, LC) h:m(.9, .2, 7.2, 1, .5, .5, LC)
	elseif ska > 1 then for i = -1, 1 do h:m(i * 1.5, .3, 4.8, 1.8, 2.6, 2.2 - abs(i) * .6, i == 0 and PO or PC) end
	else for i, q in { { -1.5, .8, 2 }, { 1.4, 1, 1.9 }, { 0, .2, 2.6 } } do plomien(h, q[1], q[2], 4.6, q[3], (p.og or 0) + i) end end
	if p.wien then for i = -3, 3 do h:at(i * .1, -.2, .5, 0, 1, 0, i * 16):m(0, 0, 0, 1, .8, 1.6, ZLO) end end
end
local function runo(b, w, d, h, p, ziarno)
	-- wnętrze świeci, na wierzchu kłębki z bazaltu ze szparami
	local ska = p.ska or 0
	b:m(0, 0, 0, w - 1, d - 1, h - .6, ska > 2 and PC or p.plusz and LJ or LA)
	local K = ska > 2 and { PO, PJ, PO } or ska > 1 and { PC, BJ, PO } or ska > 0 and { BA, PC, BJ } or { BA, BC, BJ }
	local nx, ny, nz = max(1, floor(w / 3.1 + .5)), max(1, floor(d / 3.3 + .5)), max(1, floor(h / 3.1 + .5))
	local sx, sy, sz = w / nx, d / ny, h / nz
	local s = (p.luzno or 0) * 1.7
	for i = 0, nx - 1 do for j = 0, ny - 1 do for l = 0, nz - 1 do
		local bok, prz, gor = i == 0 or i == nx - 1, j == 0 or j == ny - 1, l == nz - 1
		if bok or prz or gor then
			local n = (i * 7 + j * 5 + l * 3 + ziarno) % 6 local g = n % 3 * .35
			if not (p.luzno and (i + j * 2 + l + p.luzno) % 5 == 0) then
				local x, y = (i + .5) * sx - w / 2, (j + .5) * sy - d / 2
				b:m(x + (bok and (i == 0 and -g or g) * .4 or 0) + (p.luzno and sin(s + n) * .5 or 0), y + (prz and (j == 0 and -g or g) or 0), l * sz + (gor and g or 0), sx - .5, sy - .5, sz - .4, K[n % 3 + 1])
			end
		end
	end end end
end
local function lama(o, p, f)
	local n, gola, ska = p.n or { 0, 0, 0, 0 }, p.gola, p.ska or 0
	if p.deska then -- płyta, na której surfuje
		o:m(0, 0, 0, 15, 19, 1.6, OB) o:m(0, 0, 1.4, 13, 17, .7, OJ) o:m(-3, -4, 2, 1.4, 6, .3, LUJ) for i = 0, 5 do local a = i * 1.05 + p.deska kr(o, cos(a) * 9, sin(a) * 11, .2, 2.4 + (i + p.deska) % 3 * .7, 1.3, i % 2 == 0 and LJ or LA) end
		o = o:at(0, 0, .2)
	end
	local b = o:at(0, 0, .74 + (p.z or 0) * .1, p.tw or 0, 1, p.chyl or 0, p.obr or 0)
	local kn = gola and LR or ska > 2 and PO or ska > 0 and BJ or BC
	for i, q in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do
		local l = b:at(q[1] * (gola and .22 or .3), q[2] * .44, .04, 0, 1, -n[i], (p.obr or 0) * -.8)
		l:m(0, 0, -3.4, gola and 1.7 or 2.8, gola and 1.9 or 3.2, 3.8, kn) local d = l:at(0, 0, -.32, 0, 1, n[i] > 40 and 60 or p.k and -n[i] * 1.4 or 0) d:m(0, 0, -3.6, gola and 1.5 or 2.2, gola and 1.7 or 2.4, 3.8, kn) if gola then d:m(0, 0, -2, 2, 2.1, .9, LC) end
		d:m(0, -.3, -4.1, gola and 2 or 3, gola and 2.6 or 3.6, 1.5, ska > 2 and PC or OB) if ska < 2 and not gola then d:m(0, -.3, -2.7, 3.1, 3.4, .8, LJ) end
	end
	if gola then b:m(0, 0, .2, 5.6, 12, 5.4, LR) b:m(0, 0, 0, 4.2, 10, .8, PAL.a4lawb) for q = -1, 1, 2 do b:m(q * 2.8, 2.4, 3, .5, 1.6, 1.6, RO) end b:m(1, 5, 5.4, 1.8, 1.8, .5, RO)
	else runo(b, 9.6, 14, 8, p, 1) end
	-- ogonek
	if gola then b:m(0, 6.4, 4, 1, 1.6, 1, LR) else local s = sin((p.og or 0) * 1.6) b:at(s * .06, .72, .5, s * 20):m(0, 1, 0, 3, 3, 3, ska > 2 and PO or BJ) if ska < 2 then b:at(s * .06, .72, .5, s * 20):m(0, 2.6, .4, 1.8, 1, 1.8, LJ) end end
	-- derka w pasy z frędzlami
	if ska < 3 and not gola then
		local z = 8.5 local P = { RO, CY, KU, RO, JA, KU, RO }
		for i, k in P do b:m(0, -4.2 + i * 1.35, z, 10.6, 1.3, .8, k) for q = -1, 1, 2 do b:m(q * 5.6, -4.2 + i * 1.35, 3.6 + i % 2 * .4, .8, 1.3, 5.6, k) b:m(q * 5.7, -4.2 + i * 1.35, 2.4 + i % 2 * .4, .5, .7, 1.4, PAP) end end
		for q = -1, 1, 2 do for i = -1, 1 do b:m(q * 6.1, 1.2 + i * 2.6, 6, .4, 1.4, 1.4, INK) b:m(q * 6.2, 1.2 + i * 2.6, 6.4, .4, .7, .7, LJ) end end
	end
	-- szyja i głowa
	local s = b:at(0, gola and -.5 or -.52, .34, 0, 1, (p.sz or 0) + 6, (p.gb or 0) * .3)
	if gola then s:m(0, 0, 0, 2.6, 2.8, 11, LR) s:m(0, -1.3, 3, 1.6, .4, 7, LB) else runo(s, 5.8, 5.8, 11.6, p, 4) end
	if ska < 3 and not gola then for i = -2, 2 do s:m(i * 1.3, -3.4 - (2 - abs(i)) * .3, 3.4 - (2 - abs(i)) * .5, 1.2, 1.2, 1.2, ({ KU, RO, CY, RO, KU })[i + 3]) end s:m(0, -4.4, 1, 2.2, 1.6, 2, ZLO) s:m(0, -5, .8, .8, .8, .8, INK) end
	local h = s:at(0, -.06, 1.12, (p.tw or 0) * .6, 1, (p.gl or 0) - (p.sz or 0) - (p.chyl or 0), p.gb or 0) glowa(h, p, f)
	if (p.rysy or 0) > 0 then
		for i = 0, 3 + p.rysy * 4 do local q = i % 2 * 2 - 1 b:at(q * .53, -.6 + (i * 37 % 12) * .1, .1 + (i * 23 % 7) * .1, 0, 1, i * 41 % 60 - 30):m(0, 0, 0, .6, .7, 2.8, p.rysy > 1 and LJ or LA) end
		for i = 0, p.rysy * 3 do s:at((i % 3 - 1) * .2, -.31, .1 + i * .15, 0, 1, 0, i * 53 % 80 - 40):m(0, 0, 0, .6, .6, 2.6, LJ) end
	end
	if p.derka == "glowa" then for i, k in { RO, CY, KU, JA } do h:m(0, -5 + i * 2.2, 5, 8, 2.1, .9, k) for q = -1, 1, 2 do h:m(q * 4, -5 + i * 2.2, .6, .8, 2.1, 5, k) h:m(q * 4.1, -5 + i * 2.2, -.4, .5, .8, 1.2, PAP) end end end
	-- krople lawy kapią z runa
	if ska < 1 and not gola then for i = 0, 2 do local a = i * 2.3 + f b:m(cos(a) * 4.6, sin(a) * 5, -1.2 - (f + i) % 3 * .7, .9, .9, 1.4, i == 1 and LJ or LA) end end
end
function M.lama(rot, an, f) local o = R.model(rot, M.SK) lama(o, POZ[an](f), f) return R.duszek(o, { prog = .7, hatch = true }) end

-- mała lama z pochodu: skacze przez arenę w rytm piosenki; kol 0-3 barwa derki. f 0 przysiad, 1-2 w locie, 3 ląduje
function M.mala(rot, f, kol)
	local o = R.model(rot, 1.7) local z = ({ 0, 1.4, 1.8, .3 })[f % 4 + 1] local K, K2 = ({ CY, RO, KU, JA })[kol + 1], ({ KU, CY, RO, PAP })[kol + 1]
	local b = o:at(0, 0, .26 + z * .1, 0, 1, ({ 8, -14, 6, 10 })[f % 4 + 1])
	for i, q in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do local l = b:at(q[1] * .16, q[2] * .24, .02, 0, 1, ({ 0, -46, 20, 0 })[f % 4 + 1] * q[2]) l:m(0, 0, -2.6, 1.5, 1.6, 3, BC) l:m(0, -.1, -3, 1.7, 2, 1, OB) end
	b:m(0, 0, 0, 5, 7.4, 4, LA) for i = 0, 11 do local q = i % 2 * 2 - 1 b:m(q * 1.7, -2.6 + floor(i / 2) % 3 * 2.6, floor(i / 6) * 2.1 + .1, 2.4, 2.2, 2, ({ BA, BJ, BC })[i % 3 + 1]) end
	b:m(0, .4, 4.2, 5.4, 3.6, .7, K) for q = -1, 1, 2 do b:m(q * 2.8, .4, 1.8, .6, 3.6, 2.8, K) b:m(q * 2.9, .4, 2.6, .5, 1.2, 1.2, K2) end
	local s = b:at(0, -.3, .24, 0, 1, 8) s:m(0, 0, 0, 2.6, 2.6, 5, BA) s:m(0, -.2, 1.6, 2.9, 2.8, .8, LA)
	local h = s:at(0, 0, .48, 0, 1, -8) h:m(0, 0, 0, 3.8, 3.6, 3.4, SC) h:m(0, -2.2, .1, 2.8, 1.6, 1.8, SC) h:m(0, -3.1, .5, 1.6, .4, .5, INK)
	for q = -1, 1, 2 do h:m(q * 1.1, -1.9, 1.6, 1.2, .4, f % 4 == 3 and .5 or 1.3, INK) h:m(q * .9, -2.1, 2.2, .4, .3, .4, PAP) h:at(q * .13, .05, .32, 0, 1, 0, q * 16):m(0, 0, 0, 1.1, .9, 2.4, SC) pompon(h, q * 1.7, .4, 5.4, 1.3, K) end plomien(h, 0, .3, 3.2, 1.6, f)
	return R.duszek(o, { prog = .5 })
end

-- ---------- pociski i rzeczy ----------
function M.POC.a4lplwo(f) local o = R.model(f * 45, 1.6) kula(o, 0, 0, 4, 6, LA, LJ) for i = 0, 3 do local a = i * 1.57 + f * .5 o:m(cos(a) * 3, sin(a) * 3, 3 + i % 2 * 2, 1.6, 1.6, 1.6, i % 2 == 0 and LB or LJ) end o:m(0, 0, 0, 2, 2, 2, LC) return R.duszek(o, { prog = .5, cien = false }) end
function M.POC.a4lzuzel(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .3, f * 40, 1, f * 45) b:m(0, 0, 0, 4, 4.4, 3.6, BA) b:m(.8, 1, 3.4, 2, 2, 1, BJ) b:m(0, -2.3, .8, 2, .5, 1.6, LA) b:m(-2.1, .4, 1, .5, 1.8, 1.2, LJ) b:m(0, 0, -.4, 2, 2, .6, LA) return R.duszek(o, { prog = .5, cien = false }) end
function M.POC.a4lskor(f) local o = R.model(f * 45, 1.4) local b = o:at(0, 0, .3, 0, 1, f * 45) b:m(0, 0, 0, 3.4, 5, 1.4, PO) b:m(.4, -.6, 1.2, 2, 2.4, .6, PJ) b:m(0, 0, -.4, 2.6, 4, .6, LA) return R.duszek(o, { prog = .5, cien = false }) end
-- kłębek lawowej wełny
function M.POC.a4lklebek(f)
	local o = R.model(f * 45, 1.8) kula(o, 0, 0, 5.4, 10, BA, BJ) local b = o:at(0, 0, .54, 0, 1, f * 45)
	for i = 0, 3 do local c = b:at(0, 0, 0, i * 45, 1, i * 28) for j = 0, 11 do local a = j * pi / 6 c:m(cos(a) * 5, sin(a) * 5, -.5, 2.6, 2.6, 1, (i + j) % 3 == 0 and LJ or LA) end end
	return R.duszek(o, { prog = .5 })
end
-- kamienie na czas zalania: duży, średni, mały; f 0-1 wynurza się, 2 leży, 3 zaraz zatonie, 4-5 tonie
local function kamien(sr) return function(f)
	local o = R.model(45, 1.5) local r = sr * 2 / .15 local h = ({ 1.4, 2.4, 3, 2.6, 1.8, .8 })[f + 1]
	kr(o, 0, 0, 0, r + 1.4, h * .5, f > 2 and LJ or LA) kr(o, 0, 0, 0, r, h, BC) kr(o, 0, 0, h - .2, r - 1, .7, f > 3 and LC or BJ) kr(o, 0, 0, h + .3, r * .62, .5, f > 3 and BC or PO)
	-- kocia łapka wyryta na środku: tu można stać
	local k = f > 2 and LA or PAP kr(o, 0, 1.4, h + .6, 4.4, .4, k) for i = -1, 1 do o:m(i * 2.5, -2 - (1 - abs(i)) * .9, h + .6, 1.7, 1.9, .4, k) end
	return R.duszek(o, { prog = .3, cien = false })
end end
M.POC.a4lkama, M.POC.a4lkamb, M.POC.a4lkamc = kamien(2.6), kamien(2.2), kamien(1.8)
for k = 0, 3 do for q = 0, 1 do local rot = q == 0 and 0 or 90 M.POC["a4lm" .. k .. q] = function(f) return M.mala(rot + (f > 3 and 180 or 0), f % 4, k) end end end
return M
