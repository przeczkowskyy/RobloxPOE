--!native
--!optimize 2
-- Kraina pustyni 5, wygląd potworów: malunek zdjęty ze ściany, urna z duchem, szakal z łukiem, dłoń z piasku, obelisk, koci gwardzista i przeklęty sarkofag. Zachowania: Pus5.luau, strażnicy kryształów: Pus5e.luau, rzeczy krainy: Pus5r.luau, sfinks: Pus5b.luau i Pus5d.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP, ZL, ZC, NOC, IND, TUR, TER, KOSC, BL = PAL.tusz, PAL.papier, PAL.zloto, PAL.zlotoc, PAL.pnoc, PAL.pindygo, PAL.pturkus, PAL.pterak, PAL.pkosc, PAL.blyskj
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .52 }, { .52, 1 }, { .82, .82 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
M.kr = kr

-- ---------- malunek: płaski jak kartka, chodzi po egipsku ----------
-- an: stoi 2, idzie 8, macha 3 (0-1 zamach, 2 klaps), chwieje 4 (po klapsie faluje jak plakat); lustro = patrzy w drugą stronę
function M.malunek(lus, an, f)
	local o = R.model(lus and 66 or 22, 1.75)
	local s = lus and -1 or 1
	local kr_ = an == "idzie" and sin(f / 8 * 2 * pi) or 0
	local bob = an == "idzie" and abs(kr_) * .8 or an == "stoi" and f * .4 or 0
	local fal = an == "chwieje" and ({ -14, 0, 14, 0 })[f + 1] or an == "macha" and ({ -8, -16, 18 })[f + 1] or 0
	local b = o:at(0, 0, .02 + bob * .1, 0, 1, 0, fal)
	local T, C = .9, NOC
	-- nogi z profilu, jedna przed drugą
	for q = -1, 1, 2 do local n = b:at(q * .14 + s * .02, 0, .78, 0, 1, 0, q * kr_ * 34 * s) n:m(0, 0, -7.6, 1.8, T, 8, C) n:m(-s * 1.2, 0, -7.8, 3.6, T, 1.4, C) n:m(0, 0, -6, 2, T + .1, .8, ZL) end
	-- biała spódniczka w paski, wąska talia, szerokie barki
	b:m(0, 0, 6.4, 5.4, T + .2, 3.4, PAP) for i = -1, 1 do b:m(i * 1.8, 0, 6.4, .6, T + .4, 3.2, TUR) end b:m(0, 0, 9.4, 4.6, T + .3, 1, ZL)
	b:m(0, 0, 10.2, 3.8, T, 2.4, C) b:m(0, 0, 12.2, 6.2, T, 1.8, C) b:m(0, 0, 13, 5, T + .3, 1.3, TER) b:m(0, 0, 13.8, 3.6, T + .3, .7, ZL)
	-- ogon w esa-floresa
	b:m(s * 3.6, 0, 8, 3, T, 1, C) b:m(s * 4.8, 0, 8, 1, T, 3.4, C) b:m(s * 5.6, 0, 11, 2, T, 1, C)
	-- ręce zgięte w łokciach: jedna w górę, druga w dół
	local g1 = an == "macha" and f == 2 and -1 or an == "idzie" and (f < 4 and 1 or -1) or 1
	for q = -1, 1, 2 do
		local up = q * g1 > 0
		if an == "macha" and q == -s then -- wielka, namalowana łapa
			local x = f == 2 and -s * 7 or s * 5 local z = f == 2 and 9 or 15 + f
			b:m((q * 3 + x) / 2, 0, f == 2 and 11 or 13.4, abs(x - q * 3), T, 1.4, C) b:m(x, -.2, z, 5, T + .3, 4.6, C) b:m(x, -.5, z + .8, 2.4, T + .3, 1.8, TER) for i = -1, 1 do b:m(x + i * 1.7, -.2, z + 4.6, 1.2, T + .3, 1.6, C) end
		else
			b:m(q * 4.4, 0, 12.6, 3, T, 1.4, C) b:m(q * 5.6, 0, up and 12.6 or 9.4, 1.4, T, 4, C) b:m(q * 6.4, 0, up and 16 or 9.2, 3, T, 1.3, C) b:m(q * 5.6, 0, up and 14.8 or 10.4, 1.7, T + .2, .7, ZL)
		end
	end
	-- głowa z profilu z wielkim okiem na wprost, jak na każdym malowidle
	local h = b:at(0, 0, 1.46, 0, 1, 0, an == "chwieje" and -fal * .6 or 0)
	h:m(0, 0, 0, 5.6, T + .2, 5, C) h:m(-s * 3.4, 0, .4, 2.6, T + .1, 2.4, C) h:m(-s * 4.8, 0, 1.6, .8, T + .4, .9, TER) h:m(s * 1.9, 0, 5, 1.8, T, 2.6, C) h:m(-s * 1.2, 0, 5, 1.8, T, 2.6, C) h:m(s * 1.9, 0, 5, .8, T + .4, 1.6, TER)
	h:m(-s * .5, -.3, 1.8, 3.4, T, 2.2, PAP) h:m(-s * .9, -.6, 1.9, 1.3, T, 1.9, an == "macha" and PAL.czer or INK) h:m(s * 1.8, -.3, 1.6, 2, T, .7, PAP) h:m(s * 2.4, 0, -.6, 1.6, T + .5, 4.6, TUR) h:m(s * 2.4, -.1, 1, 1.8, T + .5, .7, ZL)
	return R.duszek(o, { prog = .4 })
end
-- ten sam malunek leżący na posadzce: sunie jak plama farby; f 0..3
function M.plaski(rot, f)
	local o = R.model(rot, 1.75)
	local v = sin(f * pi / 2)
	o:m(0, 0, 0, 6.6, 8, .5, PAL.p5tynk) o:m(0, 0, 0, 8, 5, .5, PAL.p5tynk) o:m(0, 5, 0, 4.6, 4, .5, PAL.p5tynk) -- odlepiony tynk
	o:m(0, 1.4, .5, 4.2, 7, .3, NOC) o:m(0, -3.4, .5, 5, 4, .3, NOC) for q = -1, 1, 2 do o:m(q * 1.7, -5.8, .5, 1.6, 1.8, .3, NOC) o:m(q * 3.2, -1 + q * v, .5, 3, 1.3, .3, NOC) o:m(q * 2.6, 4 - q * v, .5, 2.6, 1.3, .3, NOC) o:m(q * 1.2, -3.6, .8, 1.5, 1.2, .2, PAP) o:m(q * 1.2, -3.8, 1, .6, .8, .2, INK) end
	o:m(v * .8, 6.4, .5, 1, 3.4, .3, NOC) o:m(v * 1.8, 8.4, .5, 1, 2, .3, NOC) o:m(0, -1.2, .8, 4, .9, .2, ZL) o:m(0, 1.6, .8, 4, 1.6, .2, TUR)
	return R.duszek(o, { prog = .4 })
end

-- ---------- urna z duchem ----------
-- an: stoi 4, idzie 8 (podskakuje), wciaga 4 (duch wychylony, wielka paszcza), klap 2 (wieko spada), kaszle 4
function M.urna(rot, an, f)
	local o = R.model(rot, 1.6)
	local bob, tul, sc = 0, 0, 1
	if an == "idzie" then local a = f / 8 * 2 * pi bob = abs(sin(a)) * 3 tul = sin(a) * 11 elseif an == "stoi" then tul = ({ 0, 1.5, 0, -1.5 })[f + 1] elseif an == "wciaga" then tul = (f % 2) * 3 - 1.5 elseif an == "kaszle" then bob = f % 2 * 1.2 tul = f % 2 * 6 - 3 end
	local b = o:at(0, 0, bob * .1, 0, sc, an == "wciaga" and -8 or 0, tul)
	for q = -1, 1, 2 do for p = -1, 1, 2 do b:m(q * 2.6, p * 2.6, 0, 1.8, 1.8, 1.6, ZC) end end -- krótkie nóżki
	kr(b, 0, 0, 1.2, 7, 1.6, TER) kr(b, 0, 0, 2.8, 10.4, 2, TER) kr(b, 0, 0, 4.6, 12, 4.6, TER) kr(b, 0, 0, 9.2, 10.4, 1.8, TER) kr(b, 0, 0, 11, 7.4, 1.4, PAL.pterakc)
	kr(b, 0, 0, 5.6, 12.4, 1, KOSC) kr(b, 0, 0, 8.2, 12.2, .8, TUR) kr(b, 0, 0, 12.2, 9, 1.2, ZL)
	-- namalowana, zaspana mina
	for q = -1, 1, 2 do b:m(q * 2.1, -6, 6.6, 2.4, .7, an == "stoi" and 1 or 1.8, INK) if an ~= "stoi" then b:m(q * 2.1, -6.3, 7, 1.1, .4, 1.1, PAL.pgrimb) end end b:m(0, -6, 4.8, 1.2, .8, .8, INK) b:m(0, -5.9, 3.2, 3, .6, .8, KOSC)
	for q = -1, 1, 2 do b:m(q * 6.4, 0, 6.4, 1.6, 1.4, 3.6, PAL.pterakc) b:m(q * 5.4, 0, 9.6, 2.4, 1.4, 1.2, PAL.pterakc) end
	local otw = an == "wciaga" or an == "kaszle"
	-- wieko z kocią głową
	local w = otw and b:at(.05, .52, 1.36, 0, 1, -64) or b:at(0, 0, 1.36 + (an == "klap" and f == 0 and .3 or 0), 0, 1, 0)
	local wy = otw and -3 or 0
	kr(w, 0, wy, 0, 8.6, 1.2, KOSC) w:m(0, wy, 1.2, 5.6, 5, 4, NOC) w:m(0, wy - 2.6, 1.4, 3.4, .8, 1.8, ZL) for q = -1, 1, 2 do w:m(q * 1.8, wy, 5.2, 1.6, 1.4, 2.2, NOC) w:m(q * 1.4, wy - 2.6, 3.2, 1.4, .5, 1, BL) end
	if otw then
		-- duch: turkusowa mgła z wielką paszczą
		local D, DJ, DC = PAL.pturkusj, PAL.oslonaj, TUR
		kr(b, 0, 0, 12.8, 7, .8, INK)
		local g = b:at(0, -.06, 1.3, 0, 1, an == "wciaga" and 16 or 8 + f % 2 * 14, sin(f * pi / 2) * 6)
		kr(g, 0, 0, 0, 5, 3, DC) kr(g, 0, 0, 2.6, 6.4, 3.6, D) kr(g, 0, 0, 5.8, 8, 3, D)
		local h = g:at(0, 0, .84, 0, 1.12, an == "wciaga" and -14 or -4)
		h:m(0, 0, 0, 9, 7, 6.4, D) h:m(0, 0, 1, 10, 6, 4, D) h:m(0, .4, 6.2, 6.4, 4.6, 1, DJ) for q = -1, 1, 2 do h:m(q * 3.2, .4, 6, 2.4, 2.2, 3, D) h:m(q * 3.2, -.8, 6.2, 1.2, .5, 1.8, DC) h:m(q * 2.2, -3.7, 3.8, 2, .6, an == "kaszle" and .7 or 2, INK) if an == "wciaga" then h:m(q * 2, -4, 4.4, .8, .4, .9, PAL.pgrimb) end end
		if an == "wciaga" then h:m(0, -3.8, -.8, 6.4, .8, 4.2, INK) h:m(0, -4.1, -.4, 4, .6, 2.6, PAL.ppurpura) for q = -1, 1 do h:m(q * 2.2, -4.2, 2.4, .9, .5, 1.1, PAP) end else h:m(0, -3.8, 1, 2.4, .6, 1.4 + f % 2, INK) end
		for q = -1, 1, 2 do local r = g:at(q * .36, -.1, .6, 0, 1, -70 - f * 4, q * 22) r:m(0, 0, -5, 2, 2, 5.4, D) r:m(0, 0, -6.4, 3, 2.4, 1.8, DJ) end
	elseif an == "klap" then for i = 0, 5 do local a = i * pi / 3 + .4 b:m(cos(a) * (6 + f * 3), sin(a) * (6 + f * 3), 13 + f * 1.4, 1.6, 1.6, 1.2, PAL.oslonaj) end end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- szakal z łukiem ----------
-- wspólne ciało strażnika na dwóch łapach; p = { c, cj, cc = futro, sz = spódniczka, pas, kol = kołnierz }, oddaje tułów
local function cialo(o, p, an, f, prze, bieg)
	local s, bob = 0, 0
	if an == "idzie" then local a = f / 8 * 2 * pi s = sin(a) bob = abs(s) * 1 elseif an == "stoi" then bob = ({ 0, .3, .5, .3 })[f + 1] end
	local roz = p.roz or 0
	for q = -1, 1, 2 do
		local l = o:at(q * .2 * p.b, 0, .72, 0, 1, q * s * (bieg or 34) + (roz ~= 0 and -q * roz or 0))
		l:m(0, 0, -4, 2.8 * p.b, 3 * p.b, 4.4, p.c) l:m(0, .3, -7, 2 * p.b, 2.2 * p.b, 3.4, p.cc) l:m(0, -.6, -7.2, 2.8 * p.b, 4 * p.b, 1.6, p.c) l:m(0, .2, -5, 2.5 * p.b, 2.7 * p.b, .8, ZL)
	end
	local b = o:at(0, 0, .66 + bob * .1, 0, 1, prze or 0)
	b:m(0, 0, -.8, 7 * p.b, 5 * p.b, 4, p.sz) b:m(0, -2.6 * p.b, -1.6, 2.4 * p.b, .8, 4.6, p.pas) b:m(0, 0, 2.8, 6 * p.b, 4.6 * p.b, 1.1, ZL)
	b:m(0, 0, 3.8, 5.2 * p.b, 4 * p.b, 2.6, p.c) b:m(0, 0, 6, 7 * p.b, 4.6 * p.b, 3, p.c) b:m(0, -.2, 7, 7.6 * p.b, 5.2 * p.b, 1.5, p.kol) b:m(0, -.2, 8.4, 6.4 * p.b, 4.6 * p.b, .9, ZL)
	return b, s
end
M.cialo = cialo
-- reka(b, bok, wysokość barku, obrót w przód, na bok): oddaje dłoń
local function reka(b, p, q, tilt, bok, z)
	local r = b:at(q * .4 * p.b, 0, z or .8, 0, 1, tilt, bok or 0)
	r:m(0, 0, -3, 2 * p.b, 2.2 * p.b, 3.6, p.c) r:m(0, 0, -3.4, 2.3 * p.b, 2.5 * p.b, .9, ZL) r:m(0, 0, -5.6, 1.8 * p.b, 2 * p.b, 2.6, p.cj) r:m(0, -.1, -6.8, 2.3 * p.b, 2.4 * p.b, 1.7, p.c)
	return r:at(0, 0, -.6)
end
M.reka = reka
local SZA = { b = 1, c = PAL.czarny, cj = PAL.popielp, cc = PAL.czarnyp, sz = KOSC, pas = IND, kol = TUR }
-- an: stoi 4, idzie 8, pisze 4 (rysuje znaki w powietrzu), strzela 2, hop 1
function M.szakal(rot, an, f)
	local o = R.model(rot, 1.6)
	local z = an == "hop" and o:at(0, 0, 0, 0, 1, -10) or o
	SZA.roz = an == "strzela" and 16 or an == "hop" and 30 or 0
	local b = cialo(z, SZA, an, f, an == "idzie" and 9 or an == "strzela" and -6 or 0)
	b:at(0, .26, .1, 0, 1, 24 + sin(f * pi / 2) * 6):m(0, 2.4, 0, 1.6, 5, 1.6, SZA.cc)
	-- długa, wąska głowa i wielkie uszy
	local h = b:at(0, -.02, .94, 0, 1, an == "hop" and -14 or an == "pisze" and -8 or 4)
	h:m(0, 0, 0, 3.4, 3.4, 1.6, SZA.c) h:m(0, -.4, 1.2, 5.4, 4.8, 4.6, SZA.c) h:m(0, -4.2, 1.2, 2.6, 4, 2.3, SZA.c) h:m(0, -6, 1.6, 2.2, 1.4, 1.6, SZA.cj) h:m(0, -6.8, 2.4, 1.2, .5, .9, INK)
	h:m(0, .6, .4, 6.4, 4, 4.2, IND) for i = 0, 2 do h:m(0, .6, .7 + i * 1.4, 6.6, 4.1, .6, ZL) end h:m(0, -.6, 5.6, 5.8, 4.6, .8, ZL)
	for q = -1, 1, 2 do h:m(q * 2.8, -1.6, -1.6, 1.4, 1.4, 3, IND) h:m(q * 1.7, .2, 5.8, 1.7, 1.6, 5, SZA.c) h:m(q * 1.7, -.8, 6.2, .8, .5, 3, TER) h:m(q * 1.5, .3, 10.4, 1, 1.2, 1, SZA.c) h:m(q * 1.7, -2.9, 3.4, 1.4, .4, 1.1, BL) h:m(q * 2.8, -1.8, 3.4, .4, 2, .5, ZL) end
	-- łuk z kości w lewej, prawa naciąga albo pisze
	local pis = an == "pisze"
	local l = reka(b, SZA, -1, pis and -30 or an == "strzela" and -92 or -24, pis and 8 or 4)
	local lk = l:at(0, -.06, -.08, 0, 1, pis and 30 or an == "strzela" and 92 or 24)
	for i = -3, 3 do local a = i * .33 lk:at(0, (cos(a) - 1) * .82 * -1 - .16, sin(a) * .92, 0, 1, -i * 19):m(0, 0, -1.5, 1.1, 1.1, 3.2, i % 2 == 0 and ZL or KOSC) end
	if an == "strzela" and f == 0 then lk:m(0, 2.4, -.2, .5, 7, .5, BL) end
	local p = reka(b, SZA, 1, pis and ({ -150, -128, -104, -128 })[f + 1] or an == "strzela" and (f == 0 and -74 or -30) or -14, pis and ({ -10, 8, -6, -24 })[f + 1] or -4)
	if pis then p:m(0, 0, -1.8, 1.4, 1.4, 1.8, BL) p:m(0, 0, -2.6, .8, .8, 1, PAP) end
	-- kołczan zwojów na plecach
	local k = b:at(.12, .32, .3, 0, 1, 0, 18) k:m(0, 0, 0, 2.8, 2.2, 7, TER) k:m(0, 0, 6.6, 3.1, 2.5, .8, ZL) for q = -1, 1 do k:m(q * .8, 0, 7, .9, .9, 2 + q * .6, PAP) end
	return R.duszek(o, { prog = .5, hatch = true })
end
-- świecące znaki: 1 oko, 2 łapa, 3 fala, 4 ryba; wiszą i lecą. f = klatka obrotu 0..7
local ZNK = {
	{ "..###..", ".#...#.", "#..#..#", ".#...#.", "..###..", "...#.#." }, { ".#...#.", ".#.#.#.", "...#...", ".#####.", ".#####.", "..#.#.." },
	{ "##...##", "..#.#..", "...#...", "##...##", "..#.#..", "...#..." }, { "...##..", ".####.#", "##.####", ".####.#", "...##..", "......." },
}
M.ZNK = ZNK
local function znaczek(o, w, z, k, kol) local n = #w for r = 1, n do local i = 1 while i <= #w[r] do if w[r]:sub(i, i) == "#" then local j = i while w[r]:sub(j + 1, j + 1) == "#" do j += 1 end o:m(((i + j) / 2 - 4) * k, 0, z + (n - r) * k, (j - i + 1) * k, 1, k, kol) i = j + 1 else i += 1 end end end end
M.znaczek = znaczek
for i = 1, 4 do
	M["p5gl" .. i] = function(f)
		local o = R.model(45 + ({ 0, 14, 22, 14, 0, -14, -22, -14 })[f % 8 + 1], 1.25)
		o:m(0, .5, -.6, 9.4, .5, 8.4, IND) o:m(0, .4, 0, 8.2, .6, 7.2, TUR) znaczek(o, ZNK[i], .8, 1, f % 2 == 0 and BL or PAP)
		return R.duszek(o, { prog = .4 })
	end
end

-- ---------- dłoń z piasku ----------
-- an: stoi 4, idzie 8 (biega na palcach), staje 3 (podnosi się, otwarta), pac 2 (klaps), trzyma 2 (pięść), pstryk 2, spod 3 (wyłazi z piasku)
function M.dlon(rot, an, f)
	local o = R.model(rot, 1.75)
	local P, J, C = PAL.ppiasekc, PAL.ppiasek, PAL.pskalac
	local function palec(b, x, y, z, a1, a2, dl, bok) -- dwa człony z paznokciem
		local p = b:at(x * .1, y * .1, z * .1, 0, 1, a1, bok or 0) p:m(0, 0, 0, 2.3, 2.3, dl, P) local q = p:at(0, 0, dl * .1, 0, 1, a2) q:m(0, 0, -.4, 2.1, 2.1, dl * .85, J) q:m(0, -.9, dl * .85 - 1.8, 1.4, .6, 1.4, KOSC) return q
	end
	if an == "stoi" or an == "idzie" or an == "spod" then
		-- pająk z palców: nadgarstek z bransoletą z tyłu
		local kop = an == "spod" and ({ -7, -3.4, -1 })[f + 1] or 0
		local bob = an == "idzie" and abs(sin(f / 8 * 2 * pi)) * 1 or an == "stoi" and ({ 0, .4, .7, .4 })[f + 1] or 0
		local b = o:at(0, 0, .56 + (bob + kop) * .1, 0, 1, 6)
		b:m(0, 0, 0, 8.6, 7.4, 3.4, P) b:m(0, 0, 3.2, 7, 6, 1, J) b:m(0, 4.6, .4, 6, 3.6, 3.4, P) b:m(0, 6.6, .2, 7, 1.6, 4, ZL) b:m(0, 6.7, 1.4, 2, 1.8, 1.8, PAL.czer) b:m(0, 8.4, .8, 5, 2.4, 2.6, C)
		for i = 0, 3 do local v = an == "idzie" and sin(f / 8 * 2 * pi + i * 1.9) * 22 or 0 palec(b, -3.6 + i * 2.4, -3.2, 2.4, 46 + v, 84 - v * .6, 5, (i - 1.5) * 15) end
		palec(b, -4.4, 1.4, 1.6, 40, 70, 4.2, -52)
		b:m(-.6, -1, 4.2, 3.4, 2, .3, INK) b:m(-.6, -1, 4.5, 1.2, 1, .2, PAL.czer) -- oko wymalowane na wierzchu dłoni
		if an == "spod" then for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 7, sin(a) * 6, 0, 3.6, 3.4, 1.4 + i % 3, i % 2 == 0 and P or J) end end
		return R.duszek(o, { prog = .5, hatch = true })
	end
	-- stoi na nadgarstku
	local prze = an == "staje" and ({ -6, -14, -22 })[f + 1] or an == "pac" and (f == 0 and 40 or 82) or an == "trzyma" and 10 + f * 5 or an == "pstryk" and 4 or 0
	kr(o, 0, 0, 0, 9, 1.4, P) kr(o, 0, 0, 1.2, 6.6, 1.4, J)
	local b = o:at(0, 0, .2, 0, 1, prze)
	b:m(0, 0, 0, 4.6, 4, 4.4, P) b:m(0, 0, 3, 5.8, 5, 1.6, ZL) b:m(0, -2.6, 3.2, 1.8, .5, 1.2, PAL.czer) b:m(0, 0, 4.6, 8.8, 3.6, 7, P) b:m(0, -1.6, 5.4, 6.8, 1, 5.2, J)
	b:m(0, -2.2, 7.2, 3.4, .5, 1.8, PAP) b:m(0, -2.5, 7.4, 1.4, .4, 1.5, INK) -- oko w środku dłoni
	local zac = an == "trzyma" and 1 or 0
	for i = 0, 3 do local pst = an == "pstryk" and i == 1 palec(b, -3.3 + i * 2.2, 0, 11.2, zac > 0 and 96 or pst and (f == 0 and 100 or 0) or (i - 1.5) * 0, zac > 0 and 92 or pst and (f == 0 and 90 or 0) or 6, 4.4, (i - 1.5) * (zac > 0 and 0 or 9)) end
	palec(b, -4.2, 0, 6.2, zac > 0 and 70 or 6, zac > 0 and 60 or 10, 3.8, -46)
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- obelisk ----------
-- an: stoi 4, idzie 8 (skacze), laduje 4 (oko świeci, iskry), razi 4
function M.obelisk(rot, an, f)
	local o = R.model(rot, 1.6)
	local bob, tul = 0, 0
	if an == "idzie" then local a = f / 8 * pi bob = sin(a) * 5 tul = cos(a) * 9 end
	local lad = an == "laduje" or an == "razi"
	local b = o:at(0, 0, bob * .1, 0, 1, tul)
	local A, J, C = PAL.p5mur, PAL.p5murj, PAL.p5murc
	b:m(0, 0, 0, 9.6, 9.6, 2, C) b:m(0, 0, 2, 7.6, 7.6, 6, A) b:m(0, 0, 8, 6.8, 6.8, 6, A) b:m(0, 0, 14, 6, 6, 4.4, A) b:m(0, 0, 18.4, 4.6, 4.6, 1.6, ZL) b:m(0, 0, 20, 3, 3, 1.4, ZL) b:m(0, 0, 21.4, 1.4, 1.4, 1.4, lad and f % 2 == 0 and PAP or BL)
	for q = -1, 1, 2 do b:m(q * 2.4, -1.6, 18.2, 1.6, 2, 2.6, A) end -- kocie uszy
	-- znaki na ścianach
	for i, z in { 3.2, 9, 5.8 } do local w = ({ 3.8, 3.4, 2 })[i] for _, q in { { 0, -1 }, { 1, 0 }, { -1, 0 } } do local r = (i == 2 and 3.45 or 3.85) b:m(q[1] * r, q[2] * r, z, q[1] == 0 and w or .4, q[1] == 0 and .4 or w, 1, lad and (f % 2 == 0 and PAL.niebj or BL) or IND) end end
	-- oko i mina
	b:m(0, -3.1, 14.6, 4.6, .6, 3, PAP) b:m(0, -3.4, 14.8, lad and 1.2 or 2, .5, 2.4, lad and PAL.nieb or INK) b:at(0, -.33, 1.76, 0, 1, 0, 0):m(0, 0, 0, 5, .8, .8, C) b:m(0, -3.6, 11.6, 2.8, .5, .8, lad and INK or C)
	if lad then
		for i = 0, 6 do local a, z = i * 2.4 + f * 1.3, 3 + (i * 3 + f) % 7 * 2.4 local r = 5.6 - z * .06 b:at(cos(a) * r * .1, sin(a) * r * .1, z * .1, a * 57, 1, 30):m(0, 0, 0, .7, .7, 2.6, i % 2 == 0 and PAL.niebj or PAP) end
		if an == "razi" then for i = 0, 5 do local a = i * pi / 3 + f b:at(cos(a) * .5, sin(a) * .5, 2.1 + i % 2 * .3, a * 57, 1, 50):m(0, 0, 0, .8, .8, 3.4, i % 2 == 0 and BL or PAL.niebj) end end
	end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- koci gwardzista ----------
