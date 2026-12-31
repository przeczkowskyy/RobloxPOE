--!native
--!optimize 2
-- Kraina pustyni 4: miasto ze szkła (CITY OF GLASS). Noc, zasypane miasto, w którym słońce stopiło piasek, i sułtan, który sam jest zegarem.
-- Tu są: wygląd i zachowanie potworów oraz promienie księżyca odbijane lustrami. Sułtan mieszka w Pus4b.luau, rzeczy krainy i kot z zadaniem w Pus4c.luau, głosy w Pus4g.luau, okolica w Pus4o.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Su = require(script.Parent.Pus4b)
local Rz = require(script.Parent.Pus4c)
local L = { UKLAD = require(script.Parent.UkladPus4), RU = {}, T = {}, POC = {}, SCENKI = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local MO, MOC, MOJ = PAL.p4mos, PAL.p4mosc, PAL.p4mosj -- mosiądz
local SZ, SZJ, SZC, BL, ZB = PAL.p4szk, PAL.p4szkj, PAL.p4szkc, PAL.p4blask, PAL.p4zlb -- szkło i blask
L.N, L.MO, L.MAPA, L.WAGA = "CITY OF GLASS", 4.6, "p4noc", { 3.3, 2.3 }

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- okrągły krążek z trzech klocków, r = średnica
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- walec leżący w poprzek (oś x), środek na wysokości z
local function walec(o, x, y, z, r, dl, k) o:m(x, y, z - r, dl, r, 2 * r, k) o:m(x, y, z - r * .5, dl, 2 * r, r, k) o:m(x, y, z - r * .8, dl, r * 1.6, r * 1.6, k) end
local function oko(h, x, y, z, w, wys, k) h:m(x, y, z, w, .5, wys, k or PAP) h:m(x, y - .3, z + wys * .15, w * .5, .4, wys * .6, INK) end

-- latający dywan. an: leci 8, zwija 4, rulon 8, sunie 4 (przy samej ziemi), plasko 2 (kręci mu się w frędzlach)
function L.dywan(rot, an, f)
	local o = R.model(rot, 1.5)
	local A, B, C = PAL.czerc, ZLO, PAL.p4gra
	if an == "rulon" then
		local b = o:at(0, 0, .56, 0, 1, f * 45)
		walec(b, 0, 0, 0, 5, 15, A) for q = -1, 1, 2 do walec(b, q * 5.6, 0, 0, 5.2, 1.4, B) walec(b, q * 7.6, 0, 0, 3.4, .5, C) walec(b, q * 7.8, 0, 0, 1.9, .5, B) walec(b, q * 8, 0, 0, .9, .4, A) end
		for q = -1, 1, 2 do oko(b, q * 2.2, -5, -1.2, 2.6, 2.8) end b:m(0, 5.1, -2.4, 13.6, .8, 3.4, B) for t = -3, 3 do b:m(t * 2, 5.3, -4, .8, .7, 2, B) end
		return R.duszek(o, { prog = .55, hatch = true })
	end
	local z0, amp, fa, kl = 7, 1.5, f / 8 * 2 * pi, 0
	if an == "zwija" then kl, amp, fa, z0 = (f + 1) * 2, .5, 0, 5 elseif an == "sunie" then z0, amp, fa = 1.6, .8, f / 4 * 2 * pi elseif an == "plasko" then z0, amp, fa = .2, .15, 0 end
	local function wys(i) return z0 + sin(i * .75 - fa) * amp * (.4 + i * .08) end
	for i = kl, 9 do
		local y, z = -9 + i * 2, wys(i)
		o:m(0, y, z, 14, 2.2, 1, A) for q = -1, 1, 2 do o:m(q * 6.5, y, z + .1, 1.3, 2.2, 1.2, B) end
		if i > 1 and i < 9 then o:m(0, y, z + .5, 9.4, 2.2, .7, C) end
		if i > 2 and i < 8 then o:m(0, y, z + .8, ({ 2.4, 5, 7, 5, 2.4 })[i - 2], 2.2, .6, B) end
		if i > 3 and i < 7 then o:m(0, y, z + 1, i == 5 and 3.4 or 1.8, 2.2, .6, PAL.p4kopj) end
	end
	for t = -3, 3 do o:m(t * 2, 10.6, wys(9) - .2 + abs(t) % 2 * .3, .9, 2, .8, B) end
	if kl > 0 then
		local r = 1.8 + f * .7 local b = o:at(0, (-9 + kl * 2 - 1) * .1, (z0 + r) * .1) walec(b, 0, 0, 0, r, 14.6, A) for q = -1, 1, 2 do walec(b, q * 6.4, 0, 0, r + .2, 1.4, B) walec(b, q * 7.5, 0, 0, r * .6, .4, C) end
		for q = -1, 1, 2 do oko(b, q * 2.2, -r - .1, -.6, 2.2, 1.6) b:m(q * 2.2, -r - .3, 1, 2.8, .6, .8, B) end
	else
		-- twarz na zadartym przednim brzegu, wąsy z frędzli
		local h = o:at(0, -.94, (wys(0) + .3) * .1, 0, 1, an == "plasko" and -64 or -14)
		h:m(0, 0, 0, 14.4, 1.2, 5.6, A) h:m(0, 0, 5.2, 14.8, 1.4, 1.2, B) for q = -1, 1, 2 do h:m(q * 6.6, -.1, 0, 1.4, 1.4, 5.8, B) end
		for q = -1, 1, 2 do
			if an == "plasko" then h:m(q * 2.6, -.9, 2.4, 2.4, .5, .7, INK) h:m(q * 2.6, -.9, 1.6, .7, .5, 2.4, INK) else oko(h, q * 2.6, -.8, 1.8, 2.8, 2.6) h:at(q * .26, -.1, .45, 0, 1, 0, q * 16):m(0, 0, 0, 3.4, .6, .9, INK) end
			for i = 0, 2 do h:m(q * (.9 + i * 1.2), -1.2, .9 - i * .35, 1, 1, 1.1, B) end
		end
	end
	return R.duszek(o, { prog = .45, hatch = true })
end
-- szklany skarabeusz z soczewką na grzbiecie. an: stoi 4, idzie 8, zbiera 4 (soczewka wstaje), pali 2
function L.skarab(rot, an, f)
	local o = R.model(rot, 1.6)
	local s, bob, wst = 0, 0, 12
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(s) * .5 elseif an == "zbiera" then wst = 12 + (f + 1) * 14 else wst = 74 + f * 4 bob = f * .3 end
	for q = -1, 1, 2 do for i = -1, 1 do local k = s * (i == 0 and -1 or 1) * q o:m(q * 4.6, i * 3 + k * 1.2, max(0, k) * .8 + .2, 1, 1, 2, MOC) o:m(q * 3.8, i * 2.8 + k * .7, 1.6, 2.4, 1, .9, MO) end end
	local b = o:at(0, 0, (1.4 + bob) * .1)
	b:m(0, .4, 0, 7, 9, 1.4, MOC) b:m(0, 1, 1.2, 8, 8, 2, SZC) b:m(0, 1, 2.8, 7.4, 7.6, 1.4, SZ) b:m(0, 1, 4, 5.4, 5.8, 1, SZJ) b:m(0, 1.2, 1.2, .8, 8.6, 4, MOJ) for q = -1, 1, 2 do b:m(q * 2.2, 2.4, 4.2, 1, 2, 1, PAP) b:m(q * 4.1, .8, 1.4, .6, 6, 1, MOJ) end
	-- głowa z rogiem i wielkimi oczami
	local h = b:at(0, -.42, .06, 0, 1, an == "zbiera" and 10 or 0)
	h:m(0, 0, 0, 5.6, 3, 3, MO) h:m(0, -1.2, .3, 3.8, 1.6, 1.6, MOJ) h:m(0, -2.2, .2, 1.4, 1.4, 2.6, ZLO) for q = -1, 1, 2 do oko(h, q * 1.7, -1.5, 1.4, 1.8, 2) h:at(q * .2, -.16, .28, 0, 1, 24, q * 30):m(0, 0, 0, .6, .6, 2.2, MOC) h:m(q * 1.4, -2.2, 0, .7, 1.6, .7, MOC) end
	-- soczewka: mosiężna obręcz i szkło, w którym widać księżyc
	local s_ = b:at(0, .1, .5, 0, 1, wst - 90)
	s_:m(0, 0, -.6, 2, 1.4, 2, MO)
	local p = an == "pali" or an == "zbiera" and f > 1
	for _, q in { { 5, 11 }, { 11, 5 }, { 8.6, 8.6 } } do s_:m(0, 0, 6.6 - q[2] / 2, q[1], 1.3, q[2], MOJ) end
	for _, q in { { 4, 9 }, { 9, 4 }, { 7, 7 } } do s_:m(0, 0, 6.6 - q[2] / 2, q[1], 1.7, q[2], p and BL or SZ) end
	s_:m(-1.2, 0, 7.4, 2.4, 2, 2, PAP) if p then s_:m(0, 0, 4.8, 3.8, 2.1, 3.8, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- żołnierz z piasku. an: stoi 4, idzie 8, kluje 5 (0-2 zamach, 3-4 pchnięcie), kupka 4 (mruga spod hełmu), wstaje 4
function L.piach(rot, an, f)
	local o = R.model(rot, 1.5)
	local A, J, C, BR = PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc, PAL.p4mosc
	local function helm(h, z) h:m(0, 0, z, 5.8, 5.4, 2, MO) h:m(0, 0, z - .3, 6.6, 6.2, .8, MOJ) h:m(0, 0, z + 1.8, 4, 3.8, 1.2, MO) h:m(0, 0, z + 2.8, 1.6, 1.6, 1.4, MOJ) h:m(0, 0, z + 4, .7, .7, 1.2, ZLO) end
	if an == "kupka" or an == "wstaje" then
		local e = an == "wstaje" and (f + 1) * .25 or 0
		kr(o, 0, 0, 0, 13 - e * 5, 2 + e * 2, C) kr(o, .3, .2, 1.8 + e * 2, 9.4 - e * 2, 2 + e * 3, A) kr(o, 0, 0, 3.6 + e * 5, 6 - e, 1.6 + e, J)
		for i = 0, 4 do local a = i * 1.26 + f o:m(cos(a) * (6.6 - e * 2), sin(a) * (6.6 - e * 2), 0, 1.6, 1.6, 1, i % 2 == 0 and A or J) end
		local h = o:at(0, 0, (4.4 + e * 9 + f % 2 * .3) * .1, 0, 1, 0, an == "kupka" and 14 or 4) h:m(0, 0, 0, 4.8, 4.4, 1.8 + e, A) helm(h, 1.6 + e) for q = -1, 1, 2 do h:m(q * 1.2, -2.3, .4, 1.2, .4, f % 4 == 3 and .4 or 1.1, BL) end
		o:at(.5, .3, .2, 30, 1, -20, 24):m(0, 0, 0, .8, .8, 12, BR) o:m(-4.8, -3, .6, 4.4, 1.2, 4, MO)
		return R.duszek(o, { prog = .5 })
	end
	local s, bob, pch, prze = 0, 0, 0, 2
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .9 prze = 8 else pch = ({ 2.4, 4, 4.6, -6, -3 })[f + 1] prze = ({ -4, -8, -10, 20, 12 })[f + 1] end
	for q = -1, 1, 2 do local k = -s * q * 2.2 o:m(q * 1.9, k, max(0, s * q) * 1.6, 2.6, 3.4, 1.6, BR) o:m(q * 1.9, k * .6, 1.4 + max(0, s * q), 2.4, 2.6, 3.4, A) end
	local b = o:at(0, 0, (4.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 5, 4, 1.6, PAL.p4fio) b:m(0, 0, 1.4, 6, 4.4, 4.6, A) b:m(0, -.3, 1.8, 5, 4.2, 3.4, MO) b:m(0, -.4, 3, 2, 4.4, 1.4, ZLO) b:m(0, 0, 5.4, 7, 4.8, 1.4, C)
	for i = 0, 3 do b:m(-2.4 + i * 1.6, 2.2, -1.8 - i % 2, .8, .6, 2, J) end -- sypie się z niego piasek
	local h = b:at(0, -.04, .68)
	h:m(0, 0, 0, 4.8, 4.4, 4, A) h:m(0, -2.2, .4, 3, .6, 1, J) for q = -1, 1, 2 do h:m(q * 1.2, -2.3, 2, 1.3, .4, 1.3, BL) h:m(q * 1.2, -2.5, 1, 1.6, .5, .8, BR) h:at(q * .12, -.24, .34, 0, 1, 0, q * 16):m(0, 0, 0, 1.8, .4, .6, INK) end helm(h, 3.6)
	-- tarcza z półksiężycem i włócznia ze szklanym grotem
	local l = b:at(-.4, -.06, .52, 0, 1, -46 + s * 14) l:m(0, 0, -3.6, 1.8, 1.8, 4, A) local t = l:at(0, -.1, -.34, 0, 1, 46) t:m(0, -1.4, -2.8, 6, .9, 6, MO) t:m(0, -1.6, -1.8, 4.2, .9, 4.2, PAL.p4gra) t:m(0, -1.9, -.6, 1.8, .8, 1.8, ZLO)
	local p = b:at(.4, -.05, .52, 0, 1, -40 - s * 16) p:m(0, 0, -3.4, 1.8, 1.8, 3.8, A)
	local w = b:at(.42, (pch - 2) * .1, .24, 0, 1, an == "kluje" and 0 or -60) w:m(0, -2, 0, .9, 16, .9, BR) w:m(0, -10.6, -.3, 1.6, 1.4, 1.5, MOJ) w:m(0, -12.4, -.2, 1.3, 3, 1.3, SZ) w:m(0, -14.2, 0, .8, 1.4, .9, SZJ)
	return R.duszek(o, { prog = .45 })
end
-- mały kotek gracza widziany w lustrze (jedyne pomarańczowe miejsce poza samym kotkiem, bo to jego odbicie)
local function odbicie(h, y, z, k) h:m(0, y, z, 3 * k, .4, 2.6 * k, PAL.rudy) h:m(0, y - .1, z + .3 * k, 1.6 * k, .4, 1 * k, PAL.krem) for q = -1, 1, 2 do h:m(q * 1.1 * k, y, z + 2.4 * k, .8 * k, .4, 1 * k, PAL.rudy) h:m(q * .7 * k, y - .2, z + 1.4 * k, .5 * k, .4, .7 * k, INK) end end
-- próżne lustro na złotych nóżkach. an: stoi 4, idzie 8, pokazuje 4 (w szkle widać kotka), oglusz 2 (pęknięte)
function L.lustro(rot, an, f)
	local o = R.model(rot, 1.65)
	local s, bob, prze = 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(cos(f / 8 * 2 * pi)) prze = 4 + s * 3 elseif an == "pokazuje" then prze = -6 bob = f % 2 * .4 else prze = 14 + f * 4 end
	for q = -1, 1, 2 do o:m(q * 2.6, -s * q * 2 - .6, max(0, s * q) * 1.4, 2.6, 3.6, 1.2, ZLO) o:m(q * 2.6, -s * q * 1.4, max(0, s * q) + 1, 1.4, 1.4, 2.4, MO) end
	local b = o:at(0, 0, (3 + bob) * .1, 0, 1, prze, an == "idzie" and s * 5 or 0)
	b:m(0, .6, 0, 9.6, 2.2, 1.4, MO) b:m(0, .6, 1, 10.4, 1.6, 12, ZLO) b:m(0, .6, 13, 8, 1.6, 1.4, ZLO) b:m(0, .6, 14.2, 4.4, 1.6, 1.4, ZLO) b:m(0, .2, 15, 2, 2, 1.8, PAL.czerc) for q = -1, 1, 2 do b:m(q * 5.2, .6, 11.6, 1.4, 2, 2.2, MOJ) b:m(q * 5.2, .6, 1.4, 1.4, 2, 2.2, MOJ) end
	b:m(0, 1.6, 1.6, 9.2, .6, 11, PAL.pien) b:m(0, 2, 5.6, 9.4, .5, 1.2, PAL.p4mosc) b:m(0, 2, 2, 1.2, .5, 10, PAL.p4mosc) -- deski z tyłu
	local zl = an == "oglusz"
	b:m(0, -.3, 1.8, 8, .6, 10.4, zl and PAL.p4lusc or PAL.p4lus) b:m(0, -.3, 12, 6, .6, 1.2, zl and PAL.p4lusc or PAL.p4lus)
	if zl then
		for _, q in { { -2.4, 8, 4, .5 }, { .6, 5.4, .5, 5 }, { 2.2, 5, 3, .5 }, { -1, 3, .5, 4 }, { 2.4, 9, .5, 3 } } do b:m(q[1], -.7, q[2], q[3], .4, q[4], INK) end
		for q = -1, 1, 2 do b:m(q * 1.8, -.8, 7.6, 2, .4, .6, INK) end b:m(0, -.8, 4, 2.4, .4, 1.4, INK)
	else
		b:m(-2.6, -.6, 3, 1, .3, 4.4, PAP) b:m(-1.4, -.6, 2.4, .6, .3, 2.6, PAP)
		if an == "pokazuje" then odbicie(b, -.8, 4.4, 1.5) local r = 6.4 - f * .5 for q = -1, 1, 2 do b:m(q * r / 2, -1, 4.2, .7, .4, 4.6, PAL.czer) b:m(0, -1, 6.4 + q * 2.4, r, .4, .7, PAL.czer) end
		else
			-- zadowolona mina: przymknięte oczy, brwi i usta
			for q = -1, 1, 2 do b:m(q * 2, -.8, 7, 2.2, .4, 2, PAP) b:m(q * 2, -1, 7, 1.1, .4, 1.4, INK) b:m(q * 2, -1, 8.2, 2.5, .5, 1, PAL.p4fio) b:at(q * .2, -.1, 1, 0, 1, 0, -q * 14):m(0, 0, 0, 2.6, .5, .6, INK) end
			b:m(0, -.9, 4, 3.4, .4, .8, PAL.czer) b:m(1.6, -.9, 4.6, .8, .4, .8, PAL.czer) b:m(2.7, -.9, 4.8, .6, .4, .6, INK)
		end
	end
	for q = -1, 1, 2 do local r = b:at(q * .56, .04, .92, 0, 1, an == "pokazuje" and -120 or s * q * 20, -q * (an == "pokazuje" and 10 or 34)) r:m(q * .6, 0, -4, 1.2, 1.2, 4.4, ZLO) r:m(q * .6, -.2, -5, 1.8, 1.8, 1.4, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- klepsydra na nóżkach. an: stoi 4, idzie 8, obraca 6 (fika koziołka)
function L.klep(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, ka = 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(cos(f / 8 * 2 * pi)) * 1.2 else ka = ({ -14, 30, 78, 126, 168, 180 })[f + 1] bob = ({ -.4, 3, 4.6, 3.6, 1.4, 0 })[f + 1] end
	for q = -1, 1, 2 do o:m(q * 2, -s * q * 2.2 - .5, max(0, s * q) * 1.6, 2.2, 3.6, 1.4, PAL.czerc) o:m(q * 2, -s * q * 1.2, 1.2 + max(0, s * q), 1, 1, 2.2, MOC) end
	local b = o:at(0, 0, (3 + bob) * .1 + .72):at(0, 0, 0, 0, 1, ka, an == "idzie" and s * 7 or 0):at(0, 0, -.72)
	b:m(0, 0, 0, 8.4, 7.4, 1.4, MOC) b:m(0, 0, 1.2, 7.4, 6.4, .7, MOJ) b:m(0, 0, 12.4, 7.4, 6.4, .7, MOJ) b:m(0, 0, 13, 8.4, 7.4, 1.4, MOC) kr(b, 0, 0, 14.2, 3.6, .8, MO)
	for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 3.4, p * 2.8, 1.8, .9, .9, 10.8, MO) end end
	kr(b, 0, 0, 1.8, 6, 3.4, SZ) kr(b, 0, 0, 5, 4.2, 1.2, SZ) kr(b, 0, 0, 6, 2, 1.8, SZJ) kr(b, 0, 0, 7.6, 4.2, 1.2, SZJ) kr(b, 0, 0, 8.6, 6, 3.8, SZJ)
	local pel = an == "obraca" and f > 2
	kr(b, 0, 0, pel and 8.4 or 1.8, 6.3, 2.2, ZLO) kr(b, 0, 0, pel and 2 or 8, 4.6, 1, ZB)
	for q = -1, 1, 2 do oko(b, q * 1.4, -3.1, 9.2, 1.9, 2.2) b:m(q * 1.4, -3.3, 11.2, 2.2, .5, .6, MOC) end b:m(0, -3.2, 8.4, 1.2, .4, .5, INK) b:m(-2, -3.2, 3, .6, .3, 2, PAP)
	for q = -1, 1, 2 do local r = b:at(q * .42, 0, .8, 0, 1, s * q * 34 - 20, -q * 26) r:m(q * .5, 0, -3.6, 1, 1, 4, MOC) r:m(q * .5, 0, -4.6, 1.6, 1.6, 1.4, PAP) if q > 0 then r:m(.5, -1.2, -6.2, 2.2, .8, 2.2, ZLO) r:m(.5, -1.7, -5.8, 1.4, .3, 1.4, PAP) end end
	return R.duszek(o, { prog = .45 })
end
-- nakręcany mosiężny słoń. an: stoi 4, idzie 8, nakreca 4 (klucz wiruje, trąba w dół), strzela 4, trabi 3, stop 2 (sprężyna się skończyła)
function L.slon(rot, an, f)
	local o = R.model(rot, 2)
	local s, bob, tr, kl, ucho, gl = 0, 0, 20, 0, 10, 0
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] ucho = 10 + bob * 14 kl = f * 22 elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(s) * .6 kl = f * 45 tr = 20 + s * 8
	elseif an == "nakreca" then kl, tr, bob, gl = f * 90, 34, -.4 - f % 2 * .3, 8 elseif an == "strzela" then tr = ({ -64, -50, -58, -60 })[f + 1] bob = f == 0 and -.8 or 0 ucho = 34 gl = -8 kl = 45 elseif an == "trabi" then tr, ucho, gl = -84 - f * 4, 46, -12 kl = f * 30 else tr, gl, ucho, bob = 40, 18 + f * 2, -6, -.8 kl = 20 end
	for q = -1, 1, 2 do for p = -1, 1, 2 do local k = s * q * p o:m(q * 2.9, p * 2.8 - k * 1.3, max(0, k) * 1.2, 2.8, 3, 3.6, MOC) o:m(q * 2.9, p * 2.8 - k * 1.3, max(0, k) * 1.2, 3.2, 3.4, 1, MOJ) end end
	local b = o:at(0, 0, (3 + bob) * .1)
	b:m(0, .4, 0, 8, 9, 5.6, MO) b:m(0, .4, .8, 8.6, 8, 4, MO) b:m(0, .4, 5.2, 6.8, 7.6, 1.2, MOJ) b:m(0, .4, 2.4, 8.9, 9.4, .8, MOJ) for i = -1, 1 do for q = -1, 1, 2 do b:m(q * 4.5, i * 3 + .4, 4, .4, .8, .8, ZLO) b:m(q * 4.5, i * 3 + .4, 1, .4, .8, .8, ZLO) end end
	b:m(0, .4, 6.2, 7.4, 5.4, .7, PAL.p4fio) b:m(0, .4, 6.8, 4.6, 3.6, 1, PAL.czerc) for q = -1, 1, 2 do b:m(q * 3.9, .4, 4.4, .6, 5.2, 2.2, PAL.p4fio) for i = -1, 1 do b:m(q * 4.1, i * 2 + .4, 3.8, .6, .6, .9, ZLO) end end
	-- klucz do nakręcania z tyłu
	local k = b:at(0, .52, .36, 0, 1, 90) k:m(0, 0, 0, 1.2, 1.2, 2.4, ZLO) local w = k:at(0, 0, .3, kl) w:m(0, 0, 0, 1.4, 1.4, .9, ZLO) for q = -1, 1, 2 do w:m(q * 2.4, 0, -.2, 3, 3, 1.1, ZLO) w:m(q * 2.4, 0, -.4, 1.3, 1.3, 1.5, INK) end
	b:at(0, .5, .3, 0, 1, 40):m(0, 0, 0, .8, .8, 0.1, MOC)
	local h = b:at(0, -.46, .2, 0, 1, gl)
	h:m(0, 0, 0, 6.4, 4.4, 5.4, MO) h:m(0, 0, 5, 5, 3.6, 1.2, MOJ) h:m(0, -2.2, .4, 4, .8, 3, MOJ) kr(h, 0, .2, 6, 3.4, .8, PAL.czerc) h:m(0, .2, 6.6, 2.6, 2.6, 1.6, PAL.czerc) h:m(.9, -.4, 7.8, .5, 2, .5, ZLO)
	for q = -1, 1, 2 do
		if an == "stop" then h:m(q * 1.9, -2.6, 2.8, 1.8, .5, .7, INK) else oko(h, q * 1.9, -2.5, 2.4, 1.8, 2) end
		h:m(q * 2.1, -3, -.4, 1, 3, 1, PAP) h:m(q * 2.1, -4.8, 0, .8, 1.2, 1, PAP)
		-- ucho jak wachlarz z trybem
		local e = h:at(q * .3, .06, .3, q * -ucho) e:m(q * 2.6, 0, -2, 4.6, .9, 5.4, MOJ) e:m(q * 3, 0, -1.2, 5, .8, 3.8, MOJ) e:m(q * 2.8, -.4, -.6, 2.4, .6, 2.4, MO) e:m(q * 2.8, -.7, 0, 1.2, .4, 1.2, MOC)
	end
	-- trąba: armatka z pierścieni
	local t = h:at(0, -.26, .16, 0, 1, tr) t:m(0, 0, -2.4, 2.8, 2.8, 3, MO) t:m(0, 0, -2.6, 3.2, 3.2, .7, MOJ) t = t:at(0, 0, -.24, 0, 1, tr > 0 and -14 or -8) t:m(0, 0, -2.6, 2.4, 2.4, 2.8, MO) t:m(0, 0, -2.8, 2.9, 2.9, .7, MOJ) t = t:at(0, 0, -.26, 0, 1, tr > 0 and -16 or -6) t:m(0, 0, -2.4, 2.6, 2.6, 2.6, MO) t:m(0, 0, -3, 3.6, 3.6, .9, ZLO) t:m(0, 0, -3.1, 2.2, 2.2, .3, INK)
	if an == "strzela" and f == 0 then t:m(0, 0, -5, 4, 4, 1.8, ZB) t:m(0, 0, -6, 2.4, 2.4, 1.6, PAP) end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- gniazdo: piec z dmuchawą do szkła. f = 0..3 dmucha bańkę coraz większą, z = 1 cały, 2 popękany
function L.huta(f, z)
	local o = R.model(45, 1.6)
	local CE, CJ = PAL.pterakc, PAL.pterak
	kr(o, 0, 0, 0, 19, 1.6, PAL.p4murc) o:m(0, .6, 1.4, 13, 11, 6, CE) o:m(0, .6, 7, 11, 9.4, 2.4, CJ) o:m(0, .6, 9.2, 8, 7, 2, CE) if z == 1 then o:m(2, 2, 11, 3.4, 3.4, 5, PAL.p4murc) o:m(2, 2, 15.6, 4.4, 4.4, 1, PAL.p4mur) else o:m(2, 2, 11, 3.4, 3.4, 1.6, PAL.p4murc) o:at(-.5, .3, 1.1, 20):m(0, 0, 0, 3, 3, 1.4, CE) end
	o:m(0, .6, 3.6, 13.4, 11.4, .9, MO)
	-- palenisko to paszcza, nad nią oczy
	o:m(0, -5, 1.8, 7, .8, 3.6, INK) o:m(0, -5.2, 1.8, 5.8, .6, 1.6 + f % 2 * .5, PAL.czerj) o:m(0, -5.4, 1.8, 3.6, .5, .9 + f % 2 * .5, ZB) for q = -1, 1, 2 do oko(o, q * 2.4, -4.4, 7, 2.2, 2) o:at(q * .24, -.46, .92, 0, 1, 0, -q * 18):m(0, 0, 0, 3, .6, .8, INK) o:m(q * 2.8, -5.3, 4.6, .9, .5, 1, PAP) end
	-- rura z boku i bańka na jej końcu
	local b = o:at(.62, -.1, .55, 0, 1, 0, 58) b:m(0, 0, 0, 1.2, 1.2, 7, MO) b:m(0, 0, 0, 1.8, 1.8, 1, MOJ) b:m(0, 0, 6.6, 1.8, 1.8, .8, MOJ)
	local r = ({ 1.4, 2.8, 4.2, 5.4 })[f % 4 + 1] kr(b, 0, 0, 7.4, r * 1.2, r * .4, SZ) kr(b, 0, 0, 7.4 + r * .3, r * 1.5, r * .7, SZJ) kr(b, 0, 0, 7.4 + r, r * 1.1, r * .35, SZJ) b:m(-r * .4, -r * .6, 7.4 + r * .5, r * .3, r * .3, r * .4, PAP)
	for i, q in { { -8, -3, SZ }, { -7, 4, PAL.p4fioj }, { 7.6, 6, SZJ } } do o:m(q[1], q[2], 1.4, 2.4, 2.4, 2.2, q[3]) o:m(q[1], q[2], 3.6, 1, 1, 1 + i * .3, q[3]) o:m(q[1], q[2], 4.6 + i * .3, 1.5, 1.5, .4, MOJ) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- szklana bańka-stworek: 0-7 płynie, 8-10 nadyma się, żeby połknąć kotka
function L.banka(rot, f)
	local o = R.model(rot, 1.4)
	local p, bob = 1, 0
	if f < 8 then bob = 2.4 + sin(f / 8 * 2 * pi) * .9 p = 1 + sin(f / 4 * 2 * pi) * .05 else p = 1.15 + (f - 8) * .2 bob = 1.6 end
	local b = o:at(0, 0, bob * .1) local w = 7 * p
	kr(b, 0, 0, 0, w * .62, w * .2, SZ) kr(b, 0, 0, w * .14, w * .9, w * .2, SZ) kr(b, 0, 0, w * .32, w, w * .36, SZJ) kr(b, 0, 0, w * .66, w * .86, w * .2, SZJ) kr(b, 0, 0, w * .84, w * .5, w * .14, PAP)
	b:m(-w * .3, -w * .34, w * .62, w * .2, w * .2, w * .22, PAP) b:m(w * .34, -w * .2, w * .2, w * .16, w * .3, w * .16, PAL.p4fioj)
	for q = -1, 1, 2 do oko(b, q * w * .2, -w * .5, w * .52, w * .22, w * .28, PAP) b:m(q * w * .36, -w * .5, w * .42, w * .12, .4, w * .1, PAL.roz) end
	b:m(0, -w * .52, w * .28, f > 7 and w * .4 or w * .14, .5, f > 7 and w * .22 or w * .1, INK)
	return R.duszek(o, { prog = .45 })
end

-- pociski: szklana kula armatnia, błysk z lustra, szklany sobowtór kotka, który drapie z odbicia, spinająca bańka
function L.POC.p4kula(f) local o = R.model(f * 45, 1.2) local b = o:at(0, 0, .45, 0, 1, f * 45) for _, q in { { 6.4, 3.4 }, { 3.4, 6.4 }, { 5.4, 5.4 } } do b:m(0, 0, -q[2] / 2, q[1], q[1], q[2], PAL.p4fioj) end b:m(0, 0, -1, 6.6, 6.6, 1.8, PAL.p4fio) b:m(-1.4, -2.6, 1, 1.6, 1.4, 1.4, PAP) return R.duszek(o, { prog = .5 }) end
function L.POC.p4blik(f) local o = R.model(45, 1.1) local q = 1 + f % 2 * .35 o:m(0, 0, 3 - 3 * q, 1.2, 1.2, 6 * q, BL) o:m(0, 0, 2.4, 6 * q, 1.2, 1.2, BL) o:m(0, 0, 2.4, 1.2, 6 * q, 1.2, BL) o:m(0, 0, 1.8, 2.4, 2.4, 2.4, PAP) return R.duszek(o, { prog = .4 }) end
function L.POC.p4kot(f)
	local o = R.model(45, 1.35) local e = f % 8 local w = min(1, (e + 1) / 3)
	local b = o:at(0, 0, (w - 1) * 1.6) b:m(0, 0, 0, 4.4, 3.6, 5, SZ) b:m(0, -.3, 4.8, 6.6, 5.4, 5, SZJ) for q = -1, 1, 2 do b:m(q * 2.2, 0, 9.6, 1.8, 1.4, 2.2, SZJ) b:m(q * 1.6, -3.1, 6.8, 1.4, .5, 1.6, PAL.czer) local r = b:at(q * .28, -.1, .44, 0, 1, e < 4 and -150 or -40) r:m(0, 0, -5, 1.8, 1.8, 5, SZ) for i = -1, 1 do r:m(i * .9, -.4, -7.4, .5, .8, 2.6, PAP) end end b:m(0, -3.2, 5.6, 1.6, .4, .8, INK)
	return R.duszek(o, { prog = .45 })
end

-- ---------- lista (opis pól w Bestiach) ----------
L.T = {
	p4dywan = { n = "RUG BURN", hp = 118, exp = 70, zl = { 19, 30 }, r = .95, wys = 1.8, pas = 2.8, prog = 8, hoj = 1, od = 23, go = 42, re = .2, glos = { "zryw", .6, .7 }, odr = .7, zyw = 5, kol = { PAL.czerc, ZLO, PAL.p4gra } },
	p4skarab = { n = "SCORCHARAB", hp = 128, exp = 78, zl = { 20, 33 }, r = .9, wys = 2, pas = 3, prog = 8, hoj = 1, od = 24, go = 38, re = .35, glos = { "szur", .6, 1.5 }, odr = .5, panc = 20, zyw = 20, kol = { SZ, SZJ, MO } },
	p4piach = { n = "CORPORAL CRUMBLE", hp = 112, exp = 60, zl = { 16, 26 }, r = .8, wys = 2.8, pas = 3.7, prog = 8, hoj = 1, od = 21, go = 38, re = .25, glos = { "grzeb", .6, 1.1 }, odr = .6, panc = 10, kol = { PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc, MO } },
	p4lustro = { n = "SMUG MIRROR", hp = 225, exp = 104, zl = { 26, 41 }, r = 1, wys = 3.2, pas = 4.4, prog = 11, hoj = 2, od = 22, go = 38, re = .3, glos = { "pyk", .7, 1.4 }, odr = .2, panc = 15, zyw = 25, dud = true, tar = true, kol = { ZLO, PAL.p4lus, PAL.p4lusc, PAP } },
	p4klep = { n = "OVERTIME", hp = 150, exp = 84, zl = { 21, 34 }, r = .85, wys = 2.6, pas = 3.6, prog = 9, hoj = 1, od = 22, go = 36, re = .3, glos = { "g_p4klik", .7, .8 }, odr = .5, zyw = 15, kol = { ZLO, SZJ, MOC } },
	p4slon = { n = "TRUNKET", hp = 400, exp = 136, zl = { 35, 54 }, r = 1.3, wys = 3.2, pas = 4.4, prog = 13, hoj = 2, od = 22, go = 40, re = .45, glos = { "g_p4slon", .6, 1.6 }, odr = .07, panc = 35, zyw = 5, dud = true, kol = { MO, MOJ, MOC, ZLO } },
	p4huta = { n = "BLOWHARD", hp = 560, exp = 166, zl = { 46, 72 }, r = 1.5, wys = 2.6, pas = 4, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "p4banka", kon = "OUT OF BREATH", kol = { PAL.pterakc, PAL.pterak, SZJ, MO } },
	p4banka = { n = "BUBBLEBRAIN", hp = 36, exp = 13, zl = { 3, 7 }, r = .6, wys = 1.4, pas = 2.1, prog = 5, hoj = 0, od = 24, go = 40, re = .1, glos = { "pyk", .4, 1.6 }, kol = { SZ, SZJ, PAP } },
}
L.KTO = { r = "p4piach p4piach p4piach", p = "p4dywan p4dywan", b = "p4slon p4piach p4piach", o = "p4klep p4piach p4piach", s = "p4skarab p4skarab", e = "p4lustro p4skarab", f = "p4dywan p4skarab p4klep", g = "p4slon p4lustro", N = "p4huta" }
L.STANY = { "p4zwija", "p4rulon", "p4podklada", "p4plasko", "p4zbiera", "p4pali", "p4kluje", "p4kupka", "p4wstaje", "p4pokazuje", "p4drapie", "p4obraca", "p4nakreca", "p4strzela", "p4trabi", "p4stop", "p4lyka" }

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz, G_, Be_ = nil, nil, nil -- kotek tego gracza i narzędzia dla haków
local PIA = { PAL.ppiasek, PAL.ppiasekj, PAL.ppiasekc }
local SZK = { SZ, SZJ, PAP }
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij
	local cZLO, cBL, cFIO = O.c(ZLO), O.c(BL), O.c(PAL.p4fioj)
	G_, Be_ = G, Be
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function odpocznij(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
	local function widac(x, y) return require(script.Parent.Kampania).widziane(x, y) end

	-- latający dywan: z daleka zwija się w rulon i taranuje, z bliska wsuwa się kotkowi pod łapy i szarpie
	function RU.p4dywan(w, dt, dx, dy, d, gon)
		w.t += dt
		local wz = (w.stan == "p4rulon" or w.stan == "p4plasko" or w.stan == "p4podklada") and 0 or .5 + sin(G.czas() * 2.6 + w.dx) * .18
		w.z += (wz - w.z) * min(1, dt * 7)
		if w.stan == "p4zwija" then
			if w.t < .4 then obrot(w, G.cel(w, dx, dy), 320 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 14, 1.4, .42, 0, w) end
			if w.t > .82 then stan(w, "p4rulon") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("przewrot", .9, .8) end
		elseif w.stan == "p4rulon" then
			local x, y = w.x, w.y
			G.rusz(w, w.sx * 17 * dt, w.sy * 17 * dt) w.faza += dt * 26
			if los(0, 1) < dt * 18 then G.kostka(w.x, w.y, .1, PIA[1], 3) end
			if not w.traf and d < w.r + .9 then w.traf = true G.boli(sila(w, 17, 23), w.sx, w.sy, 13, w) end
			local mur = abs(w.x - x) + abs(w.y - y) < 17 * dt * .4 or not widac(w.x + w.sx * 1.2, w.y + w.sy * 1.2)
			if mur or w.t > .82 then if mur then G.wstrzas(2.5) G.dzwiek("uderzenie", .5, 1.2) end stan(w, "p4plasko") w.dlP = mur and 1.7 or 1.15 end
		elseif w.stan == "p4podklada" then
			-- sunie tuż przy ziemi pod łapy kotka i szarpie: kto nie odskoczył, siada na ogonie
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 500 * dt) if d > .4 then idz(w, dx, dy, 9.5, dt) end
			elseif w.kro == 0 then w.kro = 1 Be.strefa(w.x, w.y, 2, .5, sila(w, 10, 14), w, function(X, Y) sypnij(X, Y, 1.8, 12, PIA, 6) G.dzwiek("zryw", .9, .6) end, nil, "oglusz") end
			if w.t > 1 then stan(w, "p4plasko") w.dlP = .7 end
		elseif w.stan == "p4plasko" then if w.t > (w.dlP or 1) then stan(w, "idzie") w.odp = los(1, 1.8) end
		elseif gon then
			local got = odpocznij(w, dt, .3) obrot(w, G.cel(w, dx, dy), 360 * dt) w.stan = "idzie"
			if got and d < 3.6 then stan(w, "p4podklada") G.dzwiek("szmata", .7, 1.2) return end
			if got and d < 11 then stan(w, "p4zwija") G.dzwiek("papier", .9, .7) return end
			local q = w.dx > w.dy and 1 or -1
			if d > 7 then gonKota(w, dx, dy, 6.8, dt) else gonKota(w, -dy * q + dx * .15, dx * q + dy * .15, 5.4, dt) end
		else return true end
	end
	-- skarabeusz: trzyma się z daleka, podnosi soczewkę i prowadzi po ziemi plamę palącego światła
	function RU.p4skarab(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p4zbiera" then
			obrot(w, G.cel(w, dx, dy), 260 * dt)
			if w.t > .75 then stan(w, "p4pali") w.krok_ = 0 local x, y = G.kier(w.rot) w.px, w.py = w.x + x * 2.2, w.y + y * 2.2 G.dzwiek("wezel", .5, 1.7) end
		elseif w.stan == "p4pali" then
			-- plama pełznie wolniej, niż biega kotek, ale skręca za nim; każdy krok jest zapowiedziany
			local ax, ay = w.x + dx - w.px, w.y + dy - w.py local e = max(.1, sqrt(ax * ax + ay * ay))
			w.px += ax / e * min(e, 6.4 * dt) w.py += ay / e * min(e, 6.4 * dt) obrot(w, G.kat(w.px - w.x, w.py - w.y), 400 * dt)
			w.krok_ -= dt
			if w.krok_ <= 0 and w.t < 2.3 then w.krok_ = .2 Be.strefa(w.px, w.py, 1.25, .36, sila(w, 11, 15), w, function(X, Y) sypnij(X, Y, .8, 4, SZK, 4) end, cBL, "ogien") end
			if w.t > 2.7 then stan(w, "stoi") w.odp = los(1.6, 2.4) end
		elseif gon then
			local got = odpocznij(w, dt, .5)
			if got and d < 12 then stan(w, "p4zbiera") G.dzwiek("g_p4szklo", .5, 1.6) return end
			if d < 4.4 then w.rot = G.kat(-dx, -dy) w.stan = "idzie" gonKota(w, -dx, -dy, 5, dt) elseif d > 9.5 then obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" gonKota(w, dx, dy, 5.2, dt) else obrot(w, G.cel(w, dx, dy), 400 * dt) if w.stan ~= "stoi" then stan(w, "stoi") end end
		else return true end
	end
	-- żołnierz z piasku: kłuje dwa razy; mocno ranny rozsypuje się i po chwili wstaje, chyba że kotek stanie na jego kupce
	function RU.p4piach(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st ~= "p4kupka" and st ~= "p4wstaje" and w.hp < w.mhp * .4 and w.hp > 0 and (w.razy or 0) < 2 then
			stan(w, "p4kupka") w.pod, w.razy = true, (w.razy or 0) + 1 sypnij(w.x, w.y, 1, 16, PIA, 5) G.dzwiek("rozpad", .8, 1.2) return
		end
		if st == "p4kupka" then
			w.kx, w.ky = 0, 0
			if w.t > .35 and d < 1.7 then
				-- rozdeptany: już się nie pozbiera, wystarczy jeden cios
				w.pod, w.razy, w.hp = nil, 9, min(w.hp, w.mhp * .03) sypnij(w.x, w.y, 1.4, 22, PIA, 7) G.dzwiek("grzeb", .9, 1.3) G.krag(w.x, w.y, 2, .3) stan(w, "p4stop") return
			end
			if w.t > 3 then w.pod = nil stan(w, "p4wstaje") w.hp = max(w.hp, w.mhp * (w.razy > 1 and .55 or .8)) G.dzwiek("grzeb", .8, .7) end
		elseif st == "p4wstaje" then if w.t > .6 then stan(w, "stoi") w.odp = .3 end
		elseif st == "p4stop" then if w.t > 4 then stan(w, "stoi") end
		elseif st == "p4kluje" then
			if w.t < .2 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, w.rot, 4.6, .75, .3, sila(w, 14, 19), w, function() G.dzwiek("ciecie1", .6, .8) end, { od = .4 }) end
			if w.t > .5 and w.t < .62 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) end
			if w.t > .95 then w.ile = (w.ile or 1) - 1 if w.ile > 0 then stan(w, "p4kluje") else stan(w, "stoi") w.odp = los(.7, 1.3) end end
		elseif gon then
			local got, r = odpocznij(w, dt), obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 4 and abs(r) < 30 then stan(w, "p4kluje") w.ile = 2 return end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) else w.stan = "stoi" end
		else return true end
	end
	-- lustro: trafione z przodu odsyła błysk; w szkle pokazuje kotka i miejsce, z którego zaraz wyskoczy jego szklany sobowtór
	function RU.p4lustro(w, dt, dx, dy, d, gon)
		w.t += dt w.odb = max(0, (w.odb or 0) - dt)
		local st = w.stan
		w.tar = st ~= "oglusz" and st ~= "p4drapie" or nil
		local byl = w.hpB or w.hp w.hpB = w.hp
		if w.tar and w.hp < byl and d > 3.4 and w.odb <= 0 then
			local x, y = G.kier(w.rot)
			if (x * dx + y * dy) / max(d, .1) > .4 then w.odb = .45 local a = G.cel(w, dx, dy) local X, Y = G.kier(a) table.insert(N.poc, { typ = "p4blik", x = w.x + X * 1.2, y = w.y + Y * 1.2, z = 1.4, vx = X * 13, vy = Y * 13, t = 0, dl = 1.3, dmg = sila(w, 9, 12), kto = w, r = .6 }) G.dzwiek("g_p4szklo", .6, 1.5) end
		end
		if st == "p4pokazuje" then
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 200 * dt) end
			if w.kro == 0 and w.t > .35 then
				w.kro = 1 local X, Y = w.x + dx, w.y + dy w.px, w.py = X, Y
				Be.strefa(X, Y, 2.3, .85, sila(w, 19, 25), w, function(a, b) sypnij(a, b, 1.6, 16, SZK, 6) G.dzwiek("g_p4szklo", .9, .9) G.wstrzas(2) end, cFIO)
				table.insert(N.poc, { typ = "p4kot", x = X, y = Y, z = 0, t = 0, dl = 1.25, stoi = true, fr = function(q) return min(7, floor(q.t / .15)) end })
			end
			if w.t > 1.3 then w.ile = (w.ile or 1) - 1 if w.ile > 0 then stan(w, "p4pokazuje") else stan(w, "p4drapie") end end
		elseif st == "p4drapie" then if w.t > .9 then stan(w, "stoi") w.odp = los(1.2, 2) end -- poprawia sobie ramę i na chwilę opuszcza tarczę
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 120 * dt)
			if got and d < 11 then stan(w, "p4pokazuje") w.ile = w.hp < w.mhp * .5 and 2 or 1 G.dzwiek("wezel", .5, 1.2) return end
			if d > 4.6 then w.stan = "idzie" gonKota(w, dx, dy, 4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- klepsydra: fika koziołka i zostawia koło wolnego czasu; kto zostanie w nim do końca, dostaje zaległym czasem
	function RU.p4klep(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p4obraca" then
			if w.kro == 0 and w.t > .45 then
				w.kro = 1 local X, Y = w.x + dx + los(-.8, .8), w.y + dy + los(-.8, .8)
				Be.kaluza(X, Y, 3.6, 2.5, { dmg = sila(w, 1, 2), ef = "lep", kolor = cZLO })
				Be.strefa(X, Y, 3.6, 2.5, sila(w, 22, 28), w, function(a, b) sypnij(a, b, 2.8, 24, { ZLO, ZB, PAP }, 7) G.dzwiek("g_p4gong", .7, 1.2) G.wstrzas(3) G.krag(a, b, 4, .4, cZLO) end, cZLO)
				G.dzwiek("wezel", .6, .6)
			end
			if w.t > .95 then stan(w, "stoi") w.odp = los(3, 4) end
		elseif gon then
			local got = odpocznij(w, dt, .7) obrot(w, G.cel(w, dx, dy), 360 * dt)
			if got and d < 10 then stan(w, "p4obraca") G.dzwiek("g_p4klik", 1, .7) return end
			if d > 7.5 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) elseif d < 4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.6, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- słoń: nakręca się i strzela trzema kulami, które odbijają się po linii; z bliska trąbi i zdmuchuje; potem kończy mu się sprężyna
	function RU.p4slon(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "p4nakreca" then
			obrot(w, G.cel(w, dx, dy), 240 * dt)
			if w.t > .8 then stan(w, "p4strzela") w.ile = 0 end
		elseif w.stan == "p4strzela" then
			if w.t < .45 then obrot(w, G.cel(w, dx, dy), 90 * dt) end
			if w.ile < 3 and w.t > .1 + w.ile * .5 then
				local ka = w.rot + (w.ile - 1) * 17 w.ile += 1 local x, y = G.kier(ka) local px, py, tt = w.x + x * 1.6, w.y + y * 1.6, 0
				G.dzwiek("rzut", .9, .6) G.dzwiek("uderzenie", .5, 1.5)
				for i = 1, 3 do
					local X, Y, dl = w.x + x * (1.6 + i * 3.8), w.y + y * (1.6 + i * 3.8), i == 1 and .6 or .42
					if G.wysokie and G.wysokie(X, Y) then break end
					table.insert(N.poc, { typ = "p4kula", x = px, y = py, z = i == 1 and 2 or 0, X0 = px, Y0 = py, X = X, Y = Y, t = -tt, dl = dl }) tt += dl
					Be.strefa(X, Y, 1.7, tt, sila(w, 20, 26), w, function(a, b) sypnij(a, b, 1.1, 8, SZK, 6) G.dzwiek("g_p4szklo", .6, .7) G.wstrzas(1.5) end)
					px, py = X, Y
				end
			end
			if w.t > 2.1 then stan(w, "p4stop") w.odp = nil G.dzwiek("g_p4klik", .8, .5) end
		elseif w.stan == "p4trabi" then
			if w.kro == 0 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 46, 5.4, .6, sila(w, 12, 16), w, function(X, Y) Be.ciag(X, Y, 8, -13, .45, w) for i = 1, 4 do local x, y = G.kier(w.rot + (i - 2.5) * 20) sypnij(X + x * 3, Y + y * 3, 1, 4, PIA, 8) end G.dzwiek("g_p4slon", .8, 1.7) G.wstrzas(3) end) end
			if w.t > 1.2 then stan(w, "stoi") w.odp = .4 end
		elseif w.stan == "p4stop" then if w.t > 1.7 then stan(w, "stoi") w.odp = los(.8, 1.4) end
		elseif gon then
			local got, r = odpocznij(w, dt, .4), obrot(w, G.cel(w, dx, dy), 170 * dt)
			if got and d < 4.2 and abs(r) < 40 then stan(w, "p4trabi") return end
			if got and d < 14 and d > 4 then stan(w, "p4nakreca") G.dzwiek("g_p4klik", .9, 1.3) return end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 3.8, dt) else w.stan = "stoi" end
		else return true end
	end
	RU.p4huta = N.gniazdo
	-- bańka: płynie za kotkiem i połyka go: przez chwilę nie może się ruszyć (przewrót ją rozbija)
	function RU.p4banka(w, dt, dx, dy, d, gon)
		w.t += dt w.z += (.35 + sin(G.czas() * 2 + w.dx * 3) * .2 - w.z) * min(1, dt * 5)
		if w.stan == "p4lyka" then
			if w.t < .3 then idz(w, dx, dy, 4, dt) end
			if w.kro == 0 and w.t > .25 then w.kro = 1 Be.strefa(w.x, w.y, 1.7, .5, sila(w, 8, 11), w, function(X, Y) sypnij(X, Y, 1, 10, SZK, 6) G.dzwiek("pyk", .8, 1.3) if w.hp > 0 then if G.znikl then G.znikl(w) end w.hp, w.umar, w.t = 0, true, 0 end end, cBL, "korzen") end
			if w.t > 1.5 then stan(w, "stoi") end
		elseif gon then
			if d < 1.9 then stan(w, "p4lyka") return end
			obrot(w, G.cel(w, dx, dy), 300 * dt) w.stan = "idzie" local a = sin(G.czas() * 1.7 + w.dx * 2) * .6 gonKota(w, dx - dy * a, dy + dx * a, 4.6, dt)
		else return true end
	end
	Su.start(N, RU)
	widz = N.kot
