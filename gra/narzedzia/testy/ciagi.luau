-- całe ciągi działań klikane jak przez gracza: nauka i ulepszenie każdej umiejętności, sklep, kraftowanie
local Ks, Sk = require(X.Ksiegi), require(X.Sklep)
local PAN = Pa.PAN_()
local BL, ileB, kl_, gdzie_, zle = {}, 0, 0, "start", {}
local ost, pocz = os.clock(), os.clock()
local function krok(n)
	for _ = 1, n or 1 do
		local ok, co = xpcall(_krok, debug.traceback, 1 / 60) kl_ += 1
		if not ok then local a = co:split("\n") local naz = a[1]:gsub(".*Kopia%.", "") if not BL[naz] then BL[naz] = gdzie_ .. " << " .. ((a[2] or "") .. (a[3] or "") .. (a[4] or "")):gsub("ServerStorage%.ProbaX%d*%.Kopia%.", ""):gsub("%s+", " ") ileB += 1 end end
		if os.clock() - ost > .15 then task.wait() ost = os.clock() end
	end
end
local function mysza(x, y) _mx, _my = x * O.sk, y * O.sk mysz.jest = not dotyk palec = dotyk and { x, y } or nil end
local function klik(x, y, pr) mysza(x, y) krok() Pa.wcisk(x, y, pr) krok() Pa.pusc(x, y) krok() palec = nil end
local function el(n, f) for _, s in PAN[n].st do if f(s) then return PAN[n].x + s.x + s.w / 2, PAN[n].y + s.y + s.h / 2, s end end end
local function wEl(n, typ, id, pr) local x, y = el(n, function(s) return s.typ == typ and (id == nil or s.id == id) end) if x then klik(x, y, pr) return true end table.insert(zle, `brak {n}.{typ}.{tostring(id)} przy {gdzie_}`) return false end
kot.awans = 9 krok(3)
for _, w in wrogowie do if w.typ ~= "kulka" then w.x, w.y = P(-60, 60) end end
local wyn = {}
if 2 == 1 then
	_szyb = true
	local dobrze = 0
	for _, b in {} do
		for i, id in Um.KOL[b] do if os.clock() - pocz > 44 then table.insert(zle, "koniec czasu przy " .. id) break end
			for _, lv in { Um.L[id].od, 10 } do
				if Um.zna[id] ~= lv then
					gdzie_ = `nauka {id} lv {lv}`
					table.clear(Um.tomy) table.insert(Um.tomy, lv) Um.wersja += 1 kot.hp, kot.mp = kot.mhp, kot.mmp
					if not PAN.um.otw then Pa.przelacz("um") end krok(12)
					if wEl("um", "tom", 1, not dotyk) then
						local x, y = el("um", function(s) return s.typ == "tom" and s.id == 1 end)
						klik(x, y - 34) local n = 0 while not PAN.tom.otw and n < 300 do krok() n += 1 end krok(22)
						if PAN.tom.otw then
							wEl("tom", "zak", b) krok(3)
							local x2, y2 = el("tom", function(s) return s.typ == "uk" and Ks.umie(s) == id end) if x2 then klik(x2, y2) end krok(2)
							wEl("tom", "ok") n = 0 while Ks.zajety() and n < 400 do krok() n += 1 end krok(20)
							if Um.zna[id] == lv then dobrze += 1 else table.insert(zle, `{id} lv {lv} -> {tostring(Um.zna[id])}`) end
						else table.insert(zle, "tom nie otwarty przy " .. gdzie_) end
					end
				end
			end
		end
	end
	table.insert(wyn, `nauk {dobrze}`)
else
	-- sklep: najpierw bez pieniędzy, potem z pieniędzmi
	for _, zl in { 0, 90000 } do
		kot.zl = zl
		if not PAN.ekw.otw then Pa.przelacz("ekw") end krok(14)
		for _, k in { { "rz", 2 }, { "rz", 3 }, { "rz", 4 }, { "rz", 5 }, { "in", 2 } } do
			gdzie_ = `sklep {k[1]}{k[2]} zloto {zl}` wEl("ekw", "zakl", k[1]) krok(2)
			if el("ekw", function(s) return s.typ == "nrs" and s.id == k[2] end) then wEl("ekw", "nrs", k[2]) krok(4) if el("ekw", function(s) return s.typ == "kup" end) then for _ = 1, 2 do if el("ekw", function(s) return s.typ == "kup" end) then wEl("ekw", "kup") krok(30) end end end end
		end
		table.insert(wyn, `zloto {zl}: strony {Po.otw.rz}/{Po.otw["in"]}`)
	end
	Pa.przelacz("um") krok(14) gdzie_ = "slot5" for _ = 1, 2 do if not Po.slot5 then wEl("um", "slot", 5) krok(20) end end table.insert(wyn, `slot5 {tostring(Po.slot5)}`)
	-- kraftowanie: każda rzecz z Others na każdym rodzaju przedmiotu
	_szyb = true
	local wl = {} for id in Rz.W do table.insert(wl, id) end table.sort(wl)
	local prz = {} for id, d in Rz.B do local t = d.typ or d.slot or d.m or id if not prz[t] or id < prz[t] then prz[t] = id end end
	local lp = {} for _, id in prz do table.insert(lp, id) end table.sort(lp)
	local zrob, zmian = 0, 0
	for wi, w in wl do
		for pi, p in lp do
			if (pi + wi) % 2 == 0 and os.clock() - pocz < 40 then
				gdzie_ = `kraft {w} na {p}`
				table.clear(Po.plecak) table.clear(Po.inne)
				local jak = w == "igla" and 3 or w == "kosc" and 2 or w == "wl1" and 1 or w == "wl2" and 2 or w == "wl3" and 3 or 2
				local it = Rz.nowy(p, jak) Po.plecak[1] = it Po.inne[1] = Rz.nowy(w) Po.inne[1].ile = 3 Po.wersja += 1 kot.zl = 90000
				if not PAN.ekw.otw then Pa.przelacz("ekw") end krok(12)
				wEl("ekw", "zakl", "in") krok(2) wEl("ekw", "nrs", 1) krok(2) local przed = #it.bon .. tostring(it.chaos) .. tostring(it.tecz) .. (it.bon[1] and tostring(it.bon[1].v or it.bon[1][2]) or "")
				wEl("ekw", "in", 1, true) krok(4)
				if el("ekw", function(s) return s.typ == "pl" and s.id == 1 end) and PAN.ekw.wyb and #PAN.ekw.wyb.lista > 0 then wEl("ekw", "pl", 1) krok(4) if el("ekw", function(s) return s.typ == "ul" end) then wEl("ekw", "ul", 1) end krok(330) zrob += 1
					if przed ~= #it.bon .. tostring(it.chaos) .. tostring(it.tecz) .. (it.bon[1] and tostring(it.bon[1].v or it.bon[1][2]) or "") then zmian += 1 end end
				if PAN.ekw.otw then Pa.przelacz("ekw") end krok(12)
			end
		end
	end
	table.insert(wyn, `kraft {zrob} razy, zmienil przedmiot {zmian}, rodzaje {#wl}x{#lp}`)
end
_szyb = false krok(2)
local w = {} for k, v in BL do table.insert(w, k .. " @ " .. v) end
dane_ = `BLEDY {ileB} | klatek {kl_} | {table.concat(wyn, " ; ")} | zle {#zle}: {table.concat(zle, ", "):sub(1, 700)} | {table.concat(w, " ### ")}`
kl(0, 0, O.FW, O.FH)
return gotowe(1)
