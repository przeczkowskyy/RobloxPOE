--!native
--!optimize 2
-- Średniowiecze 1-3: wspólne narzędzia krain (kształty, rysowanie z tabeli, szkielet walki z bossem). Same liczby i pomysły są w plikach poziomów.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local H = {}
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local g = Random.new()

-- ---------- kształty (0,1 klocka, przód patrzy na -y) ----------
-- leżący krążek, r = średnica
function H.kr(o, x, y, z, r, h, k) o:m(x, y, z, r, r * .5, h, k) o:m(x, y, z, r * .5, r, h, k) o:m(x, y, z, r * .8, r * .8, h, k) end
-- krążek stojący przodem do -y, środek na wysokości z
function H.tar(o, x, y, z, r, gr, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, r * q[1], gr, r * q[2], k) end end
-- walec leżący w poprzek (oś x)
function H.walec(o, x, y, z, r, dl, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, dl, q[1] * r, q[2] * r, k) end end
-- kula z krążków, r = średnica, z = dół
function H.kula(o, x, y, z, r, k, kj) for _, q in { { 0, .16, .62 }, { .16, .2, .88 }, { .36, .3, 1 }, { .66, .2, .88 }, { .86, .14, .6 } } do H.kr(o, x, y, z + q[1] * r, r * q[3], q[2] * r + .05, q[1] > .6 and kj or k) end end
-- oko: białko i źrenica; m = mruga
function H.oko(h, x, y, z, w, wys, m, k) if m then h:m(x, y, z + wys * .35, w, .4, wys * .3, INK) return end h:m(x, y, z, w, .5, wys, k or PAP) h:m(x, y - .3, z + wys * .12, w * .56, .4, wys * .66, INK) h:m(x - w * .12, y - .5, z + wys * .5, w * .22, .3, wys * .24, PAP) end
-- krzyżyki zamiast oczu
function H.iks(h, x, y, z, w) for q = -1, 1, 2 do h:at(x * .1, y * .1, z * .1, 0, 1, 0, q * 45):m(0, 0, -w / 2, w * .28, .4, w, INK) end end
-- para nóg: s = krok (-1..1), k = barwa nogawki, b = but
function H.nogi(o, roz, s, sz, wys, k, b, dl) for q = -1, 1, 2 do local u = -s * q o:m(q * roz, u * 2.2 - .5, max(0, s * q) * 1.8, sz * 1.1, dl or sz * 1.5, wys * .4, b) o:m(q * roz, u * 1.4, max(0, s * q) * 1.6 + wys * .35, sz, sz, wys * .75, k) end end
-- ręka: b = tors, q = strona, x i z = bark, r = pochylenie (0 w dół, -90 do przodu, -170 w górę), bo = odchylenie w bok; oddaje dłoń (uchwyt w zerze, broń rysować wzdłuż -y, gdy ręka wyciągnięta)
function H.reka(b, q, x, z, r, bo, k, l, sz, dl)
	sz, dl = sz or 2, dl or 4.6
	local a = b:at(q * x * .1, 0, z * .1, 0, 1, r, -q * (bo or 5)) a:m(0, 0, -dl, sz, sz, dl + sz * .4, k) a:m(0, 0, -dl - sz * .7, sz * 1.15, sz * 1.15, sz * .9, l)
	return a:at(0, 0, -(dl + sz * .3) * .1)
end
-- krzywa z klocków od punktu a do b (w 0,1 klocka), zwis w dół
function H.lina(o, x0, y0, z0, x1, y1, z1, zw, n, gr, k, k2) for i = 0, n do local e = i / n o:m(x0 + (x1 - x0) * e, y0 + (y1 - y0) * e, z0 + (z1 - z0) * e - sin(e * pi) * zw, gr, gr, gr * 1.2, k2 and i % 2 == 1 and k2 or k) end end
-- chód i oddech: oddaje s (-1..1), bob
function H.chod(an, f, a, b) if an == "idzie" then local s = sin(f / 8 * 2 * pi) return s, abs(cos(f / 8 * 2 * pi)) * (b or 1) end return 0, ({ 0, .5, 1, .5 })[f % 4 + 1] * (a or .5) end
function H.d(o, op) op = op or {} if op.prog == nil then op.prog = .5 end if op.hatch == nil then op.hatch = true end return R.duszek(o, op) end

