--!native
--!optimize 2
-- Boss bagna: OLD MOSSBACK, żółw jaszczurowaty tak stary, że na skorupie wyrosła mu wyspa z wierzbą. Tu jest jego wygląd i wejście na arenę; walka jest w Las2d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, SL = PAL.tusz, PAL.papier, PAL.l2sluz
M.SK = 2.7 -- ile razy większy od zwykłych stworów
local function owal(o, x, y, z, w, d, h, c) o:m(x, y, z, w, d * .52, h, c) o:m(x, y, z, w * .56, d, h, c) o:m(x, y, z, w * .84, d * .84, h, c) end

-- ---------- wyspa na skorupie ----------
-- fa = faza walki: 2 = wierzba traci liście i pęka latarnia, 3 = z grzybów sączy się jad i świeci
local function wyspa(s, fa, f)
	local MECH, MJ = PAL.mech, PAL.mechj
	owal(s, 0, .6, 8.8, 11, 11.6, 1.3, PAL.l2lisc) owal(s, .4, .4, 9.9, 8.4, 8.6, .7, MJ)
	-- krzywa wierzba z brodami mchu
	local p = s:at(.16, .24, .98, 0, 1, -6, 9)
	p:m(0, 0, 0, 3, 3, 1.4, PAL.l2kora) for i = 0, 3 do p:m(-i * .35, i * .2, i * 1.7, 2 - i * .15, 2 - i * .15, 2, PAL.l2kora) end
	if fa < 3 then
		local k = p:at(-.12, .05, .7) owal(k, 0, 0, 0, 7.4, 7, 1.7, PAL.drzewo7) owal(k, 0, 0, 1.5, 5.4, 5, 1.3, PAL.drzewo2) if fa < 2 then owal(k, 0, 0, 2.6, 3, 2.8, .9, PAL.drzewo2) end
		for i = 0, fa == 1 and 7 or 4 do local a = i * pi / 4 + .3 local dl = 2.4 + i % 3 * 1.1 k:m(cos(a) * 3.3, sin(a) * 3.2, .8 - dl, .9, .9, dl, i % 2 == 0 and MJ or PAL.drzewo4) end
	else for i, q in { { 0, 0, 24 }, { 90, 0, 40 }, { 210, 0, 52 } } do local g = p:at(-.12, .05, .68, q[1], 1, q[3]) g:m(0, 0, 0, .9, .9, 4.4 - i * .5, PAL.l2kora) g:m(0, 0, 3.6 - i * .5, .6, .6, 1.6, PAL.wrogj) end end
	-- latarnia na gałęzi albo na słupku i tabliczka, że wyspa jest prywatna
	s:m(-3.6, -2.6, 9.6, .7, .7, 4.6, PAL.pien) s:m(-3.6, -3.4, 13.4, .7, 2.2, .7, PAL.pien) if fa < 2 then s:m(-3.6, -4.2, 11, 1.5, 1.5, 1.9, PAL.swiatlo) s:m(-3.6, -4.2, 12.8, 1.9, 1.9, .5, PAL.latarnia) else s:m(-3.6, -4.2, 11.4, 1.5, 1.5, 1.1, PAL.latarnia) end
	s:m(3.2, -3.6, 9.6, .7, .7, 2.6, PAL.pien) s:m(3.2, -4, 11.6, 3.8, .6, 2.2, PAL.wieko) s:m(3.2, -4.4, 12.2, 1, .3, .8, PAL.krem) for i = -1, 1 do s:m(3.2 + i * .6, -4.4, 13, .4, .3, .4, PAL.krem) end
	-- grzyby, od trzeciej fazy świecą
	for i, q in { { -4.2, 2.6, 1.6, 2.8 }, { -2.4, 4.6, 1, 2 }, { 4.8, 2.8, 1.2, 2.2 }, { .2, -4.8, .8, 1.6 } } do
		s:m(q[1], q[2], 9, .9, .9, q[3] + 1, PAL.krem) owal(s, q[1], q[2], 9.8 + q[3], q[4], q[4], .9, fa == 3 and SL or PAL.fiolet) if fa == 3 then s:m(q[1] + (i + f) % 2 * .5, q[2], 11.6 + q[3] + f % 2 * .5, .6, .6, .6, PAL.blyskj) else s:m(q[1], q[2], 10.6 + q[3], q[4] * .5, q[4] * .5, .5, PAL.fioletj) end
	end
