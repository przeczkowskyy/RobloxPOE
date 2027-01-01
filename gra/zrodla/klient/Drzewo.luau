-- Drzewko umiejętności: trzy krainy klas (mag u góry, ranger po prawej, wojownik po lewej) i trzy pogranicza między nimi.
-- Miejsca heksów są w DrzewoUklad.luau: nierówno, jak w Path of Exile (Paweł, 31.12.2026). Robi je narzedzia/drzewko_uklad.py.
-- Heks: { statystyka, ile } albo kilka naraz: { { statystyka, ile }, { statystyka, ile } }. Gdy grupa ma br, jej premie działają tylko z tą bronią w łapie.
local PAL = require(script.Parent.Paleta)
local D = { W = {}, LACZ = {}, KLASA = {} }
-- Każda grupa to ścieżka (Paweł, 31.12.2026): idzie się od najsłabszego heksu, a najlepszy, duży, leży na jej końcu.
-- Im dalej od kotka, tym lepsze grupy: przy starcie słabsze i różne (E1, E2, G1, G2), w środku mocniejsze, na brzegu najlepsze i mistrzostwa broni.
-- Drogi między grupami to same heksy z cechą; gracz wybiera, którą dostaje. a = główna cecha klasy, l i p = główna sąsiada z lewej i z prawej
local CE = { { a = "int", l = "str", p = "dex" }, { a = "dex", l = "int", p = "str" }, { a = "str", l = "dex", p = "int" } }

