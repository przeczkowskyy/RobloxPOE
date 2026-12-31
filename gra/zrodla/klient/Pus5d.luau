--!native
--!optimize 2
-- Kraina pustyni 5, wygląd sfinksa: kamienny (bez nosa, jak to sfinks) i złoty ze skrzydłami, jego pociski, płyty z zagadkami, bloki, klepsydra i Brama Czasu. Walka: Pus5b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = require(script.Parent.Pus5c)
local D = { POC = {} }
local sin, cos, abs, pi, max, min, floor, ceil = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.ceil
local INK, PAP, ZL, ZC, NOC, IND, TUR, TER, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.pnoc, PAL.pindygo, PAL.pturkus, PAL.pterak, PAL.blyskj
local kr = M.kr
D.SK = 2.45
-- barwy: kamienny ma resztki starej farby, złoty świeci
local KAM = { a = PAL.pskala, j = PAL.p5tynk, c = PAL.pskalac, p1 = PAL.p5murj, p2 = PAL.szary, gr = PAL.pskalac, ok = PAL.czerj, nos = false }
local ZLO = { a = ZL, j = PAL.blyskj, c = ZC, p1 = IND, p2 = ZL, gr = TUR, ok = PAL.oslonaj, nos = true, skrz = true }

-- głowa: chusta w pasy, kocie uszy, rybka na czole zamiast kobry; oczy: 0 zamknięte, 1 zwykłe, 2 świecą, 3 kłamie (zielone, patrzą w bok), 4 kręci mu się, 5 wielkie źrenice (poluje), 6 znudzone, w pół zamknięte; usta: 0 zamknięte, 1 mówi, 2 szeroko
local function glowa(h, B, oczy, usta, f)
	h:m(0, 0, 0, 8.6, 7, 8.2, B.a) h:m(0, -.4, -.6, 6.6, 6.6, 1, B.a) h:m(0, -3.4, .2, 6.4, 1.2, 3.6, B.j)
	-- chusta
	h:m(0, .8, 6.4, 10.8, 8.2, 3.4, B.p1) h:m(0, 1, 9.8, 8.6, 6.6, 1.2, B.p1) for i = -2, 2 do h:m(i * 2.2, .7, 6.3, .9, 8.6, 3.8, B.p2) end h:m(0, -3.5, 6.2, 10.9, .7, 1.2, B.nos and ZC or B.c)
	h:m(0, 4.6, -4, 7, 2.4, 11, B.p1) for i = 0, 3 do h:m(0, 4.7, -3.4 + i * 2.7, 7.2, 2.6, 1, B.p2) end
	for q = -1, 1, 2 do
		h:m(q * 5.8, .4, -4.6, 2.8, 6.2, 11.4, B.p1) for i = 0, 3 do h:m(q * 5.8, .4, -4.2 + i * 2.7, 3, 6.4, 1.1, B.p2) end
		h:m(q * 5.2, -2.4, -6, 2.6, 2.6, 4, B.p1) h:m(q * 5.2, -2.4, -5, 2.8, 2.8, .9, B.p2)
		-- uszy przebite przez chustę
		h:m(q * 3.6, .4, 9.8, 3.2, 2.4, 1.8, B.a) h:m(q * 3.8, .4, 11.6, 2.2, 2, 1.6, B.a) h:m(q * 3.9, .4, 13.2, 1.2, 1.4, 1.1, B.a) h:m(q * 3.6, -.9, 10, 1.6, .4, 2.6, B.nos and TER or B.c)
		-- oczy w czarnej oprawie
		if oczy == 0 then h:m(q * 2.2, -3.6, 4, 2.6, .5, .6, INK)
		elseif oczy == 4 then h:m(q * 2.2, -3.6, 3.2, 2.8, .5, 2.4, PAP) h:m(q * 2.2 + (f % 2 == 0 and .5 or -.5), -3.9, 3.8 + (q > 0 and .5 or 0), 1.1, .4, 1.1, INK)
		elseif oczy == 5 then h:m(q * 2.2, -3.6, 2.7, 3.2, .5, 3.1, INK) h:m(q * 2.2, -3.9, 3, 2.8, .5, 2.5, B.nos and PAP or B.j) h:m(q * 2.2, -4.2, 3.2, 2, .4, 2.1, INK) h:m(q * 2.2 + .4, -4.5, 4.4, .7, .4, .7, PAP)
		elseif oczy == 6 then h:m(q * 2.2, -3.6, 3, 3, .5, 2.5, INK) h:m(q * 2.2, -3.9, 3.2, 2.4, .5, 1, B.nos and PAP or B.j) h:m(q * 2.2 - .5, -4.2, 3.2, .9, .4, 1, INK) h:m(q * 2.2, -4, 4.3, 3.1, .6, 1.2, B.a)
		else h:m(q * 2.2, -3.6, 3, 3, .5, 2.5, INK) h:m(q * 2.2, -3.9, 3.4, 2.2, .5, 1.7, oczy == 2 and B.ok or oczy == 3 and PAL.pgrimb or B.nos and PAP or B.c) if oczy ~= 2 then h:m(q * 2.2 + (oczy == 3 and .6 or 0), -4.2, 3.4, .9, .4, 1.7, INK) else h:m(q * 2.2, -4.2, 3.8, 1, .4, .9, PAP) end end
		h:m(q * 4.1, -3.3, 3.6, 1.2, .8, .7, INK) h:at(q * .22, -.36, .6, 0, 1, 0, q * (oczy == 3 and -14 or oczy == 6 and 0 or 14)):m(0, 0, 0, 3.2, .7, .9, B.c)
		h:m(q * 1.7, -4.2, 1.2, 1.9, .8, 1.5, B.j)
		for i = 0, 1 do h:at(q * .28, -.42, .14 + i * .06, q * -14, 1, 0, q * (8 - i * 14)):m(q * 1.6, 0, 0, 3.4, .3, .35, B.nos and PAP or B.c) end
	end
	-- nos: kamienny ma w tym miejscu tylko dziurę
	if B.nos then h:m(0, -4.7, 2, 1.7, .8, 1.2, TER) else h:m(0, -4.2, 2, 2, .3, 1.5, B.c) h:m(.3, -4.4, 2.2, 1, .3, .8, INK) end
	if usta == 0 then h:m(0, -4.5, .7, 1.6, .4, .4, INK) elseif usta == 1 then h:m(0, -4.3, -.4 - f % 2 * .5, 2.6, .6, 1.4 + f % 2 * .5, INK) h:m(0, -4.5, -.2, 1.4, .4, .5, PAL.roz) else h:m(0, -4.2, -1.6, 5, .7, 3.4, INK) h:m(0, -4.4, -1.4, 3, .5, 1.4, PAL.czerc) for q = -1, 1, 2 do h:m(q * 1.6, -4.5, .9, .9, .5, 1, PAP) end end
	-- bródka i rybka na czole
	h:m(0, -3, usta == 2 and -5.6 or -4.6, 1.9, 1.8, 4.2, B.p1) h:m(0, -3.1, usta == 2 and -4.8 or -3.8, 2.1, 2, .8, B.p2)
	h:m(0, -4, 7.4, 1.2, 1, 2, B.gr) h:m(0, -4.4, 9.2, 1.8, 2.2, 2, B.gr) h:m(0, -5.6, 9.7, 1, .4, .6, INK) h:m(0, -3, 11, .8, 1.4, 1, B.gr)
