-- co gra i jak głośno przez 11 s: początek, najwyższa głośność po uwzględnieniu ustawionej; do tego czas klatek
local SS=game:GetService('SoundService') local w,kol={},{} local t0=os.clock() local ram={} local mu={}
while os.clock()-t0<11 do local d=game:GetService('RunService').RenderStepped:Wait() ram[#ram+1]=d local t=os.clock()-t0
 for _,gr in {SS.Efekty,SS.Muzyka} do for _,s in gr:GetChildren() do if s.IsPlaying and s.Volume>0 then
  if gr.Name=='Muzyka' then local k=math.floor(t)+1 mu[k]=math.max(mu[k] or 0,s.PlaybackLoudness*s.Volume)
  else local q=w[s] if not q then q={id=s.SoundId:match('%d+'),od=t,m=0,kiedy=0} w[s]=q kol[#kol+1]=q end local v=s.PlaybackLoudness*s.Volume if v>q.m then q.m=v q.kiedy=t end q.d=t end end end end end
local o={} for _,q in kol do o[#o+1]=('%.2f-%.2f %s max %d @%.2f'):format(q.od,q.d or 0,q.id,q.m,q.kiedy) end
table.sort(ram) local z={} for i=1,11 do z[i]=math.floor(mu[i] or 0) end
return 'klatka srednia '..math.floor(#ram/11)..' fps, 99% '..math.floor(ram[math.floor(#ram*.99)]*10000)/10 ..' ms, max '..math.floor(ram[#ram]*10000)/10 ..' ms\nmuzyka '..table.concat(z,' ')..'\n'..table.concat(o,'\n')
