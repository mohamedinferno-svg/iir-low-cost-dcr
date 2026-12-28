"""Réparation finale : tout coefficient que la BWO arrondirait est remplacé par sa valeur arrondie, puis la solution est réévaluée.
Le filtre réalisé est donc exactement le filtre évalué."""
import numpy as np
from bwo import falloc
from algos import PL,plant,W,mse,cost,stable,front
def fix(x,nb,E):
    for _ in range(4):
        r=falloc(-x[nb:],x[:nb],E);f=np.r_[r[3],r[2]].astype(float);y=np.floor(x*2.**f+.5)/2.**f
        if np.array_equal(x,y): return x
        x=y
        if not stable(x[nb:]): return None
    return None
def keep(ex,E,v):
    h,nb,na=plant(ex);o=[]
    for F,X in v:
        A=[];Y=[]
        for a,x in zip(F,X):
            y=fix(x,nb,E)
            if y is None: continue
            A.append(a if y is x else [mse(y,nb,h,W),cost(y,nb,E)]);Y.append(y)
        o.append(front(np.array(A),np.array(Y)))
    return o
