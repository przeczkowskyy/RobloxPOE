--!native
--!optimize 2
-- Zejscia: dziury do podziemi, zguby w podziemiach i wielka brama. Stoją tylko w krainach, które mają w układzie te znaki (pustynia).
-- Znaki: D dziura i U drabina z powrotem (druga para: d i u), Z zguba, G kratki bramy. Podziemie leży na tej samej planszy, daleko od reszty: na dole widać tylko je, a z góry nie widać go wcale.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Las, Mi, Sc = require(script.Parent.Las), require(script.Parent.Miejsca), require(script.Parent.Scenka)
local Zj = { ZN = { D = true, U = true, d = true, u = true, Z = true, G = true } }
local PARA = { D = "U", U = "D", d = "u", u = "d" }
local floor, abs = math.floor, math.abs
local c = O.c
local g = Random.new()
local K, G = nil, nil -- co daje Kampania: G, Ka, gdzie, srodek, kratka, znak, zastaw, pam, napis
function Zj.start(x) K = x G = x.G end

-- ---------- które pomieszczenia są pod ziemią ----------
local POD = {} -- [kraina] = { nr = { [pomieszczenie] = znak drabiny }, odk = widoczne kratki }
-- zalewa od drabiny po kratkach podłogi; dziura i drabina nie są sąsiadami, więc zalanie zostaje na dole
local function zbadaj(n)
	local q = { nr = {}, ile = 0 }
	for _, z in { "U", "u" } do
		local x, y = K.gdzie(n, z)
		if x then
			local i, j = K.kratka(n, x, y)
			local l, byl, a = { j * 1000 + i }, { [j * 1000 + i] = true }, 1
			while l[a] do
				local p = l[a] a += 1
				local nr = K.Ka.pok(n).nr[p]
				if nr then q.nr[nr] = z q.ile += 1 end
				for _, r in { 1, -1, 1000, -1000 } do local b = p + r if not byl[b] then byl[b] = true local zn = K.znak(n, b % 1000, b // 1000) if zn ~= " " and zn ~= "" then table.insert(l, b) end end end
			end
		end
	end
	POD[n] = q
	O.mgla[n].podz = q.ile > 0 and q.nr or nil
	local od, nr = O.mgla[n].odk, K.Ka.pok(n).nr
	-- odkryte kratki widać tylko na tym piętrze, na którym jest kotek
	q.odk = q.ile > 0 and setmetatable({}, { __index = function(_, k) return od[k] and (q.nr[nr[k] or -1] ~= nil) == (q.jest == true) or nil end }) or od
	return q
end
local BR = {} -- [kraina] = brama
function Zj.zapomnij(n) POD[n], BR[n] = nil, nil end
function Zj.odk(n) local q = POD[n] return q and q.odk or O.mgla[n].odk end
-- czy kratka leży pod ziemią (oddaje znak drabiny)
function Zj.podZiemia(n, k) local q = POD[n] return q and q.nr[K.Ka.pok(n).nr[k] or -1] or nil end
function Zj.naDole(n) local q = POD[n] return q ~= nil and q.jest == true end
-- droga między piętrami prowadzi przez dziurę: skąd kratka a, dokąd kratka b -> miejsce, do którego trzeba najpierw dojść
function Zj.przez(n, a, b)
	local p, r = Zj.podZiemia(n, a), Zj.podZiemia(n, b)
	if p == r then return nil end
	return K.gdzie(n, p or PARA[r])
end

-- ---------- co stoi na planszy ----------
function Zj.znak(n, z, x, y, dod)
	if z == "D" or z == "d" then
		dod({ st = { x, y - 3 }, tab = "CLIMB DOWN", ik = "karton", kol = PAL.pskalac, wz = 2.6, blok = true, dziura = true, rys = function(cz) local f = floor(cz * 3) % 4 return K.pam(`dz{n}{f}`, Las.co(n, "dziura"), f) end,
			gdy = function() local X, Y = K.gdzie(n, PARA[z]) if X then Mi.zejdz(x, y, K.G.wolne(X, Y - 2.4)) end end })
	elseif z == "U" or z == "u" then
		dod({ st = { x, y - 2 }, tab = "CLIMB UP", ik = "dom", kol = PAL.pskalac, wz = 7, blok = true, rys = function(cz) local f = floor(cz * 3) % 4 return K.pam(`wy{n}{f}`, Las.co(n, "wyjscie"), f) end,
			gdy = function() local X, Y = K.gdzie(n, PARA[z]) if X then Mi.wejdzGora(x, y, X, Y, K.G.wolne(X, Y - 3)) end end })
	elseif z == "Z" then
		local st = K.Ka.st
		st.zn = type(st.zn) == "table" and st.zn or {}
		if st.zn[n] then return end
		local zg = Las.co(n, "ZNAJ")
		dod({ st = { x, y - .6 }, wez = true, tab = zg.n, ik = "zadanie", kol = PAL.zloto, wz = 2.4, rys = function(cz) local f = floor(cz * 4) % 4 return K.pam(`zg{n}{f}`, zg.rys, f) end, gdy = function(o)
			st.zn[n] = true o.nie = true K.Ka.wersja += 1
			G.dzwiek("wez") G.dzwiek("poziom", .7, 1.25) G.krag(x, y, 3, .5) G.wstrzas(3)
			for _ = 1, 26 do G.kostka(x, y, 1, ({ PAL.zloto, PAL.blyskj, PAL.papier })[g:NextInteger(1, 3)], 5) end
			local ile = 0 for _ in st.zn do ile += 1 end
			K.Ka.baner("RELIC FOUND!", `{zg.n}  {ile} of 5`, c(PAL.zloto))
			local nr = K.Ka.POZ[n].nr
			G.daj(nr * 150, nr * 90) K.napis(`+{nr * 150} GOLD  +{nr * 90} EXP`, c(PAL.zloto))
		end })
	elseif z == "G" then
		local b = BR[n]
		if not b then b = { kr = {} } BR[n] = b end
		local i, j = K.kratka(n, x, y)
		b.kr[j * 1000 + i] = { x, y }
	end
end
-- po przejrzeniu całego układu: brama jest jednym obiektem na środku swoich kratek
function Zj.koniec(n, l)
	if Las.L[n] and Las.L[n].UKLAD then zbadaj(n) end
	local b = BR[n]
	if not b or b.o then return end
	local op = Las.co(n, "BRAMA") or { tab = "GATE", wz = 4 }
	local x, y, ile, qs = 0, 0, 0, nil
	for _, p in b.kr do x += p[1] y += p[2] ile += 1 end
	x /= ile y /= ile
	local ns, no = 1e9, nil
	for q, p in b.kr do local d = abs(p[1] - x) + abs(p[2] - y) if d < ns then ns, no = d, q end end
	qs = no
	local st = op.st or { 0, -3 }
	local o = { id = "brama" .. n, x = x, y = y, z = 0, q = qs, brama = true, kr = b.kr, st = { x + st[1], y + st[2] }, tab = op.tab, ik = op.ik or "zadanie", kol = op.kol or PAL.zlotoc, wz = op.wz or 6, rys = op.rys or false }
	local B = { st = K.Ka.st, G = G, o = o, x = x, y = y, napis = K.napis, baner = K.Ka.baner, scena = Sc.wlasna, n = n }
	function B.otworz(cicho)
		if o.otw then return end
		o.otw = true
		for _, p in b.kr do K.zastaw({ drzwi = { floor((p[1] + 85) * 2) - 4, floor((p[2] + 85) * 2) - 4 } }, 0) end
		K.Ka.murow = (K.Ka.murow or 0) + 1 K.Ka.krat = nil K.Ka.wersjaM = (K.Ka.wersjaM or 0) + 1
		if op.zostaje then o.tab = nil else o.nie = true end
		if not cicho and G.slij then G.slij("mur", o.id) end
	end
	o.B = B
	o.gdy = op.gdy and function(q) op.gdy(q, B) end or function() end
	for _, p in b.kr do K.zastaw({ drzwi = { floor((p[1] + 85) * 2) - 4, floor((p[2] + 85) * 2) - 4 } }, 2) end
	b.o = o
	if op.start then op.start(o, B) end
	table.insert(l, o)
end
-- czy na tej kratce stoi zamknięta brama
function Zj.brama(n, q) local b = BR[n] return b ~= nil and b.o ~= nil and not b.o.otw and b.kr[q] ~= nil end
function Zj.ukryte(n, k) local b = BR[n] if b and b.o and not b.o.otw then for q in b.kr do if K.Ka.pok(n).nr[q] == k then return true end end end return false end
function Zj.zdalnie(n, id) local b = BR[n] if b and b.o and b.o.id == id then b.o.B.otworz(true) end end
function Zj.stan(n) local b = BR[n] return b and b.o and b.o.otw and b.o.id or nil end
-- po powrocie na planszę kolizje bramy są już wpisane; tu tylko piętro
function Zj.krok(n, q)
	local p = POD[n]
	if not p or p.ile == 0 or not K.Ka.pok(n).nr[q] then return end
	local jest = Zj.podZiemia(n, q) ~= nil
	if jest ~= (p.jest == true) then p.jest = jest K.Ka.wersjaM = (K.Ka.wersjaM or 0) + 1 end
	O.podZiemia(jest)
end
return Zj
