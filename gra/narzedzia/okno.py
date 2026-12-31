"""Okno Studio z makietą: python okno.py stan | luau <Edit|Client|Server> plik.luau|"kod" | graj | stop | zrzut plik.png | konsola"""
import sys,os,json,time
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import studio_mcp as SM
sys.stdout.reconfigure(encoding='utf-8')
OKNO=os.environ.get('OKNO','Makieta')   # inne okno: OKNO=BlockyPaws python okno.py ...
ZR=os.environ.get('ZRODLA') or os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'zrodla')
def okno(s,t=30):
    k=time.time()
    while 1:
        o=[x for x in s.studios() if isinstance(x,dict) and OKNO in json.dumps(x)]
        if o: return o[0]
        if time.time()-k>t: sys.exit('Nie widzę okna '+OKNO+': '+json.dumps(s.studios(),ensure_ascii=False)[:600])
        time.sleep(1)
def zrodla():
    b=os.path.join(ZR,'klient');w=[]
    for d,_,fs in os.walk(b):
        for f in fs:
            sc=[x for x in os.path.relpath(d,b).replace('\\','/').split('/') if x!='.'];n=f[:-5]
            t=open(os.path.join(d,f),encoding='utf-8').read()
            if n=='init.client': w.append((sc,'LocalScript',t))
            elif n=='init': w.append((sc,'ModuleScript',t))
            else: w.append((sc+[n],'ModuleScript',t))
    return sorted(w,key=lambda x:len(x[0]))
def lekkie(sceny=''):
    # źródła do testów: plansze, których test nie używa, dostają tylko dane do mapy (test zostawia wtedy w pamięci Studia trzy razy mniej)
    import re
    ma={'zaulek','trening',os.environ.get('MIEJSCE','proba')}
    def zbedne(sc): return len(sc)==3 and sc[0]=='dane' and sc[1] not in ma and sc[1] not in sceny and not re.match('mapka|paleta',sc[2])
    return [x for x in zrodla() if os.environ.get('PLANSZE')=='1' or not zbedne(x[0])]
def moje(s):
    # testy tylko w osobnym pliku na dysku: każdy zostawia w Studio setki MB, a we wspólnym miejscu widzą to wszyscy
    o=okno(s)
    if o.get('placeId') and os.environ.get('WSPOLNE')!='1': sys.exit('To wspólne miejsce w chmurze. Testy uruchamiać w osobnym pliku (OKNO=Makieta).')
    return o['id']
def wgraj(c):
    import hashlib
    ile=0
    ma=json.loads(c('execute_luau',datamodel_type='Edit',code="""local r=game.StarterPlayer.StarterPlayerScripts:FindFirstChild('Gra') local w={x=1} if r then w['']=r:GetAttribute('Skrot') or '' for _,d in r:GetDescendants() do local n,p=d.Name,d.Parent while p~=r do n=p.Name..'/'..n p=p.Parent end w[n]=d:GetAttribute('Skrot') or '' end end return game.HttpService:JSONEncode(w)""")['text'])
    for sc,kl,t in zrodla():
        k='/'.join(sc);h=hashlib.md5(t.encode()).hexdigest()[:10]
        if ma.get(k)==h: continue
        kod="""local R=game.StarterPlayer.StarterPlayerScripts local x=R:FindFirstChild('Gra') local sc={%s}
local rodz,naz=R,'Gra' for _,n in sc do rodz=rodz:FindFirstChild(naz) naz=n end
local s=rodz:FindFirstChild(naz) if s and s.ClassName~='%s' then local z=Instance.new('%s') z.Name=naz for _,q in s:GetChildren() do q.Parent=z end s:Destroy() z.Parent=rodz s=z end
if not s then s=Instance.new('%s') s.Name=naz s.Parent=rodz end s.Source=[====[\n%s]====] s:SetAttribute('Skrot','%s') return 'ok'"""%(','.join("'%s'"%x for x in sc),kl,kl,kl,t,h)
        r=c('execute_luau',code=kod,datamodel_type='Edit');ile+=1
        if r['is_error'] or 'ok' not in r['text']: sys.exit('BŁĄD %s: %s'%(k,r['text'][:800]))
    print('wgrane skrypty:',ile)
def re_liczba(t):
    import re
    return float(re.search(r'-?[\d.]+',t)[0])
