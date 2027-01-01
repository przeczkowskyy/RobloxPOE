-- kliknięcia w rzeczy na mapie: dziura i drabina do podziemi z ośmiu stron, a oczyszczony ołtarz otwiera sklep za ości. KRAINY = lista
local w, prob = {}, 0
local PAN = Pa.PAN_()
local function klik(o) -- klika w środek tabliczki albo samej rzeczy, tak jak gracz
	if not o.nx and not o.pw then return false end
	local x, y = o.nx and o.nx + o.nw / 2 or o.px + o.pw / 2, o.nx and o.ny + 13 or o.py + o.ph / 2
	_mx, _my = x * O.sk, y * O.sk mysz.jest = true
	return Mi.wcisk(x, y, 1)
end
trybProbny()
for n in (WS:GetAttribute("Krainy") or "pus1 las1 kanal2"):gmatch("%S+") do
	przenies(n) Mi.wszedl() kot.camx = nil _szyb = true czasu(6)
	table.clear(wrogowie)
	for _, o in Ka.rzeczy(n) do
		if o.tab == "CLIMB DOWN" or o.tab == "CLIMB UP" then
			for a = 0, 7 do
				local X, Y = o.st[1] + math.cos(a * .785) * 5, o.st[2] + math.sin(a * .785) * 5
				if zajete(X, Y) then continue end
				kot.x, kot.y = X, Y kot.camx = nil table.clear(wrogowie) czasu(.6)
				_szyb = false czasu(.03) _szyb = true
				prob += 1
				local t = klik(o) czasu(5)
				local d = math.sqrt((kot.x - o.x) ^ 2 + (kot.y - o.y) ^ 2)
				if not t or d < 12 or kot.scena then table.insert(w, `{n} {o.tab} z kierunku {a}: trafil {tostring(t)} odleglosc {math.floor(d)} scena {tostring(kot.scena ~= nil)}`) end
			end
		end
		if o.sk == "oltarz" then
			o.zuz, o.sn, o.tab = true, 2, o.nap require(X.Osci).gotowy(o)
			for a = 0, 3 do
				local X, Y = o.x + math.cos(a * 1.57 + .4) * 6, o.y + math.sin(a * 1.57 + .4) * 6
				if zajete(X, Y) then continue end
				kot.x, kot.y = X, Y kot.camx = nil table.clear(wrogowie) czasu(.6)
				_szyb = false czasu(.03) _szyb = true
				prob += 1
				local t = klik(o) czasu(3)
				if not PAN.osci.otw then table.insert(w, `{n} oltarz z kierunku {a}: trafil {tostring(t)}, sklep zamkniety`) end
				if a == 0 then _szyb = false czasu(.05) kl(0, 0, O.FW, O.FH) _szyb = true end
				Pa.zamknijWszystko() czasu(.4)
			end
		end
	end
end
dane_ = `klikniec {prob} ZLE {#w}: {table.concat(w, " | ")}`
return gotowe(1)
