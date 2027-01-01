--!native
--!optimize 2
-- Obraz: składa klatkę gry z planszy, duszków i interfejsu, piksel po pikselu.
local UIS = game:GetService("UserInputService")
local AssetService, Enc = game:GetService("AssetService"), game:GetService("EncodingService")
local PAL = require(script.Parent.Paleta)
local J = require(script.Parent.Jezyk) -- napisy po polsku: tłumaczenie tuż przed rysowaniem
local R = require(script.Parent.Rysik)
local dane = require(script.Parent.dane)
local Sf, Lo, Sl = require(script.Parent.Strefy), require(script.Parent.Losuj), require(script.Parent.Skladak)
local O = {}
O.J = J
local floor, min, max, abs, sin = math.floor, math.min, math.max, math.abs, math.sin
local ru32, wu32, ru8, wu8, copy, btest, band = buffer.readu32, buffer.writeu32, buffer.readu8, buffer.writeu8, buffer.copy, bit32.btest, bit32.band

-- Obrazy krain nie jadą do gracza przy wejściu do gry: serwer (Zapis/Mapy) wyjmuje je z paczki startowej i dosyła krainę, gdy kotek do niej rusza.
-- W makiecie i w próbach poza grą wszystko leży na miejscu.
local dosl = nil -- tu serwer wkłada dosłane krainy
local function czesc(m, n)
	m = Sf.plansza(m) -- sekretne miejsca kilku poziomów mają wspólny obraz
	local c = script.Parent.dane:WaitForChild(m):FindFirstChild(n)
	if c then return c end
	dosl = dosl or O.gui and O.gui.Parent:FindFirstChild("Krainy")
	local f = dosl and dosl:FindFirstChild(m)
	return f and f:FindFirstChild(n)
end
-- O.jest(n): czy cała kraina jest już u gracza; jeśli nie, prosi o nią serwer
local mam, prosba = {}, {}
function O.jest(n)
	n = Lo.jest(n) and Sl.atlas(n) or Sf.plansza(n)
	if mam[n] then return true end
	local q = require(script.Parent.dane:WaitForChild(n))
	for _, k in { "kolor", "wys", "znak", "kolizje", "paleta", "obszary", "rzeczy" } do
		for i = 1, k == "obszary" and (q.obcz or 0) or q.czesci[k] or 0 do
			if not czesc(n, k .. i) then
				local t = os.clock()
				if t - (prosba[n] or -9) > 5 then
					prosba[n] = t
					local f = game:GetService("ReplicatedStorage"):FindFirstChild("Konto")
					if f and f:FindFirstChild("Kraina") then f.Kraina:FireServer(n) end
				end
				return false
			end
		end
	end
	mam[n] = true
	return true
end
function Sl.czesc(f, k) return czesc(f.Name, k) or f:WaitForChild(k) end
-- m = nazwa planszy; bez niej dane interfejsu
local function wczytaj(n, m)
	local t = {}
	local q = m and require(script.Parent.dane:WaitForChild(Sf.plansza(m))) or dane
	for i = 1, n == "obszary" and q.obcz or q.czesci[n] do t[i] = require(m and czesc(m, n .. i) or script.Parent.dane:WaitForChild(n .. i)) end
	return Enc:DecompressBuffer(Enc:Base64Decode(buffer.fromstring(table.concat(t))), Enum.CompressionAlgorithm.Zstd)
end
require(script.Parent.Rzeczy).wczytajIkony(wczytaj("rzeczy"))
local ikony, serce, oslona, pismo, pismo2 = wczytaj("ikony"), wczytaj("serce"), wczytaj("oslona"), wczytaj("pismo"), wczytaj("pismo2")
local flaszki = wczytaj("flaszka")
local INK, PAP = R.INK, R.PAP
local cINK, cFIO = R.hx(PAL.tusz), R.hx(PAL.cien)

-- ---------- plansze ----------
-- Każda wczytuje się raz, przy pierwszym wejściu. To, co jest teraz na ekranie: rozmiar, farby, wysokości, znaczniki, gotowy obraz,
-- kolor w cieniu i kreska cienia dla każdej farby, miejsca na błyski na wodzie.
local MW, MH, kol, wys, znak, mapa, cie, cik, woda
-- W pamięci zostaje tylko plansza, na której jest kotek, i baza jej strefy (zaułek albo obóz); kolizje zostają zawsze, bo koty zajmują na nich swoje miejsca.
local PLA, KOLI = {}, {}
local CIEMNO = R.u32(R.hx(PAL.mrok)) -- nieodkryte
-- mgła: na planszach podzielonych na kratki widać tylko te, do których kotek doszedł (O.mgla[nazwa] = { kol, wier, bok, odk = odkryte kratki })
O.mgla = {}
local STOP = 6 -- ile jest kroków jasności
-- krainy leśne nie mają gotowej planszy: składa ją Skladak.luau, przy każdej wyprawie inną
local ZLO = {} -- [kraina] = ostatnio złożona plansza
O.ziarno = {} -- [kraina] = z jakiego ziarna jest jej układ
-- zwolniona plansza zostaje pusta: gdyby jakaś kraina jeszcze ją pamiętała, trzymałaby ponad 100 MB
local function zwolnij(n) if PLA[n] then table.clear(PLA[n]) PLA[n] = nil end end
function O.odswiez(n) zwolnij(n) KOLI[n] = nil end -- stała plansza wraca do stanu z pliku (nowa wyprawa na pustynię)
-- ta = to ta sama mapa ułożona jeszcze raz, więc zostają też kolizje, które zmieniły się w czasie gry
function O.wstaw(n, w, ziarno, ta) for _, q in ZLO do q.kol, q.wys, q.znak = nil, nil, nil end table.clear(ZLO) zwolnij(n) ZLO[n], O.ziarno[n], KOLI[n] = w, ziarno, ta and KOLI[n] or w.kolizje end
function O.zlozona(n) return ZLO[n] end -- { u = układ, arena = sala bossa w klockach, gdzie = [rzecz] = lista miejsc }
-- Stałe plansze mają dookoła ścian pas ciemnej ziemi. Otoczenie krainy podchodzi teraz pod same ściany, więc z odcinków pomieszczeń wypada ziemia spoza kratek układu.
-- Obóz nie ma układu w kratkach (mg.u): tam wypada ziemia, na którą kotek nie wejdzie, z zapasem dookoła drzew. ko = kolizje, 340 na 340 po pół klocka od -85
local function bezPasa(o, wy, mg, w, h, ko, zn)
	local KX, KY, KZ, bok, u = R.KX, R.KY, R.KZ, mg.bok, mg.u
	local kol, wier = mg.kol, mg.wier
	local jest = {}
	if u then for j = 0, wier - 1 do for i = 0, kol - 1 do local z = u[j + 1]:byte(i + 1) jest[j * 1000 + i] = z ~= nil and z ~= 32 end end end
	local wol = {}
	if not u then
		local Z = 2 -- zapas: tyle pól po pół klocka
		for j = 0, 339 do for i = 0, 339 do if ru8(ko, j * 340 + i) == 0 then for b = max(0, j - Z), min(339, j + Z) do for a = max(0, i - Z), min(339, i + Z) do wol[b * 340 + a] = true end end end end end
	end
	local M = .3 -- tyle klocka zostaje przy ścianie na jej kreskę
	local sx, sy = kol * bok / 2, wier * bok / 2
	local l, n = {}, 0
	local od, ile = {}, {}
	for k, od0 in o.od do
		od[k] = n // 3
		for q = od0, od0 + o.ile[k] - 1 do
			local y, x0, x1 = buffer.readu16(o.b, q * 6), buffer.readu16(o.b, q * 6 + 2), buffer.readu16(o.b, q * 6 + 4)
			local r, p = y * w, nil
			for x = x0, x1 - 1 do
				local t = ru8(wy, r + x)
				local tak = t > 17 or ru8(zn, r + x) == 5 -- woda zostaje
				if not tak then
					local a, b = (x - w / 2) / KX, -(y + (t / 15.5 - 1) * KZ - h / 2) / KY
					local gx, gy = (a - b) / 2 + sx, sy - (a + b) / 2
					if not u then tak = wol[floor(((a + b) / 2 + 85) * 2) * 340 + floor(((a - b) / 2 + 85) * 2)] or false else
					tak = jest[floor(gy / bok) * 1000 + floor(gx / bok)] or jest[floor((gy - M) / bok) * 1000 + floor((gx + M) / bok)] or jest[floor((gy + M) / bok) * 1000 + floor((gx - M) / bok)] or false end
				end
				if tak then p = p or x elseif p then l[n + 1], l[n + 2], l[n + 3] = y, p, x n += 3 p = nil end
			end
			if p then l[n + 1], l[n + 2], l[n + 3] = y, p, x1 n += 3 end
		end
		ile[k] = n // 3 - od[k]
	end
	local b = buffer.create(max(6, n * 2))
	for i = 1, n do buffer.writeu16(b, (i - 1) * 2, l[i]) end
	return { b = b, od = od, ile = ile }
