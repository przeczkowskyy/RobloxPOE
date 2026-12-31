--!native
--!optimize 2
-- Bagno: wygląd mieszkańców i rzeczy leżących na ziemi (0,1 klocka, przód patrzy na -y). Zachowanie i ataki są w Las2.luau, wielki żółw w Las2c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min = math.sin, math.cos, math.abs, math.pi, math.max, math.min
local INK, PAP, SL = PAL.tusz, PAL.papier, PAL.l2sluz
-- zaokrąglona bryła z trzech klocków: w = szerokość, d = głębokość
local function owal(o, x, y, z, w, d, h, c) o:m(x, y, z, w, d * .52, h, c) o:m(x, y, z, w * .56, d, h, c) o:m(x, y, z, w * .84, d * .84, h, c) end
M.owal = owal
local function kr(o, z, r, h, c) owal(o, 0, 0, z, r, r, h, c) end

-- ---------- kijanka z nogami: 0-3 stoi, 4-11 biegnie, 12-13 przysiada, 14 ślizg, 15-16 leży i kręci oczami ----------
function M.kijanka(rot, f)
	local o = R.model(rot, 1.3)
	local A, C, J = PAL.niebc, PAL.mapa, PAL.niebj
	local bob, og, prz, sz, dl = 0, 0, 0, 1, 1
	local bieg, fa = f > 3 and f < 12, (f - 4) / 8 * 2 * pi
	if f < 4 then bob, og = ({ 0, .4, .7, .4 })[f + 1], ({ -16, -4, 14, 4 })[f + 1] elseif bieg then bob, og, prz = abs(sin(fa)) * 1.6, sin(fa) * 34, 6
	elseif f < 14 then bob, og, prz, sz, dl = -.9, f == 12 and 26 or -26, -14, 1.12, .9 elseif f == 14 then bob, prz, sz, dl = -1.4, 4, .84, 1.24 else bob, og, prz = -1.5, f == 15 and 30 or -30, 0 end
	-- nóżki dopiero co wyrosły
	for q = -1, 1, 2 do
		local r = bieg and sin(fa + (q > 0 and 0 or pi)) or 0
		if f == 14 then o:m(q * 2.6, 5.4, .3, 1.5, 4.6, 1.3, PAL.guzik) o:m(q * 2.8, 8, .2, 2.4, 1.6, 1.1, PAL.zielj)
		elseif f > 14 then o:m(q * 5, 1.6, .3, 4, 1.5, 1.3, PAL.guzik) o:m(q * 7, 1, .2, 1.6, 2.6, 1.1, PAL.zielj)
		else o:m(q * 2.8, 1 - r * 1.6, max(0, r) * 1.2, 1.7, 1.9, 3.4, PAL.guzik) o:m(q * 3, -.2 - r * 1.6, max(0, r) * 1.2, 2.8, 3.4, 1, PAL.zielj) end
	end
	local b = o:at(0, 0, (2.4 + bob) * .1, 0, 1, prz, f > 14 and (f == 15 and 9 or -9) or 0)
	owal(b, 0, 0, 0, 8.6 * sz, 8.4 * dl, 1.4, J) owal(b, 0, 0, 1.2, 9.6 * sz, 9.4 * dl, 4, A) owal(b, 0, .3, 5, 7.2 * sz, 7 * dl, 1.4, A)
	for _, q in { { -2.4, 2.4, 1.4 }, { 1.8, 2.8, 1.8 }, { .2, .6, 1.2 } } do b:m(q[1], q[2], 6.2, q[3], q[3], .5, C) end
	-- ogon z płetwą, wachluje na boki
	local t = b:at(0, .4 * dl, .16, og * .4)
	for i = 0, 3 do t:m(0, 1.6, -.2 + i * .1, 2.4 - i * .45, 3.4, 2.6 - i * .3, A) t:m(0, 1.6, 1.2 - i * .1, .7, 3.4, ({ 3.2, 4.2, 3.6, 2 })[i + 1], J) t:m(0, 1.6, -1.6 + i * .3, .7, 3.4, 1.6, J) t = t:at(0, .3, 0, og * .8 + (f == 14 and (i % 2 * 24 - 12) or 0)) end
	-- wielkie żółte oczy i pysk od ucha do ucha
	local y = -4.5 * dl
	for q = -1, 1, 2 do
		b:m(q * 2.5 * sz, y + 1, 4.2, 3.2, 2.6, 3.2, A) b:m(q * 2.5 * sz, y - .3, 4.7, 2.5, .5, 2.4, PAL.blysk)
		if f > 14 then b:m(q * 2.5 * sz, y - .6, 5.7, 2, .4, .5, INK) b:m(q * 2.5 * sz, y - .6, 4.9, .5, .4, 2, INK) else b:m(q * 2.2 * sz, y - .6, 4.8, 1, .4, f > 11 and 1.4 or 2, INK) end
	end
	b:m(0, y - .3, 1.8, 5.6 * sz, .5, f > 11 and 1.8 or .8, INK) if f > 11 and f < 15 then for i = -1, 1 do b:m(i * 1.6, y - .5, 2.8, .8, .3, .8, PAP) end end
	if f > 14 then b:m(1, y - .8, .6, 1.8, 1.4, 1.6, PAL.roz) end
	return R.duszek(o, { prog = .45 })
