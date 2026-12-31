--!native
--!optimize 2
-- Bossowie kanałów: Gnaw (kret-górnik), Big Gloop (galareta, która wszystko połyka) i Król Szczurów. Wygląd, pozy, ataki, pociski i sceny pokonania.
-- Dokłada się do Bestie.luau: liczby są w Be.T, ruch w K.RU, wygląd w K.rysuj. K.mozg (wybór ataku) bierze też Brutus ze Zlom.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local K = { RU = {}, POC = {}, KL = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, OG = PAL.tusz, PAL.papier, PAL.ogon
local g = Random.new()
K.TYP = { kopacz = true, szlamkrol = true, krol = true }

-- ---------- cegiełki wyglądu (0,1 klocka, przód patrzy na -y) ----------
function K.pysk(h, c, cj, ok, k) -- głowa szczura; k = jak szeroka
	h:m(0, -1.2, 0, 5.4 * k, 4.8, 4.6, c) h:m(0, -4.4, .1, 3.4 * k, 2.6, 2.8, cj) h:m(0, -6, 1.3, 1.5, .9, 1.3, OG)
	for q = -1, 1, 2 do
		h:m(q * 2.6 * k, .1, 3.4, 2.8, 1.1, 3.4, c) h:m(q * 2.6 * k, -.6, 3.9, 1.7, .4, 2.2, OG)
		h:m(q * 1.7 * k, -3.7, 2.4, 1.3, .5, 1.4, INK) h:m(q * 1.7 * k, -4, 2.7, .8, .3, .8, ok)
		h:m(q * .55, -5.6, -.7, .8, .5, 1.1, PAP)
	end
end
-- ogon z odcinków, które zachodzą na siebie, więc nie widać przerw
function K.ogon(t, n, kat, op, gr)
	for i = 0, n - 1 do t:m(0, 1.2, -gr / 2, gr - i * .14, 3, gr - i * .14, OG) t = t:at(0, .22, op, kat) end
end
local pysk, ogon = K.pysk, K.ogon
-- wpuszcza gotowy model w ziemię na ile klocków: co jest pod posadzką, znika
function K.zatop(o, ile)
	local l = {}
	for _, b in o.l do
		local cf = b[1] - Vector3.new(0, 0, ile)
		local ax, ay, az = cf.XVector.Z, cf.YVector.Z, cf.ZVector.Z
		local e = abs(ax) * b[2] + abs(ay) * b[3] + abs(az) * b[4]
		local z = cf.Position.Z
		if z + e > .02 then
			local w = { cf, b[2], b[3], b[4], b[5] }
			if z - e < 0 then
				-- skraca ten bok, który najbardziej stoi w pionie
				local n, os, a = 4, cf.ZVector, az
				if abs(ax) > abs(a) then n, os, a = 2, cf.XVector, ax end
				if abs(ay) > abs(a) then n, os, a = 3, cf.YVector, ay end
				local c = min(w[n] - .01, (e - z) / 2 / abs(a))
				w[n] -= c w[1] = cf + os * (a > 0 and c or -c)
			end
			table.insert(l, w)
		end
	end
	table.clear(o.l) for i, b in l do o.l[i] = b end
	return o
end
-- wał wykopanej ziemi dookoła dziury; ro w 0,1 klocka
local function wal(o, ro, f, dziura)
	if dziura then o:m(0, 0, 0, ro * 1.7, ro * 1.7, .5, INK) end
	for i = 0, 8 do local a = i * pi / 4.5 + f o:m(cos(a) * ro, sin(a) * ro, 0, ro * .72, ro * .72, 1.8 + (i * 5 + floor(f * 3)) % 4 * .7, i % 3 == 0 and PAL.kanalj or i % 2 == 0 and PAL.skala or PAL.latarnia) end
end
-- rogi koła w pionie, oś wzdłuż x (kółko sera, opona, beczka)
local function kolo(w, y, z, ro, sz, f, c, cc)
	for i = 0, 3 do local a = w:at(0, y * .1, z * .1, 0, 1, f + i * 45) a:m(0, 0, -ro * .42, sz, ro * 2, ro * .84, i % 2 == 0 and c or cc or c) end
end

-- ---------- wielki szczur: Gnaw i Król ----------
-- P: z = uniesienie, pr = pochylenie, tu = obrót tułowia, s = krok (-1..1), roz = rozkrok, siad; lt lb pt pb = ręce (w przód, na bok); gt gr gb = głowa (w dół, w bok, przechył); og = ogon,
-- be = berło (0 poziomo w przód, -90 pionowo), pl = jak odstaje płaszcz; o = barwy i ozdoby
local function szczurzysko(m, P, o)
	local B, s = o.b, P.s or 0
	m = m:at(0, (P.y or 0) * .1, (P.z or 0) * .1)
	for q = -1, 1, 2 do
		local x = q * (2.3 * B + (P.roz or 0))
		if P.siad then m:m(x * 1.15, -3.6, 0, 2.8 * B, 6.4, 2.6, o.c) m:m(x * 1.2, -7, 0, 3 * B, 1.6, 4, OG)
		else local z = max(0, s * q) * 1.8 m:m(x, -s * q * 2.2, z, 2.8 * B, 3.2, 3.2, o.c) m:m(x, -s * q * 2.2 - 1.2, z, 3 * B, 4.4, 1.2, OG) end
	end
	ogon(m:at(0, .24 * B, .3, s * 14 + (P.og or 0)), 4, s * 9 + 9, -.03, 1.5)
	local pr = P.pr or 0
	local b = m:at(0, 0, (P.siad and .15 or .28) + (P.bob or 0) * .1, P.tu or 0, 1, pr, P.bo or 0)
	b:m(0, 0, 0, 7 * B, 5.4 * B, 6.4, o.c) b:m(0, -2.6 * B, .5, 4.8 * B, .8, 5, o.cj) b:m(0, 0, 5.8, 6 * B, 4.6 * B, 2.2, o.c)
	if o.pas then b:m(0, 0, .4, 7.4 * B, 5.8 * B, 1.3, o.pas) b:m(0, -3 * B, .3, 1.8, .6, 1.7, PAL.zloto) end
	if o.plaszcz then
		local pl = P.pl or 6
		if pl < 0 then -- wiruje: płaszcz stoi dookoła jak spódnica
			for i = 0, 7 do b:at(0, 0, .74, i * 45, 1, 58 + i % 2 * 8):m(0, 2, -11, 5.4 * B, .9, 10, i % 2 == 0 and o.plaszcz or PAL.czerc) end
		elseif P.owin then b:m(0, 0, -2.4, 8.2 * B, 6.6 * B, 9, o.plaszcz) b:m(0, -3.4 * B, -2.4, 1.2, .5, 9, PAL.czerc)
		else local c = b:at(0, .28 * B, .76, 0, 1, pl) c:m(0, .2, -10, 7.6 * B, .9, 10.2, o.plaszcz) c:m(0, .3, -10, 7.8 * B, .9, 1.3, PAL.czerc) end
		b:m(0, .2, 6.9, 7.4 * B, 5.8 * B, 1.7, PAP) for q = -1, 1 do b:m(q * 2.2 * B, -2.8 * B, 7, .8, .4, .9, INK) end
	end
	if o.szelki then for q = -1, 1, 2 do b:m(q * 1.9 * B, -2.9 * B, .6, 1, .6, 6.6, o.szelki) end end
	local G = o.gk
	local h = b:at(0, -.1, .78, P.gr or 0, 1, P.gt or 0, P.gb or 0)
	pysk(h, o.c, o.cj, P.oczy or o.ok, G)
	if P.dmucha then for q = -1, 1, 2 do h:m(q * 2.6 * G, -3.6, .4, 2, 2.4, 2.4, o.cj) end end
	if o.czapka == "kask" and not P.goly then
		local c = h:at(P.krzywo and .1 or 0, 0, .39, 0, 1, 0, P.krzywo or 0)
		c:m(0, -.6, .3, 6 * G, 5.4, 2.4, PAL.zloto) c:m(0, -1, 0, 6.8 * G, 7, .8, PAL.zlotoc) c:m(0, -3.6, 1, 2.2, 1.2, 2, PAL.latarnia) c:m(0, -4.3, 1.4, 1.4, .4, 1.3, PAL.blyskj)
		if P.blask then c:m(0, -4.9, .4, 3.4, .8, 3.4, PAL.blyskj) c:m(0, -5.6, -.6, 1.2, .5, 5.4, PAP) c:m(0, -5.6, 1.5, 5.4, .5, 1.2, PAP) end
	elseif o.czapka == "korona" and not P.goly then
		local c = h:at(0, 0, .43, 0, 1, 0, P.krzywo or 0)
		c:m(0, -.4, 0, 5.8 * G, 5, 1.7, PAL.korona) c:m(0, -3, .3, 1.4, .5, 1.1, PAL.czer)
		for q = -1, 1 do c:m(q * 2.3 * G, -2.3, 1.6, 1.3, 1.1, q == 0 and 2.8 or 2, PAL.korona) c:m(q * 2.3 * G, 1.5, 1.6, 1.3, 1.1, 2, PAL.korona) end
	end
	-- gwiazdki dookoła ogłuszonej głowy
	if P.gwiazdy then for i = 0, 2 do local a = i * 2 * pi / 3 + P.gwiazdy * pi / 6 h:m(cos(a) * 6, sin(a) * 5 - 1, 8.4, 1.5, 1.5, 1.5, i == 0 and PAP or PAL.zloto) end end
	if P.serek then h:m(.4, -.4, 5, 5.6, 5, 2.4, PAL.korona) h:m(-1, -3, 5.6, 1.4, .4, 1.2, PAL.zlotoc) end
	for q = -1, 1, 2 do
		local p, n = q > 0 and (P.pt or 5) or (P.lt or 5), q > 0 and (P.pb or 5) or (P.lb or 5)
		local r = b:at(q * (3.5 * B + .9) * .1, 0, .7, 0, 1, p, q * n)
		r:m(0, 0, -4.8, 2.1, 2.3, 5.2, o.c) r:m(0, -.2, -6.2, 2.3, 2.5, 1.7, OG)
		if o.bron == "pazury" then
			r:m(0, -.3, -7, 3.6, 3.8, 2.8, o.cc) for i = -1, 1 do r:m(i * 1.2, -2.2, -8.6, .9, 1.5, 3.2, PAL.pazur) end
		elseif q > 0 and not P.pusta then
			-- widelec na złotym kiju
			local w = r:at(0, -.02, -.54, 0, 1, (P.be or 0) - p - pr)
			w:m(0, -3, -.6, 1.3, 16, 1.3, PAL.zlotoc) w:m(0, -11.4, -.8, 5, 1.4, 1.6, PAL.korona) for i = -1, 1 do w:m(i * 1.9, -14.4, -.6, 1, 5, 1.1, PAL.korona) end w:m(0, 5.2, -1, 2.2, 1.8, 2.2, PAL.czer)
		end
	end
	return m
end
local GNAW = { c = PAL.skala, cj = PAL.piasek, cc = PAL.latarnia, b = 1.3, gk = 1.1, ok = PAL.czerj, czapka = "kask", bron = "pazury", szelki = PAL.nieb }
local KROL = { c = PAL.szczurc, cj = PAL.szczurj, cc = PAL.szczurc, b = 1.6, gk = 1.15, ok = PAL.czerj, czapka = "korona", bron = "berlo", plaszcz = PAL.czer, pas = PAL.zlotoc }
local function krokP(f, P) local fa = f / 8 * 2 * pi local s = sin(fa) P.s, P.bob = s, abs(cos(fa)) P.lt, P.pt, P.pr = s * 28, -s * 24, P.pr or 6 return P end
local function dysz(f) return ({ 0, .3, .6, .3 })[f % 4 + 1] end

-- pozy Gnawa
local function pozaG(an, f)
	if an == "idzie" then return krokP(f, {})
	elseif an == "ryczy" then return { lt = -146 + f % 2 * 12, pt = -146 - f % 2 * 12, pr = -9, gt = -20 + f % 2 * 5, bob = f % 2 * .5 }
	elseif an == "drap" then -- 0 1 lewa w górę, 2 lewa ryje na wprost, 3 prawa w górę, 4 prawa ryje, 5 obie odwiedzione daleko w bok, 6 obie przeciągnięte w poprzek
		return ({
			{ tu = -14, lt = -90, lb = 40, pt = 10, pr = -4 }, { tu = -26, lt = -130, lb = 46, pt = 20, pr = -8, gt = 6 }, { tu = 24, lt = -52, lb = -18, pt = 26, pr = 24, gt = -14, s = -.8 },
			{ tu = 28, pt = -130, pb = 46, lt = 20, pr = -6, gt = 6 }, { tu = -24, pt = -52, pb = -18, lt = 26, pr = 24, gt = -14, s = .8 },
			{ tu = 62, lt = -96, pt = -70, lb = -30, pb = 62, pr = -4, gr = -40, gt = 8, roz = 1.4, bob = .4 }, { tu = -58, lt = -44, pt = -58, lb = 58, pb = -26, pr = 30, gr = 26, gt = -20, bob = -1, roz = 1.6 } })[f + 1]
	elseif an == "kop" then -- stoi tyłem, zgięty wpół, i sypie między nogami
		return ({ { pr = 62, lt = -96, pt = -20, gt = -34, roz = 1.6, bob = -.4, og = 14 }, { pr = 66, lt = -50, pt = -50, gt = -30, roz = 1.6, bob = -.9 }, { pr = 62, lt = -20, pt = -96, gt = -34, roz = 1.6, bob = -.4, og = -14 }, { pr = 58, lt = -46, pt = -60, gt = -30, roz = 1.6, bob = .3 } })[f + 1]
	elseif an == "nurek" then
		return ({ { pr = 26, lt = -70, pt = -70, bob = -1, gt = -8 }, { pr = 24, lt = -166, pt = -166, z = 7, gt = 4, s = .5 }, { pr = 74, lt = -158, pt = -158, z = 7, gt = 0 }, { pr = 106, lt = -166, pt = -166, z = 1, gl = 2 }, { pr = 112, lt = -170, pt = -170, z = -2, gl = 4 } })[f + 1]
	elseif an == "wyskok" then return ({ { lt = -164, pt = -164, gl = 5, gt = -10 }, { lt = -164, pt = -164, gl = 1.6, gt = -14 }, { lt = -150, pt = -150, z = 6, pr = -8, gt = -16, roz = 1.4 }, { lt = -120, pt = -120, lb = 40, pb = 40, pr = 6, bob = -.6, roz = 1.6 } })[f + 1]
	elseif an == "glowka" then return ({ { pr = -18, lt = 30, pt = 30, gt = -30, bob = .8 }, { pr = -24, lt = 44, pt = 44, gt = -36, bob = 1.2 }, { pr = 74, lt = 20, pt = 20, gt = 30, bob = -1.4, roz = 1 }, { pr = 60, lt = 10, pt = 10, gt = 24, bob = -1, roz = 1 } })[f + 1]
	elseif an == "lampa" then return ({ { pt = -140, pb = -16, lt = 10, lb = 26, pr = 4, gt = 6 }, { pt = -150, pb = -20, lt = 14, lb = 30, pr = -8, gt = -6 }, { pt = -60, pb = 50, lt = -40, lb = 50, pr = 14, gt = -2, blask = true, roz = 1 } })[f + 1]
	elseif an == "gwizd" then return { pt = -112, pb = -34, lt = -88, lb = 34, pr = -8 + f * 3, gt = -12 + f * 3, bob = f * .3 }
	elseif an == "beczka" then return ({ { lt = -160, pt = -160, lb = -6, pb = -6, pr = -10, gt = -14, roz = 1, becz = true }, { lt = -58, pt = -58, lb = -14, pb = -14, pr = 34, gt = -20, bob = -.8, roz = 1 } })[f + 1]
	elseif an == "uszy" then return { lt = -146, pt = -146, lb = 26, pb = 26, pr = 16 + f * 3, gt = 16, bob = -1.2 - f * .4, roz = .8, oczy = INK } -- zatyka uszy i się kuli
	elseif an == "glowi" then return { lt = 14, lb = 24, pt = -150 - f * 12, pb = 24, pr = 8, gt = 10, gb = 12, gr = -14, krzywo = 14, oczy = PAP } -- drapie się po głowie: czemu nie wybuchło?
	elseif an == "oglusz" then return { siad = true, lt = 14 + f % 2 * 4, pt = 10, lb = 26, pb = 26, pr = -6 + (f % 2) * 4, gb = ({ -10, 0, 10, 0 })[f + 1], gt = 8, krzywo = 18, gwiazdy = f, oczy = PAP } end
	return { bob = dysz(f), lt = 4 + dysz(f) * 5, pt = 4 + dysz(f) * 5 }
end
-- beczka dynamitu: czerwone laski spięte obręczami, z góry sterczy knot; f 0 stoi, 1 2 puchnie i drży, 3 niewypał
local function dynamit(o, f)
	local k = f == 1 and 1.08 or f == 2 and 1.18 or 1
	local b = o:at(f == 1 and .03 or f == 2 and -.03 or 0, 0, 0, f == 2 and 6 or 0, k, 0, f == 3 and 7 or 0)
	for i = 0, 3 do b:at(0, 0, 0, i * 45):m(0, 0, .2, 8.4, 3.6, 9.4, i % 2 == 0 and PAL.czer or PAL.czerj) end
	for _, z in { 1.2, 7 } do for i = 0, 3 do b:at(0, 0, 0, i * 45):m(0, 0, z, 8.9, 3.9, 1.2, PAL.latarnia) end end
	b:m(0, -4.5, 3, 5, .6, 3.4, PAP) b:m(0, -4.9, 3.6, 1, .3, 2.2, INK) b:m(0, -4.9, 5.2, 3, .3, .7, INK)
	for i = 0, 4 do local a = i * 1.2566 b:m(cos(a) * 2.3, sin(a) * 2.3, 9, 2, 2, 2.6, i % 2 == 0 and PAL.czerj or PAL.czer) end
	b:m(0, 0, 9.4, 1, 1, 3.6, PAL.skoraj)
	if f == 3 then b:m(.6, .4, 13, 2.4, 2.2, 2, PAL.szaryj) b:m(-.8, .8, 15, 1.8, 1.8, 1.6, PAL.pustka) end
end
function K.gnaw(rot, an, f)
	local o = R.model(rot, 2.4)
	if an == "tylek" then
		-- utknął głową w dół: z dziury wystaje zadek, macha nogami i ogonem
		wal(o, 8.4, .4, true)
		local q = ({ 1, .4, -1, -.4 })[f % 4 + 1]
		local b = o:at(0, 0, f > 3 and -.3 or .2, q * 5, 1, q * 4, q * 5)
		b:m(0, 0, 0, 9, 7, 4.6, GNAW.c) b:m(0, 0, 0, 9.4, 7.4, 2, PAL.nieb) for e = -1, 1, 2 do b:m(e * 2.4, -3.8, 0, 1.1, .5, 4.8, PAL.nieb) end
		ogon(b:at(0, .1, .46, 180, 1, -62 + q * 14), 4, q * 16, -.02, 1.5)
		for e = -1, 1, 2 do local n = b:at(e * .27, 0, .42, 0, 1, q * e * 34, e * 8) n:m(0, 0, 0, 3.4, 3.2, 4.4, GNAW.c) n:m(0, -1.2, 4, 3.6, 5.2, 1.4, OG) end
		return R.duszek(o, { prog = .6 })
	end
	local P = pozaG(an, f)
	szczurzysko(o, P, GNAW)
	if P.becz then dynamit(o:at(0, -.1, 1.62, 0, .8), 0) end
	if P.gl then K.zatop(o, P.gl * .24) wal(o, 7.4, .4) end
	return R.duszek(o, { prog = .96, hatch = true })
end
-- pozy Króla
local function pozaK(an, f)
	if an == "idzie" then local P = krokP(f, { be = -78, pl = 14 }) P.pt = -26 + P.s * 6 return P
	elseif an == "ryczy" then return { lt = -138 + f % 2 * 12, lb = 24, pt = -150, pb = 14, be = -96 + f % 2 * 10, pr = -9, gt = -20 + f % 2 * 5, bob = f % 2 * .5, pl = 20 }
	elseif an == "dzga" then -- 0 cofa, 1 cofa mocniej, 2 pchnięcie, 3 wraca, 4 wielki zamach w tył, 5 wypad
		return ({ { tu = 16, pt = 40, lt = -40, pr = -4, be = -4, y = 1 }, { tu = 30, pt = 58, lt = -58, pr = -8, be = -2, y = 2.4, gt = 6 }, { tu = -26, pt = -72, lt = 34, pr = 14, be = 2, s = .9, y = -2.4, gt = -8, pl = 26 }, { tu = -8, pt = -30, lt = 10, pr = 6, be = -8 },
			{ tu = 40, pt = 72, lt = -80, pr = -16, be = -8, y = 3.4, gt = 12, bob = -.6, roz = 1 }, { tu = -32, pt = -84, lt = 46, pr = 26, be = 4, s = 1, y = -4, gt = -18, pl = 44, bob = -.6 } })[f + 1]
	elseif an == "owin" then return { owin = true, lt = -30, pt = -40, lb = -20, pb = -10, be = -80, pr = 8, gt = 10, bob = -.6 - f * .4 }
	elseif an == "wir" then return { pl = -1, lt = -40, lb = 50, pt = -60, pb = 40, be = -20, bob = 1, z = 1.4 }
	elseif an == "modli" then return { lt = -158 + f % 2 * 6, lb = 22, pt = -158 - f % 2 * 6, pb = 22, be = -90, pr = -14, gt = -26, bob = f % 2 * .5, roz = .8, pl = 16 } -- wzywa ser z nieba
	elseif an == "stuka" then return ({ { pt = -118, pb = 10, be = -88, lt = -30, lb = 40, pr = -8, gt = 4, bob = .6, z = .6 }, { pt = -40, pb = 6, be = -86, lt = -96, lb = 30, pr = 12, gt = -8, bob = -.6, pl = 20 }, { pt = -40, pb = 6, be = -86, lt = -84, lb = 44, pr = 8, gt = -14, bob = 0, pl = 16 } })[f + 1] -- 0 podnosi widelec, 1 wali trzonkiem w posadzkę, 2 rechocze
	elseif an == "rozkaz" then return { pt = -92, pb = 0, be = -6 + f % 2 * 6, lt = -20, lb = 40, pr = -4, gt = -10 + f % 2 * 6, pl = 14, bob = f % 2 * .4 }
	elseif an == "oglusz" then return { siad = true, pt = -14, be = -30, lt = 14, lb = 26, pr = -6 + f % 2 * 4, gb = ({ -10, 0, 10, 0 })[f + 1], gt = 6, goly = true, serek = true, gwiazdy = f, oczy = PAP, pl = 20 }
	elseif an == "krzywy" then return { pt = -30 + f % 2 * 8, be = -60, lt = -100, lb = -20, pr = 14 + f % 2 * 5, gt = 16, gb = f % 2 * 8 - 4, krzywo = 16, s = f % 2 * .8 - .4, pl = 4, oczy = PAP } end
	return { bob = dysz(f), pt = -26 - dysz(f) * 4, lt = 4 + dysz(f) * 5, be = -80 }
end
-- mały szczurek, który siedzi na drugim (Król to naprawdę wieża szczurów)
local function siedzi(o, q, kor)
	local c, cj = PAL.szczur, PAL.szczurj
	o:m(0, .6, 0, 7, 6, 4.4, q % 2 == 0 and PAL.szczurc or c) o:m(0, -2.6, .4, 4.4, .6, 3.4, cj) for e = -1, 1, 2 do o:m(e * 2.6, -3.2, 0, 2, 3, 1.4, OG) o:m(e * 3.6, -.6, 2, 1.4, 3.4, 1.4, c) end
	ogon(o:at(0, .34, .1, q * 40), 3, 20, 0, 1.1)
	pysk(o:at(0, -.06, .42, 0, .92), q % 2 == 0 and PAL.szczurc or c, cj, PAP, 1)
	if kor then local k = o:at(0, 0, .82, 0, 1.1) k:m(0, -.4, 0, 5.8, 5, 1.7, PAL.korona) k:m(0, -3, .3, 1.4, .5, 1.1, PAL.czer) for e = -1, 1 do k:m(e * 2.3, -2.3, 1.6, 1.3, 1.1, e == 0 and 2.8 or 2, PAL.korona) k:m(e * 2.3, 1.5, 1.6, 1.3, 1.1, 2, PAL.korona) end end
end
function K.kapa(o, f) -- płaszcz leżący na kupce; f = jak bardzo się jeszcze rusza
	o:m(0, 0, 0, 15, 13, 1.2, PAL.czerc) o:m(-1, 1, 1, 12, 10, 1.4 + f, PAL.czer) o:m(3, -3, 1, 6, 5, 2 + f, PAL.czer) o:m(-4, 3, 1.4, 5, 5, 2.2, PAL.czer) o:m(0, -5.8, .6, 12, 2.4, 1.6, PAP) for q = -1, 1 do o:m(q * 4, -7.1, 1, 1.1, .4, 1, INK) end
end
function K.krolS(rot, an, f)
	local o = R.model(rot, 2.8)
	if an == "kolo" then
		-- jedzie na kręgu sera: łapy przebierają, krąg się toczy
		local e = o:at(0, 0, .56)
		kolo(e, 0, 0, 5.6, 5.6, f * 11.25, PAL.korona, PAL.zlotoc)
		for q = -1, 1, 2 do for i = 0, 2 do local a = i * 2.1 + f * pi / 16 e:m(q * 2.9, cos(a) * 2.8, sin(a) * 2.8 - .8, .4, 1.6, 1.6, PAL.zlotoc) end e:m(q * 2.9, 0, -.6, .5, 1.2, 1.2, PAL.czer) end
		local P = krokP(f, { be = -14, pl = 40, pr = 12 }) P.z, P.pt, P.lt, P.lb = 10.6, -78, -70 + P.s * 20, 50
		szczurzysko(o, P, KROL)
		return R.duszek(o, { prog = 1.1, hatch = true })
	elseif an == "wieza" then
		-- płaszcz opadł: pod spodem cztery szczury jeden na drugim
		K.kapa(o, 0)
		local t = o:at(0, 0, .3) local k = ({ 3, -3, 7, -9 })[f + 1]
		for i = 0, 3 do siedzi(t, i, i == 3) t = t:at(0, 0, .74, k * 1.2, .96, 0, k) end
		return R.duszek(o, { prog = .8 })
	elseif an == "kapa" then K.kapa(o, f % 2) return R.duszek(o, { prog = .7 }) end
	szczurzysko(o, pozaK(an, f), KROL)
	return R.duszek(o, { prog = 1.12, hatch = true })
end

-- ---------- Big Gloop ----------
-- P: q = spłaszczenie (1 zwykły, .5 placek, 1.4 wyciągnięty), sk = skala, le = o ile czubek wychyla się w przód, us = otwarcie paszczy 0..1, oc = oczy ("zle", "spi", "krzyz"), pol = nadęte policzki, bw = wychył na bok,
-- lr, pr = ramiona: { długość, uniesienie w stopniach, kierunek w bok }, sm = pokazać połknięte śmieci, oko = połówka z jednym okiem
local function glut(rot, P)
	local o = R.model(rot, 3.1 * (P.sk or 1))
	local A, J, C = PAL.szlam, PAL.szlamj, PAL.zielc
	local q = P.q or 1 local w = 1 / sqrt(q) if q < 1 then w = 1 / q ^ .8 end
	local le, bw = P.le or 0, P.bw or 0
	local function war(z, h, s, c) o:m(bw * z, -le * z, z * q, s * w, s * w, h * q, c) end
	war(0, 1.6, 12.4, C) war(1.4, 4.4, 11.6, A) war(5.6, 2.4, 9.4, A) war(7.8, 1.3, 6, J)
	-- przód: oczy i paszcza
	local y = -5.9 * w
	local us = P.us or 0
	if P.oko then -- połówka ma jedno, wielkie oko
		local ex, ey, ez = bw * 5, y - le * 5, 4 * q + us * 1.4
		o:m(ex, ey, ez, 3.6, .5, 3.6 * min(1, q + .2), PAP) o:m(ex, ey - .2, ez + .4, 1.8, .4, 2.4 * min(1, q + .2), INK) o:m(ex - .5, ey - .4, ez + 1.7, .8, .3, .8, PAP)
		o:at(ex * .1, (ey - .3) * .1, (ez + 3.2) * .1, 0, 1, 0, 8):m(0, 0, 0, 4.4, .6, 1, C)
	else for s = -1, 1, 2 do
		local ex, ey, ez = s * 2.6 + bw * 5, y - le * 5, 4.2 * q + us * 1.2
		if P.oc == "spi" then o:m(ex, ey - .1, ez + .6, 2.6, .5, .7, INK)
		elseif P.oc == "krzyz" then for e = -1, 1, 2 do o:at(ex * .1, (ey - .1) * .1, (ez + 1) * .1, 0, 1, 0, e * 45):m(0, 0, -1.5, .7, .5, 3, INK) end
		else
			o:m(ex, ey, ez, 2, .5, 2.6 * min(1, q + .2), INK) o:m(ex - .4, ey - .2, ez + 1.2 * min(1, q + .2), .9, .3, .9, PAP)
			if P.oc == "zle" then o:at(ex * .1, (ey - .3) * .1, (ez + 2.2) * .1, 0, 1, 0, s * -20):m(0, 0, 0, 3, .6, .9, C) end
		end
		o:m(s * 3.4 * w + bw * 7, -2.6 * w - le * 7, 8.1 * q, 1.4, 1.4, .5, J)
		if P.pol then o:m(s * 4.8 * w, y + .6 - le * 3, 1.6 * q, 3.6, 3.4, 3.4 * q, J) end
	end end
	if us > 0 then
		local sz, h = 4 + us * 3.6, 1.2 + us * 3.2
		o:m(bw * 2, y - .1 - le * 2.4, 1.2 * q, sz, .6, h, INK) o:m(bw * 2, y - .3 - le * 2.4, 1.1 * q, sz * .7, .5, .9, PAL.czerc) for e = -1, 1, 2 do o:m(bw * 2 + e * sz * .32, y - .4 - le * 2.4, 1.2 * q + h - 1, .9, .4, 1, PAP) end
	else o:m(bw * 2, y - le * 2.4, 2.2 * q, 3.4, .5, 1, INK) end
	-- co połknął: rybia ość, but, puszka i opona
	if P.sm ~= false then
		local x = 5.9 * w
		o:m(x, 0, 3.6 * q, .4, 6, .7, PAP) for i = -1, 1 do o:m(x, i * 1.6, 2.8 * q, .4, .7, 2.4, PAP) end o:m(x, 3.4, 2.9 * q, .4, 1, 2.2, PAP)
		o:m(-x, -1.6, 2.4 * q, .5, 3.2, 1.6, PAL.skrzynia) o:m(-x, -.4, 3.6 * q, .5, 1.6, 2.4, PAL.skrzynia) o:m(-x, 2.8, 3 * q, .5, 1.8, 2.8, PAL.stal) o:m(-x - .1, 2.8, 3.9 * q, .5, 1.8, .9, PAL.czer)
		o:m(1.6 + bw * 8, 1.2 - le * 8, 8.4 * q, 3.4, 3.2, 1.6, PAL.latarnia) o:m(1.6 + bw * 8, 1.2 - le * 8, 9.6 * q, 1.4, 1.2, .6, INK)
	end
	-- ramiona z galarety: odcinki coraz cieńsze, na końcu łapa
	for s = -1, 1, 2 do
		local r = P.pr if s < 0 then r = P.lr end
		if r then
			local n = floor(r[1] / 2.6 + .5)
			local t = o:at(s * .42 * w, -.2, .36 * q, r[3] or 0, 1, -r[2])
			for i = 0, n do local gr = 3.6 - i * 1.3 / max(1, n) t:m(0, -i * 2.6 - 1, -gr / 2, gr, 3.2, gr, i % 2 == 0 and A or J) end
			local e = t:at(0, -(n * 2.6 + 3) * .1, 0) e:m(0, 0, -2.2, 5.4, 3.6, 4.4, A) e:m(0, -.4, 2, 3.4, 2, .6, J) for i = -1, 1 do e:m(i * 1.8, -2.2, -1.6, 1.3, 1.6, 3, J) end
		end
	end
	return o
end
local SQ = { { 0, .72 }, { .16, 1.26 }, { .45, 1.04 }, { .8, 1.18 }, { 1, .68 } }
local function miedzy(t, x) for i = 2, #t do if x <= t[i][1] then local e = (x - t[i - 1][1]) / (t[i][1] - t[i - 1][1]) return t[i - 1][2] + (t[i][2] - t[i - 1][2]) * e * e * (3 - 2 * e) end end return t[#t][2] end
local function pozaS(an, f)
	if an == "hop" then return { q = miedzy(SQ, f / 9), oc = "zle" }
	elseif an == "plask" then return { q = ({ .62, 1.14, .94 })[f + 1] }
	elseif an == "jojo" then -- 0 1 cofa ramię i mierzy, 2 strzał, 3 trzyma i się napina, 4 leci po własnym ramieniu, 5 plask
		return ({ { q = 1.1, pr = { 8, 50, -30 }, bw = .06, oc = "zle" }, { q = 1.18, pr = { 11, 74, -36 }, bw = .1, le = -.1, oc = "zle" }, { q = .86, le = .2, us = .35, oc = "zle" }, { q = 1.02, le = -.12, us = .2, oc = "spi" }, { q = .74, le = .34, us = .8, oc = "zle" }, { q = .56, le = .1, us = .3, oc = "krzyz" } })[f + 1]
	elseif an == "gulp" then -- 0 przysiada, 1 rozlewa się, 2 3 leży płasko i łypie, 4 TRZASK, 5 6 żuje z pełnymi policzkami
		return ({ { q = .74, oc = "zle" }, { q = .56, sk = .9, oc = "zle" }, { q = .46, sk = .78, oc = "zle" }, { q = .42, sk = .78, oc = "spi" }, { q = 1.56, sk = 1.06, pol = true, oc = "spi" }, { q = 1.2, pol = true, oc = "spi", bw = .05 }, { q = 1.08, pol = true, oc = "zle", bw = -.05 } })[f + 1]
	elseif an == "pol" then -- połówka: 0 odjeżdża, 1 2 czai się, 3 zlatuje się z drugą
		return ({ { q = .84, le = -.24 }, { q = 1.06, bw = .05 }, { q = .98, bw = -.05 }, { q = .74, le = .36, us = .8 } })[f + 1]
	elseif an == "leci" then return { q = f == 0 and 1.5 or 1.36, us = f == 0 and 0 or .7, oc = "zle" }
	elseif an == "placek" then return { q = ({ .38, .45, .5, .46 })[f + 1], oc = "krzyz" }
	elseif an == "nadyma" then return { q = 1.06 + f * .05, pol = true, le = -.08 }
	elseif an == "pluje" then return { q = .92, us = .7, le = .16, oc = "zle" }
	elseif an == "wdech" then return { q = 1.1 + f % 2 * .06, us = 1, le = -.1 + f % 2 * .05, oc = "zle" }
	elseif an == "klapie" then return { q = .82, us = 0, le = .26, pol = true, oc = "spi" }
	elseif an == "trzesie" then return { q = 1 + (f % 2) * .1, bw = ({ -.12, .04, .12, -.04 })[f + 1], oc = "zle" }
	elseif an == "nadety" then return { q = 1.16 + f * .06, sk = 1.02 + f * .07, pol = true, oc = f % 2 == 0 and "krzyz" or "spi", us = 0 } end
	return { q = 1 + ({ 0, .04, .07, .04 })[f % 4 + 1] }
end
function K.gloop(rot, an, f)
	if an == "balon" then
		-- uchodzi z niego powietrze: lata po sali jak przekłuty balonik (f 0..7 = coraz mniejszy)
		local o = R.model(rot, 3.1 - f * .28) local b = o:at(0, 0, .5, 0, 1, f % 2 == 0 and 16 or -16, f % 2 == 0 and 14 or -14)
		b:m(0, 0, -3.4, 7.4, 9, 6.6, PAL.szlam) b:m(0, -4.4, -2.4, 5.4, 2.6, 4.8, PAL.szlamj) b:m(0, 4.8, -2, 4, 2.4, 3.8, PAL.szlam) b:m(0, 6.4, -1.5, 2.4, 2, 2.6, PAL.zielc) b:m(0, 7.8, -2.1, 3.8, 1, 3.8, PAL.szlamj)
		for s = -1, 1, 2 do b:m(s * 1.7, -5.7, -.4, 1.6, .5, 2.2, INK) b:m(s * 1.7 - .3, -5.9, .6, .7, .3, .7, PAP) end b:m(0, -5.8, -1.8, 1.6, .4, 1.2, INK)
		return R.duszek(o, { prog = .8 })
	elseif an == "resztka" then
		-- została kałuża, a w niej wszystko, co kiedykolwiek połknął, i dwoje oczu
		local o = R.model(rot, 2.4)
		o:m(0, 0, 0, 17, 12, .7, PAL.szlam) o:m(1, -1, 0, 12, 16, .7, PAL.szlam) o:m(-1, 0, .6, 10, 9, .5, PAL.szlamj)
		o:m(5, 2, .6, 6, .7, .7, PAP) for i = -1, 1 do o:m(5 + i * 1.6, 2, .6, .7, 2.6, .7, PAP) end o:m(8.4, 2, .6, 1.8, 2, 1, PAP)
		o:m(-5, 2.6, .6, 2.2, 4, 1.6, PAL.skrzynia) o:m(-5, 4, 2, 2.2, 2, 2.4, PAL.skrzynia) o:at(-.1, .5, .2, 24, 1, 80):m(0, 0, -1.4, 2.2, 2.2, 3.4, PAL.stal)
		for i = 0, 3 do o:at(.2, -.44, .06, i * 45):m(0, 0, 0, 5.4, 2.4, 1.5, PAL.latarnia) end o:m(2, -4.4, 1.4, 2.2, 2.2, .4, INK)
		if f < 2 then for s = -1, 1, 2 do o:m(-2 + s * 1.3, -1.6, 1, 1.9, 1.6, f == 0 and 2 or .8, PAP) if f == 0 then o:m(-2 + s * 1.3, -2.5, 1.5, .9, .4, 1.1, INK) end end end
		return R.duszek(o, { prog = .5 })
	end
	local P = pozaS(an, f) if an == "pol" then P.oko, P.sk, P.sm = true, .76, false end
	return R.duszek(glut(rot, P), { prog = 1.5, hatch = true })
end

-- ---------- pociski i rzeczy (f z K.KL albo 0..7) ----------
local P_ = K.POC
function P_.kgruda(f) local o = R.model(f * 45, 1) local b = o:at(0, 0, .5, 0, 1, f * 45, f * 30) b:m(0, 0, -2.4, 4.8, 4.6, 4.6, PAL.skala) b:m(1.4, -1.6, -.6, 2.6, 2.4, 2.6, PAL.latarnia) b:m(-1.6, 1, .8, 2, 2, 2, PAL.kanalj) return R.duszek(o, { prog = .6 }) end
function P_.kcegla(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .6, 0, 1, f * 22, f * 16) b:m(0, 0, -2, 8, 4.4, 4, PAL.kmur) b:m(3, 2.4, -1.4, 5, 3.6, 3, PAL.kmurj) b:m(-2, -2.6, -1.6, 4, 2, 2.6, PAL.kmurc) return R.duszek(o, { prog = .6 }) end
function P_.kkask(f) -- hełm Gnawa: 0..5 leci i się kręci, 6 leży i świeci, 7 zgasł
	local o = R.model(45, 2.4) local c = f < 6 and o:at(0, 0, .2, f * 60, 1, f * 60) or o:at(0, 0, 0, 0, 1, 0, 8)
	c:m(0, 0, .7, 6.6, 5.6, 2.6, PAL.zloto) c:m(0, -.4, 0, 7.6, 7.6, .9, PAL.zlotoc) c:m(0, -3.2, 1.4, 2.4, 1.2, 2.2, PAL.latarnia) c:m(0, -3.9, 1.8, 1.6, .5, 1.5, f == 7 and PAL.mrokj or PAL.blyskj)
	return R.duszek(o, { prog = .6 })
end
-- wagonik z kopalni; f = kierunek (8) * 2 + turkot
function P_.kwozek(f)
	local o = R.model(f // 2 * 45, 1.7) local h = f % 2 * .5
	for e = -1, 1, 2 do for q = -1, 1, 2 do o:m(q * 4.4, e * 3.6, 0, 1.2, 3.4, 3.4, PAL.latarnia) o:m(q * 5, e * 3.6, 1.1, .4, 1.2, 1.2, PAL.stalj) end end
	o:m(0, 0, 2.6 + h, 8.4, 12, 1.4, PAL.czerc) o:m(0, 0, 4 + h, 9.6, 13, 5, PAL.stal) o:m(0, 0, 8.6 + h, 10.4, 13.8, 1.2, PAL.latarnia) o:m(0, 0, 9.8 + h, 8, 11, .6, INK)
	for i, q in { { -2, -3 }, { 2, -1 }, { -1.6, 1.6 }, { 1.8, 3.6 } } do o:m(q[1], q[2], 9.6 + h, 3.8, 3.6, 2 + i % 2, i % 2 == 0 and PAL.skala or PAL.zloto) end
	o:m(0, -6.8, 5.4 + h, 4.4, .6, 2.6, PAL.czerj) o:m(0, -7.1, 6 + h, 2, .4, 1.4, PAL.blyskj)
	return R.duszek(o, { prog = .7 })
end
function P_.gbanka(f) local o = R.model(f * 45, 1.25 + (f % 4 == 1 and .08 or 0)) for _, q in { { 8, 5 }, { 5, 8 }, { 7, 7 } } do o:m(0, 0, 4 - q[2] / 2, q[1], q[1], q[2], PAL.szlamj) end o:at(0, 0, 0, -f * 45):m(1.2, -4.2, 5, 2.2, .5, 1.6, PAP) o:m(0, 0, -.6, 3, 3, .8, PAL.szlam) return R.duszek(o, { prog = .8 }) end
-- Rekwizyty ataków stoją na ziemi i niczego nie ranią (rekw w K.start): obrazek liczy każdy gracz sam, z zegara rzeczy, jej kilku liczb i stanu bossa. Klatka BRAK = nic nie widać.
local BRAK = 999
function P_.kdynamit(f) if f == BRAK then return nil end local o = R.model(45, 2.2) dynamit(o, f) return R.duszek(o, { prog = .7, hatch = true }) end
-- bruzda po pazurze: 4 klocki długości; f = kierunek (8, co 22,5 stopnia) * 3 + 0 wyrasta, 1 cała, 2 osypuje się
function P_.kbruzda(f)
	local o = R.model(f // 3 * 22.5, 1) local h = ({ .4, 1, .55 })[f % 3 + 1]
	o:m(0, 0, 0, 5, 40, .3, INK)
	for i = -3, 3 do for q = -1, 1, 2 do local j = (i * 5 + q * 3) % 4 o:at(q * (.36 + j * .02), (i * 5.6 + q) * .1, 0, j * 14):m(0, 0, 0, 3.4, 5, (1.6 + j * .7) * h, j % 3 == 0 and PAL.kanalj or j % 2 == 0 and PAL.skala or PAL.latarnia) end end
	return R.duszek(o, { prog = .4, cien = false })
end
-- kretowisko: 0..3 rośnie, 4 5 drży (zaraz stąd wyskoczy), 6 rozkopane
function P_.kkretow(f)
	if f == BRAK then return nil end
	local o = R.model(20, 1.3) local h = ({ .3, .6, .85, 1, 1.16, 1.24, .5 })[f + 1] local d = f == 4 and .06 or f == 5 and -.06 or 0
	for i = 0, 8 do local a = i * pi / 4.5 local r = f == 6 and 9.6 or 8 o:m(cos(a) * r, sin(a) * r, 0, 5.4, 5.4, (2 + i * 5 % 4 * .6) * h, i % 3 == 0 and PAL.kanalj or i % 2 == 0 and PAL.skala or PAL.latarnia) end
	if f == 6 then o:m(0, 0, 0, 13, 13, .6, INK) return R.duszek(o, { prog = .5 }) end
	local b = o:at(d, 0, 0)
	b:m(0, 0, 0, 14, 14, 3.4 * h, PAL.latarnia) b:at(0, 0, 0, 30):m(0, 0, 0, 11, 11, 5.6 * h, PAL.skala) b:at(0, 0, 0, 10):m(0, 0, 0, 7, 7, 7.6 * h, PAL.kanalj) b:m(.6, -.6, 0, 3.6, 3.6, 9.2 * h, PAL.skala)
	if f > 3 then for i = 0, 3 do local a = i * 1.7 + f o:at(cos(a) * .7, sin(a) * .7, .9 + (i + f) % 3 * .3, i * 30):m(0, 0, 0, 1.8, 1.8, 1.8, i % 2 == 0 and PAL.kanalj or PAL.latarnia) end end
	return R.duszek(o, { prog = .5 })
end
-- kawałek lontu, 1,3 klocka: f = kierunek (8) * 2 + (1 = spalony); iskra; wybuch (f 0..4)
function P_.klont(f) if f == BRAK then return nil end local o = R.model(f // 2 * 22.5, 1) if f % 2 == 1 then for i = -2, 2 do o:m(i % 2 * .8 - .4, i * 2.6, 0, 1.4, 1.8, .4, PAL.latarnia) end else for i = -3, 3 do o:at(0, i * .2, 0, i % 2 * 16 - 8):m(0, 0, 0, 2.2, 2.6, 1.5, i % 2 == 0 and PAL.skoraj or PAL.krem) end end return R.duszek(o, { prog = .3, cien = false }) end
function P_.kiskra(f) if f == BRAK then return nil end local o = R.model(45 + f * 22, 1.15) local b = o:at(0, 0, .5) for i = 0, 3 do b:at(0, 0, 0, i * 45 + f * 11, 1, 0, i * 50):m(0, 0, -.6, i % 2 == f % 2 and 13 or 8, 1.6, 1.6, i % 2 == 0 and PAL.ogien or PAL.zloto) end b:m(0, 0, -2, 4.4, 4.4, 4.4, PAL.blyskj) b:m(0, -2.4, -1, 2, .5, 2, PAP) return R.duszek(o, { prog = .5, cien = false }) end
function P_.kwybuch(f)
	local o = R.model(45 + f * 9, ({ 2.2, 3.4, 4.2, 4.4, 4 })[f + 1])
	for i = 0, 26 do
		local a, r = i * 2.4, 1.2 + i * .23 local gr = f > 2 and 3.1 - (f - 2) * .75 or 3.4 - i % 3 * .5
		o:at(cos(a) * r * .1 * (1 + f * .16), sin(a) * r * .1 * (1 + f * .16), (i * 7 % 10) * .09 * (1 - i * .018) + f * .07, i * 31, 1, i * 20):m(0, 0, 0, gr, gr, gr, f > 2 and (i % 3 == 0 and PAL.latarnia or i % 3 == 1 and PAL.szary or PAL.mrokj) or i % 3 == 0 and PAL.zloto or i % 3 == 1 and PAL.ogien or (f == 2 and PAL.latarnia or PAL.blyskj))
	end
	if f < 2 then for i = 0, 5 do o:at(0, 0, .5, i * 30, 1, 0, i * 30):m(0, 0, -.6, 22, 1.3, 1.3, PAL.blyskj) end end
	return R.duszek(o, { prog = .8, cien = false })
end
-- tory: f = os (0 wzdłuż y, 1 wzdłuż x) * 4 + (2 = krótki kawałek) + (1 = już całe); obrotnica na zakręcie
function P_.ktor(f)
	local o = R.model(f // 4 * 90, 1) local l = f % 4 > 1 and 20 or 40 local h = f % 2 == 1 and 1 or .3
	for i = 0, l // 10 - 1 do o:m(0, -l / 2 + 5 + i * 10, 0, 22, 4, .9 * h, i % 2 == 0 and PAL.pien or PAL.skora) end
	for q = -1, 1, 2 do o:m(q * 7.4, 0, .6 * h, 2.2, l, 1.6 * h, PAL.stal) end
	return R.duszek(o, { prog = .16, cien = false })
end
function P_.kobrot(f) local o = R.model(0, 1) local h = f == 0 and .4 or 1 for i = 0, 3 do o:at(0, 0, 0, i * 45):m(0, 0, 0, 30, 12.4, 1.2 * h, PAL.latarnia) end for i = 0, 3 do o:at(0, 0, 0, i * 45):m(0, 0, 0, 25, 10.4, 1.7 * h, PAL.pien) end for q = -1, 1, 2 do o:m(q * 7.4, 0, 0, 2.2, 22, 2.6 * h, PAL.stal) o:m(0, q * 7.4, 0, 22, 2.2, 2.6 * h, PAL.stal) end o:m(0, 0, 0, 5, 5, 3.2 * h, PAL.zlotoc) return R.duszek(o, { prog = .2, cien = false }) end
-- Gloop: kulka z ramienia (f 0..2 coraz cieńsza), łapa na jego końcu (f = kierunek (16) * 2 + (1 = przyklejona)), połówka (f = kierunek (8) * 4 + klatka pozy "pol")
function P_.gramie(f) if f == BRAK then return nil end local o = R.model(45, 1) local k = ({ 11.4, 9.6, 8 })[f % 3 + 1] for _, q in { { 1, .6 }, { .62, 1 }, { .86, .86 } } do o:m(0, 0, k * (1 - q[2]) / 2, k * q[1], k * q[1], k * q[2], f > 2 and PAL.szlamj or PAL.szlam) end return R.duszek(o, { prog = .7 }) end
function P_.glapa(f)
	if f == BRAK then return nil end
	local o = R.model(f // 2 * 22.5, 3.1) local p = f % 2 == 1 local e = o:at(0, 0, p and 0 or .24)
	if p then e:m(0, 0, 0, 7.2, 5.4, 1.8, PAL.szlam) e:m(0, .4, 1.6, 4.6, 3, 1, PAL.szlamj) for i = -1, 1 do e:at(i * .25, -.26, 0, i * -18):m(0, -1.2, 0, 2, 3.4, 1.7, PAL.szlamj) end e:m(0, 0, 0, 9, 8.4, .5, PAL.zielc)
	else e:m(0, 0, -2.2, 5.4, 3.6, 4.4, PAL.szlam) e:m(0, -.4, 2, 3.4, 2, .6, PAL.szlamj) for i = -1, 1 do e:m(i * 1.8, -2.6, -1.6, 1.3, 2.4, 3, PAL.szlamj) end end
	return R.duszek(o, { prog = .9, hatch = true })
end
function P_.gpolowa(f) if f == BRAK then return nil end return K.gloop(f // 4 * 45, "pol", f % 4) end
-- brzeg paszczy, w którą zmienia się kałuża: płat szlamu z zębami, przodem do środka; f = kierunek (16) * 4 + 0 1 rośnie, 2 stoi, 3 zamyka się
function P_.gzab(f)
	if f == BRAK then return nil end
	local s = f % 4 local o = R.model(f // 4 * 22.5, 1) local h = ({ 5, 11, 18, 18 })[s + 1]
	local b = o:at(0, 0, 0, 0, 1, ({ 0, -6, -10, 46 })[s + 1])
	b:m(0, 2, -1, 26, 7, h * .5, PAL.zielc) b:m(0, 1, h * .3, 25, 6, h * .5, PAL.szlam) b:m(0, .4, h * .72, 22, 5, h * .28, PAL.szlamj)
	for i = -1, 1 do local t = b:at(i * .74, -.02, h * .1 - .02, 0, 1, 14) t:m(0, 0, 0, 5, 3.6, h * .16 + 1, PAP) t:m(0, 0, h * .16 + 1, 3, 2.4, h * .12, PAP) end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- Król: połowa olbrzymiego plastra sera (15 x 7,5 klocka). Kratki 2,5 klocka: SER[wzór] = gdzie są dziury { kolumna 0..5, wiersz 0..2 }; f = wzór - 1, a +4 = pęka
local SER = { { { 1, 1 }, { 4, 0 } }, { { 2, 0 }, { 4, 2 } }, { { 0, 1 }, { 3, 1 } }, { { 1, 2 }, { 3, 0 }, { 5, 1 } } }
function K.dziura(n, c, r) for _, q in SER[n] do if q[1] == c and q[2] == r then return true end end return false end
function P_.rplaster(f)
	if f == BRAK then return nil end
	local o, n, pek = R.model(0, 1), f % 4 + 1, f > 3
	for c = 0, 5 do for r = 0, 2 do
		local x, y = (c - 2.5) * 25, (r - 1) * 25
		local j = (c * 7 + r * 5 + n * 3) % 6
		if K.dziura(n, c, r) then
			-- ścięte rogi robią z kratki okrągłą dziurę
			if not pek then for i = 0, 3 do local a, b = i % 2 * 2 - 1, i // 2 * 2 - 1 o:m(x + a * 10, y + b * 10, 0, 5.4, 5.4, 10, PAL.zlotoc) o:m(x + a * 11, y + b * 6, 0, 3, 5, 10, PAL.zlotoc) o:m(x + a * 6, y + b * 11, 0, 5, 3, 10, PAL.zlotoc) end end
		else
			local b = pek and o:at((x + j - 2) * .1, (y + 2 - j * .8) * .1, 0, j * 9 - 22, .86) or o:at(x * .1, y * .1, 0)
			local h = pek and 6 + j or 10
			b:m(0, 0, 0, 25, 25, h, PAL.korona)
			b:m(j * 2.6 - 7, 6 - j * 2, h, 5.4, 5.4, .3, PAL.zlotoc) if j % 2 == 0 then b:m(6, -7 + j, h, 3.4, 3.4, .3, PAL.zlotoc) end
			if not pek and r == 0 then b:m(j * 3 - 8, -12.6, 3, 4.4, .4, 4, PAL.zlotoc) end if not pek and c == 5 then b:m(12.6, 4 - j * 2, 3.4, .4, 4, 3.6, PAL.zlotoc) end
		end
	end end
	return R.duszek(o, { prog = .5 })
end
-- okrągły ślad tam, gdzie w spadającym serze jest dziura: tu nic nie uderzy
function P_.rslad(f) if f == BRAK then return nil end local o = R.model(0, 1) local r = f == 0 and 10.4 or 9.4 for i = 0, 7 do o:at(0, 0, 0, i * 45):m(0, r, 0, f == 0 and 8.8 or 8, 2.4, .7, PAL.korona) end o:m(0, 0, 0, 3, 3, .7, PAL.korona) return R.duszek(o, { prog = .3, cien = false }) end
-- wieża z sześciu szczurów: f 0..5 tyle szczurów już stoi, 6 7 chwieje się, 8 + kierunek (8) * 3 + 0 odchyla się w tył, 1 2 przewraca się
function P_.rstos(f)
	if f == BRAK then return nil end
	local k, s = f > 7 and (f - 8) // 3 or 1, f > 7 and (f - 8) % 3 or -1
	local o = R.model(k * 45, 1.75) local t, n = o, f < 6 and f or 5
	local prz, bok = s < 0 and 0 or ({ -3.4, 5, 13 })[s + 1], f == 6 and 3.4 or f == 7 and -3.4 or 0
	if s > 0 then t = o:at(0, 0, 0, 0, 1, s * 10) end
	for i = 0, n do
		siedzi(t, i, false)
		if i == n and s ~= 0 then for q = -1, 1, 2 do t:at(q * .36, 0, .5, 0, 1, 0, q * 150):m(0, 0, -5, 1.4, 1.4, 5, i % 2 == 0 and PAL.szczurc or PAL.szczur) end end
		t = t:at(0, 0, .72, s < 0 and (i * 37 % 5 - 2) * 9 or 0, .97, prz, bok * (i > 1 and -1.4 or 1))
	end
	return R.duszek(o, { prog = .8 })
end
-- wielka łapka na myszy: deska (f = os (0 zawias wzdłuż x, 1 wzdłuż y) * 3 + 0 1 rozkłada się, 2 cała) i pałąk, który przeskakuje z połowy na połowę (f = kierunek ciosu (4) * 6 + jak daleko)
function P_.rlapa(f)
	if f == BRAK then return nil end
	local o = R.model(f // 3 * 90, 1) local e = ({ .3, .7, 1 })[f % 3 + 1]
	o:m(0, 0, 0, 80, 88 * e, 1.4, PAL.pien) for i = -3, 3 do o:m(0, i * 12.2 * e, 1.2, 77, 11.4 * e, .9, i % 2 == 0 and PAL.skoraj or PAL.karton) end
	-- sprężyna na zawiasie i przynęta
	for i = -8, 8 do if abs(i) > 1 then o:m(i * 4.4, 0, 1.6, 2.4, 6.4, 5, i % 2 == 0 and PAL.stal or PAL.stalj) end end o:m(0, 0, 3, 78, 2, 2, PAL.stalj)
	o:m(0, 0, 1.6, 10, 10, 1.6, PAL.czer) o:m(0, 0, 3, 7.4, 6.4, 6, PAL.korona) o:m(-1.6, -3.3, 5, 2, .4, 2, PAL.zlotoc) o:m(3.8, .6, 6, .4, 1.8, 1.8, PAL.zlotoc)
	return R.duszek(o, { prog = .24, cien = false })
end
local PAL_ = { 3, 40, 76, 104, 146, 177 }
function P_.rsprez(f)
	if f == BRAK then return nil end
	local o = R.model(f // 6 * 90, 1) local b = o:at(0, 0, .36, 0, 1, PAL_[f % 6 + 1])
	if f % 6 < 5 then for i = 0, f % 6 do o:m(0, -8 - i * 8, 2.1, 70, 4, .4, PAL.czer) end end -- czerwone pasy przybywają na połowie, w którą zaraz uderzy
	for q = -1, 1, 2 do b:m(q * 36, 20, -1.6, 3.4, 42, 3.4, PAL.stal) end b:m(0, 40, -2, 76, 4.4, 4.4, PAL.stalj) b:m(0, 40, -2.4, 14, 5, 5, PAL.czer)
	return R.duszek(o, { prog = .6 })
end
function P_.rkorona(f) local o = R.model(f * 45, 2.6) local c = o:at(0, 0, 0, 0, 1, f < 8 and f % 2 * 16 - 8 or 0) c:m(0, 0, 0, 6.6, 5.6, 1.8, PAL.korona) c:m(0, -2.9, .4, 1.5, .5, 1.1, PAL.czer) for q = -1, 1 do c:m(q * 2.5, -2.1, 1.7, 1.4, 1.2, q == 0 and 2.8 or 2, PAL.korona) c:m(q * 2.5, 2, 1.7, 1.4, 1.2, 2, PAL.korona) end return R.duszek(o, { prog = .6 }) end
-- klatki, które zależą od kierunku lotu: każdy gracz liczy je u siebie
local function kier8(p) return floor((math.deg(math.atan2(p.vy, p.vx)) + 90) % 360 / 45 + .5) % 8 end
K.KL.kwozek = function(p) return kier8(p) * 2 + floor(p.t * 12) % 2 end
K.KL.rszczur = function(p) return kier8(p) * 4 + floor(p.t * 16 + p.x) % 4 end
-- czy właściciel rzeczy dalej robi ten atak (zb = zbiór stanów): stan bossa zna każdy gracz, więc rzecz znika u wszystkich naraz
local function trwa(p, zb)
	local w = p.kto
	if w and w.hp > 0 and w.stan and zb[w.stan] then p.byl = true return true end
	if p.byl then p.t = p.dl end
	return false
end
local function sunie(p, e) p.x, p.y = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e end
local KRET, LONT, ISKRA, SPLIT, GULP, JOJO, LAPKA = { kkrety = true, kwychodzi = true, koglusz = true }, { kbeczka = true, kzgasla = true }, { kbeczka = true }, { gsplit = true }, { ggulp = true }, { gjojo = true }, { rlapka = true }
K.KL.kbruzda = function(p) local e = p.t / p.dl return p.vx * 3 + (e < .1 and 0 or e < .7 and 1 or 2) end
K.KL.kkretow = function(p)
	if not trwa(p, KRET) then return BRAK end
	-- drży to kretowisko, pod którym właśnie siedzi
	local w = p.kto local tu = (w.x - p.x) ^ 2 + (w.y - p.y) ^ 2 < .2
	if tu and w.stan ~= "kkrety" then p.uz = true end
	return p.uz and 6 or tu and p.t > .5 and 4 + floor(p.t * 15) % 2 or min(3, floor(p.t / .12))
end
K.KL.kdynamit = function(p) if not trwa(p, LONT) then return BRAK end return p.kto.stan == "kzgasla" and 3 or p.t > p.vx and 1 + floor(p.t * 16) % 2 or 0 end
K.KL.klont = function(p) if not trwa(p, LONT) then return BRAK end if p.kto.stan == "kbeczka" and p.t > p.vy then p.sp = true end return p.vx * 2 + (p.sp and 1 or 0) end
K.KL.kiskra = function(p) if not trwa(p, ISKRA) or p.t < 0 then return BRAK end sunie(p, p.t / p.dl) return floor(p.t * 20) % 4 end
K.KL.kwybuch = function(p) return min(4, floor(p.t / p.dl * 5)) end
K.KL.ktor = function(p) return p.vx * 2 + (p.t > .1 and 1 or 0) end
K.KL.kobrot = function(p) return p.t > .1 and 1 or 0 end
-- kulki ramienia i łapa znikają po kolei, gdy Gloop po nich przeleci (vx, vy = kierunek)
K.KL.gramie = function(p)
	if not trwa(p, JOJO) or p.t < 0 then return BRAK end
	local w, e = p.kto, p.goni / 100
	if (p.x - w.x) * p.vx + (p.y - w.y) * p.vy < 1.2 then return BRAK end
	p.z = .9 * (1 - e) + sin(p.t * 22 + e * 9) * .08 + .08
	return min(2, floor(e * 3)) + (floor(e * 11) % 2) * 3
end
K.KL.glapa = function(p)
	if not trwa(p, JOJO) or p.t < 0 then return BRAK end
	local e = min(1, p.t / .14) sunie(p, e)
	if (p.X - p.kto.x) * p.vx + (p.Y - p.kto.y) * p.vy < 1.2 then return BRAK end
	return floor((math.deg(math.atan2(p.vy, p.vx)) + 90) % 360 / 22.5 + .5) % 16 * 2 + (e < 1 and 0 or 1)
end
-- druga połówka: odjeżdża, czeka goni/100 sekund i zlatuje się do środka (vx, vy = stąd do środka)
K.KL.gpolowa = function(p)
	if not trwa(p, SPLIT) then return BRAK end
	local t, h = p.t, p.goni / 100
	local s = t < .45 and 0 or t < .45 + h and 1 + floor(t * 9) % 2 or 3
	sunie(p, 1 - (1 - min(1, t / .45)) ^ 2)
	if s == 3 then local e = min(1, (t - .45 - h) / .16) p.x, p.y = p.X + p.vx * e, p.Y + p.vy * e end
	return kier8(p) * 4 + s
end
K.KL.gzab = function(p)
	if not trwa(p, GULP) then return BRAK end
	local e = (p.t - p.dl + .16) / .14
	if e > 0 then sunie(p, min(1, e) * .72) end
	return p.vx * 4 + (e > 0 and 3 or p.t < .1 and 0 or p.t < .22 and 1 or 2)
end
-- plaster spada dopiero tuż przed uderzeniem (vy = kiedy uderza), leży i pęka
K.KL.rplaster = function(p)
	local e = (p.t - p.vy + .42) / .42
	if e < 0 then return BRAK end
	p.z = e < 1 and 20 * (1 - e * e) or max(0, sin((p.t - p.vy) * 16) * .3 * (1 - (p.t - p.vy) * 5))
	return p.vx + (p.t > p.dl - .24 and 4 or 0)
end
K.KL.rslad = function(p) return p.kto and p.kto.hp > 0 and floor(p.t * 5) % 2 or BRAK end
K.KL.rstos = function(p)
	if p.vx > 0 then return 8 + p.vy * 3 + (p.t < p.dl - .26 and 0 or p.t < p.dl - .12 and 1 or 2) end
	return p.t < .9 and min(5, floor(p.t / .15)) or 6 + floor(p.t * 5) % 2
end
K.KL.rlapa = function(p) if not trwa(p, LAPKA) then return BRAK end return p.vx * 3 + min(2, floor(p.t / .1)) end
K.KL.rsprez = function(p)
	if not trwa(p, LAPKA) then return BRAK end
	local e = p.t / p.vy -- 1 = trzask
	return p.vx * 6 + (e >= 1 and 5 or p.t > p.vy - .07 and 4 or min(3, floor(e * 4.4)))
end

-- ---------- wspólny mózg bossów miasta ----------
-- op: A[stan](w, dt, dx, dy, d, fa, q) prowadzi atak (q = pamięć tego jednego ataku), LI = lista ataków { stan, od, do, faza } (od..do = odległość kotka), blisko = podstawowy atak, zas = z ilu klocków, st = progi życia, v = szybkość,
-- idz = własny sposób chodzenia, co = co robi przy zmianie fazy
function K.zacznij(w, s) w.stan, w.t, w.q = s, 0, { s = s } end
-- trudność w jednym miejscu: o ile mocniej bije i jak długo odpoczywa między atakami
local BIJE, ODP = { kopacz = 1.4, szlamkrol = 1.6, krol = 1.4 }, { kopacz = .75, szlamkrol = .6, krol = .8, brutus = .75 }
function K.koniec(w, ile)
	w.stan, w.t, w.q, w.odp = "stoi", 0, nil, (ile or .8) * (ODP[w.typ] or 1)
	if (w.fazaB or 1) >= (w.osF or 9) then w.ser_ = (w.ser_ or 0) + 1 if w.ser_ % 3 == 0 then w.odp = .05 end end -- w ostatniej fazie co trzeci atak przechodzi od razu w następny
end
function K.mozg(N, op)
	local G, zacznij = N.G, K.zacznij
	return function(w, dt, dx, dy, d, gon)
		w.t += dt
		if op.zawsze then op.zawsze(w, dt) end
		w.osF = #op.st + 1
		local fa = 1
		for i, p in op.st do if w.hp <= w.mhp * p then fa = i + 1 end end
		if fa > (w.fazaB or 1) and w.z <= 0 and not w.pod then w.fazaB = fa w.pod, w.gl = nil, nil zacznij(w, "ryczy") return end
		fa = w.fazaB or 1
		local f = op.A[w.stan]
		if f then
			if not w.q or w.q.s ~= w.stan then w.q = { s = w.stan } end
			f(w, dt, dx, dy, d, fa, w.q)
			return
		end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt)
		local r = N.obrot(w, G.cel(w, dx, dy), 250 * dt)
		if w.odp <= 0 then
			w.nr = (w.nr or 0) + 1
			if op.blisko and w.nr % 2 == 1 and d < op.zas then if abs(r) < 45 then zacznij(w, op.blisko) else w.nr -= 1 end return end
			-- najpierw to, czego dawno nie było, nigdy dwa razy to samo
			local naj, n = 1e9, nil
			w.uz = w.uz or {}
			for _, a in op.LI do
				if d >= a[2] and d <= a[3] and fa >= (a[4] or 1) and a[1] ~= w.ost and not (a[5] and not a[5](w)) then local v = (w.uz[a[1]] or 0) + g:NextNumber() * .9 if v < naj then naj, n = v, a[1] end end
			end
			if n then w.ost = n w.uz[n] = (w.uz[n] or 0) + 1 zacznij(w, n) return end
		end
		if op.idz then op.idz(w, dt, dx, dy, d, fa)
		elseif d > op.zas - 1.6 then w.stan = "idzie" N.gonKota(w, dx, dy, op.v + fa * .4, dt) else w.stan = "stoi" end
	end
end
-- ile klocków od miejsca x, y w stronę u, v jest wolne
function K.brzeg(G, x, y, u, v, ile) local n = 0 while n < ile and not G.zajete(x + u * (n + .5), y + v * (n + .5)) do n += .5 end return n end
-- czasy ataków zależne od fazy: biorą je i ataki, i obrazek (faza bossa idzie do gości)
function K.tempo(w) return 1 + ((w.fazaB or 1) - 1) * .12 end -- bruzdy Gnawa
function K.ciag(w) return (w.fazaB or 1) > 1 and .58 or .75 end -- jak długo ramię Gloopa się napina
function K.gulp(w) return (w.fazaB or 1) > 1 and 2.15 or 2.5 end -- jak długo rozlewa się kałuża
function K.czai(w) return (w.fazaB or 1) > 1 and .6 or .78 end -- jak długo czekają połówki

function K.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, los, sypnij, poc, ZIEM = N.obrot, N.los, N.sypnij, N.poc, N.ZIEM
	local function sila(w, a, b) return N.sila(w, a, b) * (BIJE[w.typ] or 1) end
	local zacznij, koniec = K.zacznij, K.koniec
	local function brzeg(x, y, u, v, ile) return K.brzeg(G, x, y, u, v, ile) end
	-- coś leci łukiem i spada w zaznaczone koło
	local function lob(w, typ, x, y, z, dl, ro, a, b, f) table.insert(poc, { typ = typ, x = w.x, y = w.y, z = z, X0 = w.x, Y0 = w.y, X = x, Y = y, t = 0, dl = dl }) Be.strefa(x, y, ro, dl, sila(w, a, b), w, f) end
	-- rekwizyt: stoi na ziemi, niczego nie rani i pojawia się po od sekundach; a, b, c = liczby dla obrazka (K.KL), X, Y = dokąd sunie. Wysyła się do gości jak każdy pocisk
	local function rekw(w, typ, x, y, dl, a, b, c, od, X, Y) local p = { typ = typ, x = x, y = y, z = 0, X0 = x, Y0 = y, X = X or x, Y = Y or y, spad = 0, t = -(od or 0), dl = dl, vx = a or 0, vy = b or 0, goni = c or 0, kto = w } table.insert(poc, p) return p end
	local function kat16(r) return floor(r / 22.5 + .5) % 16 end
	-- wszystkie żywe koty w sali, także gości: { x, y, czy właśnie się turla }
	local function koty(w)
		local Ra, l = require(script.Parent.Razem), {}
		for _, k in Ra.inni do if k.gotowy and k.hp > 0 then table.insert(l, { k.x, k.y, k.anim == "zryw" }) end end
		Ra.moj() if kot.hp > 0 then table.insert(l, { kot.x, kot.y, kot.anim == "zryw" }) end Ra.cel(w) -- na chwilę mój kotek, potem znowu ten, którego goni boss
		return l
	end
	-- jak daleko punkt jest od odcinka
	local function odOdc(x, y, a, b, c, e) local u, v = c - a, e - b local s = math.clamp(((x - a) * u + (y - b) * v) / max(.01, u * u + v * v), 0, 1) return sqrt((x - a - u * s) ^ 2 + (y - b - v * s) ^ 2) end

	-- ---------- GNAW ----------
	local A = {}
	-- TRIPLE FURROW: trzy pazury ryją trzy równoległe bruzdy, drugi raz tam, gdzie było bezpiecznie, a trzeci, spóźniony, w poprzek
	local DR = { { .05, .6, 17, 22 }, { .8, .55, 17, 22 }, { 1.95, .75, 25, 31 } } -- kiedy, zapowiedź, siła
	local OD = 2.9 -- co ile klocków bruzda: między nimi zostaje ponad klocek wolnego
	local function bruzda(w, x, y, rot, l, dl, moc)
		local u, v = G.kier(rot)
		Be.pas(x, y, rot, l, .55, dl, moc, w, function() for i = 1, 3, 2 do rekw(w, "kbruzda", x + u * l * i / 4, y + v * l * i / 4, .85, kat16(rot) % 8) end for i = 1, 4 do sypnij(x + u * l * i / 4, y + v * l * i / 4, .4, 2, ZIEM, 6) end end)
	end
	function A.kdrap(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local te = K.tempo(w) local t = w.t * te
		local e = DR[q.n + 1]
		if e and t >= e[1] then
			q.n += 1
			-- kierunek co 22,5 stopnia, tak jak obrazek bossa; środkowa bruzda i tak idzie przez kotka
			if q.n ~= 2 then q.r = kat16(G.cel(w, dx, dy)) * 22.5 w.rot = q.r local u, v = G.kier(q.r) local X, Y = G.za(w, .4) q.b = math.clamp((X - w.x) * v - (Y - w.y) * u, -1, 1) q.x, q.y = w.x + v * q.b, w.y - u * q.b end
			local u, v = G.kier(q.r)
			local dl, moc, ciezki = e[2] / te, sila(w, e[3], e[4]), q.n == 3
			if ciezki then for i = 0, 2 do local r = 2.3 + i * OD bruzda(w, q.x + u * r - v * 4.4, q.y + v * r + u * 4.4, q.r - 90, 8.8, dl, moc) end
			else q.str = q.str or (q.b > 0 and -1 or 1) for i = -1, 1 do local b = i * OD + (q.n == 2 and OD / 2 * q.str or 0) bruzda(w, q.x + v * b + u * 1.2, q.y - u * b + v * 1.2, q.r, 7.6, dl, moc) end end
			Be.strefa(w.x, w.y, .3, dl, 0, w, function() G.dzwiek("grzeb", .7, ciezki and .9 or 1.3) G.dzwiek("uderzenie", ciezki and .9 or .5, ciezki and .8 or 1.3) if ciezki then G.wstrzas(3.5) end end)
		elseif t > 1.42 and t < 1.95 then obrot(w, G.cel(w, dx, dy), 320 * dt) if t < 1.7 and d > 3 then local x, y = G.kier(w.rot) G.rusz(w, x * 9 * dt, y * 9 * dt) w.faza += dt * 14 end end
		if t > 3.3 then koniec(w, .8 - fa * .1) end
	end
	-- WHACK-A-MOLE: na sali wyrasta pięć kretowisk, a on wyskakuje z nich po kolei, za każdym razem z tego, które jest najbliżej kotka
	local DRZY = { .75, .62, .5 } -- jak długo kopczyk drży, zanim z niego wyskoczy
	function A.kwchodzi(w, dt)
		if w.t > .3 and g:NextNumber() < dt * 40 then sypnij(w.x, w.y, 1.2, 1, ZIEM) end
		if w.t > .62 then w.pod, w.gl, w.kret = true, 1, nil zacznij(w, "kkrety") end
	end
	function A.kkrety(w, dt, dx, dy, d, fa, q)
		w.pod, w.gl = true, 1
		local k = w.kret
		if not k then
			k = {} w.kret = k q.cz = .65
			local a0 = los(0, 2 * pi)
			for i = 1, 5 do
				local a = a0 + i * 2 * pi / 5 local u, v = cos(a), sin(a)
				local r = max(1.6, min(i % 2 == 0 and 5 or 3.7, brzeg(kot.x, kot.y, u, v, 6) - 1))
				local x, y = G.wolne(kot.x + u * r, kot.y + v * r)
				k[i] = { x, y } rekw(w, "kkretow", x - .03, y + .03, 24) sypnij(x, y, 1.2, 5, ZIEM, 5)
			end
			G.dzwiek("rozpad", .6, 1.2) G.wstrzas(3)
		end
		if w.t < (q.cz or .1) then return end
		if not q.od then
			local n, nd = 1, 1e9
			for i, e in k do local o = (e[1] - kot.x) ^ 2 + (e[2] - kot.y) ^ 2 if o < nd then n, nd = i, o end end
			local e = table.remove(k, n) or { w.x, w.y }
			w.x, w.y, q.od = e[1], e[2], w.t
			Be.strefa(w.x, w.y, 2.7, DRZY[fa], sila(w, 26, 32), w, function(X, Y) sypnij(X, Y, 2.2, 18, ZIEM, 8) G.wstrzas(5) G.dzwiek("wielkie", .8) G.dzwiek("rozpad", .6, .9) end)
		elseif w.t > q.od + DRZY[fa] then
			w.pod, w.gl = nil, nil w.rot = G.cel(w, dx, dy) zacznij(w, "kwychodzi")
			if fa > 1 then -- grudy lecą na boki
				for i = 1, 5 do local a = i * pi / 2.5 + los(0, 1) local x, y = w.x + cos(a) * 4.6, w.y + sin(a) * 4.6 if not G.zajete(x, y) then lob(w, "kgruda", x, y, 1, .8, 1.2, 12, 16, function(X, Y) sypnij(X, Y, 1, 7, ZIEM) G.dzwiek("uderzenie", .35, 1.4) end) end end
			end
		elseif g:NextNumber() < dt * 26 then sypnij(w.x, w.y, 1, 1, ZIEM, 5) end
	end
	-- wystaje z dziury i zaraz nurkuje z powrotem; po ostatnim kretowisku kręci mu się w głowie
	function A.kwychodzi(w)
		if not w.kret or #w.kret < 1 then if w.t > .5 then w.kret = nil zacznij(w, "koglusz") end
		elseif w.t > .95 then w.pod, w.gl = true, 1 zacznij(w, "kkrety") end
	end
	-- staje tyłem i sypie ziemią między nogami jak pies
	function A.kkopie(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(-dx, -dy), (w.t < .4 and 600 or 90) * dt)
		q.n = q.n or 0
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .5 + q.n * .24 then
			q.n += 1
			local a, r = los(0, 2 * pi), q.n % 2 == 1 and .3 or los(1.6, 3.4)
			local x, y = kot.x + G.zx(w, .6) + cos(a) * r, kot.y + G.zy(w, .6) + sin(a) * r
			lob(w, "kgruda", x, y, 1, .95, 1.6, 14, 18, function(X, Y) sypnij(X, Y, 1.2, 9, ZIEM) G.dzwiek("uderzenie", .5, 1.2) G.wstrzas(1.5) end)
			G.dzwiek("grzeb", .45, 1.4) sypnij(w.x, w.y, .8, 4, ZIEM, 5)
		end
		if w.t > .5 + ile * .24 + .5 then koniec(w, .8) end
	end
	-- FIRE IN THE HOLE: stawia beczkę dynamitu, zatyka uszy, a iskra biegnie do niej po lontcie. Przewrót przez lont (czyjkolwiek) gasi iskrę
	local PALI = { 3.3, 2.8, 2.3 } -- ile sekund pali się lont
	function A.kbeczka(w, dt, dx, dy, d, fa, q)
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if not q.be then
			local u, v = G.kier(w.rot) local r = max(1.4, min(2.7, brzeg(w.x, w.y, u, v, 4) - .8))
			q.x, q.y, q.T = w.x + u * r, w.y + v * r, PALI[fa]
			-- lont: cztery proste kawałki, idzie bokiem i zawija przed bossa; każdy skręca, gdy na wprost jest mur
			local P, a, s, l = { { q.x, q.y } }, w.rot, g:NextInteger(0, 1) * 2 - 1, 2.6
			for i = 1, 4 do
				a += (i == 1 and 78 or i == 4 and 34 or -38) * s
				local p, naj, nw = P[i], a, -1
				for _, o in { 0, 35, -35, 70, -70, 110, -110, 150, -150 } do local x, y = G.kier(a + o) local n = brzeg(p[1], p[2], x, y, l + 1) if n > nw + .4 then naj, nw = a + o, n end if n >= l + .9 then break end end
				local x, y = G.kier(naj) a = naj P[i + 1] = { p[1] + x * l, p[2] + y * l }
			end
			q.L, q.cz = {}, q.T / 4
			for i = 1, 4 do -- iskra idzie od końca lontu do beczki
				local A_, B_ = P[6 - i], P[5 - i] local od = (i - 1) * q.cz
				q.L[i] = { A_[1], A_[2], B_[1], B_[2] }
				rekw(w, "kiskra", A_[1], A_[2], q.cz, 0, 0, 0, od, B_[1], B_[2])
				for m = .25, .75, .5 do rekw(w, "klont", A_[1] + (B_[1] - A_[1]) * m, A_[2] + (B_[2] - A_[2]) * m, q.T + 2.8, kat16(G.kat(B_[1] - A_[1], B_[2] - A_[2])) % 8, od + m * q.cz) end
			end
			q.be = rekw(w, "kdynamit", q.x, q.y, q.T + 2.8, q.T)
			G.dzwiek("rzdeska", 1, .7) G.dzwiek("uderzenie", .7, .8) G.wstrzas(2.5) sypnij(q.x, q.y, 1, 6, ZIEM)
		end
		local t = q.be.t -- zegar lontu: ten sam, z którego goście liczą iskrę
		if t < q.T then
			local i = min(4, floor(t / q.cz) + 1) local e, m = q.L[i], t / q.cz - i + 1
			local x, y = e[1] + (e[3] - e[1]) * m, e[2] + (e[4] - e[2]) * m
			if g:NextNumber() < dt * 22 then sypnij(x, y, .2, 1, { PAL.blyskj, PAL.zloto, PAL.ogien }, 4) end
			for _, k in koty(w) do
				local gasi = k[3] and odOdc(k[1], k[2], x, y, e[3], e[4]) < 1
				if k[3] then for j = i + 1, 4 do local o = q.L[j] gasi = gasi or odOdc(k[1], k[2], o[1], o[2], o[3], o[4]) < 1 end end
				if gasi then G.dzwiek("g_syk", 1.2, 1.3) G.dzwiek("g_szczur", 1, 1.3) G.krag(k[1], k[2], 1.8, .35) sypnij(k[1], k[2], .6, 12, { PAL.szaryj, PAL.pustka, PAL.papier }, 4) zacznij(w, "kzgasla") return end
			end
			q.pali = t
		elseif not q.w then
			q.w = w.t
			Be.strefa(q.x, q.y, 7, .95, sila(w, 34, 41), w, function(X, Y)
				rekw(w, "kwybuch", X, Y, .6) for i = 1, 5 do local a = i * 1.2566 rekw(w, "kwybuch", X + cos(a) * 3.6, Y + sin(a) * 3.6, .55, 0, 0, 0, .08 + i % 2 * .06) end
				for _ = 1, 3 do sypnij(X, Y, 5, 22, { PAL.zloto, PAL.ogien, PAL.latarnia, PAL.czer }, 10) end
				G.wstrzas(11) G.dzwiek("wybuch", 1.2, .7) G.dzwiek("wielkie", 1, .8)
			end)
		end
		if q.w and w.t > q.w + 1.5 or w.t > q.T + 6 then koniec(w, .7) end
	end
	function A.kzgasla(w) if w.t > 1.7 then koniec(w, .2) end end -- drapie się po głowie: chwila na bicie
	function A.koglusz(w) if w.t > 1.9 then koniec(w, .3) end end
	-- wali hełmem w posadzkę, aż z sufitu lecą cegły
	function A.kstrop(w, dt, dx, dy, d, fa, q)
		if w.t < .4 then obrot(w, G.cel(w, dx, dy), 300 * dt) end
		q.n, q.b = q.n or 0, q.b or 0
		if q.b < 3 and w.t > .5 + q.b * .6 then q.b += 1 G.wstrzas(5) G.dzwiek("g_patelnia", 1.1, .6) G.dzwiek("uderzenie", .7, .7) local x, y = G.kier(w.rot) sypnij(w.x + x * 1.8, w.y + y * 1.8, .8, 8, ZIEM, 6) end
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .6 + q.n * .26 then
			q.n += 1
			local a, r = los(0, 2 * pi), q.n % 3 == 1 and .2 or los(2, 6.5)
			local X, Y = G.za(w, .6)
			local x, y = G.wolne(X + cos(a) * r, Y + sin(a) * r)
			table.insert(poc, { typ = "kcegla", x = x, y = y, z = 13, X0 = x, Y0 = y, X = x, Y = y, t = 0, dl = 1.2, spad = 13 })
			Be.strefa(x, y, 1.8, 1.2, sila(w, 20, 26), w, function(X, Y) sypnij(X, Y, 1.4, 12, { PAL.kmur, PAL.kmurj, PAL.kmurc }, 6) G.dzwiek("rozpad", .5, 1.1) G.wstrzas(2.5) end)
		end
		if w.t > .6 + ile * .26 + .7 then koniec(w, .8) end
	end
	-- lampa z hełmu: oślepia prosto przed sobą
	function A.klampa(w, dt, dx, dy, d, fa, q)
		if w.t < .55 then obrot(w, G.cel(w, dx, dy), 360 * dt)
		elseif not q.x then q.x = true Be.stozek(w.x, w.y, w.rot, 24, 10.5, .75, sila(w, 12, 15), w, function() local x, y = G.kier(w.rot) for i = 2, 9 do sypnij(w.x + x * i, w.y + y * i, i * .3, 3, { PAL.blyskj, PAP, PAL.zloto }, 4) end G.dzwiek("grom", .5, 1.8) G.dzwiek("wezel", 1, 1.6) end, { od = 1.4, ef = "oglusz" }) end
		if w.t > 1.75 then if fa > 1 and d < 6 then zacznij(w, "kdrap") else koniec(w, .7) end end
	end
	-- RUNAWAY CARTS: gwiżdże na wagoniki, a one jadą po torach, które dwa razy skręcają pod kątem prostym; środkowy kawałek przecina miejsce, gdzie jest kotek
	local WV = 15 -- szybkość wagonika
	local function tory(x, y)
		local a, s = g:NextInteger(0, 3) * 90, g:NextInteger(0, 1) * 2 - 1
		local u, v = G.kier(a) local m, n = G.kier(a + 90 * s)
		local h1, h2 = min(4, brzeg(x, y, -m, -n, 5) - .8), min(4, brzeg(x, y, m, n, 5) - .8)
		local T = {}
		if h1 > 1.8 then local X, Y = x - m * h1, y - n * h1 local l = brzeg(X, Y, -u, -v, 26) T[1] = { X - u * l, Y - v * l, a, l } T[2] = { X, Y, a + 90 * s, h1 + max(1, h2) }
		else local l = brzeg(x, y, -m, -n, 26) T[1] = { x - m * l, y - n * l, a + 90 * s, l + max(1, h2) } end
		local X, Y = x + m * max(1, h2), y + n * max(1, h2)
		table.insert(T, { X, Y, a, brzeg(X, Y, u, v, 26) })
		return T
	end
	local function jedzie(w, T, i)
		local e = T[i] local u, v = G.kier(e[3])
		table.insert(poc, { typ = "kwozek", x = e[1] + u * .05, y = e[2] + v * .05, z = 0, vx = u * WV, vy = v * WV, t = 0, dl = max(.06, (e[4] - (T[i + 1] and 0 or .9)) / WV), r = 1.4, dmg = sila(w, 24, 30), kto = w, po = function(X, Y)
			local n = T[i + 1]
			if n and w.hp > 0 and (X - n[1]) ^ 2 + (Y - n[2]) ^ 2 < 1.5 then G.dzwiek("rzmetal", .6, 1.5) sypnij(X, Y, .6, 6, { PAL.blyskj, PAL.zloto }, 6) jedzie(w, T, i + 1)
			else sypnij(X, Y, 1.2, 16, { PAL.stal, PAL.zloto, PAL.skala, PAL.latarnia }, 7) G.dzwiek("rozpad", .8, .9) G.dzwiek("rzmetal", .8, .7) G.wstrzas(4) end
		end })
	end
	function A.kwozek(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		q.n, q.l = q.n or 0, q.l or {}
		if q.n < fa and w.t > .4 + q.n * .85 then
			q.n += 1
			local T, dr = tory(G.za(w, .6)), 1.2
			for i, e in T do
				local u, v = G.kier(e[3]) local os = floor(e[3] / 90 + .5) % 2
				Be.pas(e[1], e[2], e[3], e[4], 1.35, 1.2, 0, w)
				dr += e[4] / WV
				local k = e[4] < 4 and 2 or 4 local n = max(1, math.ceil(e[4] / k - .2))
				for j = 0, n - 1 do local r = n > 1 and k / 2 + j * (e[4] - k) / (n - 1) or e[4] / 2 rekw(w, "ktor", e[1] + u * r, e[2] + v * r, dr + .1, os * 2 + (k == 2 and 1 or 0)) end
				if i > 1 then rekw(w, "kobrot", e[1], e[2], dr + .1) end
			end
			table.insert(q.l, { w.t + 1.2, T }) G.dzwiek("g_zebatka", .8, 1.2)
		end
		for i = #q.l, 1, -1 do local e = q.l[i] if w.t >= e[1] then table.remove(q.l, i) G.dzwiek("g_turla", 1.1, .8) jedzie(w, e[2], 1) end end
		if #q.l < 1 and w.t > .4 + fa * .85 + 1.9 then koniec(w, .7) end
	end
	function A.ryczy(w, dt, dx, dy, d, fa, q)
		if not q.r then q.r = true G.dzwiek("wielkie", .8, .8) G.wstrzas(5) G.krag(w.x, w.y, 4, .5) end
		if w.t > .6 and not q.w then q.w = true if N.dzieci(w) < 3 then N.przywolaj(w, fa, "szczur") end end
		if w.t > 1.2 then koniec(w, .3) end
	end
	K.RU.kopacz = K.mozg(N, { A = A, st = { .66, .33 }, blisko = "kdrap", zas = 5, v = 4, LI = { { "kwchodzi", 0, 40 }, { "kkopie", 3.5, 40 }, { "kbeczka", 0, 14 }, { "kstrop", 0, 40 }, { "klampa", 2.5, 9 }, { "kwozek", 0, 40, 2 } } })

	-- ---------- BIG GLOOP ----------
	local S = {}
	local SLUZ = { PAL.szlam, PAL.szlamj, PAL.zielc }
	local function kleks(w, x, y, dl, ro, a, b, kal) lob(w, "kleks", x, y, 3, dl, ro, a, b, function(X, Y) sypnij(X, Y, 1.2, 8, SLUZ) Be.kaluza(X, Y, ro, kal) G.dzwiek("g_slina", .6, 1.2) end) end
	-- hop w stronę kotka: tak chodzi, koło pokazuje, gdzie wyląduje
	function S.ghop(w, dt, dx, dy, d, fa, q)
		if not q.x then
			local l = min(3.6, max(.6, d - 1.4)) local u, v = dx / max(d, .1), dy / max(d, .1)
			l = min(l, max(.2, brzeg(w.x, w.y, u, v, l + 1) - .5))
			q.x, q.y, q.x0, q.y0 = w.x + u * l, w.y + v * l, w.x, w.y
			Be.strefa(q.x, q.y, 2.3, .72, sila(w, 13, 17), w, function(X, Y) G.wstrzas(2) G.dzwiek("cialo", .6, .7) sypnij(X, Y, 2, 7, SLUZ, 4) w.lic_ = (w.lic_ or 0) + 1 if w.lic_ % 2 == 0 then Be.kaluza(X, Y, 1.8, 4) end end)
		end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		local e = math.clamp((w.t - .2) / .52, 0, 1)
		w.x, w.y, w.z = q.x0 + (q.x - q.x0) * e, q.y0 + (q.y - q.y0) * e, sin(e * pi) * 1.9
		if w.t > .72 then w.z = 0 local o = w.odp or 0 koniec(w, max(0, o - .9)) w.stan = "gplask" end
	end
	function S.gplask(w) if w.t > .24 then w.stan, w.t, w.q = "stoi", 0, nil end end
	-- YO-YO: wystrzela ramię, które przykleja się do ziemi przy kotku, a zaraz potem przyciąga tam całe cielsko po tej samej linii
	function S.gjojo(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 1
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 620 * dt) return end
		if not q.l then
			local u, v = G.kier(w.rot)
			local l = max(1.2, min(math.clamp(d + .6, 3, 8.4), brzeg(w.x, w.y, u, v, 10) - 1.6))
			q.u, q.v, q.l, q.x, q.y = u, v, l, w.x, w.y
			Be.pas(w.x, w.y, w.rot, l + .9, .8, .5, sila(w, 15, 19), w, function() sypnij(w.x + u * l, w.y + v * l, 1, 10, SLUZ, 5) G.dzwiek("g_plusk", .6, 1.2) G.dzwiek("uderzenie", .6, 1.1) G.wstrzas(1.6) end, { od = 1.6 })
			for s = 1.9, l - .5, .75 do rekw(w, "gramie", w.x + u * s, w.y + v * s, 2, u, v, floor(s / l * 99), .5 - .14 * (1 - s / l)) end
			rekw(w, "glapa", w.x + u * 1.6, w.y + v * 1.6, 2, u, v, 0, .36, w.x + u * l, w.y + v * l)
			G.dzwiek("g_babelki", .7, 1.4)
		end
		local J = K.ciag(w)
		if w.t > .8 and not q.c then q.c = true Be.pas(q.x, q.y, w.rot, q.l + 1.9, 1.75, J, sila(w, 24, 30), w, function() sypnij(w.x, w.y, 2.2, 16, SLUZ, 6) G.dzwiek("cialo", .9, .6) G.dzwiek("g_plusk", .9, .8) G.wstrzas(4) end) end
		local e = math.clamp((w.t - .8 - J + .17) / .17, 0, 1)
		if e > 0 and not q.k then w.x, w.y, q.k = q.x + q.u * q.l * e, q.y + q.v * q.l * e, e >= 1 end
		if w.t > .8 + J + .42 then local n = q.n if n > fa then koniec(w, .8) else zacznij(w, "gjojo") w.q.n = n + 1 end end
	end
	-- GULP: rozlewa się w coraz szerszą lepką kałużę, na jej brzegu wyrastają zęby i wszystko zatrzaskuje się jak paszcza
	function S.ggulp(w, dt, dx, dy, d, fa, q)
		obrot(w, 45, 520 * dt)
		local t, RO, DL = w.t - .45, 6, K.gulp(w)
		if t < 0 then return end
		if not q.x then
			q.x, q.n = true, 0
			Be.strefa(w.x, w.y, RO, DL, sila(w, 31, 38), w, function(X, Y) sypnij(X, Y, 3, 30, SLUZ, 9) sypnij(X, Y, 1.4, 10, { PAP }, 7) G.dzwiek("g_aligator", 1.2, .5) G.dzwiek("wielkie", 1, .7) G.dzwiek("g_plusk", 1.1, .6) G.wstrzas(9) end)
		end
		-- kałuża lepi, ale puszcza na tyle wcześnie, że jej ukłucie nie chroni przed samym trzaskiem
		if q.n < 4 and t >= q.n * .22 then q.n += 1 Be.kaluza(w.x, w.y, RO * (.46 + q.n * .135), DL - .86 - t, { ef = "lep" }) G.dzwiek("g_slina", .7, 1.1 - q.n * .12) end
		if not q.z and t >= DL - 1.05 then
			q.z = true G.dzwiek("g_babelki", 1, .6) G.wstrzas(2)
			for i = 0, 15 do local u, v = G.kier(i * 22.5) local x, y = w.x + u * RO, w.y + v * RO if not G.zajete(x, y) then rekw(w, "gzab", x, y, 1.05, (i + 8) % 16, 0, 0, 0, w.x, w.y) end end
		end
		if t >= DL + .7 then zacznij(w, "gplacek") end
	end
	function S.gplacek(w) if w.t > 1.6 then koniec(w, .3) end end -- najadł się powietrza i leży jak naleśnik: chwila na bicie
	-- pluje kleksami jeden za drugim
	function S.gpluj(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		q.n = q.n or 0
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .6 + q.n * .24 then
			q.n += 1 local r = q.n % 2 == 1 and 0 or 2.4 local a = los(0, 2 * pi)
			kleks(w, kot.x + G.zx(w, .75) + cos(a) * r, kot.y + G.zy(w, .75) + sin(a) * r, .95, 1.6, 15, 19, 5) G.dzwiek("g_slina", .8, .9)
		end
		if w.t > .6 + ile * .24 + .6 then koniec(w, .8) end
	end
	-- wciąga wszystko do paszczy i kłapie: uciec albo zajść z boku
	function S.gwdech(w, dt, dx, dy, d, fa, q)
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 400 * dt)
		elseif not q.x then
			q.x = true Be.ciag(w.x, w.y, 14, 4 + fa * .5, 2, w)
			Be.stozek(w.x, w.y, w.rot, 40, 5.4, 2.1, sila(w, 27, 33), w, function() G.dzwiek("g_aligator", 1, .6) G.dzwiek("uderzenie", .9, .7) G.wstrzas(5) sypnij(w.x, w.y, 3, 14, SLUZ, 6) end, { ef = "lep" })
		end
		if w.t > .5 and w.t < 2.5 and g:NextNumber() < dt * 26 then local a = w.rot + los(-50, 50) local x, y = G.kier(a) local r = los(3, 9) G.kostka(w.x + x * r, w.y + y * r, los(.3, 1.6), SLUZ[g:NextInteger(1, 3)], 2) end
		if w.t > 3.3 then koniec(w, .8) end
	end
	-- SPLIT: dzieli się na dwie połowy po dwóch stronach kotka, a one zlatują się z powrotem i zgniatają, kto stoi na linii. W drugiej fazie drugi raz, na krzyż
	function S.gsplit(w, dt, dx, dy, d, fa, q)
		local t, H = w.t - .4, K.czai(w)
		if t < 0 then return end
		if not q.a then
			local kx, ky = G.za(w, .4)
			-- linia w poprzek drogi do kotka; gdy z boku jest mur, próbuje innej
			local a0, naj = q.os or floor((G.kat(kx - w.x, ky - w.y) + 90) / 45 + .5) * 45, -1
			for _, o in { 0, 45, -45, 90 } do
				local u, v = G.kier(a0 + o) local la, lb = min(5.4, brzeg(kx, ky, u, v, 7) - 1.4), min(5.4, brzeg(kx, ky, -u, -v, 7) - 1.4)
				if min(la, lb) > naj + .8 then naj, q.a, q.u, q.v, q.la, q.lb = min(la, lb), a0 + o, u, v, max(.6, la), max(.6, lb) end
				if naj > 3.4 then break end
			end
			q.a = q.a or a0
			q.x0, q.y0, q.x1, q.y1 = w.x, w.y, kx + q.u * q.la, ky + q.v * q.la
			local x2, y2 = kx - q.u * q.lb, ky - q.v * q.lb
			q.mx, q.my = (q.x1 + x2) / 2, (q.y1 + y2) / 2
			rekw(w, "gpolowa", w.x, w.y, .45 + H + .17, q.mx - x2, q.my - y2, floor(H * 100 + .5), 0, x2, y2)
			w.rot = (q.a + 180) % 360
			sypnij(w.x, w.y, 2, 18, SLUZ, 8) G.dzwiek("g_pop", 1.2, .6) G.dzwiek("g_plusk", .8, 1) G.wstrzas(3)
		end
		if t < .45 then local e = 1 - (1 - t / .45) ^ 2 w.x, w.y = q.x0 + (q.x1 - q.x0) * e, q.y0 + (q.y1 - q.y0) * e
		elseif not q.c then
			q.c = true w.x, w.y = q.x1, q.y1
			Be.pas(q.x1, q.y1, w.rot, q.la + q.lb, 1.55, H + .16, sila(w, 28, 35), w, function() sypnij(q.mx, q.my, 2.4, 26, SLUZ, 9) G.krag(q.mx, q.my, 3, .35) G.dzwiek("cialo", 1.2, .5) G.dzwiek("g_plusk", 1.2, .7) G.wstrzas(7) end)
		end
		local e = math.clamp((t - .45 - H) / .16, 0, 1)
		if e > 0 and not q.k then w.x, w.y, q.k = q.x1 + (q.mx - q.x1) * e, q.y1 + (q.my - q.y1) * e, e >= 1 end
		local raz = fa > 1 and not q.dr
		if t > .61 + H + (raz and .25 or .9) then if raz then local a = q.a + 90 zacznij(w, "gsplit") w.q.dr, w.q.os = true, a else koniec(w, .8) end end
	end
	-- trujące bańki: płyną powoli za kotkiem i pękają
	function S.gbanki(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		q.n = q.n or 0
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .5 + q.n * .22 then
			q.n += 1 local a = w.rot + (q.n - (ile + 1) / 2) * 26 local u, v = G.kier(a)
			table.insert(poc, { typ = "gbanka", x = w.x + u * 2.2, y = w.y + v * 2.2, z = .7, vx = u * 4.4, vy = v * 4.4, t = 0, dl = 4 + q.n * .12, r = 1, goni = 55, dmg = sila(w, 11, 14), kto = w, po = function(X, Y) sypnij(X, Y, .7, 7, { PAL.szlamj, PAP }, 4) G.dzwiek("g_pop", .6, 1) end })
			G.dzwiek("g_babelki", .5, 1.3)
		end
		if w.t > .5 + ile * .22 + .5 then koniec(w, 1) end
	end
	-- odrywa od siebie małe galaretki
	function S.gpaczki(w, dt, dx, dy, d, fa, q)
		if w.t > .8 and not q.x then q.x = true N.przywolaj(w, 1 + fa, "szlamik") sypnij(w.x, w.y, 2.4, 16, SLUZ, 7) G.dzwiek("cialo", .9, .8) end
		if w.t > 1.3 then koniec(w, .5) end
	end
	function S.ryczy(w, dt, dx, dy, d, fa, q)
		if not q.r then q.r = true G.dzwiek("wielkie", .8, .7) G.wstrzas(6) sypnij(w.x, w.y, 2.6, 26, SLUZ, 9) end
		if w.t > 1 then w.ost = d < 7 and "ggulp" or "gsplit" zacznij(w, w.ost) end
	end
	K.RU.szlamkrol = K.mozg(N, { A = S, st = { .5 }, blisko = "gjojo", zas = 8, v = 4, idz = function(w, dt, dx, dy, d) if d > 3.4 then zacznij(w, "ghop") else w.stan = "stoi" end end,
		LI = { { "ggulp", 0, 7 }, { "gpluj", 3, 40 }, { "gwdech", 0, 10 }, { "gsplit", 0, 15 }, { "gbanki", 0, 40 }, { "gpaczki", 0, 40, 1, function(w) return N.dzieci(w) < 3 end } } })

	-- ---------- KRÓL SZCZURÓW ----------
	local C = {}
	local SER = { PAL.korona, PAL.zlotoc, PAP }
	-- widelcem jak włócznią: raz, dwa... i dopiero po chwili długi wypad
	local WI = { { .1, 6.4, .5, 22, 28 }, { .6, 6.4, .45, 22, 28 }, { 1.35, 9, .75, 31, 38 } }
	function C.rwidel(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local e = WI[q.n + 1]
		if e and w.t < e[1] then obrot(w, G.cel(w, dx, dy), 420 * dt)
		elseif e then
			q.n += 1 q.ud = w.t + e[3]
			Be.pas(w.x, w.y, w.rot, e[2], .95, e[3], sila(w, e[4], e[5]), w, function() local x, y = G.kier(w.rot) sypnij(w.x + x * e[2] * .8, w.y + y * e[2] * .8, .5, 6, { PAL.korona, PAL.blyskj }, 5) G.dzwiek("rzmiecz", .8, 1.3) if e[2] > 8 then G.wstrzas(4) G.dzwiek("uderzenie", .9, .8) end end, { od = 1 })
		end
		if q.ud and w.t > q.ud - .06 and w.t < q.ud + .1 then local x, y = G.kier(w.rot) local v = q.n > 2 and 20 or 7 if d > 2.4 then G.rusz(w, x * v * dt, y * v * dt) end end
		if w.t > 2.75 then koniec(w, .8 - fa * .15) end
	end
	-- otula się płaszczem i wiruje: tylko dookoła siebie; potem odskakuje
	function C.rplaszcz(w, dt, dx, dy, d, fa, q)
		if not q.x then q.x = true Be.strefa(w.x, w.y, 4.6, .8, sila(w, 24, 30), w, function(X, Y) sypnij(X, Y, 4, 16, { PAL.czer, PAL.czerc, PAP }, 6) G.dzwiek("zryw", 1, .6) G.wstrzas(3) end) end
		if w.t > .8 and w.t < 1.25 then w.rot += dt * 1100 if w.t > .95 then local e = (w.t - .95) / .3 w.z = max(0, sin(min(1, e) * pi)) * 1.6 if d > .1 then G.rusz(w, -dx / d * 13 * dt, -dy / d * 13 * dt) end end
		elseif w.t >= 1.25 then w.z = 0 obrot(w, G.cel(w, dx, dy), 600 * dt) end
		if w.t > 1.6 then koniec(w, .4) end
	end
	-- HOLY CHEESE: z góry spada olbrzymi plaster sera z dziurami; bezpiecznie jest tylko w dziurach. Plaster to dwie połowy z gotowych wzorów, a rani dokładnie to, co widać
	local SPADA, SERA = { 1.6, 1.4, 1.3 }, 2.5 -- zapowiedź, bok kratki
	local function plaster(w, dl)
		local kx, ky = G.za(w, .4)
		-- odsuwa się od ścian, ale kotek zawsze zostaje pod nim
		local cx = kx + math.clamp((brzeg(kx, ky, 1, 0, 8) - brzeg(kx, ky, -1, 0, 8)) / 2, -4, 4)
		local cy = ky + math.clamp((brzeg(kx, ky, 0, 1, 8) - brzeg(kx, ky, 0, -1, 8)) / 2, -4, 4)
		local n1, n2, naj = 1, 2, -1e9
		for _ = 1, 14 do
			-- dziura ma być blisko, ale nie od razu pod kotkiem, i kilka ma leżeć na wolnej posadzce
			local a, b, wolnych, bl = g:NextInteger(1, 4), g:NextInteger(1, 4), 0, 99
			for r = 0, 5 do for c = 0, 5 do if K.dziura(r < 3 and a or b, c, r % 3) then
				local x, y = cx + (c - 2.5) * SERA, cy + (r - 2.5) * SERA
				if not G.zajete(x, y) then wolnych += 1 bl = min(bl, sqrt((x - kx) ^ 2 + (y - ky) ^ 2)) end
			end end end
			local o = min(wolnych, 3) * 4 - abs(bl - 3.6) - (a == b and 1 or 0) + g:NextNumber()
			if o > naj then naj, n1, n2 = o, a, b end
		end
		rekw(w, "rplaster", cx, cy - 1.5 * SERA, dl + .7, n1 - 1, dl) rekw(w, "rplaster", cx, cy + 1.5 * SERA, dl + .7, n2 - 1, dl)
		local moc, f = sila(w, 28, 34), function()
			for i = 1, 8 do sypnij(cx + cos(i) * i * .8, cy + sin(i) * i * .8, 1.4, 5, SER, 8) end
			G.krag(cx, cy, 8, .5) G.wstrzas(9) G.dzwiek("wielkie", 1.1, .7) G.dzwiek("cialo", 1, .5)
		end
		for r = 0, 5 do for c = 0, 5 do if K.dziura(r < 3 and n1 or n2, c, r % 3) then rekw(w, "rslad", cx + (c - 2.5) * SERA, cy + (r - 2.5) * SERA, dl - .12) end end end
		-- pasy ostrzeżeń wierszami: od dziury do dziury, a dwa pełne wiersze obok siebie razem
		local r = 0
		while r < 6 do
			local dz, wys = {}, 1
			for c = 0, 5 do dz[c] = K.dziura(r < 3 and n1 or n2, c, r % 3) end
			local pelny = not (dz[0] or dz[1] or dz[2] or dz[3] or dz[4] or dz[5])
			while pelny and r + wys < 6 do local x = false for c = 0, 5 do x = x or K.dziura(r + wys < 3 and n1 or n2, c, (r + wys) % 3) end if x then break end wys += 1 end
			local y, od = cy + (r + wys / 2 - 3) * SERA, nil
			for c = 0, 6 do
				if c < 6 and not dz[c] then od = od or c
				elseif od then Be.pas(cx - 3 * SERA, y, 90, c * SERA, SERA * wys / 2, dl, moc, w, f, { od = od * SERA }) od, f = nil, nil end
			end
			r += wys
		end
	end
	function C.rser(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		q.n = q.n or 0
		local ile, dl = fa > 2 and 2 or 1, SPADA[fa]
		if q.n < ile and w.t > .45 + q.n * 1.9 then q.n += 1 plaster(w, dl) G.dzwiek("g_dzwon", .8, 1.3) end
		if w.t > .45 + (ile - 1) * 1.9 + dl + .9 then koniec(w, .7) end
	end
	-- wskakuje na krąg sera i jedzie nim przez salę, skręcając za kotkiem; na murze krąg pęka i zostaje mu na głowie
	function C.rcel(w, dt, dx, dy, d, fa, q)
		if w.t < .5 then obrot(w, G.cel(w, dx, dy), 460 * dt)
		elseif not q.x then q.x = true w.jazdy = w.jazdy or fa local u, v = G.kier(w.rot) Be.stozek(w.x, w.y, w.rot, 20, max(4, brzeg(w.x, w.y, u, v, 11)), .6, 0, w, nil, { od = 2 }) end
		if w.t > 1.05 then zacznij(w, "rjazda") G.dzwiek("g_turla", 1.2, .7) end
	end
	function C.rjazda(w, dt, dx, dy, d, fa, q)
		-- skręca za kotkiem, dopóki go nie minie: trzeba odskoczyć w ostatniej chwili
		local r = (G.cel(w, dx, dy) - w.rot + 180) % 360 - 180
		if d < 3 or abs(r) > 95 then q.min = true end
		if not q.min then local m = (62 + fa * 10) * dt w.rot += math.clamp(r, -m, m) end
		q.u, q.v = G.kier(w.rot)
		local x, y = w.x, w.y
		G.rusz(w, q.u * 16 * dt, q.v * 16 * dt) w.faza += dt * 26
		if g:NextNumber() < dt * 26 then G.kostka(w.x, w.y, .1, SER[g:NextInteger(1, 3)], 4) end
		if not q.tr and d < w.r + 1 then q.tr = true G.boli(sila(w, 32, 39), q.u, q.v, 18, w) end
		local mur = abs(w.x - x) + abs(w.y - y) < 16 * dt * .4
		if mur or w.t > 2.1 then
			w.jazdy = (w.jazdy or 1) - 1
			G.wstrzas(5) G.dzwiek("wielkie", .8) sypnij(w.x, w.y, 1.6, 12, SER, 6)
			if w.jazdy > 0 then zacznij(w, "rcel") w.t = .15
			else
				w.jazdy = nil G.dzwiek("g_brzuch", .7, .7) sypnij(w.x, w.y, 2, 24, SER, 9)
				for i = 1, 5 do local a = i * 1.26 + los(0, 1) local X, Y = w.x + cos(a) * 5, w.y + sin(a) * 5 if not G.zajete(X, Y) then lob(w, "ser", X, Y, 2, .9, 1.7, 17, 22, function(x_, y_) sypnij(x_, y_, 1.2, 8, SER) G.dzwiek("uderzenie", .4, 1.3) end) end end
				zacznij(w, "roglusz")
			end
		end
	end
	function C.roglusz(w) if w.t > 2 then koniec(w, .4) end end
	-- RAT TOWER: szczury stają jeden na drugim w chwiejną wieżę, a ona przewraca się w stronę kotka długim pasem i rozsypuje
	function C.rstos(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		q.n, q.l = q.n or 0, q.l or {}
		if q.n < fa and w.t > .4 + q.n * 1.1 then
			q.n += 1
			-- wieża staje pięć klocków od kotka, pierwsza od strony Króla
			local naj, bx, by = -1, w.x, w.y
			for i = 0, 7 do
				local u, v = G.kier(i * 45) local n = min(5, brzeg(kot.x, kot.y, u, v, 6) - 1)
				local o = n + (q.n == 1 and -(u * dx + v * dy) / max(d, .1) * 1.2 or los(0, 1.6))
				if o > naj then naj, bx, by = o, kot.x + u * n, kot.y + v * n end
			end
			rekw(w, "rstos", bx, by, 1.42) table.insert(q.l, { w.t + 1.35, bx, by })
			G.dzwiek("g_mysz", 1, 1) G.dzwiek("g_kroki", .7, 1.6) sypnij(bx, by, 1, 6, ZIEM)
		end
		for i = #q.l, 1, -1 do
			local e = q.l[i]
			if w.t >= e[1] then
				table.remove(q.l, i) q.kon = w.t + 1.4
				local x, y, k, dl = e[2], e[3], floor(G.kat(kot.x - e[2], kot.y - e[3]) / 45 + .5) % 8, fa > 1 and .75 or .85
				local u, v = G.kier(k * 45)
				rekw(w, "rstos", x, y, dl, 1, k) G.dzwiek("g_mysz", 1.1, 1.4)
				Be.pas(x, y, k * 45, 7.6, 1.5, dl, sila(w, 26, 32), w, function()
					G.dzwiek("pada", 1, .9) G.dzwiek("g_szczur", 1.1, 1.3) G.wstrzas(5)
					for j = 1, 6 do
						local X, Y = x + u * j * 1.2, y + v * j * 1.2 sypnij(X, Y, .8, 4, ZIEM, 6)
						-- rozbiegają się na boki: już nikomu nic nie robią
						local a, b = G.kier(k * 45 + (j % 2 == 0 and 1 or -1) * los(50, 120)) table.insert(poc, { typ = "rszczur", x = X, y = Y, z = 0, vx = a * 11, vy = b * 11, t = 0, dl = .7, r = .1, dmg = 0, kto = w })
					end
				end)
			end
		end
		if q.n >= fa and #q.l == 0 and w.t > (q.kon or 0) then koniec(w, .7) end
	end
	-- BIG CHEESE TRAP: pod kotkiem rozkłada się wielka łapka na myszy, a pałąk wali raz w jedną, raz w drugą połowę
	local WALI = { .85, .72, .6 }
	function C.rlapka(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.t < .4 then return end
		if not q.x then
			local kx, ky = G.za(w, .4)
			-- os 0: zawias wzdłuż x, połowy na y; kotek stoi od razu na tej, w którą pałąk uderzy najpierw
			local os, s = g:NextInteger(0, 1), g:NextInteger(0, 1) * 2 - 1
			q.os, q.r, q.n = os, os == 0 and (s > 0 and 180 or 0) or (s > 0 and 90 or 270), 0
			local u, v = G.kier(q.r) q.x, q.y = kx - u * 1.8, ky - v * 1.8
			rekw(w, "rlapa", q.x, q.y, 12, os) G.dzwiek("rzdeska", 1.1, .6) G.dzwiek("g_zebatka", .8, 1.3) G.wstrzas(2.5) sypnij(q.x, q.y, 3, 14, ZIEM, 5)
			q.od = w.t + .3
		end
		local dl, ile = WALI[fa], 2 + fa
		if q.n < ile and w.t > q.od + q.n * (dl + .3) then
			q.n += 1
			local r = q.n % 2 == 1 and q.r or (q.r + 180) % 360
			rekw(w, "rsprez", q.x, q.y, dl + (q.n == ile and .6 or .34), r / 90, dl)
			Be.pas(q.x, q.y, r, 4.4, 3.9, dl, sila(w, 25, 31), w, function() local u, v = G.kier(r) sypnij(q.x + u * 3, q.y + v * 3, 2.6, 14, { PAL.skoraj, PAL.stal, PAL.pien }, 7) G.dzwiek("rzdeska", 1.2, .8) G.dzwiek("bron", .9, .8) G.dzwiek("uderzenie", 1, .7) G.wstrzas(5) end)
		end
		if q.n >= ile and w.t > q.od + ile * (dl + .3) + .35 then koniec(w, .6) end
	end
	function C.ryczy(w, dt, dx, dy, d, fa, q)
		if not q.r then q.r = true w.jazdy = nil G.dzwiek("wielkie", 1, .6) G.wstrzas(6) G.krag(w.x, w.y, 5, .6) end
		if w.t > .7 and not q.w then q.w = true local n = fa == 2 and 3 or 4 N.przywolaj(w, n, "szczur") N.przywolaj(w, n > 3 and 2 or 1, n > 3 and "osilek" or "proca") end
		if w.t > 1.3 then w.ost = "rstos" zacznij(w, "rstos") end
	end
	K.RU.krol = K.mozg(N, { A = C, st = { .66, .33 }, blisko = "rwidel", zas = 5.4, v = 3.4,
		LI = { { "rser", 0, 40 }, { "rcel", 3, 40 }, { "rstos", 0, 40 }, { "rlapka", 0, 40 }, { "rplaszcz", 0, 4.6 } } })
end

-- ---------- obrazki liczone zawczasu ----------
-- l = lista zadań, ty = czyje; rekwizyty i pozy nowych ataków, żeby gra nie szarpnęła, gdy boss użyje ich pierwszy raz
function K.zadania(l, duszek, ty)
	local function rz(n, a, b) for f = a, b do table.insert(l, function() duszek("be" .. n .. f, P_[n], f) end) end end
	local function poza(nazwa, f_, an, ile, co) for r = 0, 15, co or 1 do for f = 0, ile - 1 do table.insert(l, function() duszek(`B{nazwa}{an}{r}{f}`, f_, r * 22.5, an, f) end) end end end
	if not ty or ty == "kopacz" then rz("kkretow", 0, 6) rz("kbruzda", 0, 23) rz("klont", 0, 15) rz("kiskra", 0, 3) rz("kdynamit", 0, 3) rz("kwybuch", 0, 4) rz("ktor", 0, 7) rz("kobrot", 0, 1) poza("kopacz", K.gnaw, "drap", 7) poza("kopacz", K.gnaw, "wyskok", 4) poza("kopacz", K.gnaw, "beczka", 2) poza("kopacz", K.gnaw, "uszy", 2) poza("kopacz", K.gnaw, "glowi", 2) end
	if not ty or ty == "szlamkrol" then rz("gramie", 0, 5) rz("glapa", 0, 31) rz("gzab", 0, 63) rz("gpolowa", 0, 31) poza("szlamkrol", K.gloop, "jojo", 6) poza("szlamkrol", K.gloop, "pol", 4, 2) for f = 0, 6 do for r = 1, 3 do table.insert(l, function() duszek(`Bszlamkrolgulp{r}{f}`, K.gloop, r * 22.5, "gulp", f) end) end end end
	if not ty or ty == "krol" then rz("rplaster", 0, 7) rz("rslad", 0, 1) rz("rstos", 0, 31) rz("rlapa", 0, 5) rz("rsprez", 0, 23) poza("krol", K.krolS, "modli", 2) poza("krol", K.krolS, "stuka", 3) poza("krol", K.krolS, "rozkaz", 2) end
end
-- boss sam rozkłada je na klatki, po jednym na klatkę, od swojego wejścia
local KOL = {}
function K.licz(ty, duszek)
	local k = KOL[ty]
	if not k then k = { n = 1, l = {} } KOL[ty] = k K.zadania(k.l, duszek, ty) end
	if k.n <= #k.l then k.l[k.n]() k.n += 1 if k.n > #k.l then k.l = {} k.n = 1 end end
end

-- ---------- który obrazek ----------
function K.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	local an, f = "stoi", floor(czas * 4 + w.faza) % 4
	K.licz(ty, duszek)
	if ty == "kopacz" then
		if st == "kkrety" then return nil end -- siedzi pod kretowiskiem
		if w.pod then local k = floor(czas * 9) % 4 return duszek("Bk" .. k, K.kopiec, k) end
		if st == "idzie" then an, f = st, floor(w.faza) % 8
		elseif st == "ryczy" then an, f = st, floor(czas * 8) % 2
		elseif st == "kdrap" then local e = t * K.tempo(w) an, f = "drap", e < .3 and 0 or e < .63 and 1 or e < .88 and 2 or e < 1.33 and 3 or e < 1.6 and 4 or e < 2.68 and 5 or 6
		elseif st == "kwchodzi" then an, f = "nurek", min(4, floor(t / .125))
		elseif st == "kbeczka" then an, f = "beczka", t < .4 and 0 or 1 if t > .62 then an, f = "uszy", floor(t * 5) % 2 end
		elseif st == "kzgasla" then an, f = "glowi", floor(t * 6) % 2
		elseif st == "wychodzi" then an, f = "wyskok", t < .06 and 0 or t < .12 and 1 or t < .34 and 2 or 3 if t > .8 then an, f = "stoi", 0 end
		elseif st == "kwychodzi" then an, f = "wyskok", t < .06 and 0 or t < .12 and 1 or t < .3 and 2 or 3 if t > .6 then an, f = "nurek", min(4, 1 + floor((t - .6) / .09)) end -- i z powrotem do dziury
		elseif st == "kkopie" then an, f = "kop", t < .4 and 1 or floor(t * 14) % 4
		elseif st == "kstrop" then local e = (t - .5) % .6 an, f = "glowka", t < .5 and min(1, floor(t / .2)) or e < .16 and 2 or e < .3 and 3 or 1 if t > 1.9 then f = 3 end
		elseif st == "klampa" then an, f = "lampa", t < .55 and 0 or t < 1.28 and 1 or 2 if t > 1.55 then an, f = "stoi", 0 end
		elseif st == "kwozek" then an, f = "gwizd", floor(t * 6) % 2
		elseif st == "koglusz" then an, f = "oglusz", floor(t * 6) % 4
		elseif st == "ktylek" then an, f = "tylek", floor(t * 11) % 4 + (w.fr or 0) end
		return duszek(`Bkopacz{an}{r}{f}`, K.gnaw, r * 22.5, an, f)
	elseif ty == "szlamkrol" then
		if st == "ghop" then an, f = "hop", math.clamp(floor((t - .08) / .64 * 10), 0, 9)
		elseif st == "skok" then an, f = "leci", 0
		elseif st == "idzie" then an, f = "hop", floor(w.faza) % 10
		elseif st == "gplask" then an, f = "plask", min(2, floor(t / .08))
		elseif st == "gjojo" then local J = .8 + K.ciag(w) an, f = "jojo", t < .3 and 0 or t < .66 and 1 or t < .84 and 2 or t < J - .17 and 3 or t < J and 4 or 5 if t > J + .24 then an, f = "plask", 1 end
		elseif st == "ggulp" then local D = .45 + K.gulp(w) an, f = "gulp", t < .3 and 0 or t < .55 and 1 or t < D and (t % .8 < .12 and 3 or 2) or t < D + .2 and 4 or 5 + floor(t * 8) % 2
		elseif st == "gsplit" then local H = .85 + K.czai(w) if t < .4 then an, f = "trzesie", floor(t * 18) % 4 elseif t < H + .16 then an, f = "pol", t < .85 and 0 or t < H and 1 + floor(t * 9) % 2 or 3 else an, f = "plask", min(2, floor((t - H - .16) / .16)) end
		elseif st == "gplacek" then an, f = "placek", floor(t * 6) % 4 if t > 1.8 then an, f = "plask", 1 end
		elseif st == "gpluj" then if t < .5 then an, f = "nadyma", min(2, floor(t / .16)) else an, f = "pluje", 0 end
		elseif st == "gbanki" then if t < .45 or floor(t / .22) % 2 == 0 then an, f = "nadyma", 1 else an, f = "pluje", 0 end
		elseif st == "gwdech" then if t < .3 then an, f = "nadyma", 0 elseif t < 2.6 then an, f = "wdech", floor(t * 10) % 2 elseif t < 3.1 then an, f = "klapie", 0 end
		elseif st == "gpaczki" or st == "ryczy" then an, f = "trzesie", floor(t * 14) % 4
		elseif st == "gnadety" then an, f = "nadety", w.fr or 0
		elseif st == "gbalon" then an, f = "balon", w.fr or 0
		elseif st == "gresztka" then an, f = "resztka", w.fr or 0 end
		return duszek(`Bszlamkrol{an}{r}{f}`, K.gloop, r * 22.5, an, f)
	end
	if st == "idzie" then an, f = st, floor(w.faza) % 8
	elseif st == "ryczy" then an, f = st, floor(czas * 8) % 2
	elseif st == "rwidel" then an, f = "dzga", t < .3 and 0 or t < .58 and 1 or t < .7 and 2 or t < .8 and 3 or t < 1.03 and 1 or t < 1.18 and 2 or t < 1.32 and 3 or t < 2.06 and 4 or t < 2.45 and 5 or 3
	elseif st == "rplaszcz" then if t < .8 then an, f = "owin", min(1, floor(t / .4)) elseif t < 1.25 then an, f = "wir", 0 end
	elseif st == "rser" then an, f = "modli", floor(t * 7) % 2
	elseif st == "rlapka" then an, f = "stuka", t < .3 and 0 or t < .5 and 1 or 1 + floor(t * 8) % 2
	elseif st == "rcel" then an, f = "kolo", floor(t * 5) % 2 * 4
	elseif st == "rjazda" then an, f = "kolo", floor(w.faza) % 8
	elseif st == "rstos" then an, f = "rozkaz", floor(t * 7) % 2
	elseif st == "roglusz" then an, f = "oglusz", floor(t * 6) % 4
	elseif st == "rkrzywy" then an, f = "krzywy", floor(t * 9) % 2
	elseif st == "rowin" then an, f = "owin", floor(t * 20) % 2
	elseif st == "rwieza" then an, f = "wieza", w.fr or floor(t * 7) % 2
	elseif st == "rkapa" then an, f = "kapa", w.fr or 0 end
	return duszek(`Bkrol{an}{r}{f}`, K.krolS, r * 22.5, an, f)
end

-- ---------- sceny pokonania (opis pól: Scenka.luau) ----------
-- Gnaw w panice wkopuje się w posadzkę, ale utyka zadkiem do góry; w końcu wpada, a z dziury wylatuje sam hełm i gaśnie
K.SMIERC.kopacz = { dl = 3.9, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.t = t
	if t < .55 then w.stan = "koglusz" if N.raz("bum") then G.dzwiek("g_szczur", 1.2, .6) G.dzwiek("uderzenie", 1, .8) G.wstrzas(5) end
	elseif t < 1.1 then
		w.stan, w.t = "kwchodzi", t - .55
		if N.raz(floor(t / .16)) then G.dzwiek("grzeb", .8, 1.2) N.pyl(w.x, w.y, 1, 3, N.ZIEM, 7) end
	elseif t < 2.45 then
		w.stan, w.fr, w.rot = "ktylek", 0, 45
		if N.raz("utknal") then G.dzwiek("wbita", 1, .7) G.dzwiek("rozpad", .7, 1) G.wstrzas(5) N.pyl(w.x, w.y, 1.6, 9, N.ZIEM, 7) end
		if N.raz("n" .. floor(t / .4)) then G.dzwiek("g_szczur", .8, 1 + t * .15) N.pyl(w.x, w.y, 1.4, 1, N.ZIEM, 4) end
	else
		if t < 2.62 then w.stan, w.fr = "ktylek", 4 else w.pod, w.stan = true, "stoi" end
		if t > 2.62 and N.raz("wpadl") then
			G.dzwiek("wielkie", .8, .9) G.dzwiek("rozpad", 1, .8) G.wstrzas(8) N.pyl(w.x, w.y, 1.6, 16, N.ZIEM, 9)
			table.insert(G.poc(), { wy = true, typ = "kkask", x = w.x, y = w.y, z = 1, X0 = w.x, Y0 = w.y, X = w.x, Y = w.y, t = 0, dl = 1.9, stoi = true, fr = function(p)
				local e = p.t / .3
				if e < .75 then p.z = .8 + sin(e / .75 * pi) * 5 return floor(e * 18) % 6 end
				p.z = .75 return e < .95 and 6 or e < 1.02 and 7 or e < 1.1 and 6 or 7
			end })
		end
		if t > 3.38 and N.raz("hełm") then G.dzwiek("g_patelnia", .9, 1.1) G.wstrzas(2) N.pyl(w.x, w.y, .8, 8, N.ISK, 4, .8) end
	end
end }
-- Gloop puchnie, a potem schodzi z niego powietrze: lata po sali jak przekłuty balonik i zostaje kałuża ze śmieciami
K.SMIERC.szlamkrol = { dl = 4, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	local sl = w.bt.kol
	w.t = t
	if t < 1.15 then
		w.stan, w.fr, w.rot = "gnadety", min(4, floor(t / .23)), 45
		w.x = w.sx + sin(t * 60) * .06 * t
		if N.raz("n" .. floor(t / .23)) then G.dzwiek("g_babelki", .8, .6 + t * .5) G.wstrzas(1 + t * 2) end
	elseif t < 2.75 then
		local e = (t - 1.15) / 1.6
		if N.raz("pyk") then G.dzwiek("g_pop", 1.4, .7) G.dzwiek("cialo", 1, .6) G.wstrzas(7) N.pyl(w.sx, w.sy, 2, 18, sl, 9, 1.5) end
		local a = e * 15 local r = sin(e * pi) * 4.4
		local x, y = w.sx + cos(a) * r, w.sy + sin(a) * r * .9
		if (x - w.x) ^ 2 + (y - w.y) ^ 2 > .001 then w.rot = G.kat(x - w.x, y - w.y) end
		w.x, w.y, w.z = x, y, max(0, sin(e * pi) * 3.4 + sin(e * 23) * .7)
		w.stan, w.fr = "gbalon", min(7, floor(e * 8))
		if N.raz("p" .. floor(t / .1)) then N.pyl(w.x, w.y, .3, 1, sl, 4, w.z + .6) end
		if N.raz("s" .. floor(t / .3)) then G.dzwiek("g_slina", .9, 1.5 - e * .8) end
	else
		w.stan, w.x, w.y, w.z, w.rot = "gresztka", w.sx, w.sy, 0, 45
		-- oczy mrugają i znikają
		w.fr = t < 3.2 and 0 or t < 3.32 and 1 or t < 3.6 and 0 or t < 3.72 and 1 or 2
		if N.raz("plask") then G.dzwiek("g_plusk", 1.2, .8) G.dzwiek("puszka", .8, .8) G.wstrzas(4) N.pyl(w.sx, w.sy, 1.4, 5, sl, 7) end
		if t > 3.72 and N.raz("koniec") then G.dzwiek("g_pop", .7, 1.6) end
	end
end }
-- Król chwieje się, chowa w płaszczu, a płaszcz opada: to była wieża szczurów! Rozbiegają się, zostaje korona
K.SMIERC.krol = { dl = 4, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.t = t
	if t < .8 then
		w.stan = "rkrzywy" w.x = w.sx + sin(t * 9) * .3
		if N.raz("bum") then G.dzwiek("g_szczur", 1.3, .5) G.wstrzas(6) for _, p in G.poc() do if p.typ == "rstos" and p.dl then p.t = p.dl end end end
	elseif t < 1.35 then
		w.x = w.sx + sin(t * 50) * .07 w.stan = "rowin"
		w.rot += ((45 - w.rot + 180) % 360 - 180) * .15
		if N.raz("owin") then G.dzwiek("szmata", 1.4, .7) end
	elseif t < 2.35 then
		w.stan, w.x, w.rot = "rwieza", w.sx, 45
		w.fr = t < 1.9 and floor(t * 6) % 2 or floor(t * 9) % 2 + 2
		if N.raz("opada") then G.dzwiek("szmata", 1.4, .9) G.dzwiek("g_mysz", 1.2, 1) G.krag(w.x, w.y, 3, .4) N.pyl(w.x, w.y, 2, 12, { PAL.czer, PAL.czerc, PAP }, 6, 3) end
		if N.raz("p" .. floor(t / .25)) then G.dzwiek("g_mysz", .7, .9 + (t * 4 % 1) * .5) end
	else
		w.stan = "rkapa" w.fr = t < 3 and floor(t * 10) % 2 or 0
		if N.raz("runela") then
			G.dzwiek("pada", 1, 1) G.dzwiek("g_szczur", 1.2, 1.4) G.dzwiek("g_kroki", 1, 1.8) G.wstrzas(5) N.pyl(w.x, w.y, 1.6, 7, N.ZIEM, 6)
			for i = 0, 7 do local a = i * pi / 4 + .39 local v = 26 + i % 3 * 5 table.insert(G.poc(), { wy = true, typ = "rszczur", x = w.x + cos(a) * 1.2, y = w.y + sin(a) * 1.2, z = 0, vx = cos(a) * v, vy = sin(a) * v, t = 0, dl = .55, dmg = 0, kto = w }) end
			-- korona podskakuje i zostaje na płaszczu
			table.insert(G.poc(), { wy = true, typ = "rkorona", x = w.x, y = w.y, z = 6, t = 0, dl = 2.4, stoi = true, fr = function(p)
				local e = p.t / .3
				p.z = e < .4 and 6 - 5.2 * (e / .4) ^ 2 or e < .85 and .8 + sin((e - .4) / .45 * pi) * 1.8 or .8
				return e < .85 and floor(e * 16) % 8 or 1
			end })
		end
		if t > 2.75 and N.raz("brzek") then G.dzwiek("rzbizu", 1.2, .9) G.wstrzas(2) end
		if t > 3.2 and N.raz("brzek2") then G.dzwiek("rzbizu", .8, 1.2) N.pyl(w.x, w.y, .8, 4, N.ISK, 4, 1) end
	end
end }
return K
