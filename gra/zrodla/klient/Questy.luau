--!native
--!optimize 2
-- Questy: zadania od kotka przy tablicy, ich okno i lista po prawej stronie ekranu. Nowe zadanie to wpis w L i miejsce, które woła Qu.zdarzenie.
local PAL = require(script.Parent.Paleta)
local R, O, M = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Modele)
local Rz, Po, Be = require(script.Parent.Rzeczy), require(script.Parent.Postac), require(script.Parent.Bestie)
local floor, max, min, ceil = math.floor, math.max, math.min, math.ceil
local Qu = { wersja = 0, dol = 0 } -- dol = ile pikseli zajmuje lista zadań pod przyciskami
local c = O.c
local INK, PAP = R.INK, R.PAP
local cSZ, cZIE, cZIJ, cCZE, cZOL, PUSTE, cFIO = c(PAL.szary), c(PAL.zielc), c(PAL.zielj), c(PAL.czerc), c(PAL.zloto), c(PAL.slot), R.farba(PAL.fiolet)[4]
local H, X, PAN = nil, nil, nil -- cegiełki z Panele.luau
function Qu.start(h) H = h X = h.X PAN = h.PAN end
local S = 48

-- ---------- zadania ----------
Qu.NARAZ = 3 -- tyle zadań można mieć jednocześnie
local STOPNI = 5 -- każde zadanie wraca trudniejsze i lepiej płatne
local RZYM = { "", " II", " III", " IV", " V" }
-- id = zdarzenie, które je posuwa; ile, zl, exp = na pierwszym stopniu; nag = rzecz dokładana do nagrody; ik = ikona przedmiotu
local L = {
	{ id = "szczur", n = "Rat patrol", t = "Defeat %d sewer rats", ile = 12, zl = 150, exp = 40 },
	{ id = "osilek", n = "Heavy lifting", t = "Defeat %d brute rats", ile = 3, zl = 220, exp = 70 },
	{ id = "boss", n = "The big one", t = "Defeat a boss", tt = "Defeat %d bosses", ile = 1, zl = 500, exp = 150, nag = "wl4" },
	{ id = "lup", n = "Shiny things", t = "Pick up %d items", ile = 10, zl = 120, exp = 40, ik = "piere" },
	{ id = "wlo", n = "Knitting club", t = "Use yarn on items %d times", ile = 3, zl = 180, exp = 50, nag = "wl3", ik = "wl2" },
	{ id = "tom", n = "Bookworm", t = "Learn from %d tomes", ile = 2, zl = 200, exp = 60, ik = "tom3" },
}
-- stan: st = nil (można wziąć), "ma" (w toku), "gotowe" (czeka nagroda), "koniec" (wszystkie stopnie zrobione); s = stopień, n = ile już zrobione
local Z = {}
for i, q in L do Z[i] = { s = 1, n = 0 } end
Qu.L, Qu.Z = L, Z
local function ileTrzeba(i) return ceil(L[i].ile * (1 + .5 * (Z[i].s - 1))) end
local function nagroda(i) local k = 1 + .6 * (Z[i].s - 1) return floor(L[i].zl * k / 10 + .5) * 10, floor(L[i].exp * k / 5 + .5) * 5 end
local function tresc(i) local n = ileTrzeba(i) return n == 1 and L[i].t:find("%%d") == nil and L[i].t or (L[i].tt or L[i].t):format(n) end
local function nazwa(i) return L[i].n .. RZYM[Z[i].s] end
Qu.ileTrzeba, Qu.nagroda = ileTrzeba, nagroda
local function wToku() local n = 0 for _, z in Z do if z.st == "ma" or z.st == "gotowe" then n += 1 end end return n end
-- co widać nad kotkiem z zadaniami: "gotowe" = jest nagroda, "nowe" = jest co wziąć, "ma" = tylko w toku
function Qu.stan()
	local nowe = false
	for _, z in Z do if z.st == "gotowe" then return "gotowe" elseif not z.st then nowe = true end end
	local n = wToku()
	return nowe and n < Qu.NARAZ and "nowe" or n > 0 and "ma" or nil
end
local kolej = {} -- zadania na liście, w kolejności brania: { i, w = od kiedy, bl = błysk po postępie }
function Qu.zdarzenie(id, ile)
	for i, q in L do
		local z = Z[i]
		if q.id == id and z.st == "ma" then
			z.n = min(ileTrzeba(i), z.n + (ile or 1))
			for _, k in kolej do if k.i == i then k.bl = 0 end end
			if z.n >= ileTrzeba(i) then z.st = "gotowe" X.dzwiek("wezel") X.dzwiek("poziom", .45, 1.25) end
			Qu.wersja += 1
		end
	end
