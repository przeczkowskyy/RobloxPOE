--!native
--!optimize 2
-- Piekło 4: jak wyglądają potwory wesołego miasteczka (0,1 klocka, przód patrzy na -y). Zachowania są w Pie4.luau, potwór drugiego poziomu w Pie4p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Na = require(script.Parent.Pie4n)
local M = { POC = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, kr, tar, kula, oko, gwiazda = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.oko, Na.gwiazda
local KAR, KARC, KARJ, KRE, KREC = PAL.i4kar, PAL.i4karc, PAL.i4karj, PAL.i4kre, PAL.i4krec
local TU, TUC, TUJ, ZL, ZLC, ZA = PAL.i4tur, PAL.i4turc, PAL.i4turj, PAL.i4zlo, PAL.i4zloc, PAL.i4zar
local WA, WAJ, WAB, FI, FIC, FIJ = PAL.i4wat, PAL.i4watj, PAL.i4watb, PAL.i4fio, PAL.i4fioc, PAL.i4fioj
local GR, GRJ, ME, MEC, MEJ, SKI, SKC = PAL.i4gra, PAL.i4graj, PAL.i4met, PAL.i4metc, PAL.i4metj, PAL.i4ski, PAL.i4skic

-- głowa pajacyka: kryza, czapka z dwoma dzwonkami, rogi i uśmiech od ucha do ucha. me = 0 wesoły, 1 wrzeszczy, 2 nieprzytomny
local function pajac(h, me, f)
	for i = 0, 7 do local a = i * pi / 4 h:m(cos(a) * 4, sin(a) * 3.4, -1.6, 2.6, 2.6, 1.5, i % 2 == 0 and KAR or KRE) end
	h:m(0, 0, 0, 7.6, 6, 6, KRE) h:m(0, 0, 1, 8.4, 5.4, 4, KRE) for q = -1, 1, 2 do h:m(q * 4.6, .4, 2.2, 1.8, 3, 2.8, TU) h:m(q * 5.2, .4, 3.4, 1.4, 2, 1.8, TUJ) end
	for q = -1, 1, 2 do
		if me == 2 then h:at(q * .19, -.32, .36, 0, 1, 0, 45):m(0, 0, -1.1, .6, .4, 2.2, INK) h:at(q * .19, -.32, .36, 0, 1, 0, -45):m(0, 0, -1.1, .6, .4, 2.2, INK) else h:m(q * 1.9, -2.8, 2, 1.8, .6, 3.2, q > 0 and TU or FI) oko(h, q * 1.9, -3.1, 2.6, 1.5, 1.8, ZA) end
		h:at(q * .2, .1, .6, 0, 1, 0, q * 14):m(0, 0, 0, 1.4, 1.4, 2.2, KARC)
	end
	h:m(0, -3.4, 1.6, 1.8, 1.4, 1.8, KAR)
	if me == 1 then h:m(0, -3, -.6, 5.6, .7, 2.2, INK) h:m(0, -3.3, -.4, 3, .5, 1.2, KAR) for i = -2, 2 do h:m(i * 1.1, -3.4, 1.1, .8, .5, .7, PAP) end
	elseif me == 2 then h:m(0, -3.1, .4, 3.6, .5, .8, INK) h:m(.8, -3.6, -2.2, 1.8, .7, 3, KAR)
	else h:m(0, -3.1, .2, 5, .6, 1.3, INK) for q = -1, 1, 2 do h:m(q * 2.7, -3.1, 1, .8, .6, 1.3, INK) end for i = -2, 2 do h:m(i, -3.4, .7, .7, .4, .7, PAP) end end
	-- czapka błazna: dwa rogi opadają na boki
	h:m(0, .3, 5.6, 7.8, 6, 1.6, FI) h:m(0, .3, 7, 5, 4.4, 1.4, KAR)
	for q = -1, 1, 2 do local u = h:at(q * .16, .03, .72, 0, 1, 0, q * (44 + sin(f * 1.6 + q) * 8)) u:m(0, 0, 0, 3, 3, 3, q > 0 and KAR or FI) u = u:at(0, 0, .28, 0, 1, 0, q * 44) u:m(0, 0, 0, 2.2, 2.2, 2.6, q > 0 and KAR or FI) kr(u, 0, 0, 2.4, 1.9, 1.7, ZL) end
end
-- pajacyk z pudełka. an: stoi 4, idzie 8 (pudełko skacze), kuli 2 (schowany, wieko podskakuje), bije 4 (sprężyna wystrzela), zwisa 2 (głowa leży i się kręci)
function M.klaun(rot, an, f)
	local o = R.model(rot, 1.55)
	local z, prze, sq = 0, 0, 1
	if an == "idzie" then local a = f / 8 * 2 * pi z = max(0, sin(a)) * 3.4 prze = cos(a) * -9 elseif an == "kuli" then prze = f == 0 and 4 or -4 end
	local b = o:at(0, 0, z * .1, 0, 1, prze, an == "kuli" and (f * 6 - 3) or 0)
	b:m(0, 0, 0, 9.4, 9.4, 7.4, KAR) for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 4.4, p * 4.4, -.1, 1.6, 1.6, 7.8, ZL) end end b:m(0, 0, 6.6, 10.2, 10.2, 1, ZLC) b:m(0, 0, -.1, 10, 10, 1, ZLC)
	gwiazda(b, 0, -4.8, 4, 2.5, KRE) for q = -1, 1, 2 do gwiazda(b:at(q * .48, 0, 0, q * 90), 0, 0, 4, 2.3, KRE) end
	b:m(5.2, 1.4, 3.4, 1.4, 1, 1, ME) b:at(.6, .14, .38, 0, 1, f * 45):m(0, 0, 0, 1, 1, 3, ME) -- korbka
	local w = b:at(0, .48, .76, 0, 1, an == "kuli" and -(8 + f * 12) or -104) w:m(0, -4.8, 0, 9.8, 9.8, 1.3, KARC) w:m(0, -4.8, 1.2, 6.4, 6.4, .5, ZL)
	if an == "kuli" then for q = -1, 1, 2 do b:m(q * 2, -3.6, 7.2, 2, 1.6, 1.5 + f * .6, ZA) b:m(q * 2, -4.5, 7.4, .9, .4, 1.1, INK) end return R.duszek(o, { prog = .5 }) end
	b:m(0, 0, 7.4, 7.8, 7.8, .3, INK)
	if an == "bije" or an == "zwisa" then
		-- sprężyna leci do przodu łukiem; na końcu głowa
		local e = an == "bije" and ({ 1, 2.9, 3.4, 2.6 })[f + 1] or 1.15 local h1 = an == "bije" and .42 or -.52 local n = 9
		for i = 0, n do local u = i / n local y, zz = -e * u, .78 + sin(u * pi) * (an == "zwisa" and .5 or .5) + h1 * u kr(b, sin(i * 2) * .3, y * 10, zz * 10, i % 2 == 0 and 3.6 or 2.8, 1.3, i % 2 == 0 and MEJ or MEC) end
		pajac(b:at(0, -e - .2, .78 + h1 - .1, 0, 1, an == "zwisa" and 62 or 12, an == "zwisa" and f * 10 - 5 or 0), an == "zwisa" and 2 or 1, f)
	else
		local a = sin((f + .5) * (an == "stoi" and pi / 2 or pi / 4)) for i = 0, 3 do kr(b, a * i * .3, 0, 7.4 + i * 1.5, i % 2 == 0 and 4.4 or 3.6, 1.5, i % 2 == 0 and MEJ or MEC) end
		pajac(b:at(a * .12, 0, 1.42 + (an == "idzie" and -prze * .008 or 0), 0, 1, 4, a * 9), 0, f)
	end
	return R.duszek(o, { prog = .5 })
