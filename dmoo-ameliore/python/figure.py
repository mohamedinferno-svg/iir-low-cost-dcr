import numpy as np,sys,matplotlib;matplotlib.use('Agg');import matplotlib.pyplot as plt,matplotlib.ticker as t
from algos import front,PL
from data import load
R=load();E=.1
C={'PSO+BWO':('#00b894','o'),'DMOO actuel':('#f47230','-'),'LS+arrondi':('#8a5fd1','--'),'Q-NSGA-II':('#257de0','-')}
LB={'en':['PSO then BWO (30 runs)','Seeded NSGA-II (merged front)','LS + rounding (merged front)','Q-NSGA-II (merged front)','Example','Expected MSE $J$ (log scale)','Cost $\\varphi$ (model units)'],
    'fr':['PSO puis BWO (30 exécutions)','Ancien DMOO (meilleur front)','Moindres carrés + arrondi','Q-NSGA-II proposé (meilleur front)','Exemple','MSE attendue (échelle log)','Coût (modèle BWO)']}
for lg,out in(('en','pareto.pdf'),('en','pareto_en.png'),('fr','pareto_fr.png')):
    L=LB[lg];fig,ax=plt.subplots(2,2,figsize=(9,6.6),dpi=200,facecolor='white')
    for a,ex in zip(ax.flat,PL):
        ms=min(f[0][:,0].min() for k,v in R.items() if k[0]==ex for f in v)
        for (m,(c,st)),lab in zip(C.items(),L):
            U=np.concatenate([f[0] for f in R[ex,E,m]])
            if st=='o': a.plot(U[:,0],U[:,1],'o',ms=5.5,mfc=c,mec='white',mew=.8,label=lab,zorder=2)
            else:
                F,_=front(U,U);F=F[F[:,0]<80*ms];a.step(F[:,0],F[:,1],where='post',color=c,lw=2,ls=st,zorder=4 if m[0]=='Q' else 3,label=lab)
        a.set_xscale('log');a.set_title(f'{L[4]} {ex[2]}',loc='left',fontsize=10.5,color='#0b0b0b')
        a.set_xlim(ms*.88,ms*{'Ex1':4,'Ex2':60,'Ex3':6,'Ex4':60}[ex]);a.set_ylim(0)
        a.xaxis.set_major_formatter(t.FuncFormatter(lambda v,_:(f'{v:g}'.replace('.',',') if lg=='fr' else f'{v:g}')));a.xaxis.set_minor_formatter(t.NullFormatter())
        if ex in('Ex1','Ex3'): a.set_xticks([.02,.05,.1] if ex=='Ex3' else [.04,.06,.1])
        a.grid(color='#e1e0d9',lw=.6);a.set_axisbelow(True)
        for s in('top','right'): a.spines[s].set_visible(False)
        for s in('left','bottom'): a.spines[s].set_color('#c3c2b7')
        a.tick_params(colors='#52514e',labelsize=8.5,which='both')
    for a in ax[1]: a.set_xlabel(L[5],fontsize=9,color='#52514e')
    for a in ax[:,0]: a.set_ylabel(L[6],fontsize=9,color='#52514e')
    h,l=ax[0,0].get_legend_handles_labels();fig.legend(h,l,loc='upper center',ncol=4,frameon=False,fontsize=8.5,columnspacing=1.4)
    fig.tight_layout(rect=(0,0,1,.95));fig.savefig(out);plt.close(fig)
