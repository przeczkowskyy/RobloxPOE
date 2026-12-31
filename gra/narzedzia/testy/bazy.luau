-- okna z nowymi bazami: plecak z każdą bazą, karty, puste drugie miejsce przy łuku i kosturze, okno postaci, kartony
local PAN = Pa.PAN_()
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function klik(x, y, pr) mysza(x, y) czasu(.02) Pa.wcisk(x, y, pr) czasu(.02) Pa.pusc(x, y) czasu(.02) palec = nil end
local function gdzie(n, typ, id) for _, s in PAN[n].st do if s.typ == typ and s.id == id then return PAN[n].x + s.x + s.w / 2, PAN[n].y + s.y + s.h / 2 end end end
kot.awans = 9 Ka.st.lek = 2 kot.lvl, Po.lvl = 12, 12 Po.STRONY.rz, Po.otw.rz = 5, 5
Po.plecak = {} Po.eq = { bron1 = Rz.nowy("dlugih") } Po.licz()
local L = { "miecz", "mieczm", "mieczl", "mieczk", "mieczs", "mieczg", "dlugip", "dlugih", "dlugik", "dlugi", "dlugic", "dlugit", "tarczadm", "tarczad", "tarczaz", "tarczazw", "tarczads", "tarczazk",
	"lukk", "luk", "lukh", "lukl", "luks", "luka", "kolczan", "kolczanf", "kolczano", "kolczank", "kolczanz", "kolczanr", "rozdzka", "rozdzkag", "rozdzkae", "rozdzkaf", "rozdzkaz", "rozdzkap", "fokus", "fokusk", "fokusd", "fokusc", "fokusl", "fokush" }
for i, id in L do local it = Rz.nowy(id) it.lv = 1 Po.plecak[i] = it end
Rz.wersja(Po.plecak[24], "pyro") Rz.wersja(Po.plecak[9], "thunder")
Po.wersja += 1 czasu(.2)
if not PAN.ekw.otw then Pa.przelacz("ekw") end czasu(.5)
local function najedz(id) local x, y = gdzie("ekw", "pl", id) if x then mysza(x, y) if dotyk then klik(x, y) end czasu(.35) kl(0, 0, O.FW, O.FH) else dane_ ..= ` brak miejsca {id}` end end
local function strona(n) local x, y = gdzie("ekw", "nrs", n) klik(x, y) czasu(.3) end
najedz(8) najedz(9) najedz(16)
strona(2) najedz(24) najedz(26) najedz(33)
Po.zaloz(24) Po.licz() czasu(.2)
do local x, y = gdzie("ekw", "eq", "bron2") mysza(x, y) czasu(.35) kl(0, 0, O.FW, O.FH) end
Po.zaloz(28) czasu(.2) strona(3) najedz(40)
Po.eq = { bron1 = Rz.nowy("rozdzkap"), bron2 = Rz.nowy("fokusc") } Po.licz() if not PAN.postac.otw then Pa.przelacz("postac") end mysza(5, 5) czasu(.6) kl(0, 0, O.FW, O.FH)
return gotowe(3)