end
local function plansza(n)
	local p = PLA[n]
	if p then return p end
	for q in PLA do if q ~= Sf.baza(n) and q ~= Sf.rodzic(n) then zwolnij(q) end end -- z sekretnego miejsca wraca się zaraz do jego krainy
	if Lo.jest(n) and not ZLO[n] then local z = Sl.zacznij(n, O.ziarno[n] or 1) Sl.rob(z) O.wstaw(n, z.w, O.ziarno[n] or 1, true) end
	local zl = ZLO[n]
	local d = not zl and require(script.Parent.dane:WaitForChild(Sf.plansza(n))) or { W = zl.w, H = zl.h }
	local w, h, pal = d.W, d.H, zl and zl.pal or wczytaj("paleta", n)
	local k, zn, ma, ci, ck, wo = zl and zl.kol or wczytaj("kolor", n), zl and zl.znak or wczytaj("znak", n), buffer.create(w * h * 4), buffer.create(1024), buffer.create(1024), {}
	local lut = buffer.create(1024)
	for i = 0, 255 do
		local c = { ru8(pal, i * 3), ru8(pal, i * 3 + 1), ru8(pal, i * 3 + 2) }
		local s = R.mix(R.mul(c, .9), cFIO, .12)
		wu32(lut, i * 4, R.u32(c)) wu32(ci, i * 4, R.u32(s)) wu32(ck, i * 4, R.u32(R.mix(s, cINK, .66)))
	end
	local mokre = 0
	local mg = O.mgla[n]
	if mg then
		-- wszystko ciemne; pomieszczenia zapalają się w całości (O.zapal)
		for i = 0, w - 1 do wu32(ma, i * 4, CIEMNO) end
		for r = 1, h - 1 do copy(ma, r * w * 4, ma, 0, w * 4) end
		KOLI[n] = KOLI[n] or wczytaj("kolizje", n)
		if O.tlo then O.tlo(n, ma, w, h, Sf.wNorze(n), KOLI[n]) end -- teren za ścianami zamiast pustki (Krance.luau); wokół sekretnych miejsc jest lita skała
		for i = 0, w * h - 1 do if ru8(zn, i) == 5 then mokre += 1 end end
	else
		for i = 0, w * h - 1 do
			wu32(ma, i * 4, ru32(lut, ru8(k, i) * 4))
			if ru8(zn, i) == 5 then mokre += 1 end
		end
	end
	-- im więcej wody, tym więcej błysków; w kałuży tylko kilka
	local g, ile = Random.new(4), min(90, mokre // 160)
	while #wo < ile do
		local x, y = g:NextInteger(4, w - 5), g:NextInteger(4, h - 5)
		local i = y * w + x
		if ru8(zn, i) == 4 + 1 and ru8(zn, i + 3) == 5 and ru8(zn, i - 3) == 5 then wo[#wo + 1] = { x, y, g:NextNumber(0, 6), mg and ru32(ma, i * 4) or nil } end
	end
	KOLI[n] = KOLI[n] or wczytaj("kolizje", n)
	local obs, wysP = nil, nil
	if mg and (zl or d.obszary) then
		obs = zl and { b = zl.obs.b, od = zl.obs.od, ile = zl.obs.ile } or { b = wczytaj("obszary", n), od = {}, ile = d.obszary }
		local s = 0
		if not zl then for i, q in d.obszary do obs.od[i] = s s += q end end
		if not zl and O.tlo then wysP = wczytaj("wys", n) obs = bezPasa(obs, wysP, mg, w, h, KOLI[n], zn) end
		-- barwy planszy przyciemnione w kilku krokach; pierwszy krok to pomieszczenie widoczne przez przejście
		obs.lut = {}
		for t = 1, STOP do
			local l, m = buffer.create(1024), t == STOP and 1 or .36 + .64 * ((t - 1) / (STOP - 1)) ^ 1.3
			for i = 0, 255 do local c = { ru8(pal, i * 3), ru8(pal, i * 3 + 1), ru8(pal, i * 3 + 2) } wu32(l, i * 4, R.u32(R.mix(R.hx(PAL.mrok), c, m))) end
			obs.lut[t] = l
		end
	end
	p = { obs = obs, w = w, h = h, kol = k, wys = zl and zl.wys or wysP or wczytaj("wys", n), znak = zn, mapa = ma, cie = ci, cik = ck, woda = wo, kolizje = KOLI[n], lut = lut, mg = mg }
	PLA[n] = p
	if obs then mg.krok = mg.krok or {} for i, t in mg.krok do O.maluj(p, i, t, 0, 1) end elseif mg then for q in mg.odk do O.odslon(p, q) end end
	return p
end
-- przepisuje na planszę jedno pomieszczenie w podanej jasności (krok 1..STOP); od i do = która część, żeby duże sale rozłożyć na kilka klatek
function O.maluj(p, i, t, od, ile)
	local o, w, kol, mapa = p.obs, p.w, p.kol, p.mapa
	-- podziemie maluje się tylko na ciemnym obrazie, a reszta krainy tylko na zwykłym (O.podZiemia)
	local dol = p.mg.podz and p.mg.podz[i] ~= nil
	if dol and not p.gora then return elseif not dol and p.gora then mapa = p.gora end
	local b, lut = o.b, o.lut[t]
	local n = o.ile[i]
	for k = o.od[i] + floor(n * od), o.od[i] + floor(n * (od + ile)) - 1 do
		local r = buffer.readu16(b, k * 6) * w
		for x = r + buffer.readu16(b, k * 6 + 2), r + buffer.readu16(b, k * 6 + 4) - 1 do wu32(mapa, x * 4, ru32(lut, ru8(kol, x) * 4)) end
	end
end
-- zapalanie: cel[i] = do jakiej jasności ma dojść pomieszczenie; na klatkę idzie jeden kawałek, więc nawet telefon nie przytnie
O.STOP = STOP
function O.zapal(i, t) local p = PLA[O.gdzie] if p and p.obs and (p.mg.cel or {})[i] ~= t then p.mg.cel = p.mg.cel or {} if (p.mg.cel[i] or 0) < t then p.mg.cel[i] = t end end end
function O.palSie()
	local p = PLA[O.gdzie]
	local m = p and p.obs and p.mg
	if not m or not m.cel then return end
	local ile = 0
	for i, t in m.cel do
		local k = m.krok[i] or 0
		if k < t then
			-- jeden krok jasności rozkłada się na tyle klatek, ile ma kawałków po 90 tys. pikseli
			m.cz = m.cz or {}
			local kaw = max(1, math.ceil(p.obs.ile[i] / 1400))
			local c = m.cz[i] or 0
			O.maluj(p, i, k + 1, c / kaw, 1 / kaw)
			c += 1
			if c >= kaw then m.krok[i] = k + 1 c = 0 end
			m.cz[i] = c
			ile += 1
			if ile > 2 then return end
		end
	end
end
-- podziemie leży na tej samej planszy: na dole obraz jest cały czarny i zapalają się na nim tylko pomieszczenia podziemia (mg.podz), a zwykły obraz czeka nietknięty
function O.podZiemia(tak)
	local p = PLA[O.gdzie]
	if not p or not p.obs or (p.gora ~= nil) == tak then return end
	if tak then
		local w, ma = p.w, buffer.create(p.w * p.h * 4)
		for i = 0, w - 1 do wu32(ma, i * 4, CIEMNO) end
		for r = 1, p.h - 1 do copy(ma, r * w * 4, ma, 0, w * 4) end
		if O.tlo then O.tlo(O.gdzie, ma, w, p.h, true) end
		p.gora, p.mapa = p.mapa, ma
		for i, t in p.mg.krok do if t > 0 and p.mg.podz and p.mg.podz[i] then O.maluj(p, i, t, 0, 1) end end
	else p.mapa, p.gora = p.gora, nil end
	mapa = p.mapa
	for _, q in p.woda do if tak then q[5], q[4] = q[4], ru32(mapa, (q[2] * p.w + q[1]) * 4) else q[4] = q[5] end end
end
-- przepisuje na ekran wszystkie piksele jednej kratki (q = wier * 1000 + kolumna), także te, które wystają w górę
function O.odslon(p, q)
	local m = p.mg
	local w, h, bok, KX, KY, KZ = p.w, p.h, m.bok, R.KX, R.KY, R.KZ
	local i, j = q % 1000, q // 1000
	local sx, sy = m.kol * bok / 2, m.wier * bok / 2
	local X, Y = floor(w / 2 + (i * bok - sx + sy - j * bok) * KX), floor(h / 2 - (sy - j * bok - bok / 2 - (i * bok + bok / 2 - sx)) * KY)
	local wy, kol, mapa, lut = p.wys, p.kol, p.mapa, p.lut
	local a0 = -w / 2 / KX
	for y = max(0, Y - floor(bok * KY) - 104), min(h - 1, Y + floor(bok * KY) + 2) do
		local r = y * w
		for x = max(0, X - floor(bok * KX) - 2), min(w - 1, X + floor(bok * KX) + 2) do
			-- z wysokości piksela wychodzi, nad którym miejscem ziemi on leży
			local a, b = a0 + x / KX, -(y + (ru8(wy, r + x) / 15.5 - 1) * KZ - h / 2) / KY
			if floor(((a - b) / 2 + sx) / bok) == i and floor((sy - (a + b) / 2) / bok) == j then wu32(mapa, (r + x) * 4, ru32(lut, ru8(kol, r + x) * 4)) end
		end
	end
end
function O.odkryj(q) local p = PLA[O.gdzie] if p.mg and not p.mg.odk[q] then p.mg.odk[q] = true O.odslon(p, q) end end
O.wczytajPlansze = plansza
-- mały obrazek miejsca na mapę krain, bez wczytywania całej planszy
local MAPKI = {}
function O.mapka(n)
	n = Sf.kraj(n)
	if not MAPKI[n] and not script.Parent.dane:FindFirstChild(n) then return O.mapka("las1") end -- kraina jeszcze bez obrazka
	if not MAPKI[n] then local m = require(script.Parent.dane:WaitForChild(n)).mapka MAPKI[n] = { w = m[1], h = m[2], col = wczytaj("mapka", n) } end
	return MAPKI[n]
end
-- obrazek na kartę poziomu w oknie mapy: arena jego bossa (robi je narzedzia/karty.py), przycięta do w na h i z zaokrąglonymi rogami
function O.karta(n, w, h)
	local f = script.Parent.dane:WaitForChild("karty")
	local m = f:FindFirstChild(n)
	if not m then return nil end
	local d, b = require(f), Enc:DecompressBuffer(Enc:Base64Decode(buffer.fromstring(require(m))), Enum.CompressionAlgorithm.Zstd)
	w, h = min(w, d.w), min(h, d.h)
	local s, x0, y0 = { w = w, h = h, col = buffer.create(w * h * 4) }, (d.w - w) // 2, (d.h - h) // 3
	local pal = {}
	for i = 0, d.barw - 1 do pal[i] = R.u32({ ru8(b, i * 3), ru8(b, i * 3 + 1), ru8(b, i * 3 + 2) }) end
	for y = 0, h - 1 do
		local r = min(y, h - 1 - y) local o = r == 0 and 3 or r < 3 and 1 or 0
		for x = o, w - 1 - o do wu32(s.col, (y * w + x) * 4, pal[ru8(b, d.barw * 3 + (y + y0) * d.w + x + x0)]) end
	end
	return s
end
function O.miejsce(n)
	local p = plansza(n)
	MW, MH, kol, wys, znak, mapa, cie, cik, woda = p.w, p.h, p.kol, p.wys, p.znak, p.mapa, p.cie, p.cik, p.woda
	O.MW, O.MH, O.kolizje, O.gdzie = MW, MH, p.kolizje, n
end

local FW, FH, fb, zb, gui, sk = 0, 0, nil, nil, nil, 1
local kafle = {} -- w grze jeden obraz ma najwyżej 1024 px, więc ekran składa się z kolumn
local cx, cy = 0, 0
O.cx, O.cy = cx, cy -- od razu, a nie dopiero po pierwszej klatce: kto ruszył myszką przy wczytywaniu, zostawał na zawsze na ekranie startowym
function O.start(rodzic)
	gui = Instance.new("ScreenGui")
	gui.Name = "Gra" gui.IgnoreGuiInset = true gui.ScreenInsets = Enum.ScreenInsets.None gui.ResetOnSpawn = false gui.DisplayOrder = 5
	gui.Parent = rodzic
	O.gui = gui
end
function O.rozmiar()
	local v = game:GetService("RunService"):IsStudio() and workspace:GetAttribute("Ekran") or gui.AbsoluteSize -- Ekran: próbny rozmiar, np. telefonu
	if v.X < 50 or v.Y < 50 then return false end
	-- na komputerze widać ok. 700 pikseli gry w pionie, na tablecie mniej, żeby dało się trafić palcem, a na telefonie piksel w piksel
	local pal = UIS.TouchEnabled and not UIS.MouseEnabled
	local s = max(1, floor(v.Y / (pal and 560 or 690) * 2 + .5) / 2) -- mniejsza liczba = kamera dalej
	while v.X / s > 1750 do s += .5 end
	local w, h = math.ceil(v.X / s), math.ceil(v.Y / s)
	if w ~= FW or h ~= FH or s ~= sk then
		FW, FH, sk = w, h, s
		fb, zb = buffer.create(w * h * 4), buffer.create(w * h)
		for _, k in kafle do k.lab:Destroy() k.img:Destroy() end
		kafle = {}
		local n = math.ceil(w / 1000)
		for i = 0, n - 1 do
			local x = i * 1000
			local kw = min(1000, w - x)
			local lab = Instance.new("ImageLabel")
			lab.BackgroundTransparency = 1 lab.BorderSizePixel = 0 lab.ResampleMode = Enum.ResamplerMode.Pixelated lab.ScaleType = Enum.ScaleType.Stretch
			lab.Position, lab.Size = UDim2.fromOffset(x * s, 0), UDim2.fromOffset(kw * s, h * s)
			local img = AssetService:CreateEditableImage({ Size = Vector2.new(kw, h) })
			lab.ImageContent = Content.fromObject(img)
			lab.Parent = gui
			kafle[i + 1] = { lab = lab, img = img, x = x, w = kw, b = n > 1 and buffer.create(kw * h * 4) or fb }
		end
		O.FW, O.FH, O.sk = w, h, s
	end
	return true
end
-- kamera: środek ekranu w pikselach planszy
function O.klatka(sx, sy, t)
	cx = math.clamp(floor(sx - FW / 2 + .5), 0, max(0, MW - FW))
	cy = math.clamp(floor(sy - FH / 2 + .5), 0, max(0, MH - FH))
	O.cx, O.cy = cx, cy
	local n = min(FW, MW)
	for r = 0, min(FH, MH) - 1 do
		local m = (cy + r) * MW + cx
		copy(fb, r * FW * 4, mapa, m * 4, n * 4)
		copy(zb, r * FW, wys, m, n)
	end
	for _, w in woda do
		local x, y = w[1] - cx, w[2] - cy
		if x > 2 and y > 2 and x < FW - 3 and y < FH - 3 and ru32(mapa, (w[2] * MW + w[1]) * 4) ~= w[4] then -- w nieodkrytej wodzie nic nie błyska
			local f = sin(t * 1.7 + w[3])
			local d = f > .9 and 2 or f > .6 and 1 or f > .4 and 0 or -1
			for i = -d, d do wu32(fb, (y * FW + x + i) * 4, PAP) end
			if d == 2 then wu32(fb, ((y - 1) * FW + x) * 4, PAP) wu32(fb, ((y + 1) * FW + x) * 4, PAP) end
		end
	end
end
-- odcinki niepustych pikseli w każdym rzędzie (rząd, początek, koniec): liczone raz na obraz, potem rysowanie omija puste miejsca
-- s.zm = najwyższy piksel obrazu: od niego zależy, czy głębię można dodawać po cztery piksele naraz
local function odcinki(s)
	local o, n, w, col = {}, 0, s.w, s.col
	local sz, zm = s.z, 0
	for r = 0, s.h - 1 do
		local q, j = 0, r * w
		while q < w do
			if ru32(col, (j + q) * 4) ~= 0 then
				local p = q
				repeat local v = sz and ru8(sz, j + q) or 0 if v > zm then zm = v end q += 1 until q >= w or ru32(col, (j + q) * 4) == 0
				o[n + 1], o[n + 2], o[n + 3] = r, p, q n += 3
			else q += 1 end
		end
	end
	s.odc, s.zm = o, zm
	return o
end
local function odcinkiCienia(s)
	local o, n, w, m = {}, 0, s.sw, s.sh
	for r = 0, s.shh - 1 do
		local q, j = 0, r * w
		while q < w do
			if ru8(m, j + q) == 1 then
				local p = q
				repeat q += 1 until q >= w or ru8(m, j + q) ~= 1
				o[n + 1], o[n + 2], o[n + 3] = r, p, q n += 3
			else q += 1 end
		end
	end
	s.odcs = o
	return o
end
-- cień rzucony: kreskowany tuszem, tylko na ziemi, nie podwaja się z cieniem planszy
function O.cien(s, X, Y)
	if not s.sh then return end
	local ox, oy = X + s.sx - cx, Y + s.sy - cy
	local o = s.odcs or odcinkiCienia(s)
	local znak, kol, cik, cie, MW = znak, kol, cik, cie, MW
	for i = 1, #o, 3 do
		local y = oy + o[i]
		if y >= 0 and y < FH then
			local f, m = y * FW + ox, (y + cy) * MW + ox + cx
			local kr = ox + cx + y + cy
			local x0, x1 = max(o[i + 1], -ox), min(o[i + 2], FW - ox) - 1
			-- po cztery piksele: najpierw do początku wzoru kresek, potem czwórkami, gdy pod cieniem jest sama goła ziemia
			while x0 <= x1 and (kr + x0) % 4 ~= 0 do
				local z = ru8(znak, m + x0)
				if z == 1 or z == 5 then wu32(fb, (f + x0) * 4, ru32(cie, ru8(kol, m + x0) * 4)) end
				x0 += 1
			end
			while x0 + 3 <= x1 do
				local z4, p = ru32(znak, m + x0), (f + x0) * 4
				if z4 == 0x01010101 or z4 == 0x05050505 then
					local k4 = ru32(kol, m + x0)
					wu32(fb, p, ru32(cik, k4 % 256 * 4)) wu32(fb, p + 4, ru32(cie, k4 // 256 % 256 * 4)) wu32(fb, p + 8, ru32(cie, k4 // 65536 % 256 * 4)) wu32(fb, p + 12, ru32(cie, k4 // 16777216 * 4))
				elseif z4 ~= 0 then
					for q = 0, 3 do
						local z = ru8(znak, m + x0 + q)
						if z == 1 or z == 5 then wu32(fb, p + q * 4, ru32(q == 0 and cik or cie, ru8(kol, m + x0 + q) * 4)) end
					end
				end
				x0 += 4
			end
			for x = x0, x1 do
				local z = ru8(znak, m + x)
				if z == 1 or z == 5 then wu32(fb, (f + x) * 4, ru32((kr + x) % 4 == 0 and cik or cie, ru8(kol, m + x) * 4)) end
			end
		end
	end
end
-- duszek z głębią; blysk = biały po trafieniu; duch = kropkowany ślad, gdy postać jest za drzewem; ton = kropki w barwie żywiołu; zam = podmiana kolorów
function O.duszek(s, X, Y, z, blysk, duch, ton, zam)
	local w = s.w
	local ox, oy = X + s.ox - cx, Y + s.oy - cy - floor(z * R.KZ + .5)
	local dz = floor((z + 1) * 15.5) + 4
	local col, sz = s.col, s.z
	local o = s.odc or odcinki(s)
	local zmiana = zam or ton or blysk
	-- szybka droga: cztery głębie porównuje się jednym odejmowaniem, a farby całego widocznego kawałka kopiuje się naraz
	local szybko, d4 = not zmiana and dz >= 0 and s.zm + dz < 128, dz * 0x01010101
	for k = 1, #o, 3 do
		local r = o[k]
		local y = oy + r
		if y >= 0 and y < FH then
			local f, i = y * FW + ox, r * w
			local slad = duch and y % 2 == 0
			local x0, x1 = max(o[k + 1], -ox), min(o[k + 2], FW - ox) - 1
			if szybko then
				while x0 + 3 <= x1 do
					local p = x0
					while p + 3 <= x1 do
						local b4 = ru32(zb, f + p)
						if btest(b4, 0x80808080) then break end
						local q4 = ru32(sz, i + p) + d4
						if band(q4 + 0x80808080 - b4, 0x80808080) ~= 0x80808080 then break end
						wu32(zb, f + p, q4) p += 4
					end
					if p > x0 then copy(fb, (f + x0) * 4, col, (i + x0) * 4, (p - x0) * 4) x0 = p end
					if x0 + 3 > x1 then break end
					for x = x0, x0 + 3 do
						local q = ru8(sz, i + x) + dz
						if q >= ru8(zb, f + x) then wu32(fb, (f + x) * 4, ru32(col, (i + x) * 4)) wu8(zb, f + x, q)
						elseif slad and (ox + x + y) % 2 == 0 then wu32(fb, (f + x) * 4, ru32(col, (i + x) * 4) == INK and INK or duch) end
					end
					x0 += 4
				end
			end
			for x = x0, x1 do
				local q = ru8(sz, i + x) + dz
				if q >= ru8(zb, f + x) then
					local c = ru32(col, (i + x) * 4)
					if zmiana then
						if zam then c = zam[c] or c end
						if ton and c ~= INK and (x + 2 * r) % 6 == 0 then c = ton end
						if blysk and c ~= INK and (blysk == 1 or (x + r) % 2 == 0) then c = PAP end
					end
					wu32(fb, (f + x) * 4, c)
					wu8(zb, f + x, q > 255 and 255 or q)
				elseif slad and (ox + x + y) % 2 == 0 then
					wu32(fb, (f + x) * 4, ru32(col, (i + x) * 4) == INK and INK or duch)
				end
			end
		end
	end
end
-- powidok po zrywie: co drugi piksel w jednej farbie
function O.powidok(s, X, Y, kolor, faza)
	local w, ox, oy = s.w, X + s.ox - cx, Y + s.oy - cy
	for r = max(0, -oy), min(s.h - 1, FH - 1 - oy) do
		for x = max(0, -ox), min(w - 1, FW - 1 - ox) do
			if (ox + x + oy + r) % 2 == 0 and (faza < 1 or (oy + r) % 2 == 0) and ru32(s.col, (r * w + x) * 4) ~= 0 then
				local i = (oy + r) * FW + ox + x
				if ru8(s.z, r * w + x) + 20 >= ru8(zb, i) then wu32(fb, i * 4, kolor) end
			end
		end
	end
end
-- ostrzeżenie na ziemi: okrąg o promieniu ro (w klockach) wypełniany kreskowaniem
function O.krag(X, Y, ro, f, kolor)
	local rx, ry = ro * 21.21, ro * 12.73
	X -= cx Y -= cy
	if rx < 1 then return end
	-- wierszami: pusty środek w ogóle nie jest odwiedzany
	local g2, k2 = max(0, 1 - 3.2 / rx) ^ 2, max(0, 1 - 1.2 / rx) ^ 2
	local w2 = min(f * f, g2)
	for y = max(0, floor(Y - ry)), min(FH - 1, floor(Y + ry)) do
		local v = ((y + .5 - Y) / ry) ^ 2
		if v < 1 then
			local w = y * FW
			local a, c, e, h = rx * math.sqrt(1 - v), rx * math.sqrt(max(0, g2 - v)), rx * math.sqrt(max(0, k2 - v)), rx * math.sqrt(max(0, w2 - v))
			local l, p = max(0, math.ceil(X - a - .5)), min(FW - 1, floor(X + a - .5))
			local l1, p1 = l, p -- wnętrze ramki
			if c > 0 then l1, p1 = math.ceil(X - c - .5), floor(X + c - .5) else l1 = p + 1 end
			for x = l, min(p, l1 - 1) do if ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, (x + .5 < X - e or x + .5 > X + e) and INK or kolor) end end
			if c > 0 then for x = max(l, p1 + 1), p do if ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, x + .5 > X + e and INK or kolor) end end end
			if h > 0 then
				local m = cx - y - cy
				for x = max(l, math.ceil(X - h - .5)), min(p, floor(X + h - .5)) do if (x + m) % 4 < 2 and ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, kolor) end end
			end
		end
	end
end
-- bezpieczne miejsce na ziemi: jasny krążek z kocią łapką; maska liczona raz na rozmiar
local LAPKI = {}
function O.lapka(X, Y, ro, kob, tlo, kol)
	local rx = floor(ro * 21.21)
	local ry = floor(rx * .6) -- z rx, a nie z ro: zapamiętany obrazek zależy tylko od rx
	if rx < 3 then return end
	local m = LAPKI[rx]
	if not m then
		m = buffer.create((2 * rx + 1) * (2 * ry + 1)) LAPKI[rx] = m
		for y = -ry, ry do for x = -rx, rx do
			local u, v = x / rx, y / ry
			local d = math.sqrt(u * u + v * v)
			local k = d > 1 and 0 or d > 1 - 1.6 / ry and 1 or d > .8 and 2 or d > .8 - 1.2 / ry and 1 or 3
			if k == 3 then
				if (u / .31) ^ 2 + ((v - .24) / .27) ^ 2 < 1 then k = 4 end
				for i = -1, 1, 2 do if ((u - i * .42) / .13) ^ 2 + ((v + .06) / .17) ^ 2 < 1 or ((u - i * .16) / .13) ^ 2 + ((v + .36) / .18) ^ 2 < 1 then k = 4 end end
			end
			wu8(m, (y + ry) * (2 * rx + 1) + x + rx, k)
		end end
	end
	X, Y = floor(X - cx), floor(Y - cy)
	for y = max(-ry, -Y), min(ry, FH - 1 - Y) do
		local w, q = (Y + y) * FW + X, (y + ry) * (2 * rx + 1) + rx
		for x = max(-rx, -X), min(rx, FW - 1 - X) do
			local k = ru8(m, q + x)
			if k > 0 and ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, k == 1 and INK or k == 2 and kob or k == 3 and tlo or kol) end
		end
	end
