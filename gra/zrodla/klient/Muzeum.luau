--!native
--!optimize 2
-- Muzeum nocą: eksponaty, które obudziła włóczka. Sala zbroi (hełmy, latające miecze, puste zbroje, Sir Clanks), grobowce (skarabeusze, posążki, mumie, Purramses)
-- i dinozaury (raptory, triceratops, pterodaktyl, T-Rex, który sam się składa). Dokłada się do Bestie.luau tak samo jak Zlom.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Mu = { RU = {} }
local Rex = require(script.Parent.Rex2) -- druga postać T-Rexa
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, K, DUCH = PAL.tusz, PAL.papier, PAL.krem, PAL.oslona -- DUCH = blask w oczach wszystkiego, co się obudziło
local g = Random.new()

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- hełm na nóżkach: 0-3 stoi, 4-11 biegnie w podskokach, 12-14 przysiada, 15-17 kłapie przyłbicą
function Mu.helm(rot, f)
	local o = R.model(rot, 1.3)
	local bob, gl, otw, s = 0, 0, 0, 0
	if f < 4 then bob = ({ 0, .3, .5, .3 })[f + 1]
	elseif f < 12 then local fa = (f - 4) / 8 * 2 * pi s = sin(fa) bob = abs(s) * 2.6 gl = cos(fa * 2) * 7
	else bob, gl, otw = ({ -.3, -.7, -.9, 2.6, 1.8, .3 })[f - 11], ({ -5, -10, -14, 16, 10, 0 })[f - 11], ({ 10, 26, 40, 56, 14, 0 })[f - 11] end
	for q = -1, 1, 2 do o:m(q * 2, s * q * 2.4, max(0, s * q) * 1.6, 2.4, 3.4, 1.6, PAL.skora) end
	local b = o:at(0, 0, (1.5 + bob) * .1, 0, 1, gl)
	b:m(0, 0, 0, 8.6, 8.4, 1.3, PAL.stalj) b:m(0, .2, 1.2, 7.8, 7.6, 4.6, PAL.stal) b:m(0, .3, 5.8, 6.2, 6, 1.5, PAL.stal) b:m(0, -.2, 6.6, 1.2, 6.6, .9, PAL.stalj)
	b:m(0, -3.8, 2.6, 6.6, .5, 2.2, INK) for q = -1, 1, 2 do b:m(q * 1.6, -4.1, 3, 1.3, .4, 1.2, DUCH) b:m(q * 2.6, .6, 6.9, 1.8, 1.5, 1.7, PAL.stal) end
	local v = b:at(0, -.3, .5, 0, 1, -otw) v:m(0, -1.2, -4, 7, 1, 2.7, PAL.stalj) for q = -1, 1 do v:m(q * 1.9, -1.8, -3.4, .8, .3, 1.4, INK) end
	b:m(0, 1.8, 7.2, 1.5, 5.2, 2.2, PAL.czer) b:m(0, 4.4, 3.8, 1.5, 1.7, 4.6, PAL.czerc)
	return R.duszek(o, { prog = .5 })
end
-- miecz: ostrze w dół (-z), rękojeść w górę, w jelcu oko
local function miecz(b, d)
	b:m(0, 0, -11, 2.3, 1, 11, PAL.stalj) b:m(0, 0, -11, .8, 1.2, 10, PAL.stal) b:m(0, 0, -12.6, 1.3, .9, 1.8, PAP)
	b:m(0, 0, 0, 7, 1.7, 1.5, PAL.zloto) for q = -1, 1, 2 do b:m(q * 3.6, 0, -.7, 1.2, 1.5, 1.6, PAL.zlotoc) end
	b:m(0, 0, 1.4, 1.4, 1.4, 3.6, PAL.czerc) b:m(0, 0, 5, 2.1, 2.1, 1.7, PAL.zloto)
	if d then for q = -1, 1, 2 do b:m(0, q, -.3, 2.4, .5, 2.1, INK) b:m(0, q * 1.3, .1, 1.3, .3, 1.3, DUCH) end end
end
-- latający miecz: 0-3 wisi, 4-5 mierzy, 6 leci, 7-8 wbity w posadzkę
function Mu.ostrze(rot, f)
	local o = R.model(rot, 1.4)
	if f < 4 then miecz(o:at(0, 0, 1.5 + ({ 0, .05, .1, .05 })[f + 1], ({ -8, 0, 8, 0 })[f + 1], 1, -14), true)
	elseif f < 7 then miecz(o:at(0, .5, 1, 0, 1, f == 6 and -90 or -84 - f * 3), true)
	else miecz(o:at(0, 0, .95, 0, 1, 12, (f - 7) * 6 - 3), true) o:m(1.5, -1.6, 0, 4, 3.4, .6, PAL.latarnia) end
	return R.duszek(o, { prog = .45 })
end
function Mu.mieczS(f) local o = R.model(45, 1.7) miecz(o:at(0, 0, 1.5, f * 22), false) return R.duszek(o, { prog = .5 }) end -- spada z góry
function Mu.dysk(f) local o = R.model(f * 45, 1.9) o:m(0, 0, 4, 9, 9, 1.6, PAL.czerc) o:m(0, 0, 4, 11, 6, 1.4, PAL.zloto) o:m(0, 0, 5.4, 2, 8, .7, PAL.zloto) o:m(0, 0, 5.4, 8, 2, .7, PAL.zloto) o:m(0, 0, 5.8, 3, 3, .8, DUCH) return R.duszek(o, { prog = .5 }) end
-- części zbroi: osobno, bo Sir Clanks umie się rozlecieć
local function zBut(m, q, x, y, z, o, prz) local b = m:at(x * .1, y * .1, z * .1, 0, 1, 0, prz or 0) b:m(0, 0, 0, 3.4, 4.8, 1.7, o.cj) b:m(0, .4 - y * .154, 1.5, 2.8, 3, 4, o.c) b:m(0, -.5 - y * .308, 3.8, 3.3, 3.4, 1.5, o.zd) end
local function zBiodra(b, o) b:m(0, 0, -1, 7.6, 5.4, 2.8, o.ac) b:m(0, -2.8, -1.8, 2.4, .7, 3, o.ac) b:m(0, 0, 1.4, 8, 5.8, 1.2, o.zd) end
local function zPiers(b, o)
	b:m(0, 0, 2.4, 8.4, 5.8, 5.4, o.c) b:m(0, -3, 2.9, 6, .6, 4.2, o.cj) b:m(0, -3.4, 4, 2, .4, 1.5, o.ac) for q = -1, 1 do b:m(q * 1.2, -3.4, 5.9, .8, .4, 1, o.ac) end
	if o.boss then b:m(0, 3.3, -3.4, 8, .8, 11, PAL.czerc) b:m(0, 3.8, -3.4, 3, .3, 10, PAL.zlotoc) end
end
local function zRamie(r, q, o) r:m(q * .3, 0, -1.4, 4, 4.6, 3, o.cj) r:m(q * .3, 0, 1.4, 2.8, 3.2, .8, o.zd) r:m(0, 0, -5, 2.4, 2.6, 4.2, o.c) r:m(0, 0, -7, 3, 3.2, 2.4, o.cj) end
local function zMiecz(w) w:m(0, -1, -.7, 1.4, 4.4, 1.4, PAL.skora) w:m(0, 1.6, -1, 2.2, 1.6, 2.2, PAL.zloto) w:m(0, -3.6, -2.2, 1.7, 1.6, 4.6, PAL.zloto) w:m(0, -10.6, -1.2, 1.2, 13, 2.8, PAL.stalj) w:m(0, -10.6, -.5, 1.4, 11, 1, PAL.niebj) w:m(0, -17.8, -.7, 1, 2, 1.6, PAP) end
local function zTarcza(t, o) t:m(0, 0, -1, 8.4, 1.2, 8, o.tc) t:m(0, 0, -3, 5, 1.1, 2.4, o.tc) t:m(0, -.6, -2.4, 1.6, .5, 9.6, o.zd) t:m(0, -.6, 3.4, 8.6, .5, 1.6, o.zd) t:m(0, -1, 3, 2.6, .5, 2.4, o.cj) end
local function zGlowa(h, o, ok)
	h:m(0, 0, 0, 6.2, 5.8, 5.4, o.c) h:m(0, -3, 2.2, 5.2, .5, 1.7, INK) h:m(0, -3.2, -.2, 4.4, .6, 1.8, o.cj) h:m(0, -3.1, 0, .8, .9, 5, o.cj)
	for q = -1, 1, 2 do if ok ~= false then h:m(q * 1.5, -3.3, 2.4, 1.3, .4, 1.1, DUCH) end h:m(q * 2.1, .2, 5.3, 1.8, 1.6, 2, o.c) h:m(q * 2.1, -.7, 5.4, .9, .3, 1.2, o.ac) end
	h:m(0, 1.2, 5.4, 1.5, 5.4, o.boss and 4 or 2, o.ac) h:m(0, 4, 1.4, 1.5, 1.8, 5, o.ac)
	if o.boss then h:m(0, -.2, 4.7, 6.8, 6.4, 1.1, PAL.zloto) for q = -1, 1 do h:m(q * 2.2, -3, 5.6, 1.1, .8, 1.5, PAL.zloto) end end
end
-- pozy Sir Clanksa: p, l = ręce, pb = prawa w bok, wt = pochylenie miecza w dłoni, tu = skręt tułowia, prze = pochylenie, dy = wypad do przodu, tar = tarcza (1 z boku, -1 przed sobą)
local CK = {
	pch = { p = { 15, 35, 42, -70, -84, -80 }, wt = { -15, -35, -42, 72, 88, 84 }, tu = { 20, 38, 44, -10, -26, -24 }, prze = { 2, -2, -4, 14, 18, 16 }, bob = { -.5, -1, -1.2, -.8, -1.4, -1.2 }, s = { .4, .6, .7, 1, 1.5, 1.4 }, dy = { -1, -2, -2.4, 2, 5, 4 }, tar = 1 }, -- 0-2 cofa miecz, 3-5 sztych
	ciea = { p = { -52, -58, -62, -66, -66, -60, -54 }, wt = { 52, 60, 66, 74, 76, 68, 58 }, tu = { 28, 56, 78, 22, -36, -78, -88 }, prze = { 0, -3, -5, 12, 16, 12, 8 }, pb = -20, s = .7, tar = 1 },
	cieb = { p = { -60, -66, -70, -66, -66, -60, -54 }, wt = { 62, 68, 72, 74, 76, 68, 58 }, tu = { -50, -80, -96, -40, 24, 66, 78 }, prze = { 4, 0, -4, 12, 16, 12, 8 }, pb = 14, s = -.7, tar = 1 },
	gora = { p = { -90, -150, -172, -178, -60, -22, -20, -20 }, l = { -90, -150, -172, -178, -60, -22, -20, -20 }, wt = { 0, 10, 20, 14, 20, 34, 38, 36 }, prze = { -2, -8, -12, -13, 14, 24, 27, 25 }, bob = { 0, .6, 1.2, 1.3, -.4, -1.2, -1.5, -1.3 }, gl = { 0, 4, 8, 9, 0, -10, -12, -10 }, s = .6, tar = 1 }, -- 0-1 unosi, 2-3 drży, 4-7 wbija
	blok = { p = { -140, -146 }, wt = { 112, 116 }, prze = { 6, 9 }, bob = { -.8, -1.1 }, s = .8, tar = -1 },
	dysk = { p = 20, l = -60, tu = { -34, -62, -88, 58 }, prze = { 4, 0, -4, 16 }, s = { .4, .7, .9, -1 }, tar = -1 },
	magnes = { p = { -172, -178 }, wt = { 84, 90 }, l = { -24, -30 }, prze = -6, gl = -12, bob = { .2, .6 }, tar = 1 },
	kon = { p = -56, wt = 60, pb = 8, prze = 10, tar = 1 }, -- pojedynek na drewnianym koniku
}
-- pusta zbroja. an: stoi 4, idzie 8, bije 8 (0-4 zamach), tarcza 1, ryczy 4, oglusz 2, dalej pozy z CK; ile = ile części już jest na miejscu
local function rycerz(rot, an, f, k, o, ile)
	local m = R.model(rot, k)
	local s, bob, prze, l, p, gl, tar, tu, wt, pb, dy = 0, 0, 0, 6, 8, 0, 0, 0, 0, 0, 0
	ile = ile or 9
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .8 p, prze = -s * 16, 4
	elseif an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1]
	elseif an == "bije" then p, prze, tar = ({ -30, -80, -125, -150, -158, -50, -14, 0 })[f + 1], ({ -2, -5, -9, -11, -12, 17, 21, 9 })[f + 1], 1
	elseif an == "tarcza" then prze, tar, s = 16, -1, .7
	elseif an == "ryczy" then p, prze, gl, tar = -168 + f % 2 * 8, -7, -14, 1
	elseif an == "oglusz" then prze, gl, tar, p = 20 + f * 3, 22 - f * 8, 1, 14
	elseif CK[an] then
		local q = CK[an]
		local function v(n, bez) local t = q[n] if type(t) == "table" then return t[f + 1] end return t or bez or 0 end
		s, bob, prze, l, p, gl, tar, tu, wt, pb, dy = v("s"), v("bob"), v("prze"), v("l", 6), v("p", 8), v("gl"), v("tar"), v("tu"), v("wt"), v("pb"), v("dy")
		if an == "kon" then
			local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 2 + .4 gl = -4 + cos(fa * 2) * 4
			-- konik na kiju: drewniana głowa z grzywą, z tyłu kółko
			local t = m:at(0, .9, (3 + bob * .6) * .1, 0, 1, -20) t:m(0, -10, 0, 1.3, 26, 1.3, PAL.pien) t:m(0, 3.4, -2.4, .9, 3.6, 3.6, PAL.czerc)
			local h = t:at(0, -2.3, 0, 0, 1, 26 + sin(fa) * 7) h:m(0, 0, -1, 3.4, 4, 8, PAP) h:m(0, -3.4, 3.4, 3.2, 6, 3.6, PAP) h:m(0, -6.6, 3.2, 3, 1.6, 2.8, PAL.roz) h:m(0, 2.2, -.4, 1.4, 1.6, 9.4, PAL.czer) h:m(0, -1.4, 5.4, 3.7, .9, 2, PAL.zloto) h:m(0, -3.8, 3, 3.6, 1, 4.4, PAL.czerc)
			for q_ = -1, 1, 2 do h:m(q_ * 1.7, -2.4, 5.2, .5, 1.2, 1.2, INK) h:m(q_ * 1.1, .8, 7, 1.1, 1.2, 2.2, PAP) end
		end
	end
	if ile >= 1 then for q = -1, 1, 2 do zBut(m, q, q * 2.4, -s * q * 2.6 - (s * q > 0 and dy or 0), max(0, an == "pch" and 0 or s * q) * 1.8, o) end end
	local b = m:at(0, -dy * .1, (5.4 + bob) * .1, tu, 1, prze)
	if ile >= 2 then zBiodra(b, o) end
	if ile >= 3 then zPiers(b, o) end
	for q = -1, 1, 2 do
		if ile >= (q > 0 and 4 or 5) then
			local r = b:at(q * .52, 0, .68, 0, 1, q > 0 and p or (tar < 0 and -60 or l), q * 6 + (q > 0 and pb or 0))
			zRamie(r, q, o)
			if q > 0 and ile >= 7 then
				local w = r:at(0, -.02, -.6, 0, 1, wt)
				if o.boss then zMiecz(w)
				else w:m(0, -5, -.6, 1.2, 20, 1.2, PAL.pien) w:m(0, -15.4, -.9, 2.8, 1.2, 1.9, PAL.zlotoc) w:m(0, -17.6, -.8, 1.7, 3.6, 1.6, PAL.stalj) end
			end
		end
	end
	if ile >= 6 and not o.bez then
		-- tarcza: przed sobą, przy ciosie odchodzi w bok
		local t = tar > 0 and b:at(-.78, .05, .1, -58) or tar < 0 and b:at(-.05, -.66, an == "blok" and .06 or -.1, 0, 1, -prze) or b:at(-.34, -.56, -.1, -8, 1, -prze)
		zTarcza(t, o)
		if an == "blok" then local e = f == 1 and 7 or 4 t:m(0, -1.6, 3.4 - e / 2, 1.2, .5, e, PAP) t:m(0, -1.6, 2.8, e, .5, 1.2, PAP) end -- błysk: teraz oddaje ciosy
	end
	if ile >= 8 then zGlowa(b:at(0, -.04, .82, -tu * .7, 1, gl), o) end
	return R.duszek(m, { prog = .42 * k, hatch = k > 1.6 })
