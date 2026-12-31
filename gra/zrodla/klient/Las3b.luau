--!native
--!optimize 2
-- Wygląd krainy 3 (stary las): potwory, hrabia Hootula, pociski, skrzynie, krata, schowki i kot z zadaniem. Ruch i ataki są w Las3.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .56 }, { .56, 1 }, { .84, .84 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end

-- ---------- potwory (0,1 klocka, przód patrzy na -y) ----------
-- wilk: długie łapy, wielka kryza, puszysty ogon; stoi 4, idzie 8 (galop), sklad 1, skok 1, wyje 2
function M.wilk(rot, an, f)
	local m = R.model(rot, 1.45)
	local c, cj, cc, ch = PAL.kanalc, PAL.kanalj, PAL.kmurc, PAL.pustka
	local bob, gl, tul, szcz, og, op, nog = 0, 0, 0, 0, 0, -34, {}
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] og = ({ -10, 0, 10, 0 })[f + 1] gl = 6
	elseif an == "idzie" then
		local fa = f / 8 * 2 * pi
		bob, tul, gl, og, op = abs(sin(fa)) * 1.6, sin(fa) * 6, 4 - sin(fa) * 5, sin(fa) * 10, -12 for i = 1, 4 do nog[i] = sin(fa + (i < 3 and 0 or 2.4) + (i % 2 == 0 and .5 or 0)) * 1.3 end
	elseif an == "sklad" then bob, gl, tul, op, szcz = -2.4, 4, 11, -60, 12
	elseif an == "skok" then bob, tul, gl, szcz, op = 1.8, -9, 8, 32, 0 nog = { 2.1, 2.1, -2, -2 }
	else gl, szcz, tul, op = -62 + f * 7, 18 + f * 10, -8, -50 end
	for i = 1, 4 do
		local q, p, r = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1, nog[i] or 0
		local z, y = max(0, r) * .9, p * 3.7 - r * 2.4
		m:m(q * 1.9, p * 3.7 - r * 1.1, 2.6, 2.3, 2.9, 3.8 + min(0, bob), p < 0 and c or cc) m:m(q * 1.9, y + (p > 0 and .5 or 0), z, 1.5, 1.6, 3.4, cj) m:m(q * 1.9, y - .5, z, 1.8, 2.7, 1.1, ch)
	end
	local b = m:at(0, 0, (5 + bob) * .1, 0, 1, tul)
	b:m(0, 2.8, .2, 5, 5.2, 4.6, c) b:m(0, 0, .5, 4.2, 4, 3.8, c) b:m(0, -2.6, -.6, 5.8, 4.8, 6, c) b:m(0, -.4, 4, 2.6, 10, 1.3, cc) b:m(0, 1, -.2, 3, 5, .8, ch)
	b:m(0, -4.4, -1.2, 5.4, 2.4, 5.4, ch) b:m(0, -3.6, .4, 7.2, 3, 5.6, cj) b:m(0, -3.2, 5.4, 4.4, 3, 1.5, cc)
	local t = b:at(0, .5, .36, og, 1, op) t:m(0, 1.4, -1, 2, 3.4, 2, c) t:m(0, 4.4, -1.5, 3, 4, 3, cc) t:m(0, 6.8, -1, 1.9, 1.8, 2, ch)
	local h = b:at(0, -.5, .44, 0, 1, gl)
	h:m(0, -1.6, 0, 5.2, 4.2, 4.4, c) h:m(0, -5, .7, 2.7, 4.4, 1.9, cj) h:m(0, -7, 1.7, 1.5, .9, 1.2, INK) h:m(0, -4.4, 2.5, 1.3, 3, .6, cc)
	local s = h:at(0, -.28, .08, 0, 1, szcz) s:m(0, -2, -1, 2.3, 3.8, 1.2, ch) if szcz > 8 then s:m(0, -1.9, .1, 1.5, 2.8, .4, PAL.czerj) for q = -1, 1, 2 do s:m(q * .8, -3.4, .1, .5, .5, 1, PAP) h:m(q * .9, -6.4, -.2, .6, .6, 1.1, PAP) end end
	for q = -1, 1, 2 do
		h:m(q * 2.8, -1.2, -.6, 1.2, 2.6, 3.6, ch) h:m(q * 1.6, -3.7, 2.4, 1.7, .5, 1.4, INK) h:m(q * 1.4, -4, 2.6, 1, .4, .9, PAL.zloto)
		local u = h:at(q * .16, .02, .4, 0, 1, an == "sklad" and -40 or -6, q * 8) u:m(0, 0, 0, 1.9, 1.3, 2.3, cc) u:m(0, 0, 2.3, 1.1, 1, 1.4, cc) u:m(0, -.6, .3, .9, .4, 1.8, PAL.roz)
	end
	return R.duszek(m, { prog = .5 })
end
-- jeż: kopuła z kolców, zadarty nos, wściekłe brwi; stoi 4, idzie 8, jezy 3 (kolce rosną), kula 4
function M.jez(rot, an, f)
	local m = R.model(rot, 1.45)
	local c, cc, cj = PAL.buryp, PAL.wrogc, PAL.krem
	if an == "kula" then
		local b = m:at(0, 0, .52, 0, 1, f * 45)
		b:m(0, 0, -3.1, 5, 6.2, 6.2, c) b:m(0, 0, -2.6, 6.6, 5.2, 5.2, c)
		for i = 0, 9 do for q = -1, 1 do
			local w = b:at(q * .22, 0, 0, 0, 1, i * 36 + (q == 0 and 18 or 0), q * 24)
			w:m(0, 0, 2.6, 1.5, 1.5, 2, (i + q) % 2 == 0 and cc or c) w:m(0, 0, 4.6, .9, .9, 1.7, cj)
		end end
		for q = -1, 1, 2 do for i = 0, 4 do local w = b:at(q * .2, 0, 0, 0, 1, i * 72, q * 58) w:m(0, 0, 2.2, 1.3, 1.3, 1.6, cc) w:m(0, 0, 3.8, .8, .8, 1.6, cj) end end
		return R.duszek(m, { prog = .4 })
	end
	local s, bob, dl, trz = 0, 0, 1, 0
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .8 elseif an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] else dl, trz, bob = 1.35 + f * .2, f == 1 and .5 or f == 2 and -.5 or 0, .3 + f * .3 end
	for q = -1, 1, 2 do m:m(q * 1.9, -1.8 - s * q * 1.4, max(0, s * q), 1.5, 2.4, 1.6, cj) m:m(q * 2, 2.2 + s * q * 1.4, max(0, -s * q), 1.7, 2.4, 1.8, cj) end
	local b = m:at(trz * .06, 0, (1.3 + bob) * .1, 0, 1, an == "jezy" and 9 or 0)
	b:m(0, .8, 0, 6.6, 7.4, 4, c) b:m(0, 1.2, 3.8, 5, 5.4, 1.8, c) b:m(0, -2, -.2, 5.4, 3, 3.6, cj)
	for y = 0, 3 do for x = -2, 2 do
		if not (y == 0 and abs(x) == 2) then
			local w = b:at(x * .15, -.18 + y * .19, .52 - abs(x) * .1 - abs(y - 1.4) * .05, 0, 1, dl > 1 and -y * 13 + 4 or -24 - y * 15, x * 20)
			w:m(0, 0, -.6, 1.3, 1.3, 2 * dl, (x + y) % 2 == 0 and cc or c) w:m(0, 0, 1.4 * dl, .8, .8, 1.8 * dl, (x + y) % 2 == 0 and cj or PAL.skoraj)
		end
	end end
	for y = 0, 2 do for q = -1, 1, 2 do local w = b:at(q * .33, y * .22 - .06, .2, 0, 1, -24, q * 74) w:m(0, 0, 0, 1.2, 1.2, 1.4 * dl, cc) w:m(0, 0, 1.2 * dl, .7, .7, 1.4 * dl, cj) end end
	local h = b:at(0, -.3, .1, 0, 1, an == "jezy" and 16 or 0)
	h:m(0, -1, 0, 4.6, 3, 3.4, cj) h:m(0, -3.2, .3, 2.4, 2.2, 1.9, cj) h:m(0, -4.7, .9, 1.4, 1.3, 1.4, INK)
	for q = -1, 1, 2 do h:m(q * 1.4, -2.6, 1.7, 1, .4, 1.3, INK) h:m(q * 1.2, -2.8, 2.3, .4, .3, .5, PAP) h:at(q * .14, -.27, .32, 0, 1, 0, q * 22):m(0, 0, 0, 1.9, .6, .7, cc) h:m(q * 2.4, -.6, 2.2, 1, 1, 1.5, PAL.roz) end
	return R.duszek(m, { prog = .4 })