end
-- balonowy idol. an: leci 8, dmucha 4 (rośnie), flak 4 (sflaczały, lata jak wariat)
function M.balon(rot, an, f)
	local o = R.model(rot, 1.5)
	local a = f / 8 * 2 * pi local k, prze, z = 1, sin(a) * 4, 4.6 + sin(a) * .8
	if an == "dmucha" then k = 1 + f * .09 prze = -10 + f * 4 z = 4.6 elseif an == "flak" then k = .56 prze = f * 90 z = 6 end
	local b = o:at(0, 0, z * .1, 0, 1, prze, cos(a) * 5)
	if an ~= "flak" then for i = 0, 4 do b:m(sin(i * 1.4 + a) * .7, 0, -4.4 + i * .9, .6, .6, 1, KRE) end end
	kr(b, 0, 0, -.6, 3, 1.2, KARC) b:m(0, 0, .5, 2.2, 2.2, 1, KAR)
	local h = b:at(0, 0, .12, 0, k)
	kula(h, 0, 0, 0, 11, KAR, KARC) h:m(-3.6, -3.6, 7.4, 1.6, 1.2, 2.2, KARJ) h:m(-2.4, -4.2, 9, 1.4, .8, .9, PAP)
	-- rogi z długich baloników
	for q = -1, 1, 2 do local u = h:at(q * .26, 0, .98, 0, 1, 0, q * 26) kr(u, 0, 0, 0, 2.2, 2.4, FI) local v = u:at(0, 0, .24, 0, 1, 0, q * -40) kr(v, 0, 0, 0, 1.7, 2.2, FIJ) end
	-- gwiazdorskie okulary i grzywa
	for q = -1, 1, 2 do gwiazda(h, q * 2.4, -5.4, 6.4, 2.3, ZL, .8) h:m(q * 2.4, -5.9, 5.8, 1.9, .5, 1.5, INK) h:m(q * 2.4 - .4, -6.2, 6.6, .6, .3, .5, PAP) end h:m(0, -5.5, 6.4, 1.4, .6, .7, ZLC)
	h:m(0, -1.4, 10, 5.6, 6, 1.8, GR) h:m(.6, -3.6, 10.6, 5, 3.4, 2.4, GR) h:m(1.2, -4.6, 11.6, 3.6, 2.4, 1.9, GRJ)
	if an == "dmucha" then h:m(0, -5.6, 2.4, 2.2, 1.6, 2, INK) kr(h, 0, -7.4 - f * .8, 2.2 - f * .3, 2 + f * 1.1, 2 + f * .9, ({ TU, TU, ZL, ZL })[f + 1]) else h:m(0, -5.5, 2.6, 3.8, .6, 1.4, INK) h:m(0, -5.8, 3.3, 3, .4, .6, PAP) end
	-- rączki z baloników, w prawej mikrofon
	if an ~= "flak" then for q = -1, 1, 2 do
		local u = h:at(q * .54, -.06, .5, 0, 1, q < 0 and (an == "dmucha" and -30 or -62 + sin(a) * 14) or sin(a) * 18, q * -46) kr(u, 0, 0, -2.6, 1.8, 2.8, WA) local v = u:at(0, 0, -.26, 0, 1, -40) kr(v, 0, 0, -2.2, 1.7, 2.4, WAJ)
		if q < 0 and an ~= "dmucha" then v:m(0, -.4, -3, 1, 1, 3, MEC) kr(v, 0, -.4, -4.6, 2.2, 2, MEJ) end
	end end
	if an == "flak" then for i = 1, 3 do o:m(sin(f * 2 + i) * 2, 4 + i * 2.6, 5 + cos(f + i) * 2, 1.8 - i * .3, 1.8, 1.4, PAP) end end
	return R.duszek(o, { prog = .5 })