end

-- ---------- rysowanie ----------
local DYW = { p4zwija = { "zwija", 3, .2 }, p4podklada = { "sunie", 3, .12 }, p4plasko = { "plasko", 1, .3 } }
function L.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if Su.T[ty] then return Su.rysuj(w, duszek, czas, r) end
	local stoi, bieg = floor(czas * 5 + w.faza) % 4, floor(w.faza) % 8
	local an, f = "stoi", stoi
	if st == "idzie" then an, f = "idzie", bieg end
	if ty == "p4dywan" then
		local q = DYW[st]
		if st == "p4rulon" then an, f = "rulon", bieg elseif q then an, f = q[1], st == "p4podklada" and floor(czas * 12) % 4 or st == "p4plasko" and floor(czas * 5) % 2 or min(q[2], floor(w.t / q[3])) else an, f = "leci", floor(czas * 9 + w.faza * .2) % 8 end
		return duszek(`p4dywan{an}{r}{f}`, L.dywan, r * 22.5, an, f)
	elseif ty == "p4skarab" then
		if st == "p4zbiera" then an, f = "zbiera", min(3, floor(w.t / .18)) elseif st == "p4pali" then an, f = "pali", floor(czas * 9) % 2 end
		return duszek(`p4skarab{an}{r}{f}`, L.skarab, r * 22.5, an, f)
	elseif ty == "p4piach" then
		if st == "p4kluje" then an, f = "kluje", w.t < .5 and min(2, floor(w.t / .16)) or w.t < .66 and 3 or w.t < .8 and 4 or 0 elseif st == "p4kupka" then an, f = "kupka", floor(czas * 4) % 4 elseif st == "p4stop" then an, f = "kupka", 3 elseif st == "p4wstaje" then an, f = "wstaje", min(3, floor(w.t / .15)) end
		return duszek(`p4piach{an}{r}{f}`, L.piach, r * 22.5, an, f)
	elseif ty == "p4lustro" then
		if st == "p4pokazuje" then an, f = "pokazuje", floor(czas * 8) % 4 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 5) % 2 end
		return duszek(`p4lustro{an}{r}{f}`, L.lustro, r * 22.5, an, f)
	elseif ty == "p4klep" then
		if st == "p4obraca" then an, f = "obraca", min(5, floor(w.t / .1)) end
		return duszek(`p4klep{an}{r}{f}`, L.klep, r * 22.5, an, f)
	elseif ty == "p4slon" then
		if st == "p4nakreca" then an, f = "nakreca", floor(czas * 12) % 4 elseif st == "p4strzela" then local e = (w.t - .1) % .5 an, f = "strzela", w.t > .1 and w.t < 1.55 and e < .12 and 0 or 1 + floor(czas * 6) % 3 elseif st == "p4trabi" then an, f = "trabi", w.t < .5 and 0 or min(2, 1 + floor((w.t - .5) / .15)) elseif st == "p4stop" then an, f = "stop", floor(czas * 3) % 2 elseif st == "stoi" then f = floor(czas * 3 + w.faza) % 4 end
		return duszek(`p4slon{an}{r}{f}`, L.slon, r * 22.5, an, f)
	elseif ty == "p4huta" then
		local z = w.hp < w.mhp * .5 and 2 or 1 f = floor(min(3.9, w.t / (w.co or 2.4) * 4)) if f < 0 then f = 0 end
		return duszek(`p4huta{f}{z}`, L.huta, f, z)
	end
	f = st == "p4lyka" and 8 + min(2, floor(w.t / .14)) or floor(czas * 7 + w.faza) % 8
	return duszek(`p4banka{r}{f}`, L.banka, r * 22.5, f)
