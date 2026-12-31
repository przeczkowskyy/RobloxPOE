--!native
--!optimize 2
-- Wspólne narzędzia trzech pierwszych krain Azteków (Azt1, Azt2, Azt3): krążek z klocków, zmiana stanu i szkielet walki bossa (fazy, ryk, ogłuszenie, talia ataków).
local PAL = require(script.Parent.Paleta)
local T = {}
local max, min, floor, abs, sin, cos, pi, sqrt = math.max, math.min, math.floor, math.abs, math.sin, math.cos, math.pi, math.sqrt
local g = Random.new()
-- okrągły krążek z trzech klocków (0,1 klocka)
function T.kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
function T.stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
-- odlicza przerwę między ciosami; o = przerwa na początek
function T.odp(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
function T.gl(x) x = math.clamp(x, 0, 1) return x * x * (3 - 2 * x) end
-- klatka z tablicy czasów: ile progów minęło
function T.klatka(t, ...) local n = 0 for i, q in { ... } do if t >= q then n = i end end return n end
-- pamięć walki bossa: silnik sam ją kasuje, gdy walka zaczyna się od nowa
function T.pam(w) if not w.wol then w.wol = {} end return w.wol end
-- usuwa sługi bossa (typ = tylko ten rodzaj) i sypie z nich pyłem
function T.kasuj(G, w, typ, pyl)
	for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and (not typ or v.typ == typ) then if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 if pyl then pyl(v) end end end
end
function T.zgas(G, v) if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end
-- czyści to, co boss ma w powietrzu i na ziemi
function T.posprzataj(Be, w, kal) for _, l in { Be.strefy, Be.poc, Be.fale, Be.prom, kal and Be.kal or {} } do for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end end end
-- krótki napis przy łapach kotka („HIT TO GET OUT!”): zbiera się tu, a rysuje go hak podloga poziomu przez T.napisy
local nap = {}
function T.napis(G, t, k, dl) for _, q in nap do if q.t == t then q.c = G.czas() return end end nap[#nap % 3 + 1] = { t = t, k = require(script.Parent.Obraz).c(k), c = G.czas(), dl = dl or 1.8, G = G } end
function T.napisy(ekran, O)
	local n = 0
	for _, q in nap do
		local e = q.G.czas() - q.c
		if e >= 0 and e < q.dl and (e < q.dl - .5 or e % .12 < .07) then local kot = q.G.kot local X, Y = ekran(kot.x, kot.y) O.napisSr(q.t, math.floor(X), math.floor(Y + 16 + n * 14 - min(1, e * 8) * 4), q.k, 2) n += 1 end
	end
end
-- szkielet walki. q = { N, A = ataki [stan] = function(w, dt, dx, dy, d, fa, m), TALIA = { karty fazy 1, 2, 3 }, blisko = { [stan] = najdalej z ilu klocków }, idz = function(w, dt, dx, dy, d, r, fa, m) pogoń,
--   ryk = function(w, fa, m) raz na początku nowej fazy, po = function(w, fa, m) co zrobić po ryku (albo nil), rykT, ogl, obrot, zajety = function(w) nie zmieniaj teraz fazy, zawsze = function(w, dt, dx, dy, d, fa, m) co klatkę }
function T.boss(q)
	local N, stan = q.N, T.stan
	local G = N.G
	return function(w, dt, dx, dy, d, gon)
		w.t += dt w.kro = w.kro or 0
		local m = T.pam(w)
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if q.zawsze then q.zawsze(w, dt, dx, dy, d, m.fa or 1, m) end
		if fa > (m.fa or 1) and not w.pod and not (q.zajety and q.zajety(w, m)) then
			m.fa, m.tal = fa, nil if not q.faza then w.fazaB = fa end w.gl, w.z = 0, 0
			if q.czysc then q.czysc(w, fa, m) end
			stan(w, "ryczy") return
		end
		fa = m.fa or 1 if not q.faza then w.fazaB = fa end
		if w.stan == "ryczy" then
			if w.kro == 0 then w.kro = 1 if q.ryk then q.ryk(w, fa, m) end end
			if w.t > (q.rykT or 1.4) then stan(w, "stoi") w.odp = .3 if q.po then q.po(w, fa, m) end end
			return
		elseif w.stan == "oglusz" then
			if q.lezy then q.lezy(w, dt, fa, m) end
			if w.t > (w.ile or q.ogl or 1.6) then w.ile = nil stan(w, "stoi") w.odp = .4 if q.wstal then q.wstal(w, fa, m) end end
			return
		elseif q.A[w.stan] then q.A[w.stan](w, dt, dx, dy, d, fa, m) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt)
		local r = (q.obrot == 0) and 0 or N.obrot(w, G.cel(w, dx, dy), (q.obrot or 260) * dt)
		if w.odp <= 0 then
			if not m.tal or #m.tal == 0 then
				m.tal = table.clone(q.TALIA[fa]) for i = #m.tal, 2, -1 do local j = floor(N.los(1, i + .999)) m.tal[i], m.tal[j] = m.tal[j], m.tal[i] end
				-- ten sam atak nie dwa razy z rzędu na styku talii
				if m.ost and m.tal[1] == m.ost and #m.tal > 1 then m.tal[1], m.tal[#m.tal] = m.tal[#m.tal], m.tal[1] end
			end
			for i, s in m.tal do
				local b = q.blisko and q.blisko[s]
				if (not b or d < b and abs(r) < 55) and (not q.pasuje or q.pasuje(w, s, d, fa, m)) then table.remove(m.tal, i) m.ost = s stan(w, s) return end
			end
			-- zostały same ataki, które teraz nie pasują: po chwili nowa talia
			m.nud = (m.nud or 0) + dt if m.nud > 2.5 then m.nud, m.tal = 0, nil end
		end
		q.idz(w, dt, dx, dy, d, r, fa, m)
	end
end
-- ile wolnego miejsca od punktu w kierunku (u, v), najwyżej ile klocków
function T.wolno(G, x, y, u, v, ile) local n = 0 while n < ile and not G.wysokie(x + u * (n + 1), y + v * (n + 1)) do n += 1 end return n end
-- losowe miejsce na arenie wokół jej środka (w.dx, w.dy)
function T.miejsce(G, w, r0, r1) for _ = 1, 20 do local a, r = g:NextNumber(0, 2 * pi), g:NextNumber(r0, r1) local x, y = w.dx + cos(a) * r, w.dy + sin(a) * r if not G.zajete(x, y) then return x, y end end return w.dx, w.dy end
return T