end
-- mały balonik z pyskiem: 0-7 kołysze się, goni
function M.POC.i4balonik(f)
	local o = R.model(45, 1.35) local a = sin(f / 8 * 2 * pi) local b = o:at(0, 0, .5 + a * .06, 0, 1, 0, a * 8)
	for i = 0, 3 do b:m(sin(i * 1.5 + f * .8) * .5, 0, -3.6 + i * .9, .5, .5, 1, KRE) end kr(b, 0, 0, -.6, 2, 1, TUC) kula(b, 0, 0, 0, 7, TU, TUC) b:m(-2, -2.6, 4.8, 1.3, .8, 1.5, PAP)
	for q = -1, 1, 2 do oko(b, q * 1.4, -3.4, 3, 1.5, 1.7, ZA) b:at(q * .14, -.37, .48, 0, 1, 0, q * -20):m(0, 0, 0, 2, .4, .6, INK) b:m(q * 1.8, 0, 6.8, 1.2, 1.2, 1.7, KAR) end b:m(0, -3.5, 1.4, 2.6, .4, .9, INK) b:m(-.7, -3.7, 1.8, .5, .3, .6, PAP) b:m(.7, -3.7, 1.8, .5, .3, .6, PAP)
	return R.duszek(o, { prog = .4 })
