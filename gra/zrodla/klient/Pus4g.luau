--!native
--!optimize 2
-- CITY OF GLASS: głosy potworów i sułtana, szum miasta i muzyka. Zapis jak w Dzwieki.luau i Glosy.luau; efekty od ProSoundEffects, muzyka od APMOfficial.
return {
	dzwieki = {
		g_p4tik = { { { 9114071134, 0, .7, 1.1, .25 } }, { { 9114064432, 0, .7, 1.1, .25 } } }, -- jedno tyknięcie
		g_p4gong = { { { 9125585534, 0, .8, 1, 3 } }, { { 9114630421, 0, .7, 1, 3 } } },
		g_p4kuku = { { { 9114016549, 0, .9, 1, 1.3 } }, { { 9114017276, 0, .9, 1, 1.3 } } }, -- kukułka
		g_p4spr = { { { 9119529711, 0, .9, 1.1, 1.4 } }, { { 9119531369, 0, .9, 1.1, 1.4 } } }, -- wyskakuje sprężyna
		g_p4tryby = { { { 9118046636, 0, .7, .9, 1.6 } }, { { 9118047105, 0, .7, .9, 1.6 } }, { { 9118047756, 0, .7, .9, 1.6 } } },
		g_p4klik = { { { 9116785204, 0, .8, 1, .5 } } }, -- zapadka
		g_p4nakr = { { { 9120224646, 0, .8, 1, 1.2 } }, { { 9120224627, 0, .8, 1, 1.2 } } }, -- nakręcana zabawka
		g_p4szklo = { { { 9114590297, 0, .6, 1.1, 1.6 } }, { { 9114591515, 0, .6, 1.1, 1.6 } }, { { 9114592245, 0, .6, 1.1, 1.6 } } },
		g_p4brzdek = { { { 9114597147, 0, .6, 1, .8 } }, { { 9114596112, 0, .6, 1, .8 } }, { { 9114596533, 0, .6, 1, .8 } } },
		g_p4piasek = { { { 9118770347, 0, .8, 1, 2.4 } }, { { 9118769516, 0, .8, 1, 2.4 } }, { { 9118769847, 0, .8, 1, 2.4 } } },
		g_p4slon = { { { 9114300941, 0, .7, 1.5, 1.4 } }, { { 9114300947, 0, .7, 1.5, 1.4 } } }, -- mały mosiężny słoń, więc wyżej niż prawdziwy
		g_p4blask = { { { 9116394545, 0, .8, 1, 2 }, { 9119165650, .1, .35, 1.2, 1.2 } }, { { 9116394876, 0, .8, 1, 2 }, { 9119166424, .1, .35, 1.2, 1.2 } } }, -- światło zapala się i syczy
		g_p4para = { { { 9125580555, 0, .5, 1.3, 1.2 } }, { { 9125578903, 0, .5, 1.3, 1.2 } } }, -- dmuchawa
		g_p4banka = { { { 9112872239, 0, .8, 1.1, .8 } }, { { 9112872437, 0, .8, 1.1, .8 } } },
	},
	P = {
		p4dywan = { cz = { "g_lopot", .3, 1.4 }, at = { "g_lopot", .7, 1.2 }, st = { p4rulon = { "g_turla", .8, 1.3 }, p4plasko = { "szmata", 1, .8 } } },
		p4skarab = { cz = { "g_nozki", .6, 1.2 }, at = { "g_p4brzdek", .9, .8 }, st = { p4pali = { "g_p4blask", .7, 1.3 } } },
		p4piach = { cz = { "g_p4piasek", .3, 1.4 }, at = { "g_goliat", .5, 1.6 }, st = { p4kupka = { "g_p4piasek", .8, 1 }, p4wstaje = { "g_goliat", .7, 1.4 } } },
		p4lustro = { cz = { "g_smiechM", .4, 1.5 }, at = { "g_smiechM", .8, 1.4 }, st = { p4drapie = { "g_p4brzdek", .8, 1.2 } } },
		p4klep = { cz = { "g_p4tik", .8, .9 }, at = { "g_p4tryby", .8, 1.2 } },
		p4slon = { cz = { "g_p4nakr", .4, 1 }, at = { "g_p4nakr", 1, 1.1 }, st = { p4trabi = { "g_p4slon", 1, 1 }, p4stop = { "g_p4spr", .7, .8 } } },
		p4huta = { cz = { "g_p4para", .5, 1 }, at = { "g_miech", 1, .9 } },
		p4banka = { cz = { "g_p4banka", .4, 1.2 }, at = { "g_p4banka", 1, .7 } },
		p4spare = { cz = { "g_p4piasek", .5, 1.3 }, at = { "g_p4tik", 1, 1.2 } },
	},
	B = {
		p4sultan = {
			ryczy = { "g_smiechM", 1.4, .55 }, scena = { "g_p4tik", 1, .8 }, p4tyka = { "g_smiechM", .6, .7 }, p4niebo = { "g_p4blask", 1.2, .7 }, p4wsk = { "g_p4tryby", 1.1, .7 }, p4staje = { "g_smiechM", 1, .65 },
			p4gong = { "g_p4gong", .6, 1.4 }, p4sypie = { "g_p4piasek", 1.2, .8 }, p4cofa = { "g_smiechM", 1.2, .5 }, p4okno = { "g_p4spr", 1.1, .8 }, p4wir = { "g_wiatr", .8, 1.4 }, p4przest = { "g_smiechM", 1.3, .5 }, oglusz = { "g_p4spr", 1, 1 },
		},
	},
	petla = { 9116390863, .22 }, -- dalekie szklane dzwonki
	muzyka = { { 1836281829, .2 }, { 1836784951, .2 } }, -- Taniec arabski z „Dziadka do orzechów” i Clockwork Memory
	boss = { { 1838972541, .26 } }, -- orkiestra i duduk, bez wytchnienia
}
