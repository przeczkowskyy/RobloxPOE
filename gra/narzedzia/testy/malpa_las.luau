-- losowe klikanie w obozie i w krainach leśnych: okna, potwory, skrzynie, schowki, ołtarzyki, portal, podróże
local ZIARNO, CZASU = 11, 60
-- losowe klikanie po całej grze: okna, zakładki, przeciąganie, kółko, czary, łupy; wypisuje różne błędy i co je poprzedziło
local Ks = require(X.Ksiegi)
local PAN, Ta = Pa.PAN_(), require(X.Targ)
local los = Random.new(ZIARNO)
local Quest_ = require(X.Questy)
local BL, ileB, kl_, log = {}, 0, 0, {}
local ost, pocz = os.clock(), os.clock()
local function pisz(t) table.insert(log, t) if #log > 6 then table.remove(log, 1) end end
local function krok(n)
	for _ = 1, n or 1 do
		local ok, co = xpcall(_krok, debug.traceback, 1 / 60) kl_ += 1
		if not ok then local a = co:split("\n") local naz = a[1]:gsub(".*Kopia%.", "") if not BL[naz] then BL[naz] = table.concat(log, " > ") .. " << " .. ((a[2] or "") .. (a[3] or "") .. (a[4] or "")):gsub("ServerStorage%.ProbaX%d*%.Kopia%.", ""):gsub("%s+", " ") ileB += 1 end end
		if os.clock() - ost > .15 then task.wait() ost = os.clock() end
	end
