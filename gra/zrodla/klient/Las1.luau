--!native
--!optimize 2
-- Kraina leśna 1: SUNNY PLAINS, słoneczne łąki. Polne zwierzęta i owady: pszczoły, zając bokser, susłowy strzelec popcornu, świerszcz ze skrzypcami, baran taran, skunks i ul.
-- Boss (strach na wróble) mieszka w Las1b.luau, układ planszy w UkladLas1.luau, obraz planszy robi narzedzia/las/mapa_las1.py.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = require(script.Parent.Las1b) -- strach na wróble i jego słomiane kukły
local L = {}
L.N, L.MO, L.MAPA = "SUNNY PLAINS", 2.7, "trawa"
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local g = Random.new()

-- ---------- wygląd potworów (0,1 klocka, przód patrzy na -y) ----------
-- pszczoła: 0-3 leci, 4-5 podwija odwłok i mierzy, 6 pikuje, 7-8 leży na grzbiecie i kręci łapkami
function L.pszczola(rot, f)
	local o = R.model(rot, 1.5)
	local lezy, mierzy, leci = f > 6, f == 4 or f == 5, f == 6
	local b = o:at(0, 0, lezy and .62 or .12, 0, 1, leci and 34 or mierzy and -24 or -8, lezy and 180 or 0)
	b:m(0, -.6, 0, 6, 5, 5.4, PAL.blyskj) b:m(0, -.6, 5, 4, 3.4, 1, PAL.blyskj) -- puchaty kożuszek
	b:m(0, -4, .1, 5.4, 3.2, 4.8, PAL.latarnia)
	for q = -1, 1, 2 do
		b:m(q * 1.4, -5.7, .9, 2.3, .5, 2.9, PAP) b:m(q * 1, -6, 1.1, 1, .3, 1.7, INK) b:at(q * .14, -.6, .36, 0, 1, 0, q * 22):m(0, 0, 0, 2.7, .7, .9, PAL.zloto) -- zmarszczone brwi
		b:at(q * .12, -.5, .46, 0, 1, 34):m(0, 0, 0, .6, .6, 3, INK) b:m(q * 1.2, -6.6, 6.6, 1, 1, 1, PAL.zloto)
		for i = -1, 0 do b:m(q * 2.4, i * 2 + .4, lezy and -1.6 - (f + i) % 2 or -1.4, .7, .7, 1.8, INK) end
		-- skrzydła
		local w = b:at(q * .16, .06, .5, q * -16, 1, 0, q * (lezy and 8 or leci and -30 or ({ 34, -8, -34, -8 })[f % 4 + 1]))
		w:m(q * 3.2, 1, 0, 5.8, 3.4, .5, PAL.oslonaj) w:m(q * 2.6, 3, 0, 3.8, 2.2, .45, PAL.oslonaj)
	end
	local a = b:at(0, .16, .3, 0, 1, mierzy and -58 - (f - 4) * 10 or leci and -76 or 8)
	a:m(0, 1, -3, 6.2, 2.2, 5.8, PAL.zloto) a:m(0, 2.9, -3.2, 6.6, 1.9, 6.2, PAL.czarnyp) a:m(0, 4.7, -3, 6.2, 1.9, 5.6, PAL.zloto) a:m(0, 6.3, -2.4, 4.8, 1.6, 4.4, PAL.czarnyp) a:m(0, 7.6, -1.6, 3, 1.2, 2.8, PAL.zloto) a:m(0, 9.4, -.8, 1, 3.4, 1.1, PAL.stalj)
	return R.duszek(o, { prog = .45 })
end
-- zając bokser na tylnych łapach. an: stoi 4, idzie 8, sklad 1, skok 1 (kopniak z wyskoku), bije 8 (0-1 lewa, 2-3 prawa, 4-5 zamach, 6-7 hak z obrotu)
function L.zajac(rot, an, f)
	local m = R.model(rot, 1.4)
	local c, cj = PAL.l1futro, PAL.l1futroj
	local s, bob, prze, l, p, gl, uszy, tul = 0, 0, 4, -72, -78, 0, 10, 0
	if an == "stoi" then bob = ({ 0, .5, 0, .5 })[f + 1] l, p = -70 - f % 2 * 14, -84 + f % 2 * 14 uszy = 8 + f % 2 * 6
	elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(s) * 3 prze, l, p, uszy = 18, -40 + s * 20, -40 - s * 20, 34 + s * 10
	elseif an == "sklad" then bob, prze, l, p, uszy = -1.6, 26, 30, 30, 50
	elseif an == "skok" then bob, prze, l, p, uszy = 2, -52, -30, -30, 60
	elseif an == "bije" then
		l = ({ -20, -92, -50, -40, -30, -20, -60, -50 })[f + 1] p = ({ -40, -40, -14, -94, 60, 84, -128, -140 })[f + 1]
		tul = ({ 18, -26, -20, 26, 44, 58, -46, -58 })[f + 1] prze = ({ 0, 12, 0, 12, 10, 14, -6, -10 })[f + 1] bob = f > 5 and 2.4 or f > 3 and -1.2 or 0 uszy = f > 5 and -10 or 16
	end
	for q = -1, 1, 2 do
		if an == "skok" then -- obie stopy do przodu
			m:m(q * 1.7, -7.4, 5.4 + q * .5, 2.6, 2, 5.6, cj) m:m(q * 1.7, -4.4, 5, 2.6, 5, 2.6, c)
		else
			local z = max(0, s * q) * 2.4
			m:m(q * 2, -1.6 - s * q * 2.6, z, 2.4, 6.4, 1.6, cj) m:m(q * 2.2, .8 - s * q * 1.6, z + 1.2, 2.8, 3.4, 3 + min(0, bob), c)
		end
	end
	local b = m:at(0, 0, (3.6 + bob) * .1, tul, 1, prze)
	b:m(0, 0, 0, 6, 4.8, 3.4, PAL.nieb) b:m(0, 0, 2.8, 6.4, 5.2, 1, PAP) for q = -1, 1, 2 do b:m(q * 3, 0, .2, .4, 1.4, 2.6, PAP) end -- spodenki z lampasem
	b:m(0, 0, 3.6, 5.4, 4.2, 4.6, c) b:m(0, -2.1, 3.6, 3.6, .6, 4.2, cj) b:m(0, 3, 1.4, 2.6, 2.4, 2.4, PAP) -- ogonek
	local h = b:at(0, -.04, .8, -tul * .7, 1, -prze * .7 + gl)
	h:m(0, 0, 0, 5.6, 5, 5, c) h:m(0, -2.7, .4, 3.6, 1.4, 2.2, cj) h:m(0, -3.5, 2, 1.2, .5, .9, PAL.roz) h:m(0, -3, -.6, 1.6, .6, 1.4, PAP) h:m(0, 0, 3.6, 6, 5.4, 1.2, PAL.czer) h:m(3, 1.6, 2.6, .8, 2.6, 1, PAL.czer)
	for q = -1, 1, 2 do
		h:m(q * 1.6, -2.6, 2.2, 1.3, .4, 1.6, PAP) h:m(q * 1.4, -2.8, 2.3, .8, .3, 1.1, INK)
		local u = h:at(q * .15, .06, .48, 0, 1, -uszy, q * 7) u:m(0, 0, 0, 1.9, 1.3, 7, c) u:m(0, -.6, .6, 1, .4, 5.4, PAL.roz)
		local r = b:at(q * .32, -.02, .72, 0, 1, q > 0 and p or l, q * 4)
		r:m(0, 0, -4, 1.8, 2, 4.4, c) r:m(0, 0, -4.6, 2.6, 2.8, 1, PAP) r:m(0, -.2, -8, 4, 4, 3.8, PAL.czer) r:m(-q * 1.9, -1, -6.6, 1.2, 1.8, 1.8, PAL.czerc)
	end
	return R.duszek(m, { prog = .5 })
end
-- suseł w kopczyku z kukurydzianą kolbą na ramieniu. f: 0-3 rozgląda się, 4-5 mierzy w górę, 6 odrzut, 7 chowa się
function L.suslik(rot, f)
	local o = R.model(rot, 1.4)
	for i = 0, 7 do local a = i * pi / 4 + .3 o:m(cos(a) * 5.4, sin(a) * 5, 0, 4.6, 4.4, 2 + i % 3 * .8, i % 2 == 0 and PAL.pien or PAL.skrzynia) end o:m(0, 0, 0, 9, 8.6, 2, PAL.pien) o:m(0, 0, 2, 6, 5.8, .3, INK)
	local h = ({ 0, .5, .8, .5, -1, -1.4, .4, -6 })[f + 1]
	local gl = ({ -20, 0, 20, 0, 0, 0, 0, 0 })[f + 1]
	local b = o:at(0, 0, h * .1, 0, 1, f == 6 and -12 or 0)
	local c, cj = PAL.bury, PAL.buryb
	b:m(0, 0, 1, 5.8, 4.8, 8, c) b:m(0, -2.4, 1, 3.8, .6, 7, cj) b:m(0, 0, 7.4, 6.2, 5.2, 1.4, PAL.ziel) b:m(1.6, -2.8, 5.8, 1.8, .6, 2, PAL.ziel) -- chusta
	local g_ = b:at(0, -.02, .88, gl)
	g_:m(0, 0, 0, 5.8, 5.2, 4.8, c) g_:m(0, -2.9, .2, 4, 1.4, 2.2, cj) g_:m(0, -3.7, 1.8, 1.4, .5, 1, INK) g_:m(0, -3.4, -.9, 1.7, .5, 1.5, PAP)
	for q = -1, 1, 2 do g_:m(q * 1.6, -2.8, 2.6, 1.4, .4, 1.4, PAP) g_:m(q * 1.5, -3, 2.7, .8, .3, .9, INK) g_:m(q * 2.8, .4, 3.4, 1.4, 1.4, 1.8, c) g_:m(q * 3, -1.4, .8, 1.2, 1.6, 1.6, PAL.roz) end
	-- łupina orzecha zamiast hełmu
	g_:m(0, .2, 4.3, 7.4, 6.8, 1.4, PAL.wieko) g_:m(0, .2, 5.6, 5.6, 5.2, 1.4, PAL.wieko) g_:m(0, .2, 6.9, 1.2, 1.2, 1.4, PAL.pien) for q = -1, 1 do g_:m(q * 2.4, -3.3, 4.3, 1, .4, 1, PAL.karton) end
	-- armatka z kolby
	local w = b:at(.42, 0, .74, 0, 1, f > 3 and f < 6 and -46 - (f - 4) * 6 or f == 6 and -58 or -20)
	w:m(0, -1.6, 0, 3.2, 8.4, 3.2, PAL.zloto) for i = 0, 3 do w:m(0, -5 + i * 2, -.2, 3.6, .8, 3.6, PAL.zlotoc) end w:m(0, -6, .5, 2.2, .6, 2.2, f == 6 and PAP or INK) w:m(0, 3.4, .1, 3.8, 2.6, 3, PAL.l1kuku) w:m(0, 5.4, .8, 2, 2.4, 1.6, PAL.l1kukuc)
	for q = -1, 1, 2 do b:at(q * .3, -.06, .66, 0, 1, f > 3 and -100 or -60, q > 0 and 0 or 24):m(0, 0, -4.4, 1.7, 1.9, 4.6, c) end
	return R.duszek(o, { prog = .45 })
