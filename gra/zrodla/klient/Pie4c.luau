--!native
--!optimize 2
-- Wesołe miasteczko, część trzecia: rzeczy krainy (szlaban, rupiecie, ołtarzyk-wróżka, schowki, znajdźki) i trzy koty z zadaniami, po jednym na poziom. Dokładają je Pie4.luau, Pie4p1.luau i Pie4p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local C = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP, kr, tar, kula, gwiazda = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.gwiazda
local KAR, KARC, KARJ, KRE, KREC, TU, TUC, TUJ = PAL.i4kar, PAL.i4karc, PAL.i4karj, PAL.i4kre, PAL.i4krec, PAL.i4tur, PAL.i4turc, PAL.i4turj
local ZL, ZLC, ZA, WA, WAJ, GR, GRJ, ME, MEC, MEJ = PAL.i4zlo, PAL.i4zloc, PAL.i4zar, PAL.i4wat, PAL.i4watj, PAL.i4gra, PAL.i4graj, PAL.i4met, PAL.i4metc, PAL.i4metj
local FI, FIC, FIJ, SU, SUC, DE, DEC, DEJ, BL = PAL.i4fio, PAL.i4fioc, PAL.i4fioj, PAL.i4suk, PAL.i4sukc, PAL.i4des, PAL.i4desc, PAL.i4desj, PAL.i4watb

-- krata: szlaban w pasy na dwóch słupkach z żarówkami, wyrasta z ziemi; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.4, 10, .7, FIC) o:m(0, 0, .7, 2.6, 9.6, .2, ZLC)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 3.8
	for q = -1, 1, 2 do for i = 0, math.floor(h / 3) do o:m(0, q * 4, .8 + i * 3, 2, 1.8, 3, i % 2 == 0 and KAR or KRE) end o:m(0, q * 4, h + 1.6, 2.4, 2.2, 2, ZA) end
	for _, z in { .3, .66 } do for i = -2, 2 do o:m(0, i * 2, h * z, 1.5, 2.1, 2.6, (i + 2) % 2 == 0 and KRE or KAR) end end
	if h > 12 then for q = -1, 1, 2 do local t = o:at(q * .12, 0, h * .036, q * 90) t:m(0, 0, 0, 7, .8, 5, INK) t:m(0, -.4, .6, 6, .4, 3.8, ZL) for i = -1, 1 do t:m(i * 1.7, -.7, 1.6, .9, .3, 1.8, KARC) end end end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = kubełek prażonej kukurydzy, 2 = kręgle z klaunem, 3 = pudełko z nagrodą, 4 = balon z helem w doniczce
