--!native
--!optimize 2
-- JINGLES THE JESTER: wygląd błazna, jego berła, pudełek i rekwizytów. Zachowanie jest w Sre5p2b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local Mz = require(script.Parent.Sre5m)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZC, ZJ, DY, DC, DJ = PAL.s5zlo, PAL.s5zloc, PAL.s5zloj, PAL.s5dyw, PAL.s5dywc, PAL.s5dywj
local FI, FC, FJ, ZE, EC, EJ = PAL.s5fio, PAL.s5fioc, PAL.s5fioj, PAL.s5zie, PAL.s5ziec, PAL.s5ziej
local FU, FB, SJ, DR = PAL.s5kor, PAL.s5swi, PAL.s5zelj, PAL.s5dre
local kr, tar, oko, iks, dus = H.kr, H.tar, H.oko, H.iks, H.d

local function dzwonek(o, x, y, z, k) k = k or 1 kr(o, x, y, z, 2 * k, 1.5 * k, ZL) o:m(x, y, z + 1.4 * k, 1 * k, 1 * k, .6 * k, ZJ) o:m(x, y - .9 * k, z + .1, .5 * k, .4 * k, .8 * k, INK) end
-- maska: sm = smutna (dzień na opak), inaczej wesoła
local function maska(h, y, sm) h:m(0, y, .6, 7.4, .9, 6, sm and SJ or ZJ) h:m(0, y, .1, 5, .9, 7, sm and SJ or ZJ) for q = -1, 1, 2 do h:at(q * .17, (y - .5) * .1, .42, 0, 1, 0, q * (sm and 20 or -14)):m(0, 0, -.7, 2.1, .4, 1.4, INK) end if sm then h:m(0, y - .6, 2, 3, .4, .7, INK) for q = -1, 1, 2 do h:m(q * 1.9, y - .6, 1.2, .8, .4, 1.1, INK) end h:m(1.8, y - .8, 2.6, .7, .4, 1.1, PAL.s5noc) else h:m(0, y - .6, 1.4, 3, .4, .8, INK) for q = -1, 1, 2 do h:m(q * 1.9, y - .6, 1.9, .8, .4, 1.1, INK) end end end
-- głowa łasicy w trójrogiej czapce; mina: nil uśmiech, "x" nokaut, "o" zdziwiony, "ha" śmiech; ma: nil, true smutna maska, false wesoła
local function glowa(h, m, mina, ma, mach)
	mach = mach or 0
	h:m(0, 0, 0, 7, 5.8, 5, FU) h:m(0, -2.2, -.2, 5.2, 2.6, 3.4, FB) h:m(0, -4.2, .4, 3, 2.4, 2, FB) h:m(0, -5.5, 1.6, 1.4, .7, 1, INK) for q = -1, 1, 2 do h:m(q * 3.6, .2, 2.4, 1, 2, 2.4, FU) h:m(q * 1.7, -3.5, .6, 1.2, .5, 1.2, DY) end
	if ma ~= nil then maska(h, -5.6, ma) else
		for q = -1, 1, 2 do if mina == "x" then iks(h, q * 1.8, -3.5, 3.3, 1.8) else oko(h, q * 1.8, -3.1, 2.3, 1.8, 2.2, m) end h:at(q * .18, -.32, .5, 0, 1, 0, q * (mina == "o" and 12 or -14)):m(0, 0, 0, 2.2, .5, .6, DR) end
		if mina == "ha" then h:m(0, -4.6, -1.4, 3.2, 2, 1.8, INK) h:m(0, -5.2, -1.3, 2, 1, .6, PAL.s5roz) elseif mina == "o" then h:m(0, -5.4, -.6, 1.2, .5, 1.2, INK) else h:m(0, -5.4, 0, 2.6, .4, .5, INK) for q = -1, 1, 2 do h:m(q * 1.6, -5.1, .4, .6, .4, .6, INK) end end
	end
	-- czapka
	h:m(0, .2, 4.6, 7.6, 6.4, 1.2, ZL) h:m(-1.9, .2, 5.6, 3.8, 6, 1.6, FI) h:m(1.9, .2, 5.6, 3.8, 6, 1.6, ZE)
	for q = -1, 1, 2 do local r = h:at(q * .28, .02, .66, 0, 1, 0, q * (38 + mach * q)) r:m(0, 0, 0, 2.6, 3, 3, q < 0 and FI or ZE) local s = r:at(0, 0, .28, 0, 1, 0, q * 44) s:m(0, 0, 0, 2, 2.2, 2.8, q < 0 and FC or EC) dzwonek(s, 0, 0, 2.6) end
	local r = h:at(0, .14, .68, 0, 1, -24 + mach * .5) r:m(0, 0, 0, 2.8, 2.8, 3, DY) local s = r:at(0, 0, .28, 0, 1, -46) s:m(0, 0, 0, 2.2, 2, 2.8, DC) dzwonek(s, 0, 0, 2.6)
