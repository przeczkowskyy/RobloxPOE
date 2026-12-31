--!native
--!optimize 2
-- Wygląd szklarza z pustyni 4, poziom 1 (MAESTRO GLASSPAW), i wszystkiego, co należy do jego walki. Ruch i ataki są w Pus4p1b.luau.
-- Gruby kremowy kocur w berecie i koszulce w paski: łapy ma ze szkła, na czole soczewki, a w nich piszczel, na której rośnie szklana kula. Śpiewa, bo uważa się za artystę.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = { SK = 2.15 }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZLO = PAL.tusz, PAL.papier, PAL.zloto
local MO, MOC, MOJ = PAL.p4mos, PAL.p4mosc, PAL.p4mosj
local SZ, SZJ, SZC, BL, ZB = PAL.p4szk, PAL.p4szkj, PAL.p4szkc, PAL.p4blask, PAL.p4zlb
local FU, FUC, WAS, CZ, CZC, CZJ = PAL.krem, PAL.p4mur, PAL.p4gra, PAL.czer, PAL.czerc, PAL.czerj
local FAR, FARC = PAL.skora, PAL.p4mosc -- skórzany fartuch
local function kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- tarcza stojąca przodem do -y, środek na wysokości z
local function tarcza(o, x, y, z, r, gr, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], gr, r * q[2], k) end end
-- kula o średnicy r, środek w (x, y, z); a = barwa dołu, b = góry
local function kula(o, x, y, z, r, a, b) for i, q in { { -.5, .56, .14 }, { -.38, .84, .16 }, { -.23, 1, .44 }, { .2, .86, .17 }, { .36, .56, .14 } } do kr(o, x, y, z + q[1] * r, r * q[2], q[3] * r, i < 3 and a or b) end end
M.kr, M.tarcza, M.kula = kr, tarcza, kula
-- odcinek od punktu a do b (0,1 klocka): układ w punkcie a, w którym -z patrzy na b; drugi wynik to długość
local function odc(o, a, b)
	local dx, dy, dz = b[1] - a[1], b[2] - a[2], b[3] - a[3]
	local h = sqrt(dx * dx + dy * dy) local l = sqrt(h * h + dz * dz)
	return o:at(a[1] * .1, a[2] * .1, a[3] * .1, math.deg(math.atan2(dx, -dy)), 1, math.deg(math.atan2(-h, -dz))), l
end
M.odc = odc
-- szkło na końcu piszczeli: g = 0 zimne, 1 ciepłe, 2 płynny żar
local function szklo(o, x, y, z, r, g)
	kula(o, x, y, z, r, g == 2 and CZ or g == 1 and PAL.p4fioj or SZ, g == 2 and CZJ or g == 1 and PAL.roz or SZJ)
	if g == 2 then kula(o, x, y, z, r * .7, CZJ, ZB) end
	if r > 3 then for _, q in { { -.32, -.46 }, { .46, -.3 }, { -.3, .47 }, { .47, .3 } } do o:m(x + q[1] * r, y + q[2] * r, z + r * .1, r * .16, r * .16, r * .22, g == 2 and ZB or PAP) end end
end
M.szklo = szklo
-- piszczel od ustnika a do końca b, na końcu kula r
local function piszczel(o, a, b, r, g)
	local f, l = odc(o, a, b)
	f:m(0, 0, -l, 1.1, 1.1, l, MO) f:m(0, 0, -1.4, 1.7, 1.7, 1.4, MOJ) f:m(0, 0, -l * .42, 1.8, 1.8, l * .24, FAR) f:m(0, 0, -l * .44, 2, 2, .7, MOJ) f:m(0, 0, -l * .19, 2, 2, .7, MOJ) f:m(0, 0, -l, 1.7, 1.7, 1.6, r and g == 2 and CZJ or MOJ)
	if r then local e = 1 + r * .4 / l szklo(o, a[1] + (b[1] - a[1]) * e, a[2] + (b[2] - a[2]) * e, a[3] + (b[3] - a[3]) * e, r, g) end
end
-- ręka: bark a, dłoń b, łokieć wygięty o e; od łokcia w dół jest ze szkła
local function reka(o, q, a, b, e)
	local s = { (a[1] + b[1]) / 2 + q * (e or 2.4), (a[2] + b[2]) / 2 + 1, (a[3] + b[3]) / 2 - 1.6 }
	local f, l = odc(o, a, s) f:m(0, 0, -l, 3.6, 3.8, l + 1.4, PAP) f:m(0, 0, -l * .55, 3.8, 4, 1, SZC) f:m(0, 0, -l, 4.4, 4.6, 1.5, PAP)
	f, l = odc(o, s, b) f:m(0, 0, -l + .4, 2.6, 2.6, l, SZ) f:m(0, 0, -l * .7, 3.1, 3.1, 1, SZJ)
	kula(o, b[1], b[2], b[3], 4.2, SZ, SZJ) o:m(b[1], b[2], b[3] - .8, 2.2, 4.6, 1.6, PAP)
end

