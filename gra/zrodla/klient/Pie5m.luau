--!native
--!optimize 2
-- Piekło 5: jak wyglądają kocie demony ostatniej bramy (0,1 klocka, przód patrzy na -y). Zachowania są w Pie5.luau, potwory drugiego i trzeciego poziomu w Pie5p2r.luau i Pie5r.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local M = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, kr, tar, kula, oko = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.oko
local CZ, CZJ, CZC, ISK, ROZ, ROZC = PAL.i0law, PAL.i0lawj, PAL.i0lawc, PAL.i0iskr, PAL.i5roz, PAL.i5rozc
local FU, FUC, FUJ, FI, FIC, FIJ = PAL.i5fut, PAL.i5futc, PAL.i5futj, PAL.i5fio, PAL.i5fioc, PAL.i5fioj
local LA, LAC, LAJ, MU, MUC, MUJ, ZL, ZLC = PAL.i5lan, PAL.i5lanc, PAL.i5lanj, PAL.i5mur, PAL.i5murc, PAL.i5murj, PAL.i5zlo, PAL.i5zloc
local ROG, DU, DUJ, DUC, OTC = PAL.i0rog, PAL.i0dusz, PAL.i0duszj, PAL.i0duszc, PAL.i5otch

-- kocia główka: k = futro, kj = pyszczek, kc = cień; op: rogi, me (0 zwykła, 1 paszcza, 2 niewinna mina z gwizdaniem, 3 nieprzytomna), ok = kolor oka, zr = źrenica
local function leb(h, k, kj, kc, op)
	h:m(0, 0, 0, 8, 6.6, 6.2, k) h:m(0, 0, 1, 9, 6, 4.2, k) h:m(0, -3.5, .4, 4.4, .9, 2.4, kj) h:m(0, -4, 2.2, 1.3, .5, .9, op.nos or ROZ)
	for q = -1, 1, 2 do
		local u = h:at(q * .28, .02, .58, 0, 1, -6, q * (op.usz or 12)) u:m(0, 0, 0, 3, 2.2, 1.8, k) u:m(0, 0, 1.7, 1.9, 1.6, 1.4, k) u:m(0, -1.1, .3, 1.6, .4, 1.8, op.nos or ROZ)
		if op.rogi then local r = h:at(q * .12, -.1, .6, 0, 1, 0, q * 20) r:m(0, 0, 0, 1.2, 1.2, 1.4, ROG) r:m(0, 0, 1.3, .8, .8, 1, PAL.i0kosc) end
		if op.me == 3 then for _, a in { 45, -45 } do h:at(q * .2, -.33, .38, 0, 1, 0, a):m(0, 0, -1.2, .7, .5, 2.4, INK) end
		elseif op.me == 2 then h:m(q * 2, -3.2, 3.6, 2, .5, .7, INK) h:m(q * 2, -3.2, 5.3, 2.2, .5, .5, kc)
		else oko(h, q * 2, -3.1, 2.7, 1.9, op.me == 1 and 2.5 or 2, op.ok or ISK, op.zr) h:at(q * .2, -.35, .48, 0, 1, 0, q * -20):m(0, 0, 0, 2.5, .5, .8, kc) end
		for i = 0, 1 do h:m(q * 4.8, -2.6, 1.4 + i * 1.1, 2.4, .3, .3, INK) end
	end
	if op.me == 1 then h:m(0, -3.7, -1.2, 4, 1, 2.3, INK) h:m(0, -4, -1, 2.2, .6, 1, CZJ) for q = -1, 1, 2 do h:m(q * 1.3, -4.1, .4, .7, .5, .9, PAP) end elseif op.me == 2 then h:m(0, -4.2, .5, 1.3, .7, 1.3, INK) else h:m(0, -4, .7, 2.6, .4, .5, INK) h:m(1.3, -4.1, 0, .6, .4, .9, PAP) end
