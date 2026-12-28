import pickle,glob,numpy as np
from algos import *
from bwo import falloc
from numba import njit
from fx import q
from math import floor,log2,ceil
from data import load
R=load()
def w(v): return max(floor(log2(v))+2,1) if v>0 else 1
@njit
def sim(x,bi,ai,Fb,Fa,V,fx,fz,LB,LA,LP,LQ,LS,LZ):
    n=len(x);lb=len(bi);la=len(ai);xi=np.empty(n,np.int64);y=np.zeros(n,np.int64);o=np.zeros(4,np.int64)
    for k in range(n):
        xi[k]=int(np.floor(x[k]*2.**fx+.5));s=0
        for i in range(lb-1,-1,-1):
            p=q(bi[i]*xi[k-i],Fb[i]+fx-V) if k>=i else 0
            if p>=LP[i] or p< -LP[i]: o[0]+=1
            s+=p
            if s>=LB[i] or s< -LB[i]: o[1]+=1
        t=0
        for i in range(la-1,-1,-1):
            p=q(ai[i]*y[k-1-i],Fa[i]+fz-V) if k>i else 0
            if p>=LQ[i] or p< -LQ[i]: o[0]+=1
            t+=p
            if t>=LA[i] or t< -LA[i]: o[1]+=1
        u=s+t
        if u>=LS or u< -LS: o[2]+=1
        y[k]=q(u,V-fz)
        if y[k]>=LZ or y[k]< -LZ: o[3]+=1
    return o
r=np.random.default_rng(0);T=np.zeros(4,int);n=0
for (ex,E,m),v in sorted(R.items()):
    if m!='Q-NSGA-II': continue
    nb=PL[ex][2];ms=min(f[0][:,0].min() for k,vv in R.items() if k[0]==ex for f in vv);t=np.zeros(4,int)
    for F,X in v:
        i=np.where(F[:,0]<=1.05*ms)[0]
        if len(i)==0: continue
        i=i[np.argmin(F[i,1])];b=X[i][:nb];a=-X[i][nb:];c,ez,Fa,Fb,V,fx_,fz,IBz=falloc(a,b,E)
        h=np.zeros(3000)
        for k in range(3000): h[k]=(b[k] if k<nb else 0)+sum(a[j]*h[k-1-j] for j in range(min(len(a),k)))
        Rg=100*np.abs(h).sum();lim=lambda ibw:1<<(ibw-1+V)
        sb=[100*np.abs(b[i:]).sum() for i in range(nb)];sa=[Rg*np.abs(a[i:]).sum() for i in range(len(a))]
        LB=np.array([lim(w(z)) for z in sb]);LA=np.array([lim(w(z)) for z in sa]);LP=np.array([lim(w(100*abs(z))) for z in b]);LQ=np.array([lim(w(Rg*abs(z))) for z in a])
        LS=lim(max(w(Rg),1)); LZ=1<<(IBz-1+fz)
        bi=np.array([round(z*2.**f) for z,f in zip(b,Fb)]);ai=np.array([round(z*2.**f) for z,f in zip(a,Fa)])
        for x in [r.uniform(-100,100,20000),100*np.sin(np.arange(20000)*r.uniform(.05,3)),100*np.sign(h[::-1]+1e-300)]: t+=sim(x,bi,ai,Fb,Fa,V,fx_,fz,LB,LA,LP,LQ,LS,LZ)
        n+=1
    print(ex,E,'produits, accumulateurs partiels, somme finale, sortie :',t)
print(n)
