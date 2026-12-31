--!native
--!optimize 2
-- Pustynia: wspólne rzeczy pięciu krain pustyni (Pus1..Pus5): wygląd domyślny skrzyń, krat, murów i schowków, dziury do podziemi oraz puste zastępstwo krainy do prób.
-- Krainy składa razem Las.luau; umowa pól jest w notatkach „Jak zrobić krainę leśną” i „Jak zrobić krainę pustyni”.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Pu = {}
local D = {}
Pu.DOM = D
local cos, sin, pi, max, floor = math.cos, math.sin, math.pi, math.max, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
Pu.kr = kr

-- ---------- wygląd domyślny ----------
-- skrzynia: malowany kufer ze złotymi okuciami; e = uchylenie wieka 0..4, uk = ukryta (stary kamienny kuferek), zl = po bossie
function D.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, w_ = zl and PAL.ppurpura or uk and PAL.pskalac or PAL.pindygo, uk and PAL.pturkus or PAL.zlotoc, zl and PAL.pindygoj or uk and PAL.pskala or PAL.pindygoj
	o:m(0, 0, 0, 15, 10, 7, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2, 10.8, 7.2, b) end o:m(0, 0, 0, 15.6, 10.6, 1.4, b)
	for q = -1, 1, 2 do o:m(q * 3.2, -5.1, 2.6, 2.4, .5, 2.4, w_) end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.4, 2, a) w:m(0, -5, 2, 13.6, 8.6, 1.4, a) w:m(0, -5, 3.4, 10, 5.4, 1, w_) for q = -1, 1 do w:m(q * 6.4, -5, 0, 2.1, 11, 2.8, b) end
	w:m(0, -10.4, -1.6, 3, .9, 3.4, zl and PAP or PAL.zloto) w:m(0, -5, 4.4, 2, 2, 1, PAL.zloto)
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: z piasku wyrastają piaskowcowe kolce związane liną; e = wysokość 0..6
function D.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .7, PAL.ppiasekc) o:m(0, 0, .7, 3, 9, .3, PAL.pskalac)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4
	for i = -1, 1 do
		local hh = h + (i == 0 and 2.4 or 0)
		o:m(0, i * 3.2, .7, 3, 3, hh * .6, PAL.pskala) o:m(0, i * 3.2, .7 + hh * .6, 2.2, 2.2, hh * .3, PAL.pskalaj) o:m(0, i * 3.2, .7 + hh * .9, 1.2, 1.2, hh * .16 + 1, PAL.pskalaj)
	end
	if h > 9 then o:m(0, 0, h * .45, 3.6, 10, 1.4, PAL.skoraj) o:m(1.9, 0, h * .45 - 2, .6, 1.6, 3, PAL.pterak) end
	return R.duszek(o, { prog = .5 })
