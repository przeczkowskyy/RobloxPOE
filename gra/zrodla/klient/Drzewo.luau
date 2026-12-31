-- Drzewko umiejętności: trzy krainy klas (mag u góry, ranger po prawej, wojownik po lewej) i trzy pogranicza między nimi.
-- Układ opisany jest raz, dla krainy skierowanej w górę, a potem obrócony o 120 i 240 stopni. Miejsce heksu to { rząd w górę, pół-kolumna w prawo }.
-- Heks: { statystyka, ile } albo kilka naraz: { { statystyka, ile }, { statystyka, ile } }. Gdy grupa ma br, jej premie działają tylko z tą bronią w łapie.
local PAL = require(script.Parent.Paleta)
local D = { W = {}, LACZ = {}, KLASA = {} }

-- duże heksy przy drogach do szczytów i pograniczy (miejsca na umiejętności są teraz wszystkie otwarte od początku)
local SLOT = { n = "SKILL MASTER", ik = "umd", st = { { "umd", 10 }, { "odn", 5 } } }
-- kwiaty: C środkowy (broń klasy), L i R przy starcie, OL i OR dalsze, T szczyt; m = sześć heksów wokół, d = duży w środku
D.KLASY = {
	{
		id = "mag", n = "MAGE", c = PAL.fiolet, br = "rozdzka", ik = "rozdzka",
		start = { op = "Master of staffs and elements", st = { { "czar", 10 }, { "mp", 20 } }, bst = { { "tempo", 10 } } },
		dr = { T1 = { "czar", 6 }, T2 = { "mpr", 1 }, L1 = { "os", 8 }, L2 = { "res", 4 }, R1 = { "mp", 10 }, R2 = { "czar", 6 }, LC = { "mp", 12 }, CR = { "czar", 6 }, LO = { "os", 10 }, RO = { "nblysk", 12 }, CL = { "umd", 4 }, CP = { "kryt", 2 }, TL = { "odn", 4 }, TP = { "el", 3 } },
		C = { n = "STAFFS", br = "rozdzka", m = { { "czar", 8 }, { "tempo", 4 }, { "czar", 8 }, { "kryt", 3 }, { "czar", 10 }, { "tempo", 5 } },
			d = { n = "STAR CASTER", ik = "gwiazdy", st = { { "czar", 15 }, { "tempo", 8 } }, spec = "gwiazdy", op = "Basic shots fly in threes" } },
		L = { n = "WARDS", c = PAL.oslona, m = { { "os", 10 }, { "res", 4 }, { "os", 12 }, { "res", 5 }, { "os", 12 }, { "hp", 8 } },
			d = { n = "MANA SHIELD", ik = "manat", st = { { "os", 25 }, { "mp", 20 } }, spec = "manat", op = "Mana takes 30% of the damage" } },
		R = { n = "MANA", c = PAL.nieb, m = { { "mp", 10 }, { "mpr", 1 }, { "odn", 4 }, { "mp", 15 }, { "mpr", 1 }, { "odn", 5 } },
			d = { n = "ARCHMAGE", ik = "mp", st = { { "mp", 30 }, { "odn", 8 } }, spec = "mana", op = "Skills cost 20% less mana" } },
		OL = { n = "SPELLS", m = { { "umd", 5 }, { "czar", 8 }, { "odn", 4 }, { "umd", 6 }, { "czar", 8 }, { "umd", 5 } },
			d = { n = "ECHO", ik = "echo", st = { { "umd", 12 }, { "odn", 10 } }, spec = "echo", op = "25% chance for a free skill" } },
		OR = { n = "LIGHTNING", c = PAL.blysk, m = { { "blysk", 6 }, { "por", 10 }, { { "blysk", 5 }, { "nblysk", 10 } }, { "rblysk", 8 }, { "por", 12 }, { "blysk", 8 } },
			d = { n = "STORM CALLER", ik = "blysk", st = { { "blysk", 25 }, { "rblysk", 10 } }, spec = "burza", op = "Electric shock hits twice as hard" } },
		T = { n = "ELEMENTS", m = { { "el", 4 }, { "res", 4 }, { "el", 4 }, { "czar", 8 }, { "el", 4 }, { "umd", 5 } },
			d = { n = "ELEMENTALIST", ik = "el", st = { { "el", 15 }, { "res", 10 } }, spec = "zywiolak", op = "Freeze and shock need 20% fewer stacks" } },
		XL = { n = "ARCANA", c = PAL.nieb, m = { { "umd", 5 }, { { "mp", 10 }, { "odn", 2 } }, { "prz", 4 }, { "umd", 6 }, { { "czar", 5 }, { "prz", 3 } }, { "mpr", 1 } },
			d = { n = "OVERLOAD", ik = "nadmiar", st = { { "umd", 18 }, { "mpr", 2 } }, spec = "nadmiar", op = "At full mana skills deal 40% more damage" } },
		XR = { n = "PRISM", c = PAL.zlotoc, m = { { "prz", 4 }, { { "el", 3 }, { "umd", 3 } }, { "prz", 5 }, { "el", 4 }, { { "res", 3 }, { "os", 8 } }, { "prz", 4 } },
			d = { n = "PRISM MASTER", ik = "spektrum", st = { { "el", 10 }, { "prz", 15 } }, spec = "spektrum", op = "Hits also add a random element stack" } },
		-- XT = szybsze nakładanie podpalenia, zamrożenia i porażenia
		XT = { n = "CATALYST", c = PAL.fioletj, m = { { "nblysk", 15 }, { { "nogien", 8 }, { "nzimno", 8 } }, { "nzimno", 15 }, { "nogien", 15 }, { { "nblysk", 8 }, { "umd", 4 } }, { { "nzimno", 8 }, { "odn", 2 } } },
			d = { n = "CHAIN REACTION", ik = "nakl", st = { { "nogien", 20 }, { "nzimno", 20 }, { "nblysk", 20 } }, spec = "kataliz", op = "Skills add 3 stacks instead of 2" } },
		-- W = heksy z kilkoma premiami, Z = ryzykowne: duża premia i mała strata
		W = { { "BATTLE MAGE", { "czar", 5 }, { "os", 6 }, { "hp", 6 } }, { "FOCUS", { "czar", 6 }, { "mp", 8 }, { "kryt", 1 } }, { "SCHOLAR", { "umd", 4 }, { "odn", 2 }, { "mp", 6 } }, { "SPARK", { "blysk", 5 }, { "prz", 3 }, { "tempo", 2 } },
			{ "SAGE", { "czar", 6 }, { "res", 2 }, { "os", 6 } }, { "CONDUIT", { "el", 3 }, { "prz", 3 }, { "mp", 8 } }, { "MYSTIC", { "umd", 4 }, { "prz", 4 } }, { "CHANNELER", { "el", 3 }, { "umd", 4 } } },
		Z = { { "GLASS CANNON", { "umd", 20 }, { "hp", -25 } }, { "UNSTABLE MANA", { "czar", 22 }, { "mp", -20 } }, { "OVERCLOCK", { "odn", 12 }, { "mpr", -1 } }, { "RAW POWER", { "el", 10 }, { "res", -10 } } },
	},
	{
		id = "ranger", n = "RANGER", c = PAL.ziel, br = "luk", ik = "luk",
		start = { op = "Fast hunter with a bow", st = { { "szyb", 6 }, { "kryt", 5 } }, bst = { { "atk", 10 } } },
		dr = { T1 = { "atk", 5 }, T2 = { "kryt", 2 }, L1 = { "unik", 2 }, L2 = { "szyb", 3 }, R1 = { "kryt", 2 }, R2 = { "krytm", 8 }, LC = { "tempo", 4 }, CR = { "kryt", 2 }, LO = { "luck", 6 }, RO = { "krytm", 8 }, CL = { "zl", 8 }, CP = { "atk", 6 }, TL = { "unik", 2 }, TP = { "kryt", 2 } },
		C = { n = "BOWS", br = "luk", m = { { "atk", 8 }, { "tempo", 5 }, { "atk", 8 }, { "kryt", 3 }, { "atk", 10 }, { "krytm", 12 } },
			d = { n = "TWIN ARROWS", ik = "dwie", st = { { "atk", 10 }, { "tempo", 8 } }, spec = "dwie", op = "Basic shots fire a second arrow" } },
		L = { n = "AGILITY", m = { { "szyb", 3 }, { "unik", 2 }, { "tempo", 4 }, { "szyb", 4 }, { "unik", 3 }, { "tempo", 5 } },
			d = { n = "WIND WALKER", ik = "unik", st = { { "szyb", 8 }, { "unik", 6 } }, spec = "wiatr", op = "Roll returns twice as fast" } },
		R = { n = "PRECISION", c = PAL.zlotoc, m = { { "kryt", 3 }, { "krytm", 12 }, { "kryt", 3 }, { "krytm", 15 }, { "kryt", 3 }, { "atk", 6 } },
			d = { n = "SHARP EYE", ik = "kryt", st = { { "kryt", 8 }, { "krytm", 30 } }, spec = "przebicie", op = "Basic shots pierce enemies" } },
		OL = { n = "FORTUNE", c = PAL.zloto, m = { { "luck", 8 }, { "zl", 10 }, { "luck", 10 }, { "unik", 2 }, { "zl", 15 }, { "luck", 10 } },
			d = { n = "TREASURE HUNTER", ik = "skarb", st = { { "luck", 25 }, { "zl", 30 } }, spec = "skarb", op = "Enemies often drop a second item" } },
		OR = { n = "HUNT", m = { { "atk", 6 }, { "umd", 5 }, { "krytm", 10 }, { "atk", 8 }, { "tempo", 4 }, { "krytm", 12 } },
			d = { n = "AMBUSH", ik = "oko", st = { { "atk", 12 }, { "krytm", 20 } }, spec = "lowca", op = "First hit on an enemy always crits" } },
		T = { n = "SHADOWS", m = { { "unik", 2 }, { "szyb", 3 }, { "kryt", 3 }, { "krytm", 12 }, { "unik", 3 }, { "szyb", 4 } },
			d = { n = "SHADOW", ik = "cien", st = { { "unik", 8 }, { "szyb", 8 } }, spec = "cien", op = "After a roll your next hit is doubled" } },
		XL = { n = "LONG SHOTS", m = { { "atk", 6 }, { { "atk", 4 }, { "kryt", 2 } }, { "prza", 5 }, { "krytm", 10 }, { { "tempo", 3 }, { "szyb", 2 } }, { "atk", 8 } },
			d = { n = "HAWK", ik = "dystans", st = { { "atk", 12 }, { "prza", 10 } }, spec = "dystans", op = "Far enemies take up to 40% more damage" } },
		XR = { n = "NEEDLES", c = PAL.stal, m = { { "prza", 4 }, { { "kryt", 2 }, { "krytm", 6 } }, { "prza", 5 }, { "kryt", 3 }, { { "unik", 2 }, { "prza", 3 } }, { "krytm", 12 } },
			d = { n = "NEEDLE POINT", ik = "grot", st = { { "krytm", 25 }, { "prza", 15 } }, spec = "grot", op = "Crits ignore armor and resistance" } },
		XT = { n = "CONDUCTOR", c = PAL.blysk, m = { { "nblysk", 12 }, { { "nblysk", 8 }, { "kryt", 1 } }, { "nzimno", 15 }, { "blysk", 6 }, { { "nzimno", 8 }, { "krytm", 6 } }, { "nblysk", 15 } },
			d = { n = "PERFECT CONDUCTOR", ik = "nblysk", st = { { "nblysk", 25 }, { "nzimno", 25 } }, spec = "przewod", op = "Critical hits add twice as many stacks" } },
		W = { { "SCOUT", { "szyb", 2 }, { "atk", 4 }, { "unik", 1 } }, { "HUNTER", { "atk", 5 }, { "kryt", 1 }, { "krytm", 5 } }, { "TRICKSTER", { "luck", 6 }, { "unik", 1 }, { "szyb", 2 } }, { "SNIPER", { "atk", 5 }, { "prza", 3 }, { "krytm", 5 } },
			{ "NOMAD", { "szyb", 2 }, { "hp", 8 }, { "luck", 5 } }, { "STALKER", { "kryt", 2 }, { "unik", 2 }, { "tempo", 2 } }, { "FALCON", { "atk", 6 }, { "prza", 4 } }, { "VIPER", { "krytm", 8 }, { "prza", 4 } } },
		Z = { { "LIGHT STEPS", { "unik", 8 }, { "armor", -15 } }, { "ALL OR NOTHING", { "krytm", 35 }, { "kryt", -5 } }, { "GREED", { "luck", 30 }, { "hp", -20 } }, { "QUICK HANDS", { "tempo", 14 }, { "atk", -8 } } },
	},
	{
		id = "wojownik", n = "WARRIOR", c = PAL.czer, br = "miecz", ik = "miecz",
		start = { op = "Tough fighter with a sword", st = { { "hp", 25 }, { "armor", 10 } }, bst = { { "atk", 12 } } },
		dr = { T1 = { "atk", 5 }, T2 = { "hp", 10 }, L1 = { "atk", 5 }, L2 = { "armor", 6 }, R1 = { "hp", 10 }, R2 = { "hp", 12 }, LC = { "armor", 6 }, CR = { "hp", 10 }, LO = { "atk", 6 }, RO = { "hpr", 1 }, CL = { "krytm", 8 }, CP = { "atk", 6 }, TL = { "kolc", 2 }, TP = { "hp", 12 } },
		C = { n = "SWORDS", br = "miecz", m = { { "atk", 8 }, { "tempo", 4 }, { "atk", 8 }, { "krytm", 12 }, { "atk", 10 }, { "tempo", 5 } },
			d = { n = "BLADE MASTER", ik = "fala", st = { { "atk", 15 }, { "tempo", 8 } }, spec = "fala", op = "Every 3rd strike sends a shockwave" } },
		L = { n = "ARMOR", c = PAL.stal, m = { { "armor", 8 }, { "blok", 4 }, { "armor", 10 }, { "kolc", 3 }, { "armor", 10 }, { "blok", 5 } },
			d = { n = "IRON WALL", ik = "armor", st = { { "armor", 25 }, { "blok", 10 }, { "kolc", 5 } }, spec = "kolce", op = "Blocking hurts the attacker" } },
		R = { n = "HEALTH", c = PAL.czerj, m = { { "hp", 12 }, { "hpr", 1 }, { "hp", 15 }, { "hp", 15 }, { "hpr", 1 }, { "hp", 18 } },
			d = { n = "WILD HEART", ik = "hp", st = { { "hp", 45 }, { "hpr", 2 } }, spec = "mikst", op = "Health potion heals twice as much" } },
		OL = { n = "MIGHT", m = { { "atk", 6 }, { "krytm", 10 }, { "atk", 8 }, { "kryt", 3 }, { "atk", 8 }, { "krytm", 12 } },
			d = { n = "EXECUTIONER", ik = "kat", st = { { "atk", 15 }, { "krytm", 20 } }, spec = "kat", op = "Enemies below 30% health take 50% more" } },
		OR = { n = "BLOOD", m = { { "krad", 1 }, { "hp", 12 }, { "atk", 6 }, { "krad", 1 }, { "hp", 15 }, { "atk", 6 } },
			d = { n = "BERSERKER", ik = "szal", st = { { "atk", 15 }, { "krad", 2 } }, spec = "szal", op = "Below 40% health you hit 40% harder" } },
		T = { n = "TITANS", m = { { "hp", 15 }, { "armor", 8 }, { "atk", 8 }, { "hp", 18 }, { "armor", 10 }, { "atk", 8 } },
			d = { n = "TITAN", ik = "tytan", st = { { "hp", 40 }, { "armor", 20 } }, spec = "olbrzym", op = "25% more health, health powers your hits" } },
		XL = { n = "CRUSHING", c = PAL.stal, m = { { "prza", 5 }, { { "atk", 5 }, { "hp", 8 } }, { "prza", 5 }, { "atk", 8 }, { { "armor", 6 }, { "prza", 3 } }, { "krytm", 12 } },
			d = { n = "CRUSHER", ik = "mlot", st = { { "atk", 12 }, { "prza", 15 } }, spec = "mlot", op = "Each hit makes the next ones 4% stronger, up to 10 times" } },
		XR = { n = "FEAST", c = PAL.czerj, m = { { "hp", 15 }, { { "krad", 1 }, { "hp", 8 } }, { "hpr", 1 }, { "hp", 18 }, { { "atk", 5 }, { "hpr", 1 } }, { "krad", 1 } },
			d = { n = "BIG FEAST", ik = "uczta", st = { { "hp", 30 }, { "krad", 2 } }, spec = "uczta", op = "Defeating an enemy heals 10% of your health" } },
		XT = { n = "BRAND", c = PAL.ogien, m = { { "nogien", 15 }, { { "nogien", 8 }, { "atk", 5 } }, { "ogien", 6 }, { "nogien", 15 }, { { "nogien", 8 }, { "hp", 8 } }, { "podp", 10 } },
			d = { n = "HOT IRON", ik = "nogien", st = { { "nogien", 35 }, { "podp", 15 } }, spec = "zelazo", op = "Burning can hold 12 stacks instead of 8" } },
		W = { { "SOLDIER", { "atk", 4 }, { "armor", 5 }, { "hp", 6 } }, { "VETERAN", { "hp", 10 }, { "atk", 4 } }, { "BRUISER", { "atk", 5 }, { "krytm", 5 }, { "hp", 6 } }, { "RAIDER", { "atk", 5 }, { "tempo", 2 }, { "prza", 3 } },
			{ "GUARDIAN", { "armor", 6 }, { "hp", 8 }, { "res", 2 } }, { "GLADIATOR", { "atk", 5 }, { "hp", 8 }, { "tempo", 2 } }, { "BREAKER", { "atk", 6 }, { "prza", 4 } }, { "LEECH", { "krad", 1 }, { "hp", 10 } } },
		Z = { { "RECKLESS", { "atk", 20 }, { "armor", -15 } }, { "BLOOD PACT", { "krad", 4 }, { "hp", -30 } }, { "HEAVY ARMOR", { "armor", 30 }, { "szyb", -5 } }, { "BRUTE FORCE", { "prza", 15 }, { "tempo", -5 } } },
	},
}
-- pogranicze i leży między klasą i oraz następną (zgodnie z ruchem wskazówek); P = dojście od klasy i, Q = od następnej; hyb = heks łączący obie klasy
D.POGR = {
	{ n = "COLD", c = PAL.zimno, dw = "Mage / Ranger", m = { { "zimno", 6 }, { "roz", 10 }, { { "zimno", 5 }, { "nzimno", 10 } }, { "rzimno", 8 }, { "roz", 15 }, { "zimno", 8 } },
		d = { n = "FROSTBITE", ik = "zimno", st = { { "zimno", 25 }, { "rzimno", 10 } }, spec = "mroz", op = "Enemies stay frozen twice as long" },
		P = { { "zimno", 5 }, { "czar", 6 }, { "umd", 4 }, { "zimno", 5 } }, Q = { { "zimno", 5 }, { "szyb", 3 }, { "luck", 6 }, { "zimno", 5 } },
		hyb = { n = "RICOCHET", ik = "odbij", st = { { "kryt", 5 }, { "umd", 8 } }, spec = "odbij", op = "Basic shots bounce to another enemy" },
		-- G brama przy starcie, s1 i s2 ścieżka wzdłuż granicy, H duży heks z przebiciem, s3, P6-P8 i Q6-Q8 dojścia, D dalszy kwiat
		dr = { P6 = { "czar", 5 }, Q6 = { "szyb", 2 }, s1 = { "nzimno", 12 }, s2 = { "zimno", 5 }, P7 = { "umd", 4 }, Q7 = { "krytm", 8 } },
		W = { G = { "CROSSROADS", { "czar", 4 }, { "atk", 4 }, { "mp", 6 } }, s3 = { "SLEET", { "zimno", 5 }, { "prz", 3 } }, P8 = { "SNOWFALL", { "zimno", 5 }, { "umd", 3 } }, Q8 = { "ICE ARROW", { "zimno", 5 }, { "atk", 4 } } },
		H = { n = "ARCANE BREACH", ik = "prz", st = { { "prz", 12 }, { "umd", 6 }, { "kryt", 3 } } },
		D = { n = "BLIZZARD", c = PAL.zimno, m = { { "roz", 10 }, { { "zimno", 5 }, { "prz", 3 } }, { "prz", 4 }, { "nzimno", 15 }, { { "roz", 8 }, { "os", 6 } }, { "prz", 4 } },
			d = { n = "AVALANCHE", ik = "lawina", st = { { "roz", 25 }, { "prz", 10 } }, spec = "lawina", op = "Shatter reaches twice as far" } } },
	{ n = "DUEL", c = PAL.zlotoc, dw = "Ranger / Warrior", m = { { "tempo", 4 }, { "kryt", 3 }, { "krad", 1 }, { "unik", 2 }, { "krytm", 12 }, { "tempo", 5 } },
		d = { n = "DUELIST", ik = "taniec", st = { { "tempo", 10 }, { "unik", 5 }, { "kryt", 5 } }, spec = "taniec", op = "Each dodge heals 8% of your health" },
		P = { { "kryt", 2 }, { "unik", 2 }, { "krytm", 8 }, { "tempo", 4 } }, Q = { { "armor", 6 }, { "tempo", 4 }, { "atk", 6 }, { "tempo", 4 } },
		hyb = { n = "FLEET FOOT", ik = "zwinny", st = { { "szyb", 8 }, { "tempo", 5 } }, spec = "zwinny", op = "Half of Movement Speed also speeds up attacks" },
		dr = { P6 = { "atk", 5 }, Q6 = { "hp", 8 }, s1 = { "tempo", 3 }, s2 = { "prza", 4 }, P7 = { "kryt", 2 }, Q7 = { "armor", 6 } },
		W = { G = { "CROSSROADS", { "atk", 5 }, { "szyb", 2 }, { "hp", 6 } }, s3 = { "DUEL STANCE", { "tempo", 3 }, { "prza", 3 } }, P8 = { "DAGGER", { "kryt", 2 }, { "tempo", 3 } }, Q8 = { "BRAWLER", { "atk", 5 }, { "tempo", 2 } } },
		H = { n = "WEAK SPOT", ik = "prza", st = { { "prza", 12 }, { "kryt", 3 }, { "krytm", 10 } } },
		D = { n = "FRENZY", c = PAL.zlotoc, m = { { "tempo", 4 }, { { "kryt", 2 }, { "atk", 4 } }, { "prza", 4 }, { "krytm", 12 }, { { "tempo", 3 }, { "krytm", 6 } }, { "unik", 2 } },
			d = { n = "WHIRLWIND", ik = "rozped", st = { { "tempo", 8 }, { "krytm", 20 } }, spec = "rozped", op = "Each crit speeds up attacks by 5%, up to 8 times" } } },
	{ n = "FIRE", c = PAL.ogien, dw = "Warrior / Mage", m = { { "ogien", 6 }, { "podp", 10 }, { { "ogien", 5 }, { "nogien", 10 } }, { "rogien", 8 }, { "podp", 15 }, { "ogien", 8 } },
		d = { n = "PYROMANCER", ik = "ogien", st = { { "ogien", 25 }, { "rogien", 10 } }, spec = "zar", op = "Burning lasts twice as long" },
		P = { { "hp", 10 }, { "ogien", 5 }, { "atk", 6 }, { "ogien", 5 } }, Q = { { "os", 8 }, { "ogien", 5 }, { "czar", 6 }, { "ogien", 5 } },
		hyb = { n = "RUNE BLADE", ik = "runy", st = { { "atk", 8 }, { "czar", 8 } }, spec = "runy", op = "Half of Spell Damage also powers swords and bows" },
		dr = { P6 = { "hp", 8 }, Q6 = { "czar", 5 }, s1 = { "nogien", 12 }, s2 = { "ogien", 5 }, P7 = { "atk", 5 }, Q7 = { "podp", 8 } },
		W = { G = { "CROSSROADS", { "atk", 4 }, { "czar", 4 }, { "hp", 6 } }, s3 = { "SCORCH", { "ogien", 5 }, { "prz", 3 } }, P8 = { "EMBER", { "ogien", 5 }, { "hp", 8 } }, Q8 = { "KINDLE", { "ogien", 5 }, { "czar", 4 } } },
		H = { n = "MOLTEN EDGE", ik = "prz", st = { { "prz", 8 }, { "prza", 8 }, { "ogien", 10 } } },
		D = { n = "PHOENIX", c = PAL.ogien, m = { { "hp", 12 }, { { "ogien", 5 }, { "prz", 3 } }, { "podp", 10 }, { "nogien", 15 }, { { "hp", 8 }, { "podp", 8 } }, { "prz", 4 } },
			d = { n = "PHOENIX HEART", ik = "feniks", st = { { "ogien", 15 }, { "hp", 25 } }, spec = "feniks", op = "Once a minute you rise from death in flames" } } },
}

