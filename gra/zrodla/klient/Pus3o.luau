--!native
--!optimize 2
-- THUNDER CANYON: to, co stoi dookoła planszy i mija kotka w czasie jazdy karawaną, niebo oraz brama krainy. Czyta to Tlo.luau (pole OTOCZ).
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local INK, PAP = PAL.tusz, PAL.papier
local SK, SKC, SKJ, FI, FIJ, KR, DR, DRC, DRJ = PAL.p3skala, PAL.p3skalac, PAL.p3skalaj, PAL.p3fio, PAL.p3fioj, PAL.p3krem, PAL.p3drew, PAL.p3drewc, PAL.p3drewj
local sin, cos, pi, floor = math.sin, math.cos, math.pi, math.floor
local function mo(rot, f) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = .4 }) end end
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, q[1] * r, q[2] * r, h, k) end end
-- skała z poziomych pasków: lista { wysokość, szerokość }
local PAS = { SKC, SK, FI, SK, KR, SKJ, SK, FI, SKJ, SK }
local function skala(o, x, y, z, l, n) for i, q in l do local k = PAS[(i + (n or 0) - 1) % #PAS + 1] local d = (i * 5 % 3 - 1) * .1 o:box(x + d, y, z, q[2], q[2] * .72, q[1], k) o:box(x + d, y, z, q[2] * .7, q[2] * .92, q[1], k) z += q[1] end return z end
local function sosna(o, x, y, h, q) -- uschnięte, powykręcane drzewo
	for i = 0, h do o:box(x + sin(i * .8) * .3 * q, y, i * .7, .7 - i * .05, .66 - i * .05, .8, i % 3 == 1 and DR or DRC) end
	for i, p in { { 1.1, 2.2, 1 }, { -1.3, 3, -1 }, { .8, 4.2, 1 } } do if p[2] < h * .7 then for j = 0, 2 do o:box(x + p[3] * (.5 + j * .55), y, p[2] + j * .32, .66, .32, .32, DRC) end o:box(x + p[3] * 2, y, p[2] + 1, .24, .24, .8, DRC) end end
end
local function krzak(o, x, y, k) for i = 0, 6 do local a = i * .9 o:at(x + cos(a) * .4 * k, y + sin(a) * .3 * k, 0, 0, 1, sin(a) * 30, cos(a) * 34):box(0, 0, 0, .16, .16, (1.3 + i % 3 * .3) * k, i % 2 == 0 and PAL.p3sc or PAL.p3scc) end end
local function kaktus(o, x, y, h) o:box(x, y, 0, 1, .9, h, PAL.p3kakc) o:box(x, y, .2, .7, 1.1, h, PAL.p3kak) for q = -1, 1, 2 do local z = h * (.42 + q * .08) o:box(x + q * .9, y, z, 1, .6, .55, PAL.p3kakc) o:box(x + q * 1.3, y, z, .56, .56, 1.5, PAL.p3kak) end o:box(x, y, h, .5, .5, .24, PAL.roz) end
local O = { drz = 4, nis = 3, barwa = SKC,
	rz = {
		-- smukła iglica w paski
		mo(8, function(o) skala(o, 0, 0, 0, { { 1.2, 4.4 }, { 1.1, 3.6 }, { .7, 3.8 }, { 1.4, 3 }, { .5, 3.2 }, { 1.4, 2.6 }, { 1, 2.8 }, { .6, 2.3 }, { .9, 1.8 } }) skala(o, 2.7, -.4, 0, { { 1, 2.4 }, { .8, 1.9 }, { .5, 2 } }, 2) end),
		-- skalny łuk, przez który widać niebo
		mo(0, function(o) skala(o, -2.6, 0, 0, { { 1.4, 2.8 }, { 1.2, 2.3 }, { .6, 2.5 }, { 1.4, 2 }, { .5, 2.2 } }) skala(o, 2.6, .1, 0, { { 1.2, 3 }, { 1.4, 2.4 }, { .5, 2.6 }, { 1.4, 2.1 }, { .6, 2.3 } }) for i, q in { { 1.1, 7.6, SK }, { .5, 8, FI }, { .9, 7, SKJ }, { .5, 4.6, KR }, { .5, 3, SK } } do local z = ({ 5, 6.1, 6.6, 7.5, 8 })[i] o:box(0, 0, z, q[2], 1.9, q[1], q[3]) end o:box(-1.2, 0, 4.6, 1, 1.5, .5, SK) o:box(1.2, 0, 4.6, 1, 1.5, .5, SK) end),
		-- grzyb skalny z gniazdem na czubku
		mo(0, function(o) local z = skala(o, 0, 0, 0, { { 1, 3.2 }, { 1.2, 2.2 }, { .5, 2.4 }, { 1.4, 1.7 } }) o:box(0, 0, z, 5.4, 3.6, .8, FI) o:box(0, 0, z, 4, 4.6, .8, FI) o:box(0, 0, z + .8, 6, 4, .9, SK) o:box(0, 0, z + .8, 4.4, 5, .9, SK) o:box(0, 0, z + 1.7, 4.6, 3.2, .5, SKJ) for i = 0, 7 do local a = i * pi / 4 o:at(cos(a) * 1, sin(a) * .8, z + 2.2, i * 45 + 90):box(0, 0, 0, 1.2, .3, .4, i % 2 == 0 and DR or DRJ) end kr(o, -.2, 0, z + 2.3, .8, .7, PAL.p3jajo) end),
		-- uschnięte drzewo z afiszem WANTED
		mo(0, function(o) sosna(o, 0, 0, 8, 1) o:box(.1, -.42, 1.6, 1.1, .1, 1.5, PAL.p3afisz) o:box(.1, -.5, 2.7, .7, .06, .2, INK) o:box(.1, -.5, 1.95, .5, .06, .5, SKC) o:box(-.1, -.5, 2.4, .14, .06, .16, SKC) o:box(.3, -.5, 2.4, .14, .06, .16, SKC) krzak(o, 1.6, -.4, .8) end),
		-- totem: trzy zdziwione koty jeden na drugim, u góry skrzydła
		mo(0, function(o) for i = 0, 2 do local z, a = i * 1.9, ({ PAL.czer, PAL.pturkus, PAL.zlotoc })[i + 1] o:box(0, 0, z, 1.7, 1.5, 1.8, DR) o:box(0, -.76, z + .3, 1.3, .1, .4, a) for q = -1, 1, 2 do o:box(q * .4, -.8, z + .95, .5, .1, .5, PAP) o:box(q * .4, -.88, z + 1.02, .22, .06, .34, INK) o:box(q * .66, 0, z + 1.8, .4, .8, .3, a) end end for q = -1, 1, 2 do for i = 0, 3 do o:box(q * (1.2 + i * .6), 0, 4.4 + i * .16, .62, .3, 1.2 - i * .16, ({ PAL.czer, KR, PAL.pturkus, KR })[i + 1]) end end o:box(0, 0, 0, 2.4, 2, .4, SKC) end),
		-- wagonik, który nie zdążył wyhamować
		mo(16, function(o) o:box(0, .2, 0, 5.6, .24, .2, PAL.p3kopj) o:box(0, -.8, 0, 5.6, .24, .2, PAL.p3kopj) for i = -2, 2 do o:box(i * 1.1, -.3, 0, .4, 1.7, .14, DRC) end local w = o:at(.2, -.3, .3, 0, 1, 0, -14) for a = -1, 1, 2 do w:box(a * .8, -.7, 0, .7, .2, .7, INK) end w:box(0, 0, .5, 2.6, 1.6, 1.3, PAL.stal) w:box(0, 0, 1.7, 2.9, 1.8, .24, PAL.p3kopj) for i = 0, 3 do w:box(-.8 + i * .5, 0, 1.9, .8, 1, .3 + i % 2 * .3, i % 2 == 0 and PAL.zloto or PAL.p3ruda) end end),
		mo(0, function(o) kaktus(o, 0, 0, 3.4) o:box(0, 0, 3.4, 1.9, 1.4, .16, DR) o:box(0, 0, 3.5, 1, .9, .6, DR) o:box(0, 0, 3.5, 1.06, .96, .18, PAL.czer) end),
		mo(0, function(o) skala(o, 0, 0, 0, { { .6, 2.8 }, { .5, 2.2 }, { .3, 1.7 } }) krzak(o, 1.9, -.2, .7) end),
		mo(0, function(o) krzak(o, 0, 0, 1.2) krzak(o, 1.2, .2, .8) end),
		mo(-12, function(o) o:box(0, 0, 0, 1.6, 1.2, 1, PAL.pkosc) for q = -1, 1, 2 do o:box(q * .4, -.62, .4, .3, .06, .3, INK) o:box(q * 1.1, 0, .8, .9, .3, .3, PAP) o:box(q * 1.5, 0, .8, .3, .3, .9, PAP) end o:box(0, -.7, 0, .8, .5, .5, PAL.pkosc) end),
	},
	-- brama: wejście do kopalni pod skrzydłami z desek, a na belce gniazdo z jajkiem
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, INK) o:box(0, 1.4, 0, 2.2, .2, 1.1, PAL.p3mgla) o:box(0, 1.35, 0, 1.2, .2, 1.8, PAL.p3mglaj)
		for q = -1, 1, 2 do
			skala(o, q * 4.4, .4, 0, { { 1.2, 2.7 }, { 1, 2.3 }, { .5, 2.5 }, { 1.3, 2 }, { .5, 2.2 }, { 1.2, 1.7 } }, q + 1) o:box(q * 3, -.3, 0, .8, .8, 5.6, DR) o:box(q * 3, -.3, 0, 1.1, 1.1, .5, DRC) o:at(q * 2.4, -.3, 4.2, 0, 1, 0, q * -40):box(0, 0, 0, .4, .5, 1.7, DRC)
			o:box(q * 3, -1, 3.2, .8, .7, .9, PAL.swiatlo) o:box(q * 3, -1, 4.1, 1.1, 1, .26, PAL.latarnia)
			for i = 0, 4 do o:at(q * (2 + i * .95), -.2, 6.5 + i * .3, 0, 1, 0, q * (16 + i * 9)):box(0, 0, 0, .8, .4, 2.6 - i * .3, ({ FI, PAL.p3pioj, KR, FI, PAL.p3pioj })[i + 1]) end
		end
		o:box(0, -.3, 5.6, 7.2, .9, .9, DR) o:box(0, -.3, 5.5, 7.5, 1.1, .24, DRC)
		for i = 0, 7 do local a = i * pi / 4 o:at(cos(a) * 1, sin(a) * .7 - .3, 6.5, i * 45 + 90):box(0, 0, 0, 1.2, .34, .5, i % 2 == 0 and DR or DRJ) end kr(o, 0, -.3, 6.6, 1.2, .8, PAL.p3jajo) kr(o, 0, -.3, 7.4, .8, .4, PAP)
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.p3burza, PAL.p3fio, PAL.p3burzaj, PAL.p3fioj }, sl = PAL.p3gromj, dal = FI, sr = SKC, tr = PAL.p3pias, trc = PAL.p3piasc, sc = PAL.p3sc, scc = PAL.p3scc, py = { PAL.p3krem, PAL.p3prad },
}
return O
