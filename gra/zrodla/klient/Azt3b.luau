--!native
--!optimize 2
-- THE BALL COURT: boss COACH OCELOTL, ocelot trener drużyny gry w piłkę.
-- Pomysł, wymiana: trener serwuje wielką gumową piłkę, kotek ją odbija, trener oddaje mocniej i tak w kółko. Ostatnia piłka jest gorąca (złota): uderzona w stronę kamiennej obręczy wpada i trener długo leży, a uderzona w niego tylko go przewraca. Od 66% życia w grze są dwie piłki naraz.
-- Drugi pomysł, gwizdek: gdy gwiżdże, gra stoi. Kto go wtedy uderzy, dostaje żółtą kartkę i rzut karny, za drugą czerwoną trzy karne; kto poczeka, temu trener zostaje bez tchu.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, ZC, KRE, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem, PAL.blyskj
local OC, OCC, OCJ, CE, TU, TUC, TJ, PA, PJ, ZO, ZOJ, NI, RO, GU, GJ, GC, KM, KMC, KMJ, TY = PAL.a3oce, PAL.a3ocec, PAL.a3ocej, PAL.a3cet, PAL.a3tur, PAL.a3turc, PAL.a3turj, PAL.a3pap, PAL.a3papj, PAL.a3zol, PAL.a3zolj, PAL.a3nie, PAL.a3roz, PAL.a3gum, PAL.a3gumj, PAL.a3gumc, PAL.a3kam, PAL.a3kamc, PAL.a3kamj, PAL.a3tyk
local kr = Na.kr
-- piłka z gumy z trzema łatami; zl = gorąca
local function pilka(o, x, y, z, r, f, zl)
	local A, J, L = zl and ZO or GU, zl and BL or GJ, zl and PAP or PA
	kr(o, x, y, z, r * .66, r * .2, zl and ZC or GC) kr(o, x, y, z + r * .16, r * .92, r * .22, A) kr(o, x, y, z + r * .34, r, r * .34, A) kr(o, x, y, z + r * .64, r * .9, r * .2, A) kr(o, x, y, z + r * .8, r * .6, r * .16, J)
	for i = 0, 3 do local a = (f or 0) * .79 + i * pi / 2 o:m(x + cos(a) * r * .47, y + sin(a) * r * .47, z + r * .32, r * .26, r * .26, r * .38, i % 2 == 0 and L or J) end
end