end
-- skrzydło: ramię i trzy rzędy piór; kat 0 = złożone przy boku, 90 = w górę
local function skrzydlo(b, q, kat, tyl)
	local w = b:at(q * .5, -.2, .86, q * -(tyl or 12), 1, 0, q * (96 - kat))
	w:m(0, 0, 0, 3, 2.6, 8, ZC) w:m(0, 0, 7.4, 2.4, 2.2, 7, ZL) w:m(0, 0, 14, 1.8, 1.8, 4, ZC)
	for i = 0, 7 do
		local z, dl = 1.4 + i * 2.2, 7.4 + min(i, 5) * 1.1
		local p = w:at(-q * .06, .08 + i % 2 * .05, z * .1, 0, 1, 0, -q * (94 - i * 9))
		p:m(0, 0, 0, 2.3, 1, dl * .55, i % 2 == 0 and TUR or PAL.pturkusj) p:m(0, .3, dl * .5, 2, .8, dl * .55, i % 2 == 0 and IND or PAL.pindygoj) p:m(0, .4, dl * 1.02, 1.3, .7, 1.4, BL)
	end
end
-- pęknięcia: kamień dzieli się na płaty wzdłuż jasnych szczelin, a gdzie płat już odpadł, widać złotego sfinksa w tej samej pozie (zl)
local function peka(s, zl, ile)
	local n, B = 17, {} local rr = Random.new(7) local mw, mh = ceil(s.w / n) + 1, ceil(s.h / n) + 1
	for j = -1, mh do for i = -1, mw do B[j * 99 + i] = { (i + rr:NextNumber(.1, .9)) * n, (j + rr:NextNumber(.1, .9)) * n, rr:NextNumber() } end end
	local cJ, cZ, cI = R.u32(R.hx(PAP)), R.u32(R.hx(BL)), R.INK
	for y = 0, s.h - 1 do for x = 0, s.w - 1 do local k = (y * s.w + x) * 4 local c = buffer.readu32(s.col, k)
		if c ~= 0 and c ~= cI then
			local d1, d2, v = 1e9, 1e9, 0 local a, b = x // n, y // n
			for j = b - 1, b + 1 do for i = a - 1, a + 1 do local q = B[j * 99 + i] if q then local d = math.sqrt((x - q[1]) ^ 2 + (y - q[2]) ^ 2) if d < d1 then d1, d2, v = d, d1, q[3] elseif d < d2 then d2 = d end end end end
			local e = d2 - d1
			if ile == 1 then if v < .62 and e < 2.4 then buffer.writeu32(s.col, k, e < 1.1 and cZ or cI) end
			elseif e < 1.6 then buffer.writeu32(s.col, k, cJ) elseif e < 3 then buffer.writeu32(s.col, k, cZ)
			elseif v < .45 then local X, Y = x + s.ox - zl.ox, y + s.oy - zl.oy if X >= 0 and Y >= 0 and X < zl.w and Y < zl.h then local z = buffer.readu32(zl.col, (Y * zl.w + X) * 4) if z ~= 0 then buffer.writeu32(s.col, k, z) end end end
		end
	end end
	return s
