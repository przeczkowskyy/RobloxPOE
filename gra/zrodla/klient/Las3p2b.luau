--!native
--!optimize 2
-- Boss drugiego poziomu starego lasu: WIDOW WEAVER, pajęczyca krawcowa z odwłokiem jak poduszka na igły. Zszywa ziemię, kroi ją nożycami, wyciąga kotkowi dywan spod łap i ślizga się po niciach rozpiętych między szpulami; rozbita szpula zrywa nić i krawcowa spada na plecy.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = require(script.Parent.Lasp)
local Bo = { T = {}, RU = {}, POC = {} }
local kr, reka = W.kr, W.reka
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local SK, SC, SU, SD = PAL.l3pcera, PAL.l3pcerac, PAL.mrokj, PAL.mrok -- cera, cień cery, suknia i jej cień
local PO, PC, ZL = PAL.l3ppod, PAL.l3ppodc, PAL.zloto -- malinowa poduszka na igły
local g = W.g

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function igla(o, z, k) o:m(0, 0, z, .9, .9, 7.5 * k, PAL.stalj) o:m(0, 0, z - 1.6 * k, .5, .5, 1.8 * k, PAL.stalj) o:m(0, 0, z + 7.3 * k, 1.5, .8, 2.2 * k, PAL.stalj) o:m(0, -.3, z + 7.8 * k, .6, .8, 1.2 * k, INK) o:m(-.3, -.5, z + 1, .3, .3, 6 * k, PAP) end
local function poza(an, f)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	-- z = wysokość tułowia, pr = pochylenie tułowia, od = odwłok w górę, us = kły i usta, oc = oczy (0 otwarte, 1 zmrużone, 2 krzyżyki, 3 wielkie, 4 uśmiech), ch = krok nóg (nil = stoi), wis = trzyma się nici
	local P = { z = 4.4 + s4 * .2, pr = 4, tu = 0, no = 0, od = 12, gt = -8, gb = 0, us = .2, oc = 0, r = { 46, 20, 50 }, l = { 34, 26, 70 }, ig = 0 }
	if an == "stoi" then P.gb = s4 * 5 P.r = { 46 + s4 * 5, 20, 50 }
	elseif an == "idzie" then P.ch = f / 8 P.no = sin(f / 8 * 2 * pi) * 4 P.pr = 12 P.gt = -14 P.od = 12 + s4 * 3
	elseif an == "scieg" then -- 0 igła w górze, 1 wbita w ziemię
		if f == 0 then P.r = { 160, 10, 10 } P.pr = -8 P.ig = 150 P.us = .6 P.oc = 3 else P.r = { 74, 4, 0 } P.pr = 30 P.gt = -24 P.ig = 104 P.oc = 1 P.us = .3 end P.l = { 30, 50, 60 }
	elseif an == "ciagnie" then P.r = { 60 + s4 * 20, 40, 100 } P.l = { 60 - s4 * 20, 40, 100 } P.pr = -20 P.oc = 1 P.us = .8 P.gt = 6 P.nit = true P.ig = 60
	elseif an == "rzuca" then if f == 0 then P.l = { 150, 20, 40 } P.pr = -12 P.oc = 4 else P.l = { 84, 6, 0 } P.pr = 18 P.gt = -20 P.oc = 3 P.us = .7 end
	elseif an == "kroi" then P.r = { 100, 10 + s4 * 14, 20 } P.l = { 100, 10 - s4 * 14, 20 } P.oc = 4 P.gb = s4 * 9 P.pr = 12 P.us = .4 P.ig = 90
	elseif an == "slizg" then P.wis = true P.z = 5.6 P.pr = 40 P.gt = -40 P.r = { 150, 6, 0 } P.l = { 150, 6, 0 } P.od = 30 P.oc = 3 P.us = 1 P.ig = 160
	elseif an == "kuca" then P.wis = true P.z = 5 P.pr = -4 P.r = { 70, 50, 60 } P.l = { 70, 50, 60 } P.oc = 1 P.gb = s4 * 8 P.us = .4
	elseif an == "chichot" then P.r = { 96, -34, 60 } P.l = { 20, 40, 100 } P.oc = 4 P.us = .5 + abs(s4) * .4 P.z = 4.4 + abs(s4) * .8 P.gb = s4 * 8
	elseif an == "ryczy" then P.r, P.l = { 120, 60 + s4 * 10, 10 }, { 120, 60 - s4 * 10, 10 } P.pr = -14 P.gt = -4 P.us = 1.3 P.oc = 3 P.z = 5.4 + abs(s4) * .6 P.od = 40 P.gora = true P.ig = 140
	elseif an == "zjazd" then P.wis = true P.z = 4.6 P.pr = 0 P.oc = f % 2 == 0 and 0 or 4 P.r = { 30, 30, 70 } P.l = { 170, 0, 0 } P.nitka = true P.od = -20
	elseif an == "oglusz" then P.plecy = true P.z = 4.6 P.pr = 0 P.oc = 2 P.us = .8 P.r = { 60 + s4 * 30, 30, 20 } P.l = { 60 - s4 * 30, 30, 20 } P.od = 0 P.ch = f / 4 P.gt = 20 end
	return P
