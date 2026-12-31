--!native
--!optimize 2
-- Kuźnie: głosy potworów i trzech bossów krainy oraz szum tła. Zapis jak w Dzwieki.luau i Glosy.luau; same nagrania, które gra już ma (ProSoundEffects), muzykę dobiera Dzwieki.luau.
local P = {
	i2iskr = { cz = { "g_smiechK", .3, 1.8 }, at = { "g_smiechK", .8, 1.7 }, st = { i2stopy = { "g_p2ssie", .5, 1.3 } } },
	i2miech = { cz = { "g_miech", .3, 1.2 }, at = { "g_wdech", .8, .9 }, st = { i2flak = { "g_p5wieko", .7, .6 } } },
	i2kow = { cz = { "g_kamien", .3, .8 }, at = { "g_borsuk", .8, .8 }, st = { i2plecy = { "g_borsuk", .8, 1.6 } } },
	i2wozek = { cz = { "g_zebatka", .3, 1.4 }, at = { "g_mysz", .9, .8 }, st = { i2oszol = { "g_mysz", .7, .6 } } },
	i2hut = { cz = { "ogien", .3, .7 }, at = { "g_p5kaszel", .8, .7 } },
	i2zar = { cz = { "g_piskK", .2, 1.8 }, at = { "g_piskK", .6, 1.6 } },
	i2magn = { cz = { "g_prad", .25, 1.4 }, at = { "g_smiechM", .7, 1.3 }, st = { i2pcha = { "g_smiechM", .9, 1.1 } } },
	i2wegl = { at = { "g_piskK", .5, 1.3 } },
	i2kociol = { cz = { "g_babelki", .3, .9 }, at = { "g_babelki", .9, 1.3 }, st = { i2gwizd = { "g_p5wieko", .9, 1.8 }, i2zupa = { "g_piskK", .7, .8 } } },
}
local B = {
	i2lanc = {
		ryczy = { "g_wilk", 1.1, .6 }, i2trzask = { "g_borsuk", .8, .6 }, i2sala = { "g_wilk", 1, .75 }, i2wspin = { "g_borsuk", .9, .8 }, i2kula = { "g_goliat", .8, .9 }, i2obroza = { "g_wilk", .9, .9 },
		i2splat = { "g_wilk", 1, 1.5 }, i2gniew = { "g_wycie", 1.1, .7 }, oglusz = { "g_wilk", .9, 1.4 },
	},
	i2kowal = {
		ryczy = { "g_goliat", 1.1, .7 }, i2iskry = { "g_goliat", .6, 1 }, i2kuje = { "g_smiechM", .8, .7 }, i2bieg = { "g_goliat", .5, 1.2 }, i2bij1 = { "g_goliat", .8, 1 }, i2bij2 = { "g_goliat", .8, 1.1 }, i2bij3 = { "g_goliat", .9, .8 }, i2bij4 = { "g_goliat", .8, .9 },
		i2miechy = { "g_wdech", 1.1, .7 }, i2wiadro = { "g_smiechM", 1, 1.2 }, i2miecze = { "g_smiechM", .9, .8 }, i2pekl = { "g_p5kaszel", 1.1, .7 }, i2gniewk = { "g_goliat", 1.2, .6 }, oglusz = { "g_p5kaszel", 1, .8 },
	},
	i2paszcza = {
		ryczy = { "g_smok", 1.1, .5 }, i2odlew = { "g_goliat", .7, .6 }, i2lapy = { "g_goliat", 1, .55 }, i2ruszt = { "g_smok", .8, .6 }, i2goraco = { "g_smok", 1, .45 }, i2kipi = { "g_smok", 1.1, .7 }, i2karmi = { "g_brzuch", 1.1, .5 },
		i2kes = { "g_aligator", 1, .5 }, i2spust = { "g_babelki", 1, .5 }, i2glod = { "g_owca", 1, .5 }, i2kap = { "g_owca", 1.2, .6 }, i2gniewp = { "g_smok", 1.2, .5 }, oglusz = { "g_owca", 1, .6 },
	},
}
return { P = P, B = B, petla = { 9113732046, .2 } }