end
-- spękana ściana z piaskowca zasłaniająca ukryte przejście; u = ile razy oberwała
function D.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do
		if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
			o:m((w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5, w * 7.4, 13, 9.6, 7.2, (w + i) % 3 == 0 and PAL.pskalaj or PAL.pskala)
			if (w * 2 + i) % 3 == 0 then o:m(6.6, -15 + i * 10 + (w % 2) * 5, w * 7.4 + 2, .5, 4, 3, PAL.pterakj) end
		end
	end end
	for _, q in { { -13, 6 }, { -3, 12 }, { 5, 4 }, { 12, 10 } } do o:m(6.8, q[1], q[2], .5, 1, 6, INK) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie, które pękają pod kotkiem: 1 gliniany dzban, 2 czaszka, 3 kosz daktyli
D.RUP = { 1, 1, 2, 3, 1 }
D.RUPKOL = { { PAL.pterak, PAL.pterakj, PAL.pkosc }, { PAL.pkosc, PAP, PAL.sylw }, { PAL.skoraj, PAL.karton, PAL.pterakc } }
function D.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.05)
	if typ == 1 then
		local a, b = ({ PAL.pterak, PAL.pskala, PAL.pturkus })[f], ({ PAL.pkosc, PAL.pterak, PAL.pkosc })[f]
		kr(o, 0, 0, 0, 7, 1.6, a) kr(o, 0, 0, 1.6, 11, 3, a) kr(o, 0, 0, 4.6, 13, 4, a) kr(o, 0, 0, 5.6, 13.4, 1.4, b) kr(o, 0, 0, 8.6, 9.6, 2, a) kr(o, 0, 0, 10.6, 5.4, 2.4, a) kr(o, 0, 0, 13, 8, 1.4, b) kr(o, 0, 0, 14.4, 5, .2, INK)
	elseif typ == 2 then
		o:m(0, 1, 0, 9, 9, 6, PAL.pkosc) o:m(0, -4.6, 0, 6, 6, 3.6, PAL.pkosc) for q = -1, 1, 2 do o:m(q * 2.4, -3.8, 3.4, 2.2, .8, 2, INK) local w = o:at(q * .4, .1, .5, 0, 1, 0, q * 58) w:m(0, 0, 0, 1.8, 1.8, 5 + f, PAL.sylw) w:m(q * .6, 0, 5 + f, 1.4, 1.4, 3, PAP) end o:m(0, -7.7, 1.6, 2.6, .5, 1, INK)
	else
		kr(o, 0, 0, 0, 12, 6, PAL.skoraj) kr(o, 0, 0, 2, 12.6, 1.2, PAL.pterak) kr(o, 0, 0, 5, 13.4, 1.4, PAL.karton) for i = 0, 6 do o:m(cos(i * 2.4) * i * .7, sin(i * 2.4) * i * .7, 6, 2.4, 2.4, 2 + i % 2, i % 3 == 0 and PAL.pterakj or PAL.pterakc) end
	end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: kufer z głową lwa; stan 0 = zamknięta, 1 = trwa walka (świeci), 2..5 = otwiera się; f = klatka 0..3
function D.strongbox(stan, f)
	local o = R.model(0, 1.9)
	o:m(0, 0, 0, 20, 14, 1.6, PAL.pskala) o:m(0, 0, 1.6, 17, 11, 8, PAL.pterakc) for q = -1, 1, 2 do o:m(q * 7.4, 0, 1.6, 2.4, 12, 8.2, PAL.zlotoc) end
	-- grzywa i pysk
	o:m(0, -5.8, 2, 11, 1, 7.4, PAL.zlotoc) o:m(0, -6.4, 2.6, 8, 1, 6, PAL.zloto) o:m(0, -7.2, 2.6, 4, 1.2, 2.4, PAL.pkosc) o:m(0, -7.9, 4.2, 1.6, .5, 1, INK)
	for q = -1, 1, 2 do o:m(q * 2.2, -7, 5.6, 1.8, .5, stan == 1 and 1.8 or .8, stan == 1 and (f % 2 == 0 and PAL.blyskj or PAL.pturkusj) or INK) end
	local w = o:at(0, .55, .96, 0, 1, max(0, stan - 1) * -24)
	w:m(0, -5.6, 0, 17.4, 11.6, 2.8, PAL.pterak) w:m(0, -5.6, 2.8, 14, 8.6, 1.6, PAL.pterak) for q = -1, 1, 2 do w:m(q * 7.4, -5.6, 0, 2.5, 12.2, 3.4, PAL.zlotoc) w:m(q * 4.6, -5.4, 4.4, 4, 3.4, 3, PAL.zloto) w:m(q * 4.8, -5.4, 7.4, 2, 2, 1.6, PAL.zloto) end
	w:m(0, -5.6, 4.4, 3, 3, 1.4, PAL.pturkus)
	if stan > 1 then o:m(0, 0, 9, 13, 8, .9, PAL.zloto) end
	return R.duszek(o, { prog = .5 })
