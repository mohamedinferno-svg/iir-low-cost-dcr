import pickle,re,sys,numpy as np
D='../';L=lambda f:pickle.load(open(f,'rb'))
import sys
at=lambda F,l:min(F[F[:,0]<=l,1],default=np.inf)
r1=L(D+'heuristique-dcr/r1.pkl');_,si=L(D+'heuristique-dcr/rs.pkl');r1.update(si);fr=L('b20.pkl')
base=L(D+'dmoo-ameliore/python/resultats_bruts.pkl')
from filt import keep
o=''
for i in '1234':
    x='Ex'+i
    for E in(.1,.01):
        v={'LS':base[x,E,'LS+arrondi'],'SB':r1[x,E,'Skaf-Boyd'],'FR':(fr if E==.1 else L('b20_E001.pkl'))[x],'Q':keep(x,E,base[x,E,'Q-NSGA-II']),'DCR':r1[x,E,'DCR'],'NC':r1[x,E,'sans compensation'],'NP':r1[x,E,'sans élagage']}
        ms=min(f[0][:,0].min() for a in v.values() if a for f in a);o+=f'D{i} & {E} '
        for r in(1.05,2):
            c={k:np.median([at(f[0],r*ms) for f in a]) if a else None for k,a in v.items()};b=min(c[k] for k in('LS','SB','FR','Q','DCR'))
            print(x,E,r,c)
            for k in('LS','SB','FR','Q','DCR'): o+='& '+('n.t.' if c[k] is None else ('\\textbf{%.0f}' if c[k]<=b+.5 else '%.0f')%c[k])+' '
        o+='\\\\\n'
open('tab/dev.tex','w').write(o)
# LUT
t=open(D+'synthese-fpga/resultats.txt',encoding='utf-8').read();o='';tab={}
for pl in('PSO','fin'):
    b=t.split(f'== plafond {pl} ==')[1].split('==')[0].split('\n')[2:17]
    for l in b:
        w=re.split(r'\s{2,}',l.strip());tab[pl,w[0]]=[None if c=='-' else [int(k) for k in c.split()[0].split('/')] for c in w[1:]]
for x in ['B%d'%i for i in range(1,16)]:
    o+=x
    for pl in('PSO','fin'):
        r=tab[pl,x];q=[r[0],r[3],r[4],r[5]];q=q if pl=='PSO' else q[1:];b=min(k[0] for k in q)
        o+=''.join(' & '+('--' if k is None else ('\\textbf{%d}' if k[0]==b else '%d')%k[0]) for k in q)
    o+='\\\\\n'
open('tab/lut.tex','w').write(o);print(o)