end
-- an: lezy 3 (0 śpi, 1 otwiera oczy, 2 oczy świecą), stoi 4, idzie 8, siedzi 4, pac 3 (0-1 łapa w górze, 2 na ziemi), pyta 2, klamie 4 (macha ogonem), laser 2, lapy 2 (jak do zabawy: przód nisko, zad w górze), czai 2 (tak samo, ale kręci zadem i wytrzeszcza oczy), strac 3 (znudzony zmiata łapą coś ze stołu),
--     lomot 3 (0-1 staje dęba, 2 wali), oglusz 2, leci 4, pika 1, klep 3 (klepsydra: 0 prosto, 1 w obrocie, 2 odwrócona), rysuje 2 (siedzi w powietrzu, na pazurze gwiazda), ryczy 2; pek = popękany (0..2)
function D.sfinks(rot, an, f, zloty, pek)
	local B = zloty and ZLO or KAM
	local o = R.model(rot, D.SK)
	local uklad, oczy, usta, ogon = "stoi", 1, 0, 0
	local bz, ty, hx, hy, hz, htilt, hrot = 0, 0, 0, 0, 0, 0, 0
	local kat, tyl = 14, 12
	local krok = nil
	local lap, zam = nil, 0 -- uniesiona łapa: wysokość i odchylenie w bok
	if an == "lezy" then uklad, oczy = "lezy", f elseif an == "stoi" then hz = ({ 0, .3, .5, .3 })[f + 1] ogon = ({ -8, 0, 8, 0 })[f + 1]
	elseif an == "idzie" then krok = f / 8 * 2 * pi hz = abs(sin(krok)) * .8 ogon = sin(krok) * 16
	elseif an == "siedzi" then uklad = "siedzi" hz = ({ 0, .2, .4, .2 })[f + 1] ogon = ({ -8, 0, 8, 0 })[f + 1]
	elseif an == "pac" then uklad, lap = "siedzi", ({ 5, 9, -1 })[f + 1] htilt = f == 2 and 16 or -4 oczy = 2
	elseif an == "pyta" then uklad, oczy, usta, htilt = "siedzi", 2, 1, -6
	elseif an == "klamie" then uklad, oczy, usta, htilt, ogon = "siedzi", 3, 1, -6, ({ -52, 0, 52, 0 })[f + 1] hrot = 10
	elseif an == "laser" then uklad, oczy, htilt = "lezy", 2, 12 hz = -1
	elseif an == "lapy" then uklad = "klon" oczy, usta = 2, 0 htilt = 4 ogon = f == 0 and -24 or 24
	elseif an == "czai" then uklad, oczy, htilt = "klon", 5, 2 ogon = f == 0 and -34 or 34
	elseif an == "strac" then uklad, lap, oczy, htilt, hrot = "siedzi", 7, 6, -8, -14 zam = ({ 52, 8, -44 })[f + 1] ogon = ({ -10, 0, 10 })[f + 1]
	elseif an == "lomot" then uklad = f < 2 and "deba" or "klon" usta, oczy = 2, 2 htilt = f < 2 and 8 or 0 kat = 60
	elseif an == "oglusz" then uklad, oczy, htilt = "lezy", 4, 18 hrot = f == 0 and -8 or 8 usta = 1
	elseif an == "leci" then uklad = "leci" kat = ({ 78, 44, 6, 40 })[f + 1] bz = ({ 0, 1, 1.8, .8 })[f + 1] ogon = 8 oczy = 1
	elseif an == "pika" then uklad, kat, tyl, oczy, usta, htilt = "leci", 26, 58, 2, 2, -10
	elseif an == "klep" then uklad, oczy, usta, kat = "deba", 2, 0, 70
	elseif an == "rysuje" then uklad, lap, oczy, htilt, kat, tyl = "siedzi", 9, 2, -12, 74 + f * 14, 20 zam = f == 0 and 26 or -22 ogon = f == 0 and -14 or 14
	elseif an == "ryczy" then usta, oczy, htilt, kat, hy = 2, 2, -20, 84, .6 ogon = f == 0 and 14 or -14 end
	if zloty and (an == "pyta" or an == "klamie" or an == "siedzi") then kat = 40 + ({ 0, 4, 8, 4 })[f % 4 + 1] end
	-- tułów, tył, pierś
	local b, h
	local function noga(x, y, zz, a, dl, przod) -- noga od biodra zz w dół
		local l = o:at(x * .1, y * .1, zz * .1, 0, 1, a) l:m(0, 0, -dl, przod and 4 or 4.4, przod and 4 or 4.8, dl + 1, B.a) l:m(0, -1.2, -dl - .2, 4.8, 6.4, 2.6, B.j) for i = -1, 1 do l:m(i * 1.5, -4.4, -dl - .2, .9, .8, 1.5, B.nos and PAP or B.c) end if B.nos then l:m(0, 0, -dl + 2.6, przod and 4.4 or 4.8, przod and 4.4 or 5.2, 1, TUR) end
	end
	if uklad == "lezy" then
		b = o:at(0, 0, bz * .1) b:m(0, -3, 0, 11, 9, 9, B.a) b:m(0, 4, 0, 10, 9, 8, B.a) b:m(0, 10, 0, 11.4, 8, 8.4, B.a) b:m(0, -7.2, 1, 9, 1.4, 7, B.j)
		for q = -1, 1, 2 do o:m(q * 4, -12, 0, 4.2, 13, 3.6, B.a) o:m(q * 4, -17.4, 0, 4.8, 4.4, 3, B.j) for i = -1, 1 do o:m(q * 4 + i * 1.5, -19.8, 0, .9, .8, 1.7, B.nos and PAP or B.c) end o:m(q * 6.6, 9, 0, 3.6, 9.4, 6.4, B.a) o:m(q * 6.8, 3.4, 0, 3.6, 5, 2.6, B.j) if B.nos then o:m(q * 4, -14, 0, 4.6, 1.2, 4, TUR) end end
		h = o:at(hx * .1, -.66 + hy * .1, .92 + hz * .1, hrot, 1, htilt)
	elseif uklad == "siedzi" then
		o:m(0, 7, 0, 12.6, 10, 7, B.a) for q = -1, 1, 2 do o:m(q * 6, 4, 0, 4, 10, 5.6, B.a) o:m(q * 6.2, -2, 0, 4.4, 5, 2.6, B.j) for i = -1, 1 do o:m(q * 6.2 + i * 1.4, -4.7, 0, .9, .8, 1.5, B.nos and PAP or B.c) end end
		b = o:at(0, .5, .3, 0, 1, 20) b:m(0, 0, 0, 10.4, 9, 9, B.a) b:m(0, -.6, 8, 11.4, 8.4, 7.6, B.a) b:m(0, -5, 6, 8.4, 1.4, 8.6, B.j)
		for q = -1, 1, 2 do local z = lap and q > 0 and lap or nil
			if z and z > 0 then local l = o:at(q * .38, -.4, 1.2, zam, 1, -58 - z * 3) if an == "rysuje" then l:m(0, -.6, -17, 1.6, 1.6, 6, PAP) l:m(0, -.6, -14.8, 6, 1.6, 1.6, PAP) l:m(0, -.6, -15.4, 3, 2, 2.8, BL) end l:m(0, 0, -8, 4, 4, 9, B.a) l:m(0, -.6, -11, 5, 5.4, 3.4, B.j) for i = -1, 1 do l:m(i * 1.5, -2.2, -11.8, .9, 1, 1.8, B.nos and PAP or B.c) end
			elseif z then o:at(q * .38, -.4, 1.1, 0, 1, -34):m(0, 0, -9, 4, 4, 10, B.a) o:m(q * 3.8, -12, 0, 5.4, 6.4, 3, B.j)
			else noga(q * 3.6, -5, 12, -4, 12, true) end
		end
		h = o:at(hx * .1, -.62 + hy * .1, 1.86 + hz * .1, hrot, 1, htilt)
	elseif uklad == "klon" then -- przód przy ziemi
		b = o:at(0, 0, .3, an == "czai" and (f == 0 and -9 or 9) or 0, 1, 24) b:m(0, -5, -1.6, 11.4, 9, 8.4, B.a) b:m(0, 2, 0, 10, 8, 8, B.a) b:m(0, 8, .6, 11.4, 8, 8.6, B.a)
		for q = -1, 1, 2 do o:m(q * 4.4, -11, 0, 4.2, 9, 3.4, B.a) o:m(q * 4.4, -15.6, 0, 5.2, 4, 2, B.j) noga(q * 4.4, 9, 9, 4, 9) end
		if an == "lapy" then for i = 0, 7 do local a = i * pi / 4 + .3 o:m(cos(a) * 7.4, -16 + sin(a) * 3.4, 0, 2.6, 2.2, 1.6 + i % 3, i % 2 == 0 and PAL.p5mur or PAL.p5murc) end end
		h = o:at(hx * .1, -.98 + hy * .1, .78 + hz * .1, hrot, 1, htilt)
	elseif uklad == "deba" then -- na tylnych łapach
		b = o:at(0, .5, .7, 0, 1, -8) b:m(0, 1.6, 0, 11.6, 8.6, 8, B.a) b:m(0, .4, 7, 10, 8, 7, B.a) b:m(0, -.4, 13, 11.6, 8.4, 7, B.a) b:m(0, -4.6, 7, 8, 1.4, 12, B.j)
		for q = -1, 1, 2 do noga(q * 4.4, 6, 8, 0, 8) local l = b:at(q * .46, -.3, 1.8, 0, 1, an == "klep" and -112 or -140 - f * 14, q * (an == "klep" and -16 or 46)) l:m(0, 0, -8, 4, 4, 9, B.a) l:m(0, -.4, -11, 4.8, 5, 3.4, B.j) for i = -1, 1 do l:m(i * 1.4, -2, -11.8, .9, 1, 1.8, B.nos and PAP or B.c) end end
		h = b:at(hx * .1, -.2 + hy * .1, 2.1 + hz * .1, hrot, 1, htilt + 8)
	elseif uklad == "leci" then
		b = o:at(0, 0, .9 + bz * .1, 0, 1, an == "pika" and 12 or -6) b:m(0, -5, 0, 11.4, 9, 9.6, B.a) b:m(0, 2.4, .6, 10, 8, 8.4, B.a) b:m(0, 9, .4, 10.8, 7, 8.4, B.a) b:m(0, -9.6, 1, 8.6, 1.2, 7.4, B.j)
		for q = -1, 1, 2 do
			local l = b:at(q * .4, -.7, .1, 0, 1, an == "pika" and -84 or -24) l:m(0, 0, -6.4, 3.8, 3.8, 7.4, B.a) l:m(0, -.8, -8.6, 4.6, 5.4, 2.8, B.j) for i = -1, 1 do l:m(i * 1.4, -3.4, -9, .9, 1, 2, PAP) end l:m(0, 0, -5, 4.2, 4.2, 1, TUR)
			local t = b:at(q * .42, 1, .1, 0, 1, an == "pika" and 70 or 34) t:m(0, 0, -6, 4.2, 4.4, 7, B.a) t:m(0, -.6, -8, 4.6, 5.2, 2.6, B.j)
		end
		h = b:at(hx * .1, -.92 + hy * .1, .8 + hz * .1, hrot, 1, htilt + (an == "pika" and -4 or 8))
	else
		b = o:at(0, 0, .82 + hz * .04, 0, 1, 0) b:m(0, -5, 0, 11.4, 9, 10, B.a) b:m(0, 2.6, .6, 10, 8, 8.6, B.a) b:m(0, 9, .2, 11.4, 7.4, 9, B.a) b:m(0, -9.6, 1, 8.6, 1.2, 7.6, B.j)
		for q = -1, 1, 2 do local s = krok and sin(krok) or 0 noga(q * 4, -5.4, 9 + max(0, q * s) * 1.6, q * s * 24, 9, true) noga(q * 4.2, 9, 9 + max(0, -q * s) * 1.6, -q * s * 22, 9) end
		h = b:at(hx * .1, -.86 + hy * .1, .92 + hz * .1, hrot, 1, htilt)
	end
	-- naszyjnik i kolia
	if uklad ~= "lezy" and uklad ~= "klon" then local n = uklad == "siedzi" and b:at(0, -.06, 1.42) or uklad == "deba" and b:at(0, -.04, 1.86) or b:at(0, -.56, .84) kr(n, 0, 0, 0, 13, 1.8, B.gr) kr(n, 0, 0, 1.6, 11, 1, B.p2) end
	-- ogon z chwostem
	local oy, oz = ({ lezy = 1.35, siedzi = 1.15, klon = 1.2, deba = 1, leci = 1.2 })[uklad] or 1.25, ({ lezy = .4, siedzi = .3, klon = 1.3, deba = .8, leci = 1.4 })[uklad] or 1.4
	local t = o:at(0, oy, oz, ogon, 1, uklad == "siedzi" and 12 or 32) t:m(0, 3, 0, 2, 7.4, 2, B.a) local t2 = t:at(0, .64, .08, ogon * .5, 1, 34) t2:m(0, 2.6, 0, 1.7, 6, 1.7, B.a) t2:m(0, 6.4, -.6, 3.2, 3.6, 3, B.p1) t2:m(0, 8.6, -.2, 2, 1.6, 2, B.p1)
	local sk0, sk1 = nil, nil
	if B.skrz then sk0 = #o.l for q = -1, 1, 2 do skrzydlo(uklad == "siedzi" and o:at(0, .1, .56) or uklad == "deba" and o:at(0, .3, 1.1) or uklad == "lezy" and o:at(0, 0, .1) or uklad == "klon" and o:at(0, 0, .3) or b, q, kat, tyl) end sk1 = #o.l end
	glowa(h, B, oczy, usta, f)
	if an == "klep" then -- wielka klepsydra w łapach: płaska i przodem do widza, żeby z daleka było widać dwa trójkąty szkła i piach
		local w = o:at(0, -1.7, 2.5, 0, 1.3, 14, f == 1 and 90 or 0)
		for q = -1, 1, 2 do w:m(0, 0, q * 8.6 - 1, 15, 4, 2, ZC) w:m(0, -.2, q * 8.6 - .3, 16.4, 4.6, .8, ZL) w:m(q * 6.8, 0, -8, 1.3, 2, 16, ZL) end
		for i = -7, 6 do local z = i + .5 local sz = 1.6 + abs(z) * 1.45 local pia = f ~= 1 and (z > 0 and z < (f == 0 and 5 or 2) or z < (f == 0 and -5 or -2)) or f == 1 and abs(z) < 4
			w:m(0, .2, i, sz + 1.2, 1.6, 1, PAL.oslonaj) w:m(0, -.5, i, sz - .6, 1.4, 1, pia and PAL.ppiasekc or PAP) end
		if f ~= 1 then w:m(0, -1.4, -6, .9, .5, 7, PAL.ppiasekc) end
	end
	local s = R.duszek(o, { prog = .8, hatch = true, cien = false })
	-- cień z niższej kopii bez drobiazgów (a skrzydła tylko w locie): cały nie mieści się w brudnopisie i miałby ucięty brzeg
	local c = R.model(0, 1) for i, q in o.l do local v = q[2] * q[3] * q[4] if v > .012 and (uklad == "leci" or not sk0 or i <= sk0 or i > sk1) then table.insert(c.l, { CFrame.new(0, 0, -q[1].Position.Z * .36) * q[1], q[2], q[3], q[4], q[5] }) end end
	local n = R.duszek(c, { prog = 9 }) if s and n then s.sh, s.sw, s.shh, s.sx, s.sy = n.sh, n.sw, n.shh, n.sx, n.sy end
	return pek and pek > 0 and peka(s, D.sfinks(rot, an, f, true), pek) or s
