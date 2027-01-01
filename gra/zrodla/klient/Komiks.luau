--!native
--!optimize 2
-- Komiks: scenki na cały ekran, gdy koty przenoszą się do następnej strefy. Okładka, potem strony z kadrami; każde kliknięcie otwiera kolejny kadr, a na końcu strony przewraca kartkę.
-- Włącza je Dziadek Mog (Samouczek.luau), a po ostatnim kadrze kotek stoi już w nowej bazie. Same opowieści i ich obrazki są w Opowiesci.luau.
-- Kadr: tlo(P) = nieruchome tło, rys(P) = to, co się rusza (rysowane co klatkę, dopóki kadr jest ostatni), pod = ramki z opowieścią, dym = dymki, zz = napisy dźwiękowe, dz = dźwięki.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local J = O.J -- tłumaczenie napisów
local floor, max, min, sin, cos, pi, abs, sqrt = math.floor, math.max, math.min, math.sin, math.cos, math.pi, math.abs, math.sqrt
local c = O.c
local INK, PAP = R.INK, R.PAP
local KART, KARC, KROP = c(PAL.krem), c(PAL.kartonj), c(PAL.papier) -- papier zeszytu
local Kx = { O = {} } -- O[id] = opowieść { tyt, nr, strony, dokad }
local G = nil -- dzwiek, dotyk, koniec(id, obraz)
local st = nil -- otwarty komiks
function Kx.start(x) G = x end
function Kx.jest() return st ~= nil end