end
M.glowa = glowa
-- berło z własną główką: rysowane wzdłuż -y
local function berlo(w, mina) w:m(0, -3.4, -.6, 1.1, 11, 1.1, ZL) for i = 0, 2 do w:m(0, -.4 - i * 3, -.7, 1.4, .8, 1.4, i % 2 == 0 and DY or FI) end local h = w:at(0, -.98, 0, 0, .46, -90) h:m(0, 0, -1.4, 6, 5, 1.6, ZL) glowa(h, false, mina or "ha") end

-- JINGLES. an: stoi 4, idzie 8 (w podskokach), przod 3 (berło w przód), tyl 3 (berło za siebie), maska 4 (0-1 smutna, 2-3 wesoła), rzuca 3, zongl 4, uklon 3, oglusz 4 (spodnie w dole), tort 3, krzyk 4 (śmiech), kreci 4 (berło młynkiem), szczud 4 (na szczudłach; 0-1 lewa, 2-3 prawa), pada 3
function M.jingles(rot, an, f)
	local o = R.model(rot, 2.15)
	local s, z, prze, mina, ma, mach, sk, bk = 0, 0, 0, nil, nil, 0, 0, 0
	local rl, rp, bl, bp, b1, brw = -20, -40, 14, 10, "ha", nil
	local gacie, tort, wys = false, false, 0
	if an == "idzie" then s = sin(f / 8 * 2 * pi) z = abs(cos(f / 8 * 2 * pi)) * 2.6 prze = 6 mach = s * 14 rl, rp = s * 50 - 10, -s * 40 - 30 bk = s * 5
	elseif an == "przod" then prze = ({ -16, 28, 16 })[f + 1] rp = ({ -190, -70, -60 })[f + 1] rl = ({ 40, 60, 40 })[f + 1] mach = -prze mina = f > 0 and "ha" or nil
	elseif an == "tyl" then prze = ({ 10, -20, -12 })[f + 1] rp = ({ -120, 70, 60 })[f + 1] rl = -60 mach = -prze sk = ({ 0, 30, 20 })[f + 1]
	elseif an == "kreci" then rp = -90 rl = 30 sk = f * 6 - 9 mach = f % 2 * 8
	elseif an == "maska" then ma = f < 2 z = f % 2 * .6 rl, rp = -150 + f % 2 * 8, -150 + f % 2 * 8 bl, bp = 46, 46 prze = -6
	elseif an == "rzuca" then prze = ({ -14, 22, 10 })[f + 1] rl = ({ -190, -60, -30 })[f + 1] rp = 20 mach = -prze
	elseif an == "zongl" then rl, rp = ({ -100, -70, -50, -70 })[f + 1], ({ -50, -70, -100, -70 })[f + 1] bl, bp = 24, 24 mach = f % 2 * 6 z = f % 2 * .8 b1 = nil
	elseif an == "uklon" then prze = ({ 20, 62, 74 })[f + 1] rl, rp = ({ -40, -150, -160 })[f + 1], ({ 0, 40, 50 })[f + 1] bl, bp = 30, 30 mach = 20
	elseif an == "oglusz" then gacie = true mina = "o" rl, rp = 10, 10 bl, bp = 40 + f % 2 * 10, 40 + f % 2 * 10 prze = 4 bk = ({ -3, 0, 3, 0 })[f + 1]
	elseif an == "tort" then tort = true rl, rp = ({ -150, -170, -60 })[f + 1], ({ -150, -170, -60 })[f + 1] prze = ({ -6, -14, 22 })[f + 1] b1 = nil mina = "ha"
	elseif an == "krzyk" then prze = -14 mina = "ha" rl, rp = -30, -120 mach = f % 2 * 16 - 8 z = f % 2 * .8
	elseif an == "szczud" then wys = 13 bk = f < 2 and -9 or 9 rl, rp = -60, -60 bl, bp = 50, 50 mach = bk mina = f % 2 == 0 and "ha" or nil
	elseif an == "pada" then mina = "x" if f == 0 then bk = 16 rl, rp = -160, -120 bl, bp = 60, 60 z = 1 else prze = 0 end
	else z = ({ 0, .5, 1, .5 })[f % 4 + 1] mach = z * 5 rl, rp = -14 - z * 6, -44 bk = ({ -2, 0, 2, 0 })[f + 1] end
	if an == "pada" and f > 0 then -- leży na plecach, nogi w górze
		local b = o:at(0, .3, .32 + (f == 1 and .1 or 0), 0, 1, -88) b:m(-1.6, 0, 0, 3.2, 5, 6, FI) b:m(1.6, 0, 0, 3.2, 5, 6, ZE) for q = -1, 1, 2 do local n = b:at(q * .18, 0, 0, 0, 1, 66 + (f + q) % 2 * 16) n:m(0, 0, -5, 1.8, 1.8, 5, q < 0 and ZE or FI) n:m(0, -1.2, -6.4, 2.2, 4.4, 1.6, DY) dzwonek(n, 0, -3.4, -6.2, .8) local a = b:at(q * .34, 0, .5, 0, 1, 0, -q * 78) a:m(0, 0, -5, 1.7, 1.7, 5.2, q < 0 and FI or ZE) a:m(0, 0, -6.6, 2, 2, 1.8, PAP) end
		kr(b, 0, 0, 5.8, 8, .8, ZL) glowa(b:at(0, 0, .66, 0, 1, 24), false, "x") Mz.gwiazdki(o, 12, f * 2, 5) return dus(o, { prog = .5 })
	end
	-- nogi: cienkie, w dwóch barwach, buty z zakręconym noskiem
	local g0 = o
	if wys > 0 then local lewa = f < 2 for q = -1, 1, 2 do local gora = (q < 0) == lewa and (f % 2 == 0 and 5 or 2) or 0 o:m(q * 3, gora > 0 and -2 or 1, gora, 1.4, 1.4, wys + 2, DR) o:m(q * 3, gora > 0 and -2 or 1, gora, 2, 2, 1, ZC) for i = 0, 2 do o:m(q * 3, gora > 0 and -2 or 1, gora + 3 + i * 4, 1.6, 1.6, 1.2, i % 2 == 0 and DY or PAP) end end end
	for q = -1, 1, 2 do local u, w = -s * q * 2.8, max(0, s * q) * 3 local x = wys > 0 and q * 2.6 or q * 1.8 g0:m(x, u * .5, wys + 1.4 + w, 1.8, 1.8, 5 + z, q < 0 and ZE or FI) g0:m(x, u - .8, wys + w, 2.2, 4, 1.6, DY) g0:m(x, u - 3, wys + w + .6, 1.6, 1, 1.8, DY) dzwonek(g0, x, u - 3.2, wys + w + 2.2, .7) if gacie then g0:m(x, 0, wys + 1.4, 2.8, 2.8, 1.8, q < 0 and FI or ZE) end end
	local b = g0:at(0, 0, (wys + 5.8 + z) * .1, sk, 1, prze, bk)
	if gacie then b:m(0, 0, -1.4, 6.6, 5.4, 3, PAP) for i = 0, 3 do b:m(-2.2 + i * 1.5, -2.8, -.9 + i % 2 * 1.2, .9, .3, .9, DJ) end b:m(0, 0, 1.4, 6.8, 5.6, .5, DJ) end
	b:m(-1.6, 0, gacie and 1.6 or 0, 3.2, 5, gacie and 4.6 or 6.2, FI) b:m(1.6, 0, gacie and 1.6 or 0, 3.2, 5, gacie and 4.6 or 6.2, ZE) b:m(-1.6, -2.6, 2.4, 1.6, .4, 1.6, EJ) b:m(1.6, -2.6, 3.6, 1.6, .4, 1.6, FJ) if not gacie then b:m(0, 0, .4, 6.8, 5.4, .9, ZL) end
	-- kołnierz w zęby z dzwonkami
	for i = 0, 5 do local a = i * pi / 3 + .52 b:at(cos(a) * .3, sin(a) * .26, .62, math.deg(a) + 90, 1, 28):m(0, 0, -1.6, 2.6, .8, 2.6, i % 2 == 0 and DY or ZJ) end kr(b, 0, 0, 5.8, 6.6, .9, ZL)
	for q = -1, 1, 2 do dzwonek(b, q * 3, -2.6, 4, .7) end
	local h = b:at(0, 0, .68, -sk * .6, 1, -prze * .7 + (an == "uklon" and 20 or 0), -bk * .6) glowa(h, an == "stoi" and f == 3, mina, ma, mach)
	-- ręce w bufiastych rękawach
	local function rk(q, r, bo) local a = b:at(q * .36, 0, .5, 0, 1, r, -q * bo) kr(a, 0, 0, -1.6, 3.2, 2.4, q < 0 and ZE or FI) a:m(0, 0, -4.4, 1.5, 1.5, 3.4, q < 0 and FI or ZE) a:m(0, 0, -6, 2, 2, 1.8, PAP) return a:at(0, 0, -.54) end
	local l, p = rk(-1, rl, bl), rk(1, rp, bp)
	if tort and f < 2 then for _, u in { l, p } do u:m(0, 0, -.9, 4.4, 4.4, .8, PAL.s5chlc) u:m(0, 0, -2.2, 3.8, 3.8, 1.5, PAP) u:m(0, 0, -2.8, 1, 1, .8, DY) end
	elseif b1 and not gacie then
		if an == "maska" then berlo(l:at(0, 0, 0, 0, 1, -rl - prze - 88), ma and "o" or "ha")
		else berlo(p:at(0, 0, 0, 0, 1, -rp - prze + (({ przod = ({ -150, -8, 0 })[f + 1], tyl = ({ -60, 182, 178 })[f + 1], kreci = f * 90, uklon = -40, krzyk = -100 })[an] or -76)), an == "tyl" and "o" or "ha") end
	elseif gacie then o:at(.9, -.5, .06, 40):m(0, 0, 0, 1.1, 9, 1.1, ZL) glowa(o:at(1.3, -.92, .06, 40, .46, 0, 80), false, "ha") end
	return dus(o, { prog = .48 })
