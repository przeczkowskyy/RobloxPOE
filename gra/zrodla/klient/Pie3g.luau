--!native
--!optimize 2
-- Lodowe dno: głosy potworów i trzech bossów krainy oraz szum tła. Zapis jak w Dzwieki.luau i Glosy.luau; same nagrania, które gra już ma (ProSoundEffects), muzykę dobiera Dzwieki.luau.
local P = {
	i3rozek = { cz = { "g_smiechK", .3, 1.3 }, at = { "g_smiechK", .8, 1.2 }, st = { i3pusty = { "g_p2ssie", .6, 1.1 } } },
	i3balw = { cz = { "g_smiechM", .3, 1.5 }, at = { "g_smiechM", .7, 1.4 }, st = { i3szuka = { "g_owca", .6, 1.5 } } },
	i3mors = { cz = { "g_byk", .3, .7 }, at = { "g_byk", .8, .6 }, st = { i3tkwi = { "g_brzuch", .9, 1.2 } } },
	i3nart = { cz = { "g_mysz", .3, .9 }, at = { "g_smiechK", .8, 1.5 }, st = { i3lezy = { "g_mysz", .8, .6 } } },
	i3zamr = { cz = { "g_babelki", .25, .5 }, at = { "g_p5wieko", .8, .7 } },
	i3kost = { cz = { "g_piskK", .2, 1.9 }, at = { "g_piskK", .5, 1.7 } },
	i3pakow = { cz = { "g_smiechK", .3, 1.6 }, at = { "g_smiechK", .8, 1.4 }, st = { i3klei = { "g_piskK", .7, .8 } } },
	i3foka = { cz = { "g_wilk", .25, 1.7 }, at = { "g_wilk", .7, 1.4 }, st = { i3klaszcze = { "g_p2klask", .8, 1.2 } } },
}
local B = {
	i3prima = {
		ryczy = { "g_p5brawo", 1.1, 1 }, i3pir = { "g_p3smig", .7, 1.4 }, i3fig = { "g_skrzypce", .9, 1.2 }, i3uklon = { "g_p5brawo", .9, 1.1 }, i3axel = { "g_smiechK", .7, .8 }, i3roze = { "g_p5brawo", 1, 1 }, i3upad = { "g_piskK", 1, .6 },
		i3spot = { "g_skrzypce", 1, .8 }, i3duet = { "g_skrzypce", 1, 1.4 }, i3gniewb = { "g_piskK", 1.1, .5 }, oglusz = { "g_piskK", .9, .7 },
	},
	i3dziad = {
		ryczy = { "g_p5kaszel", 1.1, .6 }, i3haki = { "g_borsuk", .5, .7 }, i3polow = { "g_smiechM", .8, .7 }, i3pila = { "g_borsuk", .8, .6 }, i3zupa = { "g_p1siorb", 1, .8 }, i3siec = { "g_smiechM", .8, .8 }, i3ten = { "g_wieloryb", 1.1, .7 },
		i3wciag = { "g_owca", 1.1, .6 }, i3kostka = { "g_lod", 1, .7 }, i3opar = { "g_p5kaszel", 1.1, .9 }, i3gniewd = { "g_goliat", 1, .8 }, oglusz = { "g_p5kaszel", 1, .8 },
	},
	i3kramp = {
		ryczy = { "g_goliat", 1.1, .6 }, i3miot = { "g_goliat", .5, .8 }, i3golo = { "g_wdech", 1.2, .5 }, i3worek = { "g_smiechM", .9, .6 }, i3wsad = { "g_smiechM", 1.1, .7 }, i3prez = { "g_smiechM", .9, .75 }, i3lista = { "g_goliat", .7, .9 },
		i3strzep = { "g_lew", .9, .7 }, i3lampki = { "g_smiechM", 1, .55 }, i3lezyk = { "g_owca", 1.2, .5 }, i3gniewu = { "g_goliat", 1.2, .5 }, oglusz = { "g_owca", 1, .55 },
	},
}
return { P = P, B = B, petla = { 9113732046, .16 } }
