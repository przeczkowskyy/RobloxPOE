-- wspólna gra: jak na moim ekranie wygląda drugi kot z każdą nową bronią, jego strzały i ciosy (wiadomości jak z serwera, bez żadnego serwera)
local Ra = require(X.Razem)
local OX, OY = 14.14, -15.56
table.clear(Mi.OB.proba) table.clear(wrogowie) Ra.scisle = true
Po.eq = { bron1 = Rz.nowy("miecz") } Po.licz() kot.x, kot.y = OX - 3.4, OY - 1
for nr = 0, 12 do Ra.przyszlo("pokoj", nr, 1, { { id = 7, n = "TEST", lv = 9, w = { prawa = "miecz" } } }) end
local k = Ra.inni[7] if not k then return "BRAK KOTA OBRAZ 1 1 " end
local ANIM = { stoi = 1, tnie = 3 }
local function klatka(an, nrc, t)
	local b = buffer.create(20) buffer.writeu8(b, 0, 1) buffer.writei16(b, 1, OX * 200) buffer.writei16(b, 3, OY * 200)
	buffer.writeu8(b, 6, 60 / 360 * 255) buffer.writeu8(b, 7, 60 / 360 * 255) buffer.writeu8(b, 8, ANIM[an]) buffer.writeu8(b, 9, nrc or 1) buffer.writeu8(b, 10, (t or 0) * 50)
	buffer.writeu8(b, 11, 255) buffer.writeu8(b, 14, 128) buffer.writeu8(b, 15, 128) buffer.writeu16(b, 16, 9) Ra.klatka(7, b)
end
local function zdj() local X_, Y_ = ekran(OX + 1, OY) kl(X_ - O.cx - 75, Y_ - O.cy - 78, 150, 120) end
local function klatek() Ra.krokKota(k, 1 / 60) czasu(1 / 60) end -- bez połączenia z serwerem gra sama nie rusza cudzych kotów
for _, l in { { "luks", "kolczanf", "_dwie" }, { "luka:zimno", "kolczan", "_dwie" }, { "lukh", "kolczank", "_luk" }, { "rozdzkae", "fokusl", "_roz" }, { "rozdzkaf", "tarczads", "_roz" }, { "dlugih", nil, 4 }, { "dlugip", nil, 5 }, { "dlugic:ogien", nil, 1 }, { "nie_ma", "tez_nie", 1 } } do
	Ra.przyszlo("wyglad", 7, { prawa = l[1], lewa = l[2] }, 9)
	klatka("stoi") for i = 1, 20 do klatka("stoi") klatek() end zdj()
	if type(l[3]) == "string" then Ra.przyszlo("zd", 7, { { "u", l[3], 60, OX + 5, OY } }) for i = 1, 26 do kot.x, kot.y = OX - 3.4, OY - 1 klatek() if i == 10 or i == 17 then zdj() end end
	else local C = K.CIOSY[l[3]] for i = 1, 30 do klatka("tnie", l[3], i / 60) klatek() if i == math.ceil(C.z * 54) or i == math.ceil(C.s * 60) then zdj() end end for i = 1, 30 do klatka("stoi") klatek() end end
	dane_ ..= ` {l[1]}:{k.wyglad.prawa and k.wyglad.prawa.n or "brak"}{k.wyglad.prawa and k.wyglad.prawa.zyw or ""}`
end
return gotowe(6)
