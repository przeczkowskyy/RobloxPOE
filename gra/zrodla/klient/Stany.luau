--!native
--!optimize 2
-- Stany przeciwników: podpalenie, zamrożenie i porażenie oraz kolorowe liczby obrażeń. Wszystkie liczby do strojenia są na górze.
local PAL = require(script.Parent.Paleta)
local R, O, M = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Modele)
local Po, Cz = require(script.Parent.Postac), require(script.Parent.Czary)
local St = {}
local floor, sin, cos, abs, min, max, pi = math.floor, math.sin, math.cos, math.abs, math.min, math.max, math.pi
local g = Random.new()
local G = nil -- wrogowie, ubytek, smierc, napis, kostka, dzwiek, krag, wstrzas

-- podpalenie: każde trafienie ogniem dokłada stos, a stos co sekundę zadaje część obrażeń od ognia z tego trafienia
local OGIEN = { czesc = .2, trwa = 4, stosy = 8 }
-- BAZA nakładania (100%): cios bronią dokłada 1 stos, umiejętność 2 stosy swojego żywiołu, a ogień zawsze 1.
-- Zimno i błyskawice działają po zebraniu progu, który zależy od wielkości przeciwnika.
-- Statystyki Ignite, Freeze i Shock Buildup z drzewka powiększają każdy dokładany stos: przy +50% cios daje 1,5 stosu.
local PROG = { krolik = 6, golem = 10, duzy = 20, kulka = 10 }
local function razy(el) return math.max(.2, 1 + Po.S.nak[el] / 100) end
local ZNIKA = 5 -- po tylu sekundach bez trafienia stosy zaczynają spadać
-- lód: ile trwa, ile ciosów wytrzyma rzeźba, jaka część pełnego życia dochodzi przy rozbiciu, na ile potem jest odporny
local LOD = { trwa = 3, duzy = 2, ciosy = 3, zycie = .18, zyciedu = .07, odporny = 4 }
-- porażenie: jaka część zebranych obrażeń od błyskawic wyładowuje się naraz, ile trwa ogłuszenie, jak daleko skacze iskra
local PRAD = { czesc = .6, trwa = 1.5, duzy = 1, skok = 5, odporny = 3 }

-- krwawienie (Bleed Chance): cios otwiera ranę, która przez parę sekund oddaje część jego obrażeń; naraz najwyżej tyle ran
local KREW = { czesc = .7, trwa = 4, ran = 3 }

local c = O.c
local KOL = { ogien = c(PAL.ogien), zimno = c(PAL.zimno), blysk = c(PAL.blysk), chaos = c(PAL.chaosj), kolc = c(PAL.stalj), krwaw = c(PAL.czerj) }
local JAS = { ogien = c(PAL.ogienj), zimno = c(PAL.zimnoj), blysk = c(PAL.blyskj), krwaw = c(PAL.czer) }
local PAP, ZL, CZE = R.PAP, c(PAL.zloto), c(PAL.pasekc)
local odl, poz = {}, {} -- lecące odłamki i rzeczy odłożone w czasie
St.KOL = KOL

function St.start(x) G = x end
local function stosy() return Po.S.spec.zelazo and 12 or OGIEN.stosy end
St.BAZA = { prog = PROG, stosy = stosy }
function St.sprzataj() table.clear(odl) table.clear(poz) end
function St.pozniej(t, f) table.insert(poz, { t = t, f = f }) end
local function duzy(w) return w.k > 1 end
function St.prog(w) return (w.bt and w.bt.prog or duzy(w) and PROG.duzy or PROG[w.typ]) * (Po.S.spec.zywiolak and .8 or 1) end
local function wys(w) return w.bt and w.bt.wys or w.typ == "golem" and 5.6 * w.k or w.typ == "kulka" and 2.7 or 2.2 end
St.wys = wys
function St.pasek(w) return w.bt and w.bt.pas or w.typ == "golem" and 6.6 * w.k or w.typ == "kulka" and 3.5 or 2.6 end -- wysokość paska życia
-- wysokość tuż nad paskiem życia i wierszami stanów: tam wyskakują liczby obrażeń
function St.nad(w)
	local n = (w.og and 1 or 0) + ((w.zi or w.lod) and 1 or 0) + ((w.bk or w.stun) and 1 or 0) + (w.kr and 1 or 0)
	return St.pasek(w) + (w.el and 1.5 or .5) + n * 14 / R.KZ -- u elity jeszcze ponad imieniem
