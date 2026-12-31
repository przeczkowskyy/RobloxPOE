--!native
--!optimize 2
-- Wspólny szkielet bossów krain azt4 i azt5: pamięć walki, kolejka rzeczy „za chwilę”, okno po ataku i pętla, która na zmianę daje zwykły atak i popisowy.
-- Każdy boss dokłada tylko swoje stany S[nazwa](w, dt, dx, dy, d, q, fa).
local O = require(script.Parent.Obraz)
local sqrt, max, min, floor = math.sqrt, math.max, math.min, math.floor
local H = {}
function H.krzyk(t, pod, k) pcall(function() require(script.Parent.Kampania).baner(t, pod, k) end) end
-- op = { typ, okno = stan po ataku, przest = stan przemiany, moc = o ile mocniej w kolejnych fazach, odp = przerwy, progi = { .66, .33 } }
function H.boss(N, op)
	local G, Be, poc = N.G, N.Be, N.poc
	local T = { op = op }
	local MOC, ODP, PRO = op.moc or { 1, 1.12, 1.25 }, op.odp or { .75, .6, .45 }, op.progi or { .66, .33 }
	function T.sila(w, a, b) return N.sila(w, a, b) * MOC[w.fazaB or 1] end
	-- ozyw i uspokoj zerują w.wol
	function T.mozg(w) local q = w.wol if type(q) ~= "table" then q = { nr = 0, sp = 0, ile = 0, blisko = 0, pot = {} } w.wol = q end return q end
	function T.stan(w, s) w.stan, w.t, w.bum = s, 0, nil end
	function T.wolny(w, odp) T.stan(w, "stoi") w.z = 0 w.odp = odp or ODP[w.fazaB or 1] end
	function T.okno(w, dl) T.stan(w, op.okno) T.mozg(w).okno = dl w.z = 0 if op.poOkno then op.poOkno(w) end end
	-- za ile sekund ma się coś stać; giną przy zmianie fazy i śmierci
	function T.za(w, czas, f) table.insert(T.mozg(w).pot, { czas, f }) end
	function T.naArenie(w, x, y, r) local a, b = x - w.dx, y - w.dy local d = sqrt(a * a + b * b) if d > r then x, y = w.dx + a / d * r, w.dy + b / d * r end return x, y end
	-- pociski (typ albo wszystkie bossa); wszystko = także strefy, kałuże, fale i wiry
	function T.sprzataj(w, typ, wszystko)
		for i = #poc, 1, -1 do local p = poc[i] if p.kto == w and (not typ or p.typ:sub(1, #typ) == typ) then table.remove(poc, i) end end
		if wszystko then for _, l in { Be.strefy, Be.fale, Be.prom, Be.kal, Be.cia } do for i = #l, 1, -1 do if l[i].kto == w or l[i].w == w then table.remove(l, i) end end end end
	end
	-- kałuża należąca do bossa (zwykła nie pamięta, czyja jest)
	function T.kaluza(w, x, y, r, dl, o) local k = Be.kaluza(x, y, r, dl, o) k.w = w return k end
	function T.kat(a, b) return (a - b + 180) % 360 - 180 end
	-- stan okna i przemiana mogą być wspólne; S = stany bossa
	function T.petla(S, POPIS, zwykly, idzie)
		return function(w, dt, dx, dy, d, gon)
			w.t += dt w.kx, w.ky = 0, 0
			local fa, q = w.fazaB or 1, T.mozg(w)
			if w.stan ~= op.przest and not w.pod and not w.nieczula and w.hp > 0 and PRO[fa] and w.hp < w.mhp * PRO[fa] then q.pot = {} w.fazaB = fa + 1 T.stan(w, op.przest) return end
			for i = #q.pot, 1, -1 do local e = q.pot[i] e[1] -= dt if e[1] <= 0 then table.remove(q.pot, i) e[2]() end end
			q.blisko = max(0, q.blisko + (d < (op.blisko or 5) and dt or -1.6 * dt))
			if S[w.stan] then S[w.stan](w, dt, dx, dy, d, q, fa) return end
			if not gon then w.stan = "stoi" return end
			w.odp = max(0, (w.odp or .8) - dt)
			if w.odp > 0 then idzie(w, dt, dx, dy, d, q, fa) return end
			if op.bliskoS and q.blisko > (op.bliskoT or 5) then q.blisko = 0 T.stan(w, op.bliskoS) return end
			q.nr += 1
			if q.nr % 2 == 1 then q.ile = 0 T.stan(w, zwykly) return end
			local l = POPIS[min(#POPIS, fa)] q.sp += 1 T.stan(w, l[(q.sp - 1) % #l + 1])
		end
	end
	return T
end
function H.szukaj(G, typ) if not G then return nil end for _, w in G.wrogowie do if w.typ == typ then return w end end return nil end
-- pasek światła na ziemi od (x, y) w stronę (a, b)
function H.pasek(ekran, x, y, a, b, od, za, sz, f, k, j) local X, Y = ekran(x, y) a, b = a * .7071, b * .7071 O.pasmo(X, Y, a + b, a - b, od, za, sz, f, k, j) end
-- ---------- zalana podłoga: romby 3 na 3 klocki kładzione od razu na obraz (kopiowanie wierszy), więc cała arena kosztuje tyle co kilka duszków ----------
-- H.plyn(barwa, jasna, ciemna, plama) robi zestaw rombów; zestaw(ekran, x, y, r, f, czas, faza) zalewa koło: f 0..1 ile już zalane (od środka), opcja gdzie(dx, dy) zwraca false tam, gdzie sucho
function H.plyn(k, kj, kc, kp, wys)
	local KAF, W, HH = nil, 90, 54
	local function kaf(typ, f)
		local b = buffer.create(W * HH * 4) local c, cj, cc, cp = O.c(k), O.c(kj), O.c(kc), O.c(kp or kc)
		for y = 0, HH - 1 do
			local q = 1 - math.abs(y + .5 - HH / 2) / (HH / 2) local a = floor(q * W / 2 + .5)
			for x = W // 2 - a, W // 2 + a - 1 do
				local l = c
				if typ == 9 then l = cc else
					local u, v = (x - 45) / 15, (y - 27) / 9 local e = math.sin(u * 1.5 + typ * 1.7 + f * 2.09) + math.sin(v * 1.7 + u * .8 + typ * 2.3 - f * 2.09) local brz = q * W / 2 - math.abs(x + .5 - 45)
					if brz > 5 then if e > 1.62 then l = cj elseif e > 1.36 then l = (x + y) % 2 == 0 and cj or c elseif e < -1.55 then l = cp elseif e < -1.25 then l = (x + y) % 2 == 0 and cp or c end end
				end
				buffer.writeu32(b, (y * W + x) * 4, l)
			end
		end
		return { col = b, w = W, h = HH }
	end
	return function(ekran, x0, y0, r, f, czas, gdzie, od)
		if f <= 0 then return end
		if not KAF then KAF = { [9] = { [0] = kaf(9, 0) } } for t = 0, 3 do KAF[t] = {} for i = 0, 2 do KAF[t][i] = kaf(t, i) end end end
		local n = math.ceil(r / 3) local fr = floor(czas * 4)
		for spod = 1, 2 do for j = -n, n do for i = -n, n do
			local a, b = i * 3, j * 3 local d = sqrt(a * a + b * b)
			if d < r and d <= r * f and d >= (od or 0) and (not gdzie or gdzie(a, b)) then
				local X, Y = ekran(x0 + a, y0 + b) X, Y = floor(X - O.cx) - 45, floor(Y - O.cy) - 27
				if X > -W and Y > -HH and X < O.FW and Y < O.FH + 6 then if spod == 1 then O.plat(KAF[9][0], X, Y + 3) else local t = (i * 7 + j * 3) % 4 O.plat(KAF[t][(fr + i + j * 2) % 3], X, Y - (wys or 2)) end end
			end
		end end end
	end
end
return H
