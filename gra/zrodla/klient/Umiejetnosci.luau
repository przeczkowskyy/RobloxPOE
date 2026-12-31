-- Umiejętności: do każdej broni dziesięć, w czterech pulach. Uczą ich tomy z poziomem 1-10, a gracz sam wybiera, czego kotek się nauczy albo co ulepszy.
local PAL = require(script.Parent.Paleta)
local Po, Rz = require(script.Parent.Postac), require(script.Parent.Rzeczy)
local Um = { zna = {}, tomy = {}, wersja = 0, ILE = 24, MAKS = 10 } -- zna[id] = poziom umiejętności, tomy = lista poziomów ksiąg w torbie
Um.BRON = { { id = "miecz", n = "SWORD", c = PAL.czer }, { id = "luk", n = "BOW", c = PAL.ziel }, { id = "rozdzka", n = "STAFF", c = PAL.fioletc } }
Um.ZYW = {
	ogien = { n = "Fire", c = PAL.ogien, j = PAL.ogienj, cc = PAL.ogienc, st = "Burns more with every hit" },
	zimno = { n = "Cold", c = PAL.zimno, j = PAL.zimnoj, cc = PAL.zimnoc, st = "Stacks up, then freezes" },
	blysk = { n = "Lightning", c = PAL.blysk, j = PAL.blyskj, cc = PAL.blyskc, st = "Stacks up, then shocks" },
	trzy = { n = "All elements", c = PAL.fiolet, j = PAL.fioletj, cc = PAL.fioletc, st = "Burns, freezes and shocks" },
}
Um.TRZY = { "ogien", "zimno", "blysk" }
-- pule: od jakiego tomu są otwarte; barwy takie same jak rzadkość przedmiotów (jak = numer w Rz.JAK)
Um.PULE = { { od = 1, n = "1-3", jak = 1 }, { od = 4, n = "4-6", jak = 2 }, { od = 7, n = "7-9", jak = 3 }, { od = 10, n = "10", jak = 4 } }
-- każdy poziom ponad pierwszy możliwy: trochę więcej obrażeń i trochę droższa mana
Um.DMG, Um.MANA = 6, 5

