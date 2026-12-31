--!native
--!optimize 2
-- THUNDER CANYON: głosy potworów i Mamy Roc, wiatr w kanionie i muzyka. Zapis jak w Dzwieki.luau i Glosy.luau; efekty od ProSoundEffects, muzyka od APMOfficial.
return {
	dzwieki = {
		g_p3orzel = { { { 9125598512, 0, .7, .75, 1.8 } }, { { 9125598509, 0, .7, .75, 1.8 } }, { { 9125598590, 0, .7, .75, 1.8 } } }, -- krzyk wielkiego ptaka
		g_p3skrzydla = { { { 9113981169, 0, .8, .7, 1.6 } }, { { 9120778367, 0, .9, .5, 1.6 } } },
		g_p3pisk = { { { 9118858279, 0, .5, 2, .5 } }, { { 9118858265, 0, .5, 2, .5 } }, { { 9118858259, 0, .5, 2.1, .5 } } }, -- pisklę
		g_p3jajo = { { { 9113959071, 0, .8, .8 } }, { { 9113959332, 0, .8, .8 } }, { { 9113959343, 0, .8, .8 } } },
		g_p3grom = { { { 9120016037, 0, .7, 1, 2.6 } }, { { 9120016241, 0, .7, 1, 2.6 } }, { { 9120021539, 0, .7, 1, 2.6 } } },
		g_p3daleko = { { { 9120018411, 0, .8, 1, 5 } }, { { 9120018695, 0, .8, 1, 5 } }, { { 9120018861, 0, .8, 1, 5 } } }, -- burza za kanionem
		g_p3prad = { { { 9114236059, 0, .6, 1, 1.6 } }, { { 9114237705, 0, .6, 1, 1.6 } }, { { 9114236564, 0, .6, 1, 1.6 } } },
		g_p3koza = { { { 9113443291, 0, .7, 1, 1.4 } }, { { 9113443288, 0, .7, 1, 1.4 } }, { { 9113442867, 0, .7, 1, 1.4 } } },
		g_p3kolt = { { { 9117399110, 0, .7, 1, 1 }, { 9118169272, .02, .35, 1, 1.2 } }, { { 9117399029, 0, .7, 1, 1 }, { 9118169259, .02, .35, 1, 1.2 } } }, -- strzał i rykoszet
		g_p3zamek = { { { 9117396164, 0, .7, 1.1, .8 } }, { { 9117396156, 0, .7, 1.1, .8 } } }, -- kurek pstryka
		g_p3lont = { { { 9119380785, 0, .5, 1.3, 1.3 } }, { { 9119380766, 0, .5, 1.3, 1.3 } } },
		g_p3mlask = { { { 9113861348, 0, .8, 1.2, .8 } }, { { 9125892884, 0, .7, 1.2, .8 } } },
		g_p3smig = { { { 9125985764, 0, .5, 1.5, .9 } }, { { 9125985908, 0, .5, 1.5, .9 } } }, -- struś rusza
		g_p3wagon = { { { 9118064886, 0, .8, 1, 2.6 } }, { { 9119088927, 0, .8, .7, 2.6 } } },
		g_p3osuw = { { { 9118658081, 0, .8, 1, 2.6 } }, { { 9118657619, 0, .8, 1, 2.6 } } }, -- głaz się toczy
	},
	P = {
		p3pan = { cz = { "g_borsuk", .4, 1.5 }, at = { "g_borsuk", .7, 1.4 }, st = { p3toczy = { "g_turla", .8, 1.4 } } },
		p3sur = { cz = { "g_szczur", .4, 1.4 }, at = { "g_p3lont", .9, 1 }, st = { p3zatyka = { "g_mysz", .7, 1.4 } } },
		p3kak = { cz = { "g_grzechot", .4, .8 }, at = { "g_p3zamek", 1, 1 } },
		p3str = { cz = { "g_kruk", .4, 1.6 }, at = { "g_kruk", .8, 1.7 }, st = { p3pedzi = { "g_p3smig", 1, 1 } } },
		p3gek = { cz = { "g_zaba", .4, 1.5 }, at = { "g_zaba", .7, 1.4 }, st = { p3ciagnie = { "g_p3mlask", 1, 1 }, p3dlawi = { "g_slina", .8, 1.2 } } },
		p3koz = { cz = { "g_p3koza", .5, 1.1 }, at = { "g_p3koza", .9, 1 }, st = { p3beczy = { "g_p3koza", 1, .8 } } },
		p3mal = { at = { "g_mysz", .5, 1.7 } },
		p3tnt = { cz = { "g_p3lont", .5, .9 }, at = { "g_p3lont", .8, .8 } },
		p3piskle = { cz = { "g_p3pisk", .6, 1 }, st = { p3wola = { "g_p3pisk", 1, 1.1 } } },
		p3jajko = { st = { p3peka = { "g_p3jajo", 1, 1 } } },
	},
	B = {
		p3roc = {
			ryczy = { "g_p3orzel", 1.4, .7 }, scena = { "g_p3grom", 1, .8 }, p3ryk = { "g_p3orzel", 1.4, .65 }, p3dziob = { "g_p3orzel", .8, 1.3 }, p3utkw = { "g_trzask", 1, .7 }, p3piora = { "g_p3skrzydla", 1.2, .9 }, p3jaja = { "g_p3orzel", .9, 1.15 },
			p3start = { "g_p3skrzydla", 1.4, .7 }, p3cien = { "g_p3skrzydla", 1.2, .6 }, p3laduje = { "g_p3orzel", 1.2, .85 }, p3chmura = { "g_p3grom", .9, .8 }, p3lapie = { "g_p3orzel", 1.1, 1 }, p3trzyma = { "g_p3skrzydla", 1, .9 },
			p3wichura = { "g_wiatr", 1.4, .7 }, p3zadysz = { "g_brzuch", .8, .8 }, p3prad = { "g_p3prad", 1.4, .8 }, p3oglusz = { "g_p3orzel", .9, .55 }, p3wezwij = { "g_p3orzel", 1.2, 1.2 }, p3czule = { "g_p3pisk", 1, .7 },
		},
	},
	petla = { 9114057104, .5 },
	muzyka = { { 9044514023, .2 }, { 9039661312, .2 } },
	boss = { { 9042768313, .24 } },
}
