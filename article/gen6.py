"""Tableau des six exemples du texte et figure à six cases ; figure des 19 systèmes ; vérification des chiffres."""
from gen_lib import *
import importlib.util as iu
_s=iu.spec_from_file_location('bancsC','../deuxieme-serie/bancs.py');_m=iu.module_from_spec(_s);_s.loader.exec_module(_m)
C={}
for c in 'abcd': C.update(L(f'../deuxieme-serie/donnees/conf_{c}.pkl'))
def stat(P,x,ms0=None):
    MM=['PSO+BWO',NT,'LS+arrondi','Q-NSGA-II','DCR'];F={m:[f[0] for f in P[x,m]] for m in MM};m0=ms0 or min(f[:,0].min() for m in MM for f in F[m])
    h=plant(x)[0];l=min(1,np.log10(.5*np.sum(W*h[:N]**2)/m0));cr=1.1*np.median([f[0,1] for f in F['PSO+BWO']])
    return m0,{m:np.mean([hv(f,m0,cr,l) for f in F[m]]) for m in MM},{(m,r):np.median([at(f,r*m0) for f in F[m]]) for m in MM for r in(1.05,2)}
o=''
for x,n in(('B3','3 / 2'),('B7','5 / 5'),('B11','6 / 6'),('C18','8 / 7'),('C23','8 / 7'),('C51','8 / 6')):
    m0,H,c=stat(p if x[0]=='B' else C,x,ms.get(x));o+=f'{x} & {n}'
    o+=''.join(' & '+(('\\textbf{%.3f}' if H[m]>=max(H.values())-5e-4 else '%.3f')%H[m]) for m in('PSO+BWO',NT,'LS+arrondi','Q-NSGA-II','DCR'))
    for r in(1.05,2):
        v=[c[m,r] for m in('LS+arrondi','Q-NSGA-II','DCR')];o+=''.join(' & '+(('\\textbf{%.0f}' if k<=min(v)+.5 else '%.0f')%k) for k in v)
    o+='\\\\\n';print(x,'J* %.2e'%m0,[f"{100*(c['DCR',r]/c['Q-NSGA-II',r]-1):+.1f}" for r in(1.05,2)],'vs LS',[f"{100*(c['DCR',r]/c['LS+arrondi',r]-1):+.1f}" for r in(1.05,2)])
print(o);open('tab/ex6.tex','w').write(o)
m0,H,c=stat(p,'B15',ms['B15']);print('B15',[100*(c['DCR',r]/c['Q-NSGA-II',r]-1) for r in(1.05,2)])