-- ---------- trener. an: stoi 4 (kręci piłką na palcu), idzie 8 (truchta z piłką pod pachą), czeka 2 (ugięte kolana), biodro 2, lokiec 2, obrot 1, kopie 2, drybl 4, gwizd 2 (gwizdek w pysku, ręka w górze), kartka 2 (żółta, czerwona), krzyczy 2, oglusz 2 (siedzi, czapka na oczach) ----------
function B.trener(rot, an, f)
	local o = R.model(rot, 2.5)
	local z, prze, bok, tw, s, unies = 5, 0, 0, 0, 0, 0
	local l, p, lb, pb, lz, pz = 14, 14, 16, 16, 20, 20 -- ramiona: przód, bok, zgięcie łokcia
	local hx, hz, og, usta, czapka, siedzi, roz = -8, 0, 0, 0, true, false, 0
	if an == "stoi" then z += ({ 0, .2, .4, .2 })[f + 1] p, pb, pz, l, lb, lz, og = 150, 14, 30, -8, 44, -88, f * 12 - 18 unies = f % 2 * .5
	elseif an == "idzie" then local q = f / 8 * 2 * pi s, z, bok, og, prze = sin(q), 5 + abs(sin(q)) * .8, cos(q) * 4, sin(q) * 20, 12 p, pz = 20 - s * 60, 80 l, lb, lz = 20, 36, 70
	elseif an == "czeka" then z, prze, roz, l, p, lb, pb, lz, pz, og = 4.1 - f * .3, 20, 1.2, 40, 40, 44, 44, 30, 30, f * 20 - 10
	elseif an == "biodro" then roz = .8 if f == 0 then tw, bok, l, p, lb, pb, lz, pz = -34, 10, 60, -30, 20, 40, 90, 60 else tw, bok, prze, l, p, lb, pb, lz, pz, usta, z = 62, -20, -8, 10, 70, 70, 30, 80, 90, 1, 4.6 end
	elseif an == "lokiec" then roz = 1 if f == 0 then tw, l, p, lb, pb, lz, pz = 30, 40, 70, 10, 74, 60, 130 else tw, prze, l, p, lb, pb, lz, pz, usta, z = -48, 20, 20, 92, 30, 40, 100, 138, 1.6, 4.4 end
	elseif an == "obrot" then z, l, p, lb, pb, lz, pz, usta, og, roz = 4.6, 0, 0, 92, 92, 20, 20, 1.6, 40, 1
	elseif an == "kopie" then if f == 0 then prze, l, p, lb, pb, s = 14, -40, 60, 40, 30, -1.5 else prze, l, p, lb, pb, s, usta = -16, 90, -50, 30, 30, 1.9, 1 end
	elseif an == "drybl" then z, prze, roz, usta = 4.4, 24, .8, .6 s = sin(f / 4 * 2 * pi) * .8 local d = f == 0 or f == 3 if f < 2 then p, pb, pz, l, lb = d and 74 or 40, 24, 10, -20, 34 else l, lb, lz, p, pb = d and 74 or 40, 24, 10, -20, 34 end
	elseif an == "gwizd" then p, pb, pz, l, lb, lz, usta, prze, z = 168, 12, 0, 110, -26, 60, .6, -6, 5 + f * .3
	elseif an == "kartka" then p, pb, pz, l, lb, lz, usta, prze = 172, 8, 0, -8, 44, -88, 1.4, 8
	elseif an == "krzyczy" then l, p, lb, pb, lz, pz, usta, prze, z, hx = 160, 160, 26, 26, f * 24, f * 24, 2, -8, 5 + f * .4, -20
	elseif an == "oglusz" then siedzi, czapka, z, bok, l, p, lb, pb, hx, hz, og = true, false, 1.4, f == 0 and 6 or -6, 6, 6, 26, 26, 8, f == 0 and 8 or -8, 60 end
	-- nogi: spodenki, ochraniacz na jednym kolanie, trampki
	for q = -1, 1, 2 do
		local e = s * q local dl = 1.7 + roz * .5
		if siedzi then o:m(q * 2, -2.6, 0, 2.2, 5, 2.2, OC) o:m(q * 2, -5.6, 0, 2.4, 1.6, 3.4, PAP) o:m(q * 2, -6.2, 1.8, 2.4, .6, .8, PA) o:m(q * 2.9, -2.8, .8, .5, 1, .9, CE)
		else local h = max(0, e) * 1.7 o:m(q * dl, -e * 1, 2.4 + h, 2.4, 2.6, max(1, z - 2.6 - h * .5), OC) o:m(q * dl, .2 - e * 2.2, h, 2, 2.2, 2.8, OC) o:m(q * dl, -.6 - e * 2.2, h, 2.5, 3.8, 1.3, PAP) o:m(q * dl, -.6 - e * 2.2, h + .3, 2.7, 3.2, .4, PA) o:m(q * dl, -e * 2, 1.5 + h, 2.3, 2.4, .6, TU)
			if q > 0 then o:m(q * dl, -1.2 - e * 1.4, 2.4 + h, 2.6, 1, 1.7, KMJ) end o:m(q * (dl + 1.1), -e, 3.2 + h, .4, .9, .9, CE) o:m(q * (dl + 1), .6 - e * 2.2, 2 + h, .4, .8, .7, CE) end
	end
	local b = o:at(0, 0, z * .1, tw, 1, prze, bok)
	-- ogon w pierścienie
	local t = b:at(0, .24, .02, og, 1, -62) for i = 0, 4 do t:m(0, 0, 0, 1.5 - i * .08, 1.5 - i * .08, 2.4, i % 2 == 0 and OC or CE) t = t:at(0, 0, .22, og * .35, 1, i < 2 and 6 or 26) end t:m(0, 0, 0, 1.7, 1.7, 1.6, CE)
	-- spodenki, kamienny pas do gry w piłkę, koszulka z numerem
	kr(b, 0, 0, -1, 5.6, 1.8, NI) b:m(0, 0, .6, 7, 5.4, 1.7, KMJ) b:m(0, 0, .9, 7.5, 4, 1, KM) b:m(0, -2.8, .8, 2.6, .6, 1.4, TY) b:m(0, -3.1, 1.1, 1.2, .4, .8, ZO) for q = -1, 1, 2 do b:m(q * 2.6, -2.8, .9, 1, .5, 1, TU) end
	b:m(0, 0, 2.2, 5.2, 3.8, 2.2, TU) b:m(0, 0, 4.2, 7, 4.3, 2.3, TU) b:m(0, 0, 2.2, 5.2, 4, .6, ZO) b:m(0, -2.1, 3.2, .9, .4, 2.6, PAP) b:m(-.5, -2.1, 5, .8, .4, .8, PAP) b:m(0, 2.1, 3, 2.6, .4, .7, PAP) b:m(0, 2.1, 4.8, 2.6, .4, .7, PAP) b:m(1, 2.1, 3.4, .7, .4, 2, PAP) for q = -1, 1, 2 do b:m(q * 2.7, 0, 6.2, 1, 3.8, .5, ZO) end
	b:m(0, -.2, 6.2, 3.4, 3, 1, OCJ) b:m(0, -2.2, 5.7, 3, .4, .5, PA) if an ~= "gwizd" then b:m(.4, -2.6, 4.3, 1.4, 1, 1.2, ZL) b:m(-.4, -2.6, 4.9, .9, .8, .5, ZL) end
	-- ramiona z ochraniaczami na łokciach
	for q = -1, 1, 2 do
		local e, w, g = q < 0 and l or p, q < 0 and lb or pb, q < 0 and lz or pz
		local r = b:at(q * .4, 0, .62, 0, 1, -e, q * w) r:m(q * .4, 0, -2.8, 1.9, 2, 3.2, OC) r:m(q * 1.4, 0, -1.6, .4, .9, .9, CE) r:m(q * .4, 0, -3.6, 2.4, 2.5, 1.4, PAP) r:m(q * .4, .9, -3.4, 1.2, .9, 1, PA)
		local d = r:at(q * .04, 0, -.3, 0, 1, -g) d:m(0, 0, -2.6, 1.7, 1.7, 2.8, OC) d:m(0, -.9, -1.6, .8, .3, .8, CE) d:m(0, 0, -3.9, 2.3, 2.3, 1.7, OCJ)
		if q > 0 then if an == "stoi" then d:m(0, 0, -4.8, .8, .8, 1.2, OCJ) pilka(d, 0, 0, -9.6, 4.8, f) elseif an == "kartka" then d:m(0, -.3, -7.6, 2.8, .6, 4, f == 0 and ZO or PA) d:m(-.6, -.6, -5, 1, .3, 1, PAP) end elseif an == "idzie" then pilka(d, .6, -.2, -4.6, 4.6, 0) end
	end
	-- głowa: cętki, okulary kresek pod oczami, daszek
	local h = b:at(0, -.03, .75, hz, 1, hx - prze * .6, -bok * .5)
	h:m(0, 0, 0, 6.6, 5.4, 4.8, OC) h:m(0, 0, .8, 7.2, 5, 3.2, OC) h:m(0, -2.6, -.1, 4.4, 1.8, 2.1, OCJ) h:m(0, -3.6, 1.5, 1.5, .6, .9, RO) if usta > 0 then h:m(0, -3.5, .7 - usta * .5, 1.6 + usta * .5, .5, .4 + usta * .6, INK) for q = -1, 1, 2 do h:m(q * (.5 + usta * .15), -3.7, .7, .5, .3, .7, PAP) end else h:m(0, -3.5, .6, 2, .4, .4, INK) end
	for q = -1, 1, 2 do
		if siedzi then for i = -1, 1, 2 do h:at(q * .18, -.3, .3, 0, 1, 0, i * 45):m(0, 0, -.9, .6, .4, 1.8, INK) end else h:m(q * 1.8, -2.7, 2, 2, .5, 1.9, PAP) h:m(q * 1.6, -3, 2, 1.1, .4, 1.6, INK) h:m(q * 1.4, -3.1, 2.9, .5, .4, .5, BL) h:at(q * .18, -.3, .4, 0, 1, 0, -q * 16):m(0, 0, 0, 2.5, .7, .6, CE) end
		h:m(q * 3.5, -1.2, 1.6, .5, 2.6, .6, CE) h:m(q * 3.5, -1, .3, .5, 2, .6, CE) h:m(q * 2.6, -2.9, .9, 1, .4, .4, CE) h:m(q * 3.2, .2, 4.2, 2.6, 1.5, 2, OC) h:m(q * 3.4, .2, 6, 1.8, 1.4, 1, OC) h:m(q * 3.3, -.6, 4.6, 1.3, .5, 1.6, RO) h:m(q * 3.2, 1, 4.4, 2.2, .5, 2.2, CE) h:m(q * 3.2, 1.3, 5, .9, .3, .9, PAP) h:m(q * 3.7, .8, 2.8, .4, 1.1, 1, CE) h:m(q * 3.7, 1.6, .8, .4, 1, 1, CE)
	end
	for i = -1, 1 do h:m(i * 1.6, 2.6, 1.4 + abs(i), 1, .4, 1.2, CE) end
	if an == "gwizd" then h:m(0, -4.4, .6, 1.5, 1.6, 1.2, ZL) h:m(.5, -4.6, 1.5, .9, .9, .5, ZL) h:m(0, -5.4, .9, 1, .5, .4, INK) end
	local c = czapka and h:at(0, 0, .43, 0, 1, 0) or h:at(0, -.1, .3, 0, 1, 20) c:m(0, .1, 0, 4.7, 5.2, 1.8, PA) c:m(0, .1, 1.7, 4, 4.2, 1.3, PA) c:m(0, .1, 2.8, 2.6, 2.8, .6, PJ) c:m(0, -3.6, -.1, 5, 2.6, .6, ZO) c:m(0, -2.6, .3, 1.8, .5, 1.5, PAP) c:m(0, -2.9, .6, .8, .3, .9, TU) c:m(0, .1, 3.3, 1, 1, .5, ZL)
	for i = -1, 1 do local w = c:at(.04 + i * .1, .24, .1, 0, 1, -22, 4 + i * 24) local g = i == 0 and 5 or 4 w:m(0, 0, 0, 1.6, .6, g, i == 0 and TU or i < 0 and NI or RO) w:m(0, 0, g - .3, 2, .7, 1.6, i == 0 and TJ or i < 0 and PAL.a3niej or PAL.a3rozj) w:m(0, -.3, g, .9, .4, .9, PA) end
	-- piłki, które nie są w łapach
	if an == "kopie" and f == 0 then pilka(o, 1.8, -4.8, 0, 4.8, 1) elseif an == "drybl" then local q = f < 2 and 1 or -1 pilka(o, q * 3.6, -4.4, (f == 0 or f == 3) and .2 or 4, 4.8, f) end
	return R.duszek(o, { prog = .5 })
