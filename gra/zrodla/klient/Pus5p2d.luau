--!native
--!optimize 2
-- Wygląd brygadzisty z pustyni 5, poziom 2 (BLOCK BOSS), i wszystkiego, co należy do jego walki. Ruch i ataki są w Pus5p2b.luau.
-- Bawół w żółtym kasku, z którego sterczą rogi, w odblaskowej kamizelce, z doprawianą brodą faraona, gwizdkiem i kielnią jak wiosło.
local PAL = require(script.Parent.Paleta)
local R = require(script.Parent.Rysik)
local D = require(script.Parent.Pus4p1d)
local M = { SK = 2.15, POC = {} }
local sin, cos, abs, pi, max, min, floor, sqrt = math.sin, math.cos, math.abs, math.pi, math.max, math.min, math.floor, math.sqrt
local INK, PAP, KRE, ZLO, ZLC, ZLJ = PAL.tusz, PAL.papier, PAL.krem, PAL.zloto, PAL.zlotoc, PAL.blyskj
local FU, FUC, FUJ, NOS = PAL.p5sciana, PAL.p5gora, PAL.p5piwc, PAL.p5piw
local LIM, ST, STJ = PAL.pgrimb, PAL.stal, PAL.stalj
local IND, INJ, TUR, TUJ = PAL.pindygo, PAL.pindygoj, PAL.pturkus, PAL.pturkusj
local TER, TEC, TEJ, KOSC, CZ, CZJ, PIEN = PAL.pterak, PAL.pterakc, PAL.pterakj, PAL.pkosc, PAL.czer, PAL.czerj, PAL.ppien
local MU, MUC, MUJ, TYN = PAL.p5mur, PAL.p5murc, PAL.p5murj, PAL.p5tynk
local kr, tarcza, kula, odc = D.kr, D.tarcza, D.kula, D.odc
-- kielnia: a = koniec trzonka, b = czubek ostrza; mok = na ostrzu mokra zaprawa
local function kielnia(o, a, b, mok)
	local f, l = odc(o, a, b)
	f:m(0, 0, -6, 2.2, 2.2, 6.6, TER) f:m(0, 0, .2, 2.8, 2.8, 1.2, TEC) f:m(0, 0, -7, 2.8, 2.8, 1.4, ZLC) f:m(0, 0, -9.4, 1.5, 1.5, 3, ST)
	local n = max(3, floor((l - 9) / 1.8)) for i = 0, n do local w = 9.6 * (1 - i / (n + .8)) f:m(0, 0, -10.6 - i * 1.8, w, 1.2, 1.9, i % 2 == 0 and STJ or PAP) end
	if mok then f:m(0, -1, -14, 6, 1.6, 4, KRE) f:m(.6, -1.2, -16.4, 3.4, 1.4, 2.6, TYN) end
end
-- ręka jak konar: bark a, dłoń b; na nadgarstku skórzana opaska
local function reka(o, q, a, b, e)
	local s = { (a[1] + b[1]) / 2 + q * (e or 2.4), (a[2] + b[2]) / 2 + .8, (a[3] + b[3]) / 2 - 1.6 }
	local f, l = odc(o, a, s) f:m(0, 0, -l, 4.8, 5, l + 1.8, FU) f:m(0, 0, -.6, 5.6, 5.8, 2.6, LIM)
	f, l = odc(o, s, b) f:m(0, 0, -l + .4, 4.4, 4.4, l + .6, FU) f:m(0, 0, -l + 1.6, 5, 5, 1.8, TER)
	kula(o, b[1], b[2], b[3], 5.6, FUC, FU)
end
-- kask z rogami; o = środek spodu. Leży potem na ziemi i na głowie pomocnika
function M.kask(o, k)
	k = k or 1 o = o:at(0, 0, 0, 0, k)
	kr(o, 0, 0, 0, 14.6, 1.2, ZLC) o:m(0, -7.4, 0, 9, 3.4, 1.1, ZLC) kr(o, 0, 0, 1, 12.6, 3, ZLO) kr(o, 0, 0, 3.8, 10.6, 1.8, ZLO) kr(o, 0, 0, 5.4, 6.4, 1.2, ZLJ) o:m(0, 0, 1.6, 3, 12.8, 3.4, ZLJ) o:m(0, 0, 4.8, 3, 10, 1.8, ZLJ)
	-- znak firmy: piramida
	for i = 0, 2 do o:m(0, -6.6, 1.6 + i, 4.2 - i * 1.6, .8, 1, IND) end
