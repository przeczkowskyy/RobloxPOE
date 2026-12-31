--!native
--!optimize 2
-- Zatopione studnie, rzeczy krainy: skrzynie, krata, rupiecie, schowki i teren za ścianami (wapienne płaskowyże z okrągłymi studniami). Resztę daje strefa (Azt.luau).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local kr = require(script.Parent.Azt1n).kr
local C = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZC, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.krem
local WO, WJ, WA, WAC, WAJ, WM = PAL.a2wod, PAL.a2wodj, PAL.a2wap, PAL.a2wapc, PAL.a2wapj, PAL.a2wapm
local NI, NJ, KO, MA, LIL, LJ = PAL.a2nie, PAL.a2niej, PAL.a2kor, PAL.a2mar, PAL.a2lil, PAL.a2lilj
-- skrzynia to wielka muszla: górna połowa się uchyla, w środku złoto; uk = obrośnięta skałą, zl = po bossie (perłowa, ze złotą rybą na klamrze)
function C.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.75 or 1.3)
	local a, b, m = uk and WM or zl and PAP or LIL, uk and WAC or zl and LJ or LJ, zl and ZL or uk and PAL.a2mch or KO
	kr(o, 0, 0, 0, 13, 1.4, WAC) kr(o, 0, 0, 1.2, 16, 3.6, a) for i = -3, 3 do o:m(i * 2.2, -5.4 + abs(i) * .9, 1.4, 1.3, 1.6, 3.2, b) end
	if e > 0 then kr(o, 0, 0, 4.7, 13, .6, LIL) kr(o, 0, -.4, 5.1, 10, .8, ZL) for i = 0, 3 do o:m(-3.4 + i * 2.2, i % 2 * 3 - 2, 5.8, 1.9, 1.9, 1.2, i % 2 == 0 and PAP or ZC) end end
	local w = o:at(0, .62, .48, 0, 1, e * -24)
	kr(w, 0, -6.2, 0, 16, 2, a) kr(w, 0, -5.6, 1.8, 12.6, 1.6, b) kr(w, 0, -4.8, 3.2, 8.4, 1.2, a) kr(w, 0, -3.8, 4.2, 4.4, .9, b)
	for i = -3, 3 do w:m(i * 2.2, -12.2 + abs(i) * .9, .2, 1.3, 1.4, 1.6, b) end w:m(0, -13.4, -1.4, 3.6, .9, 3, m) w:m(0, -13.9, -.8, 1.6, .4, 1.4, zl and KO or INK)
	if zl then for q = -1, 1, 2 do w:m(q * 2.6, -13.5, -.6, 1.6, .7, 1.4, ZL) end kr(w, 0, -4, 5, 2.6, 2.4, PAP) elseif uk then w:m(-3, -5, 4, 5, 4, .8, PAL.a2mch) w:m(4, -8, 2, 3, 3, .8, PAL.a2mch) end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: spod płyt tryskają trzy słupy wody; e = wysokość 0..6
function C.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.8, 10.4, .8, WAC) for i = -1, 1 do o:m(0, i * 3.2, .8, 3, 2.4, .4, NI) end
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	for i = -1, 1 do local h = e * 3.6 + (i == 0 and 2.4 or 0) kr(o, 0, i * 3.2, 1, 3, h * .7, WO) kr(o, .2, i * 3.2, h * .7, 2.4, h * .3 + 1, WJ) kr(o, 0, i * 3.2, h, 3.8, 1.4, PAP) for q = -1, 1, 2 do o:m(q * 1.8, i * 3.2 + q * .5, h - 1.6, 1.2, 1.2, 1.6, WJ) o:m(1.5 * q, i * 3.2, 1.4 + (i + 1) * 2, .5, .8, h * .5, WJ) end end
	return R.duszek(o, { prog = .5 })
