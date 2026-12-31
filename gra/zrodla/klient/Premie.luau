-- Premie i wady gracza zebrane razem: grupy cech w oknie postaci, objaśnienia siły, zręczności i inteligencji oraz lista BONUSES w drzewku.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local J = O.J -- tłumaczenie napisów
local Rz, Po = require(script.Parent.Rzeczy), require(script.Parent.Postac)
local floor, max = math.floor, math.max
local c = O.c
local INK, PAP, KROP = R.INK, R.PAP, c(PAL.kropka)
local cTXT, cSZ, cCZE = INK, c(PAL.szary), c(PAL.czerc)
local Pr = {}
local H -- cegiełki rysunku z Panele.luau: ramka, tekstK, kolStat
function Pr.start(h) H = h end
local function zao(v) return tostring(floor(v + .5)) end

-- cechy gracza w kilku grupach: w oknie widać same grupy, a kliknięta rozwija swoją listę. gl = liczba pokazana na zwiniętej grupie
-- s = wiersze okna postaci, b = premie na liście BONUSES (nazwy z Rz.NAZ); moce chaosu i ciosów specjalnych (Po.S.ch) dochodzą, gdy gracz jakąś ma
Pr.GRS = {
	{ n = "OFFENSE", ik = "atk", s = { "atk", "czar", "tempo", "cel", "kryt", "krytm", "umd", "odn", "prza", "prz" }, ch = { "krwaw", "kryc", "slam", "wybt", "chaos", "wyb" }, b = { "atk", "atkp", "czar", "czarp", "tempo", "cel", "kryt", "krytm", "kryc", "umd", "odn", "prza", "prz", "krwaw", "slam", "wybt", "chaos", "wyb" } },
	{ n = "DEFENSE", ik = "armor", s = { "hp", "os", "armor", "unik", "blok", "eres", "kolc" }, ch = { "cud" }, b = { "hp", "os", "armor", "unik", "blok", "res", "rogien", "rzimno", "rblysk", "kolc", "cud" } },
	{ n = "ELEMENTS", ik = "el", s = { "elem", "nakl", "podp", "roz", "por" }, b = { "el", "ogien", "ogienp", "zimno", "zimnop", "blysk", "blyskp", "nogien", "nzimno", "nblysk", "podp", "roz", "por" } },
	{ n = "RECOVERY", ik = "mpr", s = { "mp", "mpr", "hpr", "krad" }, b = { "mp", "mpr", "hpr", "krad" } },
	{ n = "OTHER", ik = "luck", s = { "szyb", "luck", "zl" }, b = { "szyb", "luck", "zl" } },
}
local GRS = Pr.GRS
-- jedno zdanie na zwiniętej grupie
function Pr.skrot(i)
	local s = Po.S
	if i == 1 then local cz = s.typ == "rozdzka" return `{zao(cz and s.cmin or s.amin)}-{zao(cz and s.cmax or s.amax)} damage, {s.kryt}% crit`
	elseif i == 2 then return `{zao(s.mhp)} health, {s.armor} armor`
	elseif i == 3 then return `+{floor(s.el.ogien + s.wz.ogien + s.el.zimno + s.wz.zimno + s.el.blysk + s.wz.blysk - 2 * s.ell + .5)}% damage`
	elseif i == 4 then return `{zao(s.mmp)} mana, +{s.mpr} / sec` end
	return `{zao(s.szyb * 100)}% speed, {s.luck}% luck`
end

-- co daje cecha i do czego jest potrzebna
Pr.CEO = {
	str = { "Every point: +1 Health", "Needed for swords, axes, hammers,", "iron armor and iron shields" },
	dex = { "Every point: +1% Accuracy", "Every 4% above 100: +1% Crit Chance", "Needed for bows, quivers, daggers,", "leather boots and Hunter gear" },
	int = { "Every point: +1 Mana", "Needed for staffs, things you hold", "with them and leather armor" },
}
-- moce, które zmieniają gotową liczbę: { moc, statystyka, dopisek, czy to strata }
Pr.KLU = { { "olbrzym", "hp", "+25%" }, { "umysl", "hp", "-30%", true }, { "duch", "hp", "-40%", true }, { "kamien", "hp", "+30%" }, { "duch", "os", "x2" }, { "taniecl", "armor", "always 0", true }, { "kamien", "unik", "always 0", true }, { "pewna", "kryt", "always 0", true }, { "pewna", "cel", "always 100%" } }
Pr.MOCE = {} -- moc -> jej duży heks
for _, e in Po.WEZ do if e.d and e.d.spec then Pr.MOCE[e.d.spec] = e end end

-- lista wszystkich premii i wad naraz, z drzewka i z przedmiotów: przycisk BONUSES
local function nazwaP(k) return (Rz.NAZ[k]:gsub("^%% ", ""):gsub("^ ", ""):gsub("^to all", "All"):gsub("^to ", "")) end
local function lam(t, w)
	t = J.t(t)
	local l, a = {}, ""
	for s in t:gmatch("%S+") do local b = a == "" and s or a .. " " .. s if O.szer(b) > w then table.insert(l, a) a = s else a = b end end
	table.insert(l, a)
	for _, q in l do J.got(q) end
	return l
