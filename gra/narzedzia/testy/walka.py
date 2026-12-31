# cała pętla gry na kopii w trybie Edit, klatka po klatce (nie dotyka trwającej gry): walka.py okna_1 [szanse ...] albo walka.py scena.luau|wynik.png; obrazki lądują w folderze OBRAZKI (domyślnie TEMP/testy_blockybricks)
import sys;sys.path.insert(0,'.');sys.dont_write_bytecode=True
import os;P_='ProbaX%d'%os.getpid()
import okno,studio_mcp as SM
EKR=os.environ.get('EKR','1388,642');DOT=os.environ.get('DOT','')=='1';TOP=os.environ.get('TOP','208,0,1380,58');STARE=os.environ.get('STARE','') # STARE = folder ze starym źródłem pliku do sprawdzenia, czy test łapie błąd
sys.stdout.reconfigure(encoding='utf-8')
t=open(os.path.join(okno.ZR,'klient','init.client.luau'),encoding='utf-8').read()
def z(a,b,n=1):
    global t
    assert t.count(a)>=1 and (n is None or t.count(a)==n),(a[:80],t.count(a));t=t.replace(a,b)
i=t.index('local UIS, Run');j=t.index('local PAL = require');t='''
local SYG={Connect=function() end}
local UIS={TouchEnabled=false,MouseEnabled=true,InputBegan=SYG,InputChanged=SYG,InputEnded=SYG,WindowFocusReleased=SYG,GetMouseLocation=function() return Vector2.new(_mx or 900,_my or 300) end,IsKeyDown=function() return false end}
local Run={IsStudio=function() return true end} local Gui={TopbarInset=Rect.new(@TOP@),GetGuiInset=function() return Vector2.new(0,58) end} local _krok
local ATR={Dotyk=@DOT@,Miejsce='@MIEJ@'} local WS={GetAttribute=function(_,k) return ATR[k] end,SetAttribute=function(_,k,v) ATR[k]=v end}
'''.replace('@TOP@',TOP).replace('@DOT@','true' if DOT else 'nil').replace('@MIEJ@',os.environ.get('MIEJSCE','proba'))+t[j:]
z('script.','X.',None);z('O.start(ja:WaitForChild("PlayerGui"))',"_FOLD=Instance.new('Folder') O.start(_FOLD)");z('repeat task.wait() until O.rozmiar()',"assert(O.rozmiar())")
z('require(X.Dzwieki).graj','function(n) GLOSY[n]=(GLOSY[n] or 0)+1 end');z('Run.RenderStepped:Connect(function(dtp)','_krok=(function(dtp)')
i=t.index('	local kam = workspace.CurrentCamera');j=t.index('	local t0 = os.clock()',i);t=t[:i]+t[j:]
t=t.replace('workspace:GetAttribute','WS:GetAttribute').replace('workspace:SetAttribute(','WS:SetAttribute(')
z('\tif not O.pilnuj(rysuj, dt) then O.wyslij() end\n','\tif RYS() then O.scisle=true O.pilnuj(rysuj, _szyb and dt*10 or dt) end\n')
KON='''
do local _w=(function()
local arkusz={}
local function kl(x,y,w,h) x,y,w,h=x or 0,y or 0,w or O.FW,h or O.FH local fb=O.bufor() local b=buffer.create(w*h*4) for r=0,h-1 do buffer.copy(b,r*w*4,fb,((y+r)*O.FW+x)*4,w*4) end table.insert(arkusz,{b,w,h}) end
local ms,nms=0,0
local function czasu(s) for _=1,math.ceil(s*60) do local a=os.clock() _krok(1/60) ms+=os.clock()-a nms+=1 end end
local function przy(w,W,H) local X_,Y_=ekran(w.x,w.y) kl(math.clamp(X_-O.cx-W//2,0,O.FW-W),math.clamp(Y_-O.cy-H*2//3,0,O.FH-H),W,H) end
local dane_=''
local function gotowe(kol) workspace:SetAttribute('Ekran',nil) kol=kol or 1
 local W,H=arkusz[1][2],arkusz[1][3] local rz=math.ceil(#arkusz/kol) local b=buffer.create(W*kol*H*rz*4)
 for i,a in arkusz do local c,q=(i-1)%kol,(i-1)//kol for r=0,H-1 do buffer.copy(b,((q*H+r)*W*kol+c*W)*4,a[1],r*W*4,W*4) end end
 local Enc=game:GetService('EncodingService') local gl={} for n,i in GLOSY do table.insert(gl,n..i) end table.sort(gl)
 return table.concat({(dane_..' ms '..math.floor(ms/nms*10000)/10 ..' '..table.concat(gl,'_')),'OBRAZ',W*kol,H*rz,buffer.tostring(Enc:Base64Encode(Enc:CompressBuffer(b,Enum.CompressionAlgorithm.Zstd,9)))},' ') end
'''
SCENY=''.join(open(a.split('|')[0] if '|' in a else os.path.join(os.path.dirname(os.path.abspath(__file__)),a+'.luau'),encoding='utf8').read() for a in sys.argv[1:])
# przy jednym teście nie ma drugiej kopii gry
KOPIA='game.ServerStorage.ProbaX.Gra:Clone() X.Name=\'Kopia\' X.Parent=game.ServerStorage.ProbaX' if len(sys.argv)>2 else 'game.ServerStorage.ProbaX.Gra'
with SM.StudioMCP(timeout=90) as s:
    sid=okno.moje(s);c=lambda kod:s.call('execute_luau',dict(code=kod.replace('ProbaX',P_),datamodel_type='Edit',studio_id=sid))['text']
    c("local o=game.ServerStorage:FindFirstChild('ProbaX') if o then o:Destroy() end local f=Instance.new('Folder') f.Name='ProbaX' f.Parent=game.ServerStorage return 1")
    try:
        for scz,kl,q in okno.lekkie(SCENY):
            n='Gra' if not scz else scz[-1];rodz="game.ServerStorage.ProbaX"+(''.join("['%s']"%x for x in (['Gra']+scz)[:-1]) if scz else '')
            if kl=='LocalScript': q='return {}'
            if STARE and os.path.exists(STARE+'/'+n+'.luau'): q=open(STARE+'/'+n+'.luau',encoding='utf8').read()
            if n=='Obraz': q=q.replace('workspace:GetAttribute("Ekran")','Vector2.new(%s)'%EKR).rstrip()[:-len('return O')]+'function O.bufor() return fb end\nreturn O'
            if n=='Panele': q=q.rstrip()[:-len('return Pa')]+'function Pa.PAN_() return PAN end\nreturn Pa'
            r=c("local p=%s local m=Instance.new('ModuleScript') m.Name='%s' m.Source=[====[\n%s]====] m.Parent=p return 'ok'"%(rodz,n,q))
            if 'ok' not in r: print(n,r[:400])
        for a in sys.argv[1:]:
            if '|' in a: sc,out=a.split('|')
            else:
                f=os.environ.get('OBRAZKI') or os.path.join(os.environ.get('TEMP','.'),'testy_blockybricks');os.makedirs(f,exist_ok=True)
                sc=os.path.join(os.path.dirname(os.path.abspath(__file__)),a+'.luau');out=os.path.join(f,a+('_telefon' if DOT else '')+'.png')
            kod="local X="+KOPIA+" local GLOSY={} local _mx,_my=nil,nil local _szyb,_nk=false,0 local function RYS() _nk+=1 return not _szyb or _nk%10==1 end\n"+t+KON+open(sc,encoding='utf8').read()+"\nend)() return _w end"
            okno.obraz(lambda n,**k:s.call(n,dict({a:(b.replace('ProbaX',P_) if a=='code' else b) for a,b in k.items()},studio_id=sid)),"local _FOLD\nlocal function _praca()\n"+kod+"\nend\nlocal ok,w=xpcall(_praca,debug.traceback) if _FOLD then _FOLD:Destroy() _FOLD=nil end if not ok then workspace:SetAttribute('Ekran',nil) return 'BLAD '..w end local a,b_=w:match('^(.- OBRAZ %d+ %d+ )(.*)$') return a..buffer.tostring(buffer.fromstring(b_))",'Edit',out,1)
    finally: c("local o=game.ServerStorage:FindFirstChild('ProbaX') if o then o:Destroy() end workspace:SetAttribute('Ekran',nil) return 1")