end
-- wielka piłka do wymiany: ma minę; zl = gorąca, z płomykami
function B.gala(f, zl)
	local o = R.model(45, 2):at(0, 0, 0, 0, 1, 0, ({ 0, 12, 0, -12 })[f % 4 + 1]) pilka(o, 0, 0, 0, 9, 1, zl) for q = -1, 1, 2 do o:m(q * 1.7, -4.7, 4, 1.6, .5, 2, PAP) o:m(q * 1.5, -5, 4.2, .8, .3, 1.2, INK) o:at(q * .17, -.48, .64, 0, 1, 0, -q * 20):m(0, 0, 0, 2.2, .5, .6, zl and PA or INK) end o:m(0, -4.8, 2.4, 2.2, .5, zl and 1.4 or .6, INK)
	if zl then for i = 0, 5 do local a = i * 1.05 + f o:m(cos(a) * 3.4, sin(a) * 3.4, 7.4 + (i + f) % 3, 1.5, 1.5, 2.6, i % 2 == 0 and PA or BL) end end
	return R.duszek(o, { prog = .5 })
end
-- kamienna obręcz w bramie z bloków; zl = świeci, gdy piłka jest gorąca
function B.obrecz(rot, zl)
	local o = R.model(rot, 2.2)
	for q = -1, 1, 2 do o:m(q * 7.4, 0, 0, 4.4, 5, 2, KMC) o:m(q * 7.4, 0, 1.8, 3.6, 4, 15, KM) o:m(q * 7.4, -2.1, 4, 1.8, .5, 2, TY) o:m(q * 7.4, -2.1, 8, 1.8, .5, 2, TU) o:m(q * 7.4, -2.1, 12, 1.8, .5, 2, ZO) o:m(q * 7.4, 0, 16.6, 4.2, 4.6, 1.2, KMJ) end
	o:m(0, 0, 17.6, 20, 4.6, 2.2, KM) o:m(0, 0, 19.6, 21, 5.2, 1, KMJ) for i = -3, 3 do o:m(i * 2.6, -2.4, 18, 1.2, .5, 1.3, i % 2 == 0 and TY or TU) end
	for i = 0, 11 do local s = o:at(0, 0, .98, 0, 1, 0, i * 30) s:m(0, 0, 4, 2.9, 2.6, 2, zl and (i % 2 == 0 and ZO or BL) or i % 3 == 0 and TY or KMJ) if i % 3 == 0 then s:m(0, -1.4, 4.6, 1, .4, 1, zl and PAP or ZO) end end
	return R.duszek(o, { prog = .5 })
end
function B.POC.a3gala(f) return B.gala(f % 4) end
function B.POC.a3mala(f) local o = R.model(45, 1.8) pilka(o, 0, 0, 0, 5.6, f) return R.duszek(o, { prog = .5 }) end
function B.POC.a3pach() local o = R.model(45, 1.9) o:m(0, 0, 0, 5, 5, .9, PA) kr(o, 0, 0, .8, 3.6, 1.6, PA) kr(o, 0, 0, 2.3, 2.7, 1.4, PAP) kr(o, 0, 0, 3.6, 1.9, 1.6, PA) o:m(0, 0, 5, 1, 1, .8, PJ) return R.duszek(o, { prog = .5 }) end
function B.POC.a3kred() local o = R.model(45, 1.5) kr(o, 0, 0, 0, 2.4, .4, PAP) return R.duszek(o, { prog = .5 }) end
function B.POC.a3czapk(f) local o = R.model(f * 45, 2.4) o:m(0, 0, 0, 5, 5.2, 1.4, PA) o:m(0, 0, 1.2, 4.4, 4.2, .9, PA) o:m(0, -3.8, -.1, 5.6, 3, .6, ZO) o:m(0, -2.6, .3, 1.8, .5, 1.3, PAP) o:m(0, 0, 2, 1, 1, .5, ZL) return R.duszek(o, { prog = .5 }) end