end
-- pasmo światła na ziemi: od punktu X, Y w kierunku (ku, kv) w układzie ziemi, od..za = odcinek w klockach, sz = połowa szerokości; f = 0 sam cień ostrzeżenia, 1 pełny blask
function O.pasmo(X, Y, ku, kv, od, za, sz, f, kolor, jasny)
	X -= cx Y -= cy
	local uA, vA, uB, vB = ku * od, kv * od, ku * za, kv * za
	local y0, y1 = max(0, floor(Y + (min(vA, vB) - sz) * 12.73)), min(FH - 1, floor(Y + (max(vA, vB) + sz) * 12.73))
	for y = y0, y1 do
		local v = (y + .5 - Y) / 12.73
		-- przecięcie wiersza z pasmem: |odległość od osi| <= sz i odcinek od..za
		local a, b = -1e9, 1e9
		if abs(kv) > .001 then local p, q = (v * ku - sz) / kv, (v * ku + sz) / kv a, b = max(a, min(p, q)), min(b, max(p, q)) elseif abs(v * ku) > sz then a, b = 1, 0 end
		if abs(ku) > .001 then local p, q = (od - v * kv) / ku, (za - v * kv) / ku a, b = max(a, min(p, q)), min(b, max(p, q)) elseif v * kv < od or v * kv > za then a, b = 1, 0 end
		for x = max(0, floor(X + a * 21.21 + .5)), min(FW - 1, floor(X + b * 21.21 - .5)) do
			local i = y * FW + x
			if ru8(zb, i) < 21 then
				local d = abs((x + .5 - X) / 21.21 * kv - v * ku) / sz
				if f < 1 then if d > .82 and (x + y) % 2 == 0 or (x + cx - y - cy) % 6 < 1 + f * 2 then wu32(fb, i * 4, kolor) end
				elseif d < .5 then wu32(fb, i * 4, jasny) elseif d < .86 or (x + y) % 2 == 0 then wu32(fb, i * 4, kolor) end
			end
		end
	end