-- mp mana, cd odnowienie, ile = liczba trafień w opisie, za = dopisek do obrażeń. Skalowanie (sk): z czego rosną obrażenia
-- nak = ile stosów żywiołu dokłada jedno trafienie (bez tego 2); sz = ile trafień liczy wstrząs wtórny
--   atk / czar  część obrażeń ataku albo czarów;  el  jak mocno działa premia do żywiołu;  armor, mp  tyle obrażeń za punkt;  tempo  więcej trafień;  kryt  dodatkowa szansa
-- pas = umiejętność pasywna: { siła na najniższym poziomie, ile dochodzi co poziom }; działa zawsze, gdy ta broń jest w łapie. ef = wiersz na karcie
Um.L = {
	-- miecz
	wir = { n = "WHIRLWIND", bron = "miecz", mp = 14, cd = 2.5, ile = 6, sk = { atk = .6, tempo = 1 }, op = { "Spin through enemies" } },
	fala = { n = "FLAME WAVE", bron = "miecz", el = "ogien", mp = 12, cd = 1.6, sk = { atk = 1.2, czar = .5, el = 1.5 }, op = { "A cut that sends out fire" } },
	krwznak = { n = "CLAW MARK", bron = "miecz", pas = { 12, 2 }, ef = { "Crit Chance on marked", "+", "%", z = "kryt" }, op = { "Sword hits leave a claw mark for 6 s.", "Everything crits marked enemies", "more often" } },
	skok = { n = "GLACIAL LEAP", bron = "miecz", el = "zimno", mp = 16, cd = 4, sk = { atk = 1.7, armor = .5, el = 1 }, op = { "A jump that freezes" } },
	wtorny = { n = "AFTERSHOCK", bron = "miecz", pas = { 35, 4 }, ef = { "Quake damage", "", "%", z = "umd" }, op = { "After every sword skill the ground", "shakes and hurts enemies again" } },
	szarza = { n = "THUNDER DASH", bron = "miecz", el = "blysk", mp = 15, cd = 3, sk = { atk = 1.3, el = 2 }, op = { "Dash that calls lightning" } },
	duchy = { n = "SPIRIT BLADES", bron = "miecz", mp = 24, cd = 12, za = "a cut", sz = 5, sk = { atk = .5, tempo = 1 }, op = { "Four ghost blades circle", "around you for 8 s" } },
	naostrz = { n = "ELEMENT EDGE", bron = "miecz", pas = { 30, 5 }, ef = { "Extra damage", "+", "%", z = "el" }, op = { "After an elemental sword skill your", "next 4 sword hits carry its element" } },
	niebo = { n = "HEAVEN BLADE", bron = "miecz", mp = 40, cd = 14, sk = { atk = 5, armor = 1 }, op = { "A giant sword falls from the sky,", "then sends out 3 waves of light" } },
	trojca = { n = "TRINITY SLASH", bron = "miecz", el = "trzy", mp = 34, cd = 9, ile = 3, sk = { atk = 1.9, el = 1.5 }, op = { "Three great waves:", "fire, ice and lightning" } },
	-- łuk
	wachlarz = { n = "MULTISHOT", bron = "luk", mp = 10, cd = 1.2, ile = 5, sk = { atk = .8, kryt = 10 }, op = { "Five arrows in a fan" } },
	lodowa = { n = "FROST ARROW", bron = "luk", el = "zimno", mp = 12, cd = 1.8, sk = { atk = 1.6, el = 1 }, op = { "Bursts into ice" } },
	lowznak = { n = "HUNTER MARK", bron = "luk", pas = { 15, 2 }, ef = { "Damage to marked", "+", "%", z = "atk" }, op = { "Arrows mark one enemy. When it falls,", "the mark jumps to the next one", "and gives you 6 mana" } },
	deszcz = { n = "BURNING RAIN", bron = "luk", el = "ogien", mp = 18, cd = 5, ile = 6, sk = { atk = .5, el = 2 }, op = { "Fiery arrows from the sky" } },
	odpryski = { n = "SPLINTERS", bron = "luk", pas = { 35, 4 }, ef = { "Splinter damage", "", "%", z = "atk" }, op = { "Critical arrows burst into 3 splinters", "that fly at other enemies" } },
	gromstrz = { n = "STORM ARROW", bron = "luk", el = "blysk", mp = 14, cd = 2.4, sk = { atk = 1.1, czar = .4, el = 1.5 }, op = { "Pierces and jumps to others" } },
	traba = { n = "TORNADO SHOT", bron = "luk", mp = 20, cd = 7, ile = 11, sk = { atk = .45, tempo = 1 }, op = { "A tornado that pulls enemies in" } },
	szybkie = { n = "QUICK PAWS", bron = "luk", pas = { .4, .05 }, ef = { "Shorter by", "", " s", z = "odn" }, op = { "Every critical hit makes", "all cooldowns shorter" } },
	feniks = { n = "PHOENIX", bron = "luk", el = "ogien", mp = 38, cd = 11, ile = 2, sk = { atk = 2.2, el = 2 }, op = { "A fire bird flies there and back", "and burns the ground" } },
	burza = { n = "THUNDERSTORM", dz = "THUNDER- STORM", bron = "luk", el = "blysk", mp = 40, cd = 15, nak = 1, za = "a bolt", sk = { atk = .8, czar = .3, el = 2 }, op = { "A storm cloud hunts enemies", "for 6 s" } },
	-- różdżka
	kula = { n = "FIREBALL", bron = "rozdzka", el = "ogien", mp = 12, cd = 1, sk = { czar = 1.5, el = 1 }, op = { "Explodes on hit" } },
	nova = { n = "FROST NOVA", bron = "rozdzka", el = "zimno", mp = 16, cd = 3.5, sk = { czar = 1, mp = .15, el = 1 }, op = { "Ice bursts around you" } },
	gwznak = { n = "STAR MARK", bron = "rozdzka", pas = { 25, 4 }, ef = { "Chance to explode", "", "%", z = "czar" }, op = { "Basic stars mark enemies for 6 s.", "Skills can make the mark explode", "for 60% of their damage" } },
	lancuch = { n = "CHAIN LIGHTNING", bron = "rozdzka", el = "blysk", mp = 14, cd = 1.8, sk = { czar = 1.3, el = 1.5 }, op = { "Jumps between enemies" } },
	orbity = { n = "STAR ORBIT", bron = "rozdzka", pas = { 45, 5 }, ef = { "Spell Damage of a star", "", "%", z = "czar" }, op = { "3 stars circle around you.", "Every skill throws them at enemies" } },
	meteor = { n = "METEOR", bron = "rozdzka", el = "ogien", mp = 26, cd = 6, sk = { czar = 2.6, el = 2 }, op = { "A rock falls from the sky" } },
	orb = { n = "FROZEN ORB", bron = "rozdzka", el = "zimno", mp = 26, cd = 6, nak = .7, za = "a shard", sk = { czar = .5, el = 1 }, op = { "A slow orb that shoots ice shards", "and bursts at the end" } },
	przeplyw = { n = "ELEMENT FLOW", bron = "rozdzka", pas = { 25, 4 }, ef = { "Skill Damage", "+", "%", z = "umd" }, op = { "Use a different element than last time:", "the skill is stronger and gives back", "30% of its mana" } },
	dziura = { n = "BLACK HOLE", bron = "rozdzka", mp = 44, cd = 15, ile = 12, sk = { czar = .4, mp = .04 }, op = { "Pulls enemies in, then collapses", "for 5 times the damage" } },
	promien = { n = "PRISM BEAM", bron = "rozdzka", el = "trzy", mp = 36, cd = 9, ile = 9, sk = { czar = .75, el = 1.5 }, op = { "A beam of all three elements.", "Aim it while it shines" } },
}
-- kolejność w oknach: trzy z pierwszej puli, dwie z drugiej, trzy z trzeciej, dwie z czwartej
Um.KOL = {
	miecz = { "wir", "fala", "krwznak", "skok", "wtorny", "szarza", "duchy", "naostrz", "niebo", "trojca" },
	luk = { "wachlarz", "lodowa", "lowznak", "deszcz", "odpryski", "gromstrz", "traba", "szybkie", "feniks", "burza" },
	rozdzka = { "kula", "nova", "gwznak", "lancuch", "orbity", "meteor", "orb", "przeplyw", "dziura", "promien" },
}
-- numer na liście -> pula i miejsce w niej
local MIE = { { 1, 1 }, { 1, 2 }, { 1, 3 }, { 2, 1 }, { 2, 2 }, { 3, 1 }, { 3, 2 }, { 3, 3 }, { 4, 1 }, { 4, 2 } }
Um.MIE = MIE
for _, l in Um.KOL do for i, id in l do Um.L[id].pula, Um.L[id].od = MIE[i][1], Um.PULE[MIE[i][1]].od end end
Um.sloty = { miecz = {}, luk = {}, rozdzka = {} }