D.CECHA = 5 -- tyle cechy daje heks drogi
D.WER = 2 -- numer układu: po zmianie dróg podnieść, a zapisy ze starszym układem dostaną wszystkie punkty z powrotem (Konto.luau)
-- duży heks w małych grupach na pograniczach
local SLOT = { n = "SKILL MASTER", ik = "umd", st = { { "umd", 10 }, { "odn", 5 } } }
-- grupy klasy: m = małe heksy po kolei od wejścia, d = duży na końcu
D.KLASY = {
	{
		id = "mag", n = "MAGE", c = PAL.fiolet, br = "rozdzka", ik = "rozdzka",
		start = { op = "Master of staffs and elements", st = { { "czar", 10 }, { "mp", 20 }, { "int", 10 } }, bst = { { "tempo", 10 } } },
		-- mistrzostwa broni na brzegach (Paweł, 31.12.2026): premie działają tylko z tym rodzajem broni w łapie (Rz.mistrz); rz = broń na obrazku
		M1 = { n = "STAFF MASTERY", c = PAL.zloto, br = "kostury", rz = "rozdzka", m = { { "tempo", 5 }, { "czar", 10 }, { "kryt", 4 }, { "czar", 12 }, { "tempo", 7 }, { "czar", 14 } },
			d = { n = "STAR CASTER", ik = "gwiazdy", st = { { "czar", 35 }, { "tempo", 14 } }, spec = "gwiazdy", op = "Basic shots fly in threes" } },
		M2 = { n = "STORM STAFF MASTERY", c = PAL.zloto, br = "burza", rz = "rozdzkae", m = { { "czar", 9 }, { "blysk", 8 }, { "nblysk", 19 }, { "blysk", 10 }, { "czar", 13 }, { "blysk", 12 } },
			d = { n = "THUNDERSTORM", ik = "blysk", st = { { "czar", 40 }, { "blysk", 35 }, { "nblysk", 35 } }, wzm = 60 } },
		M3 = { n = "WAND MASTERY", c = PAL.zloto, br = "rozdzki", rz = "rozdzkap", m = { { "kryt", 3 }, { "czar", 10 }, { "tempo", 6 }, { "czar", 12 }, { "kryt", 5 }, { "czar", 14 } },
			d = { n = "MAGIC PAW", ik = "czar", st = { { "czar", 45 }, { "tempo", 18 }, { "kryt", 10 } }, wzm = 40 } },
		L = { n = "WARDS", c = PAL.oslona, m = { { "res", 3 }, { "os", 10 }, { "hp", 15 }, { "os", 13 } },
			d = { n = "MANA SHIELD", ik = "manat", st = { { "os", 32 }, { "mp", 27 } }, spec = "manat", op = "Mana takes 30% of the damage" } },
		R = { n = "MANA", c = PAL.nieb, m = { { "mpr", 1 }, { "mp", 11 }, { "odn", 4 }, { "mp", 14 } },
			d = { n = "ARCHMAGE", ik = "mp", st = { { "mp", 36 }, { "odn", 10 } }, spec = "mana", op = "Skills cost 20% less mana" } },
		OL = { n = "SPELLS", m = { { "czar", 6 }, { "umd", 5 }, { "odn", 4 }, { "umd", 6 } },
			d = { n = "ECHO", ik = "echo", st = { { "umd", 15 }, { "odn", 13 } }, spec = "echo", op = "25% chance for a free skill" } },
		OR = { n = "LIGHTNING", c = PAL.blysk, m = { { "por", 9 }, { "blysk", 6 }, { "rblysk", 8 }, { "blysk", 8 } },
			d = { n = "STORM CALLER", ik = "blysk", st = { { "blysk", 32 }, { "rblysk", 13 } }, spec = "burza", op = "Electric shock hits twice as hard" } },
		T = { n = "ELEMENTS", m = { { "el", 4 }, { "res", 5 }, { "el", 5 }, { "czar", 11 }, { "el", 6 } },
			d = { n = "ELEMENTALIST", ik = "el", st = { { "el", 23 }, { "res", 16 } }, spec = "zywiolak", op = "Freeze and shock need 20% fewer stacks" } },
		XL = { n = "ARCANA", c = PAL.nieb, m = { { "prz", 3 }, { "umd", 5 }, { "mpr", 1 }, { "umd", 6 } },
			d = { n = "OVERLOAD", ik = "nadmiar", st = { { "umd", 23 }, { "mpr", 3 } }, spec = "nadmiar", op = "At full mana skills deal 40% more damage" } },
		XR = { n = "PRISM", c = PAL.zlotoc, m = { { "el", 3 }, { "prz", 4 }, { { "el", 3 }, { "umd", 3 } }, { "prz", 5 } },
			d = { n = "PRISM MASTER", ik = "spektrum", st = { { "el", 13 }, { "prz", 18 } }, spec = "spektrum", op = "Hits also add a random element stack" } },
		-- XT = szybsze nakładanie podpalenia, zamrożenia i porażenia
		XT = { n = "CATALYST", c = PAL.fioletj, m = { { "nblysk", 14 }, { "nzimno", 16 }, { "nblysk", 18 }, { "nogien", 20 }, { "nblysk", 22 } },
			d = { n = "CHAIN REACTION", ik = "nakl", st = { { "nogien", 35 }, { "nzimno", 35 }, { "nblysk", 35 } }, spec = "kataliz", op = "Skills add 3 stacks instead of 2" } },
		-- małe grupy: dwa heksy W z kilkoma premiami prowadzą do ryzykownego Z (duża premia i mała strata)
		W = { { "BATTLE MAGE", { "czar", 5 }, { "os", 6 }, { "hp", 6 } }, { "FOCUS", { "czar", 6 }, { "mp", 8 }, { "kryt", 1 } }, { "SCHOLAR", { "umd", 4 }, { "odn", 2 }, { "mp", 6 } }, { "SPARK", { "blysk", 5 }, { "prz", 3 }, { "tempo", 2 } },
			{ "SAGE", { "czar", 6 }, { "res", 2 }, { "os", 6 } }, { "CONDUIT", { "el", 3 }, { "prz", 3 }, { "mp", 8 } }, { "MYSTIC", { "umd", 4 }, { "prz", 4 } }, { "CHANNELER", { "el", 3 }, { "umd", 4 } } },
		Z = { { "GLASS CANNON", { "umd", 20 }, { "hp", -25 } }, { "UNSTABLE MANA", { "czar", 22 }, { "mp", -20 } }, { "OVERCLOCK", { "odn", 12 }, { "mpr", -1 } }, { "RAW POWER", { "el", 10 }, { "res", -10 } } },
		-- E1, E2, G1, G2 leżą przy starcie i są słabsze; N1, N2 w środku; K na brzegu: duża moc z wadą (propozycja)
		E1 = { n = "WISDOM", c = PAL.nieb, m = { { "mp", 7 }, { "czar", 6 }, { "umd", 4 } }, d = { n = "WISE CAT", ik = "umd", st = { { "umd", 11 }, { "int", 8 } } } },
		E2 = { n = "CURIOSITY", m = { { "tempo", 2 }, { "odn", 3 }, { "kryt", 3 } }, d = { n = "QUICK MIND", ik = "odn", st = { { "odn", 9 }, { "tempo", 6 } } } },
		G1 = { n = "RITUAL", c = PAL.oslona, m = { { "hp", 8 }, { "res", 3 }, { "os", 9 } }, d = { n = "ELDER", ik = "os", st = { { "os", 16 }, { "res", 8 }, { "hp", 16 } } } },
		G2 = { n = "STARGAZING", c = PAL.fioletj, m = { { "czar", 4 }, { "kryt", 2 }, { "el", 3 } }, d = { n = "COMET", ik = "el", st = { { "el", 8 }, { "czar", 9 }, { "kryt", 3 } } } },
		N1 = { n = "DEEP MANA", c = PAL.nieb, m = { { "mpr", 1 }, { "mp", 11 }, { "umd", 5 }, { "mp", 14 } }, d = { n = "ENDLESS WELL", ik = "mpr", st = { { "mp", 63 }, { "mpr", 4 } } } },
		N2 = { n = "WITCHCRAFT", m = { { "prz", 3 }, { "umd", 5 }, { "odn", 4 }, { "umd", 6 } }, d = { n = "WITCH CAT", ik = "umd", st = { { "umd", 27 }, { "prz", 10 } } } },
		K = { n = "GENIUS", c = PAL.zlotoc, m = { { "czar", 8 }, { "umd", 6 }, { "czar", 10 }, { "umd", 7 }, { "czar", 13 } }, d = { n = "BIG BRAIN", ik = "umysl", st = { { "int", 20 } }, spec = "umysl", op = "+1% Spell and Skill Damage for every 3 Intelligence", wada = "30% less Health" } },
	},
	{
		id = "ranger", n = "RANGER", c = PAL.ziel, br = "luk", ik = "luk",
		start = { op = "Fast hunter with a bow", st = { { "szyb", 6 }, { "kryt", 5 }, { "dex", 10 } }, bst = { { "atk", 10 } } },
		-- mistrzostwa broni na brzegach (Paweł, 31.12.2026): premie działają tylko z tym rodzajem broni w łapie (Rz.mistrz); rz = broń na obrazku
		M1 = { n = "BOW MASTERY", c = PAL.zloto, br = "luki", rz = "luk", m = { { "tempo", 5 }, { "atk", 10 }, { "krytm", 16 }, { "atk", 12 }, { "tempo", 7 }, { "atk", 14 } },
			d = { n = "TWIN ARROWS", ik = "dwie", st = { { "atk", 20 }, { "tempo", 12 } }, spec = "dwie", op = "Basic shots fire a second arrow" } },
		M2 = { n = "CROSSBOW MASTERY", c = PAL.zloto, br = "kusza", rz = "luks", m = { { "prza", 5 }, { "atk", 10 }, { "kryt", 4 }, { "atk", 12 }, { "prza", 7 }, { "atk", 14 } },
			d = { n = "HEAVY BOLT", ik = "prza", st = { { "atk", 50 }, { "prza", 25 }, { "kryt", 8 } }, wzm = 50 } },
		M3 = { n = "CANNON MASTERY", c = PAL.zloto, br = "armata", rz = "luka", m = { { "wybt", 10 }, { "atk", 10 }, { "tempo", 6 }, { "atk", 12 }, { "wybt", 14 }, { "atk", 14 } },
			d = { n = "BIG BANG", ik = "ogien", st = { { "atk", 45 }, { "wybt", 50 }, { "tempo", 10 } }, wzm = 50 } },
		L = { n = "AGILITY", m = { { "unik", 2 }, { "szyb", 3 }, { "tempo", 5 }, { "szyb", 4 } },
			d = { n = "WIND WALKER", ik = "unik", st = { { "szyb", 10 }, { "unik", 7 } }, spec = "wiatr", op = "Roll returns twice as fast" } },
		R = { n = "PRECISION", c = PAL.zlotoc, m = { { "krytm", 9 }, { "kryt", 3 }, { "atk", 8 }, { "kryt", 4 } },
			d = { n = "SHARP EYE", ik = "kryt", st = { { "kryt", 10 }, { "krytm", 36 } }, spec = "przebicie", op = "Basic shots pierce enemies" } },
		OL = { n = "FORTUNE", c = PAL.zloto, m = { { "zl", 9 }, { "luck", 8 }, { "unik", 3 }, { "luck", 11 } },
			d = { n = "TREASURE HUNTER", ik = "skarb", st = { { "luck", 32 }, { "zl", 36 } }, spec = "skarb", op = "Enemies sometimes drop a second item" } },
		OR = { n = "HUNT", m = { { "umd", 4 }, { "atk", 7 }, { "krytm", 13 }, { "atk", 10 } },
			d = { n = "AMBUSH", ik = "oko", st = { { "atk", 15 }, { "krytm", 27 } }, spec = "lowca", op = "First hit on an enemy always crits" } },
		T = { n = "SHADOWS", m = { { "unik", 3 }, { "szyb", 4 }, { "unik", 3 }, { "kryt", 4 }, { "unik", 4 } },
			d = { n = "SHADOW", ik = "cien", st = { { "unik", 13 }, { "szyb", 13 } }, spec = "cien", op = "After a roll your next hit is doubled" } },
		XL = { n = "LONG SHOTS", m = { { "prza", 3 }, { "atk", 7 }, { "krytm", 13 }, { "atk", 10 } },
			d = { n = "HAWK", ik = "dystans", st = { { "atk", 15 }, { "prza", 13 } }, spec = "dystans", op = "Far enemies take up to 40% more damage" } },
		XR = { n = "NEEDLES", c = PAL.stal, m = { { "kryt", 2 }, { "prza", 4 }, { "krytm", 13 }, { "prza", 5 } },
			d = { n = "NEEDLE POINT", ik = "grot", st = { { "krytm", 32 }, { "prza", 18 } }, spec = "grot", op = "Crits ignore armor and resistance" } },
		XT = { n = "CONDUCTOR", c = PAL.blysk, m = { { "nblysk", 14 }, { "nzimno", 16 }, { "nblysk", 18 }, { "blysk", 10 }, { "nblysk", 22 } },
			d = { n = "PERFECT CONDUCTOR", ik = "nblysk", st = { { "nblysk", 41 }, { "nzimno", 41 } }, spec = "przewod", op = "Critical hits add twice as many stacks" } },
		W = { { "SCOUT", { "szyb", 2 }, { "atk", 4 }, { "unik", 1 } }, { "HUNTER", { "atk", 5 }, { "kryt", 1 }, { "krytm", 5 } }, { "TRICKSTER", { "luck", 6 }, { "unik", 1 }, { "szyb", 2 } }, { "SNIPER", { "atk", 5 }, { "prza", 3 }, { "krytm", 5 } },
			{ "NOMAD", { "szyb", 2 }, { "hp", 8 }, { "luck", 5 } }, { "STALKER", { "kryt", 2 }, { "unik", 2 }, { "tempo", 2 } }, { "FALCON", { "atk", 6 }, { "prza", 4 } }, { "VIPER", { "krytm", 8 }, { "prza", 4 } } },
		Z = { { "LIGHT STEPS", { "unik", 8 }, { "armor", -15 } }, { "ALL OR NOTHING", { "krytm", 35 }, { "kryt", -5 } }, { "GREED", { "luck", 30 }, { "hp", -20 } }, { "QUICK HANDS", { "tempo", 14 }, { "atk", -8 } } },
		-- E1, E2, G1, G2 leżą przy starcie i są słabsze; N1, N2 w środku; K na brzegu: duża moc z wadą (propozycja)
		E1 = { n = "INSTINCT", m = { { "kryt", 2 }, { "tempo", 3 }, { "luck", 8 } }, d = { n = "WHISKERS", ik = "cel", st = { { "kryt", 4 }, { "cel", 8 }, { "dex", 8 } } } },
		E2 = { n = "TRACKING", m = { { "atk", 4 }, { "krytm", 8 }, { "cel", 3 } }, d = { n = "TRACKER", ik = "atk", st = { { "atk", 11 }, { "cel", 6 } } } },
		G1 = { n = "MOONLIGHT", c = PAL.zielj, m = { { "el", 2 }, { "unik", 2 }, { "umd", 4 } }, d = { n = "MOON HUNTER", ik = "el", st = { { "el", 8 }, { "umd", 8 }, { "unik", 3 } } } },
		G2 = { n = "WILD", c = PAL.zlotoc, m = { { "atk", 4 }, { "tempo", 3 }, { "hp", 12 } }, d = { n = "WILD CAT", ik = "tempo", st = { { "tempo", 8 }, { "atk", 8 } } } },
		N1 = { n = "ACROBATICS", m = { { "szyb", 2 }, { "unik", 2 }, { "szyb", 3 }, { "unik", 3 } }, d = { n = "ACROBAT", ik = "unik", st = { { "unik", 10 }, { "szyb", 10 } } } },
		N2 = { n = "BULLSEYE", c = PAL.zlotoc, m = { { "kryt", 2 }, { "cel", 4 }, { "krytm", 13 }, { "cel", 5 } }, d = { n = "DEAD EYE", ik = "krytm", st = { { "cel", 13 }, { "krytm", 45 } } } },
		K = { n = "GRACE", c = PAL.zlotoc, m = { { "atk", 8 }, { "tempo", 5 }, { "atk", 10 }, { "tempo", 6 }, { "atk", 13 } }, d = { n = "DANCING PAWS", ik = "taniecl", st = { { "dex", 20 } }, spec = "taniecl", op = "+1% Attack Speed for every 4 Dexterity", wada = "You have no Armor at all" } },
	},
	{
		id = "wojownik", n = "WARRIOR", c = PAL.czer, br = "miecz", ik = "miecz",
		start = { op = "Tough fighter with a sword", st = { { "hp", 25 }, { "armor", 10 }, { "str", 10 } }, bst = { { "atk", 12 } } },
		-- mistrzostwa broni na brzegach (Paweł, 31.12.2026): premie działają tylko z tym rodzajem broni w łapie (Rz.mistrz); rz = broń na obrazku
		M1 = { n = "SHORT SWORD MASTERY", c = PAL.zloto, br = "krotka", rz = "miecz", m = { { "tempo", 5 }, { "atk", 10 }, { "krytm", 16 }, { "atk", 12 }, { "tempo", 7 }, { "atk", 14 } },
			d = { n = "BLADE MASTER", ik = "fala", st = { { "atk", 30 }, { "tempo", 14 } }, spec = "fala", op = "Every 3rd strike sends a shockwave", wzm = 20 } },
		M2 = { n = "LONG SWORD MASTERY", c = PAL.zloto, br = "dluga", rz = "dlugi", m = { { "krytm", 13 }, { "atk", 10 }, { "tempo", 6 }, { "atk", 12 }, { "krytm", 19 }, { "atk", 14 } },
			d = { n = "GIANT BLADE", ik = "atk", st = { { "atk", 45 }, { "krytm", 50 }, { "tempo", 10 } }, wzm = 45 } },
		M3 = { n = "HAMMER AND AXE MASTERY", c = PAL.zloto, br = "ciezka", rz = "dlugih", m = { { "krytm", 13 }, { "atk", 10 }, { "prza", 6 }, { "atk", 12 }, { "krytm", 19 }, { "atk", 14 } },
			d = { n = "EARTHBREAKER", ik = "tytan", st = { { "atk", 55 }, { "prza", 20 }, { "hp", 30 } }, wzm = 75 } },
		L = { n = "ARMOR", c = PAL.stal, m = { { "blok", 3 }, { "armor", 8 }, { "kolc", 3 }, { "armor", 11 } },
			d = { n = "IRON WALL", ik = "armor", st = { { "armor", 32 }, { "blok", 13 }, { "kolc", 6 } }, spec = "kolce", op = "Blocking hurts the attacker" } },
		R = { n = "HEALTH", c = PAL.czerj, m = { { "hpr", 1 }, { "hp", 13 }, { "hpr", 1 }, { "hp", 17 } },
			d = { n = "WILD HEART", ik = "hp", st = { { "hp", 59 }, { "hpr", 3 } }, spec = "mikst", op = "Health potion heals twice as much" } },
		OL = { n = "MIGHT", m = { { "krytm", 9 }, { "atk", 7 }, { "kryt", 3 }, { "atk", 10 } },
			d = { n = "EXECUTIONER", ik = "kat", st = { { "atk", 18 }, { "krytm", 27 } }, spec = "kat", op = "Enemies below 30% health take 50% more" } },
		OR = { n = "BLOOD", m = { { "hp", 11 }, { "krad", 1 }, { "atk", 8 }, { "krad", 1 } },
			d = { n = "BERSERKER", ik = "szal", st = { { "atk", 18 }, { "krad", 3 } }, spec = "szal", op = "Below 40% health you hit 40% harder" } },
		T = { n = "TITANS", m = { { "hp", 14 }, { "armor", 10 }, { "hp", 18 }, { "atk", 11 }, { "hp", 22 } },
			d = { n = "TITAN", ik = "tytan", st = { { "hp", 64 }, { "armor", 35 } }, spec = "olbrzym", op = "25% more health, health powers your hits" } },
		XL = { n = "CRUSHING", c = PAL.stal, m = { { "atk", 6 }, { "prza", 4 }, { "krytm", 13 }, { "prza", 5 } },
			d = { n = "CRUSHER", ik = "mlot", st = { { "atk", 15 }, { "prza", 18 } }, spec = "mlot", op = "Each hit makes the next ones 4% stronger, up to 10 times" } },
		XR = { n = "FEAST", c = PAL.czerj, m = { { "hpr", 1 }, { "hp", 13 }, { "krad", 1 }, { "hp", 17 } },
			d = { n = "BIG FEAST", ik = "uczta", st = { { "hp", 36 }, { "krad", 3 } }, spec = "uczta", op = "Defeating an enemy heals 10% of your health" } },
		XT = { n = "BRAND", c = PAL.ogien, m = { { "nogien", 14 }, { "ogien", 8 }, { "nogien", 18 }, { "podp", 17 }, { "nogien", 22 } },
			d = { n = "HOT IRON", ik = "nogien", st = { { "nogien", 59 }, { "podp", 23 } }, spec = "zelazo", op = "Burning can hold 12 stacks instead of 8" } },
		W = { { "SOLDIER", { "atk", 4 }, { "armor", 5 }, { "hp", 6 } }, { "VETERAN", { "hp", 10 }, { "atk", 4 } }, { "BRUISER", { "atk", 5 }, { "krytm", 5 }, { "hp", 6 } }, { "RAIDER", { "atk", 5 }, { "tempo", 2 }, { "prza", 3 } },
			{ "GUARDIAN", { "armor", 6 }, { "hp", 8 }, { "res", 2 } }, { "GLADIATOR", { "atk", 5 }, { "hp", 8 }, { "tempo", 2 } }, { "BREAKER", { "atk", 6 }, { "prza", 4 } }, { "LEECH", { "krad", 1 }, { "hp", 10 } } },
		Z = { { "RECKLESS", { "atk", 20 }, { "armor", -15 } }, { "BLOOD PACT", { "krad", 4 }, { "hp", -30 } }, { "HEAVY ARMOR", { "armor", 30 }, { "szyb", -5 } }, { "BRUTE FORCE", { "prza", 15 }, { "tempo", -5 } } },
		-- E1, E2, G1, G2 leżą przy starcie i są słabsze; N1, N2 w środku; K na brzegu: duża moc z wadą (propozycja)
		E1 = { n = "DRILL", m = { { "atk", 4 }, { "tempo", 3 }, { "cel", 3 } }, d = { n = "SERGEANT", ik = "cel", st = { { "atk", 9 }, { "cel", 6 }, { "tempo", 4 } } } },
		E2 = { n = "FAITH", c = PAL.stal, m = { { "hp", 8 }, { "os", 8 }, { "res", 4 } }, d = { n = "PALADIN", ik = "res", st = { { "res", 8 }, { "hp", 19 }, { "os", 11 } } } },
		G1 = { n = "BRAWLING", c = PAL.zlotoc, m = { { "kryt", 2 }, { "atk", 6 }, { "krytm", 10 } }, d = { n = "ALLEY CHAMPION", ik = "atk", st = { { "atk", 11 }, { "kryt", 4 }, { "tempo", 4 } } } },
		G2 = { n = "RUNES", c = PAL.czerj, m = { { "umd", 3 }, { "os", 8 }, { "el", 3 } }, d = { n = "RUNE KEEPER", ik = "umd", st = { { "umd", 9 }, { "el", 6 }, { "mp", 11 } } } },
		N1 = { n = "FORTRESS", c = PAL.stal, m = { { "blok", 3 }, { "armor", 8 }, { "kolc", 3 }, { "armor", 11 } }, d = { n = "CASTLE", ik = "armor", st = { { "armor", 36 }, { "blok", 10 } } } },
		N2 = { n = "VIGOR", c = PAL.czerj, m = { { "hpr", 1 }, { "hp", 13 }, { "hpr", 1 }, { "hp", 17 } }, d = { n = "BIG BELLY", ik = "hpr", st = { { "hp", 77 }, { "hpr", 3 } } } },
		K = { n = "POWER", c = PAL.zlotoc, m = { { "atk", 8 }, { "prza", 5 }, { "atk", 10 }, { "prza", 7 }, { "atk", 13 } }, d = { n = "MIGHTY PAWS", ik = "silacz", st = { { "str", 20 } }, spec = "silacz", op = "+1% Attack Damage for every 2 Strength", wada = "20% slower movement" } },
	},
}
-- pogranicze i leży między klasą i oraz następną (zgodnie z ruchem wskazówek); B, D i F to ścieżki na granicy, M to mistrzostwo broni. Małe grupy po obu stronach: s = dwa heksy, d = duży; hyb = heks łączący obie klasy
D.POGR = {
	{ n = "COLD", c = PAL.zimno, dw = "Mage / Ranger", m = { { "roz", 9 }, { "zimno", 6 }, { "rzimno", 8 }, { "zimno", 8 } },
		d = { n = "FROSTBITE", ik = "zimno", st = { { "zimno", 32 }, { "rzimno", 13 } }, spec = "mroz", op = "Enemies stay frozen twice as long" },
		hyb = { n = "RICOCHET", ik = "odbij", st = { { "kryt", 5 }, { "umd", 8 } }, spec = "odbij", op = "Basic shots bounce to another enemy" },
		MALE = { { s = { { "umd", 4 }, { "SNOWFALL", { "zimno", 5 }, { "umd", 3 } } }, d = "hyb" }, { s = { { "luck", 6 }, { "ICE ARROW", { "zimno", 5 }, { "atk", 4 } } }, d = "H" }, { s = { { "czar", 6 }, { "SLEET", { "zimno", 5 }, { "prz", 3 } } } }, { s = { { "krytm", 8 }, { "CROSSROADS", { "czar", 4 }, { "atk", 4 }, { "mp", 6 } } } } },
		H = { n = "ARCANE BREACH", ik = "prz", st = { { "prz", 12 }, { "umd", 6 }, { "kryt", 3 } } },
		D = { n = "BLIZZARD", c = PAL.zimno, m = { { "roz", 12 }, { "prz", 5 }, { "roz", 15 }, { "nzimno", 20 }, { "roz", 19 } },
			d = { n = "AVALANCHE", ik = "lawina", st = { { "roz", 41 }, { "prz", 16 } }, spec = "lawina", op = "Shatter reaches twice as far" } },
		F = { n = "SPIRIT", c = PAL.oslona, m = { { "os", 11 }, { "mp", 14 }, { "os", 14 }, { "mp", 17 }, { "os", 17 } }, d = { n = "GHOST SOUL", ik = "duch", st = { { "os", 30 } }, spec = "duch", op = "Your Energy Shield is doubled", wada = "40% less Health" } },
		M = { n = "ICE STAFF MASTERY", c = PAL.zloto, br = "lod", rz = "rozdzkaz", m = { { "czar", 9 }, { "zimno", 8 }, { "nzimno", 19 }, { "zimno", 10 }, { "czar", 13 }, { "zimno", 12 } },
			d = { n = "ICE AGE", ik = "zimno", st = { { "czar", 40 }, { "zimno", 35 }, { "nzimno", 35 } }, wzm = 50 } } },
	{ n = "DUEL", c = PAL.zlotoc, dw = "Ranger / Warrior", m = { { "kryt", 2 }, { "tempo", 4 }, { "krad", 1 }, { "tempo", 5 } },
		d = { n = "DUELIST", ik = "taniec", st = { { "tempo", 13 }, { "unik", 6 }, { "kryt", 6 } }, spec = "taniec", op = "Each dodge heals 8% of your health" },
		hyb = { n = "FLEET FOOT", ik = "zwinny", st = { { "szyb", 8 }, { "tempo", 5 } }, spec = "zwinny", op = "Half of Movement Speed also speeds up attacks" },
		MALE = { { s = { { "krytm", 8 }, { "DAGGER", { "kryt", 2 }, { "tempo", 3 } } }, d = "hyb" }, { s = { { "atk", 6 }, { "BRAWLER", { "atk", 5 }, { "tempo", 2 } } }, d = "H" }, { s = { { "kryt", 2 }, { "DUEL STANCE", { "tempo", 3 }, { "prza", 3 } } } }, { s = { { "armor", 6 }, { "CROSSROADS", { "atk", 5 }, { "szyb", 2 }, { "hp", 6 } } } } },
		H = { n = "WEAK SPOT", ik = "prza", st = { { "prza", 12 }, { "kryt", 3 }, { "krytm", 10 } } },
		D = { n = "FRENZY", c = PAL.zlotoc, m = { { "tempo", 5 }, { "prza", 5 }, { "tempo", 6 }, { "krytm", 17 }, { "tempo", 7 } },
			d = { n = "WHIRLWIND", ik = "rozped", st = { { "tempo", 13 }, { "krytm", 35 } }, spec = "rozped", op = "Each crit speeds up attacks by 5%, up to 8 times" } },
		F = { n = "DISCIPLINE", c = PAL.stal, m = { { "cel", 4 }, { "atk", 9 }, { "cel", 5 }, { "tempo", 6 }, { "cel", 6 } }, d = { n = "STEADY PAW", ik = "pewna", st = { { "atk", 35 } }, spec = "pewna", op = "Your attacks never miss", wada = "You can never crit" } },
		M = { n = "DAGGER MASTERY", c = PAL.zloto, br = "sztylet", rz = "mieczs", m = { { "tempo", 5 }, { "kryt", 4 }, { "krytm", 16 }, { "kryt", 4 }, { "tempo", 7 }, { "kryt", 5 } },
			d = { n = "ASSASSIN", ik = "cien", st = { { "kryt", 12 }, { "krytm", 40 }, { "tempo", 14 } }, wzm = 10 } } },
	{ n = "FIRE", c = PAL.ogien, dw = "Warrior / Mage", m = { { "podp", 9 }, { "ogien", 6 }, { "rogien", 8 }, { "ogien", 8 } },
		d = { n = "PYROMANCER", ik = "ogien", st = { { "ogien", 32 }, { "rogien", 13 } }, spec = "zar", op = "Burning lasts twice as long" },
		hyb = { n = "RUNE BLADE", ik = "runy", st = { { "atk", 8 }, { "czar", 8 } }, spec = "runy", op = "Half of Spell Damage also powers swords and bows" },
		MALE = { { s = { { "atk", 6 }, { "EMBER", { "ogien", 5 }, { "hp", 8 } } }, d = "hyb" }, { s = { { "czar", 6 }, { "KINDLE", { "ogien", 5 }, { "czar", 4 } } }, d = "H" }, { s = { { "atk", 5 }, { "SCORCH", { "ogien", 5 }, { "prz", 3 } } } }, { s = { { "podp", 8 }, { "CROSSROADS", { "atk", 4 }, { "czar", 4 }, { "hp", 6 } } } } },
		H = { n = "MOLTEN EDGE", ik = "prz", st = { { "prz", 8 }, { "prza", 8 }, { "ogien", 10 } } },
		D = { n = "PHOENIX", c = PAL.ogien, m = { { "hp", 14 }, { "podp", 14 }, { "hp", 18 }, { "nogien", 20 }, { "hp", 22 } },
			d = { n = "PHOENIX HEART", ik = "feniks", st = { { "ogien", 23 }, { "hp", 41 } }, spec = "feniks", op = "Once a minute you rise from death in flames" } },
		F = { n = "STONE", c = PAL.stal, m = { { "hp", 14 }, { "armor", 10 }, { "hp", 18 }, { "res", 6 }, { "hp", 22 } }, d = { n = "HEART OF STONE", ik = "kamien", st = { { "armor", 20 } }, spec = "kamien", op = "30% more Health", wada = "You can never dodge" } },
		M = { n = "FIRE STAFF MASTERY", c = PAL.zloto, br = "zar", rz = "rozdzkaf", m = { { "czar", 9 }, { "ogien", 8 }, { "podp", 16 }, { "ogien", 10 }, { "czar", 13 }, { "ogien", 12 } },
			d = { n = "WILDFIRE", ik = "ogien", st = { { "czar", 40 }, { "ogien", 35 }, { "podp", 35 } }, wzm = 50 } } },
}

