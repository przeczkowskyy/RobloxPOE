--!native
--!optimize 2
-- Średniowiecze 5: głosy potworów i bossów (dźwięki, które gra już ma) i odgłosy tła. Muzyka jest w Dzwieki.luau.
return {
	dzwieki = {},
	P = {
		s5paz = { cz = { "g_mysz", .3, 1.4 }, at = { "g_mysz", .5, 1.6 }, st = { s5potyk = { "g_piskK", .6, 1.5 } } },
		s5straz = { cz = { "g_goliat", .3, 1.6 }, at = { "g_goliat", .6, 1.4 }, st = { s5spi = { "g_miech", .6, .5 } } },
		s5swiecz = { cz = { "rzmetal", .3, 1.6 }, at = { "g_syk", .5, 1.4 }, st = { s5ciemno = { "g_piskK", .5, 1.9 }, s5pali = { "g_syk", .5, 1.9 } } },
		s5stol = { cz = { "drewno", .4, .7 }, at = { "g_drzewo", .7, 1.2 }, st = { s5bryka = { "g_grzechot", .7, 1.5 }, s5wierzga = { "drewno", .8, 1.3 } } },
		s5zabaw = { cz = { "g_zebatka", .2, 2 }, at = { "rzmiecz", .3, 1.9 }, st = { s5zwis = { "g_zebatka", .4, .8 } } },
		s5gniaz = { cz = { "g_zebatka", .4, 1.3 }, at = { "g_zebatka", .7, 1.5 }, st = {} },
		s5krzak = { cz = { "g_liscie", .4, 1.2 }, at = { "g_liscie", .8, 1.4 }, st = { s5otrzep = { "g_liscie", .8, 1.7 } } },
		s5herold = { cz = { "g_kruk", .3, 1.6 }, at = { "g_wdech", .6, 1.3 }, st = { s5kaszle = { "g_kruk", .7, 1.9 } } },
	},
	B = {
		s5krol = { ryczy = { "g_lew", 1.2, 1.2 }, s5przest = { "g_smiechM", 1.2, 1 }, s5tupL = { "drewno", .7, .6 }, s5tupP = { "drewno", .7, .6 }, s5dywan = { "g_smiechM", .7, 1.3 }, s5gward = { "werbel", .8, 1 }, s5piecz = { "g_smiechK", .8, .9 }, s5rodeo = { "g_byk", 1, 1.2 }, oglusz = { "g_piskK", 1, .9 } },
		s5zamcz = { ryczy = { "g_smok", 1.3, .55 }, s5przest = { "g_smok", 1.2, .6 }, s5most = { "g_zebatka", .8, .7 }, s5lucz = { "rzluk", .9, .8 }, s5zupa = { "g_babelki", 1, .8 }, s5bakr = { "g_smok", .7, .8 }, s5piesc = { "g_kamien", 1, .6 }, s5doma = { "g_kroki", 1, .5 }, s5meble = { "g_smiechM", 1.2, .7 }, oglusz = { "g_kamien", 1, .8 } },
	},
	petla = { 9113732046, .1 }, -- przeciąg na korytarzach
	p1 = {
		dzwieki = {}, P = { s5klucz = { cz = { "g_skrzydelka", .5, 1.4 }, at = { "rzmetal", .5, 1.9 }, st = {} } },
		B = { s5chest = { ryczy = { "g_drzewo", 1.2, .5 }, s5przest = { "g_smiechM", 1.2, .8 }, s5klap = { "g_drzewo", .7, 1.2 }, s5przeb = { "g_smiechM", .9, 1.3 }, s5monety = { "zloto", 1, .8 }, s5zamek = { "g_zebatka", 1, .8 }, s5szybko = { "werbel", .8, 1.3 }, oglusz = { "g_zaba", .9, .7 } } },
		petla = { 9113732046, .1 },
	},
	p2 = {
		dzwieki = {}, P = { s5pudlo = { cz = { "g_zebatka", .3, 1.8 }, at = { "g_pop", .7, .8 }, st = {} } },
		B = { s5jing = { ryczy = { "g_smiechM", 1.2, 1.4 }, s5przest = { "g_smiechK", 1.1, 1.3 }, s5berlo = { "g_smiechM", .7, 1.7 }, s5naopak = { "g_dzwon", 1.1, 1.5 }, s5zongl = { "g_skrzypce", .9, 1.4 }, s5pudla = { "g_zebatka", 1, 1.4 }, s5torty = { "g_slina", .9, 1.2 }, s5szczudla = { "g_smiechM", 1.1, 1.1 }, oglusz = { "g_piskK", 1.1, 1.2 } } },
		petla = { 9112764823, .12 }, -- wieczór na dziedzińcu
	},
}
