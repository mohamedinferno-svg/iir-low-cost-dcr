"""Simulation entière des filtres DCR et Q-NSGA-II retenus (J<=1,05 J*), un par exécution."""
import pickle,sys,os,numpy as np
from multiprocessing import Pool
import importlib.util as iu,algos
_s=iu.spec_from_file_location('bancsC','../deuxieme-serie/bancs.py');_m=iu.module_from_spec(_s);_s.loader.exec_module(_m)
from fx import sim
from bwo import falloc
from algos import PL
D='../'
r1=pickle.load(open(D+'heuristique-dcr/r1.pkl','rb'));p2={}
for c in 'abc': p2.update(pickle.load(open(f'../deuxieme-serie/donnees/conf_{c}.pkl','rb')))
import sys;sys.path.append('../deuxieme-serie')
T=[(x,.1,m) for x in('C18','C23','C51') for m in('DCR','Q-NSGA-II')]
def one(t):
    x,E,m=t;v=r1[t] if x[0]=='E' else p2[x,m];w=r1[x,E,'DCR'] if x[0]=='E' else p2[x,'DCR'];ms=min(f[0][:,0].min() for f in w)
    nb=PL[x][2];g=np.random.default_rng(0);S={}
    for F,X in v:
        i=np.where(F[:,0]<=1.05*ms)[0]
        if len(i): i=i[np.argmin(F[i,1])];S[X[i].tobytes()]=X[i]
    wo=0;ov=0;lc=0
    for y in S.values():
        b=y[:nb];a=-y[nb:];c,ez,Fa,Fb,V,fx_,fz,IBz=falloc(a,b,E);h=np.zeros(3000)
        for k in range(3000): h[k]=(b[k] if k<nb else 0)+sum(a[j]*h[k-1-j] for j in range(min(len(a),k)))
        for u in [g.uniform(-100,100,20000),100*np.sin(np.arange(20000)*g.uniform(.05,3)),100*np.sign(h[::-1]+1e-300)]:
            q,yr,o=sim(u,b,a,Fb,Fa,V,fx_,fz,IBz);wo=max(wo,np.max(np.abs(q-yr)));ov+=o
        q,_,_=sim(np.r_[g.uniform(-100,100,500),np.zeros(5000)],b,a,Fb,Fa,V,fx_,fz,IBz);lc=max(lc,np.max(np.abs(q[-500:])))
    return t,len(S),wo,ov,lc
if __name__=='__main__':
    with Pool(3) as p: r=p.map(one,T,1)
    pickle.dump(r,open('bitsC.pkl','wb'))
    for t in r: print(*t[0],'n=%d err %.4f ov %d osc %.4f'%t[1:])
    for E in(.1,): print(E,sum(t[1] for t in r if t[0][1]==E),max(t[2] for t in r if t[0][1]==E),sum(t[3] for t in r),max(t[4] for t in r if t[0][1]==E))
