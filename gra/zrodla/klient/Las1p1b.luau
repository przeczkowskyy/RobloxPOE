--!native
--!optimize 2
-- Boss pierwszego poziomu słonecznych łąk: BILLY THE KID, kozioł rewolwerowiec, który żuje puszki i zna tylko jedno słowo: „DRAW!”.
-- Kopie do tyłu jak muł, beka puszkami, wyrywa płot z ziemi, strzela z sześciostrzałowca i wyzywa na pojedynek w samo południe.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local F, FC, CZ, SK = PAL.bialy, PAL.bialyp, PAL.latarnia, PAL.skora -- sierść, łaty, czarny strój, skóra
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- rewolwer z puszki po fasoli: lufa wzdłuż -y; ogien = błysk u wylotu
local function rewolwer(w, ogien)
	w:m(0, .6, -1.6, 1.3, 1.5, 3, PAL.pien) w:m(0, -.6, .8, 1.5, 2.6, 1.8, PAL.stal) w:m(0, -.8, .5, 2.1, 1.7, 2.3, PAL.stalj)
	w:m(0, -3.6, 1.1, 1.3, 3.8, 1.3, PAL.stal) w:m(0, -5.6, .7, 2.1, 1.2, 2.1, PAL.czer) w:m(0, -6.3, .9, 1.4, .3, 1.7, INK) w:m(0, 1, 2.4, .7, .8, .8, PAL.stal)
	if ogien then w:m(0, -7.6, .3, 3.4, 1.6, 3.2, PAL.blyskj) w:m(0, -8.8, 1, 1.8, 2, 1.8, PAL.blysk) for q = -1, 1, 2 do w:m(q * 1.9, -8, 1.4, 1.4, 1, 1, PAL.czerj) end end
end
-- puszka: r = średnica
local function puszka(o, x, y, z, r, k) kr(o, x, y, z, r, r * 1.3, k or PAL.czer) kr(o, x, y, z - .02, r * 1.08, r * .16, PAL.stalj) kr(o, x, y, z + r * 1.2, r * 1.08, r * .16, PAL.stalj) kr(o, x, y, z + r * .5, r * 1.05, r * .34, PAP) end
-- kawałek płotu, który trzyma za słupek: rozciąga się wzdłuż -y
local function plot(w)
	for i = 0, 2 do w:m(0, -4 - i * 7, -4.4, 1.7, 1.7, 9.4, PAL.pien) w:m(0, -4 - i * 7, 5, 1.1, 1.1, 1, PAL.pien) end
	for q = -1, 1, 2 do w:m(.4, -10.6, q * 2.2 - .8, .9, 19, 1.7, PAL.wieko) w:m(.9, -7 - q * 5, q * 2.2 - .4, .3, 2, .9, INK) end
	for i = 0, 2 do w:m(0, -4 - i * 7, -5.4, 2.6, 2.4, 1.4, PAL.skoraj) end
end
local function beczka(o, z, f)
	local b = o:at(0, 0, z * .1, 0, 1, f * -11.25)
	for i = 0, 7 do local c = b:at(0, 0, 0, 0, 1, i * 45) c:m(0, 0, 3.4, 13, 4.4, 2.4, i % 2 == 0 and PAL.wieko or SK) for q = -1, 1, 2 do c:m(q * 4.4, 0, 3.6, 1.4, 4.8, 2.6, PAL.stal) end end
	b:m(0, 0, -3.6, 12.4, 7.2, 7.2, PAL.pien) for q = -1, 1, 2 do b:m(q * 6.5, 0, -.7, .6, 1.5, 1.5, INK) end
end
-- pozy: z = uniesienie, no = przechył całości, pr/tu = tułów, gt/gr/gb = głowa, ke = kapelusz na oczy; r/l = ręka { w przód, na bok, zgięcie }, pn/ln = noga { w przód, zgięcie }; ge = otwarty pysk, pol = pełne policzki; co = co trzyma w prawej
local function poza(an, f)
	local s4, s8 = ({ 0, 1, 0, -1 })[f % 4 + 1], sin(f / 8 * 2 * pi)
	local P = { z = 0, no = 0, pr = 6, tu = 0, gt = 0, gr = 0, gb = 0, ke = 0, r = { 4, 40, 62 }, l = { -14, 44, 88 }, pn = { 8, -14 }, ln = { 6, -14 }, ge = 0, pol = 0, bo = 0 }
	if an == "stoi" then P.z = abs(s4) * .25 P.pol = f % 2 P.ge = f % 2 * .5 P.gr = s4 * 5 P.r[2] = 40 + s4 * 4 P.zdz = true
	elseif an == "idzie" then -- kołysze się jak kowboj po długiej jeździe
		P.no = s8 * 5 P.tu = -s8 * 12 P.z = abs(cos(f / 8 * 2 * pi)) * .9 P.pn, P.ln = { s8 * 34, -20 - max(0, -s8) * 40 }, { -s8 * 34, -20 - max(0, s8) * 40 } P.r[1], P.l[1] = 4 - s8 * 22, -14 + s8 * 16 P.gb = -s8 * 4 P.zdz = true
	elseif an == "kop" then -- 0, 1 podpiera się przednimi kopytami i ogląda przez ramię; 2 wierzga; 3 opada
		P.pr = ({ 58, 62, 78, 64 })[f + 1] P.z = ({ -.5, 0, 4.4, .5 })[f + 1] P.r, P.l = { 62, 14, 10 }, { 62, 14, 10 } if f == 2 then P.r, P.l = { 84, 10, 0 }, { 84, 10, 0 } end
		P.pn = ({ { 46, -96 }, { 54, -110 }, { -82, 0 }, { -10, -60 } })[f + 1] P.ln = ({ { 34, -84 }, { 44, -100 }, { -70, -6 }, { 4, -50 } })[f + 1]
		P.gt, P.gr = -46, f < 2 and (f == 0 and 34 or 44) or 0 P.ge = f == 2 and 1 or 0
	elseif an == "bek" then -- 0, 1 żuje z pełnymi policzkami, 2 łapie powietrze, 3 BEEEK
		P.pol = f < 3 and 2 + f % 2 or 0 P.pr = ({ 4, 8, -18, 30 })[f + 1] P.gt = ({ 4, -4, -34, 4 })[f + 1] P.ge = f == 3 and 2 or f == 1 and .6 or 0 P.r, P.l = { 26, 30, 70 }, { 26, 30, 70 } if f == 3 then P.r, P.l = { -34, 46, 30 }, { -34, 46, 30 } P.z = .8 end
	elseif an == "plot" then -- 0 wyrywa, 1 zamach z prawej, 2 środek, 3 koniec po lewej, 4 nad głową, 5 wbity przed sobą
		P.co = "plot" P.tu = ({ 0, 74, -4, -84, 0, 0 })[f + 1] P.pr = ({ 40, 6, 16, 8, -16, 40 })[f + 1] P.z = f == 4 and 1.4 or 0
		P.r = ({ { 40, 0, 10 }, { 84, 8, 0 }, { 88, 4, 0 }, { 84, 0, 0 }, { 172, -4, 0 }, { 66, -2, 0 } })[f + 1] P.l = { P.r[1], -12, 8 } P.gr = -P.tu * .7 P.ge = (f == 2 or f == 5) and 1.4 or 0 P.pn, P.ln = { -18, -10 }, { 28, -26 } P.gt = -P.pr * .6
	elseif an == "duel" then -- 0, 1 palce drżą nad kaburą, 2 wyciąga i celuje, 3 strzał, 4 dmucha w lufę
		P.pn, P.ln = { 4, -10 }, { 4, -10 } P.szer = 1 P.r = f < 2 and { -6, 34 + f * 5, 50 } or f == 2 and { 88, 2, 0 } or f == 3 and { 112, 2, 14 } or { 60, 6, 108 } P.l = { -10, 48, 30 } P.pr = f < 2 and 10 or f == 3 and -10 or 2 P.gt = f < 2 and 8 or 0 P.ke = f < 2 and 1 or 0 P.co = f > 1 and "rew" or nil P.ogien = f == 3
		if f == 4 then P.gt = 12 P.ge = .5 end
	elseif an == "strzela" then -- lewym kopytem przeładowuje, prawym pali
		P.co = "rew" P.r = f % 2 == 0 and { 84, -4, 0 } or { 100, -4, 10 } P.l = f % 2 == 0 and { 66, -30, 40 } or { 84, -36, 20 } P.ogien = f % 2 == 1 P.pr = f % 2 == 0 and 4 or -8 P.tu = 10 P.pn, P.ln = { -20, -8 }, { 26, -24 } P.ge = f % 2 == 1 and 1 or .3
	elseif an == "pusty" then -- magazynek pusty: wytrząsa łuski
		P.co = "rew" P.r = { 60, 10, 60 + f * 20 } P.l = { 60, -10, 80 } P.gt = 22 P.pr = 12 P.ge = .4
	elseif an == "beczka" or an == "beczkas" then -- drepcze na toczącej się beczce
		P.bo = 1 P.pn, P.ln = { s4 * 26, -30 }, { -s4 * 26, -30 } P.no = s4 * 7 P.z = 15.4 + abs(s4) * .5 P.l = { 10, 84, 10 } P.r = an == "beczkas" and { 84, 6, 0 } or { 10, 84, 10 } P.co = "rew" P.ogien = an == "beczkas" and f % 2 == 1 P.ge = .6
	elseif an == "wola" then P.r, P.l = { 168, 22 + s4 * 8, 0 }, { 168, 22 - s4 * 8, 0 } P.co = "rew" P.ogien = f % 2 == 1 P.gt = -26 P.pr = -8 P.ge = 1.6 P.z = abs(s4) * 1.4 P.gb = s4 * 6
	elseif an == "oglusz" then P.no = f == 0 and 7 or -6 P.pr = 18 P.gb = f == 0 and -20 or 18 P.gt = 10 P.ke = 2 P.r, P.l = { 14, 16, 6 }, { 10, 20, 6 } P.pn, P.ln = { 16, -34 }, { 10, -28 } P.ge = 1 P.gwi = f + 1
	elseif an == "spi" then P.pr = -6 P.r, P.l = { 60, -36, 86 }, { 56, -38, 90 } P.gt = 16 P.ke = 3 P.pn = { 30, -8 } P.ln = { -4, 0 } P.pol = f % 2 P.klos = true
	elseif an == "lypie" then P.r = { 150, 4, 96 } P.l = { -14, 44, 88 } P.gt = 0 P.ke = f == 0 and 2 or 0 P.klos = f == 0 end -- unosi rondo kopytem
	P.gt -= 13 -- kamera patrzy z góry, więc trzyma pysk wyżej
	return P