end
-- skorupa: rant z zębami, trzy piętra i kolczaste grzbiety
local function skorupa(b, fa, f, bezW)
	local A, C, J = PAL.mrokj, PAL.mrok, PAL.szary
	owal(b, 0, .6, 0, 20, 21.4, 2.2, C)
	for i = 0, 11 do local a = i / 12 * 2 * pi b:at(cos(a) * .98, sin(a) * 1.04 + .06, .06, math.deg(a)):m(0, 0, 0, 2.2, 3.6, 1.8, i % 2 == 0 and J or PAL.skalaj) end
	owal(b, 0, .6, 2, 18.4, 19.6, 2.6, A) owal(b, 0, .6, 4.4, 16, 17, 2.6, A) owal(b, 0, .6, 6.8, 12.8, 13.6, 2.2, A)
	for q = -1, 1 do for i = 0, 3 do if q ~= 0 or i % 3 == 0 then local z, w = q == 0 and 5.2 or ({ 3.6, 5.4, 5.4, 3.6 })[i + 1], ({ 2.2, 2.8, 2.8, 2.2 })[i + 1] b:m(q * 6.6, -6 + i * 4.4, z, w, w, 2.4, J) b:m(q * 6.6, -6 + i * 4.4, z + 2.2, w * .5, w * .5, 1.5, PAL.krem) end end end
	-- mech spływa po bokach
	for i, q in { { -8.4, -3, 1.6, 1.2, 3.4 }, { 8.6, 1, 1.8, 1.2, 4 }, { -7.6, 6, 2.2, 1.4, 3 }, { 6.4, 8, 1.8, 3, 2.4 }, { -2.6, -9.2, 1.4, 3.6, 1.2 }, { 4, -8.6, 2, 2.6, 1.2 } } do b:m(q[1], q[2], q[3], q[4], q[5], 2.6 + i % 2, i % 2 == 0 and PAL.mechj or PAL.l2lisc) end
	if fa > 1 then for _, q in { { -8.9, 1.4, 60 }, { 7.6, -5, -40 } } do local r = b:at(q[1] * .1, q[2] * .1, .3, q[3]) r:m(0, 0, 0, .8, 4.6, 3, INK) r:m(1.2, 1, 1, .8, 2.4, 2.4, INK) end end
	if not bezW then wyspa(b, fa, f) end
end
-- głowa: hak dzioba, brew jak daszek, broda z wodorostów; szcz = rozwarcie, oko = 0 zamknięte
local function glowa(h, szcz, oko, fa, wyp, rob)
	local A, J, D = PAL.kosz, PAL.l2skorj, PAL.pazur
	local w = 1 + (wyp or 0)
	owal(h, 0, 0, 0, 8.4 * w, 7.6, 3.4, A) h:m(0, .4, 3.2, 6, 5, 1.1, J)
	if (wyp or 0) > 0 then for q = -1, 1, 2 do owal(h, q * 4.2 * w, 0, -.8, 4, 5, 4, J) end end
	local g = h:at(0, -.2, .12, 0, 1, -szcz * .62)
	g:m(0, -3.4, .3, 6.6, 4.6, 3, A) g:m(0, -3.2, 3, 4.6, 4, .9, J) g:m(0, -6, .2, 5, 1.6, 2.6, D) g:m(0, -6.9, -1.3, 2.4, 1.3, 3.4, D) g:m(0, -3.2, -.3, 6.2, 4.4, .7, PAL.roz)
	for q = -1, 1, 2 do g:m(q * 2.7, -4, -.7, .9, 3.6, 1.2, D) g:m(q * 1, -6.9, 2, .7, .5, .6, INK) end
	for q = -1, 1, 2 do
		h:m(q * 3.6 * min(w, 1.1), -2.2, 2.3, 1.9, 2.8, 2, INK) if oko > 0 then h:m(q * 4 * min(w, 1.1), -2.5, 2.4, 1.4, 2.4, oko == 2 and 1.9 or 1.2, fa == 3 and PAL.czerj or PAL.blysk) h:m(q * 4.3 * min(w, 1.1), -3, 2.5, 1, .8, 1.6, INK) else h:m(q * 3.9, -2.4, 2.9, 1.5, 2.6, .4, J) end
		h:at(q * .36 * min(w, 1.1), -.22, .44, 0, 1, 6, q * -10):m(0, 0, 0, 3.2, 4.2, 1.1, PAL.l2kora) h:m(q * 3.6, .8, 4.8, 1, 1, 1.8, D)
	end
	local d = h:at(0, -.1, -.02, 0, 1, szcz * .5)
	d:m(0, -3.8, -1.6, 6, 6.4, 1.6, A) d:m(0, -3.6, -.2, 4.6, 5.4, .4, PAL.czerj) d:m(0, -7, -1.2, 3.4, 1.2, 1.9, D) for q = -1, 1, 2 do d:m(q * 2.8, -4.4, -.2, .8, 4, .9, D) end
	-- mokre wodorosty zamiast brody i haczyk po czyimś nieudanym łowieniu
	for i = -1, 1 do d:m(i * 1.8, -4.6 + abs(i), -4.2 + abs(i) * .8, 1.1, 1, 2.8, i == 0 and PAL.mechj or PAL.mech) end
	d:m(3.2, -5.6, -2.4, .5, .5, 2.2, PAL.stalj) d:m(3.2, -6.2, -2.6, .5, 1.6, .5, PAL.stalj)
	if szcz > 15 then h:m(0, -1.6, -.4, 5, 1.6, 3.4, PAL.czerc) end
	-- język jak tłusty, świecący robak: przynęta
	if rob then for i = 0, 5 do local s = sin(i * 1.3 + rob * pi / 2) d:m(s * (.4 + i * .18), -2 - i * 1.15, .2 + i * .62, 1.5 - i * .1, 1.6, 1.3, i > 3 and PAL.blyskj or i % 2 == 0 and PAL.roz or PAL.czerj) end local s = sin(7.8 + rob * pi / 2) d:m(s * 1.5, -8.9, 4, 2, 2, 2, PAL.blysk) d:m(s * 1.5, -8.9, 4.6, 1.2, 1.2, 1.2, PAL.blyskj) end