end
local function rogi(o) for q = -1, 1, 2 do for _, s in { { 6.8, 0, 2.6, 4, 3.6, KOSC }, { 9.6, 0, 2.4, 3.4, 3.2, KOSC }, { 11.6, 0, 3.4, 2.8, 3.4, PAP }, { 12.2, 0, 6, 2.4, 3, KOSC }, { 11.6, 0, 8.4, 2, 2.4, PAP }, { 10.8, 0, 10.4, 1.4, 1.6, INK } } do o:m(q * s[1], s[2], s[3], s[4], s[4] * .9, s[5], s[6]) end end end
-- rozwinięty plan budowy
local function plan(o, x, y, z, w, h) o:m(x, y, z, w, .8, h, IND) o:m(x, y - .3, z + 1, w - 1.6, .6, h - 2, INJ) o:m(x, y - .5, z + .8, w - 2.6, .5, h - 1.6, IND) for i = 0, 3 do o:m(x, y - .8, z + 1.6 + i * 1.5, (w - 5) * (1 - i * .24), .4, .6, PAP) end o:m(x, y - .8, z + 1.2, w - 3.4, .4, .5, TUJ) for q = -1, 1, 2 do o:m(x, y, z + (q > 0 and h or -.6), w + 1, 1.6, 1.2, KRE) end end

