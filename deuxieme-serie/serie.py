import sys,pickle,time
from multiprocessing import Pool
import bancs,passe
ME=['PSO+BWO',passe.NT,'LS+arrondi','Q-NSGA-II','DCR']
if __name__=='__main__':
    out=sys.argv[1];s0,s1=int(sys.argv[2]),int(sys.argv[3]);xs=sys.argv[4].split(',') if len(sys.argv)>4 else list(bancs.B);R={};t=time.time()
    with Pool(4) as p:
        for a,f,d in p.imap_unordered(passe.one,[(x,m,s) for x in xs for m in ME for s in range(s0,s1)],1): R.setdefault(a[:2],{})[a[2]]=f
    pickle.dump({k:[v[s] for s in sorted(v)] for k,v in R.items()},open(out,'wb'));print(out,'fini',round(time.time()-t))
