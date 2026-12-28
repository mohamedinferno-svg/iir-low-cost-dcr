import pickle
from multiprocessing import Pool
import passe
T=[(f'Ex{i}',passe.NT,s) for i in(1,2,3,4) for s in range(30)]
if __name__=='__main__':
    R={}
    with Pool(4) as p:
        for a,f,t in p.imap_unordered(passe.one,T,1): R.setdefault(a[0],{})[a[2]]=f
    pickle.dump({k:[v[s] for s in range(30)] for k,v in R.items()},open('d_nsga.pkl','wb'))
