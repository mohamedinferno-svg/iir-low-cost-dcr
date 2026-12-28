"""Placement-routage ECP5 (nextpnr) : filtres du plafond PSO, écriture csd, tous les systèmes."""
from synthese import *
def pnr(a):
    i,C=a;n=f's/{i}_ecp5'
    if os.path.exists(n+'.res'): return
    open(n+'.v','w').write(verilog(C,'csd'))
    subprocess.run(['yowasp-yosys','-q','-p',f'read_verilog {n}.v; synth_ecp5 -nodsp -top filtre -json {n}_n.json'],check=True,capture_output=True)
    r=subprocess.run(['yowasp-nextpnr-ecp5','--25k','--package','CABGA381','--freq','50','--seed','1','--json',n+'_n.json','--lpf-allow-unconstrained','--timing-allow-fail'],capture_output=True,text=True)
    t=r.stderr+r.stdout;f=re.findall(r'Max frequency for clock.*?: ([\d.]+) MHz',t);c=re.findall(r'Total LUT4s:\s+(\d+)',t)
    if not f: print(i,t[-600:]);return
    json.dump(dict(Fmax=float(f[-1]),LUT4=int(c[-1])),open(n+'.res','w'))
if __name__=='__main__':
    import sys
    o,U=liste();I=sorted({d['id'] for d in o if d['niv']=='PSO' and 'id' in d});I=I[:int(sys.argv[1])] if len(sys.argv)>1 else I
    with ThreadPoolExecutor(4) as p: list(p.map(pnr,[(i,U[i]) for i in I]))
    print('fini',len(I))
