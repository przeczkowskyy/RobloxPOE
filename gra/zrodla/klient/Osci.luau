--!native
--!optimize 2
-- Ości: rybie ości z fal kociego ołtarzyka i sklep, który otwiera się po kliknięciu w oczyszczony ołtarz. Zlecił Paweł 31.12.2026; ceny, szanse i liczby to nasza propozycja.
-- Ości zostają na później (pole osci w Ka.st, więc same się zapisują), a licznik widać tylko przy ołtarzu i w tym oknie. Fale i sam ołtarz są w Skarby.luau, stąd bierze się tylko cztery zdarzenia: zabity, gotowy, klik, nowa.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Rz, Po = require(script.Parent.Rzeczy), require(script.Parent.Postac)
local Oc = { wersja = 0 }
local floor, max, min, abs, sin = math.floor, math.max, math.min, math.abs, math.sin
local g = Random.new()
local c = O.c
local INK, PAP = R.INK, R.PAP
local cSZ, cZIE, cCZE, cCZJ, PUSTE = c(PAL.szary), c(PAL.zielc), c(PAL.czerc), c(PAL.czerj), c(PAL.slot)
local H, X, G, kot = nil, nil, nil, nil
local S = 48

-- ---------- liczby ----------
Oc.ILE = 5 -- ile rzeczy kładzie ołtarz
Oc.CENA = { 4, 8, 15, 26, [15] = 40 } -- za rzadkość, w ościach; z jednego ołtarza jest ich około dwudziestu
Oc.SZ = { uni = .12, leg = .16, ep = .34 } -- szansa na każde z pięciu miejsc, reszta to rzadkie; szczęście ją podnosi
Oc.BOSS = .05 -- szansa na unikat z bossa
local function osci(w) return (w.el and 3 or 1) + (w.bt and (w.bt.hoj or 1) >= 2 and 1 or 0) end
function Oc.ma() return G and floor(tonumber(G.st().osci) or 0) or 0 end
local function dodaj(n) G.st().osci = max(0, Oc.ma() + n) Oc.wersja += 1 Oc.puls = 1 end

