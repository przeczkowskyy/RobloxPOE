--!native
--!optimize 2
-- Wóz: karawana kotów i ciągnący ją wielbłąd Humphrey. Stoi w bazie na pustyni (Karawan.luau) i jedzie w scenie podróży (Tlo.luau); klatki liczą się raz i zostają w pamięci.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local cos, sin, pi, floor, abs = math.cos, math.sin, math.pi, math.floor, math.abs
local W = {}
-- koło ze szprychami; a = kąt obrotu
local function kolo(o, x, y, r, a)
	for i = 0, 7 do o:at(x, y, r, 0, 1, 0, a + i * 45):box(0, 0, r * .74, r * .86, .42, r * .26, i % 2 == 0 and PAL.wieko or PAL.kwozd) end
	for i = 0, 3 do o:at(x, y, r, 0, 1, 0, a + i * 45):box(0, 0, -r * .8, .24, .3, r * 1.6, PAL.zlotoc) end
	o:box(x, y - .06, r - .34, .68, .6, .68, PAL.zloto) o:box(x, y - .12, r - .18, .36, .7, .36, PAL.kwozd)
end
-- rot 0 = stoi w bazie (przodem w +x, drzwiami do widza), 45 = jedzie bokiem przez ekran; dr = drzwi 0 zamknięte .. 4 otwarte, f = klatka kół 0..3
local function rysuj(rot, dr, f)
	local o = R.model(rot, 1)
	local t, tc, z, zc, f1, f2 = PAL.kwoz, PAL.kwozc, PAL.zloto, PAL.zlotoc, PAL.ppurpura, PAL.krem
	-- podwozie, koła i dyszel
	o:box(0, 0, 1.3, 10.6, 4.4, .4, PAL.kwozd)
	for _, x in { -3.7, 3.7 } do for q = -1, 1, 2 do kolo(o, x, q * 2.75, 1.45, f * 11.25) end o:box(x, 0, 1.2, .4, 5.4, .4, PAL.kwozd) end
	for q = -1, 1, 2 do o:box(7.6, q * .8, 1.5, 4.6, .24, .24, PAL.wieko) end o:box(9.8, 0, 1.5, .24, 1.9, .24, PAL.wieko)
	-- ławka woźnicy z przodu
	o:box(5.9, 0, 1.7, 1.6, 4.2, .3, PAL.wieko) o:box(5.6, 0, 2, .7, 3.4, .7, PAL.skrzynia) o:box(5.6, 0, 2.7, .9, 3.6, .22, f1)
	-- pudło: dół w deskach, złote listwy, góra
	o:box(0, 0, 1.7, 10.2, 4.8, 5, t)
	for i = -4, 4 do if abs(i) > 1 then o:box(i * 1.13, -2.42, 1.8, .1, .06, 4.8, tc) end end
	o:box(0, 0, 1.65, 10.5, 5.1, .3, z) o:box(0, 0, 3.2, 10.36, 4.96, .16, zc) o:box(0, 0, 6.5, 10.7, 5.2, .3, z)
	for _, x in { -5.1, 5.1 } do for q = -1, 1, 2 do o:box(x, q * 2.4, 1.7, .36, .36, 4.9, zc) end end
	-- okna po bokach drzwi: okrągłe, z uszami i ciepłym światłem
	for q = -1, 1, 2 do
		local x = q * 3.4
		for _, p in { { 1.9, 1.1 }, { 1.1, 1.9 }, { 1.6, 1.6 } } do o:box(x, -2.5, 4.3 - p[2] / 2, p[1], .14, p[2], z) o:box(x, -2.58, 4.3 - p[2] * .4, p[1] * .8, .1, p[2] * .8, PAL.swiatlo) end
		for r = -1, 1, 2 do o:box(x + r * .62, -2.5, 5, .5, .14, .34, z) o:box(x + r * .68, -2.5, 5.3, .24, .14, .22, z) end
		o:box(x, -2.66, 3.6, .12, .06, 1.4, zc) o:box(x, -2.66, 4.24, 1.4, .06, .12, zc)
		-- skrzynka z kaktusikami pod oknem
		o:box(x, -2.75, 2.75, 1.9, .5, .42, PAL.wieko) for i = -1, 1 do o:box(x + i * .56, -2.75, 3.1, .34, .34, .4 + i % 2 * .2, PAL.ppalma) end o:box(x + .56, -2.85, 3.6, .2, .2, .14, PAL.roz)
	end
	-- wnętrze i drzwi: dwa skrzydła na zawiasach
	o:box(0, -2.44, 1.95, 2.5, .1, 3.5, z) o:box(0, -2.5, 1.95, 2.1, .1, 3.3, PAL.tusz)
	if dr > 0 then o:box(0, -2.56, 1.95, 2, .05, .9, PAL.kwozw) o:box(-.4, -2.6, 2, .9, .06, .5, f1) o:box(.45, -2.6, 2, .7, .06, .4, PAL.pturkus) o:box(0, -2.58, 4.5, .5, .06, .5, PAL.swiatlo) end
	for q = -1, 1, 2 do
		local d = o:at(q * 1.06, -2.58, 1.95, 0) d.cf = d.cf * CFrame.Angles(0, 0, math.rad(-q * dr * 27))
		d:box(-q * .52, 0, 0, 1.04, .16, 3.3, f1) d:box(-q * .52, -.06, .3, .7, .12, 1.1, PAL.ppurpuraj) d:box(-q * .52, -.06, 1.8, .7, .12, 1.1, PAL.ppurpuraj) d:box(-q * .9, -.14, 1.5, .16, .16, .3, z)
	end
	-- kocia łapa nad drzwiami
	o:box(0, -2.6, 5.36, .6, .1, .34, PAL.papier) for i = -1, 1 do o:box(i * .3, -2.6, 5.72, .2, .1, .18, PAL.papier) end
	-- schodki
	for i = 0, 1 do o:box(0, -2.8 - i * .6, 1.4 - i * .7, 2.1, .7, .24, PAL.wieko) o:box(0, -2.8 - i * .6, 0, 1.7, .4, 1.4 - i * .7, PAL.kwozd) end
	-- beczkowy dach w pasy, z okapem
	local pas = 9
	local function dach(z) return z + .72 end
	for i = 0, pas - 1 do
		local x = -5.6 + (i + .5) * 11.2 / pas
		local k = i % 2 == 0 and f1 or f2
		for _, q in { { 5.6, 0, .5 }, { 4.9, .5, .55 }, { 3.8, 1.05, .5 }, { 2.2, 1.55, .35 } } do o:box(x, 0, dach(6) + q[2], 11.2 / pas, q[1], q[3], k) end
		o:box(x, -2.86, dach(5.78), 11.2 / pas * .8, .12, .26, k)
	end
	-- kocie uszy na dachu
	for q = -1, 1, 2 do for i = 0, 3 do o:box(4.6, q * (1.5 + i * .1), 7.9 + i * .42, .8, 1.5 - i * .4, .44, t) end o:box(5.02, q * 1.6, 8, .06, .8, .7, PAL.roz) end
	-- bagaże: kufer, dywan, garnek i komin
	o:box(-1.6, .4, 8.6, 2, 1.5, 1.2, PAL.skrzynia) o:box(-1.6, .4, 9.5, 2.1, 1.6, .3, PAL.wieko) o:box(-1.6, -.4, 9, .4, .1, .5, z)
	for _, q in { { 1.1, .6 }, { .6, 1.1 }, { .9, .9 } } do o:box(1.2, .4, 8.6 + (1.1 - q[2]) / 2, 2.6, q[1], q[2], PAL.pturkus) o:box(1.2, .4, 8.6 + (1.1 - q[2]) / 2, .5, q[1] + .06, q[2] + .06, z) end
	o:box(-4.4, .8, 8.2, .7, .7, 2.2, PAL.latarnia) o:box(-4.4, .8, 10.4, 1, 1, .24, PAL.stal)
	-- wielka deska szyldu nad drzwiami
	for _, x in { -3.4, 3.4 } do o:box(x, -2.5, 6.8, .3, .3, 1.4, PAL.wieko) end
	o:box(0, -2.86, 6.9, 7.9, .3, 1.7, PAL.skrzynia) o:box(0, -2.9, 6.78, 8.1, .4, .2, z) o:box(0, -2.9, 8.55, 8.1, .4, .2, z)
	-- przód: okrągłe okienko woźnicy
	for _, p in { { 1.9, 1.1 }, { 1.1, 1.9 }, { 1.6, 1.6 } } do o:box(5.12, 0, 4.7 - p[2] / 2, .14, p[1], p[2], z) o:box(5.2, 0, 4.7 - p[2] * .4, .1, p[1] * .8, p[2] * .8, PAL.swiatlo) end o:box(5.28, 0, 4, .06, .12, 1.4, zc) o:box(5.28, 0, 4.64, .06, 1.4, .12, zc)
	-- latarnie na rogach
	for _, x in { -5.5, 5.5 } do o:box(x, -2.95, 5.9, .12, .12, .7, PAL.latarnia) o:box(x, -2.95, 5.1, .56, .56, .66, PAL.swiatlo) o:box(x, -2.95, 5.75, .7, .7, .16, PAL.latarnia) o:box(x, -2.95, 4.98, .66, .66, .14, PAL.latarnia) end
	return R.duszek(o, { prog = .45 })
