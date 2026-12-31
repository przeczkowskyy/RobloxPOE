--!native
--!optimize 2
-- Piekło 2: kuźnie (CINDER FORGES). Kuje się tu cały piekielny sprzęt: łańcuchy, widły i jedną sardynkę dziennie. Pod kratownicami płynie lawa.
-- Tu są: wygląd i zachowanie potworów krainy i krajobraz trzeciego poziomu (wielki piec). THE MOLTEN MAW mieszka w Pie2b.luau, rzeczy krainy i koty z zadaniami w Pie2c.luau, głosy w Pie2g.luau, plac łańcuchów w Pie2p1.luau, warsztaty w Pie2p2.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Bo = require(script.Parent.Pie2b)
local L = { RU = {}, T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local BL, BLC, BLJ, BLK, ZE, ZEC, ZEJ = PAL.i2bl, PAL.i2blc, PAL.i2blj, PAL.i2blk, PAL.i2zel, PAL.i2zelc, PAL.i2zelj
local LA, LAJ, LAC, ZR, ZRJ = PAL.i2law, PAL.i2lawj, PAL.i2lawc, PAL.i2zar, PAL.i2zarj
local PT, PTC, PTJ, MO, MOC = PAL.i2pat, PAL.i2patc, PAL.i2patj, PAL.i2mos, PAL.i2mosc
local CE, CEC, CEJ, FI, FIC, FIJ = PAL.i2ceg, PAL.i2cegc, PAL.i2cegj, PAL.i2fio, PAL.i2fioc, PAL.i2fioj
local SK, SKC, PA, PAC, WE, WEJ, RO = PAL.i2sko, PAL.i2skoc, PAL.i2par, PAL.i2parc, PAL.i2weg, PAL.i2wegj, PAL.i2roz
L.N, L.MO, L.MAPA, L.WAGA = "CINDER FORGES", 8.5, "i2sad", { 9, 4.6 }

-- ---------- krajobraz ----------
L.LOSUJ = { gr = { r = 5, p = 4, b = 3, o = 3, s = 3, e = 2, f = 3, g = 3, d = 4 }, ile = 35, N = 3, boss = "M", duze = "EAE", staw = 4, jez = 1 }
L.ODC = { PAL.i2lawc, .08, 1.01 }
-- żużel: rdzawe łaty, gdzieniegdzie sadza
function L.zuzel(q) if q.s > .46 then return q.k == 1 and "i2zuzj" or "i2zuz", 0 elseif q.s < -.56 then return q.k == 1 and "i2sad" or "i2zuzc", 0 end return q.k == 1 and "i2zuz" or "i2zuzc", 0 end
L.KRAJ = {
	rozstaw = 4.3, prog = 5.4,
	zie = function(x, y, q)
		if q.r then
			-- ruszt wielkiego pieca: pasy na przemian jasne i ciemne (co drugi potrafi się rozżarzyć), dookoła żółta linia
			local r = q.r
			if r > 20 then return q.k == 1 and "i2zuz" or "i2zuzc", 0 elseif r > 18.6 then return floor((x + y) * .5 + 400) % 2 == 0 and "i2mosc" or "i2zelc", 1 end
			if r < 2.6 then return "i2zelj", 1 end
			for i = 0, 3 do local a = i * 1.5708 local l = (q.dx - cos(a) * 11) ^ 2 + (q.dy - sin(a) * 11) ^ 2 if l < 7.4 then return "i2blj", 1 end end -- podstawy pryszniców
			local u = floor(((q.dx + q.dy) * .7071 + 21) / 3) % 2
			return u == 0 and (q.k == 1 and "i2bl" or "i2blc") or q.k == 1 and "i2zelj" or "i2zel", 1
		end
		if q.sz < 1 then return q.k == 1 and "i2bl" or "i2blc", 1 elseif q.sz < 2 then return floor(x + y + 400) % 4 < 2 and "i2mosc" or "i2zel", 1 end -- pomost z ostrzegawczym brzegiem
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.4) then return "i2zelj", 1 end
		return L.zuzel(q)
	end,
	spod = function(_, _, q) return q.k == 1 and "i2sad" or "i2sadc" end,
	woda = { "i2law", "i2law", "i2lawc", "i2lawj" }, brzeg = { "drut", .25, "iskry", .2 }, naWodzie = { { "kra", .12 }, { "babel", .08 }, { "helm", .012 } },
	sciany = { { "glaz", 12, 6 }, { "kominN", 5, 16 }, { "piecyk", 8, 12 }, { "lampa", 13, 13 }, { "ruraX", 8, 10 }, { "ruraY", 8, 10 }, { "beczka", 9, 9 }, { "wegiel", 8, 9 }, { "tablica", 7, 16 }, { "zawor", 6, 13 } },
	luz = { { "trawka", 60, 1.8 }, { "sruby", 60, 2 }, { "iskry", 60, 2 }, { "narzedzia", 18, 5 }, { "otwor", 14, 6 } },
	jezioro = { "wyspa" },
	arena = { tron = true, mur = { { "wodociag", 2 }, { "kadz", 1 }, { "forma", 3 }, { "ruraX", 1 }, { "ruraY", 1 }, { "zawor", 2 }, { "lampa", 2 }, { "beczka", 2 } }, luz = { { "sruby", 8 }, { "iskry", 8 } } },
	duza = { tyl = { "huta" }, mur = { { "kadz", 1 }, { "wozek", 1 }, { "piecyk", 2 }, { "lampa", 2 } }, luz = { { "iskry", 10 } } },
	tematy = {
		{ tyl = { "huta" }, mur = { { "wegiel", 4 }, { "wozek", 1 } }, luz = { { "iskry", 14 } } }, -- hala pieca
		{ tyl = { "kadz" }, mur = { { "forma", 4 }, { "sztabki", 2 }, { "beczka", 1 } }, luz = { { "iskry", 10 } } }, -- odlewnia
		{ mur = { { "wodociag", 1 }, { "ruraX", 2 }, { "ruraY", 2 }, { "zawor", 2 } }, luz = { { "otwor", 6 } } }, -- pompownia
		{ tyl = { "stolowka" }, mur = { { "skrzynia", 2 }, { "tablica", 1 }, { "beczka", 2 } }, luz = { { "puszka", 14 } } }, -- przerwa na rybkę
		{ tyl = { "dzwig" }, mur = { { "skrzynia", 4 }, { "sztabki", 3 } }, luz = { { "sruby", 14 } } },
		{ mur = { { "zebatka", 5 }, { "narzedzia", 3 }, { "halda", 2 } }, luz = { { "sruby", 22 } } }, -- cmentarz trybów
		{ mur = { { "kominN", 2 }, { "piecyk", 3 }, { "wegiel", 3 } }, luz = { { "iskry", 12 } } },
	},
}

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
local function oko(h, x, y, z, w, wys, k, zr) h:m(x, y, z, w, .5, wys, k or PAP) h:m(x, y - .3, z + wys * .12, w * .5, .4, wys * .62, zr or INK) end
local function plomyk(h, x, y, z, k, f) local e = (f or 0) % 2 kr(h, x, y, z, 2.6 * k, 1.4 * k, LA) kr(h, x + (e - .5) * .3 * k, y, z + 1.2 * k, 2 * k, 1.6 * k, ZR) h:m(x + (.5 - e) * .6 * k, y, z + 2.6 * k, .9 * k, .9 * k, (1.2 + e * .8) * k, ZRJ) end
-- krąg stojący przodem do -y, środek na wysokości z
local function tarcza(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], g, r * q[2], k) end end
-- koło stojące bokiem, patrzy na ±x
local function kolo(o, x, y, z, r, g, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, g, r * q[1], r * q[2], k) end end
L.kr, L.oko, L.plomyk, L.tarcza, L.kolo = kr, oko, plomyk, tarcza, kolo