end
local function kapelusz(h, bez)
	h:m(0, .4, 0, 11, 7.6, .8, CZ) h:m(0, .4, 0, 8.6, 9.4, .8, CZ) for q = -1, 1, 2 do h:m(q * 5.6, .6, .5, 1.5, 6.4, 1.1, CZ) end
	h:m(0, .8, .8, 5.8, 5.4, 3.2, CZ) h:m(0, .8, .8, 6.2, 5.8, 1.1, PAL.czer) for q = -1, 1, 2 do h:m(q * 1.9, .8, 4, 1.7, 4.8, 1.2, CZ) end
	h:m(0, -2.2, .7, 2, .5, 1.5, PAL.zloto) h:m(3.8, -2.6, .75, 1.1, 1.1, .2, INK) -- dziura po kuli
end
function Bo.billy(rot, an, f, fa, bez)
	local o = R.model(rot, 2.35)
	local P = poza(an, f)
	if P.bo == 1 then beczka(o:at(0, 0, 0, 90), 6.6, f) end
	local n = o:at(0, 0, P.z * .1, 0, 1, 0, P.no)
	local bio = .92
	-- nogi: skórzane ochraniacze, chude pęciny, kopyta
	for q = -1, 1, 2 do
		local c = q > 0 and P.pn or P.ln
		local d, u = reka(n, q, .23 + (P.szer or 0) * .06, 0, bio, c[1], 4 + (P.szer or 0) * 12, c[2], 4.6, 4.2, 3.2, SK, F)
		u:m(q * 1.6, 0, -4.8, .9, 3.8, 5, PAL.skoraj) u:m(0, 0, -5, 3.7, 3.8, 1.2, PAL.skoraj)
		d:m(0, -.3, -.4, 2.9, 3.4, 2, INK) d:m(0, -.3, 1.4, 2.7, 2.9, .9, FC)
	end
	local b = n:at(0, 0, bio, P.tu, 1, P.pr)
	-- pas z nabojami, kabura, ogonek
	b:m(0, 0, -.9, 7.4, 6, 2.6, SK) b:m(0, 0, .9, 8, 6.5, 1.5, PAL.pien) b:m(0, -3.3, .7, 2.6, .6, 2, PAL.zloto) b:m(0, -3.6, 1.1, 1.3, .3, 1.2, PAL.zlotoc) for i = 0, 2 do for q = -1, 1, 2 do b:m(q * (2 + i * .95), -3.4, 1.2, .55, .4, 1.4, PAL.stalj) end end
	b:m(4.4, -.2, -3.6, 1.6, 3, 5, PAL.pien) if not P.co and not bez then rewolwer(b:at(.46, -.02, .1, 0, 1, 74)) end
	local og = b:at(0, .3, .1, 0, 1, -38 + (f % 2) * 10) og:m(0, .4, 0, 2.6, 2.2, 3, F) og:m(0, .5, 2.4, 1.8, 1.6, 2, FC)
	-- tułów: jasny brzuch, czarna kamizelka z gwiazdą, czerwona chusta
	kr(b, 0, 0, 2, 7.6, 6, F, 6) b:m(0, 0, 3.4, 8.6, 6.4, 4.6, F) b:m(0, -3.1, 2.4, 4.4, .7, 5, F) for i = 0, 1 do b:m(-1 + i * 1.7, -3.6, 3 + i * 1.7, 1.2, .4, .9, FC) end
	for q = -1, 1, 2 do b:m(q * 3.3, -.1, 2.2, 2.8, 6.9, 6.3, CZ) b:m(q * 2, -3.5, 5.6, 1.1, .4, 2.6, PAL.mrokj) end b:m(0, 3, 2.2, 7, 1.2, 6.3, CZ) b:m(3.5, -3.7, 5, 1.8, .4, .7, PAL.zloto) b:m(3.5, -3.7, 4.5, .7, .4, 1.7, PAL.zloto)
	b:m(0, 0, 7.8, 6.8, 5.8, 1.4, F) kr(b, 0, -.2, 8.4, 6.4, 1.5, PAL.czer, 5.8) b:m(0, -3, 6.6, 3.4, .7, 2.2, PAL.czer) b:m(0, -3.2, 5.6, 1.6, .6, 1.2, PAL.czerc)
	-- głowa: długi pysk, broda, uszy na boki, kręcone rogi, żółte oczy z poziomą źrenicą
	local h = b:at(0, -.1, .94, P.gr, 1.2, P.gt, P.gb)
	h:m(0, .5, -.6, 4.6, 4.2, 1.6, F) h:m(0, .3, .4, 6.6, 6, 5.6, F) h:m(0, .3, 1.6, 7.1, 6.3, 3, F) h:m(0, 3.2, 1, 5, 1, 4.4, FC)
	local zu = P.ge > 0 and P.ge * 1.5 or 0
	h:m(0, -4, 1.7, 4, 3.6, 2.2, F) h:m(0, -5.6, 1.7, 3.4, 1, 2, PAL.popielb) h:m(0, -6.1, 2.6, 2.4, .5, 1.1, PAL.roz) for q = -1, 1, 2 do h:m(q * .7, -6.3, 2.8, .5, .4, .6, INK) end
	if zu > .2 then h:m(0, -3.6, 1.9 - zu, 3.4, 3.4, zu, PAL.czerc) if P.ge > 1 then h:m(0, -4.4, 1.6 - zu, 2, 2.6, .7, PAL.czerj) end end
	local ju = h:at(0, 0, -zu * .1) ju:m(0, -3.6, .7, 4, 3.6, 1.3, F) ju:m(0, -5.2, .4, 2.4, 1.2, 1.6, PAP) ju:m(0, -5, -1.6, 1.8, 1.4, 2.4, PAP) ju:m(0, -4.9, -3.1, 1, 1, 1.8, PAP)
	if P.pol > 0 then local w = 1.2 + P.pol * .5 for q = -1, 1, 2 do h:m(q * 2.6, -3.4, 1 + (P.pol % 2) * .3, w, 2.8, 2.2 + P.pol * .2, F) end if P.pol > 1 then h:m(2, -5.6, 1.3, 2.6, 1.2, .7, PAL.stalj) h:m(2.6, -5.8, 1.1, .8, .8, 1.1, PAL.czer) end end
	if P.klos then h:m(2.6, -6.6, 1.4, .4, 3.4, .4, PAL.l1zboze) h:m(2.6, -8.6, 1.2, .9, 1.8, .9, PAL.l1siano) end
	for q = -1, 1, 2 do
		local u = h:at(q * .34, .06, .34, 0, 1, 0, q * (an == "oglusz" and 122 or 100)) u:m(0, 0, 0, 1.4, 2.4, 3.8, F) u:m(0, -.9, .4, .5, 1.2, 2.8, PAL.roz)
		-- oczy: pół ronda na oczach robi z niego twardziela
		if P.ke < 3 then
			h:m(q * 2.2, -3, 3.3, 2.7, .6, 2.6, CZ)
			if an == "oglusz" then for e = -1, 1, 2 do h:at(q * .22, -.34, .46, 0, 1, 0, e * 45):m(0, 0, -1.2, .7, .3, 2.4, PAP) end
			else h:m(q * 2.2, -3.3, 3.6, 2, .4, P.ke == 2 and .7 or 1.9, PAL.blysk) h:m(q * 2, -3.6, 4.2 - (P.ke == 2 and .5 or 0), 1.5, .3, .6, INK) h:at(q * .22, -.35, .54, 0, 1, 0, q * (fa > 1 and 26 or 16)):m(0, 0, 0, 3, .8, .9, FC) end
		end
		local ro = h:at(q * .32, .14, .5, 0, 1, -26, q * 36)
		ro:m(0, 0, 0, 2.1, 2.3, 2.4, PAL.skoraj) ro:m(0, 0, 2.2, 1.9, 2, 2, PAL.sylw) local r2 = ro:at(0, 0, .4, 0, 1, -44, q * 14) r2:m(0, 0, -.2, 1.6, 1.7, 2.6, PAL.skoraj) local r3 = r2:at(0, 0, .23, 0, 1, -50, q * 10) r3:m(0, 0, -.2, 1.2, 1.3, 2.4, PAL.sylw) r3:m(0, 0, 2, .8, .9, 1, INK)
	end
	if not bez then kapelusz(h:at(0, P.ke > 1 and -.08 or P.ke > 0 and .08 or .14, P.ke > 2 and .42 or P.ke > 0 and .54 or .57, 0, 1, P.ke > 2 and 22 or P.ke > 0 and 4 or -12 - (zu > 1 and 8 or 0), P.gwi and (P.gwi == 1 and 10 or -8) or -4)) end
	if P.gwi then for i = 0, 3 do local a = i * pi / 2 + P.gwi * .6 h:m(cos(a) * 7, sin(a) * 6, 9 + i % 2, 1.5, 1.5, 1.5, i % 2 == 0 and PAL.zloto or PAL.blyskj) end end
	-- ręce: rękawy w czarne prążki, kopytka
	for q = -1, 1, 2 do
		local c = q > 0 and P.r or P.l
		local d, u = reka(b, q, .42, 0, .72, c[1], c[2], c[3], 4.2, 3.8, 2.8, PAL.czerc, F)
		u:m(0, 0, -4.4, 3.2, 3.2, 1.1, PAL.czer) d:m(0, 0, -.8, 2.7, 2.9, 2, INK) d:m(0, 0, 1, 2.8, 2.8, .8, SK)
		if q > 0 and P.co == "rew" then rewolwer(d:at(0, -.1, -.1), P.ogien) elseif q < 0 and P.co == "rew" and an == "wola" then rewolwer(d:at(0, -.1, -.1), not P.ogien)
		elseif q > 0 and P.co == "plot" then plot(d:at(-.1, 0, 0, 0, 1, ({ -40, 10, 10, 10, 50, 28 })[f + 1])) end
	end
	-- trzecia faza: podziurawiony, iskrzy z kabury
	if fa > 2 then b:m(-3.6, -3.7, 3.4, 1.8, .4, 1.8, PAP) b:m(-3.6, -3.9, 4, 1.8, .3, .5, PAL.czerj) h:m(-2.6, -3.1, 1.4, 1.8, .4, .8, PAP) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- pokonany jak w starym westernie: 0, 1 łapie się za serce, 2, 3 chwieje się i zakręca, 4, 5 pada na plecy, 6, 7 leży z kopytami w górze i drga, 8 w kopycie trzyma stokrotkę
