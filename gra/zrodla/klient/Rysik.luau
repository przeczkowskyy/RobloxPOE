--!native
--!optimize 2
-- Rysik: zamienia klocki 3D w pikselowe duszki w stylu starego druku (tusz, kreskowanie, raster, mało farb).
-- Świat: x, y na ziemi, z w górę. Ekran: 30x18 px na kafel, 17 px na klocek wysokości.
local R = {}
local PAL = require(script.Parent.Paleta)
local rad, floor, ceil, abs, sin, cos, max, min = math.rad, math.floor, math.ceil, math.abs, math.sin, math.cos, math.max, math.min
local ru32, wu32, ru8, wu8, rf32, wf32, ru16, wu16 = buffer.readu32, buffer.writeu32, buffer.readu8, buffer.writeu8, buffer.readf32, buffer.writef32, buffer.readu16, buffer.writeu16
local KX, KY, KZ = 15, 9, 15 * math.sqrt(2) * .8
R.KX, R.KY, R.KZ = KX, KY, KZ
local Q, pi8 = math.sqrt(.5), math.pi / 8

local function hx(h) return { tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16) } end
local function mix(a, b, t) return { a[1] * (1 - t) + b[1] * t, a[2] * (1 - t) + b[2] * t, a[3] * (1 - t) + b[3] * t } end
local function mul(a, k) return { a[1] * k, a[2] * k, a[3] * k } end
local function u32(c) return bit32.bor(0xFF000000, floor(c[3] + .5) * 65536, floor(c[2] + .5) * 256, floor(c[1] + .5)) end
R.hx, R.mix, R.mul, R.u32 = hx, mix, mul, u32
local cINK, cPAP, cFIO = hx(PAL.tusz), hx(PAL.papier), hx(PAL.cien)
local INK, PAP = u32(cINK), u32(cPAP)
R.INK, R.PAP = INK, PAP

-- jedna farba: góra, przód, bok, kreska boku, kropka przodu
local FARBY = {}
local function farba(h)
	local f = FARBY[h]
	if not f then
		local c = hx(h)
		local ciem = mix(mul(c, .5), cINK, .45)
		local bok = mix(mul(c, .86), cFIO, .16)
		f = { u32(mix(c, cPAP, .34)), u32(c), u32(bok), u32(mix(bok, ciem, .75)), u32(mix(c, ciem, .34)) }
		FARBY[h] = f
	end
	return f
end
R.farba = farba

-- ---------- budowanie modeli ----------
local B = {}
B.__index = B
function R.model(rot, k) return setmetatable({ cf = CFrame.Angles(0, 0, rad(rot or 0)), k = k or 1, l = {} }, B) end
function B.at(s, x, y, z, rot, sc, tilt, bok)
	return setmetatable({ cf = s.cf * CFrame.new(Vector3.new(x, y, z) * s.k) * CFrame.Angles(0, 0, rad(rot or 0)) * CFrame.Angles(rad(tilt or 0), 0, 0) * CFrame.Angles(0, rad(bok or 0), 0), k = s.k * (sc or 1), l = s.l }, B)
