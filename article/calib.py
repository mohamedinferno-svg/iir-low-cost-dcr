import sys,numpy as np,pickle
from multiprocessing import Pool
from algos import *
def hv(F,ms,cr,L):
    s=0;m=1.
    for J,c in F:
        x=max(0,np.log10(J/ms)/L);y=c/cr
        if x<1 and y<m: s+=(1-x)*(m-y);m=y
    return s
V=['NSGA-II','Deb_20_20_1','Deb_15_20_1','Deb_5_20_1','Deb_2_20_1','Deb_2_20_2','Deb_2_100_2','Deb_5_100_1']
def one(a): return a,run(a[0],.1,a[1],7000+a[2])
if __name__=='__main__':
    with Pool(4) as p: r=p.map(one,[(x,m,s) for x in PL for m in V for s in range(10)],1)
    R={}
    for a,f in r: R.setdefault(a[:2],[]).append(f[0])
    B=pickle.load(open('../heuristique-dcr/r1.pkl','rb'))
    for x in PL:
        ms=min(f[0][:,0].min() for f in B[x,.1,'DCR']);h=plant(x)[0];L=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms));cr=1.1*np.median([f[0][0,1] for f in pickle.load(open('../dmoo-ameliore/python/resultats_bruts.pkl','rb'))[x,.1,'PSO+BWO']])
        print(x,[f"{m}: {np.mean([hv(f,ms,cr,L) for f in R[x,m]]):.3f} J{np.median([f[0,0] for f in R[x,m]])/ms:.1f}" for m in V],flush=True)