end
local ZBR = {
	zbroja = { c = PAL.stal, cj = PAL.stalj, ac = PAL.nieb, tc = PAL.nieb, zd = PAL.zlotoc },
	clanks = { c = PAL.skala, cj = PAL.stalj, ac = PAL.czer, tc = PAL.czerc, zd = PAL.zloto, boss = true },
	clanksb = { c = PAL.skala, cj = PAL.stalj, ac = PAL.czer, tc = PAL.czerc, zd = PAL.zloto, boss = true, bez = true }, -- tarcza poleciała
}
Mu.rycerz = function(rot, an, f, k, ty, ile) return rycerz(rot, an, f, k, ZBR[ty], ile) end
-- koniec Sir Clanksa, 12 klatek na sekundę: gubi miecz, tarczę i hełm, po omacku szuka głowy, a na końcu zostają same buty
local function spad(t, t0, dl) return min(1, max(0, (t - t0) / dl)) end
function Mu.ckkona(f)
	local t, m, o = f / 12, R.model(45, 2.6), ZBR.clanksb
	local wal = spad(t, 2.35, .3) ^ 2 -- reszta zbroi się wali
	for q = -1, 1, 2 do
		local e = spad(t, q > 0 and 3.05 or 3.25, .16)
		local tup = t > 2.7 and t < 3 and q > 0 and abs(sin((t - 2.7) * 21)) * 1.2 or 0 -- but tupie, jakby czekał
		zBut(m, q, q * (2.6 + e * 1.4), 0, tup + e * 1.6, o, q * e * -86)
	end
	local ch = t < 1.35 and sin(t * 16) * 5 * (1 - wal) or sin(t * 7) * 7 * (1 - wal)
	local szuka = t > 1.35 and t < 2.35
	local b = m:at(wal * -.5, wal * 1.7, .54 - wal * .46, (szuka and sin(t * 5.5) * 30 or 0) + wal * 24, 1, (szuka and 8 or 6) + wal * 62, ch)
	zBiodra(b, o) zPiers(b, o)
	for q = -1, 1, 2 do
		if wal < 1 then local r = b:at(q * .52, 0, .68, 0, 1, szuka and -150 + sin(t * 13 + q) * 18 or t < .5 and -30 or 8, q * (szuka and 24 or 4)) zRamie(r, q, o)
		else zRamie(m:at(q * 1.1 - .2, .9 + q * .3, .16, q * 38, 1, 84), q, o) end
	end
	-- miecz wbija się w posadzkę, tarcza pada na płask
	local a = spad(t, .12, .3) ^ 2 zMiecz(m:at(1.35, -.15 - a * .5, 1.6 + (1 - a) * .3, 20, 1, 30 + a * 58))
	local c = spad(t, .55, .34) ^ 2 local tr = m:at(-1 - c * .5, -.5 - c * .3, .5 * (1 - c) + .12, -14, 1, c * -88) zTarcza(tr, o)
	-- hełm zjeżdża, odbija się i toczy; na końcu gasną mu oczy
	local h1, h2 = spad(t, 1, .32), spad(t, 1.32, .55)
	local prz = spad(t, .72, .28)
	zGlowa(m:at(-prz * .16 - h1 * .55 - h2 * .5, -h1 * .9 - h2 * .55, 1.36 * (1 - h1 * h1) + abs(sin(h2 * pi * 2)) * .34 * (1 - h2) + (h2 > 0 and .05 or 0), h2 * 40 * (h1 > 0 and 1 or 0), 1, prz * 10 * (1 - h1), prz * 24 + h1 * 120 * (1 - h2) + h2 * 200 * (1 - h2)), o, t < 3.4 and not (t > 2.9 and floor(t * 10) % 3 == 0))
	return R.duszek(m, { prog = 1.1, hatch = true })
end
-- jego części, gdy latają osobno: hełm, rękawica, napierśnik, but (f = obrót 0..7)
Mu.POC = {}
for i, q in { function(b) zGlowa(b, ZBR.clanks) end, function(b) zRamie(b:at(0, 0, .5), 1, ZBR.clanks) end, function(b) zPiers(b:at(0, 0, -.2), ZBR.clanks) end, function(b) zBut(b, 1, 0, 0, 0, ZBR.clanks) end } do
	Mu.POC["ckcz" .. i] = function(f) local o = R.model(f * 45, 2.6) q(o:at(0, 0, .3, 0, 1, f * 45 % 180 - 40)) return R.duszek(o, { prog = 1 }) end
end
function Mu.POC.ckwbity() local o = R.model(45, 1.8) miecz(o:at(0, 0, .95, 0, 1, 10, -8), false) o:m(1, -1, 0, 4, 3.4, .6, PAL.latarnia) return R.duszek(o, { prog = .5 }) end
function Mu.POC.ckmiecz(f) local o = R.model(f * 45, 1.8) miecz(o:at(0, -.4, .7, 0, 1, -90), false) return R.duszek(o, { prog = .5 }) end
-- pozy Purramsesa: l, p = ręce, lb = obie w bok, tu = skręt, wt = pochylenie laski w dłoni, oczy = zamknięte, geba = ziewa
local FR = {
	hak = { p = { 20, 38, 46, -66, -82, -60 }, wt = { -16, -34, -40, 70, 88, 40 }, tu = { 20, 36, 44, -14, -26, -8 }, prze = { -4, -8, -10, 16, 20, -6 }, l = { -20, -30, -36, 20, 30, 10 } }, -- 0-2 cofa laskę, 3-4 zahacza, 5 ciągnie do siebie
	klask = { l = -88, p = -88, wt = 90, lb = { 46, 74, 88, 14, -6, 0 }, prze = { -4, -9, -12, 12, 16, 8 }, gl = { 0, -6, -8, 6, 8, 2 } },
	bicz = { l = -84, p = 30, tu = { -84, -62, -38, -14, 12, 38, 62, 82 }, prze = 8 },
	ziewa = { l = { -150, -168 }, p = { -150, -168 }, lb = { 30, 20 }, gl = { -12, -20 }, prze = { -4, -8 }, bob = { .4, 1 }, geba = true, oczy = true },
	spi = { l = 14, p = 14, gl = { 24, 28 }, prze = { 10, 12 }, bob = { -1, -1.4 }, oczy = true },
}
-- kocia mumia. an: stoi 4, idzie 8 (łapy przed siebie), bije 6, rzuca 4, unosi 4 (łapy w górę), dalej pozy z FR; m0 = model, do którego dołożyć (bez niego robi obrazek)
local function mumia(rot, an, f, k, o, m0)
	local m = m0 or R.model(rot, k)
	local s, bob, prze, l, p, gl, tu, wt, lb, oczy, geba = 0, 0, 0, 10, 10, 0, 0, 0, 0, false, false
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .6 l, p, prze, gl = -78 + s * 9, -78 - s * 9, 5, s * 6
	elseif an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] l, p = 12 + f * 2, 12 + f * 2
	elseif an == "bije" then l = ({ -90, -130, -160, -40, -20, 0 })[f + 1] p = l prze = ({ -4, -9, -12, 18, 14, 4 })[f + 1]
	elseif an == "rzuca" then p, l, prze = ({ 40, 60, -100, -80 })[f + 1], -40, ({ -8, -12, 12, 6 })[f + 1]
	elseif FR[an] then
		local q, i = FR[an], f % 8 + 1
		local function v(n) local t = q[n] if type(t) == "table" then return t[i] end return t or 0 end
		l, p, prze, gl, tu, wt, lb, bob, oczy, geba = v("l"), v("p"), v("prze"), v("gl"), v("tu"), v("wt"), v("lb"), v("bob"), q.oczy, q.geba
		if an == "bicz" and f > 7 then tu = -tu end
	else l, p, bob, gl = -150 + f % 2 * 10, -150 - f % 2 * 10, ({ 0, .4, .8, .4 })[f + 1], -12 end
	local c, cc = K, PAL.sylw
	if o.boss then bob += 1.6 m:m(0, 0, .4, 5.4, 4, 3.2, c) m:m(0, .6, 0, 3.6, 2.8, 1.4, cc)
	else for q = -1, 1, 2 do local z = max(0, s * q) * 1.4 m:m(q * 1.9, -s * q * 2, z, 2.8, 3.2, 3.2, c) m:m(q * 1.9, -s * q * 2, z + 1.4, 3, 3.4, .7, cc) end end
	local b = m:at(0, 0, (3 + bob) * .1, tu, 1, prze)
	b:m(0, 0, 0, 6.6, 5, 6.8, c) for i, x in { .8, 2.9, 5 } do b:m((i % 2) * .3, 0, x, 6.9, 5.3, .8, cc) end b:m(1, -2.7, 1.8, 2.6, .3, 1.1, INK)
	-- luźny bandaż powiewa z tyłu
	local t = b:at(.18, .28, .3, s * 20 + (an == "stoi" and f * 6 - 9 or 0), 1, 24) t:m(0, 1.6, 0, 1.4, 3.8, .6, c) t:at(0, .32, 0, s * 20 + 8, 1, -30):m(0, 1.4, 0, 1.3, 3.2, .6, cc)
	if o.boss then
		b:m(0, 0, 5.4, 9.4, 7.4, 1.5, PAL.zloto) b:m(0, 0, 4.4, 8.4, 6.6, 1.1, PAL.guzik) b:m(0, -3.6, 3.6, 2, .5, 2, PAL.czer) b:m(0, -2.9, -1.6, 2.6, .6, 4.4, PAL.zloto) b:m(0, 3.2, -2.4, 7.6, .8, 9, PAL.niebc)
	end
	for q = -1, 1, 2 do
		local r = b:at(q * .4, 0, .56, 0, 1, q > 0 and p or l, q * (6 - lb))
		r:m(0, 0, -4.8, 2.1, 2.3, 5.2, c) r:m(0, 0, -3.4, 2.4, 2.6, .8, cc) r:m(0, 0, -5.8, 2.4, 2.6, 1.4, o.boss and PAL.zloto or c)
		if q < 0 then r:m(.6, 1.2, -8, .9, .6, 3.4, cc) end
		if o.boss and q > 0 then local w = r:at(0, -.02, -.56, 0, 1, wt) w:m(0, -2, -.6, 1.3, 15, 1.3, PAL.zloto) for i = 0, 3 do w:m(0, -7 + i * 3.4, -.7, 1.5, 1.2, 1.5, PAL.niebc) end w:m(0, -9.6, .4, 1.3, 1.4, 3, PAL.zloto) w:m(0, -8, 3, 1.3, 4, 1.4, PAL.zloto) end
	end
	-- długi bandaż świszczy za lewą łapą jak bicz
	if an == "bicz" then local w, st = b:at(-.4, -.8, .5, 0, 1, -prze), f > 7 and 1 or -1 for i = 0, 8 do w:m(0, -1.7, 0, 1.5 - i * .08, 3.9, .9, i % 2 == 0 and c or cc) w = w:at(0, -.33, 0, st * (i < 4 and 3 or 7), 1, i % 3 == 1 and 4 or -2) end w:m(0, -.6, -.4, 2.4, 2.2, 1.7, PAL.zloto) end
	local h = b:at(0, -.06, .7, -tu * .6, 1, gl)
	h:m(0, 0, 0, 7.2, 6, 5.6, c) h:m(0, 0, .5, 7.5, 6.3, .8, cc) h:m(0, 0, 4.2, 7.5, 6.3, .8, cc) h:m(0, -3, 1.9, 6.2, .5, 1.9, INK)
	if geba then h:m(0, -3.5, -.5, 2.8, .5, 2.2, INK) h:m(0, -3.7, -.4, 1.4, .3, .9, PAL.roz) end
	for q = -1, 1, 2 do h:m(q * 1.6, -3.3, oczy and 2.6 or 2.1, oczy and 1.7 or 1.5, .4, oczy and .5 or 1.4, oczy and cc or o.ok) h:m(q * 2.4, .2, 5.4, 2.1, 1.7, 2.3, c) h:m(q * 2.4, -.7, 5.6, 1.1, .3, 1.3, PAL.roz) end
	h:m(0, -3.4, .9, 1.2, .6, .7, PAL.roz)
	if o.boss then
		h:m(0, .5, 4.6, 8.6, 7, 1.8, PAL.zloto) h:m(0, -3.4, 5, 1.3, 1.1, 2.6, PAL.zloto) h:m(0, -3.9, 6.6, 1.1, .5, .9, PAL.czer) h:m(0, 1, 6.4, 5, 5, 3, PAL.niebc) h:m(0, 1, 9.2, 3, 3, 2, PAL.zloto)
		for q = -1, 1, 2 do h:m(q * 4.4, .6, -3, 1.9, 5.4, 8, PAL.niebc) for i = 0, 3 do h:m(q * 4.4, .4, -2.6 + i * 2, 2.1, 5.6, .8, PAL.zloto) end end
		if not geba then h:m(0, -3, -2.2, 1.3, 1.2, 2.4, PAL.zloto) end
	end
	if m0 then return end
	return R.duszek(m, { prog = .42 * k, hatch = k > 1.6 })
end
local MUM = { mumia = { ok = PAL.zielj }, faraon = { ok = PAL.blyskj, boss = true } }
Mu.mumia = function(rot, an, f, k, ty) return mumia(rot, an, f, k, MUM[ty]) end
-- koniec Purramsesa, 12 klatek na sekundę: kręci się i rozwija z bandaży, ziewa, z piasku wyrasta sarkofag, faraon zasypia w środku, a wieko się zamyka
function Mu.frkona(f)
	local t = f / 12
	local o = R.model(45, 2.6)
	local kr = 1 - spad(t, 0, 1.15) -- ile jeszcze się kręci
	local wyr, zap, zam = spad(t, 1.25, .4), spad(t, 3.35, .6), spad(t, 2.6, .26) ^ 2 -- sarkofag wyrasta, zapada się w piasek; wieko się zamyka
	local h = wyr * (1 - zap)
	if h > 0 then
		local w = 25 * h
		o:m(0, 5, 0, 15, 6, w, PAL.zlotoc) if w > 2 then o:m(0, -1, w - 1.4, 15, 8, 1.6, PAL.zlotoc) end o:m(0, 1.8, 0, 12, .5, w - 1, INK) for q = -1, 1, 2 do o:m(q * 6.8, -.6, 0, 1.5, 7, w, PAL.zloto) end o:m(0, 1, 0, 17, 13, min(1.6, w), PAL.skora)
		for i = 0, 9 do local a = i * pi / 5 + .3 o:m(cos(a) * 9.4, 1 + sin(a) * 7.4, 0, 3.4, 3.4, 1.2 + (i + f) % 3 * .7 * (wyr < 1 and 1.6 or zap > 0 and 1.6 or .6), i % 2 == 0 and PAL.piasek or PAL.skoraj) end
		-- wieko: najpierw stoi z boku, potem wskakuje na miejsce; śpiąca twarz
		local l = o:at(1.15 * (1 - zam), -.42 - (1 - zam) * .1, sin(zam * pi) * .3, 62 * (1 - zam))
		l:m(0, 0, 0, 15, 1.8, w, PAL.zloto)
		for i = 0, 4 do if w > 4 + i * 2.2 then l:m(0, -1.1, 2 + i * 2.2, 9, .5, 1.1, ({ PAL.niebc, PAL.czerc, PAL.guzik })[i % 3 + 1]) end end
		if w > 21 then
			l:m(0, -1.2, 14.4, 8, 1, 6.6, PAL.bury) l:m(0, -1, 20.6, 10, 1.2, 1.8, PAL.niebc) l:m(0, -1.9, 15.6, 1.2, .5, .8, PAL.roz)
			for q = -1, 1, 2 do l:m(q * 2, -1.9, 17.6, 2, .4, .5, INK) l:m(q * 4.8, -1, 13, 1.8, 1.4, 8.6, PAL.niebc) l:m(q * 3.6, .2, w, 2.8, 2, 2.6, PAL.zloto) end
		end
	end
	if zam < 1 then
		local w_ = spad(t, 2.1, .35) -- cofa się do środka
		local m = o:at(0, -.62 + w_ * .5 - (1 - w_) * wyr * .5, sin(w_ * pi) * .3 + (t < 1.15 and .15 + sin(t * 9) * .1 or 0), t < 1.15 and floor(t * t * 0 + t * 12) * 96 or 0)
		if t < 1.15 then mumia(0, "unosi", f % 4, 2.6, MUM.faraon, m) elseif t < 2.1 then mumia(0, "ziewa", floor(t * 4) % 2, 2.6, MUM.faraon, m) else mumia(0, "spi", floor(t * 3) % 2, 2.6, MUM.faraon, m) end
		-- odwijające się bandaże: coraz szersze zwoje, potem leżą na posadzce
		if t < 1.15 then for i = 0, 17 do local a, r = i * .7 - t * 15, 5.4 + i * .42 * (1.3 - kr) o:at(cos(a) * r * .1, sin(a) * r * .1 - .1, (2.4 + i * .8 * kr) * .1, math.deg(a) + 90, 1, 6):m(0, 0, 0, 4.4, .6, 1.5, i % 2 == 0 and K or PAL.sylw) end end
	end
	if t > .9 and zap < 1 then for i = 0, 6 do local a = i * 1.1 + .5 o:at(cos(a) * 1.3, sin(a) * .7 - 1, 0, i * 53):m(0, 0, 0, 5, 1.3, .5, i % 2 == 0 and K or PAL.sylw) end end
	return R.duszek(o, { prog = 1.1, hatch = true })