end
local function wez(i)
	if wToku() >= Qu.NARAZ then H.nie(`{Qu.NARAZ} QUESTS AT A TIME`, PAN.quest) return end
	Z[i].st, Z[i].n = "ma", 0
	table.insert(kolej, { i = i, w = 0 })
	X.dzwiek("kartka", 1.2) X.dzwiek("zaloz", .7)
	Qu.wersja += 1
end
local function zPaska(i) for j, k in kolej do if k.i == i then table.remove(kolej, j) return end end end
local function porzuc(i) Z[i].st, Z[i].n = nil, 0 zPaska(i) X.dzwiek("zamknij") Qu.wersja += 1 end
local function odbierz(i)
	local q, z = L[i], Z[i]
	if q.nag then
		local it = Rz.nowy(q.nag, 1)
		if not Po.dodaj(it) then H.nie("OTHERS FULL", PAN.quest) return end
		H.wpadlo(it, Rz.nazwa(it), it.jak)
	end
	local zl, xp = nagroda(i)
	X.daj(zl, xp)
	H.dobrze(`+{zl} GOLD  +{xp} EXP`, PAN.quest)
	X.dzwiek("kasa") X.dzwiek("poziom", .5, 1.1)
	zPaska(i)
	z.n = 0
	if z.s < STOPNI then z.s += 1 z.st = nil else z.st = "koniec" end
	Qu.wersja += 1 Po.wersja += 1
end
Qu.wez, Qu.porzuc, Qu.odbierz = wez, porzuc, odbierz
-- z zapisu: l[nazwa zadania] = { st, s, n }
function Qu.wczytaj(l)
	table.clear(kolej)
	for i, q in L do
		local o, z = l[q.id], Z[i]
		if type(o) == "table" then
			z.s = math.clamp(floor(tonumber(o.s) or 1), 1, STOPNI)
			z.st = (o.st == "ma" or o.st == "gotowe" or o.st == "koniec") and o.st or nil
			z.n = math.clamp(floor(tonumber(o.n) or 0), 0, ileTrzeba(i))
			if (z.st == "ma" or z.st == "gotowe") and #kolej < Qu.NARAZ then table.insert(kolej, { i = i, w = 9 }) end
		end
	end
	Qu.wersja += 1
