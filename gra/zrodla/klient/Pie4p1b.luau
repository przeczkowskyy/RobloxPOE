--!native
--!optimize 2
-- Boss: BOOMBOOM BORIS. Niedźwiedź cyrkowiec, człowiek armata w kasku z gwiazdą.
-- Zwykły atak: żongluje bombami, które spadają w tej kolejności, w jakiej je podrzucił. Jego pomysł: sam wskakuje do armaty, celownik jeździ za kotkiem, a on leci i odbija się trzy razy, za każdym razem krócej. Armatę można obrócić ciosami: wtedy strzela w ścianę i chwilę z niej wystaje.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local O = require(script.Parent.Obraz)
local Na = require(script.Parent.Pie4n)
local B = { T = {}, POC = {}, SCENKI = {}, SMIERC = {} }
local M = { SK = 2.3 }
B.M = M
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, kr, tar, kula, oko, gwiazda = PAL.tusz, PAL.papier, Na.kr, Na.tar, Na.kula, Na.oko, Na.gwiazda
local KAR, KARC, KARJ, KRE, KREC, TU, TUC, TUJ = PAL.i4kar, PAL.i4karc, PAL.i4karj, PAL.i4kre, PAL.i4krec, PAL.i4tur, PAL.i4turc, PAL.i4turj
local ZL, ZLC, ZA, WA, GR, GRJ, ME, MEC, MEJ = PAL.i4zlo, PAL.i4zloc, PAL.i4zar, PAL.i4wat, PAL.i4gra, PAL.i4graj, PAL.i4met, PAL.i4metc, PAL.i4metj
local FU, FUC, FUJ, FI, FIC = PAL.i4fut, PAL.i4futc, PAL.i4futj, PAL.i4fio, PAL.i4fioc

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
local function bomba(o, x, y, z, r, f, lont) kula(o, x, y, z, r, GR, GR) o:m(x - r * .2, y - r * .42, z + r * .58, r * .24, r * .14, r * .22, MEJ) kr(o, x, y, z + r * .98, r * .34, r * .16, ZLC) if lont ~= false then o:m(x, y, z + r * 1.1, .8, .8, r * .3, KRE) o:m(x, y, z + r * 1.36, f % 2 == 0 and 2.2 or 1.4, 1.4, f % 2 == 0 and 1.4 or 2.2, ZA) o:m(x + (f % 2 - .5), y, z + r * 1.4, 1, 1, 1, KARJ) end end
M.bomba = bomba
-- p: bob, prze (pochylenie), bok, la/ra = lewa i prawa łapa do przodu, lb/rb w bok, s = krok, gl = głowa, me = mina (0 pewny siebie, 1 krzyczy, 2 zawrót głowy, 3 skupiony), bez = bez peleryny
local function postac(o, p, f)
	local s = p.s or 0
	local g = o:at(0, 0, (p.z or 0) * .1, p.obr or 0, 1, p.lez or 0, p.kol or 0)
	for q = -1, 1, 2 do
		local up = max(0, s * q) * 2
		local l = g:at(q * .3, 0, .46, 0, 1, (p.nogi and p.nogi * q or 0) + s * q * 30 + (p.siad and -84 or 0) + (p.lat or 0), p.siad and q * 16 or p.roz and q * p.roz or 0)
		l:m(0, 0, -2.6, 4, 4, 3.4, KRE) l:m(0, 0, -3, 4.4, 4.4, .9, KAR) l:m(0, -.6, -4.6 + up * .2, 4.6, 6, 2.2, FU) for i = -1, 1 do l:m(i * 1.4, -3.7, -4.6 + up * .2, 1, .8, 1, KRE) end
	end
	local b = g:at(0, 0, .4 + (p.bob or 0) * .1, 0, 1, p.prze or 0, p.bok or 0)
	if p.siad then b = g:at(0, 0, .14 + (p.bob or 0) * .1, 0, 1, p.prze or 0, p.bok or 0) end
	b:m(0, 0, 0, 10, 8, 3, KRE) b:m(0, 0, 2.6, 11.4, 9, 7, KAR) b:m(0, -.6, 3, 9.4, 9.2, 4.6, KAR) b:m(0, 0, 9, 9.6, 7.6, 2.4, KAR) for i = -1, 1, 2 do b:m(i * 3.4, -.5, 3, 1.6, 9.2, 6.4, KRE) end
	b:m(0, 0, 1.8, 11.8, 9.4, 1.6, TU) gwiazda(b, 0, -5, 2.7, 2.2, ZL, .6) -- pas z gwiazdą
	b:m(0, -4.4, 6.6, 4.6, .8, 3, KRE) gwiazda(b, 0, -5, 8.2, 1.7, KAR, .4)
	if not p.bez then local c = b:at(0, .42, 1.02, 0, 1, 14 + (p.pel or 0) + abs(s) * 14) c:m(0, 0, -8.4, 9.4, .9, 8.4, FI) c:m(0, .5, -8.6, 10, .7, 1.4, ZL) gwiazda(c, 0, .7, -3.6, 2.6, ZL, .5) end
	kr(b, 0, 0, 10.6, 8.6, 1.2, KRE)
	local pr = nil
	for q = -1, 1, 2 do
		local a, w = q < 0 and (p.ra or -10) or (p.la or -10), q < 0 and (p.rb or 14) or (p.lb or 14)
		local u = b:at(q * .56, -.02, .98, 0, 1, a - s * q * 26, q * -w) u:m(0, 0, -3.4, 4, 4.2, 4.6, KAR) u:m(0, 0, -4, 4.2, 4.4, 1, KRE)
		local v = u:at(0, -.02, -.4, 0, 1, p.zgiecie or -24) v:m(0, 0, -3.4, 3.8, 3.8, 3.8, FU) v:m(0, 0, -5.4, 4.4, 4.4, 2.4, KRE) v:m(q * -2.2, -.6, -4.6, 1.2, 1.6, 1.4, KRE)
		if q < 0 then pr = v end if p.wlapach and (p.wlapach == 2 or q < 0) then bomba(v:at(0, -.1, -.92), 0, 0, 0, 4.8, f) end
	end
	-- głowa w kasku: uszy wystają bokami, gogle na czole
	local h = b:at(0, -.08, 1.12, p.glo or 0, 1, p.gl or 0, p.glb or 0)
	h:m(0, 0, 0, 9.4, 8, 6.4, FU) h:m(0, 0, 1, 10.4, 7.4, 4, FU) h:m(0, -4.4, .4, 5, 2.4, 3.2, FUJ) h:m(0, -5.6, 2.4, 2.4, .8, 1.4, INK) h:m(0, -5.7, 2.9, .8, .3, .5, PAP)
	for q = -1, 1, 2 do
		if p.me == 2 then for _, k in { 45, -45 } do h:at(q * .24, -.42, .42, 0, 1, 0, k):m(0, 0, -1.4, .8, .5, 2.8, INK) end else oko(h, q * 2.4, -4, 3.4, 1.7, p.me == 1 and 2.4 or 1.9, PAP) h:at(q * .24, -.44, .57, 0, 1, 0, q * (p.me == 1 and 16 or p.me == 3 and -26 or -10)):m(0, 0, 0, 2.8, .7, 1, FUC) end
		h:at(q * .5, .06, .52, 0, 1, 0, q * 34):m(0, 0, 0, 3, 1.8, 3.2, FU) h:at(q * .5, -.04, .54, 0, 1, 0, q * 34):m(0, 0, 0, 1.6, .5, 1.8, FUJ)
	end
	if p.me == 1 then h:m(0, -5, -1, 3.6, 1.8, 2, INK) h:m(0, -5.4, -.8, 2, 1.4, 1, KAR) h:m(-1.2, -5.8, .3, .7, .5, .8, PAP) h:m(1.2, -5.8, .3, .7, .5, .8, PAP) elseif p.me == 2 then h:m(.8, -5.4, -1.4, 1.8, 1, 2.4, KARJ) else h:m(0, -5.5, .5, 2.6, .5, .6, INK) end
	h:at(0, .02, .54, 0, 1, p.kask or 0, p.kaskb or 0) local k = h:at(0, .02, .54, 0, 1, p.kask or 0, p.kaskb or 0) k:m(0, 0, 0, 10.8, 8.8, 2.4, KRE) k:m(0, 0, 2.2, 9.6, 7.8, 1.8, KRE) k:m(0, 0, 3.8, 7, 5.8, 1.2, KRE) k:m(0, 0, .2, 3, 9.2, 5, KAR) k:m(0, 0, -.2, 11.2, 9.2, .8, ZL) gwiazda(k, 0, -4.7, 2.9, 1.5, ZL, .4)
	for q = -1, 1, 2 do tar(k, q * 2.7, -4.8, 1.1, 3.2, .9, ZLC) tar(k, q * 2.7, -5.2, 1.1, 2.2, .7, TUJ) k:m(q * 2.7 - .4, -5.6, 1.5, .7, .3, .6, PAP) end
	return b, h, pr