-- ---------- układ ----------
local U = require(script.Parent.DrzewoUklad)
D.ZAS = U.ZAS
-- grupy klasy i ich nazwy w układzie; najlepsze na brzegu (T, XT, K i mistrzostwa broni) mają mocniejszą ramkę
local GRUPY = { "E1", "E2", "G1", "G2", "L", "R", "OL", "OR", "XL", "XR", "N1", "N2", "T", "XT", "K", "M1", "M2", "M3" }
local BRZEG = { T = true, XT = true, K = true, M1 = true, M2 = true, M3 = true }
local imie = {}
local ATR = { str = true, dex = true, int = true }
local function heks(id, x, y, e)
	e.x, e.y = x, y
	e.obok, e.id = {}, id -- id = nazwa heksu; po niej zapisuje się postęp
	e.ik = e.d and e.d.ik or e.ik or e.st[1][1]
	if e.typ == "m" then
		-- mały heks z cechą: gracz sam wybiera, którą dostanie. wyb = ile jej jest, baza = reszta premii, dom = cecha, gdy jeszcze nie wybrał
		local re, ile, dom = {}, 0, nil
		for _, b in e.st do if ATR[b[1]] then ile += b[2] dom = dom or b[1] else table.insert(re, b) end end
		if dom then e.wyb, e.dom, e.baza = ile, dom, re end
	end
	table.insert(D.W, e)
	imie[id] = #D.W
	return #D.W
