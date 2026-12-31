--!native
--!optimize 2
-- Szepcząca dżungla, poziom 2: boss VENUS PAWTRAP. Rosiczka wrośnięta w środek areny, z czterema paszczami na długich pędach (każda jest osobnym stworem a1paszcza i nie da się jej zranić).
-- Pomysł: przynęta. Muchy latają za kotkiem; gdy paszcza kłapnie tam, gdzie jest mucha, zatyka się nią i przez chwilę można ją odciąć. Cztery odcięte paszcze = kwiat mdleje na długo.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, ZL, KRE = PAL.tusz, PAL.papier, PAL.zloto, PAL.krem
local VE, VC, VJ, PY, PC, MA, MJ, MC = PAL.a1ven, PAL.a1venc, PAL.a1venj, PAL.a1pys, PAL.a1pysc, PAL.a1mag, PAL.a1magj, PAL.a1magc
local kr = Na.kr

-- ---------- wygląd ----------
-- kwiat: cebula z korzeniami, szyja w kryzie z liści i kocia twarz w płatkach. an: stoi 4, wola 4 (śpiewa, płatki szeroko), kaze 3 (wskazuje liściem), szczy 2 (sypie zapachem), oglusz 2, pada 3
function B.wenus(rot, an, f)
	local o = R.model(rot, 2.7)
	local b, prze, gl, l, p, pl, usta, oczy = ({ 0, .3, .6, .3 })[f % 4 + 1], 0, 0, 30, 30, 0, 1, 1
	if an == "stoi" then prze = ({ -2, 0, 2, 0 })[f + 1] elseif an == "wola" then prze, gl, l, p, pl, usta = -8, -10, 96 + f % 2 * 12, 96 + (f + 1) % 2 * 12, 14, 2.6 elseif an == "kaze" then prze, l, p, gl = ({ -8, 10, 6 })[f + 1], 20, ({ 150, 84, 88 })[f + 1], ({ -6, 8, 4 })[f + 1] usta = 2
	elseif an == "szczy" then prze, l, p, usta, pl = 6, 60 + f * 30, 90 - f * 30, .6, -10 elseif an == "oglusz" then prze, gl, l, p, pl, oczy, usta = 24, 26 + f * 5, -6, -6, -34, 0, 1.6 elseif an == "pada" then prze, gl, l, p, pl, oczy = 20 + f * 26, 20 + f * 10, -10, -10, -40 - f * 10, 0 end
	-- korzenie jak łapy
	for i = 0, 7 do local a = i * pi / 4 + .3 for n = 0, 2 do o:m(cos(a) * (7 + n * 2.4), sin(a) * (7 + n * 2.4), 0, 3.4 - n * .7, 3.4 - n * .7, 3.4 - n * 1.1, n % 2 == 0 and PAL.a1pien or PAL.a1pienj) end end
	kr(o, 0, 0, 0, 15, 2, VC) kr(o, 0, 0, 1.8, 13.4, 5, VE) kr(o, 0, 0, 6.6, 10.4, 2.4, VE) for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 5.6, sin(a) * 5.6, 2, 1.3, 1.3, 5, VJ) end -- cebula w paski
	local s = o:at(0, 0, .88, 0, 1, prze)
	kr(s, 0, 0, 0, 5.6, 5.6 + b, VC) for i = 0, 2 do s:m(i % 2 == 0 and 2.6 or -2.6, -.6, 1 + i * 1.7, 1.6, .9, .9, KRE) end -- szyja z kolcami
	-- kryza z liści
	for i = 0, 7 do local a = i * 45 + 22 s:at(0, 0, .5 + b * .1, a, 1, 24):m(0, -4.4, 0, 3.6, 6, 1, i % 2 == 0 and VE or VJ) end
	-- liście jak ręce w rękawiczkach
	for q = -1, 1, 2 do local r = s:at(q * .2, 0, .36, 0, 1, 0, q * ((q > 0 and p or l) - 90)) r:m(q * 3, 0, 0, 6, 1.6, 1.6, VC) r:m(q * 7.4, 0, -.6, 5, 3.4, 1.4, VE) r:m(q * 10.6, 0, -.4, 3, 2.4, 1.2, VJ) for n = -1, 1 do r:m(q * 12.4, n * .9, -.3, 1.4, .7, .9, VJ) end r:m(q * 5.6, 0, -.7, 1.2, 2.6, 2, MA) end
	-- głowa: płatki dookoła kociej twarzy
	local h = s:at(0, -.04, .66 + b * .1, 0, 1, gl)
	for i = 0, 9 do local a = i * 36 local c = i % 2 == 0 and MA or PY if not (i == 5) then local t = h:at(0, .12, .5, 0, 1, 0, a) t = t:at(0, 0, .5, 0, 1, -pl) t:m(0, 0, 0, 4.4, 1.5, 5, c) t:m(0, 0, 4.4, 3, 1.4, 2, i % 2 == 0 and MJ or MA) t:m(0, -.9, .6, 1.2, .5, 4, MC) end end
	h:m(0, 2.8, 1.2, 7.4, 3.6, 6.6, VE) h:m(0, 4.8, 2.4, 4.4, 2.2, 4, VC) -- tył głowy
	h:m(0, -.6, 0, 9.4, 5.6, 9, VJ) h:m(0, -.6, 1, 11, 5.4, 6.6, VJ) h:m(0, -.6, 8.6, 7, 4.8, 1, VJ)
	for q = -1, 1, 2 do
		h:m(q * 3.4, -.4, 9, 3, 2.6, 2.4, VJ) h:m(q * 3.6, -.4, 11.2, 1.8, 2, 1.6, VJ) h:m(q * 3.4, -1.8, 9.2, 1.7, .6, 1.8, PY) -- uszy
		if oczy > 0 then h:m(q * 2.6, -3.5, 3.8, 2.9, .5, 3.2, PAP) h:m(q * 2.3, -3.8, 4, 1.5, .4, 2.4, PAL.a1fio) h:m(q * 2.2, -4, 4.4, .8, .3, 1.6, INK) h:m(q * 2.7, -3.8, 6.4, 3.4, .7, 1, PC) for n = 0, 2 do h:m(q * (3 + n * .8), -4.2, 7 + n * .1, .5, .5, 1.3, INK) end
		else for e = -1, 1, 2 do h:at(q * .26, -.37, .54, 0, 1, 0, e * 45):m(0, 0, -1.3, .7, .4, 2.6, INK) end end
		h:m(q * 4.4, -3.4, 2.2, 1.6, .5, 1.2, MJ) -- rumieniec
	end
	h:m(0, -3.7, 3, 1.4, .8, 1, PC) h:m(0, -3.6, 1.6 - usta * .5, 3.4, .6, usta, MC) h:m(0, -3.9, 1.6 + usta * .5 - .3, 3.8, .5, .8, MA) h:m(0, -3.9, 1.3 - usta * .5, 3, .5, .8, MA) if usta > 1.9 then h:m(0, -4, 1.5, 2.4, .3, .6, PAP) end
	h:m(2.4, -4, 1.4, .6, .4, .6, INK) -- pieprzyk
	if an == "szczy" then for i = 0, 3 do local a = i * 1.7 + f h:m(cos(a) * 8, -5 + sin(a) * 2, 2 + i * 2, 1.4, 1.4, 1.4, i % 2 == 0 and MJ or PAP) end end
	return R.duszek(o, { prog = 1, hatch = true })