end
M.leb = leb
local function skrzydlo(b, q, kat, k, kc, s) local u = b:at(q * .16, .26, .5, q * 14, s or 1, 0, q * -kat) u:m(q * 2.4, 0, 0, 5, .7, 1, kc) u:m(q * 1.6, 0, -2.4, 2.4, .5, 2.8, k) u:m(q * 3.6, 0, -1.7, 1.8, .5, 2, k) u:m(q * 5, 0, -.8, 1, .7, 2.4, kc) end
local function ogonS(b, x, z, a, k, kc) for i = 0, 4 do b:m(x + sin(a + i * .7) * 1.4 * i * .3, 2.6 + i * 1.1, z + i * i * .34, 1, 1.4, 1, k) end local X, Z = x + sin(a + 3.2) * 1.7, z + 7 b:m(X, 8, Z, 3, .8, 1.2, kc) b:m(X, 8, Z + 1.1, 1.8, .8, 1.2, kc) b:m(X, 8, Z + 2.2, .8, .8, .9, kc) end
local function widly(u, x, y, z, k) u:m(x, y, z, .9, .9, 13, k or LAC) u:m(x, y, z + 12.6, 4.6, .9, .9, LA) for i = -1, 1 do u:m(x + i * 1.9, y, z + 13.4, .8, .8, i == 0 and 3.4 or 2.6, LAJ) end end

-- diablątko. an: stoi 4, idzie 8 (skrada się na palcach), gwizd 2 (stoi niewinnie, widły za plecami), mierzy 1, dzgie 2, smieje 2
function M.kic(rot, an, f)
	local o = R.model(rot, 1.4) local s, bob, prze = 0, 0, 0
	local a = f / 8 * 2 * pi
	if an == "idzie" then s, bob, prze = sin(a), abs(cos(a)) * 1.2, 16 elseif an == "stoi" then bob = f % 2 * .4 elseif an == "gwizd" then prze = -8 bob = f * .5 elseif an == "mierzy" then prze = -20 elseif an == "dzgie" then prze = f == 0 and 30 or 22 elseif an == "smieje" then prze = -14 + f * 8 bob = f end
	for q = -1, 1, 2 do local l = o:at(q * .17, 0, .28, 0, 1, s * q * 44) l:m(0, 0, -2.4, 2, 2, 2.8, CZ) l:m(0, -.6, -2.8, 2.3, 3.2, 1.1, CZC) end
	local b = o:at(0, 0, .24 + bob * .1, 0, 1, prze)
	b:m(0, 0, 0, 5, 4, 4.6, CZ) b:m(0, -1.9, .4, 3, .6, 3.4, ROZ) ogonS(b, 0, .8, an == "smieje" and f * 2 or a, CZ, CZC)
	for q = -1, 1, 2 do skrzydlo(b, q, an == "dzgie" and 50 or an == "gwizd" and -30 or 16 + abs(cos(a)) * 20, CZC, FUC, .8) end
	-- widły: prawa łapa
	local kat = an == "gwizd" and 28 or an == "mierzy" and -60 or an == "dzgie" and -84 or -24
	local r = b:at(-.3, an == "gwizd" and .22 or -.06, .38, 0, 1, kat, an == "gwizd" and -20 or 10) r:m(0, 0, -2.6, 1.7, 1.7, 3, CZ)
	if an == "gwizd" then widly(r:at(0, .1, -.3, 0, .84, -28), 0, 0, -4) else widly(r:at(0, -.04, -.24, 0, .84, an == "idzie" and 30 or an == "stoi" and 24 or 180 - (an == "smieje" and 150 or 0)), 0, 0, an == "dzgie" and -3 or -6) end
	local l = b:at(.3, -.06, .38, 0, 1, an == "smieje" and -70 or an == "gwizd" and 16 or -s * 40 - 14, -14) l:m(0, 0, -2.8, 1.7, 1.7, 3, CZ) if an == "smieje" then l:m(-1, -.8, -3, 1.6, 1.2, 1.2, ROZ) end
	leb(b:at(0, -.04, .46, 0, .92, -prze * .8, an == "smieje" and f * 12 - 6 or 0), CZ, ROZ, CZC, { rogi = true, me = an == "gwizd" and 2 or (an == "dzgie" or an == "smieje") and 1 or 0, nos = CZC, ok = ISK })
	if an == "gwizd" then local n = b:at(.3, -.4, 1.1 + f * .1) n:m(0, 0, 0, 1, .5, .8, DUJ) n:m(.4, 0, .5, .4, .5, 2, DUJ) n:m(.8, 0, 2, .8, .5, .6, DUJ) end
	return R.duszek(o, { prog = .5 })
end

