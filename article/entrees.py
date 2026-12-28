"""Filtres DCR retenus (J<=1,05 J*) : coefficients exacts, module des pôles, erreur avec six types d'entrée. Produit tab/inp.tex et tab/sel.tex."""
from gen_lib import *
import importlib.util as iu,algos
from scipy.signal import lfilter
from algos import PL,mse,cost,stable
_s=iu.spec_from_file_location('bancsC','../deuxieme-serie/bancs.py');_m=iu.module_from_spec(_s);_s.loader.exec_module(_m)
C={}
for c in 'abcd': C.update(L(f'../deuxieme-serie/donnees/conf_{c}.pkl'))
P={**{k:v for k,v in p.items()},**C};r1=L(D+'heuristique-dcr/r1.pkl')
MM=['PSO+BWO',NT,'LS+arrondi','Q-NSGA-II','DCR']
def sel(x,rho=1.05,v=None):
    if x[0]=='E': v=r1[x,.1,'DCR'];m0=min(f[0][:,0].min() for f in v)
    else: v=P[x,'DCR'];m0=ms.get(x) or min(f[0][:,0].min() for m in MM for f in P[x,m])
    F=np.concatenate([f[0] for f in v]);X=np.concatenate([f[1] for f in v]);i=np.where(F[:,0]<=rho*m0)[0];i=i[np.lexsort((F[i,0],F[i,1]))[0]];return m0,F[i],X[i]
def opt(x): # meilleur filtre non arrondi : premier point des moindres carrés
    v=P[x,'LS+arrondi'];f=min(v,key=lambda f:f[0][0,0]);return f[1][0]
rad=lambda a:max(abs(np.roots(np.r_[1,a]))) if len(a) else 0
r=np.random.default_rng(3);n=200000;u=r.normal(0,.5,n);t=np.arange(n)
IN=[('White Gaussian',u),(r'AR(1), pole $+0.8$',lfilter([.6],[1,-.8],u)),(r'AR(1), pole $-0.8$',lfilter([.6],[1,.8],u)),('White uniform',r.uniform(-1,1,n)),('Sine, $f=0.05$',np.sin(.1*np.pi*t)),('Sine, $f=0.2$',np.sin(.4*np.pi*t))]
EX=['B3','B7','B11','C18','C23','C51']
T={}
for x in ['B%d'%i for i in range(1,16)]+['C18','C23','C51']:
    BB,AA,nb,na=PL[x];m0,f,y=sel(x);z=opt(x);T[x]=[]
    for nm,s in IN:
        d=lfilter(BB,AA,s);T[x].append([np.mean((d-lfilter(k[:nb],np.r_[1,k[nb:]],s))**2)/np.mean(d**2) for k in(y,z)])
    print(x,'J/J* %.3f'%(f[0]/m0),'coût',f[1],'pôle %.3f optimum %.3f système %.3f'%(rad(y[nb:]),rad(z[nb:]),rad(AA[1:])),'zéros',int(np.sum(y==0)),' '.join('%.1e(%.1e)'%tuple(q) for q in T[x]))
def e(v):
    v*=100
    if v<1e-10: return '0'
    if v>=1: return '%.0f'%v if v>=100 else '%.1f'%v
    if v>=1e-3: return ('%.2g'%v)
    k,z=('%.0e'%v).split('e');return f'${k}\\!\\cdot\\!10^{{{int(z)}}}$'
o=''
for x in ['B1','B3','B7','B11','B13','B15','C18','C23','C51']:
    nb=PL[x][2];o+=f'{x} & {rad(sel(x)[2][nb:]):.3f}'+''.join(f' & {e(T[x][i][0])} ({e(T[x][i][1])})' for i in(0,3,1,2,4,5))+'\\\\\n'
open('tab/inp.tex','w').write(o);print(o)
def q(v):
    for f in range(40):
        if v*2**f==int(v*2**f): break
    k=int(v*2**f);return f'{k}' if f==0 else f'{k}\\!:\\!{f}'
o=''
for x in ['Ex1','Ex2','Ex3','Ex4']+EX:
    nb=PL[x][2];m0,f,y=sel(x);assert abs(mse(y,nb,plant(x)[0],W)/f[0]-1)<1e-9 and cost(y,nb,.1)==f[1]
    a,b=('%.3e'%f[0]).split('e')
    o+=f"{x.replace('Ex','D')} & $b=({',\\,'.join(q(v) for v in y[:nb])})$ & ${a}\\!\\times\\!10^{{{int(b)}}}$ & {f[1]:.0f} & {rad(y[nb:]):.3f}\\\\\n & $a=({',\\,'.join(q(v) for v in y[nb:])})$ & & &\\\\\n"
open('tab/sel.tex','w').write(o);print(o)
from bwo import falloc
E1=sel('Ex1')[2];print(E1,falloc(-E1[2:],E1[:2],.1))
# écart à la conception en deux étapes : coût de l'optimum non arrondi
rng=np.random.default_rng(1);v=[]
for x in B: z=opt(x);nb=PL[x][2];v.append(100*(1-med(x,'DCR',1.05*ms[x])[0]/cost(z,nb,.1)))
v=np.array(v);b=lambda v:np.percentile(np.median(rng.choice(v,(10000,len(v))),1),[2.5,97.5]).round(1);print('deux étapes',v.round(1),np.median(v),b(v))