end
-- bez = igła poza ręką; fa 3 = kok rozwiany, poduszka pęka i wychodzi wata
function Bo.wdowa(rot, an, f, fa, bez)
	local o = R.model(rot, 2.2)
	local P = poza(an, f)
	-- na plecach wszystko jest do góry nogami
	local bz = P.plecy and o:at(0, 0, .88 + f % 2 * .03, 180, 1, 180, f % 2 * 6 - 3) or o
	local b = bz:at(0, 0, P.z * .1, P.tu, 1, 0, P.no)
	if P.nitka then b:m(0, .6, 8, .5, .5, 50, PAP) end
	-- sześć nóg w pasiastych pończochach
	for i = 0, 2 do for q = -1, 1, 2 do
		local ru = P.ch and sin((P.ch + (i + (q > 0 and 1 or 0)) * .5) * 2 * pi) or 0
		local kat = ({ 44, 0, -40 })[i + 1] + ru * 14
		local pod = P.wis and 64 or P.gora and i == 0 and 70 or 40 + max(0, ru) * 16
		local n = b:at(q * .26, .06 + i * .14, .06, -q * kat, 1, 0, -q * pod)
		n:m(q * 3, 0, -.7, 6.4, 1.8, 1.8, SU) n:m(q * 2.2, 0, -.9, 1.2, 2.1, 2.1, PAL.l3ptkr) n:m(q * 4.6, 0, -.9, 1.2, 2.1, 2.1, PAL.l3ptkr)
		local d = n:at(q * .6, 0, 0, 0, 1, 0, q * (P.wis and 128 or P.gora and i == 0 and 60 or 104)) d:m(q * .1, 0, -.9, 2.2, 2.2, 2.2, PAL.fiolet) d:m(q * 3, 0, -.6, 5.4, 1.5, 1.5, SU) d:m(q * 2.6, 0, -.8, 1.1, 1.8, 1.8, PAL.l3ptkr) d:m(q * 6.6, 0, -.5, 2.8, 1.2, 1.2, INK)
	end end
	-- odwłok: aksamitna poduszka ze szwami, guzikiem i szpilkami
	local a = b:at(0, .3, .1, 0, 1, P.od)
	a:m(0, 1, 0, 4, 3, 3, SU) kr(a, 0, 5.6, -1.6, 8.6, 2, PC) kr(a, 0, 5.6, .2, 10, 3.4, PO) kr(a, 0, 5.6, 3.4, 8, 1.8, PO) kr(a, 0, 5.6, 5, 2.4, .7, ZL)
	for i = 0, 7 do local u = i * pi / 4 a:m(cos(u) * 4.6, 5.6 + sin(u) * 4.6, .4, .7, .7, 3, PC) end
	for i, q in { { -2.4, 3.8, 2.4, PAP }, { 2.6, 4.6, 3, PAL.blyskj }, { -1.6, 7.6, 3.2, PAL.niebj }, { 1.8, 7.8, 2.2, PAL.zielj }, { 0, 9.4, 2.4, PAL.fioletj } } do if fa < 3 or i % 2 == 1 then a:m(q[1], q[2], 4, .4, .4, q[3], PAL.stalj) a:m(q[1], q[2], 4 + q[3], 1.3, 1.3, 1.2, q[4]) end end
	if fa > 2 then kr(a, 3.4, 5, 2.4, 3, 2.4, PAP) a:m(-3.6, 7, 3, 2, 2, 1.8, PAP) end
	-- tułów: gorset, koronkowy fartuszek z kieszenią, centymetr na szyi
	local c = b:at(0, -.02, .1, 0, 1, P.pr)
	kr(c, 0, 0, -.4, 7, 2.4, SD, 6) kr(c, 0, 0, 2, 5.4, 2, SU, 4.6) kr(c, 0, 0, 3.8, 6.4, 2.4, SU, 5) c:m(0, -2.7, -.6, 5, .9, 3, PAP) for i = -2, 2 do c:m(i * 1.1, -2.9, -1.2, .7, .7, .8, PAP) end c:m(0, -2.6, 2.4, 3, .7, 3.4, PAP) c:m(1, -3.3, .4, 1.8, .4, 1.4, PAL.l3ptkr) c:m(0, -3, 3.2, .7, .4, .7, PC) c:m(0, -3, 4.6, .7, .4, .7, PC)
	for q = -1, 1, 2 do c:m(q * 1.8, -2.9, 1.2 - (q > 0 and 1.4 or 0), .9, .4, 5 + (q > 0 and 1.4 or 0), PAL.blysk) for i = 0, 2 do c:m(q * 1.8, -3.2, 1.8 + i * 1.5, .9, .2, .4, INK) end end kr(c, 0, 0, 6, 4.4, .8, PAP)
	-- ręce z białymi mankietami; prawa trzyma igłę, lewa szpulkę
	for q = -1, 1, 2 do
		local v = q > 0 and P.r or P.l local d = reka(c, q, .32, -.02, .56, v[1], v[2], v[3], 2.6, 2.6, 1.8, SU, SU) d:m(0, 0, -.6, 2.4, 2.4, .9, PAP) d:m(0, 0, -2.2, 1.9, 2, 1.8, SK) for i = -1, 1, 2 do d:m(i * .7, -.6, -3, .6, .7, 1.2, SK) end
		if q > 0 and not bez then igla(d:at(0, -.06, -.2, 0, 1, P.ig), -3, 1.15) if P.nit then d:m(0, 0, -7, .4, .4, 6, PO) end
		elseif q < 0 and an ~= "rzuca" and not P.wis then local s = d:at(0, 0, -.42, 0, 1, 90) kr(s, 0, 0, -1.2, 2.6, .6, PAL.skoraj) kr(s, 0, 0, -.6, 2, 1.8, PO) kr(s, 0, 0, 1.2, 2.6, .6, PAL.skoraj) end
	end
	-- głowa: osiem oczu, okulary na czubku nosa, siwy kok z igłami i woalka
	local h = c:at(0, -.1, .68, 0, 1, P.gt - P.pr * .5, P.gb)
	kr(h, 0, 0, 0, 6.6, 5, SK, 5.8) h:m(0, -2.6, -.3, 4, 1.4, 2, SK) for q = -1, 1, 2 do h:m(q * 2.4, -2.6, .8, 1.4, .8, 1, PAL.czerj) end
	h:m(0, -3.4, .1 - P.us * .3, 1.9, .5, .7 + P.us * 1.4, P.us > .3 and INK or PC) if P.us > .3 then h:m(0, -3.6, .8 + P.us * .6, 2.2, .4, .5, PC) h:m(0, -3.6, -.3 - P.us * .3, 2, .4, .5, PC) end for q = -1, 1, 2 do h:m(q * 1.1, -3.7, -.9 - P.us * .5, .6, .6, 1.5, PAP) end
	for q = -1, 1, 2 do
		local x, y = q * 1.5, -3
		if P.oc == 2 then for i = -1, 1, 2 do h:at(x * .1, y * .1 - .04, .3, 0, 1, 0, i * 45):m(0, 0, -1.2, .6, .4, 2.4, INK) end
		elseif P.oc == 4 then for i = -1, 1, 2 do h:at((x + i * .5) * .1, y * .1 - .04, .28, 0, 1, 0, i * -40):m(0, 0, -.7, .5, .4, 1.5, INK) end
		else local r = P.oc == 3 and 2.6 or 2.2 h:m(x, y, 1.9, r, .5, P.oc == 1 and 1.3 or r, INK) h:m(x, y - .2, 2.1, r - .6, .4, P.oc == 1 and .8 or r - .6, PAL.blyskj) h:m(x - q * .3, y - .4, 2.2, .8, .3, P.oc == 1 and .7 or 1, INK) h:m(x + q * .3, y - .5, 2.9, .4, .2, .4, PAP) end
		-- okulary
		h:m(x, y - .6, 1.6, 2.6, .3, .4, ZL) h:m(q * 2.8, y - .6, 1.6, .4, .3, 1.6, ZL) h:m(q * 3.3, -1.6, 2.2, .4, 3.4, .4, ZL)
		-- małe oczka na czole
		if P.oc ~= 2 then h:m(q * .9, y - .1, 4.4, .9, .4, .8, INK) h:m(q * .9, y - .3, 4.6, .5, .3, .4, PO) h:m(q * 2.5, y + .3, 4.3, .8, .4, .7, INK) h:m(q * 2.5, y + .1, 4.5, .4, .3, .4, PO) end
	end
	h:m(0, -3.6, 1.8, .8, .3, .4, ZL)
	h:m(0, 1.2, 1.4, 6.9, 4, 3.8, PAL.pustka) kr(h, 0, .4, 4.6, 6.8, 1.2, PAL.pustka, 5.6) kr(h, 0, .8, 5.6, 4.4, 2.6, PAL.stalj) kr(h, 0, .8, 7.9, 2.8, .9, PAL.pustka) h:m(-1, -.6, 6.4, 1.8, 1.8, .5, PAP)
	for q = -1, 1, 2 do local s = h:at(q * .02, .08, .66, 0, 1, 0, q * 58) s:m(0, 0, -4.4, .5, .5, 8.8, PAL.stalj) s:m(0, 0, 4.2, 1.2, 1.2, 1.2, q > 0 and PO or PAL.fiolet) end
	if fa > 2 then for i = 0, 4 do h:at(-.24 + i * .12, .1, .62, 0, 1, -30 + i * 10, -60 + i * 30):m(0, 0, 0, .6, .6, 3.4, PAL.pustka) end end
	if an == "oglusz" then for i = 0, 3 do local u = i * pi / 2 + f * .7 o:m(cos(u) * 7, -3 + sin(u) * 6, 12 + i % 2, 1.4, 1.4, 1.4, i % 2 == 0 and PAL.blyskj or PAP) end end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- pokonana: 0, 1 krzyżyki w oczach; 2-4 owija się własną nicią coraz wyżej; 5, 6 gotowy kokon z kokardą, same oczka mrugają
