--!native
--!optimize 2
-- Skladak: z układu (Losuj.luau), krajobrazu (Krajobraz.luau) i atlasu rzeczy (dane/atlasN) składa planszę krainy leśnej, piksel po pikselu, tak jak dawniej robił to Blender z drukiem.
-- Praca dzieli się na kawałki: Sl.zacznij(n, ziarno) oddaje zadanie, Sl.rob(z, ile sekund) posuwa je do przodu, a gotowe ma z.w = { w, h, kol, wys, znak, kolizje, pal, obs, u = układ }.
local Lo, K = require(script.Parent.Losuj), require(script.Parent.Krajobraz)
local Enc = game:GetService("EncodingService")
local Sl = {}
local floor, max, min, abs, sin, cos, sqrt, ceil = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.sqrt, math.ceil
local ru8, wu8, ru16, ri16, fill = buffer.readu8, buffer.writeu8, buffer.readu16, buffer.readi16, buffer.fill
local MG = 12 -- ile klocków lasu dookoła układu
-- ---------- atlas ----------
local ATL = {}
-- atlasy dalszych stref (atlaspus1, atlassre2…) dosyła serwer, tak jak plansze (Obraz.luau podmienia Sl.czesc)
function Sl.czesc(f, k) return f:WaitForChild(k) end
function Sl.atlas(n) return "atlas" .. (K[n] and K[n].atlas or n:sub(1, 3) == "las" and n:sub(4) or n) end
local function atlas(n)
	n = K[n] and K[n].atlas or n:sub(1, 3) == "las" and n:sub(4) or n -- trzy poziomy krainy mają wspólny atlas
	local a = ATL[n]
	if a then return a end
	table.clear(ATL) -- w pamięci zostaje tylko atlas ostatniej krainy
	local f = script.Parent.dane:WaitForChild("atlas" .. n)
	local d = require(f)
	local function w(k) local t = {} for i = 1, d.czesci[k] do t[i] = require(Sl.czesc(f, k .. i)) end return Enc:DecompressBuffer(Enc:Base64Decode(buffer.fromstring(table.concat(t))), Enum.CompressionAlgorithm.Zstd) end
	a = { d = d, px = w("rzeczy"), pal = w("paleta"), cien = w("cien") }
	ATL[n] = a
	return a
end
-- światło poziomu (rano, wieczór, noc…): odcien = { barwa, moc 0..1, jasność }; tusz i papier zostają, więc kreska jest wszędzie taka sama
local Pal, Rys = require(script.Parent.Paleta), require(script.Parent.Rysik)
local function odcien(at, o)
	if not o then return at.pal end
	local p, b, m, j = buffer.create(buffer.len(at.pal)), Rys.hx(o[1]), o[2], o[3] or 1
	buffer.copy(p, 0, at.pal)
	local sr = (b[1] + b[2] + b[3]) / 3
	local stale = {} for _, k in { "tusz", "papier" } do local h = Rys.hx(Pal[k]) stale[h[1] * 65536 + h[2] * 256 + h[3]] = true end
	for i = 0, buffer.len(p) - 3, 3 do
		local r, g_, b_ = ru8(p, i), ru8(p, i + 1), ru8(p, i + 2)
		if not stale[r * 65536 + g_ * 256 + b_] then
			for q, v in { r, g_, b_ } do wu8(p, i + q - 1, min(255, max(0, floor((v * (1 - m) + v * b[q] / sr * m) * j + .5)))) end
		end
	end
	return p
end
-- ---------- romb jednego klocka: 30 na 18 pikseli ----------
local SZ, SZN, SZP = {}, {}, {} -- połowa szerokości wiersza -9..8, wiersza pod nim i nad nim
for d = 0, 8 do local h = floor(15 * (1 - (d + .5) / 9) + .5) SZ[d] = h SZ[d - 9] = 15 - h end
for d = -9, 8 do SZN[d], SZP[d] = SZ[d + 1] or 0, SZ[d - 1] or 0 end

