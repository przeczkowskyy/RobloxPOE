--!native
--!optimize 2
-- SMOKING MOUNTAIN: głosy potworów i wulkanu. Zapis jak w Dzwieki.luau i Glosy.luau; same istniejące dźwięki, muzyka jest w Dzwieki.luau.
return {
	P = {
		a4chili = { cz = { "g_nozki", .5, 1.5 }, at = { "ogien", .7, 1.4 }, st = { a4gryzie = { "g_trzask", .6, 1.5 }, a4panika = { "g_piskK", .7, 1.6 }, a4dysze = { "g_wdech", .6, 1.6 } } },
		a4gornik = { cz = { "grzeb", .3, 1.5 }, at = { "g_smiechK", .6, 1.4 }, st = { a4rzuca = { "g_smiechK", .8, 1.3 }, a4glosuje = { "g_smiechM", .4, 1.8 }, a4kilof = { "g_kamien", .6, 1.4 } } },
		a4kaktus = { cz = { "g_liscie", .4, .9 }, at = { "g_liscie", .7, .7 }, st = { a4tuli = { "g_wdech", .8, .9 }, a4rumieni = { "g_piskK", .5, .8 }, a4smutny = { "g_wielblad", .4, 1.6 } } },
		a4salam = { cz = { "g_babelki", .4, 1.2 }, at = { "g_slina", .8, .9 }, st = { a4nurkuje = { "g_babelki", .9, .8 }, a4skok = { "g_plusk", .8, 1 } } },
		a4iskra = { cz = { "ogien", .2, 1.8 }, at = { "ogien", .4, 1.6 } },
		a4kopiec = { cz = { "g_babelki", .4, .6 }, at = { "g_brzuch", .8, .7 }, st = { rodzi = { "g_brzuch", 1, .8 } } },
		a4gar = { cz = { "g_babelki", .4, 1 }, at = { "g_p4para", .8, 1 }, st = { a4gwizdze = { "g_p4para", 1, 1.6 }, a4pusty = { "g_patelnia", .6, .8 } } },
	},
	B = { a4popo = {
		ryczy = { "g_smok", 1.4, .5 }, scena = { "g_brzuch", 1, .5 }, a4pzamach = { "g_lew", .5, .6 }, a4pcisn = { "g_brzuch", 1, .8 }, a4perup = { "g_smok", 1.3, .55 }, a4pkicha = { "g_wdech", 1.1, .6 }, a4prz = { "g_lew", .9, .55 }, a4pmrucz = { "g_brzuch", 1.3, .45 },
		a4pklak = { "g_slina", 1, .5 }, a4pbis = { "g_brzuch", 1.2, .6 }, a4pogon = { "g_lew", .7, .7 }, a4pokno = { "g_wielblad", .9, .6 }, a4pprzest = { "g_smok", 1.3, .45 }, oglusz = { "g_goliat", 1, 1.3 },
	} },
}