end
function M.boris(rot, an, f)
	local o = R.model(rot, M.SK)
	local p = {}
	if an == "stoi" then p = { bob = ({ 0, .3, .6, .3 })[f + 1], la = -14, ra = -14, lb = 26, rb = 26, me = 0 }
	elseif an == "idzie" then local a = f / 8 * 2 * pi p = { s = sin(a), bob = abs(cos(a)) * 1.2, prze = 8, me = 3 }
	elseif an == "zongl" then -- łapy na zmianę, cztery bomby krążą nad kaskiem
		p = { la = f % 2 == 0 and -104 or -66, ra = f % 2 == 0 and -66 or -104, lb = 18, rb = 18, zgiecie = -52, bob = f % 2 * .7, me = 3, gl = -10 }
		for i = 0, 3 do local a = (i + f / 4) / 4 * pi bomba(o, cos(a) * 10, -5.6, 14 + sin(a) * 15, 4.4, f + i) end
	elseif an == "rzuca" then p = { la = f == 0 and -170 or -50, ra = f == 0 and -170 or -50, prze = f == 0 and -14 or 24, zgiecie = -10, me = 1, wlapach = f == 0 and 2 or nil }
	elseif an == "leci" then p = { lez = 78, z = 7, la = -176, ra = -176, lb = 6, rb = 6, zgiecie = 0, lat = 6, roz = 8, pel = -16 - f * 22, gl = -58, me = f == 0 and 1 or 3 }
	elseif an == "wbity" then p = { lez = 180, z = 13, la = 0, ra = 0, lb = 60, rb = 60, s = f == 0 and .8 or -.8, pel = -90, roz = 10, bez = true }
	elseif an == "skok" then p = f == 0 and { bob = -1.6, prze = 18, la = 40, ra = 40, me = 3 } or f == 1 and { lez = 60, z = 6, la = -120, ra = -120, lb = 60, rb = 60, roz = 26, gl = -50, me = 1, pel = -60 } or { lez = 88, z = 4, la = -120, ra = -120, lb = 66, rb = 66, roz = 30, gl = -30, me = 2 }
	elseif an == "konfetti" then p = { la = -74, ra = -74, lb = -8, rb = -8, zgiecie = -14, prze = f == 0 and -4 or -10, bob = f * .4, me = 1 }
	elseif an == "ogon" then local a = f / 8 * 2 * pi p = { s = sin(a) * 1.3, bob = abs(cos(a)) * 1.8, prze = 14, la = -160 + sin(a * 2) * 20, ra = -160 - sin(a * 2) * 20, lb = 30, rb = 30, zgiecie = -20, me = 1, bez = true, glo = 0 }
	elseif an == "fajer" then p = { ra = -168, rb = 20, la = 30, lb = 40, zgiecie = -6, bob = f * .5, me = 0, prze = -4 }
	elseif an == "oglusz" then p = { siad = true, bob = .2 * (f % 2), bok = ({ -6, 0, 6, 0 })[f + 1], la = 10, ra = 10, lb = 30, rb = 30, gl = 10, glb = ({ 12, 0, -12, 0 })[f + 1], me = 2, kask = -8, kaskb = 16 }
	elseif an == "ryczy" then p = { la = f == 0 and -60 or -140, ra = f == 0 and -140 or -60, lb = 40, rb = 40, zgiecie = -60, prze = -10, bob = f, me = 1, gl = -14 }
	elseif an == "salut" then p = { ra = -140, rb = 46, zgiecie = -96, la = -8, me = 0, prze = -6, bob = .3 } end
	local b, h, pr = postac(o, p, f)
	if an == "konfetti" then local t = b:at(0, -.86, .5, 0, 1, 90) for i = 0, 4 do kr(t, 0, 0, i * 2.6, 4.4 + i * .8, 2.7, i % 2 == 0 and TU or KRE) end kr(t, 0, 0, 13, 6.4, .3, INK) if f == 1 then for i = 0, 5 do t:m(sin(i * 2) * 3, cos(i * 2) * 3, 14 + i % 3 * 2, 1.4, 1.4, 1.2, ({ KAR, ZL, WA, TU, KRE, FI })[i + 1]) end end
	elseif an == "ogon" then -- lont na ogonie
		for i = 0, 4 do b:m(sin(i + f) * 1.2, 5 + i * 1.8, 2 + i * .5, 1, 2, 1, KRE) end bomba(b, sin(f) * 1.4, 16.4, 2, 9, f) for i = 0, 3 do local a = i * 1.6 + f b:m(sin(f) * 1.4 + cos(a) * 3, 16.4 + sin(a) * 2, 15 + i, 1.4, 1.4, 1.4, i % 2 == 0 and ZA or KARJ) end
	elseif an == "fajer" then pr:m(0, -.6, -12, .9, .9, 8, MEC) for i = 0, 7 do local a = i * pi / 4 + f * .4 pr:m(cos(a) * 2.6, -.6 + sin(a) * .8, -13 + sin(a) * 2.6, 1.3, 1.3, 1.3, i % 2 == 0 and ZA or PAP) end pr:m(0, -.6, -13, 2, 2, 2, ZA)
	elseif an == "oglusz" then Na.gwiazdki(h, 12, 7, f)
	elseif an == "wbity" then for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * 7, sin(a) * 6, 0, 4, 4, 1.6 + (i + f) % 2 * 1.2, i % 2 == 0 and PAL.i4des or PAL.i4desc) end end
	return R.duszek(o, { prog = .65 })
