-- Głosy lasu: czym odzywa się każdy potwór i boss. Moduł patrzy, co przeciwnik zaczyna robić (w.stan), i gra jego własne nagranie; uderzenia i wybuchy grają dalej z plików krain.
-- Same nagrania są w Dzwieki.luau (nazwy na g_). Wpis: { dźwięk, głośność, wysokość }
local Gl = {}
local g = Random.new()
local kot, wrogowie, dzwiek = nil, nil, nil
-- zwykłe potwory: cz = odzywa się od czasu do czasu, at = zaczyna atak (i niżej, gdy pada); st = osobny dźwięk dla wybranego ataku
local P = {
	l1pszczola = { cz = { "g_pszczola", .5, 1 }, at = { "g_pszczola", .9, 1.3 } }, l1ul = { cz = { "g_ul", .6, .9 }, at = { "g_ul", 1, 1.1 } },
	l1zajac = { at = { "g_mysz", .8, 1.2 } }, l1suslik = { cz = { "g_szczur", .4, 1.2 }, at = { "g_szczur", .8, 1.1 } }, l1swierszcz = { cz = { "g_nozki", .7, 1 }, at = { "g_skrzypce", .7, 1.6 } },
	l1baran = { cz = { "g_owca", .5, 1 }, at = { "g_owca", 1, .8 } }, l1skunks = { cz = { "g_borsuk", .4, 1.4 }, at = { "g_borsuk", .8, 1.3 } }, l1kukla = { at = { "g_sloma", .6, 1.2 } },
	l2kijanka = { cz = { "g_zaba", .4, 1.6 }, at = { "g_zaba", .7, 1.7 } }, l2komar = { cz = { "g_owad", .5, 1.6 }, at = { "g_owad", .9, 1.8 } }, l2zaba = { cz = { "g_zaba", .6, .85 }, at = { "g_zaba", 1, .7 } },
	l2waz = { cz = { "g_grzechot", .6, 1 }, at = { "g_syk", .9, 1 } }, l2kloda = { at = { "g_aligator", .9, 1 } }, l2mul = { cz = { "g_brzuch", .5, .8 }, at = { "g_brzuch", .9, .7 } }, l2skrzek = { cz = { "g_babelki", .7, .8 }, at = { "g_babelki", 1, .7 } },
	l3wilk = { cz = { "g_wilk", .5, 1 }, at = { "g_wilk", 1, 1.1 }, st = { l3wyje = { "g_wycie", 1, 1 } } }, l3jez = { cz = { "g_borsuk", .4, 1.6 }, at = { "g_borsuk", .8, 1.6 } }, l3pajak = { at = { "g_pajak", .9, 1 } }, l3pajaczek = { at = { "g_pajak", .5, 1.6 } }, l3kokon = { cz = { "g_pajak", .5, .8 }, at = { "g_pajak", .9, .7 } },
	l3borsuk = { cz = { "g_borsuk", .5, .9 }, at = { "g_borsuk", 1, .9 } }, l3mis = { cz = { "g_lew", .5, .9 }, at = { "g_lew", 1.1, .85 } }, l3sowa = { cz = { "g_sowa", .7, 1.1 }, at = { "g_pteroR", .7, 1.4 } },
	l4pufek = { at = { "g_pop", .8, 1.3 } }, l4nornica = { cz = { "g_szczur", .4, 1 }, at = { "g_szczur", .8, .95 } }, l4plujka = { cz = { "g_slina", .5, 1.1 }, at = { "g_slina", .9, 1 } }, l4kret = { cz = { "g_szczur", .5, .7 }, at = { "g_szczur", 1, .65 } },
	l4slimak = { cz = { "g_slina", .5, .7 }, at = { "g_slina", .9, .65 } }, l4cma = { cz = { "g_skrzydelka", .5, 1 }, at = { "g_skrzydelka", .9, .8 } }, l4grzybnia = { cz = { "g_babelki", .7, .7 }, at = { "g_babelki", 1, .6 } }, l4sobowtor = { at = { "g_smiechK", .6, 1.35 } }, l4czarci = { at = { "g_pop", .8, .8 } }, l4czapa = { at = { "g_pop", .9, .55 } },
	l5duch = { at = { "g_wiatr", .6, 1.4 } }, l5dzialo = { cz = { "g_drzewo", .5, 1.2 }, at = { "g_drzewo", .8, 1.3 } }, l5drzewiec = { cz = { "g_drzewo", .6, .8 }, at = { "g_drzewo", 1, .7 } }, l5posag = { at = { "g_kamien", .8, 1.1 } }, l5korzen = { at = { "g_trzask", .8, 1 } },
	l5jelen = { cz = { "g_byk", .4, 1.5 }, at = { "g_byk", .8, 1.4 } }, l5totem = { cz = { "g_goliat", .6, 1 }, at = { "g_goliat", .9, .9 } }, l5totemk = { at = { "g_goliat", .6, 1.3 } },
}
-- bossowie: każdy atak ma swój głos
local B = {
	l1strach = { ryczy = { "g_upior", 1, .8 }, l1kosa = { "g_sloma", 1, .8 }, l1kosb = { "g_sloma", 1, .95 }, l1kosc = { "g_kruk", 1, .7 }, l1zamien = { "g_upior", .8, 1.4 }, l1zciecie = { "g_sloma", 1, .75 }, l1bele = { "g_turla", 1, .9 }, l1rzut = { "g_kruk", 1, .6 }, l1skok = { "g_kruk", 1, .8 }, l1wola = { "g_kruk", 1.2, 1 }, l1wisi = { "g_drzewo", .7, 1.2 }, l1patrzy = { "g_upior", 1.1, 1.25 }, l1grabie = { "g_kruk", .9, 1.2 }, l1drut = { "g_prad", 1, 1 }, oglusz = { "g_drzewo", 1, .9 } },
	l2zolw = { ryczy = { "g_smok", 1.1, .6 }, l2szyja = { "g_aligator", .9, .85 }, l2szyjd = { "g_aligator", 1.1, .6 }, l2zamiata = { "g_syk", 1, .6 }, l2ogon = { "g_aligator", .8, 1.05 }, l2kryje = { "g_kamien", 1, .8 }, l2wir = { "g_turla", 1.1, .7 }, l2trzep = { "g_grzechot", 1.1, .6 }, l2curl = { "g_smok", .8, 1.1 }, l2wabi = { "g_slina", 1.1, .6 }, l2zatrz = { "g_miech", 1, 1 }, l2czka = { "g_zaba", .9, .55 }, l2font = { "g_wieloryb", 1.1, 1.1 }, l2tonie = { "g_babelki", 1.2, .6 }, l2petla = { "g_plusk", 1.1, .5 }, l2nurek = { "g_plusk", 1, .8 }, l2skacze = { "g_plusk", 1.1, .7 }, l2plecy = { "g_smok", .7, 1 } },
	l3hrabia = { ryczy = { "g_smiechM", 1.2, .75 }, l3rozchyla = { "g_lopot", 1.1, .85 }, l3zamyka = { "g_ptero", .9, .85 }, l3krok = { "g_skrzypce", .8, .7 }, l3sunie = { "g_ptero", .7, 1.15 }, l3czai = { "g_sowa", .9, .6 }, skok = { "g_pteroR", .9, .9 }, l3wzlot = { "g_lopot", 1.1, .7 }, celuje = { "g_ptero", .8, .7 }, l3nurek = { "g_pteroR", 1.1, .75 }, l3mnurek = { "g_pteroR", 1.1, .65 }, l3spada = { "g_pteroR", 1.1, .85 }, l3glowa = { "g_zebatka", .9, .8 }, l3zwoluje = { "g_sowa", 1.1, .8 }, l3patrzy = { "g_upior", 1, 1.2 }, l3kasa = { "g_smiechM", 1, .95 }, l3chmara = { "g_smiechM", .9, .65 }, l3cien = { "g_wiatr", .8, .7 }, l3mrok = { "g_dzwon", 1, .8 }, l3dyszy = { "g_sowa", .6, .8 }, l3wbity = { "g_pteroR", .7, 1.3 } },
	l4morel = { ryczy = { "g_smiechK", 1.2, .8 }, l4chlap = { "g_patelnia", 1, .75 }, l4smakuje = { "g_brzuch", 1, 1.2 }, l4rzut = { "g_piskK", 1, .85 }, l4czeka = { "g_piskK", 1.1, 1.25 }, l4nici = { "g_trzask", 1, .75 }, l4slady = { "g_slina", 1, .7 }, l4krag = { "g_smiechK", 1, .95 }, l4pieprz = { "g_trzask", 1, 1.3 }, l4znika = { "g_smiechK", 1, 1.1 }, l4udaje2 = { "g_patelnia", 1.1, .9 }, oglusz = { "g_wdech", 1, 1.1 } },
	l5straz = { ryczy = { "g_lew", 1.3, .6 }, l5budzi = { "g_kamien", 1.2, .6 }, l5pacl = { "g_lew", .7, 1.2 }, l5pacp = { "g_lew", .7, 1.35 }, l5pac = { "g_lew", 1.1, .75 }, l5paci = { "g_kamien", 1, .7 }, l5ogon = { "g_grzechot", 1, .7 }, l5kula = { "g_turla", .9, 1.1 }, l5zadek = { "g_grzechot", .7, 1.2 }, l5susl = { "g_lew", 1.1, .9 }, l5laser = { "g_kamien", .8, 1.5 }, l5mruczy = { "g_goliat", 1, .5 } },
	l5krol = { ryczy = { "g_byk", 1.4, .6 }, l5grabi = { "g_drzewo", .9, .85 }, l5kopyta = { "g_byk", .9, 1.1 }, l5wbity = { "g_trzask", 1, .8 }, l5sloje = { "g_goliat", 1.1, .8 }, l5korzen = { "g_trzask", 1.1, .6 }, l5traby = { "g_wiatr", 1.3, 1.2 }, l5celuje = { "g_kroki", 1.1, 1.1 }, l5szarza = { "g_byk", 1.4, .75 },
		l5otrzep = { "g_drzewopada", 1.1, 1 }, l5modli = { "g_gong", 1, .8 }, l5zieje = { "g_wdech", 1.3, .55 }, l5snieg = { "g_turla", 1.2, .7 }, l5zamiec = { "g_wiatr", 1.3, .7 }, l5oglusz = { "g_byk", .8, 1.2 } },
	l5krol2 = { ryczy = { "g_goliat", 1.4, .75 }, l5pacnij = { "g_miech", .9, 1.3 }, l5nogi = { "g_pajak", 1.1, .6 }, l5mlyn = { "g_zebatka", 1.1, .7 }, l5klebki = { "g_pop", 1.2, .7 }, l5lina = { "g_sidla", 1.1, .7 }, l5pudla = { "karton", 1.2, .7 }, l5uscisk = { "g_goliat", 1.1, 1.1 }, l5tuli = { "g_goliat", 1.3, .9 }, l5mieta = { "g_babelki", 1.1, .7 }, l5laka = { "g_skrzypce", 1, .7 }, l5oglusz = { "g_miech", 1, .6 } },
	-- miasto: Gnaw piszczy nisko i zgrzyta, Big Gloop bulgocze, Król piszczy jeszcze niżej i dzwoni złotem, Brutus warczy
	kopacz = { ryczy = { "g_szczur", 1.2, .6 }, wychodzi = { "g_szczur", 1, .7 }, kdrap = { "g_szczur", .9, .75 }, kwchodzi = { "g_trzask", .8, .8 }, kkrety = { "grzeb", .8, .7 }, kwychodzi = { "g_szczur", 1, .8 }, kkopie = { "g_borsuk", .8, .9 }, kbeczka = { "g_smiechM", .8, 1.7 }, kzgasla = { "g_szczur", .9, 1.35 }, koglusz = { "g_szczur", .7, 1.1 }, kstrop = { "g_szczur", 1, .55 }, klampa = { "g_prad", .5, 1.5 }, kwozek = { "g_piskK", 1.1, 1.5 } },
	szlamkrol = { ryczy = { "g_brzuch", 1.3, .55 }, ghop = { "g_babelki", .4, .8 }, gjojo = { "g_slina", .9, .7 }, ggulp = { "g_babelki", 1.2, .5 }, gsplit = { "g_plusk", 1, .7 }, gplacek = { "g_brzuch", .9, 1.1 }, gplask = { "g_slina", .5, .55 }, gpluj = { "g_wdech", .9, .7 }, gwdech = { "g_miech", 1.3, .5 }, gbanki = { "g_babelki", 1.1, 1.2 }, gpaczki = { "g_plusk", .8, .8 } },
	krol = { ryczy = { "g_szczur", 1.4, .42 }, rwidel = { "rzmiecz", .9, .75 }, rplaszcz = { "szmata", 1.3, .7 }, rser = { "g_gong", 1, .8 }, rcel = { "g_smiechM", .9, 1.3 }, rjazda = { "g_turla", 1, 1.2 }, roglusz = { "g_mysz", .9, .9 }, rstos = { "g_mysz", 1.2, .8 }, rlapka = { "g_smiechM", .8, 1.5 } },
	racco = { ryczy = { "g_borsuk", 1.3, 1.25 }, rplecy = { "g_borsuk", .7, 1.7 }, rkosci = { "g_grzechot", .9, 1.5 }, rswiatla = { "g_smiechK", 1, 1.15 }, rwryty = { "g_piskK", 1, .7 }, rgazety = { "g_borsuk", .8, 1.5 }, rpokrywy = { "g_borsuk", .9, 1.4 }, rprasy = { "g_smiechK", 1, .9 } },
	magnus = { ryczy = { "g_zebatka", 1.3, .5 }, mwir = { "g_zebatka", 1.1, .75 }, mpole = { "g_wdech", 1.2, .5 }, mrzut = { "g_miech", 1, .7 }, mwahadlo = { "g_miech", .9, .6 }, morbit = { "g_zebatka", 1.2, .6 } },
	brutus = { ryczy = { "g_wycie", 1.2, .7 }, bgryz = { "g_wilk", .9, .7 }, bszarpie = { "g_borsuk", 1.2, .5 }, sklad = { "g_wilk", 1, .55 }, bziaje = { "g_borsuk", .7, 1.1 }, blancuch = { "rzmetal", 1.3, .6 }, baport = { "g_wilk", 1, 1.15 }, bbieg = { "g_kroki", 1, 1.2 }, skok = { "g_wilk", 1.1, .9 }, szczeka = { "g_borsuk", .8, .8 }, bchrup = { "g_trzask", .8, 1.2 }, botrzep = { "g_lopot", .9, .6 }, bsmycz = { "rzmetal", 1.1, .9 }, buwiaz = { "g_wilk", .9, 1.35 }, bpies = { "g_wilk", .9, 1.3 } },
}
-- bossowie muzeum: zbroja brzęczy i zgrzyta, faraon syczy i wieje piaskiem, T-Rex skrzeczy i klekocze, a złożony na nowo dudni duchami
B.clanks = { ryczy = { "g_zebatka", 1.1, .7 }, ckskok = { "bron", .8, 1.1 }, ckskokd = { "bron", .8, 1.4 }, ckduel = { "g_zebatka", 1, 1.3 }, ckgora = { "g_zebatka", 1, .85 }, ckblok = { "blokd", .8, 1.4 }, ckkontra = { "rzmetal", 1.2, 1.4 }, ckdosiad = { "g_byk", .7, 1.9 }, ckkon = { "g_kroki", 1.2, 1.5 }, ckrozpad = { "g_patelnia", 1.1, .8 }, ckskl = { "rzmetal", 1.3, .9 }, oglusz = { "g_patelnia", .8, 1.3 } }
B.faraon = { ryczy = { "g_upior", 1.1, 1.2 }, frhak = { "g_syk", 1.1, .8 }, frklask = { "szmata", 1.2, .6 }, frbicz = { "g_grzechot", 1.1, .8 }, frklatwa = { "g_syk", 1, .6 }, frszar = { "g_wdech", 1.2, .7 }, frstoj = { "g_gong", 1, .8 }, frrzeki = { "g_wiatr", 1.3, .6 }, frbiegt = { "szmata", 1, 1.3 }, frpedzi = { "g_upior", 1, 1.5 }, frspi = { "g_wdech", .7, .5 }, oglusz = { "g_upior", .6, 1.5 } }
B.trex = { ryczy = { "g_pteroR", 1.4, .5 }, rxlapki = { "g_ptero", .9, .8 }, rxwola = { "g_pteroR", 1, .7 }, rxpluje = { "g_ptero", 1, .55 }, rxklej = { "g_ptero", 1.1, 1.3 }, rxglowa = { "g_ptero", 1.2, .55 }, rxbezg = { "g_nozki", 1.3, .7 }, rxosc = { "g_trzask", 1.2, .8 }, rxsterta = { "g_nozki", 1.2, .5 }, ogon = { "g_ptero", .8, .85 }, oglusz = { "g_ptero", .7, 1.3 } }
B.trex2 = { ryczy = { "g_smok", 1.4, .85 }, r2zadlo = { "g_owad", 1, .5 }, r2wbity = { "g_trzask", 1, .6 }, r2szczyp = { "g_nozki", 1.4, .8 }, r2meteor = { "g_wieloryb", 1.4, .7 }, r2oddech = { "g_miech", 1.3, .5 }, r2ksylo = { "g_smok", .9, 1.2 }, r2waz = { "g_grzechot", 1.3, .6 }, oglusz = { "g_smok", .8, 1.3 } }
B.l3hrabia.scena, B.l4morel.scena, B.l1strach.scena = { "g_sowa", 1, .6 }, { "g_babelki", 1, .6 }, { "g_drzewo", 1, .8 }
-- pustynia: głosy leżą w plikach krain (GLOSY)
do
	local Las = require(script.Parent.Las)
	for _, n in Las.N do local q = Las.L[n].GLOSY if q then for k, v in q.P or {} do P[k] = v end for k, v in q.B or {} do B[k] = v end end end
