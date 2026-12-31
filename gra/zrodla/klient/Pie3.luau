--!native
--!optimize 2
-- Piekło 3: lodowe dno (THE FROZEN PIT). Ogrzewanie wysiadło dawno temu i nikt go nie naprawił: wszystko, co kiedyś tu wrzucono, dalej stoi w lodzie.
-- Tu są: wygląd i zachowanie potworów krainy i krajobraz trzeciego poziomu (legowisko przy zamarzniętym kominku). KRAMPURR mieszka w Pie3b.luau, rzeczy krainy i koty z zadaniami w Pie3c.luau, głosy w Pie3g.luau, lodowisko w Pie3p1.luau, jezioro w Pie3p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Bo = require(script.Parent.Pie3b)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SN, SNC, SNJ, LO, LOC, LOJ, LOK = PAL.i3sni, PAL.i3snic, PAL.i3snij, PAL.i3lod, PAL.i3lodc, PAL.i3lodj, PAL.i3lodk
local GL, GLC, GLJ, WD, WDJ = PAL.i3gle, PAL.i3glec, PAL.i3glej, PAL.i3wod, PAL.i3wodj
local ZO, ZOJ, ZF, ZFJ = PAL.i3zor, PAL.i3zorj, PAL.i3zof, PAL.i3zofj
local DR, DRC, DRJ, CZ, CZC, CZJ, ZL, ZLC = PAL.i3drz, PAL.i3drzc, PAL.i3drzj, PAL.i3czer, PAL.i3czec, PAL.i3czej, PAL.i3zlo, PAL.i3zloc
local GR, GRJ, RO, CH, CHC, CHJ, ME, MEJ, KO = PAL.i3gra, PAL.i3graj, PAL.i3roz, PAL.i3cho, PAL.i3choc, PAL.i3choj, PAL.i3met, PAL.i3metj, PAL.i3kos
L.N, L.MO, L.MAPA, L.WAGA = "THE FROZEN PIT", 8.8, "i3glec", { 9.5, 4.8 }