-- ---------- układ ----------
local KWIAT = { C = { 12, 0 }, L = { 8, -12 }, R = { 8, 12 }, OL = { 16, -12 }, OR = { 16, 12 }, T = { 20, 0 }, XL = { 22, -12 }, XR = { 22, 12 }, XT = { 26, 0 } }
-- miejsca heksów z kilkoma premiami i ryzykownych
local WM = { { 9, -3 }, { 9, 3 }, { 16, -6 }, { 16, 6 }, { 20, -6 }, { 20, 6 }, { 22, -6 }, { 22, 6 } }
local RM = { { 11, -9 }, { 11, 9 }, { 24, -6 }, { 24, 6 } }
-- płatki od dolnego, zgodnie z ruchem wskazówek
local PLA = { { -2, 0 }, { -1, -3 }, { 1, -3 }, { 2, 0 }, { 1, 3 }, { -1, 3 } }
local DR = { T1 = { 6, 0 }, T2 = { 8, 0 }, L1 = { 5, -3 }, L2 = { 6, -6 }, R1 = { 5, 3 }, R2 = { 6, 6 }, LC = { 10, -6 }, CR = { 10, 6 }, LO = { 12, -12 }, RO = { 12, 12 }, CL = { 14, -6 }, CP = { 14, 6 }, TL = { 18, -6 }, TP = { 18, 6 } }
local POL = { "S T1", "T1 T2", "T2 C1", "S L1", "L1 L2", "L2 L6", "S R1", "R1 R2", "R2 R2_", "L5 LC", "LC C2", "C6 CR", "CR R3_", "L4 LO", "LO OL1", "R4_ RO", "RO OR1", "C3 CL", "CL OL6", "C5 CP", "CP OR2", "C4 SL", "SL T_1", "OL5 TL", "TL T_2", "OR3 TP", "TP T_6",
	"OL4 XL1", "OR4 XR1", "T_3 W7", "W7 XL6", "T_5 W8", "W8 XR2",
	"T2 W1", "W1 LC", "T2 W2", "W2 CR", "CL W3", "W3 TL", "CP W4", "W4 TP", "TL W5", "W5 W7", "TP W6", "W6 W8",
	"LC Z1", "Z1 LO", "CR Z2", "Z2 RO", "W7 Z3", "Z3 XL5", "W8 Z4", "Z4 XR3", "T4 XT1", "Z3 XT2", "Z4 XT6" }
