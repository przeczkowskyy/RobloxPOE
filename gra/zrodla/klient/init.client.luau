--!native
--!optimize 2
-- Makieta: jedna plansza, kotek i kilku przeciwników. Cała gra działa u gracza i służy do oceny wyglądu.
local UIS, Run, Players, Gui = game:GetService("UserInputService"), game:GetService("RunService"), game:GetService("Players"), game:GetService("GuiService")
local StarterGui, SoundService = game:GetService("StarterGui"), game:GetService("SoundService")
local ja = Players.LocalPlayer
for _, t in { Enum.CoreGuiType.PlayerList, Enum.CoreGuiType.Backpack, Enum.CoreGuiType.Chat, Enum.CoreGuiType.EmotesMenu, Enum.CoreGuiType.Health } do pcall(function() StarterGui:SetCoreGuiEnabled(t, false) end) end
local podglad = workspace:WaitForChild("PodgladPlanszy", 2)
if podglad then podglad.Parent = nil end -- zwykłe klocki są tylko do oglądania w edytorze

local PAL = require(script.Paleta)
local R, M = require(script.Rysik), require(script.Modele)
local O, K = require(script.Obraz), require(script.Kotek)
local Rz, Po, Um = require(script.Rzeczy), require(script.Postac), require(script.Umiejetnosci)
local Pa, Cz, St, Lu, Ce = require(script.Panele), require(script.Czary), require(script.Stany), require(script.Lupy), require(script.Cel)
local Mi, Qu = require(script.Miejsca), require(script.Questy)
local Be, Ka = require(script.Bestie), require(script.Kampania)
local Us, Ty = require(script.Ustawienia), require(script.Tytul) -- ustawienia i ekran startowy
local Dz, Sa = require(script.Dziadek), require(script.Samouczek) -- stary kot i nauka na dachu
local Ko = require(script.Konto) -- zapis postępu
local Sc = require(script.Scenka) -- filmiki z bossami
local Ra = require(script.Razem) -- wspólna gra
local Sf, Ef, El, Sk, Pt = require(script.Strefy), require(script.Efekty), require(script.Elity), require(script.Skarby), require(script.Portal)
local Mc, Oc = require(script.Moce), require(script.Osci) -- moce unikatów, ości i sklep ołtarza
-- ekran ładowania (zrodla/pierwsze) pyta o postęp przez atrybuty gracza
local function postep(v) if ja then ja:SetAttribute("Postep", v) if v >= 1 then ja:SetAttribute("Gotowe", true) end end end
postep(.36)
O.start(ja:WaitForChild("PlayerGui"))
repeat task.wait() until O.rozmiar()
postep(.42)
Ko.dane = Ko.wczytaj()
postep(.5)
local PIERWSZE = Run:IsStudio() and workspace:GetAttribute("Miejsce") or "zaulek"
while not O.jest(PIERWSZE) do task.wait(.1) end
O.miejsce(PIERWSZE) -- gra zaczyna się w zaułku; w Studio można zacząć od razu w krainie

local ceil = math.ceil
local floor, sin, cos, abs, min, max, rad, pi = math.floor, math.sin, math.cos, math.abs, math.min, math.max, math.rad, math.pi
local Q = math.sqrt(.5)
local g = Random.new()
local function P(s, t) return (s - t) * Q, (s + t) * Q end
local function ekran(x, y) return floor(O.MW / 2 + (x + y) * R.KX + .5), floor(O.MH / 2 - (y - x) * R.KY + .5) end
local function kat(dx, dy) return math.deg(math.atan2(dx, -dy)) end
local function kier(r) return sin(rad(r)), -cos(rad(r)) end
-- przez = ten kotek może przejść przez kratę sali bossa (4), bo dopiero wchodzi
local function zajete(x, y, przez)
	local i, j = floor((x + 85) * 2), floor((y + 85) * 2)
	if i < 0 or j < 0 or i > 339 or j > 339 then return true end
	local v = buffer.readu8(O.kolizje, j * 340 + i)
	return v > 0 and not (v == 4 and przez == true)
end
-- czy z miejsca na miejsce da się przebiec na wprost
local function naWprost(x, y, x1, y1)
	local n = math.ceil(max(abs(x1 - x), abs(y1 - y)) / .6)
	for i = 1, n - 1 do if zajete(x + (x1 - x) * i / n, y + (y1 - y) * i / n) then return false end end
	return true
end
-- mur, drzewo, latarnia: tego nie przeleci strzała ani czar (nad wodą i kamieniami lecą)
local function wysokie(x, y)
	local i, j = floor((x + 85) * 2), floor((y + 85) * 2)
	return i < 0 or j < 0 or i > 339 or j > 339 or buffer.readu8(O.kolizje, j * 340 + i) > 1
end
local function wolne(x, y)
	if not zajete(x, y) then return x, y end
	for r = 1, 24 do for a = 0, 15 do
		local X, Y = x + cos(a * pi / 8) * r * .5, y + sin(a * pi / 8) * r * .5
		if not zajete(X, Y) then return X, Y end
	end end
	return x, y
end
local function rusz(o, dx, dy)
	-- krótkie kroki i ślizganie się po ścianach
	local n = math.ceil(max(abs(dx), abs(dy)) / .3)
	for _ = 1, n do
		if not zajete(o.x + dx / n, o.y, o.przez) then o.x += dx / n end
		if not zajete(o.x, o.y + dy / n, o.przez) then o.y += dy / n end
	end
end
local dzwiek = require(script.Dzwieki).graj

-- ---------- duszki: liczone raz, potem z pamięci ----------
local Kl = require(script.Klatki)
local duszek = Kl.wspolny
local function dkro(r, f, c, z) return duszek(`b{r}{f}{c}{z and 1 or 0}`, M.krolik, r * 22.5, f, c, z) end
local function dgol(r, a, f, k) return duszek(`g{r}{a}{f}{k}`, M.golem, r * 22.5, a, f, k) end
local function dkul(r, f, q) return duszek(`u{r}{f}/{q}`, M.kulka, r * 22.5, f, q) end
local function dkos(r, k, c) return duszek(`o{r}{k}{c}`, M.kostka, r * 15, k, c) end
local function szes(r) return floor(r / 22.5 + .5) % 16 end
local kolejka = {}
Be.zadania(kolejka, duszek) -- szczury i szlamy najpierw: na nich gra się zaczyna
Mi.zadania(kolejka)
for r = 0, 15 do
	for f = 0, 20 do table.insert(kolejka, function() dkro(r, f, PAL.krolik, true) end) end
	if O.gdzie == "proba" then for f = 0, 11 do table.insert(kolejka, function() dgol(r, "idzie", f, .62) end) table.insert(kolejka, function() dgol(r, "bije", f, .62) end) end end -- golem jest tylko na mapie próbnej
end
for _, l in { Rz.B, Rz.W } do for id, d in l do table.insert(kolejka, function() Rz.naZiemi({ id = id, d = d }) end) end end
for r = 0, 7 do for f = 0, 15 do table.insert(kolejka, function() dkul(r, f, 1) end) end end
-- umiejętności: to, co kręci się w wielu klatkach, też lepiej mieć gotowe
for lv = 1, 10 do for f = 0, lv > 9 and 1 or 0 do table.insert(kolejka, function() Rz.naZiemi(Um.rzecz(lv), f) end) end end
for f = 0, 7 do for n, m in { tr = M.traba, ["or"] = M.orb } do table.insert(kolejka, function() duszek(n .. f, m, f) end) end table.insert(kolejka, function() duszek("wi" .. f, M.wirek, f, 4) end) table.insert(kolejka, function() duszek("gm" .. f, R.gwiazda, f, .72) end) end
for r = 0, 15 do for n, m in { os = M.ostrze, so = M.sopel, dz = M.drzazga } do table.insert(kolejka, function() duszek(n .. r, m, r * 22.5) end) end for f = 0, 5 do table.insert(kolejka, function() duszek(`fe{r}{f}`, M.feniks, r * 22.5, f) end) end end
for v = 0, 3 do table.insert(kolejka, function() duszek("ch" .. v, M.chmura, v) end) end
require(script.Mapa).zadania(kolejka) -- tło i wyspy z okna mapy
local nk, laduje = 1, ja and 0 or nil -- laduje = od ilu sekund stoi ekran ładowania
local function zKolejki() local f = kolejka[nk] kolejka[nk] = false nk += 1 f() end

-- ---------- stan gry ----------
local kot = { hp = 100, mhp = 100, mp = 60, mmp = 60, rot = 45, anim = "stoi", t = 0, niet = 3, kx = 0, ky = 0, puls = 0, pulsm = 0, vx = 0, vy = 0, nrc = 0, przerwa = 9, st = K.nowy(), slad = {}, lvl = 1, exp = 0, zl = 0, expp = 0, zlp = 0, pulsz = 0, pulse = 0, awans = 9, zz = 0, cd = {}, os = 0, spok = 9, pulso = 0, mig = 0 }
local function naStart(pada) kot.x, kot.y = wolne(table.unpack(pada and require(script.Drapaki).odrodz() or Mi.START[O.gdzie])) end -- pada: po porażce kotek wstaje przy ostatnim drapaku
naStart()
local wrogowie, kostki, liczby, krople, kregi, przyj = {}, {}, {}, {}, {}, {}
-- na start sam miecz w łapie: hełm, włóczkę, tom i punkt gracz dostaje po kolei w nauce u starego kota (Samouczek.luau)
Po.eq.bron1 = Rz.nowy("miecz")
-- pełny zestaw do prób: tryb próbny w ustawieniach (tylko dla ekipy studia, nic się nie zapisuje), a w Studio od razu, gdy Workspace ma atrybut Pelno
local function komplet()
	-- wszystko leży w skrytce, bo plecak ma jedną stronę: pierwsza zakładka to unikaty (36 sztuk), druga każda baza (bronie do walki z bliska i tarcze, łuki z kołczanami, kostury i reszta), trzecia wersje z żywiołem
	-- lv = 1: przy próbach wszystko da się od razu założyć
	local function probna(id, w) local it = Rz.nowy(id) if w then Rz.wersja(it, w) end it.lv = 1 if not Po.schowaj(it, w and 3 or Rz.UNIL and table.find(Rz.UNIL, id) and 1 or 2) then Po.dodaj(it) end end
	for _, id in Rz.UNIL do probna(id) end
	for _, id in { "miecz", "mieczm", "mieczl", "mieczk", "mieczs", "mieczg", "dlugip", "dlugih", "dlugik", "dlugi", "dlugic", "dlugit", "tarczadm", "tarczad", "tarczaz", "tarczazw", "tarczads", "tarczazk",
		"lukk", "luk", "lukh", "lukl", "luks", "luka", "kolczan", "kolczanf", "kolczano", "kolczank", "kolczanz", "kolczanr", "rozdzka", "rozdzkag", "rozdzkae", "rozdzkaf", "rozdzkaz", "rozdzkap",
		"fokus", "fokusk", "fokusd", "fokusc", "fokusl", "fokush" } do probna(id) end
	for _, q in { "dlugik:thunder", "mieczl:pyro", "dlugih:frost", "dlugic:pyro", "luka:pyro", "luks:thunder", "lukh:frost", "rozdzkag:frost", "dlugit:pyro", "mieczm:thunder" } do local a = q:split(":") probna(a[1], a[2]) end
	for _, id in { "helmsl", "zbrojazr", "spodniesl", "recezr", "butysl", "pierr", "amur" } do probna(id) end
	for _, q in { { "wl2", 2 }, { "wl3", 2 }, { "wl4", 2 }, { "wlt", 2 }, { "wlc", 4 }, { "igla", 3 }, { "kosc", 3 } } do Po.dodaj(Rz.nowy(q[1], q[2])) end
	for _, lv in { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 10 } do Um.znajdz(lv) end
	kot.lvl = max(kot.lvl, 12) Po.lvl = kot.lvl -- żeby dało się przeczytać każdy tom i założyć prawie każdą rzecz
	Po.punkty, kot.zl, Ka.st.sam, Ka.st.lek, Ka.st.wszedl = max(Po.punkty, kot.lvl - 1), max(kot.zl, 20000), true, 2, true
end
if Run:IsStudio() and workspace:GetAttribute("Pelno") then komplet() end
local S
function Po.poZmianie()
	S = Po.S
	kot.mhp, kot.mmp = S.mhp, S.mmp
	kot.hp, kot.mp, kot.os = min(kot.hp, S.mhp), min(kot.mp, S.mmp), min(kot.os, S.mos)
	if S.typ ~= "miecz" then kot.nab, kot.nabC = nil, nil end
end
Po.licz()
local function atak(m) return g:NextNumber(S.amin, S.amax) * m end
local upusc = Lu.upusc
local czas, stopklatka, wstrzas, czasG = 0, 0, 0, 0 -- czasG = ile trwa gra po ekranie startowym
local RE = { krolik = { hp = 34, exp = 12, zl = { 3, 6 }, r = .7, kol = { PAL.krolik, PAL.krolik, PAL.stal, PAL.roz } }, golem = { hp = 76, exp = 34, zl = { 11, 18 }, r = 1.1, kol = { PAL.wrog, PAL.wrogj, PAL.wrogc, PAL.mech, PAL.mechj } }, kulka = { hp = 400, exp = 0, zl = { 0, 0 }, r = 1.15, kol = { PAL.krem, PAL.krem, PAL.czer, PAL.skoraj } } }
local ODP = { golem = { panc = 25, zyw = 20, swoj = 50 }, kulka = { panc = 30, zyw = 30, swoj = 30 } }
for n, t in Be.T do RE[n] = t if t.panc then ODP[n] = { panc = t.panc, zyw = t.zyw } end end
-- stwór z listy Bestii w podanym miejscu planszy; mo = o ile groźniejszy niż zwykle
local function bestia(typ, x, y, mo)
	local T = Be.T[typ]
	x, y = wolne(x, y) mo = mo or 1
	local po = Ka.POZ[O.gdzie]
	local h = max(1, floor(T.hp * (po and (T.boss and po.bz or not T.boss and po.zy) or 1)))
	local w = { bt = T, mo = mo, typ = typ, k = T.boss and 1.3 or 1, x = x, y = y, dx = x, dy = y, hp = h, mhp = h, r = T.r, rot = T.stoi and 45 or g:NextInteger(0, 15) * 22.5, stan = "stoi", t = g:NextNumber(0, 1), bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = g:NextNumber(0, 8) }
	table.insert(wrogowie, w)
	return w
end
-- boss zmienia postać (druga faza): zostaje ten sam, tylko z innym typem, modelem, atakami i życiem
local function zmienTyp(w, typ)
	local B = Be.T[typ]
	local k = B.hp / w.bt.hp
	w.typ, w.bt, w.r = typ, B, B.r
	w.mhp = floor(w.mhp * k + .5) if w.mhp0 then w.mhp0 = floor(w.mhp0 * k + .5) end
