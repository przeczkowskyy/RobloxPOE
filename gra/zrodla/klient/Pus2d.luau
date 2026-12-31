--!native
--!optimize 2
-- Wygląd PURRKHANA, dżina trzech życzeń (0,1 klocka, przód patrzy na -y): cały dżin, ogromna twarz i dłonie z trzeciego życzenia, lampy, złote posągi i rzeczy ze stołu. Walka jest w Pus2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZC, ZJ, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.blyskj, PAL.blysk
local function owal(o, x, y, z, w, d, h, c) o:m(x, y, z, w, d * .52, h, c) o:m(x, y, z, w * .56, d, h, c) o:m(x, y, z, w * .84, d * .84, h, c) end
local function kula(o, x, y, z, r, c, cj) for i = 0, 4 do local q = (i + .5) / 5 * 2 - 1 local w = math.sqrt(1 - q * q) * 2 * r owal(o, x, y, z + i * 2 * r / 5, w, w, 2 * r / 5 + .1, i == 4 and cj or c) end end
D.SK = 2.5
-- dym prawie nie rzuca cienia: zamiast niego okrągła plama prosto pod spodem, po której widać, gdzie dżin albo dłoń naprawdę jest
local function plama(s, rx, ry)
	local w, h = rx * 2 + 1, ry * 2 + 1 local b = buffer.create(w * h)
	for y = -ry, ry do for x = -rx, rx do if (x / rx) ^ 2 + (y / ry) ^ 2 <= 1 then buffer.writeu8(b, (y + ry) * w + x + rx, 1) end end end
	s.sh, s.sw, s.shh, s.sx, s.sy = b, w, h, -rx, -ry
	return s