B.T = {
	a3coach = { n = "COACH OCELOTL", hp = 670000, bije = 2.9, exp = 340, zl = { 690, 900 }, r = 1.3, wys = 4.8, pas = 7, prog = 34, hoj = 7, od = 32, odr = .01, panc = 34, boss = true, dud = true, kol = { OC, CE, TU, PA } },
	a3pila = { n = "GAME BALL", hp = 900, exp = 1, zl = { 1, 2 }, r = .9, wys = 1.9, pas = 2.6, prog = 99, hoj = 0, od = 60, re = 0, odr = 0, stoi = true, kol = { GU, GJ, PA } },
}
B.STANY = { "a3biodro", "a3wym", "a3gwizd", "a3karny", "a3drybl", "a3slalom", "a3worek", "a3rogal", "a3pleci", "a3pwraca", "a3pgol", "a3pkona" }
local TALIA = {
	{ "a3biodro", "a3biodro", "a3biodro", "a3wym", "a3drybl", "a3gwizd" },
	{ "a3biodro", "a3biodro", "a3biodro", "a3wym", "a3wym", "a3drybl", "a3gwizd", "a3slalom", "a3worek" },
	{ "a3biodro", "a3biodro", "a3wym", "a3wym", "a3drybl", "a3gwizd", "a3slalom", "a3worek", "a3rogal", "a3rogal" },
}
local PYL, KON = { PAL.a3krec, KMJ, PAP }, { PA, ZO, TU, RO, NI, PAP }
local G_
-- dwie kamienne obręcze: na ekranie za bossem po lewej i po prawej; { x, y, obrót }
local OBR = { { 0, 11.4, 0 }, { -11.4, 0, 90 } }

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_ = G
	local stan, napis = Na.stan, Na.napis
	local cPA, cZO, cTU, cPAP = O.c(PA), O.c(ZO), O.c(TJ), O.c(PAP)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	local function gwizd(g) G.dzwiek("g_p2flet", g or 1, 2) G.dzwiek("g_p2ptak", .5, 1.8) end
	local function pilki(w) local l = {} for _, v in G.wrogowie do if v.typ == "a3pila" and v.pan == w and v.hp > 0 then l[#l + 1] = v end end return l end
	local function lez(w, m, t, ile, k) Na.posprzataj(Be, w) for _, v in pilki(w) do if v.stan ~= "a3pgol" then Na.zgas(G, v) end end w.z = 0 napis(G, t, k or ZL, 2.8) stan(w, "oglusz") w.ile = ile end
	-- zwykły atak: biodro, łokieć, a od 66% jeszcze obrót
	function A.a3biodro(w, dt, dx, dy, d, fa, m)
		local x, y = G.kier(w.rot)
		if w.t < .28 or w.kro == 2 and w.t < 1.02 then obrot(w, G.cel(w, dx, dy), 420 * dt) end
		if w.kro == 0 and w.t > .28 then w.kro = 1 Be.stozek(w.x, w.y, w.rot, 44, 4, .42, sila(w, 21, 27), w, function() G.dzwiek("g_goliat", .7, 1.3) G.dzwiek("rzskora", .8, .7) sypnij(w.x, w.y, 1.6, 8, PYL, 6) end, { kolor = cPA }) end
		if w.t > .66 and w.t < .8 then idz(w, x, y, 13, dt) end
		if w.kro == 1 and w.t > .82 then w.kro = 2 end
		if w.kro == 2 and w.t > 1.02 then w.kro = 3 Be.pas(w.x, w.y, w.rot, 5.8, 1.05, .4, sila(w, 23, 29), w, function() G.dzwiek("uderzenie", .8, .9) sypnij(w.x + x * 3, w.y + y * 3, 1, 8, PYL, 7) end, { kolor = cPA }) end
		if w.t > 1.38 and w.t < 1.54 then idz(w, x, y, 17, dt) end
		if fa == 1 then if w.t > 1.85 then stan(w, "stoi") w.odp = .15 end return end
		if w.kro == 3 and w.t > 1.7 then w.kro = 4 Be.strefa(w.x, w.y, 3.7, .52, sila(w, 24, 30), w, function(X, Y) G.wstrzas(4) G.dzwiek("rzut", 1, .6) sypnij(X, Y, 3, 20, PYL, 8) end, cPA) end
		if w.t > 1.95 and w.t < 2.75 then w.rot = (w.rot + 1300 * dt) % 360 end
		if w.t > 2.85 then stan(w, "stoi") w.odp = .2 end
	end
	-- wymiana: serwuje; piłkę prowadzi RU.a3pila, trener tylko ustawia się i oddaje
	local function serw(w, m, zl, nr, ile) local v = G.nowy("a3pila", w.x, w.y, w.mo) local x, y = G.kier(G.kat(kot.x - w.x, kot.y - w.y) + (nr == 2 and 24 or 0)) v.x, v.y, v.zly, v.pan, v.bezl = w.x + x * 2, w.y + y * 2, true, w, true v.cnt, v.ile, v.kie = 0, ile, G.kat(x, y) stan(v, "a3pleci") return v end
	local function pred(v) return min(16, 8.4 + v.cnt * 1.5) end
	function A.a3wym(w, dt, dx, dy, d, fa, m)
		if w.t < .6 then obrot(w, G.cel(w, dx, dy), 420 * dt) if d < 8 then idz(w, -dx / max(d, .1), -dy / max(d, .1), 9, dt) end end -- najpierw robi sobie miejsce
		if w.kro == 0 and w.t > .6 then w.kro = 1 m.odb = 0 G.dzwiek("g_p1balon", 1, .8) G.wstrzas(2) serw(w, m, false, 1, 1 + fa) if not m.inf then m.inf = true napis(G, "HIT THE BALL BACK!", ZL, 2.4) end end
		if w.kro == 1 and fa > 1 and w.t > 1.5 then w.kro = 2 m.odb = w.t G.dzwiek("g_p1balon", 1, 1) serw(w, m, false, 2, fa) napis(G, "SECOND BALL!", PA, 1.4) end
		-- drepcze bokiem do piłki, która wraca
		local l = pilki(w) local b, br = nil, 1e9 for _, v in l do if v.stan == "a3pwraca" then local r = (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 if r < br then b, br = v, r end end end
		if w.t > .9 then if b and not b.zl then local u, z = b.x - w.x, b.y - w.y local r = max(.1, sqrt(u * u + z * z)) w.rot = G.kat(u, z) local c, s = G.kier(b.kie or 0) local bok = u * -s + z * c if r > 2.4 then idz(w, -s * (bok > 0 and 1 or -1), c * (bok > 0 and 1 or -1), min(6, abs(bok) * 5), dt) end else obrot(w, G.cel(w, dx, dy), 420 * dt) end end
		if w.t > 1 and #l == 0 and (fa == 1 or w.kro == 2) or w.t > 17 then for _, v in l do Na.zgas(G, v) end stan(w, "stoi") w.odp = .5 end
	end
	function RU.a3pila(v, dt, dx, dy, d)
		v.t += dt v.kx, v.ky, v.pasek = 0, 0, 0 local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end if gosc() then return end
		local m, st = w.wol, v.stan local bity = v.hp < v.mhp v.hp = v.mhp
		-- machnięcie, które już trwa, też łapie nadlatującą piłkę
		if not bity and st == "a3pleci" and kot.anim == "tnie" then local u, z = v.x - kot.x, v.y - kot.y if u * u + z * z < 7 and abs((G.kat(u, z) - kot.rot + 180) % 360 - 180) < 70 then bity, dx, dy, d = true, -u, -z, sqrt(u * u + z * z) end end
		if st == "stoi" or st == "idzie" then stan(v, "a3pkona") return end
		if st == "a3pgol" then local e = min(1, v.t / .5) v.x, v.y, v.z = v.X0 + (v.X1 - v.X0) * e, v.Y0 + (v.Y1 - v.Y0) * e, sin(e * pi) * 2 + 1.6 * e
			if e >= 1 then local X, Y = v.x, v.y Na.zgas(G, v) G.dzwiek("g_p4gong", 1, 1.2) G.dzwiek("wielkie", 1, 1.3) G.dzwiek("g_smiechM", .8, 1.5) G.wstrzas(10) G.krag(X, Y, 6, .6, cZO) for i = 0, 5 do sypnij(X, Y, 2.4, 14, { KON[i + 1], BL }, 9 + i) end if not w.pod and w.stan ~= "ryczy" then w.hp = max(1, w.hp - w.mhp * .03) lez(w, m, "GOOOAL!", 5.4) end end
			return
		elseif st == "a3pkona" then v.z = abs(sin(v.t * 9)) * max(0, .7 - v.t) * 2 v.x += (v.vx or 0) * dt v.y += (v.vy or 0) * dt if v.t > .7 then sypnij(v.x, v.y, .8, 10, { GU, GJ }, 5) G.dzwiek("g_pop", .5, .8) Na.zgas(G, v) end return end
		if bity and (st == "a3pleci" or st == "a3pstoi") then
			-- odbita: leci tam, dokąd ją pchnięto; gorąca sama skręca do obręczy, gdy celowano w jej stronę
			local r = max(.1, d) local a = G.kat(-dx / r, -dy / r) v.kie, v.t = a, 0 G.dzwiek("g_p1balon", .9, 1 + v.cnt * .12) G.dzwiek("rzskora", .7, 1.2) sypnij(v.x, v.y, .7, 8, { ZL, PAP, GJ }, 7)
			if v.zl then local b, br = nil, 62 for _, q in OBR do local k = abs((G.kat(w.dx + q[1] - v.x, w.dy + q[2] - v.y) - a + 180) % 360 - 180) if k < br then b, br = q, k end end if b then stan(v, "a3pgol") v.X0, v.Y0, v.X1, v.Y1 = v.x, v.y, w.dx + b[1], w.dy + b[2] G.dzwiek("g_wdech", .9, 1.4) return end end
			stan(v, "a3pwraca") return
		end
		local pr = pred(v)
		if st == "a3pwraca" then
			local u, z = w.x - v.x, w.y - v.y local r = max(.1, sqrt(u * u + z * z)) local k = (G.kat(u, z) - v.kie + 180) % 360 - 180 v.kie += math.clamp(k, -420 * dt, 420 * dt) if v.t > .8 then v.kie = G.kat(u, z) end pr += 2
			if r < 2 then
				if v.zl then sypnij(w.x, w.y, 1.4, 18, { ZL, OC, PAP }, 8) G.dzwiek("g_wycie", .8, 1) G.dzwiek("g_p1balon", 1, .6) G.wstrzas(6) v.vx, v.vy = 0, 0 if w.stan == "a3wym" then lez(w, m, "OOF! RIGHT IN THE WHISTLE!", 2.6) else Na.zgas(G, v) end return end
				if w.stan ~= "a3wym" then stan(v, "a3pkona") return end
				-- oddaje biodrem, mocniej
				v.cnt += 1 m.odb = w.t G.dzwiek("g_p1balon", 1, .8 + v.cnt * .1) G.dzwiek("g_goliat", .4, 1.5) G.wstrzas(2) v.kie = G.kat(kot.x - v.x, kot.y - v.y) stan(v, "a3pleci") if v.cnt >= v.ile then v.zl, v.fazaB = true, 2 napis(G, "HOT BALL! AIM FOR A STONE RING!", ZL, 2.2) G.dzwiek("ogien", .8, 1.3) end return
			end
		elseif st == "a3pleci" then
			local k = (G.kat(dx, dy) - v.kie + 180) % 360 - 180 if d > 3.2 then v.kie += math.clamp(k, -75 * dt, 75 * dt) end
			if d < 1.1 and v.t > .1 then Be.strefa(v.x, v.y, 1.5, .02, sila(w, 20 + v.cnt, 26 + v.cnt), w, function(X, Y) G.dzwiek("g_p1balon", .9, .6) sypnij(X, Y, .9, 8, { GU, PAP }, 6) end, cPA) local x, y = G.kier(v.kie) stan(v, "a3pkona") v.vx, v.vy = -x * 3, -y * 3 return end
			if v.t > 3.4 then stan(v, "a3pkona") return end
			if v.zl then pr *= .82 end
		end
		local x, y = G.kier(v.kie) local X, Y = v.x + x * pr * dt, v.y + y * pr * dt
		if G.wysokie(X, Y) then stan(v, "a3pkona") v.vx, v.vy = -x * 4, -y * 4 return end v.x, v.y = X, Y v.z = abs(sin(v.t * 7)) * .5
	end
	-- gwizdek: gra stoi; kto go wtedy uderzy, dostaje kartkę, kto poczeka, ten bije zasapanego trenera
	function A.a3gwizd(w, dt, dx, dy, d, fa, m)
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if w.kro == 0 and w.t > .15 then w.kro = 1 gwizd(1) napis(G, "TWEEET! PLAY STOPS!", PAP, 1.8) G.krag(w.x, w.y, 5, .5, cPAP) end
		if w.t < .8 then m.hb = w.hp return end
		if w.kro == 1 then w.kro = 2 gwizd(.8) end
		if w.hp < m.hb - 1 then
			w.hp = m.hb - (m.hb - w.hp) * .3 m.kart = (m.kart or 0) + 1 local cz = m.kart % 2 == 0 m.cze = cz m.hb = nil gwizd(1) G.dzwiek("nie", .9, 1) G.wstrzas(5) napis(G, cz and "RED CARD!" or "YELLOW CARD! PENALTY!", cz and PA or ZO, 2) stan(w, "a3karny") return
		end
		m.hb = w.hp if w.t > 2.5 then m.hb = nil G.dzwiek("g_wdech", 1, 1.2) lez(w, m, "OUT OF BREATH!", 2.4, PAP) end
	end
	-- rzuty karne: jeden za żółtą, trzy za czerwoną
	function A.a3karny(w, dt, dx, dy, d, fa, m)
		local n, k = m.cze and 3 or 1, floor(max(0, w.t - .7) / .95) local e = w.t - .7 - k * .95
		if w.t < .7 then obrot(w, G.cel(w, dx, dy), 420 * dt) return end
		if k >= n then stan(w, "stoi") w.odp = .5 return end
		if e < .2 then local X, Y = G.za(w, .3) obrot(w, G.kat(X - w.x, Y - w.y), 900 * dt) end
		if w.kro == k and e > .22 then w.kro = k + 1 local x, y = G.kier(w.rot) local l = max(3, Na.wolno(G, w.x, w.y, x, y, 17)) Be.pas(w.x, w.y, w.rot, l, .95, .5, sila(w, 25, 32), w, function() G.dzwiek("g_p1balon", 1, 1.2) G.dzwiek("rzut", .9, .8) G.wstrzas(4) table.insert(poc, { typ = "a3mala", x = w.x, y = w.y, z = .4, X0 = w.x, Y0 = w.y, X = w.x + x * l, Y = w.y + y * l, t = 0, dl = .16, kto = w, r = 0 }) for i = 1, 6 do sypnij(w.x + x * l * i / 6, w.y + y * l * i / 6, .4, 2, PYL, 4) end end, { kolor = cZO }) end
	end
	-- drybling: biegnie na kotka, a piłka bije w ziemię raz z lewej, raz z prawej; na koniec klepie ją oburącz i idzie fala
	function A.a3drybl(w, dt, dx, dy, d, fa, m)
		local n, co = 7 + fa, .3 obrot(w, G.cel(w, dx, dy), 150 * dt) local x, y = G.kier(w.rot)
		if w.kro < n then if d > 2.2 and w.t > .3 then idz(w, x, y, 5.6 + fa * .4, dt) end
			if w.t > .3 + w.kro * co then w.kro += 1 local s = w.kro % 2 == 0 and 1 or -1 local X, Y = w.x + x * 2.9 - y * s * 1.35, w.y + y * 2.9 + x * s * 1.35 G.dzwiek("g_p1balon", .6, 1.1 + s * .1) Be.strefa(X, Y, 1.55, .42, sila(w, 17, 22), w, function(a, b) G.wstrzas(2) G.dzwiek("rzskora", .5, .8) sypnij(a, b, 1, 6, PYL, 5) table.insert(poc, { typ = "a3mala", x = a, y = b, z = 0, X0 = a, Y0 = b, X = a + x * .6, Y = b + y * .6, t = 0, dl = .3, kto = w, r = 0 }) end, cZO) end
		else
			local e = w.t - .3 - n * co if w.kro == n and e > .3 then w.kro = n + 1 G.dzwiek("g_goliat", .8, 1.2) Be.strefa(w.x, w.y, 2.8, .55, sila(w, 24, 30), w, function(X, Y) G.wstrzas(7) G.dzwiek("wielkie", .8, 1.1) sypnij(X, Y, 2, 20, PYL, 8) Be.fala(X, Y, 2.4, 13, 9, sila(w, 18, 23), w, { kolor = cZO }) end, cPA) end
			if e > 1.5 then stan(w, "stoi") w.odp = .5 end
		end
	end
	-- slalom (od 66%): stawia pachołki w rzędzie i biega między nimi tam, a potem z powrotem drugą stroną. Spokój jest przy pachołku, po stronie, którą akurat nie biegnie
	function A.a3slalom(w, dt, dx, dy, d, fa, m)
		local OD, V = 3.3, 12.5
		if w.kro == 0 then w.kro = 1 gwizd(.7) m.sx, m.sy, m.sr = w.x, w.y, G.kat(dx, dy) local x, y = G.kier(m.sr) m.sn = max(2, floor((Na.wolno(G, w.x, w.y, x, y, 17) - 1) / OD)) w.rot = m.sr
			for i = 1, m.sn do table.insert(poc, { typ = "a3pach", x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = w.x + x * i * OD, Y = w.y + y * i * OD, t = 0, dl = .25 + i * .07, kto = w, r = 0, po = function(a, b) G.dzwiek("drewno", .4, 1.3) sypnij(a, b, .5, 3, PYL, 3) table.insert(poc, { typ = "a3pach", x = a, y = b, z = 0, vx = 0, vy = 0, stoi = true, t = 0, dl = 6.4, kto = w, r = 0 }) end }) end end
		local x, y = G.kier(m.sr) local L = (m.sn + .5) * OD
		local function gdzie(u, s) local b = -cos(u / OD * pi) * 1.75 * s * min(1, u / OD * 1.4) return m.sx + x * u - y * b, m.sy + y * u + x * b end
		local function bieg(s, od, zo) local n = floor(L / 1.05) for i = 0, n do local u = zo and L - i * 1.05 or i * 1.05 local X, Y = gdzie(u, s) if not G.wysokie(X, Y) then Be.strefa(X, Y, 1.12, od + i * 1.05 / V, sila(w, 22, 28), w, i % 2 == 0 and function(a, b) sypnij(a, b, .6, 3, PYL, 5) end or nil, cPA) end end G.dzwiek("g_nozki", .9, 1) end
		local T1 = .7 local czas_ = L / V
		if w.kro == 1 and w.t > T1 then w.kro = 2 bieg(1, .75) end
		if w.kro == 2 and w.t > T1 + .75 + czas_ then w.kro = 3 gwizd(.5) bieg(-1, .8, true) end
		local a, b = (w.t - T1 - .75) / czas_, (w.t - T1 - .75 - czas_ - .8) / czas_ local u, s if a > 0 and a <= 1 then u, s = a * L, 1 elseif b > 0 and b <= 1 then u, s = (1 - b) * L, -1 end
		if u then local X, Y = gdzie(u, s) if not G.wysokie(X, Y) then w.rot = G.kat(X - w.x, Y - w.y) w.x, w.y = X, Y end elseif a > 1 then w.rot = (m.sr + 180) % 360 end
		if b > 1.1 then local X, Y = G.wolne(w.x, w.y) w.x, w.y = X, Y stan(w, "stoi") w.odp = .6 end
	end
	-- worek z piłkami (od 66%): piłki skaczą od niego na wszystkie strony, cztery skoki, za każdym razem w luki poprzednich
	function A.a3worek(w, dt, dx, dy, d, fa, m)
		local n, ile = 7, fa > 2 and 2 or 1
		if w.kro < ile and w.t > .55 + w.kro * 1.1 then local k0 = w.kro w.kro += 1 G.dzwiek("g_smiechM", .7, 1.3) G.wstrzas(4) local a0 = los(0, 360) for i = 0, n - 1 do
			local function skok(X, Y, k) local a = a0 + i * 360 / n + (k % 2 == 0 and 180 / n or 0) local x, y = G.kier(a) local r = k * 3.1 + .3 local U, V = w.dxw + x * r, w.dyw + y * r if G.wysokie(U, V) then sypnij(X, Y, .6, 6, { GU, GJ }, 5) return end table.insert(poc, { typ = "a3mala", x = X, y = Y, z = k == 1 and 3 or 0, X0 = X, Y0 = Y, X = U, Y = V, t = 0, dl = .58, kto = w }) Be.strefa(U, V, 1.5, .58, sila(w, 19, 24), w, function(p, q) if i % 2 == 0 then G.dzwiek("g_p1balon", .4, .8 + k * .12) end sypnij(p, q, .8, 4, PYL, 5) if k < 4 then skok(p, q, k + 1) end end, cZO) end
			w.dxw, w.dyw = w.x, w.y skok(w.x, w.y, 1) end end
		if w.t > 1.6 + ile * 1.1 then stan(w, "stoi") w.odp = .4 end
	end
	-- rogale (od 33%): trzy podkręcone strzały, łuk raz z lewej, raz z prawej, ostatni prosto
	function A.a3rogal(w, dt, dx, dy, d, fa, m)
		local co = 1 local k = floor(w.t / co) local e = w.t - k * co if e < .3 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
		if w.kro == k and k < 3 and e > .3 then w.kro = k + 1 local s = k == 2 and 0 or k == 0 and 1 or -1 local X, Y = G.za(w, .5) local u, v = X - w.x, Y - w.y local r = max(3, sqrt(u * u + v * v)) u, v = u / r, v / r r = min(20, r + 1) local X0, Y0 = w.x, w.y local P = {} local n = 16
			for i = 1, n do local q = i / n local b = 4 * q * (1 - q) * r * .5 * s P[i] = { X0 + u * r * q - v * b, Y0 + v * r * q + u * b } end G.dzwiek("werbel", .5, 1.4)
			for i, p in P do if G.wysokie(p[1], p[2]) then break end Be.strefa(p[1], p[2], 1.05, .6 + i * .032, sila(w, 24, 30), w, function(a, b) if i == 1 then G.dzwiek("g_p1balon", 1, 1.3) G.dzwiek("rzut", .8, 1) G.wstrzas(3) end sypnij(a, b, .3, 2, PYL, 4) local z = P[i + 1] if z then table.insert(poc, { typ = "a3mala", x = a, y = b, z = .3, X0 = a, Y0 = b, X = z[1], Y = z[2], t = 0, dl = .05, kto = w, r = 0 }) end end, cZO) end end
		if w.t > 3 * co + .7 then stan(w, "stoi") w.odp = .5 end
	end
	RU.a3coach = Na.boss({ N = N, A = A, TALIA = TALIA, rykT = 1.5, ogl = 2, obrot = 320, blisko = { a3biodro = 6.5 }, zajety = function(w) return w.stan == "a3slalom" or #pilki(w) > 0 end,
		pasuje = function(w, s, d) return s ~= "a3wym" or d > 3.4 end,
		czysc = function(w, fa, m) Na.posprzataj(Be, w) for _, v in pilki(w) do Na.zgas(G, v) end m.hb = nil w.z = 0 end,
		wstal = function(w, fa, m) G.dzwiek("g_p2pstryk", .7, .9) sypnij(w.x, w.y, 1, 8, { PA, ZO }, 5) end,
		ryk = function(w, fa, m) gwizd(1) G.dzwiek("g_lew", 1, 1.2) G.dzwiek("werbel", 1, 1.2) G.wstrzas(8) G.krag(w.x, w.y, 8, .6, cTU) sypnij(w.x, w.y, 3, 34, KON, 10) napis(G, fa == 2 and "SECOND HALF!" or "EXTRA TIME!", ZL, 2) end,
		idz = function(w, dt, dx, dy, d, r, fa, m) if d > 3.4 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.8 + fa * .5, dt) else w.stan = "stoi" end end })
end
function B.zginal(v) end

function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a3pila" then local zl, f = w.fazaB == 2, floor(czas * 12) % 4 return duszek(`a3gal{f}{zl and 1 or 0}`, B.gala, f, zl) end
	local an, f = "stoi", floor(czas * 6) % 4
	if st == "idzie" then an, f = "idzie", floor(w.faza * .8) % 8
	elseif st == "a3biodro" then if t < .64 then an, f = "biodro", 0 elseif t < .96 then an, f = "biodro", 1 elseif t < 1.4 then an, f = "lokiec", 0 elseif t < 1.95 then an, f = "lokiec", 1 elseif t < 2.8 then an, f = "obrot", 0 else an, f = "czeka", 0 end
	elseif st == "a3wym" then local o = t - (w.wol and w.wol.odb or 0) if t < .4 then an, f = "czeka", 0 elseif t < .6 then an, f = "kopie", 0 elseif t < .85 then an, f = "kopie", 1 elseif w.wol and o > 0 and o < .3 then an, f = "biodro", 1 else an, f = "czeka", floor(czas * 5) % 2 end
	elseif st == "a3gwizd" then an, f = "gwizd", floor(czas * 12) % 2
	elseif st == "a3karny" then local e = (t - .7) % .95 if t < .7 then an, f = "kartka", w.wol and w.wol.cze and 1 or 0 elseif e < .7 then an, f = "kopie", 0 else an, f = "kopie", 1 end
	elseif st == "a3drybl" then an, f = "drybl", floor(t / .15) % 4
	elseif st == "a3slalom" then if t < .7 then an, f = "gwizd", 0 elseif t < 1.45 then an, f = "czeka", floor(czas * 5) % 2 else an, f = "idzie", floor(czas * 18) % 8 end
	elseif st == "a3worek" then an, f = "krzyczy", floor(czas * 7) % 2
	elseif st == "a3rogal" then local e = t % 1 an, f = "kopie", (e > .86 or e < .2 and t > 1) and 1 or 0 if t > 3.3 then an, f = "czeka", 0 end
	elseif st == "ryczy" or st == "scena" then an, f = "krzyczy", floor(czas * 7) % 2 elseif st == "a3kart" then an, f = "kartka", 1 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 3) % 2 end
	return duszek(`a3coa{an}{r}{f}`, B.trener, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 3 do d(`a3gal{f}0`, B.gala, f, false) d(`a3gal{f}1`, B.gala, f, true) end for i, q in OBR do d(`a3obr{i}0`, B.obrecz, q[3], false) d(`a3obr{i}1`, B.obrecz, q[3], true) end
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, czeka = 2, biodro = 2, lokiec = 2, obrot = 1, kopie = 2, drybl = 4, gwizd = 2, kartka = 2, krzyczy = 2, oglusz = 2 } do for f = 0, n - 1 do d(`a3coa{an}{r}{f}`, B.trener, r * 22.5, an, f) end end end
end
-- obręcze stoją na placu przez całą walkę i świecą, gdy piłka jest gorąca
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	for _, w in G_.wrogowie do if w.typ == "a3coach" and (w.dx - G_.kot.x) ^ 2 + (w.dy - G_.kot.y) ^ 2 < 1600 then
		local zl = false for _, v in G_.wrogowie do if v.typ == "a3pila" and v.hp > 0 and v.fazaB == 2 then zl = floor(czas * 6) % 2 == 0 end end
		for i, q in OBR do dodaj(duszek(`a3obr{i}{zl and 1 or 0}`, B.obrecz, q[3], zl), { x = w.dx + q[1], y = w.dy + q[2] }, 0, false) end
	end end
