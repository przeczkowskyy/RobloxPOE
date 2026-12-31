--!native
--!optimize 2
-- Oaza miraży: wygląd mieszkańców (0,1 klocka, przód patrzy na -y). Zachowanie i ataki są w Pus2.luau, wielki dżin w Pus2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP, ZL, ZC, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.blysk
local function owal(o, x, y, z, w, d, h, c) o:m(x, y, z, w, d * .52, h, c) o:m(x, y, z, w * .56, d, h, c) o:m(x, y, z, w * .84, d * .84, h, c) end
M.owal = owal
local function gwiazdki(o, f, z, r) for i = 0, 2 do local a = i * 2.1 + f * .6 o:m(cos(a) * r, sin(a) * r, z + i % 2 * 1.2, 1.4, 1.4, 1.4, i % 2 == 0 and ZL or BL) end end
M.gwiazdki = gwiazdki

-- ---------- flaming szermierz: stoi 4, idzie 8 (skacze na jednej nodze), salut 2, zamach 1, cios 2, hop 1, wbity 2 ----------
function M.flam(rot, an, f)
	local o = R.model(rot, 1.42)
	local A, J, C, N = PAL.p2flam, PAL.p2flamj, PAL.p2flamc, PAL.pindygo
	local bob, prz, s1, s2, s3, skr, noga2 = 0, 0, 44, -66, 14, 0, 0 -- pochylenie tułowia, trzech odcinków szyi, skrzydeł i wolnej nogi
	local z0, ng = 12, 0
	if an == "stoi" then bob = ({ 0, .3, .7, .3 })[f + 1] s2 = -66 + bob * 6
	elseif an == "idzie" then local q = f / 8 * 2 * pi bob = max(0, sin(q)) * 3.4 prz = 8 - cos(q) * 6 skr = max(0, sin(q)) * 34 s1, s2 = 50, -58 - sin(q) * 10
	elseif an == "salut" then prz, s1, s2, s3 = -8, 14, -10, 0 bob = f * .4 skr = 12
	elseif an == "zamach" then prz, s1, s2, s3, bob = -16, 20, -76, 40, -1.6 skr = 20 noga2 = 20
	elseif an == "cios" then prz, s1, s2, s3 = 30, 54, 4, 2 ng, noga2, skr, bob = -26, 74, 62, -1 if f == 1 then s1 = 50 end
	elseif an == "hop" then prz, s1, s2, s3, bob = -20, 30, -60, 10, 4 skr = 70 noga2 = -30
	else prz, s1, s2, s3, bob = 46, 48, 20, 0, -1 skr = f == 0 and 74 or 30 noga2 = 60 + f * 16 end
	local lot = bob > 1.2 and bob or 0
	-- noga, na której stoi, i druga podwinięta
	local n = o:at(0, .1, (z0 + bob) * .1, 0, 1, ng)
	n:m(0, 0, -z0 - bob + lot, 1.1, 1.1, z0 + bob - lot, C) n:m(0, 0, -6.4, 1.8, 1.8, 1.6, A) n:m(0, -1.6, -z0 - bob + lot, 3.4, 3.8, .8, C) n:m(0, .8, -z0 - bob + lot, 1, 1.6, .8, C)
	local b = o:at(0, .1, (z0 + bob) * .1, 0, 1, prz)
	local k = b:at(.16, .16, .06, 0, 1, noga2 - 40) k:m(0, 0, -5, 1, 1, 5.4, C) local k2 = k:at(0, 0, -.48, 0, 1, noga2 > 50 and 14 or 96) k2:m(0, 0, -5, .9, .9, 5, C) k2:m(0, -.8, -5.4, 2.4, 2.6, .7, C)
	-- tułów jak jajko, krótki ogon, peleryna muszkietera
	owal(b, 0, 0, -.6, 6.4, 8, 1.4, C) owal(b, 0, 0, .6, 8, 10.4, 4.4, A) owal(b, 0, .2, 4.8, 6, 8, 1.4, J) b:m(0, 6, 2.6, 4, 3.4, 2, A) b:m(0, 7.4, 3.2, 2.4, 2, 1.4, J)
	for q = -1, 1, 2 do
		local s = b:at(q * .38, -.1, .36, 0, 1, skr * .4, q * skr) s:m(q * .5, 1, -1.6, 1.2, 7, 3.8, A) s:m(q * .8, 2.4, -1.4, 1, 5.4, 2.4, J) s:m(q * .7, 4.6, -.8, 1.2, 3, 1.8, INK)
	end
	local pl = b:at(0, -.2, .56, 0, 1, skr > 40 and 20 or 0) pl:m(0, 2.2, 0, 7, 6.6, .9, N) pl:m(0, 6, -2.4, 7.6, 1, 3.2, N) pl:m(0, 6.6, -3, 7.8, .7, 1, ZL) pl:m(0, 1.4, .8, 1.4, 3.6, .3, ZL) pl:m(0, 1.4, .9, 3.6, 1.2, .3, ZL)
	-- szyja w kształcie S, biały kołnierz, głowa z dziobem w gardzie szpady
	local a = b:at(0, -.42, .3, 0, 1, s1) a:m(0, 0, -1, 2.8, 2.8, 5.6, A) owal(a, 0, 0, -.4, 5.4, 5.4, 1, PAP) owal(a, 0, 0, .5, 4.4, 4.4, .8, PAP)
	local c = a:at(0, 0, .42, 0, 1, s2) c:m(0, 0, -.6, 2.5, 2.5, 5.6, A)
	local e = c:at(0, 0, .46, 0, 1, s3) e:m(0, 0, -.5, 2.4, 2.4, 3.6, A)
	local suma = prz + s1 + s2 + s3
	local h = e:at(0, 0, .28, 0, 1, (an == "salut" and -64 or an == "wbity" and 74 or an == "cios" and 4 or 12) - suma)
	h:m(0, -.4, -.4, 3.8, 4.8, 3.8, A) h:m(0, .4, 3, 3, 3.2, .8, J)
	for q = -1, 1, 2 do h:m(q * 1.9, -1.2, 1.2, .5, 1.7, 1.7, PAP) h:m(q * 2.1, -1.5, 1.4, .4, .8, 1.2, INK) h:m(q * 1.9, -1.1, 2.8, .7, 2.2, .5, C) end
	h:m(0, -3.4, .2, 2.2, 1.8, 2, PAL.krem) h:m(0, -4.5, -.7, 4.6, .8, 3.8, ZC) h:m(0, -4.6, -.1, 3.2, .9, 2.6, ZL) h:m(0, -8.4, .5, 1.3, 7.6, 1.3, PAL.stalj) h:m(0, -13, .6, .8, 3, .9, INK)
	-- kapelusz z piórem
	h:m(0, .4, 3.6, 7.4, 6.2, .8, N) h:m(0, .5, 4.2, 4.2, 4, 2, N) h:m(0, .5, 4.3, 4.4, 4.2, .7, ZL) local p = h:at(.22, .1, .46, 20, 1, -34 - (f % 2) * 8, 26) p:m(0, 0, 0, 1.1, 1.6, 4.6, PAP) p:m(0, .8, 3.6, 1, 2.4, 1.4, PAP)
	if an == "wbity" then gwiazdki(o:at(0, -1.2, 0), f, 7, 4) end
	return R.duszek(o, { prog = .45 })
