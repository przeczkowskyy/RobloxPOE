-- Postać gracza: co nosi, co ma w plecaku, wykupione umiejętności i wyliczone z tego statystyki.
local PAL = require(script.Parent.Paleta)
local Rz = require(script.Parent.Rzeczy)
local Po = { eq = {}, plecak = {}, inne = {}, STR = 18, ILE = 90, kup = {}, punkty = 0, lvl = 1, wersja = 0, wersjaD = 0 }
-- strony plecaka: ile ich jest razem i ile już odblokowanych; rz = rzeczy (jedna strona, żeby trzeba było wracać do bazy: skrytka i sprzedaż), in = zakładka Others (drugą dokupuje się w Sklepie)
Po.STRONY, Po.otw = { rz = 1, ["in"] = 2 }, { rz = 1, ["in"] = 1 }
Po.slot5 = false -- piąte miejsce na umiejętność ze Sklepu
local NAPIS = { bron = { "bron1", "bron2" }, pier = { "pier1", "pier2" } }

-- ---------- drzewko ----------
-- układ i premie są w Drzewo.luau. Klasę (główny heks przy kotku) wybiera się raz; do innej krainy trzeba dojść heksami.
local Dr = require(script.Parent.Drzewo)
Po.WEZ, Po.LACZ, Po.KLASY, Po.KLASA, Po.POGR = Dr.W, Dr.LACZ, Dr.KLASY, Dr.KLASA, Dr.POGR
Po.NAZWY, Po.UKL, Po.ZAS = Dr.NAZWY, Dr.WER, Dr.ZAS
Po.klasa = nil
-- czy broń w łapie pasuje do premii: br to rodzaj broni (miecz, luk, rozdzka) albo mistrzostwo (Rz.mistrz)
function Po.zBronia(br) local b = Po.eq.bron1 return b ~= nil and (b.d.typ == br or Rz.mistrz(b.d) == br) end
-- najkrótsze drogi od wykupionych heksów do wszystkich pozostałych; liczone od nowa po każdej zmianie
local dr = { w = -1, od = {}, ile = {} }
local function drogi()
	if dr.w == Po.wersjaD then return end
	local od, ile, kol = {}, {}, {}
	if Po.klasa then for i in Po.kup do ile[i] = 0 table.insert(kol, i) end end
	local n = 1
	while kol[n] do
		local a = kol[n]
		n += 1
		for _, b in Po.WEZ[a].obok do
			if b ~= 0 and not ile[b] and not Po.WEZ[b].kl then ile[b], od[b] = ile[a] + 1, a table.insert(kol, b) end
		end
	end
	dr = { w = Po.wersjaD, od = od, ile = ile }
end
-- lista heksów do wykupienia, żeby dojść do i (razem z nim); druga wartość to heks, od którego droga się zaczyna
function Po.droga(i)
	drogi()
	if not dr.ile[i] or dr.ile[i] == 0 then return nil end
	local l = {}
	while dr.od[i] do table.insert(l, 1, i) i = dr.od[i] end
	return l, i
end
function Po.dostepny(i)
	if Po.WEZ[i].kl then return Po.klasa == nil end
	drogi()
	return dr.ile[i] == 1
end
function Po.zamkniety(i) return Po.WEZ[i].kl ~= nil and Po.klasa ~= nil and Po.klasa ~= Po.WEZ[i].kl end
-- wykupuje heks razem z całą drogą do niego; zwraca listę nowych heksów
function Po.kupuj(i)
	local e = Po.WEZ[i]
	if e.kl then
		if Po.klasa then return nil end
		Po.klasa = e.kl
		Po.kup[i] = true Po.wersjaD += 1 Po.licz()
		return { i }
	end
	local l = Po.droga(i)
	if not l or #l > Po.punkty then return nil end
	for _, j in l do Po.kup[j] = true end
	Po.punkty -= #l Po.wersjaD += 1 Po.licz()
	return l
