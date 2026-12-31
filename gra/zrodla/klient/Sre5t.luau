--!native
--!optimize 2
-- CASTLE GRIMHOLD, finał: wygląd THE KEEP (król zrośnięty z zamkiem: most zwodzony to paszcza, okna to oczy, baszty to pięści), jego trzech wież, bąka z dachu, mebli i gruzu. Walka jest w Sre5b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local K = require(script.Parent.Sre5s)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, SW, ZL, ZC, ZJ, DY, DC, DJ = PAL.tusz, PAL.papier, PAL.s5swi, PAL.s5zlo, PAL.s5zloc, PAL.s5zloj, PAL.s5dyw, PAL.s5dywc, PAL.s5dywj
local A, C, J, G = PAL.s5mur, PAL.s5murc, PAL.s5murj, PAL.s5murg
local DR, DRC, DRJ, ST, SJ = PAL.s5dre, PAL.s5drec, PAL.s5drej, PAL.s5zel, PAL.s5zelj
local DA, DAC, DAJ = PAL.s5dac, PAL.s5dacc, PAL.s5dacj
local kr, tar, iks, lina, dus = H.kr, H.tar, H.iks, H.lina, H.d

-- blanki dookoła prostokąta
local function blanki(b, x, y, z, w, d, h, k) for i = -1, 1 do for q = -1, 1, 2 do b:m(x + i * (w / 2 - 1.4), y + q * (d / 2 - 1.2), z, 2.8, 2.4, h, k or A) if i == 0 then b:m(x + q * (w / 2 - 1.2), y, z, 2.4, 2.8, h, k or A) end end end end
-- stożkowy dach
local function dach(b, x, y, z, r, n, k, kj) for i = 0, n - 1 do kr(b, x, y, z + i * 2, r * (1 - i / n) + .8, 2.1, i % 2 == 0 and k or kj) end b:m(x, y, z + n * 2, 1.2, 1.2, 1.6, ZJ) end
-- okrągła baszta z blankami; du = dziury (spękana)
local function baszta(b, r, h, du) kr(b, 0, 0, 0, r + 1.6, 2, C) kr(b, 0, 0, 2, r, h - 2, A) for i = 0, 6 do local a = i * 2.4 + .5 b:m(cos(a) * r * .46, sin(a) * r * .46, 3 + (i * 3.7) % (h - 6), 1.8, 1.8, 1.3, i % 2 == 0 and J or C) end kr(b, 0, 0, h, r + 1.8, 2, J) if du then b:m(r * .3, -r * .42, h * .4, 1.2, 1.4, 5, INK) b:m(r * .14, -r * .5, h * .28, 1.2, .8, 3, INK) b:m(-r * .3, -r * .42, h * .62, 2.4, 1.4, 2, G) end end

-- dymek z komina, f = klatka
local function dym(b, x, y, z, f) for i = 0, 1 do local e = (f + i * 2) % 4 kr(b, x + e * .5, y, z + e * 2.2, 2.6 + e * .7, 1.8, PAL.s5kap) end end

