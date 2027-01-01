-- zapis sprzed nowego tempa: poziom i punkty przeliczają się raz, klasa i rzeczy zostają, a dawne liczby są w kopii
local Kn = require(X.Konto)
local x = { kot = kot, mik = MIK } local zle = {}
local function spr(co, ok) dane_ ..= co .. (ok and " ok; " or " ZLE; ") if not ok then table.insert(zle, co) end end
for i, e in Po.WEZ do if e.kl and e.br == "miecz" then Po.kupuj(i) break end end
while kot.lvl < 38 do kot.exp = math.max(kot.exp, potrzeba()) awans() end
for _ = 1, 30 do local i = Po.polec() if i then Po.kupuj(i) end end
Po.eq.bron1 = Rz.nowy("dlugi", 3)
local d = Kn.zbierz(x) d.tempo, d.przed = nil, nil
local ileK = #d.kup
Kn.zastosuj(d, x)
spr("poziom " .. kot.lvl, kot.lvl == Kn.nowyPoziom(38)) spr("punkty " .. Po.punkty, Po.punkty == kot.lvl - 1) spr("klasa", Po.klasa ~= nil) spr("bron", Po.eq.bron1 and Po.eq.bron1.id == "dlugi" and Po.eq.bron1.lv <= kot.lvl)
for _ = 1, 5 do local i = Po.polec() if i then Po.kupuj(i) end end
local p1, l1 = Po.punkty, kot.lvl
local d2 = Kn.zbierz(x) spr("kopia", d2.przed and d2.przed.lvl == 38 and #d2.przed.kup == ileK)
Kn.zastosuj(d2, x) spr("drugi raz bez zmian", kot.lvl == l1 and Po.punkty == p1)
local d3 = Kn.zbierz(x) d3.tempo, d3.lvl, d3.kup, d3.klasa, d3.punkty = nil, 1, {}, 0, 0 Kn.zastosuj(d3, x) spr("nowy gracz", kot.lvl == 1 and Po.punkty == 0)
local o = "" for _, l in { 5, 20, 30, 38, 45, 60, 111, 150 } do o ..= l .. ">" .. Kn.nowyPoziom(l) .. " " end dane_ ..= o .. " ZLE " .. #zle
kl() return gotowe(1)