-- halabarda: długie drzewce, ostrze z jednej strony, szpic
local function halabarda(u, z) u:m(0, 0, z, 1, 1, 22, PAL.i0drej) for i = 0, 2 do u:m(0, 0, z + 4 + i * 5, 1.4, 1.4, 1, ZLC) end u:m(0, 0, z + 20, 1.6, 1.6, 2, ZL) u:m(0, -2.6, z + 17.6, .9, 4.4, 4, LA) u:m(0, -4.6, z + 16.8, .9, 1.2, 5.6, LAJ) u:m(0, 2, z + 18.4, .9, 2.6, 1.4, LAC) u:m(0, 0, z + 22, .9, .9, 2.4, LAJ) end
-- strażnik bramy: kot w za dużej zbroi. an: stoi 4, idzie 8, zamach 3, rab 3 (góra, dół, wbita), utknal 2 (hełm zjechał na nos)
function M.straz(rot, an, f)
	local o = R.model(rot, 1.75) local a = f / 8 * 2 * pi local s, bob, prze, obr = 0, 0, 0, 0
	if an == "idzie" then s, bob, prze = sin(a), abs(cos(a)) * .9, 5 elseif an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "zamach" then obr = ({ 46, -10, -62 })[f + 1] prze = 8 elseif an == "rab" then prze = f == 0 and -16 or 24 elseif an == "utknal" then prze = 14 + f * 8 bob = f * .6 end
	for q = -1, 1, 2 do local l = o:at(q * .24, 0, .4, 0, 1, s * q * 28) l:m(0, 0, -2.6, 2.8, 2.8, 3, LAC) l:m(0, -.5, -4, 3.2, 4.4, 1.7, LA) l:m(0, -1, -1, 3.2, 2.2, 1.6, LAJ) end
	local b = o:at(0, 0, .36 + bob * .1, obr, 1, prze)
	b:m(0, 0, 0, 8.4, 6.2, 2.2, FI) for i = -1, 1 do b:m(i * 2.8, -3.2, -1.6, 2.2, .6, 3.4, i == 0 and FIC or FI) end b:m(0, 0, 1.8, 9.4, 7, 6.4, LA) b:m(0, -3.6, 2.6, 6.6, .8, 4.6, LAJ) b:m(0, 0, 1.6, 9.8, 7.4, 1, ZL) b:m(0, -4.1, 3.6, 2.6, .5, 2, ZL) for i = -1, 1 do b:m(i * 1.1, -4.2, 5.8, .8, .5, .9, ZL) end
	local c = b:at(0, .4, .8, 0, 1, 12 + abs(s) * 16) c:m(0, 0, -7.6, 8, .7, 7.6, FI) c:m(0, .3, -7.8, 8.4, .6, 1, ZL)
	for i = 0, 3 do b:m(sin(a + i) * 1, 4.4 + i * 1.2, 1 + i * .8, 1.3, 1.6, 1.3, i == 3 and PAP or MUC) end
	for q = -1, 1, 2 do kr(b, q * 5.4, 0, 6, 4.4, 2.2, LAJ) kr(b, q * 5.4, 0, 8, 2.6, .8, ZL) end
	-- obie łapy na drzewcu
	local ra = an == "zamach" and -82 or an == "rab" and ({ -168, -50, -46 })[f + 1] or an == "utknal" and -46 or an == "idzie" and -34 or -26
	local r = b:at(-.54, -.04, .7, 0, 1, ra, an == "zamach" and 0 or an == "rab" and -22 or 4) r:m(0, 0, -4, 2.4, 2.4, 4.4, LAC) r:m(0, 0, -5.2, 2.8, 2.8, 2, LA)
	if an == "stoi" or an == "idzie" then halabarda(r:at(0, -.1, -.46, 0, 1, -ra - prze, 0), -9) elseif an == "zamach" then halabarda(r:at(0, 0, -.5, 0, 1, 180), -4) elseif an == "rab" and f == 0 then halabarda(r:at(0, 0, -.5, 0, 1, 120), -6) else halabarda(r:at(0, 0, -.5, 0, 1, 180 - 8), -5) end
	local l = b:at(.54, -.04, .7, 0, 1, an == "zamach" and -70 or an == "rab" and ra or an == "utknal" and -46 - f * 14 or s * -26, an == "zamach" and 36 or an == "rab" and 26 or an == "utknal" and 24 or -8) l:m(0, 0, -4, 2.4, 2.4, 4.4, LAC) l:m(0, 0, -5.2, 2.8, 2.8, 2, LA)
	-- głowa: hełm z kocimi uszami, kita, spod przyłbicy świecą oczy
	local h = b:at(0, -.04, .84, 0, .98, -prze * .7, 0) local zj = an == "utknal" and -.16 or 0
	h:m(0, 0, 0, 7.6, 6.2, 5.4, MU) h:m(0, -3.2, .4, 4, .8, 2, MUJ) h:m(0, -3.7, 1.9, 1.2, .5, .8, ROZ) for q = -1, 1, 2 do h:m(q * 4.4, -2.6, 1, 2, .3, .3, INK) end if an == "rab" and f > 0 or an == "zamach" then h:m(0, -3.6, -.5, 2.8, .7, 1.2, INK) end
	local k = h:at(0, zj * .5, .26 + zj, 0, 1, -zj * 100) k:m(0, 0, 0, 9, 7.6, 4, LA) k:m(0, 0, 3.8, 7.4, 6.2, 1.4, LAJ) k:m(0, 0, -.2, 9.4, 8, .9, ZL) k:m(0, -3.9, 1, 6.4, .5, 1.7, INK) if an ~= "utknal" then for q = -1, 1, 2 do k:m(q * 1.7, -4.2, 1.2, 1.6, .4, 1.1, CZJ) end end
	for q = -1, 1, 2 do k:m(q * 3, 0, 4.6, 2.6, 2, 2, LA) k:m(q * 3.1, 0, 6.4, 1.4, 1.4, 1.2, LA) k:m(q * 3, -1, 4.8, 1.2, .4, 1.6, ZLC) end
	for i = 0, 3 do k:m(0, -.6 + i * 1.6, 5.2 + ({ 1.6, 2.4, 1.8, .6 })[i + 1] + (f + i) % 2 * .3, 1.8, 1.9, 2.8, i % 2 == 0 and CZ or CZJ) end
	return R.duszek(o, { prog = .55 })
