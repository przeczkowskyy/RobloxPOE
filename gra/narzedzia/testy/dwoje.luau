-- gra we dwoje z bossem poziomu: błędy, zgodność życia, rzeczy, które gość widzi za długo, śmierć wszystkich etapów
local KR,SEK="POZIOM_",SEK_
local bl={}
local function pr(n,f) local o,e=xpcall(f,debug.traceback) if not o then e=tostring(e) local s=e:sub(1,70):gsub("\n"," ") local c=0 for q in e:gmatch("%(([%w_%.]+%.luau:%d+)") do c+=1 if c<5 then s..=" < "..q end end e=s local k=n.." "..e bl[k]=(bl[k] or 0)+1 end end
local function razem(s,co) for i=1,math.ceil(s*60) do if co then co(i) end pr("A",function() A.krok(1/60) end) pr("B",function() B.krok(1/60) end) pr("S",function() SIEC.krok(1/60) end) end end
A.trybProbny() B.trybProbny() A.szyb(true) B.szyb(true)
require(A.X.Wyprawa).odnow(KR,7) A.przenies(KR) A.Mi.wszedl() razem(.5) require(B.X.Wyprawa).odnow(KR,7) B.przenies(KR) B.Mi.wszedl() razem(3,function() A.kot.niet=9 B.kot.niet=9 end)
local function boss(G) local r for _,w in G.wrogowie do if w.bt and w.bt.boss and (w.hp>0 or not r) then r=w end end return r end
local b=boss(A)
if not (A.Ra.gosp and A.Ra.ile==2 and boss(B)) then print(KR,"BLAD: brak wspólnego pokoju",A.Ra.gosp,A.Ra.ile,boss(B)~=nil) end
local function trzymaj() for _,G in {A,B} do G.kot.hp=G.kot.mhp end end
local function staw() for i,G in {A,B} do G.kot.x,G.kot.y=b.dx+(i==1 and 4 or -4),b.dy-4.5 G.kot.camx=nil end end
staw() b.zly=true razem(10,trzymaj)
local mie,maks={},{}
local function licz(G) local t={} for _,p in G.Be.poc do if p.stoi then t[p.typ]=(t[p.typ] or 0)+1 end end return t end
local et,rozn=0,0
for e=1,4 do
 b=boss(A) if not b or b.hp<=0 then break end et=e
 for fa=1,3 do b.hp=b.mhp*(fa==1 and .95 or fa==2 and .6 or .3) staw()
  razem(SEK,function(i) trzymaj() if i%6==0 then local a,c=licz(A),licz(B) for k in maks do if not c[k] then mie[k]=0 end end for k,n in c do if n>(a[k] or 0) then mie[k]=(mie[k] or 0)+.1 maks[k]=math.max(maks[k] or 0,mie[k]) else mie[k]=0 end end end end) end
 local v=boss(B) if v then rozn=math.max(rozn,math.abs(v.hp/v.mhp-b.hp/b.mhp)) end
 b.umar=nil b.hp=1 razem(13,function(i) trzymaj() if i%30==1 and b.hp>0 then pr("cios",function() A.zran(b,99999,0,1,1) end) end end) -- boss pod ziemią nie przyjmuje ciosów, więc bijemy do skutku
end
local za="" for k,n in maks do if n>.65 then za..=` {k}:{math.floor(n*10)/10}s` end end
local v,w=boss(B),boss(A) local zywy=w and w.hp>0 or v and v.hp>0
local n=0 for k,q in bl do n+=1 if n<5 then print("  BLAD x"..q,k) end end
print(KR,b and b.bt.n,"etapy",et,"bledow",n,"roznica zycia",math.floor(rozn*1000)/10 .."%",zywy and "NIE UMARL" or "umarl u obu",za~="" and "ZA DLUGO"..za or "")
A.szyb(false) B.szyb(false) razem(.05) A.kl(0,0,A.O.FW,A.O.FH) return A.gotowe(1)
