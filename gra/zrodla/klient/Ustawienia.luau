--!native
--!optimize 2
-- Ustawienia: głośność muzyki i efektów, trzęsienie ekranu, powrót do bazy strefy (zaułek albo obóz) z każdej krainy i ściąga ze sterowaniem. Okno w Panele.luau, zapis w Ka.st.ust.
local PAL = require(script.Parent.Paleta)
local R, O, Sf = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Strefy)
local J = O.J
local floor, max, min = math.floor, math.max, math.min
local c = O.c
local INK, PAP = R.INK, R.PAP
local Us = { muz = 7, efe = 8, trz = true, raz = true, pl = false, wersja = 0 } -- głośność 0..10
local H, X = nil, nil
local MIE = nil -- co daje gra: glosnosc(muz, efe), zapisz(tabela)
function Us.start(h) H = h X = h.X end
local function podaj() if MIE then MIE.glosnosc(Us.muz / 7, Us.efe / 8) MIE.razem(Us.raz) end O.jezyk(Us.pl) end
function Us.gra(m)
	MIE = m
	local q = m.wczytaj()
	if type(q) == "table" then
		Us.muz, Us.efe = math.clamp(floor(tonumber(q.muz) or 7), 0, 10), math.clamp(floor(tonumber(q.efe) or 8), 0, 10)
		Us.trz, Us.raz = q.trz ~= false, q.raz ~= false
		Us.pl = q.pl == true
	end
	podaj()
end
local function zmien(k, v) Us[k] = v Us.wersja += 1 podaj() if MIE then MIE.zapisz({ muz = Us.muz, efe = Us.efe, trz = Us.trz, raz = Us.raz, pl = Us.pl }) end end
local LIN = { { "WASD", "walk" }, { "SPACE", "roll" }, { "1  2", "flasks" }, { "LEFT CLICK", "attack" }, { "RIGHT CLICK", "block" }, { "Q E R F", "skills" } }
local function pozaDomem() return not Sf.wBazie(O.gdzie) end
local function dom() return (Sf.DOM[Sf.strefa(O.gdzie)]:gsub("^THE ", "")) end
-- próby walk (tylko ekipa studia): lista bossów zamiast krain i broń, której każdy cios zabiera stałą część życia bossa, a zwykłego potwora kładzie od razu
Us.moc, Us.bossy = 0, false
local MOC, MOCN = { 1 / 25, 1 / 6 }, { [0] = "WEAPON: NORMAL", "WEAPON: 25 HITS", "WEAPON: 6 HITS" }
local ostM = setmetatable({}, { __mode = "k" }) -- [potwór] = kiedy dostał ostatni taki cios; bez tego deszcz strzał kończyłby walkę w sekundę
function Us.mega(w, cz, czas)
	if Us.moc == 0 or not w.bt or w.tren or (ostM[w] or -9) > czas - .22 then return end
	local s = 0 for _, q in cz do s += q[2] end
	local ma = w.mhp * (w.bt.boss and MOC[Us.moc] or 1)
	if s <= 0 or s >= ma then return end
	ostM[w] = czas
	for _, q in cz do q[2] *= ma / s end
