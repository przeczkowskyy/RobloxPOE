-- karty broni: prawdziwe obrażenia po ulepszeniach, dodawane liczby i procenty; najdłuższa możliwa karta musi zmieścić się także na telefonie
local PAN = Pa.PAN_()
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function klik(x, y, pr) mysza(x, y) czasu(.02) Pa.wcisk(x, y, pr) czasu(.02) Pa.pusc(x, y) czasu(.02) palec = nil end
local function gdzie(n, typ, id) for _, s in PAN[n].st do if s.typ == typ and s.id == id then return PAN[n].x + s.x + s.w / 2, PAN[n].y + s.y + s.h / 2 end end end
kot.awans = 9 Ka.st.lek = 2 kot.lvl, Po.lvl = 12, 12 Po.STRONY.rz, Po.otw.rz = 5, 5
local function z(id, pre, bon, w, dod) local it = Rz.nowy(id) it.lv = 1 it.pre[2] = pre it.bon = bon if w then Rz.wersja(it, w) end it.jak = Rz.jakosc(#bon) for k, v in dod or {} do it[k] = v end return it end
Po.plecak = {
	z("miecz", 20, { { "atkp", 4 } }), z("mieczm", 20, {}), z("mieczl", 9, { { "blysk", 18 }, { "blyskp", 3 } }),
	z("dlugic", 60, { { "atkp", 10 }, { "ogienp", 8 }, { "tempo", 15 }, { "atk", 24 }, { "zimno", 12 } }, "thunder", { tecz = { "kryt", 7 }, chaos = { t = "slot", b = { "chaos", 22 } }, lv = 14 }),
	z("rozdzkaf", 20, { { "ogienp", 5 }, { "czar", 15 }, { "zimnop", 3 } }), z("rozdzka", 12, { { "czarp", 5 } }), z("lukh", 40, { { "atk", 18 }, { "el", 10 } }), z("kolczan", 9, { { "atkp", 3 } }), z("pierr", 8, { { "ogienp", 2 }, { "atkp", 3 } }),
}
Po.eq = { bron1 = z("miecz", 12, {}), pier1 = z("pierr", 8, { { "atkp", 3 } }) } Po.licz()
Po.wersja += 1 czasu(.2)
Pa.przelacz("ekw") czasu(.5)
for i = 1, 9 do local x, y = gdzie("ekw", "pl", i) mysza(x, y) if dotyk then klik(x, y) end czasu(.35) kl(0, 0, O.FW, O.FH) end
Pa.przelacz("postac") mysza(5, 5) czasu(.5)
do local x, y = gdzie("postac", "stat", "atk") if x then mysza(x, y) if dotyk then klik(x, y) end czasu(.35) end end
kl(0, 0, O.FW, O.FH)
-- włóczka: nad kotkiem albo na karcie pojawia się "+4 ATTACK DAMAGE"
return gotowe(3)