end
-- co mówi kotek: zależy od tego, co dzieje się z zadaniami
local MOWI = {
	nowe = { "Got a job for you.\nIt pays in gold.", "The board is full again.\nRats, mostly.", "Somebody has to do it.\nWhy not you?" },
	ma = { "Still working on it?\nTake your time.", "Come back\nwhen the job is done." },
	gotowe = { "You did it?!\nHere, you earned it.", "I knew it!\nYour reward is waiting." },
	koniec = { "No more jobs.\nYou did them all!" },
}
local nrM = 0
function Qu.mowi() nrM += 1 local l = MOWI[Qu.stan() or "koniec"] return l[nrM % #l + 1] end

-- ---------- ikony ----------
local IK = {}
local function ikona(i)
	local q = L[i]
	if q.ik then return Rz.ik(q.ik) end
	if not IK[q.id] then
		IK[q.id] = q.id == "szczur" and Be.szczur(22.5, 0) or q.id == "osilek" and Be.stoj("osilek", 22.5, "stoi", 0, 1) or Be.stoj("krol", 22.5, "stoi", 0, 1.1)
	end
	return IK[q.id]
end
-- ikona wpasowana w kwadrat o boku m
local function wpasuj(s, x, y, m)
	local k = m / max(s.w, s.h)
	if k >= 1 then O.ikonaSr(s, x, y) else O.ikonaSk(s, x, y, k) end
end

-- ---------- okno ----------
function Qu.rozloz(p)
	local w1 = min(290, (O.FW - 42) // 2)
	local h1 = min(88, (O.FH - 90) // 3 - 5)
	p.w, p.h = 24 + 2 * w1 + 6, 38 + 3 * (h1 + 5) + 5
	p.x, p.y = (O.FW - p.w) // 2, max(5, (O.FH - p.h) // 2 - 8)
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	for i in L do
		local q = { typ = "kart", id = i, x = 12 + (i - 1) % 2 * (w1 + 6), y = 38 + (i - 1) // 2 * (h1 + 5), w = w1, h = h1 }
		table.insert(p.st, { typ = "qg", id = i, x = q.x + w1 - 93, y = q.y + h1 - 33, w = 88, h = 28 })
		table.insert(p.st, q)
	end
end
function Qu.klucz() return "" end
function Qu.kluczR() return tostring(Qu.wersja) end
-- pasek postępu z liczbą obok
local function postep(x, y, w, h, u, kol, tlo)
	O.owal(x, y, w, h, 3, INK)
	if tlo then O.pkt(x + 2, y + 2, w - 4, h - 4, tlo) end
	local f = R.farba(kol)
	local d = floor((w - 4) * u + .5)
	if d > 0 then O.pkt(x + 2, y + 2, d, h - 4, f[2]) O.pkt(x + 2, y + 2, d, 1, f[1]) end
end
function Qu.rys(p)
	H.ramka(p.w, p.h, "QUESTS", PAL.czerc)
	local ma = wToku()
	local t = `{ma}/{Qu.NARAZ} TAKEN`
	O.napisSr(t, p.w - 38 - O.dlN(t, 2), 15, PAP, 2, true)
	for _, s in p.st do
		if s.typ == "kart" then
			local i = s.id
			local q, z = L[i], Z[i]
			local kon = z.st == "koniec"
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, kon and PUSTE or z.st == "gotowe" and c(PAL.tlorz) or PAP)
			H.okienko(s.x + 6, s.y + 7, S, S, c(PAL.trawa), false)
			wpasuj(ikona(i), s.x + 6 + S // 2, s.y + 7 + S // 2, 42)
			O.tekst(nazwa(i), s.x + 62, s.y + 9, kon and cSZ or INK)
			O.tekst(kon and "All done" or tresc(i), s.x + 62, s.y + 26, cSZ)
			if z.st == "ma" or z.st == "gotowe" then
				local n = ileTrzeba(i)
				postep(s.x + 62, s.y + 44, 90, 11, z.n / n, z.st == "gotowe" and PAL.ziel or PAL.zloto)
				O.tekst(`{z.n}/{n}`, s.x + 158, s.y + 44, z.st == "gotowe" and cZIE or INK)
			end
			if not kon then
				-- nagroda
				local zl, xp = nagroda(i)
				local x, y = s.x + 8, s.y + s.h - 21
				O.znak("zl", x, y) x += 17 O.tekst(tostring(zl), x, y + 2, INK) x += O.szer(tostring(zl)) + 9
				local e = `{xp} EXP` O.tekst(e, x, y + 2, cZIE) x += O.szer(e) + 16
				if q.nag then O.ikonaSk(Rz.ik(q.nag), x + 2, y + 5, .55) end
			end
		end
	end
	for _, s in p.st do
		if s.typ == "qg" then
			local z = Z[s.id]
			if z.st == "koniec" then O.napisSr("DONE", s.x + s.w // 2, s.y + s.h // 2, c(PAL.zielj), 2) continue end
			local got, ma_ = z.st == "gotowe", z.st == "ma"
			local f = R.farba(got and PAL.zlotoc or ma_ and PAL.szary or ma >= Qu.NARAZ and PAL.szary or PAL.ziel)
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
			O.napisSr(got and "CLAIM" or ma_ and "DROP" or "TAKE", s.x + s.w // 2, s.y + s.h // 2 - 1, not got and not ma_ and ma >= Qu.NARAZ and c(PAL.szaryj) or PAP, 2)
		end
	end
end
-- zadanie z nagrodą mruga, żeby było je widać od razu
function Qu.zywe(p, px, py, czas)
	if czas % .8 > .45 then return end
	for _, s in p.st do if s.typ == "qg" and Z[s.id].st == "gotowe" then O.obrys(px + s.x - 2, py + s.y - 2, s.w + 4, s.h + 4, 2, cZOL) end end
end
function Qu.wcisk(s, prawy)
	if s.typ == "chow" then if not prawy then Qu.chowaj() end return true end
	if s.typ ~= "qg" then return s.typ == "kart" end
	if prawy then return true end
	H.odznacz()
	local st = Z[s.id].st
	if not st then wez(s.id) elseif st == "ma" then porzuc(s.id) elseif st == "gotowe" then odbierz(s.id) end
	return true
end
function Qu.karta(s, p) if s.typ == "qg" and Z[s.id].st ~= "koniec" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) end end

-- ---------- lista po prawej, pod przyciskami okien: same napisy bez tła, strzałka chowa ją i pokazuje ----------
Qu.guzik = nil -- miejsce strzałki na ekranie, gdy ją widać
local schow, wys = false, 1 -- wys = jak bardzo lista jest rozwinięta (0..1)
function Qu.chowaj() schow = not schow X.dzwiek("klik", nil, schow and .85 or 1.1) end
function Qu.podGuzikiem(x, y) local q = Qu.guzik return q and x >= q.x and x < q.x + q.w and y >= q.y and y < q.y + q.h and q or nil end
local function strzalka(x, y, dol)
	local f = R.farba(PAL.guzik)
	O.owal(x, y, 26, 22, 5, PAP) O.owal(x + 1, y + 1, 24, 20, 5, INK) O.owal(x + 3, y + 3, 20, 16, 3, function(_, r) return r < 1 and f[1] or f[2] end)
	for q = 0, 5 do local yy = dol and y + 14 - q or y + 7 + q O.pkt(x + 12 - q, yy, 2 * q + 2, 1, PAP) end
end
-- y = od jakiej wysokości; zaslania(x, y, w, h) mówi, czy w tym miejscu stoi otwarte okno; wykrz = pod ostatnim przyciskiem skacze wykrzyknik drzewka, więc nagłówek staje obok niego
function Qu.pasek(dt, czas, y, zaslania, wykrz)
	y += Qu.przes or 0 -- w kanałach nad listą jest minimapa
	Qu.dol, Qu.guzik = 0, nil
	if #kolej == 0 then return end
	local tel = O.FH < 515
	local w, h, gl, ox = tel and 290 or 236, tel and 23 or 39, wykrz and 34 or 26, wykrz and 48 or 0
	local x = O.FW - w - 6
	wys += math.clamp((schow and 0 or 1) - wys, -dt * 6, dt * 6)
	local got, blysk = false, false
	for _, k in kolej do
		k.w += dt
		if k.bl then k.bl += dt if k.bl > .5 then k.bl = nil else blysk = true end end
		got = got or Z[k.i].st == "gotowe"
	end
	if zaslania(x, y, w, gl + (schow and 0 or #kolej * h)) then return end
	-- nagłówek ze strzałką; gdy lista jest schowana, miga zamiast niej
	local t = schow and `QUESTS {#kolej}` or "QUESTS"
	local dl = O.dlN(t, 2)
	local mig = schow and (blysk and czas % .16 < .08 or got and czas % 1 < .5)
	Qu.guzik = { typ = "chow", x = O.FW - dl - 50 - ox, y = y - 5, w = dl + 50, h = 30 }
	O.zPamieci("questy", `{t}{mig}`, dl + 40, 24, O.FW - dl - 46 - ox, y - 1, function()
		O.napisSr(t, 4, 12, mig and cZOL or PAP, 2, true)
		strzalka(dl + 13, 1, schow)
	end)
	Qu.dol = gl + floor(#kolej * h * wys + .5) + (Qu.przes or 0)
	if wys <= 0 then return end
	for j, k in kolej do
		local i, z = k.i, Z[k.i]
		local n, zr = ileTrzeba(i), z.st == "gotowe"
		local e = 1 - (1 - min(1, k.w * 4)) ^ 3
		local bl = k.bl and k.bl % .16 < .08 or zr and czas % 1 < .5
		O.zPamieci("quest" .. j, `{i}{z.s} {z.n} {zr} {bl}{tel}`, w, h, x + floor((1 - e * wys) * (w + 12)), y + gl + floor((j - 1) * h * wys), function()
			local m = tel and 21 or 30
			local px = w - m - 8 -- tu kończą się napisy, dalej jest już tylko ikona
			wpasuj(ikona(i), w - m // 2 - 2, h // 2, m)
			local ile, kol = `{z.n}/{n}`, zr and cZIJ or cZOL
			if tel then
				local s = zr and "DONE" or ile
				local l = O.dlN(s, 2)
				O.napisSr(s, px - l, h // 2, kol, 2, true)
				O.napisSr(nazwa(i), px - l - 8 - O.dlN(nazwa(i), 2), h // 2, bl and cZOL or PAP, 2, true)
				return
			end
			O.napisSr(nazwa(i), px - O.dlN(nazwa(i), 2), 10, bl and cZOL or PAP, 2, true)
			if zr then O.napisSr("GET YOUR REWARD", px - O.dlN("GET YOUR REWARD", 2), 28, cZIJ, 2, true)
			else
				local l = O.dlN(ile, 2)
				O.napisSr(ile, px - l, 28, cZOL, 2, true)
				postep(px - l - 98, 22, 90, 12, z.n / n, PAL.zloto, cFIO)
			end
		end)
	end
end
return Qu
