--!native
--!optimize 2
-- Kartony: zakładka BOXES u sklepikarza. Kupuje się zamknięty karton, a kotek otwiera go na oczach gracza i wygrzebuje losową rzecz.
-- Szanse poniżej to dokładnie te, które widzi gracz: szczęście kotka niczego tu nie zmienia.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local Rz, Po = require(script.Parent.Rzeczy), require(script.Parent.Postac)
local floor, ceil, max, min, abs, sin, cos, pi = math.floor, math.ceil, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local Kr = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local cSZ, cZIE, cCZE, cCZJ, cZOL, PUSK = c(PAL.szary), c(PAL.zielc), c(PAL.czerc), c(PAL.czerj), c(PAL.zloto), c(PAL.slotc)
local H, X, PAN, kasa = nil, nil, nil, nil -- cegiełki z Panele.luau i zapis ceny z Targ.luau
function Kr.start(h, f) H = h X = h.X PAN = h.PAN kasa = f end
local g = Random.new()

-- ---------- co jest w kartonach ----------
-- szansa na każdy rodzaj rzeczy w procentach (razem 100; która to odmiana, losuje się po równo) i kolejność, w jakiej stoją w oknie
Kr.CO = {
	{ "miecz", 5 }, { "dlugi", 4 }, { "luk", 5 }, { "rozdzka", 5 }, { "tarczad", 4 }, { "tarczaz", 4 }, { "piere", 3 },
	{ "helms", 5 }, { "zbrojas", 5 }, { "spodnies", 5 }, { "reces", 5 }, { "butys", 5 }, { "pierr", 4 }, { "piers", 4 },
	{ "helmz", 5 }, { "zbrojaz", 5 }, { "spodniez", 5 }, { "recez", 5 }, { "butyz", 5 }, { "amur", 3 }, { "amus", 3 }, { "kolczan", 3 }, { "fokus", 3 },
}
-- r = szansa na rzadkość w procentach: zwykła, rzadka, epicka, legendarna
Kr.BOX = {
	{ n = "OLD BOX", m = "Old box", cena = 300, r = { 60, 30, 9, 1 }, a = PAL.karton, b = PAL.kartonj, d = PAL.kartonc, tas = PAL.papier },
	{ n = "STURDY BOX", m = "Sturdy box", cena = 1000, r = { 0, 62, 32, 6 }, a = PAL.skrzynia, b = PAL.wieko, d = PAL.pien, tas = PAL.stal, rogi = true },
	{ n = "GOLDEN BOX", m = "Golden box", cena = 3000, r = { 0, 0, 75, 25 }, a = PAL.zloto, b = PAL.blyskj, d = PAL.zlotoc, tas = PAL.czer },
}
local function losuj(l, f) local r = g:NextInteger(1, 100) for i, q in l do r -= f(q) if r <= 0 then return i end end return #l end
function Kr.los(nr) return Kr.CO[losuj(Kr.CO, function(q) return q[2] end)][1], losuj(Kr.BOX[nr].r, function(q) return q end) end

-- ---------- karton z klocków ----------
-- u = rozchylenie klap 0..1; czesc: "tyl" = dno, dalsze ścianki i ich klapy, "przod" = bliższe; kotek grzebie pomiędzy nimi
local function pudlo(o, b, u, czesc)
	local A, J, C, T = b.a, b.b, b.d, b.tas
	local w, d, h = 22, 16, 13
	local kat = 205 * u
	if czesc ~= "przod" then
		o:m(0, 0, 0, w, d, .8, C)
		o:m(0, d / 2 - .4, 0, w, .8, h, C) o:m(-w / 2 + .4, 0, 0, .8, d, h, C)
		local t = o:at(0, d / 20, h / 10, 0, 1, -kat) t:m(0, -d / 4, 0, w, d / 2, .8, J)
		local l = o:at(-w / 20, 0, h / 10 - .06, 0, 1, 0, -kat) l:m(4.4, 0, 0, 8.8, d, .7, J)
	end
	if czesc ~= "tyl" then
		o:m(0, -d / 2 + .4, 0, w, .8, h, A) o:m(w / 2 - .4, 0, 0, .8, d, h, A)
		-- kocia łapa na froncie i taśma
		o:m(0, -d / 2 - .1, 3.2, 4.6, .3, 3, C) for q = -1, 1 do o:m(q * 2.6, -d / 2 - .1, 7 + (q == 0 and 1 or 0), 1.6, .3, 1.8, C) end
		if u < .05 then o:m(0, -d / 2 - .15, h - 3.4, 2.6, .3, 3.4, T) end
		if b.rogi then for q = -1, 1, 2 do o:m(q * (w / 2 - 1.1), -d / 2 - .1, 0, 2.4, .3, h, T) end o:m(w / 2 + .1, -d / 2 + 1.1, 0, .3, 2.4, h, T) o:m(w / 2 + .1, d / 2 - 1.1, 0, .3, 2.4, h, T) end
		local r = o:at(w / 20, 0, h / 10 - .06, 0, 1, 0, kat) r:m(-4.4, 0, 0, 8.8, d, .7, J)
		local t = o:at(0, -d / 20, h / 10, 0, 1, kat) t:m(0, d / 4, 0, w, d / 2, .8, J)
		if u < .05 then o:m(0, 0, h + .8, 2.6, d, .3, T) end
	end