-- miejsce w krainie k (0, 1, 2) w promieniach małego heksu: x w prawo, y w dół
local function miejsce(p, k)
	local x, y = p[2] * .8660254, -p[1] * 1.5
	local a = math.rad(120 * k)
	return x * math.cos(a) - y * math.sin(a), x * math.sin(a) + y * math.cos(a)
end
local imie = {}
local function heks(id, p, k, e)
	e.x, e.y = miejsce(p, k)
	e.obok, e.id = {}, id -- id = nazwa heksu; po niej zapisuje się postęp
	e.ik = e.d and e.d.ik or e.ik or e.st[1][1]
	table.insert(D.W, e)
	imie[id] = #D.W
	return #D.W
end
-- jedna premia albo kilka: zawsze oddaje listę
local function lista(b) return type(b[1]) == "table" and b or { b } end
-- heks z nazwą i kilkoma premiami: { nazwa, premia, premia, ... }
local function wiele(id, p, k, q, typ, s, kol)
	local st = {}
	for i = 2, #q do st[i - 1] = q[i] end
	heks(id, p, k, { typ = typ, gal = { n = q[1], c = kol }, s = s, st = st, d = { n = q[1], ik = st[1][1] } })
end
-- premie grupy z bronią trafiają do bst, pozostałe do st
local function premie(e, gr, st) if gr.br then e.br, e.bst, e.st = gr.br, st, {} e.ik = e.ik or st[1][1] else e.st = st end return e end
local function kwiat(id, sr, k, gr, strefa, typ)
	gr.c = gr.c or D.KLASY[strefa] and D.KLASY[strefa].c
	heks(id .. 0, sr, k, premie({ typ = typ or "d", gal = gr, d = gr.d, s = strefa }, gr, gr.d.st))
	for i, o in PLA do heks(id .. i, { sr[1] + o[1], sr[2] + o[2] }, k, premie({ typ = "m", gal = gr, s = strefa }, gr, lista(gr.m[i]))) end