-- ---------- pozy ----------
local POZ = {
	-- stoi oparty na kielni i przeżuwa
	stoi = function(f) local s = ({ 0, .3, .5, .3 })[f + 1] return { z = s, rp = { -10.6, -4.4, 8 + s }, rl = { 9.4, -4, 7 + s }, kie = { { -10.6, -4.4, 12 + s }, { -11.4, -5.4, -7 } }, zuj = f } end,
	idzie = function(f) local a = f / 8 * 2 * pi return { z = abs(cos(a)) * 1.2, bok = sin(a) * 6, kr = sin(a), rp = { -9, -3 - sin(a) * 3, 8 }, rl = { 9.6, -3 + sin(a) * 3, 6 }, kie = { { -9, -1, 9 }, { -13, 6, 25 } }, zuj = f % 4 } end,
	-- wali kielnią: 0 zamach, 1 klask, 2 wygładza
	wali = function(f) return f == 0 and { chyl = -12, gl = -6, kr = -.4, rp = { -6, -2, 25 }, rl = { 6, -5, 21 }, kie = { { -4, -2, 25 }, { -13, 4, 42 } }, mok = true, ust = "zab", oko = "zlosc" } or f == 1 and { chyl = 26, gl = -14, kr = .7, z = -1, rp = { -4, -12, 7 }, rl = { 3, -11, 9 }, kie = { { -3, -10, 10 }, { -3, -28, -6 } }, ust = "krzyk", oko = "zlosc" } or { chyl = 20, gl = -8, kr = .7, z = -1, rp = { -8, -12, 6 }, rl = { 5, -8, 4 }, kie = { { -7, -9, 8 }, { -14, -25, -4 } }, oko = "zmruz" } end,
	-- gwiżdże: policzki jak balony
	gwizd = function(f) return { chyl = -6 + f * 3, gl = -8, z = f * .6, rp = { -3, -11, 14.6 }, rl = { 15, -6, 22 + f }, gwi = true, pol = 1, ust = "gwizd", oko = "zamk", pot = f } end,
	-- pokazuje dźwigowemu: w lewo, w prawo, w dół
	steruje = function(f) return f < 2 and { bok = f == 0 and 6 or -6, gl = -10, gb = f == 0 and -8 or 8, rp = f == 0 and { -17, -5, 18 } or { -10, -8, 24 }, rl = f == 0 and { 10, -8, 24 } or { 17, -5, 18 }, oko = "duze", ust = "krzyk" } or { chyl = 14, gl = -6, rp = { -11, -10, 5 - f % 2 }, rl = { 11, -10, 5 - f % 2 }, oko = "zlosc", ust = "zab" } end,
	-- pcha blok z rampy
	pcha = function(f) return f == 0 and { chyl = -8, gl = -4, kr = -.6, rp = { -6, -8, 15 }, rl = { 6, -8, 15 }, oko = "zlosc", ust = "zab" } or { chyl = 28, gl = -20, kr = f == 1 and .8 or .5, rp = { -6, -15, 11 }, rl = { 6, -15, 11 }, oko = f == 1 and "zamk" or "duze", ust = "krzyk", pot = f } end,
	-- bodzie w kasku: 0 cofa się, 1 w ziemię
	bodzie = function(f) return f == 0 and { chyl = -14, gl = 16, kr = .5, rp = { -11, 3, 7 }, rl = { 11, 3, 7 }, para = f + 1, oko = "zlosc", ust = "zab" } or { chyl = 48, gl = 20, z = -2.6, kr = .7, rp = { -11, 2, 5 }, rl = { 11, 2, 5 }, oko = "zamk", ust = "zab" } end,
	-- czyta plan
	plan = function(f) return { gl = f == 0 and 10 or -4, rp = { -7.6, -9.6, 11 }, rl = { 7.6, -9.6, 11 }, plan = true, oko = f == 0 and "zmruz" or "zlosc", ust = f == 0 and nil or "krzyk" } end,
	-- przerwa: kanapka i termos
	lunch = function(f) return { siad = true, gl = f % 2 * 3, z = f % 2 * .3, rp = { -3.4, f < 2 and -11 or -9, f < 2 and 14 or 8 }, rl = { 9, -5, 4 }, kana = f, oko = "zamk", zuj = f, ust = f < 2 and "zab" or nil } end,
	-- dostał własnym klockiem: kask się kręci, gwiazdki latają
	szok = function(f) return { siad = true, bok = f % 2 * 10 - 5, gl = -6, gb = 5 - f % 2 * 10, rp = { -10, -3, 2 }, rl = { 10, -3, 2 }, obr = f, oko = "wir", ust = "jez", pot = f } end,
	ryk = function(f) return { chyl = -10, gl = -14, z = f, rp = { -14, -5, 20 + f }, rl = { 14, -5, 20 + f }, para = f + 1, oko = "czer", ust = "krzyk" } end,
	-- wejście: siedzi na klocku z planem; 0-1 czyta, 2 wygląda znad planu
	siedzi = function(f) return { siad = true, na = true, gl = f < 2 and 10 or -4, rp = { -7.6, -9.6, 10 }, rl = { 7.6, -9.6, 10 }, plan = f < 2, plann = f == 2, oko = f == 2 and "duze" or "zmruz", zuj = f } end,
	hop = function(f) return { chyl = 8, gl = -6, kr = .4, rp = { -14, -2, 19 }, rl = { 14, -2, 19 }, oko = "zlosc", ust = "krzyk" } end,
	-- śmierć: rozgląda się na boki, potem w górę
	rozgl = function(f) return { gl = f == 2 and -20 or 0, tg = f == 0 and -40 or f == 1 and 40 or 0, rp = { -8, -4, f == 2 and 16 or 6 }, rl = { 8, -4, f == 2 and 16 or 6 }, oko = "duze", ust = "o", pot = f } end,
}
-- ---------- brygadzista ----------
local function postac(o, an, f)
	local p = POZ[an](f) local z, kk = p.z or 0, p.kr or 0
	if p.na then M.klocek_(o, 1, 24, 13) o = o:at(0, -.4, 1.3) end
	local dol = p.siad and 4 or 8
	for q = -1, 1, 2 do
		local k = kk * q local un = max(0, k) * 2
		if p.siad then o:m(q * 4.6, -4.6, p.na and -1 or .6, 5.4, 8, 4.6, FU) o:m(q * 4.8, -9.4, p.na and -7 or 0, 5.4, p.na and 5 or 3, p.na and 7 or 6.4, TER) if not p.na then o:m(q * 4.8, -11.2, 0, 5.8, 1, 6.8, TEC) end
		else o:m(q * 4, -k * 4 - 1, un, 5.4, 7.6, 2.8, TER) o:m(q * 4, -k * 4 - 1.2, un, 5.8, 8.2, 1, TEC) o:m(q * 4, -k * 4 - 3.4, un + 1.2, 4.4, 2.8, 1.8, STJ) o:m(q * 4, -k * 2.6, un + 2.6, 4.8, 5.4, 6, FU) end
	end
	local b = o:at(0, 0, (dol + z) * .1, p.tw or 0, 1, p.chyl or 0, p.bok or 0)
	-- spódnica robocza, pas z narzędziami
	b:m(0, 0, -2, 12.6, 9.4, 5, KRE) for i = -2, 2 do b:m(i * 2.4, -4.8, -2, .8, .4, 4.6, KOSC) end b:m(0, -4.9, -3, 4, .8, 6, IND) b:m(0, -5.2, -3, 4.4, .8, .8, ZLO)
	b:m(0, 0, 2.4, 13.4, 10, 1.8, TER) b:m(0, -5, 2.2, 3, 1, 2.2, ZLO) b:m(-5, -5.2, -1.4, 1.4, 1, 4, ST) b:m(-5, -5.2, 2, 3, 1.4, 1.4, STJ) b:m(4.6, -5.2, .2, 2.8, 1.2, 2.6, TEC) for i = 0, 1 do b:m(4 + i * 1.3, -5.3, 2.4, .7, .7, 1.8, i == 0 and ZLJ or CZ) end
	-- wielki brzuch i klata, na nich kamizelka z odblaskami
	b:m(0, 0, 3.8, 12.6, 9.4, 4.6, FU) b:m(0, -.6, 4.2, 9, 9.6, 4, FUJ) b:m(0, 0, 8, 14.6, 9.6, 5.4, FU)
	for q = -1, 1, 2 do b:m(q * 5.2, 0, 3.8, 4.4, 10.2, 9.8, LIM) b:m(q * 5.2, 0, 5.4, 4.7, 10.5, 1.2, STJ) b:m(q * 5.2, 0, 9.4, 4.7, 10.5, 1.2, STJ) b:m(q * 5.2, 0, 12.8, 5, 8.6, 1.4, LIM) end b:m(0, 4.4, 3.8, 12, 1.8, 9.8, LIM) b:m(0, 4.6, 5.4, 12, 1.9, 1.2, STJ) b:m(0, 4.6, 9.4, 12, 1.9, 1.2, STJ)
	-- gwizdek na sznurku
	if not p.gwi then for q = -1, 1, 2 do b:m(q * 1.6, -5, 9.6, .7, .5, 4, CZ) end b:m(0, -5.4, 7.8, 2.6, 1.4, 2, STJ) b:m(1, -5.6, 8.4, 1, 1.4, .8, INK) end
	-- ogon z pędzelkiem
	for i = 0, 5 do b:m(sin(i * .5 + f) * i * .5, 5 + i * .7, 1 - i * 1.4, 1.7, 1.7, 1.9, FUC) end b:m(sin(2.5 + f) * 2.6, 9, -8.4, 3, 2.6, 3, INK)
	if p.kie then kielnia(b, p.kie[1], p.kie[2], p.mok) end
	reka(b, -1, { -7.6, -.4, 11.4 }, p.rp, p.e) reka(b, 1, { 7.6, -.4, 11.4 }, p.rl, p.e)
	if p.plan then plan(b, 0, -11.6, 4, 17, 11) elseif p.plann then plan(b, 0, -11.6, 0, 17, 8) end
	if p.kana then -- kanapka i termos w kształcie sfinksa
		local h_ = p.rp b:m(h_[1] + 2, h_[2] - 2, h_[3] - .6, 6.6, 4.4, 1.2, TYN) b:m(h_[1] + 2, h_[2] - 2, h_[3] + .6, 7, 4.8, .8, PAL.ziel) b:m(h_[1] + 2, h_[2] - 2, h_[3] + 1.4, 6.6, 4.4, .8, CZJ) b:m(h_[1] + 2, h_[2] - 2, h_[3] + 2.2, 6.6, 4.4, 1.4, TYN)
		kr(o, 13, -5, 0, 5.4, 9, TUR) kr(o, 13, -5, 6, 5.8, 1.2, ZLO) kr(o, 13, -5, 9, 4, 2, KRE) for i = 0, 1 do o:m(13 + sin(f * 1.6 + i) * .8, -5, 12 + i * 2.4 + f % 2, 1.4, 1.4, 1.6, PAP) end
	end
	-- ---------- głowa ----------
	local h = b:at(0, -.34, 1.16, p.tg or 0, 1, p.gl or 0, p.gb or 0)
	h:m(0, 0, 0, 11, 9.4, 8, FU) h:m(0, .4, 1, 12, 8, 5.6, FU) h:m(0, 3, -1, 10, 5, 7, FUC)
	-- szeroki pysk z kolczykiem
	local pol = p.pol or 0 local zu = p.zuj and ({ -.6, 0, .6, 0 })[p.zuj % 4 + 1] or 0
	local u = p.ust
	if u == "krzyk" then h:m(0, -5.4, -4, 7, 4, 4.6, PAL.czerc) h:m(0, -6.4, -5.6, 8, 5, 2, NOS) h:m(0, -6, -3.8, 4, 4, .8, CZJ) for q = -1, 1, 2 do h:m(q * 2.2, -8.2, -.4 - .6, 1.4, .7, 1.4, PAP) end
	else h:m(zu, -5, -2.4, 8.4, 5, 2.8, NOS) if u == "zab" then for i = -2, 2 do h:m(i * 1.5, -7.6, -.7, 1.2, .6, 1.3, PAP) end elseif u == "jez" then h:m(1.6, -7.8, -2.8, 2.2, 1, 2.4, CZJ) elseif u == "o" then h:m(0, -7.7, -1.6, 2.4, .7, 2, INK) elseif zu ~= 0 or u == nil then h:m(zu, -7.6, -.4, 5, .5, .6, INK) end end
	h:m(0, -5.4, .2, 9.6, 6, 4.2, NOS) for q = -1, 1, 2 do h:m(q * 2.4, -8.5, 2, 1.8, .6, 1.4, INK) if pol > 0 then kula(h, q * 5.2, -5.4, .6, 5.4, CZJ, PAL.roz) end end
	h:m(0, -8.8, -.4, 4, .7, .8, ZLO) for q = -1, 1, 2 do h:m(q * 1.8, -8.8, -.2, .8, .7, 2.2, ZLO) end
	-- doprawiana broda faraona na sznurku
	if u ~= "krzyk" then for i = 0, 3 do h:m(zu, -6, -4 - i * 1.6, 3 - i * .2, 2.6, 1.7, i % 2 == 0 and IND or ZLO) end else for i = 0, 2 do h:m(0, -7, -7.4 - i * 1.6, 3 - i * .2, 2.6, 1.7, i % 2 == 0 and IND or ZLO) end end
	if u == "gwizd" then h:m(0, -9.4, -1.4, 3, 3, 2.4, STJ) h:m(1.2, -11, -.4, 1.2, 1, 1, INK) h:m(0, -11.4, -.8, 1.6, 1.4, 1.6, STJ) for i = 0, 2 do h:m(-4 + i * 4, -14 - f * 2, -1 + i % 2 * 3, 2.4, .8, .8, PAP) end end
	-- uszy z numerem jak u krowy, ołówek
	for q = -1, 1, 2 do local w = h:at(q * .58, .1, .5, 0, 1, 0, q * 74) w:m(0, 0, 0, 3.4, 1.8, 5, FU) w:m(0, -1, .6, 2, .4, 3.6, PAL.roz) if q < 0 then w:m(0, -1.4, 3, 2.6, .6, 2.6, LIM) w:m(0, -1.8, 3.8, 1.4, .4, .7, INK) end end
	h:at(.6, -.3, .62, 0, 1, 74):m(0, 0, -4, 1, 1, 8, ZLO)
	-- małe oczy pod wielkimi brwiami
	local ok = p.oko or "zwykle"
	for q = -1, 1, 2 do
		if ok == "zamk" then h:m(q * 3, -4.9, 5, 2.8, .5, .8, INK)
		elseif ok == "wir" then for i, c in { PAP, INK, PAP } do tarcza(h, q * 3, -4.8 - i * .3, 5.4, 4.6 - i * 1.1, .6, c) end
		else local wy = ok == "duze" and 3.4 or ok == "zmruz" and 1.2 or 2.4 h:m(q * 3, -4.8, 4.4, 3, .6, wy, ok == "czer" and CZ or PAP) h:m(q * 2.7, -5.1, 4.5, 1.3, .5, wy * .8, ok == "czer" and ZLJ or INK) end
		h:at(q * .3, -.5, ok == "duze" and .86 or .7, 0, 1, 0, (ok == "zlosc" or ok == "czer") and q * 20 or q * -6):m(0, 0, 0, 4, 1, 1.4, FUC)
	end
	if p.para then for q = -1, 1, 2 do for i = 0, 2 do h:m(q * (3 + i * 2.2), -10 - i * 2.4, 2 - i * .6 + (i + p.para) % 2, 2.4 - i * .4, 2.4 - i * .4, 2, i % 2 == 0 and PAP or STJ) end end end
	-- rogi i kask; po ciosie kask kręci się w powietrzu
	rogi(h:at(0, .06, .4))
	if p.obr then M.kask(h:at(0, 0, 1.02 + p.obr % 2 * .08, p.obr * 45, 1, 0, 6), .96) for i = 0, 3 do local a = f * .8 + i * pi / 2 h:m(cos(a) * 11, sin(a) * 9, 13.4 + i % 2, 1.8, 1.8, 1.8, i % 2 == 0 and ZLJ or PAP) end else M.kask(h:at(0, .04, .72, 0, 1, -4), .96) end
	if p.pot then for i = 0, 2 do h:m(({ -8, 8.2, 7 })[i + 1], -3, 6 - (i * 2 + f * 1.6) % 6, 1.2, 1.2, 1.8, PAL.zimnoj) end end
