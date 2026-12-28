"""Verilog (et netlist après synthèse avec --net) contre le modèle en entiers, et erreur face au filtre idéal."""
import sys,os,subprocess,glob
from concurrent.futures import ThreadPoolExecutor
from synthese import *
net='--net' in sys.argv;o,U=liste()
CELLS=sys.argv[sys.argv.index('--net')+1] if net else None
def un(a):
    i,C,st=a;w=f'v/{i}_{st}{"n" if net else ""}';os.makedirs(w,exist_ok=True)
    rng=np.random.default_rng(int(i[1:]));q=2.**C.fx
    xr=np.r_[100*q,np.zeros(150),C.pire()*q,-C.pire()*q,rng.uniform(-100,100,250 if net else 3000)*q,rng.choice([-100,100],200)*q]
    if net: xr=np.r_[100*q,np.zeros(40),C.pire(150)*q,rng.uniform(-100,100,150)*q,rng.choice([-100,100],60)*q]  # plus court : simulation porte à porte
    xi=[int(v) for v in np.floor(xr)];y=C.simule(xi)
    open(w+'/x.hex','w').write('\n'.join('%08x'%(v&0xffffffff) for v in xi));open(w+'/tb.v','w').write(banc(C,st,len(xi)))
    src=[os.path.abspath(f's/{i}_{st}_net.v'),CELLS] if net else [os.path.abspath(w+'/f.v')]
    if not net: open(w+'/f.v','w').write(verilog(C,st))
    subprocess.run(['iverilog','-g2012','-o','t','tb.v',*src]+(['-s','tb','-s','glbl'] if net and 'glbl' in open(CELLS).read() else []),cwd=w,check=True,capture_output=True)
    r=subprocess.run(['vvp','-n','t'],cwd=w,capture_output=True,text=True).stdout.split()
    r=[int(v) if v.lstrip('-').isdigit() else None for v in r if not v.startswith('$') ]
    r=[v for v in r][:len(y)]
    return i,st,r==y,float(np.max(np.abs(np.array(y)*2.**-C.fz-C.ideal(xi))))
with ThreadPoolExecutor(4) as p: R=list(p.map(un,[(i,C,st) for i,C in U.items() for st in (('csd','const') if net else('csd','const','prog')) if not net or os.path.exists(f's/{i}_{st}.json')]))
print(len(R),'circuits ; identiques :',sum(r[2] for r in R),'; erreur max',max(r[3] for r in R),'; au-dessus de 0,1 :',sum(r[3]>.1 for r in R))
print([r for r in R if not r[2] or r[3]>.1][:12])
