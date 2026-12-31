-- Jedyny skrypt na serwerze: wczytuje i zapisuje postęp, liczy, dokąd gracze dochodzą, i łączy graczy we wspólnej grze (Pokoje). Walka i łupy dzieją się u graczy.
local Players, RunService = game:GetService("Players"), game:GetService("RunService")
local DataStoreService, AnalyticsService = game:GetService("DataStoreService"), game:GetService("AnalyticsService")
local My = require(script.Mapy)
-- najpierw to, zanim wejdzie pierwszy gracz
local paczka = game:GetService("StarterPlayer").StarterPlayerScripts:FindFirstChild("Gra")
local krainy = paczka and paczka:FindFirstChild("dane") and My.wyjmij(paczka.dane)
if krainy then krainy.Parent = game:GetService("ServerStorage") end
local Mg, Pk = require(script:WaitForChild("Magazyn")), require(script:WaitForChild("Pokoje"))

local ok, sklep = pcall(function() return DataStoreService:GetDataStore(RunService:IsStudio() and "BlockyPaws_Studio" or "BlockyPaws_1") end)
if not ok then sklep = nil end
local M = Mg.nowy(sklep, { czas = os.time, czekaj = task.wait, job = game.JobId ~= "" and game.JobId or "studio" })

local F = Instance.new("Folder")
F.Name = "Konto"
local function rem(kl, n) local r = Instance.new(kl) r.Name = n r.Parent = F return r end
local rWczytaj, rZapisz, rKrok = rem("RemoteFunction", "Wczytaj"), rem("RemoteEvent", "Zapisz"), rem("RemoteEvent", "Krok")
local rKraina = rem("RemoteEvent", "Kraina")
local rRazem, rKlatki = rem("RemoteEvent", "Razem"), rem("UnreliableRemoteEvent", "Klatki")
F.Parent = game:GetService("ReplicatedStorage")

local ost, kroki = {}, {} -- kiedy ostatnio przyszły dane; które kroki już policzone
local STUDIO = 428465117 -- grupa studia: jej administratorzy (ranga 254 i wyżej) mają w ustawieniach tryb próbny
local function tester(p)
	if RunService:IsStudio() then return true end
	local ok_, r = pcall(function() return p:GetRankInGroup(STUDIO) end)
	return ok_ and r >= 254
end
rWczytaj.OnServerInvoke = function(p)
	local d, zapis = M.wczytaj(p.UserId)
	return { d = d, zapis = zapis, tester = tester(p) }
end
rZapisz.OnServerEvent:Connect(function(p, d)
	local t = os.clock()
	if ost[p] and t - ost[p] < 2 then return end
	ost[p] = t
	M.przyjmij(p.UserId, d)
end)
rKraina.OnServerEvent:Connect(function(p, n) if krainy then My.daj(krainy, p:FindFirstChild("PlayerGui"), n) end end)
-- kroki samouczka i większe osiągnięcia; każdy liczy się raz na wizytę
local ZDARZENIA = { nora = true, szlam = true, krol = true, brutus = true, racco = true, magnus = true, clanks = true, faraon = true, trex = true, sprzedaz = true, skipped = true }
rKrok.OnServerEvent:Connect(function(p, nr, id)
	local k = kroki[p]
	if not k then k = {} kroki[p] = k end
	if type(id) ~= "string" or #id > 20 or k[id] then return end
	if type(nr) == "number" and nr >= 1 and nr <= 20 and nr % 1 == 0 then
		k[id] = true
		pcall(function() AnalyticsService:LogOnboardingFunnelStepEvent(p, nr, id) end)
	elseif nr == nil and ZDARZENIA[id] then
		k[id] = true
		pcall(function() AnalyticsService:LogCustomEvent(p, id) end)
	end
end)

-- wspólna gra
local Pok = Pk.nowy({
	wyslij = function(p, ...) rRazem:FireClient(p, ...) end, klatka = function(p, od, b) rKlatki:FireClient(p, od, b) end,
	id = function(p) return p.UserId end, nazwa = function(p) return p.Name end, czas = os.clock,
})
rRazem.OnServerEvent:Connect(function(p, co, a, b, c, d, e, f)
	if co == "zd" then Pok.zdarzenia(p, a, b) elseif co == "wejdz" then Pok.wejdz(p, a, b, c == true, d, e, f) elseif co == "ziarno" then Pok.ziarno(p, a) elseif co == "wyglad" then Pok.wyglad(p, a, b) end
end)
rKlatki.OnServerEvent:Connect(Pok.klatka)
task.spawn(function() while true do task.wait(1) Pok.pilnuj() end end)

Players.PlayerRemoving:Connect(function(p)
	Pok.wyjdz(p)
	ost[p], kroki[p] = nil, nil
	M.zapisz(p.UserId, true)
end)
task.spawn(function()
	while true do
		task.wait(45)
		-- także bez nowych danych: odświeża blokadę sesji
		for id in table.clone(M.gracze) do task.spawn(M.zapisz, id) end
	end
end)
game:BindToClose(function()
	local n = 0
	for id in table.clone(M.gracze) do n += 1 task.spawn(function() M.zapisz(id, true) n -= 1 end) end
	local t = os.clock()
	while n > 0 and os.clock() - t < 25 do task.wait(.1) end
end)
