-- Dźwięki: nagrania ProSoundEffects z biblioteki Robloxa (darmowe dla gier). { id, od której sekundy, głośność, wysokość, ile sekund grać }
local SoundService, Content = game:GetService("SoundService"), game:GetService("ContentProvider")
local Tween = game:GetService("TweenService")
local D = {}
local g = Random.new()
-- każdy dźwięk to warstwy grane razem; z każdej warstwy losowany jest jeden wariant
local L = {
	ciecie1 = { { { 9126014020, .05, .6, 1 }, { 9126013644, .1, .65, 1 }, { 9126013811, .1, .8, 1 } } },
	ciecie2 = { { { 9126013382, .1, .65, 1.08 }, { 9126013302, .1, 1.2, 1.05 }, { 9119749145, 0, .4, 1.15 } } },
	ciecie3 = { { { 9119749145, 0, .55, .82 } }, { { 9120709477, .19, .6, .9 } } },
	cialo = { { { 9116197520, 0, .7, 1.1 }, { 9116197517, 0, 1.2, 1.1 }, { 9114487369, 0, 1.3, 1.1 } }, { { 9117969584, 0, .16, 1.25 }, { 9117969717, .04, .14, 1.25 } } },
	drewno = { { { 9120808574, 0, .7, 1 }, { 9113581977, .24, .9, .95 }, { 9113582284, .42, .9, .95 } }, { { 9126267420, 0, .7, .95 } } },
	kryt = { { { 9119746592, .06, .3, 1.12 } } },
	uderzenie = { { { 9118617342, .06, .32, 1 } }, { { 9118616398, 0, .8, .9 } } },
	wielkie = { { { 9118617342, .06, .5, .72 } }, { { 9113437538, .1, .9, .8 } }, { { 9118585250, 0, .6, .85 } } },
	rozpad = { { { 9120801774, .03, .55, .85 }, { 9120801707, 0, .8, .85 } }, { { 9120826936, .05, .35, .9 } } },
	pyk = { { { 9116406610, 0, .8, 1.25 } }, { { 9114123168, 0, .5, 1.35 }, { 9114123173, 0, .5, 1.35 } } },
	pisk = { { { 9114122864, 0, .3, 1.5 }, { 9114123168, 0, .3, 1.6 } } },
	rzut = { { { 9125648149, .06, .7, 1.25 } } },
	strzal = { { { 9113166206, .84, 1.5, 1.05 }, { 9113166218, .84, 1.6, 1.05 }, { 9113166355, .84, 1.2, 1.05 } }, { { 9114001369, 0, .28, 1.35 } } },
	wbita = { { { 9113162463, .04, .45, 1.05, .5 }, { 9113162981, 0, .6, 1.05, .4 } } },
	ogien = { { { 9114446277, .19, .42, 1.1 } } },
	wybuch = { { { 9119236749, 0, .85, 1.1 }, { 9119236757, .03, 1.2, 1.1 } }, { { 9118585250, 0, .35, 1 } } },
	lod = { { { 9114858761, .15, .75, 1.1, .8 }, { 9114857626, .52, .4, 1.15 } } },
	rozbicie = { { { 9114858761, .15, 1, 1.35 } }, { { 9120801774, .03, .5, 1.5 }, { 9120801707, 0, .7, 1.5 } }, { { 9119746592, .06, .2, 1.5 } } },
	chaos = { { { 9114277402, .1, .7, .6 } }, { { 9119236749, 0, .6, .65 } }, { { 9118617342, .06, .3, .55 } } },
	grom = { { { 9114277757, 0, 1, 1.1 }, { 9114277402, .1, .55, 1.15 } } },
	ksiega = { { { 9118835414, .84, 1.6, .85 }, { 9118835637, .64, 1.6, .85 } }, { { 9126073318, .1, 1.2, 1.05 } } },
	nawija = { { { 9118723089, .33, .55, 1.05, .85 }, { 9118723303, .5, .42, 1.05, .9 }, { 9118722917, .1, .45, .95, .7 } } },
	zaciska = { { { 9126073318, .1, 1.3, 1.1 } }, { { 9119717523, 0, .5, .85 } } },
	przewrot = { { { 9113470969, .48, .42, 1.12, .6 }, { 9113470802, .58, .34, 1.1, .4 } }, { { 9113823418, .32, .9, 1 } }, { { 9120709477, .19, .3, .85 } } },
	zryw = { { { 9120709477, .19, .9, 1.05 } }, { { 9120718279, .36, .35, 1.3 } } },
	mikstura = { { { 9113944349, .03, .7, 1.05 } }, { { 9114171960, .22, 1.6, 1.1 } }, { { 9116384485, .1, .2, 1.3 } } },
	exp = { { { 9126073001, .1, 1, 1.15 }, { 9126073026, .1, 1, 1.15 } } },
	zloto = { { { 9113849492, .05, 1.8, 1.1 }, { 9113849011, 0, .7, 1.3 } } },
	poziom = { { { 9116384485, .08, .6, 1 } }, { { 9119447936, .55, 2.2, 1 } }, { { 9126073318, .1, 1.4, .9 } } },
	boli = { { { 9117969687, 0, .35, .95 } } },
	pada = { { { 9113480915, .05, .9, 1 } }, { { 9117969717, .04, .3, .7 } } },
	blokz = { { { 9119072660, 0, .3, 1 }, { 9119072674, 0, .4, 1.05 } }, { { 9126267420, 0, .7, .9 } } },
	blokd = { { { 9126267420, 0, 1.2, 1.1 }, { 9120888980, 0, .8, .95 } }, { { 9119746759, 0, .12, 1.2 } } },
	otworz = { { { 9118835414, .84, 1.5, 1.1 }, { 9118835637, .64, 1.5, 1.1 } } },
	zamknij = { { { 9118835420, .74, 2.2, 1.3 } } },
	wez = { { { 9113241463, .09, .9, 1.1 }, { 9113242188, .28, 1, 1.1 } } },
	zaloz = { { { 9113823418, .3, 1.4, 1.05 } }, { { 9113157481, .24, .3, 1.15 } } },
	bron = { { { 9119742967, 0, 1.3, 1 }, { 9119743392, 0, .6, 1 } } },
	klik = { { { 9119717523, 0, .5, 1.2 } } },
	nie = { { { 9126267420, 0, .5, .7 } } },
	wezel = { { { 9119717523, 0, .4, 1 } }, { { 9126073318, .1, 1.1, 1.2 } } },
	-- łup spada na ziemię: im rzadszy, tym okazalszy dźwięk
	lup1 = { { { 9113241463, .09, .55, .9 }, { 9113242188, .28, .6, .9 } } },
	lup2 = { { { 9119746592, .06, .13, 1.5 } }, { { 9126073318, .1, .9, 1.3 } } },
	lup3 = { { { 9119746592, .06, .2, 1.2 } }, { { 9126073318, .1, 1.2, 1.05 } }, { { 9116384485, .08, .22, 1.25 } } },
	lup4 = { { { 9116384485, .08, .6, 1.12 } }, { { 9119447936, .55, 1.6, 1.15 } }, { { 9119746592, .06, .28, .95 } } },
	-- zaułek: kasa w sklepie, klapy kartonu, rozkładana mapa
	kasa = { { { 9113728042, 0, .32, 1.05 }, { 9113728049, 0, .85, 1.05 } } },
	karton = { { { 9113720101, 0, .5, 1 }, { 9113721238, 0, .28, 1 } } },
	kartonz = { { { 9113721446, 0, 1.2, .95, .6 }, { 9113721446, 0, 1.2, 1.1, .6 } } },
	mapa = { { { 9125723912, 0, 5, 1 } }, { { 9118835414, .84, 1.4, .75 }, { 9118835637, .64, 1.4, .75 } } },
	kartka = { { { 9118835414, .84, .7, 1.35, .3 }, { 9118835637, .64, .7, 1.35, .3 } } },
	krok = { { { 9118616398, 0, .1, 1.9 }, { 9118598279, 0, .09, 1.8 } } },
	-- otwieranie kartonu: grzebanie, szuranie, śmieci uderzające o ziemię i werbel, którego uderzenie wypada dokładnie wtedy, gdy kotek wyskakuje
	grzeb = { { { 9120189795, .35, .75, 1, 2.1 }, { 9120189168, 1.1, .9, 1, 2.1 }, { 9120189802, .1, .9, 1, 2.1 }, { 9120189623, .4, .7, 1, 2.1 } } },
	szur = { { { 9113579415, 0, .5, 1.1, .25 }, { 9113578018, .08, .7, 1.1, .25 }, { 9113578876, .18, .7, 1, .3 }, { 9113579530, 0, .7, 1.1, .25 } } },
	papier = { { { 9125723912, 0, 6, 1.1 }, { 9125723704, 0, 6, 1.1 } } },
	osc = { { { 9119717523, 0, .35, 1.7 } } },
	puszka = { { { 9113860586, 0, .2, 1.25, .6 }, { 9113860767, 0, .2, 1.25, .5 }, { 9113860365, 0, .2, 1.3, .5 } } },
	szmata = { { { 9113241463, .09, .5, .75 } } },
	werbel = { { { 9116512299, 2.35, .5, 1 } } },
	-- co wypadło: gwizdek, dzwonki, „ta-dah” i orkiestra (dwa ostatnie to APM, licencjonowana biblioteka Robloxa); cisza = na ile sekund ścicha muzyka
	traf1 = { { { 9120686083, 0, .3, 1 } } },
	traf2 = { { { 9116395085, 0, 1.4, 1 } }, { { 9119447936, .55, 2.2, 1.1 } }, { { 9126073318, .1, 1.1, 1.15 } } },
	traf3 = { cisza = 3, { { 1845399641, .17, .6, 1 } }, { { 9113966034, 1.78, .32, 1, 1.6 } }, { { 9113343212, .08, .4, 1, .45 } } },
	traf4 = { cisza = 6, { { 94590027038118, .07, .5, 1 } }, { { 9113966034, 1.78, .45, .95, 2.2 } }, { { 9113343212, .08, .55, .9, .45 } }, { { 9119447936, .55, 2.2, 1 } } },
	wiwat = { { { 9112766176, 2.4, .5, 1.1, 2.6 } } },
	wiersz = { { { 9116394876, 0, 2.1, 1, .4 } }, { { 9119717523, 0, .25, 1.4 } } },
	-- czym brzmi sama rzecz: ostrze, cięciwa, magia, żelazo, skóra, deska, biżuteria
	rzmiecz = { { { 9119747736, .28, .3, 1, 1.3 }, { 9119747485, .18, .32, 1, 1.3 } } },
	rzluk = { { { 9113166206, .84, 1.5, .95 }, { 9113166218, .84, 1.6, .95 } } },
	rzrozdzka = { { { 9116395085, 0, 1.5, 1.25 } }, { { 9125648149, .06, .5, 1.4 } } },
	rzmetal = { { { 9113157480, .95, .32, 1, .6 }, { 9113157349, 2.05, .26, 1, .5 }, { 9113157488, 2.45, .3, 1, .55 } } },
	rzskora = { { { 9116255185, 1.46, 1, 1, .4 }, { 9116255168, .48, 1.8, 1, .4 } } },
	rzdeska = { { { 9126267420, 0, 1.2, 1.1 }, { 9120888980, 0, .8, .95 } } },
	rzbizu = { { { 9113849307, .26, 1, 1.15, .5 }, { 9113849306, .78, 1, 1.15, .7 } } },
}
local grupa = Instance.new("SoundGroup")
grupa.Name = "Efekty" grupa.Volume = .85 grupa.Parent = SoundService
D.grupa = grupa
local WZ, ost, ile = {}, {}, 0
do
	local l = {}
	for _, w in L do for _, v in ipairs(w) do for _, d in v do
		if not WZ[d[1]] then
			local s = Instance.new("Sound")
			s.SoundId = "rbxassetid://" .. d[1] s.SoundGroup = grupa s.Name = tostring(d[1]) s.Parent = grupa
			WZ[d[1]] = s
			l[#l + 1] = s
		end
	end end end
	task.spawn(function() Content:PreloadAsync(l) end)
end
-- ---------- długie nagrania: zmieniają głośność w trakcie ----------
-- ognisko i gotowanie w kółko; zwrócona funkcja ustawia głośność 0..1
local PET = { ognisko = { 9112780462, 1.3 }, bulgot = { 9120500646, 1.1 } }
local function dlugi(id) local s = Instance.new("Sound") s.SoundId = "rbxassetid://" .. id s.SoundGroup = grupa s.Volume = 0 s.Parent = grupa return s end
function D.petla(n)
	local s, v = dlugi(PET[n][1]), 0
	s.Looped = true
	return function(cel, dt)
		v += (cel - v) * math.min(1, dt * 5)
		if v < .004 and cel == 0 then if s.IsPlaying then s:Pause() end return end
		if not s.IsPlaying then s:Resume() if not s.IsPlaying then s:Play() end end
		s.Volume = v * PET[n][2]
	end
end
-- przejeżdżające auta: { id, w której sekundzie jest najgłośniej, głośność }
local PRZ = { { 9120239350, 3.9, 2.4 }, { 9120240741, 3.9, .8 } }
local WAN = { { 9120240443, 3.9, 1.8 } }
-- za = za ile sekund auto minie zaułek; funkcja ustawia głośność według odległości, a kon = auto odjechało
function D.przejazd(furgon, za)
	local l = furgon and WAN or PRZ
	local q = l[g:NextInteger(1, #l)]
	local s, t0, v, kon = dlugi(q[1]), os.clock(), 0, false
	return function(cel, k)
		if kon then return end
		if k then kon = true if s.IsPlaying then Tween:Create(s, TweenInfo.new(.7), { Volume = 0 }):Play() end task.delay(.8, function() s:Destroy() end) return end
		local t = os.clock() - t0
		if not s.IsPlaying and s.IsLoaded and not s:GetAttribute("Gra") then
			local od = q[2] - (za - t)
			if od >= 0 and od < s.TimeLength - 1 then s:SetAttribute("Gra", true) s.TimePosition = od s:Play() s.TimePosition = od end
		end
		v += (cel - v) * .12
		s.Volume = v * q[3]
	end
end
-- ---------- muzyka ----------
-- nocny jazz do zaułka (APM, licencjonowana biblioteka Robloxa): utwory grają na zmianę, { id, głośność }
local UTWORY = { { 1836688187, .14 }, { 9045468115, .22 } }
local cicho = 0 -- do kiedy muzyka ma grać ciszej (os.clock), bo leci fanfara
local muz = Instance.new("SoundGroup")
muz.Name = "Muzyka" muz.Volume = 1 muz.Parent = SoundService
-- zwrócona funkcja: cel 0..1 = jak głośno ma teraz grać
function D.muzyka()
	local l, nr, v, start = {}, 1, 0, false
	for i, u in UTWORY do
		local s = Instance.new("Sound")
		s.SoundId = "rbxassetid://" .. u[1] s.SoundGroup = muz s.Volume = 0 s.Name = "utwor" .. i s.Parent = muz
		s.Ended:Connect(function() if nr == i then nr = i % #UTWORY + 1 start = false end end)
		l[i] = s
	end
	return function(cel, dt)
		if cel > .2 and os.clock() < cicho then cel *= .2 end
		v += math.clamp(cel - v, -dt / .6, dt / 2.5) -- cichnie szybciej, niż wchodzi
		local s = l[nr]
		if v <= 0 then if s.IsPlaying then s:Pause() end return end
		if not s.IsPlaying and s.IsLoaded then if start then s:Resume() else start = true s.TimePosition = 0 s:Play() end end
		s.Volume = v * UTWORY[nr][2]
	end
end
-- glosnosc i wysokosc to mnożniki; odstep chroni przed zlepianiem się wielu takich samych dźwięków; oddaje funkcję, która ten dźwięk wycisza
function D.graj(n, glosnosc, wysokosc, odstep)
	local w = L[n]
	local t = os.clock()
	if not w or (ost[n] and t - ost[n] < (odstep or .035)) or ile > 26 then return end
	ost[n] = t
	if w.cisza then cicho = t + w.cisza end
	local gra = {}
	for _, v in ipairs(w) do
		local d = v[g:NextInteger(1, #v)]
		local wz = WZ[d[1]]
		if wz.IsLoaded then
			local s = wz:Clone()
			s.Volume = d[3] * (glosnosc or 1) s.PlaybackSpeed = d[4] * (wysokosc or 1) * g:NextNumber(.95, 1.05)
			s.Parent = grupa
			s.TimePosition = d[2]
			s:Play()
			table.insert(gra, s)
			ile += 1
			local dl = (wz.TimeLength - d[2]) / s.PlaybackSpeed + .1
			if d[5] and d[5] < dl then
				dl = d[5] + .25
				task.delay(d[5], function() Tween:Create(s, TweenInfo.new(.2), { Volume = 0 }):Play() end)
			end
			task.delay(dl, function() ile -= 1 s:Destroy() end)
		end
	end
	return function()
		if w.cisza then cicho = 0 end
		for _, s in gra do if s.Parent then Tween:Create(s, TweenInfo.new(.18), { Volume = 0 }):Play() end end
	end
end
return D