end

-- ---------- zagadki: cztery znaki, każdy z własną barwą ----------
D.ZN = {
	{ "...#####..#", ".#######.##", "##.########", "###########", ".#######.##", "...#####..#" }, -- ryba
	{ "...##.##...", "...##.##...", "##.......##", "##..###..##", "...#####...", "..#######..", "..#######..", "...##.##..." }, -- łapa
	{ "...#####...", "..#..##.#..", ".#.##..#.#.", ".##..##..#.", ".#.##..###.", "..#..##.#..", "...#####.##", ".........#." }, -- kłębek
	{ "...#####...", ".##.....##.", "#...###...#", "#..#####..#", "#...###...#", ".##.....##.", "...#####...", "..#...#....", ".#.....##.." }, -- oko
}
D.ZB = { { TUR, PAL.pturkusj }, { PAL.czer, PAL.czerj }, { PAL.fiolet, PAL.fioletj }, { ZC, ZL } }
-- lezy = na posadzce (y w górę ekranu), inaczej stoi przodem do widza; k = bok kwadracika w .1 klocka
local function znak(o, i, lezy, y0, z0, k, kol_)
	local W = D.ZN[i] local n = #W
	for r = 1, n do local c = 1 while c <= #W[r] do if W[r]:sub(c, c) == "#" then local j = c while W[r]:sub(j + 1, j + 1) == "#" do j += 1 end local x, sz = ((c + j) / 2 - 6) * k, (j - c + 1) * k if lezy then o:m(x, y0 + ((n + 1) / 2 - r) * k, z0, sz, k, .35, kol_) else o:m(x, y0, z0 + (n - r) * k, sz, 1, k, kol_) end c = j + 1 else c += 1 end end end