end

-- ---------- komar: 0-3 wisi, 4-5 celuje, 6 nurkuje, 7-8 żądło w ziemi; syt = opity ----------
function M.komar(rot, f, syt)
	local o = R.model(rot, 1.75)
	local prz = f < 4 and -4 or f < 6 and 34 or f == 6 and 14 or 74
	local b = o:at(0, 0, f > 6 and .34 or 0, 0, 1, prz, f > 6 and (f == 7 and 7 or -7) or 0)
	local A, J = PAL.mrokc, PAL.stalj
	-- nogi: długie i chude, zwisają
	for q = -1, 1, 2 do for i = 0, 1 do
		local n = b:at(q * .16, i * .2 - .06, .04, q * (118 - i * 66), 1, f == 6 and -18 or -14 + (f % 2) * 4)
		n:m(0, -2.6, 0, .5, 5.4, .5, PAL.szary) local u = n:at(0, -.52, 0, 0, 1, f == 6 and -10 or 74) u:m(0, -2.6, 0, .5, 5.4, .5, PAL.szary)
	end end
	owal(b, 0, 0, -.4, 4.4, 4.6, 3.8, A) b:m(0, .4, 3.2, 2, 2.4, .8, PAL.szary) b:m(0, -.2, 2, 4.7, 1.2, 1, J)
	-- odwłok w paski; opity robi się okrągły i czerwony
	local t = b:at(0, .2, .16, 0, 1, f > 6 and 10 or -20)
	if syt then owal(t, 0, 4.4, -4, 7, 8, 1.4, PAL.czerc) owal(t, 0, 4.4, -2.8, 8.4, 9, 4.4, PAL.czer) owal(t, 0, 4.2, 1.4, 6, 6.6, 1.2, PAL.czerj) t:m(-1.6, 2, 2.5, 1.6, 2.4, .5, PAP) t:m(0, 9.4, -1.6, 1.6, 1.6, 1.6, A)
	else for i = 0, 4 do t:m(0, 1.6 + i * 1.5, -1.1 + i * .12, 3.4 - i * .4, 1.6, 2.9 - i * .35, i % 2 == 0 and A or J) end end
	-- głowa: wielkie czerwone oczy i żądło jak szpada
	local h = b:at(0, -.26, .08, 0, 1, f > 3 and 0 or 10)
	h:m(0, -.6, -.4, 2.6, 2.6, 2.8, A) for q = -1, 1, 2 do h:m(q * 1.5, -1.1, .1, 1.9, 2.2, 2.4, PAL.czer) h:m(q * 1.6, -2.3, 1.4, .8, .3, .7, PAP) h:m(q * .7, -2.4, 2.2, .4, 2.6, .4, INK) h:m(q * 1.2, -3.8, 2.4, .9, .5, .4, PAL.szaryj) end
	h:m(0, -3, -.2, 1, 3, 1, PAL.szary) h:m(0, -6.2, 0, .6, f == 4 and 5 or 6.4, .6, f == 5 and PAL.czerj or J)
	if syt then h:m(0, -1.6, -1.5, 3, .5, 1.5, PAP) h:m(0, -1.7, -2.4, 1.8, .4, 1.1, PAP) end -- serwetka pod brodą
	-- skrzydła migają: w górze, płasko, w dole
	local k = f > 6 and ({ 60, 40 })[f - 6] or f == 6 and 12 or ({ 52, 8, -30, 8 })[f % 4 + 1]
	for q = -1, 1, 2 do local s = b:at(q * .1, 0, .34, q * -24, 1, 0, -q * k) s:m(q * 3.6, .6, 0, 6.4, 2.6, .35, PAL.pustka) s:m(q * 4.6, 1, .1, 5.6, 1.4, .35, PAP) s:m(q * 2.8, -.7, .05, 5.4, .5, .5, PAL.szary) s:m(q * 3, 2.6, -.1, 4, 1.8, .3, PAL.oslonaj) end
	return R.duszek(o, { prog = .4 })
end

