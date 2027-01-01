-- ataki na całą salę: na brzegu boli, na łapce nie, a z prawie każdego miejsca da się dobiec
local Ka_ = require(X.Kampania)
trybProbny() czasu(.3) _szyb = true kot.lvl = 60 Po.licz()
local CZESC, ILE = 2, 3 -- sale podzielone na trzy pliki, żeby szły naraz
local L = {}
for _, n in { "zlom3", "zlom2" } do table.insert(L, n) end
for _, p in { "las", "pus", "sre", "azt", "pie" } do for i = 1, 5 do for _, q in { "p1", "p2", "" } do table.insert(L, p .. i .. q) end end end
local zle, sal, suma, zdaz = {}, 0, 0, 0
local V = 7.5 -- zwykły bieg kotka
for nr, lv in L do
	if nr % ILE ~= CZESC - 1 then continue end
	przenies(lv) Mi.wszedl() czasu(.1)
	local b = nil for _, w in wrogowie do if w.bt and w.bt.boss then b = w end end
	if not b then continue end
	for i = #wrogowie, 1, -1 do if wrogowie[i] ~= b then table.remove(wrogowie, i) end end
	local s = Be.sala()
	if not s then table.insert(zle, lv .. " brak sali") continue end
	sal += 1
	local function proba(x, y)
		Be.czysc() b.czeka = true kot.hp, kot.niet, kot.zz, kot.anim = kot.mhp, 0, 0, "stoi" kot.x, kot.y = x, y
		local f = Be.fala(b.x, b.y, 2, 16, 8.5, 25, b) Be.krok(.01)
		local q = Be.lapki[1]
		local hp, traf = kot.hp, false
		-- liczy się to, czy fala trafia i czy łapka ją zatrzymuje, a nie tarcza albo unik kotka
		for _ = 1, 400 do kot.x, kot.y, kot.niet = x, y, 0 Be.krok(1 / 60) if f.traf and not Be.naLapce() then traf = true end if #Be.fale == 0 then break end end
		return f, q, traf, kot.hp < hp
	end
	-- najdalszy punkt sali = brzeg
	local da, nd = nil, -1 for _, p in s.p do local d = (p.x - b.x) ^ 2 + (p.y - b.y) ^ 2 if d > nd then da, nd = p, d end end
	local f, q, bol = proba(da.x, da.y)
	local naL = false
	if q then for _, p in q.l do if (da.x - p.x) ^ 2 + (da.y - p.y) ^ 2 < 4.5 then naL = true end end end
	if not q or #q.l < 3 then table.insert(zle, `{lv} łapek {q and #q.l or 0} wol {#s.wol}`) continue end
	if not bol and not naL then table.insert(zle, lv .. " brzeg nie boli") end
	local _, _, _, bol2 = proba(q.l[1].x + .8, q.l[1].y) if bol2 then table.insert(zle, lv .. " łapka boli") end
	local ok = 0
	for _, p in s.p do
		local naj = 1e9 for _, o in q.l do naj = math.min(naj, math.sqrt((o.x - p.x) ^ 2 + (o.y - p.y) ^ 2)) end
		-- fala dogania uciekającego albo mija go po drodze: liczymy, kiedy dojdzie do łapki i do miejsca startu
		local t = .25 + math.max(0, naj - 1.9) / V
		local d0 = math.sqrt((p.x - b.x) ^ 2 + (p.y - b.y) ^ 2)
		if t < .6 + math.max(0, d0 - 2) / 8.5 or t < .6 + math.max(0, d0 + naj - 4) / 8.5 * .8 then ok += 1 end
	end
	suma += #s.p zdaz += ok
	dane_ ..= ("%s:%d/%d%% "):format(lv, #q.l, ok / #s.p * 100)
end
Be.czysc()
dane_ ..= ("\nsal %d, zdąży %d%% miejsc; %s"):format(sal, zdaz / suma * 100, #zle == 0 and "OK" or "ZLE: " .. table.concat(zle, ", "))
_szyb = false kl(0, 0, 40, 40) return gotowe(1)