end
-- łapa jak pień z pazurami; n = część, w której stoi
local function lapa(n, z, k)
	n:m(0, 0, z + 1.4, 4.2 * k, 4.4 * k, 4.4, PAL.kosz) n:m(0, 0, z + 4.4, 3.4, 3.6, 1.6, PAL.koszc) n:m(0, -.6, z, 5.2 * k, 5.6 * k, 1.9, PAL.kosz) for i = -1, 1 do n:m(i * 1.7 * k, -3.6 * k, z, 1.1, 1.8, 1.4, PAL.pazur) end n:m(0, -2.4 * k, z + 2.6, 3, .5, 1.6, PAL.l2skorj)
end
local function ogon(b, sk, pod, dl)
	local t = b:at(0, 1, .1, sk * .4, 1, pod or 0)
	for i = 0, 4 do t:m(0, 1.8, 0, 4.4 - i * .6, 4.2 * (dl or 1), 3.4 - i * .45, i % 2 == 0 and PAL.kosz or PAL.koszc) t:m(0, 1.8, 3 - i * .42, 1.4, 1.8, 1.9 - i * .15, PAL.pazur) t = t:at(0, .34 * (dl or 1), 0, sk * .5, 1, 0) end
	-- na końcu maczuga z korzenia
	owal(t, 0, 1.6, -1, 5, 5, 3.6, PAL.l2kora) for i = 0, 3 do local a = i * pi / 2 + .4 t:m(cos(a) * 2.8, 1.6 + sin(a) * 2.8, .2, 1.4, 1.4, 1.4, PAL.pazur) end
end