end
function B.box(s, x, y, z, w, d, h, c)
	local k = s.k
	s.l[#s.l + 1] = { s.cf * CFrame.new(Vector3.new(x, y, z + h / 2) * k), w * k / 2, d * k / 2, h * k / 2, c }
end
function B.m(s, x, y, z, w, d, h, c) s:box(x * .1, y * .1, z * .1, w * .1, d * .1, h * .1, c) end

-- ---------- brudnopis ----------
local SW, SH, OX, OY = 360, 340, 180, 230
local sc, sz, si = buffer.create(SW * SH * 4), buffer.create(SW * SH * 4), buffer.create(SW * SH * 2)
local oc, oz = buffer.create(SW * SH * 4), buffer.create(SW * SH)
local sm = buffer.create(SW * SH)
local pusto = buffer.create(SW * SH * 4)
for i = 0, SW * SH - 1 do wf32(pusto, i * 4, -99) end
local x0, y0, x1, y1

local function sciana(px, py, pz, ax, ay, az, bx, by, bz, id, typ, f, hatch, cien)
	-- równoległobok: róg p, krawędzie a i b (już na ekranie)
	local det = ax * by - ay * bx
	if abs(det) < .02 then return end
	local top = min(py, py + ay, py + by, py + ay + by)
	local bot = max(py, py + ay, py + by, py + ay + by)
	local r0, r1 = max(2, ceil(top - .5)), min(SH - 3, floor(bot - .5))
	local dux, dvx = by / det, -ay / det
	local dzx = dux * az + dvx * bz
	local kod = id * 4 + typ
	local c1, c2 = f and f[typ], f and (typ == 3 and f[4] or f[5])
	for r = r0, r1 do
		local dy = r + .5 - py
		local u0 = (-px * by - dy * bx) / det -- u dla x=0
		local v0 = (dy * ax + px * ay) / det
		local lo, hi = 2, SW - 3
		if abs(dux) > 1e-9 then
			local a, b = -u0 / dux, (1 - u0) / dux
			if a > b then a, b = b, a end
			lo, hi = max(lo, ceil(a - .5)), min(hi, ceil(b - .5) - 1)
		elseif u0 < 0 or u0 >= 1 then continue end
		if abs(dvx) > 1e-9 then
			local a, b = -v0 / dvx, (1 - v0) / dvx
			if a > b then a, b = b, a end
			lo, hi = max(lo, ceil(a - .5)), min(hi, ceil(b - .5) - 1)
		elseif v0 < 0 or v0 >= 1 then continue end
		if hi < lo then continue end
		if lo < x0 then x0 = lo end
		if hi > x1 then x1 = hi end
		if r < y0 then y0 = r end
		if r > y1 then y1 = r end
		local w = r * SW
		if cien then
			for x = lo, hi do wu8(sm, w + x, 1) end
		else
			local z = pz + (u0 + dux * (lo + .5)) * az + (v0 + dvx * (lo + .5)) * bz
			for x = lo, hi do
				local i = w + x
				if z > rf32(sz, i * 4) then
					wf32(sz, i * 4, z)
					wu16(si, i * 2, kod)
					local c = c1
					if hatch and typ ~= 1 then
						if typ == 3 then
							if (x + r * 2) % 6 < 2 then c = c2 end
						elseif x % 4 == 0 and r % 4 == 0 or (x + 2) % 4 == 0 and (r + 2) % 4 == 0 then c = c2 end
					end
					wu32(sc, i * 4, c)
				end
				z += dzx
			end
		end
	end
end

local sxy, szz = 1, 1 -- ściśnięcie całej postaci
local function rzut(v) return KX * sxy * (v.X + v.Y), -KY * sxy * (v.Y - v.X) - KZ * szz * v.Z end

local function utnij(bufor, bajty)
	-- przepisuje używany prostokąt brudnopisu do małego bufora
	local w, h = x1 - x0 + 1, y1 - y0 + 1
	local b = buffer.create(w * h * bajty)
	for r = 0, h - 1 do buffer.copy(b, r * w * bajty, bufor, ((y0 + r) * SW + x0) * bajty, w * bajty) end
	return b, w, h
end

local OBR = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 }, { 2, 0 }, { -2, 0 }, { 0, 2 }, { 0, -2 } }
local OBI = {}
for i, o in OBR do OBI[i] = o[2] * SW + o[1] end

local function kontur()
	-- rozlewa tusz na 2 px wokół wszystkiego, co jest w oc
	x0, y0, x1, y1 = max(2, x0 - 2), max(2, y0 - 2), min(SW - 3, x1 + 2), min(SH - 3, y1 + 2)
	for r = y0, y1 do
		local w = r * SW
		for x = x0, x1 do
			local i = w + x
			if ru16(si, i * 2) ~= 0 and (ru16(si, i * 2 + 2) == 0 or ru16(si, i * 2 - 2) == 0 or ru16(si, (i + SW) * 2) == 0 or ru16(si, (i - SW) * 2) == 0) then
				local z = ru8(oz, i)
				for k = 1, 12 do
					local j = i + OBI[k]
					if ru16(si, j * 2) == 0 then
						wu32(oc, j * 4, INK)
						if ru8(oz, j) < z then wu8(oz, j, z) end
					end
				end
			end
		end
	end