-- broń w łapie decyduje, których umiejętności można używać
function Um.bron() local b = Po.eq.bron1 return b and b.d.typ or nil end
function Um.wSlocie(i)
	local b = Um.bron()
	return b and i <= Po.S.sloty and Um.sloty[b][i] or nil
end
-- o ile poziomów umiejętność jest ponad swój pierwszy możliwy; lv = inny poziom niż teraz (do porównań na kartach)
local function ponad(id, lv) return (lv or Um.zna[id] or Um.L[id].od) - Um.L[id].od end
function Um.koszt(id, lv) return math.floor((Um.L[id].mp or 0) * (1 + ponad(id, lv) * Um.MANA / 100) * (Po.S.spec.mana and .8 or 1) + .5) end
function Um.cd(id) return Um.L[id].cd / (1 + math.max(0, Po.S.odn) / 100) end
-- ile razy premia do żywiołu powiększa umiejętność; przy trzech żywiołach el mówi, o który chodzi (bez niego średnia)
function Um.mnoz(id, el)
	local u, e = Um.L[id], Po.S.el
	if not u.el then return 1 end
	return 1 + (u.el ~= "trzy" and e[u.el] or el and e[el] or (e.ogien + e.zimno + e.blysk) / 3) / 100 * u.sk.el
end
function Um.obrazenia(id, lv, el)
	local u, s = Um.L[id], Po.S
	local k = u.sk
	local a, b, d = k.atk or 0, k.czar or 0, (k.armor or 0) * s.armor + (k.mp or 0) * s.mmp
	local m = Um.mnoz(id, el) * (1 + s.umd / 100) * (1 + ponad(id, lv) * Um.DMG / 100)
	return (s.amin * a + s.cmin * b + d) * m, (s.amax * a + s.cmax * b + d) * m
end
-- siła umiejętności pasywnej; dziala = to samo, ale tylko gdy kotek ją zna i trzyma jej broń
function Um.moc(id, lv) local p = Um.L[id].pas return p[1] + p[2] * ponad(id, lv) end
function Um.dziala(id) return Um.zna[id] and Um.bron() == Um.L[id].bron and Um.moc(id) or nil end
-- wiersze o skalowaniu na kartę: { nazwa, wartość, znak }
function Um.skala(id)
	local u = Um.L[id]
	local k, w = u.sk, {}
	local function pr(v) return math.floor(v * 100 + .5) .. "%" end
	if k.atk then table.insert(w, { "Attack Damage", pr(k.atk), "atk" }) end
	if k.czar then table.insert(w, { "Spell Damage", pr(k.czar), "czar" }) end
	if u.el then table.insert(w, { u.el == "trzy" and "Elemental Damage" or Um.ZYW[u.el].n .. " Damage", pr(k.el), u.el == "trzy" and "el" or u.el }) end
	if k.armor then table.insert(w, { "Armor", pr(k.armor), "armor" }) end
	if k.mp then table.insert(w, { "Max Mana", pr(k.mp), "mp" }) end
	if k.tempo then table.insert(w, { "Attack Speed", "more hits", "tempo" }) end
	if k.kryt then table.insert(w, { "Crit Chance", "+" .. k.kryt .. "%", "kryt" }) end
	return w
