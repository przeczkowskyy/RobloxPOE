--!native
--!optimize 2
-- Dziadek: stary kot Mog z zaułka i jego okno rozmowy. Opowiada historię miasta i tłumaczy każdą statystykę, włóczki, tomy, drzewko i drogę.
-- Rozmowa to węzły w W: t = strony tekstu (napis albo funkcja), op = przyciski { napis, dokąd albo funkcja, barwa }, teraz = wiersz z aktualną wartością gracza.
local PAL = require(script.Parent.Paleta)
local R, O, K = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Kotek)
local J = O.J -- tłumaczenie napisów
local Po, Ms = require(script.Parent.Postac), require(script.Parent.Miasto)
local Kx = require(script.Parent.Opowiesci) -- komiksy: gdy taki jest otwarty, bierze wszystkie kliknięcia i klawisze tak samo jak rozmowa
local floor, max, min, abs, sin = math.floor, math.max, math.min, math.abs, math.sin
local Dz = { NAZ = "GRANDPA MOG" }
local c = O.c
local INK, PAP = R.INK, R.PAP
local G, H = nil, nil -- gra: dzwiek, dotyk; H = cegiełki okien z Panele.luau
function Dz.start(x, h) G = x H = h Kx.start(x) end

-- ---------- treść ----------
local function sek(v) return ("%.1f"):format(v) end
local function cal(v) return tostring(floor(v + .5)) end
local W = {}
Dz.W = W
-- wracanie do menu
local WROC, PA = { "BACK", "menu", PAL.szary }, { "BYE", function() end, PAL.czerc }
local function st(id, wroc, tekst, teraz) W[id] = { t = tekst, teraz = teraz, op = { { "BACK", wroc, PAL.szary }, PA } } end
W.menu = {
	t = { function() return ({ "Sit down, kitten. The rug is warm.\nWhat do you want to know?", "Back again? Good. Old cats like company.\nAsk away.", "My ears are half deaf, but go on.\nAsk." })[Dz.nr % 3 + 1] end },
	op = { { "WHERE DO I GO?", "gdzie", PAL.ziel }, { "THE STORY", "lore" }, { "FIGHTING", "walka" }, { "MY STATS", "staty" }, { "ITEMS AND YARN", "rzeczy" }, { "SKILLS AND TREE", "umie" }, { "TRAINING ROOF", function() Dz.trening() end, PAL.zlotoc }, PA },
}
Dz.LORE = {
	"One GREAT YARN used to run under this whole city.\nIt lit the lamps, moved the cars and filled every bowl.\nAnd at six sharp PICKLE the dog chased us. Good times.",
	"Then GRIMALKIN wanted to be the boss. He got one vote: his own.\nSo he opened a very bad book, tied PICKLE to the GREAT YARN\nand ran. Every light in the city went out.",
	"His spilled magic woke up the rats, the scrap and the bones.\nSo we broke into the CITY MUSEUM. Swords! Bows! Wands!\nYarn sticks to old things like that and makes them stronger.",
	"He wants one word to work: CERBERUS. Say it right,\nand a small dog becomes a very big one. We said no.\nSo he runs, and we follow the paw prints.",
	"I went after him myself, with nine lives.\nI came back with one. And a bad knee.\nNow it is your turn. The taxi runs on fish oil, hop in.",
}
-- ostatnia strona opowieści zależy od tego, jak daleko są koty
Dz.LOREP = {
	{ "trex", "He was in the MUSEUM, right behind the T-Rex! One tap of his cane,\nthe bones jumped at you, and he walked out the back door.\nThe paw prints lead to the woods." },
	{ "las", "In the WILDWOOD he woke up the oldest tree there is\nand jumped into a hollow log. Did you see PICKLE?\nHe was never that big. And he never had red eyes." },
	{ "pus", "In the DESERT he fed a riddle to the Sphinx and got a gate.\nPICKLE needs a whole rug to sleep on now.\nHe still wagged his tail at me. I saw it." },
	{ "sre", "In the OLD KINGDOM he got himself a crown and a castle.\nYou got him out of both. Then the portal again!\nPICKLE barely fit. Two of him nearly did not." },
	{ "azt", "And in the SUN EMPIRE we finally caught him.\nBut PICKLE was not PICKLE any more. Three heads, no leash,\nand a hole in the ground all the way down." },
	{ "pie", "You followed a dog to the end of the world and brought him home.\nOne small head, three big bowls. At six sharp he chases us again.\nGood times." },
}
function Dz.lore()
	local l = table.clone(Dz.LORE)
	local e = Dz.postep and Dz.postep() or 0
	if Dz.LOREP[e] then table.insert(l, Dz.LOREP[e][2]) end
	return l