end
-- barwy: 0 dym, 1 deszcz (gogle), 2 złoto (cały ze złota, ciemne okulary), 3 ogromny
local FU = {
	[0] = { A = PAL.p2dym, C = PAL.p2dymc, J = PAL.p2dymj, B = PAL.pustka, O = BL, kam = PAL.ppurpura, tur = PAP, turj = PAL.p2plytc },
	[1] = { A = PAL.p2kaf, C = PAL.p2kafc, J = PAL.p2wodaj, B = PAP, O = BL, kam = PAL.pindygo, tur = PAP, turj = PAL.p2plytc },
	[2] = { A = ZL, C = ZC, J = ZJ, B = ZJ, O = PAP, kam = PAL.czer, tur = PAP, turj = PAL.p2plytc },
	[3] = { A = PAL.p2dym, C = PAL.p2dymc, J = PAL.p2dymj, B = PAL.pustka, O = BL, kam = PAL.ppurpura, tur = PAP, turj = PAL.p2plytc },
}
-- głowa: oczy = "ot" otwarte, "zly" zmrużone, "sm" roześmiane, "zaw" zawroty; pysk 0..2 (2 = szeroko otwarty), dm = nadęte policzki
local function glowa(h, wy, oczy, pysk, dm)
	local F = FU[wy]
	owal(h, 0, .4, 0, 12, 9.6, 1.4, F.C) owal(h, 0, .2, 1.2, 13.4, 10.4, 6, F.A) h:m(0, .4, 7, 11, 8.6, 1.6, F.A)
	-- policzki, pyszczek i wąsy podkręcone jak u wezyra
	for q = -1, 1, 2 do
		local p = dm and 1.5 or 0
		h:m(q * (5.6 + p * .4), -2.4 - p * .3, .8, 3 + p, 5 + p, 3.8 + p, F.J) h:m(q * 7.2, -1.4, 1.6, 1.8, 3.6, 2.2, F.J)
		h:m(q * 1.9, -5.4, 1.9, 3.6, 2.2, 2.4, F.B)
		h:m(q * 3.6, -6.4, 1.9, 4, .9, 1.1, F.C) h:m(q * 5.8, -6.2, 2.2, 1.6, .9, 1.7, F.C) h:m(q * 6.8, -6, 3.4, 1.1, .9, 1.7, F.C) h:m(q * 6, -6, 4.8, 1.3, .9, .8, F.C)
	end
	h:m(0, -6.5, 3.8, 1.9, .8, 1.3, PAL.p2flamc)
	if pysk > 0 then
		h:m(0, -5.2, -.6 - pysk * .9, 5.6, 2.2, 1.7 + pysk * 1.3, INK) h:m(0, -5.8, -.4 - pysk * .9, 3, 1.4, .9, PAL.p2lotos) for q = -1, 1, 2 do h:m(q * 1.9, -6.5, .5, .9, .5, 1.4, PAP) end h:m(0, -4.6, -1.8 - pysk * .9, 6.4, 3, 1.4, F.B)
	else h:m(0, -5, 0, 4.6, 2, 2, F.B) h:m(0, -6.6, 1.3, 3.4, .4, .5, INK) for q = -1, 1, 2 do h:m(q * 2, -6.5, .7, .7, .4, 1, PAP) end end
	-- broda splecona złotym kółkiem
	local bz = pysk > 0 and -pysk * .9 or 0
	h:m(0, -4.8, -3 + bz, 3.4, 2.4, 3, F.C) h:m(0, -5, -4 + bz, 2.6, 2.6, 1, ZL) h:m(0, -5, -6.4 + bz, 1.8, 1.8, 2.6, F.C)
	-- oczy
	for q = -1, 1, 2 do
		if wy == 2 then h:m(q * 3, -5.5, 4.2, 4.6, .8, 2.6, INK) h:m(q * 3.6, -6, 5.6, 1.4, .3, .6, PAP) h:m(q * 6, -3, 5.8, .8, 5.6, .8, INK)
		elseif oczy == "sm" then h:m(q * 3, -5.3, 4.6, 3.4, .5, .9, INK) h:m(q * 3, -5.4, 5.4, 1.8, .5, .8, INK)
		elseif oczy == "zaw" then h:m(q * 3, -5.3, 3.8, 3.6, .5, 3.4, PAP) h:m(q * 3, -5.6, 4.4, 2.4, .4, 2.2, INK) h:m(q * 3, -5.8, 5, 1.2, .4, 1, PAP)
		else
			h:m(q * 3, -5.2, 3.8, 4, .5, 3.6, INK) h:m(q * 3, -5.5, 4.1, 3.2, .5, oczy == "zly" and 1.9 or 2.8, F.O) h:m(q * 2.8, -5.8, 4.1, .9, .4, oczy == "zly" and 1.9 or 2.8, INK) h:m(q * 3.6, -5.9, 5.2, .7, .3, .7, PAP)
			h:at(q * .3, -.53, .74, 0, 1, 0, q * (oczy == "zly" and -20 or 10)):m(0, 0, 0, 4.4, 1, 1.1, F.C)
		end
		if wy == 1 and oczy ~= "zaw" then h:m(q * 3, -6, 3.4, 4.6, .5, .7, PAL.czer) h:m(q * 3, -6, 7, 4.6, .5, .7, PAL.czer) h:m(q * 5.2, -5.9, 3.6, .7, .7, 4, PAL.czer) h:m(q * 6.6, -2.4, 4.8, .5, 7, 1.2, PAL.czer) end
		-- uszy wystają spod turbanu, w jednym złoty kolczyk
		local u = h:at(q * .56, .06, .66, 0, 1, 0, q * 34) u:m(0, 0, 0, 4.2, 2.2, 3, F.A) u:m(0, 0, 2.8, 3, 2, 2, F.A) u:m(0, 0, 4.6, 1.6, 1.6, 1.4, F.C) u:m(0, -1.1, .4, 2.4, .5, 3, PAL.roz)
		if q > 0 then u:m(2.2, 0, 1, .8, 2.4, .8, ZL) u:m(2.4, 0, -1.2, .8, .8, 2.6, ZL) u:m(2.4, 0, -1.8, .8, 2.4, .8, ZL) end
	end
	-- turban, klejnot i pióro
	owal(h, 0, .6, 7.8, 12.6, 11, 2.4, F.tur) owal(h, 0, .6, 10, 13, 11.6, 2.4, F.tur) h:at(0, -.42, .9, 0, 1, 0, 13):m(0, 0, 0, 11.4, 2, 1.5, F.turj) h:at(0, -.3, 1.12, 0, 1, 0, -12):m(0, -1.4, 0, 11, 2, 1.4, F.turj)
	owal(h, 0, .8, 12.2, 10, 9, 2, F.tur) owal(h, 0, 1, 14, 6, 5.4, 1.6, F.turj) h:m(0, 1, 15.4, 2.2, 2.2, 1.4, ZL)
	h:m(0, -5.8, 9.2, 4, 1, 4, ZL) h:m(0, -6.2, 9.8, 2.6, .9, 2.8, wy == 2 and PAL.pturkusj or PAL.czer) h:m(-.5, -6.6, 11.2, .8, .4, .8, PAP)
	local p = h:at(0, -.46, 1.26, 0, 1, 14, 8) p:m(0, 0, 0, 1.4, .9, 3.4, PAL.pturkus) p:m(.3, 0, 3, 2.4, .9, 3, PAL.pturkus) p:m(.3, -.3, 4, 1.2, .8, 1.6, ZL) p:m(.8, .2, 5.6, 1.6, .9, 1.6, PAL.pturkusj)
end
D.glowa = glowa
-- ręka: a1 = w przód (ujemne: do przodu i w górę), a2 = w bok, b1, b2 = zgięcie i skręt przedramienia, dlon = "piesc", "otw", "dym" (dłoń rozpłynęła się w dym), "palec"
local function reka(b, q, F, a)
	local r = b:at(q * .74, .02, .88, 0, 1, a[1], q * -a[2])
	owal(r, 0, 0, -2.2, 5, 5, 4.6, F.A) r:m(0, 0, 1.4, 5.4, 5.2, 1.4, F.kam) r:m(0, 0, 1, 5.8, 5.6, .7, ZL) r:m(0, 0, -6, 3.8, 4, 5, F.A)
	local p = r:at(0, 0, -.56, q * -(a[4] or 0), 1, a[3])
	p:m(0, 0, -3.4, 3.6, 3.8, 4.4, F.A) owal(p, 0, 0, -5.6, 5, 5, 2.4, ZL) owal(p, 0, 0, -4.8, 5.3, 5.3, .7, PAL.pturkus)
	local d = a[5] or "piesc"
	if d == "dym" then owal(p, 0, 0, -7.4, 4, 4, 2, F.A) owal(p, .5, 0, -9, 3, 3, 1.7, F.J) owal(p, -.4, .4, -10.2, 1.7, 1.7, 1.4, F.J)
	elseif d == "piesc" then owal(p, 0, 0, -9.4, 5, 5.2, 4, F.A) for i = -1, 1 do p:m(i * 1.5, -2.3, -9.2, 1.2, 1, 1.8, F.J) end
	else
		owal(p, 0, 0, -8.4, 4.8, 3.4, 3, F.A) p:m(0, -1.7, -8, 2.4, .5, 1.8, PAL.roz)
		for i = -1, 1 do if d == "otw" or i == 0 then p:m(i * 1.7, 0, -11, 1.4, 1.7, 3, F.A) p:m(i * 1.7, 0, -11.7, 1, 1.1, 1, F.J) end end p:m(-q * 2.9, -.4, -8.6, 1.4, 1.6, 2.4, F.A)
	end