end
local function wierszeSumy(w)
	local l = {}
	local function dw(k)
		local z = Po.zr[k]
		if Rz.PLUS[k] then if z.od and z.od + z.do_ > 0 then table.insert(l, { ik = k, n = nazwaP(k), t = "-", r = `{z.od}-{z.do_}`, s = `+{z.od}-{z.do_}`, k = H.kolStat(k) }) end return end
		if z.rzeczy == 0 and z.drzewo == 0 then return end
		local pr = Rz.NAZ[k]:sub(1, 1) == "%" and "%" or ""
		local function zn(v, b) return v == 0 and "-" or (v > 0 and "+" or "") .. v .. (b and pr or "") end
		local v = z.rzeczy + z.drzewo
		table.insert(l, { ik = k, n = nazwaP(k), t = zn(z.drzewo), r = zn(z.rzeczy), s = zn(v, true), k = v < 0 and cCZE or H.kolStat(k) })
	end
	table.insert(l, { h = "ATTRIBUTES", c = PAL.zlotoc }) local od = #l
	for _, k in Rz.CECHY do dw(k) end
	if #l == od then l[od] = nil end
	local wa = {}
	for i, e in Po.WEZ do if Po.kup[i] and e.d and e.d.wada then table.insert(wa, { e.d.wada, e.d.n }) end end
	for s, it in Po.eq do if not Po.nieczynne[s] then for _, t in it.d.wada or {} do table.insert(wa, { t, it.d.n }) end end end
	-- wady: wszystko, co odbiera, nawet jeśli inna premia to przykrywa
	od = #l + 1
	table.insert(l, { h = "DRAWBACKS", c = PAL.czer })
	for _, q in GRS do for _, k in q.b do if Po.zr[k].minus < 0 then table.insert(l, { ik = k, n = nazwaP(k), s = Po.zr[k].minus .. (Rz.NAZ[k]:sub(1, 1) == "%" and "%" or ""), k = cCZE }) end end end
	for _, q in wa do table.insert(l, { p = q[2], zle = true }) for _, t in lam(q[1], w - 40) do table.insert(l, { o = t, zle = true }) end end
	for s, it in Po.eq do if Po.nieczynne[s] then table.insert(l, { p = it.d.n, zle = true }) table.insert(l, { o = "Too hard to use: " .. Po.brakN(Po.brak(it)):lower(), zle = true }) end end
	if #l == od then l[od] = nil end
	for _, q in GRS do
		od = #l + 1
		table.insert(l, { h = q.n, c = PAL.oknod })
		for _, k in q.b do dw(k) end
		if #l == od then l[od] = nil end
	end
	-- duże moce z drzewka i z unikatów
	od = #l + 1
	table.insert(l, { h = "POWERS", c = PAL.zielc })
	for i, e in Po.WEZ do if Po.kup[i] and e.d and (e.d.spec or e.d.wzm) and (not e.br or Po.zBronia(e.br)) then
		table.insert(l, { p = e.d.n }) if e.d.wzm then table.insert(l, { o = `{e.d.wzm}% more damage` }) end for _, t in e.d.op and lam(e.d.op, w - 40) or {} do table.insert(l, { o = t }) end
	end end
	for s, it in Po.eq do if it.d.unik and not Po.nieczynne[s] then
		table.insert(l, { p = it.d.n }) for _, t in it.d.moc do table.insert(l, { o = t }) end
	end end
	if #l == od then l[od] = nil end
	if #l == 0 then table.insert(l, { o = "Nothing yet. Buy a hex or wear something." }) end
	return l
