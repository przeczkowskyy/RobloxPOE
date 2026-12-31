-- Magazyn: zapis postępu gracza z blokadą sesji. Gdy wczytanie się nie uda, gra działa bez zapisu i niczego nie nadpisuje.
-- Nic tu nie wie o Robloxie poza magazynem, który dostaje w Mg.nowy, więc całość sprawdza się na udawanym (testy/zapis.luau).
local Mg = {}
Mg.WER = 1 -- wersja układu danych; przy zmianie układu dopisać przeróbkę w Mg.popraw
Mg.BLOKADA = 90 -- po tylu sekundach bez odświeżenia cudza blokada wygasa (autozapis odświeża ją co 45 s)
Mg.PROBY = 5 -- tyle razy czeka na serwer, z którego gracz właśnie wyszedł; potem przejmuje zapis, a tamten serwer już niczego nie zapisze
Mg.CZEKA = 3

-- ---------- sprawdzanie danych od gracza ----------
-- przepuszcza tylko zwykłe tabele, liczby skończone, krótkie napisy i tak/nie; wszystko inne znika
local function czysc(v, gl, licz)
	local t = type(v)
	if t == "number" then return v == v and math.clamp(v, -1e9, 1e9) or nil end
	if t == "boolean" then return v end
	if t == "string" then return #v <= 40 and utf8.len(v) and v or nil end
	if t ~= "table" or gl > 6 then return nil end
	local w = {}
	-- lista albo słownik, nigdy oba naraz: mieszanej tabeli magazyn nie przyjmie
	if #v > 0 then
		for i = 1, math.min(#v, 700) do
			licz.n += 1
			if licz.n > 40000 then break end
			local x = czysc(v[i], gl + 1, licz)
			if x == nil then return nil end
			w[i] = x
		end
	else
		for k, x in v do
			licz.n += 1
			if licz.n > 40000 then break end
			if type(k) == "string" and #k <= 40 and utf8.len(k) then w[k] = czysc(x, gl + 1, licz) end
		end
	end
	return w
end
local function calk(x, a, b, dom) return type(x) == "number" and math.clamp(math.floor(x), a, b) or dom end
function Mg.popraw(d)
	if type(d) ~= "table" then return nil end
	d = czysc(d, 0, { n = 0 })
	if not d or type(d.eq) ~= "table" or type(d.st) ~= "table" then return nil end
	d.v = Mg.WER
	d.lvl, d.exp, d.zl = calk(d.lvl, 1, 500, 1), calk(d.exp, 0, 1e9, 0), calk(d.zl, 0, 1e9, 0)
	-- każdy poziom od drugiego daje jeden punkt; wydane na heksy już się wliczają, a heks klasy jest darmowy
	local kup = type(d.kup) == "table" and #d.kup or 0
	d.punkty = calk(d.punkty, 0, math.max(0, d.lvl - 1 - math.max(0, kup - 1)), 0)
	return d
end

-- ---------- magazyn ----------
-- sklep = DataStore, x = { czas(), czekaj(s), job }
function Mg.nowy(sklep, x)
	local M = { gracze = {} } -- [userId] = { d = dane, nowe = do zapisania, zapis = można zapisywać }
	local wychodzi = {} -- kto wyszedł, a jego ostatni zapis jeszcze trwa
	local function klucz(id) return "User_" .. id end
	local function cudza(s) return type(s) == "table" and s.job ~= x.job and x.czas() - (tonumber(s.t) or 0) < Mg.BLOKADA end
	-- oddaje dane (albo nil dla nowego gracza) i czy postęp będzie zapisywany
	function M.wczytaj(id)
		while wychodzi[id] do x.czekaj(.2) end
		local stary = M.gracze[id]
		if stary then return stary.d, stary.zapis end
		local p = { zapis = false }
		M.gracze[id] = p
		if not sklep then return nil, false end
		local bledy = 0
		for proba = 1, Mg.PROBY + 1 do
			local zajete, dane = false, nil
			local ok, blad = pcall(function()
				sklep:UpdateAsync(klucz(id), function(q)
					q = type(q) == "table" and q or {}
					if proba <= Mg.PROBY and cudza(q.s) then zajete = true return nil end
					zajete = false
					dane = q.d
					q.s = { job = x.job, t = x.czas() }
					return q, { id }
				end)
			end)
			if M.gracze[id] ~= p then return nil, false end -- wyszedł w trakcie
			if ok and not zajete then
				p.zapis, p.d = true, dane
				return dane, true
			end
			-- w Studio z wyłączonym dostępem do zapisów nie ma na co czekać
			if not ok then bledy += 1 if bledy >= 3 or tostring(blad):find("StudioAccess") then break end end
			x.czekaj(Mg.CZEKA)
		end
		return nil, false
	end
	-- dane od gracza: tylko do pamięci serwera
	function M.przyjmij(id, d)
		local p = M.gracze[id]
		if not p or not p.zapis then return false end
		d = Mg.popraw(d)
		if not d then return false end
		p.d, p.nowe = d, true
		return true
	end
	-- na dysk; koniec = gracz wychodzi, więc blokada znika
	function M.zapisz(id, koniec)
		local p = M.gracze[id]
		if koniec then M.gracze[id] = nil end
		if not p or not p.zapis then return false end
		if koniec then wychodzi[id] = true end
		local stracona = false
		local d = p.d
		p.nowe = false
		local ok
		for proba = 1, koniec and 3 or 1 do
			ok = pcall(function()
				sklep:UpdateAsync(klucz(id), function(q)
					q = type(q) == "table" and q or {}
					-- inny serwer przejął zapis: ten już nic nie zmienia
					if q.s and q.s.job ~= x.job then stracona = true return nil end
					stracona = false
					if d then q.d = d end
					q.s = not koniec and { job = x.job, t = x.czas() } or nil
					return q, { id }
				end)
			end)
			if ok then break end
			if koniec and proba < 3 then x.czekaj(1) end
		end
		if stracona then p.zapis = false end
		if not ok then p.nowe = true end
		wychodzi[id] = nil
		return ok and not stracona
	end
	return M
end
return Mg