local GWA = { b = 1.12, c = PAL.bury, cj = PAL.buryb, cc = PAL.buryp, sz = PAP, pas = TER, kol = IND }
-- an: stoi 4, idzie 8, celuje 2 (włócznia cofnięta), pchniecie 2, opuszcza 2 (zdyszany, tarcza na ziemi)
function M.gwardia(rot, an, f)
	local o = R.model(rot, 1.6)
	GWA.roz = (an == "celuje" or an == "pchniecie") and 20 or 0
	local b = cialo(o, GWA, an, f, an == "pchniecie" and 14 or an == "opuszcza" and 22 or an == "idzie" and 5 or 0, 26)
	b:at(0, .28, .1, sin(f * pi / 2) * 10, 1, 30):m(0, 2.4, 0, 1.5, 5, 1.5, GWA.cc)
	-- głowa w pasiastej chuście
	local h = b:at(0, 0, .94, 0, 1, an == "opuszcza" and 16 + f * 4 or 2)
	h:m(0, 0, 0, 7.4, 5.8, 5.6, GWA.c) h:m(0, -3, .3, 4.2, 1.2, 2.4, GWA.cj) h:m(0, -3.8, 1.8, 1.3, .5, .9, PAL.roz) h:m(0, .5, 3.6, 8.4, 6, 2.6, TUR) h:m(0, .7, 6, 7, 5, 1, TUR) for i = -1, 1 do h:m(i * 2.6, .5, 3.5, 1, 6.2, 2.9, ZL) end
	for q = -1, 1, 2 do
		h:m(q * 4.3, .4, -2, 2, 3.4, 6.4, TUR) for i = 0, 2 do h:m(q * 4.3, .4, -1.6 + i * 1.9, 2.2, 3.6, .7, ZL) end
		h:m(q * 2.6, .2, 6.4, 2, 1.7, 2.6, GWA.c) h:m(q * 2.6, -.8, 6.6, 1, .4, 1.5, PAL.roz) h:m(q * 1.9, -2.9, 2.6, 1.6, .5, an == "opuszcza" and .6 or 1.5, INK) if an ~= "opuszcza" then h:m(q * 1.7, -3.2, 3, .6, .4, .7, PAP) h:at(q * .19, -.31, .44, 0, 1, 0, q * 20):m(0, 0, 0, 2.2, .5, .6, GWA.cc) end
	end
	h:m(0, -3, 5.2, 1.4, .9, 2, ZL) h:m(0, -3.4, 5.8, .8, .5, 1, PAL.czer)
	-- włócznia w prawej, wielka tarcza z łapą na lewej
	local cel, pch = an == "celuje", an == "pchniecie"
	local r = reka(b, GWA, 1, cel and 34 or pch and -84 or an == "opuszcza" and -10 or -30, -3)
	local w = r:at(0, -.04, -.06, 0, 1, (cel and -34 or pch and 84 or an == "opuszcza" and 10 or 30) + ((cel or pch) and 86 or an == "opuszcza" and -20 or 0) - (pch and 14 or 0))
	w:m(0, 0, (cel or pch) and -8 or -9, 1.1, 1.1, 24, PAL.ppien) w:m(0, 0, (cel or pch) and 14 or 13, 2.6, 1.2, 1, ZL) w:m(0, 0, (cel or pch) and 15 or 14, 2, .8, 2.6, PAL.stalj) w:m(0, 0, (cel or pch) and 17.4 or 16.4, 1, .7, 1.6, PAP)
	local t = an == "opuszcza" and b:at(-.5, -.5, -.72, 0, 1, -34, 10) or b:at(-.26, pch and -.5 or -.62, -.34, 0, 1, -(pch and 14 or an == "idzie" and 5 or 0))
	t:m(0, 0, 0, 8.4, 1.3, 11, TER) t:m(0, 0, 10.8, 6.4, 1.3, 1.6, TER) t:m(0, 0, 12.2, 3.8, 1.3, .9, TER) t:m(0, -.3, -.4, 9, 1.3, 1.2, ZL) for q = -1, 1, 2 do t:m(q * 4.2, -.3, 0, 1, 1.3, 11, ZL) end t:m(0, -.3, 12.4, 4, 1.4, .9, ZL)
	t:m(0, -.9, 3.6, 3.4, .5, 2.6, KOSC) for i, q in { -2.1, -.75, .75, 2.1 } do t:m(q, -.9, abs(q) > 1 and 6.4 or 7.2, 1.1, .5, 1.5, KOSC) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- gniazdo: przeklęty sarkofag w kształcie śpiącego kota ----------