end
-- pozy: { tułów w przód, w bok, skręt, głowa, oczy, pysk, lewa ręka, prawa ręka, o ile wyżej }
local ZAL = { { -34, 12, -74, 62, "piesc" }, { -44, 12, -70, 66, "piesc" } }
local POZY = {
	stoi = function(f) local s = ({ 0, 1, 2, 1 })[f + 1] return -4, 0, 0, 2 + s, f == 3 and "sm" or "ot", 0, { -34 - s, 12, -74, 62 }, { -46 - s, 12, -72, 66 }, s * .35 end,
	idzie = function(f) local s = ({ 0, 1, 0, -1 })[f + 1] return 16, s * 5, 0, -8, "zly", 0, { 34 + s * 6, 26, -30, 0, "otw" }, { 34 - s * 6, 26, -30, 0, "otw" }, abs(s) * .5 end,
	rozklada = function(f) return -8 - f * 4, 0, 0, 0, "zly", f, { -20, 78 + f * 14, -16, 0, "dym" }, { -20, 78 + f * 14, -16, 0, "dym" }, .6 end, -- dłonie znikają w dymie i wychodzą z kół obok kotka
	klaszcze = function(f) return 14, 0, 0, -4, "sm", 1, { -74, 6 - f * 6, -18, 0, "dym" }, { -74, 6 - f * 6, -18, 0, "dym" }, 0 end,
	zyczy = function(f) return -14, 0, 0, -10, f == 0 and "ot" or "sm", 2, { -168, 30 + f * 10, -8, 0, "otw" }, { -168, 30 + f * 10, -8, 0, "otw" }, 1.4 + f * .5 end,
	smiech = function(f) local s = f % 2 return -10 - s * 8, s * 4 - 2, 0, -8 - s * 6, "sm", 2, { -30, 26, -92, 50, "otw" }, { -30, 26, -92, 50, "otw" }, s * .8 end,
	oglusz = function(f) return 26, f * 8 - 4, 0, 22, "zaw", 1, { -26, 14, -14, 0, "otw" }, { -20, 18, -10, 0, "otw" }, -1.6 end,
	skacze = function(f) return f == 0 and -26 or 58, 0, 0, f == 0 and -20 or -20, "zly", 2, { -176, 14, -4, 0, "piesc" }, { -176, 14, -4, 0, "piesc" }, 0 end,
	macha = function(f) local s = ({ 0, 1, 2, 1 })[f + 1] return -6, (s - 1) * 6, (s - 1) * 16, 0, "sm", s % 2, { -110 - s * 24, 24, -30, 0, "palec" }, { -158 + s * 24, 24, -30, 0, "palec" }, s * .4 end, -- dyryguje
	rzuca = function(f) return f == 0 and -12 or 18, 0, f == 0 and 30 or -24, 0, "sm", 1, { -40, 30, -60, 40, "piesc" }, f == 0 and { 60, 40, -70, 0, "otw" } or { -112, 10, -6, 0, "otw" }, .4 end,
	pcha = function(f) return f == 0 and -14 or 24, 0, 0, 0, "zly", 1, f == 0 and { 30, 20, -80, 0, "otw" } or { -88, 4, -4, 0, "otw" }, f == 0 and { 30, 20, -80, 0, "otw" } or { -88, 4, -4, 0, "otw" }, 0 end,
}
-- cały dżin; sk = jaka część wielkości (1 = zwykły), przy wsysaniu i wejściu mniejszy
function D.dzin(rot, an, f, wy, sk)
	local F = FU[wy or 0]
	local o = R.model(rot, D.SK * (sk or 1))
	local tul, bok, skr, gl, oczy, pysk, L, P, wz = POZY[an](f)
	-- ogon z dymu: spirala, która zwęża się do ziemi
	local n = 6
	for i = 0, n - 1 do
		local e = i / (n - 1) local a = e * 5 + f * pi / 2 local r = (1 - e) * 1.7
		owal(o, cos(a) * r, sin(a) * r + .5, i * 2, 2.6 + e * 6, 2.6 + e * 5.2, 2.2, i % 2 == 0 and F.A or F.J)
	end
	for i = 0, 2 do local a = i * 2.1 + f * pi / 2 o:m(cos(a) * (2.6 + i), sin(a) * (2.6 + i) + .5, 1 + i * 2.6, 1.8, 1.8, 1.5, F.J) end
	local b = o:at(0, .04, (12 + wz) * .1, skr, 1, tul, bok)
	-- szarfa, brzuch, klatka, rozpięta kamizelka
	owal(b, 0, 0, -1.6, 9.6, 8, 2, F.C) owal(b, 0, 0, -.2, 10, 8.4, 2, PAL.czer) b:m(-3, -4.4, -4, 2, .9, 5.4, PAL.czer) b:m(-3, -4.5, -4.4, 2.2, .9, .9, ZL) b:m(0, -4.4, 0, 3, .8, 1.7, ZL)
	owal(b, 0, 0, 1.8, 10.8, 8.2, 4, F.A) owal(b, 0, 0, 5, 14, 8.8, 5, F.A) b:m(0, 0, 9.6, 11, 6.8, 1.4, F.A) b:m(0, -4.4, 2.4, 4.6, .8, 6.4, F.B) b:m(0, -4.7, 6.6, 6, .7, 2, F.B)
	for q = -1, 1, 2 do b:m(q * 5.4, 0, 2, 3.4, 9.2, 8, F.kam) b:m(q * 3.8, -4.7, 2, .9, .7, 8.2, ZL) b:m(q * 5.6, 0, 1.6, 3.8, 9.5, .9, ZL) end b:m(0, 4.3, 2, 10, .9, 8, F.kam) b:m(0, 4.8, 4, 4, .5, 4, ZL)
	owal(b, 0, -.2, 10.4, 9.4, 7.8, 1.5, ZL) for i = -2, 2 do b:m(i * 1.8, -4 + abs(i) * .4, 9.2, 1.2, .8, 1.6, i % 2 == 0 and PAL.pturkus or ZL) end
	reka(b, -1, F, L) reka(b, 1, F, P)
	local h = b:at(0, -.1, 1.2, 0, 1, gl - tul * .7, an == "oglusz" and 6 or 0)
	glowa(h, wy or 0, oczy, pysk)
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .7 h:m(cos(a) * 9, sin(a) * 9, 17 + i % 2 * 1.4, 2, 2, 2, i % 2 == 0 and ZL or ZJ) end end
	return plama(R.duszek(o, { prog = .75, cien = false }), floor(36 * (sk or 1)), floor(21 * (sk or 1)))