end
-- kopczyk, który jedzie po ziemi, gdy suseł zmienia dziurę
function L.kret(f) local o = R.model(f * 40, 1) for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 5, sin(a) * 5, 0, 4.6, 4.6, 1.6 + (i + f) % 3, i % 2 == 0 and PAL.pien or PAL.skrzynia) end o:m(0, 0, 0, 8, 8, 3.6 + f % 2, PAL.pien) o:m(0, 0, 3.4, 3, 1, 1.6, PAL.drzewo2) return R.duszek(o, { prog = .5 }) end
-- świerszcz skrzypek: frak, cylinder, skrzypce. f: 0-3 stoi, 4-11 idzie, 12-15 gra, 16 unosi smyczek
function L.swierszcz(rot, f)
	local o = R.model(rot, 1.4)
	local c, cj, fr = PAL.l1kuku, PAL.l1laka, PAL.fioletc
	local s, bob, prze, sm, gl = 0, 0, 4, 0, 0
	if f < 4 then bob = ({ 0, .4, .7, .4 })[f + 1] elseif f < 12 then local fa = (f - 4) / 8 * 2 * pi s = sin(fa) bob = abs(s) * 1.6 prze = 9 elseif f < 16 then sm = ({ -3.4, 0, 3.4, 0 })[f - 11] bob = ({ 0, .6, 0, .6 })[f - 11] gl = ({ -10, 0, 10, 0 })[f - 11] prze = -4 else sm, prze, gl = 6.4, -14, -12 end
	for q = -1, 1, 2 do
		-- tylne nogi złamane w kolanie, wystają nad plecy
		local z = max(0, s * q) * 1.6
		o:m(q * 3.4, 2.4 - s * q * 2, z, 1.4, 4, 1.2, PAL.l1kukuc) o:at(q * .34, .36 - s * q * .2, z * .1 + .06, 0, 1, -16):m(0, 0, 0, 1.3, 1.3, 8.4, PAL.l1kukuc) o:at(q * .32, .02, .36, 0, 1, 34):m(0, 2, 0, 1.9, 5.8, 2, c)
		o:m(q * 1.4, -1 - s * q * 1.8, z, 1.4, 3, 4, PAL.l1kukuc)
	end
	local b = o:at(0, 0, (3.4 + bob) * .1, 0, 1, prze)
	b:m(0, .2, 0, 5, 4.4, 7.4, fr) b:m(0, -2.1, .6, 2.6, .6, 6.4, PAP) b:m(0, -2.5, 5.6, 2.6, .5, 1.3, PAL.czer) for q = -1, 1, 2 do b:m(q * 1.4, 2.6, -3.2, 1.8, .9, 5, fr) end b:m(0, -2.5, 2.4, .8, .4, .8, PAL.zloto)
	local h = b:at(0, -.04, .76, 0, 1, -prze * .6, gl)
	h:m(0, 0, 0, 5, 4.6, 5, c) h:m(0, -2.2, .2, 3.6, 1, 1.8, cj) h:m(0, -2.8, .6, 1.8, .3, .5, INK)
	for q = -1, 1, 2 do h:m(q * 2.1, -1.6, 2, 2, 2, 2.6, PAP) h:m(q * 2.1, -2.7, 2.4, 1, .4, 1.4, INK) h:at(q * .14, -.1, .48, 0, 1, 46, q * 16):m(0, 0, 0, .6, .6, 7, INK) end
	h:m(0, .4, 5, 6.6, 6, .8, PAL.czarnyp) h:m(0, .4, 5.8, 4.4, 4.2, 3.6, PAL.czarnyp) h:m(0, .4, 5.8, 4.7, 4.5, 1, PAL.czer)
	-- skrzypce pod brodą i smyczek
	local w = b:at(.2, -.34, .62, -50, 1, 10)
	w:m(0, -1.6, 0, 3, 2.6, 1.3, PAL.skrzynia) w:m(0, .4, 0, 1.9, 1.6, 1.3, PAL.skrzynia) w:m(0, 2, 0, 2.6, 2, 1.3, PAL.skrzynia) w:m(0, -5, .4, .8, 5, .8, PAL.czarnyp) w:m(0, -1, 1.3, .5, 6, .2, PAP) w:m(0, -7.6, .2, 1.4, 1, 1.4, PAL.wieko)
	w:m(sm, -.2, 1.7, 9.4, .6, .5, PAL.skoraj)
	for q = -1, 1, 2 do b:at(q * .26, -.1, .6, 0, 1, -70, q * 14):m(0, 0, -3.8, 1.3, 1.5, 4, fr) end
	return R.duszek(o, { prog = .42 })