end
-- który heks doradzić: pierwszy na drodze do najbliższej dużej zdolności, której gracz jeszcze nie ma; broń, którą trzyma, liczy się bardziej
local pol = { w = nil, i = nil }
local ATAK = { { atk = true, tempo = true, kryt = true, krytm = true }, { czar = true, umd = true, el = true, tempo = true, kryt = true } }
function Po.polec()
	if not Po.klasa or Po.punkty < 1 then return nil end
	local b = Po.eq.bron1 and Po.eq.bron1.d.typ or "-"
	local kl = Po.wersjaD .. b .. (Po.eq.bron1 and Po.eq.bron1.id or "")
	if pol.w ~= kl then
		drogi()
		local naj, nd = nil, nil
		for i, e in Po.WEZ do
			if (e.typ == "d" or e.typ == "t") and not e.d.wada and dr.ile[i] and dr.ile[i] > 0 then
				-- heksy tylko dla innej broni nic by teraz nie dały
				-- heks, który wzmacnia ciosy tą bronią, może leżeć kawałek dalej niż inne
				local w = dr.ile[i] + (e.br and (Po.zBronia(e.br) and -7 or 30) or 0) + i / 10000
				for _, q in e.st do if ATAK[b == "rozdzka" and 2 or 1][q[1]] then w -= 3 break end end
				if not nd or w < nd then naj, nd = i, w end
			end
		end
		local l = naj and Po.droga(naj)
		pol = { w = kl, i = l and l[1] or nil }
	end
	return pol.i
end
-- zwrot punktów; klasa zostaje na zawsze
function Po.cofnij()
	local n = 0
	for i in Po.kup do if not Po.WEZ[i].kl then n += 1 end end
	Po.kup = Po.klasa and { [Po.KLASA[Po.klasa]] = true } or {}
	Po.punkty += n Po.wersjaD += 1 Po.licz()
	return n
end

-- ---------- cechy: siła, zręczność, inteligencja ----------
-- kotek zaczyna z Po.CEB każdej; 1 siły = 1 życia, 1 zręczności = 1% celności, 1 inteligencji = 1 many (liczby to nasza propozycja)
Po.CEB, Po.CELB = 10, 80
Po.cechy, Po.nieczynne = { str = 10, dex = 10, int = 10 }, {}
-- cechy z drzewka i z podanych rzeczy (slot = rzecz)
local function cechy(eq)
	local w, wl = { str = Po.CEB, dex = Po.CEB, int = Po.CEB }, false
	for _, it in eq do wl = wl or it.d.mocN == "wloczka" end
	for _, it in eq do
		for _, b in Rz.wszystkie(it) do if w[b[1]] then w[b[1]] += b[2] end end
		if wl and not it.d.unik and not Rz.zBroni(it.d) then for _, b in it.bon do if w[b[1]] then w[b[1]] += math.floor(b[2] * .4 + .5) end end end
	end
	for i in Po.kup do for _, b in Po.WEZ[i].st do if w[b[1]] then w[b[1]] += b[2] end end end
	return w
end
local function brak(it, c) for _, q in Rz.wymaga(it) do if c[q[1]] < q[2] then return q end end return nil end
-- wybór gracza na małych heksach z cechą: Po.ce[heks] = cecha, Po.ceO = ostatnio wybrana (nowe heksy dostają ją od razu)
Po.ce, Po.ceO = {}, nil
local GLC = { "int", "dex", "str" } -- główna cecha klasy
function Po.ceD(e) return Po.ceO or Po.klasa and GLC[Po.klasa] or e.dom end
local function odswCe()
	for i, e in Po.WEZ do
		if e.wyb then
			if not Po.kup[i] then Po.ce[i] = nil elseif not Po.ce[i] then Po.ce[i] = Po.ceD(e) end
			local st = table.clone(e.baza)
			table.insert(st, { Po.ce[i] or Po.ceD(e), e.wyb })
			e.st, e.ma = st, Po.ce[i] ~= nil
			if #e.baza == 0 then e.ik = Po.ce[i] or "kazda" end
		end
	end
end
-- l = lista heksów, które mają teraz dawać cechę k
function Po.wybierzCe(l, k)
	for _, i in l do if Po.kup[i] and Po.WEZ[i].wyb then Po.ce[i] = k end end
	Po.ceO = k Po.wersjaD += 1 Po.licz()
