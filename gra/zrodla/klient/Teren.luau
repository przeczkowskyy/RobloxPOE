--!native
--!optimize 2
-- Teren: duża mapa krainy (klawisz M albo stuknięcie w minimapę). Pokazuje to, co już odkryte; kliknięcie w zapalony drapak przenosi tam kotka.
local PAL = require(script.Parent.Paleta)
local R, O = require(script.Parent.Rysik), require(script.Parent.Obraz)
local Mm = require(script.Parent.Minimapa)
local Dr, Mi = nil, nil -- dopiero po starcie: Miejsca wczytują Panele, a Panele ten plik
require(script.Parent.ZnakiMapy)
local floor, max, min, abs, sin = math.floor, math.max, math.min, math.abs, math.sin
local Te = {}
local c = O.c
local INK, PAP = R.INK, R.PAP
local cMAPC, cMAPJ, cZOL, cZIE, cCZE, cSZ = c(PAL.mapac), c(PAL.mapaj), c(PAL.zloto), c(PAL.zielc), c(PAL.czer), c(PAL.szary)
local H, X, PAN = nil, nil, nil
local function Ka() return require(script.Parent.Kampania) end
function Te.start(h) H = h X = h.X PAN = h.PAN Dr, Mi = require(script.Parent.Drapaki), require(script.Parent.Miejsca) end
function Te.wolno() return Ka().jest(O.gdzie) end
local MX, MY = 8, 30 -- gdzie w oknie zaczyna się mapa
local ob, kl, praca, nrO, klU = nil, nil, nil, 0, nil

function Te.rozloz(p)
	local tel, n = O.FH < 515, O.gdzie
	p.tel = tel
	p.w, p.h = min(980, O.FW - 12), tel and O.FH - 10 or min(620, O.FH - 120)
	p.x, p.y = (O.FW - p.w) // 2, tel and 5 or max(5, (O.FH - 110 - p.h) // 2 + 10)
	p.st = { { typ = "x", x = p.w - 27, y = 5, w = 21, h = 21 } }
	p.cele = {}
	if not Dr or not Te.wolno() then return end
	p.u = Mm.uklad(n, p.w - 2 * MX, p.h - MY - 8 - (tel and 18 or 24), tel)
	local st = Mi.START[n]
	local l = { { x = st[1], y = st[2], akt = true, start = true } }
	for _, o in Dr.lista(n) do if o.akt or O.mgla[n].odk[o.q] then table.insert(l, { x = o.st[1], y = o.st[2], ox = o.x, oy = o.y, akt = o.akt == true, nr = not o.przyB and o.nr or nil, przyB = o.przyB }) end end
	p.cele = l
	for i, e in l do
		local sx, sy = Mm.rzut(p.u, n, e.ox or e.x, e.oy or e.y)
		e.sx, e.sy = sx + MX, sy + MY
		table.insert(p.st, { typ = "drap", id = i, x = e.sx - 21, y = e.sy - 26, w = 42, h = 42 })
	end
end
function Te.klucz() return `{O.gdzie} {Dr and Dr.wersja} {Ka().wersjaM or 0} {Mm.nrU or 0}` end
-- kształt mapy liczy się po kawałku; póki nowy nie jest gotowy, widać poprzedni
function Te.kluczR()
	local p = PAN.teren
	if not Te.wolno() or not p.u then return "" end
	local k = `{p.u.kl} {Ka().wersjaM or 0} {Ka().murow or 0} {Ka().st.mini[O.gdzie]}`
	if kl ~= k then kl = k praca = Mm.ksztalt(p.u, O.gdzie) end
	if praca then
		local t0 = os.clock()
		local got = false
		repeat got = praca.krok(12) until got or os.clock() - t0 > .008
		if got then ob, klU, praca, nrO = praca.ob, p.u.kl, nil, nrO + 1 end
	end
	return `{nrO} {klU == p.u.kl} {Mm.znaki()}`
end
function Te.wcisk(s, prawy)
	if s.typ ~= "drap" then return false end
	if prawy then return true end
	local e = PAN.teren.cele[s.id]
	if not e then return true end
	if e.akt then Dr.jedz(e.x, e.y) else H.nie("WALK UP TO IT FIRST", PAN.teren) end
	return true
