--!native
--!optimize 2
-- Dalsze place złomowiska: nakręcana puszka, dron z magnesem, kret spawacz, prasy oraz bossowie Don Racco i Magnus.
-- Dokłada się do Bestie.luau tak samo jak Zlom.luau: wpisy w Be.T, ruch w Y.RU, wygląd w Y.rysuj.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Y = { RU = {}, POC = {}, KL = {} } -- POC i KL: pociski bossów i ich klatki (Bestie.luau)
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP = PAL.tusz, PAL.papier
local g = Random.new()

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- walec z trzech klocków
local function kr(m, x, y, z, r, h, c) for _, q in { { 1, .52 }, { .52, 1 }, { .82, .82 } } do m:m(x, y, z, q[1] * r, q[2] * r, h, c) end end
-- nakręcana puszka: f 0-3 stoi, 4-11 biegnie, 12-13 tyka
function Y.puszek(rot, f)
	local o = R.model(rot, 1.4)
	local id, ty = f > 3 and f < 12, f > 11
	local s = id and sin((f - 4) / 4 * pi) or 0
	for q = -1, 1, 2 do o:m(q * 1.9, -s * q * 2, max(0, s * q) * 1.4, 2.4, 3.4, 1.5, PAL.latarnia) end
	local b = o:at(0, 0, .15 + (id and abs(s) * .06 or f % 2 * .02), 0, 1, id and 7 or 0, s * 7)
	kr(b, 0, 0, 0, 7.4, 1, PAL.skala) kr(b, 0, 0, 1, 7, 7.2, PAL.stal) kr(b, 0, 0, 2.6, 7.3, 3.4, f == 13 and PAL.blyskj or PAL.czer) kr(b, 0, 0, 8.2, 7.4, 1, PAL.stalj)
	for q = -1, 1, 2 do b:m(q * 1.5, -3.7, 4, 1.8, .5, 1.8, PAP) b:m(q * 1.3, -4, 4.3, .8, .4, 1.1, ty and PAL.czer or INK) end
	b:m(0, -3.7, 2.8, 2.6, .5, .7, INK)
	local k = b:at(0, .36, .5, 0, 1, 0, f * 45) k:m(0, .9, -.4, .9, 2, .8, PAL.zlotoc) for q = -1, 1, 2 do k:m(q * 1.5, 2, -1.1, 2.2, .8, 2.2, PAL.zloto) end
	b:at(0, .3, .92, 0, 1, ty and -58 or -18):m(0, -3, 0, 6.4, 6, .6, PAL.stalj)
	if ty then b:m(0, 0, 9, 1, 1, 2, PAL.czerc) b:m(0, 0, 11, 2, 2, 1.8, f == 13 and PAL.ogienj or PAL.blyskj) end
	return R.duszek(o, { prog = .5 })
end
-- dron z podkową: f 0-3 leci, 4-5 ładuje magnes
function Y.dron(rot, f)
	local o = R.model(rot, 1.45)
	local l = f > 3
	local b = o:at(0, 0, .2, 0, 1, l and 14 or 5)
	b:m(0, 0, 4, 6, 6, 3.2, PAL.zloto) b:m(0, 0, 4.9, 6.3, 6.3, 1, PAL.olej) b:m(0, -3.1, 4.7, 4, .6, 2, INK) for q = -1, 1, 2 do b:m(q * 1, -3.5, 5.1, 1, .4, 1.2, l and PAL.czerj or PAL.oslona) end
	b:m(0, 0, 7.2, 1.2, 1.2, 1.4, PAL.latarnia) local s = b:at(0, 0, .86, f * 38) s:m(0, 0, 0, 13, 1.7, .5, PAL.stalj) s:m(0, 0, 0, 1.7, 13, .5, PAL.stal)
	b:m(0, .8, 1.2, 7.6, 2.8, 2.8, PAL.czer) for q = -1, 1, 2 do b:m(q * 2.8, -1.8, 1.2, 2.1, 3.8, 2.8, PAL.czer) b:m(q * 2.8, -4.4, 1.2, 2.1, 1.7, 2.8, f == 5 and PAL.blyskj or PAL.stalj) if l then b:m(q * (f == 4 and 1 or 2.2), -5.8, 2.2, 1, 1, 1, PAL.oslonaj) end end
	return R.duszek(o, { prog = .5 })
end
-- kret spawacz: przyłbica, butla na plecach i palnik; an: stoi (4), idzie (8), pali (2)
function Y.spawacz(rot, an, f)
	local m = R.model(rot, 1.45)
	local s, bob, prze, l, p = 0, 0, 0, 6, 6
	if an == "idzie" then local fa = f / 4 * pi s = sin(fa) bob = abs(cos(fa)) * .8 prze, l, p = 7, s * 26, -s * 20 - 12
	elseif an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1]
	else prze, l, p, bob = 10, -58, -80, f * .3 end
	for q = -1, 1, 2 do m:m(q * 2.2, -s * q * 2, max(0, s * q) * 1.6, 2.9, 4, 2.2, PAL.latarnia) end
	local b = m:at(0, 0, (1.9 + bob) * .1, 0, 1, prze)
	b:m(0, 0, 0, 8.2, 6.4, 7, PAL.nieb) b:m(0, -3.3, .6, 5.6, .6, 4.6, PAL.skora) b:m(0, -.1, 5.6, 8.5, 6.7, .9, PAL.niebc)
	kr(b, 0, 4.4, 1, 4.6, 7, PAL.czer) kr(b, 0, 4.4, 4.6, 4.8, 1, PAL.zloto) b:m(0, 4.4, 8, 1.6, 1.6, 1.4, PAL.stal)
	local h = b:at(0, -.06, .7, 0, 1, -prze * .6)
	h:m(0, 0, 0, 7.8, 6.6, 5.6, PAL.szczurc) h:m(0, -4.3, .3, 3.2, 3, 2.2, PAL.szczurj) h:m(0, -6, 1, 1.7, .9, 1.5, PAL.roz)
	h:m(0, -3.5, 2.2, 7.8, 1.3, 4.4, PAL.latarnia) h:m(0, -4.3, 3.4, 5.2, .5, 1.7, an == "pali" and PAL.blyskj or PAL.guzik) h:m(0, .1, 5.2, 8.4, 7.4, 1.1, PAL.zlotoc)
	for q = -1, 1, 2 do
		local r = b:at(q * .48, 0, .58, 0, 1, q > 0 and p or l, q * 7)
		r:m(0, 0, -4.2, 2.2, 2.4, 4.6, PAL.nieb) r:m(0, 0, -5.8, 3, 3, 2, PAL.skora)
		if q > 0 then r:m(0, 0, -9, 1.3, 1.3, 3.4, PAL.zloto) r:m(0, 0, -10.2, 2, 2, 1.4, PAL.stal) r:m(0, 0, an == "pali" and -13 or -11.4, an == "pali" and 2.2 or 1, an == "pali" and 2.2 or 1, an == "pali" and 2.8 or 1.2, f % 2 == 0 and PAL.oslonaj or PAL.ogienj) end
	end
	return R.duszek(m, { prog = .5 })
end
-- Don Racco: garnitur w prążki, kapelusz i złota laska; an: stoi (4), idzie (8), rzuca (4), ryczy (2), slizg (4: bok * 2 + klatka), zamiata (5: laska zatacza półkole), kosci i gazeta (3, jak rzuca, tylko z czym innym w łapie), wryty (2)
function Y.racco(rot, an, f)
	local m = R.model(rot, 3)
	local c, cj, cc = PAL.popielp, PAL.popielb, PAL.czarnyp
	local s, bob, prze, l, p, gl = 0, 0, 0, 8, 8, 0
	local skret, bok, kij, rz = 0, 0, 0, an == "rzuca" or an == "kosci" or an == "gazeta" -- kij = jak trzyma laskę
	if an == "idzie" then local fa = f / 4 * pi s = sin(fa) bob = abs(cos(fa)) l, p, prze = s * 34, -s * 26, 7
	elseif an == "stoi" then bob = ({ 0, .25, .5, .25 })[f + 1] l = -14
	elseif an == "slizg" then bok, bob, prze, p, l, gl = f < 2 and -24 or 24, -.7 - f % 2 * .3, 5, 46, -146, -4 -- łapą trzyma kapelusz
	elseif an == "zamiata" then skret, prze, p, l, kij = ({ 54, 70, 6, -62, -44 })[f + 1], ({ 0, -2, 10, 12, 6 })[f + 1], -76, ({ 30, 40, 0, -40, -20 })[f + 1], 74
	elseif an == "wryty" then l, p, gl, bob, kij = -168 + f * 6, -168 - f * 6, -8, .4 + f * .3, 30
	elseif rz then l = ({ -40, -110, -165, -30 })[f + 1] prze = ({ 0, -8, -12, 16 })[f + 1] p = 14
	else l, p, gl, bob = -140 - f * 14, -140 + f * 14, -14, f * .5 end
	for q = -1, 1, 2 do
		local x = bok == 0 and q * 1.9 or q * 1.4 + (bok > 0 and 2.1 or -2.1) -- w poślizgu nogi wyjeżdżają spod niego
		m:m(x, -s * q * 2.2, max(0, s * q) * 1.8 + 1, 2.4, 2.8, 2.2, PAL.mrok) m:m(x, -s * q * 2.2 - .5, max(0, s * q) * 1.8, 2.6, 4, 1.2, INK) m:m(x, -s * q * 2.2 - .9, max(0, s * q) * 1.8 + 1.1, 2.4, 2, .5, PAP)
	end
	local t = m:at(0, .22, .34, s * 12, 1, -24)
	for i = 0, 4 do t:m(0, 1.2, -1.2, 2.7 - (i == 4 and .8 or 0), 2.4, 2.5, i % 2 == 0 and c or cc) t = t:at(0, .22, .03, s * 7) end
	local b = m:at(0, 0, (2.8 + bob) * .1, skret, 1, prze, bok)
	b:m(0, 0, 0, 6.6, 5.4, 6.2, PAL.mrok) for i = -1, 1 do b:m(i * 2.6, -2.75, .2, .35, .3, 5.6, PAL.fioletj) b:m(i * 2.6, 2.75, .2, .35, .3, 5.6, PAL.fioletj) end
	b:m(0, -2.8, 2.6, 2.4, .5, 3.4, PAP) b:m(0, -3.1, 1.6, 1, .4, 4, PAL.czer) for q = -1, 1, 2 do b:m(q * 1.6, -3, 3, 1, .5, 3, PAL.fioletc) end
	b:m(-.2, -3.3, 1.2, 3.6, .3, .6, PAL.zloto) b:m(0, 0, 5.3, 8, 5.8, 1.2, PAL.mrok)
	local h = b:at(0, -.08, .66, 0, 1, gl - prze * .5)
	h:m(0, 0, 0, 7.4, 6, 5.4, c) h:m(0, -3.1, 1.7, 7, .6, 2.1, cc) h:m(0, -3.2, 3.9, 6, .5, .9, cj) h:m(0, -3.8, .1, 3.2, 1.7, 1.9, cj) h:m(0, -4.8, 1.2, 1.4, .6, .9, INK) h:m(.9, -4.8, .3, .6, .3, .6, PAL.zloto)
	for q = -1, 1, 2 do h:m(q * 1.8, -3.5, 2.1, an == "wryty" and 2 or 1.3, .4, an == "wryty" and 2.2 or 1.3, an == "wryty" and PAP or PAL.blyskj) h:m(q * 1.5, -3.8, an == "wryty" and 2.9 or 2.2, .6, .3, an == "wryty" and .6 or .9, INK) h:m(q * 3.5, .4, 3.4, 1.4, 1.8, 2, cc) end
	h:m(0, .1, 5, 10.6, 9.6, .7, PAL.mrokc) h:m(0, .3, 5.7, 7, 6.2, 2.8, PAL.mrok) h:m(0, .3, 5.7, 7.3, 6.5, 1, PAL.zloto) h:m(0, .3, 8.5, 4.6, 4, .6, PAL.mrok)
	for q = -1, 1, 2 do
		local r = b:at(q * .45, 0, .56, 0, 1, q > 0 and p or l, q * 7)
		r:m(0, 0, -4.4, 2.2, 2.4, 4.8, PAL.mrok) r:m(0, 0, -4.7, 2.3, 2.5, .7, PAP) r:m(0, 0, -6, 2.1, 2.3, 1.4, cc)
		if q > 0 then local w = r:at(0, -.02, -.54, 0, 1, kij) w:m(0, -4, -.5, 1.2, 11, 1.2, PAL.zloto) w:m(1, -9.4, -.5, 3, 1.2, 1.2, PAL.zlotoc) w:m(-.8, 1.8, -.5, 2, 1.1, 1.1, PAL.zlotoc)
		elseif f < 3 and an == "rzuca" then kr(r, 0, 0, -9.6, 5, 3.8, PAL.latarnia)
		elseif an == "kosci" then Y.kosc(r:at(0, 0, -1.12), .62, 5)
		elseif an == "gazeta" then local w = r:at(0, 0, -.7, 0, 1, 20) w:m(0, 0, -3, 7.4, .9, 5.4, PAP) w:m(0, -.6, .9, 6.4, .3, 1, INK) for i = 0, 2 do w:m(i % 2 - .5, -.6, -.6 - i * .9, 5, .3, .4, PAL.szary) end end
	end
	return R.duszek(m, { prog = 1.3, hatch = true })
