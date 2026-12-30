-- czy ktoś teraz gra: przez 20 s patrzy, czy rusza się mysz lub kotek
local UIS=game:GetService('UserInputService') local p0=tostring(workspace:GetAttribute('Stan')) local m0=UIS:GetMouseLocation() local n=0
for _=1,40 do task.wait(.5) local m=UIS:GetMouseLocation() if m~=m0 or tostring(workspace:GetAttribute('Stan'))~=p0 then n+=1 m0=m p0=tostring(workspace:GetAttribute('Stan')) end end
return 'ruchow '..n..' '..p0:sub(1,40)
