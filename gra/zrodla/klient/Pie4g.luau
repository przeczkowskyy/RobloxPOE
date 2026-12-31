--!native
--!optimize 2
-- Wesołe miasteczko grzeszników: głosy potworów i trzech bossów krainy oraz szum tła. Zapis jak w Dzwieki.luau i Glosy.luau; same nagrania, które gra już ma (ProSoundEffects). Muzykę dobiera Dzwieki.luau.
local P = {
	i4klaun = { cz = { "g_smiechK", .3, 1.8 }, at = { "g_smiechK", .8, 1.6 }, st = { i4kuli = { "g_turla", .6, 1.5 }, i4zwisa = { "g_dzwon", .4, 2 } } },
	i4balon = { cz = { "g_piskK", .25, 1.8 }, at = { "g_piskK", .7, 1.6 }, st = { i4dmucha = { "g_wdech", .8, 1.3 }, i4flak = { "g_p5kaszel", .6, 1.6 } } },
	i4noga = { cz = { "g_smiechM", .3, 1.5 }, at = { "g_smiechM", .8, 1.3 }, st = { i4tup = { "drewno", .8, .8 }, i4pada = { "g_piskK", .8, 1.1 } } },
	i4popc = { cz = { "g_babelki", .3, 1.3 }, at = { "g_pop", .9, .7 }, st = { i4para = { "g_p4para", .9, 1 }, i4dymi = { "g_p5kaszel", .7, .8 } } },
	i4lapa = { cz = { "g_p4tryby", .3, 1.2 }, at = { "g_p4tik", .8, 1 } },
	i4plusz = { cz = { "g_piskK", .3, 1.6 }, at = { "g_piskK", .8, 1.8 } },
	i4krolik = { cz = { "g_piskK", .25, 1.2 }, at = { "rzut", .8, 1.1 }, st = { i4nurek = { "g_pop", .6, 1.5 }, i4dyszy = { "g_p5wdech", .6, 1.5 } } },
	i4rekin = { cz = { "g_p4szklo", .3, 1.4 }, at = { "g_slina", .9, 1.3 }, st = { i4mierzyr = { "g_p4szklo", .8, 1.2 }, i4trzep = { "g_plusk", .8, 1.2 } } },
	i4lufa = { cz = { "ogien", .4, 1.6 } },
}
local B = {
	i4boris = {
		ryczy = { "g_borsuk", 1.1, .6 }, i4zongl = { "g_borsuk", .5, 1.1 }, i4armata = { "g_borsuk", .8, 1.3 }, i4mierzy = { "werbel", .8, 1 }, i4leci = { "g_piskK", 1.1, .7 }, i4wbity = { "g_p5kaszel", 1, .7 },
		i4brzuch = { "g_borsuk", .9, .8 }, i4konfeti = { "g_smiechM", .8, .7 }, i4ogon = { "g_piskK", 1.1, .9 }, i4fajer = { "g_smiechM", 1, .9 }, oglusz = { "g_borsuk", .8, .5 },
	},
	i4jinx = {
		ryczy = { "g_smiechK", 1.1, .8 }, i4wach = { "g_smiechK", .4, 1.2 }, i4szukaj = { "g_smiechK", .9, .9 }, i4wrozy = { "g_p5znak", .9, .8 }, i4drabiny = { "g_smiechK", .7, 1 }, i4koty = { "g_p5pstryk", 1, 1 },
		i4zycz = { "g_smiechK", 1.1, .7 }, oglusz = { "g_piskK", .9, .7 },
	},
	i4razzle = {
		ryczy = { "g_smiechM", 1.1, .8 }, i4bat = { "g_smiechM", .4, 1.2 }, i4cyrk = { "g_smiechM", .9, 1 }, i4slonie = { "g_p5czar", .8, 1.1 }, i4noze = { "g_smiechM", .7, 1.1 }, i4brawa = { "g_p5brawo", 1, 1 }, i4kocha = { "g_smiechM", .8, 1.4 },
		i4trapez = { "zryw", 1, .7 }, i4auta = { "g_smiechK", 1.1, 1.2 }, oglusz = { "g_p5kaszel", 1, .8 },
	},
}
return { P = P, B = B, petla = { 9112764823, .16 } }
