-- Unikaty: 36 rzeczy jedynych w swoim rodzaju. Nie da się ich ulepszać, za to mają mocne statystyki i własną moc, a niektóre także wadę.
-- Tu są nazwy, liczby i opisy; co robi moc, jest w Moce.luau, a wygląd w UniModele.luau. Zlecił Paweł 31.12.2026; nazwy, moce i liczby to nasza propozycja.
-- r = rodzaj (z niego bierze się miejsce, cena i to, z czym rzecz może być razem), sta = statystyki { co, od, do }: pierwsza jest prefiksem, reszta sufiksami
-- razy = ile pocisków leci naraz (karta liczy je razem)
-- st = stałe liczby (głównie wady), moc = { co robi, wiersze na kartę }, wada = wiersze wady, której nie widać w liczbach, smak = zdanie od autora na dole karty
-- Zasada: zwykłe obrażenia na sekundę są o jedną trzecią większe niż w zwykłych bazach (jednoręczne ok. 62, dwuręczne ok. 104, łuki ok. 50, kostury ok. 69)
local L = {
	-- jednoręczne
	{ id = "xmiecz1", r = "miecz", n = "SILVER CLAW", rodz = "One-Handed Claw", dmg = { 13, 17 }, as = 4.1, sta = { { "kryt", 10, 16 }, { "krytm", 40, 70 }, { "krwaw", 25, 40 }, { "tempo", 8, 14 } },
		moc = { "pazur", "Every 3rd hit claws twice more", "for half of the damage" }, smak = "Never trim it." },
	{ id = "xmiecz2", r = "miecz", n = "KITCHEN NIGHTMARE", rodz = "One-Handed Axe", dmg = { 24, 32 }, as = 2.25, sta = { { "atk", 35, 55 }, { "prza", 20, 35 }, { "krad", 3, 5 } }, st = { { "hp", -35 } },
		moc = { "kucharz", "Enemies below 20% Health die at once,", "bosses and elites take 50% more instead" }, smak = "The chef is still looking for it." },
	-- dwuręczne
	{ id = "xdlugi1", r = "dlugi", n = "THE LAST SARDINE", rodz = "Two-Handed Hammer", dmg = { 56, 76 }, as = 1.6, cios = 4, zas = .75, op = "Every hit slams the ground", sta = { { "slam", 90, 140 }, { "krytm", 50, 90 }, { "hp", 40, 70 } }, st = { { "szyb", -20 } },
		moc = { "sardynka", "Every 4th hit shakes the whole yard:", "full damage to everyone far around you" }, smak = "Best before: never." },
	{ id = "xdlugi2", r = "dlugi", n = "WINTER'S TOOTH", dmg = { 39, 53 }, as = 2, zas = .8, zyw = "zimno", sta = { { "zimno", 35, 55 }, { "nzimno", 40, 60 }, { "krytm", 40, 70 } }, st = { { "szyb", -12 } },
		moc = { "zima", "Defeated enemies burst into ice and", "freeze the ones standing next to them" }, smak = "It snows wherever you nap." },
	-- łuki
	{ id = "xluk1", r = "luk", n = "STORMSTRING", dmg = { 17, 24 }, as = 2.45, zyw = "blysk", sta = { { "blysk", 30, 50 }, { "nblysk", 30, 50 }, { "kryt", 8, 14 }, { "tempo", 8, 14 } },
		moc = { "burza", "Lightning jumps from every arrow hit", "to 3 more enemies for half damage" }, smak = "Do not tune in the rain." },
	{ id = "xluk2", r = "luk", n = "NEEDLE AND THREAD", dmg = { 10, 13 }, as = 2.5, strz = "igla", razy = 3, sta = { { "atk", 25, 40 }, { "krwaw", 20, 35 }, { "prza", 20, 35 } },
		moc = { "igly", "Shoots 3 needles at once" }, smak = "Grandma was a sniper." },
	-- kostury
	{ id = "xrozdzka1", r = "rozdzka", n = "THE THIRD EYE", rodz = "Wand", strz = "oko", cdmg = { 30, 40 }, as = 2, sta = { { "czar", 25, 45 }, { "kryc", 12, 22 }, { "mp", 40, 70 } },
		moc = { "oko", "Every 5th shot opens the eye:", "8 more shots fly out all around" }, smak = "It saw you eat the butter." },
	{ id = "xrozdzka2", r = "rozdzka", n = "FALLING STAR", rodz = "Wand", strz = "spadajaca", cdmg = { 20, 27 }, as = 2.95, sta = { { "kryc", 16, 26 }, { "krytm", 40, 70 }, { "czar", 20, 35 } }, st = { { "mp", -20 } },
		moc = { "gwiazda", "Critical hits call down a star:", "150% Spell Damage all around" }, smak = "Make a wish. Then duck." },
	-- tarcze
	{ id = "xtarcza1", r = "tarczaz", n = "THE LID", armor = 18, blok = 75, sta = { { "kolc", 40, 70 }, { "armor", 15, 25 }, { "hp", 40, 70 } },
		moc = { "pokrywa", "Blocked hits bounce back", "three times as hard" }, smak = "Smells like victory. And fish." },
	{ id = "xtarcza2", r = "tarczad", n = "THE NAP WALL", armor = 12, blok = 60, sta = { { "hp", 60, 100 }, { "hpr", 4, 7 }, { "res", 10, 16 } }, st = { { "szyb", -8 } },
		moc = { "poduszka", "While you block you heal", "5% of your Health every second" }, smak = "Five more minutes." },
	-- kołczany
	{ id = "xkolczan1", r = "kolczan", n = "BOTTOMLESS TIN", sta = { { "tempo", 12, 20 }, { "atk", 18, 30 }, { "kryt", 6, 10 } },
		moc = { "puszka", "Every 5th shot is a free volley", "of 5 arrows more" }, smak = "Nobody ever saw the last one." },
	{ id = "xkolczan2", r = "kolczan", n = "THE PORCUPINE", sta = { { "krwaw", 20, 35 }, { "krytm", 30, 50 }, { "prza", 15, 25 } },
		moc = { "jez", "Arrows fly through everyone and grow", "20% stronger with each enemy" }, smak = "Hug at your own risk." },
	-- do kostura
	{ id = "xfokus1", r = "fokus", n = "BLACK CAT'S EYE", sta = { { "czar", 22, 38 }, { "kryc", 10, 18 }, { "mp", 30, 50 } },
		moc = { "slepie", "After a skill your next 3 shots", "deal double damage" }, smak = "It blinks when you do not." },
	{ id = "xfokus2", r = "fokus", n = "HAUNTED FISHBOWL", sta = { { "el", 18, 30 }, { "odn", 12, 20 }, { "mpr", 3, 6 } },
		moc = { "ryba", "A ghost fish leaps at the nearest", "enemy: 90% Spell Damage each second" }, smak = "Bubbles was a good fish." },
	-- hełmy
	{ id = "xhelm1", r = "helmz", n = "CROWN OF CRUMBS", armor = 12, st = {}, sta = { { "hp", 40, 70 }, { "krytm", 30, 50 }, { "luck", 15, 25 } },
		moc = { "tlum", "Every enemy close to you adds", "6% damage, up to 36%" }, smak = "King of the kitchen floor." },
	{ id = "xhelm2", r = "helms", n = "THE BAD IDEA", armor = 5, sta = { { "umd", 20, 32 }, { "czar", 25, 40 }, { "odn", 10, 18 } },
		moc = { "pomysl", "Skills deal 50% more damage" }, wada = { "Skills cost Health instead of Mana" }, smak = "It sounded clever at 3 am." },
	{ id = "xhelm3", r = "helmz", n = "FISHBOWL HELMET", armor = 14, st = {}, sta = { { "os", 40, 70 }, { "res", 10, 16 }, { "hp", 30, 50 } },
		moc = { "babel", "Every 8 seconds a bubble", "stops one hit completely" }, smak = "The fish moved out." },
	-- napierśniki
	{ id = "xzbroja1", r = "zbrojas", n = "NINE LIVES COAT", armor = 20, sta = { { "hp", 70, 110 }, { "os", 30, 50 }, { "hpr", 3, 6 } },
		moc = { "zycia", "Instead of dying you jump up with 40%", "Health. Ready again after 90 seconds" }, smak = "Eight owners before you." },
	{ id = "xzbroja2", r = "zbrojaz", n = "CACTUS CARDIGAN", armor = 32, sta = { { "kolc", 60, 100 }, { "armor", 20, 35 }, { "hp", 50, 80 } }, st = { { "szyb", -6 } },
		moc = { "kaktus", "Every hit you take shoots", "10 spines all around you" }, smak = "Knitted with anger." },
	{ id = "xzbroja3", r = "zbrojas", n = "GLASS JACKET", armor = 0, sta = { { "kryt", 8, 14 }, { "tempo", 10, 18 }, { "unik", 7, 12 } },
		moc = { "szklo", "You deal 50% more damage" }, wada = { "Your Armor is always 0" }, smak = "Fragile. This side up." },
	-- spodnie
	{ id = "xspodnie1", r = "spodnies", n = "RUNAWAY TROUSERS", armor = 8, sta = { { "unik", 7, 12 }, { "szyb", 10, 18 }, { "os", 30, 50 } },
		moc = { "ucieczka", "Below half Health you run 40% faster", "and dodge 25% more often" }, smak = "They left without me once." },
	{ id = "xspodnie2", r = "spodniez", n = "COUCH POTATO PANTS", armor = 22, sta = { { "hp", 60, 100 }, { "hpr", 4, 7 }, { "armor", 15, 25 } }, st = { { "szyb", -10 } },
		moc = { "kanapa", "Stand still for a second: take 45% less", "damage and heal 3% every second" }, smak = "Now with snack pockets." },
	{ id = "xspodnie3", r = "spodniez", n = "THE HUNGRY PANTS", armor = 14, st = {}, sta = { { "krad", 3, 5 }, { "hp", 40, 70 }, { "atk", 15, 25 } },
		moc = { "glod", "Every kill feeds you: 5% Health and", "3% damage for 8 s, up to 30%" }, wada = { "Potions restore half as much" }, smak = "Elastic. Thankfully." },
	-- buty
	{ id = "xbuty1", r = "butys", n = "HOT PAWS", armor = 8, sta = { { "szyb", 14, 22 }, { "ogien", 20, 32 }, { "rogien", 20, 30 } },
		moc = { "slad", "Your roll leaves a burning trail" }, smak = "Tin roof tested." },
	{ id = "xbuty2", r = "butyz", n = "ICE SKATES", armor = 12, sta = { { "szyb", 14, 22 }, { "zimno", 20, 32 }, { "rzimno", 20, 30 } },
		moc = { "lyzwy", "Every roll ends with a ring of ice" }, smak = "Graceful? No. Fast? Yes." },
	{ id = "xbuty3", r = "butys", n = "SEVEN LEAGUE SOCKS", armor = 5, sta = { { "szyb", 24, 34 }, { "unik", 5, 9 }, { "tempo", 8, 14 } },
		moc = { "skarpety", "Every 2% Movement Speed", "also gives 1% damage" }, smak = "The left one has a hole." },
	-- rękawice
	{ id = "xrece1", r = "recez", n = "THE CHAMPION", armor = 10, sta = { { "kryt", 8, 13 }, { "krytm", 30, 50 }, { "atk", 15, 25 } },
		moc = { "bokser", "Critical hits wind you up: 8% faster", "attacks for 4 s, up to 48%" }, smak = "Undefeated against curtains." },
	{ id = "xrece2", r = "reces", n = "STICKY FINGERS", armor = 6, sta = { { "zl", 40, 70 }, { "luck", 20, 35 }, { "tempo", 8, 14 } },
		moc = { "zlodziej", "Critical hits shake gold", "out of enemies" }, smak = "It just fell into my paw." },
	{ id = "xrece3", r = "recez", n = "OVEN MITTS", armor = 14, sta = { { "ogien", 28, 42 }, { "podp", 40, 70 }, { "nogien", 30, 50 } }, st = { { "rzimno", -25 } },
		moc = { "piekarnik", "Burning enemies take 25% more", "damage from you" }, smak = "Bake at 220. Bake everything." },
	-- amulety
	{ id = "xamulet1", r = "amur", n = "STORM BELL", sta = { { "blysk", 22, 36 }, { "por", 30, 50 }, { "mp", 30, 50 } },
		moc = { "dzwon", "Rings every 4 seconds: lightning", "strikes 3 enemies around you" }, smak = "So the birds can hear you coming." },
	{ id = "xamulet2", r = "amus", n = "GREAT YARN'S HEART", sta = { { "hp", 40, 70 }, { "res", 10, 16 }, { "luck", 15, 25 } },
		moc = { "wloczka", "Yarn upgrades on your armor and", "jewelry are 40% stronger" }, smak = "It still remembers the first knot." },
	{ id = "xamulet3", r = "amur", n = "THE COUNT'S FANG", sta = { { "krad", 4, 7 }, { "krytm", 40, 60 }, { "atk", 15, 25 } },
		moc = { "kiel", "Below half Health your", "Life Steal is three times stronger" }, wada = { "Potions restore half as much" }, smak = "He would like it back." },
	-- pierścienie
	{ id = "xpier1", r = "piere", n = "BLACK CAT RING", sta = { { "luck", 35, 60 }, { "kryt", 7, 11 }, { "zl", 20, 40 } },
		moc = { "trzynascie", "Every 13th hit deals", "5 times the damage" }, wada = { "Enemies hit you 15% harder" }, smak = "Crossed your path on purpose." },
	{ id = "xpier2", r = "piers", n = "DEJA VU", sta = { { "umd", 15, 25 }, { "odn", 12, 20 }, { "mp", 30, 50 } },
		moc = { "powtorka", "Every 4th skill is free", "and twice as strong" }, smak = "Have we not read this before?" },
	{ id = "xpier3", r = "pierr", n = "GIANT'S TOOTH", sta = { { "atk", 18, 30 }, { "krytm", 30, 50 }, { "prza", 15, 25 } },
		moc = { "olbrzym", "Bosses and elites take", "30% more damage from you" }, smak = "The dentist ran away." },
	{ id = "xpier4", r = "piers", n = "MOOD RING", sta = { { "el", 14, 24 }, { "res", 8, 14 }, { "czar", 15, 25 } },
		moc = { "humor", "Changes its mood every 6 seconds: 60%", "more Fire, Cold or Lightning damage" }, smak = "Today: furious." },
}
return function(Rz, B)
	Rz.UNI, Rz.UNIL = 15, {} -- numer rzadkości w Rz.JAK i lista wszystkich unikatów
	for _, q in L do
		local d = table.clone(B[q.r])
		d.st, d.op = nil, nil
		for k, v in q do if k ~= "id" and k ~= "r" then d[k] = v end end
		d.unik, d.uni, d.pre, d.m = true, true, q.sta[1], q.id -- uni: nie wypada zwykłą drogą, nie ma go w sklepach ani kartonach
		d.moc, d.mocN = { table.unpack(q.moc, 2) }, q.moc[1]
		d.r = q.r B[q.id] = d
		table.insert(Rz.UNIL, q.id)
	end
end