end
-- baran: kłąb wełny, dzwonek i rogi zwinięte w ślimaki. an: stoi 4, idzie 8, celuje 2 (grzebie nogą), oglusz 2
function L.baran(rot, an, f)
	local m = R.model(rot, 1.7)
	local W, WJ, T, RG, RJ = PAL.krem, PAP, PAL.czarny, PAL.l1jutac, PAL.l1jutowy
	local bob, gl, nog, tul = 0, 0, {}, 0
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] gl = ({ 0, 3, 5, 3 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi bob = abs(sin(fa)) * 1.4 gl = 14 + sin(fa) * 5 tul = sin(fa) * 4 for i = 1, 4 do nog[i] = sin(fa + ({ 0, pi, pi, 0 })[i]) end
	elseif an == "celuje" then gl, bob, tul = 34, 0, 5 nog[1] = f == 0 and 1.2 or -.8 else gl, bob = 24 - f * 18, -.9 end
	for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local r = nog[i] or 0 m:m(q * 2.8, p * 3.2 - r * 2.2, max(0, r) * .9, 2, 2.2, 5, T) m:m(q * 2.8, p * 3.2 - r * 2.2 - .3, max(0, r) * .9, 2.4, 2.8, 1.2, INK) end
	local b = m:at(0, .1, (4.2 + bob) * .1, 0, 1, tul)
	b:m(0, 0, .6, 8.4, 9, 5, W) b:m(0, 0, 0, 7, 7.6, 1, PAL.sylw)
	-- loki: rzędy kłębków na przemian
	for i = 0, 2 do for q = -1, 1, 2 do b:m(q * 4.3, -3 + i * 3, 1.2 + i % 2 * .6, 2, 2.8, 2.6, WJ) b:m(q * 3.8, -1.6 + i * 2.6, 3.8 + i % 2 * .4, 2.4, 2.6, 2.4, W) end end
	for i = 0, 2 do b:m(-1.7, -2.8 + i * 2.9, 5.2 + i % 2 * .6, 3, 2.7, 1.6, i % 2 == 0 and WJ or W) b:m(1.7, -2.6 + i * 2.9, 5.6 - i % 2 * .6, 3, 2.7, 1.6, i % 2 == 0 and W or WJ) end b:m(0, 5, 2.6, 3, 2, 2.8, WJ)
	local h = b:at(0, -.46, .44, 0, 1, gl)
	h:m(0, .2, -2.4, 5.6, 2.6, 6, W)
	h:m(0, -2, -1.4, 5, 3.6, 5.4, T) h:m(0, -4.6, -1.8, 3.8, 2.2, 3.4, PAL.popielp) h:m(0, -5.8, -.2, 2.4, .4, 1, PAL.roz) h:m(0, -1.6, 3.8, 5.4, 3.6, 2, WJ) h:m(0, -3.2, 3.4, 3, 1.4, 1.6, W)
	for q = -1, 1, 2 do
		h:m(q * 1.7, -3.9, 1.6, 1.5, .5, 1.5, PAP) h:m(q * 1.5, -4.2, 1.7, .8, .3, 1.1, INK) h:at(q * .16, -.42, .31, 0, 1, 0, q * 22):m(0, 0, 0, 2.4, .5, .8, INK)
		-- róg: ślimak z klocków widoczny z boku głowy
		local r = h:at(q * .36, -.02, .16)
		r:m(q * .2, 0, 2.2, 2.2, 4.4, 2.2, RG) r:m(q * .6, 2.4, -.6, 2.2, 2.2, 4, RG) r:m(q * 1, .6, -2.4, 2.2, 4, 2.2, RG) r:m(q * 1.4, -1.8, -1.6, 2.2, 2.2, 3, RJ) r:m(q * 1.6, -.6, .2, 1.8, 2, 1.4, PAL.pazur) r:m(q * .8, 0, 4.2, 1, 3, .4, RJ) r:m(q * 1.4, 2.6, .4, .8, 2.4, .8, RJ)
	end
	h:m(0, -2.4, -3.4, 2.4, 2.2, 2, PAL.zloto) h:m(0, -2.4, -3.8, .8, .8, .6, INK)
	return R.duszek(m, { prog = .5 })
end
-- skunks: wielka puchata kita w paski. an: stoi 4, idzie 8, psik 3 (0-1 kita w górze i drży, 2 psika)
function L.skunks(rot, an, f)
	local m = R.model(rot, 1.6)
	local c, cc, b_ = PAL.czarny, PAL.czarnyp, PAP
	local bob, gl, og, nog, tul = 0, 0, 0, {}, 0
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] og = 26 + f % 3 * 4 elseif an == "idzie" then local fa = f / 8 * 2 * pi bob = abs(sin(fa)) gl = sin(fa) * 5 og = 8 + sin(fa) * 10 for i = 1, 4 do nog[i] = sin(fa + ({ 0, pi, pi, 0 })[i]) end
	else og = f == 2 and 84 or 58 + f * 9 tul = f == 2 and 22 or 14 gl = -8 end
	for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local r = nog[i] or 0 m:m(q * 2.2, p * 2.6 - r * 1.8, max(0, r) * .8 + (an == "psik" and p > 0 and 1 or 0), 2, 2.6, 2.8, cc) end
	local b = m:at(0, 0, (2.4 + bob) * .1, 0, 1, tul)
	b:m(0, .4, 0, 6.2, 7.8, 4.8, c) b:m(0, .6, 4.7, 4.6, 6, .9, c) for q = -1, 1, 2 do b:m(q * 1.7, .8, 5.2, 1.3, 7.2, .7, b_) end
	local h = b:at(0, -.4, .24, 0, 1, gl) h:m(0, -1.4, 0, 6, 5, 5, c) h:m(0, -4.4, .2, 3.2, 2.2, 2.6, c) h:m(0, -5.8, 1.6, 1.5, .8, 1.2, PAL.roz) h:m(0, -1.6, 4.9, 1.7, 5.2, .7, b_) h:m(0, -3.9, 2.6, 1.3, .6, 2.4, b_)
	for q = -1, 1, 2 do h:m(q * 1.9, -4, 2, 1.6, .5, 1.8, b_) h:m(q * 1.7, -4.3, 2.1, .9, .3, 1.3, INK) h:m(q * 2.4, .2, 4.6, 1.8, 1.4, 1.8, c) h:m(q * 2.4, -.6, 4.8, .9, .3, 1, PAL.roz) h:m(q * 2.6, -3.6, .6, .9, .8, .8, PAL.roz) end
	-- kita: puchaty łuk w górę i z powrotem nad grzbiet
	local t = b:at(0, .36, .38, an == "idzie" and gl or 0, 1, og)
	for i = 0, 4 do
		local w = ({ 3.4, 5.6, 7.4, 7.8, 6 })[i + 1]
		t:m(0, 1.2, -w * .4, w, 3, w * .8, c) t:m(0, 1.2, w * .4 - .3, w * .5, 3.1, .9, b_) t:m(0, 1.2, -w * .4 - .5, w * .5, 2.6, .8, b_)
		if i > 0 then for q = -1, 1, 2 do t:m(q * w * .5, 1.8, -.9, 1.2, 1.4, 1.8, i % 2 == 0 and b_ or c) end end
		t = t:at(0, .23, 0, 0, 1, an == "psik" and 13 or 24)
	end
	t:m(0, .8, -2, 4, 1.8, 4, b_)
	return R.duszek(m, { prog = .45 })
end
-- ul: słomiana koszka na pniaku; f = drży, z = 2 rozwalany
function L.l1ul(f, z)
	local o = R.model(0, 1.5) local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	for _, q in { { 17, 9 }, { 9, 17 }, { 13.6, 13.6 } } do o:m(0, 0, 0, q[1], q[2], 4, PAL.pien) end o:m(0, 0, 4, 15, 13, .8, PAL.wieko)
	local wys = z == 2 and 4 or 6
	for i = 0, wys - 1 do local w = ({ 14, 15, 14.4, 12.6, 9.6, 5.6 })[i + 1] local x = (i % 2 == 0 and d or -d) for _, q in { { 1, .6 }, { .6, 1 }, { .86, .86 } } do o:m(x, 0, 4.8 + i * 2.6, w * q[1], w * q[2], 2.6, i % 2 == 0 and PAL.l1siano or PAL.l1zbozec) end end
	if z == 2 then o:m(d, 0, 15.2, 9, 8.6, .4, INK) o:m(-3 + d, 1.6, 15.2, 3, 3, 2.4, PAL.l1siano) o:m(3, 2, 15.2, 2.6, 2.6, 1.2, PAL.l1zbozec) else o:m(0, 0, 20.4, 2, 2, 1.6, PAL.skora) end
	-- wejście, a w nim złe oczy
	o:m(d, -7.2, 6.6, 6.6, 1.2, 5.4, INK) o:m(d, -7.8, 12, 7.4, 1, 1.2, PAL.skora) for q = -1, 1, 2 do o:m(q * 1.5 + d, -8, 8.6, 1.5, .4, 1.5, PAL.blyskj) o:at((q * 1.5 + d) * .1, -.83, 1.02, 0, 1, 0, q * 24):m(0, 0, 0, 2, .4, .7, PAL.czer) end
	-- miód cieknie po pniaku
	o:m(-3, -8.3, 2.4, 1.4, .8, 4.4, PAL.zloto) o:m(-5, -7.6, 4, 1.2, .8, 3, PAL.zloto) o:m(4.6, -6.6, 7, 1.2, 1.4, 4.4, PAL.zloto) o:m(-3, -9.4, 0, 3.4, 2.4, .5, PAL.zloto)
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- pociski ----------
L.POC = {}
for k, f in Bo.POC do L.POC[k] = f end
-- ziarno kukurydzy z działa susła i to, co z niego strzela: popcorn
function L.POC.l1ziarno(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .5, 0, 1, f * 45, f * 20) b:m(0, 0, -3, 5, 4, 6, PAL.zloto) b:m(0, 0, 2.6, 3.4, 3, 1.4, PAL.blyskj) b:m(0, 0, -4.2, 2.6, 2.2, 1.6, PAP) return R.duszek(o, { prog = .7 }) end
function L.POC.l1popkorn(f) local o = R.model(f * 45, 1.25) local b = o:at(0, 0, .45, 0, 1, f * 45, 20) b:m(0, 0, -2, 4, 4, 4, PAP) b:m(2, 1, 0, 3, 3, 3, PAL.krem) b:m(-2, -1, .6, 3, 3, 3, PAP) b:m(0, 2, 1.6, 2.6, 2.6, 2.6, PAL.blyskj) b:m(0, -1, -3, 1.6, 1.6, 1.4, PAL.zloto) return R.duszek(o, { prog = .7 }) end
-- smrodliwa chmurka skunksa: kłęby i dwa krzywe zawijasy nad nią
function L.POC.l1smrod(f)
	local o = R.model(20, 1.7)
	for i = 0, 4 do local a = i * pi / 2.5 + f * .22 local z, r = (i * 2 + f) % 3, 5.4 + i % 2 * 1.6 local k = 1.8 + (i + f) % 3 * .6 for _, q in { { 1, .6 }, { .6, 1 } } do o:m(cos(a) * r, sin(a) * r, .4 + z * .9, k * q[1] * 1.4, k * q[2] * 1.4, k, i % 3 == 0 and PAL.blyskj or i % 2 == 0 and PAL.szlamj or PAL.szlam) end end
	-- zapach idzie w górę zygzakiem
	for q = -1, 1, 2 do for i = 0, 2 do o:m(q * 4.6 + ((i + f) % 2 - .5) * 1.5, q * 1.4, 4 + i * 1.8 + abs(q), 1, 1, 1.9, i % 2 == 0 and PAL.szlam or PAL.szlamj) end end
	return R.duszek(o, { prog = .7 })
end

-- ---------- liczby ----------
L.T = {
	l1pszczola = { n = "GRUMPY BEE", hp = 50, exp = 14, zl = { 4, 7 }, r = .6, wys = 1.6, pas = 2.6, prog = 6, hoj = 1, od = 24, go = 44, re = .15, glos = { "pisk", .35, 1.9 }, kol = { PAL.blyskj, PAL.latarnia, PAL.zloto } },
	l1zajac = { n = "BOXING HARE", hp = 165, exp = 48, zl = { 12, 20 }, r = .85, wys = 2.8, pas = 3.9, prog = 9, hoj = 1, od = 22, go = 42, re = .25, glos = { "pisk", .6, .8 }, odr = .6, panc = 10, kol = { PAL.l1futro, PAL.l1futroj, PAL.czerc } },
	l1suslik = { n = "POPCORN GOPHER", hp = 110, exp = 44, zl = { 11, 18 }, r = .8, wys = 2.2, pas = 3.2, prog = 8, hoj = 1, od = 24, go = 40, re = .4, glos = { "pisk", .5, 1.3 }, odr = .3, kol = { PAL.l1futro, PAL.zloto, PAP } },
	l1swierszcz = { n = "FIDDLE CRICKET", hp = 130, exp = 50, zl = { 12, 20 }, r = .75, wys = 2.8, pas = 3.8, prog = 8, hoj = 1, od = 22, go = 42, re = .35, glos = { "pisk", .5, 1.6 }, kol = { PAL.zielc, PAL.drzewo2, PAL.mrok } },
	l1baran = { n = "BATTERING RAM", hp = 380, exp = 78, zl = { 20, 32 }, r = 1.25, wys = 2.8, pas = 4, prog = 14, hoj = 2, od = 18, go = 40, re = .5, glos = { "cialo", .8, .6 }, odr = .1, panc = 30, zyw = 10, kol = { PAP, PAL.krem, PAL.skoraj } },
	l1skunks = { n = "STINK BOMBER", hp = 205, exp = 58, zl = { 15, 24 }, r = .9, wys = 2, pas = 3.6, prog = 10, hoj = 1, od = 20, go = 42, re = .3, glos = { "pisk", .6, .7 }, odr = .5, kol = { PAL.mrok, PAP, PAL.szlam } },
	l1ul = { n = "ANGRY HIVE", hp = 540, exp = 96, zl = { 28, 42 }, r = 1.2, wys = 3, pas = 4.2, prog = 18, hoj = 2, od = 18, go = 40, re = .3, odr = 0, stoi = true, rodzi = "l1pszczola", kon = "BUZZ OFF!", kol = { PAL.l1siano, PAL.l1zbozec, PAL.zloto } },
}
for k, v in Bo.T do L.T[k] = v end
L.STANY = { "l1mierzy", "l1pika", "l1lezy", "l1sklad", "l1kop", "l1bokl", "l1bokp", "l1zamach", "l1hak", "l1strzela", "l1chowa", "l1wylazi", "l1gra", "l1grzebie", "l1bodzie", "l1psik" }
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.KTO = {
	r = "l1pszczola l1pszczola l1pszczola l1pszczola", p = "l1zajac l1zajac", b = "l1baran l1pszczola l1pszczola", o = "l1suslik l1suslik",
	s = "l1swierszcz l1zajac l1pszczola", e = "l1skunks l1skunks", f = "l1swierszcz l1suslik l1suslik", g = "l1baran l1skunks", N = "l1ul",
}
L.BOSS, L.WEJ, L.SCENKI = "l1strach", "the scarecrow nobody ever paid", { l1strach = Bo.SCENKA }
L.SMIERC = { l1strach = Bo.PADA }
L.RADA = "When his eyes light up, FREEZE. Hit him while he is stuck."

-- ---------- ruch ----------
L.RU = Bo.RU
local RU = L.RU
local wrogowie_ = nil
function L.start(N)
	wrogowie_ = N.G.wrogowie
	Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local TRAWA, PIACH, WELNA, POPK = { PAL.l1laka, PAL.l1lakac, PAL.l1zboze }, { PAL.piasek, PAL.pyl, PAL.l1laka }, { PAP, PAL.krem, PAL.sylw }, { PAP, PAL.krem, PAL.blyskj, PAL.zloto }
	local cJ, cN = R.u32(R.hx(PAL.szlam)), R.u32(R.hx(PAL.zloto))
	RU.l1ul = N.gniazdo
	-- muzyka świerszcza dodaje łap: przez chwilę wszyscy obok biegają szybciej
	local function takt(w, dt) if w.tan then w.tan -= dt if g:NextNumber() < dt * 5 then G.kostka(w.x, w.y, w.bt.wys, PAL.blyskj, 2) end if w.tan <= 0 then w.tan = nil end end return w.tan and 1.35 or 1 end
	local function rozped(w, v, dt) local x, y = w.x, w.y G.rusz(w, w.sx * v * dt, w.sy * v * dt) w.faza += dt * v * 1.5 return w.t > .06 and abs(w.x - x) + abs(w.y - y) < v * dt * .4 end

	-- pszczoła: kluczy w roju, zawisa, pikuje żądłem; jeśli chybi, leży na grzbiecie i macha łapkami
	function RU.l1pszczola(w, dt, dx, dy, d, gon)
		w.t += dt
		local k = takt(w, dt)
		if w.stan == "l1mierzy" then
			w.z = min(1.2, w.z + dt * 4)
			if w.t > .5 then nowyStan(w, "l1pika") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("zryw", .35, 1.9) end
		elseif w.stan == "l1pika" then
			w.z = max(0, 1.2 - w.t * 3)
			local mur = rozped(w, 16, dt)
			if not w.traf and d < 1.25 then w.traf = true G.boli(sila(w, 8, 12), w.sx, w.sy, 4, w, "jad") end
			if mur or w.t > .42 then w.z = 0 nowyStan(w, w.traf and "stoi" or "l1lezy") w.odp = los(.8, 1.5) if not w.traf then sypnij(w.x, w.y, .5, 5, TRAWA, 4) G.dzwiek("pyk", .3, 1.6) end end
		elseif w.stan == "l1lezy" then if w.t > 1.25 then nowyStan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif gon then
			w.z = max(.5, w.z - dt * 2)
			w.odp = max(0, (w.odp or los(0, .8)) - dt * k)
			if d < 5 and w.odp <= 0 then nowyStan(w, "l1mierzy") w.rot = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) Be.pas(w.x, w.y, w.rot, 6.6, .55, .5, 0, w) return end
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			local q = sin(G.czas() * 3.2 + w.x * 2 + w.y) * .8
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx - dy * q, dy + dx * q, 6.8 * k, dt) else w.stan = "idzie" gonKota(w, -dy, dx, 4.5, dt) end
			if g:NextNumber() < dt * .25 then G.dzwiek("pisk", .2, 2) end
		else return true end
	end

	-- zając bokser: kopniak z wyskoku przez pół polany, potem lewy, prawy i opóźniony hak, po którym łapie oddech
	local function cios(w, dx, dy, luk, ro, dl, a, b, ef, moc)
		w.bum = true w.rot = G.cel(w, dx, dy)
		Be.stozek(w.x, w.y, w.rot, luk, ro, dl, sila(w, a, b), w, function(X, Y) local u, v = G.kier(w.rot) sypnij(X + u * 1.8, Y + v * 1.8, .5, moc > 2 and 12 or 4, PIACH, 5) G.dzwiek(moc > 2 and "wielkie" or "uderzenie", .6, moc > 2 and 1.4 or 1.5) if moc > 2 then G.wstrzas(moc) end end, { ef = ef })
	end
	function RU.l1zajac(w, dt, dx, dy, d, gon)
		w.t += dt
		local k = takt(w, dt)
		if w.stan == "l1sklad" then
			if w.t > .55 then nowyStan(w, "l1kop") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("zryw", .6, 1.1) end
		elseif w.stan == "l1kop" then
			w.z = sin(min(1, w.t / .5) * pi) * 1.1
			local mur = rozped(w, 18, dt)
			if not w.traf and d < 1.7 then w.traf = true G.boli(sila(w, 17, 23), w.sx, w.sy, 15, w) end
			if mur or w.t > .5 then w.z, w.bum = 0, nil sypnij(w.x, w.y, .8, 8, PIACH, 5) nowyStan(w, d < 4 and "l1bokl" or "stoi") w.odp = los(1.2, 2) end
		elseif w.stan == "l1bokl" then if not w.bum then cios(w, dx, dy, 42, 2.9, .36, 9, 12, nil, 1) end if w.t > .42 then w.bum = nil nowyStan(w, "l1bokp") end
		elseif w.stan == "l1bokp" then if not w.bum then cios(w, dx, dy, 42, 2.9, .3, 9, 12, nil, 1) end if w.t > .36 then w.bum = nil nowyStan(w, "l1zamach") w.trz = los(.7, 1.05) end
		elseif w.stan == "l1zamach" then
			if w.t < w.trz - .45 then obrot(w, G.cel(w, dx, dy), 300 * dt) if d > 2 then gonKota(w, dx, dy, 2.6, dt) end
			elseif not w.bum then cios(w, dx, dy, 62, 3.4, .45, 22, 28, "oglusz", 4) end
			if w.t > w.trz then w.bum = nil nowyStan(w, "l1hak") end
		elseif w.stan == "l1hak" then if w.t > .95 then nowyStan(w, "stoi") w.odp = los(.6, 1.1) end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.1, .6)) - dt * k)
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if w.odp <= 0 then
				if d > 4 and d < 10 then nowyStan(w, "l1sklad") w.rot = G.kat(dx + G.zx(w, .65), dy + G.zy(w, .65)) Be.pas(w.x, w.y, w.rot, 9.4, 1, .55, 0, w) G.dzwiek("pisk", .5, .9) return end
				if d < 2.8 then w.bum = nil nowyStan(w, "l1bokl") return end
			end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, 6.6 * k, dt) else w.stan = "stoi" end
		end
	end

	-- suseł: siedzi w kopczyku i strzela ziarnami łukiem; ziarno pęka w popcorn. Z bliska daje nura i wychodzi gdzie indziej
	function RU.l1suslik(w, dt, dx, dy, d, gon)
		w.t += dt w.nk = max(0, (w.nk or 1.5) - dt)
		local k = takt(w, dt)
		if w.pod then
			-- pod ziemią widać tylko jadący kopczyk
			local x, y = w.cx - w.x, w.cy - w.y
			gonKota(w, x, y, 9.5, dt)
			if g:NextNumber() < dt * 14 then G.kostka(w.x, w.y, .1, PAL.pien, 3) end
			if x * x + y * y < .6 or w.t > 1.7 then w.pod = nil nowyStan(w, "l1wylazi") sypnij(w.x, w.y, .8, 9, { PAL.pien, PAL.skrzynia, PAL.l1laka }, 6) G.dzwiek("pyk", .6, .9) end
		elseif w.stan == "l1chowa" then if w.t > .32 then w.pod = true w.t = 0 G.dzwiek("grzeb", .6, 1.2) end
		elseif w.stan == "l1wylazi" then if w.t > .35 then nowyStan(w, "stoi") w.odp = .25 end
		elseif w.stan == "l1strzela" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			w.ileS = w.ileS or 0
			if w.ileS < 3 and w.t > .5 + w.ileS * .28 then
				w.ileS += 1
				local r = w.ileS == 1 and 0 or los(1, 2.6) local a = los(0, 2 * pi)
				local X, Y = kot.x + G.zx(w, .75) + cos(a) * r, kot.y + G.zy(w, .75) + sin(a) * r
				table.insert(poc, { typ = "l1ziarno", x = w.x, y = w.y, z = 2.6, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95 }) G.dzwiek("strzal", .45, 1.3)
				Be.strefa(X, Y, 1.6, .95, sila(w, 14, 18), w, function(x, y)
					sypnij(x, y, 1.1, 12, POPK, 7) G.dzwiek("pyk", .7, 1.4) G.wstrzas(1)
					local a0 = los(0, 2) for i = 0, 4 do local q = a0 + i * 1.257 table.insert(poc, { typ = "l1popkorn", x = x + cos(q) * .9, y = y + sin(q) * .9, z = .7, vx = cos(q) * 6.5, vy = sin(q) * 6.5, t = 0, dl = .5, r = .75, dmg = sila(w, 7, 9), kto = w }) end
				end)
			end
			if w.t > 1.45 then w.ileS = nil nowyStan(w, "stoi") w.odp = los(1.3, 2.1) end
		elseif gon then
			w.stan = "stoi" w.odp = max(0, (w.odp or los(.2, 1)) - dt * k)
			obrot(w, G.cel(w, dx, dy), 360 * dt)
			if w.nk <= 0 and (d < 4.2 or d > 13) then
				-- wybiera nową dziurę: z dala od łap albo bliżej, gdy kotek uciekł
				local a, r = math.atan2(-dy, -dx) + los(-1.3, 1.3), 8
				w.cx, w.cy = G.wolne(kot.x + cos(a) * r, kot.y + sin(a) * r) w.nk = los(4, 5.5) nowyStan(w, "l1chowa") return
			end
			if w.odp <= 0 and d < 14 then w.ileS = nil nowyStan(w, "l1strzela") end
		else return true end
	end

	-- świerszcz: trzyma dystans i gra; trzy łuki dźwięku biegną w różnym tempie, a koledzy obok dostają skoczności
	function RU.l1swierszcz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l1gra" then
			w.ileS = w.ileS or 0
			local T_ = w.ileS == 0 and .75 or w.ileS == 1 and 1.2 or 1.9
			if w.ileS < 3 and w.t > T_ then
				w.ileS += 1
				Be.fala(w.x, w.y, 1, 14, ({ 7.5, 7.5, 12 })[w.ileS], sila(w, 13, 17), w, { rot = w.rot, luk = 40, kolor = cN }) G.dzwiek("wezel", .5, ({ 1.6, 1.9, 2.4 })[w.ileS])
				if w.ileS == 1 then for _, v in G.wrogowie do if v ~= w and v.hp > 0 and v.zly and not v.bt.boss and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 144 then v.tan = 5 end end end
			end
			if w.ileS < 3 then obrot(w, G.cel(w, dx, dy), 110 * dt) end
			if g:NextNumber() < dt * 9 then G.kostka(w.x + los(-1, 1), w.y + los(-1, 1), 2.6, PAL.zloto, 3) end
			if w.t > 2.4 then w.ileS = nil nowyStan(w, "stoi") w.odp = los(1.3, 2.2) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.3, 1)) - dt)
			if w.odp <= 0 and d < 12 then w.rot = G.cel(w, dx, dy) nowyStan(w, "l1gra") Be.stozek(w.x, w.y, w.rot, 40, 9, .75, 0, w, nil, { kolor = cN }) return end
			if d < 5 then w.rot = G.kat(-dx, -dy) w.stan = "idzie" gonKota(w, -dx, -dy, 5.2, dt)
			elseif d > 9 then obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" gonKota(w, dx, dy, 5.2, dt)
			else obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "stoi" end
		else return true end
	end

	-- baran: czoło jak tarcza; bierze rozpęd, hamuje i wraca drugi raz. Gdy trafi w mur, kręci mu się w głowie
	function RU.l1baran(w, dt, dx, dy, d, gon)
		w.t += dt w.tar = w.stan ~= "oglusz" and w.stan ~= "l1hamuje"
		local k = takt(w, dt)
		if w.stan == "l1grzebie" then
			local prz = w.drugi and .7 or 1
			if not w.bum then
				if w.t < prz - .45 then obrot(w, G.cel(w, dx, dy), 340 * dt) else w.bum = true w.rot = G.cel(w, dx, dy) Be.pas(w.x, w.y, w.rot, 16, 1.3, .45, 0, w) G.dzwiek("cialo", .8, .5) end
			end
			if g:NextNumber() < dt * 14 then G.kostka(w.x, w.y, .1, PIACH[g:NextInteger(1, 3)], 3) end
			if w.t > prz then w.bum = nil nowyStan(w, "szarza") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("przewrot", .8, .8) end
		elseif w.stan == "szarza" then
			local mur = rozped(w, 18, dt)
			if g:NextNumber() < dt * 26 then G.kostka(w.x, w.y, .1, PIACH[g:NextInteger(1, 3)], 4) end
			if not w.traf and d < w.r + .9 then w.traf = true G.boli(sila(w, 27, 34), w.sx, w.sy, 19, w) end
			if mur then w.drugi = nil G.wstrzas(5) G.dzwiek("wielkie", .7, 1.2) sypnij(w.x, w.y, 1.4, 18, WELNA, 7) nowyStan(w, "oglusz")
			elseif w.t > .85 then if w.drugi or w.traf then w.drugi = nil nowyStan(w, "stoi") w.odp = los(1.2, 2) else w.drugi = true sypnij(w.x, w.y, 1.2, 12, PIACH, 5) nowyStan(w, "l1grzebie") end end
		elseif w.stan == "oglusz" then if w.t > 2.2 then nowyStan(w, "stoi") w.odp = .5 end
		elseif w.stan == "l1bodzie" then
			if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) Be.stozek(w.x, w.y, w.rot, 50, 3.6, .6, sila(w, 19, 25), w, function(X, Y) local u, v = G.kier(w.rot) sypnij(X + u * 2, Y + v * 2, .8, 9, PIACH, 5) G.dzwiek("uderzenie", .9, .7) G.wstrzas(3) end) end
			if w.t > 1.15 then w.bum = nil nowyStan(w, "stoi") w.odp = .7 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .8)) - dt * k)
			local r = obrot(w, G.cel(w, dx, dy), 150 * dt)
			if w.odp <= 0 and abs(r) < 60 then if d < 3 then nowyStan(w, "l1bodzie") return elseif d < 14 then w.drugi, w.bum = nil, nil nowyStan(w, "l1grzebie") return end end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 4 * k, dt) else w.stan = "stoi" end
		end
	end

	-- skunks: podbiega, odwraca się tyłem, psika i ucieka, a chmury zostają
	local function chmura(w, x, y, ro, dl)
		if G.wysokie(x, y) then return end
		Be.kaluza(x, y, ro, dl, { dmg = 5, ef = "jad", kolor = cJ, moc = nil })
		table.insert(poc, { typ = "l1smrod", x = x, y = y, z = .1, vx = 0, vy = 0, t = 0, dl = dl, stoi = true, dmg = 0, kto = w })
	end
	function RU.l1skunks(w, dt, dx, dy, d, gon)
		w.t += dt
		local k = takt(w, dt)
		if w.stan == "l1psik" then
			if not w.bum then
				w.bum = true w.rot = G.kat(-dx, -dy) local a = G.cel(w, dx, dy) G.dzwiek("nie", .5, 1.6)
				Be.stozek(w.x, w.y, a, 36, 6.4, .75, sila(w, 15, 20), w, function(X, Y)
					G.dzwiek("ogien", .6, 1.5) for i = -1, 1 do local u, v = G.kier(a + i * 24) chmura(w, X + u * 4.4, Y + v * 4.4, 1.7, 5) sypnij(X + u * 3, Y + v * 3, 1, 5, { PAL.szlam, PAL.szlamj }, 5) end
				end, { kolor = cJ, od = .8 })
			end
			if w.t > 1 then w.bum = nil nowyStan(w, "idzie") w.uc = 1.5 w.ch_ = .5 w.odp = 1.9 end
		elseif gon then
			w.odp = max(0, (w.odp or 0) - dt * k)
			if (w.uc or 0) > 0 then
				w.uc -= dt w.ch_ -= dt w.rot = G.kat(-dx, -dy) w.stan = "idzie" gonKota(w, -dx, -dy, 6.4 * k, dt)
				if w.ch_ <= 0 then w.ch_ = .7 chmura(w, w.x, w.y, 1.4, 4) G.dzwiek("pyk", .4, .7) end
				return
			end
			if d < 4.6 and w.odp <= 0 then nowyStan(w, "l1psik") return end
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 6 * k, dt) else w.stan = "stoi" end
		else return true end
	end
