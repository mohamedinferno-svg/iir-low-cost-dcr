"""Relance toutes les expériences : python3 job.py main | sens"""
import sys,pickle
from algos import *
from multiprocessing import Pool
def f(a): return a,[run(a[0],a[1],a[2],1000+s) for s in range(30)]
def g(a):
    ex,n,kw=a;h,nb,na=plant(ex);D=nb+na;o=[];P=kw.get('P',100);bud=kw.get('bud',20000)
    for s in range(30):
        seed(5000+s);HF=np.full((bud+400,2),1e9);HX=np.zeros((bud+400,D));b1=int(bud*kw.get('fr',.1));S,_,_=varpro(D,nb,h,W,b1,20)
        e=nsgaq(D,nb,h,W,.1,bud-b1,S,HF,HX,0,P,True,0.,True,kw.get('pr',.4),kw.get('pb',.35));o.append(front(HF[:e],HX[:e]))
    return (ex,n),o
CF=[('reference',{}),('P=50',dict(P=50)),('P=200',dict(P=200)),('phase1=5%',dict(fr=.05)),('phase1=20%',dict(fr=.2)),('phase1=40%',dict(fr=.4)),('refit=0',dict(pr=0.)),('refit=0.2',dict(pr=.2)),('refit=0.8',dict(pr=.8)),('drop=0.15',dict(pb=.15)),('drop=0.55',dict(pb=.55)),('budget=5000',dict(bud=5000)),('budget=10000',dict(bud=10000)),('budget=40000',dict(bud=40000))]
def ls(a):
    from bwo import falloc
    ex,E,m=a;h,nb,na=plant(ex);D=nb+na;o=[]
    for s in range(30):
        if m[0]=='L': seed(1000+s);x=varpro(D,nb,h,W,20000,1)[0][0]
        else: seed(1000+s);x=pso(D,nb,h,W,20000,np.zeros((20000,D)))[0]
        F=[[mse(x,nb,h,W),cost(x,nb,E)]];X=[x]
        for k in range(17):
            y=np.floor(x*2.**k+.5)/2.**k
            if stable(y[nb:]):
                for z in (y,np.r_[np.floor(fitb(y[nb:],nb,h,W)*2.**k+.5)/2.**k,y[nb:]]): F.append([mse(z,nb,h,W),cost(z,nb,E)]);X.append(z)
        o.append(front(np.array(F),np.array(X)))
    return a,o
def go(a): return ls(a) if a[2].endswith('arrondi') else f(a)
if __name__=='__main__':
    with Pool() as p:
        if sys.argv[1]=='main': pickle.dump(dict(p.imap_unordered(go,[(x,E,m) for x in PL for E in(.1,.01) for m in METH],1)),open('resultats_bruts.pkl','wb'))
        else: pickle.dump(dict(p.imap_unordered(g,[(x,n,k) for n,k in CF for x in PL],1)),open('sens.pkl','wb'))
