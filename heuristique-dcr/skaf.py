"""Référence adaptée de Skaf et Boyd (IEEE TSP 2008) : troncature gloutonne aléatoire, un coefficient à la fois, les autres fixes.
Contrainte : J <= rho_k J* pour 20 niveaux rho_k entre 1,01 et 10 ; les passages aléatoires sont répétés jusqu'au budget."""

import pickle
from multiprocessing import Pool
from heuristique import *;from circuits import *;from iir import *
from filt import keep
def skaf(C,x0,bud,seed,e=0):
    g=np.random.default_rng(seed);J0=C.res(x0)[1];F=[];X=[];R=np.geomspace(1.01,10,20);t=0
    while e<bud:
        lim=R[t%20]*J0;t+=1;x=np.floor(x0*2.**16+.5)/2.**16;ch=True
        while ch and e<bud:
            ch=False
            for i in g.permutation(len(x)):
                for k in range(nbits(x[i])):
                    a=np.floor(x[i]*2.**k)/2.**k;ok=False
                    for v in ((a,a+2.**-k) if x[i]-a<=2.**-k/2 else (a+2.**-k,a)):
                        y=x.copy();y[i]=v;J=C.res(y)[1];e+=1
                        if J<=lim: ok=True;break
                    if ok: x=y;ch=True;break
        J=C.res(x)[1];c=C.cost(x);e+=1
        if c<1e8 and np.isfinite(J): F.append((J,c));X.append(x)
    return front(np.array(F),np.array(X))
CI=dict(FIR=FIR,Horner=Horner,Cascade=Cascade)
def one(a):
    if a[0]=='c': C=CI[a[1]]();return a,skaf(C,C.start(None),20000,a[2])
    _,ex,E,s=a;C=IIR(ex,E);seed(1000+s);S,_,n=varpro(C.D,C.nb,C.h,W,2000,20);return a,skaf(C,S[0],20000,s,n)
if __name__=='__main__':
    T=[('c',k,s) for k in CI for s in range(8)]+[('i',x,E,s) for x in PL for E in(.1,.01) for s in range(30)]
    with Pool(4) as p: r=p.map(one,T,1)
    A={};B={}
    for a,f in r: (A.setdefault((a[1],'Skaf-Boyd'),[]) if a[0]=='c' else B.setdefault((a[1],a[2],'Skaf-Boyd'),[])).append(f)
    pickle.dump((A,{k:keep(k[0],k[1],v) for k,v in B.items()}),open('rs.pkl','wb'))
