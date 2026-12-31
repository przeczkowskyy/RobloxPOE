// Gra bez Studia: node sucho/sucho.mjs "scena.luau|wynik.png" (ta sama scena co w walka.py) albo node sucho/sucho.mjs modele plik.luau wynik.png
// Zmienne: MIEJSCE, EKR=1388,690, TOP, DOT=1 (telefon), ZRODLA=<folder zrodla>, ZIARNO=<liczba>. Losy są inne niż w Robloxie, dźwięków nie ma.
import fs from 'node:fs';import path from 'node:path';import vm from 'node:vm';import zlib from 'node:zlib';import {fileURLToPath} from 'node:url'
import {tlumacz} from './tlumacz.mjs';import * as S from './srodowisko.mjs'
const TU=path.dirname(fileURLToPath(import.meta.url));const env=process.env
const ZR=path.join(env.ZRODLA||path.join(TU,'..','..','zrodla'),'klient')
const EKR=(env.EKR||'1388,690').split(',').map(Number),TOP=env.TOP||'208,0,1380,58',DOT=env.DOT==='1'
if(env.ZIARNO)S.ZIARNO.v=+env.ZIARNO
const G=S.swiat();const {RT}=S
// naraz działają najwyżej 4 uruchomienia (praca kilku agentów na jednym komputerze); kolejne czekają
const ZAM=path.join(env.TEMP||'.','sucho_zamki');fs.mkdirSync(ZAM,{recursive:true});let mojZamek=null
for(let q=0;process.argv[2]!=='sprawdz'&&!mojZamek&&q<1200;q++){for(let i=0;i<4&&!mojZamek;i++){const p=path.join(ZAM,'z'+i);try{if(Date.now()-fs.statSync(p).mtimeMs>4*60000)fs.unlinkSync(p)}catch{}try{fs.writeFileSync(p,String(process.pid),{flag:'wx'});mojZamek=p}catch{}}if(!mojZamek)Atomics.wait(new Int32Array(new SharedArrayBuffer(4)),0,0,250)}
process.on('exit',()=>{if(mojZamek)try{fs.unlinkSync(mojZamek)}catch{}})
export function skompiluj(zr,nazwa){let js;try{js=tlumacz(zr,nazwa)}catch(e){console.log('BŁĄD SKŁADNI',e.message);process.exit(1)}
  if(env.JS)fs.writeFileSync(env.JS+'/'+path.basename(nazwa)+'.js',js)
  return new vm.Script(js,{filename:nazwa}).runInThisContext()}
// ---------- drzewo modułów ----------
function modul(nazwa,plik,rodzic){const o={Name:nazwa,Parent:rodzic,ClassName:'ModuleScript',ΩP:plik,ΩJ:null,WaitForChild:(s,n)=>{if(!s[n]&&nazwa==='dane'&&/^pus\d$/.test(n)&&s.karawan)return s.karawan/* planszy pustyni jeszcze nie ma: w próbach udaje ją karawana */;if(!s[n])throw new Error('brak '+nazwa+'.'+n);return s[n]},FindFirstChild:(s,n)=>s[n],Clone:()=>{const q=modul(nazwa,plik,rodzic);dzieci(q);return q},IsA:()=>false,GetChildren:s=>S.mt(s.ΩD||[]),Destroy:()=>{}};return o}
function dzieci(o){const d=path.dirname(o.ΩP);if(!/init\.(client\.)?luau$/.test(o.ΩP))return;o.ΩD=[]
  for(const f of fs.readdirSync(d,{withFileTypes:true})){
    if(f.isDirectory()){const p=path.join(d,f.name,'init.luau');if(fs.existsSync(p)){const m=modul(f.name,p,o);dzieci(m);o[f.name]=m;o.ΩD.push(m)}}
    else if(f.name.endsWith('.luau')&&!f.name.startsWith('init.')){const n=f.name.slice(0,-5);const m=modul(n,path.join(d,f.name),o);o[n]=m;o.ΩD.push(m)}
  }}
