--!native
--!optimize 2
-- Wygląd pustyni 3 (kanion grzmotów): potwory, pociski, przeszkody, skrzynie, krata, schowki, kot z zadaniem. Ruch i ataki są w Pus3.luau, Mama Roc w Pus3c.luau.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local M = {}
local sin, cos, abs, pi, max, min, floor = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor
local INK, PAP = PAL.tusz, PAL.papier
local DR, DRC, DRJ = PAL.p3drew, PAL.p3drewc, PAL.p3drewj
local function kr(o, x, y, z, r, h, k) for _, q in { { 1, .56 }, { .56, 1 }, { .84, .84 } } do o:m(x, y, z, q[1] * r, q[2] * r, h, k) end end
M.kr = kr
-- walec leżący wzdłuż osi x (koło widać z boku)
local function wal(o, x, y, z, dl, r, k) for _, q in { { 1, .5 }, { .5, 1 }, { .8, .8 } } do o:m(x, y, z - q[2] * r / 2, dl, q[1] * r, q[2] * r, k) end end

-- ---------- potwory (0,1 klocka, przód patrzy na -y) ----------
-- pancernik: pasiasty pancerz, wielkie uszy, długi nos; stoi 4, idzie 8, zwija 2, kula 8, kreci 2 (siedzi oszołomiony)
function M.pancernik(rot, an, f)
	local m = R.model(rot, 1.5)
	local c, cc, cj = PAL.p3pan, PAL.p3panc, PAL.p3panj
	if an == "kula" then
		local b = m:at(0, 0, .5, 0, 1, f * 45)
		for i = -2, 2 do local r = ({ 6.4, 8.8, 9.8, 8.8, 6.4 })[i + 3] wal(b, i * 1.7, 0, 0, 1.75, r, i % 2 == 0 and c or cc) end
		b:m(0, -4.6, -1.2, 3, 1, 2.6, cj) b:m(0, -4.9, .6, 1.6, .8, .8, INK) for q = -1, 1, 2 do b:m(q * 2.6, -4, 1.6, 1.4, 1, 1.4, PAL.roz) end b:m(0, 4.6, -.6, 2, 1, 1.4, cj)
		return R.duszek(m, { prog = .5 })
	end
	local s, bob, prz, gl = 0, 0, 0, 0
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * .8 elseif an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] gl = ({ 0, 4, 8, 4 })[f + 1] elseif an == "zwija" then prz, bob, gl = 6 + f * 8, .3 + f * .6, 34 + f * 26 else prz, gl, bob = -24, f == 0 and -10 or 12, .4 end
	for q = -1, 1, 2 do m:m(q * 2.6, -2.8 - s * q * 1.2, max(0, s * q), 1.8, 2.4, 2, cj) m:m(q * 2.7, 2.8 + s * q * 1.2, max(0, -s * q), 1.9, 2.6, 2.1, cj) m:m(q * 2.6, -3.9 - s * q * 1.2, max(0, s * q), 1.8, .5, .7, INK) end
	local b = m:at(0, 0, (1.8 + bob) * .1, 0, 1, prz)
	-- pancerz z pięciu obręczy, jaśniejsze szwy
	for i = -2, 2 do local h = ({ 3.6, 4.8, 5.2, 4.8, 3.4 })[i + 3] local w = ({ 6, 7.4, 7.8, 7.4, 6 })[i + 3] b:m(0, i * 1.85, 0, w, 1.75, h, i % 2 == 0 and c or cc) b:m(0, i * 1.85, h, w - 2.2, 1.75, 1.1, i % 2 == 0 and c or cc) b:m(0, i * 1.85 - .85, h * .2, w + .3, .3, h * .6, cj) end
	local t = b:at(0, .5, .12, s * 10, 1, -14) for i = 0, 3 do t:m(0, i * 1.5, -.4 + i * .1, 2 - i * .4, 1.6, 1.8 - i * .35, i % 2 == 0 and cc or cj) end
	local h = b:at(gl == 12 and .1 or 0, -.46, .14, an == "kreci" and (f * 24 - 12) or 0, 1, gl)
	h:m(0, -1.4, 0, 4.2, 3.6, 3.6, cj) h:m(0, -1.2, 3.2, 3.6, 3.2, 1, c) h:m(0, -4, .2, 2.4, 3, 1.9, cj) h:m(0, -5.7, .9, 1.5, .9, 1.2, PAL.roz)
	for q = -1, 1, 2 do h:m(q * 1.7, .2, 3.4, 1.3, .8, 3.2, c) h:m(q * 1.7, -.25, 3.8, .7, .3, 2.2, PAL.roz) if an == "kreci" then h:m(q * 1.2, -3.3, 1.9, 1.3, .4, .4, INK) h:m(q * 1.2, -3.3, 1.5, .4, .4, 1.3, INK) else h:m(q * 1.4, -3.2, 1.6, .9, .4, 1.4, INK) h:m(q * 1.3, -3.4, 2.3, .4, .3, .5, PAP) end end
	return R.duszek(m, { prog = .45 })
end
-- surykatka górnik: kask z lampką, gogle, kamizelka; stoi 4, idzie 8, rzuca 4 (zapala, bierze zamach, zamach, rzut), zatyka 2 (łapy na uszach)
function M.surykatka(rot, an, f)
	local m = R.model(rot, 1.5)
	local c, cc, cj = PAL.p3sur, PAL.p3surc, PAL.p3surj
	local s, bob, prz, l, p, gl = 0, 0, 0, 14, 14, 0
	if an == "idzie" then local fa = f / 8 * 2 * pi s = sin(fa) bob = abs(cos(fa)) * 1.1 l, p, prz = s * 34, -s * 34, 8 elseif an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] gl = ({ 0, 22, 0, -22 })[f + 1]
	elseif an == "rzuca" then l, p, prz = ({ 60, 50, 40, 20 })[f + 1], ({ -60, -120, -165, 30 })[f + 1], ({ 4, -6, -14, 20 })[f + 1] else l, p, prz, bob = -150, -150, 10, f * .3 end
	for q = -1, 1, 2 do m:m(q * 1.5, -s * q * 2, max(0, s * q) * 1.2, 1.8, 2, 3.2, c) m:m(q * 1.5, -s * q * 2 - .9, max(0, s * q) * 1.2, 2, 3.4, 1, cc) end
	local t = m:at(0, .16, .3, s * 14 + (an == "stoi" and f * 8 - 12 or 0), 1, 24) t:m(0, 2.4, -.6, 1.3, 5, 1.3, c) t:m(0, 5.4, -.6, 1.2, 1.8, 1.2, INK)
	local b = m:at(0, 0, (2.8 + bob) * .1, 0, 1, prz)
	b:m(0, 0, 0, 4.6, 3.8, 7.4, c) b:m(0, -1.9, .6, 3, .5, 5.6, cj) b:m(0, .1, 6.8, 4, 3.4, 1.2, c)
	-- kamizelka z odblaskiem i pas z laskami
	for q = -1, 1, 2 do b:m(q * 1.9, -.2, 1.6, 1.2, 4.2, 5, PAL.p3fio) b:m(q * 1.9, -.2, 3.4, 1.3, 4.4, .7, PAL.zloto) end b:m(0, 0, .8, 5, 4.2, 1.1, DRC) for i = -1, 1 do b:m(i * 1.2, -2.4, .2, .8, .8, 2, PAL.czer) end
	-- kilof na plecach
	local k = b:at(0, .24, .1, 0, 1, 0, 34) k:m(0, 0, -1, .8, .7, 9, DR) k:m(0, 0, 7.4, 6, .8, 1.1, PAL.stalj) k:m(3.4, 0, 6.8, 1.2, .7, 1, PAL.stal) k:m(-3.4, 0, 6.8, 1.2, .7, 1, PAL.stal)
	local h = b:at(0, -.02, .78, gl, 1, an == "zatyka" and 14 or -prz * .5)
	h:m(0, 0, 0, 4.4, 3.8, 3.8, c) h:m(0, -2.6, .3, 2.2, 2, 1.7, cj) h:m(0, -3.7, 1, 1.2, .7, .9, INK)
	for q = -1, 1, 2 do h:m(q * 1.2, -2, 1.5, 1.7, .6, 1.6, cc) h:m(q * 1.2, -2.3, 1.7, 1, .4, 1.1, an == "zatyka" and cc or INK) if an ~= "zatyka" then h:m(q * 1.05, -2.5, 2.2, .4, .3, .4, PAP) end h:m(q * 2.4, .4, 1.6, .7, 1.2, 1.3, cc) end
	h:m(0, .1, 3.5, 5.4, 5.2, .7, PAL.zlotoc) h:m(0, .2, 4.2, 4.4, 4, 1.7, PAL.zloto) h:m(0, .2, 5.9, 1.2, 3.6, .6, PAL.zlotoc) h:m(0, -2.2, 4.2, 1.7, .9, 1.6, PAL.latarnia) h:m(0, -2.7, 4.5, 1.1, .4, 1, PAL.blyskj)
	for q = -1, 1, 2 do
		local r = b:at(q * .27, 0, .62, 0, 1, q > 0 and p or l, an == "zatyka" and q * 26 or q * 6) r:m(0, 0, -4.4, 1.4, 1.6, 4.8, c) r:m(0, -.2, -5.4, 1.6, 1.8, 1.4, cc)
		if q > 0 and an == "rzuca" and f < 3 then r:m(0, -.6, -8.6, 1.5, 1.5, 3.6, PAL.czer) r:m(0, -.6, -7.4, 1.7, 1.7, .7, PAL.p3krem) r:m(0, -.6, -9.6, .4, .4, 1.2, DRC) r:m(0, -.6, -10.8 - f * .1, 1.3, 1.3, 1.3, f % 2 == 0 and PAL.blyskj or PAL.zloto) end
	end
	return R.duszek(m, { prog = .4 })