function Bo.padl(rot, f)
	local o = R.model(rot, 2.35)
	local kat, zz = ({ 4, 12, -14, 20, -48, -80, -88, -88, -88 })[f + 1], ({ 0, 0, .6, 0, .5, .3, .2, .2, .2 })[f + 1]
	local lezy = f > 4
	local n = o:at(0, lezy and .8 or 0, zz + (lezy and .16 or 0), f == 2 and 40 or f == 3 and -30 or 0, 1, kat, ({ -5, 6, 14, -12, 0, 0, 0, 0, 0 })[f + 1])
	local dr = f == 7 and 14 or 0
	for q = -1, 1, 2 do
		local d, u = reka(n, q, .23, 0, .92, lezy and 84 + (q > 0 and dr or -dr) or f == 4 and 40 or q * 12, lezy and 14 or 4, lezy and -26 or -18, 4.6, 4.2, 3.2, SK, F)
		u:m(q * 1.6, 0, -4.8, .9, 3.8, 5, PAL.skoraj) d:m(0, -.3, -.4, 2.9, 3.4, 2, INK) d:m(0, -.3, 1.4, 2.7, 2.9, .9, FC)
	end
	local b = n:at(0, 0, .92, 0, 1, 0)
	b:m(0, 0, -.9, 7.4, 6, 2.6, SK) b:m(0, 0, .9, 8, 6.5, 1.5, PAL.pien) b:m(0, -3.3, .7, 2.6, .6, 2, PAL.zloto) b:m(4.4, -.2, -3.6, 1.6, 3, 5, PAL.pien)
	b:m(0, 0, 2.4, 8.6, 6.4, 5.6, F) b:m(0, -3.1, 2.4, 4.4, .7, 5, F) for q = -1, 1, 2 do b:m(q * 3.3, -.1, 2.2, 2.8, 6.9, 6.3, CZ) end b:m(0, 3, 2.2, 7, 1.2, 6.3, CZ) b:m(3.5, -3.7, 5, 1.8, .4, .7, PAL.zloto) b:m(3.5, -3.7, 4.5, .7, .4, 1.7, PAL.zloto)
	b:m(0, 0, 7.8, 6.8, 5.8, 1.4, F) kr(b, 0, -.2, 8.4, 6.4, 1.5, PAL.czer, 5.8) b:m(0, -3, 6.6, 3.4, .7, 2.2, PAL.czer)
	local h = b:at(0, -.1, .94, 0, 1.2, ({ -14, 10, -30, 8, -20, -4, 0, 0, 0 })[f + 1], ({ 8, -12, 18, -16, 6, 0, 10, 10, 10 })[f + 1])
	h:m(0, .3, .4, 6.6, 6, 5.6, F) h:m(0, .3, 1.6, 7.1, 6.3, 3, F) h:m(0, -4, 1.7, 4, 3.6, 2.2, F) h:m(0, -5.6, 1.7, 3.4, 1, 2, PAL.popielb) h:m(0, -6.1, 2.6, 2.4, .5, 1.1, PAL.roz)
	h:m(0, -3.6, .6, 3.4, 3.4, 1.4, PAL.czerc) h:m(1.4, -5.4, -.4, 1.4, 1, 2.2, PAL.czerj) h:m(0, -3.6, -.6, 4, 3.6, 1.3, F) h:m(0, -5, -2.8, 1.8, 1.4, 2.6, PAP)
	for q = -1, 1, 2 do
		local u = h:at(q * .34, .06, .34, 0, 1, 0, q * 110) u:m(0, 0, 0, 1.4, 2.4, 3.8, F)
		h:m(q * 2.2, -3, 3.3, 2.7, .6, 2.6, CZ) if f < 4 then h:m(q * 2.2, -3.3, 3.6, 2, .4, 1.9, PAL.blysk) h:m(q * 2, -3.6, 4.2, 1.5, .3, .6, INK) else for e = -1, 1, 2 do h:at(q * .22, -.34, .46, 0, 1, 0, e * 45):m(0, 0, -1.2, .7, .3, 2.4, PAP) end end
		local ro = h:at(q * .28, .1, .52, 0, 1, -22, q * 28) ro:m(0, 0, 0, 2.1, 2.3, 4.2, PAL.skoraj) local r2 = ro:at(0, 0, .4, 0, 1, -44, q * 14) r2:m(0, 0, -.2, 1.6, 1.7, 2.6, PAL.sylw) r2:at(0, 0, .23, 0, 1, -50, q * 10):m(0, 0, -.2, 1.2, 1.3, 2.4, PAL.skoraj)
	end
	for q = -1, 1, 2 do
		local c = lezy and (f == 8 and q > 0 and { 96, 10, 0 } or { q > 0 and 40 or 30, 70, 10 }) or f == 4 and { 120, 50, 0 } or q > 0 and { 70, -34, 60 } or f % 2 == 0 and { 40, 80, 20 } or { 80, 60, 10 }
		local d, u = reka(b, q, .42, 0, .72, c[1], c[2], c[3], 4.2, 3.8, 2.8, PAL.czerc, F) u:m(0, 0, -4.4, 3.2, 3.2, 1.1, PAL.czer) d:m(0, 0, -.8, 2.7, 2.9, 2, INK)
		if f == 8 and q > 0 then d:m(0, 0, -6, .7, .7, 5.4, PAL.zielj) for i = 0, 3 do d:at(0, 0, -.7, 0, 1, 0, i * 45):m(0, 0, -1.8, 1, 1, 3.6, PAP) end d:m(0, -.6, -7.7, 1.4, 1, 1.4, PAL.zloto) end
	end
	return R.duszek(o, { prog = .8, hatch = true })