end
-- pająk: osiem kanciastych nóg i odwłok z trupią czaszką; stoi 4, idzie 4, gryzie 2, wisi 2 (do góry nogami na nitce)
function M.pajak(rot, an, f, k, maly)
	local m = R.model(rot, k)
	local c, cj, cc = maly and PAL.mrokj or PAL.mrok, maly and PAL.fiolet or PAL.mrokj, maly and PAL.mrok or INK
	local wisi = an == "wisi"
	local bob = an == "stoi" and ({ 0, .3, .5, .3 })[f + 1] or an == "idzie" and (f % 2) * .5 or 0
	if wisi then m:m(0, 0, 9, .5, .5, maly and 26 or 44, PAP) end
	local b = m:at(0, 0, wisi and .7 or (2.6 + bob) * .1, 0, 1, wisi and 64 + f * 5 or an == "gryzie" and (f == 0 and -20 or 14) or 0)
	b:m(0, 2.6, .2, 5.4, 5.4, 4.4, c) b:m(0, 3, 4.4, 3.8, 3.8, 1, c) b:m(0, 5.4, 1, 3.6, 1, 2.6, c)
	-- znak na odwłoku
	b:m(0, 2.6, 5.2, 2.2, 2, .5, PAL.czer) b:m(0, 4.2, 5.2, 1.2, 1.2, .5, PAL.czer) b:m(0, 1, 4.5, 1.2, 1.2, .5, PAL.czer)
	b:m(0, -1.6, .2, 3.8, 3.6, 3, cj)
	for q = -1, 1, 2 do b:m(q * .8, -3.5, 1.7, 1, .5, 1, PAL.czerj) b:m(q * 1.6, -3.3, 2.5, .7, .5, .7, PAL.blyskj) b:m(q * .7, -3.8, -.8, .8, .9, 1.6, PAL.krem) end
	for i = 0, 3 do for q = -1, 1, 2 do
		local ru = an == "idzie" and sin((f / 4 + (i + (q > 0 and 1 or 0)) * .5) * 2 * pi) or 0
		local kat = ({ 52, 19, -16, -48 })[i + 1] + ru * 12
		local pod = wisi and 58 or an == "gryzie" and i == 0 and (f == 0 and 66 or 24) or 30 + max(0, ru) * 14
		local n = b:at(q * .16, -.2 + i * .1, .2, -q * kat, 1, 0, -q * pod)
		n:m(q * 2.6, 0, -.5, 5.2, 1.2, 1.2, cj)
		local d = n:at(q * .5, 0, 0, 0, 1, 0, q * (wisi and 118 or an == "gryzie" and i == 0 and 70 or 86)) d:m(q * 2, 0, -.45, 4.2, 1, 1, i % 2 == 0 and cj or c) d:m(q * 5.4, 0, -.4, 3, .8, .8, INK) d:m(q * .2, 0, -.7, 1.4, 1.4, 1.4, PAL.fiolet) d:m(q * 4, 0, -.5, .7, 1.1, 1.1, PAL.fiolet)
	end end
	return R.duszek(m, { prog = .42 })
end
-- borsuk kłusownik: czapka z nausznikami, plecak pełen sideł, łopata; stoi 4, idzie 8, rzuca 4, bije 6
function M.borsuk(rot, an, f)
	local m = R.model(rot, 1.6)
	local c, cj, cc = PAL.popielp, PAL.popielb, PAL.czarnyp
	local s, bob, prze, l, p = 0, 0, 0, 8, 8
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) l, p, prze = s * 28, -s * 22, 7
	elseif an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1]
	elseif an == "rzuca" then l, p = ({ 40, -130, -160, -50 })[f + 1], -10 prze = ({ 6, -8, -12, 18 })[f + 1]
	else p = ({ -70, -130, -155, -30, 4, 6 })[f + 1] prze = ({ -4, -10, -12, 20, 15, 5 })[f + 1] end
	for q = -1, 1, 2 do m:m(q * 2.3, -s * q * 2, max(0, s * q) * 1.6, 3, 3.2, 2.8, cc) m:m(q * 2.3, -s * q * 2 - 1.2, max(0, s * q) * 1.6, 3.2, 4, 1.1, cc) end
	local b = m:at(0, 0, (2.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 8.4, 6.6, 6.6, c) b:m(0, -3.2, .4, 6, .8, 5.6, cc) b:m(0, 0, 6.4, 7, 5.4, 1.2, c) b:m(0, 0, .2, 8.8, 7, 1.3, PAL.skora) b:m(0, -3.7, 0, 2, .6, 1.8, PAL.stalj)
	b:m(0, 3.6, 1.6, 2.4, 1.6, 2, c)
	-- plecak z sidłami: skóra, zrolowany koc i zębate szczęki
	b:m(0, 4.6, .8, 6.4, 3, 6, PAL.skora) b:m(0, 4.6, 6.6, 7.4, 2.2, 1.9, PAL.guzik) for i = -1, 1, 2 do b:m(i * 2.2, 4.6, 6.4, .8, 2.5, 2.4, PAL.skoraj) end
	for i = 0, 1 do local w = b:at((i * 2 - 1) * .2, .66, .16 + i * .14, 0, 1, 0, i * 40 - 20) for e = 0, 5 do local a = e * pi / 3 w:m(cos(a) * 2, .2, 1.6 + sin(a) * 2, 1.5, .8, 1.5, e % 2 == 0 and PAL.stal or PAL.stalj) end end
	b:m(0, -.2, 5.6, 8, 6.4, 1.6, PAL.czer) b:m(2.4, -3.6, 3.2, 1.8, .7, 2.8, PAL.czer)
	local h = b:at(0, -.1, .76, 0, 1, -prze * .5)
	h:m(0, -.4, 0, 7, 5.4, 4.6, PAP) h:m(0, -3.8, .2, 3.2, 3.4, 2.5, PAP) h:m(0, -5.8, 1.4, 1.8, .9, 1.5, INK)
	for q = -1, 1, 2 do h:m(q * 1.9, -2.2, .8, 1.9, 2.4, 4, cc) h:m(q * 2, -3.4, 2.1, 1, .4, 1, PAL.zloto) h:m(q * 1.1, -4.4, .1, 1.1, 2.4, 1.6, cc) h:m(q * 3.9, -.2, -.4, 1.3, 3, 5, PAL.zielc) end
	h:m(0, -.2, 4.4, 7.6, 6, 2.4, PAL.zielc) h:m(0, -3.4, 4, 5.6, 1.6, 2, PAL.krem) h:m(0, .1, 6.6, 5.2, 4, .9, PAL.zielc) h:m(2.8, 1, 6.4, .8, 1.8, 3.4, PAL.krem)
	for q = -1, 1, 2 do
		local r = b:at(q * .52, 0, .6, 0, 1, q > 0 and p or l, q * 7)
		r:m(0, 0, -4.8, 2.5, 2.7, 5.4, c) r:m(0, -.2, -6, 2.6, 2.8, 1.6, cc)
		if q > 0 then local w = r:at(0, -.02, -.52) w:m(0, -3.6, -.5, 1.2, 11, 1.2, PAL.pien) w:m(0, -10.6, -1.4, 4.4, 4.6, 1, PAL.stal) w:m(0, -12.6, -1.4, 3, 1.4, 1, PAL.stalj) w:m(0, 2.2, -.9, 3, 1, 1.8, PAL.skora)
		elseif an == "rzuca" and f < 3 then local w = r:at(0, -.06, -.66) for e = 0, 5 do local a = e * pi / 3 w:m(cos(a) * 2.2, sin(a) * 2.2, -.6, 1.6, 1.6, .9, e % 2 == 0 and PAL.stal or PAL.stalj) end end
	end
	return R.duszek(m, { prog = .55 })
end
-- niedźwiedź przytulak: na czterech łapach stoi 4, idzie 8, skok 1, lezy 2; na dwóch staje 3, tuli 2. Na piersi tabliczka z sercem
function M.mis(rot, an, f)
	local m = R.model(rot, 2.05)
	local c, cj, cc = PAL.wrog, PAL.wrogj, PAL.wrogc
	local function leb(h, szcz)
		h:m(0, -1.4, 0, 6.8, 5.4, 5.6, c) h:m(0, -4.8, .2, 3.8, 3, 2.9, cj) h:m(0, -6.4, 1.8, 2.1, .9, 1.4, INK) h:m(0, -1.2, 5.4, 4.6, 3.8, .7, cc)
		if szcz > 5 then local s = h:at(0, -.3, .06, 0, 1, szcz) s:m(0, -1.9, -1.4, 3.4, 3.2, 1.3, cj) s:m(0, -1.8, -.1, 2.4, 2.4, .4, PAL.czerj) for q = -1, 1, 2 do h:m(q * 1.2, -5.9, -.8, .7, .6, 1.1, PAP) end end
		for q = -1, 1, 2 do h:m(q * 1.8, -4.3, 3, 1.3, .4, 1.3, INK) h:m(q * 1.6, -4.5, 3.6, .5, .3, .6, PAP) h:m(q * 2.9, -.4, 4.6, 2.3, 1.5, 2.3, c) h:m(q * 2.9, -1.2, 4.9, 1.3, .4, 1.3, PAL.roz) h:m(q * 1.9, -4.4, 4.5, 2, .5, .6, cc) end
	end
	local function serce(b, z) b:m(0, 0, z, 4.8, .7, 4, PAP) for q = -1, 1, 2 do b:m(q * .8, -.5, z + 1.7, 1.5, .4, 1.4, PAL.czer) b:m(q * 1.6, .3, z + 3.8, .5, .5, 3.4, PAL.skora) end b:m(0, -.5, z + 1, 1.9, .4, 1.2, PAL.czer) b:m(0, -.5, z + .4, .8, .4, .8, PAL.czer) end
	if an == "staje" or an == "tuli" then
		local ro = an == "tuli" and (f == 0 and -20 or -58) or ({ 10, 44, 56 })[f + 1] -- jak szeroko rozkłada łapy
		local pod, prze, szcz = an == "tuli" and 0 or ({ 20, 34, 44 })[f + 1], an == "tuli" and (f == 0 and 14 or 18) or ({ 0, -7, -10 })[f + 1], an == "tuli" and 6 or ({ 8, 22, 34 })[f + 1]
		for q = -1, 1, 2 do m:m(q * 3, .4, 0, 4, 4.6, 4.4, c) m:m(q * 3, -1.4, 0, 4.2, 4.4, 1.6, cc) for i = -1, 1 do m:m(q * 3 + i * 1.2, -3.8, 0, .7, 1, .9, PAL.pazur) end end
		local b = m:at(0, 0, .36, 0, 1, prze)
		b:m(0, .2, 0, 9.4, 7.4, 6, c) b:m(0, 0, 5.4, 10.2, 7, 5, c) b:m(0, 0, 10, 8, 6, 1.6, cc) b:m(0, -3.6, 1, 6.2, .8, 6.4, cj)
		serce(b:at(0, -.44, .36), 0) b:m(0, 0, 9, 8.6, 7.4, 1.4, PAL.guzik)
		leb(b:at(0, -.1, 1.12, 0, 1, -prze - (an == "tuli" and -4 or 12)), szcz)
		for q = -1, 1, 2 do
			local r = b:at(q * .48, -.1, .92, q * (ro - 40), 1, 0, -q * pod)
			r:m(q * 3, 0, -1.7, 6.6, 3.4, 3.4, c) r:m(q * 7, -.1, -1.9, 3, 3.8, 3.8, cc) for i = -1, 1 do r:m(q * 9, i * 1.2, -1.2, 1.6, .7, .9, PAL.pazur) end r:m(q * 7.2, -2, -.8, 1.6, .5, 1.6, PAL.roz)
		end
		return R.duszek(m, { prog = .8, hatch = true })
	end
	local bob, gl, tul, nog, szcz = 0, 0, 0, {}, 0
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] gl = ({ 6, 8, 10, 8 })[f + 1]
	elseif an == "idzie" then local fa = f / 8 * 2 * pi bob = abs(sin(fa)) * .9 gl = sin(fa) * 6 + 4 for i = 1, 4 do nog[i] = sin(fa + ({ 0, pi, pi, 0 })[i]) end
	elseif an == "skok" then bob, tul, gl, szcz = 2, -16, -8, 20 nog = { 1.8, 1.8, -1.6, -1.6 }
	else bob, gl = -4.4, 12 + f * 5 end -- leży plackiem, łapy na boki
	for i = 1, 4 do
		local q, p, r = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1, nog[i] or 0
		if an == "lezy" then m:m(q * 6.6, p * 4.6, 0, 5, 3.2, 2.2, c) m:m(q * 9, p * 4.8, 0, 2, 3.6, 2.4, cc)
		else local y, z = p * 4.2 - r * 2.2, max(0, r) * 1 m:m(q * 3.3, y, z, 3.6, 3.9, 5.4, p < 0 and c or cc) m:m(q * 3.3, y - .9, z, 3.8, 4.8, 1.5, cc) for e = -1, 1 do m:m(q * 3.3 + e * 1.1, y - 3.6, z, .7, 1, .8, PAL.pazur) end end
	end
	local b = m:at(0, 0, (4.6 + bob) * .1, 0, 1, tul)
	b:m(0, 2.6, 0, 9.4, 8, 6.8, c) b:m(0, -2.6, -.4, 10, 7, 8, c) b:m(0, -1.6, 7.4, 6.4, 6, 1.4, cc) b:m(0, 2.6, 6.6, 6.4, 6, .8, cc) b:m(0, 6.9, 3.6, 2.4, 1.4, 2.2, cc) b:m(0, -5.6, .4, 9, 2, 5.4, PAL.guzik) b:m(0, -6.2, -.2, 4, 1.2, 3, PAL.guzik)
	leb(b:at(0, -.6, .22, 0, 1, gl), szcz)
	return R.duszek(m, { prog = .8, hatch = true })
