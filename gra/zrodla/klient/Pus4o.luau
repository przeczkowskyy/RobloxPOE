--!native
--!optimize 2
-- CITY OF GLASS: krajobraz w scence podróży i brama miasta. Zapis jak w Tlo.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local cos, sin, pi = math.cos, math.sin, math.pi
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4 }) end end
local function wal(o, x, y, z, w, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, w * q[1], w * q[2], h, k) end end
local function szpic(o, x, y, z) o:box(x, y, z, .4, .4, .3, PAL.p4mosj) o:box(x, y, z + .3, .16, .16, .5, PAL.zloto) o:box(x, y, z + .7, .7, .16, .2, PAL.zloto) for q = -1, 1, 2 do o:box(x + q * .28, y, z + .84, .18, .18, .4, PAL.zloto) end end
local function kopula(o, x, y, z, w, a, b) wal(o, x, y, z, w * 1.05, .26, PAL.p4mosj) wal(o, x, y, z + .26, w, w * .2, a) wal(o, x, y, z + .26 + w * .2, w * .9, w * .16, b) wal(o, x, y, z + .26 + w * .36, w * .66, w * .13, a) wal(o, x, y, z + .26 + w * .49, w * .36, w * .1, b) szpic(o, x, y, z + .26 + w * .59) end
local function okno(o, x, y, z, k) o:box(x, y, z, .7, .1, 1.1, k or PAL.p4zlb) o:box(x, y, z + 1.1, .4, .1, .24, k or PAL.p4zlb) end
local function drzewo(o, x, y, h, a, b) o:box(x, y, 0, .7, .7, h * .55, PAL.p4szkc) wal(o, x, y, h * .45, h * .6, h * .16, a) wal(o, x, y, h * .6, h * .46, h * .16, b) wal(o, x, y, h * .76, h * .28, h * .14, a) o:box(x, y, h * .9, .6, .6, .6, PAL.p4blask) for i = 0, 3 do local q = i * pi / 2 + .6 o:box(x + cos(q) * h * .24, y + sin(q) * h * .24, h * .62, .5, .5, .5, PAL.p4blask) end end
local function iglica(o, x, y, h, k, bok) local b = o:at(x, y, 0, 20, 1, 0, bok) b:box(0, 0, 0, .9, .9, h, k) b:box(0, 0, h, .55, .55, h * .3, PAL.p4szkj) end
local function zaspa(o, x, y, w) wal(o, x, y, 0, w, .4, PAL.p4wydc) wal(o, x - .1, y + .1, .4, w * .6, .3, PAL.p4wyd) end
local function dom(o, x, y, w, h) o:box(x, y, 0, w, w, h, PAL.p4mur) o:box(x, y, h * .45, w + .1, w + .1, .2, PAL.p4gra) o:box(x, y, h, w + .3, w + .3, .3, PAL.p4murc) for a = -1, 1 do for b = -1, 1, 2 do o:box(x + a * w * .4, y + b * w * .45, h + .3, .45, .35, .4, PAL.p4murj) end end okno(o, x - w * .22, y - w / 2 - .03, .9) okno(o, x + w * .24, y - w / 2 - .03, h - 1.7, PAL.p4blask) end
local RZ = {
	-- kopuła do połowy w piasku
	mo(45, function(o) wal(o, 0, 0, 0, 5.6, 1.7, PAL.p4mur) for q = -1, 1 do okno(o, q * 1.2, -2.3 - (q == 0 and .5 or 0), .4) end kopula(o, 0, 0, 1.7, 5.4, PAL.p4kop, PAL.p4kopj) zaspa(o, -2, -2.4, 3) end),
	-- minaret
	mo(45, function(o) wal(o, 0, 0, 0, 2.6, 1, PAL.p4murc) wal(o, 0, 0, 1, 1.9, 4.4, PAL.p4mur) wal(o, 0, 0, 2.6, 2.1, .3, PAL.p4gra) wal(o, 0, 0, 5.4, 2.8, .4, PAL.p4murj) wal(o, 0, 0, 5.8, 1.6, 1.1, PAL.p4zlb) kopula(o, 0, 0, 6.8, 2.2, PAL.p4fio, PAL.p4fioj) zaspa(o, 1.4, -1.4, 2.4) end),
	mo(0, function(o) drzewo(o, 0, 0, 5.6, PAL.p4szk, PAL.p4szkj) end), mo(0, function(o) drzewo(o, 0, 0, 4.6, PAL.p4fioj, PAL.p4szkj) end),
	-- domy z tarasami
	mo(45, function(o) dom(o, -1.2, .6, 3, 4.2) dom(o, 1.8, -.4, 2.4, 2.8) kopula(o, -1.2, .6, 4.5, 2.4, PAL.p4gra, PAL.p4graj) zaspa(o, .2, -2.2, 2.6) end),
	-- klepsydra na stojaku
	mo(45, function(o) for _, z in { 0, 4.6 } do wal(o, 0, 0, z, 3.4, .5, PAL.p4mosc) end for q = -1, 1, 2 do for p = -1, 1, 2 do o:box(q * 1.1, p * 1.1, .5, .3, .3, 4.1, PAL.p4mos) end end wal(o, 0, 0, .5, 2.2, 1.2, PAL.zloto) wal(o, 0, 0, 1.7, 1.2, .5, PAL.p4szk) wal(o, 0, 0, 2.2, .6, .8, PAL.p4szkj) wal(o, 0, 0, 3, 1.4, .5, PAL.p4szkj) wal(o, 0, 0, 3.5, 2.2, 1.1, PAL.p4szkj) end),
	-- szklane iglice
	mo(0, function(o) zaspa(o, 0, 0, 3.4) iglica(o, 0, 0, 3.2, PAL.p4szk, 0) iglica(o, -.9, .3, 2, PAL.p4fioj, -16) iglica(o, .9, -.3, 1.6, PAL.p4szk, 18) end),
	-- latarnia i dzban
	mo(45, function(o) o:box(0, 0, 0, 1, 1, .4, PAL.p4mosc) o:box(0, 0, .4, .3, .3, 3, PAL.p4mosc) o:box(0, 0, 3.4, 1, 1, 1.1, PAL.p4blask) o:box(0, 0, 4.5, 1.3, 1.3, .3, PAL.p4mos) o:box(0, 0, 4.8, .5, .5, .4, PAL.zloto) wal(o, 1.9, -.6, 0, 1.5, 1.1, PAL.p4kop) wal(o, 1.9, -.6, 1.1, .9, .4, PAL.p4mosj) end),
	-- nisko: gruz z szybkami, zaspa, małe szkło
	mo(45, function(o) o:box(0, 0, 0, 3, 2.2, 1, PAL.p4murc) o:box(-.5, .2, 1, 1.8, 1.5, .7, PAL.p4mur) o:box(1.7, -.7, 0, 1.2, 1.1, .7, PAL.p4mur) o:box(.9, -.9, 1, .5, .4, .5, PAL.p4szk) end),
	mo(0, function(o) zaspa(o, 0, 0, 4) iglica(o, .8, -.5, 1, PAL.p4szk, 10) iglica(o, .2, -.8, .7, PAL.p4fioj, -14) end),
}
return {
	drz = 5, nis = 2, barwa = PAL.p4szkj, rz = RZ,
	brama = function()
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, PAL.tusz)
		for q = -1, 1, 2 do
			wal(o, q * 3.9, 0, 0, 2.7, .8, PAL.p4murc) wal(o, q * 3.9, 0, .8, 2, 5.2, PAL.p4mur) wal(o, q * 3.9, 0, 2.6, 2.2, .3, PAL.p4gra) wal(o, q * 3.9, 0, 5.6, 2.8, .4, PAL.p4murj) kopula(o, q * 3.9, 0, 6, 2.5, PAL.p4kop, PAL.p4kopj) okno(o, q * 3.9, -1.06, 1.4) okno(o, q * 3.9, -1.06, 3.8, PAL.p4blask)
			o:at(q * 1.9, 0, 4.5, 0, 1, 0, q * -40):box(0, 0, 0, .9, 1, 1.7, PAL.p4murc) iglica(o, q * 6, -.4, 1.9, q > 0 and PAL.p4szk or PAL.p4fioj, q * 12) zaspa(o, q * 5.6, -1.6, 2.2)
		end
		o:box(0, 0, 5.4, 6.4, 1.2, 1, PAL.p4mur) o:box(0, -.1, 5.4, 6.2, 1.2, .3, PAL.p4gra) o:box(0, -.1, 6.2, 6.2, 1.2, .24, PAL.p4mosj) kopula(o, 0, 0, 6.4, 3, PAL.p4fio, PAL.p4fioj)
		-- zegar nad przejściem
		o:box(0, -.7, 5, 1.7, .2, 1.1, PAL.zloto) o:box(0, -.7, 4.7, 1.1, .2, 1.7, PAL.zloto) o:box(0, -.82, 4.95, 1.2, .1, 1.2, PAL.p4ksi) o:box(0, -.9, 5.5, .12, .06, .5, PAL.tusz) o:box(.18, -.9, 5.5, .4, .06, .12, PAL.tusz)
		for i = -1, 1 do o:box(i * 1.5, -.5, 3.7 + i % 2 * .4, .14, .14, 1.6, PAL.p4mos) o:box(i * 1.5, -.5, 3.1 + i % 2 * .4, .5, .5, .6, PAL.p4blask) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.p4ton, PAL.p4gra, PAL.p4fio, PAL.p4fioj }, sl = PAL.p4ksi, dal = PAL.p4spod, sr = PAL.p4spod, tr = PAL.p4noc, trc = PAL.p4spodc, sc = PAL.p4moz, scc = PAL.p4mozc, py = { PAL.p4szkj, PAL.p4zlb },
}
