--!native
--!optimize 2
-- Ostatnia brama: głosy potworów i bossów krainy oraz szum tła. Zapis jak w Dzwieki.luau i Glosy.luau; same nagrania, które gra już ma (ProSoundEffects). Muzykę dobiera Dzwieki.luau.
local P = {
	i5kic = { cz = { "g_smiechK", .3, 1.9 }, at = { "g_smiechK", .8, 1.8 }, st = { i5gwizd = { "g_wiatr", .4, 2 }, i5mierzy = { "bron", .5, 1.6 } } },
	i5straz = { cz = { "rzmetal", .3, .8 }, at = { "bron", .8, .7 }, st = { i5zamach = { "zryw", .8, .6 }, i5utknal = { "g_p5kaszel", .7, .8 } } },
	i5zjawa = { cz = { "g_p5placz", .3, 1.2 }, at = { "g_upior", .8, 1.2 }, st = { i5smark = { "g_p5placz", .8, 1.4 } } },
	i5garg = { cz = { "g_kamien", .3, .8 }, at = { "g_slina", .8, .8 }, st = { i5gulgo = { "g_babelki", .8, .8 }, i5wzbija = { "g_lopot", .9, .8 } } },
	i5klapa = { cz = { "g_p5klap", .4, 1 }, at = { "g_p5klap", .8, 1.2 } },
	i5brat = { cz = { "g_piskK", .25, 1.8 }, at = { "g_piskK", .7, 2 } },
	i5kula = { cz = { "g_p5lancuch", .3, 1.2 }, at = { "rzmetal", .8, .8 }, st = { i5zaczep = { "g_p5lancuch", .8, 1.4 }, i5plask = { "g_p5kaszel", .6, .7 } } },
	i5boks = { cz = { "g_smiechK", .3, 1.2 }, at = { "zryw", .5, 1.5 }, st = { i5garda = { "g_smiechK", .6, 1 }, i5sapie = { "g_p5kaszel", .6, 1.4 } } },
	i5klod = { cz = { "g_p5lancuch", .3, 1.4 }, at = { "rzmetal", .6, 1.2 } }, i5banka = { cz = { "g_babelki", .4, 1.3 }, at = { "g_pop", .7, .8 } },
	i5hers = { cz = { "g_smiechK", .3, 1.3 } },
}
local B = {
	i5hiss = {
		ryczy = { "g_smiechK", 1.1, .8 }, i5drap = { "g_piskK", .5, 1.2 }, i5nic = { "g_smiechK", .9, 1.1 }, i5zamiana = { "g_smiechK", .7, 1.3 }, i5tango = { "g_smiechK", .8, .9 }, i5duet = { "g_wycie", .8, 1.6 }, i5zalew = { "g_smiechK", 1.1, .7 },
		i5lezy = { "g_piskK", 1, .8 }, oglusz = { "g_piskK", .8, .7 },
	},
	i5nine = {
		ryczy = { "g_lew", 1.2, .7 },
		i5lapsko = { "g_lew", .5, 1.3 }, i5ogony = { "g_lew", 1, .8 }, i5klaki = { "g_p5kaszel", 1, .7 }, i5pazury = { "g_lew", .8, 1.2 }, i5wazony = { "g_smiechK", .7, .8 }, i5ogorek = { "g_piskK", 1, .8 }, i5welna = { "g_smiechK", .8, 1.2 },
		i5bochen = { "g_brzuch", 1, 1.6 }, i5wir = { "g_wycie", .7, 2 }, i5dziewiec = { "g_piskK", .8, 1.7 }, i5ginie = { "g_p5wdech", 1, 1 }, oglusz = { "g_piskK", .7, 1 },
	},
	-- trzy głowy, trzy głosy: SPIKE warczy, DROOLER mlaska i popiskuje, OLD GROWL chrypi
	i5cer = { ryczy = { "g_lew", 1.3, .65 }, i5klapie = { "g_borsuk", 1, .75 }, i5trzepie = { "g_borsuk", 1.2, .9 }, i5lont = { "g_smok", .9, .9 }, i5hotdog = { "g_wilk", 1, .7 }, i5tup = { "g_lew", .8, .7 }, i5kopie = { "g_borsuk", .8, 1.2 }, oglusz = { "g_piskK", .9, .7 } },
	i5cer2 = { ryczy = { "g_wilk", 1.2, .8 }, i5lize = { "g_slina", 1, 1 }, i5kaluze = { "g_wilk", 1, 1.1 }, i5slizg = { "g_piskK", 1, 1.2 }, i5banki = { "g_babelki", 1, 1 }, i5smigla = { "g_wilk", .9, 1.3 }, i5oddech = { "g_miech", 1, .6 }, oglusz = { "g_piskK", .9, .9 } },
	i5cer3 = { ryczy = { "g_wycie", 1.2, .6 }, i5szczek = { "g_wilk", 1, .5 }, i5wycie = { "g_wycie", 1.1, .7 }, i5owce = { "g_p5wdech", 1, .6 }, i5sny = { "g_borsuk", 1, .45 }, i5trojka = { "g_lew", 1, .7 }, oglusz = { "g_borsuk", .8, .5 } },
}
return { P = P, B = B, petla = { 9113732046, .22 } }