-- ---------- żółw ----------
-- an: spi 2, stoi 4, idzie 8, ryk 4, klap 4 (0-1 chowa głowę, 2 wystrzela, 3 zatrzaśnięty), ogon 5 (0-1 zamach, 2-4 omiata), kryje 2, wir 1,
-- staje 4 (3 leży płasko), bezgl 1 (głowa jest osobnym duszkiem na długiej szyi), wabi 5 (0-3 robak w pysku, 4 zatrzask), trzep 4, curl 4 (0 zamach łapą, 1 pchnięcie, 2-3 zamiata tor miotłą), kwitnie 7 (pokonany zasypia i zarasta kwiatami), lyk 4 (0-2 wciąga powietrze, 3 kłapie), pluje 3, tupie 3 (0-1 unosi łapę, 2 wbija), plecy 4, skok 2, garb 4 (płynie; 4-7 = wystają ślepia), miota 3
function M.zolw(rot, an, f, fa)
	local o = R.model(rot, M.SK)
	local z, prz, bok, szcz, oko, gy, gz, gt, gr, og, ogp, wyp = 3.6, 0, 0, 4, 2, 0, 0, 0, 0, 0, 0, 0
	local L = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 } } -- łapy: przesunięcie w przód i uniesienie
	local fk, rozkr = f / 8 * 2 * pi, 0
	if an == "stoi" then local q = ({ 0, 1, 2, 1 })[f + 1] z += q * .18 gz = q * .15 og = ({ -8, 0, 8, 0 })[f + 1] gr = q * 2 - 2
	elseif an == "idzie" then for i = 1, 4 do local s = fk + ({ 0, pi, pi * 1.1, pi * .1 })[i] L[i] = { cos(s) * 2.6, max(0, sin(s)) * 1.6 } end z += abs(sin(fk)) * .5 bok = sin(fk) * 2.5 gz, gy, og, gr = sin(fk * 2) * .4, sin(fk * 2) * .8, sin(fk) * 14, sin(fk) * 6
	elseif an == "ryk" then prz, gt, szcz, z, gy, og = -7, -26 + f % 2 * 6, 48 + f % 2 * 10, 4, 1, f % 2 * 20 - 10
	elseif an == "klap" then gy = ({ -3.4, -4.6, 6, 5 })[f + 1] szcz = ({ 26, 44, 52, 0 })[f + 1] prz = ({ -2, -5, 7, 8 })[f + 1] gt = ({ -4, -8, 4, 12 })[f + 1] gz = ({ .5, 1.2, -.6, -1.6 })[f + 1] for i = 1, 2 do L[i][1] = f > 1 and 1.6 or -.8 end
	elseif an == "ogon" then og, ogp = ({ 46, 62, 0, -44, -60 })[f + 1], f < 2 and 10 or -2 gr = ({ 24, 34, 0, -20, -26 })[f + 1] bok = ({ 3, 5, 0, -4, -5 })[f + 1] szcz = 12
	elseif an == "kryje" then z, gy, szcz, prz = f == 0 and 2 or .4, f == 0 and -4 or -6.4, 0, 0 bok = f == 0 and -4 or 4
	elseif an == "wir" then z = .5
	elseif an == "staje" then if f < 3 then prz, z, gy, gt, szcz = ({ -20, -50, -60 })[f + 1], ({ 5, 9.6, 11.4 })[f + 1], 0, ({ 4, 20, 14 })[f + 1], ({ 20, 34, 50 })[f + 1] ogp = ({ 14, 40, 48 })[f + 1] else z, prz, szcz, gz, gy, gt, rozkr = .6, 0, 34, 1.4, 1.6, -8, 1 end
	elseif an == "bezgl" then prz, z, og = 6, 3, f * 10 - 5 for i = 1, 2 do L[i][1] = 1.8 end
	elseif an == "wabi" then z, rozkr, gz = .6, 1, .6 if f < 4 then szcz, gy, gt = 74, 1.4, -20 + f % 2 * 3 else szcz, gy, gt, prz = 0, 6, 10, 5 end
	elseif an == "trzep" then local q = ({ -1, .3, 1, -.3 })[f + 1] bok, gr, og, szcz, oko, z = q * 17, -q * 26, -q * 40, 10, 0, 4.2 + abs(q) * .6
	elseif an == "curl" then prz, gr, gt, gz, szcz, og = ({ -6, 9, 5, 5 })[f + 1], ({ 18, -6, 20, -20 })[f + 1], ({ -6, 6, 8, 8 })[f + 1], f > 1 and -.8 or .4, ({ 8, 34, 5, 5 })[f + 1], ({ -14, 10, -8, 8 })[f + 1] L[2], L[1] = ({ { -2.6, 2.8 }, { 4.6, .6 }, { 1, 0 }, { 1, 0 } })[f + 1], { .8, 0 }
	elseif an == "lyk" then if f < 3 then prz, szcz, gt, wyp, gy = 3, 62, -4, .06 + f * .1, 1.4 + f % 2 * .6 else prz, szcz, wyp, gy, gt = 7, 0, .34, 4, 8 end
	elseif an == "pluje" then prz, gt, szcz, wyp, gy = ({ 2, -6, -12 })[f + 1], ({ 6, -20, -46 })[f + 1], ({ 0, 4, 54 })[f + 1], ({ .24, .34, .04 })[f + 1], f == 2 and 2 or -1
	elseif an == "tupie" then z, prz = ({ 4.4, 5, 3 })[f + 1], ({ -7, -10, 4 })[f + 1] bok = ({ -6, -9, 0 })[f + 1] szcz = 20 L[1], L[2] = { f < 2 and 1.4 or 0, 0 }, { f < 2 and 2 or 1.4, f < 2 and 3.4 + f or 0 }
	elseif an == "skok" then z, prz, szcz, gt, rozkr, gy = 3, f == 0 and -24 or 14, 50, f == 0 and 6 or -14, 2, 2 og = 0
	elseif an == "miota" then og, ogp = ({ 30, 60, -40 })[f + 1], ({ -18, -30, 16 })[f + 1] bok = ({ 3, 6, -6 })[f + 1] gr = ({ -20, -30, 16 })[f + 1] szcz = 14
	elseif an == "spi" or an == "kwitnie" then z, gy, szcz, oko = -1.8, -7, 0, 0 if an == "kwitnie" then fa = 1 end end
	if an == "garb" then -- płynie: widać tylko wyspę, a dookoła pianę
		local b = o:at(0, 0, -.46 + ({ 0, .05, .1, .05 })[f % 4 + 1], 0, 1, 0, ({ -2, 0, 2, 0 })[f % 4 + 1])
		skorupa(b, fa, f % 4)
		if f > 3 then -- ta wyspa jest prawdziwa: z wody wystaje łeb ze ślepiami
			owal(o, 0, -13, 0, 8, 6.4, 2.6, PAL.kosz) for q = -1, 1, 2 do owal(o, q * 2.4, -13.6, 2, 3, 3, 1.8, PAL.l2skorj) o:m(q * 2.6, -15, 2.4, 1.7, .5, 1.4, fa == 3 and PAL.czerj or PAL.blysk) o:m(q * 2.6, -15.3, 2.6, .6, .3, 1, INK) end for q = -1, 1, 2 do o:m(q * 1, -16.4, 1, .8, .5, .6, INK) end
		end
		for i = 0, 13 do local a = i / 14 * 2 * pi local r = 10.6 + (i + f) % 2 * .8 o:at(cos(a) * r * .1, sin(a) * r * .106 + .06, 0, math.deg(a)):m(0, 0, 0, 1.4, 3.6, .8, (i + f) % 3 == 0 and PAP or PAL.l2wodaj) end
		for q = -1, 1, 2 do o:m(q * 2.6, -13 - f % 2, 0, 1.6, 3.4, .7, PAP) end
		return R.duszek(o, { prog = 1.1, hatch = true })
	end
	if an == "plecy" then -- leży na skorupie, macha łapami, brzuch na wierzchu
		local b = o:at(0, 0, .9, 0, 1, 0, 180 + ({ -9, -3, 9, 3 })[f + 1])
		skorupa(b:at(0, 0, 0), fa, f, true)
		b:m(0, .4, -1.4, 14, 16, 1.6, PAL.l2skorj) b:m(0, .4, -2.4, 11, 13.6, 1.2, SL) for i = -1, 1 do b:m(0, .4 + i * 4.2, -2.6, 10.6, .6, .4, PAL.szlam) end b:m(0, .4, -2.7, .6, 13, .4, PAL.szlam)
		for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local s = ((f + i) % 4 < 2 and 1 or -1) local n = b:at(q * .8, p * .72 + .04, -.06, q * p * -28, 1, s * 22, q * 24) n:m(0, 0, -5, 4, 4.2, 5.6, PAL.kosz) n:m(0, -.6, -6.6, 5, 5.2, 2, PAL.kosz) for k = -1, 1 do n:m(k * 1.6, -3.4, -6.4, 1.1, 1.6, 1.3, PAL.pazur) end end
		-- głowa zwisa do góry brzuchem, język na wierzchu
		local h = b:at(0, -1.22, .1, (f % 2 * 2 - 1) * 12, 1, 14) glowa(h, 30, 0, fa) h:m(1.4, -7.4, -.6, 1.8, 4, .6, PAL.roz)
		ogon(b:at(0, 0, 0), (f - 1.5) * 24, -8, .9)
		-- wierzba i latarnia leżą połamane obok
		o:at(1.25, .5, 0, 40):m(0, 0, 0, 1.6, 6, 1.4, PAL.l2kora) if fa < 3 then owal(o, 13.6, 8, 0, 5, 5, 2, PAL.drzewo7) end
		return R.duszek(o, { prog = 1.1, hatch = true })
	end
	local kryj = an == "wir" or an == "spi" or an == "kwitnie" or an == "kryje" and f == 1
	-- łapy stoją na ziemi, tułów buja się nad nimi
	if not kryj then for i = 1, 4 do
		local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1
		if rozkr > 0 then local n = o:at(q * .92, p * .72, rozkr == 2 and .34 or 0, q * (p < 0 and 52 or 128)) if rozkr == 2 then n = n:at(0, 0, 0, 0, 1, p < 0 and 20 or -10) end n:m(0, -2, .4, 4.2, 6, 3, PAL.kosz) n:m(0, -5.4, 0, 5.2, 4, 2, PAL.kosz) for k = -1, 1 do n:m(k * 1.7, -7.8, 0, 1.1, 1.8, 1.4, PAL.pazur) end
		elseif an == "staje" and i < 3 then local n = o:at(q * .86, f == 0 and -.5 or .1, z * .1 + ({ .3, .66, .84 })[f + 1], q * 24, 1, -70) lapa(n, -4, .9)
		else lapa(o:at(q * .82, (p * 6.8 + .6 - L[i][1]) * .1 + (an == "staje" and .1 or 0), L[i][2] * .1, q * (p < 0 and 14 or -14)), 0, p < 0 and 1.05 or .95) end
	end end
	local b = o:at(0, an == "staje" and f < 3 and .3 + f * .12 or 0, z * .1, 0, 1, prz, bok)
	owal(b, 0, .4, -1.2, 15, 17, 1.6, PAL.l2skorj) if an == "staje" or an == "skok" then owal(b, 0, .4, -1.7, 12, 14, .8, SL) for i = -1, 1 do b:m(0, .4 + i * 4.2, -2, 11, .6, .5, PAL.szlam) end end
	skorupa(b, fa, f)
	if an == "curl" and f > 1 then local m = o:at(f == 2 and .5 or -.5, -2.6, 0, f == 2 and 20 or -20) m:m(0, 0, 0, 7.6, 2.6, 1.5, PAL.karton) m:m(0, 0, 1.4, 6.4, 2.2, 1.3, PAL.czerc) m:at(0, .02, .24, 0, 1, -48):m(0, 0, 0, 1.1, 1.1, 9, PAL.pien) end -- miotła w pysku
	if an == "bezgl" then ogon(b, og, ogp) owal(b, 0, -9.4, -.2, 6.6, 4, 4.2, PAL.koszc)
	elseif not kryj then
		-- szyja z fałdami, potem głowa
		local n = b:at(0, -.9, -.02 + gz * .1, gr, 1, -prz * .6)
		local dl = max(0, gy + 3) owal(n, 0, -dl * .5 - .6, -.2, 6, dl + 4, 4, PAL.koszc) for i = 0, dl // 3 do n:m(0, -1 - i * 3, -.4, 6.6, 1, 4.6, PAL.l2skorj) end
		glowa(n:at(0, -(gy + 3.6) * .1, .02, gr * .4, 1.12, gt), szcz, oko, fa, wyp, an == "wabi" and f < 4 and f or nil)
		ogon(b, og, ogp)
	else
		-- schowany: w ciemnych otworach świecą tylko oczy
		b:m(0, -9.8, .2, 7.4, 1.6, 2.6, INK) if an ~= "spi" and an ~= "kwitnie" then for q = -1, 1, 2 do b:m(q * 1.8, -10.8, 1, 1.4, .4, 1.2, fa == 3 and PAL.czerj or PAL.blysk) end else b:m(0, -10.4, .4, 3.4, 1, 1.4, PAL.pazur) end
		for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 b:at(q * .86, p * .66 + .06, .02, q * p * -36):m(0, 0, 0, 1.8, 4.6, 2.2, INK) end
		if an == "wir" then for i = 0, 7 do local a = i * pi / 4 + .3 o:at(cos(a) * 1.16, sin(a) * 1.2, 0, math.deg(a)):m(0, 0, 0, 1.4, 4.4, 1 + i % 2, i % 2 == 0 and PAL.l2bloto or PAL.l2blotoc) end end
	end
	-- śpiący jest po prostu wyspą: brzeg z trzcin i błota
	if an == "spi" or an == "kwitnie" then for i = 0, 15 do local a = i / 16 * 2 * pi o:m(cos(a) * 11.4, sin(a) * 12 + .6, 0, 4.4, 4.4, 1 + i % 3 * .5, i % 3 == 0 and PAL.l2lisc or PAL.l2blotoc) if i % 3 == 1 then for k = 0, 1 do o:m(cos(a) * 11.8 + k * 1.2, sin(a) * 12.4 + .6 + k, 1, .5, .5, 4.4 + k, PAL.mech) o:m(cos(a) * 11.8 + k * 1.2, sin(a) * 12.4 + .6 + k, 3.6 + k, 1, 1, 2, PAL.skrzynia) end end end end
	if an == "kwitnie" then
		-- kwiaty wschodzą po kolei; od 4 na skorupie siada kaczka, 5 = jedno oko jeszcze zerka, 6 = kaczka kwacze
		local K = { PAL.roz, PAP, PAL.fioletj, PAL.blyskj, PAL.niebj }
		for i = 0, min(f, 4) * 5 do local a, r = i * 2.4, 2 + i % 6 * 1.25 local x, y = cos(a) * r, sin(a) * r * 1.05 + .6 local h = 8.6 - r * r * .07 b:m(x, y, h, .5, .5, 2.2, PAL.drzewo2) b:m(x, y, h + 2, 3.6, 1.4, .9, K[i % 5 + 1]) b:m(x, y, h + 2, 1.4, 3.6, .9, K[i % 5 + 1]) b:m(x, y, h + 2.3, 1.4, 1.4, 1, PAL.zloto) end
		if f == 5 then b:m(0, -11.2, 3.4, 7.4, .6, 3.2, INK) b:m(-1.8, -11.7, 3.8, 2.6, .5, 2.4, PAL.blysk) b:m(-1.8, -12, 4.1, .8, .3, 1.7, INK) end
		if f > 3 then local k = b:at(.02, -.5, .98, -30, 1.45) k:m(0, 0, 0, 3.4, 5, 2.6, PAP) k:m(0, 2.6, 1.2, 2, 1.6, 1.4, PAP) for q = -1, 1, 2 do k:m(q * 1.9, .3, .8, .6, 3.4, 1.5, PAL.sylw) end k:m(0, -2, 2, 2, 2, 3.4, PAL.drzewo7) k:m(0, -2, 2.6, 2.3, 2.3, .6, PAP) k:m(0, -3.4, f == 6 and 4.4 or 3.8, 1.5, 1.6, .5, PAL.zloto) if f == 6 then k:m(0, -3.2, 3.5, 1.4, 1.3, .5, PAL.zlotoc) end for q = -1, 1, 2 do k:m(q * 1.05, -2.6, 4.4, .3, .5, .6, INK) end end
	end
	return R.duszek(o, { prog = 1.1, hatch = true })