-- ---------- ropucha: stoi 4 (gra podgardlem), przys 2, lot 2, lad 1, jez 4 (0 nadyma się, 1-3 język), brz 3 (0-1 staje na łapach, 2 pada) ----------
function M.zaba(rot, an, f)
	local o = R.model(rot, 1.85)
	local A, J, B, C = PAL.drzewo7, PAL.drzewo2, SL, PAL.zielc
	local z, prz, gar, pysk, noga, w = 2.2, -6, 0, 0, 0, 1
	if an == "stoi" then gar = ({ 0, .7, 1.4, .7 })[f + 1] z = 2.2 + gar * .15 elseif an == "przys" then z, prz, w = 1 - f * .3, -4 + f * 6, 1.08
	elseif an == "lot" then z, prz, noga = 3, f == 0 and -22 or 16, 1 elseif an == "lad" then z, prz, w = .8, 4, 1.14
	elseif an == "jez" then z, prz, gar, pysk = 2, f == 0 and -13 or 3, f == 0 and 2.4 or 0, f == 0 and .5 or 1
	elseif an == "brz" then z, prz, noga = f == 2 and .4 or 3.4 + f, f == 2 and 2 or -38 - f * 6, f == 2 and 0 or 2 w = f == 2 and 1.2 or 1 end
	-- tylne nogi złożone jak sprężyny
	for q = -1, 1, 2 do
		if noga == 1 then local n = o:at(q * .34, .3, (z + 1) * .1, q * -14, 1, f == 0 and -34 or 10) n:m(0, 3, 0, 2.6, 7, 2.6, A) n:m(q * .6, 7.4, -.4, 2.2, 5.4, 1.8, J) n:m(q * .8, 10.8, -.6, 4.2, 2.4, 1, C)
		else o:m(q * 5.6 * w, 2.6, .3, 3.6, 7.2, 4.4, A) o:m(q * 5.8 * w, 2.2, 4.3, 2.4, 4.6, .8, J) o:m(q * 6.4 * w, -1.6, 0, 4.4, 4, 1.3, C) for i = -1, 1 do o:m(q * 6.4 * w + i * 1.5, -4, 0, 1, 1.6, .9, J) end end
	end
	local b = o:at(0, noga == 2 and .26 or 0, z * .1, 0, 1, prz)
	owal(b, 0, 0, 0, 10.4 * w, 11, 2.6, B) owal(b, 0, .4, 2.2, 11.6 * w, 11.6, 3.4, A) owal(b, 0, 1, 5.4, 9.4 * w, 9, 1.8, A) b:m(0, 1.6, 7.1, 1.6, 7, .7, J)
	-- brodawki na grzbiecie
	for i, q in { { -3.4, 2.6, 1.8 }, { 3.2, 1.6, 1.6 }, { -2.6, 5, 1.4 }, { 2.4, 4.6, 1.8 }, { -4.6, .2, 1.4 }, { 4.6, 4, 1.3 } } do b:m(q[1] * w, q[2], 6.8, q[3], q[3], 1, i % 2 == 0 and B or J) end
	-- podgardle, brzuch w pręgi i wielki pysk
	b:m(0, -5.4, .2 - gar * .5, 7.4 * w + gar, 2.2 + gar * 1.5, 2.6 + gar * .7, B) for i = 0, 1 do b:m(0, -5 + i * 4, -.25, 7 * w, 1, .4, PAL.szlam) end
	if pysk > 0 then
		b:m(0, -5.6, 2.4, 9 * w, 1.4, 2.4 * pysk + 1, INK) b:m(0, -5.8, 2.2, 8.6 * w, 2, .8, PAL.roz) b:m(0, -4.4, 4.4 + pysk, 9.6 * w, 4, 1.6, A)
	else b:m(0, -5.9, 3.1, 9.4 * w, .5, .8, INK) for q = -1, 1, 2 do b:m(q * 4.9 * w, -5.6, 3.6, .8, .8, 1, INK) end end
	for q = -1, 1, 2 do
		local y = pysk > 0 and 5.4 + pysk or 5
		b:m(q * 3.2 * w, -3, y, 3.4, 3.6, 3.6, A) b:m(q * 3.3 * w, -5, y + .7, 2.6, .5, 2.5, PAL.blysk) b:m(q * 3.3 * w, -5.3, y + 1.6, 2.4, .4, .8, INK) b:m(q * 3.2 * w, -3, y + 3.5, 3.6, 3, .7, J) b:m(q * .9, -6.1, 4.4, .5, .3, .5, INK)
		-- przednie łapki
		if noga == 2 then local n = b:at(q * .5 * w, -.4, .2, 0, 1, f == 0 and -40 or -60) n:m(0, -1, -4, 2, 2, 4.6, A) n:m(0, -1.8, -5, 3, 3, 1.1, C) else local n = o:at(q * .48 * w, -.44, 0) n:m(0, noga == 1 and -2 or 0, noga == 1 and z - 1 or 0, 2, 2.2, noga == 1 and 2.4 or 3.6, A) n:m(0, noga == 1 and -3.4 or -1, noga == 1 and z - 1.4 or 0, 3.4, 3.4, 1, C) end
	end
	-- język: 1 wysuwa się, 2 na całą długość, 3 wraca
	if an == "jez" and f > 0 then
		local L = ({ 18, 34, 14 })[f]
		b:m(0, -6 - L / 2, 2.9, 1.9, L, 1.1, PAL.roz) b:m(0, -6 - L / 2, 3.9, .7, L, .4, PAL.czerj) owal(b, 0, -7 - L, 2.4, 4.2, 4.2, 2, PAL.czerj)
	end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- trzcinowa żmija: stoi 4 (buja się), idzie 8, mierzy 3 (puchnie), pluje 2, gryzie 3 (0 cofa się, 1-2 cios) ----------
