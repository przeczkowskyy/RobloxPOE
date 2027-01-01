-- tłok: wszyscy z mapy naraz wokół kotka, do tego łup na ziemi; mierzy czas klatki. MAPY = lista map (bez tego zlom3)
local wyb = WS:GetAttribute("Mapy") or "zlom3"
trybProbny()
-- PROF: ile ms na klatkę zabiera każda funkcja modułów (czas własny, bez wywołanych funkcji innych modułów)
local CZ, STOS, KTO = {}, {}, {}
if WS:GetAttribute("Prof") ~= false then
	for _, m in X:GetChildren() do if m:IsA("ModuleScript") then local ok, t = pcall(require, m) if ok and type(t) == "table" and not KTO[t] then KTO[t] = m.Name end end end
	for t, n in KTO do for k, f in t do if type(f) == "function" and type(k) == "string" and not table.isfrozen(t) then
		local kl = n .. "." .. k CZ[kl] = { 0, 0 }
		local q = CZ[kl]
		t[k] = function(...)
			local d = #STOS + 1 STOS[d] = 0
			local a = os.clock()
			local w = table.pack(f(...))
			local c = os.clock() - a
			q[1] += c - STOS[d] q[2] += 1 STOS[d] = nil if d > 1 then STOS[d - 1] += c end
			return table.unpack(w, 1, w.n)
		end
	end end end
end
for n in wyb:gmatch("%S+") do
	przenies(n) Mi.wszedl() czasu(.5)
	local x0, y0 = kot.x, kot.y
	-- środek największego pokoju: tam, gdzie dookoła stoi najwięcej potworów
	local naj, bx, by = -1, x0, y0
	for _, w in wrogowie do if w.bt and not w.bt.boss then local s = 0 for _, v in wrogowie do if (v.x - w.x) ^ 2 + (v.y - w.y) ^ 2 < 150 then s += 1 end end if s > naj then naj, bx, by = s, w.x, w.y end end end
	kot.x, kot.y = wolne(bx, by) kot.camx = nil
	local ile = 0
	for _, w in wrogowie do if w.bt and not w.bt.boss and not w.bt.stoi and w.hp > 0 and ile < 60 then ile += 1 local a, r = ile * 2.4, 3 + ile * .14 w.x, w.y = wolne(kot.x + math.cos(a) * r, kot.y + math.sin(a) * r) w.dx, w.dy, w.zly = w.x, w.y, true w.hp, w.mhp = 1e7, 1e7 end end
	for i = 1, 30 do Lu.upusc(Rz.los(6, 0), kot.x + math.cos(i) * (2 + i * .2), kot.y + math.sin(i) * (2 + i * .2)) end
	kot.zz = 0
	for _ = 1, 60 do kot.hp, kot.mhp = 1e6, 1e6 czasu(1 / 60) end
	local t, maks, N, L_ = 0, 0, 240, {}
	for _, q in CZ do q[1], q[2] = 0, 0 end
	for i = 1, N do
		kot.hp = 1e6 if i % 20 == 0 then atakuj() end
		local a = os.clock() _krok(1 / 60) local d = (os.clock() - a) * 1000 t += d maks = math.max(maks, d) table.insert(L_, d)
	end
	table.sort(L_)
	dane_ ..= ("%s: potworow %d, srednio %.1f ms, 95%% %.1f, najdluzsza %.1f\n"):format(n, ile, t / N, L_[math.floor(N * .95)], maks)
	local p, suma = {}, 0 for k, q in CZ do table.insert(p, { k, q[1] * 1000 / N, q[2] / N }) suma += q[1] * 1000 / N end table.sort(p, function(a, b) return a[2] > b[2] end)
	if suma > 0 then dane_ ..= ("  reszta (init) %.2f; "):format(t / N - suma) for i = 1, 26 do dane_ ..= ("%s %.2f (%.0f), "):format(p[i][1], p[i][2], p[i][3]) end dane_ ..= "\n" end
	kl()
end
return gotowe(1)