end
-- kaktus rewolwerowiec: kapelusz, chusta, dwa colty; stoi 4, idzie 4 (kołysze się), mierzy 4 (palce przy kaburach), strzal 2, chlodzi 2 (dmucha w lufę), gapi 2 (kapelusz spadł na oczy)
function M.kaktus(rot, an, f)
	local m = R.model(rot, 1.55)
	local c, cc, cj = PAL.p3kak, PAL.p3kakc, PAL.p3kakj
	local bob, prz, bok, l, p, kap = 0, 0, 0, 0, 0, 0
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] elseif an == "idzie" then bok = ({ -8, 0, 8, 0 })[f + 1] bob = f % 2 * .8 elseif an == "mierzy" then bob, prz, l, p, kap = -.4, 6, 16 + f % 2 * 6, 16 + (f + 1) % 2 * 6, 10
	elseif an == "strzal" then prz, l, p = f == 0 and -10 or -4, -88, -88 elseif an == "chlodzi" then prz, p, l = -4, -118, 6 else kap = 30 end
	for q = -1, 1, 2 do m:m(q * 1.8, -.4 + (bok ~= 0 and q * bok * .1 or 0), max(0, q * bok) * .16, 2.4, 3.6, 1.6, DRC) m:m(q * 1.8, .2, 1.2 + max(0, q * bok) * .16, 2, 2.2, 1.4, DR) m:m(q * 1.8, 1.7, .4 + max(0, q * bok) * .16, .8, .8, .8, PAL.stalj) end
	local b = m:at(0, 0, (2.4 + bob) * .1, 0, 1, prz, bok)
	b:m(0, 0, 0, 6.2, 4.6, 12, c) b:m(0, 0, 0, 4.6, 6, 12, c) b:m(0, 0, 12, 4.4, 4.4, 1, cj) for _, x in { -2, 0, 2 } do b:m(x, -3.06, 1, .5, .2, 4, cc) b:m(3.12, x * .8, 1.4, .2, .5, 9, cc) end
	for i = 0, 7 do b:m((i % 3 - 1) * 2 + .6, -3.2, 1.6 + i * 1.2 % 4, .3, .5, .3, PAP) end
	-- pas z klamrą i kabury
	b:m(0, 0, 1.6, 6.8, 6.5, 1.3, DRC) b:m(0, -3.4, 1.5, 1.8, .5, 1.6, PAL.zloto) for q = -1, 1, 2 do b:m(q * 3.6, -.6, -.6, 1, 2, 2.8, DR) if an ~= "strzal" and not (an == "chlodzi" and q > 0) then b:m(q * 3.7, -.6, 2, .9, 1.2, 1.6, PAL.stal) end end
	-- twarz: krzywe brwi, wykałaczka, chusta
	b:m(0, -.2, 5, 6.9, 6.4, 1.6, PAL.czer) b:m(0, -3.3, 3.8, 3.4, .5, 1.6, PAL.czer) b:m(0, -3.4, 2.9, 1.6, .5, 1, PAL.czer)
	if an ~= "gapi" then for q = -1, 1, 2 do b:m(q * 1.4, -3.2, 8, 1.5, .4, 2.1, INK) b:m(q * 1.4 - .3, -3.4, 9, .5, .3, .6, PAP) b:at(q * .15, -.33, 1.03, 0, 1, 0, q * 16):m(0, 0, 0, 2.2, .5, .7, cc) end end b:m(.4, -3.2, 7, 2, .3, .5, INK) b:m(2, -4, 7, .3, 2, .3, DRJ)
	local k = b:at(0, an == "gapi" and -.1 or .06, an == "gapi" and 1.02 or 1.24, 0, 1, kap) k:m(0, 0, 0, 9.6, 6.6, .8, DR) k:m(0, 0, 0, 7, 9, .8, DR) for q = -1, 1, 2 do k:m(q * 4.6, 0, .6, 1, 6, 1.1, DR) end k:m(0, 0, .8, 5.6, 5, 1.1, PAL.czer) k:m(0, 0, 1.8, 5.2, 4.7, 2.4, DR) k:m(-1.4, 0, 4, 2.2, 4.2, .9, DR) k:m(1.4, 0, 4, 2.2, 4.2, .9, DR) k:m(0, -2.6, .9, 1.2, .4, 1.1, PAL.zloto)
	for q = -1, 1, 2 do
		local r = b:at(q * .34, 0, .66, 0, 1, 0, 0) r:m(q * 1, 0, 0, 2.8, 2.6, 2.4, c)
		local d = r:at(q * .2, 0, .1, 0, 1, q > 0 and p or l, q * -6)
		d:m(0, 0, -4.4, 2.3, 2.3, 5.4, c) d:m(0, 0, -5, 1.6, 1.6, .8, cj)
		if an == "strzal" or an == "chlodzi" and q > 0 then d:m(0, -.6, -7.4, 1, 1.9, 1.7, DRC) d:m(0, -.2, -9.6, 1, 1, 3.6, PAL.stalj) d:m(0, -.2, -8, 1.5, 1.5, 1.4, PAL.stal) if an == "strzal" and f == 0 then d:m(0, -.2, -12.4, 3.2, 3.2, 2, PAL.zloto) d:m(0, -.2, -13.6, 1.8, 1.8, 2.4, PAL.blyskj) end end
	end
	return R.duszek(m, { prog = .45 })