end
function M.nic() local o = R.model(0, 1) o:m(0, 0, 0, .2, .2, .2, INK) return R.duszek(o, { prog = .9 }) end
-- armata na złotych kołach. g = kto siedzi w lufie: 0 nikt, 1 Boris wygląda; f = 0..1 iskrzy lont, 2 odrzut po strzale, 3 dymi
function M.lufa(rot, g, f)
	local o = R.model(rot, 2.5)
	local cof = f == 2 and 3 or 0
	for q = -1, 1, 2 do local k = o:at(q * .62, .1 + cof * .1, .48) for i = 0, 9 do local a = i * pi / 5 k:m(0, cos(a) * 4, sin(a) * 4 - 1, 1.6, 2.4, 2.2, i % 2 == 0 and ZL or ZLC) end k:m(0, 0, -.6, 1.2, 7, 1.2, KRE) k:m(0, 0, -3.6, 1.2, 1.2, 7, KRE) k:m(q * .4, 0, -1.2, 1.6, 2.4, 2.4, KAR) end
	o:m(0, 1 + cof, 3.4, 10.6, 2.4, 2, KARC) o:m(0, 7 + cof, 1, 4, 10, 2, KARC) o:m(0, 11.6 + cof, 0, 5, 2.4, 2, ZLC)
	local b = o:at(0, .3 + cof * .1, .74, 0, 1, 52)
	kr(b, 0, 0, -4, 7, 2, ZL) kr(b, 0, 0, -5.4, 3.4, 1.6, ZLC)
	for i = 0, 5 do kr(b, 0, 0, -2.2 + i * 2.6, 9 - i * .2, 2.7, i % 2 == 0 and KAR or KRE) end kr(b, 0, 0, 13.2, 10.4, 2, ZL) kr(b, 0, 0, 15.2, 7.6, .3, INK)
	for q = -1, 1, 2 do gwiazda(b:at(q * .47, 0, .5, q * 90), 0, 0, 0, 2.4, ZL, .5) end gwiazda(b:at(0, .47, .5, 180), 0, 0, 0, 2.4, ZL, .5)
	if f < 2 then b:m(0, 3.8, -4, .9, 2.4, .9, KRE) b:m(0, 5.6, -4, f == 0 and 2.6 or 1.6, 1.6, f == 0 and 1.6 or 2.6, ZA) b:m(f - .5, 5.6, -3.4, 1.2, 1.2, 1.2, KARJ) elseif f == 3 then for i = 0, 3 do b:m(sin(i * 2) * 2, 0, 16 + i * 2.4, 4 - i * .7, 4 - i * .7, 2.2, i % 2 == 0 and PAP or MEJ) end end
	if g == 1 then -- kask z lufy, dwie łapy na brzegu
		local h = b:at(0, 0, 1.44, 0, .92, -44) h:m(0, 0, 0, 9, 7.6, 5, FU) h:m(0, -4.2, .2, 5, 2.4, 3, FUJ) h:m(0, -5.4, 2, 2.4, .8, 1.4, INK) for q = -1, 1, 2 do oko(h, q * 2.2, -3.8, 3, 1.7, 2.2, PAP) h:at(q * .46, .04, .5, 0, 1, 0, q * 34):m(0, 0, 0, 3, 1.8, 3, FU) b:m(q * 4.6, -2, 14.6, 3, 3, 2, KRE) end h:m(0, -5.2, -.8, 3.4, .8, 1.4, INK) for i = -1, 1 do h:m(i, -5.5, 0, .8, .4, .7, PAP) end
		h:m(0, 0, 4.8, 10.4, 8.6, 2.4, KRE) h:m(0, 0, 7, 9, 7.4, 1.8, KRE) h:m(0, 0, 5, 3, 9, 4.6, KAR) h:m(0, 0, 4.6, 10.8, 9, .8, ZL) for q = -1, 1, 2 do tar(h, q * 2.6, -4.7, 6, 3.2, .9, ZLC) tar(h, q * 2.6, -5.1, 6, 2.2, .7, TUJ) end
	end
	return R.duszek(o, { prog = .65 })