-- an: stoi 4, idzie 8, most 4 (0 ciągnie łańcuch, 1 most na ziemi, 2 most w górę, 3 zatrzasnął), piesc 4 (lewa w górze, lewa w dole, prawa w górze, prawa w dole), oba 2, celuje 2, leje 3 (0 bierze zamach, 1-2 przechyla się), rzuca 3, skacze 3 (0 kuca, 1 leci, 2 ląduje), goscinny 2 (brama otwarta, macha), meble 4 (wszystko lata), oglusz 4, ryk 4, wali 4 (rozpada się), rosnie 4 (składa się z cegieł)
function M.zamek(rot, an, f)
	local o = R.model(rot, 2)
	local s, bob, prze, bok, zz, most, krata, oczy, nogi = 0, 0, 0, 0, 0, 86, 0, 1, 0 -- most: 86 zamknięty, 0 na ziemi; krata: jak wysoko; oczy 0 spokojne, 1 złe, 2 okiennice, 3 iksy, 4 wielkie, 5 wesołe
	local l, p, dl, skl = { -8, 12 }, { -8, 12 }, 11, 9 -- ręce {pochylenie, odchylenie}; dl = długość mostu; skl = ile już złożone
	local kw = { l = { -100, 40 }, p = { -60, 20 }, oczy = 0, gl = 4 }
	if an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(cos(f / 8 * 2 * pi)) * 1.6 bok = s * 4 l[1], p[1] = -8 + s * 26, -8 - s * 26 kw.gb = s * 8
	elseif an == "most" then most = ({ 74, 0, 34, 86 })[f + 1] dl = ({ 11, 36, 24, 11 })[f + 1] prze = ({ -13, 7, 0, -4 })[f + 1] l[1], p[1] = ({ 20, -30, 0, -10 })[f + 1], ({ 20, -30, 0, -10 })[f + 1] krata = ({ 2, 5, 5, 0 })[f + 1] kw.pysk = f == 1 and 1 or .3 kw.p = f == 1 and { -80, 30 } or { -165, 40 } zz = f == 3 and 1 or 0
	elseif an == "piesc" then l = ({ { -172, 18 }, { -34, 8 }, { -10, 12 }, { -10, 12 } })[f + 1] p = ({ { -10, 12 }, { -10, 12 }, { -172, 18 }, { -34, 8 } })[f + 1] prze = f % 2 == 0 and -6 or 9 bok = ({ 5, -6, -5, 6 })[f + 1] kw.pysk = f % 2 krata = 2 most = 76
	elseif an == "oba" then l, p = f == 0 and { -170, 14 } or { -40, 4 }, f == 0 and { -170, 14 } or { -40, 4 } prze = f == 0 and -9 or 12 kw.pysk = f kw.l = { -165, 40 } krata = 3 most = 66
	elseif an == "celuje" then oczy = 0 bok = f == 0 and -3 or -2 kw.p, kw.l = { -100, 10 + f * 8 }, { -40, 30 } kw.oczy = 1 l = { -60, 40 }
	elseif an == "leje" then bok = ({ -9, 10, 14 })[f + 1] prze = ({ 0, 6, 8 })[f + 1] l, p = { -20, 60 }, { -20, 60 } kw.gb = -bok kw.pysk = .8
	elseif an == "rzuca" then p = ({ { -186, 10 }, { -70, 4 }, { -20, 4 } })[f + 1] prze = ({ -12, 12, 6 })[f + 1] bok = ({ -6, 6, 2 })[f + 1] kw.pysk = f > 0 and 1 or 0 krata = 2
	elseif an == "skacze" then zz = ({ -3.6, 0, -2.6 })[f + 1] nogi = f == 1 and 1 or 0 l, p = f == 1 and { -30, 80 } or { -20, 30 }, f == 1 and { -30, 80 } or { -20, 30 } oczy = f == 1 and 4 or 1 most = f == 2 and 0 or 80 dl = f == 2 and 13 or 11 krata = f == 2 and 9 or 0 kw.pysk = f == 1 and 1 or .2 kw.l, kw.p = { -165, 50 }, { -165, 50 }
	elseif an == "goscinny" then most = 0 dl = 13 krata = 9 oczy = 5 l = { -150, 50 + f * 20 } bok = f * 3 kw.p = { -150, 30 + f * 24 } kw.oczy = 2
	elseif an == "meble" then most = 4 dl = 13 krata = 9 oczy = 4 zz = f % 2 * 1.4 bok = ({ -5, 4, 5, -4 })[f + 1] prze = f % 2 == 0 and -4 or 3 l, p = { -150, 40 + f % 2 * 20 }, { -150, 60 - f % 2 * 20 } kw.l, kw.p, kw.pysk = { -160, 40 }, { -160, 60 }, 1
	elseif an == "oglusz" then bok = ({ -12, -14, -12, -10 })[f + 1] prze = 6 oczy = 3 most = 26 dl = 13 krata = 4 l, p = { -6 + f % 2 * 6, 4 }, { -4, 4 } zz = -1.6 kw.oczy, kw.kor, kw.l, kw.p = 3, 2, { -20, 60 }, { -20, 60 }
	elseif an == "ryk" then prze = -8 + f % 2 * 3 most = 10 - f % 2 * 6 dl = 13 krata = 8 oczy = 1 l, p = { -140, 50 + f % 2 * 8 }, { -140, 50 - f % 2 * 8 } kw.l, kw.p, kw.pysk = { -165, 46 }, { -165, 46 }, 1
	elseif an == "wali" then bok = ({ 9, -13, 16, 0 })[f + 1] zz = ({ -1, -4, -8, -14 })[f + 1] oczy = 3 most = 0 dl = 13 krata = 9 l, p = { -20, 20 }, { -20, 70 } kw.l, kw.p, kw.pysk, kw.oczy = { -165, 60 }, { -165, 60 }, 1, 4 kw.gb = -bok
	elseif an == "rosnie" then skl = ({ 1, 3, 6, 9 })[f + 1] oczy = f == 3 and 4 or 2 kw.kor = 3 kw.pysk = 1 kw.l, kw.p = { -165, 46 }, { -165, 46 }
	else bob = ({ 0, .4, .8, .4 })[f + 1] kw.gl = f * 2 kw.l = { -70 - f % 2 * 24, 30 } l[2], p[2] = 12 + bob * 3, 12 + bob * 3 end
	-- nogi: przypory z cokołem
	for q = -1, 1, 2 do
		local u, h = -s * q * 4, max(0, s * q) * 3.4 + (nogi > 0 and 5 or 0)
		o:m(q * 7, u, h, 9.6, 12, 2.8, C) o:m(q * 7, u - .4, h + 2.6, 8.4, 10, 1.4, J) o:m(q * 7, u * .6, h + 3.6, 7.2, 8.4, 7 + min(0, zz) * .8, A) for i = -1, 1 do o:m(q * 7 + i * 2.8, u - 6.2, h, 1.8, 1.4, 1.8, SW) end o:m(q * 7 + 1.6, u * .6 - 4.3, h + 6, 2, .5, 1.3, C)
	end
	if skl < 2 then return dus(o, { prog = .5 }) end
	local t = o:at(0, 0, (9.6 + bob + zz) * .1, 0, 1, prze, bok)
	-- tułów: wielka brama
	t:m(0, 0, -1, 23.4, 16.4, 2.6, C) t:m(0, 0, 1.4, 22, 15, 19, A)
	for i = 0, 13 do local y, x = 2.4 + (i * 3.3) % 17, -9 + (i * 6.1) % 19 t:m(x, -7.5, y, 2.6, .5, 1.4, i % 3 == 0 and J or C) t:m(-x, 7.5, y, 2.6, .5, 1.4, i % 3 == 0 and J or C) for q = -1, 1, 2 do t:m(q * 11, x * .62, y, .5, 2.4, 1.4, i % 2 == 0 and J or C) end end
	for q = -1, 1, 2 do for i = 0, 5 do t:m(q * 10.6, -7.2, 1.6 + i * 3.1, 1.8 + i % 2 * 1.2, 1.4, 1.8, J) end end
	-- bluszcz i pranie z tyłu
	for i = 0, 8 do t:m(-9 + i % 3 * 1.7, 7.7, 2 + i * 1.9, 2.6, .8, 2.2, i % 2 == 0 and PAL.s5tra or PAL.s5trac) t:m(10.2 - i % 2 * 1.4, -7.7, 9 + i * 1.1, 1.7, .6, 1.6, i % 2 == 0 and PAL.s5tra or PAL.s5traj) end
	lina(t, -6, 8.4, 15, 8, 8.4, 15, 1.4, 8, .5, SW) for i = 0, 3 do t:m(-3.6 + i * 3, 8.5, 10.4, 2.2, .5, 3.4, ({ PAP, DY, PAL.s5noc, PAL.s5roz })[i + 1]) end
	-- brama: gardziel, dywan-język, krata-zęby
	t:m(0, -7.2, 0, 14.6, 1.6, 11.6, J) t:m(0, -7.2, 11.4, 10.6, 1.6, 1.8, J) t:m(0, -7.7, 0, 12, 1.2, 10.4, INK) t:m(0, -7.7, 10, 8.4, 1.2, 1.4, INK) t:m(0, -8.1, 0, 5.4, .8, 1.2 + krata * .3, DC) if krata > 3 then t:m(0, -8, 3.6, 4, .5, 3.4, PAL.s5ogj) t:m(0, -8.3, 3.6, 2, .5, 2, PAP) end
	for i = -2, 2 do local h = 9.6 - krata t:m(i * 2.4, -8.5, 10.8 - h, 1, .7, h, ST) t:m(i * 2.4, -8.6, 10 - h, 1.3, .9, 1.4, SJ) end if krata < 6 then for i = 0, 1 do t:m(0, -8.7, 4.6 + i * 3.4 + krata * .6, 11, .6, .8, ST) end end
	-- most zwodzony: dolna szczęka
	local m = t:at(0, -.86, 0, 0, 1, -most) m:m(0, -dl / 2, -.6, 12.6, dl, 1.6, DR) for i = -2, 2 do m:m(i * 2.5, -dl / 2, .9, .4, dl - .6, .3, DRC) end for i = 0, max(1, floor(dl / 9)) do m:m(0, -2 - i * (dl - 4) / max(1, floor(dl / 9)), -.9, 13.4, 1.6, 2.3, ST) end for i = -2, 2 do m:m(i * 2.4, -dl + .6, .9, 1.2, 1.2, 2.2, PAP) end
	if most > 60 then for i = -1, 1, 2 do m:m(i * 3.4, -dl * .62, -1.2, 1.5, 1.5, .5, ZL) end m:m(0, -dl * .4, -1.2, 7.4, 1.2, .5, INK) end -- na zamkniętym moście widać złośliwy uśmiech
	if skl < 4 then return dus(o, { prog = .5 }) end
	for q = -1, 1, 2 do local ex, ez = q * 7.4, 9.6 local r = math.rad(most) local hx, hy, hz = q * 6, -8.6 - cos(r) * dl, sin(r) * dl if most < 60 then lina(t, ex, -8.4, ez, hx, hy, hz, 1, min(12, 5 + floor(dl / 4)), 1, ST, SJ) else t:m(ex, -8.4, ez - 1, 1.6, 1, 2.4, ST) end end
	-- okna-oczy z donicami i herb zamiast nosa
	for q = -1, 1, 2 do local x = q * 5.6
		t:m(x, -7.6, 13, 6, 1, 6.2, J) t:m(x, -8, 13.6, 4.8, .8, 5, oczy == 2 and DR or oczy == 3 and INK or PAL.s5okn)
		if oczy == 2 then t:m(x, -8.3, 13.6, .5, .5, 5, DRC) elseif oczy == 3 then iks(t, x, -8.5, 14.6, 3.4) elseif oczy == 5 then t:m(x, -8.4, 15, 3.6, .4, 1, INK) t:m(x - 1.6, -8.4, 14.4, .9, .4, 1, INK) t:m(x + 1.6, -8.4, 14.4, .9, .4, 1, INK)
		else local z = oczy == 4 and 1.6 or 2.4 t:m(x - q * (oczy == 1 and .7 or 0), -8.4, 14.8 + (oczy == 4 and .5 or 0), z, .4, z + .4, INK) t:m(x - q * .7 + .5, -8.7, 16.2, .7, .3, .8, PAP) end
		if oczy ~= 2 then t:at(x * .1, -.86, 1.94, 0, 1, 0, oczy == 1 and -q * 17 or oczy == 0 and -q * 6 or q * 12):m(0, 0, -.8, 7, 1.6, 1.7, C) end
		t:m(x, -8.8, 12, 6, 1.8, 1.4, DRJ) for i = -1, 1 do t:m(x + i * 1.9, -9, 13.2, 1.3, 1.2, 1.2, i == 0 and ZJ or DY) end
	end
	t:m(0, -7.8, 13.4, 3, .7, 3.6, DY) t:m(0, -7.8, 12.6, 1.6, .7, 1, DY) t:m(0, -8.1, 14.6, 1.5, .4, 1.2, ZL)
	-- góra: blanki, narożne wieżyczki, komin
	t:m(0, 0, 20.2, 23.6, 16.6, 1.8, J) blanki(t, 0, 0, 22, 23.6, 16.6, 3.2)
	for q = -1, 1, 2 do local w = t:at(q * 1.12, -.6, 1.4) kr(w, 0, 0, 0, 4, 1.6, C) kr(w, 0, 0, 1.4, 6.6, 9, A) w:m(q * .4, -3.4, 5, 1.3, .6, 3, INK) kr(w, 0, 0, 10.2, 7.8, 1.6, J) dach(w, 0, 0, 11.6, 7.6, 4, DA, DAJ) end
	t:m(7.6, 4.6, 21, 3.4, 3.4, 7, PAL.s5brj) t:m(7.6, 4.6, 27.6, 4.2, 4.2, 1.2, PAL.s5bru) if an ~= "wali" then dym(t, 7.6, 4.6, 29, f) end
	-- pięści: baszty na łańcuchach
	if skl > 5 then for q = -1, 1, 2 do
		local r = q < 0 and l or p local a = t:at(q * 1.26, .02, 1.6, 0, 1, r[1], -q * r[2]) kr(a, 0, 0, -2, 6.4, 4, C) kr(a, 0, 0, -6.4, 4.6, 5, ST) kr(a, 0, 0, -5, 5.2, 1.2, SJ)
		kr(a, 0, 0, -14.6, 8, 8.4, A) kr(a, 0, 0, -8.2, 9.2, 1.8, J) a:m(0, -4.1, -12.6, 1.4, .6, 3, INK) a:m(q * 2.8, -2.6, -11, 1.8, 1.8, 1.4, J) kr(a, 0, 0, -16.4, 9.4, 2, J) for i = 0, 5 do local u = i * pi / 3 a:m(cos(u) * 3.6, sin(u) * 3.6, -18.8, 2.4, 2.4, 2.6, A) end
	end end
	if skl < 8 then return dus(o, { prog = .52 }) end
	-- donżon z królem na szczycie i flaga
	t:m(0, 1.6, 21, 12.4, 10.6, 7, A) t:m(0, -3.9, 23, 1.6, .5, 3, INK) t:m(-4, -3.9, 25, 2.4, .5, 1.3, J) t:m(0, 1.6, 27.6, 14, 12, 1.6, J) blanki(t, 0, 1.6, 29.2, 14, 12, 2.4)
	t:m(-9, 5, 21, 1.2, 1.2, 17, ZC) local fa = an == "oglusz" and -3 or f % 2 * .6 local fl = t:at(-.9, .5, 0, 58) fl:m(0, 4.6, 32.6 + fa, .6, 8, 5, DY) fl:m(0, 9, 33 + fa * 1.8, .6, 2, 1.6, DY) fl:m(0, 9, 35.6 + fa * 1.8, .6, 2, 1.6, DY) fl:m(0, 4.6, 34 + fa, .9, 3, 2, ZL) t:m(-9, 5, 38, 2, 2, 1.6, ZJ)
	K.kocur(t:at(0, .06, 2.9, 0, .74, 0, 0), kw)
	if an == "oglusz" then for i = 0, 3 do local a = i * pi / 2 + f * .4 t:m(cos(a) * 11, sin(a) * 8, 38 + i % 2 * 2, 2.2, 2.2, 2.2, i % 2 == 0 and ZJ or PAP) end end
	return dus(o, { prog = .55 })