end

-- ---------- wielbłąd z gumą balonową: stoi 4 (żuje), idzie 8, dmucha 4 (balon rośnie), pluje 2 ----------
function M.wielb(rot, an, f)
	local o = R.model(rot, 1.5)
	local A, C, J, G = PAL.p2wiel, PAL.p2wielc, PAL.skoraj, PAL.p2gum
	local fa = f / 8 * 2 * pi
	local bob, gl, zuj, bal = 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] zuj = ({ -.9, 0, .9, 0 })[f + 1] elseif an == "idzie" then bob = abs(sin(fa)) * .7 gl = sin(fa * 2) * 4 zuj = sin(fa) * .8
	elseif an == "dmucha" then gl = -10 - f * 3 bal = f + 1 else gl = f == 0 and 30 or 16 end
	for q = -1, 1, 2 do for p = -1, 1, 2 do
		local r = an == "idzie" and sin(fa + (q * p > 0 and 0 or pi)) or 0
		local n = o:at(q * .3, p * .44, 1.02 + bob * .1, 0, 1, r * 22) n:m(0, 0, -5.4, 2.5, 2.8, 6, A) n:m(0, 0, -6, 2.9, 3, 1.4, C) n:m(0, 0, -10, 2, 2.2, 4.4, A) n:m(0, -.4, -10.2 - (r == 0 and bob or 0), 3.2, 3.8, 1.3, C)
	end end
	local b = o:at(0, 0, (9.4 + bob) * .1)
	owal(b, 0, .2, 0, 8.6, 14, 1.6, C) owal(b, 0, .2, 1.4, 9.6, 15.4, 5, A) owal(b, 0, .2, 6, 7.6, 13, 1.4, A)
	-- dwa garby, między nimi siodło z frędzlami i sakwy
	for _, y in { 4.4, -3.6 } do owal(b, 0, y, 7, 5.8, 5.4, 2.4, A) owal(b, 0, y, 9.2, 4.2, 4, 1.6, A) owal(b, 0, y, 10.6, 2.6, 2.4, .9, C) end
	b:m(0, .4, 5.4, 10.4, 5, 2.4, PAL.ppurpura) b:m(0, .4, 7.7, 7.6, 4.4, .7, PAL.ppurpura) b:m(0, .4, 8.3, 4.6, 3, 1, PAL.czer)
	for q = -1, 1, 2 do b:m(q * 5.2, .4, 1.4, .8, 4.8, 4.6, PAL.ppurpura) b:m(q * 5.5, .4, 3, .5, 2, 1.8, ZL) for i = -1, 1 do b:m(q * 5.3, .4 + i * 1.7, .3, .6, .7, 1.3, ZL) end end
	b:m(0, 8, 3, 1.2, 1, 3.6, C) b:m(0, 8.4, 1.6, 1.8, 1.4, 1.8, C)
	-- szyja, łeb z ciężkimi powiekami i miną pełną wyższości
	local s = b:at(0, -.68, .3, 0, 1, 40 + gl * .3) s:m(0, 0, -1, 4, 4.4, 6, A) s:m(0, -2, 0, 3, .8, 4.6, C)
	local s2 = s:at(0, 0, .46, 0, 1, -46) s2:m(0, 0, -1, 3.6, 3.8, 7, A) s2:m(0, 0, 1, 4, 4.2, 1, PAL.pturkus) s2:m(0, -2.2, .2, 1.6, .7, 1.8, ZL)
	local h = s2:at(0, -.06, .52, 0, 1, 6 + gl * .8)
	h:m(0, -.6, 0, 4.4, 5, 4.2, A) h:m(0, -4.4, -.2, 3.8, 4, 3.2, A) h:m(0, -5, -.4, 4.2, 3.4, 1.8, J)
	h:m(zuj, -4.6, -1.4, 3.4, 3.8, 1.3, J) h:m(zuj * .5, -6.7, .3, 3, .3, .5, INK) for q = -1, 1, 2 do h:m(q * .9, -6.6, 2, .7, .4, .6, INK) end
	for q = -1, 1, 2 do
		h:m(q * 2.2, -1.6, 2, .6, 2, 1.8, PAP) h:m(q * 2.4, -1.9, 2, .5, 1, 1, INK) h:m(q * 2.3, -1.6, 2.9, .9, 2.4, 1, C) h:m(q * 2.4, -2.8, 2.8, .8, .6, .4, INK)
		h:at(q * .2, .16, .36, 0, 1, 14, q * 24):m(0, 0, 0, 1.3, .9, 2.2, C)
	end
	h:m(0, .6, 4, 3, 2.8, 1.1, C) h:m(0, -.4, 4.4, 1.6, 1.6, 1, C)
	if bal > 0 then
		local r = ({ 2.6, 4.8, 7, 9.4 })[bal] local g = h:at(0, -.7 - r * .055, .06, 0, 1, -gl * 1.1)
		for i = 0, 6 do local q = (i + .5) / 7 * 2 - 1 local v = math.sqrt(1 - q * q) * r * 1.16 for _, p in { { 1, .42 }, { .42, 1 }, { .92, .7 }, { .7, .92 } } do g:m(0, 0, (i / 7 - .5) * r * 1.16, v * p[1], v * p[2], r * 1.16 / 7 + .1, i < 2 and PAL.p2flamc or i > 4 and PAL.p2flamj or G) end end g:m(-r * .24, -r * .5, r * .12, r * .16, .6, r * .24, PAP)
	elseif an == "pluje" then h:m(0, -6.8, -.6, 2.2, .6, 1.8, INK) owal(h, 0, -7.4, -.2, 1.6, 1.4, 1.2, G)
	elseif zuj ~= 0 then owal(h, zuj > 0 and 2 or -2, -4.6, 0, 1.4, 2, 1.6, J) end
	return R.duszek(o, { prog = .5 })
