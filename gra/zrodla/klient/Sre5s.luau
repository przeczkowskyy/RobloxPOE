--!native
--!optimize 2
-- CASTLE GRIMHOLD, finał: wygląd króla MEWLRICA i jego tronu na nogach, zwojów z rozkazami, wartowników, pieczęci i dywanów. Walka jest w Sre5b.luau, a zamek, w który król się zamienia, w Sre5t.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local H = require(script.Parent.Sre5n)
local W = require(script.Parent.Sre5m)
local M = { POC = {}, ILE = {} }
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, SW, ZL, ZC, ZJ, DY, DC, DJ = PAL.tusz, PAL.papier, PAL.s5swi, PAL.s5zlo, PAL.s5zloc, PAL.s5zloj, PAL.s5dyw, PAL.s5dywc, PAL.s5dywj
local A, C, J = PAL.popiel, PAL.popielp, PAL.popielb
local kr, tar, iks, reka, dus = H.kr, H.tar, H.iks, H.reka, H.d

-- korona: r = szerokość; mag = świeci fioletowo (czar Grimalkina)
function M.korona(k, r, mag)
	local a, c = mag and PAL.s5fioj or ZL, mag and PAL.s5fio or ZC
	kr(k, 0, 0, 0, r, 2.8, a) kr(k, 0, 0, .5, r + .5, 1, c)
	for i = 0, 7 do local q = i * pi / 4 + pi / 8 local x, y, h = cos(q) * r * .42, sin(q) * r * .42, i % 2 == 0 and 2.2 or 1.2 k:m(x, y, 2.6, 1.9, 1.9, h, a) if i % 2 == 0 then k:m(x, y, 4.7, 1.3, 1.3, 1.1, mag and PAP or ZJ) end end
	k:m(0, -r * .5, .5, 2.2, .8, 2.1, PAL.czer) for q = -1, 1, 2 do k:m(q * r * .34, -r * .43, .6, 1.5, .8, 1.5, PAL.pturkusj) end
