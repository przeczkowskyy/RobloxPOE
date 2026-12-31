--!native
--!optimize 2
-- Wspólne haki poziomów 1 i 2 pustyni 4: znaki na ziemi od potworów krainy i szklany pył w powietrzu. Robi to samo, co haki Pus4.luau, tylko bez luster ze stałej planszy.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local W = {}
local sin, cos, max, floor, sqrt = math.sin, math.cos, math.max, math.floor, math.sqrt
local G, Be, kot = nil, nil, nil
function W.start(N) G, Be, kot = N.G, N.Be, N.kot end
local cSZ, cPA, cZL = nil, nil, nil
-- pasek od punktu (x, y) w stronę (a, b)
function W.pasek(ekran, x, y, a, b, od, za, sz, f, k, j) local X, Y = ekran(x, y) a, b = a * .7071, b * .7071 O.pasmo(X, Y, a + b, a - b, od, za, sz, f, k, j) end
function W.podloga(ekran)
	if not G then return end
	if not cSZ then cSZ, cPA, cZL = O.c(PAL.p4szk), O.c(PAL.papier), O.c(PAL.p4zlb) end
	for _, w in G.wrogowie do if w.hp > 0 and (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 < 900 then
		if w.typ == "p4piach" and w.stan == "p4kupka" then local X, Y = ekran(w.x, w.y) O.krag(X, Y, 1.7, floor(w.t * 5) % 2 * .8, cZL)
		elseif w.typ == "p4skarab" and w.stan == "p4pali" then
			local s = nil for _, p in Be.strefy do if p.kto == w then s = p end end
			if s then local a, b = s.x - w.x, s.y - w.y local d = max(.1, sqrt(a * a + b * b)) W.pasek(ekran, w.x, w.y, a / d, b / d, .8, d, .22, 1, cSZ, cPA) end
		end
	end end
end
-- Gospodarz kasuje pociski i koła przed czasem, a do gości lecą tylko nowe (Razem.luau). Gość poznaje koniec ataku po stanie bossa.
-- kiedy[rodzaj] = { stan = true … } albo funkcja (stan, poprzedni, p); gasi = stany, które przerywają wszystko, co boss już zapowiedział
function W.uGoscia(G_, Be_, w, kiedy, gasi)
	if not w or not G_.gosc or not G_.gosc() then return end
	local st, nowy = w.stan, false
	if st ~= w.goT then w.goB, w.goT, nowy = w.goT, st, true end
	for i = #Be_.poc, 1, -1 do local p = Be_.poc[i] local k = kiedy[p.typ]
		if k and (type(k) == "table" and k[st] or type(k) == "function" and k(st, w.goB, p)) then table.remove(Be_.poc, i) end
	end
	if nowy and gasi[st] then for _, l in { Be_.strefy, Be_.prom } do for i = #l, 1, -1 do if l[i].kto == w and l[i].t > .15 then table.remove(l, i) end end end end
end
-- drobinki w powietrzu; nazwa i dwie barwy podaje poziom
local function drobina(f, a, b) local o = R.model(45, 1) local q, k = ({ .8, 1.4, 2.2, 1.4 })[f % 4 + 1], f > 3 and b or a o:m(0, 0, 0, .7, .7, q * 1.6, k) o:m(0, 0, q * .8 - .35, q * 1.5, .7, .7, k) return R.duszek(o, { prog = .95 }) end
function W.pyl(dodaj, duszek, czas, nazwa, a, b)
	if not kot then return end
	local a0, b0 = floor(kot.x / 8 + .5), floor(kot.y / 8 + .5)
	for i = a0 - 1, a0 + 1 do for j = b0 - 1, b0 + 1 do
		local h = (i * 53 + j * 97) % 19
		local t = czas * (.18 + h * .01) + h local f = floor(czas * 4 + h) % 8
		if f < 4 then f += h % 2 * 4 dodaj(duszek(nazwa .. f, drobina, f, a, b), { x = i * 8 + sin(t) * 2.4 + h % 5 - 2, y = j * 8 + cos(t * .7) * 2.4 + h % 3 }, 1.2 + (t * 1.3) % 3) end
	end end
end
return W
