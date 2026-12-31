--!native
--!optimize 2
-- CHESTER THE MIMIC: wygląd skrzyni, jej przebrań i skarbów. Zachowanie jest w Sre5p1b.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local Mz = require(script.Parent.Sre5m)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local ZL, ZC, ZJ, DY, DC, DJ = PAL.s5zlo, PAL.s5zloc, PAL.s5zloj, PAL.s5dyw, PAL.s5dywc, PAL.s5dywj
local ST, SC, SJ, DR, DRC, DRJ = PAL.s5zel, PAL.s5zelc, PAL.s5zelj, PAL.s5dre, PAL.s5drec, PAL.s5drej
local JE, JC = PAL.s5roz, PAL.s5rozc
local kr, tar, walec, oko, iks, dus = H.kr, H.tar, H.walec, H.oko, H.iks, H.d

-- biała rękawiczka na cienkiej ręce: od barku (x, y, z) w stronę (r pochylenie, bo odchylenie), dl długość; pi_ = pięść
local function reka(b, q, r, bo, dl, pi_) local a = b:at(q * .66, -.05, .42, 0, 1, r, -q * bo) a:m(0, 0, -dl, 1.3, 1.3, dl, DRC) a:m(0, 0, -dl * .5 - .5, 1.7, 1.7, 1, DR) local h = a:at(0, 0, -dl * .1) h:m(0, 0, -.7, 2.4, 2.4, 1, ZL) h:m(0, 0, -3.4, 3.2, 2.8, 3, PAP) if pi_ then h:m(-q * 1.6, -.6, -2.4, 1.2, 1.4, 1.4, PAP) else for i = -1, 1 do h:m(i * 1.1, 0, -4.8, .9, 1.4, 1.8, PAP) end h:m(-q * 1.9, 0, -2.6, 1.2, 1.2, 1.4, PAP) end return h end
-- żeby wzdłuż krawędzi: gora = zwisają
local function zeby(b, x0, x1, y, z, n, gora, k) for i = 0, n - 1 do local x = x0 + (x1 - x0) * (i + .5) / n local w = (x1 - x0) / n * .72 for j = 0, 2 do local h = .7 b:m(x, y, gora and z - (j + 1) * h or z + j * h, w * (1 - j * .32), .9, h, k or PAP) end end end
-- dolna szczęka: skrzynia bez wieka; pel = ile złota w środku
local function dol(b, pel, pe)
	b:m(0, 0, 0, 12.4 + pe, 9 + pe * .6, 6, DR) for i = 0, 2 do b:m(0, -4.6 - pe * .3, .5 + i * 1.9, 11.6 + pe, .3, .3, DRC) end
	for q = -1, 1, 2 do b:m(q * (5.7 + pe * .5), 0, -.2, 1.6, 9.6 + pe * .6, 6.4, ZC) b:m(q * (5.7 + pe * .5), -4.8 - pe * .3, 1, 1.8, .4, .9, ZJ) b:m(q * (5.7 + pe * .5), -4.8 - pe * .3, 4.2, 1.8, .4, .9, ZJ) b:m(q * 6.4, 0, 2, .4, 3, 1, ZJ) end b:m(0, 0, -.2, 12.8 + pe, 9.4 + pe * .6, 1, ZC)
	b:m(0, 0, 5.6, 11.4, 8, .5, INK) b:m(0, .4, 5.7, 10, 6.4, .6 + pel * .8, ZL) for i = 0, 8 do b:m(-4 + i % 5 * 2, -1.8 + i // 5 * 3 + i % 2, 6.2 + pel * .8 + i % 3 * .3, 1.7, 1.5, .5, i % 2 == 0 and ZJ or ZL) end
	zeby(b, -5, 5, -4, 6, 6)
	b:m(0, -4.9 - pe * .3, 2.4, 2.6, .5, 3, ZL) b:m(0, -5.2 - pe * .3, 3.4, .9, .3, 1.1, INK) b:m(0, -5.2 - pe * .3, 2.7, .5, .3, .9, INK)
end
-- wieko z oczami; stoi na zawiasie w (0, 4.2, 6), ot = otwarcie w stopniach
local function wieko(b, m, brew, iksy)
	b:m(0, -4.2, 0, 12.4, 9, 2, DR) b:m(0, -4.2, 2, 11.6, 7.4, 1.5, DRJ) b:m(0, -4.2, 3.4, 10.4, 5, 1, DRJ) for q = -1, 1, 2 do b:m(q * 5.6, -4.2, -.1, 1.7, 9.4, 2.4, ZC) b:m(q * 5.6, -4.2, 2.2, 1.7, 7.8, 1.6, ZC) b:m(q * 5.6, -4.2, 3.7, 1.7, 5.2, 1, ZC) end b:m(0, -4.2, -.2, 12.8, 9.4, .7, ZC) b:m(0, -4.2, -.3, 11, 8, .3, INK) zeby(b, -5, 5, -8.2, -.2, 6, true)
	for q = -1, 1, 2 do local e = b:at(q * .26, -.72, .3) if iksy then e:m(0, 0, 0, 3.4, 2.4, 3.4, PAP) iks(e, 0, -1.3, 1.7, 2.4) else e:m(0, 0, 0, 3.4, 2.4, 3.4, PAP) if m then e:m(0, -1, .2, 3.6, 1, 3.2, DRJ) e:m(0, -1.5, 1.2, 3.2, .4, .5, INK) else e:m(-q * .3, -1.2, .8, 1.7, .5, 2, INK) e:m(-q * .3 - .4, -1.5, 2, .7, .3, .8, PAP) end end e:at(0, -.1, .34, 0, 1, 0, -q * (brew or 16)):m(0, 0, 0, 4, 1.4, 1.1, DRC) end
end
-- język z kolczykiem: dl = długość, zwis
local function jezyk(b, dl, zw, bok) for i = 0, dl do local e = i / max(1, dl) b:m((bok or 0) * e * e, -3 - i * 1.4, 6.2 - (i > 0 and (i - 1) * zw or 0), 3.4 - e, 1.8, 1, JE) if i % 2 == 0 then b:m((bok or 0) * e * e, -3 - i * 1.4, 6.9 - (i > 0 and (i - 1) * zw or 0), .7, 1.8, .4, JC) end end end

-- CHESTER. an: stoi 4, idzie 8, gryz 3 (rozdziawia, kłapie, trzyma), bezw 3 (wieko odleciało na sprężynie), polyka 3 (zgarnia do paszczy), pluje 3, zamk 4 (zamknięty na kłódkę, dygocze), krzyk 4, oglusz 4, skrzynia 3 (zwykła skrzynia; 1 = uchylone oko, 2 = drga), kaszle 3
function M.chester(rot, an, f)
	local o = R.model(rot, 2.35)
	local ot, z, prze, pel, pe, jz, zw, bk = 14, 0, 0, 2, 0, nil, .5, 0
	local rl, rp, bl, bp, dl, pie, nog = 14, 14, 34, 34, 4.4, false, 0
	local s = 0
	if an == "idzie" then s = sin(f / 8 * 2 * pi) z = abs(cos(f / 8 * 2 * pi)) * 1.6 ot = 12 + abs(s) * 16 rl, rp = s * 40, -s * 40 prze = 6
	elseif an == "gryz" then ot = ({ 74, 0, 6 })[f + 1] prze = ({ -14, 24, 14 })[f + 1] rl, rp = ({ 40, -50, -30 })[f + 1], ({ 40, -50, -30 })[f + 1] pie = true jz = f == 0 and 2 or nil
	elseif an == "bezw" then ot = nil prze = ({ -10, 14, 4 })[f + 1] rl, rp = 50, 50 bl, bp = 60, 60
	elseif an == "polyka" then ot = 66 prze = ({ 12, 4, -8 })[f + 1] rl, rp = ({ -70, -110, -150 })[f + 1], ({ -150, -70, -110 })[f + 1] bl, bp = 10, 10 pel = 2 + f pe = f
	elseif an == "pluje" then ot = ({ 6, 70, 50 })[f + 1] prze = ({ -20, 18, 8 })[f + 1] pe = ({ 3, 1, 0 })[f + 1] rl, rp = 60, 60 bl, bp = 40, 40 pie = true
	elseif an == "zamk" then ot = 0 z = f % 2 * .5 bk = (f % 2 == 0 and 1 or -1) * 3 rl, rp = -8, -8 bl, bp = 6, 6 pie = true
	elseif an == "krzyk" then ot = 60 + f % 2 * 10 prze = -10 rl, rp = -165, -165 bl, bp = 30, 30 pie = true jz = 3 zw = .2
	elseif an == "oglusz" then ot = 104 prze = -4 rl, rp = 10, 10 bl, bp = 60 + f % 2 * 6, 60 jz = 5 zw = 1.1 bk = ({ -2, 0, 2, 0 })[f + 1]
	elseif an == "skrzynia" then ot = ({ 0, 7, 3 })[f + 1] bk = ({ 0, 0, 3 })[f + 1] dl = 0
	elseif an == "kaszle" then ot = ({ 20, 80, 40 })[f + 1] prze = ({ -16, 24, 10 })[f + 1] pe = ({ 3, 0, 0 })[f + 1] rl, rp = ({ -60, -20, -30 })[f + 1], ({ -60, -20, -30 })[f + 1] bl, bp = -8, -8
	else z = ({ 0, .4, .8, .4 })[f % 4 + 1] ot = 12 + z * 8 rl, rp = 8 + z * 6, 8 + z * 6 jz = f == 2 and 1 or nil end
	local leg = an ~= "skrzynia"
	if leg then for q = -1, 1, 2 do local u = -s * q * 2.4 o:m(q * 3.4, u * .6, 1.4 + max(0, s * q) * 1.4, 1.6, 1.6, 2.4, DRC) o:m(q * 3.4, u - .8, max(0, s * q) * 1.6, 3.2, 4.4, 1.8, DY) o:m(q * 3.4, u - .8, max(0, s * q) * 1.6 - .1, 3.6, 4.8, .5, DC) end end
	local b = o:at(0, 0, ((leg and 3 or 0) + z) * .1, 0, 1, prze, bk) dol(b, pel, pe)
	if jz then jezyk(b, jz, zw, an == "oglusz" and 3 or 1) end
	if ot then wieko(b:at(0, .42, .62, 0, 1, -ot), an == "stoi" and f == 3 or an == "skrzynia" and f ~= 1, an == "oglusz" and -14 or an == "krzyk" and 24 or an == "zamk" and -10 or 16, an == "oglusz")
	else for i = 0, 3 do kr(b, 0, 0, 7 + i * 1.1, 3.4, .5, i % 2 == 0 and SJ or ST) end end
	if leg then reka(b, -1, rl, bl, dl, pie) reka(b, 1, rp, bp, dl, pie) end
	if an == "zamk" then for i = 0, 6 do b:m(-5.4 + i * 1.8, -4.9, 5 + (i % 2) * .4, 1.4, .8, .9, i % 2 == 0 and SJ or ST) end b:m(0, -5.8, 2.6, 4, 1.4, 3.4, ZL) b:m(0, -5.8, 5.8, 2.6, .9, 1.6, SJ) b:m(0, -6.6, 3.6, 1.1, .4, 1.4, INK) for i = 0, 2 do b:m(0, 4.9, 1 + i * 2, 12.6, .8, .7, SJ) end end
	if an == "oglusz" then Mz.gwiazdki(b, 15, f, 7) end
	if pe > 1 and an == "pluje" then for q = -1, 1, 2 do b:m(q * 7, -2, 2, 1.6, 4, 3.4, DRJ) end end
	return dus(o, { prog = .52 })
end
-- samo wieko w locie i zwój sprężyny (leżą wzdłuż lotu)
function M.wiekoL(rot, f) local o = R.model(rot, 2.35) wieko(o:at(0, .42, .3, 0, 1, f == 0 and -18 or 10), false, 22) return dus(o, { prog = .52 }) end
function M.sprez(f) local o = R.model(45, 2.35) kr(o, 0, 0, 0, 3.6, .9, f == 0 and SJ or ST) kr(o, 0, 0, .8, 2.2, .3, INK) return dus(o, { prog = .5, hatch = false }) end

-- ---------- przebrania. an: udaje 3 (0 = jak prawdziwe, 1 = widać oko, 2 = drży), atak ----------
local function oczka(b, x, y, z, r, k) for q = -1, 1, 2 do b:m(x + q * r, y, z, r * 1.3, .5, r * 1.3, k or PAP) b:m(x + q * r - .2, y - .3, z + .2, r * .6, .3, r * .8, INK) end end
-- beczka soku jabłkowego: skok 3 (kuca, leci, chlapie)
function M.beczka(rot, an, f)
	local o = R.model(rot, 2.3)
	local z, kul, bk = 0, 0, an == "udaje" and f == 2 and 4 or 0
	if an == "skok" then z, kul = ({ 0, 2, 0 })[f + 1], ({ 1.6, -1, 1.4 })[f + 1] for q = -1, 1, 2 do o:m(q * 2.4, 0, 0, 1.4, 1.4, 3 + z, DRC) o:m(q * 2.4, -.8, 0, 3, 4, 1.6, DY) end z += 2.4 - kul * .6 end
	local b = o:at(0, 0, z * .1, 0, 1, 0, bk) for i, q in { { 0, 8.6, 2.4 }, { 2.2, 10, 2 }, { 4.2, 10.8, 3 }, { 7.2, 10, 2 }, { 9.2, 8.6, 2 } } do kr(b, 0, 0, q[1], q[2], q[3] - min(0, kul) * .2, i % 2 == 0 and DRJ or DR) end for _, q in { { 1.4, 9.8 }, { 8.2, 10.2 } } do kr(b, 0, 0, q[1], q[2], .9, ST) end
	kr(b, 0, 0, 11, 7.4, .4, DRC) kr(b, 0, 0, 11.2, 6.4, .3, an == "skok" and PAL.s5ogj or DRJ) b:m(0, -5.6, 3, 1.4, 2, 1.2, ZL) b:m(0, -6.4, 4, .6, .6, 1.4, ZC)
	b:m(-.8, -5.6, 5.4, 2.4, .5, 2.2, DY) b:m(.8, -5.6, 5.4, 2.4, .5, 2.2, DY) b:m(.2, -5.7, 7.4, .5, .4, 1.2, DRC) -- jabłko na beczce
	if an == "skok" then oczka(b, 0, -5.4, 8.8, 1.5) b:m(0, -5.6, 2, 6, .6, 1.4, INK) zeby(b, -2.8, 2.8, -5.8, 2, 4) for q = -1, 1, 2 do reka(b, q, f == 1 and -150 or 20, 30, 4, false) end elseif f == 1 then oczka(b, 0, -5.4, 8.9, 1.1) b:m(2.6, -5.2, .2, 2, 3, 1, JE) end
	return dus(o, { prog = .5 })
end
-- zbroja na cokole: zamach 2, tnie 2
function M.zbroja(rot, an, f)
	local o = R.model(rot, 2.3)
	local prze, p, bk = 0, -60, an == "udaje" and f == 2 and 3 or 0
	if an == "zamach" then prze, p = -14, ({ -130, -170 })[f + 1] elseif an == "tnie" then prze, p = 24, ({ -50, -40 })[f + 1] end
	o:m(0, 0, 0, 9, 8, 1.6, PAL.s5marc) o:m(0, 0, 1.6, 8, 7, .6, PAL.s5mar) o:m(0, -4.1, .4, 4, .3, .9, ZL)
	local b = o:at(0, 0, .22, 0, 1, 0, bk) for q = -1, 1, 2 do b:m(q * 1.7, 0, 0, 2.2, 2.8, 4.6, ST) b:m(q * 1.7, -.8, 0, 2.6, 3.8, 1.2, SC) b:m(q * 1.7, -1.4, 2.6, 2.4, .8, 1.4, SJ) end
	local t = b:at(0, 0, .44, 0, 1, prze) t:m(0, 0, 0, 7, 4.8, 5.6, SJ) t:m(0, -2.5, .8, 3.4, .5, 4, ST) t:m(0, 0, -.4, 7.4, 5.2, 1, ZC) t:m(0, -2.8, 3, 1.4, .3, 1.6, ZL) for q = -1, 1, 2 do t:m(q * 4.4, 0, 3.6, 3, 4, 2.2, SJ) t:m(q * 4.4, 0, 3.3, 3.2, 4.2, .6, ZC) end
	local h = t:at(0, 0, .58, 0, 1, -prze * .6) h:m(0, 0, 0, 5.2, 5, 5, SJ) h:m(0, 0, 4.8, 4, 3.8, .8, ST) h:m(0, -2.6, 2.4, 4.4, .4, 1.6, INK) h:m(0, .4, 5.4, 1, 4.4, 2.4, DY) h:m(0, 2.4, 4.6, 1, 1.6, 2.6, DC) if an ~= "udaje" or f == 1 then oczka(h, 0, -2.7, 2.6, .9, PAL.s5ogj) end if an ~= "udaje" then h:m(0, -2.7, .2, 4.4, .5, 1.6, INK) zeby(h, -2, 2, -2.9, .2, 4) h:m(.6, -3.4, -.8, 1.6, 1.2, 1.4, JE) elseif f == 1 then h:m(1, -2.8, .2, 1.4, .8, 1.2, JE) end
	local function rk(q, r, bo) local a = t:at(q * .44, 0, .46, 0, 1, r, -q * bo) a:m(0, 0, -4, 2, 2, 4.6, ST) a:m(0, 0, -5.8, 2.4, 2.4, 2, an == "udaje" and SC or PAP) return a:at(0, 0, -.5) end
	rk(-1, an == "udaje" and -6 or p, 8) local a = rk(1, p, 4) local w = a:at(0, 0, 0, 0, 1, -p - prze + (an == "udaje" and -88 or an == "zamach" and -150 or -4)) w:m(0, -3, -.6, 1.2, 22, 1.2, DR) w:m(0, -13.4, -.5, 7, 4.4, .9, SJ) w:m(2.8, -13.4, -.4, 2, 6.4, .8, PAP) w:m(-2.8, -13.4, -.4, 2, 6.4, .8, PAP) w:m(0, -16.6, -.5, 1, 3, 1, SJ)
	return dus(o, { prog = .52 })
end
-- tron: siedzisko to żuchwa, dywan to język (sam dywan rysuje walka). liz 3 (otwiera, wywala, ciągnie)
function M.tron(rot, an, f)
	local o = R.model(rot, 2.3)
	local ot, bk = 0, an == "udaje" and f == 2 and 3 or 0 if an == "liz" then ot = ({ 16, 40, 24 })[f + 1] end
	local b = o:at(0, 0, 0, 0, 1, 0, bk) for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 4, p * 3.4, 0, 1.8, 1.8, 3, ZC) b:m(q * 4, p * 3.8, 0, 2.4, 2.4, 1, ZL) end end
	b:m(0, 0, 2.4, 10, 8.6, 2.2, ZL) b:m(0, -.2, 4.4, 8.4, 7.4, .7, an == "liz" and INK or DY) if an == "liz" then zeby(b, -4, 4, -4, 4.6, 6) b:m(0, -1, 4.8, 4.4, 6, .8, JE) end
	for q = -1, 1, 2 do b:m(q * 4.6, .4, 4.4, 1.6, 7, 3.4, ZL) b:m(q * 4.6, -2.8, 7.6, 2.2, 2, 1.2, ZJ) if an ~= "udaje" then b:m(q * 4.6, -4, 7.4, 2.8, 2.4, 2, PAP) for i = -1, 1 do b:m(q * 4.6 + i * .9, -5.3, 7.4, .7, .8, 1.4, PAP) end end end
	local t = b:at(0, .38, .44, 0, 1, -ot) t:m(0, 0, 0, 10, 1.8, 12.6, ZL) t:m(0, -1, 1.4, 7.6, .6, 9.6, DY) for i = 0, 5 do t:m(-2.4 + i % 3 * 2.4, -1.4, 3 + i // 3 * 4, .7, .4, .7, ZJ) end for q = -1, 1, 2 do t:m(q * 4.6, 0, 12, 1.8, 2.2, 2.2, ZJ) end Mz.korona(t, 0, 0, 12.4, 6)
	if an == "liz" then for q = -1, 1, 2 do oko(t, q * 1.9, -1.6, 7, 2.6, 2.8) t:at(q * .19, -.22, 1.04, 0, 1, 0, q * 18):m(0, 0, 0, 3.2, .6, 1, ZC) end zeby(t, -3.6, 3.6, -1.4, 3, 5, true) elseif f == 1 then oczka(t, 0, -1.4, 8, 1.2) end
	return dus(o, { prog = .52 })
end
-- „łup”: miecz wbity w poduszkę, a z poduszki wystaje język. f: 0, 1 drga, 2 kłapie; wz = 1 fałszywy, 2 i 3 prawdziwe: sardynka na paterze, korona na zapas
function M.lup(wz, f)
	local o = R.model(45, 2)
	if wz == 1 and f == 2 then local b = o:at(0, 0, .1) dol(b:at(0, 0, 0, 0, .62), 2, 0) wieko(b:at(0, .26, .38, 0, .62, -60), false, 24) return dus(o, { prog = .5 }) end
	kr(o, 0, 0, 0, 9, 1.8, DC) kr(o, 0, 0, .9, 8.4, 1.2, DY) for i = 0, 3 do local a = i * pi / 2 + .78 o:m(cos(a) * 5, sin(a) * 5, .4, 1.4, 1.4, 1.4, ZL) end
	local z = f % 2 * .5
	if wz == 1 then local b = o:at(0, 0, .2 + z * .1, 0, 1, 0, 8) b:m(0, 0, 0, 2, .8, 9, PAP) b:m(0, 0, 0, .7, .9, 8.4, SJ) b:m(0, 0, 8.6, 6, 1.4, 1.3, ZL) b:m(0, 0, 9.8, 1.2, 1.2, 3, DR) kr(b, 0, 0, 12.6, 2, 1.6, PAL.s5ogi) if f == 1 then oczka(b, 0, -1, 8.7, .8) end o:m(2.4, -5, .3, 2.2, 2.4, .7, JE) o:m(2.4, -6.2, 0, 2, 1, .8, JE)
	elseif wz == 2 then kr(o, 0, 0, 2, 6, .5, SJ) o:m(0, 0, 3 + z, 6.4, 2, 2.4, PAL.s5noc) o:m(-.4, 0, 2.7 + z, 4.6, 2.2, 1, PAP) o:m(3.8, 0, 2.8 + z, 1.6, 1.4, 2.8, PAL.s5noc) o:m(-2.4, -1.1, 4.2 + z, .8, .3, .8, INK)
	else Mz.korona(o, 0, 0, 2.4 + z, 6) end
	return dus(o, { prog = .5 })
end
-- klucz ze skrzydełkami: ucieka. an: stoi 4 / idzie 4
function M.klucz(rot, an, f) local o = R.model(rot, 1.7) local z = 6 + ({ 0, .8, 0, -.8 })[f % 4 + 1] local b = o:at(0, 0, z * .1, 0, 1, 8) tar(b, 0, 0, 7.4, 5, 1.4, ZL) tar(b, 0, -.1, 7.4, 2.4, 1.5, INK) b:m(0, 0, -1, 1.3, 1.3, 6.4, ZL) b:m(1.4, 0, -1, 2, 1.1, 1.2, ZJ) b:m(1.2, 0, 1.2, 1.6, 1.1, 1.1, ZJ) oczka(b, 0, -1, 8.4, .9) local fl = ({ 50, 10, -30, 10 })[f % 4 + 1] for q = -1, 1, 2 do local w = b:at(q * .2, .1, .7, 0, 1, 0, -q * fl) w:m(q * 2, 0, 0, 3.6, .7, 2, PAP) w:m(q * 4, 0, .4, 2.4, .6, 1.4, SJ) end return dus(o, { prog = .45 }) end
-- co połknął: 0 hełm, 1 but, 2 rybi szkielet, 3 lampa, 4 czapka z piórem
function M.zguba(f) local o = R.model(45 + f * 20, 1.6) local b = o:at(0, 0, .2, 0, 1, f % 4 * 20)
	if f % 5 == 0 then b:m(0, 0, 0, 5, 5, 4.6, SJ) b:m(0, -2.6, 1.8, 4.4, .4, 1.4, INK) b:m(0, .4, 4.6, 1, 3.6, 2, DY) elseif f % 5 == 1 then b:m(0, 0, 0, 3, 5.4, 2, DRC) b:m(0, 1.2, 1.6, 3, 3, 3.4, DR) b:m(0, 1.2, 4.6, 3.4, 3.4, 1, DRJ) elseif f % 5 == 2 then b:m(0, 0, 1, .8, 6, .8, PAP) for i = -1, 1 do b:m(0, i * 1.6, .6, 3, .6, .6, PAP) end b:m(0, -3.6, .2, 2.4, 2, 2.4, PAP) b:m(0, 3.4, .2, 3, 1, 2.4, PAP) elseif f % 5 == 3 then kr(b, 0, 0, 0, 3.6, 1, ZC) b:m(0, 0, 1, 2.8, 2.8, 3, PAL.s5ogj) kr(b, 0, 0, 4, 3.6, 1, ZC) b:m(0, 0, 5, 1, 1, 1.4, ZL) else kr(b, 0, 0, 0, 5, 1.2, DY) b:m(-2, 0, 1, .8, .8, 3, PAP) end return dus(o, { prog = .5, hatch = false }) end
function M.moneta(f) local o = R.model(45, 1.5) local w = ({ 4.4, 3, .9, 3 })[f % 4 + 1] for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(0, 0, 2.2 - q[2] * 2.2, w * q[1], .9, 4.4 * q[2], ZL) end if w > 2 then o:m(0, -.6, 1.4, w * .4, .3, 1.8, ZJ) end return dus(o, { prog = .5, hatch = false }) end
function M.monetaW(f) local o = R.model(45 + (f < 8 and 0 or 90), 2.1) local a = f % 8 * 45 for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(0, 0, 6 - q[2] * 6, 12 * q[1], 1.8, 12 * q[2], ZL) end for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(0, -1, 6 - q[2] * 4.6, 9.2 * q[1], .4, 9.2 * q[2], ZJ) end o:at(0, -.13, .6, 0, 1, 0, a):m(0, 0, -2.6, 2, .4, 5.2, ZC) return dus(o, { prog = .5, hatch = false }) end

-- dywan-język: kawałek długości 1,3 klocka
function M.dywan(rot, f) local o = R.model(rot, 1) o:m(0, 0, 0, 26, 13.6, .7, DY) for q = -1, 1, 2 do o:m(q * 11.6, 0, .1, 2.2, 13.6, .8, ZL) end if f == 1 then o:m(0, 0, .2, 8, 5, .7, DJ) elseif f == 2 then for i = 0, 5 do o:m(-10 + i * 4, -8, 0, 1.4, 3, .6, ZL) end end return R.duszek(o, { prog = .8, hatch = false, cien = false }) end
-- mysz goniec z wejścia i ze śmierci: 0-7 idzie w stronę skrzyni, 8-15 wraca, 16-19 stoi, 20 leci
function M.goniec(f) if f < 8 then return Mz.paz(225, "idzie", f) elseif f < 16 then return Mz.paz(45, "idzie", f - 8) elseif f < 20 then return Mz.paz(225, "stoi", f - 16) end return Mz.paz(45, "potyk", 0) end
function M.sok(f) local o = R.model(45, 1.4) local e = f % 2 * .4 kr(o, 0, 0, 0, 2.8 + e, 2.6, PAL.s5ogj) o:m(-.6, -1, 1.8, .8, .3, .8, PAP) return dus(o, { prog = .5, hatch = false }) end

M.WYG = {
	s5chest = { f = M.chester, n = { stoi = 4, idzie = 8, gryz = 3, bezw = 3, polyka = 3, pluje = 3, zamk = 4, krzyk = 4, oglusz = 4, skrzynia = 3, kaszle = 3 }, osiem = { polyka = true, zamk = true, krzyk = true, oglusz = true, skrzynia = true, kaszle = true }, st = {} },
	s5klucz = { f = M.klucz, n = { stoi = 4, idzie = 4 }, osiem = true },
}
-- przebrania: osobne obrazki tego samego potwora
M.PRZEB = {
	beczka = { f = M.beczka, n = { udaje = 3, skok = 3 } }, zbroja = { f = M.zbroja, n = { udaje = 3, zamach = 2, tnie = 2 } }, tron = { f = M.tron, n = { udaje = 3, liz = 3 } },
}
M.POC = { s5moneta = M.moneta, s5monetaW = M.monetaW, s5zguba = M.zguba, s5goniec = M.goniec, s5sok = M.sok, s5lup1 = function(f) return M.lup(1, f) end, s5lup2 = function(f) return M.lup(2, f) end, s5lup3 = function(f) return M.lup(3, f) end }
M.ILE = { s5moneta = 4, s5monetaW = 16, s5zguba = 5, s5goniec = 21, s5sok = 2, s5lup1 = 3, s5lup2 = 2, s5lup3 = 2 }
return M