end
function St.czysc(w) w.og, w.zi, w.bk, w.bks, w.lod, w.rz, w.stun, w.nieL, w.nieB, w.zn, w.kr = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil end
local function sprawdz(w) if w.hp <= 0 then G.smierc(w) end end

-- ---------- lód ----------
local function rozrzuc(w, sila)
	-- kawałki rzeźby rozlatują się z miejsca, w którym stała
	local s = w.rz
	if not s then return end
	for _, q in R.potlucz(s, duzy(w) and 22 or w.typ == "golem" and 15 or 9, g:NextInteger(1, 9999)) do
		-- kierunek na ekranie zamieniony na kierunek na planszy
		local a, b = q.dx * 8, -q.dy * 3 + g:NextNumber(-2, 2)
		table.insert(odl, { s = q.s, x = w.x, y = w.y, z = w.z, dol = q.dol, vx = (a - b) * .7 * sila + g:NextNumber(-1, 1), vy = (a + b) * .7 * sila + g:NextNumber(-1, 1), vz = g:NextNumber(3, 9), t = g:NextNumber(.7, 1.25) })
	end
	for _ = 1, floor(8 + w.r * 12) do G.kostka(w.x + g:NextNumber(-.6, .6) * w.r, w.y + g:NextNumber(-.6, .6) * w.r, g:NextNumber(.3, wys(w)), ({ PAL.zimno, PAL.zimnoj, PAL.papier })[g:NextInteger(1, 3)], 7) end
	G.dzwiek("rozbicie", 1, duzy(w) and .8 or 1)
end
function St.rozpad(w) if w.lod then rozrzuc(w, 1.3) w.lod, w.rz = nil, nil return true end return false end
local function rozbij(w)
	local ile = (w.lodS + w.mhp * (duzy(w) and LOD.zyciedu or LOD.zycie)) * (1 + Po.S.roz / 100)
	rozrzuc(w, 1)
	w.lod, w.rz, w.nieL = nil, nil, LOD.odporny
	if G.zglos then G.zglos("roz", w) end
	G.napis("SHATTER!", w, JAS.zimno, 3)
	local zas = Po.S.spec.lawina and 6 or 3
	G.krag(w.x, w.y, zas, .35, KOL.zimno) G.wstrzas(duzy(w) and 9 or 5) G.stop(.08)
	G.ubytek(w, { { "zimno", ile } }, true)
	-- odłamki ranią i mrożą tych, co stoją obok
	for _, v in G.wrogowie do
		if v ~= w and v.hp > 0 and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < (zas + v.r) ^ 2 then G.ubytek(v, { { "zimno", ile * .35 } }) if v.hp > 0 then St.doloz(v, "zimno", 0, 1) end sprawdz(v) end
	end
	sprawdz(w)
end
-- cios w zamrożonego: rzeźba pęka coraz mocniej, mocny cios liczy się za dwa
function St.peka(w, ile, mocny)
	w.lodS += ile w.pek += mocny and 2 or 1
	if w.hp <= 0 then return end
	if w.pek >= LOD.ciosy then rozbij(w) return end
	w.rz = nil G.dzwiek("lod", .5, 1.5, .02)
	for _ = 1, 6 do G.kostka(w.x, w.y, g:NextNumber(.4, wys(w)), g:NextInteger(0, 1) == 1 and PAL.zimnoj or PAL.papier, 5, .28) end
