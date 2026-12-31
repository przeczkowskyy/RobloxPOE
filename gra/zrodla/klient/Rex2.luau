--!native
--!optimize 2
-- Druga postać T-Rexa: T-WRECKS. Kości z całej sali złożyły się bez instrukcji: sześć nóg z żeber, szczypce z rogów, płyty na grzbiecie i ogon jak u skorpiona.
-- Tu jest jego wygląd, ataki, przemiana i śmierć. Dokłada go Muzeum.luau (H = narzędzia bossów z tamtego pliku).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Re = { POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt, deg = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.deg
local INK, PAP, K, DUCH, DJ, DC = PAL.tusz, PAL.papier, PAL.krem, PAL.oslona, PAL.oslonaj, PAL.oslonac
local KLAW = { PAL.czerj, PAL.blysk, PAL.zielj, PAL.niebj, PAL.fioletj } -- pięć żeber cymbałków i pięć pasów na podłodze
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
	gra = { bob = { .4, -.4, .4, -.4 }, tul = { -7, -3, -7, -3 }, szy = { -22, -12, -22, -12 }, gl = { -6, 2, 6, -2 }, szcz = { 20, 34, 20, 34 }, kw = 7.6, kd = 11, kr = 10, ok = { -78, -70, -78, -70 } }, -- 1 i 3: uderza lewa i prawa pałka
	grzech = { ok = { -40, -36, -40, -44 }, oc = { 10, 13, 10, 7 }, og = { -9, 0, 9, 0 }, bob = -1.4, tul = { 10, 11, 10, 9 }, szy = 12, gl = 6, szcz = { 30, 20, 30, 20 }, kw = 11, kd = 10 }, -- ogon w górze grzechocze
	chwiej = { bob = { -.6, .4, -.6, -1.4 }, tul = { -9, -5, -9, -12 }, szy = { 8, 2, 8, 12 }, gl = { 8, -6, -10, 4 }, szcz = { 14, 24, 14, 24 }, kw = { 14, 12, 14, 15 }, kd = { 9, 11, 9, 7 }, kr = { 30, 20, 30, 40 } }, -- bez ogona nie umie złapać równowagi
	oglusz = { bob = { -3.4, -3.2 }, tul = { 4, 5 }, szy = { 34, 38 }, gl = { 22, 12 }, szcz = { 26, 32 }, ok = { -96, -94 }, oc = { 7, 9 }, kw = { 13, 12 }, kd = { 9, 10 }, kr = 44 },
	patrzy = { bob = { 1, .4 }, tul = { -12, -10 }, szy = { -30, -26 }, gl = { -40, -34 }, szcz = { 36, 44 }, kw = { 14, 13 }, kd = { 7, 8 }, kr = { 44, 36 }, ok = -94, oc = 12 },
}
-- an: stoi 4, idzie 8, dalej pozy; ile = ile części już jest na miejscu (1 nogi, 2 grzbiet, 3 żebra, 4 ogon, 5 szczypce, 6 szyja, 7 płyty, 8 czaszka); bezo = ogon odpełzł
function Re.wrak(rot, an, f, ile, bezo)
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
	if ile >= 7 then for i = 0, 4 do local h = ({ 3.6, 5.4, 6.4, 5.4, 3.8 })[i + 1] local p = b:at((i % 2 - .5) * .1, .56 - i * .25, .18, 0, 1, 0, (i % 2 * 2 - 1) * 12) p:m(0, 0, 0, 1.1, 2.8, h, DC) p:m(0, 0, h, 1, 1.4, 1.5, DUCH) end end
	if bezo then b:m(0, 7.6, -.2, 2.2, 1, 2.2, DUCH) b:m(0, 8.2, .3, 1.3, .8, 1.2, DJ)
	elseif ile >= 4 then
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
		if an == "gra" then local l = c:at(0, -.3, .1, q * 14, 1, f == 2 + q and -22 or 34) l:m(0, -3.4, 0, .9, 8, .9, PAL.sylw) l:m(0, -7.4, -1, 2.9, 2.9, 2.9, PAP) l:m(0, -7.4, 1.9, 1.9, 1.9, .5, DUCH) end
	end end
	-- własne żebra wyjęte na wierzch i ułożone jak cymbałki, w barwach pasów na podłodze
	if an == "gra" then
		for e = -1, 1, 2 do m:m(0, -16.6 + e * 2.4, 2.4, 18, 1, 1.2, PAL.sylw) for q = -1, 1, 2 do m:m(q * 8, -16.6 + e * 2.4, 0, 1.2, 1.2, 2.6, K) end end
		for i = 1, 5 do local x, l = (i - 3) * 3.5, 9.6 - i * .9 m:m(x, -16.6, 3.6, 2.7, l, 1.2, KLAW[i]) for e = -1, 1, 2 do m:m(x, -16.6 + e * l / 2, 3.4, 3.1, 1.3, 1.6, PAP) end end
	end
	if ile >= 6 then
		local k = 30 + P.szy
		local n = b:at(0, -.54, .02, 0, 1, k)
		for i = 0, 3 do n:m(0, 0, 0, 2.8 - i * .2, 2.8 - i * .2, 2.9, i % 2 == 0 and K or PAP) n:m(0, 1.6, .8, .9, 1.1, 1.3, DC) n = n:at(0, 0, .26, 0, 1, -8) end
		if ile >= 8 then czaszka(n:at(0, -.02, .02, 0, 1.12, P.gl - k + 32 - P.tul), P.szcz) end
	end
	return R.duszek(m, { prog = 1.15, hatch = true })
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
-- pociski: meteor (ten ze sceny śmierci i olbrzym z ataku), płyta z grzbietu (w przemianie), krater, klawisz, żebra z podłogi i wąż z kręgów
local function kamien(k, s) return function(f)
	local o = R.model(f * 45, k)
	local b = o:at(0, 0, .5, 0, 1, f * 45) b:m(0, 0, -5, 9, 9, 10, PAL.latarnia) b:m(0, 0, -3.6, 11, 7, 7, PAL.mrokj) b:m(0, 0, -3.4, 7, 11, 6.6, PAL.mrokj) for q = -1, 1, 2 do b:m(q * 4.6, 1, -1, .6, 4, 1.4, PAL.czerj) b:m(1, q * 5.6, -2, 1.4, .5, 4, PAL.czerj) b:m(q * 2, 0, q * 5 - .4, 3, 2, .8, PAL.blyskj) end
	-- ogon ognia ciągnie się w górę
	for i = 0, s do local w = 8 - i * 1.4 o:m(sin(i * 2 + f) * 1.4, cos(i * 3 + f) * 1.4, 10 + i * 4.4, w, w, 5, i % 3 == 0 and PAL.czerj or i % 3 == 1 and PAL.czer or PAL.blyskj) end
	return R.duszek(o, { prog = .8 })