end
W.lore = { t = Dz.LORE, op = { { "WHERE IS HE?", "gdzie", PAL.ziel }, WROC, PA } }
W.gdzie = { t = { function() return Dz.dokad() end }, op = { WROC, PA } }
W.walka = {
	t = {
		function() return G.dotyk and "Left thumb walks. The sword button attacks: hold it.\nEvery third hit is the big one." or "WASD walks, left click attacks: hold it.\nEvery third hit is the big one." end,
		function() return (G.dotyk and "The roll button" or "SPACE") .. " rolls. While you roll nothing can hurt you.\nRed marks on the ground mean: roll away, now!" end,
		function() return "Health and mana flasks refill by themselves." .. (G.dotyk and "\nTap them in the corner." or "\nPress 1 and 2 to drink.") .. "\nWith a shield you can block" .. (G.dotyk and " too." or ": hold the right button.") end,
	},
	op = { { "TRAINING ROOF", function() Dz.trening() end, PAL.zlotoc }, WROC, PA },
}
W.staty = { t = { "Every number on your card does something.\nPick one and I will tell you what." }, op = {
	{ "ATTRIBUTES", "s_cech", PAL.ziel }, { "ACCURACY", "s_cel" }, { "HEALTH", "s_hp" }, { "SHIELD", "s_os" }, { "MANA", "s_mp" }, { "DAMAGE", "s_atk" }, { "SPELL DAMAGE", "s_czar" }, { "ATTACK SPEED", "s_as" }, { "CRITS", "s_kryt" }, { "ARMOR", "s_arm" }, { "DODGE, BLOCK", "s_unik" },
	{ "ELEMENTS", "s_el" }, { "RESISTANCE", "s_res" }, { "LUCK", "s_luck" }, { "COOLDOWNS", "s_odn" }, { "PENETRATION", "s_prz" }, WROC } }