end
-- kubeł, z którego Don wyskakuje w swojej scenie wejścia (Scenka.luau): 0 zamknięty, 1 widać oczy, 2-3 trzęsie się, 4 otwarty i pusty
function Y.kubel(f)
	local o = R.model(0, 1.5)
	local d = f == 2 and .6 or f == 3 and -.6 or 0
	for q = -1, 1, 2 do o:m(q * 5.6, -3.6, 0, 1.8, 1.8, 1.6, PAL.latarnia) o:m(q * 5.6, 3.6, 0, 1.8, 1.8, 1.6, PAL.latarnia) end
	o:m(d, 0, 1.4, 15, 11, 10, PAL.guzik) for q = -1, 1, 2 do o:m(d + q * 6.2, -5.7, 1.8, 1.6, .7, 9.2, PAL.pasek) o:m(d + 7.7, q * 3.6, 1.8, .7, 1.6, 9.2, PAL.pasek) end
	o:m(d, -5.7, 3.4, 6, .4, 6.2, PAP) o:m(d, -6, 8, 2.8, .3, .8, INK) o:m(d + 1.2, -6, 6.6, .8, .3, 1.6, INK) o:m(d + .2, -6, 5.8, 1.6, .3, .8, INK) o:m(d - .2, -6, 4.2, .9, .3, .9, INK)
	o:m(d, 0, 11, 16, 12, 1.3, PAL.pasek)
	if f == 1 or f == 4 then o:m(0, 0, 12.3, 13, 9, .3, INK) end
	if f == 1 then for q = -1, 1, 2 do o:m(q * 2.2, -4.6, 12.4, 2, .6, 1.8, PAL.blyskj) o:m(q * 2, -5, 12.7, .8, .3, 1, INK) end end
	o:at(d * .1, .6, 1.23, 0, 1, f == 1 and -24 or f == 4 and -96 or 0):m(0, -6, 0, 15.6, 12, 1.3, PAL.guzik)
	return R.duszek(o, { prog = .5, hatch = true })
end
function Y.kubelS(f) return Y.kubel(f) end
-- Magnus: dźwig na gąsienicach z elektromagnesem; oczy = ile reflektorów się świeci (0..2). an: stoi (4), idzie (4), bije (6), ciag (2), gora (2), ryczy (2), wah (7: magnes wychylony od lewej do prawej), pnieb i pczer (2: biegun niebieski i czerwony)
function Y.magnus(rot, an, f, oczy)
	local m = R.model(rot, 3.1)
	oczy = oczy or 2
	local mz, prze, gas, zar = 7, 0, 0, nil -- zar = barwy, którymi świeci magnes: blacha w dwóch klatkach i iskry
	if an == "stoi" then mz = 7 + ({ 0, .4, .8, .4 })[f + 1]
	elseif an == "idzie" then gas = f mz = 7 + f % 2 * .5
	elseif an == "bije" then mz = ({ 11, 13, 14, .9, .9, 3 })[f + 1] prze = ({ -3, -6, -8, 8, 7, 2 })[f + 1]
	elseif an == "ciag" then mz, zar, prze = 6, { PAL.oslonaj, PAL.blyskj, PAL.oslona }, 4
	elseif an == "pnieb" then mz, zar, prze = 6 - f * .5, { PAL.niebj, PAL.nieb, PAL.niebj }, 4
	elseif an == "pczer" then mz, zar, prze = 11 + f * .5, { PAL.czerj, PAL.czer, PAL.czerj }, -4
	elseif an == "gora" then mz, zar, prze = 13, f == 1 and { PAL.oslonaj, PAL.blyskj, PAL.oslona }, -5
	elseif an == "ryczy" then mz, prze = 11 + f, -8 + f * 2
	elseif an == "wah" then prze, gas = 5, f end
	for q = -1, 1, 2 do
		m:m(q * 5.6, 0, 1, 3.8, 15.4, 3.6, PAL.olej) m:m(q * 5.6, 0, 0, 3.8, 12.8, 5.4, PAL.latarnia)
		for i = 0, 5 do m:m(q * 5.6, -6.2 + (i * 2.4 + gas * .6) % 14.4 - 1, 5.2, 4.2, 1.1, .6, PAL.skala) end
		for i = -1, 1 do m:m(q * 7.6, i * 4.2, 1.2, .6, 3, 3, PAL.stal) m:m(q * 7.9, i * 4.2, 2.2, .4, 1, 1, PAL.latarnia) end
	end
	local b = m:at(0, 0, .54, 0, 1, prze * .5)
	b:m(0, .6, 0, 9.4, 12, 1.8, PAL.latarnia) for i = -2, 2 do b:m(i * 1.9, -5.7, -.6, 1.9, 1, 2.6, i % 2 == 0 and PAL.zloto or INK) end
	b:m(0, 3.4, 1.8, 9.4, 7, 6.4, PAL.rdzaj) b:m(0, 3.4, 5.4, 9.7, 7.2, 1, PAL.rdzac) for q = -1, 1, 2 do b:m(q * 3.4, 5.6, 8.2, 1.5, 1.5, 3.4, PAL.skala) b:m(q * 3.4, 5.6, 11, 1.9, 1.9, .8, PAL.latarnia) end
	b:m(0, -2, 1.8, 8.4, 6.6, 8.4, PAL.zloto) b:m(0, -2, 1.8, 8.7, 6.9, 1.2, PAL.zlotoc) b:m(0, -2, 10.2, 9, 7.2, 1, PAL.zlotoc)
	b:m(0, -5.4, 5.2, 7.2, .5, 4.4, PAL.szyba) b:m(0, -5.5, 2.4, 6.4, .5, 2, INK) for i = -2, 2 do b:m(i * 1.2, -5.8, 2.5, .7, .3, 1.7, PAL.stalj) end
	for q = -1, 1, 2 do
		local j = oczy == 2 or oczy == 1 and q < 0
		b:m(q * 1.9, -5.8, 5.8, 2.5, .6, 2.6, j and (an == "ryczy" and PAL.czerj or PAL.blyskj) or PAL.latarnia) if j then b:m(q * 1.5, -6.2, 6.4, 1, .3, 1.4, an == "ryczy" and PAP or PAL.czer) end
		b:at(q * .2, -.6, .87, 0, 1, 0, q * 15):m(0, 0, 0, 3.2, .7, .9, INK)
		b:m(q * 4.4, -2, 5.4, .4, 4.6, 3.6, PAL.szyba)
	end
	b:m(0, -.6, 11.2, 2, 2, 1.5, oczy == 2 and f % 2 == 0 and PAL.czerj or PAL.czerc)
	-- maszt, ramię, lina i magnes
	b:m(0, 4.6, 8, 2.6, 2.6, 11.4, PAL.zlotoc) for i = 0, 4 do b:m(0, 4.6, 8.8 + i * 2.2, 2.9, 2.9, .6, PAL.zloto) end
	b:m(0, -3, 18.4, 2, 17.4, 1.9, PAL.zloto) for i = 0, 6 do b:m(0, 4 - i * 2.4, 18.2, 2.3, .6, 2.3, PAL.zlotoc) end b:m(0, 7, 16.4, 3.4, 3, 3.6, PAL.olej)
	if an == "wah" then -- lina wychyla się w bok jak wahadło
		local w = b:at(0, -1.04, 1.84, 0, 1, 0, (3 - f) * 17) w:m(0, 0, -15.4, .8, .8, 15.4, PAL.latarnia) kr(w, 0, 0, -16.4, 5, 1.2, PAL.stal) kr(w, 0, 0, -18.9, 10, 2.5, PAL.czer) kr(w, 0, 0, -19.8, 8.6, 1, PAL.stalj)
	else b:m(0, -10.4, mz + 3, .8, .8, 15.4 - mz, PAL.latarnia) kr(b, 0, -10.4, mz + 2.4, 5, 1.2, PAL.stal) kr(b, 0, -10.4, mz, 10, 2.5, PAL.czer) kr(b, 0, -10.4, mz - .9, 8.6, 1, zar and zar[f + 1] or PAL.stalj) end
	if zar then for i = 0, 5 do local a = i * pi / 3 + f * .5 b:m(cos(a) * 5.4, -10.4 + sin(a) * 5.4, mz - 2 - i % 2, 1, 1, 1, zar[3]) end end
	-- biegun: cały magnes świeci na niebiesko (ciągnie) albo na czerwono (odpycha)
	if an == "pnieb" or an == "pczer" then kr(b, 0, -10.4, mz - .3, 11, 1.5, zar[f + 1]) kr(b, 0, -10.4, mz + 2.3, 7.4, .5, zar[2 - f]) for i = 0, 7 do local a = i * pi / 4 + f * pi / 8 b:m(cos(a) * (6.6 + f), -10.4 + sin(a) * (6.6 + f), mz + i % 3, 1.1, 1.1, 1.1, zar[3]) end end
	return R.duszek(m, { prog = 1.3, hatch = true })