end
local function czysc(r0, r1)
	local a, n = (r0 or 0) * SW, ((r1 or SH) - (r0 or 0)) * SW
	buffer.copy(sz, a * 4, pusto, 0, n * 4)
	buffer.fill(si, a * 2, 0, n * 2)
	buffer.fill(oc, a * 4, 0, n * 4)
	buffer.fill(oz, a, 0, n)
	x0, y0, x1, y1 = SW, SH, 0, 0
end

local SUN = Vector3.new(.42 / 1.15, .95 / 1.15, 0)
-- opcje: hatch (kreskowanie jak na kamieniu), prog (od jakiej różnicy głębi rysować tusz w środku), cien
function R.duszek(model, op)
	op = op or {}
	czysc(op.r0, op.r1)
	szz = op.sq or 1
	sxy = 1 / math.sqrt(szz)
	local prog, hatch = op.prog or .5, op.hatch
	local num = 0
	for _, b in model.l do
		num += 1
		local cf, f = b[1], farba(b[5])
		local osie = { cf.XVector * b[2], cf.YVector * b[3], cf.ZVector * b[4] }
		for i = 1, 3 do
			local a = osie[i]
			local d = (a.X - a.Y) * Q * .8 + a.Z * .6
			if d < 0 then a = -a end
			if abs(d) > 1e-5 then
				local n = a.Unit
				local e1, e2 = osie[i % 3 + 1], osie[(i + 1) % 3 + 1]
				local p = cf.Position + a - e1 - e2
				local px, py = rzut(p)
				local ax, ay = rzut(e1 * 2)
				local bx, by = rzut(e2 * 2)
				local przod = (n.X - n.Y) * Q
				local typ = n.Z > .6 and 1 or ((przod < .6 or n.X > .98) and 3 or 2)
				sciana(px + OX, py + OY, p.Z, ax, ay, e1.Z * 2, bx, by, e2.Z * 2, num, typ, f, hatch, false)
			end
		end
	end
	if x1 < x0 then return nil end
	-- tusz w środku i biały brzeg góry
	for r = y0, y1 do
		local w = r * SW
		for x = x0, x1 do
			local i = w + x
			local id = ru16(si, i * 2)
			if id ~= 0 then
				local z, c = rf32(sz, i * 4), ru32(sc, i * 4)
				local t, nid = id % 4, id // 4
				local dol = ru16(si, (i + SW) * 2)
				if t == 1 and dol ~= 0 and dol // 4 == nid and dol % 4 ~= 1 then c = PAP end
				for k = 1, 4 do
					local j = i + OBI[k]
					local id2 = ru16(si, j * 2)
					if id2 ~= 0 and id2 // 4 ~= nid then
						-- o ile dalej od kamery jest sąsiad (w klockach)
						local dz = 1.6667 * (z - rf32(sz, j * 4)) + (k == 3 and -.0628 or k == 4 and .0628 or 0)
						if dz > prog then c = INK break end
					end
				end
				wu32(oc, i * 4, c)
				wu8(oz, i, math.clamp(floor(z * 15.5 + .5), 0, 230))
			end
		end
	end
	kontur()
	local s = {}
	s.col, s.w, s.h = utnij(oc, 4)
	s.z = utnij(oz, 1)
	s.ox, s.oy = x0 - OX, y0 - OY
	if op.cien ~= false then
		buffer.fill(sm, (op.r0 or 0) * SW, 0, ((op.r1 or SH) - (op.r0 or 0)) * SW)
		x0, y0, x1, y1 = SW, SH, 0, 0
		for _, b in model.l do
			local cf = b[1]
			local osie = { cf.XVector * b[2], cf.YVector * b[3], cf.ZVector * b[4] }
			for i = 1, 3 do
				local a = osie[i]
				if -a.X * .42 - a.Y * .95 + a.Z * 1.15 < 0 then a = -a end
				local e1, e2 = osie[i % 3 + 1], osie[(i + 1) % 3 + 1]
				local p = cf.Position + a - e1 - e2
				local function zie(v) return KX * (v.X + v.Y + v.Z * (SUN.X + SUN.Y)), -KY * (v.Y - v.X + v.Z * (SUN.Y - SUN.X)) end
				local px, py = zie(p)
				local ax, ay = zie(e1 * 2)
				local bx, by = zie(e2 * 2)
				sciana(px + OX, py + OY, 0, ax, ay, 0, bx, by, 0, 1, 1, nil, false, true)
			end
		end
		if x1 >= x0 then
			s.sh, s.sw, s.shh = utnij(sm, 1)
			s.sx, s.sy = x0 - OX, y0 - OY
		end
	end
	return s