-- ---------- krajobraz ----------
L.LOSUJ = { gr = { r = 5, p = 4, b = 3, o = 3, s = 3, e = 2, f = 3, g = 3, d = 4 }, ile = 35, N = 3, boss = "M", duze = "EAE", staw = 3, jez = 1 }
L.ODC = { PAL.i3zof, .07, 1.02 }
-- zmarznięta ziemia: fioletowa skała, na niej płachty śniegu, gdzieniegdzie goły lód
function L.zmarz(q) if q.s > .32 then return q.k == 1 and "i3sni" or "i3snic", 0 elseif q.s < -.52 then return q.k == 1 and "i3glej" or "i3gle", 0 end return q.k == 1 and "i3zie" or "i3ziec", 0 end
L.KRAJ = {
	rozstaw = 4.3, prog = 5.4,
	zie = function(x, y, q)
		if q.r then
			-- legowisko: fioletowa posadzka, w środku okrągły dywan ze śniegu w czerwonej ramie z lodu, dookoła zaspy
			local r = q.r
			if r > 20 then return q.k == 1 and "i3sni" or "i3snic", 0 elseif r > 18.8 then return floor(math.atan2(q.dy, q.dx) / pi * 26 + 80) % 2 == 0 and "i3lodj" or "i3glej", 1 end
			if r < 8.6 then
				if r > 7.6 then return "i3lodc", 1 end
				local a = (math.atan2(q.dy, q.dx) / pi * 3 + 12) % 1
				return r < 1.8 and "i3lod" or abs(a - .5) > .5 - .55 / max(1.6, r) and "i3lodc" or q.k == 1 and "i3glej" or "i3gle", 1 -- wielka śnieżynka
			end
			return (floor(x + 200) // 2 + floor(y + 200) // 2) % 2 == 0 and "i3ska" or q.k == 1 and "i3zie" or "i3ziec", 1
		end
		if q.sz < 1.1 then return q.k == 1 and "i3lod" or "i3lodc", 1 elseif q.sz < 1.9 then return q.k == 1 and "i3snij" or "i3sni", 0 end -- wyślizgana dróżka między zaspami
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "i3lodj", 1 end
		return L.zmarz(q)
	end,
	spod = function(_, _, q) return q.k == 1 and "i3gle" or "i3glec" end,
	woda = { "i3wod", "i3wod", "i3wodc", "i3wodj" }, brzeg = { "brzegs", .4, "okruch", .16 }, naWodzie = { { "kra", .12 }, { "babel", .05 }, { "krak", .014 } },
	sciany = { { "glaz", 12, 6 }, { "zaspa", 11, 6 }, { "jodla", 11, 7 }, { "bryla", 9, 8 }, { "sopel", 9, 9 }, { "zamro", 10, 10 }, { "lampa", 12, 13 }, { "balwan", 6, 15 }, { "prezent", 9, 9 }, { "laska", 8, 10 }, { "tablica", 5, 18 }, { "sanki", 5, 16 } },
	luz = { { "trawka", 60, 1.8 }, { "platki", 60, 2 }, { "okruch", 50, 2 }, { "rekaw", 12, 6 }, { "gwiazdka", 16, 5 }, { "smuga", 26, 3 } },
	jezioro = { "wyspa" },
	arena = { tron = true, tyl = { "stosik" }, mur = { { "stosik", 3 }, { "worek", 2 }, { "laska", 4 }, { "jodla", 2 }, { "lampa", 3 }, { "prezent", 2 } }, luz = { { "platki", 8 }, { "rekaw", 4 } } },
	duza = { tyl = { "worek" }, mur = { { "jodla", 2 }, { "stosik", 2 }, { "lampa", 2 }, { "zamro", 1 } }, luz = { { "platki", 10 } } },
	tematy = {
		{ tyl = { "worek", "worek" }, mur = { { "stosik", 3 }, { "prezent", 4 } }, luz = { { "rekaw", 6 } } }, -- skład paczek
		{ mur = { { "zamro", 6 }, { "lampa", 1 } }, luz = { { "okruch", 12 } } }, -- biuro rzeczy zamarzniętych
		{ mur = { { "balwan", 6 }, { "zaspa", 2 } }, luz = { { "rekaw", 8 } } }, -- zebranie bałwanów
		{ tyl = { "chatka" }, mur = { { "sanki", 2 }, { "jodla", 3 }, { "skrzynia", 1 } }, luz = { { "smuga", 8 } } },
		{ tyl = { "lodowka" }, mur = { { "bryla", 4 }, { "sopel", 2 } }, luz = { { "gwiazdka", 6 } }, pole = "zboze" }, -- plantacja lodów na patyku
		{ mur = { { "laska", 7 }, { "lampa", 1 } }, luz = { { "gwiazdka", 8 } }, pole = "kuku" }, -- szkółka choinek
		{ tyl = { "iglo" }, mur = { { "bryla", 3 }, { "zaspa", 3 } }, luz = { { "okruch", 10 } } },
	},
}

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function oko(h, x, y, z, w, wys, k, zr) h:m(x, y, z, w, .5, wys, k or PAP) h:m(x, y - .3, z + wys * .12, w * .5, .4, wys * .62, zr or INK) end
-- krąg stojący przodem do -y, środek na wysokości z
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
L.kr, L.oko, L.tarcza = kr, oko, tarcza

-- diabeł z wafla i trzech gałek, któremu mózg zamarzł od własnych lodów. an: stoi 4, idzie 8, rzuca 4 (f = ile gałek już poleciało), pusty 4 (dokłada sobie nowe)
local GAL = { { CZJ, RO }, { CHJ, ZOJ }, { KO, SNJ } }
function L.rozek(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, chyl, bok, ile, r1, r2 = 0, 0, 2, 0, 3, -14, -14
	if an == "stoi" then bob = ({ 0, .4, .8, .4 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.4 chyl = 9 bok = s * 7 r1, r2 = s * 34 - 14, -s * 34 - 14
	elseif an == "rzuca" then ile = 3 - f chyl = f % 2 == 0 and -12 or 18 r1 = f % 2 == 0 and -170 or -70 r2 = f % 2 == 0 and -30 or 20 else ile = f == 3 and 2 or f == 2 and 1 or 0 bob = -1 chyl = 12 r1, r2 = -100 - f % 2 * 40, -100 - (f + 1) % 2 * 40 bok = f % 2 * 6 - 3 end
	for q = -1, 1, 2 do local k = -s * q * 2.2 local u = max(0, s * q) * 1.8 o:m(q * 1.7, k - .6, u, 2.4, 3.6, 1.3, CZC) o:m(q * 1.7, k * .5, 1.2 + u * .8, 1.3, 1.3, 2.4, DRC) end
	local b = o:at(0, 0, (3 + bob) * .1, 0, 1, chyl, bok)
	-- wafel: coraz szerszy ku górze, w kratkę
	for i = 0, 4 do local w = 3.8 + i * 1.3 kr(b, 0, 0, i * 2, w, 2.1, i % 2 == 0 and DRJ or KO) if i > 0 and i < 4 then for q = -1, 1, 2 do b:m(q * w * .22, -w * .47, i * 2 + .2, .5, .5, 1.6, DR) end end end
	kr(b, 0, 0, 9.8, 10.6, 1.5, KO) kr(b, 0, 0, 9.6, 11.2, .7, DRJ)
	for q = -1, 1, 2 do if an == "pusty" and f < 2 then for c = -1, 1, 2 do b:at(q * .22, -.48, .64, 0, 1, 0, c * 45):m(0, 0, -1.2, .7, .4, 2.4, INK) end else oko(b, q * 2.1, -4.5, 5, 2.7, 2.8, SNJ) b:at(q * .21, -.5, .8, 0, 1, 0, q * -18):m(0, 0, 0, 3.2, .5, .9, DRC) end end
	if an == "pusty" then b:m(0, -4, 2.6, 2.2, .5, 1.9, INK) else b:m(0, -4.1, 2.8, 3.4, .5, an == "rzuca" and 1.8 or .9, INK) b:m(-.9, -4.3, 3.4, .8, .4, .8, PAP) b:m(.9, -4.3, 3.4, .8, .4, .8, PAP) end
	for i = 1, ile do
		local g = GAL[i] local z = 10.8 + (i - 1) * 3.4 local w = 9.4 - i * 1 local gb = b:at(sin(i * 2 + f * 1.5) * .04, 0, z * .1)
		kr(gb, 0, 0, 0, w, 3.4, g[1]) kr(gb, 0, 0, 2.6, w * .76, 1.4, g[1]) for k = 0, 3 do local a = k * pi / 2 + i gb:m(cos(a) * w * .42, sin(a) * w * .42, -.6, 1.7, 1.7, 1.4, g[1]) end gb:m(-w * .22, -w * .46, 1.6, 1.8, .5, 1.1, g[2]) for k = 0, 2 do gb:m(sin(k * 2.2 + i) * 2.4, -w * .46, .6 + k % 2 * 1.4, .8, .5, .4, k % 2 == 0 and CZ or ZL) end
		if i == ile then for q = -1, 1, 2 do gb:at(q * .2, .06, .3, 0, 1, 0, q * 24):m(0, 0, 0, 1.4, 1.4, 3.8, DRJ) gb:at(q * .2, .06, .3, 0, 1, 0, q * 24):m(0, 0, 3, 1, 1, 1.6, DR) end if ile == 3 then gb:m(0, 0, 3.6, 2.2, 2.2, 2, CZ) gb:m(.5, 0, 5.4, .5, .5, 1.6, CHC) end end
	end
	if ile == 0 then kr(b, 0, 0, 11.2, 7, .4, DRC) for k = 0, 2 do local a = f * pi / 2 + k * 2.1 b:m(cos(a) * 4.4, sin(a) * 4.4, 14, 1, 1, 1, k == 0 and PAP or ZL) end end
	for q = -1, 1, 2 do local r = b:at(q * .44, 0, .7, 0, 1, q < 0 and r1 or r2, -q * (an == "pusty" and 20 or 26)) r:m(0, 0, -4, 1.4, 1.4, 4.2, DRC) r:m(0, 0, -5, 2.2, 2.2, 1.7, CZC) if an == "rzuca" and q < 0 and f % 2 == 0 and ile > 0 then kr(r, 0, 0, -8.6, 4.6, 3.6, GAL[ile][1]) end end
	return R.duszek(o, { prog = .5 })
end
-- lecąca gałka: 0-2 smak
function L.POC.i3galka(f) local g = GAL[f % 3 + 1] local o = R.model(45, 1.5) kr(o, 0, 0, 0, 5, 4.4, g[1]) kr(o, 0, 0, 1, 6, 2.4, g[1]) o:m(-1.2, -3, 2.6, 1.4, .5, 1, g[2]) o:m(1.2, -2.9, 1, .8, .5, .4, CZ) o:m(1.6, 2.2, 3.4, 1.4, 1.4, 1.4, g[2]) return R.duszek(o, { prog = .4 }) end

-- bałwan, który gra w kręgle własną głową. an: stoi 4, idzie 8, zdejmuje 2, rzuca 1, szuka 8 (biegnie bez głowy, z rękami przed sobą)
local function glowaB(h, zly) kr(h, 0, 0, 0, 6.6, 5.4, SNJ) kr(h, 0, 0, 1, 7.6, 3.2, SNJ) for q = -1, 1, 2 do h:m(q * 1.6, -3.7, 3, 1.3, .5, 1.5, INK) h:at(q * .17, -.39, .5, 0, 1, 0, q * (zly and -20 or 8)):m(0, 0, 0, 2.2, .5, .6, DRC) h:m(q * 2.2, .4, 5, 1.4, 1.4, 1.6, CZ) h:m(q * 2.5, .4, 6.4, .8, .8, 1.2, CZC) end h:m(0, -4.8, 2.2, 1.1, 2.8, 1.1, ZL) for i = -2, 2 do h:m(i * .8, -3.8, .9 + abs(i) * .3, .6, .4, .6, INK) end kr(h, 0, .2, 5.2, 5, .8, GR) kr(h, 0, .2, 5.8, 3.4, 2.4, GRJ) kr(h, 0, .2, 5.9, 3.7, .7, CZ) end
function L.balw(rot, an, f)
	local o = R.model(rot, 1.75)
	local s, bob, chyl, bok = 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" or an == "szuka" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.4 bok = s * 8 chyl = an == "szuka" and 14 or 5 elseif an == "zdejmuje" then chyl = -8 bob = f * .4 else chyl = 34 bob = -.8 end
	local b = o:at(0, 0, bob * .1, 0, 1, chyl * .4, bok * .6)
	kr(b, 0, 0, 0, 10, 1.6, SNC) kr(b, 0, 0, 1, 11.4, 3.6, SN) kr(b, 0, 0, 4.4, 9, 1.4, SN) for q = -1, 1, 2 do b:m(q * 2.4, -4.6, -.1, 2.6, 2.4, 1.2, GR) end
	local c = b:at(0, 0, .52, 0, 1, chyl * .6, bok * .5) kr(c, 0, 0, 0, 7.8, 5, SNJ) kr(c, 0, 0, 1, 8.8, 2.8, SNJ) for i = 0, 2 do c:m(0, -4.5 + abs(i - 1) * .3, .6 + i * 1.6, .9, .5, .9, i == 1 and CZ or INK) end
	kr(c, 0, 0, 4.4, 6.8, 1.5, CZ) c:m(2.2, -3.6, 1, 1.7, .8, 4, CZ) c:m(2.2, -3.7, .4, 1.9, .9, .9, CZJ)
	local glowa = an == "stoi" or an == "idzie"
	if glowa then glowaB(c:at(0, 0, .58, 0, 1, 0, s * -5), true) elseif an == "szuka" or an == "rzuca" then kr(c, 0, 0, 5.8, 3.4, .5, SNC) end
	-- ręce z patyków
	for q = -1, 1, 2 do
		local ra = an == "zdejmuje" and { -168, 12 } or an == "rzuca" and (q < 0 and { -80, 4 } or { 40, 40 }) or an == "szuka" and { -84 + sin(f * 1.6 + q) * 16, 14 + f % 2 * 8 } or { -s * q * 34 - 20, 58 }
		local r = c:at(q * .4, 0, .4, 0, 1, ra[1], -q * ra[2]) r:m(0, 0, -5.4, .9, .9, 5.6, DRC) for i = -1, 1 do r:at(0, 0, -.52, 0, 1, 0, i * 34):m(0, 0, -2.2, .6, .6, 2.4, DRC) end r:m(0, 0, -5.2, 1.8, 1.8, 1.4, CH)
	end
	if an == "zdejmuje" then glowaB(c:at(0, -.06, .98 + f * .1, 0, 1, -14, f * 10 - 5), true) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- głowa: 0-3 toczy się, 4-5 leży i krzyczy
function L.POC.i3glowa(f)
	local o = R.model(45, 1.75)
	if f < 4 then local b = o:at(0, 0, .42, 0, 1, f * 90) kr(b, 0, 0, -3.4, 5.4, 6.8, SNJ) kr(b, 0, 0, -2.4, 7.2, 4.8, SNJ) for q = -1, 1, 2 do b:m(q * 1.6, -3.6, .4, 1.3, .6, 1.5, INK) b:m(q * 2.2, .3, 3, 1.4, 1.4, 1.4, CZ) end b:m(0, -4.6, -.6, 1.1, 2.4, 1.1, ZL) b:m(0, -3.6, -2.4, 2.4, .5, 1.4, INK) kr(b, 0, 0, 3, 4, 1.6, GRJ)
	else o:m(0, 0, 0, 9, 7, .8, SN) glowaB(o:at(0, 0, .05, f % 2 * 24 - 12), false) o:m(0, -3.9, .8, 2, .5, 1.2, INK) for i = 0, 1 do o:m(5 + i * 1.2, -1, 5 + i * 1.6 + f % 2, 1, .6, 1, ZL) end end
	return R.duszek(o, { prog = .4 })
end

-- mors na stanowisku kierowniczym: krawat, notes i dwa kły, którymi stuka w stół. an: stoi 4, idzie 8, unosi 1, wbija 1, tkwi 4 (kły ugrzęzły)
function L.mors(rot, an, f)
	local o = R.model(rot, 1.95)
	local s, chyl, z, gl = 0, 0, 0, 0
	if an == "stoi" then z = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) z = abs(s) * .8 chyl = s * 5 elseif an == "unosi" then chyl = -30 gl = -16 elseif an == "wbija" then chyl = 14 gl = 34 else chyl = 12 gl = 32 z = f % 2 * .5 end
	-- zad i płetwy ogonowe
	local e = an == "tkwi" and sin(f * pi / 2) * 14 or s * -8
	local t = o:at(0, .5, 0, e) kr(t, 0, 1.4, 0, 9, 5.4 + (an == "tkwi" and 1.4 or 0), DR) kr(t, 0, 4.6, 0, 6.4, 3.6 + (an == "tkwi" and f % 2 * 1.4 or 0), DR) for q = -1, 1, 2 do t:at(q * .2, .8, .06, q * 24, 1, an == "tkwi" and 40 or 0):m(0, 1, 0, 3, 4.6, 1.2, DRC) end
	local b = o:at(0, .3, z * .1, 0, 1, chyl) b:m(0, -.4, 0, 9.6, 9, 7, DR) b:m(0, -.4, .8, 11, 8, 5, DR) b:m(0, -1, 1, 8, 9.4, 5, DR) b:m(0, -5.4, .4, 6.4, 1, 5.4, DRJ) b:m(0, 0, 6.8, 7.4, 6, 1.4, DR)
	-- koszula i krawat
	b:m(0, -5.6, 4.6, 6, 1, 2, SNJ) b:m(0, -6.1, 1.4, 1.8, .5, 4.4, CZ) b:m(0, -6.2, .4, 2.4, .5, 1.6, CZ) b:m(0, -6.3, 5, 1.6, .5, 1.4, CZC) for i = 0, 1 do b:m(0, -6.4, 1.8 + i * 1.6, 1.8, .3, .6, ZL) end
	for q = -1, 1, 2 do local r = b:at(q * .5, -.26, .16, q * 16, 1, an == "idzie" and s * q * 34 or an == "unosi" and -60 or 6, q * -24) r:m(0, 0, -2.4, 2.6, 4.4, 1.6, DRC) r:m(0, -2.4, -2.4, 3, 1.6, 1.3, DR) end
	local h = b:at(0, -.36, .66, 0, 1, gl) h:m(0, 0, 0, 7.6, 6.6, 5.4, DR) h:m(0, 0, .8, 8.4, 6, 3.4, DR) h:m(0, 0, 5, 5.6, 5, 1.2, DR)
	for q = -1, 1, 2 do h:m(q * 1.9, -3.8, .4, 3.6, 2, 2.8, DRJ) for i = 0, 2 do h:m(q * (1 + i * 1.1), -4.9, .8 + i % 2, .4, .4, .4, INK) end h:m(q * 1.5, -4.3, -4.4, 1.3, 1.4, 5, KO) h:m(q * 1.5, -4.3, -5.4, .8, .9, 1.4, SNJ)
		if an == "tkwi" then h:at(q * .2, -.35, .42, 0, 1, 0, q * 26):m(0, 0, 0, 2, .5, .7, INK) else oko(h, q * 2, -3.4, 3.2, 1.7, 1.7, SNJ) h:at(q * .2, -.36, .5, 0, 1, 0, q * -20):m(0, 0, 0, 2.6, .8, .9, DRC) end end
	h:m(0, -4.9, 2.6, 1.6, .7, 1.1, INK) kr(h, 0, .4, 6, 5.4, .8, GR) h:m(0, -2.2, 6, 4.4, 2, .5, GR) kr(h, 0, .4, 6.6, 4.4, 1.6, GRJ) h:m(0, -1.9, 7, 1.4, .5, 1.1, ZL) -- czapka kierownika
	if an == "tkwi" then for i = 0, 2 do o:m(sin(i * 2 + f) * 3, -9 - i, 0, 1.6, 1.4, 1.2 + i % 2, LOJ) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- pęknięcie i kolce lodu: osobny typ na każdy kierunek; 0 rysa, 1-2 kolce
for k = 0, 7 do L.POC["i3pek" .. k] = function(f)
	local o = R.model(k * 22.5, 1.4) for i = -2, 2 do o:m(sin(i * 2.4) * 1.2, i * 3, 0, 1.4, 3.4, .3, i % 2 == 0 and GLC or LOK) end
	if f > 0 then for i = -2, 2 do local h = (f == 1 and 5 or 3.4) + (i * i) % 3 local q = i % 2 * 2 - 1 local e = o:at(sin(i * 2.4) * .12 + q * .06, i * .3, 0, 0, 1, 0, q * 14) e:m(0, 0, 0, 2.4, 2.2, h * .6, LO) e:m(0, 0, h * .5, 1.5, 1.4, h * .4, LOJ) e:m(0, 0, h * .85, .8, .8, h * .3, LOK) end end
	return R.duszek(o, { prog = .4 })
end end

-- chochlik na nartach, mistrz skrótów. an: stoi 4, jedzie 4, slalom 2 (0 w lewo, 1 w prawo), lezy 4 (nogami do góry w zaspie)
function L.narciarz(rot, an, f)
	local o = R.model(rot, 1.6)
	if an == "lezy" then
		kr(o, 0, 0, 0, 13, 1.6, SN) kr(o, 0, 0, 1.2, 9.4, 1.6, SNJ) kr(o, 1.4, .6, 2.4, 5, 1.2, SNJ)
		for q = -1, 1, 2 do local n = o:at(q * .16, 0, .24, 0, 1, sin(f * pi / 2 + q) * 16, q * 16) n:m(0, 0, 0, 1.8, 1.8, 4.6, ZF) n:m(0, 0, 4.2, 2.2, 2.6, 1.2, GR) local sk = n:at(0, 0, .56, q * 20, 1, 20) sk:m(0, 0, 0, 1.7, 11, .6, q > 0 and CZ or ZL) sk:m(0, -5.6, .3, 1.7, 1.4, .8, SNJ) end
		o:m(-3.4, -2.6, 2.6, 2.4, 2, 1.6, CZ) o:m(-4.6, -3, 3.8, 1.4, 1.4, 1.2, SNJ) for i = 0, 1 do o:m(5 + i, 1, 4 + i * 2 + f % 2, .9, .9, .9, ZL) end
		return R.duszek(o, { prog = .5 })
	end
	local bob, chyl, bok = ({ 0, .3, .6, .3 })[f + 1] or 0, 4, 0 if an == "jedzie" then chyl = 16 bob = -.4 + f % 2 * .3 elseif an == "slalom" then chyl = 26 bob = -1 bok = f == 0 and -26 or 26 end
	local g = o:at(0, 0, 0, 0, 1, 0, bok * .3)
	for q = -1, 1, 2 do local k = an == "jedzie" and (f % 2 == 0 and q or -q) * 1.2 or 0 g:m(q * 2, k - .4, 0, 1.8, 13, .7, q > 0 and CZ or ZL) g:m(q * 2, k - 7, .4, 1.8, 1.6, .7, SNJ) g:m(q * 2, k - 7.6, .9, 1.5, .8, .8, SNJ) g:m(q * 2, k, .7, 2, 3, 1.5, GR) g:m(q * 2, k + .2, 2, 1.7, 1.8, 2.2 + bob * .5, GRJ) end
	local b = g:at(0, .02, (4 + bob) * .1, 0, 1, chyl, bok)
	b:m(0, 0, 0, 5.6, 4.2, 5, CH) b:m(0, 0, .8, 6.2, 3.8, 3, CH) b:m(0, -2.2, 0, .8, .4, 5, ZL) b:m(0, 0, 2, 6.4, 4.4, .8, SNJ) b:m(-1.6, -2.3, 2.9, 1.8, .4, 1.6, SNJ) b:m(-1.6, -2.5, 3.2, .6, .3, 1, CZ) kr(b, 0, 0, 4.6, 5.6, 1.4, CZ) b:at(.2, .22, .5, 0, 1, an == "stoi" and -20 or -76 - f % 2 * 10):m(0, 0, -4.4, 1.6, 1, 4.6, CZ)
	b:at(0, .2, .08, 0, 1, -40):m(0, .6, 0, .9, .9, 5, ZF) b:at(0, .2, .08, 0, 1, -40):m(0, .6, 4.8, 1.8, 1, 1.4, CZ)
	local h = b:at(0, -.04, .56, 0, 1, -chyl * .7, -bok * .5) h:m(0, 0, 0, 6.6, 5.6, 4.8, ZF) h:m(0, 0, .6, 7.2, 5, 3, ZF) h:m(0, -2.9, .4, 3.4, 1, 1.6, ZFJ) h:m(0, -3.4, 1.4, 1, .6, .7, RO) h:m(.6, -3.5, .5, 2, .4, .6, INK) h:m(1.2, -3.7, .5, .6, .3, .6, PAP)
	h:m(0, -2.9, 2.2, 6.4, 1, 2.2, GR) h:m(0, -3.4, 2.5, 5.4, .5, 1.5, ZOJ) h:m(-1.4, -3.7, 3, 1.4, .3, .6, SNJ) h:m(0, 0, 2.5, 7.4, 5.8, 1.1, GR) -- gogle
	kr(h, 0, .2, 4.6, 6.8, 1.4, SNJ) kr(h, 0, .2, 5.8, 6, 1.6, CZ) kr(h, 0, .2, 7.2, 4, 1.2, CZ) kr(h, 0, .2, 8.2, 2.6, 2, SNJ) for q = -1, 1, 2 do h:at(q * .28, 0, .54, 0, 1, 0, q * 30):m(0, 0, 0, 1.4, 1.4, 2.8, KO) h:at(q * .34, .02, .2, 0, 1, 0, q * 70):m(0, 0, 0, 1.4, 1, 2.6, ZF) end
	for q = -1, 1, 2 do local r = b:at(q * .34, 0, .44, 0, 1, an == "slalom" and 40 or an == "jedzie" and (f < 2 and -70 or 30) or -30, -q * 24) r:m(0, 0, -3.4, 1.6, 1.6, 3.6, CH) r:m(0, 0, -4.6, 2, 2, 1.6, ZL) local kj = r:at(0, 0, -.4, 0, 1, an == "slalom" and -120 or an == "jedzie" and 34 or 24) kj:m(0, 0, -6, .6, .6, 7, ME) kr(kj, 0, 0, -5.2, 2.2, .4, MEJ) end
	return R.duszek(o, { prog = .45 })
end
-- tyczka slalomowa, śnieg spod nart, muldka
function L.POC.i3tycz(f) local o = R.model(45, 1.4) kr(o, 0, 0, 0, 3, .8, SNJ) local b = o:at(0, 0, 0, 0, 1, 0, f == 1 and 12 or 0) for i = 0, 4 do b:m(0, 0, .6 + i * 2, .9, .9, 2, i % 2 == 0 and SNJ or CZ) end b:m(2, 0, 7.6, 3.6, .5, 2.8, f == 2 and ZL or CZ) return R.duszek(o, { prog = .4 }) end
function L.POC.i3pryz(f) local o = R.model(45, 1.5) for i = 0, 5 do local a = i * 1.05 + f * .7 local r = 2 + (i + f) % 3 * 1.6 o:m(cos(a) * r, sin(a) * r, .4 + (i * 2 + f) % 4 * 1.1, 2 - i % 2 * .7, 1.8, 1.7, i % 3 == 0 and LOJ or i % 2 == 0 and SNJ or SN) end return R.duszek(o, { prog = .4 }) end

-- gniazdo: skrzynia zamrażarki, w której coś mieszka. f = 0..3 klapa coraz wyżej, z = 1 cała, 2 pogięta
function L.zamr(f, z)
	local o = R.model(45, 1.75)
	kr(o, 0, 0, 0, 17, 1.2, SN) kr(o, .6, .4, 1, 14, .8, SNJ)
	local b = o:at(0, 0, .14, 0, 1, 0, z == 2 and 4 or f % 2 * 2 - 1)
	for a = -1, 1, 2 do for c = -1, 1, 2 do b:m(a * 5, c * 3.2, 0, 1.6, 1.6, 1.4, GR) end end b:m(0, 0, 1.2, 13, 9, 8.4, SNJ) b:m(0, 0, 1.2, 13.4, 9.4, 1.2, GLJ) b:m(0, 0, 8.8, 13.6, 9.6, 1, MEJ)
	-- wnętrze świeci na niebiesko, wystają kostki
	b:m(0, 0, 9.4, 11.6, 7.6, .6, f > 0 and ZOJ or GR) if f > 0 then for i, q in { { -3.4, 1, 0 }, { .4, -1, 1 }, { 3.6, 1.4, 0 } } do b:m(q[1], q[2], 9.4, 3, 3, f * .9 + q[3], i % 2 == 0 and LO or LOJ) if f > 1 then for c = -1, 1, 2 do b:m(q[1] + c * .7, q[2] - 1.7, 9.6 + f * .5 + q[3], .6, .3, .8, INK) end end end end
	-- klapa na zawiasie z tyłu
	local k = b:at(0, .46, .98, 0, 1, -f * 20) k:m(0, -4.6, 0, 13.6, 9.6, 1.6, SNJ) k:m(0, -4.6, 1.4, 11.6, 7.8, .6, MEJ) k:m(0, -9.5, .2, 4.4, .6, .9, CZ) k:m(-3, -5, 1.9, 3.4, 2.8, .8, SN) if f > 0 then for i = -2, 2 do k:m(i * 2.4, -9, -1.3 - i % 2 * .5, 1, .9, 1.6, LOJ) end end
	-- buzia: szwy, oczy i termometr
	for q = -1, 1, 2 do if z == 2 then for c = -1, 1, 2 do b:at(q * .3, -.47, .64, 0, 1, 0, c * 45):m(0, 0, -1.4, .7, .4, 2.8, INK) end else tarcza(b, q * 3, -4.6, 6.4, 3, .5, GLJ) tarcza(b, q * 3, -4.8, 6.4, 1.8, .5, ZOJ) b:m(q * 2.8, -5.1, 5.8, .8, .3, 1.2, INK) end b:at(q * .3, -.48, .83, 0, 1, 0, q * -16):m(0, 0, 0, 3.4, .4, .6, GR) end
	b:m(0, -4.7, 2.8, 6, .5, 1.6, GR) for i = -2, 2 do b:m(i * 1.2, -4.9, 3.6, .8, .4, .8, LOJ) end b:m(5.2, -4.7, 3, 1, .5, 4.4, KO) b:m(5.2, -4.9, 3.2, .5, .4, .7, CZ) b:m(-5, -4.7, 3, 1.8, .4, 1.4, CZ) b:m(-5, -4.9, 3.4, 1.2, .3, .3, PAP)
	if z == 2 then b:m(-2, -4.7, 1.4, .6, .4, 1.2, INK) b:m(6.8, 0, 4, .4, 3, .6, INK) b:m(6.8, 1, 4, .4, .6, 2.4, INK) b:m(3.4, -4.8, 1.8, 2, .4, 1.4, LOJ) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kostka lodu na nóżkach. 0-7 biegnie, 8 ślizga się na brzuchu
function L.kostka(rot, f)
	local o = R.model(rot, 1.25) local a = f / 8 * 2 * pi local s = f == 8 and 0 or sin(a) local z = f == 8 and .4 or 1.8 + abs(cos(a)) * 1.2
	if f < 8 then for q = -1, 1, 2 do o:m(q * 1.4, -s * q * 1.6, max(0, s * q) * 1.2, 1.7, 2.2, 1, CZ) o:m(q * 1.4, 0, .9, .8, .8, z - .6, GLC) end else for q = -1, 1, 2 do o:m(q * 1.6, 5, 1.6, 1.6, 2.4, 1.6, CZ) o:m(q * 4, -2.6, 1.6, 1.4, 2.8, 1, GLC) end end
	local b = o:at(0, 0, z * .1, 0, 1, f == 8 and 62 or 4) b:m(0, 0, 0, 6.4, 5.6, 6.2, LO) b:m(0, -2.9, .3, 5.8, .3, 5.6, LOJ) b:m(0, 0, 6, 5.8, 5, .4, LOJ) b:m(-2.2, -3.1, 4, .8, .3, 1.4, LOK) b:m(-1.4, -3.1, 5, 1, .3, .5, LOK) b:m(3.3, 0, .6, .3, 4.6, 5, LOC)
	for q = -1, 1, 2 do oko(b, q * 1.4, -3.1, 2.9, 1.6, 1.8, SNJ) b:m(q * 2, .4, 6.2, 1.1, 1.1, 1.5, CZ) end b:m(0, -3.2, 1.2, f == 8 and 2.2 or 1.6, .3, f == 8 and 1.4 or .6, INK) b:m(.3, .5, 6.2, 1.8, 1.8, 1, SNJ)
	return R.duszek(o, { prog = .4 })
end

-- pakowaczka: chochlica z rolką papieru większą od niej. an: stoi 4, idzie 8, rozwija 2, skacze 2 (z pieczątką), klei 4 (przykleiła sobie łapy taśmą)
function L.pakow(rot, an, f)
	local o = R.model(rot, 1.65)
	local s, bob, chyl, pr, le = 0, 0, 3, { -30, 24 }, { -30, 24 }
	if an == "stoi" then bob = ({ 0, .4, .7, .4 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.4 chyl = 8 pr, le = { s * 30 - 24, 24 }, { -s * 30 - 24, 24 } elseif an == "rozwija" then chyl = 24 bob = -.6 pr, le = { -84, 6 }, { -84, 6 } elseif an == "skacze" then chyl = f == 0 and -12 or 26 pr, le = { f == 0 and -176 or -70, 8 }, { f == 0 and -176 or -70, 8 } else chyl = 8 pr, le = { -60 + f % 2 * 16, -20 }, { -60 + (f + 1) % 2 * 16, -20 } end
	for q = -1, 1, 2 do local k = -s * q * 2.2 local u = an == "skacze" and f == 0 and 1 or max(0, s * q) * 1.8 o:m(q * 1.7, k - .8, u, 2.4, 3.8, 1.3, CZ) o:m(q * 1.7, k - 2.8, u + .8, 1.4, 1.2, 1.4, CZ) o:m(q * 1.7, k - 3, u + 2, .9, .9, .9, ZL) o:m(q * 1.7, k * .5, 1.2 + u * .8, 1.6, 1.6, 2.4, q > 0 and SNJ or CZJ) end
	local b = o:at(0, 0, (3.4 + bob) * .1, 0, 1, chyl) b:m(0, 0, 0, 6, 4.6, 3, CH) b:m(0, 0, 0, 7, 5.6, .9, SNJ) b:m(0, 0, 2.6, 5.4, 4.2, 3, CH) b:m(0, 0, 2.6, 5.7, 4.5, .8, GR) b:m(0, -2.5, 2.5, 1.5, .4, 1, ZL) for i = 0, 1 do b:m(0, -2.3, 4 + i, .7, .3, .6, ZL) end kr(b, 0, 0, 5.2, 6, 1, CHC)
	-- rolka na plecach
	local rl = b:at(0, .36, .34, 0, 1, 0, 90) if an ~= "rozwija" then kr(rl, 0, 0, -6, 4.4, 12, CZ) for i = -2, 2 do kr(rl, 0, 0, i * 2.2 - .5, 4.6, .9, ZL) end kr(rl, 0, 0, -6.4, 2, 12.8, KO) end
	local h = b:at(0, -.04, .6, 0, 1, -chyl * .5, s * 5) h:m(0, 0, 0, 7, 5.6, 5, ZFJ) h:m(0, 0, .6, 7.6, 5, 3.2, ZFJ) h:m(0, -2.9, .4, 2.6, .8, 1.3, SNJ) h:m(0, -3.4, 1.5, .9, .6, .7, CZJ)
	for q = -1, 1, 2 do if an == "klei" then h:at(q * .17, -.29, .3, 0, 1, 0, q * 26):m(0, 0, 0, 1.9, .5, .6, INK) h:m(q * 2.8, -2.8, .6, 1.4, .4, .8, CZJ) else oko(h, q * 1.7, -2.8, 2, 1.8, 2.2, PAP) h:at(q * .17, -.3, .45, 0, 1, 0, q * -14):m(0, 0, 0, 2.2, .4, .6, GR) end h:at(q * .36, 0, .24, 0, 1, 0, q * 62):m(0, 0, 0, 1.7, 1.2, 3.6, ZFJ) h:at(q * .2, .02, .5, 0, 1, 0, q * 22):m(0, 0, 0, 1.1, 1.1, 2, KO) end
	h:m(0, -3.2, .4, an == "klei" and 1.4 or 2, .4, an == "skacze" and 1.2 or .5, INK)
	for i = 0, 3 do kr(h, sin(i * .6) * i * .8, .3 + i * .3, 4.8 + i * 1.6, 6.2 - i * 1.3, 1.8, i == 0 and SNJ or CH) end kr(h, 2.6, 1.6, 10.6, 2, 1.8, ZL) -- czapeczka z kulką
	for q = -1, 1, 2 do local a = q < 0 and pr or le local r = b:at(q * .32, 0, .46, 0, 1, a[1], -q * a[2]) r:m(0, 0, -3.4, 1.6, 1.6, 3.8, CH) r:m(0, 0, -4.4, 2, 2, 1.5, SNJ) end
	if an == "rozwija" then local c = b:at(0, -.62, .3, 0, 1, -chyl, 90) kr(c, 0, 0, -6, 5, 12, CZ) for i = -2, 2 do kr(c, 0, 0, i * 2.2 - .5, 5.2, .9, ZL) end kr(c, 0, 0, -6.6, 2, 13.2, KO) o:m(0, -8.6, 0, 11, 3, .4, CZ) o:m(0, -8.6, .1, 11, 1, .4, ZL)
	elseif an == "skacze" then local c = f == 0 and b:at(0, 0, 1.2, 0, 1, 0) or b:at(0, -.62, .1, 0, 1, -26) kr(c, 0, 0, 3.4, 3.4, 3.4, DR) kr(c, 0, 0, 6.6, 4.6, 1.4, DRJ) c:m(0, 0, .6, 8, 5.6, 2.8, DRC) c:m(0, 0, 0, 8.4, 6, .8, CZ)
	elseif an == "klei" then for q = -1, 1, 2 do b:m(q * 1.6, -5.4, .2 + f % 2, 2.2, 2, 2, SNJ) end b:m(0, -5.8, .8, 6.4, 1.4, 1.2, KO) b:m(2, -6.4, -.6 + f % 2, 1.2, .5, 2, KO) end
	return R.duszek(o, { prog = .45 })
end
-- papier na ziemi (osobny typ na kierunek), kokarda-stempel
for k = 0, 7 do L.POC["i3papier" .. k] = function() local o = R.model(k * 22.5, 1.4) o:m(0, 0, 0, 13, 12.2, .3, CZ) for q = -1, 1, 2 do o:m(q * 6.2, 0, .1, .9, 12.2, .3, ZL) end for i = -1, 1 do o:m(i * 3.4, i * 3.4, .2, 2.4, .8, .2, SNJ) o:m(i * 3.4, i * 3.4, .2, .8, 2.4, .2, SNJ) end return R.duszek(o, { prog = .5, cien = false }) end end
function L.POC.i3stemp(f) local o = R.model(45, 1.4) kr(o, 0, 0, 0, 13 - f, .5, CZ) kr(o, 0, 0, .3, 10 - f, .4, SNJ) for q = -1, 1, 2 do local b = o:at(0, 0, .06, 45 * q) b:m(0, 0, 0, 1.4, 8, .4, CZ) end return R.duszek(o, { prog = .4, cien = false }) end

-- ---------- lista (opis pól w Bestiach) ----------
L.T = {
	i3rozek = { n = "BRAIN FREEZE", hp = 125, exp = 68, zl = { 32, 50 }, r = .8, wys = 2.9, pas = 4, prog = 8, hoj = 1, od = 22, go = 40, re = .25, glos = { "g_smiechK", .5, 1.3 }, odr = .7, kol = { DRJ, CZJ, CHJ, SNJ } },
	i3balw = { n = "HEADS UP", hp = 180, exp = 90, zl = { 42, 64 }, r = .95, wys = 2.9, pas = 4, prog = 9, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_smiechM", .5, 1.4 }, odr = .4, kol = { SNJ, SN, CZ, ZL } },
	i3mors = { n = "TUSK MANAGER", hp = 430, exp = 146, zl = { 65, 98 }, r = 1.3, wys = 2.6, pas = 3.8, prog = 13, hoj = 2, od = 21, go = 40, re = .4, glos = { "g_byk", .6, .7 }, odr = .05, panc = 25, dud = true, kol = { DR, DRJ, KO, CZ } },
	i3nart = { n = "OFF PISTE", hp = 210, exp = 110, zl = { 48, 74 }, r = .85, wys = 2.6, pas = 3.7, prog = 10, hoj = 1, od = 24, go = 42, re = .3, glos = { "g_mysz", .7, .8 }, odr = .4, kol = { ZF, CH, CZ, ZL } },
	i3zamr = { n = "DEEP FREEZE", hp = 640, exp = 184, zl = { 84, 130 }, r = 1.4, wys = 2.6, pas = 3.8, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "i3kost", kon = "DEFROSTED", kol = { SNJ, MEJ, LO, ZOJ } },
	i3kost = { n = "ICE CUBED", hp = 42, exp = 15, zl = { 5, 11 }, r = .55, wys = 1.4, pas = 2, prog = 5, hoj = 0, od = 24, go = 42, re = .1, glos = { "g_piskK", .4, 1.7 }, kol = { LO, LOJ, LOK } },
	i3pakow = { n = "WRAP STAR", hp = 215, exp = 114, zl = { 50, 76 }, r = .85, wys = 2.9, pas = 4.1, prog = 10, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_smiechK", .6, 1.5 }, odr = .5, kol = { CZ, ZL, CH, ZFJ } },
}
L.KTO = {
	r = "i3rozek i3rozek i3rozek", p = "i3balw i3balw", b = "i3mors i3rozek i3rozek", o = "i3nart i3rozek", s = "i3nart i3balw", e = "i3mors i3balw", f = "i3rozek i3balw i3rozek", g = "i3mors i3nart", d = "i3pakow i3rozek i3rozek", N = "i3zamr",
}
L.STANY = { "i3rzuca", "i3pusty", "i3zdej", "i3szuka", "i3unosi", "i3tkwi", "i3bramki", "i3slalom", "i3lezy", "i3slizg", "i3rozwija", "i3skok", "i3klei" }

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz, G_, Be_ = nil, nil, nil -- kotek tego gracza i narzędzia dla haków
local SNI, LOD = { SNJ, SN, LOJ }, { LO, LOJ, LOK }
L.SNI, L.LOD = SNI, LOD
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij
	G_, Be_, widz = G, Be, N.kot
	local cLO, cCZ, cSN, cZL = O.c(LOJ), O.c(CZJ), O.c(SNJ), O.c(ZL)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function odpocznij(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
	local function kl(r) return floor((r + 720) / 22.5 + .5) % 8 end

	-- rożek: ciska swoje trzy gałki jedna po drugiej, każda dalej na drodze kotka; potem stoi pusty i dokłada
	function RU.i3rozek(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i3rzuca" then
			w.kx, w.ky = 0, 0 obrot(w, G.cel(w, dx, dy), 500 * dt)
			if w.kro < 3 and w.t > .3 + w.kro * .42 then
				w.kro += 1 local k = w.kro local kx, ky = w.x + dx, w.y + dy
				if k == 1 then w.px, w.py = kx, ky end local u, v = kx - w.px, ky - w.py w.px, w.py = kx, ky local l = max(1, sqrt(u * u + v * v) / 1.4) local X, Y = kx + u / l * (k - 1), ky + v / l * (k - 1)
				G.dzwiek("rzut", .5, 1.4 + k * .1) table.insert(N.poc, { typ = "i3galka", x = w.x, y = w.y, z = 2.4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .66, kto = w, fr = function() return 3 - k end })
				Be.strefa(X, Y, 1.35, .66, sila(w, 12, 16), w, function(a, b) sypnij(a, b, .9, 7, SNI, 5) G.dzwiek("g_plusk", .35, 1.5) Be.kaluza(a, b, 1.05, 1.9, { ef = "mroz", dmg = sila(w, 3, 4), kolor = O.c(({ PAL.i3snij, PAL.i3choj, PAL.i3czej })[k]) }) end, cLO)
			end
			if w.t > 1.6 then stan(w, "i3pusty") end
		elseif st == "i3pusty" then w.kx, w.ky = 0, 0 if w.t > 1.7 then stan(w, "stoi") w.odp = los(.9, 1.7) end
		elseif gon then
			local got = odpocznij(w, dt, .4) obrot(w, G.cel(w, dx, dy), 400 * dt)
			if got and d < 8.5 then stan(w, "i3rzuca") return end
			if d > 6 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) elseif d < 3.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- bałwan: zdejmuje głowę i gra nią w kręgle; potem biegnie po nią na oślep
	function RU.i3balw(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i3zdej" then
			w.kx, w.ky = 0, 0 if w.t < .45 then obrot(w, G.cel(w, dx, dy), 500 * dt) end
			if w.kro == 0 and w.t > .45 then
				w.kro = 1 local a, b = G.kier(w.rot) local n = 1 for i = 1, 11 do if G.zajete(w.x + a * i, w.y + b * i) then break end n = i end w.sx, w.sy, w.dl_ = a, b, n
				Be.pas(w.x, w.y, w.rot, n + .6, .95, .5, 0, w, function() if w.hp <= 0 or w.stan ~= "i3zdej" then return end
					G.dzwiek("g_turla", .8, 1.3) G.dzwiek("g_smiechM", .6, 1.6) table.insert(N.poc, { typ = "i3glowa", x = w.x + a, y = w.y + b, z = .1, vx = a * 14, vy = b * 14, t = 0, dl = max(.1, (n - 1) / 14), dmg = sila(w, 17, 23), kto = w, r = .95, przez = true, fr = function(p) return floor(p.t * 14) % 4 end })
				end, {})
			end
			if w.t > .95 + w.dl_ / 14 and w.kro == 1 then w.hx, w.hy = w.x + w.sx * w.dl_, w.y + w.sy * w.dl_ stan(w, "i3szuka") local s0 = w table.insert(N.poc, { typ = "i3glowa", x = w.hx, y = w.hy, z = 0, t = 0, dl = 6, stoi = true, kto = w, fr = function(p) if s0.stan ~= "i3szuka" or s0.hp <= 0 then p.dl = 0 end return 4 + floor(p.t * 6) % 2 end }) end
		elseif st == "i3szuka" then
			local a, b = w.hx - w.x, w.hy - w.y local l = sqrt(a * a + b * b) local z = sin(w.t * 5) * .8
			if l > .7 and w.t < 4.6 then obrot(w, G.kat(a, b), 600 * dt) idz(w, a - b * z, b + a * z, 5.2, dt) w.faza = (w.faza or 0) + dt * 6 else stan(w, "stoi") w.odp = los(1, 1.8) sypnij(w.x, w.y, .7, 8, SNI, 5) G.dzwiek("g_pop", .5, 1.3) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 320 * dt)
			if got and d < 9 then stan(w, "i3zdej") w.dl_ = 1 return end
			if d > 5.4 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) elseif d < 2.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- mors: wbija kły, a pęknięcie biegnie do kotka zygzakiem; potem nie może ich wyjąć
	function RU.i3mors(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i3unosi" then
			w.kx, w.ky = 0, 0
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 420 * dt)
			elseif w.kro == 0 then
				w.kro = 1 w.rot = G.cel(w, dx, dy) local a, b = G.kier(w.rot) local x, y, s = w.x + a * 1.6, w.y + b * 1.6, los(0, 1) < .5 and 1 or -1
				Be.strefa(w.x + a * 1.9, w.y + b * 1.9, 1.7, .5, sila(w, 20, 26), w, function(X, Y) G.wstrzas(4) G.dzwiek("wielkie", .6, 1.2) G.dzwiek("g_lod", .8, .8) sypnij(X, Y, 1.4, 12, LOD, 6) end)
				for i = 1, 4 do
					local r = w.rot + (i == 1 and s * 26 or (i % 2 == 0 and -s or s) * 52) local u, v = G.kier(r) local X, Y = x, y x, y = X + u * 2.6, Y + v * 2.6
					Be.pas(X, Y, r, 2.9, .85, .5 + i * .14, sila(w, 16, 22), w, function() G.dzwiek("g_lod", .5, 1 + i * .1) for q = 0, 1 do table.insert(N.poc, { typ = "i3pek" .. kl(r), x = X + u * (.7 + q * 1.4), y = Y + v * (.7 + q * 1.4), z = 0, t = 0, dl = .9, stoi = true, kto = w, fr = function(p) return p.t < .12 and 2 or p.t < .6 and 1 or p.t < .75 and 2 or 0 end }) end sypnij(x, y, .7, 5, LOD, 5) end)
				end
			end
			if w.t > .92 then stan(w, "i3tkwi") end
		elseif st == "i3tkwi" then w.kx, w.ky = 0, 0 if w.t > 2 then stan(w, "stoi") w.odp = los(.8, 1.4) G.dzwiek("g_pop", .6, .8) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 180 * dt)
			if got and d < 8 then stan(w, "i3unosi") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 3.9, dt) else w.stan = "stoi" end
		else return true end
	end
	-- narciarz: wtyka tyczki na skos przez kotka i jedzie między nimi slalomem; hamowania nikt go nie uczył
	function RU.i3nart(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i3bramki" then
			w.kx, w.ky = 0, 0
			if w.kro == 0 then
				w.kro = 1 w.rot = G.cel(w, dx, dy) local a, b = G.kier(w.rot) local s = los(0, 1) < .5 and 1 or -1 local P, x0, y0 = {}, w.x, w.y w.P, w.i_ = P, 1
				for i = 1, 4 do local e, bo = i * 2.9, (i % 2 == 0 and -s or s) * (i == 4 and .4 or 1.9) local X, Y = w.x + a * e - b * bo, w.y + b * e + a * bo if G.zajete(X, Y) then break end table.insert(P, { X, Y }) end
				if #P == 0 then stan(w, "stoi") w.odp = 1 return end
				for i, p in P do local u, v = p[1] - x0, p[2] - y0 local l = sqrt(u * u + v * v) Be.pas(x0, y0, G.kat(u, v), l, .85, .6 + i * .16, 0, w, nil, {}) x0, y0 = p[1], p[2] table.insert(N.poc, { typ = "i3tycz", x = p[1], y = p[2], z = 0, t = -i * .08, dl = 2.4, stoi = true, kto = w, fr = function(q) return q.t < 1 and 0 or floor(q.t * 12) % 2 end }) end
				G.dzwiek("g_p3smig", .5, 1.6)
			end
			if w.t > .74 then stan(w, "i3slalom") G.dzwiek("zryw", .7, 1.3) end
		elseif st == "i3slalom" then
			local p = w.P and w.P[w.i_] if not p then stan(w, "i3lezy") G.dzwiek("g_kamien", .5, 1.3) sypnij(w.x, w.y, 1, 16, SNI, 6) return end
			local a, b = p[1] - w.x, p[2] - w.y local l = sqrt(a * a + b * b)
			if w.kro < w.i_ then w.kro = w.i_ w.rot = G.kat(a, b) local v = 17 table.insert(N.poc, { typ = "i3pryz", x = w.x, y = w.y, z = .1, vx = a / max(l, .1) * v, vy = b / max(l, .1) * v, t = 0, dl = l / v, dmg = sila(w, 17, 23), kto = w, r = .95, przez = true, fr = function(q) return floor(q.t * 18) % 4 end }) G.dzwiek("g_p3smig", .5, 1.3) end
			local s = min(l, 17 * dt) if l > .01 then G.rusz(w, a / l * s, b / l * s) end if l < .35 or w.t > w.i_ * .4 + .2 then w.i_ += 1 end
		elseif st == "i3lezy" then w.kx, w.ky = 0, 0 if w.t > 1.7 then stan(w, "stoi") w.odp = los(.9, 1.6) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 320 * dt)
			if got and d < 9 and d > 1.5 then stan(w, "i3bramki") return end
			if d > 6.5 then w.stan = "idzie" gonKota(w, dx, dy, 6.2, dt) elseif d < 3.6 then w.stan = "idzie" gonKota(w, -dx, -dy, 5, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	RU.i3zamr = N.gniazdo
	-- kostka: kładzie się na brzuchu i sunie, a że nie umie hamować, to kawałek za daleko
	function RU.i3kost(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "i3slizg" then
			w.kx, w.ky = 0, 0
			if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) w.sx, w.sy = G.kier(w.rot) Be.pas(w.x, w.y, w.rot, 5, .6, .42, 0, w, function() if w.hp > 0 and w.stan == "i3slizg" then table.insert(N.poc, { typ = "i3pryz", x = w.x, y = w.y, z = 0, vx = w.sx * 11, vy = w.sy * 11, t = 0, dl = .44, dmg = sila(w, 8, 12), kto = w, ef = "mroz", r = .65, przez = true, fr = function(p) return floor(p.t * 16) % 4 end }) end end, { kolor = cLO }) end
			if w.t > .42 and w.t < .86 then G.rusz(w, w.sx * 11 * dt, w.sy * 11 * dt) end
			if w.t > 1.2 then stan(w, "stoi") w.odp = los(.9, 1.7) end
		elseif gon then
			local got = odpocznij(w, dt, .3) obrot(w, G.cel(w, dx, dy), 500 * dt)
			if got and d < 4.4 then stan(w, "i3slizg") return end
			w.stan = "idzie" local a = sin(G.czas() * 5 + w.dx * 5) * .7 if d > 1.6 then gonKota(w, dx - dy * a, dy + dx * a, 6.4, dt) end
		else return true end
	end
	-- pakowaczka: rozwija przez kotka lepki papier, a na końcu wskakuje z pieczątką FRAGILE
	function RU.i3pakow(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i3rozwija" then
			w.kx, w.ky = 0, 0
			if w.t < .25 then obrot(w, G.cel(w, dx, dy), 600 * dt)
			elseif w.kro == 0 then
				w.kro = 1 local a, b = G.kier(w.rot) local n = 0 for i = 1, 6 do if G.zajete(w.x + a * i * 1.7, w.y + b * i * 1.7) then break end n = i end
				if n > 0 then local x, y, r = w.x, w.y, w.rot Be.pas(x, y, r, n * 1.7 + .5, 1.05, .6, sila(w, 13, 18), w, function() G.dzwiek("papier", 1, 1.2) G.dzwiek("g_p3smig", .5, 1.5) for i = 1, n do local X, Y = x + a * (i - .2) * 1.7, y + b * (i - .2) * 1.7 table.insert(N.poc, { typ = "i3papier" .. kl(r), x = X, y = Y, z = 0, t = -i * .03, dl = 1.7, stoi = true, kto = w }) if i % 2 == 1 then Be.kaluza(X, Y, 1.05, 1.6, { ef = "lep", kolor = O.c(ZL), moc = .1 }) end end end, { od = .6, ef = "lep", kolor = cCZ }) end
			end
			if w.t > 1.25 then stan(w, "i3skok") end
		elseif st == "i3skok" then
			if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) local q = min(6.5, d) w.sx, w.sy = d > .1 and dx / d * q or 0, d > .1 and dy / d * q or 0 G.dzwiek("g_smiechK", .8, 1.6) Be.strefa(w.x + w.sx, w.y + w.sy, 2, .62, sila(w, 20, 27), w, function(X, Y) G.wstrzas(3) G.dzwiek("wielkie", .5, 1.5) sypnij(X, Y, 1.4, 12, { CZ, SNJ, ZL }, 5) table.insert(N.poc, { typ = "i3stemp", x = X, y = Y, z = 0, t = 0, dl = 1.6, stoi = true, kto = w, fr = function(p) return p.t < .1 and 0 or 1 end }) end, cCZ) end
			if w.t < .62 then G.rusz(w, w.sx * dt / .62, w.sy * dt / .62) w.z = sin(min(1, w.t / .62) * pi) * 2 else w.z = 0 end
			if w.t > .95 then w.z = 0 stan(w, "i3klei") end
		elseif st == "i3klei" then w.z = 0 w.kx, w.ky = 0, 0 if w.t > 1.6 then stan(w, "stoi") w.odp = los(1, 1.8) end
		elseif gon then
			local got = odpocznij(w, dt, .5) w.z = 0 obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 8.4 then stan(w, "i3rozwija") return end
			if d > 6 then w.stan = "idzie" gonKota(w, dx, dy, 5.4, dt) elseif d < 3 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	Bo.start(N, RU)
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local stoi, bieg = floor(czas * 5 + w.faza) % 4, floor(w.faza) % 8
	local an, f = "stoi", stoi
	if st == "idzie" then an, f = "idzie", bieg end
	if ty == "i3rozek" then
		if st == "i3rzuca" then an, f = "rzuca", w.t < .3 and 0 or w.t < .72 and 1 or w.t < 1.14 and 2 or 3 elseif st == "i3pusty" or st == "oglusz" then an, f = "pusty", st == "oglusz" and floor(czas * 6) % 2 or w.t > 1.45 and 3 or w.t > 1.1 and 2 or floor(czas * 6) % 2 end
		return duszek(`i3rozek{an}{r}{f}`, L.rozek, r * 22.5, an, f)
	elseif ty == "i3balw" then
		if st == "i3zdej" then an, f = w.t < .92 and "zdejmuje" or "rzuca", w.t < .92 and floor(czas * 8) % 2 or 0 elseif st == "i3szuka" then an, f = "szuka", floor(czas * 14) % 8 end
		return duszek(`i3balw{an}{r}{f}`, L.balw, r * 22.5, an, f)
	elseif ty == "i3mors" then
		if st == "i3unosi" then an, f = w.t < .86 and "unosi" or "wbija", 0 elseif st == "i3tkwi" or st == "oglusz" then an, f = w.t < .14 and "wbija" or "tkwi", w.t < .14 and 0 or floor(czas * 7) % 4 end
		return duszek(`i3mors{an}{r}{f}`, L.mors, r * 22.5, an, f)
	elseif ty == "i3nart" then
		if st == "idzie" then an, f = "jedzie", floor(czas * 6) % 4 elseif st == "i3slalom" then an, f = "slalom", (w.i_ or floor(w.t / .18)) % 2 elseif st == "i3lezy" or st == "oglusz" then an, f = "lezy", floor(czas * 6) % 4 end
		return duszek(`i3nart{an}{r}{f}`, L.narciarz, r * 22.5, an, f)
	elseif ty == "i3zamr" then
		local z = w.hp < w.mhp * .5 and 2 or 1 f = max(0, floor(min(3.9, w.t / (w.co or 2.4) * 4))) return duszek(`i3zamr{f}{z}`, L.zamr, f, z)
	elseif ty == "i3pakow" then
		if st == "i3rozwija" then an, f = "rozwija", 0 elseif st == "i3skok" then an, f = "skacze", w.t < .5 and 0 or 1 elseif st == "i3klei" or st == "oglusz" then an, f = "klei", floor(czas * 7) % 4 end
		return duszek(`i3pakow{an}{r}{f}`, L.pakow, r * 22.5, an, f)
	end
	f = st == "i3slizg" and w.t > .2 and w.t < .95 and 8 or floor(czas * 12 + w.faza) % 8
	return duszek(`i3kost{r}{f}`, L.kostka, r * 22.5, f)
end
-- co policzyć zawczasu; boss na końcu
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	local LI = {
		{ "i3rozek", L.rozek, { stoi = 4, idzie = 8, rzuca = 4, pusty = 4 } }, { "i3balw", L.balw, { stoi = 4, idzie = 8, zdejmuje = 2, rzuca = 1, szuka = 8 } }, { "i3nart", L.narciarz, { stoi = 4, jedzie = 4, slalom = 2, lezy = 4 } }, { "i3mors", L.mors, { stoi = 4, idzie = 8, unosi = 1, wbija = 1, tkwi = 4 } },
	}
	if O.gdzie == "pie3" then Bo.zadania(d) table.insert(LI, { "i3pakow", L.pakow, { stoi = 4, idzie = 8, rozwija = 1, skacze = 2, klei = 4 } }) end
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for r = 0, 15 do for f = 0, 8 do d(`i3kost{r}{f}`, L.kostka, r * 22.5, f) end end
	for f = 0, 3 do d(`i3zamr{f}1`, L.zamr, f, 1) end
end
-- pada śnieg, a między płatkami snują się okruchy zorzy
local function platek(f) local o = R.model(45, 1) if f < 3 then for i = 0, 1 do o:at(0, 0, .08, 0, 1, 0, f * 30 + i * 90):m(0, 0, -.9, .5, .5, 1.8, f == 1 and LOK or SNJ) end o:m(0, 0, .5, .8, .6, .7, PAP) else o:m(0, 0, 0, .8 - f % 2 * .3, .8, .8 + f % 2 * .7, f < 5 and ZOJ or ZFJ) end return R.duszek(o, { prog = .95 }) end
function L.pyl(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 6 + .5), floor(widz.y / 6 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local t = czas * (.16 + h * .009) + h local gora = h % 5 == 0
		local f = gora and 3 + (h + floor(czas * 4)) % 4 or h % 3
		dodaj(duszek("i3pyl" .. f, platek, f), { x = a * 6 + sin(t * 2.3) * 2 + h % 5 - 2, y = b * 6 + cos(t * 1.7) * 1.8 + h % 3 }, gora and .4 + (t * 1.4) % 4 or 5 - (t * 2) % 4.9)
	end end
end

-- ---------- rzeczy krainy, głosy, tło ----------
local Rz = require(script.Parent.Pie3c)
for _, k in { "krata", "RUP", "RUPKOL", "rupiec", "oltarz", "SCHOWKI" } do L[k] = Rz[k] end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P3.MOWA, Rz.P3.KOT, Rz.P3.RADAK, Rz.Z3
L.GLOSY = require(script.Parent.Pie3g)
-- ---------- legowisko ----------
for k, t in Bo.T do L.T[k] = t end
for k, f in Bo.POC do L.POC[k] = f end
L.SCENKI, L.SMIERC = Bo.SCENKI, Bo.SMIERC
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.BOSS, L.WEJ = Bo.BOSS, Bo.WEJ
L.RADA = Bo.RADA
return L
