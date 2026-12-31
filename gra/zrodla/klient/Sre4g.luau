--!native
--!optimize 2
-- Średniowiecze 4: głosy potworów i bossów (dźwięki, które gra już ma) i odgłosy tła. Muzyka jest w Dzwieki.luau.
return {
	dzwieki = {},
	P = {
		s4smyk = { cz = { "g_smok", .3, 2 }, at = { "g_wdech", .5, 1.7 }, st = { s4hik = { "g_pop", .7, 1.3 }, s4siad = { "pisk", .5, 1.5 } } },
		s4kurcz = { cz = { "puszka", .4, .8 }, at = { "g_kruk", .5, 1.4 }, st = { s4goly = { "g_piskK", .7, 1.3 }, s4wraca = { "puszka", .8, 1.1 } } },
		s4bracia = { cz = { "g_szczur", .4, 1.3 }, at = { "g_szczur", .6, 1.1 }, st = { s4kreci = { "g_zebatka", .6, 1.3 }, s4kloca = { "g_szczur", .8, 1.8 } } },
		s4troll = { cz = { "g_goliat", .5, 1.1 }, at = { "g_goliat", .8, .9 }, st = { s4foch = { "g_wdech", .7, .6 } } },
		s4pust = { cz = { "g_grzechot", .4, 1.7 }, at = { "g_grzechot", .6, 1.5 }, st = { s4krec = { "g_turla", .7, 1.8 }, s4zawrot = { "zloto", .5, 1.2 } } },
		s4sadza = { cz = { "g_smiechK", .3, 1.9 }, at = { "pyk", .5, .8 }, st = {} },
		s4komin = { cz = { "g_miech", .4, .7 }, at = { "g_miech", .7, .8 }, st = {} },
	},
	B = {
		s4smok = { ryczy = { "g_smok", 1.3, .7 }, s4przest = { "g_smok", 1.4, .6 }, s4zeby = { "g_smok", .6, 1.1 }, s4zryw = { "g_lopot", 1.2, .6 }, s4skapiec = { "zloto", 1, .8 }, s4podm = { "g_wdech", 1.1, .6 }, s4zlote = { "zloto", 1, 1 }, s4oddech = { "g_wdech", 1.2, .5 }, s4drzemka = { "g_miech", .8, .5 }, oglusz = { "g_smok", .8, 1.4 } },
	},
	petla = { 9114057104, .1 }, -- wiatr między skałami
	p1 = {
		dzwieki = {}, P = { s4zaloga = { cz = { "g_szczur", .5, 1.6 }, at = { "g_szczur", .6, 1.8 }, st = {} } },
		B = { s4berta = { ryczy = { "g_drzewo", 1.2, .5 }, s4przest = { "g_drzewo", 1.2, .6 }, s4lyzka = { "g_drzewo", .7, .8 }, s4dost = { "g_zebatka", .8, 1 }, s4zasieg = { "werbel", .8, 1 }, s4ratap = { "g_szczur", 1, 1.2 }, s4wielki = { "g_zebatka", 1, .7 }, oglusz = { "g_drzewopada", .8, 1.3 } } },
		petla = { 9114057104, .08 },
	},
	p2 = {
		dzwieki = {}, P = { s4golab = { cz = { "g_sowa", .5, 1.5 }, at = { "g_sowa", .6, 1.7 }, st = { s4leci = { "g_lopot", .7, 1.4 } } } },
		B = { s4basil = { ryczy = { "g_kruk", 1.3, .7 }, s4przest = { "g_kruk", 1.2, .8 }, s4dziob = { "g_kruk", .6, 1.1 }, s4wzrok = { "g_grzechot", 1, .7 }, s4piora = { "g_lopot", 1.1, .8 }, s4waz = { "g_syk", 1, .8 }, s4slad = { "g_grzechot", 1, .6 }, oglusz = { "g_kruk", .9, 1.6 } } },
		petla = { 9114057104, .1 },
	},
}