end
-- ten sam znak wprost pikselami: na leżącej płycie klocki mają jasne krawędzie i obrazek robi się mętny
local ZPL = { PAL.p5ryba, PAL.czer, PAL.fioletc, PAL.p5oko }
local function maluj(s, i, kol_)
	local W = D.ZN[i] local n = #W local c, cc = R.u32(R.hx(kol_)), R.INK
	for u, q in { cc, c } do for r = 1, n do for k = 1, #W[r] do if W[r]:sub(k, k) == "#" then for y = 0, 3 do for x = 0, 5 do
		local X, Y = -s.ox + floor((k - 6.5) * 6) + x + (u == 1 and 1 or 0), -s.oy - 3 + floor((r - 1 - n / 2) * 4) + y + (u == 1 and 1 or 0) if X >= 0 and Y >= 0 and X < s.w and Y < s.h then buffer.writeu32(s.col, (Y * s.w + X) * 4, q) end
	end end end end end end
	return s
end
for i = 1, 4 do
	-- płyta na posadzce; f % 2 = 1 gdy się rozżarza
	D.POC["p5ply" .. i] = function(f)
		local o = R.model(45, 1) local j = f % 2 == 1
		kr(o, 0, 0, 0, 52, .6, NOC) kr(o, 0, 0, .6, 48, .5, j and D.ZB[i][1] or ZPL[i]) kr(o, 0, 0, 1.1, 40, .4, j and PAP or PAL.p5tynk)
		for a = 0, 7 do local q = a * pi / 4 + .39 o:m(cos(q) * 22.4, sin(q) * 22.4, 1.1, 2.4, 2.4, j and 3 or 1.2, j and D.ZB[i][2] or ZL) end
		return maluj(R.duszek(o, { prog = .3, cien = false }), i, ZPL[i])
	end
	-- pytanie nad głową: papirus ze znakiem i znakiem zapytania
	D.POC["p5zn" .. i] = function(f)
		local o = R.model(45, 1.35) local b = o:at(0, 0, ({ 0, .08, .14, .08 })[f % 4 + 1])
		b:m(0, .8, 0, 33, .8, 22, PAL.p5tynk) b:m(0, .7, 1.4, 30, .8, 19, PAP) for q = 0, 1 do b:m(0, .5, -1.6 + q * 22.6, 36, 2.8, 2.8, ZL) for e = -1, 1, 2 do b:m(e * 18.6, .5, -2 + q * 22.6, 1.6, 3.6, 3.6, NOC) end end
		znak(b, i, false, -.2, i == 1 and 5 or i == 4 and 1.8 or 3, 1.9, D.ZB[i][1])
		for q = -1, 1, 2 do b:m(q * 13.4, -.2, 9.6, 3, .8, 1.2, NOC) b:m(q * 13.4 + 1, -.2, 7.4, 1.2, .8, 2.4, NOC) b:m(q * 13.4, -.2, 5.6, 1.2, .8, 2, NOC) b:m(q * 13.4, -.2, 3, 1.2, .8, 1.4, NOC) end
		return R.duszek(o, { prog = .3, cien = false })
	end
