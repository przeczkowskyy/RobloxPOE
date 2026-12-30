-- obwiednia głośności wielu nagrań naraz (po cichu), co 0,1 s
local SS=game:GetService('SoundService') local ids={@IDS@}
local f=Instance.new('Folder') f.Name='Pomiar' f.Parent=SS local l={}
for i,id in ids do local s=Instance.new('Sound') s.SoundId='rbxassetid://'..id s.Volume=.002 s.Parent=f l[i]={s=s,id=id,o={}} end
local t0=os.clock() repeat task.wait() local n=0 for _,q in l do if q.s.IsLoaded then n+=1 end end until n==#l or os.clock()-t0>8
local w={}
for a=1,#l,24 do
 for i=a,math.min(#l,a+23) do l[i].s:Play() end
 local t1=os.clock() while os.clock()-t1<4.2 do game:GetService('RunService').RenderStepped:Wait() for i=a,math.min(#l,a+23) do local q=l[i] if q.s.IsPlaying then local k=math.floor(q.s.TimePosition*10)+1 q.o[k]=math.max(q.o[k] or 0,q.s.PlaybackLoudness) end end end
 for i=a,math.min(#l,a+23) do l[i].s:Stop() end
end
for _,q in l do local z={} for k=1,42 do if q.s.TimeLength*10>k-1 then z[#z+1]=math.floor((q.o[k] or 0)/10+.5) end end w[#w+1]=('%d %.1fs %s'):format(q.id,q.s.TimeLength,table.concat(z,' ')) end
f:Destroy() return table.concat(w,'\n')
