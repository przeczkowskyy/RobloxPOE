--!native
--!optimize 2
-- Boss słonecznych łąk: HAYWIRE, strach na wróble, który miał straszyć ptaki, a przestraszył farmera. Skacze na jednym palu, kosi pole pokosami, woła wrony i bele siana, rozrzuca grabie, zamienia się miejscami z kukłami i straszy każdego, kto się ruszy.
-- Tu jest jego wygląd, wejście na arenę, ataki i słomiane kukły, które stawia. Las1.luau dokłada to wszystko do krainy.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local Bo = { T = {}, RU = {}, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt, rad = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt, math.rad
local INK, PAP = PAL.tusz, PAL.papier
local g = Random.new()

-- ---------- wygląd (0,1 klocka, przód patrzy na -y) ----------
-- kosa: trzonek wzdłuż z, ostrze u góry skierowane na -y
local function kosa(w, prad)
	w:m(0, 0, -7, 1.1, 1.1, 20, PAL.pien) w:m(0, 0, -3, 1.4, 1.4, 1.2, PAL.skora) w:m(0, 0, 3.4, 1.4, 1.4, 1.2, PAL.skora) w:m(0, -1.4, .6, .9, 2.4, .9, PAL.skrzynia) w:m(0, 0, 11.6, 1.8, 1.8, 1.6, PAL.stal)
	for i, q in { { -2.4, 12, 4, 2.6 }, { -5.8, 11.4, 3.4, 2.4 }, { -8.8, 10.2, 3, 2.2 }, { -11.2, 8.6, 2.4, 2 }, { -13, 6.8, 1.6, 1.8 } } do
		w:m(0, q[1], q[2], .8, q[3] + .4, q[4], PAL.stal) w:m(0, q[1] - .1, q[2] - .7, .6, q[3] + .2, 1, prad and PAL.oslonaj or PAP)
	end
end
-- pozy: pr = pochylenie, tu = obrót tułowia, z = uniesienie, no = przechył pala, pt/pb i lt/lb = ręce (w przód, na bok), kr/kt/ks = kosa w dłoni, gt/gr = głowa
local function poza(an, f)
	local P = { pr = 0, tu = 0, z = 0, no = 0, pt = 24, pb = -58, lt = 8, lb = 72, kr = 0, kt = -6, ks = 20, kd = 0, gt = 0, gr = 0 }
	if an == "stoi" then local q = ({ 0, 1, 0, -1 })[f + 1] P.z = abs(q) * .3 P.lb, P.pb = 72 + q * 5, -58 + q * 4 P.gr, P.no = q * 7, q * 1.5
	elseif an == "idzie" then
		-- skacze na palu: ugięcie, lot, lądowanie
		local fa = f / 8 * 2 * pi local s = max(0, sin(fa)) P.z = s * 7 P.pr, P.no = 10 - s * 16, 6 - s * 12 P.lb, P.pb = 60 + s * 50, -50 - s * 34 P.gt = -8 + s * 14 P.kt = -6 + s * 10
	elseif an == "kosa" then -- cięcie z prawej w lewo: 0-2 zamach, 3-5 cięcie, 6 koniec
		P.tu = ({ 34, 66, 84, 30, -34, -86, -100 })[f + 1] P.pr = ({ 0, -4, -6, 12, 16, 14, 10 })[f + 1] P.pt, P.pb = ({ 60, 66, 68, 78, 84, 80, 72 })[f + 1], -26 P.kd = 5 P.kr, P.kt, P.ks = 0, 84, ({ -70, -82, -88, -90, -90, -90, -90 })[f + 1] P.lt, P.lb = 40, 52 P.gr = -P.tu * .7
	elseif an == "kosb" then -- z powrotem, z lewej w prawo
		P.tu = ({ -60, -92, -108, -50, 14, 70, 84 })[f + 1] P.pr = ({ 6, 0, -4, 12, 16, 14, 8 })[f + 1] P.pt, P.pb = ({ 60, 66, 68, 78, 84, 80, 72 })[f + 1], -14 P.kd = 5 P.kr, P.kt, P.ks = 0, 84, 90 P.lt, P.lb = 40, 60 P.gr = -P.tu * .7
	elseif an == "kosc" then -- z góry: 0-1 unosi, 2-3 trzyma i drży, 4-5 wali, 6-7 ostrze w ziemi
		P.pt = ({ 110, 150, 176, 182, 100, 62, 56, 56 })[f + 1] P.pb = -8 P.kt = ({ -10, -40, -66, -70, 60, 96, 100, 100 })[f + 1] P.ks, P.kd = 34, 3 P.pr = ({ -4, -10, -15, -17, 12, 24, 26, 24 })[f + 1] P.lt, P.lb = P.pt * .96, 8 P.gt = ({ 0, 4, 10, 12, 0, -10, -14, -12 })[f + 1] P.z = f == 2 and 1.6 or f == 3 and 2 or 0
	elseif an == "patrzy" then -- 0-1 zwisa jak zwykły strach na polu, 2-3 zrywa się i patrzy
		if f < 2 then P.lb, P.pb = 90 + f * 3, -90 + f * 3 P.lt, P.pt = 0, 0 P.gt, P.gr = 42, f * 12 - 6 P.pr, P.no = 6, f * 2 - 1 P.kt = 6
		else P.lb, P.pb = 150 - f % 2 * 8, -150 + f % 2 * 8 P.lt, P.pt = 34, 34 P.pr, P.gt, P.z = 12, -40, 2.4 P.gr = f % 2 * 6 - 3 P.kt, P.ks = -20, 90 end
	elseif an == "ciska" then P.lt, P.lb = ({ -50, 168, 62 })[f + 1], ({ 30, 20, 34 })[f + 1] P.pr = ({ -8, -12, 18 })[f + 1] P.tu = ({ -26, -10, 24 })[f + 1] P.z = f == 2 and 1.4 or 0 P.gr = -P.tu * .6
	elseif an == "skok" then P.z, P.no, P.pr = 2, f == 0 and -16 or 10, f == 0 and -10 or 14 P.lb, P.pb = f == 0 and 128 or 104, f == 0 and -128 or -104 P.gt = f == 0 and -10 or 16 P.kt = f == 0 and -20 or 30
	elseif an == "wbity" then P.z, P.no, P.pr = -4.4, f == 0 and 11 or 7, 12 P.lb, P.pb = f == 0 and 46 or 62, -40 P.gr, P.gt = f == 0 and -26 or 26, -4 P.kt = 26
	elseif an == "wola" or an == "ryczy" then local q = ({ 0, 1, 0, -1 })[f + 1] P.lb, P.pb = 146 + q * 12, -146 + q * 12 P.gt = -3 P.gr = q * 10 P.pr = -7 P.z = abs(q) * 1.2 P.kt, P.ks = -4, 90
	elseif an == "rzut" then P.tu = ({ 40, 76, 98, -60 })[f + 1] P.pr = ({ -4, -8, -10, 20 })[f + 1] P.pt, P.pb = 84, -10 P.kt, P.ks = 88, -90 P.lt, P.lb = 60, 40 P.gr = -P.tu * .7
	elseif an == "drga" then -- trzęsie się tak samo jak kukła, z którą zaraz się zamieni
		local q = f == 0 and 1 or -1 P.no, P.z, P.pr = q * 9, .6, 4 P.lb, P.pb = 90 + q * 16, -90 + q * 16 P.lt, P.pt = 6, 6 P.gr, P.gt = q * 22, 20 P.kt, P.ks = q * 8, 90
	elseif an == "oglusz" then P.no, P.pr, P.z = f == 0 and 7 or -5, 12, -1.4 P.lt, P.lb, P.pt, P.pb = 26, 22, 26, -22 P.gt, P.gr = 8, f == 0 and -24 or 24 P.kt = 40
	elseif an == "spi" then P.lb, P.pb = 90, -90 P.lt, P.pt = 0, 0 P.gt, P.gr = 30, f == 1 and 14 or 0 end
	P.gt -= 12
	return P
end
-- an, f = poza; fa = faza (2: rozpruty brzuch, 3: bez kapelusza, w drucie pod prądem); bez = kosa poleciała
function Bo.strach(rot, an, f, fa, bez)
	local o = R.model(rot, 2.7)
	local P = poza(an, f)
	local K, KC, J, JC, S, SJ, KP = PAL.niebc, PAL.mapa, PAL.l1jutowy, PAL.l1jutac, PAL.l1siano, PAL.l1zboze, PAL.skrzynia
	local oko = fa == 3 and PAL.oslonaj or PAL.blyskj
	local n = o:at(0, 0, P.z * .1, 0, 1, P.no)
	n:m(0, 0, 0, 1.2, 1.2, 1.4, PAL.pien) n:m(0, 0, 1, 2.1, 2.1, 11, PAL.pien) n:m(0, 0, 2.6, 2.6, 2.6, .8, PAL.skoraj)
	if an == "wbity" then for i = 0, 5 do local a = i * pi / 3 o:m(cos(a) * 3.2, sin(a) * 3.2, 0, 3, 3, 1.2 + i % 2, i % 2 == 0 and PAL.pien or S) end end
	local b = n:at(0, 0, .92, P.tu, 1, P.pr)
	-- postrzępione poły płaszcza i słoma spod spodu
	b:m(0, 0, -1.6, 4.4, 3.6, 2, S) for i = 0, 3 do for q = -1, 1, 2 do b:m(-2.6 + i * 1.75, q * 2.4, -2 - (i + (q > 0 and 1 or 0)) % 2 * 1.3, 1.6, .8, 3.4, (i + q) % 3 == 0 and KC or K) end end for q = -1, 1, 2 do b:m(q * 3.3, 0, -1.6, .8, 3.6, 3, K) end
	b:m(0, 0, .6, 7, 5.4, 2.4, K) b:m(0, 0, 2.6, 7.3, 5.7, 1, PAL.skoraj) b:m(1.4, -3.1, 1.4, .8, .5, 2, PAL.skoraj)
	b:m(0, 0, 3.4, 7.4, 5.4, 5, K) b:m(0, -2.8, 3.4, 1.6, .3, 5, KC) for i = 0, 1 do b:m(1.3, -3, 4.4 + i * 2, .9, .3, .9, PAL.zlotoc) end
	b:m(-2.2, -2.9, 5.6, 2, .4, 2, PAL.zielc) b:m(3.6, .6, 4, .4, 2.2, 2.2, PAL.czerc) b:m(-1.6, 2.8, 4.4, 2.6, .4, 2.6, J)
	if fa > 1 then b:m(.4, -3, 3.4, 3.6, .8, 2.6, S) for i, q in { { -1, 3.2, 26 }, { .4, 2.8, -8 }, { 1.8, 3.6, -30 }, { .6, 5.2, 10 } } do b:at(q[1] * .1, -.3, q[2] * .1, q[3], 1, 24):m(0, -1.2, 0, .6, 3, .6, SJ) end end
	b:m(0, 0, 8.2, 6, 5, 1, S) for i = 0, 6 do local a = i * pi / 3.5 b:m(cos(a) * 3, sin(a) * 2.6, 7.4 + i % 2 * .5, 1.4, 1.4, 1.2, i % 2 == 0 and SJ or S) end
	b:m(0, -.2, 9, 5.4, 4.8, 1.3, PAL.czerc) local sz = b:at(-.16, .24, .9, 16, 1, an == "stoi" and 20 + f % 2 * 10 or 38) sz:m(0, 1.6, 0, 1.8, 3.8, .7, PAL.czerc) sz:m(-.4, 4.4, -.2, 1.5, 2.4, .6, PAL.czer)
	if fa == 3 then -- zwoje drutu z ogrodzenia, iskrzą
		for i, z in { 1.8, 4.6, 7 } do b:at(0, 0, z * .1, 0, 1, ({ 8, -9, 7 })[i]):m(0, 0, 0, 8.2, 6.2, .5, PAL.stalj) for q = -1, 1 do b:m(q * 2.8, -3.3, z + q * .5, .7, .7, 1.2, (i + q + f) % 2 == 0 and PAL.oslonaj or PAL.oslona) end end
	end
	-- głowa z worka: krzywy uśmiech na szwach, guzik i świecące oko, kocie uszy
	local h = b:at(0, -.06, 1.02, P.gr, 1, P.gt)
	h:m(0, 0, -.4, 5, 4.4, 1, JC) h:m(0, 0, .2, 6.8, 5.8, 5.4, J) h:m(0, 0, 1.4, 7.1, 6, 2.6, J) h:m(.6, -2.95, .4, .5, .4, 5, JC)
	h:m(0, -3.1, 1.2, 5, .4, .8, INK) for i = -2, 2 do h:m(i * 1.1, -3.3, .7 + abs(i) * .3, .5, .3, 1.7, INK) end h:m(-2.5, -3.1, 1.6, .8, .4, 1.2, INK) h:m(2.5, -3.1, 1.6, .8, .4, 1.2, INK)
	h:m(-1.7, -3.1, 2.9, 2, .4, 2, INK) h:m(-1.7, -3.4, 3.3, 1.2, .3, 1.2, fa == 3 and oko or PAL.skoraj) h:m(-1.7, -3.6, 3.7, .4, .2, .4, INK)
	h:m(1.7, -3.1, 2.7, 2.3, .4, 2.5, INK) if an == "spi" and f == 0 or an == "patrzy" and f < 2 then h:m(1.7, -3.4, 3.6, 1.6, .3, .4, JC) else h:m(1.7, -3.4, 3, 1.5, .3, 1.8, oko) h:m(1.7, -3.6, 3.4, .5, .2, 1, INK) end
	if an == "patrzy" and f > 1 then for q = -1, 1, 2 do h:m(q * 1.8, -3.7, 2.4, 3, .5, 3, INK) h:m(q * 1.8, -3.9, 2.7, 2.4, .5, 2.4, fa == 3 and oko or PAL.blyskj) h:m(q * 1.6, -4.2, 3.5, .7, .3, .8, INK) end end
	for q = -1, 1, 2 do h:m(q * 2.5, .6, 5.4, 2.3, 1.7, fa == 3 and 2.2 or 3, J) h:m(q * 2.5, .6, fa == 3 and 7.4 or 8.2, 1.3, 1.5, 1, J) h:m(q * 2.5, -.4, 5.8, 1.2, .3, fa == 3 and 1.6 or 2.4, PAL.roz) end
	if fa < 3 then
		local k = h:at(0, .04, .56, 0, 1, 4, -5)
		k:m(0, 0, 0, 12, 9.4, .8, JC) k:m(0, 0, 0, 9.6, 11.4, .8, JC) k:m(5.4, -2, -.5, 1.6, 2.6, .9, JC) k:m(0, 1, .8, 6, 5.4, 2.6, JC) k:m(0, 1, .8, 6.3, 5.7, 1, PAL.czerc) k:m(.4, 1.4, 3.2, 4.6, 4.2, 1.8, JC) k:m(1.2, 2.2, 4.8, 2.8, 2.6, 1.6, JC) k:m(2.2, 3, 6.2, 1.6, 1.6, 1, JC)
		if fa == 2 then k:m(-2, -1.9, 1.8, 1.8, .6, 1.4, INK) k:m(-2, -2.4, 2.2, .7, 1.6, .6, SJ) end
		k:m(-3.4, -.4, .8, .8, .8, 1.6, SJ) k:m(-3.9, -.4, 2, .8, .8, 1.4, SJ)
	else for i, q in { { -1.6, -1.2, -24 }, { 0, -1.6, 4 }, { 1.6, -1, 26 }, { -.9, 1, -12 }, { 1, 1.2, 14 }, { 0, .2, 0 } } do local w = h:at(q[1] * .1, q[2] * .1, .54, 0, 1, -q[2] * 12, q[3]) w:m(0, 0, 0, 1.2, 1.2, 3 + i % 3, S) w:m(0, 0, 2.6 + i % 3, .7, .7, 1.4, SJ) end end
	-- ręce: rękawy na poprzeczce, dłonie ze słomy
	for q = -1, 1, 2 do
		local t, bo = q > 0 and P.pt or P.lt, q > 0 and P.pb or P.lb
		local r = b:at(q * .36, 0, .76, 0, 1, t, bo)
		r:m(0, 0, -5, 2.9, 3, 5.8, K) r:m(0, 0, -5.8, 3.4, 3.6, 1.6, KC) r:m(0, -1.7, -3.4, 1.4, .3, 1.6, q > 0 and PAL.czerc or J) r:m(0, 0, -7.6, 2.2, 2.4, 2, S)
		for i = -1, 1 do r:m(i * .9, -.3, -9.4 - (i == 0 and .5 or 0), .6, .9, 2.4, SJ) end
		if q > 0 and not bez then
			-- dłoń w układzie tułowia, żeby kosę dało się ustawić osobno
			local T, B_ = rad(t), rad(bo)
			kosa(b:at(.36 - sin(B_) * .82, cos(B_) * sin(T) * .82, .76 - cos(B_) * cos(T) * .82, P.kr, 1, P.kt):at(0, 0, P.kd * .1, P.ks), fa == 3)
		end
	end
	return R.duszek(o, { prog = 1, hatch = true })
end
-- pokonany: koszula wiotczeje i zapada się w kupkę siana, na końcu przewraca się goły pal. f = 0..7, 8 = z kupki mruga jeszcze jedno oko; od f = 2 bez kapelusza (wzięły go wrony)
function Bo.padl(rot, f)
	local o = R.model(rot, 2.7)
	local K, KC, J, JC, S, SJ = PAL.niebc, PAL.mapa, PAL.l1jutowy, PAL.l1jutac, PAL.l1siano, PAL.l1zboze
	local i = min(f, 7) + 1
	local k, pal = ({ .92, .8, .66, .5, .36, .24, .18, .16 })[i], ({ 5, -5, 4, -4, 6, 26, 62, 86 })[i]
	-- goły pal z poprzeczką
	local n = o:at(0, .1, .1, 0, 1, 0, pal)
	n:m(0, 0, 0, 2.1, 2.1, 20, PAL.pien) n:m(0, 0, 2.6, 2.6, 2.6, .8, PAL.skoraj) n:m(0, 0, 15.6, 15, 1.6, 1.6, PAL.skrzynia) n:m(0, -.9, 15, 2.9, .5, 2.8, PAL.skoraj) if f > 4 then n:m(5.4, -.2, 14.6, 2.2, .5, 3.4, PAL.czerc) end
	-- kupka siana rośnie
	local r, h = 5 + i * .7, .8 + i * .24
	for _, q in { { 0, 1.02, .6, 0 }, { 0, .62, 1, 0 }, { h * .8, .8, .5, 1 }, { h * .8, .5, .74, 1 }, { h * 1.6, .56, .3, 0 }, { h * 1.6, .3, .5, 1 }, { h * 2.4, .24, .26, 0 } } do o:m(0, 0, q[1], r * 2 * q[2], r * 2 * q[3], h, q[4] == 1 and SJ or S) end
	for a = 0, 9 do local b = a * .628 + .2 o:at(cos(b) * r * .1, sin(b) * r * .1, .02, a * 47):m(0, 0, 0, 3.4, .7, .8, a % 2 == 0 and SJ or S) end
	-- koszula
	local w, z = 1 + (1 - k) * .55, f < 5 and 6.4 * k + 1.4 or h * 2.1
	local b = o:at(0, f > 4 and -.12 or 0, z * .1, f > 4 and 16 or 0, 1, f > 4 and 14 or 4, f < 5 and pal * .8 or 0)
	b:m(0, 0, 0, 7.2 * w, 5.4 * w, 9 * k, K) b:m(0, 0, 2 * k, 7.5 * w, 5.7 * w, 1, PAL.skoraj) b:m(0, -2.8 * w, 3 * k, 1.6, .3, 5 * k, KC) b:m(-2.2 * w, -2.8 * w, 5 * k, 2, .4, 2.4 * k, PAL.zielc) b:m(0, 0, 9 * k, 5.4, 4.8, 1.2, PAL.czerc)
	for q = -1, 1, 2 do local a = b:at(q * .34 * w, 0, .8 * k, 0, 1, 10, -q * (78 * k + (f > 4 and 62 or 0))) a:m(0, 0, -5.6, 2.9, 3 * k + 1, 5.6, K) a:m(0, 0, -6.4, 3.4, 3.4 * k + 1, 1.4, KC) if f < 4 then for g_ = -1, 1 do a:m(g_ * .9, -.3, -8.2, .6, .9, 2.2, SJ) end end end
	-- głowa z worka: zwisa, spada i ląduje na kupce
	local c = f < 5 and b:at(0, -.1 - f * .05, .92 * k + .1, f * 7, 1, 16 + f * 6, f % 2 * 16 - 8) or o:at(.3, ({ -.74, -.9, -.96 })[f - 4] or -.96, ({ .4, .1, 0 })[f - 4] or 0, 14, 1, -16, 12)
	c:m(0, 0, .2, 6.8, 5.8, f > 4 and 4.6 or 5.4, J) c:m(0, 0, 1.4, 7.1, 6, 2.4, J) c:m(.6, -2.95, .4, .5, .4, 4.4, JC)
	c:m(0, -3.1, 1.2, 4, .4, .8, INK) for a = -1, 1 do c:m(a * 1.3, -3.3, .8, .5, .3, 1.6, INK) end
	for q = -1, 1, 2 do if f == 8 and q > 0 then c:m(1.7, -3.1, 2.4, 2.4, .4, 2.4, INK) c:m(1.7, -3.4, 2.7, 1.6, .3, 1.7, PAL.blyskj) else c:at(q * .17, -.32, .34, 0, 1, 0, 45):m(0, 0, -1.2, .6, .4, 2.4, INK) c:at(q * .17, -.32, .34, 0, 1, 0, -45):m(0, 0, -1.2, .6, .4, 2.4, INK) end c:m(q * 2.5, .6, 4.6, 2.2, 1.7, 2.8, J) c:m(q * 2.5, -.4, 5, 1.1, .3, 2, PAL.roz) end
	if f < 2 then c:m(0, 0, 5.6, 12, 9.4, .8, JC) c:m(0, 0, 5.6, 9.6, 11.4, .8, JC) c:m(0, .6, 6.4, 6, 5.4, 2.6, JC) c:m(0, .6, 6.4, 6.3, 5.7, 1, PAL.czerc) c:m(.4, 1, 8.8, 4.6, 4.2, 1.8, JC) c:m(1.2, 1.8, 10.4, 2.8, 2.6, 1.6, JC) else for a = -1, 1 do c:at(a * .16, 0, .5, 0, 1, 0, a * 22):m(0, 0, 0, 1.1, 1.1, 3, SJ) end end
	-- słoma, która właśnie się sypie
	if f > 0 and f < 6 then for a = 0, 8 do local v = a * 2.4 + f o:at(cos(v) * .5, sin(v) * .42 - .1, .4 + (a * 3 + f * 2) % 7 * .2 * k, a * 50):m(0, 0, 0, 2.6, .6, .6, a % 2 == 0 and SJ or S) end end
	return R.duszek(o, { prog = 1, hatch = true })
end
-- słomiana kukła z kocimi uszami. f: 0-3 stoi, 4-11 podskakuje, 12-13 puchnie, zaraz pęknie
function Bo.kukla(rot, f)
	local o = R.model(rot, 1.35)
	local idzie, puch = f > 3 and f < 12, f > 11
	local fa = idzie and (f - 4) / 8 * 2 * pi or 0
	local z, k = idzie and max(0, sin(fa)) * 4 or f % 2 * .3, puch and (f == 12 and 1.16 or 1.34) or 1
	local S, SJ, T = PAL.l1siano, PAL.l1zboze, puch and PAL.czerj or PAL.czerc
	for q = -1, 1, 2 do o:m(q * 2, 0, z, 2.4, 2.6, 3, SJ) end
	local b = o:at(0, 0, z * .1 + .26, 0, k, idzie and sin(fa) * 10 or 0, puch and (f == 12 and 6 or -6) or 0)
	b:m(0, 0, 0, 6.4, 5, 5.4, S) b:m(0, 0, 1.6, 6.8, 5.4, 1, T) b:m(0, 0, 5, 5, 4, 1, T)
	for i = -1, 1 do b:m(i * 2, -2.6, 0, .6, .4, 5, SJ) end
	for q = -1, 1, 2 do local r = b:at(q * .3, 0, .42, 0, 1, 0, -q * (puch and 130 or idzie and 84 + sin(fa) * 40 or 62)) r:m(0, 0, -5, 2, 2.2, 5, S) r:m(0, 0, -5.6, 2.8, 3, 1.4, SJ) r:m(0, 0, -3.6, 2.4, 2.6, .7, T) end
	local h = b:at(0, -.02, .6, 0, 1, puch and -10 or 0)
	h:m(0, 0, 0, 7.4, 6, 6, S) h:m(0, 0, 1.6, 7.8, 6.3, 2.6, S) for i = -1, 1 do h:m(i * 2.2, -3.1, 4.6, 1, .4, 1.6, SJ) end
	for q = -1, 1, 2 do h:m(q * 2.5, .4, 6, 2.2, 1.8, 2.6, S) h:m(q * 2.5, .4, 8.4, 1.1, 1.4, .9, SJ) h:m(q * 1.9, -3.3, 2.2, puch and 2.6 or 2, .4, puch and 2.6 or 2, INK) h:m(q * 1.9, -3.5, 2.7, .9, .3, .9, puch and PAL.czerj or PAP) end
	h:m(0, -3.3, .9, 2.6, .4, .6, INK) for i = -1, 1 do h:m(i, -3.5, .6, .4, .3, 1.2, INK) end
	return R.duszek(o, { prog = .7 })
end

-- kukła wbita na pal: jego marna podróbka w płaszczu i kapeluszu. f: 0-1 wisi, 2-3 drga i świecą jej oczy, bo zaraz będzie tu prawdziwy
function Bo.atrapa(rot, f)
	local o, dr = R.model(rot, 2), f > 1
	local q = f % 2 * 2 - 1
	local S, SJ, K, J, JC = PAL.l1siano, PAL.l1zboze, PAL.niebc, PAL.l1jutowy, PAL.l1jutac
	for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 2.6, sin(a) * 2.6, 0, 2.6, 2.6, 1 + i % 2 * .6, i % 2 == 0 and PAL.skoraj or S) end
	local n = o:at(0, 0, 0, 0, 1, 0, dr and q * 11 or q * 2)
	n:m(0, 0, 0, 1.6, 1.6, 9, PAL.pien) n:m(0, 0, 11.4, 15, 1.3, 1.3, PAL.skrzynia)
	n:m(0, 0, 6, 6, 4.6, 2, S) for i = -1, 1 do n:m(i * 2, -2, 4.8 - i % 2, 1.6, .8, 2.4, i == 0 and PAL.mapa or K) end n:m(0, 0, 7.6, 6.2, 4.8, 5, K) n:m(0, 0, 8.2, 6.5, 5.1, .9, PAL.skoraj) n:m(1.8, -2.5, 9.8, 1.8, .4, 1.8, PAL.czerc)
	for e = -1, 1, 2 do n:m(e * 4.8, 0, 10.6, 4.4, 2.6, 2.6, K) n:m(e * 7.4, 0, 10.8, 1.6, 2, 2, S) for i = -1, 1 do n:m(e * 8.8, i * .8, 11.2 + (dr and i * q * .5 or 0), 1.8, .5, .6, SJ) end end
	n:m(0, 0, 12.4, 4.6, 4.2, 1, PAL.czerc)
	local h = n:at(0, -.04, 1.32, dr and q * 16 or 0, 1, dr and -4 or 14, dr and -q * 8 or 5)
	h:m(0, 0, 0, 5.8, 5, 4.8, J) h:m(.5, -2.5, .2, .4, .3, 4.2, JC)
	for e = -1, 1, 2 do
		if dr then h:m(e * 1.5, -2.6, 1.9, 1.9, .4, 1.9, INK) h:m(e * 1.5, -2.9, 2.2, 1.3, .3, 1.3, PAL.blyskj) else h:m(e * 1.5, -2.6, 2.2, 1.5, .4, .5, INK) h:m(e * 1.5, -2.6, 1.8, .5, .4, 1.3, INK) end
		h:m(e * 2.1, .4, 4.6, 1.9, 1.5, 2.2, J)
	end
	h:m(0, -2.6, .8, 3, .4, .5, INK) for i = -1, 1 do h:m(i, -2.8, .5, .4, .3, 1.1, INK) end
	local k = h:at(0, .04, .5, 0, 1, 6, -8) k:m(0, 0, 0, 9.6, 7.4, .7, JC) k:m(0, 0, 0, 7.6, 9.2, .7, JC) k:m(0, .8, .7, 4.8, 4.4, 2.2, JC) k:m(0, .8, .7, 5, 4.6, .8, PAL.czerc) k:m(.8, 1.4, 2.8, 3, 2.8, 1.6, JC)
	return R.duszek(o, { prog = .85, hatch = true })