end
-- balon z gumy: leci powoli i drga; f = 0..7
function M.balon(f)
	local o = R.model(0, 1) local a = sin(f / 8 * 2 * pi)
	local w, h = 21 + a * 1.6, 20 - a * 1.6
	for i = 0, 8 do
		local q = (i + .5) / 9 * 2 - 1 local r = math.sqrt(1 - q * q) * w local k = i < 2 and PAL.p2flamc or i > 6 and PAL.p2flamj or PAL.p2gum
		for _, v in { { 1, .42 }, { .42, 1 }, { .92, .7 }, { .7, .92 } } do o:m(0, 0, 2 + i * h / 9, r * v[1], r * v[2], h / 9 + .1, k) end
	end
	o:m(w * .2, -w * .42, h * .55, 2.6, 2.6, 4.6, PAP) o:m(w * .16, -w * .34, h * .78, 2, 2, 1.8, PAP) o:m(0, 0, .8, 2, 2, 1.4, PAL.p2flamc)
	return R.duszek(o, { prog = .9 })
end

-- ---------- krab w kokosie: stoi 4, idzie 6, bierze 2 (kokos nad głową), rzuca 2 ----------
function M.krab(rot, an, f)
	local o = R.model(rot, 1.4)
	local A, C, J, K, KC = PAL.czer, PAL.czerc, PAL.czerj, PAL.pien, PAL.buryp
	local fa = f / 6 * 2 * pi
	local bob, kl, prz = 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] kl = ({ 0, 1, 2, 1 })[f + 1] elseif an == "idzie" then bob = abs(sin(fa)) * .8 kl = sin(fa) * 3 elseif an == "bierze" then prz = -8 bob = f * .6 else prz = f == 0 and 24 or 12 end
	for q = -1, 1, 2 do for i = 0, 2 do
		local r = an == "idzie" and sin(fa + i * 2.1 + (q > 0 and 0 or pi)) * 1.4 or 0
		local n = o:at(q * .34, -.2 + i * .28, .26 + bob * .1, 0, 1, 0, q * -20) n:m(q * 2.2, r * .5, 0, 4.4, 1.3, 1.3, A) o:m(q * (7.8 + i % 2), -2.4 + i * 3 + r, max(0, r) * .8, 1.3, 1.3, 3.4 + bob, C)
	end end
	local b = o:at(0, 0, (2 + bob) * .1, 0, 1, prz)
	owal(b, 0, -1, 0, 9, 8, 3, A) b:m(0, -4.8, 1, 5, .8, 1.6, J)
	-- skorupa z kokosa: włochata kopuła z trzema dołkami i wyszczerbionym, białym brzegiem
	owal(b, 0, .8, 2.6, 10.6, 10, 1, PAP) owal(b, 0, .8, 3.4, 11.4, 10.8, 4, K) owal(b, 0, .8, 7.2, 9.4, 9, 2, K) owal(b, 0, .8, 9, 6.4, 6, 1, KC)
	for _, q in { { 5.4, -1, 4.6 }, { -5.4, 2, 5.2 }, { 2.4, -4.6, 5.4 }, { -3, -4.4, 4.4 }, { 5.2, 3, 6 } } do b:m(q[1], q[2], q[3], abs(q[1]) > 5 and .6 or 1.8, abs(q[1]) > 5 and 1.8 or .6, .7, KC) end
	for i = 0, 2 do local a = i * 2.1 + .5 b:m(cos(a) * 1.8, .8 + sin(a) * 1.8, 9.8, 1.2, 1.2, .4, INK) end
	-- oczy na słupkach
	for q = -1, 1, 2 do local s = b:at(q * .22, -.54, .2, 0, 1, 14, q * 12) s:m(0, 0, 0, 1.1, 1.1, 6, C) s:m(0, -.2, 5.4, 2.9, 2.6, 2.8, PAP) s:m(-q * .2, -1.6, 5.8, 1.3, .4, 1.6, INK) s:m(0, 0, 7.9, 3.2, 2.8, .8, A) end
	-- szczypce
	for q = -1, 1, 2 do
		local gora = an == "bierze" or an == "rzuca" and f == 0
		local r = b:at(q * .46, -.4, .2, q * (gora and 10 or 24), 1, gora and (an == "rzuca" and 30 or -22) or -58 + (q > 0 and kl or -kl) * 3, gora and q * 16 or 0)
		r:m(0, 0, 0, 1.8, 1.8, gora and 9 or 4.4, A) local s = r:at(0, 0, gora and .88 or .4, 0, 1, gora and 0 or 30) s:m(0, 0, 0, 4.4, 3.4, 3.6, A) s:m(-q * 1.5, 0, 3.4, 1.5, 2.6, 2.8, A) s:m(q * 1.3, 0, 3.2, 1.7, 2.8, 3.6, A) s:m(-q * 1.2, 0, 5.6, 1.1, 1.8, 1, J) s:m(q * 1, 0, 6.4, 1.2, 1.8, 1, J)
	end
	if an == "bierze" then owal(b, 0, -2.4, 13.6 + f, 7, 7, 5.4, K) owal(b, 0, -2.4, 14.6 + f, 7.6, 7.6, 3.2, K) b:m(1.4, -6.2, 16.2 + f, 1, .4, 1, INK) b:m(-1.4, -6.2, 16.2 + f, 1, .4, 1, INK) b:m(0, -6.2, 14.6 + f, 1.2, .4, 1.2, INK) end
	return R.duszek(o, { prog = .45, hatch = true })
