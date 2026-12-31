--!native
--!optimize 2
-- Szepcząca dżungla, poziom 1: boss THE MARCHING MILLION. Milion mrówek jako jeden potwór: rój przelewa się w narzędzie (pięść, piła, koło, most, strzałka, packa z liścia), a kształt mówi, co zaraz spadnie.
-- Rozbity rozłazi się na oddziały, sama królowa ucieka z koroną, a potem rój zbiera się na nowo. Gdy wszystkie oddziały zginą, zostaje bez wojska i płacze.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.krem
local MR, MJ, MC, LJ, LI, LM = PAL.a1mro, PAL.a1mroj, PAL.a1mroc, PAL.a1lisj, PAL.a1lis, PAL.a1lim
local MAG, FIO = PAL.a1mag, PAL.a1fio
local kr = Na.kr
local K = 2.3 -- wielkość roju

-- ---------- wygląd: ciemna bryła oblepiona mrówkami, które po niej łażą (f przesuwa je wzdłuż ścian) ----------
local KOL = { MR, PAL.a1czr, MR, MJ, PAL.a1czr, PAL.a1mag }
-- mrówka w marszu: odwłok, przewężenie i jasna głowa z oczami; u, v, w = którędy idzie
local function mro(o, x, y, z, i, u, v, w)
	local k = KOL[i % 6 + 1]
	o:m(x - u * .9, y - v * .9, z - w * .9, 1.3 + abs(u) * .6, 1.3 + abs(v) * .6, 1.6, k)
	o:m(x + u * 1.2, y + v * 1.2, z + .2 + w * 1.2, 1.2, 1.2, 1.2, MJ)
	if i % 3 == 0 then o:m(x + u * 1.5, y + v * 1.5, z + .9 + w * 1.4, 1.35 - abs(u) * .5, 1.35 - abs(v) * .5, .5, PAP) end
end
-- luźne mrówki biegają dookoła podstawy
local function obok(o, r, f, n) for i = 0, n - 1 do local a = i / n * 2 * pi + f * .12 local q = r + i * 7 % 3 mro(o, cos(a) * q, sin(a) * q, 0, i * 5 + 1, -sin(a), cos(a), 0) for e = -1, 1, 2 do o:m(cos(a) * (q + e * 1.1), sin(a) * (q + e * 1.1), 0, .5, .5, .8, MC) end end end
-- bryła w × d × h: ciemny rdzeń, a po ścianach łażą mrówki w szachownicę (co drugie pole puste, więc widać, że to rój)
local function bryla(o, x, y, z, w, d, h, f, g0)
	o:m(x, y, z, w, d, h, MC)
	g0 = g0 or 0
	local nx, ny, nz = max(1, floor(w / 2.5 + .5)), max(1, floor(d / 2.3 + .5)), max(1, floor(h / 2.3 + .4))
	local e = f * .25
	for i = 0, nx - 1 do for j = 0, ny - 1 do if (i + j + g0) % 2 == 0 or nx * ny < 3 then local n = i * 5 + j * 3 + g0 local q = j % 2 == 0 and 1 or -1 mro(o, x + ((i + .5) / nx - .5) * (w - .6) + q * (e - .5) * 1.1, y + ((j + .5) / ny - .5) * (d - .4), z + h - .3 + (n % 3) * .16, n, q, 0, 0) end end end
	for j = 0, nz - 1 do local zz = z + (j + .5) / nz * h - .8
		for i = 0, nx - 1 do for q = -1, 1, 2 do if (i + j + g0 + q) % 2 == 0 or nx < 2 then local n = i * 7 + j * 5 + q + 1 + g0 local s = j % 2 == 0 and 1 or -1 mro(o, x + ((i + .5) / nx - .5) * (w - .6) + s * (e - .5) * 1.1, y + q * (d / 2 + .1), zz + (n % 2) * .3, n, s, 0, 0) end end end
		for i = 0, ny - 1 do for q = -1, 1, 2 do if (i + j + g0) % 2 == 0 or ny < 2 then local n = i * 5 + j * 7 + q + 3 + g0 local s = j % 2 == 0 and 1 or -1 mro(o, x + q * (w / 2 + .1), y + ((i + .5) / ny - .5) * (d - .6) + s * (e - .5) * 1.1, zz + (n % 2) * .3, n, 0, s, 0) end end end
	end
end
-- królowa: różowa, w koronie i pelerynie; placz = łapki na oczach
local function krolowa(o, f, placz, w)
	local b = ({ 0, .3, .5, .3 })[f % 4 + 1]
	for q = -1, 1, 2 do for i = 0, 1 do o:m(q * 2.2, i * 1.6 - .4, 0, .8, .8, 1.8, PAL.a1magc) end end
	kr(o, 0, 3.4, 1, 6, 3.6 + b, MAG) kr(o, 0, 3.6, 4.4 + b, 3.6, .9, PAL.a1magj) o:m(0, 3.4, 2.2, 6.3, 5.4, .7, PAL.a1magj) -- odwłok
	o:m(0, .4, 1.2, 3.6, 3, 3.6, MAG) o:m(0, 2, 1.4, 5.4, 1, 4.6, FIO) o:m(0, 2.4, .8, 6.4, 1, 1, KRE) o:m(0, -.8, 4, 4.4, 3.6, 1, KRE) -- peleryna i gronostaj
	local h = o:at(0, -.06, .48 + b * .05, 0, 1, placz and 14 or 0)
	h:m(0, 0, 0, 5.4, 4.6, 4.6, MAG) h:m(0, -.2, .8, 6, 4, 2.8, MAG)
	for q = -1, 1, 2 do
		if placz then h:m(q * 1.5, -2.5, 1.4, 2.2, .9, 2.4, PAL.a1magc) h:m(q * 1.9, -2.7, -.6 - (f + q) % 3 * .6, .9, .6, 1.2, PAL.niebj)
		else h:m(q * 1.5, -2.4, 1.2, 2, .5, 2.6, PAP) h:m(q * 1.3, -2.7, 1.4, 1, .3, 1.6, INK) h:m(q * 1.6, -2.7, 3.6, 2.4, .5, .7, FIO) h:m(q * 2.7, -2.6, 3.9, .6, .5, 1, INK) end
		local a = h:at(q * .16, -.04, .44, 0, 1, 20, q * 30) a:m(0, 0, 0, .6, .6, 3, PAL.a1magc) a:m(0, 0, 2.8, 1.2, 1.2, 1.2, PAL.a1magj)
	end
	h:m(0, -2.6, .3, placz and 2 or 1.6, .4, placz and .9 or .5, PAL.a1magc)
	h:m(0, 0, 4.4, 4.2, 3.6, 1.2, ZL) for i = -1, 1 do h:m(i * 1.6, -1.4, 5.4, 1, .9, 1.6 + (i == 0 and .8 or 0), ZL) h:m(i * 1.6, 1.4, 5.4, 1, .9, 1.4, ZL) end h:m(0, -1.9, 4.6, 1, .5, 1, PAL.a1tur)
	if w then h:m(0, 0, 7.4, .8, .8, 6, PAL.a1pienj) h:m(2.4, 0, 10, 4.4, .5, 3, PAP) end