end
local function lacz(a, b)
	local x, y = a == 0 and 0 or imie[a], imie[b]
	assert(x and y, `drzewko: brak heksu {a} {b}`)
	if x > 0 then table.insert(D.W[x].obok, y) end
	table.insert(D.W[y].obok, x)
	table.insert(D.LACZ, { x, y })
end
for i, q in D.KLASY do
	local k, p = i - 1, i .. ":"
	local gr = { n = q.n, c = q.c }
	D.KLASA[i] = heks(p .. "S", { 4, 0 }, k, { typ = "k", kl = i, gal = gr, s = i, d = { n = q.n, ik = q.ik, op = q.start.op, st = q.start.st }, st = q.start.st, bst = q.start.bst, br = q.br })
	for n, m in DR do heks(p .. n, m, k, { typ = "m", gal = { n = q.n .. " PATH", c = q.c }, s = i, st = { q.dr[n] } }) end
	heks(p .. "SL", { 16, 0 }, k, { typ = "d", gal = gr, s = i, d = SLOT, st = SLOT.st })
	for n, m in KWIAT do kwiat(p .. n .. "_", m, k, q[n], i, n == "T" and "t" or nil) end
	for j, m in WM do wiele(p .. "W" .. j, m, k, q.W[j], "w", i, q.c) end
	for j, m in RM do wiele(p .. "Z" .. j, m, k, q.Z[j], "r", i, PAL.czerc) end