end
-- lecący kokos z miną: f = 0..7 (obraca się)
function M.kokos(f)
	local o = R.model(20, 1.25) local s = o:at(0, 0, .34, 0, 1, -f * 45)
	owal(s, 0, 0, -3, 5.4, 5.4, 6, PAL.pien) owal(s, 0, 0, -2, 7, 7, 4, PAL.pien) for _, q in { { -1.3, .6 }, { 1.3, .6 }, { 0, -1.4 } } do s:m(q[1], -3.5, q[2], 1.1, .5, 1.1, INK) end for i = 0, 3 do s:m(-2.4 + i * 1.6, 3.2, -1.6 + i % 2 * 2, .8, .8, 1.2, PAL.buryp) end s:m(0, 0, 2.8, 2, 2, .7, PAL.buryp)
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- fenek, który ściemnia: stoi 4, idzie 8, czaruje 2, kuca 1, skok 2, smieje 2; kop = kopia: taka sama, tylko bez cienia ----------
function M.fenek(rot, an, f, kop)
	local o = R.model(rot, 1.42)
	local A, C, J, V = PAL.p2fen, PAL.p2fenc, PAP, PAL.pgrimj
	local fa = f / 8 * 2 * pi
	local bob, prz, usz, og, dz = 0, 0, 0, 0, 1
	if an == "stoi" then bob, og = ({ 0, .2, .5, .2 })[f + 1], ({ -14, 0, 14, 0 })[f + 1] usz = f == 2 and 8 or 0 elseif an == "idzie" then bob, og, prz, usz = abs(sin(fa)) * 1.2, sin(fa) * 20, 10, -14
	elseif an == "czaruje" then prz, usz, og, bob = -14, 6, 20 - f * 40, f * .5 elseif an == "kuca" then bob, prz, usz, og = -1.6, 16, -30, 10 elseif an == "skok" then prz, usz, og = f == 0 and -20 or 20, -34, 0 else bob, prz, usz, og = f * .9, -10, 10, 16 - f * 32 end
	local lot = an == "skok"
	for q = -1, 1, 2 do local r = an == "idzie" and sin(fa + (q > 0 and 0 or pi)) or 0
		if lot then local n = o:at(q * .22, .14, .36, 0, 1, f == 0 and -50 or 40) n:m(0, 0, -4, 1.9, 2.2, 4, C) n:m(0, -.6, -4.6, 2.3, 3, 1.1, INK) else o:m(q * 2.1, 1 - r * 2, max(0, r) * 1.6, 1.9, 2.2, 4, C) o:m(q * 2.1, .4 - r * 2, max(0, r) * 1.6, 2.3, 3, 1.1, INK) end end
	local b = o:at(0, 0, (3.6 + bob) * .1, 0, 1, prz)
	owal(b, 0, 0, 0, 6.6, 5.4, 6, A) b:m(0, -2.6, .6, 3.8, .8, 4.6, J)
	-- pelerynka iluzjonisty ze złotą klamrą
	b:m(0, 1.6, .4, 8, 3.6, 5.6, V) b:m(0, 3, -.6, 9, 1.4, 4.4, V) owal(b, 0, .2, 5.2, 7.6, 6.4, 1.2, V) b:m(0, -3, 4.8, 1.8, .7, 1.8, ZL)
	-- kita
	local t = b:at(0, .36, .1, og, 1, -58) t:m(0, 0, 0, 2.2, 2.2, 3, C) t:m(0, 0, 2.6, 4.2, 4, 4, A) t:m(0, 0, 6.2, 3, 3, 2, A) t:m(0, 0, 8, 1.8, 1.8, 1.4, INK)
	for q = -1, 1, 2 do local a = an == "czaruje" and b:at(q * .34, -.1, .44, 0, 1, -130, q * (18 + f * 14)) or b:at(q * .36, -.14, .42, 0, 1, lot and -80 or -16, q * 6) a:m(0, 0, -4.2, 1.7, 1.7, 4.6, A) a:m(0, 0, -5, 2.1, 2.1, 1.2, INK) if an == "czaruje" then a:m(0, 0, -7.4, 1.6, 1.6, 1.6, f == 0 and BL or PAL.pgrimb) a:m(q * 1.6, 0, -9, 1, 1, 1, ZL) end end
	-- łeb: uszy większe od głowy
	local h = b:at(0, -.06, .62, 0, 1, -prz * .7)
	h:m(0, 0, 0, 7.4, 5.8, 5.2, A) h:m(0, -.2, 5, 5.6, 4.6, .8, A) h:m(0, -3.4, .3, 4.4, 1.6, 2.4, J) h:m(0, -4.6, .5, 2.4, 1.6, 1.6, J) h:m(0, -5.5, 1.4, 1.2, .5, 1, INK)
	for q = -1, 1, 2 do
		h:m(q * 3.1, -2.8, .4, 1.8, 1.2, 2.2, J) if an == "smieje" then h:m(q * 2, -3.1, 3, 1.9, .4, .6, INK) else h:m(q * 2, -3, 2.3, 1.7, .4, 2, INK) h:m(q * 1.7, -3.2, 3.4, .6, .3, .7, PAP) end
		local u = h:at(q * .27, .02, .46, q * -8, 1, -usz, q * (26 + usz * .4)) u:m(0, 0, 0, 3.8, 1.5, 3.6, A) u:m(0, 0, 3.4, 4.4, 1.4, 3.4, A) u:m(0, 0, 6.6, 3, 1.3, 2.2, A) u:m(0, 0, 8.6, 1.5, 1.2, 1.4, C) u:m(0, -.7, 1.2, 2.2, .5, 6, PAL.roz)
	end
	if an == "smieje" then h:m(0, -4.4, -.8, 3.2, 1.4, 1.3, INK) else h:m(0, -4.7, .1, 2, .4, .5, INK) end
	return R.duszek(o, { prog = .45, cien = not kop })
