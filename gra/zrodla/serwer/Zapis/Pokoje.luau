-- Pokoje: kto z kim jest w jednym miejscu i kto liczy tam potwory (gospodarz). Serwer tylko przekazuje wiadomości i pilnuje, kto co może wysłać.
-- Moduł nie zna Robloxa: dostaje funkcje wyślij, klatka, id, nazwa i czas, więc sucho/razem.mjs (testy/razem.luau) puszcza przez niego dwie gry naraz.
local P = { MAKS = 4 }
local POLA = 32 -- ile pól najwyżej ma jedna wiadomość (najdłuższy jest pocisk: 24)
local CISZA = 3 -- po tylu sekundach ciszy gospodarza potwory przejmuje kto inny (telefon w kieszeni, zawieszona gra)
-- kto może wysłać daną wiadomość: gospodarz do gości, gość do gospodarza, każdy do wszystkich
local OD_GOSP = { zeg = true, sk = true, fz = true, czysc = true, n = true, gotowe = true, z = true, o = true, x = true, p = true, s = true, f = true, r = true, k = true, wej = true, b = true, zl = true, d = true, w = true, kr = true, cg = true, zn = true }
local DO_GOSP = { skp = true, c = true, zab = true, lod = true, stun = true, roz = true, bos = true, daj = true, wsk = true, wam = true }
local WSP = { u = true, pok = true, mur = true }
local CZESCI = { prawa = true, lewa = true, helm = true, zbroja = true, spodnie = true, rece = true, buty = true, amulet = true }

local function liczba(v) return type(v) == "number" and v == v and v < 2 ^ 32 and v > -1e9 end -- barwa to liczba prawie do 2^32
-- przepuszcza tylko płaskie listy z liczbami, krótkimi napisami i prawda/fałsz
local function czyste(l, wolno)
	if type(l) ~= "table" or #l < 1 or #l > 90 then return nil end
	local w = {}
	for i = 1, #l do
		local e = l[i]
		if type(e) ~= "table" or type(e[1]) ~= "string" or not wolno(e[1]) or #e > POLA then continue end
		local q = {}
		for j = 1, #e do
			local v = e[j]
			if liczba(v) or type(v) == "boolean" or type(v) == "string" and #v <= 24 then q[j] = v else q = nil break end
		end
		if q then table.insert(w, q) end
	end
	return #w > 0 and w or nil
end
local function czystyWyglad(t)
	local w = {}
	if type(t) == "table" then for k, v in t do if CZESCI[k] and type(v) == "string" and #v <= 20 then w[k] = v end end end
	return w
end