function Bo.padl(rot, f)
	if f < 2 then return Bo.wdowa(rot, "ryczy", f, 3, true) end
	local o = R.model(rot, 2.2)
	local n = f == 2 and 3 or f == 3 and 5 or 7
	for i = 0, n - 1 do local r = ({ 7, 9.4, 10.4, 10.4, 9.4, 7.6, 5 })[i + 1] kr(o, (i % 2 - .5) * .4, 0, i * 1.9, r, 2, i % 2 == 0 and PAP or PAL.pustka) kr(o, (i % 2 - .5) * .4, 0, i * 1.9 + .8, r + .3, .4, PAL.szaryj) end
	if f < 5 then
		local h = o:at(0, 0, n * .19 - .06, f * 40 - 80) if f < 4 then kr(h, 0, 0, 0, 6.6, 4.6, SK, 5.8) h:m(0, .8, 3, 6.8, 5, 2.6, PAL.pustka) kr(h, 0, .8, 5.4, 4.4, 2.4, PAL.stalj) for q = -1, 1, 2 do h:m(q * 1.5, -3, 1.8, 2.6, .5, 2.6, INK) h:m(q * 1.5, -3.2, 2, 2, .4, 2, PAL.blyskj) h:m(q * 1.5, -3.4, 2.4, .8, .3, .9, INK) end h:m(0, -3.2, .3, 1.8, .4, 1, INK) else kr(h, 0, .8, 0, 4.4, 2, PAL.stalj) end
	else
		for q = -1, 1, 2 do o:m(q * 1.7, -4.9, 7.4, 2.6, .8, f == 5 and 2.6 or .7, INK) if f == 5 then o:m(q * 1.7, -5.3, 7.7, 1.8, .4, 2, PAL.blyskj) o:m(q * 1.7, -5.6, 8, .8, .3, 1, INK) end end
		-- kokarda jak na prezencie
		o:m(0, 0, 13, 1.8, 1.8, 1.6, PC) for q = -1, 1, 2 do local w = o:at(0, 0, 1.38, 0, 1, 0, q * 60) w:m(0, 0, .4, 2.6, 1.6, 3.6, PO) w:m(0, -.3, 1, 1.2, 1.2, 1.8, PC) end kr(o, 0, 0, 4.4, 10.9, 1, PO)
	end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- MISTER SNIPS: nożyce, które chodzą na własnych ostrzach. f 0-3 stoi, 4-7 idzie, 8 rozwarte, 9 ciach, 10 w skoku, 11, 12 wbite w ziemię
function Bo.nozyk(rot, f)
	local o = R.model(rot, 1.75)
	local s4 = ({ 0, 1, 0, -1 })[f % 4 + 1]
	local wb, sk = f > 10, f == 10
	local roz = f == 8 and 44 or f == 9 and 3 or sk and 52 or wb and 8 or f > 3 and 20 or 16
	local b = o:at(0, 0, wb and .44 or sk and .6 or (f == 8 or f == 9) and .62 or .74 - abs(s4) * .03, 0, 1, sk and 64 or (f == 8 or f == 9) and 74 or wb and (f == 11 and 8 or 2) or 0, f > 3 and f < 8 and s4 * 9 or wb and (f == 11 and 7 or -7) or 0)
	for q = -1, 1, 2 do
		local krok = f > 3 and f < 8 and s4 * q * 14 or 0
		-- ostrze w dół, ucho w górę; oba obracają się na śrubie
		local w = b:at(0, q * .05, 0, 0, 1, krok, q * roz)
		w:m(0, 0, -3.2, 2, .9, 3.4, PAL.stalj) w:m(q * -.2, 0, -5.4, 1.5, .8, 2.4, q > 0 and PAL.stalj or PAL.stal) w:m(q * -.4, 0, -7, .9, .7, 1.8, PAL.stalj) w:m(q * -.9, 0, -6.4, .3, .9, 5.6, PAP)
		local u = b:at(0, q * .05, 0, 0, 1, 0, -q * (roz * .5 + 8)) u:m(0, 0, .6, 1.4, 1, 2.4, PAL.guzik) u:m(q * .6, 0, 2.8, 4.6, 1.3, 1.1, PAL.guzik) u:m(q * .6, 0, 6.2, 4, 1.3, 1.1, PAL.guzik) u:m(q * -1.6, 0, 3.4, 1.1, 1.3, 3.2, PAL.guzik) u:m(q * 2.9, 0, 3.4, 1.1, 1.3, 3.2, PAL.guzik) u:m(q * -1.2, -.7, 3.6, .4, .3, 2.6, PAL.zielj)
	end
	-- oczy z guzików na śrubie i nitka w ustach
	b:m(0, 0, -.9, 2.2, 3, 2.2, ZL)
	for q = -1, 1, 2 do b:m(q * 1.5, -1.6, .2, 2.6, .8, 2.6, INK) b:m(q * 1.5, -2, .5, 2, .4, 2, wb and PAL.pustka or PAP) if wb then b:at(q * .15, -.24, .15, 0, 1, 0, 45):m(0, 0, -.9, .4, .3, 1.8, INK) else b:m(q * 1.2, -2.3, .7, .8, .3, 1.1, INK) b:at(q * .15, -.2, .28, 0, 1, 0, q * 22):m(0, 0, 0, 2.8, .6, .7, INK) end end
	b:m(0, -2, -1, 1.8, .4, .6, INK)
	if wb then for i = 0, 3 do o:m(-2 + i * 1.3, -1 + i % 2 * 2, 0, 1.2, 1.2, .8, PAL.l3iglyc) end end
	return R.duszek(o, { prog = .6, hatch = true })