end
local WOZ = {}
function W.woz(rot, dr, f) local k = `{rot} {dr} {f}` WOZ[k] = WOZ[k] or rysuj(rot, dr, f) return WOZ[k] end

-- Humphrey: f = -1 stoi (0..1 = żuje: f = -1 - klatka), 0..7 = idzie
local function wielblad(rot, f)
	local o = R.model(rot, 1)
	local a, b, j = PAL.kwiel, PAL.kwielc, PAL.kwielj
	local idzie = f >= 0
	local fa = (idzie and f or 0) * pi / 4
	local bu = idzie and abs(sin(fa)) * .16 or 0
	-- nogi: wielbłąd stawia naraz obie z jednej strony
	for i, q in { { 1.5, -.75, 0 }, { -1.5, -.75, .5 }, { 1.5, .75, pi }, { -1.5, .75, pi + .5 } } do
		local s = idzie and sin(fa + q[3]) or 0
		local u = idzie and math.max(0, cos(fa + q[3])) * .3 or 0
		local n = o:at(q[1], q[2], 2.9 + bu, 0, 1, 0, s * 20)
		n:box(0, 0, -1.5, .72, .72, 1.6, a) n:box(0, 0, -2.8 + u, .52, .52, 1.4, b) n:box(.08, 0, -2.92 + u, .84, .76, .32, PAL.kwield)
	end
	-- tułów i dwa garby
	o:box(0, 0, 2.5 + bu, 4.4, 1.9, 1.7, a) o:box(0, 0, 2.3 + bu, 3.6, 1.5, .4, b) o:box(0, 0, 4.1 + bu, 3.9, 1.5, .4, a)
	for _, x in { -1, 1.05 } do o:box(x, 0, 4.4 + bu, 1.5, 1.4, .7, a) o:box(x, 0, 5 + bu, 1.1, 1, .5, a) o:box(x, 0, 5.4 + bu, .7, .7, .3, b) end
	o:box(-2.35, 0, 2.6 + bu, .22, .24, 1.3, b) o:box(-2.4, 0, 2.3 + bu, .36, .36, .4, PAL.kwield)
	-- czaprak z frędzlami i sakwy
	o:box(0, 0, 3.4 + bu, 1.3, 2.06, 1.3, PAL.ppurpura) o:box(0, 0, 4.6 + bu, 1.3, 1.6, .2, PAL.ppurpura) for q = -1, 1, 2 do o:box(0, q * 1.05, 3.3 + bu, 1.5, .1, .26, PAL.zloto) o:box(0, q * 1.08, 3.9 + bu, .5, .1, .5, PAL.pturkusj) for i = -1, 1 do o:box(i * .5, q * 1.05, 3.05 + bu, .16, .1, .28, PAL.zloto) end end
	-- szyja w esie i głowa
	local kiw = idzie and sin(fa * 2) * .1 or 0
	o:box(2.5, 0, 3 + bu, 1.1, 1, 1.2, a) o:box(3.1 + kiw, 0, 3.4 + bu, .9, .84, 1.5, a) o:box(3.4 + kiw, 0, 4.7 + bu, .8, .76, 1.4, a)
	local h = o:at(3.7 + kiw * 1.6, 0, 5.8 + bu, 0)
	h:box(0, 0, 0, 1.3, 1.1, 1.1, a) h:box(.95, 0, -.05, .9, .9, .76, j) h:box(1.44, 0, .36, .1, .5, .16, PAL.kwield)
	local zu = f < -1.5 and .12 or 0
	h:box(1 + zu, 0, -.26 - zu, .8, .7, .24, b) h:box(1.42, 0, .02, .06, .8, .08, PAL.tusz)
	for q = -1, 1, 2 do h:box(-.3, q * .56, .9, .3, .26, .5, a) h:box(.36, q * .56, .42, .5, .08, .44, PAL.papier) h:box(.46, q * .59, .42, .24, .08, .3, PAL.tusz) h:box(.36, q * .6, .7, .6, .12, .2, b) end -- zblazowane powieki
	h:box(0, 0, 1.05, .7, .7, .3, b) h:box(-.1, 0, 1.3, .4, .4, .2, b) -- grzywka
	h:box(.62, 0, -.1, .16, 1.16, 1, PAL.czer) h:box(.1, 0, .3, 1.1, 1.16, .12, PAL.czer) h:box(.62, -.6, .2, .24, .08, .24, PAL.zloto)
	-- dzwonek
	o:box(3.5 + kiw, 0, 4.3 + bu, 1, .94, .2, PAL.czer) o:box(3.96 + kiw, 0, 3.86 + bu, .4, .4, .44, PAL.zloto) o:box(3.96 + kiw, 0, 3.76 + bu, .18, .18, .14, PAL.zlotoc)
	-- uprząż do wozu
	for q = -1, 1, 2 do o:box(-1.4, q * 1.02, 2.7 + bu, 3.4, .1, .18, PAL.skoraj) end
	return R.duszek(o, { prog = .45 })
