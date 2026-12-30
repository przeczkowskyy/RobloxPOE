# próba na kopii: wgrywa źródła jako moduły do tymczasowego folderu w trybie Edit, sprawdza składnię i uruchamia podany kod (X = folder ze skryptami)
import sys,json;sys.path.insert(0,'.');sys.dont_write_bytecode=True
import os;P_='ProbaX%d'%os.getpid()
import okno,studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
with SM.StudioMCP(timeout=60) as s:
    sid=okno.okno(s)['id'];c=lambda kod:s.call('execute_luau',dict(code=kod.replace('ProbaX',P_),datamodel_type='Edit',studio_id=sid))['text']
    c("local o=game.ServerStorage:FindFirstChild('ProbaX') if o then o:Destroy() end local f=Instance.new('Folder') f.Name='ProbaX' f.Parent=game.ServerStorage return 1")
    zl=[]
    for sc,kl,t in okno.zrodla():
        n='Gra' if not sc else sc[-1]
        rodz="game.ServerStorage.ProbaX"+(''.join("['%s']"%x for x in (['Gra']+sc)[:-1]) if sc else '')
        if kl=='LocalScript': t='if true then return {} end\n'+t if False else 'local function _() \n'+t+'\nend return {}'
        r=c("local p=%s local m=Instance.new('ModuleScript') m.Name='%s' m.Source=[====[\n%s]====] m.Parent=p return 'ok'"%(rodz,n,t))
        if 'ok' not in r: zl.append((n,r[:300]))
    print('błędy wgrania:',zl)
    print(c("local X=game.ServerStorage.ProbaX.Gra local z={} for _,m in {X,X.Rzeczy,X.Postac,X.Umiejetnosci,X.Kotek,X.Czary,X.Stany,X.Obraz,X.Lupy,X.Cel,X.Sklep,X.Ksiegi,X.Miasto,X.Targ,X.Skrytka,X.Mapa,X.Questy,X.Kartony,X.Panele,X.Miejsca} do local ok,e=pcall(require,m) if not ok then table.insert(z,m.Name..': '..tostring(e)) end end return 'bledy modulow: '..#z..' '..table.concat(z,' | ')"))
    for p in sys.argv[1:]: print(c("local X=game.ServerStorage.ProbaX.Gra\n"+open(p,encoding='utf8').read()))
    print(s.call('get_console_output',dict(studio_id=sid))['text'][-1500:])
    c("game.ServerStorage.ProbaX:Destroy() return 1")