end

-- płaczka z dziewięcioma ogonami: duch kotki. an: leci 8, wyje 4 (ciągnie na coraz wyższej nucie), smark 2 (wydmuchuje nos)
function M.zjawa(rot, an, f)
	local o = R.model(rot, 1.6) local a = f / 8 * 2 * pi local z, prze = 5 + sin(a) * .9, 0
	if an == "wyje" then prze = -14 - f * 3 z = 5.6 + f % 2 * .4 elseif an == "smark" then prze = 14 + f * 6 z = 4.6 end
	local b = o:at(0, 0, z * .1, 0, 1, prze)
	-- dziewięć ogonów zamiast nóg: wiją się wachlarzem
	for i = 0, 8 do local k = i * 2 * pi / 9 + .2 local x, y = cos(k), sin(k) for j = 0, 3 do local w = sin(a * 1 + i * 1.7 + j * .8) * j * .5 b:m(x * (2 + j * 1.3) + w, y * (1.6 + j * 1.1) + .6, 1 - j * 1.7 + (j == 3 and .8 or 0), 1.7 - j * .3, 1.7 - j * .3, 2.2, j == 3 and DUJ or i % 2 == 0 and DU or DUC) end end
	b:m(0, 0, 1.4, 6, 5, 3, DU) b:m(0, 0, 4, 5, 4.2, 4, DU) b:m(0, -2, 3.4, 2.6, .7, 4.4, DUJ) b:m(0, 0, 7.4, 5.6, 4.8, 1.2, DUJ) b:m(0, -2.6, 7, 1.6, .8, 1.6, FIJ)
	for q = -1, 1, 2 do
		local u = b:at(q * .3, -.04, .74, 0, 1, an == "wyje" and -150 or an == "smark" and -118 or -40 + sin(a + q) * 12, q * (an == "wyje" and -34 or an == "smark" and 20 or -16)) u:m(0, 0, -4.4, 1.9, 1.9, 4.8, DU) u:m(0, 0, -5.4, 2.3, 2.3, 1.6, DUJ)
		if an == "smark" and q > 0 then u:m(-1.4, -.4, -6.4, 4.4, 1, 3, PAP) u:m(-1.4, -.9, -7.4 + f, 3, .8, 1.4, PAP) elseif an == "leci" and q < 0 then u:m(0, 0, -8, 2.4, .5, 3, PAP) end
	end
	local h = b:at(0, -.06, .86, 0, 1, an == "wyje" and -18 or 8, an == "leci" and sin(a) * 6 or 0)
	h:m(0, 0, 0, 7.6, 6.2, 5.8, DU) h:m(0, 0, 1, 8.6, 5.6, 4, DU) h:m(0, -3.3, .6, 4, .7, 2, DUJ)
	for q = -1, 1, 2 do
		local u = h:at(q * .28, .02, .54, 0, 1, 0, q * (an == "wyje" and 40 or 26)) u:m(0, 0, 0, 2.8, 2, 1.8, DU) u:m(0, 0, 1.6, 1.7, 1.5, 1.4, DUJ)
		h:m(q * 2, -3, 2.4, 2.2, .5, an == "wyje" and 1 or 2.4, INK) if an ~= "wyje" then h:m(q * 2 - .3, -3.3, 3.6, .8, .3, .8, DUJ) end h:m(q * 2.2, -3.4, 1 - f % 2 * .6, .9, .4, 1.6, PAL.i5nie) h:at(q * .2, -.33, .52, 0, 1, 0, q * 24):m(0, 0, 0, 2.6, .5, .7, DUC)
		h:m(q * 4, 1, -3, 1.6, 3.4, 7, DUC) -- długie włosy
	end
	h:m(0, 2.6, -4, 7, 1.6, 9, DUC)
	if an == "wyje" then local r = 2.6 + f * .5 h:m(0, -3.8, .4 - r * .5, r, 1, r + .6, INK) h:m(0, -4.1, .5 - r * .5, r * .6, .8, 1, FIJ) elseif an == "smark" then h:m(0, -3.8, 1, 1.6, .6, 1, CZJ) else h:m(0, -3.6, .6, 2.4, .5, .6, INK) for q = -1, 1, 2 do h:m(q * 1.4, -3.6, .1, .7, .5, .7, INK) end end
	return R.duszek(o, { prog = .6 })
