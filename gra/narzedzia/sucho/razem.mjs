// Dwie gry naraz, połączone prawdziwym serwerem pokoi (serwer/Zapis/Pokoje.luau): node sucho/razem.mjs "test.luau|wynik.png"
// Bierze sucho.mjs i stawia obok drugą grę. Test dostaje A i B (dwie gry: krok, kot, wrogowie, przenies, X…) oraz SIEC (serwer, opóźnienie, liczniki).
import fs from 'node:fs';import path from 'node:path';import os from 'node:os';import {fileURLToPath,pathToFileURL} from 'node:url'
const TU=path.dirname(fileURLToPath(import.meta.url));const u=n=>pathToFileURL(path.join(TU,n)).href
let t=fs.readFileSync(path.join(TU,'sucho.mjs'),'utf8').replace(/\r\n/g,'\n')
const z=(a,b)=>{const k=t.split(a).length-1;if(k!==1)throw new Error('wzorzec '+a.slice(0,70)+' '+k);t=t.replace(a,()=>b)}
z("'./tlumacz.mjs'",`'${u('tlumacz.mjs')}'`);z("'./srodowisko.mjs'",`'${u('srodowisko.mjs')}'`)
z('const TU=path.dirname(fileURLToPath(import.meta.url))',`const TU=${JSON.stringify(TU)}`)
z("undefined);dzieci(X)\n","undefined);dzieci(X);const X2=modul('Gra2',X.ΩP,undefined);dzieci(X2);const POK=modul('Pokoje',path.join(ZR,'..','serwer','Zapis','Pokoje.luau'),undefined)\n")
z('m.Parent===X)','(m.Parent===X||m.Parent===X2))')
const SIEC=`
local P=require(...)
local Q={t=0,op=.05,kol={},gr={},ile={},baj={},maks={},zg=0,scisle=true}
local function kopia(v,g) if type(v)~='table' then return v end local n={} for k,q in v do n[k]=kopia(q) end return n end
local function wazy(v) local t=type(v) if t=='table' then local n=2 for _,q in v do n+=wazy(q) end return n elseif t=='string' then return 2+#v elseif t=='number' then return 9 elseif typeof(v)=='buffer' then return buffer.len(v) end return 1 end
local function licz(k,n) Q.ile[k]=(Q.ile[k] or 0)+1 Q.baj[k]=(Q.baj[k] or 0)+n Q.maks[k]=math.max(Q.maks[k] or 0,n) end
Q.S=P.nowy({ wyslij=function(p,...) local a={...} local n=select('#',...) for i=1,n do a[i]=kopia(a[i]) end table.insert(Q.kol,{Q.t+Q.op,p,1,a,n}) end,
 klatka=function(p,od,b) table.insert(Q.kol,{Q.t+Q.op,p,2,{od,b},2}) end, id=function(p) return p end, nazwa=function(p) return 'KOT'..p end, czas=function() return Q.t end })
function Q.dla(nr,Ra) Q.gr[nr]=Ra Ra.scisle=true
 return { ja=nr, zd=function(l,cel) local n=wazy(l) licz(nr..'zd',n) for _,e in l do local k='#'..e[1] Q.ile[k]=(Q.ile[k] or 0)+1 end if #l>90 then error('paczka '..#l) end Q.S.zdarzenia(nr,kopia(l),cel) end,
  klatka=function(b) licz(nr..'kl',buffer.len(b)) if buffer.len(b)>960 then error('klatka '..buffer.len(b)) end Q.S.klatka(nr,b) end,
  wejdz=function(...) local a={...} Q.S.wejdz(nr,a[1],a[2],a[3],kopia(a[4]),a[5],a[6]) end, ziarno=function(n) Q.S.ziarno(nr,n) end, wyglad=function(w,l) Q.S.wyglad(nr,kopia(w),l) end } end
function Q.krok(dt) Q.t+=dt Q.sek=(Q.sek or 0)+dt if Q.sek>1 then Q.sek=0 Q.S.pilnuj() end
 while #Q.kol>0 and Q.kol[1][1]<=Q.t do local e=table.remove(Q.kol,1) local Ra=Q.gr[e[2]] if Ra then if e[3]==1 then Ra.przyszlo(e[4][1],e[4][2],e[4][3],e[4][4]) else Ra.klatka(e[4][1],e[4][2]) end end end end
return Q`
const GRA="return {X=X,krok=_krok,kot=kot,wrogowie=wrogowie,S=S,O=O,WS=WS,Ka=Ka,Be=Be,Mi=Mi,Ra=Ra,Po=Po,kl=kl,arkusz=arkusz,gotowe=gotowe,przenies=przenies,trybProbny=trybProbny,bestia=bestia,zran=zran,boli=boli,ekran=ekran,smierc=smierc,GLOSY=GLOSY,szyb=function(v) _szyb=v end,joy=function(v) joyv=v end}"
z("local X=... local GLOSY={}","local X,_S,_nr=... local GLOSY={} require(X.Razem).siec=_S.dla(_nr,require(X.Razem))")
z("fs.readFileSync(sc,'utf8').replace(/\\r\\n/g,'\\n')+",`${JSON.stringify(GRA)}+`)
z("const w=S.one(skompiluj(kod,'init.client.luau')(RT,G,X))",`const SI=S.one(skompiluj(${JSON.stringify(SIEC)},'siec.luau')(RT,G,POK));const f=skompiluj(kod,'init.client.luau');const A=S.one(f(RT,G,X,SI,1)),B=S.one(f(RT,G,X2,SI,2));G.A=A;G.B=B;G.SIEC=SI;const w=S.one(skompiluj(fs.readFileSync(sc,'utf8').replace(/\\r\\n/g,'\\n'),path.basename(sc))(RT,G))`)
const p=path.join(os.tmpdir(),`sucho_razem_${process.pid}.mjs`);fs.writeFileSync(p,t);process.on('exit',()=>{try{fs.unlinkSync(p)}catch{}})
await import(pathToFileURL(p).href)