end

-- cięcie: trzy płaskie wstęgi ciągnące się za ostrzem, od kąta a0 do a1 (stopnie, w świecie); zan = zanikanie 0..1
local function pasy(a, b, c) return { { u32(hx(a)), 2.95, .3 }, { u32(hx(b)), 2.5, .25 }, { u32(hx(c)), 2.1, .2 } } end
-- zwykle = szara stal; niżej barwy poszczególnych broni (Rz.smuga mówi, która ma którą), a na końcu żywioły, które zawsze wygrywają
local PASY = {
	zwykle = pasy(PAL.papier, PAL.stalj, PAL.stal), dlugi = pasy(PAL.stalj, PAL.szaryj, PAL.szary), srebro = pasy(PAL.papier, PAL.papier, PAL.stalj),
	maczeta = pasy(PAL.papier, PAL.zielj, PAL.ziel), rapier = pasy(PAL.papier, PAL.s5roz, PAL.s5rozc), szabla = pasy(PAL.papier, PAL.aztjadj, PAL.aztjad), sztylet = pasy(PAL.papier, PAL.szlamj, PAL.szlam), gladius = pasy(PAL.papier, PAL.skoraj, PAL.skora),
	katana = pasy(PAL.papier, PAL.s2rozj, PAL.s2roz), claymore = pasy(PAL.papier, PAL.fioletj, PAL.rzad3), topor = pasy(PAL.krem, PAL.czerj, PAL.czerc), tasak = pasy(PAL.unikj, PAL.unik, PAL.unikc),
	ogien = pasy(PAL.papier, PAL.ogienj, PAL.ogien), zimno = pasy(PAL.papier, PAL.zimnoj, PAL.zimno), blysk = pasy(PAL.papier, PAL.blyskj, PAL.blysk),
}
function R.barwaSmugi(el) return (PASY[el] or PASY.zwykle)[2][1] end -- środkowa wstęga, do kręgu po uderzeniu młotem
-- miejsca pierścienia, po którym biegnie ostrze: { przesunięcie w brudnopisie, x, y, promień, kąt }; liczone raz na zasięg broni
local PIERSC = {}
local function pierscien(sk)
	local p = PIERSC[sk]
	if not p then
		p = {}
		local a, b = floor(70 * sk), floor(44 * sk)
		for y = -b, b do for x = -a, a do
			local d, s = -(y + .5) / KY, (x + .5) / KX
			local wx, wy = (s - d) / 2, (s + d) / 2
			local ra = math.sqrt(wx * wx + wy * wy) / sk
			-- dalej niż najszersza wstęga nic się nie rysuje
			if ra > 1.9 and ra < 3.25 then table.insert(p, y * SW + x) table.insert(p, x) table.insert(p, y) table.insert(p, ra) table.insert(p, math.deg(math.atan2(wx, -wy))) end
		end end
		PIERSC[sk] = p
	end
	return p