-- ---------- towar ----------
local tow, tu, ost = {}, nil, nil -- [ołtarz] = pięć rzeczy, który jest otwarty, przy którym kotek był ostatnio
local function losuj(n)
	local l, byly = {}, {}
	local k = 1 + G.luck() / 100
	for i = 1, Oc.ILE do
		local r = g:NextNumber() / k
		local it
		if r < Oc.SZ.uni then it = Rz.losUnik(byly) byly[it.id] = true
		else
			r -= Oc.SZ.uni
			-- każdy rodzaj rzeczy tylko raz, żeby było z czego wybierać
			local rodz = {} for id in Rz.ODM do if not byly[id] then table.insert(rodz, id) end end
			table.sort(rodz)
			local id = rodz[g:NextInteger(1, #rodz)]
			byly[id] = true
			it = Rz.nowy(Rz.odmiana(id), r < Oc.SZ.leg and 4 or r < Oc.SZ.leg + Oc.SZ.ep and 3 or 2)
		end
		l[i] = { it = it, cena = Oc.CENA[it.jak] }
	end
	table.sort(l, function(a, b) return a.cena > b.cena end) -- najcenniejsze na górze
	l.n = n -- której krainy to ołtarz
	return l
end
Oc.losuj = losuj
function Oc.zabity(w, o)
	local n = osci(w)
	dodaj(n) ost = o
	G.nagroda(n > 1 and `+{n} BONES` or "+1 BONE", w.x, w.y, 2.6, c(PAL.krem), 2, .1)
end
function Oc.gotowy(o)
	ost = o tow[o.id] = losuj(o.n) Oc.wersja += 1
	G.pozniej(2.6, function() if kot.hp > 0 then G.napis(G.dotyk and "TAP THE ALTAR TO SPEND BONES" or "CLICK THE ALTAR TO SPEND BONES", c(PAL.krem)) G.dzwiek("osc", .8) end end)
end
function Oc.klik(o)
	tow[o.id] = tow[o.id] or losuj(o.n) -- zaliczony w poprzedniej wersji gry albo przez kogoś innego
	tu, ost = o, o Oc.wersja += 1
	G.otworz()
end
-- nowa wyprawa: ołtarze tej krainy budzą się od nowa, więc towar też będzie inny
function Oc.nowa(n)
	for id, l in tow do if l.n == n then tow[id] = nil end end
	tu, ost = nil, nil
end
-- boss pokonany: mała szansa na unikat
function Oc.boss(w)
	if g:NextNumber() >= Oc.BOSS * (1 + G.luck() / 100) then return end
	G.upusc(Rz.losUnik(), w.x, w.y)
	G.pozniej(3, function() G.baner("UNIQUE ITEM!", "one of a kind", c(PAL.unikj)) end) -- najpierw napis o pokonanym bossie
end

-- ---------- licznik na ekranie ----------
local function duzaOsc()
	local o = R.model(45, 1)
	o:m(0, 0, 4, 11, 1.3, 1.5, PAL.papier) for i = -1, 2 do o:m(i * 2.4 - 1.6, 0, 1.6 + abs(i) * .4, 1.3, 1.4, 6.4 - abs(i) * .8, PAL.papier) end
	o:m(-6.6, 0, 1.4, 2, 1.5, 2.8, PAL.papier) o:m(-6.6, 0, 5.4, 2, 1.5, 2.8, PAL.papier) o:m(5.6, 0, 2, 4.4, 2.2, 5.6, PAL.papier) o:m(6.4, -1, 5, 1.4, .8, 1.4, PAL.tusz)
	return R.duszek(o, { prog = .3, cien = false })
end
local duszek = nil
-- widać go, gdy kotek stoi blisko ołtarza albo ma otwarty sklep
function Oc.widac()
	if H and H.PAN.osci.otw then return true end
	return G ~= nil and G.oltarz(kot.x, kot.y, 16) or ost ~= nil and ost.n == O.gdzie and (ost.x - kot.x) ^ 2 + (ost.y - kot.y) ^ 2 < 256
end
function Oc.hud(x, y, dt)
	Oc.puls = max(0, (Oc.puls or 0) - dt * 4)
	if not Oc.widac() then return end
	duszek = duszek or duzaOsc()
	O.zloto(duszek, x, y, Oc.ma(), floor(Oc.puls * 3))
end

-- ---------- okno ----------
function Oc.start(h) H = h X = h.X end
function Oc.gra(q) G = q kot = q.kot end
local function oferta() return tu and tow[tu.id] or {} end
function Oc.rozloz(p, _, e)
	local wa = O.FH < 515 or O.FW < 640
	local w1, h1 = wa and min(307, (O.FW - 42) // 2) or 290, wa and 54 or 62
	p.w, p.h = 24 + 2 * w1 + 6, 38 + 3 * (h1 + 5) + 7
	p.x = e.x - p.w - 6 > 4 and e.x - p.w - 6 or (O.FW - p.w) // 2
	p.y = e.x - p.w - 6 > 4 and e.y or max(4, O.FH - p.h - 5)
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	for i = 1, Oc.ILE do
		local q = { typ = "tow", id = i, x = 12 + (i - 1) % 2 * (w1 + 6), y = 38 + (i - 1) // 2 * (h1 + 5), w = w1, h = h1 }
		table.insert(p.st, { typ = "cena", id = i, x = q.x + w1 - 87, y = q.y + h1 - 31, w = 82, h = 26 })
		table.insert(p.st, q)
	end
	p.ox, p.oy, p.ow, p.oh = 12 + w1 + 6, 38 + 2 * (h1 + 5), w1, h1 -- szóste pole: ile ości ma gracz
end
function Oc.klucz() return `{tu and tu.id} {Oc.wersja}` end
function Oc.kluczR() return `{Po.lvl} {Oc.ma()}` end
function Oc.rys(p)
	H.ramka(p.w, p.h, "BONE ALTAR", PAL.unikc)
	local l = oferta()
	for _, s in p.st do
		local q = l[s.id]
		if s.typ ~= "tow" or not q then continue end
		local it = q.it
		local J = Rz.JAK[it.jak]
		O.owal(s.x, s.y, s.w, s.h, 5, INK)
		O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, q.sprz and PUSTE or it.jak == Rz.UNI and c(PAL.uniktlo) or PAP)
		local iy = s.y + (s.h - S) // 2
		H.okienko(s.x + 5, iy, S, S, c(J.tlo), q.sprz, not q.sprz and it.jak or nil)
		if q.sprz then O.ikonaDuch(Rz.ikona(it), s.x + 5 + S // 2, iy + S // 2) else O.ikonaSr(Rz.ikona(it), s.x + 5 + S // 2, iy + S // 2) end
		local n1, n2 = Rz.nazwa(it, true):match("^([^\n]+)\n?(.*)$")
		local tr = n2 ~= ""
		O.tekst(n1, s.x + 60, s.y + (tr and (s.h > 58 and 6 or 5) or 8), q.sprz and cSZ or INK)
		if tr then O.tekst(n2, s.x + 60, s.y + (s.h > 58 and 22 or 20), q.sprz and cSZ or H.kolStat((it.pre2 or it.pre)[1])) end
		local oy = s.y + (tr and (s.h > 58 and 38 or 35) or 25)
		O.tekst(`{J.n} {it.d.rodz:match("%S+$"):lower()}`, s.x + 60, oy, q.sprz and cSZ or it.jak > 1 and c(J.pas) or cSZ)
		if (it.lv or 1) > Po.lvl and not q.sprz then O.tekst("LV " .. it.lv, s.x + s.w - 9, s.y + (tr and 5 or 8), cCZE, 2) end
	end
	for _, s in p.st do
		local q = l[s.id]
		if s.typ ~= "cena" or not q then continue end
		if q.sprz then O.napisSr("YOURS", s.x + s.w // 2, s.y + s.h // 2, c(PAL.zielj), 2)
		else
			local ok = Oc.ma() >= q.cena
			local f, t = R.farba(ok and PAL.ziel or PAL.szary), tostring(q.cena)
			O.owal(s.x, s.y, s.w, s.h, 5, INK) O.owal(s.x + 2, s.y + 2, s.w - 4, s.h - 4, 3, function(_, r) return r < 2 and f[1] or r > s.h - 9 and f[4] or f[2] end)
			local w = O.dlN(t, 2) + 18
			O.znak("osc", s.x + (s.w - w) // 2, s.y + s.h // 2 - 7) O.napisSr(t, s.x + (s.w - w) // 2 + 18, s.y + s.h // 2 - 1, ok and PAP or cCZJ, 2, true)
		end
	end
	local f = R.farba(PAL.unikc)
	O.owal(p.ox, p.oy, p.ow, p.oh, 5, INK) O.owal(p.ox + 2, p.oy + 2, p.ow - 4, p.oh - 4, 3, f[2])
	duszek = duszek or duzaOsc()
	O.plat(duszek, p.ox + 16, p.oy + p.oh // 2 - duszek.h // 2)
	local t = tostring(Oc.ma())
	O.napisSr(t, p.ox + 26 + duszek.w, p.oy + p.oh // 2, PAP, 3, true)
	local x = p.ox + 26 + duszek.w + O.dlN(t, 3) + 12
	O.tekst("Your bones", x, p.oy + p.oh // 2 - 15, PAP) O.tekst("Altar waves drop more", x, p.oy + p.oh // 2 + 1, c(PAL.unikj))
end
local function kup(i)
	local q = oferta()[i]
	if not q or q.sprz then H.nie("IT IS YOURS") return end
	if Oc.ma() < q.cena then H.nie("NOT ENOUGH BONES") return end
	if not Po.dodaj(q.it) then H.nie("BAG FULL") return end
	q.sprz = true
	dodaj(-q.cena) Po.wersja += 1
	X.dzwiek("osc") X.dzwiek(q.it.jak == Rz.UNI and "lup4" or "kasa")
	H.wpadlo(q.it, Rz.nazwa(q.it), q.it.jak)
end
function Oc.wcisk(s, prawy)
	if s.typ == "cena" then if not prawy then H.odznacz() kup(s.id) H.ulozone() end
	elseif s.typ == "tow" then if X.dotyk then H.zaznacz(s) X.dzwiek("klik") end
	else return false end
	return true
end
function Oc.karta(s, p)
	local q = oferta()[s.id]
	if not q or q.sprz or s.typ ~= "tow" and s.typ ~= "cena" then return end
	O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, s.typ == "tow" and c(PAL.zloto) or PAP)
	local uw = Oc.ma() < q.cena and { "Not enough bones", cCZE } or { X.dotyk and "Tap the price to buy" or "Click the price to buy", cZIE }
	local y, lewa = p.y + s.y - 24, p.x > 230
	local w = H.szerRzeczy(q.it, uw)
	local x = lewa and p.x - w - 6 or s.id % 2 == 1 and p.x + p.w // 2 + 4 or p.x + p.w // 2 - w - 4
	H.kartaRzeczy(1, q.it, false, x, y, false, uw)
	local ob = Po.eq[Po.miejsce(q.it.d)]
	if ob and lewa then local w2 = H.szerRzeczy(ob) if x - w2 - 4 > 0 then H.kartaRzeczy(2, ob, true, x - w2 - 4, y, true) end end
end
return Oc
