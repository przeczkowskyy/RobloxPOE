--!native
--!optimize 2
-- Ślad: co teraz zrobić i w którą stronę iść. Kanały są dalszym ciągiem nauki, więc prowadzi tam krok po kroku: tabliczka pod sercami i strzałka krążąca wokół kotka.
-- Niczego nie zapisuje: następny cel wynika z tego, co gracz już zrobił (Kampania.luau trzyma to w Ka.st), dlatego nie da się na nim utknąć.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Po, Be, Mi, Ka = require(script.Parent.Postac), require(script.Parent.Bestie), require(script.Parent.Miejsca), require(script.Parent.Kampania)
local floor, max, min, sqrt, sin, cos, pi = math.floor, math.max, math.min, math.sqrt, math.sin, math.cos, math.pi
local c = O.c
local INK, PAP = R.INK, R.PAP
local Sl = { cel = nil, nowy = 9 } -- cel = { id, t, d, x, y, z }; nowy = jak dawno się zmienił
local G, kot = nil, nil
function Sl.start(x) G = x kot = x.kot end

local BRAMA = { 17, 15.5 }
-- d = dlaczego i jak; na poziomach bez wpisu wystarcza sam cel
local BOSS = {
	kopacz = "Watch which molehill shakes. Roll over the fuse before the barrel blows!",
	szlamkrol = "He flies to the spot his arm sticks to. Get out of that line!",
	krol = "Red marks mean pain: roll out of them. Cheese from above? Stand in a hole.",
	brutus = "Caught on his chain? Roll twice. If it misses, he is the one on the leash.",
	racco = "He slips behind your back before he swings. Stay out of the searchlights!",
	magnus = "Blue pulls you in, red throws scrap at you. Roll away before the magnet drops!",
	clanks = "He jumps like a chess knight and hits in a cross. Stand on the slant.",
	faraon = "Keep moving when he taps his staff. Cursed? Run to him and give it back.",
	trex = "Hit his skull away and he runs after it. Lure him into his own amber.",
}
local RZECZ = { kanal2 = "Follow the green water to the east side.", zlom1 = "Go north, past the cars. Mind the crows.", zlom2 = "Search the south-west yard. Let the presses squash your enemies.", zlom3 = "Search the north-east yard. Drones pull you in, so roll sideways.", muzeum1 = "Search the side halls. The swords fly straight: step aside.", muzeum2 = "Look for a golden glow. Roll to tear off bandages.", muzeum3 = "The raptors play fetch with it. Search the far halls." }
local Las, Sf = require(script.Parent.Las), require(script.Parent.Strefy)
for _, n in Las.N do local k = Las.L[n] if k.BOSS then BOSS[k.BOSS] = BOSS[k.BOSS] or k.RADA end RZECZ[n] = k.RADAK end -- podpowiedzi z plików krain
local function najblizszy(l, f)
	local b, bd = nil, 1e9
	for _, q in l do if f(q) then local d = (q.x - kot.x) ^ 2 + (q.y - kot.y) ^ 2 if d < bd then b, bd = q, d end end end
	return b