end
local function gdzie(b, id) for i = 1, 5 do if Um.sloty[b][i] == id then return i end end return nil end
Um.gdzie = function(id) return gdzie(Um.L[id].bron, id) end
-- wkłada umiejętność w miejsce i (albo w pierwsze wolne)
function Um.wloz(id, i)
	if not Um.zna[id] then return false, "NOT LEARNED" end
	if Um.L[id].pas then return false, "ALWAYS ON" end
	local S = Um.sloty[Um.L[id].bron]
	if not i then for j = Po.S.sloty, 1, -1 do if not S[j] then i = j end end end
	if not i then return false, "NO FREE SLOT" end
	if i > Po.S.sloty then return false, "LOCKED" end
	local j = Um.gdzie(id)
	if j then S[j] = S[i] end
	S[i] = id Um.wersja += 1
	return true
end
function Um.wyjmij(id) local j = Um.gdzie(id) if j then Um.sloty[Um.L[id].bron][j] = nil Um.wersja += 1 end end

-- ---------- tomy ----------
function Um.pula(lv) return lv >= 10 and 4 or lv >= 7 and 3 or lv >= 4 and 2 or 1 end
Um.wLocie = 0 -- tomy podniesione z ziemi, które jeszcze lecą na półkę
function Um.znajdz(lv)
	if #Um.tomy >= Um.ILE then return false end
	table.insert(Um.tomy, lv) Um.wersja += 1
	return true
end
function Um.wyrzuc(nr) local lv = table.remove(Um.tomy, nr) Um.wersja += 1 return lv end
-- co tom poziomu lv zrobi z umiejętnością: nowa, ulepsz, ma (nic, bo poziom jest już taki albo wyższy), za (tom za słaby)
function Um.co(id, lv)
	local z = Um.zna[id]
	if z then return z < lv and "ulepsz" or "ma" end
	return lv >= Um.L[id].od and "nowa" or "za"
end
-- ile rzeczy do wyboru daje ten tom w zakładce broni; tom poziomu N wymaga kotka na poziomie N, więc za wysoki nie daje nic (zawsze = licz mimo to, dla karty)
function Um.ileDa(lv, bron, zawsze) local n = 0 if lv > Po.lvl and not zawsze then return n end for _, id in Um.KOL[bron] do local c = Um.co(id, lv) if c == "nowa" or c == "ulepsz" then n += 1 end end return n end
-- zużywa tom: umiejętność dostaje jego poziom, a nowa od razu wskakuje w wolne miejsce na pasku; zwraca, co się stało, poprzedni poziom i miejsce na pasku
function Um.ucz(nr, id)
	local lv = Um.tomy[nr]
	local co = lv and Um.co(id, lv)
	if co ~= "nowa" and co ~= "ulepsz" then return nil end
	Um.wyrzuc(nr)
	local byl = Um.zna[id]
	Um.zna[id] = lv Um.wersja += 1
	if co == "nowa" then Um.wloz(id) end
	return co, byl, Um.gdzie(id)
end
-- poziom znalezionego tomu: k = jak groźny był przeciwnik (królik 1, golem 2, duży golem 6); rośnie z poziomem kotka, a luck potrafi go podbić; nigdy nie wymaga dużo więcej, niż kotek ma teraz
function Um.los(g, k)
	local n = (k == 6 and 6 or k == 2 and 3 or 1) + math.min(3, Po.lvl / 5) + g:NextNumber(-1, 1.7)
	for _ = 1, 2 do if g:NextNumber() * 100 < Po.S.luck then n += 1 end end
	return math.clamp(math.floor(n + .5), 1, math.min(Um.MAKS, Po.lvl + Rz.zapas(Po.lvl)))
end
-- wygląd księgi na planszy i w łapach: a okładka, o okucia, b łapka; ten sam zestaw ma ikona w narzedzia/ikony2d.py
local OKL = {
	{ "skora", nil, "skoraj" }, { "wieko", nil, "papier" }, { "ziel", nil, "papier" }, { "nieb", "stalj", "stalj" }, { "nieb", "stalj", "papier" }, { "niebc", "zloto", "zloto" },
	{ "rzad3", "zloto", "zloto" }, { "fioletc", "zloto", "fioletj" }, { "czerc", "zloto", "papier" }, { "zloto", "papier", "papier" },
}
Um.OKL = {}
for i, q in OKL do Um.OKL[i] = { n = "TOME LV " .. i, m = "tom", lv = i, a = PAL[q[1]], o = q[2] and PAL[q[2]], b = PAL[q[3]] } end
function Um.rzecz(lv) return { tom = lv, id = "tom" .. lv, jak = Um.pula(lv), bon = {}, d = Um.OKL[lv] } end
return Um