end
-- diabeł na szczudłach. an: stoi 4, idzie 8, tup 4 (noga * 2 + faza), pada 3, lezy 2
function M.noga(rot, an, f)
	local o = R.model(rot, 1.3)
	local s, bob, prze = 0, 0, 0 local up, ktora = 0, 1
	if an == "stoi" then s = ({ .1, .2, .1, 0 })[f + 1] bob = ({ 0, .3, .5, .3 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(cos(f / 8 * 2 * pi)) * 1.2 prze = 6 elseif an == "tup" then ktora = f > 1 and 1 or -1 up = f % 2 == 0 and 7 or 0 prze = f % 2 == 0 and -6 or 10 elseif an == "pada" then prze = ({ 22, 48, 74 })[f + 1] else prze = 86 end
	local g = o:at(0, 0, an == "lezy" and .3 or 0, 0, 1, prze) local H = 2.2
	for q = -1, 1, 2 do
		local wy = an == "tup" and q == ktora and up or an == "idzie" and max(0, s * q) * 2.4 or 0
		local l = g:at(q * .24, 0, H + bob * .1, 0, 1, an == "lezy" and (f == 0 and q * 16 or q * -16) or an == "tup" and q == ktora and -up * 4 or s * q * 22)
		for i = 0, 6 do l:m(0, 0, -(i + 1) * 3 + wy, 2.1 - i * .08, 2.1 - i * .08, 3.1, i % 2 == 0 and KAR or KRE) end l:m(0, -.3, -22 + wy, 2.8, 3.4, 1.2, ZLC) l:m(0, 0, -9.4 + wy, 3, 3, 1, ZL)
	end
	local b = g:at(0, 0, H + bob * .1, 0, 1, an == "lezy" and -6 or 0, s * 4)
	b:m(0, 0, -.6, 6, 4.4, 2, KAR) b:m(0, 0, 1, 6.6, 4.8, 5.6, FI) b:m(0, -2.3, 1.2, 2.6, .5, 4.8, KRE) b:m(0, 1.8, -2.6, 5.4, 1.4, 4, FIC) b:m(0, -2.6, 4.6, 3.2, .7, 1.4, KAR) b:m(0, -2.8, 4.9, 1, .6, .9, ZL) for i = 0, 1 do b:m(0, -2.6, 1.6 + i * 1.4, .7, .4, .7, ZL) end
	local h = b:at(0, -.06, .7, 0, 1, an == "lezy" and -34 or 0, an == "stoi" and s * 20 or 0)
	h:m(0, 0, 0, 6, 5, 5.4, SKI) h:m(0, 0, .8, 6.8, 4.4, 3.4, SKI) h:m(0, -2.6, -.9, 1.8, 1, 2, INK) h:m(0, -2.9, 1.4, 1.2, 1.6, 1.4, SKC)
	for q = -1, 1, 2 do if an == "lezy" then h:m(q * 1.6, -2.6, 2.6, 1.6, .5, .6, INK) else oko(h, q * 1.6, -2.5, 2.2, 1.5, 1.8, ZA) h:at(q * .16, -.28, .42, 0, 1, 0, q * (an == "tup" and -24 or 10)):m(0, 0, 0, 2.2, .4, .6, INK) end h:m(q * 3.8, .4, 2, 1.4, 1, 1.6, SKC) h:m(q * 1.4, -2.9, .7, 2.2, .6, .7, INK) h:m(q * 2.6, -2.9, 1.1, .7, .6, .8, INK) end
	h:m(1.6, -2.95, 1.9, 2.5, .3, .4, ZL) h:m(2.8, -2.95, 1.9, .4, .3, 2.6, ZL) h:m(.4, -2.95, 1.9, .4, .3, 2.6, ZL) h:m(1.6, -2.95, 4.3, 2.5, .3, .4, ZL)
	-- cylinder; gdy diabeł leży, cylinder toczy się obok
	local c = an == "lezy" and o:at(.5, -4.6, .3, 20, 1, 80) or h:at(0, .02, .56, 0, 1, -8, 6) kr(c, 0, 0, 0, 7.8, .9, GR) kr(c, 0, 0, .8, 5.6, 5.4, GR) kr(c, 0, 0, 1, 5.9, 1.4, KAR) kr(c, 0, 0, 6, 6.4, .8, GRJ) for q = -1, 1, 2 do if an ~= "lezy" then h:at(q * .27, 0, .5, 0, 1, 0, q * 30):m(0, 0, 0, 1.3, 1.3, 2.8, KREC) end end
	for q = -1, 1, 2 do local u = b:at(q * .38, 0, .6, 0, 1, an == "lezy" and -150 or an == "pada" and -120 or s * q * -26 - 8, q * (an == "tup" and -62 or an == "pada" and -40 or -24)) u:m(0, 0, -4, 1.8, 1.8, 4.4, FI) u:m(0, 0, -5.4, 2, 2, 1.6, KRE) if q < 0 and an ~= "lezy" and an ~= "pada" then u:m(0, -.4, -12, .9, .9, 9, GR) u:m(0, -.4, -3.4, 1.6, 1.6, 1.2, ZL) end end
	return R.duszek(o, { prog = .5 })
end
-- wózek z prażoną kukurydzą. an: stoi 4, idzie 8, strzela 3, para 4 (klapa podskakuje, gorąco)
function M.popc(rot, an, f)
	local o = R.model(rot, 1.9)
	local s = an == "idzie" and f / 8 * pi / 2 or 0 local prze, drz = 0, 0
	if an == "stoi" then drz = ({ 0, .1, .2, .1 })[f + 1] elseif an == "idzie" then prze = sin(f / 8 * 4 * pi) * 2 elseif an == "strzela" then prze = ({ 8, -14, -5 })[f + 1] else drz = f % 2 * .5 end
	-- koła ze szprychami
	for q = -1, 1, 2 do local k = o:at(q * .56, .1, .34) for i = 0, 7 do local a = i * pi / 4 + s k:m(0, cos(a) * 3, sin(a) * 3 - .8, 1.2, 1.8, 1.7, i % 2 == 0 and ZL or ZLC) end k:at(0, 0, 0, 0, 1, s * 57):m(0, 0, -2.6, .8, .8, 5.2, KRE) k:at(0, 0, 0, 0, 1, s * 57 + 90):m(0, 0, -2.6, .8, .8, 5.2, KRE) k:m(0, 0, -.8, 1.5, 1.6, 1.6, KAR) end
	local b = o:at(0, 0, .3 + drz * .1, 0, 1, prze)
	b:m(0, 0, 0, 9.4, 8, 4.4, KAR) for i = -2, 2, 2 do b:m(i * 1.9, -4.1, .3, 1.7, .4, 3.8, KRE) end b:m(0, 0, 4.2, 10.2, 8.8, .9, ZL)
	-- paszcza to szufladka na dole
	local ot = an == "strzela" and f == 1 and 2.6 or an == "para" and 1 or .8 b:m(0, -4.3, 1, 6.6, .6, ot + .8, INK) for i = -2, 2 do b:m(i * 1.35, -4.6, ot + 1.2, .9, .5, .9, PAP) end b:m(0, -5, .4, 6.8, 1.6, .9, ZLC)
	-- gablota z prażonymi ziarnami i para oczu w środku
	for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 4.3, p * 3.6, 5, .9, .9, 6.4, ZL) end end
	for i = 0, 10 do local a, c = (i * 37 % 11 - 5) * .72, (i * 53 % 9 - 4) * .74 b:m(a, c, 5 + (an == "para" and (i + f) % 3 or i % 3 * .7), 2.8, 2.6, 2.2 + i % 3 * .5, i % 3 == 0 and ZA or KRE) end b:m(0, .4, 5, 7.4, 6, 2.6, KRE)
	for q = -1, 1, 2 do oko(b, q * 1.9, -3.8, 7.4, 2.2, 2.6, an == "para" and KARJ or PAP) b:at(q * .19, -.41, .98, 0, 1, 0, q * (an == "para" and 14 or -20)):m(0, 0, 0, 2.8, .5, .9, INK) end
	-- daszek w pasy z chorągiewką
	local d = b:at(0, 0, 1.12, 0, 1, an == "para" and -8 - f % 2 * 10 or 0) for i = -2, 2 do d:m(i * 2.3, 0, .2, 2.35, 10.2, 1.3, i % 2 == 0 and KAR or KRE) d:m(i * 2.3, -5.1, -.8, 2.35, .7, 1.7, i % 2 == 0 and KAR or KRE) end d:m(0, 0, 1.4, 7.6, 7, 1.2, KAR) d:m(0, 0, 2.6, 4, 3.8, 1, KRE) for q = -1, 1, 2 do d:at(q * .32, -.1, .24, 0, 1, 0, q * 24):m(0, 0, 0, 1.8, 1.8, 3, KARC) end
	d:m(0, 0, 3.4, .6, .6, 2.6, ZLC) d:m(1.2, 0, 4.6, 2.2, .4, 1.4, TU)
	b:m(0, 5.4, 3.6, 7.6, 1, 1, MEC) for q = -1, 1, 2 do b:m(q * 3.6, 4.8, 3.6, .9, 2, 1, MEC) end
	if an == "strzela" and f > 0 then for i = 0, 4 do b:m((i % 3 - 1) * 2.4, -6 - i * 1.3 * f, 4 + i * .8, 1.6, 1.6, 1.4, i % 2 == 0 and KRE or ZA) end end
	if an == "para" then for i = 0, 4 do local e = (f + i * 1.6) % 4 o:m(sin(i * 2.1) * 5, cos(i * 2.1) * 4, 15 + e * 2, 2.6 - e * .4, 2.6 - e * .4, 2, i % 2 == 0 and PAP or KREC) end end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- ziarno w locie i na ziemi
function M.POC.i4ziarno(f) local o = R.model(45, 1.2) local b = o:at(0, 0, .3, 0, 1, f * 45, f * 30) b:m(0, 0, -1.6, 3.2, 3, 3, KRE) b:m(1.4, .4, -.6, 2, 2, 2, KRE) b:m(-1.2, -.8, 0, 2.2, 2, 2.2, PAP) b:m(.2, -1, 1, 1.6, 1.6, 1.4, ZA) b:m(0, .6, -2, 1.4, 1.4, 1, ZLC) return R.duszek(o, { prog = .4 }) end
-- gniazdo: automat z łapą. f = 0..3 łapa schodzi po pluszaka, z = 1 cały, 2 rozbity
function M.lapa(f, z)
	local o = R.model(45, 1.8)
	local b = o:at(0, 0, 0, 0, 1, 0, z == 2 and 4 or 0)
	b:m(0, 0, 0, 13, 10.6, 1.4, GR) b:m(0, 0, 1.2, 12, 9.6, 5.4, FI) b:m(0, 0, 6.4, 12.8, 10.4, 1, ZL) for i = -2, 2 do b:m(i * 2.4, -5, 1.8, 1.2, .4, 1.2, i % 2 == 0 and ZA or WA) end
	b:m(-2.6, -5.1, 3.4, 4.4, .8, 2.6, INK) b:m(-2.6, -5.4, 3.2, 4.8, .8, .7, ZLC) b:m(3, -5.8, 4.6, 4.4, 2.2, .8, GRJ) b:m(2, -6, 5.4, .8, .8, 1.8, MEJ) b:m(2, -6, 7, 1.6, 1.6, 1.4, KAR) b:m(4.2, -6, 5.4, 1.2, 1.2, .7, ZA)
	-- szklana szafa: pluszaki, łapa z trzema pazurami
	for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 5.6, p * 4.4, 7.4, 1, 1, 9.6, ZL) end end b:m(0, 4.4, 7.4, 11, .6, 9.6, z == 2 and GRJ or WAB)
	for i, q in { { -3.4, 1.4, KAR }, { 0, 2, TU }, { 3.2, 1, WA }, { -1.6, -1.8, ZL }, { 2, -2, FIJ }, { -4, -2.4, KRE } } do b:m(q[1], q[2], 7.4, 3, 2.8, 2.4, q[3]) b:m(q[1], q[2], 9.6, 2.4, 2, 1.4, q[3]) for s = -1, 1, 2 do b:m(q[1] + s * .8, q[2], 10.8, .8, .8, 1, q[3]) b:m(q[1] + s * .6, q[2] - 1.5, 8.4, .5, .3, .7, INK) end end
	local d = ({ 0, 1.6, 3.4, 1.4 })[f + 1] b:m(1, 0, 15.4 - d, .7, .7, 2 + d, MEC) kr(b, 1, 0, 14.4 - d, 2.6, 1.2, MEJ) for i = 0, 2 do local a = i * 2.1 + .5 b:at(.1 + cos(a) * .1, sin(a) * .1, 1.44 - d * .1, i * 120 + 30, 1, 0, f == 3 and 14 or 34):m(0, 0, -2.8, .7, .7, 3, ME) end if f == 3 then b:m(1, 0, 10, 2.4, 2.2, 2.6, TU) for s = -1, 1, 2 do b:m(1 + s * .8, 0, 12.4, .8, .8, 1, TU) end end
	if z == 2 then b:at(-.2, -.48, 1.2, 0, 1, 0, 38):m(0, 0, -4, .6, .4, 8, PAP) b:at(.1, -.48, 1.3, 0, 1, 0, -30):m(0, 0, -3, .5, .4, 6, PAP) end
	-- czoło z kocimi uszami i złymi oczami z żarówek
	b:m(0, 0, 16.8, 13, 10.6, 1.2, KAR) b:m(0, -1, 18, 11, 7, 3.8, KAR) for q = -1, 1, 2 do b:m(q * 4, -.6, 21.6, 3, 2.6, 2.2, KAR) b:m(q * 4, -.6, 23.6, 1.6, 1.8, 1.2, KAR) b:m(q * 2.6, -4.7, 18.8, 2.4, .5, 2, z == 2 and GRJ or ZA) b:m(q * 2.6, -5, 19 + (f > 1 and 0 or .7), 1, .4, 1.2, INK) b:at(q * .26, -.5, 2.1, 0, 1, 0, q * -18):m(0, 0, 0, 3.4, .5, .8, INK) end
	for i = 0, 5 do b:m(-5 + i * 2, -5.4, 17, .9, .6, .9, (i + f) % 2 == 0 and ZA or KRE) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- pluszak z automatu: guzikowe oko, krzywy szew i metka. an: idzie 8 (podskakuje), kuca 1, gryzie 2
