-- mapa krain: kliknięta kraina pokazuje okienko z trzema poziomami; które są otwarte, wybór poziomu, zamykanie, podróż
local PAN = Pa.PAN_()
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function klik(x, y) mysza(x, y) czasu(.02) Pa.wcisk(x, y) czasu(.02) Pa.pusc(x, y) czasu(.05) palec = nil end
local function gdzie(typ, id, i) for _, s in PAN.mapa.st do if s.typ == typ and (id == nil or s.id == id) and (i == nil or s.i == i) then return PAN.mapa.x + s.x + s.w / 2, PAN.mapa.y + s.y + s.h / 2 end end error(`nie ma {typ} {id} {i}`) end
local function kadr() kl(0, 0, O.FW, O.FH) end
local function spr(ok, t) if not ok then dane_ ..= ` BRAK: {t};` end end
local function otworz() if O.gdzie == "zaulek" then kot.x, kot.y = 17, 13.6 else kot.x, kot.y = 10, 14.6 end if PAN.mapa.otw then Pa.zamknijWszystko() czasu(.5) end Pa.otworz("mapa") czasu(.6) end
local Ma = require(X.Mapa)
kot.awans = 9 Ka.st.lek = 2 Ka.st.wszedl = true czasu(.3)
-- nowy gracz: w kanałach otwarty jest tylko pierwszy poziom
otworz() kadr()
klik(gdzie("jedz", "kanal1")) spr(Ma.wyb == "kanal1", "okienko kanałów") spr(O.gdzie == "zaulek" and PAN.mapa.otw, "samo kliknięcie krainy nie rusza w drogę") czasu(.2) kadr()
klik(gdzie("poz", "kanal1", 2)) czasu(.3) spr(not PAN.mapa.jazda and Ma.wyb == "kanal1", "zamknięty poziom nie puszcza")
klik(gdzie("pozx")) spr(Ma.wyb == nil and PAN.mapa.otw, "krzyżyk zamyka samo okienko")
-- pokonany boss otwiera następny poziom, choć kotek nie zszedł jeszcze po schodach
Ka.st.mini.kanal1 = true spr(Ka.zamekP("kanal2") == nil and Ka.zamekP("kanal3") ~= nil, "boss otwiera jeden poziom") Ka.st.mini.kanal1 = nil
-- całe miasto przejdzone, złomowisko do połowy
Ka.st.naj, Ka.st.krol, Ka.st.zlo = 3, 1, 2 for _, n in { "kanal1", "kanal2", "kanal3", "zlom1" } do Ka.st.mini[n] = true end Ka.wersja += 1 Ma.wersja = (Ma.wersja or 0) + 1
otworz() klik(gdzie("jedz", "zlom1")) czasu(.2) kadr() klik(gdzie("pozx")) klik(gdzie("kraj", "kanal1")) czasu(.2) mysza(gdzie("poz", "kanal1", 2)) czasu(.1) kadr()
klik(gdzie("poz", "kanal1", 2)) czasu(9) dane_ ..= ` jedzie na: {O.gdzie}` spr(O.gdzie == "kanal2", "podróż na drugi poziom kanałów")
-- z powrotem w zaułku: na pierwszy poziom, a potem las
przenies("zaulek") czasu(.5) otworz() klik(gdzie("jedz", "kanal1")) czasu(.2) kadr() klik(gdzie("poz", "kanal1", 1)) czasu(9) dane_ ..= `, {O.gdzie}` spr(O.gdzie == "kanal1", "podróż na pierwszy poziom")
przenies("oboz") Ka.st.trex, Ka.st.las, Ka.st.mini.las1p1 = 1, 2, true czasu(.5) otworz() kadr() klik(gdzie("jedz", "las1")) czasu(.2) kadr()
klik(gdzie("akt", 1)) spr(Ma.wyb == nil, "zakładka zamyka okienko")
return gotowe(2)
