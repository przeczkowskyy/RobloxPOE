-- runy: miejsca, limity, chaos, wymiana, składanie, zapis, szanse, a potem karta i okno z runami
local PAN, Ko = Pa.PAN_(), require(X.Konto)
local Ru = Rz.Ru
local zle = {}
local function spr(ok, t) if not ok then table.insert(zle, t) end end
-- 1. ile miejsc mieści każda rzecz i czy otwieracz staje na limicie
local function pelno(it) local n = 0 while Rz.moze(it, Rz.nowy("otw", 1)) and n < 9 do Rz.gniazdo(it) n += 1 end return n end
local OC = { zbroja = 2, helm = 1, spodnie = 1, buty = 1, rece = 1 }
for id, d in Rz.B do
	local it = Rz.nowy(id) local n = pelno(it)
	local oc = d.unik and 0 or d.typ and 2 or OC[d.gdzie] or 0
	spr(n == oc, `miejsca {id} {n} zamiast {oc}`)
	if not d.unik then
		local c = Rz.nowy(id) Rz.chaos(c, "gniazdo")
		local m = (c.gn or 0) + pelno(c) local ocz = d.typ and 3 or d.gdzie == "zbroja" and 2 or oc > 0 and 2 or 0
		spr(m == ocz, `chaos {id} {m} zamiast {ocz}`)
	end