function M.plusz(rot, an, f)
	local o = R.model(rot, 1.25)
	local a = f / 8 * 2 * pi local z, prze = 0, 4 if an == "idzie" then z = abs(sin(a)) * 2.4 prze = cos(a * 2) * 10 elseif an == "kuca" then z = -.4 prze = -14 else z = 2.4 prze = 30 end
	for q = -1, 1, 2 do o:m(q * 1.8, an == "gryzie" and 1.6 or -.6, max(0, z), 2.4, 3.2, 1.8, TUC) end
	local b = o:at(0, 0, (1.4 + z) * .1, 0, 1, prze) b:m(0, 0, 0, 6, 5, 4.6, TU) b:m(0, -2.4, .6, 3.6, .6, 3, TUJ) b:m(2.6, 1.6, 0, .5, 2.4, 2, PAP) b:m(0, 2.6, 1.4, 1.8, 1.8, 1.8, KRE)
	for i = 0, 2 do b:m(.4, -2.8, 1 + i * .9, 1.2, .3, .4, INK) end
	local h = b:at(0, -.05, .46, 0, 1, 0, sin(a) * 5) h:m(0, 0, 0, 7.4, 5.6, 5.4, TU) h:m(0, 0, .8, 8, 5, 3.6, TU) h:m(0, -2.9, .4, 3.4, .8, 2, KRE) h:m(0, -3.4, 1.7, 1.2, .6, .8, KAR)
	for q = -1, 1, 2 do local u = h:at(q * .22, 0, .5, 0, 1, an == "gryzie" and -50 or q > 0 and 0 or 12, q * (12 + sin(a) * 8)) u:m(0, 0, 0, 2, 1.6, 4.4, TU) u:m(0, -.7, .6, 1, .4, 3, WA) b:at(q * .3, -.06, .36, 0, 1, an == "gryzie" and -110 or -30, q * -20):m(0, 0, -2.6, 1.7, 1.7, 3, TU) end
	tar(h, -1.8, -3, 3.2, 2.4, .7, KAR) h:m(-1.8, -3.5, 3, .5, .3, .5, INK) oko(h, 1.8, -2.8, 2.4, 1.7, 1.8, ZA)
	if an == "gryzie" then h:m(0, -3.4, -.6, 3, .6, 1.4, INK) for i = -1, 1 do h:m(i, -3.7, .3, .7, .4, .6, PAP) end else h:m(0, -3.4, .8, 2.4, .5, .5, INK) end
	return R.duszek(o, { prog = .4 })
