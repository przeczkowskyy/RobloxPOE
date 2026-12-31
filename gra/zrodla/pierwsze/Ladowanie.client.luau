-- Ekran ładowania (ReplicatedFirst): miasto nocą z Wielkim Kłębkiem, a na dole kotek goni kłębek, który rozwija nitkę. Nitka to pasek postępu.
-- Postęp podaje gra (atrybuty gracza "Postep" 0..1 i "Gotowe"); obrazki robi narzedzia/plakaty_sklad.py (wczytywanie).
local RF, Players, Run, CP = game:GetService("ReplicatedFirst"), game:GetService("Players"), game:GetService("RunService"), game:GetService("ContentProvider")
local TLO, LOGO, RUCH = "rbxassetid://82170586383788", "rbxassetid://110108365902863", "rbxassetid://93181509661980"
local KW, KH = 109, 113 -- jedna klatka paska: 6 klatek biegu i kłębek
local TUSZ, NOC, ZLOTO, JASNE, KREM = Color3.fromHex("2a1a3e"), Color3.fromHex("1d1230"), Color3.fromHex("efc050"), Color3.fromHex("f9dc84"), Color3.fromHex("fff0d6")
local RADY = {
	"Yarn wakes up your gear: one ball, one new bonus.",
	"Big enemies draw a red mark first. Roll out of it!",
	"Three balls of one color wind into one better ball.",
	"Some walls only pretend to be walls. Hit them.",
	"Nests spit out rats until you smash them.",
	"Freeze an enemy, hit it hard and it shatters.",
	"Beat a land's boss and the taxi learns a new road.",
	"Sell what you don't need to the SHOPKEEPER.",
	"The thicker the book, the better the skills inside.",
	"Every level gives one point for the SKILL TREE.",
	"Dead ends hide chests. Curious cats get rich.",
}
RF:RemoveDefaultLoadingScreen()
local ja = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name, gui.IgnoreGuiInset, gui.DisplayOrder, gui.ResetOnSpawn = "Ladowanie", true, 1000, false
local g = Instance.new("CanvasGroup")
g.Size, g.BackgroundColor3, g.BorderSizePixel, g.Parent = UDim2.fromScale(1, 1), NOC, 0, gui
local function obraz(id, rodz, z)
	local i = Instance.new("ImageLabel")
	i.Image, i.BackgroundTransparency, i.ResampleMode, i.ZIndex, i.Parent = id, 1, Enum.ResamplerMode.Pixelated, z, rodz
	return i
end
local tlo = obraz(TLO, g, 1)
tlo.Size, tlo.ScaleType, tlo.ImageTransparency = UDim2.fromScale(1, 1), Enum.ScaleType.Crop, 1
local logo = obraz(LOGO, g, 2)
logo.AnchorPoint, logo.Position, logo.Size, logo.ScaleType, logo.ImageTransparency = Vector2.new(.5, 0), UDim2.fromScale(.5, .06), UDim2.fromScale(.84, .24), Enum.ScaleType.Fit, 1
local lim = Instance.new("UISizeConstraint") lim.MaxSize = Vector2.new(1160, 170) lim.Parent = logo
local dol = Instance.new("Frame") -- pas na dole: rada i nitka
dol.AnchorPoint, dol.Position, dol.Size, dol.BackgroundTransparency, dol.ZIndex, dol.Parent = Vector2.new(.5, 1), UDim2.fromScale(.5, .985), UDim2.fromScale(.7, .19), 1, 3, g
local function pasek(kol, z, gr) local f = Instance.new("Frame") f.BackgroundColor3, f.BorderSizePixel, f.ZIndex, f.AnchorPoint, f.Parent = kol, 0, z, Vector2.new(0, .5), dol local c = Instance.new("UICorner") c.CornerRadius = UDim.new(1, 0) c.Parent = f f.Size = UDim2.new(1, 0, 0, gr) return f end
local tor, brzeg, nitka, blask = pasek(TUSZ, 3, 14), pasek(Color3.fromHex("4a3060"), 4, 6), pasek(ZLOTO, 5, 6), pasek(JASNE, 6, 2)
local kot, kleb = obraz(RUCH, dol, 8), obraz(RUCH, dol, 7)
kot.ImageRectSize, kleb.ImageRectSize, kleb.ImageRectOffset = Vector2.new(KW, KH), Vector2.new(KW, KH), Vector2.new(KW * 6, 0)
kot.AnchorPoint, kleb.AnchorPoint = Vector2.new(.5, 1), Vector2.new(.5, .5)
local function napis(y, h, kol) local t = Instance.new("TextLabel") t.BackgroundTransparency, t.Font, t.TextColor3, t.TextScaled, t.ZIndex, t.Parent = 1, Enum.Font.FredokaOne, kol, true, 9, dol t.AnchorPoint, t.Position, t.Size = Vector2.new(.5, .5), UDim2.fromScale(.5, y), UDim2.fromScale(1.3, h) local s = Instance.new("UIStroke") s.Color, s.Thickness, s.Parent = TUSZ, 2, t local m = Instance.new("UITextSizeConstraint") m.MaxTextSize, m.MinTextSize, m.Parent = 24, 11, t return t end
local rada = napis(.86, .24, KREM)
gui.Parent = ja:WaitForChild("PlayerGui")
local gotowy = false
task.spawn(function() pcall(function() CP:PreloadAsync({ tlo, logo, kot }) end) gotowy = true end)