end
-- sam król bez tronu, od pasa w górę; b = uchwyt w pasie. w = { gl, gs, gb: głowa w przód, na bok i przechył; l, p: ręce; oczy 0 szalone, 1 wściekłe, 2 zamknięte, 3 krzyżyki, 4 płacze; pysk 0..1; kor 0 na bakier, 1 bez, 2 na oczach, 3 czarodziejska; berlo }
function M.kocur(b, w)
	b:m(0, 0, 0, 9.6, 7.6, 6.4, DY) b:m(0, -3.6, .4, 2.4, .8, 6, ZL) for i = 0, 2 do b:m(0, -4.1, 1 + i * 1.8, 1, .4, 1, ZJ) end kr(b, 0, 0, -.4, 10.4, 1.4, ZC) b:m(0, 3.8, -4, 11, 1.2, 11, DC)
	kr(b, 0, -.2, 5.2, 13, 2.8, SW) kr(b, 0, -.2, 7.8, 10, .9, PAP) for i = 0, 9 do local a = i * pi / 5 + .3 b:m(cos(a) * 5.9, -.2 + sin(a) * 5.9, 5.9 + i % 2 * .8, 1, 1, 1.2, INK) end
	local l, p = w.l or { -20, 12 }, w.p or { -50, 12 }
	for q = -1, 1, 2 do
		local a = q < 0 and l or p local d = reka(b, q, 5.4, 6.4, a[1], a[2], DY, A, 3, 4.4) d:m(0, 0, -.2, 3.8, 3.8, 1.1, SW)
		if q > 0 and w.berlo ~= false then -- berło ze złotą rybą
			d:m(0, -3.4, -2, 1.2, 12, 1.2, ZC) d:m(0, 2.4, -2.2, 1.8, 1.4, 1.6, ZL) d:m(0, -10.6, -2.9, 1.9, 3.6, 3, ZL) d:m(0, -12.8, -2.3, 1.7, 1.4, 1.8, ZJ) d:m(0, -8.4, -3.3, 1, 1.4, 3.8, ZJ) d:m(1, -11.4, -.9, .4, .7, .7, INK)
		end
	end
	local h = b:at(0, -.06, .84, w.gs or 0, 1, w.gl or 0, w.gb or 0)
	h:m(0, 0, 0, 10.8, 8.6, 8.2, A) h:m(0, .3, 8, 9.2, 7, .7, J) for q = -1, 1, 2 do h:m(q * 5, -1.2, .2, 3, 6.4, 4.4, A) h:m(q * 5.7, -.6, 1, 2.2, 4.4, 1, C) h:m(q * 5.5, -.6, 3, 2, 4.4, .9, C) end for i = -1, 1 do h:m(i * 2, -4.3, 7, 1.1, .6, 1.4, C) end h:m(0, 4.2, 1, 8, 1, 6, C)
	h:m(0, -4.7, .8, 5, 1.6, 2.6, PAP) h:m(0, -5.6, 3, 1.9, .8, 1.3, PAL.s5roz)
	local z = (w.pysk or 0) * 3 if z > 0 then h:m(0, -5, .6 - z, 4.2, 1.2, z + .4, INK) h:m(0, -5.5, .6 - z, 2.4, .5, z * .5, PAL.czer) for q = -1, 1, 2 do h:m(q * 1.4, -5.6, -.4, .8, .5, 1.1, PAP) end end
	h:m(0, -4.4, -1.8 - z, 3, 1.8, 2.4, PAP) h:m(0, -4.4, -3.6 - z, 1.7, 1.5, 2.2, J)
	for q = -1, 1, 2 do
		h:at(q * .24, -.52, .14, 0, 1, 0, q * 16):m(q * 2.4, 0, 0, 5, .5, .7, PAP)
		local u = h:at(q * .4, 0, .78, 0, 1, 0, q * 14) u:m(0, 0, 0, 3.6, 2.6, 2.4, A) u:m(q * .3, 0, 2.2, 2.2, 2.2, 1.8, C) u:m(0, -1.3, .4, 1.8, .5, 2, PAL.s5roz)
		local o, x = w.oczy or 0, q * 2.6
		if w.kor ~= 2 then
			if o == 3 then iks(h, x, -4.6, 5.6, 3.2) elseif o == 2 then h:m(x, -4.5, 4.8, 3.2, .6, .8, INK)
			else
				local s = o == 4 and 3.4 or q < 0 and 3.8 or 2.8 -- jedno oko większe od drugiego
				tar(h, x, -4.4, 5.6, s + .9, .5, C) tar(h, x, -4.7, 5.6, s, .5, PAP) local zr = q < 0 and 1 or 1.7 if o == 1 then zr = 1.2 end h:m(x + (o == 0 and q * .2 or -q * .3), -5, 5.6 - zr / 2 + (o == 0 and q * .3 or 0), zr, .5, zr, INK)
				if o == 4 then h:m(x + q * .4, -5.1, 1.2, 1.3, .5, 3.4, PAL.s5noc) h:m(x + q * .4, -5.2, .6, 1.8, .6, 1.4, PAP) end
				h:at(x * .1, -.48, .8, 0, 1, 0, o == 4 and q * 18 or o == 1 and -q * 22 or q * -8 + (q < 0 and 14 or 0)):m(0, 0, -.6, 4.2, 1, 1.3, PAP)
			end
		end
	end
	if w.kor ~= 1 then local k = w.kor == 2 and h:at(0, -.03, .42, 0, 1, 4) or h:at(.12, .04, .86, 0, 1, 2, 9) M.korona(k, w.kor == 2 and 11.6 or 9.4, w.kor == 3) end
	return h