st("s_cech", "staty", { "STRENGTH gives you health, DEXTERITY helps you hit,\nINTELLIGENCE gives you mana. One point, one more.", "Better gear asks for them too: a big hammer wants strength,\na bow wants dexterity, a staff wants intelligence.", "You find them on items and in the skill tree, where small hexes\nlet you choose: strength, dexterity or intelligence.\nIf you lose too much, the gear stays on but stops working!" }, function() return `Strength {cal(Po.S.str)}, Dexterity {cal(Po.S.dex)}, Intelligence {cal(Po.S.int)}` end)
st("s_cel", "staty", { "ACCURACY is how often your sword or arrow hits.\nBelow 100% some attacks miss. Dexterity fixes that.", "Everything above 100% turns into crit chance.\nSkills and staffs never miss, lucky them." }, function() return Po.S.pudlo and `You hit {cal(Po.S.cel)} times out of 100` or "You never miss" end)
st("s_hp", "staty", { "HEALTH is how much you can take before you nap on the floor.\nEach level gives 10 more and each point of strength gives 1.\nArmor pieces and the tree add the rest." }, function() return `You have {cal(Po.S.mhp)} health` end)
st("s_os", "staty", { "SHIELD is a second bar on top of health. It gets hit first.\nStay safe for 3 seconds and it grows back for free!" }, function() return Po.S.mos > 0 and `Your shield: {cal(Po.S.mos)}` or "You have no shield yet" end)
st("s_mp", "staty", { "MANA pays for skills and rolls. It comes back with time,\nand every normal hit gives you 2 right away." }, function() return `You have {cal(Po.S.mmp)} mana, +{sek(Po.S.mpr)} every second` end)
st("s_atk", "staty", { "DAMAGE comes from the weapon in your paw. Percent bonuses\nand levels make it bigger. Swords and bows live from it." }, function() return `Your hit: {cal(Po.S.amin)}-{cal(Po.S.amax)}` end)
st("s_czar", "staty", { "SPELL DAMAGE feeds staff shots and magic skills.\nA staff has it by itself. A sword needs a few magic bonuses." }, function() return `Your spells: {cal(Po.S.cmin)}-{cal(Po.S.cmax)}` end)
st("s_as", "staty", { "ATTACK SPEED is how many hits you land in a second.\nA dagger is quick with small hits, a hammer is slow and huge.\nFast weapons love elements: each hit adds a stack." }, function() local b = Po.eq.bron1 return b and `You hit {sek(G.ciosy())} times a second` or "Put a weapon in your paw first" end)
st("s_kryt", "staty", { "CRIT CHANCE is how often a hit is critical.\nCRIT DAMAGE is how hard that hit lands: 200% means double." }, function() return `{cal(Po.S.kryt)}% chance, {cal(Po.S.krytm)}% damage` end)
st("s_arm", "staty", { "ARMOR cuts every hit you take. The first points help the most,\nso even one iron piece is worth wearing." }, function() return `{cal(Po.S.armor)} armor stops {cal(Po.S.red * 100)}% of a hit` end)
st("s_unik", "staty", { "DODGE is luck: a hit simply misses you.\nBLOCK needs a shield and your finger on the button,\nbut it stops most of the hit every single time." }, function() return `{cal(Po.S.unik)}% dodge, {Po.S.tarcza and cal(Po.S.blok) .. "% blocked" or "no shield"}` end)
st("s_el", "staty", { "FIRE burns: more hits, more flames.\nCOLD stacks up until the enemy freezes into a statue.\nLIGHTNING stacks up until a shock stuns it.", "Frozen enemies SHATTER when you hit them hard,\nand the shards hurt everyone around.\nMix two elements and watch the whole room fall." })
st("s_res", "staty", { "RESISTANCE is armor against magic. Half of a magic hit\nis its element, and resistance stops up to 75% of it.\nThe Rat King's sparks hate Lightning Resistance." }, function() return `Fire {cal(Po.S.res.ogien)}%, Cold {cal(Po.S.res.zimno)}%, Lightning {cal(Po.S.res.blysk)}%` end)
st("s_luck", "staty", { "LUCK makes enemies drop better things: more epic items,\nmore yarn, stronger tomes. Hunters like me never had enough." }, function() return `You have {cal(Po.S.luck)} luck` end)
st("s_odn", "staty", { "COOLDOWN is how long a skill rests after you use it.\nCOOLDOWN SPEED makes that nap shorter." }, function() return `Your skills rest {cal(Po.S.odn)}% faster` end)
st("s_prz", "staty", { "PENETRATION pokes through enemy armor and resistance.\nUseless against rats, golden against bosses." }, function() return `Armor {cal(Po.S.prza)}, elements {cal(Po.S.prz)}` end)
W.rzeczy = { t = { "Gear is half of your strength. The other half is yarn.\nWhat shall I explain?" }, op = { { "COLORS", "r_kol", PAL.ziel }, { "BLUE TO GOLD YARN", "r_wlo" }, { "STYLE YARN", "r_styl" }, { "TOOLS", "r_nar" }, { "CHAOS", "r_chaos" }, { "WEAPONS", "r_bron" }, { "SELLING", "r_sprz" }, WROC } }
st("r_kol", "rzeczy", { "The color tells how many upgrades sit on an item.\nWhite: none. Blue: 1. Purple: 2 or 3. Gold: 4 or 5.", "The PREFIX is part of the item from the start.\nSUFFIXES are upgrades: from drops, or from your own yarn." })
st("r_wlo", "rzeczy", { "BLUE, PURPLE and GOLDEN yarn add one RANDOM upgrade\nand raise the color. Blue first, then two purple, then two gold.\nSave them for gear you want to wear for a long time.", "Three balls of one color wind into one better ball,\nso no yarn is ever wasted." })
st("r_styl", "rzeczy", { "STYLE yarn is a piece of the Great Yarn that remembers.\nYou choose what you get: fire, cold, lightning,\nluck, speed or iron.", "It works on every step and raises the color too,\nbut only 2 fit on one item, and it is much rarer.\nBosses, secret chests and quests give it." })
st("r_nar", "rzeczy", { "The NEEDLE unpicks one upgrade you do not like.\nLUCKY DICE throw all of them away and roll new ones.\nRAINBOW yarn adds one more over the limit:\nkeep it for the best thing you own." })
st("r_chaos", "rzeczy", { "CHAOS yarn... I lost my best hat to it.\nIt can double an upgrade, add a wild power, or curse the item.\nOnce per item, and there is no way back!" })
st("r_bron", "rzeczy", { "SWORD: close and safe, can hold a shield or a second sword.\nBOW: far and fast, with a quiver on the back.\nSTAFF: magic, and a crystal ball in the other paw.", "Look for odd ones: the dagger is the quickest,\nthe war hammer shakes the ground,\nand the hand cannon... cover your ears." })
st("r_sprz", "rzeczy", { "Bag full? The SHOPKEEPER buys everything.\nOpen his SELL tab, mark what you do not need,\nand undo it if your paw slips." })
W.umie = { t = { "Skills come from tomes, power comes from the tree.\nWhich one first?" }, op = { { "TOMES", "u_tom", PAL.ziel }, { "SKILL BAR", "u_pas" }, { "SKILL TREE", "u_drz" }, { "CLASSES", "u_kl" }, WROC } }
st("u_tom", "umie", { "Read a TOME and pick one skill to learn or to improve.\nA level 4 tome opens better skills than a level 1 tome,\nso keep the thick ones for something good." })
st("u_pas", "umie", { function() return "Four skills fit on your bar" .. (G.dotyk and "." or ": Q, E, R and F.") .. "\nSwap them any time in the SKILLS window." end, "Green skills are always on and need no button.\nSkills belong to a weapon: change the weapon, change the bar." })
st("u_drz", "umie", { function() return "Each level gives 1 point for the SKILL TREE.\n" .. (G.dotyk and "Tap" or "Point at") .. " a hex and a little picture shows what it does." end, "Do not try to take everything. Walk toward one big hex\nand take what lies on the way. You can RESET for free." })
st("u_kl", "umie", { "WARRIOR: strong and hard to kill.\nRANGER: quick, crits a lot, finds more loot.\nMAGE: big spells and elements.\nYou choose only once, so try the hexes with your eyes first!" })

