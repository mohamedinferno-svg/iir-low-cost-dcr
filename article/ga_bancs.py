"""AG classique et ABC suivis de la BWO sur B1 à B15 : même budget (20 000), mêmes graines 1000+s que les autres méthodes."""
import pickle,time
from multiprocessing import Pool
import bancs
from algos import run
def one(a): x,m,s=a;return a,run(x,.1,m,1000+s)
if __name__=='__main__':
    R={};t=time.time()
    with Pool(4) as p:
        for a,f in p.imap_unordered(one,[(x,m,s) for x in list(bancs.B)[::-1] for m in('GA+BWO','ABC+BWO') for s in range(30)],2): R.setdefault(a[:2],{})[a[2]]=f
    pickle.dump({k:[v[s] for s in range(30)] for k,v in R.items()},open('ga.pkl','wb'));print('fini',time.time()-t)