-- ---------- pozy ----------
local POZ = {
	-- piszczel stoi przy nodze jak laska dyrygenta
	stoi = function(f) local s = ({ 0, .4, .8, .4 })[f + 1] return { z = s, pi = { { -11.4, -3, 27 + s }, { -11.4, -4, -5 } }, rp = { -10.8, -3.2, 15 + s }, rl = { 9.4, -3.4, 7 + s }, og = s * 9, kl = 2.6, g = 1 } end,
	idzie = function(f) local a = f / 8 * 2 * pi return { z = abs(cos(a)) * 1.2, bok = sin(a) * 5, kr = sin(a), pi = { { -13, -1, 19 }, { 15, -7, 12 } }, rp = { -6, -5, 15.4 }, rl = { 7, -6.4, 13.4 }, og = sin(a) * 16, kl = 2.6, g = 1 } end,
	-- dmucha: 0 nabiera powietrza, 1-3 kula rośnie, 4 puszcza (piszczel w górze)
	dmucha = function(f)
		if f == 0 then return { chyl = -8, gl = -14, pol = 0, ust = "o", oko = "zamk", pi = { { -1, -8.6, 21 }, { -2, -22, 11 } }, rp = { -4, -11, 18.6 }, rl = { 4, -14, 15.6 }, kl = 4, g = 2, br = 1.14, tw = 6 } end
		if f == 4 then return { chyl = -9, gl = -8, pol = .2, ust = "o", oko = "duze", pi = { { -4, -8, 17 }, { -9, -20, 27 } }, rp = { -5, -10, 19 }, rl = { 6, -8, 18 }, tw = -6 } end
		return { chyl = 6 + f * 2, gl = 4, pol = .4 + f * .22, oko = "zmruz", pi = { { 0, -8, 21.6 }, { 0, -19, 12 } }, rp = { -4, -10.6, 18 }, rl = { 4, -13.4, 15.6 }, kl = 4 + f * 2.6, g = f < 3 and 2 or 1, br = 1.06 }
	end,
	-- dyryguje: piszczel jak batuta (soczewki, pryzmat)
	dyryguje = function(f) return { gl = -8, tw = f == 0 and -10 or 10, pi = f == 0 and { { -11, -5, 21 }, { -17, -14, 34 } } or { { -12, -7, 17 }, { -26, -14, 20 } }, rp = f == 0 and { -12, -6.6, 23 } or { -13.6, -8, 17.4 }, rl = f == 0 and { 15, -3, 17 } or { 13, -5, 25 }, gog = 1, oko = "gogle", ust = "o", og = f * 20 - 10 } end,
	-- tupie piszczelą o posadzkę: 0 w górze, 1 w ziemi
	stuk = function(f) return f == 0 and { chyl = -7, gl = -10, z = .8, pi = { { -1, -8, 37 }, { -2, -10, 12 } }, rp = { -3, -8.6, 25 }, rl = { 3, -9, 21 }, oko = "zlosc", ust = "zab" } or { chyl = 12, gl = 6, z = -1, pi = { { 0, -10, 22 }, { 0, -12, -3 } }, rp = { -3, -11, 15 }, rl = { 3, -11, 11 }, oko = "zlosc", ust = "zab" } end,
	-- trzyma piszczel jak kij i czeka na bańkę: 0-1 kołysze, 2 uderza
	kij = function(f) return f < 2 and { chyl = 4, tw = 34 + f * 5, gl = 4, pi = { { -7, -4, 22 }, { -15, 4, 40 } }, rp = { -7.6, -4, 23 }, rl = { -4.6, -6.6, 19.6 }, oko = "zlosc", ust = "zab", og = f * 24, kr = .4 } or { chyl = 4, tw = -52, gl = 2, pi = { { 3, -8, 17 }, { 25, -20, 15 } }, rp = { 6, -10, 17 }, rl = { 9.4, -9.4, 16 }, oko = "duze", ust = "o", kr = -.5 } end,
	-- kręci rozżarzonym szkłem nad głową i dookoła
	kreci = function(f) local a = f * pi / 2 return { gl = -4, z = f % 2 * .5, pi = { { 0, -4, 33 }, { cos(a) * 21, sin(a) * 21 - 4, 33 } }, rp = { -2.6, -4, 32.4 }, rl = { 3, -4, 32.4 }, kl = 6.4, g = 2, oko = "zlosc", ust = "zab", e = 1 } end,
	-- wysoki ton: łapa na sercu, druga w bok, paszcza jak wrota
	spiew = function(f) return { chyl = -6, gl = -16, z = f % 2 * .5, br = 1.12, pi = { { 10.6, -3, 27 }, { 11, -4, -4 } }, rl = { 10.8, -3.4, 16 }, rp = f < 2 and { -4, -9, 17 } or { -16, -7, 24 }, ust = "spiew", uf = f % 2, oko = "zamk", og = f * 14 } end,
	-- bez tchu, siedzi i dyszy; beret zsunął mu się na oko
	okno = function(f) return { siad = true, chyl = 4 - f % 2 * 2, gl = -4, bok = ({ -2, 2, 3, -1 })[f + 1], z = -7 - f % 2 * .5, pi = { { 13, -7, 1 }, { 6, -27, .4 } }, rp = { -8, -7, 6 }, rl = { 8.4, -7, 6 }, ust = "jezyk", oko = "wir", uf = f, ber = 1, pk = true } end,
	-- soczewka go przypaliła: podskakuje i dmucha sobie na ogon
	parzy = function(f) return { z = f % 2 * 3.4, chyl = 8, bok = f % 2 * 10 - 5, gl = -10, kr = f % 2 == 0 and .8 or -.8, rp = { -10, -4 + f % 2 * 6, 25 }, rl = { 10, 2 - f % 2 * 6, 25 }, ust = "spiew", uf = f % 2, oko = "duze", zar = f, og = 60 } end,
	ukl = function(f) return f == 0 and { chyl = 30, gl = 10, z = -.6, pi = { { -12, -2, 22 }, { -20, 8, 34 } }, rp = { -12.4, -2, 22 }, rl = { 3, -9, 11 }, oko = "zamk" } or { gl = -8, pi = { { -11, -5, 21 }, { -17, -14, 34 } }, rp = { -12, -6.6, 23 }, rl = { 14, -4, 24 }, oko = "zwykle", ust = "zab" } end,
	-- koniec: dmucha, a kula rośnie w jego stronę
	pada = function(f) return { chyl = 6 - f, gl = 4 - f, pol = 1, oko = "duze", tr = f % 2 * 2 - 1, pi = { { 0, -8, 21.6 }, { 0, -14 - f * .7, 16 } }, rp = { -4, -9.6, 18.6 }, rl = { 4, -10.4, 17 }, br = 1.1, kl = 5 + f * 2.1, g = f < 4 and 1 or 0 } end,
}
-- ---------- szklarz ----------
local function postac(o, an, f)
	local p = POZ[an](f)
	local z, br, kk = p.z or 0, p.br or 1, p.kr or 0
	-- nogi: bufiaste spodnie i kapcie z zadartym noskiem
	for q = -1, 1, 2 do
		if p.siad then o:m(q * 5, -7.6, 0, 4.4, 9, 3.6, PAL.p4fio) o:m(q * 5.4, -12.6, .2, 4.2, 3.4, 5, CZC) o:m(q * 5.4, -13.2, 5, 2.2, 2, 1.6, ZLO)
		else local k = kk * q o:m(q * 4, -k * 3, max(0, k) * 1.4, 5, 7.4, 2.2, CZC) o:m(q * 4, -k * 3 - 4, max(0, k) * 1.4 + 1, 2.6, 2, 2.4, CZC) o:m(q * 4, -k * 3 - 4.4, max(0, k) * 1.4 + 3.2, 1.5, 1.5, 1.4, ZLO) o:m(q * 3.8, -k * 1.8, max(0, k) * 1.4 + 2, 6, 6.4, 4 + z * .6, PAL.p4fio) end
	end
	local b = o:at(0, 0, .5 + z * .1, p.tw or 0, 1, p.chyl or 0, p.bok or 0)
	-- brzuch jak bania, koszulka w paski
	for i, r in { 13, 16, 17.4, 17.2, 15.6, 13.4 } do kr(b, 0, 0, (i - 1) * 2.2, r * (i > 2 and br or 1), 2.3, i % 2 == 0 and PAP or SZC) end
	b:m(0, 0, 12.6, 13 * br, 9 * br, 2.6, PAP) kr(b, 0, 0, 14.4, 9.6, 1.6, CZ) b:m(-2.4, -5.6, 11.8, 2.4, 1.4, 3.4, CZ) b:m(.2, -5.8, 12.6, 2, 1.4, 2.6, CZC)
	-- fartuch ze śladami żaru, w kieszeni szczypce i szklany kotek
	local w = 8.9 * br
	b:m(0, -w, .4, 10, 1, 9.4, FAR) b:m(0, -w - .4, .4, 8.8, .8, 4, FARC) b:m(0, -w + .8, 9.6, 6.6, 1, 2.6, FAR) b:m(0, -w - .5, 4, 9.4, .7, .7, MOJ) b:m(-2.6, -w - .9, 3, .9, .7, 4.4, PAL.stalj) b:m(-1.4, -w - .9, 3, .9, .7, 3.6, PAL.stal) b:m(2.4, -w - 1, 3.4, 2, .8, 2.4, SZJ) b:m(1.7, -w - 1, 5.8, .6, .8, .8, SZJ) b:m(3.1, -w - 1, 5.8, .6, .8, .8, SZJ) b:m(2.6, -w - .6, 8, 1.3, .5, 1.3, INK) b:m(-3, -w - .6, 1.4, 1, .6, 1, INK)
	for q = -1, 1, 2 do b:m(q * 3.6, -w + 1.6, 11, 1.2, 1.4, 3.6, FARC) end
	-- puszysty ogon zagięty w górę; po spotkaniu ze słońcem się pali
	local ox = sin(math.rad(p.og or 0))
	for i = 0, 6 do local x, y, t = ox * i * 1.7, 7.4 + min(i, 3.4) * 1.9, .6 + i * i * .42 kr(b, x, y, t, i < 2 and 4 or i < 5 and 5 or 6 - (i - 4), 3.4 + i * .3, i > 4 and (p.zar and CZJ or CZC) or FU) if i == 6 and p.zar then kr(b, x, y, t + 3, 3.4, 3 + p.zar % 2 * 2, CZ) b:m(x, y, t + 4, 1.8, 1.8, 4 + p.zar % 2 * 2, ZB) end end
	-- ręce i piszczel
	if p.pi and not p.pk then piszczel(b, p.pi[1], p.pi[2], p.kl, p.g) elseif p.pi then piszczel(o, p.pi[1], p.pi[2]) end
	reka(b, -1, { -7.4 * br, -.6, 13.4 }, p.rp, p.e) reka(b, 1, { 7.4 * br, -.6, 13.4 }, p.rl, p.e)
	-- ---------- głowa ----------
	local h = b:at((p.tr or 0) * .06, -.1, 1.56, 0, 1, p.gl or 0, p.gb or 0)
	local pol = p.pol or 0
	h:m(0, 0, 0, 13, 10, 9, FU) h:m(0, 0, 1, 14, 9, 6.4, FU) h:m(0, 0, 8.6, 11, 8.6, 1.4, FU) h:m(0, 3.6, .6, 11, 4, 7, FU)
	for q = -1, 1, 2 do
		-- uszy, policzki (przy dmuchaniu jak balony), wąsiska
		h:m(q * 5.4, .6, 8.8, 3.8, 3, 3, FU) h:m(q * 5.6, .6, 11.6, 2.2, 2, 1.8, FU) h:m(q * 5.4, -1, 9.2, 2, .5, 2, PAL.roz)
		local a = 4.8 + pol * 4 kula(h, q * (4.4 + pol * 1.6), -4 - pol, 2.4, a, pol > .5 and PAL.roz or PAP, pol > .7 and CZJ or PAP)
		local w = h:at(q * (.1 + pol * .16), -.68 - pol * .16, (an == "spiew" and .24 or .1) - pol * .04, 0, 1, 0, q * (an == "spiew" and -30 or -8 - pol * 14)) w:m(q * 2.4, 0, 0, 4.6, 1.5, 1.7, WAS) w:m(q * 5.4, 0, .4, 2.6, 1.4, 2, WAS) w:m(q * 6.8, 0, 1.7, 1.5, 1.3, 2.4, WAS) w:m(q * 5.9, 0, 3.5, 1.6, 1.2, 1.2, WAS)
	end
	h:m(0, -6.8 - pol * .6, 3, 2.2, 1.4, 1.5, PAL.roz)
	-- usta
	local u = p.ust
	if u == "spiew" then h:m(0, -5.6, -4, 6.4, 1.6, 6.4, INK) h:m(0, -6, -3.8, 4.8, 1.4, 2 + p.uf * .8, CZ) h:m(0, -6.2, .2 - p.uf * .5, 1.1, 1.2, 1.6, CZJ) for q = -1, 1, 2 do h:m(q * 1.8, -6.5, 1.4, 1, .8, 1, PAP) end h:m(0, -5.4, -5, 6, 2, 1.4, PAP)
	elseif u == "o" then h:m(0, -6.6 - pol, .4, 2.2, .8, 2, INK) h:m(0, -6.9 - pol, .5, 1.2, .8, .8, CZ)
	elseif u == "zab" then h:m(0, -6, -1.8, 5.4, 1, 2.2, INK) h:m(0, -6.3, -1.2, 4.6, .9, 1.1, PAP) for q = -1, 1 do h:m(q * 1.4, -6.6, -1.2, .4, .6, 1.1, INK) end
	elseif u == "jezyk" then h:m(0, -6, -2, 4.4, 1, 2.4, INK) h:m(.4, -6.8, -4.6 - p.uf % 2 * .5, 2.6, 1, 3.8, CZJ)
	else h:m(0, -5.8, -.9, 2, .8, .7, INK) end
	-- oczy
	local ok = p.oko or "zwykle"
	for q = -1, 1, 2 do
		if ok == "gogle" or p.gog == 1 then -- przez soczewki widać ogromne ślepia
			tarcza(h, q * 3.4, -5.2, 6.2, 6.8, 1.6, MOJ) tarcza(h, q * 3.4, -5.7, 6.2, 5.6, 1.6, SZJ) h:m(q * 3.1, -6.8, 4.6, 2.4, .5, 3.2, INK) h:m(q * 3.1 - .5, -7, 6.4, .9, .4, .9, PAP)
		elseif ok == "zamk" then h:m(q * 3.2, -5.2, 5.6, 3, .6, .8, INK) h:m(q * 4.4, -5.2, 5, .8, .6, 1.4, INK) h:at(q * .32, -.5, .8, 0, 1, 0, q * -14):m(0, 0, 0, 3.6, .9, 1, WAS)
		elseif ok == "wir" then for i, c in { INK, PAP, INK } do tarcza(h, q * 3.2, -4.8 - i * .4, 6.4, 5 - i * 1.3, .6, c) end
		else
			local wy = ok == "zmruz" and 1.8 or ok == "duze" and 5 or 3.8
			h:m(q * 3.1, -5.1, 4.4, 4, .5, wy, PAP) h:m(q * 2.6, -5.4, 4.4 + wy * .12, 1.8, .4, wy * .7, INK) h:m(q * 2.6 - .4, -5.6, 4.4 + wy * .5, .7, .3, .8, PAP) h:m(q * 3.1, -5.2, 4.4 + wy, 4.2, .6, .7, INK)
			h:at(q * .32, -.52, ok == "duze" and 1 or .86, 0, 1, 0, q * (ok == "zlosc" and 20 or -8)):m(0, 0, 0, 4.2, .9, 1.2, WAS)
		end
	end
	-- soczewki na czole
	if p.gog ~= 1 then h:m(0, .2, 8.8, 13.4, 10, 1.2, MOC) for _, q in { { -3.1, 11.6, 5, SZJ }, { 2.5, 11.9, 5.6, SZJ }, { 6.3, 10.4, 3, PAL.p4fioj } } do tarcza(h, q[1], -4.8, q[2], q[3], 1.3, MOJ) tarcza(h, q[1], -5.3, q[2], q[3] - 1.2, 1.2, q[4]) h:m(q[1] - q[3] * .16, -6, q[2] + .2, .8, .3, 1, PAP) end
	else h:m(0, .2, 5.6, 14.4, 10, 1.2, MOC) h:m(0, -6, 6, 1.6, .8, .8, MOJ) h:m(7.6, -3, 6, 1.4, 1.4, 5, MOJ) tarcza(h, 8, -4.4, 12, 4, 1.2, MOJ) tarcza(h, 8, -4.9, 12, 3, 1.2, PAL.p4fioj) end
	-- beret
	local e = p.ber and h:at(-.2, -.24, .86, 0, 1, 16, 14) or h:at(.1, .1, .96, 0, 1, -4, 8)
	kr(e, .4, .8, 0, 9.6, 1.2, CZC) kr(e, 1.4, 1.4, 1, 12.6, 1.9, CZ) kr(e, 1.8, 1.6, 2.7, 9, 1.3, CZ) e:m(1.8, 1.6, 3.8, 1, 1, 2.2, CZC) if an == "okno" then for i = 0, 2 do local a = f * .8 + i * 2.1 h:m(cos(a) * 8, sin(a) * 7, 15, 1.6, 1.6, 1.6, i == 0 and ZB or BL) end end