end
-- paszcza: dwie klapy z zębami, w środku poduszeczki jak na łapie. an: 0 zamknięta, 1 uchylona, 2 szeroko, 3-4 żuje, 5-6 dławi się muchą, 7 odcięta
local function mucha(o, x, y, z, f) o:m(x, y, z, 2.6, 3.4, 2.4, INK) o:m(x, y - 2, z + .2, 2.4, 1.6, 2, PAL.fiolet) for q = -1, 1, 2 do o:m(x + q * .9, y - 2.9, z + .7, 1.1, .5, 1.3, PAL.czer) o:at((x + q * 1) * .1, (y + .4) * .1, (z + 2.2) * .1, q * 30, 1, 0, q * (f % 2 == 0 and -40 or 10)):m(q * 1.6, .8, 0, 3.4, 2.2, .4, PAP) end o:m(x, y - 3, z - .4, 1.6, .5, 1.4, PAP) end
function B.paszcza(rot, f)
	local o = R.model(rot, 2.3)
	local ot = ({ 6, 26, 62, 14, 4, 34, 40, 20 })[f + 1]
	local h = o:at(0, 0, f > 4 and .28 or .4, 0, 1, f == 7 and 14 or f == 2 and -14 or f > 4 and (f == 5 and 6 or -6) or 0, f > 4 and f < 7 and (f == 5 and 10 or -10) or 0)
	h:m(0, 5, -1.4, 4, 4, 3.4, VC) h:m(0, 3.4, -1.6, 7, 2, 4, VE) -- nasada pędu
	for q = -1, 1, 2 do
		local k = h:at(0, .26, 0, 0, 1, q * ot * -.9)
		k:m(0, -5.4, q > 0 and .3 or -1.9, 10.4, 9, 1.6, VE) k:m(0, -5.2, q > 0 and .3 or -1.9, 12.4, 6, 1.6, VE) k:m(0, -4.4, q > 0 and 1.7 or -2.9, 8, 6, 1, VC) k:m(0, -10, q > 0 and .3 or -1.9, 7, 1.2, 1.6, VJ)
		-- wnętrze z odciskiem łapy
		k:m(0, -5.2, q > 0 and -.2 or -.5, 9.4, 7, .6, PY) k:m(0, -3.8, q > 0 and -.5 or -.1, 3.8, 2.6, .5, MJ) for n = -1, 2 do k:m((n - .5) * 2.3, -6.8 + abs(n - .5) * .7, q > 0 and -.5 or -.1, 1.4, 1.7, .5, MJ) end
		-- zęby
		for n = -2, 2 do k:m(n * 2 + (q > 0 and .5 or -.4), -10.2 + abs(n) * .6, q > 0 and -1.8 or -.4, 1, 1, 2.4, KRE) end for e = -1, 1, 2 do for n = 0, 1 do k:m(e * 6, -3.6 - n * 3, q > 0 and -1.6 or -.4, 1, 1, 2.2, KRE) end end
	end
	-- ślepka na wierzchu, jak u krokodyla
	for q = -1, 1, 2 do local e = h:at(q * .28, .12, .2) e:m(0, 0, 0, 2.6, 2.4, 2.4, VJ) if f == 7 then e:m(0, -1.3, .7, 1.8, .4, .6, INK) elseif f > 4 then e:m(0, -1.4, .3, 2.4, .5, 2, PAP) e:m(0, -1.7, .8, .8, .4, .8, INK) else e:m(0, -1.4, .3, 1.9, .5, 1.6, PAP) e:m(-q * .3, -1.7, .5, .9, .4, 1.2, INK) e:at(0, -.15, .2, 0, 1, 0, q * -22):m(0, 0, 0, 2.6, .8, .8, VC) end end
	if f == 5 or f == 6 then mucha(h, 0, -7, -.8, f) for n = 0, 2 do local a = n * 2.1 + f o:m(cos(a) * 7, sin(a) * 6, 8 + n, 1.2, 1.2, 1.2, PAL.niebj) end end
	return R.duszek(o, { prog = .9, hatch = true })