end end
Re.POC.r2met = kamien(3.7, 3)
function Re.POC.r2wielki(f)
	local o = R.model(45, 1) local a = f % 4
	local b = o:at(0, 0, 3.1, a * 9)
	b:m(0, 0, -31, 34, 34, 8, PAL.czerj) b:m(0, 0, -26, 50, 50, 50, PAL.latarnia) b:m(0, 0, -20, 64, 38, 38, PAL.mrokj) b:m(0, 0, -20, 38, 64, 38, PAL.mrokj) b:m(0, 0, -14, 58, 58, 24, PAL.mrokj)
	for q = -1, 1, 2 do for i, k in { { -13, -12, 9, 7 }, { 8, -2, 12, 9 }, { -6, 8, 7, 6 }, { 15, -18, 6, 5 } } do b:m(k[1], q * 32, k[2], k[3], 1.6, k[4], i % 2 == 0 and PAL.blyskj or PAL.czerj) b:m(q * 32, k[1], k[2], 1.6, k[3], k[4], i % 2 == 0 and PAL.czerj or PAL.blyskj) end end
	-- płomienie liżą boki i ciągną się w górę
	for i = 0, 7 do local u = i * pi / 4 + a * .3 local h = 26 + (i * 3 + a) % 4 * 9 b:m(cos(u) * 27, sin(u) * 27, 2, 15, 15, h, ({ PAL.czer, PAL.czerj, PAL.blyskj })[(i + a) % 3 + 1]) end
	for i = 0, 2 do local w = 40 - i * 11 b:m(sin(i * 2 + a) * 5, cos(i * 3 + a) * 5, 24 + i * 17, w, w, 18, i % 2 == 0 and PAL.czerj or PAL.blyskj) end
	return R.duszek(o, { prog = .9 })