end

-- ---------- który obrazek ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local f4, f8, f2 = floor(czas * 4 + w.faza) % 4, floor(w.faza) % 8, floor(czas * 7) % 2
	if ty == "l1ul" then
		local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or 0, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`l1ul{f}{z}`, L.l1ul, f, z)
	elseif ty == "l1pszczola" then
		local f = st == "l1mierzy" and 4 + floor(t * 14) % 2 or st == "l1pika" and 6 or st == "l1lezy" and 7 + floor(t * 9) % 2 or floor(czas * 16 + w.x) % 4
		return duszek(`l1pszczola{r}{f}`, L.pszczola, r * 22.5, f)
	elseif ty == "l1suslik" then
		if w.pod or st == "idzie" then local f = floor(czas * 12) % 4 return duszek(`l1kret{f}`, L.kret, f) end
		local f = st == "l1strzela" and (t > .5 and (t - .5) % .28 < .1 and t < 1.2 and 6 or 4 + f2) or (st == "l1chowa" or st == "l1wylazi" and t < .15) and 7 or f4
		return duszek(`l1suslik{r}{f}`, L.suslik, r * 22.5, f)
	elseif ty == "l1swierszcz" then
		local f = st == "idzie" and 4 + f8 or st == "l1gra" and (t < .7 and 16 or 12 + floor(t * 12) % 4) or f4
		return duszek(`l1swierszcz{r}{f}`, L.swierszcz, r * 22.5, f)
	end
	local an, f = "stoi", f4
	if st == "idzie" or st == "szarza" then an, f = "idzie", f8 end
	if ty == "l1zajac" then
		if st == "l1sklad" then an, f = "sklad", 0 elseif st == "l1kop" then an, f = "skok", 0
		elseif st == "l1bokl" then an, f = "bije", t < .3 and 0 or 1 elseif st == "l1bokp" then an, f = "bije", t < .24 and 2 or 3
		elseif st == "l1zamach" then an, f = "bije", 4 + floor(t * 12) % 2 elseif st == "l1hak" then an, f = "bije", t < .08 and 6 or 7 end
		return duszek(`l1zajac{an}{r}{f}`, L.zajac, r * 22.5, an, f)
	elseif ty == "l1baran" then
		if st == "l1grzebie" or st == "l1bodzie" and t < .6 then an, f = "celuje", f2 elseif st == "oglusz" then an, f = "oglusz", f2 end
		return duszek(`l1baran{an}{r}{f}`, L.baran, r * 22.5, an, f)
	end
	if st == "l1psik" then an, f = "psik", t < .72 and f2 or 2 end
	return duszek(`l1skunks{an}{r}{f}`, L.skunks, r * 22.5, an, f)