end

-- ---------- zaklinacz sznurów: stoi 4, idzie 4 (leci na poduszce), gra 4 ----------
function M.zakl(rot, an, f)
	local o = R.model(rot, 1.5)
	local A, C, J = PAL.bury, PAL.buryp, PAL.buryb
	local bob, bok = ({ 0, .5, 1, .5 })[f + 1], 0
	if an == "gra" then bok = ({ -9, 0, 9, 0 })[f + 1] elseif an == "idzie" then bob += 1.4 end
	local z = 1.4 + bob + (an == "idzie" and 1 or 0)
	-- latająca poduszka z frędzlami
	local p = o:at(0, 0, z * .1, 0, 1, an == "idzie" and 9 or 0) owal(p, 0, 0, 0, 13, 12, 1.2, PAL.ppurpura) owal(p, 0, 0, 1, 14, 13, 1.4, PAL.ppurpura) owal(p, 0, 0, 2.2, 12, 11, .8, PAL.p2lotos) for i = 0, 3 do local a = i * pi / 2 + pi / 4 p:m(cos(a) * 7.2, sin(a) * 6.8, -.6, 1.4, 1.4, 1.8, ZL) end
	-- skrzyżowane nogi w bufiastych spodniach
	for q = -1, 1, 2 do p:m(q * 3.4, -1.6, 2.8, 5, 4.4, 2.8, PAL.pturkus) p:m(q * 1.4, -4.2, 2.8, 3.6, 2.4, 1.8, PAL.pturkusj) p:m(q * -1.6, -5.2, 2.9, 2.4, 1.6, 1.2, C) end
	local b = p:at(0, .06, .46, 0, 1, an == "gra" and 6 or 0, bok) owal(b, 0, 0, 0, 7.4, 6, 6.4, A) b:m(0, -2.7, .4, 4.2, 1, 5.6, J) for q = -1, 1, 2 do b:m(q * 3, -.6, .6, 2.2, 6, 5.8, PAL.ppurpura) b:m(q * 2, -3.4, .8, .5, .6, 5.4, ZL) end
	b:m(0, 4, .4, 2.4, 3, 2, C) local og = b:at(0, .5, .1, 0, 1, -40) og:m(0, 0, 0, 1.9, 1.9, 5.4, A) og:m(0, 0, 5, 1.4, 1.4, 2, C)
	-- chytra mordka, wąsik i turban
	local h = b:at(0, -.04, .66, 0, 1, an == "gra" and 10 or 0, -bok * .5)
	h:m(0, 0, 0, 5.6, 5, 4, A) h:m(0, -3.4, .2, 3.4, 3, 2.4, J) h:m(0, -5, 1.4, 1.4, .8, 1, INK) for q = -1, 1, 2 do h:m(q * 1.8, -2.7, 2, 1.3, .4, an == "gra" and .5 or 1.2, INK) h:m(q * 2.2, -4, .3, 2.4, .5, .6, C) h:m(q * 3.2, .8, 1.6, 1.2, 1.8, 1.8, C) end h:m(0, -1.6, 2.2, 5.7, 2, .7, C)
	owal(h, 0, .2, 3.6, 7.6, 7, 1.8, PAP) owal(h, 0, .2, 5.2, 6.6, 6, 1.8, PAP) owal(h, 0, .2, 6.8, 4, 4, 1.2, PAL.ppiasekj) h:m(1.2, -3.2, 3.8, 5, .6, 1, PAL.ppiasekj) h:m(0, -3.6, 4.6, 1.9, .7, 1.9, PAL.czer) h:m(0, -3.8, 5, .8, .5, .8, PAL.roz) h:m(0, -3.4, 6.4, .8, .8, 2.8, PAL.pturkusj)
	-- flet z tykwą
	local r = an == "gra" and h:at(0, -.46, .1, 0, 1, -62 + bok * .4) or b:at(.2, -.44, .2, 0, 1, -100, -50)
	r:m(0, 0, -1, 1.2, 1.2, 9, PAL.wieko) owal(r, 0, 0, 1.4, 3, 3, 2.6, PAL.ppalma) for i = 0, 2 do r:m(0, -.7, 4.6 + i * 1.3, .6, .4, .6, INK) end r:m(0, 0, 7.4, 2, 2, 1, ZL)
	for q = -1, 1, 2 do local a = b:at(q * .36, -.1, .5, q * (an == "gra" and -16 or 8), 1, an == "gra" and -74 or -30) a:m(0, 0, -4.4, 1.9, 1.9, 5, A) a:m(0, 0, -5.2, 2.2, 2.2, 1.4, C) end
	return R.duszek(o, { prog = .45 })
