--!native
--!optimize 2
-- Madame Morel, wiedźma z grzybowego jaru: wygląd, zachowanie, sobowtóry, wybuchowe grzyby i scenka wejścia. Dokłada ją Las4.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local W4 = { POC = {}, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, TRZ, BL, BF, MAG, KAP = PAL.tusz, PAL.papier, PAL.l4trz, PAL.l4blask, PAL.l4blaskf, PAL.l4mag, PAL.l4kap
local g = Random.new()
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end

-- ---------- wygląd ----------
-- kapelusz ze smardza: szerokie rondo, plaster miodu i opadający czubek; zy = czy w komórkach pali się światło
local function smardz(h, zy)
	kr(h, 0, 0, -.7, 13, .8, zy and BF or PAL.fioletc) kr(h, 0, 0, 0, 15.4, 1.4, PAL.wrogj) kr(h, 0, 0, 1.2, 12.6, .8, PAL.bury) kr(h, 0, 0, 1.4, 10.4, 1.7, MAG)
	local c = h
	for i, q in { 11, 10.6, 8.8, 6, 3.6 } do
		-- piętra: jasna siatka żeberek, a między nimi ciemne albo świecące dołki; od trzeciego piętra czubek opada do tyłu
		if i == 1 then c = h:at(0, 0, .3) else c = c:at(0, i > 3 and .05 or 0, i > 3 and .27 or .3, 0, 1, i > 2 and 13 or 0) end
		kr(c, 0, 0, 0, q, 3.2, PAL.wrogc) kr(c, 0, 0, 2.4, q * 1.03, .9, i % 2 == 0 and PAL.duch or PAL.bury)
		local n = q > 7 and 8 or 6
		for k = 0, n - 1 do
			local a = (k + i * .5) * 2 * pi / n
			c:at(cos(a) * q * .046, sin(a) * q * .046, 0, math.deg(a)):m(0, 0, 0, q * .14, q * .16, 2.8, i % 2 == 0 and PAL.duch or PAL.bury)
			local e = a + pi / n
			if (k * 3 + i) % 4 == 0 then c:at(cos(e) * q * .045, sin(e) * q * .045, .06, math.deg(e)):m(0, 0, 0, q * .1, q * .15, 1.6, zy and BF or PAL.fioletc) end
		end
	end
	c:m(0, 0, 3.2, 2.2, 2.2, 1.8, PAL.bury) c:m(0, 0, 4.8, 1.5, 1.5, 1.4, zy and BL or PAL.fioletc)
	-- przyklejone grzybki na rondzie
	for i, q in { { 5.6, -3.4 }, { -6, -1 }, { 4.2, 4.6 } } do h:m(q[1], q[2], 1.4, .9, .9, 2.2, TRZ) kr(h, q[1], q[2], 3.4, 3, 1, i == 2 and PAL.oslonac or MAG) h:m(q[1], q[2], 4.4, 1.2, 1.2, .5, i == 2 and BL or PAL.chaosj) end
end
W4.smardz = smardz
-- chochla: kij i miska z zupą
local function chochla(w, d)
	w:m(0, -2, -.8, 1.5, 19, 1.5, PAL.pien) for i = 0, 2 do w:m(0, -6 + i * 4, -1, 1.8, 1, 1.9, PAL.zlotoc) end w:m(0, 7.6, -1, 2.2, 1.6, 2.2, MAG)
	local a, j = d and PAL.fioletc or PAL.latarnia, d and PAL.fiolet or PAL.stalj
	kr(w, 0, -13.6, -3, 4.6, 1.2, a) kr(w, 0, -13.6, -2, 6.6, 2, a) kr(w, 0, -13.6, -.2, 7.8, 1.2, j) kr(w, 0, -13.6, .9, 6, .3, d and BF or PAL.szlamj) w:m(1, -14.2, 1.2, 1.5, 1.5, .9, d and PAP or PAL.zielj) w:m(-1.4, -12.8, 1.2, 1, 1, .5, d and PAP or PAL.zielj)
end
-- an: stoi 4, idzie 8, chlapie 8 (0-3 zamach z prawej i chluśnięcie, 4-7 to samo z lewej; w drugiej łapie garnek), pieprzy 4 (kręci wielkim młynkiem), smakuje 4 (chochla przy ustach), sieje 4 (sypie zarodniki), wbija 4 (kij chochli w ziemi), wstyd 2 (bez kapelusza zasłania głowę), mlot 8 (0-4 chochla nad głową, 5-7 uderzenie), rzut 6 (ściąga i ciska kapelusz), unosi 4 (czaruje), oglusz 2, puch 4 (dmie się)
-- o.bez = bez kapelusza, o.sob = sobowtór (blady, z zamkniętymi oczami), o.puch = jak bardzo nadęty jest kapelusz (0-4)
-- garnek z zupą, z którego chlapie; młynek do pieprzu większy od kotka: f = obrót korbki
local function garnek(w, f) kr(w, 0, 0, -3.4, 6, 1.4, PAL.latarnia) kr(w, 0, 0, -2, 8, 4.2, PAL.latarnia) kr(w, 0, 0, 2.2, 8.8, 1, PAL.stalj) kr(w, 0, 0, 3, 7, .4, PAL.szlamj) w:m(1.4 - f % 2 * 2, -1, 3.2, 1.8, 1.8, .9, PAL.zielj) w:m(-1.6, 1.4 - f % 2, 3.2, 1.3, 1.3, .7, PAP) for q = -1, 1, 2 do w:m(q * 5, 0, 1, 1.6, 2.6, 1.2, PAL.stalj) end end
local function mlynek(w, f)
	kr(w, 0, 0, -6, 7, 1.6, PAL.stalj) kr(w, 0, 0, -4.4, 8, 3, PAL.bury) kr(w, 0, 0, -1.4, 6.6, 1, PAL.zlotoc) kr(w, 0, 0, -.4, 5, 3.4, PAL.wrogj) kr(w, 0, 0, 3, 6.6, 1, PAL.zlotoc) kr(w, 0, 0, 4, 7.6, 3, PAL.bury) kr(w, 0, 0, 7, 5, 1.2, PAL.stalj)
	local h = w:at(0, 0, .84, f * 90) h:m(0, -2.6, 0, 1.4, 7, 1, PAL.stalj) h:m(0, -5.6, 1, 2, 2, 2.4, MAG) kr(h, 0, 0, 1, 2.4, 1.6, PAL.zloto)
	for i = 0, 4 do local a = i * 2.4 + f * 1.1 w:m(cos(a) * 2.6, sin(a) * 2.6, -8 - (i * 3 + f * 2) % 8, .9, .9, .9, i % 2 == 0 and INK or PAL.szary) end -- sypie się pieprz
end
function W4.wiedzma(rot, an, f, k, o)
	local m = R.model(rot, k)
	local s, bob, prze, l, p, gl, sk, lb, pb = 0, 0, 0, -24, -18, 0, 0, 0, 0
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .8 prze, l, p = 7, -20 + s * 16, -26 - s * 12
	elseif an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] l, p = -24 + bob * 6, -18 + bob * 4
	elseif an == "chlapie" then local q = f < 4 and 1 or -1 local e = f % 4 + 1 l, lb, p, pb, sk, prze, bob = -46, 14, ({ -76, -132, -56, -20 })[e], q * ({ 34, 46, 0, -26 })[e], q * ({ 16, 32, -6, -28 })[e], ({ 0, -8, 18, 12 })[e], ({ .2, .8, -.4, -.2 })[e] gl = -prze * .4
	elseif an == "pieprzy" then l, p, lb, pb, sk, prze, gl, bob = -92 + f % 2 * 8, -84 - f % 2 * 8, -26, -26, ({ -5, 0, 5, 0 })[f + 1], 6, ({ -10, -4, -10, -4 })[f + 1], f % 2 * .6
	elseif an == "smakuje" then p, pb, l, lb, gl, prze = -98, 26, -10, 34, ({ -4, -12, -18, 12 })[f + 1], ({ 0, -4, -6, 8 })[f + 1]
	elseif an == "sieje" then l, lb, p, pb, sk, prze = ({ -110, -80, -56, -84 })[f + 1], ({ 40, 10, -24, 14 })[f + 1], -20, 24, ({ -26, -6, 22, 4 })[f + 1], 6
	elseif an == "wbija" then p = f == 0 and -120 or 34 l, prze, bob, gl = f == 0 and -120 or 20, f == 0 and -8 or 27 + f % 2 * 2, f == 0 and .8 or -1.4, f == 0 and -8 or -16
	elseif an == "wstyd" then l, p, prze, gl, bob, lb, pb = -158 + f * 6, 10, 14, 16, -.9 + f * .5, -24, 14
	elseif an == "puch" then l, p, lb, pb, gl, bob = -20 + f % 2 * 24, 16 - f % 2 * 16, 84, 84, ({ -6, 0, 6, 0 })[f + 1], 0
	elseif an == "mlot" then p = ({ -60, -120, -160, -176, -182, -58, -12, -8 })[f + 1] l = p prze = ({ 0, -5, -10, -13, -15, 18, 27, 20 })[f + 1] bob = ({ .4, .8, 1.4, 1.8, 2, -.8, -1.4, -.8 })[f + 1] gl = -prze * .4
	elseif an == "rzut" then l = ({ -120, -168, -176, -90, -60, -40 })[f + 1] sk = ({ 0, -20, -40, 40, 30, 10 })[f + 1] prze = ({ 0, -6, -10, 14, 10, 4 })[f + 1]
	elseif an == "unosi" then l, p, bob, gl, prze = -156 + f % 2 * 10, -150 - f % 2 * 10, ({ .6, 1.2, 1.8, 1.2 })[f + 1], -14, -5 lb, pb = 18, 18
	elseif an == "oglusz" then prze, gl, l, p, bob = 24 + f * 3, 20 - f * 8, 10, -40, -1.4 end
	local SZ, SZ2, SK = o.sob and PAL.l4zie or KAP, o.sob and PAL.fiolet or PAL.chaosc, o.sob and PAL.l4trz or o.puch and o.puch > 0 and PAL.szlamj or PAL.zielj
	m = m:at(0, 0, 0, sk)
	-- suknia z grzybni: faluje przy ziemi, wystają z niej korzonki
	for i = 0, 7 do local a = i * pi / 4 + .2 local e = sin(a * 2 + f * .8) * .5 m:m(cos(a) * 5.4, sin(a) * 5.2 - s * cos(a) * .6, 0, 2.6, 2.6, 1.6 + e, i % 2 == 0 and PAL.fioletc or TRZ) end
	local d = m:at(0, 0, (.8 + max(0, bob) * .4) * .1, 0, 1, prze * .25)
	kr(d, 0, 0, 0, 13, 2.2, SZ) kr(d, 0, .1, 2, 11.2, 2.4, SZ) kr(d, 0, .2, 4.2, 9, 2.6, SZ) for i = 0, 5 do local a = i * pi / 3 + .5 d:m(cos(a) * 5, sin(a) * 5, .9, 1.6, 1.6, 1.6, i % 2 == 0 and BF or PAL.oknod) end
	d:m(0, -5.2, .4, 5, .8, 5.4, PAL.skoraj) d:m(0, -5.7, 1.4, 2.2, .4, 2, MAG) -- fartuch z plamą
	local b = d:at(0, .02, .64, 0, 1, prze * .75)
	b:m(0, 0, 0, 7, 5.6, 5.6, SZ) b:m(0, 0, -.4, 7.8, 6.2, 1.4, PAL.skora) b:m(0, -3.2, -.5, 2, .6, 1.8, PAL.zloto) b:m(0, -2.9, 1, 4, .5, 4.4, PAL.skoraj)
	b:m(3.6, -2, -2.4, 2.6, 2.2, 3, PAL.szlam) b:m(3.6, -2, .6, 1.2, 1.2, .8, PAL.karton) b:m(-3.8, -2, -2, 2, 2, 2.6, PAL.chaosc) b:m(-3.8, -2, .6, 1, 1, .8, PAL.karton) -- słoiki u pasa
	kr(b, 0, 0, 4.8, 10, 1.8, SZ2) for i = -2, 2 do b:m(i * 1.6, -4.4 + abs(i) * .5, 4.6, 1.2, .8, 1.4, i % 2 == 0 and MAG or PAP) end -- kołnierz i korale
	local h = b:at(0, -.14, .66, 0, 1, gl)
	h:m(0, 0, 0, 6.6, 6, 6.2, SK) h:m(0, -.4, -.8, 4.8, 5, 1.2, SK) h:m(0, -4.4, 2, 1.8, 3.4, 1.7, SK) h:m(0, -6.2, 1.3, 1.5, 1.6, 1.4, SK) h:m(.7, -6.4, 2.4, .8, .8, .8, MAG) -- nos z brodawką
	h:m(0, -3.2, .5, 3.6, .5, .9, INK) h:m(-1, -3.5, .9, .8, .3, .7, PAP)
	for q = -1, 1, 2 do
		if o.sob then h:m(q * 1.9, -3.2, 3.6, 1.8, .4, .5, INK) else h:m(q * 1.9, -3.1, 3, 2, .5, 1.9, INK) h:m(q * 1.7, -3.4, 3.2, 1.2, .4, 1.3, an == "oglusz" and PAP or BL) h:at(q * .19, -.33, .52, 0, 1, 0, q * -16):m(0, 0, 0, 2.6, .6, .7, PAP) end
		h:m(q * 3.6, .4, -3, 1.6, 3.6, 8.4, PAP) h:m(q * 3.8, -1.6, -1.6, 1.4, 1.6, 6.4, PAL.pustka) h:m(q * 3.6, .8, -5, 1.2, 2.2, 2.4, PAL.pustka) -- siwe kosmyki
	end
	h:m(0, 3, -3.6, 6, 1.4, 9, PAP)
	if o.puch then kr(b, 0, 0, -1.4 - o.puch * .3, 7.4 + o.puch * 1.7, 5.4 + o.puch * .5, SZ) kr(b, 0, 0, .2, 7.8 + o.puch * 1.8, 1, SZ2) for q = -1, 1, 2 do h:m(q * (2.6 + o.puch * .35), -2.6, .2, 2 + o.puch * .5, 2 + o.puch * .3, 2.4 + o.puch * .3, PAL.szlamj) d:m(q * 2.4, -.6, -2.2, 2.4, 3.6, 2.6, PAL.skora) end end -- nadęte policzki i buty, gdy odrywa się od ziemi
	if an == "chlapie" then garnek(b:at(-.5, -.78, .02), f) elseif an == "pieprzy" then mlynek(b:at(0, -1.12, .56, 0, 1, 12), f) chochla(b:at(.1, .5, .3, 0, .9, 90, 24)) end
	if an == "smakuje" and f < 3 then chochla(h:at(1.2, -.14, .02 + f * .03, -65)) end
	if o.bez then h:m(0, 0, 6, 6.2, 5.6, 1.4, PAP) kr(h, 0, 1, 7, 4.4, 2.6, PAL.pustka) h:at(0, .1, .92, 30):m(0, 0, 0, 8, .8, .8, PAL.pien) -- bez kapelusza: kok przebity patykiem
	else smardz(h:at(0, .08, .62, 0, .94 * (1 + (o.puch or 0) * .1), -13 + gl * -.3), not o.sob) end
	for q = -1, 1, 2 do
		local r = b:at(q * .42, 0, .5, 0, 1, q > 0 and p or l, q * (q > 0 and pb or lb))
		r:m(q * .3, 0, -1.6, 3.4, 3.6, 3, SZ2) r:m(0, 0, -4.6, 2.8, 3, 3.6, SZ) r:m(0, 0, -6.4, 4.6, 4.8, 2.6, SZ) r:m(0, 0, -6.9, 4.8, 5, .7, o.sob and PAL.fiolet or BF)
		r:m(0, -.2, -8.6, 2.2, 2.4, 2, SK) for i = -1, 1 do r:m(i * .8, -1, -9.6, .6, .8, 1.4, SK) end
		if q > 0 and an ~= "pieprzy" and (an ~= "smakuje" or f == 3) then chochla(r:at(0, -.02, -.8), o.sob) end
	end
	return R.duszek(m, { prog = .42 * k, hatch = k > 1.6 })
