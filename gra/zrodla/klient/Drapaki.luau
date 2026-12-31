--!native
--!optimize 2
-- Drapaki: kocie punkty odrodzenia. Kotek podchodzi, dzwonek się zapala i od tej chwili da się tu wrócić z dużej mapy (Teren.luau), a po porażce kotek wstaje przy ostatnim drapaku.
-- Miejsca wynikają z samego układu krainy, więc w grze z innymi stoją u wszystkich tak samo; zapala je każdy sobie.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Sc, Mi = require(script.Parent.Scenka), require(script.Parent.Miejsca)
local floor, max, min, abs, sin, cos, pi = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi
local Dr = { wersja = 0 }
local NAJ = 5 -- najwięcej drapaków na jednej mapie (bez startu)
local NA = 170 -- jeden drapak na tyle kratek mapy
local GEST = .8 -- ile sekund kotek zbiera się do skoku; cios to przerywa
local G, kot = nil, nil -- to samo, co dostaje Portal
local Ka_ = nil
local function Ka() Ka_ = Ka_ or require(script.Parent.Kampania) return Ka_ end
local g = Random.new()
local c = O.c
local PUN = {} -- [kraina] = drapaki po kolei od wejścia
local ost = {} -- [kraina] = ostatni, przy którym był kotek
local ot = nil -- zbieranie się do skoku: { t, mig, x, y }
local mowil = false

-- ---------- wygląd ----------
-- słupek owinięty sznurkiem, domek z dziurą, legowisko z uszami i dzwonek; zgaszony jest szary, zapalony ma złoty dzwonek i zielone legowisko
local function drapak(a, f)
	local o = R.model(30, 1.25)
	local l1, l2 = a and PAL.ziel or PAL.szary, a and PAL.zielj or PAL.szaryj
	o:m(0, 0, 0, 21, 19, 2.2, PAL.wieko) o:m(0, 0, 2.2, 19, 17, .8, PAL.skrzynia)
	-- domek
	o:m(-3.4, 1, 3, 11, 12, 9, l1) o:m(-3.4, 1, 12, 12.4, 13.4, 1.6, l2)
	o:m(-3.4, -5.2, 4, 6, .6, 5, PAL.mrokc) o:m(-3.4, -5.2, 9, 4, .6, 1.2, PAL.mrokc)
	if a then for q = -1, 1, 2 do o:m(-3.4 + q * 1.5, -5.6, 6.6, 1.1, .4, f % 8 == 0 and .4 or 1.4, PAL.swiatlo) end end
	-- słupek
	for i = 0, 10 do o:m(5.4, 1, 3 + i * 2, i % 2 == 0 and 4.6 or 4.1, i % 2 == 0 and 4.6 or 4.1, 2, i % 2 == 0 and PAL.piasek or PAL.piasekc) end
	o:m(-6.6, 3.4, 13.6, 2.6, 2.6, 11.4, PAL.skoraj)
	-- legowisko z uszami
	o:m(0, 1, 25, 18, 14, 1.8, PAL.wieko)
	o:m(0, 1, 26.8, 16.4, 12.6, 1.6, l1) for q = -1, 1, 2 do o:m(q * 7.4, 1, 28, 2.4, 13, 2.2, l2) o:m(0, 1 + q * 5.6, 28, 15, 2.2, q > 0 and 4.4 or 1.6, l2) end
	for q = -1, 1, 2 do for i = 0, 2 do o:m(q * (5 + i * .3), 6.6, 32.2 + i * 1.4, 4.4 - i * 1.3, 2, 1.5, l2) end o:m(q * 5, 5.5, 32.4, 2, .5, 1.8, PAL.roz) end
	-- łapka na oparciu
	local k = a and PAL.papier or PAL.latarnia
	o:m(0, -5.9, 25.2, 3, .6, 1.4, k)
	-- dzwonek na sznurku
	local w = a and sin(f * pi / 4) * 1.3 or 0
	o:m(7.6 + w * .3, -5.6, 21, .7, .7, 4.2, PAL.skoraj)
	local z, z2 = a and PAL.zloto or PAL.szaryj, a and PAL.zlotoc or PAL.szary
	o:m(7.6 + w * .7, -5.6, 18.4, 2.6, 2.6, 2.6, z) o:m(7.6 + w, -5.6, 16.6, 4.2, 4.2, 2, z) o:m(7.6 + w, -5.6, 15.8, 4.8, 4.8, .9, z2) o:m(7.6 + w * 1.4, -5.6, 14.7, 1.3, 1.3, 1.1, PAL.latarnia)
	return R.duszek(o, { prog = .5 })