end

-- pudełko z korbką: gra (f 0..3 korbka), drzy 2, pyk 3 (rękawica na sprężynie), obroc = już odwrócone
function M.pudlo(rot, an, f)
	local o = R.model(rot, 1.9)
	local dr = an == "drzy" and (f == 0 and 4 or -4) or 0 local b = o:at(0, 0, 0, 0, 1, 0, dr)
	b:m(0, 0, 0, 8, 8, 7.4, FI) for q = -1, 1, 2 do b:m(q * 4.1, 0, .4, .3, 5.4, 6.4, ZE) b:m(0, q * 4.1, .4, 5.4, .3, 6.4, DY) end for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 3.7, p * 3.7, 0, 1.2, 1.2, 7.6, ZL) end end b:m(0, 0, 0, 8.4, 8.4, .7, ZC)
	b:m(0, -4.4, 2, 2.6, .3, 2.6, ZJ) b:m(0, -4.6, 2.4, 1, .3, 1.8, INK) -- wykrzyknik z przodu pokazuje, dokąd uderzy
	if an == "pyk" then
		b:at(0, .4, .74, 0, 1, 110):m(0, -4, 0, 8, 8, .9, FC) b:m(0, 0, 7, 7, 7, .4, INK) local n = ({ 5, 3, 1 })[f + 1] for i = 0, n do kr(b, 0, -i * 2.2, 7.4 + (i > 0 and 0 or 0), 3.4, .7, i % 2 == 0 and SJ or PAL.s5zel) end
		local u = -(n + 1) * 2.2 b:m(0, u - 1.4, 5.6, 5.2, 5, 5, DY) b:m(0, u - 4, 6, 4.4, 1.6, 4, DJ) b:m(3, u - .4, 6.4, 1.6, 2.6, 2.6, DC) b:m(0, u + 1.6, 6.2, 4, 1.4, 3.8, PAP)
	else b:m(0, 0, 7.2, 8.6, 8.6, 1.2, FC) b:m(0, 0, 8.2, 2, 2, .6, ZL) end
	local k = b:at(.44, 0, .4, 0, 1, (an == "gra" and f or 0) * 90) k:m(.8, 0, -.4, 1.6, .8, .8, ZC) k:m(1.6, 0, -.4, .8, .8, 3, ZC) k:m(2.4, 0, 2, 1.8, 1, 1, DJ)
	return dus(o, { prog = .48 })
