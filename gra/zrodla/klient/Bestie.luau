--!native
--!optimize 2
-- Bestie z kanałów: szczury, szlamy, gniazda, minibossowie i Król Szczurów. Wygląd z klocków, ruch, ataki, pociski i strefy na ziemi.
-- Reszta gry pyta tylko o Be.T[typ]; główna pętla woła Be.ruch dla każdego stwora, którego typ jest na tej liście.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Z = require(script.Parent.Zlom) -- mieszkańcy złomowiska
local Mu = require(script.Parent.Muzeum) -- muzeum nocą
local Zd = require(script.Parent.Zlom2) -- dalsze place złomowiska
local Las = require(script.Parent.Las) -- krainy leśne
local Kn = require(script.Parent.Kanaly) -- bossowie kanałów
local El = require(script.Parent.Elity) -- ulepszone potwory
local Mz = require(script.Parent.Mierz) -- celowanie i pogoń
local Be = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, OG = PAL.tusz, PAL.papier, PAL.ogon
local g = Random.new()

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function klucze(t, x)
	for i = 2, #t do
		if x <= t[i][1] then
			local e = (x - t[i - 1][1]) / (t[i][1] - t[i - 1][1])
			e = e * e * (3 - 2 * e)
			return t[i - 1][2] + (t[i][2] - t[i - 1][2]) * e
		end
	end
	return t[#t][2]
end
local pysk, ogon = Kn.pysk, Kn.ogon -- głowa i ogon szczura
-- mały szczur na czterech łapach; f: 0-3 stoi, 4-11 biegnie, 12-14 przysiada do skoku, 15-17 gryzie
function Be.szczur(rot, f)
	local o = R.model(rot, 1.25)
	local c, cj, cc = PAL.szczur, PAL.szczurj, PAL.szczurc
	local bieg, fa = f > 3 and f < 12, (f - 4) / 8 * 2 * pi
	local bob, og, gl, dl = 0, 0, 0, 0
	if f < 4 then bob = ({ 0, .3, .5, .3 })[f + 1] og = ({ -10, -3, 8, 2 })[f + 1]
	elseif bieg then bob = abs(sin(fa)) * 1.3 og = sin(fa) * 30 gl = sin(fa) * 5
	else bob, gl, dl, og = ({ -.3, -.8, -1, 1.6, 1, .2 })[f - 11], ({ -6, -12, -16, 14, 8, 0 })[f - 11], ({ .6, 1.4, 1.8, -2.4, -1.4, 0 })[f - 11], ({ 10, 24, 32, -20, -10, 0 })[f - 11] end
	for q = -1, 1, 2 do for p = -1, 1, 2 do
		local r = bieg and sin(fa + (q * p > 0 and 0 or pi)) or 0
		o:m(q * 2.6, p * 2.8 + r * 2, max(0, r) * .8, 1.8, 2.8, 2, OG)
	end end
	local b = o:at(0, dl * .1, (1.6 + bob) * .1)
	b:m(0, 1.6, 0, 6.4, 8, 4.4, cc) b:m(0, 2.2, .8, 7.4, 6, 3.2, cc) b:m(0, 1.8, 4.2, 4.2, 6, 1, PAL.latarnia)
	pysk(b:at(0, -.3, .3, 0, 1, gl), c, cj, PAL.czerj, 1.05)
	ogon(b:at(0, .55, .14, og * .5), 5, og * .42, 0, 1.3)
	return R.duszek(o, { prog = .45 })
end
-- szczur na dwóch łapach. o: c, cj, cc = futro; b = grubość; bron, czapka, plaszcz, bark; an: stoi (4), idzie (8), bije (10: 0-5 zamach), ryczy (4), mierzy (4)
local function stoj(rot, an, f, k, o)
	local m = R.model(rot, k)
	local s, bob, prze, l, p, gl = 0, 0, 0, 6, 6, 0
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) l, p, prze = s * 28, -s * 24, 6
	elseif an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] l, p = 4 + bob * 5, 4 + bob * 5
	elseif an == "bije" then
		p = ({ -30, -70, -110, -138, -152, -156, -60, -8, -4, 0 })[f + 1] l = o.dwie and p or p * .3
		prze = ({ -2, -5, -8, -11, -13, -14, 14, 22, 15, 6 })[f + 1] bob = ({ 0, .3, .6, .9, 1.1, 1.1, -.4, -1, -.6, -.2 })[f + 1] gl = -prze * .4
	elseif an == "ryczy" then l, p = -146 + f % 2 * 12, -146 - f % 2 * 12 prze, gl = -9, -20 + f % 2 * 5 bob = f % 2 * .5
	else p, l = -86, -78 - f * 3 prze = -3 end
	local B = o.b
	for q = -1, 1, 2 do
		local z = max(0, s * q) * 1.8
		m:m(q * 2.3 * B, -s * q * 2.2, z, 2.8 * B, 3.2, 3.2, o.c) m:m(q * 2.3 * B, -s * q * 2.2 - 1.2, z, 3 * B, 4.4, 1.2, OG)
	end
	-- ogon ciągnie się z tyłu
	ogon(m:at(0, .24 * B, .3, s * 14 + (an == "stoi" and f * 4 - 6 or 0)), 4, s * 9 + 9, -.03, 1.5)
	local b = m:at(0, 0, (2.8 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 7 * B, 5.4 * B, 6.4, o.c) b:m(0, -2.6 * B, .5, 4.8 * B, .8, 5, o.cj) b:m(0, 0, 5.8, 6 * B, 4.6 * B, 2.2, o.c)
	if o.pas then b:m(0, 0, .4, 7.4 * B, 5.8 * B, 1.3, o.pas) b:m(0, -3 * B, .3, 1.8, .6, 1.7, PAL.zloto) end
	if o.plaszcz then b:m(0, 2.9 * B, -2.4, 7.6 * B, .9, 10, o.plaszcz) b:m(0, .2, 6.9, 7.4 * B, 5.8 * B, 1.7, PAP) for q = -1, 1 do b:m(q * 2.2 * B, -2.8 * B, 7, .8, .4, .9, INK) end end
	if o.szelki then for q = -1, 1, 2 do b:m(q * 1.9 * B, -2.9 * B, .6, 1, .6, 6.6, o.szelki) end end
	local h = b:at(0, -.1, .78, 0, 1, gl)
	pysk(h, o.c, o.cj, o.ok, o.gk or 1)
	local G = o.gk or 1
	if o.czapka == "kaptur" then h:m(0, .3, 1.2, 6.2 * G, 4, 4.2, PAL.zielc) h:m(0, .9, 5, 3.6, 2.6, 1.6, PAL.zielc)
	elseif o.czapka == "garnek" then h:m(0, -.6, 4.2, 6.2 * G, 5.4, 2.8, PAL.stal) h:m(0, -.6, 3.8, 7.2 * G, 6.4, .8, PAL.stalj) h:m(4.4 * G, -.6, 5, 3, 1, .9, PAL.latarnia)
	elseif o.czapka == "kask" then h:m(0, -.6, 4.2, 6 * G, 5.4, 2.4, PAL.zloto) h:m(0, -1, 3.9, 6.8 * G, 7, .8, PAL.zlotoc) h:m(0, -3.6, 4.9, 2.2, 1.2, 2, PAL.latarnia) h:m(0, -4.3, 5.3, 1.4, .4, 1.3, PAL.blyskj)
	elseif o.czapka == "korona" then
		h:m(0, -.4, 4.3, 5.8 * G, 5, 1.7, PAL.korona) h:m(0, -3, 4.6, 1.4, .5, 1.1, PAL.czer)
		for q = -1, 1 do h:m(q * 2.3 * G, -2.3, 5.9, 1.3, 1.1, q == 0 and 2.8 or 2, PAL.korona) h:m(q * 2.3 * G, 1.5, 5.9, 1.3, 1.1, 2, PAL.korona) end
	end
	for q = -1, 1, 2 do
		local r = b:at(q * (3.5 * B + .9) * .1, 0, .7, 0, 1, q > 0 and p or l, q * 5)
		r:m(0, 0, -4.8, 2.1, 2.3, 5.2, o.c) r:m(0, -.2, -6.2, 2.3, 2.5, 1.7, OG)
		if o.bark then r:m(q * .3, 0, -.6, 3.4, 3.6, 1.5, PAL.stal) r:m(q * .3, 0, .8, 2, 2.2, .7, PAL.stalj) end
		if o.bron == "pazury" then
			r:m(0, -.3, -7, 3.6, 3.8, 2.8, o.cc) for i = -1, 1 do r:m(i * 1.2, -2.2, -8.6, .9, 1.5, 3.2, PAL.pazur) end
		elseif q > 0 then
			local w = r:at(0, -.02, -.54)
			if o.bron == "maczuga" then
				w:m(0, -4, -.6, 1.4, 10, 1.4, PAL.pien) w:m(0, -9.6, -1.5, 3.2, 4.6, 3.2, PAL.skrzynia)
				for i = -1, 1, 2 do w:m(i * 1.9, -9.8, -.4, 1, .9, .9, PAL.stalj) w:m(i * 1, -11, 1.7, .9, .9, .9, PAL.stalj) end
			elseif o.bron == "berlo" then
				-- widelec na złotym kiju
				w:m(0, -3, -.6, 1.3, 16, 1.3, PAL.zlotoc) w:m(0, -11.4, -.8, 5, 1.4, 1.6, PAL.korona) for i = -1, 1 do w:m(i * 1.9, -14.4, -.6, 1, 5, 1.1, PAL.korona) end w:m(0, 5.2, -1, 2.2, 1.8, 2.2, PAL.czer)
			end
		end
		if o.bron == "proca" and q < 0 then
			local w = r:at(0, -.02, -.6)
			w:m(0, -1.6, -.6, 1, 3.4, 1, PAL.pien) for i = -1, 1, 2 do w:m(i * 1.4, -4, -.6, 1, 2.8, 1, PAL.pien) end w:m(0, -5.2, -.5, 3.4, .5, .6, PAL.czer)
		end
	end
	return R.duszek(m, { prog = .4 * k, hatch = k > 1.4 })
end
local SZ = { c = PAL.szczur, cj = PAL.szczurj, cc = PAL.szczurc }
local OPIS = {
	proca = { c = SZ.c, cj = SZ.cj, cc = SZ.cc, b = .86, ok = PAL.zloto, czapka = "kaptur", bron = "proca", pas = PAL.skora },
	osilek = { c = PAL.brat, cj = PAL.bratj, cc = PAL.szczurc, b = 1.45, gk = 1.05, ok = PAL.czerj, czapka = "garnek", bron = "maczuga", bark = true, pas = PAL.pien },
	kopacz = { c = PAL.skala, cj = PAL.piasek, cc = PAL.latarnia, b = 1.3, gk = 1.1, ok = PAL.czerj, czapka = "kask", bron = "pazury", dwie = true, szelki = PAL.nieb },
	krol = { c = PAL.szczurc, cj = PAL.szczurj, cc = PAL.szczurc, b = 1.6, gk = 1.15, ok = PAL.czerj, czapka = "korona", bron = "berlo", plaszcz = PAL.czer, pas = PAL.zlotoc },
}
-- galareta: te same klatki co skok królika (0-3 stoi, 4-15 skok, 16-18 lądowanie, 19-20 przysiad)
local SQ = { { 0, .74 }, { .16, 1.24 }, { .45, 1.02 }, { .8, 1.16 }, { 1, .7 } }
function Be.szlam(rot, f, k)
	local q = f < 4 and 1 + ({ 0, .04, .07, .04 })[f + 1] or f < 16 and klucze(SQ, (f - 4) / 11) or f < 19 and ({ .7, 1.12, .96 })[f - 15] or ({ .88, .74 })[f - 18]
	local o = R.model(rot, k)
	local w = 1 / q
	local A, J, C = PAL.szlam, PAL.szlamj, PAL.zielc
	o:m(0, 0, 0, 12.4 * w, 12.4 * w, 1.6 * q, C) o:m(0, 0, 1.4 * q, 11.6 * w, 11.6 * w, 4.4 * q, A) o:m(0, 0, 5.6 * q, 9.4 * w, 9.4 * w, 2.4 * q, A) o:m(0, 0, 7.8 * q, 6 * w, 6 * w, 1.3 * q, J)
	local y = -5.9 * w
	for s = -1, 1, 2 do o:m(s * 2.6, y, 4 * q, 2, .5, 2.6, INK) o:m(s * 2.6 - .4, y - .2, 5.2 * q, .9, .3, .9, PAP) o:m(s * 3.6 * w, -3.4 * w, 7.7 * q, 1.4, 1.4, .5, J) end
	o:m(0, y, 2.4 * q, 3.4, .5, 1, INK)
	-- rybia ość zatopiona w boku
	local x = 5.9 * w
	o:m(x, 0, 3.6 * q, .4, 6, .7, PAP) for i = -1, 1 do o:m(x, i * 1.6, 2.8 * q, .4, .7, 2.4, PAP) end o:m(x, 3.4, 2.9 * q, .4, 1, 2.2, PAP)
	return R.duszek(o, { prog = .5 * k, hatch = k > 1.4 })
end
-- gniazdo: sterta śmieci z dziurą; f = drży, z = ile zostało (1 całe, 2 rozwalane)
function Be.gniazdo(f, z)
	local o = R.model(0, 1.25)
	local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	local h = z == 2 and .72 or 1
	o:m(0, 0, 0, 21, 18, 3, PAL.latarnia) o:m(-1, 1, 2.6, 17, 15, 4 * h, PAL.kartonc) o:m(d, 1.4, 6 * h, 13, 11.6, 4 * h, PAL.latarnia) o:m(-d, 2, 9.4 * h, 8.6, 7.6, 3.4 * h, PAL.karton) o:m(d, 2.4, 12.4 * h, 4.4, 4.4, 2 * h, PAL.latarnia)
	o:m(0, -7.4, 2.6, 8, 2.4, 6 * h, INK) o:m(0, -8.4, 7.4 * h, 9.6, 1.4, 1.6, PAL.pien) for q = -1, 1, 2 do o:m(q * 4.6, -8.4, 1.6, 1.5, 1.4, 6 * h, PAL.pien) end
	for q = -1, 1, 2 do o:m(q * 1.6 + d, -8.8, 4.4 * h, 1.1, .4, 1.1, PAL.czerj) end
	-- co szczury naznosiły
	o:m(8, -5, 2.8, 4, 3.4, 2.6, PAL.papier) o:m(-8.4, -4, 2.8, 3.4, 3.4, 4, PAL.czer) o:m(-8.4, -4, 6.6, 2.4, 2.4, .7, PAL.stalj) o:at(.7, .3, .74, 24):m(0, 0, 0, 5, 1.4, 1.4, PAL.krem) o:m(7, 5, 3, 4, 4, 5, PAL.kosz)
	o:at(-.6, .4, .8, -30):m(0, 0, 0, 6.4, .9, .8, PAP)
	return R.duszek(o, { prog = .5, hatch = true })
end
-- pociski: kamyk z procy, kula sera Króla
function Be.kamyk(f) local o = R.model(f * 45, 1) o:at(0, 0, .55, 0, 1, f * 45):m(0, 0, -1.6, 3.2, 3, 3, PAL.skala) return R.duszek(o, { prog = .6 }) end
function Be.ser(f) local o = R.model(f * 45, 1) local b = o:at(0, 0, .6, 0, 1, f * 45, f * 20) b:m(0, 0, -3.4, 7, 6.6, 6.8, PAL.korona) b:m(2, -3.4, -1, 1.8, .5, 1.8, PAL.zlotoc) b:m(-1.6, -3.4, 1, 1.4, .5, 1.4, PAL.zlotoc) b:m(3.6, 1, .4, .5, 2, 2, PAL.zlotoc) b:m(0, 1, 3.4, 2, 2, .5, PAL.zlotoc) return R.duszek(o, { prog = .6 }) end
function Be.kleks(f) return Be.szlam(f * 45, f % 4, .5) end
-- kopczyk ziemi, pod którym jedzie kopacz
function Be.kopiec(f) local o = R.model(f * 40, 1) for i = 0, 5 do local a = i * pi / 3 + f o:m(cos(a) * 6, sin(a) * 6, 0, 5, 5, 2 + (i + f) % 3, i % 2 == 0 and PAL.skala or PAL.latarnia) end o:m(0, 0, 0, 9, 9, 4 + f % 2, PAL.kanalj) return R.duszek(o, { prog = .5 }) end

-- ---------- lista ----------
-- wys = wysokość do liczb i błysków, pas = wysokość paska życia, prog = ile stosów żywiołu trzeba, hoj = jak hojny łup (1, 2, 6), od = z ilu klocków zauważa kotka,
-- go = na ile klocków trzeba mu uciec, żeby odpuścił, re = ile sekund się namyśla, zanim ruszy, odr = ile odrzutu przyjmuje
Be.T = {
	szczur = { n = "SEWER RAT", hp = 50, exp = 12, zl = { 3, 6 }, r = .7, wys = 1.6, pas = 2.3, prog = 6, hoj = 1, od = 13, go = 21, re = .25, glos = { "pisk", .5, 1.1 }, kol = { PAL.szczur, PAL.szczur, PAL.szczurj, PAL.ogon } },
	proca = { n = "SLINGSHOT RAT", hp = 56, exp = 16, zl = { 4, 8 }, r = .7, wys = 2.4, pas = 3.1, prog = 6, hoj = 1, od = 17, go = 20, re = .45, glos = { "pisk", .5, 1.4 }, kol = { PAL.szczur, PAL.zielc, PAL.szczurj, PAL.ogon } },
	osilek = { n = "BRUTE RAT", hp = 240, exp = 42, zl = { 12, 20 }, r = 1.05, wys = 3.6, pas = 4.4, prog = 10, hoj = 2, od = 11, go = 26, re = .6, glos = { "pisk", .9, .55 }, odr = .2, panc = 20, zyw = 10, dud = true, kol = { PAL.brat, PAL.bratj, PAL.stal, PAL.ogon } },
	szlam = { n = "SLUDGE", hp = 105, exp = 20, zl = { 5, 9 }, r = .85, wys = 1.6, pas = 2.4, prog = 8, hoj = 1, od = 9, go = 15, re = .4, glos = { "cialo", .5, 1.3 }, odr = .7, panc = 35, zyw = 0, skok = true, kol = { PAL.szlam, PAL.szlamj, PAL.zielc } },
	szlamik = { n = "LITTLE SLUDGE", hp = 26, exp = 6, zl = { 1, 3 }, r = .55, wys = 1, pas = 1.7, prog = 5, hoj = 0, od = 14, go = 18, re = .1, skok = true, kol = { PAL.szlam, PAL.szlamj, PAL.zielc } },
	gniazdo = { n = "RAT NEST", hp = 230, exp = 40, zl = { 14, 24 }, r = 1.35, wys = 2.2, pas = 3.4, prog = 99, hoj = 2, od = 15, go = 16, re = 0, odr = 0, stoi = true, dud = true, kol = { PAL.latarnia, PAL.karton, PAL.kartonc, PAL.papier } },
	kopacz = { n = "GNAW THE DIGGER", hp = 3000, exp = 46, zl = { 24, 32 }, r = 1.3, wys = 4.8, pas = 6, prog = 20, hoj = 6, od = 15, odr = .05, panc = 25, zyw = 15, boss = true, dud = true, kol = { PAL.skala, PAL.piasek, PAL.zloto, PAL.nieb } },
	szlamkrol = { n = "BIG GLOOP", hp = 7500, exp = 44, zl = { 34, 46 }, r = 1.9, wys = 3.6, pas = 5, prog = 20, hoj = 6, od = 16, odr = .03, panc = 45, zyw = 10, boss = true, kol = { PAL.szlam, PAL.szlamj, PAL.zielc } },
	krol = { n = "THE RAT KING", hp = 15000, exp = 60, zl = { 90, 120 }, r = 1.7, wys = 6.6, pas = 8, prog = 26, hoj = 6, od = 26, odr = .02, panc = 30, zyw = 25, boss = true, dud = true, kol = { PAL.szczurc, PAL.czer, PAL.korona, PAL.szczurj } },
}
for k, v in Z.T do Be.T[k] = v end
for k, v in Mu.T do Be.T[k] = v end
for k, v in Zd.T do Be.T[k] = v end
for k, v in Las.T do Be.T[k] = v end
for k, v in Las.POC do if Be[k] then error("pocisk o tej nazwie już jest: " .. k) end Be[k] = v end
for k, v in Kn.POC do Be[k] = v end
for k, v in Z.POC do Be[k] = v end
Be.rszczur = function(f) return Be.szczur(f // 4 * 45, 4 + f % 4 * 2) end -- szczur z królewskiej hordy: kierunek (8) * 4 + bieg
Kn.kopiec = Be.kopiec
Be.auto, Be.kosc = Z.auto, Z.kosc
Be.worek, Be.zlomek, Be.kubelS, Be.rpokrywa, Be.rkostka = Zd.worek, Zd.zlomek, Zd.kubelS, Zd.rpokrywa, Zd.rkostka Z.KL.rkostka = function() return 0 end for k, v in Zd.POC do Be[k] = v end for k, v in Zd.KL do Z.KL[k] = v end
Be.bandaz, Be.trumna = Mu.bandaz, Mu.trumna
local T = Be.T

-- ---------- stan ----------
local G, kot = nil, nil -- boli, kostka, dzwiek, krag, wstrzas, rusz, zajete, wysokie, wolne, nowy, kat, kier, widac, napis, czas()
local poc, strefy, kal, fale = {}, {}, {}, {} -- pociski; koła, w które zaraz coś uderzy; kałuże szlamu; pierścienie biegnące po ziemi
Be.strefy = strefy
local prom = {} -- promienie leżące na ziemi: najpierw ostrzeżenie, potem parzą; mogą się obracać
Be.prom, Be.poc, Be.kal = prom, poc, kal
local lapki = {} -- bezpieczne miejsca przy atakach na całą salę
Be.lapki = lapki
function Be.czysc() table.clear(lapki) table.clear(poc) table.clear(strefy) table.clear(kal) table.clear(fale) table.clear(prom) table.clear(Be.cia) for _, n in Las.N do Las.hak(n, "czysc") end end
-- q: x, y, a = kąt, da = obrót na sekundę, od..za = odcinek w klockach, uprz = ostrzeżenie, dl = jak długo parzy, sz = połowa szerokości, dmg, kto, ciag = z jaką siłą szarpie do źródła, kol = barwa (1 światło, 2 ogień, 3 magnes)
function Be.promien(q) q.t = 0 table.insert(prom, q) return q end
-- tarcza przeciwnika: cios od przodu prawie nic nie robi; dx, dy = kierunek ciosu
function Be.blok(w, dx, dy)
	if not w.tar or w.lod or w.stun then return false end
	local x, y = G.kier(w.rot)
	return -(x * dx + y * dy) > .45
end
-- koło ostrzegawcze: po dl sekundach uderza; f = co jeszcze zrobić, ef = efekt na kotku (Efekty.luau); dmg = 0: samo ostrzeżenie i f
function Be.strefa(x, y, ro, dl, dmg, kto, f, kolor, ef) local s = { x = x, y = y, ro = ro, t = 0, dl = dl, dmg = dmg, kto = kto, f = f, kolor = kolor, ef = ef } table.insert(strefy, s) return s end
-- stożek przed potworem: rot = kierunek w stopniach, luk = połowa kąta, od..ro = zasięg; op = { kolor, ef, od }
function Be.stozek(x, y, rot, luk, ro, dl, dmg, kto, f, op) op = op or {} local s = { ks = "st", x = x, y = y, rot = rot, luk = luk, od = op.od or 0, ro = ro, t = 0, dl = dl, dmg = dmg, kto = kto, f = f, kolor = op.kolor, ef = op.ef } table.insert(strefy, s) return s end
-- pas na ziemi: od punktu x, y w kierunku rot, ro = długość, sz = połowa szerokości
function Be.pas(x, y, rot, ro, sz, dl, dmg, kto, f, op) op = op or {} local s = { ks = "pas", x = x, y = y, rot = rot, sz = sz, od = op.od or 0, ro = ro, t = 0, dl = dl, dmg = dmg, kto = kto, f = f, kolor = op.kolor, ef = op.ef } table.insert(strefy, s) return s end
-- kałuża parzy, póki się w niej stoi; op = { dmg, ef, kolor, moc }
function Be.kaluza(x, y, ro, dl, op) op = op or {} local k = { x = x, y = y, ro = ro, t = 0, dl = dl, dmg = op.dmg, ef = op.ef, kolor = op.kolor, moc = op.moc } table.insert(kal, k) return k end
-- wiatr albo wir: przez dl sekund ciągnie koty do środka (sila > 0) albo od niego odpycha (sila < 0); sila w klockach na sekundę
local cia = {}
Be.cia = cia
function Be.ciag(x, y, ro, sila, dl, kto) local q = { x = x, y = y, ro = ro, sila = sila, t = 0, dl = dl, kto = kto } table.insert(cia, q) return q end
local function los(a, b) return g:NextNumber(a, b) end
Be.fale = fale
-- pierścień, który rozchodzi się po ziemi: trzeba go przeturlać; ro = dokąd sięga, v = jak szybko biegnie
-- op = { ef, kolor, rot, luk }: z rot i luk (połowa kąta) fala biegnie tylko w tę stronę; luk 160 = pierścień z jedną przerwą za plecami kierunku rot
function Be.fala(x, y, od, ro, v, dmg, kto, op) op = op or {} local f = { x = x, y = y, r = od, ro = ro, v = v, dmg = dmg, kto = kto, ef = op.ef, kolor = op.kolor, rot = op.rot, luk = op.luk } table.insert(fale, f) return f end
-- kamienie na wszystkie strony; n = ile, a0 = obrót wachlarza
local function odlamki(w, n, a0, dmg, v) for i = 1, n do local a = a0 + i / n * 2 * pi table.insert(poc, { typ = "kamyk", x = w.x + cos(a) * (w.r + .4), y = w.y + sin(a) * (w.r + .4), z = 1, vx = cos(a) * v, vy = sin(a) * v, t = 0, dl = 14 / v, dmg = dmg, kto = w }) end end
local function sypnij(x, y, ro, n, kol, v) for _ = 1, n do G.kostka(x + los(-1, 1) * ro * .7, y + los(-1, 1) * ro * .7, .2, kol[g:NextInteger(1, #kol)], v or 5) end end
local ZIEM = { PAL.skala, PAL.kanalj, PAL.latarnia }
local function obrot(w, r, ile) local q = (r - w.rot + 180) % 360 - 180 w.rot += math.clamp(q, -ile, ile) return q end
local function idz(w, x, y, v, dt)
	local d = sqrt(x * x + y * y)
	if d < .05 then return end
	G.rusz(w, x / d * v * dt, y / d * v * dt) w.faza += dt * v * 2.1
end
-- do celu omijając róg: gdy na wprost stoi mur, próbuje w bok
local function gonKota(w, dx, dy, v, dt)
	local x, y = w.x, w.y
	dx, dy, v = Mz.gon(w, dx, dy, v)
	idz(w, dx, dy, v, dt)
	if abs(w.x - x) + abs(w.y - y) < v * dt * .3 then w.bok_ = w.bok_ or (g:NextInteger(0, 1) * 2 - 1) idz(w, -dy * w.bok_, dx * w.bok_, v, dt) w.utk = (w.utk or 0) + dt if w.utk > 1.2 then w.bok_, w.utk = nil, 0 end end
end
local function nowyStan(w, s) w.stan, w.t = s, 0 end
local function sila(w, a, b) return g:NextNumber(a, b) * (w.mo or 1) * (G.moc and G.moc() or 1) * El.sila(w) * (w.bt and w.bt.bije or 1) end -- bije = o ile mocniej bije ten rodzaj
local function przywolaj(w, n, typ)
	if G.gosc and G.gosc() then return nil end -- we wspólnej grze przywołuje tylko gospodarz
	local ost = nil
	for i = 1, n do
		local a = los(0, 2 * pi)
		local x, y = G.wolne(w.x + cos(a) * (w.r + 2), w.y + sin(a) * (w.r + 2))
		local v = G.nowy(typ, x, y, w.mo)
		v.zly, v.pan, v.bezl, v.t = true, w, true, los(0, .4)
		w.rodzil = (w.rodzil or 0) + 1 v.jalowy = w.rodzil > 12 or nil -- jedno gniazdo daje nagrodę za dwanaście stworów, nie bez końca
		sypnij(x, y, 1, 7, ZIEM)
		ost = v
	end
	G.dzwiek("pyk")
	return ost
end
local function dzieci(w) local n = 0 for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then n += 1 end end return n end

local RU = {}
-- szczur: dobiega, przysiada i doskakuje
function RU.szczur(w, dt, dx, dy, d, gon)
	w.t += dt
	if w.stan == "sklad" then
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.t > .36 then nowyStan(w, "gryzie") w.sx, w.sy = G.kier(w.rot) w.traf = false if g:NextNumber() < .4 then G.dzwiek("pisk", .5, 1.1, .3) end end
	elseif w.stan == "gryzie" then
		if w.t < .2 then G.rusz(w, w.sx * 12 * dt, w.sy * 12 * dt) end
		if not w.traf and d < 1.35 then w.traf = true G.boli(sila(w, 9, 13), dx / max(d, .1), dy / max(d, .1), 6, w) end
		if w.t > .4 then nowyStan(w, "stoi") w.odp = los(.35, .8) end
	elseif gon then
		w.odp = max(0, (w.odp or 0) - dt)
		if d < 2.5 and w.odp <= 0 then nowyStan(w, "sklad") return end
		obrot(w, G.cel(w, dx, dy), 420 * dt)
		if d > 1.7 then w.stan = "idzie" local a = sin(G.czas() * 2 + w.x) * .35 gonKota(w, dx - dy * a, dy + dx * a, 6, dt) else w.stan = "stoi" end
	else return true end
end
-- procarz: trzyma się z daleka, celuje i strzela
function RU.proca(w, dt, dx, dy, d, gon)
	w.t += dt
	if w.stan == "mierzy" then
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.t > .7 then
			local x, y = G.kier(w.rot)
			table.insert(poc, { typ = "kamyk", x = w.x + x * .8, y = w.y + y * .8, z = 1.3, vx = x * 12, vy = y * 12, t = 0, dl = 1.6, dmg = sila(w, 11, 15), kto = w })
			G.dzwiek("zryw", .5, 1.5) nowyStan(w, "stoi") w.odp = los(1.1, 1.9)
		end
	elseif gon then
		w.odp = max(0, (w.odp or .4) - dt)
		if d < 4.2 then w.rot = G.kat(-dx, -dy) w.stan = "idzie" gonKota(w, -dx, -dy, 4.6, dt)
		elseif d > 9 then obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = "idzie" gonKota(w, dx, dy, 4.6, dt)
		else obrot(w, G.cel(w, dx, dy), 400 * dt) w.stan = w.stan == "idzie" and "stoi" or w.stan if w.odp <= 0 then nowyStan(w, "mierzy") end end
	else return true end
end
-- osiłek: wolny, macha maczugą w zaznaczone koło
local function zamach(w, dt, przed, po, ro, zas, a, b, moc)
	-- wspólny cios w koło przed sobą; zwraca prawdę, gdy skończył
	if not w.bum then
		local x, y = G.kier(w.rot)
		w.bum = true
		Be.strefa(w.x + x * zas, w.y + y * zas, ro, przed, sila(w, a, b), w, function(X, Y) sypnij(X, Y, ro, floor(ro * 6), ZIEM) G.wstrzas(moc) G.dzwiek(moc > 4 and "wielkie" or "uderzenie", .8) end)
	end
	if w.t > przed + po then w.bum = nil return true end
	return false
end
function RU.osilek(w, dt, dx, dy, d, gon)
	w.t += dt
	if w.stan == "bije" then if zamach(w, dt, .75, .45, 2.4, 2, 24, 32, 3.5) then nowyStan(w, "stoi") w.odp = .5 end return end
	if not gon then return true end
	w.odp = max(0, (w.odp or 0) - dt)
	local r = obrot(w, G.cel(w, dx, dy), 220 * dt)
	if d < 3 and w.odp <= 0 and abs(r) < 40 then nowyStan(w, "bije") return end
	if d > 2.2 then w.stan = "idzie" gonKota(w, dx, dy, 3.4, dt) else w.stan = "stoi" end
end
-- gniazdo: dopóki stoi, co kilka sekund wypuszcza szczura
function RU.gniazdo(w, dt, dx, dy, d, gon)
	w.kx, w.ky = 0, 0
	w.t += dt w.drzy = max(0, (w.drzy or 0) - dt)
	if gon and w.t > (w.co or 1.2) and dzieci(w) < 5 then
		w.t, w.co, w.drzy = 0, los(2.2, 3.2), .5
		przywolaj(w, 1, w.bt.rodzi or "szczur")
	end
end
-- ---------- ataki na całą salę ----------
-- Fala albo koło, które i tak zajmuje prawie całą salę bossa, sięga do samych ścian, więc stanie na brzegu nic nie daje. W zamian na podłodze zapalają się krążki z kocią łapką: kto na takim stoi, temu nic się nie stanie.
-- Każdy gracz liczy to u siebie z samego ataku (miejsce i siła), więc wszyscy widzą łapki w tych samych miejscach.
local RL = 1.9 -- promień krążka
Be.CZEK = .6 -- o tyle później rusza taka fala: czas, żeby dobiec
local cLA = { nil, nil, nil }
local function naLapce()
	for _, q in lapki do for _, p in q.l do if (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < (RL + .15) ^ 2 then return p end end end
	return nil
end
Be.naLapce = naLapce
local function polozLapki(f, s, ile)
	for _, q in lapki do if q.t < 6 then q.kon = max(q.kon, q.t + ile) return end end -- cała seria fal ma te same łapki
	local r = Random.new(floor(abs(f.dmg) * 1000 + abs(f.x) * 370 + abs(f.y) * 910) % 2000000)
	local kan, blis = {}, {}
	for _, p in s.wol do local d = sqrt((p.x - f.x) ^ 2 + (p.y - f.y) ^ 2) if d > 5 then table.insert(kan, p) if d < 9 then table.insert(blis, p) end end end
	if #kan < 3 then return end
	local l = {}
	-- z kilkunastu losowych miejsc bierze to, które leży najdalej od już wybranych; dwa pierwsze blisko środka fali, bo stamtąd jest najmniej czasu
	for i = 1, math.clamp(floor(#s.p / 60 + .5), 3, 7) do
		local z, naj, nd = i < 3 and #blis > 3 and blis or kan, nil, -1
		for _ = 1, i == 1 and 1 or 24 do
			local p = z[r:NextInteger(1, #z)]
			local d = 1e9
			for _, o in l do d = min(d, (o.x - p.x) ^ 2 + (o.y - p.y) ^ 2) end
			if d > nd then naj, nd = p, d end
		end
		if nd > (RL * 2 + .6) ^ 2 then table.insert(l, { x = naj.x, y = naj.y }) end
	end
	table.insert(lapki, { t = 0, kon = ile, l = l, kto = f.kto })
	if G.napis then for _, p in l do G.napis("SAFE!", p.x, p.y, PAL.oslonaj) end end
	G.dzwiek("rzrozdzka", .6, 1.7)
end
-- raz na atak: czy bierze całą salę. Fala z przerwą, połówka i szeroki stożek przez całą salę też sięgają do ścian, ale łapek nie potrzebują: bezpiecznie jest obok
local function calaSala(f, fala)
	f.cala = false
	if (f.dmg or 0) <= 0 or f.ro < 8 or f.ks == "pas" or not Be.sala or not f.kto or not (f.kto.bt and f.kto.bt.boss or f.kto.pan) then return end
	local s = Be.sala()
	if not s or not Be.wSali(f.x, f.y) then return end
	if f.ks then if f.ro < 15.5 or f.od > 3 or f.luk < 20 or f.luk > 175 then return end -- pierścienie i pełne koła mają własne schronienia
	elseif f.luk then if f.luk < 20 or f.ro < (f.luk < 80 and 15.5 or 12.5) then return end
	elseif f.ro < 12.5 and pi * f.ro * f.ro < .45 * s.pole then return end
	f.cala = true
	local m = 0
	for _, p in s.p do m = max(m, (p.x - f.x) ^ 2 + (p.y - f.y) ^ 2) end
	f.ro = max(f.ro, sqrt(m) + 1.5)
	if f.luk then return end
	if fala then f.czek = Be.CZEK polozLapki(f, s, f.czek + (f.ro - f.r) / f.v) else polozLapki(f, s, f.dl - f.t + .15) end
end
function Be.start(x)
	local boli, blys = x.boli, 0
	function x.boli(...)
		local p = #lapki > 0 and naLapce()
		if not p then return boli(...) end
		if x.czas() - blys > .25 then blys = x.czas() x.dzwiek("rzrozdzka", .4, 2) for i = 0, 7 do x.kostka(p.x + cos(i * pi / 4) * RL, p.y + sin(i * pi / 4) * RL, .3, PAL.oslonaj, 3) end end
	end
	G = x kot = x.kot Mz.start(x)
	local N = { G = G, kot = kot, Be = Be, obrot = obrot, idz = idz, gonKota = gonKota, nowyStan = nowyStan, sila = sila, los = los, przywolaj = przywolaj, zamach = zamach, sypnij = sypnij, poc = poc, odlamki = odlamki, ZIEM = ZIEM, gniazdo = RU.gniazdo, dzieci = dzieci }
	Z.start(N) Mu.start(N) Zd.start(N) Kn.start(N)
	for k, f in Kn.RU do RU[k] = f end
	for k, f in Z.RU do RU[k] = f end
	for k, f in Mu.RU do RU[k] = f end
	for k, f in Zd.RU do RU[k] = f end
	for k, f in Las.start(N) do RU[k] = f end
end
-- skacz(w, dt, x, y, gon) = zwykły skok z głównej pętli; zwraca prawdę przy lądowaniu
function Be.ruch(w, dt, dx, dy, d, gon, skacz)
	local t = T[w.typ]
	if t.skok then
		local lad = skacz(w, dt, gon and w.x + dx or w.dx, gon and w.y + dy or w.dy, gon) -- dx, dy prowadzą do kotka albo za róg, za którym się schował
			if gon and d < w.r + .9 and w.stan == "skok" and w.z > .15 then G.boli(w.typ == "szlam" and sila(w, 12, 16) or sila(w, 6, 9), dx / max(d, .1), dy / max(d, .1), 7, w) end
			if lad and w.typ == "szlam" and gon and g:NextNumber() < .4 then Be.kaluza(w.x, w.y, 1.2, 3) end
		return
	end
	if RU[w.typ](w, dt, dx, dy, gon and Mz.blisko(w, d) or d, gon) then
		-- nikogo nie widzi: wraca do siebie
		local x, y = (w.wrX or w.dx) - w.x, (w.wrY or w.dy) - w.y
		if x * x + y * y > .5 then w.rot = G.kat(x, y) w.stan = (w.typ == "wrona" or w.typ == "ptak" or w.bt.lata) and "leci" or "idzie" idz(w, x, y, 3, dt) else w.stan = "stoi" end
	end
end
-- boss wraca spać: znikają jego poddani i wszystko, co właśnie leci albo tyka
function Be.odwolaj(w)
	for _, v in G.wrogowie do if v.pan == w and v.hp > 0 then if G.znikl then G.znikl(v) end v.hp = 0 v.umar = true v.t = 0 sypnij(v.x, v.y, .6, 10, T[v.typ].kol) end end
	for _, l in { strefy, prom, fale, poc, cia, kal, lapki } do for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end end
end
-- co zostaje po stworze: szlam dzieli się na małe
function Be.zginal(w)
	if w.typ == "szlam" then przywolaj(w, 2, "szlamik") elseif w.typ == "szlamkrol" then przywolaj(w, 3, "szlam") end
	for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and T[w.typ].boss and w.typ ~= "szlamkrol" then if G.znikl then G.znikl(v) end v.hp = 0 v.umar = true v.t = 0 sypnij(v.x, v.y, .6, 10, T[v.typ].kol) end end
	if w.typ == "mumia" and not w.bezl then przywolaj(w, 2, "skarab") end
	for _, l in { strefy, prom, fale, cia, lapki } do for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end end
end
-- czy kotek stoi w polu ostrzeżenia: koło, stożek albo pas; oddaje też kierunek odrzutu
local function wPolu(s)
	if kot.hp <= 0 then return false end
	local x, y = kot.x - s.x, kot.y - s.y
	local d = max(.1, sqrt(x * x + y * y))
	if not s.ks then return d < s.ro + .3, x / d, y / d end
	local u, v = G.kier(s.rot)
	if s.ks == "st" then return d < s.ro + .3 and d > s.od - .3 and (d < .8 or abs((G.kat(x, y) - s.rot + 180) % 360 - 180) < s.luk + 14 / d), x / d, y / d end
	local w, b = x * u + y * v, x * v - y * u
	return w > s.od - .3 and w < s.ro + .3 and abs(b) < s.sz + .3, u, v
end
local function wKole(x, y, ro) return kot.hp > 0 and (kot.x - x) ^ 2 + (kot.y - y) ^ 2 < (ro + .3) ^ 2 end
function Be.krok(dt)
	for i = #strefy, 1, -1 do
		local s = strefy[i]
		if not s then continue end -- atak mógł w tej chwili skasować inne
		if s.cala == nil then calaSala(s) end
		s.t += dt
		if s.t >= s.dl then
			table.remove(strefy, i)
			if s.dmg and s.dmg > 0 then local jest, x, y = wPolu(s) if jest then G.boli(s.dmg, x, y, 11, s.kto, s.ef) end end
			if not s.ks then G.krag(s.x, s.y, s.ro, .3) end
			if s.f then if G.tu then G.tu(s.x, s.y) end s.f(s.x, s.y) if G.tu then G.tu() end end
		end
	end
	for i = #poc, 1, -1 do
		local p = poc[i]
		if not p then continue end -- atak mógł w tej chwili skasować inne
		p.t += dt
		if p.t < 0 and not p.stoi then continue end -- czas poniżej zera = pocisk czeka na swój start
		if p.stoi then if p.t > p.dl then table.remove(poc, i) end
		elseif p.odb then
			-- tarcza Clanksa: odbija się od ścian, dopóki nie wróci do właściciela
			local x, y = p.x + p.vx * dt, p.y + p.vy * dt
			local bx, by = G.wysokie(x, p.y), G.wysokie(p.x, y)
			if bx then p.vx = -p.vx else p.x = x end
			if by then p.vy = -p.vy else p.y = y end
			if bx or by then G.dzwiek("uderzenie", .6, 1.7) sypnij(p.x, p.y, .5, 6, { PAL.blyskj, PAL.stalj }) end
			if kot.hp > 0 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < p.r ^ 2 and kot.zz < 1.2 and kot.niet <= 0 then G.boli(p.dmg, p.vx / 14, p.vy / 14, 10, p.kto, p.ef) end
			if p.t > p.dl or p.kto.hp <= 0 then p.kto.bez = nil G.dzwiek("bron", .8, .9) table.remove(poc, i) end
		elseif p.X0 then
			local e = min(1, p.t / p.dl)
			if p.spad then p.z = p.spad * (1 - e * e) else p.x, p.y, p.z = p.X0 + (p.X - p.X0) * e, p.Y0 + (p.Y - p.Y0) * e, 4.5 * (1 - e) + sin(e * pi) * 4 end
			if e >= 1 then table.remove(poc, i) if p.po then p.po(p.x, p.y) end end
		else
			-- goni = ile stopni na sekundę skręca za kotkiem, wraca = w połowie lotu zawraca do właściciela, przez = leci nad murami
			if p.goni and p.t > .15 and kot.hp > 0 then
				local v, a = sqrt(p.vx * p.vx + p.vy * p.vy), G.kat(p.vx, p.vy)
				a += math.clamp((G.kat(kot.x - p.x, kot.y - p.y) - a + 180) % 360 - 180, -p.goni * dt, p.goni * dt)
				local u, s = G.kier(a) p.vx, p.vy = u * v, s * v
			end
			if p.wraca and p.t > p.dl * .45 then
				local v, x, y = p.v0 or sqrt(p.vx * p.vx + p.vy * p.vy), p.kto.x - p.x, p.kto.y - p.y
				p.v0 = v
				local d, h = max(.1, sqrt(x * x + y * y)), 1 - math.exp(-5 * dt)
				p.vx += (x / d * v - p.vx) * h p.vy += (y / d * v - p.vy) * h
				if d < 1.2 then p.t = p.dl + 1 end
			end
			p.x += p.vx * dt p.y += p.vy * dt
			local kon = p.t > p.dl or not p.przez and G.wysokie(p.x, p.y)
			if not kon and kot.hp > 0 and (kot.x - p.x) ^ 2 + (kot.y - p.y) ^ 2 < (p.r and p.r * p.r or .7) and kot.zz < 1.4 and kot.niet <= 0 then if not p.wraca then kon = true end G.boli(p.dmg, p.vx / 12, p.vy / 12, 5, p.kto, p.ef) end
			if kon then table.remove(poc, i) if p.po then p.po(p.x, p.y) end for _ = 1, 4 do G.kostka(p.x, p.y, p.z, PAL.skala, 3, .2) end end
		end
	end
	for i = #prom, 1, -1 do
		local q = prom[i]
		if not q then continue end -- atak mógł w tej chwili skasować inne
		q.t += dt
		if q.t > q.uprz + q.dl or q.kto.hp <= 0 then table.remove(prom, i) continue end
		if q.t > q.uprz then
			if not q.gra then q.gra = true G.dzwiek("chaos", .45, 1.5) end
			q.a += q.da * dt
			local dx, dy, c, s = kot.x - q.x, kot.y - q.y, cos(q.a), sin(q.a)
			local u = dx * c + dy * s
			if u > q.od and u < q.dz and abs(dy * c - dx * s) < q.sz + .25 and kot.hp > 0 and kot.niet <= 0 and kot.zz < .9 then if q.ciag then G.boli(q.dmg, -c, -s, q.ciag, q.kto, q.ef) else G.boli(q.dmg, -s, c, 8, q.kto, q.ef) end end
		end
		-- promień kończy się na ścianie
		local n = q.od
		local c, s = cos(q.a), sin(q.a)
		while n < q.za and not G.wysokie(q.x + c * n, q.y + s * n) do n += .5 end
		q.dz = n
		if q.t > q.uprz and g:NextNumber() < dt * 40 then local r = los(q.od, n) G.kostka(q.x + c * r, q.y + s * r, .2, q.kol == 2 and PAL.ogienj or q.kol == 3 and PAL.fioletj or PAL.oslonaj, 2) end
	end
	for i = #kal, 1, -1 do
		local k = kal[i]
		if not k then continue end -- atak mógł w tej chwili skasować inne
		k.t += dt
		if k.t > k.dl then table.remove(kal, i)
		elseif k.t > .35 and wKole(k.x, k.y, k.ro - .5) and kot.zz < .3 and kot.anim ~= "zryw" and kot.niet <= 0 then G.boli(k.dmg or 8, 0, 0, 0, nil, k.ef, k.moc) end
	end
	for i = #cia, 1, -1 do
		local q = cia[i]
		if not q then continue end -- atak mógł w tej chwili skasować inne
		q.t += dt
		if q.t > q.dl or q.kto and q.kto.hp and q.kto.hp <= 0 then table.remove(cia, i) continue end
		local x, y = q.x - kot.x, q.y - kot.y
		local d = sqrt(x * x + y * y)
		if d < q.ro and d > .4 and kot.hp > 0 and kot.anim ~= "zryw" then local v = q.sila * (1 - .5 * d / q.ro) * dt G.rusz(kot, x / d * v, y / d * v) end
	end
	for i = #fale, 1, -1 do
		local f = fale[i]
		if not f then continue end -- atak mógł w tej chwili skasować inne
		if f.cala == nil then calaSala(f, true) end
		if f.czek then f.czek -= dt if f.czek > 0 then continue end f.czek = nil end
		f.r += f.v * dt
		local d = sqrt((kot.x - f.x) ^ 2 + (kot.y - f.y) ^ 2)
		if not f.traf and kot.hp > 0 and abs(d - f.r) < .55 and (not f.cala or Be.wSali(kot.x, kot.y)) and (not f.luk or abs((G.kat(kot.x - f.x, kot.y - f.y) - f.rot + 180) % 360 - 180) < f.luk) then
			if kot.niet <= 0 and kot.anim ~= "zryw" and kot.zz < .5 then f.traf = true G.boli(f.dmg, (kot.x - f.x) / max(d, .1), (kot.y - f.y) / max(d, .1), 9, f.kto, f.ef) end
		end
		if f.r > f.ro then table.remove(fale, i) end
	end
	for i = #lapki, 1, -1 do local q = lapki[i] q.t += dt if q.t > q.kon then table.remove(lapki, i) end end
end
-- ---------- rysowanie ----------
local cSZ, cCZ = nil, nil
local PROM = { { PAL.oslona, PAL.oslonaj }, { PAL.ogien, PAL.ogienj }, { PAL.fiolet, PAL.fioletj } }
function Be.podloga(ekran, O)
	cSZ = cSZ or O.c(PAL.szlamj) cCZ = cCZ or O.c(PAL.czer)
	for _, k in kal do local X, Y = ekran(k.x, k.y) O.krag(X, Y, k.ro * min(1, k.t * 6) * min(1, (k.dl - k.t) * 2 + .3), 1, k.kolor or cSZ) end
	for _, q in cia do local X, Y = ekran(q.x, q.y) for i = 0, 2 do local e = (q.t * 1.2 + i / 3) % 1 if q.sila > 0 then e = 1 - e end O.krag(X, Y, max(.3, q.ro * e), 0, O.c(PAL.papier)) end end
	if #lapki > 0 then
		cLA[1] = cLA[1] or O.c(PAL.oslona) cLA[2] = cLA[2] or O.c(PAL.oslonaj) cLA[3] = cLA[3] or O.c(PAL.oslonac)
		for _, q in lapki do
			local e = min(1, q.t * 6, (q.kon - q.t) * 6) * (q.t < .3 and 1 + sin(q.t / .3 * pi) * .15 or 1)
			for _, p in q.l do local X, Y = ekran(p.x, p.y) O.lapka(X, Y, RL * e, cLA[1], cLA[2], cLA[3]) if q.t > .3 then O.krag(X, Y, RL + .25 + (q.t * 1.3 % 1) * .7, 0, cLA[2]) end end
		end
	end
	for _, f in fale do if f.czek and f.czek > 0 then local X, Y = ekran(f.x, f.y) local e = 1 - f.czek / Be.CZEK O.krag(X, Y, 1.2 + 2.6 * e, e, f.kolor or cCZ) continue end local X, Y = ekran(f.x, f.y) if f.luk then O.luk(X, Y, f.rot, f.luk, max(.3, f.r - .7), f.r, 1, f.kolor or cCZ) else O.krag(X, Y, f.r, 0, cCZ) O.krag(X, Y, max(.3, f.r - .35), 0, O.c(PAL.papier)) end end
	for _, q in prom do if q.dz then
		local X, Y = ekran(q.x, q.y)
		local c, s = cos(q.a) * .7071, sin(q.a) * .7071
		O.pasmo(X, Y, c + s, c - s, q.od, q.dz, q.t > q.uprz and q.sz or q.sz * .8, q.t > q.uprz and 1 or q.t / q.uprz * .99, q.t > q.uprz and O.c(PROM[q.kol or 1][1]) or cCZ, O.c(PROM[q.kol or 1][2]))
	end end
	for _, s in strefy do
		local X, Y = ekran(s.x, s.y)
		if s.ks == "st" then O.luk(X, Y, s.rot, s.luk, s.od, s.ro, s.t / s.dl, s.kolor or cCZ)
		elseif s.ks == "pas" then O.tor(X, Y, s.rot, s.od, s.ro, s.sz, s.t / s.dl, s.kolor or cCZ)
		else O.krag(X, Y, s.ro, s.t / s.dl, s.kolor or cCZ) end
	end
	Las.hak(O.gdzie, "podloga", ekran, O)
	if Be.dodatek then Be.dodatek(ekran) end -- kręgi ołtarzyka i skrzyni (Skarby.luau)
	for _, w in G.wrogowie do
		if w.stan == "celuje" and w.hp > 0 and not Las.T[w.typ] then
			-- tor szarży: rząd coraz mniejszych kół
			local x, y = G.kier(w.rot)
			for i = 1, 6 do local X, Y = ekran(w.x + x * i * 2.2, w.y + y * i * 2.2) O.krag(X, Y, 1.5, w.t * 7 > i and 1 or 0, cCZ) end
		end
	end
end
function Be.duszki(dodaj, duszek, czas, gdzie)
	Las.hak(gdzie, "duszki", dodaj, duszek, czas)
	for _, p in poc do
		local f = floor(czas * 14 + p.t * 3) % 8
		if p.fr then f = p.fr(p) else local q = Kn.KL[p.typ] or Z.KL[p.typ] or p.frZ if q then f = q(p) end end
		dodaj(duszek("be" .. p.typ .. f, Be[p.typ], f), p, p.z)
	end
end
local function szes(r) return floor(r / 22.5 + .5) % 16 end
local SKAL = { proca = 1.1, osilek = 1.55, kopacz = 2.4, krol = 2.8 }
-- obrazek stwora w tej chwili; klS = klatka skoku z głównej pętli
function Be.rysuj(w, duszek, czas, klS)
	local r, ty, st = szes(w.rot), w.typ, w.stan
	if Kn.TYP[ty] then return Kn.rysuj(w, duszek, czas, r) end
	if Z.T[ty] then return Z.rysuj(w, duszek, czas, r) end
	if Mu.T[ty] then return Mu.rysuj(w, duszek, czas, r) end
	if Zd.T[ty] then return Zd.rysuj(w, duszek, czas, r) end
	if Las.T[ty] then return Las.rysuj(w, duszek, czas, r) end
	if ty == "szczur" then
		local f = st == "idzie" and 4 + floor(w.faza) % 8 or st == "sklad" and 12 + min(2, floor(w.t / .12)) or st == "gryzie" and 15 + min(2, floor(w.t / .14)) or floor(czas * 5 + w.faza) % 4
		return duszek(`Bs{r}{f}`, Be.szczur, r * 22.5, f)
	elseif ty == "szlam" or ty == "szlamik" then
		local f, k = klS(w), ty == "szlam" and 1.35 or .85
		return duszek(`Bg{ty}{r}{f}`, Be.szlam, r * 22.5, f, k)
	elseif ty == "gniazdo" then
		local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or 0, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`Bn{f}{z}`, Be.gniazdo, f, z)
	end
	local an, f = "stoi", floor(czas * 4 + w.faza) % 4
	if st == "idzie" or st == "szarza" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "mierzy" then an, f = "mierzy", min(3, floor(w.t / .2))
	elseif st == "ryczy" or st == "celuje" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "ser" then an, f = "bije", floor(w.t * 14) % 10
	elseif st == "bije" then
		local prz = ty == "osilek" and .75 or ty == "krol" and (w.fazaB == 3 and .5 or .65) or w.hp < w.mhp * .5 and .45 or .6
		an, f = "bije", w.t < prz and min(5, floor(w.t / prz * 7)) or min(9, 6 + floor((w.t - prz) / .08))
	elseif st == "wychodzi" then an, f = "ryczy", floor(czas * 8) % 4 end
	return duszek(`B{ty}{an}{r}{f}`, stoj, r * 22.5, an, f, SKAL[ty], OPIS[ty])
end
-- co policzyć zawczasu, gdy kotek wchodzi do kanałów
Be.zlom, Be.zlom2, Be.muzeum, Be.las = Z.zadania, Zd.zadania, Mu.zadania, Las.zadania
function Be.zadania(l, duszek)
	for r = 0, 15 do
		for f = 0, 17 do table.insert(l, function() duszek(`Bs{r}{f}`, Be.szczur, r * 22.5, f) end) end
		for _, ty in { "proca", "osilek" } do for an, n in { stoi = 4, idzie = 8, bije = ty == "osilek" and 10 or 0, mierzy = ty == "proca" and 4 or 0 } do for f = 0, n - 1 do table.insert(l, function() duszek(`B{ty}{an}{r}{f}`, stoj, r * 22.5, an, f, SKAL[ty], OPIS[ty]) end) end end end
		for f = 0, 20 do table.insert(l, function() duszek(`Bgszlam{r}{f}`, Be.szlam, r * 22.5, f, 1.35) end) end
	end
end
Be.stoj = function(ty, rot, an, f, k) return stoj(rot, an, f, k or SKAL[ty], OPIS[ty]) end
return Be