end
-- płynie pod wodą: nad powierzchnię wystają uszy, turban z piórem i gogle; f 0..3
function D.pletwa(rot, f)
	local o = R.model(rot, D.SK)
	local b = o:at(0, 0, -.78 + ({ 0, .05, .1, .05 })[f + 1], 0, 1, 6)
	glowa(b, 1, "ot", 0)
	return R.duszek(o, { prog = .75, cien = false })
end
-- ściągany do lampy: wąski lej z dymu z głową na górze; e = 0..3 (coraz mniejszy)
function D.lej(e, wy, f)
	local F = FU[wy] local k = ({ 1, .8, .55, .3 })[e + 1]
	local o = R.model(45, D.SK)
	for i = 0, 8 do local q = i / 8 local a = i * .9 + f * 1.5 owal(o, cos(a) * q * 2.2 * k, sin(a) * q * 2.2 * k, 4 + i * 2.2 * k, 1.4 + q * 8 * k, 1.4 + q * 8 * k, 2.4 * k, i % 2 == 0 and F.A or F.J) end
	local h = o:at(0, 0, (4 + 20 * k) * .1, f * 40, k, -10, f * 10 - 15) glowa(h, wy, "zaw", 2)
	for q = -1, 1, 2 do h:m(q * 9, 0, 4, 3, 3, 9, F.A) h:m(q * 9, 0, 12, 4, 4, 4, F.J) end
	return R.duszek(o, { prog = .75, cien = e > 1 })
end
-- pęka jak balon (śmierć): kulka z głową, która lata po arenie
function D.balon(rot, f, sk)
	local o = R.model(rot, D.SK * sk) local F = FU[0]
	local b = o:at(0, 0, .9, 0, 1, f * 14, f * 10 - 5) kula(b, 0, 2, -3, 6, F.A, F.J) b:m(0, 9, 2, 2, 3, 2, F.C) b:m(0, 11, 1.4, 3.4, 1.4, 3.4, F.J)
	for q = -1, 1, 2 do b:m(q * 6.6, 0, 1, 3, 3, 3, F.A) end
	glowa(b:at(0, -.3, .5, 0, .9, 0, 0), 0, "zaw", 2, true)
	return R.duszek(o, { prog = .75 })
end

-- ---------- trzecie życzenie: twarz za krawędzią areny i dwie dłonie ----------
-- an: ot 2, zly 1, sm 2, dmucha 2, au 1
function D.twarz(an, f)
	local o = R.model(45, 5.1) local F = FU[3]
	for q = -1, 1, 2 do kula(o, q * 8.6, 3, -2.4, 3.4 + f * .2, F.A, F.J) kula(o, q * 12.4, 3.6, -2.6, 2.5, F.J, F.B) kula(o, q * 5.4, 1, -2.6, 2.6, F.C, F.A) end
	owal(o, 0, 2.6, -1, 13, 8, 3.6, F.kam) owal(o, 0, 2.2, 2.6, 11, 8, 1.2, ZL)
	glowa(o:at(0, 0, .52 + f * .04, 0, 1, an == "au" and -12 or an == "sm" and -4 or 6), 3, an == "au" and "zaw" or an == "sm" and "sm" or an == "ot" and "ot" or "zly", an == "sm" and 1 + f or an == "au" and 2 or 0, an == "dmucha")
	return R.duszek(o, { prog = 1.1, cien = false })