end

-- rzygacz: kamienny kot ze skrzydłami, który płucze gardło olejem. an: stoi 2 (na cokole pięt), idzie 8 (człapie), gulgo 4, pluje 2, wzbija 2, sunie 2, kamien 2 (wbity, skrzydła na głowie)
function M.garg(rot, an, f)
	local o = R.model(rot, 1.7) local a = f / 8 * 2 * pi local s, z, prze, sk = 0, 0, 0, -24
	if an == "idzie" then s = sin(a) z = abs(cos(a)) * .8 prze = 8 elseif an == "gulgo" then prze = -10 elseif an == "pluje" then prze = 18 elseif an == "wzbija" then z = 6 + f * 5 prze = -24 sk = f == 0 and -50 or 40 elseif an == "sunie" then z = 7 prze = 74 sk = 10 + f * 8 elseif an == "kamien" then prze = 20 sk = -60 end
	local sun = an == "sunie"
	for q = -1, 1, 2 do local l = o:at(q * .3, sun and .7 or .06, .3 + z * .1, 0, 1, sun and 80 or s * q * 26, 0) l:m(0, .4, -1.4, 3.2, 4.4, 3, MU) l:m(0, -1.4, -3, 3.4, 4, 1.8, MUJ) for i = -1, 1 do l:m(i * 1.1, -3.6, -3, .8, .8, .9, ROG) end end
	local b = o:at(0, 0, .26 + z * .1, 0, 1, prze)
	b:m(0, .4, 0, 8, 6.4, 4, MU) b:m(0, 0, 3.4, 9.2, 6.8, 4.2, MU) b:m(0, -3, 1, 5, 1.2, 5.4, MUJ) b:m(1.6, -3.3, 3, 2.4, .6, .5, MUC) b:m(-1.4, 3.2, 4.6, 3, .8, 1.4, PAL.i5tra) b:m(3.2, 0, 7.4, 2.4, 2.4, .5, PAL.i5tra)
	for i = 0, 3 do b:m(sin(a + i) * .8, 3.6 + i * 1.3, .4 + i * .5, 1.5, 1.8, 1.5, i % 2 == 0 and MUC or MU) end
	for q = -1, 1, 2 do
		local u = b:at(q * .3, .32, .62, q * 18, 1.35, an == "kamien" and -50 or 0, q * -sk) u:m(q * 2.8, 0, 0, 5.8, 1, 1.2, MUC) for i = 0, 2 do u:m(q * (1.2 + i * 1.8), 0, -3.4 + i * .8, 1.7, .7, 3.6 - i * .8, i % 2 == 0 and MU or MUJ) end u:m(q * 5.8, 0, -.6, 1, 1.2, 2.4, ROG)
		local r = b:at(q * .5, -.1, .66, 0, 1, sun and -170 or an == "wzbija" and 30 or an == "pluje" and 40 or an == "kamien" and -150 or -s * q * 26 - 12, q * (an == "kamien" and 10 or -8)) r:m(0, 0, -4.6, 2.8, 2.8, 5, MU) r:m(0, -.6, -6, 3.4, 3.6, 1.8, MUJ) for i = -1, 1 do r:m(i * 1.1, -2.6, -6, .8, .8, .9, ROG) end
	end
	local pol = (an == "gulgo" or an == "pluje" and f == 0) local h = b:at(0, -.18, .7, 0, 1, an == "gulgo" and -46 or an == "pluje" and 6 or sun and -50 or an == "kamien" and 10 or 0, an == "gulgo" and (f % 2) * 10 - 5 or 0)
	h:m(0, 0, 0, 8.2, 6.6, 6, MU) h:m(0, 0, 1, 9.2, 5.8, 4, MU) h:m(0, -3.6, 0, 5, 2, 2.8, MUJ) h:m(0, -4.7, 2, 1.6, .6, 1, MUC)
	if pol then for q = -1, 1, 2 do h:m(q * 3, -3.4, -.2, 3, 2.4, 3, MUJ) end end
	for q = -1, 1, 2 do
		h:m(q * 2.1, -3.2, 3.2, 2, .6, an == "kamien" and .6 or 1.8, an == "kamien" and INK or ISK) if an ~= "kamien" then h:m(q * 1.9, -3.5, 3.3, .7, .4, 1.4, INK) end h:at(q * .21, -.34, .5, 0, 1, 0, q * -22):m(0, 0, 0, 3, .9, 1.1, MUC)
		local u = h:at(q * .32, .04, .56, 0, 1, 0, q * 16) u:m(0, 0, 0, 2.8, 2, 2, MU) u:m(0, 0, 1.8, 1.6, 1.4, 1.6, MU) u:m(0, -1.1, .2, 1.4, .4, 1.8, MUC) local r = h:at(q * .13, -.12, .58, 0, 1, -30, q * 10) r:m(0, 0, 0, 1.3, 1.3, 2, ROG) r:m(0, 0, 1.8, .9, .9, 1.4, ROG)
		h:m(q * 1.6, -4.8, -.7, .8, .6, 1.4, PAP)
	end
	if an == "gulgo" then h:m(0, -4.7, .4, 3, .6, 1.6, FIC) for i = 0, 3 do local t = (f + i) % 4 h:m(sin(i * 2.4) * 1.6, -5.2 - t * .9, .6 + sin(i) * .6, 1.5 - t * .2, 1.5 - t * .2, 1.5 - t * .2, t > 1 and FIJ or FI) end elseif an == "pluje" then h:m(0, -4.8, .2, 2.6, .8, 1.8, INK) if f == 0 then h:m(0, -6.4, .4, 2.2, 3, 1.8, FI) end end
	if an == "kamien" then Na.gwiazdki(h, 9, 5, f, ZL) end
	return R.duszek(o, { prog = .55 })
