--!native
--!optimize 2
-- Język napisów: angielski (domyślny) albo polski, wybór w Ustawieniach. Kod gry wszędzie zostaje po angielsku: Obraz.luau pyta J.t tuż przed narysowaniem.
-- Słownik (Slownik1 i 2) wczytuje się dopiero przy pierwszym wyborze polskiego. Polskie litery mają w piśmie gry własne numery: 127..135 małe, 136..144 wielkie.
local J = { pl = false, wersja = 0, brak = {} } -- brak = napisy bez tłumaczenia (do prób)
local PAM, ile = {}, 0 -- gotowe odpowiedzi
local D, WZ, GEN = nil, nil, nil -- zwykłe wpisy, wzory z miejscem na słowo i nazwy statystyk po liczbie ("+5 siły")
local LIT = "acelnosxzACELNOSXZ" -- w słowniku ~a to litera z ogonkiem, ~x to z z kreską, ~z to z z kropką
local function naNasze(s) return (s:gsub("~(%a)", function(z) return string.char(126 + LIT:find(z, 1, true)) end)) end
function J.gora(s) return (s:upper():gsub("[\127-\135]", function(z) return string.char(z:byte() + 9) end)) end
local function dol(s) return (s:lower():gsub("[\136-\144]", function(z) return string.char(z:byte() - 9) end)) end
-- liczby zamienia na #, żeby "+5 GOLD" i "+80 GOLD" były jednym wpisem
local function bezLiczb(s)
	local l, w, p = {}, {}, 1
	while true do
		local a, b = s:find("%d+", p)
		if not a then break end
		local _, c = s:find("^[%.,]%d+", b + 1)
		b = c or b
		table.insert(w, s:sub(p, a - 1)) table.insert(w, "#") table.insert(l, s:sub(a, b)) p = b + 1
	end
	table.insert(w, s:sub(p))
	return table.concat(w), l
