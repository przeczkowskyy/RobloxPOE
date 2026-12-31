-- okna, część 4 z 4: każde okno, każda zakładka i każdy element pod myszą
local CZESC = 4
-- systematycznie: każde okno, każda zakładka, każdy element pod myszą; wypisuje wszystkie różne błędy
local Ks = require(X.Ksiegi)
local PAN = Pa.PAN_()
local BL, ileB, kl_, gdzie_ = {}, 0, 0, "start"
local ost = os.clock()
local function krok(n)
	for _ = 1, n or 1 do
		local ok, co = xpcall(_krok, debug.traceback, 1 / 60) kl_ += 1
		if not ok then local a = co:split("\n") local naz = a[1]:gsub(".*Kopia%.", "") if not BL[naz] then BL[naz] = gdzie_ .. " << " .. ((a[2] or "") .. (a[3] or "") .. (a[4] or "")):gsub("ServerStorage%.ProbaX%d*%.Kopia%.", ""):gsub("%s+", " ") ileB += 1 end end
		if os.clock() - ost > .15 then task.wait() ost = os.clock() end
	end
end
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = true palec = dotyk and { x, y } or nil end
local function klik(x, y, pr) mysza(x, y) Pa.wcisk(x, y, pr) krok() Pa.pusc(x, y) krok() end
local function srodek(p, s) return p.x + s.x + s.w / 2, p.y + s.y + s.h / 2 end
local function otw(n) if not PAN[n].otw then Pa.przelacz(n) end krok(14) end
local function wszystko(n, opis)
	local p = PAN[n]
	for i = 1, #p.st do local s = p.st[i] if s then gdzie_ = `{n} {opis} {s.typ} {tostring(s.id)}` mysza(srodek(p, s)) krok(1) end end
end
kot.awans = 9 krok(3)
local BR = { miecz = "miecz", luk = "luk", rozdzka = "rozdzka" }
for id, d in Rz.B do if d.typ and BR[d.typ] then BR[d.typ] = id end end
local function bron(t) Po.eq.bron1 = Rz.nowy(BR[t], 3) Po.licz() end
local lic = {}
-- 1. umiejętności: nic nie umie i wszystko umie, z każdą bronią
if CZESC == 1 then
	for _, st in { 0, 1 } do
		for i, b in { "miecz", "luk", "rozdzka" } do
			if st == 1 or i == 1 then
				bron(b)
				if st == 1 then local j = i for _, l in Um.KOL do for _, id in l do j = j % 10 + 1 Um.zna[id] = max(j, Um.L[id].od) end end Um.wersja += 1 end
				otw("um")
				for _, tab in { "miecz", "luk", "rozdzka" } do
					local p = PAN.um
					for _, s in p.st do if s.typ == "zak" and s.id == tab then gdzie_ = "klik zakladka " .. tab klik(srodek(p, s)) break end end
					assert(p.tab == tab, "zakladka " .. tab .. " sie nie otwiera")
					wszystko("um", `{b} {tab} {st}`) lic.um = (lic.um or 0) + #p.st
					if tab == "luk" and b == "miecz" and st == 0 then kl(0, 0, O.FW, O.FH) end
				end
			end
		end
	end
	Pa.przelacz("um") krok(14)
end
if CZESC == 3 then
	kot.lvl, Po.lvl = 40, 40 -- od podziału tomów na poziomy słabszy kotek nie otworzy wyższych
	-- 2. tomy: każdy poziom, każda zakładka
	for lv = 1, 10 do
		table.clear(Um.tomy) table.insert(Um.tomy, lv) if lv % 2 == 0 then table.clear(Um.zna) end Um.wersja += 1
		otw("um") gdzie_ = "otwieram tom " .. lv
		Ks.otworz(1) local n = 0 while not PAN.tom.otw and n < 400 do krok(1) n += 1 end krok(24)
		if not PAN.tom.otw then BL[`tom {lv} nie otwarty`] = `{kot.anim} hp {kot.hp} um {PAN.um.otw} zaj {Ks.zajety()} klatek {n}` ileB += 1 break end
		for _, tab in { "miecz", "luk", "rozdzka" } do
			for _, s in PAN.tom.st do if s.typ == "zak" and s.id == tab then klik(srodek(PAN.tom, s)) break end end
			krok(14) wszystko("tom", `lv{lv} {tab}`) lic.tom = (lic.tom or 0) + #PAN.tom.st
		end
		Ks.zamknij() krok(26)
	end
	for _, n in { "um", "tom" } do if PAN[n].otw then Pa.przelacz(n) end end krok(14)
