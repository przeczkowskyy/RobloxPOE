--!native
--!optimize 2
-- Druga postać T-Rexa: T-WRECKS. Kości z całej sali złożyły się bez instrukcji: sześć nóg z żeber, szczypce z rogów, płyty na grzbiecie i ogon jak u skorpiona.
-- Tu jest jego wygląd, ataki, przemiana i śmierć. Dokłada go Muzeum.luau (H = narzędzia bossów z tamtego pliku).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Re = { POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.deg
local INK, PAP, K, DUCH, DJ, DC = PAL.tusz, PAL.papier, PAL.krem, PAL.oslona, PAL.oslonaj, PAL.oslonac
local g = Random.new()

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- kość od punktu do punktu
local function drazek(m, x, y, z, X, Y, Z, gr, c)
	local a, b, d = X - x, Y - y, Z - z
	local l = sqrt(a * a + b * b + d * d)
	m:at(x * .1, y * .1, z * .1, deg(math.atan2(a, -b)), 1, deg(math.acos(d / l))):m(0, 0, 0, gr, gr, l, c)
end
local function czaszka(h, szcz)
	-- kryza i rogi po triceratopsie, reszta po T-Rexie
	h:m(0, 2.2, .4, 13, 1.4, 8, K) h:m(0, 2.2, 8.2, 9, 1.4, 1.8, K) for i = -2, 2 do h:m(i * 3, 2, 9.4 - abs(i) * 1.5, 1.5, 1.2, 2.4, PAP) end
	for q = -1, 1, 2 do h:m(q * 4.2, 1.4, 3.4, 2.6, .5, 3.4, DC) h:m(q * 4.2, 1.2, 4.2, 1.3, .4, 1.8, DUCH) local r = h:at(q * .19, -.2, .52, q * 8, 1, -28) r:m(0, -2, 0, 1.7, 4.6, 1.7, PAP) r:m(0, -5.6, .2, 1.1, 3.4, 1.1, PAL.sylw) end
	h:m(0, -.6, .9, 5.6, 4.8, 4.4, K) h:m(0, -4.8, .9, 4.6, 5, 3, K) h:m(0, -5.6, 3.8, 1.3, 1.6, 2.2, PAP) h:m(0, -3, 3.8, 2.4, 2.4, .7, PAP)
	for q = -1, 1, 2 do
		h:m(q * 2.8, -1.5, 2.4, .7, 2.3, 2, INK) h:m(q * 3, -1.7, 2.8, .6, 1.3, 1.2, DUCH) h:m(q * 1.7, -3.1, 3.2, 1.6, .5, 1.6, INK) h:m(q * 1.7, -3.4, 3.4, 1, .3, 1.1, DUCH) h:m(q * 1.2, -7.4, 2.4, .9, .4, .9, INK)
		for i = 0, 2 do h:m(q * 2, -3.4 - i * 1.5, -.3, .7, .8, 1.4, PAP) end
	end
	local j = h:at(0, .02, .1, 0, 1, szcz) j:m(0, -3.8, -1.7, 4.2, 6.8, 1.4, K) j:m(0, .2, -1.2, 4.8, 1.4, 2.2, PAP) for q = -1, 1, 2 do for i = 0, 2 do j:m(q * 1.7, -3 - i * 1.7, -.5, .6, .7, 1.1, PAP) end end
	if szcz > 24 then h:m(0, -2.4, -.6, 2.8, 3, 1.4, DUCH) end -- blask w gardle
end
-- pozy: bob = uniesienie, tul = pochylenie, szy = szyja do przodu, gl = głowa, szcz = szczęka, ok/oc/ol = ogon (kąt u nasady, skręt i długość kręgu), kw/kd = szczypce (w bok, do przodu), kr = rozwarcie
local P0 = { bob = 0, tul = 0, szy = 0, gl = 0, szcz = 6, ok = -70, oc = 24, ol = 2.7, og = 0, kw = 8, kd = 13, kr = 16 }
local POZY = {
	zadlo = { ok = { -84, -92, -96, -24, -8, -10 }, oc = { 20, 17, 15, 23, 25, 25 }, ol = { 2.8, 3, 3.1, 5.4, 6.4, 6.4 }, bob = { .6, 1.4, 1.8, -1, -1.6, -1.4 }, tul = { -4, -8, -10, 8, 10, 9 }, szy = { 0, -8, -12, 14, 18, 16 }, gl = { 0, 4, 6, -4, 10, 14 }, szcz = { 14, 22, 26, 8, 4, 4 } }, -- 0-2 ogon się cofa, 3-5 żądło w posadzce
	szczyp = { kw = { 12, 15, 16.5, 8, 2.4, 2 }, kd = { 11, 9, 7.5, 14, 16, 15.5 }, kr = { 24, 34, 40, 18, 4, 4 }, bob = { .4, 1, 1.4, -.6, -1, -.8 }, tul = { -3, -6, -8, 5, 8, 7 }, szy = { -4, -10, -14, 4, 12, 10 }, szcz = { 16, 26, 32, 20, 30, 6 } },
	ryczy = { bob = { 1.6, 2 }, tul = { -10, -13 }, szy = { -26, -30 }, gl = { -14, -20 }, szcz = { 46, 30 }, kw = { 15, 16 }, kd = { 9, 8 }, kr = { 36, 42 }, ok = { -80, -74 } },
	oddech = { bob = { 1, 1.4, -.6, -.8 }, tul = { -6, -9, 5, 6 }, szy = { -26, -34, 26, 28 }, gl = { -6, -10, 4, 6 }, szcz = { 10, 4, 46, 42 }, kw = { 12, 13, 14, 14 }, kr = { 10, 6, 34, 36 } },
	plyty = { bob = { -1.4, -1 }, tul = { 9, 12 }, szy = { 22, 24 }, gl = { 14, 16 }, ok = { -92, -88 }, kw = 11, kd = 9 },
	oglusz = { bob = { -3.4, -3.2 }, tul = { 4, 5 }, szy = { 34, 38 }, gl = { 22, 12 }, szcz = { 26, 32 }, ok = { -96, -94 }, oc = { 7, 9 }, kw = { 13, 12 }, kd = { 9, 10 }, kr = 44 },
	jaja = { bob = { -2.6, -1.6 }, tul = { -12, -8 }, szy = { -18, -12 }, szcz = { 20, 34 }, ok = { -58, -40 }, oc = { 16, 12 }, kw = 13, kd = 9 },
	patrzy = { bob = { 1, .4 }, tul = { -12, -10 }, szy = { -30, -26 }, gl = { -40, -34 }, szcz = { 36, 44 }, kw = { 14, 13 }, kd = { 7, 8 }, kr = { 44, 36 }, ok = -94, oc = 12 },
}
-- an: stoi 4, idzie 8, dalej pozy; ile = ile części już jest na miejscu (1 nogi, 2 grzbiet, 3 żebra, 4 ogon, 5 szczypce, 6 szyja, 7 płyty, 8 czaszka); bezp = płyty odleciały
function Re.wrak(rot, an, f, ile, bezp)
	local m = R.model(rot, 3)
	ile = ile or 9
	local P, fa = table.clone(P0), nil
	if an == "stoi" then local q = ({ 0, 1, 0, -1 })[f + 1] P.bob, P.og, P.kr, P.gl = abs(q) * .5, q * 6, 16 + q * 8, q * 2
	elseif an == "idzie" then fa = f / 8 * 2 * pi P.bob, P.og, P.szy, P.szcz = abs(sin(fa)) * .8, sin(fa) * 9, sin(fa) * 4, 12
	else for n, t in POZY[an] do P[n] = type(t) == "table" and t[f + 1] or t end end
	local z = 8 + P.bob
	if ile >= 1 then for q = -1, 1, 2 do for i = -1, 1 do
		-- nogi idą na zmianę: trzy w powietrzu, trzy na ziemi
		local s = fa and sin(fa + ((i + q) % 4 == 0 and 0 or pi)) or an == "patrzy" and ((i + q + f) % 2 == 0 and .8 or -.4) or 0
		local x, y, u = 13.6 - abs(i) * 1.4, i * 8 + 1 - s * 2.6, max(0, s) * 2.6
		drazek(m, q * 2.6, i * 3.6 + 1, z, q * 9.4, i * 6 + 1 - s, z + 4 + u * .5, 2.2, K) drazek(m, q * 9.4, i * 6 + 1 - s, z + 4.4 + u * .5, q * x, y, u, 1.7, PAP)
		m:m(q * 9.4, i * 6 + 1 - s, z + 3 + u * .5, 2.8, 2.8, 2.6, PAP) m:m(q * x, y - .5, u, 1.4, 2.6, 1.2, PAL.sylw)
	end end end
	local b = m:at(0, .1, z * .1, 0, 1, P.tul)
	if ile >= 2 then for i = 0, 5 do b:m(0, 6 - i * 2.2, -.6, 2.8, 1.9, 2.6, i % 2 == 0 and PAP or K) end b:m(0, 4.6, -1.6, 6, 3.4, 2.6, K) b:m(0, -4.6, -1.4, 6.6, 2.8, 2.4, K) end
	if ile >= 3 then
		for i = 0, 2 do local y, w = 2.4 - i * 2.6, 8 - abs(i - 1) * 1.2 for q = -1, 1, 2 do b:m(q * w / 2, y, -5, 1, 1.1, 5.4, K) b:m(q * w / 4, y, .1, w / 2, 1, 1, K) end b:m(0, y, -5.6, w, 1.1, 1, K) end
		b:m(0, 0, -4, 3.6, 4.6, 3, DUCH) b:m(0, 0, -3.4, 3, 5.2, 1.8, DJ) -- duch wszystkich eksponatów
	end
	if ile >= 7 and not bezp then for i = 0, 4 do local h = ({ 3.6, 5.4, 6.4, 5.4, 3.8 })[i + 1] local p = b:at((i % 2 - .5) * .1, .56 - i * .25, .18, 0, 1, 0, (i % 2 * 2 - 1) * 12) p:m(0, 0, 0, 1.1, 2.8, h, DC) p:m(0, 0, h, 1, 1.4, 1.5, DUCH) end end
	if ile >= 4 then
		local t = b:at(0, .72, .08, P.og, 1, P.ok)
		for i = 0, 7 do t:m(0, 0, 0, 2.7 - i * .14, 2.7 - i * .14, P.ol + .3, i % 2 == 0 and PAP or K) if i % 2 == 1 then t:m(0, 1.5, P.ol * .3, .9, 1.4, 1.4, DC) end t = t:at(0, 0, P.ol * .1, P.og * .4, 1, P.oc) end
		-- maczuga z kolcami i świecące żądło
		t:m(0, 0, 0, 3.8, 3.8, 2.8, K) for q = -1, 1, 2 do t:at(q * .16, 0, .12, 0, 1, 0, q * 62):m(0, 0, 0, 1.1, 1.1, 4.4, PAP) t:at(0, q * .16, .12, 0, 1, -q * 62):m(0, 0, 0, 1.1, 1.1, 3.6, PAP) end t:m(0, 0, 2.6, 1.9, 1.9, 3.2, DUCH) t:m(0, 0, 5.6, 1, 1, 1.8, DJ)
	end
	if ile >= 5 then for q = -1, 1, 2 do
		local x, y, h = q * P.kw, -P.kd, max(2.4, z - 3.4)
		drazek(m, q * 3, -4, z, q * (P.kw * .6 + 4), -7.4, z + 1.6, 1.9, K) drazek(m, q * (P.kw * .6 + 4), -7.4, z + 1.4, x, y, h, 1.7, PAP)
		local c = m:at(x * .1, y * .1, h * .1, -q * (P.kw < 5 and 30 or 0))
		c:m(0, 0, -1.4, 3.2, 3.2, 3, K) for e = -1, 1, 2 do local r = c:at(e * .09, -.1, -.05, e * P.kr) r:m(0, -2.4, -.8, 1.9, 4.8, 2, PAP) r:at(0, -.44, 0, -e * 28):m(0, -1.6, -.6, 1.3, 3.8, 1.5, PAL.sylw) end
	end end
	if ile >= 6 then
		local k = 30 + P.szy
		local n = b:at(0, -.54, .02, 0, 1, k)
		for i = 0, 3 do n:m(0, 0, 0, 2.8 - i * .2, 2.8 - i * .2, 2.9, i % 2 == 0 and K or PAP) n:m(0, 1.6, .8, .9, 1.1, 1.3, DC) n = n:at(0, 0, .26, 0, 1, -8) end
		if ile >= 8 then czaszka(n:at(0, -.02, .02, 0, 1.12, P.gl - k + 32 - P.tul), P.szcz) end
	end
	return R.duszek(m, { prog = 1.15, hatch = true })
end
-- zwinięty w koło: ogon w zębach, płyty na zewnątrz
function Re.kolo(rot, f)
	local o = R.model(rot, 2.1)
	local c = o:at(0, 0, 1.62)
	for i = 0, 11 do
		local s = c:at(0, 0, 0, 0, 1, i * 30 + f * 30)
		if i == 0 then s:m(0, 0, 8.6, 6.4, 7.6, 5.4, K) s:m(0, -4.6, 9, 5, 3.6, 3.6, PAP) for q = -1, 1, 2 do s:m(q * 3.3, -.6, 11, .5, 2, 1.8, INK) s:m(q * 3.5, -.8, 11.4, .4, 1.1, 1, DUCH) s:m(q * 2.6, 2, 13.4, 1.4, 1.4, 2.8, PAP) end
		else s:m(0, 0, 9.6, 3.8, 5.6, 3.2, i % 2 == 0 and PAP or K) s:m(0, 0, 12.6, 1.2, 3.2, 3.2, DC) s:m(0, 0, 15.6, 1, 1.6, 1.2, DUCH) if i % 2 == 0 then s:m(0, 0, 7.6, 8, 1.1, 1.3, K) for q = -1, 1, 2 do s:m(q * 4, 0, 7.6, 1, 1.1, 4.6, K) end end end
	end
	c:m(0, 0, -2, 3.4, 4, 4, DUCH) c:m(0, 0, -1.2, 4, 3, 2.4, DJ)
	return R.duszek(o, { prog = .9, hatch = true })
end
-- po uderzeniu meteoru, 12 klatek na sekundę: krater, sterta kości, czaszka kłapie ostatni raz i ulatuje duszek małego dinozaura
function Re.kona(f)
	local t, o = f / 12, R.model(45, 3)
	local e = min(1, t / .22)
	for i = 0, 13 do local a = i * pi / 7 local r = 15 * e o:m(cos(a) * r, sin(a) * r, 0, 5, 5, 1.4 + (i * 7) % 3, i % 3 == 0 and PAL.skala or i % 3 == 1 and PAL.kanalj or PAL.gzyms) end
	-- dymiący kamień z nieba, trochę wbity
	local k = o:at(.1, .75, 0, 20, 1, 12) k:m(0, 0, -1, 10, 9, 9, PAL.latarnia) k:m(0, 0, 1, 12, 7, 5, PAL.mrokj) k:m(0, -4.6, 2, 5, .5, 1, t < 1.6 and PAL.czerj or PAL.czerc) k:m(-3, -4.6, 3, 1, .5, 3.4, t < 1.9 and PAL.czerj or PAL.czerc) k:m(2, -1, 8, 4, 3, .6, t < 1.3 and PAL.blyskj or PAL.czerc)
	for i = 0, 13 do
		local a, r = i * 2.4, (5 + i * .62) * e
		local h = (1 - min(1, t / (.35 + i * .03))) * (16 + i % 4 * 5)
		o:at(cos(a) * r * .1, sin(a) * r * .1 - .25, h * .1 + i % 3 * .1, i * 47 + h * 12, 1, h * 9):m(0, 0, 0, 1.6, 7 - i % 3, 1.6, i % 2 == 0 and K or PAP)
		if i % 4 == 0 then o:at(cos(a + .6) * r * .11, sin(a + .6) * r * .11 - .2, h * .1, i * 30):m(0, 0, 0, 3, 1.1, 3.4, DC) end
	end
	-- czaszka: spada, podskakuje, dwa razy kłapie
	local s1, s2 = min(1, t / .4), min(1, max(0, t - .4) / .3)
	local kl = t > 1 and t < 2 and abs(sin((t - 1) * 2 * pi)) * 32 or 0
	czaszka(o:at(-.55, -1.05, (1 - s1 * s1) * 3 + sin(s2 * pi) * .5 + .14, 16, .95, (1 - s1) * -160 + kl * .3, -8), 4 + kl)
	if t > .9 then
		local z, ko = (t - .9) * 1.3, .82 * min(1, max(.1, (2.75 - t) * 3)) -- na końcu maleje i znika
		local d = o:at(.1 + sin(t * 5) * .12, .1, .9 + z * .72, sin(t * 4) * 14, ko)
		local a, c = DJ, PAP
		d:m(0, 0, 0, 5.4, 5, 5.6, a) d:m(0, -1.2, 5, 5.8, 6.6, 5, a) d:m(0, -4.4, 5.2, 4.4, 1.6, 2.6, c) d:m(0, 3, .4, 3, 4, 2.6, a) d:m(0, 5.6, 1.4, 1.8, 2.4, 1.6, c) d:m(0, .6, -2.4, 3.4, 3, 2.6, c)
		for q = -1, 1, 2 do d:m(q * 1.7, -4.6, 7.6, 1.1, .4, 1.7, INK) d:m(q * 2.4, -4.6, 6.4, .9, .3, .7, PAL.roz) local r = d:at(q * .3, -.12, .4, 0, 1, 0, -q * (100 + sin(t * 14 + q) * 34)) r:m(0, 0, -3, 1.3, 1.3, 3, a) end
		for i = 0, 7 do local u = i * pi / 4 d:m(cos(u) * 3, sin(u) * 3 - 1, 12.4, 1.5, 1.5, .8, PAL.zloto) end -- aureola
	end
	return R.duszek(o, { prog = 1, hatch = false })
end
-- pociski: meteor duży i mały, płyta z grzbietu, jajo
local function kamien(k, s) return function(f)
	local o = R.model(f * 45, k)
	local b = o:at(0, 0, .5, 0, 1, f * 45) b:m(0, 0, -5, 9, 9, 10, PAL.latarnia) b:m(0, 0, -3.6, 11, 7, 7, PAL.mrokj) b:m(0, 0, -3.4, 7, 11, 6.6, PAL.mrokj) for q = -1, 1, 2 do b:m(q * 4.6, 1, -1, .6, 4, 1.4, PAL.czerj) b:m(1, q * 5.6, -2, 1.4, .5, 4, PAL.czerj) b:m(q * 2, 0, q * 5 - .4, 3, 2, .8, PAL.blyskj) end
	-- ogon ognia ciągnie się w górę
	for i = 0, s do local w = 8 - i * 1.4 o:m(sin(i * 2 + f) * 1.4, cos(i * 3 + f) * 1.4, 10 + i * 4.4, w, w, 5, i % 3 == 0 and PAL.czerj or i % 3 == 1 and PAL.czer or PAL.blyskj) end
	return R.duszek(o, { prog = .8 })
end end
Re.POC.r2met, Re.POC.r2metm = kamien(3.7, 3), kamien(1.6, 3)
function Re.POC.r2plyta(f) local o = R.model(f * 45, 2.6) local b = o:at(0, 0, .3, 0, 1, 90) b:m(0, 0, -2.4, 3.4, 1, 5, DC) b:m(0, 0, 2.4, 2, .9, 1.8, DUCH) b:m(0, 0, -3.8, 2, .9, 1.6, DUCH) b:m(0, -.6, -1.4, 1.4, .4, 3, DJ) return R.duszek(o, { prog = .6 }) end
function Re.POC.r2jajo(f)
	local o = R.model(45, 1.7) local b = o:at(0, 0, 0, 0, 1, 0, ({ 0, 7, 0, -7, 0, 9, 0, -9 })[f + 1])
	b:m(0, 0, 0, 5.6, 5.6, 1.4, PAP) b:m(0, 0, 1, 7, 7, 5, PAP) b:m(0, 0, 5.6, 5.4, 5.4, 2, PAP) b:m(0, 0, 7.4, 3.2, 3.2, 1.2, PAP) for i, q in { { -1.6, 2.4 }, { 1.4, 4.4 }, { .2, 1.6 } } do b:m(q[1], -3.5, q[2], 1.5, .4, 1.5, i == 2 and DUCH or DC) b:m(3.5, q[1], q[2] + .6, .4, 1.5, 1.5, DC) end
	return R.duszek(o, { prog = .5 })
end

-- ---------- liczby ----------
Re.T = { n = "T-WRECKS", pierw = "trex", hp = 13600, exp = 110, zl = { 190, 250 }, r = 2.1, wys = 5, pas = 8, prog = 32, hoj = 6, od = 30, odr = .01, panc = 35, zyw = 20, boss = true, dud = true, kol = { PAL.krem, PAL.papier, PAL.oslonac, PAL.oslona } }

-- ---------- ruch ----------
local ru = nil
function Re.RU(...) return ru(...) end
local ZAD = { { .62, 2, 28, 35 }, { .48, 2, 28, 35 }, { .48, 2, 28, 35 }, { 1.05, 2.8, 38, 47 } } -- żądło: po ilu sekundach, promień, siła; ostatnie spóźnione i wbija się na dobre
function Re.start(N, H)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, idz, sila, los, sypnij = N.obrot, N.idz, N.sila, N.los, N.sypnij
	local stan, koniec, ogl, brzeg, w2, losuj, gdzieKot, KOSC = H.stan, H.koniec, H.ogl, H.brzeg, H.w2, H.losuj, H.gdzieKot, H.KOSC
	local cD, ZAR, BL = R.u32(R.hx(DC)), { PAL.czer, PAL.czerj, PAL.blyskj, PAL.latarnia }, { DUCH, DJ, PAP }
	for k, f in Re.POC do Be[k] = f end
	local A = {}
	-- ogon nad głową dźga w miejsce, w którym zaraz będzie kotek
	function A.r2zadlo(w, dt, dx, dy, d, fa)
		local n = w.nrk or fa == 2 and 1 or 2
		local q = ZAD[n]
		if not w.bum then
			w.bum = true w.nrk = n w.rot = G.kat(dx, dy)
			local X, Y = gdzieKot(n == 4 and .3 or .15)
			local r = sqrt((X - w.x) ^ 2 + (Y - w.y) ^ 2)
			if r > 10 or r < 3 then X, Y = G.wolne(w2(w.x, w.y, w.rot, math.clamp(r, 3, 10))) end
			w.cx, w.cy = X, Y
			Be.strefa(X, Y, q[2], q[1], sila(w, q[3], q[4]), w, function(x, y) sypnij(x, y, 1.4, n == 4 and 22 or 9, n == 4 and KOSC or BL, 7) G.dzwiek(n == 4 and "wielkie" or "wbita", 1, n == 4 and 1 or .7) G.dzwiek("uderzenie", .7, 1.3) G.wstrzas(n == 4 and 6 or 2.5) end)
		end
		if w.t < q[1] * .6 then obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 300 * dt) end
		if w.t > q[1] + .16 then if n == 4 then stan(w, "r2wbity") else stan(w, "r2zadlo") w.nrk = n + 1 end end
	end
	function A.r2wbity(w, dt, dx, dy, d, fa) if g:NextNumber() < dt * 9 then sypnij(w.x, w.y, 1.6, 1, KOSC, 4) end if w.t > 1.5 then koniec(w, .3) end end -- żądło utknęło: chwila na bicie
	-- szczypce zamykają się z obu boków, a zaraz potem pysk gryzie środek
	function A.r2szczyp(w, dt, dx, dy, d, fa)
		if not w.bum then
			w.bum = true w.rot = G.kat(dx, dy)
			for q = -1, 1, 2 do Be.stozek(w.x, w.y, w.rot + q * 66, 46, 7, .7, sila(w, 27, 34), w, function(X, Y) local x, y = w2(X, Y, w.rot + q * 50, 5) sypnij(x, y, 1, 8, KOSC, 6) if q > 0 then G.dzwiek("drewno", 1, .8) G.dzwiek("rzmiecz", .6, .6) G.wstrzas(3) end end) end
			Be.pas(w.x, w.y, w.rot, 9, 2, 1.3, sila(w, 34, 42), w, function(X, Y) local x, y = w2(X, Y, w.rot, 6) sypnij(x, y, 1.4, 16, KOSC, 7) G.dzwiek("wielkie", .9, 1.2) G.wstrzas(6) end)
		end
		if w.t > 1.85 then koniec(w, .8) end
	end
	-- 66 milionów lat temu: wyje do nieba i ściąga meteory; największy zostawia dymiący krater
	function A.r2meteor(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		local n = 6 + fa * 3
		if not w.bum and w.t > .5 then
			w.bum = true G.dzwiek("chaos", 1, .5)
			local X, Y = gdzieKot(.3)
			table.insert(poc, { typ = "r2met", x = X, y = Y, z = 34, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = 2.3, spad = 34, kto = w })
			Be.strefa(X, Y, 6.6, 2.3, sila(w, 42, 52), w, function(x, y)
				sypnij(x, y, 5, 46, ZAR, 12) G.wstrzas(13) G.dzwiek("wybuch", 1, .6) G.dzwiek("wielkie", 1, .7) G.krag(x, y, 8, .5)
				Be.kaluza(x, y, 3.6, 5, { dmg = 10, ef = "ogien", kolor = R.u32(R.hx(PAL.czerj)), moc = w.mo })
			end)
		end
		if w.ile_ < n and w.t > .8 + w.ile_ * .19 then
			w.ile_ += 1
			local X, Y = G.wolne(w2(kot.x, kot.y, w.ile_ * 137 + los(-20, 20), los(3, 11)))
			table.insert(poc, { typ = "r2metm", x = X, y = Y, z = 20, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = 1, spad = 20, kto = w })
			Be.strefa(X, Y, 1.9, 1, sila(w, 24, 31), w, function(x, y) sypnij(x, y, 1.2, 8, ZAR, 7) G.dzwiek("uderzenie", .5, .8) G.wstrzas(2) end)
		end
		if w.t > 3.1 then koniec(w, .6) end
	end
	-- oddech z samych duchów toczy się od pyska coraz dalej; w drugiej połowie walki wraca tą samą drogą
	function A.r2oddech(w, dt, dx, dy, d, fa)
		if w.t < .3 then obrot(w, G.kat(dx, dy), 500 * dt)
		elseif not w.bum then
			w.bum = true
			for i = 0, (fa == 2 and 7 or 3) do
				local k = i < 4 and i or 7 - i
				Be.stozek(w.x, w.y, w.rot, 36, 4.4 + k * 4, .7 + i * .28 + (i > 3 and .35 or 0), sila(w, 27, 34), w, function(X, Y)
					for j = -2, 2 do local x, y = w2(X, Y, w.rot + j * 14, 2.6 + k * 4) sypnij(x, y, .9, 4, BL, 7) end G.dzwiek("zryw", .8, .5 + k * .1) if i % 4 == 0 then G.dzwiek("chaos", .5, 1.2) end G.wstrzas(2)
				end, { od = k * 4 + .4, kolor = cD })
			end
		end
		if w.t > (fa == 2 and 3.5 or 2.1) then koniec(w, .8) end
	end
	-- płyty z grzbietu rozlatują się na wszystkie strony i wracają jak bumerangi
	function A.r2plyty(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		if not w.cel then w.cel = true Be.strefa(w.x, w.y, 3.6, .7, sila(w, 20, 26), w, function(X, Y) sypnij(X, Y, 2, 14, BL, 7) end, cD) end
		if w.ile_ < fa and w.t > .7 + w.ile_ * .5 then
			w.ile_ += 1 w.bez = true
			local n = 8
			for i = 1, n do local k = w.rot + (i + w.ile_ * .5) * 360 / n local x, y = w2(w.x, w.y, k, 2.2) local u, v = G.kier(k) table.insert(poc, { typ = "r2plyta", x = x, y = y, z = .9, vx = u * 11, vy = v * 11, t = 0, dl = 2.7, r = 1, wraca = true, przez = true, dmg = sila(w, 23, 30), kto = w }) end
			G.dzwiek("rzut", 1, .7) G.dzwiek("rzmiecz", .7, .8) G.wstrzas(3)
		end
		if w.t > 2.9 + fa * .5 then w.bez = nil G.dzwiek("drewno", 1, 1.2) sypnij(w.x, w.y, 1.4, 10, BL) koniec(w, .5) end
	end
	-- zwija się w koło i toczy od ściany do ściany, za każdym razem prosto na kotka
	function A.r2zwija(w, dt, dx, dy, d, fa)
		if w.t < .55 then obrot(w, G.kat(dx, dy), 600 * dt)
		elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, brzeg(w.x, w.y, w.rot, 36) + 1, 2, .5, 0, w) end
		if w.t > 1.05 then local n = w.szcz stan(w, "r2turla") w.szcz = n w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("przewrot", 1, .6) end
	end
	function A.r2turla(w, dt, dx, dy, d, fa)
		local x, y = w.x, w.y
		local v = 19 + fa * 2
		G.rusz(w, w.sx * v * dt, w.sy * v * dt) w.faza += dt * v
		if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, .1, KOSC[g:NextInteger(1, 3)], 5) end
		if not w.traf and d < w.r + 1 then w.traf = true G.boli(sila(w, 36, 45), w.sx, w.sy, 20, w) end
		if w.t > .06 and abs(w.x - x) + abs(w.y - y) < v * dt * .4 or w.t > 2.4 then
			w.szcz = (w.szcz or 1) - 1
			G.wstrzas(8) G.dzwiek("wielkie", .9, .9) sypnij(w.x, w.y, 2, 18, KOSC, 8) H.kosci(w, 2)
			if w.szcz > 0 then stan(w, "r2zwija") w.t = .2 else ogl(w, 2.4) end
		end
	end
	-- znosi jaja: póki nie pękną, można odejść; z każdego wychodzi mały raptor
	local function jaja(w, n)
		for i = 1, n do
			local X, Y = G.wolne(w2(w.x, w.y, w.rot + 180 + (i - (n + 1) / 2) * 70, los(5, 7.5)))
			table.insert(poc, { typ = "r2jajo", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w })
			Be.strefa(X, Y, 1.6, .8, sila(w, 16, 21), w, function(x, y)
				sypnij(x, y, .8, 6, KOSC) G.dzwiek("uderzenie", .5, 1.6)
				table.insert(poc, { typ = "r2jajo", x = x, y = y, z = 0, t = 0, dl = 1.4, stoi = true, kto = w, fr = function(p) return p.t < .6 and 0 or floor(p.t * 16) % 8 end })
				Be.strefa(x, y, 1.2, 1.4, 0, w, function(a, b) sypnij(a, b, .8, 12, { PAP, DC, DUCH }, 6) G.dzwiek("rozbicie", .5, 1.2) if N.dzieci(w) < 4 then local v = N.przywolaj(w, 1, "raptorek") if v then v.x, v.y = a, b end end end, cD)
			end)
		end
		G.dzwiek("g_pop", 1, .7)
	end
	function A.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true G.dzwiek("wielkie", 1, .7) G.wstrzas(9) G.krag(w.x, w.y, 5, .5) end
		if w.t > .9 then stan(w, "r2jaja") end
	end
	function A.r2jaja(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .45 then w.bum = true jaja(w, 2 + fa) end
		if w.t > 1.2 then koniec(w, .3) end
	end
	function A.oglusz(w) if w.t > (w.odd or 1.4) then koniec(w, .3) end end
	ru = function(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = w.hp > w.mhp * .5 and 1 or 2
		if fa ~= (w.fazaB or 1) then w.fazaB = fa w.bez = nil stan(w, "ryczy") return end
		if A[w.stan] then A[w.stan](w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .6) - dt)
		obrot(w, G.kat(dx, dy), 260 * dt)
		if w.odp <= 0 then
			local jj = N.dzieci(w) < 2 and .8 or 0
			local n = d < 7 and losuj(w, { "r2zadlo", 4, "r2szczyp", 4, "r2oddech", 1.5, "r2plyty", 1.5, "r2meteor", 1.2, "r2zwija", 1.2, "r2jaja", jj })
				or losuj(w, { "r2zadlo", 2, "r2oddech", 3, "r2plyty", 1.5, "r2meteor", 2, "r2zwija", 3, "r2jaja", jj })
			stan(w, n) w.szcz = 2 + fa return
		end
		-- drepcze bokiem jak krab, cały czas przodem do kotka
		w.strT = (w.strT or 0) - dt if w.strT <= 0 then w.str, w.strT = g:NextInteger(0, 1) * 2 - 1, los(.8, 1.8) end
		local k, x, y = math.clamp((d - 5.4) * .7, -1, 2.5), dx / max(d, .1), dy / max(d, .1)
		w.stan = "idzie" idz(w, x * k - y * w.str, y * k + x * w.str, 4.6 + fa * .6, dt)
	end
end

-- ---------- który obrazek ----------
function Re.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if st == "r2kona" then local f = floor(t * 12) return duszek("R2kona" .. f, Re.kona, f) end
	local function koleczko(f) return duszek(`R2kolo{r}{f}`, Re.kolo, r * 22.5, f) end
	if st == "r2turla" then return koleczko(floor(w.faza * .42) % 12) elseif st == "r2zwija" and t > .3 then return koleczko(floor(t * t * 22) % 12) end
	local an, f, ile = "stoi", floor(czas * 4 + w.faza) % 4, 9
	local f2 = floor(czas * 7) % 2
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "r2sklad" then f, ile = 0, min(8, 1 + floor(t / .17))
	elseif st == "r2zadlo" then local p = ZAD[t > .7 and 4 or 2][1] - .1 if t < p then an, f = "zadlo", min(2, floor(t / .13)) else an, f = "zadlo", t < p + .06 and 3 or 4 end
	elseif st == "r2wbity" then an, f = "zadlo", 4 + floor(t * 9) % 2
	elseif st == "r2szczyp" then an, f = "szczyp", t < .62 and min(2, floor(t / .16)) or t < .7 and 3 or t < 1.3 and 4 or 5
	elseif st == "r2oddech" then an, f = "oddech", t < .85 and (t < .4 and 0 or 1) or 2 + f2
	elseif st == "r2plyty" then an, f = "plyty", floor(t * 16) % 2
	elseif st == "r2zwija" then an, f = "plyty", 1
	elseif st == "r2jaja" then an, f = "jaja", t < .45 and 0 or 1
	elseif st == "r2patrzy" then an, f = "patrzy", floor(t * 9) % 2
	elseif st == "ryczy" or st == "r2meteor" then an, f = "ryczy", f2
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`R2{an}{r}{f}{ile}{w.bez and 1 or 0}`, Re.wrak, r * 22.5, an, f, ile, w.bez)
end