end
-- wścibska sowa z lornetką; leci 4, pika 1, huka 2
function M.sowa(rot, an, f)
	local m = R.model(rot, 1.5)
	local c, cj, cc = PAL.bialyp, PAL.bialy, PAL.buryp
	local prze, pod, wt = 0, 0, 0
	if an == "leci" then pod = ({ 40, 8, -30, 6 })[f + 1] prze = 24 elseif an == "pika" then pod, prze, wt = 22, 62, 34 else pod, prze = 54 + f * 16, -6 end
	local b = m:at(0, 0, .3, 0, 1, prze)
	b:m(0, 0, 0, 5, 4.6, 5.6, c) b:m(0, 0, 1, 5.8, 5.2, 3.8, c) b:m(0, -2.6, .6, 3.8, .6, 4.4, cj) for i = 0, 2 do b:m(({ -1, .9, -.6 })[i + 1], -3, 1 + i * 1.3, .9, .3, .7, cc) end
	b:m(0, 2.6, -2.2, 3.6, 1.2, 3.6, cc) for q = -1, 1, 2 do b:m(q * 1.2, -.8, -1.6, 1, 1.4, 1.8, PAL.zlotoc) b:m(q * 1.2, -1.6, -2, 1.3, 1.8, .7, INK) end
	b:m(0, -3.3, 3.2, 3.6, 1.2, 1.2, PAL.latarnia) for q = -1, 1, 2 do b:m(q * 1, -4, 3, 1.5, 1.6, 1.6, PAL.stal) end -- lornetka na pasku
	local h = b:at(0, -.04, .56, 0, 1, -prze * .8)
	h:m(0, 0, 0, 6.6, 5.4, 4.6, c) for q = -1, 1, 2 do h:m(q * 1.6, -2.8, .5, 3, .6, 3.4, cj) h:m(q * 1.6, -3.2, 1.2, 2, .4, 2, PAL.zloto) h:m(q * 1.5, -3.5, 1.7, 1, .3, 1.1, INK) h:at(q * .24, -.1, .44, 0, 1, 0, q * 20):m(0, 0, 0, 1.4, 1.3, 2.4, cc) end
	h:m(0, -3.6, .3, 1, 1.2, 1.7, an == "huka" and f == 1 and PAL.czerj or PAL.zlotoc)
	for q = -1, 1, 2 do
		local w = b:at(q * .26, .06, .44, q * wt, 1, 0, -q * pod)
		w:m(q * 2.6, .4, -.4, 5.4, 4.4, .9, c) w:m(q * 6.4, .9, -.3, 3.4, 3.4, .8, cc) for i = 0, 2 do w:m(q * (1.6 + i * 2.4), 3, -.3, 1.7, 1.6, .7, i % 2 == 0 and cj or cc) end w:m(q * 8.4, 1.4, -.2, 1.4, 2, .6, cj)
	end
	return R.duszek(m, { prog = .45 })