end
-- dłoń: q = -1 lewa, 1 prawa. an: wisi 2 (palce w dół, czeka), plaska 2 (pionowo, wnętrzem do przodu; 0 zamach, 1 klaśnięcie), pstryk 3 (0-1 palec napięty, 2 wyprostowany), piesc 1, puka 2 (1 = palce w ziemi), brzeg 1 (kantem, zgarnia), au 2
local function palec(b, x, y, z, a1, a2, dl, F, gr) local p = b:at(x * .1, y * .1, z * .1, 0, 1, a1) p:m(0, 0, 0, gr, gr, dl * .56, F.A) local s = p:at(0, 0, dl * .052, 0, 1, a2) s:m(0, 0, 0, gr * .94, gr * .94, dl * .5, F.A) s:m(0, 0, dl * .44, gr * .8, gr * .8, .9, F.J) s:m(0, gr * .44, dl * .3, gr * .5, .5, dl * .2, F.B) return s end
function D.dlon(rot, q, an, f)
	local o = R.model(rot, 4) local F = FU[3]
	local z, t1, t2 = 2, 0, 0
	-- układ dłoni: palce rosną w górę (+z), wnętrze patrzy na -y; b obraca całość
	local b
	if an == "plaska" then b = o:at(0, 0, .5, 0, 1, f == 0 and -14 or 4)
	elseif an == "wisi" then b = o:at(0, .3, 1.9 + f * .08, 0, 1, 112)
	elseif an == "puka" then b = o:at(0, .3, f == 0 and 1.9 or 1.15, 0, 1, f == 0 and 100 or 128)
	elseif an == "piesc" then b = o:at(0, 0, .35, 0, 1, 40)
	elseif an == "brzeg" then b = o:at(0, .2, .62, 0, 1, 88, q * 82)
	elseif an == "au" then b = o:at(0, 0, .6, 0, 1, -24, f * 20 - 10)
	else b = o:at(0, .4, .75, 0, 1, 82) end
	-- mankiet, nadgarstek z bransoletą, śródręcze z poduszką łapy
	owal(b, 0, .4, -7.4, 6.4, 6, 3, F.J) owal(b, 0, .4, -5, 7.2, 6.6, 2.6, ZL) owal(b, 0, .4, -4.2, 7.6, 7, .8, PAL.pturkus) b:m(0, -3, -4.6, 2, 1, 1.8, PAL.czer)
	b:m(0, .3, -2.6, 7.4, 4.4, 2, F.A) b:m(0, .3, -1, 9.4, 4.6, 7.4, F.A) b:m(0, .3, .4, 10, 4.2, 5, F.A) b:m(0, -2.2, .2, 5.4, .8, 3.8, PAL.p2lotos) b:m(0, -2.3, 3.4, 3.4, .7, 1.4, PAL.p2lotos)
	for i = -1, 1 do b:m(i * 3, 2.8, 4.8, 2, .8, 1.8, F.C) end
	local zg = an == "piesc" and 88 or 0
	for i = -1, 1 do
		local a1, a2 = zg, zg
		if an == "wisi" then a1, a2 = 18 + abs(i) * 6 + f * 6, 26 elseif an == "puka" then a1, a2 = f == 0 and 8 or 0, 14 elseif an == "au" then a1, a2 = -16 + i * 10, -10 elseif an == "plaska" then a1, a2 = f == 0 and -12 or 2, f == 0 and -8 or 3
		elseif an == "pstryk" then if i == 0 then a1, a2 = f == 2 and -8 or 86, f == 2 and -4 or 70 else a1, a2 = 88, 88 end end
		local s = palec(b, i * 3.2, .3, 6, a1, a2, 8.6 - abs(i) * 1, F, 2.7)
		if i == -q then s:m(0, 0, .6, 3.2, 3.2, 1.1, ZL) s:m(0, 1.6, .4, 1.8, 1, 1.5, PAL.czer) end
	end
	local k = b:at(-q * .44, -.05, .14, 0, 1, an == "piesc" and 40 or an == "pstryk" and (f == 2 and 10 or 50) or 14, -q * (an == "piesc" and 6 or 44)) k:m(0, 0, 0, 2.9, 2.9, 4, F.A) k:m(0, 0, 3.6, 2.6, 2.6, 2.4, F.A) k:m(0, 0, 5.8, 2.2, 2.2, .8, F.J)
	if an == "pstryk" and f == 1 then for i = 0, 2 do b:m(i * 1.6 - 1.6, -5 - i % 2, 8 + i, .8, .8, 1.4, BL) end end
	return plama(R.duszek(o, { prog = .9, cien = false }), 42, 25)
end
-- kłąb dymu: przedramię ogromnych rąk, smuga od lampy; f 0..3, w = wielkość 1..4
function D.dym(f, w, wy)
	local o = R.model(f * 22, .55 + w * .42) local F = FU[wy or 0]
	kula(o, 0, 0, 0, 5, F.A, F.J) kula(o, 3.6, 1, 1 + f % 2, 3, F.J, F.B) kula(o, -3.4, -1.4, .6 + (f + 1) % 2, 3.2, F.A, F.J) kula(o, .6, -3.6, 0, 2.6, F.C, F.A)
	return R.duszek(o, { prog = .8, cien = false })
