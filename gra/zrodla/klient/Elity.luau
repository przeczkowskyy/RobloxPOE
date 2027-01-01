--!native
--!optimize 2
-- Elity: rzadkie, ulepszone wersje zwykłych potworów. Mają obwódkę, krążące wokół znaki mocy, więcej życia i lepszy łup.
-- w.el = { rz = 1 niebieska albo 2 złota, m = { numery mocy }, ma = { [nazwa mocy] = true }, p, s = numery członów imienia }; losuje tylko gospodarz, a gość dostaje gotowe w opisie potwora (El.kod, El.zKodu).
-- Wszystkie liczby do strojenia są na górze.
local PAL = require(script.Parent.Paleta)
local R, O, M = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Modele)
local Rz, Um, Ef = require(script.Parent.Rzeczy), require(script.Parent.Umiejetnosci), require(script.Parent.Efekty)
local El = {}
local floor, max, min, sin, cos, abs, pi, sqrt = math.floor, math.max, math.min, math.sin, math.cos, math.abs, math.pi, math.sqrt
local g = Random.new()
local c = O.c
local G, kot = nil, nil -- kot (mój), wrogowie, kostka, dzwiek, krag, napis(tekst, x, y, z, barwa), boli, gosc, slij, bestie, luck, czas, dotyk

-- szansa na jednego potwora: na początku, przyrost za każdy punkt siły krainy (mo) i najwyżej tyle; razem na mapę wychodzi kilka niebieskich i jeden albo dwa złote
local SZANSA = { { .05, .012, .085 }, { .013, .0055, .028 } }
local ZYCIE = { 1.8, 3.2 } -- ile razy więcej życia
local SILA = { 1.1, 1.2 } -- ile razy mocniejsze ciosy
El.EXP, El.ZLOTO = { 2, 4 }, { 2, 4.5 } -- ile razy więcej doświadczenia i złota
local LUP = { rzecz = .2, druga = .1, wlo = .15 } -- niebieski: szansa na rzecz i na włóczkę; złoty: rzecz zawsze, druga z taką szansą, włóczka w sześciu na dziesięć
local ODPOR, OGIEN_RO, KAPITAN_RO = 45, 2.4, 7.5 -- ile procent dokłada skóra z kamienia i runy; zasięg ognistej aury poza ciałem; zasięg kapitana

-- moce: id, n = napis, k = barwa. Kolejność wchodzi w skład kodu wysyłanego gościom, więc nowe dopisywać na końcu.
local MOCE = {
	{ id = "ogien", n = "BURNING", k = PAL.ogien, j = PAL.ogienj }, -- kto stoi blisko, ten się pali
	{ id = "mroz", n = "FREEZING", k = PAL.zimno, j = PAL.zimnoj }, -- drugi cios z rzędu zamraża
	{ id = "jad", n = "VENOMOUS", k = PAL.szlam, j = PAL.szlamj }, -- ciosy trują, a za nim zostają kałuże
	{ id = "szybki", n = "HASTED", k = PAL.niebj, j = PAL.papier }, -- biega i zbiera się do ciosu szybciej
	{ id = "kamien", n = "STONESKIN", k = PAL.skalaj, j = PAL.papier }, -- pancerz na zwykłe ciosy
	{ id = "runy", n = "WARDED", k = PAL.fioletj, j = PAL.fioletj }, -- odporny na żywioły
	{ id = "wampir", n = "VAMPIRIC", k = PAL.czer, j = PAL.czerj }, -- leczy się, gdy trafi
	{ id = "kolce", n = "THORNY", k = PAL.roz, j = PAL.roz }, -- co kilka sekund strzela rzepami na wszystkie strony
	{ id = "magnes", n = "MAGNETIC", k = PAL.czerj, j = PAL.czerj }, -- przyciąga kotka
	{ id = "bomba", n = "VOLATILE", k = PAL.zloto, j = PAL.blyskj }, -- wybucha chwilę po śmierci
	{ id = "regen", n = "REGENERATING", k = PAL.zielj, j = PAL.zielj }, -- leczy się, dopóki nie płonie i nie krwawi
	{ id = "kapitan", n = "CAPTAIN", k = PAL.korona, j = PAL.blyskj }, -- ci obok biegają szybciej i biją mocniej
}
El.MOCE = MOCE
local NR = {} for i, m in MOCE do NR[m.id] = i m.c = c(m.j) end
local WYK = { kamien = "runy", runy = "kamien" } -- tych dwóch naraz nie ma: na nic by się nie dało go pobić
-- imiona złotych: człon + przydomek
local IMIE = { "WHISKERBANE", "HAIRBALL", "MILKTHIEF", "YARNRIPPER", "LAPSTEALER", "SOCKEATER", "TUNABREATH", "CLAWDIUS", "BOXCRUSHER", "NAPWRECKER", "FLEALORD", "TAILBITER", "GRIMPURR", "VACUUMHEART", "CATNIPPER", "ROTKIBBLE", "SNAGTOOTH", "HISSFIT", "DAMPSOCK", "FURFANG", "CREAMSKULL", "LITTERLORD", "SCRATCHWORTH", "DUSTPAW" }
local PRZY = { "THE UNFED", "THE UNPETTED", "THE NEVER BRUSHED", "THE TWICE BATHED", "OF THE EMPTY BOWL", "THE 3 AM RUNNER", "THE VET'S REGRET", "THE UNINVITED", "SLAYER OF CURTAINS", "THE CLOSED DOOR", "THE LAP DENIED", "BANE OF NAPS", "THE SLIGHTLY DAMP", "OF NINE GRUDGES", "THE LOUD CHEWER", "SHEDDER OF FUR" }
local BARWA, BARWAJ = { PAL.niebj, PAL.zloto }, { PAL.rzad2, PAL.blyskj }
local cB, cBJ = { c(BARWA[1]), c(BARWA[2]) }, { c(BARWAJ[1]), c(BARWAJ[2]) }
El.BARWA = BARWA

