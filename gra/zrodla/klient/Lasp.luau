--!native
--!optimize 2
-- Wspólne części bossów z poziomów Las1p1 … Las5p2: przebieg walki (fazy, losowanie ataku, marsz), ruch po arenie i drobne klocki modeli.
-- Sam wygląd, ataki i liczby ma każdy boss u siebie.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local W = {}
local sin, cos, abs, pi, max, min, floor, sqrt, rad = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad
local g = Random.new()

-- ---------- klocki (0,1 klocka, przód patrzy na -y) ----------
-- zaokrąglony klocek o średnicy r; ry = głębokość, gdy inna niż szerokość
function W.kr(o, x, y, z, r, h, k, ry) ry = ry or r o:m(x, y, z, r, ry * .5, h, k) o:m(x, y, z, r * .5, ry, h, k) o:m(x, y, z, r * .8, ry * .8, h, k) end
-- ręka albo noga z dwóch części: q = strona (-1 lewa, 1 prawa), przod = kąt w przód, bok = na zewnątrz, zg = zgięcie w przód; oddaje układ dłoni (przy zwisającej ręce -y to przód, przy wyciągniętej góra)
function W.reka(b, q, x, y, z, przod, bok, zg, d1, d2, gr, k1, k2)
	local a = b:at(x * q, y, z, 0, 1, -przod, -q * bok)
	a:m(0, 0, -d1, gr, gr, d1 + gr * .3, k1)
	local c = a:at(0, 0, -d1 * .1, 0, 1, -zg)
	c:m(0, 0, -d2, gr * .88, gr * .88, d2 + gr * .2, k2 or k1)
	return c:at(0, 0, -d2 * .1), a
end
W.g = g