end
-- cień olbrzyma: ciemna plama na podłodze, z każdą klatką szersza
function Re.POC.r2cien(f)
	local o, r = R.model(0, 1), 12 + f * 6.4
	for y = -floor(r / 6), floor(r / 6) do local w = sqrt(max(0, r * r - (y * 6) ^ 2)) if w > 3 then o:m(0, y * 6, 0, floor(w / 6 + .5) * 12, 6, .3, abs(y * 6) > r * .72 and PAL.mrokc or PAL.tusz) end end
	return R.duszek(o, { prog = 9, cien = false })
end
-- krater: wał z gruzu, w środku wbity, jeszcze czerwony kamień i słup dymu
function Re.POC.r2krater(f)
	local o = R.model(45, 1)
	for i = 0, 19 do local a = i * pi / 10 local r, h = 38 + i * 7 % 5, 3 + i * 5 % 7 o:at(cos(a) * r * .1, sin(a) * r * .1, 0, deg(a) + i * 13):m(0, 0, 0, 12, 10, h, i % 3 == 0 and PAL.skala or i % 3 == 1 and PAL.kanalj or PAL.gzyms) end
	for i = 0, 9 do local a = i * pi / 5 + .2 o:m(cos(a) * 27, sin(a) * 27, 0, 15, 15, 1, i % 2 == 0 and PAL.mrokj or PAL.latarnia) end
	local k = o:at(0, 0, 0, 20, 1, 12) k:m(0, 0, -4, 26, 24, 15, PAL.latarnia) k:m(0, 0, -2, 31, 17, 10, PAL.mrokj) for q = -1, 1, 2 do k:m(q * 6, -12.4, 3, 8, 1, 2, PAL.czerj) k:m(q * 13.4, 3, 2, 1, 7, 2.4, PAL.czerj) k:m(q * 4, q * 5, 10.8, 9, 4, .8, f % 2 == 0 and PAL.blyskj or PAL.czerj) end
	for i = 0, 4 do local e = ((i + f / 6) / 5) % 1 local w = 9 + sin(e * pi) * 9 - e * 4 o:m(sin(i * 2.4 + e * 4) * (3 + e * 8), cos(i * 1.7 + e * 3) * (3 + e * 8), 14 + e * 62, w, w, w * .8, i % 3 == 0 and PAL.skala or i % 3 == 1 and PAL.szaryj or PAL.kanalj) end
	return R.duszek(o, { prog = 1.2, hatch = false })