end
-- ---------- kamienie ----------
local MU, MUJ, MUC = PAL.p5mur, PAL.p5murj, PAL.p5murc
local function blok(o, z, ob)
	local b = o:at(0, 0, z, ob or 0) b:m(0, 0, 0, 25, 25, 23, MU) b:m(0, 0, 23, 21, 21, 1.2, MUJ) b:m(0, 0, 9, 25.8, 25.8, 3, PAL.pindygo) b:m(0, 0, 9.9, 26.2, 26.2, 1.1, ZL) for q = -1, 1, 2 do b:m(q * 10, 0, 0, 5.8, 26, 2.4, MUC) b:m(0, q * 10, 0, 26, 5.8, 2.4, MUC) end
	for _, s in { 0, 90 } do local n = b:at(0, 0, 0, s) for i = -1, 1 do n:m(i * 3, -12.8, 19 - abs(i), 2, .8, 1.8, MUC) end n:m(0, -12.8, 14.6, 5, .8, 3.4, MUC) end
	return b
end
D.POC.p5blokS = function(f) local o = R.model(12, 1) blok(o, 0, f * 3 - 9) return R.duszek(o, { prog = .4, hatch = true }) end
D.POC.p5blok = function() local o = R.model(12, 1) blok(o, 0, 0) for i = 0, 7 do local a = i * pi / 4 + .2 o:m(cos(a) * 15.6, sin(a) * 15.6, 0, 3.4, 3, 1.4 + i % 3, i % 2 == 0 and MUJ or MUC) end return R.duszek(o, { prog = .4, hatch = true }) end
-- wielka kamienna łapa spadająca z góry
D.POC.p5lapaK = function()
	local o = R.model(45, 2.6)
	o:m(0, 2, 2, 9, 9, 20, PAL.pskala) o:m(0, 2, 8, 9.6, 9.6, 2, ZL) o:m(0, 2, 13, 9.6, 9.6, 1.4, PAL.pindygo) o:m(0, -.4, 0, 12, 13, 5.4, PAL.p5tynk) for i = -1, 1 do o:m(i * 4, -7.4, 0, 3.6, 4, 4, PAL.p5tynk) o:m(i * 4, -9.8, 0, 1.4, 1.6, 2.4, PAL.pskalac) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- łapa wychodząca z posadzki (krata klatki); f 0..2 jak wysoko
D.POC.p5lapaG = function(f)
	f = min(2, f) local o = R.model(45, 1.7) local h = ({ 5, 12, 17 })[f + 1]
	for i = 0, 6 do local a = i * .9 o:m(cos(a) * 6.4, sin(a) * 6.4, 0, 3.6, 3.2, 1.4 + i % 3, i % 2 == 0 and MU or MUC) end
	o:m(0, 0, 0, 6.6, 6.6, h, PAL.pskala) if f > 0 then o:m(0, 0, h - 5, 7.2, 7.2, 1.4, ZL) end o:m(0, -.6, h, 8.6, 9, 4.4, PAL.p5tynk) for i = -1, 1 do o:m(i * 2.8, -5, h + 1.4, 2.4, 2.4, 4.4, PAL.p5tynk) o:m(i * 2.8, -5.4, h + 5.6, 1, 1, 2, PAL.pskalac) end
	return R.duszek(o, { prog = .4, hatch = true })
end
-- ---------- KNOCK IT OFF: obelisk jak kubek na brzegu stołu ----------
-- od dołu: podstawa, trzon coraz węższy, złoty czubek; ile = jaka część wyszła już z posadzki (0..1)
local OBEL = { { 0, 3, 15, MUC }, { 3, 10, 11.4, MUJ }, { 13, 1.6, 11.8, ZL }, { 14.6, 9, 10.2, MUJ }, { 23.6, 1.6, 10.4, PAL.pindygo }, { 25.2, 9, 9, MUJ }, { 34.2, 2, 8.2, ZL }, { 36.2, 2.4, 5.4, ZL }, { 38.6, 2.4, 2.6, BL } }
local function obel(o, ile)
	local w = (1 - ile) * 41
	for _, q in OBEL do local z, h = q[1] - w, q[2] if z < 0 then h += z z = 0 end if h > .3 then o:m(0, 0, z, q[3], q[3], h, q[4]) end end
	if ile == 1 then for _, s in { 0, 90 } do local n = o:at(0, 0, 0, s) n:m(-1.6, -5.8, 8.6, 2.4, .6, 1.2, PAL.pindygo) n:m(1.8, -5.8, 6, 1.4, .6, 3.8, PAL.pindygo) n:m(0, -5.2, 19.4, 4.4, .6, 1.2, PAL.pindygo) n:m(-1.4, -5.2, 16.4, 1.2, .6, 2.4, PAL.pindygo) n:m(1.2, -4.6, 28, 1.4, .6, 3.6, PAL.pindygo) n:m(-1.4, -4.6, 29.6, 1.8, .6, 1.2, PAL.pindygo) end end