C.RUP = { 1, 2, 3, 1, 4, 3 }
C.RUPKOL = { { ZA, KRE, KAR }, { KRE, KAR, ZL }, { TU, WA, ZL }, { KAR, FI, KRE } }
function C.rupiec(typ, f)
	local o = R.model(f * 23 - 30, 1.05)
	if typ == 1 then
		for i = 0, 7 do local a = i * pi / 4 o:at(0, 0, 0, i * 45, 1, 6):m(0, -3.4, 0, 3, 1.4, 9, i % 2 == 0 and KAR or KRE) end kr(o, 0, 0, 0, 7, 8, KRE) kr(o, 0, 0, 8, 8.6, 1.4, ZA)
		for i = 0, 8 do local a, r = i * 2.4 + f, i % 3 * 1.6 kr(o, cos(a) * r, sin(a) * r, 9 + (i % 3 == 0 and 1.6 or i % 2 * .8), 2.8, 2, i % 3 == 1 and ZA or PAP) end for i = 0, 3 do o:m(cos(i * 1.7 + f) * 6.6, sin(i * 1.7 + f) * 6, 0, 1.8, 1.8, 1.4, i % 2 == 0 and PAP or ZA) end
	elseif typ == 2 then
		for i, q in { { 0, -3 }, { -3.6, 1 }, { 3.6, 1 }, { 0, 3.6 } } do local k = o:at(q[1] * .1, q[2] * .1, 0, i * 40 + f * 30, 1, (i + f) % 4 == 0 and 7 or 0) kr(k, 0, 0, 0, 3.4, 1, KRE) kr(k, 0, 0, .8, 4.2, 4, KRE) kr(k, 0, 0, 4.6, 2.6, 2.4, KRE) kr(k, 0, 0, 5, 2.9, .8, KAR) kr(k, 0, 0, 6.8, 3.4, 2.6, KRE) k:m(0, -1.8, 7.6, .9, .5, .9, KAR) for s = -1, 1, 2 do k:m(s * .9, -1.7, 8.4, .5, .4, .6, INK) end kr(k, 0, 0, 9.2, 2, 1.4, i % 2 == 0 and TU or FI) end
		kula(o, 5.6, -5, 0, 4.4, GR, GR) o:m(5, -6.8, 2.6, .7, .5, .7, MEJ)
	elseif typ == 3 then
		o:m(0, 0, 0, 10, 10, 7.4, f == 2 and TU or WA) o:m(0, 0, 6.6, 11, 11, 2.4, f == 2 and TUJ or WAJ) o:m(0, 0, 0, 2.2, 10.2, 9.2, ZL) o:m(0, 0, 0, 10.2, 2.2, 9.2, ZL) for q = -1, 1, 2 do o:at(q * .1, 0, .92, 0, 1, 0, q * 50):m(0, 0, 0, 2.4, 2, 4, KAR) end kr(o, 0, 0, 9, 2.4, 1.6, KARC)
		o:at(.52, -.4, .3, 20, 1, 0, 0):m(0, 0, 0, .5, 2.6, 3, PAP)
	else
		kr(o, 0, 0, 0, 7, 5, FI) kr(o, 0, 0, 4.4, 8, 1.4, FIC) for i, k in { KAR, TU, ZA } do local a = i * 2.1 + f * .7 local x, y, z = cos(a) * 3.4, sin(a) * 3.4, 12 + i * 1.8 for j = 0, 5 do local e = j / 5 o:m(x * e, y * e, 5 + j * (z - 5) / 6, .5, .5, (z - 5) / 5, KRE) end kula(o, x, y, z, 5.4, k, k == KAR and KARC or k == TU and TUC or ZL) o:m(x - 1.2, y - 2, z + 3.4, 1, .6, 1.2, PAP) end
	end
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk: szklana budka wróżki, w środku mechaniczna kotka z kulą. stan 0 = czeka, 1 = wróży (fale), 2 = zgasła
function C.oltarz(stan, f)
	local o = R.model(0, 1.7) local e = f % 2
	o:m(0, 0, 0, 15, 11, 2, FIC) o:m(0, 0, 2, 14, 10, 6, KAR) for i = -2, 2 do o:m(i * 2.7, -5.2, 2.6, 1.3, .5, 4.8, i % 2 == 0 and KRE or KARC) end o:m(0, 0, 8, 15, 11, 1.2, ZL)
	for _, x in { -6.6, 6.6 } do for _, y in { -4.6, 4.6 } do o:m(x, y, 9, 1.2, 1.2, 11, ZL) end end o:m(0, 4.6, 9, 12.6, .6, 11, FIC) for i = -2, 2 do o:m(i * 2.6, 4, 9, 1.6, .5, 11, i % 2 == 0 and FI or FIC) end
	o:m(0, 0, 20, 15, 11, 1.4, ZL) o:m(0, 0, 21.4, 12, 8, 1.4, KAR) o:m(0, 0, 22.8, 7, 5, 1.4, ZL) gwiazda(o, 0, -5.8, 21, 2.2, stan == 2 and MEC or ZA, .7)
	for i = -3, 3 do o:m(i * 2, -5.7, 20.2, .9, .6, .9, stan == 1 and (i + f) % 2 == 0 and ZA or stan == 2 and GR or KRE) end
	-- kotka: turban, zamknięte oczy, łapy przy kuli
	o:m(0, 1.4, 9, 6.6, 4.4, 4.4, TU) o:m(0, 1, 13, 6, 5, 4.6, PAP) for q = -1, 1, 2 do o:m(q * 2.2, 1, 17.4, 1.6, 1.4, 1.4, PAP) o:m(q * 1.4, -1.7, 15, 1.5, .4, stan == 1 and 1.2 or .5, stan == 1 and ZL or INK) o:m(q * 3, -1.4, 10.6 + (stan == 1 and (q > 0 and e or 1 - e) or 0), 2, 3, 1.6, PAP) o:m(q * 3.4, .6, 13.4, .9, .9, 1.4, ZL) end o:m(0, -1.8, 14.2, .9, .4, .6, WA) kr(o, 0, 1.2, 17, 5, 1.8, FI) o:m(0, -1.4, 17.4, 1.2, .6, 1.4, KAR)
	kr(o, 0, -2.4, 9.2, 3, .8, ZLC) kula(o, 0, -2.4, 9.8, 3.8, stan == 1 and (e == 0 and WA or TUJ) or stan == 2 and MEC or FIJ, stan == 2 and GR or FI) o:m(-.7, -4.2, 12, .8, .5, .8, PAP)
	o:m(5, -5.6, 5, 1.8, .6, 2.4, INK) o:m(5, -5.9, 5.8, .5, .4, 1.2, ZL) if stan == 1 then o:at(.1, -.62, .4, 0, 1, 20):m(0, 0, 0, 3.4, .4, 2, PAP) end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "JACK-IN-THE-BOX", dz = "g_pop", rys = function(e)
		local o = R.model(-18, 1.3) o:m(0, 0, 0, 11, 11, 10, FI) for q = -1, 1, 2 do o:m(q * 5.2, -5.2, 0, 1.4, 1.4, 10.4, ZL) o:m(q * 5.2, 5.2, 0, 1.4, 1.4, 10.4, ZL) end o:m(0, -5.6, 0, 11, .6, 1.4, ZL) gwiazda(o, 0, -5.8, 5.4, 2.6, ZA, .5) o:m(6, 0, 4, 2, 1.4, 1.4, ZLC) o:m(7, 0, 2, 1, 1, 3.4, ZLC) o:m(7.6, 0, 1.4, 2, 1.6, 1.6, KAR)
		if e == 0 then o:m(0, 0, 10, 12, 12, 1.6, KAR) o:m(0, 0, 11.4, 3, 3, .8, ZL)
		else o:at(0, .56, 1, 0, 1, -78):m(0, 5.4, 0, 12, 12, 1.4, KAR) for i = 0, 4 do kr(o, sin(i) * .8, 0, 9.6 + i * 1.8, 4.4 - i % 2, 1, MEJ) end local h = o:at(.06, 0, 1.9, 8, 1, 6, 10) h:m(0, 0, 0, 6, 5, 5, KRE) h:m(0, -2.8, 1.6, 1.6, 1.2, 1.6, KAR) for q = -1, 1, 2 do h:m(q * 1.6, -2.6, 3, 1, .5, 1.4, INK) h:m(q * 3.6, 0, 2, 2.4, 3, 3, TU) end h:m(0, -2.7, .6, 3.4, .5, .7, KAR) h:at(0, 0, .5, 0, 1, 0, 20):m(0, 0, 0, 3, 3, 3, FI) for i = 0, 5 do o:m(-6 + i * 2.4, -8 - i % 2 * 1.6, 0, 2, 2, .7, i % 2 == 0 and ZL or ZLC) end end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "GUMBALL MACHINE", dz = "puszka", rys = function(e)
		local o = R.model(16, 1.3) kr(o, 0, 0, 0, 9, 1.4, KARC) kr(o, 0, 0, 1.2, 4, 5, KAR) kr(o, 0, 0, 6, 9, 5, KAR) kr(o, 0, 0, 10.6, 10, 1, ZL) o:m(0, -4.8, 7, 3, .8, 3, ZL) o:m(0, -5.3, 7.8, .8, .6, 1.4, INK)
		if e == 0 then kr(o, 0, 0, 11.6, 11, 9, BL) for i = 0, 13 do local a = i * 1.3 o:m(cos(a) * 5, sin(a) * 5, 12 + i % 4 * 1.9, 2, 2, 1.8, ({ KAR, TU, ZA, WA, FI })[i % 5 + 1]) end kr(o, 0, 0, 20.4, 7, 1.4, KAR) kr(o, 0, 0, 21.8, 2.6, 1.4, ZL)
		else for i = 0, 5 do local a = i * pi / 3 o:at(cos(a) * .5, sin(a) * .5, 1.16, i * 60, 1, 14):m(0, 0, 0, 2.6, .6, 2 + i % 3 * 1.6, BL) end for i = 0, 15 do local a = i * 2.4 o:m(cos(a) * (4 + i % 4 * 2), sin(a) * (4 + i % 3 * 2) - 2, 0, 2, 2, 1.8, ({ KAR, TU, ZA, WA, FI })[i % 5 + 1]) end o:m(4, -8, 1, 2.4, 2.4, .8, ZL) o:m(-3, -9, .6, 2.2, 2.2, .8, ZL) o:at(.7, .5, 0, 30, 1, 0, 30):m(0, 0, 0, 7, 7, 1.4, KAR) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "POPCORN CART", dz = "drewno", rys = function(e)
		local o = R.model(-14, 1.3) for q = -1, 1, 2 do tar(o, q * 3.6, -4.6, 3, 5.6, .8, ZL) tar(o, q * 3.6, -5, 3, 2, .6, KAR) end o:m(0, 0, 3, 13, 8, 5, KAR) o:m(0, -4.2, 4, 11, .5, 1.2, ZL) o:m(-7.6, 0, 6.4, 3, 1.2, 1.2, DE)
		for _, x in { -5.6, 5.6 } do for _, y in { -3.4, 3.4 } do o:m(x, y, 8, .9, .9, 9, ZL) end end for i = -3, 3 do o:m(i * 2, 0, 17, 2, 9, 1.8, i % 2 == 0 and KRE or KAR) end o:m(0, 0, 18.8, 8, 5, 1.2, KAR)
		if e == 0 then o:m(0, 0, 8, 10, 6, 4, ZA) for i = 0, 8 do o:m(-4 + i % 5 * 2, -2 + i % 3 * 2, 11.4 + i % 2, 1.8, 1.8, 1.4, i % 2 == 0 and PAP or ZA) end else o:m(0, 0, 8, 10, 6, 1, INK) for i = 0, 17 do local a = i * 1.9 o:m(cos(a) * (3 + i % 5 * 1.6), -5 + sin(a) * (2 + i % 4), i % 6 == 0 and 9 or 0, 1.8, 1.8, 1.4, i % 3 == 0 and ZA or PAP) end o:m(3, -8, 0, 2.6, 2.6, .8, ZL) o:m(-4, -9, 0, 2.2, 2.2, .8, ZL) o:m(0, -10, 0, 2.6, 2.6, .8, ZLC) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "COSTUME TRUNK", dz = "karton", rys = function(e)
		local o = R.model(20, 1.3) o:m(0, 0, 0, 15, 9, 7, FIC) for _, x in { -5, 0, 5 } do o:m(x, 0, 0, 1.6, 9.4, 7.2, ZLC) end o:m(0, -4.7, 4.6, 3, .7, 2.4, ZL)
		if e == 0 then o:m(0, 0, 7, 15.6, 9.6, 2, FI) o:m(0, 0, 9, 14, 7, 1.4, FI) for _, x in { -5, 0, 5 } do o:m(x, 0, 7, 1.7, 9.8, 2.2, ZLC) end o:at(.5, -.46, .5, 0, 1, 10, 12):m(0, 0, 0, 3, .6, 3, KAR) for i = -1, 1 do gwiazda(o, i * 5, -4.9, 2.6, 1, ZA, .4) end
		else o:at(0, .4, .7, 0, 1, -72):m(0, 4.6, 0, 15.6, 9.6, 1.8, FI) o:m(0, 0, 6.4, 13, 7, .9, INK) for i, k in { KAR, TU, WA, ZL } do o:at(-.5 + i * .2, -.1, .6, i * 40, 1, 16 - i * 9, i * 12 - 30):m(0, 0, 0, 3.4, 1, 6 + i % 2 * 2, k) end o:m(-4, -.5, 7, 3, 3, 3, KRE) o:m(-4, -2.4, 8, 1.2, 1, 1.2, KAR) for i = 0, 3 do o:m(-5 + i * 3.2, -7.4 - i % 2, 0, 2.4, 2.4, .8, i % 2 == 0 and ZL or ZLC) end end
		return R.duszek(o, { prog = .5 })
	end },
}