end
-- pociski: bomba (0-7 toczy się w locie), siatka asekuracyjna, konfetti, rakieta, sam kask
function B.POC.i4bomba(f) local o = R.model(45, 1.7) bomba(o:at(0, 0, .3, 0, 1, f * 22 - 80, f * 14 - 50), 0, 0, -2, 6, f) return R.duszek(o, { prog = .5 }) end
function B.POC.i4siatka(f) local o = R.model(f < 2 and f * 20 or 0, 1.5) local r = ({ 5, 9, 15, 15 })[min(3, f) + 1] local z = f < 2 and 6 or 1 for i = -3, 3 do o:m(i * r / 3.4, 0, z - abs(i) * .4, .6, r * 2 * (1 - abs(i) * .07), .6, i % 2 == 0 and KRE or MEJ) o:m(0, i * r / 3.4, z - abs(i) * .4 + .3, r * 2 * (1 - abs(i) * .07), .6, .6, i % 2 == 0 and KRE or MEJ) end for i = 0, 7 do local a = i * pi / 4 o:m(cos(a) * r, sin(a) * r, max(0, z - 1.4), 1.8, 1.8, 1.8, i % 2 == 0 and KAR or ZL) end return R.duszek(o, { prog = .4 }) end
function B.POC.i4konf(f) local o = R.model(45, 1.9) local k = { KAR, ZL, WA, TU } for i = 0, 3 do local a = i * pi / 2 + f * .5 o:at(cos(a) * .2, sin(a) * .2, .4, f * 40 + i * 30, 1, f * 50 + i * 40):m(0, 0, 0, 2.8, .7, 2, k[i + 1]) end o:m(0, 0, 3.6, 1.8, 1.8, 1.8, PAP) return R.duszek(o, { prog = .4 }) end
function B.POC.i4raca(f) local o = R.model(45, 1.6) o:m(0, 0, 5, 3, 3, 6, KAR) o:m(0, 0, 11, 2, 2, 1.6, KRE) o:m(0, 0, 12.4, 1, 1, 1.2, KRE) o:m(0, 0, 6.4, 3.3, 3.3, 1.2, KRE) for q = -1, 1, 2 do o:m(q * 2.2, 0, 4.4, 1.6, .8, 2.4, TU) end for i = 0, 2 do o:m((f + i) % 3 - 1, 0, 3 - i * 2.2, 2.6 - i * .6, 2.2 - i * .5, 2.4, i == 0 and ZA or i == 1 and KARJ or PAP) end return R.duszek(o, { prog = .45 }) end
function B.POC.i4kask(f) local o = R.model(45 + f * 12, M.SK) local k = o:at(0, 0, 0, 0, 1, f % 2 == 0 and 5 or -5) k:m(0, 0, 0, 10.8, 8.8, 2.4, KRE) k:m(0, 0, 2.2, 9.6, 7.8, 1.8, KRE) k:m(0, 0, 3.8, 7, 5.8, 1.2, KRE) k:m(0, 0, .2, 3, 9.2, 5, KAR) k:m(0, 0, -.2, 11.2, 9.2, .8, ZL) gwiazda(k, 0, -4.7, 2.9, 1.5, ZL, .4) for q = -1, 1, 2 do tar(k, q * 2.7, -4.8, 1.1, 3.2, .9, ZLC) tar(k, q * 2.7, -5.2, 1.1, 2.2, .7, TUJ) end return R.duszek(o, { prog = .5 }) end
-- sztuczny ogień na niebie: gwiazda, pierścień albo kwiat z iskier; f = 0..5 rośnie i gaśnie
function M.wybuch(ks, f)
	local o = R.model(45, 3) local r = ({ 4, 8, 11, 13, 14, 14 })[f + 1] local g = f > 3 and f - 3 or 0
	local n = ks == 1 and 30 or 18
	for i = 0, n - 1 do local a = i / n * 2 * pi local q = ks == 1 and (.45 + .55 * abs(((a * 5 / (2 * pi) + .25) % 1) * 2 - 1)) or ks == 2 and 1 or (.55 + .45 * abs(cos(a * 3))) if (i + f) % (g + 1) == 0 then local x, z = cos(a) * r * q, sin(a) * r * q + 14 o:m(x, 0, z, 1.8, 1.4, 1.8, ({ ZA, TUJ, WA })[ks]) if f > 0 then o:m(x * .66, 0, (z - 14) * .66 + 14, 1.4, 1.2, 1.4, ({ KARJ, TU, KRE })[ks]) end end end
	if f < 3 then kr(o, 0, 0, 12.6, 5 - f, 3, PAP) end
	return R.duszek(o, { prog = .5 })
end

-- ---------- lista ----------
B.T = {
	i4boris = { n = "BOOMBOOM BORIS", hp = 270000, bije = 3.5, exp = 340, zl = { 1500, 1950 }, r = 1.6, wys = 6.4, pas = 8.6, prog = 40, hoj = 6, od = 40, odr = 0, panc = 30, zyw = 15, boss = true, dud = true, kol = { FU, KAR, KRE, ZL, TU } },
	i4lufa = { n = "HIT IT TO TURN IT!", hp = 900, exp = 2, zl = { 1, 3 }, r = 1.6, wys = 4.4, pas = 5.8, prog = 99, hoj = 0, od = 40, re = 0, odr = 0, stoi = true, dud = true, kol = { KAR, KRE, ZL } },
}
B.STANY = { "i4zongl", "i4wskok", "i4mierzy", "i4leci", "i4wbity", "i4brzuch", "i4konfeti", "i4ogon", "i4fajer", "i4salut" }
local DYM, KONF, ISK, DES = { PAP, MEJ, ME }, { KAR, ZL, TU, WA, KRE }, { ZA, KARJ, PAP }, { PAL.i4des, PAL.i4desc, PAL.i4desj }
local G_, Be_, N_ = nil, nil, nil
local AR = 16.4 -- dokąd Boris może wylądować od środka areny