end
local WIE = {}
function W.wielblad(rot, f) local k = `{rot} {f}` WIE[k] = WIE[k] or wielblad(rot, f) return WIE[k] end

-- ---------- pustynia dookoła bazy i w czasie jazdy (Tlo.luau) ----------
local function wal(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end
local function mo(rot, f) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = .4 }) end end
local function glazy(o, l) for _, q in l do local k = q[5] or 1 for i = 0, q[4] - 1 do o:box(q[1] + (i * 5 % 3 - 1) * .14 * k, q[2], q[3] + i * .8 * k, (2.7 - i * 1.5 / q[4]) * k, (2.2 - i * 1.2 / q[4]) * k, .84 * k, ({ PAL.kskalac, PAL.kskala, PAL.kskalaj })[i % 3 + 1]) end end end
local function palma(o, x, y, h, q)
	for i = 0, h do o:box(x + i * .13 * q, y, i * .75, .66 - i * .02, .66 - i * .02, .8, i % 2 == 0 and PAL.wieko or PAL.ppien) end
	local X, z = x + h * .13 * q, h * .75 + .7
	for n = 0, 7 do local w = o:at(X, y, z, n * 45 + 14) for i, p in { { .8, .1 }, { 1.7, .1 }, { 2.5, -.3 }, { 3.1, -.95 } } do w:box(p[1], 0, p[2], 1, 1 - i * .16, .26, (n + i) % 2 == 0 and PAL.ppalma or PAL.ppalmac) end end
	o:box(X, y, z, .9, .9, .4, PAL.ppalma) o:box(X + .3, y - .3, z - .4, .45, .45, .45, PAL.wieko) o:box(X - .4, y - .1, z - .4, .45, .45, .45, PAL.wieko)