def obraz(c,kod,dm,plik,skala=2):
    NR=os.getpid() # własna nazwa, więc kilka prób może iść naraz
    kod=kod.replace("..buffer.tostring(","..Zapas(buffer.tostring(")
    if 'Zapas(' in kod: kod="local function Zapas(s) local d=game.ReplicatedStorage local o=d:FindFirstChild('Obraz%d') if o then o:Destroy() end o=Instance.new('Folder') o.Name='Obraz%d' for i=1,#s,90000 do local v=Instance.new('StringValue') v.Name=tostring(i//90000) v.Value=s:sub(i,i+89999) v.Parent=o end o.Parent=d return '#'..#s end\n"%(NR,NR)+kod+')'
    t=c('execute_luau',code=kod,datamodel_type=dm)['text'];import re
    m=re.search(r'#(\d+)',t)
    if m:
        n=int(m[1]);cz=[];k=0
        while k<n:
            q=c('execute_luau',code="local o=game.ReplicatedStorage.Obraz%d return '<'..o['%d'].Value:sub(%d,%d)..'>'"%(NR,k//90000,k%90000+1,min(k%90000+9000,90000)),datamodel_type=dm)['text'];q=re.search('<(.*)>',q)[1];cz.append(q);k+=len(q)
        c('execute_luau',code="game.ReplicatedStorage.Obraz%d:Destroy() return 1"%NR,datamodel_type=dm);t=t.replace(m[0],''.join(cz))
    import base64,re,compression.zstd as zs
    from PIL import Image
    m=re.search(r'OBRAZ (\d+) (\d+) ([A-Za-z0-9+/=]+)',t)
    if not m: print(t[:3000]);return
    w,h=int(m[1]),int(m[2]);i=Image.frombytes('RGBA',(w,h),zs.decompress(base64.b64decode(m[3])));q=Image.new('RGBA',(w,h),(180,221,156,255));q.alpha_composite(i);q.convert('RGB').resize((w*skala,h*skala),0).save(plik);print(t[:m.start()][-1500:],'obraz',plik)
def jedno(s,a):
    o=okno(s); sid=o.get('id') or o.get('studio_id'); c=lambda n,**k:s.call(n,dict(k,studio_id=sid))
    if a[0]=='stan': print(json.dumps(o,ensure_ascii=False)); print([t['name'] for t in s.tools()])
    elif a[0]=='luau':
        kod=open(a[2],encoding='utf-8').read() if os.path.exists(a[2]) else a[2]
        r=c('execute_luau',code=kod,datamodel_type=a[1]); print(r['text'][:6000])
    elif a[0]=='wgraj': wgraj(c)
    elif a[0]=='arkusz': obraz(c,open(a[1],encoding='utf-8').read().rstrip(),a[3] if len(a)>3 else 'Edit',a[2])
    elif a[0]=='odnow':   # pełny plik ze źródeł i ponowne otwarcie w tym samym oknie
        import subprocess
        G=os.path.dirname(os.path.dirname(os.path.abspath(__file__)));plik=os.path.join(G,'Makieta.rbxl')
        print(c('save_place')['text'][:200]);print(c('close_place')['text'][:200])
        print(subprocess.run(['rojo','build',G,'-o',plik],capture_output=True,text=True).stderr[-200:])
        for _ in range(20):
            l=[x for x in s.studios() if isinstance(x,dict) and x.get('id')]
            if l: break
            time.sleep(1)
        pusty=[x for x in l if not x.get('placeId') and 'Edit' not in str(x.get('mode'))] or l
        print(s.call('open_place',dict(studio_id=pusty[0]['id'],file_path=plik),timeout=80)['text'][:300])
    elif a[0]=='klawisze': print(c('user_keyboard_input',actions=json.loads(a[1]),datamodel_type='Client')['text'][:300])
    elif a[0]=='mysz': print(c('user_mouse_input',actions=json.loads(a[1]),datamodel_type='Client')['text'][:300])
    elif a[0]=='zapisz': print(c('save_place')['text'][:200])
    elif a[0]=='kroki':   # ciąg prób w jednym połączeniu: k:Tab  m:x,y  kl:x,y  pr:x,y (prawy)  prd/pru (trzymaj/puść prawy)  c:x1,y1,x2,y2 (przeciągnij)  w:s  a:Nazwa=wartość  z:plik.png  s (stan)
        r=None
        K=lambda **q:c('user_keyboard_input',actions=[q],datamodel_type='Client')
        M=lambda *l:c('user_mouse_input',actions=list(l),datamodel_type='Client')
        INS=int(re_liczba(c('execute_luau',code="return game:GetService('GuiService'):GetGuiInset().Y",datamodel_type='Client')['text']))   # próbna mysz liczy od dolnej krawędzi paska Robloxa
        for q in a[1:]:
            t,_,v=q.partition(':');p=[float(x) for x in v.split(',')] if t in('m','kl','pr','c','prd','pru','w') and v else []
            mv=lambda x,y:dict(action='moveTo',x=int(x),y=int(y)-INS);cz=lambda ms:dict(action='wait',wait_time_ms=ms)
            if t=='k': r=K(action='keyPress',key_code=v)
            elif t=='kd': r=K(action='keyDown',key_code=v)
            elif t=='ku': r=K(action='keyUp',key_code=v)
            elif t=='m': r=M(mv(*p))
            elif t in('kl','pr'): b='left' if t=='kl' else 'right';r=M(mv(*p),cz(60),dict(action='mouseButtonDown',mouse_button=b),cz(60),dict(action='mouseButtonUp',mouse_button=b))
            elif t=='prd': r=M(mv(*p),dict(action='mouseButtonDown',mouse_button='right'))
            elif t=='pru': r=M(*([mv(*p)] if p else []),cz(60),dict(action='mouseButtonUp',mouse_button='right'))
            elif t=='c': r=M(mv(*p[:2]),cz(60),dict(action='mouseButtonDown',mouse_button='left'),cz(80),mv((p[0]+p[2])/2,(p[1]+p[3])/2),cz(80),mv(*p[2:]),cz(120),dict(action='mouseButtonUp',mouse_button='left'))
            elif t=='sk': d,x,y=map(float,v.split(','));r=M(dict(mv(x,y),action='scrollDown' if d>0 else 'scrollUp'))
            elif t=='w': time.sleep(p[0]);continue
            elif t=='a': n,_,w=v.partition('=');r=c('execute_luau',code="workspace:SetAttribute('%s',%s) return 1"%(n,w),datamodel_type='Client')
            elif t=='z':
                r=c('screen_capture',capture_id='k',datamodel_type='Client')
                if r['images']: open(v,'wb').write(r['images'][0])
            elif t=='s': print(c('execute_luau',code="task.wait(.4) return tostring(workspace:GetAttribute('Stan'))",datamodel_type='Client')['text'])
            if r and 'rror' in r.get('text',''): print(q,r['text'][:200])
    elif a[0]=='graj': print(c('start_stop_play',is_start=True)['text'])
    elif a[0]=='stop': print(c('start_stop_play',is_start=False)['text'])
    elif a[0]=='seria':   # seria pliki_przedrostek ile odstęp [s,t] [auto]
        if len(a)>4 and a[4]!='-': c('execute_luau',code="workspace:SetAttribute('Skok',Vector2.new(%s)) return 1"%a[4],datamodel_type='Client')
        if len(a)>5: c('execute_luau',code="workspace:SetAttribute('Auto',%s) return 1"%a[5],datamodel_type='Client')
        for i in range(int(a[2])):
            time.sleep(float(a[3]));r=c('screen_capture',capture_id='k%d'%i,datamodel_type='Client')
            if r['images']: open('%s%d.png'%(a[1],i),'wb').write(r['images'][0])
        print(c('execute_luau',code="local w=workspace return tostring(w:GetAttribute('MsKlatki'))..' ms '..tostring(w:GetAttribute('Kadr'))",datamodel_type='Client')['text'])
    elif a[0]=='zrzut':
        kw=dict(camera_position=json.loads(a[3]),look_at_position=json.loads(a[4])) if len(a)>4 else {}
        r=c('screen_capture',capture_id='k',datamodel_type=a[2] if len(a)>2 else 'Client',**kw)
        if r['images']: open(a[1],'wb').write(r['images'][0]); print('zrzut',a[1])
        else: print('BRAK',r['text'][:400])
    elif a[0]=='konsola': print(c('get_console_output')['text'][-5000:])
def main(a):   # kilka poleceń w jednym połączeniu rozdziela się znakiem +
    cz=[[]]
    for x in a:
        if x=='+': cz.append([])
        else: cz[-1].append(x)
    with SM.StudioMCP(timeout=90) as s:
        for x in cz: jedno(s,x)
if __name__=='__main__': main(sys.argv[1:])