end
-- gniazdo: worek z jajami rozpięty między pniami; f = drży, z = 2 pęka
function M.kokon(f, z)
	local o = R.model(0, 1.4)
	local d = ({ 0, .7, 0, -.7 })[f % 4 + 1]
	for q = -1, 1, 2 do local p = o:at(q * .95, .2, 0, 0, 1, 0, q * -7) p:m(0, 0, 0, 4, 4, 14, PAL.l3kora) p:m(q * .4, 0, 0, 5.4, 5, 2, PAL.l3kora) p:m(0, 0, 14, 2.8, 2.8, 2, PAL.karton) p:m(-q * 1.2, -1.8, 6, 1.6, .8, 3, PAL.mechj) end
	for i, q in { { -6, 12 }, { 6, 12.6 }, { -6.4, 3 }, { 6.4, 2.4 } } do o:at(q[1] * .1, -.02, q[2] * .1, 0, 1, 0, (i % 2 == 1 and 1 or -1) * (i < 3 and 34 or -26)):m(0, 0, 0, 7, .7, .7, PAP) end
	kr(o, d, 0, 1.4, 11 + d, 3, PAL.pustka) kr(o, d, 0, 4, 13 - d, 4.4, PAP) kr(o, d, 0, 8.2, 10.6, 2.8, PAL.pustka) kr(o, d * .6, 0, 10.8, 6.4, 2.2, PAP)
	for i = 0, 2 do o:at(d * .1, -.62, .36 + i * .22, 0, 1, 0, i % 2 == 0 and 14 or -12):m(0, 0, 0, 11, .6, .7, PAL.szaryj) end
	-- ślepia w środku i rozdarcie
	for i, q in { { -2.6, 5 }, { 1.6, 7 }, { .2, 3.2 }, { 3.4, 4.2 } } do for e = -1, 1, 2 do o:m(q[1] + e * .7 + d, -6.7, q[2] + (i + f) % 2 * .4, .9, .5, .9, PAL.czer) end end
	if z == 2 then o:m(-1 + d, -6.5, 2.6, 4.6, .7, 6, INK) o:m(-2 + d, -6.9, 4, 1, .5, 1, PAL.czerj) o:m(0 + d, -6.9, 6, 1, .5, 1, PAL.czerj) o:m(-3.4, -8.4, 0, 3.4, 2.4, 1.2, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- hrabia Hootula ----------
-- Skrzydła są peleryną: kąty a1, a2 (stopnie) zawijają je przed siebie albo rozkładają na boki, pod = jak wysoko uniesione.
local function skrzydlo(b, q, a1, a2, pod, c, cj, CZ, gr)
	local w = b:at(q * .47, .06, .92, q * a1, 1, 0, -q * pod)
	w:m(q * 3, 0, -8.6, 6.6, 1, 9.4, c) w:m(q * 3, -.75, -8, 6.2, .6, 8.4, CZ) w:m(q * 3, -.1, .4, 7, 1.8, 1.5, cj) for i = 0, 2 do w:m(q * (1 + i * 2.1), 0, -10.2 + (i % 2) * .5, 1.8, 1.1, 2, cj) end
	local v = w:at(q * .62, 0, 0, q * a2, 1, 0, -q * pod * .35)
	v:m(q * 2.8, 0, -7.2, 6, .95, 8, c) v:m(q * 2.8, -.7, -6.6, 5.6, .6, 7, CZ) v:m(q * 2.8, -.1, .3, 6.2, 1.6, 1.3, cj) for i = 0, 2 do v:m(q * (1 + i * 1.9), 0, -8.7 + (i % 2) * .5, 1.7, 1, 1.9, cj) end
	if gr then local u = v:at(q * .56, 0, 0, q * a2 * .5, 1, 0, -q * pod * .3) u:m(q * 2, 0, -4.8, 4.4, .9, 5.4, c) u:m(q * 2, -.7, -4.3, 4, .5, 4.6, CZ) u:m(q * 2, -.1, .2, 4.6, 1.3, 1.1, cj) for i = 0, 1 do u:m(q * (1.1 + i * 1.9), 0, -6, 1.6, .9, 1.6, cj) end u:m(q * 4.6, -.4, -.4, 1.4, .8, 1.8, PAL.pazur) end
end
-- an: stoi 4, idzie 8, skok 2, lot 4, nurek 1, ryczy 2, wicher 4, glowa 8, hu 2 (dyszy), wbity 2; ok = 2: oczy na czerwono
-- rozch 6 (skulony, a potem rozrywa pelerynę na boki), zamyk 6 (rozłożona i zatrzask przed sobą), krok 3 (figura walca), sunie 2 (sam ślizg), uklon 2, hipno 4 (wirujące ślepia), kasa 2 (rozdziawiony dziób), swit 6 (chowa się przed słońcem)
function M.hrabia(rot, an, f, ok, k)
	local m = R.model(rot, k or 2.75)
	local c, cj, cc, CZ = PAL.czarnyp, PAL.czarny, PAL.mrok, PAL.czerc
	local al, bl, ap, bp = -84, -84, -84, -84 -- zawinięta peleryna: lewe i prawe skrzydło
	local pl, pp, bob, prze, gl, obr, dz, s, wys, wnogi = 0, 0, 0, 0, 0, 0, 0, 0, 0, false
	local czuj = an ~= "stoi" and an ~= "idzie"
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] obr = f == 2 and 9 or 0
	elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .8 prze = 5 al, ap = -70 + s * 8, -70 - s * 8 bl, bp = -72, -72
	elseif an == "rozch" then
		al = ({ -90, -96, -100, 34, 14, 4 })[f + 1] bl = ({ -88, -92, -96, 20, 8, 4 })[f + 1] pl = ({ 0, -2, -4, 30, 16, 8 })[f + 1] ap, bp, pp = al, bl, pl
		prze, gl, bob, dz = ({ 8, 14, 18, -12, -8, -3 })[f + 1], ({ 6, 10, 14, -14, -8, 0 })[f + 1], ({ -.3, -.7, -1, 1, .6, 0 })[f + 1], f > 2 and 26 or 4
	elseif an == "zamyk" then
		al = ({ 26, 44, 56, -52, -98, -88 })[f + 1] bl = ({ 10, 18, 24, -30, -60, -78 })[f + 1] pl = ({ 14, 24, 30, 12, 0, 0 })[f + 1] ap, bp, pp = al, bl, pl
		prze, gl, dz = ({ -4, -8, -10, 14, 18, 8 })[f + 1], ({ -2, -6, -8, -4, -6, 0 })[f + 1], f == 3 and 34 or 8
	elseif an == "krok" then -- jedno skrzydło wysoko, drugie na biodrze, łapa w górze
		al, bl, pl = 6, -10, ({ 30, 52, 62 })[f + 1] ap, bp, pp = -60, -88, 0 s = ({ .5, 1, 1.3 })[f + 1] bob, prze, obr, gl = ({ .3, .8, 1.1 })[f + 1], -7, ({ -6, -12, -16 })[f + 1], -6
	elseif an == "sunie" then al, ap, bl, bp = 52 + f * 8, 52 + f * 8, 34, 34 pl = 6 + f * 8 pp, prze, s, gl, dz = pl, 24, -1.2, -16, 16
	elseif an == "uklon" then al, bl, pl = -92, -90, 0 ap, bp, pp = 16, 8, 22 + f * 4 prze, gl, s = 26 + f * 3, 4, -.8
	elseif an == "hipno" then al, ap, bl, bp = -30 + f % 2 * 6, -30 + f % 2 * 6, -64, -64 pl = 12 pp, prze, gl = pl, 15, -10 obr = ({ -5, 0, 5, 0 })[f + 1]
	elseif an == "kasa" then al, ap, bl, bp = 20, 20, -14, -14 pl = 40 + f * 8 pp, prze, gl, dz, bob = pl, 10, -30, 44 + f * 6, .6
	elseif an == "swit" then
		if f < 2 then al, bl, pl = 4, -8, 44 + f * 8 ap, bp, pp = -60, -40, 58 + f * 5 prze, gl, dz, obr = -14 - f * 3, -12, 34, -24
		elseif f < 4 then al, ap, bl, bp = -62, -62, -78, -78 pl = 52 + f % 2 * 6 pp, prze, gl, bob = pl, 18, 24, -.9
		else al, ap, bl, bp = -96, -96, -92, -92 pl = 34 + f % 2 * 6 pp, prze, gl, bob = pl, 34, 34, -1.6 end
	elseif an == "skok" then al, ap, bl, bp = 14, 14, 8, 8 pl = f == 0 and 46 or 24 pp, prze, wnogi, gl = pl, -14, true, 18 dz = 6
	elseif an == "lot" then pl = ({ 30, 6, -26, 4 })[f + 1] pp, al, ap, bl, bp, prze, wnogi = pl, 8, 8, 6, 6, 66, true gl = -44
	elseif an == "nurek" then al, ap, bl, bp, prze, wnogi, gl, pl, pp = 42, 42, 26, 26, 80, true, -40, 10, 10 dz = 14
	elseif an == "ryczy" then pl = 16 + f * 12 pp, al, ap, bl, bp, prze, gl, dz = pl, 4, 4, 4, 4, -8, -16 - f * 5, 18 + f * 10
	elseif an == "wicher" then al = ({ 40, 4, -34, -10 })[f + 1] ap, bl, bp = al, al * .6, al * .6 pl = 10 pp, prze, dz = pl, ({ -10, 0, 9, 3 })[f + 1], 10
	elseif an == "glowa" then obr = f * 45 al, ap = -64, -64 dz = 12
	elseif an == "hu" then al, ap, bl, bp = -40 + f * 12, -40 + f * 12, -50, -50 bob, dz, gl = f * .9, 10 + f * 24, -8 - f * 6
	else prze, wnogi, wys, al, ap, bl, bp, pl, pp, gl = 128, true, 8, 24, 24, 14, 14, -14 + f * 10, 4 - f * 10, 20 end
	-- łapy ze szponami
	local function lapa(o, q, y, z, t)
		local n = o:at(q * .25, y * .1, z * .1, 0, 1, t) n:m(0, 0, 0, 3, 3, 3.2, cj) n:m(0, -.6, -.2, 2.2, 3.6, 1.2, PAL.zlotoc) for i = -1, 1 do n:m(i * 1.2, -2.8, -.2, .9, 2.2, 1.1, PAL.zlotoc) n:m(i * 1.2, -4.2, -.3, .7, 1, 1.3, PAL.pazur) end
	end
	if not wnogi then for q = -1, 1, 2 do lapa(m, q, -s * q * 2, max(0, s * q) * 1.4 + .3, 0) end end
	local b = m:at(0, 0, (3 + bob + wys) * .1, 0, 1, prze)
	if wnogi then for q = -1, 1, 2 do if an == "skok" then lapa(b, q, -2.4, -2.6, -34) elseif an == "wbity" then lapa(b, q, (f * 2 - 1) * q * 1.4, -3, 10) else lapa(b, q, 1, -2.6, 40) end end end
	b:m(0, .2, 0, 8.4, 7.4, 2.4, c) b:m(0, .2, 2, 9.6, 8.2, 5.6, c) b:m(0, .2, 7.4, 8.4, 7, 2, c)
	-- pierzasty brzuszek, bordowa kamizelka ze złotymi guzikami, żabot i klejnot
	b:m(0, -4.1, .6, 6.4, .9, 6.6, PAL.popielb) for r = 0, 1 do for i = -1, 1 do b:m(i * 1.9 + r * .9 - .4, -4.7, 1 + r * 1.5, 1, .4, .8, PAL.bialyp) end end
	for q = -1, 1, 2 do b:m(q * 2.6, -4.5, 2.4, 2.6, .8, 5, CZ) end for i = 0, 1 do b:m(-1.1, -5, 3 + i * 1.8, .8, .5, .8, PAL.zloto) end
	b:m(0, -4.9, 6.4, 3.4, 1.1, 2.4, PAP) b:m(0, -5.2, 5, 2.2, .9, 1.6, PAP) b:m(0, -5.8, 7, 1.7, .6, 1.7, PAL.zloto) b:m(0, -6.1, 7.4, .9, .4, .9, PAL.czerj)
	local t = b:at(0, .36, .14, 0, 1, 34) for q = -1, 1 do t:m(q * 2, 0, -5.4 + abs(q), 2, 1.1, 6.4, q == 0 and c or cj) end
	-- stojący kołnierz
	for q = -1, 1, 2 do local w = b:at(q * .44, .16, .84, q * 24, 1, -8, q * 14) w:m(0, 0, 0, 1.1, 6.4, 7.4, c) w:m(-q * .7, 0, .3, .5, 5.8, 6.6, CZ) w:m(0, -2, 7.2, 1.1, 2.4, 1.6, c) end
	b:at(0, .42, .84, 0, 1, -12):m(0, 0, 0, 7.6, 1, 6.4, c)
	skrzydlo(b, -1, al, bl, pl, c, cj, CZ, al > -30) skrzydlo(b, 1, ap, bp, pp, c, cj, CZ, ap > -30)
	-- głowa: szerokie szlary, złote ślepia, monokl, wdowi szpic i rogi z piór
	local h = b:at(0, -.06, .94, obr, 1, gl)
	h:m(0, 0, 0, 9.6, 7.8, 7, c) h:m(0, .2, 6.6, 7.6, 6.2, 1.3, c) h:m(0, -.2, .8, 10.4, 6.4, 4.6, c)
	local OK = ok == 2 and PAL.czerj or PAL.zloto
	for q = -1, 1, 2 do
		h:m(q * 2.4, -4, .8, 4.6, .8, 5.2, PAL.popielb) h:m(q * 2.4, -4.2, 1.6, 3.6, .7, 3.6, PAL.bialyp)
		if an == "hipno" then -- pierścienie w oczach, co klatkę na zmianę
			local a, d = PAL.czer, PAP if f % 2 == 1 then a, d = d, a end
			h:m(q * 2.4, -4.7, .9, 4.8, .5, 4.8, a) h:m(q * 2.4, -4.95, 1.7, 3.2, .4, 3.2, d) h:m(q * 2.4, -5.15, 2.4, 1.8, .4, 1.8, a) h:m(q * 2.4, -5.35, 2.9, .8, .4, .8, INK)
		else h:m(q * 2.3, -4.6, 1.9, 2.9, .5, 2.9, OK) h:m(q * 2.2, -4.9, 2.7, 1.2, .4, 1.4, INK) h:m(q * 1.8, -5.1, 3.6, .6, .3, .6, PAP) end
		if not czuj then h:m(q * 2.3, -5, 3.7, 3.2, .5, 1.3, cj) end -- znudzone powieki
		h:at(q * .22, -.46, .56, 0, 1, 0, q * (czuj and 24 or 10)):m(0, 0, 0, 4.2, .9, 1.2, INK)
		local r = h:at(q * .36, .02, .68, 0, 1, -8, q * 20) r:m(0, 0, 0, 2.6, 2.2, 3, c) r:m(0, 0, 2.8, 1.8, 1.6, 2.4, cj) r:m(0, 0, 5, 1, 1, 1.4, cc) r:m(0, -1.1, .4, 1.2, .4, 2.6, CZ)
	end
	h:m(0, -4.2, 5.6, 2.6, .6, 1.6, INK) h:m(0, -4.3, 4.6, 1.2, .6, 1.4, INK)
	for _, q in { { 0, 4.6, 3.6, .5 }, { 0, 1.5, 3.6, .5 }, { 1.7, 1.8, .5, 3.2 }, { -1.7, 1.8, .5, 3.2 } } do h:m(2.3 + q[1], -5.2, q[2], q[3], .5, q[4], PAL.blyskj) end h:m(4.4, -4.6, -.6, .4, .4, 2.6, PAL.zloto) -- monokl z łańcuszkiem
	h:m(0, -4.9, 1.4, 2, 1.6, 2, PAL.zlotoc) h:m(0, -5.9, .9, 1.4, 1.2, 1.8, PAL.zloto)
	if dz > 3 then local d = h:at(0, -.42, .1, 0, 1, dz) d:m(0, -.8, -.7, 1.6, 1.8, .9, PAL.zlotoc) h:m(0, -4.7, .3, 1.7, .6, 1.2, PAL.czerj) end
	for q = -1, 1, 2 do h:m(q * 1, -5.3, .1, .7, .6, 1.6, PAP) end -- kły, na pokaz
	return R.duszek(m, { prog = .42 * 2.4, hatch = true })
