# Second series: protocol written before the computations (2026-12-24)

English translation of `PROTOCOLE.md`.

**Question.** Are there other systems on which NSGA-II beats PSO and DCR beats Q-NSGA-II?

**Systems (`bancs.py`).** Complete plan, with no manual choice: 4 families (Butterworth, Chebyshev I 0.5 dB, Chebyshev II 40 dB, elliptic 0.5/40 dB) x 4 types (low-pass and high-pass with cut-off 0.4; band-pass and band-stop 0.3-0.6) x system order 6 or 8 x model reduced by 1 or 2 orders = 64 systems. All are reported. Only trial made before this protocol: one timing run on C1, C25 and C49, whose results were not looked at.

**Settings.** Those of the first series, unchanged: 40 dB noise, coefficients in [-2, 2], E = 0.1, 20,000 evaluations. NSGA-II: the standard version only (the better of the two); the 2023 version is left out to save computing time.

**Conditions, on the medians.**
- A, "NSGA-II beats PSO": same criterion as in the first series. In at least half of the runs, the front contains a filter with MSE <= 1.05 x the median MSE of PSO and cost <= the median cost of PSO.
- B, "DCR beats Q-NSGA-II": higher mean hypervolume for DCR AND median cost of DCR lower by at least 5 % at MSE <= 1.05 J*.
- B+, "by a wide margin": the same with at least 10 %.
- The number of systems on which Q-NSGA-II wins by 5 % or more, and the costs at 2 J*, are also reported.

**Steps.**
1. Selection: 64 systems, 10 runs (seeds 0 to 9).
2. Confirmation: the systems that satisfy A and B are run again with 30 new seeds (100 to 129). Only the confirmation figures count for them, and those that fail are reported.

## Correction, written after step 1 and before any new run

**Defect found.** The bound [-2, 2] on the coefficients was not applied in the same way everywhere: PSO, NSGA-II and DCR respect it, but least squares (hence LS + rounding and the starting points of Q-NSGA-II) can leave it. On several low-pass filters the optimum is outside this bound and DCR could not reach it. The first series (B1 to B15) is not affected: no returned filter exceeds 2 there.

**Rule.** Every system on which at least one method returned a coefficient of absolute value > 2 is run again for the five methods, with the same bound [-R, R] everywhere. R is the smallest power of 2 that contains all coefficients returned in step 1. The initial populations of PSO and NSGA-II are still drawn in [-2, 2] (otherwise almost no draw is stable). Same seeds, nothing else changes. The step 1 results of these systems are replaced and kept in the folder.

## Addition after step 2

C18, C23 and C51 confirm B (DCR beats Q-NSGA-II) but not A (NSGA-II beats PSO). The four other systems on which A was true in step 1 (C61 to C64) were therefore also run again with seeds 100 to 129. This addition was not planned at the start.