end
-- ostrzeżenie w kształcie wycinka: rot = kierunek w stopniach (jak u potworów), luk = połowa kąta, od..za = odcinek w klockach, f = wypełnienie 0..1
function O.luk(X, Y, rot, luk, od, za, f, kolor)
	X -= cx Y -= cy
	local a = math.rad(rot)
	local wx, wy = sin(a), -math.cos(a)
	-- kierunek w układzie ziemi widzianym na ekranie: oś u w prawo, v w dół
	local ku, kv = (wx + wy) * .7071, (wx - wy) * .7071
	local cl = math.cos(math.rad(min(luk, 179.9)))
	local g = za - .18
	if luk >= 179 then -- [las5] cały pierścień (atak na całą polanę): wierszami, bo liczenie odległości każdego piksela zajmowało trzy razy tyle co reszta klatki
		local rf = od + (za - od) * f
		for y = max(0, floor(Y - za * 12.73)), min(FH - 1, floor(Y + za * 12.73)) do
			local v, w = (y + .5 - Y) / 12.73, y * FW
			v *= v
			if v < za * za then
				local a, b, c, d = math.sqrt(za * za - v) * 21.21, math.sqrt(max(0, (za - .07) ^ 2 - v)) * 21.21, math.sqrt(max(0, g * g - v)) * 21.21, math.sqrt(max(0, rf * rf - v)) * 21.21
				local e = math.sqrt(max(0, od * od - v)) * 21.21
				local h = od > .3 and math.sqrt(max(0, (od + .16) ^ 2 - v)) * 21.21 or e
				d = min(d, c)
				for q = -1, 1, 2 do
					-- od środka: brzeg dziury, kreskowanie, brzeg zewnętrzny i kontur
					for n = 1, 4 do
						local r, s = n == 1 and e or n == 2 and h or n == 3 and c or b, n == 1 and h or n == 2 and d or n == 3 and b or a
						if s > r then
							local x0, x1 = math.ceil(X + (q > 0 and r or -s) - .5), math.ceil(X + (q > 0 and s or -r) - .5) - 1
							x0, x1 = max(0, x0), min(FW - 1, x1)
							if n == 2 then
								x0 -= (x0 + cx - y - cy) % 4
								for x = x0, x1, 4 do
									if x >= 0 and ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, kolor) end
									if x >= -1 and x < x1 and ru8(zb, w + x + 1) < 21 then wu32(fb, (w + x + 1) * 4, kolor) end
								end
							else
								local k = n == 4 and INK or kolor
								for x = x0, x1 do if ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, k) end end
							end
						end
					end
				end
			end
		end
		return
	end
	local od2, oi2, za2, zk2, g2, m = od * od, od > .3 and (od + .16) ^ 2 or 0, za * za, (za - .07) ^ 2, g > 0 and g * g or 0, cx - cy
	local sl = sin(math.rad(luk))
	if luk < 88 then
		-- wycinek wierszami: dwie proste (boki) i dwa łuki dają początek i koniec wiersza, reszta koła nie jest odwiedzana
		-- a * u + b * v = odległość od boku, dodatnia w środku
		local a1, b1, a2, b2 = ku * sl - kv * cl, kv * sl + ku * cl, ku * sl + kv * cl, kv * sl - ku * cl
		local rf2 = max(min(od + (za - od) * f, g), od > .3 and od + .16 or 0) ^ 2
		for y = max(0, floor(Y - za * 12.73)), min(FH - 1, floor(Y + za * 12.73)) do
			local v = (y + .5 - Y) / 12.73
			local v2 = v * v
			if v2 < za2 then
				local z = math.sqrt(za2 - v2)
				local l, p, l1, p1 = -z, z, -z, z -- wycinek i jego wnętrze bez ramki
				for q = 1, 2 do
					local a, b = q == 1 and a1 or a2, (q == 1 and b1 or b2) * v
					if a > 1e-6 then l = max(l, -b / a) l1 = max(l1, (.16 - b) / a) elseif a < -1e-6 then p = min(p, -b / a) p1 = min(p1, (.16 - b) / a) else if b <= 0 then p = l - 1 end if b < .16 then p1 = l1 - 1 end end
				end
				if p > l then
					local w = y * FW
					local x0, x1 = max(0, math.ceil(X + l * 21.21 - .5)), min(FW - 1, floor(X + p * 21.21 - .5))
					local c = g2 > v2 and math.sqrt(g2 - v2) or -1
					l1, p1 = max(l1, -c), min(p1, c)
					local s0, s1 = x1 + 1, x1 -- wnętrze w pikselach
					if c > 0 and p1 >= l1 then s0, s1 = max(x0, math.ceil(X + l1 * 21.21 - .5)), min(x1, floor(X + p1 * 21.21 - .5)) if s1 < s0 then s0, s1 = x1 + 1, x1 end end
					for q = 1, 2 do
						for x = q == 1 and x0 or s1 + 1, q == 1 and s0 - 1 or x1 do
							local u = (x + .5 - X) / 21.21
							local d = u * u + v2
							if d > od2 and d < za2 and ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, d > zk2 and INK or kolor) end
						end
					end
					if rf2 > v2 and s1 >= s0 then
						local h = math.sqrt(rf2 - v2)
						local rf_ = (od + (za - od) * f) ^ 2
						for x = max(s0, math.ceil(X - h * 21.21 - .5)), min(s1, floor(X + h * 21.21 - .5)) do
							local kr = (x + m - y) % 4 < 2
							if kr or oi2 > v2 then
								local u = (x + .5 - X) / 21.21
								local d = u * u + v2
								if d > od2 and (d < oi2 or kr and d <= rf_) and ru8(zb, w + x) < 21 then wu32(fb, (w + x) * 4, kolor) end
							end
						end
					end
				end
			end
		end
		return
	end
	-- szeroki wycinek (na przykład pierścień z przerwą): puste koło w środku jest pomijane
	local rf_ = (od + (za - od) * f) ^ 2
	for y = max(0, floor(Y - za * 12.73)), min(FH - 1, floor(Y + za * 12.73)) do
		local v = (y + .5 - Y) / 12.73
		local v2, w = v * v, y * FW
		if v2 < za2 then
			local z, n = math.sqrt(za2 - v2) * 21.21, od2 > v2 and math.sqrt(od2 - v2) * 21.21 or 0
			for q = 1, 2 do
				for x = max(0, q == 1 and floor(X - z) or floor(X + n)), min(FW - 1, q == 1 and (n > 0 and floor(X - n) or floor(X) - 1) or floor(X + z)) do
					local u = (x + .5 - X) / 21.21
					local d2 = u * u + v2
					if d2 > od2 and d2 < za2 then
						local d, c = math.sqrt(d2), u * ku + v * kv
						if c > cl * max(d, .01) and ru8(zb, w + x) < 21 then
							if d2 > g2 or d2 < oi2 or math.sqrt(max(0, d2 - c * c)) * cl - c * sl > -.16 then wu32(fb, (w + x) * 4, d2 > zk2 and INK or kolor)
							elseif d2 <= rf_ and (x + m - y) % 4 < 2 then wu32(fb, (w + x) * 4, kolor) end
						end
					end
				end
			end
		end
	end
