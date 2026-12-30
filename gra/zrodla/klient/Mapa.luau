--!native
--!optimize 2
-- Mapa: okno z krainami, do których można iść z zaułka. Nowa kraina to wpis w KRAJ i plansza w dane (jej obrazek robi narzedzia/pakuj.py).
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local Ma = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local KREM, KROP, SYL, cZOL, cDR = c(PAL.krem), c(PAL.kropka), c(PAL.sylw), c(PAL.zloto), c(PAL.piasekc)
local H, X, PAN = nil, nil, nil -- cegiełki z Panele.luau
function Ma.start(h) H = h X = h.X PAN = h.PAN end

-- x, y = środek wyspy jako część okna; z = skąd prowadzi do niej ścieżka
Ma.KRAJ = {
	zaulek = { n = "ALLEY", x = .185, y = .56 },
	proba = { n = "TEST LAND", x = .665, y = .45, z = "zaulek" },
}
local KOL = { "zaulek", "proba" }
local JAZDA = .75 -- ile sekund znacznik idzie po ścieżce

local OBR = {}
local function obrazek(n)
	if not OBR[n] then
		local s = O.mapka(n)
		OBR[n] = { s = s, ob = R.obwodka({ w = s.w, h = s.h, ox = 0, oy = 0, col = s.col, z = buffer.create(s.w * s.h) }, cZOL, 2) }
	end
	return OBR[n]
end
-- punkt ścieżki między wyspami, u = 0..1: łuk, którego końce chowają się pod wyspami
local function droga(p, a, b, u)
	local x0, y0, x1, y1 = a.sx, a.sy, b.sx, b.sy
	local xs, ys = (x0 + x1) / 2, max(y0, y1) + p.h * .3
	local r = 1 - u
	return r * r * x0 + 2 * r * u * xs + u * u * x1, r * r * y0 + 2 * r * u * ys + u * u * y1
end

