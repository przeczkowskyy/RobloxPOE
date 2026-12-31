--!native
--!optimize 2
-- Zbrojownia: klockowe modele broni, tarcz, kołczanów i rzeczy w drugą łapę do różdżek. Dokłada je do modeli z Rzeczy.luau.
-- Jednostka = 0,1 klocka, przód patrzy na -y, broń stoi w górę (+z), a uchwyt jest w zerze. zk(d) = barwy krawędzi, gdy broń jest wersją z żywiołem.
local PAL = require(script.Parent.Paleta)
local PAP, INK, YE, RE, BR, ST, STJ, SKJ, LAT, PIEN = PAL.papier, PAL.tusz, PAL.zloto, PAL.czer, PAL.skora, PAL.stal, PAL.stalj, PAL.piasek, PAL.latarnia, PAL.pien
return function(MO, zk)
	-- ---------- jednoręczne ----------
	-- maczeta: szeroka głownia, coraz szersza ku końcowi, tnie jedną stroną
	function MO.maczeta(w, d)
		local z = zk(d)
		w:m(0, 0, -2.6, 1.5, 1.5, 5.4, BR) w:m(-.5, 0, -4, 2.6, 1.6, 1.6, BR) for i = 0, 1 do w:m(0, 0, -1.6 + i * 2, 1.9, 1.9, .8, SKJ) end
		w:m(0, 0, 2.6, 2.8, 2, 1.2, LAT)
		for i, q in { { .2, 3.8, 3.2, 4.6 }, { .8, 8.2, 4.4, 4.4 }, { 1.2, 12.4, 5.4, 3.8 } } do
			w:m(q[1], 0, q[2], q[3], 1.1, q[4], STJ) w:m(q[1] + q[3] / 2 - .3, 0, q[2], 1.1, 1.3, q[4], z.k or PAP) if i < 3 then w:m(q[1] - q[3] / 2 + .3, 0, q[2], .8, 1.3, q[4], ST) end
		end
		w:m(1.9, 0, 16.2, 3.4, 1.1, 1.4, z.j or STJ) w:m(2.9, 0, 17.4, 1.4, 1.1, 1.1, z.j or PAP)
	end
	-- szabla: mocno wygięta, z kabłąkiem chroniącym łapę
	function MO.szabla(w, d)
		local z = zk(d)
		w:m(0, 0, -2.6, 1.3, 1.3, 5, PAL.czerc) w:m(0, 0, -3.6, 2, 2, 1.3, YE) w:m(0, 0, 2.2, 5.4, 2.8, 1.1, YE) w:m(-2.5, 0, -2.8, .9, 1.3, 5.2, YE) w:m(-1.3, 0, -3.5, 3, 1.3, .9, YE)
		local o = w:at(-.04, 0, .32)
		for i = 0, 4 do
			o:m(0, 0, 0, 3 - i * .15, 1.1, 3.8, STJ) o:m(-1.2, 0, 0, 1, 1.4, 3.8, z.k or PAP) if i < 4 then o:m(1.1, 0, 0, .7, 1.4, 3.8, ST) end
			o = o:at(0, 0, .34, 0, 1, 0, 8)
		end
		o:m(.1, 0, 0, 1.8, 1.1, 1.6, z.j or PAP) o:m(.4, 0, 1.6, 1, 1.1, 1.2, z.j or PAP)
	end
	-- gladius: krótkie, szerokie ostrze w kształcie liścia, drewniany jelec i kula na końcu
	function MO.gladius(w, d)
		local z = zk(d)
		w:m(0, 0, -2.4, 1.5, 1.5, 4.8, PAL.krem) w:m(0, 0, -4.6, 3.2, 3.2, 2.6, BR) w:m(0, 0, 2, 5.4, 3.2, 1.5, BR) w:m(0, 0, 3.4, 4.6, 2.4, .7, YE)
		for _, q in { { 4, 5.2, 3 }, { 7, 4.2, 3.4 }, { 10.4, 5, 3.2 }, { 13.6, 3.6, 1.8 } } do w:m(0, 0, q[1], q[2], 1.3, q[3], ST) for s = -1, 1, 2 do w:m(s * (q[2] / 2 - .3), 0, q[1], .9, 1.5, q[3], z.k or PAP) end end
		w:m(0, 0, 4, 1, 1.9, 10.6, STJ) w:m(0, 0, 15.4, 2.2, 1.3, 1.4, z.j or STJ) w:m(0, 0, 16.8, 1.1, 1.3, 1.3, z.j or PAP)
	end

	-- ---------- dwuręczne ----------
	-- młot bojowy: zwykły, stalowy, na długim trzonku
	function MO.mlotw(w, d)
		local z = zk(d)
		w:m(0, 0, -5.6, 1.6, 1.6, 21, BR) w:m(0, 0, -6.8, 2.2, 2.2, 1.6, ST) for i = 0, 3 do w:m(0, 0, -4 + i * 1.9, 2, 2, 1, PAL.czerc) end
		w:m(0, 0, 12.8, 2.6, 2.6, 1.6, LAT)
		w:m(0, 0, 14.4, 10.4, 5.6, 5.8, ST) w:m(0, 0, 14, 2.8, 6.4, 6.6, LAT) for q = -1, 1, 2 do w:m(q * 5.4, 0, 13.7, 1.9, 6.8, 7.2, z.k or STJ) w:m(0, q * 3.3, 16.4, 1.4, .5, 1.6, YE) end
		w:m(0, 0, 20.6, 1.7, 1.7, 1.3, ST) w:m(0, 0, 21.9, .9, .9, 1.1, z.j or STJ)
	end
	-- claymore: najszersze ostrze w grze
	function MO.claymore(w, d)
		local z = zk(d)
		w:m(0, 0, -6.6, 1.7, 1.7, 10, BR) for i = 0, 3 do w:m(0, 0, -5.4 + i * 2.2, 2.1, 2.1, .9, SKJ) end w:m(0, 0, -8.4, 3, 3, 2, ST)
		w:m(0, 0, 3.4, 12.4, 2.4, 1.8, ST) w:m(0, 0, 2.8, 3.4, 3, 3, LAT) for q = -1, 1, 2 do w:m(q * 6.2, 0, 2.6, 2.3, 2.7, 3.4, YE) end
		w:m(0, 0, 5.4, 6, 1.5, 1.8, ST)
		w:m(0, 0, 7.2, 8.4, 1.3, 16.4, STJ) w:m(0, 0, 7.2, 2.6, 1.9, 13, ST) for q = -1, 1, 2 do w:m(q * 4, 0, 7.2, 1.2, 1.6, 16.4, z.k or PAP) end
		w:m(0, 0, 23.6, 6.6, 1.3, 1.9, z.k or STJ) w:m(0, 0, 25.5, 4, 1.3, 1.6, z.j or STJ) w:m(0, 0, 27.1, 1.8, 1.3, 1.5, z.j or PAP)
	end
	-- topór: jedno wielkie, wygięte ostrze, z tyłu kolec
	function MO.topor(w, d)
		local z = zk(d)
		w:m(0, 0, -6, 1.6, 1.6, 28.6, BR) w:m(0, 0, -7.2, 2.2, 2.2, 1.6, ST) for i = 0, 3 do w:m(0, 0, -4.4 + i * 2, 2, 2, 1, SKJ) end
		w:m(0, 0, 14.2, 2.8, 2.6, 7.4, LAT) w:m(0, 0, 22.4, 2.2, 2.2, 1.2, ST)
		w:m(2.8, 0, 15.6, 3.4, 1.4, 4.8, ST) w:m(5, 0, 13.6, 2.6, 1.3, 8.8, STJ) w:m(6.8, 0, 11.6, 1.6, 1.5, 12.8, z.k or PAP) w:m(5.9, 0, 11.8, 1.4, 1.3, 1.9, z.j or STJ) w:m(5.9, 0, 22.2, 1.4, 1.3, 1.9, z.j or STJ)
		w:m(-2.6, 0, 16.4, 3, 1.5, 3.2, ST) w:m(-4.6, 0, 17.1, 1.8, 1.3, 1.8, STJ)
	end

	-- ---------- kusza i ręczna armatka: leżą wzdłuż -y, kotek trzyma je w obu łapach ----------
	-- n = 0 rozładowana, 1 = cięciwa napięta i bełt w rowku
	function MO.kusza(w, d, n)
		n = n or 1
		local z = zk(d)
		w:m(0, 0, -1, 2.2, 17, 2, BR) w:m(0, 7, -3, 2.4, 4.4, 4, PIEN) w:m(0, -1, .9, 1.2, 14, .5, LAT) w:m(0, 2.6, -2.8, .8, 1.8, 1.9, ST) w:m(0, -9.4, -1.3, 3.8, 1, 2.6, ST) w:m(0, -6.6, -1.5, 3.2, 2.6, 3, LAT)
		for q = -1, 1, 2 do
			local r = w:at(0, -.66, 0, q * (13 + 9 * n)) r:m(q * 2.9, 0, -.8, 5.2, 1.8, 1.7, ST)
			local t = r:at(q * .52, 0, 0, q * (9 + 12 * n)) t:m(q * 1.9, 0, -.7, 4.2, 1.5, 1.5, STJ) t:m(q * 4, 0, -.9, 1.2, 1.9, 1.9, z.k or YE)
			local e = w.cf:PointToObjectSpace((t.cf * CFrame.new(q * .4 * t.k, 0, 0)).Position) / w.k
			local a = Vector3.new(0, -.3 + .62 * n, .12)
			local v = e - a
			w:at(a.X, a.Y, a.Z, math.deg(math.atan2(-v.X, v.Y))):m(0, v.Magnitude * 5, -.2, .55, v.Magnitude * 10, .55, PAP)
		end
		if n > .4 then w:m(0, -2.6, 1.4, .9, 11, .9, SKJ) w:m(0, 2, 1.3, 2.6, 2, .8, RE) w:m(0, -8.6, 1.2, 2.4, 1.7, 1.3, z.k or STJ) w:m(0, -10, 1.3, 1.2, 1.5, 1, z.j or PAP) end
	end
	-- armatka jak z okrętu: gruba żelazna lufa ze złotymi obręczami na małej lawecie z kółkami; lont pali się, gdy jest nabita
	function MO.dzialko(w, d, n)
		n = n or 1
		local z = zk(d)
		w:m(0, 4, -2.7, 5.4, 5, 5.4, LAT) w:m(0, -.8, -2.4, 4.8, 6, 4.8, LAT) w:m(0, -5.6, -2, 4, 4.6, 4, LAT)
		w:m(0, -8.6, -2.6, 5.2, 2, 5.2, z.k or ST) w:m(0, -9.7, -1.5, 3, .4, 3, INK)
		for _, y in { 1.6, -3.4 } do w:m(0, y, -2.9, 5.8, 1.1, 5.8, YE) end
		w:m(0, 7, -1, 2, 1.6, 2, YE)
		w:m(0, 4.2, 2.6, .9, .9, 1.6, SKJ) if n > .5 then w:m(0, 4.2, 4.1, 1.5, 1.5, 1.3, z.k or PAL.ogien) w:m(0, 4.2, 5.2, .9, .9, 1, z.j or PAL.ogienj) end
		w:m(0, .8, -4.4, 5.8, 9.4, 1.9, BR) for q = -1, 1, 2 do for _, y in { -2.6, 4.2 } do w:m(q * 3.3, y, -5.2, 1.2, 2.8, 2.8, PIEN) w:m(q * 4, y, -4.3, .4, 1.1, 1.1, YE) end end
	end
	-- to, co z nich leci
	function MO.belt(w, gr)
		w:m(0, 1, -.5, 1, 12, 1, SKJ) w:m(0, -5.6, -.7, 3, 1.8, 1.4, gr or STJ) w:m(0, -7.2, -.6, 1.6, 1.8, 1.2, gr or PAP) for q = 0, 1 do w:m(0, 4.4 + q * 2, -.5, 3, 1.4, 1, RE) w:m(0, 4.4 + q * 2, -1.5, 1, 1.4, 3, RE) end
	end
	function MO.kulad(w, gr)
		w:m(0, 0, -2, 5, 5, 4, LAT) w:m(0, 0, -2.7, 3.4, 3.4, 5.4, LAT) w:m(0, 0, -1.4, 5.8, 3.4, 2.8, LAT) w:m(0, 0, -1.4, 3.4, 5.8, 2.8, LAT) w:m(-1, -1, 2.2, 1.6, 1.6, .8, PAL.szaryj)
		if gr then w:m(0, 3.6, -1.6, 3.4, 3, 3.2, gr) w:m(0, 5.6, -.9, 1.8, 2.4, 1.8, PAP) end
	end

	-- ---------- kostury i różdżka z łapką ----------
	-- d.kst = głowica: drewno, klejnot, blysk, ogien, zimno
	local KIJ = { drewno = { BR, SKJ }, klejnot = { PAL.fioletc, YE }, blysk = { LAT, YE }, ogien = { PAL.czerc, YE }, zimno = { PAL.niebj, PAP } }
	function MO.kostur(w, d)
		local z, k = zk(d), d and d.kst or "drewno"
		local kij, ok = KIJ[k][1], KIJ[k][2]
		w:m(0, 0, -10, 1.6, 1.6, 21, kij) w:m(0, 0, -10.8, 2.1, 2.1, 1.4, ok) for i = 0, 2 do w:m(0, 0, -1.8 + i * 1.7, 2, 2, .8, ok) end
		if k == "drewno" then
			-- krzywy kij z zawiniętym końcem, listkiem i iskrą w środku
			w:m(.3, 0, -6.4, 2.2, 2, 1.4, BR) w:m(-.4, 0, 6.4, 2.3, 2, 1.3, BR)
			w:m(-.8, 0, 10.6, 1.9, 1.7, 5, BR) w:m(.6, 0, 15, 4, 1.7, 1.7, BR) w:m(3, 0, 12, 1.7, 1.7, 4.2, BR) w:m(2.2, 0, 10.8, 2.4, 1.6, 1.4, BR)
			w:m(1, 0, 12.3, 2, 1.9, 2, z.k or PAL.fiolet) w:m(.8, -.3, 13.1, 1, 1.9, 1, z.j or PAL.fioletj)
			w:m(-2.4, 0, 9, 2.4, 1.2, 1.5, PAL.ziel) w:m(-3.4, 0, 9.8, 1.4, 1.1, 1.3, PAL.zielj)
		elseif k == "klejnot" then
			w:m(0, 0, 10.6, 3, 3, 1.2, YE) for q = -1, 1, 2 do local r = w:at(q * .12, 0, 1.12, 0, 1, 0, q * 26) r:m(0, 0, 0, 1.2, 1.5, 5, YE) r:m(q * -.5, 0, 4.6, 1.1, 1.4, 2, YE) end
			local r = w:at(0, 0, 1.24, 45) r:m(0, 0, 0, 2.6, 2.6, 1.4, z.k or PAL.zielc) r:m(0, 0, 1.2, 4, 4, 3, z.k or PAL.ziel) r:m(0, 0, 4.2, 2.8, 2.8, 1.5, z.j or PAL.zielj) r:m(0, 0, 5.6, 1.4, 1.4, 1.1, PAP)
		elseif k == "blysk" then
			-- widełki z miedzi, a między nimi przeskakuje piorun
			for i = 0, 2 do w:m(0, 0, 4.6 + i * 1.9, 2.6, 2.6, .9, YE) end w:m(0, 0, 10.6, 6.4, 2, 1.6, YE) for q = -1, 1, 2 do w:m(q * 2.9, 0, 11.6, 1.4, 1.7, 5.4, LAT) w:m(q * 2.9, 0, 16.6, 2, 2.1, 1.6, YE) end
			w:m(-.8, 0, 12.2, 1.6, 1.5, 2.6, PAL.blysk) w:m(.1, 0, 14.2, 3, 1.5, 1.4, PAL.blyskj) w:m(.8, 0, 15.4, 1.6, 1.5, 3, PAL.blysk) w:m(.3, 0, 18.2, 1, 1.3, 1.4, PAL.blyskj)
		elseif k == "ogien" then
			w:m(0, 0, 10.4, 3, 3, 1.4, LAT) w:m(0, 0, 11.6, 5.4, 5, 1.7, LAT) w:m(0, 0, 12.9, 5.9, 5.4, .8, YE)
			w:m(0, 0, 13.2, 4.2, 3.8, 2.4, PAL.ogien) w:m(-.4, -.6, 13.4, 2.4, 3.2, 3.2, PAL.ogienj) w:m(.6, 0, 15.4, 2.7, 2.5, 2.3, PAL.ogien) w:m(-1.2, 0, 15.4, 1.4, 1.8, 1.7, PAL.ogien) w:m(.3, 0, 17.5, 1.5, 1.5, 2, PAL.ogienj)
		else
			-- pęk kryształów lodu
			w:m(0, 0, 10.4, 3, 2.8, 1.3, STJ)
			for i, q in { { -30, 5 }, { 30, 5.6 } } do local r = w:at((i * 2 - 3) * .08, 0, 1.12, 0, 1, 0, q[1]) r:m(0, 0, 0, 2, 1.9, q[2], PAL.zimno) r:m(0, 0, q[2], 1.1, 1.1, 1.5, PAL.zimnoj) end
			w:m(0, 0, 11.4, 2.8, 2.6, 6, PAL.zimnoj) w:m(-.9, 0, 11.4, 1, 2.8, 5.2, PAL.zimno) w:m(0, 0, 17.4, 1.6, 1.6, 1.9, PAP) w:m(0, -1.7, 11.2, 1.6, 1.4, 3, PAL.zimno)
		end
	end
	-- różdżka z kocią łapką: poduszki z przodu, jeden wysunięty pazur
	function MO.lapka(w, d)
		local z = zk(d)
		w:m(0, 0, -4, 1.4, 1.4, 12, PIEN) w:m(0, 0, -4.8, 2, 2, 1.4, YE) for i = 0, 1 do w:m(0, 0, .4 + i * 1.7, 1.8, 1.8, .8, RE) end w:m(0, 0, 7.4, 3, 3, 1.1, YE)
		w:m(0, 0, 8.4, 5.4, 3.6, 3.6, PAL.krem) for q = -1, 1, 2 do w:m(0, q * 1.9, 8.8, 2.8, .5, 2.2, PAL.roz) end
		for i = -1, 1 do local x, z0 = i * 2.2, 12 - math.abs(i) * .9 w:m(x, 0, z0, 1.7, 3.2, 2.6, PAL.krem) for q = -1, 1, 2 do w:m(x, q * 1.7, z0 + .5, 1.2, .5, 1.4, PAL.roz) end end
		for q = -1, 1, 2 do w:m(q * 1.1, 0, 12, .5, 3, 1.8, PAL.piasekc) end
		w:m(0, -.3, 14.6, 1.4, 1.6, 2.2, z.k or STJ) w:m(0, -.8, 16.8, .9, 1.2, 1.6, z.j or PAP)
	end

	-- ---------- tarcze ----------
	-- puklerz: mały i okrągły; kolczasta jest większa, a z brzegu i ze środka sterczą kolce
	local function kolo(w, r, y, g, c) w:m(0, y, -r, r * 1.1, g, r * 2, c) w:m(0, y, -r * .82, r * 1.64, g, r * 1.64, c) w:m(0, y, -r * .54, r * 2, g, r * 1.08, c) end
	function MO.puklerz(w)
		kolo(w, 5.6, .3, 1.3, ST) kolo(w, 4.5, -.1, 1.7, BR) for q = -1, 1, 2 do w:m(q * 1.6, -1, -4, .4, .3, 8, PIEN) end
		w:m(0, -1.4, -1.9, 3.8, 1.6, 3.8, ST) w:m(0, -2.4, -1.1, 2.2, 1, 2.2, STJ)
	end
	function MO.kolczasta(w)
		kolo(w, 7, .3, 1.4, LAT) kolo(w, 5.6, -.2, 1.9, PAL.czerc) w:m(0, -1.3, -5.2, 1.4, .6, 10.4, LAT) w:m(0, -1.3, -.7, 10.4, .6, 1.4, LAT)
		for i = 0, 7 do local r = w:at(0, 0, 0, 0, 1, 0, i * 45) r:m(0, 0, 6.6, 1.9, 1.7, 1.6, ST) r:m(0, 0, 8.2, 1, 1, 1.4, STJ) end
		w:m(0, -1.8, -1.6, 3.2, 1.6, 3.2, ST) w:m(0, -3.2, -.9, 1.8, 1.8, 1.8, STJ) w:m(0, -4.6, -.45, .9, 1.2, .9, PAP)
	end
	-- lustrzana: owalne zwierciadło w złotej ramie
	function MO.lustro(w)
		for i, q in { { 0, YE, .3, 1.5 }, { 1.3, PAL.zimnoj, -.1, 1.7 } } do local r = q[1] w:m(0, q[3], -8.4 + r, 6.4 - r, q[4], 17.6 - 2 * r, q[2]) w:m(0, q[3], -6.6 + r, 9.8 - 2 * r, q[4], 14 - 2 * r, q[2]) w:m(0, q[3], -3.8 + r, 11.8 - 2 * r, q[4], 8.4 - 2 * r, q[2]) end
		for i = 0, 4 do w:m(-3 + i * 1.3, -1.05, -3.4 + i * 1.7, 1.5, .3, 1.8, PAP) end for i = 0, 2 do w:m(.4 + i * 1.2, -1.05, -4.6 + i * 1.6, 1, .3, 1.6, PAP) end
		w:m(0, -.4, 8.6, 3, 1.8, 2, YE) w:m(0, -1.2, 9, 1.6, .8, 1.2, PAL.nieb) w:m(0, -.4, -9.6, 2.4, 1.6, 1.6, YE)
	end
	-- wieża: zakrywa kotka od nosa po łapy
	function MO.wielka(w)
		w:m(0, 0, -8.4, 14, 1.8, 21, ST) w:m(0, 0, 12.4, 10, 1.8, 1.8, ST) w:m(0, -.3, -8.8, 14.8, 2.2, 1.8, LAT) w:m(0, -.3, 11.6, 14.8, 2.2, 1.7, LAT) w:m(0, -.3, 13.2, 10.8, 2.2, 1.7, LAT)
		for q = -1, 1, 2 do w:m(q * 6.7, -.3, -8.4, 1.8, 2.2, 21, LAT) for i = 0, 3 do w:m(q * 6.7, -1.5, -6.2 + i * 5.2, 1, .5, 1, YE) end end
		w:m(0, -.5, 1.6 - 7, 11.6, 1.8, 1.2, LAT)
		-- kocia łapa ze złota
		w:m(0, -1.2, -.2, 5.4, 1.2, 4, YE) for i, q in { { -3.4, 3 }, { -1.2, 5 }, { 1.2, 5 }, { 3.4, 3 } } do w:m(q[1], -1.2, q[2], 1.7, 1.2, 2.2, YE) end
	end

	-- ---------- kołczany: wiszą na plecach, zero to górny brzeg ----------
	-- d.a = tuba, d.b = okucia, d.p = lotki, d.kt = ozdoba
	function MO.kolczan(w, d)
		local a, b, p = d.a, d.b, d.p
		w:m(0, 0, -11, 4.2, 3.6, 10.6, a) w:m(0, 0, -11.8, 4.8, 4.2, 1.6, b) w:m(0, 0, -1.6, 5, 4.4, 1.7, b) w:m(0, 0, .1, 3.6, 3, .2, INK)
		for i, q in { { -1.3, .7, 4.6 }, { .2, -.7, 5.8 }, { 1.4, .8, 5 } } do
			w:m(q[1], q[2], 0, .8, .8, q[3], SKJ)
			for s = 0, 1 do w:m(q[1], q[2], q[3] - 2 + s * 1.5, 2.2, .8, 1.4, s == 0 and p[2] or p[1]) w:m(q[1], q[2], q[3] - 2 + s * 1.5, .8, 2.2, 1.4, s == 0 and p[2] or p[1]) end
		end
		local k = d.kt
		if k == "skora" then w:m(0, 2, -7.4, 3, .6, 3.4, b) w:m(0, 2.4, -6.2, 1, .6, 1, YE)
		elseif k == "piora" then for q = -1, 1, 2 do for i = 0, 2 do w:at(q * .22, .06, -.2 - i * .22, 0, 1, 0, q * (152 - i * 10)):m(0, 0, 0, 1.6, 1.2, 5 - i * .8, i == 1 and PAL.wodaj or PAP) end end
		elseif k == "osci" then w:m(0, 2, -10, .9, .6, 8, INK) for i = 0, 2 do w:m(0, 2, -9 + i * 2.2, 3.2, .6, .8, INK) end w:m(0, 2.1, -3.4, 2.4, .6, 1.4, INK)
		elseif k == "kolce" then for q = -1, 1, 2 do for i = 0, 2 do w:m(q * 2.6, 0, -9.4 + i * 3, 1.6, 1.2, 1.2, ST) w:m(q * 3.4, 0, -8.6 + i * 3, .8, 1, 1.4, STJ) end end w:m(0, 2.1, -8, 1.2, .8, 5, ST)
		elseif k == "zwiad" then w:m(0, 2.6, -9.4, 3.6, 1.9, 3.8, BR) w:m(0, 2.8, -6.4, 4, 2.2, 1.2, SKJ) w:m(0, 3.9, -7.4, .9, .5, 1.1, YE) for q = -1, 1, 2 do w:at(q * .22, 0, -.3, 0, 1, 0, q * 40):m(0, 0, 0, 1.2, 1, 3.4, PAL.zielj) end
		else for i, q in { PAL.ogien, PAL.zimno, PAL.blysk } do w:m(0, 2, -11.6 + i * 2.7, 2, .7, 1.6, q) for s = -1, 1, 2 do w:m(s * 2.2, 0, -11.6 + i * 2.7, .7, 1.8, 1.4, q) end end end
	end

	-- ---------- w drugą łapę do różdżek; zero to miejsce, w którym trzyma je łapa ----------
	function MO.kula(w)
		w:m(0, 0, -.6, 3.6, 3.6, 1.2, YE) w:m(0, 0, .5, 2, 2, .8, PAL.zlotoc)
		w:m(0, 0, 1.2, 4, 4, 6, PAL.fiolet) w:m(0, 0, 2, 6, 4.2, 4.4, PAL.fiolet) w:m(0, 0, 2, 4.2, 6, 4.4, PAL.fiolet) w:m(0, 0, 2.6, 5.4, 5.4, 3.2, PAL.fiolet)
		w:m(-.8, -2.6, 4.4, 1.8, 1, 1.6, PAP) w:m(1.2, -2.8, 2.6, 1.4, .8, 1.2, PAL.fioletj) w:m(0, 0, 7, 2, 2, .4, PAL.fioletj)
	end
	function MO.ksiazka(w)
		local o = w:at(0, 0, .3, 0, 1, 74)
		o:m(0, 0, -1.4, 7, 8.4, .8, PAL.niebc) o:m(.3, 0, -.6, 6.4, 7.8, 1.6, PAL.krem) o:m(0, 0, 1, 7, 8.4, .8, PAL.niebc) o:m(-3.3, 0, -1.4, 1, 8.4, 3.2, PAL.niebc)
		for q = -1, 1, 2 do o:m(3, q * 3.6, .9, 1.6, 1.6, 1.1, YE) end o:m(.2, 0, 1.7, 1.2, 4, .4, YE) o:m(.2, 0, 1.7, 4, 1.2, .4, YE) o:m(.2, 0, 1.8, 2, 2, .5, PAP)
	end
	function MO.dzwonek(w)
		w:m(0, 0, -1, 1.4, 1.4, 4, BR) w:m(0, 0, 2.6, 2.2, 2.2, 1, YE) w:m(0, 0, 3.4, 3.6, 3.6, 1.6, STJ)
		local o = w:at(0, 0, 0)
		o:m(0, 0, -5, 6.6, 6.6, 1.4, ST) o:m(0, 0, -3.7, 5.4, 5.4, 2.8, STJ) o:m(0, 0, -1.2, 4.2, 4.2, 1.6, STJ) o:m(-1.4, -2.9, -3.4, 1, .5, 2.6, PAP) o:m(0, 0, -6.4, 1.8, 1.8, 1.6, YE)
		w:m(-2, -1.6, .2, 2.4, 1, 1.4, RE) w:m(2, -1.6, .2, 2.4, 1, 1.4, RE) w:m(0, -2, .2, 1.2, 1.2, 1.4, PAL.czerj)
	end
	function MO.czaszka(w)
		w = w:at(0, 0, 0, 58) -- bokiem, żeby było widać pyszczek
		w:m(0, 0, -5, 1.2, 1.2, 6.4, PIEN) w:m(0, 0, .6, 2, 2, .9, RE)
		w:m(0, .4, 1.4, 3, 6, 4.4, PAL.krem) w:m(0, -3.2, 1.8, 2.6, 2.6, 3, PAL.krem) w:m(0, -4.8, 2.9, 2.2, 1.4, 1.5, PAL.krem) w:m(0, -4.4, 1.4, 2, 1.8, .8, PAL.krem)
		for q = -1, 1, 2 do w:m(q * 1.5, -.6, 3.2, .4, 1.8, 1.8, INK) w:m(q * 1.6, -.9, 3.9, .4, .7, .7, PAL.fioletj) w:m(q * 1.4, 3.6, 1.8, .6, 1.2, 3.8, PAL.piasek) end
		for i = 0, 2 do w:m(0, .2 + i * 1.5, 5.6, .8, .8, 1.8 - i * .3, PAL.krem) end
	end
	function MO.lampa(w)
		w:m(0, 0, 1.6, 1.2, 1.2, 1.4, YE) w:m(0, 0, .8, 4, 4, 1, LAT) w:m(0, 0, -.2, 5.4, 5.4, 1.1, LAT) w:m(0, 0, -7, 5.4, 5.4, 1.2, LAT) w:m(0, 0, -7.8, 3.6, 3.6, .9, YE)
		for q = -1, 1, 2 do for s = -1, 1, 2 do w:m(q * 2.3, s * 2.3, -6, .8, .8, 6, YE) end end
		w:m(0, 0, -5.8, 3, 3, 3, PAL.oslona) w:m(0, 0, -5.4, 1.7, 3.2, 1.9, PAL.oslonaj) w:m(.3, 0, -2.9, 1.7, 1.7, 1.5, PAL.oslonaj) w:m(0, 0, -1.6, .9, .9, 1, PAP)
	end
	function MO.klepsydra(w)
		w:m(0, 0, -5.4, 6, 6, 1.2, YE) w:m(0, 0, 4.6, 6, 6, 1.2, YE) for q = -1, 1, 2 do for s = -1, 1, 2 do w:m(q * 2.4, s * 2.4, -4.3, .8, .8, 9, PAL.zlotoc) end end
		w:m(0, 0, -4.2, 3.8, 3.8, 1.8, PAL.piasek) w:m(0, 0, -2.4, 2.4, 2.4, 1.4, PAL.piasek) w:m(0, 0, -1, 1.2, 1.2, 1.8, PAL.oslonaj) w:m(0, 0, .8, 2.6, 2.6, 1.4, PAL.piasek) w:m(0, 0, 2.2, 3.8, 3.8, 1.2, PAL.piasek) w:m(0, 0, 3.4, 3.8, 3.8, 1.2, PAL.oslonaj)
	end
end