end

-- ---------- co zostaje z hrabiego o świcie ----------
local function sowiatko(o, mach)
	local c, cj = PAL.popielp, PAL.popiel
	for q = -1, 1, 2 do o:m(q * 1, -.4, 0, 1, 1.8, .7, PAL.zlotoc) end
	kr(o, 0, 0, .6, 5.4, 4.4, c) o:m(0, -2.3, 1, 3.2, .7, 3, PAL.popielb) kr(o, 0, 0, 4.4, 6, 3.6, c) kr(o, 0, 0, 7.8, 4, .9, cj)
	for q = -1, 1, 2 do
		o:m(q * 1.4, -2.8, 4.7, 2.5, .6, 2.9, PAP) o:m(q * 1.3, -3.1, 5.1, 1.5, .4, 1.9, PAL.zloto) o:m(q * 1.2, -3.35, 5.5, .8, .3, 1.1, INK)
		o:at(q * .22, 0, .84, 0, 1, 0, q * 26):m(0, 0, 0, 1, 1, 1.9, c)
		if mach then o:at(q * .24, 0, .36, 0, 1, 0, -q * mach):m(q * 2.2, 0, 0, 4.6, 3, 1, cj) else o:at(q * .27, 0, .4, 0, 1, 0, -q * 14):m(0, 0, -2.6, 1, 2.8, 3.2, cj) end
	end
	o:m(0, -3.4, 4.6, 1, 1, 1.2, PAL.zloto)
	-- za duży monokl po dorosłym
	for i = 0, 1 do o:m(1.5, -3.7, 4.2 + i * 3.4, 3.4, .4, .5, PAL.blyskj) o:m(1.5 + (i * 2 - 1) * 1.7, -3.7, 4.2, .5, .4, 3.8, PAL.blyskj) end
end
-- peleryna na kupce: f 0-1 leży, 2-3 coś się pod nią rusza, 4-5 wygląda spod niej sowiątko
function M.plaszcz(f)
	local o = R.model(45, 2.7)
	local r, h = f == 2 and .7 or f == 3 and -.7 or 0, f > 1 and f < 4 and 1.35 or 1
	kr(o, 0, 0, 0, 13, 1.4, PAL.czerc) kr(o, r, .4, 1, 11, 2 * h, PAL.czarnyp) for i = 0, 6 do local a = i * .9 + .3 o:at(cos(a) * .56, sin(a) * .5, 0, math.deg(a)):m(0, 0, 0, 3.4, 2.6, 1.6 + i % 2, i % 3 == 0 and PAL.czerc or PAL.czarnyp) end
	if f < 4 then kr(o, r * 2, .4, 2.6 * h, 7, 1.8 * h, PAL.czarnyp) o:m(r * 2 + .6, .2, 4.2 * h, 3.6, 3.2, .9 * h, PAL.czarny) else sowiatko(o:at(0, .02, f == 4 and .06 or .2, 0, 1.1)) o:m(0, -3.8, 2, 7, 1.4, 1.6, PAL.czarnyp) end
	-- żabot z klejnotem leży z przodu, a kołnierz sterczy z tyłu
	o:m(3.4, -5.4, 1.2, 3, 2, 1.2, PAP) o:m(3.4, -6, 2.2, 1.3, 1.2, .8, PAL.czerj) for q = -1, 1, 2 do o:at(q * .34, .44, .2, q * 24, 1, -20, q * 16):m(0, 0, 0, 4.4, .9, 4, PAL.czarnyp) end
	return R.duszek(o, { prog = .8 })
end
-- odlatujące sowiątko; f 0-3 macha
function M.sowiatko(rot, f) local o = R.model(rot, 3) sowiatko(o:at(0, 0, 0, 0, 1, 14), ({ 40, 8, -30, 4 })[f % 4 + 1]) return R.duszek(o, { prog = .8 }) end

