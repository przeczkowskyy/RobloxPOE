--!native
--!optimize 2
-- Skarby: strzeżone skrzynie z grupą strażników, kocie ołtarzyki i schowki z rzadkością. Stoją na każdej krainie, a wygląd biorą z niej (Las.luau) albo stąd (miasto).
-- Fale przywołuje i liczy tylko gospodarz pokoju (ev), a każdy gracz widzi ich stan (wid) i ma własny łup. Wiadomości: „skp” = gość prosi o start, „sk” = gospodarz mówi, co się dzieje.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Um = require(script.Parent.Rzeczy), require(script.Parent.Umiejetnosci)
local Las, Be, El, Sc, Mi, Pz = require(script.Parent.Las), require(script.Parent.Bestie), require(script.Parent.Elity), require(script.Parent.Scenka), require(script.Parent.Miejsca), require(script.Parent.Poziomy)
local Sf = require(script.Parent.Strefy)
local Sk = {}
Sk.osci = nil -- sklep za ości podłącza tu init: { zabity(w, o) = padł potwór z fali, gotowy(o) = ołtarz zaliczony, klik(o) = kliknięty zaliczony ołtarz, nowa(n) = nowa wyprawa }
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local c = O.c
local INK, PAP = R.INK, R.PAP
local g = Random.new()
local G, kot = nil, nil -- opis pól: q w init.client.luau
local Ka_ = nil
local function Ka() Ka_ = Ka_ or require(script.Parent.Kampania) return Ka_ end -- Kampania sama wczytuje ten plik, więc pobiera się ją dopiero w grze

-- ---------- wygląd: miasto ----------
-- 1 = kanały, 2 = złomowisko, 3 = muzeum
local function strefa(n) n = Sf.rodzic(n) return n:sub(1, 5) == "kanal" and 1 or n:sub(1, 4) == "zlom" and 2 or 3 end
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
-- ślepia: zamknięte kreski, a w czasie walki świecą
local function oczy(o, y, z, roz, sw, f, k)
	for q = -1, 1, 2 do
		if sw then o:m(q * roz, y, z, 3, .8, 3, f % 2 == 0 and PAL.blyskj or k or PAL.zloto) o:m(q * roz, y - .3, z + .2, .9, .6, 2.6, PAL.tusz)
		else o:m(q * roz, y, z + 1, 3, .7, .9, PAL.tusz) end
	end