local t, p, jasno, kon, nr = 0, 0, 0, nil, math.random(#RADY)
local ost = 0
rada.Text = RADY[nr]
local pol
pol = Run.RenderStepped:Connect(function(dt)
	t += dt
	if gotowy or t > 3 then jasno = math.min(1, jasno + dt * 2.5) end
	tlo.ImageTransparency, logo.ImageTransparency, kot.ImageTransparency, kleb.ImageTransparency = 1 - jasno, 1 - jasno, 1 - jasno, 1 - jasno
	-- póki gra się nie odezwie, nitka i tak powoli rośnie
	local cel = math.max(ja:GetAttribute("Postep") or 0, .35 * (1 - math.exp(-t / 5)))
	local gra = ja:GetAttribute("Gotowe") == true or t > 60
	if gra then cel = 1 end
	p += math.clamp(cel - p, 0, dt * (gra and .9 or .45))
	if gra and p > .995 and t > 3 and not kon then kon = t end
	local z = kon and t - kon or 0
	local W, H = dol.AbsoluteSize.X, dol.AbsoluteSize.Y
	local x = p + (z > 0 and (z * z * 1.6) or 0)
	local y = .52
	local k = math.max(1, math.floor(H / 92 + .5)) * .5 -- całe połówki, żeby piksele były równe
	k = math.max(.5, k)
	tor.Position, brzeg.Position, nitka.Position, blask.Position = UDim2.new(0, -5, y, 0), UDim2.new(0, 0, y, 0), UDim2.new(0, 0, y, 0), UDim2.new(0, 2, y, -1)
	tor.Size = UDim2.new(1, 10, 0, 14)
	nitka.Size, blask.Size = UDim2.new(math.min(1, p), 0, 0, 6), UDim2.new(math.min(1, p), -4, 0, 2)
	kleb.Size, kot.Size = UDim2.fromOffset(KW * k, KH * k), UDim2.fromOffset(KW * k, KH * k)
	kleb.Position = UDim2.new(x, 0, y, -math.floor(30 * k) - math.floor(math.abs(math.sin(t * 6)) * 3))
	kleb.Rotation = math.floor(x * W / (30 * k) * 57.3 / 15) * 15
	kot.Position = UDim2.new(x, -math.floor(92 * k), y, 4 - (z > 0 and math.floor(math.sin(math.min(1, z * 2) * math.pi) * 40 * k) or 0))
	kot.ImageRectOffset = Vector2.new(math.floor(t * 14) % 6 * KW, 0)
	if t - ost > 3.6 then ost = t nr = nr % #RADY + 1 rada.Text = RADY[nr] end
	if kon then
		g.GroupTransparency = math.clamp((z - .35) / .45, 0, 1)
		if z > .85 then pol:Disconnect() gui:Destroy() end
	end
end)