end
-- koci ołtarzyk z ośćmi: stan 0 = czeka, 1 = płonie (fale), 2 = zgasł
function D.oltarz(stan, f)
	local o = R.model(0, 1.7)
	o:m(0, 0, 0, 21, 21, 2, PAL.pskalac) o:m(0, 0, 2, 16, 16, 6.4, PAL.pskala) for i = -1, 1 do o:m(i * 4.4, -8.2, 3.4, 2, .6, 3.4, i == 0 and PAL.pturkus or PAL.pterak) o:m(8.2, i * 4.4, 3.4, .6, 2, 3.4, i == 0 and PAL.pturkus or PAL.pterak) end o:m(0, 0, 8.4, 19, 19, 2, PAL.pskalaj)
	for q = -1, 1, 2 do
		kr(o, q * 7, -3, 10.4, 4.4, 1.6, PAL.zlotoc)
		if stan < 2 then local h = stan == 1 and 3 + (f + q + 1) % 3 or 1.6 + f % 2 * .4 o:m(q * 7, -3, 12, 2.4, 2.4, h, stan == 1 and PAL.czerj or PAL.ogienj) o:m(q * 7, -3, 12, 1.4, 2.8, h * .5, PAL.blyskj) else o:m(q * 7, -3, 12, 2, 2, .4, INK) end
	end
	o:m(0, -3.4, 10.4, 10, 6, .8, PAL.pturkusj) o:m(0, -3.4, 11.2, 8, 1, 1, PAP) for i = -1, 2 do o:m(i * 1.6 - .4, -3.4, 11.2, .7, 4.4 - math.abs(i) * .5, .8, PAP) end o:m(-4.4, -3.4, 11.2, 2.4, 2.6, 1.6, PAP) o:m(4.2, -3.4, 11.2, 1, 3.6, 1, PAP)
	-- posążek kota w koronie
	local e = stan == 1 and (f % 2 == 0 and PAL.czerj or PAL.blyskj) or stan == 0 and PAL.pturkusj or INK
	o:m(0, 4.6, 10.4, 6.4, 5.4, 8, PAL.czarnyp) o:m(0, 1.9, 14, 5.4, .8, 1.4, PAL.zloto) o:m(0, 4, 18.4, 7.4, 5.8, 5.4, PAL.czarnyp) for q = -1, 1, 2 do o:m(q * 2.5, 4.4, 23.8, 2.2, 2, 3, PAL.czarnyp) o:m(q * 1.8, .9, 20.6, 1.7, .5, 1.6, e) end o:m(0, 4, 23.8, 2, 2, 2.4, PAL.zloto)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz do karawanu, staje na arenie po pokonaniu bossa
function D.powrot()
	local o = R.model(20, 1.3)
	o:m(0, 0, 0, 7, 6, 2, PAL.pskala) o:m(0, 0, 0, 2.4, 2.4, 25, PAL.ppien) o:m(1, -1.6, 14, 15, 1.4, 5, PAL.wieko) o:m(9, -1.6, 15, 2.6, 1.4, 3, PAL.wieko)
	-- koło wozu na desce i czerwona chorągiewka
	for _, q in { { 4, 1.2 }, { 1.2, 4 }, { 3, 3 } } do o:m(-1, -2.5, 16.5 - q[2] / 2, q[1], .5, q[2], PAL.krem) end o:m(-1, -2.8, 16, 1, .4, 1, INK)
	o:m(4.6, 0, 20, 8, .8, 4.4, PAL.czer) o:m(9, 0, 21, 2, .8, 2.4, PAL.czer) o:m(0, 0, 25, 3, 3, 2, PAL.zloto)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: n = napis, rys(e) = obrazek (e = 0 zamknięty, 1 otwarty), dz = dźwięk otwarcia
