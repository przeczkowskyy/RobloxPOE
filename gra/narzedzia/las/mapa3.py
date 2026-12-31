# próbna mapa: las
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from uklad import Uklad,KLIENT
U=Uklad()
U.pole('a',6,20,4,3); U.sciezka('b',[(9,19),(13,16)]); U.pole('c',16,14,5,4); U.sciezka('d',[(16,10),(17,7)]); U.pole('e',19,5,6,3); U.sciezka('f',[(21,14),(26,14)]); U.pole('g',30,17,6,5); U.sciezka('h',[(30,12),(31,10)]); U.pole('i',32,6,5,4,3)
U.woda(30,18,2,2)
U.daj('S',4,20); U.daj('M',32,6); U.daj('X',34,4); U.daj('r',16,14); U.daj('r',19,5); U.daj('r',28,15); U.daj('C',22,4)
WIDOK=(16,14)
if __name__=='__main__':
    U.sprawdz(); U.zapisz(KLIENT+'/Uklad3.luau')