end
-- ---------- rzeczy żółwia, które rysują się osobno ----------
-- głowa na końcu wyciągniętej szyi; szcz: 0 rozwarta, 1 zatrzaśnięta, 2 leży i dyszy
function M.leb(rot, f, fa) local o = R.model(rot, M.SK) glowa(o:at(0, 0, .1, 0, 1.12, f == 2 and 6 or 0), ({ 54, 0, 16 })[f + 1], f == 2 and 1 or 2, fa) return R.duszek(o, { prog = 1.1, hatch = true }) end
-- jeden krąg szyi (co .8 klocka)
function M.krag(rot, f) local o = R.model(rot, M.SK) owal(o, 0, 0, 0, 5.6, 4.6, 3.8, PAL.koszc) o:m(0, 0, -.2, 6.2, 1, 4.4, PAL.l2skorj) if f == 1 then o:m(0, 0, 3.8, 1.4, 1.6, 1.3, PAL.pazur) end return R.duszek(o, { prog = .7 }) end
-- sucha kępa wynurzająca się z wody
function M.kepa(f) local o = R.model(f * 40, 1) for _, q in { { 0, 0, 57, 1.6, PAL.l2skor }, { 2, 1, 47, 2.6, PAL.l2skorj }, { -4, 3, 22, 3.3, PAL.mechj }, { 9, -8, 16, 3.2, PAL.mechj } } do owal(o, q[1], q[2], -3, q[3], q[3], q[4] + 3, q[5]) end for i = 0, 6 do local a = i * .9 + f o:m(cos(a) * 23, sin(a) * 23, 1, 2, 2, 5 + i % 3 * 2, i % 2 == 0 and PAL.mech or PAL.l2lisc) end return R.duszek(o, { prog = 1 }) end
-- maluch schowany w skorupie jak kamień do curlingu, z rączką w barwie drużyny: f = drużyna * 8 + klatka obrotu
function M.maly(f) local o = R.model(f % 8 * 45, 1.8) owal(o, 0, 0, .3, 8.6, 9.2, 1.6, PAL.mrok) owal(o, 0, 0, 1.6, 7.4, 8, 2, PAL.mrokj) owal(o, 0, 0, 3.4, 4.6, 5, 1.2, PAL.szary) for i = 0, 3 do local a = i * pi / 2 + .78 o:m(cos(a) * 4.2, sin(a) * 4.4, 0, 2.2, 2.2, 1.4, PAL.kosz) end o:m(0, -5, .8, 3, 2.4, 2.4, PAL.kosz) for q = -1, 1, 2 do o:m(q * 1, -6.2, 1.8, .7, .4, 1, PAL.blysk) end local c = f > 7 and PAL.zloto or PAL.czer owal(o, 0, 0, 2.3, 9, 9.6, .8, c) o:m(0, 1.4, 4.4, 1.3, 1.3, 2.4, PAL.stalj) o:m(0, -.6, 6.4, 1.7, 5.4, 1.3, c) return R.duszek(o, { prog = .7 }) end
-- co spada z wyspy na skorupie: latarnia, tabliczka, grzyb
function M.latar(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .3, 0, 1, f * 45) b:m(0, 0, -2, 3.4, 3.4, 4.4, PAL.swiatlo) for _, z in { -2.6, 2.2 } do b:m(0, 0, z, 4.4, 4.4, 1, PAL.latarnia) end b:m(0, 0, 3.2, 1, 1, 2, PAL.latarnia) return R.duszek(o, { prog = .6 }) end
function M.tabl(f) local o = R.model(f * 45, 1.9) local b = o:at(0, 0, .4, 0, 1, f * 45) b:m(0, 0, -6, 1.4, 1.4, 8, PAL.pien) b:m(0, -.6, 0, 9, 1.2, 5.4, PAL.wieko) b:m(0, -1.4, 1, 2.6, .4, 2, PAL.krem) for i = -1, 1 do b:m(i * 1.5, -1.4, 3.2, 1, .4, 1, PAL.krem) end return R.duszek(o, { prog = .7 }) end
function M.grzyb(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .3, 0, 1, f * 45) b:m(0, 0, -3, 2.4, 2.4, 4, PAL.krem) owal(b, 0, 0, .6, 7, 7, 2.2, PAL.fiolet) owal(b, 0, 0, 2.6, 4, 4, 1.2, PAL.fioletj) for i = 0, 3 do local a = i * pi / 2 b:m(cos(a) * 2.4, sin(a) * 2.4, 2.4, 1.2, 1.2, .8, SL) end return R.duszek(o, { prog = .6 }) end
-- środek domu z curlingu: guzik wdeptany w błoto; obręcze dookoła rysuje podłoga w Las2d.luau, żeby nie zasłaniały torów
function M.dom() local o = R.model(45, 1) owal(o, 0, 0, 0, 13, 13, .6, PAL.czer) owal(o, 0, 0, 0, 6, 6, 1, PAP) return R.duszek(o, { prog = 9, cien = false }) end
-- gejzer błota: 0 wzbiera, 1-2 bije w górę, 3 opada
function M.gejzer(f)
	local o, h = R.model(20, 1), ({ 16, 58, 66, 26 })[f + 1]
	for i = 0, 8 do local a = i * .7 local r = 11 + f * 2 o:at(cos(a) * r * .1, sin(a) * r * .1, 0, i * 40):m(0, 0, 0, 12, 10, 5 + i % 3 * 3, i % 2 == 0 and PAL.l2bloto or PAL.l2blotoc) end
	owal(o, 0, 0, 0, 19, 19, h * .5, PAL.l2blotoc) owal(o, 0, 0, h * .4, 14, 14, h * .36, PAL.l2bloto) owal(o, 0, 0, h * .7, 9, 9, h * .3, PAL.skoraj)
	if f > 0 then for i = 0, 11 do local a = i * 2.4 + f local r, z = 8 + i % 4 * 5 + f * 3, h * (.35 + i % 5 * .17) - (f == 3 and i or 0) o:at(cos(a) * r * .1, sin(a) * r * .1, max(0, z * .1), i * 33):m(0, 0, 0, 6 - i % 3, 6 - i % 3, 6 - i % 3, i % 4 == 0 and PAL.l2wodaj or i % 2 == 0 and PAL.l2bloto or PAL.l2blotoc) end end
	return R.duszek(o, { prog = .9, hatch = true })
end
return M