end
-- noga tronu z kocią łapą: q, p = strona i przód (-1) albo tył; r = wymach, z = w górę
local function noga(t, q, p, r, z) local a = t:at(q * .54, p * .4, .1, 0, 1, r or 0, q * -6) a:m(0, 0, -4.2, 3.4, 3.4, 5, ZL) a:m(q * .4, p * .5, -1.4, 4.2, 4.2, 2.4, ZC) a:m(0, -.8, -6.4, 4.4, 5.4, 2.4, ZL) for i = -1, 1 do a:m(i * 1.4, -3.7, -6.4, .9, 1, 1.4, PAP) end end
-- tron od siedziska w górę
local function tron(t)
	t:m(0, 0, 0, 14, 11.6, 3, ZL) t:m(0, -5.9, .7, 12, .5, 1.6, ZC) for i = -2, 2 do t:m(i * 2.6, -6.2, .9, 1.2, .5, 1.2, i % 2 == 0 and PAL.czer or PAL.pturkusj) end
	t:m(0, -.6, 3, 11.4, 10, 2, DY) t:m(0, -.6, 4.8, 10, 8.6, .5, DJ) for q = -1, 1, 2 do t:m(q * 5.6, -5.4, 2.4, 1.5, 1.5, 2, ZJ) end
	t:m(0, 5.4, 2, 16, 2.2, 24, ZL) t:m(0, 4.1, 5, 13, .7, 20.4, DC) t:m(0, 3.9, 5.6, 11.8, .6, 19, DY) for i = 0, 4 do for q = -1, 1 do t:m(q * 3.8 + (i % 2) * 1.9 - .9, 3.5, 7 + i * 3.6, .9, .4, .9, ZJ) end end t:m(0, 6.7, 3, 11, .6, 21, ZC)
	t:m(0, 5.4, 26, 10.6, 2.2, 2.4, ZL) t:m(0, 5.4, 28.2, 5.6, 2.2, 2, ZL) tar(t, 0, 4, 27.6, 4.8, .8, ZC) tar(t, 0, 3.6, 27.6, 3.2, .8, PAL.czer) t:m(-.5, 3.2, 28, .8, .4, .8, PAP) t:m(0, 5.4, 30, 1.8, 1.8, 2.6, ZJ)
	for q = -1, 1, 2 do t:m(q * 7.4, 5.4, 2, 2, 2.8, 25, ZC) t:m(q * 7.4, 5.4, 25.6, 2.6, 2.8, 2, ZL) H.kula(t, q * 7.4, 5.4, 27.4, 3.4, ZL, ZJ) t:m(q * 6.4, -.4, 3, 2.2, 10, 3.8, ZC) t:m(q * 6.4, -.6, 6.6, 3, 11, 1.4, ZL) t:m(q * 6.4, -6.4, 4, 3, 2.6, 4.2, ZL) for i = -1, 1, 2 do t:m(q * 6.4 + i * .8, -7.8, 6.2, .7, .4, .8, INK) end t:m(q * 6.4, -7.9, 5, 1, .5, .7, ZJ) end