end
-- 3. plecak: każdy przedmiot w każdej rzadkości, wszystkie strony
if CZESC == 2 then
	Po.STRONY.rz, Po.otw.rz, Po.otw["in"] = 5, 5, 2
	table.clear(Po.plecak) table.clear(Po.inne)
	local i, j = 0, 0
	local ids = {} for id in Rz.B do table.insert(ids, id) end table.sort(ids)
	for k, id in ids do for e = 0, i < 90 - #ids + k and 1 or 0 do local jak = (k + e) % 4 + 1 i += 1 if i <= 90 then local ok, it = pcall(Rz.nowy, id, jak) if ok and it then if jak == 4 and i % 3 == 0 then pcall(Rz.tecza, it) end if jak == 3 and i % 2 == 0 then pcall(Rz.chaos, it, ({ "moc", "zmiana", "pieczec", "klatwa" })[i % 4 + 1]) end Po.plecak[i] = it end end end end
	local wl = {} for id in Rz.W do table.insert(wl, id) end table.sort(wl)
	for _, id in wl do local ok, it = pcall(Rz.nowy, id) if ok and it then j += 1 it.ile = j % 4 == 0 and 20 or 3 Po.inne[j] = it end end
	Po.wersja += 1 Po.licz()
	otw("ekw")
	for _, tab in { "rz", "in" } do
		for _, s in PAN.ekw.st do if s.typ == "zakl" and s.id == tab then klik(srodek(PAN.ekw, s)) break end end
		for str = 1, Po.STRONY[tab] do
			for _, s in PAN.ekw.st do if s.typ == "nrs" and s.id == str then klik(srodek(PAN.ekw, s)) break end end
			krok(2) wszystko("ekw", `{tab}{str}`) lic.ekw = (lic.ekw or 0) + #PAN.ekw.st
		end
	end
	Pa.przelacz("ekw") krok(14)
	-- 4. okno postaci i 5. każdy heks drzewka, bez klasy i z klasą
	otw("postac") wszystko("postac", "") lic.postac = #PAN.postac.st kl(0, 0, O.FW, O.FH) Pa.przelacz("postac") krok(14)
	otw("drzewo") krok(30) wszystko("drzewo", "przyciski")
	local p = PAN.drzewo
	for i = 1, #p.wz do local s = p.wz[i] gdzie_ = "heks " .. i p.ox, p.oy, p.cx, p.cy = s.hx, s.hy, s.hx, s.hy mysza(p.x + p.vx + p.vw / 2 + s.hx - p.ox, p.y + p.vy + p.vh / 2 + s.hy - p.oy) krok(1) end
	lic.heksy = #p.wz
	Pa.przelacz("drzewo") krok(14)