end
-- pudełko z wejścia i ze śmierci, dużo większe: f 0 zamknięte, 1 drży, 2 otwarte, 3 z chorągiewką
function M.paka(f)
	local o = R.model(45, 3.2) local b = o:at(0, 0, 0, 0, 1, 0, f == 1 and 3 or 0) b:m(0, 0, 0, 9, 9, 7.4, FI) for q = -1, 1, 2 do b:m(q * 4.6, 0, .4, .3, 6, 6.4, ZE) b:m(0, q * 4.6, .4, 6, .3, 6.4, DY) for p = -1, 1, 2 do b:m(q * 4.2, p * 4.2, 0, 1.2, 1.2, 7.6, ZL) end end b:m(0, -4.9, 2, 3, .3, 3, ZJ) b:m(-.6, -5.1, 2.6, .5, .3, .9, INK) b:m(.6, -5.1, 2.6, .5, .3, .9, INK) b:m(0, -5.1, 4, 1.6, .3, .4, INK)
	if f < 2 then b:m(0, 0, 7.2, 9.6, 9.6, 1.2, FC) for q = -1, 1, 2 do b:m(0, 0, 7.3, q < 0 and 1.6 or 9.7, q < 0 and 9.7 or 1.6, 1.3, ZL) b:m(q * 1.6, 0, 8.4, 2.6, 1.4, 1.6, ZJ) end else b:m(0, 0, 7.1, 7.8, 7.8, .4, INK) b:at(0, .45, .74, 0, 1, 112):m(0, -4.4, 0, 9.4, 9, 1, FC) end
	if f == 3 then for i = 0, 3 do kr(b, 0, 0, 7.4 + i * 1.2, 3.4, .6, i % 2 == 0 and SJ or PAL.s5zel) end b:m(0, 0, 12, .7, .7, 7, DR) b:m(2.8, 0, 15, 5, .5, 3.6, PAP) for q = 0, 1 do b:m(1.6 + q * 2, -.4, 15.8, .4, .3, 1.8, DY) b:m(2.4 + q * 2, -.4, 15.8, .4, .3, 1.8, DY) b:m(2 + q * 2, -.4, 16.5, .8, .3, .4, DY) end b:m(4, -.4, 17.4, .8, .3, .4, DY) end
	return dus(o, { prog = .5 })