end
-- pięść z dymu, która wychodzi z dywanika obok kotka; rot = dokąd bije
function D.piesc(f)
	local o = R.model(f * 45, 2.5) local F = FU[0]
	local b = o:at(0, 0, .55) owal(b, 0, 9, .4, 3, 3, 3, F.J) owal(b, 0, 6.6, 0, 4, 4, 4, F.A) b:m(0, 4, -.6, 5.4, 2.4, 5.4, ZL) b:m(0, 4, 1, 5.7, 2.6, 1.4, PAL.pturkus)
	b:m(0, 0, -.6, 6.4, 6, 6, F.A) b:m(0, 0, 0, 7.2, 5, 4.8, F.A) for i = -1, 1 do b:m(i * 2.1, -3.2, 1.6, 1.8, 1.4, 3, F.J) end b:m(0, -3.3, -.2, 5.4, 1.2, 1.6, F.C)
	return R.duszek(o, { prog = .8, cien = false })
end
-- latający dywanik, z którego wysuwa się pięść; f 0..3 (faluje)
function D.dywanik(f)
	local o = R.model(0, 2)
	for i = -2, 2 do local z = 1 + sin(i * 1.2 + f * pi / 2) * .5 o:m(i * 3.2, 0, z, 3.3, 11, .9, i % 2 == 0 and PAL.ppurpura or PAL.czer) o:m(i * 3.2, 0, z + .85, 3.3, 8, .25, i == 0 and ZL or PAL.pindygo) for q = -1, 1, 2 do o:m(i * 3.2, q * 6, z, 2, 1, .7, ZL) end end
	return R.duszek(o, { prog = .6 })
end

-- ---------- lampy ----------
-- an: 0 stoi, 1 drży, 2 śmieje się (zła), 3 dymi (prawdziwa); f = klatka
function D.lampa(an, f, sk)
	local o = R.model(an == 1 and (f % 2) * 8 - 4 or 0, 2.1 * (sk or 1))
	local b = an == 1 and o:at(0, 0, (f % 2) * .05, 0, 1, 0, (f % 2) * 12 - 6) or an == 2 and o:at(0, 0, (f % 2) * .12, 0, 1, (f % 2) * -12) or o:at(0, 0, 0)
	owal(b, 0, 0, 0, 7.4, 7.4, 1.4, ZC) owal(b, 0, 0, 1.4, 4, 4, 1, ZL) owal(b, 0, 0, 2.2, 10, 9, 1.4, ZC) owal(b, 0, 0, 3.4, 13, 11.4, 3.4, ZL) owal(b, 0, 0, 6.6, 10.4, 9.2, 1.4, ZL) owal(b, 0, 0, 4.6, 13.4, 11.8, .9, PAL.pturkus)
	b:m(7.4, 0, 4, 4, 3.6, 2.6, ZL) b:m(9.8, 0, 5.4, 3, 3, 2.4, ZL) b:m(11.6, 0, 7.2, 2.6, 2.8, 1.8, ZC) b:m(12.4, 0, 8.6, 2, 2.2, .5, INK) -- dziobek
	b:m(-7.6, 0, 3.4, 1.8, 2, 1.6, ZC) b:m(-9, 0, 4, 1.6, 2, 4.4, ZC) b:m(-7.8, 0, 8, 3.4, 2, 1.4, ZC) -- ucho
	local w = b:at(0, 0, .8, 0, 1, an == 2 and -18 + f % 2 * 14 or 0, an == 3 and f % 2 * 8 or 0) owal(w, 0, 0, 0, 8, 7, 1.4, ZC) owal(w, 0, 0, 1.4, 4.6, 4.2, 1.2, ZL) w:m(0, 0, 2.4, 2.2, 2.2, 2, PAL.czer)
	-- śpiąca, roześmiana albo zwykła buźka
	for q = -1, 1, 2 do
		if an == 2 then b:m(q * 2.6, -5.9, 5.4, 2, .4, .7, INK) else b:m(q * 2.6, -5.9, 5.6, 1.7, .4, .6, INK) end
		for i = 0, 1 do b:m(q * (4 - i * 2), -5.8 - i * .1, 3.6, .9, .4, .7, PAL.czer) end
	end
	if an == 2 then b:m(0, -6, 3, 4, .5, 2, INK) b:m(0, -6.2, 3.2, 2.2, .4, .7, PAL.p2lotos) else b:m(0, -6, 4.2, 1.4, .4, .5, INK) end
	if an == 3 then owal(o, 12.4 + f % 2, 0, 9.6 + f, 2.4 + f * .4, 2.4, 2, PAL.p2dymj) owal(o, 13, 0, 12 + f, 1.8, 1.8, 1.6, PAL.p2dym) end
	return R.duszek(o, { prog = .6 })
end

