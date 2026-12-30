-- Postacie z bazowego konceptu: te same klocki co w szkicu, podzielone na ruchome części. Przód postaci patrzy na -y.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.floor
local INK, PAP, RO = PAL.tusz, PAL.papier, PAL.roz
local W1, W2, W3, OKO, PAZ = PAL.wrog, PAL.wrogj, PAL.wrogc, PAL.slepia, PAL.pazur
local ME, MJ = PAL.mech, PAL.mechj

local function klucze(t, x)
	-- miękkie przejście między kluczami { chwila, wartość }
	for i = 2, #t do
		if x <= t[i][1] then
			local e = (x - t[i - 1][1]) / (t[i][1] - t[i - 1][1])
			e = e * e * (3 - 2 * e)
			return t[i - 1][2] + (t[i][2] - t[i - 1][2]) * e
		end
	end
	return t[#t][2]
end
local SQ = { { 0, .74 }, { .16, 1.24 }, { .45, 1.02 }, { .8, 1.16 }, { 1, .7 } }
local UC = { { 0, 14 }, { .2, 34 }, { .5, 8 }, { .8, -34 }, { 1, -10 } }
-- f: 0-3 oddycha, 4-15 skok, 16-18 lądowanie, 19-20 przysiad przed skokiem; zly = szary, naburmuszony królik
function M.krolik(rot, f, c, zly)
	local sq, ucho = 1, 0
	if f < 4 then sq = 1 + ({ 0, .03, .05, .03 })[f + 1]
	elseif f < 16 then local p = (f - 4) / 11 sq, ucho = klucze(SQ, p), klucze(UC, p)
	elseif f < 19 then sq, ucho = ({ .78, 1.08, .97 })[f - 15], ({ 24, -8, 4 })[f - 15]
	else sq, ucho = ({ .9, .78 })[f - 18], ({ 6, 14 })[f - 18] end
	local o = R.model(rot, 1)
	local b = o:at(0, 0, 0)
	b:m(0, 0, 1, 9 / sq, 8 / sq, 7.4 * sq, c) b:m(0, 0, 2, 10 / sq, 6.8 / sq, 5 * sq, c)
	local g = 1 + 7.4 * sq
	for q = -1, 1, 2 do
		local u = b:at(q * .26, .1, g * .1 - .04, 0, 1, ucho)
		u:m(0, 0, 0, 2.2, 1.8, zly and 4.4 or 6, c) u:m(0, -1, .5, 1.1, .4, zly and 3 or 4, RO)
		local y = -4.1 / sq
		b:m(q * 2.4, y, 4 * sq, 1.6, .5, 2.6, INK) b:m(q * 2.4 - .4, y - .2, 4 * sq + 1.6, .8, .3, .8, PAP) b:m(q * 3.8, y, 2.8 * sq, 1.3, .4, .9, RO)
		b:m(q * 2.5, -1, 0, 2.4, 4, 1.2, c)
		if zly then local br = b:at(q * .22, y * .1 - .04, .1 * (4 * sq + 2.6)) br:m(0, 0, 0, 3, .4, 1, INK) end
	end
	b:m(0, -4.2 / sq, 3 * sq, 1.2, .4, .8, INK) b:m(0, 4.4 / sq, 3, 2.6, 1.6, 2.6, PAP)
	return R.duszek(o, { prog = .45 })
end

-- anim: stoi (4), idzie (12), bije (12: 0-6 zamach, 7-11 uderzenie i powrót)
function M.golem(rot, anim, f, k)
	local o = R.model(rot, k)
	local fa = f / 12 * 2 * pi
	local s, bob, prze, r1, r2 = 0, 0, 0, 0, 0
	if anim == "idzie" then s = sin(fa) bob = abs(cos(fa)) * .2 r1 = -s * 24 r2 = s * 24 prze = 4 + 2 * cos(fa * 2)
	elseif anim == "stoi" then bob = ({ 0, .05, .1, .05 })[f + 1]
	else
		local a = ({ 14, 52, 94, 122, 136, 142, 139, 58, 2, -9, -5, 0 })[f + 1]
		r1, r2 = a, a
		prze = ({ -1, -4, -7, -10, -12, -13, -12, 9, 18, 14, 8, 3 })[f + 1]
		bob = ({ 0, .04, .09, .15, .2, .22, .22, -.04, -.16, -.12, -.05, 0 })[f + 1]
	end
	for q = -1, 1, 2 do
		-- nogi jak pniaki z korzeniami zamiast palców
		local l = o:at(q * .95, -.35 * s * q, max(0, s * q) * .35)
		l:box(0, 0, 0, 1.35, 1.5, 1.3, W3) l:box(0, 0, 0, 1.65, 1.8, .45, W1)
		for i = -1, 1 do l:box(i * .55, -1.1, 0, .38, .8, .3, W1) end l:box(q * 1, .1, 0, .6, .4, .3, W1)
	end
	local b = o:at(0, 0, 1.2 + bob, 0, 1, prze)
	b:box(0, 0, 0, 3.4, 2.2, 1, W3) b:box(0, 0, .9, 4.4, 2.7, 1.8, W1)
	for _, x in { -1.85, -1.3, 1.25, 1.8 } do b:box(x, -1.36, .95, .15, .1, 1.5, W3) end
	-- dziupla w piersi: świeci barwą żywiołu golema (rdzen podmieniany przy rysowaniu)
	b:box(0, -1.36, .85, 1.5, .12, 1.15, W2) b:box(0, -1.44, .98, 1.1, .1, .82, INK) b:box(0, -1.5, 1.1, .62, .1, .54, PAL.rdzen)
	-- mech na karku i plecach, zwisa z ramion
	b:box(0, .15, 2.6, 4.7, 2.8, .4, ME) b:box(0, 1.42, 1.1, 3.4, .2, 1.6, ME) b:box(.4, 1.55, 1.7, 1.6, .16, .9, MJ)
	b:box(-1.95, -1.42, 1.95, .5, .14, .8, ME) b:box(1.55, -1.42, 2.15, .5, .14, .6, ME) b:box(2, -1.42, 1.6, .4, .14, 1.1, ME)
	b:box(0, -.5, 2.3, 2.7, 2.2, 1.7, W2) b:box(0, .1, 3.9, 2.3, 1.2, .3, ME)
	for i = -1, 1 do b:box(i * .85, -1.2, 3.9, .75, .7, ({ .55, .3, .7 })[i + 2], W1) end
	for q = -1, 1, 2 do
		b:box(q * .66, -1.62, 3.05, .95, .1, .55, INK) b:box(q * .6, -1.7, 3.12, .62, .1, .32, OKO)
		b:at(q * .68, -1.75, 3.5, 0, 1, 0, q * -17):box(0, 0, 0, 1.4, .4, .34, W3)
		-- poroże z gałęzi z kępkami liści
		local h = b:at(q * 1.05, -.1, 3.85, 0, 1, 0, q * 30)
		h:box(0, 0, 0, .55, .55, 1.5, W3) h:at(0, 0, .7, 0, 1, 0, q * 48):box(0, 0, 0, .36, .36, 1.1, W3) h:at(0, 0, 1.3, 0, 1, 0, q * -38):box(0, 0, 0, .36, .36, 1, W3)
		h:box(q * 1, 0, 1.25, .85, .85, .6, ME) h:box(q * -.62, 0, 2, .75, .75, .55, ME) h:box(q * .1, 0, 1.45, .7, .7, .5, MJ)
		-- omszałe barki
		b:box(q * 2, .15, 2.65, 1.6, 2.2, .7, ME) b:box(q * 2.05, .3, 3.3, 1, 1.4, .4, MJ)
	end
	b:box(0, -1.62, 2.4, 1.9, .1, .45, INK) for i = -1.5, 1.5 do b:box(i * .46, -1.69, i % 2 == .5 and 2.4 or 2.62, .22, .1, .24, PAZ) end
	for q, kat in { [-1] = r1, [1] = r2 } do
		local p = b:at(q * 2.95, 0, 2.4, 0, 1, kat)
		p:box(0, -.1, -.9, 1.45, 1.6, 1.5, W1) p:box(q * .05, -.7, -2, 1.1, 1.2, 1.3, W3) p:box(q * .05, -1.1, -3.1, 1.8, 2, 1.4, W1) p:box(q * .05, -1, -1.9, 1.95, 2.1, .4, ME)
		p:at(q * .6, .3, -.9, 0, 1, 0, q * 55):box(0, 0, 0, .32, .32, 1, W3)
		for i = -1, 1 do p:box(q * .05 + i * .55, -2, -3.35, .36, .5, .75, PAZ) end
	end
	return R.duszek(o, { prog = .3 * k, hatch = true })
end

function M.kostka(rot, k, c)
	local o = R.model(rot, k)
	o:at(0, 0, .5, 0, 1, rot * .7):box(0, 0, -.5, 1, 1, 1, c)
	return R.duszek(o, { cien = false })
end
-- kulka treningowa: kłębek z małych klocków; klocki stoją, a toczy się wzór z nitek
-- kie = kierunek toczenia, f = obrót 0-15, q = 1 zwykła, 2 spłaszczona, 3 wyciągnięta
function M.kulka(kie, f, q)
	local N, r = 9, 1.3
	local v = 2 * r / N
	local o = R.model(0, 1)
	local a = math.rad(kie)
	local obr = CFrame.fromAxisAngle(Vector3.new(cos(a), sin(a), 0), f * pi / 8):Inverse()
	local pas = Vector3.new(.62, .5, .6)
	local function pelny(i, j, k) return ((i + .5) * v - r) ^ 2 + ((j + .5) * v - r) ^ 2 + ((k + .5) * v - r) ^ 2 <= r * r * 1.04 end
	for k = 0, N - 1 do
		for j = 0, N - 1 do
			local od, kol -- sąsiednie klocki tej samej barwy łączą się w jeden
			for i = 0, N do
				local c = nil
				if i < N and pelny(i, j, k) and not (pelny(i + 1, j, k) and pelny(i, j - 1, k) and pelny(i, j, k + 1)) then
					local p = obr * Vector3.new((i + .5) * v - r, (j + .5) * v - r, (k + .5) * v - r).Unit
					local x, y, z = math.abs(p.X), math.abs(p.Y), math.abs(p.Z)
					local n = z >= x and z >= y and p.Y or x >= y and p.Z or p.X
					c = math.abs(p:Dot(pas)) < .17 and PAL.czer or math.floor((n + 1) * 4) % 2 == 0 and PAL.krem or PAL.skoraj
				end
				if c ~= kol then
					if od then o:box((od + i) * v / 2 - r, (j + .5) * v - r, k * v, (i - od) * v, v, v, kol) end
					od, kol = c and i, c
				end
			end
		end
	end
	return R.duszek(o, { prog = .5, hatch = true, sq = q == 2 and .84 or q == 3 and 1.1 or 1 })
end
-- ---------- pociski i skutki czarów ----------
function M.strzala(rot, el, pion)
	local MO = require(script.Parent.Rzeczy).model
	local o = R.model(rot, 1)
	MO.strzala(pion and o:at(0, 0, 1, 0, 1, 84) or o:at(0, 0, 1.15), el and PAL[el])
	return R.duszek(o, { prog = .4, cien = not pion })
end
-- kula żywiołu: jądro i wirujące płomienie
function M.kula(f, el)
	local o = R.model(f * 23, 1)
	local b = o:at(0, 0, 1.15, 0, 1, f * 45, f * 30)
	b:box(0, 0, -.45, .9, .9, .9, PAL[el .. "j"])
	for i = 0, 5 do local a = i * pi / 3 b:box(cos(a) * .5, sin(a) * .5, -.3 + (i % 2) * .3, .5, .5, .5, i % 2 == 0 and PAL[el] or PAL[el .. "j"]) end
	b:box(0, 0, .35, .6, .6, .4, PAL.papier)
	return R.duszek(o, { prog = .8 })
end
-- płomyk na płonącym przeciwniku, f 0-7
function M.plomyk(f, k)
	local o = R.model(45, k)
	local a = f * pi / 4
	local s, w = sin(a) * .1, .5 + .1 * cos(a * 2)
	o:box(0, 0, 0, w * 1.5, w * 1.5, .5, PAL.ogien) o:box(s, 0, .3, w * 1.15, w * 1.15, .55, PAL.ogien) o:box(s * 1.8, 0, .75, w * .7, w * .7, .5, PAL.ogien) o:box(s * 3, 0, 1.15, w * .36, w * .36, .4, PAL.ogien)
	o:box(s * .6, -w * .7, .12, w * .7, w * .4, .62, PAL.ogienj) o:box(s * .6, -w * .84, .16, w * .34, w * .3, .34, PAL.papier)
	return R.duszek(o, { prog = 1.2, cien = false })
end
-- kostka do gry: f = klatka lotu 0-11, bez f leży z n oczkami na wierzchu
function M.kosc(f, n)
	local o = R.model(f and 0 or 8, 1.5)
	require(script.Parent.Rzeczy).model.kosc(f and o:at(0, 0, .8, f * 47, 1, f * 60, f * 90):at(0, 0, -.65) or o, nil, n)
	return R.duszek(o, { prog = .8, cien = false })
end
-- lodowe kolce, v = odmiana, k = wielkość
function M.kolec(v, k)
	local o = R.model(v * 70, k)
	for i, q in { { 0, 0, 0, 1.9 }, { .42, 20, 80, 1.2 }, { .42, 24, 210, 1.35 }, { .42, 26, 320, .95 } } do
		local s = o:at(0, 0, 0, q[3]):at(0, -q[1], 0, 0, 1, q[2])
		s:box(0, 0, 0, .56, .56, q[4] * .62, PAL.zimno) s:box(0, 0, q[4] * .6, .36, .36, q[4] * .34, PAL.zimnoj) s:box(0, 0, q[4] * .9, .18, .18, q[4] * .18, PAL.papier)
	end
	return R.duszek(o, { prog = .4 })
end
-- wybuch: klocki rosną, potem maleją; f 0-6
function M.wybuch(f, el, k)
	local o = R.model(0, k)
	local ro, w = .35 + f * .3, ({ 1, 1.25, 1.3, 1.1, .85, .6, .35 })[f + 1]
	for i = 0, 11 do
		local a, z = i * 2.4, .3 + (i % 4) * .42 * (1 + f * .16)
		o:at(cos(a) * ro, sin(a) * ro, z, i * 40, 1, i * 25):box(0, 0, -w / 2, w, w, w, f > 3 and i % 3 == 0 and PAL.cien or i % 3 == 1 and PAL[el .. "j"] or i % 5 == 0 and PAL.papier or PAL[el])
	end
	return R.duszek(o, { prog = 1, cien = false })
end
function M.glaz(f)
	local o = R.model(f * 40, 1)
	local b = o:at(0, 0, 1.2, 0, 1, f * 50, f * 35)
	b:box(0, 0, -.9, 1.9, 1.9, 1.9, PAL.latarnia) b:box(.3, .3, -1.1, 1.4, 1.5, 2.3, PAL.wrogc) b:box(-.2, 0, -.6, 2.3, 1.3, 1.2, PAL.latarnia)
	for i = 0, 5 do local a = i * pi / 3 b:box(cos(a) * .95, sin(a) * .95, -.3 + (i % 3) * .3, .6, .6, .5, i % 2 == 0 and PAL.ogien or PAL.ogienj) end
	return R.duszek(o, { prog = .7 })
end
-- ---------- umiejętności z wyższych tomów ----------
-- widmowe ostrze krążące wokół kotka, leci czubkiem w stronę rot
function M.ostrze(rot)
	local o = R.model(rot, 1):at(0, 0, 1.15, 0, 1, 90)
	o:m(0, 0, -9, 1.3, 1.3, 4.4, PAL.oslonac) o:m(0, 0, -5, 5.4, 1.9, 1.6, PAL.oslona) o:m(0, 0, -3.4, 3.2, 1.1, 12, PAL.oslonaj) o:m(-1.1, 0, -3.4, 1, 1.4, 12, PAL.oslona) o:m(0, 0, 8.6, 1.8, 1.1, 2, PAP)
	return R.duszek(o, { prog = .4 })
end
-- wielki miecz z nieba, ostrzem w dół; wbity = z popękaną ziemią dookoła
function M.wielki(wbity)
	local o = R.model(32, 1)
	o:box(0, 0, 0, .34, .3, .4, PAP) o:box(0, 0, .35, .72, .34, .4, PAP)
	o:box(0, 0, .7, 1.1, .36, 4, PAP) o:box(-.4, 0, .7, .32, .44, 4, PAL.niebj) o:box(0, -.2, .9, .16, .1, 3.5, PAL.zloto)
	o:box(0, 0, 4.7, 2.9, .62, .5, PAL.zloto) for q = -1, 1, 2 do o:box(q * 1.35, 0, 4.5, .5, .7, .9, PAL.zlotoc) end
	o:box(0, -.34, 4.72, .5, .12, .46, PAL.czer) o:box(0, 0, 5.2, .46, .46, 1.3, PAL.czer) o:box(0, 0, 6.45, .8, .8, .5, PAL.zloto)
	if wbity then for i = 0, 6 do local a = i * .9 local d = .85 + i % 3 * .22 o:at(cos(a) * d, sin(a) * d, -.1, i * 50, 1, 18):box(0, 0, 0, .6, .5, .45 + i % 2 * .3, i % 2 == 0 and PAL.skala or PAL.skalaj) end end
	return R.duszek(o, { prog = .5 })
end
-- trąba powietrzna: płaskie piętra jak na ikonce, każde szersze i odchylone, po bokach biegną jasne smugi; f 0-7
-- gruba kreska wokół rysunku złożonego z pikseli (cialo = barwy albo false), taka jak na modelach z klocków; z = głębokość piksela w wierszu y
local function zKonturem(cialo, w, h, ox, oy, z)
	local s = { w = w, h = h, ox = -ox, oy = -oy, col = buffer.create(w * h * 4), z = buffer.create(w * h) }
	for y = 0, h - 1 do for x = 0, w - 1 do
		local k = cialo[y * w + x + 1]
		if k then
			buffer.writeu32(s.col, (y * w + x) * 4, k) buffer.writeu8(s.z, y * w + x, z(y))
			for dy = -2, 2 do for dx = -2, 2 do
				local X, Y = x + dx, y + dy
				if abs(dx) + abs(dy) < 3 and X >= 0 and Y >= 0 and X < w and Y < h and not cialo[Y * w + X + 1] then buffer.writeu32(s.col, (Y * w + X) * 4, R.INK) buffer.writeu8(s.z, Y * w + X, z(y)) end
			end end
		end
	end end
	return s
end
local TRA
function M.traba(f)
	TRA = TRA or { a = R.farba(PAL.piasek), b = R.farba(PAL.skalaj), c = R.u32(R.hx(PAL.cien)) }
	local w, h, ox, oy = 116, 136, 58, 120
	local H, PAP = 98, R.PAP
	local ob = f / 8
	-- lejek z ukośnych wstęg wiatru: v = wysokość liczona po obwodzie, więc wstęgi zawijają się wokół słupa; dziury między nimi przepuszczają tło
	local function sr(v) return ox + sin(ob * 2 * pi - v * .07) * (1.5 + v * .05) end
	local function pr(v) return 5 + 33 * (v / H) ^ 1.5 end
	local cialo = table.create(w * h, false)
	for y = 0, h - 1 do
		for x = 0, w - 1 do
			local v = oy - y
			for _ = 1, 3 do
				-- przednia połowa pierścienia zwisa łukiem
				local d = (x - sr(math.clamp(v, 0, H))) / pr(math.clamp(v, 0, H))
				v = oy - y + (abs(d) < 1 and math.sqrt(1 - d * d) or 0) * pr(math.clamp(v, 0, H)) * .36
			end
			if v > 0 and v <= H then
				local r = pr(v)
				local d = (x - sr(v)) / r
				local p = (v * .062 + d * .16 - ob) % 1
				-- wstęga wystaje poza lejek, przerwa jest węższa: brzeg robi się postrzępiony
				if abs(d) < (p < .7 and 1.04 or .84) then
					local k
					if p < .7 then k = (p > .56 or p < .07) and (d > .5 and TRA.b[4] or TRA.b[2]) or p > .42 and (d > .45 and TRA.b[2] or TRA.a[1]) or d > .72 and TRA.a[2] or PAP
					else k = (x + y) % 2 == 0 and TRA.c or TRA.b[4] end
					cialo[y * w + x + 1] = k
				end
			end
		end
	end
	-- wierzch: spirala schodząca do środka
	local rx, cx, cy = pr(H), sr(H), oy - H
	for y = floor(cy - rx * .36), floor(cy + rx * .36) do for x = floor(cx - rx), floor(cx + rx) do
		local a, b = (x - cx) / rx, (y - cy) / (rx * .36)
		local d = math.sqrt(a * a + b * b)
		if d < 1 and y >= 0 then
			local p = (math.atan2(b, a) / (2 * pi) + d * 1.3 - ob) % 1
			cialo[y * w + x + 1] = d < .2 and TRA.c or p < .34 and PAP or p < .6 and TRA.a[1] or p < .8 and TRA.b[2] or TRA.b[4]
		end
	end end
	return zKonturem(cialo, w, h, ox, oy, function(y) return math.clamp(floor((oy - y) / 17 * 15.5), 0, 200) end)
end
-- ognisty ptak: f 0-5 = machnięcie skrzydłami
function M.feniks(rot, f)
	local o = R.model(rot, 1.05)
	local s = sin(f / 6 * 2 * pi)
	local s2 = sin((f - 1) / 6 * 2 * pi)
	local b = o:at(0, 0, 1.3 - s * .1)
	b:box(0, .1, -.3, .75, 1.5, .62, PAL.ogien) b:box(0, -.5, -.12, .56, .7, .56, PAL.ogienj) b:box(0, -1.02, .1, .6, .6, .56, PAL.ogienj) b:box(0, -1.42, .16, .26, .34, .24, PAP)
	for q = -1, 1, 2 do
		b:box(q * .31, -1.1, .34, .06, .2, .2, INK) b:at(q * .12, -.86, .62, 0, 1, -30):box(0, 0, 0, .16, .2, .6, PAL.ogienj)
		local w = b:at(q * .32, .05, .12, q * -8, 1, 0, -q * (s * 36 + 6))
		w:box(q * .55, -.1, -.09, 1.15, .7, .2, PAL.ogienj) w:box(q * .55, .42, -.08, 1.1, .4, .18, PAL.blysk) w:box(q * .6, .78, -.07, 1, .36, .16, PAL.ogien)
		local z = w:at(q * 1.1, 0, 0, q * -14, 1, 0, -q * s2 * 34)
		z:box(q * .5, -.05, -.08, 1.05, .6, .18, PAL.ogienj) z:box(q * .55, .4, -.07, 1, .36, .16, PAL.ogien) z:box(q * 1.12, .2, -.06, .36, .8, .16, PAL.ogien) z:box(q * 1.36, .34, -.05, .24, .5, .12, PAL.czerc)
	end
	for i = -1, 1 do local t = b:at(i * .16, .8, 0, i * 16, 1, 6 + s * 6) t:box(0, .55, -.08, .28, 1.2, .16, i == 0 and PAL.blysk or PAL.ogien) t:box(0, 1.25, -.07, .3, .36, .14, i == 0 and PAL.ogien or PAL.ogienj) end
	return R.duszek(o, { prog = .5 })
end
-- burzowa chmura z małych klocków: kilka zlepionych kul, spód płaski i ciemny; v = odmiana
function M.chmura(v)
	-- kłęby to koła: jasne od góry, ciemne pod spodem, a dół jest równy i granatowy jak przed burzą
	local w, h = 150, 74
	local KU = { { 26, 50, 15 }, { 47, 40, 20 }, { 124, 50, 14 }, { 104, 39, 20 }, { 62, 25, 17 }, { 88, 23, 18 }, { 75, 38, 24 }, { 36, 55, 12 }, { 112, 55, 12 } }
	local f, c = R.farba(PAL.skalaj), R.farba(PAL.cien)
	local ST = R.farba(PAL.stalj)
	local cialo = table.create(w * h, false)
	for y = 0, 62 do for x = 0, w - 1 do
		for n, q in KU do
			local r = q[3] + sin(v * pi / 2 + n * 1.7) * 1.1
			local a, b = (x - q[1]) / r, (y - q[2]) / r
			local d = a * a + b * b
			if d <= 1 then
				-- światło pada z lewej od góry
				local l = -b * .8 - a * .45 - (y - 30) * .016
				cialo[y * w + x + 1] = d > .86 and b > -.2 and n < 8 and f[4] or y > 56 and c[2] or y > 50 and ((x + y) % 2 == 0 and c[2] or f[4]) or l > .5 and R.PAP or l > .1 and ST[2] or l > -.35 and f[2] or f[3]
			end
		end
	end end
	return zKonturem(cialo, w, h, 75, 66, function() return 60 end)
end
-- lodowa kula z kolcami i jej odłamek
function M.orb(f)
	local o = R.model(f * 23, 1)
	local b = o:at(0, 0, 1.25, 0, 1, f * 30, f * 22)
	b:box(0, 0, -.55, 1.1, 1.1, 1.1, PAL.zimno) b:box(0, 0, -.35, 1.3, .7, .7, PAL.zimnoj) b:box(0, 0, -.35, .7, 1.3, .7, PAL.zimnoj)
	for i = 0, 5 do
		local s = i < 4 and b:at(0, 0, 0, i * 90, 1, 90) or b:at(0, 0, 0, 0, 1, i == 4 and 0 or 180)
		s:box(0, 0, .5, .42, .42, .4, PAL.zimnoj) s:box(0, 0, .85, .22, .22, .4, PAP)
	end
	return R.duszek(o, { prog = .7 })
end
function M.sopel(rot)
	local o = R.model(rot, 1)
	o:box(0, .1, 1, .26, .5, .26, PAL.zimno) o:box(0, -.3, 1.02, .22, .4, .22, PAL.zimnoj) o:box(0, -.62, 1.06, .12, .3, .14, PAP)
	return R.duszek(o, { prog = .5 })
end
-- odprysk pękającej strzały
function M.drzazga(rot)
	local o = R.model(rot, 1)
	o:box(0, .2, 1.05, .16, .6, .16, PAL.skoraj) o:box(0, -.2, 1.02, .32, .3, .2, PAL.zielj) o:box(0, -.42, 1.04, .16, .22, .16, PAP)
	return R.duszek(o, { prog = .4, cien = false })
end
-- czarna dziura na ziemi: wir z trzech ramion, f 0-7 = obrót; ro = promień w klockach
local WIR = {}
function M.wirek(f, ro)
	WIR.k = WIR.k or { R.u32(R.hx(PAL.fiolet)), R.u32(R.hx(PAL.rzad3)), R.u32(R.hx(PAL.fioletj)), R.u32(R.hx(PAL.cien)) }
	local C = WIR.k
	local rx, ry = math.floor(ro * 21.21), math.floor(ro * 12.73)
	local w, h = 2 * rx + 1, 2 * ry + 1
	local s = { w = w, h = h, ox = -rx, oy = -ry, col = buffer.create(w * h * 4), z = buffer.create(w * h) }
	for r = 0, h - 1 do for q = 0, w - 1 do
		local dx, dy = (q - rx) / rx, (r - ry) / ry
		local d = math.sqrt(dx * dx + dy * dy)
		if d <= 1 then
			local k
			if d < .27 then k = R.INK elseif d < .27 + 2.4 / rx * 2 then k = R.PAP
			else
				local v = (math.atan2(dy, dx) / (2 * pi) * 3 + 2.6 * (1 - d) ^ .75 - f / 8) % 1
				local g = .16 + .5 * (1 - d) -- ramię grubieje ku środkowi
				if v < g then k = v < g * .3 and C[3] or v < g * .68 and C[1] or C[2]
				elseif v < g + .07 or d < .42 then k = R.INK
				elseif (q + r) % 2 == 0 and d < .93 then k = C[4] end
			end
			if k then buffer.writeu32(s.col, (r * w + q) * 4, k) end
		end
	end end
	return s
end
return M
