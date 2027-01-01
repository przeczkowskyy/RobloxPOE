--!native
--!optimize 2
-- Nory: sekretne miejsca miasta i lasu. W każdej krainie stoi pod ścianą jedno ukryte wejście (klapa, dziura albo drzwi), a za nim mała plansza ze skrzynią, schowkami i strażnikami.
-- Miejsce nazywa się jak jego kraina z literą n na początku (nlas1, nkanal2); układy są w UkladNory.luau, a robi je narzedzia/las/mapa_nory.py.
-- Wejście wynika z samego układu krainy, więc wszyscy gracze widzą je tak samo. Miejsce zaczyna się od nowa razem ze swoją krainą i nie ma własnego zegara odnowy.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Sf, Mi = require(script.Parent.Strefy), require(script.Parent.Miejsca)
local No = {}
local floor, max, min, abs, sin, cos, pi, sqrt = math.floor, math.max, math.min, math.abs, math.sin, math.cos, math.pi, math.sqrt
local c = O.c
local g = Random.new()
local G, kot = nil, nil -- to, co dostaje Kampania
local function mod(n) return require(script.Parent[n]) end

-- ---------- wygląd wejść ----------
-- e = jak bardzo otwarte (0..4); rot = 0 (ściana z tyłu) albo 90 (ściana z lewej)
local function kr(o, x, y, z, r, h, k) for _, q in { { 2, 1.1 }, { 1.1, 2 }, { 1.62, 1.62 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
local function dziura(o, r, dno) kr(o, 0, 0, .3, r, .1, PAL.tusz) kr(o, 0, 0, .45, r * .62, .1, dno) end
local function drabinka(o, y, h, a, b) for q = -1, 1, 2 do o:m(q * 4, y, 0, 1.5, 1.5, h, a) end for i = 0, floor(h / 4) - 1 do o:m(0, y, 2.4 + i * 4, 8, 1.2, 1.3, b) end end
local W = {}
-- kanały: ciężka pokrywa z łapą, która odjeżdża na bok
function W.krata(e)
	local o = R.model(0, 1)
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 15, sin(a) * 15, 0, 7.4, 7.4, 1.6 + i * 5 % 4 * .5, i % 3 == 0 and PAL.kmurj or PAL.kmur) end
	dziura(o, 13, PAL.szlam)
	if e > 1 then drabinka(o, 10.4, 13, PAL.stal, PAL.stalj) end
	local p = o:at(e * .56, -e * .14, .16, e * 9)
	kr(p, 0, 0, 0, 12.6, 1.8, PAL.latarnia) kr(p, 0, 0, 1.8, 11, .4, PAL.stal)
	for i = -2, 2 do p:m(i * 4, 7.4 - abs(i), 2.1, 1.8, 3.6, .3, PAL.tusz) p:m(i * 4, -8 + abs(i), 2.1, 1.8, 2.4, .3, PAL.tusz) end
	p:m(0, -1.4, 2.2, 6, 4.2, .7, PAL.stalj) for i = -1, 1 do p:m(i * 3, 2.6 - abs(i), 2.2, 2, 2, .7, PAL.stalj) end
	for _, q in { { -9, 3 }, { 7, -5 } } do p:m(q[1], q[2], 2.1, 4, 3, .6, PAL.szlam) end
	return R.duszek(o, { prog = .5 })
end
-- złomowisko: tył auta wystaje ze sterty; pod klapą bagażnika nie ma bagażnika
function W.bagaznik(e, rot)
	local o = R.model(rot, 1)
	for i, q in { { -15, 13, 9, 13 }, { -5, 15, 12, 20 }, { 7, 14, 11, 16 }, { 16, 12, 9, 10 }, { 1, 12, 14, 24 } } do o:m(q[1], q[2], 0, q[3], 9, q[4], ({ PAL.rdza, PAL.kosz, PAL.rdzac, PAL.stal, PAL.latarnia })[i]) end
	for q = -1, 1, 2 do kr(o, q * 13, -1, 0, 4.4, 5, PAL.latarnia) end
	o:m(0, 0, 3, 32, 22, 9, PAL.lakier) o:m(0, -11, 4, 33, 2.4, 3, PAL.stalj) o:m(0, 9, 12, 27, 9, 9, PAL.lakier) o:m(0, 4.8, 13, 23, 1, 6.6, PAL.szyba)
	for q = -1, 1, 2 do o:m(q * 13, -11.4, 7.6, 4.4, 1, 3, PAL.czer) end
	o:m(0, -12.4, 4.6, 8, .5, 2.6, PAL.papier) for i = -1, 1 do o:m(i * 2, -12.8, 5.2, .9, .3, 1.3, PAL.tusz) end
	o:m(0, -3.4, 12, 25, 13, .2, PAL.tusz)
	if e > 0 then o:m(0, -3.4, 12.2, 16, 8, .2, PAL.swiatlo) o:m(0, -3.4, 12.4, 10, 4.6, .2, PAL.papier) end
	local p = o:at(0, .36, 1.22, 0, 1, e * -19)
	p:m(0, -7, 0, 27, 14.4, 1.8, PAL.lakier) p:m(0, -7, 1.8, 22, 10, .5, PAL.zloto) p:m(0, -13.8, -.4, 5, .8, 1.4, PAL.stalj)
	return R.duszek(o, { prog = .5 })
end
-- muzeum: drzwi, których nie ma na planie zwiedzania
function W.sluzbowe(e, rot)
	local o = R.model(rot, 1)
	o:m(0, 3, 0, 34, 3, 47, PAL.tynkc) o:m(0, 1.6, 0, 26, 1, 42, e == 0 and PAL.tusz or PAL.swiatlo) if e > 1 then o:m(0, .8, 0, 20, 1, 38, PAL.papier) end
	for q = -1, 1, 2 do o:m(q * 15, .4, 0, 4.4, 5, 44, PAL.gzyms) o:m(q * 15, .2, 0, 5.4, 5.6, 4, PAL.sylw) end
	o:m(0, .4, 42, 35, 5.4, 4.4, PAL.gzyms) o:m(0, .2, 46.4, 38, 6.2, 1.6, PAL.sylw)
	local p = o:at(-1.28, -.06, 0, e * -23)
	p:m(12.8, 0, 0, 25, 2, 41.4, PAL.fiolet) for _, z in { 4, 24 } do p:m(12.8, -1, z, 18, .6, 13, PAL.fioletc) p:m(12.8, -1.3, z + 1.4, 14.6, .5, 10.2, PAL.fiolet) end
	p:m(22, -2, 19.6, 2.4, 2.2, 2.4, PAL.zloto) p:m(12.8, -1.6, 27, 13, .6, 7.4, PAL.zloto) p:m(12.8, -2, 28, 4, .5, 2.6, PAL.tusz) for i = -1, 1 do p:m(12.8 + i * 2.2, -2, 31 - abs(i) * .7, 1.4, .5, 1.5, PAL.tusz) end
	return R.duszek(o, { prog = .5 })
end
-- sad i łąki: dwuskrzydłowa klapa do piwniczki
function W.piwnica(e)
	local o = R.model(0, 1)
	o:m(0, 0, 0, 34, 28, 2.4, PAL.skala) for q = -1, 1, 2 do o:m(q * 15.4, 0, 0, 4, 29, 4.6, PAL.skalaj) o:m(0, q * 12.6, 0, 34, 4, q > 0 and 8 or 4, PAL.skala) end
	o:m(0, 0, 2.4, 27, 22, .2, PAL.tusz)
	if e > 0 then for i = 0, 3 do o:m(0, 7 - i * 4.4, 2.6 + (3 - i) * .1, 22, 3.6, .1 + (3 - i) * .4, i % 2 == 0 and PAL.wieko or PAL.skrzynia) end o:m(0, -7, 2.7, 16, 5, .2, PAL.swiatlo) end
	for q = -1, 1, 2 do
		local p = o:at(q * 1.36, 0, .46, 0, 1, 0, q * e * 27)
		p:m(-q * 6.7, 0, 0, 13.2, 22.6, 1.8, PAL.wieko) for i = -2, 2 do p:m(-q * 6.7, i * 4.6, 1.8, 13.2, .5, .2, PAL.pien) end
		for i = -1, 1, 2 do p:m(-q * 6.7, i * 7.4, 1.8, 12.4, 2.4, .7, PAL.latarnia) end p:m(-q * 11.4, 0, 1.8, 1.4, 4.4, 1.6, PAL.zloto)
	end
	return R.duszek(o, { prog = .5 })
end
-- bagno: spróchniały pień, pod omszałą pokrywą studnia w głąb
function W.pien(e)
	local o = R.model(0, 1)
	for i = 0, 6 do local a = i * pi / 3.5 + .3 o:m(cos(a) * 16, sin(a) * 16, 0, 8, 7, 4.6 - i % 3, i % 2 == 0 and PAL.l2kora or PAL.pien) end
	for i = 0, 11 do local a = i * pi / 6 o:m(cos(a) * 12.4, sin(a) * 12.4, 0, 7, 7, 11 + i * 7 % 5 * .8, ({ PAL.l2kora, PAL.pien, PAL.l2kora, PAL.skrzynia })[i % 4 + 1]) end
	kr(o, 0, 0, 10.4, 10.6, .3, PAL.tusz) if e > 0 then kr(o, 0, 0, 10.8, 6.6, .2, PAL.l2sluz) end
	local p = o:at(-e * .5, e * .1, 1.3 - max(0, e - 2) * .26, e * -8, 1, 0, max(0, e - 2) * -16)
	kr(p, 0, 0, 0, 13.4, 2.4, PAL.l2skorj) kr(p, 0, 0, 2.4, 9, 1.4, PAL.l2lisc) for _, q in { { -6, 3 }, { 5, -4 } } do p:m(q[1], q[2], 2.4, 1.4, 1.4, 3, PAL.krem) kr(p, q[1], q[2], 5.4, 2.4, 1.6, PAL.l2sluz) end
	return R.duszek(o, { prog = .5 })
end
-- stary bór: drzwiczki w grubym pniu, w okienku pali się światło
function W.drzewo(e, rot)
	local o = R.model(rot, 1)
	for i = 0, 10 do local a = i * pi / 10 o:m(cos(a) * 20, 4 + sin(a) * 9, 0, 9, 9, 50 + i * 7 % 5 * 3, ({ PAL.l3kora, PAL.pien, PAL.l3kora })[i % 3 + 1]) end
	o:m(0, 6, 0, 34, 12, 48, PAL.l3kora) for q = -1, 1, 2 do o:m(q * 24, 0, 0, 13, 7, 5, PAL.l3kora) o:m(q * 19, -3, 0, 8, 6, 9, PAL.pien) end
	o:m(0, -.6, 0, 22, 1.4, 31, e == 0 and PAL.tusz or PAL.l3lampa) o:m(0, -.6, 31, 15, 1.4, 3, e == 0 and PAL.tusz or PAL.l3lampa)
	for q = -1, 1, 2 do o:m(q * 12.4, -1, 0, 3.4, 3.4, 31, PAL.l3dabj) o:m(q * 9, -1, 31, 5, 3.4, 4, PAL.l3dabj) end o:m(0, -1, 34, 17, 3.4, 3, PAL.l3dabj)
	local p = o:at(-1.06, -.16, 0, e * -23)
	p:m(10.6, 0, 0, 20.6, 1.8, 30.6, PAL.wieko) p:m(10.6, 0, 30.6, 14, 1.8, 2.8, PAL.wieko) for i = -1, 1 do p:m(10.6 + i * 5, -1, 0, .6, .3, 30, PAL.pien) end
	for _, z in { 6, 22 } do p:m(9, -1.2, z, 17, .5, 2, PAL.latarnia) end p:m(18, -1.6, 14, 2, 1.6, 2, PAL.zloto)
	o:m(6, -1.4, 41, 7, 1.4, 7, PAL.tusz) o:m(6, -2, 42, 5, 1, 5, PAL.l3lampa) o:m(6, -2.6, 42, .8, .6, 5, PAL.pien)
	for _, q in { { -15, 44, 14 }, { 2, 52, 18 }, { 16, 47, 13 } } do o:m(q[1], 2, q[2], q[3], 12, 5, PAL.l3swj) o:m(q[1], 2, q[2] + 5, q[3] - 5, 8, 3, PAL.l3dabj) end
	return R.duszek(o, { prog = .5 })
end
-- grzybowa dolina: szczelina w kręgu grzybów, z której bije blask
function W.blask(e)
	local o = R.model(0, 1)
	kr(o, 0, 0, 0, 15, .8, PAL.l4las) kr(o, 0, 0, .8, 9 + e, .1, PAL.l4blask) kr(o, 0, 0, .95, 7.4 + e, .1, PAL.tusz) kr(o, 0, 0, 1.1, 4 + e * 1.2, .1, PAL.l4tur) kr(o, 0, 0, 1.25, 2 + e, .1, PAL.l4blask)
	for i = 0, 8 do
		local a, h = i * pi / 4.5 + .2, 4 + i * 5 % 4 * 2 + (e > 0 and 1.6 or 0)
		local x, y = cos(a) * 16, sin(a) * 15
		o:m(x, y, 0, 2, 2, h, PAL.l4trz) kr(o, x, y, h, 3.6 - i % 3 * .6, 1.8, ({ PAL.l4mag, PAL.l4blask, PAL.l4kap })[i % 3 + 1]) kr(o, x, y, h + 1.8, 2, 1.2, i % 3 == 1 and PAL.l4trz or PAL.l4blaskf)
	end
	return R.duszek(o, { prog = .5 })
end
-- serce puszczy: łuk z korzeni, które rozsuwają się jak zasłona
function W.korzenie(e, rot)
	local o = R.model(rot, 1)
	o:m(0, 3.4, 0, 30, 3, 42, PAL.l5kora) o:m(0, 1.6, 0, 25, 1, 37, e == 0 and PAL.tusz or PAL.l5zlo) if e > 1 then o:m(0, .8, 0, 17, 1, 32, PAL.blyskj) end
	for q = -1, 1, 2 do
		for i = 0, 6 do o:m(q * (15 + sin(i * 1.3) * 1.2), .6, i * 6, 7.4 - i * .4, 7, 6.4, i % 2 == 0 and PAL.l5kora or PAL.l5koraj) end
		o:m(q * 21, -1, 0, 9, 6, 5, PAL.l5koraj) o:m(q * 11, .4, 38, 9, 6.4, 6, PAL.l5koraj) o:m(q * 8, 0, 46, 3, 3, 6, PAL.l5kora) o:m(q * 11, 0, 50, 6, 2.6, 2.6, PAL.l5kora) o:m(q * 13.4, 0, 52, 2.2, 2.2, 5, PAL.l5zlo)
	end
	o:m(0, .2, 41, 17, 6.6, 6, PAL.l5kora) o:m(0, -3.4, 42, 6, .8, 4, PAL.l5zlo) o:m(0, -3.8, 43, 2, .5, 2, PAL.tusz)
	for i = -3, 3 do
		local s = i < 0 and -1 or 1
		local x = i == 0 and e * 2.6 or s * min(12, abs(i) * 3.7 + e * 2.4)
		if i ~= 0 or e < 3 then for k = 0, 5 do o:m(x + sin(k * 1.2 + i) * .9, -1 - k % 2 * .5, k * 6.4, 3.3, 2.6, 6.6, (k + i) % 3 == 0 and PAL.l5koraj or PAL.l5kora) end end
	end
	for _, q in { { -14, 45 }, { 0, 48 }, { 14, 44 } } do o:m(q[1], -1, q[2], 7, 5, 3, PAL.l5lis) o:m(q[1] + 1, -2, q[2] + 2, 4, 4, 2, PAL.l5lisj) end
	return R.duszek(o, { prog = .5 })
end

-- ---------- lista ----------
-- n = nazwa miejsca, tab = napis nad wejściem, dol = skacze się w dół (inaczej przechodzi się przez drzwi), rys, dz = dźwięk otwierania, zn = jaka grupa potworów krainy stoi pod cyfrą układu, kol = iskry
local KRA = { tab = "LOOSE GRATE", dol = true, rys = W.krata, dz = "rzmetal", zn = { ["1"] = "r", ["2"] = "p", ["3"] = "b" }, kol = PAL.szlamj }
local SLU = { tab = "STAFF ONLY", rys = W.sluzbowe, dz = "drewno", zn = { ["1"] = "r", ["2"] = "p", ["3"] = "b" }, kol = PAL.zloto }
local AUT = { tab = "OPEN TRUNK", dol = true, rys = W.bagaznik, dz = "wozdrzwi", zn = { ["1"] = "r", ["2"] = "p", ["3"] = "b" }, kol = PAL.rdzaj }
local function z(t, w) local q = table.clone(t) for k, v in w do q[k] = v end return q end
No.L = {
	kanal1 = z(KRA, { n = "SMUGGLERS' CELLAR" }), kanal2 = z(KRA, { n = "SMUGGLERS' CELLAR" }), kanal3 = z(KRA, { n = "SMUGGLERS' CELLAR" }),
	zlom1 = z(AUT, { n = "THE BUNKER" }), zlom2 = z(AUT, { n = "THE BUNKER" }), zlom3 = z(AUT, { n = "THE BUNKER" }),
	muzeum1 = z(SLU, { n = "THE BACK ROOM" }), muzeum2 = z(SLU, { n = "THE BACK ROOM" }), muzeum3 = z(SLU, { n = "THE BACK ROOM" }),
	las1 = { n = "ROOT CELLAR", tab = "CELLAR DOOR", dol = true, rys = W.piwnica, dz = "drewno", zn = { ["1"] = "r", ["2"] = "s", ["3"] = "b" }, kol = PAL.l1zboze },
	las2 = { n = "SUNKEN GROTTO", tab = "MOSSY STUMP", dol = true, rys = W.pien, dz = "drewno", zn = { ["1"] = "r", ["2"] = "s", ["3"] = "o" }, kol = PAL.l2sluz },
	las3 = { n = "INSIDE THE OLD OAK", tab = "TINY DOOR", rys = W.drzewo, dz = "drewno", zn = { ["1"] = "w", ["2"] = "p", ["3"] = "b" }, kol = PAL.l3lampa },
	las4 = { n = "GLOWCAP HOLLOW", tab = "GLOWING HOLE", dol = true, rys = W.blask, dz = "szur", zn = { ["1"] = "r", ["2"] = "o", ["3"] = "b" }, kol = PAL.l4blask },
	las5 = { n = "THE FORGOTTEN THRONE", tab = "ROOT DOOR", rys = W.korzenie, dz = "szur", zn = { ["1"] = "r", ["2"] = "p", ["3"] = "b" }, kol = PAL.l5zlo },
}
No.W = W
-- dopisuje miejsca do listy krain Kampanii: siła potworów, wygląd i muzyka są takie jak w krainie, ale nie ma bossa ani przejścia dalej
function No.dopisz(POZ, Pz)
	local u = require(script.Parent.UkladNory)
	for n, k in No.L do
		local p, m = table.clone(POZ[n]), Sf.nora(n)
		p.nora, p.n, p.zn, p.mini, p.dalej, p.wroc = n, k.n, k.zn, nil, nil, nil
		POZ[m], Pz[m] = p, u[Sf.plansza(m)]
	end
end

-- ---------- gdzie stoi wejście ----------
local WEJ, STARA = {}, {} -- [kraina] = wejście; [miejsce] = kraina zaczęła się od nowa, więc ono też ma
function No.stara(m) return STARA[m] == true end
-- wołane, gdy kraina (albo samo miejsce) zaczyna się od nowa
function No.nowa(n)
	STARA[n], WEJ[n] = nil, nil
	if No.L[n] then STARA[Sf.nora(n)] = true end
end
local PAM = {}
local function obraz(n, e, rot)
	local k = No.L[n]
	if k.dol and k.rys ~= W.bagaznik then rot = 0 end
	local kl = `{k.tab}{e}{rot}`
	if not PAM[kl] then PAM[kl] = k.rys(e, rot) end
	return PAM[kl]
end
No.obraz = obraz
-- t = { srodek, znak, pok } z Kampanii, l = wszystko, co już stoi. Szuka spokojnego kąta: przy tylnej ścianie, z dala od wejścia, skrzyń i wrogów
function No.wejscie(n, l, t)
	local k = No.L[n]
	if not k then return end
	local zn, nr, mg = t.znak, t.pok.nr, O.mgla[n]
	local gs = Random.new(#n * 977 + n:byte(-1) * 31)
	local S, zle = nil, {}
	for q, p in nr do local z_ = zn(n, q % 1000, q // 1000) if z_ == "S" then S = q end if z_ == "S" or z_ == "M" or z_ == "B" or z_ == "X" or z_ == "H" then zle[p] = true end end
	local d, kol, a = { [S] = 0 }, { S }, 1
	while kol[a] do
		local p = kol[a] a += 1
		for _, r in { 1, -1, 1000, -1000 } do
			local b = p + r
			if not d[b] then local z_ = zn(n, b % 1000, b // 1000) if z_ ~= " " and z_ ~= "" and z_ ~= "~" and z_ ~= "L" then d[b] = d[p] + 1 table.insert(kol, b) end end
		end
	end
	local SZ = k.dol and 1.7 or 1.6 -- połowa szerokości
	-- czy w tym miejscu jest pusto i czy da się przed nim stanąć
	local function stoi(i, j, rot)
		local cx, cy = t.srodek(n, i, j)
		local wx, wy = rot == 90 and -1 or 0, rot == 0 and 1 or 0 -- w stronę ściany
		for s = 2.6, -.9, -.25 do
			local x, y, ok = cx + wx * s, cy + wy * s, true
			-- od ściany po przód rzeczy; w bok na całą szerokość
			for u = -1, 1, .5 do for v = 0, k.dol and 3 or 1, .5 do if G.zajete(x + (wx ~= 0 and v or u * SZ), y + (wx ~= 0 and u * SZ or -v)) then ok = false end end end
			if ok then
				local X, Y = x - wx * (k.dol and 4 or 1.8), y - wy * (k.dol and 4 or 1.8)
				if G.zajete(X, Y) or G.zajete(X + .5, Y) or G.zajete(X, Y - .5) then return nil end
				if k.dol then x -= wx * 1.6 y -= wy * 1.6 else x += wx * .45 y += wy * .45 end
				return x, y, X, Y
			end
		end
		return nil
	end
	local naj = nil
	for runda = 1, 3 do
		for _, q in kol do
			local i, j = q % 1000, q // 1000
			if zn(n, i, j) ~= "." or not nr[q] or zle[nr[q]] or runda < 3 and t.szlak(i, j, .9) then continue end
			local los = gs:NextNumber()
			local x, y = t.srodek(n, i, j)
			local ok = true
			for _, o in l do if not o.rup and not o.krata and (o.x - x) ^ 2 + (o.y - y) ^ 2 < (runda == 1 and 81 or 42) then ok = false break end end
			if not ok then continue end
			for a_ = -1, 1 do for b = -1, 1 do local z_ = zn(n, i + a_, j + b) if z_ ~= " " and z_ ~= "" and z_ ~= "." and (runda < 3 or z_ == "~") then ok = false end end end
			if not ok then continue end
			-- im ciaśniej i im dalej od wejścia do krainy, tym lepsza kryjówka
			local w = 0
			for a_ = -3, 3 do for b = -3, 3 do if nr[q + b * 1000 + a_] then w += 1 end end end
			local oc = min(d[q], 45) * .35 - w * .3 + los * 9
			if naj and naj.oc >= oc then continue end
			for _, rot in { 0, 90 } do
				if zn(n, i - (rot == 90 and 1 or 0), j - (rot == 0 and 1 or 0)) ~= " " then continue end
				local X, Y, sx, sy = stoi(i, j, rot)
				if X then naj = { oc = oc, q = q, x = X, y = Y, st = { sx, sy }, rot = rot } break end
			end
		end
		if naj then break end
	end
	if not naj then return end
	local o = { id = n .. "nora", nora = true, q = naj.q, x = naj.x, y = naj.y, z = 0, st = naj.st, rot0 = naj.rot, ik = k.dol and "mp_dol" or "dom", kol = PAL.zlotoc, wz = k.dol and (k.rys == W.bagaznik and 3.4 or 2.8) or 6 }
	o.rys = function(_, q) return obraz(n, q.otw and min(4, 1 + floor((G.czas() - q.t0) * 9)) or 0, q.rot0) end
	o.gdy = function(q) No.otworz(n, q) end
	table.insert(l, o)
	WEJ[n] = o
	-- nic nie leży na wejściu ani przed nim
	for i = #l, 1, -1 do local r = l[i] if r.rup and ((r.x - o.x) ^ 2 + (r.y - o.y) ^ 2 < 9 or (r.x - o.st[1]) ^ 2 + (r.y - o.st[2]) ^ 2 < 4) then table.remove(l, i) end end
	-- kotek ani potwór nie przejdzie przez dziurę czy drzwi
	local r1, r2 = k.dol and 1.4 or naj.rot == 0 and 1.5 or .5, k.dol and 1.3 or naj.rot == 0 and .5 or 1.5
	for x = -r1, r1, .5 do for y = -r2, r2, .5 do local e = floor((o.y + y + 85) * 2) * 340 + floor((o.x + x + 85) * 2) if buffer.readu8(O.kolizje, e) == 0 then buffer.writeu8(O.kolizje, e, 1) end end end
	return o
end
function No.gdzie(n) return WEJ[n] end

-- ---------- wchodzenie i wychodzenie ----------
local cel = nil -- otwierające się wejście: { n, o, t }
local BLISKO = 9 * 9 -- z tak bliska widać, że coś tu jest
function No.start(x) G = x kot = x.kot end
local function wejdz(n, o)
	local m = Sf.nora(n)
	if No.L[n].dol then G.zejdz(m, o.x, o.y) else kot.cel = G.kat and G.kat(o.x - kot.x, o.y - kot.y) or kot.cel Mi.przejdz(m) G.dzwiek("krok") end
end
function No.otworz(n, o)
	if Mi.zajety() or kot.hp <= 0 or cel then return end
	if o.otw then wejdz(n, o) return end
	o.otw, o.t0 = true, G.czas()
	cel = { n = n, o = o, t = .62 }
	G.dzwiek(No.L[n].dz, 1, .85) G.dzwiek("poziom", .5, .8) G.wstrzas(2) G.krag(o.x, o.y, 2.6, .45, c(No.L[n].kol))
	for _ = 1, 16 do G.kostka(o.x + g:NextNumber(-1, 1), o.y + g:NextNumber(-1, 1), g:NextNumber(.3, 2), g:NextInteger(1, 2) == 1 and No.L[n].kol or PAL.papier, 4) end
end
-- wyjście prowadzi dokładnie tam, skąd kotek przyszedł; póki Pt.wraca, kraina się nie losuje i nic w niej nie ożywa
function No.wyjdz(m, x, y)
	local n = Sf.rodzic(m)
	local o, Pt = WEJ[n], mod("Portal")
	local dol = No.L[n].dol
	local function po()
		if not o then return end
		kot.x, kot.y = G.wolne(o.st[1], o.st[2])
		if dol then kot.scena = { v = 0, t = -.12, wyskok = { o.x, o.y, kot.x, kot.y } } kot.x, kot.y = o.x, o.y end
	end
	local ok
	if dol then ok = Mi.wejdzGora(x, y + 1.75, nil, nil, nil, nil, n, po) else ok = Mi.przejdz(n, po) end
	if ok then Pt.wraca = true end
end
function No.krok(dt, n)
	if cel then
		cel.t -= dt
		if cel.n ~= n or kot.hp <= 0 or (cel.o.x - kot.x) ^ 2 + (cel.o.y - kot.y) ^ 2 > 36 then cel = nil
		elseif cel.t <= 0 and not Mi.zajety() then local q = cel cel = nil wejdz(q.n, q.o) end
	end
	local o = WEJ[n]
	if not o or o.ukr then return end
	local d = (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2
	-- napis pokazuje się dopiero z bliska: to ma być sekret
	if not o.zn and d < BLISKO and kot.hp > 0 then
		o.zn, o.tab = true, No.L[n].tab
		O.jest(Sf.nora(n)) -- obraz sekretnego miejsca zaczyna jechać z serwera, zanim ktoś otworzy wejście
		mod("Kampania").wersja += 1 G.dzwiek("osc", .8, 1.1) G.krag(o.x, o.y, 1.8, .4, c(No.L[n].kol))
	end
	if not o.otw and d < BLISKO * 3 and g:NextNumber() < dt * 3 then G.kostka(o.x + g:NextNumber(-1, 1), o.y + g:NextNumber(-1, .4), g:NextNumber(.4, 2.4), No.L[n].kol, 1.6, .2) end
end
return No