end
-- skarabeusz: 0-3 biegnie, 4-5 unosi pancerz
function Mu.skarab(rot, f)
	local o = R.model(rot, 1.3)
	local s = f < 4 and sin(f / 4 * 2 * pi) or 0
	for q = -1, 1, 2 do for i = -1, 1 do o:m(q * 3.8, i * 2.2 + s * (i % 2 == 0 and 1 or -1) * q, 0, 2, .8, 1.7, INK) end end
	local b = o:at(0, 0, .12 + (f > 3 and .1 or abs(s) * .04))
	b:m(0, .8, 0, 6, 7, 2.2, PAL.niebc)
	for q = -1, 1, 2 do local w = b:at(q * .04, -.2, .2, f > 3 and q * 26 or 0, 1, f > 3 and 34 or 0) w:m(q * 1.7, 2.6, 0, 3.2, 6.6, 1.9, PAL.guzik) w:m(q * 1.6, 2.4, 1.7, 2.2, 4.8, .8, PAL.rzad5) w:m(q * 1.8, 3.6, 2.3, 1, 1.6, .4, PAL.oslonaj) end
	b:m(0, -2.8, .2, 5, 2.2, 2.4, PAL.zloto) b:m(0, -4.4, .3, 3.6, 1.8, 1.8, PAL.niebc) for q = -1, 1, 2 do b:m(q * 1.2, -5.2, .9, .9, .4, .9, DUCH) b:m(q * 1.4, -6, .3, .8, 2, .7, PAL.zlotoc) end
	return R.duszek(o, { prog = .45 })
end
-- posążek kotki na złotej płycie: 0 śpi, 1 mierzy, 2 strzela z klejnotu
function Mu.idol(rot, f)
	local o = R.model(rot, 1.25)
	local c, cj = PAL.czarnyp, PAL.czarny
	o:m(0, 0, 0, 10, 10, 1.4, PAL.zlotoc) o:m(0, 0, 1.4, 8.4, 8.4, 1, PAL.zloto) o:m(0, -4.3, 1.5, 4, .4, .8, PAL.guzik)
	o:m(0, 1.8, 2.4, 6.8, 5.6, 4.8, c) o:m(0, .4, 5, 5.4, 4.8, 6, c) for q = -1, 1, 2 do o:m(q * 1.5, -2.4, 2.4, 2, 2, 7, cj) o:m(q * 1.5, -3, 2.4, 2.2, 2.6, 1.2, c) end o:m(4, 2.2, 2.4, 1.6, 4.6, 1.6, cj)
	o:m(0, 0, 10.4, 6.2, 5.6, 1.5, PAL.zloto) o:m(0, -2.9, 9, 2.3, .6, 1.8, f == 2 and PAP or f == 1 and DUCH or PAL.czer)
	o:m(0, -.5, 11.8, 6.8, 5.8, 4.8, c) o:m(0, -3.6, 12.2, 2.8, 1, 1.6, cj) for q = -1, 1, 2 do o:m(q * 1.7, -3.5, 13.8, 1.7, .4, 1.3, f > 0 and DUCH or PAL.zloto) o:m(q * 2.1, 0, 16.4, 2.1, 1.7, 3.2, c) o:m(q * 2.1, -.9, 16.6, 1, .3, 2, PAL.zlotoc) end o:m(0, -.4, 16.4, 1.6, 3.6, .7, PAL.zloto)
	return R.duszek(o, { prog = .5 })
end
-- szkielet drapieżnika na dwóch łapach. an: stoi 4, idzie 8, sklad 1, skok 1, bije 6, ryczy 2, tupie 2, ogon 4; ile = ile części (1-7)
local function gad(rot, an, f, k, G, ile)
	local m = R.model(rot, k)
	local s, bob, tul, gl, szcz, og, obr = 0, 0, 0, 0, 0, 0, 0
	ile = ile or 9
	if an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] og = ({ -5, 0, 5, 0 })[f + 1] szcz = 4
	elseif an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 1.1 og = s * 8 gl = s * 5 szcz = 8
	elseif an == "sklad" then bob, tul, gl, og, szcz = -1.8, 10, -8, 6, 10
	elseif an == "skok" then bob, tul, gl, szcz, s = 1.6, -14, 10, 34, 1
	elseif an == "bije" then tul, gl, szcz = ({ -8, -14, -17, 17, 13, 3 })[f + 1], ({ -10, -20, -24, 14, 10, 2 })[f + 1], ({ 18, 34, 42, 6, 0, 4 })[f + 1]
	elseif an == "ryczy" then tul, gl, szcz, og = -14, -20 + f * 8, f == 0 and 44 or 26, f * 8 - 4
	elseif an == "tupie" then s, tul, szcz = f == 0 and 1.5 or 0, f == 0 and -8 or 5, 14
	elseif an == "kopie" then s, tul, gl, szcz, og = f == 0 and 1.6 or -1.6, 16, -22, 20, f * 24 - 12 -- tyłem do kotka: wykopuje kości spod łap jak pies
	elseif an == "rzuca" then tul, gl, szcz, s = ({ -10, -22, 24 })[f + 1], ({ -8, -26, 20 })[f + 1], 30, f == 2 and 1 or 0
	elseif an == "maca" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 1.4 obr = sin(fa) * 14 og, tul = -s * 18, 8 -- biega bez głowy
	elseif an == "patrzy" then tul, gl, szcz, bob = -26, -34, 30 + f * 8, f * .4
	elseif an == "ogon" then obr, og, tul = ({ -34, 60, 150, 300 })[f + 1], ({ -10, 16, 18, 10 })[f + 1], 8 end
	if obr ~= 0 then m = m:at(0, 0, 0, obr) end
	if ile >= 1 then for q = -1, 1, 2 do
		local z = max(0, s * q) * 3
		m:m(q * 2.6, -s * q * 3 - 1, z, 2.8, 4.8, 1.3, PAP) for i = -1, 1 do m:m(q * 2.6 + i, -s * q * 3 - 3.8, z, .7, 1.4, .8, PAL.sylw) end
		m:m(q * 2.6, .9 - s * q * 2, z + 1.2, 1.6, 1.7, 3.8, K) m:m(q * 2.6, .4 - s * q, z * .6 + 4.6, 2.3, 3.4, 3.8, K) m:m(q * 2.6, -.8 - s * q, z * .6 + 4.4, 2.5, 1.6, 1.7, PAP)
	end end
	local b = m:at(0, 0, (8 + bob) * .1, 0, 1, tul)
	if ile >= 2 then b:m(0, 1.2, -1, 4.8, 4, 2.8, PAP) for i = 0, 4 do b:m(0, 1.4 - i * 1.9, 1.3 + i * .25, 2, 1.5, 2, PAP) b:m(0, 1.4 - i * 1.9, 3.1 + i * .25, .8, 1, 1.1, K) end end
	if ile >= 3 then for i = 1, 3 do local y, w = .6 - i * 1.9, 6 - i * .5 for q = -1, 1, 2 do b:m(q * w / 2, y, -2.4 + i * .3, .9, .9, 4.4, K) end b:m(0, y, -2.9 + i * .3, w, .9, .9, K) end end
	if ile >= 4 then
		local t = b:at(0, .3, .14, og, 1, -3)
		for i = 0, 6 do t:m(0, 1.1, -.9 + i * .1, 2 - i * .2, 1.7, 1.9 - i * .2, i % 2 == 0 and PAP or K) if i < 5 then t:m(0, 1.1, .9 - i * .05, .7, .9, .9, K) end t = t:at(0, .21, 0, og, 1, 3) end
	end
	if ile >= 5 then for q = -1, 1, 2 do local r = b:at(q * .26, -.6, -.06, 0, 1, an == "bije" and -50 or -24) r:m(0, 0, -2.6, .9, .9, 2.8, K) r:m(0, -.6, -3.4, 1, 1.8, .9, PAP) end end
	local n = b:at(0, -.74, .26, 0, 1, -gl * .3)
	if ile >= 6 then n:m(0, -.5, 0, 2, 2, 2, PAP) n:m(0, -1.6, 1.3, 1.9, 1.9, 2, K) end
	if ile >= 7 then
		Mu.czaszka(n:at(0, -.2, .3, 0, G, gl), szcz)
	end
	return R.duszek(m, { prog = .42 * k, hatch = k > 1.8 })
end
Mu.gad = gad
-- sterta kości, która jedzie po podłodze, zanim T-Rex znowu się złoży
function Mu.sterta(f)
	local o = R.model(f * 23, 2.2)
	for i = 0, 7 do local a = i * pi / 4 + f * .4 local b = o:at(cos(a) * .55, sin(a) * .55, .05 + (i + f) % 3 * .1, i * 47 + f * 30, 1, (i % 3 - 1) * 14) b:m(0, 0, 0, 6, 1.4, 1.4, i % 2 == 0 and K or PAP) for q = -1, 1, 2 do b:m(q * 3.2, 0, -.2, 1.6, 2.2, 1.8, PAP) end end
	o:m(0, 0, .4, 5, 5, 4, K) o:m(0, 0, 4.2, 2.4, 2.4, 1.6, DUCH)
	return R.duszek(o, { prog = .7 })
end
-- czaszka T-Rexa kłapie w locie, a żebra wyrastają z posadzki
local function czaszka(h, szcz, k)
	h:m(0, -.6, .9, 5.4, 4.6, 4.2, k or K) h:m(0, -4.8, .9, 4.4, 5, 2.9, k or K) h:m(0, -.4, 4.9, 3.6, 3.4, .8, PAP) h:m(0, -4.8, 3.7, 2.4, 4, .6, PAP)
	for q = -1, 1, 2 do h:m(q * 2.6, -1.5, 2.6, .7, 2.1, 1.8, INK) h:m(q * 2.8, -1.7, 3, .6, 1.1, 1, DUCH) h:m(q * 1.2, -7.3, 2.4, .9, .4, .9, INK) h:m(q * 1.6, -3, 3, 1.4, .4, 1.4, INK) h:m(q * 1.6, -3.3, 3.2, .8, .3, .9, DUCH) for i = 0, 2 do h:m(q * 1.9, -3.4 - i * 1.5, -.1, .7, .8, 1.2, PAP) end end
	for i = -1, 1 do h:m(i * 1.2, -7.2, -.1, .7, .6, 1.2, PAP) end
	local j = h:at(0, .02, .1, 0, 1, szcz) j:m(0, -3.8, -1.6, 4, 6.6, 1.3, k or K) j:m(0, .2, -1.2, 4.6, 1.4, 2.2, PAP) for q = -1, 1, 2 do for i = 0, 2 do j:m(q * 1.6, -3.2 - i * 1.5, -.4, .6, .7, 1, PAP) end end
end
Mu.czaszka = czaszka
function Mu.POC.rxczaszka(f) local o = R.model(f * 45, 4) czaszka(o:at(0, .25, .32), f % 2 == 0 and 40 or 6) return R.duszek(o, { prog = 1.2, hatch = true }) end
function Mu.POC.rxzebro(f)
	local o = R.model(f * 45 + 20, 1.9)
	for q = -1, 1, 2 do local b = o:at(q * .34, 0, 0, 0, 1, 0, q * 16) b:m(0, 0, 0, 1.8, 1.8, 7, K) local c = b:at(0, 0, .66, 0, 1, 0, -q * 34) c:m(0, 0, 0, 1.5, 1.5, 5, PAP) c:at(0, 0, .46, 0, 1, 0, -q * 26):m(0, 0, 0, 1, 1, 3, PAP) end
	for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 5, sin(a) * 3, 0, 2.4, 2.4, 1.4, i % 2 == 0 and PAL.skala or PAL.gzyms) end
	return R.duszek(o, { prog = .7 })
end
-- triceratops: stoi 4, idzie 8, celuje 2 (grzebie łapą), oglusz 2
function Mu.trice(rot, an, f)
	local m = R.model(rot, 1.75)
	local bob, gl, nog = 0, 0, {}
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi bob = abs(sin(fa)) gl = sin(fa) * 4 for i = 1, 4 do nog[i] = sin(fa + ({ 0, pi, pi, 0 })[i]) end
	elseif an == "celuje" then gl, bob = 16, -.5 nog[1] = f == 0 and 1 or -.6 else gl, bob = 24 - f * 10, -1 end
	for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local r = nog[i] or 0 m:m(q * 3, p * 3.8 - r * 2.2, max(0, r) * .9, 2, 2.2, 4.8, K) m:m(q * 3, p * 3.8 - r * 2.2 - .4, max(0, r) * .9, 2.8, 3.2, 1.3, PAP) end
	local b = m:at(0, 0, (4.6 + bob) * .1)
	for i = 0, 5 do b:m(0, 4.4 - i * 1.7, 4 + sin(i * .6) * .8, 2, 1.4, 1.9, PAP) end
	for i = 0, 3 do local w = 7.4 - abs(i - 1.4) * .8 for q = -1, 1, 2 do b:m(q * w / 2, 3 - i * 1.8, .2, .9, 1, 4.6, K) end b:m(0, 3 - i * 1.8, -.4, w, 1, .9, K) end
	local t = b:at(0, .5, .42, 0, 1, 18) for i = 0, 3 do t:m(0, 1 + i * 1.7, 0, 1.8 - i * .35, 1.5, 1.7 - i * .35, i % 2 == 0 and K or PAP) end
	local h = b:at(0, -.52, .3, 0, 1, gl)
	h:m(0, .4, .6, 10, 1.2, 7.4, K) h:m(0, .4, 8, 7, 1.2, 1.4, K) for i = -2, 2 do h:m(i * 2.3, .2, 8.4 - abs(i) * 1.1, 1.2, 1, 1.6, PAP) end for q = -1, 1, 2 do h:m(q * 2.7, -.4, 3.4, 2, .4, 2.6, INK) end
	h:m(0, -2.2, 0, 5.4, 4.6, 4, K) h:m(0, -5.4, -.4, 3.6, 3, 3, PAP) h:m(0, -7, -.8, 2.2, 1, 2, PAL.sylw) h:m(0, -5.6, 2.4, 1.2, 1.4, 2.4, PAP)
	for q = -1, 1, 2 do h:m(q * 2.5, -3.2, 1.7, .8, 1.5, 1.4, INK) h:m(q * 2.7, -3.4, 2, .6, .9, .9, DUCH) local r = h:at(q * .17, -.32, .42, 0, 1, -14) r:m(0, -2, 0, 1.6, 4, 1.6, PAP) r:m(0, -5, .2, 1, 2.6, 1, PAL.sylw) end
	return R.duszek(m, { prog = .7, hatch = true })