end
-- kapelusz, który skacze sam: 0-1 siedzi i dyszy, 2 w powietrzu, 3 przysiada do skoku; spod ronda patrzą ślepia
function W4.czapa(rot, f)
	local o = R.model(rot, 2.7)
	for q = -1, 1, 2 do o:m(q * 2.6, f == 2 and 1.4 or -1.4, f == 2 and 2 or 0, 2.6, 4, f == 2 and 3 or 2.2, TRZ) o:m(q * 2, 0, 1.6, 1.8, 1.8, 4, TRZ) end
	local h = o:at(0, 0, f == 2 and .72 or f == 3 and .2 or .42 + f * .05, 0, 1, f == 2 and 12 or f == 3 and -6 or 0)
	smardz(h, true)
	for q = -1, 1, 2 do h:m(q * 2.5, -5.7, 1.4, 3.2, 1, f == 3 and 1.4 or 3.2, PAP) h:m(q * 2.2, -6.2, 1.6, 1.6, .6, f == 3 and 1 or 2, INK) h:at(q * .25, -.6, f == 3 and .3 or .46, 0, 1, 0, q * -20):m(0, 0, 0, 4, .8, 1, PAL.wrogc) end
	return R.duszek(o, { prog = 1, hatch = true })
end
-- co zostaje z wiedźmy: chochla. 0 spada, 1-2 wbita drży, 3-5 rośnie przy niej grzybek, łudząco podobny do Madame
function W4.zostala(f)
	local o = R.model(35, 2.7)
	chochla(o:at(0, 0, 1.38, 0, 1, f == 0 and 74 or 90 + (f == 1 and 7 or f == 2 and -7 or 0)))
	if f > 0 then for i = 0, 6 do local a = i * .9 o:m(cos(a) * 3.4, sin(a) * 3.4, 0, 2.8, 2.8, 1 + i % 3 * .6, i % 2 == 0 and PAL.wrog or PAL.wrogj) end end
	if f > 2 then
		local b = o:at(.85, -.8, 0, 0, ({ .3, .5, .66 })[f - 2])
		kr(b, 0, 0, 0, 7, 7.4, TRZ) for q = -1, 1, 2 do b:m(q * 1.8, -3.6, 3.4, 1.8, .7, 2.2, INK) b:m(q * 1.7, -4, 3.8, 1, .5, 1.4, BL) end b:m(0, -4.6, 2.2, 1.7, 2.6, 1.6, PAL.zielj)
		smardz(b:at(0, 0, .72, 0, .9, -10), true)
	end
	return R.duszek(o, { prog = 1, hatch = true })
