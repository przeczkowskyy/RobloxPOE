-- czy kartony losują zgodnie z podanymi procentami
local Kr,Rz=require(X.Kartony),require(X.Rzeczy)
local s=0 for _,q in Kr.CO do assert(Rz.B[q[1]],'brak '..q[1]) s+=q[2] end
local o={'suma rzeczy '..s}
local N=200000
for nr,b in Kr.BOX do
 local ss=0 for _,v in b.r do ss+=v end
 local r,z={0,0,0,0},{} for _=1,N do local id,j=Kr.los(nr) r[j]+=1 z[id]=(z[id] or 0)+1 end
 local mx=0 for _,q in Kr.CO do mx=math.max(mx,math.abs(z[q[1]]/N*100-q[2])) end
 table.insert(o,('%s suma %d wyszlo %.2f/%.2f/%.2f/%.2f najwiekszy blad rzeczy %.2f pp'):format(b.n,ss,r[1]/N*100,r[2]/N*100,r[3]/N*100,r[4]/N*100,mx))
end
local zle=0 for j=1,4 do for _=1,400 do for _,q in {Kr.CO[math.random(#Kr.CO)]} do local it=Rz.nowy(q[1],j) if it.jak~=j then zle+=1 end end end end
table.insert(o,'rzadkosc niezgodna '..zle) return table.concat(o,'\n')