end
-- pterodaktyl: 0-3 macha, 4 szybuje, 5-6 siedzi
function Mu.ptak(rot, f)
	local o = R.model(rot, 1.4)
	local ziem = f > 4
	local b = o:at(0, 0, ziem and .3 or .2, 0, 1, f == 4 and 12 or ziem and (f == 5 and -4 or 12) or -4)
	for i = 0, 3 do b:m(0, 2.6 - i * 1.7, .8, 1.7, 1.4, 1.7, PAP) end for i = 0, 1 do for q = -1, 1, 2 do b:m(q * 1.6, 1 - i * 1.9, -.6, .8, .9, 2.6, K) end end
	local h = b:at(0, -.46, .16, 0, 1, ziem and 10 or -6) h:m(0, -.6, 0, 3, 3, 2.8, K) h:m(0, -4.4, .2, 1.5, 5.4, 1.2, PAL.sylw) h:m(0, 2, 2, 1.1, 4, 1.4, PAL.czerc) for q = -1, 1, 2 do h:m(q * 1.4, -1.2, 1.2, .5, 1.1, 1.1, DUCH) end
	for q = -1, 1, 2 do
		o:m(q * .9, 2.6, 0, .7, 1.8, ziem and 3 or 1.4, K)
		local w = b:at(q * .1, -.1, .2, ziem and q * -50 or 0, 1, 0, q * (ziem and 20 or f == 4 and -4 or ({ 36, 8, -30, 4 })[f + 1]))
		w:m(q * 3.4, -.6, 0, 6.8, 1.1, 1.1, K) w:m(q * 3.6, 1.6, .1, 6, 3.6, .5, PAL.fioletc)
		local v = w:at(q * .66, 0, 0, q * -14, 1, 0, q * (ziem and 60 or f == 4 and 6 or ({ 14, -12, -20, 18 })[f + 1])) v:m(q * 3.2, -.6, 0, 6.6, .9, .9, PAP) v:m(q * 2.6, 1, .1, 5, 2.4, .5, PAL.fioletc)
	end
	return R.duszek(o, { prog = .45 })
end
-- gniazda: gablota pełna hełmów, uchylony sarkofag, dinozaurze jaja
function Mu.gablota(f, z)
	local o = R.model(0, 1.35) local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	o:m(0, 0, 0, 20, 14, 5, PAL.gzyms) o:m(0, 0, 5, 21, 15, 1.4, PAL.krem) o:m(0, 0, 6.4, 17, 11, .8, PAL.czerc)
	for i = -1, 1 do o:m(i * 5.4 + d, 0, 7, 4.4, 4.4, 3.6, PAL.stal) o:m(i * 5.4 + d, -2.3, 8.4, 3.2, .3, 1, INK) o:m(i * 5.4 + d - .8, -2.5, 8.5, .8, .3, .8, DUCH) o:m(i * 5.4 + d + .8, -2.5, 8.5, .8, .3, .8, DUCH) o:m(i * 5.4 + d, .6, 10.6, .9, 3.4, 1.4, PAL.czer) end
	for q = -1, 1, 2 do for e = -1, 1, 2 do o:m(q * 9.2, e * 6.2, 6.4, 1.1, 1.1, 9, PAL.zlotoc) end end
	if z == 1 then o:m(0, 0, 15.2, 20, 14, 1, PAL.szybaj) for q = -1, 1 do o:m(q * 6, -6.9, 9, 1, .3, 4, PAL.oslonaj) end else for i = -1, 1 do o:at(i * .6, -.8, .02, i * 30):m(0, 0, 0, 3, 2, .5, PAL.szybaj) end o:m(-6, 4, 15.2, 7, 5, 1, PAL.szybaj) end
	return R.duszek(o, { prog = .5, hatch = true })
end
function Mu.sarkofag(f, z)
	local o = R.model(0, 1.35) local d = ({ 0, .6, 0, -.6 })[f % 4 + 1]
	o:m(0, 0, 0, 13, 22, 2, PAL.skora) o:m(0, 0, 2, 11.4, 20, 7, PAL.zlotoc) for i = -2, 2 do o:m(0, i * 4, 3, 11.8, 1.3, 5, i % 2 == 0 and PAL.niebc or PAL.czerc) end o:m(0, 0, 9, 9, 17.6, .4, INK)
	for q = -1, 1, 2 do o:m(q * 1.4 + d, -4, 8.8, 1.3, 1.2, 1.2, DUCH) end o:m(2, 3, 9, 3, 2.4, 1.6, PAL.guzik)
	local w = o:at(z == 2 and .9 or .42, d * .1, z == 2 and .3 or .96, 6 + d * 3, 1, 0, z == 2 and 52 or 12)
	w:m(0, 0, 0, 11.4, 20, 2.6, PAL.zloto) w:m(0, 5.6, 2.6, 6.6, 6.4, 2, PAL.zloto) w:m(0, 5, 4.4, 4.6, 4, .6, PAL.bury) for q = -1, 1, 2 do w:m(q * 2.4, 9, 2.6, 2, 2, 2, PAL.zloto) w:m(q * 1, 4.4, 5, .8, .8, .3, INK) end for i = 0, 2 do w:m(0, -1 - i * 3, 2.6, 7, 1.2, .5, ({ PAL.niebc, PAL.czerc, PAL.guzik })[i + 1]) end
	return R.duszek(o, { prog = .5, hatch = true })
end
function Mu.jaja(f, z)
	local o = R.model(0, 1.35) local d = ({ 0, .6, 0, -.6 })[f % 4 + 1]
	for i = 0, 9 do local a = i * pi / 5 o:at(cos(a) * .85, sin(a) * .75, 0, i * 36 + 90):m(0, 0, 0, 7, 4, 3 + i % 3, i % 2 == 0 and PAL.skora or PAL.pien) end o:m(0, 0, 0, 15, 13, 2.4, PAL.wieko)
	for i, q in { { -4, 2.4 }, { 4, 2.6 }, { 0, -2.6 }, { 0, 5 } } do
		local pek = z == 2 and i < 3
		local b = o:at(q[1] * .1 + (i % 2 * 2 - 1) * d * .06, q[2] * .1, .22, i * 40, 1, d * 5)
		b:m(0, 0, 0, 5.4, 5.4, pek and 3 or 4.4, PAP) if not pek then b:m(0, 0, 4.4, 3.8, 3.8, 2, PAP) b:m(1.6, -2.6, 2, 1.4, .5, 1.4, PAL.zielj) b:m(-1.4, -2.6, 3.4, 1, .5, 1, PAL.zielj) else b:m(0, 0, 3, 3.6, 3.6, .3, INK) b:m(0, -.6, 3, 1.4, 1, 1.2, DUCH) end
	end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- trumna, z której wychodzi Purramses; f = 0 zamknięta, 1 świeci, 2 otwarta
function Mu.trumna(f)
	local o = R.model(45, 2.1)
	o:m(0, 1, 0, 11, 7, 1.6, PAL.skora) o:m(0, 1, 1.4, 9.4, 5, 15, PAL.zlotoc)
	if f == 2 then o:m(0, -1.6, 2.4, 7.4, .5, 13, INK) o:at(.62, -.1, .14, 58):m(0, 0, 0, 9, 1.6, 15, PAL.zloto)
	else
		o:m(0, -2, 1.6, 9, 1.6, 14.6, PAL.zloto) for i = 0, 3 do o:m(0, -2.9, 2.4 + i * 2, 6, .5, 1, ({ PAL.niebc, PAL.czerc, PAL.guzik, PAL.niebc })[i + 1]) end
		o:m(0, -3, 11, 5.4, .8, 4, PAL.bury) for q = -1, 1, 2 do o:m(q * 1.3, -3.5, 12.6, 1.2, .3, 1, f == 1 and DUCH or INK) o:m(q * 3.4, -2.6, 9.4, 1.4, 1, 6, PAL.niebc) o:m(q * 2.4, -1.6, 16, 2.2, 2, 2.4, PAL.zloto) end
	end
	return R.duszek(o, { prog = .6, hatch = true })
end
function Mu.bandaz(f) local o = R.model(f * 45, 1.2) o:m(0, 0, 4, 4, 4, 3.4, K) o:m(0, 0, 4.6, 4.3, 4.3, .8, PAL.sylw) o:m(0, 4, 4.6, 1.2, 5, 1.6, K) o:m(1, 7.4, 4.2, 1.1, 3, 1.5, PAL.sylw) return R.duszek(o, { prog = .5 }) end