end

-- ---------- wejście: najpierw na boisko wpada sama piłka, za nią truchta trener, podbija ją, łapie na palec i gwiżdże ----------
B.SCENKI.a3coach = { dl = 4.8, im = 3.1, f = function(w, t, N)
	local G = N.G w.rot, w.z = 45, 0
	if N.raz("start") then w.scx, w.scy = w.x, w.y for i = 0, 3 do table.insert(G.poc(), { wy = true, typ = "a3mala", x = w.x, y = w.y, z = 0, X0 = w.x - 9 + i * 2.6, Y0 = w.y + 9 - i * 2.6, X = w.x - 9 + (i + 1) * 2.6, Y = w.y + 9 - (i + 1) * 2.6, t = -i * .42, dl = .42, r = 0, kto = w }) end end
	if t < 1.9 then local e = Na.gl(t / 1.9) w.x, w.y = w.scx - 9 * (1 - e), w.scy + 9 * (1 - e) w.stan, w.t, w.faza = "idzie", t, t * 14 for i = 1, 4 do if t > i * .42 and N.raz("b" .. i) then G.dzwiek("g_p1balon", .8, .8 + i * .1) end end
	elseif t < 3.1 then w.x, w.y = w.scx, w.scy w.stan, w.t = "stoi", t for i = 1, 3 do if t > 1.7 + i * .34 and N.raz("p" .. i) then G.dzwiek("g_p1balon", .6, 1.1 + i * .15) end end
	else N.ryk(w, "ryk", 3.1) if N.raz("gw") then G.dzwiek("g_p2flet", 1, 2) G.dzwiek("g_p2ptak", .5, 1.8) G.dzwiek("werbel", 1, 1.2) G.wstrzas(5) N.pyl(w.x, w.y, 3, 40, KON, 10) end w.stan, w.t = t < 4.4 and "scena" or "stoi", t end
end }
-- ---------- koniec: gwiżdże ostatni raz i pokazuje czerwoną kartkę samemu sobie; z góry spada mu na głowę zapomniana piłka, siada, a po nim zostaje czapka ----------
B.SMIERC.a3coach = { dl = 4.4, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.z, w.tar, w.pod, w.rot = 0, nil, nil, 45
	if N.raz("st") and G_ then for _, v in G_.wrogowie do if v.typ == "a3pila" and v.hp > 0 then v.hp, v.umar, v.t = 0, true, 0 end end end
	if t < 1 then w.stan, w.t = "a3gwizd", t for i = 0, 2 do if t > .1 + i * .28 and N.raz("g" .. i) then G.dzwiek("g_p2flet", 1, i == 2 and 1.7 or 2) end end
	elseif t < 2.1 then w.stan = "a3kart" if N.raz("k") then G.dzwiek("nie", .8, 1) end if t > 1.4 and N.raz("pil") then table.insert(G.poc(), { wy = true, typ = "a3gala", x = w.x, y = w.y, z = 14, X0 = w.x + .1, Y0 = w.y - .1, X = w.x, Y = w.y, t = 0, dl = .7, r = 0, kto = w }) end
	elseif t < 3.5 then w.stan = "oglusz" if N.raz("bum") then G.dzwiek("g_p1balon", 1.1, .6) G.dzwiek("uderzenie", .8, .8) G.wstrzas(8) N.pyl(w.x, w.y, 1.6, 24, KON, 8, 3) table.insert(G.poc(), { wy = true, typ = "a3gala", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = w.x + 5, Y = w.y + 3, t = 0, dl = .8, r = 0, kto = w }) end if t > 2.8 and N.raz("sm") then G.dzwiek("g_smiechM", .7, 1.6) end
	elseif N.raz("puf") then w.pod, w.schow = true, true G.dzwiek("wybuch", .8, 1.3) G.dzwiek("g_p1pierd", .5, 1.4) G.wstrzas(6) N.pyl(w.x, w.y, 2, 50, KON, 10, 1.4) table.insert(G.poc(), { wy = true, typ = "a3czapk", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = w.x + .4, Y = w.y - .4, t = 0, dl = .9, r = 0, kto = w }) end
end }
B.GLOSY = {
	a3coach = { ryczy = { "g_lew", 1, 1.1 }, scena = { "g_lew", .9, 1.2 }, a3biodro = { "g_lew", .5, 1.5 }, a3wym = { "g_smiechM", .7, 1.2 }, a3gwizd = { "g_wdech", .9, 1.2 }, a3karny = { "g_smiechM", .9, 1 }, a3drybl = { "g_lew", .6, 1.4 }, a3slalom = { "g_wdech", .7, 1.4 }, a3worek = { "g_smiechM", 1, .9 }, a3rogal = { "g_lew", .7, 1.3 }, oglusz = { "g_wycie", .8, 1 } },
}
return B