end
-- jedna premia albo kilka: zawsze oddaje listę
local function lista(b) return type(b[1]) == "table" and b or { b } end
-- premie grupy z bronią trafiają do bst, pozostałe do st
local function premie(e, gr, st) if gr.br then e.br, e.bst, e.st = gr.br, st, {} e.ik = e.ik or st[1][1] else e.st = st end return e end
-- luk = o ile środek połączenia wygina się w bok
local function lacz(a, b, luk)
	local x, y = a == 0 and 0 or imie[a], imie[b]
	assert(x and y, `drzewko: brak heksu {a} {b}`)
	if x > 0 then table.insert(D.W[x].obok, y) end
	table.insert(D.W[y].obok, x)
	table.insert(D.LACZ, { x, y, luk })
end
-- ścieżka: heksy E po kolei od wejścia, duży na końcu; miejsca bierze z układu
local function sciezka(id, gr, E, nazwy)
	local g = U.G[id]
	assert(#g == 2 * #E + 2, `drzewko: grupa {id} ma inną długość niż w układzie`)
	gr.czl, gr.pod = {}, g[2] -- pod = 1: nazwa grupy pod dużym heksem, -1: nad nim
	local d = U.H[g[1]]
	local P = { { x = d[1], y = d[2] } }
	for i, e in E do
		table.insert(gr.czl, heks(id .. nazwy[i], g[2 * i + 1], g[2 * i + 2], e))
		table.insert(P, e)
	end
	-- połączenia lekko wygięte, żeby ścieżka była płynna: tyle, ile skręca na swoich końcach
	local function kat(i) return math.atan2(P[i + 1].y - P[i].y, P[i + 1].x - P[i].x) end
	local function skret(i) return i > 1 and i < #P and (kat(i) - kat(i - 1) + math.pi) % (2 * math.pi) - math.pi or 0 end
	for i = 1, #E do
		local l = math.sqrt((P[i + 1].x - P[i].x) ^ 2 + (P[i + 1].y - P[i].y) ^ 2)
		lacz(i == 1 and "a" .. g[1] or id .. nazwy[i - 1], id .. nazwy[i], -l * (skret(i) + skret(i + 1)) / 16)
	end
end
local function grupa(id, gr, strefa, typ)
	gr.c = gr.c or D.KLASY[strefa] and D.KLASY[strefa].c
	local E, nazwy = {}, {}
	for i, b in gr.m do E[i], nazwy[i] = premie({ typ = "m", gal = gr, s = strefa }, gr, lista(b)), i end
	table.insert(E, premie({ typ = typ or "d", gal = gr, d = gr.d, s = strefa, rz = gr.rz }, gr, gr.d.st)) table.insert(nazwy, 0)
	sciezka(id, gr, E, nazwy)
end
-- mała grupa: dwa heksy i większy na końcu; q.s = premia albo { nazwa, premia, premia }
local function mala(id, q, strefa, kol)
	local gr, E = { n = q.d.n, c = kol, mala = true }, {}
	for j, s in q.s do
		E[j] = { typ = "m", gal = gr, s = strefa, st = { s } }
		if type(s[2]) == "table" then E[j].typ, E[j].st = "w", table.move(s, 2, #s, 1, {}) E[j].d = { n = s[1], ik = E[j].st[1][1] } end
	end
	E[3] = { typ = q.typ or "d", gal = gr, s = strefa, d = q.d, st = q.d.st }
	sciezka(id, gr, E, { 1, 2, 3 })
end
for i, q in D.KLASY do
	local a = math.rad(120 * i - 210)
	D.KLASA[i] = heks(i .. ":S", 6 * math.cos(a), 6 * math.sin(a), { typ = "k", kl = i, gal = { n = q.n, c = q.c }, s = i, d = { n = q.n, ik = q.ik, op = q.start.op, st = q.start.st }, st = q.start.st, bst = q.start.bst, br = q.br })
	lacz(0, i .. ":S")
end
-- heksy dróg: sama cecha; w krainie klasy jej główna, przy granicy cecha sąsiada
for j, m in U.H do
	local k = (math.deg(math.atan2(m[2], m[1])) + 150) % 360 -- 0 = początek krainy maga, każda ma 120 stopni
	local i = k // 120 + 1
	local b = k % 120
	heks("a" .. j, m[1], m[2], { typ = "m", droga = true, gal = { n = D.KLASY[i].n .. " PATH", c = D.KLASY[i].c }, s = i, st = { { CE[i][b < 15 and "l" or b > 105 and "p" or "a"], D.CECHA } } })
end
for _, l in U.L do lacz("a" .. l[1], "a" .. l[2], l[3]) end
for _, l in U.S do lacz(l[1] .. ":S", "a" .. l[2]) end
for i, q in D.KLASY do
	local p = i .. ":"
	for _, n in GRUPY do grupa(p .. n .. "_", q[n], i, BRZEG[n] and "t" or nil) end
	for j, n in { "l1", "p1", "l2", "p2" } do
		local z = q.Z[j]
		mala(p .. n, { s = { q.W[2 * j - 1], q.W[2 * j] }, d = { n = z[1], ik = z[2][1], st = { z[2], z[3] } }, typ = "r" }, i, PAL.czerc)
	end
end
for i, q in D.POGR do
	local p = i .. ":"
	grupa(p .. "B_", q, 3 + i) grupa(p .. "D_", q.D, 3 + i, "t") grupa(p .. "F_", q.F, 3 + i, "t") grupa(p .. "M_", q.M, 3 + i, "t")
	for j, g in q.MALE do mala(p .. "m" .. j, { s = g.s, d = q[g.d] or SLOT }, 3 + i, q.c) end
end
D.NAZWY = { "Mage", "Ranger", "Warrior", D.POGR[1].dw, D.POGR[2].dw, D.POGR[3].dw }
return D