end

-- ---------- obrazki tego, co lata ----------
-- okrągła bela siana, która się toczy: f = strona * 4 + klatka obrotu (strona 0..3 = kierunek 0, 90, 180, 270 stopni)
function Bo.POC.l1bela(f)
	local o = R.model(0, 2.1)
	local st, k = f // 4, f % 4
	local b = o:at(0, 0, 1.36, st * 90 + 90, 1, -k * 22.5)
	for i = 0, 7 do local a = i * pi / 4 local c = b:at(0, 0, 0, 0, 1, i * 45) c:m(0, 0, 3.6, 10.6, 5.4, 2.8, i % 2 == 0 and PAL.l1siano or PAL.l1zboze) c:m(0, 0, 6.2, 1, 5.6, .5, PAL.l1jutac) for q = -1, 1, 2 do c:m(q * 5.3, 0, 4, .5, 1.6, 1.6, PAL.l1jutac) end end
	b:m(0, 0, -4, 10, 8, 8, PAL.l1siano) for q = -1, 1, 2 do b:m(q * 5.2, 0, -1.4, .7, 2.8, 2.8, PAL.l1jutac) end
	return R.duszek(o, { prog = .8, hatch = true })
end
-- wrona: f = obrót (0..15) * 3 + klatka skrzydeł
local function wrona(o, f)
	local s = ({ 32, -6, -34 })[f % 3 + 1]
	local C, CJ = PAL.mrok, PAL.mrokj
	o:m(0, .4, 0, 3.4, 6.4, 3.2, C) o:m(0, -3.4, 1, 3, 3, 3, C) o:m(0, -5.8, 1.6, 1.2, 2.4, 1.1, PAL.zloto) o:m(0, 5, .8, 2.8, 3.4, .9, CJ)
	for q = -1, 1, 2 do o:m(q * 1.3, -4.4, 2.6, .8, .9, 1, PAL.czerj) local w = o:at(q * .15, 0, .26, 0, 1, 0, -q * s) w:m(q * 3, 0, 0, 5.4, 4.6, .9, CJ) w:m(q * 6.6, .6, 0, 3, 3.4, .8, C) w:m(q * 6, 2.6, 0, 1.4, 2, .7, CJ) end