-- ---------- znajdźki: po jednej na poziom ----------
local function podest(o, k, kc) kr(o, 0, 0, 0, 10, 1.4, kc) kr(o, 0, 0, 1.4, 8, 1, k) end
local function iskry(o, f) for i = 0, 2 do local e = f * pi / 2 + i * 2.1 o:m(cos(e) * 7, sin(e) * 7, 7 + sin(e * 2) * 3, 1, 1, 1.8, i == 0 and PAP or ZA) end end
C.RYBKA = { n = "GRAND PRIZE GOLDFISH", rys = function(f) -- złota rybka w woreczku, wygrana i zapomniana
	local o = R.model(45, 1.35) podest(o, KAR, KARC) local b = o:at(0, 0, .3 + f % 2 * .05) kr(b, 0, 0, 0, 7, 1.4, BL) kr(b, 0, 0, 1.2, 9, 6, BL) kr(b, 0, 0, 7, 6, 1.4, PAP) kr(b, 0, 0, 8.4, 3, 1.4, KAR) for q = -1, 1, 2 do b:at(q * .1, 0, .96, 0, 1, 0, q * 40):m(0, 0, 0, 2, 1.2, 3, BL) end
	local x = f % 4 < 2 and -.6 or .6 b:m(x, -4.4, 3, 3.6, .8, 2.4, ZL) b:m(x + (f % 4 < 2 and 2.4 or -2.4), -4.4, 2.8 + f % 2 * .4, 1.6, .7, 2.6, ZA) b:m(x - (f % 4 < 2 and 1 or -1), -4.8, 4, .7, .4, .8, INK) b:m(-2, -4.5, 6, .7, .5, .7, PAP) iskry(o, f) return R.duszek(o, { prog = .5 })
end }
C.KONICZ = { n = "THE LAST FOUR-LEAF CLOVER", rys = function(f)
	local o = R.model(45, 1.35) podest(o, SU, SUC) local b = o:at(0, 0, .3 + f % 2 * .05, f * 14 - 20) b:m(0, 0, 0, 1, 1, 5, SUC) b:m(.8, 0, 1.4, 1.8, .8, .8, SUC) for i = 0, 3 do local a = (i + .5) * pi / 2 local l = b:at(cos(a) * .3, 0, .82 + sin(a) * .3, 0, 1, 0, 90 - math.deg(a)) for q = -1, 1, 2 do l:m(q * 1.2, 0, 0, 2.6, 1.8, 3, SU) end l:m(0, 0, -1.6, 3.4, 1.8, 3, SU) l:m(0, -1, -1.4, .6, .4, 3.4, TUJ) end b:m(0, -.6, 7.6, 1.4, 1.4, 1.4, ZL) iskry(o, f) return R.duszek(o, { prog = .5 })
end }
C.NOS = { n = "THE ORIGINAL RED NOSE", rys = function(f)
	local o = R.model(45, 1.35) podest(o, FI, FIC) for i = 0, 2 do o:m((i - 1) * 3, 0, 2.4, 2.8, 5 - abs(i - 1), 1.6, WA) end local e = f % 2 kr(o, 0, 0, 3.8, 7 + e, 2, KARC) kr(o, 0, 0, 5.4, 9 + e, 4 - e * .5, KAR) kr(o, 0, 0, 9.2 - e * .5, 7, 1.6, KAR) o:m(-2.4, -3.6, 8, 2, 1.2, 2, PAP) o:m(-.4, -4.4, 9, .9, .7, .9, KARJ) iskry(o, f) return R.duszek(o, { prog = .5 })
end }