end
-- co policzyć zawczasu, gdy kotek wchodzi do miasta; sułtan na końcu, bo do niego jest najdalej
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	local LI = {
		{ "p4piach", L.piach, { stoi = 4, idzie = 8, kluje = 5, kupka = 4, wstaje = 4 } }, { "p4dywan", L.dywan, { leci = 8, zwija = 4, rulon = 8, sunie = 4, plasko = 2 } }, { "p4skarab", L.skarab, { stoi = 4, idzie = 8, zbiera = 4, pali = 2 } },
		{ "p4slon", L.slon, { stoi = 4, idzie = 8, nakreca = 4, strzela = 4, trabi = 3, stop = 2 } }, { "p4klep", L.klep, { stoi = 4, idzie = 8, obraca = 6 } }, { "p4lustro", L.lustro, { stoi = 4, idzie = 8, pokazuje = 4 } },
	}
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for r = 0, 15 do for f = 0, 10 do d(`p4banka{r}{f}`, L.banka, r * 22.5, f) end end
	for f = 0, 3 do d(`p4huta{f}1`, L.huta, f, 1) end
	Su.zadania(d)
end

-- ---------- promienie księżyca ----------
-- Soczewka wpuszcza do miasta księżyc, a lustra na obrotnicach odbijają promień. Kotek obraca lustro kliknięciem i może skierować światło na potwory: parzy każdego, kto w nim stoi.
-- s = kratka układu z soczewką i kierunek, l = kratki luster; te same liczby są w narzedzia/las/mapa_pus4.py
local PROM = { { s = { 9.1, 16, -1, 0 }, l = { { 5, 16, 1 }, { 5, 13, -1 } } }, { s = { 24.9, 12, 1, 0 }, l = { { 28, 12, 1 }, { 28, 15, 1 } } }, { s = { 32.1, 5, -1, 0 }, l = { { 28, 5, 1 } } } }
local UPR, SWI, CYK = 1.1, 2.7, 5.4 -- ile ostrzega, ile świeci i co ile sekund wraca
local st_, ktory = {}, nil -- stacje: { x, y, dx, dy, l = lustra { x, y, s = 1 ukośnik, -1 odwrotny, e }, od = odcinki, t }
local g = Random.new()
local function licz(q) -- którędy biegnie światło
	q.od = {} local x, y, a, b, zost, ost = q.x + q.dx * 1.2, q.y + q.dy * 1.2, q.dx, q.dy, 44, nil
	for _ = 1, 5 do
		local n, hit = 0, nil
		while n < zost do
			n += .5 local X, Y = x + a * n, y + b * n
			for _, m in q.l do if m ~= ost and abs(m.x - X) < .3 and abs(m.y - Y) < .3 then hit = m end end
			if hit or G_.wysokie(X, Y) then break end
		end
		table.insert(q.od, { x, y, a, b, n }) zost -= n
		if not hit or zost < 1 then break end
		x, y, ost = hit.x, hit.y, hit
		if hit.s == 1 then a, b = b, a else a, b = -b, -a end
		zost = min(zost, 24)
	end