end
-- które z założonych rzeczy działają: rzecz, na którą zabrakło cech, zostaje na kotku, ale nic nie daje (jej cechy też nie)
local function dzialaja()
	local eq = table.clone(Po.eq)
	while true do
		local c, zle = cechy(eq), nil
		for s, it in eq do if brak(it, c) then zle = zle or {} table.insert(zle, s) end end
		if not zle then return eq, c end
		for _, s in zle do eq[s] = nil end
	end
end
-- której cechy brakuje kotkowi do tej rzeczy: { cecha, ile trzeba } albo nic. Dla rzeczy z plecaka liczy się to, co zostanie po zdjęciu poprzedniej
local pb = { w = nil }
function Po.brak(it, slot)
	if not it.wym or #Rz.wymaga(it) == 0 then return nil end
	for s, q in Po.eq do if q == it then return Po.nieczynne[s] and brak(it, Po.cechy) or nil end end
	if pb.w ~= Po.wersja then pb = { w = Po.wersja } end
	local cel = Po.miejsce(it.d, slot)
	if not pb[cel] then
		local eq = {}
		for s, q in Po.eq do if s ~= cel and not Po.nieczynne[s] then eq[s] = q end end
		pb[cel] = cechy(eq)
	end
	return brak(it, pb[cel])
end
-- ile kotek ma każdej cechy, gdy ocenia tę rzecz
function Po.cechyDla(it)
	for s, q in Po.eq do if q == it then return Po.cechy end end
	Po.brak(it)
	return pb.w == Po.wersja and pb[Po.miejsce(it.d)] or Po.cechy
end
function Po.brakN(q) return `NEEDS {q[2]} {Rz.CNAZ[q[1]]}` end