-- ---------- złoto ----------
-- posąg kota z uniesioną łapą; f: 0 stoi, 1 w powietrzu, 2 wali łapą
function D.posag(f)
	local o = R.model(20, 1.85)
	if f ~= 1 then owal(o, 0, 0, 0, 11, 10, 1.4, ZC) end
	local z = f == 1 and 1.4 or f == 2 and .8 or 1.4
	owal(o, 0, 0, z, 9.4, 8, 6.6, ZL) o:m(0, -4, z + 1, 5, .8, 4.6, ZJ) o:m(0, -4.4, z + 2.4, 2.4, .6, 1.8, PAL.czer)
	owal(o, 0, -.4, z + 6.6, 9.8, 8, 6, ZL) for q = -1, 1, 2 do o:m(q * 3.2, 0, z + 12.4, 2.6, 2, 2.6, ZL) o:m(q * 3.2, -1, z + 12.6, 1.4, .5, 1.6, PAL.czer) o:m(q * 2, -4.6, z + 9.2, 1.8, .5, f == 0 and .6 or 1.7, INK) o:m(q * 2.6, -3.6, z - .4, 2.6, 3, 1.8, ZJ) end o:m(0, -4.8, z + 8.2, 1.2, .5, .7, PAL.czer) o:m(0, -4.7, z + 7.2, 2.6, .4, .5, INK)
	owal(o, 0, -.2, z + 6, 8.6, 7.4, .9, PAL.czer)
	local r = o:at(.48, -.12, (z + 6) * .1, 0, 1, f == 2 and 74 or f == 1 and -20 or -8) r:m(0, 0, 0, 2.8, 2.8, 6, ZL) r:m(0, 0, 5.4, 3.4, 3.4, 2.4, ZJ)
	o:m(-4.6, -2, z + 2, 2.4, 2.4, 4, ZL)
	return R.duszek(o, { prog = .55, hatch = true })
end
-- spadająca moneta z kocią łapą; f 0..7 (obraca się)
function D.moneta(f)
	local o = R.model(45, 1.5) local a = f * pi / 4 local w = max(.18, abs(cos(a)))
	for _, q in { { 1, .5 }, { .5, 1 }, { .84, .84 } } do o:m(0, 0, 4.4 - q[2] * 4.4, 8.8 * q[1] * w, 1.6, 8.8 * q[2], ZL) o:m(0, -.6, 4.4 - q[2] * 3.4, 6.8 * q[1] * w, 1, 6.8 * q[2], ZC) end
	if w > .5 then o:m(0, -1.2, 2.8, 2.6 * w, .5, 2, ZJ) for i = -1, 1 do o:m(i * 1.6 * w, -1.2, 5.2, 1 * w, .5, 1.1, ZJ) end end
	return R.duszek(o, { prog = .6 })
end
-- wielka moneta toczy się na kancie; f = kierunek (0..3 co 45 stopni) * 4 + obrót 0..3
function D.kolo(f)
	local r, k = f // 4, f % 4
	local o = R.model(r * 45, 3.1)
	for _, q in { { 1, .5 }, { .5, 1 }, { .84, .84 } } do o:m(0, 0, 6 - q[2] * 6, 2, 12 * q[1], 12 * q[2], ZL) for s = -1, 1, 2 do o:m(s * .9, 0, 6 - q[2] * 4.9, .7, 9.8 * q[1], 9.8 * q[2], ZC) end end
	local s = o:at(0, 0, .6, 0, 1, k * 22.5) for q = -1, 1, 2 do s:m(q * 1.4, 0, -2.6, .6, 3.6, 2.8, ZJ) for i = -1, 1 do s:m(q * 1.4, i * 2.2, 1, .6, 1.4, 1.6, ZJ) end end
	for i = 0, 7 do local a = i * pi / 4 + k * .39 o:m(0, cos(a) * 5.7, 5.6 + sin(a) * 5.7, 2.3, .9, .9, ZC) end
	return R.duszek(o, { prog = .8 })
end

-- ---------- woda ----------
-- wielka bańka; f 0..3 drży, 4..5 pęka
function D.banka(f)
	local o = R.model(0, 1)
	if f > 3 then for i = 0, 9 do local a, r = i * .628, f == 4 and 15 or 20 o:m(cos(a) * r, sin(a) * r, 16 + i % 3 * 8, 2.4, 2.4, 2.4, i % 2 == 0 and PAP or PAL.p2wodaj) end return R.duszek(o, { cien = false }) end
	-- sam obrys z odblaskami: w środku widać kotka
	local s = sin(f * pi / 2) * 1.2
	for i = 0, 27 do local a = i / 28 * 2 * pi local r = 17 + (i % 2 == 0 and s or -s) * .5 o:m(cos(a) * r * .7071, cos(a) * r * .7071, 19 + sin(a) * (17 - s * .4), 3, 3, 2.6, sin(a) > .5 and PAP or i % 5 == 0 and PAL.p2wodaj or PAL.p2woda) end
	o:m(-6, -8, 26, 4, 1.4, 4, PAP) o:m(-8, -10, 20, 2, 1.2, 3, PAP) o:m(6, 5, 8, 3, 1.4, 1.6, PAL.p2wodaj)
	return R.duszek(o, { prog = 9, cien = false })