function M.waz(rot, an, f)
	local o = R.model(rot, 1.7)
	local A, C, J, B = PAL.fioletc, PAL.mrok, PAL.fiolet, SL
	local fa = an == "idzie" and f / 8 * 2 * pi or 0
	-- zwoje na ziemi albo ciało, które wije się za głową
	if an == "idzie" then
		for i = 0, 9 do local x = sin(fa + i * .85) * 2.6 * min(1, .3 + i * .14) local g = 3.6 - i * .26 o:m(x, 1 + i * 2, 0, g, 2.8, g * .9, i % 3 == 2 and B or i % 2 == 0 and A or C) end
	else
		for k = 0, 1 do local ro, z = 5 - k * 1.7, k * 2.4 for i = 0, 7 do local a = i / 8 * 2 * pi + k * .4 local s = o:at(cos(a) * ro * .1, sin(a) * ro * .1 + .1, z * .1, math.deg(a)) s:m(0, 0, 0, 3.2, 4.4 - k * .9, 2.8, (i + k) % 4 == 0 and B or i % 2 == 0 and A or C) end end
		-- grzechotka na końcu ogona
		local g = o:at(.62, .42, .1, -40, 1, 38 + (f % 2) * 10) for i = 0, 2 do g:m(0, 1 + i * 1.5, 0, 2 - i * .4, 1.3, 2 - i * .4, i % 2 == 0 and PAL.krem or PAL.sylw) end
	end
	local buj = an == "stoi" and ({ -7, 0, 7, 0 })[f + 1] or an == "idzie" and sin(fa) * 10 or 0
	local prz = an == "mierzy" and -14 - f * 8 or an == "pluje" and 26 - f * 8 or an == "gryzie" and ({ -34, 62, 48 })[f + 1] or an == "idzie" and 16 or -5
	local n = o:at(0, an == "gryzie" and f > 0 and -.3 or an == "idzie" and .1 or .1, an == "idzie" and .1 or .34, 0, 1, prz * .55, buj)
	for i = 0, 4 do n:m(0, 0, i * 2, 4 - i * .2, 3.6, 2.3, i % 2 == 0 and A or C) n:m(0, -1.8, i * 2 + .3, 2.6, .5, 1.4, B) end
	-- kaptur z wymalowanymi oczami, rozkłada się, gdy celuje
	local h = n:at(0, .06, .98, 0, 1, -prz * .2)
	local kap = an == "mierzy" and 1.2 + f * .1 or an == "gryzie" and 1.2 or 1
	h:m(0, .6, -4, 10 * kap, 1.2, 4.4, A) h:m(0, .6, 0, 7.6 * kap, 1.2, 2.2, A) h:m(0, .6, -5.8, 6.4 * kap, 1.2, 2.2, C) h:m(0, .6, 1.9, 4, 1.2, 1, J)
	for q = -1, 1, 2 do h:m(q * 3.3 * kap, -.2, -3.2, 2.2, .5, 2.8, B) h:m(q * 3.3 * kap, -.5, -2.4, 1, .4, 1.2, INK) end h:m(0, -.2, -5, 2.8, .7, 5, B)
	-- głowa wysunięta przed kaptur
	local g = h:at(0, -.18, -.02, 0, 1.12, prz * .25 + (an == "pluje" and -20 or 0))
	local syt = an == "mierzy" and .8 + f * .8 or 0
	owal(g, 0, -1.6, 0, 5.8 + syt * .6, 6.4, 2.4, A) g:m(0, -1.2, 2.2, 4, 4.8, 1.1, J) g:m(0, -4.6, .1, 3.8, 2.6, 1.7, J)
	for q = -1, 1, 2 do g:m(q * 2.1, -3.5, 1.7, 1.9, 1.6, 1.9, PAL.blysk) g:m(q * 1.9, -4.4, 1.7, .7, .4, 1.7, INK) g:at(q * .22, -.33, .36, 0, 1, 0, q * -16):m(0, 0, 0, 2.6, 2.6, .7, C) if syt > 0 then g:m(q * (2.8 + syt * .5), -1.4, -.8, 2 + syt * .6, 3.6, 2.8, B) end end
	if an == "pluje" or an == "gryzie" and f > 0 then
		g:m(0, -4.4, -1, 3.2, 2.6, 1.2, INK) g:m(0, -3.8, -2.2, 3.6, 4.4, 1.1, J) for q = -1, 1, 2 do g:m(q * 1.2, -5.6, -1.8, .7, .7, 2.2, PAP) end if an == "pluje" then owal(g, 0, -6.4, -1, 3.2, 2.8, 2.2, B) end
	else g:m(0, -6, .1, 3.2, .3, .5, INK) if f % 2 == 0 then g:m(0, -7.4, .3, .6, 2.8, .4, PAL.czer) for q = -1, 1, 2 do g:m(q * .6, -9, .3, .4, 1.2, .4, PAL.czer) end end end
	return R.duszek(o, { prog = .45, hatch = false })
