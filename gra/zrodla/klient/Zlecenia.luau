--!native
--!optimize 2
-- Zlecenia: kot, któremu gracz pomógł na mapie, przeprowadza się do bazy i tam ma dla niego własną robotę. Każda wysyła z powrotem na jakąś mapę.
-- Treść (kto, gdzie, czego i co mówi) jest w ZleceniaTresc.luau, rysunki w Drobiazgi.luau, okno z listą kotów i historią w Kronika.luau.
-- Stan w zapisie: Ka.st.zl[kot] = ile już zrobione (-1 = oddane), Ka.st.kar[mapa] = znaleziona kartka z pamiętnika, Ka.st.dar = ile prezentów za nowych mieszkańców już było.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local Rz, Lu, Mi, Ms = require(script.Parent.Rzeczy), require(script.Parent.Lupy), require(script.Parent.Miejsca), require(script.Parent.Miasto)
local Ka, Be, Sf, Las = require(script.Parent.Kampania), require(script.Parent.Bestie), require(script.Parent.Strefy), require(script.Parent.Las)
local Dr, T, Qu, Od, Dz = require(script.Parent.Drobiazgi), require(script.Parent.ZleceniaTresc), require(script.Parent.Questy), require(script.Parent.Odnowa), require(script.Parent.Dziadek)
local floor, max, min, sqrt, sin, cos, pi = math.floor, math.max, math.min, math.sqrt, math.sin, math.cos, math.pi
local c = O.c
local g = Random.new()
local Zl = { NARAZ = 3, NAKOTY = 3 } -- tyle robót naraz; tyle kotów w jednej bazie ma wykrzyknik w tej samej chwili
local ZL, KART = T.ZL, T.KART
local G, kot = nil, nil
local baner, napis = Ka.baner, nil

-- koty po kolei: miasto, potem krainy
Zl.KOLEJ = {}
for _, n in { "kanal1", "kanal2", "zlom1", "zlom2", "zlom3", "muzeum1", "muzeum2", "muzeum3" } do table.insert(Zl.KOLEJ, n) end
for _, n in Las.N do if ZL[n] and Ka.MOWA[n] and Mi.OB[Sf.baza(n)] then table.insert(Zl.KOLEJ, n) end end
Zl.ZL = ZL
Zl.KART = {}
for _, q in KART do if Ka.POZ[q.n] then table.insert(Zl.KART, q) end end

-- ---------- stan ----------
local function zl() if type(Ka.st.zl) ~= "table" then Ka.st.zl = {} end return Ka.st.zl end
local function kar() if type(Ka.st.kar) ~= "table" then Ka.st.kar = {} end return Ka.st.kar end
function Zl.mieszka(n) return Ka.st.zad[n] == "koniec" end
function Zl.ilu(strefa) local n, w = 0, 0 for _, q in Zl.KOLEJ do if not strefa or Sf.strefa(q) == strefa then w += 1 if Zl.mieszka(q) then n += 1 end end end return n, w end
function Zl.ile(n) return math.clamp(floor(tonumber(zl()[n]) or 0), -1, ZL[n].ile) end
-- nil = kot jeszcze na mapie, "zam" = jego mapa jest zamknięta, "nowe", "ma", "gotowe", "koniec"
function Zl.stan(n)
	if not Zl.mieszka(n) then return nil end
	local v = zl()[n]
	if v == nil then return Ka.zamekP(ZL[n].na) and "zam" or "nowe" end
	v = Zl.ile(n)
	return v < 0 and "koniec" or v >= ZL[n].ile and "gotowe" or "ma"
