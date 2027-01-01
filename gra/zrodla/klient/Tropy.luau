--!native
--!optimize 2
-- Tropy: ślady łapek po ucieczce Grimalkina z psem. Po ostatnim bossie strefy prowadzą z areny do wyjścia, a potem w bazie od wejścia do bramy z mapą, aż gracz ruszy dalej.
-- Zielone odciski są kocie, złote obok psie (tak samo jak w komiksach); z każdą strefą psie są większe. Jasna fala biegnie w stronę, w którą trzeba iść.
local O = require(script.Parent.Obraz)
local Mi, Ka, Sf, Dr = require(script.Parent.Miejsca), require(script.Parent.Kampania), require(script.Parent.Strefy), require(script.Parent.Drobiazgi)
local PAL = require(script.Parent.Paleta)
local floor, sqrt, atan2, deg = math.floor, math.sqrt, math.atan2, math.deg
local Tr = { czeka = nil } -- czeka() = komiks, na który gracz zasłużył (Samouczek.luau); jest = nil, gdy mag nie ucieka
local PIES = { 1.6, 1.9, 2.3, 2.7, 3.1, 3.1 } -- jak duża jest psia łapka w kolejnych strefach
local G = nil
function Tr.start(x) G = x end
-- droga po wolnych miejscach: najpierw fala co jeden klocek, potem prostowanie zakrętów
local function droga(x0, y0, x1, y1)
	local function k(i, j) return (j + 100) * 400 + i + 100 end
	local a, b, ci, cj = floor(x0 + .5), floor(y0 + .5), floor(x1 + .5), floor(y1 + .5)
	local skad, kol, n = { [k(a, b)] = 0 }, { { a, b } }, 1
	local cel = nil
	while kol[n] and n < 9000 do
		local e = kol[n] n += 1
		if math.abs(e[1] - ci) <= 1 and math.abs(e[2] - cj) <= 1 then cel = e break end
		for _, r in { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } } do
			local i, j = e[1] + r[1], e[2] + r[2]
			if not skad[k(i, j)] and math.abs(i) < 85 and math.abs(j) < 85 and not G.zajete(i, j) then skad[k(i, j)] = e table.insert(kol, { i, j }) end
		end
	end
	if not cel then return nil end
	local l = {}
	local e = cel
	while e ~= 0 and e do table.insert(l, 1, e) e = skad[k(e[1], e[2])] end
	local w, i = { l[1] }, 1
	while i < #l do
		local d = i + 1
		for q = math.min(#l, i + 24), i + 2, -1 do if G.prosto(l[i][1], l[i][2], l[q][1], l[q][2]) then d = q break end end
		table.insert(w, l[d]) i = d
	end
	return w
end
-- odciski wzdłuż drogi, dopisane do listy rzeczy planszy; zwraca dopisane
function Tr.poloz(lista, id, x0, y0, x1, y1, pies)
	local w, nowe = droga(x0, y0, x1, y1), {}
	if not w then return nowe end
	local zap, i = .6, 0
	for s = 1, #w - 1 do
		local a, b = w[s], w[s + 1]
		local dx, dy = b[1] - a[1], b[2] - a[2]
		local dl = sqrt(dx * dx + dy * dy)
		if dl < .01 then continue end
		dx /= dl dy /= dl
		local r = floor((deg(atan2(dx, -dy)) % 360) / 22.5 + .5) % 16
		local t = zap
		while t < dl and i < 60 do
			i += 1
			local psi = i % 2 == 0
			local bok = (psi and .8 or -.7) + (i % 4 < 2 and .25 or -.25)
			local nr, kl = i, psi and pies or nil
			local o = { id = `{id}{i}`, ozd = true, trop = true, x = a[1] + dx * t - dy * bok, y = a[2] + dy * t + dx * bok, z = 0, q = 0, rys = function(cz) return Dr.lapka(kl, r, (cz * 8 - nr) % 20 < 2.5) end }
			table.insert(nowe, o) table.insert(lista, o)
			t += 1.15
		end
		zap = t - dl
	end
	return nowe
end
local UCIEKL = {
	las = { "GRIMALKIN GOT AWAY!", "follow the paw prints, then tell Grandpa Mog" }, pustynia = { "GRIMALKIN GOT AWAY!", "follow the paw prints, then tell Grandpa Mog" },
	brama = { "THE GATE SWALLOWED THEM!", "go back and tell Grandpa Mog" }, ruiny = { "GRIMALKIN GOT AWAY AGAIN!", "follow the paw prints, then tell Grandpa Mog" },
	pieklo = { "CERBERUS IS LOOSE!", "go back and tell Grandpa Mog" }, koniec = { "PICKLE IS SAVED!", "go home and tell Grandpa Mog" },
}
-- główny boss strefy padł: co dalej mówi napis, a drogę do wyjścia pokazują ślady
function Ka.poFinale(n, x, y, x1, y1)
	local q = Tr.czeka and Tr.czeka()
	if not q or not UCIEKL[q.id] then return end
	local e = UCIEKL[q.id]
	Ka.potem(e[1], e[2], O.c(q.id == "koniec" and PAL.zielj or PAL.fioletj))
	if q.id ~= "koniec" and x1 then
		for _, o in Tr.poloz(Ka.rzeczy(n), "trop" .. n, x, y, x1, y1, PIES[Sf.strefa(n)]) do local i, j = Ka.kratka(n, o.x, o.y) o.q = j * 1000 + i end
	end
end
-- w bazie: od wejścia do bramy z mapą
local byl, sa = nil, {}
function Tr.krok()
	local n = O.gdzie
	local q = Sf.wBazie(n) and Tr.czeka and Tr.czeka()
	local kl = `{n} {q and q.id}`
	if byl == kl then return end
	byl = kl
	if sa[n] then for _, o in sa[n] do o.nie = not q or q.id == "koniec" end end
	if not q or q.id == "koniec" or sa[n] or not Mi.OB[n] then return end
	for _, o in Mi.OB[n] do if o.okno == "mapa" and o.st then local s = Mi.START[n] sa[n] = Tr.poloz(Mi.OB[n], "trop", s[1], s[2], o.st[1], o.st[2], PIES[Sf.strefa(n)]) return end end
end
return Tr
