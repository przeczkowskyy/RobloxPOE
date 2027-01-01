--!native
--!optimize 2
-- Odnowa: po kwadransie kraina zaczyna się od nowa. W lesie powstaje nowa mapa, w mieście wracają potwory, przeszkody i skarby.
-- Kwadrans rusza dopiero, gdy na mapie nie ma już żywych wrogów albo gdy kotek z niej wyjdzie. Kto wróci wcześniej, zastaje mapę taką, jaką zostawił.
-- Na mapie zegara nie widać: odlicza się nad wyspą krainy w oknie mapy (Mapa.luau).
-- W grze z innymi pilnuje tego gospodarz: podaje, ile zostało, a na końcu ziarno nowej mapy, żeby wszyscy trafili na taką samą.
local PAL = require(script.Parent.Paleta)
local R, O, Lo = require(script.Parent.Rysik), require(script.Parent.Obraz), require(script.Parent.Losuj)
local Sc, Mi, Sf = require(script.Parent.Scenka), require(script.Parent.Miejsca), require(script.Parent.Strefy)
local floor, max, min = math.floor, math.max, math.min
local Od = { CO = 900 } -- co ile sekund
local ZAPOWIEDZ, KONIEC = 60, 10
local ZAPAS = 30 -- tyle zostaje po walce z bossem albo przy skarbie, żeby zdążyć pozbierać łup
local G, kot = nil, nil
local g = Random.new()
local c = O.c
local kon = {} -- [kraina] = kiedy koniec; puste = zegar stoi
local cel = nil -- { n, z = nowe ziarno }: już pora, kotek czeka tylko na wolną chwilę
local mow, slane, licz = 999, -9, 0
local function mod(n) return require(script.Parent[n]) end
local function zostalo(n) return kon[n] and max(0, kon[n] - G.czas()) or nil end
Od.zostalo = function(n) return G and zostalo(n) end
function Od.swieza(n) kon[n] = nil end
-- kot z obozu wysyła na mapę, na której już nic nie ma (Zlecenia.luau): następne wejście zastaje ją od nowa
function Od.zaraz(n) if G and O.gdzie ~= n then kon[n] = G.czas() end end
-- czy są jeszcze żywi wrogowie; liczą się ci sami, co na minimapie. Drugi wynik: ilu jest wszystkich
local function zywi()
	local ile, z = 0, 0
	for _, w in G.wrogowie do if w.bt and not w.tren and not w.bezl then z += 1 if w.hp > 0 then ile += 1 end end end
	return ile, z
end
-- czas minął pod nieobecność kotka: następne wejście to nowa mapa
function Od.minelo(n) return G ~= nil and kon[n] ~= nil and kon[n] <= G.czas() end
function Od.wejdz(n)
	cel = nil mow = 999 licz = 0
	if kon[n] then kon[n] = zywi() == 0 and max(kon[n], G.czas() + ZAPOWIEDZ + 1) or nil end
end
-- sekretne miejsca (Nory.luau) nie mają zegara: odnawia je ich kraina
function Od.wyszedl(n) if G and mod("Kampania").jest(n) and not Sf.wNorze(n) and not kon[n] then kon[n] = G.czas() + Od.CO end end
-- następne ziarno wynika z poprzedniego: kto wraca na starą mapę później, i tak trafi potem tam, gdzie reszta
local function nastepne(z) return type(z) == "number" and max(1, floor(z) % 2147483647 * 48271 % 2147483647) or g:NextInteger(1, 2 ^ 31 - 2) end
local function trzyma() local Ka = mod("Kampania") return Ka.zamknieta() or Ka.boss ~= nil and Ka.boss.hp > 0 or mod("Skarby").trwa() or Sc.jest() end
local function rusz()
	local n = cel.n
	if kot.hp <= 0 or kot.anim == "czyta" or Mi.zajety() or Sc.jest() then return end
	local las = Lo.jest(n)
	mod("Wyprawa").odnow(n, cel.z)
	if Mi.przejdz(n, function() mod("Kampania").baner(las and "NEW MAP!" or "EVERYTHING IS BACK!", las and "the paths have moved" or "enemies, walls and treasure", c(PAL.zloto)) end) then cel, kon[n] = nil, nil G.dzwiek("chaos", .7, 1.2) end
end
-- od gospodarza: ile zostało, a przy zerze także nowe ziarno
function Od.zdalnie(ile, z)
	local n = O.gdzie
	if type(ile) ~= "number" or ile ~= ile or ile <= 0 and z == O.ziarno[n] then return end
	kon[n] = G.czas() + math.clamp(ile, 0, Od.CO)
	if ile <= 0 and type(z) == "number" and z == z then cel = { n = n, z = math.clamp(floor(z), 1, 2 ^ 31 - 2) } end
end
function Od.krok(n)
	if Sf.wNorze(n) then return end
	if cel then if cel.n == n then rusz() else cel = nil end return end
	if not G.gosc() and G.czas() - licz > .5 then
		licz = G.czas()
		local ile, z = zywi()
		if ile > 0 then kon[n] = nil elseif z > 0 and not kon[n] then kon[n] = G.czas() + Od.CO G.slij("zeg", Od.CO) end
	end
	local ile = zostalo(n)
	if not ile then return end
	if not G.gosc() then
		if ile < ZAPAS and trzyma() then
			kon[n] = G.czas() + ZAPAS ile = ZAPAS
			if G.czas() - slane > 3 then slane = G.czas() G.slij("zeg", ZAPAS) end
		elseif ile <= 0 then
			local z = nastepne(O.ziarno[n])
			cel = { n = n, z = z } G.slij("zeg", 0, z)
			return
		end
	end
	local las = Lo.jest(n)
	if ile <= ZAPOWIEDZ and mow > ZAPOWIEDZ then
		if not G.gosc() then G.slij("zeg", floor(ile)) end
		mod("Kampania").baner(las and "THE PATHS ARE MOVING" or "THIS PLACE RESETS SOON", las and "new map in one minute, grab your loot" or "everything returns in one minute", c(PAL.zloto))
		G.dzwiek("poziom", .4, .8)
	elseif ile <= KONIEC and mow > ile and floor(mow) ~= floor(ile) then G.dzwiek("klik", 1, .8) end
	mow = ile
end
-- odliczanie do okna mapy; mapa, na której kotek właśnie jest, nie pokazuje nic
function Od.napis(n)
	local ile = G and n ~= O.gdzie and zostalo(n) or 0
	if ile <= 0 then return nil end
	ile = math.ceil(ile)
	return `{ile // 60}:{string.format("%02d", ile % 60)}`, ile <= ZAPOWIEDZ and c(PAL.zloto) or R.PAP
end
function Od.start(q) G = q kot = q.kot end
return Od