end
-- struś pędziwiatr: czub, długi ogon, szalik; stoi 4, idzie 8, rwie 2 (grzebie łapą), pedzi 4 (nogi jak koło), dyszy 2
function M.strus(rot, an, f)
	local m = R.model(rot, 1.5)
	local c, cc, cj = PAL.p3str, PAL.p3strc, PAL.p3strj
	local s, bob, prz, og, gl, cz = 0, 0, 0, 18, 0, 20
	if an == "stoi" then bob = ({ 0, .3, .6, .3 })[f + 1] gl = ({ 0, 0, 14, -14 })[f + 1] elseif an == "idzie" then s = sin(f / 8 * 2 * pi) bob = abs(cos(f / 8 * 2 * pi)) prz = 8 elseif an == "rwie" then prz, og, bob, cz = 22, -18, -1.4, -20 elseif an == "pedzi" then prz, og, bob, cz, gl = 34, 0, f % 2 * .4 - 1, -60, -26 else prz, bob, og, gl = 14, -1 + f * .5, 40, 20 end
	if an == "pedzi" then
		-- rozmyte nogi: koło z łap
		for q = -1, 1, 2 do local k = m:at(q * .16, 0, .32, 0, 1, f * 22) for i = 0, 3 do local w = k:at(0, 0, 0, 0, 1, i * 90) w:m(0, 0, .4, .7, .8, 2.4, PAL.zlotoc) w:m(0, -.8, 2.6, 1, 2.2, .7, PAL.zloto) end end
		for i = 0, 2 do m:m((i - 1) * 2.4, 4 + i % 2 * 2, .1, 1.6, 2.4, 1 + i % 2 * .6, PAL.p3pyl) end
	else for q = -1, 1, 2 do local e = an == "rwie" and q > 0 and (f == 0 and 2.4 or -1.4) or -s * q * 2.6 m:m(q * 1.4, e * .5, 1 + max(0, s * q), .8, .9, 4.6, PAL.zlotoc) m:m(q * 1.4, e - .8, max(0, s * q), 1.6, 3, .8, PAL.zloto) end end
	local b = m:at(0, 0, (5.4 + bob) * .1, 0, 1, prz)
	b:m(0, .4, 0, 5, 7, 4, c) b:m(0, -.6, -.6, 4, 5, 1.2, cj) b:m(0, .8, 3.8, 3.8, 5, 1.2, cc) for q = -1, 1, 2 do local w = b:at(q * .27, 0, .3, 0, 1, 0, q * (an == "dyszy" and 26 or 8)) w:m(0, .6, -2.4, .9, 5.6, 3.4, cc) w:m(q * .2, 2.6, -2.8, .8, 2.6, 1.6, cj) end
	local t = b:at(0, .4, .24, 0, 1, og) for i = -1, 1 do local w = t:at(i * .08, 0, 0, i * -9) w:m(0, 3.6, 0, 1.4, 7.4, .8, i == 0 and cc or c) w:m(0, 7.6, .1, 1.4, 1.4, .8, PAP) end
	local n = b:at(0, -.3, .3, 0, 1, -prz * .7) n:m(0, -.4, -.6, 2.2, 2.2, 5.4, c) n:m(0, -.5, .2, 3, 3, 1.4, PAL.czer) n:m(1.4, 1.4 + (an == "pedzi" and 2 or 0), .2, 1.2, 4, 1, PAL.czerj)
	local h = n:at(0, -.04, .48, an == "stoi" and gl or 0, 1, an == "stoi" and 0 or gl * .5) h:m(0, -.2, 0, 3.2, 3.6, 3, c) h:m(0, -3.2, .8, 1.4, 3.6, 1.2, PAL.zloto) h:m(0, -3, .2, 1.2, 3, .6, PAL.zlotoc) if an == "dyszy" then h:m(0, -3.2, -.8, 1, 2.6, .5, PAL.roz) end
	for q = -1, 1, 2 do h:m(q * 1.1, -1.9, 1.2, 1.3, .6, 1.6, PAP) h:m(q * 1, -2.2, 1.4, .6, .4, .9, INK) end
	for i = 0, 3 do local w = h:at(0, .04 - i * .02 + .06, .28, 0, 1, -cz - i * 16) w:m(0, 0, 0, .8, .8, 3.4 - i * .3, i % 2 == 0 and cc or cj) end
	return R.duszek(m, { prog = .4 })
end
-- gekon: płaski, wyłupiaste oczy, kropki; stoi 4, idzie 4, jezyk 2 (pysk otwarty), sciana 4 i scjezyk 2 (przyklejony do skały), dlawi 2 (język mu się zaplątał)
function M.gekon(rot, an, f)
	local m0 = R.model(rot, 1.6)
	local c, cj, cc = PAL.pturkus, PAL.pturkusj, PAL.ppurpura
	local sc = an == "sciana" or an == "scjezyk"
	local m = sc and m0:at(0, .1, .2, 0, 1, -72) or m0
	local ot = an == "jezyk" or an == "scjezyk" or an == "dlawi"
	local s = an == "idzie" and ({ 0, 1, 0, -1 })[f + 1] or 0
	local bob = (an == "stoi" or an == "sciana") and ({ 0, .2, .4, .2 })[f + 1] or 0
	for q = -1, 1, 2 do for p = -1, 1, 2 do local e = s * q * p local a = m:at(q * .22, p * .26, .12, q * (p < 0 and -20 or 24) + e * 16) a:m(q * 2, 0, 0, 3.4, 1.3, 1.2, c) a:m(q * 4, -.3, -1.1, 1.5, 1.4, 2, c) a:m(q * 4.4, -.8, -1.2, 2.4, 2.6, .6, cj) for i = -1, 1 do a:m(q * 4.6 + i * .9, -2.2, -1.2, .6, .8, .6, PAL.zloto) end end end
	local b = m:at(0, 0, (.8 + bob) * .1)
	b:m(0, .2, 0, 4.4, 7.6, 2.2, c) b:m(0, .2, 2.1, 3, 6.6, .7, c) b:m(0, .2, 2.8, .8, 6, .4, cc) for i = -1, 1 do b:m(1.7, i * 2.2 + .4, 1.9, .9, 1, .6, cc) b:m(-1.6, i * 2.2 - .5, 1.9, .9, 1, .6, cc) end b:m(0, .2, -.3, 3.4, 6.8, .5, cj)
	local t = b:at(0, .38, .06, s * 14 + (an == "stoi" and f * 6 - 9 or 0)) t:m(0, 1.6, 0, 2, 3.6, 1.5, c) t:m(.5, 4, 0, 1.5, 2.4, 1.2, cc) t:m(1.4, 5.4, 0, 1.6, 1.6, 1, c) t:m(2.6, 5.2, 0, 1.2, 1.2, .9, cj)
	local h = b:at(0, -.38, .04, an == "stoi" and ({ 0, 16, 0, -16 })[f + 1] or 0, 1, ot and -8 or 0)
	h:m(0, -1.8, .4, 5, 3.8, 1.8, c) h:m(0, -1.8, 2.2, 3.8, 3, .5, c)
	local d = h:at(0, 0, .04, 0, 1, ot and 30 or 0) d:m(0, -1.9, -.8, 4.6, 3.6, .9, cj) if ot then d:m(0, -1.8, .1, 3.8, 3.2, .3, PAL.czerc) d:m(0, -2.8, .3, 1.6, 3, .7, PAL.roz) if an == "dlawi" then d:m(1, -4.6, .3 - f * .4, 3.4, 1.4, .8, PAL.roz) d:m(2.6, -3.6, .1 + f * .3, 1.4, 2.6, .8, PAL.roz) end end
	for q = -1, 1, 2 do h:m(q * 2, -1.2, 1.8, 2, 2, 1.9, cj) h:m(q * 2.2, -2.2, 2.1, 1.3, .5, 1.3, PAL.zloto) h:m(q * 2.2, -2.5, 2.1, .4, .3, 1.3, INK) h:m(q * 3, -1.2, 2.1, .4, 1.1, 1.3, PAL.zloto) end
	return R.duszek(m0, { prog = .4 })