end
-- klawisz cymbałków: wielkie żebro leżące wzdłuż pasa. f = strona * 15 + numer * 3 + stan (0 czeka, 1 gra, 2 już uderzył: pęknięty i szary, czyli bezpieczny)
function Re.POC.r2klaw(f)
	local i, s = f // 3 % 5, f % 3
	local o, l, c = R.model(f // 15 * 90, 1), 88 - i * 7, KLAW[i + 1]
	if s == 2 then
		for q = -1, 1, 2 do local b = o:at(q * .1, q * l * .026, 0, q * 5) b:m(0, 0, 0, 17, l * .46, 1.4, PAL.szaryj) b:m(0, q * l * .24, 0, 23, 9, 2, PAL.skalaj) end
	else
		local z = s * 5
		o:m(0, 0, z, 20, l, 3, PAP) o:m(0, 0, z + 3, 13, l * .82, s == 1 and 2.4 or 1, c)
		for q = -1, 1, 2 do for e = -1, 1, 2 do o:m(e * 7, q * l * .5, z, 13, 12, 4, K) end o:m(0, q * l * .36, z + 3, 4, 4, s == 1 and 3.6 or 2.2, INK) end
		if s == 1 then for q = -2, 2 do o:m(q * 4, q * 11, 14 + abs(q) * 3, 4, 4, 5, q % 2 == 0 and DJ or c) end end
	end
	return R.duszek(o, { prog = .7, hatch = s ~= 1 })
end
-- żebra wyskakują z podłogi jak zamykająca się klatka; f = strona * 4 + klatka
function Re.POC.r2zeb(f)
	local o, h = R.model(f // 4 * 90, 1), ({ 12, 26, 24, 9 })[f % 4 + 1]
	for y = -1, 1 do for q = -1, 1, 2 do local b = o:at(q * 1.5, y * 1.2, 0, 0, 1, 0, -q * (h > 20 and 8 or -14)) b:m(0, 0, -2, 5, 5, h, y == 0 and PAP or K) if h > 20 then b:at(0, 0, h * .1 - .3, 0, 1, 0, -q * 42):m(0, 0, 0, 4, 4, 11, y == 0 and K or PAP) end end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- wąż z kręgów: głowa to maczuga z żądłem zamiast języka, reszta to kręgi z kolcami
function Re.POC.r2wgl(f)
	local o = R.model(f * 45, 3)
	o:m(0, 0, .3, 4.2, 4.4, 3, K) o:m(0, .8, 3.2, 3, 2.8, .8, PAP) o:m(0, -3.2, .6, 1.9, 3, 1.6, DUCH) o:m(0, -5.4, .9, .9, 2.2, .9, DJ)
	for q = -1, 1, 2 do o:at(q * .18, .02, .16, q * 24, 1, 0, q * 66):m(0, 0, 0, 1.2, 1.2, 4, PAP) o:m(q * 1.4, -2.2, 1.8, 1.2, .5, 1.2, INK) o:m(q * 1.4, -2.4, 2, .6, .3, .7, DUCH) o:at(q * .08, .1, .34, 0, 1, -24, q * 20):m(0, 0, 0, 1, 1, 2.6, PAP) end
	return R.duszek(o, { prog = 1, hatch = true })
end
function Re.POC.r2wkr(f)
	local o, j = R.model(f % 8 * 45, 3), f > 7
	local k = j and .84 or 1
	o:m(0, 0, .2, 3 * k, 3.1, 2.5 * k, j and K or PAP) o:m(0, .2, 2.4 * k, 1, 1.7, 1.7, DC) for q = -1, 1, 2 do o:m(q * 2 * k, .3, .5, 1.7, 1, 1, j and PAP or K) end o:m(0, -1.4, .8, 1.6, .6, 1.3, DUCH)
	return R.duszek(o, { prog = .9, hatch = true })
end
function Re.POC.r2plyta(f) local o = R.model(f * 45, 2.6) local b = o:at(0, 0, .3, 0, 1, 90) b:m(0, 0, -2.4, 3.4, 1, 5, DC) b:m(0, 0, 2.4, 2, .9, 1.8, DUCH) b:m(0, 0, -3.8, 2, .9, 1.6, DUCH) b:m(0, -.6, -1.4, 1.4, .4, 3, DJ) return R.duszek(o, { prog = .6 }) end
-- Klatki pocisków. Gość dostaje z sieci samo miejsce, czas i liczby, dlatego klatkę każdy liczy u siebie: klawisz niesie w vx numer, w vy chwilę nuty, w r chwilę uderzenia, a w X stronę.
local POCF = {
	r2wielki = function(p) return floor(p.t * 12) % 4 end, r2cien = function(p) return min(7, floor(p.t / p.dl * 8)) end, r2krater = function(p) p.z = -max(0, p.t - p.dl + .7) * 2 - .1 return floor(p.t * 7) % 6 end,
	r2klaw = function(p) return floor((p.X or 0) + .5) * 15 + floor(p.vx + .5) * 3 - 3 + (p.t > p.r and 2 or p.t > p.vy and p.t < p.vy + .3 and 1 or 0) end,
	r2zeb = function(p) return floor((p.X or 0) + .5) * 4 + min(3, floor(p.t / .1)) end,
	r2wgl = function(p) return floor(deg(math.atan2(p.vx, -p.vy)) / 45 + .5) % 8 end,
}
POCF.r2wkr = function(p) return POCF.r2wgl(p) + floor(p.X + .5) % 2 * 8 end
local TAKT, WSTEP, ODDECH = { .5, .37 }, .5, { .6, .45 } -- cymbałki: co ile sekund nuta w obu częściach walki, cisza przed melodią i między melodią a ciosami

-- ---------- liczby ----------
Re.T = { n = "T-WRECKS", pierw = "trex", hp = 21000, exp = 110, zl = { 190, 250 }, r = 2.1, wys = 5, pas = 8, prog = 32, hoj = 6, od = 30, odr = .01, panc = 35, zyw = 20, boss = true, dud = true, kol = { PAL.krem, PAL.papier, PAL.oslonac, PAL.oslona } }

-- ---------- ruch ----------
local ru = nil
function Re.RU(...) return ru(...) end
local ZAD = { { .62, 2, 28, 35 }, { .48, 2, 28, 35 }, { .48, 2, 28, 35 }, { 1.05, 2.8, 38, 47 } } -- żądło: po ilu sekundach, promień, siła; ostatnie spóźnione i wbija się na dobre
function Re.start(N, H)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, idz, sila, los, sypnij = N.obrot, N.idz, N.sila, N.los, N.sypnij
	local stan, koniec, ogl, brzeg, w2, losuj, gdzieKot, KOSC = H.stan, H.koniec, H.ogl, H.brzeg, H.w2, H.losuj, H.gdzieKot, H.KOSC
	local cD, ZAR, BL = R.u32(R.hx(DC)), { PAL.czer, PAL.czerj, PAL.blyskj, PAL.latarnia }, { DUCH, DJ, PAP }
	local NUTY, cKL = { 1.1, 1.3, 1.5, 1.75, 2.05 }, {} -- wysokość dźwięku i barwa pasa dla każdego żebra
	for i, c in KLAW do cKL[i] = R.u32(R.hx(c)) end
	Re.poc = poc
	for k, f in Re.POC do Be[k] = f end
	local A = {}
	-- ogon nad głową dźga w miejsce, w którym zaraz będzie kotek
	function A.r2zadlo(w, dt, dx, dy, d, fa)
		local n = w.nrk or fa == 2 and 1 or 2
		local q = ZAD[n]
		if not w.bum then
			w.bum = true w.nrk = n w.rot = G.cel(w, dx, dy)
			local X, Y = gdzieKot(w, n == 4 and .55 or .3)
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
			w.bum = true w.rot = G.cel(w, dx, dy)
			for q = -1, 1, 2 do Be.stozek(w.x, w.y, w.rot + q * 66, 46, 7, .7, sila(w, 27, 34), w, function(X, Y) local x, y = w2(X, Y, w.rot + q * 50, 5) sypnij(x, y, 1, 8, KOSC, 6) if q > 0 then G.dzwiek("drewno", 1, .8) G.dzwiek("rzmiecz", .6, .6) G.wstrzas(3) end end) end
			Be.pas(w.x, w.y, w.rot, 9, 2, 1.3, sila(w, 34, 42), w, function(X, Y) local x, y = w2(X, Y, w.rot, 6) sypnij(x, y, 1.4, 16, KOSC, 7) G.dzwiek("wielkie", .9, 1.2) G.wstrzas(6) end)
		end
		if w.t > 1.85 then koniec(w, .8) end
	end
	-- 66 milionów lat temu: wyje do nieba i ściąga jeden olbrzymi meteor. Cień rośnie przez kilka sekund, a po uderzeniu zostaje dymiący krater
	function A.r2meteor(w, dt, dx, dy, d, fa)
		local dl = fa == 2 and 2.8 or 3.4
		if not w.bum and w.t > .5 then
			w.bum = true w.wielki = G.czas() + dl G.dzwiek("chaos", 1, .5)
			local X, Y = gdzieKot(w, .6)
			table.insert(poc, { typ = "r2cien", x = X, y = Y, z = -.02, t = 0, dl = dl, stoi = true, kto = w })
			table.insert(poc, { typ = "r2wielki", x = X, y = Y, z = 46, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = dl, spad = 46, kto = w })
			Be.strefa(X, Y, 8.4, dl, sila(w, 42, 52), w, function(x, y)
				sypnij(x, y, 6, 60, ZAR, 13) sypnij(x, y, 4, 24, { PAL.skala, PAL.kanalj }, 10) G.wstrzas(14) G.dzwiek("wybuch", 1.2, .5) G.dzwiek("wielkie", 1, .6) for i = 1, 3 do G.krag(x, y, 4 + i * 2.6, .3 + i * .12) end
				table.insert(poc, { typ = "r2krater", x = x, y = y, z = -.1, t = 0, dl = 7.5, stoi = true, kto = w })
				Be.kaluza(x, y, 3.8, 6.5, { dmg = 10, ef = "ogien", kolor = R.u32(R.hx(PAL.czerj)), moc = w.mo })
				if fa == 2 then Be.fala(x, y, 8, 17, 11, sila(w, 22, 28), w) end -- w drugiej części po uderzeniu biegnie jeszcze pierścień: trzeba go przeturlać
			end)
		end
		if fa == 2 and w.t > 1.7 or w.bum and G.czas() > w.wielki + .5 then koniec(w, fa == 2 and .2 or .6) end
	end
	-- oddech z samych duchów toczy się od pyska coraz dalej; w drugiej połowie walki wraca tą samą drogą
	function A.r2oddech(w, dt, dx, dy, d, fa)
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt)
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
	-- gra na własnych żebrach: pięć pasów od ściany do ściany zapala się w rytm melodii, a potem uderza w tej samej kolejności, dwa razy szybciej. Bezpieczny jest pas, który już uderzył
	function A.r2ksylo(w, dt, dx, dy, d, fa)
		local T, S = TAKT[fa], 2.3
		local cios = WSTEP + 5 * T + ODDECH[fa]
		if not w.bum then
			w.bum, w.ile_ = true, 0
			local X, Y, os = w.x + dx, w.y + dy, abs(dx) > abs(dy) and 1 or 0
			local a, c = os * 90, os * 90 + 90 -- wzdłuż pasów i w poprzek
			w.rot = G.cel(w, dx, dy)
			-- wszystkie pięć pasów musi się zmieścić przed ścianą
			local p, q = brzeg(X, Y, c, 11), brzeg(X, Y, c + 180, 11)
			X, Y = w2(X, Y, c, p < 11 and p - 11 or q < 11 and 11 - q or 0)
			local l, od, za = { 1, 2, 3, 4, 5 }, brzeg(X, Y, c + 180, 30) + 1, brzeg(X, Y, c, 30) + 1
			for i = 5, 2, -1 do local j = g:NextInteger(1, i) l[i], l[j] = l[j], l[i] end
			w.mel = { l = l, a = a, os = os, od = G.czas() }
			for j, i in l do
				-- skrajne pasy sięgają aż do ścian: melodii nie da się obejść bokiem
				local s, e = i == 1 and -max(od, 5 * S) or (i * 2 - 7) * S, i == 5 and max(za, 5 * S) or (i * 2 - 5) * S
				local kx, ky = w2(X, Y, c, (i - 3) * 2 * S)
				local t, b = brzeg(kx, ky, a + 180, 26) + 1, brzeg(kx, ky, a, 26) + 1
				local x, y = w2(X, Y, c, (s + e) / 2) x, y = w2(x, y, a + 180, t)
				w.mel[i] = { x = x, y = y, ro = t + b, sz = (e - s) / 2, kx = kx, ky = ky }
				table.insert(poc, { typ = "r2klaw", x = kx, y = ky, z = -.12, vx = i, vy = WSTEP + (j - 1) * T, r = cios + (j - 1) * T / 2, X = os, t = 0, dl = cios + 2 * T + .5, stoi = true, kto = w })
			end
		end
		w.t = G.czas() - w.mel.od -- melodia trzyma rytm klawiszy także wtedy, gdy bossa coś spowolni
		if w.ile_ < 5 and w.t >= WSTEP + w.ile_ * T then
			local j = w.ile_ + 1 w.ile_ = j
			local i, a, os = w.mel.l[j], w.mel.a, w.mel.os
			local q = w.mel[i]
			G.dzwiek("drewno", 1, NUTY[i]) G.dzwiek("osc", 1, NUTY[i])
			local za = cios + (j - 1) * T / 2 - w.t
			if za > .2 then Be.pas(q.x, q.y, a, q.ro, q.sz, za, sila(w, 27, 34), w, function()
				for k = -2, 2 do local x, y = w2(q.kx, q.ky, a, k * 5) if not G.wysokie(x, y) then sypnij(x, y, 1.2, 4, { KLAW[i], PAP, K }, 7) table.insert(poc, { typ = "r2zeb", x = x, y = y, z = 0, X = os, t = 0, dl = .4, stoi = true, kto = w }) end end
				G.dzwiek("drewno", 1.1, NUTY[i] * .8) G.dzwiek("uderzenie", .7, NUTY[i]) G.wstrzas(3)
			end, { kolor = cKL[i] }) end
		end
		if w.t > cios + 2 * T + .5 then local n = (w.nrk or 1) + 1 if n <= fa then stan(w, "r2ksylo") w.nrk = n else koniec(w, .9) end end -- w drugiej części gra od razu drugą melodię
	end
	-- grzechocze ogonem, a ten odpina się i pełza za kotkiem jak wąż z kręgów; po kilku sekundach wraca na miejsce. Bez ogona boss nie dźga, a w pierwszej części walki tylko się chwieje
	function A.r2waz(w, dt, dx, dy, d, fa)
		local x, y = w2(w.x, w.y, w.rot + 180, 3.4)
		if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) x, y = w2(w.x, w.y, w.rot + 180, 3.4) Be.strefa(x, y, 2, .85, sila(w, 20, 26), w, function(X, Y) sypnij(X, Y, 1.4, 14, BL, 6) G.dzwiek("wbita", 1, .7) G.wstrzas(4) end) end
		if not w.ile_ and w.t > .85 then
			w.ile_, w.bez = 1, true
			local v, dl = fa == 2 and 8.4 or 7.2, fa == 2 and 10 or 8.4
			local u, q = G.kier(w.rot + 180 + (g:NextInteger(0, 1) * 2 - 1) * 60)
			table.insert(poc, { typ = "r2wgl", x = x, y = y, z = 0, vx = u * v, vy = q * v, t = 0, dl = dl, r = 1.1, goni = fa == 2 and 135 or 115, wraca = true, przez = true, dmg = sila(w, 26, 33), kto = w })
			for i = 1, fa == 2 and 13 or 10 do table.insert(poc, { typ = "r2wkr", x = x, y = y, z = 0, vx = 0, vy = 0, X = i, t = 0, dl = dl + 1, r = .9, wraca = true, przez = true, dmg = sila(w, 18, 24), kto = w }) end
			G.dzwiek("g_grzechot", 1.2, 1) G.dzwiek("g_syk", 1, .8)
		end
		if w.ile_ and (fa == 2 and w.t > 1.6 or not w.bez or w.t > 9) then koniec(w, fa == 2 and .2 or .8) end
	end
	function A.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true G.dzwiek("wielkie", 1, .7) G.wstrzas(9) G.krag(w.x, w.y, 5, .5) end
		if w.t > .9 then stan(w, "r2meteor") end
	end
	function A.oglusz(w) if w.t > (w.odd or 1.4) then koniec(w, .3) end end
	ru = function(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = w.hp > w.mhp * .5 and 1 or 2
		if fa ~= (w.fazaB or 1) then w.fazaB = fa w.bez = nil stan(w, "ryczy") return end
		-- wąż wrócił: ogon wskakuje na miejsce
		if w.bez then
			local jest = false for _, p in poc do if p.typ == "r2wgl" and p.kto == w then jest = true break end end
			if not jest then w.bez = nil G.dzwiek("drewno", 1, 1.2) G.dzwiek("osc", 1, .8) sypnij(w.x, w.y, 1.6, 12, BL) end
		end
		if A[w.stan] then A[w.stan](w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .6) - dt)
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.odp <= 0 then
			-- póki pełza ogon albo spada olbrzym, zostają tylko proste ciosy
			local zaj = (w.wielki or 0) > G.czas()
			local n = w.bez and losuj(w, { "r2szczyp", 3, "r2oddech", 2 }) or zaj and losuj(w, { "r2zadlo", 4, "r2szczyp", 2 })
				or d < 7.5 and losuj(w, { "r2zadlo", 5, "r2szczyp", 2.2, "r2oddech", 1.3, "r2ksylo", 2, "r2waz", 1.7, "r2meteor", 1.3 })
				or losuj(w, { "r2zadlo", 4, "r2oddech", 2.4, "r2ksylo", 1.8, "r2waz", 2.2, "r2meteor", 1.6 })
			stan(w, n) return
		end
		-- drepcze bokiem jak krab, cały czas przodem do kotka
		w.strT = (w.strT or 0) - dt if w.strT <= 0 then w.str, w.strT = g:NextInteger(0, 1) * 2 - 1, los(.8, 1.8) end
		local k, x, y = math.clamp((d - 5.4) * .7, -1, 2.5), dx / max(d, .1), dy / max(d, .1)
		w.stan = "idzie" idz(w, x * k - y * w.str, y * k + x * w.str, 4.6 + fa * .6, dt)
	end
