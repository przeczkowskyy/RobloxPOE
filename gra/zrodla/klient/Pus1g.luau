--!native
--!optimize 2
-- WHISPERING DUNES: głosy potworów i bossa, wiatr nad wydmami i muzyka. Zapis jak w Dzwieki.luau i Glosy.luau; efekty od ProSoundEffects, muzyka od APMOfficial.
return {
	dzwieki = {
		g_p1balon = { { { 9120065644, 0, .6, 1.5, 1.4 } }, { { 9120066151, 0, .6, 1.6, 1.4 } } }, -- jaszczurka puszcza powietrze
		g_p1guma = { { { 9118745348, 0, .7, 1 } }, { { 9118746214, 0, .7, 1 } } }, -- nadymanie
		g_p1gejzer = { { { 9118771564, 0, .7, 1.1, 1.6 } }, { { 9118772469, 0, .7, 1.1, 1.6 } }, { { 9118771837, 0, .7, 1.1, 1.6 } } },
		g_p1piach = { { { 9118771226, 0, .7, 1, 1.6 } }, { { 9118771237, 0, .7, 1, 1.6 } }, { { 9118770932, 0, .7, 1, 1.6 } } }, -- coś sunie pod piaskiem
		g_p1sep = { { { 9125598512, 0, .6, .7, 1.4 } }, { { 9125598509, 0, .6, .7, 1.4 } } },
		g_p1robal = { { { 9113986976, 0, .6, 1, 1.4 } }, { { 9113986549, 0, .6, 1, 1.4 } } },
		g_p1kosci = { { { 9113542363, 0, .6, 1 } }, { { 9113546532, 0, .6, 1 } } },
		g_p1ryk = { { { 9113980319, 0, .9, .7, 3 } }, { { 9113980480, 0, .9, .7, 3 } } }, -- czerw ryczy
		g_p1burk = { { { 9119641032, 0, .9, .7, 2 } }, { { 9119641401, 0, .9, .7, 2 } } }, -- burczy mu w brzuchu
		g_p1bek = { { { 9120003207, 0, .9, .8, 2 } }, { { 9120003461, 0, .9, .8, 2 } } },
		g_p1czka = { { { 9113415730, 0, .8, 1, 1.2 } }, { { 9113415312, 0, .8, 1, 1.2 } } },
		g_p1wir = { { { 9114057128, 0, .9, .8, 4 }, { 9118770347, 0, .5, .7, 3 } } }, -- wciąganie piasku
		g_p1ziemia = { { { 9112775181, 0, .8, 1.1, 2.6 } }, { { 9112775165, 0, .8, 1.1, 2.6 } } },
	},
	P = {
		p1skoczek = { cz = { "g_mysz", .4, 1.5 }, at = { "g_mysz", .8, 1.6 } },
		p1krzak = { cz = { "g_drzewo", .4, 1.6 }, at = { "g_drzewo", .8, 1.5 }, st = { p1rozpl = { "g_drzewopada", .5, 1.6 } } },
		p1rekin = { cz = { "g_p1piach", .5, 1.1 }, at = { "g_p1piach", .9, 1 }, st = { p1skacze = { "g_aligator", 1, .9 }, p1rzuca = { "g_aligator", .6, 1.3 } } },
		p1sep = { cz = { "g_p1sep", .5, 1 }, at = { "g_p1sep", .9, 1.1 }, st = { p1siedzi = { "g_brzuch", .8, 1.3 } } },
		p1jaszczur = { cz = { "g_syk", .4, 1.3 }, at = { "g_p1guma", 1, .9 }, st = { p1flak = { "g_p1balon", 1, 1 } } },
		p1skorpion = { cz = { "g_nozki", .6, .8 }, at = { "g_p1robal", 1, .9 }, st = { p1kluje = { "g_syk", 1, .8 } } },
		p1lejek = { cz = { "g_brzuch", .6, .8 }, at = { "g_p1robal", 1, .7 } },
	},
	B = {
		p1czerw = {
			ryczy = { "g_p1ryk", 1.4, .8 }, scena = { "g_p1ziemia", 1, .8 }, p1sunie = { "g_p1piach", 1.1, .7 }, p1klap = { "g_aligator", 1.2, .6 }, p1nurek = { "g_p1piach", 1, .8 },
			p1luk = { "g_p1ryk", 1, 1.15 }, p1lot = { "g_wiatr", 1, .8 }, p1zad = { "g_p1burk", 1, 1.2 }, p1krag = { "g_p1ziemia", 1.1, 1 }, p1supelek = { "g_p1bek", 1, 1.1 },
			p1kule = { "g_p1bek", 1.1, .9 }, p1wdech = { "g_wdech", 1.4, .5 }, p1dmucha = { "g_wiatr", 1.4, .6 }, p1wir = { "g_p1wir", 1.2, 1 }, p1czka = { "g_p1czka", 1.2, .9 },
			p1dwie = { "g_p1ryk", .9, 1.3 }, p1gryzie = { "g_aligator", 1.3, .75 }, p1rytm = { "g_p1ziemia", .9, 1.3 }, p1pada = { "g_p1burk", 1.1, .8 }, p1supel = { "g_p1piach", 1.2, .6 }, p1wezel = { "g_p1bek", 1.2, .75 }, oglusz = { "g_p1burk", 1, .9 },
		},
	},
	petla = { 9114057104, .4 },
	muzyka = { { 1837186979, .18 }, { 1847657331, .18 } },
	boss = { { 1838901247, .24 } },
}