end
-- koza górska: zakręcone rogi, broda, dzwonek; stoi 4, idzie 8, sklad 1, skok 1, tupie 2, beczy 2
function M.koza(rot, an, f)
	local m = R.model(rot, 1.5)
	local c, cc, cj = PAL.p3koz, PAL.p3kozc, PAP
	local bob, tul, gl, nog = 0, 0, 0, {}
	if an == "stoi" then bob = ({ 0, .2, .4, .2 })[f + 1] gl = ({ 0, 0, 10, 10 })[f + 1] elseif an == "idzie" then local fa = f / 8 * 2 * pi bob = abs(sin(fa)) * 1.2 tul = sin(fa) * 5 nog = { sin(fa), -sin(fa), -sin(fa), sin(fa) }
	elseif an == "sklad" then bob, tul, gl = -1.8, 9, 24 elseif an == "skok" then bob, tul, gl, nog = 1, -16, -6, { 1.9, 1.9, -1.9, -1.9 } elseif an == "tupie" then gl, nog, bob = 20, { f == 0 and 1.6 or 0, 0, 0, 0 }, 0 else gl = -30 bob = f * .2 end
	for i = 1, 4 do local q, p, r = i % 2 == 0 and 1 or -1, i < 3 and -1 or 1, nog[i] or 0 local z = max(0, r) * 1.2 m:m(q * 1.8, p * 3 - r * 1, 3 + z * .5, 2, 2.4, 3.4 + min(0, bob), cc) m:m(q * 1.8, p * 3 - r * 2, z + .9, 1.4, 1.5, 3, c) m:m(q * 1.8, p * 3 - r * 2 - .1, z, 1.7, 2, 1.1, INK) end
	local b = m:at(0, 0, (5.6 + bob) * .1, 0, 1, tul)
	b:m(0, 0, 0, 5.4, 9, 4.6, c) b:m(0, 0, 4.4, 3.8, 7.8, 1, c) b:m(0, 0, -1, 4.6, 7.4, 1.4, cc) for i = -2, 2 do b:m(2.75, i * 1.7, -1.4, .4, 1.1, 2.4 + i % 2 * .8, cc) b:m(-2.75, i * 1.7, -1.4, .4, 1.1, 2.4 + i % 2 * .8, cc) end b:at(0, .45, .4, 0, 1, 40):m(0, .8, -.4, 1.6, 2.2, 1.3, cj)
	local n = b:at(0, -.4, .26, 0, 1, gl) n:m(0, -.8, -1, 3.4, 3.2, 5, c) n:m(0, -2.2, -.6, 1.6, .8, 1, PAL.zlotoc) n:m(0, -2.4, -1.7, 1.5, 1.3, 1.4, PAL.zloto)
	local h = n:at(0, -.12, .36) h:m(0, -1.4, 0, 3.6, 4, 3.4, c) h:m(0, -4, .1, 2.6, 2.4, 2.3, cj) h:m(0, -5.2, 1.4, 1.6, .5, .8, PAL.roz) h:m(0, -4, -2.6, 1.4, 1.2, 2.8, cc) if an == "beczy" then h:m(0, -4.4, -.6, 1.6, 1.8, .9, PAL.czerc) end
	for q = -1, 1, 2 do h:m(q * 1.85, -2.4, 1.6, .4, 1.3, 1.1, PAL.zloto) h:m(q * 2, -2.4, 1.8, .4, 1.3, .5, INK) h:m(q * 1.3, -3.45, 2, .9, .3, .9, INK) h:m(q * 2.8, -.6, 1.2, 2.2, 1, 1, cc)
		-- rogi zakręcone do tyłu
		for i, k in { { 1.3, -1, 3.2, 1.6, 1.8 }, { 1.7, .2, 4.6, 1.6, 1.9 }, { 2.2, 1.6, 4.8, 1.5, 1.8 }, { 2.7, 2.8, 3.8, 1.4, 1.5 }, { 3.1, 3, 2.4, 1.2, 1.6 }, { 3.4, 2, 1.6, 1, 1.3 } } do h:m(q * k[1], k[2], k[3], k[4], k[5], 1.7, i % 2 == 0 and PAL.p3rog or DR) end end
	return R.duszek(m, { prog = .45 })
end
-- mały kaktusik: okrągły, zły, z kwiatkiem; stoi 4, idzie 4, skok 1
function M.kaktusik(rot, an, f)
	local m = R.model(rot, 1.35)
	local c, cc, cj = PAL.p3kak, PAL.p3kakc, PAL.p3kakj
	local q_ = an == "skok" and 1.18 or an == "idzie" and ({ 1, 1.1, 1, .9 })[f + 1] or ({ 1, 1.03, 1.06, 1.03 })[f + 1]
	local w = 1 / q_
	for q = -1, 1, 2 do m:m(q * 1.7, -.6 + (an == "idzie" and (f - 1.5) * q * .7 or 0), 0, 1.8, 2.6, 1, DRC) end
	local b = m:at(0, 0, .08, 0, 1, an == "skok" and 16 or 0, an == "idzie" and (f % 2 * 2 - 1) * 7 or 0)
	kr(b, 0, 0, 0, 7.4 * w, 5.4 * q_, c) kr(b, 0, 0, 5.4 * q_, 5.4 * w, 1.1, cj) for i = -1, 1 do b:m(i * 1.7, -3.2 * w, .4, .4, .4, 4.4 * q_, cc) end for i = 0, 5 do b:m(cos(i) * 3.9 * w, sin(i) * 3.9 * w, 1.4 + i % 3 * 1.3, .7, .7, .3, PAP) end
	for q = -1, 1, 2 do b:m(q * 1.4, -3.7 * w, 2.4 * q_, 1.2, .5, 1.6, INK) b:m(q * 1.2, -3.95 * w, 3.1 * q_, .5, .3, .5, PAP) b:at(q * .14, -.38 * w, .42 * q_, 0, 1, 0, q * 22):m(0, 0, 0, 1.8, .4, .6, cc) b:m(q * 4, 0, 2.2 * q_, 1.6, 1.6, 2.4, c) b:m(q * 4.2, 0, 4.4 * q_, 1.1, 1.1, .5, cj) end b:m(0, -3.8 * w, 1.3 * q_, 1.6, .4, .5, INK)
	for i = 0, 3 do b:m(cos(i * 1.57) * 1.2, sin(i * 1.57) * 1.2, 6.3 * q_, 1.4, 1.4, .8, PAL.roz) end b:m(0, 0, 6.6 * q_, 1, 1, .8, PAL.zloto)
	return R.duszek(m, { prog = .4 })
end
-- gniazdo: skrzynia dynamitu, w której mieszkają kaktusiki; f = drży, z = 1 cała, 2 pęknięta
function M.gniazdo(f, z)
	local o = R.model(0, 1.45)
	local d = ({ 0, .5, 0, -.5 })[f % 4 + 1]
	o:m(0, 0, 0, 21, 16, 1.6, DRC) o:m(0, 0, 1.4, 19, 14, 9, PAL.czer) for q = -1, 1, 2 do o:m(q * 8.6, 0, 1, 2.2, 14.8, 10, DR) o:m(0, 0, q > 0 and 8.6 or 1.2, 19.8, 14.8, 1.9, DR) end
	o:m(0, -7.4, 3.6, 11, .5, 4.6, PAL.p3krem) for i, x in { -3.4, 0, 3.4 } do o:m(x, -7.8, 7, i == 2 and .8 or 2.6, .3, .8, INK) o:m(x, -7.8, 4.2, .8, .3, 3.4, INK) if i == 2 then o:m(x + 1.5, -7.8, 4.2, .8, .3, 3.6, INK) o:m(x - 1, -7.8, 4.2, .8, .3, 3.6, INK) o:m(x + .2, -7.8, 5.6, 1.6, .3, 1, INK) end end
	o:m(0, 0, 10, 15, 10.6, .4, INK)
	-- laski dynamitu, spomiędzy nich wystają kaktusiki
	for i = 0, 4 do local x, y = -6 + i * 3, (i % 2) * 5 - 2 o:m(x + d * .4, y, 6, 2.2, 2.2, 8 + i % 3, PAL.czerj) o:m(x + d * .4, y, 12.4 + i % 3, 2.4, 2.4, .9, PAL.p3krem) o:m(x + d * .4, y, 14 + i % 3, .5, .5, 1.6, DRC) if (i + f) % 3 == 0 then o:m(x + d * .4, y, 15.4 + i % 3, 1.4, 1.4, 1.4, PAL.blyskj) end end
	for _, q in { { -3, -3.4, 0 }, { 3.6, -3, 1 }, { 6.4, 2.6, 2 } } do local x, y = q[1], q[2] kr(o, x, y, 9, 4.8, 3 + (f + q[3]) % 2 * 1.2, PAL.p3kak) for s = -1, 1, 2 do o:m(x + s * .9, y - 2.5, 10.2 + (f + q[3]) % 2 * 1.2, .8, .4, 1.1, INK) end o:m(x, y, 12 + (f + q[3]) % 2 * 1.2, 1.6, 1.6, .8, PAL.roz) end
	if z == 2 then o:m(4, -7.9, 1.6, 1, .5, 8, INK) o:m(-6, -7.9, 5, 5, .5, 1, INK) o:at(1.1, -.5, 0, 30):m(0, 0, 0, 7, 2, 1.4, DR) o:at(-1.2, -.4, 0, -24):m(0, 0, 0, 5, 2, 1.4, DRJ) else o:at(-.9, .5, .9, 16, 1, 0, -24):m(0, 0, 0, 10, 14, 1.2, DR) end
	return R.duszek(o, { prog = .5, hatch = true })