end

-- ---------- klocki ----------
-- k: 1 I, 2 O, 3 L, 4 J, 5 T, 6 S (barwa i znak na wierzchu); w = szerokość, h = wysokość w 0,1 klocka
local KOL = { { TUR, TUJ, PAL.p5ryba }, { ZLO, ZLJ, ZLC }, { IND, INJ, PAL.pnoc }, { TER, TEJ, TEC }, { PAL.ppurpuraj, PAL.fioletj, PAL.ppurpura }, { PAL.ppalma, PAL.zielj, PAL.ppalmac } }
M.KOL = KOL
function M.klocek_(o, k, w, h, biel)
	local a, b, c = KOL[k][1], KOL[k][2], KOL[k][3] if biel then a, b, c = PAP, PAP, KRE end
	o:m(0, 0, 0, w, w, h, c) o:m(0, 0, 1.4, w + .2, w + .2, h - 2.6, a) o:m(0, 0, h - 1, w - 1, w - 1, 1.4, a) o:m(0, 0, h - .2, w - 5, w - 5, 1, b)
	-- ryte znaki na ścianach i na wierzchu
	for _, q in { { 0, -1 }, { 1, 0 } } do local e = w * .5 + .1 local function zn(u, z, sz, wy, kol) o:m(q[1] * e + (q[1] == 0 and u or 0), q[2] * e + (q[2] == 0 and u or 0), z, q[1] == 0 and sz or .6, q[2] == 0 and sz or .6, wy, kol) end
		zn(0, 3, w * .7, 1, b) zn(0, h - 4.4, w * .7, 1, b)
		if k == 1 then for i = -1, 1 do zn(i * w * .22, 6, w * .1, h - 12, b) end elseif k == 2 then zn(0, h * .34, w * .42, h * .34, b) zn(0, h * .44, w * .2, h * .16, c) elseif k == 3 then zn(-w * .16, h * .3, w * .12, h * .4, b) zn(0, h * .3, w * .4, h * .13, b) elseif k == 4 then zn(w * .16, h * .3, w * .12, h * .4, b) zn(0, h * .3, w * .4, h * .13, b) elseif k == 5 then zn(0, h * .3, w * .12, h * .36, b) zn(0, h * .54, w * .44, h * .13, b) else zn(-w * .1, h * .3, w * .3, h * .16, b) zn(w * .1, h * .5, w * .3, h * .16, b) end
	end
	o:m(0, 0, h + .6, w * .36, w * .36, .6, a)