-- ---------- koty z zadaniami ----------
local function st(k) return function() return require(script.Parent.Kampania).st[k] and 1 or 0 end end
-- aleja budek: naganiacz, któremu uciekł głos razem z megafonem
local function megafon(f)
	local o = R.model(30, 1.5) kr(o, 0, 1, 0, 13, .5, PAL.i4ziec) local b = o:at(0, 0, .5, 0, 1, 74 + f % 2 * 4) for i = 0, 5 do kr(b, 0, 0, i * 2, 4 + i * 1.4, 2.1, i % 2 == 0 and KAR or KRE) end kr(b, 0, 0, 12, 13, 1.2, ZL) kr(b, 0, 0, 13.2, 9, .3, INK) kr(b, 0, 0, -1.6, 3, 1.8, GR) b:m(0, 3.4, 2, 1.4, 4, 1.4, GR)
	for i = 0, 2 do o:at(0, -1.2 - i * .3, .5 + (f + i) % 3 * .12, 0):m((i - 1) * 4, 0, 0, 1, .6, 2, ZA) end return R.duszek(o, { prog = .5 })
end
C.P1 = {
	MOWA = { kot = "i4nagan", n = "BARKER BISCUIT",
		nowe = "psst! step right up!\nI must whisper. Someone\nstole my MEGAPHONE.", ma = "It is red, white\nand very, very LOUD.\nIt fell off the boards.", gotowe = "STEP RIGHT UP, FOLKS!\nEVERY CAT A WINNER!\nHERE! YOU WON A HAT!", koniec = "THREE BALLS, ONE COIN!\nNO, THE DUCKS\nDO NOT BITE!",
		ile = st("i4p1mega"), trzeba = 1, zl = 7400, exp = 6600, rzecz = { k = "i4p1mega", tab = "BISCUIT'S MEGAPHONE", n = "MEGAPHONE FOUND", m = megafon }, nag = "helms", jak = 4 },
	RADAK = "The megaphone rolled off the boardwalk, somewhere between the stalls.",
	KOT = { "i4nagan", function(fut) return { fut = fut("bury"), stroj = { t = KAR, n = FIC, b = GR, szal = ZL },
		tulow = function(b) for i = -1, 1 do b:m(i * 2.4, -2.9, .2, 1.1, .5, 6.4, KRE) end b:m(0, -3.2, 5, 3.4, .7, 1.6, TU) for q = -1, 1, 2 do b:m(q * 2, -3.3, 4.8, 1.4, .6, 2, TU) end local t = b:at(-.62, -.3, .3, 0, 1, -30) for i = 0, 5 do t:m(sin(i) * .6, -i * .2, -i * 1.6, 2, .5, 1.5, i % 2 == 0 and ZA or ZL) end end, -- wstęga biletów
		glowa = function(h) kr(h, 0, .2, 9.6, 14, 1, KRE) kr(h, 0, .2, 10.6, 9.6, 3, KRE) kr(h, 0, .2, 10.8, 10, 1.4, KAR) h:m(5.4, -4.4, 10.8, 2.6, .6, 1.8, ZA) for q = -1, 1, 2 do h:m(q * 2.4, -6.5, 2.6, 3, .7, 1, INK) h:m(q * 4.4, -6.4, 3.4, 1, .7, 1.2, INK) end end, -- słomkowy kapelusz i wąsik
	} end },
}
-- pechowa aleja: kot w bandażach, na którego wszystko spada
local function skarpeta(f)
	local o = R.model(35, 1.5) kr(o, 0, 1, 0, 14, .5, PAL.i4ziec) local b = o:at(0, 0, .06, 0, 1, 0, f % 2 * 3 - 2) b:m(0, 0, 0, 4.4, 9, 4, SU) b:m(0, -3.6, 0, 4.6, 3, 4.2, KAR) b:m(0, 3, 3, 4.4, 4.4, 8, SU) for i = 0, 2 do b:m(0, 3, 4 + i * 2.6, 4.7, 4.7, 1.2, i % 2 == 0 and KRE or ZL) end b:m(0, 3, 10.6, 5, 5, 1.4, KAR) b:m(2.4, 3, 6, .4, 2, 2, PAP) b:m(2.4, -.4, 1.4, .4, 1.6, 1.6, KAR)
	for i = 0, 2 do local a = i * 2.1 + f * .5 o:m(cos(a) * 7, sin(a) * 6, 6 + i * 2 + f % 2, .9, .9, 1.8, SU) end return R.duszek(o, { prog = .5 })