end
-- co policzyć zawczasu po wejściu do krainy: najpierw to, co biega po każdej polanie
local ZAD = { { "zajac", { stoi = 4, idzie = 8, sklad = 1, skok = 1, bije = 8 } }, { "baran", { stoi = 4, idzie = 8, celuje = 2, oglusz = 2 } }, { "skunks", { stoi = 4, idzie = 8, psik = 3 } } }
function L.zadania(l, duszek)
	for r = 0, 15 do
		for _, q in { { "pszczola", 8 }, { "suslik", 7 }, { "swierszcz", 16 } } do for f = 0, q[2] do table.insert(l, function() duszek(`l1{q[1]}{r}{f}`, L[q[1]], r * 22.5, f) end) end end
		for _, q in ZAD do for an, n in q[2] do for f = 0, n - 1 do table.insert(l, function() duszek(`l1{q[1]}{an}{r}{f}`, L[q[1]], r * 22.5, an, f) end) end end end
	end
	for r = 0, 15 do for _, q in { { "stoi", 4 }, { "idzie", 8 }, { "kosa", 7 }, { "kosb", 7 }, { "kosc", 8 }, { "patrzy", 4 }, { "skok", 2 }, { "wbity", 2 }, { "wola", 4 }, { "drga", 2 } } do for f = 0, q[2] - 1 do table.insert(l, function() duszek(`l1strach{q[1]}{r}{f}10`, Bo.strach, r * 22.5, q[1], f, 1, nil) end) end end end
	for r = 0, 14, 2 do for f = 0, 3 do table.insert(l, function() duszek(`l1atrapa{r}{f}`, Bo.atrapa, r * 22.5, f) end) end end
