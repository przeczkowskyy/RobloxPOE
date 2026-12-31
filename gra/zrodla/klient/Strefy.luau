-- Strefy (akty): każda ma własną bazę i kilka krain. Kto pyta, w której strefie jest plansza i gdzie jest dom, pyta tutaj.
local Sf = {}
-- baza = plansza bazy, kraje = krainy po kolei (na ostatniej stoi główny boss strefy), trening = gdzie się ćwiczy
Sf.L = {
	{ id = "miasto", n = "THE CITY", pod = "alleys, drains and neon", baza = "zaulek", trening = "trening", kraje = { "kanal1", "zlom1", "muzeum1" } },
	{ id = "las", n = "THE WILDWOOD", pod = "past the last street lamp", baza = "oboz", kraje = { "las1", "las2", "las3", "las4", "las5" } },
}
-- Dalsze strefy czekają na ocenę: widać je tylko w Studio, w opublikowanej grze nie. gotowa = true włącza strefę dla wszystkich (dalsza bez wcześniejszej się nie pokaże).
-- Do prób: atrybut Kraje na workspace = co jest prawdziwe, np. "sre2" (jedna kraina), "sre" (cała strefa), "sre2 pus1"; reszta to puste zastępstwa. "0" albo brak = wszystko. W sucho.mjs zmienna KRAJE (dawna PUSTYNIA=3 znaczy to samo co KRAJE=pus3).
-- NAZWY I OPISY STREF 4-6 TO PROPOZYCJA
local DALSZE = {
	{ id = "pustynia", n = "THE LOST SANDS", pod = "where time stood still", baza = "karawan", pre = "pus", gotowa = false },
	{ id = "krolestwo", n = "THE OLD KINGDOM", pod = "knights, mud and stolen crowns", baza = "wioska", pre = "sre", gotowa = false },
	{ id = "ruiny", n = "THE SUN EMPIRE", pod = "older than any story", baza = "ruiny", pre = "azt", gotowa = false },
	{ id = "pieklo", n = "THE UNDERWORLD", pod = "nine lives end here", baza = "przystan", pre = "pie", gotowa = false },
}
local PROBA = workspace:GetAttribute("Kraje") or workspace:GetAttribute("Pustynia")
if PROBA then PROBA = tostring(PROBA) if PROBA:match("^[1-5]$") then PROBA = "pus" .. PROBA end end
local STUDIO = PROBA ~= nil or game:GetService("RunService"):IsStudio()
-- przedrostek nazwy planszy i nazwa bazy -> numer strefy
local PRE, BAZY = { las = 2 }, { zaulek = 1, oboz = 2 }
for _, s in DALSZE do
	if not (s.gotowa or STUDIO) then break end
	s.kraje = {} for i = 1, 5 do s.kraje[i] = s.pre .. i end
	table.insert(Sf.L, s) PRE[s.pre], BAZY[s.baza] = #Sf.L, #Sf.L
end
Sf.pustynia = PRE.pus and "0" or nil -- czy w ogóle jest coś dalej niż las
-- czy kraina (albo poziom krainy) ma być prawdziwa, czy tylko pustym zastępstwem do prób
function Sf.prawdziwa(n)
	if not PROBA or PROBA == "0" then return true end
	for w in PROBA:gmatch("[%w]+") do if n:sub(1, #w) == w then return true end end
	return false
end
-- Każda kraina od lasu w dół ma trzy poziomy: las1p1, las1p2 i na końcu las1 (tu stoi jej ostatni boss). W mieście poziomy to osobne plansze kanal1..3.
function Sf.jestStrefa(pre) return PRE[pre] ~= nil end
function Sf.kraj(n) return n:match("^(%a%a%a%d)p%d$") or n end
function Sf.poziom(n) local p = n:match("^%a%a%a%dp(%d)$") if p then return tonumber(p) end return n:match("^%a%a%a%d$") and PRE[n:sub(1, 3)] and 3 or tonumber(n:match("^%a+(%d)$")) end
function Sf.poziomy(k) return PRE[k:sub(1, 3)] and { k .. "p1", k .. "p2", k } or { k } end
-- sekretne miejsca (Nory.luau) nazywają się jak ich kraina z literą n na początku: nlas1, nkanal2
local NORY = {}
for _, n in { "kanal1", "kanal2", "kanal3", "zlom1", "zlom2", "zlom3", "muzeum1", "muzeum2", "muzeum3", "las1", "las2", "las3", "las4", "las5" } do NORY["n" .. n] = n end
function Sf.nora(n) return "n" .. n end
function Sf.wNorze(m) return NORY[m] ~= nil end
-- kraina, do której należy sekretne miejsce (dla reszty plansz ta sama nazwa)
function Sf.rodzic(m) return NORY[m] or m end
Sf.ZAST = {} -- [baza albo kraina bez własnego obrazu] = skąd go pożyczyć (dopóki powstaje)
-- z którego folderu danych bierze się obraz: kanały i muzeum mają po jednym sekretnym miejscu na trzy poziomy
function Sf.plansza(m) return NORY[m] and (m:match("^nkanal") or m:match("^nmuzeum") or m:match("^nzlom")) or Sf.ZAST[m] or Sf.kraj(m) end
-- numer strefy dla nazwy planszy
function Sf.strefa(m) m = NORY[m] or m return BAZY[m] or m:match("^%a%a%a%d") and PRE[m:sub(1, 3)] or 1 end
-- plansza bazy, do której wraca się z podanej planszy
function Sf.baza(m) return Sf.L[Sf.strefa(m)].baza end
function Sf.wBazie(m) return BAZY[m] ~= nil end
-- napis przy wyjściu z krainy
Sf.DOM = { "THE ALLEY", "THE CAMP", "THE CARAVAN", "THE VILLAGE", "THE RUINS", "THE SAFE HAVEN" }
function Sf.doBazy(m) return "TO " .. Sf.DOM[Sf.strefa(m)] end
return Sf
