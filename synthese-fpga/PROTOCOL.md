# Protocol, written before any synthesis

English translation of `PROTOCOLE.md`.

**Question.** Is the gain measured by the cost model also found in LUTs after synthesis, knowing that the tool already simplifies multiplications by a constant?

**Systems.** The 15 systems B1 to B15 (`article/bancs.py`), without selection. No new optimization: the stored fronts are used (`p1.pkl`, `p2.pkl`, 30 runs).

**Methods.** PSO + BWO, NSGA-II of the project folder, standard NSGA-II (SBX), least squares + rounding, Q-NSGA-II, DCR.

**Equal accuracy.** Three MSE limits per system:
- `PSO`: 1.05 x the median MSE of PSO;
- `NSGA`: 1.05 x the best median MSE of the two NSGA-II;
- `fin`: 1.05 x the lowest known MSE.

In all cases the allowed rounding error is 0.1 for |x| <= 100 (constraint already used).

**Choice of the filter.** For each method and limit: in each run, the filter with the lowest *model* cost under the limit; then, among the runs that reach it, the one with the median cost (low median). At least 10 runs out of 30 are needed, otherwise the cell stays empty. The choice never uses the LUTs.

**Circuit.** Direct form, one sample per cycle, widths of the BWO model (IBx+fx, IBz+fz, V), products rounded to V bits. Three descriptions:
- `const`: constants written `x * constant` (the tool simplifies as it can);
- `csd`: explicit shifts and additions, canonical signed digits (close to what a good tool does);
- `prog`: coefficients on inputs, full multipliers (the situation described by the cost model).

**Tool.** Yosys `synth_xilinx -family xc7 -nodsp -noiopad`, main measure: estimated LUTs. This is not Vivado.

**Indicators.** LUT ratio DCR / other method and Q-NSGA-II / other method, next to the same ratio of the model cost; median over the systems, and number of systems on which the gain disappears. All systems are reported.

**Check.** Verilog outputs compared, sample by sample, with an integer Python model; error with respect to the ideal filter compared with 0.1.
