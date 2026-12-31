--!native
--!optimize 2
-- Popielna brama: głosy potworów i trzech bossów krainy oraz szum tła. Zapis jak w Dzwieki.luau i Glosy.luau; same nagrania, które gra już ma (ProSoundEffects), muzykę dobiera Dzwieki.luau.
local P = {
	i1diab = { cz = { "g_smiechK", .3, 1.5 }, at = { "g_smiechK", .8, 1.35 }, st = { i1znika = { "g_pop", .7, 1.1 }, i1kluje = { "rzut", .7, 1.3 } } },
	i1waliz = { cz = { "g_upior", .3, 1.5 }, at = { "g_upior", .8, 1.3 }, st = { i1bez = { "g_smiechK", .6, .9 } } },
	i1cerb = { cz = { "g_wilk", .3, 1.7 }, at = { "g_wilk", .9, 1.5 }, st = { i1kloca = { "g_borsuk", .9, 1.5 } } },
	i1swiec = { cz = { "g_babelki", .3, .8 }, at = { "ogien", .7, 1.3 }, st = { i1ciemny = { "g_piskK", .6, 1.2 }, i1zapala = { "ogien", .7, 1.5 } } },
	i1auto = { cz = { "g_p5buczy", .3, 1 }, at = { "g_p2monety", .8, 1.2 } },
	i1bilet = { at = { "papier", .8, 1.6 } },
	i1adw = { cz = { "g_smiechM", .3, 1.6 }, at = { "g_smiechM", .8, 1.4 } },
	i1swiad = { cz = { "g_piskK", .3, 1.6 }, at = { "g_piskK", .7, 1.4 } },
	i1bram = { cz = { "g_goliat", .3, 1.2 }, at = { "g_goliat", .7, 1 }, st = { i1stempel = { "g_goliat", 1, .8 } } },
	i1sloj = { cz = { "g_piskK", .5, 1.4 } },
	i1falsz = { cz = { "zloto", .2, 1.5 }, at = { "g_p5klap", .8, 1.6 } },
}
local B = {
	i1purron = {
		ryczy = { "g_smok", 1, .7 }, i1wioslo = { "g_drzewo", .7, .8 }, i1prosi = { "g_smiechM", .8, .6 }, i1licz = { "g_smiechM", .9, .8 }, i1lodz = { "g_p2fala", .9, .9 }, i1dusze = { "g_upior", 1, .75 },
		i1tyka = { "g_drzewo", .9, 1.2 }, i1gniew = { "g_smok", 1.1, .6 }, oglusz = { "g_smiechM", .8, .5 },
	},
	i1lowca = {
		ryczy = { "g_smiechK", 1, .7 }, i1siatka = { "g_smiechK", .6, .9 }, i1lapie = { "g_smiechM", .8, 1.2 }, i1goni = { "g_smiechK", 1, .75 }, i1sloje = { "g_smiechM", .8, 1 }, i1motyle = { "g_smiechM", .8, 1.3 },
		i1szpilki = { "g_smiechK", .7, .8 }, i1zdziw = { "g_p5kaszel", 1, 1 }, i1gniewl = { "g_smiechK", 1.1, .6 }, oglusz = { "g_p5kaszel", 1, .9 },
	},
	i1sedzia = {
		ryczy = { "g_lew", 1, .8 }, i1mlotek = { "g_lew", .5, 1.1 }, i1order = { "g_goliat", 1, .9 }, i1szala = { "g_p5znak", .9, .8 }, i1werdykt = { "g_kruk", .8, .7 }, i1akta = { "papier", 1.1, .7 },
		i1wolaj = { "g_goliat", .8, 1.1 }, i1ksiega = { "ksiega", 1.1, .6 }, i1odrzut = { "g_owca", 1.1, 1.1 }, i1gniews = { "g_lew", 1.1, .7 }, oglusz = { "g_owca", 1, .9 },
	},
}
return { P = P, B = B, petla = { 9113732046, .2 } }