end

-- ---------- który obrazek ----------
-- ciało węża idzie po śladzie głowy, u każdego gracza po jego własnym; klatki pocisków też liczy się tutaj
local function pociski(w)
	local gl = nil
	for _, p in Re.poc do local f = POCF[p.typ] if f then p.fr = f if p.typ == "r2wgl" then gl = p end end end
	if gl and gl.t > 1 and (not w.bez or w.hp <= 0) then gl.dl = 0 end
	if gl and gl.t > gl.dl * .45 then gl.goni = nil end -- wraca prosto, już nie goni
	local s = gl and (gl.sl or { gl.x, gl.y })
	if gl then
		gl.sl = s
		if (gl.x - s[1]) ^ 2 + (gl.y - s[2]) ^ 2 > .04 then table.insert(s, 1, gl.y) table.insert(s, 1, gl.x) if #s > 160 then s[#s] = nil s[#s] = nil end end
	end
	for _, p in Re.poc do if p.typ == "r2wkr" then
		if not gl then p.dl = 0 continue end
		-- krąg nr X leży tyle klocków śladu za głową
		local ile, x, y, i = p.X * .98 + .3, gl.x, gl.y, 1
		while s[i] do
			local a, b = s[i] - x, s[i + 1] - y
			local l = sqrt(a * a + b * b)
			if l > .001 then p.vx, p.vy = -a / l, -b / l end
			if l >= ile then x += a / l * ile y += b / l * ile break end
			ile -= l x, y = s[i], s[i + 1] i += 2
		end
		local q = sin(p.X * 1.1 - gl.t * 9) * .34 -- wije się na boki
		p.x, p.y = x - p.vy * q, y + p.vx * q
	end end