end
-- lektyka: królowa pod liściem na barkach roju
local function lektyka(o, f)
	o:m(0, 0, 0, 9, 9, 1, PAL.a1pienj) for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 4, p * 4, .8, .8, .8, 13.6, ZL) end end
	krolowa(o:at(0, -.02, .1), f)
	local l = o:at(0, .1, 1.42, 0, 1, sin(f * 1.6) * 3) l:m(0, 0, 0, 7, 13, .9, LJ) l:m(0, 0, .1, 11, 9, .9, LJ) l:m(0, 0, .9, .9, 13.6, .6, LM) for i = -1, 1 do l:m(0, i * 3.6, .8, 9.4, .7, .5, LM) end for q = -1, 1, 2 do for p = -1, 1, 2 do l:m(q * 4.6, p * 3.6, -1.4, 1.2, 1.2, 1.4, MAG) end end
end
-- wielki liść trzymany jak tarcza, k = nachylenie
local function lisc(o, y, z, k)
	local l = o:at(0, y * .1, z * .1, 0, 1, k)
	l:m(0, 0, -3, 1.4, 1.4, 6, PAL.a1trawj) l:m(0, 0, 1, 14, 1.2, 9, LJ) l:m(0, .1, -1, 9, 1.2, 4, LJ) l:m(0, .2, 9.6, 19, 1.2, 9, LJ) l:m(0, .3, 18, 14, 1.2, 5, LI) l:m(0, .4, 22.6, 7, 1.2, 4, LI)
	l:m(0, -.8, 0, 1.4, 1, 25, LM) for q = -1, 1, 2 do for i = 0, 3 do l:at(0, -.07, .3 + i * .5, 0, 1, 0, q * 58):m(0, 0, 0, 1, .7, 9 - i, LM) end end l:m(-6, -.3, 13, 2.6, 1.8, 2.4, INK) l:m(5.6, -.3, 5, 2, 1.8, 2, INK)