-- oddech = miejsce, w którym można przerwać i dokończyć w następnej klatce
local function praca(n, ziarno, wyn, oddech)
	local u = Lo.uklad(n, ziarno)
	assert(u, "brak układu")
	local at = atlas(n)
	oddech()
	local d_, px, B = at.d, at.px, K[n]
	local rz = d_.rz
	local g = Random.new(ziarno + 1)
	local KOL, WIER = u.kol, u.wier
	local SX, SY = KOL * 2, WIER * 2
	local W, H = KOL * 4 + 2 * MG, WIER * 4 + 2 * MG
	local MW, MH = (KOL + WIER) * 60 + 60, (KOL + WIER) * 36 + 184
	local N = W * H
	local function sw(i, j) return i * 4 + 2 - SX, SY - j * 4 - 2 end -- kratka układu na klocki świata
	-- ---------- klocki podłogi ----------
	-- numer klocka: a * H + b, a rośnie z x, b z y
	local zn, pol, chod = table.create(N, 32), table.create(N, 0), table.create(N, 0)
	zn[0], pol[0], chod[0] = 32, 0, 0
	local ZN = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJ"
	local wodT = table.create(N, 0) wodT[0] = 0
	for j = 0, WIER - 1 do for i = 0, KOL - 1 do
		local z = u[j + 1]:byte(i + 1)
		if z ~= 32 then
			local l = ZN:find(u.pok[j + 1]:sub(i + 1, i + 1), 1, true) or 0
			for a = MG + i * 4, MG + i * 4 + 3 do for b = MG + (WIER - 1 - j) * 4, MG + (WIER - 1 - j) * 4 + 3 do local q = a * H + b zn[q], pol[q], chod[q] = z, l, 1 if z == 126 then wodT[q] = 1 end end end
		end
	end end
	local function rozmyj(m)
		local t = table.create(N, 0) t[0] = 0
		for _ = 1, 3 do
			for q = H, N - H - 1 do t[q] = (m[q - H] + m[q] + m[q + H]) / 3 end
			for q = H, N - H - 1 do m[q] = (t[q - 1] + t[q] + t[q + 1]) / 3 end
		end
		return m
	end
	local f1, f2, f3, f4 = g:NextNumber(0, 6.28), g:NextNumber(0, 6.28), g:NextNumber(0, 6.28), g:NextNumber(0, 6.28)
	local szum = table.create(N, 0)
	for a = 0, W - 1 do for b = 0, H - 1 do szum[a * H + b] = (sin(a * .31 + f1) * sin(b * .27 + f2) + sin(a * .57 + b * .21 + f3) * .7 + sin(b * .63 - a * .17 + f4) * .6) / 2.3 end end
	local rc, rw = rozmyj(table.move(chod, 0, N - 1, 0, table.create(N, 0))), rozmyj(wodT)
	local podl, woda = table.create(N, false), table.create(N, false)
	podl[0], woda[0] = false, false
	for q = 0, N - 1 do
		if chod[q] == 1 and rc[q] + .14 * szum[q] > .5 then podl[q] = true woda[q] = rw[q] + .1 * szum[q] > .42 and (zn[q] == 126 or zn[q] == 46) end
	end
	-- D = ile klocków do podłogi, DW = ile klocków z podłogi do ściany (woda liczy się jak ściana), HM = jak wysoka rzecz może tu stać, żeby nie zasłonić podłogi za nią
	local function odl(m, dal)
		local d, kol, a = table.create(N, dal), {}, 1
		for q = 0, N - 1 do if m(q) then d[q] = 0 kol[#kol + 1] = q else d[q] = dal end end
		while kol[a] do
			local q = kol[a] a += 1
			local v = d[q] + 1
			if v < dal then for _, k in { 1, -1, H, -H } do local r = q + k if r >= 0 and r < N and d[r] > v then d[r] = v kol[#kol + 1] = r end end end
		end
		return d
	end
	local D = odl(function(q) return podl[q] end, 10)
	local DW = odl(function(q) return not podl[q] or woda[q] end, 12)
	local HM = table.create(N, 0) HM[0] = 0
	for a = 0, W - 1 do for b = 0, H - 1 do
		local q = a * H + b
		local h = 30
		if podl[q] then h = 0 else for s = 1, 24 do local r = q - s * H + s if a - s < 0 or b + s >= H then break end if podl[r] then h = s * 1.06 + .75 break end end end
		HM[q] = h
	end end
	-- numer polany także dla drzew obok
	local nrp = {} for q = 0, N - 1 do nrp[q] = pol[q] end
	do local kol, a = {}, 1 for q = 0, N - 1 do if nrp[q] > 0 then kol[#kol + 1] = q end end
		local kr = {}
		while kol[a] do local q = kol[a] a += 1 local v = (kr[q] or 0) + 1 if v <= 12 then for _, k in { 1, -1, H, -H } do local r = q + k if r >= 0 and r < N and nrp[r] == 0 then nrp[r] = nrp[q] kr[r] = v kol[#kol + 1] = r end end end end end
	oddech()
	-- ---------- odległość od szlaków, sale w klockach ----------
	local odc = {}
	for _, l in u.szlak do for i = 1, #l - 1 do local x0, y0 = sw(l[i][1], l[i][2]) local x1, y1 = sw(l[i + 1][1], l[i + 1][2]) odc[#odc + 1] = { x0, y0, x1 - x0, y1 - y0 } end end
	local SZL = table.create(N, 99) SZL[0] = 99
	for q = 0, N - 1 do
		if podl[q] then
			local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
			local naj = 1e9
			for _, o in odc do
				local px_, py_ = x - o[1], y - o[2]
				local t = max(0, min(1, (px_ * o[3] + py_ * o[4]) / (o[3] * o[3] + o[4] * o[4] + 1e-9)))
				local ex, ey = px_ - t * o[3], py_ - t * o[4]
				naj = min(naj, ex * ex + ey * ey)
			end
			SZL[q] = sqrt(naj) + .7 * sin(x * .55 + y * .2) + .5 * sin(y * .7 - x * .3)
		end
	end
	local sale, boss = {}, nil
	for _, s in u.sale do local x, y = sw(floor(s.x + .5), floor(s.y + .5)) local q = { x = x, y = y, r = s.r * 4, l = s.l, rodz = s.rodz, jez = s.jez } sale[s.l] = q if s.rodz == "boss" then boss = q end end
	local los = function() return g:NextNumber() end
	-- tematy polan w losowej kolejności
	local kolej = {} for i = 1, #B.tematy do kolej[i] = i end g:Shuffle(kolej)
	do local i = 0 for _, s in u.sale do local q = sale[s.l] if q.rodz == "boss" then q.t = B.arena elseif q.rodz == "mala" then i += 1 q.t = B.tematy[kolej[(i - 1) % #kolej + 1]] elseif q.rodz == "start" then q.t = { luz = B.tematy[kolej[#kolej]].luz } else q.t = B.duza end end end
	-- smugi światła w starym lesie
	local smugi = {} for _, s in sale do if s.rodz == "mala" and los() < .5 then smugi[#smugi + 1] = s end end
	local function smuga(x, y)
		for _, s in smugi do local a, b = (x - s.x) * .4 + (y - s.y) * .915, (x - s.x) * .915 - (y - s.y) * .4 for q = 0, 2 do local w = b - (q - 1) * 3.1 if abs(w) < (q % 2 == 1 and .95 or .6) and abs(a + q * 1.7 - 2) < 4.6 - q * .7 then return true end end end
		return false
	end
	-- ---------- rzeczy: lista tego, co stoi na planszy ----------
	local rzeczy, swiatla = {}, {}
	wyn.gdzie = {} -- [duża rzecz za polaną] = lista miejsc, gdy coś się na niej rusza (skrzydła wiatraka)
	local KO = buffer.create(115600) -- kolizje 340 na 340 po pół klocka od -85
	local siatka = {} -- zajęte miejsca: { x, y, promień }
	local function komorka(x, y) return floor(x / 6 + 100) * 1000 + floor(y / 6 + 100) end
	local function zajmij(x, y, r) local k = komorka(x, y) local t = siatka[k] if not t then t = {} siatka[k] = t end t[#t + 1] = { x, y, r } end
	local function wolne(x, y, r)
		local k = komorka(x, y)
		for i = -2, 2 do for j = -2, 2 do local t = siatka[k + i * 1000 + j] if t then for _, o in t do local a, b, c = o[1] - x, o[2] - y, o[3] + r if a * a + b * b < c * c then return false end end end end end
		return true
	end
	local function blok(x, y) local a, b = floor(x + SX) + MG, floor(y + SY) + MG if a < 0 or b < 0 or a >= W or b >= H then return -1 end return a * H + b end
	local function polow(x, y) x, y = floor(x * 2 + .5), floor(y * 2 + .5) if (x + y) % 2 ~= 0 then y += 1 end return x / 2, y / 2 end
	local function koli(o, dod) -- wpisuje kolizje rzeczy do siatki
		local i0, j0 = floor((o.x + 85) * 2 + .5), floor((o.y + 85) * 2 + .5)
		for _, k in o.t[6] do local j = j0 + k[1] if j >= 0 and j < 340 then for i = max(0, i0 + k[2]), min(339, i0 + k[3]) do local q = j * 340 + i if dod or ru8(KO, q) < k[4] then wu8(KO, q, k[4]) end end end end
	end
	local function daj(nazwa, x, y, wariant, luzna) -- luzna = można ją zdjąć, gdyby zatkała przejście
		local l = rz[nazwa]
		if not l then return nil end
		x, y = polow(x, y)
		local t = l[wariant and (wariant - 1) % #l + 1 or g:NextInteger(1, #l)]
		local o = { t = t, x = x, y = y, luzna = luzna, l = nrp[blok(x, y)] or 0 }
		rzeczy[#rzeczy + 1] = o
		return o
	end
	local function promien(nazwa) local r = 0 for _, t in rz[nazwa] or {} do r = max(r, t[5]) end return r end
	-- miejsca znaków układu zostają wolne
	for j = 0, WIER - 1 do for i = 0, KOL - 1 do
		local z = u[j + 1]:sub(i + 1, i + 1)
		if z ~= " " and z ~= "." and z ~= "~" then local x, y = sw(i, j) zajmij(x, y, (z == "S" or z == "M" or z == "B") and 3.4 or (z == "E" or z == "A") and 5 or ("NCHQkL"):find(z, 1, true) and 3 or 1.9) end
	end end
	local wej = u.start and sale[u.start]
	daj("wejscie", wej.x, wej.y, 1) for _, q in { { -5, 2 }, { 5, 2 }, { -5, 0 }, { 5, 0 }, { 0, -3 }, { 0, 3 } } do zajmij(wej.x + q[1], wej.y + q[2], 1.6) end
	-- pola po kolei: klocki każdej polany
	local klocki = {}
	for q = 0, N - 1 do if podl[q] and not woda[q] then local l = pol[q] klocki[l] = klocki[l] or {} table.insert(klocki[l], q) end end
	local wszystkie = {}
	for l, t in klocki do for _, q in t do wszystkie[#wszystkie + 1] = q end end
	local function przyScianie(nazwa, lista, ile, od) -- rzecz z kolizją: przy samej ścianie i poza szlakiem
		local l = rz[nazwa]
		if not l or not lista or #lista == 0 then return end
		local k = 0
		for _ = 1, ile * 70 do
			if k >= ile then break end
			local w = g:NextInteger(1, #l)
			local r = l[w][5]
			local q = lista[g:NextInteger(1, #lista)]
			local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
			if DW[q] >= r * .7 and DW[q] <= r + 2.2 and SZL[q] > r + 2.6 and wolne(x, y, max(r, .6) + (od or 0) * .5) then daj(nazwa, x, y, w, true) zajmij(x, y, max(r, .6) + (od or 0) * .5) k += 1 end
		end
	end
	local function luzem(nazwa, lista, ile, od)
		local l = rz[nazwa]
		if not l or not lista or #lista == 0 then return end
		local k = 0
		for _ = 1, ile * 12 do
			if k >= ile then break end
			local w = g:NextInteger(1, #l)
			if l[w][5] > 0 then return przyScianie(nazwa, lista, ile, od) end
			local q = lista[g:NextInteger(1, #lista)]
			local x, y = q // H - MG - SX + g:NextNumber(), q % H - MG - SY + g:NextNumber()
			if DW[q] >= 1 and wolne(x, y, od * .5) then daj(nazwa, x, y, w) zajmij(x, y, min(.6, od * .5)) k += 1 end
		end
	end
	local function zaPolana(nazwa, s) -- duża rzecz w ścianie lasu, za polaną, żeby niczego nie zasłoniła
		local l = rz[nazwa]
		if not l then return end
		local w = g:NextInteger(1, #l)
		local h, r = l[w][4], max(2, l[w][5])
		local naj, jak = nil, 1e9
		for q = 0, N - 1 do
			if D[q] >= r * .8 and D[q] < 10 and nrp[q] == s.l and HM[q] >= h * .92 then
				local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
				local dx, dy = x - s.x, y - s.y
				local kat = (dy - dx) / (sqrt(dx * dx + dy * dy) + .01) -- 1.41 = prosto w górę ekranu
				local v = D[q] * 2 - kat * 6 + g:NextNumber(0, 1.5)
				if kat > .5 and v < jak and wolne(x, y, r + .6) then naj, jak = { x, y }, v end
			end
		end
		if naj then local o = daj(nazwa, naj[1], naj[2], w) wyn.gdzie[nazwa] = wyn.gdzie[nazwa] or {} table.insert(wyn.gdzie[nazwa], { o.x, o.y }) zajmij(naj[1], naj[2], r + .8) for s_ = 1, 4 do zajmij(naj[1] + (r * .6 + s_ * 1.3), naj[2] - (r * .6 + s_ * 1.3), min(r, 2.6)) end end -- przed nią nie rosną drzewa
	end
	for _, s in sale do
		if s.jez then
			local k = B.jezioro[g:NextInteger(1, max(1, #B.jezioro))]
			-- na najszerszej wodzie tej polany, byle nie przy grobli
			local naj, jak = nil, promien(k or "") + .6
			for q = H, N - H - 1 do
				if k and woda[q] and pol[q] == s.l then
					local d = 0
					for r = 1, 7 do if woda[q + r] and woda[q - r] and woda[q + r * H] and woda[q - r * H] then d = r else break end end
					if d > jak then naj, jak = q, d end
				end
			end
			if naj then local x, y = naj // H - MG - SX + .5, naj % H - MG - SY + .5 daj(k, x, y) zajmij(x, y, promien(k) + 1) end
		end
	end
	local tron = nil
	if boss and B.arena.tron then tron = daj("tron", boss.x - 13.5, boss.y + 13.5, 1) zajmij(boss.x - 13.5, boss.y + 13.5, 6) end
	for l, s in sale do
		if s.t then
			for _, k in s.t.krag or {} do for i = 0, k[3] - 1 do local a = (i + (k[3] < 20 and .5 or 0)) * 2 * math.pi / k[3] local x, y = s.x + cos(a) * k[2], s.y + sin(a) * k[2] local q = blok(x, y) if q >= 0 and podl[q] and not woda[q] and (promien(k[1]) == 0 or SZL[q] > promien(k[1]) + 1.8) then daj(k[1], x, y, i + 1) if k[2] < 16 then zajmij(x, y, .5) end end end end
			for _, k in s.t.tyl or {} do zaPolana(k, s) end
			if not s.jez then for _, k in s.t.mur or {} do przyScianie(k[1], klocki[l], k[2], 0) end end
		end
	end
	for _, k in B.sciany do przyScianie(k[1], wszystkie, k[2], k[3]) end
	for l, s in sale do if s.t then for _, k in s.t.luz or {} do luzem(k[1], klocki[l], k[2], 1.2) end end end
	local bezAreny = {} for _, q in wszystkie do if not boss or pol[q] ~= boss.l then bezAreny[#bezAreny + 1] = q end end
	for _, k in B.luz do luzem(k[1], bezAreny, k[2], k[3]) end
	oddech()
	-- woda: lilie i trzciny przy brzegu
	local mokro = {}
	for q = H, N - H - 1 do
		if woda[q] then
			local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
			for _, k in B.naWodzie or {} do if los() < k[2] and wolne(x, y, .8) then daj(k[1], x, y) zajmij(x, y, 1) break end end
		elseif podl[q] and (woda[q + 1] or woda[q - 1] or woda[q + H] or woda[q - H]) then
			mokro[q] = true
			local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
			local b, r = B.brzeg, los()
			if b and wolne(x, y, .3) then if r < b[2] then daj(b[1], x, y) elseif b[3] and r < b[2] + b[4] then daj(b[3], x, y) end end
		end
	end
	-- ---------- ściana lasu ----------
	local kand = {}
	for a = 2, W - 3 do for b = 2, H - 3 do local q = a * H + b if D[q] >= 1 and D[q] <= 7 then kand[#kand + 1] = q end end end
	g:Shuffle(kand)
	local pole = {} -- [polana] = łan zamiast drzew
	for l, s in sale do if s.t and s.t.pole then pole[l] = s.t.pole elseif s.rodz == "boss" and B.areny then pole[l] = B.areny end end
	for _, q in kand do
		local p = pole[nrp[q]]
		if p and D[q] <= 6 then
			local a, b = q // H, q % H
			if a % 2 == 0 and b % 2 == 0 then
				local x, y = a - MG - SX + 1, b - MG - SY + 1
				local wol = not podl[q + 1] and not podl[q + H] and not podl[q + H + 1]
				local h = min(HM[q], HM[q + 1], HM[q + H], HM[q + H + 1])
				if wol and h > 1.7 and wolne(x, y, .8) then daj(p == "kuku" and h > 2.8 and "kuku" or "zboze", x, y) zajmij(x, y, 1) end
			end
		end
	end
	local DZ, NI = rz.drzewo, rz.niski
	for _, q in kand do
		if D[q] < 2 then continue end
		local h = 30
		for a = -2, 2 do for b = -2, 2 do local v = HM[q + a * H + b] if v and v > 0 and v < h then h = v end end end
		if h < B.prog then continue end
		local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
		if not wolne(x, y, B.rozstaw / 2) then continue end
		local w = g:NextInteger(1, #DZ)
		for _ = 1, #DZ do if DZ[w][4] <= h + 1.2 then break end w = w % #DZ + 1 end
		if DZ[w][4] <= h + 1.2 then daj("drzewo", x, y, w) zajmij(x, y, B.rozstaw / 2) end
	end
	table.sort(kand, function(a, b) if D[a] ~= D[b] then return D[a] < D[b] end return a < b end)
	for _, q in kand do
		local d = D[q]
		local x, y = q // H - MG - SX + .5, q % H - MG - SY + .5
		local r = d < 3 and .72 or 1
		if d > 4 and los() < .5 or not wolne(x, y, r) then continue end
		local w, h = g:NextInteger(1, #NI), max(1.15, HM[q])
		for _ = 1, #NI do if NI[w][4] <= h then break end w = w % #NI + 1 end
		daj("niski", x, y, w) zajmij(x, y, r)
	end
	oddech()
	-- ---------- kolizje i sprawdzenie, czy wszędzie da się dojść ----------
	local function licz()
		fill(KO, 0, 0)
		for _, o in rzeczy do if not o.nie then koli(o) end end
		for j = 0, 339 do for i = 0, 339 do
			local q = blok((i + .5) / 2 - 85, (j + .5) / 2 - 85)
			if q < 0 or not podl[q] then wu8(KO, j * 340 + i, 2) elseif woda[q] and ru8(KO, j * 340 + i) == 0 then wu8(KO, j * 340 + i, 1) end
		end end
	end
	local function zle() -- kratki, na które nie da się wejść
		local o, kol, a = buffer.create(115600), {}, 1
		local s = floor((wej.y - .6 + 85) * 2) * 340 + floor((wej.x + .8 + 85) * 2)
		if ru8(KO, s) ~= 0 then return { { wej.x, wej.y } } end
		kol[1] = s wu8(o, s, 1)
		while kol[a] do local q = kol[a] a += 1 for _, k in { 1, -1, 340, -340 } do local r = q + k if ru8(o, r) == 0 and ru8(KO, r) == 0 then wu8(o, r, 1) kol[#kol + 1] = r end end end
		local l = {}
		for j = 0, WIER - 1 do for i = 0, KOL - 1 do
			local z = u[j + 1]:sub(i + 1, i + 1)
			if z ~= " " and z ~= "~" then
				local x, y = sw(i, j)
				local ile = 0
				for a_ = -2, 1 do for b_ = -2, 1 do ile += ru8(o, floor((y + 85) * 2 + b_) * 340 + floor((x + 85) * 2 + a_)) end end
				-- pod znakiem układu ma być całkiem wolno, na zwykłej kratce wystarczy, że da się na nią wejść
				if ile < (z == "." and 1 or ("SMBEA"):find(z, 1, true) and 9 or 4) and not (tron and (x - tron.x) ^ 2 + (y - tron.y) ^ 2 < 64) then
					-- narożne kratki polan i tak zarastają: liczą się te, z których jest podłoga
					local c = blok(x, y) if z ~= "." or podl[c] and DW[c] > 2 then l[#l + 1] = { x, y } end
				end
			end
		end end
		return l
	end
	for runda = 1, 6 do
		licz()
		local l = zle()
		if #l == 0 then break end
		wyn.zdjete = (wyn.zdjete or 0) + #l
		for _, o in rzeczy do if o.luzna and not o.nie then for _, k in l do if (o.x - k[1]) ^ 2 + (o.y - k[2]) ^ 2 < (4 + runda * 2) ^ 2 then o.nie = true break end end end end
		if runda == 6 then wyn.zle = l end
	end
	oddech()
	-- ---------- ziemia ----------
	local NP = MW * MH
	local kol, wys, znak, pl = buffer.create(NP), buffer.create(NP), buffer.create(NP), buffer.create(NP)
	local far, ink = d_.zie, d_.tusz
	local nazwa, typ = table.create(N), table.create(N, 0)
	typ[0] = 0
	local q_ = { los = los }
	for q = 0, N - 1 do
		if D[q] > 8 then continue end
		local a, b = q // H, q % H
		local x, y = a - MG - SX + .5, b - MG - SY + .5
		q_.l, q_.k, q_.s, q_.pole = nrp[q], (floor(x + 200) // 2 + floor(y + 200) // 2) % 2, szum[q], pole[nrp[q]]
		if woda[q] then nazwa[q], typ[q] = B.woda and B.woda[g:NextInteger(1, #B.woda)] or nil, 2
		elseif podl[q] then
			local s = sale[q_.l]
			q_.sz, q_.dw, q_.mokro, q_.r, q_.rd = SZL[q], DW[q], mokro[q], nil, nil
			if s then local dx, dy = x - s.x, y - s.y local r = sqrt(dx * dx + dy * dy) if s.rodz == "boss" then q_.r, q_.dx, q_.dy = r, dx, dy elseif #s.rodz == 1 then q_.rd = r end end
			q_.smuga = B.smugi and smuga(x, y)
			nazwa[q], typ[q] = B.zie(x, y, q_)
		else nazwa[q], typ[q] = B.spod(x, y, q_), 0 end
	end
	local function wiersz(y, x0, x1, k, h, z, p)
		if y < 0 or y >= MH then return end
		x0, x1 = max(0, x0), min(MW, x1)
		local c, r = x1 - x0, y * MW + x0
		if c <= 0 then return end
		fill(kol, r, k, c) fill(wys, r, h, c) fill(znak, r, z, c) fill(pl, r, p, c)
	end
	local function kreska(y, x0, x1, k, z) if y >= 0 and y < MH and x0 >= 0 and x1 <= MW and x1 > x0 then fill(kol, y * MW + x0, k, x1 - x0) if z then fill(znak, y * MW + x0, 0, x1 - x0) end end end
	local function klocek(q, wod)
		local f = far[nazwa[q]]
		if not f then return end
		local a, b = q // H, q % H
		local x, y = a - MG - SX + .5, b - MG - SY + .5
		local X, Y = MW // 2 + floor(x + y + .5) * 15, MH // 2 - floor(y - x + .5) * 9 + (wod and 8 or 0)
		local p, h, z = nrp[q], wod and 9 or 16, wod and 5 or 1
		local f0, f1_ = f[1], f[2]
		for d = -9, 8 do
			local s = SZ[d]
			wiersz(Y + d, X - s, X + s, f0, h, z, p)
			if d < 0 then local r = SZP[d] kreska(Y + d, X - s, X - min(r, s - 1), f1_) kreska(Y + d, X + min(r, s - 1), X + s, f1_) else kreska(Y + d, X - s, X - s + 1, f1_) end
		end
		if wod then return end
		-- czarna kreska na granicy rodzajów podłoża
		local t = typ[q]
		local function wyzej(r) return D[r] and D[r] <= 8 and typ[r] > t end
		if wyzej(q - H) then for d = -9, -1 do kreska(Y + d, X - SZ[d], X - min(SZP[d], SZ[d] - 1), ink, true) end end
		if wyzej(q + 1) then for d = -9, -1 do kreska(Y + d, X + min(SZP[d], SZ[d] - 1), X + SZ[d], ink, true) end end
		if wyzej(q + H) then for d = 0, 8 do kreska(Y + d, X + min(SZN[d], SZ[d] - 1), X + SZ[d], ink, true) end end
		if wyzej(q - 1) then for d = 0, 8 do kreska(Y + d, X - SZ[d], X - min(SZN[d], SZ[d] - 1), ink, true) end end
	end
	local function burta(q) -- bok lądu nad wodą
		if podl[q] or true then
			local pr, le = woda[q + H], woda[q - 1]
			if not (pr or le) then return end
			local f = far[nazwa[q]]
			if not f then return end
			local a, b = q // H, q % H
			local x, y = a - MG - SX + .5, b - MG - SY + .5
			local X, Y, p = MW // 2 + floor(x + y + .5) * 15, MH // 2 - floor(y - x + .5) * 9, nrp[q]
			for d = 0, 8 do for s = 1, 8 do
				if pr then wiersz(Y + d + s, X + SZN[d], X + SZ[d], f[4], 12, 0, p) end
				if le then wiersz(Y + d + s, X - SZ[d], X - SZN[d], s % 3 == 0 and ink or f[4], 12, 0, p) end
			end end
		end
	end
	for q = 0, N - 1 do if woda[q] and D[q] <= 8 then klocek(q, true) end end
	for q = 0, N - 1 do if not woda[q] and D[q] <= 8 and nazwa[q] and (woda[q + H] or woda[q - 1]) then burta(q) end end
	oddech()
	for q = 0, N - 1 do if not woda[q] and D[q] <= 8 and nazwa[q] then klocek(q, false) end if q % 6000 == 0 then oddech() end end
	oddech()
	-- źdźbła na trawie i kropki na ścieżce
	local traw, krop = d_.trawka, d_.kropka
	for q = 0, N - 1 do
		if D[q] > 8 or woda[q] or not nazwa[q] then continue end
		local a, b = q // H, q % H
		local x, y = a - MG - SX + .5, b - MG - SY + .5
		local X, Y = MW // 2 + floor(x + y + .5) * 15, MH // 2 - floor(y - x + .5) * 9
		if typ[q] == 0 then
			if los() < .3 then
				local cx, cy = X + g:NextInteger(-7, 7), Y + g:NextInteger(-1, 4)
				local r = cy * MW + cx
				if r > MW * 6 and r < NP - MW and ru8(znak, r) == 1 then for i = 0, 3 do wu8(kol, r - i * MW, traw) if i < 2 then wu8(kol, r - i * MW - 2, traw) wu8(kol, r - i * MW + 2, traw) end end end
			end
		elseif sin(X * .021 + 1) * sin(Y * .037 + 2) + .6 * sin(X * .05 + Y * .03) > .25 then
			for yy = Y - 6, Y + 6 do local k = yy % 4 if k == 0 or k == 2 then for xx = X - 9 + (k - (X - 9)) % 4, X + 9, 4 do if abs(xx - X) / 15 + abs(yy - Y) / 9 < .85 then local r = yy * MW + xx if r > 0 and r < NP and ru8(znak, r) == 1 then wu8(kol, r, krop) end end end end end
		end
	end
	-- plamy światła: raster na ziemi pod lampami
	local wsw = {} -- [zwykła farba] = ta sama w świetle
	for _, f in far do wsw[f[1]] = f[3] end
	for _, o in rzeczy do if not o.nie then for _, s in o.t[7] do swiatla[#swiatla + 1] = { o.x + s[1], o.y + s[2], s[3], s[4] } end end end
	for i, s in swiatla do
		local X, Y, r, f = MW / 2 + (s[1] + s[2]) * 15, MH / 2 - (s[2] - s[1]) * 9, s[3], s[4]
		local rx, ry = r * 15 * 1.42, r * 9 * 1.42
		for y = max(0, floor(Y - ry)), min(MH - 1, ceil(Y + ry)) do for x = max(0, floor(X - rx)), min(MW - 1, ceil(X + rx)) do
			local q = y * MW + x
			if ru8(znak, q) == 1 then
				local a, b = (x - X) / 15, -(y - Y) / 9
				local d = sqrt((a * a + b * b) / 2) / r
				if d < 1 then
					local p4 = x % 4 == 0 and y % 4 == 0
					if p4 or d < .74 and x % 4 == 2 and y % 4 == 2 or d < .5 and x % 2 == 0 and y % 2 == 0 and (x + y) % 4 == 0 then wu8(kol, q, f)
					elseif d < .9 then local w = wsw[ru8(kol, q)] if w then wu8(kol, q, w) end end
				end
			end
		end end
		if i % 8 == 0 then oddech() end
	end
	oddech()
	-- ---------- cienie, potem rzeczy; wyższy piksel jest bliżej kamery, więc kolejność nie ma znaczenia ----------
	local ci = at.cien
	for i, o in rzeczy do
		if o.nie then continue end
		local t = o.t
		local X, Y, p = MW // 2 + floor((o.x + o.y) * 15), MH // 2 - floor((o.y - o.x) * 9), t[1]
		for _ = 1, t[2] do p += 6 + 2 * ru16(px, p + 4) end
		for _ = 1, t[3] do
			local y, x, l = Y + ri16(px, p), X + ri16(px, p + 2), ru16(px, p + 4)
			p += 6
			if y >= 0 and y < MH then
				local r = y * MW
				for x1 = max(0, x), min(MW, x + l) - 1 do
					local q = r + x1
					local z = ru8(znak, q)
					if z % 4 == 1 then wu8(znak, q, z + 2) wu8(kol, q, ru8(ci, ((x1 + y) % 4 == 0 and 256 or 0) + ru8(kol, q))) end
				end
			end
		end
		if i % 150 == 0 then oddech() end
	end
	for i, o in rzeczy do
		if o.nie then continue end
		local t = o.t
		local X, Y, p, nr = MW // 2 + floor((o.x + o.y) * 15), MH // 2 - floor((o.y - o.x) * 9), t[1], o.l
		for _ = 1, t[2] do
			local y, x, l = Y + ri16(px, p), X + ri16(px, p + 2), ru16(px, p + 4)
			p += 6
			if y >= 0 and y < MH then
				local r = y * MW + x
				for k = max(0, -x), min(l, MW - x) - 1 do
					local h, q = ru8(px, p + l + k), r + k
					if h >= ru8(wys, q) then wu8(wys, q, h) wu8(kol, q, ru8(px, p + k)) wu8(znak, q, 0) wu8(pl, q, nr) end
				end
			end
			p += 2 * l
		end
		if i % 60 == 0 then oddech() end
	end
	-- ---------- odcinki polan do zapalania ----------
	local lista, ile = {}, {}
	for k = 1, 36 do lista[k], ile[k] = {}, 0 end
	for y = 0, MH - 1 do
		local r = y * MW
		local x = 0
		while x < MW do
			local k = ru8(pl, r + x)
			local x0 = x
			x += 1
			local k4 = k * 0x01010101
			while x + 4 <= MW and buffer.readu32(pl, r + x) == k4 do x += 4 end
			while x < MW and ru8(pl, r + x) == k do x += 1 end
			if k > 0 and k <= 36 then local l = lista[k] local c = #l l[c + 1], l[c + 2], l[c + 3] = y, x0, x ile[k] += 1 end
		end
		if y % 400 == 0 then oddech() end
	end
	local razem, od, ostatnia = 0, {}, 1
	for k = 1, 36 do od[k] = razem razem += ile[k] if ile[k] > 0 then ostatnia = k end end
	local ob = buffer.create(razem * 6)
	for k = 1, 36 do for i, v in lista[k] do buffer.writeu16(ob, od[k] * 6 + (i - 1) * 2, v) end end
	for k = ostatnia + 1, 36 do ile[k], od[k] = nil, nil end
	wyn.w, wyn.h, wyn.kol, wyn.wys, wyn.znak, wyn.kolizje, wyn.pal, wyn.obs, wyn.u = MW, MH, kol, wys, znak, KO, odcien(at, B.odcien), { b = ob, od = od, ile = ile }, u
	wyn.arena = boss wyn.ileRzeczy = #rzeczy
end
-- obrazki jednej rzeczy z atlasu krainy, w pełnych barwach (otoczenie map w Tlo.luau stoi z tych samych drzew, co sama mapa)
function Sl.sztuki(n, nazwa)
	local at, l = atlas(n), {}
	local px, pal = at.px, at.pal
	for i, t in at.d.rz[nazwa] or {} do
		local p, x0, y0, x1, y1 = t[1], 1e9, 1e9, -1e9, -1e9
		for _ = 1, t[2] do
			local y, x, w = ri16(px, p), ri16(px, p + 2), ru16(px, p + 4)
			x0, y0, x1, y1 = min(x0, x), min(y0, y), max(x1, x + w), max(y1, y + 1)
			p += 6 + 2 * w
		end
		local w, h = x1 - x0, y1 - y0
		local b = buffer.create(w * h * 4)
		p = t[1]
		for _ = 1, t[2] do
			local y, x, ile = ri16(px, p) - y0, ri16(px, p + 2) - x0, ru16(px, p + 4)
			p += 6
			for k = 0, ile - 1 do local f = ru8(px, p + k) * 3 buffer.writeu32(b, (y * w + x + k) * 4, ru8(pal, f) + ru8(pal, f + 1) * 256 + ru8(pal, f + 2) * 65536 + 0xFF000000) end
			p += 2 * ile
		end
		l[i] = { col = b, w = w, h = h, ox = x0, oy = y0 }
	end
	return l
end
function Sl.zacznij(n, ziarno)
	return { n = n, ziarno = ziarno, w = {}, co = nil }
end
-- true = gotowe; bez podanego czasu liczy do samego końca
function Sl.rob(z, sek)
	if z.gotowe then return true end
	if not sek and not z.byl then praca(z.n, z.ziarno, z.w, function() end) z.gotowe = true return true end
	local t = os.clock()
	repeat
		local ok, e
		if z.byl then ok, e = coroutine.resume(z.co) else z.byl = true z.co = coroutine.create(praca) ok, e = coroutine.resume(z.co, z.n, z.ziarno, z.w, coroutine.yield) end
		if not ok then error(e) end
		z.gotowe = coroutine.status(z.co) == "dead"
	until z.gotowe or sek and os.clock() - t > sek
	return z.gotowe
end
return Sl