function P.nowy(x)
	local S = { gracze = {}, pokoje = {}, wydane = {} }
	local function sklad(pk)
		for _, p in pk.kto do
			local l = {}
			for _, q in pk.kto do if q ~= p then local d = S.gracze[q] table.insert(l, { id = x.id(q), n = x.nazwa(q), w = d.wyglad, lv = d.lvl }) end end
			x.wyslij(p, "pokoj", S.gracze[p].nr, x.id(pk.gosp), l)
		end
	end
	-- kto z serwera gdzie teraz jest: wszyscy widzą to na mapie i pod złotem
	local function gdzie()
		local l = {}
		for p, d in S.gracze do if d.pokoj then table.insert(l, { id = x.id(p), n = x.nazwa(p), m = d.miejsce, lv = d.lvl }) end end
		if #l < 2 and not S.bylo then return end
		S.bylo = #l > 1
		for p, d in S.gracze do if d.pokoj then x.wyslij(p, "gdzie", l) end end
	end
	local function wyjdz(p)
		local d = S.gracze[p]
		local pk = d and d.pokoj
		if not pk then return end
		d.pokoj = nil
		table.remove(pk.kto, table.find(pk.kto, p))
		if #pk.kto < 1 then S.pokoje[pk.klucz] = nil return end
		if pk.gosp == p then pk.gosp = pk.kto[1] S.gracze[pk.gosp].ost = x.czas() end
		sklad(pk)
	end
	-- ile wiadomości na sekundę wolno: zapas 60, odnawia się 80 na sekundę, osobno zdarzenia, klatki ruchu i wejścia
	local function wolno(d, k)
		local t = x.czas()
		d[k] = math.min(60, d[k] + math.max(0, t - d["t" .. k]) * 80) d["t" .. k] = t
		if d[k] < 1 then return false end
		d[k] -= 1
		return true
	end
	-- nr = numer wejścia nadany przez gracza: po nim poznaje, że odpowiedź dotyczy miejsca, w którym jeszcze jest
	-- ziarno losowej mapy: takie, jakie ma pokój, w którym jest jeszcze miejsce; gdy go nie ma, nowe, to samo dla wszystkich, którzy pytają w ciągu pół minuty
	function S.ziarno(p, miejsce)
		local d = S.gracze[p]
		if not d or type(miejsce) ~= "string" or #miejsce > 20 or d.zew < 5 and not wolno(d, "zew") then return end
		d.zew -= 1
		local z, ile = nil, 0
		for _, pk in S.pokoje do if pk.miejsce == miejsce and pk.ziarno and #pk.kto < P.MAKS and #pk.kto > ile then z, ile = pk.ziarno, #pk.kto end end
		if not z then
			local w = S.wydane[miejsce]
			if not w or x.czas() - w.t > 30 or w.ile >= P.MAKS then w = { z = math.random(1, 2 ^ 31 - 2), t = x.czas(), ile = 0 } S.wydane[miejsce] = w end
			w.ile += 1 z = w.z
		end
		x.wyslij(p, "ziarno", miejsce, z, ile)
	end
	-- ziarno = z czego gracz ułożył mapę: razem mogą być tylko ci, którzy mają taką samą
	function S.wejdz(p, nr, miejsce, sam, wyglad, lvl, ziarno)
		if type(miejsce) ~= "string" or #miejsce > 20 or not liczba(nr) then return end
		local d = S.gracze[p] or { zet = 60, zek = 60, zew = 60, tzet = x.czas(), tzek = x.czas(), tzew = x.czas() }
		if d.zew < 5 and not wolno(d, "zew") then return end
		d.zew -= 5 -- przejście między miejscami liczy się za pięć: nikt nie przeskakuje kilkanaście razy na sekundę
		wyjdz(p)
		S.gracze[p] = d
		d.miejsce, d.nr, d.wyglad, d.lvl, d.ost = miejsce, nr, czystyWyglad(wyglad), liczba(lvl) and math.clamp(lvl // 1, 1, 999) or 1, x.czas()
		local kl, pk = nil, nil
		ziarno = liczba(ziarno) and ziarno or nil
		if sam then kl = `{miejsce}/{x.id(p)}`
		else
			-- miasto po odnowie ma w kluczu ziarno: kto wchodzi pierwszy raz, dołącza do tych, którzy już tam są
			if not ziarno then for k, q in S.pokoje do if q.miejsce == miejsce and q.ziarno and #q.kto < P.MAKS then kl, pk = k, q break end end end
			if not pk then for i = 1, 40 do kl = `{miejsce}{ziarno and "#" .. ziarno or ""}~{i}` pk = S.pokoje[kl] if not pk or #pk.kto < P.MAKS then break end end end
		end
		if not pk then pk = { klucz = kl, kto = {}, gosp = p, miejsce = miejsce, ziarno = not sam and ziarno or nil } S.pokoje[kl] = pk end
		table.insert(pk.kto, p)
		d.pokoj = pk
		sklad(pk)
		gdzie()
	end
	function S.wyjdz(p) wyjdz(p) S.gracze[p] = nil gdzie() end
	function S.zdarzenia(p, l, cel)
		local d = S.gracze[p]
		local pk = d and d.pokoj
		if not pk or #pk.kto < 2 or not wolno(d, "zet") then return end
		local gosp = pk.gosp == p
		local wsp = czyste(l, function(k) return WSP[k] or gosp and OD_GOSP[k] end)
		local dog = not gosp and czyste(l, function(k) return DO_GOSP[k] end)
		if dog then x.wyslij(pk.gosp, "zd", x.id(p), dog) end
		if wsp then for _, q in pk.kto do if q ~= p and (cel == nil or x.id(q) == cel) then x.wyslij(q, "zd", x.id(p), wsp) end end end
	end
	function S.klatka(p, b)
		local d = S.gracze[p]
		local pk = d and d.pokoj
		if not pk or typeof(b) ~= "buffer" or buffer.len(b) > 960 or buffer.len(b) < 2 or not wolno(d, "zek") then return end
		d.ost = x.czas()
		if #pk.kto < 2 or buffer.readu8(b, 0) == 2 and pk.gosp ~= p then return end -- potwory pokazuje tylko gospodarz
		for _, q in pk.kto do if q ~= p then x.klatka(q, x.id(p), b) end end
	end
	function S.wyglad(p, w, lvl)
		local d = S.gracze[p]
		if not d or not d.pokoj or not wolno(d, "zet") then return end
		d.wyglad, d.lvl = czystyWyglad(w), liczba(lvl) and math.clamp(lvl // 1, 1, 999) or 1
		for _, q in d.pokoj.kto do if q ~= p then x.wyslij(q, "wyglad", x.id(p), d.wyglad, d.lvl) end end
	end
	-- wołane co sekundę
	function S.pilnuj()
		local t = x.czas()
		for _, pk in S.pokoje do
			if #pk.kto > 1 and t - S.gracze[pk.gosp].ost > CISZA then
				local n, no = nil, t - CISZA
				for _, q in pk.kto do if S.gracze[q].ost > no then n, no = q, S.gracze[q].ost end end
				if n then pk.gosp = n sklad(pk) end
			end
		end
	end
	return S
end
return P