end
-- to, czym rzucają: worek śmieci i kawałek złomu lecący do magnesu
function Y.worek(f) local o = R.model(f * 45, 1.6) local b = o:at(0, 0, .5, 0, 1, f * 30, f * 20) kr(b, 0, 0, -3, 8, 5.4, PAL.latarnia) kr(b, 0, 0, 2.4, 4, 1.6, PAL.mrokj) b:m(0, 0, 4, 1.4, 1.4, 1.4, PAL.zloto) return R.duszek(o, { prog = .5 }) end
function Y.zlomek(f) local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .5, 0, 1, f * 45) kr(b, 0, 0, -1, 6, 2, PAL.stal) for i = 0, 3 do local a = i * pi / 2 b:m(cos(a) * 3.4, sin(a) * 3.4, -1, 1.8, 1.8, 2, PAL.rdzaj) end b:m(0, 0, -1.2, 2, 2, 2.5, INK) return R.duszek(o, { prog = .5 }) end
-- pokrywa od śmietnika i sprasowana kostka złomu
function Y.rpokrywa(f) local o = R.model(f * 45, 1.7) local b = o:at(0, 0, .45, 0, 1, f % 4 * 4 - 6) kr(b, 0, 0, -.8, 10.4, 1.5, PAL.stal) kr(b, 0, 0, .7, 7, .9, PAL.stalj) b:m(0, 0, 1.6, 3.6, 1.1, 1.1, PAL.latarnia) return R.duszek(o, { prog = .5 }) end
function Y.rkostka()
	local o = R.model(12, 1.5)
	o:m(0, 0, 0, 15, 15, 12, PAL.rdza) o:m(-3.4, 0, 3, 8.4, 15.5, 4.4, PAL.nieb) o:m(4.2, 0, 6.6, 6.8, 15.5, 3.4, PAL.stal) o:m(0, 3.6, 1, 15.5, 7, 3, PAL.czer) o:m(0, -4, 7.4, 15.5, 5.6, 3, PAL.zloto) o:m(0, 0, 11, 15.4, 15.4, 1.2, PAL.rdzac)
	for q = -1, 1, 2 do o:m(q * 4.4, 0, 0, 1.2, 15.8, 12.5, PAL.latarnia) end
	return R.duszek(o, { prog = .5 })
end
-- kostka do gry; ile = oczka na górze (dalej na bokach idą następne liczby)
local OCZKA = { { { 0, 0 } }, { { -1, -1 }, { 1, 1 } }, { { -1, -1 }, { 0, 0 }, { 1, 1 } }, { { -1, -1 }, { -1, 1 }, { 1, -1 }, { 1, 1 } }, { { -1, -1 }, { -1, 1 }, { 0, 0 }, { 1, -1 }, { 1, 1 } }, { { -1, -1 }, { -1, 0 }, { -1, 1 }, { 1, -1 }, { 1, 0 }, { 1, 1 } } }
function Y.kosc(o, k, ile)
	local b = o:at(0, 0, 0, 0, k)
	b:m(0, 0, 0, 10, 10, 10, PAP) b:m(0, 0, -.2, 10.3, 10.3, 1, PAL.krem)
	for _, q in OCZKA[ile] do b:m(q[1] * 2.8, q[2] * 2.8, 9.9, 2.1, 2.1, .4, INK) end
	for _, q in OCZKA[ile % 6 + 1] do b:m(q[1] * 2.8, -5.1, 4 + q[2] * 2.8, 2.1, .4, 2.1, INK) end
	for _, q in OCZKA[(ile + 1) % 6 + 1] do b:m(5.1, q[1] * 2.8, 4 + q[2] * 2.8, .4, 2.1, 2.1, INK) end
	for _, q in OCZKA[(ile + 2) % 6 + 1] do b:m(q[1] * 2.8, 5.1, 4 + q[2] * 2.8, 2.1, .4, 2.1, INK) b:m(q[1] * 2.8, q[2] * 2.8, -.5, 2.1, 2.1, .4, INK) end
	for _, q in OCZKA[(ile + 3) % 6 + 1] do b:m(-5.1, q[1] * 2.8, 4 + q[2] * 2.8, .4, 2.1, 2.1, INK) end
end
function Y.POC.rkosc(f) local o = R.model(0, 2.2) Y.kosc(o:at(0, 0, .4, f * 45, 1, f * 45, f * 26), 1, f % 6 + 1) return R.duszek(o, { prog = .6 }) end
for i = 1, 6 do Y.POC["rkosc" .. i] = function() local o = R.model(0, 2.2) Y.kosc(o, 1, i) return R.duszek(o, { prog = .6 }) end end
-- gazeta w locie: rozkładówka z krzyczącym nagłówkiem
function Y.POC.rgazeta(f)
	local o = R.model(f * 45, 1.5) local b = o:at(0, 0, .6, 0, 1, 34 - f % 4 * 8)
	for q = -1, 1, 2 do local s = b:at(q * .02, 0, 0, 0, 1, 0, q * (10 + f % 2 * 16)) s:m(q * 3.4, 0, 0, 6.8, 9.4, .7, PAP) s:m(q * 3.4, -3.4, .7, 5.4, 1.2, .3, INK) s:m(q * 3.4, -.6, .7, 3.6, 3, .3, q > 0 and PAL.czer or PAL.szary) for i = 0, 1 do s:m(q * 3.4, 2 + i * 1.3, .7, 5, .5, .3, PAL.szary) end end
	return R.duszek(o, { prog = .5 })
