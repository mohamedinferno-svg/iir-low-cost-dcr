"""Simulation entière des filtres DCR et Q-NSGA-II retenus (J<=1,05 J*), un par exécution."""
import pickle,sys,os,numpy as np
from multiprocessing import Pool
import bancs
from fx import sim
from bwo import falloc
from algos import PL
D='../'
r1=pickle.load(open(D+'heuristique-dcr/r1.pkl','rb'));p2=pickle.load(open('p2.pkl','rb'))
T=[(x,E,m) for x in('Ex1','Ex2','Ex3','Ex4') for E in(.1,.01) for m in('DCR',)]+[(x,.1,m) for x in bancs.B for m in('DCR','Q-NSGA-II')]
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
    pickle.dump(r,open('bits.pkl','wb'))
    for t in r: print(*t[0],'n=%d err %.4f ov %d osc %.4f'%t[1:])
    for E in(.1,.01): print(E,sum(t[1] for t in r if t[0][1]==E),max(t[2] for t in r if t[0][1]==E),sum(t[3] for t in r),max(t[4] for t in r if t[0][1]==E))