end

-- ---------- pociski i rzeczy w locie ----------
function M.dynamit(f) -- laska z iskrzącym lontem; klatki 0..7 = obrót w locie, 8..11 = leży i syczy
	local o = R.model(f < 8 and f * 45 or 30, 1.5)
	local b = f < 8 and o:at(0, 0, .3, 0, 1, f * 45, 30) or o:at(0, 0, .12, 0, 1, 0, 90)
	for q = 0, 2 do local x, y = ({ -1, 1, 0 })[q + 1], ({ 0, 0, 1.4 })[q + 1] b:m(x, y, -3, 1.8, 1.8, 6, PAL.czer) b:m(x, y, -3.3, 1.5, 1.5, 6.6, PAL.czerj) end b:m(0, .5, -.7, 4.2, 3.6, 1.2, PAL.p3krem) b:m(0, .4, 3, .5, .5, 2.4, DRC)
	local e = 1.8 + f % 2 * .9 b:m(0, .4, 5.2, e, e, e, f % 2 == 0 and PAL.zloto or PAL.blyskj) b:m(0, .4, 5.6, e * .5, e * .5, e, PAP)
	return R.duszek(o, { prog = .4 })
end
function M.kamien(f) local o = R.model(f * 45, 1.2) local b = o:at(0, 0, .5, 0, 1, f * 45, f * 20) b:m(0, 0, -2.6, 5.4, 4.6, 5, PAL.p3skala) b:m(.6, .4, 2, 3, 3, 1.2, PAL.p3skalaj) b:m(-2.6, 0, -1, 1, 3, 2.4, PAL.p3fio) return R.duszek(o, { prog = .5 }) end
function M.kula(f) local o = R.model(0, 1.2) o:m(0, 0, 0, 2.4 + f % 2 * .5, 2.4 + f % 2 * .5, 2.4, PAL.zloto) o:m(0, 0, .5, 1.4, 1.4, 1.6, PAL.blyskj) return R.duszek(o, { prog = .4 }) end
-- ściana kurzu za strusiem: kłąb dymu, rośnie i opada; f = 0..5
function M.kurz(f)
	local o = R.model(f * 30, 1.5)
	local h, w = ({ 5, 9, 11, 11, 8, 4 })[f + 1], ({ 7, 10, 11, 11.6, 11, 9 })[f + 1]
	kr(o, 0, 0, 0, w, h * .5, PAL.p3piasj) kr(o, .8, .4, h * .4, w * .8, h * .36, PAL.p3pyl) kr(o, -.8, -.4, h * .7, w * .5, h * .3, PAL.p3krem) o:m(w * .4, w * .2, h * .3, 3, 3, 3, PAL.p3pyl) o:m(-w * .4, -w * .3, h * .2, 3.4, 3, 3, PAL.p3krem)
	return R.duszek(o, { prog = .8 })
end
function M.jezyk(f) local o = R.model(0, 1.5) local r = f == 1 and 4.4 or 2.4 o:m(0, 0, 0, r, r, f == 1 and 2.8 or 1.6, f == 1 and PAL.czerj or PAL.roz) if f == 1 then o:m(-.8, -.6, 2.8, 1.4, 1.4, .4, PAP) end return R.duszek(o, { prog = .4 }) end
-- celownik nad kotkiem w czasie pojedynku: f = 0..2 zaciska się, 3 = DRAW
function M.cel(f)
	local o = R.model(45, 1.5)
	local r, c = ({ 11, 9, 7.4, 6.4 })[f + 1], f == 3 and PAL.czer or PAL.zloto
	for i = 0, 11 do local a = i * pi / 6 o:at(cos(a) * r * .1, sin(a) * r * .1, 0, i * 30):m(0, 0, 0, 1, 3.4, .7, c) end for i = 0, 3 do local a = i * pi / 2 o:at(cos(a) * r * .1, sin(a) * r * .1, .02, i * 90):m(0, 0, 0, 5, 1, .9, INK) end
	return R.duszek(o, { prog = .3, cien = false })
end
-- wielki toczący się głaz (3,4 klocka); f = 0..7
function M.glaz(f, rot)
	local o = R.model(rot, 1)
	local b = o:at(0, 0, 1.75, 0, 1, f * 45)
	for i = -2, 2 do local r = ({ 21, 30, 34, 30, 21 })[i + 3] wal(b, i * 6.4, 0, 0, 6.6, r, ({ PAL.p3fio, PAL.p3skala, PAL.p3krem, PAL.p3skala, PAL.p3fio })[i + 3]) end
	for i = 0, 7 do local w = b:at(0, 0, 0, 0, 1, i * 45 + 14) w:m((i * 7 % 5 - 2) * 5, 0, 13.4 + (i % 2), 6, 5, 3, i % 3 == 0 and PAL.p3fioj or PAL.p3skalaj) end
	b:m(0, -16.6, -4, 9, 2, 3, INK) for q = -1, 1, 2 do b:m(q * 5, -16.6, 3, 4, 2, 5, INK) end -- ktoś domalował minę
	return R.duszek(o, { prog = .5 })
end
-- wagonik bez hamulców: kopie iskry; f = 0..3
function M.wagonik(f, rot)
	local o = R.model(rot, 1)
	local d = f % 2 * .5
	for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 10.6, b * 9, 0, 1.8, 7, 5, INK) o:m(a * 10.6, b * 9, 0, 1.8, 5, 7, INK) o:m(a * 11.6, b * 9, 2.4, .6, 2.4, 2.4, PAL.stalj) if (f + a + b) % 2 == 0 then o:m(a * 11, b * 9 + 5, .4, 2, 4, 1.4, PAL.blyskj) o:m(a * 12, b * 9 + 8, .8, 1.4, 2, 1, PAL.zloto) end end end
	o:m(0, 0, 4 + d, 20, 29, 3, PAL.p3kop) o:m(0, 0, 7 + d, 22, 31, 12, PAL.stal) o:m(0, 0, 18 + d, 24, 33, 2.4, PAL.p3kopj) for q = -1, 1 do o:m(0, q * 11, 7 + d, 22.8, 2, 12, PAL.p3kopj) end o:m(0, 0, 20 + d, 19, 28, 1, INK)
	for i = 0, 6 do local a = i * .9 o:m(cos(a) * (2 + i), sin(a) * (3 + i * 1.2), 20 + d, 9 - i * .6, 9 - i * .5, 8 - i * .8, ({ PAL.zloto, PAL.p3kopj, PAL.zlotoc })[i % 3 + 1]) end
	o:m(0, -16.2, 10 + d, 12, .6, 5, PAL.p3krem) for i = -2, 2 do o:m(i * 2.2, -16.6, 11.4 + d, 1.2, .4, 2.4, PAL.czer) end o:m(0, -17, 20 + d, 5, 3, 5, PAL.latarnia) o:m(0, -18.6, 21 + d, 3.4, .6, 3, PAL.blyskj)
	return R.duszek(o, { prog = .5 })