end

-- ---------- trzy wieże: 1 łuczników, 2 zupy, 3 zapasowych dachów. an "stoi" 4 (spękana od połowy życia: "peka" 4) ----------
local function wieza(nr) return function(_, an, f)
	local o = R.model(45, 1.9) local z = ({ 0, .3, .6, .3 })[f + 1]
	for q = -1, 1, 2 do kr(o, q * 3.4, -.6, 0, 4, 2.4, C) o:m(q * 3.4, -2.6, 0, 3, 1.4, 1.2, SW) end -- stópki
	local b = o:at(0, 0, .18 + z * .06) baszta(b, 9.4, 19, an == "peka")
	b:m(0, -5, 3, 4.4, .8, 5.4, J) b:m(0, -5.4, 3, 3.2, .6, 4.4, DR) b:m(1, -5.8, 5, .6, .4, .6, ZL)
	for i = 0, 5 do local a = i * pi / 3 + .3 b:m(cos(a) * 4.8, sin(a) * 4.8, 21, 2.6, 2.6, 2.6, A) end
	if nr == 1 then
		b:m(0, -5.6, 9.6, 5, .6, 7, DY) b:m(0, -5.9, 12, 2.6, .4, 2, ZL) for q = -1, 1, 2 do b:m(q * 1.7, -5.6, 8.4, 1.6, .6, 1.4, DY) end
		for q = -1, 1, 2 do local m = b:at(q * .26, -.12, 2.1 + (f + q) % 2 * .06) m:m(0, 0, 0, 3.4, 3, 3.4, DA) m:m(0, -.1, 3, 3.6, 3.2, 2.8, PAL.s5mys) for u = -1, 1, 2 do tar(m, u * 1.6, 0, 6.2, 2, .7, PAL.s5mys) m:m(u * .8, -1.8, 4.2, .6, .4, .8, INK) end m:m(0, -2, 3.6, .8, .6, .6, PAL.s5roz) local l = m:at(0, -.3, .24, 0, 1, 0, q * 12) l:m(0, 0, -3, .8, .8, 6.4, DRC) l:m(0, -.9, -.2, .5, 3, .5, SW) l:m(0, .7, -2.6, .3, .3, 5.6, PAP) end
	elseif nr == 2 then
		kr(b, 0, 0, 21, 9.4, 1.4, ST) kr(b, 0, 0, 22.2, 11, 4.6, PAL.s5zelc) kr(b, 0, 0, 26.6, 12, 1.2, ST) kr(b, 0, 0, 27.4, 9.6, .8, PAL.s5zie) for i = 0, 2 do local a = i * 2.1 + f * .5 kr(b, cos(a) * 2.6, sin(a) * 2.6, 28, 1.6 + (i + f) % 2 * .6, .9, PAL.s5ziej) end
		b:at(.3, 0, 2.7, f * 20, 1, 24):m(0, 0, 0, 1.2, 1.2, 9, DRJ) for q = -1, 1, 2 do b:m(q * 6.2, 0, 23.6, 1.4, 3, 1.6, SJ) end dym(b, -1, 1, 30, f) b:m(-2.6, -4.6, 11, 1.2, 1.4, 3.6, DRJ) kr(b, -2.6, -5, 9.6, 2.6, 2, DRJ) b:m(2.4, -4.8, 10, 3, .6, 3.4, PAP)
	else
		dach(b, 0, 0, 21, 12.4, 6, DA, DAJ) local k = b:at(0, 0, 2.2, f * 22) for i = 0, 2 do k:m(cos(i * 2.1) * 5, sin(i * 2.1) * 5, 0, 1.8, 1.8, 1.4, ZJ) end b:at(-.52, -.36, 0, 20):m(0, 0, 0, 1, 1, 0, DA) dach(b, 4.8, -5.4, 0, 5.4, 3, DY, DJ) b:m(0, -5.2, 12, 2, .6, 3.4, INK)
	end
	return dus(o, { prog = .5 })
