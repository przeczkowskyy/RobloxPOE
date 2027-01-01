-- Klatki: schowek narysowanych obrazków (potwory, bossowie, pociski). Każdy liczy się raz, potem bierze się go z pamięci.
-- Klatki jednej krainy to 50-60 MB, więc w pamięci zostają tylko dwie ostatnie miejscówki i to, co wspólne (kotek, łup, czary, kanały). Reszta narysuje się od nowa, gdy kotek tam wróci.
local Sf = require(script.Parent.Strefy)
local Kl = {}
local UIS = game:GetService("UserInputService")
local ILE = UIS.TouchEnabled and not UIS.MouseEnabled and 1 or 2 -- ile ostatnich miejsc zostaje; telefon ma mało pamięci
local PAM = {} -- wspólne, na zawsze
local MIEJ, ost = {}, {} -- [miejsce] = jego klatki; miejsca od ostatniego
local kp = PAM -- schowek miejsca, w którym jest kotek
local zlecone = {} -- [plansza] = jej klatki są już w kolejce
-- trzy poziomy krainy mają wspólny schowek; zaułek i kanały należą do wspólnego
local function grupa(n) n = Sf.kraj(n) return (n == "zaulek" or n == "proba" or n:match("^kanal")) and "" or n:match("^zlom") or n:match("^muzeum") or n end
-- wspólny obrazek
function Kl.wspolny(k, f, ...)
	local s = PAM[k]
	if not s then s = f(...) PAM[k] = s end
	return s
end
-- obrazek czegoś z miejsca, w którym jest kotek
-- Kl.kto = potwór, którego teraz rysuje główna pętla. Gdy w jednej klatce uzbiera się za dużo nowych obrazków (wpada cały tłum), potwór zostaje na chwilę przy poprzednim, a nowy powstaje klatkę albo dwie później: zamiast zacięcia widać płynną grę.
Kl.kto, Kl.brak, Kl.zuz = nil, false, 0
local LIMIT = .003 -- sekundy na nowe obrazki potworów w jednej klatce
function Kl.obraz(k, f, ...)
	local s = PAM[k] or kp[k]
	if not s then
		if Kl.kto then
			if Kl.zuz > LIMIT and Kl.kto.ostS then Kl.brak = true return Kl.kto.ostS end
			local t = os.clock()
			s = f(...)
			Kl.zuz += os.clock() - t
		else s = f(...) end
		kp[k] = s
	end
	return s
end
-- to samo dla kolejki: rysuje zawczasu do schowka jednego miejsca, a gdy ten schowek już przepadł, nie robi nic
local function doMiejsca(g, m)
	return function(k, f, ...)
		if g ~= "" and MIEJ[g] ~= m or PAM[k] or m[k] then return PAM[k] or m[k] end
		local s = f(...)
		m[k] = s
		return s
	end
end
-- kotek wchodzi na planszę n. las = kraina spoza miasta
function Kl.wejdz(n, l, Be, las)
	local r = Sf.rodzic(n)
	local g = grupa(r)
	if g == "" then kp = PAM else
		MIEJ[g] = MIEJ[g] or {}
		kp = MIEJ[g]
		local i = table.find(ost, g)
		if i then table.remove(ost, i) end
		table.insert(ost, 1, g)
		while #ost > ILE do
			local x = table.remove(ost)
			MIEJ[x] = nil
			for p in zlecone do if grupa(p) == x then zlecone[p] = nil end end
		end
	end
	local d = doMiejsca(g, kp)
	local function raz(k, f, ...) if not zlecone[k] then zlecone[k] = true f(...) end end
	if las then raz(r, Be.las, r, l, d) end
	if r:match("^zlom") then raz("zlom", Be.zlom, l, d) if r == "zlom2" or r == "zlom3" then raz("zlom2", Be.zlom2, l, d) end end
	if r:match("^muzeum") then raz(r, Be.muzeum, r, l, d) end
end
return Kl