end
function M.biegacz(f) -- kłąb suchych patyków: rzadki, widać przez niego ziemię
	local o = R.model(f * 40, 1.25) local b = o:at(0, 0, .5, 0, 1, f * 45)
	for i = 0, 11 do local w = b:at(0, 0, 0, i * 47, 1, i * 63, i * 38) w:m(0, 3.4, -2.6, .7, .8, 5.2, i % 3 == 0 and DRJ or i % 3 == 1 and DR or PAL.p3scc) w:m(0, 2.6, i % 2 * 4 - 2.4, .7, 2.6, .7, i % 2 == 0 and DR or DRJ) end b:m(0, 0, -1, 2, 2, 2, DRC)
	return R.duszek(o, { prog = .3 })
end
function M.wiatr(f, rot) local o = R.model(rot or 0, 1) o:m(0, 0, 0, 10 + f * 5, .7, .5, PAP) o:m(6 + f * 2, 3, 3, 8 + f * 3, .6, .4, PAL.p3pyl) return R.duszek(o, { prog = .3, cien = false }) end

-- ---------- skrzynie i przejścia ----------
-- kufer z dyliżansu: czerwona skóra, mosiężne okucia; uk = skrytka górnika, zl = po Mamie Roc (z piórami)
function M.skrzynia(e, uk, zl)
	local o = R.model(0, zl and 1.7 or 1.2)
	local a, b, c = zl and PAL.p3fio or uk and DR or PAL.czerc, uk and PAL.p3kopj or PAL.zlotoc, zl and PAL.p3prad or uk and PAL.p3ruda or PAL.p3krem
	o:m(0, 0, 0, 15, 10, 7, a) for q = -1, 1 do o:m(q * 6.4, 0, 0, 2, 10.8, 7.2, b) end o:m(0, 0, 0, 15.6, 10.6, 1.4, b) for q = -1, 1, 2 do o:m(q * 3.2, -5.2, 1.4, 1.2, .5, 5.6, c) end
	if e > 0 then o:m(0, 0, 6.4, 12.6, 8, .9, PAL.zloto) for i = 0, 3 do o:m(-4 + i * 2.7, (i % 2) * 3 - 1.5, 7, 2, 2, 1, i % 2 == 0 and PAL.blyskj or PAL.zlotoc) end end
	local w = o:at(0, .5, .7, 0, 1, e * -27)
	w:m(0, -5, 0, 15.4, 10.4, 2.2, a) w:m(0, -5, 2.2, 13.4, 8.4, 1.4, a) for q = -1, 1 do w:m(q * 6.4, -5, 0, 2.1, 11, 3.2, b) end for q = -1, 1, 2 do w:m(q * 3.2, -5, .1, 1.2, 10.9, 2.5, c) end
	w:m(0, -10.4, -1.6, 3, .9, 3.4, zl and PAL.p3gromj or PAL.zloto)
	if zl then for q = -1, 1, 2 do local k = w:at(q * .5, -.5, .3, 0, 1, 0, q * 40) k:m(0, 0, 0, 1, .8, 7, PAL.stal) k:m(q * 1.1, 0, 1.4, 1.6, .6, 4.6, PAL.stalj) end end
	return R.duszek(o, { prog = .5 })
end
-- wejście na arenę: z ziemi wyrastają żelazne pióra; e = wysokość 0..6
function M.krata(e, pion)
	local o = R.model(pion and 90 or 0, 1)
	o:m(0, 0, 0, 4.6, 10, .7, PAL.p3skalac) o:m(0, 0, .7, 3, 9, .3, PAL.p3fio)
	if e < 1 then return R.duszek(o, { prog = .5 }) end
	local h = e * 4.6
	for i = -1, 1 do
		local w = o:at(0, i * .32, .07, 0, 1, i * 5) local hh = h + (i == 0 and 3 or 0)
		w:m(0, 0, 0, 1, 1, hh, PAL.stal) w:m(0, -1, hh * .24, .9, 1.7, hh * .62, PAL.stalj) w:m(0, 1, hh * .32, .9, 1.7, hh * .56, PAL.stal) w:m(0, 0, hh, .8, 1.6, 2, PAL.stalj) if e > 4 then w:m(0, 0, hh * .6, 1.2, 3.6, .8, PAL.p3fio) end
	end
	if e > 4 then o:m(1, 0, h * .7, .8, 9, .8, PAL.p3prad) o:m(1, 2, h * .7 + 1, .7, 3, .7, PAL.p3gromj) end
	return R.duszek(o, { prog = .5 })