end
for i, q in D.POGR do
	local k, p = i - 1, i .. ":"
	kwiat(p .. "B_", { 9, 27 }, k, q, 3 + i)
	local gr = { n = q.n .. " PATH", c = q.c }
	for j, m in { { 10, 18 }, { 9, 21 }, { 14, 18 }, { 12, 24 } } do
		heks(p .. "P" .. j, m, k, { typ = "m", gal = gr, s = 3 + i, st = { q.P[j] } })
		heks(p .. "Q" .. j, { m[1], -m[2] }, k + 1, { typ = "m", gal = gr, s = 3 + i, st = { q.Q[j] } })
	end
	heks(p .. "P5", { 13, 21 }, k, { typ = "d", gal = gr, s = 3 + i, d = SLOT, st = SLOT.st })
	heks(p .. "Q5", { 13, -21 }, k + 1, { typ = "d", gal = gr, s = 3 + i, d = q.hyb, st = q.hyb.st })
	-- wczesne przejście: brama tuż za startem i ścieżka wzdłuż granicy aż do kwiatu pogranicza, dalej drugi kwiat
	kwiat(p .. "D_", { 12, 36 }, k, q.D, 3 + i)
	for id, m in { P6 = { 4, 6 }, s1 = { 4, 12 }, s2 = { 6, 18 }, P7 = { 13, 27 } } do heks(p .. id, m, k, { typ = "m", gal = gr, s = 3 + i, st = { q.dr[id] } }) end
	for id, m in { Q6 = { 4, -6 }, Q7 = { 13, -27 } } do heks(p .. id, m, k + 1, { typ = "m", gal = gr, s = 3 + i, st = { q.dr[id] } }) end
	for id, m in { G = { 3, 9 }, s3 = { 7, 21 }, P8 = { 14, 30 } } do wiele(p .. id, m, k, q.W[id], "w", 3 + i, q.c) end
	wiele(p .. "Q8", { 14, -30 }, k + 1, q.W.Q8, "w", 3 + i, q.c)
	D.W[imie[p .. "G"]].ik = "brama"
	heks(p .. "H", { 5, 15 }, k, { typ = "d", gal = gr, s = 3 + i, d = q.H, st = q.H.st })
