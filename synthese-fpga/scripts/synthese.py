"""Synthèse Yosys de tous les filtres distincts ; reprise possible (s/*.json)."""
import subprocess,re,json,os,pickle
from concurrent.futures import ThreadPoolExecutor
from gen import *
def liste():
    o=choix();U={}
    for d in o:
        if 'x' in d:
            C=Circuit(d['sys'],d['x']);d['id']=U.setdefault(C.cle(),(f'f{len(U):03d}',C))[0];del d['x']
    return o,dict(U.values())
def synth(a):
    i,C,st=a;n=f's/{i}_{st}'
    if os.path.exists(n+'.json'): return
    open(n+'.v','w').write(verilog(C,st))
    subprocess.run(['yowasp-yosys','-q','-p',f'read_verilog {n}.v; synth_xilinx -family xc7 -nodsp -noiopad -top filtre; tee -o {n}.txt stat -tech xilinx; write_verilog -noattr {n}_net.v'],check=True,capture_output=True)
    c={k:int(v) for v,k in re.findall(r'^\s*(\d+)\s+([A-Z][A-Z0-9_]+)\s*$',open(n+'.txt').read(),re.M)}
    json.dump(dict(LUT=sum(v for k,v in c.items() if re.fullmatch('LUT[1-6]',k)),FF=sum(v for k,v in c.items() if k.startswith('FD')),cells=c),open(n+'.json','w'))
if __name__=='__main__':
    os.makedirs('s',exist_ok=True);os.makedirs('v',exist_ok=True);o,U=liste();pickle.dump(o,open('choix.pkl','wb'))
    with ThreadPoolExecutor(4) as p: list(p.map(synth,[(i,C,st) for st in('csd','const','prog') for i,C in U.items()]))
    print('fini')