end

-- gniazdo: kocia klapka w kamiennej ramie, za nią wir. f = 0..3 klapka coraz wyżej, z = 2 pęknięta
function M.klapa(f, z)
	local o = R.model(45, 2) local b = o:at(0, 0, 0, 0, 1, 0, z == 2 and -4 or 0)
	b:m(0, .4, 0, 15, 8, 1.6, MUC) b:m(0, 0, 1.4, 13, 5.6, .9, PAL.i5pla)
	for q = -1, 1, 2 do for i = 0, 3 do b:m(q * 5, 0, 2.2 + i * 2.6, i % 2 == 0 and 3.4 or 3, i % 2 == 0 and 4.2 or 3.8, 2.7, i % 2 == 0 and MU or MUJ) end kr(b, q * 5, 0, 12.4, 4.4, 1, ZL) Na.plomyk(b, q * 5, 0, 13.4, 1, f + (q > 0 and 1 or 0)) end
	b:m(0, 0, 12, 8, 3.6, 2.6, MUJ) b:m(0, 0, 14.4, 5, 3.2, 1.6, MU) b:m(0, 1.2, 2.2, 7.4, .8, 10, OTC)
	for i = 0, 3 do tar(b, 0, .6 - i * .1, 7, 3.4 - i * .8, .3, ({ FIC, FI, FIJ, PAP })[i + 1]) end for i = 0, 4 do local a = i * 1.257 + f * .8 b:m(cos(a) * 2.4, .1, 6.6 + sin(a) * 3, 1, .4, 1, i % 2 == 0 and FIJ or DUJ) end
	-- klapka na zawiasach
	local k = b:at(0, -.1, 1.18, 0, 1, -({ 4, 30, 62, 40 })[f + 1]) k:m(0, 0, -9.4, 7, .8, 9.4, FI) k:m(0, -.3, -8.8, 5.6, .6, 8, FIJ) k:m(0, -.6, -6.2, 2.4, .5, 2, PAP) for i = -1, 1 do k:m(i * 1.2, -.6, -3.9 - abs(i) * .5, .9, .5, 1.1, PAP) end k:m(0, -.4, -9.8, 7.4, 1, 1, ZLC)
	-- nad drzwiami kocia czaszka z oczami, które się zapalają
	local h = b:at(0, -.2, 1.5, 0, .9) h:m(0, 0, 0, 7, 5, 4.6, PAL.i0kosc) h:m(0, -.4, -1, 4.4, 4.2, 1.6, PAL.i0koscc) for q = -1, 1, 2 do h:m(q * 1.8, -2.5, 1.2, 2, .5, 1.9, INK) h:m(q * 1.8, -2.8, 1.5 + (f > 1 and .3 or 0), 1, .4, f > 1 and 1.3 or .8, z == 2 and CZ or ISK) h:m(q * 2.4, 0, 4.4, 2.2, 1.8, 1.8, PAL.i0kosc) h:m(q * 2.6, 0, 6, 1.2, 1.2, 1, PAL.i0kosc) h:m(q * 3.8, .4, 2.8, 2, 1.4, 1.4, ROG) h:m(q * 4.6, .4, 4, 1, 1, 2, ROG) end h:m(0, -2.6, .4, .8, .5, .8, INK)
	if z == 2 then for i = 0, 1 do b:at(i * .5 - .3, -.36, .5 + i * .3, 0, 1, 0, 70 - i * 120):m(0, 0, -4, 1.3, .5, 8, PAL.i0dre) end b:m(-5.4, -2.3, 6, .4, .4, 4, INK) b:m(-4.8, -2.3, 4, .4, .4, 2.6, INK) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- urwis z piekła rodem: kociak z nietoperzymi skrzydłami. an: leci 4, mierzy 1, pik 1