end
-- 2. runa na złą rzecz, bez miejsca, na zapieczętowaną; wymiana niszczy tylko wskazaną
local br, he = Rz.nowy("miecz"), Rz.nowy("helms")
spr(not Rz.moze(br, Rz.nowy("rpaz1", 1)), "runa bez miejsca") Rz.gniazdo(br) Rz.gniazdo(br) Rz.gniazdo(he)
spr(not Rz.moze(br, Rz.nowy("rtun1", 1)) and not Rz.moze(he, Rz.nowy("rpaz1", 1)) and Rz.moze(he, Rz.nowy("rtun1", 1)), "runa na zla rzecz")
local s0 = Rz.sila(br, "dmg") Rz.runa(br, "rpaz3") Rz.runa(br, "rskr3") local s1 = Rz.cios(br)
spr(s1.gl[2] > s0[2] and #s1.zy == 1 and s1.zy[1][1] == "blysk", "premie nie dzialaja")
Rz.chaos(br, "pieczec") spr(Rz.moze(br, Rz.nowy("rlod2", 1)) and not Rz.moze(br, Rz.nowy("otw", 1)), "pieczec") Rz.runa(br, "rlod2", 1)
spr(br.run[1] == "rlod2" and br.run[2] == "rskr3" and #br.run == 2, "wymiana")
local ko = Rz.nowy("rozdzka") Rz.gniazdo(ko) Rz.runa(ko, "rpaz2") spr(Ru.premie(ko)[1][1] == "czar", "pazur na kosturze")
-- 3. zapis i wczytanie, także popsuty zapis
local w = Ko.zRzeczy(Ko.rzecz(br)) spr(w.gn == 2 and w.run[1] == "rlod2" and w.run[2] == "rskr3", "zapis")
w = Ko.zRzeczy({ i = "miecz", g = 99, r = { "rtun3", "rpaz3", "x", 5, "rpaz3", "rpaz3" } }) spr(w.gn == 2 and #w.run == 2, "popsuty zapis")
w = Ko.zRzeczy({ i = "miecz", b = {} }) spr(w.gn == nil and w.run == nil, "stary zapis")
w = Ko.zRzeczy({ i = "pierr", g = 2, r = { "rtun3" } }) spr(w.gn == nil and w.run == nil, "pierscien z runa")
-- 4. wygląd dla innych graczy
local nap = Rz.wNapis(br) spr(#nap <= 20 and #Rz.zNapisu(nap).runy == 2, "napis " .. nap)
local naj = 0 for id, d in Rz.B do if d.typ and not d.unik then naj = math.max(naj, #id) end end spr(naj + 10 <= 20, "za dlugi napis " .. naj)
-- 5. szanse
local N, ile = 20000, { {}, {}, {} }
Rz.poz = 40
for k, h in { 1, 2, 6 } do for _ = 1, N do for _, id in Rz.losWlo(h, 0) do local q = Rz.W[id] local n = q.ru and "r" .. q.tr or id == "otw" and "otw" if n then ile[k][n] = (ile[k][n] or 0) + 1 / N end end end end
local function sr(n) return 75 * (ile[1][n] or 0) + 12 * (ile[2][n] or 0) + (ile[3][n] or 0) end
local gn, prz = { 0, 0 }, 0 for _ = 1, 2000 do local it = Rz.los(2, 0) if Ru.maks(it.d) > 0 then prz += 1 if it.gn then gn[it.gn] += 1 end end end
local o = ("na mape: runy I %.2f II %.2f III %.3f, otwieracz %.2f; rzeczy z miejscem %.0f%% i %.0f%%"):format(sr("r1"), sr("r2"), sr("r3"), sr("otw"), gn[1] / prz * 100, gn[2] / prz * 100)
-- 6. ile siły dają najlepsze runy
local function ns(id, l) local it = Rz.nowy(id) it.pre[2] = it.pre[3] it.gn = 3 it.run = l it.bon = { { "atk", 15 }, { "czar", 15 }, { "ogien", 15 } } return Rz.cios(it).ns end
for _, id in { "miecz", "dlugic", "luk", "rozdzka" } do local a = ns(id, {}) o ..= (" | %s 2x +%.0f%% 3x +%.0f%%"):format(id, (ns(id, { "rskr3", "rzar3" }) / a - 1) * 100, (ns(id, { "rskr3", "rzar3", "rlod3" }) / a - 1) * 100) end

-- okno
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function klik(x, y, pr) mysza(x, y) czasu(.02) Pa.wcisk(x, y, pr) czasu(.02) Pa.pusc(x, y) czasu(.02) palec = nil end
local function gdzie(typ, id) for _, s in PAN.ekw.st do if s.typ == typ and s.id == id then return PAN.ekw.x + s.x + s.w / 2, PAN.ekw.y + s.y + s.h / 2 end end error("brak " .. typ .. tostring(id)) end
local function uzyj(typ, id) local x, y = gdzie(typ, id) if dotyk then klik(x, y) klik(x, y) else klik(x, y, true) end end
kot.awans = 9 Ka.st.lek = 2 kot.lvl, Po.lvl = 40, 40
local function z(id, gn, run, bon) local it = Rz.nowy(id) it.lv, it.wym = 1, nil it.gn, it.run = gn, run it.bon = bon or {} it.jak = Rz.jakosc(#it.bon) return it end
local m = z("miecz", 2, { "rskr2" }, { { "atk", 12 }, { "kryt", 4 } })
Po.plecak = { m, z("zbrojaz", 2, { "rtun3", "rfut1" }, { { "hp", 20 } }), z("helms"), z("pierr"), z("luk", 1) }
Po.inne = {} for i, id in { "rpaz1", "rskr3", "rlod2", "rtun1", "rmle2", "rpio3", "otw", "wl2", "rdzw1", "rwas2", "rpok1", "rpod2", "rfut3", "rzar1" } do Po.inne[i] = Rz.nowy(id, i % 4 + 1) end
Po.eq = { bron1 = z("dlugi", 3, { "rzar3", "rskr3", "rlod3" }) } Po.eq.bron1.chaos = { t = "gniazdo" } Po.licz() Po.wersja += 1 czasu(.2)
Pa.przelacz("ekw") czasu(.5)
local function foto() kl(0, 0, O.FW, O.FH) end
local function nad(typ, id) local x, y = gdzie(typ, id) mysza(x, y) if dotyk then klik(x, y) end czasu(.4) end
nad("pl", 1) foto() nad("pl", 2) foto() nad("eq", "bron1") foto()
-- najdłuższa możliwa karta
do local d = z("dlugic", 3, { "rzar3", "rskr3", "rlod3" }, { { "atkp", 10 }, { "ogienp", 8 }, { "tempo", 15 }, { "atk", 24 }, { "zimno", 12 } }) Rz.wersja(d, "thunder") d.tecz, d.chaos, d.lv, d.wym = { "kryt", 7 }, { t = "gniazdo" }, 44, true Po.plecak[6] = d Po.wersja += 1 end
nad("pl", 6) foto() Po.plecak[6] = nil Po.wersja += 1
klik(gdzie("zakl", "in")) czasu(.3) nad("in", 2) foto() nad("in", 7) foto()
-- włożenie runy w wolne miejsce, potem wymiana wskazanej
mysza(5, 200) klik(5, O.FH - 5)
local function wez(n) uzyj("in", n) czasu(.2) end
wez(1) foto() klik(gdzie("pl", 1)) czasu(.4) foto() czasu(.9) foto() czasu(5)
spr(#m.run == 2 and m.run[2] == "rpaz1", "klik: wlozenie")
wez(2) klik(gdzie("pl", 1)) czasu(.3) foto() klik(gdzie("ul", 1)) czasu(6)
spr(m.run[1] == "rskr3" and m.run[2] == "rpaz1", "klik: wymiana " .. table.concat(m.run, ","))
local he2 = Po.plecak[3] wez(7) klik(gdzie("pl", 3)) czasu(.6) foto() czasu(6) spr(he2.gn == 1, "klik: otwieracz")
-- trzy w jeden
local x, y = gdzie("in", 3) spr(Po.inne[3].id == "rlod2" and Po.inne[3].ile == 4, "stos") klik(x, y - 14) czasu(.3)
local ma = false for _, q in Po.inne do if q.id == "rlod3" then ma = true end end spr(ma and Po.inne[3].ile == 1, "3 w 1")
-- broń z zawieszkami z bliska
Pa.przelacz("ekw") czasu(.4) foto()
print(o) print(#zle == 0 and "RUNY DOBRE" or "BLAD runy: " .. table.concat(zle, "; "))
return gotowe(4)
