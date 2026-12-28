import pickle,numpy as np,bancs
from algos import plant,W,N
from scipy.stats import mannwhitneyu
D='../article/'
P={**pickle.load(open(D+'p1.pkl','rb')),**pickle.load(open(D+'p2.pkl','rb'))}
R=pickle.load(open('../heuristique-dcr/r1.pkl','rb'));Q=pickle.load(open(__import__('sys').argv[1],'rb'))
at=lambda F,l:min(F[F[:,0]<=l,1],default=np.inf)
def hv(F,ms,cr,L):
    s=0;m=1.
    for J,c in F[np.argsort(F[:,0])]:
        x=max(0,np.log10(J/ms)/L);y=c/cr
        if x<1 and y<m: s+=(1-x)*(m-y);m=y
    return s
rows=[]
for k in ['Ex1','Ex2','Ex3','Ex4']+list(bancs.B):
    d=P[k,'DCR'] if k[0]=='B' else R[k,.1,'DCR'];q=Q[k]
    ms=min(f[0][:,0].min() for f in list(d)+list(q));h=plant(k)[0];L=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms))
    cr=1.1*np.median([f[0][np.argmin(f[0][:,0]),1] for f in list(d)+list(q)])  # reference de cout propre a cette comparaison
    H=[[hv(f[0],ms,cr,L) for f in z] for z in (d,q)]
    r=[k]+[np.median([at(f[0],l*ms) for f in z]) for l in (1.05,1.5,2) for z in (d,q)]+[np.mean(H[0]),np.mean(H[1])]
    p=mannwhitneyu(*H).pvalue if np.std(H[0])+np.std(H[1])>0 else 1
    r.append(p);rows.append(r);print('%s 1.05: %d/%d 1.5: %d/%d 2: %d/%d HV %.3f/%.3f p=%.0e'%tuple(r))
a=np.array([r[1:7] for r in rows])
for i,l in enumerate((1.05,1.5,2)):
    g=a[:,2*i]/a[:,2*i+1]-1;print(l,'DCR contre reopt mediane %.1f%% min %.1f max %.1f, DCR meilleur %d egal %d moins bon %d'%(100*np.median(g),100*g.min(),100*g.max(),(g<-1e-9).sum(),(abs(g)<1e-9).sum(),(g>1e-9).sum()))
g=a[:,0]/a[:,1]-1;print('ordres eleves 1.05',np.round(100*g[[3,9,10,14,15,16,17,18]],1))
print('HV : DCR devant sur',sum(r[7]>r[8] for r in rows),'systemes sur',len(rows),'; ecart minimal %.2e'%min(r[7]-r[8] for r in rows))
i=[k for k,r in enumerate(rows) if r[0] in('B6','B7','B11','B12','B13','B14','B15')]
for n,l in enumerate((1.05,1.5,2)): print('ordres 5 a 8 (7 systemes)',l,'mediane %.1f%%'%(100*np.median(a[i,2*n]/a[i,2*n+1]-1)))
