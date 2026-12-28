"""Simulation au bit près de la forme directe I (entiers) : erreur de sortie, débordements, cycles limites."""
import numpy as np
from numba import njit
@njit(cache=True)
def q(v,s):  # arrondi au plus proche d'un entier d'échelle 2^s (décalage à droite de s bits)
    if s<=0: return v<<(-s)
    return (v+(1<<(s-1)))>>s
@njit(cache=True)
def sim(x,b,a,Fb,Fa,V,fx,fz,IBz):
    """retourne y virgule fixe (réel), y idéal, nb dépassements"""
    n=len(x);lb=len(b);la=len(a);xi=np.empty(n,np.int64);yi=np.zeros(n,np.int64);yr=np.zeros(n);ov=0
    bi=np.empty(lb,np.int64);ai=np.empty(la,np.int64)
    for i in range(lb): bi[i]=round(b[i]*2.**Fb[i])
    for i in range(la): ai[i]=round(a[i]*2.**Fa[i])
    lim=1<<(IBz-1+fz)
    for k in range(n):
        xi[k]=int(np.floor(x[k]*2.**fx+.5));s=0;r=0.
        for i in range(min(lb,k+1)): s+=q(bi[i]*xi[k-i],Fb[i]+fx-V); r+=b[i]*x[k-i]
        for i in range(min(la,k)): s+=q(ai[i]*yi[k-1-i],Fa[i]+fz-V); r+=a[i]*yr[k-1-i]
        yi[k]=q(s,V-fz);yr[k]=r
        if yi[k]>=lim or yi[k]<-lim: ov+=1
    return yi*2.**-fz,yr,ov
