"""Deuxième série, fixée par une règle avant tout calcul : plan complet
4 familles x 4 types x ordre du système {6, 8} x réduction d'ordre du modèle {1, 2} = 64 systèmes."""
from scipy.signal import butter,cheby1,cheby2,ellip
import algos
FAM={'Butterworth':lambda n,w,t:butter(n,w,t),'Chebyshev I':lambda n,w,t:cheby1(n,.5,w,t),
     'Chebyshev II':lambda n,w,t:cheby2(n,40,w,t),'elliptic':lambda n,w,t:ellip(n,.5,40,w,t)}
TYP={'low-pass':(.4,'low'),'high-pass':(.4,'high'),'band-pass':([.3,.6],'bandpass'),'band-stop':([.3,.6],'bandstop')}
B={};i=0
for red in (1,2):
    for n in (6,8):
        for t,(w,bt) in TYP.items():
            for f,g in FAM.items():
                i+=1;b,a=g(n if bt in('low','high') else n//2,w,bt);m=n-red
                B[f'C{i}']=(b,a,m+1,m,f'{f} {t} {n}, model {m}')
for k,v in B.items(): algos.PL[k]=v[:4];algos.BR[k]=1