end
function B.mucha(rot, f) local o = R.model(rot, 2.1) mucha(o, 0, 0, 1, f) for q = -1, 1, 2 do o:m(q * 1, 0, 0, .5, .5, 1.2, INK) end return R.duszek(o, { prog = .5 }) end
-- człon pędu z kolcem
function B.ped(f) local o = R.model(f * 45, 2.2) kr(o, 0, 0, 0, 3.8 - f % 2 * .4, 3, f % 2 == 0 and VC or VE) o:m(2.2, 0, 1.2, 1.4, .8, .8, KRE) if f % 3 == 0 then o:at(-.1, 0, .2, 90, 1, 30):m(0, -2, 0, 2, 3.4, .7, VJ) end return R.duszek(o, { prog = .7 }) end
function B.lina(f) local o = R.model(f * 45, 1.7) kr(o, 0, 0, 0, 3.2, 2.6, f % 2 == 0 and VE or VJ) if f % 2 == 0 then o:m(1.8, 0, .8, 1.6, .8, .8, KRE) end return R.duszek(o, { prog = .6 }) end
-- pociski: kropla słodkiej rosy i kolec
function B.POC.a1rosa(f) local o = R.model(f * 45, 1.5) local q = f % 2 * .5 kr(o, 0, 0, 1 + q, 5, 3.4, PAL.a1magj) kr(o, 0, 0, 4.2 + q, 3, 1.6, PAP) o:m(-1.4, -1.4, 2.4 + q, 1, 1, 1.4, PAP) return R.duszek(o, { prog = .55 }) end
for r = 0, 7 do B.POC["a1cierN" .. r] = function() local o = R.model(r * 45, 1.5) o:m(0, 2, 3, 2, 3, 2, VC) o:m(0, -.6, 3.2, 1.5, 3, 1.5, KRE) o:m(0, -2.8, 3.4, .8, 1.6, .8, PAP) return R.duszek(o, { prog = .5 }) end end

-- ---------- lista ----------
B.T = {
	a1wenus = { n = "VENUS PAWTRAP", hp = 240000, bije = 3, exp = 150, zl = { 306, 402 }, r = 2.1, wys = 7, pas = 9.4, prog = 32, hoj = 6, od = 30, odr = 0, panc = 30, boss = true, dud = true, kol = { MA, PY, VE, VJ } },
	a1paszcza = { n = "HUNGRY MOUTH", hp = 2300, exp = 6, zl = { 2, 5 }, r = 1.3, wys = 2, pas = 4.6, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, dud = true, kol = { VE, VJ, PY, KRE } },
	a1mucha = { n = "FAT FLY", hp = 60, exp = 1, zl = { 0, 0 }, r = .6, wys = 1, pas = 1, prog = 99, hoj = 0, od = 40, re = 0, odr = 1, kol = { INK, PAP, PAL.fiolet } },
}
B.STANY = { "a1klap", "a1wabi", "a1rosa", "a1lina", "a1stol", "a1bukiet", "a1mcel", "a1mklap", "a1mwraca", "a1mdlawi", "a1mnora", "a1mwyn", "a1mlina", "a1mgora", "a1mzuje" }
local TALIA = {
	{ "a1klap", "a1klap", "a1klap", "a1wabi", "a1rosa", "a1lina" },
	{ "a1klap", "a1klap", "a1klap", "a1klap", "a1wabi", "a1rosa", "a1lina", "a1stol", "a1stol" },
	{ "a1klap", "a1klap", "a1klap", "a1klap", "a1wabi", "a1rosa", "a1lina", "a1stol", "a1bukiet", "a1bukiet" },
}
local ZIEM, SOK, SLOD = { PAL.a1spod, PAL.a1pien, PAL.a1trawc }, { VE, VJ, VC }, { PAL.a1magj, PAP, PY }
local PROM = 4.6 -- jak daleko od kwiatu wiszą paszcze
-- kiedy lina dotyka ziemi (czas od złapania końców); rysunek i cios czytają te same liczby
local BITY = { 1.15, 2.05, 2.9, 3.65, 4.35, 5 }
local G_ = nil

