--!native
--!optimize 2
-- Wspólne narzędzia dwóch ostatnich krain piekła (Pie4, Pie5): krążki, oczy i płomyki do modeli, stany potworów i szkielet walki bossa.
local PAL = require(script.Parent.Paleta)
local T = {}
local max, min, floor, sin, cos, pi, sqrt = math.max, math.min, math.floor, math.sin, math.cos, math.pi, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
-- ---------- modele (0,1 klocka, przód patrzy na -y) ----------
-- krążek leżący i krążek stojący przodem do widza
function T.kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
function T.tar(o, x, y, z, r, g, k) o:m(x, y, z - r * .25, r, g, r * .5, k) o:m(x, y, z - r * .5, r * .5, g, r, k) o:m(x, y, z - r * .4, r * .8, g, r * .8, k) end
-- kula z krążków
function T.kula(o, x, y, z, r, k, kc) for i, q in { .6, .88, 1, .88, .6 } do T.kr(o, x, y, z + (i - 1) * r * .2, r * q, r * .2 + .1, i < 3 and kc or k) end end
function T.oko(h, x, y, z, w, wys, k, zr) h:m(x, y, z, w, .5, wys, k or PAP) h:m(x, y - .3, z + wys * .12, w * .5, .4, wys * .62, zr or INK) end
function T.plomyk(o, x, y, z, k, f) local e = (f or 0) % 2 T.kr(o, x, y, z, 2.6 * k, 1.4 * k, PAL.i0law) T.kr(o, x + (e - .5) * .3 * k, y, z + 1.2 * k, 2 * k, 1.6 * k, PAL.i0lawj) o:m(x + (.5 - e) * .6 * k, y, z + 2.4 * k, .9 * k, .9 * k, (1.4 + e * .8) * k, PAL.i0iskr) o:m(x, y - .8 * k, z + .8 * k, .9 * k, .8 * k, 1.3 * k, PAL.i0iskr) end
-- gwiazdka przodem do widza
function T.gwiazda(o, x, y, z, r, k, g) g = g or .5 o:m(x, y, z - r * .1, r * 2, g, r * .6, k) o:m(x, y, z - r * .1, r * .8, g, r * 1.2, k) for q = -1, 1, 2 do o:m(x + q * r * .5, y, z - r * .8, r * .55, g, r * .8, k) end end
-- gwiazdki nad głową ogłuszonego
function T.gwiazdki(h, z, r, f, k) for i = 0, 3 do local a = i * pi / 2 + f * .8 h:m(cos(a) * r, sin(a) * r, z + (i % 2) * .6, 1.6, 1.6, 1.6, i % 2 == 0 and (k or PAL.i4zlo) or PAP) end end
-- ---------- stany i czas ----------
function T.stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
function T.odp(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
function T.gl(x) x = math.clamp(x, 0, 1) return x * x * (3 - 2 * x) end
function T.klatka(t, ...) local n = 0 for i, q in { ... } do if t >= q then n = i end end return n end
function T.zgas(G, v) if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end
-- znikają słudzy bossa (typ = tylko ten rodzaj), pyl(v) = co po nich zostaje
function T.kasuj(G, w, typ, pyl) for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and (not typ or v.typ == typ) then T.zgas(G, v) if pyl then pyl(v) end end end end
function T.sprzataj(Be, w, kal) for _, l in { Be.strefy, Be.poc, Be.fale, Be.prom, Be.cia } do for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end end if kal then table.clear(Be.kal) end end
function T.szukaj(G, ...) if G then for _, w in G.wrogowie do for _, t in { ... } do if w.typ == t then return w end end end end return nil end
-- krótki napis przy łapach kotka: zbiera się tu, a rysuje go hak podloga poziomu przez T.napisy
local napy, zeg = {}, nil
function T.nap(t, k, dl) if not zeg then return end for i = #napy, 1, -1 do if napy[i].t == t or zeg.czas() - napy[i].c > napy[i].dl then table.remove(napy, i) end end table.insert(napy, { t = t, k = require(script.Parent.Obraz).c(k or PAL.i4zlo), c = zeg.czas(), dl = dl or 2 }) end
function T.napisy(ekran)
	local O = require(script.Parent.Obraz) local n = 0
	for _, q in napy do local e = zeg.czas() - q.c if e >= 0 and e < q.dl and (e < q.dl - .5 or e % .12 < .07) then local X, Y = ekran(zeg.kot.x, zeg.kot.y) O.napisSr(q.t, floor(X), floor(Y + 16 + n * 14 - min(1, e * 8) * 4), q.k, 2) n += 1 end end
end
function T.baner(t, pod, k) pcall(function() require(script.Parent.Kampania).baner(t, pod, require(script.Parent.Obraz).c(k or PAL.i4zlo)) end) end
-- wolne miejsce w kole r0..r1 od środka areny (w.dx, w.dy)
function T.miejsce(N, w, r0, r1) for _ = 1, 20 do local a, r = N.los(0, 2 * pi), N.los(r0, r1) local x, y = w.dx + cos(a) * r, w.dy + sin(a) * r if not N.G.zajete(x, y) then return x, y end end return w.dx, w.dy end
function T.wArenie(w, x, y, r) return (x - w.dx) ^ 2 + (y - w.dy) ^ 2 < r * r end
-- punkt przyciągnięty do koła o promieniu r wokół środka areny
function T.przytnij(w, x, y, r) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then a, b = a / d * r, b / d * r end return w.dx + a, w.dy + b end
-- obrazek w powietrzu, który sam się rusza: f(p, e) ustawia p.x, p.y, p.z i oddaje numer klatki; e = 0..1 przez cały czas dl
function T.obraz(N, w, typ, x, y, z, dl, f) local p = { typ = typ, x = x, y = y, z = z, t = 0, dl = dl, stoi = true, kto = w } p.fr = f and function(q) return f(q, min(1, max(0, q.t) / dl)) end or function() return 0 end table.insert(N.poc, p) return p end
-- ---------- walka bossa ----------
-- q = { N, S = stany [nazwa] = f(w, dt, dx, dy, d, q, fa), ZA = zwykły atak, POPIS = { faza 1, 2, 3 }, KON = stan początku nowej fazy (domyślny: ryk), gniew = f(w, fa, q) wtedy raz,
--   idz = f(w, dt, dx, dy, d, q, fa) pogoń, odp = { przerwa w fazie 1, 2, 3 }, SILA = { 1, 1.1, 1.2 } }
-- oddaje U = { mysl = f(w, …) do RU, stan, wolny, oglusz, sila, mozg }
function T.boss(q)
	local N, S = q.N, q.S
	local G = N.G
	local U = {}
	zeg = G
	function U.stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	function U.mozg(w) local m = w.wol if type(m) ~= "table" then m = { nr = 0, sp = 0, ile = 0 } w.wol = m end return m end
	function U.wolny(w, odp) U.stan(w, "stoi") w.z, w.gl, w.pod = 0, 0, nil w.odp = odp or (q.odp or { .7, .5, .35 })[w.fazaB or 1] end
	function U.oglusz(w, dl) U.stan(w, "oglusz") w.z, w.gl, w.pod, w.ile_ = 0, 0, nil, dl end
	function U.sila(w, a, b) return N.sila(w, a, b) * (q.SILA or { 1, 1.1, 1.2 })[w.fazaB or 1] end
	-- za dl sekund zrób f(), o ile boss dalej jest w tym samym stanie
	function U.zaraz(w, dl, f) local m = U.mozg(w) m.plan = m.plan or {} table.insert(m.plan, { t = dl, f = f, st = w.stan }) end
	function U.mysl(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa, m = w.fazaB or 1, U.mozg(w)
		if m.plan then for i = #m.plan, 1, -1 do local z = m.plan[i] z.t -= dt if z.t <= 0 then table.remove(m.plan, i) if z.st == w.stan then z.f() end end end end
		if w.stan ~= "ryczy" and not w.pod and w.hp > 0 and not (q.zajety and q.zajety(w, m)) and (fa == 1 and w.hp < w.mhp * .66 or fa == 2 and w.hp < w.mhp * .33) then
			w.fazaB = fa + 1 T.sprzataj(N.Be, w) if q.przed then q.przed(w, fa + 1, m) end U.stan(w, "ryczy") w.z, w.gl = 0, 0 m.sp, m.nr, m.ile = 0, 1, 0 return
		end
		if w.stan == "ryczy" then
			w.kx, w.ky = 0, 0
			if not w.bum then w.bum, w.pod = true, true N.Be.ciag(w.x, w.y, 11, -11, .6, w) if q.gniew then q.gniew(w, fa, m) end end
			if w.t > (q.rykT or 1.6) then w.pod = nil U.wolny(w, .2) end
			return
		elseif w.stan == "oglusz" then w.kx, w.ky = 0, 0 if w.t > (w.ile_ or 2) then U.wolny(w, .35) if q.wstal then q.wstal(w, fa, m) end end return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, m, fa) return end
		w.z = 0
		if not gon then w.stan = "stoi" return true end
		w.odp = max(0, (w.odp or .8) - dt)
		q.idz(w, dt, dx, dy, d, m, fa)
		if w.odp > 0 then return end
		m.nr += 1 m.ile = 0
		if m.nr % 2 == 1 then U.stan(w, q.ZA) return end
		local l = q.POPIS[fa] m.sp += 1 U.stan(w, l[(m.sp - 1) % #l + 1])
	end
	return U
end
return T