end

-- ---------- rzeczy krainy ----------
local function kr(o, z, r, h, k, x, y) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x or 0, y or 0, z, q[1] * r, q[2] * r, h, k) end end
local S, SJ, SC, JU, JC = PAL.l1siano, PAL.l1zboze, PAL.l1zbozec, PAL.l1jutowy, PAL.l1jutac
-- snopek zboża przewiązany w pasie
local function snop(o, x, y, k, r)
	local b = o:at(x, y, 0, r or 0, k) kr(b, 0, 7.4, 4.4, S) kr(b, 4.4, 5, 2, PAL.czerc) kr(b, 6.4, 7, 3, S)
	for i = 0, 6 do local a = i * pi / 3.5 b:at(cos(a) * .24, sin(a) * .24, .9, 0, 1, -sin(a) * 16, cos(a) * 16):m(0, 0, 0, 1.6, 1.6, 4.4, i % 2 == 0 and SJ or SC) end b:m(0, 0, 9.4, 3, 3, 4, SJ)
end
-- kostka siana ze sznurkami
local function kostka(b, x, y, z, w, d, h) b:m(x, y, z, w, d, h, S) b:m(x, y, z + h - .1, w * .86, d * .8, .5, SJ) for q = -1, 1, 2 do b:m(x + q * w * .27, y, z - .05, 1, d + .5, h + .6, JC) end for i = -1, 1 do b:m(x + i * w * .3, y - d * .5 - .1, z + h * .4, 1.4, .4, .6, SJ) end end
L.RUP = { 1, 2, 3, 1, 4 }
L.RUPKOL = { { S, SJ, SC }, { S, SJ, JC }, { PAL.stalj, PAL.stal, PAP }, { PAL.czerj, PAL.zielj, PAL.roz } }
function L.rupiec(typ, f)
	local o = R.model(f * 23 - 40, 1.1)
	if typ == 1 then snop(o, 0, 0, 1.15, f * 30) if f == 2 then snop(o, .8, -.3, .8, 20) end
	elseif typ == 2 then kostka(o, 0, 0, 0, 14, 9, 7.4) if f == 3 then kostka(o, 0, 0, 7.4, 9, 7, 5) elseif f == 1 then o:m(3, 0, 7.8, 4, 4, 1, PAL.czerj) o:m(3, 0, 8.8, 1, 1, 1, PAL.zielj) end
	elseif typ == 3 then -- bańka na mleko z łapką
		kr(o, 0, 10, 8.4, f == 2 and PAL.niebj or PAL.stalj) kr(o, 1, 10.4, 1, PAL.stal) kr(o, 8.4, 7, 2.4, PAL.stal) kr(o, 10.8, 8, 1.4, PAL.stalj) o:m(0, 0, 12.2, 4, 1.2, 1.4, PAL.stal) for q = -1, 1, 2 do o:m(q * 5.6, 0, 5, 1, 3, 3, PAL.stal) end
		o:m(0, -5.1, 3, 3, .5, 2, INK) for i = -1, 1 do o:m(i * 1.5, -5.1, 5.4 + (i == 0 and .5 or 0), 1, .5, 1, INK) end
	else -- doniczka z kwiatami
		kr(o, 0, 8, 5, PAL.ceglac) kr(o, 5, 9.4, 1.6, PAL.cegla) kr(o, 6, 7.4, .9, PAL.pien) for i = 0, 4 do local a = i * 1.257 + f local k = ({ PAL.czerj, PAP, PAL.blyskj, PAL.roz })[(i + f) % 4 + 1] local z = 9 + i % 3 * 1.6 o:m(cos(a) * 2.8, sin(a) * 2.8, 6.6, .8, .8, z - 6, PAL.zielj) o:m(cos(a) * 2.8, sin(a) * 2.8, z, 3, 3, 1.4, k) o:m(cos(a) * 2.8, sin(a) * 2.8, z + 1.3, 1.2, 1.2, .6, PAL.zloto) end
	end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę zamyka płot ze sztachet, wyrasta spod ziemi razem z kukurydzą; e = 0..6
function L.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .8, PAL.pien) o:m(0, 0, .8, 3.2, 9, .5, PAL.l1lakac)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -1, 1 do local z = h - (i == 0 and 0 or 2) o:m(.6, i * 3.3, .8, 1.6, 2.6, z, i == 0 and PAP or PAL.krem) o:m(.6, i * 3.3, z + .8, 1.5, 1.5, 1.4, PAP) end
	if h > 9 then o:m(1.9, 0, 5, 1.2, 10, 1.8, PAL.wieko) o:m(1.9, 0, h - 5.4, 1.2, 10, 1.8, PAL.wieko) end
	for i = -1, 1, 2 do o:m(-1.8, i * 2.4, .8, 1.5, 1.5, h + 3, PAL.l1kukuc) o:at(-.18, i * .24, h * .07, 0, 1, i * 34):m(0, 0, 0, 1.2, 1.4, 5, PAL.l1kuku) o:m(-1.8, i * 2.4, h * .5 + 1, 2.2, 2.2, 4, PAL.zloto) o:m(-1.8, i * 2.4, h + 3.6, 2.4, 2.4, 1.6, PAL.l1kuku) end
	if sr then o:m(3, 0, h * .6, .5, 4.4, 3.4, JU) o:m(3.4, 0, h * .6 + .8, .4, 2, 1.4, INK) end
	return R.duszek(o, { prog = .5 })
end
-- ściana z kostek siana zasłania ukryte przejście; u = ile razy oberwała
function L.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 2 + (w + 1) % 2 do
		if not (u == 1 and w == 2 and i ~= 1) and not (u > 1 and w > 0 and not (w == 1 and i == 0)) then
			local y, x = -15 + i * 10 + (w % 2) * 5, (w + i) % 2 - .5
			o:m(x, y, w * 7.4, 12, 9.8, 7.5, (w + i) % 2 == 0 and S or SJ) o:m(x, y, w * 7.4 + 7.4, 10, 8, .5, SJ) for q = -1, 1, 2 do o:m(x, y + q * 2.7, w * 7.4 - .05, 12.5, .9, 7.8, JC) end
		end
	end end
	-- przez szpary wieje i widać ciemność, więc wiadomo, że coś tam jest
	if u < 2 then for _, q in { { -10, 7 }, { 0, 6.6 }, { 10, 7.2 } } do o:m(6.6, q[1], q[2], .5, 1.4, 1.8, INK) end o:m(6.9, 5, 9, .5, 3, 2.4, INK) for q = -1, 1, 2 do o:m(7.2, 5 + q * .8, 10, .3, .7, .9, PAL.blyskj) end end
	if u > 0 then for i = 0, 5 do o:at(.7 + i % 2 * .3, -1.4 + i * .55, 0, i * 50):m(0, 0, 0, 5, 1, .9, i % 2 == 0 and S or SJ) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- skrzynia: drewniana paka z plonami; ukryta jest obrośnięta, a po bossie wielka i złota
