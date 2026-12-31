--!native
--!optimize 2
-- THE SUNKEN CENOTE: głosy potworów i pierzastego węża. Zapis jak w Glosy.luau; wszystkie dźwięki są z gry, nowych tu nie ma.
return {
	P = {
		a2rybka = { cz = { "g_babelki", .3, 1.6 }, at = { "pisk", .4, 1.6 }, st = { a2slizg = { "g_p1chlup", .6, 1.4 }, a2klapie = { "g_p1plask", .4, 1.7 } } },
		a2krab = { cz = { "g_p4brzdek", .3, 1.4 }, at = { "ciecie1", .5, 1.4 }, st = { a2zamach = { "g_goliat", .5, 1.5 }, a2wir = { "rzmetal", .6, 1.4 } } },
		a2rozdym = { cz = { "g_babelki", .4, 1 }, at = { "g_wdech", .5, 1.4 }, st = { a2puchnie = { "g_p1balon", .7, .9 }, a2pusta = { "g_p1pierd", .7, 1.5 } } },
		a2kapi = { cz = { "g_p2chrum", .4, 1.2 }, at = { "g_byk", .5, 1.5 }, st = { a2przys = { "g_wdech", .6, .9 }, a2plask = { "g_plusk", .8, .8 }, a2relaks = { "g_p2chrum", .5, .9 } } },
		a2wanna = { cz = { "g_babelki", .5, .8 }, at = { "g_plusk", .5, 1.4 } },
		a2wydra = { cz = { "g_p2chich", .4, 1.4 }, at = { "pisk", .5, 1.2 }, st = { a2rzuca = { "rzut", .5, 1.3 }, a2plecy = { "g_p1chlup", .6, 1 } } },
	},
	B = require(script.Parent.Azt2b).GLOSY,
}