D.SCHOWKI = {
	{ n = "BIG CLAY JAR", dz = "rozpad", rys = function(e)
		local o = R.model(10, 1.2)
		kr(o, 0, 0, 0, 8, 2, PAL.pterakc) kr(o, 0, 0, 2, 13, 4, PAL.pterak)
		if e == 0 then kr(o, 0, 0, 6, 15, 5, PAL.pterak) kr(o, 0, 0, 7.4, 15.4, 1.6, PAL.pkosc) kr(o, 0, 0, 11, 11, 2.4, PAL.pterak) kr(o, 0, 0, 13.4, 9, 2, PAL.pterakc) kr(o, 0, 0, 15.4, 10, 1.4, PAL.wieko)
		else kr(o, 0, 0, 6, 11, .3, INK) o:m(-5, -4, 6, 3, 4, 3, PAL.pterak) o:m(5, 4, 6, 4, 3, 4.6, PAL.pterak) o:m(9, -7, 0, 4, 4, 1.4, PAL.pterak) o:m(-9, -6, 0, 3, 4, 1.2, PAL.pkosc) o:m(0, 0, 5.6, 4, 4, 1.6, PAL.zloto) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "CAMEL BAG", dz = "szmata", rys = function(e)
		local o = R.model(-16, 1.2)
		o:m(0, 0, 0, 14, 9, 8, PAL.pterakc) o:m(0, -4.7, 1, 6, .8, 5, PAL.skoraj) for i = -1, 1 do o:m(i * 4, 0, 0, 1, 9.6, 8.2, PAL.pturkus) end for i = -2, 2 do o:m(i * 3, -5, 0, 1, .6, 2, PAL.zloto) end
		local w = o:at(0, .45, .8, 0, 1, e * -74) w:m(0, -4.6, 0, 14.4, 9.6, 1.6, PAL.pterak) w:m(0, -9, -2.4, 3, .8, 3, PAL.zlotoc) if e == 1 then o:m(0, 0, 8, 11, 6, .4, INK) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "ROLLED CARPET", dz = "papier", rys = function(e)
		local o = R.model(24, 1.2)
		if e == 0 then for _, q in { { 8, 4 }, { 4, 8 }, { 6.4, 6.4 } } do o:m(0, 0, 4 - q[2] / 2, 17, q[1], q[2], PAL.ppurpura) o:m(0, 0, 4 - q[2] / 2 - .1, 4, q[1] + .4, q[2] + .2, PAL.zloto) end for q = -1, 1, 2 do o:m(q * 9, 0, 2, 1.4, 4, 4, PAL.krem) end
		else o:m(0, -3, 0, 17, 16, .8, PAL.ppurpura) o:m(0, -3, .8, 13, 12, .3, PAL.pindygo) o:m(0, -3, 1.1, 5, 5, .2, PAL.zloto) for _, q in { { 6, 3 }, { 3, 6 }, { 5, 5 } } do o:m(0, 7, 3 - q[2] / 2, 17, q[1], q[2], PAL.ppurpura) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "OLD OIL LAMP", dz = "puszka", rys = function(e)
		local o = R.model(30, 1.25)
		kr(o, 0, 0, 0, 7, 1.6, PAL.zlotoc) kr(o, 0, 0, 1.6, 12, 3.6, PAL.zloto) kr(o, 0, 0, 5.2, 9, 1.6, PAL.zloto) o:m(7.4, 0, 3, 5, 2.4, 2, PAL.zloto) o:m(10, 0, 4.4, 2.4, 2, 1.8, PAL.zlotoc) o:m(-7.6, 0, 2, 1.2, 1.6, 5, PAL.zlotoc) o:m(-6, 0, 6.4, 3, 1.6, 1.2, PAL.zlotoc)
		if e == 0 then kr(o, 0, 0, 6.8, 5, 1.4, PAL.zlotoc) o:m(0, 0, 8.2, 1.6, 1.6, 2, PAL.pturkus) else o:m(0, 0, 6.8, 4, 4, .3, INK) o:m(-9, -8, 0, 5, 5, 1.4, PAL.zlotoc) for i = 0, 2 do o:m(10 + i, 0, 7 + i * 2.6, 2.4, 2.4, 2, PAL.pturkusj) end end
		return R.duszek(o, { prog = .5 })
	end },
}
-- dziura do podziemi: zapadnięta posadzka z drabinką; f = klatka 0..3
function D.dziura(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 17, sin(a) * 17, 0, 8, 8, 1.6 + i * 7 % 5 * .7, ({ PAL.pskala, PAL.pskalaj, PAL.pskalac })[i % 3 + 1]) end
	for _, q in { { 30, 14 }, { 14, 30 }, { 24, 24 } } do o:m(0, 0, .2, q[1], q[2], .1, INK) end
	for _, q in { { 18, 8 }, { 8, 18 }, { 13, 13 } } do o:m(0, 0, .35, q[1] - f % 2, q[2] - f % 2, .1, PAL.pnoc) end
	for q = -1, 1, 2 do o:m(q * 4, 12, 0, 1.4, 1.4, 15, PAL.ppien) end for i = 0, 2 do o:m(0, 12, 3 + i * 4, 8, 1.2, 1.2, PAL.wieko) end
	return R.duszek(o, { prog = .5 })
end
-- wyjście z podziemi: drabina w słupie światła
function D.wyjscie(f)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 13, sin(a) * 13, 0, 3, 3, .5, i % 2 == 0 and PAL.zloto or PAL.zlotoc) end
	kr(o, 0, 0, 0, 20 + f % 2, .2, PAL.ppiasekj)
	for q = -1, 1, 2 do o:m(q * 4.4, 2, 0, 1.6, 1.6, 62, PAL.ppien) end for i = 0, 9 do o:m(0, 2, 4 + i * 6, 8.8, 1.4, 1.4, PAL.wieko) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka, gdy kraina nie ma własnej: złoty medalik z łapą