-- ---------- lista ----------
-- tar = zasłania się tarczą: od przodu prawie nic nie boli (Be.blok)
Mu.T = {
	helm = { n = "HOPPY HELMET", hp = 78, exp = 24, zl = { 6, 11 }, r = .7, wys = 1.6, pas = 2.3, prog = 6, hoj = 1, od = 12, go = 18, re = .35, glos = { "rzmetal", .6, 1.5 }, panc = 25, zyw = 0, kol = { PAL.stal, PAL.stalj, PAL.czer } },
	ostrze = { n = "RESTLESS SWORD", hp = 92, exp = 30, zl = { 7, 12 }, r = .7, wys = 2.4, pas = 3.2, prog = 7, hoj = 1, od = 16, go = 29, re = .3, glos = { "rzmiecz", .7, 1.2 }, odr = .5, panc = 30, zyw = 5, kol = { PAL.stalj, PAL.zloto, PAL.czerc } },
	zbroja = { n = "HOLLOW KNIGHT-CAT", hp = 330, exp = 60, zl = { 14, 24 }, r = 1.05, wys = 3.2, pas = 4.4, prog = 11, hoj = 2, od = 10, go = 20, re = .7, glos = { "rzmetal", 1, .8 }, odr = .15, panc = 35, zyw = 5, dud = true, tar = true, kol = { PAL.stal, PAL.stalj, PAL.nieb, PAL.zlotoc } },
	skarab = { n = "TOMB SCARAB", hp = 58, exp = 20, zl = { 5, 9 }, r = .65, wys = 1, pas = 1.8, prog = 6, hoj = 1, od = 14, go = 21, re = .15, glos = { "osc", .8, .8 }, panc = 20, zyw = 0, kol = { PAL.guzik, PAL.rzad5, PAL.zloto } },
	idol = { n = "CAT IDOL", hp = 170, exp = 44, zl = { 12, 20 }, r = .85, wys = 2.6, pas = 3.6, prog = 9, hoj = 2, od = 18, go = 20, re = .4, glos = { "wezel", .7, .7 }, odr = .1, panc = 30, zyw = 15, dud = true, kol = { PAL.czarnyp, PAL.zloto, PAL.zlotoc } },
	mumia = { n = "SLEEPY MUMMY", hp = 260, exp = 54, zl = { 13, 22 }, r = .95, wys = 2.6, pas = 3.6, prog = 9, hoj = 2, od = 9, go = 42, re = .9, glos = { "szmata", 1, .7 }, odr = .4, zyw = 10, kol = { PAL.krem, PAL.sylw, PAL.papier } },
	raptorek = { n = "BONE HATCHLING", hp = 62, exp = 22, zl = { 5, 9 }, r = .65, wys = 1.4, pas = 2.1, prog = 6, hoj = 1, od = 15, go = 22, re = .15, glos = { "pisk", .5, 1.8 }, kol = { PAL.krem, PAL.papier, PAL.sylw } },
	raptor = { n = "BONE RAPTOR", hp = 185, exp = 50, zl = { 12, 20 }, r = .95, wys = 2.2, pas = 3.2, prog = 9, hoj = 2, od = 22, go = 36, re = .2, glos = { "pisk", .9, .75 }, odr = .5, zyw = 5, kol = { PAL.krem, PAL.papier, PAL.sylw } },
	trice = { n = "TRICERA-BONES", hp = 390, exp = 74, zl = { 18, 28 }, r = 1.25, wys = 2.6, pas = 3.8, prog = 12, hoj = 2, od = 12, go = 31, re = .6, glos = { "cialo", .9, .6 }, odr = .08, panc = 30, zyw = 10, dud = true, kol = { PAL.krem, PAL.papier, PAL.sylw } },
	ptak = { n = "PTERO-CLACKER", hp = 105, exp = 38, zl = { 8, 14 }, r = .8, wys = 1.6, pas = 2.4, prog = 7, hoj = 1, od = 20, go = 27, re = .3, glos = { "pisk", .6, .6 }, odr = .5, kol = { PAL.krem, PAL.fioletc, PAL.papier } },
	gablota = { n = "HAUNTED CASE", hp = 480, exp = 84, zl = { 22, 36 }, r = 1.5, wys = 2.2, pas = 3.4, prog = 99, hoj = 2, od = 14, go = 15, re = 0, odr = 0, stoi = true, dud = true, rodzi = "helm", kon = "DISPLAY CLOSED", kol = { PAL.szybaj, PAL.stal, PAL.gzyms, PAL.zlotoc } },
	sarkofag = { n = "OPEN SARCOPHAGUS", hp = 520, exp = 90, zl = { 24, 38 }, r = 1.5, wys = 2, pas = 3.2, prog = 99, hoj = 2, od = 13, go = 14, re = 0, odr = 0, stoi = true, dud = true, rodzi = "skarab", kon = "LID SHUT", kol = { PAL.zloto, PAL.zlotoc, PAL.niebc } },
	jaja = { n = "FOSSIL NEST", hp = 560, exp = 96, zl = { 26, 40 }, r = 1.4, wys = 1.6, pas = 2.8, prog = 99, hoj = 2, od = 17, go = 18, re = 0, odr = 0, stoi = true, dud = true, rodzi = "raptorek", kon = "NO MORE EGGS", kol = { PAL.papier, PAL.krem, PAL.skora } },
	clanks = { n = "SIR CLANKS", hp = 13500, exp = 90, zl = { 130, 170 }, r = 1.6, wys = 5, pas = 7.4, prog = 28, hoj = 6, od = 26, odr = .02, panc = 40, zyw = 25, boss = true, dud = true, tar = true, kol = { PAL.skala, PAL.stalj, PAL.czer, PAL.zloto } },
	faraon = { n = "PURRAMSES", hp = 14500, exp = 95, zl = { 140, 190 }, r = 1.4, wys = 5, pas = 7.6, prog = 28, hoj = 6, od = 26, odr = .02, panc = 25, zyw = 30, boss = true, dud = true, kol = { PAL.krem, PAL.zloto, PAL.niebc, PAL.sylw } },
	trex = { n = "BONEZILLA REX", druga = "trex2", hp = 13000, exp = 110, zl = { 190, 250 }, r = 2, wys = 5, pas = 6.6, prog = 32, hoj = 6, od = 30, odr = .01, panc = 35, zyw = 20, boss = true, dud = true, kol = { PAL.krem, PAL.papier, PAL.sylw, PAL.oslona } },
	trex2 = Rex.T,
}
Mu.RU.trex2 = Rex.RU

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = Mu.RU
function Mu.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, idz, gonKota, nowyStan, sila, los, zamach, sypnij = N.obrot, N.idz, N.gonKota, N.nowyStan, N.sila, N.los, N.zamach, N.sypnij
	local KOSC, ISK, PIA = { K, PAP, PAL.sylw }, { PAL.stalj, PAL.blyskj, PAL.zloto }, { PAL.piasek, PAL.pyl, PAL.sylw }
	local function gdzieKot(s) return G.wolne(kot.x + kot.vx * s, kot.y + kot.vy * s) end
	-- skok w zaznaczone miejsce
	local function susem(w, dt, dl, wys)
		local e = min(1, w.t / dl)
		w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * wys
		if e >= 1 then w.z = 0 return true end
		return false
	end
	-- rozpęd na wprost: 2 = wpadł na mur, 1 = koniec biegu
	local function szarza(w, dt, v, dl, a, b, moc)
		local x, y = w.x, w.y
		G.rusz(w, w.sx * v * dt, w.sy * v * dt) w.faza += dt * v * 1.5
		local d = sqrt((kot.x - w.x) ^ 2 + (kot.y - w.y) ^ 2)
		if not w.traf and d < w.r + .9 then w.traf = true G.boli(sila(w, a, b), w.sx, w.sy, moc, w) end
		if w.t > .06 and abs(w.x - x) + abs(w.y - y) < v * dt * .4 then return 2 end
		return w.t > dl and 1 or 0
	end
	local function rozped(w) nowyStan(w, "szarza") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("przewrot", .9, .8) end
	-- to, co spada z góry w zaznaczone koło
	local function spada(w, typ, X, Y, ro, dl, a, b, f)
		table.insert(N.poc, { typ = typ, x = X, y = Y, z = 14, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = dl, spad = 14 })
		Be.strefa(X, Y, ro, dl, sila(w, a, b), w, f)
	end
	-- małe gryzące: hełmy, skarabeusze, młode raptory; zyg = jak mocno kluczą
	local function maly(v, a, b, zyg, dzw)
		return function(w, dt, dx, dy, d, gon)
			w.t += dt
			if w.stan == "sklad" then
				obrot(w, G.kat(dx, dy), 280 * dt)
				if w.t > .36 then nowyStan(w, "gryzie") w.sx, w.sy = G.kier(w.rot) w.traf = false G.dzwiek("zryw", .3, 1.6) end
			elseif w.stan == "gryzie" then
				if w.t < .2 then G.rusz(w, w.sx * 13 * dt, w.sy * 13 * dt) end
				if not w.traf and d < 1.4 then w.traf = true G.boli(sila(w, a, b), dx / max(d, .1), dy / max(d, .1), 6, w) end
				if w.t > .42 then nowyStan(w, "stoi") w.odp = los(.4, .9) end
			elseif gon then
				w.odp = max(0, (w.odp or 0) - dt)
				if d < 2.6 and w.odp <= 0 then nowyStan(w, "sklad") return end
				obrot(w, G.kat(dx, dy), 420 * dt)
				if d > 1.8 then w.stan = "idzie" local q = sin(G.czas() * 2.4 + w.x * 3 + w.y) * zyg gonKota(w, dx - dy * q, dy + dx * q, v, dt) if g:NextNumber() < dt * .5 then G.dzwiek(dzw, .25, 1.5) end else w.stan = "stoi" end
			else return true end
		end
	end
	RU.helm, RU.skarab, RU.raptorek = maly(6.2, 10, 14, .3, "krok"), maly(6.8, 9, 13, 1.1, "krok"), maly(7.3, 9, 12, .6, "pisk")
	RU.gablota, RU.sarkofag, RU.jaja = N.gniazdo, N.gniazdo, N.gniazdo
	-- latający miecz: krąży, mierzy (widać tor), leci jak strzała i wbija się w posadzkę
	function RU.ostrze(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "celuje" then
			w.z = max(.1, w.z - dt * 2)
			if w.t < .5 then obrot(w, G.kat(dx, dy), 380 * dt) end
			if w.t > .72 then rozped(w) end return
		elseif w.stan == "szarza" then
			local k = szarza(w, dt, 20, .62, 17, 23, 9)
			if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, .9, DUCH, 1) end
			if k > 0 then w.z = 0 nowyStan(w, "ziemia") G.dzwiek("uderzenie", .5, 1.7) sypnij(w.x, w.y, .5, 6, ISK) end return
		elseif w.stan == "ziemia" then if w.t > 1.6 then nowyStan(w, "stoi") w.odp = los(1, 1.8) end return end
		w.z = min(.9, w.z + dt * 3) + sin(G.czas() * 4 + w.faza) * .012
		if not gon then return true end
		w.odp = max(0, (w.odp or los(.4, 1.4)) - dt) w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
		local r, x, y = (d - 5) * .5, dx / max(d, .1), dy / max(d, .1)
		w.stan = "idzie" obrot(w, G.kat(dx, dy), 400 * dt) idz(w, x * r - y * w.str, y * r + x * w.str, 5, dt)
		if w.odp <= 0 and d < 9 then nowyStan(w, "celuje") G.dzwiek("pisk", .3, 1.8) end
	end
	-- pusta zbroja: idzie za tarczą; odsłania się, gdy pchnie halabardą
	function RU.zbroja(w, dt, dx, dy, d, gon)
		w.t += dt w.tar = w.stan ~= "bije" and w.stan ~= "oglusz"
		if w.stan == "bije" then
			if not w.bum then
				w.bum = true local x, y = G.kier(w.rot)
				for i = 1, 4 do Be.strefa(w.x + x * (.7 + i * 1.25), w.y + y * (.7 + i * 1.25), 1.05, .6 + i * .04, sila(w, 22, 29), w, function(X, Y) sypnij(X, Y, .6, 3, ISK) if i == 1 then G.dzwiek("uderzenie", .7, 1.2) end end) end
			end
			if w.t > 1 then w.bum = nil nowyStan(w, "oglusz") end
		elseif w.stan == "oglusz" then if w.t > 1.25 then nowyStan(w, "stoi") w.odp = .5 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .2) - dt)
			local r = obrot(w, G.kat(dx, dy), 135 * dt)
			if d < 4.6 and w.odp <= 0 and abs(r) < 22 then nowyStan(w, "bije") return end
			if d > 2.8 then w.stan = "idzie" gonKota(w, dx, dy, 3.3, dt) else w.stan = "stoi" end
		end
	end
	-- posążek: sunie na dystans, strzela promieniem z klejnotu i znika, gdy podejść za blisko
	function RU.idol(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "mierzy" then
			if w.t > 1.35 then nowyStan(w, "stoi") w.odp = los(1.3, 2.2) end return
		end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt) w.mig = max(0, (w.mig or 0) - dt)
		obrot(w, G.kat(dx, dy), 360 * dt)
		if d < 3 and w.mig <= 0 then
			w.mig = 5 sypnij(w.x, w.y, .8, 12, { DUCH, PAL.czarnyp, PAL.zloto }) G.dzwiek("zryw", .7, 1.5)
			local a = los(0, 2 * pi) w.x, w.y = G.wolne(kot.x + cos(a) * 6.5, kot.y + sin(a) * 6.5) sypnij(w.x, w.y, .8, 12, { DUCH, PAL.czarnyp, PAL.zloto }) return
		end
		if w.odp <= 0 and d < 12 then
			nowyStan(w, "mierzy") local x, y = kot.x + kot.vx * .5 - w.x, kot.y + kot.vy * .5 - w.y w.rot = G.kat(x, y) G.dzwiek("wezel", .8, .7)
			Be.promien({ x = w.x, y = w.y, a = math.atan2(y, x), da = 0, od = .9, za = 15, uprz = .85, dl = .35, sz = .75, dmg = sila(w, 19, 25), kto = w }) return
		end
		w.stan = "stoi" if d < 5 then idz(w, -dx, -dy, 2.6, dt) elseif d > 9 then gonKota(w, dx, dy, 3, dt) end
	end
	-- mumia: człapie, wali z góry, a z daleka rzuca bandażem, który plącze łapy; z rozbitej wyłażą skarabeusze
	local function bandaz(w, a, v)
		table.insert(N.poc, { typ = "bandaz", x = w.x + cos(a) * (w.r + .3), y = w.y + sin(a) * (w.r + .3), z = 1.4, vx = cos(a) * v, vy = sin(a) * v, t = 0, dl = 16 / v, dmg = sila(w, 13, 18), kto = w, ef = "lep" })
	end
	function RU.mumia(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "bije" then if zamach(w, dt, .62, .4, 2.1, 1.7, 21, 28, 3) then nowyStan(w, "stoi") w.odp = .5 end
		elseif w.stan == "rzuca" then
			obrot(w, G.kat(dx, dy), 200 * dt)
			if w.t > .5 and not w.rzu then w.rzu = true bandaz(w, math.atan2(dy, dx), 11) G.dzwiek("zryw", .5, 1.2) end
			if w.t > .9 then w.rzu = nil nowyStan(w, "stoi") w.rz = los(3, 4.5) end
		else
			if not gon then return true end
			w.odp, w.rz = max(0, (w.odp or 0) - dt), max(0, (w.rz or los(.5, 2)) - dt)
			local r = obrot(w, G.kat(dx, dy), 200 * dt)
			if d < 2.7 and w.odp <= 0 and abs(r) < 45 then nowyStan(w, "bije") return end
			if d > 4 and d < 11 and w.rz <= 0 then nowyStan(w, "rzuca") return end
			if d > 2 then w.stan = "idzie" gonKota(w, dx, dy, 3.3, dt) else w.stan = "stoi" end
		end
	end
	-- raptor: zabiega z boku i skacze; najgroźniejszy w parze
	function RU.raptor(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "sklad" then
			obrot(w, G.kat(w.cx - w.x, w.cy - w.y), 600 * dt)
			if w.t > .42 then nowyStan(w, "skok") w.x0, w.y0 = w.x, w.y G.dzwiek("pisk", .5, .8) end
		elseif w.stan == "skok" then if susem(w, dt, .36, 1.3) then nowyStan(w, d < 2.6 and "bije" or "stoi") w.odp = los(1, 1.7) end
		elseif w.stan == "bije" then if zamach(w, dt, .4, .3, 1.6, 1.6, 17, 23, 1.5) then nowyStan(w, "stoi") w.odp = .5 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or los(.2, .8)) - dt) w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
			local r = obrot(w, G.kat(dx, dy), 420 * dt)
			if w.odp <= 0 and d < 2.5 and abs(r) < 50 then nowyStan(w, "bije") return end
			if w.odp <= 0 and d > 3 and d < 8 then
				nowyStan(w, "sklad") w.cx, w.cy = gdzieKot(.35)
				Be.strefa(w.cx, w.cy, 1.6, .78, sila(w, 20, 27), w, function(X, Y) sypnij(X, Y, 1, 8, KOSC) G.wstrzas(1.5) end) return
			end
			if d > 2 then w.stan = "idzie" local q = d > 4 and .75 * w.str or .2 * w.str gonKota(w, dx - dy * q, dy + dx * q, 7, dt) else w.stan = "stoi" end
		end
	end
	-- triceratops: taranuje; gdy wpadnie na mur, przez chwilę kręci mu się w głowie
	function RU.trice(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "celuje" then
			if w.t < .5 then obrot(w, G.kat(dx, dy), 300 * dt) end
			if g:NextNumber() < dt * 14 then G.kostka(w.x, w.y, .1, PIA[g:NextInteger(1, 3)], 3) end
			if w.t > .85 then rozped(w) end
		elseif w.stan == "szarza" then
			local k = szarza(w, dt, 15, 1.2, 28, 36, 18)
			if k == 2 then G.wstrzas(5) G.dzwiek("wielkie", .6, 1.2) sypnij(w.x, w.y, 1.4, 14, KOSC, 6) nowyStan(w, "oglusz") elseif k == 1 then nowyStan(w, "stoi") w.odp = los(.8, 1.4) end
		elseif w.stan == "oglusz" then if w.t > 2 then nowyStan(w, "stoi") w.odp = .5 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .4) - dt)
			obrot(w, G.kat(dx, dy), 220 * dt)
			if w.odp <= 0 and d < 10 then nowyStan(w, "celuje") return end
			if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, 3.8, dt) else w.stan = "stoi" end
		end
	end
	-- pterodaktyl: przelatuje nad kotkiem i zrzuca kości, a potem przysiada odpocząć
	function RU.ptak(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "nalot" then
			w.x += w.sx * 10.5 * dt w.y += w.sy * 10.5 * dt w.z = 3
			w.zrz = (w.zrz or 0) - dt
			if w.zrz <= 0 then
				w.zrz = .2 local X, Y = G.wolne(w.x, w.y)
				if (X - w.x) ^ 2 + (Y - w.y) ^ 2 < 1 then table.insert(N.poc, { typ = "kosc", x = X, y = Y, z = 3, X0 = X, Y0 = Y, X = X, Y = Y, t = 0, dl = .62, spad = 3 }) Be.strefa(X, Y, 1.3, .62, sila(w, 17, 23), w, function(a, b) sypnij(a, b, .8, 5, KOSC) G.dzwiek("uderzenie", .3, 1.6) end) end
			end
			if w.t > 1.15 then w.x, w.y = G.wolne(w.x, w.y) nowyStan(w, "ziemia") end
			return
		elseif w.stan == "ziemia" then w.z = max(0, w.z - dt * 9) if w.t > 1.9 then nowyStan(w, "leci") w.odp = los(1, 2) end return end
		w.stan = "leci" w.z = min(2.6, w.z + dt * 5) + sin(G.czas() * 4 + w.faza) * .015
		if not gon then return true end
		w.odp = max(0, (w.odp or los(.6, 1.6)) - dt) w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
		local r, x, y = (d - 6) * .5, dx / max(d, .1), dy / max(d, .1)
		local vx, vy = x * r - y * w.str, y * r + x * w.str
		w.rot = G.kat(vx, vy) idz(w, vx, vy, 5.6, dt)
		if w.odp <= 0 and d < 9 then nowyStan(w, "nalot") w.sx, w.sy = x, y w.rot = G.kat(x, y) w.zrz = .1 G.dzwiek("pisk", .6, .7) end
	end

	-- ---------- bossowie ----------
	-- każdy atak to osobny stan i funkcja A[stan](w, dt, dx, dy, d, fa); koniec(w) wraca do krążenia
	local poc = N.poc
	local cP = R.u32(R.hx(PAL.piasek))
	local function faza(w) return w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3 end
	local function czysc(w) w.bum, w.ile_, w.seria, w.rzu, w.cel, w.nrk = nil, nil, nil, nil, nil, nil end
	local function stan(w, st) czysc(w) nowyStan(w, st) end
	local function koniec(w, odp) stan(w, "stoi") w.odp = odp end
	local function ogl(w, ile) stan(w, "oglusz") w.odd = ile end
	-- ile klocków wolnego miejsca od punktu w daną stronę; punkt oddalony o r w kierunku a
	local function brzeg(x, y, a, za) local u, v = G.kier(a) local n = 0 while n < za and not G.wysokie(x + u * (n + .8), y + v * (n + .8)) do n += .4 end return n end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	-- wypad: w ciągu ile sekund przesuwa się o r w stronę, w którą patrzy, ale nie przez ścianę
	local function wypad(w, r) w.x0, w.y0 = w.x, w.y w.cx, w.cy = G.wolne(w2(w.x, w.y, w.rot, max(0, min(r, brzeg(w.x, w.y, w.rot, r + 1) - .6)))) end
	local function sunie(w, t, ile) local e = min(1, max(0, t / ile)) w.x, w.y = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e end
	-- los z wagami { stan, waga, ... }, nigdy dwa razy z rzędu to samo
	local function losuj(w, l)
		local suma = 0
		for i = 1, #l, 2 do if l[i] ~= w.ost then suma += l[i + 1] end end
		local q = los(0, suma)
		for i = 1, #l, 2 do if l[i] ~= w.ost then q -= l[i + 1] if q <= 0 then w.ost = l[i] return l[i] end end end
		return l[1]
	end
	local H = { faza = faza, czysc = czysc, stan = stan, koniec = koniec, ogl = ogl, brzeg = brzeg, w2 = w2, wypad = wypad, sunie = sunie, losuj = losuj, spada = spada, KOSC = KOSC, gdzieKot = gdzieKot }

	-- Sir Clanks: szermierz za tarczą. Fechtuje, czeka z kontrą, rozlatuje się na części, jeździ na drewnianym koniku i zwołuje miecze z gablot
	local A = {}
	local SER = { { "ckpch", "ckpch", "ckciea" }, { "ckpch", "ckpch", "ckciea", "ckcieb" }, { "ckpch", "ckciea", "ckpch", "ckcieb", "ckgora" } }
	local function dalejC(w, fa)
		local n = (w.nrk or 1) + 1
		local st = SER[fa][n]
		if not st then ogl(w, ({ 1.3, 1.15, 1 })[fa]) return end
		stan(w, st) w.nrk = n
	end
	function A.ckpch(w, dt, dx, dy, d, fa) -- sztych: wąski, szybki, z wypadem
		if not w.bum then
			w.bum = true w.rot = G.kat(dx, dy) wypad(w, min(2.4, max(0, d - 3.4)))
			Be.pas(w.x, w.y, w.rot, min(8.4, 6 + max(0, d - 3.4)), 1, .46, sila(w, 27, 34), w, function(X, Y) G.dzwiek("rzmiecz", .8, 1.3) local x, y = w2(X, Y, w.rot, 5) sypnij(x, y, .5, 5, ISK) end, { od = .8 })
		end
		if w.t > .4 then sunie(w, w.t - .4, .1) end
		if w.t > .74 then dalejC(w, fa) end
	end
	function A.ckciea(w, dt, dx, dy, d, fa) -- cięcie na odlew: łapie tych, którzy uciekli w bok przed sztychem
		if not w.bum then
			w.bum = true w.rot = G.kat(dx, dy) wypad(w, min(2, max(0, d - 3.6)))
			Be.stozek(w.cx, w.cy, w.rot, 74, 5.8, .62, sila(w, 33, 41), w, function(X, Y) G.dzwiek("rzmiecz", 1, .75) G.dzwiek("zryw", .7, .7) G.wstrzas(2.5) for i = -2, 2 do local x, y = w2(X, Y, w.rot + i * 32, 4.6) sypnij(x, y, .4, 2, ISK) end end)
		end
		sunie(w, w.t, .45)
		if w.t > .95 then dalejC(w, fa) end
	end
	A.ckcieb = A.ckciea
	function A.ckgora(w, dt, dx, dy, d, fa) -- oburącz znad głowy: trzyma raz krócej, raz dłużej, a posadzka pęka przed nim
		if not w.bum then
			w.cel = w.cel or los(.8, 1.35)
			obrot(w, G.kat(dx, dy), 230 * dt)
			if d > 5 then gonKota(w, dx, dy, 2.6, dt) end
			if w.t > w.cel then
				w.bum = true w.t = 0 G.dzwiek("wezel", .8, .6)
				Be.pas(w.x, w.y, w.rot, 7, 1.5, .48, sila(w, 42, 51), w, function(X, Y)
					G.wstrzas(7) G.dzwiek("wielkie", .9, 1.1) local x, y = w2(X, Y, w.rot, 5) sypnij(x, y, 1.4, 16, ISK, 7)
					for i = 1, 6 do local a, b = w2(X, Y, w.rot + (i % 2 * 2 - 1) * 5, 6.4 + i * 1.9) if G.wysokie(a, b) then break end Be.strefa(a, b, 1.3, .2 + i * .08, sila(w, 22, 28), w, function(q, e) sypnij(q, e, .8, 4, ISK) end) end
				end)
			end
		elseif w.t > .7 then ogl(w, 1.5) end
	end
	-- garda: kto uderzy w tarczę, ten dostaje kontrę; warto obejść albo przeczekać
	function A.ckblok(w, dt, dx, dy, d, fa)
		local r = obrot(w, G.kat(dx, dy), 150 * dt)
		if d > 3.4 then gonKota(w, dx, dy, 2, dt) end
		local hp = w.rzu or w.hp w.rzu = w.hp
		if w.t > .35 and d < 7 and abs(r) < 60 and (w.tarT and G.czas() - w.tarT < .1 or hp - w.hp > w.mhp * .01) then stan(w, "ckkontra") w.rot = G.kat(dx, dy) G.dzwiek("blokd", 1, 1.2) G.krag(w.x, w.y, 2.4, .25)
		elseif w.t > 1.9 then stan(w, "ckciea") w.nrk = 9 end
	end
	function A.ckkontra(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true wypad(w, 1.6) Be.stozek(w.x, w.y, w.rot, 38, 7.4, .5, sila(w, 38, 47), w, function(X, Y) G.dzwiek("rzmiecz", 1, 1) G.wstrzas(4) local x, y = w2(X, Y, w.rot, 5) sypnij(x, y, 1, 10, ISK, 7) end) end
		if w.t > .44 then sunie(w, w.t - .44, .1) end
		if w.t > .9 then ogl(w, 1.1) end
	end
	-- pojedynek: wsiada na konika i pędzi z mieczem jak z kopią, od ściany do ściany
	function A.ckdosiad(w, dt, dx, dy, d, fa)
		if w.t < .5 then obrot(w, G.kat(dx, dy), 420 * dt)
		elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, brzeg(w.x, w.y, w.rot, 34) + 1, 1.7, .5, 0, w) end
		if w.t > 1 then local n = w.szcz stan(w, "ckkon") w.szcz = n w.sx, w.sy = G.kier(w.rot) w.traf = false end
	end
	function A.ckkon(w, dt, dx, dy, d, fa)
		if szarza(w, dt, 18 + fa, 2.6, 34, 43, 18) == 0 then
			local h = floor(w.faza / 5) if h ~= w.ile_ then w.ile_ = h G.dzwiek("krok", 3, .7) sypnij(w.x, w.y, .7, 3, ISK, 4) end
			return
		end
		w.szcz = (w.szcz or 1) - 1
		G.wstrzas(6) G.dzwiek("wielkie", .7, 1.2) sypnij(w.x, w.y, 1.6, 14, ISK, 7)
		if w.szcz > 0 then stan(w, "ckdosiad") w.t = .12 else G.dzwiek("rozpad", .8, 1.2) sypnij(w.x, w.y, 1.4, 14, { PAL.pien, PAP, PAL.czer }, 8) ogl(w, 1.8) end
	end
	-- rzut tarczą, która odbija się od ścian; bez niej jest szybszy, ale nic go nie zasłania
	function A.rzut(w, dt, dx, dy, d, fa)
		obrot(w, G.kat(dx, dy), 300 * dt)
		if w.t > .75 and not w.bez then
			w.bez = true local a = math.atan2(dy, dx) local v = 10 + fa
			table.insert(poc, { typ = "dysk", x = w.x + cos(a) * 2, y = w.y + sin(a) * 2, z = .2, vx = cos(a) * v, vy = sin(a) * v, t = 0, dl = 7 + fa, dmg = sila(w, 22, 30), kto = w, odb = true, r = 1.4 }) G.dzwiek("zryw", 1, .7)
		end
		if w.t > 1.15 then koniec(w, .2) end
	end
	-- miecze spadają rzędami przez całą salę; w każdym rzędzie jest przerwa
	function A.deszcz(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		local n = 5 + fa
		if w.ile_ < n and w.t > .5 + w.ile_ * .42 then
			w.a_ = w.ile_ == 0 and g:NextInteger(0, 1) or w.a_
			local o, luka = (w.ile_ - (n - 1) / 2) * 4, g:NextInteger(-2, 2) w.ile_ += 1
			for i = -3, 3 do if i ~= luka and i ~= luka + 1 then
				local X, Y = w.dx + (w.a_ == 0 and o or i * 4.4), w.dy + (w.a_ == 0 and i * 4.4 or o)
				local a, b = G.wolne(X, Y)
				if (a - X) ^ 2 + (b - Y) ^ 2 < 1 then spada(w, "mieczS", X, Y, 1.9, 1, 26, 34, function(q, e) sypnij(q, e, 1, 6, ISK) if i == -3 or i == 3 then G.dzwiek("uderzenie", .5, 1.5) G.wstrzas(2) end end) end
			end end
		end
		if w.t > .5 + n * .42 + .6 then ogl(w, 1.2) end
	end
	-- magnes: miecze wbijają się wokół kotka, a potem wszystkie naraz wracają prosto do właściciela
	function A.ckmagnes(w, dt, dx, dy, d, fa)
		local n = 5 + fa
		w.ile_ = w.ile_ or 0
		if w.ile_ < n and w.t > .35 + w.ile_ * .13 then
			w.ile_ += 1 w.mie = w.ile_ == 1 and {} or w.mie
			local X, Y = G.wolne(w2(kot.x, kot.y, w.ile_ * 360 / n + los(-14, 14), w.ile_ % 2 == 0 and 4 or 7))
			table.insert(w.mie, { X, Y })
			local dl = 1.75 + (n - w.ile_) * .13
			spada(w, "mieczS", X, Y, 1.5, .7, 18, 24, function(q, e) sypnij(q, e, .7, 5, ISK) G.dzwiek("uderzenie", .4, 1.6) table.insert(poc, { typ = "ckwbity", x = q, y = e, z = 0, t = 0, dl = dl - .7, stoi = true, kto = w, fr = function() return 0 end }) end)
		end
		if w.ile_ >= n and not w.bum and w.t > .35 + n * .13 + .85 then
			w.bum = true G.dzwiek("chaos", .7, 1.4) G.krag(w.x, w.y, 4, .5)
			for i, q in w.mie do
				local x, y = w.x - q[1], w.y - q[2]
				local r = sqrt(x * x + y * y)
				if r > 2.4 then Be.pas(q[1], q[2], G.kat(x, y), r - 1, .85, .8, sila(w, 26, 33), w, function(X, Y) table.insert(poc, { typ = "ckmiecz", x = X, y = Y, z = .6, vx = x / r * 30, vy = y / r * 30, t = 0, dl = (r - 1) / 30, dmg = 0, r = .1, przez = true, kto = w }) if i == 1 then G.dzwiek("rzmiecz", 1, 1.2) G.dzwiek("rzmetal", .9, 1) end end) end
			end
		end
		if w.bum and w.t > .35 + n * .13 + 1.9 then G.wstrzas(3) sypnij(w.x, w.y, 1.2, 16, ISK, 7) ogl(w, 1.1) end
	end
	-- zbroja się rozlatuje: części same skaczą na kotka, a potem składają się tam, gdzie stoi
	function A.ckrozpad(w, dt, dx, dy, d, fa)
		if w.t > .55 then stan(w, "cklata") w.pod = true G.dzwiek("rozpad", 1, 1.2) G.wstrzas(4) sypnij(w.x, w.y, 1.4, 18, ISK, 8) end
	end
	local CZ = { 2, 4, 3, 2, 4, 1 }
	function A.cklata(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		if w.ile_ < 6 and w.t > .1 + w.ile_ * .3 then
			w.ile_ += 1 w.mie = w.ile_ == 1 and {} or w.mie
			local X, Y = gdzieKot(.45)
			if w.ile_ % 3 == 0 then X, Y = G.wolne(w2(X, Y, los(0, 360), 2.8)) end
			local typ, dl = "ckcz" .. CZ[w.ile_], (6 - w.ile_) * .3 + .75
			table.insert(poc, { typ = typ, x = w.x, y = w.y, z = 2, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .8, kto = w })
			table.insert(w.mie, { X, Y, typ })
			Be.strefa(X, Y, CZ[w.ile_] == 3 and 2.3 or 1.7, .8, sila(w, 22, 29), w, function(x, y) sypnij(x, y, 1, 7, ISK) G.dzwiek("rzmetal", .7, .9) G.wstrzas(2) table.insert(poc, { typ = typ, x = x, y = y, z = 0, t = 0, dl = dl, stoi = true, kto = w, fr = function() return 1 end }) end)
			G.dzwiek("zryw", .5, 1.1)
		end
		if w.ile_ >= 6 and not w.bum and w.t > 2.4 then
			w.bum = true w.t = 0 w.x, w.y = gdzieKot(.3)
			Be.strefa(w.x, w.y, 3.4, 1, sila(w, 34, 42), w, function(X, Y) sypnij(X, Y, 2, 22, ISK, 8) G.wstrzas(6) G.dzwiek("wielkie", .8, 1.2) end)
			for _, q in w.mie do table.insert(poc, { typ = q[3], x = q[1], y = q[2], z = 0, X0 = q[1], Y0 = q[2], X = w.x, Y = w.y, t = -.05, dl = .95, kto = w }) end
		elseif w.bum and w.t > .95 then w.pod = nil stan(w, "ckskl") w.rot = G.kat(dx, dy) end
	end
	function A.ckskl(w) if w.t > .7 then ogl(w, 1) end end
	-- zmiana fazy: wali mieczem w tarczę i budzi hełmy
	function A.ryczy(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		if w.ile_ < 3 and w.t > .2 + w.ile_ * .28 then w.ile_ += 1 G.dzwiek("blokd", 1, .8 + w.ile_ * .1) G.wstrzas(2 + w.ile_) sypnij(w.x, w.y, 1, 6, ISK) end
		if w.t > .8 and w.wol then w.wol = nil N.przywolaj(w, 2 + fa, "helm") N.przywolaj(w, fa - 1, "ostrze") end
		if w.t > 1.3 then koniec(w, .3) end
	end
	function A.oglusz(w) if w.t > (w.odd or 1.2) then koniec(w, .3) end end
	local TAR = { stoi = true, idzie = true, ckblok = true, ckdosiad = true, ckkon = true }
	function RU.clanks(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = faza(w)
		w.tar = not w.bez and TAR[w.stan] == true
		if fa ~= (w.fazaB or 1) and not w.pod then w.fazaB = fa stan(w, "ryczy") w.wol = fa return end
		if A[w.stan] then A[w.stan](w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .6) - dt)
		local r = obrot(w, G.kat(dx, dy), (w.bez and 260 or 170) * dt)
		if w.odp <= 0 and (d > 5.5 or abs(r) < 50) then
			local ta = not w.bez
			local n = d < 6.5 and losuj(w, { "ckpch", 5, "ckblok", ta and 3 or 0, "ckgora", ta and 1.5 or 4, "ckrozpad", 1.5, "ckmagnes", 1, "deszcz", fa > 1 and 1 or 0 })
				or losuj(w, { "ckdosiad", 4, "rzut", ta and fa > 1 and 3 or 0, "ckrozpad", 2, "ckmagnes", 2, "deszcz", fa > 1 and 2 or 0 })
			stan(w, n) w.szcz = fa
			return
		end
		if d > 3.8 then w.stan = "idzie" gonKota(w, dx, dy, (w.bez and 4.8 or 3.7) + fa * .3, dt) else w.stan = "stoi" end
	end

	-- Purramses: unosi się, zahacza laską, strzela bandażem jak biczem, kręci promieniami i przeskakuje między trumnami; po promieniach przysypia
	local function mig(w, x, y) sypnij(w.x, w.y, 1.2, 16, PIA, 6) w.x, w.y = G.wolne(x, y) sypnij(w.x, w.y, 1.2, 16, PIA, 6) G.dzwiek("zryw", .9, .7) end
	local F = {}
	-- laska pasterza przyciąga kotka, a zaraz potem łapy klaszczą
	function F.frhak(w, dt, dx, dy, d, fa)
		if w.t < .25 then obrot(w, G.kat(dx, dy), 400 * dt)
		elseif not w.bum then
			w.bum = true
			Be.pas(w.x, w.y, w.rot, 9.5, 1.1, .5, sila(w, 16, 21), w, function(X, Y) G.dzwiek("zryw", .9, .7) local x, y = w2(X, Y, w.rot, 7) sypnij(x, y, .6, 6, PIA) Be.ciag(X, Y, 11, 11, .5, w) end)
		end
		if w.t > 1.25 then stan(w, "frklask") end
	end
	function F.frklask(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true w.rot = G.kat(dx, dy) Be.stozek(w.x, w.y, w.rot, 70, 5.2, .6, sila(w, 30, 38), w, function(X, Y) G.dzwiek("uderzenie", 1, .8) G.wstrzas(5) local x, y = w2(X, Y, w.rot, 2.4) sypnij(x, y, 1.4, 18, PIA, 8) end) end
		if w.t > 1.15 then koniec(w, .7 - fa * .1) end
	end
	-- bicz z bandaża zamiata wycinek po wycinku: trzeba się przeturlać pod nim albo uciekać przed nim
	function F.frbicz(w, dt, dx, dy, d, fa)
		local zam = fa > 1 and 2 or 1
		w.ile_ = w.ile_ or 0
		if w.ile_ < zam and w.t > .05 + w.ile_ * 1.05 then
			w.ile_ += 1
			if w.ile_ == 1 then w.rot = G.kat(dx, dy) end
			local str = w.ile_ == 1 and 1 or -1
			for i = 0, 5 do Be.stozek(w.x, w.y, w.rot + str * (-75 + i * 30), 15.5, 8.8, .6 + i * .085, sila(w, 24, 31), w, function(X, Y) local x, y = w2(X, Y, w.rot + str * (-75 + i * 30), 7.6) sypnij(x, y, .5, 3, PIA) if i == 0 then G.dzwiek("rzut", 1, .7) elseif i == 5 then G.dzwiek("strzal", .8, .7) end end, { od = 1 }) end
		end
		if w.t > .1 + zam * 1.05 + .25 then koniec(w, .5) end
	end
	function F.rzuca(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		obrot(w, G.kat(dx, dy), 260 * dt)
		if w.ile_ < 1 + fa and w.t > .45 + w.ile_ * .5 then
			w.ile_ += 1 local a = math.atan2(dy, dx) local n = w.ile_ % 2 == 0 and 2 or 1 + fa % 2
			for i = -n, n do bandaz(w, a + i * .3, 10 + fa) end G.dzwiek("zryw", .7, .9)
		end
		if w.t > .45 + (1 + fa) * .5 + .3 then koniec(w, .6) end
	end
	function F.promien(w, dt, dx, dy, d, fa)
		-- staje na środku i obraca krzyż promieni; trzeba iść razem z nimi
		if not w.cel then
			w.cel = true mig(w, w.dx, w.dy) local n, a0, str = 1 + fa, los(0, 6), g:NextInteger(0, 1) * 2 - 1
			for i = 1, n do Be.promien({ x = w.x, y = w.y, a = a0 + i * 2 * pi / n, da = str * (.75 + fa * .1), od = 1.6, za = 24, uprz = 1.1, dl = 4.2 + fa * .5, sz = .6, dmg = sila(w, 20, 27), kto = w }) end
		end
		if w.t > 5.5 + fa * .5 then stan(w, "frziewa") end
	end
	-- 3000 lat bez drzemki: ziewa i na chwilę zasypia
	function F.frziewa(w) if w.t > .7 then stan(w, "frspi") end end
	function F.frspi(w) if w.t > 1.5 then koniec(w, .3) end end
	function F.piasek(w, dt, dx, dy, d, fa)
		-- pierścień kół zaciska się wokół kotka: jedna luka
		w.ile_ = w.ile_ or 0
		if w.ile_ < fa and w.t > .4 + w.ile_ * 1.5 then
			w.ile_ += 1 local X, Y = gdzieKot(.2) local lu = g:NextInteger(0, 9)
			for i = 0, 9 do if i ~= lu and i ~= (lu + 1) % 10 then local a = i * pi / 5 local x, y = X + cos(a) * 4.4, Y + sin(a) * 4.4 Be.strefa(x, y, 1.6, .85, sila(w, 20, 27), w, function(q, e) sypnij(q, e, 1.1, 8, PIA, 7) end) end end
			Be.strefa(X, Y, 2.9, 1.45, sila(w, 28, 36), w, function(q, e) sypnij(q, e, 2, 24, PIA, 9) G.wstrzas(4) G.dzwiek("wielkie", .7, 1.2) end) G.dzwiek("rozpad", .6, .7)
		end
		if w.t > .4 + fa * 1.5 + .6 then koniec(w, .5) end
	end
	-- ruchome piaski: lej wciąga, a na końcu wybucha; faraon dorzuca bandaże
	function F.frwir(w, dt, dx, dy, d, fa)
		obrot(w, G.kat(dx, dy), 200 * dt)
		if not w.bum and w.t > .35 then
			w.bum = true local X, Y = gdzieKot(.4)
			Be.ciag(X, Y, 9, 5 + fa * .4, 3, w) Be.kaluza(X, Y, 2.6, 3, { dmg = 14, kolor = cP, moc = w.mo })
			Be.strefa(X, Y, 4, 3, sila(w, 34, 42), w, function(q, e) sypnij(q, e, 2.8, 34, PIA, 11) G.wstrzas(7) G.dzwiek("wielkie", 1, .9) end)
			G.dzwiek("grzeb", 1, .6)
		end
		w.ile_ = w.ile_ or 0
		if w.ile_ < 1 + fa and w.t > 1.1 + w.ile_ * .7 then w.ile_ += 1 local a = math.atan2(dy, dx) for i = -1, 1, 2 do bandaz(w, a + i * .16, 9 + fa) end G.dzwiek("zryw", .6, 1) end
		if w.t > 3.5 then koniec(w, .5) end
	end
	-- posadzka w hieroglify: najpierw wybuchają jasne pola szachownicy, potem ciemne
	function F.frplyty(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		if w.ile_ == 0 then w.x0, w.y0 = floor((kot.x - w.dx) / 4 + .5) * 4 + w.dx, floor((kot.y - w.dy) / 4 + .5) * 4 + w.dy w.seria = g:NextInteger(0, 1) end
		if w.ile_ < 1 + fa and w.t > .3 + w.ile_ * 1.05 then
			w.ile_ += 1
			local raz = true
			for i = -4, 4 do for j = -4, 4 do if (i + j + w.ile_ + w.seria) % 2 == 0 then
				local X, Y = w.x0 + i * 4, w.y0 + j * 4
				if not G.wysokie(X, Y) then
					local gra = raz raz = false
					Be.pas(X, Y + 1.85, 0, 3.7, 1.85, 1.2, sila(w, 24, 30), w, function(x, y) sypnij(x, y - 1.8, 1.4, 4, { PAL.zloto, PAL.oslonaj, PAL.piasek }, 8) if gra then G.dzwiek("chaos", .6, 1.3) G.wstrzas(4) end end)
				end
			end end end
			G.dzwiek("wezel", .9, .7 + w.ile_ * .12)
		end
		if w.t > .3 + (1 + fa) * 1.05 + .35 then koniec(w, .7) end
	end
	-- wchodzi do trumny: która to? zdradzają ją świecące oczy; z pozostałych wyłażą skarabeusze
	function F.frtrumny(w)
		sypnij(w.x, w.y, 1.2, 20, PIA, 6) G.dzwiek("zryw", 1, .6)
		w.pod = true w.t = 0 w.trum = {} w.kt = g:NextInteger(1, 3) local a0 = los(0, 6)
		for i = 1, 3 do
			local a = a0 + i * 2 * pi / 3 local X, Y = G.wolne(kot.x + cos(a) * 6, kot.y + sin(a) * 6) w.trum[i] = { X, Y }
			table.insert(poc, { typ = "trumna", x = X, y = Y, z = 0, t = 0, dl = 2.3, stoi = true, fr = function(p) return p.t > 1.5 and 2 or i == w.kt and p.t % .3 < .2 and 1 or 0 end })
			if i == w.kt then Be.strefa(X, Y, 3.4, 1.5, sila(w, 28, 36), w) end
		end
	end
	function F.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true G.dzwiek("wielkie", .8, .7) G.wstrzas(5) sypnij(w.x, w.y, 2, 26, PIA, 9) end
		if w.t > .7 and w.wol then w.wol = nil N.przywolaj(w, 2 + fa, "skarab") if fa > 1 then N.przywolaj(w, fa - 1, "mumia") end end
		if w.t > 1.3 then koniec(w, .3) end
	end
	F.oglusz = A.oglusz
	function RU.faraon(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = faza(w)
		if w.pod then
			if w.t > 1.5 then
				w.pod = nil local q = w.trum[w.kt] w.x, w.y = q[1], q[2] w.rot = G.kat(kot.x - w.x, kot.y - w.y) koniec(w, .8)
				G.wstrzas(5) G.dzwiek("wielkie", .9, 1.1) sypnij(w.x, w.y, 1.6, 22, PIA, 7)
				if N.dzieci(w) < 5 then for i, t in w.trum do if i ~= w.kt then local v = N.przywolaj(w, 1, "skarab") if v then v.x, v.y = t[1], t[2] end end end end
			end
			return
		end
		if fa ~= (w.fazaB or 1) then w.fazaB = fa stan(w, "ryczy") w.wol = fa return end
		if F[w.stan] then F[w.stan](w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .6) - dt)
		local r = obrot(w, G.kat(dx, dy), 260 * dt)
		if w.odp <= 0 then
			local n = d < 7 and losuj(w, { "frhak", 4, "frbicz", 4, "piasek", 1.5, "frplyty", 1.5, "frwir", 1, "frtrumny", 1.5, "promien", 1.5 })
				or losuj(w, { "frhak", 2, "rzuca", 4, "piasek", 1.5, "frplyty", 1.5, "frwir", 2, "frtrumny", 1.5, "promien", 1.5 })
			stan(w, n) return
		end
		if d > 5.5 then w.stan = "idzie" gonKota(w, dx, dy, 3.4 + fa * .3, dt) else w.stan = "stoi" end
	end

	-- T-Rex: kłapie z doskokiem, rzuca własną czaszką, wykopuje kości jak pies, zamiata ogonem, taranuje; rozsypuje się i składa pod łapami kotka
	local X_ = {}
	local function kosci(w, n)
		for i = 1, n do
			local a, r = los(0, 2 * pi), i % 3 == 1 and .4 or los(2, 7)
			local X, Y = G.wolne(kot.x + kot.vx * .5 + cos(a) * r, kot.y + kot.vy * .5 + sin(a) * r)
			spada(w, "kosc", X, Y, 1.8, .95 + (i - 1) * .12, 26, 34, function(q, e) sypnij(q, e, 1.2, 9, KOSC, 6) G.dzwiek("uderzenie", .5, 1.3) G.wstrzas(2) end)
		end
	end
	H.kosci = kosci
	-- n kości na wszystkie strony albo wachlarzem wokół kierunku rot (co ile stopni)
	local function kosciLec(w, rot, n, co, v, a, b, r0) for i = 1, n do local k = rot + (i - (n + 1) / 2) * co local x, y = w2(w.x, w.y, k, r0 or 2) local u, q = G.kier(k) table.insert(poc, { typ = "kosc", x = x, y = y, z = .8, vx = u * v, vy = q * v, t = 0, dl = 18 / v, dmg = sila(w, a, b), kto = w }) end end
	-- dwa szybkie kłapnięcia, a trzecie, największe, spóźnione
	local KL = { { .5, 40, 6, 24, 30 }, { .36, 40, 6, 24, 30 }, { .95, 54, 7.4, 38, 47 } }
	function X_.rxchap(w, dt, dx, dy, d, fa)
		local n = w.stan == "rxchapd" and 3 or w.nrk or 1
		local q = KL[n]
		if not w.bum then
			w.bum = true w.rot = G.kat(dx, dy) wypad(w, min(n == 3 and 3.4 or 2.4, max(0, d - 3.4)))
			Be.stozek(w.cx, w.cy, w.rot, q[2], q[3], q[1], sila(w, q[4], q[5]), w, function(X, Y) G.dzwiek("drewno", 1, n == 3 and .6 or 1.2) G.dzwiek(n == 3 and "wielkie" or "uderzenie", .7, 1.2) G.wstrzas(n == 3 and 6 or 2) local x, y = w2(X, Y, w.rot, 4) sypnij(x, y, 1, n == 3 and 14 or 5, KOSC, 6) end)
		end
		sunie(w, w.t - q[1] * .6, q[1] * .35)
		if w.t > q[1] + (n == 3 and .5 or .16) then
			if n == 3 then koniec(w, 1.1 - fa * .15) elseif n == 2 then stan(w, "rxchapd") else stan(w, "rxchap") w.nrk = 2 end
		end
	end
	X_.rxchapd = X_.rxchap
	-- rzut czaszką: wraca jak bumerang, a reszta przez ten czas biega na oślep
	function X_.rxglowa(w, dt, dx, dy, d, fa)
		if w.t < .45 then obrot(w, G.kat(dx, dy), 420 * dt) elseif not w.bum then w.bum = true Be.pas(w.x, w.y, w.rot, min(17, brzeg(w.x, w.y, w.rot, 17) + 1), 1.4, .4, 0, w, nil, { od = 2 }) end
		if w.t > .85 then
			local x, y = G.kier(w.rot)
			local p = { typ = "rxczaszka", x = w.x + x * 3, y = w.y + y * 3, z = .6, vx = x * 13, vy = y * 13, t = 0, dl = 3.2, r = 1.7, wraca = true, goni = 30 + fa * 20, przez = true, dmg = sila(w, 30, 38), kto = w }
			table.insert(poc, p) G.dzwiek("rzut", 1, .6) G.dzwiek("drewno", .8, .8) stan(w, "rxbezg") w.bez = true w.glo_ = p
		end
	end
	function X_.rxbezg(w, dt, dx, dy, d, fa)
		-- skręca bez sensu i potyka się: najlepsza chwila na bicie
		w.kat_ = (w.kat_ or w.rot) + sin(G.czas() * 2.3) * 200 * dt w.rot = w.kat_
		local x, y = G.kier(w.rot) if G.wysokie(w.x + x * 3, w.y + y * 3) then w.kat_ += 400 * dt end
		idz(w, x, y, 3.4, dt)
		if not w.glo_ or w.glo_.t >= w.glo_.dl or w.t > 3.6 then w.bez, w.glo_, w.kat_ = nil, nil, nil G.dzwiek("drewno", 1, 1) G.dzwiek("osc", 1, .8) sypnij(w.x, w.y, .8, 6, KOSC) koniec(w, .5) end
	end
	-- tyłem do kotka wykopuje spod łap kości, salwa za salwą, raz lewą, raz prawą
	function X_.rxkopie(w, dt, dx, dy, d, fa)
		if w.t < .45 then obrot(w, G.kat(-dx, -dy), 700 * dt) if not w.bum then w.bum = true Be.stozek(w.x, w.y, G.kat(dx, dy), 42, 9, .65, 0, w) end end
		w.ile_ = w.ile_ or 0
		if w.ile_ < 4 + fa and w.t > .65 + w.ile_ * .34 then
			w.ile_ += 1
			kosciLec(w, w.rot + 180 + (w.ile_ % 2 == 0 and 8 or -8), 5, 16, 10.5, 17, 22) sypnij(w.x, w.y, 1.6, 10, KOSC, 7) G.dzwiek("grzeb", .6, 1.4) G.dzwiek("drewno", .5, 1.3) G.wstrzas(1.5)
		end
		if w.t > .65 + (4 + fa) * .34 + .4 then koniec(w, .7) end
	end
	-- żebra wyrastają z posadzki jak ość ryby: kręgosłup prosto na kotka, a od niego odnogi; bezpiecznie jest między nimi
	function X_.rxosc(w, dt, dx, dy, d, fa)
		w.ile_ = w.ile_ or 0
		if w.ile_ < (fa > 1 and 2 or 1) and w.t > .35 + w.ile_ * 1.15 then
			w.ile_ += 1 w.rot = G.kat(dx, dy) G.dzwiek("uderzenie", 1, .6) G.wstrzas(4)
			local a, X, Y = w.rot, w.x, w.y
			local n = min(17, brzeg(X, Y, a, 17) + 1)
			local function zebra(x0, y0, k, dl) return function() for r = 1.4, dl, 2.2 do local x, y = w2(x0, y0, k, r) table.insert(poc, { typ = "rxzebro", x = x, y = y, z = 0, t = 0, dl = .5 + r * .02, stoi = true, kto = w, fr = function() return floor(k / 45 + .5) % 8 end }) sypnij(x, y, .5, 2, KOSC, 5) end G.dzwiek("drewno", .5, .9) end end
			Be.pas(X, Y, a, n, 1, .8, sila(w, 28, 35), w, function() zebra(X, Y, a, n)() G.wstrzas(4) end, { od = 2 })
			for i = 0, 4 do if 4 + i * 3.2 < n then local x, y = w2(X, Y, a, 4 + i * 3.2) for q = -1, 1, 2 do local l = min(6.5 - i * .5, brzeg(x, y, a + q * 72, 7) + .6) if l > 2 then Be.pas(x, y, a + q * 72, l, .85, .95 + i * .09, sila(w, 24, 30), w, zebra(x, y, a + q * 72, l), { od = 1 }) end end end end
		end
		if w.t > .35 + (fa > 1 and 2 or 1) * 1.15 + .4 then koniec(w, .6) end
	end
	-- ogon zamiata za plecami i po bokach, a od drugiej fazy gubi przy tym kręgi; bezpiecznie jest przed pyskiem
	function X_.ogon(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true Be.stozek(w.x, w.y, w.rot + 180, 125, 6.8, .75, sila(w, 32, 41), w, function(X, Y) for i = -3, 3 do local x, y = w2(X, Y, w.rot + 180 + i * 38, 5) sypnij(x, y, 1, 4, KOSC, 6) end G.wstrzas(5) G.dzwiek("przewrot", 1, .5) if fa > 1 then kosciLec(w, w.rot, 8 + fa * 2, 360 / (8 + fa * 2), 8, 16, 21, 3.4) end end) end
		if w.t > 1.15 then koniec(w, .5) end
	end
	function X_.celuje(w, dt, dx, dy, d, fa)
		if w.t < .6 then obrot(w, G.kat(dx, dy), 300 * dt) end
		if w.t > .85 then rozped(w) end
	end
	function X_.szarza(w, dt, dx, dy, d, fa)
		local k = szarza(w, dt, 17 + fa, 1.05, 38, 47, 22)
		if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, .1, KOSC[g:NextInteger(1, 3)], 4) end
		if k == 2 then G.wstrzas(9) G.dzwiek("wielkie") sypnij(w.x, w.y, 2.4, 24, KOSC, 8) kosci(w, 4 + fa * 2) w.szcz = nil ogl(w, 2.2)
		elseif k == 1 then w.szcz = (w.szcz or 1) - 1 if w.szcz > 0 then nowyStan(w, "celuje") w.t = .3 else koniec(w, .5) end end
	end
	function X_.rxsterta(w, dt, dx, dy, d, fa) sypnij(w.x, w.y, 2, 30, KOSC, 8) G.dzwiek("rozpad", 1, .7) stan(w, "stoi") w.pod = true w.razy = fa end
	function X_.ryczy(w, dt, dx, dy, d, fa)
		if not w.cel then w.cel = true G.dzwiek("wielkie", 1, .8) G.wstrzas(8) end
		if w.t > .7 and w.wol then w.wol = nil N.przywolaj(w, 2 + fa, "raptorek") if fa > 1 then N.przywolaj(w, fa - 1, "raptor") end kosci(w, 5 + fa * 2) end
		if w.t > 1.3 then koniec(w, .3) end
	end
	X_.oglusz = A.oglusz
	function RU.trex(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = faza(w)
		if w.pod then
			-- sterta kości sunie za kotkiem, staje i składa się z hukiem
			if not w.bum then
				idz(w, dx, dy, 7.6 + fa * .5, dt)
				if g:NextNumber() < dt * 30 then G.kostka(w.x, w.y, .2, KOSC[g:NextInteger(1, 3)], 4) end
				if w.t > 1.5 or d < .7 then w.bum = true w.t = 0 Be.strefa(w.x, w.y, 3.6, .75, sila(w, 38, 48), w, function(X, Y) sypnij(X, Y, 2.6, 30, KOSC, 9) G.wstrzas(8) G.dzwiek("wielkie") kosciLec(w, los(0, 360), 8, 45, 8, 16, 21, 3) end) end
			elseif w.t > .75 then
				w.bum = nil w.razy = (w.razy or 1) - 1
				if w.razy > 0 then w.t = .5 else w.pod, w.razy = nil, nil ogl(w, 1.5) end
			end
			return
		end
		if fa ~= (w.fazaB or 1) and w.stan ~= "rxbezg" then w.fazaB = fa stan(w, "ryczy") w.wol = fa return end
		if X_[w.stan] then X_[w.stan](w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .8) - dt)
		local r = obrot(w, G.kat(dx, dy), 210 * dt)
		if w.odp <= 0 then
			if d < 5.5 and abs(r) > 75 then w.ost = "ogon" stan(w, "ogon") return end
			local n = d < 7 and losuj(w, { "rxchap", 5, "ogon", 1, "rxosc", 1.5, "rxkopie", 1.5, "rxglowa", 1.5, "celuje", 1.5, "rxsterta", 1 })
				or losuj(w, { "celuje", 4, "rxglowa", 2.5, "rxkopie", 2, "rxosc", 2.5, "rxsterta", 2 })
			stan(w, n) w.szcz = min(2, fa)
			return
		end
		if d > 4 then w.stan = "idzie" gonKota(w, dx, dy, 4.2 + fa * .5, dt) else w.stan = "stoi" end
	end
	for k, f in Mu.POC do Be[k] = f end
	Rex.start(N, H)
end

-- ---------- który obrazek ----------
local SK = { zbroja = 1.5, clanks = 2.6, mumia = 1.45, faraon = 2.6, raptor = 1.4, raptorek = .95, trex = 3.4 }
local GL = { raptor = 1.05, raptorek = 1.2, trex = 1.25 }
function Mu.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	local f4, f8, f2 = floor(czas * 4 + w.faza) % 4, floor(w.faza) % 8, floor(czas * 6) % 2
	if ty == "trex2" then return Rex.rysuj(w, duszek, czas, r) end
	if w.bt.stoi then
		local f, z = w.drzy and w.drzy > 0 and floor(czas * 16) % 4 or 0, w.hp < w.mhp * .5 and 2 or 1
		return duszek(`M{ty}{f}{z}`, Mu[ty], f, z)
	elseif ty == "helm" or ty == "skarab" then
		local f = st == "idzie" and 4 + f8 or st == "sklad" and 12 + min(2, floor(w.t / .12)) or st == "gryzie" and 15 + min(2, floor(w.t / .14)) or f4
		if ty == "skarab" then f = st == "idzie" and floor(w.faza * 1.5) % 4 or (st == "gryzie" or st == "sklad") and 4 + f2 or 0 end
		return duszek(`M{ty}{r}{f}`, Mu[ty], r * 22.5, f)
	elseif ty == "ostrze" then
		local f = st == "celuje" and 4 + f2 or st == "szarza" and 6 or st == "ziemia" and 7 + (w.t > 1.1 and f2 or 0) or f4
		return duszek(`Mostrze{r}{f}`, Mu.ostrze, r * 22.5, f)
	elseif ty == "idol" then
		local f = st == "mierzy" and (w.t > .85 and w.t < 1.2 and 2 or 1) or 0
		return duszek(`Midol{r}{f}`, Mu.idol, r * 22.5, f)
	elseif ty == "ptak" then
		local f = st == "nalot" and 4 or st == "ziemia" and w.z < .3 and 5 + floor(w.t * 4) % 2 or floor(czas * 8 + w.faza) % 4
		return duszek(`Mptak{r}{f}`, Mu.ptak, r * 22.5, f)
	elseif ty == "trice" then
		local an, f = "stoi", f4
		if st == "idzie" or st == "szarza" then an, f = "idzie", f8 elseif st == "celuje" or st == "oglusz" then an, f = st, f2 end
		return duszek(`Mtrice{an}{r}{f}`, Mu.trice, r * 22.5, an, f)
	end
	local an, f = "stoi", f4
	if st == "idzie" then an, f = "idzie", f8
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f4 end
	if ty == "mumia" or ty == "faraon" then
		if w.pod then return nil end
		if st == "bije" then local prz = ty == "faraon" and .55 or .62 an, f = "bije", w.t < prz and min(2, floor(w.t / prz * 3)) or min(5, 3 + floor((w.t - prz) / .1))
		elseif st == "rzuca" then an, f = "rzuca", floor(w.t / .25) % 4
		elseif st == "ryczy" or st == "promien" or st == "piasek" or st == "frwir" or st == "frplyty" then an, f = "unosi", f4
		elseif st == "frkona" then f = floor(w.t * 12) return duszek("Mfrkona" .. f, Mu.frkona, f)
		elseif st == "frhak" then an, f = "hak", w.t < .75 and min(2, floor(w.t / .2)) or w.t < .83 and 3 or w.t < .98 and 4 or 5
		elseif st == "frklask" then an, f = "klask", w.t < .6 and min(2, floor(w.t / .16)) or min(5, 3 + floor((w.t - .6) / .08))
		elseif st == "frbicz" then local t = w.t % 1.05 an, f = "bicz", math.clamp(floor((t - .56) / .085), 0, 7) + (w.t > 1.05 and w.t < 2.15 and 8 or 0)
		elseif st == "frziewa" then an, f = "ziewa", f2
		elseif st == "frspi" then an, f = "spi", floor(w.t * 2.5) % 2 end
		return duszek(`M{ty}{an}{r}{f}`, Mu.mumia, r * 22.5, an, f, SK[ty], ty)
	elseif ty == "zbroja" or ty == "clanks" then
		local op = w.bez and "clanksb" or ty
		if st == "bije" then local prz = ty == "zbroja" and .62 or w.fazaB == 3 and .42 or .55 an, f = "bije", w.t < prz and min(4, floor(w.t / prz * 5)) or min(7, 5 + floor((w.t - prz) / .09))
		elseif st == "ckkona" then f = floor(w.t * 12) return duszek("Mckkona" .. f, Mu.ckkona, f)
		elseif w.pod then return nil
		elseif st == "ckpch" or st == "ckkontra" then local p = st == "ckpch" and .4 or .44 an, f = "pch", w.t < p and min(2, floor(w.t / p * 4)) or min(5, 3 + floor((w.t - p) / .06))
		elseif st == "ckciea" or st == "ckcieb" then an, f = st:sub(3), w.t < .58 and min(2, floor(w.t / .58 * 4)) or min(6, 3 + floor((w.t - .58) / .05))
		elseif st == "ckgora" then an, f = "gora", w.bum and (w.t < .44 and 2 + floor(w.t * 16) % 2 or min(7, 4 + floor((w.t - .44) / .06))) or w.t < .24 and floor(w.t / .12) or 2 + floor(w.t * 14) % 2
		elseif st == "ckblok" then an, f = "blok", floor(w.t * 7) % 2
		elseif st == "ckdosiad" then an, f = "kon", floor(w.t * 5) % 8 elseif st == "ckkon" then an, f = "kon", f8
		elseif st == "ckmagnes" or st == "deszcz" then an, f = "magnes", floor(w.t * 8) % 2
		elseif st == "ckskl" then return duszek(`Mckskl{r}{min(9, 1 + floor(w.t / .07))}`, Mu.rycerz, r * 22.5, "stoi", 0, SK[ty], op, min(9, 1 + floor(w.t / .07)))
		elseif st == "ryczy" then an, f = "blok", floor(w.t * 7) % 2 if ty == "zbroja" or w.bez or w.kona or not w.fazaB then an, f = "ryczy", f4 end
		elseif st == "rzut" then an, f = "dysk", w.t < .75 and min(2, floor(w.t / .25)) or 3
		elseif st == "oglusz" or st == "ckrozpad" then an, f = "oglusz", floor(czas * (st == "oglusz" and 6 or 16)) % 2 end
		return duszek(`M{op}{an}{r}{f}{w.skl or 9}`, Mu.rycerz, r * 22.5, an, f, SK[ty], op, w.skl)
	end
	-- raptory i T-Rex
	if w.pod then local q = w.bum and 0 or floor(czas * 12) % 4 return duszek(`Msterta{q}`, Mu.sterta, q) end
	local ile = w.skl
	if st == "szarza" then an, f = "idzie", f8
	elseif st == "rxchap" or st == "rxchapd" then local p = st == "rxchap" and .42 or .95 an, f = "bije", w.t < p - .06 and min(2, floor(w.t / p * 4)) or min(5, 3 + floor((w.t - p + .06) / .08))
	elseif st == "rxglowa" then an, f = "rzuca", w.t < .2 and 0 or 1
	elseif st == "rxbezg" then an, f, ile = w.t < .25 and "rzuca" or "maca", w.t < .25 and 2 or f8, 6
	elseif st == "rxkopie" then an, f = "kopie", w.t < .5 and 0 or floor(w.t / .17) % 2
	elseif st == "rxosc" then an, f = "tupie", w.t % 1.15 < .35 and 0 or 1
	elseif st == "sklad" or st == "skok" then an, f = st, 0
	elseif st == "gryzie" then an, f = "bije", min(5, 3 + floor(w.t / .12))
	elseif st == "bije" then local prz = ty == "raptor" and .4 or w.fazaB == 3 and .42 or .55 an, f = "bije", w.t < prz and min(2, floor(w.t / prz * 3)) or min(5, 3 + floor((w.t - prz) / .1))
	elseif st == "ryczy" or st == "celuje" then an, f = "ryczy", f2
	elseif st == "tupie" then an, f = "tupie", (w.t - .15) % .7 < .35 and 0 or 1
	elseif st == "ogon" then an, f = "ogon", w.t < .6 and 0 or min(3, 1 + floor((w.t - .6) / .11))
	elseif st == "oglusz" then an, f = "sklad", 0 end
	return duszek(`M{ty}{an}{r}{f}{ile or 9}`, Mu.gad, r * 22.5, an, f, SK[ty], GL[ty], ile)
end
-- co policzyć zawczasu po wejściu do sali
local ZAD = {
	muzeum1 = { helm = 17, ostrze = 8, zbroja = { stoi = 4, idzie = 8, bije = 8, oglusz = 2 } },
	muzeum2 = { skarab = 5, idol = 2, mumia = { stoi = 4, idzie = 8, bije = 6, rzuca = 4 } },
	muzeum3 = { ptak = 6, raptorek = { idzie = 8, bije = 6, stoi = 4 }, raptor = { stoi = 4, idzie = 8, sklad = 1, skok = 1, bije = 6 }, trice = { stoi = 4, idzie = 8, celuje = 2, oglusz = 2 } },
}
function Mu.zadania(n, l, duszek)
	for ty, z in ZAD[n] do for r = 0, 15 do
		if type(z) == "number" then for f = 0, z do table.insert(l, function() duszek(`M{ty}{r}{f}`, Mu[ty], r * 22.5, f) end) end
		else for an, n_ in z do for f = 0, n_ - 1 do table.insert(l, function()
			if ty == "trice" then duszek(`Mtrice{an}{r}{f}`, Mu.trice, r * 22.5, an, f)
			elseif ty == "mumia" then duszek(`M{ty}{an}{r}{f}`, Mu.mumia, r * 22.5, an, f, SK[ty], ty)
			elseif ty == "zbroja" then duszek(`M{ty}{an}{r}{f}9`, Mu.rycerz, r * 22.5, an, f, SK[ty], ty)
			else duszek(`M{ty}{an}{r}{f}9`, gad, r * 22.5, an, f, SK[ty], GL[ty]) end
		end) end end end
	end end
end

-- ---------- sceny śmierci (opis pól: Scenka.luau) ----------
local function staje(w, t) w.rot += ((45 - w.rot + 180) % 360 - 180) * min(1, t * 4) w.x, w.y, w.z = w.sx, w.sy, 0 end
Mu.SMIERC = {
	-- Sir Clanks gubi miecz, tarczę i głowę, szuka jej po omacku i wali się na kupę; zostają same buty
	clanks = { dl = 3.7, tempo = .3, f = function(w, t, N)
		staje(w, t) w.stan, w.t = "ckkona", t
		local G, ISK = N.G, N.ISK
		if t > .4 and N.raz("miecz") then G.dzwiek("rzmiecz", 1, .8) G.dzwiek("uderzenie", .7, 1.4) N.pyl(w.x + 1.2, w.y - .6, .4, 8, ISK, 5) end
		if t > .88 and N.raz("tarcza") then G.dzwiek("blokd", 1, .8) G.dzwiek("rzmetal", .8, .7) G.wstrzas(3) N.pyl(w.x - 1.5, w.y - .8, 1, 10, ISK, 5) end
		if t > 1.32 and N.raz("helm") then G.dzwiek("g_patelnia", 1.2, .9) G.wstrzas(3) N.pyl(w.x - .7, w.y - 1, .5, 10, ISK, 6) end
		if t > 1.6 and N.raz("helm2") then G.dzwiek("g_patelnia", .7, 1.2) end
		if t > 1.4 and t < 2.3 and N.raz("m" .. floor(t * 5)) then G.dzwiek("osc", .8, .7) end
		if t > 2.62 and N.raz("wali") then G.dzwiek("rozpad", 1, 1.1) G.dzwiek("wielkie", .9, 1.1) G.wstrzas(9) G.krag(w.x, w.y, 4.5, .5) N.pyl(w.x - .4, w.y + 1.4, 1.6, 34, w.bt.kol, 8) end
		if t > 2.75 and N.raz("tup1") then G.dzwiek("krok", 4, .8) end if t > 2.9 and N.raz("tup2") then G.dzwiek("krok", 4, .8) end
		if t > 3.2 and N.raz("but") then G.dzwiek("rzskora", 1, .8) end
	end },
	-- Purramses rozwija się z bandaży, ziewa i wreszcie idzie spać do sarkofagu, który zapada się w piasek
	faraon = { dl = 4, tempo = .3, cicho = true, f = function(w, t, N)
		staje(w, t) w.stan, w.t = "frkona", t
		local G, PIA = N.G, N.PIA
		if t < 1.1 then if N.raz("s" .. floor(t / .16)) then G.dzwiek("szmata", 1, .8 + t * .5) N.pyl(w.x, w.y, 1.6, 5, N.KOSC, 6, 1.5 + t) end end
		if t > 1.2 and N.raz("ziew") then G.dzwiek("g_wdech", 1.3, .6) end
		if t > 1.25 and N.raz("rosnie") then G.dzwiek("rozpad", .8, .6) G.dzwiek("grzeb", 1, .6) G.wstrzas(5) N.pyl(w.x, w.y, 2, 30, PIA, 7) end
		if t > 2.15 and N.raz("hop") then G.dzwiek("szmata", 1, .7) end
		if t > 2.84 and N.raz("wieko") then G.dzwiek("wielkie", .9, .9) G.dzwiek("drewno", 1, .6) G.wstrzas(8) G.krag(w.x, w.y, 4, .45) N.pyl(w.x, w.y, 2, 24, PIA, 6) end
		if t > 3.05 and N.raz("spi") then G.dzwiek("g_gong", .9, .8) end
		if t > 3.35 and N.raz("p" .. floor(t / .1)) then N.pyl(w.x, w.y, 2.2, 8, PIA, 5) G.wstrzas(2) if N.raz("znika") then G.dzwiek("grzeb", 1, .5) end end
	end },
	trex2 = Rex.SMIERC,
}
Mu.PRZEM = { trex = Rex.PRZEM }
return Mu