end

-- ---------- kłoda, która jest krokodylem: kloda 3 (udaje, 1 = otwiera oko, 2 = widać zęby), idzie 8, mierzy 2, skok 1, klap 1, beczka 8, wyskok 1 ----------
function M.kloda(rot, an, f)
	local o = R.model(rot, 2.05)
	local A, C, J, K, KC, MECH = PAL.l2skor, PAL.koszc, PAL.l2skorj, PAL.l2kora, PAL.wrogc, PAL.mechj
	local fa = f / 8 * 2 * pi
	local z, prz, szcz, og, beczka, glt, glz = .4, 0, 0, 0, 0, 0, 0
	if an == "idzie" then z, og, glz = 1.4 + abs(sin(fa)) * .3, sin(fa) * 14, sin(fa) * 6 elseif an == "mierzy" then z, prz, szcz, glt, og = 1, -5, 34 + f * 12, -8, f * 12 - 6 elseif an == "skok" then z, prz, szcz, glt = 2.4, -8, 46, -10
	elseif an == "klap" then z, prz, szcz = 1, 3, 0 elseif an == "beczka" then z, beczka, szcz = 3, f * 45, 14 elseif an == "wyskok" then z, prz, szcz, glt = 3, -62, 40, -12 end
	if an ~= "kloda" and an ~= "beczka" and an ~= "wyskok" then
		for i = 1, 4 do local q, p = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1 local r = an == "idzie" and sin(fa + ({ 0, pi, pi, 0 })[i]) or 0
			local y = p * 5 + (p > 0 and 2 or 0) - r * 1.8
			o:m(q * 4.4, y, max(0, r) * .8, 3, 2.6, 2.6, A) o:m(q * 5.4, y - .8, max(0, r) * .8, 2.6, 3, 1, C) for k = -1, 1 do o:m(q * 5.4 + k * .9, y - 2.6, max(0, r) * .8, .6, 1, .7, PAP) end end
	end
	local b = o:at(0, 0, z * .1, 0, 1, prz, beczka)
	if beczka ~= 0 then b = b:at(0, 0, -.2) end
	-- tułów: z wierzchu kora z mchem, od spodu krokodyl
	b:m(0, 1, 0, 6.6, 15, 2, J) b:m(0, 1, 1.4, 7.6, 15.4, 2.6, A) b:m(0, 1.2, 3.4, 6.8, 14.4, 2, K) b:m(0, 1.2, 5.2, 4.4, 14, .9, K)
	for i = 0, 4 do b:m(({ -2.4, 2.2, -1, 2.6, -2.2 })[i + 1], -4.6 + i * 2.9, 4, 1.3, 2.4, 1.6, KC) end
	b:m(-1.2, -2.4, 6, 4, 4.4, .7, MECH) b:m(1.4, 4.4, 6, 3.6, 4, .7, PAL.mech) b:m(-3.6, 4, 3.6, .9, 5, 1.4, MECH)
	-- sęk, liść i grzybki rosną na nim, jakby leżał tu od lat
	b:m(2, .6, 5.8, 1.8, 1.8, 2.2, K) b:m(2, .6, 7.9, 1.2, 1.2, .3, PAL.kartonj) b:m(-1.6, 5.8, 6, .8, .8, 1.4, PAL.krem) b:m(-1.6, 5.8, 7.2, 2.4, 2.4, .9, PAL.fiolet) b:m(.2, 7.2, 6, .6, .6, .9, PAL.krem) b:m(.2, 7.2, 6.8, 1.6, 1.6, .7, PAL.fioletj)
	if beczka ~= 0 then for i = 0, 3 do b:m(0, -4 + i * 3.4, -.3, 5, 1, .4, SL) end end
	-- ogon jak ułamana gałąź
	local t = b:at(0, .82, .1, og) for i = 0, 3 do t:m(0, 1.7, 0, 5.6 - i * 1.2, 3.8, 4 - i * .8, i % 2 == 0 and K or A) t:m(0, 1.7, 3.6 - i * .75, 1.2, 1.6, 1.4, KC) t = t:at(0, .33, 0, og * .8) end
	-- głowa: dwie długie szczęki; gdy udaje, wygląda jak przełamany koniec pnia
	local h = b:at(0, -.62, .1, glz, 1, 0)
	local d = h:at(0, 0, .02, 0, 1, szcz * .3) d:m(0, -4.6, 0, 5.4, 9.6, 1.4, J) d:m(0, -4.6, 1.2, 5.2, 9, .4, PAL.roz)
	local g = h:at(0, 0, .18, 0, 1, -szcz * .7 + glt * .4) g:m(0, -1.4, 0, 6.6, 3.6, 3.2, A) g:m(0, -5.4, .1, 5.2, 7.6, 2, A) g:m(0, -5, 1.9, 4.2, 6.6, .8, K) g:m(0, -9, 1.4, 3.4, 1.6, 1.4, K) for q = -1, 1, 2 do g:m(q * .9, -9.6, 2.7, .7, .7, .4, INK) end
	for q = -1, 1, 2 do
		local spi = an == "kloda" and f == 0
		g:m(q * 2, -1.4, 3, 2, 2.2, 1.6, spi and K or A) if not spi then g:m(q * 2.1, -2.6, 3.3, 1.7, .4, 1.4, PAL.blysk) g:m(q * 2.1, -2.8, 3.3, .5, .4, 1.4, INK) end
		if an ~= "kloda" or f == 2 then for i = 0, 4 do g:m(q * 2.4, -2.6 - i * 1.6, -.9, .6, .8, 1.3, PAP) if szcz > 0 then d:m(q * 2.4, -3.2 - i * 1.5, 1.3, .6, .8, 1.3, PAP) end end end
	end
	if szcz > 20 then h:m(0, -.6, 1.2, 4.6, 1.4, 2.6, INK) end
	if beczka ~= 0 then for i = 0, 7 do local a = i * pi / 4 + f o:m(cos(a) * 7, sin(a) * 9, (i + f) % 3 * 1.6, 1.6, 1.6, 1.6, i % 2 == 0 and PAL.l2bloto or PAL.l2wodaj) end end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- błotny osiłek: stoi 4, idzie 8, bije 6 (0-3 unosi pięści, 4-5 wali), rzut 4 ----------