end
-- ostrzeżenie w kształcie pasa: od punktu w kierunku rot, sz = połowa szerokości
function O.tor(X, Y, rot, od, za, sz, f, kolor)
	local a = math.rad(rot)
	local wx, wy = sin(a), -math.cos(a)
	local ku, kv = (wx + wy) * .7071, (wx - wy) * .7071
	X -= cx Y -= cy
	local uA, vA, uB, vB = ku * od, kv * od, ku * za, kv * za
	for y = max(0, floor(Y + (min(vA, vB) - sz) * 12.73)), min(FH - 1, floor(Y + (max(vA, vB) + sz) * 12.73)) do
		local v = (y + .5 - Y) / 12.73
		-- [las5] tylko ten odcinek wiersza, który leży w pasie (długie pasy na skos liczyły prawie cały ekran)
		local ua, ub = min(uA, uB) - sz, max(uA, uB) + sz
		if abs(kv) > .001 then local p, q = (v * ku - sz) / kv, (v * ku + sz) / kv ua, ub = max(ua, min(p, q)), min(ub, max(p, q)) end
		if abs(ku) > .001 then local p, q = (od - v * kv) / ku, (za - v * kv) / ku ua, ub = max(ua, min(p, q)), min(ub, max(p, q)) end
		for x = max(0, floor(X + ua * 21.21) - 1), min(FW - 1, floor(X + ub * 21.21) + 1) do
			local u = (x + .5 - X) / 21.21
			local w, b = u * ku + v * kv, abs(u * kv - v * ku)
			if w >= od and w <= za and b <= sz then
				local i = y * FW + x
				if ru8(zb, i) < 21 then
					if b > sz - .16 or w > za - .16 or w < od + .16 then wu32(fb, i * 4, b > sz - .07 and INK or kolor)
					elseif w <= od + (za - od) * f and (x + cx - y - cy) % 4 < 2 then wu32(fb, i * 4, kolor) end
				end
			end
		end
	end
end
-- krąg pod łupem: kształt policzony raz dla każdego promienia, więc wiele rzeczy na ziemi nie spowalnia gry
local PIER, ilePier = {}, 0
function O.pierscien(X, Y, ro, f, kolor)
	local n = floor(ro * 30 + .5)
	local k = n * 2 + (f > 0 and 1 or 0)
	local o = PIER[k]
	if not o then
		if ilePier > 120 then PIER, ilePier = {}, 0 end
		o = {}
		local rx, ry = n / 30 * 21.21, n / 30 * 12.73
		for y = -floor(ry) - 1, floor(ry) + 1 do for x = -floor(rx) - 1, floor(rx) + 1 do
			local d = ((x + .5) / rx) ^ 2 + ((y + .5) / ry) ^ 2
			if d <= 1 then
				local brzeg = d > (1 - 3.2 / rx) ^ 2
				if brzeg or d <= f * f and (x - y) % 4 < 2 then table.insert(o, x) table.insert(o, y) table.insert(o, brzeg and d > (1 - 1.2 / rx) ^ 2 and 1 or 0) end
			end
		end end
		PIER[k] = o ilePier += 1
	end
	X -= cx Y -= cy
	if X < -60 or Y < -40 or X > FW + 60 or Y > FH + 40 then return end
	for i = 1, #o, 3 do
		local x, y = X + o[i], Y + o[i + 1]
		if x >= 0 and y >= 0 and x < FW and y < FH then
			local j = y * FW + x
			if ru8(zb, j) < 21 then wu32(fb, j * 4, o[i + 2] == 1 and INK or kolor) end
		end
	end
end
function O.pkt(x, y, w, h, c)
	for r = max(0, y), min(FH - 1, y + h - 1) do for q = max(0, x), min(FW - 1, x + w - 1) do wu32(fb, (r * FW + q) * 4, c) end end
end
-- kreska po ziemi (punkty planszy): nie wchodzi na drzewa i mury
function O.rysa(x0, y0, x1, y1, w, k)
	x0 -= cx y0 -= cy x1 -= cx y1 -= cy
	local m = max(abs(x1 - x0), abs(y1 - y0), 1)
	for t = 0, m do
		local X, Y = floor(x0 + (x1 - x0) * t / m) - w // 2, floor(y0 + (y1 - y0) * t / m) - w // 2
		for r = max(0, Y), min(FH - 1, Y + w - 1) do for q = max(0, X), min(FW - 1, X + w - 1) do if ru8(zb, r * FW + q) < 21 then wu32(fb, (r * FW + q) * 4, k) end end end
	end
end
-- błyskawica między dwoma punktami planszy: łamana z obwódką; n = ziarno kształtu
function O.grom(x0, y0, x1, y1, n, kol, gr)
	x0 -= cx y0 -= cy x1 -= cx y1 -= cy
	local g = Random.new(n)
	local d = math.sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
	local ile = max(2, floor(d / 13))
	local p = { { x0, y0 } }
	for i = 1, ile - 1 do
		local f, o = i / ile, g:NextNumber(-7, 7)
		p[i + 1] = { x0 + (x1 - x0) * f - (y1 - y0) / max(d, 1) * o, y0 + (y1 - y0) * f + (x1 - x0) / max(d, 1) * o }
	end
	p[ile + 1] = { x1, y1 }
	O.lamana(p, kol, gr)
