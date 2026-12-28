import glob,numpy as np,matplotlib;matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter,NullFormatter,LogLocator
from bil import *
plt.rcParams.update({'font.family':['Liberation Sans','DejaVu Sans'],'mathtext.fontset':'dejavusans','font.size':8.5,'axes.spines.top':False,'axes.spines.right':False,'xtick.color':'#52514e','ytick.color':'#52514e','pdf.fonttype':42})
R=lire(sorted(glob.glob('donnees/s_*.pkl'))+['r4/s.pkl','r8/s.pkl']);r=[an(R,x) for x in bancs.B]
f,A=plt.subplots(1,2,figsize=(7.1,2.9),sharey=True);rg=np.random.default_rng(0)
for a,rr,t in zip(A,(1.05,2),('within 5 % of the best MSE','within twice the best MSE')):
    for i,n in enumerate((4,5,6,7)):
        d=np.array([q['d'][rr] for q in r if q['nom'].endswith(f'model {n}') and np.isfinite(q['c']['Q-NSGA-II',rr]) and np.isfinite(q['c']['DCR',rr])])
        a.scatter(i+rg.uniform(-.16,.16,len(d)),d,s=22,color='#2a78d6',ec='white',lw=.6,zorder=3);a.plot([i-.28,i+.28],[np.median(d)]*2,color='#0b0b0b',lw=1.6,zorder=4)
        a.text(i,8,f'{len(d)}/16',ha='center',fontsize=7,color='#52514e')
    a.axhline(0,color='#52514e',lw=.8);a.set_xticks(range(4),[f'order {n}' for n in(4,5,6,7)]);a.set_title('Cost, MSE '+t,loc='left',fontsize=8.5);a.grid(axis='y',color='#e1e0d9',lw=.5);a.set_axisbelow(True);a.set_ylim(-32,12)
A[0].set_ylabel('DCR vs Q-NSGA-II, cost (%)');f.text(.01,.01,'Each dot is one system; bar: median. Top: systems on which both methods reach this MSE. Below 0, DCR is cheaper.',fontsize=7,color='#52514e');f.tight_layout(rect=(0,.05,1,1));f.savefig('serie2_bilan.pdf');f.savefig('serie2_bilan.png',dpi=150)
C=lire(sorted(glob.glob('donnees/conf_*.pkl')))
S=[(NT,'NSGA-II (standard)','#eb6834',1.4,'-',2),('LS+arrondi','LS + rounding','#8a8984',1.2,'-',3),('DCR','DCR','#2a78d6',3.6,'-',4),('Q-NSGA-II','Q-NSGA-II','#0b0b0b',1.1,'--',5)]
def fr(v,_):
    if v>=1e-3: return f'{v:g}'
    e=int(np.floor(np.log10(v)+1e-9));return f'{v/10**e:.0f}·10$^{{{e}}}$'
f,A=plt.subplots(2,2,figsize=(7.1,4.9))
for x,a in zip(('C18','C23','C51','C64'),A.flat):
    q=an(C,x);ms=q['ms'];P=np.array([z[0][0] for z in C[x,'PSO+BWO']]);hi=max(10*ms,2.5*np.median(P[:,0]));g=np.geomspace(ms,hi,400);top=0
    for m,l,c,w,s,z in S:
        y=np.median([[at(k[0],t) for t in g] for k in C[x,m]],0);y[~np.isfinite(y)]=np.nan
        if np.isfinite(y).any(): top=max(top,np.nanmax(y))
        a.step(g,y,where='post',color=c,lw=w,ls=s,zorder=z,label=l)
    i=P[:,0]<=hi;a.scatter(P[i,0],P[i,1],s=14,color='#1baf7a',ec='white',lw=.5,zorder=6,label='PSO + BWO (30 runs)')
    a.set_xscale('log');a.set_xlim(ms*.96,hi);a.set_ylim(0,1.12*max(top,P[i,1].max()));a.grid(color='#e1e0d9',lw=.5);a.set_axisbelow(True);a.set_title(f"{x}: {q['nom']}",loc='left',fontsize=8.5);a.xaxis.set_major_locator(LogLocator(10));a.xaxis.set_major_formatter(FuncFormatter(fr));a.xaxis.set_minor_formatter(NullFormatter());a.tick_params(labelsize=7.5)
    if (~i).any(): a.text(.98,.98,f'PSO: {(~i).sum()} outside',transform=a.transAxes,ha='right',va='top',fontsize=6.5,color='#52514e')
for a in A[:,0]: a.set_ylabel('Cost $\\varphi$')
for a in A[1]: a.set_xlabel('MSE $J$ (log scale)')
h,l=A[0,0].get_legend_handles_labels();f.tight_layout(rect=(0,0,1,.94));f.legend(h,l,loc='upper center',ncol=5,frameon=False,fontsize=8,columnspacing=1.2);f.savefig('serie2_exemples.pdf');f.savefig('serie2_exemples.png',dpi=150)
