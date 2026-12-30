-- Sklep: co można dokupić i za ile. Wszystkie ceny są tylko tutaj.
-- zl = cena w złocie, robux = cena w Robuxach, id = numer przepustki (game pass) z konta twórcy; dopóki go nie ma, kupno za Robuxy działa tylko na próbę w Studio
local Run = game:GetService("RunService")
local Po = require(script.Parent.Postac)
local Sk = {}
Sk.L = {
	rz2 = { n = "BAG PAGE 2", op = "18 more places", zl = 2500, str = 2, tab = "rz" },
	rz3 = { n = "BAG PAGE 3", op = "18 more places", zl = 10000, str = 3, tab = "rz" },
	rz4 = { n = "BAG PAGE 4", op = "18 more places", robux = 99, str = 4, tab = "rz" },
	rz5 = { n = "BAG PAGE 5", op = "18 more places", robux = 149, str = 5, tab = "rz" },
	in2 = { n = "OTHERS PAGE 2", op = "18 more places", zl = 5000, str = 2, tab = "in" },
	sk5 = { n = "STASH TAB 5", op = "84 more places", robux = 99, skr = 5 },
	sk6 = { n = "STASH TAB 6", op = "84 more places", robux = 149, skr = 6 },
	sk7 = { n = "STASH TAB 7", op = "84 more places", robux = 199, skr = 7 },
	sk8 = { n = "STASH TAB 8", op = "84 more places", robux = 249, skr = 8 },
	slot5 = { n = "FIFTH SKILL SLOT", op = "One more skill on the bar", robux = 199 },
}
function Sk.ma(k) local q = Sk.L[k] if q.skr then return Po.otwS >= q.skr end if q.tab then return Po.otw[q.tab] >= q.str end return Po.slot5 end
-- strony kupuje się po kolei
function Sk.kolej(k) local q = Sk.L[k] if q.skr then return Po.otwS == q.skr - 1 end return not q.tab or Po.otw[q.tab] == q.str - 1 end
local function daj(k)
	local q = Sk.L[k]
	if q.skr then Po.otwS = q.skr Po.wersja += 1 elseif q.tab then Po.otw[q.tab] = q.str Po.wersja += 1 else Po.slot5 = true Po.licz() end
end
-- zwraca: czy się udało i dlaczego nie
function Sk.kup(k, kot)
	local q = Sk.L[k]
	if Sk.ma(k) then return false end
	if not Sk.kolej(k) then return false, q.skr and `UNLOCK TAB {q.skr - 1} FIRST` or `UNLOCK PAGE {q.str - 1} FIRST` end
	if q.zl then
		if kot.zl < q.zl then return false, "NOT ENOUGH GOLD" end
		kot.zl -= q.zl daj(k)
		return true
	end
	-- prawdziwy zakup dojdzie razem z przepustkami; w Studio odblokowuje się od razu, żeby dało się to obejrzeć
	if not q.id and Run:IsStudio() then daj(k) return true end
	return false, "COMING SOON"
end
return Sk