end
-- co pęka pod kotkiem: 1 = malowany dzban, 2 = kosz z rybami, 3 = koralowiec
C.RUP = { 1, 2, 3, 1, 3 }
C.RUPKOL = { { PAL.a2gar, ZL, PAL.a2garc }, { PAL.a2desj, NJ, PAL.a2des }, { KO, LIL, PAP } }
function C.rupiec(typ, f)
	local o = R.model(f * 37, 1.1)
	if typ == 1 then local c = ({ PAL.a2gar, NI, WA })[f] or WA kr(o, 0, 0, 0, 6, 1.2, PAL.a2garc) kr(o, 0, 0, 1, 10, 6.4, c) kr(o, 0, 0, 3, 10.4, 1.4, MA) for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 5, sin(a) * 5, 5, 1.2, 1.2, 1.2, KO) end kr(o, 0, 0, 7.2, 6.4, 1.4, c) kr(o, 0, 0, 8.4, 8.4, 1.3, PAL.a2desj) kr(o, 0, 0, 9.6, 5.6, .4, WO)
	elseif typ == 2 then kr(o, 0, 0, 0, 9, 5, PAL.a2desj) for z = 0, 1 do kr(o, 0, 0, 1 + z * 2.2, 9.5, .7, PAL.a2des) end kr(o, 0, 0, 5, 8, .4, INK) for i = 0, 2 do local a = o:at((i - 1) * .22, (i % 2) * .2 - .1, .4, i * 40, 1, 0, (i - 1) * 22) a:m(0, 0, 0, 2, 1.4, 6, ({ NJ, KO, MA })[(i + f) % 3 + 1]) a:m(0, 0, 5.6, 3.4, 1, 1.6, ({ NJ, KO, MA })[(i + f) % 3 + 1]) a:m(.7, -.8, 1.4, .6, .4, .7, INK) end
	else kr(o, 0, 0, 0, 7, 1.6, WAC) for i = 0, 4 do local a = o:at(cos(i * 1.26) * .16, sin(i * 1.26) * .16, .1, i * 72, 1, 22) local c = i % 2 == 0 and (f == 2 and LIL or KO) or PAL.a2korc a:m(0, 0, 0, 1.8, 1.8, 6 + i % 2 * 2, c) a:m(1.2, 0, 3.4, 1.6, 1.2, 1.4, c) a:m(0, 0, 6 + i % 2 * 2, 2.4, 2.4, 1.2, PAP) end end
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia: rys(e), e = 0 zamknięty, 1 otwarty
C.SCHOWKI = {
	{ n = "MESSAGE IN A BOTTLE", dz = "g_pop", rys = function(e)
		local o = R.model(-24, 1.35) kr(o, 0, 0, 0, 14, .5, PAL.a2pia) local b = o:at(-.1, 0, .26, 20, 1, 78) kr(b, 0, 0, -5, 5, 7, WJ) kr(b, 0, 0, 2, 2.6, 2.6, WJ) if e == 0 then kr(b, 0, 0, 4.4, 2.2, 1.6, PAL.a2desj) end b:m(0, 0, -4.4, 2.4, 2.4, 6, PAP)
		if e == 1 then o:m(4, -3, .4, 5, 3.6, .4, PAP) for i = 0, 2 do o:m(4, -4 + i, .8, 3.4 - i * .7, .4, .1, INK) end o:m(-4, -4, .4, 2, 2, 1, ZL) else o:m(5, -2, .4, 1.6, 1.4, .9, LIL) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "SUSPICIOUS DUCK", dz = "g_p1sep", rys = function(e)
		local o = R.model(24, 1.35) kr(o, 0, 0, 0, 13, .6, WO) kr(o, 0, 0, .5, 10, .2, WJ) o:m(0, 1, .6, 7, 9, e == 1 and 2.4 or 4, MA) if e == 1 then o:m(0, 1, 3, 5.4, 7.4, .3, INK) for i = 0, 3 do o:m(-1.6 + i, i % 2 * 3, 3, 1.8, 1.8, 1.2, i % 2 == 0 and ZL or PAL.blyskj) end end
		local h = o:at(0, e == 1 and .6 or -.3, e == 1 and .6 or .44, 0, 1, e == 1 and -50 or 0) h:m(0, 0, 0, 5, 5, 4.6, MA) h:m(0, -3.2, 1, 3, 2.4, 1.2, KO) for q = -1, 1, 2 do h:m(q * 1.6, -2.6, 2.4, 1.2, .4, 1.4, INK) h:m(q * 1.4, -2.8, 3.2, .5, .3, .5, PAP) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "DRY CAT'S BUCKET", dz = "g_p1chlup", rys = function(e)
		local o = R.model(12, 1.3) local b = e == 1 and o:at(.2, 0, .34, 0, 1, 0, 84) or o:at(0, 0, 0) kr(b, 0, 0, 0, 7, 1, PAL.stal) kr(b, 0, 0, .8, 8, 6.4, NI) kr(b, 0, 0, 3, 8.4, 1, PAL.stalj) kr(b, 0, 0, 7, 8.8, 1, PAL.stalj) kr(b, 0, 0, 7.8, 7, .3, WO)
		if e == 1 then kr(o, -5, -1, 0, 9, .4, WO) o:m(-5, -2, .4, 2, 2, 1, ZL) o:m(-7, 0, .4, 1.8, 1.8, 1, ZL) o:m(-3.6, 1, .4, 2, 1.4, .8, LIL) else o:m(5, -4, 0, 4, 1, 3.4, PAP) o:m(5, -4.6, 1.4, 2.6, .3, .6, KO) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "CLAM WITH A SECRET", dz = "g_p3mlask", rys = function(e)
		local o = R.model(30, 1.3) kr(o, 0, 0, 0, 9, 1.4, WM) kr(o, 0, 0, 1.2, 12, 2.4, LJ) local w = o:at(0, .46, .34, 0, 1, e == 1 and -62 or 0) kr(w, 0, -4.6, 0, 12, 2, LJ) kr(w, 0, -4, 1.8, 8, 1.4, LIL) for i = -2, 2 do w:m(i * 2, -9.4 + abs(i), .1, 1, 1.2, 1.4, LIL) end for q = -1, 1, 2 do w:m(q * 2.4, -10.2, 1, 1.6, .8, 1.6, PAP) w:m(q * 2.2, -10.7, 1.1, .8, .4, 1, INK) end
		if e == 1 then kr(o, 0, 0, 3.4, 9, .5, LIL) kr(o, 0, -.6, 3.8, 3.4, 2.8, PAP) o:m(3, -1, 3.8, 1.8, 1.8, 1, ZL) else o:m(0, -6.4, 2.8, 4, .5, .7, INK) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "TOURIST'S COOLER", dz = "g_lod", rys = function(e)
		local o = R.model(-16, 1.3) o:m(0, 0, 0, 12, 8, 6, NI) o:m(0, 0, 2.4, 12.4, 8.4, 1.4, PAP) o:m(0, -4.4, 3.4, 3, .5, 2.4, MA) local w = e == 1 and o:at(0, .42, .6, 0, 1, -96) or o:at(0, .42, .6) w:m(0, -4.2, 0, 12.6, 8.6, 1.8, PAP) w:m(0, -4.2, 1.8, 6, 1.4, 1, NI)
		if e == 1 then o:m(0, 0, 5.8, 10.4, 6.4, .6, WJ) for i = 0, 3 do o:m(-3.6 + i * 2.4, i % 2 * 2 - 1, 6.2, 2, 2, 1.6, i % 2 == 0 and PAP or PAL.niebj) end o:m(1, -1, 6.4, 1.8, 1.8, 4, PAL.a2lisj) o:m(-3, 1, 7, 2.4, 2.4, 1, ZL) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- ---------- teren: płaskowyż z okrągłymi studniami pełnymi wody ----------
local Kr = require(script.Parent.Krance)
local szum, los, glad = Kr.szum, Kr.los, Kr.gl
local function szach(fx, fy) return (floor(fx) + floor(fy)) % 2 end
C.TEREN = {
	mrok = PAL.a2gleb, zasieg = 34, lip = 5, drzewa = { "azt2" },
	grunt = {
		{ b = { PAL.a2lis, PAL.a2trzc, PAL.a2trz }, g = function(fx, fy, w, px, py) return szach(fx, fy) == 0 and 1 or w == 3 and (px * 7 + py * 13) % 41 == 0 and 3 or 2 end },
		{ b = { WA, WAC, WAJ }, g = function(fx, fy, w, px, py) if (fx < .07 or fy < .07) then return 2 end return w == 4 and szach(fx, fy) == 0 and 3 or 1 end },
		{ b = { PAL.a2wodc, WO, WJ }, g = function(fx, fy, w, px, py) if w < 6 and py == 9 + w * 3 and px > 10 + w * 3 and px < 30 + w * 2 then return 3 end return w % 4 == 3 and 2 or 1 end },
		{ b = { PAL.a2lisj, PAL.a2mch, PAL.a2trzj }, g = function(fx, fy, w, px, py) return (px * 5 + py * 11) % 37 == 0 and 3 or szach(fx, fy) == 0 and 1 or 2 end },
	},
	s = { { WAC, 8 }, { WA, 7 }, { WM, 6 } },
	h = function(a, b, d)
		-- studnia w co drugim oczku siatki 13 × 13: woda głęboko, dookoła kamienny kołnierz
		local ka, kb = floor(a / 13), floor(b / 13) if los(ka, kb, 3) < .55 and d > 3 then
			local x, y = a - ka * 13 - 4.5 - los(ka, kb, 4) * 4, b - kb * 13 - 4.5 - los(ka, kb, 5) * 4 local r = x * x + y * y local ro = 7 + los(ka, kb, 6) * 9
			if r < ro then return -4, 3 elseif r < ro + 11 then return 1.5, 2 end
		end
		local n = szum(a / 9, b / 9, 3) * glad(1, 10, d) return floor(n * 4) * 1.5, n > .55 and 2 or szum(a / 5, b / 5, 9) > .5 and 4 or 1
	end,
	r = function(a, b, d, z, g, cap, ile) if g == 3 or cap < 8 or los(a, b, 21) > (g == 2 and .05 or .2) then return nil end return floor(los(a, b, 22) * ile) + 1, floor((los(a, b, 23) - .5) * 26), floor((los(a, b, 24) - .5) * 14) end,
}
return C