end
local function pr(naz, f, ...) pisz(naz) local ok, co = xpcall(f, debug.traceback, ...) if not ok then local a = co:split("\n") local k = a[1]:gsub(".*Kopia%.", "") if not BL[k] then BL[k] = table.concat(log, " > ") .. " << " .. (a[2] or "") .. (a[3] or "") ileB += 1 end end return ok and co end
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function cel()
	-- najczęściej element otwartego okna, czasem dowolny punkt
	local otw = {} for _, n in { "tom", "drzewo", "um", "ekw", "postac", "skryt", "targ", "mapa", "quest" } do if PAN[n].otw then table.insert(otw, n) end end
	if #otw > 0 and los:NextNumber() < .85 then
		local n = otw[los:NextInteger(1, #otw)] local p = PAN[n]
		if n == "drzewo" and los:NextNumber() < .5 then return p.x + p.vx + los:NextNumber() * p.vw, p.y + p.vy + los:NextNumber() * p.vh, "mapa" end
		local s = p.st[los:NextInteger(1, max(1, #p.st))]
		if s then return p.x + s.x + los:NextNumber() * s.w, p.y + s.y + los:NextNumber() * s.h, `{n}.{s.typ}.{tostring(s.id)}` end
	end
	return los:NextNumber() * O.FW, los:NextNumber() * O.FH, "punkt"
end
local Pt, SW, SWZ = require(X.Portal), { "oboz", "las1", "las2", "las3", "las4", "las5", "oboz", "zaulek", "kanal2" }, {}
przenies(SW[los:NextInteger(1, 6)]) Mi.wszedl() trybProbny()
Po.punkty = 200 kot.zl = 90000 kot.awans = 9
local ids = {} for id in Rz.B do table.insert(ids, id) end for id in Rz.W do if Rz.ikona({ id = id }) then table.insert(ids, id) end end table.sort(ids)
local BR = {} for id, d in Rz.B do if d.typ == "miecz" or d.typ == "luk" or d.typ == "rozdzka" then table.insert(BR, id) end end table.sort(BR)
local ile = 0
krok(3)
while os.clock() - pocz < CZASU do
	ile += 1
	local r = los:NextNumber()
	if los:NextNumber() < .22 then r = los:NextNumber(.8, .83) end
	if los:NextNumber() < .12 then pr('zdarzenie', Quest_.zdarzenie, Quest_.L[los:NextInteger(1, 6)].id, los:NextInteger(1, 4)) end
	if los:NextNumber() < .04 and Quest_.guzik then local q = Quest_.guzik mysza(q.x + 5, q.y + 9) pr('strzalka', Pa.wcisk, q.x + 5, q.y + 9) Pa.pusc(q.x + 5, q.y + 9) end
	if r < .1 then local n = ({ "ekw", "postac", "um", "drzewo", "skryt", "targ", "targ", "mapa", "quest", "quest" })[los:NextInteger(1, O.gdzie == "zaulek" and 10 or 4)] if n == "targ" then Ta.kto = los:NextNumber() < .5 and "sklep" or "zaklinacz" end if O.gdzie == "zaulek" then local q = ({ { -4, -3 }, { 3, -4 }, { 15, 11 }, { 5.8, -9.8 } })[los:NextInteger(1, 4)] kot.x, kot.y = q[1], q[2] end pr("okno " .. n, Pa.przelacz, n) krok(los:NextInteger(1, 12))
	elseif r < .52 then local x, y, n = cel() mysza(x, y) krok() pr("klik " .. n, Pa.wcisk, x, y) krok() pr("pusc", Pa.pusc, x, y) krok(los:NextInteger(1, 3))
	elseif r < .64 then local x, y, n = cel() mysza(x, y) krok() pr("prawy " .. n, Pa.wcisk, x, y, true) krok(los:NextInteger(1, 3))
	elseif r < .76 then
		local x, y, n = cel() local x2, y2, n2 = cel() mysza(x, y) krok() pr("lap " .. n, Pa.wcisk, x, y)
		for i = 1, 3 do mysza(x + (x2 - x) * i / 3, y + (y2 - y) * i / 3) krok() end pr("rzuc na " .. n2, Pa.pusc, x2, y2) krok(2)
	elseif r < .8 then local x, y, n = cel() mysza(x, y) pr("kolko " .. n, Pa.kolko, x, y, los:NextNumber() < .5 and -1 or 1) krok(2)
	elseif r < .803 then local cel_ = SW[los:NextInteger(1, #SW)] SWZ[cel_] = (SWZ[cel_] or 0) + 1 pr("podroz " .. O.gdzie .. " do " .. cel_, Mi.podroz, cel_) krok(los:NextInteger(60, 260))
	elseif r < .806 then pr("portal " .. O.gdzie, Pt.uzyj) krok(los:NextInteger(20, 260)) SWZ.portal = (SWZ.portal or 0) + 1
	elseif r < .82 then
		local l = Mi.OB[O.gdzie] or {} local o = l[los:NextInteger(1, max(1, #l))]
		if o and not o.ukr and not Mi.zajety() then
			Pa.zamknijWszystko()
			local x, y = wolne(o.st and o.st[1] or o.x, (o.st and o.st[2] or o.y) + .1) kot.x, kot.y = x, y krok(20)
			if o.nx then pr(`rzecz {O.gdzie} {o.id or o.sk or o.tab}`, Mi.wcisk, o.nx + 3, o.ny + 3, 1) SWZ[o.sk or "rzecz"] = (SWZ[o.sk or "rzecz"] or 0) + 1 end
			krok(los:NextInteger(10, 200))
		end
	elseif r < .83 then local w = wrogowie[los:NextInteger(1, max(1, #wrogowie))] if w and w.hp > 0 and not Mi.zajety() and not w.czeka then kot.hp = kot.mhp kot.x, kot.y = wolne(w.x + 2, w.y + 1) SWZ.walka = (SWZ.walka or 0) + 1 for _ = 1, 12 do pr("cios", atakuj) krok(12) end end
	elseif r < .84 then local id = ids[los:NextInteger(1, #ids)] local it = Rz.nowy(id, los:NextInteger(1, 4)) pr("lup " .. id, Lu.upusc, it, kot.x + los:NextNumber(-3, 3), kot.y + los:NextNumber(-3, 3)) krok(2)
	elseif r < .88 then local l = Lu.lista[los:NextInteger(1, max(1, #Lu.lista))] if l then pr("podnies", Lu.idz, l) end krok(6)
	elseif r < .91 then if not Ks.zajety() then Po.eq.bron1 = Rz.nowy(BR[los:NextInteger(1, #BR)], los:NextInteger(1, 4)) if Po.eq.bron2 and los:NextNumber() < .5 then Po.eq.bron2 = nil end pr("bron", Po.licz) end krok(2)
	elseif r < .94 then pr("tom", Um.znajdz, los:NextInteger(1, 10)) krok(2)
	elseif r < .98 then kot.mp = kot.mmp table.clear(kot.cd) pr("czar", czaruj, los:NextInteger(1, 5)) krok(los:NextInteger(4, 20))
	else kot.hp = kot.mhp krok(70) end
end
local w = {} for k, v in BL do table.insert(w, k .. " @ " .. v) end
local um = 0 for _ in Um.zna do um += 1 end local pl = 0 for _ in Po.plecak do pl += 1 end
dane_ = `BLEDY {ileB} | dzialan {ile} klatek {kl_} | umie {um} plecak {pl} miejsce {O.gdzie} strony {Po.otw.rz}/{Po.otw["in"]}/{Po.otwS} klasa {tostring(Po.klasa)} | {(function() local l = {} for k, v in SWZ do table.insert(l, `{k}:{v}`) end table.sort(l) return table.concat(l, " ") end)()} | {table.concat(w, " ### ")}`
kl(0, 0, O.FW, O.FH)
return gotowe(1)