end
function R.luk(a0, a1, z, zan, sk, el)
	sk = sk or 1
	local PAS = PASY[el or "zwykle"] or PASY.zwykle
	czysc(80, 320)
	local dl = abs(a1 - a0)
	if dl < 6 then return nil end
	local zn = a1 > a0 and 1 or -1
	local ogon = min(dl, 250)
	z = math.clamp(z, 0, 7) -- wyżej łuk nie mieści się w brudnopisie
	local sy = OY - floor(z * KZ)
	local sr, wz = sy * SW + OX, floor(z * 15.5)
	local p1, p2, p3 = PAS[1], PAS[2], PAS[3]
	local P = pierscien(sk)
	for q = 1, #P, 5 do
		-- 0 przy ostrzu, 1 na końcu ogona
		local za = ((a1 - P[q + 4]) * zn) % 360
		if za < ogon then
			local u, ra, zg = 1 - za / ogon, P[q + 3], (1 - zan * .6) * min(1, za / 7 + .25)
			for i = 1, 3 do
				local uu = u - (i - 1) * .07 - zan
				if uu > 0 then
					local p = i == 1 and p1 or i == 2 and p2 or p3
					if abs(ra - p[2]) < p[3] * min(1, uu * 1.5) ^ .8 * zg then
						local j = sr + P[q]
						wu16(si, j * 2, i * 4 + 1)
						wu32(oc, j * 4, p[1])
						wu8(oz, j, wz)
						local x, y = OX + P[q + 1], sy + P[q + 2]
						if x < x0 then x0 = x end if x > x1 then x1 = x end if y < y0 then y0 = y end if y > y1 then y1 = y end
					end
				end
			end
		end
	end
	if x1 < x0 then return nil end
	kontur()
	local s = {}
	s.col, s.w, s.h = utnij(oc, 4)
	s.z = utnij(oz, 1)
	s.ox, s.oy = x0 - OX, y0 - OY
	return s
end

-- lecąca fala: sierp zwrócony w stronę rot (stopnie), f = klatka migotania
function R.fala(rot, f, el)
	czysc(120, 300)
	local PAS = PASY[el]
	local dx, dy = sin(rad(rot)), -cos(rad(rot))
	x0, y0, x1, y1 = OX - 60, OY - 58, OX + 60, OY + 42
	for r = y0, y1 do
		local d = -(r + .5 - OY + .6 * KZ) / KY
		for x = x0, x1 do
			local s = (x + .5 - OX) / KX
			local wx, wy = (s - d) / 2 + dx * 2.2, (s + d) / 2 + dy * 2.2
			local ra = math.sqrt(wx * wx + wy * wy)
			if ra > 1 and ra < 3.6 then
				local ka = math.deg(math.acos(math.clamp((wx * dx + wy * dy) / ra, -1, 1)))
				if ka < 70 then
					local u = 1 - ka / 70
					local fal = .14 * sin(ka * .34 + f * 2.1) * u
					for i = 1, 3 do
						local w = ({ .24, .3, .34 })[i] * u ^ .6
						if abs(ra - ({ 2.95, 2.5, 2 })[i] - fal) < w + .06 then
							local j = r * SW + x
							wu16(si, j * 2, i * 4 + 1) wu32(oc, j * 4, PAS[i][1]) wu8(oz, j, 22)
							break
						end
					end
				end
			end
		end
	end
	kontur()
	local s = {}
	s.col, s.w, s.h = utnij(oc, 4)
	s.z = utnij(oz, 1)
	s.ox, s.oy = x0 - OX, y0 - OY
	return s
end