end
-- kosz, z którego wstaje lina jak kobra: f 0..3 = wysuwa się i kołysze, 4..6 = pada przed siebie w stronę rot
function M.kosz(rot, f)
	local o = R.model(rot, 1.35)
	owal(o, 0, 0, 0, 8.4, 8.4, 4.8, PAL.skoraj) owal(o, 0, 0, 1.4, 9, 9, 1, PAL.pterak) owal(o, 0, 0, 3.8, 9.2, 9.2, 1, PAL.karton) owal(o, 0, 0, 4.7, 6.6, 6.6, .3, INK)
	local n, p, w = ({ 3, 6, 9, 9, 9, 9, 9 })[f + 1], ({ 0, -4, -7, -12, 12, 58, 84 })[f + 1], ({ 0, 10, -10, 8, 0, 0, 0 })[f + 1]
	local s = o:at(0, 0, .3, 0, 1, p)
	for i = 0, n - 1 do
		s:m(0, 0, 0, 2.3, 2.3, 2.9, i % 2 == 0 and PAL.skoraj or PAL.kartonc) s:m(0, -.1, .8, 2.5, 2.5, .7, PAL.wieko)
		s = s:at(0, 0, .28, 0, 1, f < 4 and (i < n / 2 and -3 or 5) or f == 4 and 8 or f == 5 and 5 or .6, w * (i % 2 == 0 and 1 or -1) * .8)
	end
	-- węzeł jak głowa kobry z dwoma guzikami zamiast oczu
	owal(s, 0, 0, 0, 5.4, 3, 3.4, PAL.skoraj) s:m(0, -.2, .8, 6, 1.6, 1.6, PAL.kartonc) for q = -1, 1, 2 do s:m(q * 1.3, -1.6, 1.4, 1, .5, 1, PAL.czer) end for i = -1, 1 do s:m(i * 1.1, 0, 3.2, .6, .9, 2, PAL.karton) end
	return R.duszek(o, { prog = .45 })
