--!native
--!optimize 2
-- MIRAGE OASIS: krajobraz w scence podróży i brama oazy. Zapis jak w Tlo.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local cos, sin, pi = math.cos, math.sin, math.pi
local function mo(rot, f, prog) return function() local o = R.model(rot, 1) f(o) return R.duszek(o, { prog = prog or .4 }) end end
local function wal(o, x, y, z, w, h, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:box(x, y, z, w * q[1], w * q[2], h, k) end end
local function palma(o, x, y, h, krz, a)
	local dx = 0
	for i = 0, 5 do dx = krz * (i / 5) ^ 2 o:box(x + dx, y, i * h / 6, .7 - i * .05, .7 - i * .05, h / 6 + .05, i % 2 == 0 and PAL.pien or PAL.skoraj) end
	for i = 0, 7 do local s = o:at(x + krz, y, h, i * 45 + (a or 0), 1, 0) local k = i % 2 == 0 and PAL.ppalma or PAL.drzewo2 s:box(0, -.9, .1, .8, 1.8, .24, k) local t = s:at(0, -1.7, .16, 0, 1, 38) t:box(0, -.8, 0, .7, 1.7, .22, k) t:box(0, -1.8, 0, .4, .6, .2, k) end
	wal(o, x + krz, y, h + .1, .9, .4, PAL.ppalma) for i = 0, 2 do o:box(x + krz + cos(i * 2.1) * .5, y + sin(i * 2.1) * .5, h - .5, .56, .56, .56, PAL.buryp) end
end
local function namiot(o, a, b, w) for i = 0, 7 do local q = i * pi / 4 o:box(cos(q) * w * .36, sin(q) * w * .36, 0, w * .32, w * .32, 1.9, i % 2 == 0 and a or b) end for i = 0, 5 do wal(o, 0, 0, 1.9 + i * .42, w * (1.1 - i * .19), .44, i % 2 == 0 and a or b) end o:box(0, 0, 4.4, .22, .22, .9, PAL.zloto) o:box(.4, 0, 4.8, .8, .1, .5, PAL.czer) o:box(0, -w * .5, 0, 1, .2, 1.6, PAL.tusz) end
local function pawilon(o) wal(o, 0, 0, 0, 5, .4, PAL.p2plytc) for i = 0, 5 do local q = i * pi / 3 o:box(cos(q) * 1.9, sin(q) * 1.9, .4, .4, .4, 3, PAL.p2plyt) end wal(o, 0, 0, 3.4, 5, .4, PAL.papier) wal(o, 0, 0, 3.8, 4.2, .8, PAL.p2kaf) wal(o, 0, 0, 4.6, 3.2, .7, PAL.p2woda) wal(o, 0, 0, 5.3, 1.8, .6, PAL.p2kaf) o:box(0, 0, 5.9, .3, .3, .9, PAL.zloto) end
local function trzcina(o, x, y, h) o:box(x, y, 0, .16, .16, h, PAL.ppalma) o:box(x, y, h * .7, .34, .34, h * .3, PAL.skora) end
local RZ = {
	mo(0, function(o) palma(o, 0, 0, 6.2, .9, 10) end), mo(0, function(o) palma(o, -.6, .3, 5.2, -.9, 0) palma(o, .9, -.3, 3.8, .7, 20) end),
	mo(20, function(o) namiot(o, PAL.czer, PAL.papier, 3.6) end), mo(20, function(o) namiot(o, PAL.pindygo, PAL.ppiasekj, 3.2) end), mo(45, pawilon),
	-- fontanna z kafelków
	mo(0, function(o) wal(o, 0, 0, 0, 4.4, .8, PAL.p2plyt) wal(o, 0, 0, .3, 4.5, .24, PAL.p2kaf) wal(o, 0, 0, .8, 3.7, .1, PAL.p2woda) wal(o, 0, 0, .8, .8, 1.4, PAL.p2plyt) wal(o, 0, 0, 2.2, 2.2, .4, PAL.p2kaf) wal(o, 0, 0, 2.6, 1.8, .1, PAL.p2wodaj) o:box(0, 0, 2.6, .34, .34, 1.5, PAL.papier) for i = 0, 3 do local q = i * pi / 2 o:box(cos(q) * .9, sin(q) * .9, 1.4, .2, .2, 1.2, PAL.p2wodaj) end end),
	-- wielbłąd odpoczywa pod palmą
	mo(35, function(o) palma(o, 1.6, 1, 5, .4, 0) o:box(-.6, 0, .2, 2.4, 1.4, 1.2, PAL.p2wiel) wal(o, -.6, 0, 1.4, 1.2, .7, PAL.p2wielc) o:box(-2, 0, 1, .5, .5, 1.7, PAL.p2wiel) o:box(-2.4, 0, 2.4, 1.1, .6, .6, PAL.p2wiel) o:box(-3.1, 0, 2.3, .7, .7, .7, PAL.p2gum) end),
	-- nisko: trzciny, lotosy, poduszki, kokosy
	mo(0, function(o) for i, q in { { -.8, .2, 2.2 }, { -.2, -.4, 2.9 }, { .5, .3, 2.4 }, { 1, -.3, 1.8 } } do trzcina(o, q[1], q[2], q[3]) end wal(o, 0, 0, 0, 2.6, .2, PAL.p2traw) end),
	mo(0, function(o) wal(o, 0, 0, 0, 3.8, .12, PAL.p2woda) wal(o, -.6, 0, .1, 1.5, .12, PAL.ppalma) wal(o, .8, -.5, .1, 1, .12, PAL.drzewo2) wal(o, -.6, 0, .22, .9, .4, PAL.p2lotos) o:box(-.6, 0, .6, .3, .3, .3, PAL.zloto) end),
	mo(30, function(o) o:box(0, 0, 0, 3.4, 2.4, .12, PAL.ppurpura) o:box(0, 0, .12, 2.6, 1.6, .06, PAL.zloto) wal(o, -.7, .2, .16, 1.1, .5, PAL.czer) wal(o, .6, -.2, .16, 1.1, .5, PAL.pindygoj) wal(o, .1, .5, .16, .7, .8, PAL.pterak) end),
}
return {
	drz = 7, nis = 3, barwa = PAL.p2trawc, rz = RZ,
	brama = function()
		-- dwa białe słupy z kafelkami, łuk z lampionami i dwie palmy pochylone do środka
		local o = R.model(45, 1)
		o:box(0, 1.6, 0, 6.2, .3, 5.6, PAL.tusz)
		for q = -1, 1, 2 do
			palma(o, q * 6, .4, 5.4, -q * .8, q * 12)
			wal(o, q * 3.6, 0, 0, 2, .7, PAL.p2kaf) wal(o, q * 3.6, 0, .7, 1.4, 4.9, PAL.p2plyt) wal(o, q * 3.6, 0, 2.2, 1.6, .5, PAL.p2kaf) wal(o, q * 3.6, 0, 5.3, 2, .4, PAL.zloto) wal(o, q * 3.6, 0, 5.7, 1.7, .8, PAL.p2woda) wal(o, q * 3.6, 0, 6.5, .9, .5, PAL.p2kaf) o:box(q * 3.6, 0, 7, .24, .24, .7, PAL.zloto)
			o:at(q * 1.8, 0, 4.6, 0, 1, 0, q * -42):box(0, 0, 0, .8, .9, 1.6, PAL.p2plyt) wal(o, q * 5, -1.4, 0, 2.2, .14, PAL.p2woda) wal(o, q * 5, -1.4, .14, .8, .4, PAL.p2lotos)
		end
		o:box(0, 0, 5.3, 6.2, 1.1, .9, PAL.p2plyt) for i = -4, 4 do o:box(i * .66, -.6, 5.45, .5, .1, .56, i % 2 == 0 and PAL.p2kaf or PAL.pindygo) end wal(o, 0, 0, 6.2, 2.6, .8, PAL.p2kaf) wal(o, 0, 0, 7, 1.5, .6, PAL.p2woda) o:box(0, 0, 7.6, .26, .26, .8, PAL.zloto)
		for i = -1, 1 do o:box(i * 1.5, -.5, 4.5 - i % 2 * .3, .1, .1, .9, PAL.tusz) wal(o, i * 1.5, -.5, 3.7 - i % 2 * .3, .8, .8, ({ PAL.czer, PAL.ppiasekj, PAL.pindygoj })[i + 2]) end
		return R.duszek(o, { prog = .4 })
	end,
	niebo = { PAL.p2dym, PAL.p2lotos, PAL.p2flamj, PAL.p2pias }, sl = PAL.papier, dal = PAL.p2piasc, sr = PAL.p2trawc, tr = PAL.p2traw, trc = PAL.p2trawc, sc = PAL.p2pias, scc = PAL.p2piasc, py = { PAL.papier, PAL.p2pias },
}