function El.start(x)
	G = x kot = x.kot
	x.bestie.elrzep = El.rzep -- pocisk mocy THORNY; Razem przepuszcza go po nazwie
end

-- ---------- losowanie ----------
local function mozna(w) return w.bt and not w.bt.boss and not w.bt.stoi and (w.bt.hoj or 1) > 0 and not w.bezl and not w.tren and not w.dod and not w.pan and w.hp > 0 end
local function skaluj(w, k) w.mhp = max(1, floor(w.mhp * k + .5)) if w.mhp0 then w.mhp0 = max(1, floor(w.mhp0 * k + .5)) end w.hp = w.hp > 0 and max(1, w.hp * k) or w.hp end
function El.zdejmij(w) if w.el then skaluj(w, 1 / ZYCIE[w.el.rz]) w.el = nil end end
local function wpisz(w, rz, m, p, s)
	table.sort(m)
	local e = { rz = rz, m = m, ma = {}, p = p, s = s, tm = {} }
	for _, i in m do e.ma[MOCE[i].id] = true end
	w.el = e
end
-- robi z potwora elitę; moce = lista nazw albo nic (wtedy losowe)
function El.ustaw(w, rz, moce)
	El.zdejmij(w)
	local m = {}
	for _, id in moce or {} do if NR[id] then table.insert(m, NR[id]) end end
	local ile = rz == 1 and 1 or not moce and g:NextNumber() < .4 and 3 or 2
	while #m < ile do
		local i, ok = g:NextInteger(1, #MOCE), true
		for _, j in m do if i == j or WYK[MOCE[i].id] == MOCE[j].id then ok = false end end
		if ok then table.insert(m, i) end
	end
	wpisz(w, rz, m, g:NextInteger(1, #IMIE), g:NextInteger(1, #PRZY))
	skaluj(w, ZYCIE[rz])
end
-- wołane raz na nową wyprawę: rozdaje elity potworom z mapy; mo = siła krainy, x, y = wejście (tuż przy nim nikogo ulepszonego nie ma)
function El.rozstaw(l, mo, x, y)
	if not mo or mo <= 1 or G and G.gosc() then return end -- pierwszy poziom kanałów jest do nauki
	local t = {}
	for _, w in l do El.zdejmij(w) if mozna(w) and (w.dx - x) ^ 2 + (w.dy - y) ^ 2 > 169 then table.insert(t, w) end end
	g:Shuffle(t)
	local zlote = {}
	for rz = 2, 1, -1 do
		local q = SZANSA[rz]
		local ile = floor(#t * min(q[3], q[1] + q[2] * (mo - 1)) + g:NextNumber())
		for _, w in t do
			if ile < 1 then break end
			local ok = not w.el
			if ok and rz == 2 then for _, v in zlote do if (v.dx - w.dx) ^ 2 + (v.dy - w.dy) ^ 2 < 400 then ok = false end end end -- dwa złote nigdy nie stoją razem
			if ok then El.ustaw(w, rz) ile -= 1 if rz == 2 then table.insert(zlote, w) end end
		end
	end
end
-- jedna liczba, z której gość odtwarza elitę: stopień, moce i imię (0 = zwykły potwór)
function El.kod(w)
	local e = w.el
	if not e then return 0 end
	local v = 0 for _, i in e.m do v += 2 ^ (i - 1) end
	return e.rz + 4 * (v + 65536 * (e.p + 64 * e.s))
end
function El.zKodu(w, k)
	if type(k) ~= "number" or k ~= k or k < 1 or k > 2 ^ 40 or k % 1 ~= 0 then return end
	local rz = k % 4
	if rz < 1 or rz > 2 or not w.bt or w.bt.boss then return end
	local v, m = k // 4 % 65536, {}
	for i = 1, #MOCE do if v // 2 ^ (i - 1) % 2 == 1 then table.insert(m, i) end end
	if #m < 1 or #m > 4 then return end
	local n = k // 4 // 65536
	wpisz(w, rz, m, (n % 64 - 1) % #IMIE + 1, (n // 64 % 64 - 1) % #PRZY + 1) -- życie jest już policzone u gospodarza
end
function El.nazwa(w, krotko)
	local e = w.el
	if e.rz == 1 then return krotko and w.bt.n or `{MOCE[e.m[1]].n} {w.bt.n}` end
	return krotko and IMIE[e.p] or `{IMIE[e.p]} {PRZY[e.s]}`
end
El.kolor = function(w) return cB[w.el.rz] end

-- ---------- walka ----------
-- ile razy mocniej bije: sam z siebie i pod rozkazami kapitana
function El.sila(w) return (w.el and SILA[w.el.rz] or 1) * ((w.dop or 0) > G.czas() and 1.2 or 1) end
-- ile procent dokłada do pancerza (e = nil) albo odporności na żywioł
function El.odpor(w, e) local m = w.el.ma return (e and m.runy or not e and m.kamien) and ODPOR or 0 end
local function co(e, n, dt, od, do_) -- odlicza; prawda, gdy przyszła pora
	local t = (e.tm[n] or g:NextNumber(od * .4, do_ * .7)) - dt
	e.tm[n] = t
	if t > 0 then return false end
	e.tm[n] = g:NextNumber(od, do_)
	return true
end
local cJAD, cROZ = c(PAL.szlamj), c(PAL.roz)
local function ulecz(w, ile) if w.hp > 0 then w.hp = min(w.mhp, w.hp + ile) end end
-- moce liczone przez gospodarza, co klatkę; cel = kotek, na którego patrzy potwór. Oddaje, ile razy szybciej potwór teraz żyje.
function El.krok(w, dt, cel, d)
	local e, B, tempo = w.el, G.bestie, (w.dop or 0) > G.czas() and 1.22 or 1
	if not e then return tempo end
	local m, mo = e.ma, w.mo or 1
	local walczy = w.zly and cel.hp > 0 and not w.pod and d < 13
	if m.szybki then tempo *= (w.stan == "idzie" or w.stan == "stoi" or w.stan == "leci" or w.stan == "skok") and 1.45 or 1.12 end -- zapowiedzi ciosów prawie bez zmian, żeby dało się je odczytać
	if m.regen then
		if w.og or w.kr then e.tm.rana = 3 end
		e.tm.rana = max(0, (e.tm.rana or 0) - dt)
		if e.tm.rana <= 0 and w.hp < w.mhp then ulecz(w, w.mhp * .022 * dt) end
	end
	if m.kapitan and co(e, "kap", dt, .4, .4) then for _, v in G.wrogowie do if v ~= w and v.bt and not v.bt.boss and v.hp > 0 and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < KAPITAN_RO ^ 2 then v.dop = G.czas() + .9 end end end
	if walczy then
		if m.jad and abs(w.x - (e.kx or 1e9)) + abs(w.y - (e.ky or 1e9)) > 2 and co(e, "jad", dt, 2.4, 3.2) then e.kx, e.ky = w.x, w.y B.kaluza(w.x, w.y, 1.25, 3.4, { dmg = 4 * mo, ef = "jad", moc = mo, kolor = cJAD }) end
		if m.kolce and d < 10 and co(e, "kolce", dt, 4, 5.5) then
			-- najpierw krąg pod nogami, potem osiem rzepów na boki
			local a0, r = g:NextNumber(0, .8), w.r
			B.strefa(w.x, w.y, r + 1.1, .75, 0, w, function(x, y)
				if w.hp <= 0 then return end
				x, y = w.x, w.y
				for i = 1, 8 do local a = a0 + i * pi / 4 table.insert(B.poc, { typ = "elrzep", x = x + cos(a) * (r + .3), y = y + sin(a) * (r + .3), z = 1, vx = cos(a) * 9, vy = sin(a) * 9, t = 0, dl = 1.1, dmg = g:NextNumber(8, 11) * mo * El.sila(w), kto = w }) end
				G.dzwiek("zryw", .7, 1.7)
			end, cROZ)
		end
		if m.magnes and d > 3 and d < 11 and co(e, "magnes", dt, 5, 7.5) then B.ciag(w.x, w.y, 11, 9, 1.15, w) G.dzwiek("wezel", .8, .55) end
	end
	return tempo
end
-- to, co każdy gracz liczy u siebie dla własnego kotka: ognista aura i iskry
local PYL = { jad = { PAL.szlamj, PAL.szlam }, mroz = { PAL.zimnoj, PAL.papier }, ogien = { PAL.ogien, PAL.ogienj }, bomba = { PAL.blyskj, PAL.zloto } }
function El.wszedzie(w, dt)
	if w.hp <= 0 or w.ukr or w.czeka or w.pod then return end
	local e = w.el
	local x, y = kot.x - w.x, kot.y - w.y
	local d2 = x * x + y * y
	if d2 > 900 then return end
	for n, k in PYL do if e.ma[n] and g:NextNumber() < dt * 5 then local a = g:NextNumber(0, 6.28) G.kostka(w.x + cos(a) * (w.r + .2), w.y + sin(a) * (w.r + .2), g:NextNumber(.2, 1.6), k[g:NextInteger(1, 2)], 1.2, .2) end end
	if e.ma.ogien and not w.lod then
		-- chwila na odskok, potem się pali; po dłuższym staniu mocniej
		if d2 < (w.r + OGIEN_RO + .3) ^ 2 and kot.hp > 0 and kot.niet < 1 and kot.anim ~= "zryw" then
			e.wo = (e.wo or 0) + dt
			if e.wo > .35 and e.wo - dt <= .35 then Ef.daj("ogien", w.mo, 1) elseif e.wo > .9 then e.wo = .36 e.wol = (e.wol or 0) + 1 Ef.daj("ogien", w.mo, e.wol > 3 and 2 or 1) end
		else e.wo, e.wol = nil, nil end
	end
end
-- potwór trafił mojego kotka
function El.uderzyl(w)
	local e = w.el
	if not e or w.hp <= 0 then return end
	if e.ma.mroz then Ef.daj("mroz", w.mo) Ef.daj("mroz", w.mo) end -- dwa stosy naraz: drugi cios z rzędu zamraża
	if e.ma.jad then Ef.daj("jad", w.mo) end
	if e.ma.wampir and w.hp < w.mhp then
		if G.gosc() then G.slij("wam", w.id) else El.ssie(w) end
		for i = 1, 9 do local t = i / 9 G.kostka(kot.x + (w.x - kot.x) * t, kot.y + (w.y - kot.y) * t, 1 + sin(t * pi), i % 2 == 0 and PAL.czer or PAL.czerj, 1.2, .26) end
		G.napis("SLURP", w.x, w.y, w.bt.pas + .4, cBJ[2]) G.dzwiek("mikstura", .5, .7)
	end
end
function El.ssie(w) if w.el and w.el.ma.wampir then ulecz(w, w.mhp * .08) end end
local IDZ = { PAL.blyskj, PAL.zloto, PAL.ogien, PAL.papier }
function El.zginal(w)
	local e = w.el
	local x, y, mo = w.x, w.y, w.mo or 1
	for i = 0, e.rz do G.krag(x, y, 1.6 + i * .8, .35 + i * .08, i % 2 == 0 and cB[e.rz] or cBJ[e.rz]) end
	for _ = 1, 8 * e.rz do G.kostka(x, y, g:NextNumber(.3, 2.4), g:NextInteger(0, 1) == 1 and BARWA[e.rz] or PAL.papier, 6, .24) end
	G.dzwiek(e.rz == 2 and "wiwat" or "traf2", e.rz == 2 and .5 or .7, 1.1)
	if e.ma.bomba and not G.gosc() then
		-- bezpiecznik: najpierw rosnący krąg, potem wybuch
		G.bestie.strefa(x, y, 3.3, 1.25, g:NextNumber(24, 30) * mo * SILA[e.rz], w, function(X, Y)
			G.dzwiek("wybuch", 1, 1) G.wstrzas(5) for _ = 1, 26 do local a, r = g:NextNumber(0, 6.28), g:NextNumber(0, 2.6) G.kostka(X + cos(a) * r, Y + sin(a) * r, .3, IDZ[g:NextInteger(1, 4)], 7) end
		end, c(PAL.zloto), "ogien")
		G.dzwiek("puszka", .8, 1.4)
	end
end
-- dodatkowy łup po śmierci: lista rzeczy
function El.lup(w)
	local l, luck = {}, G.luck()
	if w.el.rz == 1 then
		if g:NextNumber() < LUP.rzecz then table.insert(l, Rz.los(2, luck)) end
		if g:NextNumber() < LUP.wlo then table.insert(l, Rz.nowy(g:NextNumber() < .8 and "wl2" or "wl3", 1)) end
	else
		-- złoty: kości jak u bossa, więc prawie zawsze coś niebieskiego albo lepszego
		for _ = 1, g:NextNumber() < LUP.druga and 2 or 1 do
			local a, b = Rz.los(6, luck), nil
			if a.jak < 2 then b = Rz.los(6, luck) if b.jak > a.jak then a = b end end
			table.insert(l, a)
		end
		if g:NextNumber() < .6 then table.insert(l, Rz.nowy(g:NextNumber() < .55 and "wl2" or g:NextNumber() < .8 and "wl3" or "wl4", 1)) end
		for _, id in Rz.losWlo(2, luck) do table.insert(l, Rz.nowy(id, 1)) end
		if g:NextNumber() < .12 then table.insert(l, Um.rzecz(Um.los(g, 2))) end
	end
	return l
end

-- ---------- wygląd ----------
-- obwódka w barwie stopnia. Pamięta najwyżej dwa razy po ILE obrazków: gdy kartka się zapełni, starsza znika, więc pamięć telefonu nie rośnie.
local ILE = 150
local A, B, nA = {}, {}, 0
local ru32, wu32, ru8, wu8 = buffer.readu32, buffer.writeu32, buffer.readu8, buffer.writeu8
local OB = {} for a = -2, 2 do for b = -2, 2 do if abs(a) + abs(b) <= 2 and (a ~= 0 or b ~= 0) then table.insert(OB, { a, b }) end end end
local function obwodka(s, kol)
	-- to samo co R.obwodka(s, kol, 2), ale rozlewa barwę tylko od brzegu, więc jest kilka razy szybsza
	local sw, sh, col, z = s.w, s.h, s.col, s.z
	local w, h = sw + 4, sh + 4
	local o = { w = w, h = h, ox = s.ox - 2, oy = s.oy - 2, col = buffer.create(w * h * 4), z = buffer.create(w * h), sh = s.sh, sw = s.sw, shh = s.shh, sx = s.sx, sy = s.sy }
	local oc, oz = o.col, o.z
	for r = 0, sh - 1 do buffer.copy(oc, ((r + 2) * w + 2) * 4, col, r * sw * 4, sw * 4) buffer.copy(oz, (r + 2) * w + 2, z, r * sw, sw) end
	for r = 0, sh - 1 do for q = 0, sw - 1 do
		local i = r * sw + q
		if ru32(col, i * 4) ~= 0 and (q == 0 or q == sw - 1 or r == 0 or r == sh - 1 or ru32(col, i * 4 - 4) == 0 or ru32(col, i * 4 + 4) == 0 or ru32(col, (i - sw) * 4) == 0 or ru32(col, (i + sw) * 4) == 0) then
			local zz, j = ru8(z, i), (r + 2) * w + q + 2
			for k = 1, 12 do
				local n = j + OB[k][1] * w + OB[k][2]
				if ru32(oc, n * 4) == 0 then wu32(oc, n * 4, kol) wu8(oz, n, zz) end
			end
		end
	end end
	return o
end
local eka = nil -- ekran() z tej klatki
function El.obrazek(w, s)
	if not s then return s end
	local e = w.el
	local t = A[s]
	if not t then
		t = B[s] or {}
		if nA >= ILE then A, B, nA = {}, A, 0 end
		A[s] = t nA += 1
	end
	if not t[e.rz] then t[e.rz] = obwodka(s, cB[e.rz]) end
	s = t[e.rz]
	if e.ma.szybki and eka and not w.lod and (w.stan == "idzie" or w.stan == "leci" or w.stan == "skok" or w.stan == "szarza") then
		-- smuga za pędzącym: dwa powidoki
		for i = 2, 1, -1 do local X, Y = eka(w.x - (w.x - (e.x0 or w.x)) * i, w.y - (w.y - (e.y0 or w.y)) * i) O.powidok(s, X, Y - floor(w.z * R.KZ), cB[1], i - 1) end
	end
	return s
end
local function kr(o, z, r, h, k) o:m(0, 0, z, r, r * .5, h, k) o:m(0, 0, z, r * .5, r, h, k) end
-- znaki mocy, które krążą wokół elity; f = klatka 0..3
local ZNAK = {
	mroz = function(o, f) for i = 0, 2 do o:at(0, 0, .3, 0, 1, 0, i * 60):m(0, 0, -3.4, 1.3, 1.3, 6.8, PAL.zimnoj) end o:m(0, -.6, 1.9, 2.2, 1.6, 2.2, PAL.papier) end,
	jad = function(o, f) o:m(0, 0, 0, 4.4, 4.4, 3.6, PAL.szlam) o:m(0, 0, 3.4, 2.8, 2.8, 1.8, PAL.szlam) o:m(0, 0, 5, 1.3, 1.3, 1.6, PAL.szlamj) o:m(-.8, -2.3, 1.2, 1.2, .4, 1.4, PAL.papier) end,
	szybki = function(o, f) for q = -1, 1, 2 do local s = o:at(q * .06, 0, .25, 0, 1, 0, q * (24 + (f % 2) * 34)) s:m(q * 2.6, 0, 0, 4.6, 1.2, 1.2, PAL.papier) s:m(q * 2, 0, -1.1, 3, 1.1, 1.2, PAL.niebj) end o:m(0, 0, 1.4, 1.9, 2, 2.4, PAL.nieb) end,
	kamien = function(o, f) o:m(0, 0, 0, 5, 4.4, 3.4, PAL.skala) o:m(.4, .2, 3.2, 3.4, 3, 1.6, PAL.skalaj) o:m(-1.6, -2, .4, 2.2, 1.4, 2, PAL.skalaj) end,
	runy = function(o, f) local k = ({ PAL.ogien, PAL.zimno, PAL.blysk })[f % 3 + 1] o:m(0, 0, 0, 1.4, 1.4, 1.4, k) o:m(0, 0, 1.2, 3, 3, 3.4, k) o:m(0, 0, 4.4, 1.6, 1.6, 1.4, PAL.papier) end,
	wampir = function(o, f) o:m(0, 0, 1.6, 2, 1.8, 2.4, PAL.czerc) for q = -1, 1, 2 do o:m(q * .7, 0, 3.8, .7, .8, 1.1, PAL.czerc) local s = o:at(q * .09, 0, .3, 0, 1, 0, q * (f % 2 == 0 and -26 or 30)) s:m(q * 1.9, 0, -.4, 3.4, .8, 1.5, PAL.czer) s:m(q * 1.6, 0, -1.4, 1.2, .8, 1.2, PAL.czer) end o:m(0, -1, 2.4, 1.4, .4, .6, PAL.blyskj) end,
	kolce = function(o, f) El.kolcz(o, f) end,
	magnes = function(o, f) for q = -1, 1, 2 do o:m(q * 2, 0, 4, 1.7, 1.8, 1.8, PAL.papier) o:m(q * 2, 0, 1.5, 1.7, 1.8, 2.5, PAL.czer) end o:m(0, 0, 0, 3.4, 1.8, 1.7, PAL.czer) o:m(0, 0, .8, 4.8, 1.8, 1, PAL.czer) end,
	bomba = function(o, f) kr(o, 0, 4.8, 3.6, PAL.latarnia) o:m(0, 0, .6, 3.6, 3.6, 3.6, PAL.latarnia) o:m(-1, -1.9, 2.4, 1, .5, 1, PAL.papier) o:m(.3, 0, 4.2, .9, .9, 1.7, PAL.krem) o:m(.3, 0, 5.8, 1.3 + f % 2, 1.3 + f % 2, 1.3, f % 2 == 0 and PAL.blyskj or PAL.ogien) end,
	regen = function(o, f) o:m(0, 0, 0, 1.9, 1.8, 5.7, PAL.ziel) o:m(0, 0, 1.9, 5.7, 1.8, 1.9, PAL.ziel) o:m(0, -1, 2.3, 1.1, .4, 1.1, PAL.papier) end,
	kapitan = function(o, f) o:m(-1.8, 0, 0, .9, .9, 7.4, PAL.pien) o:m(.8 + f % 2 * .3, 0, 3.9, 4.4, .9, 3.2, PAL.korona) o:m(.6, -.6, 4.8, 1.5, .4, 1.4, PAL.czerc) end,
}
function El.kolcz(o, f) local b = o:at(0, 0, .3, f * 22, 1, f * 40) b:m(0, 0, -1.7, 3.4, 3.4, 3.4, PAL.pien) for _, q in { { 1, 0, 0 }, { -1, 0, 0 }, { 0, 1, 0 }, { 0, -1, 0 }, { 0, 0, 1 }, { 0, 0, -1 } } do b:m(q[1] * 2.3, q[2] * 2.3, q[3] * 2.3 - .5, 1 + abs(q[1]), 1 + abs(q[2]), 1 + abs(q[3]), PAL.roz) end end
local function znak(id, f) local o = R.model(45, 1.05) ZNAK[id](o, f) return R.duszek(o, { prog = .5, cien = false }) end
El.znakM = znak
function El.rzep(f) local o = R.model(f * 45, 1.2) El.kolcz(o:at(0, 0, .1), f) return R.duszek(o, { prog = .5 }) end
local OBROT = { mroz = 1, jad = 1, kamien = 1, regen = 1, magnes = 1 } -- tych nie trzeba ruszać: jedna klatka
-- krążące znaki i płomienie na brzegu ognistej aury; blisko = w kadrze
function El.dodatki(w, dodaj, duszek, czas)
	if w.pod or w.lod then return end
	local e = w.el
	local n, wys = 0, min(2.6, (w.bt.wys or 2) * .55)
	for _, i in e.m do n += MOCE[i].id == "ogien" and 0 or e.rz == 1 and 3 or 2 end
	local k, a0, ro = 0, czas * 1.7 + w.faza0, w.r + .75
	for _, i in e.m do
		local id = MOCE[i].id
		if id == "ogien" then
			for j = 1, 6 do local a, f = j * pi / 3 - czas * .8, floor(czas * 12 + j * 2.3) % 8 dodaj(duszek(`pl{f}{.62}`, M.plomyk, f, .62), { x = w.x + cos(a) * (w.r + OGIEN_RO), y = w.y + sin(a) * (w.r + OGIEN_RO) }, 0) end
		else
			for _ = 1, e.rz == 1 and 3 or 2 do
				local a = a0 + k * 2 * pi / n
				local f = OBROT[id] and 0 or id == "runy" and k % 3 or floor(czas * 8 + k) % 4
				dodaj(duszek(`elz{id}{f}`, znak, id, f), { x = w.x + cos(a) * ro, y = w.y + sin(a) * ro }, w.z + wys + sin(a * 2 + k) * .18)
				k += 1
			end
		end
	end
end
-- krąg pod nogami; u ognistego drugi, tam gdzie parzy
function El.podloga(w, ekran, czas)
	eka = ekran
	local e = w.el
	w.faza0 = w.faza0 or w.dx * 1.7 % 6.28
	-- skąd przybiegł: do smugi szybkiego
	if e.czas ~= czas then e.czas = czas e.x0, e.y0 = (e.x0 or w.x) + (w.x - (e.x0 or w.x)) * .22, (e.y0 or w.y) + (w.y - (e.y0 or w.y)) * .22 end
	if w.pod then return end
	local X, Y = ekran(w.x, w.y)
	if X < O.cx - 80 or X > O.cx + O.FW + 80 or Y < O.cy - 60 or Y > O.cy + O.FH + 60 then return end
	local pu = floor(sin(czas * 3 + w.faza0) * 1.5 + .5) * .07
	O.pierscien(X, Y, w.r + .45 + pu, 1, cB[e.rz])
	if e.rz == 2 then
		O.pierscien(X, Y, w.r + .85 + pu, 0, cBJ[2])
		for i = 0, 3 do local a = i * pi / 2 + czas * .9 local ca, sa, r = cos(a), sin(a), w.r + .85 O.rysa(X + ca * r * 21, Y + sa * r * 12.7, X + ca * (r + .4) * 21, Y + sa * (r + .4) * 12.7, 3, cB[2]) end
	end
	if e.ma.ogien then O.pierscien(X, Y, w.r + OGIEN_RO + pu, 0, c(PAL.ogien)) O.pierscien(X, Y, w.r + OGIEN_RO - .25 + pu, 0, c(PAL.ogienj)) end
	if e.ma.kapitan then
		-- chorągiewki nad tymi, którym dodaje sił
		e.po = {}
		for _, v in G.wrogowie do if v ~= w and v.bt and not v.bt.boss and v.hp > 0 and not v.ukr and not v.pod and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < KAPITAN_RO ^ 2 then local x, y = ekran(v.x, v.y) O.pierscien(x, y, v.r + .4, 0, cBJ[2]) table.insert(e.po, v) end end
	end
end
-- napisy stłoczonych elit układają się jeden nad drugim: oddaje, o ile podnieść napis szeroki na W i wysoki na H
local zaj, zajT = {}, 0
local function wyzej(X, y, W, H, czas)
	if zajT ~= czas then zajT = czas table.clear(zaj) end
	local y0 = y
	for _ = 1, 5 do
		local q = nil
		for _, z in zaj do if abs(z[1] - X) < (z[3] + W) / 2 + 4 and y < z[2] + z[4] and z[2] < y + H then q = z break end end
		if not q then break end
		y = q[2] - H - 1
	end
	table.insert(zaj, { X, y, W, H })
	return y - y0
end
-- imię w barwie stopnia i małym drukiem moce; z bliska albo gdy oberwał, na telefonie krócej
function El.napis(w, X, Y, czas)
	local e = w.el
	local wa = O.FW < 1000
	if e.po then for _, v in e.po do if v.hp > 0 then local x, y = eka(v.x, v.y) x -= O.cx y -= O.cy + floor(((v.bt.pas or 2) + .55 + v.z) * R.KZ) + (v.pasek > 0 and 8 or 0) for i = 0, 1 do for q = 0, 4 do O.pkt(x - q - 1, y + q - i * 5 - 1, 2 * q + 3, 3, R.INK) end end for i = 0, 1 do for q = 0, 4 do O.pkt(x - q, y + q - i * 5, 2, 1, cB[2]) O.pkt(x + q - 1, y + q - i * 5, 2, 1, cB[2]) end end end end end
	if X < 0 or X > O.FW or Y < 0 or Y > O.FH + 40 then return end
	local d2 = (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2
	if not (w.pasek > 0 or d2 < (wa and 49 or 81)) then return end
	local n = (w.og and 1 or 0) + ((w.zi or w.lod) and 1 or 0) + ((w.bk or w.stun) and 1 or 0) + (w.kr and 1 or 0)
	local y = Y - floor((w.bt.pas + w.z) * R.KZ) - 12 - n * 14
	if wa or e.rz == 1 then
		local t = e.rz == 1 and MOCE[e.m[1]].n or IMIE[e.p]
		y += wyzej(X, y - 4, O.dlN(t, 2), 17, czas) O.napisSr(t, X, y - 4, cB[e.rz], 2) return
	end
	local t = El.nazwa(w)
	y += wyzej(X, y - 16, O.dlN(t, 2), 26, czas)
	O.napisSr(t, X, y - 16, cB[2], 2)
	local W = -4 for _, i in e.m do W += O.dlN(MOCE[i].n, 1) + 4 end
	local x = X - W // 2
	for _, i in e.m do x += O.napisSr(MOCE[i].n, x, y - 3, MOCE[i].c, 1, true) + 4 end
end
return El