end
C.P2 = {
	MOWA = { kot = "i4gracz", n = "UNLUCKY LOU",
		nowe = "Black cat, ladder,\nmirror. All before lunch!\nAnd my LUCKY SOCK is gone!", ma = "Green, stripy, smells\nlike luck. It lies\naway from the path.", gotowe = "My sock! I feel LUCKY!\nTake this. Quick, before\nsomething falls on me.", koniec = "Everything is fine now.\nWait. Is that...\na PIANO?",
		ile = st("i4p2skar"), trzeba = 1, zl = 7700, exp = 6900, rzecz = { k = "i4p2skar", tab = "LUCKY SOCK", n = "LUCKY SOCK FOUND", m = skarpeta }, nag = "reces", jak = 4 },
	RADAK = "The sock ran off the path. Follow the smell of luck.",
	KOT = { "i4gracz", function(fut) return { fut = fut("popiel"), stroj = { t = DE, n = DEC, b = DEC, szal = KRE },
		tulow = function(b) kr(b, 0, 0, -.6, 9.6, 5, KRE) for i = 0, 3 do kr(b, 0, 0, -.2 + i * 1.3, 10, .5, i % 2 == 0 and PAP or MEC) end b:at(-.3, -.52, .3, 0, 1, 0, 20):m(0, 0, 0, 3.4, .8, 1.3, DEJ) b:at(-.3, -.52, .3, 0, 1, 0, 110):m(.6, 0, -1.6, 3.4, .8, 1.3, DEJ) end, -- cały w bandażach i plastrach
		glowa = function(h) for i, k in { KRE, PAP, KRE } do h:m(0, .2, 5.8 + i * 1.3, 11.4 - i * .3, 10 - i * .4, 1.3, k) end h:at(.42, -.5, 1, 0, 1, 0, 24):m(0, 0, 0, 2.6, .8, 1, PAP) h:at(-.36, -.62, .2, 0, 1, 0, 40):m(0, 0, 0, 2.8, .6, 1.1, DEJ) h:at(-.36, -.62, .2, 0, 1, 0, 130):m(.4, 0, -1.4, 2.8, .6, 1.1, DEJ) h:at(.2, .1, 1.06, 30, 1, 18):m(0, 0, 0, 5.4, 4, 1.6, KAR) h:at(.2, .1, 1.06, 30, 1, 18):m(0, 0, 1.6, 2.2, 2.6, 2.6, KARC) end, -- bandaż na głowie, a na nim doniczka, która właśnie spadła
	} end },
}
-- wielki namiot: mim, który zgubił niewidzialne pudełko
local function pudlo(f)
	local o = R.model(35, 1.5) kr(o, 0, 0, 0, 15, .5, PAL.i4ziec) local k = f % 4 == 0 and PAP or WAJ for _, x in { -5, 5 } do for _, y in { -5, 5 } do for i = 0, 3 do o:m(x, y, .6 + i * 3, .7, .7, 1.7, k) end end end for _, z in { .6, 11 } do for i = -1, 1 do for q = -1, 1, 2 do o:m(i * 3.2, q * 5, z, 1.7, .7, .7, k) o:m(q * 5, i * 3.2, z, .7, 1.7, .7, k) end end end
	o:m(5.4, -5.6, 6, 3.4, .4, 2.4, ZL) o:m(5.4, -5.9, 6.8, 2.2, .3, .6, INK) if f % 4 == 1 then o:m(0, 0, 5, 1, 1, 3, PAP) o:m(0, 0, 6, 3, 1, 1, PAP) end return R.duszek(o, { prog = .4 })
