--!native
--!optimize 2
-- THE BALL COURT: głosy potworów i trenera. Zapis jak w Glosy.luau; wszystkie dźwięki są z gry, nowych tu nie ma.
return {
	P = {
		a3chili = { cz = { "pisk", .25, 1.4 }, at = { "g_syk", .5, 1.4 }, st = { a3zapal = { "g_wdech", .5, 1.7 }, a3pali = { "ogien", .6, 1.5 }, a3dyszy = { "g_wycie", .3, 2 } } },
		a3panc = { cz = { "g_p2chrum", .3, 1.3 }, at = { "g_goliat", .4, 1.6 }, st = { a3zwija = { "g_p2pstryk", .5, .8 }, a3toczy = { "g_turla", .7, 1.3 }, a3plecy = { "g_wycie", .4, 1.6 } } },
		a3kubek = { cz = { "g_babelki", .3, 1.2 }, at = { "g_slina", .5, 1.1 }, st = { a3chlust = { "g_plusk", .7, 1.2 }, a3dolewa = { "g_babelki", .7, .9 } } },
		a3indyk = { cz = { "g_kruk", .35, 1.3 }, at = { "g_kruk", .5, 1.1 }, st = { a3lewy = { "g_goliat", .4, 1.6 }, a3hak = { "g_kruk", .7, .9 }, a3pada = { "g_wycie", .5, 1.5 } } },
		a3cukier = { cz = { "g_p2chich", .3, 1.8 }, at = { "g_pop", .4, 1.6 } },
		a3pinata = { cz = { "g_nozki", .2, .8 }, at = { "g_p5klap", .4, 1.4 } },
		a3gracz = { cz = { "g_p2chrum", .4, 1.1 }, at = { "g_lew", .4, 1.6 }, st = { a3kopie = { "g_goliat", .5, 1.3 }, a3szuka = { "g_kruk", .3, 1.5 } } },
		a3pila = { cz = { "g_p1balon", .1, 1.4 }, at = { "g_p1balon", .3, 1.2 } },
	},
	B = require(script.Parent.Azt3b).GLOSY,
}