-- ---------- wielokąty ----------
-- od którego do którego piksela sięga wielokąt w rzędzie y
local function rzad(p, y)
	local l, r = 1e9, -1e9
	y += .5
	for i = 1, #p do
		local a, b = p[i], p[i % #p + 1]
		if (a[2] <= y) ~= (b[2] <= y) then
			local x = a[1] + (b[1] - a[1]) * (y - a[2]) / (b[2] - a[2])
			l, r = min(l, x), max(r, x)
		end
	end
	if r <= l then return nil end
	return floor(l + .5), floor(r + .5)
end
-- wielokąt wypukły (zgodnie ze wskazówkami zegara) zmniejszony o d pikseli z każdej strony
local function wsun(p, d)
	local n, o = #p, {}
	local L = {}
	for i = 1, n do
		local a, b = p[i], p[i % n + 1]
		local dx, dy = b[1] - a[1], b[2] - a[2]
		local m = max(.01, sqrt(dx * dx + dy * dy))
		L[i] = { a[1] - dy / m * d, a[2] + dx / m * d, dx / m, dy / m }
	end
	for i = 1, n do
		local a, b = L[(i - 2) % n + 1], L[i]
		local w = a[3] * b[4] - a[4] * b[3]
		if abs(w) < .001 then o[i] = { b[1], b[2] }
		else local t = ((b[1] - a[1]) * b[4] - (b[2] - a[2]) * b[3]) / w o[i] = { a[1] + a[3] * t, a[2] + a[4] * t } end
	end
	return o
end
local function pole(p, k)
	local y0, y1 = 1e9, -1e9
	for _, q in p do y0, y1 = min(y0, q[2]), max(y1, q[2]) end
	for y = floor(y0), floor(y1) do local l, r = rzad(p, y) if l then O.pkt(l, y, r - l, 1, k) end end
end
Kx.pole = pole
-- odcinki do O.plat: obrazek o początku (x0, y0) przycięty do wielokąta
local function przytnij(p, x0, y0, w, h)
	local o = {}
	for r = 0, h - 1 do
		local a, b = rzad(p, y0 + r)
		if a then a, b = max(0, a - x0), min(w, b - x0) if b > a then table.insert(o, r) table.insert(o, a) table.insert(o, b) end end
	end
	return o
end
local function sr(p) local x, y = 0, 0 for _, q in p do x += q[1] y += q[2] end return x / #p, y / #p end

-- ---------- układ stron ----------
-- rogi kadrów w setnych częściach strony; sąsiednie kadry mają wspólne, lekko ukośne linie
local UKL = {
	{ { { 0, 0 }, { 100, 0 }, { 100, 100 }, { 0, 100 } } },
	{ { { 0, 0 }, { 53, 0 }, { 47, 100 }, { 0, 100 } }, { { 53, 0 }, { 100, 0 }, { 100, 100 }, { 47, 100 } } },
	{ { { 0, 0 }, { 100, 0 }, { 100, 47 }, { 0, 52 } }, { { 0, 52 }, { 52, 49.4 }, { 47, 100 }, { 0, 100 } }, { { 52, 49.4 }, { 100, 47 }, { 100, 100 }, { 47, 100 } } },
	{ { { 0, 0 }, { 57, 0 }, { 52, 49.92 }, { 0, 52 } }, { { 57, 0 }, { 100, 0 }, { 100, 48 }, { 52, 49.92 } }, { { 0, 52 }, { 46, 50.16 }, { 41, 100 }, { 0, 100 } }, { { 46, 50.16 }, { 100, 48 }, { 100, 100 }, { 41, 100 } } },
	{ { { 0, 0 }, { 60, 0 }, { 56, 51.7 }, { 0, 50 } }, { { 60, 0 }, { 100, 0 }, { 100, 53 }, { 56, 51.7 } }, { { 0, 50 }, { 32, 50.96 }, { 36, 100 }, { 0, 100 } }, { { 32, 50.96 }, { 68, 52.04 }, { 64, 100 }, { 36, 100 } }, { { 68, 52.04 }, { 100, 53 }, { 100, 100 }, { 64, 100 } } },
}
-- inne podziały, wybierane polem u strony: "3b" = dwa kadry u góry i szeroki na dole
local UKLI = {
	["3b"] = { { { 0, 0 }, { 53, 0 }, { 48, 50 }, { 0, 48 } }, { { 53, 0 }, { 100, 0 }, { 100, 52.2 }, { 48, 50 } }, { { 0, 48 }, { 100, 52.2 }, { 100, 100 }, { 0, 100 } } },
}
-- na telefonie na stronie mieszczą się dwa kadry
local function podziel(id)
	local l = {}
	for _, s in Kx.O[id].strony do
		if O.FH >= 515 or #s < 3 then table.insert(l, s)
		else
			-- kadr z polem sam (dużo dymków) dostaje na telefonie całą stronę
			local i = 1
			while i <= #s do
				if s[i].sam or not s[i + 1] or s[i + 1].sam then table.insert(l, { s[i] }) i += 1 else table.insert(l, { s[i], s[i + 1] }) i += 2 end
			end
		end
	end
	return l
end

-- ---------- dymki i napisy ----------
local function lam(t, w)
	t = J.t(t)
	local l = {}
	for _, cz in t:split("\n") do
		local a = ""
		for s in cz:gmatch("%S+") do
			local b = a == "" and s or a .. " " .. s
			if O.szer(b) > w and a ~= "" then table.insert(l, a) a = s else a = b end
		end
		table.insert(l, a)
	end
	for _, q in l do J.got(q) end
	return l
end
local function obraz(w, h, f) local s = { col = buffer.create(w * h * 4), w = w, h = h } O.naBuforze(s.col, w, h, f) return s end
Kx.obraz = obraz
-- dymek: sam obrazek i miejsce jego środka; (tx, ty) = dokąd sięga ogonek, licząc od środka
-- rodz: "mowa", "krzyk" (kolczasty), "zly" (ciemny, dla czarnoksiężnika), "cicho" (przerywany brzeg), "mysl" (kółka zamiast ogonka)
local function dymek(t, rodz, tx, ty, mw)
	local l = lam(J.gora(J.t(t)), mw or 190)
	local sw = 0
	for _, q in l do sw = max(sw, O.szer(q)) end
	local krz, zly = rodz == "krzyk", rodz == "zly"
	local a, b = sw / 2 + (krz and 30 or 19), #l * 8 + (krz and 22 or 13)
	local z = floor(max(a * 1.25, abs(tx or 0)) + 8)
	local zy = floor(max(b * 1.3, abs(ty or 0)) + 8)
	local ink, pap, lit = zly and c(PAL.pgrimj) or INK, zly and c(PAL.mapac) or PAP, zly and c(PAL.pgrimb) or INK
	local ob = obraz(2 * z, 2 * zy, function()
		local function w(q, r, d)
			-- 1 = na brzegu; krzyk ma kolce, reszta to miękki prostokąt
			local x, y = q - z + .5, r - zy + .5
			local e = ((abs(x) / (a + d)) ^ 2.7 + (abs(y) / (b + d)) ^ 2.7) ^ (1 / 2.7)
			if krz then local k = math.atan2(y / b, x / a) / pi * 9 e /= 1 + .2 * abs((k + 20) % 2 - 1) - .06 end
			return e
		end
		local function ogon(d, k)
			if not tx then return end
			if rodz == "mysl" then for i = 1, 3 do local e, ro = .55 + i * .15, 9 - i * 2 + d O.wz(floor(z + tx * e) - ro, floor(zy + ty * e) - ro, 2 * ro + 1, 2 * ro + 1, function(q, r) return (q - ro) ^ 2 + (r - ro) ^ 2 <= ro * ro and k or nil end) end return end
			local m = max(1, sqrt(tx * tx + ty * ty))
			local px, py = -ty / m * (9 + d), tx / m * (9 + d)
			local kx, ky = tx * (1 + d / m * 1.6), ty * (1 + d / m * 1.6)
			local p = { { z + px, zy + py }, { z - px, zy - py }, { z + kx, zy + ky } }
			pole(p, k)
		end
		ogon(3, ink)
		O.wz(0, 0, 2 * z, 2 * zy, function(q, r)
			if w(q, r, 3) >= 1 then return nil end
			if w(q, r, 0) < 1 then return pap end
			if rodz == "cicho" and (floor((math.atan2(r - zy, q - z) + pi) * 9) % 2 == 0) then return pap end
			return ink
		end)
		ogon(0, pap)
		for i, q in l do O.tekst(q, z, zy + floor((i - 1 - (#l - 1) / 2) * 16) - 5, lit, 1) end
	end)
	ob.pw, ob.ph = 2 * a * (krz and 1.1 or 1) + 4, 2 * b * (krz and 1.1 or 1) + 4 -- sam dymek, bez ogonka
	return ob
end
-- ramka z opowieścią
local function ramka(t, mw)
	local l = lam(t, mw)
	local w = 0
	for _, q in l do w = max(w, O.szer(q)) end
	w += 22
	local h = #l * 17 + 13
	return obraz(w + 3, h + 3, function()
		O.pkt(3, 3, w, h, INK) O.pkt(0, 0, w, h, INK) O.pkt(2, 2, w - 4, h - 4, c(PAL.blyskj))
		for r = 0, h, 4 do for q = r // 4 % 2 * 2, w, 4 do if q > w - 30 - r then O.pkt(min(w - 3, max(2, q)), min(h - 3, max(2, r)), 1, 1, c(PAL.zloto)) end end end
		for i, q in l do O.tekst(q, 11, 8 + (i - 1) * 17, INK) end
	end)
end
-- napis dźwiękowy: litery skaczą, każda trochę inaczej
local function huk(t, k, kol)
	t = J.gora(J.t(t))
	local w = 14
	for i = 1, #t do w += O.dlN(t:sub(i, i), k) - 2 end
	local h = k * 8 + 34
	return obraz(w, h, function()
		for faza = 1, 2 do
			local x = 5
			for i = 1, #t do
				local z = t:sub(i, i)
				local y = h // 2 + (i % 2 == 0 and -k or k) + (i * 7 % 3 - 1) * 2
				if faza == 1 then for q = 0, 4 do O.napisSr(z, x + q, y + q, INK, k, true) end else O.napisSr(z, x, y, kol, k, true) end
				x += O.dlN(z, k) - 2
			end
		end
	end)
end

-- ---------- kadr ----------
local function rozmiar(p)
	local x0, y0, x1, y1 = 1e9, 1e9, -1e9, -1e9
	for _, q in p do x0, y0, x1, y1 = min(x0, q[1]), min(y0, q[2]), max(x1, q[1]), max(y1, q[2]) end
	return floor(x0), floor(y0), math.ceil(x1), math.ceil(y1)
end
-- lewy górny róg zajmują przyciski Robloxa: do x i do y (w pikselach gry); ramki, dymki i logo ich unikają
local function rog() local T = G.gorny() return math.ceil(T.Min.X / O.sk) + 4, math.ceil(T.Max.Y / O.sk) + 3 end
-- o ile odsunąć coś, co stoi w kadrze od (x, y): w prawo, w dół; zero, gdy nic tam nie zasłania
local function zRogu(k, x, y)
	if x >= k.rx or y >= k.ry then return 0, 0 end
	return k.rx - x, k.ry - y
end
local function nowyKadr(d, u)
	local mx, my = st.tel and 5 or 14, st.tel and 5 or 12
	local W, H = O.FW - 2 * mx, O.FH - my - st.dol
	local p = {}
	for i, q in u do p[i] = { mx + q[1] * W / 100, my + q[2] * H / 100 } end
	p = wsun(p, st.tel and 2.5 or 4)
	local x0, y0, x1, y1 = rozmiar(p)
	local w, h = x1 - x0, y1 - y0
	local k = { d = d, p = p, wn = wsun(p, 4), x = x0, y = y0, w = w, h = h, s = { col = buffer.create(w * h * 4), w = w, h = h } }
	k.s.odc = przytnij(k.wn, x0, y0, w, h)
	k.rx, k.ry = rog() k.rx -= x0 k.ry -= y0
	-- P widzą funkcje rysujące: rozmiar, czas, k = skala postaci, rog = ile wysokości zajmują w lewym rogu przyciski Robloxa
	k.P = { w = w, h = h, t = 0, k = math.clamp(min(h / 330, w / 420), .7, 1.3), tel = st.tel, O = O, rog = k.rx > 20 and max(0, k.ry) or 0 }
	k.dl = .3
	for _, q in d.dym or {} do k.dl = max(k.dl, (q.od or .25) + .15) end
	for _, q in d.zz or {} do k.dl = max(k.dl, (q.od or .1) + .15) end
	return k
end
-- od lewej do prawej, ile miejsca ma ramka albo dymek w rzędach y0..y1 kadru
local function wolne(k, y0, y1)
	local l, r = 0, k.w
	for y = floor(max(4, y0)), floor(min(k.h - 5, y1)), 3 do local a, b = rzad(k.wn, k.y + y) if a then l, r = max(l, a - k.x), min(r, b - k.x) end end
	return l, r
end
-- najbliższe miejsce, w którym dymek w * h mieści się w kadrze i nie wchodzi na ramki, inne dymki ani na przyciski Robloxa; gdy takiego nie ma, zostaje, gdzie był
local function luz(k, X, Y, w, h)
	local function zle(a, b)
		a -= w / 2 b -= h / 2
		if a < k.rx and b < k.ry then return true end
		for _, q in k.zaj do if min(a + w, q[1] + q[3]) - max(a, q[1]) > 4 and min(b + h, q[2] + q[4]) - max(b, q[2]) > 3 then return true end end
		return false
	end
	local ile, NX, NY = 1e9, X, Y
	for dy = -90, 150, 6 do
		local y = Y + dy
		if dy ~= 0 and (y - h / 2 < 4 or y + h / 2 > k.h - 4) then continue end
		local l, r = wolne(k, y - h * .36, y + h * .36)
		for dx = -280, 280, 7 do
			local x, c_ = X + dx, abs(dx) + 1.6 * abs(dy)
			if c_ < ile and x - w / 2 >= l + 2 and x + w / 2 <= r - 2 and not zle(x, y) then ile, NX, NY = c_, x, y end
		end
	end
	return NX, NY
end
local function malujKadr(k, t)
	local d, P = k.d, k.P
	P.t = t
	if not k.tlo then
		k.tlo = buffer.create(k.w * k.h * 4)
		O.naBuforze(k.tlo, k.w, k.h, function() if d.tlo then d.tlo(P) else O.pkt(0, 0, k.w, k.h, KART) end end)
	end
	buffer.copy(k.s.col, 0, k.tlo)
	O.naBuforze(k.s.col, k.w, k.h, function()
		if d.rys then d.rys(P) end
		-- ramki z tekstem: róg "gl", "gp", "dl", "dp"
		k.ram, k.zaj = k.ram or {}, k.zaj or {}
		for i, q in d.pod or {} do
			local s = k.ram[i]
			if not s then
				s = ramka(q[1], min(q.mw or 330, k.w * .74 - 24)) k.ram[i] = s
				-- brzeg kadru bywa ukośny: ramka zsuwa się od niego, aż ma dość miejsca
				local gora = q[2]:sub(1, 1) == "g"
				local y = gora and 8 or k.h - s.h - 8
				local zn, pe, l, r = gora and 1 or -1, 0, 0, 0
				for i = 0, 26 do local a, b = wolne(k, y + i * zn, y + s.h + i * zn) pe = max(pe, b - a) end
				for i = 0, 26 do l, r = wolne(k, y + i * zn, y + s.h + i * zn) if r - l >= pe - 14 then y += i * zn break end end
				s.x, s.y = q[2]:sub(2, 2) == "l" and l + 8 or r - s.w - 8, y
				local dx, dy = zRogu(k, s.x, s.y)
				if dx > 0 then if s.x + dx + s.w <= r - 8 then s.x += dx else s.y += dy end end
				table.insert(k.zaj, { s.x, s.y, s.w, s.h })
			end
			local e = 1 - min(1, max(0, t - (q.od or .05)) / .18)
			if t >= (q.od or .05) then O.plat(s, s.x + (q[2]:sub(2, 2) == "l" and -1 or 1) * floor(e * e * 60), s.y) end
		end
		k.huk = k.huk or {}
		for i, q in d.zz or {} do
			local s = k.huk[i]
			if not s then
				s = huk(q[1], max(2, (q[4] or 5) - (st.tel and 1 or 0)), c(q[5] or PAL.czer)) k.huk[i] = s
				s.X, s.Y = luz(k, q[2] * k.w, q[3] * k.h, s.w, s.h) -- nie zasłania ramek z opowieścią
			end
			local od = q.od or .1
			if t >= od then
				local e = min(1, (t - od) / .13)
				local x, y = floor(s.X + sin(t * 31 + i) * max(0, 1 - (t - od)) * 3), floor(s.Y + cos(t * 27 + i) * max(0, 1 - (t - od)) * 3)
				if e < 1 then O.ikonaSk(s, x, y, 1.7 - .7 * e) else O.plat(s, x - s.w // 2, y - s.h // 2) end
			end
		end
		-- dymki: { tekst, środek x, środek y, koniec ogonka x, y } w częściach kadru
		k.dymki = k.dymki or {}
		for i, q in d.dym or {} do
			local s = k.dymki[i]
			if not s then
				local mw = min(q.mw or 200, k.w * .56)
				local pr = dymek(q[1], q.r, nil, nil, mw)
				local X, Y = q[2] * k.w, math.clamp(q[3] * k.h, pr.h / 2 - 2, k.h - pr.h / 2 + 2)
				X, Y = luz(k, X, Y, pr.pw, pr.ph)
				X, Y = floor(X), floor(Y)
				table.insert(k.zaj, { X - pr.pw / 2, Y - pr.ph / 2, pr.pw, pr.ph })
				s = q[4] and dymek(q[1], q.r, q[4] * k.w - X, q[5] * k.h - Y, mw) or pr
				s.X, s.Y = X, Y
				k.dymki[i] = s
			end
			local od = q.od or .25
			if t >= od then
				local e = min(1, (t - od) / .1)
				if e < 1 then O.ikonaSk(s, s.X, s.Y, .6 + .4 * e) else O.plat(s, s.X - s.w // 2, s.Y - s.h // 2) end
			end
		end
	end)
end
-- kładzie kadr na stronę; e = 0..1 otwieranie (najpierw kreska, potem cały)
local function poloz(k, e)
	local p, s = k.p, k.s
	if e < 1 then
		local x, y = sr(k.p)
		local ex, ey = min(1, e * 1.8), max(.03, min(1, e * 1.7 - .7))
		p = {}
		for i, q in k.p do p[i] = { x + (q[1] - x) * ex, y + (q[2] - y) * ey } end
		s = { col = k.s.col, w = k.w, h = k.h, odc = przytnij(wsun(p, min(4, k.h * ey * .3)), k.x, k.y, k.w, k.h) }
	end
	pole(p, INK)
	O.plat(s, k.x, k.y)
end

-- ---------- strona ----------
local function papier()
	O.pkt(0, 0, O.FW, O.FH, KART)
	for y = 0, O.FH, 6 do for x = y // 6 % 2 * 3, O.FW, 6 do O.pkt(x, y, 1, 1, KARC) end end
end
local function nowaStrona(nr)
	st.nr, st.ile, st.t, st.kad = nr, 0, 0, {}
	st.tel = O.FH < 515
	st.dol = st.tel and 26 or 34
	st.fw, st.fh = O.FW, O.FH
	st.lista = podziel(st.id)
	local s = st.lista[nr]
	st.str = { col = buffer.create(O.FW * O.FH * 4), w = O.FW, h = O.FH }
	O.naBuforze(st.str.col, O.FW, O.FH, papier)
	for i, d in ipairs(s) do st.kad[i] = nowyKadr(d, (s.u and UKLI[s.u] or UKL[#s])[i]) end
end
-- otwarty kadr zastyga na stronie
local function zastyga(k) malujKadr(k, 99) O.naBuforze(st.str.col, O.FW, O.FH, function() poloz(k, 1) end) k.tlo = nil end
local function graj(d) for _, q in d.dz or {} do if (q[4] or 0) > 0 then local n = st.id task.delay(q[4], function() if st and st.id == n then G.dzwiek(q[1], q[2], q[3]) end end) else G.dzwiek(q[1], q[2], q[3]) end end end
local function otworz()
	if st.ile > 0 then zastyga(st.kad[st.ile]) end
	st.ile += 1 st.t = 0
	G.dzwiek("kartka", .8, .9 + st.ile * .06)
	graj(st.kad[st.ile].d)
end
-- dokad = funkcja po ostatnim kadrze (dostaje obraz ostatniej strony)
function Kx.otworz(id, kon)
	if not Kx.O[id] then return end
	st = { id = id, kon = kon, t = 0, czas = nil }
	nowaStrona(1)
	G.dzwiek("ksiega")
	st.wej = 0
	otworz()
end
local function koniec()
	local s = st
	if s.ile > 0 then zastyga(s.kad[s.ile]) end
	st = nil
	G.dzwiek("ksiega", .8, .8)
	if s.kon then s.kon(s.str.col) end
end
function Kx.pomin() if st then koniec() end end
function Kx.dalej()
	if not st or st.wej < .3 or st.kart then return end
	local k = st.kad[st.ile]
	if st.t < .16 then return end
	if k and st.t < k.dl then st.t = k.dl + .2 return end -- najpierw cały kadr z dymkami, potem następny
	if st.ile < #st.kad then otworz() return end
	if st.nr >= #st.lista then koniec() return end
	-- kartka się przewraca
	zastyga(k)
	local stara = st.str
	nowaStrona(st.nr + 1)
	st.kart, st.stara = 0, stara
	G.dzwiek("ksiega", 1, 1.1)
end
function Kx.stan() return st and { nr = st.nr, ile = st.ile, kadr = #st.kad, stron = #st.lista, kadry = st.kad } end -- do prób
local guz = nil
function Kx.wcisk(x, y)
	if not st then return false end
	if guz and x >= guz[1] - 6 and x < guz[1] + guz[3] + 6 and y >= guz[2] - 8 then koniec() return true end
	Kx.dalej()
	return true
end
function Kx.rysuj(czas, mx, my)
	if not st then return end
	local dt = min(.05, max(0, czas - (st.czas or czas)))
	st.czas = czas st.t += dt st.wej += dt
	if st.fw ~= O.FW or st.fh ~= O.FH then
		-- zmieniło się okno gry: strona układa się od nowa, z tymi samymi kadrami
		local ile = O.FH < 515 == st.tel and st.ile or 1
		nowaStrona(min(st.nr, #podziel(st.id)))
		for i = 1, ile do if i > 1 then zastyga(st.kad[i - 1]) end st.ile = i end
		st.t = 9
	end
	local op = Kx.O[st.id]
	O.plat(st.str, 0, 0)
	local k = st.kad[st.ile]
	if k then malujKadr(k, st.t) poloz(k, min(1, st.t / .2)) end
	-- gdzie otworzy się następny kadr
	local got = not k or st.t > k.dl
	local n = st.kad[st.ile + 1]
	if n and got and not st.kart then
		local x, y = sr(n.p)
		x, y = floor(x), floor(y)
		for i = 1, #n.p do
			local a, b = n.p[i], n.p[i % #n.p + 1]
			local m = max(abs(b[1] - a[1]), abs(b[2] - a[2]))
			for q = floor(czas * 14) % 14, m, 14 do O.pkt(floor(a[1] + (b[1] - a[1]) * q / m) - 1, floor(a[2] + (b[2] - a[2]) * q / m) - 1, 3, 3, c(PAL.szaryj)) end
		end
		local s = floor(abs(sin(czas * 4)) * 5)
		O.owal(x - 58, y - 19 - s, 116, 38, 7, INK) O.owal(x - 55, y - 16 - s, 110, 32, 5, c(PAL.ziel)) O.napisSr(G.dotyk and "TAP" or "CLICK", x, y - s, PAP, 3)
	end
	-- dół strony: tytuł, numer i pominięcie
	local y = O.FH - st.dol // 2
	O.pkt(0, O.FH - st.dol + 2, O.FW, st.dol, KART) O.pkt(0, O.FH - st.dol + 4, O.FW, 2, INK)
	local nr = `{op.tyt}  {st.nr}/{#st.lista}`
	O.napisSr(nr, 14, y + 2, PAP, 2, true)
	local gw = O.dlN("SKIP", 2) + 26
	if got and st.ile >= #st.kad and not st.kart and czas % .9 < .62 then
		local t = st.nr >= #st.lista and (G.dotyk and "TAP TO GO" or "CLICK TO GO") or G.dotyk and "TAP TO TURN THE PAGE" or "CLICK TO TURN THE PAGE"
		-- na środku, a gdy tytuł jest długi, w połowie wolnego miejsca
		local a, b, w = 14 + O.dlN(nr, 2) + 12, O.FW - gw - 22, O.dlN(t, 2)
		O.napisSr(t, O.FW // 2 - w // 2 >= a and O.FW // 2 or (a + b) // 2, y + 2, c(PAL.zloto), 2)
	end
	guz = { O.FW - gw - 10, O.FH - st.dol + 8, gw, st.dol - 11 }
	local nad = mx and mx >= guz[1] and mx < guz[1] + gw and my >= guz[2]
	O.owal(guz[1], guz[2], gw, guz[4], 5, INK) O.owal(guz[1] + 2, guz[2] + 2, gw - 4, guz[4] - 4, 3, c(nad and PAL.czer or PAL.guzik)) O.napisSr("SKIP", guz[1] + gw // 2, guz[2] + guz[4] // 2 - 1, PAP, 2)
	-- przewracanie: stara strona zsuwa się w lewo, brzeg kartki rzuca cień
	if st.kart then
		st.kart += dt / .42
		if st.kart >= 1 then st.kart, st.stara = nil, nil otworz()
		else
			local e = 1 - (1 - st.kart) ^ 2.4
			local b = (1 - e) * (O.FW + 160)
			local s = { col = st.stara.col, w = O.FW, h = O.FH, odc = {} }
			local kr = {}
			for r = 0, O.FH - 1 do
				local x = floor(b - 160 * r / O.FH + sin(r / O.FH * pi) * 40 * (1 - e))
				kr[r] = x
				if x > 0 then table.insert(s.odc, r) table.insert(s.odc, 0) table.insert(s.odc, min(O.FW, x)) end
			end
			O.plat(s, 0, 0)
			for r = 0, O.FH - 1 do local x = kr[r] if x > -40 and x < O.FW + 40 then O.pkt(x - 26, r, 26, 1, (r + x) % 2 == 0 and KROP or KARC) O.pkt(x - 28, r, 2, 1, INK) O.pkt(x, r, 3, 1, INK) for q = 4 + r % 2, 26, 3 do O.pkt(x + q, r, 1, 1, INK) end end end
		end
	end
	-- na początku komiks spada na stół
	if st.wej < .3 then local e = 1 - st.wej / .3 local w = floor(e * e * O.FH) O.pkt(0, 0, O.FW, w, INK) end
end
return Kx