-- ---------- okno ----------
local okno = nil -- { id, str, t, op, w, h, x, y, mies }
Dz.nr = 0
function Dz.otwarte() return okno ~= nil or Kx.jest() end
local LAM = {}
-- łamie tekst na wiersze tak, żeby zmieścił się w szerokości w; \n z treści znika na wąskim ekranie
local function lam(t, w)
	t = J.t(t)
	local k = t .. w
	if LAM[k] then return LAM[k] end
	local l, mies = t:split("\n"), true
	for _, q in l do if O.szer(q) > w then mies = false end end
	if not mies then
		l = {}
		local a = ""
		for s in t:gmatch("%S+") do
			local b = a == "" and s or a .. " " .. s
			if O.szer(J.got(b)) > w then table.insert(l, a) a = s else a = b end
		end
		table.insert(l, a)
	end
	LAM[k] = l
	for _, q in l do J.got(q) end
	return l
end
local function tekst(q) return type(q) == "function" and q() or q end
local function strona() return J.t(tekst(W[okno.id].t[okno.str])) end
function Dz.otworz(id)
	if not W[id] then return end
	local nowe = okno == nil
	if nowe then Dz.nr += 1 G.dzwiek("otworz", .7) end
	okno = { id = id, str = 1, t = 0, pok = okno and okno.pok or 0 }
end
function Dz.zamknij() if okno then okno = nil G.dzwiek("zamknij", .7) end end
local function gotowe() return okno.t * 58 >= #strona() end
-- klawisz albo kliknięcie w tekst: najpierw pokazuje cały napis, potem następną stronę
function Dz.dalej()
	if Kx.jest() then Kx.dalej() return end
	if not okno then return end
	if not gotowe() then okno.t = 99
	elseif okno.str < #W[okno.id].t then okno.str += 1 okno.t = 0 G.dzwiek("klik", .7, .9) end