end
-- f: 0-2 wyrasta, 3 stoi, 4-11 trącony chwieje się w jednym z ośmiu kierunków
D.POC.p5kubek = function(f)
	local o = R.model(f > 3 and (f - 4) * 45 or 45, 1.5) obel(f > 3 and o:at(0, 0, 0, 0, 1, 9):at(0, 0, 0, f % 2 == 0 and 45 or 0) or o, f < 3 and ({ .2, .5, .82 })[f + 1] or 1)
	if f < 3 then for i = 0, 7 do local a = i * pi / 4 + .3 o:m(cos(a) * 9.4, sin(a) * 9.4, 0, 3.4, 3, 1.4 + i % 3, i % 2 == 0 and MU or MUC) end end
	return R.duszek(o, { prog = .4, hatch = true })
end
-- sunie po posadzce, odchylony do tyłu; f = kierunek * 2 + drganie
D.POC.p5kubekL = function(f)
	local d = f // 2 local o = R.model(d * 45, 1.5) obel(o:at(0, 0, .04, 0, 1, f % 2 == 0 and -8 or -13):at(0, 0, 0, d % 2 == 0 and 45 or 0), 1)
	for i = -1, 1 do o:m(i * 6, 9 + (i + f) % 2 * 2, 0, 4, 3.4, 2 + (i + f) % 2 * 1.4, PAL.ppiasekj) end
	return R.duszek(o, { prog = .4, hatch = true })
end
-- kamienna łapa z posadzki, która go spycha; f = kierunek * 3 + (0 wychodzi, 1 cofa się, 2 pcha)
D.POC.p5trac = function(f)
	local d, g = f // 3, f % 3 local o = R.model(d * 45, 1.9)
	for i = 0, 6 do local a = i * .9 o:m(cos(a) * 6.6, sin(a) * 6.6, 0, 3.6, 3.2, 1.4 + i % 3, i % 2 == 0 and MU or MUC) end
	local b = o:at(0, 0, 0, 0, 1, ({ 0, -16, 30 })[g + 1]) local h = g == 0 and 6 or 13
	b:m(0, 0, 0, 6.4, 6.4, h, PAL.pskala) b:m(0, 0, h - 4.6, 7, 7, 1.4, ZL) local l = b:at(0, 0, h * .1, 0, 1, g == 0 and 0 or 34) l:m(0, 0, 0, 8.6, 7.4, 6, PAL.p5tynk) for i = -1, 1 do l:m(i * 2.8, -2, 5, 2.5, 3.4, 3, PAL.p5tynk) l:m(i * 2.8, -2.6, 7.6, 1, 1, 1.6, PAL.pskalac) end l:m(0, -4, 1.6, 4, .6, 3, TER)
	return R.duszek(o, { prog = .4, hatch = true })
end
-- to, co z niego zostaje: przewrócony czubek i kawały trzonu
D.POC.p5gruz = function()
	local o = R.model(20, 1.5)
	o:at(-.7, -.3, .5, 30, 1, 88):m(0, 0, -8, 9, 9, 14, MUJ) o:at(-.7, -.3, .5, 30, 1, 88):m(0, 0, 6, 8.2, 8.2, 2, ZL) o:at(-.7, -.3, .5, 30, 1, 88):m(0, 0, 8, 5, 5, 3, BL) o:at(.8, .5, 0, 50, 1, 8, 12):m(0, 0, 0, 11, 11, 8, MUJ) o:at(.8, .5, 0, 50, 1, 8, 12):m(0, 0, 5, 11.4, 11.4, 1.6, ZL)
	for i = 0, 8 do local a = i * .7 o:m(cos(a) * 14, sin(a) * 12, 0, 4 - i % 2, 3.4, 1.6 + i % 3 * 1.2, i % 3 == 0 and MUC or i % 3 == 1 and MU or PAL.pindygo) end
	return R.duszek(o, { prog = .4, hatch = true })
end
-- ---------- światło bez konturu, malowane wprost pikselami ----------
-- czerwona kropka na posadzce; f 0 cała, 1-2 smuga za nią
D.POC.p5kropka = function(f)
	local ro = ({ 1.35, .62, .42 })[f + 1] local X, Y = ceil(ro * 21), ceil(ro * 12.7) local w, h = X * 2 + 1, Y * 2 + 1
	local s = { w = w, h = h, col = buffer.create(w * h * 4), z = buffer.create(w * h), ox = -X, oy = -Y } buffer.fill(s.z, 0, 3)
	local cC, cJ, cP = R.u32(R.hx(PAL.czer)), R.u32(R.hx(PAL.czerj)), R.u32(R.hx(PAP))
	for y = 0, h - 1 do for x = 0, w - 1 do
		local d = math.sqrt(((x - X) / 21) ^ 2 + ((y - Y) / 12.7) ^ 2)
		local c = f > 0 and d < ro and ((f == 1 or (x + y) % 2 == 0) and cC) or f == 0 and (d < .2 and cP or d < .36 and cJ or d < .8 and cC or d < 1.05 and (x + y) % 2 == 0 and cC or d < ro and x % 2 == 0 and y % 2 == 0 and cC)
		if c then buffer.writeu32(s.col, (y * w + x) * 4, c) end
	end end
	return s
end
-- gwiazda nieba na posadzce, od niej zaczyna się linia; f 0..3 mruga
D.POC.p5linia = function(f)
	local n = ({ 19, 16, 13, 16 })[f % 4 + 1] local w = n * 2 + 1 local s = { w = w, h = w, col = buffer.create(w * w * 4), z = buffer.create(w * w), ox = -n, oy = -n } buffer.fill(s.z, 0, 8)
	local cP, cB, cZ = R.u32(R.hx(PAP)), R.u32(R.hx(BL)), R.u32(R.hx(ZL))
	for y = -n, n do for x = -n, n do
		local a, b = abs(x), abs(y) local e = a * b * 1.6 + (a + b) * .9
		local c = e < n * .42 and cP or e < n * .72 and cB or e < n * .98 and cZ
		if c then buffer.writeu32(s.col, ((y + n) * w + x + n) * 4, c) end
	end end
	return s