end
-- lecący kapelusz
function W4.kapelusz(f) local o = R.model(f * 45, 2.2) smardz(o:at(0, 0, .25, 0, 1, 8), true) return R.duszek(o, { prog = .8 }) end
-- wybuchowy grzyb: 0-3 rośnie, 4-7 stoi i mruga, 8-9 zaraz wybuchnie
function W4.czarci(f)
	local q = f < 4 and (f + 1) / 5 or 1
	local o = R.model(f * 3, 1.7 * q + .1)
	local zly = f > 7
	local zk = zly and (f == 8 and PAL.chaos or PAL.chaosj) or PAL.chaosc
	local d = f > 3 and ({ 0, .5, 0, -.5 })[f % 4 + 1] or 0
	for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 4.4, sin(a) * 4.4, 0, 3, 3, 1.6, PAL.wrog) end
	kr(o, 0, 0, 0, 6.4, 7, zly and PAL.chaosj or TRZ) for r = -1, 1, 2 do o:m(r * 1.4, -3, 3, 1.4, .8, 2, INK) o:m(r * 1.4, -3.3, 3.4, .8, .4, 1, zly and PAL.blyskj or BF) end o:m(0, -3.1, 1.2, 3, .6, 1, INK)
	kr(o, d, 0, 6.6, 9, .8, zly and PAL.blyskj or BF) kr(o, d, 0, 7.2, zly and 14 or 12.6, 2.4, zk) kr(o, d, 0, 9.4, zly and 11 or 10, 2, zk) kr(o, d, 0, 11.2, 6, 1.6, zly and PAP or MAG)
	for i = 0, 5 do local a = i * pi / 3 o:m(d + cos(a) * 4.6, sin(a) * 4.6, 9, 1.8, 1.8, 1.2, zly and PAP or PAL.chaosj) end o:m(d, 0, 12.8, 1.6, 1.6, .8, PAP)
	return R.duszek(o, { prog = .7, hatch = true })
end
-- sam czubek kapelusza nad ziemią: udaje zwykły grzybek; f 0-3 drży
function W4.czubek(f)
	local o = R.model(0, 2.2) local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	for i = 0, 7 do local a = i * pi / 4 + f * .2 o:m(cos(a) * 6.4, sin(a) * 6.4, 0, 3.4, 3.4, 1.2 + (i + f) % 3 * .6, i % 2 == 0 and PAL.wrog or PAL.wrogj) end
	local c = o:at(d * .1, 0, .05, 0, 1, 0, d * 6)
	kr(c, 0, 0, 0, 9, 2.6, PAL.wrogc) kr(c, 0, 0, 2.4, 9.2, .8, PAL.bury) kr(c, 0, 0, 3.2, 7, 2.4, PAL.wrogc) kr(c, 0, 0, 5.6, 7.1, .7, PAL.duch) kr(c, 0, 0, 6.3, 4.4, 2, PAL.wrogc) c:m(0, 0, 8.3, 2, 2, 1.6, f % 2 == 0 and BL or BF)
	for i = 0, 6 do local a = i * 2 * pi / 7 c:at(cos(a) * .42, sin(a) * .42, .04, math.deg(a)):m(0, 0, 0, 1, 1.5, 1.7, i % 2 == 0 and BF or PAL.fioletc) end
	return R.duszek(o, { prog = .8, hatch = true })