end
local function uloz()
	local w = min(620, O.FW - 12)
	local n = W[okno.id]
	local tel = O.FH < 515
	local px = tel and 74 or 92
	local il = 0
	for _, q in n.t do il = max(il, #lam(tekst(q), w - px - 36)) end
	-- przyciski w równych kolumnach
	local cw = 84
	for _, q in n.op do cw = max(cw, O.dlN(q[1], 2) + 22) end
	if n.bh then cw = max(cw, 120) end
	local kol = math.clamp((w - 18) // (cw + 6), 1, #n.op)
	if #n.op > kol and #n.op % kol == 1 and kol > 2 and #n.op <= (kol - 1) * ((#n.op + kol - 1) // kol) then kol -= 1 end
	cw = (w - 24 - (kol - 1) * 6) // kol
	local bh = n.bh or 30
	local wie = math.ceil(#n.op / kol)
	local th = max(px, il * 18 + (n.teraz and 24 or 0) + 4)
	local h = 38 + th + 10 + wie * (bh + 5) + 8
	okno.w, okno.h, okno.px, okno.kol, okno.cw, okno.bh, okno.by = w, h, px, kol, cw, bh, 38 + th + 10
	okno.x, okno.y = (O.FW - w) // 2, O.FH - h - (tel and 4 or 14)
end
local function przyciski()
	local n = W[okno.id]
	local l = {}
	if okno.str < #n.t then
		-- jeszcze nie koniec opowieści: jeden duży przycisk
		table.insert(l, { x = okno.w - 12 - 150, y = okno.by, w = 150, h = okno.bh, q = { "NEXT", Dz.dalej, PAL.ziel } })
		if okno.id == "start" then table.insert(l, { x = 12, y = okno.by, w = 150, h = okno.bh, q = { "SKIP STORY", function() okno.str = #n.t okno.t = 0 return "=" end, PAL.szary } }) end
	else
		for i, q in n.op do
			if q[4] and not q[4]() then continue end
			table.insert(l, { x = 12 + (i - 1) % okno.kol * (okno.cw + 6), y = okno.by + (i - 1) // okno.kol * (okno.bh + 5), w = okno.cw, h = okno.bh, q = q })
		end
	end
	return l
end
-- przyciski otwartego okna w pikselach ekranu (środek, napis)
function Dz.guziki() local l = {} if okno then uloz() for _, b in przyciski() do table.insert(l, { x = okno.x + b.x + b.w // 2, y = okno.y + b.y + b.h // 2, n = b.q[1] }) end end return l end
-- każde kliknięcie przy otwartym oknie należy do niego
function Dz.wcisk(x, y)
	if Kx.jest() then return Kx.wcisk(x, y) end
	if not okno then return false end
	uloz()
	local X_, Y_ = x - okno.x, y - okno.y
	if X_ < 0 or Y_ < 0 or X_ >= okno.w or Y_ >= okno.h then Dz.dalej() return true end
	for _, b in przyciski() do
		if X_ >= b.x - 2 and X_ < b.x + b.w + 2 and Y_ >= b.y - 2 and Y_ < b.y + b.h + 3 then
			G.dzwiek("klik")
			local d = b.q[2]
			if d == Dz.dalej then okno.t = 99 Dz.dalej() return true end
			if type(d) == "function" then
				local byl = okno
				local w = d()
				if w == "=" then return true end
				if type(w) == "string" then Dz.otworz(w) elseif okno == byl then Dz.zamknij() end
			else Dz.otworz(d) end
			return true
		end
	end
	Dz.dalej()
	return true
end
local GLO = nil
function Dz.glowa(k) GLO = GLO or {} if not GLO[k] then GLO[k] = K.portret(k, Ms.KOTY.dziad) end return GLO[k] end
-- dymek z głową dziadka: używa go też samouczek
function Dz.krok(dt)
	if not okno then return end
	local a = floor(okno.t * 58)
	okno.t += dt okno.pok = min(1, okno.pok + dt * 6)
	local b, d = floor(okno.t * 58), #strona()
	if a < d and a // 4 ~= b // 4 then G.dzwiek("klik", .22, .52 + (b * 7 % 5) * .03) end
end
function Dz.rysuj(czas, mx, my)
	if Kx.jest() then Kx.rysuj(czas, mx, my) return end
	if not okno then return end
	uloz()
	local n = W[okno.id]
	local t = strona()
	local ile = floor(okno.t * 58)
	local mowi = ile < #t
	local px, w, h = okno.px, okno.w, okno.h
	local x, y = okno.x, okno.y + floor((1 - okno.pok) ^ 3 * (h + 20))
	O.zPamieci("dziad", `{okno.id}{okno.str}{w}{h}`, w, h, x, y, function()
		H.ramka(w, h, n.naz or Dz.NAZ, n.naz and PAL.fiolet or PAL.zielc, true)
		H.okienko(12, 38, px, px, c(PAL.trawa), false)
		if #n.t > 1 then O.napisSr(`{okno.str}/{#n.t}`, w - 14 - O.dlN(`{okno.str}/{#n.t}`, 2), 15, PAP, 2, true) end
	end)
	local g = (n.gl or Dz.glowa)(px > 80 and 1.3 or 1.05)
	O.ikonaSr(g, x + 12 + px // 2, y + 38 + px // 2 + (n.gl and 0 or mowi and floor(abs(sin(czas * 11)) * 3) or floor(sin(czas * 2.2) + .5)))
	-- litery pojawiają się po kolei
	local l = lam(t, w - px - 36)
	local z = ile
	for i, s in l do
		if z > 0 then O.tekst(z >= #s and s or s:sub(1, z), x + px + 24, y + 42 + (i - 1) * 18, INK, nil, true) end
		z -= #s + 1
	end
	if n.teraz and not mowi then
		-- wartość gracza: złota tabliczka pod opisem
		local s = n.teraz()
		local yy = y + 38 + max(px, #l * 18 + 24) - 22
		local sz = O.szer(s) + 22
		O.owal(x + px + 22, yy, sz, 21, 5, INK) O.owal(x + px + 24, yy + 2, sz - 4, 17, 3, c(PAL.mapa)) O.tekst(s, x + px + 33, yy + 6, c(PAL.zloto))
	end
	for _, b in przyciski() do
		local f = R.farba(b.q[3] or PAL.guzik)
		local X_, Y_ = x + b.x, y + b.y
		local nad = mx and mx >= X_ and mx < X_ + b.w and my >= Y_ and my < Y_ + b.h
		O.zPamieci("dziadb" .. b.x .. "_" .. b.y, `{b.q[1]}{b.w}x{b.h}{b.q[3]}{nad}`, b.w, b.h, X_, Y_, function()
			O.owal(0, 0, b.w, b.h, 5, nad and c(PAL.zloto) or INK) O.owal(2, 2, b.w - 4, b.h - 4, 3, function(_, r) return r < 2 and f[1] or r > b.h - 10 and f[4] or f[2] end)
			O.napisSr(b.q[1], b.w // 2, b.q.ik and b.h - 14 or b.h // 2 - 1, PAP, 2)
		end)
		if b.q.ik then O.ikonaSr(b.q.ik(), X_ + b.w // 2, Y_ + 27) end
	end
	-- strzałka: jest jeszcze coś do przeczytania
	if not mowi and okno.str < #n.t and czas % .8 < .5 then local X_, Y_ = x + w - 24, y + okno.by - 16 for i = 0, 5 do O.pkt(X_ - 6 + i, Y_ + i, 13 - 2 * i, 1, INK) end end
end
-- strzałka wskazująca miejsce: skacze nad punktem ekranu; gora = pokazuje w górę (pod przyciskiem okna)
function Dz.strzalka(x, y, czas, wGore)
	local k = c(PAL.zloto)
	local s = floor(abs(sin(czas * 5)) * 8)
	for q = 0, 1 do
		local kk, o = q == 0 and INK or k, 2 - 2 * q
		if wGore then
			local Y = y + s
			for i = 0, 9 do O.pkt(x - i - o, Y + i - o, 2 * i + 1 + 2 * o, 1 + o, kk) end O.pkt(x - 4 - o, Y + 10 - o, 9 + 2 * o, 12 + 2 * o, kk)
		else
			local Y = y - s
			O.pkt(x - 4 - o, Y - 22 - o, 9 + 2 * o, 12 + 2 * o, kk) for i = 0, 9 do O.pkt(x - 9 + i - o, Y - 10 + i, 19 - 2 * i + 2 * o, 1 + o, kk) end
		end
	end
end
return Dz