end
-- 6. zaułek: skrytka, oba sklepy i mapa; przeciąganie z każdego rodzaju miejsca na każdy inny
if CZESC == 4 then
	local Ta = require(X.Targ)
	local function el(n, t, id) for _, s in PAN[n].st do if s.typ == t and (id == nil or s.id == id) then return s end end end
	local function ile() local n = 0 for _, l in { Po.plecak, Po.inne, Po.skrytka, Po.eq } do for _, it in l do n += it.ile or 1 end end return n end
	kot.x, kot.y, kot.zl = -4, -3, 1e6 krok(3)
	local ids = {} for id in Rz.B do table.insert(ids, id) end table.sort(ids)
	local wl = {} for id in Rz.W do if Rz.ikona({ id = id }) then table.insert(wl, id) end end table.sort(wl)
	Po.otwS = 5
	for i = 1, 60 do Po.skrytka[i * 5] = i % 4 == 0 and Rz.nowy(wl[i // 4 % #wl + 1], 5) or Rz.nowy(ids[i % #ids + 1], i % 4 + 1) end
	for i = 1, 12 do Po.plecak[i] = Rz.nowy(ids[i], i % 4 + 1) end
	for i = 1, #wl do Po.inne[i] = Rz.nowy(wl[i], 3) end Po.wersja += 1
	Pa.otworz("skryt") krok(14)
	for t = 1, Po.ZAKS do local s = el("skryt", "stz", t) gdzie_ = "skryt zakladka " .. t klik(srodek(PAN.skryt, s)) assert(PAN.skryt.tab == t, "skrytka zakladka") for str = 1, PAN.skryt.stron do wszystko("skryt", t .. "/" .. str) if PAN.skryt.stron > 1 then klik(srodek(PAN.skryt, el("skryt", "sts", 1))) end end lic.skryt = (lic.skryt or 0) + #PAN.skryt.st end
	klik(srodek(PAN.skryt, el("skryt", "stz", 1)))
	local n0, ciagow = ile(), 0
	-- skąd i dokąd: pełne i puste miejsca, zakładki, poza oknem
	local function miejsca()
		local l = {}
		for _, n in { "skryt", "ekw" } do if PAN[n].otw then local byl = {} for _, s in PAN[n].st do
			local it = s.typ == "st" and Po.skrytka[s.id] or s.typ == "pl" and Po.plecak[s.id] or s.typ == "in" and Po.inne[s.id] or s.typ == "eq" and Po.eq[s.id]
			local k = s.typ .. (it and (it.ile and "w" or "p") or "0") .. (s.typ == "eq" and s.id or "")
			if not byl[k] then byl[k] = true table.insert(l, { n, s.typ, s.id, it ~= nil and it ~= false, k }) end
		end end end
		return l
	end
	for _, tab in { "rz", "in" } do
		PAN.ekw.tab = tab krok(2) Pa.zamknij("skryt") krok(14) Pa.otworz("skryt") krok(14)
		for _, a in miejsca() do if a[4] then for _, b in miejsca() do
			local s1, s2 = el(a[1], a[2], a[3]), el(b[1], b[2], b[3])
			if s1 and s2 and not (b[2] == "x") and b[2] ~= "kup" and os.clock() - ost < 1e9 then
				gdzie_ = `ciagne {a[5]} -> {b[5]}`
				local x, y = srodek(PAN[a[1]], s1) local x2, y2 = srodek(PAN[b[1]], s2)
				mysza(x, y) krok() Pa.wcisk(x, y) for i = 1, 3 do mysza(x + (x2 - x) * i / 3, y + (y2 - y) * i / 3) krok() end Pa.pusc(x2, y2) krok(2) ciagow += 1
				local n1 = ile() if n1 ~= n0 then BL[`rzeczy {n0} -> {n1} po {gdzie_}`] = "" ileB += 1 n0 = n1 end
				if not PAN.skryt.otw then Pa.otworz("skryt") krok(14) end
			end
		end end end
	end
	lic.ciagow = ciagow
	kl(0, 0, O.FW, O.FH)
	Pa.zamknijWszystko() krok(14) table.clear(Po.plecak) Po.wersja += 1
	for _, k in { "sklep", "zaklinacz" } do
		if k == "zaklinacz" then kot.x, kot.y = 5.8, -9.8 end
		Ta.kto = k Pa.otworz("targ") krok(14)
		for _, z in table.clone(PAN.targ.st) do if z.typ == "tz" then table.clear(Po.plecak) table.clear(Po.inne) Po.wersja += 1
			klik(srodek(PAN.targ, el("targ", "tz", z.id))) assert(Ta.zakladka() == z.id, "targ zakladka") krok(2) wszystko("targ", k .. " " .. z.id) lic.targ = (lic.targ or 0) + #PAN.targ.st
			for i = 1, #Ta.oferty() do gdzie_ = `kupuje {z.id} {i}` local zl, n = kot.zl, ile() klik(srodek(PAN.targ, el("targ", "cena", i))) krok(2) local d = zl - kot.zl if d ~= Ta.oferty()[i].cena then BL[`{gdzie_}: zaplacone {d} cena {Ta.oferty()[i].cena}`] = "" ileB += 1 end if z.id ~= "mik" and z.id ~= "tomy" and ile() ~= n + 1 then BL[gdzie_ .. " bez rzeczy"] = "" ileB += 1 end klik(srodek(PAN.targ, el("targ", "cena", i))) end
			wszystko("targ", k .. " kupione " .. z.id)
		end end
		Pa.zamknij("targ") krok(14)
	end
	lic.zloto = kot.zl
	kot.x, kot.y = 17.2, 7.4 Pa.otworz("quest") krok(20) for _ = 1, 3 do wszystko("quest", "") end lic.quest = #PAN.quest.st Pa.zamknij("quest") krok(14)
	kot.x, kot.y = 17, 13.6 Pa.otworz("mapa") krok(20) wszystko("mapa", "") lic.mapa = #PAN.mapa.st
end
if #arkusz == 0 then kl(0, 0, O.FW, O.FH) end
local w, li = {}, {} for k, v in BL do table.insert(w, k .. " @ " .. v) end for k, v in lic do table.insert(li, k .. "=" .. v) end table.sort(li)
dane_ = `BLEDY {ileB} | klatek {kl_} | {table.concat(li, " ")} | {table.concat(w, " ### ")}`
return gotowe(1)