D.ZNAJ = { n = "GOLDEN PAW MEDAL", rys = function(f)
	local o = R.model(24, 1.3)
	o:m(0, 0, 0, 11, 8, 1.2, PAL.pskala) for _, q in { { 8, 4 }, { 4, 8 }, { 6.6, 6.6 } } do o:m(0, 0, 6.4 - q[2] / 2, q[1], 1.6, q[2], f % 2 == 0 and PAL.zloto or PAL.blyskj) end o:m(0, -1, 4.6, 2.8, .4, 2.2, PAL.zlotoc) for i = -1, 1 do o:m(i * 1.8, -1, 7.4, 1.2, .4, 1.3, PAL.zlotoc) end
	return R.duszek(o, { prog = .5 })
end }

-- ---------- puste zastępstwo krainy ----------
-- żeby dało się pracować nad jedną krainą, gdy inne są jeszcze niegotowe (Strefy.luau: atrybut Kraje); n = nazwa krainy albo jej poziomu
function Pu.pusta(n)
	local ty = `{n}pusty`
	local L = { N = `LAND {n:upper()}`, MO = 4, pusta = true, MAPA = "ppiasek", BOSS = ty, WEJ = "not built yet", RU = {} }
	if not n:match("%dp%d$") then L.KTO = {} end -- poziom ma potwory swojej krainy
	L.UKLAD = { bok = 4,
		"                    ", "                    ", "  ......            ", "  .S....   .......  ", "  ................  ", "  ......   ...M...  ", "           .......  ", "                    ", "                    ",
		pok = { "                    ", "                    ", "  aaaaaa            ", "  aaaaaa   ccccccc  ", "  aaaaaabbbccccccc  ", "  aaaaaa   ccccccc  ", "           ccccccc  ", "                    ", "                    " } }
	L.T = { [ty] = { n = `BOSS {n:upper()}`, hp = 100, exp = 1, zl = { 1, 2 }, r = 1, wys = 2, pas = 4, prog = 9, hoj = 1, od = 10, odr = 0, boss = true, kol = { PAL.pskala } } }
	L.RU[ty] = function() return true end
	local s = nil
	function L.rysuj() s = s or D.ZNAJ.rys(0) return s end
	return L