end
-- klocek 3 na 3: rog = zawsze równo z posadzką. f: 0 leży, 1 mruga na biało, 2 popękany
for k = 1, 6 do
	M.POC["p5bl" .. k] = function(f) local o = R.model(0, 1) M.klocek_(o, k, 29.4, 21, f == 1) if f == 2 then for i = 0, 4 do o:m(-8 + i * 4, -14.9, 4 + i * 3, 1.4, .6, 5, INK) o:m(14.9, -8 + i * 4, 16 - i * 3, .6, 1.4, 5, INK) end end return R.duszek(o, { prog = .7 }) end
	M.POC["p5bk" .. k] = M.POC["p5bl" .. k]
end
-- strzałka nad dziurą w rzędzie: 0-3 podskakuje
function M.POC.p5bstrz(f) local o = R.model(45, 2.2) local z = ({ 0, 1.4, 2.4, 1.4 })[f + 1] for i = 0, 3 do o:m(0, 0, 4 + z + i * 1.7, 2 + i * 3, 2.4, 1.8, i % 2 == 0 and ZLO or ZLJ) end o:m(0, 0, 10.8 + z, 4.4, 2.4, 6, ZLO) o:m(0, 0, 16.6 + z, 4.4, 2.4, 1, ZLJ) return R.duszek(o, { prog = .7 }) end
-- mur z kielni: f = 0 mokry, 1 tężeje, 2 twardy, 3 kruszy się; (+4 = drugi wzór cegieł)
function M.POC.p5bmurk(f)
	local w, d = f % 4, f // 4 local o = R.model(45, 1.55)
	if w == 0 then for i, q in { { 0, 0, 9 }, { 3, 2, 6 }, { -3, -2, 6.4 }, { 2, -3, 5 } } do kr(o, q[1], q[2], 0, q[3] + 2, 3 + (i + d) % 3, i % 2 == 0 and KRE or TYN) end kr(o, 0, 0, 4, 6, 2, PAP) return R.duszek(o, { prog = .5 }) end
	local h = w == 1 and 3 or w == 3 and 2 or 5
	for i = 0, h - 1 do for q = -1, 1, 2 do local s = (i + d) % 2 == 0 and 1 or -1 o:m(q * 3.2, s * .8, i * 3, 6, 9.6, 2.7, (i + q + d) % 3 == 0 and MUJ or w == 1 and TYN or MU) end o:m(0, 0, i * 3 + 2.5, 12, 9.4, .7, w == 1 and KRE or TYN) end
	if w == 2 then o:m(0, 0, h * 3, 12.8, 10.6, 1.2, MUJ) o:m(-2, -1, h * 3 + 1, 3, 3, .6, TYN) elseif w == 3 then for i = 0, 5 do local a = i * 1.1 o:m(cos(a) * 8, sin(a) * 8, 0, 2.6, 2.6, 2, i % 2 == 0 and MU or MUJ) end end
	return R.duszek(o, { prog = .55 })