end
local function stacje()
	local z = O.zlozona and O.zlozona("pus4")
	local u = z and z.u or L.UKLAD
	if ktory == u then return end
	ktory = u table.clear(st_)
	local SX, SY = #u[1] * 2, #u * 2
	local function sr(i, j) return i * 4 + 2 - SX, SY - j * 4 - 2 end
	for i, p in z and (z.gdzie and z.gdzie.promien or {}) or PROM do
		local x, y = sr(p.s[1], p.s[2]) local q = { x = x, y = y, dx = p.s[3], dy = p.s[4], l = {}, t = i * 1.7 }
		for k, m in p.l do local X, Y = sr(m[1], m[2]) q.l[k] = { x = X, y = Y, s = m[3], e = 1, i = m[1], j = m[2] } end
		st_[i] = q
	end
end
L.promienie = st_ -- do prób
-- lustro na obrotnicy: s = ustawienie, e = 0..3 klatka obrotu
local function zwierciadlo(kat)
	-- odwrócone stoi trochę mniej bokiem, niż powinno, żeby było widać szkło
	local o = R.model(0, 1.5) kr(o, 0, 0, 0, 13, 1, MOC) kr(o, 0, 0, .9, 10.6, .7, MO) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 5.6, sin(a) * 5.6, .9, 1.2, 1.2, .9, ZLO) end
	local b = o:at(0, 0, .16, kat) b:m(0, 0, 0, 3, 3, 2, MO) for q = -1, 1, 2 do b:m(q * 5.4, 0, .6, 1.1, 1.6, 13, ZLO) b:m(q * 5.4, 0, 13.4, 1.8, 2.2, 1.4, MOJ) end b:m(0, 0, 1.4, 11, 1.4, 1.2, MO)
	b:m(0, 0, 3, 9.4, 1.6, 10.4, ZLO) b:m(0, 0, 13.2, 6.4, 1.6, 1.4, ZLO) b:m(0, 0, 14.4, 2.4, 1.8, 1.4, MOJ)
	for p = -1, 1, 2 do b:m(0, p * .7, 3.8, 7.8, .6, 8.8, PAL.p4lus) b:m(0, p * .7, 12.4, 5, .6, 1.2, PAL.p4lus) b:m(-2, p * 1, 6, 1, .3, 4.6, PAP) b:m(-.6, p * 1, 5, .7, .3, 2.6, PAP) b:m(2.4, p * 1, 4.2, 1.8, .3, 1.8, PAL.p4lusc) end
	return R.duszek(o, { prog = .5 })
