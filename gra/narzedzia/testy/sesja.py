# jedna sesja Play: po kolei do każdego poziomu, do bossa, kilka sekund walki, zrzut, czas klatki, pamięć i błędy z konsoli. sesja.py [sekundy] poziom...
import sys,os,time,json,re
N=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); sys.path.insert(0,N); os.environ['OKNO']='BlockyPaws'
import okno as OK, studio_mcp as SM
OK.OKNO='BlockyPaws'; sys.stdout.reconfigure(encoding='utf8')
O=os.path.join(os.environ.get('TEMP','.'),'sesja_play','').replace('\\','/'); os.makedirs(O,exist_ok=True)
a=sys.argv[1:]; SEK=float(a.pop(0)); 
PRE=('las','pus','sre','azt','pie')
# prosi serwer o obraz krainy i czeka, aż dojadą wszystkie części
CZEKAJ="""local n='%s' local r=game.ReplicatedStorage.Konto.Kraina local g=game.Players.LocalPlayer.PlayerGui r:FireServer(n)
local t,ile,od=os.clock(),0,os.clock() repeat task.wait(.1) local k=g:FindFirstChild('Krainy') local f=k and k:FindFirstChild(n) local q=f and #f:GetChildren() or 0 if q~=ile then ile,od=q,os.clock() end until ile>0 and os.clock()-od>1 or os.clock()-t>10 return ile"""
SMIEC=re.compile('DataStore|203785492|Asset type|Game St')
with SM.StudioMCP(timeout=90) as s:
    sid=OK.okno(s)['id']; c=lambda n,**k:s.call(n,dict(k,studio_id=sid)); L=lambda k:c('execute_luau',code=k,datamodel_type='Client')['text']
    daj=lambda t:L("workspace:SetAttribute('Daj','%s') return 1"%t)
    byly=set()
    for n in a:
        t=time.time(); at='atlas'+(n[3] if n[:3]=='las' else n[:4]); L(CZEKAJ%(at if n[:3] in PRE and not (n[:3]=='pus' and len(n)==4) else n))
        daj('miejsce:%s lvl:95 set:hp:99999 rana:9999:999'%n); time.sleep(4.5)
        daj('boss:4:0'); time.sleep(1); daj('rana:9999:999'); L("workspace:SetAttribute('Auto',true) return 1"); ms=[]
        for i in range(int(SEK)):
            time.sleep(1); 
            if i%4==3: daj('rana:9999:999')
            m=re.search(r'[\d.]+',L("return tostring(workspace:GetAttribute('MsKlatki'))")); ms.append(float(m[0]) if m else 0)
            if i==int(SEK)//2:
                r=c('screen_capture',capture_id='k',datamodel_type='Client')
                if r['images']: open(O+n+'.png','wb').write(r['images'][0])
        st=L("return tostring(workspace:GetAttribute('Stan')):sub(1,14)..' | '..(tostring(workspace:GetAttribute('Stan')):match('sterta %d+') or '-')..' dźwięki '..math.floor(game:GetService('Stats'):GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.Sounds))..' lua '..math.floor(game:GetService('Stats'):GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.LuaHeap))")
        L("workspace:SetAttribute('Auto',nil) return 1")
        k=[x for x in c('get_console_output')['text'].split('\n') if x.strip() and not SMIEC.search(x) and x not in byly]; byly|=set(k)
        print(f"{n} [{time.time()-t:.0f}s] ms max {max(ms)} śr {sum(ms)/len(ms):.1f} | {st} | {' // '.join(k)[:500]}",flush=True)