end
for i = 1, 3 do
	local p, n = i .. ":", i % 3 + 1 .. ":"
	lacz(0, p .. "S")
	for _, l in POL do
		local a, b = l:match("(%S+) (%S+)")
		-- "L6" to płatek 6 kwiatu L; "R2_" to płatek 2 kwiatu R, a "R2" to heks drogi
		local function kt(t)
			local f, j = t:match("^(%a+)(%d)_$")
			if not f then f, j = t:match("^(T)_(%d)$") end
			if not f and not DR[t] and not t:match("^[WZ]%d$") then f, j = t:match("^(%a+)(%d)$") end
			return p .. (f and f .. "_" .. j or t)
		end
		lacz(kt(a), kt(b))
	end
	for f in KWIAT do for j = 1, 6 do lacz(p .. f .. "_" .. j, p .. f .. "_" .. j % 6 + 1) end lacz(p .. f .. "_0", p .. f .. "_4") end
	-- pogranicze: krótsza droga od bliższych kwiatów i dłuższa, przez duże heksy, od dalszych
	for _, f in { "B_", "D_" } do for j = 1, 6 do lacz(p .. f .. j, p .. f .. j % 6 + 1) end end
	lacz(p .. "R_5", p .. "P1") lacz(p .. "P1", p .. "P2") lacz(p .. "OR_6", p .. "P3") lacz(p .. "P3", p .. "P5") lacz(p .. "P5", p .. "P4")
	lacz(n .. "L_3", p .. "Q1") lacz(p .. "Q1", p .. "Q2") lacz(n .. "OL_2", p .. "Q3") lacz(p .. "Q3", p .. "Q5") lacz(p .. "Q5", p .. "Q4")
	local function naj(z, f)
		local w, nd = nil, nil
		for j = 1, 6 do
			local e = D.W[imie[p .. f .. j]]
			local d = z and math.sqrt((e.x - z.x) ^ 2 + (e.y - z.y) ^ 2) or -math.sqrt(e.x * e.x + e.y * e.y)
			if not nd or d < nd - .01 then w, nd = p .. f .. j, d end
		end
		return w
	end
	for _, h in { "P2", "P4", "Q2", "Q4", "s3" } do lacz(p .. h, naj(D.W[imie[p .. h]], "B_")) end
	local koniec = naj(nil, "B_")
	lacz(p .. "B_0", koniec) lacz(p .. "D_0", naj(nil, "D_")) lacz(koniec, naj(D.W[imie[koniec]], "D_"))
	for _, l in { "P4 P7", "P7 P8", "Q4 Q7", "Q7 Q8", "P6 G", "Q6 G", "G s1", "s1 H", "H s2", "s2 s3" } do local a, b = l:match("(%S+) (%S+)") lacz(p .. a, p .. b) end
	for _, h in { "P8", "Q8" } do lacz(p .. h, naj(D.W[imie[p .. h]], "D_")) end
	lacz(p .. "R1", p .. "P6") lacz(n .. "L1", p .. "Q6") lacz(p .. "R_6", p .. "H") lacz(n .. "L_2", p .. "H")
end
D.NAZWY = { "Mage", "Ranger", "Warrior", D.POGR[1].dw, D.POGR[2].dw, D.POGR[3].dw }
return D