end
local suma = { w = nil, l = nil, b = nil }
function Pr.lista(p, px, py)
	local q = p.lista
	local kl = `{Po.wersja} {Po.wersjaD} {q.w}`
	if suma.w ~= kl then
		suma.w, suma.l, suma.h = kl, wierszeSumy(q.w), 0
		for _, s in suma.l do s.y = suma.h suma.h += s.h and 22 or 17 end
	end
	local gd, dd = 47, 8 -- nagłówek i margines na dole
	local vh = q.h - gd - dd
	local mak = max(0, suma.h - vh)
	p.sy = math.clamp(p.sy or 0, 0, mak)
	local sy = floor(p.sy)
	O.zPamieci("dsuma", `{kl} {q.h} {sy} {Po.lvl}`, q.w, q.h, px + q.x, py + q.y, function()
		H.ramka(q.w, q.h, "ALL BONUSES", PAL.oknod)
		local k1, k2, k3 = q.w - 138, q.w - 84, q.w - 18
		O.tekst("Tree", k1, 32, cSZ, 2) O.tekst("Items", k2, 32, cSZ, 2) O.tekst("Total", k3, 32, cSZ, 2)
		for i, s in suma.l do
			local y = gd + s.y - sy
			local h = s.h and 22 or 17
			if y < gd or y + h > q.h - dd + 4 then continue end -- wiersz wchodzi cały albo wcale
			if s.h then
				O.owal(9, y + 3, q.w - 26, 16, 3, INK) O.owal(10, y + 4, q.w - 28, 14, 3, R.farba(s.c)[2]) O.napisSr(s.h, 18, y + 11, PAP, 1, true)
			elseif s.n then
				if i % 2 == 0 then O.pkt(10, y, q.w - 28, 17, KROP) end
				O.znak(s.ik, 13, y + 2) H.tekstK(s.n, 31, y + 3, type(s.k) == "table" and s.k or s.k == cCZE and cCZE or cTXT)
				if s.t then O.tekst(s.t, k1, y + 3, s.t:sub(1, 2):match("%-%d") and cCZE or cSZ, 2) O.tekst(s.r, k2, y + 3, s.r:sub(1, 2):match("^%-%d") and cCZE or cSZ, 2) end
				O.tekst(s.s, k3, y + 3, type(s.k) == "table" and cTXT or s.k, 2)
			elseif s.p then O.tekst(s.p:sub(1, 1) .. s.p:sub(2):lower(), 14, y + 3, s.zle and cCZE or c(PAL.szl))
			else O.tekst(s.o, 24, y + 3, s.zle and cCZE or cTXT) end
		end
		-- suwak po prawej
		if mak > 0 then
			local dl = max(24, floor(vh * vh / suma.h))
			O.pkt(q.w - 13, gd, 5, vh, KROP) O.pkt(q.w - 13, gd + floor((vh - dl) * sy / mak), 5, dl, INK)
		end
	end)
end
-- okienko wyboru cechy nad kupionym heksem: p.wybor = { i = heks, l = heksy, których dotyczy }
local BW, BH = 104, 44
function Pr.okno(p)
	local s = p.wz[p.wybor.i]
	local w, h = 3 * BW + 28, BH + 62
	local x, y = p.x + p.vx + p.vw // 2 + s.hx - floor(p.ox + .5), p.y + p.vy + p.vh // 2 + s.hy - floor(p.oy + .5)
	local gy = y - s.ro - h - 8
	if gy < p.hh + 4 then gy = y + s.ro + 8 end
	return math.clamp(x - w // 2, 4, O.FW - w - 4), math.clamp(gy, p.hh + 4, max(p.hh + 4, O.FH - h - 4)), w, h
end
-- co jest pod myszą: przycisk cechy, tło okienka albo nic
function Pr.podWyb(p, x, y)
	local ox, oy, w, h = Pr.okno(p)
	if x < ox or y < oy or x >= ox + w or y >= oy + h then return nil end
	for i, k in Rz.CECHY do
		local bx = ox + 10 + (i - 1) * (BW + 4)
		if x >= bx and x < bx + BW and y >= oy + 53 and y < oy + 53 + BH then return { typ = "wybc", id = k, x = bx - p.x, y = oy + 53 - p.y, w = BW, h = BH } end
	end
	return { typ = "wybt", x = ox - p.x, y = oy - p.y, w = w, h = h }
end
function Pr.wybor(p)
	local q = p.wybor
	local ox, oy, w, h = Pr.okno(p)
	local e = Po.WEZ[q.i]
	O.zPamieci("dwybc", `{q.i} {#q.l} {Po.wersjaD}`, w, h, ox, oy, function()
		H.ramka(w, h, "CHOOSE ONE", PAL.oknod, true)
		O.tekst(#q.l > 1 and `For {#q.l} new hexes on your path` or "You can change it later for free", 12, 36, cSZ)
		for i, k in Rz.CECHY do
			local x, y = 10 + (i - 1) * (BW + 4), 53
			local ma = Po.ce[q.i] == k or not Po.ce[q.i] and Po.ce[q.l[#q.l]] == k
			local f = R.farba(({ str = PAL.sstr, dex = PAL.sdex, int = PAL.sint })[k])
			O.owal(x, y, BW, BH, 5, ma and c(PAL.zloto) or INK) O.owal(x + 2, y + 2, BW - 4, BH - 4, 5, INK) O.owal(x + 4, y + 4, BW - 8, BH - 8, 3, function(_, b) return b < 2 and f[1] or b > BH - 16 and f[4] or f[2] end)
			O.ikonaSr(Rz.znak(k), x + 20, y + BH // 2 - 5)
			local ile = e.wyb or 0
			if #q.l > 1 or ile == 0 then ile = 0 for _, j in q.l do ile += Po.WEZ[j].wyb end end
			O.napisSr("+" .. ile, x + 38, y + 17, PAP, 2, true)
			O.napisSr(Rz.CNAZ[k], x + BW // 2, y + BH - 11, PAP, 1)
		end
	end)
end
return Pr