function M.brat(rot, an, f)
	local o = R.model(rot, 1.15) local a = f / 4 * 2 * pi local z, prze = 9 + sin(a) * 1.2, an == "pik" and 50 or an == "mierzy" and -26 or 10
	local b = o:at(0, 0, (an == "pik" and 6 or z) * .1, 0, 1, prze)
	b:m(0, .6, 0, 3.6, 4, 3.4, FU) b:m(0, -1, 0, 2.4, 1.4, 2.6, FUJ) for q = -1, 1, 2 do skrzydlo(b, q, an == "pik" and 40 or ({ 46, 10, -36, 4 })[f + 1], FI, FIC, 1.1) b:m(q * 1.2, -1.2, -1.4, 1.2, 1.4, 1.6, FU) end ogonS(b, 0, .2, a, FU, FIC)
	leb(b:at(0, -.2, .22, 0, .78, -prze * .7), FU, FUJ, FUC, { me = an == "leci" and 0 or 1, ok = PAL.i5sli, usz = 18 })
	return R.duszek(o, { prog = .45 })
end
-- pociski: porcja oleju, iskra z wideł, pióropusz łez
function M.POC.i5olej(f) local o = R.model(45, 1.5) kula(o, 0, 0, 1, 5 + f % 2 * .6, FI, FIC) o:m(-1, -2.6, 4, 1, .5, 1.2, FIJ) for i = 0, 2 do o:m(sin(f + i * 2) * 2.6, cos(f + i * 2) * 2, 4 + i, 1.4, 1.4, 1.4, i % 2 == 0 and FI or FIJ) end return R.duszek(o, { prog = .5 }) end
return M