end
-- ---------- robotnicy ----------
-- f = kierunek 0..7 * 4 + krok; k = co niosą: 0 belkę, 1 blok, 2 wiadro
function M.robotnik(o, s, k, gw)
	local a = s / 4 * 2 * pi local q1 = sin(a)
	local fu = ({ KRE, PAL.p5murj, PAL.popiel })[k + 1]
	for q = -1, 1, 2 do o:m(q * 1.8, -q * q1 * 2.4, max(0, q * q1), 2.4, 3.4, 2.6, fu) end
	local b = o:at(0, 0, .22 + abs(cos(a)) * .06, 0, 1, 6)
	b:m(0, 0, 0, 6, 4.6, 4.4, fu) b:m(0, 0, -.4, 6.4, 5, 2, PAP) b:m(0, 0, 1.4, 6.4, 5, .8, ({ CZ, TUR, IND })[k + 1]) for i = 0, 2 do b:m(0, 2.6 + i, 1 + i, 1.4, 1.6, 1.4, fu) end
	local h = b:at(0, -.04, .42) h:m(0, 0, 0, 8, 7, 6, fu) h:m(0, -3.6, .4, 4, .5, 2, PAP) for q = -1, 1, 2 do h:m(q * 2, -3.7, 2, 1.5, .5, 2, INK) h:m(q * 3, .4, 5.6, 2, 1.6, 2, fu) end h:m(0, -3.9, 1.6, .9, .4, .6, PAL.roz)
	if gw ~= 2 then kr(h, 0, 0, 5.6, 8.8, 1, ZLC) h:m(0, -4.6, 5.6, 5.4, 1.8, .8, ZLC) kr(h, 0, 0, 6.4, 7.4, 2.4, ZLO) h:m(0, 0, 8.4, 2, 5, 1, ZLJ) end
	for q = -1, 1, 2 do b:m(q * 3.6, -.6, 3.4, 1.7, 2, 6.4, fu) end
	if gw then return h end
	if k == 0 then b:m(0, 0, 14.4, 3.4, 26, 3, PIEN) for q = -1, 1, 2 do b:m(0, q * 13, 14.4, 3.6, .8, 3.2, KOSC) b:m(0, q * 7, 14.2, 3.8, 1.4, 3.4, TER) end
	elseif k == 1 then b:m(0, 0, 14, 11, 11, 8.4, MU) b:m(0, 0, 14.4, 11.4, 11.4, 1, MUJ) b:m(0, 0, 21, 11.4, 11.4, 1.4, MUJ) b:m(0, -5.8, 16.4, 5, .5, 3.4, MUC)
	else for q = -1, 1, 2 do kr(b, q * 7, 0, 8, 5.4, 4.4, STJ) kr(b, q * 7, 0, 12, 4.6, .8, KRE) b:m(q * 7, 0, 13, .7, .7, 2.6, INK) end b:m(0, 0, 14.6, 18, 1.4, 1.2, PIEN) end