end
W4.POC.l4kapelusz = W4.kapelusz
-- chmura pieprzu: kłęby kurzu kręcą się w kółko, a w środku lecą ziarenka
function W4.POC.l4chmura(f)
	local o = R.model(f * 45, 1.7)
	kr(o, 0, 0, 3, 11, 5, PAL.pyl) kr(o, 0, 0, 7.6, 8.4, 3, PAL.pylj) kr(o, 0, 0, 10.4, 5, 1.6, PAL.krem)
	for i = 0, 5 do local a = i * pi / 3 local e = sin(f * pi / 4 + i * 2.5) local q, z = 5 + e * .5, 1.6 + i % 2 * 3.4 + e * .7 local c = o:at(cos(a) * q * .1, sin(a) * q * .1, 0) kr(c, 0, 0, z, 5.6, 1, PAL.pylc) kr(c, 0, 0, z + 1, 6.8, 2.6, i % 2 == 0 and PAL.pyl or PAL.pylj) kr(c, 0, 0, z + 3.6, 5, 1.2, i % 2 == 0 and PAL.pylj or PAL.krem) end
	for i = 0, 11 do local a = i * 2.3 + f * .5 local q = 5.4 + i % 4 * 1.2 o:m(cos(a) * q, sin(a) * q, 1 + (i * 3 + f) % 13, 1.3, 1.3, 1.3, INK) end
	return R.duszek(o, { prog = .7 })
end
-- kleks zupy z chochli
function W4.POC.l4zupa(f) local o = R.model(f * 45, 1.2) local b = o:at(0, 0, .5, 0, 1, f * 45, f * 20) kr(b, 0, 0, -2, 5.4, 4, PAL.szlam) kr(b, 0, 0, -2.8, 3.4, 5.6, PAL.szlamj) b:m(2.6, 1, 0, 1.8, 1.8, 1.8, PAL.zielj) b:m(-2.4, -1.6, 1, 1.6, 1.6, 1.6, PAL.zielj) b:m(0, 0, 2.8, 1.6, 1.6, .6, PAP) return R.duszek(o, { prog = .55 }) end
-- grzybki, które wyskakują z ziemi
function W4.POC.l4rzad(f) local o = R.model(f * 45, 1.5) local q = f % 2 * .6 o:m(0, 0, 0, 2.4, 2.4, 5 + q, TRZ) kr(o, 0, 0, 4.4 + q, 6, .6, BF) kr(o, 0, 0, 5 + q, 8, 2, MAG) kr(o, 0, 0, 7 + q, 5.4, 1.6, PAL.chaosj) o:m(4.4, 1, 0, 1.4, 1.4, 2.4, TRZ) kr(o, 4.4, 1, 2.4, 4, 1.4, KAP) o:m(-3.6, -3, 0, 1.2, 1.2, 1.8, TRZ) kr(o, -3.6, -3, 1.8, 3.4, 1.2, KAP) return R.duszek(o, { prog = .55 }) end

-- ---------- lista ----------
W4.T = {
	l4morel = { n = "MADAME MOREL", hp = 135000, bije = 3.5, exp = 150, zl = { 280, 370 }, r = 1.6, wys = 7, pas = 10, prog = 32, hoj = 6, od = 30, odr = .01, panc = 30, zyw = 25, boss = true, dud = true, kol = { KAP, MAG, PAL.wrogc, BF, TRZ } },
	l4czapa = { n = "HER HAT", hp = 1100, exp = 6, zl = { 1, 4 }, r = 1.25, wys = 2.6, pas = 4, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, dud = true, kol = { PAL.wrogc, PAL.wrogj, MAG, BF } },
	l4sobowtor = { n = "NOT MOREL", hp = 26, exp = 4, zl = { 1, 3 }, r = 1.4, wys = 6, pas = 10, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, dud = true, kol = { PAL.l4zie, TRZ, PAL.fiolet, PAL.szlamj } },
	l4czarci = { n = "BOOM-SHROOM", hp = 34, exp = 6, zl = { 1, 4 }, r = 1, wys = 2.4, pas = 3.2, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, dud = true, kol = { PAL.chaosc, PAL.chaosj, TRZ } },
}
W4.STANY = { "l4chlap", "l4smakuje", "l4rzut", "l4czeka", "l4nici", "l4slady", "l4krag", "l4pieprz", "l4znika", "l4udaje", "l4udaje2", "l4mruga", "l4zaraz", "l4siada", "l4puchnie", "l4zostala" }
-- Chlapanie zupą: dl = ile trwa zapowiedź łuku, co = odstęp między chluśnięciami, n = ile ich jest. Rysunek i cios czytają te same liczby.
local CHL = { { dl = .8, co = .44, n = 3 }, { dl = .75, co = .4, n = 3 }, { dl = .72, co = .36, n = 6 } }
local LUKI = { { 7.4, 10.6, 50 }, { 4.2, 7.5, 54 }, { 0, 4.3, 62 } } -- od, do, połowa kąta: daleko, bliżej, tuż przed nią
local function chlust(q, i) return q.dl + (i - 1) * q.co + (i > 3 and .4 or 0) end -- kiedy spada i-ty łuk; między tam a z powrotem jest chwila
local UD = 2.7 -- jak długo sobowtóry stoją z chochlą w górze
-- Talia ataków: tasowana, każda karta raz, więc walka jest różna, ale nic się nie powtarza bez końca. Zwykły atak („l4chlap”) jest w niej kilka razy.
local TALIA = {
	{ "l4chlap", "l4chlap", "l4chlap", "l4rzut", "l4nici", "l4slady" },
	{ "l4chlap", "l4chlap", "l4chlap", "l4chlap", "l4rzut", "l4nici", "l4slady", "l4krag", "l4pieprz" },
	{ "l4chlap", "l4chlap", "l4chlap", "l4chlap", "l4rzut", "l4nici", "l4slady", "l4krag", "l4pieprz", "l4znika" },
}
local ZUPA, PIEP, PYL, ZIEM = { PAL.szlamj, PAL.szlam, PAL.zielj }, { PAL.pyl, PAL.pylj, INK }, { BF, PAL.chaosj, PAP }, { PAL.wrog, PAL.wrogj, PAL.buryp }