end
local function kupiec() for _, o in Mi.OB.zaulek do if o.id == "sklep" then return o end end end
-- pierwszy otwarty szlak w lesie, na którym boss jeszcze stoi
local function szlak() for _, n in Las.N do if not Ka.st.mini[n] and not Ka.zamek(n) then return n end end end
-- pokonany główny boss strefy: dziadek ma do opowiedzenia, co dalej (komiks)
local function mog(x, y) local q = Sl.komiks and Sl.komiks() return q and { id = "komiks" .. q.id, t = "TELL GRANDPA THE NEWS", d = q.d, x = x, y = y, z = 4 } or nil end
local function wZaulku()
	local s, Zl = Ka.st, Sl.zl
	if s.lek ~= 2 then return { id = "mog", t = "TALK TO GRANDPA MOG", d = "The old cat with the green hat. He knows how to fight.", x = 24.6, y = -16.6, z = 4 } end
	local k = Zl and Zl.celB() or mog(24.6, -16.6) or Sl.dalej and Sl.dalej(BRAMA[1], BRAMA[2])
	if k then return k end
	if s.krol > 0 and not s.podz then return { id = "mog2", t = "TELL GRANDPA THE NEWS", d = "The Rat King is beaten! Old Mog will want to hear it.", x = 24.6, y = -16.6, z = 4 } end
	k = Zl and Zl.celB(true)
	if k then return k end
	local ile = 0
	for _ in Po.plecak do ile += 1 end
	if s.wszedl and not s.sprz and ile > 3 then local o = kupiec() if o then return { id = "sklep", t = "SELL WHAT YOU DON'T NEED", d = "The SHOPKEEPER buys everything. Open his SELL tab.", x = o.st[1], y = o.st[2], z = 4 } end end
	if s.krol < 1 then return { id = "taxi", t = "TAKE THE TAXI", d = s.wszedl and "The RAT KING still waits under the city." or "Walk under the big sign. First stop: the SEWERS.", x = BRAMA[1], y = BRAMA[2], z = 3 } end
	for _, k in { { "zlom1", "magnus", "JUNKYARD" }, { "muzeum1", "trex", "MUSEUM" } } do
		if Ka.POZ[k[1]] and (s[k[2]] or 0) < 1 and not Ka.zamek(k[1]) then return { id = "taxi" .. k[1], t = `GO TO THE {k[3]}`, d = "Take the taxi at the big gate. A new land is open!", x = BRAMA[1], y = BRAMA[2], z = 3 } end
	end
	-- miasto uratowane: pora do następnej strefy
	if (s.trex or 0) > 0 and szlak() then return { id = "strefa2", t = `GO TO {Sf.L[Sf.strefa(szlak())].n}`, d = Sf.strefa(szlak()) > 2 and `{Sf.DOM[Sf.strefa(szlak())]:sub(1, 1)}{Sf.DOM[Sf.strefa(szlak())]:sub(2):lower()} {Sf.strefa(szlak()) == 5 and "are" or "is"} waiting. Take the taxi at the big gate.` or (s.las or 1) > 1 and "The camp fire is still warm. Take the taxi at the big gate." or "The road to the woods is open! Take the taxi at the big gate.", x = BRAMA[1], y = BRAMA[2], z = 3 } end
	return nil
end
-- obóz: wybór następnego szlaku na mapie przy leśnym łuku
local function wObozie()
	local kar = O.gdzie == "karawan"
	local dz = Mi.BAZY[O.gdzie] and Mi.BAZY[O.gdzie].DZIAD
	local br = nil for _, o in Mi.OB[O.gdzie] or {} do if o.okno == "mapa" then br = o end end
	local k = Sl.zl and Sl.zl.celB() or mog(dz and dz.st[1] or kar and -7.4 or -7.2, dz and dz.st[2] or kar and -7.6 or -7.4) or br and Sl.dalej and Sl.dalej(br.x, br.y - .3) or Sl.zl and Sl.zl.celB(true)
	if k then return k end
	local n = szlak()
	if not n then return nil end
	local dalej = Sf.strefa(n) ~= Sf.strefa(O.gdzie) and Sf.L[Sf.strefa(n)].n
	for _, o in Mi.OB[O.gdzie] or {} do if o.okno == "mapa" then return { id = "szlak" .. n, t = dalej and `GO TO {dalej}` or kar and "PICK THE NEXT PLACE" or "PICK THE NEXT TRAIL", d = `{kar and "Hop into the wagon" or "Walk under the arch"}. Next stop: {Ka.POZ[n].n}.`, x = o.x, y = o.y - .3, z = 3 } end end
	return nil
