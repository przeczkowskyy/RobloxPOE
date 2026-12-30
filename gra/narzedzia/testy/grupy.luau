-- jakie grupy dźwięków są w Studio (w edycji nie powinno być żadnej)
local o={} for _,x in game:GetService("SoundService"):GetChildren() do o[#o+1]=x.Name.." "..x.ClassName.." "..#x:GetChildren() end return table.concat(o,"\n")
