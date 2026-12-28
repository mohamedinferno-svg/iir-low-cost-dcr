import pickle,numpy as np
R=pickle.load(open('p1.pkl','rb'));NT='Deb_5_100_1';ok=[]
from bancs import B
for x in B:
    p=np.array([f[0][0] for f in R[x,'PSO+BWO']]);J,c=np.median(p,0);o=[]
    for m in('NSGA-II',NT):
        n=sum(bool(((f[0][:,0]<=1.05*J)&(f[0][:,1]<=c)).any()) for f in R[x,m])
        s=[min(f[0][f[0][:,0]<=1.05*J,1],default=np.inf) for f in R[x,m]];o.append((n,np.median([f[0][0,0] for f in R[x,m]])/J,np.median(s)))
    if max(o[0][0],o[1][0])>=15: ok.append(x)
    print(x,B[x][4],f'| PSO J {J:.2e} coût {c:.0f}',*[f'| {n}/30 Jmin/Jpso {r:.2f} coût {k:.0f}' for n,r,k in o],'BON' if ok[-1:]==[x] else '')
print(ok)