end
Gl.P, Gl.B = P, B
local SPOKOJ = { stoi = true, idzie = true, oglusz = true, odp = true }
function Gl.start(x) kot, wrogowie, dzwiek = x.kot, x.wrogowie, x.dzwiek end
local glo = 0 -- za ile sekund ktoś znów może się odezwać sam z siebie
local function graj(q, w, d, k, wys) return dzwiek(q[1], q[2] * math.max(0, 1 - d / 26) * (k or 1), q[3] * (wys or 1), .12) end
function Gl.krok(dt)
	glo -= dt
	for _, w in wrogowie do
		local b, p = B[w.typ], P[w.typ]
		if not b and not p then continue end
		local st, by = w.stan or "stoi", w.glS
		if w.hp <= 0 then
			if by and by ~= "padl" then
				w.glS = "padl"
				local d = math.sqrt((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2)
				if d < 22 then if b and b.ryczy then graj(b.ryczy, w, d, 1, .8) elseif p and p.at then graj(p.at, w, d, .7, .75) end end
			end
			continue
		end
		if w.ukr or w.czeka and st ~= "scena" then w.glS = st continue end
		-- ten sam atak drugi raz pod rząd poznaje się po tym, że jego zegar ruszył od nowa
		local t = w.t or 0
		local nowy = st ~= by or b and t < (w.glT or 0) - .4
		w.glS, w.glT, w.glP = st, t, (w.glP or g:NextNumber(1, 9)) - dt
		if nowy and by then
			local d = math.sqrt((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2)
			if d < 24 then
				if b then if b[st] then graj(b[st], w, d) end
				elseif p.st and p.st[st] then graj(p.st[st], w, d)
				elseif p.at and not SPOKOJ[st] and (SPOKOJ[by] or by == "padl") then graj(p.at, w, d, .8) end
			end
		elseif p and p.cz and w.glP <= 0 then
			w.glP = g:NextNumber(5, 12)
			local d = math.sqrt((w.x - kot.x) ^ 2 + (w.y - kot.y) ^ 2)
			if d < 15 and glo <= 0 then glo = .9 graj(p.cz, w, d, .7) end
		end
	end
end
return Gl