end
C.P3 = {
	MOWA = { kot = "i4mim", n = "MIME-OW",
		nowe = "...!\n...?!\nFine. I CAN talk.", ma = "I lost my INVISIBLE BOX.\nYou can't miss it.\nWell. You can.", gotowe = "...!!!\n(he hugs the air)\nTake this. It is visible.", koniec = "...\n(he is stuck\nin the box again)",
		ile = st("i4box"), trzeba = 1, zl = 8100, exp = 7200, rzecz = { k = "i4box", tab = "INVISIBLE BOX", n = "BOX FOUND. PROBABLY", m = pudlo }, nag = "butys", jak = 4 },
	RADAK = "Look for an empty spot on the ground. No, the other empty spot.",
	KOT = { "i4mim", function(fut) return { fut = fut("bialy"), stroj = { t = PAP, n = GR, b = GR, szal = KAR },
		tulow = function(b) for i = 0, 2 do b:m(0, 0, .8 + i * 2.1, 8, 5.8, 1, GR) end for q = -1, 1, 2 do b:m(q * 2.6, -3.1, 0, 1, .5, 6.8, GRJ) b:m(q * 5.2, -2.6, 3.6, 2.4, 1.2, 2.8, PAP) end end, -- paski, szelki i dłonie na niewidzialnej ścianie
		glowa = function(h) kr(h, 0, .4, 9.4, 11, 1.6, GR) kr(h, 0, .4, 10.8, 8, 1.4, GR) h:m(0, .4, 12, 1, 1, 1.6, GR) for q = -1, 1, 2 do h:m(q * 3, -6.3, 5.8, .8, .5, 1.4, INK) h:m(q * 3, -6.3, .8, .8, .5, 1.4, INK) h:m(q * 4.4, -6.2, 1.2, 1.6, .5, 1.4, WA) end end,
	} end },
}
return C