function B.start(N, RU)
	local G, Be, obrot, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_ = G
	local stan, napis = Na.stan, Na.napis
	local cPY, cVE, cSL = O.c(PAL.a1mag), O.c(PAL.a1venj), O.c(PAL.a1magj)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	local function dom(w, m, nr) local x, y = G.kier(m.baza + nr * 90) return w.dx + x * PROM, w.dy + y * PROM end
	local function dwie(w, ile) -- paszcze wolne do roboty, od najbliższej kotka
		local l = {} for _, v in w.wol.pasz do if v and v.hp > 0 and v.stan == "stoi" then l[#l + 1] = v end end
		table.sort(l, function(a, b) return (a.x - kot.x) ^ 2 + (a.y - kot.y) ^ 2 < (b.x - kot.x) ^ 2 + (b.y - kot.y) ^ 2 end) return l
	end
	-- mucha w pobliżu punktu? wtedy paszcza ją połyka i zaczyna się dławić
	local function zje(w, v, X, Y, ro)
		for _, q in G.wrogowie do if q.typ == "a1mucha" and q.hp > 0 and (q.x - X) ^ 2 + (q.y - Y) ^ 2 < ro * ro then
			Na.zgas(G, q) stan(v, "a1mdlawi") v.pod, v.pan, v.hp, v.z, v.zly = nil, w, v.mhp, 0, true G.dzwiek("g_brzuch", 1, 1.4) G.dzwiek("g_owad", .7, .6) sypnij(X, Y, 1, 10, { INK, PAP }, 6) napis(G, "IT'S CHOKING! CUT IT!", PAL.zloto, 2) return true
		end end
	end
	local function klapnij(w, v, X, Y, dl, a, b)
		stan(v, "a1mcel") v.hx, v.hy, v.cx, v.cy, v.dlc = v.x, v.y, X, Y, dl v.rot = G.kat(X - v.x, Y - v.y) G.dzwiek("g_drzewo", .3, 1.7)
		Be.strefa(X, Y, 2.2, dl, sila(w, a, b), w, function(x, y) G.wstrzas(3) G.dzwiek("g_p2klask", .9, 1.2) G.dzwiek("rzskora", .5, .8) sypnij(x, y, 1.2, 8, SOK, 6) if v.hp > 0 and v.stan == "a1mcel" then stan(v, "a1mklap") v.x, v.y, v.z = x, y, .2 zje(w, v, x, y, 2.7) end end, cPY)
	end
	-- kłapnięcie: najbliższa paszcza, zaraz po niej sąsiednia, w trzeciej fazie jeszcze jedna; gdy nie ma już żadnej, kwiat pluje kolcami sam
	function A.a1klap(w, dt, dx, dy, d, fa, m)
		local n = fa > 2 and 3 or 2 obrot(w, G.cel(w, dx, dy), 300 * dt)
		if w.kro < n and w.t > .12 + w.kro * (.5 - fa * .05) then
			w.kro += 1 local l = dwie(w) local v = l[1]
			if v then local dl = .72 - fa * .05 local X, Y = G.za(w, dl) local a, b = X - w.dx, Y - w.dy local r = sqrt(a * a + b * b) if r > 13 then X, Y = w.dx + a / r * 13, w.dy + b / r * 13 end klapnij(w, v, X, Y, dl, 23, 29)
			elseif w.kro == 1 then B.kolce(w, w.x, w.y, 10, los(0, 36), sila(w, 14, 18), 8.5) end
		end
		if w.t > 1.5 then stan(w, "stoi") w.odp = .3 end
	end
	function B.kolce(w, X, Y, n, a0, dmg, v) for i = 0, n - 1 do local a = a0 + i * 360 / n local x, y = G.kier(a) table.insert(poc, { typ = "a1cierN" .. floor(a / 45 + .5) % 8, x = X + x * 1.6, y = Y + y * 1.6, z = .6, vx = x * v, vy = y * v, t = 0, dl = 1.7, dmg = dmg, kto = w, r = .75 }) end G.dzwiek("g_p5strzaly", .5, 1.4) end
	-- zapach: zlatują się tłuste muchy i kręcą się koło kotka
	function A.a1wabi(w, dt, dx, dy, d, fa, m)
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if w.kro == 0 and w.t > .5 then
			w.kro = 1 G.dzwiek("g_smiechK", .6, 1.4) G.dzwiek("g_owad", .8, 1.3) sypnij(w.x, w.y, 2.4, 24, SLOD, 6) if not m.info then m.info = true napis(G, "FLIES! LET A MOUTH BITE ONE", PAL.a1magj, 3) end
			if not gosc() then for i = 1, 2 + fa do local a = los(0, 2 * pi) local v = G.nowy("a1mucha", w.dx + cos(a) * 13, w.dy + sin(a) * 13, w.mo) v.zly, v.bezl, v.pod, v.matka, v.nr, v.zyje = true, true, true, w, i, 0 end end
			if m.tal then table.insert(m.tal, 1, "a1klap") end
		end
		if w.t > 1.1 then stan(w, "stoi") w.odp = .1 end
	end
	-- słodka rosa: naszyjnik lepkich kałuż tam, gdzie stoi kotek, w tej samej odległości od kwiatu; przejść do środka albo na zewnątrz
	function A.a1rosa(w, dt, dx, dy, d, fa, m)
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		if w.kro == 0 and w.t > .4 then w.kro = 1 m.ra, m.rr, m.rn = math.deg(math.atan2(dx, -dy)), math.clamp(d, 4, 13), 7 + fa * 2 end
		local ru = fa > 2 and 2 or 1
		if w.kro > 0 and w.kro <= m.rn * ru and w.t > .4 + w.kro * .07 + (w.kro > m.rn and .55 or 0) then
			local i, dr = (w.kro - 1) % m.rn, w.kro > m.rn if w.kro == m.rn + 1 then m.ra = math.deg(math.atan2(kot.x - w.x, -(kot.y - w.y))) m.rr = math.clamp(m.rr + (m.rr > 8 and -4.4 or 4.4), 3.6, 14) end
			w.kro += 1 local s = (i + 1) // 2 * (i % 2 == 0 and 1 or -1) local x, y = G.kier(m.ra + s * 2.9 / m.rr * 57.3) local X, Y = w.dx + x * m.rr, w.dy + y * m.rr
			if not G.wysokie(X, Y) then
				table.insert(poc, { typ = "a1rosa", x = w.x, y = w.y, z = 6, X0 = w.x + x * 2, Y0 = w.y + y * 2, X = X, Y = Y, t = 0, dl = .72, kto = w }) if i % 2 == 0 then G.dzwiek("g_slina", .4, 1.3) end
				Be.strefa(X, Y, 1.55, .72, sila(w, 17, 22), w, function(a, b) sypnij(a, b, 1.2, 6, SLOD, 5) if i % 2 == 0 then G.dzwiek("g_plusk", .4, 1.3) end Be.kaluza(a, b, 1.5, 4.2, { dmg = sila(w, 2, 3), ef = "lep", kolor = cSL, moc = w.mo }) end, cPY)
			end
		end
		if w.t > 1.6 + (ru - 1) * 1.5 then stan(w, "stoi") w.odp = .3 end
	end
	-- skakanka: dwie paszcze łapią lianę z dwóch stron kotka i kręcą; gdy lina dotyka ziemi, trzeba się przeturlać albo wybiec poza pas
	function A.a1lina(w, dt, dx, dy, d, fa, m)
		local bi = 3 + fa
		if w.kro == 0 then
			local l = dwie(w) if #l < 2 then stan(w, "a1klap") return end
			w.kro = 1 local a, b = l[1], l[2] m.lin = { a, b } local k = G.kat(dx, dy) + 90 m.lk = k local x, y = G.kier(k)
			for i, v in m.lin do local s = i == 1 and 1 or -1 stan(v, "a1mlina") v.gx, v.gy = kot.x + x * 6.4 * s, kot.y + y * 6.4 * s v.rot = k + (s > 0 and 180 or 0) end m.bit = 0
			if not m.info2 then m.info2 = true napis(G, "SKIP THE ROPE: ROLL!", PAL.a1venj, 2.6) end G.dzwiek("g_p2lina", .8, 1)
		end
		local a, b = m.lin[1], m.lin[2]
		if a.hp <= 0 or b.hp <= 0 then for _, v in m.lin do if v.hp > 0 then stan(v, "a1mwraca") end end stan(w, "stoi") return end
		local t = a.t local x, y = G.kier(m.lk)
		local nast = BITY[m.bit + 1]
		-- między uderzeniami lina jedzie za kotkiem, tuż przed uderzeniem staje
		if m.bit < bi and t < nast - .5 then local sx, sy = (a.gx + b.gx) / 2, (a.gy + b.gy) / 2 local u, v = kot.x - sx, kot.y - sy local r = max(.1, sqrt(u * u + v * v)) local s = min(r, 6.2 * dt) for _, q in m.lin do q.gx += u / r * s q.gy += v / r * s end
		elseif m.bit < bi and m.zap ~= m.bit then m.zap = m.bit local ost = m.bit + 1 == bi
			Be.pas(b.gx, b.gy, m.lk, 12.8, ost and 1.7 or 1.25, .5, sila(w, 24, 30), w, function(X, Y) G.wstrzas(3) G.dzwiek("g_p1guma", .9, .8 + m.bit * .08) G.dzwiek("g_p3smig", .6, 1.1) for i = 1, 6 do sypnij(b.gx + x * i * 2, b.gy + y * i * 2, .6, 2, ZIEM, 5) end end, { kolor = cPY })
		end
		if m.bit < bi and t >= nast then m.bit += 1 end
		if m.bit >= bi and t > BITY[bi] + .3 then m.zap = nil for _, v in m.lin do stan(v, "a1mwraca") v.hx, v.hy = v.x, v.y end stan(w, "stoi") w.odp = .5 end
	end
	-- obiad: paszcze nurkują w ziemię, wychodzą z czterech stron stołu i kłapią na przestrzał, para po parze
	function A.a1stol(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then
			w.kro = 1 m.st = dwie(w) if #m.st < 2 then stan(w, "a1klap") return end
			G.dzwiek("g_p1ziemia", .8, .9) for _, v in m.st do stan(v, "a1mnora") sypnij(v.x, v.y, 1, 10, ZIEM, 6) end
		end
		if w.kro == 1 and w.t > .5 then
			w.kro = 2 m.sa, m.sx, m.sy = los(0, 90), G.wolne(kot.x, kot.y)
			for i, v in m.st do local x, y = G.kier(m.sa + (i - 1) * (#m.st == 2 and 180 or #m.st == 3 and 120 or 90)) v.gx, v.gy = G.wolne(m.sx + x * 5.6, m.sy + y * 5.6) v.rot = G.kat(-x, -y) v.x, v.y = v.gx, v.gy
				Be.strefa(v.gx, v.gy, 1.4, .65, sila(w, 13, 17), w, function(X, Y) if v.hp > 0 and v.stan == "a1mnora" then stan(v, "a1mwyn") end sypnij(X, Y, 1, 10, ZIEM, 7) G.dzwiek("g_p1ziemia", .5, 1.3) end, cPY) end
		end
		for p = 0, 1 do
			if w.kro == 2 + p and w.t > 1.45 + p * .62 then
				w.kro += 1
				for i, v in m.st do if (i - 1) % 2 == p and v.hp > 0 and v.stan == "a1mwyn" then
					local x, y = G.kier(v.rot) local r = 10.4
					Be.pas(v.x, v.y, v.rot, r, 1.25, .62, sila(w, 25, 31), w, function() if v.hp <= 0 or v.stan ~= "a1mwyn" then return end G.wstrzas(3) G.dzwiek("g_p2klask", .8, 1.1) stan(v, "a1mklap") v.hx, v.hy = v.x, v.y v.sk = { v.x, v.y, v.x + x * r, v.y + y * r } for n = 3, 8 do if zje(w, v, v.sk[1] + x * n, v.sk[2] + y * n, 1.8) then v.x, v.y = v.sk[1] + x * n, v.sk[2] + y * n break end end end, { kolor = cPY })
				end end
			end
		end
		if w.t > 3.3 then for _, v in m.st do if v.hp > 0 and v.stan == "a1mwyn" then stan(v, "a1mwraca") v.hx, v.hy = v.x, v.y end end stan(w, "stoi") w.odp = .3 end
	end
	-- bukiet: wszystkie paszcze splatają się nad kwiatem i spadają jednym wielkim ciosem, a kolce lecą dookoła
	function A.a1bukiet(w, dt, dx, dy, d, fa, m)
		if w.kro == 0 then w.kro = 1 m.bu = dwie(w) if #m.bu < 2 then stan(w, "a1klap") return end for _, v in m.bu do stan(v, "a1mgora") v.gx, v.gy, v.gz = nil, nil, 6.4 end G.dzwiek("wezel", .8, .8) end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if w.kro == 1 and w.t > .7 then
			w.kro = 2 local X, Y = G.za(w, .9) local a, b = X - w.dx, Y - w.dy local r = max(.1, sqrt(a * a + b * b)) local q = math.clamp(r, 4.6, 9) / r m.bx, m.by = w.dx + a * q, w.dy + b * q
			Be.strefa(m.bx, m.by, 4.6, .95, sila(w, 36, 44), w, function(X_, Y_) G.wstrzas(9) G.dzwiek("wielkie", 1, .9) G.dzwiek("g_p2klask", 1, .6) sypnij(X_, Y_, 3, 30, SOK, 9) B.kolce(w, X_, Y_, 12, los(0, 30), sila(w, 15, 19), 7.5) m.dr = .45 end, cPY)
		end
		if w.kro == 2 and w.t > 1.5 then w.kro = 3 for i, v in m.bu do if v.hp > 0 then v.gx, v.gy, v.gz = m.bx + cos(i * 1.57) * 1.5, m.by + sin(i * 1.57) * 1.5, .2 end end end
		if m.dr then m.dr -= dt if m.dr <= 0 then m.dr = nil B.kolce(w, m.bx, m.by, 12, 15 + los(0, 30), sila(w, 15, 19), 7.5) end end
		if w.t > 2.9 then for _, v in m.bu do if v.hp > 0 then stan(v, "a1mwraca") v.hx, v.hy = v.x, v.y end end stan(w, "stoi") w.odp = .5 end
	end

	-- paszcza na pędzie: sama nic nie wybiera, robi to, co każe jej kwiat
	function RU.a1paszcza(v, dt, dx, dy, d)
		v.t += dt v.kx, v.ky = 0, 0
		local w = v.matka local m = w and w.wol
		if not w or w.hp <= 0 or not m or not m.pasz or m.pasz[v.nr] ~= v then if not gosc() then Na.zgas(G, v) end return end
		local hx, hy = dom(w, m, v.nr) local st = v.stan
		if st == "a1mdlawi" then
			v.z = 0 if los(0, 1) < dt * 5 then sypnij(v.x, v.y, 1, 1, { INK, PAP }, 4) end
			if v.t > 5.2 then v.pod, v.pan, v.hp = true, nil, v.mhp stan(v, "a1mwraca") v.hx, v.hy = v.x, v.y G.dzwiek("g_pop", .8, .8) end
			return
		end
		v.pod = true
		if st == "a1mcel" then
			-- odchyla się do tyłu i strzela do przodu
			local dl = v.dlc or .7 local a, b = v.cx - v.hx, v.cy - v.hy local r = max(.1, sqrt(a * a + b * b))
			if v.t < dl - .13 then local e = min(1, v.t / .3) v.x, v.y, v.z = v.hx - a / r * 1.3 * e, v.hy - b / r * 1.3 * e, 2.6 + e * 1.6
			else local e = min(1, (v.t - dl + .13) / .13) v.x, v.y, v.z = v.hx + a * e, v.hy + b * e, 4.2 * (1 - e) + .2 end
			if v.t > dl + .4 then stan(v, "a1mwraca") v.hx, v.hy = v.x, v.y end
		elseif st == "a1mklap" then
			if v.sk then local e = min(1, v.t / .16) v.x, v.y, v.z = v.sk[1] + (v.sk[3] - v.sk[1]) * e, v.sk[2] + (v.sk[4] - v.sk[2]) * e, .3 end
			if v.t > .5 then v.sk = nil stan(v, "a1mwraca") v.hx, v.hy = v.x, v.y end
		elseif st == "a1mwraca" then local e = Na.gl(v.t / .5) v.x, v.y, v.z = v.hx + (hx - v.hx) * e, v.hy + (hy - v.hy) * e, .4 + 2.2 * e if v.t > .5 then stan(v, "stoi") end
		elseif st == "a1mnora" then v.z = -min(3, v.t * 8)
		elseif st == "a1mwyn" then v.z = min(1.4, v.t * 9 - 1)
		elseif st == "a1mlina" then local h = 1 - math.exp(-9 * dt) v.x += (v.gx - v.x) * h v.y += (v.gy - v.y) * h v.z = 1.5 + sin(v.t * 7) * .2
		elseif st == "a1mgora" then local h = 1 - math.exp(-(v.gx and 22 or 7) * dt) local X, Y = v.gx or w.dx + cos(v.nr * 1.57) * 1.4, v.gy or w.dy + sin(v.nr * 1.57) * 1.4 v.x += (X - v.x) * h v.y += (Y - v.y) * h v.z += (v.gz - v.z) * h
		else
			if st ~= "stoi" then stan(v, "stoi") end
			local h = 1 - math.exp(-6 * dt) v.x += (hx - v.x) * h v.y += (hy - v.y) * h v.z = 2.6 + sin(G.czas() * 2.2 + v.nr * 1.7) * .4 obrot(v, G.kat(dx, dy), 200 * dt)
		end
	end
	function RU.a1mucha(v, dt, dx, dy, d)
		v.t += dt v.kx, v.ky = 0, 0 v.pod = true v.zyje = (v.zyje or 0) + dt
		local w = v.matka if not w or w.hp <= 0 or not w.wol or v.zyje > 18 then if not gosc() then Na.zgas(G, v) end return end
		local a = G.czas() * 3 + v.nr * 2.1 local X, Y = kot.x + cos(a) * 1.7, kot.y + sin(a) * 1.7 local u, q = X - v.x, Y - v.y local r = max(.1, sqrt(u * u + q * q)) local s = min(r, (4.5 + min(4, r)) * dt)
		v.x += u / r * s v.y += q / r * s v.z = 1.3 + sin(a * 2.3) * .4 v.rot = G.kat(u, q) if v.stan ~= "idzie" then v.stan = "idzie" end
	end
	RU.a1wenus = Na.boss({ N = N, A = A, TALIA = TALIA, rykT = 1.3, ogl = 2,
		zawsze = function(w, dt, dx, dy, d, fa, m)
			w.x, w.y, w.kx, w.ky = w.dx, w.dy, 0, 0
			if gosc() then return end
			if not m.pasz then m.pasz, m.odr, m.baza = {}, {}, los(0, 90) for i = 0, 3 do m.odr[i] = i * .15 end end
			-- odcięta paszcza odrasta po dziewięciu sekundach
			local zywe = 0
			for i = 0, 3 do local v = m.pasz[i]
				if v and v.hp <= 0 then m.pasz[i] = false m.odr[i] = 9
				elseif v then zywe += 1
				else m.odr[i] -= dt if m.odr[i] <= 0 and w.stan ~= "oglusz" then local X, Y = dom(w, m, i) local n = G.nowy("a1paszcza", X, Y, w.mo) n.x, n.y, n.zly, n.bezl, n.pod, n.matka, n.nr, n.z = X, Y, true, true, true, w, i, 0 stan(n, "a1mwraca") n.hx, n.hy = w.dx, w.dy m.pasz[i] = n sypnij(X, Y, 1, 10, SOK, 6) G.dzwiek("g_pop", .5, .7) end end
			end
			if m.byly and zywe < m.byly and zywe == 0 and w.stan ~= "oglusz" then m.mdleje = true end m.byly = zywe
			if m.mdleje and w.hp > 0 then m.mdleje = nil for i = 0, 3 do m.odr[i] = 5 + i * 1.5 end Na.posprzataj(Be, w) G.dzwiek("rozbicie", 1, .7) G.dzwiek("g_wycie", .7, 1.3) G.wstrzas(8) napis(G, "NO MOUTHS LEFT!", PAL.zloto, 2.4) stan(w, "oglusz") w.ile = 5 end
		end,
		czysc = function(w, fa, m) Na.posprzataj(Be, w) for _, v in m.pasz or {} do if v and v.hp > 0 and v.stan ~= "a1mdlawi" then stan(v, "a1mwraca") v.hx, v.hy, v.sk = v.x, v.y, nil end end end,
		ryk = function(w, fa, m) G.dzwiek("wielkie", 1, 1.2) G.dzwiek("g_smiechK", 1, .8) G.wstrzas(8) G.krag(w.x, w.y, 7, .6, cPY) sypnij(w.x, w.y, 3, 30, SLOD, 9) m.baza = (m.baza or 0) + 45 for i = 0, 3 do if m.odr then m.odr[i] = min(m.odr[i], .3) end end end,
		idz = function(w, dt, dx, dy, d) w.stan = "stoi" if d > 15 then w.odp = min(w.odp, .2) end end })
	-- ile życia zabiera kwiatu odcięcie paszczy
	function B.zginal(v) if v.typ == "a1paszcza" and v.matka and v.matka.hp > 0 and v.stan == "a1mdlawi" or v.typ == "a1paszcza" and v.pan and v.pan.hp > 0 then local w = v.matka if w then w.hp = max(1, w.hp - w.mhp * .025) w.bl = .15 G.dzwiek("ciecie3", 1, .7) G.dzwiek("g_drzewopada", .5, 1.4) sypnij(v.x, v.y, 1.6, 20, SOK, 8) if w.stan ~= "oglusz" and w.stan ~= "ryczy" then Na.posprzataj(Be, w) for _, q in w.wol and w.wol.pasz or {} do if q and q.hp > 0 and q ~= v and q.stan ~= "a1mdlawi" then stan(q, "a1mwraca") q.hx, q.hy, q.sk = q.x, q.y, nil end end stan(w, "oglusz") w.ile = 1.5 end end end end
end

-- ---------- rysowanie ----------
function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a1mucha" then local f = floor(czas * 20 + w.dx) % 2 return duszek(`a1muc{r // 2}{f}`, B.mucha, r // 2 * 45, f) end
	if w.typ == "a1paszcza" then
		local f = floor(czas * 1.6 + w.dx) % 3 == 0 and 1 or 0
		if st == "a1mcel" then f = 2 elseif st == "a1mklap" then f = t < .1 and 0 or 3 + floor(t * 12) % 2 elseif st == "a1mdlawi" then f = 5 + floor(czas * 7) % 2 elseif st == "a1mwyn" then f = 2 elseif st == "a1mlina" or st == "a1mgora" then f = 0 elseif st == "a1mwraca" then f = 1 end
		return duszek(`a1pas{r}{f}`, B.paszcza, r * 22.5, f)
	end
	local an, f = "stoi", floor(czas * 3) % 4
	if st == "a1klap" or st == "a1stol" then an, f = "kaze", t < .25 and 0 or t < .7 and 1 or 2 elseif st == "a1wabi" or st == "a1rosa" then an, f = "szczy", floor(czas * 7) % 2 elseif st == "a1lina" or st == "a1bukiet" or st == "ryczy" or st == "scena" then an, f = "wola", floor(czas * 8) % 4 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 3) % 2 elseif st == "a1mzuje" then an, f = "pada", min(2, floor(t / .3)) end
	return duszek(`a1wen{an}{r}{f}`, B.wenus, r * 22.5, an, f)
end
function B.zadania(d)
	for f = 0, 7 do d("a1ped" .. f, B.ped, f) d("a1lin" .. f, B.lina, f) end for r = 0, 7 do for f = 0, 1 do d(`a1muc{r}{f}`, B.mucha, r * 45, f) end end
	for r = 0, 15 do for f = 0, 6 do d(`a1pas{r}{f}`, B.paszcza, r * 22.5, f) end for an, n in { stoi = 4, wola = 4, kaze = 3, szczy = 2, oglusz = 2 } do for f = 0, n - 1 do d(`a1wen{an}{r}{f}`, B.wenus, r * 22.5, an, f) end end end
end
-- pędy od kwiatu do paszcz i lina między dwiema paszczami
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	local w = nil for _, q in G_.wrogowie do if q.typ == "a1wenus" and q.hp > 0 then w = q end end
	if not w or (w.x - G_.kot.x) ^ 2 + (w.y - G_.kot.y) ^ 2 > 1600 then return end
	local lin = {}
	for _, v in G_.wrogowie do if v.typ == "a1paszcza" and v.hp > 0 then
		if v.stan == "a1mlina" then lin[#lin + 1] = v end
		if v.stan ~= "a1mnora" and v.stan ~= "a1mwyn" then
			local dx, dy = v.x - w.x, v.y - w.y local r = sqrt(dx * dx + dy * dy) local n = math.clamp(floor(r / 1.05), 3, 11) local tz = v.z + .5
			for i = 1, n - 1 do local e = i / n dodaj(duszek("a1ped" .. i % 8, B.ped, i % 8), { x = w.x + dx * e, y = w.y + dy * e }, max(0, 1.4 * (1 - e) + tz * e + sin(e * pi) * (1.2 + min(1.6, r * .1)) + sin(czas * 3 + i) * .08)) end
		end
	end end
	if #lin == 2 then
		local a, b = lin[1], lin[2] local t = a.t local k = 0 for i, q in BITY do if t >= q then k = i end end
		local t0, t1 = k == 0 and -.1 or BITY[k], BITY[k + 1] or 99 local th = pi + (t - t0) / (t1 - t0) * 2 * pi
		local X, Y = b.x - a.x, b.y - a.y local r = max(.1, sqrt(X * X + Y * Y)) local nx, ny = -Y / r, X / r
		for i = 1, 15 do local e = i / 16 local q = sin(e * pi) * 3.4 dodaj(duszek("a1lin" .. i % 8, B.lina, i % 8), { x = a.x + X * e + nx * q * sin(th), y = a.y + Y * e + ny * q * sin(th) }, max(.05, 1.6 + q * cos(th))) end
	end
end

-- ---------- wejście: mały kwiatek na środku areny; kotek chce powąchać, a on rośnie i rośnie ----------
function B.maly(f) local o = R.model(45, 1.6) o:m(0, 0, 0, 1.4, 1.4, 6, VC) for q = -1, 1, 2 do o:m(q * 2.4, 0, 1 + f % 2 * .4, 3.6, 1.6, .8, VE) end for i = 0, 5 do local a = i * 60 o:at(0, 0, .8, 0, 1, 0, a):m(0, 0, 1, 2.4, 1.2, 2.6, i % 2 == 0 and MA or PY) end o:m(0, -.8, 6.8, 2.8, 1.2, 2.8, VJ) for q = -1, 1, 2 do o:m(q * .7, -1.5, 8, .6, .4, .9, INK) end o:m(0, -1.5, 7.2, 1, .4, .5, MC) return R.duszek(o, { prog = .6 }) end
B.SCENKI.a1wenus = { dl = 4.2, im = 2.5, f = function(w, t, N)
	local G = N.G w.rot = 45
	if t < 1.6 then
		w.pod, w.stan, w.gl = true, "scena", nil
		if N.raz("sp") then G.dzwiek("g_p2flet", .5, 1.4) end if t > .9 and N.raz(floor(t / .22)) then G.wstrzas(t * 1.6) G.dzwiek("g_drzewo", .4, 1.4) N.pyl(w.x, w.y, 2, 5, ZIEM, 5) end
	elseif t < 2.4 then
		w.pod, w.stan = nil, "scena" w.gl = max(0, 1 - ((t - 1.6) / .55) ^ .7)
		if N.raz("ros") then G.dzwiek("rozpad", 1, .8) G.dzwiek("wielkie", .8, 1.1) G.wstrzas(9) G.krag(w.x, w.y, 5, .6) N.pyl(w.x, w.y, 2.4, 40, ZIEM, 9) end
	else w.gl = 0 N.ryk(w, "ryk", 1.3) if N.raz("sm") then G.dzwiek("g_smiechK", 1, .9) N.pyl(w.x, w.y, 3, 26, SLOD, 8, 4) end end
end }
-- ---------- koniec: kwiat wącha sam siebie, kicha, płatki odlatują jeden po drugim, a z cebuli kiełkuje mały kwiatek ----------
B.SMIERC.a1wenus = { dl = 3.8, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.rot, w.pod = 45, nil
	if N.raz("sprzat") then w.bokS = (G.kot.x + G.kot.y - w.sx - w.sy) > 0 and -1 or 1 for _, v in G_ and G_.wrogowie or {} do if (v.typ == "a1paszcza" or v.typ == "a1mucha") and v.hp > 0 then N.pyl(v.x, v.y, 1.2, 12, SOK, 7) v.hp, v.umar, v.t = 0, true, 0 end end end
	local s = w.bokS * 2.4 * min(1, max(0, t - .4) / 1.2) w.x, w.y = w.sx + s, w.sy + s
	if t < 1 then w.stan, w.t = "oglusz", t if N.raz("wd") then G.dzwiek("g_wdech", 1, 1.2) end if t > .7 and N.raz("ka") then G.dzwiek("g_slina", 1.2, .7) G.wstrzas(5) N.pyl(w.x, w.y, 1.6, 22, SLOD, 9, 5) end
	elseif t < 2.3 then w.stan, w.t = "a1mzuje", t - 1 if N.raz("p" .. floor((t - 1) / .2)) then G.dzwiek("g_pop", .7, 1.6 - (t - 1) * .5) N.pyl(w.x, w.y, 1, 14, { MA, PY, MJ }, 8, 4.4 - (t - 1) * 2) end
	else w.stan, w.pod = "scena", true if N.raz("bum") then G.dzwiek("wybuch", .8, 1.4) G.wstrzas(8) N.pyl(w.x, w.y, 2.2, 44, { VE, VJ, MA, PY }, 10, 1.4) end if t > 2.9 and N.raz("kiel") then G.dzwiek("g_piskK", .6, 1.7) end end
end }
local stara = B.rysuj
function B.rysuj(w, duszek, czas, r) if w.typ == "a1wenus" and w.pod then local f = floor(czas * 5) % 2 return duszek("a1malyk" .. f, B.maly, f) end return stara(w, duszek, czas, r) end

-- ---------- dźwięki ----------
B.GLOSY = {
	P = { a1paszcza = { cz = { "g_drzewo", .3, 1.4 }, at = { "rzskora", .5, .8 }, st = { a1mdlawi = { "g_brzuch", .9, 1.5 } } }, a1dzbanek = { cz = { "g_babelki", .5, 1.2 }, at = { "rzut", .7, 1.2 }, st = { a1zmecz = { "g_wdech", .5, 1.6 }, a1rzuca = { "g_p3smig", .5, 1.4 } } } },
	B = { a1wenus = { ryczy = { "g_smiechK", 1.2, .7 }, scena = { "g_p2flet", .5, .8 }, a1klap = { "g_smiechK", .6, 1.1 }, a1wabi = { "g_owad", .9, 1.2 }, a1rosa = { "g_slina", .9, .9 }, a1lina = { "g_p2flet", .7, 1.2 }, a1stol = { "g_p3mlask", 1, .8 }, a1bukiet = { "wezel", .9, .7 }, oglusz = { "g_wycie", .8, 1.5 } } },
}
return B
