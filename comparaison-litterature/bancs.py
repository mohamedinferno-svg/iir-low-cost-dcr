"""Liste fixée avant tout calcul. (numérateur, dénominateur, nb coef. numérateur, ordre du modèle, source)"""
from scipy.signal import butter,cheby1
import algos
P5=([.1084,.5419,1.0837,1.0837,.5419,.1084],[1,.9853,.9738,.3864,.1112,.0113])
P6=([1,0,-.4,0,-.65,0,.26],[1,0,-.77,0,-.8498,0,.6486])
S2=([.05,-.4],[1,-1.1314,.25]);S3=([-.2,-.4,.5],[1,-.6,.25,-.2]);S4=([1,-.9,.81,-.729],[1,.04,.2775,-.2101,.14])
bw6=butter(6,.4);bw8=butter(8,.45);bs8=butter(4,[.35,.65],'bandstop');ch6=cheby1(6,.5,.5)
B={ # publiés
 'B1':(*S2,1,1,'Shynk ordre 2, modèle 1'),'B2':(*S2,2,2,'Shynk ordre 2, modèle 2'),
 'B3':(*S3,2,2,'ordre 3, modèle 2'),'B4':(*S3,3,3,'ordre 3, modèle 3'),
 'B5':(*S4,4,4,'ordre 4, modèle 4'),
 'B6':(*P5,5,4,'ordre 5, modèle 4'),'B7':(*P5,6,5,'ordre 5, modèle 5'),
 'B8':([1],[1,-1.2,.6],1,2,'ordre 2 (1,2 ; 0,6), modèle 2'),'B9':([0,1.25,-.25],[1,-.3,.4],3,2,'ordre 2 (1,25 ; 0,25), modèle 2'),
 'B10':([1],[1,-1.4,.49],1,2,'ordre 2 (1,4 ; 0,49), modèle 2'),'B11':(*P6,7,6,'ordre 6, modèle 6'),
 # filtres classiques d'ordre plus élevé, modèle réduit d'un ordre
 'B12':(*bw6,6,5,'Butterworth ordre 6, modèle 5'),'B13':(*ch6,6,5,'Tchebychev ordre 6, modèle 5'),
 'B14':(*bw8,8,7,'Butterworth ordre 8, modèle 7'),'B15':(*bs8,8,7,'Coupe-bande ordre 8, modèle 7')}
for k,v in B.items(): algos.PL[k]=v[:4];algos.BR[k]=1