end
-- rój jako jeden potwór. an: stoi 4, idzie 8 (wielka mrówka z mrówek), piesc 5 (0 rośnie, 1 w górze, 2 zamach, 3 wbita, 4 drży), pila 4, kolo 4, strz 2, lisc 4 (0-1 idzie za liściem, 2 zamach, 3 klapnął), zlewa 4 (kopczyk), klatwa: patrz „sama”
function B.roj(rot, an, f)
	local o = R.model(rot, K)
	if an == "stoi" or an == "idzie" or an == "lisc" then
		local kr_ = an == "idzie" and f / 8 * 2 * pi or an == "lisc" and f % 2 * pi or 0
		local bob = an == "idzie" and abs(sin(kr_)) * .8 or an == "stoi" and ({ 0, .3, .5, .3 })[f + 1] or .3
		-- nogi z mrówek trzymających się za łapki
		for q = -1, 1, 2 do for i = -1, 1 do
			local s = an == "idzie" and sin(kr_ + (i * q + (q > 0 and 1 or 0)) * pi) or 0
			for n = 0, 2 do mro(o, q * (5.4 + n * 1.9), i * (4 + n * .7) + s * n * 1.1, ({ 4.6, 3, .2 })[n + 1] + (s > 0 and s * n * .8 or 0), n + i + 5, q * .4, 0, 0) mro(o, q * (6.2 + n * 1.9), i * (4 + n * .7) + s * n * 1.1, ({ 3.6, 1.6, 0 })[n + 1], n + i + 2, 0, -.4, 0) end
		end end
		local b = o:at(0, 0, (3.4 + bob) * .1)
		bryla(b, 0, 8.4, 0, 10, 9, 8, f, 1) bryla(b, 0, 9, 7.6, 6, 5.6, 2, f, 4) bryla(b, 0, 1, 0, 6.4, 6, 5, f, 2)
		local h = b:at(0, -.7, .24, sin(kr_) * 4, 1, an == "stoi" and bob * 5 - 6 or -6)
		bryla(h, 0, 0, 0, 9, 7, 7, f, 3)
		-- oczy z dwóch jajek, żuwaczki z patyków, czułki z mrówek stojących sobie na głowach
		for q = -1, 1, 2 do kr(h, q * 2.7, -3.8, 3, 3.4, 3.2, PAP) h:m(q * 2.4, -5.8, 3.6, 1.5, .5, 1.9, INK) h:at(q * .27, -.5, .66, 0, 1, 0, q * -18):m(0, 0, 0, 4, 1.6, 1.2, MC) h:at(q * .24, -.42, .08, q * (10 + bob * 14)):m(0, -1.8, 0, 1.3, 4.6, 1.3, PAL.a1pienj) h:at(q * .24, -.42, .08, q * (10 + bob * 14)):m(q * -.8, -3.9, 0, 1.6, 1.1, 1.1, KRE) for n = 0, 2 do mro(h, q * (2 + n * 1.2), -1 - n * 1.5, 7.2 + n * 1.5, n + q + 4, q * .5, -.5, 0) end end
		if an == "lisc" then
			krolowa(b:at(0, .1, .5), f) if f < 2 then lisc(o, -13, 3, -10) elseif f == 2 then lisc(o, -4, 12, 38) else lisc(o, -10, 5, -84) end
		else lektyka(b:at(0, .3, .56 + bob * .02), f) end
	elseif an == "piesc" then
		-- ramię z mrówek i pięść z kciukiem; królowa trzyma się nadgarstka
		local prz, wys = ({ -6, -24, -34, 84, 80 })[f + 1], ({ 7, 15, 17, 12, 12 })[f + 1]
		bryla(o, 0, 0, 0, 13, 12, 3.4, f, 1) bryla(o, 0, 0, 3, 9.6, 9, 2.4, f, 3)
		local a = o:at(0, 0, .4, 0, 1, prz)
		bryla(a, 0, 0, 0, 6.6, 6.6, wys, f, 2)
		local p = a:at(0, 0, wys * .1, 0, 1, f > 2 and 6 or 0)
		p:m(0, 0, -1, 9, 8.6, 1.6, LJ) -- mankiet z liścia
		bryla(p, 0, .6, .4, 12, 9, 10, f, 4)
		for i = 0, 3 do p:m(-4.5 + i * 3, -5.2, 4.4, 2.7, 3.4, 5.6, MR) p:m(-4.5 + i * 3, -6.8, 5, 2.3, .8, 4.4, MJ) p:m(-4.5 + i * 3, -5, 9.6, 2.4, 3, .9, MJ) p:m(-4.5 + i * 3, -7.2, 8, .9, .5, .9, KRE) end
		p:at(-.3, -.72, .28, 0, 1, 0, 62):m(0, 0, 0, 2.6, 2.6, 7, MR) p:at(-.3, -.86, .3, 0, 1, 0, 62):m(0, 0, .6, 1.8, .6, 5.6, MJ)
		krolowa(p:at(0, .64, f > 2 and .5 or .2, 180, .8), f, false)
	elseif an == "pila" then
		-- długa piła ręczna: brzeszczot z mrówek, zęby z żuwaczek, uchwyt i królowa jako kierowniczka
		local b = o:at(0, 0, .34)
		for i = 0, 5 do bryla(b, 0, -1 - i * 5.4, 1, 3, 5.4, 9 - i * .9, (f + i) % 4, i) end
		for i = 0, 11 do b:at(0, (.1 - i * .27), .12, 0, 1, 45):m(0, 0, -1.6, 1.8, 2.4, 2.4, i % 2 == 0 and KRE or PAP) end
		for i = 0, 6 do local q = i / 6 * 2 * pi mro(b, 0, 6 + cos(q) * 4.4, 4 + sin(q) * 4, i, 0, sin(q), 0) mro(b, 1.2, 6 + cos(q) * 4.4, 4 + sin(q) * 4, i + 2, 0, -sin(q), 0) mro(b, -1.2, 6 + cos(q) * 4.4, 4 + sin(q) * 4, i + 4, 0, -sin(q), 0) end
		krolowa(b:at(0, .1, 1, 0, .85), f, false, true)
	elseif an == "kolo" then
		-- koło stoi na sztorc i toczy się w stronę -y; królowa siedzi w środku i zawsze jest głową do góry
		local c = o:at(0, 0, 1.24)
		for i = 0, 11 do local s = c:at(0, 0, 0, 0, 1, i * 30 + f * 7.5) s:m(0, 0, 8, 4.6, 5.6, 4, MC) for q = -1, 1 do mro(s, q * 1.8, 0, 11.4, i + q + 3, 0, -.6, 0) end for q = -1, 1, 2 do mro(s, q * 2.4, 1, 9, i * 2 + q + 2, 0, .5, 0) mro(s, q * 2.4, -1.6, 10, i + q + 4, 0, .5, 0) end if i % 3 == 0 then s:m(0, 0, 2.6, 1.4, 1.4, 6, PAL.a1pienj) end end
		krolowa(c:at(0, -.05, -.34, 0, .74), f)
	elseif an == "strz" then
		-- strzałka na ziemi, jak znak drogowy
		bryla(o, 0, 5, .4, 6.4, 20, 2.4, f, 1) for i = 0, 3 do bryla(o, 0, -6.4 - i * 3, .4, 19 - i * 5.4, 3, 2.6 + i % 2 * .3, f, i + 2) end
		for i = 0, 2 do local z = o:at(0, .9 - i * .55, .32) for q = -1, 1, 2 do z:at(q * .1, 0, 0, q * 40):m(0, 0, 0, 1, 3.4, .8, (i + f) % 3 == 0 and PAP or ZL) end end
		krolowa(o:at(0, 1.2, .3, 0, .9), f, false, true)
	else -- zlewa się w kopczyk: f = coraz wyższy
		local q = f + 1 bryla(o, 0, 0, 0, 20 - q * 2, 18 - q * 2, 2 + q, f, 1) if q > 1 then bryla(o, 0, 0, 1 + q, 14 - q, 12 - q, 1 + q, f, 3) end if q > 2 then bryla(o, 0, 0, 2 + q * 2, 9, 8, q, f, 5) end
		krolowa(o:at(0, 0, .3 + q * .34, 0, .9), f)
	end
	obok(o, an == "piesc" and 9 or an == "zlewa" and 13 or an == "kolo" and 6 or an == "pila" and 8 or 11, f, 9)
	return R.duszek(o, { prog = 1.1, hatch = true })
end
-- królowa bez roju. an: biegnie 4, stoi 4, placze 4, idzie po moście
function B.sama(rot, an, f)
	local o = R.model(rot, 2.1) local bieg = an == "biegnie"
	local b = o:at(0, 0, .16 + (bieg and f % 2 * .06 or 0), 0, 1, bieg and 12 or 0)
	for q = -1, 1, 2 do for i = -1, 1 do local s = bieg and ((f + i + (q > 0 and 1 or 0)) % 2 == 0 and 1.4 or -1.4) or 0 o:m(q * 2.8, i * 2 + 1 + s, 0, 1, 1, 2.4, PAL.a1magc) end end
	krolowa(b, f, an == "placze", an == "placze")
	return R.duszek(o, { prog = .8, hatch = true })
end
-- dziura w ziemi, z której zaraz ktoś wyjdzie
function B.dziura() local o = R.model(0, 2) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 4, sin(a) * 4, 0, 2.6, 2.6, 1 + i % 3 * .5, i % 2 == 0 and PAL.a1glic or PAL.a1gli) end kr(o, 0, 0, 0, 6, .8, PAL.a1mroc) return R.duszek(o, { prog = .9 }) end
-- oddział mrówek z chorągiewką z liścia; f 0-3 biegnie, 4-5 gryzie
function B.oddzial(rot, f)
	local o = R.model(rot, 1.9)
	for i = 0, 8 do local a = i * 2.4 local r = i == 0 and 0 or 2.6 + i % 3 * 1.1 local s = f < 4 and sin(f * pi / 2 + i * 2) or f == 4 and .4 or 1.6 local x, y = cos(a) * r, sin(a) * r - (f > 3 and s or 0)
		local z = max(0, s) * .7 + (i == 0 and 2.4 or 0) o:m(x, y + 1, z, 2.2, 2.2, 1.9, KOL[i % 6 + 1]) o:m(x, y - .8, z + .2, 2.2, 1.9, 2, KOL[(i + 1) % 6 + 1]) for q = -1, 1, 2 do o:m(x + q * .6, y - 1.9, z + 1, .7, .4, .8, PAP) o:m(x + q * 1.4, y + .4, 0, .6, .6, 1 + z, MC) end end
	o:m(0, 1, 4, .7, .7, 7, PAL.a1pienj) o:m(2, 1 + sin(f * 1.6) * .4, 7.6, 4, .8, 3.2, LJ) o:m(4.4, 1 + sin(f * 1.6) * .7, 8.2, 1.4, .8, 1.8, LM)
	return R.duszek(o, { prog = .7, hatch = true })