end
for k = 0, 2 do M.POC["p5brob" .. k] = function(f) local o = R.model(f // 4 * 45, 1.65) M.robotnik(o, f % 4, k) return R.duszek(o, { prog = .55, hatch = true }) end end
-- ---------- rampa i blok na saniach ----------
-- rampa: f = kierunek zjazdu 0..7
function M.POC.p5brampa(f)
	local o = R.model(f * 45, 2.4)
	for i = 0, 7 do local h = 13 - i * 1.6 o:m(0, 10 - i * 3, 0, 15, 3.1, h, i % 2 == 0 and MU or MUC) o:m(0, 10 - i * 3, h, 14.4, 3.1, .7, i % 2 == 0 and MUJ or TYN) for q = -1, 1, 2 do o:m(q * 7.8, 10 - i * 3, 0, 1.4, 3.1, h + 1.4, TER) end end
	for q = -1, 1, 2 do o:m(q * 7.8, 11.4, 0, 1.6, 1.6, 21, PIEN) o:m(q * 7.8, 11.4, 21, 3, 1, 2, CZ) end
	return R.duszek(o, { prog = .6 })
end
-- blok na saniach: f = kierunek 0..7
function M.POC.p5bsan(f)
	local o = R.model(f * 45, 2.4) for q = -1, 1, 2 do o:m(q * 5, 0, 0, 2, 19, 1.6, PIEN) o:m(q * 5, -10, .8, 2, 2, 2.4, PIEN) end o:m(0, 0, 1.4, 14, 15, 1, TER)
	o:m(0, 0, 2.4, 15, 15, 12, MU) o:m(0, 0, 3.4, 15.4, 15.4, 1.2, MUJ) o:m(0, 0, 12.6, 15.4, 15.4, 1.4, MUJ) o:m(0, 0, 14, 13, 13, .8, TYN)
	-- na przodzie wymalowana groźna mina
	for q = -1, 1, 2 do o:m(q * 3.4, -7.8, 8, 3, .6, 2.4, PAP) o:m(q * 3.1, -8.2, 8, 1.4, .5, 1.8, INK) o:at(q * .34, -.8, 1.06, 0, 1, 0, q * 20):m(0, 0, 0, 4.4, .6, 1, INK) end for i = -2, 2 do o:m(i * 1.9, -7.8, 4.8, 1.6, .6, 2, PAP) end
	for i = 0, 1 do o:m(0, i * 14 - 7, 2, 16, 1.2, 12.8, KOSC) end
	return R.duszek(o, { prog = .55 })
end
-- płyta, która zamyka pokój na planie: 0 w locie, 1 pęka
function M.POC.p5bplyta(f) local o = R.model(0, 1) o:m(0, 0, 0, 66, 66, 9, MUC) o:m(0, 0, 1.4, 66.6, 66.6, 3, MU) o:m(0, 0, 6, 66.6, 66.6, 2, MUJ) o:m(0, 0, 9, 61, 61, 1.2, MU) o:m(0, 0, 10, 48, 48, .8, MUJ) for i = 0, 3 do o:m(0, 0, 10.6 + i * .5, 34 - i * 10, 34 - i * 10, .6, i % 2 == 0 and IND or ZLO) end if f == 1 then for i = 0, 8 do o:m(-26 + i * 6.4, sin(i * 1.7) * 16, 10.8, 5, 1.6, 2, INK) end end return R.duszek(o, { prog = .7 }) end

function M.bawol(rot, an, f) local o = R.model(rot, M.SK) postac(o, an, f) return R.duszek(o, { prog = .7 }) end
-- koniec: 0-3 kask wiruje i spada (wysokość daje scenka), 4 leży, 5 podbiega pomocnik, 6 zakłada, 7-8 gwiżdże
function M.koniec(f)
	local o = R.model(45, 2.1)
	if f < 4 then local k = o:at(0, 0, .3, f * 90 + 20, 1, f % 2 == 0 and 24 or -20) M.kask(k) for q = -1, 1, 2 do k:m(q * 7.4, 0, 1.4, 3, 2.4, 2.4, KOSC) end
	elseif f < 6 then M.kask(o:at(0, 0, .1, 20, 1, 0, 6)) if f == 5 then M.robotnik(o:at(1.5, .4, 0, -50, 1.3), 1, 1, 2) end
	else local h = M.robotnik(o:at(0, 0, 0, 0, 1.45), f % 2, 1, 2) M.kask(h:at(0, 0, .42, 0, 1, f == 6 and 14 or 2, f % 2 * 6 - 3), .92)
		if f > 6 then h:m(0, -5, .4, 2.2, 2.2, 1.8, STJ) h:m(0, -6.6, .8, 1.2, 1, 1.2, STJ) for i = 0, 2 do h:m(-5 + i * 5, -9 - f % 2 * 2, 1 + i % 2 * 3, 2.4, .8, .8, PAP) end end end
	return R.duszek(o, { prog = .7 })
end

-- ---------- BRICK LAYER: kura w kasku, która znosi cegły ----------
-- f: 0-1 stoi, 2-5 biegnie, 6-7 kuca i stęka, 8 cegła! i zdziwienie, 9 kopniak, 10-11 zasapana wachluje się skrzydłem
function M.kura(rot, f)
	local o = R.model(rot, 1.9)
	local bie = f > 1 and f < 6 local a = bie and (f - 2) / 4 * 2 * pi or 0 local kuc = f == 6 or f == 7 local kop = f == 9
	local BI, BC = PAP, KRE
	for q = -1, 1, 2 do local k = bie and sin(a) * q or 0 if not kuc then o:m(q * 2.2, -k * 3 + .4, max(0, k) * 1.6, 1.1, 1.1, 4, ZLC) if not (kop and q > 0) then o:m(q * 2.2, -k * 3 - .8, max(0, k) * 1.6, 3, 3.4, .8, ZLC) else o:m(q * 2.2, 5, 2, 1.2, 6, 1.2, ZLC) o:m(q * 2.2, 8, 1.4, 3, 1, 3, ZLC) end end end
	local b = o:at(0, 0, (kuc and 0 or 3.6) * .1 + (bie and abs(cos(a)) * .08 or 0), 0, 1, kop and 26 or kuc and -10 or f > 9 and 12 or 0, bie and sin(a) * 6 or kuc and (f * 6 - 39) or 0)
	kula(b, 0, .6, 5, 11, BC, BI) b:m(0, .6, 1, 8, 10, 7, BI) b:m(0, 6, 5, 6, 3, 5, BC) for i = -1, 1 do b:m(i * 2, 7.6, 7.4, 1.6, 2, 4 + (i == 0 and 1 or 0), BI) end
	b:m(0, -4.6, 2, 6, 1.4, 4, LIM) b:m(0, -4.9, 3.2, 6.2, 1.3, 1, STJ) for q = -1, 1, 2 do b:m(q * 5, .4, 2, 1, 8, 4.6, LIM) b:m(q * 5.1, .4, 3.4, 1.1, 8.2, 1, STJ) local s = b:at(q * .54, .06, .7, 0, 1, 0, f > 9 and q * (f == 10 and 84 or 48) or (kuc or f == 8) and q * 60 or bie and q * 26 or q * 8) s:m(0, 0, -5, 1.6, 6.4, 5.4, BI) s:m(0, .8, -6.4, 1.4, 4.4, 1.6, BC) end
	local h = b:at(0, -.34, .94, 0, 1, kop and -26 or kuc and -8 or f == 8 and -10 or 0)
	h:m(0, 0, 0, 5.4, 5, 6, BI) h:m(0, -3.4, 1.6, 2.4, 2.4, 1.6, ZLO) h:m(0, -3.2, .8, 2, 1.8, .9, ZLC) h:m(0, -2.8, -1.4, 1.4, 1, 2.2, CZ)
	for q = -1, 1, 2 do if kuc then h:m(q * 1.7, -2.7, 3.4, 1.8, .5, .8, INK) kula(h, q * 2.8, -2, 1.6, 2.4, CZJ, PAL.roz) else local w = f == 8 and 2.6 or 1.8 h:m(q * 1.7, -2.6, 2.8, w, .5, w, PAP) h:m(q * 1.6, -2.9, 3, .9, .4, 1.1, INK) end end
	kr(h, 0, 0, 5.4, 7.6, 1, ZLC) h:m(0, -4, 5.4, 4.4, 1.6, .8, ZLC) kr(h, 0, 0, 6.2, 6.2, 2.2, ZLO) h:m(0, 0, 8, 1.6, 4.4, 1.2, CZ) h:m(0, -1.4, 9, 1.4, 1.4, 1.2, CZ)
	if f == 8 then for i = 0, 2 do h:m(-4 + i * 4, -2, 12 + i % 2, 1, 1, 2.4, ZLJ) end end
	if f > 9 then for i = 0, 1 do h:m(i * 8 - 4, -2, 6 - (f + i) % 2 * 2, 1, 1, 1.6, PAL.zimnoj) end h:m(0, -4.2, .2, 1.2, .8, 1.6, CZJ) end
	return R.duszek(o, { prog = .55, hatch = true })
end
-- cegła: 0-3 leci i wiruje, 4-5 leży i pęka
function M.POC.p5bceg(f) local o = R.model(45, 1.7) local b = f < 4 and o:at(0, 0, .3, f * 45, 1, f * 45) or o b:m(0, 0, f < 4 and -2 or 0, 9, 5, 4, f == 5 and CZJ or TER) b:m(0, 0, f < 4 and 1.6 or 3.6, 8, 4, .8, TEJ) b:m(0, -2.6, f < 4 and -.6 or 1.4, 4, .4, 1, TEC) if f > 3 then b:m(1, 0, 3.8, 1, 5.2, .9, INK) b:m(-1.6, -2.7, 1, 1, .5, 3, INK) end return R.duszek(o, { prog = .5 }) end
return M