end
-- odłamki krążące wokół złotego sfinksa: lecą i składają się w ściany
D.POC.p5odl = function(f) f = f % 8 local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .5, 0, 1, f * 45, f * 20) b:m(0, 0, -4, 8, 5, 8, PAL.pskala) b:m(0, 0, -2.4, 9.4, 4.4, 5, PAL.pskala) b:m(0, -2.6, -1.6, 5, .6, 3, PAL.p5murj) b:m(0, 2.6, -.8, 8, .6, 1.4, ZL) return R.duszek(o, { prog = .4, hatch = true }) end
D.POC.p5scian = function(f)
	f = min(2, f) local o = R.model(45, 1.5) local h = ({ .35, .75, 1 })[f + 1]
	o:m(0, 0, 0, 15, 11, 9 * h, PAL.pskala) o:m(1.4, 0, 9 * h, 12, 10, 7 * h, PAL.pskala) o:m(-1.6, 0, 16 * h, 9, 8, 5 * h, PAL.pskala) o:m(0, -5.6, 2, 9, .8, 4 * h, PAL.p5murj) o:m(0, 0, 8.6 * h, 15.6, 11.4, 1.4, ZL) o:m(.6, 0, 15.6 * h, 12.4, 10.4, 1.2, BL) for i = 0, 3 do o:m(-6 + i * 4, -6.4, 0, 3, 3, 1.4 + i % 2 * 1.4, PAL.pskalac) end
	return R.duszek(o, { prog = .4, hatch = true })
end
D.POC.p5zpior = function(f) f = f % 8 local o = R.model(f * 45, 2) local b = o:at(0, 0, .5, 0, 1, 90) b:m(0, 0, -5, .8, .8, 10, PAP) b:m(0, 0, -2.4, 2.8, .6, 6, ZL) b:m(0, 0, 3, 1.8, .7, 2.2, BL) b:m(0, 0, -5.4, 1.4, 1, 2.4, TUR) return R.duszek(o, { prog = .4 }) end
-- słup palącego słońca (dzień); f 0..2
D.POC.p5slup = function(f) -- słup słońca bez konturu: gęsty w środku, przy brzegach raster, więc kotka widać
	f = min(3, f % 4) local sz, w, h = ({ 13, 24, 29, 18 })[f + 1], 64, 250 local s = { w = w, h = h + 16, col = buffer.create(w * (h + 16) * 4), z = buffer.create(w * (h + 16)), ox = -w // 2, oy = -h } buffer.fill(s.z, 0, 250)
	local cB, cJ, cP, cZ = R.u32(R.hx(PAL.oslonaj)), R.u32(R.hx(BL)), R.u32(R.hx(PAP)), R.u32(R.hx(ZL))
	for y = 0, h + 15 do for x = 0, w - 1 do
		local d = abs(x - w / 2 + .5) if y > h then d = math.sqrt(d * d + ((y - h) * 1.7) ^ 2) end local e = d / sz
		local c = e < .3 and ((x + y) % 2 == 0 and cP) or e < .62 and ((x + y) % 2 == 0 and cJ) or e < .8 and (x % 2 == 0 and y % 2 == 0 and cZ) or e >= .8 and e < .9 and cZ or e < 1.15 and e >= .9 and ((x + y * 2) % 4 == 0 and cB)
		if c and (y > 26 or (x * 7 + y * 3) % 26 < y) then buffer.writeu32(s.col, (y * w + x) * 4, c) end
	end end
	return s
end
D.POC.p5iskr = function(f) local o = R.model(45, 1) local q = f % 2 == 0 and 1 or .75 o:m(0, 0, -2 * q, 4 * q, 4 * q, 4 * q, PAL.czer) o:m(0, -2.2 * q, -1.2 * q, 2.4 * q, .6, 2.4 * q, PAP) return R.duszek(o, { prog = .4, cien = false }) end
-- kopiec złotego piachu, który zostaje po sfinksie; f 0..3 coraz wyższy
function D.kopiec(f) local o = R.model(45, 2.4) local h = ({ .3, .6, .85, 1 })[f + 1] for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 11, sin(a) * 8, 0, 7, 6, 1.6 + i % 3 * .6, i % 2 == 0 and PAL.ppiasekj or ZL) end kr(o, 0, 0, 0, 24, 3 * h, PAL.ppiasek) kr(o, 0, 0, 3 * h, 18, 3 * h, ZL) kr(o, 0, 0, 6 * h, 12, 2.6 * h, PAL.ppiasekj) kr(o, 0, 0, 8.6 * h, 6, 1.6 * h, BL) if f > 2 then for q = -1, 1, 2 do o:at(q * .8, -.6, .3, 0, 1, 0, q * 50):m(0, 0, 0, 1.6, .8, 8, q > 0 and TUR or PAL.pindygoj) end end return R.duszek(o, { prog = .5 }) end
-- rozsypywanie: z obrazka znikają piksele od góry; e = 0..1
function D.sypie(s, e)
	local n = { w = s.w, h = s.h, z = s.z, ox = s.ox, oy = s.oy, col = buffer.create(s.w * s.h * 4) }
	for y = 0, s.h - 1 do local pr = e * 2.2 - (y / s.h) * 1.2 for x = 0, s.w - 1 do
		local k = buffer.readu32(s.col, (y * s.w + x) * 4)
		if k ~= 0 and ((x // 2 * 73 + y // 2 * 151 + (x // 2) * (y // 2) * 7) % 97) / 97 > pr then buffer.writeu32(n.col, (y * s.w + x) * 4, k) end
	end end
	return n
end
return D
