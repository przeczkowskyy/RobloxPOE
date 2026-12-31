--!native
--!optimize 2
-- TOURNAMENT GREEN, część druga: wygląd potworów i rzeczy krainy. Zachowanie jest w Sre1.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre1n)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local CZ, CC, CJ, NI, NC, NJ, ZO, ZC = PAL.s1czer, PAL.s1czerc, PAL.s1czerj, PAL.s1nieb, PAL.s1niebc, PAL.s1niebj, PAL.s1zolt, PAL.s1zoltc
local ZI, ZD, ZJ, FI, FC, FJ, BI, BC = PAL.s1zie, PAL.s1ziec, PAL.s1ziej, PAL.s1fio, PAL.s1fioc, PAL.s1fioj, PAL.s1bial, PAL.s1bialc
local DR, DC, DJ, ST, SC, SJ, SI, SA = PAL.s1drew, PAL.s1drewc, PAL.s1drewj, PAL.s1stal, PAL.s1stalc, PAL.s1stalj, PAL.s1siano, PAL.s1sianoc
local kr, tar, oko, nogi, reka, chod, dus = H.kr, H.tar, H.oko, H.nogi, H.reka, H.chod, H.d

-- mysz giermek z wiadrem na głowie. an: stoi 4, idzie 8, tnie 5 (0-2 zamach, 3-4 cios), slepy 4 (wiadro przekręcone tyłem)
function M.mysz(rot, an, f)
	local o = R.model(rot, 1.4)
	local F, FJ_, s, bob, prze, l, p, wr, wz = PAL.popiel, PAL.popielb, 0, 0, 3, -20, -30, 0, 0
	if an == "tnie" then prze = ({ -4, -10, -14, 20, 12 })[f + 1] p = ({ -90, -140, -165, -30, -10 })[f + 1] l = ({ -20, -10, 0, 30, 20 })[f + 1] bob = ({ 0, .5, .8, -.8, -.3 })[f + 1]
	elseif an == "slepy" then s = sin(f / 4 * 2 * pi) bob = abs(s) * .8 prze = -4 l, p, wr, wz = -84 + s * 16, -84 - s * 16, 180, -1 else s, bob = chod(an, f) l, p = l + s * 26, p - s * 20 if an == "idzie" then prze = 8 end end
	nogi(o, 1.7, s, 1.8, 2.4, FJ_, PAL.roz, 3.2)
	H.lina(o, 0, 2.6, 3, s * 3, 8, 3 + bob, 1.6, 6, .9, PAL.roz)
	local b = o:at(0, 0, (2.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 5.4, 4.4, 4.6, F) for q = -1, 1, 2 do b:m(q * 1.5, -.2, -.5, 3, 4.6, 4.6, q > 0 and CZ or BI) b:m(q * 1.5, -.2, -1.2, 1.6, 4.6, .8, q > 0 and CZ or BI) end b:m(0, -.2, .6, 6.2, 4.8, .8, DC) b:m(0, -2.6, .5, 1.2, .5, 1, ZLO)
	-- wiadro: szpara na oczy, ucho pod brodą, piórko
	local h = b:at(0, -.03, .46 + wz * .1, wr, 1, 0, an == "slepy" and s * 10 or 0)
	for q = -1, 1, 2 do tar(h, q * 3.6, .8, 4.8, 3.6, .9, F) tar(h, q * 3.6, .3, 4.8, 2.2, .9, PAL.roz) end
	h:m(0, 0, 0, 5.6, 5.2, 1.4, F) h:m(0, -3, .2, 1.4, 1.4, 1, FJ_) h:m(0, -3.8, .5, .8, .6, .7, INK)
	h:m(0, 0, 1, 7, 6.6, 1, SJ) h:m(0, 0, 1.6, 6.4, 6, 4.4, ST) h:m(0, 0, 5.8, 5.6, 5.2, .9, SC) h:m(0, 0, 3.6, 6.7, 6.3, .5, SC)
	h:m(0, -3.1, 2, 5.4, .4, 1.4, INK) for q = -1, 1, 2 do h:m(q * 1.4, -3.3, 2.1, 1.3, .4, 1.1, PAP) h:m(q * 1.3, -3.5, 2.2, .6, .4, .8, INK) end
	h:m(0, 1, 6.6, .8, 2.6, 2.4, CZ) h:m(0, 2.4, 6, .8, 1.6, 2, CJ)
	local a = reka(b, -1, 3.2, 3.6, l, 8, F, PAL.roz, 1.7, 3.4) local t = a:at(0, -.08, 0, 0, 1, -l) tar(t, 0, -.8, 0, 5.4, .7, DR) tar(t, 0, -1.1, 0, 4.2, .6, DJ) tar(t, 0, -1.4, 0, 1.4, .7, SC)
	if an ~= "slepy" or f % 2 == 0 then a = reka(b, 1, 3.2, 3.6, p, 8, F, PAL.roz, 1.7, 3.4) else a = reka(b, 1, 3.2, 3.6, p, 14, F, PAL.roz, 1.7, 3.4) end
	a:m(0, -.6, -.4, .9, 2.4, .9, DC) a:m(0, -1.8, -.8, 3.2, .7, 1.6, DC) a:m(0, -5, -.3, 1.3, 6, .8, DJ) a:m(0, -8.2, -.2, .8, .8, .6, DJ)
	return dus(o, { prog = .45 })
end

-- pędzelek z piór ogona koguta
local function pioropusz(b, y, z, od, k) for i, c in k do b:at(0, y * .1, z * .1, (i - (#k + 1) / 2) * 9, 1, od + i * 13):m(0, 0, 0, 1.4, 1, 7 - i * .5, c) end end
-- kogut rycerz z kopią. an: stoi 4, idzie 8, mierzy 2 (drapie ziemię), szarza 8, wbity 2 (kopia w ziemi, kogut do góry nogami na jej końcu)
function M.kogut(rot, an, f)
	local o = R.model(rot, 1.55)
	local s, bob, prze, gl = 0, 0, 0, 0
	if an == "wbity" then
		o:at(0, -.9, 0, 0, 1, 34):m(0, 0, -1, 1.2, 1.2, 13, DJ) o:m(0, -8, 0, 4, 4, .6, PAL.s1trawc)
	elseif an == "mierzy" then prze, gl, s = 12, -10, f == 0 and .8 or -.6 elseif an == "szarza" then s, bob = sin(f / 8 * 2 * pi), abs(cos(f / 8 * 2 * pi)) * 1.6 prze, gl = 16, -14 else s, bob = chod(an, f) prze = an == "idzie" and 5 or 0 gl = an == "idzie" and s * 8 or bob * 3 end
	local b
	if an == "wbity" then b = o:at(0, .1, .74, 0, 1, 120 + f * 8) for q = -1, 1, 2 do b:at(q * .2, .1, .02, 0, 1, 190 + q * f * 14):m(0, 0, 0, 1, 1, 5.4, ZO) end
	else for q = -1, 1, 2 do local k = -s * q * 2.4 o:m(q * 1.9, k, max(0, s * q) * 1.8 + .8, 1, 1, 3.4, ZO) o:m(q * 1.9, k - .9, max(0, s * q) * 1.8, 2.4, 3, .8, ZO) end b = o:at(0, 0, (4 + bob) * .1, 0, 1, prze) end
	b:m(0, .2, 0, 6, 7.4, 5, BI) b:m(0, -.6, .6, 6.8, 5, 3.6, BI) b:m(0, 2.4, 3, 4.4, 4, 2.6, BI)
	-- kropierz w szachownicę
	for q = -1, 1, 2 do for i = 0, 3 do b:m(q * 3.5, -2.4 + i * 1.7, 1.8 + (i % 2) * 0, .7, 1.7, 1.8, i % 2 == 0 and NI or ZO) b:m(q * 3.5, -2.4 + i * 1.7, 0, .7, 1.7, 1.8, i % 2 == 0 and ZO or NI) end end b:m(0, .2, 4.8, 5, 5.4, .6, NI) b:m(0, .2, 5.2, 3.4, 3.4, .8, DC)
	pioropusz(b, 4, 3.4, -78, { NI, ZI, CZ, ZI, NI })
	-- szyja, głowa z grzebieniem i podniesioną przyłbicą
	local n = b:at(0, -.3, .4, 0, 1, gl) n:m(0, 0, 0, 3.6, 3.4, 4.4, BI) n:m(0, 0, 1.2, 4, 3.8, .9, ZLO)
	local h = n:at(0, -.03, .42) h:m(0, 0, 0, 3.8, 4, 3.6, BI) h:m(0, .2, 2, 4.2, 4.2, 1.8, ST) h:m(0, -1.6, 3.2, 4.4, 1.8, 1, SJ) h:m(0, -2.6, .8, 1.6, 2.2, 1, ZO) h:m(0, -2.4, .4, 1.4, 1.6, .5, ZC) h:m(0, -1.9, -1.2, 1.2, .9, 1.8, CZ) for i = 0, 2 do h:m(0, -1 + i * 1.3, 3.8, .9, 1.2, 2.2 - abs(i - 1) * .5, CZ) end
	for q = -1, 1, 2 do if an == "wbity" then H.iks(h, q * 2, -1, 1.6, 1.4) else h:m(q * 1.95, -.9, 1, .4, 1.2, 1.2, PAP) h:m(q * 2.1, -1.1, 1.1, .4, .6, .8, INK) end end
	-- skrzydło z tarczą i kopia pod pachą
	b:m(-3.8, 0, 2.2, .8, 3.4, 3.4, SJ) b:m(-4.1, 0, 2.8, .6, 2.2, 2.2, CZ)
	if an ~= "wbity" then
		local a = b:at(.42, 0, .3, 0, 1, (an == "stoi" or an == "idzie") and -52 - bob * 4 or -prze) for i = 0, 6 do a:m(0, 3 - i * 2.6, 0, 1.3, 2.62, 1.3, i % 2 == 0 and CZ or BI) end a:m(0, -1.4, -.7, 2.8, .9, 2.8, ST) a:m(0, -15, .2, .9, 1.6, .9, SJ)
	end
	b:m(3.4, .4, 1.8, 1.2, 3.8, 3, BC)
	return dus(o, { prog = .5 })
end
-- kaczor z lutnią. an: stoi 4, idzie 8, gra 4
function M.bard(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob = chod(an, f, .6) local gl, re_ = 0, 0
	if an == "gra" then bob = ({ 0, 1, .2, 1.2 })[f + 1] gl = ({ -14, -26, -10, -22 })[f + 1] re_ = f % 2 end
	nogi(o, 1.8, s, 1.2, 2, ZO, ZO, 3.6)
	local b = o:at(0, 0, (2 + bob) * .1, 0, 1, an == "gra" and -6 or 4, an == "idzie" and s * 9 or 0)
	b:m(0, .4, 0, 6.4, 7, 4.6, PAL.s1jez) b:m(0, -.6, .4, 6.8, 5, 3.6, PAL.s1jezj) b:m(0, 4, 2.6, 3, 2.6, 2, PAL.s1jezc) b:m(0, 5, 3.8, 1.6, 1.6, 1.6, INK) b:m(0, .2, 4, 5.4, 5.2, .9, FI) b:m(0, 1.6, .6, 7, 4.4, 3.6, FI) b:m(0, 3.4, -.4, 6.2, .8, 4.6, FC)
	local n = b:at(0, -.12, .44, 0, 1, gl) n:m(0, 0, 0, 3.4, 3.4, 1.2, BI) n:m(0, 0, .8, 3, 3, 3, ZD)
	local h = n:at(0, -.03, .34) h:m(0, 0, 0, 4.6, 4.6, 4, ZI) h:m(0, .2, 3.6, 3.6, 3.6, .8, ZI) h:m(0, -2.9, .5, 3, 2.4, .9, ZO) h:m(0, -2.8, an == "gra" and -.8 or -.1, 2.6, 2, .7, ZC) if an == "gra" then h:m(0, -2.4, 0, 2.2, 1, .6, CC) end
	for q = -1, 1, 2 do oko(h, q * 1.4, -2.4, 1.7, 1.4, 1.5, an == "gra" and f % 2 == 1) end
	h:m(0, .3, 3.9, 6.4, 5.8, .8, FC) h:m(-.4, .6, 4.6, 4.4, 4.2, 1.6, FI) h:m(0, .3, 4.5, 4.7, 4.5, .5, ZLO) h:at(.2, .1, .5, 0, 1, -40, 20):m(0, 0, 0, 1, .7, 4.6, CJ)
	-- lutnia
	local a = b:at(0, -.42, .24, 0, 1, 0, 62) tar(a, 0, 0, -.4, 4.8, 1.8, DR) tar(a, 0, -1, -.4, 4, .5, DJ) tar(a, 0, -1.3, -.4, 1.4, .3, INK) a:m(0, -.6, 1.6, 1, .9, 5.4, DC) a:m(0, -.2, 6.6, 1.6, 1.6, 1.2, DC) for i = -1, 1 do a:m(i * .3, -1.5, -2, .14, .2, 8, PAP) end
	reka(b, 1, 3.3, 3.4, -50 - re_ * 18, -18, PAL.s1jez, PAL.s1jezj, 1.6, 3) reka(b, -1, 3.3, 3.4, -64, -10, PAL.s1jez, PAL.s1jezj, 1.6, 3)
	return dus(o, { prog = .45 })
end
-- namiot na nóżkach. an: stoi 4, idzie 8, skok 3 (przysiad, leci, plask), piesc 4 (rozchyla się, wystrzela rękawicę, zwija)
function M.namiot(rot, an, f)
	local o = R.model(rot, 1.9)
	local s, bob, w, h, otw, pi_ = 0, 0, 1, 1, .5, 0
	if an == "skok" then w, h, bob = ({ 1.14, .9, 1.24 })[f + 1], ({ .8, 1.14, .66 })[f + 1], f == 1 and 1.6 or -1 elseif an == "piesc" then w, h = ({ .92, 1.06, 1.02, 1 })[f + 1], ({ 1.08, .96, 1, 1 })[f + 1] otw = 1 pi_ = ({ 0, 13, 17, 6 })[f + 1] else s, bob = chod(an, f, .5, 1.2) w = 1 + bob * .02 h = 1 - bob * .02 end
	for q = -1, 1, 2 do local z = max(0, s * q) * 1.8 + (an == "skok" and f == 1 and 1 or 0) o:m(q * 2.2, -s * q * 2, z + 1, 1.8, 1.8, 2.6, FJ) o:m(q * 2.2, -s * q * 2 - .8, z, 2.6, 4, 1.4, DC) o:m(q * 2.2, -s * q * 2 - 2.6, z + .6, 1.4, 1, 1.4, ZLO) end
	local b = o:at(0, 0, (2.6 + bob) * .1, 0, 1, an == "idzie" and 4 or 0, s * 7)
	local r, sc = 6 * w, 6 * h
	b:m(0, 0, 0, r * 1.6, r * 1.6, sc, INK)
	for i = 0, 11 do
		local a = i * 30 local przod = abs((a + 180) % 360 - 180) < 16
		if not przod then b:at(0, 0, 0, a):m(0, -r + .4, 0, r * .56, .9, sc, i % 2 == 0 and BI or CZ) end
		b:at(0, 0, 0, a):m(0, -r - .2, sc - 1, r * .58, .9, 1.4, i % 2 == 0 and CZ or BI) b:at(0, 0, 0, a):m(0, -r - .2, sc - 1.8, r * .28, .8, 1, i % 2 == 0 and CZ or BI)
	end
	for q = -1, 1, 2 do b:at(q * r * .05 * (1 + otw), 0, 0, q * -14 * otw):m(0, -r + .2, 0, r * .3, .9, sc - .6, q > 0 and CZ or CZ) end
	-- oczy w ciemności
	if pi_ == 0 then for q = -1, 1, 2 do b:m(q * 1.1, -r * .86, sc * .46, 1.4, .4, f % 4 == 3 and an == "stoi" and .4 or 1.7, ZO) b:m(q * 1, -r * .86 - .3, sc * .46 + .2, .6, .3, f % 4 == 3 and an == "stoi" and .2 or 1.1, INK) end end
	kr(b, 0, 0, sc, r * 2.1, .7, ZLO)
	for j = 0, 3 do local rr = r * ({ 1.08, .82, .54, .27 })[j + 1] local gr = r * .3 kr(b, 0, 0, sc + .6 + j * 1.7 * h, (rr - gr) * 2, 1.7 * h, CC) for i = 0, 11 do b:at(0, 0, (sc + .6 + j * 1.7 * h) * .1, i * 30):m(0, -rr + gr * .5, 0, rr * .54, gr, 1.8 * h, i % 2 == 0 and CZ or BI) end end
	local cz = sc + .6 + 6.6 * h b:m(0, 0, cz, .7, .7, 3.6, DC) kr(b, 0, 0, cz - .2, 2, .8, ZLO) for i = 0, 2 do b:m(1 + i * 1.1, (f % 2) * .4, cz + 1.4 + i * .3, 1.1, .5, 2 - i * .6, NI) end
	if pi_ > 0 then local n = floor(pi_ / 1.6) for i = 0, n do b:m(i % 2 == 0 and .5 or -.5, -r - i * 1.6, sc * .4 + (i % 2) * .8, 2, .7, 1.4, SC) end local y = -r - pi_ - 1.4 b:m(0, y, sc * .4 - 1.4, 4.4, 4, 4, CZ) b:m(0, y - 1.8, sc * .4 - 1, 3.8, 1.6, 3.2, CJ) b:m(2.4, y + .4, sc * .4 - .6, 1.4, 2.4, 2, CZ) b:m(0, y + 2.4, sc * .4 - 1, 3.2, 1.2, 3.2, BI) end
	return dus(o, { prog = .55 })
end
-- kurnik: f = 0..3 klapka się otwiera, z = 1 cały, 2 nadgryziony
function M.kurnik(f, z)
	local o = R.model(45, 1.75)
	for q = -1, 1, 2 do for p = -1, 1, 2 do o:m(q * 5.4, p * 4, 0, 1.3, 1.3, 3.4, DC) end end
	o:m(0, 0, 3.2, 13, 10, 1, DC) o:m(0, 0, 4, 12, 9, 7, DR) for i = -2, 2 do o:m(i * 2.5, -4.6, 4.2, .5, .5, 6.6, DC) end for i = -1, 1 do o:m(6.1, i * 2.8, 4.2, .4, .5, 6.6, DC) end
	-- wejście, trap i klapka
	local h = ({ 0, 1.6, 3.4, 4.4 })[f % 4 + 1] o:m(-2, -4.8, 4.4, 4.4, .8, 4.6, INK) o:m(-2, -5.2, 4.4 + h, 4.6, .5, 4.6 - h * .6, NI) if f > 1 then o:m(-2, -5, 5, 2.6, .8, 2.6, ZO) for q = -1, 1, 2 do o:m(-2 + q * .7, -5.5, 6.4, .5, .3, .7, INK) end o:m(-2, -5.7, 5.8, .8, .8, .5, ZC) end
	local t = o:at(-.2, -.52, .42, 0, 1, 38) for i = 0, 5 do t:m(0, -i * 1.5 - .6, -.4, 3.8, 1.3, .6, i % 2 == 0 and DJ or DR) end
	-- okienko z jajkami i dach w pasy
	o:m(3.4, -4.8, 6, 3, .6, 3, INK) o:m(3, -5, 6, 1.1, .8, 1.5, BI) o:m(4.1, -5, 6, 1.1, .8, 1.3, PAL.s1jezj)
	for q = -1, 1, 2 do for i = 0, 6 do for j = 0, 3 do if not (z == 2 and i > 4 and j > 1 and q < 0) then o:m(-7.2 + i * 2.4, q * (5.4 - j * 1.6), 10.4 + j * 1.7, 2.42, 2, 1.9, (i + (q > 0 and 1 or 0)) % 2 == 0 and CZ or BI) end end end end
	o:m(0, 0, 11, 11, 7, 3, DC) o:m(0, 0, 17, 15.6, 1.4, 1.2, ZLO) o:m(-6, 0, 18, .8, .8, 4.6, DC) o:m(-4.6, 0, 20.4, 2.4, .6, 1.8, ZI) kr(o, 6, 0, 18, 2, 1, CZ) o:m(6, 0, 18.8, 1.4, 2.4, 1.6, CZ) o:m(6, -1.4, 19.4, .6, 1, .6, ZO)
	for i, q in { { 7.6, -5, SI }, { 5, -7, BI }, { -7.4, -4, SI } } do kr(o, q[1], q[2], 0, 3.2, .8, SA) if i ~= 3 then o:m(q[1], q[2], .8, 1.2, 1.2, 1.4, BI) end end
	return dus(o)
end
-- pisklę w hełmie ze skorupki. an: stoi 4, idzie 8, dziob 3
function M.kurcze(rot, an, f)
	local o = R.model(rot, 1.3) local s, bob = chod(an, f, .6, 1.6) local gl = 0 if an == "dziob" then gl, bob = ({ -24, 40, 14 })[f + 1], ({ 1.4, .2, 0 })[f + 1] end
	nogi(o, 1.1, s, .7, 1.6, ZC, ZC, 2.2)
	local b = o:at(0, 0, (1.5 + bob) * .1, 0, 1, gl) b:m(0, 0, 0, 5, 5, 3.6, ZO) b:m(0, 0, .4, 5.6, 4.4, 2.6, ZO) b:m(0, 2.6, 1.6, 2, 1.2, 1.4, ZO) for q = -1, 1, 2 do b:at(q * .28, 0, .22, 0, 1, 0, -q * (an == "idzie" and 30 + s * 30 or 12)):m(0, 0, -1.6, .8, 2.4, 2, ZC) end
	local h = b:at(0, -.04, .32) h:m(0, 0, 0, 4.6, 4.4, 3.4, ZO) for q = -1, 1, 2 do oko(h, q * 1.2, -2.3, 1, 1.1, 1.4) end h:m(0, -2.8, .5, 1.2, 1.4, .8, ZC) h:m(0, .3, 2.9, 5, 4.6, 1.3, BI) h:m(0, .3, 4, 3.6, 3.4, .9, BI) for q = -1, 1 do h:m(q * 2, .3, 2.3, 1, 4.6, .8, BI) h:m(q * 1.4, 2.4, 2.2, 1.1, .6, 1, BI) end h:m(1, -1, 4.6, .8, .8, .5, NJ)
	return dus(o, { prog = .4, hatch = false })
end
-- obrotowa kukła turniejowa. an: stoi 4, idzie 8 (skacze na słupku), krec 8 (młynek), chwieje 2
function M.kukla(rot, an, f)
	local o = R.model(rot, 1.75) local bob, obr, pr = 0, 0, 0
	if an == "idzie" then bob = abs(sin(f / 8 * 2 * pi)) * 3 pr = 8 elseif an == "krec" then obr = f * 45 bob = 1 elseif an == "chwieje" then pr = f * 20 - 10 else bob = ({ 0, .3, .5, .3 })[f + 1] obr = ({ -3, 0, 3, 0 })[f + 1] end
	local n = o:at(0, 0, bob * .1, 0, 1, pr) n:m(0, 0, 0, 6, 1.6, 1.2, DC) n:m(0, 0, 0, 1.6, 6, 1.2, DC) n:m(0, 0, 1, 1.8, 1.8, 5, DR)
	local b = n:at(0, 0, .56, obr)
	b:m(0, 0, 0, 5.4, 4.6, 6, SI) b:m(0, 0, .8, 5.9, 5, .7, DC) b:m(0, -.2, 1.6, 5.7, 4.9, 4, CZ) b:m(0, -2.7, 2.4, 1, .5, 3, ZLO) b:m(0, -2.7, 3.4, 3, .5, 1, ZLO) for i = -2, 2 do b:m(i * 1.1, 0, -.9, .7, 4, 1.2, SA) end
	b:m(0, 0, 4.6, 17, 1.6, 1.6, DR) b:m(0, 0, 4.4, 2.4, 2.4, 2, DC)
	-- tarcza po jednej stronie, worek z piaskiem po drugiej
	local t = b:at(-.82, 0, .5) t:m(0, -1.4, -3, 6.4, 1, 5, SJ) t:m(0, -1.4, -4.6, 4.4, 1, 1.8, SJ) t:m(0, -1.8, -2.6, 5.4, .8, 4.2, NI) t:m(0, -1.8, -4, 3.4, .8, 1.6, NI) t:m(0, -2.2, -2.8, 1.4, .6, 3.8, ZO) t:m(0, -2.2, -1.2, 4.6, .6, 1.2, ZO)
	local w = b:at(.84, 0, .46, 0, 1, 0, an == "krec" and 46 or 0) w:m(0, 0, -4, .8, .8, 4.4, INK) kr(w, 0, 0, -8, 4.6, 4, SA) kr(w, 0, 0, -4.4, 2.6, .8, DC) w:m(0, -2.3, -6.6, 1.6, .4, 1.2, SI)
	local h = b:at(0, 0, .66) h:m(0, 0, 0, 4.4, 4.2, 4, SI) for q = -1, 1, 2 do if an == "chwieje" then H.iks(h, q * 1.1, -2.3, 2.2, 1.5) else h:m(q * 1.1, -2.2, 1.4, 1.2, .4, 1.4, INK) end end h:m(0, -2.2, .4, 2.4, .4, .5, INK) h:m(0, -2.3, .2, .4, .3, .9, INK)
	h:m(0, 0, 3.4, 5.6, 5.4, 1, ST) h:m(0, 0, 4.2, 4.4, 4.2, 1.4, SJ) h:m(0, .4, 5.4, .8, 3.6, 2, CZ) h:m(0, 2.4, 4.8, .8, 1.4, 2.2, CZ)
	return dus(o, { prog = .5 })
end
-- nutka i strzała (pociski)
function M.nutka(f) local o = R.model(45, 1.2) local z = 3 + sin(f * .8) * .6 o:m(0, 0, z, 3, 1.4, 2.2, f % 2 == 0 and FI or FC) o:m(1.3, 0, z + 1, .8, .9, 5.4, FC) o:m(2.4, 0, z + 5, 2, .9, 1.4, FC) o:m(-.4, -.8, z + 1, .9, .3, .7, FJ) return R.duszek(o, { prog = .5 }) end

-- ---------- rzeczy krainy ----------
-- wejście na arenę: z trawy wysuwa się szlaban z proporców; e = wysokość 0..6
function M.krata(e, pion, sr)
	local o = R.model(pion and 90 or 0, 1) o:m(0, 0, 0, 4.2, 10, .7, DC) o:m(0, 0, .7, 3, 9.4, .4, DR)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -1, 1 do for j = 0, 5 do if j * 4 < h then o:m(0, i * 3.4, 1 + j * 4, 1.7, 1.9, min(4, h - j * 4), (i + j) % 2 == 0 and CZ or BI) end end o:m(0, i * 3.4, 1 + h, 2.4, 2.4, .9, ZLO) o:m(0, i * 3.4, 1.8 + h, 1.4, 1.4, 1.8, SJ) end
	if h > 8 then for _, z in { h * .36, h * .74 } do o:m(0, 0, z, 1, 10, 1.6, DR) end if sr then tar(o:at(.16, 0, h * .055, 90), 0, 0, 0, 7, 1, ZLO) tar(o:at(.18, 0, h * .055, 90), 0, -.4, 0, 5.4, 1, NI) end end
	return R.duszek(o, { prog = .5 })
end
M.RUP = { 1, 2, 3, 4, 5 }
M.RUPKOL = { { SI, SA, DR }, { CZ, BI, DC }, { ZO, ZC, BI }, { DR, DJ, SC }, { PAL.s1roza, ZI, BI } }
-- rupiecie: 1 mały snopek z chorągiewką, 2 bęben, 3 kosz precli, 4 beczułka, 5 doniczka
function M.rupiec(typ, f)
	local o = R.model(f * 14 - 20, 1.1)
	if typ == 1 then o:m(0, 0, 0, 11, 8, 6.4, SI) for q = -1, 1, 2 do o:m(q * 2.8, 0, 0, .9, 8.4, 6.8, DR) end o:m(0, 0, 6.4, 9, 6, 1, SA) o:m(3, 1, 7, .7, .7, 7, BI) o:m(4.6, 1, 11, 2.6, .5, 2.4, ({ CZ, NI, ZO })[f])
	elseif typ == 2 then kr(o, 0, 0, 0, 10, 1.4, ZLO) for i = 0, 7 do o:at(0, 0, .14, i * 45):m(0, -4.4, 0, 3.6, .9, 6, i % 2 == 0 and ({ CZ, NI, FI })[f] or BI) end kr(o, 0, 0, 1.2, 8, 6, DC) kr(o, 0, 0, 7.4, 10.4, 1.4, ZLO) kr(o, 0, 0, 8.8, 9, .3, BI) for q = -1, 1, 2 do o:at(q * .1, 0, .93, q * 30):m(0, 0, 0, 7, .8, .8, DJ) end
	elseif typ == 3 then kr(o, 0, 0, 0, 9, 1.6, DC) kr(o, 0, 0, 1.4, 10.6, 3.4, DR) kr(o, 0, 0, 4.4, 11.4, 1, DJ) for i = 0, 3 do local a = i * 1.6 + f local p = o:at(cos(a) * .24, sin(a) * .24, .5, a * 40, 1, -30) tar(p, 0, 0, 1.6, 4, 1, ZC) p:m(-.8, -.6, 1.4, .9, .4, .9, DC) p:m(.8, -.6, 1.4, .9, .4, .9, DC) end
	elseif typ == 4 then kr(o, 0, 0, 0, 9, 3, DR) kr(o, 0, 0, 3, 10.4, 5, DR) kr(o, 0, 0, 8, 9, 2.6, DR) for _, z in { 1.6, 8.2 } do kr(o, 0, 0, z, 10.4, 1.2, SC) end kr(o, 0, 0, 10.6, 7, .3, f == 2 and CJ or DJ)
	else o:m(0, 0, 0, 7, 7, 4.6, DJ) o:m(0, 0, 4.2, 8, 8, 1.2, DR) kr(o, 0, 0, 5.4, 8, 2.4, ZI) for i = 0, 5 do local a = i * 1.05 + f o:m(cos(a) * 2.8, sin(a) * 2.8, 7 + i % 2, 2.2, 2.2, 1.8, ({ PAL.s1roza, ZO, FJ, NJ })[(i + f) % 4 + 1]) end end
	return R.duszek(o, { prog = .5 })
end
M.SCHOWKI = {
	{ n = "WAR DRUM", dz = "karton", rys = function(e) local o = R.model(20, 1.3) kr(o, 0, 0, 0, 13, 1.6, ZLO) for i = 0, 11 do o:at(0, 0, .16, i * 30):m(0, -5.8, 0, 3.2, 1, 7, i % 2 == 0 and CZ or BI) end kr(o, 0, 0, 1.4, 11, 6, INK) kr(o, 0, 0, 8.4, 13.4, 1.4, ZLO) local w = o:at(0, .6, .98, 0, 1, -e * 24) kr(w, 0, -6, 0, 12, 1, BI) kr(w, 0, -6, .8, 6, .3, NI) return R.duszek(o, { prog = .5 }) end },
	{ n = "LOST HELMET", dz = "puszka", rys = function(e) local o = R.model(35, 1.4) kr(o, 0, 0, 0, 11, 1.4, ZLO) o:m(0, 0, 1.2, 9.6, 9.6, 7, ST) o:m(0, 0, 8, 7.6, 7.6, 1.8, SJ) o:m(0, -4.9, 2, .9, .6, 6, SJ) o:m(0, 1, 9.6, 1.4, 6, 3, CZ) o:m(0, 4.6, 8, 1.4, 2.4, 3.6, CC) if e > 0 then o:m(0, -4.8, 4, 7.4, .6, 3, INK) o:m(0, -5, 4.2, 4, .6, 1.4, ZLO) end local v = o:at(0, .1, .74, 0, 1, -e * 20) v:m(0, -5.6, -3.4, 8.6, 1.4, 4, SC) for i = -1, 1 do v:m(i * 2.2, -6.4, -2.4, 1.2, .3, 1.8, INK) end return R.duszek(o, { prog = .5 }) end },
	{ n = "PICNIC BASKET", dz = "drewno", rys = function(e) local o = R.model(-15, 1.35) o:m(0, 0, 0, 13, 9, 6, DR) for i = -2, 2 do o:m(i * 2.6, -4.6, .4, .8, .5, 5.4, DC) end o:m(0, 0, 5.4, 13.8, 9.8, 1, DJ) if e > 0 then o:m(0, 0, 6, 11.4, 7.6, .8, CZ) kr(o, -2, 0, 6.6, 4, 1.6, ZO) o:m(3, 1, 6.6, 2.6, 2.6, 2.4, ZLO) end for q = -1, 1, 2 do local w = o:at(q * .05, 0, .64, 0, 1, 0, q * e * 26) w:m(q * 3.4, 0, 0, 6.6, 9.4, 1, DJ) w:m(q * 3.4, 0, 1, 4.6, 7, .3, q > 0 and CZ or BI) end H.lina(o, -6.6, 0, 6, 6.6, 0, 6, -6, 8, 1.2, DC) return R.duszek(o, { prog = .5 }) end },
	{ n = "STRAW TARGET", dz = "karton", rys = function(e) local o = R.model(25, 1.4) for q = -1, 1, 2 do o:m(q * 4, 2, 0, 1.2, 1.2, 13, DR) end local t = o:at(0, 0, .8, 0, 1, -e * 9) tar(t, 0, 0, 0, 13, 2.4, SI) tar(t, 0, -1.4, 0, 10.4, .5, BI) tar(t, 0, -1.7, 0, 8, .5, NI) tar(t, 0, -2, 0, 5.4, .5, CZ) tar(t, 0, -2.3, 0, 2.6, .5, ZO) if e > 0 then o:m(0, -1, 0, 7, 4, 1.6, SA) o:m(1, -1.6, 1.4, 3, 2.4, 1.2, ZLO) end return R.duszek(o, { prog = .5 }) end },
}
M.WYG = {
	s1mysz = { f = M.mysz, n = { stoi = 4, idzie = 8, tnie = 5, slepy = 4 }, st = { s1tnie = { "tnie", 5, .11 }, s1slepy = { "slepy", 4, tempo = 10 } } },
	s1kogut = { f = M.kogut, n = { stoi = 4, idzie = 8, mierzy = 2, szarza = 8, wbity = 2 }, st = { s1mierzy = { "mierzy", 2, tempo = 6 }, s1gal = { "szarza", 8, tempo = 18 }, s1wbity = { "wbity", 2, tempo = 5 } } },
	s1bard = { f = M.bard, n = { stoi = 4, idzie = 8, gra = 4 }, st = { s1gra = { "gra", 4, tempo = 6 } } },
	s1namiot = { f = M.namiot, n = { stoi = 4, idzie = 8, skok = 3, piesc = 4 }, st = { s1hop = function(w) return "skok", w.t < .3 and 0 or w.t < .85 and 1 or 2 end, s1piesc = function(w) return "piesc", w.t < .62 and 0 or w.t < .7 and 1 or w.t < .95 and 2 or 3 end } },
	s1kurnik = { f = M.kurnik, gniazdo = true },
	s1kurcze = { f = M.kurcze, n = { stoi = 4, idzie = 8, dziob = 3 }, st = { s1dziob = { "dziob", 3, .13 } } },
}
M.WYG3 = { s1kukla = { f = M.kukla, n = { stoi = 4, idzie = 8, krec = 8, chwieje = 2 }, st = { s1krec = { "krec", 8, tempo = 16 }, s1chwieje = { "chwieje", 2, tempo = 6 } } } }
return M