function W4.start(N, RU)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc
	local cFI, cJA, cBL, cPI = O.c(PAL.chaos), O.c(PAL.szlamj), O.c(BL), O.c(PAP)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function kasuj(w, typ) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and v.typ == typ then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, 1, 14, v.bt.kol, 6) end end end
	-- wolny kawałek areny przed punktem (x, y) w kierunku (u, v), najwyżej ile klocków
	local function doSciany(x, y, u, v, ile) local n = 0 while n < ile and not G.wysokie(x + u * (n + 1), y + v * (n + 1)) do n += 1 end return n end
	local A = {} -- A[stan](w, dt, dx, dy, d, fa)
	-- gorąca zupa: chlapie z garnka łukami, najpierw daleko, potem bliżej, na końcu tuż przed sobą. W drugiej fazie bywa odwrotnie, od środka na zewnątrz, w trzeciej tam i z powrotem.
	-- Wejść w łuk, który już spadł, albo obejść ją bokiem
	function A.l4chlap(w, dt, dx, dy, d, fa)
		local q = CHL[fa]
		if w.kro == 0 then w.chl, w.odsr = {}, fa > 1 and los(0, 1) < .5 end
		if w.t < q.dl + .1 or w.kro < q.n then obrot(w, G.cel(w, dx, dy), (40 + fa * 15) * dt) end
		if w.kro < q.n and w.t >= chlust(q, w.kro + 1) - q.dl then
			w.kro += 1 local i, a = w.kro, w.rot
			local j = i > 3 and 7 - i or i if w.odsr then j = 4 - j end
			local L = LUKI[j] local n, r = 6 - j, (L[1] + L[2]) / 2 + (j == 3 and .6 or 0)
			table.insert(w.chl, { chlust(q, i) - .36, a, L, n, r })
			Be.stozek(w.x, w.y, a, L[3], L[2], q.dl, sila(w, 23, 29), w, function()
				for k = 1, n do local x, y = G.kier(a + ((k - .5) / n * 2 - 1) * L[3]) sypnij(w.x + x * r, w.y + y * r, 1.5, 5, ZUPA, 6) end
				G.wstrzas(j == 3 and 3 or 1.5) G.dzwiek("mikstura", .7, .8 + j * .15)
			end, { od = L[1], kolor = cJA })
		end
		-- kleksy wylatują z chochli i spadają razem z ciosem
		for i = #w.chl, 1, -1 do
			local c = w.chl[i]
			if w.t >= c[1] then
				table.remove(w.chl, i) G.dzwiek("rzut", .5, .8) local u, v = G.kier(w.rot)
				for k = 1, c[4] do local x, y = G.kier(c[2] + ((k - .5) / c[4] * 2 - 1) * c[3][3] * .9) table.insert(poc, { typ = "l4zupa", x = w.x, y = w.y, z = 3, X0 = w.x + u * 1.5, Y0 = w.y + v * 1.5, X = w.x + x * c[5], Y = w.y + y * c[5], t = 0, dl = .36, kto = w }) end
			end
		end
		if w.t > chlust(q, q.n) + .3 then stan(w, "l4smakuje") end
	end
	-- próbuje, czy zupa dobra: można bić
	function A.l4smakuje(w) if w.t > .8 and w.kro == 0 then w.kro = 1 G.dzwiek("pyk", .8, .5) sypnij(w.x, w.y, 1, 5, ZUPA, 4) end if w.t > 1.1 then stan(w, "stoi") w.odp = .2 end end
	-- rzuca kapeluszem na kotka, a on dalej skacze sam; ona tymczasem stoi zawstydzona. Rozbity kapelusz ogłusza właścicielkę
	function A.l4rzut(w, dt, dx, dy, d, fa)
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 360 * dt)
		elseif w.kro == 0 then w.kro = 1 w.cx, w.cy = G.wolne(w.x + dx, w.y + dy) Be.strefa(w.cx, w.cy, 2.9, 1.05, sila(w, 24, 30), w, function(X, Y) G.wstrzas(5) G.dzwiek("wielkie", .8, 1.2) sypnij(X, Y, 2, 16, PYL, 7) end, cFI) end
		if w.kro == 1 and w.t > .65 then w.kro = 2 w.bez = true G.dzwiek("rzut", 1, .5) table.insert(poc, { typ = "l4kapelusz", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.cx, Y = w.cy, t = 0, dl = .7, kto = w }) end
		if w.t > 1.35 then
			stan(w, "l4czeka") if G.gosc and G.gosc() then return end
			local v = G.nowy("l4czapa", w.cx, w.cy, w.mo) v.zly, v.pan, v.bezl, v.skoki = true, w, true, 3 + fa stan(v, "l4siada") w.czapa = v
		end
	end
	function A.l4czeka(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 60 * dt)
		local v = w.czapa
		if v and v.wraca then
			if w.kro == 0 then w.kro = 1 w.t = 0 table.insert(poc, { typ = "l4kapelusz", x = v.x, y = v.y, z = 4, X0 = v.x, Y0 = v.y, X = w.x, Y = w.y, t = 0, dl = .55, kto = w }) end
			if w.t > .55 then w.bez, w.czapa = nil, nil G.dzwiek("wez", .8, .7) stan(w, "stoi") w.odp = .45 end
		elseif not v or v.hp <= 0 then w.bez, w.czapa = nil, nil G.dzwiek("rozbicie", .8, .7) sypnij(w.x, w.y, 1.4, 14, PYL, 7) stan(w, "oglusz") w.ile = 2.4
		elseif w.t > 9 then v.wraca = true end
	end
	function RU.l4czapa(w, dt, dx, dy, d)
		w.kx, w.ky = 0, 0 w.t += dt
		local fa = w.pan and w.pan.fazaB or 1
		if w.pan and w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		if w.stan == "skok" then
			local e = min(1, w.t / .5) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 3.4
			if e >= 1 then
				w.z = 0 w.skoki = (w.skoki or 1) - 1 stan(w, "l4siada") if fa > 2 then Be.kaluza(w.x, w.y, 1.7, 2.6, { dmg = sila(w, 5, 6), ef = "jad", kolor = cJA, moc = w.mo }) end
				if w.skoki <= 0 then w.wraca = true if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 end
			end
		else
			if w.stan ~= "l4siada" then stan(w, "l4siada") end
			if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt)
			elseif w.kro == 0 then
				w.kro = 1 local q = min(1, 7.5 / max(d, .1)) w.x0, w.y0 = w.x, w.y w.cx, w.cy = G.wolne(w.x + dx * q, w.y + dy * q) w.rot = G.kat(w.cx - w.x, w.cy - w.y)
				Be.strefa(w.cx, w.cy, 2.6, .85, sila(w, 30, 38), w, function(X, Y) G.wstrzas(4) G.dzwiek("uderzenie", .8, .7) G.dzwiek("pyk", .7, .6) sypnij(X, Y, 1.8, 12, PYL, 6) end, cFI)
			end
			if w.t > .65 then stan(w, "skok") end
		end
	end
	-- grzybnia: spod chochli rozchodzą się nitki, każda się rozwidla, a wzdłuż nich po kolei wyskakują grzyby
	local function nitka(w, x, y, a, pi_) -- pi_ = które to piętro rozgałęzień
		local u, v = G.kier(a) local n = doSciany(x, y, u, v, ({ 5.4, 4.8, 4.4 })[pi_])
		if n < 1 then return end
		Be.pas(x, y, a, n, .85, 1.1, sila(w, 25, 31), w, function()
			for i = 1, n, 1.9 do table.insert(poc, { typ = "l4rzad", x = x + u * i, y = y + v * i, z = 0, vx = 0, vy = 0, t = los(0, .3), dl = .9, stoi = true, kto = w }) end
			if w.dzw ~= pi_ then w.dzw = pi_ G.wstrzas(3) G.dzwiek("rozpad", .7, .7 + pi_ * .12) G.dzwiek("pyk", .9, .5 + pi_ * .1) end
		end, { kolor = cFI })
		if pi_ < 3 and n > 3 then for q = -1, 1, 2 do table.insert(w.nitki, { w.t + .3, x + u * n, y + v * n, a + q * los(24, 38), pi_ + 1 }) end end
	end
	function A.l4nici(w, dt, dx, dy, d, fa)
		if w.kro == 0 then w.nitki = {} obrot(w, G.cel(w, dx, dy), 400 * dt) end
		if w.kro == 0 and w.t > .3 then
			w.kro = 1 w.dzw = nil G.dzwiek("wbita", 1, .6) G.wstrzas(2) local n = 3 + (fa > 1 and 1 or 0) local a = G.cel(w, dx, dy)
			for i = 0, n - 1 do nitka(w, w.x, w.y, a + i * 360 / n, 1) end
		end
		-- w trzeciej fazie druga grzybnia wyrasta spod samego kotka
		if fa > 2 and w.kro == 1 and w.t > 1.7 then w.kro = 2 w.dzw = nil local a = los(0, 360) for i = 0, 2 do nitka(w, w.x + dx, w.y + dy, a + i * 120, 1) end end
		for i = #w.nitki, 1, -1 do local q = w.nitki[i] if w.t > q[1] then table.remove(w.nitki, i) nitka(w, q[2], q[3], q[4], q[5]) end end
		if w.t > (fa > 2 and 3.7 or 2.3) then stan(w, "stoi") w.odp = .3 end
	end
	-- grzyby po śladach: wyrastają tam, gdzie kotek postawił łapę, a na koniec wybuchają wszystkie naraz (nie wracać po własnych śladach)
	function A.l4slady(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local n = 5 + fa * 2 local kon = .5 + n * .3 + .5
		if w.kro == 0 then w.sla = {} w.kro = 1 end
		if w.kro <= n and w.t > .5 + (w.kro - 1) * .3 then
			w.kro += 1 local X, Y = w.x + dx, w.y + dy local stary = false
			for _, q in w.sla do if (q[1] - X) ^ 2 + (q[2] - Y) ^ 2 < 1.4 then stary = true end end
			if not stary then table.insert(w.sla, { X, Y }) table.insert(poc, { typ = "l4rzad", x = X, y = Y, z = 0, vx = 0, vy = 0, t = 0, dl = kon + .95 - w.t, stoi = true, kto = w }) end
			Be.strefa(X, Y, 1.4, .7, sila(w, 17, 21), w, function(x, y) sypnij(x, y, 1, 6, ZIEM, 5) G.dzwiek("pyk", .6, .7 + w.kro * .06) end, cFI)
		elseif w.kro == n + 1 and w.t > kon then
			w.kro += 1 G.dzwiek("pisk", .8, .6)
			for i, q in w.sla do Be.strefa(q[1], q[2], 2.2, .95, sila(w, 27, 33), w, function(x, y) sypnij(x, y, 1.8, 9, PYL, 8) if i == 1 then G.wstrzas(6) G.dzwiek("wybuch", .9, 1.1) end end, cFI, fa > 2 and "jad" or nil) end
		end
		if w.t > kon + .9 then stan(w, "stoi") w.odp = .3 end
	end
	-- pieprz: kręci młynkiem i dmucha przed siebie. Kto wdepnie w kłąb albo da się dogonić chmurce, ten kicha, a każde kichnięcie odrzuca go do tyłu. Na koniec kicha i ona, wtedy można bić
	function A.l4pieprz(w, dt, dx, dy, d, fa)
		if w.t < .35 then obrot(w, G.cel(w, dx, dy), 420 * dt)
		elseif w.kro == 0 then
			w.kro = 1 local a = w.rot
			Be.stozek(w.x, w.y, a, 42, 8, .95, sila(w, 12, 15), w, function()
				G.wstrzas(3) G.dzwiek("g_slina", 1, .6) G.dzwiek("rzut", .8, .5)
				for k = 1, 5 do local x, y = G.kier(a - 48 + k * 16) for r = 2.4, 7, 2.2 do sypnij(w.x + x * r, w.y + y * r, 1.1, 3, PIEP, 4) end end
				-- chmurki lecą powoli za kotkiem; łatwo im uciec, ale trzeba o nich pamiętać
				for k = 1, fa do local x, y = G.kier(a + (k - (fa + 1) / 2) * 44) table.insert(poc, { typ = "l4chmura", x = w.x + x * 3, y = w.y + y * 3, z = .5, vx = x * 3.6, vy = y * 3.6, r = 1.3, t = 0, dl = 4 + fa * .5, dmg = sila(w, 10, 13), kto = w, goni = 75, przez = true, ef = "pieprz" }) end
			end, { kolor = cPI, ef = "pieprz" })
		end
		if los(0, 1) < dt * 14 then local x, y = G.kier(w.rot) sypnij(w.x + x * 1.8, w.y + y * 1.8, .8, 1, PIEP, 2) end
		if w.t > 1.75 then G.dzwiek("g_slina", 1, .8) local x, y = G.kier(w.rot) sypnij(w.x + x * 1.4, w.y + y * 1.4, .8, 10, PIEP, 6) stan(w, "oglusz") w.ile = 1.6 end
	end
	-- krąg wybuchowych grzybów: wybuchają po kolei jak wskazówka zegara, na końcu ten w środku
	function A.l4krag(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		if w.kro == 0 and w.t > .6 and not (G.gosc and G.gosc()) then
			w.kro = 1 local n, a0 = 4 + fa, los(0, 2 * pi) G.dzwiek("rozpad", .8, 1.2)
			for i = 0, n do
				local a = a0 + i / n * 2 * pi local r = i == n and 0 or 5.6
				local x, y = w.x + dx + cos(a) * r, w.y + dy + sin(a) * r
				if not G.zajete(x, y) then local v = G.nowy("l4czarci", x, y, w.mo) v.zly, v.pan, v.bezl, v.t, v.stan = true, w, true, 0, "stoi" v.kol_ = 1.5 + i * .5 sypnij(x, y, 1, 8, ZIEM) end
			end
		end
		if w.t > 1.3 then stan(w, "stoi") w.odp = .6 end
	end
	-- znika w ziemi i wyrasta w czterech osobach; tylko prawdziwa ma otwarte oczy i świecący kapelusz
	function A.l4znika(w, dt, dx, dy, d, fa)
		w.gl = min(1, w.t / .5) if los(0, 1) < dt * 40 then sypnij(w.x, w.y, 1.6, 1, ZIEM) end
		if w.t > .5 then w.pod = true end
		if w.t > 1 and w.kro == 0 then
			w.kro = 1 local n, a0, ktora = 4, los(0, 2 * pi), floor(los(0, 4)) local kx, ky = w.x + dx, w.y + dy
			for i = 0, n - 1 do
				local a = a0 + i / n * 2 * pi local x, y = G.wolne(kx + cos(a) * 6.8, ky + sin(a) * 6.8)
				if i == ktora or G.gosc and G.gosc() then w.x, w.y = x, y w.rot = G.kat(kx - x, ky - y)
				else local v = G.nowy("l4sobowtor", x, y, w.mo) v.zly, v.pan, v.bezl = true, w, true stan(v, "l4udaje") v.rot, v.gl = G.kat(kx - x, ky - y), 1 end
				sypnij(x, y, 1.6, 14, ZIEM, 7)
			end
			G.dzwiek("rozpad", 1, .8) G.wstrzas(5) w.pod = nil stan(w, "l4udaje") w.zyc = w.hp
		end
	end
	-- wspólne dla prawdziwej i sobowtórów: rosną, trzymają chochle w górze i biją wszystkie naraz
	local function udaje(w, dt, dx, dy, sob)
		w.gl = max(0, 1 - w.t / .35)
		if w.t < UD - .75 then obrot(w, G.cel(w, dx, dy), 200 * dt)
		elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 10.5, 1.7, .75, sob and sila(w, 17, 22) or sila(w, 28, 34), w, function() G.wstrzas(4) G.dzwiek("uderzenie", .7, .8) end, { kolor = cFI }) end
		return w.t > UD
	end
	function A.l4udaje(w, dt, dx, dy)
		if w.hp < (w.zyc or w.hp) - w.mhp * .006 then
			-- trafiona prawdziwa: podstęp się wydał
			kasuj(w, "l4sobowtor") for i = #Be.strefy, 1, -1 do if Be.strefy[i].kto == w then table.remove(Be.strefy, i) end end
			w.gl = 0 G.dzwiek("rozbicie", 1, .7) G.wstrzas(7) G.krag(w.x, w.y, 5, .5, cBL) sypnij(w.x, w.y, 2, 24, PYL, 8) stan(w, "oglusz") w.ile = 3 return
		end
		if udaje(w, dt, dx, dy) then stan(w, "l4udaje2") end
	end
	function A.l4udaje2(w) w.gl = 0 if w.t > .9 then stan(w, "stoi") w.odp = .5 end end
	function RU.l4sobowtor(w, dt, dx, dy, d)
		w.t += dt w.kx, w.ky = 0, 0
		if w.pan and w.pan.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		if w.stan == "l4udaje" then if udaje(w, dt, dx, dy, true) then stan(w, "l4udaje2") end
		elseif w.t > .4 then
			-- rozsypuje się w trującą chmurę
			if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 sypnij(w.x, w.y, 1.5, 16, w.bt.kol, 7) G.dzwiek("pyk", .9, .6)
			Be.kaluza(w.x, w.y, 2.2, 3, { dmg = sila(w, 4, 5), ef = "jad", kolor = cJA, moc = w.mo })
		end
	end
	function RU.l4czarci(w, dt)
		w.kx, w.ky = 0, 0 w.t += dt w.wiek = (w.wiek or 0) + dt
		local k = w.kol_ or 2
		if w.wiek > .4 and w.stan == "stoi" then w.stan = "l4mruga" end
		if w.wiek > k and w.stan == "l4mruga" then
			w.stan, w.t = "l4zaraz", 0 G.dzwiek("pyk", .5, 1.7)
			Be.strefa(w.x, w.y, 4.1, .9, sila(w, 28, 34), w, function(X, Y)
				sypnij(X, Y, 2.6, 18, { PAL.chaosj, PAL.chaos, PAP }, 9) G.wstrzas(4) G.dzwiek("wybuch", .7, 1.2) if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0
			end, cFI)
		end
	end

	function RU.l4morel(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if w.stan ~= "l4znika" and not w.pod and fa > (w.fazaB or 1) and w.stan ~= "l4udaje" then w.fazaB = fa w.bez, w.tal, w.czapa = nil, nil, nil w.gl = 0 kasuj(w, "l4sobowtor") kasuj(w, "l4czapa") stan(w, "ryczy") return end
		fa = w.fazaB or 1
		if w.stan == "ryczy" then
			-- zmiana fazy: ryk, purchawki i od razu nowa sztuczka
			if w.kro == 0 then w.kro = 1 G.dzwiek("wielkie", 1, 1.3) G.dzwiek("pisk", 1, .4) G.wstrzas(7) G.krag(w.x, w.y, 7, .6, cFI) end
			if w.kro == 1 and w.t > .8 then w.kro = 2 N.przywolaj(w, 1 + fa, "l4pufek") sypnij(w.x, w.y, 2.6, 26, PYL, 9) end
			if w.t > 1.5 then stan(w, fa > 2 and "l4znika" or "l4pieprz") end
			return
		elseif w.stan == "oglusz" then
			w.gl = 0 if w.t > (w.ile or 1.6) then stan(w, "stoi") w.odp = .4 end
			return
		elseif A[w.stan] then A[w.stan](w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or 1) - dt)
		local r = obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.odp <= 0 then
			if not w.tal or #w.tal == 0 or w.talF ~= fa then -- nowa faza (albo walka od nowa) = nowa talia
				w.talF = fa w.tal = table.clone(TALIA[fa]) for i = #w.tal, 2, -1 do local j = floor(los(1, i + .999)) w.tal[i], w.tal[j] = w.tal[j], w.tal[i] end
			end
			-- pierwsza karta z talii, która pasuje do odległości; gdy została sama walka wręcz, dobiega
			for i, s in w.tal do
				local blisko = s == "l4chlap"
				if not blisko and not (s == "l4rzut" and d < 3) or blisko and d < 8.5 and abs(r) < 60 then
					table.remove(w.tal, i)
					stan(w, s) return
				end
			end
			if #w.tal == 1 and w.tal[1] == "l4rzut" then w.tal = nil end -- został sam rzut, a kotek stoi za blisko: nowa talia zamiast stania bez ruchu
		end
		if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 4 + fa * .5 + (d > 8 and 1.5 or 0), dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
	end
end

-- ---------- rysowanie ----------
local K = 2.7
local BEZ, NIC, SOB = { bez = true }, {}, { sob = true }
local PUCH = {} for i = 0, 4 do PUCH[i + 1] = { puch = i } end
function W4.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "l4czarci" then
		local f = st == "l4zaraz" and 8 + floor(czas * (10 + t * 8)) % 2 or st == "l4mruga" and 4 + floor(czas * 6) % 4 or min(3, floor(t / .1))
		return duszek("l4czarci" .. f, W4.czarci, f)
	end
	if w.typ == "l4czapa" then local f = st == "skok" and 2 or t > .45 and 3 or floor(czas * 5) % 2 return duszek(`l4czapa{r}{f}`, W4.czapa, r * 22.5, f) end
	if st == "l4zostala" then local f = t < .3 and 0 or t < .8 and 1 + floor(t * 14) % 2 or min(5, 3 + floor((t - .8) / .13)) return duszek("l4zostala" .. f, W4.zostala, f) end
	if w.pod then local f = floor(czas * 14) % 4 return duszek("l4czubek" .. f, W4.czubek, f) end
	local an, f = "stoi", floor(czas * 3.4) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .7) % 8
	elseif st == "l4chlap" then
		-- zamach i chluśnięcie w chwili ciosu, na zmianę z prawej i z lewej
		local q = CHL[w.fazaB or 1] local i = 1 while i < q.n and t > chlust(q, i) + .1 do i += 1 end
		local e = t - chlust(q, i) an, f = "chlapie", (i % 2 == 1 and 0 or 4) + (e < -.3 and 0 or e < -.1 and 1 or e < .04 and 2 or 3)
	elseif st == "l4pieprz" then an, f = "pieprzy", floor(czas * 12) % 4
	elseif st == "l4smakuje" then an, f = "smakuje", t > .8 and 3 or min(2, floor(t / .2))
	elseif st == "l4nici" then an, f = "wbija", t < .3 and 0 or 1 + floor(czas * 9) % 2
	elseif st == "l4slady" then an, f = "sieje", floor(t * 7) % 4
	elseif st == "l4czeka" then an, f = "wstyd", floor(czas * 6) % 2
	elseif st == "l4puchnie" then
		-- pokonana: połknęła za dużo własnych zarodników i dmie się jak balon
		local p = min(4, floor(t / .2)) f = floor(t * 9) % 4
		return duszek(`l4mpuch{r}{f}{p}`, W4.wiedzma, r * 22.5, "puch", f, K, PUCH[p + 1])
	elseif st == "l4udaje" then an, f = "mlot", min(4, floor(t / .2)) elseif st == "l4udaje2" then an, f = "mlot", 5 + min(2, floor(t / .08))
	elseif st == "l4krag" or st == "ryczy" or st == "l4znika" or st == "scena" then an, f = "unosi", floor(czas * (st == "ryczy" and 10 or 6)) % 4
	elseif st == "l4rzut" then an, f = "rzut", t < .65 and min(2, floor(t / .2)) or min(5, 3 + floor((t - .65) / .12))
	elseif st == "oglusz" then an, f = "oglusz", floor(czas * 4) % 2 end
	if w.typ == "l4sobowtor" then return duszek(`l4s{an}{r}{f}`, W4.wiedzma, r * 22.5, an, f, K, SOB) end
	if w.bez then return duszek(`l4b{an}{r}{f}`, W4.wiedzma, r * 22.5, an, f, K, BEZ) end
	return duszek(`l4m{an}{r}{f}`, W4.wiedzma, r * 22.5, an, f, K, NIC)