end
local MOJE = {}
local function obrLustra(kat) local s = MOJE[kat] if not s then s = zwierciadlo(kat) MOJE[kat] = s end return s end
-- sk: drapak (punkt zapisu) omija takie rzeczy, więc nie stanie w promieniu
function L.buduj(n, l)
	ktory = nil stacje()
	for i, q in st_ do for k, m in q.l do
		table.insert(l, { id = `p4lus{i}_{k}`, sk = "lustro", x = m.x, y = m.y, z = 0, q = m.j * 1000 + m.i, st = { m.x + 1.3, m.y - 1.9 }, tab = "TURN MIRROR", ik = "zadanie", kol = PAL.p4kopj, wz = 3.4,
			rys = function() local e = floor(m.e * 4) / 4 return obrLustra(m.s == 1 and 108 - 63 * e or 45 + 63 * e) end,
			gdy = function() if m.e < 1 then return end m.s, m.e = -m.s, 0 q.od, q.t = nil, 0 G_.dzwiek("g_p4tryby", .8, 1.3) G_.dzwiek("g_p4klik", 1, 1) end })
	end end
end
local function wPromieniu(o, x, y, r) local dx, dy = x - o[1], y - o[2] local u = dx * o[3] + dy * o[4] return u > 0 and u < o[5] and abs(dx * o[4] - dy * o[3]) < r end
function L.krok(dt)
	stacje()
	for _, q in st_ do
		for _, m in q.l do if m.e < 1 then m.e = min(1, m.e + dt * 3.4) end end
		if not q.od then licz(q) end
		local byl = q.t q.t = (q.t + dt) % CYK
		local bl = (q.l[1].x - widz.x) ^ 2 + (q.l[1].y - widz.y) ^ 2 < 900
		if bl and byl < UPR and q.t >= UPR then G_.dzwiek("g_p4blask", .6, 1.2) end
		if q.t >= UPR and q.t < UPR + SWI and bl then
			for _, o in q.od do
				if widz.hp > 0 and widz.niet <= 0 and widz.anim ~= "zryw" and not widz.scena and wPromieniu(o, widz.x, widz.y, .8) then local z = (widz.x - o[1]) * o[4] - (widz.y - o[2]) * o[3] > 0 and 1 or -1 G_.boli(g:NextNumber(5, 7) * L.MO * L.WAGA[2], o[4] * z, -o[3] * z, 6, nil, "ogien") end
				if g:NextNumber() < dt * 14 then local u = g:NextNumber(0, o[5]) G_.kostka(o[1] + o[3] * u, o[2] + o[4] * u, .3, SZK[g:NextInteger(1, 3)], 3) end
			end
			-- światło parzy też potwory, ale dobić musi je kotek (kraina nie ma dostępu do zwykłych obrażeń)
			if not (G_.gosc and G_.gosc()) then for _, w in G_.wrogowie do if w.hp > 0 and w.bt and not w.bt.boss and not w.pod then
				w.p4sw = max(0, (w.p4sw or 0) - dt)
				if w.p4sw <= 0 then for _, o in q.od do if wPromieniu(o, w.x, w.y, .6 + w.r) then
					local min_ = w.mhp * .02
					if w.hp > min_ then w.p4sw = .35 w.hp = max(min_, w.hp - w.mhp * .11) w.bl = .1 w.zly = true for _ = 1, 4 do G_.kostka(w.x, w.y, 1, SZK[g:NextInteger(1, 3)], 5) end G_.dzwiek("ogien", .3, 1.6) end break
				end end end
			end end end
		end
	end
