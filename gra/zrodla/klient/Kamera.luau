--!native
--!optimize 2
-- Kamera w krainach: przy ścianie kadr odsuwa się od niej, żeby brzeg ekranu sięgał najwyżej tuż za ścianę, a resztę zajmowała mapa.
-- Co chwilę próbuje kilkudziesięciu przesunięć i liczy, ile w każdym widać pomieszczeń; im więcej, tym mocniej ciągnie w tamtą stronę. Kotek zawsze zostaje z zapasem w kadrze.
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local max, min, floor, exp = math.max, math.min, math.floor, math.exp
local Km = {}
local NAJX, GORA, DOL = .25, .2, .16 -- o jaką część ekranu najwyżej się przesuwa: w bok, w górę i w dół (w dół mniej, bo wtedy kotek podchodzi pod serduszka)
local TELX, TELG, TELD = .13, .12, .03 -- na telefonie ekran jest mniejszy od sal, a ikony zajmują jego boki
local BAZA = .55 -- w bazach słabiej, żeby napisy nad kotami nie chowały się pod ikonami
local IX, IY = 4, 3 -- ile prób w każdą stronę
local PX = 20 -- oczko siatki, na której liczy się widoczna mapa
local OSTRO, KARA = 60, .035 -- jak ostro wybiera najlepszy kadr i ile kosztuje samo przesunięcie
local sw, sh, sum, kl = 0, 0, {}, "" -- siatka: suma widocznych oczek w prostokącie od rogu planszy
local tx, ty, ox, oy, t, gdzie = 0, 0, 0, 0, 0, nil

-- które kratki planszy widać: { [kratka] = waga }, i podpis, po którym poznać, że coś się zmieniło
local function kratki(m, kx, ky)
	if not m.u then return nil, O.gdzie end
	local pok = require(script.Parent.Kampania).pok(O.gdzie)
	local nr = pok and pok.nr
	if not nr then return nil, "" end
	local b = m.bok
	local X, Y = (kx - O.MW / 2) / R.KX, (O.MH / 2 - ky) / R.KY
	local tu = nr[floor((m.wier * b / 2 - (X + Y) / 2) / b) * 1000 + floor(((X - Y) / 2 + m.kol * b / 2) / b)]
	local wid, s = {}, `{O.gdzie} {tu}`
	local dol = m.podz ~= nil and m.podz[tu or -1] ~= nil
	for i, k in m.krok or {} do if k > 0 and (not m.podz or (m.podz[i] ~= nil) == dol) then wid[i] = i == tu and 1 or .7 s ..= `,{i}` end end
	return function() local l = {} for q, i in nr do if wid[i] then l[q] = wid[i] end end return l end, s
end
-- obóz i karawana nie mają układu: liczy się ziemia, na którą można wejść
local function zKolizji(m)
	local l, b = {}, m.bok
	for j = 0, m.wier - 1 do for i = 0, m.kol - 1 do
		local x, y = floor((i * b - m.kol * b / 2 + 85) * 2), floor((m.wier * b / 2 - (j + 1) * b + 85) * 2)
		local ile = 0
		for v = 1, 2 * b, 2 do for u = 1, 2 * b, 2 do if x + u >= 0 and y + v >= 0 and x + u < 340 and y + v < 340 and buffer.readu8(O.kolizje, (y + v) * 340 + x + u) == 0 then ile += 1 end end end
		if ile >= 4 then l[j * 1000 + i] = 1 end
	end end
	return l
end
local function siatka(m, l)
	sw, sh = O.MW // PX + 2, O.MH // PX + 2
	local w, b = table.create(sw * sh, 0), m.bok
	local rx, ry = b * R.KX, b * R.KY -- pół kratki na ekranie
	for q, waga in l do
		local x, y = q % 1000 * b + b / 2 - m.kol * b / 2, m.wier * b / 2 - q // 1000 * b - b / 2
		local cx, cy = O.MW / 2 + (x + y) * R.KX, O.MH / 2 - (y - x) * R.KY
		-- romb podłogi, a nad nim to, co stoi przy ścianie
		for v = floor((cy - ry - 60) / PX), floor((cy + ry) / PX) do
			local dy = (v + .5) * PX - cy
			local s = rx * (1 - (dy < 0 and max(0, -dy - 60) or dy) / ry)
			if s > 0 and v >= 0 and v < sh - 1 then for u = max(0, floor((cx - s) / PX)), min(sw - 2, floor((cx + s) / PX)) do local i = v * sw + u + 1 w[i] = max(w[i], waga) end end
		end
	end
	sum = table.create(sw * sh, 0)
	for v = 1, sh - 1 do local r = 0 for u = 1, sw - 1 do r += w[(v - 1) * sw + u] sum[v * sw + u + 1] = sum[(v - 1) * sw + u + 1] + r end end
end
local function ile(x0, y0, x1, y1)
	x0, y0, x1, y1 = math.clamp(floor(x0 / PX + .5), 0, sw - 1), math.clamp(floor(y0 / PX + .5), 0, sh - 1), math.clamp(floor(x1 / PX + .5), 0, sw - 1), math.clamp(floor(y1 / PX + .5), 0, sh - 1)
	return sum[y1 * sw + x1 + 1] - sum[y0 * sw + x1 + 1] - sum[y1 * sw + x0 + 1] + sum[y0 * sw + x0 + 1]
end
-- kx, ky = kotek w pikselach planszy; oddaje przesunięcie środka obrazu
function Km.odsun(kx, ky, dt)
	local m = O.mgla[O.gdzie]
	if not m then ox, oy, gdzie, kl = 0, 0, nil, "" return 0, 0 end
	t -= dt
	if t <= 0 or gdzie ~= O.gdzie then
		t = .12
		local f, k = kratki(m, kx, ky)
		if k ~= kl then kl = k siatka(m, f and f() or m.u and {} or zKolizji(m)) end
		local FW, FH = O.FW, O.FH
		local ma = m.u and 1 or BAZA
		local tel = FH < 515
		local mx, mg, md = (tel and TELX or NAJX) * FW * ma, (tel and TELG or GORA) * FH * ma, (tel and TELD or DOL) * FH * ma
		local pole, s, sx, sy = FW * FH / PX / PX, 0, 0, 0
		local naj, pr = -9, {}
		for j = -IY, IY do for i = -IX, IX do
			local dx, dy = i / IX, j / IY
			local x, y = kx + dx * mx, ky - 24 + dy * (dy < 0 and mg or md)
			local o = ile(x - FW / 2, y - FH / 2, x + FW / 2, y + FH / 2) / pole - (dx * dx + dy * dy) * KARA
			naj = max(naj, o)
			table.insert(pr, { dx, dy, o })
		end end
		for _, p in pr do local w = exp((p[3] - naj) * OSTRO) s += w sx += p[1] * mx * w sy += p[2] * (p[2] < 0 and mg or md) * w end
		tx, ty = sx / s, sy / s
	end
	-- na nowej planszy kadr od razu stoi na miejscu, potem płynie
	if gdzie ~= O.gdzie then gdzie, ox, oy = O.gdzie, tx, ty else local e = 1 - exp(-2.2 * dt) ox += (tx - ox) * e oy += (ty - oy) * e end
	return ox, oy
end
return Km