end
-- zasypany chodnik zabity deskami; u = ile razy oberwał
function M.murek(u, pion)
	local o = R.model(pion and 90 or 0, 1)
	for w = 0, 2 do for i = 0, 3 - w % 2 do if not (u == 1 and w == 2) and not (u > 1 and w > 0 and i ~= 2) then
		o:m((w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5, w * 7.4, 13, 9.8, 7.4, ({ PAL.p3skala, PAL.p3fio, PAL.p3skalac })[(w + i) % 3 + 1]) if (w * 2 + i) % 3 == 0 then o:m((w + i) % 2 - .5, -15 + i * 10 + (w % 2) * 5, w * 7.4 + 7.4, 8, 7, .8, PAL.p3skalaj) end
	end end end
	for q = -1, 1, 2 do if u < (q > 0 and 2 or 1) + 1 then o:at(.78, 0, 1.1, 0, 1, q * 24):m(0, 0, -1.6, 1.2, 34, 3.4, q > 0 and DR or DRJ) end end o:m(8.6, -6, 6, .6, 5, 5, PAL.p3afisz) o:m(9, -6, 7.4, .4, 3, 1, PAL.czer)
	return R.duszek(o, { prog = .5, hatch = true })
end
-- rupiecie: 1 beczułka, 2 wiadro z rudą, 3 skrzynka po fasoli
M.RUP = { 1, 1, 2, 3, 3 }
M.RUPKOL = { { DR, DRJ, PAL.p3kop }, { PAL.stal, PAL.zloto, PAL.p3kopj }, { DRJ, PAL.czer, DR } }
function M.rupiec(typ, f)
	local o = R.model(f * 13 - 20, 1.1)
	if typ == 1 then kr(o, 0, 0, 0, 10, 13, ({ DR, DRJ, PAL.p3skalac })[f]) kr(o, 0, 0, 3, 11, 5.6, ({ DR, DRJ, PAL.p3skalac })[f]) for _, z in { 1.6, 9.4 } do kr(o, 0, 0, z, 11.2, 1.3, PAL.p3kop) end kr(o, 0, 0, 13, 8, .3, DRC) if f == 2 then o:m(0, -5.6, 4.6, 5, .5, 3, PAL.p3krem) for i = -1, 1 do o:m(i * 1.4, -6, 5.4, .8, .4, 1.4, PAL.czer) end end
	elseif typ == 2 then kr(o, 0, 0, 0, 7.6, 2, PAL.stal) kr(o, 0, 0, 2, 9, 5, PAL.stal) kr(o, 0, 0, 7, 10, 1.2, PAL.stalj) for i = 0, 4 do o:m(cos(i * 1.3) * 2.2, sin(i * 1.3) * 2.2, 7.6, 3.4, 3.2, 2 + i % 2, ({ PAL.zloto, PAL.p3kopj, PAL.p3ruda })[(i + f) % 3 + 1]) end o:m(0, 5, 7, 1, 1, 5, PAL.p3kop) o:m(0, -5, 7, 1, 1, 5, PAL.p3kop) o:m(0, 0, 12, 1, 11, 1, PAL.p3kop)
	else o:m(0, 0, 0, 12, 9, 7.4, DRJ) for z = 0, 1 do o:m(0, 0, 1 + z * 3.4, 12.6, 9.6, 1, DR) end o:m(0, 0, 7.4, 10, 7, .2, INK) for i = 0, 2 do kr(o, -3 + i * 3, i % 2 * 2 - 1, 5, 3.4, 5 + (i + f) % 2, PAL.stalj) kr(o, -3 + i * 3, i % 2 * 2 - 1, 6.4, 3.6, 2, f == 2 and PAL.zielj or PAL.czer) end end
	return R.duszek(o, { prog = .5 })
end
-- strzeżona skrzynia: sejf z banku; stan 0 = zamknięty, 1 = trwa walka (świeci), 2..5 = otwiera się
function M.strongbox(stan, f)
	local o = R.model(0, 1.9)
	for q = -1, 1, 2 do o:m(q * 6.4, 0, 0, 4, 12, 1.8, PAL.latarnia) end o:m(0, 0, 1.6, 18, 12.6, 16, PAL.p3kop) o:m(0, 0, 17.6, 16, 10.6, 1.4, PAL.p3kopj) for q = -1, 1, 2 do o:m(q * 8, 0, 1.8, 2.4, 13, 15.6, PAL.zlotoc) end
	o:m(0, -6.4, 3.4, 13.6, .5, 12.4, INK) if stan > 1 then for i = 0, 2 do o:m(0, -6.7, 4 + i * 3.8, 12, .5, 2.4 - i * .3, i == 1 and PAL.p3ruda or PAL.zloto) end end
	local w = o:at(-.68, -.66, .34, max(0, stan - 1) * -27) w:m(6.8, 0, 0, 13.4, 1.6, 12.2, PAL.stal) w:m(6.8, -.9, 1.4, 10.6, .6, 9.4, PAL.stalj)
	local g = w:at(.68, -.14, .61, 0, 1, 0, stan == 1 and f * 22 or 0) for i = 0, 3 do g:at(0, 0, 0, 0, 1, 0, i * 45):m(0, 0, -3.6, .9, .9, 7.2, PAL.zloto) end g:m(0, -.5, -1.3, 2.6, .9, 2.6, stan == 1 and (f % 2 == 0 and PAL.czerj or PAL.blyskj) or PAL.czer)
	return R.duszek(o, { prog = .5 })
end
-- ołtarzyk z ośćmi: indiański głaz z ośćmi i ptakiem gromu; stan 0 = czeka, 1 = płonie, 2 = zgasł
function M.oltarz(stan, f)
	local o = R.model(0, 1.7)
	kr(o, 0, 0, 0, 23, 2, PAL.p3skalac) kr(o, 0, 0, 2, 17, 3, PAL.p3fio) kr(o, 0, 0, 5, 18, 1.2, PAL.p3krem) kr(o, 0, 0, 6.2, 17, 2.4, PAL.p3skala) kr(o, 0, 0, 8.6, 20, 1.8, PAL.p3skalaj)
	o:m(0, -3.4, 10.4, 10, 6, .8, PAL.pturkusj) o:m(0, -3.4, 11.2, 8, 1, 1, PAP) for i = -1, 2 do o:m(i * 1.6 - .4, -3.4, 11.2, .7, 4.4 - abs(i) * .5, .8, PAP) end o:m(-4.4, -3.4, 11.2, 2.4, 2.6, 1.6, PAP) o:m(4.2, -3.4, 11.2, 1, 3.6, 1, PAP)
	for q = -1, 1, 2 do o:m(q * 7.4, -2, 10.4, 3, 3, 1.4, PAL.latarnia) if stan < 2 then local h = stan == 1 and 3.4 + (f + q + 1) % 3 or 1.8 + f % 2 * .5 o:m(q * 7.4, -2, 11.8, 2.2, 2.2, h, stan == 1 and PAL.czerj or PAL.p3prad) o:m(q * 7.4, -2, 11.8, 1.2, 2.5, h * .55, PAL.p3gromj) end end
	-- kamienny kot ze skrzydłami
	local e = stan == 1 and (f % 2 == 0 and PAL.czerj or PAL.blyskj) or stan == 0 and PAL.p3prad or INK
	o:m(0, 4.8, 10.4, 6, 5, 7.6, PAL.p3skalac) o:m(0, 4.4, 18, 7.4, 5.6, 5.2, PAL.p3skalac) for q = -1, 1, 2 do o:m(q * 2.5, 4.6, 23.2, 2.2, 2, 2.8, PAL.p3skalac) o:m(q * 1.8, 1.4, 20.2, 1.7, .5, 1.6, e) for i = 0, 2 do o:m(q * (4 + i * 1.9), 5.4, 14.6 - i * .4, 2, 1.4, 5.4 - i * 1.2, ({ PAL.czer, PAL.p3krem, PAL.pturkus })[i + 1]) end end o:m(0, 2.2, 13, 3.4, .6, 2.6, PAL.p3krem)
	return R.duszek(o, { prog = .5 })
end
-- drogowskaz powrotny z afiszem
function M.powrot()
	local o = R.model(20, 1.3)
	o:m(0, 0, 0, 7, 6, 2, PAL.p3skala) o:m(0, 0, 0, 2.4, 2.4, 25, DRC) o:m(1, -1.6, 15, 15, 1.4, 5, DR) o:m(9, -1.6, 16, 2.6, 1.4, 3, DR) for i = -1, 1 do o:m(i * 3 - .5, -2.5, 16.4, 1.8, .4, 2.2, PAL.p3krem) end
	o:m(0, -1.5, 6, 6, .6, 7.4, PAL.p3afisz) o:m(0, -2, 8, 2.8, .4, 2.6, PAL.p3skalac) for q = -1, 1, 2 do o:m(q * .9, -2, 10.6, .8, .4, .8, PAL.p3skalac) end o:m(0, -2, 6.8, 4, .4, .7, INK) o:m(0, 0, 25, 5, 4, 1.4, PAL.pkosc) for q = -1, 1, 2 do o:m(q * 4, 0, 25.4, 4, 1, 1, PAP) o:m(q * 5.6, 0, 26.2, 1, 1, 2, PAP) end o:m(0, -.6, 26.4, 3, 3, 2, PAL.pkosc)
	return R.duszek(o, { prog = .5 })
end
-- schowki do kliknięcia
M.SCHOWKI = {
	{ n = "LOST SADDLEBAG", dz = "szmata", rys = function(e)
		local o = R.model(-14, 1.2)
		o:m(0, 0, 0, 14, 8, 8, PAL.p3skalac) for q = -1, 1, 2 do o:m(q * 4.4, -4.2, 1, 3, .8, 5, DR) o:m(q * 4.4, -4.8, 3.4, 1.4, .5, 1.4, PAL.zloto) end o:m(0, 3, 8, 9, 2, 1.6, DRC)
		local w = o:at(0, .4, .8, 0, 1, e * -80) w:m(0, -4.2, 0, 14.6, 8.8, 1.4, DR) w:m(0, -8.4, -2.4, 6, .8, 3, DRC) if e == 1 then o:m(0, 0, 8, 11, 5.4, .4, INK) o:m(2, 0, 8.2, 3, 3, 1, PAL.zloto) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "MINER'S LUNCHBOX", dz = "puszka", rys = function(e)
		local o = R.model(18, 1.25)
		o:m(0, 0, 0, 12, 7.4, 6, PAL.pturkus) o:m(0, 0, 1.6, 12.4, 7.8, 1, PAL.pturkusj) o:m(-3, -3.9, 2.6, 3, .4, 2.6, PAL.p3krem)
		local w = o:at(0, .37, .6, 0, 1, e * -85) w:m(0, -3.7, 0, 12.4, 7.8, 2, PAL.pturkus) w:m(0, -3.7, 2, 10, 5.4, 1.2, PAL.pturkus) w:m(0, -3.7, 3.2, 4, 1.2, 1.6, PAL.stalj) if e == 1 then o:m(0, 0, 6, 10, 5.4, .3, INK) o:m(-2, 0, 6.2, 4.4, 1.6, 1, PAP) o:m(2.8, 0, 6.2, 3, 3, 1.4, PAL.zloto) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BANDIT'S BOOT", dz = "szur", rys = function(e)
		local o = R.model(28, 1.3)
		if e == 0 then o:m(0, 2, 0, 5.4, 5.4, 2, DRC) o:m(0, -2, 0, 5, 7.4, 3.4, DR) o:m(0, 1.8, 2, 5, 5, 9, DR) o:m(0, 1.8, 11, 5.8, 5.8, 1.6, PAL.czerc) o:m(0, 5, 1.6, 1.4, 2, 1.4, PAL.zloto) o:m(0, -3, 3.4, 3.4, 3, 1, DR) else local b = o:at(0, 0, .3, 0, 1, 84) b:m(0, -1, 0, 5, 5, 9, DR) b:m(0, -1, 9, 5.8, 5.8, 1.4, PAL.czerc) b:m(0, -4.6, 0, 5, 5, 3.4, DR) o:m(0, -10.6, 0, 6, 4, .5, PAL.zlotoc) o:m(1, -11, .5, 3, 2.4, 1, PAL.zloto) end
		return R.duszek(o, { prog = .5 })
	end },
	{ n = "BEAN CAN PYRAMID", dz = "puszka", rys = function(e)
		local o = R.model(0, 1.2)
		local l = e == 0 and { { -5, 0, 0 }, { 0, 0, 0 }, { 5, 0, 0 }, { -2.5, 0, 6 }, { 2.5, 0, 6 }, { 0, 0, 12 } } or { { -6, 1, 0 }, { -1, 3, 0 }, { 5, -4, 0 }, { 8, 2, 0 } }
		for i, q in l do kr(o, q[1], q[2], q[3], 5, 6, PAL.stalj) kr(o, q[1], q[2], q[3] + 1.4, 5.2, 3.2, i % 2 == 0 and PAL.zielj or PAL.czer) end if e == 1 then o:m(0, -5, 0, 5, 4, .6, PAL.zlotoc) o:m(0, -5, .6, 3, 2.4, .8, PAL.zloto) end
		return R.duszek(o, { prog = .5 })
	end },
}
-- wejście do kopalni: szyb z drabiną i lampą; f = klatka 0..3
function M.dziura(f)
	local o = R.model(0, 1)
	for _, q in { { 0, -15, 36, 5 }, { 0, 15, 36, 5 }, { -15, 0, 5, 26 }, { 15, 0, 5, 26 } } do o:m(q[1], q[2], 0, q[3], q[4], 2.6, DR) o:m(q[1], q[2], 2.6, q[3] - 1.4, q[4] - 1.4, .6, DRJ) end for a = -1, 1, 2 do for b = -1, 1, 2 do o:m(a * 15, b * 15, 0, 6, 6, 4.4, DRC) end end
	o:m(0, 0, .2, 25, 25, .1, PAL.p3kopc) o:m(1, -1, .35, 20, 20, .1, PAL.p3dol) o:m(2, -2, .5, 13 - f % 2, 13 - f % 2, .1, INK) for i = 0, 2 do o:m(-8 + i * 7, 10.6, .4, 4, 3, .3, i == 1 and PAL.p3ruda or PAL.zlotoc) end
	for q = -1, 1, 2 do o:m(q * 4, 11, 0, 1.4, 1.4, 17, DRC) end for i = 0, 3 do o:m(0, 11, 3 + i * 4, 8, 1.2, 1.2, DRJ) end
	o:m(15, 15, 4, 2, 2, 16, DRC) o:m(12.6, 13, 18, 6, 1.6, 1.6, DRC) o:m(10.6, 12.4, 12.6, 4, 4, 4.4, f % 2 == 0 and PAL.swiatlo or PAL.blyskj) o:m(10.6, 12.4, 17, 5, 5, 1.2, PAL.latarnia)
	return R.duszek(o, { prog = .5 })
end
-- wyjście: drabina w smudze dziennego światła
function M.wyjscie(f)
	local o = R.model(0, 1)
	kr(o, 0, 0, 0, 25 + f % 2, .2, PAL.p3piasj) kr(o, 0, 0, .2, 17 - f % 2, .15, PAL.p3gromj) for i = 0, 7 do local a = i * pi / 4 + .3 o:m(cos(a) * 14, sin(a) * 14, 0, 4 + i % 2, 4, 1.6 + i % 3 * .7, i % 2 == 0 and PAL.p3kopj or PAL.p3kop) end
	for q = -1, 1, 2 do o:m(q * 4.4, 2, 0, 1.6, 1.6, 62, DRC) end for i = 0, 9 do o:m(0, 2, 4 + i * 6, 8.8, 1.4, 1.4, DRJ) end
	return R.duszek(o, { prog = .5 })
end
-- znajdźka: burzowe pióro, po którym skacze iskra; f = 0..3
M.ZNAJ = { n = "STORM FEATHER", rys = function(f)
	local o = R.model(24, 1.4)
	o:m(0, 0, 0, 8, 6, 1.2, PAL.p3skala) local b = o:at(0, 0, .1, 0, 1, 0, 16)
	b:m(0, 0, 0, .8, .8, 14, PAL.p3krem) for i = 0, 4 do local w = 3.4 - abs(i - 1.6) * .8 b:m(-w / 2, 0, 3 + i * 2, w, .7, 1.8, i % 2 == 0 and PAL.p3fio or PAL.p3fioj) b:m(w / 2, 0, 3.6 + i * 2, w, .7, 1.8, i % 2 == 0 and PAL.p3fioj or PAL.stalj) end b:m(0, 0, 13.4, 1.6, .7, 2, PAL.p3prad)
	local z = 2 + f * 3.4 b:m(f % 2 * 2 - 1, -.9, z, 1.2, .5, 2.6, PAL.p3gromj) b:m(1 - f % 2 * 2, -.9, z + 2, 1.2, .5, 2.4, PAL.blysk) b:m(0, -.9, z + 1.8, 2.6, .5, .8, PAL.p3gromj)
	return R.duszek(o, { prog = .5 })
end }
-- zguba: BUTTERCUP, koń na patyku (najszybszy na Dzikim Zachodzie); f = klatka
function M.buttercup(f)
	local o = R.model(28, 1.35)
	local b = o:at(0, 0, .1 + (f or 0) % 2 * .04, 0, 1, 0, -20)
	b:m(0, 0, 0, 1.2, 1.2, 13, DRJ) for i = 0, 1 do b:m(0, 0, 3 + i * 5, 1.5, 1.5, 1.2, PAL.czer) end b:m(0, 0, 0, 1.8, 1.8, 1.2, INK)
	local h = b:at(0, 0, 1.2) h:m(0, 0, 0, 3.4, 4, 4, PAL.p3krem) h:m(0, 0, 3, 3.4, 5, 4, PAL.p3krem) h:m(0, -4, 3.2, 3, 4.4, 2.8, PAL.p3krem) h:m(0, -6, 3, 3.2, 1.4, 2.6, PAL.p3sc) for q = -1, 1, 2 do h:m(q * 1.7, -1.4, 5, .4, 1.2, 1.4, INK) h:m(q * 1.2, .6, 7, 1.1, 1, 2, PAL.p3krem) h:m(q * .8, -6.8, 4, .5, .3, .6, INK) h:m(q * 1.8, -4, 4, .3, 5, .7, PAL.czer) end
	for i = 0, 3 do h:m(0, 2.6 + i * .3, 6.4 - i * 2, 2, 2, 2.4, i % 2 == 0 and PAL.zloto or PAL.zlotoc) end h:m(0, -.8, 7, 1.6, 2.4, 1.2, PAL.zloto) h:m(1.9, -2.4, 6, .5, 1.6, 1.6, PAL.roz)
	return R.duszek(o, { prog = .5 })
end
return M