end
local function trwaPrzemiana(w) return w.przem ~= nil and czas < w.przem end
local function ozyw(w) Ka.swiezy(w) if w.bt and w.bt.pierw then zmienTyp(w, w.bt.pierw) end w.przem = nil w.hp, w.x, w.y, w.stan, w.t, w.zly, w.kx, w.ky, w.z, w.umar, w.bum, w.pod, w.sto, w.gl, w.fazaB, w.lic = w.mhp, w.dx, w.dy, "stoi", 0, false, 0, 0, 0, nil, nil, nil, nil, nil, nil, nil w.worek, w.ucieka, w.susy, w.hau, w.ileS, w.wol, w.cel = nil, nil, nil, nil, nil, nil, nil Ra.ozyl(w) end
-- potwór przejęty po graczu, który wyszedł: stoi spokojnie, ale zostaje tam, gdzie był, z tym samym życiem
local function uspokoj(w) w.stan, w.t, w.kx, w.ky, w.z, w.bum, w.pod, w.sto, w.gl, w.fazaB, w.wol, w.cel, w.bez, w.tar, w.kt, w.odp = "stoi", 0, 0, 0, 0, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, .5 end
local function wrog(typ, s, t, k)
	local x, y = wolne(P(s, t))
	local h = RE[typ].hp * (k and k > 1 and 3.6 or 1)
	-- golem nosi w piersi jeden z żywiołów i połowa jego ciosu to ten żywioł
	local zyw = typ == "golem" and ({ "ogien", "zimno", "blysk" })[#wrogowie % 3 + 1] or nil
	table.insert(wrogowie, { zyw = zyw, typ = typ, k = k or 1, x = x, y = y, dx = x, dy = y, hp = h, mhp = h, r = RE[typ].r * (k and k > 1 and 1.9 or 1), rot = g:NextInteger(0, 7) * 45, stan = "stoi", t = g:NextNumber(0, 1), bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = g:NextNumber(0, 8) })
end
-- kto żyje w krainie testowej; pojawia się przy pierwszym wejściu
local function zaludnij()
	for _, p in { { -7, -12.5 }, { 6.5, -11.5 }, { -13, -4.5 }, { 7.5, -8 }, { 1.5, 6 }, { -21, -2.5 }, { -38, 20 }, { -34, 26 }, { -29, -33 }, { -24, -36 }, { 35, 33 }, { 38, 30 }, { 36, 37 }, { 34, -8 } } do wrog("krolik", p[1], p[2]) end
	wrog("golem", 20, 5, .62) wrog("golem", 26, .5, .62) wrog("golem", -10, -6.5, .62)
	wrog("golem", 35, -21, .62) wrog("golem", 40, -26, .62) wrog("golem", -40, 25, .62)
	wrog("golem", -1.4, 16.5, 1.2)
	-- kulka treningowa obok startu: do sprawdzania obrażeń i stanów, nie atakuje i nie ginie
	do
		wrog("kulka", 3.4, -21, .62)
		local w = wrogowie[#wrogowie]
		w.px, w.py, w.toc, w.vz, w.sq, w.rot = w.x, w.y, .3, 0, 0, 45
	end
	for i, p in { { -10.5, -19.5, PAL.futro3 }, { -9, -10.4, PAL.futro2 }, { 21, -16.5, PAL.futro3 }, { -14, 20, PAL.futro2 }, { 9.5, -40, PAL.futro2 }, { -38, -18, PAL.futro3 } } do
		local x, y = wolne(P(p[1], p[2]))
		przyj[i] = { x = x, y = y, dx = x, dy = y, c = p[3], rot = 45, t = i * .7, z = 0, stan = "stoi" }
	end
end

local function kostka(x, y, z, c, sila, k)
	if #kostki > (O.ileK or 160) then table.remove(kostki, 1) end
	local a = g:NextNumber(0, 2 * pi)
	local v = g:NextNumber(.4, 1) * sila
	table.insert(kostki, { x = x, y = y, z = z, vx = cos(a) * v, vy = sin(a) * v, vz = g:NextNumber(3, 9), c = c, k = k or ({ .28, .36, .46 })[g:NextInteger(1, 3)], r = g:NextInteger(0, 5), t = g:NextNumber(.7, 1.3) })
end
local cEXP, cGOLD = O.c(PAL.fioletj), O.c(PAL.zloto)
local cPAP, cYE, cRE, cMP, cGR = O.c(PAL.papier), O.c(PAL.zloto), O.c(PAL.czer), O.c(PAL.niebj), O.c(PAL.zielj)
local cOS = O.c(PAL.oslona)
local nl = 0
local function liczba(t, x, y, z, c, k) nl += 1 local b = (nl % 3 - 1) * .75 local l = { t = t, x = x + b, y = y + b, z = z + nl % 2 * .7, c = c, k = k or 1, w = 0 } table.insert(liczby, l) return l end
local function nagroda(t, x, y, z, c, k, po) table.insert(liczby, { t = t, x = x, y = y, z = z, c = c, k = k, w = -po, dl = 1.5 }) end
local function potrzeba() return Ka.potrzeba(kot.lvl) end
local function awans()
	kot.awN = kot.awans < 2 and (kot.awN or 0) + 1 or 1 -- kilka poziomów naraz: jeden napis z sumą punktów
	kot.exp -= potrzeba() kot.lvl += 1 kot.awans = 0 Pa.nowe = true
	Po.lvl = kot.lvl Po.punkty += 1 Po.licz()
	kot.hp, kot.mp, kot.os = kot.mhp, kot.mmp, S.mos kot.puls, kot.pulsm, kot.pulso = 1, 1, 1
	K.pchnij(kot.st, "z", 9) K.pchnij(kot.st, "sq", 8)
	dzwiek("poziom") wstrzas = max(wstrzas, 2.5)
	table.insert(kregi, { x = kot.x, y = kot.y, ro = 2.6, t = 0, dl = .5 })
	Po.wersjaD += 1
	for _ = 1, 34 do kostka(kot.x, kot.y, g:NextNumber(.2, 2.6), ({ PAL.zloto, PAL.papier, PAL.fiolet, PAL.fioletj })[g:NextInteger(1, 4)], 5.5) end
end
local function zyje(o) return o.hp > 0 and not o.ukr and not o.pod end -- ukryty w ciemności albo pod ziemią nie jest celem
-- odejmuje życie i pokazuje liczby; cz = { { żywioł albo false, ile }, ... }, dot = podpalenie (mała liczba, bez błysku)
-- ser = drobne trafienie z serii (tornado, promień): zamiast słupka liczb rośnie jedna suma
local function ubytek(w, cz, kryt, dot, ser)
	local suma = 0
	if trwaPrzemiana(w) then return 0 end
	if not dot then require(script.Ustawienia).mega(w, cz, czas) end
	for _, q in cz do q[2] = max(1, floor(q[2] + .5)) suma += q[2] end
	Ce.trafiony(w, w.hp, czas, dot)
	w.hp -= suma w.pasek = 4 w.zly = true
	Ra.cios(w, suma)
	if w.typ == "kulka" and w.hp < 1 then w.hp, w.peln = 1, true end -- kulka nie ginie, tylko nawija się od nowa
	-- kilka trafień naraz (salwa strzał) to jedna suma, a nie stos liczb
	local l = not dot and w.lic
	local ta = ser and l and l.ser and l.w < .55 and czas - l.ser < 1.5
	if ta then l.w, l.x, l.y = min(l.w, .05), w.x, w.y
	elseif not l or l.w >= .09 then
		if dot then l = { x = w.x + .5 * w.r + .3, y = w.y + .5 * w.r + .3, z = St.nad(w) * .55, k = 1 } -- podpalenie: małe liczby z boku
		else
			-- nowa liczba wypycha poprzednie w górę, więc nie zasłaniają się nawzajem
			for _, q in liczby do if q.wr == w then q.pz += kryt and 1.6 or 1.15 end end
			l = { x = w.x, y = w.y, z = St.nad(w), k = 2, wr = w, pz = 0, oz = 0, dl = .95, ser = ser and czas or nil } w.lic = l
		end
		l.cz, l.w = {}, 0
		table.insert(liczby, l)
	end
	if kryt then l.kryt, l.k = true, 3 end
	for _, q in cz do
		local jest = false
		for _, p in l.cz do if p.el == q[1] then p.v += q[2] jest = true break end end
		if not jest then table.insert(l.cz, { el = q[1], v = q[2] }) end
	end
	return suma
end
local smierc
local ZYW = { "ogien", "zimno", "blysk" }
-- pancerz i odporności przeciwników w procentach; golem najlepiej znosi żywioł, który nosi w piersi. Przebicie z drzewka je obniża.
local function odpor(w, e)
	local o = ODP[w.typ]
	local el = w.el and El.odpor(w, e) or 0 -- skóra z kamienia albo runy ulepszonego
	if not o then return max(0, el - (el > 0 and (e and S.prz or S.prza) or 0)) end
	return max(0, min(80, (e and (w.zyw == e and o.swoj or o.zyw) or o.panc) + (w.k > 1 and not w.bt and 10 or 0) + el) - (e and S.prz or S.prza))
end
Ce.start(odpor)
local function rozped() return kot.rozT and czas < kot.rozT and 1 + .05 * kot.rozN or 1 end -- moc: krytyki rozpędzają ataki
-- el = żywioł umiejętności, o = { um = cios umiejętnością, kryt = dodatkowa szansa, baza = obrażenia przed premią do jej żywiołu }
-- lk = drobne trafienie z serii (nie zatrzymuje obrazu), nak = ile stosów żywiołu dokłada, wt = z umiejętności pasywnej, nab = żywioł na ostrzu
-- zwykły cios mieczem albo strzała może chybić (celność: Po.S.cel); umiejętności i czary trafiają zawsze
local function pudlo(w)
	if not S.pudlo or w.hp <= 0 or w.lod or g:NextNumber() * 100 < S.cel then return false end
	table.insert(liczby, { t = "MISS", x = w.x, y = w.y, z = w.bt and w.bt.pas or 4, c = cPAP, k = 2, w = 0 })
	return true
end
local function zran(w, ile, dx, dy, sila, el, o)
	if w.hp <= 0 or w.ukr or w.pod or Sc.jest() or trwaPrzemiana(w) then return end
	local sp = S.spec
	local lk = o and o.lk
	local kryt = not S.bezk and (g:NextNumber() * 100 < S.kryt + (o and o.kryt or 0) + Cz.krytZ(w) or sp.lowca and w.hp >= w.mhp)
	local m = (kryt and S.krytm / 100 or 1) * Cz.obrZ(w)
	-- tarcza przeciwnika: od przodu przechodzi tylko ćwierć ciosu
	if w.tar and Be.blok(w, dx, dy) then
		m *= .25
		if czas - (w.tarT or -9) > .4 then w.tarT = czas table.insert(liczby, { t = "BLOCKED", x = w.x, y = w.y, z = w.bt.pas or 4, c = cPAP, k = 2, w = 0 }) dzwiek("blokz", .8, 1.2) end
		for _ = 1, 3 do kostka(w.x - dx * w.r, w.y - dy * w.r, 1.6, PAL.blyskj, 5, .25) end
	end
	m *= Mc.przed(w, kryt, o)
	-- moce klas z drzewka
	if sp.kat and w.hp < w.mhp * .3 then m *= 1.5 end
	if sp.szal and kot.hp < kot.mhp * .4 then m *= 1.4 end
	if kot.cien and kot.anim ~= "zryw" then
		-- cios z cienia: podwójny, dla wszystkich trafionych tym samym zamachem
		if czas > kot.cien or kot.cienT and czas - kot.cienT > .1 then kot.cien = nil else m *= 2 kot.cienT = kot.cienT or czas end
	end
	if sp.dystans then m *= 1 + .4 * math.clamp((math.sqrt((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2) - 3) / 7, 0, 1) end
	if sp.nadmiar and o and o.um and czas < (kot.nadT or 0) then m *= 1.4 end
	if sp.mlot then
		if not w.kruT or czas - w.kruT > 4 then w.kru = 0 end
		m *= 1 + .04 * w.kru w.kru, w.kruT = min(10, w.kru + 1), czas
	end
	if sp.rozped and kryt then kot.rozN, kot.rozT = rozped() > 1 and min(8, kot.rozN + 1) or 1, czas + 3 end
	if sp.olbrzym and not (o and o.um) then ile += kot.mhp * .04 end
	local baza = (o and o.baza or ile) * m
	local cz = { { el or false, ile * m } }
	-- premie do żywiołów dokładają się do każdego ciosu; ogólna premia za każdym razem trafia w losowy żywioł
	local los = S.ell > 0 and ZYW[g:NextInteger(1, 3)]
	for _, e in ZYW do
		local wz = S.wz[e] * (1 + S.wd[e] * g:NextNumber(-1, 1)) -- dodawane obrażenia żywiołu losują się z przedziału z karty
		local p = e == el and 0 or S.ez[e] + wz + (e == los and S.ell or 0)
		if e == el then cz[1][2] += baza * wz / 100 end -- żywioł samej broni nie przepada, gdy cały cios jest z tego żywiołu
		if o and o.nab and o.nab.el == e then p += o.nab.p end
		if p > 0 then table.insert(cz, { e, baza * p / 100 }) end
	end
	if S.chaos > 0 then table.insert(cz, { "chaos", baza * S.chaos / 100 }) end
	Mc.zywioly(cz)
	if not (kryt and sp.grot) then for _, q in cz do if q[1] ~= "chaos" then q[2] *= 1 - odpor(w, q[1]) / 100 end end end
	local suma = ubytek(w, cz, kryt, nil, lk)
	w.bl = .1
	local wys = St.wys(w)
	local kol = RE[w.typ].kol
	local ods = w.lod and 0 or w.bt and (w.bt.odr or 1) or w.typ == "golem" and .12 / w.k or w.typ == "kulka" and .5 or 1
	if w.typ == "kulka" and not w.lod then w.vz, w.sq = max(w.vz, kryt and 6 or 3.4), .16 end
	w.kx += dx * sila * ods w.ky += dy * sila * ods
	for _ = 1, lk and 2 or 5 do kostka(w.x - dx * .5, w.y - dy * .5, wys * .5, kol[g:NextInteger(1, #kol)], 5) end
	for i = 2, #cz do for _ = 1, 3 do Cz.pyl(w.x - dx * .4, w.y - dy * .4, wys * .5, cz[i][1], 5) end end
	dzwiek((w.typ == "golem" or w.typ == "gniazdo") and "drewno" or "cialo", lk and .5 or 1, w.k > 1 and .88 or 1)
	if kryt then dzwiek("kryt") end
	if not lk then stopklatka = max(stopklatka, o and o.um and .025 or kryt and .09 or .045) end
	if not (o and o.um) then kot.mp = min(kot.mmp, kot.mp + 2) end
	local wr = S.krad / 100 * Mc.krad()
	if wr > 0 then kot.hp = min(kot.mhp, kot.hp + suma * wr) end
	if w.lod then St.peka(w, suma, kryt or o and o.um)
	else for _, q in cz do if q[1] then St.doloz(w, q[1], q[2], (q[1] == el and (o and o.nak or 2) * (sp.kataliz and 1.5 or 1) or 1) * (kryt and sp.przewod and 2 or 1)) end end if sp.spektrum then St.doloz(w, ZYW[g:NextInteger(1, 3)], baza * .15, 1) end end
	if S.krwaw > 0 and not (o and o.wt) and g:NextNumber() * 100 < S.krwaw then St.krwaw(w, baza) end
	Cz.trafil(w, suma, kryt, o) Mc.trafil(w, suma, kryt, o, dx, dy)
	if w.hp <= 0 then smierc(w) end
end
-- pierwsza faza padła: boss nie ginie, tylko się przemienia; zdalnie = tak powiedział gospodarz pokoju
local function przemien(w, zdalnie)
	if trwaPrzemiana(w) then return end
	if not zdalnie and not Ra.faza(w) then w.hp = 1 return end
	Be.odwolaj(w) Be.czysc() St.czysc(w)
	local A, d = w.bt, Sc.PRZEM[w.typ]
	w.hp, w.kx, w.ky, w.umar, w.wst = w.mhp, 0, 0, nil, nil
	w.przem = czas + (d and d.dl or 0) + .5
	local function podmien()
		if w.bt ~= A then return end
		zmienTyp(w, A.druga)
		w.hp, w.stan, w.t, w.z, w.bum, w.pod, w.sto, w.gl, w.fazaB, w.wol, w.cel, w.bez, w.tar, w.odp = w.mhp, "stoi", 0, 0, nil, nil, nil, nil, nil, nil, nil, nil, nil, .6
	end
	if kot.hp > 0 and (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 < 900 and not Mi.zajety() and not Sc.jest() then Sc.przemiana(w, podmien, function() w.przem = nil end) else podmien() end
end
function smierc(w)
	if w.umar then return end
	if w.bt and w.bt.druga then przemien(w) return end
	w.umar = true
	Ra.padl(w)
	-- ktoś inny pokonał go daleko stąd: bez łupu i bez huku
	if Ra.ile > 1 and w.bt and not w.bt.boss and (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 > 1100 then w.t = 0 Be.zginal(w) if w.el then El.zginal(w) end St.czysc(w) return end
	Cz.zginal(w) Mc.zginal(w)
	if w.bt then Be.zginal(w) Ka.zginal(w) if w.el then El.zginal(w) end end
	local wys = St.wys(w)
	local hoj = w.bt and w.bt.hoj or w.k > 1 and 6 or w.typ == "golem" and 2 or 1 -- jak hojny łup
	local kol = RE[w.typ].kol
	local lod = St.rozpad(w) -- zamrożony rozsypuje się na kawałki lodu
	St.czysc(w)
	if S.wyb > 0 then
		-- moc chaosu: pokonany wybucha i rani tych obok, a oni mogą wybuchnąć następni
		St.pozniej(.14, function()
			Cz.wybuch(w.x, w.y, "chaos", w.k > 1 and 1.7 or 1.1) dzwiek("wybuch", .9, 1.1) wstrzas = max(wstrzas, 4)
			table.insert(kregi, { x = w.x, y = w.y, ro = 3, t = 0, dl = .35, c = St.KOL.chaos })
			for _, v in wrogowie do if v.hp > 0 and (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < (3 + v.r) ^ 2 then ubytek(v, { { "chaos", w.mhp * S.wyb / 100 } }) if v.hp <= 0 then smierc(v) end end end
		end)
	end
	if w.tren then -- stwory z dachu treningowego nic nie dają
		w.t = 0 for _ = 1, 10 do kostka(w.x, w.y, g:NextNumber(.3, wys), kol[g:NextInteger(1, #kol)], 6) end dzwiek("pyk", .8) wstrzas = max(wstrzas, 1.5)
		return
	end
	if S.spec.uczta and kot.hp > 0 and kot.hp < kot.mhp then local q = min(kot.mhp - kot.hp, kot.mhp * .1) kot.hp += q kot.puls = 1 liczba("+" .. ceil(q), kot.x, kot.y, 3.4, cGR, 2) end
	w.t = 0
	Sc.potem(w, function()
		if w.typ ~= "kulka" then Qu.zdarzenie(w.typ == "golem" and w.k > 1 and "duzy" or w.typ) end
		if w.bt then Qu.zdarzenie(w.bt.boss and "boss" or "bestia") end
		if not lod then for _ = 1, floor(12 + w.r * 14) do kostka(w.x + g:NextNumber(-.6, .6) * w.r, w.y + g:NextNumber(-.6, .6) * w.r, g:NextNumber(.3, wys), kol[g:NextInteger(1, #kol)], 7, w.k > 1 and g:NextInteger(0, 1) == 1 and .7 or nil) end end
		if w.jalowy then dzwiek("pyk") return end
		-- nagroda: napis od razu, a monety i kryształki same lecą do kotka
		local duzy = w.k > 1 and 5 or 1
		if czas - (kot.ostn or -9) < .8 then kot.pietro = ((kot.pietro or 0) + 1) % 4 else kot.pietro = 0 end
		kot.ostn = czas
		local wn = wys + kot.pietro * 2.1 -- kilka nagród naraz układa się piętrami
		local xp, zl = max(RE[w.typ].exp > 0 and 1 or 0, floor((Ka.exp(w, kot.lvl) or RE[w.typ].exp * duzy) * (w.el and El.EXP[w.el.rz] or 1) + .5)), floor(g:NextInteger(RE[w.typ].zl[1], RE[w.typ].zl[2]) * duzy * (1 + S.zl / 100) * (w.el and El.ZLOTO[w.el.rz] or 1) + .5)
		nagroda("+" .. xp .. " EXP", w.x, w.y, wn + .9, cEXP, w.k > 1 and 3 or 2, 0)
		nagroda("+" .. zl .. " GOLD", w.x, w.y, wn - .1, cGOLD, w.k > 1 and 3 or 2, .14)
		local function sypnij(typ, suma, n)
			for i = 1, n do
				local ile_ = suma // n + (i <= suma % n and 1 or 0)
				table.insert(krople, { typ = typ, ile = ile_, x = w.x, y = w.y, z = 1, vx = g:NextNumber(-4, 4), vy = g:NextNumber(-4, 4), vz = g:NextNumber(6, 10), t = g:NextNumber(-.18, .05) })
			end
		end
		sypnij("exp", xp, math.clamp(xp // 6, 2, 14)) sypnij("zl", zl, math.clamp(zl // 3, 1, 16))
		sypnij("hp", w.k > 1 and 20 or 5, w.k > 1 and 4 or 1) if hoj > 1 then sypnij("mp", w.k > 1 and 32 or 8, w.k > 1 and 4 or 1) end
		wstrzas = max(wstrzas, w.k > 1 and 7 or 2.5)
		if not lod then dzwiek((w.typ == "golem" or w.typ == "gniazdo") and "rozpad" or "pyk", 1, w.k > 1 and .8 or 1) end
		-- łup: słabe stwory rzadko, silne trochę częściej, boss zawsze jedną, a główny dwie rzeczy; ma cieszyć, a nie zasypywać
		if hoj < 1 or w.pan and w.pan.bt and w.pan.bt.stoi and g:NextNumber() < .7 then return end -- małe szlamy nic nie dają, a szczury z gniazda rzadko
		if w.el then for _, it in El.lup(w) or {} do upusc(it, w.x, w.y) end end
		for _ = 1, hoj > 5 and 2 or hoj > 4 and 1 or g:NextNumber() < (hoj > 1 and Rz.SZ.silny or Rz.SZ.slaby) and 1 or 0 do upusc(Rz.los(hoj, S.luck), w.x, w.y) end
		if S.spec.skarb and g:NextNumber() < Rz.SZ.skarb then upusc(Rz.los(hoj, S.luck), w.x, w.y) end
		-- włóczki do ulepszania: im groźniejszy stwór, tym lepsze
		for _, id in Rz.losWlo(hoj, S.luck) do upusc(Rz.nowy(id, 1), w.x, w.y) end
		-- tom umiejętności: rzadko z królika, częściej z golema, na pewno z dużego; im groźniejszy przeciwnik, tym wyższy poziom tomu
		if g:NextNumber() < (hoj > 5 and 1 or hoj > 4 and .5 or hoj > 1 and Rz.SZ.tomS or Rz.SZ.tomL) then upusc(Um.rzecz(Um.los(g, hoj)), w.x, w.y) end
	end)
end
-- ef = efekt, który zostaje na kotku (Efekty.luau), moc = jak groźny
local function boli(ile, dx, dy, sila, kto, ef, moc)
	if kot.niet > 0 or kot.hp <= 0 then return end
	if kto and kto.nikt then kto = nil end
	if g:NextNumber() * 100 < S.unik + Mc.unik() then
		-- unik: odskok w bok, bez obrażeń
		kot.niet = .5 kot.kx -= dy * 9 kot.ky += dx * 9
		K.pchnij(kot.st, "z", 7) K.pchnij(kot.st, "bok", 260)
		table.insert(liczby, { t = "DODGE", x = kot.x, y = kot.y, z = 4.4, c = cGR, k = 2, w = 0 }) dzwiek("zryw", .6, 1.2)
		if S.spec.taniec and kot.hp < kot.mhp then local q = min(kot.mhp - kot.hp, kot.mhp * .08) kot.hp += q kot.puls = 1 liczba("+" .. ceil(q), kot.x, kot.y, 3.2, cGR, 2) end
		return
	end
	if Mc.banka() then return end
	local blok, surowy = kot.blok, ile
	local zyw = kto and kto.zyw
	if zyw then
		local odp = S.res[zyw]
		ile = ile * .5 * (1 - S.red) + ile * .5 * (1 - odp / 100)
	else ile *= 1 - S.red end
	ile *= Mc.obrona()
	if blok and kto then Mc.odbil(kto, surowy, dx, dy) end
	if blok and kto and S.spec.kolce then zran(kto, S.amin, -dx, -dy, 4) end
	if kto and S.kolc > 0 and kto.hp > 0 then ubytek(kto, { { "kolc", S.kolc } }) kto.bl = .1 if kto.hp <= 0 then smierc(kto) end end
	if blok then
		-- tarcza przyjmuje większość ciosu: iskry, brzęk i tylko lekkie odepchnięcie
		ile *= 1 - S.blok / 100 sila *= .35
		local fx, fy = kier(kot.rotp)
		for _ = 1, 9 do kostka(kot.x + fx * .9, kot.y + fy * .9, g:NextNumber(.8, 1.7), ({ PAL.zloto, PAL.papier, PAL.rudy })[g:NextInteger(1, 3)], 5, .26) end
		K.pchnij(kot.st, "tar", -13) K.pchnij(kot.st, "poch", -170)
		stopklatka = max(stopklatka, .05) wstrzas = max(wstrzas, 1.6)
		dzwiek(Po.eq.bron2.d.r == "tarczaz" and "blokz" or "blokd")
		table.insert(liczby, { t = "BLOCK", x = kot.x, y = kot.y, z = 4.4, c = cMP, k = 2, w = 0 })
	else
		kot.bl = .12
		K.pchnij(kot.st, "poch", -420) K.pchnij(kot.st, "sq", -7) K.pchnij(kot.st, "glp", 500)
		for _ = 1, 6 do kostka(kot.x, kot.y, 2.5, ({ PAL.rudy, PAL.czer, PAL.zloto })[g:NextInteger(1, 3)], 5) end
		wstrzas = max(wstrzas, 3.5) dzwiek("boli")
	end
	if not blok then ef = ef or kto and kto.ef if ef then Ef.daj(ef, moc or kto and kto.mo, nil, kto) end if kto and kto.el then El.uderzyl(kto) end end
	ile = max(1, floor(ile + .5))
	kot.niet, kot.mig = .8, .8 kot.spok = 0
	kot.kx += dx * sila kot.ky += dy * sila
	-- najpierw osłona, dopiero reszta schodzi ze zdrowia
	local zos = min(ile, floor(kot.os))
	if zos > 0 then
		kot.os -= zos kot.pulso = 1 ile -= zos
		liczba("-" .. zos, kot.x, kot.y, 4.2, cOS, 2)
		for _ = 1, kot.os < 1 and 16 or 5 do kostka(kot.x, kot.y, g:NextNumber(.6, 2.4), g:NextInteger(0, 1) == 1 and PAL.oslona or PAL.oslonaj, 5, .3) end
		if kot.os < 1 then dzwiek("blokz", .8, 1.25) end
	end
	if S.spec.manat and ile > 0 and kot.mp >= 1 then
		-- tarcza z many: część ciosu schodzi z many
		local q = min(floor(kot.mp), floor(ile * .3 + .5))
		if q > 0 then kot.mp -= q ile -= q kot.pulsm = 1 liczba("-" .. q, kot.x, kot.y, 4.8, cMP, 2) end
	end
	Mc.oberwal()
	if ile >= kot.hp and Mc.zycie() then ile = 0 end
	if ile >= kot.hp and S.spec.feniks and czas > (kot.fen or 0) then
		-- feniks: raz na minutę kotek odradza się w płomieniach i podpala wszystkich obok
		kot.fen = czas + 60 ile = 0 kot.hp = ceil(kot.mhp * .5) kot.niet, kot.puls = 2, 1
		nagroda("REBORN!", kot.x, kot.y, 4.8, cYE, 3, 0) dzwiek("wybuch") wstrzas = max(wstrzas, 7)
		Cz.wybuch(kot.x, kot.y, "ogien", 1.7) table.insert(kregi, { x = kot.x, y = kot.y, ro = 5, t = 0, dl = .4, c = St.KOL.ogien })
		for _, w in wrogowie do local wx, wy = w.x - kot.x, w.y - kot.y local d = max(.1, math.sqrt(wx * wx + wy * wy)) if w.hp > 0 and d - w.r < 5 then zran(w, atak(1.5), wx / d, wy / d, 14, "ogien", { um = true }) end end
	end
	if ile >= kot.hp and g:NextNumber() * 100 < S.cud then
		-- moc chaosu: śmierć przechodzi obok
		ile = max(0, ceil(kot.hp) - 1) kot.niet = 1.6 nagroda("CHEATED DEATH", kot.x, kot.y, 4.6, St.KOL.chaos, 2, 0) dzwiek("wezel")
		for _ = 1, 14 do Cz.pyl(kot.x, kot.y, g:NextNumber(.3, 2.4), "chaos", 5) end
	end
	if ile > 0 then kot.hp = max(0, kot.hp - ile) kot.puls = 1 liczba("-" .. ile, kot.x, kot.y, 3.4, cRE, 2) end
	if kot.hp <= 0 then kot.anim, kot.t, kot.blok, kot.zz = "pada", 0, false, 0 dzwiek("pada") end
end

-- ---------- umiejętności ----------
local ZRYW = { cd = 1.4, mp = 8, t = 0, dl = .44 } -- przewrót pod spacją, dl = ile trwa
-- mikstury: n = pełne ładunki, t = ile sekund odnawia się następny, moc = część życia albo many, widok = płynący poziom w flaszce
local MIK = { hp = { lv = 1, n = 3, maks = 3, cd = 12, t = 0, moc = .4, kl = 1, widok = 1, puls = 0 }, mp = { lv = 1, n = 3, maks = 3, cd = 10, t = 0, moc = .5, kl = 2, widok = 1, puls = 0 } }
local proba = Run:IsStudio() -- ustawienia do prób działają tylko w Studio
local mysz = { x = 0, y = 0, jest = false }
local dotyk = UIS.TouchEnabled and not UIS.MouseEnabled or proba and workspace:GetAttribute("Dotyk") == true
local joy, joyo, joyv = nil, nil, Vector2.zero
-- punkt na planszy pod kursorem, h = wysokość, na której celujemy
local function podMysza(h)
	local px, py = mysz.x / O.sk + O.cx - O.MW / 2, mysz.y / O.sk + O.cy - O.MH / 2 + h * R.KZ
	local a, b = px / R.KX, -py / R.KY
	return (a - b) / 2, (a + b) / 2
end
local function zMyszy() return mysz.jest and not dotyk and not (proba and workspace:GetAttribute("Auto")) end
local function najblizszy(zas)
	local naj, kt = zas, nil
	for _, w in wrogowie do
		local d = math.sqrt((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2) - w.r
		if zyje(w) and d < naj then naj, kt = d, w end
	end
	return kt
end
local function cel()
	-- w stronę myszy; na telefonie w stronę najbliższego przeciwnika
	if zMyszy() then
		local x, y = podMysza(1.1)
		local dx, dy = x - kot.x, y - kot.y
		if dx * dx + dy * dy > .1 then return kat(dx, dy) end
	else
		local w = najblizszy(S.typ == "miecz" and 7 or 11)
		if w then return kat(w.x - kot.x, w.y - kot.y) end
	end
	return kot.rot
end
local function punkt()
	if zMyszy() then return podMysza(0) end
	local w = najblizszy(11)
	if w then return w.x, w.y end
	local dx, dy = kier(kot.rot)
	return kot.x + dx * 4, kot.y + dy * 4
end
local function tnij()
	-- trz = który to cios z serii trzech; młot i włócznia mają zawsze swój własny ruch (S.cios)
	kot.trz = kot.przerwa < .5 and (kot.trz or 0) % 3 + 1 or 1
	kot.nrc = S.cios or kot.trz
	kot.rot = kot.rotp or kot.rot kot.cel = cel()
	-- żywioł na ostrzu (ELEMENT EDGE): każde cięcie zużywa jeden ładunek
	local q = kot.nab
	kot.nabC = q and { el = q.el == "trzy" and ZYW[(4 - q.n) % 3 + 1] or q.el, p = q.p } or nil
	if q then q.n -= 1 if q.n < 1 then kot.nab = nil end end
	kot.anim, kot.t, kot.traf, kot.nast, kot.pchn = "tnie", 0, false, false, false
	local dz = K.CIOSY[kot.nrc].dz
	if dz then dzwiek(table.unpack(dz)) else dzwiek("ciecie" .. kot.nrc) end
end
-- zwykły atak: miecz tnie, łuk strzela, różdżka ciska gwiazdą
local function atakuj()
	if kot.hp <= 0 or kot.blok or kot.sztyw then return end
	if S.typ == "miecz" then
		if kot.anim == "tnie" then if kot.t > .08 then kot.nast = true end return end
		if kot.anim == "stoi" or kot.anim == "idzie" then tnij() end
	elseif kot.anim == "stoi" or kot.anim == "idzie" then Cz.rzuc(S.trz == "dwie" and "_dwie" or S.typ == "luk" and "_luk" or "_roz", cel(), punkt()) end
end
local function zryw()
	if kot.hp <= 0 or kot.sztyw or ZRYW.t > 0 or kot.anim == "zryw" or kot.anim == "czyta" or kot.zz > 0 then return end
	if kot.mp < ZRYW.mp then kot.pulsm = 1 return end
	ZRYW.t = ZRYW.cd * (S.spec.wiatr and .5 or 1) ZRYW.pel = ZRYW.t kot.mp -= ZRYW.mp
	kot.anim, kot.t = "zryw", 0
	if kot.rx and (kot.rx ~= 0 or kot.ry ~= 0) then kot.rot = kat(kot.rx, kot.ry) end
	kot.cel = kot.rot kot.slad = {} kot.niet = max(kot.niet, ZRYW.dl) kot.bylo = {} dzwiek("przewrot")
	for _ = 1, 5 do kostka(kot.x, kot.y, .2, PAL.piasek, 3, .28) end
end
local function pij(n)
	local m, hp = MIK[n], n == "hp"
	if kot.hp <= 0 or czas - (m.ost or -9) < .35 then return end
	if m.n < 1 or (hp and kot.hp >= kot.mhp) or (not hp and kot.mp >= kot.mmp) then
		m.puls = .6 m.ost = czas
		if m.n < 1 then dzwiek("nie") nagroda("EMPTY FLASK", kot.x, kot.y, 3.6, cPAP, 2, 0) end
		return
	end
	m.n -= 1 m.ost = czas m.puls = 1
	local maks = hp and kot.mhp or kot.mmp
	local ile = min(floor(maks * m.moc * (hp and S.spec.mikst and 2 or 1) * Mc.mikstury() + .5), maks - kot[n])
	kot[n] += ile
	if hp then kot.puls = 1 else kot.pulsm = 1 end
	K.pchnij(kot.st, "z", 7) K.pchnij(kot.st, "sq", 6)
	liczba("+" .. math.ceil(ile), kot.x, kot.y, 3.4, hp and cGR or cMP, 2) dzwiek("mikstura", 1, hp and 1 or 1.15)
	local kol = hp and { PAL.czer, PAL.czerj, PAL.papier } or { PAL.nieb, PAL.niebj, PAL.papier }
	for _ = 1, 12 do kostka(kot.x, kot.y, g:NextNumber(.5, 2), kol[g:NextInteger(1, 3)], 3, .28) end
end
local KLU = { "Q", "E", "R", "F", "G" } -- W zajmuje chodzenie; piąte miejsce dokupuje się w Sklepie
local function czaruj(i)
	if kot.hp <= 0 or kot.sztyw or kot.anim == "zryw" or kot.anim == "czyta" or kot.anim == "skill" and kot.sid:sub(1, 1) ~= "_" then return end
	if i > S.sloty then return end
	local id = Um.wSlocie(i)
	if not id then
		if czas - (kot.pusty or -9) > 1.2 then kot.pusty = czas dzwiek("nie") nagroda("EMPTY SLOT", kot.x, kot.y, 3.6, cPAP, 2, 0) end
		return
	end
	if (kot.cd[id] or 0) > 0 then return end
	local mp, gratis, krwia = Um.koszt(id), Mc.gratis(), S.moc.pomysl -- unikaty: co czwarta umiejętność za darmo, czapka THE BAD IDEA płaci zdrowiem
	if gratis then mp = 0 end
	if krwia and kot.hp <= mp + 1 then kot.puls = 1 if czas - (kot.pusty or -9) > .8 then kot.pusty = czas dzwiek("nie") nagroda("TOO HURT TO CAST", kot.x, kot.y, 3.6, cRE, 2, 0) end return end
	if not krwia and kot.mp < mp then kot.pulsm = 1 if czas - (kot.pusty or -9) > .8 then kot.pusty = czas dzwiek("nie") nagroda("NO MANA", kot.x, kot.y, 3.6, cMP, 2, 0) end return end
	kot.blok = false
	if S.spec.nadmiar and kot.mp >= kot.mmp * .95 then kot.nadT = czas + 1.5 table.insert(kregi, { x = kot.x, y = kot.y, ro = 1.4, t = 0, dl = .3, c = cMP }) end
	if S.spec.echo and g:NextNumber() < .25 then
		-- echo: umiejętność za darmo i od razu gotowa do powtórki
		kot.cd[id] = .3 nagroda("ECHO!", kot.x, kot.y, 4.4, cEXP, 2, 0) dzwiek("wezel", .6)
		table.insert(kregi, { x = kot.x, y = kot.y, ro = 1.6, t = 0, dl = .3, c = cEXP })
	else
		if krwia then kot.hp -= mp if mp > 0 then kot.puls = 1 liczba("-" .. floor(mp + .5), kot.x, kot.y, 3.4, cRE, 1) end else kot.mp -= mp end
		kot.cd[id] = Um.cd(id)
	end
	Cz.przed(id, mp) Mc.czar(id, gratis)
	local x, y = punkt()
	Lu.stoj()
	Cz.rzuc(id, cel(), x, y)
end
-- ---------- czytanie tomu ----------
-- okno z wyborem prowadzi Ksiegi.luau; tutaj kotek łapie księgę, trzyma ją nad głową, otwiera, czyta i na końcu się cieszy
local JAKT = { PAL.papier, PAL.niebj, PAL.rzad3, PAL.zloto } -- barwa iskier według puli tomu
local function czytaj(co, a, b, lv)
	local q = kot.czyt
	if co == "start" then
		if kot.hp <= 0 or kot.anim == "zryw" or kot.anim == "skill" or kot.anim == "czyta" or kot.zz > 0 then return false end
		kot.anim, kot.t, kot.blok, kot.czyt = "czyta", 0, false, { lv = a, t = 0, strona = b or 0 }
		Lu.stoj()
		return true
	elseif not q then return false
	elseif co == "lap" then
		-- księga wpada w łapy
		q.ks = q.t
		local p = Um.pula(q.lv)
		dzwiek("wez") if p > 2 then dzwiek("lup" .. p, .7) end
		K.pchnij(kot.st, "sq", -6) K.pchnij(kot.st, "z", 5)
		table.insert(kregi, { x = kot.x, y = kot.y, ro = 1.2 + p * .5, t = 0, dl = .4, c = O.c(JAKT[p]), ros = true })
		for i = 1, 4 + 4 * p do kostka(kot.x + sin(i * 2.4) * .8, kot.y + cos(i * 2.4) * .8, 2.6, i % 3 == 0 and PAL.papier or JAKT[p], 4.5 + p * .7, .18) end
	elseif co == "stop" then q.zam = q.t
	elseif co == "umie" then
		-- a = umiejętność, b = nowa albo ulepsz
		q.zam = q.t + .1
		local u = Um.L[a]
		local z = Um.ZYW[u.el]
		local kol = z and z.c or PAL.zloto
		local cel_ = u.el == "trzy" and "trzy" or u.el or "swiatlo"
		K.pchnij(kot.st, "z", 9) K.pchnij(kot.st, "sq", 7)
		dzwiek("poziom", .8, b == "nowa" and 1.12 or 1.25) wstrzas = max(wstrzas, 3)
		for i = 0, 2 do table.insert(kregi, { x = kot.x, y = kot.y, ro = 2.8 - i * .6, t = -i * .08, dl = .5, c = i == 1 and cPAP or O.c(kol), ros = true }) end
		for i = 1, 30 do Cz.pyl(kot.x, kot.y, 1 + i * .08, cel_, 5.5) end
		nagroda(b == "nowa" and "NEW SKILL!" or "UPGRADED!", kot.x, kot.y, 5.95, cYE, 3, 0)
		nagroda(`{u.n}  LV {lv}`, kot.x, kot.y, 4.4, O.c(z and z.j or PAL.papier), 2, .12)
		if u.pas then nagroda("ALWAYS ON", kot.x, kot.y, 3.6, cGR, 2, .24) end
	end
	return true
end
local function czytanie(dt)
	local q = kot.czyt
	q.t += dt
	kot.niet = max(kot.niet, 1.2) -- póki czyta, przeciwnicy dają mu spokój
	kot.cel = 45 + 17 * q.strona
	if q.zam and q.t - q.zam > .4 then kot.anim, kot.t, kot.czyt = "stoi", 0, nil K.pchnij(kot.st, "sq", 4) return end
	local e = q.ks and q.t - q.ks or 0
	local function gl(x) x = math.clamp(x, 0, 1) return x * x * (3 - 2 * x) end
	local z = q.zam and gl((q.t - q.zam) / .25) or 0
	q.poza = { d = q.ks and Um.OKL[q.lv] or nil, g = 1 - gl((e - .5) / .4), o = gl((e - .8) / .4) * (1 - z), s = min(1, .5 + e * 4) + (e < .25 and sin(e * 4 * pi) * .18 or 0) }
	q.sila = q.ks and min(1, e / .6) * (1 - z) or 0
	if e > .8 and not q.otw then q.otw = true dzwiek("ksiega", .8, 1 + Um.pula(q.lv) * .05) for _ = 1, 10 do kostka(kot.x, kot.y, 1.6, JAKT[Um.pula(q.lv)], 4, .18) end end
	-- co chwilę przewraca kartkę
	local k = e > 1.5 and not q.zam and (e - 1.5) % 1.3 or 9
	if k < .4 then
		q.poza.k = k / .4
		if not q.kar then q.kar = true dzwiek("kartka", .8) end
	else q.kar = false end
	if q.sila > .5 and g:NextNumber() < dt * (2 + q.lv) then kostka(kot.x + g:NextNumber(-.6, .6), kot.y + g:NextNumber(-.6, .6), 1.4, JAKT[Um.pula(q.lv)], 1.2, .14) end
end
Cz.start({ rzucil = Ra.czar, kot = kot, wrogowie = wrogowie, zran = zran, pudlo = pudlo, kostka = kostka, dzwiek = dzwiek, zajete = zajete, wysokie = wysokie, wolne = function(x, y) return Ka.wewnatrz(wolne(x, y)) end, kat = kat, kier = kier, cel = cel,
	napis = function(t, c) nagroda(t, kot.x, kot.y, 4.4, c, 2, 0) end,
	krag = function(x, y, ro, dl, c, ros) table.insert(kregi, { x = x, y = y, ro = ro, t = 0, dl = dl, c = c, ros = ros }) end, wstrzas = function(v) wstrzas = max(wstrzas, v) end })
Lu.start({ kot = kot, zajete = zajete, rusz = rusz, kostka = kostka, dzwiek = dzwiek, nagroda = nagroda, czas = function() return czas end, dotyk = dotyk, cel = Pa.cel, wpadlo = Pa.wpadlo,
	krag = function(x, y, ro, dl, c, ros) table.insert(kregi, { x = x, y = y, ro = ro, t = 0, dl = dl, c = c, ros = ros }) end, wstrzas = function(v) wstrzas = max(wstrzas, v) end })
St.start({ zglos = Ra.stan, wrogowie = wrogowie, ubytek = ubytek, smierc = smierc, kostka = kostka, dzwiek = dzwiek, napis = function(t, w, c, k) table.insert(liczby, { t = t, x = w.x, y = w.y, z = (w.typ == "golem" and 3 * w.k or w.bt and w.bt.wys * .6 or 1) , c = c, k = k, w = 0, dl = 1.1, st = true }) end,
	krag = function(x, y, ro, dl, c) table.insert(kregi, { x = x, y = y, ro = ro, t = 0, dl = dl, c = c }) end, wstrzas = function(v) wstrzas = max(wstrzas, v) end, stop = function(v) stopklatka = max(stopklatka, v) end })
local function krag_(x, y, ro, dl, c) table.insert(kregi, { x = x, y = y, ro = ro, t = 0, dl = dl, c = c }) end
local function mocniej(v) wstrzas = max(wstrzas, v) end
local function zabierz(n) n = min(n, kot.zl) kot.zl -= n if n > 0 then nagroda(`-{n} GOLD`, kot.x, kot.y, 3, O.c(PAL.czerj), 2, 0) dzwiek("kasa", .6, .8) end return n end
Be.start({ kot = Ra.KOT, wrogowie = wrogowie, boli = Ra.boli, kostka = kostka, dzwiek = Ra.dzwiek, krag = Ra.krag, wstrzas = Ra.wstrzas, gosc = Ra.gosc, znikl = Ra.znikl, moc = Ra.moc, tu = Ra.tu, rusz = rusz, zajete = zajete, wysokie = wysokie, wolne = wolne, nowy = bestia, kat = kat, kier = kier, smierc = smierc, czas = function() return czas end,
	zabierz = Ra.zabierz, napis = function(t, x, y, k) table.insert(liczby, { t = t, x = x, y = y, z = 1.6, c = O.c(k), k = 1, w = 0, dl = 1.1, st = true }) end })
-- ---------- przejście do innego miejsca ----------
-- kraina, do której kotek pewnie zaraz ruszy, dojeżdża z serwera, kiedy gra jest już spokojna
local function naZapas()
	local n = O.gdzie
	task.delay(6, function()
		local p = Ka.POZ[n]
		local d = n == "zaulek" and Ka.cel() or p and p.dalej
		if O.gdzie == n and d then O.jest(d) end
	end)
end
local byli = {} -- co zostało w miejscach, w których kotka teraz nie ma: { wrogowie, przyjaciele, łup }
local function przenies(n)
	Ra.wyjdz()
	Lu.dokoncz()
	-- nagrody, które jeszcze lecą, trafiają do kotka od razu
	for _, k in krople do if k.typ == "zl" then kot.zl += k.ile elseif k.typ == "exp" then kot.exp += k.ile end end
	while kot.exp >= potrzeba() do awans() end
	local l = { wrogowie, przyj, Lu.lista }
	local s = {}
	for i, q in l do s[i] = table.clone(q) table.clear(q) end
	byli[O.gdzie] = s
	for _, q in { krople, kostki, liczby, kregi } do table.clear(q) end
	Mc.czysc() Cz.czysc() St.sprzataj() Ce.ukryj() Be.czysc() Ef.czysc()
	require(script.Odnowa).wyszedl(O.gdzie) -- pod nieobecność kotka rusza zegar odnowy
	if Ka.wez(n) then byli[n] = nil end -- kraina zaczyna się od nowa
	Mi.wczytaj(n)
	O.miejsce(n)
	s = byli[n]
	if s then
		for i, q in l do for j, w in s[i] do q[j] = w end end
		-- przeciwnicy zdążyli wrócić do siebie i odpocząć
		for _, w in wrogowie do if w.hp > 0 then local h = Pt.wraca and w.bt and not w.bt.boss and w.hp St.czysc(w) ozyw(w) w.hp = h or w.hp w.t, w.pasek, w.peln = 1, 0, nil if w.bt and w.bt.boss then w.czeka, w.ukr = true, true end if w.typ == "kulka" then w.px, w.py, w.vz, w.sq = w.x, w.y, 0, 0 end end end
	elseif n == "proba" then zaludnij() end
	Ka.wejdz(n)
	do local p = Ka.POZ[Sf.rodzic(n)] Kl.wejdz(n, kolejka, Be, p and p.las) end
	naStart()
	Sa.wejdz(n)
	Ra.wejdz(n)
	naZapas()
	kot.kx, kot.ky, kot.vx, kot.vy, kot.zz, kot.niet, kot.camx, kot.camy, kot.slad, kot.blok, kot.cien = 0, 0, 0, 0, 0, max(kot.niet, 2), nil, nil, {}, false, nil
	if kot.hp > 0 then kot.anim, kot.t = "stoi", 0 end
	kot.rot, kot.cel, kot.rotp = 45, 45, 45
	Pt.wszedl(n)
end
if O.gdzie == "proba" then zaludnij() end
require(script.Glosy).start({ kot = kot, wrogowie = wrogowie, dzwiek = dzwiek })
Ef.start({ kot = kot, kostka = kostka, dzwiek = dzwiek, krag = krag_, wrogowie = wrogowie, zran = zran, atak = atak, rusz = rusz, kier = kier, sus = function() K.pchnij(kot.st, "sq", -7) K.pchnij(kot.st, "glp", 500) end, napis = function(t, k) nagroda(t, kot.x, kot.y, 4.6, O.c(k), 2, 0) end,
	odp = function(z) return S.res[z] or 0 end, red = function() return S.red end,
	-- obrażenia od efektów (już po odpornościach): bez odrzutu i bez chwili nietykalności; nigdy nie zabijają
	rani = function(ile, k) ile = min(ile, ceil(kot.hp) - 1) if ile > 0 and kot.niet < 1.5 then kot.hp -= ile kot.spok = 0 liczba("-" .. ile, kot.x, kot.y, 3, O.c(k), 1) end end })
local function daj(zl, xp) kot.zl += zl kot.exp += xp kot.pulsz, kot.pulse = 1, 1 while kot.exp >= potrzeba() do awans() end end
El.start({ kot = kot, wrogowie = wrogowie, kostka = kostka, dzwiek = Ra.dzwiek, wstrzas = Ra.wstrzas, krag = krag_, luck = function() return S.luck end, czas = function() return czas end, gosc = Ra.gosc, slij = Ra.slij, bestie = Be,
	napis = function(t, x, y, z, k) table.insert(liczby, { t = t, x = x, y = y, z = z, c = k, k = 2, w = 0, dl = 1 }) end })
Sc.start({ kot = kot, dzwiek = dzwiek, kostka = kostka, krag = krag_, wstrzas = mocniej, kat = kat, poc = function() return Be.poc end })
Ka.start({ prosto = naWprost, zajete = zajete, wolne = wolne, uspokoj = uspokoj, gosc = Ra.gosc, budzi = Ra.wejscie, popros = Ra.popros, slij = Ra.slij, inni = Ra.inni, zamknij = function() Pa.zamknijWszystko() Lu.stoj() end, zdarzenie = Ko.zdarzenie, zejdz = Mi.wlaz, monety = function(x, y, ile) for _ = 1, ile do table.insert(krople, { typ = "zl", ile = 1, x = x, y = y, z = 1, vx = g:NextNumber(-3, 3), vy = g:NextNumber(-3, 3), vz = g:NextNumber(6, 9), t = g:NextNumber(-.1, .05) }) end end,
	 kot = kot, wrogowie = wrogowie, nowy = bestia, ozyw = ozyw, dzwiek = dzwiek, kostka = kostka, krag = krag_, wstrzas = mocniej, daj = daj, podroz = Mi.podroz, luck = function() return S.luck end, czas = function() return czas end,
	napis = function(t, k) nagroda(t, kot.x, kot.y, 4.4, k, 2, 0) end })
do
	local q = { kot = kot, wrogowie = wrogowie, nowy = bestia, dzwiek = dzwiek, kostka = kostka, krag = krag_, wstrzas = mocniej, daj = daj, upusc = upusc, wolne = wolne, zajete = zajete, prosto = naWprost, kat = kat, przenies = przenies, luck = function() return S.luck end, czas = function() return czas end, dotyk = dotyk,
		napis = function(t, k) nagroda(t, kot.x, kot.y, 4.4, k, 2, 0) end, gosc = Ra.gosc, slij = Ra.slij, inni = Ra.inni, znikl = Ra.znikl, ile = function() return Ra.ile end, zamknij = function() Pa.zamknijWszystko() Lu.stoj() end,
		monety = function(x, y, ile) local n = min(ile, 24) for i = 1, n do table.insert(krople, { typ = "zl", ile = ile // n + (i <= ile % n and 1 or 0), x = x, y = y, z = 1, vx = g:NextNumber(-4, 4), vy = g:NextNumber(-4, 4), vz = g:NextNumber(6, 10), t = g:NextNumber(-.1, .05) }) end end }
	q.okno = function() Lu.stoj() Pa.otworz("teren") end
	Sk.start(q) Pt.start(q) require(script.Drapaki).start(q) require(script.Odnowa).start(q)
	q.kragR = function(x, y, ro, dl, c, ros) table.insert(kregi, { x = x, y = y, ro = ro, t = 0, dl = dl, c = c, ros = ros }) end
	Mc.start({ kot = kot, wrogowie = wrogowie, zran = zran, ubytek = ubytek, atak = atak, kostka = kostka, dzwiek = dzwiek, krag = q.kragR, wstrzas = mocniej, liczba = liczba, monety = q.monety, czas = q.czas, napis = function(t, k) nagroda(t, kot.x, kot.y, 4.6, k, 2, 0) end })
	Oc.gra({ kot = kot, st = function() return Ka.st end, baner = Ka.baner, luck = q.luck, napis = q.napis, nagroda = nagroda, dzwiek = dzwiek, upusc = upusc, dotyk = dotyk, pozniej = St.pozniej, otworz = function() Lu.stoj() Pa.otworz("osci") end, oltarz = function(x, y, r) return Sk.przyOltarzu ~= nil and Sk.przyOltarzu(x, y, r) end })
	Sk.osci, Ka.lupBossa = Oc, Oc.boss
end
Sa.start({ krok = Ko.zdarzenie, kot = kot, wrogowie = wrogowie, nowy = bestia, dzwiek = dzwiek, kostka = kostka, krag = krag_, upusc = upusc, daj = daj, podroz = Mi.podroz, potrzeba = potrzeba, czas = function() return czas end, dotyk = dotyk,
	ciosy = function() return S.tempo * Rz.CIOSY[S.typ] end, napis = function(t, k) nagroda(t, kot.x, kot.y, 4.4, k, 2, 0) end,
	kulka = function(x, y)
		table.insert(wrogowie, { typ = "kulka", k = .62, x = x, y = y, dx = x, dy = y, hp = RE.kulka.hp, mhp = RE.kulka.hp, r = RE.kulka.r, rot = 45, stan = "stoi", t = 0, bl = 0, kx = 0, ky = 0, z = 0, pasek = 0, faza = 0, px = x, py = y, toc = .3, vz = 0, sq = 0 })
	end })
Ko.start({ kot = kot, mik = MIK })
if not (Run:IsStudio() and workspace:GetAttribute("Miejsce")) then Ty.wlacz({ dzwiek = dzwiek, nowy = function() return not Ka.st.sam and kot.lvl < 2 end, start = function(co) if co == "ust" then Pa.otworz("ust") else Sa.poczatek() end end }) end
if Ko.dane then Ko.zastosuj(Ko.dane, { kot = kot, mik = MIK }) end
Ra.start({ ja = ja and ja.UserId or 1, jest = function() return kot.x ~= nil end, kot = kot, wrogowie = wrogowie, nowy = bestia, ozyw = ozyw, uspokoj = uspokoj, smierc = smierc, przemien = przemien, trwaPrzemiana = trwaPrzemiana, boli = boli, zabierz = zabierz, kostka = kostka, dzwiek = dzwiek, krag = krag_, wstrzas = mocniej,
	kragR = function(x, y, ro, dl, c, ros) table.insert(kregi, { x = x, y = y, ro = ro, t = 0, dl = dl, c = c, ros = ros }) end, zajete = zajete, wysokie = wysokie, wolne = wolne, kat = kat, kier = kier, czas = function() return czas end,
	napis = function(t, k) nagroda(t, kot.x, kot.y, 5.2, k, 2, 0) end })
-- tryb próbny dla ekipy studia: wszystkie krainy, poziom jak po mieście i dobry sprzęt; od tej chwili do wyjścia z gry nic się nie zapisuje, więc zwykły postęp zostaje bez zmian
local function trybProbny()
	Ko.zapis = false
	local s = Ka.st
	Sa.nr, s.sam, s.lek, s.wszedl, s.naj, s.zlo, s.muz, s.krol, s.brutus, s.magnus, s.trex, s.las = nil, true, 2, true, 3, 3, 3, max(s.krol, 1), max(s.brutus or 0, 1), max(s.magnus or 0, 1), max(s.trex or 0, 1), (#Sf.L - 1) * 5
	for _, n in require(script.Las).N do s.mini[n] = s.mini[n] or Ka.POZ[n].poz < 3 or nil end
	s.komiks = {} for i, id in { "las", "pustynia", "brama", "ruiny", "pieklo" } do if Sf.L[i + 1] then s.komiks[id] = true end end Sa.proba = true -- w próbie wszystkie komiksy są do czytania w oknie QUESTS, zakładka STORY
	do -- dwie trzecie kotów już mieszka w bazach i ma swoje roboty, reszta czeka na mapach
		local Zl = require(script.Zlecenia)
		for i, n in Zl.KOLEJ do if i % 3 ~= 0 then s.zad[n] = "koniec" end end
		s.dar = s.dar or 0 for i, q in Zl.DARY do if q[1] <= Zl.ilu() then s.dar = max(s.dar, i) end end
	end
	while kot.lvl < Ka.CEL[1] do kot.exp = max(kot.exp, potrzeba()) awans() end
	kot.zl += 20000
	for _, id in { S.typ == "luk" and "luk" or S.typ == "rozdzka" and "rozdzka" or "miecz", "helms", "zbrojas", "spodnies", "reces", "butys", "amus", "piere", "pierr" } do
		local it = Rz.nowy(Rz.odmiana(id), 3)
		if Po.dodaj(it) then for i, q in Po.plecak do if q == it then Po.zaloz(i) break end end end
	end
	komplet() -- każda broń, tarcza, kołczan i talizman do wypróbowania
	for _, lv in { 5, 7, 9, 10 } do Um.znajdz(lv) end
	kot.hp, kot.mp = kot.mhp, kot.mmp
	Ka.wersja += 1 Po.wersja += 1
	Pa.zamknijWszystko()
	Ka.baner("ALL LANDS ARE OPEN", "test mode: nothing is saved", O.c(PAL.zloto))
end
-- skróty ekipy studia w ustawieniach: tryb próbny i od razu skok do bazy albo krainy lasu. Kotek dostaje poziom tej krainy, a jeśli gracz sam nic nie wybrał, także wydane drzewko i cztery umiejętności do broni w łapie
local LAS_LV = {}
for n, p in Ka.POZ do if p.las then LAS_LV[n] = p.lv end end
for z = 2, #Sf.L do LAS_LV[Sf.L[z].baza] = Ka.POZ[Sf.poziomy(Sf.L[z].kraje[1])[1]].lv end
local LAS_UM = { miecz = { "wir", "fala", "skok", "szarza" }, luk = { "wachlarz", "lodowa", "deszcz", "gromstrz" }, rozdzka = { "kula", "nova", "lancuch", "meteor" } }
local gotowiec = nil -- true = drzewko układa gra
-- przed = co zrobić w ciemności, tuż po przeniesieniu
local function skokProbny(n, przed)
	if Mi.zajety() then return false end
	if not Us.wTescie then trybProbny() end
	while kot.lvl < (LAS_LV[n] or 0) do kot.exp = max(kot.exp, potrzeba()) awans() end
	local b = Um.bron() or "miecz"
	if gotowiec == nil then gotowiec = Po.klasa == nil end
	if gotowiec then
		if not Po.klasa then for i, e in Po.WEZ do if e.kl and e.br == b then Po.kupuj(i) break end end end
		local wyd = 0 for i in Po.kup do if not Po.WEZ[i].kl then wyd += 1 end end
		Po.punkty = max(0, kot.lvl - wyd)
		for _ = 1, 200 do local i = Po.polec() if not i or not Po.kupuj(i) then break end end
		Po.licz() Po.wersjaD += 1
	end
	if not next(Um.sloty[b]) then for _, id in LAS_UM[b] do Um.zna[id] = max(Um.zna[id] or 0, 8) Um.wersja += 1 Um.wloz(id) end end
	kot.hp, kot.mp, kot.os = kot.mhp, kot.mmp, S.mos
	for _, m in MIK do m.n = m.maks end
	return Mi.przejdz(n, przed)
end
Us.tester = Ko.tester
Us.gra({ test = trybProbny, skok = skokProbny,
	-- skok pod salę bossa: kraina zaczyna się od nowa, boss jest niepokonany i czeka, więc widać też jego wejście
	bossy = (function()
		local l, nn = {}, { "kanal1", "kanal2", "kanal3", "zlom1", "zlom2", "zlom3", "muzeum1", "muzeum2", "muzeum3", table.unpack(require(script.Las).N) }
		for _, n in nn do local p = Ka.POZ[n] if p and p.mini then table.insert(l, { n, Be.T[p.mini].n, Sf.strefa(n) }) end end
		return l
	end)(),
	boss = function(n)
		if Mi.zajety() then return false end
		Ka.znowu(n) require(script.Wyprawa).odnow(n, g:NextInteger(1, 2 ^ 31 - 2))
		return skokProbny(n, function() local x, y = Ka.podSala(n) if x then kot.x, kot.y = wolne(x, y) kot.niet = 2 end end)
	end,
	lasy = (function()
		local l = {}
		for z = 2, #Sf.L do
			table.insert(l, { Sf.L[z].baza, Sf.DOM[z], z })
			for _, k in Sf.L[z].kraje do for i, n in Sf.poziomy(k) do table.insert(l, { n, `{(k:match("%d"))}-{i} {Ka.POZ[n].n}`, z }) end end
		end
		return l
	end)(), razem = Ra.ustaw, glosnosc = Mi.glosnosc, wczytaj = function() return Ka.st.ust end, zapisz = function(q) Ka.st.ust = q Ka.wersja += 1 end })
Mi.utwor, Ka.okna = Ka.utwor, Pa.cokolwiek
do local Wy = require(script.Wyprawa) Ka.wez, Ka.wyprawa, Mi.mozna = Wy.wez, Wy.krok, Wy.mozna end
Ka.wejdz(O.gdzie)
Kl.wejdz(O.gdzie, kolejka, Be, Ka.POZ[O.gdzie] and Ka.POZ[O.gdzie].las)
if Ka.jest() then naStart() end
Sa.wejdz(O.gdzie)
Ra.wejdz(O.gdzie)
naZapas()
Mi.start({ kot = kot, dzwiek = dzwiek, kat = kat, przenies = przenies, kostka = kostka, krag = krag_, wstrzas = mocniej })
local chceBlok, trzyma, dotP = false, false, nil
Pa.start({ gorny = function() return Gui.TopbarInset end, sprzedano = function() Ka.st.sprz = true Ka.wersja += 1 Ko.zdarzenie(nil, "sprzedaz") end, kot = kot, dzwiek = dzwiek, dotyk = dotyk, potrzeba = potrzeba, mik = MIK, pij = pij, czytaj = czytaj, podroz = function(n) if not Sa.trzyma() then Mi.podroz(n) end end, daj = daj, napis = function(t, k) nagroda(t, kot.x, kot.y, 4.4, k, 2, 0) end, upusc = function(it)
	-- wyrzucona rzecz leci w stronę myszy
	local x, y = podMysza(0)
	local jest = zMyszy()
	upusc(it, kot.x, kot.y, true, jest and x - kot.x or nil, jest and y - kot.y or nil)
end })
Dz.start({ gorny = function() return Gui.TopbarInset end, dzwiek = dzwiek, dotyk = dotyk, ciosy = function() return S.tempo * Rz.CIOSY[S.typ] end }, Pa.H)
Pa.zadania(kolejka)
-- punkt dotyku lub kliknięcia w pikselach obrazu
local function gdzie(e) local q = Gui:GetGuiInset() return (e.Position.X + q.X) / O.sk, (e.Position.Y + q.Y) / O.sk end
local przyc = {}
for _, n in { "atak", 1, 2, 3, 4, 5, "zryw", "hp", "mp", "tar" } do
	local b = Instance.new("TextButton")
	b.BackgroundTransparency = 1 b.Text = "" b.AutoButtonColor = false b.ZIndex = 5 b.Name = "Przycisk_" .. n b.Parent = O.gui
	b.InputBegan:Connect(function(e)
		if e.UserInputType ~= Enum.UserInputType.MouseButton1 and e.UserInputType ~= Enum.UserInputType.Touch then return end
		local x, y = gdzie(e)
		if Mi.zajety() then Mi.pomin() return end
		if Dz.wcisk(x, y) or Sa.wcisk(x, y) then return end
		if Pa.wcisk(x, y) then dotP = e
		elseif n == "tar" then chceBlok = true elseif n == "atak" then trzyma = true atakuj() elseif n == "zryw" then zryw() elseif MIK[n] then pij(n) else czaruj(n) end
	end)
	b.InputEnded:Connect(function(e)
		if e.UserInputType ~= Enum.UserInputType.MouseButton1 and e.UserInputType ~= Enum.UserInputType.Touch then return end
		if n == "tar" then chceBlok = false elseif n == "atak" then trzyma = false end
	end)
	przyc[n] = b
end
local KLAW = { [Enum.KeyCode.Tab] = "ekw", [Enum.KeyCode.C] = "postac", [Enum.KeyCode.K] = "drzewo", [Enum.KeyCode.B] = "um", [Enum.KeyCode.O] = "ust", [Enum.KeyCode.M] = "teren", [Enum.KeyCode.J] = "quest" }
local KLAU = { [Enum.KeyCode.Q] = 1, [Enum.KeyCode.E] = 2, [Enum.KeyCode.R] = 3, [Enum.KeyCode.F] = 4, [Enum.KeyCode.G] = 5 }
UIS.InputBegan:Connect(function(e, gui)
	if gui then return end
	if Ty.jest() then
		if e.UserInputType == Enum.UserInputType.MouseButton1 or e.UserInputType == Enum.UserInputType.Touch then Ty.wcisk(gdzie(e)) elseif e.KeyCode == Enum.KeyCode.Return or e.KeyCode == Enum.KeyCode.Space then Ty.klawisz() end
		return
	end
	if Mi.zajety() then if e.UserInputType == Enum.UserInputType.MouseButton1 or e.UserInputType == Enum.UserInputType.Touch or e.KeyCode == Enum.KeyCode.Space then Mi.pomin() end return end
	local k, typ = e.KeyCode, e.UserInputType
	-- otwarta rozmowa ze starym kotem bierze wszystkie kliknięcia i klawisze
	if typ == Enum.UserInputType.MouseButton1 or typ == Enum.UserInputType.Touch then
		local x, y = gdzie(e)
		if Dz.wcisk(x, y) or Sa.wcisk(x, y) then return end
	elseif Dz.otwarte() then
		if k == Enum.KeyCode.Space or k == Enum.KeyCode.E or k == Enum.KeyCode.Return then Dz.dalej() end
		return
	end
	-- miejsce kliknięcia bierzemy z samego zdarzenia: przy przycięciu gry pozycja z ostatniej klatki bywa nieaktualna
	if typ == Enum.UserInputType.MouseButton1 then
		local x, y = gdzie(e)
		local l = not Pa.nad(x, y) and not Pa.zajety() and Lu.pod(x, y, 1)
		if Pa.wcisk(x, y) then dotP = e elseif l and kot.hp > 0 and kot.anim ~= "czyta" then Lu.idz(l)
		elseif kot.hp > 0 and not Pa.zajety() and Mi.wcisk(x, y, 1) then trzyma = false
		else trzyma = true Lu.stoj() end
	elseif typ == Enum.UserInputType.MouseButton2 then
		local x, y = gdzie(e)
		if Pa.wcisk(x, y, true) then return end
		if S.tarcza then chceBlok = true end
	elseif typ == Enum.UserInputType.Touch then
		local x, y = gdzie(e)
		local l = not Pa.nad(x, y) and not Pa.zajety() and Lu.pod(x, y, 7)
		if Pa.wcisk(x, y) then dotP = e
		elseif l and kot.hp > 0 and kot.anim ~= "czyta" then Lu.idz(l)
		elseif kot.hp > 0 and not Pa.zajety() and Mi.wcisk(x, y, 6) then
		elseif x < O.FW * .5 and not joy then joy, joyo, joyv = e, Vector2.new(x, y) * O.sk, Vector2.zero end
	elseif KLAW[k] then Pa.przelacz(KLAW[k])
	elseif KLAU[k] then czaruj(KLAU[k])
	elseif k == Enum.KeyCode.T then Pt.uzyj()
	elseif k == Enum.KeyCode.Space then zryw() elseif k == Enum.KeyCode.One then pij("hp") elseif k == Enum.KeyCode.Two then pij("mp") end
end)
local palec = nil
UIS.InputChanged:Connect(function(e)
	if e.UserInputType == Enum.UserInputType.MouseMovement then mysz.jest = true
	elseif e.UserInputType == Enum.UserInputType.MouseWheel then local x, y = gdzie(e) Pa.kolko(x, y, e.Position.Z > 0 and -1 or 1)
	elseif e == joy then
		local x, y = gdzie(e)
		local d = (Vector2.new(x, y) * O.sk - joyo) / 46
		joyv = d.Magnitude > 1 and d.Unit or d
	elseif e == dotP then palec = { gdzie(e) } end
	if proba and dotyk and dotP and e.UserInputType == Enum.UserInputType.MouseMovement then palec = { gdzie(e) } end -- mysz udaje palec w próbie
end)
UIS.WindowFocusReleased:Connect(function() chceBlok, trzyma = false, false end) -- puszczenie przycisku poza oknem gry nie dociera
UIS.InputEnded:Connect(function(e)
	if e.UserInputType == Enum.UserInputType.MouseButton1 then trzyma = false Pa.pusc(gdzie(e)) dotP, palec = nil, nil
	elseif e.UserInputType == Enum.UserInputType.MouseButton2 then chceBlok = false
	elseif e == dotP then Pa.pusc(gdzie(e)) dotP, palec = nil, nil end
	if e == joy then joy, joyv = nil, Vector2.zero end
end)

-- ---------- ruch przeciwników ----------
local function skacz(o, dt, cx, cy, gon)
	o.t -= dt
	o.lad = (o.lad or 9) + dt
	if o.stan == "stoi" then
		o.z = 0
		if o.t <= 0 then
			local dx, dy = cx - o.x, cy - o.y
			if not gon then local a = g:NextNumber(0, 2 * pi) dx, dy = dx + cos(a) * 3, dy + sin(a) * 3 end
			local d = math.sqrt(dx * dx + dy * dy)
			if d > .3 then
				o.vx, o.vy = dx / d, dy / d
				o.dl = min(gon and 3.2 or 1.6, max(d - (gon and .4 or 0), .6)) o.rot = kat(dx, dy) o.stan, o.t = "skok", .42
			else o.t = .5 end
		end
	else
		local f = 1 - o.t / .42
		rusz(o, o.vx * o.dl * dt / .42, o.vy * o.dl * dt / .42)
		o.z = max(0, sin(f * pi)) * (gon and 1.5 or 1)
		if o.t <= 0 then o.z = 0 o.stan = "stoi" o.lad = 0 o.t = gon and g:NextNumber(.25, .55) or g:NextNumber(.9, 2.6) return true end
	end
	return false
end
local function klatkaSkoku(o)
	if o.stan == "stoi" then
		if (o.lad or 9) < .17 then return 16 + min(2, floor(o.lad / .057)) end
		if o.t < .13 then return o.t < .065 and 20 or 19 end
		return floor(czas * 5 + (o.dx or 0)) % 4
	end
	return 4 + math.clamp(floor((1 - o.t / .42) * 12), 0, 11)
end
-- kulka odtacza się po ciosie i wraca jak na gumce
local function toczKulke(w, dt)
	w.kx += ((w.dx - w.x) * 16 - w.kx * 3.4) * dt w.ky += ((w.dy - w.y) * 16 - w.ky * 3.4) * dt
	rusz(w, w.kx * dt, w.ky * dt)
	local vx, vy = w.x - w.px, w.y - w.py
	w.px, w.py = w.x, w.y
	local d = math.sqrt(vx * vx + vy * vy)
	if d > .002 then
		local r = kat(vx, vy)
		if abs((r - w.rot + 180) % 360 - 180) > 90 then r += 180 d = -d end -- przy powrocie kręci się w drugą stronę
		w.rot = r % 360 w.toc += d / 1.3
	end
	w.sq = max(0, w.sq - dt)
	if w.vz ~= 0 or w.z > 0 then
		w.vz -= 26 * dt w.z += w.vz * dt
		if w.z <= 0 then w.z = 0 if w.vz < -2 then w.vz *= -.4 w.sq = .1 else w.vz = 0 end end
	end
end
local uwDz = nil -- kiedy ostatnio któryś potwór dał głos na widok kotka
local function ruchWroga(w, dt)
	-- scenka zatrzymuje wszystko, a we wspólnej grze tylko samego bossa
	if w.hp > 0 and (trwaPrzemiana(w) or Sc.jest() and (Ra.ile < 2 or Sc.kto() == w)) then w.bl = max(0, w.bl - dt) return end
	if w.hp <= 0 then
		w.t += dt
		if w.bt then if w.t > 80 and not Ka.jest() and not w.bt.boss and not w.bt.stoi and not w.bezl and Ra.daleko(w.dx, w.dy, 26) then ozyw(w) end return end
		if w.t > 16 and (w.dx - kot.x) ^ 2 + (w.dy - kot.y) ^ 2 > 90 then w.hp, w.x, w.y, w.stan, w.t, w.zly, w.kx, w.ky, w.z, w.umar = w.mhp, w.dx, w.dy, "stoi", 0, false, 0, 0, 0, nil end
		return
	end
	w.bl = max(0, w.bl - dt) w.pasek = max(0, w.pasek - dt)
	if w.czeka or w.ukr then return end
	if w.wst then w.wst -= dt if w.wst > 0 then return end w.wst = nil end
	if w.typ == "kulka" and w.hp < w.mhp and (w.peln or w.pasek < 1.5) then
		w.hp = min(w.mhp, w.hp + w.mhp * 2.5 * dt)
		if w.hp >= w.mhp then w.peln = nil end
	end
	local szyb = St.krok(w, dt) -- zamrożony i porażony stoją, zmarznięty rusza się wolniej
	if szyb == 0 then return end
	dt *= szyb
	if w.typ == "kulka" then toczKulke(w, dt) return end
	if abs(w.kx) + abs(w.ky) > .05 then rusz(w, w.kx * dt, w.ky * dt) local h = math.exp(-7 * dt) w.kx *= h w.ky *= h end
	local kot, boli = Ra.cel(w), Ra.boli -- we wspólnej grze idzie na najbliższego kota, niekoniecznie na mojego
	local dx, dy = kot.x - w.x, kot.y - w.y
	local d = math.sqrt(dx * dx + dy * dy)
	local dom = math.sqrt((w.dx - w.x) ^ 2 + (w.dy - w.y) ^ 2)
	local gon = kot.hp > 0 and kot.niet < 1 and dom < 17 and (d < (w.typ == "golem" and 8.5 or 6.5) or (w.zly and d < 13))
	if not gon and d > 14 and not w.bt then w.zly = false end
	if w.bt then
		local b, zl = w.bt.boss, w.zly
		if w.tren then gon = kot.hp > 0 and (w.lek or kot.niet < 1.5 and dom < 24 and d < w.bt.od)
		elseif b then
			gon = kot.hp > 0 and dom < 34 and d < 44 and not Ka.odciety(w.x, w.y, kot.x, kot.y)
			w.trT = (w.trT or 0) - dt if w.trT <= 0 then w.trT = .25 local _, x, y = nil, nil, nil if gon and d > 3 then _, x, y = Ka.trop(w.x, w.y, kot) end w.omX, w.omY = x, y end -- omija przeszkody na arenie (Mierz.gon)
		else
			-- Każdy gatunek ma własny słuch (od), wytrwałość (go) i refleks (re). Drogę liczy się kratkami, więc przez ścianę nikt nikogo nie zauważy, a w pogoni omija się rogi.
			local od, go = w.bt.od, w.bt.go or w.bt.od + 8
			if d < 44 then
				w.trT = (w.trT or g:NextNumber(0, .2)) - dt
				if w.trT <= 0 then w.trT = .2 w.dro, w.omX, w.omY = Ka.trop(w.x, w.y, kot) end
			else w.dro, w.omX = 1e9, nil end
			local dro = w.dro or d
			if w.dosc then w.dosc -= dt if w.dosc <= 0 or zl then w.dosc = nil end end
			gon = kot.hp > 0 and kot.niet < 1.5 and not w.dosc and (d < od and dro < od * 1.5 + 4 or zl and d < go and dro < go * 1.5 + 8)
			if gon and dom > go + 10 then gon, w.dosc = false, 4 end -- za daleko od domu: odpuszcza i chwilę nie słucha
			if gon and not zl then
				-- wykrzyknik nad głową i chwila namysłu, zanim ruszy
				w.uw = czas
				if w.z < .05 and not w.bt.stoi then w.re = w.bt.re or .3 end
				local q = w.bt.glos
				if q and czas - (uwDz or -9) > .15 then uwDz = czas Ra.tu(w.x, w.y) Ra.dzwiek(q[1], q[2] * max(0, 1.1 - d / 34), q[3]) Ra.tu() end
			end
			if gon and w.omX and not w.bt.stoi then
				-- kotek jest za rogiem: biegnie do rogu i jeszcze nie atakuje
				local x, y = w.omX - w.x, w.omY - w.y
				local e = math.sqrt(x * x + y * y)
				if e < .6 then w.trT = 0 else d = max(d, 13) dx, dy = x / e * d, y / e * d end
			end
			if not gon and dom > 1 then
				-- do domu też wraca drogą, a nie przez ścianę
				w.wrT = (w.wrT or 0) - dt
				if w.wrT <= 0 then w.wrT = .4 w.domek = w.domek or { x = w.dx, y = w.dy } local _, x, y = Ka.trop(w.x, w.y, w.domek) w.wrX, w.wrY = x, y end
			else w.wrX = nil end
			if w.re and gon then
				w.re -= dt if w.re <= 0 then w.re = nil end
				w.rot += math.clamp((kat(dx, dy) - w.rot + 180) % 360 - 180, -420 * dt, 420 * dt)
				w.zly = true return
			end
		end
		w.zly = gon or b == true
		Ra.tu(w.x, w.y)
		if w.el or w.dop then dt *= El.krok(w, dt, kot, d) end
		Be.ruch(w, dt, dx, dy, d, gon, skacz)
		Ra.tu()
		return
	end
	if w.typ == "krolik" then
		local byl = w.stan
		skacz(w, dt, gon and kot.x or w.dx, gon and kot.y or w.dy, gon)
		if gon and byl == "stoi" and w.stan == "skok" and g:NextNumber() < .22 then dzwiek("pisk", 1 - d / 14, 1, .5) end
		if gon and d < 1.5 and w.stan == "skok" and w.z > .2 then boli(g:NextInteger(5, 8), dx / max(d, .1), dy / max(d, .1), 7, w) end
		return
	end
	-- golem: idzie, podnosi łapy, uderza w zaznaczone koło
	local zas = 2.1 + 1.9 * w.k
	local przed = w.k > 1 and 1.15 or .75
	if w.stan == "bije" then
		local p = w.t w.t += dt
		if p < przed and w.t >= przed then
			local vx, vy = kier(w.rot)
			local X, Y, ro = w.x + vx * 1.9 * w.k, w.y + vy * 1.9 * w.k, 1.3 + 1.75 * w.k
			if (kot.x - X) ^ 2 + (kot.y - Y) ^ 2 < (ro + .3) ^ 2 then boli(w.k > 1 and g:NextInteger(20, 26) or g:NextInteger(9, 13), dx / max(d, .1), dy / max(d, .1), 12, w) end
			table.insert(kregi, { x = X, y = Y, ro = ro, t = 0 })
			for _ = 1, floor(10 * w.k + 4) do kostka(X + g:NextNumber(-1, 1) * ro * .7, Y + g:NextNumber(-1, 1) * ro * .7, .2, ({ PAL.skala, PAL.piasek, PAL.trawac })[g:NextInteger(1, 3)], 4) end
			wstrzas = max(wstrzas, d < 14 and 3 + 3 * w.k or 0) if d < 24 then dzwiek(w.k > 1 and "wielkie" or "uderzenie", 1 - d / 30) end
		end
		if w.t > przed + .55 then w.stan, w.t = "stoi", w.k > 1 and .5 or .35 end
		return
	end
	w.t -= dt
	local cx, cy = dx, dy
	if not gon then cx, cy = w.dx - w.x, w.dy - w.y end
	local cd = math.sqrt(cx * cx + cy * cy)
	if gon then
		local r = (kat(dx, dy) - w.rot + 180) % 360 - 180
		w.rot += math.clamp(r, -200 * dt, 200 * dt)
		if d < zas and w.t <= 0 and abs(r) < 40 then w.stan, w.t = "bije", 0 return end
	elseif cd > .6 then w.rot = kat(cx, cy) end
	if (gon and d > zas * .8) or (not gon and cd > .6) then
		local v = (w.k > 1 and 2.5 or 3.2) * dt / max(cd, .01)
		rusz(w, cx * v, cy * v) w.stan = "idzie" w.faza += dt * (w.k > 1 and 9 or 13)
	else w.stan = "stoi" end
end

-- ---------- rysowanie ----------
local cSIL, cSLA, cSLB = O.c(PAL.rudy), O.c(PAL.krem), O.c(PAL.rudy)
local cTON = { og = O.c(PAL.ogien), zi = O.c(PAL.zimnoj), bk = O.c(PAL.blysk) }
local ZAM = {}
for _, n in { "ogien", "zimno", "blysk" } do local a, b, t = R.farba(PAL.rdzen), R.farba(PAL[n]), {} for i = 1, 5 do t[a[i]] = b[i] end ZAM[n] = t end
local POC = { [true] = PAL.czer, [false] = PAL.nieb }
-- otwarte drzewko zakrywa cały ekran: świat pod nim dalej żyje, ale nikt go nie widzi, więc rysują się tylko okna
local function rysujPelne(dt)
	local gora = math.ceil(Gui.TopbarInset.Max.Y / O.sk) + 3
	Pa.nauka = Sa.nr ~= nil
	Pa.rysuj(dt, czas, palec and palec[1] or not dotyk and mysz.x / O.sk or nil, palec and palec[2] or not dotyk and mysz.y / O.sk or nil, gora)
	Lu.lot(ekran, dt, czas)
	if not Pa.zajety() then Sa.rysuj(ekran, czas, gora) end
	Sa.wskaz(czas)
	Dz.rysuj(czas, not dotyk and mysz.x / O.sk or nil, mysz.y / O.sk)
	Mi.zaslona()
	O.wyslij()
end
local wolno = { sr = 0, k = 0, g = 0, s = nil, w = nil } -- średni czas klatki i to, co na wolnym urządzeniu rysuje się rzadziej
local function rysuj(dt)
	if Pa.pelne() and kot.hp > 0 and not Ty.jest() and not Sc.jest() and not Mi.zajety() then return rysujPelne(dt) end
	if Mi.pelna() and not Ty.jest() and not Sc.jest() then Mi.zaslona() O.wyslij() return end -- ekran podróży zakrywa świat
	Pa.nauka = Sa.nr ~= nil
	local kxf, kyf = O.MW / 2 + (kot.x + kot.y) * R.KX, O.MH / 2 - (kot.y - kot.x) * R.KY
	kot.kxf = kxf
	local px, py = kxf + (kot.vx + kot.vy) * R.KX * .22 + Pa.odsun(), kyf - (kot.vy - kot.vx) * R.KY * .22 - 24 - Mi.kamera(ekran, math.ceil(Gui.TopbarInset.Max.Y / O.sk) + 3)
	do local a, b = require(script.Kamera).odsun(kxf, kyf, dt) px += a py += b end -- przy krańcu komnaty kadr odsuwa się od ściany
	px, py = Sc.kamera(ekran, px, py)
	local e = 1 - math.exp(-5.5 * dt)
	kot.camx = kot.camx and kot.camx + (px - kot.camx) * e or px
	kot.camy = kot.camy and kot.camy + (py - kot.camy) * e or py
	kot.camx = math.clamp(kot.camx, O.FW / 2, max(O.FW / 2, O.MW - O.FW / 2)) kot.camy = math.clamp(kot.camy, O.FH / 2, max(O.FH / 2, O.MH - O.FH / 2))
	local tyx, tyy = Ty.kamera(czas)
	O.klatka(kot.camx + tyx + sin(czas * 71) * wstrzas, kot.camy + tyy + cos(czas * 83) * wstrzas, czas)
	local KX_, KY_ = O.cx + floor(kxf - kot.camx + O.FW / 2 + .5), O.cy + floor(kyf - kot.camy + O.FH / 2 + .5)
	local L = {}
	local function dodaj(s, o, z, bl, duch, ton, zam)
		if not s then return end
		local X, Y = ekran(o.x, o.y)
		if X > O.cx - 160 and X < O.cx + O.FW + 160 and Y > O.cy - 60 and Y < O.cy + O.FH + 190 then L[#L + 1] = { s, X, Y, z, bl, duch, ton, zam } end
	end
	Kl.zuz = 0
	Be.podloga(ekran, O)
	Cz.podloga(ekran, duszek)
	Ra.podloga(ekran, duszek)
	Lu.podloga(ekran, czas)
	Ef.podloga(ekran, czas)
	if kot.czyt then Cz.czytanie(KX_, KY_, czas, kot.czyt.lv, kot.czyt.sila or 0, false) end
	for _, w in wrogowie do
		if (w.hp > 0 or w.kona) and not w.ukr then
			St.podloga(w, ekran, czas)
			if w.el and w.hp > 0 then El.podloga(w, ekran, czas) end
			local s
			if w.bt then
				Kl.kto, Kl.brak = not w.bt.boss and w or nil, false
				s = Be.rysuj(w, Kl.obraz, czas, klatkaSkoku)
				if Kl.brak then s = w.ostS else w.ostS = s end
				Kl.kto = nil
				if w.el then s = El.obrazek(w, s) end
			elseif w.typ == "krolik" then s = dkro(szes(w.rot), klatkaSkoku(w), PAL.krolik, true)
			elseif w.typ == "kulka" then
				local r = szes(w.rot)
				s = dkul(r % 8, floor((r > 7 and -w.toc or w.toc) / pi * 8 + .5) % 16, w.sq > .07 and 2 or w.sq > 0 and 3 or 1)
			elseif w.stan == "bije" then
				local pr = w.k > 1 and 1.15 or .75
				local f = w.t < pr and min(6, floor(w.t / pr * 9)) or min(11, 7 + floor((w.t - pr) / .07))
				s = dgol(szes(w.rot), "bije", f, w.k)
				local vx, vy = kier(w.rot)
				if w.t < pr then local X, Y = ekran(w.x + vx * 1.9 * w.k, w.y + vy * 1.9 * w.k) O.krag(X, Y, 1.3 + 1.75 * w.k, w.t / pr, cRE) end
			elseif w.stan == "idzie" then s = dgol(szes(w.rot), "idzie", floor(w.faza) % 12, w.k)
			else s = dgol(szes(w.rot), "stoi", floor(czas * 4 + w.faza) % 4, w.k) end
			if w.lod then dodaj(St.rzezba(w, s), w, w.z, w.bl > 0 and 2)
			else dodaj(s, w.stun and { x = w.x + sin(czas * 70) * .05, y = w.y } or w, w.z - (w.gl or 0) * (w.pod and 0 or 5), w.bl > 0 and ((w.typ == "golem" or w.bt and w.bt.dud) and 2 or 1), nil, w.zi and cTON.zi or w.og and cTON.og or (w.bk or w.stun) and cTON.bk, w.zyw and ZAM[w.zyw]) end
			St.dodatki(w, dodaj, duszek, czas)
			if w.el and w.hp > 0 then El.dodatki(w, dodaj, duszek, czas) end
			if w.bk and g:NextNumber() < dt * 5 then kostka(w.x, w.y, g:NextNumber(.5, 2.4), PAL.blyskj, 2, .2) end
		end
	end
	for _, k in kregi do
		local f = k.t / (k.dl or .3)
		local X, Y = ekran(k.x, k.y)
		if f >= 0 then O.krag(X, Y, k.ros and k.ro * (.15 + .85 * (1 - (1 - f) ^ 2)) or k.ro * (1 + f * .35), 0, f < .3 and cPAP or k.c or cYE) end
	end
	for _, p in przyj do dodaj(dkro(szes(p.rot), klatkaSkoku(p), p.c, false), p, p.z) end
	if kot.hp > 0 or kot.t < 1.5 then
		-- na wolnym urządzeniu kotek dostaje nowy obrazek co drugą klatkę (jak w animacji rysunkowej); przesuwa się dalej w każdej
		wolno.k += 1
		if not wolno.s or wolno.w ~= Po.wyglad or wolno.sr < .008 or wolno.k % 2 == 0 then wolno.s, wolno.w = K.rysuj(kot.st, kot.rotp, Po.wyglad), Po.wyglad end
		local s = Ef.obrazek(wolno.s)
		if kot.anim == "skill" and kot.sid == "szarza" and (#kot.slad == 0 or czas - kot.slad[#kot.slad].t > .035) then table.insert(kot.slad, { s = s, X = KX_, Y = KY_, t = czas }) end
		if s and not (kot.scena and kot.scena.ukr) and (kot.mig <= 0 or kot.mig > .8 or kot.anim == "zryw" or kot.anim == "skill" or czas % .16 < .11) then L[#L + 1] = { s, KX_, KY_, kot.zz, (kot.bl or 0) > 0 and 1, cSIL, Ef.ton() } end
		if kot.anim == "skill" then local q = Cz.wstega(S.dlugi and 1.28 or 1, S.smuga) if q then L[#L + 1] = { q, KX_, KY_ + 1, 0 } end end
		if kot.anim == "tnie" or kot.poCiosie then
			-- wstęgi biegną dokładnie za ostrzem i gasną po cięciu
			local C, x = K.CIOSY[kot.nrc], kot.anim == "tnie" and kot.t or 9
			if not C.moc and x > C.z and x < C.s + .13 then
				local a = kot.st.p.ostrze
				local q = R.luk(kot.rotp + C.a0, kot.rotp + a, .82 + (kot.nrc == 3 and kot.st.p.z or 0), max(0, (x - C.s) / .13), S.dlugi and 1.28 or 1, kot.nabC and kot.nabC.el or S.smuga)
				if q then L[#L + 1] = { q, KX_, KY_ + 1, 0 } end
			end
		end
	end
	Ef.duszki(dodaj, duszek, czas)
	Ra.duszki(L, ekran, dodaj, duszek, szes)
	Mi.duszki(dodaj, ekran, czas)
	Pt.duszki(dodaj, ekran, czas)
	Lu.duszki(dodaj, czas)
	Cz.duszki(dodaj, duszek, szes)
	Be.duszki(dodaj, Kl.obraz, czas, O.gdzie)
	St.odlamki(dodaj)
	table.sort(L, function(a, b) return a[3] < b[3] end)
	for _, e in L do O.cien(e[1], e[2], e[3]) end
	for i = #kot.slad, 1, -1 do local q = kot.slad[i] local w = czas - q.t if w > .26 then table.remove(kot.slad, i) else O.powidok(q.s, q.X, q.Y, w < .12 and cSLA or cSLB, w < .12 and 0 or 1) end end
	local AU = 2.8 -- ile trwa aura awansu
	if kot.awans < AU then Cz.aura(KX_, KY_, kot.awans, AU) end
	for _, e in L do O.duszek(e[1], e[2], e[3], e[4], e[5], e[6], e[7], e[8]) end
	if kot.awans < AU then Cz.aura(KX_, KY_, kot.awans, AU, true) end
	if kot.czyt then Cz.czytanie(KX_, KY_, czas, kot.czyt.lv, kot.czyt.sila or 0, true) end
	Lu.slupy(ekran, czas)
	for _, k in kostki do local X, Y = ekran(k.x, k.y) O.duszek(dkos(k.r, k.t < .25 and .2 or k.k, k.c), X, Y, k.z) end
	for _, k in krople do
		local X, Y = ekran(k.x, k.y)
		if k.typ == "zl" then local f = floor(czas * 14 + k.x * 5) % 8 O.duszek(duszek("mo" .. f, R.moneta, f), X, Y, k.z)
		elseif k.typ == "exp" then O.duszek(dkos(floor(czas * 12 + k.y * 3) % 6, .34, PAL.fiolet), X, Y, k.z + .15)
		else O.duszek(dkos(floor(czas * 8) % 6, .5, POC[k.typ == "hp"]), X, Y, k.z + .3 + sin(czas * 5 + k.x) * .12) end
	end
	Cz.gora(ekran)
	Ra.gora(ekran)
	for _, w in wrogowie do if (w.stun or w.bk or w.zn) and w.hp > 0 and not w.ukr and abs(w.x - kot.x) + abs(w.y - kot.y) < 60 then St.gora(w, ekran, czas) if w.zn then St.znak(w, ekran, czas) end end end
	if Ty.jest() then Ty.rysuj(dt, czas, not dotyk and mysz.x / O.sk or nil, mysz.y / O.sk) Mi.zaslona() O.wyslij() return end
	if Sc.jest() then Sc.rysuj() Mi.zaslona() O.wyslij() return end
	Ra.napisy(ekran)
	-- wykrzyknik: ten potwór właśnie zauważył kota
	for _, w in wrogowie do
		local t = w.uw and czas - w.uw or 9
		if t < .75 and w.hp > 0 and not w.ukr then
			local X, Y = ekran(w.x, w.y)
			O.napisSr("!", X - O.cx, Y - O.cy - floor((w.bt.pas + .5) * R.KZ) - 16 - floor(sin(min(1, t * 5) * pi) * 7), t < .1 and cPAP or cRE, 3)
		end
	end
	for _, w in wrogowie do if w.el and w.hp > 0 and not w.ukr and not w.pod then local X, Y = ekran(w.x, w.y) El.napis(w, X - O.cx, Y - O.cy, czas) end end
	-- paski życia przeciwników
	local zaj = {} -- miejsca, których nie zasłaniają nazwy łupów
	for _, w in wrogowie do
		if w.hp > 0 and not w.ukr and not w.pod and (w.pasek > 0 or St.ma(w)) then
			local X, Y = ekran(w.x, w.y)
			local sz = w.k > 1 and 64 or (w.typ == "krolik" or w.bt and not w.bt.dud) and 24 or 34
			X -= O.cx + sz // 2 Y -= O.cy + floor(St.pasek(w) * R.KZ)
			O.pkt(X - 2, Y - 2, sz + 4, 8, cPAP) O.pkt(X - 1, Y - 1, sz + 2, 6, R.INK)
			local n = math.ceil(sz * w.hp / w.mhp)
			O.pkt(X, Y, n, 4, cRE) O.pkt(X, Y, n, 1, O.c(PAL.czerj))
			St.paski(w, X + sz // 2, Y - 2)
			if w.zn and (w.znT > 1.5 or w.znT % .25 < .16) then O.znak(St.IKZN[w.zn], X - 17, Y - 5) end
		elseif w.typ == "kulka" and kot.awans > 2.8 and (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 < 49 then
			local X, Y = ekran(w.x, w.y)
			-- pod nazwą widać, ile pancerza i odporności zostaje po przebiciu z drzewka
			O.tabliczka("TRAINING BALL", cPAP, X - O.cx, Y - O.cy - floor(3.7 * R.KZ) - 18)
			local t = `Armor {odpor(w)}%  Resist {odpor(w, "ogien")}%`
			O.tabliczka(t, cGOLD, X - O.cx, Y - O.cy - floor(3.7 * R.KZ))
			table.insert(zaj, { tx = X - O.cx - O.szer(t) // 2 - 6, ty = Y - O.cy - floor(3.7 * R.KZ) - 18, tw = O.szer(t) + 12, th = 37 })
		end
	end
	-- nazwy łupów; ta pod myszą świeci
	local mx, my = mysz.x / O.sk, mysz.y / O.sk
	local wolna = not dotyk and mysz.jest and not Pa.nad(mx, my) and not Pa.zajety() and not Dz.otwarte() and kot.hp > 0
	Mi.napisy(ekran, czas, wolna and mx or nil, my, zaj, math.ceil(Gui.TopbarInset.Max.Y / O.sk) + 3)
	Lu.tabliczki(ekran, czas, wolna and mx or nil, my, zaj)
	for _, l in liczby do
		if l.w >= 0 then
			local X, Y = ekran(l.x, l.y)
			local wz = l.dl and (1 - (1 - min(1, l.w * 2.4)) ^ 3) * 1.1 + l.w * .5 or (1 - (1 - min(1, l.w * 1.6)) ^ 3) * 1.3
			if l.st then wz = (1 - (1 - min(1, l.w * 5)) ^ 3) * .5 end -- napis o stanie wskakuje na samego przeciwnika
			if l.cz then
				if l.pz then l.oz += (l.pz - l.oz) * (1 - math.exp(-18 * dt)) wz = wz * .35 + l.oz end
				St.liczba(l, X - O.cx, Y - O.cy - floor((l.z + wz) * R.KZ))
			elseif not l.dl or l.w < 1.15 or l.w % .1 < .06 then O.napis(l.t, X - O.cx, Y - O.cy - floor((l.z + wz) * R.KZ), l.c, l.k) end
		end
	end
	-- serca w lewym rogu, tuż pod przyciskami Robloxa
	local gora = math.ceil(Gui.TopbarInset.Max.Y / O.sk) + 3
	do
		-- pasek trafionego przeciwnika: między sercami a przyciskami, a gdy ekran jest wąski, wyżej, obok przycisków Robloxa
		local T, l0, l1 = Gui.TopbarInset, 3 * O.serceW + 20, O.FW - 4 * O.ikonaW - 12
		local z0, z1 = l0, l1
		if l1 - l0 < 330 and gora > 56 then l0, l1 = ceil(T.Min.X / O.sk) + 4, min(O.FW, floor(T.Max.X / O.sk)) - 4 end
		Sa.p0, Sa.p1 = l0, l1
		Ce.zajety = false if not Sa.nr then Ce.rysuj(dt, czas, l0, l1, z0, z1) end -- w czasie nauki w tym miejscu stoi tabliczka z celem
	end
	O.serce(6, gora - floor(kot.puls * 4), "hp", kot.hp, kot.mhp, czas)
	O.serce(10 + O.serceW, gora - floor(kot.pulso * 4), "os", floor(kot.os), S.mos, czas + 2)
	O.serce(14 + 2 * O.serceW, gora - floor(kot.pulsm * 4), "mp", kot.mp, kot.mmp, czas + 1)
	local zl = floor(kot.zlp + .5)
	O.zloto(duszek("mo_hud", R.moneta, 0, 2.2), 5, gora + O.serceH + 16, zl >= 10000 and zl // 1000 .. "K" or zl, floor(kot.pulsz * 3))
	Oc.hud(5, gora + O.serceH + 46, dt) -- ości, tylko przy ołtarzu
	-- mikstury obok złota: życie pod osłoną, mana pod maną; płyn opada z każdym ładunkiem i powoli wraca
	for i, n in { "hp", "mp" } do
		local m = MIK[n]
		local x, y = 10 + O.serceW * i + (i - 1) * 4 + (O.serceW - O.flW) // 2 + 4, gora + O.serceH + 3
		O.flaszka(n, x, y - floor(m.puls * 4), n, m.widok, m.n, false, not dotyk and tostring(m.kl) or nil, czas)
		przyc[n].Position = UDim2.fromOffset((x - 14) * O.sk, y * O.sk) przyc[n].Size = UDim2.fromOffset((O.flW + 18) * O.sk, O.flH * O.sk)
	end
	Ra.lista(8, gora + O.serceH + O.flH + 14)
	Ef.rysuj(KX_ - O.cx, KY_ - O.cy, czas)
	local pw = min(430, O.FW - 90)
	local py = O.FH - O.expH - 17
	O.pasekExp(floor(O.FW / 2 - pw / 2) + 14, py, pw, min(1, kot.expp), kot.pulse > .55 or kot.awans < .5 and czas % .12 < .06, kot.lvl, `{floor(kot.exp)} / {potrzeba()} EXP`)
	-- nad paskiem doświadczenia są same umiejętności; na telefonie atak, przewrót i tarcza to osobne przyciski pod prawym kciukiem
	local by = py - 58 - 9
	local od = dotyk and 57 or 75
	local szer = (S.sloty - 1) * od + 54
	local bx = dotyk and O.FW - 78 - szer or floor(O.FW / 2 - szer / 2)
	local function kafel(n, nazwa, x, y, s, ik, kl, t, pel, brak, wc, tlo)
		O.kafel(n, nazwa, x, y, s, ik, dotyk and "" or kl, t > 0 and t / pel or 0, brak, wc, tlo, t > .95 and math.ceil(t) or 0)
		przyc[n].Position = UDim2.fromOffset(x * O.sk, y * O.sk) przyc[n].Size = UDim2.fromOffset((s + 10) * O.sk, (s + 14) * O.sk)
	end
	if kot.nab then
		-- ile cięć z żywiołem zostało na ostrzu: znaki nad głową kotka
		for i = 1, kot.nab.n do O.znak(kot.nab.el == "trzy" and ZYW[(4 - i) % 3 + 1] or kot.nab.el, KX_ - O.cx - kot.nab.n * 7 + (i - 1) * 14, KY_ - O.cy - 70) end
	end
	przyc[5].Visible = S.sloty > 4
	for i = 1, S.sloty do
		local id = i ~= Pa.wDrodze() and Um.wSlocie(i) or nil
		kafel(i, id or "pusty", bx + (i - 1) * od, by, 44, id and Rz.ik("u_" .. id) or nil, KLU[i], id and kot.cd[id] or 0, id and Um.cd(id) or 1, id ~= nil and kot.mp < Um.koszt(id), kot.anim == "skill" and id ~= nil and kot.sid == id)
	end
	przyc.atak.Visible, przyc.zryw.Visible, przyc.tar.Visible = dotyk, dotyk, dotyk and S.tarcza
	if dotyk then
		local ax, ay = O.FW - 72, O.FH - 76
		kafel("atak", "atak", ax, ay, 56, Rz.ik("z_atk"), "", 0, 1, false, trzyma)
		kafel("zryw", "zryw", ax + 12, ay - 64, 44, Rz.ik("z_rol"), "", ZRYW.t, ZRYW.pel or 1, kot.mp < ZRYW.mp, kot.anim == "zryw")
		if S.tarcza then kafel("tar", "tar", ax + 12, ay - 128, 44, Rz.ik("z_blok"), "", 0, 1, false, kot.blok) end
	end
	if joy then
		local X, Y = floor(joyo.X / O.sk), floor(joyo.Y / O.sk)
		O.pkt(X - 9, Y - 9, 18, 18, R.INK) O.pkt(X - 7, Y - 7, 14, 14, cPAP)
		X += floor(joyv.X * 24) Y += floor(joyv.Y * 24)
		O.pkt(X - 7, Y - 7, 14, 14, R.INK) O.pkt(X - 5, Y - 5, 10, 10, cSIL)
	end
	local ta = kot.awans
	if ta < 2.8 and (ta < 2.45 or ta % .1 < .05) then
		-- awans: napis ze strzałką wyrasta znad głowy kotka i powoli płynie w górę
		local e = 1 - (1 - min(1, ta * 4)) ^ 3
		local X, Y = KX_ - O.cx, KY_ - O.cy - floor(38 + 46 * e + ta * 5)
		local k = ta < .1 and 2 or 3
		local w = O.dlN("LEVEL UP", k)
		O.napisSr("LEVEL UP", X + 12, Y, ta < .7 and ta % .16 < .08 and cPAP or cGOLD, k)
		local ax, ay = X + 12 - w // 2 - 20, Y + floor(sin(ta * 9) * 2.5)
		for i = 1, 2 do
			local o = i == 1 and 2 or 0
			for q = 0, 8 do O.pkt(ax - q - o, ay - 11 + q - o, 2 * q + 1 + 2 * o, 1 + 2 * o, i == 1 and R.INK or q < 2 and cPAP or cGOLD) end
			O.pkt(ax - 3 - o, ay - 2 - o, 7 + 2 * o, 11 + 2 * o, i == 1 and R.INK or cGOLD)
		end
		O.pkt(ax - 3, ay - 2, 2, 11, cPAP)
		if ta > .18 then O.napisSr(kot.awN > 1 and `+{kot.awN} SKILL POINTS` or "+1 SKILL POINT", X, Y + 22, cEXP, 2) end
	end
	if kot.hp <= 0 then O.napis("KNOCKED OUT", O.FW // 2, floor(O.FH * .4), cPAP, 3)
	elseif czasG < 9 and not dotyk and not Dz.otwarte() and not Sa.nr then O.napis("WASD MOVE    CLICK ATTACK    SPACE ROLL    1 2 POTIONS    B SKILLS", O.FW // 2, by - 24, cPAP, 2) end
	-- serwer nie mógł otworzyć zapisu: gracz ma o tym wiedzieć, zanim pogra godzinę na próżno
	if Ko.brak and (czas < 14 or czas % 60 < 5) then O.napis(Run:IsStudio() and "STUDIO TEST: PROGRESS IS NOT SAVED" or "YOUR PROGRESS IS NOT BEING SAVED. PLEASE REJOIN.", O.FW // 2, floor(O.FH * .24), cGOLD, 2) end
	-- gdzie na ekranie jest kotek i pasek umiejętności: tam lecą ikony z okna tomu
	kot.sx, kot.sy, Pa.bx, Pa.by, Pa.od = KX_ - O.cx, KY_ - O.cy, bx, by, od
	Pa.rysuj(dt, czas, palec and palec[1] or not dotyk and mysz.x / O.sk or nil, palec and palec[2] or not dotyk and mysz.y / O.sk or nil, gora)
	Lu.lot(ekran, dt, czas)
	if not Pa.zajety() then if not Pa.zaslania(3 * O.serceW + 8, gora + 42, 40, 44) then Pt.rysuj(gora, czas) end Ka.rysuj(gora, czas) Sk.rysuj(gora, czas) Sa.rysuj(ekran, czas, gora) end
	Sa.wskaz(czas)
	Dz.rysuj(czas, not dotyk and mx or nil, my)
	Mi.zaslona()
	-- próba: Film = "umiejętność odstęp" nagrywa 8 klatek czaru i pokazuje je naraz
	local fi = proba and workspace:GetAttribute("Film")
	if fi then
		if not kot.film then
			local id, od, x0 = table.unpack(fi:split("/"))
			local w = najblizszy(14)
			kot.film = { t = 0, i = 0, od = tonumber(od), x = tonumber(x0) or 0 }
			if id == "rol" then zryw()
			elseif id ~= "-" then Cz.rzuc(id, w and kat(w.x - kot.x, w.y - kot.y) or kot.rot, w and w.x or kot.x, w and w.y or kot.y) end
		end
		local f = kot.film
		f.t += dt
		if f.i < 8 and f.t >= f.i * f.od then f.i += 1 local X, Y = ekran(kot.x, kot.y) O.kadr(f.i, X - O.cx + f.x, Y - O.cy - 20) end
		if f.i >= 8 then O.film() end
	else kot.film = nil end
	O.wyslij()
end

-- ---------- pętla ----------
local sr, ile = 0, 0
kot.rotp, kot.cel = kot.rot, kot.rot
K.krok(kot.st, 1 / 60, { v = 0, skret = 0, przysp = 0, glowa = 0 })
local function filtr(l, f) for i = #l, 1, -1 do if not f(l[i]) then table.remove(l, i) end end end
Run.RenderStepped:Connect(function(dtp)
	local kam = workspace.CurrentCamera
	if kam.CameraType ~= Enum.CameraType.Scriptable then kam.CameraType = Enum.CameraType.Scriptable end -- przy innych typach silnik zatrzymuje kursor, gdy trzyma się prawy przycisk (blok)
	local t0 = os.clock()
	if not O.rozmiar() then return end
	local dt = min(dtp, .05)
	local m = UIS:GetMouseLocation()
	mysz.x, mysz.y = m.X, m.Y
	czas += dt
	if not Ty.jest() then czasG += dt end
	Ko.krok(dt)
	if not Us.trz then wstrzas = 0 end
	wstrzas *= math.exp(-9 * dt) if wstrzas < .4 then wstrzas = 0 end
	kot.puls = max(0, kot.puls - dt * 4) kot.pulsm = max(0, kot.pulsm - dt * 4) kot.pulso = max(0, kot.pulso - dt * 4) kot.pulsz = max(0, kot.pulsz - dt * 5) kot.pulse = max(0, kot.pulse - dt * 5) kot.awans += dt
	for _, q in MIK do
		if q.n < q.maks then q.t += dt if q.t >= q.cd then q.t = 0 q.n += 1 q.puls = 1 end end
		q.puls = max(0, q.puls - dt * 4)
		q.widok += ((q.n + (q.n < q.maks and q.t / q.cd or 0)) / q.maks - q.widok) * (1 - math.exp(-7 * dt))
		if abs(q.widok - 1) < .004 then q.widok = 1 end
	end
	kot.expp += (kot.exp / potrzeba() - kot.expp) * (1 - math.exp(-9 * dt)) kot.zlp += (kot.zl - kot.zlp) * (1 - math.exp(-12 * dt))
	dt *= Sc.krok(dt)
	if stopklatka > 0 then stopklatka -= dt
	else
		-- gracz
		local ix, iy = joyv.X, -joyv.Y
		local function k(a, b) return UIS:IsKeyDown(a) or UIS:IsKeyDown(b) end
		if k(Enum.KeyCode.D, Enum.KeyCode.Right) then ix += 1 end
		if k(Enum.KeyCode.A, Enum.KeyCode.Left) then ix -= 1 end
		if k(Enum.KeyCode.W, Enum.KeyCode.Up) then iy += 1 end
		if k(Enum.KeyCode.S, Enum.KeyCode.Down) then iy -= 1 end
		local auto = proba and workspace:GetAttribute("Auto")
		if proba and workspace:GetAttribute("Skok") then local v = workspace:GetAttribute("Skok") workspace:SetAttribute("Skok", nil) kot.x, kot.y = wolne(P(v.X, v.Y)) kot.camx = nil end
		if proba and workspace:GetAttribute("Exp") then kot.exp += workspace:GetAttribute("Exp") workspace:SetAttribute("Exp", nil) while kot.exp >= potrzeba() do awans() end end
		if proba and workspace:GetAttribute("Daj") then
			for q in workspace:GetAttribute("Daj"):gmatch("[^ ]+") do local a = q:split(":") if a[1] == "punkty" then Po.punkty += tonumber(a[2]) Po.wersja += 1 Po.wersjaD += 1
				elseif a[1] == "tom" then Um.znajdz(tonumber(a[2])) elseif a[1] == "umie" then Um.zna[a[2]] = tonumber(a[3]) or Um.L[a[2]].od Um.wersja += 1 Um.wloz(a[2])
				elseif a[1] == "zl" then kot.zl = tonumber(a[2]) elseif a[1] == "slot5" then Po.slot5 = true Po.licz() elseif a[1] == "znak" then local w = najblizszy(30) if w then Cz.znacz(w, a[2]) end
				elseif a[1] == "czysc" then Um.tomy = {} Um.wersja += 1
				elseif a[1] == "miejsce" then przenies(a[2]) Mi.wszedl()
				elseif a[1] == "boss" then for _, w in wrogowie do if w.bt and w.bt.boss then kot.x, kot.y = wolne(w.x + tonumber(a[2] or 4), w.y + tonumber(a[3] or 0)) kot.camx = nil break end end
				elseif a[1] == "sprzatnij" then table.clear(Lu.lista)
				elseif a[1] == "klasa" then Po.kupuj(Po.KLASA[tonumber(a[2])])
				elseif a[1] == "wez" then for i, w in Po.WEZ do if w.d and w.d.n:gsub(" ", "_") == a[2] and not Po.kup[i] then Po.kup[i] = true break end end Po.licz()
				elseif a[1] == "zaloz" then for i = 1, Po.ILE do if Po.plecak[i] and Po.plecak[i].id == a[2] then Po.zaloz(i) break end end
				elseif a[1] == "set" then S[a[2]] = tonumber(a[3])
				elseif a[1] == "zyw" then S.ez[a[2]] = tonumber(a[3]) S.el[a[2]] = tonumber(a[3]) S.dom = a[2]
				elseif a[1] == "lvl" then kot.lvl = tonumber(a[2]) Po.lvl = kot.lvl Po.licz()
				elseif a[1] == "wersja" then local b = Po.eq.bron1 if b then Rz.wersja(b, a[2]) b.wer = (b.wer or 0) + 1 Po.licz() end -- np. wersja:pyro na broni w łapie
				elseif a[1] == "wrog" then local w = najblizszy(30) if w then w.hp, w.mhp = tonumber(a[2]), tonumber(a[2]) end
				elseif a[1] == "obok" then for _, w in wrogowie do if w.typ == "golem" and w.k <= 1 then kot.x, kot.y = wolne(w.x + tonumber(a[2]), w.y + tonumber(a[3])) kot.camx = nil break end end
				elseif a[1] == "rana" then kot.hp, kot.mp = tonumber(a[2]), tonumber(a[3])
				elseif a[1] == "lez" then upusc((Rz.B[a[2]] or Rz.W[a[2]]) and Rz.nowy(a[2], tonumber(a[3] or 1)) or Um.rzecz(tonumber(a[2])), kot.x + tonumber(a[4] or 2), kot.y + tonumber(a[5] or 0)) else Po.dodaj(Rz.nowy(a[1], tonumber(a[2] or 1))) end end
			workspace:SetAttribute("Daj", nil)
		end
		if auto then
			local naj, kt = 1e9, nil
			for _, w in wrogowie do local d = (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 if zyje(w) and w.typ ~= "kulka" and d < naj then naj, kt = d, w end end
			if kt then
				local dx, dy = kt.x - kot.x, kt.y - kot.y
				local d = math.sqrt(naj)
				mysz.jest = false
				-- próba automatyczna: gdy utknie na przeszkodzie, przeskakuje obok celu
				kot.utk = (kot.utkx and abs(kot.x - kot.utkx) + abs(kot.y - kot.utky) > .8 or d <= kt.r + (S.typ == "miecz" and 2.2 or 6)) and 0 or (kot.utk or 0) + dt
				if kot.utk == 0 then kot.utkx, kot.utky = kot.x, kot.y end
				if kot.utk > .7 then kot.x, kot.y = wolne(kt.x + 1.5, kt.y + 1.5) kot.utk = 0 end
				local zas = S.typ == "miecz" and 2.2 or 6
				if d > kt.r + zas then ix, iy = (dx + dy) * Q / d, (dy - dx) * Q / d else atakuj() end
				if d < 7.5 then local i = g:NextInteger(1, 5) if Um.wSlocie(i) and (kot.cd[Um.wSlocie(i)] or 0) <= 0 and kot.mp >= Um.koszt(Um.wSlocie(i)) then czaruj(i) end end
			end
		end
		-- kliknięta tabliczka: kotek sam idzie po łup, dopóki gracz nie przejmie sterowania
		if Mi.zajety() or Dz.otwarte() or Ty.jest() then ix, iy, trzyma, chceBlok = 0, 0, false, false end
		if Ef.l.mieta then ix, iy = -ix, -iy end -- kocimiętka: wszystko na odwrót
		if ix ~= 0 or iy ~= 0 then Lu.stoj()
		elseif kot.hp > 0 and (kot.anim == "stoi" or kot.anim == "idzie") then local a, b = Lu.kierunek(dt) if a then ix, iy = (a + b) * Q, (b - a) * Q end end
		local n = math.sqrt(ix * ix + iy * iy)
		if n > 1 then ix, iy = ix / n, iy / n end
		local rx, ry = (ix - iy) * Q, (ix + iy) * Q
		kot.rx, kot.ry = rx, ry
		kot.t += dt * ((kot.anim == "tnie" or kot.anim == "skill" and kot.sid:sub(1, 1) == "_") and S.tempo * rozped() * Mc.tempo() or 1) kot.niet, kot.mig = max(0, kot.niet - dt), max(0, kot.mig - dt) kot.bl = max(0, (kot.bl or 0) - dt)
		ZRYW.t = max(0, ZRYW.t - dt)
		for id, t in kot.cd do kot.cd[id] = max(0, t - dt) end
		if kot.hp > 0 then
			kot.mp = min(kot.mmp, kot.mp + S.mpr * dt) kot.hp = min(kot.mhp, kot.hp + S.hpr * dt)
			kot.spok += dt if kot.spok > 3 then kot.os = min(S.mos, kot.os + S.mos * .3 * dt) end -- po trzech sekundach spokoju osłona wraca
			kot.blok = chceBlok and S.tarcza and (kot.anim == "stoi" or kot.anim == "idzie")
			if trzyma then atakuj() end
			kot.przerwa += dt
			local ster, tarcie = 1, 13
			if kot.scena then ster = 0 kot.vx, kot.vy, kot.kx, kot.ky = 0, 0, 0, 0
			elseif kot.anim == "zryw" then
				local dx, dy = kier(kot.cel)
				-- toczy się równo, a na końcu zwalnia do zwykłego biegu
				local v = 14.5 * (1 - .4 * min(1, kot.t / ZRYW.dl) ^ 3)
				kot.vx, kot.vy, ster = dx * v, dy * v, 0
				if g:NextNumber() < dt * 20 then kostka(kot.x - dx * .5, kot.y - dy * .5, .08, ({ PAL.krem, PAL.piasek, PAL.trawac })[g:NextInteger(1, 3)], 1.8, .24) end
				for _, w in wrogowie do if zyje(w) and not kot.bylo[w] and (w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2 < (w.r + 1.1) ^ 2 then kot.bylo[w] = true zran(w, atak(.85), dx, dy, 14) end end
				if kot.t > ZRYW.dl then kot.anim, kot.t = "stoi", 0 if S.spec.cien then kot.cien, kot.cienT = czas + 2.5, nil for _ = 1, 8 do kostka(kot.x, kot.y, g:NextNumber(.3, 2), ({ PAL.zielc, PAL.latarnia, PAL.zielj })[g:NextInteger(1, 3)], 3, .3) end end K.pchnij(kot.st, "sq", 3) for _ = 1, 4 do kostka(kot.x, kot.y, .08, PAL.piasek, 2.6, .26) end end
			elseif kot.anim == "tnie" then
				local C = K.CIOSY[kot.nrc]
				ster, tarcie = .38, 11
				local dx, dy = kier(kot.cel)
				if not kot.pchn and kot.t > C.z then kot.pchn = true local v = C.pch or kot.nrc == 3 and 9 or 11 kot.vx += dx * v kot.vy += dy * v end
				if not kot.traf and kot.t > C.traf then
					kot.traf = true
					local ox, oy = kot.x, kot.y -- skąd liczy się zasięg: od kotka, a przy młocie od miejsca uderzenia w ziemię
					if C.wali then
						ox += dx * C.od oy += dy * C.od
						for i = 0, 1 do table.insert(kregi, { x = ox, y = oy, ro = C.wali + .5 - i * 1.2, t = -i * .05, dl = .32, c = i == 1 and cPAP or R.barwaSmugi(S.smuga) }) end
						for i = 0, 13 do local a = i * pi / 7 kostka(ox + cos(a) * 1.3, oy + sin(a) * 1.3, .1, ({ PAL.piasek, PAL.skala, PAL.stal })[i % 3 + 1], 5) end
						wstrzas = max(wstrzas, 3.5) dzwiek("uderzenie", .8)
					end
					for _, w in wrogowie do
						local wx, wy = w.x - ox, w.y - oy
						local d = math.sqrt(wx * wx + wy * wy)
						if zyje(w) and d - w.r < (C.wali or (kot.nrc == 3 and 3.3 or 3) + S.zas) and (C.wali or kot.nrc == 3 or d < 1.2 or abs((kat(wx, wy) - kot.cel + 180) % 360 - 180) < (C.luk and C.luk + math.deg(math.atan2(w.r, d)) or 88)) then local cz = C.wali and d - w.r > C.rdzen and S.slam / 100 or 1 if cz > 0 and not pudlo(w) then zran(w, atak(C.moc or kot.nrc == 3 and 1.85 or 1) * cz, wx / max(d, .1), wy / max(d, .1), C.wali and 5 or kot.nrc == 3 and 17 or 10, nil, kot.nabC and { nab = kot.nabC } or nil) end end
					end
					if S.spec.fala and kot.trz == 3 then
						-- fala uderzeniowa: rozchodzi się po ziemi i rani wszystkich dookoła
						for i = 0, 2 do table.insert(kregi, { x = kot.x, y = kot.y, ro = 5 - i * 1.3, t = -i * .05, dl = .38, c = i == 1 and cPAP or cYE }) end
						for i = 0, 17 do local a = i * pi / 9 kostka(kot.x + cos(a) * 3, kot.y + sin(a) * 3, .1, ({ PAL.piasek, PAL.skala, PAL.zloto })[i % 3 + 1], 5) end
						wstrzas = max(wstrzas, 5) dzwiek("uderzenie", .8, 1.2)
						for _, w in wrogowie do local wx, wy = w.x - kot.x, w.y - kot.y local d = math.sqrt(wx * wx + wy * wy) if zyje(w) and d - w.r < 5 then zran(w, atak(.7), wx / max(d, .1), wy / max(d, .1), 8, nil, { um = true }) end end
					end
				end
				if kot.t > C.t * .82 and kot.nast then kot.przerwa = 0 tnij()
				elseif kot.t > C.t then kot.anim, kot.t, kot.przerwa = "stoi", 0, 0 if kot.nrc == 3 then K.pchnij(kot.st, "sq", -5) for _ = 1, 6 do kostka(kot.x, kot.y, .1, PAL.piasek, 4, .28) end end end
			elseif kot.anim == "skill" then
				ster, tarcie = Cz.ruch(dt)
				if not ster then ster, tarcie, kot.anim, kot.t, kot.zz = 1, 13, "stoi", 0, 0 end
			elseif kot.anim == "czyta" then
				czytanie(dt) ster = 0
				local h = math.exp(-13 * dt) kot.vx *= h kot.vy *= h
			else kot.anim = n > .15 and "idzie" or "stoi" if kot.blok then kot.cel = cel() ster = .5 elseif n > .15 then kot.cel = kat(rx, ry) end end
			local pvx, pvy = kot.vx, kot.vy
			ster *= Ef.krok(dt, kot.anim == "zryw") * Mc.szyb()
			if ster > 0 then local h = 1 - math.exp(-(n > .15 and 10 or tarcie) * dt) kot.vx += (rx * 8.6 * S.szyb * ster - kot.vx) * h kot.vy += (ry * 8.6 * S.szyb * ster - kot.vy) * h end
			rusz(kot, (kot.vx + kot.kx) * dt, (kot.vy + kot.ky) * dt)
			-- kto w krainie jakoś znalazł się w przeszkodzie, po chwili stoi obok niej (kraty sali bossa to nie dotyczy)
			if Ka.POZ[O.gdzie] and not kot.scena and zajete(kot.x, kot.y, true) then
				kot.wmur = (kot.wmur or 0) + dt
				if kot.wmur > .5 then kot.wmur = nil kot.x, kot.y = Ka.wewnatrz(wolne(kot.x, kot.y)) end
			else kot.wmur = nil end
			local h = math.exp(-8 * dt) kot.kx *= h kot.ky *= h
			-- obrót jest miękki, a ciało kładzie się w zakręcie
			local ro = ((kot.cel or kot.rot) - kot.rotp + 180) % 360 - 180
			local ob = ro * (1 - math.exp(-((kot.anim == "tnie" or kot.anim == "skill" or kot.anim == "zryw") and 34 or 15) * dt))
			kot.rotp += ob kot.rot = kot.rotp
			local fx, fy = kier(kot.rotp)
			local pr = math.sqrt(kot.vx ^ 2 + kot.vy ^ 2)
			local gl = 0
			if kot.anim == "stoi" then gl = math.clamp((cel() - kot.rotp + 180) % 360 - 180, -52, 52) end
			local pf = kot.st.faza
			local inf = { v = kot.anim == "zryw" and 1 or min(1, pr / 8), skret = ob / dt, przysp = math.clamp(((kot.vx - pvx) * fx + (kot.vy - pvy) * fy) / dt * .12, -14, 14), glowa = gl, cios = kot.anim == "tnie" and kot.nrc or nil, tc = kot.t, rol = kot.anim == "zryw" and min(1, kot.t / ZRYW.dl) or nil, blok = kot.blok, dlugi = S.dlugi, trz = S.trz, mruga = czas % 3.4 < .13 }
			if kot.scena then inf.v, inf.rol, inf.gest = kot.scena.v, kot.scena.rol, kot.scena.gest elseif kot.anim == "skill" then Cz.poza(inf) elseif kot.anim == "czyta" then inf.czyta = kot.czyt.poza end
			K.krok(kot.st, dt, inf)
			-- pył spod łap przy każdym kroku
			if kot.st.bieg > .6 and floor(pf / pi) ~= floor(kot.st.faza / pi) then dzwiek("krok") for _ = 1, 2 do kostka(kot.x - fx * .3, kot.y - fy * .3, .05, ({ PAL.krem, PAL.piasek, PAL.papier })[g:NextInteger(1, 3)], 1.6, .24) end end
		elseif kot.t > 2.6 then
			kot.os = S.mos
			kot.hp, kot.mp, kot.x, kot.y, kot.anim, kot.niet, kot.camx, kot.camy, kot.kx, kot.ky, kot.vx, kot.vy, kot.st = kot.mhp, kot.mmp, kot.x, kot.y, "stoi", 3, nil, nil, 0, 0, 0, 0, K.nowy()
			naStart(true)
			K.krok(kot.st, dt, { v = 0, skret = 0, przysp = 0, glowa = 0 })
		else
			rusz(kot, kot.kx * dt, kot.ky * dt)
			local h = math.exp(-5 * dt) kot.kx *= h kot.ky *= h
			K.krok(kot.st, dt, { v = 0, skret = 0, przysp = 0, glowa = 0, pada = kot.t })
			if kot.t > 1.45 and not kot.puf then kot.puf = true for _ = 1, 26 do kostka(kot.x, kot.y, .8, ({ PAL.rudy, PAL.kamizelka, PAL.krem, PAL.czer })[g:NextInteger(1, 4)], 6) end end
		end
		if kot.hp > 0 then kot.puf = false end
		-- reszta świata
		local gosp = Ra.gosp and not Ra.czeka
		for i, w in wrogowie do
			if gosp or w.typ == "kulka" then ruchWroga(w, dt) else Ra.kukla(w, dt) end -- kłębki do ćwiczeń każdy ma własne
			if w.el then El.wszedzie(w, dt) end
			-- ciała się nie przenikają: golem odpycha kotka, kotek odpycha królika
			if zyje(w) and kot.hp > 0 and w.z < .8 and not (w.bt and (w.stan == "gryzie" or w.stan == "szarza")) and kot.anim ~= "zryw" and kot.zz < .5 and not (kot.anim == "skill" and kot.sid == "szarza") then
				local dx, dy = kot.x - w.x, kot.y - w.y
				local d, mi = math.sqrt(dx * dx + dy * dy), w.r + ((w.typ == "golem" or w.bt and w.bt.dud) and .75 or .25)
				if d < mi then
					if d < .05 then dx, dy, d = .1, 0, .1 end
					local p = (mi - d) * min(1, dt * 18)
					if w.typ == "golem" or w.bt and w.bt.dud then rusz(kot, dx / d * p, dy / d * p) else rusz(w, -dx / d * p, -dy / d * p) end
				end
			end
			for j = i + 1, gosp and #wrogowie or 0 do
				local v = wrogowie[j]
				if zyje(w) and zyje(v) then
					local dx, dy = v.x - w.x, v.y - w.y
					local d, mi = math.sqrt(dx * dx + dy * dy), w.r + v.r
					if d < mi and d > .01 and not (w.bt and w.bt.stoi or v.bt and v.bt.stoi) then local p = (mi - d) * .5 * min(1, dt * 12) rusz(v, dx / d * p, dy / d * p) rusz(w, -dx / d * p, -dy / d * p) end
				end
			end
		end
		for _, p in przyj do skacz(p, dt, p.dx, p.dy, false) end
		Cz.krok(dt)
		St.czas(dt)
		Mc.krok(dt)
		Ra.moj()
		Be.krok(dt) require(script.Glosy).krok(dt)
		Ka.wyprawa(dt)
		Mi.krok(dt, czas)
		Ka.krok(dt)
		Pt.krok(dt)
		if not Ty.jest() then Sa.krok(dt) end
		filtr(wrogowie, function(w) return w.hp > 0 or not w.bezl end) -- przywołani znikają na dobre
	end
	Ra.krok(min(dtp, .1)) -- także w czasie stopklatki: inni nie mogą czekać
	filtr(kostki, function(k)
		k.t -= dt k.vz -= 24 * dt k.x += k.vx * dt k.y += k.vy * dt k.z += k.vz * dt
		if k.z < 0 then k.z = 0 k.vz *= -.4 k.vx *= .6 k.vy *= .6 elseif k.vz > 1 or k.vz < -1 then k.r = floor(k.t * 14) % 6 end
		return k.t > 0
	end)
	filtr(krople, function(k)
		k.t += dt k.vz -= 22 * dt k.z = max(0, k.z + k.vz * dt)
		if k.z == 0 and k.vz < -2 then k.vz *= -.45 end
		local dx, dy = kot.x - k.x, kot.y - k.y
		local d = math.sqrt(dx * dx + dy * dy)
		local cenne = k.typ == "exp" or k.typ == "zl" -- te przylatują zawsze, reszta tylko z bliska
		if k.t < .5 then rusz(k, k.vx * dt, k.vy * dt)
		elseif kot.hp > 0 and (cenne or d < 4.5) then
			local v = min(34, 7 + (k.t - .5) * 34) * dt
			k.x += dx / max(d, .01) * min(v, d) k.y += dy / max(d, .01) * min(v, d) k.z = max(k.z, .5)
		end
		if k.t > .5 and d < .9 and kot.hp > 0 then
			if k.typ == "hp" then kot.hp = min(kot.mhp, kot.hp + k.ile) kot.puls = 1 dzwiek("exp", .5, .7)
			elseif k.typ == "mp" then kot.mp = min(kot.mmp, kot.mp + k.ile) kot.pulsm = 1 dzwiek("exp", .5, .8)
			else
				-- seria zbierania brzmi coraz wyżej
				kot.seria = czas - (kot.ostz or -9) < .5 and min((kot.seria or 0) + 1, 14) or 0 kot.ostz = czas
				if k.typ == "zl" then kot.zl += k.ile kot.pulsz = 1 dzwiek("zloto", .8, 1 + kot.seria * .018, .06)
				else kot.exp += k.ile kot.pulse = 1 dzwiek("exp", .55, 1 + kot.seria * .05, .05) while kot.exp >= potrzeba() do awans() end end
			end
			return false
		end
		return cenne or k.t < 14
	end)
	Lu.krok(dt)
	filtr(liczby, function(l) l.w += dt return l.w < (l.dl or .85) end)
	filtr(kregi, function(k) k.t += dt return k.t < (k.dl or .3) end)
	if not O.pilnuj(rysuj, dt) then O.wyslij() end
	-- wolny czas klatki idzie na przygotowanie kolejnych duszków
	local tr = os.clock() - t0
	wolno.sr += (tr - wolno.sr) * .03 -- średni czas rysowania klatki
	O.ileK = wolno.sr > .012 and 70 or 160 -- w tłoku, który i tak wszystko zasłania, mniej okruchów naraz
	-- na wolnym telefonie sama klatka trwa dłużej niż ten limit: kolejka i tak idzie po jednym obrazku co czwartą klatkę, żeby nie rysował się dopiero w walce
	wolno.g += 1
	if nk <= #kolejka and tr >= .009 and not laduje and wolno.g % 4 == 0 then zKolejki() end
	while nk <= #kolejka and os.clock() - t0 < (laduje and .045 or .009) do zKolejki() end
	if laduje then
		-- za ekranem ładowania rysuje się tyle, ile się da: potem gra od razu idzie gładko
		laduje += dt
		local w = (nk - 1) / min(#kolejka, 900)
		if w >= 1 or laduje > 3.5 then laduje = nil postep(1) else postep(.5 + .49 * w) end
	end
	if proba then
		sr += tr ile += 1
		if ile % 20 == 0 then
			local e, n = {}, 0
			for k, v in Po.eq do table.insert(e, k .. "=" .. v.id) end table.sort(e)
			for i = 1, Po.ILE do if Po.plecak[i] then n += 1 end end
			workspace:SetAttribute("Stan", `{O.gdzie} {floor(kot.x * 10) / 10},{floor(kot.y * 10) / 10} mik {MIK.hp.lv}/{MIK.mp.lv} {table.concat(e, " ")} | sterta {gcinfo() // 1024} plecak {n} ziemia {#Lu.lista} punkty {Po.punkty} hp {floor(kot.hp)}/{kot.mhp} oslona {floor(kot.os)}/{S.mos} miks {MIK.hp.n}/{MIK.mp.n} atak {floor(S.amin)}-{floor(S.amax)} pancerz {S.armor} blok {S.blok} {kot.blok and "BLOKUJE" or ""} szyb {S.szyb} tempo {S.tempo} unik {S.unik} luck {S.luck} el {S.el.ogien}/{S.el.zimno}/{S.el.blysk} res {S.res.ogien}/{S.res.zimno}/{S.res.blysk} sloty {S.sloty} {table.concat({ Um.wSlocie(1) or "-", Um.wSlocie(2) or "-", Um.wSlocie(3) or "-", Um.wSlocie(4) or "-", Um.wSlocie(5) or "-" }, ",")} tomy {table.concat(Um.tomy, ",")} zl {kot.zl} strony {Po.otw.rz}/{Po.otw["in"]} anim {kot.anim} {kot.sid} mp {floor(kot.mp)} v {floor(math.sqrt(kot.vx ^ 2 + kot.vy ^ 2) * 10) / 10}`)
			local w = najblizszy(30)
			workspace:SetAttribute("Wrog", w and `{w.typ} hp {floor(w.hp)}/{floor(w.mhp)} ogien {w.og and #w.og.l} zimno {w.zi} prad {w.bk} lod {w.lod} pek {w.lod and w.pek} stun {w.stun}` or "-")
		end
		if ile == 60 then workspace:SetAttribute("MsKlatki", floor(sr / 60 * 10000) / 10) workspace:SetAttribute("Kadr", `{O.FW}x{O.FH} x{O.sk}`) workspace:SetAttribute("Gotowe", `{nk - 1}/{#kolejka}`) sr, ile = 0, 0 end
	end
end)