-- ---------- walka ----------
function W.nar(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sypnij = N.obrot, N.gonKota, N.nowyStan, N.sypnij
	local Z = {}
	-- punkt w odległości r w stronę a (stopnie)
	function Z.w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	-- ile klocków wolnego miejsca od punktu w daną stronę
	function Z.brzeg(x, y, a, za) local ux, uy = G.kier(a) local n = 0 while n < za and not G.wysokie(x + ux * (n + .8), y + uy * (n + .8)) do n += .4 end return min(n, za) end
	-- najdalszy punkt na wprost do celu, zanim stanie mur albo krata: boss nie może wylądować poza areną
	function Z.dojdzie(x, y, X, Y)
		local dx, dy = X - x, Y - y
		local d = sqrt(dx * dx + dy * dy)
		if d < .2 then return x, y end
		local n = Z.brzeg(x, y, G.kat(dx, dy), d)
		if n < d then n = max(0, n - .8) end
		return G.wolne(x + dx / d * n, y + dy / d * n)
	end
	-- nowy atak: czyste kieszenie w.p; dalszy ciąg tego samego ataku (Z.dalej) je zostawia
	function Z.zacznij(w, s) w.p, w.bum, w.ost = {}, nil, s nowyStan(w, s) end
	function Z.dalej(w, s) w.bum = nil nowyStan(w, s) end
	function Z.odpocznij(w, ile) nowyStan(w, "stoi") w.p, w.bum = {}, nil w.odp = (ile or 0) + ({ .55, .4, .25 })[w.fazaB or 1] end
	function Z.ogl(w, dl) nowyStan(w, "oglusz") w.p, w.bum, w.z = {}, nil, 0 w.odd = dl end
	-- lot łukiem z miejsca, w którym zaczął, do p.cx, p.cy; oddaje, ile drogi minęło (0..1)
	function Z.lec(w, e, h) local p = w.p e = max(0, min(1, e)) w.x, w.y, w.z = p.x0 + (p.cx - p.x0) * e, p.y0 + (p.cy - p.y0) * e, sin(e * pi) * h return e end
	function Z.start(w, cx, cy) local p = w.p p.x0, p.y0, p.cx, p.cy = w.x, w.y, cx, cy end
	-- pocisk: czego brak, to zero
	function Z.poc(q) q.z, q.vx, q.vy, q.t, q.dmg = q.z or 0, q.vx or 0, q.vy or 0, q.t or 0, q.dmg or 0 table.insert(poc, q) return q end
	function Z.usun(v) if v.hp <= 0 then return end if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 end
	function Z.slugi(w, typ) local l = {} for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and (not typ or v.typ == typ) then table.insert(l, v) end end return l end
	-- q: A = ataki [stan](w, dt, dx, dy, d, fa, p); L = { { stan, od, do, waga, od której fazy, co ile sekund } }; v = szybkość, stop = jak blisko podchodzi, ob = szybkość obrotu
	-- po = { [2] = atak zaraz po wejściu w drugą fazę, [3] = … }; ryk(w, fa) = co robi przy zmianie fazy; tik(w, dt, dx, dy, d, fa) = co klatkę; sprz(w) = sprzątanie przerwanego ataku; krok(w) = co drugi krok; nie[stan] = tego nie przerywa zmiana fazy
	function Z.boss(q)
		local A, NIE = q.A, q.nie or {}
		A.oglusz = A.oglusz or function(w) if w.t > (w.odd or 2) then Z.odpocznij(w) end end
		A.ryczy = A.ryczy or function(w, dt, dx, dy, d, fa)
			if w.t < .5 then obrot(w, G.cel(w, dx, dy), 300 * dt) end
			if not w.bum and w.t > .45 then w.bum = true G.dzwiek("wielkie", 1, .6) G.wstrzas(7) sypnij(w.x, w.y, 2.4, 26, w.bt.kol, 9) Be.ciag(w.x, w.y, 9, -11, .5, w) if q.ryk then q.ryk(w, fa) end end
			if w.t > 1.4 then Z.odpocznij(w) end
		end
		local function wybierz(w, d, fa)
			if w.nast then local n = w.nast w.nast = nil return n end
			local l, s = {}, 0
			for _, a in q.L do if fa >= (a[5] or 1) and d >= a[2] and d < a[3] and w.ost ~= a[1] and (w.zg[a[1]] or 0) <= 0 then s += a[4] l[#l + 1] = a end end
			if s <= 0 then return nil end
			local v = g:NextNumber() * s
			for _, a in l do v -= a[4] if v <= 0 then if a[6] then w.zg[a[1]] = a[6] end return a[1] end end
			return l[1][1]
		end
		return function(w, dt, dx, dy, d, gon)
			w.t += dt
			if not w.zg then w.zg = {} w.p = w.p or {} for _, a in q.L do if a[6] then w.zg[a[1]] = a[7] or a[6] * .35 end end end
			for k, v in w.zg do w.zg[k] = max(0, v - dt) end
			local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
			if fa > (w.fazaB or 1) and w.z <= .1 and not NIE[w.stan] then
				if q.sprz then q.sprz(w) end
				w.fazaB = fa Z.zacznij(w, "ryczy") w.nast = q.po and q.po[fa] sypnij(w.x, w.y, 2, 24, w.bt.kol, 9) return
			end
			fa = w.fazaB or 1
			if q.tik then q.tik(w, dt, dx, dy, d, fa) if w.hp <= 0 then return end end
			local f = A[w.stan]
			if f then f(w, dt, dx, dy, d, fa, w.p) return end
			if not gon then return true end
			w.odp = max(0, (w.odp or .6) - dt)
			if not q.sam then obrot(w, G.cel(w, dx, dy), (q.ob or 230) * dt) end
			if w.odp <= 0 then local n = wybierz(w, d, fa) if n then Z.zacznij(w, n) return end end
			if d > (q.stop or 3.8) then
				w.stan = "idzie" gonKota(w, dx, dy, q.v + fa * .4, dt)
				local h = floor(w.faza / 4) if h ~= w.hop then w.hop = h if q.krok then q.krok(w) end end
			else w.stan = "stoi" end
		end
	end
	return Z
end
-- stan bossa danego typu na mapie: { w, st, t, nowy } — nowy = od tej klatki robi co innego (każdy gracz liczy to u siebie)
function W.patrz(typ)
	local s = {}
	return function(wrogowie)
		local w = nil
		for _, v in wrogowie do if v.typ == typ then w = v break end end
		local st = w and w.hp > 0 and w.stan or nil
		s.nowy = st ~= s.st s.byl = s.nowy and s.st or s.byl s.w, s.st, s.t = w, st, w and w.t or 0
		return s
	end
end
function W.baner(t, pod, barwa) pcall(function() require(script.Parent.Kampania).baner(t, pod, R.u32(R.hx(barwa))) end) end
return W