end
-- zły królik z kapelusza (trzeci poziom). an: stoi 4, idzie 8, rzuca 2, nurkuje 3 (wskakuje w kapelusz), wyskok 3, dyszy 2
function M.krolik(rot, an, f)
	local o = R.model(rot, 1.5)
	local a = f / 8 * 2 * pi local z, prze, kap = 0, 4, true
	if an == "stoi" then z = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then z = max(0, sin(a)) * 3 prze = cos(a) * 16 elseif an == "rzuca" then prze = f == 0 and -22 or 24 kap = f == 0
	elseif an == "nurkuje" then M.kapelusz_(o, 0) kap = false if f == 2 then return R.duszek(o, { prog = .5 }) end z = f == 0 and 9 or 3 prze = 180 elseif an == "wyskok" then M.kapelusz_(o, 0) kap = false z = ({ 3, 10, 7 })[f + 1] prze = f == 2 and 40 or 0 elseif an == "dyszy" then prze = 26 z = f * .3 kap = false end
	local b = o:at(0, 0, (an == "nurkuje" and z * .1 + .9) or (2 + z) * .1, 0, 1, prze)
	if an ~= "nurkuje" or f == 0 then for q = -1, 1, 2 do local u = b:at(q * .2, .04, .04, 0, 1, (an == "idzie" and sin(a) * 50 or an == "wyskok" and -40 or 0) - prze) u:m(0, -1.2, -2.2, 2.4, 5, 1.6, KRE) u:m(0, 0, -1, 2, 2.6, 2.2, KRE) end end
	b:m(0, 0, 0, 6, 5, 5.4, KRE) b:m(0, 0, 1.2, 6.8, 5.6, 4, GR) b:m(0, -2.7, 1.4, 2.2, .6, 3.6, KRE) b:m(0, -3, 4.2, 3, .8, 1.3, KAR) b:m(0, 2.8, 1, 2.6, 2.4, 2.6, PAP)
	local h = b:at(0, -.04, .54, 0, 1, an == "nurkuje" and -30 or 0, an == "stoi" and (f == 2 and 6 or 0) or 0)
	h:m(0, 0, 0, 7, 5.8, 5.4, KRE) h:m(0, 0, .8, 7.8, 5.2, 3.6, KRE) h:m(0, -3, .5, 3.8, .9, 2, PAP) h:m(0, -3.6, 2, 1.4, .6, .9, WA) for i = -1, 1, 2 do h:m(i * .55, -3.7, -.7, 1, .5, 1.8, PAP) h:m(i * 3.6, -2.6, 1.4, 2.4, .3, .3, INK) end
	for q = -1, 1, 2 do oko(h, q * 1.9, -2.9, 2.5, 1.9, 2, KAR, PAP) h:at(q * .19, -.32, .46, 0, 1, 0, q * -26):m(0, 0, 0, 2.6, .5, .9, INK)
		local u = h:at(q * .19, .02, .5, 0, 1, an == "rzuca" and f == 1 and 40 or an == "dyszy" and 50 or -8, q * (an == "dyszy" and 60 or 10 + (q > 0 and sin(a) * 6 or 0))) u:m(0, 0, 0, 2.2, 1.6, 5.4, KRE) u:m(0, -.7, .5, 1.1, .4, 4, WA) u:at(0, 0, .52, 0, 1, q > 0 and 46 or 8):m(0, 0, 0, 2, 1.5, 3, KRE) end
	if an == "dyszy" then h:m(.6, -3.7, -2, 1.6, .5, 2, KAR) end
	for q = -1, 1, 2 do local u = b:at(q * .34, -.02, .46, 0, 1, an == "rzuca" and q < 0 and (f == 0 and -170 or -70) or an == "wyskok" and -130 or an == "idzie" and sin(a) * 30 * q or -14, q * -20) u:m(0, 0, -3.6, 1.8, 1.8, 4, GR) u:m(0, 0, -4.8, 2.1, 2.1, 1.6, PAP) if q < 0 and an == "rzuca" and f == 0 then M.kapelusz_(u:at(0, 0, -.6, 0, .8, 180), 0) end end
	if kap and an ~= "rzuca" then M.kapelusz_(h:at(.02, .06, .5, 0, .8, -8, 10), 1) end
	return R.duszek(o, { prog = .5 })
