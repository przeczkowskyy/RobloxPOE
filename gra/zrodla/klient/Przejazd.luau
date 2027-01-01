--!native
--!optimize 2
-- Przejazd: ekran podróży między poziomami. Kotek biegnie przez krajobraz krainy, do której idzie, albo spada szybem (obrazy robi Tlo.luau), a nad nim wisi tablica: dokąd, który poziom, kto tam czeka.
-- Kiedy się pokazuje i jak długo, pilnuje Miejsca.luau. Cały rysunek i rady to propozycja.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Sf, Tl, K, Po = require(script.Parent.Strefy), require(script.Parent.Tlo), require(script.Parent.Kotek), require(script.Parent.Postac)
local floor, max, min, sin, abs = math.floor, math.max, math.min, math.sin, math.abs
local c, INK, PAP = O.c, R.INK, R.PAP
local Pj = {}
local RADY = {
	"Nothing can hurt you while you roll. Roll through big attacks!",
	"Flasks refill by themselves. Drink before it is too late.",
	"RESET in the SKILL TREE is free. Try everything!",
	"The SHOPKEEPER at your base buys everything you do not need.",
	"CHAOS YARN doubles a bonus or curses the item. No way back!",
	"With STYLE YARN you choose the bonus. Only 2 fit on one item.",
	"Lands start over after 15 minutes: new enemies, new treasure.",
	"Spend your fish bones at a BONE ALTAR.",
	"Beat the boss to open the next level.",
	"The ground shows where a boss will hit. Get out of there!",
	"Some places are secret. Look around, curious cats find more.",
	"A boss hits the whole arena? Stand on a glowing paw!",
}
local los, ost = Random.new(), 0
-- następna rada, nigdy dwa razy ta sama pod rząd
function Pj.rada() local i = los:NextInteger(1, #RADY - 1) if i >= ost then i += 1 end ost = i return RADY[i] end

-- poziomy krainy po kolei i który z nich to n; baza i sekretne miejsce nie mają poziomów
local function poziomy(n)
	local p = n:match("^(kanal)%d$") or n:match("^(zlom)%d$") or n:match("^(muzeum)%d$")
	local kr = p and p .. "1" or Sf.kraj(n)
	local l = p and { p .. "1", p .. "2", p .. "3" } or Sf.poziomy(kr)
	return #l == 3 and table.find(l, n) and l or nil, kr
end
local GL = {} -- mała głowa kotka, taka jak na mapie
local function glowa() if GL.w ~= Po.wyglad then GL.w, GL.s = Po.wyglad, K.portret(.72) end return GL.s end
local KA = {} -- obrazek poziomu, tylko ostatni
local function karta(n, w, h) if KA.n ~= n or KA.w ~= w then KA.n, KA.w, KA.s = n, w, O.karta(n, w, h) or false end return KA.s end
-- największe litery, w których napis się mieści
local function litery(t, w, k) while k > 1 and O.dlN(t, k) > w do k -= 1 end return k end

-- tablica na linach; n = dokąd, od = skąd, nazwa = nazwa miejsca, t = od ilu sekund wisi, e = 0..1 jak daleko zjechała
local function tablica(n, od, nazwa, t, e)
	local l, kr = poziomy(n)
	local Ma, tel = require(script.Parent.Mapa), O.FH < 515
	local kw, kh = tel and 128 or 200, tel and 92 or 132
	local m = tel and 7 or 10 -- margines
	local s = l and karta(n, kw, kh)
	local pole = tel and 250 or 340 -- miejsce na napisy
	local w = min(O.FW - 16, (s and kw + m or 0) + pole + 2 * m)
	local h = l and kh + 2 * m or (tel and 64 or 86)
	local x, y0 = (O.FW - w) // 2, tel and 12 or floor(O.FH * .065)
	local y = floor(y0 - (1 - e) * (h + y0 + 20))
	local nx = x + m + (s and kw + m or 0) local nw = x + w - m - nx local sx = nx + nw // 2
	for _, q in { x + 30, x + w - 36 } do O.pkt(q - 2, 0, 8, max(0, y + 4), INK) for r = 0, y + 3, 6 do O.pkt(q, r, 4, 4, c(PAL.skoraj)) O.pkt(q, r + 4, 4, 2, c(PAL.skora)) end end
	O.zPamieci("podroz", `{n}{w}x{h}{s and 1 or 0}{nazwa}`, w, h, x, y, function()
		local SX = sx - x
		-- deska z ramą
		O.owal(0, 0, w, h, 7, INK) O.owal(2, 2, w - 4, h - 4, 5, c(PAL.wieko)) O.owal(5, 5, w - 10, h - 10, 5, INK)
		O.owal(6, 6, w - 12, h - 12, 5, function(_, r) return r < 2 and c(PAL.mapaj) or c(PAL.mapa) end)
		if s then O.pkt(m - 2, m - 2, kw + 4, kh + 4, INK) O.pkt(m - 1, m - 1, kw + 2, kh + 2, PAP) O.plat(s, m, m) end
		if not l then
			local wn = Sf.wNorze(n)
			O.napisSr(wn and "A SECRET PLACE" or n == "trening" and "THE ALLEY" or "BACK TO BASE", SX, tel and 20 or 26, c(PAL.zloto), 2)
			O.napisSr(nazwa, SX, tel and 41 or 54, PAP, litery(nazwa, nw - 16, tel and 3 or 4))
			return
		end
		local kraj, i = (Ma.KRAJ[kr] or {}).n or "", table.find(l, n)
		O.napisSr(kraj, SX, tel and 20 or 27, c(PAL.zloto), litery(kraj, nw - 12, 2))
		O.napisSr(nazwa, SX, tel and 38 or 52, PAP, litery(nazwa, nw - 10, tel and 2 or 3))
		local _, boss = Ma.nazwaP(n)
		if boss then local b = `Boss: {boss}` O.tekst(b, SX, tel and 46 or 68, c(PAL.krem), 1) end
	end)
	if not l then return end
	-- trzy poziomy krainy i głowa kotka, która idzie do tego, na który jedzie
	local i, j = table.find(l, n), table.find(l, od) or 0
	local st = Ma.stan and Ma.stan()
	local ry, kr_ = y + h - (tel and 17 or 30), tel and 9 or 12
	local od_ = min(tel and 78 or 104, (nw - 40) // 3)
	local function gdzie(q) return sx + floor((q - 2) * od_) end
	for X = gdzie(1), gdzie(3), 9 do O.pkt(X - 3, ry - 2, 7, 5, INK) O.pkt(X - 2, ry - 1, 5, 3, X <= gdzie(max(i, j)) and c(PAL.zloto) or c(PAL.mapaw)) end
	for q = 1, 3 do
		local X, zr = gdzie(q), st and st.mini[l[q]]
		local g = q == i and floor(abs(sin(t * 4)) * 2) or 0
		local r = kr_ + g
		if q == i then O.owal(X - r - 4, ry - r - 4, 2 * r + 8, 2 * r + 8, 7, INK) O.owal(X - r - 3, ry - r - 3, 2 * r + 6, 2 * r + 6, 7, PAP) end
		O.owal(X - r - 1, ry - r - 1, 2 * r + 2, 2 * r + 2, 7, INK) O.owal(X - r + 1, ry - r + 1, 2 * r - 2, 2 * r - 2, 5, zr and c(PAL.zlotoc) or q == i and c(PAL.guzik) or c(PAL.mapaj))
		O.napisSr(tostring(q), X, ry, PAP, 2)
	end
	local u = math.clamp((t - .25) / 1.5, 0, 1) u = u * u * (3 - 2 * u)
	local X = gdzie(j == 0 and .35 or j) X += (gdzie(i) - X) * u
	local gl = glowa()
	O.ikonaSk(gl, floor(X), ry - kr_ - (tel and 9 or 12) - floor(abs(sin(t * 8)) * (u < 1 and 5 or 2)), tel and .6 or .8)
end
-- rada na dole ekranu
local function rada(t, e)
	local tel = O.FH < 515
	local w = max(O.szer(t) + 34, 120)
	local x, y = (O.FW - w) // 2, floor(O.FH - (tel and 30 or 46) * e)
	O.owal(x, y, w, 24, 7, INK) O.owal(x + 1, y + 1, w - 2, 22, 7, PAP) O.owal(x + 2, y + 2, w - 4, 20, 7, c(PAL.mapac))
	O.tekst(t, O.FW // 2, y + 7, c(PAL.krem), 1)
end
-- dokłada tablicę i radę do gotowego obrazu podróży; p = { n, od, nazwa, rada, t }
function Pj.napisy(obr, p)
	local e = 1 - (1 - min(1, max(0, p.t) / .4)) ^ 3
	if e <= 0 then return obr end
	O.naBuforze(obr, O.FW, O.FH, function() tablica(p.n, p.od, p.nazwa or "?", p.t, e) if p.rada then rada(p.rada, e) end end)
	return obr
end
-- pełny ekran podróży. p jak wyżej oraz szyb = "dol" | "gora" (kotek spada albo się wspina). Nil, dopóki krajobraz się liczy: każde wywołanie robi jeden kawałek
function Pj.obraz(p, kotek)
	if not p.szyb and not p.got then p.got = Tl.gotowyBieg(p.n) if not p.got then return nil end end
	local t = max(0, p.t)
	local b = p.szyb and Tl.szyb(t, p.n, kotek, p.szyb == "gora") or Tl.bieg(t, p.n, kotek)
	Pj.napisy(b, p)
	-- obraz wyłania się z ciemności rosnącym kołem
	if p.kolo then
		local u = min(1, t / .4)
		if u >= 1 then p.kolo = nil else O.naBuforze(b, O.FW, O.FH, function() O.kolo(O.FW // 2, O.FH // 2, math.sqrt(O.FW ^ 2 + O.FH ^ 2) / 2 * u * u) end) end
	end
	return b
end
return Pj