-- ---------- układ ----------
function Ma.rozloz(p)
	p.w, p.h = min(660, O.FW - 12), min(430, O.FH - 10)
	p.x, p.y = (O.FW - p.w) // 2, max(5, (O.FH - p.h) // 2 - 8)
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	p.kr = {}
	local ay, ah = 30, p.h - 38
	for _, n in KOL do
		local k, s = Ma.KRAJ[n], O.mapka(n)
		local q = { id = n, sx = floor(p.w * k.x), w = s.w, h = s.h }
		q.x = math.clamp(q.sx - s.w // 2, 10, p.w - s.w - 10) q.sx = q.x + s.w // 2
		-- pod wyspą musi się zmieścić nazwa z przyciskiem
		q.y = math.clamp(ay + floor(ah * k.y) - s.h // 2, ay + 4, max(ay + 4, p.h - s.h - 44)) q.sy = q.y + s.h // 2
		q.ty = min(q.y + s.h - 8, p.h - 48)
		p.kr[n] = q
		if n ~= O.gdzie then
			-- przycisk leży na dole wyspy, a klikać można też w samą wyspę
			table.insert(p.st, { typ = "jedz", id = n, x = q.sx - 62, y = q.ty + 11, w = 124, h = 30 })
			table.insert(p.st, { typ = "kraj", id = n, x = q.x + 6, y = q.y + 6, w = s.w - 12, h = q.ty - q.y - 6 })
		end
	end
end
function Ma.klucz() return O.gdzie end
function Ma.kluczR() return "" end
local function jedz(n)
	local p = PAN.mapa
	if p.jazda or n == O.gdzie then return end
	p.jazda, p.cel = 0, n
end
function Ma.wcisk(s, prawy)
	if PAN.mapa.jazda then return true end
	if s.typ == "jedz" or s.typ == "kraj" then if not prawy then H.odznacz() X.dzwiek("wezel") jedz(s.id) end return true end
	return false
end

-- ---------- rysunek ----------
local function lapka(x, y, k)
	-- ślad kociej łapki na ścieżce
	O.owal(x - 4, y - 1, 8, 6, 3, k) O.pkt(x - 5, y - 4, 2, 3, k) O.pkt(x - 1, y - 6, 2, 3, k) O.pkt(x + 3, y - 4, 2, 3, k)
end
function Ma.rys(p)
	H.ramka(p.w, p.h, "MAP", PAL.ziel)
	-- pergamin z poziomicami i ciemniejszymi brzegami
	local ax, ay, aw, ah = 8, 32, p.w - 16, p.h - 40
	O.owal(ax, ay, aw, ah, 3, function(q, r)
		local b = min(q, r, aw - 1 - q, ah - 1 - r)
		if b < 1 then return SYL end
		if b < 9 and (q + r) % (b < 4 and 2 or 4) == 0 then return KROP end
		local f = (sin(q * .019 + 1) + sin(r * .027 + q * .008) + sin((q + r) * .011 + 2) + 3) * 1.7
		return f % 1 < .075 and KROP or KREM
	end)
	-- róża wiatrów w rogu
	local wx, wy, wr = p.w - 40, p.h - 40, 20
	for i = 0, 3 do
		local a = i * pi / 2
		for t = 0, wr do local sz = floor((1 - t / wr) * 4) local x, y = wx + floor(sin(a) * t + .5), wy - floor(cos(a) * t + .5) if i % 2 == 0 then O.pkt(x - sz, y, sz, 1, cDR) O.pkt(x, y, sz + 1, 1, SYL) else O.pkt(x, y - sz, 1, sz, SYL) O.pkt(x, y, 1, sz + 1, cDR) end end
	end
	O.owal(wx - 4, wy - 4, 9, 9, 3, cDR) O.owal(wx - 2, wy - 2, 5, 5, 3, KREM) O.tekst("N", wx + 1, wy - wr - 13, cDR, 1)
	-- ścieżki ze śladów łapek
	for _, n in KOL do
		local k = Ma.KRAJ[n]
		if k.z then
			local a, b = p.kr[k.z], p.kr[n]
			local ox, oy = droga(p, a, b, 0)
			local d, nr = 0, 0
			for i = 1, 200 do
				local x, y = droga(p, a, b, i / 200)
				d += math.sqrt((x - ox) ^ 2 + (y - oy) ^ 2)
				if d > 17 then d -= 17 nr += 1 local l = math.max(1, math.sqrt((x - ox) ^ 2 + (y - oy) ^ 2)) local z = nr % 2 == 0 and 4 or -4 lapka(floor(x - (y - oy) / l * z), floor(y + (x - ox) / l * z), cDR) end
				ox, oy = x, y
			end
		end
	end
	for _, n in KOL do
		local q = p.kr[n]
		local t = Ma.KRAJ[n].n
		O.plat(obrazek(n).s, q.x, q.y)
		-- nazwa na wstążce, pod nią przycisk albo informacja, że kotek już tu jest
		local w = max(O.dlN(t, 3) + 26, 124)
		O.owal(q.sx - w // 2, q.ty - 18, w, 30, 5, PAP) O.owal(q.sx - w // 2 + 1, q.ty - 17, w - 2, 28, 5, INK) O.owal(q.sx - w // 2 + 3, q.ty - 15, w - 6, 24, 3, c(PAL.mapa))
		O.napisSr(t, q.sx, q.ty - 4, PAP, 3)
		if n == O.gdzie then
			local z = "You are here"
			local sz = O.szer(z) + 18
			O.owal(q.sx - sz // 2, q.ty + 11, sz, 22, 5, INK) O.owal(q.sx - sz // 2 + 2, q.ty + 13, sz - 4, 18, 3, PAP) O.tekst(z, q.sx, q.ty + 17, c(PAL.zielc), 1)
		end
	end
	for _, s in p.st do
		if s.typ == "jedz" then
			local f = R.farba(PAL.ziel)
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
			O.napisSr("TRAVEL", s.x + s.w // 2, s.y + s.h // 2 - 1, PAP, 2)
		end
	end
end
-- znacznik z głową kotka podskakuje nad miejscem, w którym kotek jest, a po wyborze idzie ścieżką
function Ma.zywe(p, px, py, czas, dt)
	local a = p.kr[O.gdzie]
	if not a then return end
	local x, y = a.sx, a.sy - 8
	local sk = abs(sin(czas * 3.2)) * 6
	if p.jazda then
		p.jazda += dt
		local u = min(1, p.jazda / JAZDA)
		u = u * u * (3 - 2 * u)
		local b = p.kr[p.cel]
		local dal = Ma.KRAJ[p.cel].z == O.gdzie
		if dal then x, y = droga(p, a, b, u) else x, y = droga(p, b, a, 1 - u) end
		y -= 8 sk = abs(sin(p.jazda * 16)) * 9
		local h = floor(p.jazda * 16 / pi) if p.hop ~= h then p.hop = h X.dzwiek("krok", 2, 1, .05) end
		if p.jazda > JAZDA + .12 then local n = p.cel p.jazda, p.cel = nil, nil X.podroz(n) end
	end
	x, y = floor(px + x), floor(py + y - sk)
	O.owal(x - 21, y - 50, 42, 42, 7, PAP) O.owal(x - 20, y - 49, 40, 40, 7, INK) O.owal(x - 17, y - 46, 34, 34, 7, c(PAL.guzik))
	for i = 0, 9 do O.pkt(x - 9 + i, y - 12 + i, 19 - 2 * i, 1, INK) end
	O.ikonaSr(H.glowa(.72), x, y - 30)
end
function Ma.karta(s, p)
	if p.jazda then return end
	if s.typ == "jedz" or s.typ == "kraj" then
		local q = p.kr[s.id]
		O.zPamieci("mapob", s.id, q.w + 4, q.ty - 18 - q.y, p.x + q.x - 2, p.y + q.y - 2, function() O.plat(obrazek(s.id).ob, 0, 0) end)
		for _, b in p.st do if b.typ == "jedz" and b.id == s.id then O.obrys(p.x + b.x, p.y + b.y, b.w, b.h, 2, s.typ == "jedz" and PAP or cZOL) end end
	end
end
return Ma