function M.mul(rot, an, f)
	local o = R.model(rot, 2.2)
	local A, C, J, W = PAL.l2blotoc, PAL.mrokc, PAL.l2bloto, PAL.l2kora
	local fa = f / 8 * 2 * pi
	local prz, bob, tu, l, p, ls = 4, 0, 0, 14, 14, 0
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] l, p = 12 + bob * 6, 12 + bob * 6 elseif an == "idzie" then bob, tu, l, p, prz = abs(sin(fa)) * .8, sin(fa) * 12, 14 + sin(fa) * 34, 14 - sin(fa) * 34, 9
	elseif an == "bije" then l = ({ 70, 120, 158, 170, 54, 46 })[f + 1] p, ls = l, 8 prz = ({ -2, -8, -14, -16, 30, 26 })[f + 1] bob = ({ .2, .6, 1.2, 1.3, -1, -.8 })[f + 1]
	else p = ({ 60, 130, 165, 40 })[f + 1] l = 20 tu = ({ -10, -26, -34, 30 })[f + 1] prz = ({ 0, -6, -10, 18 })[f + 1] end
	-- kałuża zamiast nóg
	owal(o, 0, .6, 0, 15 + bob, 14, 1.4, C) owal(o, 0, .4, 1, 12.4, 11.4, 2.4, A) for i = 0, 4 do local a = i * 1.3 + (an == "idzie" and f * .4 or 0) o:m(cos(a) * 7, sin(a) * 6.4, .1, 2.6, 2.6, 1.3, i % 2 == 0 and J or A) end
	local b = o:at(0, 0, (3 + bob) * .1, tu, 1, prz)
	owal(b, 0, 0, 0, 11, 9.4, 4, A) owal(b, 0, 0, 3.6, 13, 10.4, 4.4, A) owal(b, 0, .4, 7.6, 9.4, 8.4, 1.8, A)
	-- co po drodze wciągnął: but, ość, patyki i liść lilii na głowie
	b:m(3.4, -5.3, 1, 2.6, 1.4, 3.2, PAL.czerc) b:m(3.4, -6, .6, 2.8, 2.8, 1.2, PAL.czerc) b:m(3.4, -5.4, 3.9, 3, 1.8, .7, PAL.krem)
	b:m(-3.6, -5.2, 2.2, 4.6, .5, .7, PAP) for i = -1, 1 do b:m(-3.6 + i * 1.3, -5.3, 1.3, .5, .4, 2.4, PAP) end b:m(-6.2, -5.2, 1.7, 1.4, .6, 1.7, PAP)
	for _, q in { { -4.8, 1, 20 }, { 5.2, 2, -24 } } do b:at(q[1] * .1, q[2] * .1, .7, 0, 1, 0, -q[3]):m(0, 0, 0, 1, 1, 6, W) end
	-- twarz: jarzące się oczy pod ciężką brwią, zęby z kamyków
	b:m(0, -4.9, 4.6, 8.4, 1, 3.4, C) for q = -1, 1, 2 do b:m(q * 2.2, -5.5, 5.4, 2, .4, 1.8, SL) b:m(q * 1.9, -5.7, 5.7, .8, .3, .9, INK) b:at(q * .22, -.52, .72, 0, 1, 0, q * -14):m(0, 0, 0, 4, 1.4, 1.2, A) end
	local ot = an == "bije" and f > 1 or an == "rzut" and f == 3 b:m(0, -5.5, ot and 2.4 or 3.2, 5.4, .5, ot and 2.2 or 1.1, INK) for i = -1, 1 do b:m(i * 1.7, -5.8, ot and 3.8 or 3.5, 1, .4, .9, PAL.kanalj) end
	local h = b:at(0, .06, .92) owal(h, 0, 0, 0, 8, 7.4, 1, PAL.zielj) h:m(2.6, -2.4, .3, 3, 2.6, .8, A) h:m(-1.4, .6, .9, 2.8, 2.8, 1, PAP) h:m(-1.4, .6, 1.7, 1.4, 1.4, 1, PAL.roz)
	for i, q in { { 2.4, 2, 6 }, { 3.4, .8, 4.4 }, { -3, 2.4, 5 } } do h:m(q[1], q[2], .6, .6, .6, q[3], PAL.mech) h:m(q[1], q[2], q[3] * .6, 1.3, 1.3, 2.4, PAL.skrzynia) end
	-- ręce: grube, z pięściami jak wiadra
	for q = -1, 1, 2 do
		local r = b:at(q * .66, 0, .66, 0, 1, -(q > 0 and p or l) + prz * .4, q * (9 - ls))
		r = r:at(0, 0, 0, 0, 1, 0) r:m(0, 0, -5, 3.6, 3.8, 6, A) r:m(0, 0, -.6, 4.4, 4.6, 2.4, A) owal(r, 0, 0, -9.4, 6.2, 6.2, 5, A) r:m(0, 0, -10.2, 4.6, 4.6, 1.4, J) for i = -1, 1 do r:m(i * 1.7, -2.8, -9.4, 1.4, 1.4, 2.6, J) end r:m(q * 1.4, -1.6, -5.2, 2, 2, 1.2, J)
		if an == "rzut" and q > 0 and f < 3 then owal(r, 0, 0, -14, 7, 7, 5.4, J) end
	end
	return R.duszek(o, { prog = .55, hatch = true })