end
local PUD = {}
local function duszekP(nr, k, u, czesc)
	local i = floor(u * 8 + .5)
	local kl = `{nr}{k}{i}{czesc}`
	if not PUD[kl] then
		local o = R.model(24, k)
		pudlo(o, Kr.BOX[nr], i / 8, czesc)
		PUD[kl] = R.duszek(o, { prog = .3, cien = false })
	end
	return PUD[kl]
end
-- śmieci wylatujące z kartonu: kulka papieru, ość, puszka, skarpeta
local SM = {
	function(o) o:m(0, 0, 0, 4, 4, 4, PAL.papier) o:at(0, 0, .2, 45):m(0, 0, -2.4, 4, 4, 4.6, PAL.pustka) end,
	function(o) o:m(0, 0, 0, 9, .9, .9, PAL.papier) for q = -2, 2, 2 do o:m(q, 0, -1.6, .8, .8, 4.2, PAL.papier) end o:m(5, 0, -.8, 2.8, 1.2, 2.6, PAL.papier) o:m(-5, 0, -1.4, 1, 1, 3.8, PAL.papier) end,
	function(o) o:m(0, 0, 0, 3.8, 3.8, 5.4, PAL.czer) o:m(0, 0, 5.4, 3.4, 3.4, .5, PAL.stalj) o:m(0, -1.8, 1.4, 2.4, .5, 2.4, PAL.papier) end,
	function(o) o:m(0, 0, 0, 2.6, 2.6, 6, PAL.niebj) o:m(0, -1.6, -.4, 2.6, 5.6, 2.4, PAL.niebj) o:m(0, 0, 4.6, 2.9, 2.9, 1.6, PAL.papier) o:m(0, -4, -.5, 2.8, 1.2, 2.6, PAL.papier) end,
}
local SMD = {}
local function smiec(i, f)
	local kl = i * 10 + f
	if not SMD[kl] then local o = R.model(f * 50, 1.9) SM[i](o:at(0, 0, .3, 0, 1, f * 45, f * 30)) SMD[kl] = R.duszek(o, { prog = .3, cien = false }) end
	return SMD[kl]
end

-- ---------- scena ----------
-- chwile: karton spada, kotek podchodzi, rozrywa klapy, nurkuje, grzebie, zamiera, wyskakuje z rzeczą w łapach, wielki napis odjeżdża i wskakują statystyki
local T = { spad = .36, podch = .74, klapy = 1.24, nur = 1.86, grzeb = 2.32, stop = 4.12, hop = 4.67, koniec = 5.32 }
local WIE = .09 -- co ile sekund wskakuje następny wiersz statystyk
local NAP = { "COMMON", "RARE!", "EPIC!", "LEGENDARY!" }
local WST, KON = { 0, 2, 4, 7 }, { 8, 16, 28, 48 } -- jak mocno trzęsie się obraz i ile kawałków konfetti leci, zależnie od rzadkości
local SMG = { "papier", "osc", "puszka", "szmata" } -- jak brzmią śmieci z SM, gdy spadają na ziemię
-- czym brzmi sama rzecz (nazwy z Dzwieki.luau)
local function brzmi(it)
	local d = it.d
	if d.typ then return "rz" .. d.typ end
	if d.gdzie == "pier" or d.gdzie == "amulet" or d.para == "rozdzka" then return "rzbizu" end
	if d.r == "tarczad" then return "rzdeska" end
	return d.r:sub(-1) == "z" and "rzmetal" or "rzskora"
end
Kr.T = T
local sc = nil -- trwająca scena: { nr, it, t, st = sprężyny kotka, sm = śmieci, got = rzecz już w plecaku }
function Kr.trwa() return sc ~= nil end
function Kr.scena() return sc end
local function gl(x) x = math.clamp(x, 0, 1) return x * x * (3 - 2 * x) end
local function wyj(x) x = math.clamp(x, 0, 1) return 1 - (1 - x) ^ 3 end
local function we(a, b, x) return a + (b - a) * x end