end
local function znaczek(x, y, akt, start, nr, tel, przyB)
	local r = tel and 13 or 16
	O.owal(x - r, y - r - 3, 2 * r + 1, 2 * r + 1, 7, akt and PAP or cSZ) O.owal(x - r + 1, y - r - 2, 2 * r - 1, 2 * r - 1, 7, INK) O.owal(x - r + 3, y - r, 2 * r - 5, 2 * r - 5, 5, akt and (start and c(PAL.niebc) or przyB and c(PAL.czerc) or cZIE) or cMAPC)
	O.ikonaSk(O.znakS(start and "mp_dom" or akt and (przyB and "mp_drapb" or "mp_drap") or "mp_drap0"), x, y - 3, tel and 1.5 or 2)
	if nr and akt then O.napisSr(tostring(nr), x + r - 1, y + r - 7, cZOL, 2) end
end
function Te.rys(p)
	local n = O.gdzie
	if not Te.wolno() or not p.u then H.ramka(p.w, p.h, "MAP", PAL.ziel) return end
	local w, h = p.w - 2 * MX, p.h - MY - 8
	H.ramka(p.w, p.h, Ka().POZ[n].n:upper(), PAL.ziel)
	O.pkt(MX - 2, MY - 1, w + 4, h + 3, INK)
	O.wz(MX, MY, w, h, function(q, r) return (q % 16 == 0 and r % 16 == 0 or (q + 8) % 16 == 0 and (r + 8) % 16 == 0) and cMAPJ or cMAPC end)
	if ob and klU == p.u.kl then O.plat(ob, MX, MY) end
	for _, e in Mm.znaczki() do
		if e[1] ~= "mp_drap" and e[1] ~= "mp_drapb" and e[1] ~= "mp_drap0" and e[1] ~= "mp_dom" then
			local x, y = Mm.rzut(p.u, n, e[2], e[3])
			O.ikonaSk(O.znakS(e[1]), x + MX, y + MY - 2, p.tel and 1 or e[1] == "mp_sch" and 1.5 or 2)
		end
	end
	for _, e in p.cele do znaczek(e.sx, e.sy, e.akt, e.start, e.nr, p.tel, e.przyB) end
	-- pasek na dole: co tu można zrobić
	local y, ile, z = p.h - (p.tel and 17 or 21), 0, Dr.lista(n)
	for _, o in z do if o.akt then ile += 1 end end
	O.pkt(MX, y - 9, w, 18, INK)
	O.napisSr(`CHECKPOINTS {ile}/{#z}`, MX + 8, y, cZOL, 2, true)
	O.tekst(ile > 0 and "Pick a lit checkpoint to jump there" or "Walk up to a scratching post to light it", p.w // 2 + 40, y - 6, PAP)
end
function Te.zywe(p, px, py, czas)
	local n = O.gdzie
	if not Te.wolno() or not p.u then return end
	local kot = X.kot
	-- boss, inne koty i sam kotek
	for _, w in Mm.widoczne() do
		if w.bt.boss and w.hp > 0 and (not w.ukr or w.czeka and Ka().widziane(w.x, w.y)) then local x, y = Mm.rzut(p.u, n, w.x, w.y) O.ikonaSk(O.znakS("mp_boss"), px + MX + x, py + MY + y - 2, p.tel and 1 or 2) end
	end
	Mm.inne(p.u, n, px + MX, py + MY)
	Mm.kotek(p.u, n, px + MX, py + MY, czas, p.tel and 8 or 11)
	for i, e in p.cele do
		if e.akt then
			-- strzałka podskakuje nad miejscami, do których wolno skoczyć
			local x, y = px + e.sx, py + e.sy - (p.tel and 24 or 28) - floor(abs(sin(czas * 3 + i)) * 4)
			for q = 0, 7 do O.pkt(x - 8 + q, y - 8 + q, 17 - 2 * q, 1, INK) end for q = 0, 5 do O.pkt(x - 5 + q, y - 7 + q, 11 - 2 * q, 1, cZOL) end
		end
	end
end
function Te.karta(s, p)
	if s.typ ~= "drap" then return end
	local e = p.cele[s.id]
	if not e then return end
	O.obrys(p.x + s.x, p.y + s.y, s.w, s.h, 2, e.akt and cZOL or cSZ)
	local t = not e.akt and "NOT LIT YET" or e.start and "GO TO THE START" or e.przyB and "GO TO THE BOSS CHECKPOINT" or `GO TO CHECKPOINT {e.nr}`
	local w = O.dlN(t, 2) + 14
	local x, y = math.clamp(p.x + e.sx - w // 2, p.x + 6, p.x + p.w - w - 6), p.y + e.sy + 20
	if y + 22 > p.y + p.h - 28 then y = p.y + e.sy - 60 end
	O.owal(x, y, w, 22, 5, PAP) O.owal(x + 1, y + 1, w - 2, 20, 5, INK) O.napisSr(t, x + w // 2, y + 11, e.akt and PAP or c(PAL.szaryj), 2)
end
return Te
