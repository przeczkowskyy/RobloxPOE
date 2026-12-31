--!native
--!optimize 2
-- Piekło 3, poziom 1: THE GRAND SLIP, rewia na lodzie. Bandy, trybuny pełne pingwinów, kurtyny i reflektory; dróżki to tory dla łyżwiarzy. Gwiazdą jest MADAME PIROUETTE (Pie3p1b.luau).
local PAL = require(script.Parent.Paleta)
local Bo, Rz = require(script.Parent.Pie3p1b), require(script.Parent.Pie3c)
local L = {}
local floor, atan2, pi, abs = math.floor, math.atan2, math.pi, math.abs
L.N, L.MO = "THE GRAND SLIP", 8.6
L.LOSUJ = { gr = { r = 6, p = 5, b = 3, o = 5, s = 4, e = 2, f = 4, g = 2 }, ile = 35, N = 2, staw = 2, jez = 0 }
L.ODC = { PAL.i3zorj, .07, 1.02 }
L.KRAJ = {
	zie = function(x, y, q)
		if q.r then
			-- lodowisko: ciemny, wypolerowany lód w szerokie smugi po maszynie, białe linie boiska, dookoła biała banda
			local r = q.r
			if r > 20 then return q.k == 1 and "i3sni" or "i3snic", 0 elseif r > 19 then return "i3snij", 1 end
			if r > 8.6 and r < 9.5 or r < 1 then return "i3lodj", 1 end
			return floor((q.dx - q.dy) * .7071 / 3.4 + 40) % 2 == 0 and (q.k == 1 and "i3gle" or "i3glec") or q.k == 1 and "i3glej" or "i3gle", 1
		end
		-- tor: gładki lód z białymi brzegami i linią w poprzek co kilka kroków
		if q.sz < 1.7 then return floor(x + y + 400) % 9 == 0 and "i3lodj" or q.k == 1 and "i3glej" or "i3gle", 1 elseif q.sz < 2.4 then return "i3snij", 0 end
		if q.rd and (q.rd < 2.6 or q.rd > 11 and q.rd < 12.2) then return "i3lodj", 1 end
		return L.baza.zmarz(q)
	end,
	sciany = { { "bandaX", 12, 8 }, { "bandaY", 12, 8 }, { "lampa", 13, 12 }, { "reflektor", 11, 11 }, { "kwietnik", 10, 11 }, { "zaspa", 9, 7 }, { "jodla", 8, 9 }, { "balwan", 7, 13 }, { "bryla", 7, 10 }, { "trybuna", 4, 24 }, { "zamro", 5, 16 } },
	luz = { { "trawka", 50, 1.8 }, { "platki", 60, 2 }, { "smuga", 60, 2.2 }, { "roza", 34, 3.4 }, { "lyzwy", 14, 6 }, { "gwiazdka", 20, 5 } },
	arena = { tron = false, tyl = { "kurtyna" }, mur = { { "trybuna", 5 }, { "reflektor", 4 }, { "bandaX", 1 }, { "bandaY", 1 }, { "kwietnik", 3 }, { "lampa", 1 } }, luz = { { "gwiazdka", 8 }, { "platki", 6 } } },
	duza = { tyl = { "kurtyna" }, mur = { { "trybuna", 2 }, { "reflektor", 2 }, { "kwietnik", 2 } }, luz = { { "roza", 12 } } },
	tematy = {
		{ tyl = { "kurtyna" }, mur = { { "reflektor", 3 }, { "kwietnik", 2 } }, luz = { { "roza", 10 } } }, -- mała scena
		{ tyl = { "trybuna" }, mur = { { "bandaX", 2 }, { "bandaY", 2 }, { "trybuna", 1 } }, luz = { { "smuga", 14 } } }, -- lodowisko dla publiczności
		{ mur = { { "skrzynia", 3 }, { "lampa", 1 }, { "sanki", 2 } }, luz = { { "lyzwy", 9 } } }, -- wypożyczalnia łyżew
		{ mur = { { "balwan", 6 }, { "reflektor", 1 } }, luz = { { "platki", 12 } } }, -- chór
		{ mur = { { "zamro", 5 }, { "lampa", 1 } }, luz = { { "okruch", 12 } } },
		{ tyl = { "iglo" }, mur = { { "beczka", 2 }, { "skrzynia", 2 }, { "laska", 2 } }, luz = { { "gwiazdka", 5 } }, pole = "zboze" }, -- bufet z lodami
		{ mur = { { "kwietnik", 6 }, { "lampa", 2 } }, luz = { { "roza", 16 } } }, -- różany ogród
	},
}
L.KTO = {
	r = "i3rozek i3rozek i3rozek", p = "i3balw i3balw", b = "i3mors i3rozek i3rozek", o = "i3nart i3rozek", s = "i3nart i3balw", e = "i3mors i3balw", f = "i3rozek i3balw i3rozek", g = "i3mors i3nart", N = "i3zamr",
}
-- ---------- boss i kot ----------
L.T, L.POC, L.STANY, L.SCENKI, L.SMIERC, L.RU = Bo.T, Bo.POC, Bo.STANY, Bo.SCENKI, Bo.SMIERC, {}
L.BOSS, L.WEJ = "i3prima", "four hundred years of rehearsal"
L.RADA = "Every line she carves will crack, so stand between them. If she skates over a rose, she trips."
function L.start(N) Bo.start(N, L.RU) end
function L.rysuj(w, duszek, czas, r) return Bo.rysuj(w, duszek, czas, r) end
function L.zadania(l, duszek) Bo.zadania(function(k, f, ...) local a = { ... } table.insert(l, function() duszek(k, f, table.unpack(a)) end) end) end
L.krok, L.podloga, L.czysc = Bo.krok, Bo.podloga, Bo.czysc
function L.duszki(dodaj, duszek, czas) L.baza.pyl(dodaj, duszek, czas) Bo.duszki(dodaj, duszek, czas) end
L.MOWA, L.KOT, L.RADAK, L.ZNAJ = Rz.P1.MOWA, Rz.P1.KOT, Rz.P1.RADAK, Rz.Z1
return L