end end
M.wieza = { wieza(1), wieza(2), wieza(3) }

-- ---------- pociski i ozdoby ----------
-- bąk: dach baszty czubkiem w dół; f 0-3 wiruje, 4-5 kiwa się
function M.bak(f)
	local o = R.model(45 + f * 23, 2.1) local b = o:at(0, 0, .1, 0, 1, f > 3 and (f * 2 - 9) * 16 or 4, f > 3 and 8 or -4)
	b:m(0, 0, 0, 1.4, 1.4, 1.8, ZJ) for i = 0, 5 do kr(b, 0, 0, 1.6 + i * 2, 2 + i * 2.1, 2.1, i % 2 == 0 and DA or DAJ) end kr(b, 0, 0, 13.6, 13.4, 2.4, J) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 5, sin(a) * 5, 16, 2.8, 2.8, 2.4, i % 2 == 0 and A or C) end
	if f < 4 then for i = 0, 2 do local a = i * 2.1 + f kr(b, cos(a) * 8.4, sin(a) * 8.4, 8 + i * 2.4, 1.4, .7, PAP) end end return dus(o, { prog = .5 })
end
-- strzała spadająca z góry
function M.strzala(f) local o = R.model(45, 1.7) if f == 0 then o:m(0, 0, 0, 1.1, 1.1, 12, DRJ) o:m(0, 0, -1.6, 1.8, 1.8, 2.4, SJ) for q = -1, 1, 2 do o:m(q * 1, 0, 10, 1.2, .5, 3.4, DY) end else local b = o:at(0, 0, 0, 0, 1, 10, 14) b:m(0, 0, 0, 1.1, 1.1, 8, DRJ) for q = -1, 1, 2 do b:m(q * 1, 0, 6, 1.2, .5, 3.4, DY) end end return dus(o, { prog = .5, hatch = false }) end
-- kropla zupy
function M.zupa(f) local o = R.model(45, 1.7) kr(o, 0, 0, 0, 4.4 + f % 2 * .5, 3.4, PAL.s5zie) kr(o, 0, 0, 3, 3, 1, PAL.s5ziej) o:m(-1, -1.8, 1.6, 1, .5, 1, PAP) o:m(1.4, -1.4, .8, 1.4, 1, 1.4, f % 2 == 0 and DY or ZJ) return dus(o, { prog = .55, hatch = false }) end
-- meble: 0 krzesło, 1 poduszka, 2 garnek, 3 książka, 4 but, 5 tort, 6 lampa, 7 beczułka soku; k większe
local MEB = {
	function(b) b:m(0, 0, 0, 5, 5, 1, DRJ) b:m(0, 2.2, 1, 5, 1, 5, DR) for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 2, p * 2, -3, 1, 1, 3, DR) end end b:m(0, -.2, 1, 4, 3.8, .8, DY) end,
	function(b) b:m(0, 0, 0, 5.6, 5.6, 2.4, DY) b:m(0, 0, .6, 6.2, 6.2, 1.2, DJ) for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 3, p * 3, .6, 1, 1, 1.2, ZJ) end end end,
	function(b) kr(b, 0, 0, 0, 5.6, 4, ST) kr(b, 0, 0, 3.8, 6.4, .9, SJ) for q = -1, 1, 2 do b:m(q * 3.6, 0, 2.4, 1.2, 2, 1, SJ) end end,
	function(b) b:m(0, 0, 0, 5, 6.4, 2.2, DA) b:m(.4, 0, .5, 4.8, 5.8, 1.2, PAP) b:m(0, 0, 2.2, 2, 2.4, .3, ZJ) end,
	function(b) b:m(0, 0, 0, 3, 6, 2.2, DR) b:m(0, 1.6, 2, 3, 2.8, 4, DRJ) b:m(0, 1.6, 5.6, 3.6, 3.4, 1, SW) end,
	function(b) kr(b, 0, 0, 0, 6.4, 2.4, PAL.s5roz) kr(b, 0, 0, 2.4, 4.6, 2, PAP) kr(b, 0, 0, 4.4, 1.4, 1.4, PAL.czer) end,
	function(b) kr(b, 0, 0, 0, 4, 1, ZC) b:m(0, 0, 1, 1, 1, 4, ZL) kr(b, 0, 0, 4.6, 5, 3, PAL.s5okn) kr(b, 0, 0, 7.4, 3, .9, ZL) end,
	function(b) H.walec(b, 0, 0, 2.4, 5, 6.4, DR) for q = -1, 1, 2 do H.walec(b, q * 2, 0, 2.4, 5.6, .9, ZL) end tar(b, 0, -2.9, 2.4, 2.4, .4, PAL.s5ogj) end,
}
function M.mebel(i, f, k) local o = R.model(45 + f * 45, k or 1.55) MEB[i](o:at(0, 0, .3, 0, 1, f * 22, f * 16 - 24)) return dus(o, { prog = .5, hatch = false }) end
-- kamień ze ściany; f = który
function M.cegla(f) local o = R.model(45 + f * 31, 1.8) o:at(0, 0, .1, f * 40, 1, f * 45):m(0, 0, 0, 5, 3.4, 3, ({ A, C, J, DAJ })[f % 4 + 1]) return dus(o, { prog = .5, hatch = false }) end
-- kupa gruzu, na której na końcu siedzi król
function M.gruz(f)
	local o = R.model(45, 2.7) for i = 0, 26 do local a = i * 2.4 local r = 3 + (i * 1.7) % 13 local h = max(1.4, 9 - r * .56) o:at(cos(a) * r * .1, sin(a) * r * .1, 0, i * 37):m(0, 0, 0, 5.4 + i % 3, 4.4, h, ({ A, C, J, A })[i % 4 + 1]) end
	o:at(1.1, -.5, .2, 30, 1, 40, 20):m(0, 0, 0, 12, 9, 1.6, DR) dach(o:at(-1.2, -.4, .2, 0, 1, 26, -30), 0, 0, 0, 7.6, 4, DA, DAJ) o:at(.4, -1.3, .3, 0, 1, -20):m(0, 0, 0, 4.4, 1, 6, PAL.s5okn) o:at(-.3, 1, .6, 0, 1, 14, 12):m(0, 0, 0, 1.2, 1.2, 14, ZC) o:at(-.3, 1.4, 1.5, 0, 1, 14, 12):m(0, 0, 0, .6, 7, 4.6, DY) for i = 0, 4 do o:m(-8 + i * 4, -10 + i % 2 * 2, 0, 1.4, 1.4, 1, PAL.s5traj) end
	return dus(o, { prog = .5 })