end
function W4.zadania(d)
	for f = 0, 9 do d("l4czarci" .. f, W4.czarci, f) end for f = 0, 3 do d("l4czubek" .. f, W4.czubek, f) end
	for f = 0, 7 do for _, n in { "l4chmura", "l4zupa" } do d(`be{n}{f}`, W4.POC[n], f) end end
	for r = 0, 15 do
		for an, n in { stoi = 4, idzie = 8, chlapie = 8, pieprzy = 4, smakuje = 4, sieje = 4, wbija = 3, unosi = 4, oglusz = 2 } do for f = 0, n - 1 do d(`l4m{an}{r}{f}`, W4.wiedzma, r * 22.5, an, f, K, NIC) end end
		for f = 0, 2 do d(`l4mrzut{r}{f}`, W4.wiedzma, r * 22.5, "rzut", f, K, NIC) d(`l4brzut{r}{f + 3}`, W4.wiedzma, r * 22.5, "rzut", f + 3, K, BEZ) end for f = 0, 1 do d(`l4bwstyd{r}{f}`, W4.wiedzma, r * 22.5, "wstyd", f, K, BEZ) end for f = 0, 3 do d(`l4czapa{r}{f}`, W4.czapa, r * 22.5, f) end
	end
end

-- ---------- wejście: na środku areny rośnie niewinny grzybek ----------
W4.SCENKI.l4morel = { dl = 4, im = 2.3, f = function(w, t, N)
	local G = N.G
	w.rot = 45
	if t < 1.5 then
		w.pod, w.stan, w.gl = true, "scena", nil
		if t > .5 and N.raz(floor(t / .25)) then G.dzwiek("grzeb", .7, .7) G.wstrzas(t * 2.4) N.pyl(w.x, w.y, 1.4, 5, ZIEM, 4) end
	elseif t < 2.2 then
		w.pod, w.stan = nil, "scena" w.gl = max(0, 1 - ((t - 1.5) / .6) ^ .7)
		if N.raz("ros") then G.dzwiek("rozpad", 1, .7) G.dzwiek("wielkie", .8, .8) G.wstrzas(9) G.krag(w.x, w.y, 5, .6) N.pyl(w.x, w.y, 2.4, 40, ZIEM, 9) end
	else
		w.gl = 0 N.ryk(w, "ryk", 1.3)
		if N.raz("chi") then G.dzwiek("pisk", 1, .4) N.pyl(w.x, w.y, 2.6, 30, PYL, 8, 3) end
	end
end }