function L.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.75 or 1.25)
	local a, b, m = zl and PAL.czer or uk and PAL.drzewo7 or PAL.wieko, zl and PAL.korona or uk and PAL.mech or PAL.pien, zl and PAP or PAL.zloto
	o:m(0, 0, 0, 15.6, 10.8, 1.6, b) o:m(0, 0, 1.4, 14.6, 9.8, 5.8, a) for z = 0, 1 do o:m(0, -5, 2.6 + z * 2.2, 14.8, .4, .5, b) end for q = -1, 1 do o:m(q * 6.6, 0, 0, 2, 11, 7.4, b) end
	for q = -1, 1, 2 do o:m(q * 3.4, -5.3, 2.2, 2.6, .5, 3.4, SJ) o:m(q * 3.4, -5.6, 3.4, 3, .4, .8, PAL.czerc) end
	if e > 0 then o:m(0, 0, 6.6, 12.8, 8.2, .9, PAL.zloto) for i = 0, 4 do o:m(-4.6 + i * 2.3, (i % 2) * 3 - 1.5, 7.2, 2, 2, 1.1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .72, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.6, 1.8, b) w:m(0, -5, 1.8, 13.8, 8.8, 1.6, a) w:m(0, -5, 3.4, 11.4, 6, 1, a) for q = -1, 1 do w:m(q * 6.4, -5, 0, 2.1, 11, 2.7, b) end
	-- kłosy na wieku układają się w kocie uszy
	for q = -1, 1, 2 do local k = w:at(q * .42, -.5, .4, 0, 1, 0, q * 20) k:m(0, 0, 0, 1.4, 1.4, 3, SJ) k:m(0, 0, 2.6, 2.4, 1.8, 3, S) k:m(0, 0, 5.4, 1.2, 1.2, 1.4, SJ) end
	w:m(0, -10.6, -1.8, 3.2, .9, 3.6, m) w:m(0, -11, -1, 1, .4, 1.6, INK)
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: mała czerwona stodoła z kocimi uszami; dach otwiera się jak wieko
function L.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 20, 14, 1.4, PAL.skala) for i = 0, 5 do o:m(-8 + i * 3.2, -6.4, 1.2, 1.2, 1.2, 1 + i % 2, S) end
	o:m(0, 0, 1.4, 16, 10.6, 8.6, PAL.czer) for i = -3, 3 do o:m(i * 2.3, -5.4, 1.4, .4, .4, 8.6, PAL.czerc) end for q = -1, 1, 2 do o:m(q * 7.4, -5, 1.4, 1.6, 1.4, 8.8, PAP) end o:m(8.1, 0, 5, .4, 4, 3, PAL.czerc) for i = -1, 1, 2 do o:m(8.1, i * 3, 1.4, .3, .4, 8.4, PAL.czerc) end
	-- wrota na krzyż, a w nich oczy
	o:m(0, -5.7, 1.4, 8, .5, 7, PAL.czerc) o:m(0, -6, 7.8, 8.6, .5, 1, PAP) for q = -1, 1, 2 do o:m(q * 4, -6, 1.4, .9, .5, 7, PAP) o:at(0, -.6, .46, 0, 1, 0, q * 50):m(0, 0, -4, .8, .4, 8, PAP) end
	for q = -1, 1, 2 do o:m(q * 2.1, -6.3, 5, 1.7, .5, 1.9, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.zloto) or INK) end
	if stan > 1 then o:m(0, 0, 9.4, 13, 8, .9, PAL.zloto) for i = 0, 4 do o:m(-5 + i * 2.5, i % 2 * 3 - 1.5, 10.2, 2, 2, 1.2, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .53, 1, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.4, 0, 18, 13, 1.4, PAL.skrzynia) w:m(0, -5.4, 1.4, 17, 10, 1.8, PAL.mapa) w:m(0, -5.4, 3.2, 17, 6.6, 1.8, PAL.skrzynia) w:m(0, -5.4, 5, 17, 3, 1.4, PAL.mapa) w:m(0, -5.4, 6.4, 17.6, 1.4, .8, PAP)
	for q = -1, 1, 2 do w:m(q * 5.6, -5.4, 5.6, 4, 2.6, 3.4, PAL.czer) w:m(q * 5.6, -5.4, 9, 2.2, 2.2, 1.6, PAL.czer) w:m(q * 5.6, -6.8, 6.4, 2, .4, 2.2, PAL.roz) end
	w:m(0, -12, -1.4, 3, .8, 3, PAL.zloto)
	return R.duszek(o, { prog = .5 })
end
-- dożynkowy ołtarzyk: słomiany kot, rybie ości na bochenku, świece w dyniach; stan 0 = czeka, 1 = płonie, 2 = zgasł
function L.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 21, 1.6, PAL.skala) kostka(o, 0, 1, 1.4, 16, 11, 6.6) o:m(0, .8, 8.2, 12, 11.8, .5, PAL.czer) o:m(0, -4.8, 4.6, 9, .5, 3.8, PAL.czer) for i = -1, 1 do o:m(i * 3, -5.1, 4.2, 1.2, .4, 1, PAL.zloto) end
	o:m(0, -1.8, 8.6, 10, 5.4, 1, PAL.wieko) o:m(0, -1.8, 9.6, 8.4, 1, .9, PAP) for i = -2, 2 do o:m(i * 1.6, -1.8, 9.6, .7, 4.4 - abs(i) * .6, .8, PAP) end o:m(-4.8, -1.8, 9.6, 2.4, 2.6, 1.6, PAP) o:m(-5.4, -2.6, 10.6, .7, .7, .7, INK) o:m(4.8, -1.8, 9.6, 1, 3.8, 1, PAP)
	for q = -1, 1, 2 do local x = q * 9 o:m(x, -4.6, 1.4, 4.4, 4.4, 3, PAL.korona) o:m(x, -4.6, 1.2, 3, 5, 3, PAL.zlotoc) o:m(x, -4.6, 4.2, 1.7, 1.7, 3.6, PAP) if stan < 2 then o:m(x, -4.6, 7.8, 1, 1, 1.4 + f % 2 * .7, stan == 1 and PAL.czerj or PAL.zloto) end o:at(q * .84, .5, .1, 0, .72):m(0, 0, 0, 5, 5, 6, S) snop(o, q * .88, .52, .85, q * 20) end
	-- słomiany kot z tyłu
	local t = stan == 1 and PAL.czer or stan == 0 and PAL.zloto or PAL.latarnia
	o:m(0, 4.6, 8.4, 6.6, 5, 6.6, S) o:m(0, 4.6, 10.4, 7, 5.3, 1, PAL.czerc) o:m(0, 4, 15, 7.6, 6, 5.6, SJ) for q = -1, 1, 2 do o:m(q * 2.6, 4.2, 20.6, 2.2, 1.8, 2.6, S) o:m(q * 1.8, .8, 17, 1.6, .5, 1.8, stan == 2 and INK or t) o:m(q * 3.6, .8, 16, 2.4, .4, .5, SC) end o:m(0, .8, 16, 1.2, .5, .8, INK)
	if stan == 1 then for i = 0, 5 do local a = i * 1.05 + f * .5 o:m(cos(a) * 6, 4 + sin(a) * 5, 17 + (i * 2 + f) % 5, .9, .9, 1.4, i % 2 == 0 and PAL.czerj or PAL.zloto) end end
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do obozu: słup w snopach, latarnia i deska z łapką
function L.powrot()
	local o = R.model(20, 1.35)
	kr(o, 0, 9, 1.6, PAL.pien) o:m(0, 0, 0, 2.6, 2.6, 23, PAL.wieko) snop(o, .5, .2, .8, 0) snop(o, -.46, .1, .66, 40)
	o:m(1, -1.7, 14, 15, 1.4, 5.2, PAP) o:m(9, -1.7, 15, 2.8, 1.4, 3.2, PAP) o:m(1, -2.5, 14, 15, .3, .6, PAL.krem) o:m(-1, -2.6, 15.2, 3, .5, 2, PAL.czer) for i = -1, 1 do o:m(-1 + i * 1.5, -2.6, 17.5, 1, .5, 1, PAL.czer) end
	o:m(0, 0, 23, 3.6, 3.6, 3.8, PAL.swiatlo) o:m(0, 0, 26.8, 4.8, 4.8, 1, JC) o:m(0, 0, 27.8, 3, 3, 1.4, JC)
	return R.duszek(o, { prog = .5 })
