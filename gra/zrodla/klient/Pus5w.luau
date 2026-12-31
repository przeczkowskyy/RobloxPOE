--!native
--!optimize 2
-- Wspólne haki poziomów 1 i 2 pustyni 5: prąd obelisków jako błyskawica (tak samo jak w Pus5.luau) i złoty kurz w powietrzu.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local W = {}
local sin, cos, floor = math.sin, math.cos, math.floor
local G, Be, kot = nil, nil, nil
W.uGoscia = require(script.Parent.Pus4w).uGoscia
function W.start(N) G, Be, kot = N.G, N.Be, N.kot end
local cA, cB = nil, nil
-- pasek od punktu (x, y) w stronę (a, b): od..za w klockach, sz = połowa szerokości, f = wypełnienie
function W.pasek(ekran, x, y, a, b, od, za, sz, f, k, j) local X, Y = ekran(x, y) a, b = a * .7071, b * .7071 O.pasmo(X, Y, a + b, a - b, od, za, sz, f, k, j) end
function W.podloga(ekran)
	if not G then return end
	if not cA then cA, cB = O.c(PAL.oslonaj), O.c(PAL.papier) end
	for _, q in Be.prom do if q.dz and q.sz > .54 and q.sz < .56 and q.t > q.uprz then
		local c, s = cos(q.a), sin(q.a) local X, Y = ekran(q.x + c * q.od, q.y + s * q.od) local X2, Y2 = ekran(q.x + c * q.dz, q.y + s * q.dz) local n = floor(G.czas() * 20) + floor(q.a * 10)
		O.grom(X, Y - 12, X2, Y2 - 12, n, cA, 4) O.grom(X, Y - 22, X2, Y2 - 22, n + 7, cB, 2)
	end end
end
local function drobina(f, a, b) local o = R.model(45, 1) local q, k = ({ .8, 1.4, 2.2, 1.4 })[f % 4 + 1], f > 3 and b or a o:m(0, 0, 0, .7, .7, q * 1.6, k) o:m(0, 0, q * .8 - .35, q * 1.5, .7, .7, k) return R.duszek(o, { prog = .95 }) end
function W.pyl(dodaj, duszek, czas, nazwa, a, b)
	if not kot then return end
	local a0, b0 = floor(kot.x / 8 + .5), floor(kot.y / 8 + .5)
	for i = a0 - 1, a0 + 1 do for j = b0 - 1, b0 + 1 do
		local h = (i * 53 + j * 97) % 19 local t = czas * (.18 + h * .01) + h local f = floor(czas * 4 + h) % 8
		if f < 4 then f += h % 2 * 4 dodaj(duszek(nazwa .. f, drobina, f, a, b), { x = i * 8 + sin(t) * 2.4 + h % 5 - 2, y = j * 8 + cos(t * .7) * 2.4 + h % 3 }, 1.2 + (t * 1.3) % 3) end
	end end
end
return W
