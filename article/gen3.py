from gen_lib import *
import heur_p,pickle,time
from sensd import CF
R=L('sensd.pkl');r1=L(D+'heuristique-dcr/r1.pkl');base=L(D+'dmoo-ameliore/python/resultats_bruts.pkl');o=''
N1={'reference':'Reference','rho=5':r'$\rho_{\max}=5$','rho=20':r'$\rho_{\max}=20$','rho=100':r'$\rho_{\max}=100$','S=10':'10 zones','S=40':'40 zones','B=1':'pruning width 1','B=6':'pruning width 6','phase1=5':r'start phase 5\,\%','phase1=20':r'start phase 20\,\%','T=5000':r'$T=5\,000$','T=10000':r'$T=10\,000$','T=40000':r'$T=40\,000$'}
G={}
for x in('Ex1','Ex4','B7','B14'):
    if x[0]=='E':
        m0=min(f[0][:,0].min() for f in r1[x,.1,'DCR']);cr=1.1*np.median([f[0][0,1] for f in base[x,.1,'PSO+BWO']])
    else: m0=ms[x];cr=1.1*np.median([f[0][0,1] for f in p[x,'PSO+BWO']])
    h=plant(x)[0];l=min(1,np.log10(.5*np.sum(W*h[:N]**2)/m0));G[x]=(m0,cr,l)
for n in CF:
    o+=N1[n]
    for x in('Ex1','Ex4','B7','B14'):
        m0,cr,l=G[x];v=R[x,n];h=np.mean([hv(f[0],m0,cr,l) for f in v]);q=[at(f[0],1.05*m0) for f in v];k=np.isfinite(q).sum();o+=f' & {h:.3f} & {np.median(q):.0f}'+(f'$^{{{k}}}$' if k<10 else '')
    o+='\\\\\n'
open('tab/sensd.tex','w').write(o);print(o)