end
-- król na tronie. an: stoi 4 (bębni pazurami), idzie 8, tup 4 (0 lewe nogi w górze, 1 lewe w dół, 2 prawe w górze, 3 prawe w dół), hop 3 (wszystkie cztery), kaze 2 (stoi na siedzisku i wskazuje berłem), dywan 3 (rzuca, trzyma, szarpie), pieczec 3, rodeo 4, spadl 2 (na plecach), ryk 4, dumny 2 (ktoś go posłuchał), trzask 3 (nogi się łamią; scena przemiany)
function M.krol(rot, an, f)
	local o = R.model(rot, 2.05)
	local prze, bok, zz, n = 0, 0, 0, { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 } } -- nogi: lewa przednia, prawa przednia, lewa tylna, prawa tylna
	local w = { l = { -34, 18 }, p = { -64, 26 }, oczy = 0 } local wst, nk = 0, 0 -- wst: stoi na siedzisku; nk: majta nóżkami
	if an == "stoi" then w.gl = ({ 0, 1, 2, 1 })[f + 1] w.gb = ({ 0, 3, 0, -3 })[f + 1] w.l = { -46 - f % 2 * 10, 16 } nk = sin(f * pi / 2) * 16 zz = ({ 0, .2, .4, .2 })[f + 1]
	elseif an == "idzie" then local s = sin(f / 8 * 2 * pi) prze = s * 2 bok = cos(f / 8 * 2 * pi) * 5 zz = abs(cos(f / 8 * 2 * pi)) * 1.4 n = { { -s * 26 }, { s * 26 }, { s * 26 }, { -s * 26 } } nk = s * 20 w.gb = -bok w.p = { -64 + s * 10, 14 }
	elseif an == "tup" then bok = ({ 17, -7, -17, 7 })[f + 1] zz = ({ 2.6, .4, 2.6, .4 })[f + 1] w.gb = -bok * .8 w.oczy = 1 w.pysk = f % 2 == 0 and .3 or .9 local a = f == 0 and { 1, 3 } or f == 2 and { 2, 4 } or {} for _, i in a do n[i] = { -24 } end w.l = { f % 2 == 0 and -130 or -30, 40 } nk = f % 2 == 0 and -30 or 10
	elseif an == "hop" then zz = ({ 0, 5, 0 })[f + 1] prze = ({ 6, -6, 4 })[f + 1] w.oczy = 1 w.pysk = 1 w.l, w.p = { -150, 46 }, { -150, 46 } if f == 1 then n = { { -40 }, { -40 }, { 40 }, { 40 } } nk = -50 end
	elseif an == "kaze" then wst = 1 w.p = { -100, f == 0 and 40 or 56 } w.l = { f == 0 and -20 or -30, 54 } w.pysk = f == 0 and .4 or 1 w.oczy = 1 w.gl = -6 prze = -3
	elseif an == "dywan" then w.p = ({ { -150, 46 }, { -60, 4 }, { -120, 40 } })[f + 1] w.l = ({ { -150, 46 }, { -60, 4 }, { -120, 40 } })[f + 1] prze = ({ -6, 8, -16 })[f + 1] w.oczy = 1 w.pysk = f == 2 and 1 or .2 w.berlo = false if f == 2 then n[1], n[2] = { -20 }, { -20 } zz = 1 end
	elseif an == "pieczec" then w.p = ({ { -165, 44 }, { -165, 52 }, { -60, 20 } })[f + 1] w.l = { -40, 40 } w.oczy = 1 w.pysk = f == 2 and 1 or 0 w.gl = f == 2 and 12 or -8 prze = f == 2 and 8 or -5
	elseif an == "rodeo" then prze = ({ 20, 6, -22, -4 })[f + 1] bok = ({ 4, 8, -4, -8 })[f + 1] zz = ({ 2.6, 5, 2.6, .4 })[f + 1] w.l, w.p = { -165, 40 + f % 2 * 14 }, { -150, 44 - f % 2 * 14 } w.pysk = 1 w.gl = -prze * .8 nk = ({ -70, -40, -90, -50 })[f + 1] n = f == 0 and { { 10 }, { 10 }, { 50 }, { 50 } } or f == 2 and { { -50 }, { -50 }, { -10 }, { -10 } } or n
	elseif an == "spadl" then prze = -84 zz = 5.6 w.oczy = 3 w.kor = 2 w.l, w.p = { -150 + f * 20, 50 }, { -150 - f * 20, 50 } w.pysk = .4 nk = -60 + f * 26 n = { { -20 + f * 30 }, { 10 - f * 30 }, { 8 }, { -10 } } w.berlo = false
	elseif an == "ryk" then wst = 1 w.l, w.p = { -160, 46 + f % 2 * 8 }, { -160, 46 - f % 2 * 8 } w.pysk = 1 w.oczy = 0 w.gl = -12 + f % 2 * 4 w.gs = ({ -8, 8, -8, 8 })[f + 1] zz = f % 2 * .8
	elseif an == "dumny" then w.oczy = 2 w.l, w.p = { -100, -30 }, { -100, -30 } w.gl = -14 - f * 3 w.berlo = false nk = f * 10
	elseif an == "trzask" then zz = -({ 1, 3.4, 5.2 })[f + 1] bok = ({ -9, 7, 0 })[f + 1] w.gb = -bok w.oczy = 4 w.l, w.p = { -120, 50 }, { -120, 50 } w.pysk = f < 2 and 1 or 0 w.berlo = false n = { { 60 }, { 50 }, { -60 }, { -50 } } end
	local t = o:at(0, 0, (6.2 + zz) * .1, 0, 1, prze, bok)
	for i, q in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do noga(t, q[1], q[2], n[i][1]) end
	tron(t)
	local b = t:at(0, wst * -.06, .52 + wst * .4)
	-- krótkie nóżki
	for q = -1, 1, 2 do local a = wst > 0 and t:at(q * .24, -.1, .94) or b:at(q * .26, -.3, .04, 0, 1, -58 + nk * q * .4 + min(0, nk) * .5) a:m(0, 0, -4, 3, 3, 4.6, DC) a:m(0, -.7, -5.4, 3.4, 4.6, 2, ZC) a:m(0, 0, -3.6, 3.6, 3.6, .9, SW) end
	M.kocur(b, w)
	if an == "spadl" then for i = 0, 3 do local a = i * pi / 2 + f * .8 o:m(cos(a) * 9, 10 + sin(a) * 6, 15 + i % 2 * 1.6, 1.8, 1.8, 1.8, i % 2 == 0 and ZJ or PAP) end end
	return dus(o, { prog = .5 })
