-- Strefy (akty): każda ma własną bazę i kilka krain. Kto pyta, w której strefie jest plansza i gdzie jest dom, pyta tutaj.
local Sf = {}
-- baza = plansza bazy, kraje = krainy po kolei (na ostatniej stoi główny boss strefy), trening = gdzie się ćwiczy
Sf.L = {
	{ id = "miasto", n = "THE CITY", pod = "alleys, drains and neon", baza = "zaulek", trening = "trening", kraje = { "kanal1", "zlom1", "muzeum1" } },
	{ id = "las", n = "THE WILDWOOD", pod = "past the last street lamp", baza = "oboz", kraje = { "las1", "las2", "las3", "las4", "las5" } },
}
-- Strefa trzecia, pustynia, jest w budowie: w grze jeszcze jej nie widać. GOTOWA = true włącza ją dla wszystkich.
-- Do prób: atrybut Pustynia na workspace = "1".."5" (prawdziwa tylko ta kraina, reszta to puste zastępstwa) albo "0" (wszystkie prawdziwe); w sucho.mjs zmienna PUSTYNIA.
local GOTOWA = false
Sf.pustynia = GOTOWA and "0" or workspace:GetAttribute("Pustynia")
if Sf.pustynia then table.insert(Sf.L, { id = "pustynia", n = "THE LOST SANDS", pod = "where time stood still", baza = "karawan", kraje = { "pus1", "pus2", "pus3", "pus4", "pus5" } }) end
-- sekretne miejsca (Nory.luau) nazywają się jak ich kraina z literą n na początku: nlas1, nkanal2
local NORY = {}
for _, n in { "kanal1", "kanal2", "kanal3", "zlom1", "muzeum1", "muzeum2", "muzeum3", "las1", "las2", "las3", "las4", "las5" } do NORY["n" .. n] = n end
function Sf.nora(n) return "n" .. n end
function Sf.wNorze(m) return NORY[m] ~= nil end
-- kraina, do której należy sekretne miejsce (dla reszty plansz ta sama nazwa)
function Sf.rodzic(m) return NORY[m] or m end
-- z którego folderu danych bierze się obraz: kanały i muzeum mają po jednym sekretnym miejscu na trzy poziomy
function Sf.plansza(m) return NORY[m] and (m:match("^nkanal") or m:match("^nmuzeum") or m:match("^nzlom")) or m end
-- numer strefy dla nazwy planszy
function Sf.strefa(m) m = NORY[m] or m return (m == "oboz" or m:sub(1, 3) == "las") and 2 or (m == "karawan" or m:sub(1, 3) == "pus") and 3 or 1 end
-- plansza bazy, do której wraca się z podanej planszy
function Sf.baza(m) return Sf.L[Sf.strefa(m)].baza end
function Sf.wBazie(m) return m == "zaulek" or m == "oboz" or m == "karawan" end
-- napis przy wyjściu z krainy
function Sf.doBazy(m) return ({ "TO THE ALLEY", "TO THE CAMP", "TO THE CARAVAN" })[Sf.strefa(m)] end
return Sf