end
-- łamana z obwódką i białym środkiem; punkty na ekranie
function O.lamana(p, kol, gr)
	for faza = 1, 3 do
		local w = ({ gr + 2, gr, gr - 2 })[faza]
		if w > 0 then
			for i = 1, #p - 1 do
				local a, b = p[i], p[i + 1]
				local m = max(abs(b[1] - a[1]), abs(b[2] - a[2]), 1)
				for t = 0, m, 1 do O.pkt(floor(a[1] + (b[1] - a[1]) * t / m) - w // 2, floor(a[2] + (b[2] - a[2]) * t / m) - w // 2, w, w, ({ INK, kol, PAP })[faza]) end
			end
		end
	end
end
-- logo na ekran startowy: 1 duże, 2 na telefon
local LOG = nil
function O.logo(i)
	if not LOG then
		LOG = {}
		local b, p = wczytaj("logo"), 0
		for k, q in dane.logo do local s = { col = buffer.create(q[1] * q[2] * 4), w = q[1], h = q[2] } buffer.copy(s.col, 0, b, p, q[1] * q[2] * 4) p += q[1] * q[2] * 4 LOG[k] = s end
	end
	return LOG[i]
end
-- ---------- pismo ----------
-- Baloo 2 w sześciu rozmiarach: k = rozmiar 1..6, wielkie litery mają ok. 5 k pikseli. Znak: szerokość, potem krycie pikseli 0..4 (robi to narzedzia/ui.py)
local PIS = dane.pis
local function miesz(a, b, t)
	-- barwa pośrednia: t/4 barwy b na barwie a
	local r = (bit32.band(a, 0xFF) * (4 - t) + bit32.band(b, 0xFF) * t) // 4
	local g = (bit32.band(bit32.rshift(a, 8), 0xFF) * (4 - t) + bit32.band(bit32.rshift(b, 8), 0xFF) * t) // 4
	local n = (bit32.band(bit32.rshift(a, 16), 0xFF) * (4 - t) + bit32.band(bit32.rshift(b, 16), 0xFF) * t) // 4
	return bit32.bor(r, bit32.lshift(g, 8), bit32.lshift(n, 16), 0xFF000000)
end
local function szerN(t, k)
	local q = PIS[k]
	local od, roz, w = q[1], 1 + q[2] * q[3], 0
	for i = 1, #t do local z = t:byte(i) w += ru8(pismo, od + (z > 135 and z - 72 or z - 32) * roz) end -- polskie wielkie litery stoją za 64 zwykłymi
	return w
end
local NAP, ileNap = {}, 0
local function napis(t, kolor, k)
	t = J.gora(t) -- napisy mają tylko wielkie litery
	k = math.clamp(k, 1, 6)
	local key = t .. kolor .. k
	local s = NAP[key]
	if s then return s end
	if ileNap > 400 then NAP, ileNap = {}, 0 end
	local od, kw, kh, gora, cap = table.unpack(PIS[k])
	local roz = 1 + kw * kh
	-- obrazek ma środek wielkich liter dokładnie w połowie wysokości
	local W, H = szerN(t, k) + 4, cap + 2 * gora + 8
	local b = buffer.create(W * H * 4)
	local m = k > 1 and 2 or 1
	for faza = 1, 2 do
		local x = 2
		for i = 1, #t do
			local p = t:byte(i) p = od + (p > 135 and p - 72 or p - 32) * roz
			for r = 0, kh - 1 do
				local Y = r + 4
				if Y < H - 1 then
					for c = 0, kw - 1 do
						local a = ru8(pismo, p + 1 + r * kw + c)
						if a > 0 then
							if faza == 2 then local j = (Y * W + x + c) * 4 if x + c < W then wu32(b, j, a > 3 and kolor or miesz(INK, kolor, a)) end
							elseif a > 1 then
								-- obwódka tuszem, zaokrąglona w rogach
								for dy = -m, m do
									local s_ = m > 1 and abs(dy) == m and 1 or m
									local yy = Y + dy
									if yy >= 0 and yy < H then for xx = max(0, x + c - s_), min(W - 1, x + c + s_) do wu32(b, (yy * W + xx) * 4, INK) end end
								end
							end
						end
					end
				end
			end
			x += ru8(pismo, p)
		end
	end
	s = { col = b, w = W, h = H, sr = 4 + gora + cap // 2 }
	NAP[key] = s
	ileNap += 1
	return s
end
-- szerokość napisu
function O.dlN(t, k) return szerN(J.gora(J.t(t)), math.clamp(k, 1, 6)) + 4 end
-- miejsce na tytuł karty (może mieć dwa wiersze)
function O.szTyt(t)
	local w = 0
	for l in J.t(t):gmatch("[^\n]+") do w = max(w, J.pl and O.dlN(J.got(l), 2) + 24 or #l * 13 + 26) end
	return w
end
function O.plat(s, x, y)
	local o, w, col = s.odc or odcinki(s), s.w, s.col
	x, y = floor(x), floor(y)
	for i = 1, #o, 3 do
		local r = o[i]
		local Y = y + r
		if Y >= 0 and Y < FH then
			local p, q = max(o[i + 1], -x), min(o[i + 2], FW - x)
			if q > p then copy(fb, (Y * FW + x + p) * 4, col, (r * w + p) * 4, (q - p) * 4) end
		end
	end
end
function O.napis(t, x, y, kolor, k, lewo)
	local s = napis(J.t(t), kolor, k or 1)
	-- y = góra dawnej komórki pisma: środek liter wypada 2.5 k + 2 piksele niżej
	O.plat(s, lewo and x or floor(x - s.w / 2 + .5), y + floor(3.5 * (k or 1) + 2) - s.sr)
	return s.w
end
-- Błąd w rysowaniu jednego elementu nie może zatrzymać gry: raz trafia do konsoli, a reszta ekranu rysuje się dalej. O.scisle = w testach przerywa od razu.
local zgloszone = {}
local function blad(co)
	if O.scisle then error(co, 0) end
	if not zgloszone[co] then zgloszone[co] = true warn("[rysowanie] " .. co) end
end
-- zwraca, czy się udało
function O.pilnuj(f, ...)
	local ok, co = xpcall(f, debug.traceback, ...)
	if not ok then blad(co) end
	return ok
end
-- rysowanie do osobnego obrazu w * h; bufor ekranu wraca na miejsce także po błędzie, bo inaczej gra rysowałaby dalej w rozmiarze tego obrazu
local function naBuforze(b, w, h, f)
	local a, b_, c_ = fb, FW, FH
	fb, FW, FH = b, w, h
	local ok, co = xpcall(f, debug.traceback)
	fb, FW, FH = a, b_, c_
	if not ok then blad(co) end
end
O.naBuforze = naBuforze
-- Elementy interfejsu rysują się tylko przy zmianie; potem idą na ekran całymi odcinkami rzędów
local PAMUI = {}
-- kl = { x0, y0, x1, y1 }: rysuj tylko w tym oknie
local function zPamieci(miejsce, klucz, w, h, x, y, rysuj, kl)
	local e = PAMUI[miejsce]
	if not e or e.klucz ~= klucz then
		e = { klucz = klucz, b = buffer.create(w * h * 4), o = {} }
		naBuforze(e.b, w, h, rysuj)
		for j = 0, h - 1 do
			local q = 0
			while q < w do
				if ru32(e.b, (j * w + q) * 4) ~= 0 then
					local p = q
					while q < w and ru32(e.b, (j * w + q) * 4) ~= 0 do q += 1 end
					table.insert(e.o, { j, p, q })
				else q += 1 end
			end
		end
		PAMUI[miejsce] = e
	end
	local x0, y0, x1, y1 = 0, 0, FW, FH
	if kl then x0, y0, x1, y1 = max(0, kl[1]), max(0, kl[2]), min(FW, kl[3]), min(FH, kl[4]) end
	for _, o in e.o do
		local Y, p, q = y + o[1], max(o[2], x0 - x), min(o[3], x1 - x)
		if Y >= y0 and Y < y1 and q > p then copy(fb, (Y * FW + x + p) * 4, e.b, (o[1] * w + p) * 4, (q - p) * 4) end
	end
end
-- zmiana języka: wszystko, co zapamiętane z napisami, rysuje się od nowa
function O.jezyk(pl)
	if J.pl == pl then return end
	J.ustaw(pl)
	table.clear(PAMUI)
	O.poJezyku()
end
-- napis wyśrodkowany w pionie na wysokości sy
function O.napisSr(t, x, sy, kolor, k, lewo) return O.napis(t, x, sy - floor(3.5 * k + 2), kolor, k, lewo) end
-- ---------- serca z liczbą ----------
local c = function(h) return R.u32(R.hx(h)) end
O.c = c
local PUSTE, PUSTEK = c(PAL.pustka), c(PAL.szaryj) -- puste serce
local TLOP, TLOPC = c(PAL.pasek), c(PAL.pasekc)
local SER = { hp = { c(PAL.czer), c(PAL.czerc), c(PAL.czerj) }, mp = { c(PAL.nieb), c(PAL.niebc), c(PAL.niebj) }, os = { c(PAL.oslona), c(PAL.oslonac), c(PAL.oslonaj) } }
local function serceR(x, y, rodz, ile, maks, t)
	local w, h, f = dane.serceW, dane.serceH, SER[rodz]
	local wzor = rodz == "os" and oslona or serce
	local gora = ile <= 0 and h or h * (.09 + (1 - math.clamp(ile / maks, 0, 1)) * .8)
	for r = 0, h - 1 do
		for q = 0, w - 1 do
			local m = ru8(wzor, r * w + q)
			if m ~= 0 then
				local k
				if m == 1 then k = INK elseif m == 5 then k = PAP
				else
					local fala = ile < maks and floor(sin(q * .32 + t * 3) * 1.4 + .5) or 0
					local g = r - floor(gora) - fala
					if g < 0 then k = (q + r) % 4 == 0 and PUSTEK or PUSTE
					elseif g < 2 and ile < maks then k = f[3]
					elseif m == 4 then k = (q + r) % 3 == 0 and INK or f[2]
					else k = f[1] end
					if m == 3 then k = PAP end
				end
				local X, Y = x + q, y + r
				if X >= 0 and Y >= 0 and X < FW and Y < FH then wu32(fb, (Y * FW + X) * 4, k) end
			end
		end
	end
	O.napisSr(tostring(math.ceil(ile)), x + w // 2, y + floor(h * .47), PAP, 3)
end
function O.serce(x, y, rodz, ile, maks, t)
	t = floor(t * 12) / 12
	local w, h = dane.serceW, dane.serceH
	zPamieci(rodz, `{math.ceil(ile)} {floor(ile / maks * 60)} {ile < maks and t or 0}`, w + 8, h, x - 4, y, function() serceR(4, 0, rodz, ile, maks, t) end)
end
-- ---------- znaki statystyk ----------
local Zn = require(script.Parent.Znaki)
local ZNP = {}
-- ikonka z obwódką z tuszu: wzór 11 na 11 (wpisane) albo większy, razem z obwódką o 2 piksele szersza
function O.znakS(id)
	local s = ZNP[id]
	if not s then
		local d = Zn[id]
		local wz = d.w:split("/")
		local n = #wz[1] + 2
		s = { w = n, h = #wz + 2, col = buffer.create(n * (#wz + 2) * 4) }
		for r, l in wz do for q = 1, #l do
			local f = tonumber(l:sub(q, q))
			if f then
				for _, e in { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } } do local i = ((r + e[2]) * n + q + e[1]) * 4 if ru32(s.col, i) == 0 then wu32(s.col, i, INK) end end
				wu32(s.col, (r * n + q) * 4, c(d.f[f]))
			end
		end end
		ZNP[id] = s
	end
	return s
end
function O.znak(id, x, y) O.plat(O.znakS(id), x, y) end
-- wklejanie gotowego prostokąta na ekran
function O.wklej(b, w, h, x, y)
	local x0, x1 = max(0, x), min(FW, x + w)
	if x1 <= x0 then return end
	for r = max(0, -y), min(h, FH - y) - 1 do copy(fb, ((y + r) * FW + x0) * 4, b, (r * w + x0 - x) * 4, (x1 - x0) * 4) end
end
-- wycinek większego obrazka: kawałek w na h od (sx, sy) staje w (x, y)
function O.wytnij(b, bw, sx, sy, w, h, x, y)
	local x0, x1 = max(0, x), min(FW, x + w)
	if x1 <= x0 then return end
	for r = max(0, -y), min(h, FH - y) - 1 do copy(fb, ((y + r) * FW + x0) * 4, b, ((sy + r) * bw + sx + x0 - x) * 4, (x1 - x0) * 4) end
end
-- ---------- mikstury ----------
-- poziom 0..1 = ile płynu zostało, n = pełne ładunki; duża flaszka jest pod sercami, mała w ekwipunku
local KOR, KORC, SZK = c(PAL.skoraj), c(PAL.skora), c(PAL.stalj)
O.flW, O.flH, O.fmW, O.fmH = dane.fl[1], dane.fl[2], dane.flm[1], dane.flm[2]
function O.flaszka(m, x, y, rodz, poziom, n, mala, klaw, t)
	local q_ = mala and dane.flm or dane.fl
	local w, h, g0, g1 = q_[1], q_[2], q_[3], q_[4]
	local off = mala and dane.fl[1] * dane.fl[2] or 0
	t = poziom < 1 and floor(t * 10) / 10 or 0
	local pow = floor(g1 + 1 - (g1 + 1 - g0) * math.clamp(poziom, 0, 1) + .5)
	zPamieci("fl" .. m, `{pow} {n} {t} {klaw}`, w + 14, h, x - 14, y, function()
		local f = SER[rodz]
		for r = 0, h - 1 do for q = 0, w - 1 do
			local z = ru8(flaszki, off + r * w + q)
			if z ~= 0 then
				local k
				if z == 1 then k = INK elseif z == 5 or z == 3 then k = PAP elseif z == 6 then k = KOR elseif z == 7 then k = KORC elseif z == 8 then k = SZK
				else
					local d = r - pow - (poziom < 1 and poziom > 0 and floor(sin(q * .4 + t * 4) * 1.2 + .5) or 0)
					if d < 0 or poziom <= 0 then k = (q + r) % 4 == 0 and PUSTEK or PUSTE elseif d < 2 and poziom < 1 then k = f[3] elseif z == 4 then k = (q + r) % 3 == 0 and INK or f[2] else k = f[1] end
				end
				wu32(fb, (r * FW + 14 + q) * 4, k)
			end
		end end
		O.napisSr(tostring(n), 14 + w // 2, floor(h * .67), PAP, mala and 2 or 3)
		if klaw then
			-- klawisz jako mały kapsel, żeby nie mylił się z liczbą ładunków
			O.owal(0, h - 25, 22, 21, 5, PAP) O.owal(1, h - 24, 20, 19, 5, INK) O.owal(3, h - 22, 16, 13, 3, c(PAL.latarnia))
			O.napisSr(klaw, 11, h - 16, PAP, 2)
		end
	end)
end
-- ---------- przyciski umiejętności ----------
O.ikonaW, O.ikonaH, O.serceW, O.serceH = dane.ikonaW, dane.ikonaH, dane.serceW, dane.serceH
local function ikonaR(nr, x, y, zostalo, brak)
	local w, h = dane.ikonaW, dane.ikonaH
	local p = (nr - 1) * w * h * 4
	for r = max(0, -y), min(h - 1, FH - 1 - y) do
		for q = max(0, -x), min(w - 1, FW - 1 - x) do
			local k = ru32(ikony, p + (r * w + q) * 4)
			if k >= 0xFF000000 then
				if q > 2 and q < w - 3 and r > 2 and r < h - 3 and ((r < zostalo * h and (q + r) % 2 == 0) or (brak and (q + r) % 3 == 0)) then k = INK end
				wu32(fb, ((y + r) * FW + x + q) * 4, k)
			end
		end
	end
end
function O.ikona(nr, x, y, zostalo, brak)
	local w, h = dane.ikonaW, dane.ikonaH
	zPamieci(nr, `{math.ceil(zostalo * h)} {brak}`, w, h, x, y, function() ikonaR(nr, 0, 0, zostalo, brak) end)
end
-- ---------- doświadczenie i złoto ----------
local EX = { c(PAL.fiolet), c(PAL.fioletj), c(PAL.fioletc) }
-- zaokrąglony prostokąt; r = ścięcie rogów, f(q, r) daje kolor
local ROG = { [0] = {}, [3] = { 2, 1 }, [5] = { 5, 3, 2, 1, 1 }, [7] = { 7, 5, 4, 3, 2, 1, 1 } }
local function owal(x, y, w, h, rog, f)
	local t = ROG[rog]
	for r = max(0, -y), min(h - 1, FH - 1 - y) do
		local wc = t[min(r, h - 1 - r) + 1] or 0
		for q = max(wc, -x), min(w - 1 - wc, FW - 1 - x) do
			wu32(fb, ((y + r) * FW + x + q) * 4, type(f) == "number" and f or f(q, r))
		end
	end
end
O.owal, O.zPamieci = owal, zPamieci
-- ---------- drugie pismo: karty i panele, bez obwódki (y = góra wielkich liter, ich wysokość to 10 px) ----------
local ZN2 = 1 + 19 * 20
function O.szer(t)
	t = J.t(t)
	local w = 0
	for i = 1, #t do w += ru8(pismo2, (t:byte(i) - 32) * ZN2) end
	return w - 2
end
function O.tekst(t, x, y, kolor, str, goly) -- str: nil od lewej, 1 środek, 2 do prawej; goly = kawałek już gotowego napisu, bez szukania w słowniku
	if not goly then t = J.t(t) end
	if str then x -= str == 1 and O.szer(t) // 2 or O.szer(t) end
	y -= 4
	for i = 1, #t do
		local p = (t:byte(i) - 32) * ZN2
		for r = max(0, -y), min(19, FH - 1 - y) do
			local w, z = (y + r) * FW + x, p + 1 + r * 19
			for q = max(0, -x), min(18, FW - 1 - x) do
				local a = ru8(pismo2, z + q)
				if a > 3 then wu32(fb, (w + q) * 4, kolor)
				elseif a > 0 then local t_ = ru32(fb, (w + q) * 4) if t_ ~= 0 then wu32(fb, (w + q) * 4, miesz(t_, kolor, a)) elseif a > 1 then wu32(fb, (w + q) * 4, kolor) end end
			end
		end
		x += ru8(pismo2, p)
	end
end
-- dowolny kształt: f(q, r) daje kolor albo nil
function O.wz(x, y, w, h, f)
	for r = max(0, -y), min(h - 1, FH - 1 - y) do
		for q = max(0, -x), min(w - 1, FW - 1 - x) do
			local k = f(q, r)
			if k then wu32(fb, ((y + r) * FW + x + q) * 4, k) end
		end
	end
end
-- duszek jako ikona, środkiem w punkcie; kolor = sama sylwetka
function O.ikonaSr(s, x, y, kolor)
	x -= s.w // 2 y -= s.h // 2
	if not kolor then return O.plat(s, x, y) end
	O.wz(x, y, s.w, s.h, function(q, r) return ru32(s.col, (r * s.w + q) * 4) ~= 0 and kolor or nil end)
end
-- duszek pomniejszony albo powiększony k razy, środkiem w punkcie
function O.ikonaSk(s, x, y, k)
	local w, h = max(1, floor(s.w * k + .5)), max(1, floor(s.h * k + .5))
	O.wz(x - w // 2, y - h // 2, w, h, function(q, r)
		local p = ru32(s.col, (min(s.h - 1, floor((r + .5) * s.h / h)) * s.w + min(s.w - 1, floor((q + .5) * s.w / w))) * 4)
		return p ~= 0 and p or nil
	end)
end
-- czteroramienna iskra z obwódką
function O.gwiazdka(x, y, m, k) O.pkt(x - m - 1, y - 2, 2 * m + 3, 5, INK) O.pkt(x - 2, y - m - 1, 5, 2 * m + 3, INK) O.pkt(x - m, y - 1, 2 * m + 1, 3, k) O.pkt(x - 1, y - m, 3, 2 * m + 1, k) O.pkt(x, y, 1, 1, PAP) end
-- wzór pustego miejsca: ten sam rysunek, ale w odcieniach papieru
local DU, cDUCH, hS, hJ = {}, c(PAL.duch), R.hx(PAL.slotc), R.hx(PAL.tlozw)
function O.ikonaDuch(s, x, y)
	local d = DU[s]
	if not d then
		d = { col = buffer.create(s.w * s.h * 4), w = s.w, h = s.h }
		for i = 0, s.w * s.h - 1 do
			local k = ru32(s.col, i * 4)
			if k ~= 0 then
				local l = (bit32.band(k, 255) + bit32.band(bit32.rshift(k, 8), 255) + bit32.band(bit32.rshift(k, 16), 255)) / 765
				wu32(d.col, i * 4, k == INK and cDUCH or R.u32(R.mix(hS, hJ, math.clamp(l * 1.5 - .5, 0, 1))))
			end
		end
		DU[s] = d
	end
	O.plat(d, x - s.w // 2, y - s.h // 2)
end
-- duszek przycięty do okienka
function O.platW(s, x, y, x0, y0, x1, y1)
	for r = max(0, y0 - y), min(s.h - 1, y1 - 1 - y, FH - 1 - y) do
		for q = max(0, x0 - x, -x), min(s.w - 1, x1 - 1 - x, FW - 1 - x) do
			local k = ru32(s.col, (r * s.w + q) * 4)
			if k ~= 0 and y + r >= 0 then wu32(fb, ((y + r) * FW + x + q) * 4, k) end
		end
	end
end
-- kafel na dolnym pasku: ik = duszek ikony, s = bok wnętrza, kl = klawisz, zost = ile odnowienia zostało (0..1), brak = za mało many, wc = wciśnięty
local GU, GUK = nil, nil
function O.kafel(m, nazwa, x, y, s, ik, kl, zost, brak, wc, tlo, sek)
	if not GU then GU = R.farba(PAL.guzik) GUK = c(PAL.niebc) end
	local w, h = s + 10, s + 14
	zPamieci("kafel" .. m, `{nazwa} {kl} {math.ceil(zost * s)} {sek} {brak} {tlo}`, w, h, x, y + (wc and 3 or 0), function()
		owal(0, 0, w, h, 5, PAP) owal(1, 1, w - 2, h - 2, 5, INK)
		owal(3, 3, w - 6, h - 6, 3, function(q, r) return r < 2 and GU[1] or r > s + 3 and ((q + r) % 3 == 0 and INK or GU[4]) or GU[2] end)
		owal(5, 5, s, s, 3, tlo or function(q, r) return (r < 2 or q < 2) and TLOPC or (q + r) % 6 == 0 and TLOPC or TLOP end)
		if ik then O.ikonaSr(ik, 5 + s // 2, 5 + s // 2) end
		if zost > 0 or brak then
			local g = zost * s
			for r = 0, s - 1 do for q = 0, s - 1 do
				local i = ((5 + r) * w + 5 + q) * 4
				if r < g and (q + r) % 2 == 0 then wu32(fb, i, INK) elseif brak and (q + r) % 3 == 0 then wu32(fb, i, GUK) end
			end end
			if sek > 0 then O.napisSr(tostring(sek), 5 + s // 2, 5 + s // 2, PAP, 3) end
		end
		if kl ~= "" then O.napisSr(kl, 3, 9, PAP, #kl > 1 and 1 or 2, true) end
	end)
end
-- ta sama ikona przygaszona (heks jeszcze zamknięty)
local PRZ, cMAP = setmetatable({}, { __mode = "k" }), R.hx(PAL.mapa)
function O.przygas(s)
	local d = PRZ[s]
	if not d then
		d = { col = buffer.create(s.w * s.h * 4), w = s.w, h = s.h }
		for i = 0, s.w * s.h - 1 do
			local k = ru32(s.col, i * 4)
			if k ~= 0 then
				local l = (bit32.band(k, 255) + bit32.band(bit32.rshift(k, 8), 255) + bit32.band(bit32.rshift(k, 16), 255)) / 3
				wu32(d.col, i * 4, k == INK and INK or R.u32(R.mix({ l * .98, l * .94, l * 1.08 }, cMAP, .3)))
			end
		end
		PRZ[s] = d
	end
	return d
end
-- noc: poza elipsą światła wokół punktu planszy X, Y (ro = promień w klockach) ekran zasnuwa kratka barwy k; e = 0..1, jak gęsta
function O.noc(X, Y, ro, e, k)
	X -= cx Y -= cy
	local rx, ry = ro * 21.21, ro * 12.73
	for y = 0, FH - 1 do
		local v = ((y + .5 - Y) / ry) ^ 2
		local a, b = v < 1 and rx * math.sqrt(1 - v) or -1, v < 1.5 and rx * math.sqrt(1.5 - v) or -1
		local w = y * FW
		for x = y % 2, FW - 1, 2 do local d = abs(x - X) if d > a then wu32(fb, (w + x) * 4, k) end end
		if e > .5 then for x = 1 - y % 2, FW - 1, 2 do if abs(x - X) > b and (y % 2 == 0 or (x + y // 2 * 2) % 4 > 1) then wu32(fb, (w + x) * 4, k) end end end
	end
end
-- obrys prostokąta grubości g
function O.obrys(x, y, w, h, g, k) O.pkt(x, y, w, g, k) O.pkt(x, y + h - g, w, g, k) O.pkt(x, y + g, g, h - 2 * g, k) O.pkt(x + w - g, y + g, g, h - 2 * g, k) end
local TAB, ileTab = {}, 0
-- tabliczka z nazwą łupu
function O.tabliczka(t, kolor, x, y)
	local e = TAB[t .. kolor]
	if not e then
		if ileTab > 80 then TAB, ileTab = {}, 0 end
		local w, h = O.szer(t) + 12, 19
		e = { col = buffer.create(w * h * 4), w = w, h = h }
		O.naBuforze(e.col, w, h, function()
			owal(0, 0, w, h, 3, kolor) owal(1, 1, w - 2, h - 2, 3, INK)
			O.tekst(t, 6, 5, kolor)
		end)
		TAB[t .. kolor] = e ileTab += 1
	end
	O.plat(e, x - e.w // 2, y)
end
-- tabliczka łupu: im rzadsza rzecz, tym ozdobniejsza ramka (jak = numer w Rz.JAK); nad = mysz nad nią; x, y = lewy górny róg
local JAK, LUP, ileLup = nil, {}, 0
local function ramkaLup(jak) return (jak == 1 or jak == 6) and 1 or jak == 2 and 2 or 3 end -- włóczki stylów (9 i dalej) mają ozdobną ramkę
function O.wymLup(t, jak) local g = ramkaLup(jak) return O.szer(t) + 12 + 2 * g + (g > 2 and 10 or 0), 17 + 2 * g end
function O.poJezyku() NAP, ileNap, TAB, ileTab, LUP, ileLup = {}, 0, {}, 0, {}, 0 end
function O.tabLup(t, jak, x, y, czas, nad)
	JAK = JAK or require(script.Parent.Rzeczy).JAK
	local J = JAK[jak]
	local st = jak == 7 and floor(czas * 8) % 5 or 0 -- tęczowa ramka płynie
	local key = `{t}{jak}{nad}{st}`
	local e = LUP[key]
	local g = ramkaLup(jak)
	if not e then
		if ileLup > 120 then LUP, ileLup = {}, 0 end
		local ozd = g > 2 and 5 or 0 -- miejsce na ozdoby po bokach
		local w, h = O.wymLup(t, jak)
		e = { col = buffer.create(w * h * 4), w = w, h = h }
		local f = R.farba(jak == 1 and PAL.papier or J.ram)
		local TE = J.tecza and require(script.Parent.Rzeczy).TECZA
		local function ram(q, r)
			if TE then return R.farba(TE[((q + r) // 9 + st) % 5 + 1])[2] end
			return g > 1 and (r < 2 and f[1] or r > h - 4 and f[4]) or f[2]
		end
		O.naBuforze(e.col, w, h, function()
			owal(ozd, 0, w - 2 * ozd, h, 3, INK)
			owal(ozd + 1, 1, w - 2 * ozd - 2, h - 2, 3, g == 1 and c(J.c) or ram)
			owal(ozd + 1 + g, 1 + g, w - 2 * ozd - 2 - 2 * g, h - 2 - 2 * g, 0, nad and c(J.c) or function(q, r) return g > 1 and (q + r) % 4 == 0 and r > h - 2 * g - 9 and f[4] or INK end)
			if ozd > 0 then
				-- romby po bokach, a przy legendarnych także na górnej krawędzi
				for i = 0, 1 do local X = i == 0 and ozd + 1 or w - ozd - 2 for q = 0, 5 do O.pkt(X - q, h // 2 - 5 + q, 2 * q + 1, 11 - 2 * q, INK) end for q = 0, 3 do O.pkt(X - q, h // 2 - 3 + q, 2 * q + 1, 7 - 2 * q, TE and R.farba(TE[(i * 2 + st) % 5 + 1])[2] or q == 0 and f[2] or f[1]) end end
				if jak == 4 then for _, X in { w // 2 - 14, w // 2, w // 2 + 14 } do O.pkt(X - 2, 0, 5, 4, INK) O.pkt(X - 1, 0, 3, 3, f[1]) end end
			end
			O.tekst(t, w // 2, h // 2 - 5, nad and INK or c(J.c), 1)
		end)
		LUP[key] = e ileLup += 1
	end
	O.plat(e, x, y)
	if jak == 4 and not nad then
		-- błysk przebiegający po ramce
		local q = floor(czas * 90) % (e.w * 3)
		if q < e.w - 14 then O.pkt(x + 7 + q, y + 1, 7, 2, PAP) O.pkt(x + e.w - 14 - q, y + e.h - 3, 7, 2, PAP) end
	end
end
-- słup światła nad łupem: jasny rdzeń i kropkowane brzegi, rzednie ku górze; X, Y = punkt planszy, sz = połowa szerokości, h = wysokość
function O.slup(X, Y, sz, h, jas, kol, t)
	X -= cx Y -= cy
	if X < -sz or X > FW + sz or Y < 0 or Y - h > FH then return end
	local faza = floor(t * 34)
	for q = max(0, Y - FH + 1), min(h, Y) do
		local y, u = Y - q, q / h
		local zq = min(255, floor((q / R.KZ + 1) * 15.5) + 6)
		local w = floor(sz * (1 - u * .5) + .5)
		local pas = (q - faza) % 18 < 4 -- jaśniejsze pasma płyną w górę
		local rz, wr = y * FW, floor(w * .6)
		-- rdzeń prawie do końca pełny
		if u < .92 or y % 2 == 0 then
			local wj, k = pas and wr or floor(w * .25), u < .78 and 1 or 2
			local x0 = max(0, X - wr)
			if k == 2 then x0 += (x0 + y) % 2 end
			for x = x0, min(FW - 1, X + wr), k do
				if zq >= ru8(zb, rz + x) then wu32(fb, (rz + x) * 4, abs(x - X) <= wj and jas or kol) end
			end
		end
		-- po bokach kropkowana poświata, rzednie ku górze
		if w > wr and (u < .7 or y % (u < .88 and 2 or 4) == 0) then
			local pa = u < .7 and y or 0
			for bok = 0, 1 do
				local x0 = max(0, bok == 0 and X - w or X + wr + 1)
				x0 += (x0 + pa) % 2
				for x = x0, min(FW - 1, bok == 0 and X - wr - 1 or X + w), 2 do
					if zq >= ru8(zb, rz + x) then wu32(fb, (rz + x) * 4, kol) end
				end
			end
		end
	end
end
-- runa 5 na 5 z obwódką; w = pięć wierszy po pięć bitów
function O.znakiRun(w, x, y, k)
	for faza = 1, 2 do for r = 0, 4 do for q = 0, 4 do
		if bit32.btest(w[r + 1], bit32.lshift(1, q)) then if faza == 1 then O.pkt(x + q - 1, y + r - 1, 3, 3, INK) else O.pkt(x + q, y + r, 1, 1, k) end end
	end end end
end
O.expH = 18
-- pasek: papierowa obwódka, tusz, wypełnienie z połyskiem; po lewej odznaka z poziomem
local function pasekR(x, y, w, ile, blysk, poziom, napis_)
	local h = O.expH
	local pelne = floor(ile * w + .5)
	owal(x - 3, y - 3, w + 6, h + 6, 7, PAP)
	owal(x - 2, y - 2, w + 4, h + 4, 7, INK)
	owal(x, y, w, h, 5, function(q, r)
		if q < pelne then
			if blysk or q == pelne - 1 then return PAP end
			if r < 2 or r == 3 and q % 4 ~= 0 then return EX[2] end
			return (r > h - 4 or r > h - 8 and (q + r) % 4 == 0) and EX[3] or EX[1]
		end
		return r < 2 and TLOPC or (q + r) % 4 == 0 and TLOPC or TLOP
	end)
	O.napisSr(napis_, x + 12 + w // 2, y + h // 2, PAP, 2)
	local b = 40
	local bx, by = x - b + 12, y + h // 2 - b // 2
	owal(bx - 3, by - 3, b + 6, b + 6, 7, PAP)
	owal(bx - 2, by - 2, b + 4, b + 4, 7, INK)
	owal(bx, by, b, b, 5, function(q, r)
		if blysk then return PAP end
		if r < 2 then return EX[2] end
		return (r > b - 5 or r > b - 12 and (q + r) % 4 == 0) and EX[3] or EX[1]
	end)
	O.napisSr("LV", bx + b // 2, by + 9, PAP, 1)
	O.napisSr(tostring(poziom), bx + b // 2, by + 24, blysk and EX[2] or PAP, poziom > 9 and 2 or 3)
end
function O.pasekExp(x, y, w, ile, blysk, poziom, napis_)
	zPamieci("exp", `{floor(ile * w + .5)} {blysk} {poziom} {napis_} {w}`, w + 40, 48, x - 34, y - 15, function() pasekR(34, 15, w, ile, blysk, poziom, napis_) end)
end
-- złoto: sama moneta i liczba, bez tła
function O.zloto(s, x, y, ile, skok)
	O.plat(s, x, y - s.h // 2 - skok)
	O.napisSr(tostring(ile), x + s.w + 4, y, c(PAL.zloto), 3, true)
end
-- tylko do prób: wycinki kolejnych klatek (4 na 2) ułożone na jednym ekranie
local film = {}
function O.kadr(i, x, y)
	local w, h = FW // 4 - 2, FH // 2 - 2
	local b = film[i] or buffer.create(w * h * 4)
	x, y = math.clamp(floor(x - w / 2), 0, FW - w), math.clamp(floor(y - h / 2), 0, FH - h)
	for r = 0, h - 1 do copy(b, r * w * 4, fb, ((y + r) * FW + x) * 4, w * 4) end
	film[i] = b
end
function O.film()
	local w, h = FW // 4 - 2, FH // 2 - 2
	for i, b in film do local x, y = (i - 1) % 4 * (w + 2), (i - 1) // 4 * (h + 2) for r = 0, h - 1 do copy(fb, ((y + r) * FW + x) * 4, b, r * w * 4, w * 4) end end
end
-- przejście między miejscami: wszystko poza kołem o promieniu r zasłania obraz tlo (albo tusz), a brzeg ma papierową kreskę
local czern = nil
function O.kolo(x, y, r, tlo)
	if not czern or buffer.len(czern) < FW * 4 then czern = buffer.create(FW * 4) for i = 0, FW - 1 do wu32(czern, i * 4, INK) end end
	x, y = floor(x), floor(y)
	for q = 0, FH - 1 do
		local d = r * r - (q - y) * (q - y)
		local w = d > 0 and floor(math.sqrt(d)) or -1
		local a, b = math.clamp(x - w, 0, FW), math.clamp(x + w + 1, 0, FW)
		if w < 0 then a, b = FW, FW end
		copy(fb, q * FW * 4, tlo or czern, tlo and q * FW * 4 or 0, a * 4)
		if b < FW then copy(fb, (q * FW + b) * 4, tlo or czern, tlo and (q * FW + b) * 4 or 0, (FW - b) * 4) end
		if w >= 0 then
			local v = d - 5 * r -- wewnętrzny brzeg kreski
			local e = v > 0 and w - floor(math.sqrt(v)) + 1 or w
			for i = 0, min(e, 60) do
				if a + i < b and x - w + i >= 0 then wu32(fb, (q * FW + x - w + i) * 4, PAP) end
				if x + w - i < FW and x + w - i >= a then wu32(fb, (q * FW + x + w - i) * 4, PAP) end
			end
		end
	end
end
function O.wyslij()
	for _, k in kafle do
		if k.b ~= fb then for r = 0, FH - 1 do copy(k.b, r * k.w * 4, fb, (r * FW + k.x) * 4, k.w * 4) end end
		k.img:WritePixelsBuffer(Vector2.zero, Vector2.new(k.w, FH), k.b)
	end
end
return O
