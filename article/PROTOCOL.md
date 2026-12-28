# Protocol, written before running the methods on the new systems

English translation of `PROTOCOLE.md`.

- **Systems**: the 15 systems of `bancs.py` (B1 to B11 published, B12 to B15 classical filters of order 6 and 8). None will be removed: all results are reported.
- **Common rule**: measurement noise with an SNR of 40 dB on the output (so the expected MSE has a non-zero floor, even if the order is exact), coefficients in [-2, 2], allowed rounding error 0.1, 30 runs, 20,000 evaluations per run and per method.
- **Conventional NSGA-II**: the version of the project folder, and a standard version (tournament, SBX eta=5, polynomial mutation eta=100, 1/D) chosen among 8 settings on the 4 earlier examples only (mean HV 0.223 against 0.202).
- **Criterion "NSGA-II competitive with PSO"**: in at least half of the runs, the front of one of the two versions of NSGA-II contains a filter with MSE <= 1.05 x the median MSE of PSO and cost <= the median cost of PSO.
- **Order**: pass 1 (PSO + BWO, NSGA-II), then the criterion is applied, then pass 2 (Q-NSGA-II, DCR, least squares + rounding). Q-NSGA-II and DCR are not modified.
