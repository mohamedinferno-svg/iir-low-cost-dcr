"""Voisinage de l'optimum : coût des filtres dont J <= 1,1 J*, coefficients réels ou arrondis à un nombre aléatoire de bits."""
import sys,pickle,numpy as np
from multiprocessing import Pool
import bancs
from iir import *;from heuristique import *
XS=['Ex1','Ex2','Ex3','Ex4']+list(bancs.B)
def one(ex):
    C=IIR(ex,.1);seed(1);S,_,_=varpro(C.D,C.nb,C.h,W,20000,5);x,J,_=lm(C,S[0],np.ones(C.D,bool),80)
    A=C.jac(x);L=np.linalg.cholesky(np.linalg.pinv(A.T@A)+1e-15*np.eye(C.D));g=np.random.default_rng(0);R=[];Q=[];n=0
    def tir(): u=g.standard_normal(C.D);u/=np.linalg.norm(u);return x+L@u*np.sqrt(.1*J)*g.random()**.5
    while len(R)<1000:
        y=tir();Jy=C.res(y)[1]
        if Jy<=1.1*J: R.append((Jy,C.cost(y),np.abs(y-x).max()))
    while len(Q)<1000 and n<400000:
        n+=1;f=g.integers(0,15,C.D);y=np.floor(tir()*2.**f+.5)/2.**f;r,Jy=C.res(y)
        if r is not None and Jy<=1.1*J: Q.append((Jy,C.cost(y),np.abs(y-x).max()))
    # coefficients à zéro ou bits par coefficient : bornes de coût
    return ex,J,C.cost(x),np.array(R),np.array(Q),n
if __name__=='__main__':
    with Pool(3) as p: r=p.map(one,XS,1)
    pickle.dump(r,open('vois.pkl','wb'))
    for ex,J,c,R,Q,n in r: print(ex,'J* %.3e opt %.0f | réel 5-95%% %.0f-%.0f | réseau n=%d min %.0f 5%% %.0f 95%% %.0f max/min %.1f dist max %.4f'%(J,c,*np.percentile(R[:,1],[5,95]),len(Q),Q[:,1].min(),*np.percentile(Q[:,1],[5,95]),Q[:,1].max()/Q[:,1].min(),np.median(Q[:,2])),flush=True)