end
-- ---------- postacie do scen i komiksów ----------
-- GRIMALKIN: chudy kot-czarnoksiężnik w wysokim kołnierzu i krzywym kapeluszu, z laską zakończoną głową psa. rot 0 = patrzy w stronę widza w lewo-dół.
-- an: "stoi", "idzie", "mowi" (wymachuje łapą), "smieje" (głowa w tył, trzęsie się), "czaruje" (laska w górze, kule światła), "ciagnie" (przechylony, łańcuch w łapie za plecami), "patrzy" (ogląda się przez ramię); f = klatka 0..3
function Pu.grimalkin(rot, an, f, k)
	f = f % 4
	local o = R.model(rot, k or 1.85)
	local F, FJ, FC, Z, S_, SC, OK = PAL.pgrim, PAL.pgrimj, PAL.pnoc, PAL.zloto, PAL.popiel, PAL.popielp, PAL.pgrimb
	local v = f * pi / 2
	local sm = an == "smieje" and (f % 2 == 0 and .5 or 0) or 0
	local prz = an == "ciagnie" and 17 or an == "idzie" and 7 or an == "smieje" and -9 or 0
	local b = o:at(0, 0, .02 + (an == "stoi" and sin(v) * .02 or 0), 0, 1, prz)
	-- szata: szeroki dół w zębach, wąski pas
	for i = 0, 7 do local a = i * pi / 4 + .2 b:m(cos(a) * 4.4, sin(a) * 3.8, (an == "idzie" or an == "ciagnie") and (i + f) % 2 * .5 or 0, 3.4, 3.2, 2.4, i % 2 == 0 and F or FC) end
	kr(b, 0, 0, 1, 10.4, 2.6, F) kr(b, 0, 0, 3.4, 8.6, 3, F) kr(b, 0, 0, 6.2, 7, 4.4, F) b:m(0, -4, 1.2, 2.6, 1.2, 9, FC) for i = 0, 2 do b:m(0, -4.7, 2.4 + i * 2.6, 1, .4, 1, Z) end
	kr(b, 0, 0, 8.4, 7.4, 1.4, Z) b:m(0, -3.8, 8.2, 2.2, .8, 1.9, OK) kr(b, 0, 0, 9.8, 6.8, 3.4, F) b:m(0, -3.1, 9.8, 3, .7, 3, S_)
	-- ogon jak bicz
	local og = b:at(.1, .36, .24, 0, 1, -30) og:m(0, 1.4, 0, 1.4, 3.6, 1.4, SC) og:m(sin(v) * .8, 4, .6, 1.2, 3, 1.2, SC) og:m(sin(v) * 1.8, 6, 1.4, 1.1, 2.2, 1.1, S_)
	-- kołnierz
	for q = -1, 1, 2 do b:at(q * .34, .12, 1.2, q * 12, 1, 0, q * 22):m(0, 0, 0, 1.2, 5.6, 6, FJ) b:at(q * .3, .1, 1.2, q * 12, 1, 0, q * 22):m(0, 0, 0, .6, 4.8, 5.4, F) end b:m(0, 3, 12, 7, 1.2, 6.4, FJ) b:m(0, 2.4, 12, 6, .5, 5.6, F)
	-- głowa: pociągły pysk, długie wąsy, bródka, zmrużone oczy
	local h = b:at(0, -.04, 1.3 + sm * .1, an == "patrzy" and 74 or an == "mowi" and sin(v) * 8 or 0, 1, an == "smieje" and -20 - sm * 8 or an == "ciagnie" and -10 or 0)
	h:m(0, 0, 0, 7.4, 5.4, 6.4, S_) h:m(0, -.1, 1, 8.4, 5.4, 3.4, S_) h:m(0, -3, .2, 3.6, 1.6, 2.2, PAL.bialyb) h:m(0, -3.9, 1.6, 1.2, .5, .9, PAL.roz)
	h:m(0, -3.2, -2.4, 1.6, 1, 2.8, PAL.bialyb) h:m(0, -3.2, -3.6, .8, .8, 1.4, PAL.bialyb)
	for q = -1, 1, 2 do
		h:m(q * 2.2, -2.8, 2.3, 3, .5, 2.7, INK) h:m(q * 2.1, -3.1, 2.6, 2.2, .4, an == "smieje" and .7 or 1.9, OK) if an ~= "smieje" then h:m(q * 1.8, -3.4, 2.6, .6, .3, 1.9, INK) end
		h:at(q * .23, -.31, .46, 0, 1, 0, q * 22):m(0, 0, 0, 3.6, .6, .9, SC) -- brwi
		h:at(q * .2, -.34, .1, 0, 1, 0, q * 14):m(q * 1.9, 0, 0, 3.8, .3, .4, PAL.bialyb)
		local u = h:at(q * .36, -.02, .52, 0, 1, 0, q * 24) u:m(0, 0, 0, 3.2, 1.8, 2.6, S_) u:m(q * .3, 0, 2.6, 2, 1.8, 1.8, S_) u:m(q * .4, 0, 4.4, 1, 1.6, 1, SC) u:m(0, -1, .4, 1.8, .4, 2.6, PAL.roz)
	end
	if an == "smieje" or an == "mowi" and f % 2 == 0 then h:m(0, -3.9, -.5, 2.4, .5, 1.3 + sm, INK) h:m(-.7, -4.2, .3 + sm, .5, .3, .6, PAP) h:m(.7, -4.2, .3 + sm, .5, .3, .6, PAP) end
	-- krzywy kapelusz z księżycem
	local k = h:at(0, .16, .62, 0, 1, -13)
	k:m(0, 0, 0, 8.4, 4.4, .8, F) k:m(0, 0, 0, 5.4, 6.4, .8, F) k:m(0, 0, .8, 5, 4.6, 1.2, Z) k:m(0, 0, 2, 4.6, 4.2, 2.2, F) k:m(.3, .3, 4.2, 3.8, 3.4, 2.4, F) k:m(1, .8, 6.4, 3.2, 2.8, 2, F) k:m(2, 1.2, 8, 2.4, 2, 1.5, F) k:m(3.6, 1.4, 8.1, 2, 1.4, 1.2, FJ) k:m(4.7, 1.4, 6.7, 1.4, 1.4, 1.7, Z)
	k:m(0, -2.4, .7, 1.7, .5, 1.7, OK)
	-- prawa łapa z laską, lewa mówi albo trzyma łańcuch
	local gora = an == "czaruje" and 158 or an == "smieje" and 40 or an == "ciagnie" and 46 or 34 + (an == "stoi" and sin(v) * 2 or 0)
	local r = b:at(.4, -.02, 1.22, -8, 1, -gora, -6)
	r:m(0, 0, -4.4, 2.8, 2.8, 5, F) r:m(0, 0, -5.6, 3.6, 3.6, 2, FJ) r:m(0, 0, -7, 1.9, 1.9, 1.6, S_)
	local lx = an == "czaruje" and b:at(.46, -.36, 1.5, 0, 1, -8) or b:at(.52, -(sin(math.rad(gora)) * .66 + .02), .0, 0, 1, -prz)
	lx:m(0, 0, 0, 1.1, 1.1, 18, PAL.ppien) lx:m(0, 0, 17.4, 2, 2, 1.2, Z) lx:m(0, 0, 18.6, 2.8, 3, 2.8, PAL.czarnyp) lx:m(0, -2.2, 18.7, 1.6, 1.8, 1.5, PAL.czarnyp) for q = -1, 1, 2 do lx:m(q * 1.1, .6, 21.2, .9, .9, 1.8, PAL.czarnyp) lx:m(q * .8, -1.6, 20.2, .7, .4, .7, an == "czaruje" and OK or PAL.czerj) end
	local l = b:at(-.4, -.02, 1.22, 8, 1, an == "mowi" and -86 + sin(v) * 24 or an == "czaruje" and -120 or an == "smieje" and -62 or an == "ciagnie" and 52 or -14 - sin(v) * 2, an == "mowi" and 24 or 8)
	l:m(0, 0, -4.4, 2.8, 2.8, 5, F) l:m(0, 0, -5.6, 3.6, 3.6, 2, FJ) l:m(0, 0, -7, 1.9, 1.9, 1.6, S_) for i = -1, 1 do l:m(i * .7, -.2, -8.2, .5, .7, 1.4, i == 0 and PAP or SC) end
	if an == "czaruje" then
		for i = 0, 5 do local a = i * pi / 3 + f * .4 lx:at(cos(a) * .42, sin(a) * .42, 2 + sin(a * 2 + f) * .14, f * 20):m(0, 0, 0, 1.4, 1.4, 1.4, i % 2 == 0 and OK or FJ) end
		for i = 0, 4 do local a = i * 1.257 + f * .5 l:m(cos(a) * 1.8, sin(a) * 1.8, -10 - i % 2, 1, 1, 1, OK) end
	end
	return R.duszek(o, { prog = .7, hatch = true })