end
local function wczytaj()
	D, WZ, GEN = {}, {}, {}
	for _, n in { "Slownik1", "Slownik2" } do
		for _, w in require(script.Parent[n]):split("\n") do
			local a, b = w:match("^(.-)|(.*)$")
			if a then
				a, b = a:gsub("\\n", "\n"):lower(), naNasze((b:gsub("\\n", "\n")))
				local klucz, wart = bezLiczb((a:gsub("{!?}", "#"))), nil
				if not b:find("{%d}") then wart = bezLiczb((b:gsub("{}", "#"))) end
				if wart and not a:find("{!}") then D[klucz] = wart if klucz:sub(1, 2) == "+#" then GEN[klucz:sub(3)] = wart:sub(3) end end
				if a:sub(1, 2) == "% " then for _, z in { "+#", "-#", "#" } do D[z .. klucz] = "\1" .. z .. wart end GEN[klucz] = wart end -- "+5% Attack Damage" z "% Attack Damage"
				if a:find("{!?}") then
					local wz, waga, p, sc = "^", 0, 1, {}
					while true do
						local x, y = a:find("{!?}", p)
						local cz = a:sub(p, (x or #a + 1) - 1)
						waga += #cz
						wz ..= cz:gsub("%p", "%%%0")
						if not x then break end
						table.insert(sc, y - x == 2)
						wz ..= "()..-()" p = y + 1
					end
					table.insert(WZ, { wz = wz .. "$", b = b, waga = waga, sc = sc })
				end
			end
		end
	end
	table.sort(WZ, function(x, y) if x.waga ~= y.waga then return x.waga > y.waga end return x.wz < y.wz end)
end
-- wielkość liter jak w angielskim napisie
local function jak(s, t)
	if not s:find("%l") then return J.gora(t) end
	if not t:find("[%l\127-\135]") then t = t:sub(1, 1) .. dol(t:sub(2)) end
	local z = s:match("%a")
	if z and z:find("%l") and s:find("^%W*%l") then local i = t:find("[%a\127-\144]") if i then t = t:sub(1, i - 1) .. dol(t:sub(i, i)) .. t:sub(i + 1) end end
	if s:find("^%u") and t:find("^[%l\127-\135]") then t = J.gora(t:sub(1, 1)) .. t:sub(2) end
	return t
end
local function wstaw(b, l) local i = 0 return (b:gsub("#", function() i += 1 return l[i] end)) end
local szukaj
local function czesc(s) return not s:find("%a") and s or szukaj(s) end -- sama liczba albo tłumaczenie; nil = nie ma
function szukaj(s, bezWz)
	local prz, r, za = s:match("^(%s*)(.-)(%s*)$")
	if r == "" then return s end
	local m = r:lower()
	local k, l = bezLiczb(m)
	local w = D[k]
	if w then
		if w:sub(1, 1) == "\1" then return prz .. wstaw(jak(r, w:sub(2)), l) .. za end
		return prz .. wstaw(jak(r, w), l) .. za
	end
	if r:find("\n") then
		local o, ma = {}, false
		for _, q in r:split("\n") do local t = czesc(q) ma = ma or t ~= nil and t ~= q table.insert(o, t or q) end
		if ma then return prz .. table.concat(o, "\n") .. za end
		return nil
	end
	for _, q in WZ do
		local c = { m:match(q.wz) }
		if c[1] then
			local w_, ok = {}, true
			for i, sc in q.sc do
				local x = r:sub(c[2 * i - 1], c[2 * i] - 1)
				local t = czesc(x)
				if sc and (not t or not x:find("%a")) then ok = false break end
				w_[i] = t or x
			end
			if ok then
				local i = 0
				local t = jak(r, (q.b:gsub("{(%d?)}", function(n) i += 1 return "\2" .. (n ~= "" and n or i) .. "\2" end)))
				return prz .. t:gsub("\2(%d+)\2", function(n) return w_[tonumber(n)] end) .. za
			end
		end
	end
	-- "Fire  20%", "Fire: burns more", "+5 coś"
	for _, d in { "  ", ": " } do
		local a, b = r:find(d, 1, true)
		if a then
			while d == "  " and r:sub(b + 1, b + 1) == " " do b += 1 end
			local x, y = r:sub(1, a - 1), r:sub(b + 1)
			local t, u = czesc(x), czesc(y)
			if t and t ~= x or u and u ~= y then return prz .. (t or x) .. r:sub(a, b) .. (u or y) .. za end
		end
	end
	-- "3-12% Attack Damage", "10-14 a bolt"
	local a, p_, b = r:match("^([%+%-]?%d[%d%.,%-]*)(%%? )(.+)$")
	if a then
		local g = GEN[p_ .. b:lower()]
		if g then return prz .. a .. jak(r, g) .. za end
		local t = szukaj(b) if t then return prz .. a .. p_ .. t .. za end
	end
	-- "LEVEL 12", "TOME LV 4-6", "Rare 30%"
	b, a = r:match("^(.-)( %d[%d%.,%-/%%]*)$")
	if b then local t = szukaj(b) if t then return prz .. t .. a .. za end end
	-- "+SHORT SWORD", "Smells like victory."
	a, b, p_ = r:match("^([%+%-\"])(.+[^\"])(\"?)$")
	if a and b:find("^%a") then local t = szukaj(b) if t then return prz .. a .. t .. p_ .. za end end
	return nil
end
function J.t(s)
	if not J.pl then return s end
	local w = PAM[s]
	if w then return w end
	if not s:find("%a%a") and not s:find("^%a$") or s:find("[\127-\144]") then return s end
	if ile > 4000 then PAM, ile = {}, 0 end
	w = szukaj(s)
	if not w then J.brak[s] = true w = s end
	PAM[s] = w ile += 1
	if not PAM[w] and not D[w:lower()] then PAM[w] = w ile += 1 end -- gotowy polski napis bez ogonków też już nie wraca do słownika
	return w
end
-- ten napis jest już gotowy (na przykład wiersz przetłumaczonego tekstu): nie szukaj go w słowniku
function J.got(s) if J.pl and not PAM[s] then PAM[s] = s ile += 1 end return s end
function J.ustaw(pl)
	if J.pl == pl then return end
	if pl and not D then wczytaj() end
	J.pl = pl J.wersja += 1
	PAM, ile = {}, 0
end
return J