-- ---------- statystyki ----------
function Po.licz()
	odswCe()
	Rz.poz = Po.lvl -- od niego zależy, jakich poziomów wymagają nowe rzeczy
	local s, zr = {}, {}
	for k in Rz.NAZ do s[k] = 0 zr[k] = { rzeczy = 0, drzewo = 0, minus = 0 } end
	local function dod(k, v, skad) s[k] += v zr[k][skad] += v if v < 0 then zr[k].minus += v end end -- minus = same straty, do listy wad
	-- dodawane obrażenia są przedziałem (Rz.widly); tu zbierają się te spoza broni
	local fl = {} for k in Rz.PLUS do fl[k] = { 0, 0 } end
	local function dodP(k, v) if fl[k] then local a, z = Rz.widly(k, v) fl[k][1] += a fl[k][2] += z end end
	-- moce unikatów, które kotek ma na sobie (Unikaty.luau); działają w Moce.luau, a szklo, skarpety i wloczka tutaj
	local moc = {}
	local eqD, ce = dzialaja()
	Po.cechy, Po.nieczynne = ce, {}
	for k in Po.eq do if not eqD[k] then Po.nieczynne[k] = true end end
	for _, it in eqD do if it.d.mocN then moc[it.d.mocN] = true end end
	for _, it in eqD do
		local d = it.d
		if d.armor then dod("armor", d.armor, "rzeczy") end
		if d.blok then dod("blok", d.blok, "rzeczy") end
		for _, b in d.st or {} do dod(b[1], b[2], "rzeczy") end
		for _, b in Rz.wszystkie(it) do if not Rz.wlasna(d, b[1]) then dod(b[1], b[2], "rzeczy") dodP(b[1], b[2]) end end -- własne ulepszenia broni są już w Rz.sila
		if moc.wloczka and not d.unik and not Rz.zBroni(d) then for _, b in it.bon do local v = math.floor(b[2] * .4 + .5) dod(b[1], v, "rzeczy") if v > 0 then dodP(b[1], v) end end end
	end
	local spec, wzm = {}, 1 -- wzm = o ile razy mocniej bije broń, której mistrzostwo kotek ma
	for i in Po.kup do
		local w = Po.WEZ[i]
		for _, b in w.st do dod(b[1], b[2], "drzewo") end
		-- premie z bronią działają tylko wtedy, gdy ta broń jest w łapie
		if w.bst and Po.zBronia(w.br) then for _, b in w.bst do dod(b[1], b[2], "drzewo") end end
		if w.d and w.d.spec and (not w.br or Po.zBronia(w.br)) then spec[w.d.spec] = true end
		if w.d and w.d.wzm and Po.zBronia(w.br) then wzm *= 1 + w.d.wzm / 100 end
	end
	if spec.zwinny and s.szyb > 0 then dod("tempo", math.floor(s.szyb / 2), "drzewo") end
	if spec.runy and s.czar > 0 then dod("atk", math.floor(s.czar / 2), "drzewo") end
	if moc.skarpety and s.szyb > 1 then dod("atk", s.szyb // 2, "rzeczy") dod("czar", s.szyb // 2, "rzeczy") end
	-- szczyty drzewka: każdy coś daje i coś zabiera (propozycja)
	if spec.umysl then local v = ce.int // 3 dod("czar", v, "drzewo") dod("umd", v, "drzewo") end
	if spec.taniecl then dod("tempo", ce.dex // 4, "drzewo") s.armor = 0 end
	if spec.silacz then dod("atk", ce.str // 2, "drzewo") dod("szyb", -20, "drzewo") end
	if moc.szklo then s.armor = 0 end
	local cel = spec.pewna and 100 or Po.CELB + ce.dex + s.cel
	local l = Po.lvl - 1
	local b1, b2 = Po.eq.bron1, Po.eq.bron2
	local lo, hi = 4, 6 -- gołe łapy
	local cl, ch = 6, 9 -- bez kostura czary są słabe
	-- wz: żywioł broni (wersje OF PYROMANCY i podobne oraz "+3 Fire Damage"): najpierw średnio na cios, niżej w procentach zwykłych obrażeń; przy dwóch broniach każda liczy się tyle, ile daje do ciosu
	-- wd = połowa rozrzutu dodawanych obrażeń, na końcu jako część całego żywiołu: cios losuje z przedziału, który widać na karcie
	local wz, wd = {}, {}
	for _, e in { "ogien", "zimno", "blysk" } do local q = fl[e .. "p"] wz[e], wd[e] = (q[1] + q[2]) / 2, (q[2] - q[1]) / 2 end
	local function zBroni(b, m)
		local q = Rz.sila(b, "dmg")
		lo += q[1] * m hi += q[2] * m
		if b.d.cdmg then q = Rz.sila(b, "cdmg") cl, ch = q[1], q[2] end
		for e in wz do
			if e ~= b.d.zywk then local a, z = Rz.sumaP(b, e .. "p") wz[e] += (a + z) / 2 * m wd[e] += (z - a) / 2 * m end
			if e == Rz.wersEl(b) then wz[e] += b.pre2[2] * (q[1] + q[2]) / 200 * m end
		end
	end
	if b1 then lo, hi = 0, 0 zBroni(b1, 1) end
	if b2 and b2.d.dmg and eqD.bron2 then zBroni(b2, .35) end -- drugi miecz dokłada jedną trzecią
	lo += fl.atkp[1] hi += fl.atkp[2] cl += fl.czarp[1] ch += fl.czarp[2]
	local sr = b1 and b1.d.cdmg and cl + ch or lo + hi
	for k, v in wz do wd[k] = v > 0 and wd[k] / v or 0 wz[k] = 200 * v / sr end
	local ma, mc = 1 + .08 * l + s.atk / 100, 1 + .08 * l + s.czar / 100
	ma *= wzm mc *= wzm
	if moc.szklo then ma *= 1.5 mc *= 1.5 end
	if b1 and not eqD.bron1 then ma *= .5 mc *= .5 end -- broń za trudna dla kotka bije o połowę słabiej
	-- tempo = prędkość ciosów broni (ze średnią dwóch mieczy) względem zwykłej dla jej rodzaju, razy procenty z ulepszeń i drzewka
	local as = b1 and b1.d.as or 3
	if b1 and b2 and b2.d.as then as = (as + b2.d.as) / 2 end
	as /= Rz.CIOSY[b1 and b1.d.typ or "miecz"]
	local tarcza = b2 ~= nil and b2.d.tarcza == true and eqD.bron2 ~= nil
	local czary = b1 ~= nil and b1.d.typ == "rozdzka" -- krytyki czarów liczą się tylko z kosturem w łapie
	for k, q in fl do zr[k].od, zr[k].do_ = q[1], q[2] end
	Po.zr = zr
	Po.S = {
		mhp = math.max(20, math.floor((90 + 10 * l + ce.str + s.hp) * (spec.olbrzym and 1.25 or 1) * (spec.umysl and .7 or 1) * (spec.duch and .6 or 1) * (spec.kamien and 1.3 or 1))), mos = s.os * (spec.duch and 2 or 1), mmp = math.max(20, 47 + 7 * l + ce.int + s.mp), amin = lo * ma, amax = hi * ma, cmin = cl * mc, cmax = ch * mc,
		-- cel = celność w procentach (zwykłe ciosy mieczem i strzały mogą chybić); co ponad 100, zamienia się w krytyki
		str = ce.str, dex = ce.dex, int = ce.int, cel = math.min(100, cel), nadcel = math.max(0, (cel - 100) // 4), pudlo = not czary and cel < 100, bezk = spec.pewna,
		kryt = spec.pewna and 0 or 10 + s.kryt + (czary and s.kryc or 0) + math.max(0, (cel - 100) // 4), krytm = 200 + s.krytm, tempo = math.max(.4, as * math.max(.4, 1 + s.tempo / 100)), szyb = math.max(.4, 1 + s.szyb / 100),
		armor = math.max(-30, s.armor), red = math.max(-30, s.armor) / (math.max(-30, s.armor) + 70), tarcza = tarcza, blok = tarcza and math.min(90, s.blok) or 0,
		hpr = s.hpr, mpr = 5 + s.mpr, zas = b1 and b1.d.zas or 0, dlugi = b1 ~= nil and b1.d.dwu == true and b1.d.typ == "miecz", typ = b1 and b1.d.typ or "miecz", cios = b1 and b1.d.cios, wz = wz, wd = wd,
		-- zywk = żywioł, którym strzela kostur; strz = co leci zamiast strzały; trz = jak kotek trzyma broń; krwaw, slam i wybt: krwawienie, wstrząs młota i wybuch kuli z armatki
		zywk = b1 and b1.d.zywk, strz = b1 and b1.d.strz, trz = b1 and b1.d.trz or b2 and b2.d.para == "rozdzka" and "fokus" or nil, krwaw = s.krwaw, kryc = s.kryc, slam = s.slam, wybt = s.wybt,
		unik = spec.kamien and 0 or math.clamp(5 + s.unik, 0, 60), luck = s.luck, sloty = Po.slot5 and 5 or 4, spec = spec, moc = moc,
		el = { ogien = s.ogien + s.el, zimno = s.zimno + s.el, blysk = s.blysk + s.el },
		-- ez: żywioł z rzeczy i drzewka, dokładany do każdego ciosu; ell: ogólna premia, za każdym razem w inny żywioł
		ez = { ogien = s.ogien, zimno = s.zimno, blysk = s.blysk }, ell = s.el, chaos = s.chaos, wyb = s.wyb, krad = s.krad, kolc = s.kolc, umd = s.umd, odn = s.odn, podp = s.podp, roz = s.roz, por = s.por, zl = s.zl, prz = s.prz, prza = s.prza, nak = { ogien = s.nogien, zimno = s.nzimno, blysk = s.nblysk }, cud = math.min(75, s.cud),
		res = { ogien = math.min(75, s.rogien + s.res), zimno = math.min(75, s.rzimno + s.res), blysk = math.min(75, s.rblysk + s.res) },
	}
	-- żywioł, którego jest najwięcej, barwi cięcia i strzały
	local dom, ile = nil, 0
	for _, k in { "ogien", "zimno", "blysk" } do local v = s[k] + wz[k] if v > ile then dom, ile = k, v end end
	Po.S.dom = dom
	-- cięcie: barwa broni; mocny żywioł z drzewka i biżuterii przebija się tylko przez broń, która nie ma własnego
	local wb = b1 and Rz.wyglad(b1)
	Po.S.smuga = wb and not wb.zyw and ile >= 40 and dom or Rz.smuga(wb)
	Po.S.ch = {} for _, k in { "krwaw", "kryc", "slam", "wybt", "chaos", "wyb", "cud" } do if s[k] ~= 0 then table.insert(Po.S.ch, k) end end
	-- wygląd kotka
	local e = Po.eq
	Po.wyglad = { prawa = b1 and Rz.wyglad(b1), lewa = b2 and Rz.wyglad(b2), helm = e.helm and e.helm.d, zbroja = e.zbroja and e.zbroja.d, spodnie = e.spodnie and e.spodnie.d, rece = e.rece and e.rece.d, buty = e.buty and e.buty.d, amulet = e.amulet and e.amulet.d }
	Po.wersja += 1
	if Po.poZmianie then Po.poZmianie() end
end

-- ---------- zakładanie i przekładanie ----------
local function wolny()
	for i = 1, Po.otw.rz * Po.STR do if not Po.plecak[i] then return i end end
	return nil
end
Po.wolny = wolny
-- czy podnoszona rzecz znajdzie miejsce (ze stosu wystarczy, że wejdzie część)
function Po.zmiesci(it)
	if not it.ile then return wolny() ~= nil end
	for j = 1, Po.otw["in"] * Po.STR do local q = Po.inne[j] if not q or q.id == it.id and q.ile < q.d.stos then return true end end
	return false
end
function Po.dodaj(it)
	-- rzeczy do kraftowania leżą w zakładce Others: jeden rodzaj to jeden stos, więc nie zabierają miejsca przedmiotom
	if it.ile then
		-- stos ma limit (it.d.stos): najpierw dopełniają się zaczęte, potem zajmuje się puste miejsce; reszta zostaje na ziemi
		local n = Po.otw["in"] * Po.STR
		for j = 1, n do local q = Po.inne[j] if q and q.id == it.id and it.ile > 0 then Po.przeloz(it, q) end end
		if it.ile < 1 then return true end
		for j = 1, n do if not Po.inne[j] then Po.inne[j] = it Po.wersja += 1 return true end end
		return false
	end
	local i = wolny()
	if not i then return false end
	Po.plecak[i] = it Po.wersja += 1
	return true
end
-- czy przedmiot może trafić w to miejsce
function Po.pasuje(d, slot)
	if d.gdzie == "bron" then return slot == "bron1" or slot == "bron2" and (d.tarcza or d.para ~= nil or d.dwu or d.typ == "miecz") end
	if d.gdzie == "pier" then return slot == "pier1" or slot == "pier2" end
	return d.gdzie == slot
end
function Po.miejsce(d, slot)
	local e = Po.eq
	if d.gdzie == "bron" then
		if d.dwu then return "bron1" elseif d.tarcza or d.para then return "bron2" end
		if slot == "bron2" and e.bron1 and not e.bron1.d.dwu and d.typ == "miecz" and e.bron1.d.typ == "miecz" then return "bron2" end
		return "bron1"
	elseif d.gdzie == "pier" then return slot or (e.pier1 and not e.pier2 and "pier2") or "pier1" end
	return d.gdzie
end
function Po.zaloz(i, slot)
	local it = Po.plecak[i]
	if not it then return false end
	local d, e = it.d, Po.eq
	if slot and not Po.pasuje(d, slot) then return false, "WRONG SLOT" end
	if (it.lv or 1) > Po.lvl then return false, "REQUIRES LEVEL " .. it.lv end
	local bc = Po.brak(it, slot)
	if bc then return false, Po.brakN(bc) end
	local cel = Po.miejsce(d, slot)
	local schodzi = {}
	if e[cel] then table.insert(schodzi, cel) end
	-- kołczan bez łuku i kula bez kostura nic nie robią; tarcza i drugi miecz zdejmują broń, z którą nie mogą być razem
	if d.para and not (e.bron1 and e.bron1.d.typ == d.para) then return false, d.para == "luk" and "NEEDS A BOW" or "NEEDS A STAFF" end
	if cel == "bron1" and e.bron2 and not Rz.razem(d, e.bron2.d) then table.insert(schodzi, "bron2") end
	if cel == "bron2" and e.bron1 and not Rz.razem(e.bron1.d, d) then table.insert(schodzi, "bron1") end
	local n = 1
	for j = 1, Po.otw.rz * Po.STR do if not Po.plecak[j] then n += 1 end end
	if #schodzi > n then return false, "BAG FULL" end
	Po.plecak[i] = nil
	for q, s in schodzi do
		local j = q == 1 and i or wolny()
		Po.plecak[j] = e[s] e[s] = nil
	end
	e[cel] = it
	Po.licz()
	return true
end
function Po.zdejmij(slot, j)
	local e = Po.eq
	local it = e[slot]
	if not it then return false end
	if j and Po.plecak[j] then
		if Po.pasuje(Po.plecak[j].d, slot) then return Po.zaloz(j, slot) end
		j = nil
	end
	j = j or wolny()
	if not j then return false, "BAG FULL" end
	Po.plecak[j] = it e[slot] = nil
	Po.licz()
	return true
end
-- ---------- skrytka w zaułku ----------
-- zakładki po STRS miejsc, na rzeczy każdego rodzaju; otwS = ile zakładek jest odblokowanych
Po.skrytka, Po.STRS, Po.ZAKS, Po.otwS = {}, 84, 8, 4
-- wkłada rzecz na zakładkę t: najpierw do zaczętych stosów, potem na miejsce j albo na pierwsze wolne; zwraca numer miejsca (0 = weszła w stosy) albo nil, gdy coś zostało
function Po.schowaj(it, t, j)
	local od = (t - 1) * Po.STRS
	if j and Po.skrytka[j] then j = nil end
	if it.ile and not j then
		for i = od + 1, od + Po.STRS do local q = Po.skrytka[i] if q and q.id == it.id and it.ile > 0 then Po.przeloz(it, q) end end
		if it.ile < 1 then return 0 end
	end
	if not j then for i = od + 1, od + Po.STRS do if not Po.skrytka[i] then j = i break end end end
	if not j then return nil end
	Po.skrytka[j] = it Po.wersja += 1
	return j
end
-- dosypuje ze stosu a do stosu b, ile się zmieści
function Po.przeloz(a, b)
	local n = math.min(a.ile, b.d.stos - b.ile)
	a.ile -= n b.ile += n Po.wersja += 1
	return n
end
-- gdzie = Po.plecak albo Po.inne
function Po.zamien(gdzie, a, b)
	-- dwa stosy tego samego rodzaju łączą się w jeden
	local x, y = gdzie[a], gdzie[b]
	if x and y and x.ile and x.id == y.id and y.ile < y.d.stos then Po.przeloz(x, y) if x.ile < 1 then gdzie[a] = nil end return true end
	gdzie[a], gdzie[b] = gdzie[b], gdzie[a]
	Po.wersja += 1
	return true
end
-- zabiera n kłębków ze stosu; pusty stos znika
function Po.zuzyj(it, n)
	it.ile -= n
	if it.ile < 1 then for i = 1, Po.ILE do if Po.inne[i] == it then Po.inne[i] = nil end end end
	Po.wersja += 1
end
-- między założonymi: pierścienie albo dwa miecze
function Po.zamienZal(a, b)
	local e = Po.eq
	local x, y = e[a], e[b]
	local para = (a == "pier1" or a == "pier2") and (b == "pier1" or b == "pier2")
	if (a == "bron1" or a == "bron2") and (b == "bron1" or b == "bron2") then para = x and y and x.d.dmg and y.d.dmg and x.d.typ == "miecz" and y.d.typ == "miecz" and not x.d.dwu and not y.d.dwu end
	if not para then return false, "WRONG SLOT" end
	e[a], e[b] = y, x
	Po.licz()
	return true
end
return Po