end
-- CERBERUS, zanim urośnie: mały czarny szczeniak z trzema obrożami i łańcuchem. rot 0 = pysk w stronę widza w lewo-dół.
-- an: "stoi", "idzie", "zapiera" (ciągnięty, hamuje wszystkimi łapami), "warczy", "siedzi", "wyje"; f = klatka 0..3; bez = bez kawałka łańcucha przy obroży
function Pu.pies(rot, an, f, bez, k)
	f = f % 4
	local o = R.model(rot, k or 1.5)
	local C, CJ, CC, CZ, Z = PAL.czarnyp, PAL.czarny, PAL.mrokc, PAL.czer, PAL.zloto
	local v = f * pi / 2
	local za, si = an == "zapiera", an == "siedzi" or an == "wyje"
	local b = o:at(0, 0, si and .2 or za and .3 or .42 + (an == "idzie" and math.abs(sin(v)) * .04 or 0), 0, 1, si and -34 or za and 15 or an == "warczy" and 8 or 0)
	-- tułów z żebrami i grzbietem w kolcach
	b:m(0, 2.6, 0, 5.6, 5.6, 5, C) b:m(0, -2.2, -.3, 6.6, 5.6, 6, C) b:m(0, -4.6, .4, 5, 1.2, 4, CJ) for i = 0, 3 do b:m(0, -3.6 + i * 2.5, i < 2 and 5.7 or 5, 1.2, 1.4, 1.5 - i * .2, CZ) end for q = -1, 1, 2 do for i = 0, 1 do b:m(q * 2.9, 1.4 + i * 1.8, 1.2, .4, .7, 2.8, CJ) end end
	-- łapy
	for q = -1, 1, 2 do for p = -1, 1, 2 do
		local krok = an == "idzie" and sin(v + (q * p > 0 and 0 or pi)) * 26 or za and (p < 0 and -34 or -22) or 0
		local l = p < 0 and o:at(q * .24, si and -.26 or -.32, .46, 0, 1, krok) or o:at(q * .24, si and .34 or .42, .44, 0, 1, si and -58 or krok)
		l:m(0, 0, -4.4, 2.2, 2.4, 5, C) l:m(0, -.6, -4.6, 2.6, 3.4, 1.5, CJ) for i = -1, 1 do l:m(i * .8, -2.4, -4.6, .5, .7, .7, PAP) end
	end end
	-- ogonek jak szydło
	local og = b:at(0, .52, .36, sin(v) * (an == "stoi" and 24 or 8), 1, an == "warczy" and 60 or si and 20 or 38) og:m(0, 1.6, 0, 1.4, 3.6, 1.4, C) og:m(0, 4, .1, 1, 2, 1, CZ)
	-- trzy obroże, jedna za drugą
	local s = b:at(0, -.4, .44, 0, 1, si and 20 or za and -30 or an == "warczy" and 26 or -14)
	for i = 0, 2 do s:m(0, -i * 1.2, i * .8 - 1, 5 - i * .3, 1.1, 5 - i * .3, i == 1 and Z or CZ) for q = -1, 1, 2 do s:m(q * 1.4, -i * 1.2 - .1, i * .8 + 3.6 - i * .3, .7, .7, 1.2, PAL.stalj) end end
	-- wielka głowa z klapniętymi uszami
	local h = s:at(0, -.5, .16, za and sin(v) * 14 or an == "warczy" and sin(v) * 4 or 0, 1, an == "wyje" and -58 or si and 14 or an == "warczy" and -14 or za and 10 or 10)
	h:m(0, -1.6, -.8, 7.4, 6, 6.6, C) h:m(0, -5.4, -.6, 4.4, 3.4, 3, CJ) h:m(0, -7.1, 1.2, 1.8, .8, 1.3, INK) h:m(0, -1.6, 5.8, 4.6, 4, .6, CJ)
	local zly = an == "warczy" or za
	for q = -1, 1, 2 do
		h:m(q * 2, -4.7, 2.4, 2, .5, 2, INK) h:m(q * 2, -5, 2.6, 1.3, .4, zly and .9 or 1.5, CZ) h:m(q * 1.8, -5.3, 2.8, .6, .3, .7, PAL.blyskj) h:at(q * .2, -.49, .48, 0, 1, 0, q * (zly and 22 or -14)):m(0, 0, 0, 2.2, .5, .7, CZ)
		local u = h:at(q * .34, -.12, .56, 0, 1, za and 24 + f % 2 * 12 or 0, q * -20) u:m(q * .6, 0, -3.6, 1.6, 3, 4.4, CC) u:m(q * .6, 0, -.2, 2, 2.6, 1.2, CJ)
	end
	h:m(0, -5.4, -1.6, 3.8, 3, 1.1, INK) for i = -1, 1, 2 do h:m(i * 1.4, -6.9, -1.3, .8, .5, 1.5, PAP) if zly then h:m(i * .5, -7, -1, .5, .4, 1, PAP) end end
	h:m(0, -5.2, an == "wyje" and -4 or zly and f % 2 == 0 and -3 or -2.4, 3.4, 2.6, 1, CJ) if an == "stoi" or an == "idzie" then h:m(.6, -7, -2.6, 1.4, .6, 1.8, PAL.roz) end
	-- kawałek łańcucha
	if not bez then for i = 0, za and 3 or 1 do s:m(0, -3 - i * (za and 1.9 or .4), za and 3.4 + i * .9 or -2.2 - i * 1.6, i % 2 == 0 and 1.6 or .8, za and 1.8 or .8, i % 2 == 0 and .8 or 1.6, PAL.stal) end end
	return R.duszek(o, { prog = .7, hatch = true })
end
return Pu