end
local function zamroz(w)
	w.lod = (duzy(w) and LOD.duzy or LOD.trwa) * (Po.S.spec.mroz and 2 or 1)
	w.lodD, w.lodS, w.pek, w.rz, w.zi, w.ziarno = w.lod, 0, 0, nil, nil, g:NextInteger(1, 9999)
	w.kx, w.ky = 0, 0
	if G.zglos then G.zglos("lod", w, w.lod) end
	G.napis("FROZEN!", w, JAS.zimno, 2)
	G.krag(w.x, w.y, w.r + 1.2, .4, KOL.zimno) G.dzwiek("lod", 1.1, 1.1)
	for _ = 1, 10 do Cz.pyl(w.x, w.y, g:NextNumber(.2, wys(w)), "zimno", 4) end
end

-- stan, który nałożył inny gracz (wspólna gra)
function St.zewn(w, co, t)
	if co == "lod" then
		if w.lod then w.lod = max(w.lod, t) return end
		w.lod, w.lodD, w.lodS, w.pek, w.rz, w.zi, w.ziarno, w.kx, w.ky = t, t, 0, 0, nil, nil, g:NextInteger(1, 9999), 0, 0
	else
		w.stun, w.stunD, w.bk, w.bks = max(w.stun or 0, t), t, nil, nil
		if w.stan == "bije" then w.stan, w.t = "stoi", .6 end
	end
end

