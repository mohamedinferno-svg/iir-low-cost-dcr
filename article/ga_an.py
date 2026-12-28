from gen_lib import *
from algos import mse
G=L('ga.pkl')
for x in B:
    h=plant(x)[0];l=min(1,np.log10(.5*np.sum(W*h[:N]**2)/ms[x]));cr=1.1*np.median([f[0][0,1] for f in p[x,'PSO+BWO']])
    print(x,*[f"{m[:3]} HV {np.mean(v):.3f} max {max(v):.3f} J/J* {np.median([f[0][0,0] for f in G[x,m]])/ms[x]:.2f} min {min(f[0][0,0] for f in G[x,m])/ms[x]:.3f} coût {np.median([f[0][0,1] for f in G[x,m]]):.0f}|" for m in('GA+BWO','ABC+BWO') for v in [[hv(f[0],ms[x],cr,l) for f in G[x,m]]]],'PSO %.3f DCR min %.3f'%(HV[x,'PSO+BWO'].mean(),HV[x,'DCR'].min()))
rng=np.random.default_rng(1);b=lambda v:(np.median(v).round(1),np.percentile(np.median(rng.choice(v,(10000,len(v))),1),[2.5,97.5]).round(1))
ls=np.array([121,513,556,446,515,647,631,868,799,772]);q=np.array([114,445,436,368,400,623,603,719,723,605]);d=np.array([114,337,344,340,372,394,624,633,598,507])
print('LUT vs LS',b(100*(1-d/ls)),'vs Q',b(100*(1-d/q)))
import sys;sys.path.insert(0,'../vivado');os.chdir('../vivado')
from an import D as DD,Q,HI as H2
f=Q[1][1]
for m in('PSO+BWO','LS+rounding'):
    v=np.array([100*(1-f(DD[f'B{i}','1.05*J_PSO','DCR'])/f(DD[f'B{i}','1.05*J_PSO',m])) for i in range(1,16)]);print('MSE PSO',m,b(v),v.round())