-- węglowy chochlik, któremu wiecznie parzy w stopy. an: stoi 4 (przestępuje), idzie 8, siedzi 4 (dmucha na podeszwy)
function L.iskr(rot, an, f)
	local o = R.model(rot, 1.5)
	local s, bob, prze = 0, 0, 3
	if an == "stoi" then s = ({ 1, 0, -1, 0 })[f + 1] * .9 bob = f % 2 * 1.2 elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.8 prze = 16 end
	local sie = an == "siedzi"
	if sie then
		local d = f % 2 bob = -2.6 prze = 10 + d * 6
		for q = -1, 1, 2 do local n = o:at(q * .2, -.2, .16, q * 10, 1, -78) n:m(0, 0, -3.4, 1.9, 1.9, 3.4, WEJ) n:m(0, .6, -4.8, 2.6, 3.4, 1.5, LA) n:m(0, .6, -5.4, 2, 2.6, .8, d == 0 and ZR or LAJ) for i = 0, 1 do o:m(q * 2 + (f + i) % 2 * .5, -5.4, 5 + i * 1.7 + d * .5, 1.2 - i * .3, 1.2, 1.2, i == 0 and PAC or PA) end end
	else for q = -1, 1, 2 do local u = max(0, s * q) * 2.6 o:m(q * 1.8, -s * q * (an == "idzie" and 2.4 or 0) - .4, u, 2.6, 3.4, 1.4, LA) o:m(q * 1.8, -s * q * (an == "idzie" and 2.4 or 0) - .5, u - .1, 1.8, 2.6, .6, ZR) o:m(q * 1.8, 0, 1.3 + u * .8, 1.6, 1.6, 2.4, WEJ) end end
	local b = o:at(0, 0, (3.4 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 5.6, 4.4, 4.6, WE) b:m(0, 0, .7, 6.2, 4, 3, WE) b:m(-.6, -2.3, .6, 1, .4, 2.8, LA) b:m(.4, -2.35, 2, 1.4, .4, .9, LA) b:m(1.6, -2.3, .4, .8, .4, 1.4, LAJ) b:m(3.2, -.4, 1, .3, 1, 2, LA)
	-- ogonek jak lont
	local t = b:at(0, .2, .1, 0, 1, -30 - s * 10) t:m(0, 1, 0, .9, 1, 4.4, WEJ) t:m(0, 1, 4, 1.6, 1.6, 1, LA) t:m(0, 1, 4.8, 1.1, 1.1, 1.2 + f % 2 * .6, ZR)
	local h = b:at(0, -.05, .46, 0, 1, sie and 12 or -4, an == "stoi" and s * 7 or 0)
	h:m(0, 0, 0, 7, 5.6, 5, WE) h:m(0, 0, .8, 7.7, 5, 3, WE) h:m(2.6, -2.9, 3.8, 1.6, .4, .7, LA) h:m(-3.95, .4, 1.6, .3, 1.8, .8, LA)
	for q = -1, 1, 2 do
		h:at(q * .27, .04, .46, 0, 1, 0, q * 16):m(0, 0, 0, 2.2, 1.8, 2.8, WE) h:at(q * .27, -.06, .48, 0, 1, 0, q * 16):m(0, 0, 0, 1.1, .4, 1.6, LA)
		if sie then h:m(q * 1.7, -3, 2.4, 2, .4, .7, ZR) h:m(q * 2.9, -2.9, .5, 1.6, 1.2, 1.8, LAJ) else oko(h, q * 1.7, -2.9, 1.9, 2, 2.2, ZR) h:at(q * .18, -.31, .43, 0, 1, 0, q * 14):m(0, 0, 0, 2.4, .5, .7, LA) end
	end
	if sie then h:m(0, -3.4, .6, 1.3, .9, 1.1, INK) else h:m(0, -3, .2, 3, .5, 1.1, INK) for i = -1, 1 do h:m(i, -3.2, .9, .6, .4, .5, PAP) end end
	plomyk(h, 0, .3, 4.6, 1.1, f)
	for q = -1, 1, 2 do local r = b:at(q * .32, 0, .4, 0, 1, sie and -84 or an == "idzie" and -s * q * 50 or -20, -q * (sie and -8 or an == "stoi" and 62 or 24)) r:m(0, 0, -3.2, 1.3, 1.3, 3.6, WEJ) r:m(0, 0, -4, 1.7, 1.7, 1.2, WE) end
	return R.duszek(o, { prog = .45 })
end
function L.POC.i2slad(f) local o = R.model(45, 1.2) if f < 2 then o:m(0, .6, 0, 3, 2.6, .5, LA) o:m(0, .6, .3, 1.8, 1.4, .4, ZR) for i = -1, 1 do o:m(i * 1.5, -1.6 + abs(i) * .6, 0, 1.1, 1.3, .5, f == 0 and LA or LAJ) end else plomyk(o, 0, 0, 0, 1.6 + f % 2 * .3, f) for q = -1, 1, 2 do o:m(q * 2.6, .4, 0, 1.4, 1.4, 1.4 + (f + q) % 2, LAJ) end end return R.duszek(o, { prog = .4 }) end

-- miech na nogach: samochwała, w środku tylko powietrze. an: stoi 4, idzie 8, wdech 3 (puchnie), dmie 2, flak 4 (leży jak naleśnik)
function L.miech(rot, an, f)
	local o = R.model(rot, 1.7)
	local s, bob, wys, chyl, gr = 0, 0, 6.4, 0, 0
	if an == "stoi" then wys = 6.4 + ({ 0, .5, 1, .5 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) wys = 6 + abs(s) * 1.6 chyl = 6 elseif an == "wdech" then wys = 7.6 + f * 1.9 gr = .6 + f * .7 chyl = -8 - f * 3 elseif an == "dmie" then wys = 3.4 - f * .8 chyl = 18 else wys = 1.8 + f % 2 * .4 end
	local lezy = an == "flak"
	for q = -1, 1, 2 do if lezy then o:m(q * 6.4, -1 + q, 0, 3.4, 2.2, 1.6, SKC) else local k = -s * q * 2.2 o:m(q * 2.2, k - .6, max(0, s * q) * 1.7, 2.6, 3.8, 1.5, SKC) o:m(q * 2.2, k * .5, 1.3 + max(0, s * q), 1.7, 1.8, 2.4, MOC) end end
	local b = o:at(0, 0, lezy and 0 or (3.4 + bob) * .1, 0, 1, chyl)
	-- dolna deska, harmonijka, górna deska
	b:m(0, 0, 0, 9, 8, 1.2, SK) b:m(0, 0, .2, 9.4, 6.4, .8, MOC) local n = 5
	for i = 0, n - 1 do local z = 1.2 + i * wys / n local w = 7.4 + (i % 2 == 0 and 1.1 or -.5) + gr * (1.4 - abs(i - 2) * .4) b:m(0, 0, z, w, w * .84, wys / n + .05, i % 2 == 0 and CEJ or CEC) end
	local g = b:at(0, 0, (1.2 + wys) * .1, 0, 1, lezy and 0 or -chyl * .5)
	g:m(0, 0, 0, 9.4, 8.2, 1.3, SK) g:m(0, 0, 1.2, 8, 6.8, .7, SKC) for q = -1, 1, 2 do g:m(q * 3.4, 0, 1.5, .8, 7, .5, MO) g:m(q * 3, .6, 1.8, 2, 1.6, 2, SK) g:m(q * 3.2, .6, 3.6, 1.1, 1.1, 1.1, SK) end -- uszy na górnej desce
	g:m(0, 4.4, .2, 1.8, 2.6, 1, SKC) g:m(0, 5.8, .2, 1.2, 1.2, 2, SKC) -- uchwyt jak kitka
	-- oczy pod górną deską, nos-dysza u dołu
	for q = -1, 1, 2 do if lezy then g:m(q * 2, -4.3, .2, 1.8, .4, .5, INK) else oko(g, q * 2, -4.3, -.4, 2.2, 2.4, PAP) g:at(q * .2, -.46, .2, 0, 1, 0, q * (an == "wdech" and 16 or -14)):m(0, 0, 0, 2.6, .5, .8, INK) if an == "wdech" then b:m(q * 3.4, -3.8, 1.8 + wys * .3, 2.4 + gr, 1.6, 2, RO) end end end
	local d = b:at(0, -.4, lezy and .08 or .24, 0, 1, an == "wdech" and -16 or 0) local e = an == "dmie" and 1.3 or an == "wdech" and .8 or 1
	tarcza(d, 0, -.6, 0, 4.2 * e, 1.6, MOC) tarcza(d, 0, -2, 0, 3 * e, 1.8, MO) tarcza(d, 0, -3.4, 0, 3.8 * e, 1, MO) tarcza(d, 0, -3.8, 0, 2.4 * e, .6, an == "dmie" and ZR or INK)
	if an == "dmie" then for i = 0, 3 do d:m(sin(i * 2 + f * 2) * (1 + i * .5), -5.4 - i * 1.8, -.8 + cos(i * 2 + f) * (.6 + i * .3), 1.4 + i * .3, 1.4, 1.3 + i * .3, i % 2 == 0 and ZR or LA) end end
	if lezy then for i = 0, 2 do local a = f * pi / 2 + i * 2.1 o:m(cos(a) * 5, sin(a) * 3.6, 8, 1.2, 1.2, 1.2, i == 0 and PAP or ZR) end end
	for q = -1, 1, 2 do if not lezy then local r = b:at(q * .46, 0, .1 + wys * .06, 0, 1, an == "dmie" and 40 or an == "wdech" and -20 or s * q * 30, -q * (an == "wdech" and 80 or 34)) r:m(0, 0, -3, 1.5, 1.5, 3.4, SKC) r:m(0, 0, -4, 2.2, 2.2, 1.6, MOC) end end
	return R.duszek(o, { prog = .5 })
end
function L.POC.i2zarek(f) local o = R.model(45, 1.3) plomyk(o:at(0, 0, .1), 0, 0, 0, 1.2 + f % 2 * .2, f) return R.duszek(o, { prog = .4 }) end

-- żółw z kowadłem zamiast skorupy. an: stoi 4, idzie 8, skok 2 (przykuca, leci), plecy 4 (leży i macha łapkami)
function L.kow(rot, an, f)
	local o = R.model(rot, 1.9)
	local s, z, chyl = 0, 2.6, 0
	if an == "stoi" then z = 2.6 + ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) z = 2.6 + abs(s) * .6 elseif an == "skok" then z = f == 0 and 1.6 or 3.4 end
	local function skorupa(b)
		b:m(0, .2, 0, 8.4, 9, 1.6, PTC) b:m(0, .2, 1.4, 9.4, 10, 1, SK) for q = -1, 1, 2 do for i = -1, 1 do b:m(q * 4.8, .2 + i * 3, 1.5, .4, 1.2, .8, MO) end end
		b:m(0, .2, 2.4, 6.4, 7.4, 1.2, ZEC) b:m(0, .2, 3.4, 4, 5, 2.4, ZE) b:m(0, 0, 5.6, 5.6, 9.6, 3, ZE) b:m(0, 0, 8.2, 5.8, 9.8, .7, BLJ) b:m(0, -5.6, 6.6, 3.4, 2.4, 1.8, ZE) b:m(0, -7, 7.2, 1.8, 1.6, 1.1, ZEJ) b:m(0, 5.4, 6.2, 4.4, 1.8, 1.8, ZE) b:m(1.6, 3, 8.8, 1, 1, .3, INK) b:m(-1, -1, 8.8, 2.6, .6, .2, BLK) b:m(-3, 1, 6.4, .4, 3, 1.2, BLC)
	end
	if an == "plecy" then
		local b = o:at(0, 0, .92, f % 2 * 6 - 3, 1, 0, 180 + (f % 2 * 8 - 4)) skorupa(b)
		local u = o:at(0, 0, .92, f % 2 * 6 - 3) for q = -1, 1, 2 do for p = -1, 1, 2 do local a = u:at(q * .3, p * .3, 0, 0, 1, p * 20 + sin(f * 1.6 + p) * 26, q * 24) a:m(0, 0, 0, 2.2, 2.2, 3.4, PT) a:m(0, 0, 3, 2.6, 2.6, 1.2, PTC) end end
		local h = u:at(0, -.56, -.1, 0, 1, 30) h:m(0, -.8, -2.6, 4.4, 4, 3.8, PT) for q = -1, 1, 2 do h:at(q * .12, -.3, -.06, 0, 1, 0, 45):m(0, 0, -.9, .5, .4, 1.8, INK) h:at(q * .12, -.3, -.06, 0, 1, 0, -45):m(0, 0, -.9, .5, .4, 1.8, INK) end h:m(0, -3, .3, 1.6, .5, .6, INK)
		return R.duszek(o, { prog = .55, hatch = true })
	end
	for q = -1, 1, 2 do for p = -1, 1, 2 do local k = s * q * p if an == "skok" and f == 1 then o:m(q * 4, p * 3.6, z - 1.6, 2.6, 2.6, 2.4, PT) else o:m(q * 3.6, p * 3.4 - k * 1.4, max(0, k) * 1.2, 2.6, 2.8, 3, PT) o:m(q * 3.6, p * 3.4 - k * 1.4 - .5, max(0, k) * 1.2, 2.9, 3, 1, PTC) end end end
	local b = o:at(0, 0, z * .1) skorupa(b) b:m(0, 5.4, 1, 1.4, 2, 1.2, PT)
	-- głowa w spawalniczych goglach, śpiewa
	local spi = an == "skok" local h = b:at(0, -.52, .16, 0, 1, spi and -14 or 0) h:m(0, .4, -.4, 3, 2.4, 3, PT) h:m(0, -1.6, 0, 5, 4.4, 4.4, PT) h:m(0, -1.8, 0, 5.4, 4, 2, PTJ) for q = -1, 1, 2 do h:m(q * 1.8, -.4, 4.2, 1.4, 1.2, 1.4, PT) tarcza(h, q * 1.3, -4, 2.9, 2.4, .6, MO) tarcza(h, q * 1.3, -4.2, 2.9, 1.7, .5, spi and ZR or PTJ) h:m(q * 1.2, -4.5, 2.4, .7, .3, 1.1, INK) end h:m(0, -.6, 2.6, 5.4, 4.4, .7, SKC)
	if spi then h:m(0, -4, .2, 2.4, .5, 1.6, INK) h:m(0, -4.2, .2, 1.4, .4, .6, LAJ) else h:m(0, -4, .7, 2.4, .5, .5, INK) end
	return R.duszek(o, { prog = .55, hatch = true })
end

-- wózek bez hamulców i jego maszynista. an: jedzie 4, stoi 4, pedzi 4 (iskry spod kół), kreci 4 (gwiazdki)
function L.woz(rot, an, f)
	local o = R.model(rot, 1.8)
	local pe, kr_ = an == "pedzi", an == "kreci"
	local tr = (an == "stoi" and 0 or f % 2 * .3) local b = o:at(0, 0, tr * .1, 0, 1, pe and -5 or 0, kr_ and f % 2 * 6 - 3 or 0)
	for _, y in { -3.2, 3.2 } do for q = -1, 1, 2 do kolo(o, q * 3.6, y, 1.7, 3.4, 1, ZEC) kolo(o, q * 4.1, y, 1.7, 1.5, .5, MO) local a = f * pi / 4 o:m(q * 4.4, y + cos(a) * .9, 1.4 + sin(a) * .9, .3, .7, .7, BLJ) end end
	b:m(0, 0, 2, 6, 9.4, 1.2, ZE) b:m(0, 0, 3, 7, 10, 1.6, ZR) b:m(0, 0, 4.4, 7.8, 11, 3.6, ZR) b:m(0, 0, 7.6, 8.6, 11.8, .9, ZEJ) b:m(0, 0, 7.8, 6.8, 10, .9, ZEC)
	for q = -1, 1, 2 do for i = -1, 1 do b:m(q * 4, i * 3.4, 4.6, .4, 1.2, 2.8, INK) end end b:m(0, -5.7, 4.6, 5, .5, 2.8, ZEJ) for i = -1, 1 do b:m(i * 1.5, -6, 4.8, .7, .4, 2.2, INK) end b:m(0, -6.4, 2.6, 7, 1.4, 1.2, ZEJ) -- zderzak
	kr(b:at(0, -.6, .7, 0, 1, 90), 0, 0, 0, 2, 1, ZR)
	-- maszynista: kret w goglach i czapce
	local d = b:at(0, .12, .66, 0, 1, pe and 14 or 0, kr_ and sin(f * 1.6) * 16 or 0)
	d:m(0, 0, 0, 4.6, 3.6, 3.6, SKC) d:m(0, -1.9, .2, 2, .4, 3.4, LA) local h = d:at(0, -.02, .34, 0, 1, 0, kr_ and f % 2 * 20 - 10 or 0)
	h:m(0, 0, 0, 5.8, 4.8, 4.2, FI) h:m(0, 0, .4, 6.4, 4.2, 2.6, FI) h:m(0, -3, .8, 2.4, 2, 1.8, FIJ) h:m(0, -4.2, 1.6, 1.3, .8, 1.1, RO) for q = -1, 1, 2 do h:m(q * 2.4, .4, 3.8, 1.8, 1.4, 1.8, FI) tarcza(h, q * 1.5, -2.7, 3, 2.6, .6, MOC) tarcza(h, q * 1.5, -2.9, 3, 1.8, .5, kr_ and PAP or ZRJ) h:m(q * 1.5, -3.2, 2.6, .7, .3, 1, INK) end
	h:m(0, .2, 4, 5.4, 4.8, 1.6, LA) h:m(0, .2, 5.4, 4.4, 4, .9, LA) h:m(0, -2.8, 4, 4.4, 1.6, .5, LAC) if pe then h:m(0, -2.7, -.2, 3, .5, 1.3, INK) h:m(0, -2.9, .6, 2.4, .4, .5, PAP) else h:m(0, -3, .2, 1.8, .4, .5, INK) end
	for q = -1, 1, 2 do local r = d:at(q * .26, 0, .3, 0, 1, pe and -170 or -70, -q * (pe and 20 or 10)) r:m(0, 0, -3, 1.4, 1.4, 3.2, SKC) r:m(0, 0, -4, 1.8, 1.8, 1.4, FIJ) end
	if pe then for q = -1, 1, 2 do for i = 0, 2 do o:m(q * (4.6 + (f + i) % 3 * .8), 4 + i * 2, .3 + (f + i) % 2, 1, 1, 1, i % 2 == 0 and ZR or LAJ) end end end
	if kr_ then for i = 0, 2 do local a = f * pi / 2 + i * 2.1 h:m(cos(a) * 4, sin(a) * 4, 7, 1.1, 1.1, 1.1, i == 0 and PAP or ZR) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- kawałek toru, osobny typ na każdy kierunek co 22,5 stopnia (u gości klatki pocisków liczą się inaczej)
for k = 0, 7 do L.POC["i2szyna" .. k] = function() local o = R.model(k * 22.5, 1.4) for q = -1, 1, 2 do o:m(q * 3.4, 0, .5, 1, 11.8, .8, BLJ) end for i = -1, 1 do o:m(0, i * 4, 0, 9.4, 1.8, .6, SKC) end return R.duszek(o, { prog = .5, cien = false }) end end
function L.POC.i2zderz(f) local o = R.model(45, 1.3) for i = 0, 4 do local a = i * 1.26 + f o:m(cos(a) * 4, sin(a) * 4, 1 + (i + f) % 3, 1.6, 1.6, 1.6, i % 2 == 0 and ZR or LAJ) end return R.duszek(o, { prog = .4 }) end

-- gniazdo: piecyk, który nie nadąża z rozpalaniem. f = 0..3 drzwiczki coraz szerzej, z = 1 cały, 2 popękany
function L.hut(f, z)
	local o = R.model(45, 1.7)
	kr(o, 0, 0, 0, 17, 1.4, ZE) for i, q in { { -7, -5 }, { 7, -4 }, { 6, 5 } } do o:at(q[1] * .1, q[2] * .1, .1, i * 40):m(0, 0, 0, 3, 2.6, 2, i % 2 == 0 and WEJ or WE) end
	local b = o:at(0, 0, .14, 0, 1, 0, z == 2 and 4 or f % 2 * 2 - 1)
	b:m(0, 0, 0, 12, 10, 1.4, ZEC) b:m(0, 0, 1.2, 11, 9, 9.4, CE) for i = 0, 3 do b:m(0, 0, 2.8 + i * 2, 11.2, 9.2, .4, CEC) end b:m(0, 0, 10.4, 12.4, 10.4, 1.4, ZEJ) for q = -1, 1, 2 do b:m(q * 4, .4, 11.6, 3, 2.6, 2.2, ZE) b:m(q * 4.2, .4, 13.6, 1.6, 1.8, 1.4, ZE) b:m(q * 4, -1, 11.8, 1.4, .4, 1.6, LA) end
	b:m(0, 1.6, 11.6, 4, 4, 5, ZEJ) b:m(0, 1.6, 16.4, 5, 5, 1.2, MOC) b:m(0, 1.6, 17.6, 3.4, 3.4, .5, LA) for i = 0, 2 do b:m(sin(i * 2 + f) * 1, 1.6, 18.4 + i * 2, 2.4 + i * .5, 2.2, 1.9, i % 2 == 0 and PAC or PA) end
	-- oczy ze wskaźników, paszcza pełna żaru
	for q = -1, 1, 2 do tarcza(b, q * 2.7, -4.7, 8.4, 3.6, .6, MO) tarcza(b, q * 2.7, -5, 8.4, 2.6, .5, z == 2 and LAJ or PA) b:at(q * .27, -.54, .84, 0, 1, 0, z == 2 and f * 90 or -50 + f * 30):m(0, 0, 0, .6, .3, 1.3, LA) b:at(q * .27, -.54, 1.02, 0, 1, 0, q * -14):m(0, 0, 0, 3.4, .4, .7, INK) end
	b:m(0, -4.7, 1.6, 7.6, .6, 4.6, ZEC) b:m(0, -4.9, 2, 6.4, .6, 3.8, LA) b:m(0, -5.1, 2, 4.4, .5, 2.4 + f % 2 * .5, ZR) b:m(0, -5.3, 2, 2, .4, 1.2, ZRJ) for i = -1, 1 do b:m(i * 2, -5.5, 5.2, 1.2, .4, 1, PAP) end
	local d = b:at(-.36, -.52, .16, -f * 32) d:m(3.6, 0, 0, 7, .7, 4.4, ZEJ) d:m(3.6, -.4, 1, 5, .4, .5, ZEC) d:m(3.6, -.4, 2.8, 5, .4, .5, ZEC) d:m(6.4, -.7, 1.8, .8, .6, 1.4, MO)
	if z == 2 then b:m(-4, -4.7, 5, .6, .4, 3, LA) b:m(-3.4, -4.7, 7.4, 1.6, .4, .6, LA) b:m(5.7, 0, 4, .4, .6, 3.6, LA) b:m(5.7, 1, 6, .4, 2, .6, LAJ) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- żarek na nóżkach. 0-7 biegnie, 8 skacze
function L.zar(rot, f)
	local o = R.model(rot, 1.25) local a = f / 8 * 2 * pi local s = f == 8 and 0 or sin(a) local z = f == 8 and 2.4 or 1.8 + abs(cos(a)) * 1.2
	for q = -1, 1, 2 do o:m(q * 1.4, -s * q * 1.6, max(0, s * q) * 1.2 + (f == 8 and 1 or 0), 1.6, 2.2, 1, WE) o:m(q * 1.4, 0, .9, .9, .9, z - .6, WEJ) end
	local b = o:at(0, 0, z * .1, 0, 1, f == 8 and 16 or 4) b:m(0, 0, 0, 6, 5, 4.6, LA) b:m(0, 0, .8, 6.8, 4.6, 3, LA) b:m(0, 0, 3.8, 5, 4, 1.4, LAJ) b:m(-2.8, -1, .2, 1.8, 3.4, 1.6, WE) b:m(2.6, 1, 2, 1.8, 2.8, 1.8, WE) b:m(1, 2, 3.4, 2.4, 1.6, 1.8, WE)
	for q = -1, 1, 2 do b:m(q * 2, .2, 4.8, 1.4, 1.2, 1.5, WE) oko(b, q * 1.5, -2.6, 1.8, 1.8, 2, ZRJ) end b:m(0, -2.7, .4, f == 8 and 2 or 1.4, .4, f == 8 and 1.2 or .5, INK) plomyk(b, 0, .2, 4.8, .8, f)
	return R.duszek(o, { prog = .4 })
end

-- diabeł z podkową-magnesem zamiast rogów. an: stoi 4, idzie 8, wola 2 (magnes w dół, przyciąga), pcha 2 (odpycha)
function L.magn(rot, an, f)
	local o = R.model(rot, 1.75)
	local s, bob, chyl, pr = 0, 0, 3, { -14, 26, -20 }
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(cos(a)) * 1.2 chyl = 9 elseif an == "wola" then chyl = 24 bob = -.6 + f * .4 pr = { -96, 40, -10 } else chyl = -12 + f * 26 bob = f == 0 and .8 or -.4 pr = { f == 0 and 30 or -100, 50, 0 } end
	for q = -1, 1, 2 do local k = -s * q * 2.4 o:m(q * 2, k - .5, max(0, s * q) * 1.8, 2.8, 4, 1.5, ZEC) o:m(q * 2, k * .5, 1.3 + max(0, s * q), 1.9, 2, 2.8, FIC) end
	local b = o:at(0, 0, (3.8 + bob) * .1, 0, 1, chyl)
	b:m(0, 0, 0, 6.8, 5, 6, FI) b:m(0, 0, .8, 7.6, 4.4, 3.6, FI) b:m(0, -2.5, .4, 4.4, .6, 5, SK) b:m(0, -2.9, 1, 2.6, .4, 2, SKC) b:m(0, 0, -.2, 7.8, 5.4, 1.2, SKC) b:m(0, -2.9, -.1, 1.8, .5, 1.1, MO) -- skórzany fartuch
	local t = b:at(0, .22, .1, 0, 1, -34 - s * 8) t:m(0, 1, 0, 1, 1, 5, FIC) t:m(0, 1, 4.6, 1.6, 1.4, 1.6, BLJ) t:m(0, 1, 6, 1.6, 1.4, 1.4, LA) -- na ogonie mały magnesik
	for q = -1, 1, 2 do local r = b:at(q * .42, 0, .54, 0, 1, pr[1] + s * q * 26, -q * pr[2]) r:m(0, 0, -3.2, 1.9, 1.9, 3.6, FI) local e = r:at(0, 0, -.3, 0, 1, pr[3]) e:m(0, 0, -3, 1.8, 1.8, 3.2, FI) e:m(0, 0, -4.4, 2.8, 2.8, 2, SKC) end
	local h = b:at(0, -.06, .6, 0, 1, an == "wola" and 6 or 0)
	h:m(0, 0, 0, 6.4, 5.4, 4.8, FI) h:m(0, 0, .5, 7, 5, 2.8, FI) h:m(0, -2.8, .2, 3, .8, 1.4, FIJ) for q = -1, 1, 2 do oko(h, q * 1.6, -2.8, 1.9, 2, 2, ZR) h:at(q * .17, -.31, .42, 0, 1, 0, q * -20):m(0, 0, 0, 2.6, .5, .8, INK) h:at(q * .33, 0, .22, 0, 1, 0, q * 60):m(0, 0, 0, 1.8, 1.4, 2.8, FI) end h:m(0, -3.3, 1, 1.1, .5, .7, RO) h:m(0, -3.2, .1, an == "stoi" and 2 or 2.8, .4, an == "stoi" and .5 or 1, INK)
	-- podkowa: czerwone ramię, niebieskie ramię, srebrne końce
	local m = h:at(0, .04, .48, 0, 1, an == "wola" and 30 or an == "pcha" and f == 1 and 30 or 0) m:m(0, 0, 0, 3, 2.4, 1, ZEC) for q = -1, 1, 2 do local k = q < 0 and LA or PAL.i2wod m:m(q * 2, 0, .8, 4, 2.6, 2.6, k) m:m(q * 3.8, 0, 1.8, 2.6, 2.6, 4.6, k) m:m(q * 3.8, 0, 6.2, 2.8, 2.8, 1.9, BLK) if an ~= "stoi" and an ~= "idzie" then for i = 0, 1 do m:m(q * (3.8 + (f + i) % 2), 0, 8.8 + i * 1.6, 1.2, .6, 1, i == f and ZRJ or ZR) end end end
	return R.duszek(o, { prog = .5 })
end
-- złom: 0-3 nakrętka, 4-7 podkowa, 8-11 widelec
function L.POC.i2zlom(f)
	local o = R.model(45, 1.35) local b = o:at(0, 0, .5, 0, 1, 0, f % 4 * 45) local t = f // 4
	if t == 0 then tarcza(b, 0, 0, 0, 4.8, 1.8, BL) tarcza(b, 0, -.4, 0, 2, 1.6, INK) b:m(-1.4, -1, 1, 1.4, .4, .6, BLK) elseif t == 1 then for q = -1, 1, 2 do b:m(q * 1.7, 0, -2, 1.3, 1.2, 3.8, MO) end b:m(0, 0, 1.2, 4, 1.2, 1.4, MO) b:m(0, -.7, 1.6, 2.4, .3, .5, MOC) else b:m(0, 0, -3.4, 1, 1, 4.4, BLJ) b:m(0, 0, 1, 3.2, 1, 1, BLJ) for q = -1, 1 do b:m(q * 1.2, 0, 1.8, .7, .8, 2.2, BLK) end end
	return R.duszek(o, { prog = .4 })
end

-- ---------- lista (opis pól w Bestiach) ----------
L.T = {
	i2iskr = { n = "HOT FOOT", hp = 120, exp = 66, zl = { 31, 48 }, r = .8, wys = 2.5, pas = 3.5, prog = 8, hoj = 1, od = 21, go = 40, re = .25, glos = { "g_smiechK", .5, 1.6 }, odr = .7, zyw = 30, kol = { WE, WEJ, LA, ZR } },
	i2miech = { n = "BLOWHARD", hp = 170, exp = 88, zl = { 40, 62 }, r = .95, wys = 2.6, pas = 3.6, prog = 9, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_miech", .6, 1 }, odr = .5, zyw = 10, kol = { CEJ, SK, MO, PAC } },
	i2kow = { n = "ANVIL CHORUS", hp = 420, exp = 142, zl = { 63, 96 }, r = 1.3, wys = 2.7, pas = 3.9, prog = 13, hoj = 2, od = 21, go = 40, re = .4, glos = { "g_kamien", .6, .8 }, odr = .05, panc = 30, zyw = 15, dud = true, kol = { ZE, BLJ, PT, SK } },
	i2wozek = { n = "OFF THE RAILS", hp = 230, exp = 108, zl = { 46, 72 }, r = 1.1, wys = 2.9, pas = 4, prog = 11, hoj = 1, od = 23, go = 42, re = .35, glos = { "g_p3wagon", .5, 1.2 }, odr = .25, panc = 15, kol = { ZR, ZEJ, FI, LA } },
	i2hut = { n = "BURN RATE", hp = 620, exp = 178, zl = { 82, 128 }, r = 1.4, wys = 3.4, pas = 4.7, prog = 99, hoj = 2, od = 19, go = 21, re = 0, odr = 0, stoi = true, dud = true, rodzi = "i2zar", kon = "OUT OF COAL", kol = { CE, CEC, ZEJ, LA } },
	i2zar = { n = "CINDER KID", hp = 40, exp = 14, zl = { 5, 11 }, r = .55, wys = 1.4, pas = 2.1, prog = 5, hoj = 0, od = 24, go = 42, re = .1, glos = { "g_piskK", .4, 1.6 }, zyw = 40, kol = { LA, ZR, WE } },
	i2magn = { n = "OPPOSITES ATTRACT", hp = 210, exp = 112, zl = { 48, 74 }, r = .9, wys = 3, pas = 4.3, prog = 10, hoj = 1, od = 23, go = 40, re = .35, glos = { "g_prad", .4, 1.3 }, odr = .4, kol = { FI, LA, PAL.i2wod, BLK } },
}
L.KTO = {
	r = "i2iskr i2iskr i2iskr", p = "i2miech i2miech", b = "i2kow i2iskr i2iskr", o = "i2wozek i2iskr", s = "i2wozek i2miech", e = "i2kow i2miech", f = "i2iskr i2miech i2iskr", g = "i2kow i2wozek", d = "i2magn i2iskr i2iskr", N = "i2hut",
}
L.STANY = { "i2obieg", "i2stopy", "i2wdech", "i2dmie", "i2flak", "i2chor", "i2plecy", "i2tory", "i2pedzi", "i2hamuj", "i2oszol", "i2hop", "i2wola", "i2pcha" }

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = L.RU
local widz, G_, Be_ = nil, nil, nil -- kotek tego gracza i narzędzia dla haków
local ZUZ = { PAL.i2zuzj, PAL.i2zuz, PAL.i2sad }
local ISK = { ZR, LAJ, LA }
L.ZUZ, L.ISK = ZUZ, ISK
function L.start(N)
	local G, Be, obrot, idz, gonKota, los, sila, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sila, N.sypnij
	G_, Be_, widz = G, Be, N.kot
	local cLA, cZR, cPA, cBL = O.c(LA), O.c(ZR), O.c(PAP), O.c(BLK)
	local function stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
	local function odpocznij(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end

	-- chochlik: obiega kotka, a każdy odcisk stopy po chwili bucha ogniem; potem musi usiąść i podmuchać na podeszwy
	function RU.i2iskr(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i2obieg" then
			if w.kro == 0 then w.kro = 1 w.ax, w.ay, w.ka, w.str, w.sl, w.il = w.x + dx, w.y + dy, math.atan2(-dy, -dx), los(0, 1) < .5 and 1 or -1, 0, 0 G.dzwiek("g_nozki", .8, 1.7) end
			w.ka += w.str * dt * 3.5 local ax, ay = w.ax + cos(w.ka) * 3.1 - w.x, w.ay + sin(w.ka) * 3.1 - w.y
			obrot(w, G.kat(ax, ay), 900 * dt) if ax * ax + ay * ay > .04 then idz(w, ax, ay, 11.5, dt) end
			w.sl -= dt
			if w.sl < 0 and w.t < 1.35 then
				w.sl = .15 w.il += 1 local x, y = w.x, w.y
				table.insert(N.poc, { typ = "i2slad", x = x, y = y, z = 0, t = 0, dl = 1, stoi = true, kto = w, fr = function(p) return p.t < .68 and floor(p.t * 10) % 2 or 2 + floor(p.t * 14) % 2 end })
				Be.strefa(x, y, 1.05, .7, sila(w, 13, 18), w, function(a, b) sypnij(a, b, .8, 6, ISK, 5) if w.il % 3 == 0 then G.dzwiek("ogien", .4, 1.6) end end, cLA, "ogien")
			end
			if w.t > 1.5 then stan(w, "i2stopy") end
		elseif st == "i2stopy" then if w.t > 1.8 then stan(w, "stoi") w.odp = los(.8, 1.6) end
		elseif gon then
			local got = odpocznij(w, dt, .4) obrot(w, G.cel(w, dx, dy), 400 * dt)
			if got and d < 5.4 then stan(w, "i2obieg") G.dzwiek("g_smiechK", .6, 1.7) return end
			if d > 3.6 then w.stan = "idzie" gonKota(w, dx, dy, 6.2, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- miech: wciąga powietrze (i trochę kotka), potem dmie żarem i pada bez tchu
	function RU.i2miech(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i2wdech" then
			if w.t < .45 then obrot(w, G.cel(w, dx, dy), 260 * dt) end
			if w.kro == 0 and w.t > .1 then w.kro = 1 G.dzwiek("g_wdech", .9, .8) Be.ciag(w.x, w.y, 8.6, 4.4, .6, w) end
			if w.kro == 1 and w.t > .45 then
				w.kro = 2 local r = w.rot
				Be.stozek(w.x, w.y, r, 25, 8, .5, sila(w, 15, 20), w, function(X, Y)
					G.dzwiek("g_miech", 1, 1.1) Be.ciag(w.x, w.y, 9, -15, .3, w)
					for i = -1, 1 do local a, b = G.kier(r + i * 17) table.insert(N.poc, { typ = "i2zarek", x = X + a * 1.4, y = Y + b * 1.4, z = .5, vx = a * 9.5, vy = b * 9.5, t = 0, dl = 1.05, dmg = sila(w, 11, 15), kto = w, ef = "ogien", r = .6 }) end
				end, { od = .8 })
			end
			if w.t > .96 then stan(w, "i2dmie") end
		elseif st == "i2dmie" then if w.t > .4 then stan(w, "i2flak") G.dzwiek("g_p5wieko", .5, .7) end
		elseif st == "i2flak" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.8, 1.5) G.dzwiek("g_wdech", .4, 1.4) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 320 * dt)
			if got and d < 7 then stan(w, "i2wdech") return end
			if d > 5.4 then w.stan = "idzie" gonKota(w, dx, dy, 5, dt) elseif d < 3 then w.stan = "idzie" gonKota(w, -dx, -dy, 4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	-- żółw z kowadłem: trzy skoki w rytm, za każdym fala po ziemi; ostatni kończy na plecach
	function RU.i2kow(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i2chor" then
			local T, U = .62, w.t % .62
			local i = floor(w.t / T)
			if i < 3 then
				if w.kro == i then w.kro += 1 w.rot = G.cel(w, dx, dy) local q = min(2.4, max(0, d - 2)) w.vx_, w.vy_ = 0, 0 if d > .1 then w.vx_, w.vy_ = dx / d * q, dy / d * q end G.dzwiek("g_kamien", .4, 1.5) Be.strefa(w.x + w.vx_, w.y + w.vy_, 2.3, T - .04, sila(w, 19, 25), w, function(X, Y) G.wstrzas(3) G.dzwiek("g_dzwon", .8, .5 + i * .14) G.dzwiek("wielkie", .5, 1.2) sypnij(X, Y, 1.8, 12, ZUZ, 6) Be.fala(X, Y, 2, 6.4, 8.4, sila(w, 13, 17), w, {}) end) end
				w.z = max(0, sin(max(0, U - .14) / (T - .14) * pi)) * 1.7 if U > .14 then G.rusz(w, w.vx_ * dt / (T - .14), w.vy_ * dt / (T - .14)) end
			else w.z = 0 stan(w, "i2plecy") end
		elseif st == "i2plecy" then w.z = 0 w.kx, w.ky = 0, 0 if w.t > 2 then stan(w, "stoi") w.odp = los(.8, 1.4) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 170 * dt)
			if got and d < 5.4 then stan(w, "i2chor") return end
			if d > 3 then w.stan = "idzie" gonKota(w, dx, dy, 3.9, dt) else w.stan = "stoi" end
		else return true end
	end
	-- wózek: najpierw sam kładzie sobie tory przez kotka, przelatuje po nich i wraca tą samą drogą
	local function szyny(w)
		local a, b = G.kier(w.rot) local n = 0
		for i = 1, 8 do local X, Y = w.x + a * i * 1.65, w.y + b * i * 1.65 if G.zajete(X, Y) then break end n = i end
		w.sx, w.sy, w.dl_ = a, b, max(1, n) * 1.65 local kl = floor(w.rot / 22.5 + .5) % 8
		for i = 1, n do table.insert(N.poc, { typ = "i2szyna" .. kl, x = w.x + a * (i - .5) * 1.65, y = w.y + b * (i - .5) * 1.65, z = 0, t = -i * .04, dl = 2.9, stoi = true, kto = w }) end
	end
	local function ruszaj(w, s) stan(w, "i2pedzi") w.prz = 0 w.kier_ = s G.dzwiek("g_p3wagon", .9, 1.4) table.insert(N.poc, { typ = "i2zderz", x = w.x + w.sx * s, y = w.y + w.sy * s, z = .3, vx = w.sx * s * 19, vy = w.sy * s * 19, t = 0, dl = w.dl_ / 19, dmg = sila(w, 18, 24), kto = w, r = 1.15, przez = true, fr = function(p) return floor(p.t * 16) % 4 end }) end
	function RU.i2wozek(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i2tory" then
			if w.kro == 0 then obrot(w, G.cel(w, dx, dy), 700 * dt) if w.t > .22 then w.kro = 1 w.rot = G.cel(w, dx, dy) szyny(w) G.dzwiek("rzmetal", .8, 1.2) Be.pas(w.x, w.y, w.rot, w.dl_ + .6, 1.1, .62, 0, w, nil, {}) end end
			if w.t > .86 then ruszaj(w, 1) end
		elseif st == "i2pedzi" then
			local s = min(19 * dt, w.dl_ - w.prz) w.prz += s G.rusz(w, w.sx * w.kier_ * s, w.sy * w.kier_ * s) if floor(w.t / .06) ~= floor((w.t - dt) / .06) then sypnij(w.x, w.y, .6, 2, ISK, 4) end
			if w.prz >= w.dl_ - .02 or w.t > 1.2 then if w.kier_ == 1 then stan(w, "i2hamuj") G.dzwiek("g_zebatka", .8, 1.6) else stan(w, "i2oszol") end end
		elseif st == "i2hamuj" then
			w.rot = (w.rot + 180 * dt / .5) % 360
			if w.kro == 0 then w.kro = 1 Be.pas(w.x, w.y, G.kat(-w.sx, -w.sy), w.dl_ + .6, 1.1, .5, 0, w, nil, {}) end
			if w.t > .5 then w.rot = G.kat(-w.sx, -w.sy) ruszaj(w, -1) end
		elseif st == "i2oszol" then if w.t > 1.5 then stan(w, "stoi") w.odp = los(.9, 1.6) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 300 * dt)
			if got and d < 9 and d > 1.5 then stan(w, "i2tory") return end
			if d > 6.5 then w.stan = "idzie" gonKota(w, dx, dy, 5.8, dt) elseif d < 3.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	RU.i2hut = N.gniazdo
	-- żarek: podbiega i skacze na główkę
	function RU.i2zar(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "i2hop" then
			if w.kro == 0 then w.kro = 1 w.rot = G.cel(w, dx, dy) local q = min(3.6, d) w.sx, w.sy = d > .1 and dx / d * q or 0, d > .1 and dy / d * q or 0 Be.strefa(w.x + w.sx, w.y + w.sy, 1.15, .5, sila(w, 8, 12), w, function(X, Y) sypnij(X, Y, .7, 6, ISK, 5) G.dzwiek("ogien", .3, 1.8) end) end
			if w.t < .5 then G.rusz(w, w.sx * dt / .5, w.sy * dt / .5) w.z = sin(w.t / .5 * pi) * 1.3 else w.z = 0 end
			if w.t > .95 then stan(w, "stoi") w.odp = los(.9, 1.7) end
		elseif gon then
			local got = odpocznij(w, dt, .3) w.z = 0 obrot(w, G.cel(w, dx, dy), 500 * dt)
			if got and d < 4 then stan(w, "i2hop") return end
			w.stan = "idzie" local a = sin(G.czas() * 5 + w.dx * 5) * .7 if d > 1.6 then gonKota(w, dx - dy * a, dy + dx * a, 6.4, dt) end
		else return true end
	end
	-- magnes: ściąga złom, który leży za plecami kotka, potem zmienia biegun i wypycha wszystko naraz
	function RU.i2magn(w, dt, dx, dy, d, gon)
		w.t += dt
		local st = w.stan
		if st == "i2wola" then
			obrot(w, G.cel(w, dx, dy), 160 * dt)
			if w.kro == 0 and w.t > .15 then
				w.kro = 1 G.dzwiek("g_prad", .8, .8) Be.ciag(w.x, w.y, 9.5, 3.2, 1.5, w)
				local r0 = G.kat(dx, dy) w.zl_ = 0
				for i = -2, 2 do
					local a, b = G.kier(r0 + i * 19) local X, Y = w.x + a * 10, w.y + b * 10
					Be.pas(X, Y, G.kat(-a, -b), 9.2, .5, .75 + abs(i) * .12, 0, w, function() if w.hp <= 0 or w.stan ~= "i2wola" then return end table.insert(N.poc, { typ = "i2zlom", x = X, y = Y, z = .5, vx = -a * 12, vy = -b * 12, t = 0, dl = .74, dmg = sila(w, 13, 18), kto = w, r = .65, przez = true, fr = function(p) return (i + 2) % 3 * 4 + floor(p.t * 14) % 4 end }) end, { kolor = cBL })
				end
			end
			if w.t > 1.9 then stan(w, "i2pcha") end
		elseif st == "i2pcha" then
			if w.kro == 0 and w.t > .15 then w.kro = 1 Be.strefa(w.x, w.y, 3, .5, sila(w, 15, 20), w, function(X, Y)
				G.dzwiek("g_prad", 1, 1.3) G.wstrzas(2) Be.ciag(X, Y, 7, -12, .28, w) local a0 = los(0, 45)
				for i = 0, 7 do local a, b = G.kier(a0 + i * 45) table.insert(N.poc, { typ = "i2zlom", x = X + a, y = Y + b, z = .5, vx = a * 10, vy = b * 10, t = 0, dl = .95, dmg = sila(w, 12, 16), kto = w, r = .6, fr = function(p) return i % 3 * 4 + floor(p.t * 14) % 4 end }) end
			end, cZR) end
			if w.t > 1.3 then stan(w, "stoi") w.odp = los(1.2, 2) end
		elseif gon then
			local got = odpocznij(w, dt, .5) obrot(w, G.cel(w, dx, dy), 340 * dt)
			if got and d < 8 then stan(w, "i2wola") return end
			if d > 6.4 then w.stan = "idzie" gonKota(w, dx, dy, 5.2, dt) elseif d < 3.4 then w.stan = "idzie" gonKota(w, -dx, -dy, 4.4, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end
		else return true end
	end
	Bo.start(N, RU)
end

-- ---------- rysowanie ----------
function L.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	if Bo.T[ty] then return Bo.rysuj(w, duszek, czas, r) end
	local stoi, bieg = floor(czas * 5 + w.faza) % 4, floor(w.faza) % 8
	local an, f = "stoi", stoi
	if st == "idzie" then an, f = "idzie", bieg end
	if ty == "i2iskr" then
		if st == "i2obieg" then an, f = "idzie", floor(czas * 22) % 8 elseif st == "i2stopy" or st == "oglusz" then an, f = "siedzi", floor(czas * 6) % 4 elseif an == "stoi" then f = floor(czas * 9 + w.faza) % 4 end
		return duszek(`i2iskr{an}{r}{f}`, L.iskr, r * 22.5, an, f)
	elseif ty == "i2miech" then
		if st == "i2wdech" then an, f = "wdech", min(2, floor(w.t / .3)) elseif st == "i2dmie" then an, f = "dmie", floor(czas * 14) % 2 elseif st == "i2flak" or st == "oglusz" then an, f = "flak", floor(czas * 6) % 4 end
		return duszek(`i2miech{an}{r}{f}`, L.miech, r * 22.5, an, f)
	elseif ty == "i2kow" then
		if st == "i2chor" then an, f = "skok", w.z > .15 and 1 or 0 elseif st == "i2plecy" or st == "oglusz" then an, f = "plecy", floor(czas * 7) % 4 end
		return duszek(`i2kow{an}{r}{f}`, L.kow, r * 22.5, an, f)
	elseif ty == "i2wozek" then
		if st == "idzie" then an, f = "jedzie", floor(czas * 10) % 4 elseif st == "i2pedzi" or st == "i2tory" then an, f = "pedzi", floor(czas * 18) % 4 elseif st == "i2oszol" or st == "oglusz" then an, f = "kreci", floor(czas * 7) % 4 elseif st == "i2hamuj" then an, f = "jedzie", floor(czas * 20) % 4 end
		return duszek(`i2wozek{an}{r}{f}`, L.woz, r * 22.5, an, f)
	elseif ty == "i2hut" then
		local z = w.hp < w.mhp * .5 and 2 or 1 f = max(0, floor(min(3.9, w.t / (w.co or 2.4) * 4))) return duszek(`i2hut{f}{z}`, L.hut, f, z)
	elseif ty == "i2magn" then
		if st == "i2wola" then an, f = "wola", floor(czas * 12) % 2 elseif st == "i2pcha" then an, f = "pcha", w.t < .62 and 0 or 1 end
		return duszek(`i2magn{an}{r}{f}`, L.magn, r * 22.5, an, f)
	end
	f = st == "i2hop" and w.t < .5 and 8 or floor(czas * 12 + w.faza) % 8
	return duszek(`i2zar{r}{f}`, L.zar, r * 22.5, f)
end
-- co policzyć zawczasu; boss na końcu
function L.zadania(l, duszek)
	local function d(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end
	local LI = {
		{ "i2iskr", L.iskr, { stoi = 4, idzie = 8, siedzi = 4 } }, { "i2miech", L.miech, { stoi = 4, idzie = 8, wdech = 3, dmie = 2, flak = 4 } }, { "i2wozek", L.woz, { stoi = 4, jedzie = 4, pedzi = 4, kreci = 4 } }, { "i2kow", L.kow, { stoi = 4, idzie = 8, skok = 2, plecy = 4 } },
	}
	if O.gdzie == "pie2" then Bo.zadania(d) table.insert(LI, { "i2magn", L.magn, { stoi = 4, idzie = 8, wola = 2, pcha = 2 } }) end
	for _, q in LI do for r = 0, 15 do for an, n in q[3] do for f = 0, n - 1 do d(`{q[1]}{an}{r}{f}`, q[2], r * 22.5, an, f) end end end end
	for r = 0, 15 do for f = 0, 8 do d(`i2zar{r}{f}`, L.zar, r * 22.5, f) end end
	for f = 0, 3 do d(`i2hut{f}1`, L.hut, f, 1) end
end
-- w powietrzu iskry w górę i sadza w dół
local function platek(f) local o = R.model(45, 1) if f < 3 then o:at(0, 0, .1, 0, 1, f * 50):m(0, 0, 0, 1.3 - f % 2 * .4, .5, .9, f % 2 == 0 and WEJ or PAL.i2sad) else o:m(0, 0, 0, .9 - f % 2 * .3, .9, .9 + f % 2 * .6, f < 5 and ZR or LAJ) end return R.duszek(o, { prog = .95 }) end
function L.pyl(dodaj, duszek, czas)
	if not widz then return end
	local a0, b0 = floor(widz.x / 7 + .5), floor(widz.y / 7 + .5)
	for a = a0 - 1, a0 + 1 do for b = b0 - 1, b0 + 1 do
		local h = (a * 53 + b * 97) % 19 local t = czas * (.16 + h * .009) + h local gora = h % 3 > 0
		local f = gora and 3 + (h + floor(czas * 6)) % 4 or floor(czas * 2 + h) % 3
		dodaj(duszek("i2pyl" .. f, platek, f), { x = a * 7 + sin(t * 2.3) * 2.2 + h % 5 - 2, y = b * 7 + cos(t * 1.7) * 2 + h % 3 }, gora and .2 + (t * 2.2) % 5 or 4.6 - (t * 1.1) % 4.4)
	end end
end

-- ---------- rzeczy krainy, głosy, tło ----------
local Rz = require(script.Parent.Pie2c)
for _, k in { "krata", "RUP", "RUPKOL", "rupiec", "oltarz", "SCHOWKI" } do L[k] = Rz[k] end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P3.MOWA, Rz.P3.KOT, Rz.P3.RADAK, Rz.Z3
L.GLOSY = require(script.Parent.Pie2g)
-- ---------- wielki piec ----------
for k, t in Bo.T do L.T[k] = t end
for k, f in Bo.POC do L.POC[k] = f end
L.SCENKI, L.SMIERC = Bo.SCENKI, Bo.SMIERC
for _, s in Bo.STANY do table.insert(L.STANY, s) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.BOSS, L.WEJ = Bo.BOSS, Bo.WEJ
L.RADA = Bo.RADA
return L