end
L.SCHOWKI = {
	{ n = "MILK CAN", dz = "puszka", rys = function(e)
		local o = R.model(16, 1.35)
		kr(o, 0, 10, 9, PAL.stalj) kr(o, 1.2, 10.4, 1, PAL.niebc) kr(o, 6.6, 10.4, 1, PAL.niebc) kr(o, 9, 7, 2.4, PAL.stal) for q = -1, 1, 2 do o:m(q * 5.6, 0, 5, 1.2, 3, 3.4, PAL.stal) end
		if e == 1 then kr(o, 11.4, 6, .4, PAP) o:at(.9, -.5, .1, 30, 1, 0, 60):m(0, 0, 0, 7, 7, 1.4, PAL.stalj) o:m(1.6, -5.6, 0, 6, 4, .4, PAP) o:m(0, 0, 11.6, 2, 2, 1, PAL.zloto) else kr(o, 11.4, 8, 1.4, PAL.stalj) o:m(0, 0, 12.8, 4, 1.2, 1.4, PAL.stal) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "HAY PILE", dz = "szur", rys = function(e)
		local o = R.model(-10, 1.35)
		if e == 0 then kr(o, 0, 17, 4, S) kr(o, 4, 13.6, 3, SJ) kr(o, 7, 9, 2.6, S) kr(o, 9.6, 4.4, 1.8, SJ) else kr(o, 0, 19, 3, S) kr(o, 3, 9, 1.6, SJ) o:m(0, -2, 4, 5, 4, 1, PAL.zloto) o:m(1, -3, 5, 2, 2, .8, PAL.blyskj) end
		for i = 0, 7 do local a = i * .785 o:at(cos(a) * .7, sin(a) * .7, .12 + i % 3 * .16, i * 45 + 90, 1, 30):m(0, 0, 0, 1, 1, 4, i % 2 == 0 and SJ or SC) end
		o:at(.5, .1, e == 0 and .5 or .1, 0, 1, 14, 18):m(0, 0, 0, 1.2, 1.2, 14, PAL.pien) -- widły
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "WHEELBARROW", dz = "drewno", rys = function(e)
		local o = R.model(28, 1.3)
		for q = -1, 1, 2 do o:m(q * 3.6, 4, 3.6, 1.2, 17, 1.2, PAL.pien) o:m(q * 3.6, 6, 0, 1.2, 1.2, 4, PAL.pien) end o:at(0, -.8, .28, 0, 1):m(0, 0, -2.8, 2, 5.6, 5.6, PAL.latarnia) o:m(0, -8, -.4 + 1.2, 2.4, 3.4, 3.4, PAL.czer)
		o:m(0, 0, 4.6, 9, 9, 1, PAL.czer) for q = -1, 1, 2 do o:m(q * 5, 0, 4.8, 1, 10, 4.4, PAL.czer) o:m(0, q * 5, 4.8, 10, 1, 4.4, PAL.czer) end
		if e == 0 then for i = 0, 5 do o:m(-3 + i % 3 * 3, -2 + i // 3 * 4, 6, 3, 3, 3.6 + (i * 2) % 3, ({ PAL.czerj, PAL.zielj, PAL.korona })[i % 3 + 1]) end o:m(0, 0, 9, 3, 3, 2.4, PAL.czerj) else o:m(0, 0, 5.6, 8.4, 8.4, .8, PAL.zloto) o:m(2, -1, 6.4, 2, 2, 1, PAL.blyskj) o:m(-8, -3, 0, 3, 3, 2.6, PAL.czerj) o:m(8, -5, 0, 3, 3, 2.6, PAL.zielj) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "FALLEN NEST", dz = "osc", rys = function(e)
		local o = R.model(0, 1.4)
		for i = 0, 11 do local a = i * .524 o:at(cos(a) * .66, sin(a) * .66, 0, i * 30):m(0, 0, 0, 2.6, 4.6, 3 + i % 2, i % 3 == 0 and PAL.pien or i % 3 == 1 and JC or PAL.skoraj) end kr(o, 0, 10, 1.4, PAL.pien) kr(o, 1.4, 9, .6, S)
		for i, q in { { -2, 1 }, { 2, 1.4 }, { 0, -2 } } do if e == 0 then o:m(q[1], q[2], 1.6, 3.2, 3.2, 3.4, i == 2 and PAP or PAL.niebj) o:m(q[1], q[2], 4.8, 2, 2, 1, i == 2 and PAP or PAL.niebj) else o:m(q[1], q[2], 1.6, 3.4, 3.4, 1.6, i == 2 and PAP or PAL.niebj) o:m(q[1], q[2], 2.6, 2, 2, 1, PAL.zloto) end end
		o:at(.9, -.3, .1, 30, 1, 50):m(0, 0, 0, 1.4, .6, 6, PAL.mrokj)
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "FARMER'S LUNCH", dz = "karton", rys = function(e)
		local o = R.model(-18, 1.3)
		for i = -2, 2 do for j = -1, 1 do o:m(i * 3.4, j * 3.8 - 1, 0, 3.4, 3.8, .5, (i + j) % 2 == 0 and PAL.niebj or PAP) end end
		o:m(0, 0, .4, 11, 7.4, 5.6, JU) for i = 0, 1 do o:m(0, 0, 1.4 + i * 2.4, 11.5, 7.9, .9, JC) end
		local w = o:at(0, .37, .6, 0, 1, e * -76) w:m(0, -3.7, 0, 11.4, 7.8, 1.2, JC) w:m(0, -3.7, 1.2, 9, 5.4, .5, PAL.niebj)
		if e == 1 then o:m(0, 0, 5.6, 9.4, 6, .8, PAL.zloto) o:m(-7, -5, .5, 3, 2.4, 1.6, PAL.zloto) else o:m(6.8, -4.6, .5, 2.4, 2.4, 3.6, PAP) end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- kot z zadaniem: farmer z wiadrem na głowie ----------
local function kapelusz(f)
	local o = R.model(25, 1.35)
	local z = ({ 0, .5, 1, .5 })[f % 4 + 1]
	kr(o, z, 17, 1, JU) kr(o, z + 1, 10, 3.6, JU) kr(o, z + 1, 10.6, 1.4, PAL.czer) kr(o, z + 4.6, 7.4, 1.6, JU) for q = -1, 1, 2 do o:m(q * 6.4, 0, z + 1, 2.4, 3, .5, INK) end -- dziury na uszy
	o:at(.45, .2, z * .1 + .3, 0, 1, 0, 24):m(0, 0, 0, 1, 2.4, 6, PAL.blyskj)
	for i = 0, 3 do local a = i * 1.57 + f * .4 o:m(cos(a) * 9, sin(a) * 9, 3 + (i + f) % 4 * 1.6, .9, .9, .9, PAL.zloto) end
	return R.duszek(o, { prog = .5 })
end
L.MOWA = {
	kot = "l1farmer", n = "OLD BARLEY",
	nowe = "My scarecrow woke up,\nstole my scythe AND\nmy lucky straw hat!", ma = "Look in the sheep\npasture, down south.\nThis bucket echoes. Echoes.", gotowe = "My hat! You're a hero.\nPsst: one wall of hay\nby the orchard is hollow.", koniec = "I kept the bucket.\nIt grew on me.",
	ile = function() return require(script.Parent.Kampania).st.l1kap and 1 or 0 end, trzeba = 1, zl = 2000, exp = 1300,
	rzecz = { k = "l1kap", tab = "BARLEY'S HAT", n = "LUCKY HAT FOUND", m = kapelusz }, nag = "spodnies", jak = 4,
}
L.RADAK = "The hat lies in the fenced sheep pasture in the south."
L.KOT = { "l1farmer", function(fut)
	return { fut = fut("popiel"), stroj = { t = PAL.czer, n = PAL.niebc, b = PAL.skora, szal = PAL.zloto },
		-- ogrodniczki: szelki i kieszeń z marchewką
		tulow = function(b) for q = -1, 1, 2 do b:m(q * 2.6, -3.3, 1, 1.4, .6, 7, PAL.niebc) b:m(q * 2.6, -3.7, 6, 1, .4, 1, PAL.zloto) end b:m(0, -3.4, 1, 5.4, .7, 4, PAL.niebc) b:m(0, -3.9, 2, 2.6, .4, 2, PAL.mapa) b:m(.5, -3.8, 4, .9, .5, 1.6, PAL.zielj) end,
		-- blaszane wiadro z uchem, spod którego widać oczy
		glowa = function(h) h:m(0, .2, 9.6, 14.4, 12.6, 1.4, PAL.stal) h:m(0, .2, 11, 13, 11.4, 4, PAL.stalj) h:m(0, .2, 15, 11.6, 10, 3.4, PAL.stalj) h:m(0, .2, 13, 13.3, 11.7, .8, PAL.stal) h:m(0, .2, 18.4, 10.4, 8.8, .8, PAL.stal) for q = -1, 1, 2 do h:m(q * 7.2, -1, 10, 1, 1.4, 5, PAL.latarnia) end h:m(0, -7, 9, 13, .8, .9, PAL.latarnia) h:m(3, -5.8, 13, 2.4, .5, 2, PAL.skoraj) end }
end }

-- ---------- żywe rzeczy krainy ----------
-- skrzydła wiatraka: wieża stoi na planszy (stawia ją Skladak.luau), tu kręcą się same skrzydła; f = 0..11, po czterech ramionach to ćwierć obrotu
function L.skrzydla(f)
	local o = R.model(0, 1)
	for i = 0, 3 do
		local a = o:at(0, 0, 6.3, 0, 1, 0, i * 90 + f * 7.5)
		a:m(0, 0, 2, 2.4, 2, 58, PAL.pien) a:m(5.4, .4, 14, 10, .8, 42, PAL.krem) for q = 0, 5 do a:m(5.4, -.4, 14 + q * 8, 10.6, .8, 1.2, PAL.wieko) end a:m(10.6, -.4, 14, 1.2, .8, 42, PAL.wieko) a:m(5.4, 0, 47, 10, 1, 6, PAL.czerj)
	end
	o:m(0, -1, 59.4, 7.2, 5, 7.2, PAL.czer) o:m(0, -3.8, 61.2, 3.6, 1.4, 3.6, PAL.zloto)
	return R.duszek(o, { prog = .9 })
end
-- motyl: f = barwa * 2 + skrzydła
function L.motyl(f)
	local o = R.model(30, 1.1) local k, s = ({ PAP, PAL.blyskj, PAL.niebj })[f // 2 + 1], f % 2 == 0 and 24 or -48
	o:m(0, 0, 0, .8, 3, .8, INK) for q = -1, 1, 2 do local w = o:at(0, 0, .05, 0, 1, 0, q * s) w:m(q * 1.8, -.8, 0, 3, 2.4, .5, k) w:m(q * 1.4, 1.4, 0, 2.2, 1.8, .5, k) end
	return R.duszek(o, { prog = .8 })
end
local MOT = {} for i = 1, 14 do local a = i * 2.4 MOT[i] = { x = -46 + i * 7.1, y = 30 - i * 5.3 + sin(a) * 9, a = a, k = i % 3 } end
local widac = nil
function L.duszki(dodaj, duszek, czas)
	widac = widac or require(script.Parent.Kampania).widziane
	local z = require(script.Parent.Obraz).zlozona("las1")
	for i, q in z and z.gdzie.wiatrak or {} do
		-- wieża stoi za polaną, więc liczy się, czy widać polanę przed nią
		local wx, wy = q[1], q[2]
		if widac(wx + 3, wy - 5) or widac(wx + 6, wy - 6) or widac(wx + 8, wy - 9) then local f = floor(czas * 5 + i * 3) % 12 dodaj(duszek("l1skrz" .. f, L.skrzydla, f), { x = wx, y = wy - 3.9 }, 3.25) end
	end
	for _, m in MOT do
		local x, y = m.x + sin(czas * .5 + m.a) * 3 + sin(czas * 1.7 + m.a) * .6, m.y + cos(czas * .4 + m.a * 2) * 3
		if widac(x, y) then local f = m.k * 2 + floor(czas * 9 + m.a) % 2 dodaj(duszek("l1motyl" .. f, L.motyl, f), { x = x, y = y }, 1.4 + sin(czas * 3 + m.a) * .4) end
	end
end
function L.krok(dt) if wrogowie_ then Bo.krok(wrogowie_) end for _, p in require(script.Parent.Bestie).poc do if not p.fr and p.typ:sub(1, 2) == "l1" then Bo.pocisk(p) end end end
return L