-- ---------- pociski ----------
-- pióro wbite w ziemię: 0 stoi, 1 drży, bo zaraz wróci do właściciela
function M.wbite(f) local o = R.model(35, 1.75) local b = o:at(0, 0, 0, 0, 1, -14, f == 1 and 14 or 6) b:m(0, 0, 0, .8, .8, 9, PAL.popielb) b:m(0, -.1, 2.4, 3, .5, 6, PAL.czarnyp) b:m(0, -.1, 7.6, 1.8, .5, 2.2, f == 1 and PAL.czerj or PAL.czerc) kr(o, 0, 0, 0, 3, .6, PAL.l3kora) return R.duszek(o, { prog = .5 }) end
function M.pioro(f, k) local o = R.model(f * 45, k or 1.75) local b = o:at(0, 0, .35, 0, 1, 0, f % 2 * 16 - 8) b:m(0, 0, 0, .8, 9, .8, PAL.popielb) b:m(0, -.6, .1, 3, 6.4, .5, PAL.czarnyp) b:m(0, -3.4, .1, 2, 2, .55, PAL.czerc) b:m(0, 3, .1, 2, 1.4, .5, PAL.czarny) b:m(0, -5, 0, 1, 1.2, .9, PAL.stalj) return R.duszek(o, { prog = .5 }) end
-- nietoperzyk, który goni kotka
function M.nietop(f)
	local o = R.model(45, 1.7) local a = ({ 34, 8, -26, 8 })[f % 4 + 1]
	o:m(0, 0, 2, 3.2, 3.4, 3, PAL.fioletc) o:m(0, 0, 3.4, 3.8, 3, 2.2, PAL.fioletc) for q = -1, 1, 2 do
		o:m(q * 1.3, 0, 5.4, 1.1, 1.1, 1.8, PAL.fioletc) o:m(q * .9, -1.6, 3.8, .9, .5, 1.1, PAL.czerj) o:m(q * .6, -1.7, 2.2, .5, .4, .8, PAP)
		local w = o:at(q * .14, 0, .42, 0, 1, 0, -q * a) w:m(q * 2.2, 0, 0, 4.2, 3.6, .7, PAL.fiolet) w:m(q * 5, .4, 0, 2.2, 2.8, .7, PAL.fiolet) w:m(q * 3, 0, .5, 6, .7, .5, PAL.fioletc)
	end
	return R.duszek(o, { prog = .45 })
end
function M.kolec(f) local o = R.model(f * 45, 1.6) o:m(0, 0, 3, 1.1, 6, 1.1, PAL.buryp) o:m(0, -3.4, 3.1, .8, 2, .8, PAL.krem) o:m(0, 3, 3, 1.4, 1, 1.4, PAL.wrogc) return R.duszek(o, { prog = .5 }) end
-- sidła: 0-2 czekają rozwarte (1 = błysk), 3 zatrzaśnięte, 4-7 lecą zamknięte
function M.sidlo(f)
	local o = R.model(20, 1.45)
	o:m(0, 0, 0, 2.4, 2.4, .9, PAL.czer) o:m(0, 0, 0, 9, 1.4, .6, PAL.latarnia) for i = 0, 3 do o:m(5.6 + i * 1.3, (i % 2) * .8, 0, 1.2, .8, .6, PAL.stal) end
	for q = -1, 1, 2 do
		local w = o:at(0, 0, .05, 0, 1, q * (f > 3 and 74 or f == 3 and 82 or 8))
		for i = 0, 4 do local a = i * pi / 4 local x, y = cos(a) * 4.8, q * sin(a) * 4.8 w:m(x, y, 0, 2.6, 2.6, .9, f == 1 and PAL.blyskj or PAL.stal) w:m(x * .84, y * .84, .8, .8, .8, 1.6, PAL.stalj) end
	end
	return R.duszek(o, { prog = .5 })
end
-- para ślepi w ciemności: 0 zmrużone, 1 żółte, 2 czerwone (tu zaraz zapikuje)
function M.oczy(f)
	local o = R.model(45, 2.75)
	for q = -1, 1, 2 do o:m(q * 2.4, 0, 14, 3.4, .6, f == 0 and .8 or 3.2, f == 2 and PAL.czer or PAL.zloto) if f > 0 then o:m(q * 2.2, -.4, 14.9, 1.2, .4, 1.6, f == 2 and PAL.blyskj or INK) end end
	return R.duszek(o, { prog = .5, cien = false })
end

function M.swietlik(f) local o = R.model(0, 1) o:m(0, 0, 0, 1.6 + f, 1.6 + f, 1.6 + f, f == 1 and PAL.blyskj or PAL.l3lampa) return R.duszek(o, { prog = .5, cien = false }) end

-- ---------- rzeczy krainy ----------
-- skrzynia: wydrążony pień z okuciem i porożem na wieku
function M.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.75 or 1.25)
	local a, b, me = uk and PAL.czarnyp or PAL.l3kora, zl and PAL.zloto or uk and PAL.oslonac or PAL.kanalj, zl and PAL.czerc or PAL.mechj
	o:m(0, 0, 0, 15.6, 9, 6.6, a) o:m(0, 0, 1, 16.4, 10.4, 4.6, a) for q = -1, 1, 2 do o:m(q * 8.3, 0, 1.4, .5, 6.6, 4, PAL.karton) o:m(q * 8.6, 0, 2.4, .4, 3.4, 2, PAL.kartonc) o:m(q * 4.6, 0, 0, 1.8, 11.2, 6.8, b) end
	o:m(-1.6, -5.4, .6, 2.6, .6, 1.6, me) o:m(7, -4.4, 0, 2.4, 2, 1, me) for i = 0, 1 do o:m(-6.8 + i * 1.4, -5.2, 0, .6, .6, 1.4 + i * .6, PAL.krem) o:m(-6.8 + i * 1.4, -5.2, 1.4 + i * .6, 1.6, 1.6, .8, uk and PAL.oslona or PAL.czer) end
	if e > 0 then o:m(0, 0, 6.2, 13, 7.6, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 6.9, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .66, 0, 1, e * -27)
	w:m(0, -5, 0, 15.6, 9.6, 2.2, a) w:m(0, -5, 2, 14.6, 6.6, 1.5, a) for q = -1, 1, 2 do w:m(q * 4.6, -5, 0, 1.9, 10.6, 3.8, b) end w:m(-1, -4.4, 3.4, 5.4, 4, .8, me) w:m(6.6, -6, 2.2, 2, 3, .7, me)
	for q = -1, 1, 2 do local r = w:at(q * .16, -.5, .36, 0, 1, 0, q * 30) r:m(0, 0, 0, 1, 1, 4, PAL.krem) r:m(q * .9, 0, 2, 2, .8, .8, PAL.krem) r:m(0, 0, 4, .7, .7, 1.4, PAP) end
	w:m(0, -10, -1.8, 3.2, .9, 3.6, zl and PAL.czer or PAL.zloto) w:m(0, -10.5, -.8, 1, .4, 1.3, INK)
	return R.duszek(o, { prog = .5 })
end
-- krata: ostrokół z zaostrzonych świerków spięty cierniem; e = wysokość 0..6
function M.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 5, 10, .9, PAL.l3kora) o:m(0, 0, .9, 3.6, 9.4, .4, PAL.l3iglyc)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.4
	for i = -1, 1 do local d = i == 0 and 1.6 or 0 o:m(0, i * 3.3, 0, 3, 3, h + d, i == 0 and PAL.pien or PAL.l3kora) o:m(0, i * 3.3, h + d, 1.9, 1.9, 1.6, PAL.karton) o:m(0, i * 3.3, h + d + 1.6, .9, .9, 1.4, PAL.kartonj) if h > 8 then o:m(-1.6, i * 3.3 + .5, 3 + (i + 1) * 4, .5, 1.6, 2.6, PAL.mechj) end end
	for z = 5, h, 8 do o:m(0, 0, z, 3.8, 10, 1.3, PAL.skora) o:m(1.9, (z % 3) * 2 - 2, z - .4, .8, 2, 2.2, PAL.czerc) end
	if sr and e > 4 then o:m(2, 0, h * .55, 1, 5.4, 5, PAL.popielb) for q = -1, 1, 2 do o:m(2.6, q * 1.3, h * .55 + 1.8, .5, 1.9, 1.9, PAL.zloto) o:m(2.9, q * 1.3, h * .55 + 2.2, .4, .8, 1, INK) o:m(2, q * 2.2, h * .55 + 4.8, .9, 1.2, 1.8, PAL.czarnyp) end o:m(2.8, 0, h * .55 + .8, .8, .9, 1.4, PAL.zlotoc) end
	return R.duszek(o, { prog = .5 })