end
-- przęsło mostu: wisi, potem spada razem z mrówkami (rot 0-7 co 22,5 stopnia, bo most jest symetryczny)
for r = 0, 7 do B.POC["a1klad" .. r] = function(f) local o = R.model(r * 22.5, K) bryla(o, 0, 0, 0, 10, 5.4, 2, f % 4, r + 1) for q = -1, 1, 2 do mro(o, q * 4.4, 0, 2.8, f % 4 + q + 1, 0, 1, 0) o:m(q * 4.8, 0, 2, .8, 6, .8, PAL.a1pienj) end return R.duszek(o, { prog = .8 }) end end
-- maszerująca kolumna ze strzałki
for r = 0, 15 do B.POC["a1kol" .. r] = function(f) return B.oddzial(r * 22.5, f % 4) end end
function B.POC.a1zarno(f) local o = R.model(f * 45, 1.6) mro(o, 0, 0, 2, f, 1, 0, 0) mro(o, 0, 0, 3.6, f + 2, 0, 1, 0) return R.duszek(o, { prog = .5 }) end

-- ---------- lista ----------
B.T = {
	a1milion = { n = "THE MARCHING MILLION", hp = 212000, bije = 3.5, exp = 150, zl = { 300, 395 }, r = 1.9, wys = 6, pas = 9, prog = 30, hoj = 6, od = 30, odr = .01, panc = 30, boss = true, dud = true, kol = { MR, MJ, MC, LJ } },
	a1oddz = { n = "ANT SQUAD", hp = 420, exp = 6, zl = { 1, 4 }, r = 1, wys = 1.6, pas = 3, prog = 99, hoj = 0, od = 40, re = 0, odr = .5, kol = { MR, MJ, LJ } },
}
B.STANY = { "a1piesc", "a1pila", "a1kolo", "a1toczy", "a1most", "a1mostk", "a1strz", "a1marsz", "a1liscb", "a1roz", "a1zbior", "a1sypie" }
local TALIA = {
	{ "a1piesc", "a1piesc", "a1piesc", "a1pila", "a1most", "a1liscb" },
	{ "a1piesc", "a1piesc", "a1piesc", "a1piesc", "a1pila", "a1most", "a1liscb", "a1strz", "a1strz" },
	{ "a1piesc", "a1piesc", "a1piesc", "a1piesc", "a1pila", "a1most", "a1liscb", "a1strz", "a1kolo", "a1kolo" },
}
local GLI, LIS = { PAL.a1gli, PAL.a1glic, PAL.a1glij }, { LJ, LI, LM }
local ROJ = { MR, MJ, MC, PAL.a1czrc }
B.ROJ = ROJ
local G_, Be_ = nil, nil