-- tło sceny: ledwie widoczny mur, a po znalezieniu promienie w kolorze rzadkości (rysowane rzędami, bo obracają się na bieżąco)
local PROM = 14
local function tlo(w, h, cx, cy, jak, f)
	local zie = floor(h * .7) -- tu zaczyna się podłoga
	if jak then
		local J = R.farba(jak == 1 and PAL.karton or Rz.JAK[jak].ram)
		local a, b, kr = J[2], J[1], J[4]
		local kat, n = 2 * pi / PROM, PROM // 2
		for r = 0, h - 1 do
			local dy = r - cy + .5
			-- promienie, które ten rząd przecina, od lewej do prawej
			local l = { 0 }
			local od = dy > 0 and 0 or pi
			for i = 0, n do
				local t = (i + f / 8 * 2) * kat % pi
				if t > .004 and t < pi - .004 then local x = floor(cx + dy * cos(t) / sin(t)) if x > 0 and x < w then table.insert(l, x) end end
			end
			table.sort(l)
			table.insert(l, w)
			for i = 1, #l - 1 do
				local x, sz = l[i], l[i + 1] - l[i]
				if sz > 0 then
					local t = (math.atan2(dy, x + sz / 2 - cx) % (2 * pi) / kat - f / 8 * 2) % 2
					O.pkt(x, r, sz, 1, t < 1 and a or b)
					if t < 1 and r % 4 == 0 then for q = x + (-x + r) % 8, x + sz - 1, 8 do O.pkt(q, r, 1, 1, b) end end
				end
			end
		end
		O.wz(cx - 150, zie, 300, 68, function(q, r) if ((q - 150) / 150) ^ 2 + ((r - 34) / 34) ^ 2 < 1 and (q + r) % 3 == 0 then return kr end return nil end)
		return
	end
	local m, mc, mj = c(PAL.mrok), c(PAL.mrokc), c(PAL.mrokj)
	O.wz(0, 0, w, h, function(q, r)
		if r >= zie then
			local d = ((q - cx) / 190) ^ 2 + ((r - zie - 32) / 46) ^ 2
			if d < .72 then return (q + r) % 8 == 0 and r % 4 == 0 and m or mj end
			if d < 1 then return (q + r) % 2 == 0 and mj or m end
			return r == zie and INK or (q + r * 2) % 7 == 0 and mc or m
		end
		-- ściana z cegieł, ledwie widoczna
		local rz = r // 14
		if r % 14 == 0 or (q + rz % 2 * 17) % 34 == 0 then return mc end
		local nr = (q + rz % 2 * 17) // 34
		return (nr * 7 + rz * 13 + nr * rz * 3) % 23 == 0 and mj or m
	end)
end

-- gdzie jest kotek w chwili t: przesunięcie w bok i w dół od środka kartonu, wysokość nad ziemią, obrót, czy jest już w kartonie
-- karton spada obok kotka, a kotek stoi z lewej, bliżej kamery, więc widać go całego; do środka wpada dopiero dużym skokiem
local BOK, ZIEM = -112, 44
local function tor(t)
	if t < T.nur then
		local a, b, d = math.clamp((t - T.spad) / .3, 0, 1), math.clamp((t - T.podch) / .3, 0, 1), math.clamp((t - T.klapy) / .3, 0, 1)
		return BOK - 18 * gl(a) + 40 * gl(b) - 22 * wyj(d), ZIEM, 36 * sin(a * pi) + 7 * abs(sin(b * 2 * pi)) + 13 * sin(d * pi), 62 + 26 * gl(a), false
	elseif t < T.grzeb then
		local u = (t - T.nur) / (T.grzeb - T.nur)
		return BOK * (1 - u), we(ZIEM, 32, u), 255 * u * (1 - u), we(88, 38, gl(u)), u > .58
	elseif t < T.hop then return t < T.stop and 6 * sin((t - T.grzeb) * 6.5) or 0, 32, 0, 38, true end
	return 0, 46, 0, 38, true
end
-- poza kotka w chwili t: nadpisuje to, co policzyły sprężyny
local function poza(p, t)
	p.rol, p.kul, p.nogaR = nil, 0, 0
	if t < T.nur then
		local h = math.clamp((t - T.spad) / .3, 0, 1) -- przestraszony podskok, gdy karton uderza o ziemię
		local b = math.clamp((t - T.podch) / .3, 0, 1) -- podchodzi
		local u = gl((t - T.klapy + .2) / .2) -- łapie za klapy
		local v = wyj((t - T.klapy) / .22) -- i rozrywa je na boki
		local q = gl((t - T.nur + .17) / .15) -- kuca przed skokiem
		local s = sin(h * pi)
		p.glp = (t < T.spad and -22 or -22 + 28 * h) + 2 * u - 12 * v + 8 * q p.ucho = t < T.spad and 14 or -16 * s
		p.poch = -10 * s + 13 * u - 27 * v + 30 * q
		p.lpit = 16 + 120 * s + 86 * u + 60 * v - 190 * q p.pit = p.lpit
		p.lyaw = -56 * s + 14 * u - 66 * v + 50 * q p.yaw = -p.lyaw
		if b > 0 and b < 1 then p.noga, p.nogaR = 34 * sin(b * 3 * pi), nil end
		if h > 0 and h < 1 then p.nogaR = 24 * s end
		p.sq = 1 + .1 * s - .17 * q p.mruga = v > 0 and v < .5
	elseif t < T.grzeb then
		-- duży skok na główkę
		local u = (t - T.nur) / (T.grzeb - T.nur)
		p.rol = 158 * gl((u - .12) / .8) p.lpit, p.pit, p.lyaw, p.yaw = 156, 156, 12, -12 p.poch, p.glp = 6, 0 p.noga, p.nogaR = 0, 26 * (1 - u) + 6 p.sq = 1.16 - .16 * u
	elseif t < T.hop then
		-- głowa jest w środku: widać nogi, które wierzgają, i ogon; na koniec kotek zamiera, bo coś znalazł
		local s = min(t, T.stop) - T.grzeb
		local r = t < T.stop and 1 or 0
		p.rol = 158 + 7 * sin(s * 11) * r p.noga, p.nogaR = 46 * sin(s * 19) * r + 8 * (1 - r), nil p.skr = 14 * sin(s * 6.5) p.bok = 8 * sin(s * 8)
		p.z = .08 * abs(sin(s * 12)) p.lpit, p.pit = 130 + 40 * sin(s * 15), 130 - 40 * sin(s * 15)
		p.pel, p.pelb = 14, 34 * sin(s * 12) * r
	else
		-- wyskakuje i trzyma rzecz nad głową
		local u = wyj((t - T.hop) / .3)
		local s = max(0, t - T.koniec)
		p.z = .62 * sin(math.clamp((t - T.hop) / .42, 0, 1) * pi) + .06 * abs(sin(s * 4.2)) p.poch, p.glp, p.gl = we(50, -4, u), we(20, -14, u), 5 * sin(s * 2.1)
		p.lpit, p.pit, p.lyaw, p.yaw, p.noga, p.nogaR, p.skr = 146, 146, -62, 62, 0, 8, 0 p.ucho = 10 * abs(sin(s * 4.2)) p.mruga = s % 2.6 < .12 or s > .1 and s < .5
	end
