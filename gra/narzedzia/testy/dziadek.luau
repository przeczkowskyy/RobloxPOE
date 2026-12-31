-- Dziadek w fotelu przed telewizorem: jak siedzi, napis nad głową, kotek obok niego i rozmowa
Ka.st.lek = 2 kot.x, kot.y, kot.camx = 24.6, -16.6, nil czasu(.8) kl(0,0,O.FW,O.FH)
local o for _, q in Mi.OB.zaulek do if q.id == "dziad" then o = q end end
local x, y = ekran(o.x, o.y) dane_ ..= ` klik {tostring(Mi.wcisk(x - O.cx, y - O.cy - 2.6 * R.KZ, 1))}` czasu(1.2) dane_ ..= ` okno {tostring(require(X.Dziadek).otwarte())}` kl(0,0,O.FW,O.FH)
return gotowe(1)
