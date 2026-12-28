import sys,pickle,time
from multiprocessing import Pool
import bancs
from iir import *;from heuristique import *;from filt import keep
NT='Deb_5_100_1'
def one(a):
    x,m,s=a;t=time.time()
    if m=='DCR':
        C=IIR(x,.1);seed(1000+s);S,_,n=varpro(C.D,C.nb,C.h,W,2000,20);F,X,e=optimise(C,list(S),20000,e=n);f=front(F,X)
    elif m=='LS+arrondi':
        h,nb,na=plant(x);seed(1000+s);z=varpro(nb+na,nb,h,W,20000,1)[0][0];F=[[mse(z,nb,h,W),cost(z,nb,.1)]];X=[z]
        for k in range(17):
            y=np.floor(z*2.**k+.5)/2.**k
            if stable(y[nb:]):
                for u in (y,np.r_[np.floor(fitb(y[nb:],nb,h,W)*2.**k+.5)/2.**k,y[nb:]]): F.append([mse(u,nb,h,W),cost(u,nb,.1)]);X.append(u)
        f=front(np.array(F),np.array(X))
    else: f=run(x,.1,m,1000+s)
    if m in('DCR','Q-NSGA-II'): f=keep(x,.1,[f])[0]
    return a,f,time.time()-t
if __name__=='__main__':
    M={'1':['PSO+BWO','NSGA-II',NT],'2':['Q-NSGA-II','DCR','LS+arrondi']}[sys.argv[1]]
    R={};t0=time.time()
    with Pool(4) as p:
        for a,f,t in p.imap_unordered(one,[(x,m,s) for x in list(bancs.B)[::-1] for m in M for s in range(30)],1): R.setdefault(a[:2],{})[a[2]]=f
    pickle.dump({k:[v[s] for s in range(30)] for k,v in R.items()},open(f'p{sys.argv[1]}.pkl','wb'));print('fini',time.time()-t0)