end
-- ukryty mur: stos omszałych kłód; u = ile razy oberwał
function M.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 3 do for i = 0, 2 - w // 2 do
		if not (u == 1 and w > 2) and not (u > 1 and w > 0 and (w + i) % 2 == 0) then
			local x, z = (i - (2 - w // 2) / 2) * 6.4, w * 5.2 local y = (w * 3 + i * 5) % 4 - 2
			o:m(x, y, z, 6, 40, 5.6, (w + i) % 2 == 0 and PAL.l3kora or PAL.pien) o:m(x, y, z + .9, 7, 40, 3.8, (w + i) % 2 == 0 and PAL.l3kora or PAL.pien)
			for q = -1, 1, 2 do o:m(x, y + q * 20.1, z + .9, 4.6, .4, 3.8, PAL.karton) o:m(x, y + q * 20.3, z + 1.9, 2, .4, 1.7, PAL.kartonc) end
			o:m(x, y + (w * 7 + i * 11) % 20 - 10, z + 5.5, 5, 9, .8, (w + i) % 3 == 0 and PAL.mech or PAL.mechj)
		end
	end end
	for _, q in { { -13, 7 }, { 2, 14 }, { 11, 4 } } do o:m(10, q[1], q[2] * .7, .5, 1, 5, INK) end
	for i = 0, 2 do o:m(10.4, -8 + i * 7, 0, 2.4, 2.4, 1.8, PAL.krem) o:m(10.4, -8 + i * 7, 1.8, 4, 4, 1.2, PAL.grzyb) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie: 1 szyszki w igliwiu, 2 muchomory, 3 kokon, 4 spróchniały pieniek
M.RUP = { 1, 2, 3, 4, 1 }
M.RUPKOL = { { PAL.l3kora, PAL.karton, PAL.l3iglyc }, { PAL.czer, PAL.krem, PAP }, { PAP, PAL.pustka, PAL.szaryj }, { PAL.l3kora, PAL.pien, PAL.mechj } }
function M.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		o:m(0, 0, 0, 13, 9, 1.4, PAL.l3iglyc) o:m(0, 0, 0, 9, 13, 1.4, PAL.l3iglyc) o:m(0, 0, 1.4, 8, 8, 1.2, PAL.l3igly)
		for i = 0, 3 + f do local a = i * 2.2 + f local r = i == 0 and 0 or 3.4 local b = o:at(cos(a) * r * .1, sin(a) * r * .1, i == 0 and .24 or .13, i * 50, 1, 78) b:m(0, 0, 0, 2.6, 2.6, 3.4, PAL.l3kora) b:m(0, 0, .9, 3.4, 3.4, 1.6, PAL.pien) b:m(0, 0, 3.2, 1.6, 1.6, 1.4, PAL.karton) end
	elseif typ == 2 then
		for i, q in { { 0, 1.4, 7, 9 }, { -4.6, -2, 4, 6 }, { 4.4, -2.4, 3, 5 } } do if i <= f + 1 then kr(o, q[1], q[2], 0, q[4] * .36, q[3], PAL.krem) kr(o, q[1], q[2], q[3], q[4], 2, PAL.czer) kr(o, q[1], q[2], q[3] + 2, q[4] * .7, 1.4, PAL.czer) o:m(q[1] - q[4] * .2, q[2] - q[4] * .28, q[3] + 2, q[4] * .2, q[4] * .2, 1.6, PAP) o:m(q[1] + q[4] * .24, q[2] - q[4] * .1, q[3] + 2.4, q[4] * .16, q[4] * .16, 1.2, PAP) o:m(q[1], q[2], q[3] + 3.4, q[4] * .2, q[4] * .2, .4, PAP) end end
	elseif typ == 3 then
		kr(o, 0, 0, 0, 7, 2, PAL.pustka) kr(o, 0, 0, 1.6, 9.6, 6 + f, PAP) kr(o, 0, 0, 7.4 + f, 6.4, 2.6, PAL.pustka) o:m(0, 0, 10 + f, 1, 1, 3, PAP)
		for i = 0, 2 do o:at(0, -.46, .26 + i * .2, 0, 1, 0, i % 2 == 0 and 16 or -14):m(0, 0, 0, 8, .5, .6, PAL.szaryj) end if f == 2 then o:m(1.6, -4.8, 3, 1.6, .5, 2.6, PAL.popielp) end
	else
		kr(o, 0, 0, 0, 12, 5 + f, PAL.l3kora) kr(o, 0, 0, 5 + f, 9.6, .5, INK) for i = 0, 3 do local a = i * pi / 2 + f o:m(cos(a) * 4.8, sin(a) * 4.8, 4 + f, 3, 3, 1.6 + i % 3 * 1.3, PAL.l3kora) end o:m(-4, -4, 0, 4, 3, 2, PAL.mechj) o:m(1.6, -6, 2.6, 3.2, 1.6, .9, PAL.krem) o:m(1.6, -5.8, 3.4, 2.2, 1.4, .5, PAL.grzyb)
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: sejf z pnia, żelazne obręcze, kocie uszy; stan 0 zamknięty, 1 fale (oczy świecą), 2..5 otwiera się
function M.strongbox(stan, f)
	local o = R.model(0, 1.95)
	kr(o, 0, 0, 0, 21, 1.6, PAL.kanalc) for _, q in { { -8, -5 }, { 8, -4 }, { 7, 6 }, { -7, 6 } } do o:m(q[1], q[2], 0, 4, 4, 2.6, PAL.l3kora) end
	kr(o, 0, 0, 1.6, 16, 9, PAL.l3kora) for z = 0, 1 do kr(o, 0, 0, 2.8 + z * 5, 16.8, 1.4, PAL.kanalj) end o:m(-5.6, -5.4, 4.6, 3, 1, 2.6, PAL.mechj)
	-- pyszczek zamka
	o:m(0, -8, 3.4, 7, 1.6, 6, PAL.stal) for q = -1, 1, 2 do o:m(q * 1.8, -9, 6.2, 1.7, .5, 1.9, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.czerj) or INK) o:m(q * 2.4, -8, 9.4, 1.9, 1.6, 1.8, PAL.stal) for i = 0, 1 do o:m(q * 4.4, -8.8, 4.4 + i * 1.2, 2.6, .3, .4, PAL.stalj) end end o:m(0, -9, 5, 1.2, .6, 1, PAL.roz) o:m(0, -9, 3.8, .8, .5, 1.1, INK)
	if stan > 1 then kr(o, 0, 0, 10.6, 13, .8, PAL.zloto) for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 3.6, sin(a) * 3.6, 11.4, 2.2, 2.2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .74, 1.06, 0, 1, max(0, stan - 1) * -26)
	kr(w, 0, -7.4, 0, 17, 2, PAL.pien) kr(w, 0, -7.4, 2, 13, 1, PAL.karton) kr(w, 0, -7.4, 3, 8, .4, PAL.kartonc) kr(w, 0, -7.4, .3, 17.8, 1.1, PAL.kanalj) for q = -1, 1, 2 do w:m(q * 5.4, -7.4, 2.6, 3.4, 3, 3, PAL.pien) w:m(q * 5.4, -7.4, 5.4, 2, 1.8, 1.8, PAL.pien) end w:m(-2.4, -5, 3, 4, 4, .8, PAL.mechj)
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: porośnięty pień z ością na talerzu i wyrzeźbionym kotem; stan 0 czeka, 1 płonie, 2 zgasł
function M.oltarz(stan, f)
	local o = R.model(0, 1.75)
	for i = 0, 5 do local a = i * pi / 3 + .4 o:at(cos(a) * .9, sin(a) * .8, 0, i * 60 + 23):m(0, 0, 0, 6, 3, 2, PAL.l3kora) end
	kr(o, 0, 0, 0, 17, 7.6, PAL.l3kora) kr(o, 0, 0, 7.6, 18.4, 1.6, PAL.pien) kr(o, 0, 0, 9.2, 15.6, .6, PAL.karton) kr(o, 0, 0, 9.8, 9, .2, PAL.kartonc) o:m(-6, -6, 5, 4, 1.6, 3, PAL.mechj) o:m(6.6, -4.6, 7, 3, 3, 2.8, PAL.mech)
	o:m(0, -2.6, 10, 11, 5.6, .8, PAL.niebj) o:m(0, -2.6, 11, 9, 1, 1, PAP) for i = -2, 2 do o:m(i * 1.6, -2.6, 11, .7, 4.4 - abs(i) * .6, .8, PAP) end o:m(-5, -2.6, 11, 2.6, 2.6, 1.6, PAP) o:m(-5.4, -3.9, 11.8, .7, .3, .7, INK) o:m(5, -2.6, 11, 1, 4, 1, PAP)
	-- rzeźbiony kot z żołędziem na głowie
	local k = stan == 1 and PAL.czarnyp or PAL.wieko
	o:m(0, 5, 9.8, 6.4, 4.8, 7.4, k) o:m(0, 2.6, 10.6, 3.6, .6, 4.6, PAL.karton) o:m(0, 4.6, 17, 7.6, 5.8, 5.4, k) o:m(0, 1.6, 18, 3, .6, 1.6, PAL.karton)
	for q = -1, 1, 2 do o:m(q * 2.6, 4.6, 22.2, 2.2, 2.2, 2.4, k) o:m(q * 1.8, 1.5, 19.6, 1.6, .5, 1.5, stan == 1 and (f % 2 == 0 and PAL.czer or PAL.czerj) or stan == 0 and PAL.zloto or INK) o:m(q * 7, 2.4, 9.8, 2.6, 2.6, 4 - (q + 1) * .6, PAL.krem) if stan < 2 then o:m(q * 7, 2.4, 13.6 - (q + 1) * .6, 1.2, 1.2, 1.2 + f % 2 * .8, stan == 1 and PAL.czerj or PAL.zloto) end end
	o:m(0, 4.6, 22.4, 2.6, 2.6, 1.8, PAL.pien) o:m(0, 4.6, 24.2, 1.8, 1.8, 1.4, PAL.mechj)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do obozu: pień z deską, latarenką i małą sówką, która śpi