end

-- ---------- gniazdo: galareta z jajami, w każdym pływa kijanka; f = drży, z = 2 rozwalane ----------
function M.skrzek(f, z)
	local o = R.model(0, 1.45)
	local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	owal(o, 0, 0, 0, 23, 21, 1.2, PAL.l2woda) owal(o, 0, 0, 1, 20, 18, .8, PAL.l2wodaj)
	for _, q in { { -10, -4, 8 }, { -9, -6, 6 }, { 10, 2, 9 }, { 9, 4.4, 7 }, { -8, 7, 8 } } do o:m(q[1], q[2], 0, .9, .9, q[3], PAL.mech) o:m(q[1], q[2], q[3] * .55, 1.7, 1.7, 3, PAL.skrzynia) end
	local J = z == 2 and { { -5, -1, 1.4, 6 }, { 5.4, 2, 1.4, 6 }, { 0, 5.4, 1.4, 5.6 }, { .6, -5, 1.4, 4.6, 1 }, { 6, -4.4, 1.4, 3.6, 1 } }
		or { { -5.6, -1.6, 1.4, 7 }, { 5.6, -1, 1.4, 7 }, { 0, -5.4, 1.4, 6.6 }, { 0, 5, 1.4, 7 }, { -5.2, 5, 1.4, 5.6 }, { 6, 5.2, 1.4, 5.4 }, { -2.8, 0, 6.6, 6.4 }, { 3, 1.4, 6.6, 6 }, { .2, -.4, 11.4, 5.4 } }
	for i, q in J do
		local b = o:at((q[1] + (i % 2 * 2 - 1) * d) * .1, q[2] * .1, q[3] * .1, i * 31) local r = q[4]
		if q[5] then owal(b, 0, 0, 0, r + 1.4, r + 1.4, .8, PAL.wodaj)
		else owal(b, 0, 0, 0, r, r, r * .7, PAL.wodaj) b:m(0, 0, r * .7, r * .62, r * .62, .8, PAL.oslonaj) end
	end
	-- kijanki prześwitują przez galaretę: rysowane na wierzchu, od strony widza
	for i, q in J do if not q[5] then local r, x = q[4], (i % 2 * 2 - 1) * d local b = o:at((q[1] + x) * .1, q[2] * .1, q[3] * .1, 45) b:m(({ -.6, .5, 0 })[i % 3 + 1] + x * .6, -r * .5 - .1, r * .22, 2.6, .5, 2.2, PAL.niebc) b:m(({ -.6, .5, 0 })[i % 3 + 1] + (i % 2 * 2 - 1) * 1.6 + x * .6, -r * .5 - .1, r * .3, 1.8, .5, 1, PAL.niebc) b:m(({ -.6, .5, 0 })[i % 3 + 1] + x * .6, -r * .5 - .4, r * .38, .7, .3, .7, PAL.blysk) end end
	return R.duszek(o, { prog = .5 })
