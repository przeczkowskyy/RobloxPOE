--!native
--!optimize 2
-- Panele: ekwipunek, postać i drzewko, karty z opisem oraz przeciąganie. Okno umiejętności i czytanie tomów są w Ksiegi.luau.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po, K = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Kotek)
local Um = require(script.Parent.Umiejetnosci)
local Zn, M = require(script.Parent.Znaki), require(script.Parent.Modele)
local St = require(script.Parent.Stany)
local Ks, Sk = require(script.Parent.Ksiegi), require(script.Parent.Sklep)
local Pk, Pr = require(script.Parent.Pokaz), require(script.Parent.Premie)
local OKN = { skryt = require(script.Parent.Skrytka), targ = require(script.Parent.Targ), osci = require(script.Parent.Osci), mapa = require(script.Parent.Mapa), quest = require(script.Parent.Questy), ust = require(script.Parent.Ustawienia), teren = require(script.Parent.Teren) } -- okna z własnych modułów: skrytka, sklepy, mapa krain, zadania
local floor, max, min, abs, ceil, sin = math.floor, math.max, math.min, math.abs, math.ceil, math.sin
local Pa = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local KREM, KROP, PUSTE, PUSK, SYL = c(PAL.krem), c(PAL.kropka), c(PAL.slot), c(PAL.slotc), c(PAL.sylw)
local cTXT, cSZ, cZIE, cCZE, cNIE, cZOL = INK, c(PAL.szary), c(PAL.zielc), c(PAL.czerc), c(PAL.niebc), c(PAL.zloto)
local X = nil -- co daje gra: kot, dzwiek, upusc, napisz, dotyk
local PAN = { ekw = { a = 0, tab = "rz", str = 1, byla = { rz = 1, ["in"] = 1 } }, postac = { a = 0, otwG = {} }, drzewo = { a = 0, ox = 0, oy = 0, zo = 1 }, um = { a = 0, tab = "miecz" }, tom = { a = 0, tab = "miecz" }, skryt = { a = 0 }, targ = { a = 0 }, osci = { a = 0 }, ust = { a = 0 }, mapa = { a = 0 }, teren = { a = 0 }, quest = { a = 0 } }
local KOL = { "postac", "ekw", "um", "drzewo" }
local NRI = { ekw = 1, postac = 2, drzewo = 3, um = 4 }
local kx, ky = -1, -1
local ciag, wybrany, blad = nil, nil, nil
local przybliz -- zmiana przybliżenia mapy drzewka
local czekaT, czekaN = nil, 0 -- przeciąganie nad strzałką stron
local wlocz, nawij = nil, nil -- rzecz do kraftowania w łapie i trwająca animacja jej użycia { it, s, kr, T, w, wyn }
local S, KR = 48, 51 -- miejsce na przedmiot i krok siatki

function Pa.otwarte(n) return PAN[n].otw == true end
function Pa.cokolwiek() for _, p in PAN do if p.otw then return true end end return false end
-- otwarte drzewko zakrywa cały ekran: świata pod nim nie trzeba rysować
function Pa.pelne() local p = PAN.drzewo return p.otw == true and p.a >= 1 end
-- czy w tym prostokącie ekranu stoi jakieś okno
function Pa.zaslania(x, y, w, h) for _, p in PAN do if p.a > 0 and p.x and x < p.x + p.w and p.x < x + w and y < p.y + p.h and p.y < y + h then return true end end return false end
Pa.zajety, Pa.odsun, Pa.wDrodze = Ks.zajety, Ks.odsun, Ks.wDrodze -- kotek czyta tom; o ile pikseli kamera robi wtedy miejsce na księgę

