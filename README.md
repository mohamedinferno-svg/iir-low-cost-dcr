# Low-cost fixed-point IIR filters: code and data

Archive on Zenodo: https://doi.org/10.5281/zenodo.25719446

Code, random seeds, protocols, raw results and Verilog files for the manuscript *Exploiting near-equivalent neighbouring solutions for low-cost fixed-point IIR filters: from evolutionary search to compensated descent* (M. Zelmat, E.-S. Lamini, H. Belbachir, S. Tagzout, A. Belouchrani).

The methods look for fixed-point IIR filters with a good compromise between the mean square error (MSE) and the hardware cost:

- **DCR**, compensated descent on a quantized lattice, the proposed method: `article/heuristique.py`, function `optimise`;
- **Q-NSGA-II**, NSGA-II on quantized coefficients: `article/algos.py`, function `nsgaq`.

## Quick start

Python 3 is required (tested on Linux with Python 3.13, numpy 2.5, scipy 1.18, numba 0.68 and matplotlib 3.11).

    pip install -r requirements.txt
    cd article
    python demo.py B3

`demo.py` prints the filters found by both methods on one system. The first run compiles the code, which takes about 30 s. Run every script from its own folder, because the paths are relative. On Windows (not tested), first type `set PYTHONUTF8=1` (cmd) or `$env:PYTHONUTF8=1` (PowerShell).

The `.pkl` files are Python pickles. As with any pickle, load them only from a copy you trust.

## Folders

| Folder | Content |
|---|---|
| `article/` | Main experiments: 15 test systems B1 to B15, tables and figures of the paper |
| `deuxieme-serie/` | Second series: 64 classical filters C1 to C64 |
| `heuristique-dcr/` | DCR on the examples D1 to D4 and on other circuits |
| `dmoo-ameliore/` | Q-NSGA-II on D1 to D4, Python and MATLAB versions |
| `comparaison-litterature/` | Filters published by other authors, evaluated with our MSE and cost; common-grid refit |
| `synthese-fpga/` | Verilog of 119 filters, choice of the filters, Yosys results |
| `vivado/` | Vivado script, run plan, Verilog and results of the 278 runs (Vivado 2026.1, xc7a35tcpg236-1) |

Folder names, comments and some output texts are in French. The folders hold their own copies of the shared modules, so that each one can be run alone. In `deuxieme-serie/r4` and `r8` the bound on the coefficients is 4 or 8 instead of 2.

### Main modules (`article/`)

| File | Content |
|---|---|
| `heuristique.py` | DCR |
| `algos.py` | Expected MSE, least squares (`varpro`), Q-NSGA-II (`nsgaq`), NSGA-II, PSO, GA, ABC |
| `bwo.py` | Bit-width optimization (BWO) and cost model |
| `iir.py`, `filt.py` | IIR filter as seen by DCR; final repair of the solutions |
| `bancs.py` | Systems B1 to B15 |
| `fx.py` | Fixed-point simulation of a filter |
| `heur_p.py` | DCR with adjustable parameters, for the sensitivity study |

### Names used in the data

| In the files | In the paper |
|---|---|
| `Ex1` to `Ex4` | D1 to D4 |
| `Deb_5_100_1` | NSGA-II (standard) |
| `NSGA-II` | NSGA-II with the settings of our 2023 article |
| `LS+arrondi` | LS + rounding |
| `Skaf-Boyd` | Truncation (our adaptation, not the authors' program) |
| `FR`, `b20.pkl` | Common-grid refit (based on the idea of Brglez, 1978, not his program) |
| `sans compensation`, `sans élagage` | DCR without compensation, without pruning |

### Reading `deuxieme-serie/resultats.txt`

One line per system: `J*` is the lowest MSE found by all methods. `HV` gives the mean hypervolume of NSGA-II (N), least squares + rounding (L), Q-NSGA-II (Q) and DCR (D). The parts `1.05:` and `2:` give the median costs at an MSE of at most 1.05 and 2 times `J*`, with the difference between DCR and Q-NSGA-II in brackets. The first part of the file is the confirmation with 30 new seeds, the second one all 64 systems with 10 runs.

## Rebuilding tables and figures from the stored results

This takes less than a minute in total.

| Script | Result |
|---|---|
| `article/gen.py`, `gen2.py`, `gen3.py`, `gen6.py` | `abl`, `cost`, `dev`, `ex6`, `hv`, `lut`, `sensd`, `six` in `article/tab/` |
| `article/indic.py` | IGD, diversity, confidence intervals and effect sizes: `igd`, `div`, `ci`, `ci2` |
| `article/entrees.py` | Other input signals and selected coefficients: `inp`, `sel` |
| `article/ga_an.py` | Conventional GA and ABC; confidence intervals of the LUT reductions |
| `article/figs.py`, `figs3.py` | `neighbourhood.pdf`; `examples6.pdf`, `fronts19.pdf` |
| `deuxieme-serie/figbar_art.py`, `stat.py` | `series2.pdf`; summary of the 64 systems |
| `comparaison-litterature/cmp.py`, then `gen.py` | Table of published filters |
| `comparaison-litterature/bil2.py ../article/b20.pkl` | DCR against common-grid refit |
| `heuristique-dcr/analyse_dcr.py` | D1 to D4 and other circuits |
| `vivado/an.py` | All Vivado comparisons (`comparaisons.txt`) |

## Running the experiments again

These runs are long and overwrite the stored `.pkl` files, so keep a copy.

- `article/`: `passe.py 1`, `crit.py > crit.txt`, `passe.py 2` (B1 to B15, 30 runs); `p3.py "Skaf-Boyd" 4`, `p3.py "sans compensation" 4`, `p3.py "sans élagage" 4`; `ga_bancs.py`, `vois.py`, `sensd.py`, `d_nsga.py`, `bits.py`, `bitsC.py`, `borne2.py`.
- `heuristique-dcr/`: `exemples_iir.py 30`, `autres_circuits.py`, `budget.py`, `skaf.py`, `borne.py`.
- `dmoo-ameliore/python/`: `job.py main`, `job.py sens`.
- `deuxieme-serie/`: `serie.py output.pkl 0 10 C1,C2` (file, first seed, last seed excluded, systems); `go.sh` for `r4` and `r8`.
- `comparaison-litterature/`: `brglez.py 30 20000 output.pkl`.
- `synthese-fpga/scripts/`: `synthese.py`, `verifie.py`, `ecp5.py`, `analyse.py` (packages `yowasp-yosys`, `yowasp-nextpnr-ecp5`, and Icarus Verilog).
- `vivado/`: `vivado -mode batch -source run_vivado.tcl -tclargs 1,2,3`.

The seeds are set in the scripts. The protocols were written before the computations; later corrections and additions are marked in them: `PROTOCOL.md` (English) and `PROTOCOLE.md` (French original) in `article/`, `deuxieme-serie/` and `synthese-fpga/`.

## What was checked

- With the stored data, the 14 LaTeX tables of `article/tab/` and the Vivado comparisons are rebuilt identically.
- 16 optimization runs (B3, B14, C18) were repeated and give exactly the stored fronts.
- The MATLAB version was tested with Octave, not with MATLAB. DCR exists in Python only, and the results of the paper come from the Python code.

## Licence

Code: MIT (`LICENSE`). Data, tables, figures and protocols: CC BY 4.0 (`LICENSE-DATA.md`). To cite this repository, use the DOI of the Zenodo archive, https://doi.org/10.5281/zenodo.25719446, see `CITATION.cff`.
