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
	elseif an == "drap" then -- 0 1 lewa w górę, 2 lewa drapie, 3 prawa w górę, 4 prawa drapie, 5 obie w górę, 6 obie w ziemię
		return ({
			{ tu = -14, lt = -90, lb = 40, pt = 10, pr = -4 }, { tu = -26, lt = -130, lb = 46, pt = 20, pr = -8, gt = 6 }, { tu = 24, lt = -52, lb = -18, pt = 26, pr = 24, gt = -14, s = -.8 },
			{ tu = 28, pt = -130, pb = 46, lt = 20, pr = -6, gt = 6 }, { tu = -24, pt = -52, pb = -18, lt = 26, pr = 24, gt = -14, s = .8 },
			{ lt = -168, pt = -168, lb = 14, pb = 14, pr = -16, gt = 12, bob = 1, z = 1 }, { lt = -62, pt = -62, pr = 38, gt = -26, bob = -1, roz = 1 } })[f + 1]
	elseif an == "kop" then -- stoi tyłem, zgięty wpół, i sypie między nogami
		return ({ { pr = 62, lt = -96, pt = -20, gt = -34, roz = 1.6, bob = -.4, og = 14 }, { pr = 66, lt = -50, pt = -50, gt = -30, roz = 1.6, bob = -.9 }, { pr = 62, lt = -20, pt = -96, gt = -34, roz = 1.6, bob = -.4, og = -14 }, { pr = 58, lt = -46, pt = -60, gt = -30, roz = 1.6, bob = .3 } })[f + 1]
	elseif an == "nurek" then
		return ({ { pr = 26, lt = -70, pt = -70, bob = -1, gt = -8 }, { pr = 24, lt = -166, pt = -166, z = 7, gt = 4, s = .5 }, { pr = 74, lt = -158, pt = -158, z = 7, gt = 0 }, { pr = 106, lt = -166, pt = -166, z = 1, gl = 2 }, { pr = 112, lt = -170, pt = -170, z = -2, gl = 4 } })[f + 1]
	elseif an == "wyskok" then return ({ { lt = -164, pt = -164, gl = 5, gt = -10 }, { lt = -164, pt = -164, gl = 1.6, gt = -14 }, { lt = -150, pt = -150, z = 6, pr = -8, gt = -16, roz = 1.4 }, { lt = -120, pt = -120, lb = 40, pb = 40, pr = 6, bob = -.6, roz = 1.6 } })[f + 1]
	elseif an == "glowka" then return ({ { pr = -18, lt = 30, pt = 30, gt = -30, bob = .8 }, { pr = -24, lt = 44, pt = 44, gt = -36, bob = 1.2 }, { pr = 74, lt = 20, pt = 20, gt = 30, bob = -1.4, roz = 1 }, { pr = 60, lt = 10, pt = 10, gt = 24, bob = -1, roz = 1 } })[f + 1]
	elseif an == "lampa" then return ({ { pt = -140, pb = -16, lt = 10, lb = 26, pr = 4, gt = 6 }, { pt = -150, pb = -20, lt = 14, lb = 30, pr = -8, gt = -6 }, { pt = -60, pb = 50, lt = -40, lb = 50, pr = 14, gt = -2, blask = true, roz = 1 } })[f + 1]
	elseif an == "gwizd" then return { pt = -112, pb = -34, lt = -88, lb = 34, pr = -8 + f * 3, gt = -12 + f * 3, bob = f * .3 }
	elseif an == "oglusz" then return { siad = true, lt = 14 + f % 2 * 4, pt = 10, lb = 26, pb = 26, pr = -6 + (f % 2) * 4, gb = ({ -10, 0, 10, 0 })[f + 1], gt = 8, krzywo = 18, gwiazdy = f, oczy = PAP } end
	return { bob = dysz(f), lt = 4 + dysz(f) * 5, pt = 4 + dysz(f) * 5 }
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
	elseif an == "rzuca" then return ({ { lt = -150, lb = 10, pt = -30, be = -80, pr = -12, tu = 14, gt = 4 }, { lt = -168, lb = 14, pt = -26, be = -80, pr = -16, tu = 20, gt = 6, bob = .6 }, { lt = -58, lb = -6, pt = -20, be = -76, pr = 18, tu = -16, gt = -10, pl = 22 }, { lt = -24, pt = -24, be = -78, pr = 8, tu = -8 } })[f + 1]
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
-- lr, pr = ramiona: { długość, uniesienie w stopniach, kierunek w bok }, sm = pokazać połknięte śmieci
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
	for s = -1, 1, 2 do
		local ex, ey, ez = s * 2.6 + bw * 5, y - le * 5, 4.2 * q + us * 1.2
		if P.oc == "spi" then o:m(ex, ey - .1, ez + .6, 2.6, .5, .7, INK)
		elseif P.oc == "krzyz" then for e = -1, 1, 2 do o:at(ex * .1, (ey - .1) * .1, (ez + 1) * .1, 0, 1, 0, e * 45):m(0, 0, -1.5, .7, .5, 3, INK) end
		else
			o:m(ex, ey, ez, 2, .5, 2.6 * min(1, q + .2), INK) o:m(ex - .4, ey - .2, ez + 1.2 * min(1, q + .2), .9, .3, .9, PAP)
			if P.oc == "zle" then o:at(ex * .1, (ey - .3) * .1, (ez + 2.2) * .1, 0, 1, 0, s * -20):m(0, 0, 0, 3, .6, .9, C) end
		end
		o:m(s * 3.4 * w + bw * 7, -2.6 * w - le * 7, 8.1 * q, 1.4, 1.4, .5, J)
		if P.pol then o:m(s * 4.8 * w, y + .6 - le * 3, 1.6 * q, 3.6, 3.4, 3.4 * q, J) end
	end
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
	elseif an == "lewa" or an == "prawa" or an == "obie" then
		-- 0 ramię w górę, 1 wyżej, 2 trzask o ziemię, 3 leży, 4 wraca
		local r = ({ { 8, 64, 0 }, { 11, 82, 0 }, { 19, -2, 0 }, { 19, -4, 0 }, { 9, 20, 0 } })[f + 1]
		local P = { q = ({ 1.08, 1.16, .84, .9, .98 })[f + 1], le = ({ -.05, -.1, .14, .1, 0 })[f + 1], us = f > 1 and f < 4 and .4 or 0, oc = "zle" }
		if an ~= "prawa" then P.lr = { r[1], r[2], an == "obie" and -16 or 10 } P.bw = an == "lewa" and (f < 2 and -.08 or .05) or 0 end
		if an ~= "lewa" then P.pr = { r[1], r[2], an == "obie" and 16 or -10 } P.bw = an == "prawa" and (f < 2 and .08 or -.05) or P.bw end
		return P
	elseif an == "kuca" then return { q = ({ .74, .58, .5, .54 })[f + 1], oc = "zle" }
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
	return R.duszek(glut(rot, pozaS(an, f)), { prog = 1.5, hatch = true })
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
-- co wypluwa Gloop: opona toczy się w swoją stronę; f = kierunek (8) * 2 + obrót
function P_.gopona(f) local o = R.model(f // 2 * 45, 1.5) local e = o:at(0, 0, .56) kolo(e, 0, 0, 5.6, 4.4, f % 2 * 22, PAL.latarnia, PAL.mrokj) for q = -1, 1, 2 do e:m(q * 2.3, 0, -2, .4, 4, 4, PAL.olej) e:m(q * 2.5, 0, -1, .4, 2, 2, PAL.szlamj) end o:m(0, 1, 10.6, 3.6, 4, 1.2, PAL.szlam) return R.duszek(o, { prog = .6 }) end
function P_.gbanka(f) local o = R.model(f * 45, 1.25 + (f % 4 == 1 and .08 or 0)) for _, q in { { 8, 5 }, { 5, 8 }, { 7, 7 } } do o:m(0, 0, 4 - q[2] / 2, q[1], q[1], q[2], PAL.szlamj) end o:at(0, 0, 0, -f * 45):m(1.2, -4.2, 5, 2.2, .5, 1.6, PAP) o:m(0, 0, -.6, 3, 3, .8, PAL.szlam) return R.duszek(o, { prog = .8 }) end
-- pułapka na myszy z serem (na kota też działa); u gości klatka zależy od czasu, więc każda wygląda tak samo
function P_.rpulapka() local o = R.model(20, 1.4) o:m(0, 0, 0, 8.4, 11, 1.2, PAL.skoraj) o:m(0, .6, 1.2, 7, 1, .9, PAL.stal) for q = -1, 1, 2 do o:m(q * 3.1, 3, 1.2, .8, 5, .8, PAL.stal) end o:m(0, 5.2, 1.2, 7, .9, .9, PAL.stal) o:m(0, -3, 1.2, 3.4, 3, 2.4, PAL.korona) o:m(.6, -4.6, 1.9, 1, .4, 1, PAL.zlotoc) o:m(0, -5.4, .3, 8.6, .5, .6, PAL.czer) return R.duszek(o, { prog = .5 }) end
function P_.rkorona(f) local o = R.model(f * 45, 2.6) local c = o:at(0, 0, 0, 0, 1, f < 8 and f % 2 * 16 - 8 or 0) c:m(0, 0, 0, 6.6, 5.6, 1.8, PAL.korona) c:m(0, -2.9, .4, 1.5, .5, 1.1, PAL.czer) for q = -1, 1 do c:m(q * 2.5, -2.1, 1.7, 1.4, 1.2, q == 0 and 2.8 or 2, PAL.korona) c:m(q * 2.5, 2, 1.7, 1.4, 1.2, 2, PAL.korona) end return R.duszek(o, { prog = .6 }) end
-- klatki, które zależą od kierunku lotu: każdy gracz liczy je u siebie
local function kier8(p) return floor((math.deg(math.atan2(p.vy, p.vx)) + 90) % 360 / 45 + .5) % 8 end
K.KL.kwozek = function(p) return kier8(p) * 2 + floor(p.t * 12) % 2 end
K.KL.gopona = K.KL.kwozek
K.KL.rszczur = function(p) return kier8(p) * 4 + floor(p.t * 16 + p.x) % 4 end
K.KL.rpulapka = function() return 0 end

-- ---------- wspólny mózg bossów miasta ----------
-- op: A[stan](w, dt, dx, dy, d, fa, q) prowadzi atak (q = pamięć tego jednego ataku), LI = lista ataków { stan, od, do, faza } (od..do = odległość kotka), blisko = podstawowy atak, zas = z ilu klocków, st = progi życia, v = szybkość,
-- idz = własny sposób chodzenia, co = co robi przy zmianie fazy
function K.zacznij(w, s) w.stan, w.t, w.q = s, 0, { s = s } end
-- trudność w jednym miejscu: o ile mocniej bije i jak długo odpoczywa między atakami
local BIJE, ODP = { kopacz = 1.4, szlamkrol = 1.6, krol = 1.4 }, { kopacz = .75, szlamkrol = .6, krol = .8, brutus = .75 }
function K.koniec(w, ile) w.stan, w.t, w.q, w.odp = "stoi", 0, nil, (ile or .8) * (ODP[w.typ] or 1) end
function K.mozg(N, op)
	local G, zacznij = N.G, K.zacznij
	return function(w, dt, dx, dy, d, gon)
		w.t += dt
		if op.zawsze then op.zawsze(w, dt) end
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
		local r = N.obrot(w, G.kat(dx, dy), 250 * dt)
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
-- gdzie kotek będzie za s sekund, ale nigdy za ścianą: inaczej skok w to miejsce wyniósłby bossa poza salę
function K.przed(G, kot, s)
	local l = sqrt(kot.vx * kot.vx + kot.vy * kot.vy)
	if l < .1 then return kot.x, kot.y end
	local u, v = kot.vx / l, kot.vy / l
	local n = min(l * s, K.brzeg(G, kot.x, kot.y, u, v, l * s))
	return kot.x + u * n, kot.y + v * n
end

function K.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, los, sypnij, poc, ZIEM = N.obrot, N.los, N.sypnij, N.poc, N.ZIEM
	local function sila(w, a, b) return N.sila(w, a, b) * (BIJE[w.typ] or 1) end
	local zacznij, koniec = K.zacznij, K.koniec
	local function brzeg(x, y, u, v, ile) return K.brzeg(G, x, y, u, v, ile) end
	-- coś leci łukiem i spada w zaznaczone koło
	local function lob(w, typ, x, y, z, dl, ro, a, b, f) table.insert(poc, { typ = typ, x = w.x, y = w.y, z = z, X0 = w.x, Y0 = w.y, X = x, Y = y, t = 0, dl = dl }) Be.strefa(x, y, ro, dl, sila(w, a, b), w, f) end
	-- pas przez całą salę: przechodzi przez x, y w stronę u, v; oddaje początek i długość
	local function tor(x, y, u, v) local a, b = brzeg(x, y, -u, -v, 30), brzeg(x, y, u, v, 30) return x - u * a, y - v * a, a + b end

	-- ---------- GNAW ----------
	local A = {}
	-- drapie jak przy kopaniu: lewa, prawa, chwila wahania i obie naraz
	local DR = { { .05, -20, 38, 4.2, .5, 17, 22 }, { .5, 20, 38, 4.2, .5, 17, 22 }, { 1.15, 0, 34, 5.2, .65, 25, 31 } }
	function A.kdrap(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local e = DR[q.n + 1]
		if e and w.t >= e[1] then
			q.n += 1 q.ud = w.t + e[5] w.rot = G.kat(dx, dy)
			Be.stozek(w.x, w.y, w.rot + e[2], e[3], e[4], e[5], sila(w, e[6], e[7]), w, function() local x, y = G.kier(w.rot + e[2]) sypnij(w.x + x * 2.6, w.y + y * 2.6, 1.4, 8, ZIEM, 5) G.dzwiek("grzeb", .5, 1.3) G.dzwiek("uderzenie", e[6] > 20 and .9 or .5, e[6] > 20 and .8 or 1.3) if e[6] > 20 then G.wstrzas(3.5) end end)
		end
		if q.ud and w.t > q.ud and w.t < q.ud + .1 and d > 2.2 then local x, y = G.kier(w.rot) G.rusz(w, x * 11 * dt, y * 11 * dt) end
		if w.t > 2.25 then koniec(w, .8 - fa * .1) end
	end
	-- znika pod ziemią, jedzie za kotkiem jako kopczyk i wyskakuje mu pod łapami
	function A.kwchodzi(w, dt)
		if w.t > .3 and g:NextNumber() < dt * 40 then sypnij(w.x, w.y, 1.2, 1, ZIEM) end
		if w.t > .62 then w.pod, w.gl = true, 1 zacznij(w, "kpod") w.q.razy = w.fazaB or 1 w.q.ile = los(1.2, 1.7) end
	end
	function A.kpod(w, dt, dx, dy, d, fa, q)
		w.pod, w.gl = true, 1
		q.ile = q.ile or 1.4
		if not q.x then N.idz(w, dx, dy, 8, dt) if g:NextNumber() < dt * 24 then G.kostka(w.x, w.y, .1, ZIEM[g:NextInteger(1, 3)], 3) end end
		if w.t > q.ile and not q.x then
			q.x, q.y = w.x, w.y
			Be.strefa(w.x, w.y, 3, .75, sila(w, 28, 35), w, function(X, Y) sypnij(X, Y, 2.4, 26, ZIEM, 8) G.wstrzas(6) G.dzwiek("wielkie", .9) G.dzwiek("rozpad", .6, .9) end)
		end
		if q.x and w.t > q.ile + .75 then
			-- osłabiony kopie kilka razy z rzędu, zanim wyjdzie
			if (q.razy or 1) > 1 then local r = q.razy - 1 zacznij(w, "kpod") w.q.razy, w.q.ile = r, .7 return end
			w.pod, w.gl = nil, nil zacznij(w, "kwychodzi")
			if fa > 1 then -- grudy lecą na boki
				for i = 1, 6 do local a = i * pi / 3 + los(0, 1) local x, y = w.x + cos(a) * 5, w.y + sin(a) * 5 if not G.zajete(x, y) then lob(w, "kgruda", x, y, 1, .8, 1.3, 12, 16, function(X, Y) sypnij(X, Y, 1, 7, ZIEM) G.dzwiek("uderzenie", .35, 1.4) end) end end
			end
		end
	end
	function A.kwychodzi(w) if w.t > 1.25 then koniec(w, .4) end end
	-- staje tyłem i sypie ziemią między nogami jak pies
	function A.kkopie(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(-dx, -dy), (w.t < .4 and 600 or 90) * dt)
		q.n = q.n or 0
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .5 + q.n * .24 then
			q.n += 1
			local a, r = los(0, 2 * pi), q.n % 2 == 1 and .3 or los(1.6, 3.4)
			local x, y = kot.x + kot.vx * .35 + cos(a) * r, kot.y + kot.vy * .35 + sin(a) * r
			lob(w, "kgruda", x, y, 1, .95, 1.6, 14, 18, function(X, Y) sypnij(X, Y, 1.2, 9, ZIEM) G.dzwiek("uderzenie", .5, 1.2) G.wstrzas(1.5) end)
			G.dzwiek("grzeb", .45, 1.4) sypnij(w.x, w.y, .8, 4, ZIEM, 5)
		end
		if w.t > .5 + ile * .24 + .5 then koniec(w, .8) end
	end
	-- tunel na wprost: posadzka pęka po linii, a on wali hełmem w mur na jej końcu
	function A.ktunel(w, dt, dx, dy, d, fa, q)
		if w.t < .45 then obrot(w, G.kat(dx, dy), 500 * dt)
		elseif not q.u then
			q.u, q.v = G.kier(w.rot) q.l = max(3, brzeg(w.x, w.y, q.u, q.v, 17)) q.x, q.y = w.x, w.y
			Be.pas(w.x, w.y, w.rot, q.l, 1.3, 1, 0, w)
			for i = 1, floor(q.l / 1.8) do
				Be.strefa(w.x + q.u * i * 1.8, w.y + q.v * i * 1.8, 1.5, 1 + i * .09, sila(w, 21, 27), w, function(X, Y) sypnij(X, Y, 1, 8, ZIEM, 7) G.wstrzas(2) if i % 2 == 1 then G.dzwiek("rozpad", .4, 1.2) end end)
			end
		end
		if w.t > 1.35 then w.pod, w.gl = true, 1 end
		if w.t > 1.45 and q.u then
			local e = min(1, (w.t - 1.45) / (q.l / 1.8 * .09))
			w.x, w.y = q.x + q.u * (q.l - 1) * e, q.y + q.v * (q.l - 1) * e
			if e >= 1 then
				w.pod, w.gl = nil, nil w.x, w.y = G.wolne(w.x, w.y) w.rot = G.kat(-q.u, -q.v)
				if q.l < 16.5 then G.wstrzas(6) G.dzwiek("wielkie", .8) G.dzwiek("g_patelnia", 1, .7) sypnij(w.x, w.y, 1.6, 18, { PAL.kmur, PAL.kmurj, PAL.zloto }, 7) zacznij(w, "koglusz") else zacznij(w, "kwychodzi") end
			end
		end
	end
	function A.koglusz(w) if w.t > 1.9 then koniec(w, .3) end end
	-- wali hełmem w posadzkę, aż z sufitu lecą cegły
	function A.kstrop(w, dt, dx, dy, d, fa, q)
		if w.t < .4 then obrot(w, G.kat(dx, dy), 300 * dt) end
		q.n, q.b = q.n or 0, q.b or 0
		if q.b < 3 and w.t > .5 + q.b * .6 then q.b += 1 G.wstrzas(5) G.dzwiek("g_patelnia", 1.1, .6) G.dzwiek("uderzenie", .7, .7) local x, y = G.kier(w.rot) sypnij(w.x + x * 1.8, w.y + y * 1.8, .8, 8, ZIEM, 6) end
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .6 + q.n * .26 then
			q.n += 1
			local a, r = los(0, 2 * pi), q.n % 3 == 1 and .2 or los(2, 6.5)
			local X, Y = K.przed(G, kot, .4)
			local x, y = G.wolne(X + cos(a) * r, Y + sin(a) * r)
			table.insert(poc, { typ = "kcegla", x = x, y = y, z = 13, X0 = x, Y0 = y, X = x, Y = y, t = 0, dl = 1.2, spad = 13 })
			Be.strefa(x, y, 1.8, 1.2, sila(w, 20, 26), w, function(X, Y) sypnij(X, Y, 1.4, 12, { PAL.kmur, PAL.kmurj, PAL.kmurc }, 6) G.dzwiek("rozpad", .5, 1.1) G.wstrzas(2.5) end)
		end
		if w.t > .6 + ile * .26 + .7 then koniec(w, .8) end
	end
	-- lampa z hełmu: oślepia prosto przed sobą
	function A.klampa(w, dt, dx, dy, d, fa, q)
		if w.t < .55 then obrot(w, G.kat(dx, dy), 360 * dt)
		elseif not q.x then q.x = true Be.stozek(w.x, w.y, w.rot, 24, 10.5, .75, sila(w, 12, 15), w, function() local x, y = G.kier(w.rot) for i = 2, 9 do sypnij(w.x + x * i, w.y + y * i, i * .3, 3, { PAL.blyskj, PAP, PAL.zloto }, 4) end G.dzwiek("grom", .5, 1.8) G.dzwiek("wezel", 1, 1.6) end, { od = 1.4, ef = "oglusz" }) end
		if w.t > 1.75 then if fa > 1 and d < 6 then zacznij(w, "kdrap") else koniec(w, .7) end end
	end
	-- gwiżdże na wagoniki: przelatują przez całą salę po zaznaczonych torach
	function A.kwozek(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(dx, dy), 200 * dt)
		q.n, q.l = q.n or 0, q.l or {}
		if q.n < fa and w.t > .4 + q.n * .7 then
			q.n += 1 q.a = q.a and (q.a + 90) % 360 or g:NextInteger(0, 7) * 45
			local u, v = G.kier(q.a)
			local x, y, l = tor(kot.x, kot.y, u, v)
			Be.pas(x, y, q.a, l, 1.35, 1.1, 0, w) table.insert(q.l, { w.t + 1.1, x, y, u, v, l }) G.dzwiek("g_zebatka", .8, 1.2)
		end
		for i = #q.l, 1, -1 do
			local e = q.l[i]
			if w.t >= e[1] then
				table.remove(q.l, i) G.dzwiek("g_turla", 1.1, .8)
				table.insert(poc, { typ = "kwozek", x = e[2] + e[4], y = e[3] + e[5], z = 0, vx = e[4] * 16, vy = e[5] * 16, t = 0, dl = max(.1, (e[6] - 1.6) / 16), r = 1.4, dmg = sila(w, 24, 30), kto = w, po = function(X, Y) sypnij(X, Y, 1.2, 16, { PAL.stal, PAL.zloto, PAL.skala, PAL.latarnia }, 7) G.dzwiek("rozpad", .8, .9) G.dzwiek("rzmetal", .8, .7) G.wstrzas(4) end })
			end
		end
		if w.t > .4 + fa * .7 + 1.5 then koniec(w, .7) end
	end
	function A.ryczy(w, dt, dx, dy, d, fa, q)
		if not q.r then q.r = true G.dzwiek("wielkie", .8, .8) G.wstrzas(5) G.krag(w.x, w.y, 4, .5) end
		if w.t > .6 and not q.w then q.w = true if N.dzieci(w) < 3 then N.przywolaj(w, fa, "szczur") end end
		if w.t > 1.2 then koniec(w, .3) end
	end
	K.RU.kopacz = K.mozg(N, { A = A, st = { .66, .33 }, blisko = "kdrap", zas = 4, v = 4, LI = { { "kwchodzi", 0, 40 }, { "kkopie", 3.5, 40 }, { "ktunel", 0, 40 }, { "kstrop", 0, 40 }, { "klampa", 2.5, 9 }, { "kwozek", 0, 40, 2 } } })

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
		obrot(w, G.kat(dx, dy), 300 * dt)
		local e = math.clamp((w.t - .2) / .52, 0, 1)
		w.x, w.y, w.z = q.x0 + (q.x - q.x0) * e, q.y0 + (q.y - q.y0) * e, sin(e * pi) * 1.9
		if w.t > .72 then w.z = 0 local o = w.odp or 0 koniec(w, max(0, o - .9)) w.stan = "gplask" end
	end
	function S.gplask(w) if w.t > .24 then w.stan, w.t, w.q = "stoi", 0, nil end end
	-- ramię z galarety trzaska o posadzkę: lewe, prawe, a na koniec oba
	function S.gklap(w, dt, dx, dy, d, fa, q)
		q.n, q.od = q.n or 0, q.od or 0
		local t = w.t - q.od
		if t < .22 then obrot(w, G.kat(dx, dy), 500 * dt)
		elseif not q.x then
			q.x = true local dwa = q.n == 1 + fa
			local function trzask(X, Y) local x, y = G.kier(w.rot) for i = 2, 6 do sypnij(w.x + x * i, w.y + y * i, .7, 3, SLUZ, 4) end G.dzwiek("g_plusk", .6, 1.1) G.dzwiek("uderzenie", .7, dwa and .7 or 1) G.wstrzas(dwa and 4 or 2) end
			if dwa then Be.stozek(w.x, w.y, w.rot, 34, 7, .75, sila(w, 27, 33), w, trzask, { od = 1.4 }) else Be.pas(w.x, w.y, w.rot, 7.2, 1.15, .5, sila(w, 19, 24), w, trzask, { od = 1.4 }) end
		end
		local dwa = q.n == 1 + fa
		if t > (dwa and 1.5 or 1) then if dwa then koniec(w, .8) else q.n += 1 q.od = w.t q.x = nil zacznij(w, q.n == 1 + fa and "gobie" or q.n % 2 == 1 and "gklapp" or "gklap") w.q.n = q.n end end
	end
	S.gklapp, S.gobie = S.gklap, S.gklap
	-- wielki skok pod sufit: cień goni kotka, a potem spada placek
	function S.gwielki(w, dt, dx, dy, d, fa, q)
		if w.t < .55 then obrot(w, G.kat(dx, dy), 300 * dt)
		elseif w.t < 1.95 then
			if not q.g then q.g = true G.dzwiek("zryw", 1, .5) sypnij(w.x, w.y, 2, 14, SLUZ, 6) G.wstrzas(3) end
			w.z = min(17, (w.t - .55) * 44)
			if w.t > .8 and w.t < 1.55 and d > .5 then local v = min(9, d * 4) G.rusz(w, dx / d * v * dt, dy / d * v * dt) end
			if not q.x and w.t > 1.55 then q.x = true Be.strefa(w.x, w.y, 3.7, .85, sila(w, 31, 38), w) end
		elseif w.t < 2.4 then local e = math.clamp((w.t - 2.05) / .35, 0, 1) w.z = 17 * (1 - e * e)
		else
			w.z = 0 G.wstrzas(9) G.dzwiek("wielkie", 1, .7) G.dzwiek("g_plusk", 1.2, .6) sypnij(w.x, w.y, 2.8, 34, SLUZ, 9) Be.kaluza(w.x, w.y, 2.6, 4)
			local ile = fa > 1 and 7 or 5 local a0 = los(0, 6)
			for i = 1, ile do local a = a0 + i / ile * 2 * pi local r = 5.4 + i % 2 * 1.4 local x, y = w.x + cos(a) * r, w.y + sin(a) * r if not G.zajete(x, y) then kleks(w, x, y, .85, 1.5, 13, 17, 4) end end
			zacznij(w, "gplacek")
		end
	end
	function S.gplacek(w) if w.t > 2 then koniec(w, .3) end end -- rozlany jak naleśnik: chwila na bicie
	-- pluje kleksami jeden za drugim
	function S.gpluj(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(dx, dy), 200 * dt)
		q.n = q.n or 0
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .6 + q.n * .24 then
			q.n += 1 local r = q.n % 2 == 1 and 0 or 2.4 local a = los(0, 2 * pi)
			kleks(w, kot.x + kot.vx * .4 + cos(a) * r, kot.y + kot.vy * .4 + sin(a) * r, .95, 1.6, 15, 19, 5) G.dzwiek("g_slina", .8, .9)
		end
		if w.t > .6 + ile * .24 + .6 then koniec(w, .8) end
	end
	-- wciąga wszystko do paszczy i kłapie: uciec albo zajść z boku
	function S.gwdech(w, dt, dx, dy, d, fa, q)
		if w.t < .5 then obrot(w, G.kat(dx, dy), 400 * dt)
		elseif not q.x then
			q.x = true Be.ciag(w.x, w.y, 14, 4 + fa * .5, 2, w)
			Be.stozek(w.x, w.y, w.rot, 40, 5.4, 2.1, sila(w, 27, 33), w, function() G.dzwiek("g_aligator", 1, .6) G.dzwiek("uderzenie", .9, .7) G.wstrzas(5) sypnij(w.x, w.y, 3, 14, SLUZ, 6) end, { ef = "lep" })
		end
		if w.t > .5 and w.t < 2.5 and g:NextNumber() < dt * 26 then local a = w.rot + los(-50, 50) local x, y = G.kier(a) local r = los(3, 9) G.kostka(w.x + x * r, w.y + y * r, los(.3, 1.6), SLUZ[g:NextInteger(1, 3)], 2) end
		if w.t > 3.3 then koniec(w, .8) end
	end
	-- wypluwa połknięte opony: trzy tory, potem dwa pomiędzy nimi
	function S.gwypluj(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local f = w.t - q.n * 1.35
		if q.n > fa then if f > .5 then koniec(w, .8) end return end
		if f < .3 then obrot(w, G.kat(dx, dy), 400 * dt)
		elseif not q.x then
			q.x = q.n % 2 == 0 and { -30, 0, 30 } or { -15, 15 } q.r = w.rot
			for _, a in q.x do local u, v = G.kier(w.rot + a) Be.pas(w.x, w.y, w.rot + a, max(3, brzeg(w.x, w.y, u, v, 18)), 1.05, .75, 0, w, nil, { od = 1.6 }) end
		elseif f > 1.05 then
			for _, a in q.x do local u, v = G.kier(q.r + a) table.insert(poc, { typ = "gopona", x = w.x + u * 2.2, y = w.y + v * 2.2, z = 0, vx = u * 13, vy = v * 13, t = 0, dl = 1.7, r = 1.1, dmg = sila(w, 18, 23), kto = w, po = function(X, Y) sypnij(X, Y, .8, 8, { PAL.latarnia, PAL.mrokj, PAL.szlam }, 6) G.dzwiek("uderzenie", .5, 1.2) end }) end
			G.dzwiek("g_brzuch", 1.2, 1.2) G.dzwiek("rzut", 1, .6) q.x = nil q.n += 1
		end
	end
	-- trujące bańki: płyną powoli za kotkiem i pękają
	function S.gbanki(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(dx, dy), 160 * dt)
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
		if w.t > 1 then w.ost = nil zacznij(w, "gwielki") end
	end
	K.RU.szlamkrol = K.mozg(N, { A = S, st = { .5 }, blisko = "gklap", zas = 5, v = 4, idz = function(w, dt, dx, dy, d) if d > 3.4 then zacznij(w, "ghop") else w.stan = "stoi" end end,
		LI = { { "gwielki", 0, 40 }, { "gpluj", 3, 40 }, { "gwdech", 0, 10 }, { "gwypluj", 3, 40 }, { "gbanki", 0, 40 }, { "gpaczki", 0, 40, 1, function(w) return N.dzieci(w) < 3 end } } })

	-- ---------- KRÓL SZCZURÓW ----------
	local C = {}
	local SER = { PAL.korona, PAL.zlotoc, PAP }
	-- widelcem jak włócznią: raz, dwa... i dopiero po chwili długi wypad
	local WI = { { .1, 6.4, .5, 22, 28 }, { .6, 6.4, .45, 22, 28 }, { 1.35, 9, .75, 31, 38 } }
	function C.rwidel(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local e = WI[q.n + 1]
		if e and w.t < e[1] then obrot(w, G.kat(dx, dy), 420 * dt)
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
		elseif w.t >= 1.25 then w.z = 0 obrot(w, G.kat(dx, dy), 600 * dt) end
		if w.t > 1.6 then koniec(w, .4) end
	end
	-- serowe bomby lecą łukiem w miejsca, przy których zaraz będzie kotek
	function C.ser(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(dx, dy), 200 * dt)
		q.n = q.n or 0
		local ile = 3 + fa * 2
		if q.n < ile and w.t > .45 + q.n * .24 then
			q.n += 1
			local a, r = los(0, 2 * pi), q.n % 3 == 1 and .4 or los(1.5, 5)
			lob(w, "ser", kot.x + kot.vx * .4 + cos(a) * r, kot.y + kot.vy * .4 + sin(a) * r, 4.5, 1, 2.1, 25, 31, function(x, y) sypnij(x, y, 1.4, 12, SER) G.dzwiek("uderzenie", .6, 1.2) G.wstrzas(2.5) end)
			G.dzwiek("zryw", .5, .8)
		end
		if w.t > .45 + ile * .24 + .6 then koniec(w, .7) end
	end
	-- wskakuje na krąg sera i jedzie nim przez salę; na murze krąg pęka i zostaje mu na głowie
	function C.rcel(w, dt, dx, dy, d, fa, q)
		if w.t < .5 then obrot(w, G.kat(dx, dy), 460 * dt)
		elseif not q.x then q.x = true w.jazdy = w.jazdy or fa local u, v = G.kier(w.rot) q.l = max(3, brzeg(w.x, w.y, u, v, 26)) Be.pas(w.x, w.y, w.rot, q.l, 1.8, .6, 0, w) end
		if w.t > 1.05 then local l = q.l or 12 zacznij(w, "rjazda") w.q.u, w.q.v = G.kier(w.rot) w.q.l = l G.dzwiek("g_turla", 1.2, .7) end
	end
	function C.rjazda(w, dt, dx, dy, d, fa, q)
		if not q.u then q.u, q.v = G.kier(w.rot) q.l = 12 end
		local x, y = w.x, w.y
		G.rusz(w, q.u * 17 * dt, q.v * 17 * dt) w.faza += dt * 26
		if g:NextNumber() < dt * 26 then G.kostka(w.x, w.y, .1, SER[g:NextInteger(1, 3)], 4) end
		if not q.tr and d < w.r + 1 then q.tr = true G.boli(sila(w, 32, 39), q.u, q.v, 18, w) end
		local mur = abs(w.x - x) + abs(w.y - y) < 17 * dt * .4
		if mur or w.t > q.l / 17 + .25 then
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
	-- na jego rozkaz przez salę przebiega królewska horda: trzy tory, potem te pomiędzy nimi
	function C.rbieg(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(dx, dy), 200 * dt)
		if not q.l then
			q.l, q.a = {}, g:NextInteger(0, 3) * 90 q.x, q.y, q.n = kot.x, kot.y, 0
		end
		if q.n < (fa > 1 and 2 or 1) + (fa > 2 and 1 or 0) and w.t > .5 + q.n * 1.25 then
			local u, v = G.kier(q.a)
			if q.n > 0 then q.x, q.y = kot.x, kot.y end
			for i = -2, 2 do if (i + q.n) % 2 == 0 then
				local cx, cy = q.x - v * i * 2.7, q.y + u * i * 2.7
				if not G.zajete(cx, cy) then local x, y, l = tor(cx, cy, u, v) if l > 5 then Be.pas(x, y, q.a, l, .95, .95, 0, w) for k = 0, 2 do table.insert(q.l, { w.t + .95 + k * .2, x, y, u, v, l }) end end end
			end end
			q.n += 1 G.dzwiek("g_szczur", 1, 1.2) G.dzwiek("g_kroki", .7, 1.6)
		end
		for i = #q.l, 1, -1 do
			local e = q.l[i]
			if w.t >= e[1] then table.remove(q.l, i) table.insert(poc, { typ = "rszczur", x = e[2] + e[4] * .6, y = e[3] + e[5] * .6, z = 0, vx = e[4] * 13, vy = e[5] * 13, t = 0, dl = max(.1, (e[6] - 1) / 13), r = .85, dmg = sila(w, 16, 20), kto = w }) end
		end
		if q.n > 0 and #q.l == 0 and w.t > .5 + q.n * 1.25 then koniec(w, .7) end
	end
	-- rozrzuca pułapki na myszy: leżą i czekają, aż kotek w którąś wejdzie
	function C.rpulapki(w, dt, dx, dy, d, fa, q)
		obrot(w, G.kat(dx, dy), 200 * dt)
		q.n = q.n or 0
		local ile = 3 + fa
		if q.n < ile and w.t > .45 + q.n * .22 then
			q.n += 1 w.pul = w.pul or {}
			local a, r = q.n / ile * 2 * pi + los(-.4, .4), los(2.6, 5)
			local x, y = G.wolne(kot.x + cos(a) * r, kot.y + sin(a) * r)
			table.insert(poc, { typ = "rpulapka", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = x, Y = y, t = 0, dl = .8, po = function(X, Y) local p = { typ = "rpulapka", x = X, y = Y, z = 0, t = 0, dl = 8, stoi = true, kto = w } table.insert(poc, p) table.insert(w.pul, p) G.dzwiek("rzdeska", .5, 1.4) end })
			G.dzwiek("rzut", .6, 1.1)
		end
		if w.t > .45 + ile * .22 + .5 then koniec(w, .5) end
	end
	local function pulapki(w)
		if not w.pul then return end
		for i = #w.pul, 1, -1 do
			local p = w.pul[i]
			if p.t >= p.dl then table.remove(w.pul, i)
			elseif p.t > .3 and kot.hp > 0 and kot.zz < .4 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < 1.7 then
				-- klik! jest jeszcze chwila, żeby się wyturlać
				p.t, p.dl = 0, .4 table.remove(w.pul, i) G.dzwiek("wezel", 1, 1.6)
				Be.strefa(p.x, p.y, 1.6, .4, sila(w, 18, 23), w, function(X, Y) sypnij(X, Y, .8, 9, { PAL.skoraj, PAL.stal, PAL.korona }, 6) G.dzwiek("rzdeska", 1, .9) G.dzwiek("bron", .7, 1.3) end, nil, "korzen")
			end
		end
	end
	function C.ryczy(w, dt, dx, dy, d, fa, q)
		if not q.r then q.r = true w.jazdy = nil G.dzwiek("wielkie", 1, .6) G.wstrzas(6) G.krag(w.x, w.y, 5, .6) end
		if w.t > .7 and not q.w then q.w = true local n = fa == 2 and 3 or 4 N.przywolaj(w, n, "szczur") N.przywolaj(w, n > 3 and 2 or 1, n > 3 and "osilek" or "proca") end
		if w.t > 1.3 then w.ost = "rbieg" zacznij(w, "rbieg") end
	end
	K.RU.krol = K.mozg(N, { A = C, st = { .66, .33 }, blisko = "rwidel", zas = 5.4, v = 3.4, zawsze = pulapki,
		LI = { { "ser", 3, 40 }, { "rcel", 3, 40 }, { "rbieg", 0, 40 }, { "rpulapki", 0, 40 }, { "rplaszcz", 0, 4.6 } } })
end

-- ---------- który obrazek ----------
function K.rysuj(w, duszek, czas, r)
	local ty, st, t = w.typ, w.stan, w.t
	local an, f = "stoi", floor(czas * 4 + w.faza) % 4
	if ty == "kopacz" then
		if w.pod then local k = floor(czas * 9) % 4 return duszek("Bk" .. k, K.kopiec, k) end
		if st == "idzie" then an, f = st, floor(w.faza) % 8
		elseif st == "ryczy" then an, f = st, floor(czas * 8) % 2
		elseif st == "kdrap" then an, f = "drap", t < .2 and 0 or t < .55 and 1 or t < .74 and 2 or t < 1 and 3 or t < 1.22 and 4 or t < 1.8 and 5 or 6
		elseif st == "kwchodzi" then an, f = "nurek", min(4, floor(t / .125))
		elseif st == "ktunel" then an, f = "nurek", t < .85 and 0 or min(4, 1 + floor((t - .85) / .125))
		elseif st == "wychodzi" or st == "kwychodzi" then an, f = "wyskok", t < .06 and 0 or t < .12 and 1 or t < .34 and 2 or 3 if t > .8 then an, f = "stoi", 0 end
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
		elseif st == "gklap" or st == "gklapp" then an, f = st == "gklap" and "lewa" or "prawa", t < .2 and 0 or t < .72 and 1 or t < .82 and 2 or t < .92 and 3 or 4
		elseif st == "gobie" then an, f = "obie", t < .25 and 0 or t < .97 and 1 or t < 1.1 and 2 or t < 1.3 and 3 or 4
		elseif st == "gwielki" then if t < .55 then an, f = "kuca", min(3, floor(t / .14)) else an, f = "leci", t < 2 and 0 or 1 end
		elseif st == "gplacek" then an, f = "placek", floor(t * 6) % 4 if t > 1.8 then an, f = "plask", 1 end
		elseif st == "gpluj" then if t < .5 then an, f = "nadyma", min(2, floor(t / .16)) else an, f = "pluje", 0 end
		elseif st == "gbanki" then if t < .45 or floor(t / .22) % 2 == 0 then an, f = "nadyma", 1 else an, f = "pluje", 0 end
		elseif st == "gwdech" then if t < .3 then an, f = "nadyma", 0 elseif t < 2.6 then an, f = "wdech", floor(t * 10) % 2 elseif t < 3.1 then an, f = "klapie", 0 end
		elseif st == "gwypluj" then local e = t % 1.35 if e < 1 then an, f = "nadyma", min(2, floor(e / .3)) else an, f = "pluje", 0 end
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
	elseif st == "ser" then local e = (t - .45) % .24 / .24 an, f = "rzuca", t < .2 and 0 or t < .45 and 1 or e < .5 and 2 or 1
	elseif st == "rpulapki" then local e = (t - .45) % .22 / .22 an, f = "rzuca", t < .2 and 0 or t < .45 and 1 or e < .5 and 2 or 3
	elseif st == "rcel" then an, f = "kolo", floor(t * 5) % 2 * 4
	elseif st == "rjazda" then an, f = "kolo", floor(w.faza) % 8
	elseif st == "rbieg" then an, f = "rozkaz", floor(t * 7) % 2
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
		if N.raz("bum") then G.dzwiek("g_szczur", 1.3, .5) G.wstrzas(6) for _, p in G.poc() do if p.typ == "rpulapka" and p.dl then p.t = p.dl end end end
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