end
-- pusty tron na boku, z połamanymi nogami
function M.tronZ(f) local o = R.model(45, 2.05) local t = o:at(0, 0, .5, 24, 1, 0, 78) tron(t) noga(t, -1, -1, -10) noga(t, -1, 1, 14) for i = 0, 1 do local a = o:at(-1.4 + i * 2.2, -1.3 - i * .3, .3, i * 70, 1, 80) a:m(0, 0, -4, 3.4, 3.4, 6, ZL) a:m(0, 0, -6, 4.4, 5, 2.2, ZC) end return dus(o, { prog = .5 }) end
-- król bez tronu. an: placze 2 (siedzi na podłodze), patrzy 2 (na świecącą koronę), rosnie 2 (unosi się), siedzi 4 (na gruzach, macha), spada 2
function M.krolik(rot, an, f)
	local o = R.model(rot, 2.15) local zz, prze, nk, w = 0, 0, -84, { oczy = 4, berlo = false }
	if an == "placze" then w.l, w.p = { -100 - f * 16, 20 }, { -100 + f * 16, 20 } w.pysk = .6 + f * .4 w.kor = 1 w.gl = f * 8 - 8
	elseif an == "czeka" then w.kor = 1 w.oczy = 0 w.l, w.p = { -20, 20 }, { -20, 20 } w.gl = -14
	elseif an == "patrzy" then w.kor, w.oczy, w.l, w.p = 3, 0, { -90, -16 }, { -90, -16 } w.gl = -6 w.pysk = .3 + f * .2
	elseif an == "rosnie" then w.kor, w.oczy = 3, 0 w.pysk = 1 w.l, w.p = { -110, 60 + f * 8 }, { -110, 60 - f * 8 } nk = -20 + f * 12 w.gl = -16
	elseif an == "spada" then w.kor, w.oczy, w.pysk, w.l, w.p = 1, 3, 1, { -160, 40 }, { -160, 40 } prze = f * 40 - 20 nk = -40
	else w.oczy = f == 3 and 2 or 0 w.kor = 0 w.l, w.p = { -14, 14 }, { -160, 56 + ({ -16, 0, 16, 0 })[f + 1] } w.pysk = f % 2 * .4 end
	local b = o:at(0, 0, .28 + zz, 0, 1, prze) for q = -1, 1, 2 do local a = b:at(q * .28, -.24, .1, q * 8, 1, nk) a:m(0, 0, -4.4, 3.2, 3.2, 5, DC) a:m(0, -.7, -6, 3.6, 4.6, 2.2, ZC) a:m(0, 0, -4, 3.8, 3.8, 1, SW) end
	b:m(0, 4.6, -2.6, 13, 6, 1.2, DC) M.kocur(b, w)
	return dus(o, { prog = .5 })
end

-- ---------- rozkazy: zwój z obrazkiem nad głową króla ----------
local IK = {
	{ "...###...", "..#...#..", ".#.##..#.", ".#..##.#.", ".#..##.#.", ".#.##..#.", "..#...#..", "...###..." }, -- kłębek: bez turlania (przekreślony)
	{ ".........", "#.......#", "##.....##", "###.#.###", "##.....##", "#.......#", ".........", "........." }, -- strzałki do środka
	{ "#..#..#..", "##.##.##.", ".##.##.##", "..#..#..#", ".##.##.##", "##.##.##.", "#..#..#..", "........." }, -- naprzód, naprzód
	{ ".......##", "......###", ".....###.", "#...###..", "##.###...", ".####....", "..###....", ".#..##..." }, -- miecz
}
function M.zwoj(i, f)
	local o = R.model(45, 2.3) local z = ({ 0, .5, 1, .5 })[f + 1]
	o:m(0, 0, 1 + z, 14, 1, 14, PAP) o:m(0, .4, 1 + z, 15, .6, 14, SW) for _, y in { 0, 14 } do o:m(0, 0, y + z, 16, 2, 2, SW) for q = -1, 1, 2 do o:m(q * 8.6, 0, y - .3 + z, 1.6, 2.6, 2.6, ZL) end end
	for y, s in IK[i] do for x = 1, 9 do if s:sub(x, x) == "#" then o:m((x - 5) * 1.25, -.7, 2.4 + z + (8 - y) * 1.32, 1.25, .5, 1.32, i == 4 and y > 5 and x < 5 and DY or INK) end end end
	if i == 1 then local s = o:at(0, -.12, .8 + z * .1, 0, 1, 0, 45) s:m(0, 0, -7.4, 1.8, .5, 14.8, PAL.czer) end
	tar(o, 5.4, -1, 1.4 + z, 3.4, .8, PAL.czer)
	return dus(o, { prog = .8, hatch = false })