end
Dr.model = drapak
local PAM = {}
local function obraz(a, f) local k = a and f + 1 or 0 if not PAM[k] then PAM[k] = drapak(a, f) end return PAM[k] end

-- ---------- gdzie stoją ----------
-- t = { srodek, znak, pok, boss = numer sali bossa } z Kampanii
local function odl(n, t, S)
	local d, kol, a = { [S] = 0 }, { S }, 1
	while kol[a] do
		local p = kol[a] a += 1
		local e = d[p] + 1
		for _, r in { 1, -1, 1000, -1000 } do
			local b = p + r
			if not d[b] then local z = t.znak(n, b % 1000, b // 1000) if z ~= " " and z ~= "" and z ~= "~" and z ~= "L" then d[b] = e table.insert(kol, b) end end
		end
	end
	return d, kol
end
function Dr.buduj(n, l, t)
	PUN[n], ost[n] = {}, nil
	Dr.wersja += 1
	local st = Mi.START[n]
	local S = nil
	for j = 0, O.mgla[n].wier - 1 do for i = 0, O.mgla[n].kol - 1 do if t.znak(n, i, j) == "S" then S = j * 1000 + i end end end
	if not S or not st then return end
	local nr = t.pok.nr
	local dS, kol = odl(n, t, S)
	-- z każdej polany jedno najlepsze miejsce: wolne dookoła, z dala od potworów i skarbów
	local naj = {}
	for _, q in kol do
		local k, i, j = nr[q], q % 1000, q // 1000
		if not k or k == t.boss or k == nr[S] or dS[q] < 7 or #t.pok.kr[k] < 20 then continue end -- w małych kątach łatwo go minąć
		local ok = true
		for a = -1, 1 do for b = -1, 1 do if t.znak(n, i + a, j + b) ~= "." or nr[q + b * 1000 + a] == t.boss then ok = false end end end
		if not ok then continue end
		local x, y = t.srodek(n, i, j)
		for _, p in { { 0, 0 }, { 1.2, 0 }, { -1.2, 0 }, { 0, 1.2 }, { 0, -1.2 }, { .3, -2 }, { 2.1, -.2 }, { 2.6, -.2 }, { 2.1, -.7 } } do if G.zajete(x + p[1], y + p[2]) then ok = false end end
		for _, o in l do if o.sk and (o.x - x) ^ 2 + (o.y - y) ^ 2 < 60 then ok = false end end
		if not ok then continue end
		local oc = 0
		for _, w in G.wrogowie do if w.bt then oc += max(0, 1 - ((w.x - x) ^ 2 + (w.y - y) ^ 2) / 144) end end
		oc += dS[q] * .001 -- przy remisie bliżej wejścia
		if not naj[k] or oc < naj[k].oc then naj[k] = { q = q, x = x, y = y, oc = oc, k = k } end
	end
	local kand = {}
	for _, e in naj do table.insert(kand, e) end
	table.sort(kand, function(a, b) return a.q < b.q end)
	for _, e in kand do e.d = odl(n, t, e.q) end
	-- pierwszy stoi najbliżej areny, następne tam, gdzie najbardziej skracają drogę na całej mapie
	local wyb, dr = {}, {}
	for _, q in kol do dr[q] = dS[q] end
	local function bierz(e) table.insert(wyb, e) table.remove(kand, table.find(kand, e)) for _, q in kol do dr[q] = min(dr[q], e.d[q] or 999) end end
	if t.boss then
		local m, w = nil, 1e9
		for _, e in kand do for _, q in kol do if nr[q] == t.boss and e.d[q] and e.d[q] < w then m, w = e, e.d[q] end end end
		if m then bierz(m) end
	end
	local ile = math.clamp(floor(#kol / NA + .5), 1, NAJ)
	while #wyb < ile and #kand > 0 do
		local m, w = nil, 1e9
		for _, e in kand do
			local s = 0
			for _, q in kol do s += min(dr[q], e.d[q] or 999) end
			if dr[e.q] >= 7 and s < w then m, w = e, s end
		end
		if not m then break end
		bierz(m)
	end
	table.sort(wyb, function(a, b) return dS[a.q] < dS[b.q] end)
	for i, e in wyb do
		local o = { id = `{n}drap{i}`, drap = true, nr = i, x = e.x, y = e.y, z = 0, q = e.q, st = { e.x + 2.1, e.y - .2 }, tab = "CHECKPOINT", ik = "mp_drap0", kol = PAL.szary, wz = 4.6, blok = true }
		o.rys = function(cz) return obraz(o.akt, o.akt and floor(cz * 7) % 8 or 0) end
		o.gdy = function() if o.akt then G.okno() end end
		table.insert(PUN[n], o) table.insert(l, o)
	end
end

-- ---------- zapalanie i odradzanie ----------
local function zapal(o)
	o.akt, o.ik, o.kol = true, "mp_drap", PAL.zielc
	o.tab = `CHECKPOINT {o.nr}`
	Dr.wersja += 1 Ka().wersja += 1
	G.dzwiek("poziom", .45, 1.25) G.dzwiek("osc", 1, 1.2)
	G.krag(o.x, o.y, 2.8, .45, c(PAL.zielj)) G.krag(o.x, o.y, 1.7, .3, c(PAL.zloto))
	for _ = 1, 18 do local a = g:NextNumber(0, 6.28) G.kostka(o.x + cos(a), o.y + sin(a), g:NextNumber(.5, 3), ({ PAL.zielj, PAL.zloto, PAL.papier })[g:NextInteger(1, 3)], 5, .24) end
	if mowil then G.napis("CHECKPOINT!", c(PAL.zielj))
	else mowil = true Ka().baner("CHECKPOINT!", G.dotyk and "tap the map to come back here" or "press M to come back here", c(PAL.zielj)) end
end
-- gdzie kotek wstaje po porażce (nil = na początku krainy)
function Dr.odrodz() local o = ost[O.gdzie] if o then return { o.st[1], o.st[2] } end return nil end
function Dr.lista(n) return PUN[n] or {} end
function Dr.zapomnij(n) PUN[n], ost[n] = nil, nil Dr.wersja += 1 end

-- ---------- skok do drapaka ----------
local wola = -9
local function nie(t) if G.czas() - wola > .8 then wola = G.czas() G.dzwiek("nie") G.napis(t, R.PAP) end end
function Dr.jedz(x, y)
	if not G or kot.hp <= 0 or ot then return end
	if Sc.jest() then nie("NOT DURING THE SHOW") return end
	if Mi.zajety() or kot.anim == "czyta" then return end
	if Ka().zamknieta() and not kot.przez then nie("THE ARENA IS SEALED") return end
	if require(script.Parent.Samouczek).trzyma() then return end
	G.zamknij()
	kot.anim, kot.t, kot.blok = "stoi", 0, false
	kot.scena = { v = 0, gest = true }
	ot = { t = 0, mig = kot.mig, x = x, y = y }
	G.dzwiek("nawija", .8, 1.25) G.dzwiek("szur", .7, 1.3)
end
function Dr.krok(dt, n)
	if ot then
		local q = ot
		local zle = kot.hp <= 0 or kot.mig > q.mig + .01
		q.mig = kot.mig
		q.t += dt
		if zle or q.t >= GEST then
			ot = nil
			if kot.scena and kot.scena.gest then kot.scena = nil end
			if zle then if kot.hp > 0 then G.napis("INTERRUPTED!", c(PAL.czerj)) G.dzwiek("zaciska", .8, .8) end
			else G.dzwiek("zryw", .9, 1.3) G.krag(kot.x, kot.y, 2, .3, c(PAL.zielj)) Mi.przerzuc(G.wolne(q.x, q.y)) end
		elseif g:NextNumber() < dt * 30 then local a = g:NextNumber(0, 6.28) G.kostka(kot.x + cos(a), kot.y + sin(a), .2, ({ PAL.zielj, PAL.papier })[g:NextInteger(1, 2)], 4, .2) end
		return
	end
	if kot.hp <= 0 then return end
	for _, o in PUN[n] or {} do
		if (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2 < 9 then
			if not o.akt then zapal(o) end
			ost[n] = o
		elseif o.akt and g:NextNumber() < dt * 1.5 then G.kostka(o.x + .6, o.y - .5, 1.4, PAL.zloto, 1.2, .16) end
	end
end
function Dr.start(q) G = q kot = q.kot end
return Dr