end
-- smuga po poślizgu Racco: f = kierunek (8) * 3 + jak bardzo już zbladła
function Y.POC.rsmuga(f)
	local o, k = R.model(f // 3 * 45, 3), f % 3
	for _, q in { { 0, 12.2, 5.4, 1.6, PAL.mrok }, { 1, 10.9, 4, .7, PAL.zloto }, { -1.2, 7.4, 4.6, 2.4, PAL.fioletc }, { 1, 4.2, 6, 1.8, PAL.mrok }, { -.6, .3, 4.4, .8, PAL.popielb } } do
		for i = 0, 1 do o:m(q[1], i * 4.4 - 2 + k, q[2] + k * .2, 1.5 - k * .4, max(1, q[3] - k * 1.5) * (1 - i * .3), q[4] * (1 - k * .28), q[5]) end
	end
	return R.duszek(o, { prog = .5, cien = false })
end
Y.KL.rsmuga = function(p) return floor(p.goni / 45 + .5) % 8 * 3 + min(2, floor(p.t / p.dl * 3)) end
-- policyjny reflektor na trójnogu; f = w którą stronę świeci (8) * 2 + mrugnięcie koguta
function Y.POC.rreflektor(f)
	local o, m = R.model(0, 1.7), f % 2
	for i = 0, 2 do local a = i * 2 * pi / 3 + .5 o:at(cos(a) * .2, sin(a) * .2, 1, math.deg(a) + 90, 1, -16):m(0, 0, -10.4, 1, 1, 11, PAL.latarnia) end
	local h = o:at(0, 0, 1.15, f // 2 * 45, 1, 16)
	kr(h, 0, 0, -.6, 3, 1.4, PAL.stal) h:m(0, .8, .6, 6.4, 6, 6.4, PAL.niebc) h:m(0, -2.6, .2, 7.6, 1.4, 7.4, PAL.latarnia) h:m(0, -3.5, 1, 6, .5, 5.8, PAL.blyskj) h:m(0, -3.8, 2, 3.8, .4, 3.8, PAP)
	h:m(-1.4, 1.4, 7, 2.4, 2.2, 1.6, m == 0 and PAL.czerj or PAL.czerc) h:m(1.4, 1.4, 7, 2.4, 2.2, 1.6, m == 0 and PAL.niebc or PAL.niebj)
	return R.duszek(o, { prog = .5 })
end
-- śmieci lecące na złapanego kotka: f = co (puszka, ość, skórka) * 4 + obrót
function Y.POC.rsmiec(f)
	local o = R.model(f % 4 * 45, 1.4) local b = o:at(0, 0, .5, 0, 1, f % 4 * 45)
	if f < 4 then kr(b, 0, 0, -2.4, 4.4, 5, PAL.czer) kr(b, 0, 0, -1, 4.6, 1.6, PAP) kr(b, 0, 0, 2.4, 4.4, .7, PAL.stalj) kr(b, 0, 0, -2.9, 4.4, .7, PAL.stal)
	elseif f < 8 then b:m(0, 0, -.5, 1, 9, 1, PAP) for i = -1, 1 do b:m(0, i * 2.2 + .4, -.5, 4.6 - abs(i), .9, 1, PAP) end b:m(0, -5.2, -1.2, 3, 2.8, 2.4, PAL.krem) b:m(0, 5, -.9, 3.6, 1.4, 1.8, PAP)
	else b:m(0, 0, 0, 2.6, 2.6, 2.4, PAL.zloto) for i = 0, 3 do b:at(0, 0, .1, i * 90, 1, -24):m(0, -3, 0, 2.2, 5, .7, i % 2 == 0 and PAL.zloto or PAL.zlotoc) end b:m(0, 0, 2.2, 1.1, 1.1, 1.8, PAL.pien) end
	return R.duszek(o, { prog = .5 })
end
Y.KL.rsmiec = function(p) return floor(abs(p.vx * 7.3 + p.vy * 3.1)) % 3 * 4 + floor(p.t * 14) % 4 end
-- sprasowane auto na orbicie Magnusa: X, Y = środek, spad = 1 albo 2 (w którą stronę); samo liczy swoje miejsce z czasu, więc u każdego gracza jest tam samo
local ORB, ORBR = 8, 1.5 -- jak szybko jedzie i o ile klocków na sekundę rośnie koło
Y.POC.mauto = require(script.Parent.Zlom).auto
Y.KL.mauto = function(p)
	local s = p.spad == 2 and -1 or 1
	if not p.a0 then -- gość dostaje auto już w ruchu, więc początek liczy się wstecz od tego, gdzie jest teraz
		local r = max(2, sqrt((p.x - p.X) ^ 2 + (p.y - p.Y) ^ 2)) p.r0 = max(1, r - ORBR * p.t)
		p.a0 = math.atan2(p.y - p.Y, p.x - p.X) - s * ORB / ORBR * math.log(r / p.r0)
	end
	local ro = p.r0 + ORBR * p.t
	local a = p.a0 + s * ORB / ORBR * math.log(ro / p.r0)
	p.x, p.y, p.z = p.X + cos(a) * ro, p.Y + sin(a) * ro, .2 + abs(sin(p.t * 7)) * .3
	p.vx, p.vy = -sin(a) * s * ORB, cos(a) * s * ORB
	return floor(p.t * 7) % 8
end
-- czasy ataków, z których korzysta też rysowanie (po fazach): jeden poślizg z ciosem, jeden rzut kostką; wahadło = { ile wahnięć, ile trwa jedno }
local PLECY, KOSCI, WAH, WAH0 = { 1.4, 1.3, 1.2 }, { 2.7, 2.3, 2 }, { { 3, .9 }, { 3, .78 }, { 4, .7 } }, .7
-- młot prasy: h = jak wysoko wisi (0 leży na ziemi, 6 w górze); ramę widać zawsze
function Y.prasa(h)
	local o = R.model(0, 1)
	for q = -1, 1, 2 do o:m(q * 19, 0, 0, 4.4, 6, 2, PAL.latarnia) o:m(q * 19, 0, 2, 2.6, 3.4, 52, PAL.olej) end
	o:m(0, 0, 54, 43, 7, 6, PAL.zlotoc) for i = -3, 3 do o:m(i * 5.8, -3.7, 55, 2.9, .4, 4, INK) end
	local z = h / 6 * 34
	o:m(0, 0, z + 12, 6, 6, 42 - z, PAL.stal) o:m(0, 0, z + 9, 20, 20, 3.4, PAL.latarnia) o:m(0, 0, z, 33, 33, 9, PAL.skala) o:m(0, 0, z + 9, 30, 30, .6, PAL.skalaj)
	for i = -2, 2 do o:m(i * 6.6, -16.7, z + 1.4, 3.3, .4, 5.6, i % 2 == 0 and PAL.zloto or INK) o:m(16.7, i * 6.6, z + 1.4, .4, 3.3, 5.6, i % 2 == 0 and PAL.zloto or INK) end
	return R.duszek(o, { prog = .5 })
end

-- ---------- lista ----------
-- lata = krąży w powietrzu, także gdy wraca do siebie
Y.T = {
	puszek = { n = "WIND-UP CAN", hp = 44, exp = 20, zl = { 5, 9 }, r = .65, wys = 1.7, pas = 2.5, prog = 6, hoj = 1, od = 17, go = 30, re = .2, glos = { "osc", .9, 1.5 }, panc = 15, zyw = 0, kol = { PAL.stal, PAL.czer, PAL.stalj, PAL.zloto } },
	dron = { n = "MAGNET DRONE", hp = 84, exp = 32, zl = { 8, 14 }, r = .7, wys = 1.6, pas = 2.4, prog = 7, hoj = 1, od = 21, go = 25, re = .5, glos = { "zryw", .5, 1.7 }, odr = .5, lata = true, kol = { PAL.czer, PAL.zloto, PAL.stalj, PAL.olej } },
	spawacz = { n = "WELDER MOLE", hp = 190, exp = 46, zl = { 12, 20 }, r = .95, wys = 2.2, pas = 3.2, prog = 9, hoj = 2, od = 10, go = 24, re = .6, glos = { "pisk", .8, .5 }, odr = .35, panc = 15, zyw = 40, kol = { PAL.nieb, PAL.szczurc, PAL.czer, PAL.skora } },
	racco = { n = "DON RACCO", hp = 17500, bije = 1.15, exp = 85, zl = { 130, 170 }, r = 1.4, wys = 5, pas = 6.8, prog = 28, hoj = 6, od = 26, odr = .02, panc = 25, zyw = 25, boss = true, dud = true, kol = { PAL.mrok, PAL.popielp, PAL.zloto, PAL.papier } },
	magnus = { n = "MAGNUS", hp = 23000, bije = 1, exp = 100, zl = { 170, 220 }, r = 2.1, wys = 5.6, pas = 7.6, prog = 32, hoj = 6, od = 30, odr = 0, panc = 45, zyw = 15, boss = true, dud = true, kol = { PAL.zloto, PAL.czer, PAL.olej, PAL.stalj } },
}

-- ---------- ruch: N = narzędzia z Bestii ----------
local RU = Y.RU
function Y.start(N)
	local G, kot, Be = N.G, N.kot, N.Be
	local obrot, idz, gonKota, nowyStan, sila, los, zamach, sypnij = N.obrot, N.idz, N.gonKota, N.nowyStan, N.sila, N.los, N.zamach, N.sypnij
	local cNIE, cCZE = R.u32(R.hx(PAL.nieb)), R.u32(R.hx(PAL.czer))
	local ISK, SMI, OGI = { PAL.stalj, PAL.blyskj, PAL.zloto }, { PAL.latarnia, PAL.mrokj, PAL.papier, PAL.zloto }, { PAL.ogien, PAL.ogienj, PAL.blyskj }
	local faza = N.faza
	-- ryk przy zmianie fazy: fala i pomocnicy; kto = { typ, ilu }
	local function ryk(w, dt, fa, kto)
		if not w.ryk then w.ryk = true G.dzwiek("wielkie", 1, .8) G.wstrzas(7) G.krag(w.x, w.y, 7, .6) end
		if w.t > .7 and w.wol then for _, q in kto do if q[2] > 0 then N.przywolaj(w, q[2], q[1]) end end w.wol = nil Be.fala(w.x, w.y, 2, 16, 8.5, sila(w, 20, 26), w) end
		if w.t > 1.3 then w.ryk = nil nowyStan(w, "stoi") w.odp = .3 end
	end
	-- potwór znika bez łupu i już nie wraca
	local function znika(v) if v.hp <= 0 then return end if G.znikl then G.znikl(v) end v.hp, v.umar, v.bezl, v.t = 0, true, true, 0 sypnij(v.x, v.y, .7, 12, v.bt.kol, 6) end
	-- wybuch i prasa ranią też inne potwory; cz = jaka część życia, bossowi prawie nic
	function Be.rani(x, y, ro, cz, oprocz)
		if G.gosc and G.gosc() then return end
		for _, v in table.clone(G.wrogowie) do
			if v ~= oprocz and v.bt and v.hp > 0 and not v.czeka and not v.pod and v.z < 1 and (v.x - x) ^ 2 + (v.y - y) ^ 2 < (ro + v.r * .5) ^ 2 then
				v.hp -= v.mhp * (v.bt.boss and .02 or cz) v.pasek, v.bl = 4, .1
				if v.hp <= 0 then v.hp = 0 G.smierc(v) end
			end
		end
	end
	-- puszka: biegnie zygzakiem, staje przy kotku, tyka i wybucha; kto zdąży ją rozbić, rozbraja ją, a kto ucieknie, zostawi ją innym potworom
	function RU.puszek(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "mierzy" then if w.t > 1.6 then nowyStan(w, "stoi") end return end
		if not gon then return true end
		obrot(w, G.cel(w, dx, dy), 500 * dt)
		if d < 2 then
			nowyStan(w, "mierzy") G.dzwiek("osc", 1, 1.6)
			Be.strefa(w.x, w.y, 2.4, .85, sila(w, 22, 30), w, function(X, Y_) sypnij(X, Y_, 1.8, 18, OGI, 8) sypnij(X, Y_, 1.2, 8, w.bt.kol, 7) G.dzwiek("wybuch", .7, 1.25) G.wstrzas(3.5) Be.rani(X, Y_, 2.4, .5, w) znika(w) end)
			return
		end
		w.stan = "idzie" local a = sin(G.czas() * 5 + w.dx * 3) * .55 gonKota(w, dx - dy * a, dy + dx * a, 6.8, dt)
	end
	-- dron: krąży z daleka i strzela wiązką, która szarpie kotka do niego
	function RU.dron(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "mierzy" then
			w.z = max(1.4, w.z - dt * 2)
			if w.t > 1.3 then nowyStan(w, "leci") w.odp = los(1.7, 2.7) end
			return
		end
		w.stan = "leci" w.z = min(2.2, w.z + dt * 5) + sin(G.czas() * 5 + w.faza) * .015
		if not gon then return true end
		w.odp = max(0, (w.odp or los(.5, 1.5)) - dt) w.str = w.str or (g:NextInteger(0, 1) * 2 - 1)
		local r, x, y = (d - 6.5) * .5, dx / max(d, .1), dy / max(d, .1)
		local vx, vy = x * r - y * w.str * .8, y * r + x * w.str * .8
		w.rot = G.cel(w, dx, dy) idz(w, vx, vy, 4.8, dt)
		if w.odp <= 0 and d < 9 then
			nowyStan(w, "mierzy") G.dzwiek("zryw", .5, 1.8)
			Be.promien({ x = w.x, y = w.y, a = G.zar(w, .9), da = 0, od = .5, za = 10.5, uprz = .9, dl = .2, sz = .6, dmg = sila(w, 12, 16), kto = w, ciag = 17, kol = 3 })
		end
	end
	-- kret: podchodzi powoli i zamiata płomieniem z boku na bok; trzeba uciec za jego plecy albo za zasięg
	function RU.spawacz(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "rzuca" then
			local q = w.plo
			if q then w.rot = G.kat(cos(q.a), sin(q.a)) if w.t > .6 and g:NextNumber() < dt * 26 then local r = los(1.5, 5) G.kostka(w.x + cos(q.a) * r, w.y + sin(q.a) * r, .3, OGI[g:NextInteger(1, 3)], 3) end end
			if w.t > 1.9 then w.plo = nil nowyStan(w, "stoi") w.odp = los(.8, 1.4) end
			return
		end
		if not gon then return true end
		w.odp = max(0, (w.odp or .3) - dt)
		local r = obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.odp <= 0 and d < 5 and abs(r) < 40 then
			local a, st = G.zar(w, .8), g:NextInteger(0, 1) * 2 - 1
			nowyStan(w, "rzuca") G.dzwiek("ogien", .5, 1.1)
			w.plo = Be.promien({ x = w.x, y = w.y, a = a - st * .6, da = st * 1, od = .9, za = 5.8, uprz = .6, dl = 1.2, sz = .75, dmg = sila(w, 18, 24), kto = w, kol = 2 })
			return
		end
		if d > 3.2 then w.stan = "idzie" gonKota(w, dx, dy, 3.9, dt) else w.stan = "stoi" end
	end

	-- Don Racco: prześlizguje się za plecy i zamiata laską, a oprócz tego rzuca wszystkim, co ma pod łapą
	local function worek(w, X, Y_)
		table.insert(N.poc, { typ = "worek", x = w.x, y = w.y, z = 4.5, X0 = w.x, Y0 = w.y, X = X, Y = Y_, t = 0, dl = .95 }) G.dzwiek("zryw", .5, .8)
		Be.strefa(X, Y_, 2, .95, sila(w, 27, 34), w, function(q, e) sypnij(q, e, 1.4, 12, SMI, 6) Be.kaluza(q, e, 1.6, 5) G.dzwiek("cialo", .7, .9) G.wstrzas(2) end)
	end
	-- wybór ataku: LI = { stan, od, do, faza, czy(w) } (od..do = odległość kotka); najpierw to, czego dawno nie było, nigdy dwa razy z rzędu to samo
	local function wybierz(w, LI, d, fa)
		local naj, n = 1e9, nil
		w.uz = w.uz or {}
		for _, a in LI do
			if d >= a[2] and d <= a[3] and fa >= (a[4] or 1) and a[1] ~= w.ost and not (a[5] and not a[5](w)) then local v = (w.uz[a[1]] or 0) + g:NextNumber() * .9 if v < naj then naj, n = v, a[1] end end
		end
		if n then w.ost = n w.uz[n] = (w.uz[n] or 0) + 1 end
		return n
	end
	-- ataki obu bossów w osobnych funkcjach: AT[stan](w, dt, dx, dy, d, fa, q), q = pamięć tego jednego ataku
	local AT = {}
	local function zagraj(w, dt, dx, dy, d, fa)
		local f = AT[w.stan]
		if not f then return false end
		if not w.q or w.q.s ~= w.stan then w.q = { s = w.stan } end
		f(w, dt, dx, dy, d, fa, w.q)
		return true
	end
	local function dosc(w, odp) nowyStan(w, "stoi") w.q, w.odp = nil, odp end
	-- ile klocków wolnego miejsca od punktu w stronę u, v
	local function brzeg(x, y, u, v, za) local n = 0 while n < za and not G.wysokie(x + u * (n + .8), y + v * (n + .8)) do n += .4 end return n end

	-- BEHIND YOU: pochyla się, prześlizguje łukiem za plecy kotka i dopiero stamtąd zamiata laską półkole; w każdej fazie raz więcej i szybciej
	function AT.rplecy(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local D = PLECY[fa] local t = w.t - q.n * D
		if t < .24 then obrot(w, G.cel(w, dx, dy), 700 * dt)
		elseif t < .6 then
			if not q.a then
				-- miejsce za plecami; gdy jest tam mur, najbliższe wolne obok. Dokładnie od strony kamery (45 stopni) nie staje, bo zasłoniłby sobą kotka i całe ostrzeżenie
				local px, py, u, v = kot.x + G.zx(w, .45), kot.y + G.zy(w, .45), 0, 0
				for _, o in { 180, 145, 215, 125, 235, 100, 260, 60, 300, 0 } do local r = (kot.rotp or 0) + o u, v = G.kier(r) if abs((r + 135) % 360 - 180) > 44 and not G.zajete(px + u * 3.2, py + v * 3.2) then break end end
				q.x, q.y, q.a, q.r, q.sm = px, py, math.atan2(w.y - py, w.x - px), max(1, sqrt((w.x - px) ^ 2 + (w.y - py) ^ 2)), 0
				q.da = (math.atan2(v, u) - q.a + pi) % (2 * pi) - pi
				if abs(q.da) > 2.5 and g:NextNumber() < .5 then q.da -= (q.da > 0 and 2 or -2) * pi end -- raz jednym bokiem, raz drugim
				G.dzwiek("zryw", 1, 1.2) G.dzwiek("szur", 1, 1.4)
			end
			local e = min(1, (t - .24) / .33)
			local a, ro = q.a + q.da * (1 - (1 - e) ^ 2), q.r + (3.2 - q.r) * min(1, e * 1.5)
			local X, Y_ = w.x, w.y
			G.rusz(w, q.x + cos(a) * ro - w.x, q.y + sin(a) * ro - w.y)
			w.rot = G.kat(q.x - w.x, q.y - w.y)
			if t > .26 + q.sm * .045 and (w.x - X) ^ 2 + (w.y - Y_) ^ 2 > .02 then
				q.sm += 1 table.insert(N.poc, { typ = "rsmuga", x = X, y = Y_, z = 0, X0 = X, Y0 = Y_, X = X, Y = Y_, t = 0, dl = .36, spad = 0, goni = G.kat(w.x - X, w.y - Y_) % 360, kto = w })
				sypnij(X, Y_, .6, 3, N.ZIEM, 5)
			end
		elseif not q.x1 then
			q.x1 = true w.rot = G.cel(w, dx, dy)
			local r = w.rot
			Be.stozek(w.x, w.y, r, 90, 5, D - .8, sila(w, 30, 38), w, function() G.dzwiek("rzut", 1, .6) G.dzwiek("uderzenie", .9, .9) G.wstrzas(3.5) for i = -2, 2 do local x, y = G.kier(r + i * 36) sypnij(w.x + x * 3.6, w.y + y * 3.6, .8, 4, N.ZIEM, 6) end end)
		end
		if t >= D then q.n += 1 q.a, q.x1 = nil, nil if q.n >= fa then dosc(w, .55) end end
	end
	-- LOADED DICE: wielka kostka ląduje koło kotka, a potem ziemia pod nim wybucha w takim wzorze, jaki wypadł. Przy parzystych bezpieczny jest środek
	function AT.rkosci(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local D = KOSCI[fa] local t = w.t - q.n * D
		if t < .5 then obrot(w, G.cel(w, dx, dy), 460 * dt) if not q.g then q.g = true G.dzwiek("osc", 1, 1.3) end
		elseif not q.ile then
			local ile = g:NextInteger(fa, 6) if ile == q.ost then ile = ile > fa and ile - 1 or 6 end
			q.ile, q.ost = ile, ile
			-- spada obok kotka po tej stronie ekranu, z której stoi Don, żeby nie zasłonić wzoru
			local k = dx + dy > 0 and -4.6 or 4.6 if G.zajete(kot.x + k, kot.y + k) then k = -k end
			local X, Y_ = G.wolne(kot.x + k, kot.y + k)
			table.insert(N.poc, { typ = "rkosc", x = w.x, y = w.y, z = 4.5, X0 = w.x, Y0 = w.y, X = X, Y = Y_, t = 0, dl = .75 }) G.dzwiek("rzut", 1, .8)
			Be.strefa(X, Y_, 1.5, .75, sila(w, 18, 23), w, function(a, b)
				table.insert(N.poc, { typ = "rkosc" .. ile, x = a, y = b, z = 0, t = 0, dl = 1.7, stoi = true, kto = w })
				sypnij(a, b, 1.2, 10, N.ZIEM, 5) G.dzwiek("rzdeska", 1.1, .9) G.wstrzas(3)
			end)
		elseif t > 1.55 and not q.x then
			q.x = true
			local cx, cy, ro = kot.x + G.zx(w, .4), kot.y + G.zy(w, .4), q.ile == 1 and 3 or 1.75
			G.dzwiek("klik", 1, .8)
			for i, e in OCZKA[q.ile] do
				local X, Y_ = cx + e[1] * 2.9, cy + e[2] * 2.9
				if not G.zajete(X, Y_) then Be.strefa(X, Y_, ro, 1.15 - fa * .1, sila(w, 30, 37), w, function(a, b) sypnij(a, b, ro * .8, 14, OGI, 8) sypnij(a, b, ro * .6, 6, SMI, 7) if i % 2 == 1 then G.dzwiek("wybuch", .8, .9 + i * .05) G.wstrzas(4) end end) end
			end
		end
		if t >= D then q.n += 1 q.ile, q.x, q.g = nil, nil, nil if q.n >= fa then dosc(w, .5) end end
	end
	-- SEARCHLIGHTS: trzy policyjne reflektory wożą kręgi światła po placu. Same światła nie bolą, ale na złapanego kotka lecą śmieci ze wszystkich stron, a złapany Don staje jak wryty
	local SWR, cSW = 2.2, R.u32(R.hx(PAL.blyskj))
	-- lampa stoi w x, y, a krąg jeździ dookoła X, Y (r = jak daleko, vx = szybkość, vy = od czego zaczyna); miejsce kręgu wynika z czasu, więc każdy gracz rysuje go sam
	Y.KL.rreflektor = function(p)
		if p.kto.hp <= 0 then p.t = p.dl + 1 return 0 end
		local a, e = p.vy + p.t * p.vx, min(1, p.t / 1.1) e = e * e * (3 - 2 * e)
		p.sx, p.sy = p.x + (p.X + sin(a) * p.r - p.x) * e, p.y + (p.Y + sin(a * 1.31 + p.vy * 2.1) * p.r - p.y) * e
		p.z = 0
		if p.t < p.dl - .12 then
			local s = p.sw
			if not s then s = { wy = true, ro = SWR, dl = 1, dmg = 0, kto = p.kto, kolor = cSW } p.sw = s end
			s.x, s.y, s.t = p.sx, p.sy, .9
			if not table.find(Be.strefy, s) then table.insert(Be.strefy, s) end
		end
		return floor(G.kat(p.sx - p.x, p.sy - p.y) / 45 + .5) % 8 * 2 + floor(p.t * 6) % 2
	end
	require(script.Parent.Zlom).KL.rreflektor = Y.KL.rreflektor -- Bestie.luau przepisuje klatki przy wczytaniu, a ta powstaje dopiero tutaj; bez tego gość nie widzi kręgów
	-- wszystkie koty na placu, nie tylko ten, na którego patrzy boss
	local function koty(w)
		local Ra = require(script.Parent.Razem)
		if Ra.ile < 2 then return { kot } end
		local l = {}
		Ra.moj() table.insert(l, { x = kot.x, y = kot.y, hp = kot.hp, anim = kot.anim }) Ra.cel(w)
		for _, k in Ra.inni do if k.gotowy then table.insert(l, k) end end
		return l
	end
	function AT.rswiatla(w, dt, dx, dy, d, fa, q)
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if w.t > .45 and not q.x then
			q.x, w.swi = true, {}
			local a0 = los(0, 2 * pi)
			for i = 1, 3 do
				local a = a0 + i * 2 * pi / 3
				local l = max(3, brzeg(w.dx, w.dy, cos(a), sin(a), 17) - .8)
				local X, Y_ = w.dx + cos(a) * l, w.dy + sin(a) * l
				local p = { typ = "rreflektor", x = X, y = Y_, z = 0, X0 = X, Y0 = Y_, X = w.dx, Y = w.dy, t = 0, dl = 9 + fa, spad = 0, vx = .52 + fa * .08, vy = a, r = 7.5, kto = w }
				table.insert(N.poc, p) table.insert(w.swi, p) sypnij(X, Y_, .8, 8, N.ZIEM, 5)
			end
			G.dzwiek("g_dzwon", .8, 1.7) G.dzwiek("g_prad", .6, .8) G.wstrzas(3)
		end
		if w.t > 1.5 then dosc(w, .2) end
	end
	local WRYTY = { stoi = true, idzie = true, rplecy = true, rzuca = true, rgazety = true } -- w czym da się mu przerwać
	local function swiatla(w, dt)
		w.wryt = max(0, (w.wryt or 0) - dt)
		local l = nil
		for i = #w.swi, 1, -1 do
			local p = w.swi[i]
			if p.t > p.dl - .15 or not table.find(N.poc, p) then table.remove(w.swi, i) continue end
			Y.KL.rreflektor(p) p.nie = max(0, (p.nie or 1.2) - dt)
			if p.nie <= 0 then
				l = l or koty(w)
				for _, k in l do
					if k.hp > 0 and k.anim ~= "zryw" and (k.x - p.sx) ^ 2 + (k.y - p.sy) ^ 2 < SWR * SWR then
						p.nie = 1.7
						local X, Y_, n, a0 = k.x, k.y, 8, los(0, 1)
						Be.strefa(X, Y_, 1.8, .85, sila(w, 25, 32), w, function(a, b) sypnij(a, b, 1.3, 14, SMI, 6) G.dzwiek("puszka", 1, .8) G.dzwiek("cialo", .8, .8) G.wstrzas(3) end)
						for j = 1, n do local a = (j + a0) * 2 * pi / n table.insert(N.poc, { typ = "rsmiec", x = X + cos(a) * 9, y = Y_ + sin(a) * 9, z = 1, vx = -cos(a) * 10.6, vy = -sin(a) * 10.6, t = 0, dl = .85, przez = true, dmg = sila(w, 18, 23), kto = w }) end
						G.dzwiek("g_dzwon", 1, 1.9)
						break
					end
				end
				if w.wryt <= 0 and WRYTY[w.stan] and (w.x - p.sx) ^ 2 + (w.y - p.sy) ^ 2 < SWR * SWR then w.wryt, w.ileS, w.q = 5, nil, nil nowyStan(w, "rwryty") G.dzwiek("g_dzwon", 1, 1.5) G.krag(p.sx, p.sy, SWR, .4) end
			end
		end
		if #w.swi < 1 then w.swi = nil end
	end
	function AT.rwryty(w) if w.t > 1.8 then dosc(w, .2) end end
	-- BAD PRESS: gazeta za gazetą, raz prosto w kotka, raz tam, dokąd biegnie; trafiona strona zasłania graczowi ekran (efekt "gazeta")
	function AT.rgazety(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local ile, co = 2 + fa, .56 - fa * .05
		obrot(w, G.cel(w, dx, dy), 360 * dt)
		if q.n < ile and w.t > .35 + q.n * co then
			q.n += 1
			local s = q.n % 2 == 1 and .1 or .6
			local r = G.kat(kot.x + G.zx(w, s) - w.x, kot.y + G.zy(w, s) - w.y) local u, v = G.kier(r)
			local l = max(3, brzeg(w.x, w.y, u, v, 14))
			Be.pas(w.x, w.y, r, l, .85, .62, 0, w, function()
				if w.hp <= 0 then return end
				table.insert(N.poc, { typ = "rgazeta", x = w.x + u * 1.4, y = w.y + v * 1.4, z = .8, vx = u * 17, vy = v * 17, t = 0, dl = max(.1, (l - 1.4) / 17), r = 1, dmg = sila(w, 15, 19), kto = w, ef = "gazeta" }) G.dzwiek("papier", 1, 1.2) G.dzwiek("rzut", .7, 1.3)
			end, { od = 1.3 })
		end
		if w.t > .35 + ile * co + .7 then dosc(w, .45) end
	end
	-- pokrywy od śmietników odbijają się od ścian
	function AT.rpokrywy(w, dt, dx, dy, d, fa, q)
		local n = 2 + fa
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 460 * dt)
		elseif not q.r then
			q.r = w.rot
			for i = 1, n do local r = q.r + (i - (n + 1) / 2) * 32 local u, v = G.kier(r) Be.pas(w.x, w.y, r, max(2.4, brzeg(w.x, w.y, u, v, 9)), .8, .75, 0, w, nil, { od = 1.4 }) end
			G.dzwiek("puszka", 1, 1.1)
		elseif w.t > 1.05 and not q.x then
			q.x = true G.dzwiek("puszka", 1, .8) G.dzwiek("rzut", .9, .8)
			for i = 1, n do local u, v = G.kier(q.r + (i - (n + 1) / 2) * 32) table.insert(N.poc, { typ = "rpokrywa", x = w.x + u * 1.5, y = w.y + v * 1.5, z = .6, vx = u * 10.5, vy = v * 10.5, t = 0, dl = 3 + fa * .4, r = 1, odb = true, dmg = sila(w, 17, 22), kto = w }) end
		end
		if w.t > 1.9 then dosc(w, .3) end -- pokrywy jeszcze latają, a on już rusza dalej
	end
	-- wciska WIELKI CZERWONY GUZIK: prasy zrzucają kostki złomu rząd za rzędem, w każdym rzędzie jest jedna przerwa, obok poprzedniej
	function AT.rprasy(w, dt, dx, dy, d, fa, q)
		if not q.a then
			q.a, q.x, q.y, q.n, q.ile, q.p, q.sp = g:NextInteger(0, 3) * 90, kot.x, kot.y, 0, 5, g:NextInteger(-1, 1), {}
			G.dzwiek("klik", 1, .6) G.dzwiek("g_zebatka", 1.2, .6) G.wstrzas(3)
		end
		if q.n < q.ile * (fa > 2 and 2 or 1) and w.t > .45 + q.n * .55 then
			if q.n == q.ile then q.a += 90 q.x, q.y = kot.x, kot.y q.p = g:NextInteger(-1, 1) end -- druga seria idzie w poprzek pierwszej
			local u, v = G.kier(q.a) local k = q.n % q.ile - (q.ile - 1) / 2
			for i = -3, 3 do if i ~= q.p then
				local X, Y_ = q.x + u * k * 3.2 - v * i * 3.2, q.y + v * k * 3.2 + u * i * 3.2
				if not G.zajete(X, Y_) then
					table.insert(q.sp, { w.t + .75, X, Y_ }) -- kostka leci dopiero pod koniec, żeby nie zasłaniała kół
					Be.strefa(X, Y_, 1.7, 1.15, sila(w, 27, 35), w, function(a, b) sypnij(a, b, 1.3, 8, { PAL.rdza, PAL.nieb, PAL.stal, PAL.zloto }, 6) if i % 3 == 0 then G.dzwiek("rozpad", .7, .8) G.wstrzas(3) end end)
				end
			end end
			q.n += 1 q.p = math.clamp(q.p + g:NextInteger(0, 1) * 2 - 1, -2, 2)
		end
		while q.sp[1] and w.t >= q.sp[1][1] do local e = table.remove(q.sp, 1) table.insert(N.poc, { typ = "rkostka", x = e[2], y = e[3], z = 11, X0 = e[2], Y0 = e[3], X = e[2], Y = e[3], t = 0, dl = .4, spad = 11 }) end
		if w.t > .45 + q.ile * (fa > 2 and 2 or 1) * .55 + 1 then dosc(w, .5) end
	end
	local LI_R = { { "rzuca", 2, 40 }, { "rpokrywy", 0, 40 }, { "rkosci", 0, 40 }, { "rgazety", 0, 40 }, { "rswiatla", 0, 40, 1, function(w) return not w.swi end }, { "rprasy", 0, 40, 2 } }

	function RU.racco(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = faza(w)
		if fa ~= (w.fazaB or 1) then w.fazaB = fa w.q = nil N.czysc(w) w.ileS = nil nowyStan(w, "ryczy") w.wol = fa return end
		if w.swi then swiatla(w, dt) end
		if zagraj(w, dt, dx, dy, d, fa) then return end
		if w.stan == "ryczy" then ryk(w, dt, fa, { { "szop", 1 + fa }, { "puszek", fa } })
		elseif w.stan == "rzuca" then
			w.ileS = w.ileS or 0 obrot(w, G.cel(w, dx, dy), 300 * dt)
			if w.ileS < 2 + fa * 2 and w.t > .3 + w.ileS * .32 then
				w.ileS += 1
				local a, r = los(0, 2 * pi), w.ileS % 2 == 1 and .4 or los(1.5, 4.5)
				local X, Y_ = G.wolne(kot.x + G.zx(w, .7) + cos(a) * r, kot.y + G.zy(w, .7) + sin(a) * r)
				worek(w, X, Y_)
			end
			if w.t > .3 + (2 + fa * 2) * .32 + .5 then w.ileS = nil nowyStan(w, "stoi") w.odp = .4 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .6) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 270 * dt)
			if w.odp <= 0 then
				w.nr = (w.nr or 0) + 1
				if w.nr % 2 == 1 and d < 7 then if abs(r) < 45 then nowyStan(w, "rplecy") else w.nr -= 1 end return end
				local n = wybierz(w, LI_R, d, fa)
				if n then nowyStan(w, n) return end
			end
			if d > 3.4 then w.stan = "idzie" gonKota(w, dx, dy, 4.6 + fa * .4, dt) else w.stan = "stoi" end
		end
	end

	-- Magnus: buja magnesem jak kulą do burzenia, ciągnie kota wiązką, ściąga złom z całego placu i ciska autami
	-- WRECKING BALL: magnes buja się na linie w lewo i w prawo, a Magnus z każdym wahnięciem podjeżdża o krok; ślad na ziemi widać wcześniej i zapełnia się w tę stronę, w którą leci magnes
	function AT.mwahadlo(w, dt, dx, dy, d, fa, q)
		local n, P = WAH[fa][1], WAH[fa][2]
		if w.t < .35 then obrot(w, G.cel(w, dx, dy), 320 * dt) return end
		if not q.n then
			q.n, q.r, q.x, q.y = 0, w.rot, w.x, w.y q.u, q.v = G.kier(w.rot)
			q.kr = max(0, min(2.3, (brzeg(w.x, w.y, q.u, q.v, 14) - 2.4) / (n - 1)))
		end
		local sr = WAH0 + (q.n + .5) * P -- kiedy magnes przelatuje środkiem
		if q.n < n and w.t > sr - .8 then
			local k, s = q.n, q.n % 2 == 0 and 1 or -1 q.n += 1
			local X, Y_ = q.x + q.u * q.kr * k, q.y + q.v * q.kr * k
			for i = -1, 1 do
				local r = q.r + i * 45
				Be.stozek(X, Y_, r, 23, 6.4, max(.4, sr - w.t - i * s * .11), sila(w, 33, 42), w, function() local x, y = G.kier(r) sypnij(X + x * 4.4, Y_ + y * 4.4, 1.6, 7, ISK, 7) if i == 0 then G.dzwiek("wielkie", .8, 1) G.dzwiek("rzmetal", .6, .6) G.wstrzas(5) end end, { od = 1.9 })
			end
		end
		-- podjeżdża między jednym wahnięciem a drugim
		local u = max(0, (w.t - WAH0) / P) local j = floor(u) local e = u - j
		local gdzie = math.clamp(j + (e > .75 and (e - .75) * 2 or e < .25 and (e - .25) * 2 or 0), 0, n - 1) * q.kr
		G.rusz(w, q.x + q.u * gdzie - w.x, q.y + q.v * gdzie - w.y)
		if j ~= q.j and j < n and w.t > WAH0 then q.j = j G.dzwiek("rzut", 1, .45) end
		if w.t > WAH0 + n * P + .35 then dosc(w, .55) end
	end
	-- ORBIT: sprasowane auta zlatują się z placu i krążą dookoła niego coraz szerszym kołem, a kotek przebiega między nimi; następne koło kręci się w drugą stronę
	function AT.morbit(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		if q.n < fa and w.t > .25 + q.n * 1.9 then
			q.n += 1
			local ile, a0, x0, y0, s = fa == 3 and 5 or 4, los(0, 2 * pi), w.x, w.y, q.n % 2 == 1 and 1 or 2
			for i = 1, ile do
				local a = a0 + i / ile * 2 * pi
				local X, Y_ = x0 + cos(a) * 3.8, y0 + sin(a) * 3.8
				table.insert(N.poc, { typ = "auto", x = x0 + cos(a) * 13, y = y0 + sin(a) * 13, z = 4.5, X0 = x0 + cos(a) * 13, Y0 = y0 + sin(a) * 13, X = X, Y = Y_, t = 0, dl = .95 })
				Be.strefa(X, Y_, 1.6, .95, sila(w, 27, 34), w, function(p, e)
					sypnij(p, e, 1.2, 7, N.ZIEM, 5) if i == 1 then G.dzwiek("rozpad", .8, .8) G.wstrzas(3) end
					if w.hp > 0 then table.insert(N.poc, { typ = "mauto", x = p, y = e, z = .2, X = x0, Y = y0, spad = s, vx = 0, vy = 0, t = 0, dl = 5, r = 1.35, przez = true, dmg = sila(w, 27, 34), kto = w }) end
				end)
			end
			G.dzwiek("chaos", 1, .7) G.dzwiek("g_zebatka", .8, .6)
		end
		if g:NextNumber() < dt * 14 then local a = los(0, 2 * pi) G.kostka(w.x + cos(a) * 3, w.y + sin(a) * 3, .4, ISK[g:NextInteger(1, 3)], 2) end
		if w.t > .25 + (fa - 1) * 1.9 + 3 then dosc(w, .5) end
	end
	-- wiązka magnesu szarpie kotka pod magnes: najpierw jedna, potem wachlarz, a na końcu łapie raz z jednej, raz z drugiej strony (trzeba przeskakiwać na tę drugą)
	function AT.promien(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local ile, P = fa == 3 and 4 or 1, .85
		if q.n < ile and w.t > q.n * P then
			q.n += 1
			q.str = q.str or g:NextInteger(0, 1) * 2 - 1
			local a, s, n = G.zar(w, fa == 3 and .6 or .8), q.n % 2 == 1 and q.str or -q.str, fa == 1 and 1 or 3
			for i = 1, n do Be.promien({ x = w.x, y = w.y, a = fa == 3 and a + s * (.05 + (i - 1) * .4) or a + (i - (n + 1) / 2) * .5, da = 0, od = 2.4, za = 22, uprz = fa == 3 and .8 or 1, dl = fa == 3 and .3 or .45, sz = .8, dmg = sila(w, 14, 19), kto = w, ciag = 23, kol = 3 }) end
			w.rot = G.cel(w, dx, dy) G.dzwiek("zryw", 1, .5)
		end
		if g:NextNumber() < dt * 20 then local a, r = los(0, 2 * pi), los(3, 7) G.kostka(w.x + cos(a) * r, w.y + sin(a) * r, .4, ISK[g:NextInteger(1, 3)], 2) end
		if w.t > (ile - 1) * P + 1.6 then if d < 6.4 then w.rot = G.cel(w, dx, dy) w.q = nil w.nr += 1 nowyStan(w, "mwahadlo") else dosc(w, .4) end end
	end
	-- magnes na linie zatacza koło: bezpiecznie jest tuż przy nim albo za łańcuchem; w drugiej fazie zawraca, w trzeciej ma dwa ramiona
	function AT.mwir(w, dt, dx, dy, d, fa, q)
		if not q.a then q.k = g:NextInteger(0, 1) * 2 - 1 q.a, q.n, q.i = G.cel(w, dx, dy) - q.k * 110, 0, 0 q.ile = fa == 2 and 15 or 9 G.dzwiek("g_zebatka", 1.2, .6) end
		if q.n < q.ile and w.t > .2 + q.n * .24 then
			local a = q.a + q.i * 45 * q.k
			for i = 0, fa > 2 and 1 or 0 do
				Be.stozek(w.x, w.y, a + i * 180, 22.5, 9.4, .95, sila(w, 28, 36), w, function() local x, y = G.kier(a + i * 180) for r = 4, 9, 2.5 do sypnij(w.x + x * r, w.y + y * r, 1, 4, ISK, 6) end G.dzwiek("uderzenie", .7, .7) G.wstrzas(2.5) end, { od = 3.7 })
			end
			q.n += 1 q.i += 1
			if fa == 2 and q.n == 8 then q.k = -q.k q.a, q.i = a, 1 end
		end
		obrot(w, q.a + max(0, (w.t - 1.15) / .24 - (q.n > 8 and fa == 2 and 8 or 0)) * 45 * q.k, 420 * dt)
		if w.t > .2 + q.ile * .24 + 1 then if d < 6 then w.q = nil w.nr += 1 w.rot = G.cel(w, dx, dy) nowyStan(w, "mwahadlo") else dosc(w, .4) end end
	end
	-- POLARITY: świeci na niebiesko i przyciąga wszystko do siebie, wali, a potem odwraca biegun: świeci na czerwono, a złom strzela na boki pierścieniami
	function AT.mpole(w, dt, dx, dy, d, fa, q)
		if not q.x then
			q.x, q.n = true, 0 G.dzwiek("chaos", 1, .6) Be.ciag(w.x, w.y, 16, 4 + fa * .4, 2, w)
			Be.strefa(w.x, w.y, 4.5, 2.3, sila(w, 38, 48), w, function(X, Y_) G.wstrzas(8) G.dzwiek("wielkie", 1, .8) sypnij(X, Y_, 3.4, 26, ISK, 9) end)
		end
		if w.t < 2.2 and g:NextNumber() < dt * 30 then local a, r = los(0, 2 * pi), los(4, 11) G.kostka(w.x + cos(a) * r, w.y + sin(a) * r, .6, ISK[g:NextInteger(1, 3)], 2) end
		if w.t < 1.9 and w.t > (q.kr or 0) * .45 then q.kr = (q.kr or 0) + 1 G.krag(w.x, w.y, 9 - q.kr * 1.4, .4, cNIE) end -- niebieskie kręgi schodzą się do niego, czerwone uciekają
		if q.n < fa and w.t > 2.35 + q.n * .5 then
			G.krag(w.x, w.y, 4 + q.n * 1.5, .45, cCZE)
			local ile = 10 + fa * 2 q.f = q.f or los(0, 1) q.n += 1
			for i = 1, ile do local a = (i + q.n * .5 + q.f) / ile * 2 * pi table.insert(N.poc, { typ = "zlomek", x = w.x + cos(a) * 2.6, y = w.y + sin(a) * 2.6, z = .8, vx = cos(a) * 9.5, vy = sin(a) * 9.5, t = 0, dl = 1.5, dmg = sila(w, 20, 26), kto = w }) end
			G.dzwiek("rzmetal", 1, .8) G.wstrzas(3)
		end
		if w.t > 2.35 + fa * .5 + .5 then dosc(w, .5) end
	end
	-- ciska samochodami: po uderzeniu odłamki lecą w osiem stron
	function AT.mrzut(w, dt, dx, dy, d, fa, q)
		q.n = q.n or 0
		local f = w.t - q.n * 1.1
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if q.n < fa and f > .55 then
			q.n += 1 q.ud = w.t
			local X, Y_ = G.wolne(kot.x + G.zx(w, .8), kot.y + G.zy(w, .8))
			table.insert(N.poc, { typ = "auto", x = w.x, y = w.y, z = 4.5, X0 = w.x, Y0 = w.y, X = X, Y = Y_, t = 0, dl = 1 })
			Be.strefa(X, Y_, 2.5, 1, sila(w, 34, 43), w, function(a, b)
				sypnij(a, b, 1.9, 16, { PAL.nieb, PAL.rdza, PAL.stal, PAL.latarnia }, 8) G.dzwiek("rozpad", 1, .7) G.wstrzas(5)
				local o = los(0, 1) for i = 1, 8 do local c = (i + o) * pi / 4 table.insert(N.poc, { typ = "zlomek", x = a + cos(c) * 1.4, y = b + sin(c) * 1.4, z = .8, vx = cos(c) * 10, vy = sin(c) * 10, t = 0, dl = .7 + fa * .1, dmg = sila(w, 18, 24), kto = w }) end
			end)
			G.dzwiek("wielkie", .6, 1.4) G.dzwiek("rzut", 1, .5)
		end
		if w.t > fa * 1.1 + .9 then dosc(w, .6) end
	end
	local LI_M = { { "promien", 0, 40 }, { "deszcz", 0, 40 }, { "morbit", 0, 40 }, { "mwir", 0, 13 }, { "mpole", 0, 40 }, { "mrzut", 3, 40 } }

	function RU.magnus(w, dt, dx, dy, d, gon)
		w.t += dt
		local fa = faza(w)
		if fa ~= (w.fazaB or 1) then w.fazaB = fa w.q = nil N.czysc(w) w.ileS = nil nowyStan(w, "ryczy") w.wol = fa return end
		if zagraj(w, dt, dx, dy, d, fa) then return end
		if w.stan == "ryczy" then ryk(w, dt, fa, { { "puszek", 1 + fa }, { "dron", fa - 1 } })
		elseif w.stan == "deszcz" then
			-- złom z brzegów placu leci do magnesu: groźne jest to, co nadlatuje zza pleców
			w.ile_ = w.ile_ or 0
			local n = 2 + fa
			if w.ile_ < n and w.t > .5 + w.ile_ * .8 then
				w.ile_ += 1
				local a0, v, ile = los(0, 2 * pi), 9 + fa, 5 + fa * 2
				for i = 1, ile do
					local a = a0 + i / ile * 2 * pi
					local X, Y_ = w.x + cos(a) * 12.5, w.y + sin(a) * 12.5
					local q, e = G.wolne(X, Y_)
					if (q - X) ^ 2 + (e - Y_) ^ 2 < 4 then
						Be.strefa(q, e, .9, .7, sila(w, 10, 14), w, function(p, r)
							local ax, ay = w.x - p, w.y - r local l = max(.1, sqrt(ax * ax + ay * ay))
							table.insert(N.poc, { typ = "zlomek", x = p, y = r, z = .8, vx = ax / l * v, vy = ay / l * v, t = 0, dl = max(.1, (l - w.r) / v), dmg = sila(w, 18, 24), kto = w })
						end)
					end
				end
				G.dzwiek("rzmetal", .8, .7) G.wstrzas(2)
			end
			if w.t > .5 + n * .8 + 1.2 then w.ile_ = nil nowyStan(w, "stoi") w.odp = .4 end
		else
			if not gon then return true end
			w.odp = max(0, (w.odp or .8) - dt)
			local r = obrot(w, G.cel(w, dx, dy), 190 * dt)
			if w.odp <= 0 then
				w.nr = (w.nr or 0) + 1
				if w.nr % 2 == 1 and d < 6.6 then if abs(r) < 45 then nowyStan(w, "mwahadlo") else w.nr -= 1 end return end
				local n = wybierz(w, LI_M, d, fa)
				if n then nowyStan(w, n) return end
			end
			if d > 4.2 then w.stan = "idzie" gonKota(w, dx, dy, 3.4 + fa * .45, dt) else w.stan = "stoi" end
		end
	end
end

-- ---------- który obrazek ----------
function Y.rysuj(w, duszek, czas, r)
	local ty, st = w.typ, w.stan
	local f4, f8, f2 = floor(czas * 4 + w.faza) % 4, floor(w.faza) % 8, floor(czas * 6) % 2
	if ty == "puszek" then
		local f = st == "idzie" and 4 + f8 or st == "mierzy" and 12 + floor(w.t * (6 + w.t * 14)) % 2 or f4
		return duszek(`Yp{r}{f}`, Y.puszek, r * 22.5, f)
	elseif ty == "dron" then
		local f = st == "mierzy" and 4 + floor(w.t * 12) % 2 or floor(czas * 14 + w.faza) % 4
		return duszek(`Yd{r}{f}`, Y.dron, r * 22.5, f)
	end
	local an, f = "stoi", f4
	if ty == "spawacz" then
		if st == "idzie" then an, f = "idzie", f8 elseif st == "rzuca" then an, f = "pali", floor(czas * 14) % 2 end
		return duszek(`Ys{an}{r}{f}`, Y.spawacz, r * 22.5, an, f)
	elseif ty == "racco" then
		if w.pod then return nil end
		local fa, t = w.fazaB or 1, w.t
		-- w którą stronę jedzie bokiem: z ruchu widzianego u tego gracza
		local a = math.rad(w.rot) local bok = (w.x - (w.rsx or w.x)) * cos(a) + (w.y - (w.rsy or w.y)) * sin(a) w.rsx, w.rsy = w.x, w.y
		if st == "idzie" then an, f = "idzie", f8
		elseif st == "rzuca" then an, f = "rzuca", floor(t / .1) % 4
		elseif st == "ryczy" or st == "skok" or st == "rprasy" or st == "rswiatla" then an, f = "ryczy", f2
		elseif st == "rpokrywy" then an, f = "rzuca", t < 1.05 and min(2, floor(t * 3)) or 3
		elseif st == "rplecy" then
			local D = PLECY[fa] local e = t % D r = r // 2 * 2
			if abs(bok) > .05 then w.bokS = bok > 0 and 2 or 0 end
			if e < .6 then an, f = "slizg", (w.bokS or 0) + floor(e * 16) % 2 else an, f = "zamiata", e < D - .3 and (e < .7 and 0 or 1) or e < D - .2 and 2 or e < D - .08 and 3 or 4 end
		elseif st == "rkosci" then local e = t % KOSCI[fa] if e < .5 then an, f, r = "kosci", floor(e * 12) % 3, r // 2 * 2 elseif e < .8 then an, f = "rzuca", 3 end
		elseif st == "rgazety" then f = floor(t / .13) % 4 if f < 3 then an, r = "gazeta", r // 2 * 2 else an = "rzuca" end
		elseif st == "rwryty" then an, f, r = "wryty", floor(czas * 14) % 2, r // 2 * 2 end
		return duszek(`Yr{an}{r}{f}`, Y.racco, r * 22.5, an, f)
	end
	local oczy = w.skl or 2
	if st == "idzie" then an, f = "idzie", floor(w.faza * 1.4) % 4
	elseif st == "promien" or st == "deszcz" then an, f = "ciag", f2
	elseif st == "mpole" then if w.t < 2.2 then an, f, r = "pnieb", f2, r // 2 * 2 elseif w.t < 2.4 then an, f = "bije", 3 else an, f, r = "pczer", f2, r // 2 * 2 end
	elseif st == "mwahadlo" then
		local n, P = WAH[w.fazaB or 1][1], WAH[w.fazaB or 1][2]
		local u = (w.t - WAH0) / P local j = min(floor(u), n - 1)
		local e = u < 0 and w.t / WAH0 or cos(min(1, u - j) * pi) * (j % 2 == 0 and 1 or -1)
		an, f, r = "wah", floor(3.5 + e * 3), r // 2 * 2
	elseif st == "mwir" then an, f = "bije", 3
	elseif st == "mrzut" then local u = w.t % 1.1 if w.t > 3.3 then u = 1 end if u < .55 then an, f = "gora", f2 else an, f = "bije", u < .75 and 3 or 5 end
	elseif st == "morbit" then an, f = "gora", f2
	elseif st == "ryczy" then an, f = "ryczy", f2
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or 0 end
	return duszek(`Ym{an}{r}{f}{oczy}`, Y.magnus, r * 22.5, an, f, oczy)
end
-- co policzyć zawczasu, gdy kotek jedzie na dalszy plac
function Y.zadania(l, duszek)
	for r = 0, 15 do
		for f = 0, 13 do table.insert(l, function() duszek(`Yp{r}{f}`, Y.puszek, r * 22.5, f) end) end
		for f = 0, 5 do table.insert(l, function() duszek(`Yd{r}{f}`, Y.dron, r * 22.5, f) end) end
		for an, n in { idzie = 8, stoi = 4, pali = 2 } do for f = 0, n - 1 do table.insert(l, function() duszek(`Ys{an}{r}{f}`, Y.spawacz, r * 22.5, an, f) end) end end
	end
	-- nowe pozy bossów i ich pociski
	for r = 0, 14, 2 do
		for an, n in { slizg = 4, zamiata = 5, kosci = 3, gazeta = 3, wryty = 2 } do for f = 0, n - 1 do table.insert(l, function() duszek(`Yr{an}{r}{f}`, Y.racco, r * 22.5, an, f) end) end end
		for an, n in { wah = 7, pnieb = 2, pczer = 2 } do for f = 0, n - 1 do table.insert(l, function() duszek(`Ym{an}{r}{f}2`, Y.magnus, r * 22.5, an, f, 2) end) end end
	end
	for n, ile in { rkosc = 8, rkosc1 = 8, rkosc2 = 8, rkosc3 = 8, rkosc4 = 8, rkosc5 = 8, rkosc6 = 8, rgazeta = 8, rsmuga = 24, rreflektor = 16, rsmiec = 12, mauto = 8 } do for f = 0, ile - 1 do table.insert(l, function() duszek("be" .. n .. f, Y.POC[n], f) end) end end
end
return Y