end
local function wKrainie(n)
	local s, p, m = Ka.st, Ka.POZ[n], Ka.MOWA[n]
	local ob = Ka.rzeczy(n)
	local st = m and Ka.stan(n)
	if p.nora then -- sekretne miejsce: najpierw skrzynia, potem do wyjścia
		local o = najblizszy(ob, function(q) return q.skrz and not q.otw end)
		if o then return { id = n .. "skrz", t = "FIND THE HIDDEN CHEST", d = "Somebody hid it here for a reason. Watch out for the guards!", x = o.x, y = o.y - 1.6, z = 2 } end
		local x, y = Ka.punkt(n, "S")
		return { id = n .. "dom", t = "CLIMB BACK OUT", d = "You found everything. Go back the way you came.", x = x, y = y, z = 4 }
	end
	local pomaga = n:sub(1, 5) == "kanal" -- w pierwszej krainie strzałka prowadzi zawsze, dalej tylko do miejsc, które gracz już widział
	local function cel(id, t, d, x, y, z) return { id = n .. id, t = t, d = d, x = x, y = y, z = z, pomaga = pomaga } end
	if m and st == "nowe" or st == "gotowe" then
		local x, y = Ka.punkt(n, "Q")
		if st == "nowe" then return cel("q1", `TALK TO {m.n}`, p.las and "Someone out here needs help, and helpers get paid." or "Someone down here needs help, and helpers get paid.", x + 1.2, y - 1.8, 4) end
		return cel("q3", `GO BACK TO {m.n}`, "Done! Go and take your reward.", x + 1.2, y - 1.8, 4)
	end
	if n == "kanal1" and not s.mini[n] then
		-- skrzynia: jedna, żeby gracz wiedział, że warto do nich zaglądać
		local jest = false
		for _ in s.skrz do jest = true end
		if (s.gn or 0) > 0 and not jest then local o = najblizszy(ob, function(q) return q.skrz and not q.otw and not q.uk end) if o then return cel("skrz", "OPEN A CHEST", "Dead ends hide chests. Walk into one to open it.", o.x, o.y - 1.6, 2) end end
	end
	if m and st == "ma" then
		if m.rzecz then local x, y = Ka.punkt(n, "k") if x then return cel("q2", `FIND {m.rzecz.tab}`, RZECZ[n], x, y, 2) end
		elseif n == "kanal1" then
			local w = najblizszy(G.wrogowie, function(q) return q.typ == "gniazdo" and q.hp > 0 end)
			if w then return cel("gn" .. m.ile(), `SMASH THE NESTS  {m.ile()}/{m.trzeba}`, "A nest spits out rats until you smash it. It hides an item!", w.x, w.y, 3) end
		end
	end
	local zl = Sl.zl and Sl.zl.cel(n) -- robota dla kota z obozu
	if zl then return zl end
	if not s.mini[n] then
		local x, y = Ka.punkt(n, "B")
		if not x then x, y = Ka.punkt(n, "M") end
		if not x then return nil end
		-- po drodze: mur, który tylko udaje mur (raz, na drugim poziomie, bo stary rybak o nim mówi)
		if n == "kanal2" and not s.murek then local o = najblizszy(ob, function(q) return q.mur and not q.nie end) if o then return cel("mur", "A WALL THAT SOUNDS HOLLOW", "Finn told you about it. Hit the cracked wall three times!", o.x - 2.5, o.y, 3) end end
		return cel("boss", `BEAT {Be.T[p.mini].n}`, BOSS[p.mini], x, y, 4)
	end
	if p.dalej then local x, y = Ka.punkt(n, "X") return cel("X", Ka.dalejN(n), p.muz and "The next hall is open. Stronger exhibits, better loot." or p.zlom and "The next yard is open. Heavier scrap, better loot." or "The way down is open. New floor, better loot.", x, y - 2, 3) end
	local o = najblizszy(ob, function(q) return q.boss and not q.otw end)
	if o then return cel("skarb", `OPEN {o.tab or "THE HOARD"}`, "The best loot in the whole land sits in that chest!", o.x, o.y - 2, 3) end
	local x, y = Ka.punkt(n, Ka.lina[n] and "B" or "S")
	if not x then x, y = Ka.punkt(n, "M") end
	if not x then return nil end
	if Ka.lina[n] then x += 5 y += 4 end
	-- za pokonanym bossem poziomu czeka od razu następny poziom
	if p.las and p.poz < 3 and Ka.lina[n] then for _, q in ob do if q.id == "dalej" .. n then return cel("dalej", `GO TO LEVEL {p.poz + 1}`, "Follow the red sign, or go back to sell your loot first.", q.x, q.y - 1.6, 4) end end end
	return cel("dom", "BACK TO " .. Sf.DOM[Sf.strefa(n)], p.las and p.las > 5 and (szlak() and "Sell your loot, rest by the fire, pick the next place." or "Sell your loot and rest by the fire. It is quiet here now.") or p.las and (szlak() and "Sell your loot, rest by the fire, pick the next trail." or "Sell your loot and rest by the fire. The woods are quiet now.") or n == "muzeum3" and szlak() and `A new land is open: {Sf.L[2].n}! Take the taxi in the alley.` or "Sell your loot, tie some yarn, and tell Grandpa Mog.", x, y - 1.6, 4)