end
-- słup fali; f 0..3 rośnie, 4..7 biegnie (grzywa się przewraca)
function D.fala(f)
	local o = R.model(45, 1.9)
	local h = f < 4 and ({ 2, 5, 9, 13 })[f + 1] or 13 + sin(f * pi / 2) * 1.2
	owal(o, 0, 0, 0, 17, 17, h * .4, PAL.p2kafc) owal(o, 0, -.6, h * .3, 15.6, 15.6, h * .4, PAL.p2woda) owal(o, 0, -1, h * .66, 14, 14, h * .24, PAL.p2wodaj)
	if f > 1 then for i = -2, 2 do local g = 1.4 + (i * 3 + f) % 4 * .9 o:m(i * 3, -5.6 + math.abs(i) * .8, h * .86, 3.2, 3.4, 1.6, PAP) o:m(i * 3, -7.4 + math.abs(i) * .9, h * .9 - g, 1.7, 1.4, g, PAP) if (i + f) % 2 == 0 then o:m(i * 2.6, 1.6 + i % 3, h * .9, 2, 1.4, .5, PAP) end end end
	return R.duszek(o, { prog = .6 })
end

-- niska woda, która płynie za grzywą fali; f 0..3
function D.piana(f)
	local o = R.model(45, 2.6)
	owal(o, 0, 0, 0, 23, 21, 1.6, PAL.p2kafc) owal(o, 0, 0, 1.4, 21, 19, 1.4, PAL.p2woda) owal(o, .6, .4, 2.6, 16, 14, .6, PAL.p2wodaj)
	for i = 0, 8 do local a = i * .7 + f * .4 local r = 4 + (i * 5 + f) % 7 o:m(cos(a) * r, sin(a) * r * .9, 2.8 + (i + f) % 2 * .5, 3 + i % 3, 1.4, .6, PAP) end
	return R.duszek(o, { prog = .8, cien = false })
end
-- bańka, która czeka na pasażera: w środku strzałki w górę, a pod spodem kałużka; f 0..3
function D.winda(f)
	local s = D.banka(f)
	local w, h, c1, c2 = s.w, s.h, R.u32(R.hx(PAP)), R.u32(R.hx(PAL.p2kafc))
	local mx = floor(-s.ox) local my = floor(-s.oy) - 33 -- środek bańki
	local function pk(x, y, c) if x >= 0 and y >= 0 and x < w and y < h then buffer.writeu32(s.col, (y * w + x) * 4, c) buffer.writeu8(s.z, y * w + x, 40) end end
	for i = 0, 1 do local y0 = my - 12 + i * 17 - f * 2 for q = 1, 2 do for x = -13, 13 do for y = abs(x) - (q == 1 and 2 or 0), abs(x) + (q == 1 and 8 or 6) do if q == 1 or abs(x) < 12 then pk(mx + x, y0 + y, q == 1 and c2 or c1) end end end end end
	return s
end

-- ---------- rzeczy na stole olbrzyma: 1 szklanka herbaty, 2 kostki cukru, 3 daktyl na talerzyku, 4 klucz, 5 serwetka ----------
function D.zeStolu(n)
	local o = R.model(n * 23, 2.4)
	if n == 1 then owal(o, 0, 0, 0, 14, 14, 1, PAP) owal(o, 0, 0, 1, 8, 8, 1, ZL) owal(o, 0, 0, 2, 7, 7, 5, PAL.pterak) owal(o, 0, 0, 7, 8.4, 8.4, 3, PAL.pterakj) owal(o, 0, 0, 10, 9, 9, 1.6, PAL.oslonaj) o:m(1, 0, 10, .8, .8, 6, PAL.stalj) o:m(0, -2, 11.4, 2.6, 2.6, .8, PAL.ppalma)
	elseif n == 2 then o:m(0, 0, 0, 6, 6, 5.4, PAP) o:m(5.4, 3, 0, 5.6, 5.6, 5, PAL.krem) o:m(1.4, .8, 5.2, 5.6, 5.6, 5, PAP)
	elseif n == 3 then owal(o, 0, 0, 0, 15, 15, 1.2, PAL.pturkus) owal(o, 0, 0, 1.2, 11, 11, .3, PAL.p2plyt) for i = 0, 2 do local s = o:at(i * .3 - .3, i % 2 * .3, .15, i * 60) owal(s, 0, 0, 0, 7, 3.8, 3.4, PAL.pterakc) s:m(0, 0, 3.2, 3, 1, .5, PAL.pterakj) end
	elseif n == 4 then o:m(0, 0, 0, 14, 1.8, 1.2, ZL) owal(o, -8, 0, 0, 6, 6, 1.2, ZL) owal(o, -8, 0, .2, 3, 3, 1.2, INK) o:m(5, -2, 0, 1.6, 3, 1.2, ZL) o:m(7, -2.4, 0, 1.4, 3.6, 1.2, ZL)
	else o:m(0, 0, 0, 12, 12, .7, PAL.czer) o:m(1, 1, .7, 9, 9, .7, PAL.czerj) o:m(-2, -2, 1.3, 5, 5, .9, PAP) end
	return R.duszek(o, { prog = .7 })
end
-- tabliczka „nieczynne” na lampie po walce
function D.tabliczka()
	local o = R.model(16, 1.5) o:m(0, 0, 0, 1.4, 1.4, 8, PAL.ppien) o:m(0, -1, 6, 13, 1.2, 6, PAL.wieko) o:m(0, -1.6, 6.6, 11.6, .4, 4.8, PAL.krem) for i = -2, 2 do o:m(i * 2.2, -2, i % 2 == 0 and 9.2 or 8.8, 1.4, .4, 1.4, INK) o:m(i * 2, -2, 7.2, 1.3, .4, .7, PAL.czer) end
	return R.duszek(o, { prog = .5 })
end
return D