-- ---------- rysowanie z tabeli ----------
-- WYG[typ] = { f = model(rot, an, f), n = { poza = ile klatek }, st = { stan = { poza, klatek, co ile sekund } albo { poza, klatek, tempo = na sekundę } albo function(w, czas) → poza, klatka }, osiem = { poza = true } albo true }
local function pusto() local o = R.model(0, 1) o:m(0, 0, 0, .1, .1, .1, INK) return R.duszek(o, { prog = 1, hatch = false, cien = false }) end
function H.rysuj(q, w, duszek, czas, r)
	if w.nic then return duszek("srenic", pusto) end -- w.nic = już go nie ma (koniec sceny śmierci)
	local s, an, f = q.st and q.st[w.stan], nil, nil
	if q.gniazdo then
		f = floor(min(3.9, max(0, w.t / (w.co or 2.4) * 4))) local z = w.hp < w.mhp * .5 and 2 or 1
		return duszek(`{w.typ}{f}{z}`, q.f, f, z)
	end
	if w.stan == "scena" and w.an then an, f = w.an, w.fr or 0 -- scenki wejścia i śmierci same mówią, jaką ma pozę
	elseif type(s) == "function" then an, f = s(w, czas) elseif s then an = s[1] f = s.tempo and floor(czas * s.tempo + (w.dx or 0)) % s[2] or min(s[2] - 1, floor(max(0, w.t) / s[3])) end
	if not an then if w.stan == "idzie" and q.n.idzie then an, f = "idzie", floor(w.faza) % q.n.idzie else an, f = "stoi", floor(czas * 5 + w.faza) % q.n.stoi end end
	if q.osiem == true or q.osiem and q.osiem[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`{w.typ}{an}{r}/{f}`, q.f, r * 22.5, an, f)
end
function H.zadania(WYG, l, duszek)
	for typ, q in WYG do
		if q.gniazdo then for f = 0, 3 do table.insert(l, function() duszek(`{typ}{f}1`, q.f, f, 1) end) end
		else for an, n in q.n do if not (q.nie and q.nie[an]) then for r = 0, 15 do if not (q.osiem == true or q.osiem and q.osiem[an]) or r % 2 == 0 then for f = 0, n - 1 do table.insert(l, function() duszek(`{typ}{an}{r}/{f}`, q.f, r * 22.5, an, f) end) end end end end end end
	end
end
-- Do gościa leci tylko typ pocisku, bez jego funkcji fr. Rejestr trzyma więc klatkę po typie: rejestr(POC, ILE, FR), gdzie FR[typ] = function(p) dla tych, które zależą od kierunku albo czasu.
-- Przy okazji każdy obrazek przyjmuje dowolną klatkę. goscie() wołać co klatkę z L.krok.
local REJ = {}
function H.rejestr(POC, ILE, FR)
	for k, f in POC do if not REJ[k] then
		local n = max(1, ILE and ILE[k] or 8) local wl = FR and (FR[k] or FR[k:gsub("%d+$", "")])
		POC[k] = function(i) return f(floor(i or 0) % n) end
		REJ[k] = function(p) return floor(wl and wl(p) or max(0, p.t) * 9) % n end
	end end
end
function H.goscie() for _, p in require(script.Parent.Bestie).poc do if not p.fr and REJ[p.typ] then p.fr = REJ[p.typ] end end end
function H.pociski(POC, l, duszek, ile) for k, f in POC do for i = 0, ile and ile[k] and ile[k] - 1 or 7 do table.insert(l, function() duszek("be" .. k .. i, f, i) end) end end end

-- ---------- na ziemi ----------
-- pasek od (x, y) w kierunku a (radiany)
function H.pasek(ekran, x, y, a, od, za, sz, f, k, j) local X, Y = ekran(x, y) local c, s = cos(a) * .7071, sin(a) * .7071 O.pasmo(X, Y, c + s, c - s, od, za, sz, f, k, j or k) end
function H.odcinek(ekran, x0, y0, x1, y1, sz, f, k, j) local dx, dy = x1 - x0, y1 - y0 local d = sqrt(dx * dx + dy * dy) if d > .05 then H.pasek(ekran, x0, y0, math.atan2(dy, dx), 0, d, sz, f, k, j) end end