end
-- rysuje całą scenę w oknie x, y, w, h
function Kr.rysuj(x, y, w, h, dt, czas)
	local t = sc.t
	local niski = h < 270
	local k, kk = niski and 2.2 or 2.5, niski and 2.15 or 2.45 -- wielkość kartonu i kotka
	local jak = t >= T.hop and sc.it.jak or nil
	-- po znalezieniu kotek odsuwa się w lewo i robi miejsce na kartę rzeczy
	local bok = gl((t - T.koniec + .22) / .3)
	local cx, dol = floor(w * (.5 - .18 * bok)), h - (niski and 60 or 66) -- środek i miejsce, w którym stoi karton
	local kl = { x, y, x + w, y + h }
	sc.cx, sc.dol = x + cx, y + dol
	if jak then
		-- szersze od okna, bo środek promieni jedzie razem z kotkiem
		local f, sz = floor(czas * 10) % 8, ceil(w * 1.38)
		O.zPamieci("kartonpr" .. f, `{w}{h}{jak}`, sz, h, x + cx - sz // 2, y, function() tlo(sz, h, sz // 2, dol - 110, jak, f) end, kl)
	else O.zPamieci("kartontlo", `{w}{h}`, w, h, x, y, function() tlo(w, h, w // 2, dol - 110) end) end
	-- karton: spada, odbija się, a przy grzebaniu trzęsie się na boki
	local by, bx = 0, 0
	if t < T.spad then by = -floor((1 - (t / T.spad) ^ 2) * (dol + 40)) elseif t < T.spad + .22 then by = -floor(sin((t - T.spad) / .22 * pi) * 11) end
	-- wielki napis uderza i trzęsie sceną
	local ws = jak and max(0, 1 - (t - T.hop - .1) / .35) or 0
	if ws > 0 and ws <= 1 then local m = WST[jak] * ws x += floor(sin(t * 71) * m + .5) y += floor(sin(t * 93) * m + .5) end
	local grz = t > T.grzeb and t < T.stop
	if grz then bx = floor(sin(t * 34) * 2.4 + .5) by = -abs(floor(sin(t * 17) * 2)) end
	if t > T.hop and t < T.hop + .25 then by = -floor(sin((t - T.hop) / .25 * pi) * 7) end
	local u = wyj((t - T.klapy) / .4)
	local BX, BY = x + cx + bx, y + dol + by
	local ska = k / 2.6
	local kx, ky = x + cx, y + dol - floor(62 * ska) -- tylna krawędź kartonu
	local dx, dy, wys, rot, wsr = tor(t)
	dx *= ska dy *= ska wys *= ska
	sc.odsw = (sc.odsw or 0) - dt
	if not sc.kot or sc.odsw <= 0 then
		sc.odsw = 1 / 24
		local p = K.krok(sc.st, 1 / 24, { v = 0, skret = 0, przysp = 0, glowa = 0 })
		poza(p, t)
		sc.kot = K.rysuj(sc.st, rot, sc.wy, kk, true)
	end
	local function kot() O.platW(sc.kot, kx + sc.kot.ox + floor(dx + .5), ky + sc.kot.oy + floor(dy - wys + .5), kl[1], kl[2], kl[3], wsr and y + dol - floor(14 * ska) or kl[4]) end
	local function pud(cz) local s = duszekP(sc.nr, k, u, cz) O.platW(s, BX + s.ox, BY + s.oy, kl[1], kl[2], kl[3], kl[4]) end
	-- cień pod kartonem
	local sz = floor(58 * k / 2.6 * math.clamp(1 + by / 260, .3, 1))
	O.wz(x + cx - sz, y + dol - 12, 2 * sz, 34, function(q, r) if ((q - sz) / sz) ^ 2 + ((r - 17) / 17) ^ 2 < 1 and (q + r) % 2 == 0 then return INK end return nil end)
	-- cień kotka, dopóki stoi albo leci obok kartonu
	if dx < -62 * ska then
		local r1 = floor(34 * ska * math.clamp(1 - wys / 190, .4, 1))
		local r2 = r1 // 3
		O.wz(floor(kx + dx) - r1, floor(ky + dy) - r2 + 2, 2 * r1, 2 * r2, function(q, r) if ((q - r1) / r1) ^ 2 + ((r - r2) / r2) ^ 2 < 1 and (q + r) % 2 == 0 then return INK end return nil end)
	end
	if not wsr then pud("tyl") pud("przod") kot() else pud("tyl") kot() pud("przod") end
	-- śmieci
	for _, q in sc.sm do
		local s = smiec(q.i, floor(q.t * 9) % 4)
		O.platW(s, floor(x + cx + q.x) - s.w // 2, floor(y + dol + q.y) - s.h // 2, kl[1], kl[2], kl[3], kl[4])
	end
	if t >= T.stop and t < T.hop then O.napisSr("!", x + cx, y + dol - floor(152 * ska) - floor(8 * abs(sin((t - T.stop) * 9))), cZOL, 5) end
	-- znaleziona rzecz wyjeżdża z kartonu nad głowę
	if t >= T.hop then
		local v = wyj((t - T.hop) / .36)
		local iy = y + dol - floor(we(60, 172, v) * kk / 2.45) - floor(3 * sin(czas * 3))
		local s = Rz.ikona(sc.it)
		if not sc.ob then sc.ob = sc.it.jak > 1 and R.obwodka({ w = s.w, h = s.h, col = s.col, z = buffer.create(s.w * s.h), ox = 0, oy = 0 }, PAP, 1) or s end
		O.ikonaSk(sc.ob, kx, iy, we(.4, 1.5, v))
		if sc.it.jak > 1 then for i = 0, 2 + sc.it.jak do local a = czas * 1.3 + i * 2 * pi / (3 + sc.it.jak) local m = 2 + floor(2.5 * abs(sin(czas * 4 + i * 1.7))) O.gwiazdka(floor(kx + cos(a) * 56 * v), floor(iy + sin(a) * 36 * v), m, i % 2 == 0 and PAP or cZOL) end end
		-- konfetti
		for _, q in sc.konf do
			local X_, Y_, m = floor(x + w // 2 + q.x), floor(y + dol + q.y), q.k
			if X_ > kl[1] + 1 and X_ + m < kl[3] - 1 and Y_ > kl[2] + 1 and Y_ + m < kl[4] - 1 then O.pkt(X_ - 1, Y_ - 1, m + 2, m + 2, INK) O.pkt(X_, Y_, m, m, q.c) end
		end
		-- błysk w chwili uderzenia napisu
		local b = t - T.hop - .08
		if jak > 1 and b > 0 and b < .1 then
			if b < .05 then O.pkt(kl[1], kl[2], w, h, PAP) else O.wz(kl[1], kl[2], w, h, function(q, r) return (q + r) % 2 == 0 and PAP or nil end) end
		end
	end
end
-- wielki napis z rzadkością: wpada, uderza, a potem zjeżdża pod kotka i robi miejsce statystykom; px, w = okno, prawy = gdzie zaczyna się karta
local function napis(px, w, y, h, prawy, czas)
	local jak, s = sc.it.jak, sc.t - T.hop
	if s < 0 then return end
	local t = NAP[jak]
	local J = R.farba(jak == 1 and PAL.karton or Rz.JAK[jak].ram)
	local function szer(k) return O.dlN(t, k) end
	-- największe litery, które mieszczą się na środku sceny i potem w miejscu obok karty
	if not sc.kd then
		local ks, kd = 9, 7
		while ks > 4 and szer(ks) > w * .72 do ks -= 1 end
		while kd > 2 and szer(kd) > prawy - px - 14 do kd -= 1 end
		sc.ks, sc.kd = min(ks, 3 + 2 * jak), min(kd, 3 + jak)
	end
	local u = gl((sc.t - T.koniec + .22) / .24) -- odjeżdża tuż przed kartą
	local k = s < .035 and sc.ks + 5 or s < .07 and sc.ks + 3 or s < .1 and sc.ks + 1 or s < .15 and sc.ks - 1 or floor(we(sc.ks, sc.kd, u) + .5)
	local sz = szer(k)
	local sr = floor(we(px + w / 2, math.clamp(sc.cx, px + 6 + sz / 2, max(px + 6 + sz / 2, prawy - 6 - sz / 2)), u))
	local sy = floor(we(y + h * .62, y + h - 46 - k * 5, u))
	local X_ = sr - sz // 2
	local fala, gl_ = jak > 2 and s > .2, jak == 4 and floor(czas * 16) % 22 or -1
	for i = 1, #t do
		local z = t:sub(i, i)
		local dy = fala and floor(sin(czas * 6 - i * .7) * k * .45 + .5) or 0
		O.napisSr(z, X_, sy + dy + max(1, k // 2), J[4], k, true) -- gruby spód litery
		O.napisSr(z, X_, sy + dy, (jak == 1 or i == gl_) and PAP or jak == 4 and c(PAL.blyskj) or c(Rz.JAK[jak].c), k, true)
		X_ += O.dlN(z, k) - 4
	end
	-- nazwa rzeczy pod spodem, dopóki nie ma karty
	if s > .16 and u <= 0 then local n = Rz.nazwa(sc.it) O.napisSr(n, sr, sy + k * 6 + 12, PAP, O.dlN(n, 3) > w - 12 and 2 or 3) end
end
-- upływ czasu: dźwięki, śmieci, koniec
local grane = {} -- dłuższe dźwięki tej sceny, do uciszenia, gdy gracz ją pominie albo otworzy następny karton
local function graj(n, ...) table.insert(grane, X.dzwiek(n, ...) or nil) end
local function ucisz() for _, f in grane do f() end table.clear(grane) end
local function bylo(t0, t, kiedy) return t0 < kiedy and t >= kiedy end
function Kr.krok(dt)
	local t0 = sc.t
	sc.t += dt
	local t = sc.t
	if bylo(t0, t, T.spad) then X.dzwiek("karton", .95, .8) X.dzwiek("pada", .5, 1.1) end
	if bylo(t0, t, T.klapy) then X.dzwiek("kartonz", 1.3) X.dzwiek("karton", 1, 1.15) X.dzwiek("szur") end
	if bylo(t0, t, T.nur) then X.dzwiek("zryw", .6, 1.2) end
	if bylo(t0, t, T.grzeb) then graj("grzeb") end
	if t > T.grzeb and t < T.stop - .1 then
		sc.nast = (sc.nast or 0) - dt
		if sc.nast <= 0 then
			sc.nast = g:NextNumber(.16, .3)
			sc.nrS = (sc.nrS or 0) + 1
			X.dzwiek("szur", g:NextNumber(.7, 1.1), g:NextNumber(.9, 1.35), .02) if sc.nrS % 2 == 0 then X.dzwiek("rzut", .35, g:NextNumber(1, 1.4)) end
			if sc.nrS % 4 == 1 then X.dzwiek("papier", .8) end
			local str = sc.nrS % 2 == 0 and 1 or -1
			table.insert(sc.sm, { i = (sc.nrS - 1) % #SM + 1, t = g:NextNumber(0, 1), x = str * g:NextNumber(4, 22), y = -62, vx = str * g:NextNumber(60, 190), vy = -g:NextNumber(210, 330), dol = g:NextNumber(4, 34) })
		end
	end
	for _, q in sc.sm do
		if not q.lezy then
			q.t += dt q.vy += 760 * dt q.x += q.vx * dt q.y += q.vy * dt
			if q.vy > 0 and q.y > q.dol then if q.odb then q.lezy = true else q.odb = true q.vy *= -.32 q.vx *= .45 X.dzwiek(SMG[q.i], 1, g:NextNumber(.9, 1.15), .06) end q.y = q.dol end
		end
	end
	if bylo(t0, t, T.stop) then ucisz() X.dzwiek("wezel", 1, 1.2) graj("werbel") end
	local jak = sc.it.jak
	if bylo(t0, t, T.hop) then
		X.dzwiek("zryw", .9, 1.05) graj("traf" .. jak)
		local J = R.farba(jak == 1 and PAL.karton or Rz.JAK[jak].ram)
		local kol = { J[1], J[2], PAP, cZOL }
		for i = 1, KON[jak] do
			local a = g:NextNumber(-1, 1)
			sc.konf[i] = { x = a * 24, y = -70, vx = a * g:NextNumber(120, 460), vy = -g:NextNumber(150, 470), k = g:NextInteger(3, 6), c = kol[i % #kol + 1] }
		end
	end
	if bylo(t0, t, T.hop + .12) then graj(brzmi(sc.it), 1.1) end
	if jak == 4 and bylo(t0, t, T.hop + .7) then graj("wiwat") end
	for i = #sc.konf, 1, -1 do
		local q = sc.konf[i]
		q.vy += 620 * dt q.vx *= 1 - 1.4 * dt q.x += q.vx * dt q.y += q.vy * dt
		if q.y > 90 then table.remove(sc.konf, i) end
	end
	if t >= T.koniec then Kr.oddaj() end
end
-- rzecz ma swoje miejsce w plecaku od chwili kupna, ale widać ją tam dopiero po znalezieniu
function Kr.oddaj()
	if not sc or sc.got then return end
	sc.got = true
	sc.it.leci = nil
	Po.wersja += 1
	H.wpadlo(sc.it, Rz.nazwa(sc.it), sc.it.jak)
end
function Kr.zamknij() ucisz() if sc then Kr.oddaj() sc = nil return true end return false end
function Kr.nowaScena(nr, it)
	ucisz()
	local wy = table.clone(Po.wyglad) wy.lewa, wy.prawa = nil, nil
	wy.stroj = { t = PAL.kamizelka, n = PAL.portki, b = PAL.skora, szal = PAL.peleryna } -- bez peleryny, żeby było widać ogon i łapki
	sc = { nr = nr, it = it, t = 0, st = K.nowy(), sm = {}, konf = {}, wy = wy, wier = 0 }
end

-- ---------- zakładka ----------
local wyb = 1 -- który karton jest wybrany
local LW = 192 -- szerokość kolumny z kartonami
function Kr.klucz() return `{wyb} {sc and (sc.got and 2 or 1)}` end
local function otworz()
	local b = Kr.BOX[wyb]
	if X.kot.zl < b.cena then H.nie("NOT ENOUGH GOLD") return end
	local rodz, jak = Kr.los(wyb)
	local it = Rz.nowy(Rz.odmiana(rodz), jak)
	if not Po.dodaj(it) then H.nie("BAG FULL") return end
	it.leci = true
	X.kot.zl -= b.cena
	X.dzwiek("kasa")
	Po.wersja += 1
	Kr.nowaScena(wyb, it)
end
Kr.otworz = otworz
-- y = gdzie kończą się zakładki
function Kr.rozloz(p, y)
	if sc then
		table.clear(p.st)
		p.st[1] = { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 }
		if sc.got then
			local w1, w2 = O.dlN("NICE", 2) + 30, O.dlN("AGAIN " .. kasa(Kr.BOX[sc.nr].cena), 2) + 42
			local x, yy = max(14, floor(p.w * .28) - (w1 + w2 + 8) // 2), p.h - 44
			table.insert(p.st, { typ = "kok", x = x, y = yy, w = w1, h = 30 })
			table.insert(p.st, { typ = "kzn", x = x + w1 + 8, y = yy, w = w2, h = 30 })
		end
		table.insert(p.st, { typ = "ks", x = 8, y = 32, w = p.w - 16, h = p.h - 40 })
		return
	end
	local h = p.h - y - 10
	for i in Kr.BOX do table.insert(p.st, { typ = "kb", id = i, x = 12, y = y + (i - 1) * ((h + 5) // 3), w = LW, h = (h + 5) // 3 - 5 }) end
	local x = 12 + LW + 6
	local kr = (p.w - x - 12 + 4) // 8
	local hk = (h - 24 - 36) // 3
	for i in Kr.CO do table.insert(p.st, { typ = "ki", id = i, x = x + (i - 1) % 8 * kr, y = y + 24 + (i - 1) // 8 * hk, w = kr - 4, h = hk - 4 }) end
	table.insert(p.st, { typ = "kop", x = p.w - 12 - 172, y = p.h - 10 - 32, w = 172, h = 32 })
end
local function guzik(s, t, cena, ok)
	local f = R.farba(ok and PAL.ziel or PAL.szary)
	O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
	if not cena then O.napisSr(t, s.x + s.w // 2, s.y + s.h // 2 - 1, PAP, 2) return end
	local ck = kasa(cena)
	local a, b = O.dlN(t, 2), O.dlN(ck, 2)
	local x = s.x + (s.w - a - b - 24) // 2
	O.napisSr(t, x, s.y + s.h // 2 - 1, PAP, 2, true) O.znak("zl", x + a + 6, s.y + s.h // 2 - 7) O.napisSr(ck, x + a + 22, s.y + s.h // 2 - 1, ok and PAP or cCZJ, 2, true)
end
function Kr.rys(p)
	if sc then
		O.owal(6, 30, p.w - 12, p.h - 36, 3, INK)
		return
	end
	local b = Kr.BOX[wyb]
	local pierw = true
	for _, s in p.st do
		if s.typ == "kb" then
			local q, tu = Kr.BOX[s.id], s.id == wyb
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, tu and c(PAL.tlorz) or PAP)
			if tu then O.obrys(s.x + 3, s.y + 3, s.w - 6, s.h - 6, 2, c(PAL.zlotoc)) end
			O.ikonaSr(duszekP(s.id, s.h < 76 and 1.1 or 1.25, 0, "cale"), s.x + 40, s.y + s.h // 2)
			O.tekst(q.m, s.x + 80, s.y + s.h // 2 - 18, INK)
			O.znak("zl", s.x + 80, s.y + s.h // 2 + 3) O.tekst(kasa(q.cena), s.x + 97, s.y + s.h // 2 + 5, INK)
		elseif s.typ == "ki" then
			if pierw then
				-- szanse na rzadkość nad tabelą rzeczy
				pierw = false
				local x = s.x
				for j, v in b.r do
					if v > 0 then
						local J, t = Rz.JAK[j], `{Rz.JAK[j].n} {v}%`
						local w = O.szer(t) + 11
						O.owal(x, s.y - 24, w, 20, 5, INK) O.owal(x + 2, s.y - 22, w - 4, 16, 3, c(J.tlo))
						O.pkt(x + 5, s.y - 8, w - 10, 2, c(J.ram))
						O.tekst(t, x + 6, s.y - 21, INK)
						x += w + 3
					end
				end
			end
			local q = Kr.CO[s.id]
			H.okienko(s.x, s.y, s.w, s.h, c(PAL.tlozw), false)
			local ik = Rz.ik(q[1])
			if s.h < 58 then O.ikonaSk(ik, s.x + s.w // 2, s.y + 20, .82) else O.ikonaSr(ik, s.x + s.w // 2, s.y + 24) end
			O.napisSr(q[2] .. "%", s.x + s.w // 2, s.y + s.h - 9, PAP, 2)
		elseif s.typ == "kop" then
			guzik(s, "OPEN", b.cena, X.kot.zl >= b.cena)
			O.tekst("One random item inside", 12 + LW + 6, s.y + 11, cSZ)
		end
	end
end
function Kr.zywe(p, px, py, czas, dt)
	if not sc then return end
	local uw = { "It's in your bag!", cZIE }
	sc.kw = sc.kw or H.szerRzeczy(sc.it, uw)
	Kr.krok(dt)
	Kr.rysuj(px + 8, py + 32, p.w - 16, p.h - 40, dt, czas)
	if sc.got and p.a >= 1 then
		if not sc.karta then sc.karta = true H.ulozone() end
		for _, s in p.st do
			local q = { x = px + s.x, y = py + s.y, w = s.w, h = s.h }
			if s.typ == "kok" then O.zPamieci("kartok", "", s.w, s.h, q.x, q.y, function() guzik({ x = 0, y = 0, w = s.w, h = s.h }, "NICE", nil, true) end)
			elseif s.typ == "kzn" then local ok = X.kot.zl >= Kr.BOX[sc.nr].cena O.zPamieci("kartzn", `{ok}{sc.nr}`, s.w, s.h, q.x, q.y, function() guzik({ x = 0, y = 0, w = s.w, h = s.h }, "AGAIN", Kr.BOX[sc.nr].cena, ok) end) end
		end
		-- statystyki wskakują jedna po drugiej, każda z coraz wyższym dźwiękiem
		local s = sc.t - T.koniec
		local n = max(0, floor((s - .1) / WIE) + 1)
		local _, _, ile = H.kartaRzeczy(3, sc.it, false, { pr = px + p.w - 18 }, py + 42 + floor(18 * (1 - wyj(s / .16))), false, uw, n, n > 0 and (s - .1) % WIE < .055)
		if n > sc.wier and sc.wier < ile then X.dzwiek("wiersz", 1, 1 + .07 * min(n, ile), .02) end
		sc.wier = n
	end
	napis(px + 8, p.w - 16, py + 32, p.h - 40, px + p.w - 18 - sc.kw, czas)
end
function Kr.wcisk(s, prawy)
	if s.typ == "kb" then if not prawy and wyb ~= s.id then wyb = s.id H.odznacz() H.ulozone() X.dzwiek("karton", .6, 1.3) end
	elseif s.typ == "ki" then if X.dotyk then H.zaznacz(s) X.dzwiek("klik") end
	elseif s.typ == "kop" then if not prawy then H.odznacz() otworz() H.ulozone() end
	elseif s.typ == "ks" then
		-- kliknięcie w scenę: najpierw pomija grzebanie, potem od razu pokazuje wszystkie statystyki
		if prawy or not sc then return true end
		if sc.t < T.hop then sc.t = T.hop - .001 ucisz() elseif sc.t < T.koniec + 1.4 then sc.t = max(sc.t, T.koniec + 1.4) end
	elseif s.typ == "kok" then if not prawy then ucisz() sc = nil H.ulozone() X.dzwiek("klik") end
	elseif s.typ == "kzn" then
		if not prawy then
			local stara = sc
			sc = nil otworz()
			if not sc then sc = stara end
			H.ulozone()
		end
	else return false end
	return true
end
local WZO = {} -- zwykłe egzemplarze do kart w tabeli
function Kr.karta(s, p)
	if s.typ == "ks" then return end
	O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, s.typ == "ki" and cZOL or PAP)
	if s.typ ~= "ki" then return end
	local q = Kr.CO[s.id]
	WZO[q[1]] = WZO[q[1]] or Rz.wzor(q[1])
	local it, uw = WZO[q[1]], { #Rz.ODM[q[1]] > 1 and `{q[2]}% chance, 1 of {#Rz.ODM[q[1]]} kinds` or `{q[2]}% chance in every box`, cZIE }
	local w = H.szerRzeczy(it, uw)
	H.kartaRzeczy(1, it, false, p.x > w + 6 and p.x - w - 6 or p.x + 12, p.y + s.y - 24, false, uw)
end
return Kr