function M.powrot()
	local o = R.model(20, 1.35)
	o:m(0, 0, 0, 7, 6, 1.8, PAL.kanalc) o:m(0, 0, 0, 2.8, 2.8, 21, PAL.l3kora) o:m(1, -1.7, 13, 15, 1.4, 5.4, PAL.wieko) o:m(9.4, -1.7, 14.2, 2.6, 1.4, 3, PAL.wieko) o:m(-3, -1.8, 18.2, 7, 1.6, .8, PAL.mechj)
	o:m(-1, -2.6, 14.2, 3, .5, 2, PAL.krem) for i = -1, 1 do o:m(-1 + i * 1.5, -2.6, 16.6, 1, .5, 1, PAL.krem) end
	o:m(-4, 0, 19.4, 6, 1.2, 1.2, PAL.l3kora) o:m(-6.6, 0, 16.6, .5, .5, 3, INK) o:m(-6.6, 0, 13.6, 2.8, 2.8, 3.4, PAL.swiatlo) o:m(-6.6, 0, 16.8, 3.4, 3.4, .9, PAL.latarnia) o:m(-6.6, 0, 12.8, 3.4, 3.4, .9, PAL.latarnia)
	o:m(0, 0, 21, 4.4, 3.8, 5, PAL.bialyp) o:m(0, -2, 21.6, 3, .5, 2.4, PAL.bialy) for q = -1, 1, 2 do o:m(q * 1, -2.1, 24.2, 1.4, .4, .5, INK) o:m(q * 1.5, 0, 26, 1, 1, 1.4, PAL.buryp) end o:m(0, -2.3, 23.4, .7, .7, .9, PAL.zlotoc)
	return R.duszek(o, { prog = .5 })
end
M.SCHOWKI = {
	{ n = "HOLLOW STUMP", dz = "drewno", rys = function(e)
		local o = R.model(16, 1.25)
		kr(o, 0, 0, 0, 12, 7, PAL.l3kora) o:m(6.4, -1, 0, 4, 3, 2, PAL.l3kora) o:m(-5, -4, 0, 4, 3, 1.8, PAL.l3kora) o:m(0, -5.9, 1.2, 4.6, .8, 4.2, e == 1 and PAL.zloto or INK) o:m(3.6, -4.8, 4, 2.6, 1.4, 1.4, PAL.mechj)
		if e == 1 then kr(o, 0, 0, 7, 9, .4, INK) o:at(.9, -.5, 0, 20, 1, 0, 20):m(0, 0, 0, 7, 7, 1.4, PAL.pien) o:m(1, -8, 0, 2.6, 2.6, 1, PAL.zloto) else kr(o, 0, 0, 7, 11, 1.4, PAL.pien) kr(o, 0, 0, 8.4, 7, .4, PAL.karton) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "OLD NEST", dz = "karton", rys = function(e)
		local o = R.model(0, 1.25)
		for i = 0, 8 do local a = i * pi / 4.5 o:at(cos(a) * .56, sin(a) * .5, (i % 3) * .1, i * 40 + 90):m(0, 0, 0, 6.4, 2, 2, i % 2 == 0 and PAL.l3kora or PAL.wieko) end o:m(0, 0, 0, 10, 9, 1.4, PAL.pien) o:m(-6, 3, 2, 3, 1, .7, PAL.l3dabj)
		if e == 1 then o:m(0, 0, 1.4, 6, 5, .8, PAL.zloto) o:m(3, -2, 1.6, 2.6, 2.4, 1, PAP) o:m(-3.4, 2, 1.6, 2.2, 2, .8, PAP) else for i, q in { { -2.2, .6 }, { 2.2, 1 }, { 0, -2 } } do kr(o, q[1], q[2], 1.2, 3.8, 2.6, i == 2 and PAL.oslonaj or PAP) kr(o, q[1], q[2], 3.8, 2.4, 1, i == 2 and PAL.oslonaj or PAP) o:m(q[1] + .8, q[2] - 1.9, 2.4, .7, .3, .7, PAL.bury) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "LOST BACKPACK", dz = "szmata", rys = function(e)
		local o = R.model(-16, 1.25) local b = o:at(0, 0, 0, 0, 1, -8)
		b:m(0, 0, 0, 10, 6, 9, PAL.guzik) b:m(0, -3.6, 1, 6.4, 1.6, 4.6, PAL.pasek) b:m(0, -4.5, 3.4, 1.4, .5, 1.4, PAL.zloto) for q = -1, 1, 2 do b:m(q * 5.6, 0, 1, 1.8, 4, 4.4, PAL.pasek) b:m(q * 3, -3.1, 5, 1.1, .6, 4, PAL.skoraj) end b:m(0, 0, -.2, 11, 3.4, 3, PAL.czerc)
		if e == 1 then b:m(0, 0, 9, 8, 4.6, .4, INK) b:m(-1.6, 0, 9, 3, 2.6, 1.4, PAL.zloto) b:m(2, .4, 9, 2.4, 2, 2.4, PAP) b:at(0, .3, .9, 0, 1, -110):m(0, -3, 0, 10.4, 6.4, 1.2, PAL.guzik) else b:m(0, -.3, 9, 10.6, 6.8, 1.4, PAL.guzik) b:m(0, 0, 10.4, 11, 3, 2.6, PAL.skoraj) for q = -1, 1, 2 do b:m(q * 3.6, 0, 10.2, 1, 3.4, 3, PAL.skora) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "WEBBED BUNDLE", dz = "szmata", rys = function(e)
		local o = R.model(24, 1.25)
		if e == 1 then for i = 0, 3 do o:at(cos(i * 1.6) * .5, sin(i * 1.6) * .4, 0, i * 70, 1, 10):m(0, 0, 0, 5, 3, 1.4, PAP) end o:m(0, 0, .4, 6, 5, 1.2, PAL.zloto) o:m(2, -2, 0, 2.4, 2, 2, PAL.bury) else kr(o, 0, 0, 0, 11, 2.4, PAL.pustka) kr(o, 0, 0, 2, 13, 4.6, PAP) kr(o, 0, 0, 6.6, 9, 2, PAL.pustka) for i = 0, 1 do o:at(0, -.62, .28 + i * .28, 0, 1, 0, 16 - i * 30):m(0, 0, 0, 11, .6, .7, PAL.szaryj) end o:at(.2, -.5, .5, 0, 1, 30, 20):m(0, 0, 0, 1.6, 1.4, 6, PAL.skora) o:m(-2.4, -6.4, 3.4, 2, .6, 1.8, PAL.bury) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "PINE CONE PILE", dz = "osc", rys = function(e)
		local o = R.model(0, 1.25)
		kr(o, 0, 0, 0, 14, 1.4, PAL.l3iglyc)
		for i = 0, (e == 1 and 4 or 8) do local a = i * 2.4 local r = e == 1 and 5.4 or i < 5 and 3.8 or i < 8 and 1.8 or 0 local z = e == 1 and 1 or i < 5 and 1 or i < 8 and 3.8 or 6.2 local b = o:at(cos(a) * r * .1, sin(a) * r * .1, z * .1, i * 50, 1, 70) b:m(0, 0, 0, 2.8, 2.8, 3.4, PAL.l3kora) b:m(0, 0, .8, 3.7, 3.7, 1.7, PAL.pien) b:m(0, 0, 3.2, 1.7, 1.7, 1.4, PAL.karton) end
		if e == 1 then o:m(0, 0, 1.4, 6, 6, .8, PAL.zloto) o:m(1, -1, 2.2, 2.6, 2.6, 1, PAL.blyskj) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- Brenda: siekiera z rzęsami i kokardką, oparta o pieniek i oprzędzona; f = błysk
function M.brenda(f)
	local o = R.model(-12, 1.6)
	kr(o, 0, 1, 0, 9, 3.4, PAL.l3kora) kr(o, 0, 1, 3.4, 7, .4, PAL.karton)
	local w = o:at(-.1, .1, .34, 0, 1, 0, 14) w:m(0, 0, 0, 1.7, 1.7, 15, PAL.wieko) w:m(0, 0, 13.6, 2.2, 2.2, 1.6, PAL.skoraj)
	w:m(2.4, 0, 8.6, 5, 2.2, 4, PAL.stal) w:m(5.4, 0, 7.4, 2.2, 1.6, 6.4, PAL.stal) w:m(6.9, 0, 6.8, 1.2, 1, 7.6, f == 1 and PAL.blyskj or PAP) w:m(-1.6, 0, 9.4, 1.8, 2, 2.4, PAL.stalj)
	w:m(3, -1.2, 10, 1, .4, 1.3, INK) w:m(5, -1, 10, 1, .4, 1.3, INK) w:m(4, -1, 8.9, 1.6, .4, .5, PAL.czerc)
	for q = -1, 1, 2 do w:m(q * 1.9, -.6, 13, 2.6, 1.4, 2.6, PAL.roz) end w:m(0, -1, 13.5, 1.4, 1.4, 1.6, PAL.czerj)
	o:at(-.3, -.3, .3, 0, 1, 0, 34):m(0, 0, 0, .5, .5, 11, PAP) o:at(.3, -.3, .3, 0, 1, 0, -20):m(0, 0, 0, .5, .5, 7, PAP) o:m(0, -4, 4, 7, .5, .5, PAP)
	return R.duszek(o, { prog = .5 })
end
return M
