-- Mapy: obrazy krain ważą kilkanaście megabajtów, więc nie jadą do gracza przy wejściu do gry.
-- Zaraz po starcie serwera wyjmuję ciężkie części z paczki startowej, a potem każdy gracz dostaje tylko te krainy, do których rusza.
-- Pliki i miejsce w Studiu zostają bez zmian: wyjmowanie dzieje się dopiero w działającej grze.
local My = {}
local OD_RAZU = { zaulek = true, trening = true } -- tu się zaczyna, więc jadą od razu
local CIEZKIE = { "kolor", "wys", "znak", "obszary", "rzeczy" }

-- dane = moduł z danymi w paczce startowej; oddaje magazyn: folder na serwerze, w nim po jednym folderze na krainę
function My.wyjmij(dane)
	local mag = Instance.new("Folder")
	mag.Name = "Krainy"
	for _, m in dane:GetChildren() do
		if (m:FindFirstChild("kolor1") or m.Name:match("^atlas%a")) and not OD_RAZU[m.Name] then -- atlasy lasu (atlas1..5) zostają w paczce, bo rosną z nich też drzewa dookoła obozu
			local f = Instance.new("Folder")
			f.Name = m.Name
			for _, c in m:GetChildren() do
				for _, k in CIEZKIE do if c.Name:match("^" .. k .. "%d+$") then c.Parent = f break end end
			end
			f.Parent = mag
		end
	end
	return mag
end
-- wkłada krainę do PlayerGui, czyli tam, gdzie widzi ją tylko ten gracz; druga prośba o to samo nic nie robi
function My.daj(mag, gui, n)
	local f = type(n) == "string" and #n < 20 and mag:FindFirstChild(n)
	if not f or not gui then return false end
	local k = gui:FindFirstChild("Krainy")
	if not k then
		k = Instance.new("ScreenGui") -- nie znika, gdy postać pojawia się od nowa
		k.Name, k.ResetOnSpawn, k.Enabled = "Krainy", false, false
		k.Parent = gui
	end
	if k:FindFirstChild(n) then return false end
	f:Clone().Parent = k
	return true
end
return My