end
-- nocny wartownik na rozkaz: r z 8 kierunków; 0-1 czeka z halabardą, 2 pcha, 3-4 śpi
function M.gwar(r, f) return W.WYG.s5straz.f(r * 45, f < 2 and "mierzy" or f == 2 and "dzga" or "spi", f < 2 and f or f == 2 and 1 or f - 3) end
-- pieczęć: wielki stempel; 0 w locie, 1 wciśnięty
function M.pieczec(f, k)
	local o = R.model(45, 2.5 * (k or 1)) local z = f == 1 and 0 or 1
	o:m(0, 0, 0, 20, 9, 2.4, PAL.czer) o:m(0, 0, 2, 21, 10, 3, ZC) o:m(0, 0, 4.8, 17, 7.6, 1.6, ZL) kr(o, 0, 0, 6.2, 7, 2, ZC) kr(o, 0, 0, 8, 4.6, 8, PAL.s5dre) kr(o, 0, 0, 11, 5.4, 2, PAL.s5drej) H.kula(o, 0, 0, 15, 8, PAL.s5dre, PAL.s5drej)
	o:m(0, -5.2, 2.6, 12, .5, 1.6, ZJ) return dus(o, { prog = .5 })
end
-- rolka dywanu na końcu rozwijającego się pasa, r z 8 kierunków
function M.rolka(r, f) local o = R.model(r * 45, 1.9) H.walec(o, 0, 0, 3, 6, 15, f % 2 == 0 and DY or DC) H.walec(o, 0, 0, 3, 3.4, 15.8, ZL) for i = -1, 1, 2 do o:at(i * .74, 0, .3, 0, 1, f * 45):m(0, 0, -2.6, .6, .8, 5.2, ZJ) end return dus(o, { prog = .5, hatch = false }) end
function M.pusto(f) local o = R.model(45, 1) o:m(0, 0, 0, .1, .1, .1, DC) return R.duszek(o, { prog = .9, hatch = false, cien = false }) end
function M.pioro(f) local o = R.model(45 + f * 45, 1.6) o:at(0, 0, .2, 0, 1, f * 45, 20):m(0, 0, 0, 1.6, 4, .5, PAP) return dus(o, { prog = .7, hatch = false, cien = false }) end
function M.koronaL(f, mag) local o = R.model(45 + f * 22.5, 2.15) M.korona(o:at(0, 0, .2, 0, 1, f * 30), 9.4, mag) return dus(o, { prog = .5, hatch = false }) end

M.POC = { s5piecz = function(f) return M.pieczec(f) end, s5pieczW = function(f) return M.pieczec(f, 1.5) end, s5pioro = M.pioro, s5tronZ = M.tronZ, s5korF = function(f) return M.koronaL(f, false) end, s5korM = function(f) return M.koronaL(f, true) end }
M.ILE = { s5piecz = 2, s5pieczW = 2, s5pioro = 8, s5tronZ = 1, s5korF = 8, s5korM = 8 }
for i = 1, 4 do M.POC["s5zwoj" .. i] = function(f) return M.zwoj(i, f) end M.ILE["s5zwoj" .. i] = 4 end
for r = 0, 7 do M.POC["s5gwar" .. r] = function(f) return M.gwar(r, f) end M.ILE["s5gwar" .. r] = 5 end
for r = 0, 15 do M.POC["s5dywan" .. r] = M.pusto M.ILE["s5dywan" .. r] = 1 end
M.WYG = { s5krol = { f = M.krol, n = { stoi = 4, idzie = 8, tup = 4, hop = 3, kaze = 2, dywan = 3, pieczec = 3, rodeo = 4, spadl = 2, ryk = 4, dumny = 2, trzask = 3 }, osiem = { stoi = true, hop = true, kaze = true, dywan = true, pieczec = true, rodeo = true, spadl = true, ryk = true, dumny = true, trzask = true }, nie = { trzask = true } } }
return M