-- ---------- koniec: próbuje własnej zupy, nadyma się jak purchawka, odlatuje i pęka; spada sama chochla, a obok kiełkuje mała Madame ----------
W4.SMIERC = { l4morel = { dl = 4.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.gl, w.bez, w.pod, w.rot = 0, nil, nil, 45
	-- odsuwa się od miejsca, w którym leżą nagrody i ich napisy
	if N.raz("bok") then
		w.bokS = (G.kot.x + G.kot.y - w.sx - w.sy) > 0 and -1 or 1
		local l = G.poc() for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end -- chmurki pieprzu nie gonią kotka po wygranej
	end
	local s = w.bokS * 4.6 * min(1, max(0, t - .5) / 1.6)
	w.x, w.y, w.z = w.sx + s, w.sy + s, 0
	if t < .75 then
		w.stan, w.t = "l4smakuje", min(.6, t)
		if N.raz("lyk") then G.dzwiek("g_brzuch", 1.2, .9) end
		if t > .45 and N.raz("gul") then G.dzwiek("mikstura", 1, .7) N.pyl(w.x, w.y, .8, 8, ZUPA, 4, 3.5) end
	elseif t < 2.45 then
		local e = t - .75
		w.stan, w.t = "l4puchnie", e
		-- czkawka: z każdą robi się większa, aż odrywa się od ziemi
		local l = max(0, e - .7) w.z = e < .7 and abs(sin(e * 14)) * .4 or l * l * 4.6 w.x += sin(e * 9) * .3 * min(1, l * 2)
		if e < 1 and N.raz("hik" .. floor(e / .2)) then G.dzwiek("g_pop", 1, .7 + e * .6) G.dzwiek("g_piskK", .5, 1.2 + e * .5) N.pyl(w.x, w.y, 1, 6, PYL, 5, 5) end
		if l > 0 and N.raz("leci") then G.dzwiek("g_wdech", 1.2, 1.3) end
	else
		local e = t - 2.45
		w.stan, w.t = "l4zostala", e
		w.z = max(0, 4.6 * (1 - (e / .3) ^ 2))
		if N.raz("bum") then
			G.dzwiek("wybuch", 1, 1.3) G.dzwiek("g_pop", 1.3, .6) G.wstrzas(11)
			N.pyl(w.x, w.y, 1.8, 50, { BF, PAL.chaosj, PAP, MAG, KAP }, 11, 6) for i = 1, 3 do G.krag(w.x, w.y, 2 + i * 1.7, .3 + i * .12, O.c(BF)) end
			-- gdzie spadły zarodniki, tam wyrastają grzyby
			for i = 0, 13 do local a = i * 2 * pi / 14 local r = 3.2 + i % 3 * 1.3 table.insert(G.poc(), { wy = true, typ = "l4rzad", x = w.x + cos(a) * r, y = w.y + sin(a) * r, z = 0, vx = 0, vy = 0, t = 0, dl = 1.75 * .3 + i % 4 * .2, stoi = true, kto = w, fr = function(p) return p.t % .12 < .06 and 1 or 0 end }) end
		end
		if e > .3 and N.raz("brzek") then G.dzwiek("g_patelnia", 1.2, 1.1) G.wstrzas(4) N.pyl(w.x, w.y, .8, 12, ZIEM, 5) end
		if e > .8 and N.raz("kielek") then G.dzwiek("g_smiechK", .9, 1.7) G.dzwiek("pyk", .7, 1.6) end
	end
end } }
return W4
