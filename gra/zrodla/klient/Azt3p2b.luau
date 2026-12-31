--!native
--!optimize 2
-- Miasto z boiskiem, poziom 2: boss HUITZI THE HUMMER, koliber wojownik wielkości jego własnego pióropusza.
-- Pomysł, nektar: na placu rosną cztery wielkie kwiaty. Koliber z nich pije i po każdym łyku robi wszystko szybciej (krople nad głową). Cukier się wypala; gdy kwiaty są zniszczone, a bak pusty, spada na ziemię i leży głodny. Kwiat ścięty w trakcie picia przewraca go od razu.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Azt1n)
local B = { POC = {}, SCENKI = {}, SMIERC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt, ceil = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.ceil
local INK, PAP, ZL, ZC, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.blyskj
local K, KJ, KC, GA, TU, TJ, NI, NJ, RO, RC, RJ, FI, FJ, PA, PJ, LI, LC, LJ = PAL.a3kol, PAL.a3kolj, PAL.a3kolc, PAL.a3gar, PAL.a3tur, PAL.a3turj, PAL.a3nie, PAL.a3niej, PAL.a3roz, PAL.a3rozc, PAL.a3rozj, PAL.a3fio, PAL.a3fioj, PAL.a3pap, PAL.a3papj, PAL.a3lis, PAL.a3lisc, PAL.a3lisj
local kr = Na.kr

-- ---------- pióropusz: złota opaska, tarcza słońca i wachlarz piór w dwóch rzędach; rozk = jak szeroko rozłożony ----------
local function pioropusz(h, rozk, prze)
	kr(h, 0, 0, 0, 5.6, 1.1, ZL) kr(h, 0, 0, 1, 5, .5, TU) h:m(0, -2.9, -.3, 2, .6, 2, ZL) h:m(0, -3.1, .1, 1.1, .5, 1.1, PA) for q = -1, 1, 2 do h:m(q * 2.9, -.6, -1.3, .7, 1.3, 1.7, ZL) h:m(q * 2.9, -.6, -2.3, .6, .6, 1, TJ) end
	for i = -3, 3 do local a = abs(i) local p = h:at(i * .045, .1, .1, 0, 1, prze or -16, i * rozk) p:m(0, 0, 0, 1.35, .6, 7.4 - a * .9, i % 2 == 0 and TU or NI) p:m(0, 0, 7 - a * .9, 1.6, .7, 1.7, i % 2 == 0 and KJ or NJ) p:m(0, -.2, 7.3 - a * .9, .7, .5, .8, GA) end
	for i = -2, 2 do local p = h:at(i * .05, 0, .12, 0, 1, (prze or -16) + 6, i * rozk * 1.15) p:m(0, 0, 0, 1.2, .5, 4 - abs(i) * .5, i % 2 == 0 and PA or ZL) p:m(0, 0, 3.7 - abs(i) * .5, 1.2, .6, 1, PAP) end
end
-- ---------- koliber. an: stoi 4 (zawis), leci 2, celuje 2 (zamiera, dziób w kotka), kluje 1, pije 2, brzek 4 (skrzydła jak tarcza z rozmycia), piora 2 (kłania się i strzela piórami), igla 2 (dziobem w dół), oglusz 2 (siedzi głodny, język na wierzchu), helm 2 (sam pióropusz na ziemi), spi 1 ----------
function B.huitz(rot, an, f)
	local o = R.model(rot, 2.15)
	if an == "helm" then local h = o:at(f == 1 and .03 or 0, 0, .24, 0, 1, 0, f == 1 and 6 or -3) h:m(0, 0, -2.4, 4.6, 4.4, 2.6, INK) for q = -1, 1, 2 do h:m(q * 1, -2.4, -1.4, .9, .5, f == 1 and 1 or .3, PAP) end pioropusz(h, 15) return R.duszek(o, { prog = .5 }) end
	local z, prze, bok, sk, dz, rozk, ogon, tar = .85, 8, 0, { 0 }, 0, 15, 30, true
	local ob = ({ 48, 6, -34, 6 })[f + 1] -- skrzydła: góra, środek, dół, środek
	if an == "stoi" then sk, z = { ob }, .85 + ({ 0, .03, .06, .03 })[f + 1] elseif an == "leci" then sk, prze, rozk, ogon = { f == 0 and 40 or -30 }, 46, 9, 12 elseif an == "celuje" then sk, prze, rozk, dz = { f == 0 and 60 or 52 }, 4, 20, 0 elseif an == "kluje" then sk, prze, rozk, ogon, tar = { -58 }, 74, 5, 4, false
	elseif an == "pije" then sk, prze, dz = { f == 0 and 44 or -26 }, 34, 26 elseif an == "brzek" then sk, z, rozk = { -44 + f * 7, -14 + f * 7, 16 + f * 7, 46 + f * 7 }, .95, 22 elseif an == "piora" then sk, prze, rozk = { f == 0 and 62 or -20 }, f == 0 and -22 or 44, f == 0 and 8 or 25 elseif an == "igla" then sk, prze, z, rozk, ogon = { f == 0 and 56 or 20 }, 78, f == 0 and 1.25 or .8, 6, 6
	elseif an == "oglusz" then sk, prze, z, bok, dz, rozk, tar, ogon = { -62 }, 10, .2, f == 0 and 7 or -5, 34, 26, false, 74 elseif an == "spi" then sk, prze, z, bok, dz, tar = { -66 }, -14, .5, 14, 20, false end
	local gl = an == "oglusz" or an == "spi"
	local b = o:at(0, 0, z, 0, 1, prze, bok)
	-- ogon, nóżki ze złotymi nagolennikami
	for i = -1, 1 do local t = b:at(i * .07, .12, .06, 0, 1, ogon, i * 14) t:m(0, 0, -5.4, 1.4, .6, 5.6, i == 0 and KC or TU) t:m(0, 0, -6, 1.2, .5, 1, GA) end
	for q = -1, 1, 2 do local n = b:at(q * .1, -.1, 0, 0, 1, an == "kluje" and 70 or -20) n:m(0, 0, -1.6, .6, .6, 1.8, ZL) n:m(0, -.4, -2, 1, 1.4, .5, INK) end
	-- tułów: kropla, na piersi świecący rubinowy śliniak i złoty napierśnik
	kr(b, 0, .1, -.8, 2.6, 1, KC) kr(b, 0, 0, 0, 4, 1.4, K) kr(b, 0, 0, 1.3, 4.8, 2.4, K) kr(b, 0, 0, 3.6, 3.8, .8, K) b:m(0, -1.7, -.2, 2.6, 1.4, 2, PAP) b:m(0, -2, 1.6, 3.4, 1, 2.2, GA) b:m(0, -2.4, 2.4, 1.6, .5, 1, PJ) b:m(0, -2.2, 1.2, 2.6, .8, .6, ZL)
	-- skrzydła
	for q = -1, 1, 2 do for i, a in sk do
		local j = #sk > 1 and i % 2 == 0 local w = b:at(q * .2, .1, .33, q * (an == "kluje" and -34 or an == "leci" and -14 or 0), 1, 0, q * a)
		w:m(q * 1.6, 0, 0, 3.4, 2.2, .7, j and KJ or K) w:m(q * 4.4, .2, .05, 3.2, 2.5, .55, j and TJ or TU) w:m(q * 6.9, .5, .1, 2.6, 2, .45, j and PAP or TJ) w:m(q * 8.6, .8, .1, 1.2, 1.2, .4, KJ) w:m(q * 3.4, 1.5, 0, 4.6, 1, .45, KC) if #sk == 1 then w:m(q * 2.6, -1, .5, 3, .5, .4, ZL) end
	end end
	-- tarcza w szponach: krążek z frędzlem piór
	if tar then local t = b:at(-.27, -.33, .06, 18, 1, 0, 0) t:m(0, 0, -2, 2.4, .6, 4.2, ZL) t:m(0, 0, -1.2, 4, .6, 2.6, ZL) t:m(0, -.3, -.8, 2, .4, 1.9, NI) t:m(0, -.5, -.3, .9, .4, .9, PA) for i = -1, 1 do t:m(i * 1.1, 0, -3.4 + abs(i) * .5, .8, .5, 1.6, i == 0 and PA or TJ) end end
	-- głowa: duża, z białą brwią i barwami wojennymi
	local h = b:at(0, -.04, .44, 0, 1, an == "stoi" and -30 or an == "celuje" and -26 or an == "leci" and -62 or an == "kluje" and -80 or an == "igla" and -20 or an == "piora" and (f == 0 and -14 or 4) or gl and -26 or dz - 40) -- głowa zostaje poziomo, gdy tułów się kładzie
	kr(h, 0, 0, 0, 4.6, .9, K) kr(h, 0, 0, .8, 5.6, 2.8, K) kr(h, 0, 0, 3.5, 4.4, .7, K) h:m(0, -2.3, -.2, 3.4, 1.2, 1.5, GA)
	for q = -1, 1, 2 do
		if gl then h:m(q * 1.6, -2.8, 1.8, 1.5, .5, .5, INK) elseif an == "celuje" or an == "kluje" then h:m(q * 1.6, -2.8, 1.6, 1.6, .5, .8, INK) h:m(q * 1.6, -3, 1.7, .6, .4, .5, BL) else h:m(q * 1.6, -2.8, 1.3, 1.6, .5, 1.8, INK) h:m(q * 1.3, -3, 2.2, .6, .4, .6, PAP) end
		h:at(q * .16, -.28, .34, 0, 1, 0, gl and q * 12 or -q * 20):m(0, 0, 0, 2.2, .6, .6, PAP) h:m(q * 2.4, -2, .5, .9, 1.4, .5, PA) h:m(q * 2.4, -2, 1.3, .9, 1.4, .4, ZL)
	end
	-- dziób jak lanca: czarny, z obrączką i stalowym czubkiem
	local d = h:at(0, -.26, .14, 0, 1, gl and 26 or 0) d:m(0, -.6, -.5, 1.4, 1.6, 1.2, INK) d:m(0, -3.6, -.25, .8, 5.6, .8, INK) d:m(0, -1.7, -.4, 1.3, .7, 1.2, ZL) d:m(0, -7.2, -.15, .6, 2, .6, PAL.stal) if gl then d:m(.2, -5.4, -1.8, .7, .7, 1.8, RO) end
	pioropusz(h:at(0, .02, .37, 0, 1, gl and 12 or 0), rozk, an == "kluje" and -58 or an == "leci" and -36 or an == "piora" and f == 1 and 10 or nil)
	return R.duszek(o, { prog = .5, hatch = #sk > 1 })
end
-- ---------- wielki kwiat. st: 0 pąk, 1 otwarty z nektarem, 2 pusty i zwiędły; k = barwa ----------
function B.kwiat(k, st, f)
	local P, Pj, Pc = ({ RO, PA, FI })[k], ({ RJ, PJ, FJ })[k], ({ RC, PAL.a3papc, NI })[k]
	local o = R.model(45, 2.5) local s = ({ 0, 1.5, 0, -1.5 })[f % 4 + 1]
	for i = 0, 4 do local a = i * 72 + 20 local l = o:at(sin(math.rad(a)) * .12, -cos(math.rad(a)) * .12, .05, a, 1, 62) l:m(0, 0, 0, 2.4, .6, 3.4, LI) l:m(0, 0, 3.2, 1.5, .5, 2.2, LJ) l:m(0, -.3, .4, .5, .3, 4, LC) end
	local b = o:at(0, 0, .1, 0, 1, st == 2 and 6 or 0, s) kr(b, 0, 0, 0, 1.8, st == 0 and 4 or 6.4, LI) b:m(.7, -.4, 1, .5, .6, 4, LJ)
	if st == 0 then local h = b:at(0, 0, .38) kr(h, 0, 0, 0, 2.8, .9, LC) kr(h, 0, 0, .8, 3.8, 1.8, Pc) kr(h, 0, 0, 2.5, 3, 1.2, P) kr(h, 0, 0, 3.6, 1.6, 1, Pj) return R.duszek(o, { prog = .5 }) end
	local h = b:at(0, 0, .62, 0, 1, st == 2 and 58 or 16) kr(h, 0, 0, -.4, 3, 1, LC) kr(h, 0, 0, .5, 3.6, 1.6, Pc)
	if st == 1 then
		for i = 0, 7 do local a = i * 45 + 22 local p = h:at(sin(math.rad(a)) * .12, -cos(math.rad(a)) * .12, .16, a, 1, 66 + i % 2 * 8) p:m(0, 0, 0, 2.4, .7, 2.6, i % 2 == 0 and P or Pc) p:m(0, 0, 2.4, 2.9, .7, 2.4, P) p:m(0, 0, 4.6, 1.8, .7, 1.2, Pj) p:m(0, -.4, 1.2, .5, .4, 2.6, Pj) end
		kr(h, 0, 0, 1.8, 3.4, .8, ZC) kr(h, 0, 0, 2.5, 2.4, .5, BL) for i = 0, 4 do local a = i * 1.257 h:m(cos(a) * 1.5, sin(a) * 1.5, 2.4, .5, .5, 2 + i % 2 * .5, PAP) h:m(cos(a) * 1.5, sin(a) * 1.5, 4.2 + i % 2 * .5, .9, .9, .8, ZL) end
	else for i = 0, 5 do local a = i * 60 local p = h:at(sin(math.rad(a)) * .12, -cos(math.rad(a)) * .12, .16, a, 1, 14 + i % 2 * 10) p:m(0, 0, 0, 2.2, .7, 3, Pc) p:m(0, 0, 2.8, 1.5, .7, 1.4, i % 2 == 0 and P or Pc) end end
	return R.duszek(o, { prog = .5 })
end
function B.POC.a3piok(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .3, 0, 1, 90) b:m(0, 0, -3, .6, .5, 7, PAP) b:m(0, 0, -.6, 1.7, .5, 4.6, TU) b:m(0, 0, 3.8, 1.3, .5, 1.2, KJ) b:m(0, -.3, 2, .8, .3, 1.2, GA) return R.duszek(o, { prog = .55 }) end -- pióro: leci czubkiem do przodu
function B.POC.a3piow(f) local o = R.model(45, 1.9) local b = o:at(0, 0, .5 + f % 2 * .04, f * 45, 1, 168) b:m(0, 0, -3, .6, .5, 7, PAP) b:m(0, 0, -.6, 1.7, .5, 4.6, f % 2 == 0 and TU or KJ) b:m(0, 0, 3.8, 1.3, .5, 1.2, BL) return R.duszek(o, { prog = .55 }) end -- pióro wiszące w powietrzu, celuje
function B.POC.a3pylk(f) local o = R.model(45, 1.3) kr(o, 0, 0, .6, 2.4, 2.4, ZL) o:m(0, 0, 0, 1.3, 1.3, 3.6, PAL.a3zolj) o:m(f % 2 == 0 and 1.8 or -1.8, 0, 1 + f % 3, .7, .7, .7, PAP) return R.duszek(o, { prog = .5 }) end
function B.POC.a3scieg() local o = R.model(45, 1.8) kr(o, 0, 0, 0, 2.2, .4, INK) o:m(0, 0, .3, .8, .8, 1.2, GA) o:m(0, 0, 1.2, 4.2, .7, .6, GA) o:m(0, 0, 1.7, 3, .4, .2, PJ) return R.duszek(o, { prog = .5 }) end
function B.POC.a3kropa(f) local o = R.model(45, 1.5) kr(o, 0, 0, 0, 2.2, .8, RC) kr(o, 0, 0, .7, 2.8, 1.4, RO) kr(o, 0, 0, 2, 1.6, 1, RJ) o:m(0, 0, 2.9, .7, .7, 1, PAP) o:m(-.7, -1.3, 1.2, .6, .4, .8, PAP) return R.duszek(o, { prog = .5 }) end
function B.pusta() local o = R.model(45, 1.5) kr(o, 0, 0, 0, 2.2, .8, INK) kr(o, 0, 0, .7, 2.8, 1.4, PAL.a3gum) kr(o, 0, 0, 2, 1.6, 1, PAL.a3gumj) return R.duszek(o, { prog = .5 }) end

B.T = {
	a3huitz = { n = "HUITZI THE HUMMER", hp = 215000, bije = 3.2, exp = 170, zl = { 344, 448 }, r = 1.05, wys = 4.4, pas = 6, prog = 32, hoj = 6, od = 30, odr = .01, panc = 32, boss = true, dud = true, kol = { K, KJ, TU, GA } },
	a3kwiat = { n = "NECTAR BLOOM", hp = 480, exp = 2, zl = { 1, 3 }, r = .8, wys = 3.4, pas = 3.4, prog = 99, hoj = 0, od = 60, re = 0, odr = 0, stoi = true, kol = { RO, RJ, LI, ZL } },
}
B.STANY = { "a3kluje", "a3pije", "a3brzek", "a3piora", "a3igla", "a3gwiaz", "a3syty", "a3pusty" }
local TALIA = {
	{ "a3kluje", "a3kluje", "a3kluje", "a3piora", "a3brzek" },
	{ "a3kluje", "a3kluje", "a3kluje", "a3piora", "a3brzek", "a3igla", "a3igla" },
	{ "a3kluje", "a3kluje", "a3piora", "a3brzek", "a3igla", "a3gwiaz", "a3gwiaz" },
}
local PYL, PLA, PIO = { ZL, BL, PAP }, { RO, RJ, PA, FJ }, { TU, KJ, NJ, GA }
local G_
local MAKS = 4

function B.start(N, RU)
	local G, Be, obrot, idz, los, sila, sypnij, poc, kot = N.G, N.Be, N.obrot, N.idz, N.los, N.sila, N.sypnij, N.poc, N.kot
	G_ = G
	local stan, napis = Na.stan, Na.napis
	local cGA, cZL, cTU, cRO = O.c(GA), O.c(ZL), O.c(TJ), O.c(RO)
	local gosc = function() return G.gosc and G.gosc() end
	local A = {}
	-- tem = ile razy szybciej robi wszystko: bez nektaru .92, po czterech łykach prawie półtora raza
	local function tem(m) return .92 + .135 * ceil(m.cuk or 1) end
	local function kwiaty(w, pelne) local l = {} for _, v in G.wrogowie do if v.typ == "a3kwiat" and v.pan == w and v.hp > 0 and (not pelne or v.stan == "stoi") then l[#l + 1] = v end end return l end
	local function posadz(w) if gosc() then return end for i = 0, 3 do local a = i * pi / 2 + pi / 4 for r = 9, 5, -1 do local X, Y = w.dx + cos(a) * r, w.dy + sin(a) * r if not G.zajete(X, Y) then local v = G.nowy("a3kwiat", X, Y, w.mo) v.x, v.y, v.dx, v.dy, v.zly, v.pan, v.bezl = X, Y, X, Y, true, w, true v.nrb = i % 3 + 1 stan(v, "a3syty") sypnij(X, Y, .8, 10, PLA, 6) break end end end G.dzwiek("g_p2chich", .6, 1.4) end
	local function furk(w, x, y, dl) for i = 0, 6 do sypnij(w.x - x * dl * i / 6, w.y - y * dl * i / 6, .3, 2, PIO, 3) end end
	local function przewroc(w, m, t, ile) Na.posprzataj(Be, w) m.cuk, m.sc = 0, nil w.z = 0 napis(G, t, ZL, 2.6) G.dzwiek("g_wycie", .8, 1.6) G.dzwiek("g_p1balon", .8, 1.5) G.wstrzas(6) sypnij(w.x, w.y, 1.6, 26, PIO, 8) stan(w, "oglusz") w.ile = ile end
	-- zwykły atak: nieruchomieje w powietrzu i przelatuje przez kotka; w następnej fazie o jedno kłucie więcej
	function A.a3kluje(w, dt, dx, dy, d, fa, m)
		local n, co = 1 + fa, .98 local k = floor(w.t / co) local e, te = w.t - k * co, tem(m)
		if k >= n then if w.t > n * co + .5 then stan(w, "stoi") w.odp = .3 end return end
		if e < .36 then local X, Y = G.za(w, .15) obrot(w, G.kat(X - w.x, Y - w.y), 900 * dt) end
		if w.kro == k * 2 and e >= .36 then w.kro += 1 local x, y = G.kier(w.rot) m.kx, m.ky, m.kl = x, y, Na.wolno(G, w.x, w.y, x, y, min(11, d + 4.5)) m.x0, m.y0 = w.x, w.y G.dzwiek("g_p2pstryk", .6, 1.5) Be.pas(w.x, w.y, w.rot, max(2, m.kl), .85, .44 / te, sila(w, 18, 24), w, function() end, { kolor = cGA }) end
		if e >= .8 and w.kro == k * 2 + 1 then w.kro += 1 G.dzwiek("g_p5laser", .5, 1.7) G.dzwiek("ciecie2", .7, 1.5) w.x, w.y = m.x0 + m.kx * m.kl, m.y0 + m.ky * m.kl furk(w, m.kx, m.ky, m.kl) end
	end
	-- nektar: leci do pełnego kwiatu i pije; każdy łyk to szybsze skrzydła. Ścięty kwiat = zakrztusił się
	function A.a3pije(w, dt, dx, dy, d, fa, m)
		local v = m.kw if not v or v.hp <= 0 then if w.kro >= 1 then przewroc(w, m, "SPILLED HIS DRINK!", 4.2) else m.kw = nil local br = 1e9 for _, q in kwiaty(w, true) do local r = (q.x - w.x) ^ 2 + (q.y - w.y) ^ 2 if r < br then br, m.kw = r, q end end if not m.kw then stan(w, "stoi") w.odp = .2 end end return end
		local u, z = v.x - w.x, v.y + .1 - w.y local r = max(.1, sqrt(u * u + z * z)) w.rot = G.kat(u, z)
		if w.kro == 0 then if r > 1.7 then idz(w, u / r, z / r, min(20, r * 12), dt) if w.t > 2.4 then stan(w, "stoi") m.kw = nil end return end w.kro, w.t = 1, 0 G.dzwiek("g_slina", .8, 1.6) if not m.inf then m.inf = true napis(G, "HE DRINKS! CUT THE FLOWER!", ZL, 2.6) end end
		if w.kro < 6 and w.t > w.kro * .4 then w.kro += 1 G.dzwiek("g_babelki", .5, 1 + w.kro * .12) sypnij(v.x, v.y, .6, 3, { RO, RJ, PAP }, 4) end
		if w.t > 2.4 then m.cuk = min(MAKS, (m.cuk or 0) + 1.6) m.kw = nil stan(v, "a3pusty") G.dzwiek("g_wdech", .8, 1.7) G.dzwiek("poziom", .4, 1.5) napis(G, "FASTER!", PAL.a3roz, 1.2) G.krag(w.x, w.y, 3.4, .4, cRO) sypnij(w.x, w.y, 1.2, 16, { RO, RJ, PAP }, 8) stan(w, "stoi") w.odp = .3 end
	end
	-- brzęczenie: skrzydła rozmyte w tarczę; kto podejdzie, tego wypycha, ciosy prawie nic nie robią. Kółka pyłku z przerwami, trzeba przeczekać z daleka
	function A.a3brzek(w, dt, dx, dy, d, fa, m)
		local te = tem(m)
		if w.kro == 0 then w.kro = 1 m.hb = w.hp G.dzwiek("g_p5buczy", 1, 1.7) Be.strefa(w.x, w.y, 3.2, .7 / te, sila(w, 18, 23), w, function(X, Y) G.wstrzas(4) sypnij(X, Y, 2.6, 20, PYL, 8) end, cZL) end
		if w.t > .7 and m.hb then if w.hp < m.hb then w.hp = m.hb - (m.hb - w.hp) * .12 end m.hb = w.hp w.rot = (w.rot + 200 * dt) % 360 end
		local n = 3 + fa if w.kro <= n and w.t > .5 + w.kro * .5 then local k = w.kro w.kro += 1 G.dzwiek("g_p5buczy", .5, 1.5 + k * .1) local ile = 11 for i = 0, ile - 1 do local x, y = G.kier(i * 360 / ile + k * 180 / ile) table.insert(poc, { typ = "a3pylk", x = w.x + x * 1.4, y = w.y + y * 1.4, z = .8, vx = x * 7.2 * te, vy = y * 7.2 * te, t = 0, dl = 2 / te, dmg = sila(w, 12, 16), kto = w, r = .55 }) end end
		if w.t > 1.1 + n * .5 then m.hb = nil stan(w, "stoi") w.odp = 1 G.dzwiek("g_pop", .5, .8) end
	end
	-- pióra: strzela z pióropusza w wachlarz; pióra zatrzymują się w powietrzu, obracają do kotka i lecą drugi raz, po kolei
	function A.a3piora(w, dt, dx, dy, d, fa, m)
		local te = tem(m) if w.t < .5 then obrot(w, G.cel(w, dx, dy), 500 * dt) end
		if w.kro == 0 and w.t > .5 then
			w.kro = 1 G.dzwiek("g_smiechM", .5, 1.9) G.dzwiek("rzut", .8, 1.4) local n = 3 + fa * 2
			for i = 1, n do local s = i % 2 == 0 and 1 or -1 local a = w.rot + s * (14 + floor(i / 2) * 26) local x, y = G.kier(a) local r = 3.6 + i % 3 * 1.1 local X, Y = w.x + x * r, w.y + y * r
				table.insert(poc, { typ = "a3piok", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .35, kto = w, r = 0, po = function(p, q)
					if w.hp <= 0 or w.stan == "oglusz" then return end table.insert(poc, { typ = "a3piow", x = p, y = q, z = 1, vx = 0, vy = 0, stoi = true, t = 0, dl = (.45 + i * .2) / te, kto = w, r = 0, po = function(g, h) if w.hp <= 0 or w.stan == "oglusz" then return end local u, v = kot.x - g, kot.y - h local l = max(.1, sqrt(u * u + v * v)) G.dzwiek("g_p1psik", .5, 1.6) table.insert(poc, { typ = "a3piok", x = g, y = h, z = .9, vx = u / l * 15 * te, vy = v / l * 15 * te, t = 0, dl = .95, dmg = sila(w, 15, 20), kto = w, r = .6 }) end }) end }) end
		end
		if w.t > 1.5 + fa * .3 then stan(w, "stoi") w.odp = .3 end
	end
	-- haft (od 66%): szyje dziobem po ziemi za kotkiem jak igłą, a na koniec ściąga nitkę i cały ścieg prostuje się w jedną linię
	function A.a3igla(w, dt, dx, dy, d, fa, m)
		local te = tem(m) local n, co = 9 + fa * 2, .15
		if w.kro == 0 then m.sc, m.sa = { { w.x, w.y } }, G.kat(dx, dy) w.kro = 1 G.dzwiek("g_nozki", .8, 1.5) end
		if w.kro <= n and w.t > .3 + w.kro * co then local p = m.sc[#m.sc] local r = (G.kat(kot.x - p[1], kot.y - p[2]) - m.sa + 180) % 360 - 180 m.sa += math.clamp(r, -24, 24) local x, y = G.kier(m.sa) local X, Y = p[1] + x * 1.45, p[2] + y * 1.45 if G.wysokie(X, Y) then m.sa += 60 X, Y = p[1], p[2] end table.insert(m.sc, { X, Y }) local k = w.kro w.kro += 1
			Be.strefa(X, Y, .95, .55 / te, sila(w, 18, 23), w, function(u, v) G.dzwiek("g_p2pstryk", .5, 1.2 + k % 2 * .3) sypnij(u, v, .4, 4, { GA, PAP }, 4) table.insert(poc, { typ = "a3scieg", x = u, y = v, z = 0, vx = 0, vy = 0, stoi = true, t = 0, dl = 2, kto = w, r = 0, sci = true }) end, cGA) end
		-- sam leci za ściegiem, góra-dół
		if m.sc then local q = (w.t - .3 - .55) / co if q > 0 then local i = min(#m.sc, floor(q) + 1) local a, b = m.sc[i], m.sc[min(#m.sc, i + 1)] local e = min(1, q - floor(q)) w.x, w.y = a[1] + (b[1] - a[1]) * e, a[2] + (b[2] - a[2]) * e if i < #m.sc then w.z = sin(e * pi) * 1.1 w.rot = G.kat(b[1] - a[1], b[2] - a[2]) else w.z = 0 end end end
		local kon = .3 + n * co + .75
		if w.kro == n + 1 and w.t > kon then w.kro = n + 2 w.z = 0 local a, b = m.sc[1], m.sc[#m.sc] local u, v = b[1] - a[1], b[2] - a[2] local l = max(3, sqrt(u * u + v * v)) G.dzwiek("g_wdech", .7, 1.6)
			for i = #Be.poc, 1, -1 do local p = Be.poc[i] if p.sci and p.kto == w then table.remove(Be.poc, i) end end
			for i, p in m.sc do local e = (i - 1) / (#m.sc - 1) table.insert(poc, { typ = "a3scieg", x = p[1], y = p[2], z = 0, X0 = p[1], Y0 = p[2], X = a[1] + u * e, Y = a[2] + v * e, t = 0, dl = .7 / te, kto = w, r = 0 }) end
			Be.pas(a[1], a[2], G.kat(u, v), l, .9, .72 / te, sila(w, 25, 32), w, function() G.dzwiek("g_p5strzaly", .7, 1.4) G.wstrzas(4) for i = 0, 8 do sypnij(a[1] + u * i / 8, a[2] + v * i / 8, .4, 3, { GA, PJ, PAP }, 5) end end, { kolor = cGA }) end
		if w.t > kon + 1.1 then m.sc = nil stan(w, "stoi") w.odp = .5 end
	end
	-- gwiazda (od 33%): rysuje wokół kotka pięć przelotów w pięcioramienną gwiazdę; w jej środku jest spokój
	function A.a3gwiaz(w, dt, dx, dy, d, fa, m)
		local te, co, R0 = tem(m), .17, 7.6
		if w.kro == 0 then w.kro = 1 local x, y = kot.x - w.dx, kot.y - w.dy local r = max(.1, sqrt(x * x + y * y)) local s = min(1, 8.4 / r) m.gx, m.gy, m.ga = w.dx + x * s, w.dy + y * s, los(0, 360) m.x0, m.y0 = w.x, w.y G.dzwiek("g_gong", .7, 1.7) end
		local function rog(i) local x, y = G.kier(m.ga + i * 144) return m.gx + x * R0, m.gy + y * R0 end
		if w.t < .4 then local X, Y = rog(0) local e = Na.gl(w.t / .4) w.x, w.y = m.x0 + (X - m.x0) * e, m.y0 + (Y - m.y0) * e w.rot = G.kat(m.gx - w.x, m.gy - w.y) end
		if w.kro <= 5 and w.t > .4 + w.kro * co then local i = w.kro - 1 w.kro += 1 local X, Y = rog(i) local X1, Y1 = rog(i + 1) local u, v = X1 - X, Y1 - Y G.dzwiek("g_p2flet", .5, .8 + i * .14) Be.pas(X, Y, G.kat(u, v), sqrt(u * u + v * v), .75, 1.15 / te, sila(w, 25, 32), w, function() G.dzwiek("g_p5laser", .5, 1.4 + i * .1) G.dzwiek("ciecie1", .6, 1.4) for q = 0, 8 do sypnij(X + u * q / 8, Y + v * q / 8, .3, 2, PIO, 4) end end, { kolor = i % 2 == 0 and cZL or cTU }) end
		local q = (w.t - .4 - co - 1.15) / co if q >= 0 and q < 5 then local i = floor(q) local X, Y = rog(i) local X1, Y1 = rog(i + 1) local e = min(1, (q - i) * 1.3) w.x, w.y, w.rot = X + (X1 - X) * e, Y + (Y1 - Y) * e, G.kat(X1 - X, Y1 - Y) elseif q >= 5 then w.x, w.y = rog(5) end
		if q > 5 and w.kro == 6 then w.kro = 7 G.wstrzas(6) G.krag(m.gx, m.gy, R0, .5, cZL) end
		if q > 7.5 then local x, y = G.wolne(w.x, w.y) w.x, w.y = x, y stan(w, "stoi") w.odp = .7 end
	end
	-- kwiat: pąk rośnie i się otwiera; wypity więdnie i po chwili ma znowu nektar
	function RU.a3kwiat(v, dt)
		v.t += dt v.kx, v.ky = 0, 0 local w = v.pan if not w or w.hp <= 0 or not w.wol then if not gosc() then Na.zgas(G, v) end return end if gosc() then return end
		if v.stan == "a3syty" and v.t > 1.1 or v.stan == "a3pusty" and v.t > 8 then stan(v, "stoi") G.dzwiek("g_pop", .5, 1.3) sypnij(v.x, v.y, 1, 10, { v.nrb == 2 and PA or v.nrb == 3 and FJ or RO, RJ, ZL }, 5) elseif v.stan ~= "a3syty" and v.stan ~= "a3pusty" then v.stan = "stoi" end
	end
	local walka = Na.boss({ N = N, A = A, TALIA = TALIA, rykT = 1.1, ogl = 2, obrot = 420, blisko = { a3brzek = 6 },
		zajety = function(w) return w.stan == "a3gwiaz" or w.stan == "a3igla" end,
		zawsze = function(w, dt, dx, dy, d, fa, m)
			if gosc() then return end
			if not m.cuk then m.cuk = 1.4 m.pic = 5 posadz(w) end
			if w.stan == "oglusz" or w.stan == "ryczy" then return end
			local ile = #kwiaty(w) if w.stan ~= "a3pije" then m.cuk = max(0, m.cuk - dt / (ile == 0 and 4.5 or 9)) end
			m.pic -= dt
			if m.cuk <= 0 and ile == 0 and (w.stan == "stoi" or w.stan == "idzie") then przewroc(w, m, "RUNNING ON EMPTY!", 4.6) return end
			if (m.pic <= 0 or m.cuk <= 0) and (w.stan == "stoi" or w.stan == "idzie") and #kwiaty(w, true) > 0 and m.cuk < 3 then m.pic, m.kw = 8.5, nil stan(w, "a3pije") end
		end,
		czysc = function(w, fa, m) Na.posprzataj(Be, w) m.kw, m.sc, m.hb = nil, nil, nil w.z = 0 end,
		wstal = function(w, fa, m) m.cuk, m.pic = 1, 5 if #kwiaty(w) == 0 then posadz(w) end end,
		ryk = function(w, fa, m) m.cuk = max(m.cuk or 0, 2) G.dzwiek("g_lew", .8, 2) G.dzwiek("g_gong", .8, 1.4) G.wstrzas(7) G.krag(w.x, w.y, 7, .6, cTU) sypnij(w.x, w.y, 2.6, 34, PIO, 10) end,
		idz = function(w, dt, dx, dy, d, r, fa, m)
			-- wisi w miejscu, a co chwilę przeskakuje w bok
			m.sk = (m.sk or -1) - dt if m.sk < -.24 then m.sk = los(.35, .7) m.bo = los(0, 1) < .5 and 1 or -1 end
			if m.sk < 0 then w.stan = "idzie" local x, y = dx / max(d, .1), dy / max(d, .1) local do_ = d > 6 and .9 or d < 3 and -.9 or 0 local u, v = -y * m.bo + x * do_, x * m.bo + y * do_ local l = sqrt(u * u + v * v) idz(w, u / l, v / l, 11, dt) elseif d > 9 then w.stan = "idzie" N.gonKota(w, dx, dy, 7, dt) else w.stan = "stoi" end
		end })
	function RU.a3huitz(w, dt, dx, dy, d, gon) return walka(w, dt * (w.wol and w.stan ~= "oglusz" and w.stan ~= "ryczy" and tem(w.wol) or 1), dx, dy, d, gon) end
end
function B.zginal(v) if v.typ == "a3kwiat" and G_ then G_.dzwiek("ciecie1", .8, 1.2) G_.dzwiek("g_pop", .6, .8) end end

function B.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "a3kwiat" then local k, s, f = w.nrb or 1, st == "a3syty" and 0 or st == "a3pusty" and 2 or 1, floor(czas * 2.4 + w.dx) % 4 if f == 2 then f = 0 end return duszek(`a3kwi{k}{s}{f}`, B.kwiat, k, s, f) end
	local an, f = "stoi", floor(czas * 22) % 4
	if st == "idzie" then an, f = "leci", floor(czas * 18) % 2 elseif st == "a3kluje" then local e = t % .98 if t > .98 * 4 or e > .92 then an = "stoi" elseif e > .78 then an, f = "kluje", 0 else an, f = "celuje", floor(czas * 20) % 2 end elseif st == "a3pije" then an, f = (w.kro or 0) > 0 and "pije" or "leci", floor(czas * 16) % 2 elseif st == "a3brzek" then an, f = "brzek", floor(czas * 26) % 4 elseif st == "a3piora" then an, f = "piora", t < .5 and 0 or 1 if t > 1 then an, f = "stoi", floor(czas * 22) % 4 end elseif st == "a3igla" then an, f = t < .8 and "celuje" or "igla", (w.z or 0) > .5 and 0 or 1 elseif st == "a3gwiaz" then if t < .4 then an, f = "leci", floor(czas * 18) % 2 elseif t < 1.7 then an, f = "celuje", floor(czas * 20) % 2 elseif t < 2.6 then an, f = "kluje", 0 end
	elseif st == "ryczy" or st == "scena" then an, f = "brzek", floor(czas * 26) % 4 elseif st == "oglusz" then an, f = "oglusz", floor(czas * 2.4) % 2 elseif st == "a3helm" then an, f = "helm", floor(t * 9) % 2 elseif st == "a3spi" then an, f = "spi", 0 end
	return duszek(`a3hui{an}{r}{f}`, B.huitz, r * 22.5, an, f)
end
function B.zadania(d)
	for k = 1, 3 do for s = 0, 2 do for _, f in { 0, 1, 3 } do d(`a3kwi{k}{s}{f}`, B.kwiat, k, s, f) end end end d("a3kropa0", B.POC.a3kropa, 0) d("a3kropp", B.pusta)
	for r = 0, 15 do for an, n in { stoi = 4, leci = 2, celuje = 2, kluje = 1, pije = 2, brzek = 4, piora = 2, igla = 2, oglusz = 2, helm = 2 } do for f = 0, n - 1 do d(`a3hui{an}{r}{f}`, B.huitz, r * 22.5, an, f) end end end d("a3huispi20", B.huitz, 45, "spi", 0)
end
-- krople nektaru nad głową pokazują, jak bardzo jest rozpędzony; brzęczące skrzydła wypychają kotka (każdy gracz liczy to u siebie)
local pch = {}
function B.duszki(dodaj, duszek, czas)
	if not G_ then return end
	local t = G_.czas() local dt = min(.1, t - (pch.t or t)) pch.t = t
	for _, w in G_.wrogowie do if w.typ == "a3huitz" and w.hp > 0 and w.stan ~= "scena" and w.stan ~= "a3helm" then
		local n = w.wol and w.wol.cuk and ceil(w.wol.cuk) or 0
		if w.wol and w.zly then for i = 1, MAKS do local a = (i - 2.5) * .62 dodaj(i <= n and duszek("a3kropa0", B.POC.a3kropa, 0) or duszek("a3kropp", B.pusta), { x = w.x + a, y = w.y + a }, (w.z or 0) + 5.6 + (i <= n and sin(czas * 6 + i) * .08 or 0)) end end
		if w.stan == "a3brzek" and w.t > .7 then local kot = G_.kot local x, y = kot.x - w.x, kot.y - w.y local r = max(.1, sqrt(x * x + y * y)) if r < 4.4 and kot.hp > 0 and kot.zz < .3 and dt > 0 then local v = (4.9 - r) * 6 G_.rusz(kot, x / r * v * dt, y / r * v * dt) end end
	end end
end

-- ---------- wejście: na placu stoi sam wielki pióropusz. Rusza się. Spod niego wylatuje ptaszek, kreśli po arenie zygzak i zatrzymuje się nos w nos ----------
B.SCENKI.a3huitz = { dl = 4.4, im = 2.8, f = function(w, t, N)
	local G = N.G w.rot, w.z = 45, 0
	if N.raz("start") then w.scx, w.scy = w.x, w.y end
	if t < 1.3 then w.stan, w.t = "a3helm", t < .4 and 0 or t for i = 1, 3 do if t > .3 + i * .28 and N.raz("h" .. i) then G.dzwiek("g_nozki", .7, 1.3) N.pyl(w.x, w.y, .8, 4, { PAL.a3krec, ZL }, 3) end end
	elseif t < 2.7 then
		local P = { { 0, 0 }, { 6, -2 }, { -5, -3 }, { 3, 5 }, { -4, 4 }, { 5, 1 }, { 0, 0 } } local q = (t - 1.3) / 1.4 * 6 local i = min(6, floor(q) + 1) local e = Na.gl((q - i + 1) * 1.6) local a, b = P[i], P[i + 1]
		w.x, w.y, w.z = w.scx + a[1] + (b[1] - a[1]) * e, w.scy + a[2] + (b[2] - a[2]) * e, .6 local u, v = b[1] - a[1], b[2] - a[2] w.rot = math.deg(math.atan2(u, -v)) w.stan, w.t = "idzie", t
		if N.raz("z" .. i) then G.dzwiek("g_p5laser", .5, 1.2 + i * .12) G.dzwiek("g_p2ptak", .5, 1.6) end if N.raz("py" .. floor(t * 16)) then N.pyl(w.x, w.y, .2, 2, PIO, 2, 1) end
	else w.x, w.y = w.scx, w.scy N.ryk(w, "ryk", 2.8) if N.raz("gong") then G.dzwiek("g_gong", 1, 1.4) G.dzwiek("g_p2ptak", 1, 1.3) N.pyl(w.x, w.y, 2, 30, PIO, 9) end w.stan, w.t = t < 3.9 and "scena" or "stoi", t end
end }
-- ---------- koniec: szaleje coraz ciaśniej w kółko, aż nagle zasypia w locie; opada jak piórko, a pióropusz przykrywa go jak kołdra ----------
B.SMIERC.a3huitz = { dl = 4.2, tempo = .3, cicho = true, f = function(w, t, N)
	local G = N.G w.tar, w.pod = nil, nil
	if N.raz("st") and G_ then for _, v in G_.wrogowie do if v.typ == "a3kwiat" and v.hp > 0 then v.hp, v.umar, v.t = 0, true, 0 N.pyl(v.x, v.y, .9, 10, PLA, 6) end end end
	if t < 1.5 then local a, r = t * t * 11, 3.2 * (1 - t / 1.5) w.x, w.y, w.z = w.sx + cos(a) * r, w.sy + sin(a) * r, t * 1.5 w.rot = math.deg(a) + 180 w.stan, w.t = "idzie", t if N.raz("py" .. floor(t * 9)) then N.pyl(w.x, w.y, .3, 3, PIO, 2, 1) end for i = 1, 5 do if t > i * .27 and N.raz("w" .. i) then G.dzwiek("g_p5buczy", .7, 1.2 + i * .18) end end
	elseif t < 2.9 then local e = (t - 1.5) / 1.4 w.rot = 45 w.x, w.y, w.z = w.sx + sin(e * 7) * .7 * (1 - e), w.sy + sin(e * 7) * .7 * (1 - e), 2.25 * (1 - e) w.stan = "a3spi" if N.raz("usnal") then G.dzwiek("g_p1balon", .7, 1.6) end if e > .4 and N.raz("chr") then G.dzwiek("g_p2chrum", .8, 1.5) end
	else w.x, w.y, w.z, w.rot = w.sx, w.sy, 0, 45 w.stan, w.t = "a3helm", t < 3.1 and .2 or 0 if N.raz("hop") then G.dzwiek("szmata", .9, 1.2) G.wstrzas(3) N.pyl(w.x, w.y, 1.4, 26, PIO, 6) end if t > 3.4 and N.raz("chr2") then G.dzwiek("g_p2chrum", 1, 1.3) N.pyl(w.x, w.y, .5, 5, { PAP, NJ }, 3, 3) end end
end }
B.GLOSY = {
	P = { a3kwiat = { cz = { "g_nozki", .1, .7 }, at = { "g_pop", .3, 1 } } },
	B = { a3huitz = { ryczy = { "g_p2ptak", 1, 1.2 }, scena = { "g_p2ptak", .9, 1.3 }, a3kluje = { "g_p2ptak", .5, 1.8 }, a3pije = { "g_slina", .7, 1.7 }, a3brzek = { "g_p5buczy", .9, 1.6 }, a3piora = { "g_smiechM", .5, 1.8 }, a3igla = { "g_p2chich", .7, 1.6 }, a3gwiaz = { "g_p2ptak", .9, 1.5 }, oglusz = { "g_wycie", .7, 1.7 } } },
}
return B