end
function Re.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	pociski(w)
	if st == "r2kona" then local f = floor(t * 12) return duszek("R2kona" .. f, Re.kona, f) end
	local an, f, ile = "stoi", floor(czas * 4 + w.faza) % 4, 9
	local f2 = floor(czas * 7) % 2
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "r2sklad" then f, ile = 0, min(8, 1 + floor(t / .17))
	elseif st == "r2zadlo" then local p = ZAD[t > .7 and 4 or 2][1] - .1 if t < p then an, f = "zadlo", min(2, floor(t / .13)) else an, f = "zadlo", t < p + .06 and 3 or 4 end
	elseif st == "r2wbity" then an, f = "zadlo", 4 + floor(t * 9) % 2
	elseif st == "r2szczyp" then an, f = "szczyp", t < .62 and min(2, floor(t / .16)) or t < .7 and 3 or t < 1.3 and 4 or 5
	elseif st == "r2oddech" then an, f = "oddech", t < .85 and (t < .4 and 0 or 1) or 2 + f2
	elseif st == "r2ksylo" then
		-- pałki biją w żebra dokładnie w rytm nut, a potem w rytm ciosów
		local fa = w.fazaB == 2 and 2 or 1
		local T, u = TAKT[fa], t - WSTEP
		if u > 5 * T then T, u = T / 2, u - 5 * T - ODDECH[fa] end
		local n = floor(u / T) r -= r % 2
		an, f = "gra", (n % 2) * 2 + (u >= 0 and n < 5 and u - n * T < .13 and 1 or 0)
	elseif st == "r2waz" then r -= r % 2 if t < .85 then an, f = "grzech", floor(t * 18) % 4 else an, f = "chwiej", floor(t * 6) % 4 end
	elseif st == "r2patrzy" then an, f = "patrzy", floor(t * 9) % 2
	elseif st == "ryczy" or st == "r2meteor" then an, f = "ryczy", f2
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`R2{an}{r}{f}{ile}{w.bez and 1 or 0}`, Re.wrak, r * 22.5, an, f, ile, w.bez)
end
-- co policzyć zawczasu, gdy kotek wchodzi do sali: pozy do gry, węża i pociski, bo te pojawiają się nagle i wszystkie naraz
function Re.zadania(l, duszek)
	local function poc_(n, ile) for f = 0, ile - 1 do table.insert(l, function() duszek("be" .. n .. f, Re.POC[n], f) end) end end
	poc_("r2klaw", 30) poc_("r2zeb", 8) poc_("r2wgl", 8) poc_("r2wkr", 16) poc_("r2cien", 8) poc_("r2wielki", 4) poc_("r2krater", 6)
	for r = 0, 14, 2 do for f = 0, 3 do
		table.insert(l, function() duszek(`R2gra{r}{f}90`, Re.wrak, r * 22.5, "gra", f, 9) end) table.insert(l, function() duszek(`R2grzech{r}{f}90`, Re.wrak, r * 22.5, "grzech", f, 9) end) table.insert(l, function() duszek(`R2chwiej{r}{f}91`, Re.wrak, r * 22.5, "chwiej", f, 9, true) end)
	end end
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