-- lodowa rzeźba: ten sam duszek w odcieniach lodu z ukośnym połyskiem; pek = ile razy pękła, ziarno = kształt pęknięć
-- bar = { ciemna, średnia, jasna }: inny materiał niż lód, np. bursztyn
local LOD0
function R.rzezba(s, pek, ziarno, bar)
	LOD0 = LOD0 or { u32(mix(hx(PAL.zimnoc), cINK, .3)), u32(mix(hx(PAL.zimnoc), hx(PAL.zimno), .4)), u32(hx(PAL.zimno)), u32(mix(hx(PAL.zimno), hx(PAL.zimnoj), .7)), PAP }
	local LOD = bar and { u32(mix(hx(bar[1]), cINK, .3)), u32(mix(hx(bar[1]), hx(bar[2]), .4)), u32(hx(bar[2])), u32(mix(hx(bar[2]), hx(bar[3]), .7)), PAP } or LOD0
	local w, h, col = s.w, s.h, s.col
	local b = buffer.create(w * h * 4)
	local function jest(x, y) return x >= 0 and y >= 0 and x < w and y < h and ru32(col, (y * w + x) * 4) ~= 0 end
	for y = 0, h - 1 do for x = 0, w - 1 do
		local i = (y * w + x) * 4
		local k = ru32(col, i)
		if k ~= 0 then
			if k == INK then if jest(x + 2, y) and jest(x - 2, y) and jest(x, y + 2) and jest(x, y - 2) then k = LOD[1] end
			else
				local l = (bit32.band(k, 255) + bit32.band(bit32.rshift(k, 8), 255) + bit32.band(bit32.rshift(k, 16), 255)) / 765
				local n = l < .33 and 2 or l < .5 and 3 or 4
				local p = (x * 2 + y) % 58
				k = LOD[p < 4 and 5 or p < 9 and min(5, n + 1) or l > .85 and 5 or n]
			end
			wu32(b, i, k)
		end
	end end
	local g = Random.new(ziarno)
	for _ = 1, pek * 3 do
		local x, y, a = w * g:NextNumber(.3, .7), h * g:NextNumber(.25, .7), g:NextNumber(0, 6.28)
		for t = 1, floor(max(w, h) * .45) do
			if t % 6 == 0 then a += g:NextNumber(-.9, .9) end
			x += cos(a) y += sin(a)
			local X, Y = floor(x), floor(y)
			if not jest(X, Y) then break end
			wu32(b, (Y * w + X) * 4, INK)
			if jest(X + 1, Y) and t % 3 > 0 then wu32(b, (Y * w + X + 1) * 4, PAP) end
			if pek > 1 and jest(X, Y + 1) then wu32(b, ((Y + 1) * w + X) * 4, INK) end
		end
	end
	return { col = b, w = w, h = h, z = s.z, ox = s.ox, oy = s.oy, sh = s.sh, sw = s.sw, shh = s.shh, sx = s.sx, sy = s.sy }
