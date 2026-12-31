-- Dźwięki: nagrania ProSoundEffects z biblioteki Robloxa (darmowe dla gier). { id, od której sekundy, głośność, wysokość, ile sekund grać }
local SoundService, Content = game:GetService("SoundService"), game:GetService("ContentProvider")
local Tween = game:GetService("TweenService")
local D = {}
local g = Random.new()
-- każdy dźwięk to warstwy grane razem; z każdej warstwy losowany jest jeden wariant
local L = {
	ciecie1 = { { { 9126014020, .05, .6, 1 }, { 9126013644, .1, .65, 1 }, { 9126013811, .1, .8, 1 } } },
	ciecie2 = { { { 9126013382, .1, .65, 1.08 }, { 9126013302, .1, 1.2, 1.05 }, { 9119749145, 0, .4, 1.15 } } },
	ciecie3 = { { { 9119749145, 0, .55, .82 } }, { { 9120709477, .19, .6, .9 } } },
	cialo = { { { 9116197520, 0, .7, 1.1 }, { 9116197517, 0, 1.2, 1.1 }, { 9114487369, 0, 1.3, 1.1 } }, { { 9117969584, 0, .16, 1.25 }, { 9117969717, .04, .14, 1.25 } } },
	drewno = { { { 9120808574, 0, .7, 1 }, { 9113581977, .24, .9, .95 }, { 9113582284, .42, .9, .95 } }, { { 9126267420, 0, .7, .95 } } },
	kryt = { { { 9119746592, .06, .3, 1.12 } } },
	uderzenie = { { { 9118617342, .06, .32, 1 } }, { { 9118616398, 0, .8, .9 } } },
	wielkie = { { { 9118617342, .06, .5, .72 } }, { { 9113437538, .1, .9, .8 } }, { { 9118585250, 0, .6, .85 } } },
	rozpad = { { { 9120801774, .03, .55, .85 }, { 9120801707, 0, .8, .85 } }, { { 9120826936, .05, .35, .9 } } },
	pyk = { { { 9116406610, 0, .8, 1.25 } }, { { 9114123168, 0, .5, 1.35 }, { 9114123173, 0, .5, 1.35 } } },
	pisk = { { { 9114122864, 0, .3, 1.5 }, { 9114123168, 0, .3, 1.6 } } },
	rzut = { { { 9125648149, .06, .7, 1.25 } } },
	strzal = { { { 9113166206, .84, 1.5, 1.05 }, { 9113166218, .84, 1.6, 1.05 }, { 9113166355, .84, 1.2, 1.05 } }, { { 9114001369, 0, .28, 1.35 } } },
	wbita = { { { 9113162463, .04, .45, 1.05, .5 }, { 9113162981, 0, .6, 1.05, .4 } } },
	ogien = { { { 9114446277, .19, .42, 1.1 } } },
	wybuch = { { { 9119236749, 0, .85, 1.1 }, { 9119236757, .03, 1.2, 1.1 } }, { { 9118585250, 0, .35, 1 } } },
	lod = { { { 9114858761, .15, .75, 1.1, .8 }, { 9114857626, .52, .4, 1.15 } } },
	rozbicie = { { { 9114858761, .15, 1, 1.35 } }, { { 9120801774, .03, .5, 1.5 }, { 9120801707, 0, .7, 1.5 } }, { { 9119746592, .06, .2, 1.5 } } },
	chaos = { { { 9114277402, .1, .7, .6 } }, { { 9119236749, 0, .6, .65 } }, { { 9118617342, .06, .3, .55 } } },
	grom = { { { 9114277757, 0, 1, 1.1 }, { 9114277402, .1, .55, 1.15 } } },
	ksiega = { { { 9118835414, .84, 1.6, .85 }, { 9118835637, .64, 1.6, .85 } }, { { 9126073318, .1, 1.2, 1.05 } } },
	nawija = { { { 9118723089, .33, .55, 1.05, .85 }, { 9118723303, .5, .42, 1.05, .9 }, { 9118722917, .1, .45, .95, .7 } } },
	zaciska = { { { 9126073318, .1, 1.3, 1.1 } }, { { 9119717523, 0, .5, .85 } } },
	przewrot = { { { 9113470969, .48, .42, 1.12, .6 }, { 9113470802, .58, .34, 1.1, .4 } }, { { 9113823418, .32, .9, 1 } }, { { 9120709477, .19, .3, .85 } } },
	zryw = { { { 9120709477, .19, .9, 1.05 } }, { { 9120718279, .36, .35, 1.3 } } },
	mikstura = { { { 9113944349, .03, .7, 1.05 } }, { { 9114171960, .22, 1.6, 1.1 } }, { { 9116384485, .1, .2, 1.3 } } },
	exp = { { { 9126073001, .1, 1, 1.15 }, { 9126073026, .1, 1, 1.15 } } },
	zloto = { { { 9113849492, .05, 1.8, 1.1 }, { 9113849011, 0, .7, 1.3 } } },
	poziom = { { { 9116384485, .08, .6, 1 } }, { { 9119447936, .55, 2.2, 1 } }, { { 9126073318, .1, 1.4, .9 } } },
	boli = { { { 9117969687, 0, .35, .95 } } },
	pada = { { { 9113480915, .05, .9, 1 } }, { { 9117969717, .04, .3, .7 } } },
	blokz = { { { 9119072660, 0, .3, 1 }, { 9119072674, 0, .4, 1.05 } }, { { 9126267420, 0, .7, .9 } } },
	blokd = { { { 9126267420, 0, 1.2, 1.1 }, { 9120888980, 0, .8, .95 } }, { { 9119746759, 0, .12, 1.2 } } },
	otworz = { { { 9118835414, .84, 1.5, 1.1 }, { 9118835637, .64, 1.5, 1.1 } } },
	zamknij = { { { 9118835420, .74, 2.2, 1.3 } } },
	wez = { { { 9113241463, .09, .9, 1.1 }, { 9113242188, .28, 1, 1.1 } } },
	zaloz = { { { 9113823418, .3, 1.4, 1.05 } }, { { 9113157481, .24, .3, 1.15 } } },
	bron = { { { 9119742967, 0, 1.3, 1 }, { 9119743392, 0, .6, 1 } } },
	klik = { { { 9119717523, 0, .5, 1.2 } } },
	nie = { { { 9126267420, 0, .5, .7 } } },
	wezel = { { { 9119717523, 0, .4, 1 } }, { { 9126073318, .1, 1.1, 1.2 } } },
	-- łup spada na ziemię: im rzadszy, tym okazalszy dźwięk
	lup1 = { { { 9113241463, .09, .55, .9 }, { 9113242188, .28, .6, .9 } } },
	lup2 = { { { 9119746592, .06, .13, 1.5 } }, { { 9126073318, .1, .9, 1.3 } } },
	lup3 = { { { 9119746592, .06, .2, 1.2 } }, { { 9126073318, .1, 1.2, 1.05 } }, { { 9116384485, .08, .22, 1.25 } } },
	lup4 = { { { 9116384485, .08, .6, 1.12 } }, { { 9119447936, .55, 1.6, 1.15 } }, { { 9119746592, .06, .28, .95 } } },
	-- zaułek: kasa w sklepie, klapy kartonu, rozkładana mapa
	kasa = { { { 9113728042, 0, .32, 1.05 }, { 9113728049, 0, .85, 1.05 } } },
	karton = { { { 9113720101, 0, .5, 1 }, { 9113721238, 0, .28, 1 } } },
	kartonz = { { { 9113721446, 0, 1.2, .95, .6 }, { 9113721446, 0, 1.2, 1.1, .6 } } },
	mapa = { { { 9125723912, 0, 5, 1 } }, { { 9118835414, .84, 1.4, .75 }, { 9118835637, .64, 1.4, .75 } } },
	kartka = { { { 9118835414, .84, .7, 1.35, .3 }, { 9118835637, .64, .7, 1.35, .3 } } },
	krok = { { { 9118616398, 0, .1, 1.9 }, { 9118598279, 0, .09, 1.8 } } },
	-- otwieranie kartonu: grzebanie, szuranie, śmieci uderzające o ziemię i werbel, którego uderzenie wypada dokładnie wtedy, gdy kotek wyskakuje
	grzeb = { { { 9120189795, .35, .75, 1, 2.1 }, { 9120189168, 1.1, .9, 1, 2.1 }, { 9120189802, .1, .9, 1, 2.1 }, { 9120189623, .4, .7, 1, 2.1 } } },
	szur = { { { 9113579415, 0, .5, 1.1, .25 }, { 9113578018, .08, .7, 1.1, .25 }, { 9113578876, .18, .7, 1, .3 }, { 9113579530, 0, .7, 1.1, .25 } } },
	papier = { { { 9125723912, 0, 6, 1.1 }, { 9125723704, 0, 6, 1.1 } } },
	osc = { { { 9119717523, 0, .35, 1.7 } } },
	puszka = { { { 9113860586, 0, .2, 1.25, .6 }, { 9113860767, 0, .2, 1.25, .5 }, { 9113860365, 0, .2, 1.3, .5 } } },
	szmata = { { { 9113241463, .09, .5, .75 } } },
	werbel = { { { 9116512299, 2.35, .5, 1 } } },
	-- co wypadło: gwizdek, dzwonki, „ta-dah” i orkiestra (dwa ostatnie to APM, licencjonowana biblioteka Robloxa); cisza = na ile sekund ścicha muzyka
	traf1 = { { { 9120686083, 0, .3, 1 } } },
	traf2 = { { { 9116395085, 0, 1.4, 1 } }, { { 9119447936, .55, 2.2, 1.1 } }, { { 9126073318, .1, 1.1, 1.15 } } },
	traf3 = { cisza = 3, { { 1845399641, .17, .6, 1 } }, { { 9113966034, 1.78, .32, 1, 1.6 } }, { { 9113343212, .08, .4, 1, .45 } } },
	traf4 = { cisza = 6, { { 94590027038118, .07, .5, 1 } }, { { 9113966034, 1.78, .45, .95, 2.2 } }, { { 9113343212, .08, .55, .9, .45 } }, { { 9119447936, .55, 2.2, 1 } } },
	wiwat = { { { 9112766176, 2.4, .5, 1.1, 2.6 } } },
	wiersz = { { { 9116394876, 0, 2.1, 1, .4 } }, { { 9119717523, 0, .25, 1.4 } } },
	-- czym brzmi sama rzecz: ostrze, cięciwa, magia, żelazo, skóra, deska, biżuteria
	rzmiecz = { { { 9119747736, .28, .3, 1, 1.3 }, { 9119747485, .18, .32, 1, 1.3 } } },
	rzluk = { { { 9113166206, .84, 1.5, .95 }, { 9113166218, .84, 1.6, .95 } } },
	rzrozdzka = { { { 9116395085, 0, 1.5, 1.25 } }, { { 9125648149, .06, .5, 1.4 } } },
	rzmetal = { { { 9113157480, .95, .32, 1, .6 }, { 9113157349, 2.05, .26, 1, .5 }, { 9113157488, 2.45, .3, 1, .55 } } },
	rzskora = { { { 9116255185, 1.46, 1, 1, .4 }, { 9116255168, .48, 1.8, 1, .4 } } },
	rzdeska = { { { 9126267420, 0, 1.2, 1.1 }, { 9120888980, 0, .8, .95 } } },
	-- głosy lasu: potwory i bossowie (kto co mówi: Glosy.luau)
	g_pszczola = { { { 9113414107, 0, .6, 1 }, { 9113414362, 0, .6, 1, 1.2 }, { 9113414621, 0, .6, 1, 1.2 } } },
	g_ul = { { { 9113414508, 0, .6, 1, 2 }, { 9113414493, 0, .6, 1, 2 } } },
	g_mysz = { { { 9117013058, 0, .6, 1, .6 } } },
	g_szczur = { { { 9118050472, 0, .6, 1, .8 }, { 9118048972, 0, .6, 1, .8 } } },
	g_nozki = { { { 9113618927, 0, .6, 1 }, { 9113618926, 0, .6, 1, 1.5 } } },
	g_skrzypce = { { { 9120431942, 0, .6, 1, 1 }, { 9120432573, 0, .6, 1, 1 } } },
	g_owca = { { { 9119066036, 0, .6, 1 }, { 9119066291, 0, .6, 1 }, { 9119066034, 0, .6, 1, 1.6 } } },
	g_borsuk = { { { 9113242799, 0, .6, 1, 1.1 } } },
	g_sloma = { { { 9114576507, 0, .6, 1 }, { 9114518070, 0, .6, 1 } } },
	g_zaba = { { { 9113859538, 0, .6, 1 }, { 9113858402, 0, .6, 1 }, { 9113859532, 0, .6, 1 }, { 9113857965, 0, .6, 1 }, { 9113857727, 0, .6, 1 } } },
	g_owad = { { { 9113978349, 0, .6, 1 }, { 9113978182, 0, .6, 1 }, { 9113977335, 0, .6, 1 } } },
	g_grzechot = { { { 9118064316, 0, .6, 1 }, { 9118064375, 0, .6, 1 } } },
	g_syk = { { { 9118064045, 0, .6, 1, 1.3 } } },
	g_aligator = { { { 9114808824, 0, .6, 1, 1.8 }, { 9114808927, 0, .6, 1, 1.8 } } },
	g_brzuch = { { { 9119641214, 0, .6, 1, 1.6 } } },
	g_babelki = { { { 9112872437, 0, .6, 1, 1.6 }, { 9113607285, 0, .6, 1 }, { 9113607821, 0, .6, 1 } } },
	g_wilk = { { { 9120788137, 0, .6, 1 }, { 9120788992, 0, .6, 1, 1.8 } } },
	g_wycie = { { { 9120052030, 0, .6, 1, 3.6 } } },
	g_pajak = { { { 9113991080, 0, .6, 1 }, { 9113989919, 0, .6, 1 }, { 9113991846, 0, .6, 1 } } },
	g_lew = { { { 9113973128, 0, .6, 1 }, { 9113973300, 0, .6, 1 }, { 9113971531, 0, .6, 1 }, { 9125471073, 0, .6, 1 } } },
	g_sowa = { { { 9117181875, 0, .6, 1, 2.4 }, { 9117181540, 0, .6, 1, 2.4 } } },
	g_ptero = { { { 9125472051, 0, .6, 1 }, { 9113981169, 0, .6, 1 } } },
	g_pteroR = { { { 9125473031, 0, .6, 1 }, { 9125472053, 0, .6, 1 } } },
	g_pop = { { { 9119668796, 0, .6, 1 }, { 9119668788, 0, .6, 1 } } },
	g_slina = { { { 9125892982, 0, .6, 1 }, { 9125892884, 0, .6, 1, 1.4 } } },
	g_skrzydelka = { { { 9116383508, 0, .6, 1 }, { 9116384239, 0, .6, 1 }, { 9116383963, 0, .6, 1 } } },
	g_smiechK = { { { 9114396841, 0, .6, 1 }, { 9114396740, 0, .6, 1 } } },
	g_piskK = { { { 9114398144, 0, .6, 1 }, { 9114398291, 0, .6, 1 }, { 9114398446, 0, .6, 1 } } },
	g_wiatr = { { { 9120697982, 0, .6, 1, 2.6 }, { 9120698168, 0, .6, 1, 2.6 } } },
	g_drzewo = { { { 9114838441, 0, .6, 1, 1.8 }, { 9120830748, 0, .6, 1 }, { 9114836811, 0, .6, 1, 1.8 } } },
	g_kamien = { { { 9118666029, 0, .6, 1 }, { 9118666839, 0, .6, 1, 2 }, { 9118667573, 0, .6, 1, 2 } } },
	g_trzask = { { { 9120258936, 0, .6, 1 }, { 9120963881, 0, .6, 1, 1.5 } } },
	g_byk = { { { 9113628392, 0, .6, 1 }, { 9113628185, 0, .6, 1 }, { 9113626094, 0, .6, 1 } } },
	g_goliat = { { { 9114628357, 0, .6, 1 }, { 9114629311, 0, .6, 1 }, { 9114627550, 0, .6, 1 } } },
	g_upior = { { { 9114568532, 0, .6, 1, 3 } } },
	g_kruk = { { { 9118067220, 0, .6, 1 }, { 9118066001, 0, .6, 1 }, { 9118066003, 0, .6, 1 } } },
	g_zebatka = { { { 9118047781, 0, .6, 1 }, { 9118047507, 0, .6, 1, 2 } } },
	g_turla = { { { 9125882244, 0, .6, 1 }, { 9125875249, 0, .6, 1 } } },
	g_prad = { { { 9120985853, 0, .6, 1, 1.4 } } },
	g_smok = { { { 9114166971, 0, .6, 1 }, { 9114166996, 0, .6, 1, 3 } } },
	g_kroki = { { { 9125404769, 0, .6, 1, 1.6 } } },
	g_miech = { { { 9113418273, 0, .6, 1 }, { 9113418457, 0, .6, 1 } } },
	g_wieloryb = { { { 9126210261, 0, .6, 1, 3 } } },
	g_plusk = { { { 9120585530, 0, .6, 1 }, { 9119477468, 0, .6, 1 } } },
	g_smiechM = { { { 9116452672, 0, .6, 1 }, { 9116452494, 0, .6, 1 } } },
	g_lopot = { { { 9113444620, 0, .6, 1 }, { 9125739054, 0, .6, 1, 1.8 } } },
	g_dzwon = { { { 9114352428, 0, .6, 1, 4 } } },
	g_patelnia = { { { 9116683954, 0, .6, 1 }, { 9116886322, 0, .6, 1 } } },
	g_wdech = { { { 9114554949, 0, .6, 1 }, { 9114029789, 0, .6, 1 } } },
	g_liscie = { { { 9113594445, 0, .6, 1, 2 }, { 9113594284, 0, .6, 1, 2 } } },
	g_lod = { { { 9125611419, 0, .6, 1 } } },
	g_gong = { { { 9114630316, 0, .6, 1, 4 } } },
	g_drzewopada = { { { 9120964148, 0, .6, 1, 3 } } },
	g_sidla = { { { 9116723292, 0, .6, 1 } } },
	g_portal = { { { 9119470984, 0, .6, 1, 2.6 } } },
	-- karawana: turkot wozu, trzask drzwi, wielbłąd
	woz = { { { 9112892135, 0, 1.1, 1, 6 } } },
	wozdrzwi = { { { 9126073318, .1, 1.3, .8 } }, { { 9120808574, 0, .8, .8 } } },
	g_wielblad = { { { 9113231174, 0, .6, .8, 2 }, { 9113231468, 0, .6, .8, 2 } } },
	skarb = { cisza = 4, { { 9043333343, 0, .5, 1, 4 } } }, -- złoty schowek: krótka fanfara APM
	rzbizu = { { { 9113849307, .26, 1, 1.15, .5 }, { 9113849306, .78, 1, 1.15, .7 } } },
}
-- krainy pustyni niosą swoje nagrania w sobie (GLOSY): efekty, odgłosy tła, muzykę krainy i bossa
local Las = require(script.Parent.Las)
local GLO, ZK = {}, {} -- ZK = nagrania krain: ważą ponad sto megabajtów, więc wczytuje się je dopiero przy wejściu do krainy
for _, n in Las.N do local q = Las.L[n].GLOSY if q then GLO[n] = q for k, v in q.dzwieki or {} do L[k] = v ZK[k] = true end end end
local grupa = Instance.new("SoundGroup")
grupa.Name = "Efekty" grupa.Volume = .85 grupa.Parent = SoundService
D.grupa = grupa
local WZ, ost, ile = {}, {}, 0
local function nagranie(id, l)
	local s = WZ[id]
	if s then return s end
	s = Instance.new("Sound")
	s.SoundId = "rbxassetid://" .. id s.SoundGroup = grupa s.Name = tostring(id) s.Parent = grupa
	WZ[id] = s
	if l then l[#l + 1] = s end
	return s
end
local function nagrania(n, l) for _, v in ipairs(L[n]) do for _, d in v do nagranie(d[1], l) end end end
do
	local l = {}
	for n in L do if not ZK[n] then nagrania(n, l) end end
	task.spawn(function() Content:PreloadAsync(l) end)
end
-- ---------- długie nagrania: zmieniają głośność w trakcie ----------
-- ognisko i gotowanie w kółko; zwrócona funkcja ustawia głośność 0..1
local PET = { ognisko = { 9112780462, 1.3 }, bulgot = { 9120500646, 1.1 },
	-- tło krain: świerszcze, żaby, owady, liście na wietrze
	oboz = { 9112764823, .3 }, las1 = { 9112764823, .18 }, las2 = { 9112808846, .35 }, las3 = { 9112764040, .3 }, las4 = { 9114894498, .22 }, las5 = { 9116258071, .35 }, karawan = { 9114057104, .5 } }
for n, q in GLO do if q.petla then PET[n] = q.petla end end
for pre, s in Las.STREFA do for k, v in s.PETLE or {} do PET[k] = v end end -- odgłosy tła bazy
function D.tlo(n) return PET[n] and n or n:match("^(%a%a%a%d)p%d$") or n end -- poziom krainy ma odgłosy swojej krainy
D.PETLE = {} -- miejsca, które mają własne odgłosy tła
for n in PET do if n ~= "ognisko" and n ~= "bulgot" then table.insert(D.PETLE, n) end end
local function dlugi(id) local s = Instance.new("Sound") s.SoundId = "rbxassetid://" .. id s.SoundGroup = grupa s.Volume = 0 s.Parent = grupa return s end
function D.petla(n)
	local s, v = dlugi(PET[n][1]), 0
	s.Looped = true
	return function(cel, dt)
		v += (cel - v) * math.min(1, dt * 5)
		if v < .004 and cel == 0 then if s.IsPlaying then s:Pause() end return end
		if not s.IsPlaying then s:Resume() if not s.IsPlaying then s:Play() end end
		s.Volume = v * PET[n][2]
	end
end
-- przejeżdżające auta: { id, w której sekundzie jest najgłośniej, głośność }
local PRZ = { { 9120239350, 3.9, 2.4 }, { 9120240741, 3.9, .8 } }
local WAN = { { 9120240443, 3.9, 1.8 } }
-- za = za ile sekund auto minie zaułek; funkcja ustawia głośność według odległości, a kon = auto odjechało
function D.przejazd(furgon, za)
	local l = furgon and WAN or PRZ
	local q = l[g:NextInteger(1, #l)]
	local s, t0, v, kon = dlugi(q[1]), os.clock(), 0, false
	return function(cel, k)
		if kon then return end
		if k then kon = true if s.IsPlaying then Tween:Create(s, TweenInfo.new(.7), { Volume = 0 }):Play() end task.delay(.8, function() s:Destroy() end) return end
		local t = os.clock() - t0
		if not s.IsPlaying and s.IsLoaded and not s:GetAttribute("Gra") then
			local od = q[2] - (za - t)
			if od >= 0 and od < s.TimeLength - 1 then s:SetAttribute("Gra", true) s.TimePosition = od s:Play() s.TimePosition = od end
		end
		v += (cel - v) * .12
		s.Volume = v * q[3]
	end
end
-- ---------- muzyka ----------
-- każde miejsce ma swoje utwory z licencjonowanej biblioteki Robloxa, grane na zmianę: { id, głośność }; boss = gdy walczy boss
local UTWORY = {
	zaulek = { { 1836688187, .14 }, { 9045468115, .22 } },
	trening = { { 1841144225, .16 }, { 82306287212810, .14 } },
	kanaly = { { 124070251933909, .16 }, { 1840309106, .2 } },
	boss = { { 9048541013, .22 } },
	krol = { { 9042641625, .26 } },
	-- bossowie lasu, każdy ma swój utwór
	l1strach = { { 9042755901, .22 } }, l2zolw = { { 1848108091, .24 } }, l3hrabia = { { 1836009626, .24 } }, l4morel = { { 1837126063, .22 } }, l5krol = { { 75790286893198, .24 } },
	zlom = { { 1845382120, .18 }, { 1836588717, .18 } },
	muzeum = { { 1837403780, .2 }, { 9048011189, .2 } },
	-- las: obóz (gitara), łąki, bagno, stary las, grzybowy jar, serce lasu; wszystko z APM Music
	oboz = { { 9045573146, .2 }, { 1839843882, .18 } },
	las1 = { { 1842181918, .18 }, { 9042550155, .16 } },
	las2 = { { 1842373551, .18 }, { 9039404586, .18 } },
	las3 = { { 1840002098, .2 }, { 1837211641, .18 } },
	las4 = { { 9044410283, .2 }, { 1838926651, .18 } },
	las5 = { { 9039961337, .22 }, { 1848132434, .18 } },
}
local LISTA = { l1strach = "l1strach", l2zolw = "l2zolw", l3hrabia = "l3hrabia", l4morel = "l4morel", l5krol = "l5krol", zaulek = "zaulek", trening = "trening", kanal1 = "kanaly", kanal2 = "kanaly", kanal3 = "kanaly", boss = "boss", krol = "krol", zlom1 = "zlom", zlom2 = "zlom", zlom3 = "zlom", muzeum1 = "muzeum", muzeum2 = "muzeum", muzeum3 = "muzeum", proba = "trening",
	oboz = "oboz", las1 = "las1", las2 = "las2", las3 = "las3", las4 = "las4", las5 = "las5" }
UTWORY.karawan, LISTA.karawan = { { 1842350616, .2 }, { 9042752056, .2 } }, "karawan"
for n, q in GLO do
	if q.muzyka then UTWORY[n], LISTA[n] = q.muzyka, n end
	local b = Las.L[n].BOSS
	if q.boss and b then UTWORY[b], LISTA[b] = q.boss, b end
end
-- dalsze strefy: baza i każda kraina mają swoje utwory, wszystkie z APM (sprawdzone, że się wczytują; wybrane po nazwach)
for n, q in {
	wioska = { { 1839906422, .2 }, { 140595275946952, .18 } }, -- Medieval Castle, Greensleeves
	sre1 = { { 1845957835, .18 }, { 1840245022, .18 } }, sre2 = { { 1840488236, .2 }, { 1847140914, .18 } }, sre3 = { { 1840470739, .2 }, { 1836390491, .2 } }, sre4 = { { 1841429174, .18 }, { 1842476418, .18 } }, sre5 = { { 1848104292, .2 }, { 1847522745, .18 } },
	ruiny = { { 1841350321, .2 }, { 1840482193, .2 } }, -- Sun God, Rain Forest
	azt1 = { { 1837990357, .19 }, { 1840318865, .19 } }, azt2 = { { 1838199787, .2 }, { 1846427266, .2 } }, azt3 = { { 1846268032, .18 }, { 1844937047, .18 } }, azt4 = { { 1836031777, .19 }, { 77719566372748, .19 } }, azt5 = { { 1841350319, .2 }, { 1846386577, .2 } },
	przystan = { { 1838618095, .22 }, { 1836354198, .2 } }, -- Dark Underworld, Surreal
	pie1 = { { 1845126750, .19 }, { 1840777445, .2 } }, pie2 = { { 1837606975, .19 }, { 1840303695, .18 } }, pie3 = { { 1840808380, .2 }, { 1840844833, .2 } }, pie4 = { { 9046172743, .16 }, { 1837177862, .19 } }, pie5 = { { 1843640242, .2 }, { 1845315172, .2 } },
} do UTWORY[n], LISTA[n] = q, n end
-- walka: bossowie strefy bez własnego utworu mają po dwa na zmianę, a jej ostatni boss swoje
local BOJ = {
	las = { { 1845450058, .22 }, { 9048541013, .22 } }, pus = { { 1846265894, .24 }, { 1846059760, .24 } }, sre = { { 1836964211, .24 }, { 1840245022, .24 } }, azt = { { 1836343846, .24 }, { 1844937047, .24 } }, pie = { { 1838626034, .24 }, { 1848154247, .24 } },
	sre5 = { 1845422947, .26 }, azt5 = { 1841303599, .26 }, pie5 = { 1838626031, .26 },
}
for i, n in Las.N do
	local b, pre = Las.L[n].BOSS, n:sub(1, 3)
	if b and not LISTA[b] and BOJ[pre] then local k = BOJ[n] and "b" .. n or `b{pre}{i % 2}` UTWORY[k], LISTA[b] = { BOJ[n] or BOJ[pre][i % 2 + 1] }, k end
end
-- poziom bez własnych utworów gra to, co jego kraina, a kraina bez nich to, co baza strefy; boss bez własnego utworu ma wspólny
local Sf, WALKA = require(script.Parent.Strefy), { boss = true, krol = true }
for z = 3, #Sf.L do local s, b = Las.STREFA[Sf.L[z].pre] or {}, Sf.L[z].baza if s.MUZYKA and not UTWORY[b] then UTWORY[b], LISTA[b] = s.MUZYKA, b end LISTA[b] = LISTA[b] or "oboz" end
for _, n in Las.N do
	LISTA[n] = LISTA[n] or LISTA[Sf.kraj(n)] or LISTA[Sf.baza(n)]
	local b = Las.L[n].BOSS
	if b then LISTA[b] = LISTA[b] or "boss" WALKA[LISTA[b]] = true end
end
D.UTWORY = UTWORY
-- wejście do krainy: wczytuje jej nagrania i te, których używają głosy jej potworów i bossów. Reszta dociąga się przy pierwszym użyciu
function D.wczytaj(n)
	local l = {}
	local function idz(t) for _, v in t do if type(v) == "table" then idz(v) elseif type(v) == "string" and ZK[v] then nagrania(v, l) end end end
	for _, k in { n, Sf.kraj(n) or n } do local q = GLO[k] if q then for x in q.dzwieki or {} do nagrania(x, l) end idz(q.P or {}) idz(q.B or {}) end end
	if #l > 0 then task.spawn(function() Content:PreloadAsync(l) end) end
end
local cicho = 0 -- do kiedy muzyka ma grać ciszej (os.clock), bo leci fanfara
local muz = Instance.new("SoundGroup")
muz.Name = "Muzyka" muz.Volume = 1 muz.Parent = SoundService
-- suwaki z ustawień: 1 = tak, jak gra była nagłośniona
function D.glosnosc(m, e) muz.Volume = m grupa.Volume = .85 * e end
-- zwrócona funkcja: gdzie = miejsce albo "boss", cel 0..1 = jak głośno ma teraz grać; przy zmianie miejsca stara muzyka cichnie, dopiero potem wchodzi nowa
function D.muzyka()
	local G, v, teraz = {}, 0, nil
	local function gotowe(n)
		local q = G[n]
		if q then return q end
		q = { l = {}, nr = 1, start = false }
		G[n] = q
		for i, u in UTWORY[n] do
			local s = Instance.new("Sound")
			s.SoundId = "rbxassetid://" .. u[1] s.SoundGroup = muz s.Volume = 0 s.Name = n .. i s.Parent = muz
			s.Ended:Connect(function() if q.nr == i then q.nr = i % #UTWORY[n] + 1 q.start = false end end)
			q.l[i] = s
		end
		return q
	end
	return function(gdzie, cel, dt)
		local n = LISTA[gdzie]
		if not teraz then teraz = n end
		if n ~= teraz then cel = 0 end
		if cel > .2 and os.clock() < cicho then cel *= .2 end
		v += math.clamp(cel - v, -dt / .6, dt / 1.8) -- cichnie szybciej, niż wchodzi
		if not teraz then return end
		local q = gotowe(teraz)
		local s = q.l[q.nr]
		if v <= 0 then
			if s.IsPlaying then s:Pause() end
			if n ~= teraz then if WALKA[teraz] then q.start = false end teraz = n v = 0 end
			return
		end
		if not s.IsPlaying and s.IsLoaded then if q.start then s:Resume() else q.start = true s.TimePosition = 0 s:Play() end end
		s.Volume = v * UTWORY[teraz][q.nr][2]
	end
end
-- glosnosc i wysokosc to mnożniki; odstep chroni przed zlepianiem się wielu takich samych dźwięków; oddaje funkcję, która ten dźwięk wycisza
function D.graj(n, glosnosc, wysokosc, odstep)
	local w = L[n]
	local t = os.clock()
	if not w or (ost[n] and t - ost[n] < (odstep or .035)) or ile > 26 then return end
	ost[n] = t
	if w.cisza then cicho = t + w.cisza end
	local gra = {}
	for _, v in ipairs(w) do
		local d = v[g:NextInteger(1, #v)]
		local wz = nagranie(d[1])
		local function pusc()
			local s = wz:Clone()
			s.Volume = d[3] * (glosnosc or 1) s.PlaybackSpeed = d[4] * (wysokosc or 1) * g:NextNumber(.95, 1.05)
			s.Parent = grupa
			s.TimePosition = d[2]
			s:Play()
			table.insert(gra, s)
			ile += 1
			local dl = (wz.TimeLength - d[2]) / s.PlaybackSpeed + .1
			if d[5] and d[5] < dl then
				dl = d[5] + .25
				task.delay(d[5], function() Tween:Create(s, TweenInfo.new(.2), { Volume = 0 }):Play() end)
			end
			task.delay(dl, function() ile -= 1 s:Destroy() end)
		end
		if wz.IsLoaded then pusc() elseif ZK[n] then task.delay(.3, function() if wz.IsLoaded then pusc() end end) end
	end
	return function()
		if w.cisza then cicho = 0 end
		for _, s in gra do if s.Parent then Tween:Create(s, TweenInfo.new(.18), { Volume = 0 }):Play() end end
	end
end
return D