end

-- ---------- obrazki tego, co lata ----------
-- puszka: 0-3 koziołkuje w locie, 4 leży i czeka, 5 i 6 syczy, zaraz pęknie
function Bo.POC.l1ppusz(f)
	local o = R.model(30, 2)
	if f < 4 then puszka(o:at(0, 0, .4, 0, 1, f * 45, 20):at(0, 0, -.4), 0, 0, 0, 6, f % 2 == 0 and PAL.czer or PAL.czerj)
	else local q = f == 5 and 6 or f == 6 and -6 or 0 local c = o:at(0, 0, 0, 0, f > 4 and 1.12 or 1, 0, q) puszka(c, 0, 0, 0, 6, f == 6 and PAL.blyskj or PAL.czer) c:m(1, -.6, 8.2, 3, 2.4, .6, PAL.stalj) if f > 4 then for i = 0, 2 do c:m(-2 + i * 2, 0, 9 + (i + f) % 2 * 1.2, 1.1, 1.1, 1.4, PAL.krem) end end end
	return R.duszek(o, { prog = .6 })
end
-- kula: korek z puszki z ogonem dymu; f = kierunek 0..15
function Bo.POC.l1pkula(f) local o = R.model(f * 22.5, 1.5) o:m(0, 0, 0, 2.6, 3.6, 2.6, PAL.kartonj) o:m(0, -2, .3, 2, .8, 2, PAL.karton) o:m(0, 3.2, .6, 1.4, 3, 1.4, PAP) o:m(0, 5.4, .9, .8, 2, .8, PAL.krem) return R.duszek(o, { prog = .5 }) end
-- deska z rozbitego płotu, wiruje
function Bo.POC.l1pdeska(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .3, 0, 1, 20) b:m(0, 0, 0, 1.4, 9, 1.8, PAL.wieko) b:m(0, -4.9, .2, 1.1, 1, 1.2, PAL.kartonj) b:m(0, 4.8, -.3, 1.9, .9, 2.4, PAL.pien) return R.duszek(o, { prog = .5 }) end
-- beczka bez jeźdźca: f = strona (0..3) * 4 + klatka obrotu
function Bo.POC.l1pbecz(f) local o = R.model(({ 90, 180, 270, 0 })[f // 4 % 4 + 1], 2.35) beczka(o, 6.6, f % 4) return R.duszek(o, { prog = .7, hatch = true }) end
-- kapelusz, który zleciał
function Bo.POC.l1pkap(f) local o = R.model(45, 2.35) kapelusz(o:at(0, 0, f == 9 and 0 or .3, f * 45, 1, f == 9 and 0 or 14 * (f % 3 - 1))) return R.duszek(o, { prog = .6 }) end

-- ---------- liczby ----------
Bo.T = {
	l1pbilly = { n = "BILLY THE KID", hp = 42000, bije = 1.6, exp = 110, zl = { 180, 240 }, r = 1.6, wys = 6, pas = 8, prog = 32, hoj = 5, od = 30, odr = .01, panc = 20, zyw = 10, boss = true, kol = { PAL.bialy, PAL.latarnia, PAL.czer, PAL.piasek } },
}
Bo.STANY = { "l1pkop", "l1pbeka", "l1pplot", "l1psze", "l1ppusty", "l1pbecz", "l1podskok", "l1ppoj", "l1pblef", "l1pdraw", "l1pstrz" }
local KOPT = { { .62 }, { .58, .5 }, { .52, .42, .62 } } -- ile trwa zamach każdego kopnięcia w kolejnych fazach
local OBR = .3 -- tyle zajmuje mu odwrócenie się zadem
local BLEF = { "DRAPES!", "DROOL!", "DRAGON!", "DRUMS!" } -- słowa, które tylko brzmią jak DRAW

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, sila, los, sypnij = N.obrot, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local PIACH, DREW = { PAL.piasek, PAL.pyl, PAL.l1laka }, { PAL.wieko, PAL.pien, PAL.kartonj }
	local A = {}
	-- strzela korkiem w stronę a; od = z jakiej odległości od niego
	local function strzal(w, a, v, dm, r)
		local x, y = w2(w.x, w.y, a, 1.8) local u, vv = G.kier(a)
		table.insert(poc, { typ = "l1pkula", x = x, y = y, z = w.z + 2.6, vx = u * v, vy = vv * v, t = 0, dl = 26 / v, r = r or .8, dmg = dm, kto = w }) G.dzwiek("strzal", .9, .7) G.dzwiek("puszka", .5, 1.3)
		sypnij(x, y, .3, 4, { PAL.blyskj, PAP, PAL.blysk }, 4)
	end
	-- zwykły atak: odwraca się zadem i wierzga jak muł, podskakując w stronę kotka; bezpiecznie jest przed jego nosem
	function A.l1pkop(w, dt, dx, dy, d, fa, p)
		local T = KOPT[fa][p.n or 1]
		if w.t < OBR then obrot(w, G.cel(w, dx, dy) + 180, 900 * dt) if not p.gl then p.gl = true G.dzwiek("g_owca", .7, .7) end
		elseif not w.bum then
			w.bum = true local a = G.cel(w, dx, dy) w.rot = a + 180
			Z.start(w, dojdzie(w.x, w.y, w2(w.x, w.y, a, min(3.4, max(0, d - 3.4)))))
			Be.stozek(p.cx, p.cy, a, 58, 6, T, sila(w, 24, 30), w, function(X, Y)
				G.dzwiek("wielkie", .8, 1.3) G.dzwiek("uderzenie", 1, .7) G.wstrzas(4)
				for i = -2, 2 do local x, y = w2(X, Y, a + i * 22, 4.4) sypnij(x, y, .8, 5, PIACH, 7) end
			end)
		else local e = min(1, (w.t - OBR) / (T * .75)) Z.lec(w, e, 1.1) if e >= 1 then w.z = 0 end end
		if w.t > OBR + T + .34 then
			p.n = (p.n or 1) + 1
			if KOPT[fa][p.n] then dalej(w, "l1pkop") else odpocznij(w, .25) end
		end
	end
	-- przeżute puszki lecą sznurem przez pole, leżą i pękają jedna po drugiej, w tej samej kolejności
	function A.l1pbeka(w, dt, dx, dy, d, fa, p)
		if w.t < .8 then obrot(w, G.cel(w, dx, dy), 260 * dt) if not p.gl then p.gl = true G.dzwiek("puszka", 1, .7) G.dzwiek("g_trzask", .7, 1.4) end
		elseif not w.bum then
			w.bum = true local a = G.cel(w, dx, dy) w.rot = a
			G.dzwiek("g_brzuch", 1.3, .7) G.wstrzas(3) local bx, by = w2(w.x, w.y, a, 2) sypnij(bx, by, 1, 12, { PAL.zielj, PAL.krem, PAL.stalj }, 5)
			local n, q0 = 5 + fa * 2, los(0, 1) < .5 and -1 or 1
			for i = 1, n do
				-- sznur faluje raz w lewo, raz w prawo i kończy się za kotkiem
				local x, y = w2(w.x, w.y, a, 1.6 + i * 2) x, y = w2(x, y, a + 90, sin(i * 1.15) * 2.6 * q0)
				x, y = dojdzie(w.x, w.y, x, y)
				local lot, za = .34 + i * .05, 1.15 + i * ({ .24, .2, .17 })[fa]
				table.insert(poc, { typ = "l1ppusz", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = x, Y = y, t = 0, dl = lot, po = function(X, Y) Z.poc({ typ = "l1ppusz", x = X, y = Y, dl = za - lot, stoi = true, kto = w }) G.dzwiek("puszka", .5, 1.1) end })
				Be.strefa(x, y, 2.1, za, sila(w, 20, 26), w, function(X, Y) sypnij(X, Y, 1.4, 11, { PAL.czer, PAL.stalj, PAL.krem }, 7) G.dzwiek("karton", .7, 1.3) G.dzwiek("puszka", .8, 1.2) G.wstrzas(2) end)
			end
		end
		if w.t > 1.5 then odpocznij(w, .2) end
	end
	-- wyrywa płot z ziemi: najpierw młynek z daleka (przy nim jest cicho), potem z powrotem tuż przy nogach, na koniec z góry
	function A.l1pplot(w, dt, dx, dy, d, fa, p)
		p.k = p.k or 0
		if p.k == 0 then
			obrot(w, G.cel(w, dx, dy), 300 * dt)
			if not p.gl then p.gl = true G.dzwiek("drewno", 1, .5) G.dzwiek("g_drzewo", .8, 1.2) sypnij(w.x, w.y, 1.6, 16, DREW, 6) G.wstrzas(3) end
			if w.t > .55 then p.k = 1 dalej(w, "l1pplot") end
		elseif p.k < 3 then
			local T = p.k == 1 and .78 or .56
			if not w.bum then
				w.bum = true w.rot = G.cel(w, dx, dy) local a, k = w.rot, p.k G.dzwiek("szmata", .7, .6)
				Be.stozek(w.x, w.y, a, 100, k == 1 and 9.4 or 4.8, T, sila(w, 26, 32), w, function(X, Y) G.dzwiek("rzut", 1, .5) G.dzwiek("zryw", .9, .6) G.wstrzas(3) for i = -3, 3 do local x, y = w2(X, Y, a + i * 28, k == 1 and 7 or 3.4) sypnij(x, y, .6, 3, PIACH, 6) end end, { od = k == 1 and 4 or 0 })
			end
			if w.t > T + .26 then p.k = p.k == 1 and fa > 1 and 2 or 3 dalej(w, "l1pplot") end
		elseif p.k == 3 then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 320 * dt)
			elseif not w.bum then
				w.bum = true w.rot = G.cel(w, dx, dy) local a = w.rot
				Be.pas(w.x, w.y, a, 10, 1.5, .62, sila(w, 32, 38), w, function(X, Y)
					G.dzwiek("wielkie", 1, .9) G.dzwiek("rozpad", 1, .8) G.wstrzas(7)
					local n = 2 + fa * 2
					for r = 3, 9, 2 do local x, y = w2(X, Y, a, r) sypnij(x, y, .8, 6, DREW, 8) end
					local x, y = w2(X, Y, a, 6)
					for i = 1, n do local b = a + (i - (n + 1) / 2) * (300 / n) local u, v = G.kier(b) table.insert(poc, { typ = "l1pdeska", x = x + u, y = y + v, z = 1, vx = u * 10, vy = v * 10, t = 0, dl = .9, r = .9, dmg = sila(w, 16, 20), kto = w }) end
				end)
			end
			if w.t > 1.06 then p.k = 4 dalej(w, "l1pplot") end
		elseif w.t > 1.15 then odpocznij(w) end -- drzazgi w kopytach: chwila na bicie
	end
	-- sześciostrzałowiec: po sześciu strzałach magazynek jest pusty
	function A.l1psze(w, dt, dx, dy, d, fa, p)
		local co = ({ .4, .34, .28 })[fa]
		p.i = p.i or 0 p.kol = p.kol or {}
		if w.t < .35 then obrot(w, G.cel(w, dx, dy), 700 * dt) if not p.gl then p.gl = true G.dzwiek("bron", 1, 1.2) end end
		if p.i < 6 and w.t > .35 + p.i * co then
			p.i += 1 local a = G.kat(dx + G.zx(w, .5), dy + G.zy(w, .5)) if p.i % 3 == 0 then a += los(-16, 16) end
			w.rot = a table.insert(p.kol, { w.t + .42, a }) Be.pas(w.x, w.y, a, Z.brzeg(w.x, w.y, a, 22), .5, .42, 0, w, nil, { od = 1.6 })
		end
		for i = #p.kol, 1, -1 do local q = p.kol[i] if w.t >= q[1] then table.remove(p.kol, i) w.faza += 1 strzal(w, q[2], 27, sila(w, 18, 23)) end end
		if p.i >= 6 and #p.kol == 0 then dalej(w, "l1ppusty") end
	end
	function A.l1ppusty(w, dt, dx, dy, d, fa, p)
		if w.t > .25 and not p.klik then p.klik = true G.dzwiek("nie", .8, 1.6) G.dzwiek("bron", .8, 1.4) for _ = 1, 6 do G.kostka(w.x, w.y, 2.6, PAL.stalj, 4) end end
		if w.t > 1.5 then odpocznij(w) end
	end
	-- przejażdżka na beczce: krąży dookoła kotka i strzela do środka, potem zeskakuje, a beczka toczy się sama
	function A.l1pbecz(w, dt, dx, dy, d, fa, p)
		if w.t < .55 then
			if not p.gl then p.gl = true G.dzwiek("drewno", 1, .6) G.dzwiek("zryw", .8, .8) p.kx, p.ky, p.kr, p.q = kot.x, kot.y, max(6.6, min(9, d)), los(0, 1) < .5 and -1 or 1 end
			w.rot = G.cel(w, dx, dy) w.z = sin(min(1, w.t / .5) * pi) * 1.4 return
		end
		w.z = 0
		-- środek koła powoli idzie za kotkiem
		p.kx += (kot.x - p.kx) * min(1, dt * .7) p.ky += (kot.y - p.ky) * min(1, dt * .7)
		local a = G.kat(w.x - p.kx, w.y - p.ky) + p.q * 42
		local X, Y = w2(p.kx, p.ky, a, p.kr) local ex, ey = X - w.x, Y - w.y local e = math.sqrt(ex * ex + ey * ey)
		local x0, y0 = w.x, w.y
		if e > .1 then G.rusz(w, ex / e * 12 * dt, ey / e * 12 * dt) w.faza += dt * 9 end
		if abs(w.x - x0) + abs(w.y - y0) < 4 * dt then p.q = -p.q end -- mur: zawraca
		w.rot = G.cel(w, dx, dy) p.str = (p.str or .3) - dt
		if g:NextNumber() < dt * 18 then G.kostka(w.x, w.y, .1, PIACH[g:NextInteger(1, 3)], 3) end
		if d < 2.2 and (p.boli or 0) < w.t then p.boli = w.t + .8 G.boli(sila(w, 18, 23), dx / max(.1, d), dy / max(.1, d), 10, w) end
		if p.str <= 0 and w.t < 3.7 then p.str = ({ .8, .72, .55 })[fa] p.cel = G.kat(dx + G.zx(w, .55), dy + G.zy(w, .55)) p.kiedy = w.t + .36 Be.pas(w.x, w.y, p.cel, 13, .5, .36, 0, w, nil, { od = 1.6 }) end
		if p.kiedy and w.t > p.kiedy then p.kiedy = nil w.bum = true p.oh = .16 strzal(w, G.cel(w, dx, dy), 24, sila(w, 17, 22)) end
		p.oh = (p.oh or 0) - dt if p.oh <= 0 then w.bum = nil end
		if w.t > 4.1 then
			-- zeskok do tyłu, beczka zostaje i rusza prosto na kotka
			local b = G.kat(dx + G.zx(w, .9), dy + G.zy(w, .9)) local n = Z.brzeg(w.x, w.y, b, 22)
			local s = floor((b % 360 + 45) / 90) % 4 local bx, by = w.x, w.y
			Z.poc({ typ = "l1pbecz", x = bx, y = by, dl = .6, stoi = true, kto = w, st = s })
			Be.pas(bx, by, b, n, 1.5, .6, 0, w, function()
				local u, v = G.kier(b)
				table.insert(poc, { typ = "l1pbecz", x = bx, y = by, z = 0, vx = u * 16, vy = v * 16, t = 0, dl = n / 16, r = 1.6, dmg = sila(w, 28, 34), kto = w, st = s, po = function(x, y)
					sypnij(x, y, 1.4, 22, DREW, 9) G.dzwiek("rozpad", 1, .8) G.dzwiek("drewno", 1, .7) G.wstrzas(5)
					if fa > 2 then for i = 0, 5 do local c, e_ = G.kier(b + 30 + i * 60) table.insert(poc, { typ = "l1pdeska", x = x - u, y = y - v, z = 1, vx = c * 10, vy = e_ * 10, t = 0, dl = .8, r = .9, dmg = sila(w, 15, 19), kto = w }) end end
				end }) G.dzwiek("g_turla", 1, 1)
			end)
			w.p = {} p = w.p Z.start(w, dojdzie(w.x, w.y, w2(w.x, w.y, b + 180, 3.6))) dalej(w, "l1podskok")
		end
	end
	function A.l1podskok(w, dt, dx, dy, d, fa, p)
		Z.lec(w, w.t / .5, 2.6) w.rot = G.cel(w, dx, dy)
		if w.t >= .5 then
			w.z = 0 sypnij(w.x, w.y, 1.2, 10, PIACH, 5) G.dzwiek("drewno", .8, .8)
			if p.poj then p.poj = nil dalej(w, "l1ppoj") else odpocznij(w, .8) end
		end
	end
	-- POJEDYNEK W SAMO POŁUDNIE: 3, 2, 1… kto machnie zaraz po DRAW!, ogłusza go; za wcześnie albo za późno sam obrywa
	local function macha() return kot.anim == "tnie" or kot.anim == "skill" end
	function A.l1ppoj(w, dt, dx, dy, d, fa, p)
		if not p.od then
			-- najpierw odskakuje na odległość pojedynku
			if not p.byl and (d < 6.4 or d > 11) then
				p.byl, p.poj = true, true local a = d < .3 and 0 or G.kat(-dx, -dy)
				Z.start(w, dojdzie(kot.x, kot.y, w2(kot.x, kot.y, a, 8))) G.dzwiek("zryw", .8, .8) dalej(w, "l1podskok") return
			end
			p.od = 2.15 + los(.5, 1.5) p.blef = fa > 1 and (fa > 2 or los(0, 1) < .5) and 2.1 + los(.35, .7) or nil w.t = 0 w.bez = nil
			if p.blef then p.od = p.blef + los(1, 1.7) end
		end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		local t = (p.blefT or 0) + w.t
		if macha() and t > .7 then dalej(w, "l1pstrz") return end
		if w.stan == "l1ppoj" and p.blef and t > p.blef then p.blefT = t dalej(w, "l1pblef") p.blef = nil return end
		if t > p.od then dalej(w, "l1pdraw") end
	end
	A.l1pblef = A.l1ppoj -- udaje, że to już: krzyczy coś podobnego
	function A.l1pdraw(w, dt, dx, dy, d, fa, p)
		if macha() then
			G.dzwiek("wielkie", .9, 1.2) G.dzwiek("rzmetal", 1, 1.3) G.wstrzas(8) sypnij(w.x, w.y, 1.4, 24, { PAL.zloto, PAL.blyskj, PAL.latarnia }, 9)
			w.bez = true Z.poc({ typ = "l1pkap", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = w.x + los(-3, 3), Y = w.y + los(-3, 3), dl = .9 })
			Z.ogl(w, 3.6) return
		end
		if w.t > .95 then dalej(w, "l1pstrz") end
	end
	-- kto przegrał pojedynek, ten dostaje korkiem: szybkim, ale zwinny kotek jeszcze się przeturla
	function A.l1pstrz(w, dt, dx, dy, d, fa, p)
		if not w.bum then w.bum = true w.rot = G.cel(w, dx, dy) Be.pas(w.x, w.y, w.rot, Z.brzeg(w.x, w.y, w.rot, 22), .7, .3, 0, w, nil, { od = 1.6 }) end
		if w.t > .3 and (p.ile or 0) < fa and w.t > .3 + (p.ile or 0) * .16 then p.ile = (p.ile or 0) + 1 strzal(w, w.rot + (p.ile == 1 and 0 or p.ile == 2 and 7 or -7), 32, sila(w, 30, 36), 1) G.wstrzas(4) end
		if w.t > 1.5 then odpocznij(w) end
	end
	A.oglusz = function(w) if w.t > (w.odd or 2) then w.bez = nil G.dzwiek("szmata", .7, 1.2) odpocznij(w, .2) end end

	Bo.RU.l1pbilly = Z.boss({
		A = A, v = 5, stop = 4.4, krok = function(w) G.dzwiek("krok", .5, .6) sypnij(w.x, w.y, .5, 1, PIACH, 2) end, nie = { oglusz = true, l1pdraw = true, l1podskok = true },
		sprz = function(w) w.bez = nil end,
		po = { [2] = "l1pbecz", [3] = "l1ppoj" }, ryk = function(w) G.dzwiek("g_owca", 1.4, .5) end,
		L = { { "l1pkop", 0, 7, 6 }, { "l1pplot", 0, 10, 4 }, { "l1pbeka", 3, 40, 4 }, { "l1psze", 6, 40, 4 }, { "l1psze", 3, 6, 1 }, { "l1pbecz", 4, 40, 4, 2, 15 }, { "l1ppoj", 0, 40, 9, 1, 24, 9 } },
	})
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	local an, f = "stoi", floor(czas * 4) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "pada" then return duszek(`l1pbillypada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l1pkop" then
		an = "kop" if t < OBR then f = floor(t / .15) % 2 else local T = KOPT[fa][1] local e = t - OBR f = not w.bum and 1 or e < T - .02 and floor(t * 10) % 2 or e < T + .2 and 2 or 3 end
	elseif st == "l1pbeka" then an, f = "bek", t < .6 and floor(t * 8) % 2 or t < .8 and 2 or t < 1.25 and 3 or 0 if t >= 1.25 then an = "stoi" end
	elseif st == "l1pplot" then
		an = "plot" local k = w.p and w.p.k or (t < .55 and 0 or 1) local T = k == 1 and .78 or .56
		if k == 0 then f = 0 elseif k == 1 then f = t < T - .04 and 1 or t < T + .06 and 2 or 3 elseif k == 2 then f = t < T - .04 and 3 or t < T + .06 and 2 or 1 elseif k == 3 then f = t < .98 and 4 or 5 else f = 5 end
	elseif st == "l1psze" then an, f = "strzela", floor(w.faza + (t % .1 < .05 and 0 or 0)) % 2
	elseif st == "l1ppusty" then an, f = "pusty", floor(t * 7) % 2
	elseif st == "l1pbecz" then an, f = w.bum and "beczkas" or "beczka", floor(w.faza) % 4 if w.bum then f = 1 + floor(w.faza) % 2 * 2 end if t < .3 then an, f = "wola", 0 end
	elseif st == "l1podskok" then an, f = "wola", 0
	elseif st == "l1ppoj" or st == "l1pblef" then an, f = "duel", floor(t * 6) % 2
	elseif st == "l1pdraw" then an, f = "duel", floor(t * 14) % 2
	elseif st == "l1pstrz" then an, f = "duel", t < .3 and 2 or t < .3 + fa * .16 and 3 or t < .9 and 2 or 4
	elseif st == "ryczy" then an, f = "wola", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l1pbilly{an}{r}{f}{fa}{w.bez and 1 or 0}`, Bo.billy, r * 22.5, an, f, fa, w.bez)
end
-- odliczanie widzi u siebie każdy gracz
local pat, licz = W.patrz("l1pbilly"), 0
function Bo.krok(wrogowie, G)
	local s = pat(wrogowie) local w = s.w
	Bo.w = w
	if not w then return end
	if s.st == "l1ppoj" then
		if s.nowy then licz = 0 end
		local n = s.t < .1 and 0 or s.t < .75 and 1 or s.t < 1.4 and 2 or s.t < 2.05 and 3 or 4
		if n > licz then
			licz = n
			if n == 1 then W.baner("HIGH NOON", "swing right after DRAW!", PAL.zloto) G.dzwiek("g_dzwon", .9, 1.2) elseif n < 5 then W.baner(tostring(5 - n), "wait for it...", PAL.krem) G.dzwiek("wezel", 1, .5 + n * .1) end
		end
	elseif s.nowy then
		if s.st == "l1pblef" then W.baner(BLEF[floor(w.faza) % 4 + 1], "...just kidding", PAL.niebj) G.dzwiek("g_owca", .8, 1.4)
		elseif s.st == "l1pdraw" then W.baner("DRAW!", nil, PAL.czerj) G.dzwiek("g_owca", 1.2, .9) G.dzwiek("wezel", 1, 1.6)
		elseif s.st == "l1pstrz" then W.baner(s.byl == "l1pdraw" and "TOO SLOW!" or "TOO EARLY!", nil, PAL.czerj)
		elseif s.st == "oglusz" and s.byl == "l1pdraw" then W.baner("QUICKEST PAW IN THE WEST!", "hit him while he is dizzy", PAL.zloto) end
	end
end
-- tor pojedynku: przerywana kreska między kopytami a łapami i dwa kółka, na których stoją
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 or w.stan ~= "l1ppoj" and w.stan ~= "l1pblef" and w.stan ~= "l1pdraw" then return end
	local X, Y = ekran(w.x, w.y) local k = O.c(w.stan == "l1pdraw" and PAL.czerj or PAL.zloto)
	O.pierscien(X, Y, 2.4, 0, k)
	for i = 0, 4 do O.tor(X, Y, w.rot, 2.9 + i * 1.5, 3.7 + i * 1.5, .22, 1, k) end
end
-- klatki pocisków zależą od lotu, więc każdy gracz liczy je u siebie
function Bo.pocisk(p)
	if p.typ == "l1ppusz" then p.fr = function(q) if not q.stoi then return floor(q.t * 14) % 4 end local z = q.dl - q.t return z < .5 and 5 + floor(q.t * 14) % 2 or 4 end
	elseif p.typ == "l1pkula" then p.fr = function(q) return floor((math.deg(math.atan2(q.vy or 0, q.vx or 0)) + 90) % 360 / 22.5 + .5) % 16 end
	elseif p.typ == "l1pdeska" then p.fr = function(q) return floor(q.t * 18) % 8 end
	elseif p.typ == "l1pbecz" then p.fr = function(q) local vx, vy = q.vx or 0, q.vy or 0 local s = q.stoi and (q.st or 0) or abs(vx) > abs(vy) and (vx > 0 and 1 or 3) or vy > 0 and 2 or 0 return s * 4 + (q.stoi and 0 or floor(q.t * 20) % 4) end
	elseif p.typ == "l1pkap" then p.fr = function(q) return q.X and floor(q.t * 12) % 8 or 9 end end
end
Bo.POCISKI = { "l1ppusz", "l1pkula", "l1pdeska", "l1pbecz", "l1pkap" }

-- ---------- wejście na arenę ----------
-- opiera się z rondem na oczach i żuje; podnosi kapelusz jednym kopytem, spluwa puszką, strzela w niebo
Bo.SCENKA = { dl = 4.2, im = 2.6, f = function(w, t, N)
	local G = N.G
	w.rot, w.stan, w.x, w.y = 45, "scena", w.dx, w.dy
	if t < 1.2 then w.an, w.fr = "spi", floor(t * 4) % 2 if N.raz("zuje") then G.dzwiek("g_wiatr", .8, 1.2) G.dzwiek("puszka", .7, .7) end if t > .7 and N.raz("zuje2") then G.dzwiek("puszka", .7, .8) end
	elseif t < 1.6 then w.an, w.fr = "lypie", 0 if N.raz("rondo") then G.dzwiek("szmata", .8, .8) end
	elseif t < 1.95 then w.an, w.fr = "lypie", 1 if N.raz("oko") then G.dzwiek("wezel", 1, .6) end
	elseif t < 2.15 then w.an, w.fr = "bek", 2
	elseif t < 2.6 then w.an, w.fr = "bek", 3
		if N.raz("ble") then
			G.dzwiek("g_brzuch", 1.3, .7) N.pyl(w.x + 1.4, w.y - 1.4, .8, 14, { PAL.zielj, PAL.krem, PAL.stalj }, 5, 2.4)
			table.insert(G.poc(), { wy = true, typ = "l1ppusz", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = w.x + 3.4, Y = w.y - 3.4, t = 0, dl = .55, fr = function(q) return floor(q.t * 14) % 4 end })
		end
	else w.an, w.fr = "wola", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_owca", 1.5, .55) G.dzwiek("wielkie", .9, .8) G.wstrzas(8) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2, 24, { PAL.piasek, PAL.pyl, PAL.blyskj }, 9) end if N.raz("s" .. floor(t * 5)) then G.dzwiek("strzal", .8, .7) N.pyl(w.x, w.y, .6, 4, { PAL.blyskj, PAP }, 5, 6.4) end end
end }
-- ---------- pokonany ----------
-- ostatni western: łapie się za serce, chwieje się, okręca, pada na plecy, kopyto drga i wyciąga stokrotkę; kapelusz ląduje obok
Bo.PADA = { dl = 4.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.rot, w.z, w.x, w.y, w.an = "scena", 45, 0, w.sx, w.sy, "pada"
	if N.raz("au") then G.dzwiek("g_owca", 1.2, .6) w.kap_ = { wy = true, typ = "l1pkap", x = w.x, y = w.y, z = 5, t = 0, dl = 9, stoi = true, fr = function() return w.kf or 0 end } table.insert(G.poc(), w.kap_) end
	w.fr = t < .9 and floor(t / .3) % 2 or t < 1.15 and 2 or t < 1.4 and 3 or t < 1.62 and 4 or t < 1.8 and 5 or t < 3 and 6 + floor(t * 6) % 2 or 8
	if t > .9 and N.raz("obrot") then G.dzwiek("g_owca", 1, .8) end
	if t > 1.7 and N.raz("bach") then G.dzwiek("wielkie", 1, .8) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 30, { PAL.piasek, PAL.pyl, PAL.krem }, 8) end
	if t > 3 and N.raz("kwiat") then G.dzwiek("wezel", .8, 1.6) end
	-- kapelusz kołysze się w powietrzu jak piórko
	local k = w.kap_
	if k then
		local e = min(1, t / 2.7) k.x, k.y = w.x + sin(t * 3.4) * 1.6 * (1 - e) + e * 2.6, w.y - sin(t * 3.4) * 1.6 * (1 - e) + e * 1.4 k.z = 6.6 * (1 - e) + abs(sin(t * 3.4)) * .4 * (1 - e) w.kf = e < 1 and (floor(t * 5) % 3 + 7) % 8 or 9
		if e >= 1 and N.raz("kap") then G.dzwiek("szmata", .8, .9) end
	end
end }
return Bo