-- f 0..3 chrapie (wieko się unosi), z = 1 cały, 2 popękany, drzy = coś wychodzi
function M.sarkofag(f, z, drzy)
	local o = R.model(28, 1.7)
	local e = drzy and 5 + f % 2 * 2 or ({ 0, .6, 1.1, .6 })[f % 4 + 1]
	o:m(0, 0, 0, 25, 14, 2, PAL.p5murc) o:m(0, 0, 2, 23, 12, 5, PAL.pgrim) for i = -4, 4 do o:m(i * 2.6, -6.1, 3, 1.3, .5, 2.8, i % 2 == 0 and ZL or PAL.pgrimj) end o:m(0, 0, 6.8, 21, 10, .4, INK) o:m(0, 0, 7, 17, 7, .3, PAL.pgrimb)
	local w = o:at(0, .5, .72, 0, 1, -e * 3.4)
	w:m(0, -5, 0, 23.6, 12.6, 1.4, ZC)
	-- zwinięty kot: grzbiet, zad, głowa na łapach, ogon na nosie
	w:m(3, -4.6, 1.4, 15, 9, 3.6, ZL) w:m(4, -4.4, 5, 12, 7, 2, ZL) w:m(8, -4.8, 1.4, 7, 9.6, 5, ZL) for i = 0, 3 do w:m(1 + i * 3, -4.5, 1.6, 1.3, 9.3, 5.5 - i % 2 * .3, IND) end
	w:m(-7, -6.4, 1.4, 8, 7.6, 5.4, ZL) w:m(-8, -10, 1.4, 4, 1.6, 2.4, PAL.pkosc) w:m(-8, -10.9, 2.8, 1.4, .5, .9, INK) w:m(-1, -10.6, 1.4, 10, 2.4, 2.2, ZC) w:m(5, -10.8, 1.4, 8, 2, 2, IND)
	for q = -1, 1, 2 do w:m(-7 + q * 2.6, -5.8, 6.8, 2.4, 2, 2.8, ZL) w:m(-7 + q * 2.6, -6.9, 7, 1.2, .4, 1.6, TER) w:m(-7 + q * 2, -10.3, 4.6, 2.2, .5, drzy and 1.6 or .6, drzy and PAL.pgrimb or INK) end w:m(-7, -8, 6.6, 5, 3, .8, TUR)
	if z == 2 then for _, q in { { 6, -6 }, { -2, -9.6 }, { 10, -3 } } do w:m(q[1], q[2], 1.6, .7, 4, 5.8, INK) end o:m(12, -8, 0, 4, 3, 2.4, PAL.pgrim) o:m(-13, -7, 0, 3, 3, 1.8, ZC) end
	-- fioletowe łapki wysuwają się spod wieka, z nosa leci Zzz
	if drzy then for i = -1, 1 do o:m(-6 + i * 6, -6.4, 7, 2, 2.6, 1.6, PAL.pgrimj) o:m(-6 + i * 6, -7.8, 6.4, 2.6, 1, 1.4, PAL.pgrimj) end
	else local k = f % 4 for i = 0, 1 do local s = 1.4 + i * .8 local b = o:at(-.9 - i * .24 - k * .04, -.9, 1.7 + i * .44 + k * .1, 16) b:m(0, 0, 0, 3 * s * .7, .6, .8, PAP) b:m(0, 0, 2 * s * .7, 3 * s * .7, .6, .8, PAP) b:m(0, 0, 1 * s * .7, 1.4 * s * .7, .6, .9, PAP) end end
	return R.duszek(o, { prog = .5, hatch = true })
end
return M