end
function L.czysc() ktory = nil end
local cSZ, cPA, cZL, cBJ = nil, nil, nil, nil
local function pasek(ekran, x, y, a, b, od, za, sz, f, k, j) local X, Y = ekran(x, y) a, b = a * .7071, b * .7071 O.pasmo(X, Y, a + b, a - b, od, za, sz, f, k, j) end
function L.podloga(ekran)
	if not widz then return end
	if not cSZ then cSZ, cPA, cZL, cBJ = O.c(SZ), O.c(PAP), O.c(ZB), O.c(SZJ) end
	for _, q in st_ do if q.od and (q.l[1].x - widz.x) ^ 2 + (q.l[1].y - widz.y) ^ 2 < 1500 then for _, o in q.od do
		if q.t < UPR then pasek(ekran, o[1], o[2], o[3], o[4], 0, o[5], .3, q.t / UPR * .9, cBJ, cBJ)
		elseif q.t < UPR + SWI then pasek(ekran, o[1], o[2], o[3], o[4], 0, o[5], .5 + sin(q.t * 14) * .06, 1, cSZ, cPA)
		else pasek(ekran, o[1], o[2], o[3], o[4], 0, o[5], .12, 0, cSZ, cSZ) end
	end end end
	for _, w in G_.wrogowie do if w.hp > 0 and (w.x - widz.x) ^ 2 + (w.y - widz.y) ^ 2 < 900 then
		if w.typ == "p4piach" and w.stan == "p4kupka" then local X, Y = ekran(w.x, w.y) O.krag(X, Y, 1.7, floor(w.t * 5) % 2 * .8, cZL) -- tu trzeba stanąć
		elseif w.typ == "p4skarab" and w.stan == "p4pali" then
			-- promień od soczewki do plamy, którą prowadzi
			local s = nil for _, p in Be_.strefy do if p.kto == w then s = p end end
			if s then local a, b = s.x - w.x, s.y - w.y local d = max(.1, sqrt(a * a + b * b)) pasek(ekran, w.x, w.y, a / d, b / d, .8, d, .22, 1, cSZ, cPA) end
		end
	end end
	Su.podloga(ekran)