end
function Zl.kartka(n) return kar()[n] == true end
function Zl.nazwaMapy(n) return Ka.POZ[n].n end
-- krótko, co jest do zrobienia
function Zl.coRobic(n) local z = ZL[n] return z.typ == "poluj" and `Defeat: {Be.T[z.co].n or z.co}` or z.typ == "boss" and `Defeat: {Be.T[Ka.POZ[z.na].mini].n}` or z.typ == "zbierz" and `Find: {z.tab}` or z.typ == "pilnuj" and `Guard: {z.tab}` or `Do: {z.tab}` end
function Zl.imie(n) return Ka.MOWA[n].n end
function Zl.mapa(n) return Ka.POZ[ZL[n].na].n end
function Zl.nagroda(n) return max(50, floor(Ka.MOWA[n].zl * .8 / 10 + .5) * 10), Ka.expZad(ZL[n].na, .08) end
-- rzecz w nagrodzie: część stroju z tej samej półki, co za pierwsze zadanie, ale co kot, to inna
local CZ = { "helms", "zbrojas", "spodnies", "butys", "reces", "amus", "pierr", "piere" }
local function rzecz(n) local i = table.find(Zl.KOLEJ, n) or 1 return Rz.nowy(Rz.odmiana(CZ[i * 3 % #CZ + 1]), Ka.MOWA[n].jak) end
function Zl.aktywne() local l = {} for _, n in Zl.KOLEJ do local s = Zl.stan(n) if s == "ma" or s == "gotowe" then table.insert(l, n) end end return l end
local GL = {}
function Zl.glowa(n, k) local q = Ka.MOWA[n].kot .. k if not GL[q] then GL[q] = K.portret(k, Ms.KOTY[Ka.MOWA[n].kot]) end return GL[q] end
-- lista pod przyciskami (Questy.luau)
function Zl.lista()
	local l = {}
	for _, n in Zl.aktywne() do local z = ZL[n] table.insert(l, { id = "zl" .. n, t = z.tyt, n = Zl.ile(n), ile = z.ile, got = Zl.stan(n) == "gotowe", tu = O.gdzie == z.na, gdzie = Zl.mapa(n), ik = function() return Zl.glowa(n, .9) end }) end
	return l
end
-- które roboty prowadzą na mapę m (oznaczenia na mapie krain)
function Zl.naMapie(m) local l = {} for _, n in Zl.aktywne() do if ZL[n].na == m and Zl.stan(n) == "ma" then table.insert(l, ZL[n].tyt) end end return l end

-- ---------- co leży na mapie ----------
local mam = setmetatable({}, { __mode = "k" }) -- [lista rzeczy mapy] = { [kot] = jego rzeczy, kart = kartka położona }
-- kratki, po których da się dojść od wejścia (bez murów, wody i bram), poza salą bossa
local function kratki(n)
	local m, pok, bos = O.mgla[n], Ka.pok(n), Ka.nrSali(n)
	local function znak(q) local w = m.u[q // 1000 + 1] local i = q % 1000 return w and w:sub(i + 1, i + 1) or "" end
	local od = nil
	for j, w in m.u do if type(j) == "number" and not od then local i = w:find("S", 1, true) if i then od = (j - 1) * 1000 + i - 1 end end end
	local l, d, kol, a = {}, {}, { od }, 1
	if not od then return l end
	d[od] = 0
	while kol[a] do
		local q = kol[a] a += 1
		for _, r in { 1, -1, 1000, -1000 } do
			local b = q + r
			if not d[b] and b % 1000 < 900 then
				local z = znak(b)
				if z ~= "" and z ~= " " and z ~= "~" and z ~= "L" and z ~= "G" and not (bos and pok.nr[b] == bos) then
					d[b] = d[q] + 1 table.insert(kol, b)
					if (z == "." or z == "," or z == "=") and d[b] > 5 then local x, y = Ka.srodek(n, b % 1000, b // 1000) table.insert(l, { q = b, x = x, y = y, d = d[b] }) end
				end
			end
		end
	end
	return l
end
local function wolna(n, k)
	for _, r in { { 0, 0 }, { .9, 0 }, { -.9, 0 }, { 0, .9 }, { 0, -.9 } } do if G.zajete(k.x + r[1], k.y + r[2]) then return false end end
	for _, o in Ka.rzeczy(n) do if o.x and not o.nie and not o.ozd and (o.x - k.x) ^ 2 + (o.y - k.y) ^ 2 < 6 then return false end end
	return true
end
-- ile miejsc, możliwie daleko od siebie: żeby obejść całą mapę, a nie jeden kąt
local function miejsca(n, ile, daleko)
	local l, w = kratki(n), {}
	local naj = 1
	for _, k in l do naj = max(naj, k.d) k.los = g:NextNumber(.55, 1) end
	while #w < ile and #l > 0 do
		local b, bo = nil, -1
		for i, k in l do
			local o = k.d < naj * (daleko or .2) and 0 or 1
			if #w == 0 then o *= k.los * (daleko and k.d or 1) else local e = 1e9 for _, p in w do e = min(e, (p.x - k.x) ^ 2 + (p.y - k.y) ^ 2) end o = (o == 0 and .3 or 1) * sqrt(e) * k.los end
			if o > bo then b, bo = i, o end
		end
		local k = l[b]
		l[b] = l[#l] l[#l] = nil
		if wolna(n, k) then table.insert(w, k) end
	end
	return w
end
local function wybuch(x, y, kol) for _ = 1, 12 do G.kostka(x + g:NextNumber(-.4, .4), y + g:NextNumber(-.4, .4), g:NextNumber(.3, 1.6), kol[g:NextInteger(1, #kol)], 5) end end
local ISK = { PAL.zloto, PAL.papier, PAL.blyskj }
-- robota posunęła się o jeden
local function postep(n)
	local z = ZL[n]
	local v = min(z.ile, Zl.ile(n) + 1)
	zl()[n] = v
	Ka.wersja += 1 Qu.wersja += 1
	Zl.bl = { n = n, t = 0 }
	if v >= z.ile then G.dzwiek("wezel") G.dzwiek("poziom", .45, 1.25) Ka.baner("JOB DONE!", `go back to {Zl.imie(n)} for your reward`, c(PAL.zloto))
	else G.dzwiek("wez") G.dzwiek("klik", .8, 1 + v / z.ile * .5) napis(`{v}/{z.ile}`, c(PAL.zloto)) end
end
local TYP = {}
function TYP.zbierz(n, z, o) o.wez, o.wz = true, 2 o.st = { o.x, o.y - .6 } o.gdy = function() if o.nie then return end o.nie = true wybuch(o.x, o.y, ISK) postep(n) end end
function TYP.zrob(n, z, o) o.wez, o.wz = true, 2.7 o.st = { o.x, o.y - 1 } o.gdy = function() if o.po then return end o.po, o.wez, o.tab = true, false, nil wybuch(o.x, o.y, ISK) G.krag(o.x, o.y, 1.8, .35) G.dzwiek("zaloz", .8, .9) postep(n) end end
-- pilnowanie: po uruchomieniu trzeba wytrzymać CZAS sekund obok, a mapa przysyła gości
local CZAS, FALE = 30, { 28, 19, 10 }
function TYP.pilnuj(n, z, o)
	o.wz, o.st = 3.2, { o.x, o.y - 1.6 }
	o.gdy = function()
		if o.po or o.zost then return end
		o.zost, o.fala = CZAS, 1 G.dzwiek("zaloz") G.dzwiek("werbel", .8) Ka.baner("GUARD IT!", "stay close until it is done", c(PAL.zloto))
	end
end
local ZWYKLE = { kanal = { "szczur", "szczur", "proca" }, zlom = { "szop", "opona", "szop" }, muzeum = { "helm", "ostrze", "helm" } }
local function goscie(n)
	-- zwykli mieszkańcy mapy, bez bossów i bez tych, co stoją w miejscu
	local l, by = {}, {}
	for _, w in G.wrogowie do local t = w.bt if t and not t.boss and not t.stoi and not w.bezl and not by[w.typ] then by[w.typ] = true table.insert(l, w.typ) end end
	for _, s in Ka.POZ[n].kto or {} do for _, t in s:split(" ") do if Be.T[t] and not by[t] and not Be.T[t].boss and not Be.T[t].stoi then by[t] = true table.insert(l, t) end end end
	return #l > 0 and l or ZWYKLE[n:match("^%a+")] or ZWYKLE.kanal
end
local function fala(n, o)
	if G.gosc() then return end -- w cudzej grze potwory stawia gospodarz
	local l = goscie(n)
	for i = 1, 3 do
		for _ = 1, 12 do
			local a, r = g:NextNumber(0, 2 * pi), g:NextNumber(6, 9.5)
			local x, y = o.x + cos(a) * r, o.y + sin(a) * r
			if not G.zajete(x, y) and G.prosto(x, y, o.x, o.y - 1.6) then
				local w = G.nowy(l[g:NextInteger(1, #l)], x, y, Ka.POZ[n].mo)
				w.zly = true G.krag(x, y, 1.4, .4) wybuch(x, y, { PAL.fiolet, PAL.fioletj, PAL.tusz })
				break
			end
		end
	end
	G.dzwiek("werbel", .9, 1.2)
end
local function pilnuj(dt, n, o)
	local d = (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2
	if kot.hp <= 0 or d > 900 then o.zost = nil o.tab = o.tab0 Ka.baner("IT STOPPED", "start it again when you are ready", c(PAL.czerj)) return end
	if d > 150 then o.tab = "COME BACK!" return end
	o.zost -= dt
	if FALE[o.fala] and o.zost < FALE[o.fala] then o.fala += 1 fala(n, o) end
	o.tab = `GUARD IT: {math.ceil(max(0, o.zost))}`
	if o.zost <= 0 then o.zost, o.po, o.tab = nil, true, nil wybuch(o.x, o.y, ISK) G.krag(o.x, o.y, 4, .5) postep(o.zlec) end
end
local function poloz(n)
	local ob = Ka.rzeczy(n)
	local m = mam[ob]
	if not m then m = {} mam[ob] = m end
	for _, k in Zl.aktywne() do
		local z = ZL[k]
		if z.na == n and not m[k] and Zl.stan(k) == "ma" and TYP[z.typ] then
			local l = {}
			for i, e in miejsca(n, z.ile - max(0, Zl.ile(k))) do
				local o = { id = `zl{k}{i}`, zlec = k, x = e.x, y = e.y, z = 0, q = e.q, tab = z.tab, tab0 = z.tab, ik = "zadanie", kol = PAL.zloto, rys = function(cz, o) return Dr.rys(z.co, floor(cz * 3 + i) % 2, o.po or o.zost ~= nil or nil) end }
				TYP[z.typ](k, z, o)
				table.insert(l, o) table.insert(ob, o)
			end
			m[k] = l
		elseif z.na == n and not m[k] and z.typ == "poluj" and Zl.stan(k) == "ma" and not G.gosc() then
			-- na polowaniu nie może zabraknąć zwierzyny: ilu brakuje, tylu dochodzi
			m[k] = {}
			local jest = 0 for _, w in G.wrogowie do if w.typ == z.co and w.hp > 0 then jest += 1 end end
			for _, e in miejsca(n, z.ile - Zl.ile(k) - jest) do G.nowy(z.co, e.x, e.y, Ka.POZ[n].mo) end
		end
	end
	-- kartka z pamiętnika Grimalkina: jedna na mapie, daleko od wejścia
	for i, q in Zl.KART do
		if q.n == n and not m.kart and not kar()[n] then
			m.kart = true
			local e = miejsca(n, 1, .6)[1]
			if e then table.insert(ob, { id = "kartka" .. n, x = e.x, y = e.y, z = 0, q = e.q, st = { e.x, e.y - .6 }, wez = true, tab = "TORN PAGE", ik = "zadanie", kol = PAL.fiolet, wz = 2.2, rys = function(cz) return Dr.rys("pamietnik", floor(cz * 3) % 2) end, gdy = function(o)
				if o.nie then return end
				o.nie = true kar()[n] = true Ka.wersja += 1 Qu.wersja += 1
				wybuch(o.x, o.y, { PAL.fiolet, PAL.fioletj, PAL.krem }) G.dzwiek("kartka") G.dzwiek("wezel", .7, .8)
				local zlo = 40 + Ka.POZ[n].nr * 20 G.daj(zlo, 0)
				Ka.baner("GRIMALKIN'S DIARY", `page {i} of {#KART}`, c(PAL.fioletj))
				local blisko = false for _, w in G.wrogowie do if w.hp > 0 and not w.czeka and (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 < 200 then blisko = true end end
				if not blisko then Zl.czytaj(i) end
			end }) end
		end
	end
end
-- Grimalkin w ramce okna
function Zl.grim(k) local q = "grim" .. k if not GL[q] then GL[q] = require(script.Parent.Pustynia).grimalkin(22.5, "mowi", 0, k * .95) end return GL[q] end
-- kartka w oknie rozmowy
function Zl.czytaj(i)
	local W = Dz.W
	local J = require(script.Parent.Jezyk)
	W.kartka = { t = { function() return J.got((J.t(KART[i].t):gsub("\n", " "))) end }, naz = "GRIMALKIN'S DIARY", gl = Zl.grim, op = { { "KEEP IT", function() end, PAL.fiolet } } }
	Dz.otworz("kartka")
end
-- robota porzucona: jej rzeczy znikają z mapy
local function zdejmij(k) for _, m in mam do for _, o in m[k] or {} do o.nie = true end m[k] = nil end end

-- ---------- koty w bazie ----------
local BAZ = {} -- [baza] = { jej koty }
local odn = {} -- dla której roboty mapa już się odnowiła
local DZIEKI = { "You are the best!\nIt is all on your list.", "Knew I could count on you.\nI will wait right here.", "Be careful out there.\nAnd hurry. But be careful." }
local function przyjmij(n)
	if #Zl.aktywne() >= Zl.NARAZ then G.dzwiek("nie") return `Your paws are full!\nFinish one of your {Zl.NARAZ} jobs first.` end
	zl()[n] = 0
	Ka.wersja += 1 Qu.wersja += 1
	G.dzwiek("kartka", 1.2) G.dzwiek("zaloz", .7)
	local na = ZL[n].na
	if not odn[n] and not G.gosc() and Ka.byla(na) then odn[n] = true Od.zaraz(na) end -- na mapie znów coś żyje i leży
	return DZIEKI[g:NextInteger(1, #DZIEKI)]
end
function Zl.porzuc(n) if Zl.stan(n) ~= "ma" then return end zl()[n] = nil zdejmij(n) Ka.wersja += 1 Qu.wersja += 1 G.dzwiek("zamknij") end
local function oddaj(n)
	local m = Ka.MOWA[n]
	local zlo, xp = Zl.nagroda(n)
	zl()[n] = -1
	Ka.wersja += 1 Qu.wersja += 1
	G.daj(zlo, xp) napis(`+{zlo} GOLD  +{xp} EXP`, c(PAL.zloto)) G.dzwiek("poziom", .6, 1.1) G.dzwiek("kasa")
	Lu.upusc(rzecz(n), kot.x, kot.y)
	if ZL[n].typ == "boss" or ZL[n].typ == "pilnuj" then Lu.upusc(Ka.styl(1), kot.x, kot.y) end
	return ZL[n].g
end
for _, n in Zl.KOLEJ do
	local m, p, b = Ka.MOWA[n], T.OBOZ[n], Sf.baza(n)
	if not p or not Mi.OB[b] then continue end
	local z = ZL[n]
	local o = { id = "zl_" .. n, zl = n, kot = m.kot, x = p[1], y = p[2], z = p.z or 0, rot = p.rot or 45, siedzi = p.siedzi, spi = p.spi, st = p.st or { p[1] + .4, p[2] - 2 }, ukr = true, ik = "zadanie", kol = PAL.zlotoc, wz = p.spi and 3 or 3.9 }
	o.stan = function() local s = Zl.stan(n) return (s ~= "nowe" or o.wyk) and s ~= "zam" and s ~= "koniec" and s or nil end
	o.mowi = function()
		local s = Zl.stan(n)
		if s == "gotowe" then return oddaj(n) end
		if o.wyk and not (Ka.st.wie and Ka.st.wie.sasiad) then Ka.st.wie = Ka.st.wie or {} Ka.st.wie.sasiad = true end
		return (s == "ma" or s == "nowe" and o.wyk) and z.t or m.koniec
	end
	o.guz = function() return Zl.stan(n) == "nowe" and o.wyk and "TAKE THE JOB" or nil end
	o.klik = function() return przyjmij(n) end
	table.insert(Mi.OB[b], o)
	BAZ[b] = BAZ[b] or {} table.insert(BAZ[b], o)
end
local byla, wer, zmiana = nil, nil, nil
-- tabliczka i znak nad kotem na planszy (w pikselach) i co na siebie zachodzi
local function nad(o)
	local X, Y = (o.x + o.y) * R.KX, (o.x - o.y) * R.KY - o.wz * R.KZ
	local w = O.dlN(o.tab, 2) + 36
	return { X - w / 2, Y - 28, X + w / 2, Y + 2 }, (o.stan and o.stan() or o.okno == "quest") and { X - 11, Y - 76, X + 11, Y - 28 } or nil
end
-- tabliczka, która zachodzi na inną, unosi się trochę wyżej, a skaczący znak pokazuje się tylko tam, gdzie nic nie zasłania (bezZn); pierwszeństwo mają stałe miejsca w bazie, potem koty stojące bliżej
local function rozsun()
	local zaj, l = {}, {}
	for _, o in Mi.OB[O.gdzie] or {} do
		if not o.tab or o.ukr or o.nie then continue end
		if o.zl and BAZ[O.gdzie] then o.wz0 = o.wz0 or o.wz o.wz = o.wz0 table.insert(l, o)
		else local a, b = nad(o) table.insert(zaj, a) if b then table.insert(zaj, b) end end
	end
	table.sort(l, function(a, b) return a.x - a.y > b.x - b.y end)
	local function wolne(q) if q then for _, z in zaj do if q[1] < z[3] and q[3] > z[1] and q[2] < z[4] and q[4] > z[2] then return false end end end return true end
	for _, o in l do
		for i = 0, 10 do
			o.wz = o.wz0 + i * .25
			if wolne((nad(o))) then break end
			if i == 10 then o.wz = o.wz0 end
		end
		table.insert(zaj, (nad(o)))
	end
	for tura = 1, 2 do -- najpierw znaki kotów, które czekają z nagrodą
		for _, o in l do
			local _, b = nad(o)
			if b and (o.stan() == "gotowe") == (tura == 1) then o.bezZn = not wolne(b) if not o.bezZn then table.insert(zaj, b) end end
		end
	end
end
local function odswiez()
	byla, wer = O.gdzie, Ka.wersja
	local l, wyk = BAZ[O.gdzie], 0
	if Ka.POZ[O.gdzie] then poloz(O.gdzie) end
	for _, o in l or {} do
		local s = Zl.stan(o.zl)
		o.ukr = s == nil
		o.wyk = s == "nowe" and wyk < Zl.NAKOTY
		if o.wyk then wyk += 1 end
		o.tab = (s == "gotowe" or s == "ma" or o.wyk) and Zl.imie(o.zl) or nil
		if s and not o.stoiJuz then o.stoiJuz = true Mi.postaw(o) end
	end
	if l then rozsun() end
end

-- ---------- przeprowadzka z mapy do bazy ----------
-- prezenty od dziadka za kolejnych mieszkańców (propozycja)
local DARY = { { 3, "wl3" }, { 8, "wl4" }, { 15, "styl" }, { 25, "wlt" }, { 40, "styl" }, { 60, "wlt" }, { 83, "wlt" } }
Zl.DARY = DARY
function Zl.dar() for i, q in DARY do if i > (tonumber(Ka.st.dar) or 0) then return q[1] end end return nil end
local function dary()
	local i = (tonumber(Ka.st.dar) or 0) + 1
	local q = DARY[i]
	if not q or Zl.ilu() < q[1] or not (Ka.jest() or Sf.wBazie(O.gdzie)) or Mi.zajety() or Qu.okno() then return end
	Ka.st.dar = i Ka.wersja += 1
	Ka.baner(`{q[1]} FRIENDS IN YOUR CAMPS!`, "a gift from Grandpa Mog", c(PAL.zielj)) G.dzwiek("poziom", .7, 1.1)
	Lu.upusc(q[2] == "styl" and Ka.styl(1) or Rz.nowy(q[2], 1), kot.x, kot.y)
end
local odch = nil -- kto właśnie się pakuje: { n, t, o }
local cisza = 0
local function przeprowadzka(dt)
	if Ka.odchodzi then odch = { n = Ka.odchodzi, t = 0 } Ka.odchodzi = nil for _, o in Ka.rzeczy(odch.n) do if o.kto == odch.n then odch.o = o end end end
	cisza = max(0, cisza - dt)
	if not odch then if cisza <= 0 then cisza = 1 dary() end return end
	odch.t += dt
	local o = odch.o
	local daleko = not o or O.gdzie ~= odch.n or (o.x - kot.x) ^ 2 + (o.y - kot.y) ^ 2 > 60
	if (odch.t < 4.6 and not daleko) or Mi.zajety() then return end
	if o then o.nie = true if O.gdzie == odch.n then wybuch(o.x, o.y, { PAL.papier, PAL.krem, PAL.szaryj }) wybuch(o.x, o.y + .6, { PAL.papier, PAL.pylj }) G.dzwiek("pyk") G.dzwiek("zryw", .6, 1.3) end end
	Ka.baner(`{Zl.imie(odch.n)} JOINED YOU!`, `look for your new friend in {Sf.DOM[Sf.strefa(odch.n)]:lower()}`, c(PAL.zloto)) G.dzwiek("poziom", .6)
	odch = nil cisza = 3.4
end

-- ---------- podpowiedzi dla śladu (Slad.luau) ----------
function Zl.cel(n)
	for _, k in Zl.aktywne() do
		local z = ZL[k]
		if z.na ~= n or Zl.stan(k) ~= "ma" then continue end
		local t, d = z.ile > 1 and `{z.tyt}  {Zl.ile(k)}/{z.ile}` or z.tyt, `A job for {Zl.imie(k)}.`
		local b, bd = nil, 1e9
		local function spr(x, y, h) local e = (x - kot.x) ^ 2 + (y - kot.y) ^ 2 + (Ka.widziane(x, y) and 0 or 1e6) if e < bd then b, bd = { x, y, h }, e end end
		if z.typ == "poluj" then for _, w in G.wrogowie do if w.typ == z.co and w.hp > 0 then spr(w.x, w.y, 3) end end
		elseif z.typ == "boss" then for _, w in G.wrogowie do if w.hp > 0 and w.bt and w.bt.boss then spr(w.x, w.y, 4) end end
		else local m = mam[Ka.rzeczy(n)] for _, o in m and m[k] or {} do if not o.nie and not o.po then spr(o.x, o.y, z.typ == "zbierz" and 2 or 3) end end end
		return { id = `{n}zl{k}{Zl.ile(k)}`, t = t, d = d, x = b and b[1], y = b and b[2], z = b and b[3] or 2, pomaga = n:sub(1, 5) == "kanal" }
	end
	return nil
end
-- w bazie: do kogo wrócić po nagrodę; nowe = pierwszy sąsiad z robotą (tylko dopóki gracz z żadnym nie rozmawiał)
function Zl.celB(nowe)
	if nowe and Ka.st.wie and Ka.st.wie.sasiad then return nil end
	-- st = dokąd prowadzi szlak; sx, sy, z = gdzie pokazuje strzałka: nad tabliczką kota, a gdy ma znak, to nad znakiem
	local function rada(o, t, d) return { id = "zlb" .. o.zl, t = t, d = d, x = o.st[1], y = o.st[2], sx = o.x, sy = o.y, z = o.wz + (o.bezZn and 32 or 76) / R.KZ } end
	for _, o in BAZ[O.gdzie] or {} do
		local s = Zl.stan(o.zl)
		if not nowe and s == "gotowe" then return rada(o, `GO BACK TO {Zl.imie(o.zl)}`, "The job is done! Go and take your reward.") end
		if nowe and o.wyk then return rada(o, `TALK TO {Zl.imie(o.zl)}`, "Your new neighbour has a job for you.") end
	end
	return nil
end

-- ---------- upływ czasu ----------
function Zl.zabity(typ) for _, k in Zl.aktywne() do local z = ZL[k] if z.typ == "poluj" and z.co == typ and z.na == O.gdzie and Zl.stan(k) == "ma" then postep(k) end end end
function Zl.boss(n) for _, k in Zl.aktywne() do local z = ZL[k] if z.typ == "boss" and z.na == n and Zl.stan(k) == "ma" then postep(k) end end end
function Zl.krok(dt)
	if not G then return end
	if byla ~= O.gdzie or wer ~= Ka.wersja then odswiez() end
	przeprowadzka(dt)
	local m = Ka.POZ[O.gdzie] and mam[Ka.rzeczy(O.gdzie)]
	if m then for k, l in m do if type(l) == "table" then for _, o in l do if o.zost then pilnuj(dt, O.gdzie, o) end end end end end
end
function Zl.start(x) G = x kot = x.kot napis = x.napis end
Qu.zl, Ka.poBossie = Zl, Zl.boss
return Zl
