# pobiera skrypty z otwartego miejsca na dysk, tylko czyta: pobierz.py <nazwa okna, np. BlockyPaws> <folder> [spis | kod | wszystko]. Potrzebne, gdy ktoś zmieniał grę prosto w Studio
import sys,os,json,time;sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)));sys.dont_write_bytecode=True
import studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
KOR="local K={game.StarterPlayer.StarterPlayerScripts,game.ServerScriptService,game.ReplicatedFirst,game.ReplicatedStorage,game.StarterGui,game.Workspace} local L={} for _,k in K do for _,d in k:GetDescendants() do if d:IsA('LuaSourceContainer') then local n,p=d.Name,d.Parent while p~=k do n=p.Name..'/'..n p=p.Parent end L[#L+1]={k.Name..'/'..n,d} end end end table.sort(L,function(a,b) return a[1]<b[1] end) "
def main(nazwa,cel,co='wszystko'):
    with SM.StudioMCP(timeout=60) as s:
        for _ in range(15):   # tuż po połączeniu Studio bywa jeszcze bez nazwy
            x=[x for x in s.studios() if isinstance(x,dict) and nazwa in json.dumps(x)]
            if x: x=x[0];break
            time.sleep(1)
        else: sys.exit('nie widzę okna '+nazwa+': '+json.dumps(s.studios(),ensure_ascii=False)[:400])
        c=lambda kod:s.call('execute_luau',dict(studio_id=x['id'],datamodel_type='Edit',code=kod))['text']
        sp=[];i=1
        while 1:
            r=c(KOR+"local o={} for i=%d,math.min(#L,%d) do local d=L[i][2] o[#o+1]=table.concat({L[i][1],d.ClassName,#d.Source,tostring(d:GetAttribute('Skrot'))},'|') end return '<'..table.concat(o,'\\n')..'>'"%(i,i+59))
            w=[q.split('|') for q in r[r.index('<')+1:r.rindex('>')].split('\n') if q];sp+=w;i+=60
            if len(w)<60: break
        os.makedirs(cel,exist_ok=True);json.dump(sp,open(cel+'/spis.json','w',encoding='utf8'),ensure_ascii=False,indent=0)
        if co=='spis': return sp
        t0=time.time();N=60000
        for sc,kl,dl,sk in sp:
            dl=int(dl);p=cel+'/'+sc+'.'+('server' if kl=='Script' else 'client' if kl=='LocalScript' else 'modul')+'.luau'
            if co=='kod' and '/dane/' in sc: continue
            if os.path.exists(p) and os.path.getsize(p)==dl: continue
            cz=b'';b=0
            while len(cz)<dl:
                r=c(KOR+"for _,q in L do if q[1]=='%s' then local t=q[2].Source:sub(%d,%d) return '<'..buffer.tostring(game:GetService('EncodingService'):Base64Encode(buffer.fromstring(t)))..'>' end end"%(sc,len(cz)+1,len(cz)+N))
                import base64
                try: q=base64.b64decode(r[r.index('<')+1:r.rindex('>')],validate=True)
                except Exception: q=b''
                if not q:
                    b+=1;N=max(6000,N//2)
                    if b>6: print('NIE POBRANE',sc,r[:200]);break
                    continue
                cz+=q;time.sleep(.02)
            if len(cz)==dl: os.makedirs(os.path.dirname(p),exist_ok=True);open(p,'wb').write(cz)
        print('pobrane',len(sp),'w %.0f s, kawałek %d'%(time.time()-t0,N))
        return sp
if __name__=='__main__': main(*sys.argv[1:])