end
local t0 = 0
function Sl.krok(dt)
	Sl.nowy += dt
	t0 -= dt
	if t0 > 0 then return end
	t0 = .3
	local n = O.gdzie
	local b = Ka.boss
	local q = nil
	if b and b.hp > 0 and kot.hp > 0 and Ka.jest(n) and (b.x - kot.x) ^ 2 + (b.y - kot.y) ^ 2 < 600 then q = nil -- w walce z bossem nic nie rozprasza
	elseif n == "zaulek" then q = wZaulku()
	elseif Sf.wBazie(n) then q = wObozie()
	elseif Ka.jest(n) then q = wKrainie(n) end
	if q and (not Sl.cel or Sl.cel.id ~= q.id) then Sl.nowy = 0 Sl.dzwiek = true end
	Sl.cel = q
end

-- grot strzałki obrócony w kierunku (kx, ky) na ekranie
local function grot(x, y, kx, ky, k)
	for q = -15, 15 do for r = -15, 15 do
		local u, v = (q * kx + r * ky) / 1.35, math.abs(-q * ky + r * kx) / 1.35
		if u > -7.5 and u < 11 and v < (11 - u) * .62 and v < u + 13 then
			local sr = u > -5 and u < 7 and v < (7 - u) * .62 and v < u + 9
			O.pkt(x + q, y + r, 1, 1, sr and (u + q * .3 < 0 and c(PAL.zloto) or k) or INK)
		end
	end end
end
-- tabliczka pod sercami: tytuł i jedno zdanie, a wokół kotka strzałka
function Sl.rysuj(ekran, czas, gora, duza, strzalka)
	local q = Sl.cel
	if not q then return end
	local tel = O.FH < 515
	if not duza then
		local d = not tel and q.d or nil
		local w = max(O.dlN(q.t, 2), d and O.szer(d) or 0) + 40
		local h = d and 40 or 24
		local x, y = 8, gora + O.serceH + O.flH + (tel and 10 or 16)
		if not Sl.zaslania(x, y, w, h) then
			O.zPamieci("slad", `{q.t}{q.d}`, w, h, x, y, function()
				O.owal(0, 0, w, h, 5, INK) O.owal(2, 2, w - 4, h - 4, 3, c(PAL.mapa))
				O.owal(7, h // 2 - 8, 16, 16, 5, c(PAL.zloto)) O.pkt(14, h // 2 - 5, 3, 6, INK) O.pkt(14, h // 2 + 3, 3, 3, INK)
				O.napisSr(q.t, 29, d and 13 or h // 2, c(PAL.zloto), 2, true)
				if d then O.tekst(d, 30, 22, PAP) end
			end)
		end
	end
	if not q.x or kot.hp <= 0 then return end
	local od = sqrt((q.x - kot.x) ^ 2 + (q.y - kot.y) ^ 2)
	local X, Y = ekran(q.x, q.y)
	X -= O.cx Y -= O.cy
	if od < 3 then return end
	if od < 11 and X > 30 and X < O.FW - 30 and Y > gora + 60 and Y < O.FH - 90 then strzalka(X, Y - floor(q.z * R.KZ) - 20, czas) return end
	local tx, ty = q.x, q.y
	if Ka.jest() then
		if not q.pomaga and not Ka.widziane(q.x, q.y) then return end
		if not kot.przez and Ka.odciety(kot.x, kot.y, q.x, q.y) then return end -- zamknięty z bossem: nie prowadzi za kratę
		tx, ty = Ka.dalejDo(O.gdzie, q.x, q.y)
	end
	local kx, ky = ekran(tx, ty)
	local ox, oy = ekran(kot.x, kot.y)
	kx -= ox ky -= oy
	local dl = sqrt(kx * kx + ky * ky)
	if dl < 4 then return end
	kx /= dl ky /= dl
	-- strzałka płynnie okrąża kotka i lekko pulsuje
	Sl.kx, Sl.ky = (Sl.kx or kx) + (kx - (Sl.kx or kx)) * .14, (Sl.ky or ky) + (ky - (Sl.ky or ky)) * .14
	local d2 = max(.01, sqrt(Sl.kx ^ 2 + Sl.ky ^ 2))
	kx, ky = Sl.kx / d2, Sl.ky / d2
	local ro = 1 + sin(czas * 5) * .05
	grot(floor(kot.sx + kx * 62 * ro + .5), floor(kot.sy - 14 + ky * 46 * ro + .5), kx, ky, c(PAL.zlotoc))
end
return Sl