function B.start(N, RU)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_, Be_ = G, Be
	local stan = Na.stan
	local cCZ, cZL, cLI = O.c(PAL.a1mag), O.c(ZL), O.c(LM)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	-- przez całą walkę mrówki dalej maszerują: co chwila kolumna przecina arenę tam, gdzie zaraz będzie kotek
	local function kolumna(w, m, fa)
		local a = los(0, 360) local x, y = G.kier(a) local X, Y = G.za(w, .7) local r = floor(a / 22.5 + .5) % 16
		Be.pas(X - x * 12, Y - y * 12, a, 24, .95, .95, sila(w, 16, 21), w, function() G.dzwiek("g_kroki", .5, 1.4) end, { kolor = cCZ })
		m.kol = { G.czas() + .62, X - x * 15, Y - y * 15, x, y, r, 0 }
	end
	local function marsz(w, dt, fa, m)
		if m.kol and G.czas() > m.kol[1] + m.kol[7] * .07 then local k = m.kol k[7] += 1 table.insert(poc, { typ = "a1kol" .. k[6], x = k[2], y = k[3], z = 0, vx = k[4] * 30, vy = k[5] * 30, r = 0, t = 0, dl = .95, kto = w, przez = true }) if k[7] >= 6 then m.kol = nil end end
		if gosc() or w.stan == "ryczy" or w.stan == "oglusz" or w.stan == "a1sypie" or w.stan == "a1mostk" or w.stan == "a1marsz" or w.pod then return end
		m.mar = (m.mar or 3) - dt
		if m.mar <= 0 and not m.kol then m.mar = (w.stan == "a1roz" and 1.7 or ({ 3.4, 2.7, 2.2 })[fa]) kolumna(w, m, fa) end
	end
	-- pięść: rośnie z roju i wali tam, gdzie zaraz będzie kotek; z każdą fazą o jeden cios więcej, a po ostatnim zostaje wbita i drży
	local PI = { { 2, .95, .72 }, { 3, .85, .62 }, { 3, .75, .55 } } -- ile ciosów, odstęp, zapowiedź
	function A.a1piesc(w, dt, dx, dy, d, fa)
		local q = PI[fa] local c = .45 + q[2] * w.kro
		if w.kro < q[1] and w.t < c + .12 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
		if w.kro < q[1] and w.t >= c then
			w.kro += 1 local ost = w.kro == q[1] local x, y = G.kier(w.rot) local r = min(6.4, max(3.4, d))
			Be.strefa(w.x + x * r, w.y + y * r, ost and 3.1 or 2.6, q[3], sila(w, ost and 28 or 23, ost and 35 or 28), w, function(X, Y)
				G.wstrzas(ost and 7 or 4) G.dzwiek("uderzenie", .9, ost and .6 or .8) G.dzwiek("g_kamien", .6, 1.2) sypnij(X, Y, 1.9, 14, ROJ, 8) sypnij(X, Y, 1.4, 8, GLI, 6)
				if ost and fa > 1 then Be.fala(X, Y, 2.4, 7.4, 8, sila(w, 15, 19), w, { kolor = cCZ }) end
			end, cCZ)
		end
		if w.t > .45 + q[2] * (q[1] - 1) + q[3] + 1 then stan(w, "stoi") w.odp = .25 end
	end
	-- piła: brzeszczot leży wzdłuż linii i tnie tam i z powrotem; po każdym pociągnięciu przesuwa się o krok w stronę kotka, więc trzeba uciekać dalej w bok albo przejść za uchwyt
	function A.a1pila(w, dt, dx, dy, d, fa)
		local n, co = 2 + fa, fa > 2 and .78 or .95
		if w.t < .5 then w.rot = w.kro == 0 and w.rot or w.rot obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		local t = w.t - .5
		if w.kro < n and t >= w.kro * co then
			w.kro += 1 local x, y = G.kier(w.rot)
			if w.kro > 1 then -- krok w bok, w stronę kotka
				w.rot += math.clamp((G.cel(w, dx, dy) - w.rot + 180) % 360 - 180, -65, 65) x, y = G.kier(w.rot)
				local bok = dx * -y + dy * x local s = math.clamp(bok, -2.4, 2.4) w.x, w.y = G.wolne(w.x - y * s, w.y + x * s) w.x0, w.y0 = w.x, w.y
			else w.x0, w.y0 = w.x, w.y end
			Be.pas(w.x, w.y, w.rot, 11.5, 1.25, co * .72, sila(w, 24, 30), w, function()
				G.wstrzas(4) G.dzwiek("g_trzask", .7, 1.2 + w.kro * .06) for i = 1, 9 do sypnij(w.x0 + x * i * 1.2, w.y0 + y * i * 1.2, .5, 3, GLI, 7) end
			end, { kolor = cCZ })
		end
		-- szarpnięcie piły w chwili cięcia
		if w.kro > 0 and w.x0 then local e = t - (w.kro - 1) * co - co * .72 local x, y = G.kier(w.rot) local p = e > 0 and e < .2 and sin(e / .2 * pi) * 2.6 or e <= 0 and -min(1, (e + co * .72) / .3) * .8 or 0 local X, Y = w.x0 + x * p, w.y0 + y * p if not G.wysokie(X, Y) then w.x, w.y = X, Y end end
		if t > n * co + .25 then stan(w, "stoi") w.odp = .35 end
	end
	-- koło: toczy się po ślimaku od brzegu areny do środka (trzeba dać się minąć); na końcu przewraca się i kręci mu się w głowie
	function A.a1kolo(w, dt, dx, dy, d, fa, m)
		local X, Y = w.x - w.dx, w.y - w.dy if X * X + Y * Y < 1 then X, Y = -dx, -dy end local r = max(.1, sqrt(X * X + Y * Y))
		if w.kro == 0 then w.kro = 1 m.kr = (X * dy - Y * dx) > 0 and 1 or -1 G.dzwiek("g_turla", .8, .9) end
		-- najpierw odjeżdża do brzegu
		local cel = 15.5 w.rot = G.kat(X, Y) local x, y = X / r, Y / r w.x += x * 13 * dt w.y += y * 13 * dt w.faza += dt * 16
		local r2 = sqrt((w.x - w.dx) ^ 2 + (w.y - w.dy) ^ 2) if r2 > cel or G.wysokie(w.x + x * 1.5, w.y + y * 1.5) or w.t > 1.6 then stan(w, "a1toczy") m.a, m.r = math.atan2(w.y - w.dy, w.x - w.dx), r2 m.uk = 0 end
	end
	function A.a1toczy(w, dt, dx, dy, d, fa, m)
		m.uk = max(0, m.uk - dt)
		if w.t < .7 then w.rot = math.deg(m.a) + 90 + m.kr * 90 if w.kro == 0 then w.kro = 1 G.dzwiek("g_kroki", .7, 1.3) end return end -- drży w miejscu, a na ziemi widać tor
		local v = min(17, 11 + w.t * 1.5) m.a += m.kr * v / max(2, m.r) * dt m.r -= (m.r > 5 and 2.1 or 2.8) * dt
		w.x, w.y = w.dx + cos(m.a) * m.r, w.dy + sin(m.a) * m.r w.rot = math.deg(m.a) + 90 + m.kr * 90 w.faza += dt * 20
		if los(0, 1) < dt * 26 then sypnij(w.x, w.y, .6, 1, GLI, 5) end
		if w.kro ~= floor(w.t / .3) + 2 then w.kro = floor(w.t / .3) + 2 G.dzwiek("g_turla", .4, 1.1) G.wstrzas(1.5) end
		if d < 2.2 and m.uk <= 0 and kot.zz < 1.4 then m.uk = 1 local x, y = G.kier(w.rot) G.boli(sila(w, 27, 34), x, y, 13, w) end
		if m.r < 2.2 then G.dzwiek("wielkie", .8, 1.2) G.wstrzas(7) sypnij(w.x, w.y, 2.4, 30, ROJ, 9) Be.fala(w.x, w.y, 1.5, 9, 9, sila(w, 16, 20), w, { kolor = cCZ }) stan(w, "a1sypie") end
	end
	function A.a1sypie(w) if w.t > 1.9 then stan(w, "stoi") w.odp = .4 end end -- przewrócone koło: chwila na bicie
	-- most: łańcuch mrówek nad głową kotka, na ziemi cień; królowa przechodzi na drugą stronę, a most wali się za nią przęsło po przęśle
	function A.a1most(w, dt, dx, dy, d, fa, m)
		if w.t < .45 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		local x, y = G.kier(w.rot)
		if w.kro == 0 then
			w.kro = 1 m.n = max(4, Na.wolno(G, w.x, w.y, x, y, 14)) m.x, m.y = w.x, w.y G.dzwiek("g_kroki", .9, 1.2)
			Be.pas(w.x, w.y, w.rot, m.n, 1.7, 1.5, 0, w, nil, { kolor = cCZ })
			local r = floor(w.rot / 22.5 + .5) % 8 local ile = floor(m.n / 1.35)
			for i = 1, ile do local e = i / (ile + 1) table.insert(poc, { typ = "a1klad" .. r, x = w.x + x * m.n * e, y = w.y + y * m.n * e, z = sin(e * pi) * 3.4 + .4, vx = 0, vy = 0, r = 0, t = 0, dl = .85 + i * .11 + .5, stoi = true, kto = w })
				table.insert(m.prz or {}, i) end
			m.ile, m.pad = ile, 0
		end
		local t = w.t - .45
		-- królowa idzie po moście
		local e = math.clamp((t - .35) / 1.15, 0, 1) if e > 0 and not w.bez then w.bez = true end
		w.x, w.y, w.z = m.x + x * m.n * e * .96, m.y + y * m.n * e * .96, e > 0 and e < 1 and sin(e * pi) * 3.4 + 1 or 0
		-- przęsła spadają po kolei
		while m.pad < m.ile and t > .55 + m.pad * .11 do
			m.pad += 1 local q = m.pad / (m.ile + 1)
			Be.strefa(m.x + x * m.n * q, m.y + y * m.n * q, 1.9, .8, sila(w, 24, 30), w, function(X, Y) sypnij(X, Y, 1.5, 7, ROJ, 7) G.dzwiek("g_kamien", .4, 1.1 + los(0, .3)) G.wstrzas(2) end, cCZ)
		end
		if t > .55 + m.ile * .11 + .8 then w.z = 0 w.x, w.y = G.wolne(w.x, w.y) stan(w, "a1mostk") end
	end
	-- królowa po drugiej stronie, mrówki dopiero do niej wracają: świetna chwila na bicie
	function A.a1mostk(w, dt, dx, dy, d, fa)
		w.bez = true obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.kro < 8 and w.t > .5 + w.kro * .1 then w.kro += 1 local a = los(0, 2 * pi) table.insert(poc, { typ = "a1zarno", x = w.x, y = w.y, z = .3, X0 = w.x + cos(a) * 6, Y0 = w.y + sin(a) * 6, X = w.x, Y = w.y, t = 0, dl = .5, kto = w }) end
		if w.t > 1.5 then stan(w, "a1zbior") end
	end
	-- strzałka: kręci się jak wskazówka, staje i cały pułk maszeruje w tę stronę szerokim frontem; bezpiecznie jest za nią i z boku. W trzeciej fazie idą dwa razy
	function A.a1strz(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 m.cel = G.cel(w, dx, dy) + los(-10, 10) m.obr = 540 + los(0, 180) G.dzwiek("g_grzechot", .7, 1.3) end
		local e = min(1, w.t / 1.15) w.rot = m.cel + (1 - e) ^ 2 * m.obr * (m.kr2 or 1)
		if floor(e * 12) ~= m.tik and e < 1 then m.tik = floor(e * 12) G.dzwiek("klik", .6, .8 + e * .5) end
		if e >= 1 then stan(w, "a1marsz") m.kr2 = -(m.kr2 or 1) end
	end
	function A.a1marsz(w, dt, dx, dy, d, fa, m)
		local zap = fa > 2 and .6 or .75
		if w.kro == 0 then
			w.kro = 1 G.dzwiek("g_kroki", .9, .9) G.dzwiek("werbel", .5, 1.3)
			Be.stozek(w.x, w.y, w.rot, 38, 19, zap, sila(w, 26, 32), w, function() G.wstrzas(5) G.dzwiek("g_kroki", 1.1, 1.5) end, { od = 0, kolor = cCZ })
		end
		if w.kro == 1 and w.t > zap - .12 then
			w.kro = 2 local n = 0
			for k = 0, 2 do for i = -3, 3 do local a = w.rot + i * 10.5 + (k % 2) * 5 local x, y = G.kier(a) n += 1
				table.insert(poc, { typ = "a1kol" .. floor(a / 22.5 + .5) % 16, x = w.x + x * (2 + k * 1.6), y = w.y + y * (2 + k * 1.6), z = 0, vx = x * 17, vy = y * 17, r = 0, t = 0, dl = 1, kto = w }) end end
		end
		if w.t > zap + .85 then m.raz = (m.raz or 0) + 1 if fa > 2 and m.raz % 2 == 1 then stan(w, "a1strz") else stan(w, "stoi") w.odp = .4 end end
	end
	-- packa: rój chowa się za liściem (z przodu nie da się go trafić), idzie na kotka, a potem liść klapie na płasko
	function A.a1liscb(w, dt, dx, dy, d, fa)
		local ID = 1.7
		if w.t < ID and w.kro == 0 then
			w.tar = true obrot(w, G.cel(w, dx, dy), 95 * dt) if d > 3 then gonKota(w, dx, dy, 5.2 + fa * .5, dt) w.faza += dt * 6 end
			if w.t > .5 and d < 4 then w.t = ID end
		elseif w.kro == 0 then
			w.kro = 1 w.tar = nil w.t = ID w.ku = (w.ku or 0) + 1
			Be.pas(w.x, w.y, w.rot, 8.4, 3.2, .75, sila(w, 27, 33), w, function()
				local x, y = G.kier(w.rot) G.wstrzas(6) G.dzwiek("g_p2klask", 1, .6) G.dzwiek("szmata", 1, .6) for i = 1, 7 do for s = -1, 1 do sypnij(w.x + x * i * 1.2 - y * s * 2, w.y + y * i * 1.2 + x * s * 2, .6, 2, LIS, 6) end end
				if fa > 1 then for s = -1, 1, 2 do Be.fala(w.x + x * 4.5 - y * s * 2.4, w.y + y * 4.5 + x * s * 2.4, 1, 6.5, 9, sila(w, 13, 17), w, { kolor = cLI, rot = w.rot + s * 90, luk = 50 }) end end
			end, { kolor = cCZ })
		end
		if w.kro == 1 and w.t > ID + 1.55 then w.ku = 0 stan(w, "stoi") w.odp = .3 end
	end
	-- rozbity rój: oddziały biegają same, królowa ucieka. Zdążyć rozdeptać wszystkie = długie ogłuszenie
	function A.a1roz(w, dt, dx, dy, d, fa, m)
		w.bez = true
		if w.kro == 0 then
			w.kro = 1 m.zyw = 4 + fa G.dzwiek("g_pop", 1, .6) sypnij(w.x, w.y, 2.6, 34, ROJ, 10) Na.napis(G, "SQUASH EVERY SQUAD!", PAL.a1magj, 2.4)
			if not gosc() then
				local a0 = los(0, 2 * pi)
				for i = 1, m.zyw do local a = a0 + i / m.zyw * 2 * pi local v = G.nowy("a1oddz", w.x + cos(a) * 3.4, w.y + sin(a) * 3.4, w.mo) v.zly, v.pan, v.bezl = true, w, true v.odp = .4 + i * .15 end
			end
		end
		local zywe = 0 for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and v.typ == "a1oddz" then zywe += 1 if w.t > 7.5 then v.wraca = true end end end
		if zywe == 0 and w.t > .6 then
			Na.kasuj(G, w, "a1oddz") G.dzwiek("rozbicie", .8, .8) G.dzwiek("g_wycie", .5, 1.7) Na.napis(G, "NO ARMY LEFT!", PAL.zloto, 2.2) stan(w, "oglusz") w.ile = 2.7 return
		end
		-- królowa biegnie od kotka, ale trzyma się areny
		local X, Y = w.x - w.dx, w.y - w.dy local r = sqrt(X * X + Y * Y)
		if w.t < 7.5 then
			local u, v = -dx, -dy if r > 12 then u, v = -X - dy * .6, -Y + dx * .6 end
			if d < 9 or r > 12 then w.rot = G.kat(u, v) idz(w, u, v, 5.6, dt) w.faza += dt * 9 else obrot(w, G.kat(dx, dy), 300 * dt) end
		else obrot(w, G.kat(dx, dy), 300 * dt) if w.t > 9.6 then Na.kasuj(G, w, "a1oddz", function(v) sypnij(v.x, v.y, 1, 8, ROJ, 5) end) stan(w, "a1zbior") end
			local daleko = false for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and v.typ == "a1oddz" then daleko = true end end if not daleko then stan(w, "a1zbior") end end
	end
	-- rój zbiera się wokół królowej i rośnie
	function A.a1zbior(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 w.bez = nil m.hp0 = w.hp Be.strefa(w.x, w.y, 4.6, .8, sila(w, 17, 22), w, function(X, Y) G.wstrzas(4) G.dzwiek("g_kroki", .8, .7) sypnij(X, Y, 3, 20, ROJ, 7) end, cCZ) G.dzwiek("g_nozki", .7, 1.2) end
		if w.t > .95 then stan(w, "stoi") w.odp = .35 end
	end
	function RU.a1oddz(w, dt, dx, dy, d)
		w.t += dt local p = w.pan
		if p and p.hp <= 0 then w.hp, w.umar, w.t = 0, true, 0 return end
		if w.wraca and p then local X, Y = p.x - w.x, p.y - w.y w.stan = "idzie" w.rot = G.kat(X, Y) idz(w, X, Y, 9, dt) if X * X + Y * Y < 4 then sypnij(w.x, w.y, .8, 6, ROJ, 5) Na.zgas(G, w) end return end
		if w.stan == "a1gryz" then
			if w.t < .42 then obrot(w, G.cel(w, dx, dy), 300 * dt) elseif w.kro == 0 then w.kro = 1 w.sx, w.sy = G.kier(w.rot) G.dzwiek("rzskora", .4, 1.7) end
			if w.kro == 1 and w.t < .62 then G.rusz(w, w.sx * 11 * dt, w.sy * 11 * dt) if d < 1.6 then w.kro = 2 G.boli(sila(w, 13, 17), w.sx, w.sy, 5, w) end end
			if w.t > .9 then stan(w, "stoi") w.odp = los(.2, .6) end
			return
		end
		w.odp = max(0, (w.odp or .5) - dt) obrot(w, G.cel(w, dx, dy), 420 * dt)
		if d < 3 and w.odp <= 0 then stan(w, "a1gryz") return end
		if d > 1.7 then w.stan = "idzie" local a = sin(G.czas() * 4 + (w.faza or 0)) * .7 gonKota(w, dx - dy * a, dy + dx * a, 5.6, dt) else w.stan = "stoi" end
	end
	RU.a1milion = Na.boss({ N = N, A = A, TALIA = TALIA, blisko = { a1piesc = 8 }, rykT = 1, ogl = 2,
		zawsze = function(w, dt, dx, dy, d, fa, m) if m.ruszyl then marsz(w, dt, fa, m) end end,
		pasuje = function(w, s, d) if s == "a1most" then return d > 3.5 elseif s == "a1pila" then return d < 11 end return true end,
		zajety = function(w) return w.stan == "a1roz" or w.stan == "a1zbior" or w.stan == "a1most" or w.bez end,
		czysc = function(w) w.tar, w.z = nil, 0 Na.posprzataj(Be, w) end,
		ryk = function(w) G.dzwiek("wielkie", 1, 1.4) G.dzwiek("g_nozki", 1, .7) G.wstrzas(7) G.krag(w.x, w.y, 6, .6, cCZ) end,
		po = function(w) stan(w, "a1roz") end,
		wstal = function(w) if w.bez then stan(w, "a1zbior") end end,
		idz = function(w, dt, dx, dy, d, r, fa, m)
			m.hp0, m.ruszyl = m.hp0 or w.hp, true
			if w.hp < m.hp0 - w.mhp * .24 then m.hp0 = w.hp stan(w, "a1roz") return end -- oberwał za mocno: rozłazi się
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 4.6 + fa * .4 + (d > 9 and 1.6 or 0), dt) else w.stan = "stoi" end
		end })
end

-- ---------- rysowanie ----------
function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a1oddz" then local f = st == "a1gryz" and 4 + (t > .42 and 1 or 0) or floor((w.faza or 0) * 1.2) % 4 return duszek(`a1odd{r}{f}`, B.oddzial, r * 22.5, f) end
	if w.pod then return duszek("a1dziura", B.dziura) end
	if w.bez then local an, f = "stoi", floor(czas * 4) % 4 if st == "oglusz" then an, f = "placze", floor(czas * 5) % 4 elseif st == "a1roz" or st == "a1most" then an, f = "biegnie", floor(czas * 10) % 4 end return duszek(`a1kro{an}{r}{f}`, B.sama, r * 22.5, an, f) end
	local fa = min(3, max(1, w.fazaB or 1))
	local an, f = "stoi", floor(czas * 3.4) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8
	elseif st == "a1piesc" then
		an = "piesc" local q = ({ { 2, .95, .72 }, { 3, .85, .62 }, { 3, .75, .55 } })[fa]
		local i = 0 while i < q[1] - 1 and t > .45 + q[2] * i + q[3] + .2 do i += 1 end local e = t - (.45 + q[2] * i + q[3])
		f = t < .2 and 0 or e < -.22 and 1 or e < -.04 and 2 or e < .1 and 3 or 4
	elseif st == "a1pila" then an, f = "pila", floor(czas * 8) % 4
	elseif st == "a1kolo" or st == "a1toczy" then an, f = "kolo", floor(w.faza) % 4
	elseif st == "a1strz" or st == "a1marsz" then an, f = "strz", floor(czas * 6) % 2
	elseif st == "a1liscb" then an = "lisc" f = t < 1.7 and floor(czas * 6) % 2 or t < 1.7 + .66 and 2 or 3
	elseif st == "a1most" then an, f = "zlewa", 2
	elseif st == "a1zbior" then an, f = "zlewa", min(3, floor(t / .24))
	elseif st == "a1sypie" or st == "oglusz" then an, f = "zlewa", floor(czas * 4) % 2
	elseif st == "ryczy" then an, f = "zlewa", 3 elseif st == "scena" then an, f = "zlewa", min(3, floor(t)) end
	return duszek(`a1mil{an}{r}{f}`, B.roj, r * 22.5, an, f)
end
function B.zadania(d)
	for r = 0, 15 do for f = 0, 5 do d(`a1odd{r}{f}`, B.oddzial, r * 22.5, f) end for an, n in { stoi = 4, idzie = 8, piesc = 5, zlewa = 4 } do for f = 0, n - 1 do d(`a1mil{an}{r}{f}`, B.roj, r * 22.5, an, f) end end end
	for r = 0, 15 do for an, n in { pila = 4, kolo = 4, strz = 2, lisc = 4 } do for f = 0, n - 1 do d(`a1mil{an}{r}{f}`, B.roj, r * 22.5, an, f) end end for _, an in { "stoi", "biegnie", "placze" } do for f = 0, 3 do d(`a1kro{an}{r}{f}`, B.sama, r * 22.5, an, f) end end end
end
-- tor koła: kropki na ziemi, po których zaraz przejedzie
function B.podloga(ekran)
	if not G_ then return end
	for _, w in G_.wrogowie do if w.typ == "a1milion" and w.hp > 0 and w.stan == "a1toczy" then
		local X, Y = w.x - w.dx, w.y - w.dy local r, a = sqrt(X * X + Y * Y), math.atan2(Y, X) local s = sin(math.rad(w.rot) - a - pi / 2) -- kierunek jazdy
		local x, y = G_.kier(w.rot) s = (X * y - Y * x) > 0 and 1 or -1
		for i = 1, 14 do local e = i * .16 + (G_.czas() * .8 % .16) a += 0 local b = a + s * e * min(1.6, 13 / max(r, 3)) * .9 local q = max(2, r - i * .32) local PX, PY = ekran(w.dx + cos(b) * q, w.dy + sin(b) * q) O.krag(PX, PY, .75 - i * .02, i % 2 == 0 and .7 or 0, O.c(i < 8 and PAL.czer or PAL.a1mag)) end
	end end
end
function B.duszki() end

-- ---------- wejście: jedna mrówka, potem kolumny ze wszystkich stron zlewają się w potwora ----------
B.SCENKI.a1milion = { dl = 4.4, im = 2.7, f = function(w, t, N)
	local G = N.G w.rot = 45
	if t < 2.2 then
		w.pod, w.stan = true, "scena"
		-- pierwsza mrówka idzie sama i gwiżdże
		if N.raz("jedna") then table.insert(G.poc(), { wy = true, typ = "a1kol2", x = w.x - 4.4, y = w.y + 4.4, z = 0, vx = 5, vy = -5, r = 0, t = 0, dl = .85, kto = w }) end
		if t > .95 and N.raz("gwizd") then G.dzwiek("pisk", .8, 1.8) end
		if t > 1.15 and N.raz(floor(t / .13)) then
			G.dzwiek("g_kroki", .5, .8 + t * .2) G.wstrzas(1 + t)
			for i = 0, 3 do local a = floor(t / .13) * .7 + i * pi / 2 local r = 10 local rr = floor((math.deg(a) - 90) / 22.5 + .5) % 16 table.insert(G.poc(), { wy = true, typ = "a1kol" .. rr, x = w.x + cos(a) * r, y = w.y + sin(a) * r, z = 0, vx = -cos(a) * 14, vy = -sin(a) * 14, r = 0, t = 0, dl = .68, kto = w }) end
		end
	elseif t < 3 then
		w.pod, w.stan, w.t = nil, "a1zbior", t - 2.2
		if N.raz(floor(t / .2)) then G.dzwiek("g_nozki", .7, .8 + (t - 2.2) * .5) N.pyl(w.x, w.y, 2.2, 12, ROJ, 7) end
	else N.ryk(w, "ryk", 1.5) if t > 3.25 then w.stan = "stoi" end if N.raz("rog") then G.dzwiek("werbel", .8, 1.2) end end
end }

-- ---------- koniec: rój się rozłazi na wszystkie strony, a królowa wychodzi z białą chorągiewką ----------
B.SMIERC.a1milion = { dl = 3.6, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.rot, w.z, w.tar, w.pod = 45, 0, nil, nil
	if N.raz("bok") then w.bokS = (G.kot.x + G.kot.y - w.sx - w.sy) > 0 and -1 or 1 end
	local s = w.bokS * 3.6 * min(1, max(0, t - .4) / 1.2) w.x, w.y = w.sx + s, w.sy + s
	if t < 1.1 then
		w.bez, w.stan, w.t = nil, "a1sypie", t
		if N.raz(floor(t / .16)) then G.dzwiek("g_nozki", .6, 1.5 - t * .5) G.wstrzas(4) N.pyl(w.x, w.y, 2.4, 14, ROJ, 8, 1) end
	else
		w.bez, w.stan = true, "oglusz"
		if N.raz("ucieka") then
			G.dzwiek("rozpad", 1, 1.2) G.dzwiek("g_kroki", 1.1, 1.6) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 40, ROJ, 11, 2)
			for i = 0, 15 do local a = i * pi / 8 local x, y = sin(i * pi / 8), -cos(i * pi / 8) table.insert(G.poc(), { wy = true, typ = "a1kol" .. i, x = w.x + x, y = w.y + y, z = 0, vx = x * 30, vy = y * 30, r = 0, t = 0, dl = .55, kto = w, przez = true }) end
		end
		if t > 1.7 and N.raz("placz") then G.dzwiek("g_wycie", .5, 1.8) end
		if t > 2.8 and N.raz("puk") then G.dzwiek("g_pop", .9, 1.4) end
	end
end }

-- ---------- dźwięki ----------
B.GLOSY = {
	P = { a1oddz = { cz = { "g_nozki", .3, 1.6 }, at = { "rzskora", .5, 1.7 } } },
	B = { a1milion = { ryczy = { "g_nozki", 1.2, .7 }, scena = { "g_owad", .6, 1.2 }, a1piesc = { "g_nozki", .8, .9 }, a1pila = { "g_grzechot", .9, .8 }, a1toczy = { "g_turla", .8, .9 }, a1most = { "g_owad", .8, 1.1 }, a1strz = { "g_grzechot", .6, 1.4 }, a1liscb = { "g_liscie", 1, .8 }, a1roz = { "g_smiechK", .6, 1.6 }, a1zbior = { "g_owad", .9, .8 }, oglusz = { "g_wycie", .6, 1.8 } } },
}
return B