end

-- ---------- pociski ----------
-- kulka jadu i kula błota lecą, lekko się zmieniając; liść lilii wiruje płasko; ognik mruga
function M.jad(f) local o = R.model(f * 45, 1) local b = o:at(0, 0, .5, 0, 1 + f % 2 * .12) owal(b, 0, 0, -2.4, 5, 5, 4.6, SL) b:m(-1, -1, 2.1, 1.6, 1.6, .6, PAP) b:m(0, 3.4, -1.4, 2.4, 2.6, 2.2, PAL.szlamj) b:m(0, 5.4, -1, 1.3, 1.8, 1.2, PAL.szlam) return R.duszek(o, { prog = .6 }) end
function M.bloto(f) local o = R.model(f * 45, 1.25) local b = o:at(0, 0, .5, 0, 1, f * 45) owal(b, 0, 0, -3.4, 7, 6.6, 6.4, PAL.l2blotoc) b:m(2, -1, 2.6, 2.4, 2.4, 1.4, PAL.l2bloto) b:m(-2.6, 1.4, -1, 2.4, 2.6, 2.4, PAL.l2bloto) b:m(0, 0, 3, .8, 4.6, .8, PAL.mech) return R.duszek(o, { prog = .6 }) end
function M.lilia(f) local o = R.model(f * 45, 1.75) local b = o:at(0, 0, .3, 0, 1, 7) owal(b, 0, 0, 0, 11, 10, 1.1, PAL.zielj) b:m(0, 4, -.1, 2, 4, 1.4, PAL.drzewo7) owal(b, 0, 0, -.5, 9, 8, .7, PAL.drzewo7) for i = 0, 5 do local a = i * pi / 3 b:m(cos(a) * 5.4, sin(a) * 5, .3, 1.4, 1.4, 1, PAP) end b:m(0, -.4, 1, 3.4, 3.4, 1.2, PAL.roz) b:m(0, -.4, 2, 1.6, 1.6, 1, PAL.blyskj) return R.duszek(o, { prog = .5 }) end
function M.ognik(f) local o = R.model(45, 1.2) local h = ({ 0, .5, 1, .5 })[f % 4 + 1] owal(o, 0, 0, 1.6, 5.4, 5.4, 4.6, SL) owal(o, 0, 0, 2.6, 3.6, 3.6, 4.6, PAL.blyskj) o:m(0, 0, 7, 2, 2, 2 + h * 1.6, SL) o:m(.6 - h, 0, 9 + h * 1.4, 1, 1, 1.4, PAL.blyskj) for q = -1, 1, 2 do o:m(q * 1.1, -2.9, 3.4, .9, .4, 1.5, INK) end return R.duszek(o, { prog = .6 }) end
-- kopczyk błota z bąblami: pod nim płynie kłoda
function M.kopiec(f) local o = R.model(f * 40, 1.25) for i = 0, 5 do local a = i * pi / 3 + f * .3 o:m(cos(a) * 7, sin(a) * 7, 0, 5, 5, 1.6 + (i + f) % 3, i % 2 == 0 and PAL.l2blotoc or PAL.l2bloto) end o:m(0, 0, 0, 10, 10, 4 + f % 2, PAL.l2bloto) o:m(0, 0, 3 + f % 2, 5, 3, 2, PAL.l2kora) for q = -1, 1, 2 do o:m(q * 3.4, -4, 3, 2 - f % 2 * .6, 2, 2, PAL.l2wodaj) end return R.duszek(o, { prog = .5 }) end
return M