end

-- ---------- hipopotam w kole: stoi 4, idzie 8, celuje 2 (przebiera nogami), slizg 4 (kręci się), leb 2 (leży, gwiazdki) ----------
function M.hipo(rot, an, f)
	local o = R.model(rot, 1.62)
	local A, C, J = PAL.p2hip, PAL.p2hipc, PAL.szaryj
	local fa = f / 8 * 2 * pi
	local bob, prz, bok, pysk = 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then bob, bok = abs(sin(fa)) * .8, sin(fa) * 5 elseif an == "celuje" then prz, bob, pysk = 12, -.6 + f * .5, .5 elseif an == "slizg" then prz, bob, pysk = 4, -2.4, 1 else prz, bob, bok = -8, -2.8, f * 8 - 4 end
	for q = -1, 1, 2 do for p = -1, 1, 2 do
		local r = (an == "idzie" or an == "celuje") and sin((an == "celuje" and f * pi or fa) + (q * p > 0 and 0 or pi)) or 0
		if an == "slizg" or an == "leb" then o:m(q * 6.4, p * 4.6, 1.4, 3.6, 3, 2.4, C) o:m(q * 8.2, p * 4.6, 1.2, 1, 3.2, 2.8, INK) else o:m(q * 3.4, p * 3.6 - r * 1.6, max(0, r), 3.6, 3.8, 4.4, C) o:m(q * 3.4, p * 3.6 - 1.6 - r * 1.6, max(0, r), 3.4, 1, 1.2, PAL.pustka) end
	end end
	local b = o:at(0, 0, (4 + bob) * .1, 0, 1, prz, bok)
	owal(b, 0, .4, 0, 11, 13.6, 2, C) owal(b, 0, .4, 1.6, 12.4, 15, 6, A) owal(b, 0, .4, 7.4, 9.6, 12, 1.6, A)
	b:m(0, 7.9, 4, 1.2, 1.2, 2, C)
	-- dmuchane koło w grochy z głową kaczki
	for i = 0, 13 do local a = i / 14 * 2 * pi local s = b:at(cos(a) * .82, .04 + sin(a) * .9, .26, math.deg(a)) s:m(0, 0, 0, 3.6, 4.6, 3.6, i % 2 == 0 and PAL.p2gum or PAP) s:m(.4, 0, 3.4, 2, 4, .6, i % 2 == 0 and PAL.p2flamj or PAP) end
	-- łeb: wielki pysk, okulary do nurkowania, czapeczka z łapką
	local h = b:at(0, -.7, .42, 0, 1, -prz * .8 - pysk * 6)
	owal(h, 0, 0, 0, 8.4, 7, 5.6, A) h:m(0, -4.6, .4, 9.4, 5.4, 4.2, J) h:m(0, -5, 4.4, 7.6, 4, .8, J) for q = -1, 1, 2 do h:m(q * 2.4, -7.4, 3, 1.4, .5, 1.1, INK) end
	h:at(0, -.2, .06, 0, 1, pysk * 26):m(0, -2.8, -1.8, 8.6, 5, 2.2, C) if pysk > 0 then h:m(0, -4.6, -.4, 7.4, 4, 1.4, PAL.roz) for q = -1, 1, 2 do h:m(q * 2.8, -7, -1, 1.2, 1, 1.8, PAP) end else h:m(0, -7.4, .4, 7, .3, .5, INK) for q = -1, 1, 2 do h:m(q * 2.6, -7.5, -.4, 1.2, .5, 1.4, PAP) end end
	h:m(0, -2.6, 4.6, 7.6, 1.2, 3, PAL.czerc) for q = -1, 1, 2 do h:m(q * 1.9, -3.2, 5, 2.8, .6, 2.2, an == "leb" and PAL.pustka or PAL.oslonaj) h:m(q * 1.7, -3.5, 5.3, 1, .4, an == "leb" and .5 or 1.4, INK) h:m(q * 3.4, 1, 5.4, 1.8, 1.4, 2.2, A) end
	h:m(4.7, .4, 2, 1, 1, 8.6, ZL) h:m(4.7, .4, 10, 1.2, 1.2, 1.2, PAL.czer) -- rurka do nurkowania
	owal(h, 0, .8, 5.4, 6.2, 5.6, 2.2, PAP) h:m(0, .8, 7.4, 2, 2, 1, PAL.czer)
	if an == "leb" then gwiazdki(o:at(0, -.8, 0), f, 16, 6) end
	return R.duszek(o, { prog = .5 })