end
-- znaczek "tu jest kotek", gdy zasłania go zamek: sama ramka z uszami
function M.gdzie(f) local o, z = R.model(45, 1.9), f % 2 * .6 local A_, J_ = PAL.rudy, PAP for q = -1, 1, 2 do o:m(q * 4, 0, z, 1.6, 1, 8, A_) o:m(q * 3.4, 0, z + 8.6, 2.6, 1, 1.8, A_) o:m(q * 3.8, 0, z + 10.2, 1.4, 1, 1.4, A_) o:m(q * 1.8, 0, z + 3.4, 1.4, 1, 2, J_) end o:m(0, 0, z, 9, 1, 1.6, A_) o:m(0, 0, z + 7.2, 9, 1, 1.6, A_) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
-- wrota do cesarstwa słońca: trzy ramiona wiru w złotym słońcu; f 0-7 kręci się, k = 1..3 jak bardzo otwarte
function M.wir(f, k)
	local o = R.model(45, 2.5) local r = ({ 6, 13, 21 })[k] local z = r * .56 + 1
	for i = 0, 11 do local a = i * pi / 6 + f * pi / 48 for e = 0, k - 1 do o:m(cos(a) * r * (.56 + e * .07), .8, z + sin(a) * r * (.56 + e * .07) - .8, 2.2 - e * .5, .8, 2.2 - e * .5, i % 2 == 0 and ZJ or PAL.s5ogj) end end
	tar(o, 0, 1, z, r * 1.08, .8, ZC) tar(o, 0, .6, z, r * .98, .8, ZL) tar(o, 0, .2, z, r * .84, .8, PAL.s5fioc)
	for j = 0, 2 do for i = 0, 9 do local e = i / 10 local a = j * 2.094 + i * .32 - f * pi / 12 local u, w = r * .37 * (1 - e), r * (.13 - e * .05) o:m(cos(a) * u, -.4 - e * .8, z + sin(a) * u - w / 2, w, .7, w, ({ ZL, PAL.s5fioj, PAL.s5ogj })[j + 1]) end end
	tar(o, 0, -1.5, z, r * .16, .6, PAP)
	return dus(o, { prog = .9, hatch = false })