end
-- szpula, na której trzyma się nić: f 0, 1; 2, 3 = oberwała, drży
function Bo.szpula(f)
	local o = R.model(45 + (f > 1 and (f % 2 * 14 - 7) or 0), 2)
	kr(o, 0, 0, 0, 5.4, 1, PAL.skoraj) kr(o, 0, 0, 1, 3.8, 5, PO) for i = 0, 3 do kr(o, 0, 0, 1.5 + i * 1.2, 4, .4, i % 2 == 0 and PC or PAL.l3ptkr) end kr(o, 0, 0, 6, 5.4, 1, PAL.skoraj) kr(o, 0, 0, 7, 1.6, .8 + f % 2 * .3, ZL) igla(o:at(0, 0, .74), 0, .6)
	return R.duszek(o, { prog = .6, hatch = true })
end
-- ---------- obrazki tego, co lata ----------
-- kokon: 0-3 leci albo drży, 4 pęka
function Bo.POC.l3pkokon(f) local o = R.model(30 + f * 20, 1.9) local b = o:at(0, 0, 0, 0, 1, 0, f % 2 * 14 - 7) kr(b, 0, 0, 0, 4, 1.4, PAP) kr(b, 0, 0, 1.2, 5, 3, PAL.pustka) kr(b, 0, 0, 4, 4, 1.4, PAP) kr(b, 0, 0, 5.2, 1.8, 1, PAL.pustka) for i = 0, 2 do kr(b, 0, 0, 1.4 + i * 1.2, 5.2, .4, PAP) end if f > 3 then b:m(0, -2.4, 1, 1.2, 1.4, 4, INK) end return R.duszek(o, { prog = .5, hatch = true }) end
function Bo.POC.l3pmotyl(f) local o = R.model(30, 1.6) o:m(0, 0, 0, .8, 3, .8, INK) for q = -1, 1, 2 do local w = o:at(0, 0, .04, 0, 1, 0, -q * (f % 2 == 0 and 50 or 10)) w:m(q * 2, -.6, 0, 3, 2.4, .5, PAL.l3ptkr) w:m(q * 1.6, 1.4, 0, 2.2, 1.8, .5, PAL.fioletj) end return R.duszek(o, { prog = .4 }) end
-- nożyce, które biegną po wykroju; f = kierunek 0..15, +16 = zamknięte
function Bo.POC.l3pkrojcz(f) local o = R.model(f % 16 * 22.5, 1.9) for q = -1, 1, 2 do local w = o:at(0, 0, .1, q * (f > 15 and 4 or 22)) w:m(0, -3.4, 0, 1.4, 6.4, .8, PAL.stalj) w:m(0, -7, 0, .8, 1.6, .7, PAP) local u = o:at(0, 0, .1, -q * (f > 15 and 14 or 26)) u:m(0, 2, 0, 1.2, 2.6, 1, PO) u:m(0, 4, 0, 3.4, 1, 1, PO) u:m(0, 6.6, 0, 3, 1, 1, PO) u:m(-1.4, 5.3, 0, .9, 2.4, 1, PO) u:m(1.4, 5.3, 0, .9, 2.4, 1, PO) end o:m(0, 0, .8, 1.4, 1.4, 1.4, ZL) return R.duszek(o, { prog = .5 }) end
-- ścieg: dwie krzyżujące się nitki na ziemi
function Bo.POC.l3pszew(f) local o = R.model(20 + f * 40, 1.7) for q = -1, 1, 2 do o:at(0, 0, 0, q * 45):m(0, 0, 0, 1.1, 5.4, .8, f > 1 and PO or PAP) end o:m(0, 0, .5, 1.2, 1.2, .7, PO) return R.duszek(o, { prog = .4 }) end
-- wycięta sztuka materiału: 0 koszula, 1 spodnie, 2 skarpeta
function Bo.POC.l3pmater(f)
	local o = R.model(45, 2.2) local b = o:at(0, 0, .3, 0, 1, 62) local k = ({ PAL.l3ptkr, PAL.l3ptkz, PAL.l3ptkf })[f + 1]
	if f == 0 then b:m(0, 0, 0, 5, 1, 6, k) b:m(0, 0, 4, 10, 1, 2.4, k) b:m(0, -.6, 5.6, 2, .4, 1, INK) for i = 0, 1 do b:m(0, -.6, 1.4 + i * 1.8, .7, .4, .7, PAP) end elseif f == 1 then b:m(0, 0, 5, 5.6, 1, 2.4, k) for q = -1, 1, 2 do b:m(q * 1.7, 0, 0, 2.2, 1, 5.4, k) end b:m(0, -.6, 6.6, 5.6, .4, .7, PAP) else b:m(0, 0, 2, 2.8, 1, 5.4, k) b:m(1.4, 0, 0, 5.6, 1, 2.6, k) b:m(0, -.6, 6.4, 3, .4, 1, PAP) b:m(3.4, -.6, .4, 1.4, .4, 1.8, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- igła lecąca czubkiem naprzód, za nią ogonek nitki; f = kierunek 0..15
function Bo.POC.l3pigla(f) local o = R.model(f * 22.5, 1.8) local b = o:at(0, 0, .1, 0, 1, 90) igla(b, -4, 1) b:m(0, 0, 6.4, .5, .5, 4, PO) return R.duszek(o, { prog = .4 }) end
-- ---------- liczby ----------
Bo.T = {
	l3pwdowa = { n = "WIDOW WEAVER", hp = 90000, bije = 3.2, exp = 145, zl = { 200, 265 }, r = 1.9, wys = 5.4, pas = 7.6, prog = 32, hoj = 5, od = 30, odr = .01, panc = 25, zyw = 20, boss = true, kol = { PO, SU, PAP, PAL.l3ptkr } },
	l3pszp = { n = "BOBBIN", hp = 85, exp = 3, zl = { 1, 2 }, r = 1, wys = 2.2, pas = 3.2, prog = 99, hoj = 0, od = 0, go = 0, re = 0, odr = 0, kol = { PO, PAL.skoraj, PAP } },
	l3pnozyk = { n = "MISTER SNIPS", hp = 230, exp = 40, zl = { 10, 16 }, r = .8, wys = 2.8, pas = 3.8, prog = 9, hoj = 1, od = 20, go = 36, re = .3, odr = .5, panc = 20, glos = { "bron", .5, 1.8 }, kol = { PAL.stalj, PO, ZL } },
}
Bo.STANY = { "l3pscieg", "l3psiec", "l3pkuca", "l3pslizg", "l3pkok", "l3pwykr", "l3pdywan", "l3pciach", "l3phop", "l3putk" }
local u32 = function(k) return R.u32(R.hx(k)) end
local KW = u32(PAL.l3ptkr) -- znak: strefa tej barwy to wykrój, po jego brzegu biegną nożyce
local SIR, KTT, SLT = 8.8, { .78, .66, .54 }, .25 -- jak daleko stoją szpule, ile celuje, ile trwa zjazd
local DWS, DWP, DWK, DWV = 2.3, .95, 2.4, 7.4 -- dywan: pół szerokości, od kiedy ciągnie, do kiedy, jak szybko
-- gdzie stoi i-ta szpula (0..4); liczy się z numeru, więc u każdego gracza tak samo
local function pal(w, i) local a = math.rad((floor(w.faza) % 8) * 45 + i % 5 * 72) return w.dx + sin(a) * SIR, w.dy - cos(a) * SIR end
local function stoi(wrogowie, w, i) local x, y = pal(w, i) for _, v in wrogowie do if v.typ == "l3pszp" and v.hp > 0 and (v.x - x) ^ 2 + (v.y - y) ^ 2 < 2 then return v end end end

-- ---------- ruch ----------
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij
	local Z = W.nar(N)
	local w2, dojdzie, dalej, odpocznij = Z.w2, Z.dojdzie, Z.dalej, Z.odpocznij
	local NIC, SZM = { PAP, PAL.pustka, PO }, { PAL.l3ptkr, PAL.l3ptkz, PAL.l3ptkf, PAP }
	local A = {}
	Bo.G, Bo.kot, Bo.Be, Bo.sypnij = G, kot, Be, sypnij
	-- zwykły atak: zszywa ziemię od siebie do kotka i dalej, a potem jednym ruchem zaciąga nitkę
	function A.l3pscieg(w, dt, dx, dy, d, fa, p)
		p.n = p.n or 1
		if w.t < .35 then obrot(w, G.cel(w, dx, dy), 460 * dt) return end
		if not p.a then p.a = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)) w.rot = p.a p.l = Z.brzeg(w.x, w.y, p.a, max(8, min(13.5, d + 4))) p.i, p.m = 0, floor((p.l - 1.4) / 1.35) end
		while p.i < p.m and w.t > .35 + p.i * .1 do
			p.i += 1
			local x, y = w2(w.x, w.y, p.a, 1.4 + p.i * 1.35) x, y = w2(x, y, p.a + 90, (p.i % 2 * 2 - 1) * (fa > 1 and 1.05 or .6))
			local ost = .35 + p.m * .1 + 1.1 - w.t
			Be.strefa(x, y, 1.1, .42, sila(w, 19, 24), w, function(X, Y) G.dzwiek("bron", .35, 1.9) sypnij(X, Y, .5, 4, NIC, 4) Z.poc({ typ = "l3pszew", x = X, y = Y, dl = ost - .42, stoi = true, kto = w }) end)
		end
		if p.i >= p.m and not p.zac then p.zac = true Be.pas(w.x, w.y, p.a, p.l, fa > 1 and 1.5 or 1.15, 1.1, sila(w, 20, 25), w, function() G.dzwiek("rzluk", .9, .7) G.dzwiek("rzut", .7, 1.6) local u, v = G.kier(p.a) for i = 1, floor(p.l) do if i % 2 == 0 then G.kostka(w.x + u * i, w.y + v * i, .4, PAP, 4) end end end, { od = 1, ef = "lep" }) p.k = w.t + 1.1 end
		if p.k and w.t > p.k + .25 then p.n += 1 p.a, p.zac, p.k = nil, nil, nil if p.n <= (fa > 2 and 2 or 1) then dalej(w, "l3pscieg") else odpocznij(w, .25) end end
	end
	-- WEB: wystrzeliwuje pięć szpul, rozpina gwiazdę z nici i śmiga po niej; rozbita szpula zrywa swoje nici i krawcowa spada
	local function spada(w) G.dzwiek("rzluk", 1, .5) G.dzwiek("cialo", 1, .8) G.dzwiek("g_piskK", 1, .8) G.wstrzas(7) sypnij(w.x, w.y, 2, 26, NIC, 8) for _, v in Z.slugi(w, "l3pszp") do Z.usun(v) end Z.ogl(w, 3.8) end
	function A.l3psiec(w, dt, dx, dy, d, fa, p)
		if not p.g then p.g = true w.faza = g:NextInteger(0, 7) p.i = 0 G.dzwiek("g_smiechK", .9, .8) end
		w.rot += 300 * dt
		while p.i < 5 and w.t > .25 + p.i * .11 do
			local x, y = pal(w, p.i) p.i += 1 local v = N.przywolaj(w, 1, "l3pszp") G.dzwiek("rzut", .6, 1.4)
			if v then v.x, v.y, v.dx, v.dy = x, y, x, y sypnij(x, y, 1, 10, NIC, 6) G.dzwiek("wbita", .5, 1.6) end
		end
		if w.t > 1 then
			if not p.x0 then local b, bd = 0, 99 for i = 0, 4 do local x, y = pal(w, i) local e = sqrt((x - w.x) ^ 2 + (y - w.y) ^ 2) if e < bd and e > 2 then b, bd = i, e end end p.i = b Z.start(w, pal(w, b)) G.dzwiek("zryw", .9, 1.2) end
			local e = Z.lec(w, (w.t - 1) / .45, 3) if e >= 1 then w.z = .6 p.ile = 0 dalej(w, "l3pkuca") end
		end
	end
	function A.l3pkuca(w, dt, dx, dy, d, fa, p)
		w.z = .6
		if not p.g2 then
			p.g2 = true
			if not stoi(G.wrogowie, w, p.i) then spada(w) return end
			if p.ile >= 6 + fa then w.z = 0 for _, v in Z.slugi(w, "l3pszp") do Z.usun(v) end odpocznij(w, 1) return end
			-- następna nić: ta, przy której stoi kotek
			local b, bd = nil, 99
			for _, k in { 2, 3 } do local j = (p.i + k) % 5 if stoi(G.wrogowie, w, j) then local x, y = pal(w, j) local a = math.rad(G.kat(x - w.x, y - w.y)) local e = abs(dx * -cos(a) - dy * sin(a)) + (j == p.bylo and 3 or 0) if e < bd then b, bd = j, e end end end
			if not b then spada(w) return end
			p.j = b local x, y = pal(w, b) p.a = G.kat(x - w.x, y - w.y) p.X, p.Y = x, y
			Be.pas(w.x, w.y, p.a, sqrt((x - w.x) ^ 2 + (y - w.y) ^ 2), 1.3, KTT[fa] + .08, sila(w, 24, 30), w) G.dzwiek("rzluk", .5, 1.5)
		end
		obrot(w, p.a, 700 * dt)
		if not stoi(G.wrogowie, w, p.i) then spada(w) return end
		if w.t > KTT[fa] then p.g2 = nil p.x0, p.y0 = w.x, w.y dalej(w, "l3pslizg") G.dzwiek("zryw", 1, 1.5) end
	end
	function A.l3pslizg(w, dt, dx, dy, d, fa, p)
		local e = min(1, w.t / SLT) w.x, w.y, w.z, w.rot = p.x0 + (p.X - p.x0) * e, p.y0 + (p.Y - p.y0) * e, .6, p.a
		if e > .45 and not stoi(G.wrogowie, w, p.j) then spada(w) return end
		if e >= 1 then
			p.bylo, p.i = p.i, p.j p.ile += 1 G.dzwiek("rzluk", .4, 1.9)
			-- z każdej szpuli rzuca igły w stronę kotka
			local a, n = G.kat(dx + G.zx(w, .3), dy + G.zy(w, .3)), fa > 1 and 3 or 1 for i = 1, n do local u, v = G.kier(a + (i - (n + 1) / 2) * 16) Z.poc({ typ = "l3pigla", x = w.x + u, y = w.y + v, z = 1, vx = u * 15, vy = v * 15, dl = 1.2, r = .75, dmg = sila(w, 14, 18), kto = w }) end G.dzwiek("strzal", .5, 1.7)
			dalej(w, "l3pkuca")
		end
	end
	-- kokony z niespodzianką: bomba z lepkiej nici (ma koło), małe pająki albo nic, tylko motyl
	function A.l3pkok(w, dt, dx, dy, d, fa, p)
		obrot(w, G.cel(w, dx, dy), 260 * dt) p.i = p.i or 0
		local n = 3 + fa
		if p.i < n and w.t > .3 + p.i * .2 then
			p.i += 1 local i = p.i G.dzwiek("rzut", .7, .8 + i * .08)
			local x, y if i == 1 then x, y = kot.x + G.zx(w, .4), kot.y + G.zy(w, .4) else x, y = w2(kot.x, kot.y, los(0, 360), los(2.8, 5.4)) end x, y = dojdzie(w.x, w.y, x, y)
			local co = (i % 2 == 1) and 1 or i == 2 and #Z.slugi(w, "l3pajaczek") < 3 and 2 or 3
			Z.poc({ typ = "l3pkokon", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = x, Y = y, dl = .6, dmg = 0, po = function()
				G.dzwiek("szmata", .5, 1.3) Z.poc({ typ = "l3pkokon", x = x, y = y, dl = 1.05, stoi = true, kto = w, po = function()
					G.dzwiek("g_pop", .7, co == 1 and .7 or 1.3) sypnij(x, y, 1, 10, NIC, 7)
					if co == 2 and w.hp > 0 then for _ = 1, 2 do local v = N.przywolaj(w, 1, "l3pajaczek") if v then v.x, v.y = G.wolne(x + los(-.8, .8), y + los(-.8, .8)) end end
					elseif co == 3 then Z.poc({ typ = "l3pmotyl", x = x, y = y, z = 1, X0 = x, Y0 = y, X = x + los(-6, 6), Y = y - 7, dl = 1.6, dmg = 0 }) end
				end })
				if co == 1 then Be.strefa(x, y, 2.7, 1.05, sila(w, 22, 28), w, function(X, Y) G.wstrzas(3) Be.kaluza(X, Y, 2.1, 2.6, { dmg = sila(w, 5, 7), ef = "lep", kolor = u32(PAL.pustka), moc = w.mo }) end, nil, "lep") end
			end })
		end
		if w.t > .3 + n * .2 + 1.5 then odpocznij(w, .4) end
	end
	-- WYKRÓJ: koszula, spodnie albo skarpeta na ziemi; nożyce oblatują brzeg, a potem krawcowa wyrywa całą sztukę spod nóg
	local KROJ = {
		{ { 0, -3, 0, 6.4, 1.9 }, { -5.2, 1.9, 90, 10.4, 1.35 } }, -- koszula: tułów i rękawy { bok, przód, kąt, długość, pół szerokości }
		{ { -3.2, 2.4, 90, 6.4, 1.3 }, { -1.95, -4.2, 0, 5.6, 1.15 }, { 1.95, -4.2, 0, 5.6, 1.15 } },
		{ { -1.6, -3.4, 0, 7.4, 1.6 }, { -1.6, -2.3, 90, 6.2, 1.5 } },
	}
	function A.l3pwykr(w, dt, dx, dy, d, fa, p)
		obrot(w, G.cel(w, dx, dy), 200 * dt) p.i = p.i or 0
		local T = 1.15
		if p.i < fa and w.t > .3 + p.i * .75 then
			p.i += 1 local k = (p.i + floor(w.x * 7)) % 3 local a = G.cel(w, dx, dy) + (p.i > 1 and los(-40, 40) or 0)
			local X, Y = dojdzie(w.x, w.y, kot.x + G.zx(w, .3), kot.y + G.zy(w, .3)) local u, v = G.kier(a)
			G.dzwiek("bron", .8, 1.3) if p.i == 1 then G.dzwiek("papier", .8, .8) end
			for i, q in KROJ[k + 1] do
				Be.pas(X + u * q[2] - v * q[1], Y + v * q[2] + u * q[1], a + q[3], q[4], q[5], T, sila(w, 26, 32), w, i == 1 and function()
					G.dzwiek("szmata", 1, .9) G.dzwiek("rzdeska", .6, 1.4) G.wstrzas(4) sypnij(X, Y, 2.6, 16, SZM, 8) Z.poc({ typ = "l3pmater", x = X, y = Y, z = .5, X0 = X, Y0 = Y, X = w.x, Y = w.y, dl = .7, dmg = 0, fr = function() return k end })
				end or nil, { kolor = KW })
			end
		end
		if floor(w.t / .16) ~= p.cy and w.t > .3 and w.t < .3 + (fa - 1) * .75 + T then p.cy = floor(w.t / .16) G.dzwiek("bron", .3, 2) end
		if w.t > .3 + (fa - 1) * .75 + T + .35 then odpocznij(w, .4) end
	end
	-- DYWAN: rozwija chodnik pod kotka i ciągnie go do siebie, a na końcu czekają kły; schodzi się bokiem (ciągnie u siebie każdy gracz, Bo.krok)
	function A.l3pdywan(w, dt, dx, dy, d, fa, p)
		p.n = p.n or 1
		if w.t < .25 then obrot(w, G.cel(w, dx, dy), 700 * dt) if w.t > .2 then w.rot = G.cel(w, dx, dy) end return end
		if not w.bum then w.bum = true G.dzwiek("szmata", 1, .7) G.dzwiek("g_turla", .6, 1.3) end
		if w.t > DWP and floor(w.t / .25) ~= p.cy then p.cy = floor(w.t / .25) G.dzwiek("szmata", .5, 1.1) end
		if w.t > DWK - .6 and not p.st then p.st = true Be.stozek(w.x, w.y, w.rot, 72, 4.4, .6, sila(w, 30, 36), w, function() G.dzwiek("g_trzask", 1, .7) G.dzwiek("bron", .8, .8) G.wstrzas(5) end) end
		if w.t > DWK + .3 then p.n += 1 p.st = nil if p.n <= (fa > 2 and 2 or 1) then dalej(w, "l3pdywan") else odpocznij(w, .5) end end
	end
	Bo.RU.l3pwdowa = Z.boss({
		A = A, v = 4.8, stop = 4.6, krok = function(w) G.dzwiek("g_nozki", .4, .8) end, nie = { oglusz = true, l3psiec = true, l3pkuca = true, l3pslizg = true },
		sprz = function(w) for _, v in Z.slugi(w, "l3pszp") do Z.usun(v) end end,
		po = { [2] = "l3pdywan", [3] = "l3psiec" }, ryk = function(w) G.dzwiek("g_pajak", 1.3, .7) end,
		L = { { "l3pscieg", 0, 12, 6 }, { "l3psiec", 0, 40, 9, 1, 24, 6 }, { "l3pkok", 3, 40, 4, 1, 11, 2 }, { "l3pwykr", 0, 40, 6, 1, 9, 1 }, { "l3pdywan", 3, 14, 5, 2, 12 } },
	})
	-- szpula tylko stoi i trzyma nić
	function Bo.RU.l3pszp(w, dt) w.t += dt w.stan, w.x, w.y = "stoi", w.dx, w.dy if w.pan and w.pan.hp <= 0 then Z.usun(w) end end
	-- nożyce: ciachają z bliska, z daleka skaczą i wbijają się w ziemię; wtedy same są bezbronne
	function Bo.RU.l3pnozyk(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l3pciach" then
			if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot, 38, 3.6, .44, sila(w, 21, 27), w, function() G.dzwiek("bron", .7, 1.6) end) end
			if w.t > .48 and w.t < .6 then local x, y = G.kier(w.rot) G.rusz(w, x * 8 * dt, y * 8 * dt) end
			if w.t > .85 then w.bum = nil nowyStan(w, "stoi") w.odp = los(.5, 1.1) end
		elseif w.stan == "l3phop" then
			if not w.bum then w.bum = true w.x0, w.y0 = w.x, w.y local a = G.kat(dx + G.zx(w, .4), dy + G.zy(w, .4)) local l = Z.brzeg(w.x, w.y, a, min(d + .4, 7.5)) w.cx, w.cy = G.wolne(w2(w.x, w.y, a, l)) w.rot = a Be.strefa(w.cx, w.cy, 1.8, .72, sila(w, 23, 29), w, function(X, Y) G.dzwiek("wbita", .8, 1.5) sypnij(X, Y, 1, 8, { PAL.l3igly, PAL.l3iglyc, PAL.stalj }, 6) end) end
			if w.t > .24 then local e = min(1, (w.t - .24) / .48) w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 2.2 if e >= 1 then w.z, w.bum = 0, nil nowyStan(w, "l3putk") end end
		elseif w.stan == "l3putk" then if w.t > 1.3 then nowyStan(w, "stoi") w.odp = los(.4, .9) G.dzwiek("g_pop", .4, 1.6) end
		elseif gon then
			w.odp = max(0, (w.odp or los(.2, .9)) - dt) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if d < 3.2 and w.odp <= 0 then w.bum = nil nowyStan(w, "l3pciach") return end
			if d > 4 and d < 8.5 and w.odp <= 0 then w.bum = nil nowyStan(w, "l3phop") return end
			if d > 2.6 then w.stan = "idzie" gonKota(w, dx, dy, 5.6, dt) local k = floor(w.faza / 2) if k ~= w.kro then w.kro = k G.dzwiek("bron", .12, 2) end else w.stan = "stoi" end
		else return true end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t, fa = w.stan, w.t, w.fazaB or 1
	if w.typ == "l3pszp" then local f = (w.zl_ or w.hp < w.mhp * .6) and 2 + floor(czas * 14) % 2 or floor(czas * 3) % 2 return duszek("l3pszp" .. f, Bo.szpula, f) end
	if w.typ == "l3pnozyk" then
		local f = st == "idzie" and 4 + floor(w.faza) % 4 or st == "l3pciach" and (t < .48 and 8 or 9) or st == "l3phop" and (t < .3 and 8 or 10) or st == "l3putk" and 11 + floor(t * 9) % 2 or floor(czas * 3 + w.x) % 4
		return duszek(`l3pnoz{r}{f}`, Bo.nozyk, r * 22.5, f)
	end
	fa = fa > 2 and 3 or 1
	local an, f, bez = "stoi", floor(czas * 3) % 4, nil
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "pada" then return duszek(`l3pwdowapada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l3pscieg" then an, f = "scieg", t < .35 and 0 or floor(t / .1) % 2 if w.p and w.p.zac or not w.p and t > 1.3 then an, f = "ciagnie", floor(t * 9) % 4 end
	elseif st == "l3psiec" then an, f = "rzuca", floor(t / .11) % 2 if t > 1 then an, f = "slizg", 0 end
	elseif st == "l3pkuca" then an, f = "kuca", floor(t * 10) % 4
	elseif st == "l3pslizg" then an, f = "slizg", 0
	elseif st == "l3pkok" then an, f = "rzuca", floor(t / .1) % 2 if t > .3 + (w.fazaB or 1) * .2 + .8 then an, f = "chichot", floor(t * 8) % 4 end
	elseif st == "l3pwykr" then an, f = "kroi", floor(t * 11) % 4
	elseif st == "l3pdywan" then an, f = "ciagnie", floor(t * 9) % 4 if t < .5 then an, f = "rzuca", t < .25 and 0 or 1 elseif t > DWK then an, f = "scieg", 1 end
	elseif st == "ryczy" then an, f = "ryczy", floor(czas * 8) % 4
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 6) % 4 end
	return duszek(`l3pwdowa{an}{r}{f}{fa}`, Bo.wdowa, r * 22.5, an, f, fa, bez)
end
-- ---------- u każdego gracza: nici, dywan i nożyce na wykroju ----------
local pat, WR = W.patrz("l3pwdowa"), {}
local SIEC = { l3psiec = true, l3pkuca = true, l3pslizg = true }
function Bo.czysc() Bo.w = nil end
function Bo.krok(wrogowie, G, dt)
	local s = pat(wrogowie) local w, kot = s.w, Bo.kot
	Bo.w, WR = w, wrogowie
	if not w or w.hp <= 0 then return end
	if s.nowy and s.st == "l3psiec" then W.baner("CUT THE THREADS!", "smash the bobbin she is sliding to", PAL.czer) end
	if s.st == "l3pdywan" and s.t > DWP and s.t < DWK and kot.hp > 0 and kot.anim ~= "zryw" then
		local ux, uy = G.kier(w.rot) local a, b = kot.x - w.x, kot.y - w.y local l, m = a * ux + b * uy, -a * uy + b * ux
		if l > 1.9 and l < 14 and abs(m) < DWS then G.rusz(kot, -ux * DWV * dt, -uy * DWV * dt) end
	end
end
-- punkt na brzegu pasa: e = 0..1 dookoła
local function brzegiem(q, e)
	local l, s = q.ro - (q.od or 0), q.sz local o = (l + 2 * s) * 2 * e
	local a = math.rad(q.rot) local ux, uy = sin(a), -cos(a) local u, v, k
	if o < l then u, v, k = o, -s, 0 elseif o < l + 2 * s then u, v, k = l, o - l - s, 90 elseif o < 2 * l + 2 * s then u, v, k = 2 * l + 2 * s - o, s, 180 else u, v, k = 0, s - (o - 2 * l - 2 * s), 270 end
	u += q.od or 0 return q.x + ux * u - uy * v, q.y + uy * u + ux * v, q.rot + k
end
function Bo.duszki(dodaj, duszek, czas)
	if not Bo.w or not Bo.Be then return end
	for _, q in Bo.Be.strefy do if q.ks == "pas" and q.kolor == KW then
		local x, y, a = brzegiem(q, min(.999, q.t / max(.1, q.dl - .15))) local f = floor(a / 22.5 + .5) % 16 + floor(czas * 12) % 2 * 16
		dodaj(duszek("bel3pkrojcz" .. f, Bo.POC.l3pkrojcz, f), { x = x, y = y }, .1)
	end end
end
function Bo.podloga(ekran, O)
	local w = Bo.w
	if not w or w.hp <= 0 then return end
	local st, t = w.stan, w.t
	local cP, cI, cR = O.c(PAP), O.c(INK), O.c(PO)
	-- fastryga: przerywana linia wykroju, za nożycami już przecięta
	for _, q in Bo.Be.strefy do if q.ks == "pas" and q.kolor == KW then
		local e = min(1, q.t / max(.1, q.dl - .15)) local n = floor((q.ro + 2 * q.sz) * 2.4)
		for i = 0, n - 1 do if i % 2 == 0 then local x, y = brzegiem(q, i / n) local X, Y = brzegiem(q, (i + 1) / n - .001) local A, B = ekran(x, y) local C, D = ekran(X, Y) O.rysa(A, B, C, D, 2, i / n < e and cI or cP) end end
	end end
	if SIEC[st] or st == "oglusz" and false then
		for i = 0, 4 do
			local j = (i + 2) % 5
			if stoi(WR, w, i) and stoi(WR, w, j) then local x, y = pal(w, i) local X, Y = pal(w, j) local A, B = ekran(x, y) local C, D = ekran(X, Y) O.rysa(A, B + 1, C, D + 1, 3, cI) O.rysa(A, B, C, D, 1, cP) end
		end
	elseif st == "l3pdywan" and t > .25 then
		-- chodnik w pasy; pasy jadą w stronę krawcowej
		local a = math.rad(w.rot) local ux, uy = sin(a), -cos(a) local l = min(14, (t - .25) * 26) local jazda = t > DWP and (min(t, DWK) - DWP) * DWV or 0
		if t > DWK then l = max(1.6, 14 - (t - DWK) * 40) end
		local X, Y = ekran(w.x, w.y) O.tor(X, Y, w.rot, 1.4, l, DWS, 1, O.c(PAL.l3ptkr))
		for i = 0, 7 do local s = 1.6 + (i * 1.8 - jazda) % 14.4 if s < l - .2 then local x, y = w.x + ux * s, w.y + uy * s local A, B = ekran(x - -uy * DWS * .8, y - ux * DWS * .8) local C, D = ekran(x + -uy * DWS * .8, y + ux * DWS * .8) O.rysa(A, B, C, D, 3, O.c(i % 2 == 0 and PAL.krem or PC)) end end
		for q = -1, 1, 2 do local A, B = ekran(w.x + ux * 1.4 - uy * DWS * q, w.y + uy * 1.4 + ux * DWS * q) local C, D = ekran(w.x + ux * l - uy * DWS * q, w.y + uy * l + ux * DWS * q) O.rysa(A, B, C, D, 2, cR) end
	end
end
Bo.POCISKI = { "l3pigla", "l3pkokon", "l3pmotyl", "l3pkrojcz", "l3pszew", "l3pmater" }
function Bo.pocisk(p)
	if p.typ == "l3pigla" then p.fr = function(q) return floor((math.deg(math.atan2(q.vx or 0, -(q.vy or 0))) % 360) / 22.5 + .5) % 16 end
	elseif p.typ == "l3pkokon" then p.fr = function(q) return q.stoi and (q.dl - q.t < .12 and 4 or floor(q.t * (6 + q.t * 12)) % 4) or floor(q.t * 12) % 4 end
	elseif p.typ == "l3pmater" then p.fr = function() return 0 end
	elseif p.typ == "l3pszew" then p.fr = function(q) return (q.dl - q.t < .3 and 2 or 0) + floor(q.x + q.y) % 2 end
	else p.fr = function(q) return floor(q.t * 10) % 2 end end
end

-- ---------- wejście na arenę ----------
-- zjeżdża na nitce z ciemności, poprawia okulary, mierzy kotka wzrokiem i chichocze
Bo.SCENKA = { dl = 4.6, im = 2.9, f = function(w, t, N)
	local G = N.G
	w.rot, w.stan, w.x, w.y = 45, "scena", w.dx, w.dy
	if t < 1.9 then
		local e = min(1, t / 1.7) w.z = (1 - e * (2 - e)) * 13 w.an, w.fr = "zjazd", floor(t * 3) % 2
		if N.raz("nic") then G.dzwiek("g_turla", .8, 1.6) end
	elseif t < 2.9 then w.z = 0 w.an, w.fr = "chichot", floor(t * 7) % 4 if N.raz("lad") then G.dzwiek("cialo", .7, 1.2) G.wstrzas(4) G.dzwiek("g_smiechK", 1, .7) N.pyl(w.x, w.y, 1.8, 14, { PAP, PAL.pustka, PAL.l3ptkr }, 6) end
	else w.z = 0 w.an, w.fr = "ryczy", floor(t * 9) % 4 if N.raz("ryk") then G.dzwiek("g_pajak", 1.4, .6) G.dzwiek("bron", .9, .6) G.wstrzas(8) G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2.4, 24, { PO, PAP, PAL.l3ptkr }, 9) end end
end }
-- ---------- pokonana ----------
-- wiruje jak szpulka i owija się własną nicią, aż zostaje kokon z kokardą i dwoje mrugających oczu
Bo.PADA = { dl = 4.6, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G
	w.stan, w.z, w.x, w.y, w.an, w.ukr = "scena", 0, w.sx, w.sy, "pada", nil
	local e = max(0, min(1, (t - .3) / 2.2))
	w.rot = t < 2.5 and (45 + e * e * 1440) % 360 or 45
	w.fr = t < .8 and floor(t * 6) % 2 or t < 1.4 and 2 or t < 2 and 3 or t < 2.5 and 4 or (t % 1.1 < .16 and 6 or 5)
	if t > .3 and N.raz("nic") then G.dzwiek("g_turla", 1.1, 1.6) G.dzwiek("g_pajak", 1.1, 1) end
	if t > .8 and t < 2.5 then local k = floor(t / .22) if N.raz("w" .. k) then G.dzwiek("szmata", .6, 1 + t * .2) N.pyl(w.x, w.y, 1.6, 6, { PAP, PAL.pustka }, 6) end end
	if t > 2.5 then w.z = t < 2.9 and sin((t - 2.5) / .4 * pi) * .7 or 0 if N.raz("kok") then G.dzwiek("g_pop", 1.1, 1.2) G.wstrzas(4) N.pyl(w.x, w.y, 2, 20, { PO, PAP, ZL }, 8) end end
	if t > 3.4 and N.raz("ups") then G.dzwiek("g_piskK", .7, 1.3) end
end }
return Bo