end

-- ---------- gniazdo: dzban bez dna; otw = 0 zamknięty .. 3 otwarty, tr = drży ----------
function M.dzban(otw, tr)
	local o = R.model(18 + (tr or 0) * 5, 1.9)
	local A, C, J = PAL.pturkus, PAL.p2kafc, PAL.pturkusj
	owal(o, 0, 0, 0, 7, 7, 1.4, C) owal(o, 0, 0, 1.4, 11, 11, 2.6, A) owal(o, 0, 0, 4, 14, 14, 5, A) owal(o, 0, 0, 5, 14.6, 14.6, 1, ZL) owal(o, 0, 0, 7.4, 14.6, 14.6, 1, ZL) owal(o, 0, 0, 9, 11, 11, 1.8, A) owal(o, 0, 0, 10.8, 7, 7, 2.6, C) owal(o, 0, 0, 13.2, 9.4, 9.4, 1.2, ZL)
	-- wymalowana twarz: dzban się szczerzy
	for q = -1, 1, 2 do o:m(q * 2.6, -7.3, 6.2, 1.8, .5, 1, INK) o:m(7.3, q * 2.6, 6.2, .5, 1.8, 1, INK) o:at(q * .9, .1, .9, 0, 1, 0, q * -8):m(0, 0, 0, 1.6, 2, 4.6, C) end
	for i = -1, 1 do o:m(i * 2, -7, 2.8, 1.5, .8, 1.5, PAP) o:m(7, i * 2, 2.8, .8, 1.5, 1.5, PAP) end
	local z = 14.4 + otw * 2.6 local w = o:at(0, .02 * otw, z * .1, 0, 1, otw * -9, otw * 6) owal(w, 0, 0, 0, 9, 9, 1.4, A) owal(w, 0, 0, 1.4, 6, 6, 1.2, J) w:m(0, 0, 2.6, 2, 2, 2, ZL)
	if otw > 0 then owal(o, 0, 0, 14.2, 6.6, 6.6, otw * 1.4, PAL.p2dymj) owal(o, 1, 1, 14.4 + otw, 4.6, 4.6, otw * 1.3, PAL.p2dym) for q = -1, 1, 2 do o:m(3.6, q * 1.4 - .4, 14.6 + otw * .4, .5, 1, 1, BL) o:m(q * 1.4 + .4, -3.6, 14.6 + otw * .4, 1, .5, 1, BL) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- duszek z dzbana: leci 4, bu 2 (puchnie i straszy)
function M.duszek(rot, an, f)
	local o = R.model(rot, 1.15)
	local A, J, C = PAL.p2dymj, PAL.pustka, PAL.p2dym
	local k = an == "bu" and 1.4 + f * .2 or 1
	local x = an == "bu" and 0 or ({ -.8, 0, .8, 0 })[f + 1]
	o:m(x * 1.6, 2.6, 2, 1.8, 1.8, 2, C) o:m(-x, 1.6, 3.6, 3.2, 3, 2.4, C) owal(o, x * .4, .6, 5.6, 5.6 * k, 5 * k, 2.6, A) owal(o, 0, 0, 7.6, 8 * k, 7.4 * k, 6 * k, A) owal(o, 0, 0, 7.6 + 6 * k, 6 * k, 5.4 * k, 1.4, J)
	for q = -1, 1, 2 do o:m(q * 1.8 * k, -3.8 * k, 10.4, 1.7 * k, .5, 2 * k, INK) o:m(q * 1.6 * k, -4 * k, 11.4 * (k > 1 and 1.06 or 1), .6, .4, .7, BL) local a = o:at(q * .42 * k, -.06, .96, 0, 1, an == "bu" and -120 or -40, q * 30) a:m(0, 0, -3.6, 1.8, 1.8, 4, A) a:m(0, 0, -4.4, 2.2, 2.2, 1.4, J) end
	if an == "bu" then o:m(0, -3.9 * k, 7.8, 3.4 * k, .5, 2.2 * k, INK) o:m(0, -4 * k, 7.9, 2 * k, .5, .8, PAL.roz) else o:m(0, -3.8, 8.8, 2, .5, .7, INK) end
	-- mały fez z frędzlem
	local z = 8.6 + 6 * k o:m(.6, .2, z, 4, 4, 2.6, PAL.czer) o:m(.6, .2, z + 2.5, 3.6, 3.6, .3, PAL.czerc) o:m(2.8, .2, z + .8, .6, .6, 2, ZL)
	return R.duszek(o, { prog = .45 })
end
return M