const X=modul('Gra',path.join(ZR,'init.client.luau'),undefined);dzieci(X)
const DOD={Obraz:q=>q.replace('workspace:GetAttribute("Ekran")',`Vector2.new(${EKR})`).trimEnd().replace(/return O$/,'function O.bufor() return fb end\nreturn O'),Panele:q=>q.trimEnd().replace(/return Pa$/,'function Pa.PAN_() return PAN end\nreturn Pa')}
G.require=m=>{
  if(!m||!m.ΩP)throw new Error('require: '+(m&&m.Name||m))
  if(m.ΩJ)return m.ΩJ.v
  let q=fs.readFileSync(m.ΩP,'utf8').replace(/\r\n/g,'\n');const d=/^return "([A-Za-z0-9+/=]*)"\s*$/.exec(q)
  if(d){m.ΩJ={v:d[1]};return d[1]}
  if(m.Name in DOD&&m.Parent===X)q=DOD[m.Name](q)
  const f=skompiluj(q,path.relative(ZR,m.ΩP).replace(/\\/g,'/'));const G2=Object.create(G);G2.script=m
  const v=S.one(f(RT,G2));m.ΩJ={v};return v
}
const atr={};if(env.PUSTYNIA)atr.Pustynia=env.PUSTYNIA;G.workspace=S.nic('workspace',{GetAttribute:(_,k)=>atr[k],SetAttribute:(_,k,v)=>{atr[k]=v},WaitForChild:()=>undefined,FindFirstChild:()=>undefined,CurrentCamera:S.nic('kamera')})
const USL={
  EncodingService:{Base64Decode:(_,b)=>new S.Buf(new Uint8Array(Buffer.from(Buffer.from(b.u).toString('latin1'),'base64'))),DecompressBuffer:(_,b)=>new S.Buf(new Uint8Array(zlib.zstdDecompressSync(b.u))),Base64Encode:(_,b)=>new S.Buf(new Uint8Array(Buffer.from(Buffer.from(b.u).toString('base64'),'latin1'))),CompressBuffer:(_,b)=>new S.Buf(new Uint8Array(zlib.zstdCompressSync(b.u)))},
  RunService:{IsStudio:()=>true,IsRunning:()=>false,IsServer:()=>false,IsClient:()=>true,RenderStepped:S.nic(),Heartbeat:S.nic()},
  UserInputService:S.nic('UIS',{TouchEnabled:false,MouseEnabled:true,GetMouseLocation:()=>({X:0,Y:0}),IsKeyDown:()=>false}),
  Players:S.nic('Players',{LocalPlayer:undefined}),ReplicatedStorage:S.nic('RS',{FindFirstChild:()=>undefined,WaitForChild:()=>undefined}),
}
// zapis tekstowy jak w Robloxie: tabela z samą listą to [], reszta to {}; klucze liczbowe obok nazw giną tak samo jak w prawdziwej grze
const doJ=x=>{if(!(x instanceof S.T))return x===undefined?null:x;const k=Object.keys(x).filter(q=>!/^Ω/.test(q)&&x[q]!==undefined);if(!k.length&&x.ΩA.length)return x.ΩA.map(doJ);const o={};for(const q of k)o[q]=doJ(x[q]);return k.length?o:[]}
const zJ=x=>{if(x===null||typeof x!=='object')return x===null?undefined:x;const t=new S.T();if(Array.isArray(x)){for(const q of x)t.ΩA.push(zJ(q))}else for(const q in x)t[q]=zJ(x[q]);return t}
USL.HttpService=S.nic('HttpService',{JSONEncode:(_,x)=>JSON.stringify(doJ(x)),JSONDecode:(_,x)=>zJ(JSON.parse(x)),GenerateGUID:()=>'sucho'})
G.game=S.nic('game',{GetService:(_,n)=>USL[n]||(USL[n]=S.nic(n))})
// ---------- obrazek ----------
const CRC=Array.from({length:256},(_,n)=>{for(let k=0;k<8;k++)n=n&1?0xEDB88320^n>>>1:n>>>1;return n>>>0});const crc=b=>{let c=~0;for(const x of b)c=CRC[(c^x)&255]^c>>>8;return ~c>>>0}
export function png(plik,u,W,H){
  const r=Buffer.alloc(H*(W*4+1));const s=Buffer.from(u.buffer,u.byteOffset,u.length);for(let y=0;y<H;y++)s.copy(r,y*(W*4+1)+1,y*W*4,(y+1)*W*4)
  const k=(t,d)=>{const l=Buffer.alloc(4);l.writeUInt32BE(d.length);const b=Buffer.concat([Buffer.from(t),d]);const c=Buffer.alloc(4);c.writeUInt32BE(crc(b));return Buffer.concat([l,b,c])}
  const h=Buffer.alloc(13);h.writeUInt32BE(W,0);h.writeUInt32BE(H,4);h[8]=8;h[9]=6
  fs.mkdirSync(path.dirname(path.resolve(plik)),{recursive:true});fs.writeFileSync(plik,Buffer.concat([Buffer.from([137,80,78,71,13,10,26,10]),k('IHDR',h),k('IDAT',zlib.deflateSync(r,{level:6})),k('IEND',Buffer.alloc(0))]))
}
let WYNIK=null
G._ZAPISZ=(b,W,H,d)=>{const u=b.u;for(let i=3;i<u.length;i+=4)if(u[i]===0&&env.TLO!=='0'){u[i-3]=90;u[i-2]=90;u[i-1]=100;u[i]=255}png(WYNIK,u,W,H);console.log((d||'').trim(),'OBRAZ',W,H,WYNIK)}
function blad(e){console.log('BŁĄD',e.message);console.log((e.stack||'').split('\n').filter(l=>/luau/.test(l)&&!/tlumacz|srodowisko/.test(l)).slice(0,14).map(l=>l.trim().replace(/^at /,'  ')).join('\n'));process.exitCode=1}
const a=process.argv.slice(2)
if(a[0]==='sprawdz'){ // sama składnia wszystkich plików
  let ile=0;const idz=d=>{for(const f of fs.readdirSync(d,{withFileTypes:true})){const p=path.join(d,f.name);if(f.isDirectory()){if(f.name!=='dane')idz(p)}else if(f.name.endsWith('.luau')){try{new vm.Script(tlumacz(fs.readFileSync(p,'utf8').replace(/\r\n/g,'\n'),path.relative(ZR,p)));ile++}catch(e){console.log('BŁĄD',e.message);process.exitCode=1}}}};idz(ZR);console.log('sprawdzone pliki:',ile)
}else if(a[0]==='modele'){
  // skrypt dostaje X (moduły) i funkcję arkusz(lista duszków, kolumny, skala)
  WYNIK=a[2];const kod=`local X=...
local function arkusz(l,kol,sk) kol,sk=kol or 8,sk or 1 local W,H=1,1 for _,s in l do W=math.max(W,s.w+4) H=math.max(H,s.h+4) end
 local rz=math.ceil(#l/kol) local TW,TH=W*kol*sk,H*rz*sk local b=buffer.create(TW*TH*4)
 for i,s in l do local c,r=(i-1)%kol,(i-1)//kol local ox,oy=c*W+(W-s.w)//2,r*H+H-2-s.h for y=0,s.h-1 do for x=0,s.w-1 do local v=buffer.readu32(s.col,(y*s.w+x)*4) if v~=0 then for p=0,sk-1 do for q=0,sk-1 do buffer.writeu32(b,(((oy+y)*sk+p)*TW+(ox+x)*sk+q)*4,v) end end end end end end
 _ZAPISZ(b,TW,TH,#l..' duszków, komórka '..W..'x'..H) end
`;try{skompiluj(kod.replace(/\n/g,' ')+fs.readFileSync(a[1],'utf8').replace(/\r\n/g,'\n'),path.basename(a[1]))(RT,G,X)}catch(e){blad(e)}
}else{
  let t=fs.readFileSync(path.join(ZR,'init.client.luau'),'utf8').replace(/\r\n/g,'\n')
  const z=(x,y,n=1)=>{const k=t.split(x).length-1;if(k<1||n!==null&&k!==n)throw new Error('wzorzec '+x.slice(0,80)+' '+k);t=t.split(x).join(y)}
  const wier=s=>s.split('\n').length-1
  let i=t.indexOf('local UIS, Run'),j=t.indexOf('local PAL = require');const pom=wier(t.slice(0,j))
  t='\n'.repeat(pom)+`local SYG={Connect=function() end} local UIS={TouchEnabled=false,MouseEnabled=true,InputBegan=SYG,InputChanged=SYG,InputEnded=SYG,WindowFocusReleased=SYG,GetMouseLocation=function() return Vector2.new(_mx or 900,_my or 300) end,IsKeyDown=function() return false end} local Run={IsStudio=function() return true end} local Gui={TopbarInset=Rect.new(${TOP}),GetGuiInset=function() return Vector2.new(0,58) end} local _krok local ATR={Dotyk=${DOT?'true':'nil'},Miejsce='${env.MIEJSCE||'proba'}'} local WS={GetAttribute=function(_,k) return ATR[k] end,SetAttribute=function(_,k,v) ATR[k]=v end} `+t.slice(j)
  z('script.','X.',null);z('O.start(ja:WaitForChild("PlayerGui"))',"_FOLD=Instance.new('Folder') O.start(_FOLD)");z('repeat task.wait() until O.rozmiar()','assert(O.rozmiar())')
  z('require(X.Dzwieki).graj','function(n) GLOSY[n]=(GLOSY[n] or 0)+1 end');z('Run.RenderStepped:Connect(function(dtp)','_krok=(function(dtp)')
  i=t.indexOf('\tlocal kam = workspace.CurrentCamera');j=t.indexOf('\tlocal t0 = os.clock()',i);t=t.slice(0,i)+'\n'.repeat(wier(t.slice(i,j)))+t.slice(j)
  t=t.replaceAll('workspace:GetAttribute','WS:GetAttribute').replaceAll('workspace:SetAttribute(','WS:SetAttribute(')
  z('\tif not O.pilnuj(rysuj, dt) then O.wyslij() end\n','\tif RYS() then O.scisle=true O.pilnuj(rysuj, _szyb and dt*10 or dt) end\n')
  const KON=`
do local _w=(function()
local arkusz={}
local function kl(x,y,w,h) x,y,w,h=x or 0,y or 0,w or O.FW,h or O.FH local fb=O.bufor() local b=buffer.create(w*h*4) for r=0,h-1 do buffer.copy(b,r*w*4,fb,((y+r)*O.FW+x)*4,w*4) end table.insert(arkusz,{b,w,h}) end
local ms,nms=0,0
local function czasu(s) for _=1,math.ceil(s*60) do local a=os.clock() _krok(1/60) ms+=os.clock()-a nms+=1 end end
local function przy(w,W,H) local X_,Y_=ekran(w.x,w.y) kl(math.clamp(X_-O.cx-W//2,0,O.FW-W),math.clamp(Y_-O.cy-H*2//3,0,O.FH-H),W,H) end
local dane_=''
local function gotowe(kol) kol=kol or 1
 local W,H=arkusz[1][2],arkusz[1][3] local rz=math.ceil(#arkusz/kol) local b=buffer.create(W*kol*H*rz*4)
 for i,a in arkusz do local c,q=(i-1)%kol,(i-1)//kol for r=0,H-1 do buffer.copy(b,((q*H+r)*W*kol+c*W)*4,a[1],r*W*4,W*4) end end
 _ZAPISZ(b,W*kol,H*rz,dane_..' ms '..math.floor(ms/math.max(nms,1)*10000)/10) return 'ok' end
`
  for(const q of a){
    let [sc,out]=q.includes('|')?q.split('|'):[path.join(TU,'..','testy',q+'.luau'),path.join(env.OBRAZKI||path.join(env.TEMP||'.','testy_blockybricks'),q+(DOT?'_telefon':'')+'.png')]
    WYNIK=out.replace(/^\/([a-z])\//,'$1:/');sc=sc.replace(/^\/([a-z])\//,'$1:/')
    const przed="local X=... local GLOSY={} local _FOLD local _mx,_my=nil,nil local _szyb,_nk=false,0 local function RYS() _nk+=1 return not _szyb or _nk%10==1 end "
    const l0=wier(t+KON);const kod=przed+t+KON+fs.readFileSync(sc,'utf8').replace(/\r\n/g,'\n')+'\nend)() return _w end'
    try{const w=S.one(skompiluj(kod,'init.client.luau')(RT,G,X));if(w!=='ok')console.log(w)}catch(e){console.log(`(wiersze powyżej ${l0} to scena: odjąć ${l0})`);blad(e)}
  }
}