end
function Us.rozloz(p, g)
	local tel = O.FH < 515
	p.w = min(tel and 470 or 380, O.FW - 12)
	local skr_ = nil
	if MIE.lasy then
		-- pokazują się skróty jednej strefy; guzik ZONE przełącza na następną
		Us.strefa = Us.strefa or Sf.strefa(O.gdzie)
		if not Us.bossy and Us.strefa < 2 then Us.strefa = 2 end
		skr_ = {} for _, q in Us.bossy and MIE.bossy or MIE.lasy do if q[3] == Us.strefa then table.insert(skr_, q) end end
	end
	local kol, wys = tel and 4 or 3, tel and 28 or 34 -- skróty ekipy studia do baz, krain i bossów: na telefonie więcej w wierszu, a przycisk trybu próbnego stoi obok powrotu
	local skr = Us.tester and skr_ and (tel and 4 or 42) + (math.ceil(#skr_ / kol) + 1) * wys or 0
	p.sciaga = not tel and not X.dotyk and 424 + skr <= O.FH - 12
	p.h = (p.sciaga and 424 or tel and 254 or 294) + skr
	p.x, p.y = (O.FW - p.w) // 2, max(6, (O.FH - p.h) // 2)
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	local y = 42
	for _, k in { "muz", "efe" } do
		table.insert(p.st, { typ = "gl", id = k, d = -1, x = 122, y = y, w = 34, h = 32 })
		local sz = (p.w - 122 - 34 - 16 - 34 - 8) // 10
		for i = 1, 10 do table.insert(p.st, { typ = "gls", id = k, v = i, x = 160 + (i - 1) * sz, y = y, w = sz, h = 32 }) end
		table.insert(p.st, { typ = "gl", id = k, d = 1, x = 160 + 10 * sz + 4, y = y, w = 34, h = 32 })
		y += 40
	end
	table.insert(p.st, { typ = "trz", x = 160, y = y, w = 90, h = 32 })
	-- język napisów: na telefonie obok trzęsienia ekranu, bo tam brakuje wysokości
	local jx, jw = tel and 262 or 160, tel and min(98, (p.w - 280) // 2) or 100
	for i = 0, 1 do table.insert(p.st, { typ = "jez", v = i == 1, x = jx + i * (jw + 5), y = tel and y or y + 80, w = jw, h = 32 }) end
	y += 40
	table.insert(p.st, { typ = "raz", x = 160, y = y, w = 90, h = 32 })
	y += tel and 42 or 82
	table.insert(p.st, { typ = "dom", x = 14, y = y, w = p.w - 28, h = 36 })
	if Us.tester then -- tylko dla ekipy studia
		if tel then p.st[#p.st].w = p.w // 2 - 17 else y += 42 end
		table.insert(p.st, { typ = "test", x = tel and p.w // 2 + 3 or 14, y = y, w = tel and p.w // 2 - 17 or p.w - 28, h = 36 })
		local s = (p.w - 28 + 6) // kol
		local s2 = (p.w - 28 + 6) // 3
		table.insert(p.st, { typ = "lista", x = 14, y = y + 40, w = s2 - 6, h = wys - 4 })
		table.insert(p.st, { typ = "zona", x = 14 + s2, y = y + 40, w = s2 - 6, h = wys - 4 })
		table.insert(p.st, { typ = "moc", x = 14 + 2 * s2, y = y + 40, w = s2 - 6, h = wys - 4 })
		y += wys
		for nr, q in skr_ do local i = kol == 3 and not Us.bossy and nr > 1 and nr + 2 or nr table.insert(p.st, { -- baza stoi sama, pod nią wiersz na krainę
			 typ = Us.bossy and "boss" or "skok", id = q[1], n = q[2], x = 14 + (i - 1) % kol * s, y = y + 40 + (i - 1) // kol * wys, w = s - 6, h = wys - 4 }) end
		y += math.ceil(#skr_ / kol) * wys
	end
	p.dol = y + 46
end
function Us.klucz() return `{pozaDomem()}{dom()}{O.gdzie}{Us.bossy}{Us.strefa}` end
function Us.kluczR() return tostring(Us.wersja) end
function Us.wcisk(s, prawy)
	if s.typ == "gl" then zmien(s.id, math.clamp(Us[s.id] + s.d, 0, 10)) X.dzwiek("klik") return true
	elseif s.typ == "gls" then zmien(s.id, s.v) X.dzwiek("klik") return true
	elseif s.typ == "trz" then zmien("trz", not Us.trz) X.dzwiek("klik") return true
	elseif s.typ == "raz" then zmien("raz", not Us.raz) X.dzwiek("klik") return true
	elseif s.typ == "jez" then zmien("pl", s.v) X.dzwiek("klik") return true
	elseif s.typ == "dom" then if pozaDomem() then X.podroz(Sf.baza(O.gdzie)) else X.dzwiek("nie") end return true
	elseif s.typ == "test" then if not Us.wTescie then Us.wTescie = true Us.wersja += 1 MIE.test() else X.dzwiek("nie") end return true
	elseif s.typ == "lista" then Us.bossy = not Us.bossy Us.wersja += 1 X.dzwiek("klik") return true
	elseif s.typ == "zona" then Us.strefa = (Us.strefa or 1) % #Sf.L + 1 Us.wersja += 1 X.dzwiek("klik") return true
	elseif s.typ == "moc" then Us.moc = (Us.moc + 1) % 3 Us.wersja += 1 X.dzwiek("klik") return true
	elseif s.typ == "boss" then if MIE.boss(s.id) then Us.wTescie = true Us.wersja += 1 else X.dzwiek("nie") end return true
	elseif s.typ == "skok" then if s.id ~= O.gdzie and MIE.skok(s.id) then Us.wTescie = true Us.wersja += 1 else X.dzwiek("nie") end return true end
	return false
end
-- nazwa, która się nie mieści, zostaje z numerem poziomu i ostatnim słowem
local function krotko(n, w) if O.szer(n) <= w then return n end local a = (n:match("^%d%-%d ") or "") .. n:match("%S+$") return O.szer(a) <= w and a or n:match("%S+$") end
local function guzik(s, t, kol, k)
	local f = R.farba(kol)
	O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
	k = k or 2
	while k > 1 and O.dlN(O.J.t(t), k) > s.w - 6 do k -= 1 end -- długi napis dostaje mniejsze litery
	O.napisSr(t, s.x + s.w // 2, s.y + s.h // 2 - 1, PAP, k)
end
function Us.rys(p)
	H.ramka(p.w, p.h, "SETTINGS", PAL.niebc)
	local y = 42
	for _, q in { { "Music" }, { "Effects" }, { "Screen shake" }, { "Play together" }, O.FH >= 515 and { "Language" } or nil } do O.tekst(q[1], 16, y + 11, INK) y += 40 end
	for _, s in p.st do
		if s.typ == "gl" then guzik(s, s.d < 0 and "-" or "+", PAL.guzik, 3)
		elseif s.typ == "gls" then
			local jest = s.v <= Us[s.id]
			O.owal(s.x + 1, s.y + 4, s.w - 2, 24, 3, INK) O.owal(s.x + 3, s.y + 6, s.w - 6, 20, 0, jest and c(s.id == "muz" and PAL.ziel or PAL.zloto) or c(PAL.slot))
		elseif s.typ == "trz" then guzik(s, Us.trz and "ON" or "OFF", Us.trz and PAL.ziel or PAL.szary)
		elseif s.typ == "raz" then guzik(s, Us.raz and "ON" or "SOLO", Us.raz and PAL.ziel or PAL.szary) O.tekst(Us.raz and "up to 4 cats" or "just you", s.x + s.w + 10, s.y + 11, INK)
		elseif s.typ == "jez" then guzik(s, s.v and "POLSKI" or "ENGLISH", s.v == Us.pl and PAL.ziel or PAL.szary, s.w < 90 and 1 or 2)
		elseif s.typ == "dom" then guzik(s, (pozaDomem() and "BACK TO THE " or "YOU ARE IN THE ") .. dom(), pozaDomem() and PAL.czer or PAL.szary, s.w < 300 and 2 or 3)
		elseif s.typ == "test" then guzik(s, Us.wTescie and (s.w < 300 and "TEST: NOT SAVED" or "TEST MODE: NOTHING IS SAVED") or s.w < 300 and "OPEN ALL LANDS" or "STUDIO TEAM: OPEN ALL LANDS", Us.wTescie and PAL.szary or PAL.fiolet, 2)
		elseif s.typ == "skok" then guzik(s, "", s.id == O.gdzie and PAL.szary or PAL.fiolet) local n = O.J.t(s.n) O.tekst(krotko(n, s.w - 10), s.x + s.w // 2, s.y + s.h // 2 - 6, PAP, 1)
		elseif s.typ == "boss" then guzik(s, "", PAL.czer) local n = O.J.t(s.n):match("^[^,]+") O.tekst(krotko(n, s.w - 10), s.x + s.w // 2, s.y + s.h // 2 - 6, PAP, 1)
		elseif s.typ == "zona" then guzik(s, `ZONE {Us.strefa or 1}`, PAL.guzik)
		elseif s.typ == "lista" then guzik(s, Us.bossy and "SHOW LANDS" or "SHOW BOSSES", Us.bossy and PAL.fiolet or PAL.czer)
		elseif s.typ == "moc" then guzik(s, MOCN[Us.moc], Us.moc == 0 and PAL.szary or PAL.zlotoc) end
	end
	-- ściąga ze sterowaniem, tylko tam, gdzie jest klawiatura i miejsce
	if p.sciaga then
		O.napis("CONTROLS", 16, p.dol, PAP, 2, true)
		for i, q in LIN do
			local yy = p.dol + 22 + (i - 1) % 3 * 20
			local xx = i > 3 and 160 or 16
			O.tekst(q[1], xx, yy, c(PAL.czerc)) O.tekst(q[2], xx + (i > 3 and 102 or J.pl and 61 or 58), yy, INK)
		end
		local xx = 16
		for i, q in { { "TAB", "bag" }, { "C", "stats" }, { "B", "skills" }, { "K", "tree" } } do
			O.tekst(q[1], xx, p.dol + 82, c(PAL.czerc)) xx += i == 1 and 58 or O.szer(q[1]) + 5
			O.tekst(q[2], xx, p.dol + 82, INK) xx += O.szer(q[2]) + (J.pl and 9 or 15)
		end
		O.tekst("T", 16, p.dol + 102, c(PAL.czerc)) O.tekst("cat door to your base and back", 74, p.dol + 102, INK)
	end
end
function Us.karta(s, p)
	if s.typ == "gl" or s.typ == "trz" or s.typ == "raz" or s.typ == "jez" or s.typ == "dom" or s.typ == "test" or s.typ == "skok" or s.typ == "boss" or s.typ == "lista" or s.typ == "moc" or s.typ == "zona" then O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, PAP) end
end
-- mały przycisk z zębatką obok serc
function Us.gdziePrzycisk(g) return 3 * O.serceW + 12, g + 6 end
Us.BOK = 34
function Us.przycisk(g, otw, nad)
	local x, y = Us.gdziePrzycisk(g)
	local b = Us.BOK
	O.zPamieci("zebatka", `{otw}{nad}`, b, b, x, y, function()
		local f = R.farba(PAL.niebc)
		O.owal(0, 0, b, b, 7, nad and c(PAL.zloto) or INK) O.owal(2, 2, b - 4, b - 4, 5, function(_, r) return r < 2 and f[1] or r > b - 10 and f[4] or f[2] end)
		local s = b / 2 - .5
		O.wz(0, 0, b, b, function(q, r)
			local dx, dy = q - s, r - s
			local d, a = math.sqrt(dx * dx + dy * dy), math.atan2(dy, dx)
			local z = 7.6 + (math.cos(a * 8) > .1 and 3 or 0)
			return d < z and d > 3.4 and PAP or d < z + 1.6 and d > 2 and INK or nil
		end)
	end)
end
return Us