end
function M.maestro(rot, an, f) local o = R.model(rot, M.SK) postac(o, an, f) return R.duszek(o, { prog = .7 }) end

-- ---------- rzeczy na arenie ----------
-- szklana banieczka widziana z przodu: sama obręcz i błyski, więc widać, co jest w środku; r = średnica, z = środek
local function obrecz(o, z, r, a, b, n)
	for i = 0, n - 1 do local k = i * 2 * pi / n local g = r * .1 o:at(cos(k) * r * .05, 0, (z + sin(k) * r * .62) * .1, 0, 1, 0, 90 - math.deg(k)):m(0, 0, -g / 2, r * pi / n * 1.36, g, g, (i * 3) // n % 2 == 0 and a or b) end
	for i = 0, 3 do local k = 2 + i * .24 o:at(cos(k) * r * .036, -.02, (z + sin(k) * r * .45) * .1, 0, 1, 0, 90 - math.deg(k)):m(0, 0, 0, r * .11, r * .08, r * .07, PAP) end
	o:m(r * .2, -.4, z - r * .4, r * .12, r * .06, r * .07, PAP) o:m(r * .28, -.4, z - r * .3, r * .06, r * .06, r * .06, PAP)
end
-- wielka soczewka w kocim stojaku; f = błysk 0..1, u = 1 odwrócona i rozpalona
function M.soczew(rot, f, u)
	local o = R.model(rot, 1.75)
	kr(o, 0, 0, 0, 13, 1.4, MOC) kr(o, 0, 0, 1.4, 9, 1, MO) for i = 0, 2 do local a = i * 2.09 + .5 o:m(cos(a) * 6, sin(a) * 6, 0, 3, 3, 2.2, MOJ) end
	o:m(0, 0, 2, 2.6, 2.6, 4, MO) kr(o, 0, 0, 3.4, 4.6, 1, MOJ)
	for q = -1, 1, 2 do o:m(q * 4.6, 0, 4.6, 8, 2, 1.6, MO) o:m(q * 9.4, 0, 4.6, 1.8, 2.2, 10.4, MO) o:m(q * 9.4, 0, 14.4, 2.8, 3, 2, MOJ) end
	local b = o:at(0, 0, 1.55, 0, 1, u == 1 and 10 or 16)
	tarcza(b, 0, 0, 0, 18, 2.4, MOJ) tarcza(b, 0, 0, 0, 16, 2.8, MOC) tarcza(b, 0, 0, 0, 15, 3.2, u == 1 and ZB or SZJ) tarcza(b, 0, 0, 0, 11, 3.9, u == 1 and PAP or BL) if u ~= 1 then tarcza(b, 0, 0, 0, 7, 4.3, SZJ) end
	for p = -1, 1, 2 do b:at(-.22, p * .2, .26, 0, 1, 0, 40):m(0, 0, -2.4, 1.3, .8, 5.4, PAP) b:at(.1 + f * .14, p * .2, .2, 0, 1, 0, 40):m(0, 0, -3.4, .8, .8, 7, PAP) end
	for q = -1, 1, 2 do b:m(q * 5.6, 0, 7.4, 3.4, 2.2, 2.4, MOJ) b:m(q * 6, 0, 9.6, 2, 2, 1.8, MOJ) end
	return R.duszek(o, { prog = .5 })
end
-- pryzmat: szklany ostrosłup z tęczą w środku, wisi i się obraca
local TE = { CZ, PAL.roz, ZB, PAL.zielj, SZ, PAL.p4graj, PAL.p4fioj }
M.TE = TE
function M.pryzmat(f)
	local o = R.model(0, 2.4) kr(o, 0, 0, 0, 7, .4, PAL.p4spod)
	local b = o:at(0, 0, .7 + (f % 4 < 2 and .06 or 0) * (f % 2 + 1), f * 22.5)
	for i = 0, 4 do b:m(0, 0, -i * 1.3 - .6, 9 - i * 2, 9 - i * 2, 1.4, i == 0 and SZ or SZC) end
	for i = 0, 6 do local w = 9.4 - i * 1.3 b:m(0, 0, i * 1.5 + .7, w, w, 1.6, SZJ) for q = 0, 1 do b:at(0, 0, 0, q * 90):m(0, 0, i * 1.5 + .7, w + .6, w * .62, 1.5, TE[i + 1]) end end b:m(0, 0, 11, 1.2, 1.2, 1.6, PAP)
	return R.duszek(o, { prog = .4 })
end
-- butla, z której wychodzi na scenę: 0 pusta, 1-2 coś się w niej rusza, 3 pęka
function M.butla(f)
	local o = R.model(45, 2.5)
	kr(o, 0, 0, 0, 17, 1.4, MOC)
	for i, r in { 15, 18, 19.4, 19.4, 18, 15.4, 11.6, 7.6 } do kr(o, 0, 0, i * 2.4 - 1, r, 2.5, (i == 1 or i == 8) and SZ or SZJ) end
	kr(o, 0, 0, 20.4, 6.4, 6, SZJ) kr(o, 0, 0, 25.4, 8, 1.4, MOJ) kr(o, 0, 0, 26.6, 6, 3, MOC) kr(o, 0, 0, 29, 7, 1, MO)
	for i, q in { { -6, 10, 1.4, 6 }, { -4.4, 16, 1.2, 2.4 }, { 5.6, 6, 1.2, 2 } } do o:m(q[1], -9.4 + abs(q[1]) * .26, q[2], q[3], 1.2, q[4], PAP) end
	if f == 1 or f == 2 then -- rozpłaszczony nos, wąsy i wielkie oczy tuż za szkłem
		local x = f == 1 and -1 or 1.4 for q = -1, 1, 2 do o:m(x + q * 2.6, -9.9, 11.6, 3.8, .6, 4.4, PAP) o:m(x + q * 2.6 - 1 + f * .7, -10.2, 12, 1.8, .5, 2.8, INK) o:m(x + q * 3.2, -9.9, 8.6, 5.6, .8, 1.8, WAS) o:m(x + q * 6.2, -9.4, 9.6, 1.6, .8, 2.4, WAS) o:m(x + q * 5.8, -9.6, 4.4, 3, .8, 3, SZ) end o:m(x, -10.2, 9.6, 2.2, .6, 1.6, PAL.roz) o:m(x, -9.8, 6.6, 2, .6, 1.4, INK)
	elseif f == 3 then for _, q in { { -3, 6, 6, .7, 30 }, { 2, 9, 9, .7, -50 }, { -1, 14, 7, .7, 70 }, { 4, 15, 5, .7, 20 }, { -5, 13, 5, .7, -20 } } do o:at(q[1] * .1, -.99, q[2] * .1, 0, 1, 0, q[5]):m(0, 0, -q[3] / 2, q[4], .6, q[3], INK) end end
	return R.duszek(o, { prog = .7 })
end
-- pamiątka: szklana kula ze śniegiem, a w środku on sam, malutki; f = 0..3 puka w szybę
function M.pamiatka(f)
	local o = R.model(45, 2.5)
	kr(o, 0, 0, 0, 17, 2.4, MOC) kr(o, 0, 0, 2.4, 15, 1.4, MO) kr(o, 0, 0, 3.6, 13, .8, MOJ) o:m(0, -8, .6, 8, 1, 1.8, ZLO) o:m(0, -8.4, 1.2, 5.6, .5, .6, INK)
	local s = o:at(0, .3, .42) for i, r in { 9, 13, 15 } do kr(s, 0, 1.4, (i - 1) * 1.1, r, 1.2, SZC) end kr(s, 0, 0, 2.6, 13, 1, PAP) kr(s, 1, .6, 3.4, 8, .8, PAP)
	postac(s:at(f == 3 and .08 or 0, -.1, .34, 0, .32), ({ "kij", "stoi", "kij", "parzy" })[f + 1], f == 0 and 2 or f % 2)
	for i = 0, 8 do local a = i * 2.4 + 1 s:m(sin(a) * 6.4, -2 + cos(a) * 1.4, 6 + (i * 3.1 + f * 3) % 11, .8, .8, .8, PAP) end
	obrecz(s:at(0, -.62, 0), 10.6, 19, SZJ, BL, 18)
	return R.duszek(o, { prog = .6 })
end

-- ---------- pociski ----------
M.POC = {}
-- wydmuchana kula: od żaru do zimnego szkła
function M.POC.p4mkula(f) local o = R.model(45 + f * 22.5, 1.5) local q = f % 4 szklo(o, 0, 0, 7 + (q % 2) * .5, 11 + (q % 2) * .6, f < 3 and 2 or f < 6 and 1 or 0) return R.duszek(o, { prog = .45 }) end
-- okruch szkła, wiruje
function M.POC.p4mokruch(f) local o = R.model(f * 45, 1.6) local b = o:at(0, 0, .5, 0, 1, f * 45) b:m(0, 0, -4, 1.6, 1.2, 8, SZJ) b:m(0, 0, -2.6, 3, 1.4, 4.6, SZ) b:m(-.4, -.5, -1.6, .9, 1, 4, PAP) return R.duszek(o, { prog = .4 }) end
-- bańka-więzienie: 0-3 leci pusta, 4-6 trzyma kotka (coraz bardziej popękana)
function M.POC.p4mbania(f)
	local o = R.model(45, 1.6) local e = f < 4 and ({ 0, .6, 0, -.6 })[f + 1] or 0
	obrecz(o, 15, 24 + e, SZJ, f > 3 and SZ or BL, 20)
	if f < 4 then for i = 0, 2 do local a = f * .8 + i * 2.1 o:m(cos(a) * 6, 0, 13 + sin(a) * 6, 1.2, 1.2, 1.2, PAP) end end
	for i = 1, (f - 4) * 3 do local a = i * 2.2 local x, z = cos(a) * 7, sin(a) * 7 o:at(x * .1, -.03, (13 + z) * .1, 0, 1, 0, i * 50):m(0, 0, -3, .7, .5, 6, INK) o:at((x + 1.6) * .1, -.03, (12 + z) * .1, 0, 1, 0, i * 50 + 60):m(0, 0, -1.6, .6, .5, 3.4, INK) end
	return R.duszek(o, { prog = .35 })
end
-- wbite w posadzkę szkło, które czeka na wysoki ton: 0-1 błyska, 2-3 dzwoni
function M.POC.p4mkolec(f) local o = R.model(45 + f % 2 * 3, 1.65) local q = f > 1 for i = 0, 4 do local a = i * 1.26 local x, y = cos(a) * 2.6, sin(a) * 2.6 if i == 4 then x, y = 0, 0 end local h = i == 4 and 9 or 4 + i % 3 * 1.4 o:at(x * .1, y * .1, 0, i * 29, 1, 0, x * 4):m(0, 0, 0, 2.2, 2.2, h * .7, q and ZB or SZ) o:at(x * .1, y * .1, 0, i * 29, 1, 0, x * 4):m(0, 0, h * .7, 1.2, 1.2, h * .3, (i + f) % 2 == 0 and PAP or SZJ) end if f % 2 == 1 then o:m(0, 0, 10, .8, .8, 3, PAP) o:m(0, 0, 11, 2.8, .8, .8, PAP) end return R.duszek(o, { prog = .4 }) end
M.POC.p4mpryz = M.pryzmat
-- koralik światła na promieniu od soczewki do plamy
function M.POC.p4mprom(f) local o = R.model(45, 1.2) local k = 2.2 + f % 3 * .7 o:m(0, 0, 0, k, k, k, f % 2 == 0 and ZB or PAP) o:m(0, 0, k * .2, k + 1, k * .5, k * .6, PAP) return R.duszek(o, { prog = .95 }) end
function M.POC.p4mdrga(f) return M.POC.p4mkolec(2 + f) end -- szkło, które już dzwoni
-- plama światła spod soczewki: płomyki i błysk
function M.POC.p4mplama(f) local o = R.model(45, 1.5) for i = 0, 8 do local a = i * .7 + f * .35 local h = 1.6 + (i * 2 + f) % 3 * 1.3 local x, y = cos(a) * 5, sin(a) * 5 o:m(x, y, 0, 3, 3, h, (i + f) % 2 == 0 and CZ or CZJ) o:m(x, y, h, 1.5, 1.5, 1.4, ZB) end kr(o, 0, 0, 0, 7, 1.6, ZB) local q = f % 2 == 0 and 1 or 1.4 o:m(0, 0, 3.4 - 3.4 * q, 1.3, 1.3, 9 * q, PAP) o:m(0, 0, 3.4, 7 * q, 1.3, 1.3, PAP) return R.duszek(o, { prog = .4 }) end
-- ---------- szklana armatka ----------
-- GLASS CANNON: boi się własnego huku. f: 0-3 stoi i drży, 4-11 toczy się, 12-15 rozgrzewa się przed strzałem, 16-17 właśnie wypaliła, 18-19 ucieka; p = ile razy już pękła (0..3)
function M.armata(rot, f, p)
	local o = R.model(rot, 1.75)
	local jedzie, grzeje, huk, ucieka = f > 3 and f < 12 or f > 17, f > 11 and f < 16, f == 16 or f == 17, f > 17
	local dr = p > 1 and (f % 2 == 0 and .5 or -.5) or f < 4 and (f % 2 == 0 and .2 or -.2) or 0
	local kolo_ = jedzie and (f - 4) * 45 or huk and 30 or 0
	-- laweta z ogonem i dwa mosiężne koła
	o:m(0, 3.4, 2.4, 5, 8, 1.8, MOC) o:at(0, .72, .3, 0, 1, 26):m(0, 1.6, -1, 3, 6.4, 1.8, MOC) o:m(0, 10.4, .2, 3.6, 1.6, 1.6, MOJ)
	for q = -1, 1, 2 do
		local w = o:at(q * .56, 0, .46, 90, 1, 0, kolo_) tarcza(w, 0, 0, 0, 9, 1.8, MOC) tarcza(w, 0, 0, 0, 6.6, 2.2, PAL.p4ton) for i = 0, 3 do w:at(0, 0, 0, 0, 1, 0, i * 45):m(0, 0, -3.8, 1.1, 2, 7.6, MO) end tarcza(w, 0, 0, 0, 2.6, 3, MOJ)
	end
	o:m(0, 0, 3.8, 12, 1.4, 1.4, MO)
	-- lufa z grubego szkła; przed strzałem robi się w niej żar
	local z = grzeje and f - 11 or 0
	local cof = huk and (f == 16 and 3 or 1.4) or 0
	local b = o:at(dr * .1, cof * .1, .82, 0, 1, huk and -14 or ucieka and 8 or -5, 0)
	local function c(i, k) return z >= i and (z > i and ZB or CZJ) or k end
	kula(b, 0, 5, 0, 8.4, c(1, SZC), c(1, SZ)) b:m(0, 10.4, -.8, 2.6, 2.4, 2.6, MOJ)
	b:m(0, 1.4, -4, 8, 4.6, 8, c(1, SZ)) b:m(0, 1.4, -3, 9, 4.6, 6, c(1, SZ)) b:m(0, -2.6, -3.6, 7.2, 4, 7.2, c(2, SZJ)) b:m(0, -6, -3.4, 6.6, 3.4, 6.8, c(3, SZJ)) b:m(0, -.6, -4.3, 8.8, 1, 8.6, MOJ)
	b:m(0, -8.4, -4.2, 8.6, 2, 8.4, MO) b:m(0, -8.6, -3.4, 9.4, 1.6, 6.8, MOJ) b:m(0, -9.6, -2.6, 5.2, .5, 5.2, huk and ZB or z > 2 and CZJ or INK)
	b:m(-3, 1.2, 4, 1.4, 5, .5, PAP) b:m(-2.4, -3.4, 3.6, 1.2, 3, .5, PAP)
	-- uszy i wielkie oczy na wierzchu; przy strzale zaciska je ze strachu
	for q = -1, 1, 2 do
		b:m(q * 3, 5.6, 3.6, 2.4, 2, 2.4, SZ) b:m(q * 3, 5.6, 5.8, 1.4, 1.4, 1.6, SZJ)
		if z > 2 or huk then b:m(q * 2.5, -5.4, 3.6, 4.2, 2, 3.4, SZJ) b:m(q * 2.5, -6.6, 4.8, 3.4, .5, .9, INK) b:at(q * .3, -.67, .62, 0, 1, 0, q * 24):m(0, 0, 0, 2.4, .5, .8, INK)
		else b:m(q * 2.5, -5.4, 3.6, 4.2, 2, 5, PAP) b:m(q * 2.5 + (f % 4 < 2 and -.4 or .5), -6.6, 4.6, 1.7, .5, ucieka and 1.4 or 2.6, INK) b:m(q * 2.5 - .6, -6.9, 6.4, .8, .4, .9, PAP) b:at(q * .26, -.6, .92, 0, 1, 0, q * -20):m(0, 0, 0, 3.8, 1.6, .9, SZC) end
	end
	-- lont i pęknięcia
	b:at(0, .7, .42, 0, 1, -30):m(0, 0, 0, .9, .9, 4, PAL.krem) if grzeje then b:at(0, .7, .42, 0, 1, -30):m(0, 0, 4 - z * .7, 2 + f % 2, 2 + f % 2, 2, ZB) end
	for i = 1, p * 3 do local a = i * 2.3 local x = i % 2 == 0 and 4.2 or -4.2 b:at(x * .108, (i * 1.7 % 9 - 5) * .1, (i % 3 - 1) * .18, 0, 1, a * 57):m(0, 0, -2, .5, .6, 4, INK) b:at((i % 3 - 1) * .24, (i * 2.3 % 8 - 5) * .1, .41, a * 57, 1, 90):m(0, 0, -1.6, .6, .5, 3.4, INK) end
	if huk then for i = 0, 5 do local a = i * 1.05 b:m(cos(a) * (3 + f % 2 * 2), -12 - f % 2 * 4 - i % 2 * 2, sin(a) * (3 + f % 2 * 2) - 1, 3.4 - f % 2, 3, 3, i % 2 == 0 and PAP or PAL.krem) end b:m(0, -12.4, -2, 4, 4, 4, ZB) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- wystrzał: kula światła, f = kierunek nieważny
function M.POC.p4mstrzal(f) local o = R.model(45 + f * 22.5, 1.6) kula(o, 0, 0, 7, 9, CZJ, ZB) kula(o, 0, 0, 7, 6 + f % 2, ZB, PAP) for i = 0, 3 do local a = i * pi / 2 + f o:m(cos(a) * 6, sin(a) * 6, 6 + i % 2 * 2, 1.6, 1.6, 1.6, SZJ) end return R.duszek(o, { prog = .4 }) end
return M