end
-- w powietrzu błyska szklany pył, pod ziemią mosiężny
local function pylek(f) local o = R.model(45, 1) local q, k = ({ .8, 1.4, 2.2, 1.4 })[f % 4 + 1], f > 3 and ZB or SZJ o:m(0, 0, 0, .7, .7, q * 1.6, k) o:m(0, 0, q * .8 - .35, q * 1.5, .7, .7, k) return R.duszek(o, { prog = .95 }) end
function L.duszki(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 8 + .5), floor(widz.y / 8 + .5)
	local pod = widz.x > 35 and widz.y < -15 and 4 or 0
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19
		local t = czas * (.18 + h * .01) + h local f = floor(czas * 4 + h) % 8
		if f < 4 then dodaj(duszek("p4pyl" .. f + pod, pylek, f + pod), { x = a * 8 + sin(t) * 2.4 + h % 5 - 2, y = b * 8 + cos(t * .7) * 2.4 + h % 3 }, 1.2 + (t * 1.3) % 3) end
	end end
	Su.duszki(dodaj, duszek, czas)
end

-- ---------- losowa mapa poziomów 1 i 2 (trzeci poziom ma stałą planszę UkladPus4) ----------
L.LOSUJ = { gr = { r = 5, p = 3, b = 3, o = 3, s = 3, e = 3, f = 3, g = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 0 }
-- ulice z mozaiki, place z gwiazdą pośrodku, pod murami nawiany piach
L.KRAJ = {
	rozstaw = 4.1, prog = 4.2,
	zie = function(x, y, q)
		if q.r then return q.k == 1 and "p4noc" or "p4nocc", 0 end
		if q.sz < 1.7 then return q.k == 1 and "p4moz" or "p4mozc", 1 end
		if q.sz < 2.5 and (floor(x) + floor(y)) % 3 == 0 then return "p4mozj", 1 end
		if q.rd then
			local r = q.rd
			if r < 1.6 or r > 4.4 and r < 5.4 then return "p4mozj", 1 elseif r < 4.4 or r > 10.6 and r < 11.8 then return "p4mozc", 1 end
		end
		if q.dw < 2.2 and q.s > -.1 then return "p4wydc", 0 end
		if q.s > .66 and q.k == 1 then return "p4nocj", 0 end
		return q.k == 1 and "p4noc" or "p4nocc", 0
	end,
	spod = function(_, _, q) return q.k == 1 and "p4spod" or "p4spodc" end,
	sciany = { { "lampa", 14, 12 }, { "dzban", 12, 7 }, { "iglice", 9, 9 }, { "banki", 5, 14 } },
	luz = { { "odlamki", 26, 3 }, { "zylka", 22, 4 }, { "kolo", 5, 12 } },
	jezioro = {},
	arena = { mur = { { "kolumna", 6 }, { "lampa", 4 } } },
	duza = { tyl = { "palac" }, mur = { { "kolumna", 4 }, { "lampa", 2 } } },
	tematy = {
		{ tyl = { "wieza" }, mur = { { "klepsydra", 2 }, { "lampa", 1 } } },
		{ mur = { { "stragan", 2 }, { "dzban", 3 } } },
		{ mur = { { "sad", 4 }, { "fontanna", 1 } } },
	},
}

-- ---------- sułtan, rzeczy krainy, głosy i okolica ----------
L.BOSS, L.WEJ = "p4sultan", "always on time, never on yours"
L.RADA = "Watch his shadow, not his arms. At noon hide behind a column. When the gong rings, remember the hours."
for k, t in Su.T do L.T[k] = t end
for k, f in Su.POC do L.POC[k] = f end
for k, q in Su.SCENKI do L.SCENKI[k] = q end
L.SMIERC = Su.SMIERC
for _, s in Su.STANY do table.insert(L.STANY, s) end
for k, q in Rz do L[k] = q end -- skrzynie, krata, murek, rupiecie, schowki, kot z zadaniem
L.OTOCZ = require(script.Parent.Pus4o)
L.GLOSY = require(script.Parent.Pus4g)
return L
