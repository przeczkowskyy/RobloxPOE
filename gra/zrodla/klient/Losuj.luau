--!native
--!optimize 2
-- Losuj: układ krainy leśnej z ziarna. To samo ziarno = ta sama mapa u każdego gracza (dlatego są tu tylko zwykłe działania, bez sinusów).
-- Oddaje to samo, co dawne pliki UkladLasN: wiersze znaków i pok (numery polan), a do tego sale i szlaki dla Skladak.luau.
-- Znaki: S wejście, M albo B boss, E strzeżona skrzynia, A ołtarz, C skrzynia, H ukryta skrzynia za murem L, Q zlecenie, k zguba, N gniazdo, h schowek, ~ woda; reszta to grupy z KTO w LasN.luau.
local Lo = {}
local KOL, WIER = 42, 42 -- najwyżej 42: tyle mieści siatka kolizji
Lo.KOL, Lo.WIER = KOL, WIER
local ZN = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJ"
local floor, max, min, abs, sqrt = math.floor, math.max, math.min, math.abs, math.sqrt
-- gr = jak często stoi która grupa, ile = ile grup, N = gniazda, duze = co stoi na dużych okrągłych polanach, staw = ile stawów, jez = polana z jeziorem, bagno = woda między drzewami
Lo.KR = {
	las1 = { gr = { p = 4, f = 3, o = 3, g = 2, s = 3, r = 3, e = 3, b = 4 }, ile = 35, N = 3, boss = "M", duze = "EAE", staw = 1 },
	las2 = { gr = { r = 5, s = 3, p = 4, o = 3, g = 3, e = 2, b = 3, f = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 3, jez = 1, bagno = 9 },
	las3 = { gr = { z = 2, p = 5, t = 2, m = 3, w = 4, s = 3, b = 3, v = 1, j = 3 }, ile = 35, N = 1, boss = "M", duze = "EAE", staw = 0 },
	las4 = { gr = { s = 3, r = 5, e = 3, o = 3, p = 5, b = 3, g = 2, f = 2 }, ile = 35, N = 2, boss = "M", duze = "EAE", staw = 2 },
	las5 = { gr = { b = 3, r = 8, s = 2, p = 4, o = 3, e = 3, f = 1, g = 1 }, ile = 34, N = 3, boss = "B", duze = "EAw", staw = 1 },
}
local DALEKO, DROGA = 25, 44 -- ile kratek w linii prostej i ile drogą dzieli wejście od środka areny bossa
local RB, RD = 5.7, 4.5 -- promień areny bossa i dużych polan (w kratkach)
local function odc(px, py, a, b) -- odległość punktu od odcinka
	local dx, dy = b[1] - a[1], b[2] - a[2]
	local t = math.clamp(((px - a[1]) * dx + (py - a[2]) * dy) / (dx * dx + dy * dy + 1e-9), 0, 1)
	local x, y = px - a[1] - t * dx, py - a[2] - t * dy
	return sqrt(x * x + y * y)
end
local function strona(a, b, c) return (b[1] - a[1]) * (c[2] - a[2]) - (b[2] - a[2]) * (c[1] - a[1]) end
local function krzyz(a, b, c, d) -- czy dwa odcinki się przecinają (wspólny koniec się nie liczy)
	if a == c or a == d or b == c or b == d then return false end
	return strona(a, b, c) * strona(a, b, d) < 0 and strona(c, d, a) * strona(c, d, b) < 0
end
local function probuj(n, g)
	local kr = Lo.KR[n]
	local z, p = {}, {} -- [wiersz * 100 + kolumna] = znak, numer polany
	local function kropka(l, i, j) if i >= 2 and j >= 2 and i < KOL - 2 and j < WIER - 2 and not z[j * 100 + i] then z[j * 100 + i], p[j * 100 + i] = ".", l end end
	local function pole(l, cx, cy, rx, ry, kw)
		for j = floor(cy - ry), math.ceil(cy + ry) do for i = floor(cx - rx), math.ceil(cx + rx) do
			local a, b = abs(i - cx) / (rx + .01), abs(j - cy) / (ry + .01)
			a *= a b *= b if kw then a *= a b *= b end -- kw = bardziej prostokątna
			if a + b <= 1 then kropka(l, i, j) end
		end end
	end
	-- ---------- sale ----------
	local sale = {}
	local function miesci(x, y, r, od)
		if x - r < 2 or y - r < 2 or x + r > KOL - 3 or y + r > WIER - 3 then return false end
		for _, s in sale do local dx, dy = s[1] - x, s[2] - y local d = r + s.r + (s.rodz == "boss" and 2.6 or od) if dx * dx + dy * dy < d * d then return false end end
		return true
	end
	local function sala(x, y, r, rodz) local s = { x, y, r = r, rodz = rodz, l = #sale + 1, st = {} } sale[#sale + 1] = s return s end
	-- arena leży przy brzegu mapy (w rogu albo na środku boku), dzięki temu wejście może być po drugiej stronie
	local bx = ({ RB + 2, KOL - 3 - RB, g:NextNumber(RB + 6, KOL - 7 - RB) })[g:NextInteger(1, 3)]
	local by = g:NextInteger(0, 1) == 0 and math.ceil(RB + 2) or floor(WIER - 3 - RB)
	bx = floor(bx + .5) if g:NextInteger(0, 1) == 0 then bx, by = by, bx end
	sala(bx, by, RB, "boss")
	for q = 1, #kr.duze do
		local naj, ile = nil, -1
		for _ = 1, 80 do
			local x, y = g:NextInteger(6, KOL - 8), g:NextInteger(6, WIER - 8)
			if miesci(x, y, RD, 3.2) then
				local d = 1e9
				for _, s in sale do local dx, dy = s[1] - x, s[2] - y d = min(d, sqrt(dx * dx + dy * dy) - s.r) end
				d = min(d, 13) + g:NextNumber(0, 7) if d > ile then naj, ile = { x, y }, d end
			end
		end
		if not naj then return nil end
		sala(naj[1], naj[2], RD, kr.duze:sub(q, q))
	end
	for q = 1, 1400 do
		if #sale > 24 then break end
		local r = q < 90 and g:NextNumber(3.4, 4) or q < 500 and g:NextNumber(2.8, 3.4) or g:NextNumber(2.3, 2.8)
		local x, y = g:NextNumber(3, KOL - 4), g:NextNumber(3, WIER - 4)
		if miesci(x, y, r, 1.4) then sala(x, y, r, "mala") end
	end
	-- ---------- ścieżki: drzewo łączące wszystko i kilka skrótów, więc są pętle i ślepe końce ----------
	local boss = sale[1]
	local kand = {}
	local function luka(a, b) local dx, dy = a[1] - b[1], a[2] - b[2] return sqrt(dx * dx + dy * dy) - a.r - b.r end
	local function czysto(a, b) for _, s in sale do if s ~= a and s ~= b and odc(s[1], s[2], a, b) < s.r + (s == boss and 3 or 2) then return false end end return true end
	for i = 2, #sale do for j = i + 1, #sale do
		local a, b = sale[i], sale[j]
		local l = luka(a, b)
		if l < 8 and czysto(a, b) then kand[#kand + 1] = { a, b, l * .6 + g:NextNumber(0, 4) + (a.rodz ~= "mala" and 3 or 0) } end
	end end
	table.sort(kand, function(a, b) if a[3] ~= b[3] then return a[3] < b[3] end return a[1].l * 100 + a[2].l < b[1].l * 100 + b[2].l end)
	local gr, dr = {}, {}
	for _, s in sale do gr[s] = s end
	local function kor(s) while gr[s] ~= s do s = gr[s] end return s end
	local function wolna(a, b) for _, d in dr do if krzyz(a, b, d[1], d[2]) then return false end end return true end
	local function polacz(a, b, sz) dr[#dr + 1] = { a, b, sz = sz } a.st[#a.st + 1] = b b.st[#b.st + 1] = a end
	for _, k in kand do local a, b = kor(k[1]), kor(k[2]) if a ~= b and wolna(k[1], k[2]) then gr[a] = b polacz(k[1], k[2], g:NextNumber() < .25 and 3 or 2) end end
	-- polany, do których nic nie prowadzi, wypadają; duże muszą zostać
	local glowna = kor(sale[2])
	for i = 2, #sale do if kor(sale[i]) ~= glowna then if sale[i].rodz ~= "mala" then return nil end sale[i].nie = true end end
	local function kroki(od) local d, kol, a = { [od] = 0 }, { od }, 1 while kol[a] do local s = kol[a] a += 1 for _, q in s.st do if not d[q] then d[q] = d[s] + 1 kol[#kol + 1] = q end end end return d end
	local petle = g:NextInteger(2, 3)
	for _, k in kand do
		if petle == 0 then break end
		if not k[1].nie and not k[2].nie and wolna(k[1], k[2]) and (kroki(k[1])[k[2]] or 0) >= 4 then polacz(k[1], k[2], 2) petle -= 1 end
	end
	-- do bossa prowadzi jedno wejście
	local przed, jak = nil, 1e9
	for _, s in sale do if s.rodz == "mala" and not s.nie then local l = luka(s, boss) if l < 9 and czysto(s, boss) and wolna(s, boss) and l + g:NextNumber(0, 2) < jak then przed, jak = s, l end end end
	if not przed then return nil end
	polacz(przed, boss, 3)
	local d, start = kroki(boss), nil
	for _, s in sale do if s.rodz == "mala" and not s.nie and s ~= przed and s.r >= 2.4 and sqrt((s[1] - boss[1]) ^ 2 + (s[2] - boss[2]) ^ 2) >= DALEKO and (not start or d[s] - #s.st * .5 > d[start] - #start.st * .5) then start = s end end
	if not start or d[start] < 4 then return nil end
	start.rodz = "start"
	-- ---------- rysowanie na kratkach ----------
	for _, s in sale do
		if s.nie then continue end
		if s.rodz == "mala" or s.rodz == "start" then
			local a, b = g:NextNumber(.86, 1.12), g:NextNumber(.86, 1.12)
			pole(s.l, s[1], s[2], s.r * a, s.r * b, g:NextNumber() < .35)
			if s.r > 2.4 then pole(s.l, s[1] + g:NextNumber(-1, 1) * s.r * .5, s[2] + g:NextNumber(-1, 1) * s.r * .5, s.r * .62, s.r * .62) end
		else pole(s.l, s[1], s[2], s.r, s.r) end
	end
	local szlak = {}
	for _, q in dr do
		local a, b = q[1], q[2]
		local l = luka(a, b)
		local w = g:NextNumber(-1, 1) * min(1, l * .3)
		local dx, dy = b[1] - a[1], b[2] - a[2]
		local dl = sqrt(dx * dx + dy * dy)
		local m = { (a[1] + b[1]) / 2 - dy / dl * w, (a[2] + b[2]) / 2 + dx / dl * w }
		if b == boss then m = { (a[1] + b[1]) / 2, (a[2] + b[2]) / 2 } end
		for c = 0, 1 do
			local u, v = c == 0 and a or m, c == 0 and m or b
			local ile = floor(max(abs(v[1] - u[1]), abs(v[2] - u[2])) * 4) + 1
			for k = 0, ile do
				local x, y = u[1] + (v[1] - u[1]) * k / ile, u[2] + (v[2] - u[2]) * k / ile
				for e = 0, q.sz - 1 do for f = 0, q.sz - 1 do kropka((b == boss or c == 0) and a.l or b.l, floor(x - (q.sz - 1) / 2 + e + .5), floor(y - (q.sz - 1) / 2 + f + .5)) end end
			end
		end
		szlak[#szlak + 1] = { { a[1], a[2] }, m, { b[1], b[2] } }
	end
	-- ---------- ślepe zaułki i ukryta komnata ----------
	local ost = #sale
	local kratki = {}
	for j = 2, WIER - 3 do for i = 2, KOL - 3 do local q = j * 100 + i if z[q] and p[q] ~= boss.l and p[q] ~= start.l then kratki[#kratki + 1] = q end end end
	local function pusto(q, d_, b_, od, do_, ile) -- pusty prostokąt przed kratką q
		for s = 1, ile do for w = od, do_ do
			local k = q + d_ * s + b_ * w
			if z[k] or k % 100 < 1 or k % 100 > KOL - 2 or k // 100 < 1 or k // 100 > WIER - 2 then return false end
		end end
		return true
	end
	local function wGranicach(q) return q % 100 >= 2 and q % 100 < KOL - 2 and q // 100 >= 2 and q // 100 < WIER - 2 end
	local slepe, KIER = {}, { { 1, 100 }, { -1, 100 }, { 100, 1 }, { -100, 1 } }
	local function odnoga(ukr)
		for _ = 1, 500 do
			local q, k = kratki[g:NextInteger(1, #kratki)], KIER[g:NextInteger(1, 4)]
			local a, b, dl = k[1], k[2], ukr and 5 or g:NextInteger(3, 6)
			if ukr then
				if wGranicach(q + a * 4 + b) and wGranicach(q + a * 4 - b) and pusto(q, a, b, -2, 2, 5) and p[q] ~= sale[2].l and p[q] ~= sale[3].l and p[q] ~= sale[4].l then
					ost += 1
					z[q + a], p[q + a] = "L", ost
					for s = 2, 4 do for w = -1, 1 do z[q + a * s + b * w], p[q + a * s + b * w] = ".", ost end end
					return { q + a * 4, l = ost }
				end
			elseif z[q + b] and p[q + b] == p[q] and wGranicach(q + a * dl) and wGranicach(q + a * dl + b) and pusto(q, a, b, -1, 2, dl + 1) then
				ost += 1
				for s = 1, dl do for w = 0, 1 do z[q + a * s + b * w], p[q + a * s + b * w] = ".", ost end end
				-- czasem na końcu skręca
				local c = g:NextInteger(0, 1) == 0 and -1 or 1
				local o, e = q + a * dl + (c == 1 and b or 0), q + a * dl
				if dl > 3 and pusto(q + a * (dl - 2), a, b, c == 1 and 2 or -4, c == 1 and 5 or -1, 3) and wGranicach(o + b * c * 2) then for s = 1, 2 do for w = 0, 1 do local x = o + b * c * s - a * w z[x], p[x] = ".", ost end end e = o + b * c * 2 end
				szlak[#szlak + 1] = { { q % 100 + (b == 1 and .5 or 0), q // 100 + (b == 100 and .5 or 0) }, { (q + a * dl) % 100 + (b == 1 and .5 or 0), (q + a * dl) // 100 + (b == 100 and .5 or 0) } }
				return { e, l = ost }
			end
		end
		return nil
	end
	local tajne = odnoga(true)
	if not tajne then return nil end
	for _ = 1, 7 do if ost < 36 then local s = odnoga() if s then slepe[#slepe + 1] = s end end end
	if #slepe < 3 then return nil end
	-- kratki, które sterczą pojedynczo, i tak by zarosły
	local zm = true
	while zm do
		zm = false
		for q, w in z do if w == "." then local s = 0 for _, k in { 1, -1, 100, -100 } do if z[q + k] then s += 1 end end if s < 2 then z[q], p[q] = nil, nil zm = true end end end
	end
	-- ---------- znaki ----------
	local zajete = {}
	local function daj(zn, q) z[q] = zn zajete[#zajete + 1] = q end
	local function sr(s) return floor(s[2] + .5) * 100 + floor(s[1] + .5) end
	local function daleko(q, m) for _, k in zajete do if max(abs(k % 100 - q % 100), abs(k // 100 - q // 100)) < m then return false end end return true end
	daj("S", sr(start)) daj(kr.boss, sr(boss))
	for i = 2, 1 + #kr.duze do daj(sale[i].rodz, sr(sale[i])) end
	local function zalej(mur) -- ile kratek od wejścia
		local d_, kol, a = { [sr(start)] = 0 }, { sr(start) }, 1
		while kol[a] do local q = kol[a] a += 1 for _, k in { 1, -1, 100, -100 } do local w = z[q + k] if w and not d_[q + k] and w ~= "~" and not (mur and w == "L") then d_[q + k] = d_[q] + 1 kol[#kol + 1] = q + k end end end
		return d_
	end
	local function sciezkaObok(q, r) for _, l in szlak do for i = 1, #l - 1 do if odc(q % 100, q // 100, l[i], l[i + 1]) < r then return true end end end return false end
	-- woda: stawy przy brzegach polan, jezioro na jednej z nich (ścieżka zawsze przechodzi przez nie suchą groblą), a na bagnie także rozlewiska między drzewami
	local male = {}
	for _, s in sale do if s.rodz == "mala" and not s.nie and s ~= przed then male[#male + 1] = s end end
	for i = #male, 2, -1 do local j = g:NextInteger(1, i) male[i], male[j] = male[j], male[i] end
	local function nalej(f)
		local zm_ = {}
		for q, w in z do if w == "." and f(q % 100, q // 100, q) then zm_[#zm_ + 1] = q end end
		for _, q in zm_ do z[q] = "~" end
		local d_ = zalej(false)
		for q, w in z do if w ~= "~" and not d_[q] then for _, k in zm_ do z[k] = "." end return 0 end end
		return #zm_
	end
	local jez, stawy = kr.jez or 0, kr.staw
	for _, s in male do
		if jez > 0 and s.r > 2.75 and #s.st < 3 then
			if nalej(function(x, y, q) local a, b = x - s[1], y - s[2] return p[q] == s.l and a * a + b * b < (s.r - .9) ^ 2 and not sciezkaObok(q, 1.25) end) > 3 then jez -= 1 s.jez = true end
		elseif stawy > 0 and s.r > 2.4 then
			local k = KIER[g:NextInteger(1, 4)][1]
			local kx, ky = abs(k) == 1 and k or 0, abs(k) == 100 and k // 100 or 0
			local X, Y, R1 = s[1] + kx * (s.r - .9), s[2] + ky * (s.r - .9), g:NextNumber(1.2, 1.7)
			if nalej(function(x, y, q) local a, b = x - X, y - Y return p[q] == s.l and a * a + b * b < R1 * R1 and not sciezkaObok(q, 1.4) end) > 1 then stawy -= 1 end
		end
	end
	for _ = 1, kr.bagno or 0 do
		local q = kratki[g:NextInteger(1, #kratki)]
		local X, Y, rx, ry = q % 100 + g:NextNumber(-2, 2), q // 100 + g:NextNumber(-2, 2), g:NextNumber(1.6, 2.8), g:NextNumber(1.6, 2.8)
		local nowe = {}
		for j = max(2, floor(Y - ry)), min(WIER - 3, math.ceil(Y + ry)) do for i = max(2, floor(X - rx)), min(KOL - 3, math.ceil(X + rx)) do
			local a, b, k = (i - X) / rx, (j - Y) / ry, j * 100 + i
			if a * a + b * b < 1 and not z[k] then
				local ok = true
				for u = -2, 2 do for v = -2, 2 do local l = p[k + v * 100 + u] if l == boss.l or l == tajne.l then ok = false end end end
				if ok then nowe[#nowe + 1] = k end
			end
		end end
		for _, k in nowe do z[k], p[k] = "~", p[q] end
	end
	local d1, d2 = zalej(true), zalej(false)
	for q, w in z do if w ~= "~" and not d2[q] then return nil end if w ~= "~" and not d1[q] and p[q] ~= tajne.l then return nil end end
	if d1[sr(boss)] < DROGA then return nil end
	-- obok areny nie może być drugiego przejścia: wszystkie kratki przed kratą leżą blisko siebie
	local kra = {}
	for q, l in p do if l == boss.l then for _, k in { 1, -1, 100, -100 } do if p[q + k] and p[q + k] ~= l then kra[#kra + 1] = q + k end end end end
	for _, a in kra do for _, b in kra do if max(abs(a % 100 - b % 100), abs(a // 100 - b // 100)) > 4 then return nil end end end
	if #kra == 0 then return nil end
	-- kandydaci w losowej kolejności
	local wsz = {}
	for j = 2, WIER - 3 do for i = 2, KOL - 3 do local q = j * 100 + i if z[q] == "." and p[q] ~= boss.l and p[q] ~= tajne.l and p[q] ~= start.l then wsz[#wsz + 1] = q end end end
	for i = #wsz, 2, -1 do local j = g:NextInteger(1, i) wsz[i], wsz[j] = wsz[j], wsz[i] end
	local duza = { [sale[2].l] = true, [sale[3].l] = true, [sale[4].l] = true }
	local function sciana(q) return not z[q - 1] or not z[q - 100] end -- ściana w górze ekranu: rzecz stoi pod nią i nic jej nie zasłania
	local function znajdz(war, ocena) local naj, o = nil, -1e9 for _, q in wsz do if z[q] == "." and war(q) then local v = ocena and ocena(q) or 0 if v > o then naj, o = q, v end if not ocena then break end end end return naj end
	daj("H", tajne[1])
	-- skrzynie w ślepych zaułkach, zlecenie blisko wejścia, zguba daleko
	local ileC = 0
	for _, s in slepe do
		if ileC == 3 then break end
		local c = znajdz(function(q) return p[q] == s.l and sciana(q) end, function(q) return -max(abs(q % 100 - s[1] % 100), abs(q // 100 - s[1] // 100)) end)
		if c then daj("C", c) ileC += 1 end
	end
	for _ = ileC + 1, 3 do local c = znajdz(function(q) return sciana(q) and not duza[p[q]] and daleko(q, 5) and not sciezkaObok(q, 1.1) end) if c then daj("C", c) end end
	-- kot rozbija postój przy samej ścieżce, ale poza nią: kto idzie drogą, na pewno go minie
	local mQ = znajdz(function(q) return sciana(q) and not duza[p[q]] and d1[q] > 5 and daleko(q, 3) and not sciezkaObok(q, 1) and sciezkaObok(q, 2.7) end, function(q) return -d1[q] end)
		or znajdz(function(q) return sciana(q) and not duza[p[q]] and d1[q] > 5 and daleko(q, 3) and not sciezkaObok(q, 1) end, function(q) return -d1[q] end)
	if not mQ then return nil end
	daj("Q", mQ)
	local mk = znajdz(function(q) return not duza[p[q]] and daleko(q, 3) and d1[q] > 12 end, function(q) return max(abs(q % 100 - mQ % 100), abs(q // 100 - mQ // 100)) end)
	if not mk then return nil end
	daj("k", mk)
	for _ = 1, kr.N do local q = znajdz(function(q) return not duza[p[q]] and d1[q] > 10 and daleko(q, 4) and not sciezkaObok(q, 1) end) or znajdz(function(q) return not duza[p[q]] and d1[q] > 10 and daleko(q, 3) end) if q then daj("N", q) end end
	local sch = {}
	for od = 6, 3, -1 do for _, q in wsz do
		if #sch >= 8 then break end
		if z[q] == "." and sciana(q) and not duza[p[q]] and not sciezkaObok(q, .8) and daleko(q, 2) then
			local ok = true for _, k in sch do if max(abs(k % 100 - q % 100), abs(k // 100 - q // 100)) < od then ok = false end end
			if ok then daj("h", q) sch[#sch + 1] = q end
		end
	end end
	-- grupy: równo po całej mapie, ale nie przy wejściu i nie na dużych polanach (tam walczy się przy skrzyni i ołtarzu)
	local typy, nazwy = {}, {}
	for t in kr.gr do nazwy[#nazwy + 1] = t end
	table.sort(nazwy)
	for _, t in nazwy do for _ = 1, kr.gr[t] do typy[#typy + 1] = t end end
	for i = #typy, 2, -1 do local j = g:NextInteger(1, i) typy[i], typy[j] = typy[j], typy[i] end
	local gs = {}
	for od = 5, 2, -1 do for _, q in wsz do
		if #gs >= kr.ile then break end
		if z[q] == "." and not duza[p[q]] and d1[q] and d1[q] > 8 then
			local ok = true for _, k in gs do if max(abs(k % 100 - q % 100), abs(k // 100 - q // 100)) < od then ok = false end end
			if ok then gs[#gs + 1] = q z[q] = typy[(#gs - 1) % #typy + 1] end
		end
	end end
	-- ---------- wynik ----------
	local u = { bok = 4, pok = {}, szlak = szlak, sale = {}, kol = KOL, wier = WIER, boss = boss.l, start = start.l, tajne = tajne.l, slepe = {} }
	for j = 0, WIER - 1 do
		local a, b = {}, {}
		for i = 0, KOL - 1 do local q = j * 100 + i a[i + 1] = z[q] or " " b[i + 1] = p[q] and ZN:sub(p[q], p[q]) or " " end
		u[j + 1], u.pok[j + 1] = table.concat(a), table.concat(b)
	end
	for _, s in sale do if not s.nie then u.sale[#u.sale + 1] = { x = s[1], y = s[2], r = s.r, l = s.l, rodz = s.rodz, jez = s.jez } end end
	for _, s in slepe do u.slepe[#u.slepe + 1] = s.l end
	return u
end
-- układ krainy n z ziarna; próbuje, aż wyjdzie dobry (zwykle kilka prób)
function Lo.uklad(n, ziarno)
	local g = Random.new(ziarno)
	for i = 1, 400 do local u = probuj(n, g) if u then u.proby, u.ziarno = i, ziarno return u end end
	return nil
end
-- czy kratka układu u leży bliżej niż r kratek od ścieżki: tam nie stawia się niczego, co zagradza drogę
function Lo.naSzlaku(u, i, j, r)
	for _, l in u.szlak or {} do for k = 1, #l - 1 do if odc(i, j, l[k], l[k + 1]) < r then return true end end end
	return false
end
-- litery, które na mapie już coś znaczą (Losuj, Kampania, Skarby, Zejscia): grupa potworów nie może się tak nazywać
Lo.ZAJETE = "SXCHQkPLEAhMBDUduZGN"
function Lo.jest(n) return Lo.KR[n] ~= nil end
return Lo