-- kierunek (stopnie) na numer obrazka; + 0, bo minus zero daje w nazwie "-0"
function H.k16(a) return floor(a / 22.5 + .5) % 16 + 0 end
function H.k8(a) return floor(a / 45 + .5) % 8 + 0 end
-- ---------- potwory ----------
function H.stan(w, s) w.stan, w.t, w.kro = s, 0, 0 end
function H.odp(w, dt, o) w.odp = max(0, (w.odp or o or 0) - dt) return w.odp <= 0 end
function H.widac(x, y) return require(script.Parent.Kampania).widziane(x, y) end
function H.napis(t, k) pcall(function() require(script.Parent.Kampania).napis(t, O.c(k or PAP)) end) end
function H.baner(t, p, k) pcall(function() require(script.Parent.Kampania).baner(t, p, O.c(k or PAP)) end) end

-- ---------- boss ----------
-- def = { S = stany S[stan](w, dt, dx, dy, d, q, fa), za = zwykły atak (nazwa albo function(fa, q)), popis = { [faza] = lista }, progi = { .66, .33 }, odp = { odpoczynek w fazach }, v = bieg, od, do_ = jak daleko się trzyma,
--         sila = { mnożnik w fazach }, przest = nazwa stanu przejścia, dlP, faza(w, fa, q), chodzi(w, dt, dx, dy, d, q, fa), stale(w, dt, dx, dy, d, q, fa) co klatkę, start(q) }
-- pamięć walki leży w w.wol (silnik czyści ją sam); q.d = notatki jednego ataku, czyszczone przy każdej zmianie stanu
function H.boss(N, RU, typ, def)
	local G, Be, obrot, idz, gonKota, los, sypnij = N.G, N.Be, N.obrot, N.idz, N.gonKota, N.los, N.sypnij
	local B, S = { S = def.S }, def.S
	local SI = def.sila or { 1, 1.1, 1.22 }
	local function mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, d = {} } w.wol = q if def.start then def.start(q, w) end end return q end
	function B.mozg(w) return mozg(w) end
	function B.sila(w, a, b) return N.sila(w, a, b) * (SI[w.fazaB or 1] or 1) end
	function B.stan(w, s) w.stan, w.t, w.bum, w.kro = s, 0, nil, 0 mozg(w).d = {} end
	function B.wolny(w, o) B.stan(w, "stoi") w.odp = o or (def.odp or { .7, .5, .35 })[w.fazaB or 1] end
	-- chwila na bicie
	function B.okno(w, dl, bez) B.stan(w, "oglusz") w.ile = dl w.tar = nil if not bez then G.dzwiek("g_wdech", .8, 1.2) end end
	-- raz(w, "nazwa") = prawda tylko za pierwszym razem w tym ataku; raz(w, "nazwa", chwila) = gdy minęło tyle sekund ataku
	function B.raz(w, k, t) local d = mozg(w).d if d[k] or t and w.t < t then return false end d[k] = true return true end
	function B.sprzataj(w) for _, l in { Be.strefy, Be.prom, Be.fale, N.poc, Be.cia, Be.kal } do for i = #l, 1, -1 do if l[i].kto == w then table.remove(l, i) end end end end
	function B.usun(v, k) if G.znikl then G.znikl(v) end v.hp, v.umar, v.t = 0, true, 0 sypnij(v.x, v.y, .8, 12, k or v.bt.kol, 6) end
	function B.sludzy(w, typ_) local l = {} for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and (not typ_ or v.typ == typ_) then table.insert(l, v) end end return l end
	-- przywołuje w podane miejsce; tylko u gospodarza
	function B.postaw(w, co, x, y) local v = N.przywolaj(w, 1, co) if v then v.x, v.y = x, y v.dx, v.dy, v.el = x, y, nil end return v end
	-- skok: od x0, y0 do X, Y przez dl sekund, h = jak wysoko; oddaje prawdę po lądowaniu
	function B.skok(w, od, dl, X, Y, h) local d = mozg(w).d if w.t < od then return false end if not d.sk0 then d.sk0 = { w.x, w.y } end local e = min(1, (w.t - od) / dl) w.x, w.y, w.z = d.sk0[1] + (X - d.sk0[1]) * e, d.sk0[2] + (Y - d.sk0[2]) * e, 4 * h * e * (1 - e) if e >= 1 then w.z = 0 return true end return false end
	-- miejsce na arenie najbliżej podanego (R = promień areny)
	function B.wArenie(w, x, y, ro) local dx, dy = x - w.dx, y - w.dy local d = sqrt(dx * dx + dy * dy) local m = ro or 17 if d > m then x, y = w.dx + dx / d * m, w.dy + dy / d * m end return x, y end
	S.oglusz = S.oglusz or function(w) if w.t > (w.ile or 2) then B.wolny(w, .3) end end
	local prz = def.przest or "s1przest"
	S[prz] = S[prz] or function(w, dt, dx, dy, d, q, fa)
		if B.raz(w, "a") then w.pod, w.tar, w.z = true, nil, 0 B.sprzataj(w) for _, v in B.sludzy(w) do B.usun(v) end Be.ciag(w.x, w.y, 11, -11, .5, w) G.dzwiek("wielkie", 1, .8) G.wstrzas(8) G.krag(w.x, w.y, 7, .6) q.nr, q.sp = 1, 0 if def.faza then def.faza(w, fa, q) end end
		if w.t > (def.dlP or 1.5) then w.pod = nil B.wolny(w, .3) end
	end
	RU[typ] = function(w, dt, dx, dy, d, gon)
		w.t += dt w.nic = nil
		local fa, q = w.fazaB or 1, mozg(w)
		if def.stale then def.stale(w, dt, dx, dy, d, q, fa) end
		local pr = (def.progi or { .66, .33 })[fa]
		if pr and w.stan ~= prz and not w.pod and w.hp > 0 and w.hp < w.mhp * pr then w.fazaB = fa + 1 B.stan(w, prz) return end
		if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
		if not gon then w.z = 0 return true end
		w.z = max(0, w.z - dt * 12)
		w.odp = max(0, (w.odp or .8) - dt)
		if def.chodzi then def.chodzi(w, dt, dx, dy, d, q, fa) else
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d > (def.do_ or 4) then w.stan = "idzie" gonKota(w, dx, dy, def.v or 5, dt) elseif def.od and d < def.od then w.stan = "idzie" gonKota(w, -dx, -dy, def.v or 5, dt) else w.stan = "stoi" end
		end
		if w.odp > 0 then return end
		q.nr += 1
		if q.nr % 2 == 1 then B.stan(w, type(def.za) == "function" and def.za(fa, q) or def.za) return end
		local l = def.popis[fa] q.sp += 1 B.stan(w, l[(q.sp - 1) % #l + 1])
	end
	return B
end
function H.szukaj(G, typ) if not G then return nil end for _, w in G.wrogowie do if w.typ == typ then return w end end return nil end

-- lecące w powietrzu drobiazgi wokół kotka (płatki, iskry, świetliki): rys(f) model, n = ile klatek
function H.pylki(dodaj, duszek, czas, kot, klucz, rys, n, op)
	if not kot then return end op = op or {} local s = op.co or 7
	local a0, b0 = floor(kot.x / s + .5), floor(kot.y / s + .5)
	for a = a0 - 2, a0 + 2 do for b = b0 - 2, b0 + 2 do
		local h = (a * 53 + b * 97) % 23
		if h % (op.rzad or 2) == 0 then
			local t = czas * (op.v or .3) * (1 + h * .02) + h
			local e = t % 1 local z = op.opada and 6.5 * (1 - e) or 1 + (t * 1.1) % 3
			dodaj(duszek(klucz .. (floor(czas * 6) + h) % n, rys, (floor(czas * 6) + h) % n), { x = a * s + sin(t * 2 + h) * 1.6 + h % 5 - 2 + (op.wx or 0) * e, y = b * s + cos(t * 1.4) * 1.6 + h % 3 + (op.wy or 0) * e }, z)
		end
	end end
end
return H
