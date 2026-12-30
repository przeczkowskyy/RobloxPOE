-- tylko grupy dźwięków założone przez skrypt Dzwieki w testach
local SS=game:GetService('SoundService') local n,inne=0,{}
for _,x in SS:GetChildren() do if x:IsA('SoundGroup') and (x.Name=='Efekty' or x.Name=='Muzyka') then local obce=0 for _,s in x:GetDescendants() do if not s:IsA('Sound') then obce+=1 end end if obce==0 then x:Destroy() n+=1 end else inne[#inne+1]=x.Name..' '..x.ClassName end end
return 'usuniete '..n..' zostaje '..table.concat(inne,', ')