-- ---------- rozkład ----------
-- miejsca wokół kotka: z lewej zbroja od głowy do stóp, z prawej szyja i dłonie, broń przy łapach
local ZAL = {
	helm = { 0, 0 }, zbroja = { 0, 1 }, spodnie = { 0, 2 }, buty = { 0, 3 },
	amulet = { 5, 0 }, rece = { 5, 1 }, pier1 = { 5, 2 }, pier2 = { 5, 3 }, bron1 = { 1, 0, 4 }, bron2 = { 4, 0, 4 },
}
local NAZW = { helm = "Helmet", zbroja = "Chestplate", spodnie = "Pants", buty = "Boots", amulet = "Amulet", rece = "Gloves", pier1 = "Ring", pier2 = "Ring", bron1 = "Weapon", bron2 = "Shield or second sword" }
-- drugie miejsce na broń zależy od pierwszego: do łuku kołczan, do kostura kula albo księga; w = wzór pustego miejsca
local DRUGA = { luk = { n = "Quiver", w = "kolczan" }, rozdzka = { n = "Focus or shield", w = "fokus" } }
local WZOR = { bron1 = "miecz", bron2 = "tarczad", pier1 = "pierr", pier2 = "pierr", helm = "helms", amulet = "amur", rece = "reces", zbroja = "zbrojas", spodnie = "spodnies", buty = "butys" }
local uklad = ""
-- przybliżenia mapy drzewka: promień małego heksu w pikselach
local ZOOM = { 20, 14, 9, 6 }
local ROZ = { m = .9, w = 1.2, r = 1.5, d = 1.7, t = 1.95, k = 2 }
local MAX_, MAY = Po.ZAS[1] + 5, Po.ZAS[2] + 6 -- zasięg mapy od środka, w promieniach małego heksu
-- grupy statystyk: przycisk na dole mapy zostawia w pełnych barwach tylko heksy, które je dają
local FIL = {
	{ n = "ATTACK", ik = "atk", s = { "atk", "tempo", "prza" } }, { n = "MAGIC", ik = "czar", s = { "czar", "umd", "prz" } }, { n = "CRIT", ik = "kryt", s = { "kryt", "krytm" } },
	{ n = "SPEED", ik = "szyb", s = { "szyb", "tempo", "odn" } }, { n = "HEALTH", ik = "hp", s = { "hp", "hpr", "krad" } }, { n = "DEFENSE", ik = "armor", s = { "armor", "os", "res", "blok", "unik", "kolc" } },
	{ n = "MANA", ik = "mp", s = { "mp", "mpr", "odn" } }, { n = "ELEMENTS", ik = "el", s = { "el", "ogien", "zimno", "blysk", "nogien", "nzimno", "nblysk", "podp", "roz", "por", "rogien", "rzimno", "rblysk" } }, { n = "LUCK", ik = "luck", s = { "luck", "zl" } }, { n = "ATTRIBUTES", ik = "str", s = { "str", "dex", "int", "cel" } },
}
for _, q in FIL do q.ma = {} for _, k in q.s do q.ma[k] = true end end
local PLYTY = {} -- ścieżki heksów: nazwa, barwa i kółka, z których składa się płytka pod ścieżką (x, y, promień); i = duży heks na końcu, pod = nazwa pod nim (1) albo nad nim (-1)
for i, e in Po.WEZ do
	local g = e.gal
	if g.czl and i == g.czl[#g.czl] then
		local k = {}
		for j, h in g.czl do
			local a = Po.WEZ[h]
			local ro = ROZ[a.typ] + (h == i and .75 or .6)
			if j > 1 then local b = Po.WEZ[g.czl[j - 1]] for q = 1, 2 do table.insert(k, { b.x + (a.x - b.x) * q / 3, b.y + (a.y - b.y) * q / 3, 1.35 }) end end
			table.insert(k, { a.x, a.y, ro })
		end
		table.insert(PLYTY, { x = e.x, y = e.y, n = g.n, c = g.c, i = i, czl = g.czl, k = k, pod = g.pod, ro = ROZ[e.typ] + .75, mala = g.mala, mis = e.rz ~= nil })
	end
end
local function ukladDrzewa(p)
	local r = ZOOM[p.zo]
	p.r, p.wz, p.klucz = r, {}, nil
	for i, e in Po.WEZ do p.wz[i] = { typ = "wez", id = i, hx = floor(e.x * r + .5), hy = floor(e.y * r + .5), ro = floor(r * ROZ[e.typ]) } end
	p.ex, p.ey = max(MAX_ * r, ceil(p.vw / 2)), max(MAY * r, ceil(p.vh / 2))
end
local gora = 0
local function rozloz(g)
	local wyb = PAN.ekw.wyb
	local dod = table.concat(Po.S.ch, " ")
	local k = `{O.FW} {O.FH} {g} {PAN.ekw.tab} {PAN.ekw.str} {wyb and wyb.nr} {wyb and wyb.str} {dod} {Po.otw.rz}{Po.otw["in"]} {Ks.klucz()} {OKN.skryt.klucz()} {OKN.targ.klucz()} {OKN.osci.klucz()} {OKN.mapa.klucz()} {OKN.ust.klucz()} {OKN.teren.klucz()} {Po.klasa} {Pa.nauka} {table.concat(PAN.postac.otwG, ",")} {PAN.drzewo.suma}`
	if k == uklad then return end
	uklad = k gora = g
	-- ekwipunek: na wysokim ekranie jedno pod drugim, na telefonie obok siebie
	local p = PAN.ekw
	local bok = O.FH < 515
	p.w, p.h = bok and 642 or 327, bok and 251 or 437
	p.x, p.y = O.FW - p.w - 8, max(4, min(g + O.ikonaH + 6, O.FH - p.h - 6))
	p.ex, p.ey, p.bx, p.by = 12, 38, bok and 327 or 12, bok and 66 or 275
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	for s, q in ZAL do table.insert(p.st, { typ = "eq", id = s, x = p.ex + floor(q[1] * KR), y = p.ey + q[2] * KR, w = S, h = q[3] and q[3] * KR - 3 or S }) end
	-- pod kotkiem dwie mikstury
	for i, n in { "hp", "mp" } do table.insert(p.st, { typ = "mik", id = n, kl = tostring(i), x = p.ex + (1 + i) * KR, y = p.ey + 3 * KR, w = S, h = S }) end
	-- zakładki na pasku okna: rzeczy do noszenia i cała reszta
	table.insert(p.st, { typ = "zakl", id = "rz", n = "Items", x = 148, y = 5, w = 66, h = 22 })
	table.insert(p.st, { typ = "zakl", id = "in", n = "Others", x = 216, y = 5, w = 74, h = 22 })
	if wyb and wyb.cel then
		-- igła: z lewej wybrany przedmiot, z prawej jego ulepszenia, klika się to, które ma zniknąć
		table.insert(p.st, { typ = "cel", id = 1, x = p.bx, y = p.by + KR, w = S, h = S })
		for i in wyb.bon do table.insert(p.st, { typ = "ul", id = i, x = p.bx + KR, y = p.by + (i - 1) * 30, w = 5 * KR - 3, h = 30 }) end -- pole kliknięcia bez szpar, rysunek o 2 px niższy
	elseif wyb then
		-- włóczka w łapie: zamiast zawartości Others widać rzeczy z całego plecaka, które ona ulepszy
		for i = 1, Po.STR do table.insert(p.st, { typ = wyb.lista[(wyb.str - 1) * Po.STR + i] and "pl" or "pus", id = wyb.lista[(wyb.str - 1) * Po.STR + i] or i, x = p.bx + (i - 1) % 6 * KR, y = p.by + (i - 1) // 6 * KR, w = S, h = S }) end
	else
		-- strona jeszcze nieodblokowana: przygaszone miejsca i przycisk z ceną
		local zam = p.str > Po.otw[p.tab]
		if zam then table.insert(p.st, { typ = "kup", id = p.tab .. p.str, x = p.bx + 41, y = p.by + 85, w = 220, h = 32 }) end
		for i = 1, Po.STR do table.insert(p.st, { typ = zam and "zam" or p.tab == "rz" and "pl" or "in", id = (p.str - 1) * Po.STR + i, x = p.bx + (i - 1) % 6 * KR, y = p.by + (i - 1) // 6 * KR, w = S, h = S }) end
	end
	-- pasek stron: strzałki po bokach, w środku numery
	if not wyb and Po.STRONY[p.tab] > 1 or wyb and not wyb.cel and #wyb.lista > Po.STR then
		table.insert(p.st, { typ = "strz", id = -1, x = p.bx, y = p.by - 27, w = S, h = 23 })
		table.insert(p.st, { typ = "strz", id = 1, x = p.bx + 5 * KR, y = p.by - 27, w = S, h = 23 })
	end
	if not wyb and Po.STRONY[p.tab] > 1 then
		local n = Po.STRONY[p.tab]
		local w = (4 * KR - 5 - 2 * (n - 1)) // n
		for i = 1, n do table.insert(p.st, { typ = "nrs", id = i, x = p.bx + KR + 1 + (i - 1) * (w + 2), y = p.by - 27, w = w, h = 23 }) end
	end
	-- postać: pod sercami, a gdy brak miejsca, obok nich
	p = PAN.postac
	-- trzy cechy, a pod nimi grupy: kliknięta rozwija listę w dwóch kolumnach (na telefonie w trzech); gdy brakuje miejsca, zwija się ta otwarta najdawniej
	local niski = O.FH < 480
	local kol = niski and 3 or 2
	local kw = min(niski and 214 or 246, (O.FW - 22) // kol)
	local gh, gy0 = niski and 21 or 25, niski and 154 or 162
	local ile = {}
	for i, q in Pr.GRS do local l = table.clone(q.s) for _, k in q.ch or {} do if table.find(Po.S.ch, k) then table.insert(l, k) end end ile[i] = l end
	local function wys() local h = gy0 + #Pr.GRS * gh + 7 for _, i in p.otwG do h += ceil(#ile[i] / kol) * 17 + 4 end return h end
	-- miejsce okna liczy się dla najdłuższej z grup, więc przy rozwijaniu okno stoi, gdzie stało
	local naj = 0 for _, l in ile do naj = max(naj, ceil(#l / kol)) end
	naj = gy0 + #Pr.GRS * gh + 7 + naj * 17 + 4
	p.w = 14 + kol * kw
	p.x, p.y = 8, g + O.serceH + O.flH + 8
	if p.y + naj > O.FH - 4 then p.x, p.y = min(3 * O.serceW + 28, O.FW - p.w - 4), max(4, min(g, O.FH - naj - 4)) end
	while #p.otwG > 1 and p.y + wys() > O.FH - 4 do table.remove(p.otwG, 1) end
	p.h = wys()
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	local cw = (p.w - 16) // 3
	for i, k_ in Rz.CECHY do table.insert(p.st, { typ = "stat", cecha = true, id = k_, x = 8 + (i - 1) * cw, y = 118, w = cw - (i < 3 and 4 or 0), h = niski and 32 or 38 }) end
	local y = gy0
	for i, l in ile do
		table.insert(p.st, { typ = "grupa", id = i, x = 8, y = y, w = p.w - 16, h = gh - 3, otw = table.find(p.otwG, i) ~= nil }) y += gh
		if table.find(p.otwG, i) then
			local wk = ceil(#l / kol)
			for j, s in l do table.insert(p.st, { typ = "stat", id = s, nr = (j - 1) % wk, x = 8 + (j - 1) // wk * kw, y = y + (j - 1) % wk * 17, w = kw - 2, h = 17 }) end
			y += wk * 17 + 4
		end
	end
	Ks.rozloz(g)
	-- drzewko: mapa na cały ekran, a pasek z punktami obok przycisków Robloxa; przesuwa się ją i przybliża.
	-- Okno zakrywa wszystko, więc gra nie rysuje wtedy świata (Pa.pelne)
	p = PAN.drzewo
	p.x, p.y, p.w, p.h = 0, 0, O.FW, O.FH
	local hh = max(36, g - 2)
	local pas = hh > 52 and 0 or hh -- na telefonie nie ma paska: mapa sięga samej góry, a przyciski leżą na niej
	p.vx, p.vy, p.vw, p.vh, p.hh = 0, pas, O.FW, O.FH - pas, hh
	local T = X.gorny()
	p.lewa, p.prawa, p.eh = ceil(T.Min.X / O.sk) + 6, min(O.FW, floor(T.Max.X / O.sk)) - 6, hh > 52 and 40 or 26
	local ey = (hh - 4 - p.eh) // 2 + 1
	p.st = { { typ = "x", x = p.prawa - p.eh, y = ey, w = p.eh, h = p.eh }, { typ = "cofnij", x = p.prawa - p.eh - 90, y = ey, w = 80, h = p.eh } }
	local zh = X.dotyk and 36 or 26
	local bw_ = O.dlN("BONUSES", 2) + 14
	p.przy = { x = p.prawa - p.eh - 98 - bw_, y = ey, w = bw_, h = p.eh } -- otwiera listę wszystkich premii i wad
	for i = 1, 2 do table.insert(p.st, { typ = "zoom", id = i == 1 and -1 or 1, x = O.FW - 2 * (zh + 10) - 4 + (i - 1) * (zh + 8), y = O.FH - zh - 10, w = zh + 4, h = zh }) end
	-- filtry: pełne przyciski, a gdy brakuje miejsca, same znaki
	if Po.klasa and not Pa.nauka then
		local sz = 0 for _, q in FIL do sz += O.dlN(q.n, 1) + 32 end
		local same = sz > O.FW - 2 * (zh + 10) - 24
		local x = 8
		for i, q in FIL do local w = same and zh + 6 or O.dlN(q.n, 1) + 28 table.insert(p.st, { typ = "filtr", id = i, x = x, y = O.FH - zh - 10, w = w, h = zh, same = same }) x += w + 4 end
	else p.fil = nil end
	if Po.klasa and not Pa.nauka then
		p.przy.typ = "suma" table.insert(p.st, p.przy)
		if p.suma then
			-- na szerokim ekranie lista stoi z prawej, na telefonie zajmuje prawą połowę; jest pierwsza, żeby mysz nie trafiała w heksy pod nią
			local w = min(396, O.FW - 12)
			local y = max(p.hh + 2, 6)
			p.lista = { typ = "lista", x = O.FW - w - 6, y = y, w = w, h = O.FH - y - zh - 18 }
			table.insert(p.st, 1, p.lista) table.insert(p.st, 1, { typ = "sumax", x = p.lista.x + w - 27, y = y + 5, w = 21, h = 21 })
		end
	else p.suma = nil end
	p.gora = {} for _, s in p.st do if s.typ == "x" then p.gora[1] = s elseif s.typ == "cofnij" then p.gora[2] = s elseif s.typ == "zoom" then p.gora[3] = s end end
	if not p.zo0 then p.zo0 = true if O.FH < 480 then p.zo = 2 end end -- na telefonie od razu widać więcej
	ukladDrzewa(p)
	p.cx, p.cy = p.cx or 0, p.cy or 0
	for n, m in OKN do m.rozloz(PAN[n], g, PAN.ekw) for _, s in PAN[n].st do s.okno = n end end
end
local function naMapie(p, s) return p.x + p.vx + p.vw // 2 + s.hx - floor(p.ox + .5), p.y + p.vy + p.vh // 2 + s.hy - floor(p.oy + .5) end
local function nachodza(a, b) return a.x < b.x + b.w and b.x < a.x + a.w and a.y < b.y + b.h and b.y < a.y + a.h end
local kolStat, tekstK, jasny
-- skutek użytej rzeczy pojawia się w chwili "zac" animacji (albo od razu, gdy ktoś zamknie okno wcześniej)
local function skonczNawijanie()
	local q = nawij
	if not q or q.wyn then return end
	local it, byl = q.it, q.it.jak
	local rz, l = nil, {}
	local function linia(b, t) table.insert(l, { z = b[1], t = t or Rz.opis(b[1], b[2]):upper(), k = jasny(b[1]) }) end
	local w = { l = l }
	if q.kr == "wlo" then
		local b = Rz.ulepsz(it) rz = Rz.JAK[it.jak]
		w.t = it.jak > byl and rz.n:upper() .. "!" or b[2] >= Rz.zakres(it.d, b[1])[2] and "MAX ROLL!" or nil
		w.k = it.jak > byl and c(rz.c) or cZOL
		linia(b)
	elseif q.kr == "styl" then
		local b = Rz.styl(it, q.wd) rz = Rz.JAK[it.jak]
		w.t, w.k = it.jak > byl and rz.n:upper() .. "!" or b[2] >= Rz.zakres(it.d, b[1])[2] and "MAX ROLL!" or nil, it.jak > byl and c(rz.c) or cZOL
		linia(b)
	elseif q.kr == "tecza" then w.t, w.tecza = "RAINBOW!", true linia(Rz.tecza(it))
	elseif q.kr == "igla" then
		local b = Rz.wypruj(it, q.nr) rz = Rz.JAK[it.jak]
		w.t, w.k = it.jak < byl and `NOW {rz.n:upper()}` or "UNPICKED!", c(rz.c)
		table.insert(l, { z = b[1], t = "-" .. Rz.NAZ[b[1]]:gsub("^[%% ]+", ""):upper(), k = c(PAL.szaryj) })
	elseif q.kr == "kosc" then
		rz = nil for _, b in Rz.rzut(it, q.rzut) do linia(b) end
		rz = Rz.JAK[it.jak]
		w.t, w.k = rz.n:upper() .. "!", c(rz.c)
	elseif q.kr == "runa" then
		w.t, w.k = q.nr and "RUNE REPLACED!" or "RUNE SET!", c(Rz.JAK[q.jak].c)
		linia(Rz.runa(it, q.wd.id, q.nr)) rz = Rz.JAK[q.jak]
	elseif q.kr == "gniazdo" then
		local n = Rz.gniazdo(it)
		w.t, w.k = "NEW RUNE SLOT!", cZOL
		table.insert(l, { z = "runa", t = n == 1 and "1 RUNE SLOT" or n .. " RUNE SLOTS", k = PAP })
	else
		local t, b = Rz.chaos(it)
		q.los = t w.chaos = true w.k = c(PAL.chaosj)
		if t == "slot" then w.t = "CHAOS POWER!" linia(b)
		elseif t == "gniazdo" then w.t = "CHAOS SLOT!" table.insert(l, { z = "runa", t = it.gn == 1 and "1 RUNE SLOT" or it.gn .. " RUNE SLOTS", k = PAP })
		elseif t == "moc" then w.t = "DOUBLED!" linia(b)
		elseif t == "mieszanka" then w.t = "RESHUFFLED!" for _, e in it.bon do linia(e) end
		elseif t == "klatwa" then w.t, w.k = "CURSED!", c(PAL.czerj) linia(b)
		else w.t, w.k = "SEALED!", c(PAL.szaryj) table.insert(l, { z = "zamek", t = "NO MORE UPGRADES", k = c(PAL.szaryj) }) end
	end
	w.ram = w.chaos and PAL.chaos or (rz or Rz.JAK[it.jak]).ram
	q.wyn, q.awans = w, it.jak > byl
	Po.licz()
	X.dzwiek(q.kr == "chaos" and "chaos" or q.kr == "kosc" and "zaloz" or "zaciska")
	if q.kr == "tecza" or q.awans or q.los == "slot" or q.los == "gniazdo" or q.los == "moc" or q.kr == "gniazdo" then X.dzwiek("wezel") end
	if q.kr == "tecza" or it.jak == 4 and q.awans then X.dzwiek("poziom", .6) end
	if q.los == "klatwa" then X.dzwiek("pada", .7) elseif q.los == "pieczec" then X.dzwiek("blokz", 1, .8) end
end
function Pa.przelacz(n)
	-- otwarta księga najpierw się zamyka; póki kotek się uczy, okna czekają
	if Ks.zajety() then Ks.zamknij() if Ks.zajety() then return end end
	local p = PAN[n]
	if n == "teren" and not p.otw and not OKN.teren.wolno() then X.dzwiek("nie") return end
	skonczNawijanie()
	nawij, wlocz, PAN.ekw.wyb = nil, nil, nil
	p.otw = not p.otw
	if n == "drzewo" and p.otw then Pa.nowe = false end
	ciag, wybrany = nil, nil
	if n == "um" and p.otw then p.tab = Um.bron() or p.tab end
	if p.otw then for m, q in PAN do if m ~= n and q.otw and nachodza(p, q) then q.otw = false end end
	elseif n == "ekw" then PAN.skryt.otw, PAN.targ.otw, PAN.osci.otw = false, false, false -- skrytka i sklep bez plecaka na nic się nie przydadzą
	elseif p.zEkw then PAN.ekw.otw = false end
	p.zEkw = nil
	X.dzwiek(n == "skryt" and (p.otw and "karton" or "kartonz") or (n == "mapa" or n == "teren") and "mapa" or n == "quest" and p.otw and "kartka" or p.otw and "otworz" or "zamknij")
end
-- okno otwierane w świecie gry (skrytka, sklep, mapa); obok skrytki i sklepu od razu staje plecak, o ile oba się mieszczą
function Pa.otworz(n)
	if Ks.zajety() then return false end
	uklad = "" rozloz(gora)
	if PAN[n].otw then return true end
	local byl = PAN.ekw.otw
	Pa.przelacz(n)
	if (n == "skryt" or n == "targ" or n == "osci") and not nachodza(PAN[n], PAN.ekw) then PAN.ekw.otw = true PAN[n].zEkw = not byl end
	return true
end
-- strzałka nauki: miejsce, w które trzeba teraz kliknąć; co = "zaloz" (it = rzecz), "wlo", "tom" (it = numer tomu), "klasa" albo "punkt" (it = heks); trzeci wynik: strzałka pokazuje w górę
local GDZ = { zaloz = { "ekw", 2 }, wlo = { "ekw", 2 }, tom = { "um", 3 }, klasa = { "drzewo", 4 }, punkt = { "drzewo", 4 } }
function Pa.wskaz(co, it)
	if nawij then return nil end
	local function przy(p, s) return p.x + s.x + s.w // 2, p.y + s.y + 4, false end
	if Ks.zajety() then
		local p = PAN.tom
		if not p.otw or p.a < .9 then return nil end
		local w, lv = Ks.wybrana()
		for _, s in p.st do
			if w then if s.typ == "ok" then return przy(p, s) end
			elseif s.typ == "uk" then local id = Ks.umie(s) local k = Um.co(id, lv) if not Um.L[id].pas and (k == "nowa" or k == "ulepsz") then return przy(p, s) end end
		end
		return nil
	end
	local n = GDZ[co][1]
	local p = PAN[n]
	if not p.otw then local x, y = Pa.przycisk(GDZ[co][2]) return x + O.ikonaW // 2, y + O.ikonaH + 6, true end
	if p.a < .9 then return nil end
	local function znajdz(typ, id) for _, s in p.st do if s.typ == typ and (id == nil or s.id == id) then return s end end return nil end
	local s = nil
	if co == "zaloz" then
		local nr = table.find(Po.plecak, it)
		for i = 1, Po.ILE do if Po.plecak[i] == it then nr = i break end end
		if not nr then return nil end
		if p.tab ~= "rz" then s = znajdz("zakl", "rz") elseif p.str ~= (nr - 1) // Po.STR + 1 then s = znajdz("nrs", (nr - 1) // Po.STR + 1) else s = znajdz("pl", nr) end
	elseif co == "wlo" then
		local w = p.wyb
		if w and w.co then
			for _, m in { "helm", "bron1", "zbroja", "spodnie", "buty", "rece" } do local q = Po.eq[m] if q and Rz.moze(q, w.co) then s = znajdz("eq", m) break end end
			s = s or znajdz("pl", w.lista[1])
		elseif p.tab ~= "in" then s = znajdz("zakl", "in")
		else for i = 1, Po.STR do local q = Po.inne[i] if q and q.d.wlo then s = znajdz("in", i) break end end end
	elseif co == "tom" then
		local x, y = Ks.wsk()
		if x then return x, y, false end
		s = znajdz("tom", it)
	elseif it and p.wz[it] then
		local x, y = naMapie(p, p.wz[it])
		return math.clamp(x, p.x + 30, p.x + p.w - 30), math.clamp(y + p.wz[it].ro + 4, p.y + 70, p.y + p.h - 50), true -- od dołu, żeby nie zasłaniać nazwy nad heksem
	end
	if s then return przy(p, s) end
	return nil
end
-- mapa drzewka staje tak, żeby wskazany heks był na środku
function Pa.naHeks(i)
	local p = PAN.drzewo
	if not (p.wz and p.wz[i]) then return end
	p.cx, p.cy = p.wz[i].hx, p.wz[i].hy
	if Po.klasa or not Po.WEZ[i].kl then return end
	-- wybór klasy: na środku stoją wszystkie trzy naraz, trochę niżej, bo u góry jest napis
	local x, g, d, n = 0, 1e9, -1e9, 0
	for j, w in p.wz do if Po.WEZ[j].kl then x += w.hx n += 1 g, d = min(g, w.hy), max(d, w.hy) end end
	p.cx, p.cy = x / n, (g + d) / 2 - ((p.vh or 400) > 330 and 27 or -12)
end
-- telefon: w drzewku otwarta jest karta heksa (podpowiedź z lekcji ustępuje jej miejsca)
function Pa.kartaHeksa() return X.dotyk and wybrany ~= nil and wybrany.typ == "wez" and PAN.drzewo.otw end
function Pa.zamknij(n) if PAN[n].otw then Pa.przelacz(n) end end
function Pa.zamknijWszystko() Ks.menu(nil) for _, p in PAN do p.otw = false p.zEkw = nil end ciag, wybrany, wlocz, nawij, PAN.ekw.wyb = nil, nil, nil, nil, nil end
-- zmiana zakładki albo strony; bez numeru wraca strona, na której zakładka była ostatnio
local function strona(n, tab, cicho)
	local p = PAN.ekw
	tab = tab or p.tab
	n = math.clamp(n or p.byla[tab], 1, Po.STRONY[tab])
	if p.str == n and p.tab == tab then return end
	p.tab, p.str = tab, n
	if n <= Po.otw[tab] then p.byla[tab] = n end
	skonczNawijanie()
	nawij, wybrany, p.wyb = nil, nil, nil
	rozloz(gora)
	if not cicho then X.dzwiek("klik") end
end
-- strzałka albo kółko: następna strona tego, co właśnie widać
local function dalej(d)
	local w = PAN.ekw.wyb
	if not w then
		-- przewijają się strony odblokowane i jedna następna, żeby było widać, że można ją dokupić
		local p = PAN.ekw
		strona((p.str + d - 1) % min(Po.STRONY[p.tab], Po.otw[p.tab] + 1) + 1)
		return
	end
	local ile = max(1, ceil(#w.lista / Po.STR))
	if ile > 1 then w.str = (w.str + d - 1) % ile + 1 rozloz(gora) X.dzwiek("klik") end
end
-- na których stronach leży coś, co spełnia warunek
local function naStronach(f)
	local t, g_ = {}, PAN.ekw.tab == "rz" and Po.plecak or Po.inne
	for i = 1, Po.ILE do local it = g_[i] if it and f(it) then t[(i - 1) // Po.STR + 1] = true end end
	return t
end
local function przycisk(i) return O.FW - (5 - i) * O.ikonaW - 6, gora end
Pa.przycisk = przycisk
-- ---------- podniesiony łup ----------
local skok, wpisy, blyski = {}, {}, {} -- podskakujące przyciski, lista ostatnio podniesionych rzeczy, błyski na miejscach w oknie
local otwiera = 0 -- jak długo plecak ma jeszcze uchyloną klapę
-- dokąd leci podniesiona rzecz: w otwartym oknie na swoje miejsce, inaczej do przycisku plecaka (tom: do przycisku umiejętności); drugi wynik mówi, w które miejsce
local function gdzieLeci(it)
	local n, typ, nr = "ekw", it.tom and "tom" or it.ile and "in" or "pl", nil
	if it.tom then n, nr = "um", #Um.tomy
	else
		local l = it.ile and Po.inne or Po.plecak
		for i = 1, Po.ILE do local q = l[i] if q and (q == it or it.ile and q.id == it.id) then nr = i if q == it then break end end end
	end
	local p = n == "ekw" and PAN.skryt.otw and PAN.skryt.waski and PAN.skryt or PAN[n] -- na wąskim ekranie plecak widać w oknie skrytki
	if p.otw and p.a > .9 and nr then
		local zak, tab = typ == "in" and "in" or "rz", PAN.ekw.tab
		for _, s in p.st do
			if n == "um" and s.typ == "tom" and s.id == nr or n == "ekw" and tab == zak and s.typ == typ and s.id == nr then return p.x + s.x + s.w // 2, p.y + s.y + s.h // 2, n, s, p end
		end
		-- na innej stronie albo w drugiej zakładce: leci do jej numeru albo nazwy
		if n == "ekw" then for _, s in p.st do if tab == zak and s.typ == "nrs" and s.id == (nr - 1) // Po.STR + 1 or tab ~= zak and s.typ == "zakl" and s.id == zak then return p.x + s.x + s.w // 2, p.y + s.y + s.h // 2, n, s, p end end end
	end
	local x, y = przycisk(n == "um" and 3 or 2)
	return x + O.ikonaW // 2, y + O.ikonaH // 2, n, nil
end
function Pa.cel(it)
	local x, y, n, s = gdzieLeci(it)
	if n == "ekw" and not s then otwiera = .1 end
	return x, y
end
-- rzecz doleciała: błysk na jej miejscu albo podskok przycisku i wpis pod nim
function Pa.wpadlo(it, t, jak)
	local _, _, n, s, p = gdzieLeci(it)
	local k = Rz.JAK[jak]
	if s then table.insert(blyski, { p = p, s = s, w = 0, k = c(k.c) })
	else
		skok[n] = { t = 0, k = c(k.c), duzo = jak ~= 1 and jak ~= 6 }
		table.insert(wpisy, { t = "+" .. t, k = c(k.c), w = 0 })
		if #wpisy > 5 then table.remove(wpisy, 1) end
	end
end

-- co jest pod punktem (piksele obrazu)
local function pod(x, y)
	for _, n in { "tom", "ust", "drzewo", "quest", "teren", "mapa", "osci", "targ", "skryt", "um", "ekw", "postac" } do
		local p = PAN[n]
		if p.otw and x >= p.x and x < p.x + p.w and y >= p.y and y < p.y + p.h then
			local X_, Y_ = x - p.x, y - p.y
			if n == "drzewo" and p.wybor then local s = Pr.podWyb(p, x, y) if s then return n, s end end
			for _, s in p.st do
				if X_ >= s.x and X_ < s.x + s.w and Y_ >= s.y and Y_ < s.y + s.h then return n, s end
			end
			if n == "drzewo" and X_ >= p.vx and X_ < p.vx + p.vw and Y_ >= p.vy and Y_ < p.vy + p.vh then
				for _, s in p.wz do
					local hx, hy = naMapie(p, s)
					local dx, dy = abs(x - hx), abs(y - hy)
					if max(dx, dx * .5 + dy * .866) < s.ro * .866 then return n, s end
				end
				return n, { typ = "mapa" }
			end
			return n, nil
		end
	end
	for i = 1, 4 do local bx, by = przycisk(i) if x >= bx and x < bx + O.ikonaW and y >= by and y < by + O.ikonaH then return "menu", { typ = "menu", id = KOL[i] } end end
	local ux, uy = OKN.ust.gdziePrzycisk(gora)
	if x >= ux - 2 and x < ux + OKN.ust.BOK + 2 and y >= uy - 2 and y < uy + OKN.ust.BOK + 2 then return "menu", { typ = "menu", id = "ust" } end
	local q = OKN.quest.podGuzikiem(x, y)
	if q then return "quest", q end
	if OKN.teren.wolno() and require(script.Parent.Minimapa).pod(x, y) then return "menu", { typ = "menu", id = "teren" } end
	return nil, nil
end
function Pa.nad(x, y) return pod(x, y) ~= nil end
local function rzecz(s) return s and (s.typ == "eq" and Po.eq[s.id] or s.typ == "pl" and Po.plecak[s.id] or s.typ == "in" and Po.inne[s.id] or s.typ == "st" and Po.skrytka[s.id]) or nil end
local function brzmi(d) X.dzwiek(d.dmg and "bron" or "zaloz") end
-- czas animacji (sekundy): kreci = koniec ruchu, zac = skutek, wroc = powrót do Others, napis i koniec = jak długo widać tabliczkę i kartę
local NAW = {
	wlo = { kreci = .85, zac = 1.02, wroc = 1.6, napis = 2.7, koniec = 4.6 }, styl = { kreci = .95, zac = 1.12, wroc = 1.8, napis = 2.9, koniec = 4.8 }, tecza = { kreci = 1.15, zac = 1.35, wroc = 2.2, napis = 3.3, koniec = 5.2 }, chaos = { kreci = 1.35, zac = 1.6, wroc = 2.7, napis = 4, koniec = 5.8 },
	kosc = { kreci = 1.2, zac = 1.5, wroc = 2.3, napis = 4, koniec = 5.8 }, igla = { kreci = .28, zac = 1.05, wroc = 1.75, napis = 2.8, koniec = 4.6 },
	runa = { kreci = .6, zac = .8, wroc = 1.4, napis = 2.6, koniec = 4.4 }, gniazdo = { kreci = 1, zac = 1.15, wroc = 1.8, napis = 2.9, koniec = 4.6 },
}
local function wynik(ok, powod, it)
	if ok then if it then brzmi(it.d) end
	elseif powod then blad = { t = powod, w = 0 } X.dzwiek("nie") end
end
local function nie(t, p) blad = { t = t, w = 0, p = p, c = p and PAL.czerj } X.dzwiek("nie") end
local function dobrze(t, p, w) blad = { t = t, w = w or -.6, c = PAL.zielj, p = p } end
-- kupno ze Sklepu: strona ekwipunku albo piąte miejsce na umiejętność
local function kup(k)
	local ok, czemu = Sk.kup(k, X.kot)
	if not ok then if czemu then nie(czemu) end return end
	X.dzwiek("wezel") X.dzwiek("poziom", .5, 1.15)
	dobrze("UNLOCKED!", Sk.L[k].skr and PAN.skryt or k == "slot5" and PAN.um or PAN.ekw)
	if Sk.L[k].skr then PAN.skryt.kupione = 0 end
	if Sk.L[k].tab then PAN.ekw.byla[Sk.L[k].tab] = Sk.L[k].str PAN.ekw.kupione = 0 end
	uklad = "" rozloz(gora)
end
local nrWyb = 0
-- rzecz w na przedmiot it: jedna sztuka od razu znika, a skutek przychodzi w połowie animacji; nr = które ulepszenie wypruwa igła
local function nawin(w, it, s, nr)
	wybrany = nil
	local ok, czemu = Rz.moze(it, w)
	if not ok then blad = { t = czemu or "NOT HERE", w = 0 } X.dzwiek("nie") return end
	local kr = w.d.kr
	if kr == "igla" and not nr then
		nrWyb += 1
		wlocz = { it = w }
		PAN.ekw.wyb = { nr = nrWyb, lista = {}, str = 1, co = w, cel = it, bon = table.clone(it.bon) }
		rozloz(gora) X.dzwiek("klik")
		return
	end
	if kr == "runa" and not nr and #(it.run or {}) >= it.gn then
		-- wszystkie miejsca zajęte: gracz wskazuje, która runa ma ustąpić
		nrWyb += 1
		wlocz = { it = w }
		PAN.ekw.wyb = { nr = nrWyb, lista = {}, str = 1, co = w, cel = it, bon = Rz.Ru.premie(it) }
		rozloz(gora) X.dzwiek("klik")
		return
	end
	wlocz = nil
	skonczNawijanie()
	Po.zuzyj(w, 1)
	if w.d.m == "klebek" then OKN.quest.zdarzenie("wlo") end
	nawij = { it = it, s = s, kr = kr, T = NAW[kr], jak = kr == "igla" and Rz.KOLEJ[nr] or w.d.jak, wd = w.d, nr = nr, w = 0, mx = kx, my = ky, wyb = PAN.ekw.wyb, rzut = kr == "kosc" and Rz.oczka() or nil }
	if kr == "kosc" then X.dzwiek("rzut", .8) elseif kr == "runa" then X.dzwiek("rzut", .6, 1.2) elseif kr == "gniazdo" then X.dzwiek("zaciska", .7, .8) elseif kr == "igla" then X.dzwiek("rzut", .7, 1.4) else X.dzwiek("nawija") if kr == "chaos" then X.dzwiek("grom", .5, .6) end end
end
-- trzy kłębki zwijają się w jeden lepszy: przycisk na górze stosu, gdy jest ich dość
local ZW = 21 -- wysokość tego przycisku
local function zwija(s, y)
	local it = s and s.typ == "in" and Po.inne[s.id]
	return it and Rz.lepsza(it.d) and it.ile >= 3 and (not y or y - PAN.ekw.y - s.y < ZW) and it or nil
end
local function zwin(w)
	local id = Rz.lepsza(w.d)
	Po.zuzyj(w, 3)
	local nowa = Rz.nowy(id, 1)
	if not Po.dodaj(nowa) then X.upusc(nowa) end
	X.dzwiek("nawija") X.dzwiek("wezel")
	for _, q in PAN.ekw.st do if q.typ == "in" and Po.inne[q.id] and Po.inne[q.id].id == id then PAN.ekw.blysk = { s = q, w = 0, k = nowa.jak } end end
end
-- włóczka idzie w łapę: zakładka zostaje na Others, a siatka pokazuje rzeczy z plecaka, które ta włóczka ulepszy
local function chwycWloczke(it)
	wlocz, wybrany = { it = it }, nil
	local l = {}
	for i = 1, Po.ILE do local r = Po.plecak[i] if r and Rz.moze(r, it) then table.insert(l, i) end end
	nrWyb += 1
	PAN.ekw.wyb = { nr = nrWyb, lista = l, str = 1, co = it }
	rozloz(gora)
	X.dzwiek("wez")
end
local function puscWloczke()
	wlocz, PAN.ekw.wyb = nil, nil
	rozloz(gora)
	X.dzwiek("klik")
end
local function szybko(s)
	local it = rzecz(s)
	if not it then return end
	if it.d.kr then chwycWloczke(it) return end
	local ok, powod
	if s.typ == "pl" then ok, powod = Po.zaloz(s.id)
	else
		-- zdjęta rzecz trafia na oglądaną stronę, a gdy jest pełna, okno przechodzi tam, gdzie znalazło się miejsce
		local p, j = PAN.ekw, nil
		for i = (p.byla.rz - 1) * Po.STR + 1, p.byla.rz * Po.STR do if not Po.plecak[i] then j = i break end end
		j = j or Po.wolny()
		ok, powod = Po.zdejmij(s.id, j)
		if ok then strona((j - 1) // Po.STR + 1, "rz", true) end
	end
	wynik(ok, powod, it)
	wybrany = nil
end
function Pa.wcisk(x, y, prawy)
	kx, ky = x, y
	local n, s = pod(x, y)
	if nawij and nawij.w < nawij.T.wroc and n == "ekw" then return true end -- póki nitka się nawija, rzeczy leżą spokojnie
	if wlocz then
		local w, it = wlocz.it, n == "ekw" and rzecz(s) or nil
		local wyb = PAN.ekw.wyb
		if wyb and wyb.cel then
			if s and s.typ == "ul" and not prawy then nawin(w, wyb.cel, { x = PAN.ekw.bx, y = PAN.ekw.by + KR, w = S, h = S }, s.id) return true end
			puscWloczke() if not (s and (s.typ == "x" or s.typ == "menu" or s.typ == "zakl")) then return true end
		elseif s and not prawy and s.typ == "strz" then -- z włóczką w łapie wolno przewijać
		elseif it and it.d.kr and it ~= w then chwycWloczke(it) return true
		elseif prawy or not it or it == w then puscWloczke() if not (s and (s.typ == "x" or s.typ == "menu" or s.typ == "zakl")) then return true end
		else nawin(w, it, s) return true end
	end
	if Ks.wcisk(n, s, x, y, prawy) then wybrany = nil return true end
	if s and OKN[n] and OKN[n].wcisk(s, prawy) then return true end
	if not n then wybrany = nil return false end
	if not s then wybrany = nil return true end
	if s.typ ~= "wez" and s.typ ~= "mapa" then PAN.drzewo.pewny = nil end
	if s.typ == "wybt" then return true end
	if s.typ == "wybc" then
		if not prawy then Po.wybierzCe(PAN.drzewo.wybor.l, s.id) PAN.drzewo.wybor = nil wybrany = nil X.dzwiek("wezel") end
		return true
	end
	PAN.drzewo.wybor = nil -- kliknięcie obok zostawia to, co jest
	if s.typ == "menu" or s.typ == "x" then if not prawy then Pa.przelacz(s.typ == "x" and n or s.id) end
	elseif s.typ == "cofnij" then if Po.cofnij() > 0 then X.dzwiek("zamknij") end
	elseif s.typ == "zoom" then if not prawy then przybliz(PAN.drzewo.zo + s.id, 0, 0) end
	elseif s.typ == "filtr" then if not prawy then PAN.drzewo.fil = PAN.drzewo.fil ~= s.id and s.id or nil wybrany = nil X.dzwiek("klik") end
	elseif s.typ == "wez" or s.typ == "mapa" then
		if not prawy then ciag = { s = s, x = x, y = y, ruch = false, mapa = true, ox = PAN.drzewo.ox, oy = PAN.drzewo.oy } end
	elseif s.typ == "zakl" then if not prawy then strona(nil, s.id) end
	elseif s.typ == "strz" then if not prawy then dalej(s.id) end
	elseif s.typ == "nrs" then if not prawy then strona(s.id) end
	elseif not prawy and zwija(s, y) then wybrany = nil zwin(zwija(s))
	elseif s.typ == "zak" then PAN.um.tab = s.id wybrany = nil X.dzwiek("klik")
	elseif s.typ == "kup" then if not prawy then kup(s.id) end
	elseif s.typ == "tom" then
		-- prawy przycisk (albo dotknięcie) pokazuje OPEN, przeciągnięcie poza okno wyrzuca tom
		wybrany = nil
		local lv = Um.tomy[s.id]
		if not lv then return true end
		if prawy then Ks.menu(s) else ciag = { s = s, it = Um.rzecz(lv), x = x, y = y, ruch = false } end
	elseif s.typ == "sk" or s.typ == "slot" then
		local id = Ks.umie(s)
		if s.typ == "slot" and s.id > Po.S.sloty then wybrany = nil if not prawy then kup("slot5") end
		elseif not id then wybrany = nil
		elseif prawy then if s.typ == "slot" then Um.wyjmij(id) X.dzwiek("wez") end
		else ciag = { s = s, it = { um = id, id = "u_" .. id }, x = x, y = y, ruch = false, stoi = s.typ == "sk" and (not Um.zna[id] or Um.L[id].pas ~= nil) } end
	elseif s.typ == "stat" then wybrany = s
	elseif s.typ == "grupa" then
		if not prawy then
			local l, i = PAN.postac.otwG, nil
			i = table.find(l, s.id)
			if i then table.remove(l, i) else table.insert(l, s.id) end
			wybrany = nil X.dzwiek("klik")
		end
	elseif s.typ == "suma" or s.typ == "sumax" then if not prawy then -- mapa odsuwa się w lewo, żeby lista jej nie zasłaniała
		local d = PAN.drzewo
		d.suma = not d.suma or nil d.sy = 0 wybrany = nil X.dzwiek("klik")
		if O.FW > 900 then d.cx = d.ox + (d.suma and 200 or -200) d.cy = d.oy end
	end
	elseif s.typ == "lista" then wybrany = nil if not prawy then ciag = { s = s, x = x, y = y, lista = PAN.drzewo.sy or 0, stoi = true } end
	elseif s.typ == "mik" then if X.dotyk and not (wybrany and wybrany.typ == "mik" and wybrany.id == s.id) then wybrany = s else X.pij(s.id) end
	elseif rzecz(s) then
		if prawy and PAN.skryt.otw and (s.typ == "st" or PAN.skryt.waski) then wybrany = nil OKN.skryt.przenies(s) elseif prawy then szybko(s) else ciag = { s = s, it = rzecz(s), x = x, y = y, ruch = false } end
	else wybrany = nil end
	return true
end
-- kółko myszy nad ekwipunkiem przewija strony
function Pa.kolko(x, y, d)
	do local n, s = pod(x, y) if n == "drzewo" and s and (s.typ == "lista" or s.typ == "sumax") then PAN.drzewo.sy = (PAN.drzewo.sy or 0) + d * 51 return true end end
	if pod(x, y) == "drzewo" then
		local p = PAN.drzewo
		przybliz(p.zo + d, x - (p.x + p.vx + p.vw // 2), y - (p.y + p.vy + p.vh // 2))
		return true
	end
	local n = pod(x, y)
	if OKN[n] then if OKN[n].kolko then OKN[n].kolko(d) end return true end
	if n ~= "ekw" or nawij and nawij.w < nawij.T.wroc then return false end
	dalej(d)
	return true
end
function Pa.pusc(x, y)
	kx, ky = x, y
	local q = ciag
	if not q then return end
	ciag = nil
	if q.lista then return end
	if q.mapa then
		if q.ruch then return end
		local p = PAN.drzewo
		if q.s.typ == "mapa" then wybrany = nil p.pewny = nil return end
		local e = Po.WEZ[q.s.id]
		if X.dotyk and not (wybrany and wybrany.id == q.s.id and wybrany.typ == "wez") then wybrany = q.s X.dzwiek("klik")
		elseif e.kl and not Po.klasa and p.pewny ~= q.s.id then p.pewny = q.s.id X.dzwiek("klik") -- klasa: potrzebne drugie potwierdzenie
		else
			if Po.kup[q.s.id] and e.wyb then p.wybor, p.pewny, wybrany = { i = q.s.id, l = { q.s.id } }, nil, nil X.dzwiek("klik") return end -- kupiony heks z cechą: zmiana wyboru
			local l = Po.kupuj(q.s.id)
			p.pewny = nil
			if l and not Pa.nauka then
				-- nowe heksy z cechą: pytanie, którą dać. Gdy cel drogi sam jej nie ma, pyta tylko za pierwszym razem
				local n = {} for _, i in l do if Po.WEZ[i].wyb then table.insert(n, i) end end
				if #n > 0 and (e.wyb or not Po.ceO) then p.wybor = { i = q.s.id, l = n } wybrany = nil end
			end
			if not l then X.dzwiek("nie") return end
			X.dzwiek("wezel")
			p.blysk = { l = l, w = 0, dl = e.kl and 2.2 or .5 + #l * .07, kl = e.kl }
			if e.kl then
				-- mapa przesuwa się w stronę wybranej krainy
				X.dzwiek("poziom") p.cx, p.cy = p.wz[q.s.id].hx * 1.6, p.wz[q.s.id].hy * 1.6
			end
		end
		return
	end
	if q.it.um then
		local id, a = q.it.um, q.s
		if not q.ruch then
			if X.dotyk and not (wybrany and wybrany.typ == a.typ and wybrany.id == a.id) then wybrany = a X.dzwiek("klik") return end
			wybrany = nil
			if not Um.zna[id] then nie(`NEEDS TOME LV {Um.L[id].od}`)
			elseif Um.gdzie(id) then Um.wyjmij(id) X.dzwiek("wez")
			else local ok, w = Um.wloz(id) if ok then X.dzwiek("zaloz") else blad = { t = w, w = 0 } X.dzwiek("nie") end end
			return
		end
		wybrany = nil
		if q.stoi then return end
		local _, s = pod(x, y)
		if s and s.typ == "slot" then
			local ok, w = Um.wloz(id, s.id) if ok then X.dzwiek("zaloz") else blad = { t = w, w = 0 } X.dzwiek("nie") end
		elseif a.typ == "slot" then Um.wyjmij(id) X.dzwiek("wez") end
		return
	end
	if not q.ruch then
		if q.it.tom then Ks.menu(q.s) wybrany = X.dotyk and q.s or nil
		elseif X.dotyk and not (wybrany and wybrany.typ == q.s.typ and wybrany.id == q.s.id) then wybrany = q.s X.dzwiek("klik") elseif PAN.skryt.otw and q.s.typ ~= "eq" then wybrany = nil OKN.skryt.przenies(q.s) else szybko(q.s) end
		return
	end
	wybrany = nil
	local n, s = pod(x, y)
	local a = q.s
	if q.it.tom then
		if not n then Um.wyrzuc(a.id) X.upusc(q.it) X.dzwiek("wez") end
	elseif not n then
		if a.typ == "pl" then Po.plecak[a.id] = nil Po.wersja += 1 elseif a.typ == "in" then Po.inne[a.id] = nil Po.wersja += 1 elseif a.typ == "st" then Po.skrytka[a.id] = nil Po.wersja += 1 else Po.eq[a.id] = nil Po.licz() end
		X.upusc(q.it) X.dzwiek("wez")
	elseif a.typ == "st" or s and (s.typ == "st" or s.typ == "stz") then
		if s then OKN.skryt.upusc(a, s, q.it) elseif n == "ekw" then OKN.skryt.przenies(a) end
	elseif s and q.it.d.kr and rzecz(s) and not rzecz(s).d.kr then nawin(q.it, rzecz(s), s) -- kłębek upuszczony prosto na przedmiot
	elseif s and (s.typ == "nrs" or s.typ == "strz") then
		-- upuszczone na numer strony albo strzałkę: rzecz ląduje w pierwszym wolnym miejscu tamtej strony
		local nr = s.typ == "nrs" and s.id or (PAN.ekw.str + s.id - 1) % Po.otw[PAN.ekw.tab] + 1
		if nr > Po.otw[PAN.ekw.tab] then nie("LOCKED") return end
		local g_ = PAN.ekw.tab == "rz" and Po.plecak or Po.inne
		if (g_ == Po.inne) ~= (a.typ == "in") then return end
		local j
		for i = (nr - 1) * Po.STR + 1, nr * Po.STR do if not g_[i] then j = i break end end
		if not j then wynik(false, "PAGE FULL")
		elseif a.typ ~= "eq" then Po.zamien(g_, a.id, j) X.dzwiek("wez")
		else local ok, w = Po.zdejmij(a.id, j) wynik(ok, w, q.it) end
	elseif s and (s.typ == "zam" or s.typ == "kup") then nie("LOCKED")
	elseif a.typ == "in" then if s and s.typ == "in" and s.id ~= a.id then Po.zamien(Po.inne, a.id, s.id) X.dzwiek("wez") end
	elseif s and s.typ == "in" then if a.typ == "eq" then local ok, w = Po.zdejmij(a.id) wynik(ok, w, q.it) end
	elseif s and (s.typ == "eq" or s.typ == "pl") and not (s.typ == a.typ and s.id == a.id) then
		if a.typ == "pl" and s.typ == "pl" then Po.zamien(Po.plecak, a.id, s.id) X.dzwiek("wez")
		elseif a.typ == "pl" then local ok, w = Po.zaloz(a.id, s.id) wynik(ok, w, q.it)
		elseif s.typ == "pl" then local ok, w = Po.zdejmij(a.id, s.id) wynik(ok, w, q.it)
		else local ok, w = Po.zamienZal(a.id, s.id) wynik(ok, w, q.it) end
	end
end

-- ---------- cegiełki rysunku ----------
local TEC = {} -- farby tęczowej włóczki
for i, k in Rz.TECZA do TEC[i] = R.farba(k) end
local function ramka(w, h, t, kol, bezX)
	local tecza = kol == "tecza"
	t = O.J.t(t)
	local t1, t2 = t:match("^(.-)\n(.+)$") -- drugi wiersz tytułu: wersja broni
	local g = t2 and 14 or 0
	local f = R.farba(tecza and PAL.zloto or kol)
	O.owal(0, 0, w, h, 7, PAP) O.owal(1, 1, w - 2, h - 2, 7, INK)
	O.owal(3, 3, w - 6, h - 6, 5, function(q, r)
		if tecza and r < 24 + g then f = TEC[(q + r) // 22 % 5 + 1] end
		if r < 24 + g then return r < 2 and f[1] or (r > 18 + g and (q + r) % 4 == 0 or r > 21 + g) and f[4] or f[2] end
		if r < 26 + g then return INK end
		if r < 28 + g then return PAP end
		return (q % 6 == 0 and r % 6 == 0 or (q + 3) % 6 == 0 and (r + 3) % 6 == 0) and KROP or KREM
	end)
	O.napisSr(t1 or t, 12, 15, PAP, 2, true)
	if t2 then O.napisSr(t2, 12, 29, PAP, 2, true) end
	if not bezX then
		O.owal(w - 27, 5, 21, 20, 3, INK) O.owal(w - 25, 7, 17, 16, 3, c(PAL.czer))
		O.napisSr("X", w - 16, 15, PAP, 2)
	end
end
local function okienko(x, y, w, h, tlo, pusty, jak)
	O.owal(x, y, w, h, 3, INK)
	if jak then
		-- obwódka w kolorze rzadkości, od środka cienka kreska tuszu
		local f = R.farba(Rz.JAK[jak].ram)
		local tecza = Rz.JAK[jak].tecza
		O.owal(x + 2, y + 2, w - 4, h - 4, 3, function(q, r)
			if tecza then f = TEC[(q + r) // 9 % 5 + 1] end
			local d = min(q, r, w - 5 - q, h - 5 - r)
			if d < 3 then return jak > 1 and ((r < 1 or q < 1) and f[1] or (r > h - 6 or q > w - 6) and f[4]) or f[2] end
			if d < 4 and jak > 1 then return INK end
			return r > h - 14 and (q + r) % 4 == 0 and KROP or tlo
		end)
		return
	end
	O.owal(x + 2, y + 2, w - 4, h - 4, 3, function(q, r)
		if r < 2 or q < 2 then return pusty and PUSK or R.PAP end
		if pusty then return (q + r) % 6 == 0 and PUSK or PUSTE end
		return r > h - 12 and (q + r) % 4 == 0 and KROP or tlo
	end)
end
local function kreska(x, y, w) for i = 0, w - 1, 6 do O.pkt(x + i, y, 4, 2, SYL) end end
-- kreska z podpisem pośrodku: rozdziela na karcie prefiks i sufiksy
local function kreskaN(x, y, w, t)
	local s = O.dlN(t, 1) + 12
	local a = (w - s) // 2
	kreska(x, y, a) kreska(x + a + s, y, w - a - s)
	O.napisSr(t, x + w // 2, y + 1, PAP, 1)
end

-- ---------- karty ----------
-- pięć oczek w kolorach kolejnych włóczek: pełne to zrobione ulepszenia, puste podpowiadają, co dalej
local function oczka(x, y, n, it)
	for i, k in Rz.KOLEJ do
		local f = R.farba(Rz.JAK[k].ram)
		O.owal(x, y, 13, 13, 3, INK) O.owal(x + 2, y + 2, 9, 9, 3, i <= n and f[2] or PUSTE)
		if i <= n then O.pkt(x + 3, y + 3, 4, 2, f[1]) else O.pkt(x + 5, y + 5, 3, 3, f[2]) end
		x += 16
	end
	-- za nimi miejsce tęczowe i znak chaosu
	if it.tecz then O.owal(x, y, 13, 13, 3, INK) O.owal(x + 2, y + 2, 9, 9, 3, function(q, r) return TEC[(q + r) // 3 % 5 + 1][2] end) x += 16 end
	if it.chaos then O.znak(Rz.pieczec(it) and "zamek" or "chaos", x, y) end
end
function kolStat(k)
	local z = Zn[k].k
	return type(z) == "table" and { c(z[1]), c(z[2]), c(z[3]) } or c(z)
end
-- kolor albo trzy kolory, wtedy każde słowo dostaje następny (statystyki od wszystkich żywiołów naraz)
function tekstK(t, x, y, k)
	if type(k) ~= "table" then O.tekst(t, x, y, k) return end
	local i = 0
	t = O.J.t(t)
	for sl in t:gmatch("%S+") do O.J.got(sl) i += 1 O.tekst(sl, x, y, k[(i - 1) % 3 + 1]) x += O.szer(sl .. " ") + 2 end
end
-- wiersze: { tekst, kolor, dopisek z prawej, jego kolor, z = znak statystyki }, { oczka = n }, "-" (kreska) albo "-NAPIS" (kreska z podpisem)
-- ile = pokaż tylko tyle pierwszych wierszy (karta od razu ma pełną wysokość), bl = ostatni z nich właśnie wskoczył; trzeci wynik to liczba wszystkich wierszy
local function karta(nr, klucz, x, y, tyt, kol, lewy, prawy_, w_, dopisek, ile, bl)
	local w = max(176, O.szer(lewy) + O.szer(prawy_ or "") + 40)
	w = max(w, O.szTyt(tyt))
	for _, q in w_ do if type(q) ~= "string" then w = max(w, q.oczka and 200 + (q.it.tecz and 16 or 0) + (q.it.chaos and 16 or 0) or O.szer(q[1]) + (q[3] and O.szer(q[3]) + 16 or 0) + (q.byla and O.szer(q.byla) + 22 or 0) + (q.z and 45 or 28)) end end
	local g = tyt:find("\n") and 14 or 0 -- tytuł na dwa wiersze przesuwa resztę niżej
	local h = 56 + g
	local wr, nw = 17, 0 -- wysokość wiersza; na niskim ekranie długa karta ściska się tak, żeby zmieścić się cała
	for _, q in w_ do if q == "-" then h += 9 else h += 17 nw += 1 end end
	if dopisek then h += 16 end
	if h > O.FH - 4 then wr = max(13, 17 - math.ceil((h - O.FH + 4) / nw)) h -= (17 - wr) * nw end
	-- karta zawsze mieści się na ekranie; x = { pr = } to miejsce prawego brzegu, y = { y =, dol = } to najniższe miejsce dolnego
	if type(x) == "table" then x = x.pr - w end
	if type(y) == "table" then y = min(y.y, y.dol - h) end
	x = max(2, min(x, O.FW - w - 2)) y = max(2, min(y, O.FH - h - 2))
	local ost = 0
	for _, q in w_ do if type(q) ~= "string" then ost += 1 end end
	O.zPamieci("karta" .. nr, `{klucz}{w}{h}{ile and min(ile, ost)}{bl}`, w, h, x, y, function()
		ramka(w, h, tyt, kol, true)
		O.tekst(lewy, 12, 37 + g, cSZ)
		if prawy_ then O.tekst(prawy_, w - 12, 37 + g, cSZ, 2) end
		local Y, nr_ = 54 + g, 0
		for _, q in w_ do
			if type(q) ~= "string" then
				nr_ += 1
				if ile and nr_ > ile then Y += wr continue end
				if bl and nr_ == ile then O.pkt(8, Y - 4, w - 16, wr, PAP) end
			end
			if q == "-" then kreska(12, Y + 1, w - 24) Y += 9
			elseif type(q) == "string" then kreskaN(12, Y + wr // 2 - 4, w - 24, q:sub(2)) Y += wr
			elseif q.oczka then O.tekst("Upgrades", 12, Y, cSZ) oczka(w - 90 - (q.it.tecz and 16 or 0) - (q.it.chaos and 16 or 0), Y - 1, q.oczka, q.it) Y += wr
			else if q.z then O.znak(q.z, 11, Y - 2) end tekstK(q[1], q.z and 29 or 12, Y, q[2]) if q[3] then O.tekst(q[3], w - 12, Y, q[4] or cSZ, 2) end
				-- co było przed ulepszeniem i strzałka do nowej wartości
				if q.byla then local X_ = w - 12 - O.szer(q[3]) - 15 Ks.wPrawo(X_, Y + 5, q[4]) O.tekst(q.byla, X_ - 5, Y, cSZ, 2) end
				Y += wr
			end
		end
		if dopisek then
			local dl = O.dlN(dopisek, 1)
			O.owal(w - 20 - dl, h - 19, dl + 12, 14, 3, INK)
			O.napisSr(dopisek, w - 12 - dl // 2, h - 12, PAP, 1)
		end
	end)
	return w, h, ost, x, y
end
-- nazwa włóczki zwykłymi literami: "Blue Yarn"
local function nWlo(i) return (Rz.W["wl" .. i].n:lower():gsub("%f[%a]%a", string.upper)) end
local OPW = {
	otw = { "Opens a rune slot in an item:", "weapon and chest up to 2,", "helmet, pants, boots, gloves 1.", "Chaos can add one more, not on chest" },
	wso = { "Fire Damage on weapons,", "Fire Resistance on armor" }, wsz = { "Cold Damage on weapons,", "Cold Resistance on armor" }, wsb = { "Lightning Damage on weapons,", "Lightning Resistance on armor" },
	wsl = { "Luck on any item:", "better loot from every enemy" }, wsw = { "Attack Speed on weapons, Dodge on", "armor, Movement Speed on boots" }, wst = { "More damage on weapons,", "Armor or Health on armor" },
	wl2 = { "Turns a Common item into Rare", "with its 1st upgrade" }, wl3 = { "Turns a Rare item into Epic,", "adds the 2nd or 3rd upgrade" }, wl4 = { "Turns an Epic item into Legendary,", "adds the 4th or 5th upgrade" },
	igla = { "Unpicks one upgrade you choose,", "so yarn can roll a new one" }, kosc = { "Throws away all upgrades and rolls", "new ones: the roll is their number.", "A 6 means 5 strong upgrades!" },
	wlt = { "Adds one extra upgrade", "over the limit, always a strong one.", "Works once per item" },
	wlc = { "Something wild happens: a chaos power,", "a doubled upgrade, new upgrades,", "a curse or a seal forever.", "Works once per item, no way back" },
}
local CHO = { moc = "Doubled by chaos", mieszanka = "Reshuffled by chaos", pieczec = "Sealed: no more upgrades", gniazdo = "One more rune slot" }
-- wiersze ulepszeń: znak, tekst w kolorze statystyki, z prawej przedział albo skąd się wzięło
local function wierszB(d, b, skad)
	if b.runa then local w = Rz.W[b.runa] return { Rz.opis(b[1], b[2]), kolStat(b[1]), "TIER " .. w.tr, c(Rz.JAK[w.jak].pas), z = b[1] } end
	local zk = b[4] and { b[3], b[4] } or Rz.zakres(d, b[1]) -- unikat ma własne przedziały
	if skad or not zk then return { Rz.opis(b[1], b[2]), b[2] < 0 and cCZE or kolStat(b[1]), skad or "CHAOS", skad == "RAINBOW" and c(PAL.sczar) or c(PAL.schaos), z = b[1] } end
	local naj = b[2] >= zk[2]
	-- przy dodawanych obrażeniach: najsłabszy i najmocniejszy przedział, jaki mógł wypaść
	local zak = `{zk[1]}-{zk[2]}`
	if Rz.ROZ[b[1]] and not naj then local a, z = Rz.widly(b[1], zk[1]) local e, f = Rz.widly(b[1], zk[2]) zak = `{a}-{z} to {e}-{f}` end
	return { Rz.opis(b[1], b[2]), kolStat(b[1]), b.x2 and "x2 CHAOS" or (b.styl and "STYLE " or "") .. (naj and "MAX" or zak), b.x2 and c(PAL.schaos) or naj and c(PAL.zlotoc) or cSZ, z = b[1] }
end
local function opisRzeczy(it, zalozone, porown, uwaga)
	local d, w = it.d, { "-" }
	if d.kr then
		if d.ru then
			local b = Rz.Ru.premia({}, it.id)
			table.insert(w, { Rz.opis(b[1], b[2]), kolStat(b[1]), "TIER " .. d.tr, c(Rz.JAK[d.jak].pas), z = b[1] })
			if d.ru.co == "atk" then table.insert(w, { "Spell Damage on magic weapons", cSZ }) end
			for _, t in { d.ru.cz == "bron" and "Goes into a rune slot of a weapon" or "Goes into a rune slot of armor", "A replaced rune is destroyed" } do table.insert(w, { t, cTXT }) end
		end
		for _, t in OPW[it.id] or {} do table.insert(w, { t, cTXT }) end
		if d.kr == "styl" then for _, t in { "You always know what you get.", "Works on any upgrade step,", "up to 2 per item" } do table.insert(w, { t, cSZ }) end end
		table.insert(w, "-")
		if uwaga then table.insert(w, uwaga) return w end
		if PAN.skryt.otw then table.insert(w, { X.dotyk and "Tap again to stash" or "Click to stash", cZIE }) else table.insert(w, { X.dotyk and "Tap again, then tap an item" or "Right click, then click an item", cNIE }) end
		if d.lep then table.insert(w, { `Join 3 into 1 {Rz.ladnie(Rz.W[d.lep].n)}`, cSZ }) end
		if d.wlo and d.wlo < 4 then table.insert(w, { `With 3 balls: wind into 1 {nWlo(d.wlo + 1)}`, cSZ }) end
		return w
	end
	if d.typ then
		-- ile broń naprawdę zadaje: główne obrażenia i każdy żywioł osobno, już z jej ulepszeniami. Gdy coś je zmieniło, widać też liczbę samej bazy
		local s, b, k = Rz.cios(it), d.cdmg or d.dmg, d.zywk or (d.cdmg and "czar" or "atk")
		local n = d.zywk and Rz.NAZ[k]:sub(3) or d.cdmg and "Spell Damage" or "Damage"
		if s.gl[1] == b[1] and s.gl[2] == b[2] then table.insert(w, { `{n}  {b[1]}-{b[2]}`, d.zywk and kolStat(k) or cTXT, z = k })
		else table.insert(w, { n, d.zywk and kolStat(k) or cTXT, `{s.gl[1]}-{s.gl[2]}`, kolStat(k), byla = `{b[1]}-{b[2]}`, z = k }) end
		for _, q in s.zy do table.insert(w, { Rz.NAZ[q[1]]:sub(3), kolStat(q[1]), "+" .. (q[2] == q[3] and q[2] or `{q[2]}-{q[3]}`), q[1] == "el" and cTXT or kolStat(q[1]), z = q[1], zb = true }) end
		table.insert(w, { ("Attack Speed  %.1f / sec"):format(s.as), s.as > d.as and kolStat("tempo") or cTXT, z = "tempo" })
		table.insert(w, { `Damage / sec  {floor(s.ns + .5)}`, cTXT, z = "nakl" })
	end
	if not d.typ then for _, q in Rz.plusy(it) do table.insert(w, { Rz.NAZ[q[1]]:sub(2), kolStat(q[1]), `+{q[2]}-{q[3]}`, kolStat(q[1]), z = q[1] }) end end -- pierścień, kołczan: ile dokładają do ciosu
	if d.armor then table.insert(w, { `Armor  {d.armor}`, cTXT, z = "armor" }) end
	if d.blok then table.insert(w, { `Blocks  {d.blok}% of damage`, cTXT, z = "blok" }) end
	for _, b in d.st or {} do table.insert(w, { b[2] > 0 and Rz.podst(b[1], b[2]) or Rz.opis(b[1], b[2]), b[2] > 0 and cTXT or cCZE, z = b[1] }) end
	-- prefiks: baza tej odmiany; na wzorze w kartonach zamiast wartości jest przedział
	if #w == 1 then w[1] = nil end -- biżuteria nie ma nic ponad prefiksem
	table.insert(w, "-PREFIX")
	local p = it.pre2
	if p then table.insert(w, { `{Rz.udzial(p[2])}% of damage is {Rz.NAZ[p[1]]:match("%a+")}`, kolStat(p[1]), `{Rz.udzial(p[3])}-{Rz.udzial(p[4])}%`, cSZ, z = p[1] }) end
	p = it.pre
	if p then table.insert(w, #w + (it.pre2 and 0 or 1), { Rz.opis(p[1], p[2]), kolStat(p[1]), p[2] >= p[4] and "MAX" or `{p[3]}-{p[4]}`, p[2] >= p[4] and c(PAL.zlotoc) or cSZ, z = p[1] })
	else table.insert(w, { (Rz.opis(d.pre[1], d.pre[2]):gsub("^%+%d+", `{d.pre[2]}-{d.pre[3]}`)), kolStat(d.pre[1]), z = d.pre[1] }) end
	-- runy: własny dział między prefiksem a sufiksami, także puste miejsca
	if it.gn then
		table.insert(w, "-RUNES")
		local pr = Rz.Ru.premie(it)
		for i = 1, it.gn do table.insert(w, pr[i] and wierszB(d, pr[i]) or { "Empty rune slot", cSZ, z = "runa" }) end
	end
	table.insert(w, "-SUFFIXES")
	-- sufiksy: każdy ze swoją ikonką i kolorem, z prawej przedział, z którego losowano wartość
	for _, b in it.bon do table.insert(w, wierszB(d, b)) end
	if it.tecz then table.insert(w, wierszB(d, it.tecz, "RAINBOW")) end
	if it.chaos then
		local b = it.chaos.b
		table.insert(w, b and wierszB(d, b, it.chaos.t == "klatwa" and "CURSE" or "CHAOS") or { CHO[it.chaos.t], c(PAL.schaos), z = it.chaos.t == "pieczec" and "zamek" or "chaos", zb = it.chaos.t == "gniazdo" })
	end
	if d.unik then
		-- moc unikatu: co robi, jego wada i zdanie od autora
		table.insert(w, "-UNIQUE POWER")
		for _, t in d.moc do table.insert(w, { t, c(PAL.unikc) }) end
		for _, t in d.wada or {} do table.insert(w, { t, cCZE }) end
		if not porown then table.insert(w, { `"{d.smak}"`, cSZ }) end
	else table.insert(w, { oczka = #it.bon, it = it }) end
	local za = it.lv ~= nil and it.lv > Po.lvl -- kotek ma za niski poziom
	if it.lv and it.lv > 1 then table.insert(w, { "REQUIRES LEVEL " .. it.lv, za and cCZE or cSZ, z = za and "zamek" or nil }) end
	local czyn = nil for s, q in Po.eq do if q == it then czyn = s end end
	for _, q in Rz.wymaga(it) do
		local bc = (czyn and Po.nieczynne[czyn] or not czyn) and Po.cechyDla(it)[q[1]] < q[2]
		za = za or bc and not czyn
		table.insert(w, { `REQUIRES {q[2]} {Rz.CNAZ[q[1]]}`, bc and cCZE or cSZ, bc and `you have {Po.cechyDla(it)[q[1]]}` or nil, cCZE, z = q[1] })
	end
	if czyn and Po.nieczynne[czyn] then table.insert(w, { d.typ and "Too hard to use: hits for half" or "Too hard to use: gives nothing", cCZE }) end
	if porown then return w end
	if uwaga then table.insert(w, "-") table.insert(w, uwaga) return w end
	local trz = Rz.potrzeba(it)
	if trz then table.insert(w, { `Next: {nWlo(trz)}`, c(Rz.JAK[trz].pas) }) elseif d.unik then table.insert(w, { "Cannot be upgraded", cSZ }) end
	-- bardzo długa karta na niskim ekranie: najpierw odpadają podpowiedzi, potem całe zakończenie
	local ciasno = O.FH < 400 and #w or 0
	if ciasno > 24 then for i = #w, 1, -1 do if type(w[i]) == "table" and w[i].zb then table.remove(w, i) end end end -- żywioły broni i tak widać w sumie na sekundę, a wymagania muszą się zmieścić
	if ciasno > 21 then return w end
	table.insert(w, "-")
	if ciasno < 19 then
		if d.typ then table.insert(w, { `Uses {d.typ == "miecz" and "sword" or d.typ == "luk" and "bow" or "magic"} skills`, cSZ }) end
		if d.typ == "luk" then table.insert(w, { "Room for a quiver", cSZ }) elseif d.dwu then table.insert(w, { "Uses both weapon slots", cSZ }) end
		if d.typ == "rozdzka" then table.insert(w, { "Room for a focus or a shield", cSZ }) end
		if d.para then table.insert(w, { d.para == "luk" and "Goes with any bow, crossbow or cannon" or "Goes with any staff or wand", cSZ }) end
		if d.op then table.insert(w, { d.op, cSZ }) end
		if d.tarcza then table.insert(w, { X.dotyk and "Hold the shield button to block" or "Hold right mouse to block", cSZ }) end
	end
	if PAN.skryt.otw and not zalozone then table.insert(w, { X.dotyk and "Tap again to stash" or PAN.skryt.waski and "Click to stash" or "Click to stash, right click to equip", cZIE }) return w end
	if za and not zalozone then return w end
	table.insert(w, { zalozone and (X.dotyk and "Tap again to take off" or "Click to take off") or (X.dotyk and "Tap again to equip" or "Click to equip"), cSZ })
	if ciasno < 19 then table.insert(w, { "Drag it out of the bag to drop it", cSZ }) end
	return w
end
local function kartaRzeczy(nr, it, zal, x, y, porown, uwaga, ile, bl)
	return karta(nr, `r{it.nr}{zal}{porown}{it.wer}{it.ile}{uwaga and uwaga[1]}{PAN.skryt.otw}{Po.lvl}{#Rz.wymaga(it) > 0 and Po.wersja}`, x, y, Rz.nazwa(it, true), Rz.JAK[it.jak].pas, it.d.rodz, it.ile and "x" .. it.ile or Rz.JAK[it.jak].n, opisRzeczy(it, zal, porown, uwaga), porown and "EQUIPPED" or nil, ile, bl)
end
local function szerRzeczy(it, uwaga)
	local w = max(176, O.szer(it.d.rodz) + O.szer(it.ile and "x99" or Rz.JAK[it.jak].n) + 40)
	w = max(w, O.szTyt(Rz.nazwa(it, true)))
	for _, q in opisRzeczy(it, false, false, uwaga) do if type(q) ~= "string" and not q.oczka then w = max(w, O.szer(q[1]) + (q[3] and O.szer(q[3]) + 16 or 0) + (q.z and 45 or 28)) end end
	return w
end
local function kartaMik(id, x, y)
	local m = X.mik[id]
	local hp = id == "hp"
	local w = { "-", { `Restores {floor(m.moc * (hp and Po.S.spec.mikst and 2 or 1) * ((Po.S.moc.glod or Po.S.moc.kiel) and .5 or 1) * 100)}% of your {hp and "health" or "mana"}`, cTXT }, { `Charges  {m.n} / {m.maks}`, cNIE }, { `A charge returns every {m.cd} s`, cSZ }, "-",
		{ X.dotyk and "Tap again to drink" or `Press {m.kl} or click to drink`, cSZ } }
	return karta(1, `m{id}{m.n}{m.lv}{Po.wersja}`, x, y, `{hp and "HEALTH" or "MANA"} POTION {OKN.targ.RZYM[m.lv]}`, hp and PAL.czer or PAL.nieb, "Potion", nil, w)
end

-- ---------- ekwipunek ----------
-- miejsce z rzeczą w środku: ikona, znaczki w rogach i liczba sztuk
local function miejsce(s, it)
	okienko(s.x, s.y, s.w, s.h, c(Rz.JAK[it.jak].tlo), false, it.jak)
	O.ikonaSr(Rz.ikona(it, s.h > S), s.x + s.w // 2, s.y + s.h // 2)
	-- tęczowe ulepszenie, chaos albo pieczęć
	if it.tecz then O.znak("tecza", s.x + 3, s.y + 3) end
	if it.chaos then O.znak(Rz.pieczec(it) and "zamek" or "chaos", s.x + s.w - 16, s.y + 3) end
	-- miejsca na runy: kropki w prawym dolnym rogu, pełne w barwie runy
	for i = 1, it.gn or 0 do
		local x, y = s.x + s.w - 4 - 9 * (it.gn - i + 1), s.y + s.h - 12
		local w = it.run and it.run[i] and Rz.W[it.run[i]]
		O.pkt(x + 1, y, 6, 8, INK) O.pkt(x, y + 1, 8, 6, INK) O.pkt(x + 2, y + 2, 4, 4, w and c(w.ru.a) or PUSTE)
	end
	if (it.lv or 1) > Po.lvl then O.napisSr("LV " .. it.lv, s.x + 4, s.y + s.h - 9, c(PAL.czerj), 1, true) end -- jeszcze nie do założenia
	local bc = (it.lv or 1) <= Po.lvl and it.wym and Po.brak(it)
	if bc then O.znak(bc[1], s.x + 2, s.y + s.h - 15) O.napisSr(tostring(bc[2]), s.x + 17, s.y + s.h - 9, c(PAL.czerj), 1, true) end -- brakuje cechy
	if it.ile then O.napisSr(tostring(it.ile), s.x + s.w - (it.ile > 99 and 20 or it.ile > 9 and 15 or 10), s.y + s.h - 11, PAP, 2) end
end
-- karta z ceną następnej strony; s = miejsce przycisku "kup"
local function kartaKupna(s, x, y)
	local k, w = s.id, 250
	local q = Sk.L[k]
	local zn, t = Ks.cena(k)
	local f = R.farba(q.zl and PAL.zlotoc or PAL.ziel)
	O.owal(x, y, w, 122, 7, PAP) O.owal(x + 1, y + 1, w - 2, 120, 7, INK) O.owal(x + 3, y + 3, w - 6, 116, 5, function(a, b) return (a % 6 == 0 and b % 6 == 0 or (a + 3) % 6 == 0 and (b + 3) % 6 == 0) and KROP or KREM end)
	O.ikonaSr(Rz.ik("z_klodka"), x + 32, y + 35)
	O.napisSr(q.n, x + 60, y + 25, PAP, 2, true)
	O.tekst(q.op, x + 60, y + 39, cTXT) O.tekst(Sk.kolej(k) and (q.zl and "Paid with gold" or "Paid with Robux") or q.skr and `Unlock tab {q.skr - 1} first` or `Unlock page {q.str - 1} first`, x + 60, y + 54, Sk.kolej(k) and cSZ or cCZE)
	O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, b) return b < 2 and f[1] or b > s.h - 9 and f[4] or f[2] end)
	local sz = O.dlN("UNLOCK", 2) + 26 + O.dlN(t, 2)
	local X_ = s.x + (s.w - sz) // 2
	O.napisSr("UNLOCK", X_, s.y + s.h // 2 - 1, PAP, 2, true) X_ += O.dlN("UNLOCK", 2) + 8
	O.znak(zn, X_, s.y + s.h // 2 - 7) O.napisSr(t, X_ + 16, s.y + s.h // 2 - 1, PAP, 2, true)
end
local function rysEkw(p)
	ramka(p.w, p.h, "INVENTORY", PAL.okno)
	okienko(p.ex + 2 * KR, p.ey, 2 * KR - 3, 3 * KR - 3, c(PAL.trawa), false)
	O.owal(p.ex + 3 * KR - 38, p.ey + 108, 72, 22, 5, c(PAL.trawac))
	if p.h > 300 then kreska(12, p.ey + 4 * KR + 1, p.w - 24) end
	local wyb = p.wyb
	if wyb then
		-- nagłówek wyboru w kolorze trzymanej rzeczy
		local d = wyb.co.d
		local w, f = #wyb.lista > Po.STR and 4 * KR - 3 or 6 * KR - 3, R.farba(Rz.JAK[d.jak].ram)
		local x, y = p.bx + (6 * KR - 3 - w) // 2, p.by - 27
		local jas = d.jak == 4 or d.jak == 6
		O.owal(x, y, w, 23, 5, INK) O.owal(x + 2, y + 2, w - 4, 19, 3, d.kr == "tecza" and function(q, r) return TEC[(q + r) // 24 % 5 + 1][2] end or jas and f[1] or f[2])
		local t = wyb.cel and (d.kr == "runa" and "Pick a rune to replace" or "Pick an upgrade to remove") or d.kr == "wlo" and ({ [2] = "Pick a Common item", [3] = "Pick a Rare or Epic item", [4] = "Pick an Epic or Legendary item" })[d.wlo] or ({ igla = "Pick an item with upgrades", kosc = "Pick an item to roll", runa = d.ru and d.ru.cz == "bron" and "Pick a weapon with a slot" or "Pick armor with a slot", gniazdo = "Pick an item for a rune slot", styl = "Pick an item to upgrade", tecza = "Pick an item for one more upgrade", chaos = "Pick an item for chaos" })[d.kr]
		if d.kr == "tecza" then local s_ = O.szer(t) O.owal(x + (w - s_) // 2 - 6, y + 3, s_ + 12, 17, 3, INK) end
		O.tekst(t, x + w // 2, y + 7, jas and INK or PAP, 1)
	end
	if not wyb and Po.STRONY[p.tab] == 1 then
		-- jedna strona: zamiast numerów widać, ile miejsc jest zajętych
		local ile = 0 for i = 1, Po.STR do if Po.plecak[i] then ile += 1 end end
		local pel = ile >= Po.STR
		O.napisSr(pel and "BAG FULL" or `{ile} / {Po.STR}`, p.bx + 3 * KR - 1, p.by - 15, c(pel and PAL.czer or PAL.skoraj), 2)
	end
	local cs = ciag and ciag.ruch and ciag.s
	local sa = naStronach(function() return true end)
	for _, s in p.st do
		if s.typ == "zakl" then
			local tu = s.id == p.tab
			-- wybrana zakładka łączy się z oknem, druga zostaje na pasku
			O.owal(s.x, s.y + (tu and 0 or 1), s.w, tu and 26 or 20, 5, INK)
			O.owal(s.x + 2, s.y + (tu and 2 or 3), s.w - 4, tu and 24 or 16, 3, tu and KREM or c(PAL.skoraj))
			if tu then O.pkt(s.x, s.y + 20, 2, 5, INK) O.pkt(s.x + s.w - 2, s.y + 20, 2, 5, INK) O.pkt(s.x + 2, s.y + 18, s.w - 4, 9, KREM) end
			O.tekst(s.n, s.x + s.w // 2, s.y + 6, INK, 1)
		elseif s.typ == "strz" or s.typ == "nrs" then
			local tu = s.typ == "nrs" and s.id == p.str
			local zam = s.typ == "nrs" and s.id > Po.otw[p.tab]
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, tu and c(PAL.guzik) or s.typ == "strz" and KREM or zam and SYL or sa[s.id] and PAP or PUSK)
			local sx, sy = s.x + s.w // 2, s.y + s.h // 2
			if zam then O.napisSr(tostring(s.id), sx - 8, sy, tu and PAP or KREM, 2) O.znak((Ks.cena(p.tab .. s.id)), sx + 1, sy - 6)
			elseif s.typ == "nrs" then O.napisSr(tostring(s.id), sx, sy, tu and PAP or sa[s.id] and PAP or KREM, 2)
			else for i = 0, 6 do O.pkt(sx + s.id * (3 - i), sy - i, 2, 2 * i + 1, INK) end end
		elseif s.typ == "cel" then okienko(s.x, s.y, s.w, s.h, c(Rz.JAK[wyb.cel.jak].tlo), false, wyb.cel.jak) O.ikonaSr(Rz.ikona(wyb.cel), s.x + S // 2, s.y + S // 2)
		elseif s.typ == "ul" then
			local e = wierszB(wyb.cel.d, wyb.bon[s.id])
			local b = wyb.bon[s.id]
			local f = R.farba(Rz.JAK[b.runa and Rz.W[b.runa].jak or Rz.KOLEJ[s.id]].ram)
			O.owal(s.x, s.y, s.w, 28, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, 24, 3, function(q) return q < 5 and f[2] or PAP end)
			O.znak(e.z, s.x + 12, s.y + 7) tekstK(e[1], s.x + 31, s.y + 9, e[2]) O.tekst(b.runa and Rz.Ru.RZYM[Rz.W[b.runa].tr] or e[3], s.x + s.w - 10, s.y + 9, e[4], 2)
		elseif s.typ == "eq" or s.typ == "pl" or s.typ == "in" then
			local it = rzecz(s)
			if cs and cs.typ == s.typ and cs.id == s.id or it and it.leci then it = nil end -- trzymana w łapie albo jeszcze w locie
			local sx, sy = s.x + s.w // 2, s.y + s.h // 2
			if it then miejsce(s, it) else okienko(s.x, s.y, s.w, s.h, nil, true) end
			if not it and s.typ == "eq" then
				local b1 = Po.eq.bron1
				if s.id == "bron2" and b1 and b1.d.dwu and b1.d.typ == "miecz" then O.ikonaDuch(Rz.ikona(b1, true), sx, sy) -- dwuręczny miecz zajmuje też to miejsce
				else O.ikonaDuch(Rz.ikona({ id = s.id == "bron2" and b1 and DRUGA[b1.d.typ] and DRUGA[b1.d.typ].w or WZOR[s.id] }, s.h > S), sx, sy) end
			end
			if it and zwija(s) then
				-- przycisk "3 w 1" w kolorze lepszej włóczki
				local f = R.farba(Rz.JAK[Rz.W[Rz.lepsza(it.d)].jak].ram)
				O.owal(s.x + 1, s.y - 1, s.w - 2, ZW, 5, INK) O.owal(s.x + 3, s.y + 1, s.w - 6, ZW - 4, 3, f[2]) O.pkt(s.x + 6, s.y + 1, s.w - 12, 2, f[1])
				O.napisSr("3", sx - 13, s.y + 10, PAP, 2) O.napisSr("1", sx + 13, s.y + 10, PAP, 2)
				for i = 0, 4 do O.pkt(sx + 2 - i, s.y + 10 - i, 2, 2 * i + 1, PAP) end
			end
		elseif s.typ == "mik" then okienko(s.x, s.y, s.w, s.h, c(PAL.tlozw), false)
		elseif s.typ == "pus" then okienko(s.x, s.y, s.w, s.h, nil, true)
		elseif s.typ == "zam" then O.owal(s.x, s.y, s.w, s.h, 3, SYL) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(q, r) return (q + r) % 4 == 0 and PUSTE or PUSK end)
		end
	end
	for _, s in p.st do if s.typ == "kup" then kartaKupna(s, s.x - 14, s.y - 73) end end
	if wyb and not wyb.cel and #wyb.lista == 0 then
		local x, y = p.bx + (6 * KR - 3) // 2, p.by + KR + S // 2
		O.owal(x - 116, y - 12, 232, 24, 5, INK) O.owal(x - 114, y - 10, 228, 20, 3, PAP)
		O.tekst("No such items in your bag", x, y - 5, INK, 1)
	end
end

-- ---------- postać ----------
local st2 = K.nowy()
local kotS, kotW, kotK, kotD = nil, -1, 0, nil
local function zao(v) return tostring(floor(v + .5)) end
local CIOSY = Rz.CIOSY
local NOWE = { umd = "Skill Damage", odn = "Cooldown Speed", podp = "Burning Damage", roz = "Shatter Damage", por = "Shock Damage", zl = "Gold Found", prz = "Elem. Penetration", prza = "Armor Penetration", krwaw = "Bleed Chance", kryc = "Spell Crit Chance", slam = "Ground Slam", wybt = "Shot Explosion" }
local function wartosc(k)
	local s = Po.S
	if k == "hp" then return `{ceil(X.kot.hp)} / {zao(s.mhp)}`, "Health"
	elseif k == "mp" then return `{floor(X.kot.mp)} / {zao(s.mmp)}`, "Mana"
	elseif Rz.CNAZ[k] then return tostring(s[k]), Rz.NAZ[k]:sub(2)
	elseif k == "cel" then return s.typ == "rozdzka" and "always" or s.cel .. "%", "Accuracy"
	elseif k == "atk" then return `{zao(s.amin)}-{zao(s.amax)}`, "Attack Damage"
	elseif k == "czar" then return `{zao(s.cmin)}-{zao(s.cmax)}`, "Spell Damage"
	elseif k == "os" then return `{floor(X.kot.os)} / {zao(s.mos)}`, "Energy Shield"
	elseif k == "elem" then return "", "Elemental Damage"
	elseif k == "eres" then return "", "Elemental Resistance"
	elseif k == "nakl" then return "", "Effect Buildup"
	elseif k == "unik" then return s.unik .. "%", "Dodge Chance"
	elseif k == "luck" then return s.luck .. "%", "Luck"
	elseif k == "kryt" then return s.kryt .. "%", "Crit Chance"
	elseif k == "krytm" then return s.krytm .. "%", "Crit Damage"
	elseif k == "tempo" then return ("%.1f / sec"):format(CIOSY[s.typ] * s.tempo), "Attack Speed"
	elseif k == "armor" then return `{s.armor}  ({s.red < 0 and "+" or "-"}{zao(math.abs(s.red) * 100)}%)`, "Armor"
	elseif k == "blok" then return s.tarcza and s.blok .. "%" or "no shield", "Block"
	elseif k == "szyb" then return zao(s.szyb * 100) .. "%", "Movement Speed"
	elseif k == "hpr" then return s.hpr .. " / sec", "Health Regen"
	elseif k == "chaos" then return `+{s.chaos}%`, "Chaos Damage"
	elseif k == "wyb" then return s.wyb .. "%", "Death Explosion"
	elseif k == "krad" then return s.krad .. "%", "Life Steal"
	elseif k == "kolc" then return tostring(s.kolc), "Thorns"
	elseif k == "cud" then return s.cud .. "%", "Cheat Death"
	elseif NOWE[k] then return `+{s[k]}%`, NOWE[k]
	else return s.mpr .. " / sec", "Mana Regen" end
end
local ZYWK = { { "ogien", PAL.sogien }, { "zimno", PAL.szimno }, { "blysk", PAL.sblysk } }
local KOLS = { str = PAL.sstr, dex = PAL.sdex, int = PAL.sint, cel = PAL.zlotoc, krwaw = PAL.czer, kryc = PAL.skryc, slam = PAL.sslam, wybt = PAL.swybt, umd = PAL.sumd, odn = PAL.sodn, podp = PAL.ogien, roz = PAL.zimnoc, por = PAL.blyskc, zl = PAL.zlotoc, prz = PAL.sprz, prza = PAL.sprza, nakl = PAL.snakl, chaos = PAL.chaosc, wyb = PAL.chaosc, krad = PAL.chaosc, kolc = PAL.chaosc, cud = PAL.chaosc, os = PAL.oslona, elem = PAL.ogien, eres = PAL.zimno, unik = PAL.ziel, luck = PAL.zlotoc, hp = PAL.czer, atk = PAL.czer, hpr = PAL.czer, kryt = PAL.ziel, krytm = PAL.ziel, tempo = PAL.ziel, szyb = PAL.ziel, mp = PAL.nieb, czar = PAL.nieb, armor = PAL.nieb, blok = PAL.nieb, mpr = PAL.nieb }
local KROT = { elem = { "Elem. Damage", "Elem. Dmg" }, eres = { "Elem. Resistance", "Elem. Res." }, nakl = { "Buildup" }, atk = { "Attack Dmg" }, tempo = { "Atk. Speed" }, szyb = { "Move Speed" }, odn = { "Cooldowns" }, podp = { "Burning Dmg" }, roz = { "Shatter Dmg" }, prz = { "Elem. Pen." }, prza = { "Armor Pen." }, os = { "Shield" } }
local function zyw3(k, i) local z = ZYWK[i][1] return tostring(k == "nakl" and 100 + Po.S.nak[z] or k == "elem" and floor(Po.S.el[z] + Po.S.wz[z] + .5) or Po.S.res[z]) end
local function rysPostac(p)
	ramka(p.w, p.h, "CHARACTER", PAL.oknop)
	okienko(10, 36, 84, 78, c(PAL.trawa), false)
	local kt = X.kot
	O.napisSr("LEVEL " .. kt.lvl, 106, 46, PAP, 2, true)
	if Po.klasa then local q = Po.KLASY[Po.klasa] local w = O.dlN(q.n, 1) + 10 O.owal(p.w - 14 - w, 39, w, 14, 3, INK) O.owal(p.w - 13 - w, 40, w - 2, 12, 3, R.farba(q.c)[2]) O.napisSr(q.n, p.w - 14 - w // 2, 46, PAP, 1) end
	O.tekst(`EXP {floor(kt.exp)} / {X.potrzeba()}`, 106, 61, cTXT)
	O.tekst(`Gold {kt.zl}`, 106, 78, cTXT)
	O.tekst(`Skill points {Po.punkty}`, 106, 95, Po.punkty > 0 and cZIE or cTXT)
	O.tekst(X.dotyk and "Tap a group to open it" or "Click a group to open it", p.w - 14, 95, cSZ, 2)
	for _, s in p.st do
		if s.cecha then
			-- kafelek cechy: ikona, liczba i nazwa
			local f = R.farba(KOLS[s.id])
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, b) return b < 2 and f[1] or b > s.h - 8 and f[4] or f[2] end)
			O.ikonaSr(Rz.znak(s.id), s.x + 19, s.y + s.h // 2)
			O.napisSr(tostring(Po.S[s.id]), s.x + 36, s.y + s.h // 2 - (s.h > 34 and 5 or 4), PAP, 2, true)
			O.napisSr(Rz.CNAZ[s.id], s.x + 36, s.y + s.h // 2 + (s.h > 34 and 9 or 8), PAP, 1, true)
		elseif s.typ == "grupa" then
			local q = Pr.GRS[s.id]
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 1, s.y + 1, s.w - 2, s.h - 2, 3, s.otw and c(PAL.oknod) or c(PAL.latarnia))
			local sr = s.y + s.h // 2
			for i = 0, 4 do if s.otw then O.pkt(s.x + 8 + i, sr - 2 + i, 9 - 2 * i, 1, PAP) else O.pkt(s.x + 10 + i, sr - 4 + i, 1, 9 - 2 * i, PAP) end end
			O.znak(q.ik, s.x + 23, sr - 6)
			O.napisSr(q.n, s.x + 42, sr, PAP, 2, true)
			-- zwinięta grupa mówi najważniejsze jednym zdaniem
			if not s.otw then O.tekst(Pr.skrot(s.id), s.x + s.w - 9, sr - 7, c(PAL.krem), 2) end
		elseif s.typ == "stat" then
			local k, y = s.id, s.y
			if s.nr % 2 == 0 then O.pkt(s.x, y, s.w, 17, KROP) end
			O.znak(k == "elem" and "el" or k == "eres" and "res" or k, s.x + 3, y + 2)
			local w, n = wartosc(k)
			-- krótsza nazwa, gdy pełna weszłaby na liczbę (pełna jest na karcie)
			local lw = w == "" and -1 or O.szer(w) + 6
			if w == "" then for i = 1, 3 do lw += O.szer(zyw3(k, i)) + 7 end end
			for _, q in KROT[k] or {} do if 26 + O.szer(n) + lw > s.w then n = q end end
			-- czego kotek jeszcze nie ma, to jest szare
			local ko = (Po.S[k] == 0 or k == "os" and Po.S.mos == 0 or k == "blok" and not Po.S.tarcza) and cSZ or cTXT
			O.tekst(n, s.x + 21, y + 3, ko)
			if w ~= "" then O.tekst(w, s.x + s.w - 6, y + 3, ko, 2)
			else
				-- trzy żywioły w jednym wierszu, każdy w swoim kolorze; szczegóły na karcie
				local x = s.x + s.w - 6
				for i = 3, 1, -1 do
					local t = zyw3(k, i)
					O.tekst(t, x, y + 3, c(ZYWK[i][2]), 2) x -= O.szer(t) + 7
				end
			end
		end
	end
end
local OPIS = {
	str = "Makes your cat tough", dex = "Makes your paws precise", int = "Makes your cat wise", cel = "How often sword and bow attacks hit",
	hp = "Damage you can take", os = "Takes hits before your health", mp = "Used by skills and rolling", atk = "Damage of swords and bows", czar = "Damage of staffs and wands", krwaw = "Hits open wounds that bleed for 4 s", kryc = "Added to crits when you hold a staff", slam = "Damage around the place you hit", wybt = "Damage around the enemy you hit",
	nakl = "How fast hits stack effects",
	prz = "Ignores this much of enemy resistance", prza = "Ignores this much of enemy armor",
	umd = "Damage of all skills", odn = "Skills are ready sooner", podp = "Damage of burning enemies", roz = "Damage of breaking frozen enemies", por = "Damage of electric shock", zl = "More gold from enemies",
	chaos = "Extra damage of every hit", wyb = "Slain enemies explode", krad = "Damage that heals you", kolc = "Damage to those who hit you", cud = "Chance to survive a deadly hit",
	elem = "Extra damage of every hit", eres = "Lowers elemental damage taken", unik = "Chance that a hit misses you", luck = "Better items drop more often", kryt = "Chance for a strong hit", krytm = "Damage of a strong hit",
	tempo = "How fast you attack", armor = "Lowers damage taken", blok = "Damage stopped by the shield", szyb = "How fast you run", hpr = "Health healed over time", mpr = "Mana gained over time",
}
local BAZA = { str = { Po.CEB }, dex = { Po.CEB }, int = { Po.CEB }, cel = { Po.CELB }, hp = { 90, 10 }, mp = { 50, 4 }, kryt = { 10 }, krytm = { 200 }, tempo = { 100 }, szyb = { 100 }, mpr = { 4 }, atk = { nil, 8 }, czar = { nil, 8 }, unik = { 5 } }
local function kartaStat(k, x, y)
	local _, n = wartosc(k)
	if k == "nakl" then
		-- baza wypisana wprost: ile stosów daje cios i ile ich potrzeba
		local w, b = { "-" }, St.BAZA
		for i, q in { "Ignite", "Freeze", "Shock" } do local e = ZYWK[i] table.insert(w, { `{q}  {100 + Po.S.nak[e[1]]}%`, c(e[2]), z = "n" .. e[1] }) end
		local m = Po.S.spec.zywiolak and .8 or 1
		for _, t in { "-", "Base 100%: a hit adds 1 stack,", "a skill adds 2 stacks", "-", `Burning holds up to {b.stosy()} stacks`, "Stacks needed to freeze or shock:", `Small {ceil(6 * m)}   Brute {ceil(10 * m)}   Boss {ceil(20 * m)}+` } do table.insert(w, t == "-" and t or { t, cTXT }) end
		return karta(1, `s{k}{Po.wersja}`, x, y, n:upper(), KOLS[k], OPIS[k], nil, w)
	end
	if k == "elem" or k == "eres" then
		local w = { "-" }
		for _, q in ZYWK do
			local z = Um.ZYW[q[1]]
			local v = k == "elem" and floor(Po.S.ez[q[1]] + Po.S.wz[q[1]] + .5) or Po.S.res[q[1]]
			table.insert(w, { `{z.n} {k == "elem" and "Damage" or "Resistance"}  {k == "elem" and "+" or ""}{v}%`, c(q[2]), z = (k == "elem" and "" or "r") .. q[1] })
		end
		if k == "elem" and Po.S.ell > 0 then table.insert(w, { `Random element  +{Po.S.ell}%`, kolStat("el"), z = "el" }) end
		table.insert(w, "-")
		if k == "elem" then for _, q in ZYWK do table.insert(w, { Um.ZYW[q[1]].n .. ": " .. Um.ZYW[q[1]].st:lower(), cSZ }) end
		else table.insert(w, { "Up to 75% each", cSZ }) end
		return karta(1, `s{k}{Po.wersja}`, x, y, n:upper(), KOLS[k], OPIS[k], nil, w)
	end
	local w, b, z = { "-" }, BAZA[k] or {}, Po.zr[k]
	local pr = Rz.NAZ[k]:sub(1, 1) == "%" and "%" or ""
	if b[1] then table.insert(w, { `Base  {b[1]}{pr}`, cTXT }) end
	if k == "hp" then table.insert(w, { `Strength  +{Po.S.str}`, kolStat("str"), z = "str" }) elseif k == "mp" then table.insert(w, { `Intelligence  +{Po.S.int}`, kolStat("int"), z = "int" }) elseif k == "cel" then table.insert(w, { `Dexterity  +{Po.S.dex}%`, kolStat("dex"), z = "dex" })
	elseif k == "kryt" and Po.S.nadcel > 0 then table.insert(w, { `Accuracy above 100%  +{Po.S.nadcel}%`, kolStat("cel"), z = "cel" }) end
	if k == "czar" then local q = Po.eq.bron1 q = q and Rz.sila(q, "cdmg") table.insert(w, { q and `Staff  {q[1]}-{q[2]}` or "No staff  6-9", cTXT }) end
	if k == "os" then table.insert(w, { "Comes from armor and the skill tree", cSZ }) table.insert(w, { "Returns after 3 s without a hit", cSZ }) end
	if k == "atk" then local q = Po.eq.bron1 and Rz.sila(Po.eq.bron1, "dmg") table.insert(w, { q and `Weapon  {q[1]}-{q[2]}` or "Bare paws  4-6", cTXT }) end
	if b[2] and Po.lvl > 1 then table.insert(w, { `Level  +{b[2] * (Po.lvl - 1)}{pr}`, cTXT }) end
	if k == "kryt" and Po.S.kryc ~= 0 and Po.S.typ == "rozdzka" then table.insert(w, { `Spells  +{Po.S.kryc}{pr}`, kolStat("kryc") }) end
	local plus = Po.zr[k .. "p"] -- pierścienie i kołczany z "+3 Attack Damage"
	if plus and plus.rzeczy ~= 0 then table.insert(w, { `Items  +{plus.od}-{plus.do_} damage`, cZIE }) end
	if z.rzeczy ~= 0 then table.insert(w, { `Items  {z.rzeczy > 0 and "+" or ""}{z.rzeczy}{pr}`, z.rzeczy > 0 and cZIE or cCZE }) end
	if z.drzewo ~= 0 then table.insert(w, { `Skills  {z.drzewo > 0 and "+" or ""}{z.drzewo}{pr}`, z.drzewo > 0 and cNIE or cCZE }) end
	-- przykład na liczbach: sama nazwa nic nie mówi komuś, kto gra pierwszy raz
	local prz = k == "unik" and `Now: about {floor(Po.S.unik / 10 + .5)} of 10 hits miss you` or k == "kryt" and `Now: about {floor(Po.S.kryt / 10 + .5)} of 10 hits are strong` or nil
	if prz then table.insert(w, { prz, cSZ }) end
	for _, q in Pr.KLU do if q[2] == k and Po.S.spec[q[1]] then local n_ = Pr.MOCE[q[1]].d.n table.insert(w, { `{n_:sub(1, 1)}{n_:sub(2):lower()}  {q[3]}`, q[4] and cCZE or cZIE }) end end
	if Pr.CEO[k] then table.insert(w, "-") for i, t in Pr.CEO[k] do table.insert(w, { t, i == 1 and kolStat(k) or cSZ }) end end
	if k == "cel" then table.insert(w, "-") for _, t in { "Skills, staffs and wands always hit" } do table.insert(w, { t, cSZ }) end end
	if #w == 1 then table.insert(w, { (NOWE[k] or k == "krad" or k == "kolc") and "Get it in the skill tree" or "Nothing here yet", cSZ }) end
	karta(1, `s{k}{Po.wersja}{Po.lvl}`, x, y, n:upper(), KOLS[k], OPIS[k], nil, w)
end

-- ---------- drzewko ----------
-- heks z warstw: w = { grubość, kolor }, ..., a w środku f(q, r) (współrzędne od środka)
local function heks(x, y, r, w, f)
	local m = .866 * r
	local a, b = ceil(m) + 1, r + 1
	O.wz(x - a, y - b, 2 * a + 1, 2 * b + 1, function(q, s)
		local dx, dy = q - a, s - b
		local ax = abs(dx)
		local d = m - max(ax, ax * .5 + abs(dy) * .866)
		if d < 0 then return nil end
		for _, e in w do d -= e[1] if d < 0 then return e[2] end end
		return f(dx, dy)
	end)
end
local hMAP, hMAPJ, hMAPW = R.hx(PAL.mapa), R.hx(PAL.mapaj), R.hx(PAL.mapaw)
local cMAP, cMAPC, cMAPJ, cMAPW = c(PAL.mapa), c(PAL.mapac), c(PAL.mapaj), c(PAL.mapaw)
local cZLC = c(PAL.zlotoc)
local cMAPL = R.u32(R.mix(hMAPJ, R.hx(PAL.fioletj), .3)) -- drogi, których gracz jeszcze nie ma
local wu, sqrt = buffer.writeu32, math.sqrt
-- Tło ma być tłem: ciemna mapa i trzy ledwo widoczne krainy, bez siatki. Liczone na bieżąco w kratkach 4 na 4 piksele,
-- więc nie zajmuje pamięci i nie trzeba go przygotowywać w trakcie gry
local BAR = {}
for i = 1, 3 do BAR[i] = R.u32(R.mix(R.hx(PAL.mapac), R.hx(Po.KLASY[i].c), .13)) end
local BAY = { 0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5 }
local function tlo(b, vw, vh, X0, Y0, r)
	local v0 = (0 - Y0) // 4
	for v = v0, (vh - 1 - Y0) // 4 do
		local s0, s1 = max(0, v * 4 + Y0), min(vh - 1, v * 4 + 3 + Y0)
		local Y_ = (v * 4 + 2) / r
		for u = (0 - X0) // 4, (vw - 1 - X0) // 4 do
			local X_ = (u * 4 + 2) / r
			local d = sqrt(X_ * X_ + Y_ * Y_)
			local kol = cMAPC
			if d > 4 and d < MAY + 2 then
				-- odległość od granicy krain: trzy promienie ze środka
				local gr = 99
				if .866 * X_ - .5 * Y_ > 0 then gr = abs(.866 * Y_ + .5 * X_) end
				if Y_ > 0 then gr = min(gr, abs(X_)) end
				if -.866 * X_ - .5 * Y_ > 0 then gr = min(gr, abs(.866 * Y_ - .5 * X_)) end
				if min((d - 4) / 5, (gr - .5) / 1.6, (MAY + 2 - d) / 7) * 16 > BAY[v % 4 * 4 + u % 4 + 1] + .5 then kol = -Y_ > .5 * d and BAR[1] or X_ > 0 and BAR[2] or BAR[3] end
			end
			for q = max(0, u * 4 + X0), min(vw - 1, u * 4 + 3 + X0) do wu(b, (s0 * vw + q) * 4, kol) end
		end
		for s = s0 + 1, s1 do buffer.copy(b, s * vw * 4, b, s0 * vw * 4, vw * 4) end
	end
end
-- pełne koło jednej barwy
local function kolo(x, y, ro, k) for s = -ro, ro do local w = floor(sqrt(ro * ro - s * s) + .3) O.pkt(x - w, y + s, 2 * w + 1, 1, k) end end
local PLB = {} -- barwy płytek: wypełnienie, ramka zwykła i ramka zaczętej grupy
local function barwyPlyty(k)
	if not PLB[k] then local h = R.hx(k) PLB[k] = { R.u32(R.mix(R.hx(PAL.mapac), h, .24)), R.u32(R.mix(hMAP, h, .42)), R.farba(k)[2], R.u32(R.mix(h, R.hx(PAL.papier), .5)) } end
	return PLB[k]
end

-- duszki heksów: każdy wygląd rysuje się raz. stan: 0 zamknięty, 1 do wzięcia, 2 wykupiony, 3 na drodze pod myszą, 4 inna klasa
local HEK, POLW = {}, {}
local function polowa(s)
	local d = POLW[s]
	if not d then
		d = { w = s.w // 2, h = s.h // 2 } d.col = buffer.create(d.w * d.h * 4)
		for y = 0, d.h - 1 do for x = 0, d.w - 1 do
			-- z czterech pikseli wygrywa ten, który nie jest obwódką
			local k = 0
			for _, o in { 0, 1, s.w, s.w + 1 } do local v = buffer.readu32(s.col, (y * 2 * s.w + x * 2 + o) * 4) if v ~= 0 and (k == 0 or k == INK) then k = v end end
			wu(d.col, (y * d.w + x) * 4, k)
		end end
		POLW[s] = d
	end
	return d
end
local function ikonaHeksu(e, r)
	local duzy = e.typ ~= "m" and e.typ ~= "w" and e.typ ~= "r"
	if r < 9 and not duzy then return nil end
	-- główny heks klasy i mistrzostwo pokazują samą broń
	local br = e.typ == "k" and e.ik or e.rz
	local maly = br and Rz.ik(br) or Rz.znak(e.ik)
	if r >= 20 then return duzy and (br and maly or Rz.ik("z_" .. e.ik)) or maly
	elseif r >= 14 then return br and maly or duzy and maly or Zn[e.ik] and O.znakS(e.ik) or polowa(maly)
	elseif duzy or e.typ == "r" then return br and polowa(maly) or Zn[e.ik] and O.znakS(e.ik) or polowa(maly) end
	return nil
end
-- znak zamkniętego heksu: ciemniejszy, ale w swojej barwie, żeby dało się go rozpoznać
local CIE = {}
local function przyciemnij(s, ile)
	local k = ile * 10
	CIE[k] = CIE[k] or {}
	local d = CIE[k][s]
	if not d then
		d = { w = s.w, h = s.h, col = buffer.create(s.w * s.h * 4) }
		for i = 0, s.w * s.h - 1 do local v = buffer.readu32(s.col, i * 4) if v ~= 0 then wu(d.col, i * 4, v == INK and INK or R.u32(R.mix({ bit32.band(v, 255), bit32.band(bit32.rshift(v, 8), 255), bit32.band(bit32.rshift(v, 16), 255) }, hMAP, ile))) end end
		CIE[k][s] = d
	end
	return d
end
-- fil: nil bez filtra, 1 pasuje, 0 nie pasuje
local function duszekHeksu(e, r, ro, stan, fil)
	local zn = nil -- heks z kilkoma premiami pokazuje małe znaczki wszystkich
	if r >= 14 and (e.typ == "w" or e.typ == "m") and not (r == 14 and e.typ == "m") then local l = #e.st > 0 and e.st or e.bst if #l > 1 then zn = {} for i, b in l do zn[i] = b[1] end if e.wyb and not e.ma then zn[#zn] = "kazda" end end end
	if e.ik == "brama" then zn = nil end
	local wn = e.typ == "w" or e.typ == "r"
	local k = `{r} {e.typ} {stan} {e.gal.c} {e.ik} {e.rz} {zn and table.concat(zn, "+")} {#e.st} {fil}`
	local s = HEK[k]
	if s then return s end
	local a, b = ceil(.866 * ro) + 6, ro + 6
	s = { w = 2 * a + 1, h = 2 * b + 1 } s.col = buffer.create(s.w * s.h * 4)
	HEK[k] = s
	local f = R.farba(e.gal.c)
	local duzy, moc = e.typ ~= "m" and not wn, e.typ == "k" or e.typ == "t"
	local hK = R.hx(e.gal.c)
	-- zamknięty heks: spokojne, ciemne wypełnienie; duże zdolności mają żywą ramkę, bo to one są celem
	local bar = R.u32(R.mix(hMAPW, hK, stan == 4 and .1 or duzy and .85 or .5))
	local jas = R.u32(R.mix(R.hx(PAL.mapac), hK, stan == 4 and 0 or duzy and .4 or .34))
	local ciem = jas
	local otw = stan > 0 and stan < 4 or stan == 5
	local cel_ = stan == 3 and cZOL or stan == 5 and c(PAL.czerj) -- droga pod myszą: złota, a czerwona, gdy brakuje punktów
	local ram = r >= 14
	local W
	if duzy then
		local z1, z2 = stan == 2 and cZOL or otw and cZLC or bar, stan == 2 and cZLC or otw and f[2] or jas
		if r >= 20 then W = { { 1, otw and PAP or INK }, { 2, INK }, { 3, z1 }, { 1, INK }, { 2, z2 }, { 1, INK } } if moc then W = { { 1, otw and PAP or INK }, { 2, INK }, { 2, z2 }, { 1, INK }, { 4, z1 }, { 1, INK }, { 1, z2 }, { 1, INK } } end
		elseif ram then W = { { 1, otw and PAP or INK }, { 1, INK }, { 2, z1 }, { 1, INK }, { 1, z2 }, { 1, INK } }
		else W = { { 1, otw and PAP or INK }, { 1, INK }, { 2, z1 }, { 1, INK } } end
	elseif wn and r >= 9 then
		-- kilka premii: podwójna ramka; ryzyko: ramka czerwona
		local z = e.typ == "r" and (stan == 2 and c(PAL.czer) or otw and c(PAL.czer) or bar) or stan == 2 and cZOL or otw and f[2] or bar
		W = r >= 14 and { { 1, otw and PAP or INK }, { 1, INK }, { r == 20 and 2 or 1, z }, { 1, INK }, { 1, stan == 2 and cZOL or otw and c(PAL.latarnia) or jas }, { r == 20 and 1 or 0, INK } } or { { 1, otw and PAP or INK }, { 1, INK }, { 2, z } }
	elseif r < 9 then W = { { 1, otw and PAP or INK }, { 1, stan == 2 and cZOL or cel_ or stan == 1 and f[2] or bar } }
	else W = { { 1, otw and PAP or INK }, { ram and otw and 2 or 1, INK }, { (stan == 0 or not ram) and 1 or 2, stan == 2 and cZOL or cel_ or stan == 1 and f[2] or bar } } end
	if fil == 1 and not otw then W[1] = { r >= 14 and 2 or 1, PAP } end
	O.naBuforze(s.col, s.w, s.h, function()
		heks(a, b, ro, W, function(dx, dy)
			if stan == 2 then
				if dy < -ro * .3 and (dx + dy) % 3 == 0 then return f[1] end
				return dy > ro * .28 and (dx + dy) % 4 == 0 and f[4] or f[2]
			elseif cel_ then return (dx + dy) % 3 == 0 and cel_ or KREM
			elseif stan == 1 then return (dx + dy) % 6 == 0 and KROP or KREM end
			return (dx + dy) % 4 == 0 and ciem or jas
		end)
		if duzy and ram then
			-- kamienie na rogach; heksy z mocą klasy mają większe
			local g = moc and 1 or 0
			for q = 0, 5 do
				local w = math.rad(q * 60 + 30)
				local sx, sy = a + floor(math.cos(w) * (ro - 1) + .5), b + floor(math.sin(w) * (ro - 1) + .5)
				if r < 20 then sx, sy = a + floor(math.cos(w) * (ro - 2) + .5), b + floor(math.sin(w) * (ro - 2) + .5) end
				O.pkt(sx - 3 - g, sy - 3 - g, 7 + 2 * g, 7 + 2 * g, INK) O.pkt(sx - 2 - g, sy - 2 - g, 5 + 2 * g, 5 + 2 * g, stan == 2 and cZOL or otw and f[2] or bar) O.pkt(sx - 1 - g, sy - 1 - g, 2 + g, 2 + g, otw and PAP or c(PAL.fioletj))
			end
		end
		local ik = not zn and ikonaHeksu(e, r)
		if zn then
			-- dwa znaczki po skosie, trzy w trójkącie
			local u = #zn == 2 and { { -6, -4 }, { 6, 4 } } or { { -7, -5 }, { 7, -5 }, { 0, 7 } }
			if r == 14 then u = #zn == 2 and { { -4, -4 }, { 4, 4 } } or { { -5, -4 }, { 5, -4 }, { 0, 5 } } elseif e.typ == "m" then u = { { -5, -4 }, { 5, 4 } } end
			for i, q in u do local s1 = O.znakS(zn[i]) O.ikonaSr(stan == 0 and fil ~= 1 and przyciemnij(s1, .4) or s1, a + q[1], b + q[2]) end
		end
		if ik then O.ikonaSr(stan == 4 and O.przygas(ik) or stan == 0 and fil ~= 1 and przyciemnij(ik, duzy and .15 or .4) or ik, a, b) end
		if stan == 4 then local z = Rz.znak("klodka") O.ikonaSr(r >= 14 and z or polowa(z), a, b + (r >= 14 and floor(ro * .45) or 2)) end
	end)
	if fil == 0 then -- nie pasuje do filtra: prawie znika w tle
		for i = 0, s.w * s.h - 1 do local v = buffer.readu32(s.col, i * 4) if v ~= 0 then wu(s.col, i * 4, R.u32(R.mix({ bit32.band(v, 255), bit32.band(bit32.rshift(v, 8), 255), bit32.band(bit32.rshift(v, 16), 255) }, R.hx(PAL.mapac), otw and .5 or .66))) end end
	end
	return s
end
-- heksy pierwszego widoku drzewka rysują się zawczasu, w wolnych chwilach gry: okno otwiera się wtedy bez zacięcia
function Pa.zadania(l)
	local r = ZOOM[O.FH < 480 and 2 or 1]
	for v = 1, 2 do for _, e in Po.WEZ do table.insert(l, function() if v == 1 and Po.klasa then return end duszekHeksu(e, r, floor(r * ROZ[e.typ]), e.kl and 1 or 0, v == 1 and not e.kl and 0 or nil) end) end end
end

function przybliz(i, mx, my)
	local p = PAN.drzewo
	-- zmiana przybliżenia: punkt pod myszą zostaje na swoim miejscu
	local n = math.clamp(i, 1, #ZOOM)
	if n == p.zo then return end
	local st = p.r
	p.zo, p.ruszona = n, true ukladDrzewa(p)
	local f = p.r / st
	p.ox, p.oy = (p.ox + mx) * f - mx, (p.oy + my) * f - my
	p.cx, p.cy = p.ox, p.oy
	X.dzwiek("klik")
end
local function granice(p, x, y)
	local mx, my = max(0, p.ex - ceil(p.vw / 2)), max(0, p.ey - ceil(p.vh / 2))
	return math.clamp(x, -mx, mx + (p.suma and O.FW > 900 and 204 or 0)), math.clamp(y, -my, my) -- obok listy premii mapa może odjechać dalej w lewo
end

local function odcinek(x0, y0, x1, y1, ra, rb, g, k, luk)
	-- linia tylko między brzegami heksów; luk = o ile środek jest wygięty w bok
	local d = sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
	local a, b = max(0, ra * .84 - 2), d - max(0, rb * .84 - 2)
	local ux, uy = (x1 - x0) / d, (y1 - y0) / d
	for t = floor(a), ceil(b) do local w = luk and luk * 4 * t / d * (1 - t / d) or 0 O.pkt(floor(x0 + ux * t - uy * w + .5) - g // 2, floor(y0 + uy * t + ux * w + .5) - g // 2, g, g, k) end
end
local PUSTA = {}
local GRU = { [20] = { 9, 5, 7, 3 }, [14] = { 7, 3, 5, 1 }, [9] = { 5, 3, 3, 1 }, [6] = { 3, 1, 3, 1 } }
local GLK = { [20] = 1.15, [14] = .8, [9] = .52, [6] = .36 }
local NAK = { { 3.4, -3.6 }, { 5.8, .25 }, { -5.8, .25 } } -- tabliczki z nazwami klas, w promieniach heksu
-- rysuje kawałek mapy vw na vh do obrazu b: tło, połączenia, heksy; X0, Y0 = środek mapy we współrzędnych kawałka
local function skladaj(p, b, vw, vh, X0, Y0)
	local r, naDr = p.r, p.naDr
	local fil = p.fil and FIL[p.fil].ma
	tlo(b, vw, vh, X0, Y0, r)
	local G = GRU[r]
	local roS = floor(r * 1.8)
	O.naBuforze(b, vw, vh, function()
		local function widac(x, y, m, n) return x > -m and y > -(n or m) and x < vw + m and y < vh + (n or m) end
		-- płytki ścieżek: od razu widać, które heksy należą do siebie, gdzie jest ich koniec i jak grupa się nazywa
		local pl = {}
		for _, q in PLYTY do
			local x, y = X0 + floor(q.x * r + .5), Y0 + floor(q.y * r + .5)
			if widac(x, y, 17 * r + 30, 17 * r + 14) then
				local k, ile = barwyPlyty(q.c), 0
				for _, j in q.czl do if Po.kup[j] then ile += 1 end end
				local ra, gr = Po.kup[q.i] and cZLC or ile > 0 and k[3] or k[2], r >= 14 and 2 or 1
				for f = 1, 2 do for _, o in q.k do
					local a, b, s = X0 + floor(o[1] * r + .5), Y0 + floor(o[2] * r + .5), floor(o[3] * r)
					if widac(a, b, s + 2) then kolo(a, b, f == 1 and s or s - gr, f == 1 and ra or k[1]) end
				end end
				table.insert(pl, { q, x, q.pod > 0 and y + floor(q.ro * r) + (r < 14 and 2 or 1) or y - floor(q.ro * r) - (r < 14 and 8 or 10), Po.kup[q.i] })
			end
		end
		local lin = {}
		for _, l in Po.LACZ do
			local a, q = p.wz[l[1]], p.wz[l[2]]
			local x0, y0, x1, y1 = X0 + (a and a.hx or 0), Y0 + (a and a.hy or 0), X0 + q.hx, Y0 + q.hy
			if min(x0, x1) < vw + 5 and max(x0, x1) > -5 and min(y0, y1) < vh + 5 and max(y0, y1) > -5 then
				local ma = (l[1] == 0 or Po.kup[l[1]]) and Po.kup[l[2]]
				local dr_ = not ma and naDr[l[1]] and naDr[l[2]]
				-- droga do cudzej klasy znika po wyborze
				if ma or l[1] ~= 0 or not Po.klasa then
					local bli = Po.kup[l[1]] or Po.kup[l[2]] or l[1] == 0
					local kol = ma and cZLC or dr_ and (p.stac and PAP or c(PAL.czerj)) or bli and c(PAL.fioletj) or cMAPL
					table.insert(lin, { x0, y0, x1, y1, a and a.ro or roS, q.ro, (ma or dr_) and 0 or 2, kol, ma or dr_ or bli, l[3] and l[3] * r })
				end
			end
		end
		-- dalekie połączenia są cienkie i bez obwódki; gruba linia to tylko droga gracza
		for _, l in lin do if l[9] then odcinek(l[1], l[2], l[3], l[4], l[5], l[6], G[1 + l[7]], INK, l[10]) end end
		for _, l in lin do odcinek(l[1], l[2], l[3], l[4], l[5], l[6], G[2 + l[7]], l[8], l[10]) end
		for i, w in p.wz do
			local x, y = X0 + w.hx, Y0 + w.hy
			if widac(x, y, w.ro + 8) then
				local stan = Po.kup[i] and 2 or Po.zamkniety(i) and 4 or naDr[i] and (p.stac and 3 or 5) or Po.dostepny(i) and 1 or 0
				local e, f = Po.WEZ[i], nil
				if not Po.klasa and not e.kl then f = 0 -- przy wyborze klasy liczą się tylko trzy heksy
				elseif fil and not e.kl then f = 0 for _, q in e.st do if fil[q[1]] then f = 1 end end for _, q in e.bst or PUSTA do if fil[q[1]] then f = 1 end end end
				local s = duszekHeksu(e, r, w.ro, stan, f)
				O.plat(s, x - s.w // 2, y - s.h // 2)
			end
		end
		for _, q in pl do if r >= 14 or not q[1].mala or r == 9 and q[4] then O.napisSr(q[1].n, q[2], q[3], q[4] and cZOL or barwyPlyty(q[1].c)[4], 1) end end
		-- środek: kotek
		if widac(X0, Y0, 45) then
			heks(X0, Y0, roS, { { 1, PAP }, { r >= 14 and 2 or 1, INK }, { r >= 14 and 3 or 2, cZOL }, { 1, INK }, { r >= 14 and 2 or 0, cZLC }, { r >= 14 and 1 or 0, INK } }, function(dx, dy) return (dx + dy) % 6 == 0 and KROP or KREM end)
			O.ikonaSr(Pa.glowa(GLK[r]), X0, Y0 - 1)
		end
		for i, q in NAK do
			local kl = Po.KLASY[i]
			local x, y = X0 + floor(q[1] * r), Y0 + floor(q[2] * r)
			local k = r >= 14 and 2 or 1
			local w = O.dlN(kl.n, k) + (k == 2 and 12 or 8)
			if widac(x, y, w, 14) then
				local szary = Po.klasa and Po.klasa ~= i
				O.owal(x - w // 2, y - 6 * k, w, 12 * k, 3, INK) O.owal(x - w // 2 + k, y - 5 * k, w - 2 * k, 10 * k, k == 2 and 3 or 0, szary and cMAPJ or R.farba(kl.c)[2])
				O.napisSr(kl.n, x, y, szary and c(PAL.fioletj) or PAP, k)
			end
		end
	end)
end
-- odświeża obraz okna mapy: przy przesuwaniu dorysowuje tylko odsłonięte paski, a przy zmianie drogi pod myszą tylko jej okolicę
local function kawalek(p, x, y, w, h)
	x, y, w, h = max(0, x), max(0, y), min(p.vw, x + w) - max(0, x), min(p.vh, y + h) - max(0, y)
	if w < 1 or h < 1 then return end
	local b = buffer.create(w * h * 4)
	skladaj(p, b, w, h, p.vw // 2 - p.oX - x, p.vh // 2 - p.oY - y)
	for s = 0, h - 1 do buffer.copy(p.obr, ((y + s) * p.vw + x) * 4, b, s * w * 4, w * 4) end
end
local function odswiez(p, cel, droga, od)
	local vw, vh, oX, oY = p.vw, p.vh, floor(p.ox + .5), floor(p.oy + .5)
	local kl = `{p.r} {Po.wersjaD} {vw} {vh} {p.fil}`
	local stac = droga ~= nil and #droga <= Po.punkty
	local naDr = p.naDr or PUSTA
	cel = droga and cel
	local zmiana = cel ~= p.celD or cel ~= nil and stac ~= p.stac
	if zmiana or p.klucz ~= kl then
		naDr = PUSTA
		if droga then naDr = { [od] = true } for _, i in droga do naDr[i] = true end end
		p.stac = stac
	end
	local dx, dy = oX - (p.oX or 0), oY - (p.oY or 0)
	if p.klucz ~= kl or abs(dx) > vw // 2 or abs(dy) > vh // 2 then
		p.klucz, p.naDr, p.celD, p.oX, p.oY = kl, naDr, cel, oX, oY
		if not p.obr or buffer.len(p.obr) ~= vw * vh * 4 then p.obr, p.obr2 = buffer.create(vw * vh * 4), buffer.create(vw * vh * 4) end
		skladaj(p, p.obr, vw, vh, vw // 2 - oX, vh // 2 - oY)
		return
	end
	if dx ~= 0 or dy ~= 0 then
		p.oX, p.oY = oX, oY
		local a, b = p.obr, p.obr2
		for s = max(0, -dy), min(vh, vh - dy) - 1 do buffer.copy(b, (s * vw + max(0, -dx)) * 4, a, ((s + dy) * vw + max(0, dx)) * 4, (vw - abs(dx)) * 4) end
		p.obr, p.obr2 = b, a
		if dy ~= 0 then kawalek(p, 0, dy > 0 and vh - dy or 0, vw, abs(dy)) end
		if dx ~= 0 then kawalek(p, dx > 0 and vw - dx or 0, 0, abs(dx), vh) end
	end
	if zmiana then
		local kolD = p.stacN ~= p.stac
		p.stacN = p.stac
		local x0, y0, x1, y1 = 1e6, 1e6, -1e6, -1e6
		for _, q in { { p.naDr, naDr }, { naDr, p.naDr } } do
			for i in q[1] do if not q[2][i] or i == p.celD or i == cel or kolD then local w = p.wz[i] x0, y0, x1, y1 = min(x0, w.hx), min(y0, w.hy), max(x1, w.hx), max(y1, w.hy) end end
		end
		p.naDr, p.celD = naDr, cel
		local m = ceil(3.3 * p.r) + 8
		if x1 >= x0 then kawalek(p, x0 - m + vw // 2 - oX, y0 - m + vh // 2 - oY, x1 - x0 + 2 * m, y1 - y0 + 2 * m) end
	end
end
local PUL = {}
local function pierscien(ro)
	-- pulsująca ramka wokół heksu do wzięcia
	local s = PUL[ro]
	if not s then
		s = { w = 2 * ro + 5, h = 2 * ro + 5 } s.col = buffer.create(s.w * s.h * 4)
		O.naBuforze(s.col, s.w, s.h, function() heks(ro + 2, ro + 2, ro, { { 1, cZOL } }, function() return nil end) end)
		PUL[ro] = s
	end
	return s
end
local function oknoMapy(p, px, py) return { px + p.vx, py + p.vy, px + p.vx + p.vw, py + p.vy + p.vh } end
local function rysDrzewo(p, px, py, czas, dt)
	if not Po.klasa and not p.trzy then p.trzy = true for i, e in Po.WEZ do if e.kl then Pa.naHeks(i) p.ox, p.oy = p.cx, p.cy break end end end
	-- mapa płynnie dojeżdża do celu
	if p.cx and not (ciag and ciag.mapa) then
		p.cx, p.cy = granice(p, p.cx, p.cy)
		local e = 1 - math.exp(-11 * dt)
		p.ox += (p.cx - p.ox) * e p.oy += (p.cy - p.oy) * e
		if abs(p.cx - p.ox) + abs(p.cy - p.oy) < .8 then p.ox, p.oy = p.cx, p.cy end
	end
	p.ox, p.oy = granice(p, p.ox, p.oy)
	-- droga do wskazanego heksu
	local cel, droga, od = nil, nil, nil
	if X.dotyk then cel = wybrany and wybrany.typ == "wez" and wybrany.id
	elseif not (ciag and ciag.ruch) then local n, s = pod(kx, ky) if n == "drzewo" and s and s.typ == "wez" then cel = s.id end end
	if cel and Po.klasa and not Po.kup[cel] then droga, od = Po.droga(cel) end
	odswiez(p, cel, droga, od)
	O.wklej(p.obr, p.vw, p.vh, px + p.vx, py + p.vy)
	local x0, y0, x1, y1 = px + p.vx, py + p.vy, px + p.vx + p.vw, py + p.vy + p.vh
	local function wOknie(x, y, m) return x > x0 + m and x < x1 - m and y > y0 + m and y < min(y1, O.FH) - m end
	local sx, sy = x0 + p.vw // 2 - floor(p.ox + .5), y0 + p.vh // 2 - floor(p.oy + .5)
	-- światełka płyną po wykupionych drogach, a heksy do wzięcia pulsują
	for _, l in Po.LACZ do
		if (l[1] == 0 or Po.kup[l[1]]) and Po.kup[l[2]] then
			local a, b = p.wz[l[1]], p.wz[l[2]]
			local ax, ay, bx, by = a and a.hx or 0, a and a.hy or 0, b.hx, b.hy
			local luk = (l[3] or 0) * p.r
			if ax * ax + ay * ay > bx * bx + by * by then ax, ay, bx, by = bx, by, ax, ay a, b = b, a luk = -luk end
			local d = sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
			local t = (czas * 26 / d) % 1
			local wl = luk * 4 * t * (1 - t) / d
			local x, y = floor(sx + ax + (bx - ax) * t - (by - ay) * wl), floor(sy + ay + (by - ay) * t + (bx - ax) * wl)
			if t * d > (a and a.ro or p.r * 1.8) * .8 and (1 - t) * d > (b and b.ro or p.r * 1.8) * .8 and wOknie(x, y, 4) then O.pkt(x - 2, y - 2, 5, 5, cZOL) O.pkt(x - 1, y - 1, 3, 3, PAP) end
		end
	end
	if Po.punkty > 0 or not Po.klasa then
		local f = floor(czas * 6) % 4
		f = f == 3 and 1 or f
		for i, w in p.wz do
			if Po.dostepny(i) and not (droga and i == cel) then
				local s = pierscien(w.ro + 1 + (Po.klasa and f or f * 2))
				local x, y = sx + w.hx - s.w // 2, sy + w.hy - s.h // 2
				if x < x1 and y < y1 and x + s.w > x0 and y + s.h > y0 then O.platW(s, x, y, x0, y0, x1, y1) end
			end
		end
		-- podpowiedź dla tych, którzy nie wiedzą, dokąd iść: następny heks w stronę najbliższej dużej zdolności
		local pol = Po.polec()
		local w = pol and p.wz[pol]
		if w and not (droga and pol == cel) then
			local x, y = sx + w.hx, sy + w.hy - w.ro - 8 - floor(abs(sin(czas * 4)) * 6)
			if wOknie(x, y - 24, 26) then
				for q = 0, 1 do local kk, o = q == 0 and INK or cZOL, 2 - 2 * q for i = 0, 6 do O.pkt(x - 6 + i - o, y - 7 + i, 13 - 2 * i + 2 * o, 1 + o, kk) end end
				local sz = O.dlN("GOOD PICK", 1) + 10
				O.owal(x - sz // 2, y - 24, sz, 15, 3, INK) O.napisSr("GOOD PICK", x, y - 17, cZOL, 1)
			end
		end
	end
	-- górny pasek obok przycisków Robloxa: tytuł, punkty, klasa, reset i zamknięcie
	O.zPamieci("dgora", `{Po.punkty} {p.w} {p.hh} {p.lewa} {p.prawa} {Po.klasa} {X.dotyk} {p.suma} {p.przy.typ}`, p.w, p.hh, px, py, function()
		local f, hh, eh = R.farba(PAL.oknod), p.hh, p.eh
		if p.vy > 0 then O.pkt(0, 0, p.w, hh, f[2]) O.pkt(0, 0, p.w, 2, f[1]) O.pkt(0, hh - 6, p.w, 3, f[4]) O.pkt(0, hh - 3, p.w, 3, INK) end
		local x, y = p.lewa, p.gora[1].y
		local sr = y + eh // 2
		if p.prawa - p.lewa > 990 then O.napisSr("SKILL TREE", x, sr, PAP, 2, true) x += O.dlN("SKILL TREE", 2) + 14 end
		local sz = max(110, O.dlN(`POINTS {Po.punkty}`, 2) + 18)
		O.owal(x, y, sz, eh, 5, INK) O.owal(x + 2, y + 2, sz - 4, eh - 4, 5, cMAP)
		O.napisSr(`POINTS {Po.punkty}`, x + sz // 2, sr, Po.punkty > 0 and cZOL or PAP, 2)
		if Po.klasa then
			local q = Po.KLASY[Po.klasa]
			local w = O.dlN(q.n, 2) + 18
			O.owal(x + sz + 8, y, w, eh, 5, INK) O.owal(x + sz + 10, y + 2, w - 4, eh - 4, 5, R.farba(q.c)[2]) O.napisSr(q.n, x + sz + 8 + w // 2, sr, PAP, 2)
		end
		local a, b = p.gora[2], p.gora[1]
		O.owal(a.x, a.y, a.w, a.h, 5, INK) O.owal(a.x + 2, a.y + 2, a.w - 4, a.h - 4, 5, cMAPJ) O.napisSr("RESET", a.x + a.w // 2, sr, PAP, 2)
		a = p.przy
		if a.typ then O.owal(a.x, a.y, a.w, a.h, 5, p.suma and PAP or INK) O.owal(a.x + 2, a.y + 2, a.w - 4, a.h - 4, 5, p.suma and c(PAL.oknod) or c(PAL.zielc)) O.napisSr("BONUSES", a.x + a.w // 2, sr, p.suma and cZOL or PAP, 2) end
		O.owal(b.x, b.y, b.w, b.h, 5, INK) O.owal(b.x + 2, b.y + 2, b.w - 4, b.h - 4, 5, c(PAL.czer)) O.napisSr("X", b.x + b.w // 2, sr, PAP, 2)
	end)
	-- na dole filtry i przybliżenie
	local dol = p.gora[3].h + 12
	O.zPamieci("ddol", `{p.zo} {p.w} {#p.st} {p.fil} {X.dotyk} {p.ruszona}`, p.vw, dol + 24, x0, y1 - dol - 24, function()
		for _, s in p.st do
			local x, y = s.x, s.y - (p.h - dol - 24)
			if s.typ == "zoom" then
				local slab = s.id < 0 and p.zo == 1 or s.id > 0 and p.zo == #ZOOM
				O.owal(x, y, s.w, s.h, 5, INK) O.owal(x + 2, y + 2, s.w - 4, s.h - 4, 3, slab and cMAPJ or c(PAL.oknod)) O.napisSr(s.id < 0 and "+" or "-", x + s.w // 2, y + s.h // 2, slab and cMAPW or PAP, 3)
			elseif s.typ == "filtr" then
				local q, wl = FIL[s.id], p.fil == s.id
				O.owal(x, y, s.w, s.h, 5, wl and PAP or INK) O.owal(x + 2, y + 2, s.w - 4, s.h - 4, 3, wl and c(PAL.oknod) or cMAP)
				O.ikonaSr(O.znakS(q.ik), s.same and x + s.w // 2 or x + 13, y + s.h // 2)
				if not s.same then O.napisSr(q.n, x + 22, y + s.h // 2, wl and cZOL or PAP, 1, true) end
			end
		end
		if not p.ruszona and (Po.klasa or p.vh > 330) and not Pa.nauka then local t = X.dotyk and "Drag to look around" or "Drag to look around, scroll to zoom" O.owal(8, 0, O.szer(t) + 16, 20, 3, INK) O.tekst(t, 16, 5, c(PAL.fioletj)) end
	end)
	if p.suma and p.lista then Pr.lista(p, px, py) end
	if p.wybor then if Po.kup[p.wybor.i] then Pr.wybor(p) else p.wybor = nil end end
	if not Po.klasa then
		-- wybór klasy: napis kołysze się nad mapą
		local k = p.vw > 900 and 4 or p.vh > 330 and 3 or 2
		local w, h = O.dlN("CHOOSE YOUR CLASS", k) + 28, k * 8 + 28
		local x, y = x0 + (p.vw - w) // 2, y0 + (k == 4 and 22 or k == 3 and 8 or p.vh - h - 5) + floor(sin(czas * 3) * 1.5) -- na małym ekranie pod heksami klas
		O.zPamieci("dwyb", `{k}`, w, h, x, y, function()
			O.owal(0, 0, w, h, 7, INK) O.owal(2, 2, w - 4, h - 4, 5, cZLC) O.owal(4, 4, w - 8, h - 8, 5, cMAP)
			O.napisSr("CHOOSE YOUR CLASS", w // 2, 9 + k * 4, cZOL, k)
			O.napisSr("ONLY ONCE, FOREVER", w // 2, h - 14, PAP, k == 2 and 1 or 2)
		end)
	end
end
-- animacje na mapie: kolejne heksy drogi rozbłyskują jeden po drugim, a wybór klasy to duży wybuch
local function rysBlysk(p, dt)
	local bl = p.blysk
	if not bl then return end
	bl.w += dt
	if bl.w > bl.dl or not p.otw then p.blysk = nil return end
	local x0, y0, x1, y1 = p.x + p.vx, p.y + p.vy, p.x + p.vx + p.vw, p.y + p.vy + p.vh
	local function kropka(x, y, q, k)
		x, y = floor(x), floor(y)
		if x > x0 + q and x < x1 - q and y > y0 + q and y < y1 - q then O.pkt(x - q // 2 - 1, y - q // 2 - 1, q + 2, q + 2, INK) O.pkt(x - q // 2, y - q // 2, q, q, k) end
	end
	for j, i in bl.l do
		local t = bl.w - (j - 1) * .07
		if t > 0 and t < .45 then
			local w = p.wz[i]
			local hx, hy = naMapie(p, w)
			if t > .02 and j > (bl.gral or 0) then bl.gral = j if j > 1 then X.dzwiek("klik", .5) end end
			for q = 0, 11 do
				local a, ro = q * math.pi / 6 + t, w.ro * (.6 + t * 3.4)
				kropka(hx + math.cos(a) * ro, hy + math.sin(a) * ro, t < .22 and 5 or 3, q % 3 == 0 and PAP or cZOL)
			end
			if t < .1 then local s = pierscien(w.ro + 3) O.platW(s, hx - s.w // 2, hy - s.h // 2, x0, y0, x1, y1) end
		end
	end
	if bl.kl then
		local q, w = Po.KLASY[bl.kl], p.wz[bl.l[1]]
		local hx, hy = naMapie(p, w)
		local t, f = bl.w, R.farba(q.c)
		-- promienie w barwie klasy i napis, który wskakuje z rozmachem
		for i = 0, 17 do
			local a = i * math.pi / 9 + t * .8
			local ro = w.ro + (1 - (1 - min(1, t / .8)) ^ 3) * (i % 2 == 0 and 190 or 130)
			for k = 0, 3 do if t < 1 then kropka(hx + math.cos(a) * (ro - k * 16), hy + math.sin(a) * (ro - k * 16), 8 - k * 2, k == 0 and PAP or i % 2 == 0 and cZOL or f[2]) end end
		end
		for i = 0, 1 do local ti = t - i * .12 if ti > 0 and ti < .5 then local s = pierscien(w.ro + 2 * floor(ti * 90)) O.platW(s, hx - s.w // 2, hy - s.h // 2, x0, y0, x1, y1) end end
		if t < bl.dl - .3 or t % .1 < .06 then
			local e = min(1, t * 5)
			O.napisSr(q.n .. "!", (x0 + x1) // 2, floor(y0 + 74 + (1 - e) * 40), t % .3 < .15 and cZOL or PAP, e < 1 and 4 or 6)
		end
	end
end
local GL = {}
function Pa.glowa(k)
	if not GL[k] then local st = K.nowy() K.krok(st, 1 / 60, { v = 0, skret = 0, przysp = 0, glowa = 0 }) GL[k] = K.portret(k) end
	return GL[k]
end
local cSPE = c(PAL.szl)
local ZBR = { miecz = "With a sword:", luk = "With a bow:", rozdzka = "With a staff:", krotka = "With a one-handed sword:", dluga = "With a long sword or a spear:", ciezka = "With a hammer or a battle axe:", sztylet = "With a dagger:", luki = "With a regular bow:", kusza = "With a crossbow:", armata = "With a cannon:",
	kostury = "With a wooden or gem staff:", rozdzki = "With a wand:", burza = "With a storm staff:", lod = "With an ice staff:", zar = "With a fire staff:" }
local function kartaWezla(i, x, y, tylko)
	local e = Po.WEZ[i]
	local w = { "-" }
	local function st(l) for _, b in l do table.insert(w, { Rz.opis(b[1], b[2]), b[2] < 0 and cCZE or Zn[b[1]] and kolStat(b[1]) or cZIE, z = Zn[b[1]] and b[1] }) end end
	if e.wyb and not Po.kup[i] then
		st(e.baza) table.insert(w, { `+{e.wyb} to one Attribute`, kolStat("kazda"), z = "kazda" }) table.insert(w, { "You choose: Strength, Dexterity", cSZ }) table.insert(w, { "or Intelligence", cSZ })
	else st(e.st) end
	if e.bst then
		local ma = Po.zBronia(e.br)
		if #e.st > 0 then table.insert(w, "-") end
		table.insert(w, { ZBR[e.br], ma and cNIE or cCZE }) st(e.bst)
	end
	if e.d and e.d.wzm then table.insert(w, { `{e.d.wzm}% more damage`, cSPE }) end -- mnoży wszystko, a nie dodaje się do innych procentów
	if e.d and e.d.op then table.insert(w, { e.d.op, e.d.spec and cSPE or cSZ }) end
	if e.d and e.d.wada then table.insert(w, { e.d.wada, cCZE }) end
	table.insert(w, "-")
	local tap = X.dotyk and "Tap again" or "Click"
	if Po.kup[i] then table.insert(w, { e.kl and "Your class" or "Unlocked", cNIE }) if e.wyb then table.insert(w, { tap .. " to change the Attribute", cSZ }) end
	elseif Po.zamkniety(i) then table.insert(w, { "You already chose another class", cCZE })
	elseif e.kl then
		table.insert(w, { "You choose a class only once!", cCZE })
		table.insert(w, { PAN.drzewo.pewny == i and tap .. " to choose it forever" or X.dotyk and "Tap again to choose" or "Click to choose", cSZ })
	elseif not Po.klasa then table.insert(w, { "Choose your class first", cCZE })
	else
		local l = Po.droga(i)
		local n = l and #l or 0
		if n > Po.punkty then table.insert(w, { n == 1 and "Level up to get a point" or `Needs {n} points, you have {Po.punkty}`, cCZE })
		else table.insert(w, { n == 1 and tap .. " to unlock" or `{tap} to buy this path: {n} points`, cSZ }) end
	end
	local rodz = e.typ == "w" and "Combo hex" or e.typ == "r" and "Risky hex" or e.typ == "k" and "Main class hex" or e.d and e.d.wada and "Keystone" or e.rz and "Weapon mastery" or e.typ == "t" and "Ultimate class hex" or e.typ == "m" and "Hex" or e.s > 3 and "Border hex" or "Class hex"
	if tylko then
		local sz = max(176, O.szer(rodz) + O.szer(Po.NAZWY[e.s]) + 40, O.szTyt(e.d and e.d.n or e.gal.n))
		for _, q in w do if q ~= "-" then sz = max(sz, O.szer(q[1]) + (q.z and 45 or 28)) end end
		return sz
	end
	return karta(1, `w{i}{Po.wersjaD}{Po.wersja}{Po.punkty}{PAN.drzewo.pewny}`, x, y, e.d and e.d.n or e.gal.n, e.gal.c, rodz, Po.NAZWY[e.s], w)
end

-- miejsca, do których pasuje przedmiot: gruba złota ramka i kropkowane światło
local function swiecStrony(f, czas, k1, k2)
	if PAN.ekw.tab ~= "rz" then return end
	local t = naStronach(f)
	for _, q in PAN.ekw.st do if q.typ == "nrs" and t[q.id] and q.id ~= PAN.ekw.str then O.obrys(PAN.ekw.x + q.x, PAN.ekw.y + q.y, q.w, q.h, 2, czas % .5 < .25 and k1 or k2) end end
end
local function swiec(e, it, czas)
	if not e.otw then return end -- na wąskim ekranie ekwipunek jest schowany pod skrytką
	local k = czas % .5 < .25 and cZOL or c(PAL.zlotoc)
	if it.d.kr then
		if e.wyb and e.wyb.cel then return end
		-- włóczka: ramka w jej kolorze na rzeczach, które może ulepszyć; reszta przygasa
		local f = R.farba(Rz.JAK[it.jak].ram)
		swiecStrony(function(r) return Rz.moze(r, it) end, czas, f[1], f[2])
		for _, q in e.st do
			local r = rzecz(q)
			if r and r ~= it and not (e.wyb and q.typ == "pl") then -- na liście wyboru wszystko pasuje, więc świecą tylko rzeczy założone
				local x, y = e.x + q.x, e.y + q.y
				if Rz.moze(r, it) then O.obrys(x - 3, y - 3, q.w + 6, q.h + 6, 1, INK) O.obrys(x - 2, y - 2, q.w + 4, q.h + 4, 4, czas % .5 < .25 and f[1] or f[2])
				elseif not r.d.kr then O.wz(x + 2, y + 2, q.w - 4, q.h - 4, function(a, b) return (a + b) % 2 == 0 and PUSK or nil end) end
			end
		end
		return
	end
	for _, q in e.st do
		if q.typ == "eq" and Po.pasuje(it.d, q.id) and not ((it.d.tarcza or it.d.para) and q.id == "bron1") then
			local x, y = e.x + q.x, e.y + q.y
			O.obrys(x - 4, y - 4, q.w + 8, q.h + 8, 1, INK) O.obrys(x - 3, y - 3, q.w + 6, q.h + 6, 4, k) O.obrys(x + 1, y + 1, q.w - 2, q.h - 2, 2, INK)
			O.wz(x + 3, y + 3, q.w - 6, q.h - 6, function(a, b) return (a + b) % 4 == 0 and cZOL or nil end)
		end
	end
end
-- ---------- animacje użycia rzeczy do kraftowania ----------
local cCH, cCHJ, cCHC = c(PAL.chaos), c(PAL.chaosj), c(PAL.chaosc)
local sin, cos, pi = math.sin, math.cos, math.pi
local losA = Random.new()
-- kolejne kawałki nitki: jednobarwna, płynąca tęcza albo ciemna z różową żyłką
local function barwaN(q)
	if q.kr == "tecza" then local o = floor(q.w * 14) return function(i) return TEC[(i // 6 + o) % 5 + 1] end end
	if q.kr == "chaos" then local a, b = R.farba(PAL.chaos), R.farba(PAL.chaosc) return function(i) return i // 5 % 3 == 0 and a or b end end
	local f = R.farba(Rz.JAK[q.kr == "kosc" and q.it.jak or q.jak].ram)
	return function() return f end
end
local function kwad(x, y, m, k) O.pkt(x - m // 2 - 1, y - m // 2 - 1, m + 2, m + 2, INK) O.pkt(x - m // 2, y - m // 2, m, m, k) end
local function gwiazdka(x, y, m, k) O.pkt(x - m - 1, y - 2, 2 * m + 3, 5, INK) O.pkt(x - 2, y - m - 1, 5, 2 * m + 3, INK) O.pkt(x - m, y - 1, 2 * m + 1, 3, k) O.pkt(x - 1, y - m, 3, 2 * m + 1, k) O.pkt(x, y, 1, 1, PAP) end
-- nitka owija przedmiot od dołu do góry: tylna połowa zwoju idzie pod ikonę, przednia na wierzch
-- e = ile nawinięte, zac = zaciśnięcie, drg = drżenie, r0 = promień kłębka na końcu nitki (0 bez kłębka)
local function zwoje(q, x, y, w, h, e, zac, f, drg, r0, dx)
	local sx, sy = x + w // 2, y + h // 2
	local N = h > S and 13 or 5
	local rx, ry = (w / 2 + 3) * (1 - .5 * zac), 5 * (1 - .6 * zac)
	local function pt(u)
		local a, v = u * 2 * pi, u / N
		local yy = y + h - 7 - v * (h - 14)
		local d = drg > 0 and sin(u * 23 + q.w * 31) * drg or 0
		return floor(sx + sin(a) * (rx + d)), floor(yy + (sy - yy) * zac * .5 + cos(a) * ry + d), cos(a) > -.05
	end
	local ost = e * N
	local function warstwa(przod)
		for faza = 1, 2 do
			for i = 0, floor(ost * 52) do
				local X_, Y_, pr = pt(i / 52)
				if pr == przod then
					if faza == 1 then O.pkt(X_ - 3, Y_ - 3, 6, 6, INK) else local k = f(i) O.pkt(X_ - 2, Y_ - 2, 4, 4, i % 7 < 3 and k[1] or k[2]) O.pkt(X_ - 2, Y_ + 1, 4, 1, k[4]) end
				end
			end
		end
	end
	local X_, Y_, pr = pt(ost)
	local r = zac > 0 and 0 or r0 - floor(e * 4)
	local function klebek()
		if r0 < 1 or r < 1 then return end
		O.owal(X_ - r, Y_ - r, 2 * r, 2 * r, 5, INK) O.owal(X_ - r + 2, Y_ - r + 2, 2 * r - 4, 2 * r - 4, 3, function(a, b) local k = f((a + b) * 3) return (a + b + floor(q.w * 40)) % 5 < 2 and k[1] or k[2] end)
	end
	warstwa(false) if not pr then klebek() end
	O.ikonaSr(Rz.ikona(q.it, h > S), sx + (dx or 0), sy)
	warstwa(true) if pr then klebek() end
end
-- kawałki nitki strzelają na boki, a wokół rozchodzi się ramka
local function iskry(x, y, w, h, t, f, n)
	if t < .08 then O.owal(x, y, w, h, 3, PAP) end
	if t >= .5 then return end
	local sx, sy, g_ = x + w // 2, y + h // 2, 1 - (1 - t / .5) ^ 2
	for i = 0, n - 1 do
		local a, ro = i * 2 * pi / n + .2, (i % 2 == 0 and 26 or 16) + g_ * (i % 3 * 9 + 26)
		local k = f(i * 6)
		kwad(floor(sx + cos(a) * ro), floor(sy + sin(a) * ro * (h > S and 1.5 or 1)), t < .28 and 6 or 4, i % 2 == 0 and k[1] or k[2])
	end
	local m = floor(t * 22) O.obrys(x - m, y - m, w + 2 * m, h + 2 * m, 3, t % .12 < .06 and PAP or f(0)[1])
end
local function mieciutko(e) e = math.clamp(e, 0, 1) return e * e * (3 - 2 * e) end
local ANI = {}
function ANI.wlo(q, x, y, w, h, t, f) -- tak samo zwija się włóczka stylu, tylko w swoim kolorze
	local T = q.T
	if t < 0 then zwoje(q, x, y, w, h, mieciutko(q.w / T.kreci), max(0, (q.w - T.kreci) / (T.zac - T.kreci)), f, 0, 10)
	elseif not q.po then iskry(x, y, w, h, t, f, 16) end
end
ANI.styl = ANI.wlo
-- tęcza: barwy płyną po nitce, a po zaciśnięciu rozchodzi się pięć kolorowych fal i sypią się gwiazdki
function ANI.tecza(q, x, y, w, h, t, f)
	local T = q.T
	local sx, sy = x + w // 2, y + h // 2
	if t < 0 then
		zwoje(q, x, y, w, h, mieciutko(q.w / T.kreci), max(0, (q.w - T.kreci) / (T.zac - T.kreci)), f, 0, 11)
		local ile = floor(q.w / T.kreci * 6)
		for i = 0, min(5, ile) do local a = q.w * 4 + i * pi / 3 gwiazdka(floor(sx + cos(a) * (w / 2 + 14)), floor(sy + sin(a) * (h / 2 + 12)), 3 + i % 2, TEC[i % 5 + 1][1]) end
		return
	end
	if t < .08 and not q.po then O.owal(x, y, w, h, 3, PAP) end
	for i = 1, 5 do
		local ti = t - (i - 1) * .07
		if ti > 0 and ti < .5 then local m = floor((1 - (1 - ti / .5) ^ 2) * 42) O.obrys(x - m - 1, y - m - 1, w + 2 * m + 2, h + 2 * m + 2, 6, INK) O.obrys(x - m, y - m, w + 2 * m, h + 2 * m, 4, TEC[i][2]) end
	end
	if t < 1.1 then
		for i = 0, 13 do
			local a, v = i * 2.4, 40 + i % 4 * 16
			local X_, Y_ = floor(sx + cos(a) * v * min(1, t * 1.8)), floor(sy + sin(a) * v * min(1, t * 1.8) + t * t * 50)
			if t < .8 or t % .1 < .05 then gwiazdka(X_, Y_, t < .5 and 4 or 3, TEC[i % 5 + 1][1]) end
		end
	end
end
-- chaos: wir wciąga strzępy, ciemna nitka drży, potem wybuch i skutek
function ANI.chaos(q, x, y, w, h, t, f)
	local T = q.T
	local sx, sy = x + w // 2, y + h // 2
	if t < 0 then
		local e = q.w / T.zac
		O.wz(x + 2, y + 2, w - 4, h - 4, function(a, b) return (a * 3 + b * 5) % 8 < e * 7 and cCHC or nil end)
		for i = 0, 21 do
			local u = (q.w * .95 + i / 22) % 1
			local a, r = i * 2.1 + u * 5 + q.w * 2, (1 - u) * 78 + 8
			kwad(floor(sx + cos(a) * r), floor(sy + sin(a) * r * .85), u > .6 and 3 or 5, i % 3 == 0 and cCHJ or i % 3 == 1 and cCH or cCHC)
		end
		local dr = floor(e * 3.4)
		zwoje(q, x, y, w, h, mieciutko(q.w / T.kreci), max(0, (q.w - T.kreci) / (T.zac - T.kreci)), f, 1 + e * 2.5, 10, losA:NextInteger(-dr, dr))
		if q.w % .22 < .09 then
			local n = floor(q.w / .22)
			local a = n * 2.3
			O.grom(sx + O.cx + cos(a) * 74, sy + O.cy + sin(a) * 60, sx + O.cx, sy + O.cy, n * 7 + 3, cCHJ, 3)
		end
		return
	end
	for i = 0, 2 do local ti = t - i * .08 if ti > 0 and ti < .4 then local m = floor(ti * 110) O.obrys(x - m, y - m, w + 2 * m, h + 2 * m, 4, i == 1 and INK or i == 0 and cCHJ or cCH) end end
	if q.po then return end
	if t < .16 then O.owal(x, y, w, h, 3, t < .07 and PAP or cCH) return end
	local L = q.los
	if L == "klatwa" then
		-- ikona miga czerwienią, po miejscu spływają krople, a czaszka ucieka w górę
		O.ikonaSr(Rz.ikona(q.it, h > S), sx + (t < .7 and losA:NextInteger(-2, 2) or 0), sy, t % .24 < .12 and c(PAL.czerc) or nil)
		for i = 0, 5 do local d = min(h - 6, floor((t - .16) * (50 + i * 37 % 60))) O.pkt(x + 5 + i * (w - 12) // 5, y + 3, 4, d, c(PAL.czerc)) O.pkt(x + 5 + i * (w - 12) // 5, y + 3 + d, 4, 3, c(PAL.czer)) end
		O.znak("cud", sx - 6 + floor(sin(t * 14) * 4), sy - 6 + floor(t * 30))
	elseif L == "pieczec" then
		-- łańcuchy z czterech rogów i kłódka spadająca z hukiem
		local e = min(1, (t - .16) / .22)
		for q_ = -1, 1, 2 do for r_ = -1, 1, 2 do
			for i = 0, floor(e * 4 + .5) do
				local v = 1 - i / 4.5
				local X_, Y_ = floor(sx + q_ * (w / 2 + 8) * v), floor(sy + r_ * (h / 2 + 8) * v)
				O.owal(X_ - 6, Y_ - 5, 12, 10, 3, INK) O.owal(X_ - 4, Y_ - 3, 8, 6, 3, i % 2 == 0 and c(PAL.stalj) or c(PAL.stal)) O.pkt(X_ - 1, Y_ - 1, 3, 2, INK)
			end
		end end
		if t > .36 then
			local u = min(1, (t - .36) / .16)
			local dr = u >= 1 and t < .75 and losA:NextInteger(-2, 2) or 0
			if u >= 1 and not q.huk then q.huk = true X.dzwiek("uderzenie", .8, 1.3) end
			O.ikonaSr(Rz.ik("z_klodka"), sx + dr, sy - floor((1 - u * u) * 70) + dr)
		end
	elseif L == "moc" then
		-- strzałki w górę przelatują przez przedmiot
		for i = 0, 3 do
			local Y_ = y + h - floor((t * 90 + i * 16) % (h + 16))
			for r = 0, 8 do local k = i % 2 == 0 and cCHJ or cCH if Y_ + r > y and Y_ + r < y + h - 4 then O.pkt(sx - r * 2 - 3, Y_ + r, 6, 4, INK) O.pkt(sx + r * 2 - 3, Y_ + r, 6, 4, INK) O.pkt(sx - r * 2 - 2, Y_ + r, 4, 3, k) O.pkt(sx + r * 2 - 2, Y_ + r, 4, 3, k) end end
		end
	elseif L == "mieszanka" then
		for i = 0, 8 do local a = i * 2 * pi / 9 + t * 11 * max(.2, 1 - t) kwad(floor(sx + cos(a) * (w / 2 + 6)), floor(sy + sin(a) * (h / 2 + 4)), 6, TEC[i % 5 + 1][2]) end
	else
		-- moc chaosu: ośmioramienna gwiazda rośnie i obraca się
		local r1 = min(1, (t - .16) / .22) * (h > S and 90 or 50)
		for i = 0, 7 do
			local a = i * pi / 4 + t * .9
			for r = 26, floor(r1), 5 do if r > 26 + (t - .5) * 90 then kwad(floor(sx + cos(a) * r), floor(sy + sin(a) * r), r > r1 - 8 and 7 or 4, i % 2 == 0 and cCHJ or cCH) end end
		end
		if t < .6 then O.obrys(x, y, w, h, 3, t % .12 < .06 and PAP or cCHJ) end
	end
end
-- kostka: wpada z lewej, odbija się trzy razy i staje na wyniku, a ramka miejsca przeskakuje po rzadkościach coraz wolniej
local KOS = {}
local function kostka(f, n) local k = f or n + 20 KOS[k] = KOS[k] or M.kosc(f, n) return KOS[k] end
function ANI.kosc(q, x, y, w, h, t, f)
	local T = q.T
	local sx, sy = x + w // 2, y + h // 2
	local u = min(1, q.w / T.kreci)
	if t < 0 then
		local r = Rz.JAK[u < 1 and floor(u ^ .5 * 26) % 3 + 2 or Rz.jakosc(min(5, q.rzut))].ram
		O.obrys(x, y, w, h, 5, INK) O.obrys(x + 1, y + 1, w - 2, h - 2, 3, R.farba(r)[2])
		local X_, H_ = floor(sx - (1 - u) ^ 1.4 * 230), abs(cos(u * pi * 2.5)) * (1 - u) ^ .8 * 100
		local i = u < .2 and 0 or u < .6 and 1 or u < 1 and 2 or 3
		if q.odb ~= i then if q.odb then X.dzwiek("drewno", 1 - i * .15, 1.5, .01) end q.odb = i end
		O.wz(X_ - 16, sy + 12, 32, 12, function(a, b) return ((a - 16) / 16) ^ 2 + ((b - 6) / 6) ^ 2 < 1 and (a + b) % 2 == 0 and INK or nil end)
		O.ikonaSr(kostka(u < 1 and floor((1 - (1 - u) ^ 1.7) * 26) % 12 or nil, q.rzut), X_ + (u >= 1 and floor(sin(q.w * 60) * 2) or 0), floor(sy - 4 - H_))
		return
	end
	-- kostka odskakuje w górę i odsłania odmieniony przedmiot
	if t < .3 then O.ikonaSr(kostka(nil, q.rzut), sx, floor(sy - 4 - t * 330)) end
	if not q.po then iskry(x, y, w, h, t, f, q.it.jak > 2 and 20 or 14) end
	if q.it.jak == 4 and t < 1 then for i = 0, 9 do local a = i * 2.4 gwiazdka(floor(sx + cos(a) * (30 + t * 60)), floor(sy + sin(a) * (30 + t * 40) + t * t * 40), t < .5 and 4 or 3, i % 2 == 0 and cZOL or PAP) end end
end
-- igła: przebija przedmiot i wyciąga z niego nitkę, a wskazany wiersz się przekreśla i znika
function ANI.igla(q, x, y, w, h, t, f, p, px)
	local T = q.T
	local sx, sy = x + w // 2, y + h // 2
	local rx, ry = px + p.bx + KR, p.y + p.by + (q.nr - 1) * 30
	local ig = Rz.ik("igla")
	local X_, Y_
	if q.w < T.kreci then
		local e = 1 - (q.w / T.kreci) ^ 2
		X_, Y_ = floor(sx + 16 + e * 190), floor(sy - 16 - e * 90)
		O.ikonaSr(Rz.ikona(q.it), sx, sy)
	else
		if not q.kluj then q.kluj = true X.dzwiek("zaciska", .8, 1.3) end
		local e = mieciutko((q.w - T.kreci - .1) / (T.zac - T.kreci - .1))
		X_, Y_ = floor(sx + 16 + e * 176), floor(sy - 16 - e * 52 - sin(e * pi) * 34)
		if not q.po then
			if t < 0 then
				zwoje(q, x, y, w, h, 1 - e, 0, f, 0, 0, q.w < T.kreci + .12 and floor(sin(q.w * 90) * 2) or 0)
				-- wyciągana nitka faluje i na końcu się napina
				local x1, y1 = X_ + 14, Y_ - 14
				local n = floor(max(abs(x1 - sx), abs(y1 - sy)))
				if e > .02 then for faza = 1, 2 do for i = 0, n, 2 do
					local v = i / n
					local fa = sin(v * 9 - q.w * 16) * 9 * (1 - e) * sin(v * pi)
					local a, b = floor(sx + (x1 - sx) * v), floor(sy + (y1 - sy) * v + fa - sin(v * pi) * 10)
					local k = f(i)
					if faza == 1 then O.pkt(a - 2, b - 2, 5, 5, INK) else O.pkt(a - 1, b - 1, 3, 3, i % 8 < 4 and k[1] or k[2]) end
				end end end
				local d = floor(min(1, e * 1.3) * (5 * KR - 40)) O.pkt(rx + 28, ry + 12, d, 4, INK) O.pkt(rx + 28, ry + 13, d, 2, c(PAL.czer))
			else
				-- puste miejsce po ulepszeniu
				O.owal(rx, ry, 5 * KR - 3, 28, 5, SYL) O.owal(rx + 2, ry + 2, 5 * KR - 7, 24, 3, function(a, b) return (a + b) % 6 == 0 and PUSK or PUSTE end)
				iskry(rx, ry, 5 * KR - 3, 28, t, f, 12)
				okienko(x, y, w, h, c(Rz.JAK[q.it.jak].tlo), false, q.it.jak) O.ikonaSr(Rz.ikona(q.it), sx, sy)
			end
		end
	end
	if t < .3 then O.ikonaSr(ig, X_ + floor(max(0, t) * 300), Y_ - floor(max(0, t) * 160)) end
end
-- runa: kołysze się nad przedmiotem, opada i zatrzaskuje w swoim miejscu
function ANI.runa(q, x, y, w, h, t, f)
	local T, sx, sy = q.T, x + w // 2, y + h // 2
	if t < 0 then
		local e = mieciutko(q.w / T.kreci)
		O.ikonaSr(Rz.ikona(q.it, h > S), sx, sy)
		O.ikonaSr(Rz.ik(q.wd.id), sx + floor(sin(q.w * 14) * 10 * (1 - e)), floor(sy - (1 - e) * 74))
	elseif not q.po then iskry(x, y, w, h, t, f, 14) end
end
-- otwieracz: jeździ po przedmiocie i wycina w nim miejsce
function ANI.gniazdo(q, x, y, w, h, t, f)
	local T, sx, sy = q.T, x + w // 2, y + h // 2
	if t < 0 then
		local a = min(1, q.w / T.kreci) * 4 * pi
		O.ikonaSr(Rz.ikona(q.it, h > S), sx + (q.w < T.kreci and losA:NextInteger(-1, 1) or 0), sy)
		for i = 0, 5 do kwad(floor(sx + cos(a - i * .22) * 15), floor(sy + sin(a - i * .22) * 15), 4, i % 2 == 0 and cZOL or PAP) end
		O.ikonaSr(Rz.ik("otw"), floor(sx + 14 + cos(a) * 15), floor(sy - 14 + sin(a) * 15))
	elseif not q.po then iskry(x, y, w, h, t, f, 16) end
end
local function rysNawijanie(p, px, dt)
	local q = nawij
	local T = q.T
	q.w += dt
	if q.w >= T.zac then skonczNawijanie() end
	if q.w > T.koniec then nawij = nil return end
	if q.w >= T.wroc and not q.po then
		-- po użyciu okno zostaje na Others i znów widać włóczki, można od razu brać następną
		q.po = true
		if not wlocz then p.wyb = nil p.tab, p.str = "in", p.byla["in"] rozloz(gora) end
	end
	local s = q.s
	ANI[q.kr](q, px + s.x, p.y + s.y, s.w, s.h, q.w - T.zac, barwaN(q), p, px)
end
-- jasna odmiana koloru statystyki, czytelna na ciemnym tle
function jasny(k)
	local z = Zn[k].k
	return R.u32(R.mix(R.hx(type(z) == "table" and PAL.papier or z), R.hx(PAL.papier), .5))
end
-- tabliczka z wynikiem: tytuł i kolejne statystyki, które wskakują jedna po drugiej; zawsze na samym wierzchu
local function rysNapis(p)
	local q = nawij
	local r = q.wyn
	local t, dl = q.w - q.T.zac, q.T.napis - q.T.zac
	if t < 0 or t > dl or t > dl - .35 and t % .1 > .06 then return end
	local s = q.s
	local e = 1 - (1 - min(1, t * 4)) ^ 3
	local w = r.t and O.dlN(r.t, 3) or 0
	for _, l in r.l do w = max(w, O.dlN(l.t, 2) + 17) end
	w += 24
	local h = 8 + (r.t and 24 or 0) + #r.l * 20
	-- tabliczka trzyma się okna, żeby nie zasłaniała karty z wynikiem obok
	local lewa = max(4, min(p.x + 4, O.FW - w - 4))
	local x = math.clamp(p.x + s.x + s.w // 2 - w // 2, lewa, max(lewa, min(p.x + p.w, O.FW) - w - 4))
	local y = max(p.y + 32, p.y + s.y - h - 4) + floor((1 - e) * 16)
	if q.los == "klatwa" and t < .5 then x += losA:NextInteger(-3, 3) end
	local o = floor(t * 16)
	O.owal(x, y, w, h, 5, INK) O.owal(x + 2, y + 2, w - 4, h - 4, 3, r.tecza and function(a, b) return TEC[((a + b) // 16 - o) % 5 + 1][2] end or R.farba(r.ram)[1]) O.owal(x + 4, y + 4, w - 8, h - 8, 3, INK)
	local Y = y + 5
	if r.t then
		if r.tecza then
			local X_ = x + (w - O.dlN(r.t, 3)) // 2
			for i = 1, #r.t do local z = r.t:sub(i, i) O.napisSr(z, X_, Y + 12 + floor(sin(t * 9 - i * .7) * 2), TEC[(i - o // 2) % 5 + 1][1], 3, true) X_ += O.dlN(z, 3) - 4 end
		else O.napisSr(r.t, x + w // 2, Y + 12, r.k, 3) end
		Y += 24
	end
	for i, l in r.l do
		if #r.l == 1 or t > i * .14 then
			local nw = O.dlN(l.t, 2)
			O.napisSr(l.t, x + w // 2 + 9, Y + 9, l.k, 2) O.znak(l.z, x + w // 2 + 9 - nw // 2 - 16, Y + 2)
		end
		Y += 20
	end
end

local UZY = { wlo = "Click to add a random upgrade", styl = "Click to add this upgrade", igla = "Click to choose an upgrade", kosc = "Click to roll the dice", tecza = "Click to add an extra upgrade", chaos = "Click to unleash chaos", runa = "Click to put the rune in", gniazdo = "Click to open a rune slot" }
-- ---------- całość ----------
local KLA = { "C", "TAB", "B", "K" }
-- krótki komunikat: odmowa przy kursorze, dobra wiadomość nad oknem
local function rysBlad()
	if not blad then return end
	if blad.c then
		local q = blad.p or PAN.ekw
		if q.y < 34 then
			-- okno sięga góry ekranu: komunikat staje na pasku tytułu, na ciemnej tabliczce
			local w = O.dlN(blad.t, 2) + 20
			local x, y = q.x + (q.w - w) // 2, q.y + 3
			O.owal(x, y, w, 25, 5, PAP) O.owal(x + 1, y + 1, w - 2, 23, 5, INK) O.napisSr(blad.t, x + w // 2, y + 12, c(blad.c), 2)
			return
		end
		O.napisSr(blad.t, q.x + q.w // 2, max(20, q.y - 16) - floor(max(0, blad.w) * 10), c(blad.c), q == PAN.ekw and 2 or 3)
	else local w = O.dlN(blad.t, 2) // 2 + 6 O.napisSr(blad.t, math.clamp(kx, w, max(w, O.FW - w)), ky - 26 - floor(blad.w * 14), c(PAL.czerj), 2) end
end
function Pa.rysuj(dt, czas, x, y, g, jestMysz)
	Ks.krok(dt)
	rozloz(g)
	if x then kx, ky = x, y end
	if ciag and not ciag.ruch and not ciag.stoi and abs(kx - ciag.x) + abs(ky - ciag.y) > (X.dotyk and 9 or 5) then ciag.ruch = true end
	if ciag and ciag.mapa and ciag.ruch then
		local d = PAN.drzewo
		d.ox, d.oy, d.ruszona = ciag.ox - (kx - ciag.x), ciag.oy - (ky - ciag.y), true
		d.cx, d.cy = d.ox, d.oy
	end
	if ciag and ciag.lista then PAN.drzewo.sy = ciag.lista - (ky - ciag.y) end
	-- przyciski w prawym górnym rogu
	otwiera = max(0, otwiera - dt)
	do local ux, uy = OKN.ust.gdziePrzycisk(gora) OKN.ust.przycisk(gora, PAN.ust.otw, jestMysz and kx >= ux and kx < ux + OKN.ust.BOK and ky >= uy and ky < uy + OKN.ust.BOK) end
	for i, n in KOL do
		local bx, by = przycisk(i)
		local otw = PAN[n].otw
		local s = skok[n]
		if s then
			-- coś właśnie wpadło: przycisk ugina się, odbija, a dookoła strzelają iskry
			s.t += dt
			if s.t > .7 then skok[n] = nil
			else
				local u = s.t / .4
				if u < 1 then for j = 0, s.duzo and 9 or 5 do local a = j * (s.duzo and .628 or 1.047) + .3 local r = 24 + 22 * (1 - (1 - u) ^ 2) gwiazdka(floor(bx + O.ikonaW / 2 + math.cos(a) * r), floor(by + O.ikonaH / 2 + sin(a) * r), floor((s.duzo and 5 or 3) * (1 - u)), j % 2 == 0 and PAP or s.k) end end
				by += floor(sin(s.t * 21) * 6 * math.exp(-s.t * 6) + .5)
			end
		end
		O.ikona(n == "ekw" and otwiera > 0 and 5 or NRI[n], bx, by + (otw and 3 or 0), 0, false)
		if not X.dotyk then O.napisSr(KLA[i], bx + 4, by + 9 + (otw and 3 or 0), PAP, 2, true) end
		local ile = n == "drzewo" and Po.punkty or n == "um" and #Um.tomy - Um.wLocie or 0
		if ile > 0 then
			local py = by - 1 + floor(abs(math.sin(czas * 4)) * 3)
			O.owal(bx + 35, py, 23, 21, 5, PAP) O.owal(bx + 36, py + 1, 21, 19, 5, INK) O.owal(bx + 38, py + 3, 17, 15, 5, c(PAL.czer))
			O.napisSr(tostring(ile), bx + 47, py + 10, PAP, ile > 9 and 1 or 2)
		end
		if n == "drzewo" and Pa.nowe and not otw then
			-- nowy punkt z awansu: przycisk błyska, a pod nim podskakuje wykrzyknik, aż gracz otworzy drzewko
			if czas % .6 < .35 then O.obrys(bx - 1, by - 1, 58, 58, 2, cZOL) end
			local py = by + 64 - floor(abs(math.sin(czas * 5)) * 7)
			for q = 0, 5 do O.pkt(bx + 27 - q, py - 6 + q, 2 * q + 2, 1, INK) end
			for q = 0, 3 do O.pkt(bx + 27 - q, py - 3 + q, 2 * q + 2, 1, cZOL) end
			O.owal(bx + 14, py, 28, 30, 5, INK) O.owal(bx + 16, py + 2, 24, 26, 5, cZOL) O.owal(bx + 18, py + 4, 20, 22, 3, c(PAL.czer))
			O.pkt(bx + 25, py + 7, 6, 10, PAP) O.pkt(bx + 26, py + 17, 4, 1, PAP) O.pkt(bx + 25, py + 20, 6, 4, PAP)
		end
	end
	local podPrz = gora + O.ikonaH + 8
	OKN.quest.pasek(dt, czas, podPrz, Pa.zaslania, Pa.nowe)
	podPrz += max(OKN.quest.dol, Pa.nowe and 36 or 0) + 7
	local prawa = O.FW - (X.dotyk and podPrz > O.FH - 170 and 74 or 8) -- na telefonie nie wchodzi na okrągłe przyciski
	-- co wpadło do plecaka: krótka lista pod przyciskami i zadaniami
	for i = #wpisy, 1, -1 do local q = wpisy[i] q.w += dt if q.w > 2.2 then table.remove(wpisy, i) end end
	for i, q in wpisy do
		if q.w < 1.9 or q.w % .1 < .06 then O.napisSr(q.t, prawa - O.dlN(q.t, 2) + floor((1 - min(1, q.w / .14)) * 40), podPrz + (i - 1) * 19, q.k, 2, true) end
	end
	-- kotek na podglądzie jest żywy i nosi to samo co w grze
	if PAN.postac.otw or PAN.ekw.otw or PAN.postac.a > 0 or PAN.ekw.a > 0 then
		K.krok(st2, dt, { v = 0, skret = 0, przysp = 0, glowa = math.sin(czas * .7) * 20, dlugi = Po.S.dlugi, trz = Po.S.trz, mruga = czas % 3.4 < .13 })
		kotK += 1
		if not kotS or kotW ~= Po.wersja or kotK > 5 then
			kotK, kotW = 0, Po.wersja
			kotS, kotD = K.rysuj(st2, 30, Po.wyglad, 1.12), K.rysuj(st2, 38, Po.wyglad, 1.62)
		end
	end
	for _, n in { "postac", "ekw", "um", "drzewo", "skryt", "targ", "osci", "mapa", "teren", "quest", "ust", "tom" } do
		local p = PAN[n]
		p.a = math.clamp(p.a + (p.otw and dt or -dt) / (n == "tom" and .32 or .16), 0, 1)
		if not p.otw and OKN[n] and OKN[n].zamk then OKN[n].zamk() end
		if p.a > 0 and n == "tom" then Ks.okno(p, `{Po.wersja} {O.FW} {O.FH}`, czas)
		elseif p.a > 0 and OKN[n] then
			local m, px = OKN[n], p.x
			local py = p.y + floor((1 - p.a) ^ 3 * (O.FH - p.y))
			O.zPamieci("panel" .. n, `{Po.wersja} {O.FW} {O.FH} {m.klucz()} {m.kluczR()} {ciag and ciag.ruch and ciag.it and ciag.s.typ .. ciag.s.id}`, p.w, p.h, px, py, function() m.rys(p, ciag and ciag.ruch and ciag.it and ciag.s) end)
			if m.zywe then m.zywe(p, px, py, czas, dt) end
		elseif p.a > 0 then
			local e = (1 - p.a) ^ 3
			local px, py = p.x, p.y
			if n == "ekw" then px += floor(e * (p.w + 10)) elseif n == "postac" then px -= floor(e * (p.x + p.w + 10)) else py += floor(e * (O.FH - p.y)) end
			local kl = `{Po.wersja} {O.FW} {O.FH}`
			if n == "ekw" then kl ..= ` {p.tab}{p.str} {p.wyb and p.wyb.nr}/{p.wyb and p.wyb.str} {Po.otw.rz}{Po.otw["in"]} ` end
			if n == "ekw" or n == "um" then kl ..= ciag and ciag.ruch and ciag.it and ciag.s.typ .. ciag.s.id or "" if n == "um" then kl ..= ` {Um.wersja} {p.tab}` end
			elseif n == "postac" then kl ..= ` {ceil(X.kot.hp)} {floor(X.kot.os)} {floor(X.kot.mp)} {X.kot.lvl} {X.kot.exp} {X.kot.zl} {table.concat(p.otwG, ",")}` end
			if n ~= "drzewo" then O.zPamieci("panel" .. n, kl, p.w, p.h, px, py, function() if n == "ekw" then rysEkw(p) elseif n == "postac" then rysPostac(p) elseif n == "um" then Ks.rysUm(p, ciag and ciag.ruch and ciag.it and ciag.s) end end) end
			if n == "drzewo" then rysDrzewo(p, px, py, czas, dt) end
			if n == "postac" then O.platW(kotS, px + 52 + kotS.ox, py + 104 + kotS.oy, px + 12, py + 38, px + 92, py + 112)
			elseif n == "ekw" then local bx, by = px + p.ex + 2 * KR, py + p.ey O.platW(kotD, bx + 50 + kotD.ox, by + 119 + kotD.oy, bx + 2, by + 2, bx + 2 * KR - 5, by + 3 * KR - 5)
				for _, q in p.st do if q.typ == "mik" then local m = X.mik[q.id] O.flaszka("e" .. q.id, px + q.x + (S - O.fmW) // 2, py + q.y + 2, q.id, m.widok, m.n, true, nil, czas) if not X.dotyk then O.napisSr(q.kl, px + q.x + 2, py + q.y + 7, PAP, 2, true) end end end
			end
		end
	end
	if blad then blad.w += dt if blad.w > 1.1 then blad = nil end end
	for i = #blyski, 1, -1 do
		local q = blyski[i]
		q.w += dt
		if q.w > .45 or not q.p.otw then table.remove(blyski, i)
		else local m = floor(q.w * 22) O.obrys(q.p.x + q.s.x - m, q.p.y + q.s.y - m, q.s.w + 2 * m, q.s.h + 2 * m, 3, q.w % .12 < .06 and PAP or q.k) end
	end
	if nawij and PAN.ekw.a > .9 then rysNawijanie(PAN.ekw, PAN.ekw.x, dt) end
	if not Pa.cokolwiek() then ciag, wlocz = nil, nil Ks.wierzch(dt, czas, kx, ky) rysBlad() return end
	if PAN.ekw.wyb and not wlocz and not (nawij and not nawij.po) then PAN.ekw.wyb = nil rozloz(gora) end
	-- podświetlenia
	local n, s = pod(kx, ky)
	-- przeciągana rzecz przytrzymana nad strzałką, numerem strony albo zakładką przewija ekwipunek
	local pn = ciag and ciag.ruch and ciag.it and not ciag.it.um and s and (s.typ == "strz" or s.typ == "nrs" or s.typ == "sts" or s.typ == "sbs" or s.typ == "stz" and s.id <= Po.otwS or s.typ == "zakl" and (s.id == "rz" and not ciag.it.ile or ciag.it.ile ~= nil and s.id == "in")) and s or nil
	if pn then
		if czekaT ~= pn.typ .. pn.id then czekaT, czekaN = pn.typ .. pn.id, 0 end
		czekaN += dt
		if czekaN > .4 then
			czekaN = -.25
			local ile = Po.otw[PAN.ekw.tab]
			if OKN[pn.okno] and pn.typ ~= "zakl" then OKN[pn.okno].wcisk(pn, false) elseif pn.typ == "strz" then strona((PAN.ekw.str + pn.id - 1) % ile + 1) elseif pn.typ == "nrs" then if pn.id <= ile then strona(pn.id) end else strona(nil, pn.id) end
			n, s = pod(kx, ky)
		end
	else czekaT = nil end
	if X.dotyk and not (ciag and ciag.ruch) then s = wybrany n = s and (s.okno or s.typ == "wez" and "drzewo" or s.typ == "stat" and "postac" or (s.typ == "sk" or s.typ == "slot" or s.typ == "tom") and "um" or "ekw") if s and not PAN[n].otw then s, n, wybrany = nil, nil, nil end end
	local p = n and PAN[n]
	if PAN.tom.otw then Ks.podMysza(n == "tom" and s or nil) s = nil end
	if ciag and ciag.ruch and ciag.it then
		local e = PAN.ekw
		if ciag.it.tom then -- tom można tylko wyrzucić
		elseif not ciag.it.um then swiec(e, ciag.it, czas)
		else for _, q in PAN.um.st do if q.typ == "slot" and q.id <= Po.S.sloty then O.obrys(PAN.um.x + q.x - 2, PAN.um.y + q.y - 2, q.w + 4, q.h + 4, 3, czas % .5 < .25 and cZOL or cZLC) end end end
		if s and p and (s.typ == "eq" or s.typ == "pl" or s.typ == "in" or s.typ == "st" or s.typ == "stz") then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) end
		O.ikonaSr(ciag.it.um and Rz.ik(ciag.it.id) or Rz.ikona(ciag.it), kx, ky)
		if not pod(kx, ky) and not (ciag.it.um and ciag.s.typ ~= "slot") then
			-- poza oknem: co się stanie po puszczeniu
			local t = ciag.it.um and "TAKE OFF" or "DROP"
			O.napisSr(t, kx, ky + 38, c(PAL.czerj), 2)
			for i = 0, 5 do O.pkt(kx - 6 + i, ky + 48 + i, 13 - 2 * i, 1, INK) end for i = 0, 3 do O.pkt(kx - 4 + i, ky + 49 + i, 9 - 2 * i, 1, c(PAL.czerj)) end
		end
	elseif nawij and nawij.wyn and PAN.ekw.a > .9 and not X.dotyk and not wlocz and abs(kx - nawij.mx) + abs(ky - nawij.my) < 16 then
		-- dopóki mysz stoi, widać kartę ulepszonej rzeczy z nową statystyką
		local e, q = PAN.ekw, nawij
		local trz = Rz.potrzeba(q.it)
		local uw = trz and { `Next: {nWlo(trz)}`, c(Rz.JAK[trz].pas) } or Rz.pieczec(q.it) and { "Sealed by chaos", c(PAL.schaos) } or { "Fully upgraded", c(PAL.zlotoc) }
		local w = szerRzeczy(q.it, uw)
		kartaRzeczy(1, q.it, false, e.x - w - 6 > 2 and e.x - w - 6 or e.x + q.s.x + q.s.w + 6, e.y + q.s.y - 20, false, uw)
	elseif s and p and p.a > .9 and OKN[n] and s.typ ~= "pl" and s.typ ~= "in" then if not ciag then OKN[n].karta(s, p) end
	elseif s and p and p.a > .9 then
		if s.typ == "mik" then
			O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
			kartaMik(s.id, p.x - 246 > 2 and p.x - 246 or p.x + s.x + s.w + 6, p.y + s.y - 40)
		elseif (s.typ == "eq" or s.typ == "pl") and wlocz then
			-- z włóczką w łapie karta mówi, czy da się jej tu użyć
			local it = rzecz(s)
			if it then
				O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
				if not it.d.kr then
					local ok, czemu = Rz.moze(it, wlocz.it)
					local uw = ok and { UZY[wlocz.it.d.kr], cZIE } or { czemu:sub(1, 1) .. czemu:sub(2):lower(), cCZE }
					local w = szerRzeczy(it, uw)
					local kX = p.x - w - 6 if kX < 2 then kX = p.x + s.x + s.w + 6 end
					kartaRzeczy(1, it, s.typ == "eq", kX, p.y + s.y - 20, false, uw)
				end
			end
		elseif s.typ == "ul" then
			if wlocz then
				-- wskazane ulepszenie: czerwona ramka i przerywana linia, jakby już było przecięte
				O.obrys(p.x + s.x, p.y + s.y, s.w, 28, 2, c(PAL.czer))
				for i = 0, s.w - 40, 8 do O.pkt(p.x + s.x + 30 + i, p.y + s.y + 14, 5, 2, c(PAL.czer)) end
			end
		elseif s.typ == "lista" then -- lista premii rysuje się sama
		elseif s.typ == "filtr" or s.typ == "zoom" or s.typ == "cofnij" or s.typ == "suma" or s.typ == "sumax" or s.typ == "grupa" then if not X.dotyk then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) end
		elseif s.typ == "cel" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
		elseif s.typ == "zakl" or s.typ == "strz" or s.typ == "nrs" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h - (s.typ == "zakl" and 1 or 0), 2, PAP)
		elseif s.typ == "in" then
			local it = rzecz(s)
			if zwija(s, ky) and not ciag and not X.dotyk then
				O.obrys(p.x + s.x + 1, p.y + s.y - 1, s.w - 2, ZW, 2, PAP)
				local t = it.d.ru and `Join 3 into 1 {Rz.ladnie(Rz.W[it.d.lep].n)}` or `Wind 3 into 1 {nWlo(it.d.wlo + 1)}`
				O.tabliczka(t, PAP, min(p.x + s.x + s.w // 2, O.FW - O.szer(t) // 2 - 12), p.y + s.y - 24)
			else
				O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, it and PAP or SYL)
				if it and not ciag then
					local w = szerRzeczy(it)
					kartaRzeczy(1, it, false, p.x - w - 6 > 2 and p.x - w - 6 or p.x + s.x + s.w + 6, p.y + s.y - 40)
				end
			end
		elseif (s.typ == "eq" or s.typ == "pl") and nawij and (nawij.w < nawij.T.zac + .9 or X.dotyk) then -- karta poczeka, aż napis będzie przeczytany
		elseif s.typ == "eq" or s.typ == "pl" then
			local it = rzecz(s)
			O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, it and PAP or SYL)
			if s.typ == "pl" and it and not ciag then swiec(p, it, czas) end
			if s.typ == "eq" and not it and not ciag then
				-- puste miejsce: nazwa i podświetlone rzeczy z plecaka, które tu pasują
				local b1 = s.id == "bron2" and Po.eq.bron1
				local n = b1 and DRUGA[b1.d.typ] and DRUGA[b1.d.typ].n or NAZW[s.id]
				O.tabliczka(n, PAP, min(p.x + s.x + s.w // 2, O.FW - O.szer(n) // 2 - 10), p.y + s.y - 22)
				local function pas(w) return Po.pasuje(w.d, s.id) and (s.id ~= "bron2" or not w.d.dwu and (not b1 or Rz.razem(b1.d, w.d))) and not (s.id == "bron1" and not w.d.typ) end
				swiecStrony(pas, czas, cZOL, c(PAL.zlotoc))
				for _, q in p.st do local w = q.typ == "pl" and Po.plecak[q.id] if w and pas(w) then O.obrys(p.x + q.x, p.y + q.y, q.w, q.h, 3, czas % .5 < .25 and cZOL or c(PAL.zlotoc)) end end
			end
			if it and not ciag then
				-- karta po lewej od panelu, a obok niej to, co jest teraz założone
				local w = szerRzeczy(it)
				local kX = p.x - w - 6
				local kY = p.y + s.y - 20
				if kX < 2 then kX = max(2, p.x + s.x - w - 6) if kX < 4 then kX = p.x + s.x + s.w + 6 end end
				kX = min(kX, O.FW - w - 2) -- szeroką kartę przesuwa brzeg ekranu, a karta obok musi o tym wiedzieć
				kartaRzeczy(1, it, s.typ == "eq", kX, kY)
				if s.typ == "pl" then
					local cel = Po.miejsce(it.d)
					local ob = Po.eq[cel]
					if ob then
						local w2 = szerRzeczy(ob)
						if kX - w2 - 4 > 0 then kartaRzeczy(2, ob, true, kX - w2 - 4, kY, true) end
					end
				end
			end
		elseif s.typ == "stat" then
			O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 1, INK)
			kartaStat(s.id, p.x + p.w + 6, p.y + s.y - 20)
		elseif s.typ == "kup" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
		elseif (s.typ == "sk" or s.typ == "slot" or s.typ == "tom") and not ciag then
			-- karta stoi obok okna; na małym ekranie zasłania tę połowę, której akurat nie widać spod palca
			local lewa = s.typ == "sk"
			local obok = p.x > 250
			local kX = lewa and (obok and { pr = p.x - 6 } or p.x + 340) or obok and p.x + p.w + 6 or { pr = p.x + 326 }
			local id = Ks.umie(s)
			if s.typ == "tom" then
				local lv = Um.tomy[s.id]
				O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, lv and PAP or SYL)
				if lv then Ks.kartaTomu(lv, kX, p.y + s.y - 40) end
			elseif id then
				O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, lewa and cZLC or PAP)
				Ks.kartaUm(id, s.typ, kX, p.y + s.y - 40)
			else
				local zam = s.id > Po.S.sloty
				local t = zam and (X.dotyk and "Tap to unlock a fifth skill" or "Click to unlock a fifth skill") or "Drag a skill here"
				O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, zam and PAP or SYL)
				O.tabliczka(t, PAP, min(p.x + s.x + s.w // 2, p.x + p.w - O.szer(t) // 2 - 8), p.y + s.y - 24)
			end
		elseif s.typ == "wybc" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP)
		elseif s.typ == "wybt" or s.typ == "wez" and PAN.drzewo.wybor then -- okienko wyboru: karta heksu go nie zasłania
		elseif s.typ == "wez" and PAN.drzewo.blysk and PAN.drzewo.blysk.kl then -- wybuch klasy: karta nie zasłania
		elseif s.typ == "wez" then
			local r = s.ro + 2
			local hx, hy = naMapie(p, s)
			O.zPamieci("obwodka", tostring(r), 2 * r + 4, 2 * r + 4, hx - r - 2, hy - r - 2, function() heks(r + 2, r + 2, r, { { 2, PAP } }, function() return nil end) end, oknoMapy(p, p.x, p.y))
			-- karta stoi obok heksu, po stronie, gdzie jest więcej miejsca
			local w = kartaWezla(s.id, 0, 0, true)
			-- nad kartą filmik, który pokazuje, co heks robi
			local e = Po.WEZ[s.id]
			local film = Pk.ma(e)
			-- droga zostaje odsłonięta: karta staje po drugiej stronie heksu niż ta, z której droga nadchodzi
			local _, od = Po.droga(s.id)
			local skad = od and p.wz[od] and p.wz[od].hx or s.hx
			local wPrawo = skad < s.hx or skad == s.hx and hx < O.FW / 2
			if wPrawo and hx + r + 10 + w > O.FW then wPrawo = false elseif not wPrawo and hx - r - w - 10 < 0 then wPrawo = true end
			if X.dotyk and O.FH < 480 then
				-- telefon: karta przy brzegu po drugiej stronie ekranu, pod górnymi przyciskami, żeby heks i droga zostały widoczne
				local kx_, ky_ = hx < O.FW / 2 and O.FW - w - 6 or 6, p.hh - 2
				if film then Pk.rysuj(e, kx_, ky_, w, dt) ky_ += Pk.H + 2 end
				kartaWezla(s.id, kx_, ky_)
			else
				local kw, _, _, kX, kY = kartaWezla(s.id, wPrawo and hx + r + 8 or hx - r - w - 8, film and max(Pk.H + 4, hy - 40) or hy - 40)
				if film then
					if kY >= Pk.H + 3 then Pk.rysuj(e, kX, kY - Pk.H - 2, kw, dt)
					else Pk.rysuj(e, kX > kw + 6 and kX - kw - 3 or min(O.FW - kw - 2, kX + kw + 3), 2, kw, dt) end
				end
			end
		end
	end
	if wlocz then
		if not PAN.ekw.otw then wlocz = nil
		else
			swiec(PAN.ekw, wlocz.it, czas)
			if not X.dotyk then O.ikonaSr(Rz.ikona(wlocz.it), kx + 14, ky + 14) end
		end
	end
	local bw = PAN.ekw.blysk
	if bw then
		bw.w += dt
		if bw.w > .5 or PAN.ekw.tab ~= "in" or not PAN.ekw.otw then PAN.ekw.blysk = nil
		else local m, q, f = floor(bw.w * 18), bw.s, R.farba(Rz.JAK[bw.k].ram) O.obrys(PAN.ekw.x + q.x - m, PAN.ekw.y + q.y - m, q.w + 2 * m, q.h + 2 * m, 3, bw.w % .12 < .06 and PAP or f[1]) end
	end
	local bu = PAN.um.blysk
	if bu then
		bu.w += dt
		local u = PAN.um
		if bu.w > .5 or not u.otw then u.blysk = nil
		else for _, s in u.st do if s.typ == "sk" and Ks.umie(s) == bu.id then local m = floor(bu.w * 16) O.obrys(u.x + s.x - m, u.y + s.y - m, s.w + 2 * m, s.h + 2 * m, 3, bu.w % .12 < .06 and PAP or cZOL) end end end
	end
	rysBlysk(PAN.drzewo, dt)
	-- świeżo kupiona strona: miejsca zapalają się jedno po drugim
	for _, e in { PAN.ekw, PAN.skryt } do
		local ku = e.kupione
		if not ku then continue end
		ku += dt e.kupione = ku < .9 and e.otw and ku or nil
		for _, q in e.st do if q.typ == "st" or e == PAN.ekw and (q.typ == "pl" or q.typ == "in") then local t = ku - (q.typ == "st" and (q.x + q.y) / 1700 or ((q.id - 1) % Po.STR) * .03) if t > 0 and t < .3 then local m = floor((1 - t / .3) * 5) O.obrys(e.x + q.x - m, e.y + q.y - m, q.w + 2 * m, q.h + 2 * m, 3, t < .1 and PAP or cZOL) end end end
	end
	if nawij and nawij.wyn and PAN.ekw.otw then rysNapis(PAN.ekw) end
	Ks.wierzch(dt, czas, kx, ky)
	rysBlad()
end
function Pa.start(x)
	X = x
	Ks.miejscePaska = function(i) return Pa.bx + (i - 1) * Pa.od + 27, Pa.by + 27 end
	local ulozone = function() uklad = "" rozloz(gora) end
	for _, m in OKN do
		Pa.H = { X = x, PAN = PAN, ramka = ramka, okienko = okienko, karta = karta, kartaRzeczy = kartaRzeczy, szerRzeczy = szerRzeczy, nie = nie, dobrze = function(t, p) dobrze(t, p or PAN.targ) end, wpadlo = Pa.wpadlo, odznacz = function() wybrany = nil end, zaznacz = function(s) wybrany = s end, ulozone = ulozone, otworz = Pa.otworz,
			mignij = function(p, s) table.insert(blyski, { p = p, s = s, w = 0, k = cZOL }) end, miejsce = miejsce, rzecz = rzecz, strona = strona, kartaKupna = kartaKupna, glowa = Pa.glowa, kolStat = kolStat }
		m.start(Pa.H)
	end
	Pr.start({ ramka = ramka, tekstK = tekstK, kolStat = kolStat })
	Ks.start({ X = x, PAN = PAN, ramka = ramka, okienko = okienko, karta = karta, kreska = kreska, blad = function(t) blad = { t = t, w = 0 } end, ulozone = ulozone })
end
return Pa