-- ---------- sceny (opis pól: Scenka.luau) ----------
-- przemiana: stary szkielet rozsypuje się od głowy, sterta ściąga kości z całej sali i składa się byle jak
Re.PRZEM = { dl = 5.1, zm = 2.3, im = 3.75, pod = "assembled without instructions", f = function(w, t, N)
	local G, KOSC = N.G, N.KOSC
	w.x, w.y, w.z, w.rot = w.sx, w.sy, 0, 0
	if t < .6 then
		w.stan, w.skl = "ryczy", nil if N.raz("jek") then G.dzwiek("g_pteroR", 1.2, .5) G.wstrzas(5) end
	elseif t < 1.35 then
		local n = max(1, 7 - floor((t - .6) / .11))
		w.stan, w.an, w.fr, w.skl = "scena", "stoi", 0, n
		if N.raz("k" .. n) then G.dzwiek("drewno", .9, 1.3 - n * .08) G.wstrzas(2) N.pyl(w.x, w.y, 1.2, 9, KOSC, 6, .4 + n * .5) end
	elseif w.typ == "trex" then
		w.pod, w.bum, w.skl, w.stan = true, nil, nil, "stoi"
		local n = floor((t - 1.35) / .09)
		if N.raz("z" .. n) then
			local a = n * 2.4 table.insert(G.poc(), { wy = true, typ = n % 3 == 2 and "r2plyta" or "kosc", x = w.x, y = w.y, z = 1, X0 = w.x + cos(a) * 9, Y0 = w.y + sin(a) * 9, X = w.x, Y = w.y, t = 0, dl = .4 })
			G.dzwiek("osc", .8, .7 + n * .05) G.wstrzas(1 + n * .3)
		end
	elseif t < 3.7 then
		w.skl, w.stan, w.t = nil, "r2sklad", t - 2.3
		local n = min(8, 1 + floor((t - 2.3) / .17))
		if N.raz("s" .. n) then G.dzwiek("drewno", 1, .7 + n * .07) G.dzwiek("uderzenie", .5, .8 + n * .06) G.wstrzas(3) N.pyl(w.x, w.y, 2, 10, { PAP, DC, DUCH }, 7, .4 + n * .4) end
	else
		w.stan = "ryczy"
		if N.raz("ryk") then G.dzwiek("wielkie", 1, .6) G.dzwiek("g_smok", 1.3, 1) G.dzwiek("rozpad", 1, .6) G.wstrzas(14) for i = 1, 3 do G.krag(w.x, w.y, 3 + i * 2.2, .3 + i * .12) end N.pyl(w.x, w.y, 2.6, 46, { PAP, DC, DUCH, K }, 11) end
	end
end }
-- śmierć: patrzy w niebo, rośnie cień, a historia się powtarza; ze sterty ulatuje duszek
Re.SMIERC = { dl = 4, tempo = .3, f = function(w, t, N)
	local G = N.G
	w.rot += ((45 - w.rot + 180) % 360 - 180) * min(1, t * 4) w.x, w.y, w.z = w.sx, w.sy, 0
	if t < 1.2 then
		w.stan, w.t = "r2patrzy", t
		if N.raz("oho") then G.dzwiek("g_ptero", 1.1, 1.5) table.insert(G.poc(), { wy = true, typ = "r2met", x = w.x, y = w.y, z = 40, X0 = w.x, Y0 = w.y, X = w.x, Y = w.y, t = 0, dl = 1.2 * .3, spad = 40 }) end
		if t > .25 and N.raz("gwizd") then G.dzwiek("g_wiatr", 1.2, 1.8) end
		if N.raz("d" .. floor(t / .2)) then G.wstrzas(1 + t * 4) G.krag(w.x, w.y, 6.5 - t * 3, .12) end
	else
		w.stan, w.t = "r2kona", t - 1.2
		if N.raz("bum") then
			G.dzwiek("wybuch", 1.2, .5) G.dzwiek("wielkie", 1, .6) G.dzwiek("rozpad", 1, .5) G.wstrzas(16) for i = 1, 4 do G.krag(w.x, w.y, i * 2.6, .25 + i * .12) end
			N.pyl(w.x, w.y, 2.6, 50, { PAP, K, DC, DUCH }, 14, 1.4) N.pyl(w.x, w.y, 2.6, 36, { PAL.czer, PAL.czerj, PAL.blyskj, PAL.latarnia }, 12)
		end
		if t > 1.6 and N.raz("glowa") then G.dzwiek("drewno", 1, .7) G.wstrzas(4) end
		if t > 2.1 and N.raz("duch") then G.dzwiek("rzrozdzka", .9, 1.1) N.pyl(w.x, w.y, .8, 14, { DJ, DUCH, PAP }, 4, 1.4) end
		if t > 2.45 and N.raz("klap1") then G.dzwiek("osc", 1, .7) end if t > 2.95 and N.raz("klap2") then G.dzwiek("osc", 1, .6) end
		if t > 3 and N.raz("pa") then G.dzwiek("g_ptero", .5, 2) end
	end
end }
return Re