end

M.POC = { s5strzT = M.strzala, s5kzupa = M.zupa, s5cegla = M.cegla, s5gruz = M.gruz, s5bakL = M.bak, s5swiat = K.pusto }
M.ILE = { s5strzT = 2, s5kzupa = 2, s5cegla = 4, s5gruz = 1, s5bakL = 4, s5swiat = 1 }
for k = 1, 3 do M.POC["s5wir" .. k] = function(f) return M.wir(f, k) end M.ILE["s5wir" .. k] = 8 end
-- Grimalkin i jego pies w scenkach: s5g<poza><kierunek>, s5p<poza><kierunek>
local Pu = require(script.Parent.Pustynia)
for _, an in { "stoi", "idzie", "mowi", "smieje", "czaruje", "ciagnie", "patrzy" } do for r = 0, 7 do M.POC[`s5g{an}{r}`] = function(f) return Pu.grimalkin(r * 45, an, f) end M.ILE[`s5g{an}{r}`] = 0 end end
for _, an in { "stoi", "idzie", "zapiera", "siedzi" } do for r = 0, 7 do M.POC[`s5p{an}{r}`] = function(f) return Pu.pies(r * 45, an, f) end M.ILE[`s5p{an}{r}`] = 0 end end
for i = 1, 8 do M.POC["s5meb" .. i] = function(f) return M.mebel(i, f) end M.ILE["s5meb" .. i] = 4 end
for i = 1, 3 do M.POC["s5mebW" .. i] = function(f) return M.mebel(({ 1, 6, 8 })[i], f, 3) end M.ILE["s5mebW" .. i] = 4 end
local stw = { s5lucz = { "stoi", 4, tempo = 8 } }
M.WYG = {
	s5zamcz = { f = M.zamek, n = { stoi = 4, idzie = 8, most = 4, piesc = 4, oba = 2, celuje = 2, leje = 3, rzuca = 3, skacze = 3, goscinny = 2, meble = 4, oglusz = 4, ryk = 4, wali = 4, rosnie = 4 }, osiem = true, nie = { wali = true, rosnie = true } },
	s5bak = { f = function(_, _, f) return M.bak(f) end, n = { stoi = 4 } },
}
for i = 1, 3 do M.WYG["s5wiez" .. i] = { f = M.wieza[i], n = { stoi = 4, peka = 4 }, st = stw } end
return M