end
-- ---------- rekwizyty ----------
function M.pilka(f) local o = R.model(45, 1.5) local k = f // 4 local b = o:at(0, 0, .25, 0, 1, f % 4 * 45) if k == 0 then H.kula(o, 0, 0, 0, 4.4, DY, DJ) o:m(0, 0, 1.6, 4.5, 4.5, .8, PAP) elseif k == 1 then b:m(0, 0, -3, 1.4, 1.4, 3, PAP) kr(b, 0, 0, 0, 3, 3, FI) kr(b, 0, 0, 1, 3.1, .8, ZL) elseif k == 2 then b:m(0, 0, 0, 3, 5, 3.4, SJ) b:m(0, -2.8, .6, 2.6, 1.6, 2, SJ) b:m(0, 3, .4, 2.8, 1, 2.8, PAL.s5zel) b:m(1.6, -2, 1.8, .3, .8, .8, INK) else H.kula(o, 0, 0, 0, 4.4, ZE, EJ) o:m(0, 0, 1.6, 4.5, 4.5, .8, ZJ) end return dus(o, { prog = .5, hatch = false }) end
function M.tort(f) local o = R.model(45, f < 4 and 1.6 or 3.4) local b = o:at(0, 0, .1, f % 4 * 30, 1, f % 2 == 0 and 14 or -8) kr(b, 0, 0, 0, 6, 1.2, PAL.s5chlc) kr(b, 0, 0, 1, 5.6, 1.4, PAP) kr(b, 0, 0, 2.2, 3.4, .9, PAP) b:m(0, 0, 3, 1.3, 1.3, 1.2, DY) return dus(o, { prog = .5, hatch = false }) end
function M.dzwon(f) local o = R.model(45, 1.8) dzwonek(o:at(0, 0, 0, 0, 1, 0, f % 2 == 0 and 14 or -14), 0, 0, 0, 1.8) for i = 0, 2 do local a = i * 2.09 + f o:m(cos(a) * 3.6, 0, 2 + sin(a) * 2.6, .8, .5, .8, ZJ) end return dus(o, { prog = .7, hatch = false }) end
function M.maskaD(f) local o = R.model(45, 2.4) local b = o:at(0, 0, 0, 0, 1, 0, f % 2 == 0 and 5 or -5) maska(b, 0, f < 2) for q = -1, 1, 2 do b:m(q * 3.8, .4, 5, 1, .6, 1, ZL) for i = 0, 2 do b:m(q * (4.4 + i * .6), .4, 4 - i * 1.6, .9, .4, 1.7, f < 2 and PAL.s5noc or DJ) end end return dus(o, { prog = .7, hatch = false }) end
function M.skorka(f) local o = R.model(45 + f * 60, 1.4) for i = 0, 2 do o:at(0, 0, .1, i * 120, 1, -20):m(0, -2, 0, 1.6, 4, .7, ZJ) end o:m(0, 0, 0, 1.6, 1.6, 2.4, ZL) return dus(o, { prog = .5, hatch = false }) end
function M.rekaw(rot, f) local o = R.model(rot, 1.9) for i = 0, 3 do o:m(0, i * 2, 2.4, 2.6, .8, 2.6, i % 2 == 0 and SJ or PAL.s5zel) end o:m(0, -2.4, 1, 5.2, 5, 5, DY) o:m(0, -5, 1.4, 4.4, 1.6, 4, DJ) o:m(3, -1.4, 1.8, 1.6, 2.6, 2.6, DC) o:m(0, .6, 1.6, 4, 1.4, 3.8, PAP) return dus(o, { prog = .5 }) end

M.WYG = {
	s5jing = { f = M.jingles, n = { stoi = 4, idzie = 8, przod = 3, tyl = 3, maska = 4, rzuca = 3, zongl = 4, uklon = 3, oglusz = 4, tort = 3, krzyk = 4, kreci = 4, szczud = 4, pada = 3 }, osiem = { maska = true, zongl = true, uklon = true, oglusz = true, tort = true, krzyk = true, kreci = true, pada = true, rzuca = true, szczud = true }, st = {} },
	s5pudlo = { f = M.pudlo, n = { gra = 4, drzy = 2, pyk = 3 }, osiem = true, st = {} },
}
M.POC = { s5pilka = M.pilka, s5tortP = M.tort, s5dzwon = M.dzwon, s5maskaD = M.maskaD, s5skorka = M.skorka, s5paka = M.paka }
for r = 0, 15 do M.POC["s5rekaw" .. r] = function(f) return M.rekaw(r * 22.5, f) end end
M.ILE = { s5pilka = 16, s5tortP = 8, s5dzwon = 2, s5maskaD = 4, s5skorka = 4, s5paka = 4 } for r = 0, 15 do M.ILE["s5rekaw" .. r] = 1 end
return M