end
local function uszy(o, x, y, z, k, w) for q = -1, 1, 2 do o:m(q * x, y, z, 4.6, 3.2, 2.4, k) o:m(q * (x + .3), y, z + 2.4, 2.8, 2.6, 1.8, k) o:m(q * (x + .5), y, z + 4.2, 1.4, 2, 1.2, k) o:m(q * x, y - 1.7, z + .2, 2, .4, 2.6, w) end end
local function zloto(o, z, w, d) o:m(0, 0, z, w, d, .9, PAL.zloto) for i = 0, 5 do o:m(-w * .36 + i * w * .145, (i * 5) % 7 - 3, z + .7, 2.2, 2.2, 1 + i % 2, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
-- strzeżona skrzynia: stan 0 = śpi, 1 = trwa walka, 2..5 = otwiera się; f = klatka 0..3
local function sejf(st, stan, f)
	local o = R.model(0, 1.85)
	local sw, otw = stan == 1, max(0, stan - 1)
	if st == 1 then
		-- stalowy sejf wyłowiony ze ścieku: nity, kółko zamka i szlam
		o:m(0, 0, 0, 21, 14, 1.6, PAL.kmurc) o:m(0, 0, 1.6, 18, 11.4, 9, PAL.kmur)
		for q = -1, 1, 2 do o:m(q * 8, 0, 1.6, 2.4, 12.4, 9.2, PAL.stal) for z = 0, 2 do o:m(q * 8, -6.4, 2.6 + z * 3, 1, .5, 1, PAL.stalj) end end
		oczy(o, -5.9, 6, 4.4, sw, f, PAL.szlamj)
		o:m(0, -6, 2.4, 4.4, .8, 1.2, PAL.stalj) o:m(0, -6, .9 + 1, 1.2, .9, 3, PAL.stalj)
		for i, q in { { -1.4, 3 }, { .2, 4 }, { 7.2, 4 } } do o:m(q[1], -6, 10.6 - q[2], 1.4, .8, q[2], i == 2 and PAL.szlamj or PAL.szlam) end
		if otw > 0 then zloto(o, 10, 14, 8) end
		local w = o:at(0, .56, 1.06, 0, 1, otw * -24)
		w:m(0, -5.7, 0, 18.6, 12, 2.6, PAL.kmurj) w:m(0, -5.7, 2.6, 15, 9, 1.2, PAL.kmur) for q = -1, 1, 2 do w:m(q * 8, -5.7, 0, 2.5, 12.8, 3, PAL.stal) end
		uszy(w, 5, -5.4, 3.6, PAL.kmurj, PAL.szlam) w:m(-3.6, -8.4, 3.6, 5, 4, .7, PAL.szlam)
		if stan == 0 then for i = -4, 4 do w:m(i * 2, -11.8 + abs(i) % 2 * .3, .4 + (i % 2) * .5, 1.8, .9, 1.4, i % 2 == 0 and PAL.stalj or PAL.latarnia) end end
	elseif st == 2 then
		-- pancerna skrzynia z części aut: reflektory zamiast oczu, tablica rejestracyjna i pasy ostrzegawcze
		o:m(0, 0, 0, 20, 13, 2.4, PAL.latarnia) o:m(0, 0, 2.4, 18, 11.4, 8.4, PAL.rdza) for q = -1, 1, 2 do o:m(q * 8.4, 0, 2.4, 1.8, 12.2, 8.6, PAL.rdzac) end
		for q = -1, 1, 2 do
			o:m(q * 4.8, -6, 4.6, 5.4, 1, 5, PAL.stal) o:m(q * 4.8, -6.4, 5.3, 4, .6, 3.6, sw and (f % 2 == 0 and PAL.blyskj or PAL.zloto) or PAL.szyba)
			if sw then o:m(q * 4.8, -6.8, 5.4, 1, .4, 3.4, PAL.tusz) else o:m(q * 4.8, -6.8, 6.7, 4, .4, .9, PAL.tusz) end
		end
		o:m(0, -6, 2.5, 6.4, .8, 2.4, PAL.papier) for i = -1, 1 do o:m(i * 1.6, -6.4, 3.1, .8, .4, 1.2, PAL.tusz) end
		o:m(10, 2, 3, 3, 2.4, 2.4, PAL.stal) o:m(10.6, 2, 5, 1.6, 1.6, 5, PAL.stal) o:m(10.6, 2, 9.8, 2.2, 2.2, 1, PAL.latarnia)
		if otw > 0 then zloto(o, 10.2, 14, 8) end
		local w = o:at(0, .56, 1.08, 0, 1, otw * -24)
		for i = -4, 4 do w:m(i * 2.1, -5.7, 0, 2.1, 12, 2.8, i % 2 == 0 and PAL.zloto or PAL.tusz) end w:m(0, -5.7, 2.8, 15, 9, 1.2, PAL.rdza)
		uszy(w, 5, -5.4, 4, PAL.rdza, PAL.pylj) w:m(0, -5.7, 4, 3, 3, 1, PAL.stalj)
	else
		-- skarb faraona: złoto i fiolet, głowa w pasiastej chuście, sznur na słupkach
		o:m(0, 0, 0, 22, 15, 1.4, PAL.mrokj) o:m(0, 0, 1.4, 20, 13, 1, PAL.zlotoc) o:m(0, 0, 2.4, 17.4, 11, 8, PAL.fioletc)
		for i = -2, 2 do o:m(i * 4, 0, 2.4, 1.2, 11.8, 8.2, PAL.zloto) end o:m(0, 0, 9.4, 18, 11.8, 1.2, PAL.zloto)
		o:m(0, -5.8, 3.2, 12.6, .8, 5.6, PAL.niebc) oczy(o, -6.4, 4.6, 3.4, sw, f, PAL.oslona) o:m(0, -6.4, 3.4, 1.4, .5, 1, PAL.czerj)
		for q = -1, 1, 2 do o:m(q * 5.6, -6.6, 4, 2, .5, .7, PAL.zloto) end
		if otw > 0 then zloto(o, 10.4, 14, 8) end
		local w = o:at(0, .56, 1.08, 0, 1, otw * -24)
		w:m(0, -5.7, 0, 18, 12, 1.4, PAL.zloto) for i = -3, 3 do w:m(i * 2.4, -5.7, 1.4, 2.4, 10.6, 2.8, i % 2 == 0 and PAL.niebc or PAL.zloto) end w:m(0, -5.7, 4.2, 12, 7, 1.2, PAL.fioletc)
		uszy(w, 4.6, -5.4, 4.2, PAL.zloto, PAL.roz) w:m(0, -9.4, 3.8, 1.6, 1.8, 3.4, PAL.zloto) w:m(0, -10, 6, 1.4, 1.4, 1.4, PAL.czer)
	end
	return R.duszek(o, { prog = .5 })
end
local PLOM = { { PAL.zloto, PAL.blyskj }, { PAL.czerj, PAL.zloto } }
-- koci ołtarzyk z ośćmi: stan 0 = czeka, 1 = płonie, 2 = zgasł
local function oltarz(st, stan, f)
	local o = R.model(0, 1.7)
	local a, b, d, id, t = PAL.kosz, PAL.koszc, PAL.kosz, PAL.stal, PAL.stalj
	if st == 1 then kr(o, 0, 0, 0, 21, 2, PAL.kmurc) kr(o, 0, 0, 2, 16, 8, a) kr(o, 0, 0, 4, 17, 1.2, b) kr(o, 0, 0, 7.6, 17, 1.2, b) kr(o, 0, 0, 10, 20, 1.6, PAL.skala) -- beczka przykryta włazem
	elseif st == 2 then for i = 0, 2 do kr(o, i % 2 * .8 - .4, (i * 2) % 3 * .5 - .5, i * 3.4, 19 - i * .6, 3.2, i == 1 and PAL.mrokj or PAL.latarnia) end kr(o, 0, 0, 10.2, 18, 1.4, PAL.stal) id, t = PAL.lakier, PAL.zlotoc -- opony i kołpak
	else o:m(0, 0, 0, 21, 21, 2, PAL.mrokj) o:m(0, 0, 2, 15, 15, 7, PAL.piasek) for q = -1, 1, 2 do o:m(q * 4.4, -7.6, 2.6, 2, .5, 5.6, PAL.niebc) o:m(q * 7.6, -4, 2.6, .5, 2, 5.6, PAL.niebc) end o:m(0, -7.6, 4, 3, .6, 3, PAL.zloto) o:m(0, 0, 9, 19, 19, 2.4, PAL.zloto) id, t = PAL.czarnyp, PAL.zloto end
	local z = 11.6
	-- świece w puszkach; płomień rośnie w czasie walki
	for i, q in { { -7, 2.4 }, { 7, 2.4 }, { -6, -4.4 }, { 6, -4.4 } } do
		o:m(q[1], q[2], z, 3, 3, 1.4, i % 2 == 0 and PAL.czer or PAL.stalj) o:m(q[1], q[2], z + 1.4, 2, 2, 2.4 + i % 3, PAL.papier)
		if stan < 2 then local k = PLOM[stan + 1] local h = stan == 1 and 2.4 + (f + i) % 3 or 1.4 + (f + i) % 2 * .5 o:m(q[1], q[2], z + 3.8 + i % 3, stan == 1 and 1.8 or 1.2, stan == 1 and 1.8 or 1.2, h, k[1]) o:m(q[1], q[2], z + 3.8 + i % 3, 1, 2, h * .5, k[2]) end
	end
	-- rybia ość na talerzu
	o:m(0, -3.4, z, 9.6, 5.4, .7, PAL.niebj) o:m(0, -3.4, z + .7, 7.6, 1, .9, PAL.papier) for i = -1, 2 do o:m(i * 1.6 - .4, -3.4, z + .7, .7, 4.2 - abs(i) * .5, .8, PAL.papier) end o:m(-4, -3.4, z + .7, 2.4, 2.6, 1.6, PAL.papier) o:m(-4.4, -4.8, z + 1.5, .7, .3, .7, PAL.tusz) o:m(4, -3.4, z + .7, 1, 3.6, .9, PAL.papier)
	-- posążek siedzącego kota
	local e = stan == 1 and (f % 2 == 0 and PAL.czerj or PAL.blyskj) or stan == 0 and PAL.zloto or PAL.tusz
	o:m(0, 4, z, 7, 6, 3, id) o:m(0, 4.4, z + 3, 5.4, 4.6, 5, id) for q = -1, 1, 2 do o:m(q * 1.6, 1.4, z, 1.6, 2, 5, id) end o:m(0, 1.9, z + 6, 5.8, .8, 1.3, t)
	local h = o:at(0, .38, (z + 7.4) * .1, 0, 1, stan == 1 and -4 + f % 2 * 3 or 4)
	h:m(0, 0, 0, 7.6, 5.6, 5.4, id) h:m(0, -3, .5, 3, .8, 1.8, t) for q = -1, 1, 2 do h:m(q * 2.6, .4, 5.4, 2.4, 2, 2, id) h:m(q * 2.8, .4, 7.4, 1.2, 1.6, 1.2, id) h:m(q * 2, -3, 2.4, 1.7, .5, 1.6, e) end
	o:m(4.4, 5.4, z, 2, 5, 1.8, id) o:m(5, 3, z, 1.8, 2, 1.6, id)
	return R.duszek(o, { prog = .5 })
end
-- schowki miejskie: n = napis, dz = dźwięk, rys(e) = obrazek zamkniętego (0) i otwartego (1)
local function sch(n, dz, rot, f) return { n = n, dz = dz, rys = function(e) local o = R.model(rot, 1.25) f(o, e) return R.duszek(o, { prog = .5 }) end } end
local SCH = {
	{
		sch("CARDBOARD BOX", "karton", 18, function(o, e)
			o:m(0, 0, 0, 14, 12, 9, PAL.karton) o:m(0, -6.1, 1, 5, .4, 4, PAL.kartonc) for i = -1, 1 do o:m(i * 1.5, -6.4, 3.6, .9, .3, .9, PAL.tusz) end o:m(0, -6.4, 1.8, 2.6, .3, 1.6, PAL.tusz)
			if e == 0 then o:m(0, 0, 9, 14.4, 12.4, .8, PAL.kartonj) o:m(0, 0, 9.8, 2.6, 12.6, .4, PAL.skoraj)
			else o:m(0, 0, 8.4, 11.6, 9.6, .8, PAL.tusz) for q = -1, 1, 2 do o:at(q * .7, 0, .9, 0, 1, 0, q * 116):m(q * -3, 0, 0, 6, 12, .8, PAL.kartonj) o:at(0, q * .6, .9, 0, 1, q * -62):m(0, q * 2.6, 0, 14, 5, .8, PAL.kartonj) end end
		end),
		sch("RUSTY BUCKET", "puszka", 0, function(o, e)
			local b = e == 0 and o or o:at(-.5, 0, .7, 20, 1, 0, 92)
			kr(b, 0, 0, 0, 10, 2, PAL.rdzac) kr(b, 0, 0, 2, 12, 6, PAL.stal) kr(b, 0, 0, 8, 13.4, 3, PAL.stal) kr(b, 0, 0, 4.4, 12.8, 1.4, PAL.rdza) kr(b, 0, 0, 11, 14.4, 1, PAL.stalj)
			if e == 0 then kr(b, 0, 0, 12, 11, .3, PAL.szlam) local r = b:at(.1, .1, 1.2, 30, 1, -16) r:m(0, 0, 0, 2, 1.4, 5, PAL.niebj) r:m(-1.6, 0, 4.6, 2.6, 1.2, 3.4, PAL.nieb) r:m(1.6, 0, 4.6, 2.6, 1.2, 3.4, PAL.nieb) -- wystaje rybi ogon
			else o:m(9, 0, 0, 9, 8, .5, PAL.szlam) o:m(12, -2, 0, 6, 5, .4, PAL.szlamj) end
		end),
		sch("OLD BOOT", "szur", -20, function(o, e)
			local b = e == 0 and o or o:at(.3, 0, .45, 10, 1, 0, 78)
			b:m(0, -1, 0, 7, 13, 1.6, PAL.latarnia) b:m(0, -1.4, 1.6, 6.4, 12, 4, PAL.skora) b:m(0, -5.6, 1.6, 6.8, 4, 3.2, PAL.pien) b:m(0, 2.4, 5.6, 6.4, 6.4, 8, PAL.skora) b:m(0, 2.4, 13.4, 7.2, 7.2, 2, PAL.skoraj) b:m(0, 2.4, 15.4, 4.6, 4.6, .3, PAL.tusz)
			for i = 0, 3 do b:m(0, -1.2 - (i < 1 and 1.4 or 0), 5.6 + i * 2.2, 3.6, .6, .8, PAL.krem) end
		end),
		sch("SARDINE CRATE", "drewno", 12, function(o, e)
			o:m(0, 0, 0, 16, 10, 1.4, PAL.wieko) for q = -1, 1, 2 do for z = 0, 1 do o:m(0, q * 4.6, 1.4 + z * 3.4, 16, 1, 2.8, z == 0 and PAL.kosz or PAL.wieko) o:m(q * 7.6, 0, 1.4 + z * 3.4, 1, 9, 2.8, PAL.wieko) end end o:m(0, 0, 1.4, 14, 8, 2, PAL.tusz)
			if e == 0 then for i = 0, 3 do o:m(-5 + i * 3.4, 0, 3.4 + i % 2, 2.6, 7.6, 3, i % 2 == 0 and PAL.stalj or PAL.stal) o:m(-5 + i * 3.4, -3.4, 5 + i % 2, .8, .6, .8, PAL.tusz) end o:m(0, 0, 7.6, 16.4, 3, .9, PAL.kartonj)
			else o:at(.9, -.9, .1, 40):m(0, 0, 0, 12, 3, .9, PAL.kartonj) o:m(-2, 0, 3.4, 7, 1, .7, PAL.papier) for i = -1, 1 do o:m(-2 + i * 2, 0, 3.4, .7, 4, .7, PAL.papier) end end
		end),
	},
	{
		sch("TOOLBOX", "puszka", 16, function(o, e)
			o:m(0, 0, 0, 16, 9, 6, PAL.czer) o:m(0, 0, 0, 16.6, 9.6, 1.2, PAL.czerc) for q = -1, 1, 2 do o:m(q * 4.6, -4.7, 4, 2, .8, 2.4, PAL.stalj) end
			if e == 0 then o:m(0, 0, 6, 16.4, 9.4, 2.4, PAL.czerc) o:m(0, 0, 8.4, 9, 2, 1, PAL.czer) for q = -1, 1, 2 do o:m(q * 4, 0, 8.4, 1.2, 1.4, 3, PAL.stal) end o:m(0, 0, 11, 9.2, 1.6, 1.2, PAL.latarnia)
			else o:m(0, 0, 5.6, 14, 7, .8, PAL.tusz) for q = -1, 1, 2 do o:at(0, q * .45, .6, 0, 1, q * 118):m(0, q * -2.4, 0, 16.4, 4.8, 1.2, PAL.czerc) end o:at(.2, 0, .6, 24, 1, 0, 30):m(0, 0, 0, 1.4, 1.4, 7, PAL.stalj) end
		end),
		sch("WASHING MACHINE", "rzmetal", 0, function(o, e)
			o:m(0, 0, 0, 15, 13, 1.4, PAL.latarnia) o:m(0, 0, 1.4, 15, 13, 16, PAL.sylw) o:m(0, 0, 17.4, 15.6, 13.6, 1, PAL.krem) o:m(0, -6.7, 13.8, 13, .5, 2.6, PAL.stal) for q = 0, 1 do o:m(-4.4 + q * 2.6, -7, 14.4, 1.4, .4, 1.4, q == 0 and PAL.czer or PAL.zloto) end
			for _, q in { { 10, 5 }, { 5, 10 }, { 8, 8 } } do o:m(0, -6.7, 7.6 - q[2] / 2, q[1], .6, q[2], PAL.stal) o:m(0, -7, 7.6 - q[2] * .36, q[1] * .72, .5, q[2] * .72, e == 0 and PAL.szyba or PAL.tusz) end
			if e == 0 then o:m(-1.6, -7.3, 8.4, 1.4, .3, 1.4, PAL.szybaj) else local d = o:at(-.46, -.72, .76, -100) for _, q in { { 9, 4.6 }, { 4.6, 9 }, { 7, 7 } } do d:m(4, 0, -q[2] / 2, q[1], .7, q[2], PAL.stalj) end o:m(2, -8.4, 0, 6, 5, 1.4, PAL.niebj) o:m(3.6, -7.4, 1.4, 3, 3, 1.4, PAL.czerj) end
		end),
		sch("DEAD LETTER BOX", "rzmetal", -14, function(o, e)
			o:m(0, 0, 0, 3, 3, 10, PAL.pien) o:m(0, 0, 0, 7, 6, 1.4, PAL.pylc) o:m(0, 0, 10, 8, 14, 6, PAL.nieb) o:m(0, 0, 16, 6, 14, 2, PAL.niebj)
			o:m(4.6, 2, 12, .8, 1, 6, PAL.czer) o:m(4.6, 1, 16, .8, 3.4, 2.2, PAL.czer)
			if e == 0 then o:m(0, -7.2, 10.4, 7.4, .7, 6.8, PAL.niebc) o:m(0, -7.7, 13, 2, .5, .9, PAL.zloto)
			else o:m(0, -7.1, 10.8, 6, .5, 5, PAL.tusz) o:at(0, -.72, 1.04, 0, 1, 14):m(0, -3.2, 0, 7.4, 6.6, .8, PAL.niebc) o:at(.3, -1.2, 0, 24):m(0, 0, 0, 6, 4, .6, PAL.papier) end
		end),
		sch("GLOVE BOX", "puszka", 10, function(o, e)
			o:m(0, 1.6, 0, 20, 8, 7, PAL.latarnia) o:m(0, 2, 7, 20.6, 7, 2.4, PAL.mrokj) o:m(-6, -2.6, 2.4, 6.6, 1.6, 6.6, PAL.tusz) for _, q in { { 6, 1.4 }, { 1.4, 6 } } do o:m(-6, -3.6, 5.6 - q[2] / 2, q[1], .9, q[2], PAL.stal) end -- kierownica
			if e == 0 then o:m(5, -2.6, 1.4, 8.6, .9, 4.8, PAL.rdza) o:m(5, -3.2, 4.4, 2.4, .6, .9, PAL.zloto)
			else o:m(5, -2.5, 1.6, 8, .6, 4.4, PAL.tusz) o:at(.5, -.28, .14, 0, 1, 12):m(0, -2.4, 0, 8.6, 5, .9, PAL.rdza) o:m(3.4, -4.4, .9, 3, 2.4, 1.6, PAL.kamizelka) end
			o:m(3, 2, 9.4, 1, 1, 1.6, PAL.stal) o:m(3, 1.6, 10.6, 2.4, 2, 2.4, PAL.krem) for q = -1, 1, 2 do o:m(3 + q * .8, 1.6, 13, .8, .8, .9, PAL.krem) end -- kotek kiwający głową
		end),
	},
	{
		sch("DONATION BOX", "puszka", 0, function(o, e)
			o:m(0, 0, 0, 10, 10, 1.6, PAL.mrokj) o:m(0, 0, 1.6, 4, 4, 5, PAL.zlotoc) o:m(0, 0, 6.6, 11, 9, 1.2, PAL.zloto)
			if e == 0 then o:m(0, 0, 7.8, 10, 8, 8, PAL.szybaj) o:m(0, -4.1, 8, 9, .4, 3 + 0, PAL.zloto) o:m(3.6, -4.2, 11, 1, .4, 3.4, PAL.papier) o:m(0, 0, 15.8, 11, 9, 1.4, PAL.zloto) o:m(0, 0, 17.2, 4.6, 1, .3, PAL.tusz)
			else for _, q in { { -4.6, 0, 3 }, { 4.6, 1, 5 }, { 0, 3.6, 4 } } do o:m(q[1], q[2], 7.8, q[2] > 2 and 9 or .8, q[2] > 2 and .8 or 6, q[3], PAL.szybaj) end o:at(.7, -.9, 0, 30):m(0, 0, 0, 11, 9, 1.4, PAL.zloto) o:m(-2, -1, 7.8, 2, 2, .6, PAL.zloto) end
		end),
		sch("LOST AND FOUND", "drewno", 14, function(o, e)
			o:m(0, 0, 0, 16, 12, 8, PAL.wieko) for q = -1, 1, 2 do o:m(q * 7, 0, 0, 2.2, 12.8, 8.6, PAL.skrzynia) end o:m(0, -6.2, 2, 8, .5, 3.6, PAL.papier) o:m(0, -6.5, 3.4, 5.6, .3, .9, PAL.tusz)
			if e == 0 then o:m(-3, 1, 8, 7, 7, 1.4, PAL.czer) o:m(-3, 1, 9.4, 4.6, 4.6, 4, PAL.czer) o:m(-3, 1, 9.4, 5, 5, 1.2, PAL.zloto) o:m(4, 0, 8, 5, 8, 2, PAL.kamizelka) o:m(4, -6.4, 3, 3.4, 1, 6.4, PAL.kamizelka) for i = 0, 1 do o:m(4, -6.6, 4 + i * 2.4, 3.6, 1, .9, PAL.krem) end
			else o:m(0, 0, 8, 12, 10, .4, PAL.tusz) o:m(9.6, -8, 0, 7, 7, 1.2, PAL.czer) o:m(9.6, -8, 1.2, 4.6, 4.6, 4, PAL.czer) o:m(4, -6.4, 3, 3.4, 1, 5.4, PAL.kamizelka) end
		end),
		sch("GIFT SHOP BAG", "karton", -12, function(o, e)
			if e == 0 then
				o:m(0, 0, 0, 11, 7, 12, PAL.fiolet) o:m(0, -3.6, 2, 5.4, .4, 5, PAL.papier) for q = -1, 1, 2 do o:m(q * 1.9, -3.6, 7, 1.4, .4, 1.4, PAL.papier) o:m(q * 1.2, -3.9, 4.4, .9, .3, 1, PAL.tusz) end -- pyszczek kota na torbie
				for q = -1, 1, 2 do o:m(q * 2.6, 0, 12, 1, 1, 3.4, PAL.krem) end o:m(0, 0, 15, 6.2, 1, 1, PAL.krem) o:m(-2, 1, 12, 4, 4, 2, PAL.czerj) o:m(2, .6, 12, 3, 3, 3, PAL.niebj)
			else local b = o:at(0, 0, .35, 0, 1, 90) b:m(0, 0, -6, 11, 7, 12, PAL.fiolet) o:m(0, -6.3, .8, 9, .4, 5, PAL.tusz) o:m(-2, -9, 0, 4, 4, 1.4, PAL.czerj) o:m(3.6, -8.4, 0, 3, 3, 3, PAL.niebj) end
		end),
		sch("TINY SARCOPHAGUS", "rzut", 20, function(o, e)
			o:m(0, 0, 0, 10, 17, 1.6, PAL.piasekc) o:m(0, 0, 1.6, 9, 16, 4, PAL.zloto)
			local w = e == 0 and o or o:at(.8, .1, -.1, 24, 1, 0, 24)
			if e == 1 then o:m(0, 0, 5.6, 7, 14, .3, PAL.tusz) o:m(-1, 2, 5.6, 2.4, 6, 1, PAL.krem) end
			local z = e == 0 and 5.6 or 4
			w:m(0, 0, z, 9.6, 16.6, 1.6, PAL.niebc) w:m(0, 2.4, z + 1.6, 7, 10, 1.4, PAL.zloto) for i = 0, 2 do w:m(0, i * 3, z + 3, 7.2, 1.2, .4, PAL.niebc) end
			w:m(0, -5, z + 1.6, 7, 5.6, 2.4, PAL.zloto) for q = -1, 1, 2 do w:m(q * 2.6, -2.4, z + 1.6, 1.8, 2, 3.8, PAL.zloto) w:m(q * 1.6, -6, z + 4, 1.2, 1, .4, PAL.tusz) end w:m(0, -7, z + 4, 1, .8, .4, PAL.czerj)
		end),
	},
}
Sk.SCH, Sk.sejf, Sk.oltarz = SCH, sejf, oltarz
local PAM = {}
local function pam(k, f, ...) local s = PAM[k] if not s then s = f(...) PAM[k] = s end return s end
local function jest(n, z) return Las.jest(n) and Las.co(n, z) or nil end
local function schowki(n) return jest(n, "SCHOWKI") or SCH[strefa(n)] end
local function rysSejf(n, sn, f) local w = jest(n, "strongbox") return pam(`{w and n or strefa(n)}sj{sn}{f}`, w or sejf, w and sn or strefa(n), w and f or sn, f) end
local function rysOltarz(n, sn, f) local w = jest(n, "oltarz") return pam(`{w and n or strefa(n)}ol{sn}{f}`, w or oltarz, w and sn or strefa(n), w and f or sn, f) end
local function rysSchowek(n, i, e) return pam(`{Las.jest(n) and n or strefa(n)}sc{i}{e}`, schowki(n)[i].rys, e) end

-- ---------- liczby do strojenia ----------
-- rzadkość schowka w procentach na pierwszej krainie i ile dochodzi z każdą następną (reszta to zwykłe)
local SZ_LEG, SZ_RZ = { 2, .25 }, { 16, .8 }
local DUZA = 570 -- od ilu kratek kraina ma dwie strzeżone skrzynie
local cRZ = { c(PAL.szaryj), c(PAL.niebj), c(PAL.zloto) }
local cZOL, cCZE, cFIO, cSZA = c(PAL.zloto), c(PAL.czerj), c(PAL.fioletj), c(PAL.szaryj)
local FAL = { sejf = 1, oltarz = 4 } -- skrzynia: jedna duża grupa z dowódcą, ołtarz: fale (Paweł, 31.12)
local ZAS = { sejf = 26, oltarz = 13 } -- jak daleko wolno odejść
local CZEKA = 3.5 -- ile sekund wolno być dalej
local PLOMG, PLOMR = .2, .34 -- ołtarzyk: o ile na sekundę gaśnie i o ile odżywa płomień
local ODST = 9 -- ołtarzyk: co ile sekund przychodzi następna fala, nawet gdy poprzednia jeszcze stoi
-- ile kosztują fale: zwykły potwór to 1, ciężki około dwóch i pół; NAJW = najwięcej potworów naraz
local BUD = { sejf = { 11 }, oltarz = { 5, 5.5, 6.5, 8.5 } }
local NAJW = { sejf = 20, oltarz = 14 }
-- kto przychodzi w mieście; w pozostałych krainach mówi o tym pole kto
local KTO = { kanal1 = "szczur proca", kanal2 = "szczur szczur proca szlam osilek", kanal3 = "szczur szczur proca szlam osilek", zlom1 = "wrona opona pies" }
local BEZ = { szop = true } -- ten okrada kotka i ucieka, więc fala nigdy by się nie skończyła

-- ---------- łup ----------
local function dobra(k, luck, jak) local it = Rz.los(k, luck) if it.jak < jak then it = Rz.nowy(Rz.odmiana(it.d.r), jak) end return it end
local function styl() return Rz.nowy(Rz.STYL[g:NextInteger(1, #Rz.STYL)], 1) end
local function wlo(id, ile) return Rz.nowy(id, ile or 1) end
function Sk.losRzad(nr, luck)
	local l, r = 1 + (luck or 0) / 100, g:NextNumber() * 100
	local a = (SZ_LEG[1] + SZ_LEG[2] * (nr - 1)) * l
	return r < a and 3 or r < a + (SZ_RZ[1] + SZ_RZ[2] * (nr - 1)) * l and 2 or 1
end
-- schowek: drobne złoto albo nic, a im lepszy kolor napisu, tym pewniejsza rzecz
function Sk.lupSchowka(rz, nr, luck)
	local l, r = { zl = 0, exp = 0, rz = {} }, g:NextNumber()
	local function d(it) table.insert(l.rz, it) end
	if rz == 1 then
		if r < .55 then l.zl = g:NextInteger(4, 9) * nr elseif r < .62 then d(Rz.los(1, luck)) elseif r < .68 then d(wlo("wl2")) end
	elseif rz == 2 then
		l.zl = g:NextInteger(30, 50) * nr
		if r < .45 then d(dobra(2, luck, 2)) elseif r < .8 then d(wlo(g:NextNumber() < .7 and "wl2" or "wl3")) end
	else
		l.zl = g:NextInteger(130, 180) * nr
		d(dobra(6, luck, r < .25 and 4 or 3)) d(g:NextNumber() < .5 and styl() or wlo("wl4"))
		if g:NextNumber() < .5 then d(wlo("wl3")) end
		if g:NextNumber() < .2 then d(Rz.losRuna(3)) end
	end
	return l
end
-- strzeżona skrzynia: zawsze dobra rzecz, często druga, kłębek stylu i sporo złota
function Sk.lupSejfu(nr, luck)
	local l, r = { zl = g:NextInteger(105, 135) * nr, exp = 0, rz = {} }, g:NextNumber()
	table.insert(l.rz, dobra(6, luck, r < .04 and 4 or r < .36 and 3 or 2))
	if g:NextNumber() < .3 then table.insert(l.rz, Rz.los(2, luck)) end
	table.insert(l.rz, g:NextNumber() < .4 and styl() or wlo("wl3"))
	return l
end
-- ołtarzyk: włóczka, doświadczenie i czasem tom umiejętności
function Sk.lupOltarza(nr, luck)
	local l, r = { zl = g:NextInteger(20, 40) * nr, exp = Ka().expOltarz(O.gdzie), rz = {} }, g:NextNumber()
	table.insert(l.rz, wlo("wl2")) table.insert(l.rz, wlo(r < .12 and "wl4" or r < .6 and "wl3" or "wl2"))
	if g:NextNumber() < .35 then table.insert(l.rz, styl()) end
	if g:NextNumber() < .25 then table.insert(l.rz, Um.rzecz(Um.los(g, 2))) end
	if g:NextNumber() < .25 then table.insert(l.rz, dobra(6, luck, 2)) end
	return l
end

-- ---------- gdzie co stoi ----------
local OBI = {} -- [plansza] = moje rzeczy na niej, te same tabele, które dostaje Miejsca
local poz = {} -- { ile sekund, co zrobić }: małe opóźnienia przy otwieraniu
local function pozniej(t, f) table.insert(poz, { t, f }) end
local function odl2(o, x, y) return (o.x - x) ^ 2 + (o.y - y) ^ 2 end
-- losowanie miejsc ma ziarno z numeru krainy, więc u wszystkich graczy i przy każdej wyprawie wychodzi tak samo
local function rozmiesc(n, t)
	local u, nr, zn = Pz[n], t.pok.nr, t.znak
	local gs = Random.new(Ka().POZ[n].nr * 131 + 7)
	local zapis, zle, S, ile = { E = {}, A = {}, h = {} }, {}, nil, 0
	for j = 0, #u - 1 do for i = 0, #u[j + 1] - 1 do
		local z, q = zn(n, i, j), j * 1000 + i
		if z ~= " " then ile += 1 end
		if zapis[z] then table.insert(zapis[z], q) end
		if z == "S" then S = q end
		if (z == "S" or z == "M" or z == "B" or z == "X") and nr[q] then zle[nr[q]] = true end
	end end
	-- kratki po kolei od wejścia; za ukryty mur i w sale bossów nie zaglądamy
	local d, kol, a = { [S] = 0 }, { S }, 1
	while kol[a] do
		local p = kol[a] a += 1
		for _, r in { 1, -1, 1000, -1000 } do
			local b = p + r
			if not d[b] then local z = zn(n, b % 1000, b // 1000) if z ~= " " and z ~= "" and z ~= "~" and z ~= "L" then d[b] = d[p] + 1 table.insert(kol, b) end end
		end
	end
	local kand = {}
	for _, q in kol do
		local i, j, ok = q % 1000, q // 1000, true
		if zn(n, i, j) ~= "." or not nr[q] or zle[nr[q]] or not (zn(n, i - 1, j) == " " or zn(n, i, j - 1) == " ") then continue end
		for x = -1, 1 do for y = -1, 1 do local z, k = zn(n, i + x, j + y), nr[q + y * 1000 + x] if z ~= " " and z ~= "." and z ~= "~" and z ~= "" or k and k ~= nr[q] then ok = false end end end
		if not ok then continue end
		local w = 0
		for x = -3, 3 do for y = -3, 3 do if nr[q + y * 1000 + x] == nr[q] and zn(n, i + x, j + y) ~= "~" then w += 1 end end end
		table.insert(kand, { q = q, d = d[q], w = w, p = nr[q], los = gs:NextNumber() })
	end
	local wziete = {}
	for _, l in zapis do for _, q in l do table.insert(wziete, { q = q, p = nr[q] }) end end
	local function dal(k, m, inne) for _, w in wziete do if math.max(abs(w.q % 1000 - k.q % 1000), abs(w.q // 1000 - k.q // 1000)) < m or inne and w.p == k.p then return false end end return true end
	-- stoi = czy rzecz o promieniu r się tam mieści i czy jest gdzie stanąć obok; oddaje jej miejsce i miejsce dla kotka
	local function stoi(q, r, zwrot)
		local i, j = q % 1000, q // 1000
		local cx, cy = t.srodek(n, i, j)
		local wx = zn(n, i - 1, j) == " " and -1 or zn(n, i + 1, j) == " " and 1 or 0
		local wy = zn(n, i, j - 1) == " " and 1 or zn(n, i, j + 1) == " " and -1 or 0
		-- jak najbliżej ściany; w mieście mury wchodzą głębiej w kratkę niż drzewa w lesie
		for s = zwrot and 1 or .3, -1.8, -.35 do
			local x, y, ok = cx + wx * s, cy + wy * s, true
			for _, p in { { 0, 0 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } } do if G.zajete(x + p[1] * r * .8, y + p[2] * r * .8) then ok = false end end
			if ok then for _, p in zwrot and { { .7, -.7 }, { 0, -1 }, { 1, 0 }, { -.7, -.7 }, { .7, .7 } } or { { 1, 0 }, { .9, -.4 }, { .7, -.7 }, { 0, -1 }, { -.7, -.7 }, { .7, .7 } } do -- z boku skrzyni, żeby kotek nie zasłaniał jej ślepi
				local X, Y = x + p[1] * (r + 1.1), y + p[2] * (r + 1.1)
				if not G.zajete(X, Y) and not G.zajete(X + .5, Y) and not G.zajete(X, Y - .5) then return true, x, y, X, Y end
			end end
		end
		return false, cx, cy, cx + (r + 1) * .7, cy - (r + 1) * .7
	end
	local wyn = {}
	local function dodaj(typ, q, r) local _, x, y, X, Y = stoi(q, r, typ == "h") table.insert(wyn, { typ = typ, q = q, x = x, y = y, st = { X, Y } }) end
	local function szukaj(typ, r, war, ocena)
		local naj = nil
		for _, k in kand do if war(k) and (not naj or ocena(k) > ocena(naj)) and stoi(k.q, r, typ == "h") then naj = k end end
		if naj then table.insert(wziete, naj) dodaj(typ, naj.q, r) end
		return naj
	end
	local pierwsza = n == "kanal1" or Sf.wNorze(n) -- pierwszy poziom jest do nauki, a w sekretnych miejscach czeka już skrzynia: same schowki
	for _, q in zapis.E do dodaj("E", q, 1.9) end for _, q in zapis.A do dodaj("A", q, 1.8) end for _, q in zapis.h do dodaj("h", q, .9) end
	if #zapis.E == 0 and not pierwsza then for k = 1, ile >= DUZA and 2 or 1 do
		if not szukaj("E", 1.9, function(q) return q.w > 20 and q.d > 8 and dal(q, k == 1 and 5 or 13, true) end, function(q) return q.w * .5 + min(q.d, 40) * .25 + q.los * 7 end) and k == 1 then szukaj("E", 1.9, function(q) return q.w > 13 and dal(q, 4) end, function(q) return q.w + q.los end) end
	end end
	if #zapis.A == 0 and not pierwsza then if not szukaj("A", 1.8, function(q) return q.w > 18 and q.d > 6 and dal(q, 8, true) end, function(q) return q.w * .4 + q.los * 9 end) then szukaj("A", 1.8, function(q) return q.w > 13 and dal(q, 5) end, function(q) return q.w + q.los end) end end
	if #zapis.h == 0 then
		local trzeba = math.clamp(5 + floor((ile - 300) / 70 + .5), 5, 9)
		for runda = 1, 3 do for _ = 1, trzeba do
			local jestJ = 0 for _, w in wyn do if w.typ == "h" then jestJ += 1 end end
			if jestJ >= trzeba or not szukaj("h", .9, function(q) return dal(q, 6 - runda, runda == 1) end, function(q) return q.los end) then break end
		end end
	end
	return wyn, gs
end
local wybrano -- co się dzieje po kliknięciu; niżej
local function wolny(o) o.zuz, o.sn, o.t0, o.mini = nil, 0, nil, o.mi o.tab = o.nap end
local function losuj(o, nr) o.rz = Sk.losRzad(nr, G.luck()) o.nap = o.sch.n o.kolN, o.kol, o.ramN = cRZ[o.rz], ({ PAL.szary, PAL.nieb, PAL.zloto })[o.rz], cRZ[o.rz] end -- rzadkość mówi sam kolor tabliczki (Paweł)
function Sk.buduj(n, l, t)
	local wyn, gs = rozmiesc(n, t)
	local m, sch, nr = {}, schowki(n), Ka().POZ[n].nr
	OBI[n] = m
	local kolej = {} for i = 1, #sch do kolej[i] = i end gs:Shuffle(kolej)
	local ih = 0
	for _, w in wyn do
		local o = { id = `{n}{w.typ}{w.q}`, x = w.x, y = w.y, z = 0, q = w.q, st = w.st, sn = 0, n = n, gdy = function(o) wybrano(o) end }
		if w.typ == "h" then
			ih += 1
			local i = kolej[(ih - 1) % #sch + 1]
			o.sk, o.mi, o.sch, o.ik, o.wz = "schowek", "schowek", sch[i], "mp_sch", 2.3
			o.rys = function(_, o_) return rysSchowek(n, i, o_.sn) end
			losuj(o, nr)
		elseif w.typ == "E" then
			o.sk, o.mi, o.nap, o.ik, o.wz, o.kol, o.kolN = "sejf", "strongbox", "GUARDED CHEST", "mp_box", 3.7, PAL.zlotoc, cZOL
			o.rys = function(cz, o_) return rysSejf(n, o_.sn == 9 and min(5, 2 + floor((G.czas() - o_.t0) * 9)) or o_.sn, o_.sn == 1 and floor(cz * 6) % 4 or 0) end
		else
			o.sk, o.mi, o.nap, o.ik, o.wz, o.kol, o.kolN = "oltarz", "oltarz", "BONE ALTAR", "mp_olt", 4.1, PAL.czer, cCZE
			o.rys = function(cz, o_) return rysOltarz(n, o_.sn, o_.sn < 2 and floor(cz * (o_.sn == 1 and 9 or 3)) % 4 or 0) end
		end
		wolny(o)
		-- przez rzecz się nie przechodzi, ale pociski lecą nad nią
		local rx, ry = w.typ == "h" and .6 or 1.5, w.typ == "h" and .5 or w.typ == "E" and 1 or 1.4
		for a = floor((o.x - rx + 85) * 2), floor((o.x + rx + 85) * 2) do for b = floor((o.y - ry + 85) * 2), floor((o.y + ry + 85) * 2) do local k = b * 340 + a if k >= 0 and k < 115600 and buffer.readu8(O.kolizje, k) == 0 then buffer.writeu8(O.kolizje, k, 1) end end end
		table.insert(m, o) table.insert(l, o)
	end
end

-- ---------- fale ----------
local ev = nil -- walka liczona przez gospodarza: { o, rodz, fala, t, cze = ile jeszcze ma wyrosnąć, w = żywe potwory, poza, pl, ma, trz, hb }
local wid = nil -- to samo widziane przez każdego gracza: { o, rodz, fala, zost, razem, pl, ma, trz, t = od kiedy cisza, poza }
local pros, bylaScena = -9, false
local kosci = {} -- ości lecące z pokonanych do ołtarzyka
local blaski = {} -- promienie nad legendarnym znaleziskiem
function Sk.trwa() return wid ~= nil and wid.o.n == O.gdzie end
Sk.stanFal = function() return wid end
-- czy jakiś ołtarz tej krainy (także zaliczony) stoi bliżej niż r od punktu
function Sk.przyOltarzu(x, y, r) for _, o in OBI[O.gdzie] or {} do if o.sk == "oltarz" and (o.x - x) ^ 2 + (o.y - y) ^ 2 < r * r then return true end end return false end
local function znajdz(id) for _, o in OBI[O.gdzie] or {} do if o.id == id then return o end end return nil end
local function kto(x, y, ro) -- czy w pobliżu jest żywy kot
	if kot.hp > 0 and odl2(kot, x, y) < ro * ro then return true end
	for _, k in G.inni or {} do if k.gotowy and k.hp > 0 and odl2(k, x, y) < ro * ro then return true end end
	return false
end
local function pyl(x, y, ro, n, kol, v, z) for _ = 1, n do G.kostka(x + g:NextNumber(-ro, ro), y + g:NextNumber(-ro, ro), z or .2, kol[g:NextInteger(1, #kol)], v or 5) end end
local ZIEM, ISK, KOSC, OGN = { PAL.skala, PAL.kanalj, PAL.piasek }, { PAL.zloto, PAL.blyskj, PAL.papier }, { PAL.papier, PAL.krem, PAL.sylw }, { PAL.czerj, PAL.zloto, PAL.czer }
-- dwie listy: lekkie i ciężkie potwory tej krainy
local GR = {}
local function grupy(n)
	local q = GR[n]
	if q then return q end
	q = { {}, {} } GR[n] = q
	local p = Ka().POZ[n]
	local lista, bylo = {}, {}
	if KTO[n] then lista = KTO[n]:split(" ") else
		local kl = {} for z in p.kto or {} do if z ~= "N" then table.insert(kl, z) end end table.sort(kl)
		for _, z in kl do for _, ty in p.kto[z]:split(" ") do table.insert(lista, ty) end end
	end
	for _, ty in lista do local T = Be.T[ty] if T and not T.boss and not T.stoi and not BEZ[ty] and (T.hoj or 1) > 0 and not bylo[ty] then bylo[ty] = true table.insert(q[(T.hoj or 1) > 1 and 2 or 1], ty) end end
	if #q[1] == 0 then q[1] = #q[2] > 0 and q[2] or { "szczur" } end
	return q
end
Sk.grupy = grupy
local function koszt(ty) local T = Be.T[ty] return (T.hoj or 1) > 1 and (T.hp > 300 and 2.8 or 2.2) or T.hp > 130 and 1.6 or T.hp < 66 and .8 or 1 end
-- skład fali: lista { typ, ulepszony }
function Sk.sklad(n, rodz, fala, koty)
	local q, nr, l = grupy(n), Ka().POZ[n].nr, {}
	local sejf = rodz == "sejf"
	local b = (BUD[rodz][fala] + nr * (sejf and 1.3 or .45)) * (1 + .35 * ((koty or 1) - 1))
	local ciez = #q[2] > 0 and (sejf and (nr >= 6 and 3 or 2) or fala == FAL.oltarz and 2 or fala == FAL.oltarz - 1 and 1) or 0
	-- pierwszy w grupie przy skrzyni to dowódca: ulepszony, najcięższy, jaki tu mieszka
	for i = 1, ciez do local ty = q[2][g:NextInteger(1, #q[2])] table.insert(l, { ty, sejf and i == 1 }) b -= koszt(ty) end
	local a, d = q[1][g:NextInteger(1, #q[1])], q[1][g:NextInteger(1, #q[1])]
	while b > .4 and #l < NAJW[rodz] do local ty = #l % 3 == 2 and d or a table.insert(l, { ty }) b -= koszt(ty) end
	if sejf and ciez == 0 then l[1][2] = true end
	return l
end
local function wyslij() local e = ev G.slij("sk", "stan", e.o.id, e.fala, e.zost or 0, e.razem or 0, floor(e.pl * 100), e.ma, e.trz) end
-- nowa fala: najpierw kręgi na ziemi, potem z ziemi wyrastają potwory
local function fala()
	local e, o = ev, ev.o
	e.fala += 1 e.przerwa = nil e.tf = 0
	local n = O.gdzie
	local l, zajete = Sk.sklad(n, e.rodz, e.fala, G.ile()), {}
	local od, do_ = 5, e.rodz == "oltarz" and 11 or 13 -- w ciasnych miejscach krąg sam się zwęża
	for i, s in l do
		local T, X, Y = Be.T[s[1]], nil, nil
		for pr = 1, 60 do
			local a, r = g:NextNumber(0, 2 * pi), g:NextNumber(od - pr * .03, do_ - pr * .08)
			local x, y = o.x + cos(a) * r, o.y + sin(a) * r
			local ok = not G.zajete(x, y) and not G.zajete(x + T.r, y) and not G.zajete(x - T.r, y) and Ka().widziane(x, y) and G.prosto(x, y, o.st[1], o.st[2]) and (pr > 40 or odl2(kot, x, y) > 9)
			if ok and pr < 50 then for _, z in zajete do if (z[1] - x) ^ 2 + (z[2] - y) ^ 2 < 2.4 then ok = false end end end
			if ok then X, Y = x, y break end
		end
		if not X then X, Y = G.wolne(o.st[1] + g:NextNumber(-1.5, 1.5), o.st[2] - g:NextNumber(.5, 2)) end
		table.insert(zajete, { X, Y })
		e.cze += 1 e.trz += 1
		Be.strefa(X, Y, T.r + .5, .95 + i * .07, 0, nil, function(x, y)
			if ev ~= e then return end
			e.cze -= 1
			local w = G.nowy(s[1], x, y, Ka().POZ[n].mo)
			if s[2] then El.ustaw(w, 2) end
			w.skarb, w.bezl, w.zly, w.wst, w.skg = e, true, true, .45, .5
			w.gl, w.rot = .5, G.kat(kot.x - x, kot.y - y)
			table.insert(e.w, w)
			pyl(x, y, T.r, 8, ZIEM, 6) G.dzwiek("rozpad", .35, 1.3 + g:NextNumber() * .3)
		end, cFIO)
	end
	e.razem = #l
	G.dzwiek("werbel", .5, 1) G.wstrzas(2.5)
	e.hb = 0
end
local function otworzWid(o, cicho)
	wid = { o = o, rodz = o.sk, fala = 0, zost = 0, razem = 0, pl = 1, ma = 0, trz = 0, t = 0, poza = 0, cz = 0 }
	o.tab = nil
	local blisko = odl2(kot, o.x, o.y) < 700 and kot.hp > 0
	if o.sk == "oltarz" or cicho or not blisko or Mi.zajety() then
		if not o.zuz then o.sn = 1 end
		if cicho or not blisko then return end
	end
	if o.sk == "oltarz" then
		G.dzwiek("ogien", 1, .7) G.dzwiek("osc", .9, .7) G.wstrzas(4)
		for i = 0, 2 do G.krag(o.x, o.y, ZAS.oltarz - i * 2, .5 + i * .1, i == 1 and cZOL or cCZE) end
		pyl(o.x, o.y, 1, 26, OGN, 7, 1.6)
		Ka().baner("KEEP THE FLAME ALIVE", "stay in the circle", cCZE)
	elseif not Mi.zajety() then
		-- filmik: kamera na skrzyni, zapalają się ślepia, skrzynia ryczy
		local w = { dx = o.x, dy = o.y, x = o.x, y = o.y, hp = 1, z = 0, bt = { n = "THE GUARDS ARE COMING" } }
		local a = bylaScena and .3 or .75
		bylaScena = true
		G.zamknij()
		Sc.wlasna(w, { dl = a + 1.75, im = a + .55, f = function(_, t, N)
			if t > a and N.raz("oczy") then
				if not o.zuz then o.sn = 1 end
				G.dzwiek("rzmetal", .9, .6) G.krag(o.x, o.y, 2.6, .4, cZOL) pyl(o.x, o.y - 1, .8, 10, ISK, 4, 1)
			end
			if t > a + .45 and N.raz("ryk") then
				G.dzwiek("wielkie", 1, .8) G.wstrzas(8) for i = 0, 2 do G.krag(o.x, o.y, 7 - i * 2, .6 - i * .1, i == 1 and cZOL or cCZE) end
				pyl(o.x, o.y, 1.8, 26, ZIEM, 7)
			end
		end }, "beat them all and their captain", function() end)
	end
end
local function zacznij(o)
	ev = { o = o, rodz = o.sk, fala = 0, t = 0, tf = 0, cze = 0, w = {}, poza = 0, pl = 1, ma = 0, trz = 0, hb = 1, przerwa = o.sk == "oltarz" and 1.1 or .5 }
	G.slij("sk", "start", o.id)
	otworzWid(o)
end
-- fale nie zaczynają się, gdy trwa walka z bossem albo inne fale
local function wolnoTeraz(cicho)
	local b = Ka().boss
	local t = (ev or wid) and "ONE FIGHT AT A TIME" or (Ka().zamknieta() or b and b.hp > 0) and "THE BOSS IS WATCHING" or nil
	if t and not cicho then G.dzwiek("nie") G.napis(t, PAP) end
	return t == nil
end
local function pokazLup(l, x, y)
	if l.zl > 0 then G.monety(x, y, l.zl) end
	for _, it in l.rz do G.upusc(it, x, y) end
	if l.exp > 0 then G.daj(0, l.exp) G.napis(`+{l.exp} EXP`, c(PAL.fioletj)) end
	Sk.ostatni = l
end
local function wygrana(o, wsp)
	-- łup dostaje każdy, kto był blisko i jeszcze tej skrzyni nie otworzył
	if o.zuz or odl2(kot, o.x, o.y) > 2500 then return end
	o.zuz, o.mini, o.tab = true, nil, nil
	local nr, x, y = Ka().POZ[o.n].nr, o.st[1], o.st[2]
	x, y = o.x + (x - o.x) * .8, o.y + (y - o.y) * .8
	if o.sk == "sejf" then
		o.sn, o.t0 = 9, G.czas()
		G.dzwiek("rzmetal", .8, 1.1) G.dzwiek("otworz", 1, .8)
		pozniej(.45, function()
			if O.gdzie ~= o.n then return end
			G.dzwiek("lup3", 1) G.dzwiek("wiwat", .8) G.wstrzas(5)
			for i = 0, 2 do G.krag(o.x, o.y, 5 - i * 1.4, .4 + i * .1, i == 1 and PAP or cZOL) end
			pyl(o.x, o.y, .8, 34, ISK, 8, 1.4)
			Ka().baner("THE CHEST IS YOURS!", "well fought, kitty", cZOL)
			table.insert(blaski, { x = o.x, y = o.y, t = 0, dl = 1.6, k = 2 })
			pokazLup(Sk.lupSejfu(nr, G.luck()), x, y)
		end)
	else
		o.sn = 2
		G.dzwiek("poziom", .8, .8) G.dzwiek("lup2", 1) G.wstrzas(4)
		for i = 0, 3 do G.krag(o.x, o.y, 2 + i * 2, .35 + i * .1, i % 2 == 0 and cZOL or PAP) end
		pyl(o.x, o.y, .8, 30, KOSC, 8, 1.8)
		Ka().baner("THE ALTAR PURRS", "your naps are blessed", cZOL)
		if kot.hp > 0 and kot.hp < kot.mhp then kot.hp, kot.puls = kot.mhp, 1 G.napis("FULLY HEALED", c(PAL.zielj)) G.dzwiek("mikstura", .7) end
		pokazLup(Sk.lupOltarza(nr, G.luck()), x, y)
		if Sk.osci then o.tab = o.nap Sk.osci.gotowy(o) end
	end
end
local function koniec(o, ok)
	local bylo = wid
	wid = nil
	table.clear(kosci)
	if ok then wygrana(o) end
	if not o.zuz then o.sn, o.tab = 0, o.nap end
	if not ok and bylo and odl2(kot, o.x, o.y) < 3600 then
		G.dzwiek("nie") G.dzwiek("zamknij", .8, .7)
		Ka().baner(o.sk == "sejf" and "THE CHEST FELL ASLEEP" or "THE FLAME WENT OUT", o.sk == "sejf" and "come back and wake it" or "the old cat sighs", cCZE)
	end
end
-- potwory z fal znikają w kłębie pyłu
local function sprzatnij(e)
	for _, w in G.wrogowie do
		if w.hp > 0 and (w.skarb == e or w.pan and w.pan.skarb == e) then
			w.hp, w.umar, w.bezl, w.t = 0, true, true, 0
			pyl(w.x, w.y, .7, 10, ZIEM, 5) if G.znikl then G.znikl(w) end
		end
	end
end
local function rozstrzygnij(ok)
	local e = ev
	ev = nil
	G.slij("sk", "koniec", e.o.id, ok)
	if not ok then sprzatnij(e) end
	koniec(e.o, ok)
end
local function krokEv(dt)
	local e, o = ev, ev.o
	if Sc.jest() then return end
	e.t += dt
	-- kto jeszcze żyje; zagubionych i zaklinowanych ściąga z powrotem
	local zyje = 0
	for _, w in G.wrogowie do if w.pan and w.pan.skarb == e and w.skarb ~= e and w.hp > 0 then w.skarb, w.skd = e, true e.razem += 1 table.insert(e.w, w) end end -- małe szlamy i inni przywołani też należą do fali
	for i = #e.w, 1, -1 do
		local w = e.w[i]
		if w.hp <= 0 then table.remove(e.w, i) if not w.skd then e.ma += 1 end continue end
		zyje += 1
		if w.skg then w.skg = max(0, w.skg - dt * 1.2) w.gl = w.skg if w.skg == 0 then w.skg, w.gl = nil, nil end end
		w.zgub = (kto(w.x, w.y, 14) and not w.ukr) and 0 or (w.zgub or 0) + dt
		if w.zgub > 4 then w.zgub = 0 w.x, w.y = G.wolne(o.st[1] + g:NextNumber(-3, 3), o.st[2] - g:NextNumber(0, 3)) w.dx, w.dy, w.zly = w.x, w.y, true pyl(w.x, w.y, .7, 12, ZIEM, 6) end
	end
	e.zost = zyje + e.cze
	-- ucieczka albo śmierć
	if e.rodz == "sejf" then
		if kto(o.x, o.y, ZAS.sejf) then e.poza = 0 else e.poza += dt * (kto(o.x, o.y, 60) and 1 or 2.4) end
		if e.poza > CZEKA then rozstrzygnij(false) return end
	else
		e.pl = math.clamp(e.pl + (kto(o.x, o.y, ZAS.oltarz + .4) and PLOMR or -PLOMG) * dt, 0, 1)
		if e.pl <= 0 then rozstrzygnij(false) return end
	end
	e.tf += dt
	if e.przerwa then
		e.przerwa -= dt
		if e.przerwa <= 0 then fala() end
	elseif e.zost == 0 then
		if e.fala >= FAL[e.rodz] then rozstrzygnij(true) return end
		e.przerwa = e.rodz == "sejf" and 1.5 or .3
	elseif e.rodz == "oltarz" and e.fala < FAL.oltarz and e.tf > ODST then fala() end
	local q = wid
	if q then
		if q.fala ~= e.fala or q.zost ~= e.zost then e.hb = min(e.hb, .05) end
		q.fala, q.zost, q.razem, q.pl, q.ma, q.trz, q.t = e.fala, e.zost, e.razem or 0, e.pl, e.ma, e.trz, 0
	end
	e.hb -= dt
	if e.hb <= 0 then e.hb = .9 wyslij() end
end
-- wiadomości z pokoju; e = { "sk", co, id, ... } albo { "skp", id }
function Sk.zdalnie(e)
	if e[1] == "skp" then
		local o = znajdz(e[2])
		if not G.gosc() and o and o.sk ~= "schowek" and wolnoTeraz(true) then zacznij(o) end
		return
	end
	if not G.gosc() then return end
	local o = znajdz(e[3])
	if not o or o.sk == "schowek" then return end
	local function l(i, a, b) local v = e[i] return type(v) == "number" and v == v and math.clamp(v, a, b) or a end
	if e[2] == "start" then ev = nil otworzWid(o)
	elseif e[2] == "stan" then
		if not wid or wid.o ~= o then otworzWid(o, true) end
		wid.fala, wid.zost, wid.razem, wid.pl, wid.ma, wid.trz, wid.t = l(4, 0, 9), l(5, 0, 60), l(6, 0, 60), l(7, 0, 100) / 100, l(8, 0, 99), l(9, 0, 99), 0
	elseif e[2] == "koniec" then koniec(o, e[4] == true) end
end

-- ---------- schowki ----------
local PUSTO = { "JUST CRUMBS", "A HAIRBALL. YOURS?", "ONE SOCK. DAMP.", "DUST BUNNY ESCAPED", "SOMEONE NAPPED HERE", "AN ANGRY MOTH" }
local function otworzSchowek(o)
	if o.zuz then return end
	o.zuz, o.sn, o.tab, o.mini = true, 1, nil, nil
	local nr = Ka().POZ[o.n].nr
	local l = Sk.lupSchowka(o.rz, nr, G.luck())
	local x, y = o.x + (o.st[1] - o.x) * .6, o.y + (o.st[2] - o.y) * .6
	G.dzwiek(o.sch.dz or "karton", 1, .95 + g:NextNumber() * .15)
	pyl(o.x, o.y, .5, 8, ZIEM, 4, .6)
	if o.rz == 1 then
		if l.zl == 0 and #l.rz == 0 then G.napis(PUSTO[g:NextInteger(1, #PUSTO)], cSZA) G.dzwiek("pyk", .5, 1.4) elseif l.zl > 0 then G.dzwiek("zloto", .8) G.napis(`+{l.zl} GOLD`, cZOL) end
	elseif o.rz == 2 then
		G.dzwiek("lup2", 1) G.wstrzas(2) G.krag(o.x, o.y, 2.4, .4, cRZ[2]) G.krag(o.x, o.y, 1.4, .3, PAP)
		pyl(o.x, o.y, .5, 16, { PAL.niebj, PAL.papier, PAL.zloto }, 6, 1) G.napis(`+{l.zl} GOLD`, cZOL)
	else
		-- legendarne znalezisko ma być słychać i widać z daleka
		G.dzwiek("lup4", 1) G.dzwiek("wiwat", 1) G.dzwiek("skarb") G.wstrzas(9)
		for i = 0, 4 do G.krag(o.x, o.y, 1.5 + i * 1.6, .35 + i * .12, i % 2 == 0 and cZOL or PAP) end
		pyl(o.x, o.y, .6, 60, ISK, 10, 1)
		table.insert(blaski, { x = o.x, y = o.y, t = 0, dl = 2.6, k = 3 })
		Ka().baner("LEGENDARY FIND!", `in {(("AEIOU"):find(o.sch.n:sub(1, 1), 1, true)) and "an" or "a"} {o.sch.n}!`, cZOL)
	end
	pokazLup(l, x, y)
end
wybrano = function(o)
	if o.zuz and o.sk == "oltarz" and Sk.osci and kot.hp > 0 then Sk.osci.klik(o) return end
	if o.zuz or kot.hp <= 0 then return end
	if o.sk == "schowek" then otworzSchowek(o) return end
	if not wolnoTeraz() then return end
	-- fale przywołuje gospodarz pokoju, gość tylko prosi
	if G.gosc() then if G.czas() - pros > 1 then pros = G.czas() G.slij("skp", o.id) end else zacznij(o) end
end

-- ---------- upływ czasu ----------
function Sk.start(q) G = q kot = q.kot Be.dodatek = Sk.podloga end
local zapas, tz = {}, 0 -- obrazki do policzenia zawczasu, po jednym co kilka klatek
local czyste = {} -- [plansza] = rupiecie już odsunięte od moich rzeczy
function Sk.wejdz(n)
	ev, wid = nil, nil
	table.clear(poz) table.clear(kosci) table.clear(blaski)
	for i = #G.wrogowie, 1, -1 do local w = G.wrogowie[i] if w.skarb or w.pan and w.pan.skarb then table.remove(G.wrogowie, i) end end
	for _, o in OBI[n] or {} do if not o.zuz then wolny(o) elseif o.sk == "sejf" then o.sn = 5 end end
	table.clear(zapas)
	for f = 0, 3 do table.insert(zapas, function() rysSejf(n, 1, f) end) table.insert(zapas, function() rysOltarz(n, 1, f) end) table.insert(zapas, function() rysSejf(n, 2 + f, 0) end) end
	table.insert(zapas, function() rysOltarz(n, 2, 0) end)
	-- rupiecie nie wchodzą na skrzynie i schowki
	local l, m = Ka().rzeczy(n), OBI[n]
	if m and not czyste[n] then
		czyste[n] = true
		for i = #l, 1, -1 do if l[i].rup then for _, o in m do if odl2(o, l[i].x, l[i].y) < (o.sk == "schowek" and 3.6 or 9) or odl2(l[i], o.st[1], o.st[2]) < 1.4 then table.remove(l, i) break end end end end
	end
end
function Sk.zapomnij(n) OBI[n], czyste[n] = nil, nil if Sk.osci then Sk.osci.nowa(n) end end -- kraina dostała nowy układ
-- pokonany z fali ołtarzyka oddaje ość
function Sk.zginal(w)
	if wid and wid.rodz == "oltarz" and w.bezl and not w.pan then
		if #kosci < 24 then table.insert(kosci, { x0 = w.x, y0 = w.y, t = 0 }) end
		if Sk.osci then Sk.osci.zabity(w, wid.o) end
	end
end
function Sk.krok(dt, n)
	tz += 1 if tz % 9 == 0 and #zapas > 0 and OBI[n] and not (wid and tz % 90 ~= 0) then table.remove(zapas, 1)() end
	for i = #poz, 1, -1 do local p = poz[i] p[1] -= dt if p[1] <= 0 then table.remove(poz, i) p[2]() end end
	for i = #blaski, 1, -1 do blaski[i].t += dt if blaski[i].t > blaski[i].dl then table.remove(blaski, i) end end
	if ev then
		if G.gosc() then ev = nil else krokEv(dt) end
	end
	local q = wid
	if not q then return end
	q.cz += dt
	local o = q.o
	local d = sqrt(odl2(kot, o.x, o.y))
	q.poza = (d > ZAS[q.rodz] and kot.hp > 0) and q.poza + dt or 0
	if not ev then
		-- gospodarz zamilkł: ktoś wyszedł z gry w środku walki
		q.t += dt
		if q.t > 5 then
			if not G.gosc() then for _, w in G.wrogowie do if w.hp > 0 and w.bezl and odl2(w, o.x, o.y) < 900 then w.hp, w.umar, w.t = 0, true, 0 if G.znikl then G.znikl(w) end end end end
			koniec(o, false)
			return
		end
	end
	if q.rodz == "oltarz" and g:NextNumber() < dt * 14 then local a = g:NextNumber(0, 6.28) G.kostka(o.x + cos(a) * 1.4, o.y + sin(a) * 1.4, 1.6, OGN[g:NextInteger(1, 3)], 2.4, .2) end
	for i = #kosci, 1, -1 do
		local k = kosci[i]
		k.t += dt * 1.5
		if k.t >= 1 then table.remove(kosci, i) G.dzwiek("osc", .7, 1.2) G.krag(o.x, o.y, 1.8, .25, PAP) pyl(o.x, o.y, .3, 6, KOSC, 4, 1.8) end
	end
end

-- ---------- rysowanie ----------
local function ekran(x, y) return floor(O.MW / 2 + (x + y) * R.KX + .5), floor(O.MH / 2 - (y - x) * R.KY + .5) end
-- pod potworami: krąg ołtarzyka i blask pod skrzynią
function Sk.podloga(ekr)
	local q = wid
	if not q or q.o.n ~= O.gdzie then return end
	local o, t = q.o, G.czas()
	local X, Y = ekr(o.x, o.y)
	if q.rodz == "oltarz" then
		local poza = q.poza > 0 and t % .3 < .15
		O.pierscien(X, Y, ZAS.oltarz, 0, poza and PAP or cCZE)
		O.pierscien(X, Y, ZAS.oltarz - .3, 0, poza and cCZE or cZOL)
		-- płomyki idą po kręgu; im słabszy ogień, tym ich mniej
		for i = 1, 24 do if i / 24 <= q.pl then local a = i * pi / 12 + t * .25 local x, y = ekr(o.x + cos(a) * ZAS.oltarz, o.y + sin(a) * ZAS.oltarz) local h = 5 + (floor(t * 9) + i * 7) % 4 O.rysa(x, y, x, y - h, 6, INK) O.rysa(x, y, x, y - h, 4, cCZE) O.rysa(x, y, x, y - h + 3, 2, cZOL) end end
	else
		local p = 2.7 + floor(sin(t * 4) * 2 + .5) * .1
		O.pierscien(X, Y, p, .9, cCZE) O.pierscien(X, Y, p + .5, 0, cZOL)
	end
end
local function osc(f) local o = R.model(f * 45, 1) o:m(0, 0, .6, 7, .9, .9, PAL.papier) for i = -1, 1 do o:m(i * 2, 0, -.6, .8, 1, 3.4, PAL.papier) end o:m(-4.2, 0, -.5, 2.4, 1.4, 3, PAL.krem) o:m(4, 0, -.6, 1, 1, 3.2, PAL.krem) return R.duszek(o, { prog = .5, cien = false }) end
local function pasek(x, y, w, h, ile, kol) O.pkt(x, y, w, h, INK) O.pkt(x + 1, y + 1, w - 2, h - 2, c(PAL.latarnia)) O.pkt(x + 1, y + 1, floor((w - 2) * math.clamp(ile, 0, 1)), h - 2, kol) end
function Sk.rysuj(gora, czas)
	for _, b in blaski do
		-- złote promienie i gwiazdki nad otwartą skrzynią
		local X, Y = ekran(b.x, b.y)
		X -= O.cx Y -= O.cy + 18
		local e = b.t / b.dl
		local r = floor((b.k == 3 and 150 or 90) * min(1, b.t * 5) * (e > .7 and (1 - e) / .3 or 1))
		for i = 0, b.k == 3 and 11 or 7 do
			local a = i * 2 * pi / (b.k == 3 and 12 or 8) + b.t * .9
			for s = 16, r, 5 do local w = max(1, floor((1 - s / (r + 1)) * 5)) O.pkt(X + floor(cos(a) * s) - w // 2, Y + floor(sin(a) * s * .75) - w // 2, w, w, (s + i) % 2 == 0 and cZOL or PAP) end
		end
		for i = 0, b.k * 3 do local t = (b.t * .8 + i * .37) % 1 local a = i * 2.4 local m = t < .5 and floor(t * 10) or floor((1 - t) * 10) if e < .85 and m > 1 then O.gwiazdka(X + floor(cos(a) * (24 + i * 9)), Y + floor(sin(a) * (14 + i * 5)) - floor(t * 26), m, cZOL) end end
	end
	local q = wid
	if not q or q.o.n ~= O.gdzie then return end
	local o = q.o
	for _, k in kosci do
		local e = min(1, k.t) e = e * e
		local X, Y = ekran(k.x0 + (o.x - k.x0) * e, k.y0 + (o.y - k.y0) * e)
		O.duszek(pam("osc" .. floor(k.t * 16) % 8, osc, floor(k.t * 16) % 8), X, Y, .6 + sin(k.t * pi) * 3.2 + k.t * 1.6)
	end
	if q.poza > 40 or odl2(kot, o.x, o.y) > 3600 or Sc.jest() then return end
	-- tabliczka z licznikiem fal
	local s = q.rodz == "sejf"
	local W, H = 262, 45
	-- komputer: pod tabliczką z zadaniem; telefon: między sercami a przyciskami okien, a gdy tam ciasno, niżej
	local x, y = O.FW // 2 - W // 2, gora + (O.FH > 515 and 56 or 46)
	local l0, l1 = 3 * O.serceW + 46, O.FW - 4 * O.ikonaW - 14
	if O.FH <= 515 then W = math.clamp(l1 - l0, 140, W) x, y = (l0 + l1 - W) // 2, gora end
	local k, od = W > 220 and 2 or 1, W > 220 and 25 or 9 -- na małym telefonie druk jest mniejszy i bez znaczka
	local ile = FAL[q.rodz]
	local pl = floor(q.pl * 40 + .5)
	O.zPamieci("skarbfal", `{q.rodz}{q.fala} {q.zost} {q.razem} {pl} {q.ma} {q.trz} {W}`, W, H, x, y, function()
		O.owal(0, 0, W, H, 5, PAP) O.owal(1, 1, W - 2, H - 2, 5, INK) O.owal(3, 3, W - 6, H - 6, 3, c(PAL.mapa))
		if k > 1 then O.znak(s and "mp_box" or "mp_olt", 9, 8) end
		local fal = q.fala < 1 and "GET READY" or s and "GUARDS" or k > 1 and `WAVE {q.fala}/{ile}` or `WAVE {q.fala}`
		O.napisSr(fal, od, 14, s and cZOL or cCZE, k, true)
		local t = q.fala < 1 and "" or s and (q.zost > 0 and `{q.zost} LEFT` or "CLEAR!") or `BONES {q.ma}/{max(q.trz, q.ma)}{q.fala < ile and "+" or ""}`
		if od + O.dlN(fal, k) + O.dlN(t, k) + 14 > W then t = t:gsub("BONES ", "") end
		if t ~= "" then O.napisSr(t, W - 8 - O.dlN(t, k), 14, PAP, k, true) end
		if s then
			-- pasek zapełnia się z każdym pokonanym strażnikiem
			for i = 1, ile do
				local w = (W - 20 - (ile - 1) * 4) // ile
				pasek(10 + (i - 1) * (w + 4), 27, w, 10, i < q.fala and 1 or i == q.fala and (q.razem > 0 and 1 - q.zost / q.razem or 0) or 0, i < q.fala and cZOL or cCZE)
			end
		else
			pasek(10, 26, W - 20, 12, q.pl, q.pl > .5 and cZOL or cCZE)
			O.napisSr("FLAME", W // 2, 32, PAP, 1)
		end
	end)
	if q.poza > .4 and czas % .5 < .36 then O.napisSr(s and "GET BACK TO THE CHEST!" or "FLAME DYING! GET BACK!", x + W // 2, y + H + 14, cCZE, O.FH > 500 and 3 or 2) end
end
return Sk