-- ---------- błyskawice ----------
local function poraz(w)
	local ile = w.bks * PRAD.czesc * (Po.S.spec.burza and 2 or 1) * (1 + Po.S.por / 100)
	w.bk, w.bks, w.stun = nil, nil, duzy(w) and PRAD.duzy or PRAD.trwa
	w.stunD = w.stun
	if G.zglos then G.zglos("stun", w, w.stun) end
	if w.stan == "bije" then w.stan, w.t = "stoi", .6 end
	-- prąd wybucha na samym przeciwniku: krąg pod nogami i iskry dookoła, a łuki rysuje St.gora
	G.napis("SHOCKED!", w, KOL.blysk, 2)
	G.dzwiek("grom", .7, 1.6, .05) G.wstrzas(3)
	G.krag(w.x, w.y, w.r + 1.3, .3, KOL.blysk) w.bl = .16
	for i = 1, duzy(w) and 26 or 14 do local a = i * 2.4 Cz.pyl(w.x + cos(a) * w.r, w.y + sin(a) * w.r, g:NextNumber(.3, wys(w)), "blysk", 6) end
	G.ubytek(w, { { "blysk", ile } })
	-- iskra przeskakuje na najbliższego
	local nd, n = PRAD.skok ^ 2, nil
	for _, v in G.wrogowie do local d = (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 if v ~= w and v.hp > 0 and d < nd then nd, n = d, v end end
	if n then
		Cz.grom(w.x, w.y, wys(w) * .5, n.x, n.y, wys(n) * .5, 3)
		G.ubytek(n, { { "blysk", ile * .5 } }) if n.hp > 0 then St.doloz(n, "blysk", ile * .5, 1) end sprawdz(n)
	end
	sprawdz(w)
end

-- ---------- nakładanie ----------
-- ile = obrażenia tego żywiołu z trafienia, n = ile stosów dokłada
function St.doloz(w, el, ile, n)
	if w.hp <= 0 or w.lod then return end
	if el == "ogien" then
		local q = w.og
		if not q then q = { l = {}, r = 0, t = .5, u = 0 } w.og = q end
		q.dl = OGIEN.trwa * (Po.S.spec.zar and 2 or 1)
		q.u += razy(el) -- ułamek stosu czeka na następny cios
		while q.u >= .999 do
			q.u -= 1
			if #q.l < stosy() then table.insert(q.l, ile)
			else local i = 1 for j, v in q.l do if v < q.l[i] then i = j end end q.l[i] = max(q.l[i], ile) end
		end
	elseif el == "zimno" and not w.nieL then
		w.zi, w.ziT = (w.zi or 0) + n * razy(el), ZNIKA
		if w.zi >= St.prog(w) - .01 then zamroz(w) end
	elseif el == "blysk" and not w.nieB and not w.stun then
		w.bk, w.bks, w.bkT = (w.bk or 0) + n * razy(el), (w.bks or 0) + ile, ZNIKA
		if w.bk >= St.prog(w) - .01 then poraz(w) end
	end
end
-- rana: ile = obrażenia ciosu, który ją otworzył; przy komplecie ran nowa zastępuje najsłabszą
function St.krwaw(w, ile)
	if w.hp <= 0 then return end
	local q = w.kr
	if not q then q = { l = {}, r = 0, t = .5 } w.kr = q end
	local i = #q.l + 1
	if i > KREW.ran then i = 1 for j, v in q.l do if v[1] * v[2] < q.l[i][1] * q.l[i][2] then i = j end end end
	q.l[i] = { ile * KREW.czesc / KREW.trwa, KREW.trwa } -- obrażenia na sekundę i ile sekund zostało
	G.dzwiek("cialo", .5, 1.4, .05)
	for _ = 1, 5 do G.kostka(w.x, w.y, g:NextNumber(.4, wys(w) * .8), g:NextInteger(0, 1) == 1 and PAL.czer or PAL.czerc, 4, .3) end
end
-- upływ czasu; zwraca, z jaką szybkością przeciwnik się rusza (0 = stoi)
function St.krok(w, dt)
	if w.zn then w.znT -= dt if w.znT <= 0 then w.zn = nil end end
	if w.nieL then w.nieL -= dt if w.nieL <= 0 then w.nieL = nil end end
	if w.nieB then w.nieB -= dt if w.nieB <= 0 then w.nieB = nil end end
	local q = w.og
	if q then
		q.dl -= dt q.t -= dt
		if q.t <= 0 then
			q.t += .5
			local s = 0 for _, v in q.l do s += v end
			q.r += s * OGIEN.czesc * .5 * (1 + Po.S.podp / 100)
			if q.r >= 1 then
				local ile = floor(q.r)
				q.r -= ile G.ubytek(w, { { "ogien", ile } }, false, true)
				for _ = 1, 2 do G.kostka(w.x, w.y, g:NextNumber(.4, wys(w) * .8), g:NextInteger(0, 1) == 1 and PAL.ogien or PAL.ogienj, 2.2, .24) end
				if w.hp <= 0 then G.smierc(w) return 0 end
			end
		end
		if q.dl <= 0 then w.og = nil end
	end
	local k = w.kr
	if k then
		for i = #k.l, 1, -1 do local v = k.l[i] v[2] -= dt if v[2] <= 0 then table.remove(k.l, i) end end
		k.t -= dt
		if k.t <= 0 then
			k.t += .5
			for _, v in k.l do k.r += v[1] * .5 end
			if k.r >= 1 then
				local ile = floor(k.r)
				k.r -= ile G.ubytek(w, { { "krwaw", ile } }, false, true)
				for _ = 1, 2 do G.kostka(w.x, w.y, g:NextNumber(.3, wys(w) * .7), g:NextInteger(0, 1) == 1 and PAL.czer or PAL.czerc, 2, .3) end
				if w.hp <= 0 then G.smierc(w) return 0 end
			end
		end
		if #k.l == 0 then w.kr = nil end
	end
	for _, n in { "zi", "bk" } do
		if w[n] then
			w[n .. "T"] -= dt
			if w[n .. "T"] <= 0 then w[n .. "T"] = .7 w[n] -= 1 if w[n] <= 0 then w[n] = nil end end
		end
	end
	if w.lod then
		w.lod -= dt w.z = max(0, w.z - 9 * dt)
		if w.lod <= 0 then w.lod, w.rz, w.nieL = nil, nil, 2.5 for _ = 1, 8 do Cz.pyl(w.x, w.y, g:NextNumber(.2, wys(w)), "zimno", 3) end end
		return 0
	end
	if w.stun then
		w.stun -= dt w.z = max(0, w.z - 9 * dt)
		if g:NextNumber() < dt * 14 then G.kostka(w.x, w.y, g:NextNumber(.3, wys(w)), PAL.blyskj, 3, .2) end
		if w.stun <= 0 then w.stun, w.nieB = nil, PRAD.odporny end
		return 0
	end
	-- im więcej stosów zimna, tym wolniej
	return w.zi and 1 - .5 * w.zi / St.prog(w) or 1
end
function St.czas(dt)
	for i = #poz, 1, -1 do local q = poz[i] q.t -= dt if q.t <= 0 then table.remove(poz, i) q.f() end end
	for i = #odl, 1, -1 do
		local q = odl[i]
		q.t -= dt q.vz -= 26 * dt q.x += q.vx * dt q.y += q.vy * dt q.z += q.vz * dt
		if q.z < -q.dol then q.z = -q.dol q.vz *= -.3 q.vx *= .5 q.vy *= .5 end
		if q.t <= 0 then table.remove(odl, i) end
	end
end

-- ---------- rysowanie ----------
-- rzeźba powstaje z klatki, w której przeciwnik zamarzł, i z każdym ciosem dostaje nowe pęknięcia
function St.rzezba(w, s)
	if not w.rz then w.wzor = w.pek > 0 and w.wzor or s w.rz = R.rzezba(w.wzor, w.pek, w.ziarno) end
	return w.rz
end
-- miejsca płomyków od strony kamery: { w bok, w przód, wysokość }
local PLO = { { -.55, 1, .12 }, { .5, .95, .3 }, { -.1, .9, .52 }, { 1.1, .7, .16 }, { -1, .7, .42 }, { .55, .7, .66 } }
-- płomyki na płonącym, kryształy wokół stóp zamrożonego albo marznącego
function St.dodatki(w, dodaj, duszek, czas)
	if w.og and not w.lod then
		local n = #w.og.l
		local kr = w.typ == "krolik"
		for i = 1, min(kr and 3 or 6, (kr and 1 or 2) + n // 2) do
			local q = PLO[i]
			local f = floor(czas * 13 + i * 2.7) % 8
			local k = (kr and .62 or .8 + .3 * w.k) * (i % 2 == 0 and .8 or 1)
			dodaj(duszek(`pl{f}{k}`, M.plomyk, f, k), { x = w.x + (q[1] + q[2]) * .7 * w.r, y = w.y + (q[1] - q[2]) * .7 * w.r }, w.z + q[3] * wys(w))
		end
	end
	if w.lod or w.zi then
		local f = w.lod and 1 or w.zi / St.prog(w)
		local n = w.lod and (duzy(w) and 9 or 6) or floor(f * 4 + .5)
		local k = (w.typ == "krolik" and .5 or .55 + .35 * w.k) * (w.lod and 1 or .45 + .4 * f)
		for i = 1, n do
			local a = i * 2 * pi / n + w.faza
			dodaj(duszek(`ko{i % 4}{k}`, M.kolec, i % 4, k), { x = w.x + cos(a) * (w.r + .1), y = w.y + sin(a) * (w.r + .1) }, 0)
		end
	end
end
-- znaki z umiejętności pasywnych: celownik obraca się na ziemi pod przeciwnikiem, pazury i gwiazda są na nim samym
local ZNK = { low = c(PAL.zielj), krew = c(PAL.czer), gw = c(PAL.rzad3) }
local ZNJ = { krew = c(PAL.czerj), gw = c(PAL.fioletj) }
St.IKZN = { low = "zlow", krew = "zkrew", gw = "zgw" }
function St.podloga(w, ekran, czas)
	if w.zn ~= "low" then return end
	local X, Y = ekran(w.x, w.y)
	local st = 1 + .8 * max(0, 1 - Cz.znakOd(w) / .2) -- zaciska się na celu
	local ro = (w.r + (w.typ == "golem" and .55 + 1.1 * w.k or .55)) * st -- szerzej niż ciało, żeby było widać
	O.krag(X, Y, ro, 0, ZNK.low)
	for i = 0, 3 do
		local a = i * pi / 2 + czas * 1.8
		local ca, sa = cos(a), sin(a)
		O.rysa(X + ca * ro * 12, Y + sa * ro * 7.2, X + ca * ro * 27, Y + sa * ro * 16.2, 5, R.INK)
		O.rysa(X + ca * ro * 13, Y + sa * ro * 7.8, X + ca * ro * 26, Y + sa * ro * 15.6, 3, ZNK.low)
	end
end
function St.znak(w, ekran, czas)
	if w.zn == "low" or w.lod then return end
	local X, Y = ekran(w.x, w.y)
	X, Y = floor(X - O.cx), floor(Y - O.cy - w.z * R.KZ)
	local od = Cz.znakOd(w)
	if w.zn == "krew" then
		-- trzy ślady pazurów na ciele
		local s = w.typ == "golem" and (w.k > 1 and 13 or 9) or 6
		local y0 = Y - floor(wys(w) * (w.typ == "golem" and .52 or .5) * R.KZ)
		local e = min(1, od / .12)
		for i = -1, 1 do
			local x, y = X + i * (s // 2 + 2), y0 - s + abs(i) * 2
			for faza = 1, 2 do
				local g_ = faza == 1 and 2 or 0
				for q = 0, floor(2 * s * e) do
					local gr = (q < 2 or q > 2 * s - 3) and 1 or 2
					O.pkt(x - q // 2 + s // 2 - g_ // 2, y + q - g_ // 2, gr + g_, 1 + g_, faza == 1 and R.INK or q < s * .7 and ZNJ.krew or ZNK.krew)
				end
			end
		end
	else
		-- gwiazda obraca się nad głową
		local y = Y - floor(wys(w) * R.KZ) - 9 - floor(sin(czas * 4 + w.faza) * 2)
		local k = od < .15 and 9 or 6
		for faza = 1, 3 do
			local r = k + 2 - faza
			for q = -r, r do local h = floor((1 - abs(q) / (r + 1)) ^ 1.6 * r) O.pkt(X + q, y - h, 1, 2 * h + 1, faza == 1 and R.INK or faza == 2 and ZNK.gw or ZNJ.gw) end
		end
		O.pkt(X - 1, y - 1, 3, 3, PAP)
	end
end
function St.odlamki(dodaj) for _, q in odl do if q.t > .25 or q.t % .08 < .05 then dodaj(q.s, q, q.z) end end end
-- iskry pełzające po porażonym i trzy błyskawice krążące nad głową
-- porażenie: łuki prądu owijają przeciwnika na kilku wysokościach, iskry biegają po ciele i przy nogach
function St.gora(w, ekran, czas)
	if w.lod then return end
	local prog = w.bk and w.bk / St.prog(w) or 0
	if not w.stun and prog < .3 then return end
	local X, Y = ekran(w.x, w.y)
	X, Y = floor(X - O.cx), floor(Y - O.cy - w.z * R.KZ)
	local h, r = floor(wys(w) * R.KZ), floor(w.typ == "golem" and w.r * 38 + 5 or w.r * 21 + 7)
	local tik = floor(czas * 16)
	local los = Random.new(tik * 7 + floor(w.faza * 100))
	-- kawałek obręczy wokół ciała, tylko od strony kamery
	local function luk(y, a0, a1, gr)
		local p, n = {}, max(3, floor(r / 7))
		for i = 0, n do
			local a = a0 + (a1 - a0) * i / n
			p[i + 1] = { X + cos(a) * r + los:NextInteger(-2, 2), y + sin(a) * r * .5 + los:NextInteger(-4, 4) }
		end
		O.lamana(p, KOL.blysk, gr)
	end
	if not w.stun then
		-- zbiera się: im bliżej progu, tym częściej przeskakuje iskra
		if los:NextNumber() < prog * .7 then local a = los:NextNumber(0, pi * .6) luk(Y - los:NextInteger(3, h), a, a + pi * .35, 2) end
		return
	end
	local start = w.stunD - w.stun < .35 -- pierwsza chwila: mocniejszy wybuch prądu
	local ile = (duzy(w) and 5 or w.typ == "krolik" and 2 or 3) + (start and 2 or 0)
	for i = 1, ile do
		local a = (czas * (i % 2 == 0 and 5 or -4) + i * 1.9) % pi
		local y = Y - floor(h * (i - .4) / ile)
		luk(y, max(-.15, a - .75), min(pi + .15, a + .75), start and 4 or 3)
	end
	-- iskry przeskakujące po ciele
	for _ = 1, duzy(w) and 3 or 1 do
		local x, y = X + los:NextInteger(-r // 2, r // 2), Y - los:NextInteger(4, h)
		local p = { { x, y } }
		for i = 1, 3 do x += los:NextInteger(-7, 7) y += los:NextInteger(3, 7) p[i + 1] = { x, y } end
		O.lamana(p, JAS.blysk, 3)
	end
	-- krótkie wyładowania od nóg na boki
	for i = 0, 5 do
		if (i + tik) % 3 ~= 0 then
			local a = i * pi / 3 + los:NextNumber(-.3, .3)
			local p = {}
			for q = 0, 2 do local f = r * (.95 + q * (start and .34 or .22)) p[q + 1] = { X + cos(a) * f + los:NextInteger(-2, 2), Y + sin(a) * f * .55 + los:NextInteger(-2, 2) } end
			O.lamana(p, KOL.blysk, 2)
		end
	end
end
-- wiersze nad paskiem życia: znak żywiołu i oczka stosów; zamrożony i porażony mają zamiast oczek uciekający czas
local ZNAK = { og = "ogien", zi = "zimno", bk = "blysk", kr = "krwaw" }
function St.ma(w) return w.kr or w.og or w.zi or w.bk or w.lod or w.stun or w.zn end
function St.paski(w, X, Y)
	for _, n in { "og", "zi", "bk", "kr" } do
		local el = ZNAK[n]
		local zeg = n == "zi" and w.lod and w.lod / w.lodD or n == "bk" and w.stun and w.stun / w.stunD
		local ile = n == "og" and w.og and #w.og.l + math.clamp(w.og.u, 0, .99) or n == "kr" and w.kr and #w.kr.l or n ~= "kr" and w[n]
		if zeg or ile then
			local maks = n == "og" and stosy() or n == "kr" and KREW.ran or St.prog(w)
			local s = maks > 8 and 3 or maks > 4 and 4 or 6
			local pas = maks > 12 or maks % 1 > 0 -- dużo stosów: jeden ciągły pasek zamiast oczek
			local W = zeg and 28 or pas and 44 or maks * (s + 1) - 1
			if pas and not zeg then zeg = min(1, ile / maks) end
			local x = X - (W + 17) // 2
			O.pkt(x + 14, Y - 10, W + 4, 9, R.INK)
			if zeg then O.pkt(x + 16, Y - 8, max(1, floor(W * zeg)), 5, KOL[el]) O.pkt(x + 16, Y - 8, max(1, floor(W * zeg)), 1, JAS[el])
			else for i = 1, maks do O.pkt(x + 16 + (i - 1) * (s + 1), Y - 8, s, 5, CZE) local pelne = floor(s * math.clamp(ile - i + 1, 0, 1) + .3) if pelne > 0 then O.pkt(x + 16 + (i - 1) * (s + 1), Y - 8, pelne, 5, KOL[el]) O.pkt(x + 16 + (i - 1) * (s + 1), Y - 8, pelne, 1, JAS[el]) end end end
			O.znak(el, x, Y - 12)
			Y -= 14
		end
	end
end
-- liczba obrażeń: najpierw broń albo umiejętność, za nią żywioły, każdy ze swoim znakiem i kolorem
function St.liczba(l, x, y)
	local W = -3
	for i, q in l.cz do q.t = q.v .. (i == 1 and l.kryt and "!" or "") q.k = i == 1 and l.k or min(2, l.k) W += O.dlN(q.t, q.k) + (q.el and 14 or 0) + 1 end
	x -= W // 2
	for i, q in l.cz do
		if q.el then O.znak(q.el, x, y - 7) x += 13 end
		x += O.napisSr(q.t, x, y, q.el and KOL[q.el] or l.kryt and ZL or PAP, q.k, true) + 1
	end
end
return St