end
function Bo.POC.l1wrona(f)
	local o = R.model(f // 3 * 22.5, 1.5)
	wrona(o, f)
	return R.duszek(o, { prog = .7 })
end
-- dwie wrony odlatują z kapeluszem stracha
function Bo.POC.l1kap(f)
	local o = R.model(45, 2.7)
	local J, k = PAL.l1jutac, o:at(0, 0, 0, 0, 1, 6, f % 3 * 7 - 7)
	k:m(0, 0, 0, 12, 9.4, .8, J) k:m(0, 0, 0, 9.6, 11.4, .8, J) k:m(0, 1, .8, 6, 5.4, 2.6, J) k:m(0, 1, .8, 6.3, 5.7, 1, PAL.czerc) k:m(.4, 1.4, 3.2, 4.6, 4.2, 1.8, J) k:m(1.2, 2.2, 4.8, 2.8, 2.6, 1.6, J)
	for q = -1, 1, 2 do wrona(o:at(q * .66, 0, .4 + (f + (q > 0 and 1 or 0)) % 3 * .06, q * 14, .66), f + (q > 0 and 1 or 0)) o:m(q * 5.6, 0, .8, .4, .4, 2.6, PAL.zloto) end
	return R.duszek(o, { prog = .7 })
end
-- grabie: 0 i 2 = leżą w trawie zębami do góry, 1 = ktoś nadepnął i trzonek wali w nos
local function grabie(o) o:m(0, 0, -.5, 1.1, 15, 1.1, PAL.pien) o:m(0, -7.6, -.6, 8, 1.3, 1.3, PAL.skrzynia) for i = -3, 3 do o:m(i * 1.2, -7.8, .5, .6, .7, 2.4, PAL.stalj) end end
function Bo.POC.l1grabie(f)
	local o = R.model(28, 1.9)
	if f == 1 then grabie(o:at(0, -.6, .3, 0, 1, 74):at(0, .7, 0)) else grabie(o:at(0, 0, .08)) for i = 0, 4 do o:at(sin(i * 2.2) * .5, cos(i * 2.2) * .7, 0, i * 50):m(0, 0, 0, 2.6, .6, .8, i % 2 == 0 and PAL.l1zboze or PAL.l1siano) end end
	return R.duszek(o, { prog = .7 })
end
function Bo.POC.l1grabl(f) local o = R.model(f * 45, 1.9) grabie(o:at(0, 0, .4, 0, 1, f * 45)) return R.duszek(o, { prog = .7 }) end
-- lecąca kosa kręci się w poziomie
function Bo.POC.l1kosa(f)
	local o = R.model(f * 45, 2.7)
	kosa(o:at(0, .3, .3, 0, 1, 90):at(0, 0, 0, 90), true)
	return R.duszek(o, { prog = .7 })
end
-- zaostrzony palik ogrodzenia, który wyskakuje spod ziemi
function Bo.POC.l1palik(f)
	local o = R.model(f * 45 + 20, 1.7)
	for i, q in { { -1.6, 0, 9 }, { 1.4, 1, 12 }, { .4, -1.8, 7 } } do local b = o:at(q[1] * .1, q[2] * .1, 0, i * 40, 1, i * 7 - 12) b:m(0, 0, 0, 1.8, 1.8, q[3], PAL.pien) b:m(0, 0, q[3], 1.1, 1.1, 1.6, PAL.karton) end
	for i = 0, 4 do local a = i * 1.26 o:m(cos(a) * 3, sin(a) * 3, 0, 2, 2, 1.6, i % 2 == 0 and PAL.skoraj or PAL.l1siano) end
	return R.duszek(o, { prog = .7 })
end

-- ---------- liczby ----------
Bo.T = {
	l1strach = { n = "HAYWIRE", hp = 90000, bije = 1.9, exp = 130, zl = { 210, 280 }, r = 1.7, wys = 6, pas = 8.4, prog = 32, hoj = 6, od = 30, odr = .01, panc = 25, zyw = 15, boss = true, kol = { PAL.l1siano, PAL.l1zboze, PAL.niebc, PAL.l1jutowy } },
	l1kukla = { n = "STRAW DOLLY", hp = 34, exp = 5, zl = { 1, 3 }, r = .7, wys = 1.8, pas = 2.5, prog = 5, hoj = 0, od = 22, go = 40, re = .2, kol = { PAL.l1siano, PAL.l1zboze, PAL.czerc } },
}
Bo.STANY = { "l1kosa", "l1kosb", "l1kosc", "l1kosd", "l1wisi", "l1patrzy", "l1grabie", "l1skok", "l1wbity", "l1wola", "l1bele", "l1rzut", "l1czeka", "l1zamien", "l1zciecie", "l1drut", "l1puchnie", "l1atrapa", "l1drga" }
-- pokosy: ile trwa każdy zamach w kolejnych fazach; rytm się łamie, więc nie da się turlać na pamięć
local PRZ = { { .66, .6 }, { .58, .44, .86 }, { .52, .4, .4, .82 } }
local PO = { .26, .32, .36 } -- przerwa po cięciu
local ZAM = { { 2, .75, .54, 3 }, { 3, .62, .47, 3 }, { 4, .5, .41, 4 } } -- zamiana: ile razy, jak długo drga kukła, po ilu sekundach od zamiany tnie, ile kukieł
local function zamach(w) local l = PRZ[w.fazaB or 1] return l[min(w.nrk or 1, #l)] end

-- ---------- ruch ----------
local RU = Bo.RU
function Bo.start(N)
	local G, kot, Be, poc = N.G, N.kot, N.Be, N.poc
	local obrot, gonKota, nowyStan, sila, los, sypnij, przywolaj, dzieci = N.obrot, N.gonKota, N.nowyStan, N.sila, N.los, N.sypnij, N.przywolaj, N.dzieci
	local SLOMA, ZIEMIA = { PAL.l1siano, PAL.l1zboze, PAL.krem }, { PAL.skoraj, PAL.pien, PAL.l1siano }
	local cS, cO = R.u32(R.hx(PAL.l1siano)), R.u32(R.hx(PAL.zloto))
	-- ile klocków wolnego miejsca od punktu w daną stronę
	local function brzeg(x, y, ux, uy, za) local n = 0 while n < za and not G.wysokie(x + ux * (n + .8), y + uy * (n + .8)) do n += .4 end return n end
	local function w2(x, y, a, r) local u, v = G.kier(a) return x + u * r, y + v * r end
	-- najdalszy punkt na wprost do celu, zanim stanie mur albo krata: boss nie może wylądować poza areną
	local function dojdzie(x, y, X, Y)
		local dx, dy = X - x, Y - y
		local d = sqrt(dx * dx + dy * dy)
		if d < .2 then return x, y end
		local n = brzeg(x, y, dx / d, dy / d, d)
		if n < d then n = max(0, n - .8) end
		return G.wolne(x + dx / d * n, y + dy / d * n)
	end
	local function odpocznij(w, fa, ile) nowyStan(w, "stoi") w.bum = nil w.odp = (ile or 0) + ({ .5, .35, .2 })[fa] end

	-- pokos: doskakuje na palu i kosi jak trawę, raz z jednej, raz z drugiej strony; bezpiecznie jest tam, skąd kosa wyszła
	local function ciecie(w, dx, dy, d, fa)
		w.bum = true
		w.rot = G.cel(w, dx, dy)
		local k, q = min(3.4, max(0, d - 3)), w.stan == "l1kosa" and -1 or 1
		w.x0, w.y0 = w.x, w.y w.cx, w.cy = dojdzie(w.x, w.y, w2(w.x, w.y, w.rot, k))
		local a = w.rot + q * 46
		Be.stozek(w.cx, w.cy, a, 66, 6.6, zamach(w), sila(w, 34, 40), w, function(X, Y)
			G.dzwiek("rzmiecz", .9, q < 0 and .7 or .8) G.dzwiek("zryw", .7, .7) G.wstrzas(2.5)
			for i = -3, 3 do local x, y = w2(X, Y, a + i * 20, 5) sypnij(x, y, .6, 3, SLOMA, 6) end
		end)
		G.dzwiek("szmata", .6, .6)
	end
	local SER = { { "l1kosa", "l1kosb", "l1kosc" }, { "l1kosa", "l1kosb", "l1kosa", "l1kosc" }, { "l1kosa", "l1kosb", "l1kosa", "l1kosb", "l1kosc" } }
	local function dalej(w, fa) w.nrk = (w.nrk or 0) + 1 w.bum = nil nowyStan(w, SER[fa][w.nrk] or "l1kosc") if w.stan == "l1kosc" then w.trz = los(.85, 1.5) end end
	-- paliki wyrastają z ziemi wzdłuż pasa
	local function paliki(w, X, Y, a, n, dl, da, db)
		local n_ = brzeg(X, Y, G.kier(a), select(2, G.kier(a)), n)
		if n_ < 2 then return end
		Be.pas(X, Y, a, n_, 1, dl, sila(w, da, db), w, function()
			for r = 2, n_, 2 do local x, y = w2(X, Y, a, r) table.insert(poc, { typ = "l1palik", x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = .55 + r * .02, stoi = true, dmg = 0, kto = w, fr = function() return 0 end }) sypnij(x, y, .5, 2, ZIEMIA, 5) end
			G.dzwiek("rozpad", .5, 1.2) G.wstrzas(3)
		end, { od = 1.4 })
	end
	-- bele toczą się przez całą arenę równymi pasami; jeden pas obok kotka zostaje wolny
	local function bele(w, st)
		local ux, uy = G.kier(st * 90) ux, uy = floor(ux + .5), floor(uy + .5)
		local X, Y = kot.x, kot.y
		local wolny = (g:NextInteger(0, 1) * 2 - 1) * g:NextInteger(1, 2)
		for i = -5, 5 do if i ~= wolny then
			local x, y = X - uy * i * 3.7, Y + ux * i * 3.7
			if not G.wysokie(x, y) then
				local a, b = brzeg(x, y, -ux, -uy, 24), brzeg(x, y, ux, uy, 32)
				local sx, sy = x - ux * a, y - uy * a
				if a + b > 5 then Be.pas(sx, sy, st * 90, a + b, 1.35, 1.15, 0, w, function()
					table.insert(poc, { typ = "l1bela", x = sx, y = sy, z = 0, vx = ux * 14, vy = uy * 14, t = 0, dl = (a + b) / 14, r = 1.45, dmg = sila(w, 36, 42), kto = w, st = st, po = function(x_, y_)
						sypnij(x_, y_, 1.2, 9, SLOMA, 6)
						-- w trzeciej fazie co druga bela odbija się od płotu i wraca wolniej
						if (w.fazaB or 1) < 3 or i % 2 ~= 0 or w.hp <= 0 then return end
						x_ -= ux y_ -= uy
						local n = brzeg(x_, y_, -ux, -uy, 14) if n < 4 then return end
						Be.pas(x_, y_, st * 90 + 180, n, 1.35, .8, 0, w, function() table.insert(poc, { typ = "l1bela", x = x_, y = y_, z = 0, vx = -ux * 10, vy = -uy * 10, t = 0, dl = n / 10, r = 1.4, dmg = sila(w, 28, 34), kto = w, po = function(a_, b_) sypnij(a_, b_, 1.4, 12, SLOMA, 6) end }) G.dzwiek("przewrot", .3, .75) end)
					end })
					G.dzwiek("przewrot", .35, .6)
				end) end
			end
		end end
	end

	-- kukły wstają z ziemi dookoła kotka
	local function kukly(w, n) for _ = 1, n do local v = przywolaj(w, 1, "l1kukla") if v then v.x, v.y = dojdzie(kot.x, kot.y, w2(kot.x, kot.y, los(0, 360), los(6, 9))) sypnij(v.x, v.y, 1, 10, SLOMA, 6) end end end

	local ATAK = {}
	-- wybiera następny atak: nigdy dwa razy to samo, z bliska inne niż z daleka
	local function wybierz(w, d, fa)
		if w.nast then local n = w.nast w.nast = nil return n end
		local l = {}
		local function daj(n, ile) if w.ost ~= n then for _ = 1, ile do table.insert(l, n) end end end
		if d < 7.5 then daj("l1kosa", 8) daj("l1skok", 2) else daj("l1skok", 4) daj("l1rzut", 4) end
		if (w.cPat or 0) <= 0 then daj("l1wisi", 3) end
		if (w.cGr or 0) <= 0 then daj("l1grabie", 3) end
		daj("l1wola", 1)
		if d >= 7.5 then daj("l1wola", 1) end
		if fa > 1 then daj("l1bele", 2) end
		daj("l1zamien", fa > 1 and 3 or 2)
		if fa > 2 and (w.drut or 0) <= 0 then daj("l1drut", 4) end
		return l[g:NextInteger(1, #l)]
	end
	function ATAK.l1kosa(w, dt, dx, dy, d, fa)
		if not w.bum then ciecie(w, dx, dy, d, fa) end
		local e = min(1, w.t / (zamach(w) * .7))
		w.x, w.y = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e
		if w.t > zamach(w) + PO[fa] then dalej(w, fa) end
	end
	ATAK.l1kosb = ATAK.l1kosa
	-- opóźniony cios z góry: trzyma kosę nad głową raz krócej, raz dłużej
	function ATAK.l1kosc(w, dt, dx, dy, d, fa)
		if not w.bum then
			obrot(w, G.cel(w, dx, dy), 240 * dt)
			if d > 4.5 then gonKota(w, dx, dy, 3.4, dt) end
			if w.t > (w.trz or 1) - .5 then
				w.bum = true w.rot = G.cel(w, dx, dy) G.dzwiek("wezel", .8, .6)
				Be.pas(w.x, w.y, w.rot, 9, 1.5, .5, sila(w, 42, 50), w, function(X, Y)
					G.dzwiek("wielkie", 1, .9) G.wstrzas(7)
					for r = 2, 9 do local x, y = w2(X, Y, w.rot, r) sypnij(x, y, .8, 3, ZIEMIA, 7) end
					-- od drugiej fazy uderzenie wypycha paliki dalej, w wachlarz
					if fa > 1 then local x, y = w2(X, Y, w.rot, 6) for i = -1, 1 do paliki(w, x, y, w.rot + i * 32, 11, .6 + abs(i) * .25, 20, 26) end end
				end)
			end
		elseif w.t > (w.trz or 1) then nowyStan(w, "l1kosd") end
	end
	-- ostrze utknęło w ziemi: czas na bicie
	function ATAK.l1kosd(w, dt, dx, dy, d, fa) if w.t > ({ 1.4, 1.25, 1.15 })[fa] then G.dzwiek("rzmetal", .6, .8) odpocznij(w, fa) end end
	-- raz, dwa, trzy, strach patrzy: zwisa jak zwykły strach na wróble (można go bić), a gdy zerwie głowę, wrony lecą na każdego, kto się rusza; cięcie w miejscu to nie ruch
	function ATAK.l1wisi(w, dt, dx, dy, d, fa)
		if not w.bum then w.bum = true if not w.ileS then w.ileS, w.cPat = fa, 22 end w.zw = w.ileS == fa and los(1.1, 1.6) or los(.55, 1.35) G.dzwiek("szmata", .8, .5) end
		if w.t > w.zw - .3 then obrot(w, G.cel(w, dx, dy), 700 * dt) end
		if w.t > w.zw then w.bum = nil nowyStan(w, "l1patrzy") end
	end
	function ATAK.l1patrzy(w, dt, dx, dy, d, fa)
		if not w.bum then
			w.bum, w.wid = true, false w.rot = G.cel(w, dx, dy) G.dzwiek("wezel", 1, .5) G.dzwiek("pisk", .8, .4) G.wstrzas(2)
			Be.stozek(w.x, w.y, w.rot, 62, 19, .95, 0, w, nil, { od = 1.4, kolor = cO })
		end
		if w.t > .3 and w.t < .95 and not w.wid and d < 19.5 and abs((G.kat(dx, dy) - w.rot + 180) % 360 - 180) < 62 and (kot.anim == "zryw" or kot.anim ~= "tnie" and (kot.vx or 0) ^ 2 + (kot.vy or 0) ^ 2 > 9) then
			w.wid = true G.dzwiek("wielkie", .6, 1.2) G.dzwiek("chaos", .5, 1.2)
			for i = -1, 1 do
				local a = w.rot + i * 58 local x, y = w2(kot.x, kot.y, a, 7.5) local u, v = G.kier(a + 180)
				table.insert(poc, { typ = "l1wrona", x = x, y = y, z = 2, vx = u * 10, vy = v * 10, t = -.1 * (i + 1), dl = 1.5, r = 1, goni = 50, przez = true, dmg = sila(w, 24, 29), kto = w }) sypnij(x, y, .5, 5, { PAL.mrok, PAL.mrokj }, 5)
			end
		end
		if w.t > 1.05 then
			w.ileS -= 1 w.bum = nil
			if w.ileS <= 0 then w.ileS = nil odpocznij(w, fa, .4) else nowyStan(w, "l1wisi") end
		end
	end
	-- rozrzuca po polu grabie; kto nadepnie, dostaje trzonkiem w nos
	function ATAK.l1grabie(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 260 * dt)
		if w.t > .42 and not w.bum then
			w.bum = true w.cGr = 16 w.gr = w.gr or {} G.dzwiek("rzut", 1, .7) G.dzwiek("drewno", .7, 1.2)
			local n, a0 = 2 + fa, los(0, 360)
			for i = 1, n do
				local X, Y = dojdzie(kot.x, kot.y, w2(kot.x, kot.y, a0 + i * 360 / n, los(2.6, 6)))
				table.insert(poc, { typ = "l1grabl", x = w.x, y = w.y, z = 4, X0 = w.x, Y0 = w.y, X = X, Y = Y, t = 0, dl = .7 + i * .06, po = function(x, y)
					local p, k = { typ = "l1grabie", x = x, y = y, z = 0, vx = 0, vy = 0, t = 0, dl = 11, stoi = true, dmg = 0, kto = w }, Be.kaluza(x, y, 1.5, 11, { dmg = sila(w, 17, 21), ef = "oglusz", kolor = cS, moc = w.mo })
					table.insert(poc, p) table.insert(w.gr, { p, k }) sypnij(x, y, .6, 5, SLOMA, 5) G.dzwiek("pyk", .6, .8)
				end })
				Be.strefa(X, Y, 1.4, .7 + i * .06, 0, w, nil, cS)
			end
		end
		if w.t > .85 then odpocznij(w, fa) end
	end
	-- skok o tyczce: ląduje na zaznaczonym kole i wbija się palem w ziemię
	function ATAK.l1skok(w, dt, dx, dy, d, fa)
		if w.t < .3 then w.rot = G.cel(w, dx, dy) if not w.ileS then w.ileS = 1 G.dzwiek("drewno", .9, .6) end return end
		if not w.bum then
			w.bum = true w.x0, w.y0 = w.x, w.y
			local X, Y = kot.x + G.zx(w, .5), kot.y + G.zy(w, .5)
			w.cx, w.cy = dojdzie(w.x, w.y, X, Y) w.rot = G.cel(w, dx, dy)
			Be.strefa(w.cx, w.cy, 3.3, .87, sila(w, 42, 50), w, function(x, y)
				sypnij(x, y, 2.6, 28, ZIEMIA, 9) G.wstrzas(8) G.dzwiek("wielkie") G.dzwiek("drewno", 1, .5)
				-- z ziemi wyskakuje płot: na krzyż, a w trzeciej fazie jeszcze raz na ukos
				local a = G.kat(kot.x - x, kot.y - y) for i = 0, 3 do paliki(w, x, y, a + i * 90, fa > 1 and 13 or 9, .75, 22, 28) end if fa > 2 then for i = 0, 3 do paliki(w, x, y, a + 45 + i * 90, 13, 1.45, 22, 28) end end
			end)
		end
		local e = min(1, max(0, w.t - .4) / .75)
		w.x, w.y, w.z = w.x0 + (w.cx - w.x0) * e, w.y0 + (w.cy - w.y0) * e, sin(e * pi) * 7
		if e >= 1 then w.z = 0 w.bum, w.ileS = nil, nil nowyStan(w, "l1wbity") end
	end
	function ATAK.l1wbity(w, dt, dx, dy, d, fa)
		if g:NextNumber() < dt * 9 then sypnij(w.x, w.y, 1.4, 1, SLOMA, 4) end
		if w.t > ({ 1.6, 1.6, 1.9 })[fa] then sypnij(w.x, w.y, 1.2, 12, ZIEMIA, 6) G.dzwiek("pyk", .8, .6) odpocznij(w, fa) end
	end
	-- woła wrony: lecą jedna za drugą i skręcają za kotkiem
	function ATAK.l1wola(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		w.ileS = w.ileS or 0
		local ile = 2 + fa
		if w.ileS < ile and w.t > .55 + w.ileS * .34 then
			w.ileS += 1
			local q = w.ileS % 2 * 2 - 1
			local x, y = w2(w.x, w.y, w.rot + q * 80, 2.6) local u, v = G.kier(w.rot + q * 55)
			table.insert(poc, { typ = "l1wrona", x = x, y = y, z = 2, vx = u * 8.4, vy = v * 8.4, t = 0, dl = 3.6, r = 1, goni = 150, przez = true, dmg = sila(w, 18, 23), kto = w })
			G.dzwiek("pisk", .7, .45) sypnij(x, y, .5, 5, { PAL.mrok, PAL.mrokj }, 5)
		end
		if fa > 1 and not w.bum and w.t > .5 then w.bum = true if dzieci(w) < 2 then kukly(w, fa - 1) end end
		if w.t > .55 + ile * .34 + .15 then w.ileS = nil odpocznij(w, fa) end
	end
	function ATAK.l1bele(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		w.ileS = w.ileS or 0
		if w.ileS < fa and w.t > .3 + w.ileS * 1.45 then w.st4 = w.ileS == 0 and g:NextInteger(0, 3) or ((w.st4 or 0) + 1) % 4 w.ileS += 1 bele(w, w.st4) G.dzwiek("grzeb", .9, .6) G.wstrzas(2) end
		if w.t > .3 + fa * 1.45 + .1 then w.ileS = nil odpocznij(w, fa) end
	end
	-- rzuca kosą jak bumerangiem; dopóki nie wróci, stoi z pustymi rękami
	function ATAK.l1rzut(w, dt, dx, dy, d, fa)
		if w.t < .3 then obrot(w, G.cel(w, dx, dy), 500 * dt)
		elseif not w.bum then w.bum = true w.rot = G.kat(dx + G.zx(w, .5), dy + G.zy(w, .5)) Be.pas(w.x, w.y, w.rot, brzeg(w.x, w.y, G.kier(w.rot), select(2, G.kier(w.rot)), 16), 1.3, .45, 0, w, nil, { od = 1.5 }) end
		if w.t > .75 then
			local u, v = G.kier(w.rot)
			local p = { typ = "l1kosa", x = w.x + u * 2, y = w.y + v * 2, z = .8, vx = u * 15, vy = v * 15, t = 0, dl = 2.5, r = 1.6, wraca = true, goni = fa > 1 and 45 or nil, przez = true, dmg = sila(w, 28, 34), kto = w }
			table.insert(poc, p) w.kosa = p w.bez = true w.bum = nil
			G.dzwiek("rzmiecz", 1, .8) G.dzwiek("rzut", .9, .7) nowyStan(w, "l1czeka")
		end
	end
	function ATAK.l1czeka(w, dt, dx, dy, d, fa)
		obrot(w, G.cel(w, dx, dy), 160 * dt)
		if fa > 2 and not w.bum and w.t > .5 then w.bum = true for q = -1, 1, 2 do local x, y = w2(w.x, w.y, w.rot + q * 80, 2.6) local u, v = G.kier(w.rot + q * 60) table.insert(poc, { typ = "l1wrona", x = x, y = y, z = 2, vx = u * 8.4, vy = v * 8.4, t = 0, dl = 3.4, r = 1, goni = 140, przez = true, dmg = sila(w, 18, 23), kto = w }) end G.dzwiek("pisk", .7, .45) end
		if not w.kosa or w.kosa.t >= w.kosa.dl or w.t > 3 then 
			w.kosa, w.bez = nil, nil G.dzwiek("bron", .9, .8)
			-- w trzeciej fazie łapie i od razu ciska drugi raz
			if fa > 2 and not w.drugi then w.drugi = true w.bum = nil nowyStan(w, "l1rzut") else w.drugi = nil odpocznij(w, fa, .45) end
		end
	end
	-- zamiana: wbija dookoła kotka kukły na palach i zamienia się z nimi miejscami. Kukła, z którą się zamieni, drga i świecą jej oczy, a on tnie od razu tam, gdzie się pojawił
	local function atrapy(w) local l = {} for _, v in G.wrogowie do if v.pan == w and v.hp > 0 and (v.stan == "l1atrapa" or v.stan == "l1drga") then table.insert(l, v) end end return l end
	function ATAK.l1zamien(w, dt, dx, dy, d, fa)
		local q = ZAM[fa]
		if not w.ileS then
			w.ileS, w.wyb, w.ostA, w.odZ = q[1], nil, nil, .65
			G.dzwiek("drewno", 1, .7) G.dzwiek("g_sloma", 1, .7)
			-- kukły, które już chodzą po polu, stają na palach tam, gdzie są
			local n = 0 for _, v in G.wrogowie do if v.typ == "l1kukla" and v.pan == w and v.hp > 0 and v.stan ~= "l1puchnie" then n += 1 nowyStan(v, "l1atrapa") end end
			local a0 = los(0, 360)
			for i = n + 1, q[4] do local v = przywolaj(w, 1, "l1kukla") if v then v.x, v.y = dojdzie(kot.x, kot.y, w2(kot.x, kot.y, a0 + i * 360 / q[4], 6.6)) nowyStan(v, "l1atrapa") v.rot = G.kat(kot.x - v.x, kot.y - v.y) sypnij(v.x, v.y, 1.2, 14, ZIEMIA, 7) end end
		end
		local v = w.wyb
		if not v then
			if w.t < w.odZ then return end
			local l = atrapy(w)
			-- wszystkie kukły rozbite: nie ma się z kim zamienić i kręci mu się w głowie
			if #l == 0 then w.ileS = nil nowyStan(w, "oglusz") w.odd = 2.8 G.dzwiek("wezel", .8, .5) return end
			if #l > 1 then local i = table.find(l, w.ostA) if i then table.remove(l, i) end end
			v = l[g:NextInteger(1, #l)] w.wyb, w.odZ = v, w.t + q[2]
			nowyStan(v, "l1drga") Be.strefa(v.x, v.y, 2.2, q[2], 0, w) G.dzwiek("g_sloma", 1, 1.5) G.dzwiek("drewno", .8, 1.5)
		elseif w.t > w.odZ then
			w.wyb = nil w.ileS -= 1
			if v.hp <= 0 then w.odZ = w.t + .3 if w.ileS <= 0 then w.ileS = nil nowyStan(w, "oglusz") w.odd = 2.2 end return end -- ktoś zdążył ją rozbić
			sypnij(w.x, w.y, 1.2, 14, SLOMA, 7) sypnij(v.x, v.y, 1.4, 20, SLOMA, 8) G.dzwiek("g_pop", 1, .7) G.dzwiek("zryw", .9, .6)
			local x, y = w.x, w.y w.x, w.y = v.x, v.y v.x, v.y = x, y w.ostA = v
			nowyStan(v, "l1atrapa") w.bum = nil nowyStan(w, "l1zciecie")
		end
	end
	function ATAK.l1zciecie(w, dt, dx, dy, d, fa)
		local za = ZAM[fa][3]
		if not w.bum then
			w.bum = true w.rot = G.cel(w, dx, dy)
			local a = w.rot - 24
			Be.stozek(w.x, w.y, a, 66, 7, za, sila(w, 32, 38), w, function(X, Y)
				G.dzwiek("rzmiecz", 1, .75) G.dzwiek("zryw", .7, .7) G.wstrzas(2.5)
				for i = -3, 3 do local x, y = w2(X, Y, a + i * 20, 5.2) sypnij(x, y, .6, 3, SLOMA, 6) end
			end)
		end
		if w.t > za + .3 then
			w.bum = nil
			if w.ileS and w.ileS > 0 then w.odZ = .1 nowyStan(w, "l1zamien") else w.ileS = nil nowyStan(w, "oglusz") w.odd = 1.8 end
		end
	end
	-- elektryczne druty dzielą arenę na trzy części
	function ATAK.l1drut(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .4 then
			w.bum = true w.drut = 13
			local a = g:NextInteger(0, 3) * 45 local u, v = G.kier(a)
			for i = -1, 1, 2 do
				local x, y = w.dx - v * i * 6.5, w.dy + u * i * 6.5
				local n = brzeg(x, y, -u, -v, 30)
				Be.promien({ x = x - u * n, y = y - v * n, a = math.atan2(v, u), da = 0, od = 0, za = 40, uprz = 1.3, dl = 6.5, sz = .4, dmg = sila(w, 14, 18), kto = w, ef = "oglusz" })
			end
			G.dzwiek("grom", .8, 1.3)
		end
		if w.t > 1.2 then odpocznij(w, fa) end
	end
	-- ryk przy zmianie fazy
	function ATAK.ryczy(w, dt, dx, dy, d, fa)
		if not w.bum and w.t > .45 then
			w.bum = true G.dzwiek("wielkie", 1, .6) G.wstrzas(7) sypnij(w.x, w.y, 2.4, 26, SLOMA, 9)
			-- podmuch odpycha, a ze słomy wylatuje stado wron: kręgiem, zanim skręcą za kotkiem
			if w.wol then Be.ciag(w.x, w.y, 9, -11, .5, w) for i = 1, 4 do local a = i * 90 + w.rot + 45 local u, v = G.kier(a) table.insert(poc, { typ = "l1wrona", x = w.x + u * 2, y = w.y + v * 2, z = 2.4, vx = u * 7.6, vy = v * 7.6, t = 0, dl = 3.2, r = 1, goni = 120, przez = true, dmg = sila(w, 18, 23), kto = w }) end end
			kukly(w, fa)
		end
		if w.t > 1.4 then w.wol = nil odpocznij(w, fa) end
	end
	function ATAK.oglusz(w, dt, dx, dy, d, fa) if w.t > (w.odd or 2) then odpocznij(w, fa) end end

	function RU.l1strach(w, dt, dx, dy, d, gon)
		w.t += dt w.drut, w.cPat, w.cGr = max(0, (w.drut or 0) - dt), max(0, (w.cPat or 6) - dt), max(0, (w.cGr or 3) - dt)
		-- grabie, na które ktoś nadepnął, zaraz znikają
		if w.gr then for i = #w.gr, 1, -1 do local q = w.gr[i] if q[1].t >= q[1].dl then table.remove(w.gr, i) elseif q[1].t > .4 and q[1].dl > 10 and kot.zz < .3 and kot.anim ~= "zryw" and (kot.x - q[1].x) ^ 2 + (kot.y - q[1].y) ^ 2 < 1 then G.dzwiek("drewno", 1, 1.3) q[1].dl, q[2].dl = q[1].t + .55, q[2].t + .15 end end end
		local fa = w.hp > w.mhp * .66 and 1 or w.hp > w.mhp * .33 and 2 or 3
		if fa ~= (w.fazaB or 1) and w.z <= 0 then
			w.fazaB = fa w.bum, w.ileS, w.bez, w.kosa, w.drugi = nil, nil, nil, nil, nil w.wol, w.nast = fa, fa == 2 and "l1bele" or "l1drut" nowyStan(w, "ryczy") sypnij(w.x, w.y, 2, 24, w.bt.kol, 9) return
		end
		fa = w.fazaB or 1
		local f = ATAK[w.stan]
		if f then f(w, dt, dx, dy, d, fa) return end
		if not gon then return true end
		w.odp = max(0, (w.odp or .6) - dt)
		obrot(w, G.cel(w, dx, dy), 230 * dt)
		if w.odp <= 0 then local n = wybierz(w, d, fa) w.ost, w.bum, w.ileS, w.nrk = n, nil, nil, 1 nowyStan(w, n) return end
		if d > 3.8 then
			w.stan = "idzie" gonKota(w, dx, dy, 5 + fa * .5, dt)
			local h = floor(w.faza / 8) if h ~= w.hop then w.hop = h G.dzwiek("drewno", .35, .7) sypnij(w.x, w.y, .6, 3, SLOMA, 3) end
		else w.stan = "stoi" end
	end
	-- kukła: doskakuje, puchnie i pęka lepką słomą; zabita w porę nie wybucha
	function RU.l1kukla(w, dt, dx, dy, d, gon)
		w.t += dt
		if w.stan == "l1puchnie" then
			if w.t > .95 then if G.znikl then G.znikl(w) end w.hp = 0 w.umar = true w.t = 0 end
		elseif w.stan == "l1atrapa" or w.stan == "l1drga" then
			-- wbita na pal: stoi, dopóki strach się zamienia, potem się rozsypuje
			local p = w.pan
			w.kx, w.ky = 0, 0
			if not p or p.hp <= 0 or p.stan ~= "l1zamien" and p.stan ~= "l1zciecie" then sypnij(w.x, w.y, 1, 16, SLOMA, 6) G.dzwiek("g_sloma", .5, 1.2) if G.znikl then G.znikl(w) end w.hp = 0 w.umar = true w.t = 0 end
		elseif gon then
			obrot(w, G.cel(w, dx, dy), 420 * dt)
			if d < 2.2 then
				nowyStan(w, "l1puchnie") G.dzwiek("wezel", .6, 1.5)
				Be.strefa(w.x, w.y, 2.8, .85, sila(w, 13, 17), w, function(X, Y) sypnij(X, Y, 2, 20, SLOMA, 8) G.dzwiek("karton", .9, .8) G.wstrzas(2) Be.kaluza(X, Y, 2.6, 4.5, { dmg = 2, ef = "lep", kolor = cS }) end, nil, "lep") return
			end
			w.stan = "idzie" gonKota(w, dx, dy, 5, dt)
		else return true end
	end
end

-- ---------- który obrazek ----------
function Bo.rysuj(w, duszek, czas, r)
	local st, t = w.stan, w.t
	if w.typ == "l1kukla" then
		if st == "l1atrapa" or st == "l1drga" then local f = st == "l1drga" and 2 + floor(t * 18) % 2 or floor(czas * 2 + w.faza) % 2 r -= r % 2 return duszek(`l1atrapa{r}{f}`, Bo.atrapa, r * 22.5, f) end
		local f = st == "idzie" and 4 + floor(w.faza) % 8 or st == "l1puchnie" and 12 + floor(t * (6 + t * 12)) % 2 or floor(czas * 4 + w.faza) % 4
		return duszek(`l1kukla{r}{f}`, Bo.kukla, r * 22.5, f)
	end
	local fa = w.fazaB or 1
	local an, f = "stoi", floor(czas * 4) % 4
	local function ciach(p) return t < p and min(2, floor(t / p * 3)) or min(6, 3 + floor((t - p) / .05)) end
	if st == "idzie" then an, f = "idzie", floor(w.faza) % 8
	elseif st == "scena" then an, f = w.an or "stoi", w.fr or f if an == "pada" then return duszek(`l1strachpada{r}{f}`, Bo.padl, r * 22.5, f) end
	elseif st == "l1kosa" then an, f = "kosa", ciach(zamach(w))
	elseif st == "l1kosb" then an, f = "kosb", ciach(zamach(w))
	elseif st == "l1kosc" then an, f = "kosc", t < .24 and floor(t / .12) or 2 + floor(t * 14) % 2
	elseif st == "l1kosd" then an, f = "kosc", t < .07 and 4 or t < .14 and 5 or 6 + floor(t * 6) % 2
	elseif st == "l1wisi" then an, f = "patrzy", floor(t * 2) % 2
	elseif st == "l1patrzy" then an, f = "patrzy", 2 + floor(t * 9) % 2
	elseif st == "l1grabie" then an, f = "ciska", t < .22 and 0 or t < .42 and 1 or 2
	elseif st == "l1skok" then an, f = "skok", t < .4 and 0 or t < .8 and 0 or 1
	elseif st == "l1wbity" then an, f = "wbity", floor(t * 7) % 2
	elseif st == "ryczy" or st == "l1wola" or st == "l1bele" or st == "l1drut" then an, f = "wola", floor(czas * 8) % 4
	elseif st == "l1rzut" then an, f = "rzut", min(2, floor(t / .25))
	elseif st == "l1czeka" and t < .3 then an, f = "rzut", 3
	elseif st == "l1zamien" then an, f = "drga", floor(t * 18) % 2
	elseif st == "l1zciecie" then an, f = "kosa", ciach(ZAM[fa][3])
	elseif st == "oglusz" then an, f = "oglusz", floor(t * 5) % 2 end
	return duszek(`l1strach{an}{r}{f}{fa}{w.bez and 1 or 0}`, Bo.strach, r * 22.5, an, f, fa, w.bez)
end
-- podpowiedź przy straszeniu: każdy gracz widzi ją u siebie
local pat = nil
function Bo.krok(wrogowie)
	for _, w in wrogowie do if w.typ == "l1strach" then
		local st = w.hp > 0 and (w.stan == "l1wisi" or w.stan == "l1patrzy")
		if st and not pat then pcall(function() require(script.Parent.Kampania).baner("DON'T MOVE!", "when his eyes light up", R.u32(R.hx(PAL.zloto))) end) end
		pat = st
		return
	end end
	pat = nil
end
-- klatki pocisków zależą od lotu, więc każdy gracz liczy je u siebie
function Bo.pocisk(p)
	if p.typ == "l1grabie" then p.fr = function(q) return q.t > .4 and q.dl < 10.9 and 1 or 0 end
	elseif p.typ == "l1wrona" then p.fr = function(q) return floor((math.deg(math.atan2(q.vy or 0, q.vx or 0)) + 90) % 360 / 22.5 + .5) % 16 * 3 + floor(q.t * 11) % 3 end
	elseif p.typ == "l1bela" then p.fr = function(q) local s = abs(q.vx) > abs(q.vy) and (q.vx > 0 and 0 or 2) or (q.vy > 0 and 1 or 3) return s * 4 + floor(q.t * 26) % 4 end end
end

-- ---------- wejście na arenę ----------
-- wisi jak zwykły strach, drga, podnosi głowę, wyrywa kosę i ryczy
Bo.SCENKA = { dl = 3.9, im = 2.2, f = function(w, t, N)
	w.rot, w.stan, w.x, w.y = 45, "scena", w.dx, w.dy
	if t < 1 then w.an, w.fr = "spi", 0 if t > .5 and N.raz("szur") then N.G.dzwiek("szmata", .7, .6) N.pyl(w.x, w.y, 1.4, 5, w.bt.kol, 3, 5) end
	elseif t < 1.35 then w.an, w.fr = "spi", floor(t * 14) % 2 if N.raz("drga") then N.G.dzwiek("drewno", .8, .5) N.G.dzwiek("pisk", .6, .45) N.pyl(w.x, w.y, 1.2, 14, { PAL.mrok, PAL.mrokj }, 8, 6) end
	elseif t < 1.6 then w.an, w.fr = "stoi", 0 if N.raz("oczy") then N.G.dzwiek("wezel", 1, .5) end
	elseif t < 2.1 then w.an, w.fr = "kosc", t < 1.72 and 0 or t < 1.84 and 1 or 2 + floor(t * 14) % 2 if N.raz("kosa") then N.G.dzwiek("rzmiecz", 1, .6) end
	elseif t < 2.8 then w.an, w.fr = "kosc", t < 2.16 and 4 or t < 2.22 and 5 or 6 if N.raz("bum") then N.G.dzwiek("wielkie", 1, .8) N.G.wstrzas(9) N.G.krag(w.x, w.y, 6, .6) N.pyl(w.x, w.y, 2.6, 36, w.bt.kol, 9) end
	else w.an, w.fr = "wola", floor(t * 9) % 4 if N.raz("ryk") then N.G.dzwiek("wielkie", 1, .55) N.G.dzwiek("chaos", .6, .5) N.G.wstrzas(8) N.G.krag(w.x, w.y, 8, .7) N.pyl(w.x, w.y, 2, 24, { PAL.mrok, PAL.mrokj, PAL.l1siano }, 10, 4) end end
end }
-- ---------- pokonany ----------
-- chwieje się i gubi kosę, wysypuje się z niego cała słoma, wrony odlatują z kapeluszem, a z kupki mruga jeszcze jedno oko
Bo.PADA = { dl = 4, tempo = .3, cicho = true, f = function(w, t, N)
	local G, sm = N.G, w.sm
	w.stan, w.rot, w.z, w.x, w.y = "scena", 45, 0, w.sx, w.sy
	local function leci(typ, fr) local p = { wy = true, typ = typ, x = w.x, y = w.y, z = 0, t = 0, dl = 3, stoi = true, fr = fr } table.insert(G.poc(), p) return p end
	if N.raz("kosa") then sm = {} w.sm = sm w.bez = nil G.dzwiek("g_upior", .8, 1.2) end
	if t < .8 then
		w.an, w.fr = "oglusz", floor(t * 7) % 2
		if t > .35 and N.raz("rzut") then w.bez = true sm.k = leci("l1kosa", function() return floor((w.kt_ or 0) * 14) % 8 end) G.dzwiek("rzmiecz", .8, .6) end
	else
		w.an, w.fr = "pada", min(7, floor((t - .8) / .2))
		if t < 2.4 and N.raz(floor(t / .2)) then G.dzwiek("g_sloma", .8, 1.15 - t * .16) N.pyl(w.x, w.y, 1.4, 12, { PAL.l1siano, PAL.l1zboze, PAL.krem }, 5, 3.6 - w.fr * .4) end
		if w.fr >= 6 and N.raz("pal") then G.dzwiek("drewno", 1, .6) G.dzwiek("rozpad", .6, .9) G.wstrzas(5) N.pyl(w.x, w.y, 2.2, 26, { PAL.l1siano, PAL.l1zboze, PAL.skoraj }, 6) end
		if t > 2.95 and t < 3.35 then w.fr = 8 if N.raz("mrug") then G.dzwiek("wezel", .6, 1.5) end end
	end
	w.kt_ = t
	-- kosa wylatuje z ręki i znika w zbożu
	if sm.k then local e = min(1, (t - .35) / .8) sm.k.x, sm.k.y, sm.k.z = w.x - 1 - e * 5, w.y - 1 - e * 7, 3 * (1 - e) + sin(e * pi) * 4 if e >= 1 and N.raz("wbila") then G.dzwiek("rzmetal", .7, .8) N.pyl(sm.k.x, sm.k.y, .8, 10, { PAL.l1siano, PAL.skoraj }, 5) sm.k.dl = 0 end end
	-- wrony nadlatują z dwóch stron, siadają na kapeluszu i próbują go unieść: najpierw za ciężki
	if t > .3 and t < 1.2 then
		if N.raz("wr") then G.dzwiek("g_kruk", 1, 1) for q = -1, 1, 2 do sm[q] = leci("l1wrona", function(p) return (q < 0 and 4 or 12) * 3 + floor((w.kt_ or 0) * 11) % 3 end) end end
		local e = min(1, (t - .3) / .85) for q = -1, 1, 2 do sm[q].x, sm[q].y, sm[q].z = w.x - q * -9 * (1 - e) * .8, w.y - .2 + 2 * (1 - e), 6.2 + 2.4 * (1 - e) ^ 2 end
	elseif t >= 1.2 then
		if N.raz("kap") then if sm[1] then sm[1].dl, sm[-1].dl = 0, 0 end sm.h = leci("l1kap", function() return floor((w.kt_ or 0) * 11) % 3 end) G.dzwiek("g_kruk", 1.1, 1.2) G.dzwiek("g_lopot", .8, 1.2) end
		local e = max(0, t - 1.75) if sm.h then sm.h.x, sm.h.y, sm.h.z = w.x + e * e * 1.6, w.y + e * e * 1.6, 6 - 1.5 * sin(min(1, (t - 1.2) / .55) * pi) + e * 2.6 + sin(t * 9) * .12 if t > 2.6 and N.raz("kra") then G.dzwiek("g_kruk", .7, 1.35) end end
	end
	if t > 3.85 and N.raz("kon") then N.pyl(w.x, w.y, 2, 34, { PAL.l1siano, PAL.l1zboze, PAL.niebc }, 7) G.dzwiek("g_sloma", 1, .8) G.dzwiek("szmata", .8, .8) if sm.h then sm.h.dl = 0 end w.bez = nil end
end }
return Bo
