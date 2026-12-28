import pickle,sys
from multiprocessing import Pool
import bancs,heur_p
from iir import *;from heur_p import *;from filt import keep
CF={'reference':{},'rho=5':dict(rho=5.),'rho=20':dict(rho=20.),'rho=100':dict(rho=100.),'S=10':dict(NS=10),'S=40':dict(NS=40),'B=1':dict(BB=1),'B=6':dict(BB=6),'phase1=5':dict(fr=.05),'phase1=20':dict(fr=.2),'T=5000':dict(bud=5000),'T=10000':dict(bud=10000),'T=40000':dict(bud=40000)}
def one(a):
    x,n,s=a;k=CF[n];heur_p.NS=k.get('NS',20);heur_p.BB=k.get('BB',3);b=k.get('bud',20000);C=IIR(x,.1);seed(9000+s)
    S,_,e=varpro(C.D,C.nb,C.h,W,int(b*k.get('fr',.1)),20);F,X,_=optimise(C,list(S),b,rho=k.get('rho',10.),e=e);return a,keep(x,.1,[front(F,X)])[0]
if __name__=='__main__':
    R={}
    with Pool(4) as p:
        for a,f in p.imap_unordered(one,[(x,n,s) for n in CF for x in('B14','B7','Ex4','Ex1') for s in range(10)],1): R.setdefault(a[:2],[]).append(f)
    pickle.dump(R,open('sensd.pkl','wb'));print('fini sens')