function B.start(N, RU)
	local G, Be, los, sypnij, poc, obrot = N.G, N.Be, N.los, N.sypnij, N.poc, N.obrot
	G_, Be_, N_ = G, Be, N
	local cZA, cKR, cTU = O.c(ZA), O.c(KRE), O.c(TUJ)
	local S = {}
	local U = Na.boss({ N = N, S = S, ZA = "i4zongl", SILA = { 1, 1.1, 1.2 }, odp = { .7, .5, .35 },
		POPIS = { { "i4armata", "i4konfeti", "i4brzuch" }, { "i4ogon", "i4armata", "i4brzuch", "i4konfeti" }, { "i4fajer", "i4armata", "i4ogon", "i4fajer", "i4konfeti", "i4brzuch" } },
		przed = function(w) Na.kasuj(G, w) end,
		gniew = function(w, fa) G.dzwiek("wielkie", 1, .8) G.dzwiek("g_borsuk", 1.2, .5) G.wstrzas(8) sypnij(w.x, w.y, 3, 40, KONF, 10) for i = 1, 3 do G.krag(w.x, w.y, 3 + i * 2, .5, cZA) end end,
		idz = function(w, dt, dx, dy, d) obrot(w, G.cel(w, dx, dy), 260 * dt) if d > 6 then w.stan = "idzie" N.gonKota(w, dx, dy, 5.2, dt) elseif w.stan ~= "stoi" then w.stan = "stoi" end end })
	local stan, wolny, oglusz, sila = U.stan, U.wolny, U.oglusz, U.sila
	local function huk(X, Y, ro, gl) sypnij(X, Y, ro * .8, floor(ro * 9), DYM, 7) sypnij(X, Y, ro * .5, floor(ro * 5), ISK, 9) G.dzwiek("wybuch", gl or .8, los(.85, 1.1)) G.wstrzas(ro) end
	B.huk = huk

	-- HOT POTATO: bomby lecą po kolei, tak jak krążyły nad głową: pierwsza w kotka, dalsze tam, dokąd ucieka
	function S.i4zongl(w, dt, dx, dy, d, q, fa)
		local n, te = 2 + fa, .3
		if not w.bum then w.bum, q.ile, q.str = true, 0, los(0, 1) < .5 and 1 or -1 G.dzwiek("g_p5pstryk", .8, 1.2) end
		obrot(w, G.cel(w, dx, dy), 300 * dt)
		if q.ile < n and w.t > .6 + q.ile * te then
			q.ile += 1 q.rz = w.t q.str = -q.str
			local X, Y = G.za(w, q.ile == 1 and 0 or .3 + q.ile * .12) if q.ile > 1 then local a = G.zar(w, .3) + pi / 2 X, Y = X + cos(a) * q.str * (.8 + q.ile * .35), Y + sin(a) * q.str * (.8 + q.ile * .35) end X, Y = Na.przytnij(w, X, Y, AR + 1)
			local duza = fa == 3 and q.ile == n local ro = duza and 3 or 2.1 G.dzwiek("rzut", .7, .8 + q.ile * .12)
			table.insert(poc, { typ = "i4bomba", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .95 })
			Be.strefa(X, Y, ro, .95, sila(w, 21, 27), w, function(a, b) huk(a, b, ro) end)
		end
		if w.t > .6 + n * te + .35 then wolny(w) end
	end
	-- HUMAN CANNONBALL
	function S.i4armata(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then
			w.bum = true G.dzwiek("g_piskK", .9, .7) G.dzwiek("werbel", .9, 1)
			-- armata staje po drugiej stronie areny niż kotek, ale tak, żeby dało się do niej dobiec
			local kx, ky = w.x + dx - w.dx, w.y + dy - w.dy local k = max(.1, sqrt(kx * kx + ky * ky)) local X, Y = w.dx - kx / k * 6.5, w.dy - ky / k * 6.5
			for i = 0, 7 do if not G.zajete(X, Y) then break end local a = i * .8 X, Y = w.dx + cos(a) * 6.5, w.dy + sin(a) * 6.5 end
			q.ax, q.ay, q.ox, q.oy = X, Y, w.x, w.y
			local v = N.przywolaj(w, 1, "i4lufa") if not v then wolny(w) return end
			v.x, v.y, v.dx, v.dy, v.el, v.rot = X, Y, X, Y, nil, G.kat(dx, dy) v.mhp = max(300, w.mhp * .026) v.hp = v.mhp q.v, q.obr = v, 0
			sypnij(X, Y, 1.8, 24, DYM, 6) G.wstrzas(3) G.dzwiek("uderzenie", 1, .6)
		end
		local e = min(1, w.t / .7) w.x, w.y, w.z = q.ox + (q.ax - q.ox) * e, q.oy + (q.ay - q.oy) * e, sin(e * pi) * 5 + e * 1.6
		if e >= 1 then w.z = 0 w.pod = true G.dzwiek("g_pop", 1, .6) stan(w, "i4mierzy") q.cx, q.cy, q.tik = w.dx, w.dy, 0 end
	end
	function S.i4mierzy(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky, w.pod = 0, 0, true
		local v, T = q.v, ({ 3, 2.6, 2.3 })[fa]
		if not w.bum then w.bum = true q.zam = nil end
		local kx, ky = w.x + dx, w.y + dy
		local cios = v and v.hp < v.mhp * .5 or not v or v.hp <= 0
		if cios and not q.odwr then
			-- dostała tyle ciosów, że obróciła się do ściany
			q.odwr = true if v then v.pod = true v.hp = max(1, v.hp) v.umar = nil end G.dzwiek("g_p5lancuch", 1, 1.4) G.dzwiek("g_smiechK", .8, 1.2) G.wstrzas(4) sypnij(w.x, w.y, 2, 20, ISK, 7)
			local ux, uy = w.x - w.dx, w.y - w.dy local u = max(.1, sqrt(ux * ux + uy * uy)) q.cx, q.cy = w.dx + ux / u * 17.4, w.dy + uy / u * 17.4 w.t = max(w.t, T - .55)
		end
		if not q.odwr and not q.zam then
			local h = 1 - math.exp(-3.2 * dt) q.cx += (kx + G.zx(w, .18) - q.cx) * h q.cy += (ky + G.zy(w, .18) - q.cy) * h
		end
		local cel_ = G.kat(q.cx - w.x, q.cy - w.y) w.rot = cel_ if v and v.hp > 0 then obrot(v, cel_, (q.odwr and 900 or 400) * dt) end
		q.tik -= dt if q.tik < 0 then q.tik = max(.1, .42 - w.t * .11) G.dzwiek("klik", .7, 1 + w.t * .2) end
		if not q.zam and w.t > T then
			q.zam = true if not q.odwr then q.cx, q.cy = Na.przytnij(w, q.cx, q.cy, AR) end
			if not q.odwr then Be.strefa(q.cx, q.cy, 3.4, 1, sila(w, 31, 38), w, nil) end
		end
		if q.zam and w.t > T + .42 then
			G.dzwiek("wybuch", 1.3, .7) G.dzwiek("wielkie", .8, 1.2) G.wstrzas(7) sypnij(w.x, w.y, 2.2, 34, DYM, 9) local c, s = G.kier(w.rot) sypnij(w.x + c * 2, w.y + s * 2, 1.4, 20, ISK, 11)
			q.ox, q.oy, q.lx, q.ly, q.hop, q.dl, q.wys = w.x, w.y, q.cx, q.cy, 0, q.odwr and .5 or .58, q.odwr and 2.4 or 6.4 w.pod = nil
			q.mur = q.odwr q.odwr, q.zam = nil, nil if v and v.hp > 0 then v.pod = true v.kon_ = G.czas() + .9 end stan(w, "i4leci")
		end
	end
	function S.i4leci(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		local e = min(1, w.t / q.dl) w.x, w.y, w.z = q.ox + (q.lx - q.ox) * e, q.oy + (q.ly - q.oy) * e, 4 * q.wys * e * (1 - e) w.rot = G.kat(q.lx - q.ox, q.ly - q.oy)
		if e < 1 then return end
		w.z = 0
		if q.mur then -- wbił się w bandę: wystają same łapy
			G.wstrzas(9) G.dzwiek("rozpad", 1.1, .7) G.dzwiek("drewno", 1, .6) sypnij(w.x, w.y, 2.2, 36, DES, 9) q.mur = nil Na.nap("WRONG WAY, BORIS!", ZA) stan(w, "i4wbity") return
		end
		q.hop += 1 local ro = 3.6 - q.hop * .45
		G.wstrzas(7 - q.hop) G.dzwiek("wielkie", .9, .8 + q.hop * .2) sypnij(w.x, w.y, ro, 22, DES, 8) Be.fala(w.x, w.y, ro - .6, ro + 4.6, 9.5, sila(w, 15, 19), w, { kolor = cZA })
		if q.hop < 3 then
			local cx, cy = G.kier(G.cel(w, dx, dy)) local s = min(({ 8, 5.4 })[q.hop], d + 1) q.ox, q.oy = w.x, w.y q.lx, q.ly = Na.przytnij(w, w.x + cx * s, w.y + cy * s, AR) if G.zajete(q.lx, q.ly) then q.lx, q.ly = w.x + dx, w.y + dy end
			q.dl, q.wys = ({ .74, .62 })[q.hop], ({ 4.2, 2.6 })[q.hop] stan(w, "i4leci") Be.strefa(q.lx, q.ly, 3.6 - (q.hop + 1) * .45, q.dl, sila(w, 26, 32), w, nil)
		else oglusz(w, 1.1) end
	end
	function S.i4wbity(w, dt, dx, dy, d, q) w.kx, w.ky = 0, 0 if floor(w.t / .3) ~= floor((w.t - dt) / .3) then sypnij(w.x, w.y, 1, 4, DES, 4) G.dzwiek("grzeb", .5, 1.2) end if w.t > 3.6 then G.dzwiek("g_pop", 1, .6) sypnij(w.x, w.y, 1.6, 18, DES, 8) oglusz(w, .7) end end
	-- SAFETY NET, BELLY FLOP: siatka łapie kotka za łapy, a za nią leci brzuch
	function S.i4brzuch(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.et, q.etT = true, 0, "siatka", 0 end
		q.etT += dt
		if q.et == "siatka" then
			obrot(w, G.cel(w, dx, dy), 500 * dt)
			if not q.sia and q.etT > .3 then
				q.sia = true local X, Y = G.za(w, .35) X, Y = Na.przytnij(w, X, Y, AR + 1) G.dzwiek("rzut", .9, .7)
				table.insert(poc, { typ = "i4siatka", x = w.x, y = w.y, z = 3, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .6, fr = function(p) return p.t > .4 and 1 or 0 end }) table.insert(poc, { typ = "i4siatka", x = X, y = Y, z = 0, t = -.6, dl = 1.2, stoi = true, kto = w, fr = function() return 2 end })
				Be.strefa(X, Y, 2.3, .62, sila(w, 9, 12), w, function(a, b) G.dzwiek("wezel", .9, .8) sypnij(a, b, 2, 8, { KRE, MEJ }, 4) end, cKR, "korzen")
			end
			if q.etT > .72 then
				local X, Y = w.x + dx, w.y + dy X, Y = Na.przytnij(w, X, Y, AR) q.et, q.etT, q.sia, q.ox, q.oy, q.lx, q.ly = "leci", 0, nil, w.x, w.y, X, Y w.rot = G.cel(w, dx, dy) q.ile += 1 G.dzwiek("zryw", 1, .6)
				Be.strefa(X, Y, 3.9, 1.05, sila(w, 30, 37), w, function(a, b) G.wstrzas(8) G.dzwiek("wielkie", 1, .7) sypnij(a, b, 3.4, 36, DES, 9) Be.fala(a, b, 3.4, 13, 9, sila(w, 16, 20), w) end)
			end
		elseif q.et == "leci" then local e = min(1, q.etT / 1.05) w.x, w.y, w.z = q.ox + (q.lx - q.ox) * e, q.oy + (q.ly - q.oy) * e, 30 * e * (1 - e) if e >= 1 then w.z, q.et, q.etT = 0, "lezy", 0 end
		elseif q.etT > 1.1 then if q.ile < (fa == 3 and 2 or 1) then q.et, q.etT = "siatka", 0 else wolny(w, .4) end end
	end
	-- CONFETTI CANNON: kręci się w kółko i sypie ostrym konfetti w spiralę
	function S.i4konfeti(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.a, q.tik, q.str = true, math.rad(G.cel(w, dx, dy)) + pi * .6, 0, los(0, 1) < .5 and 1 or -1 G.dzwiek("g_wdech", .8, 1.2) end
		if w.t < .55 then obrot(w, math.deg(q.a) + 90, 700 * dt) return end
		local n = fa == 3 and 3 or 2
		if w.t < 3.2 then
			q.a += dt * q.str * (1.7 + fa * .15) w.rot = math.deg(q.a) + 90 q.tik -= dt
			if q.tik < 0 then q.tik = .14 q.wys_ = w.t G.dzwiek("g_pop", .45, los(1.2, 1.7)) for i = 0, n - 1 do local a = q.a + i * 2 * pi / n local c, s = cos(a), sin(a) table.insert(poc, { typ = "i4konf", x = w.x + c * 3, y = w.y + s * 3, z = .7, vx = c * 7.6, vy = s * 7.6, t = 0, dl = 2.1, dmg = sila(w, 15, 20), kto = w, r = .75 }) end end
		elseif w.t > 3.7 then wolny(w, .7) end
	end
	-- SOMEONE LIT MY TAIL: biega w panice z bombą na ogonie, a na końcu wybucha
	function S.i4ogon(w, dt, dx, dy, d, q, fa)
		if not w.bum then w.bum, q.a, q.tik, q.wyb, q.sk = true, G.cel(w, dx, dy), 0, nil, 0 G.dzwiek("g_piskK", 1.1, .7) G.dzwiek("ogien", .8, 1.6) Na.nap("HIS TAIL IS LIT! RUN!", KARJ) end
		local T = 3.4
		if w.t < T then
			q.sk -= dt if q.sk < 0 then q.sk = .5 q.bok = los(-34, 34) end
			local r = (G.cel(w, dx, dy) + (q.bok or 0) - q.a + 180) % 360 - 180 q.a += math.clamp(r, -190 * dt, 190 * dt) w.rot = q.a local x, y = G.kier(q.a) w.stan = "i4ogon" local ox, oy = w.x, w.y G.rusz(w, x * 9.4 * dt, y * 9.4 * dt)
			if (w.x - ox) ^ 2 + (w.y - oy) ^ 2 < (3 * dt) ^ 2 then q.a += 200 * dt end
			w.x, w.y = Na.przytnij(w, w.x, w.y, 17)
			q.tik -= dt if q.tik < 0 then q.tik = .3 Be.kaluza(w.x - x * 2.4, w.y - y * 2.4, 1, 2.6, { dmg = sila(w, 5, 7), ef = "ogien", kolor = O.c(KARJ) }) G.dzwiek("klik", .6, 1 + w.t * .25) end
			if d < 1.9 and w.t > .4 and w.t - (q.zd or -9) > 1 then q.zd = w.t G.boli(sila(w, 14, 18), dx / max(d, .1), dy / max(d, .1), 10, w) end
		elseif not q.wyb then q.wyb = true q.zd = nil w.kx, w.ky = 0, 0 G.dzwiek("g_piskK", 1, 1.2) Be.strefa(w.x, w.y, 6.4, .95, sila(w, 34, 42), w, function(a, b) huk(a, b, 6, 1.3) G.dzwiek("wielkie", 1, .7) Be.fala(a, b, 6, 15, 10, sila(w, 15, 19), w, { kolor = cZA }) end)
		elseif w.t > T + 1 then q.zd = nil oglusz(w, 2.3) end
	end
	-- GRAND FINALE: trzy fajerwerki, każdy rysuje na ziemi inny kształt
	function S.i4fajer(w, dt, dx, dy, d, q, fa)
		w.kx, w.ky = 0, 0
		if not w.bum then w.bum, q.ile, q.od_ = true, 0, floor(los(0, 2.99)) G.dzwiek("ogien", 1, 1.4) end
		obrot(w, G.cel(w, dx, dy), 200 * dt)
		if q.ile < 3 and w.t > .5 + q.ile * 1.25 then
			q.ile += 1 local ks = (q.od_ + q.ile) % 3 + 1 local X, Y = G.za(w, .3) X, Y = Na.przytnij(w, X, Y, 14)
			table.insert(poc, { typ = "i4raca", x = w.x, y = w.y, z = 5, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .55, po = function() table.insert(poc, { typ = "i4wyb" .. ks, x = X, y = Y, z = 3.4, t = 0, dl = .7, stoi = true, fr = function(p) return min(5, floor(p.t / .117)) end }) G.dzwiek("g_pop", 1, .7) end }) G.dzwiek("g_piskK", .7, 1.6)
			local dl, sl = 1.3, function() return sila(w, 24, 30) end
			local dz = -9 local function bum(a, b) sypnij(a, b, 1.4, 10, KONF, 8) if G.czas() - dz > .05 then dz = G.czas() G.dzwiek("wybuch", 1, .9) G.wstrzas(4) end end
			if ks == 1 then local a = los(0, 72) for i = 0, 4 do Be.pas(X, Y, a + i * 72, 8.4, .95, dl, sl(), w, function() local c, s = G.kier(a + i * 72) bum(X + c * 5, Y + s * 5) end, { kolor = cZA }) end
			elseif ks == 2 then Be.stozek(X, Y, 0, 180, 7.4, dl, sl(), w, function() for i = 0, 7 do bum(X + cos(i * .785) * 5.4, Y + sin(i * .785) * 5.4) end end, { od = 3.1, kolor = cTU })
			else for i = 0, 5 do local a = i * pi / 3 Be.strefa(X + cos(a) * 4.4, Y + sin(a) * 4.4, 1.9, dl - .3 + i * .12, sl(), w, bum, O.c(WA)) end Be.strefa(X, Y, 1.7, dl + .5, sl(), w, bum, O.c(WA)) end
		end
		if w.t > .5 + 3 * 1.25 + .7 then wolny(w, .5) end
	end
	RU.i4boris = U.mysl
	function RU.i4lufa(w, dt)
		w.t += dt w.kx, w.ky, w.stan = 0, 0, "stoi"
		if not w.pan or w.pan.hp <= 0 or w.kon_ and G.czas() > w.kon_ then sypnij(w.x, w.y, 1.6, 18, DYM, 6) Na.zgas(G, w) end
	end
end
for ks = 1, 3 do B.POC["i4wyb" .. ks] = function(f) return M.wybuch(ks, min(5, f)) end end

-- ---------- scenki ----------
-- Werble. Armata sama toczy się na środek, lont się pali, wszyscy czekają... strzał, a Boris spada głową w dół tam, gdzie nikt nie patrzył.
B.SCENKI.i4boris = { dl = 5, im = 3.3, f = function(w, t, N)
	local G = N.G w.fazaB, w.wol = 1, nil w.rot = 45
	if t < 2.15 then
		w.pod, w.stan, w.t, w.x, w.y = true, "i4niema", t, w.dx, w.dy
		if N.raz("ar") then table.insert(G.poc(), { wy = true, typ = "i4lufa1", x = w.dx - 11, y = w.dy - 11, z = 0, t = 0, dl = 9, stoi = true, fr = function(p) local e = 1 - (1 - min(1, p.t / 1.1)) ^ 2 p.x, p.y = w.dx - 11 + 6 * e, w.dy - 11 + 6 * e return p.t < 2 and floor(p.t * 10) % 2 or p.t < 2.3 and 2 or 3 end }) end
		if N.raz("we" .. floor(t / .5)) then G.dzwiek("werbel", .8, .8 + t * .2) end if t < 1.1 and N.raz("tr" .. floor(t / .12)) then N.pyl(w.dx - 11 + t * 5, w.dy - 11 + t * 5, 1, 3, DYM, 3) end
	elseif t < 3.1 then
		w.pod = nil local e = min(1, (t - 2.15) / .75) w.x, w.y, w.z = w.dx - 3.4 * (1 - e), w.dy - 3.4 * (1 - e), 5 * (1 - e) + 40 * e * (1 - e) w.stan, w.t = e < .5 and "i4leci" or e < 1 and "i4spada" or "i4wbity", t w.rot = 135
		if N.raz("st") then G.dzwiek("wybuch", 1.3, .7) G.wstrzas(9) N.pyl(w.dx - 3.6, w.dy - 3.6, 2, 34, DYM, 9, 4) N.pyl(w.dx - 3.6, w.dy - 3.6, 2, 30, KONF, 11, 5) end
		if e >= 1 and N.raz("bu") then w.z = 0 G.dzwiek("wielkie", 1, .7) G.wstrzas(10) N.pyl(w.x, w.y, 2.6, 40, DES, 9) end
	elseif t < 3.7 then w.x, w.y, w.z, w.stan, w.t = w.dx, w.dy, 0, "i4wbity", t if N.raz("no" .. floor(t / .25)) then G.dzwiek("grzeb", .6, 1.2) end
	elseif t < 4.3 then w.stan, w.t = "i4salut", t if N.raz("sa") then G.dzwiek("g_pop", 1, .7) N.pyl(w.x, w.y, 2, 24, KONF, 9, 3) G.dzwiek("wiwat", .8, 1.1) end
	else N.ryk(w, "ryk", .7) if N.raz("ry") then G.dzwiek("g_borsuk", 1.2, .5) N.pyl(w.x, w.y, 4, 40, KONF, 10, 3) end end
end }
-- Ukłon, salut, lont na ogonie dochodzi do końca: Boris odlatuje w niebo i rozbłyska jako fajerwerk. Spada sam kask.
B.SMIERC = { i4boris = { dl = 5.3, tempo = .35, cicho = true, f = function(w, t, N)
	local G = N.G w.rot, w.pod = 45, nil w.x, w.y = w.sx, w.sy
	if t < 1 then w.z, w.stan, w.t = 0, "oglusz", t if N.raz("gw") then G.dzwiek("g_borsuk", .8, .7) end
	elseif t < 1.9 then w.stan, w.t = "i4salut", t if N.raz("sa") then G.dzwiek("werbel", 1, 1.2) end if N.raz("is" .. floor(t / .08)) then N.pyl(w.x, w.y, 1, 3, ISK, 5, 1) end
	elseif t < 2.9 then local e = (t - 1.9) / 1 w.stan, w.t, w.z = "i4start", t, e * e * 26 if N.raz("od") then G.dzwiek("wybuch", 1.2, .8) G.dzwiek("g_piskK", 1.2, .8) G.wstrzas(8) N.pyl(w.x, w.y, 2.4, 40, DYM, 9, 1) end if N.raz("sm" .. floor(t / .05)) then N.pyl(w.x, w.y, .8, 3, ISK, 4, w.z) end
	else
		w.stan, w.t, w.z = "i4niema", t, 0
		if N.raz("fa") then G.dzwiek("wybuch", 1.3, .9) G.dzwiek("wiwat", 1, 1) G.wstrzas(6) for i = 1, 3 do table.insert(G.poc(), { wy = true, typ = "i4wyb" .. i, x = w.sx + (i - 2) * 2.4, y = w.sy - (i - 2) * 2.4, z = 6.5 + (i % 2) * 2, t = -(i - 1) * .18, dl = .8, stoi = true, fr = function(p) return math.clamp(floor(p.t / .13), 0, 5) end }) end N.pyl(w.sx, w.sy, 3, 50, KONF, 10, 9)
			table.insert(G.poc(), { wy = true, typ = "i4kask", x = w.sx, y = w.sy, z = 12, t = 0, dl = 4, stoi = true, fr = function(p) p.z = max(0, 12 - p.t * p.t * 22) return p.z > 0 and floor(p.t * 12) % 8 or p.t < 1.5 and floor(p.t * 9) % 2 or 1 end }) end
		if t > 3.65 and N.raz("ka") then G.dzwiek("puszka", 1, .8) G.wstrzas(2) end
	end
end } }

-- ---------- rysowanie ----------
function B.poza(w, czas)
	local st, t = w.stan, w.t local q = type(w.wol) == "table" and w.wol or nil
	if st == "idzie" then return "idzie", floor(w.faza) % 8
	elseif st == "i4zongl" then if q and q.rz and t >= q.rz and t - q.rz < .12 then return "rzuca", 1 end return "zongl", floor(czas * 9) % 4
	elseif st == "i4armata" then return "leci", 0 elseif st == "i4leci" then return "leci", floor(czas * 10) % 2 elseif st == "i4spada" or st == "i4wbity" then return "wbity", floor(czas * 7) % 2 elseif st == "i4start" then return "salut", 0
	elseif st == "i4brzuch" then local e = q and q.et or (w.z or 0) > .3 and "leci" or "siatka" if e == "siatka" then return "rzuca", (q and q.etT or t) < .3 and 0 or 1 end return "skok", e == "leci" and 1 or 2
	elseif st == "i4konfeti" then return "konfetti", t > .55 and floor(czas * 12) % 2 or 0 elseif st == "i4ogon" then return "ogon", t < 3.4 and floor(czas * 16) % 8 or floor(czas * 20) % 8
	elseif st == "i4fajer" then return "fajer", floor(czas * 6) % 2 elseif st == "oglusz" then return "oglusz", floor(czas * 5) % 4 elseif st == "ryczy" then return "ryczy", floor(czas * 9) % 2 elseif st == "i4salut" then return "salut", 0 end
	return "stoi", floor(czas * 3) % 4
end
local OSIEM = { zongl = true, rzuca = true, skok = true, oglusz = true, ryczy = true, fajer = true, wbity = true, salut = true }
function B.rysuj(w, duszek, czas, r)
	if w.typ == "i4lufa" then
		local p = w.pan local f = p and p.stan == "i4mierzy" and floor(czas * 10) % 2 or w.kon_ and (w.kon_ - G_.czas() > .7 and 2 or 3) or 0 local g = p and p.stan == "i4mierzy" and 1 or 0
		return duszek(`i4lu{r}{g}{f}`, M.lufa, r * 22.5, g, f)
	end
	if w.stan == "i4mierzy" or w.stan == "i4niema" then return duszek("i4nic", M.nic) end
	local an, f = B.poza(w, czas) if OSIEM[an] then r = floor((r + 1) / 2) % 8 * 2 end
	return duszek(`i4bo{an}{r}/{f}`, M.boris, r * 22.5, an, f)
end
function B.POC.i4lufa1(f) return M.lufa(135, 0, f) end
function B.zadania(d)
	for r = 0, 15 do for an, n in { stoi = 4, idzie = 8, leci = 2, konfetti = 2, ogon = 8 } do for f = 0, n - 1 do d(`i4bo{an}{r}/{f}`, M.boris, r * 22.5, an, f) end end
		for an, n in { zongl = 4, rzuca = 2, skok = 3, oglusz = 4, ryczy = 2, fajer = 2, wbity = 2 } do if r % 2 == 0 then for f = 0, n - 1 do d(`i4bo{an}{r}/{f}`, M.boris, r * 22.5, an, f) end end end
		for f = 0, 1 do d(`i4lu{r}1{f}`, M.lufa, r * 22.5, 1, f) end for f = 2, 3 do d(`i4lu{r}0{f}`, M.lufa, r * 22.5, 0, f) end end
	d("i4bosalut2/0", M.boris, 45, "salut", 0)
end
-- celownik na podłodze: jeździ za kotkiem, póki armata mierzy; obwódka = ile jeszcze ciosów do obrócenia
function B.podloga(ekran)
	Na.napisy(ekran)
	local w = Na.szukaj(G_, "i4boris") if not w or w.hp <= 0 or w.stan ~= "i4mierzy" then return end
	local q = type(w.wol) == "table" and w.wol or nil if not q or not q.cx then return end
	local X, Y = ekran(q.cx, q.cy) local k = O.c(q.zam and PAL.czer or ZA) local m = floor(w.t * (q.zam and 14 or 5)) % 2
	O.krag(X, Y, 3.4, q.zam and .4 or 0, k) O.krag(X, Y, 1.6 + m * .2, 0, k) for i = 0, 3 do local c, s = cos(i * pi / 2), sin(i * pi / 2) for j = 2, 4 do local a, b = ekran(q.cx + c * j * .95, q.cy + s * j * .95) O.krag(a, b, .28, 1, k) end end
	local v = q.v if v and v.hp > 0 and not v.pod then local a, b = ekran(v.x, v.y) local z = math.clamp((v.hp / v.mhp - .5) * 2, 0, 1) O.krag(a, b, 2.6, 0, O.c(TUJ)) O.krag(a, b, 2.6 * z, 0, O.c(TUJ)) end
end
local ost = nil
function B.krok()
	local w = Na.szukaj(G_, "i4boris") local st = w and w.hp > 0 and not w.czeka and w.stan or nil
	if st ~= ost then if st == "i4mierzy" then Na.baner("HUMAN CANNONBALL!", "smack the cannon to turn it around", ZA) end ost = st end
end
function B.czysc() ost = nil end
return B
