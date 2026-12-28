"""Budgets réduits, mêmes graines que l'étude de sensibilité de Q-NSGA-II (5000+s, E=0,1)."""
import pickle
from multiprocessing import Pool
from iir import *;from heuristique import *;from filt import keep
def one(a):
    ex,b,s=a;C=IIR(ex,.1);seed(5000+s);S,_,n=varpro(C.D,C.nb,C.h,W,b//10,20)
    F,X,e=optimise(C,list(S),b,e=n);return a,front(F,X)
if __name__=='__main__':
    with Pool(4) as p: r=p.map(one,[(x,b,s) for b in(5000,) for x in('Ex4','Ex2','Ex3','Ex1') for s in range(30)],1)
    R={}
    for a,f in r: R.setdefault(a[:2],[]).append(f)
    pickle.dump({k:keep(k[0],.1,v) for k,v in R.items()},open('rb.pkl','wb'))