end
-- dzieli duszka na n odłamków, które w miejscu startu składają się w całość; dx, dy = kierunek od środka, dol = wysokość nad ziemią
function R.potlucz(s, n, ziarno)
	local w, h, col = s.w, s.h, s.col
	local g, sr = Random.new(ziarno), {}
	for _ = 1, n * 12 do
		if #sr >= n then break end
		local x, y = g:NextInteger(0, w - 1), g:NextInteger(0, h - 1)
		if ru32(col, (y * w + x) * 4) ~= 0 then sr[#sr + 1] = { x = x, y = y, a = w, b = h, c = -1, d = -1 } end
	end
	local nr = buffer.create(w * h)
	for y = 0, h - 1 do for x = 0, w - 1 do
		if ru32(col, (y * w + x) * 4) ~= 0 then
			local naj, kt = 1e9, 1
			for i, q in sr do local d = (q.x - x) ^ 2 + (q.y - y) ^ 2 if d < naj then naj, kt = d, i end end
			wu8(nr, y * w + x, kt)
			local q = sr[kt]
			q.a, q.b, q.c, q.d = min(q.a, x), min(q.b, y), max(q.c, x), max(q.d, y)
		end
	end end
	local l = {}
	for i, q in sr do
		if q.c >= q.a then
			local W, H = q.c - q.a + 1, q.d - q.b + 1
			local o = { w = W, h = H, col = buffer.create(W * H * 4), z = buffer.create(W * H), ox = s.ox + q.a, oy = s.oy + q.b }
			local function moj(x, y) return x >= 0 and y >= 0 and x < w and y < h and ru8(nr, y * w + x) == i end
			for y = q.b, q.d do for x = q.a, q.c do
				if moj(x, y) then
					local k = ru32(col, (y * w + x) * 4)
					if not (moj(x + 1, y) and moj(x - 1, y) and moj(x, y + 1) and moj(x, y - 1)) then k = INK end
					wu32(o.col, ((y - q.b) * W + x - q.a) * 4, k) wu8(o.z, (y - q.b) * W + x - q.a, ru8(s.z, y * w + x))
				end
			end end
			l[#l + 1] = { s = o, dx = (q.x - w / 2) / max(w, 1), dy = (q.y - h / 2) / max(h, 1), dol = max(0, -(o.oy + H) / KZ) }
		end
	end
	return l
end

-- moneta: obraca się wokół pionowej osi (f 0-7)
function R.moneta(f, k)
	k = k or 1
	czysc(150, 260)
	local sz2 = max(.22, abs(cos(f * pi8)))
	local rr = math.ceil(6 * k)
	x0, y0, x1, y1 = OX - rr, OY - rr - 5, OX + rr, OY + rr - 5
	local a, b, c = u32(hx(PAL.zloto)), u32(hx(PAL.rudy)), PAP
	for r = y0, y1 do
		for x = x0, x1 do
			local dx, dy = (x - OX) / sz2 / k, (r - OY + 5) / k
			local d = dx * dx + dy * dy
			if d < 23 then
				local j = r * SW + x
				wu16(si, j * 2, 5)
				wu32(oc, j * 4, (dx + dy > 3.4 and b) or (d < 5 and abs(dx) < 1.4 and b) or (dx + dy < -4 and c) or a)
				wu8(oz, j, 8)
			end
		end
	end
	kontur()
	local s = {}
	s.col, s.w, s.h = utnij(oc, 4)
	s.z = utnij(oz, 1)
	s.ox, s.oy = x0 - OX, y0 - OY
	return s
end
-- gwiazda pocisku: płaska, zawsze przodem do kamery, kręci się
function R.gwiazda(f, k)
	k = k or 1
	czysc()
	local g, w = u32(hx(PAL.zloto)), u32(hx(PAL.rudy))
	x0, y0, x1, y1 = OX - 12, OY - 34, OX + 12, OY - 10
	for r = y0, y1 do
		for x = x0, x1 do
			local dx, dy = x - OX, r - OY + 22
			local d, a = math.sqrt(dx * dx + dy * dy), (math.atan2(dx, -dy) + f * .157) % 1.25664
			a = abs(a - .62832) / .62832 -- 1 = czubek, 0 = wcięcie
			d /= k
			if d < 4.6 + 6.4 * a ^ 1.5 then
				local j = r * SW + x
				wu16(si, j * 2, 5)
				wu32(oc, j * 4, d < 2.6 and PAP or (dx + dy > 5 and w or g))
				wu8(oz, j, 21)
			end
		end
	end
	kontur()
	local s = {}
	s.col, s.w, s.h = utnij(oc, 4)
	s.z = utnij(oz, 1)
	s.ox, s.oy = x0 - OX, y0 - OY
	return s
end
-- ten sam duszek z dodatkową obwódką grubości n w podanym kolorze (łup na ziemi świeci barwą rzadkości)
function R.obwodka(s, kolor, n)
	local w, h = s.w + 2 * n, s.h + 2 * n
	local o = { w = w, h = h, ox = s.ox - n, oy = s.oy - n, col = buffer.create(w * h * 4), z = buffer.create(w * h), sh = s.sh, sw = s.sw, shh = s.shh, sx = s.sx, sy = s.sy }
	for r = 0, s.h - 1 do for q = 0, s.w - 1 do
		local k = ru32(s.col, (r * s.w + q) * 4)
		if k ~= 0 then
			local z = ru8(s.z, r * s.w + q)
			for a = -n, n do for b = -n, n do
				if abs(a) + abs(b) <= n then
					local j = (r + n + a) * w + q + n + b
					if ru32(o.col, j * 4) == 0 then wu32(o.col, j * 4, kolor) wu8(o.z, j, z) end
				end
			end end
		end
	end end
	for r = 0, s.h - 1 do for q = 0, s.w - 1 do
		local k = ru32(s.col, (r * s.w + q) * 4)
		if k ~= 0 then local j = (r + n) * w + q + n wu32(o.col, j * 4, k) wu8(o.z, j, ru8(s.z, r * s.w + q)) end
	end end
	return o
end
return R