end
local function kaktus(o, x, y, h, k) o:box(x, y, 0, .95 * k, .95 * k, h, PAL.ppalmac) o:box(x, y, h, .6 * k, .6 * k, .25, PAL.ppalma) for q = -1, 1, 2 do o:box(x + q * .85 * k, y, h * (.45 + q * .08), .9 * k, .55 * k, .5, PAL.ppalmac) o:box(x + q * 1.2 * k, y, h * (.45 + q * .08), .52 * k, .52 * k, 1.3 * k, PAL.ppalma) end o:box(x, y - .1, h + .2, .4, .4, .24, PAL.roz) end
W.OTOCZ = { drz = 4, nis = 3, barwa = PAL.kpiasekc,
	rz = {
		mo(0, function(o) glazy(o, { { 0, 0, 0, 7, 1.5 }, { 2.6, .4, 0, 4, 1 }, { -2.2, -.4, 0, 3, .9 } }) end),
		mo(0, function(o) palma(o, -.8, 0, 8, -1) palma(o, 1, .6, 6, 1) glazy(o, { { .3, -1, 0, 1, .7 } }) end),
		mo(0, function(o) glazy(o, { { -1.8, 0, 0, 8, 1.1 }, { 1.8, 0, 0, 8, 1.1 } }) o:box(0, 0, 6.6, 5, 1.7, 1, PAL.kskala) o:box(.2, 0, 7.6, 3.4, 1.4, .7, PAL.kskalaj) end),
		mo(0, function(o) kaktus(o, 0, 0, 5, 1.3) glazy(o, { { 1.8, -.4, 0, 2, .7 } }) end),
		-- wrak wozu: koło i żebra plandeki
		mo(20, function(o) o:box(0, 0, .5, 4.6, 2, .5, PAL.wieko) for i = -1, 1 do o:box(i * 1.7, -.95, .8, .22, .22, 2 + i * .3, PAL.pkosc) o:box(i * 1.7, .95, .8, .22, .22, 2.2, PAL.pkosc) o:box(i * 1.7, 0, 2.9, .22, 2, .22, PAL.pkosc) end for i = 0, 7 do o:at(-2.2, -1.5, .9, 0, 1, 14, i * 45):box(0, 0, .62, .72, .24, .22, PAL.pien) end end),
		mo(0, function(o) glazy(o, { { 0, 0, 0, 2, .9 }, { 1.4, .3, 0, 1, .7 } }) end),
		mo(0, function(o) kaktus(o, 0, 0, 1.8, .8) end),
		mo(0, function(o) o:box(0, 0, 0, 1.6, 1.2, 1, PAL.pkosc) o:box(0, -.62, .4, .3, .06, .3, PAL.tusz) o:box(.5, -.62, .4, .3, .06, .3, PAL.tusz) for q = -1, 1, 2 do o:box(q * 1.1, 0, .8, .9, .3, .3, PAL.pkosc) o:box(q * 1.5, 0, .8, .3, .3, .9, PAL.pkosc) end end),
	},
	-- przed bazą: dwa słupy z chorągwiami i lampionami, między nimi widać ogień
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 4.4, PAL.tusz) o:box(0, 1.4, 0, 2, .2, .9, PAL.zloto) o:box(0, 1.35, 0, 1, .2, 1.6, PAL.blyskj)
		for q = -1, 1, 2 do
			o:box(q * 3.7, 0, 0, 1.6, 1.4, .7, PAL.kskala) o:box(q * 3.7, 0, .7, .7, .7, 5.6, PAL.wieko) o:box(q * 3.7, 0, 6.3, 1, 1, .5, PAL.zloto) o:box(q * 3.7, -.9, 3.6, .9, .8, 1, PAL.swiatlo) o:box(q * 3.7, -.9, 4.6, 1.2, 1, .24, PAL.zlotoc)
			for i = 0, 4 do o:box(q * (4.5 + i * .5), 0, 5.4 - i % 2 * .14, .5, .16, 1.5 - i * .2, i % 2 == 0 and PAL.ppurpura or PAL.krem) end glazy(o, { { q * 6.6, .8, 0, 5, 1.2 } })
		end
		for i = -3, 3 do o:box(i * 1.05, 0, 5.2 + i * i * .1, 1.06, .16, .22, PAL.zlotoc) o:box(i * 1.05, 0, 4.5 + i * i * .1, .7, .12, .7, ({ PAL.pturkus, PAL.ppurpura, PAL.zloto })[i % 3 + 1]) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.pnoc, PAL.pindygo, PAL.ppurpuraj, PAL.kskalaj }, sl = PAL.blyskj, dal = PAL.ppurpura, sr = PAL.kskalac, tr = PAL.kpiasek, trc = PAL.kpiasekd, sc = PAL.kdroga, scc = PAL.kkolej, py = { PAL.krem, PAL.zloto },
}
return W