end
function M.kapelusz_(c, dno) if dno == 1 then kr(c, 0, 0, 0, 10, 1, GR) kr(c, 0, 0, .9, 6.2, 5.4, GR) kr(c, 0, 0, 1.1, 6.5, 1.5, KAR) kr(c, 0, 0, 6.2, 7, .8, GRJ) else kr(c, 0, 0, 0, 7, 5.6, GR) kr(c, 0, 0, 3.6, 7.3, 1.4, KAR) kr(c, 0, 0, 5.4, 10.6, 1, GR) kr(c, 0, 0, 6.3, 6, .3, INK) end end
-- kapelusz na ziemi: 0-3 trzęsie się, 4-7 wiruje w locie
function M.POC.i4kapel(f) local o = R.model(45, 1.5) if f > 3 then M.kapelusz_(o:at(0, 0, .3, f * 45, 1, f * 90), 0) else M.kapelusz_(o:at(0, 0, 0, 0, 1, 0, (f % 2) * 8 - 4), 0) for i = 0, 2 do o:m(sin(i * 2 + f) * 3, cos(i * 2 + f) * 2, 8 + (i + f) % 3 * 1.6, 1.2, 1.2, 1.2, i % 2 == 0 and ZA or WA) end end return R.duszek(o, { prog = .5 }) end
return M
