# Prescribed-Time Consensus Control over Directed State-Dependent Networks — Simulation Code

## Overview

This repository contains the MATLAB source code for the numerical examples in the manuscript **"Prescribed-Time Consensus Control over Directed State-Dependent Networks"**. The code reproduces the simulation figures (Figs. 2–13) of the paper, covering the connectivity-preserving prescribed-time consensus protocols for:

- **first-order** multi-agent systems (MASs),
- **second-order** MASs,
- **heterogeneous** MASs with mixed first- and second-order agents,

over directed state-dependent communication networks.

## Repository Structure

```
.
├── example1/                # First-order MASs (Theorem 1, protocol (8))
│   ├── fig2x1.m              # Fig. 2 (left):  first-coordinate trajectories x_{i1}
│   ├── fig2x2.m              # Fig. 2 (right): second-coordinate trajectories x_{i2}
│   ├── fig3.m                # Fig. 3: edge error norms ||y_i|| with range bounds
│   ├── fig4.m                # Fig. 4: prescribed-time vs. asymptotic vs. fixed-time
│   ├── firstconsensus.m      # Prescribed-time first-order protocol (function)
│   └── fixedconsensus.m      # Fixed-time comparison protocol (function)
├── example2/                # Second-order MASs (Theorem 2, protocol (26))
│   ├── fig5x1.m              # Fig. 5 (left):  first-coordinate trajectories x_{i1}
│   ├── fig5x2.m              # Fig. 5 (right): second-coordinate trajectories x_{i2}
│   ├── fig6.m                # Fig. 6: edge error norms ||y_i||
│   ├── fig7.m                # Fig. 7: prescribed-time vs. asymptotic schemes
│   └── secondconsensus.m     # Prescribed-time second-order protocol (function)
└── example3/                # Heterogeneous MASs (Theorem 3; agents 1–4 second-order, 5–8 first-order)
    ├── fig8x1.m              # Fig. 8 (left):  first-coordinate trajectories x_{i1}
    ├── fig8x2.m              # Fig. 8 (right): second-coordinate trajectories x_{i2}
    ├── fig9.m                # Fig. 9: edge error norms ||y_i||
    ├── fig10.m               # Fig. 10: prescribed-time vs. asymptotic schemes
    ├── fig11.m               # Fig. 11: convergence under different prescribed times T
    ├── fig12.m               # Fig. 12: max control input under different step sizes h
    ├── fig13.m               # Fig. 13: control input norms ||u_i||
    └── heterconsensus.m      # Prescribed-time heterogeneous protocol (function)
```

## Requirements

- **MATLAB R2018b or later** (the scripts use the `xline` function introduced in R2018b).
- No additional toolboxes or third-party libraries are required. All computations use built-in MATLAB functions.

## How to Run

1. Open MATLAB and set the current folder to the example you wish to reproduce, e.g. `example1`.
2. Open any plotting script named `fig*.m` and click **Run**, or enter its name (without the `.m` extension) in the Command Window.
3. A figure window opens showing the corresponding figure from the paper.

**Important:** each plotting script calls the function file(s) located in the **same folder** (`firstconsensus.m`, `fixedconsensus.m`, `secondconsensus.m`, or `heterconsensus.m`). Keep all files of an example together in their original folder and do not move the function files, or the scripts will not run.

## File-to-Figure Mapping

| Script | Paper figure | Content |
|---|---|---|
| `example1/fig2x1.m`, `fig2x2.m` | Fig. 2 | State trajectories of the 8 first-order agents |
| `example1/fig3.m` | Fig. 3 | Edge error norms \( \|y_i\| \) and communication range bounds |
| `example1/fig4.m` | Fig. 4 | Comparison of prescribed-time, asymptotic and fixed-time schemes |
| `example2/fig5x1.m`, `fig5x2.m` | Fig. 5 | Position trajectories of the 8 second-order agents |
| `example2/fig6.m` | Fig. 6 | Edge error norms \( \|y_i\| \) |
| `example2/fig7.m` | Fig. 7 | Prescribed-time vs. asymptotic schemes |
| `example3/fig8x1.m`, `fig8x2.m` | Fig. 8 | Position trajectories of the 8 heterogeneous agents |
| `example3/fig9.m` | Fig. 9 | Edge error norms \( \|y_i\| \) |
| `example3/fig10.m` | Fig. 10 | Prescribed-time vs. asymptotic schemes |
| `example3/fig11.m` | Fig. 11 | Convergence under prescribed times \(T = 1/4, 1/2, 1, 2\) |
| `example3/fig12.m` | Fig. 12 | Maximum control input under step sizes \(h = 10^{-3}, 10^{-4}, 10^{-5}\) |
| `example3/fig13.m` | Fig. 13 | Control input norms \( \|u_i\| \) of all agents |

## Parameter Description

The closed-loop dynamics are integrated by the **explicit (forward) Euler method**. Parameters are declared at the top of every `fig*.m` script and can be edited directly:

- `h` — integration step size (default \(10^{-3}\); \(2\times10^{-4}\) in `fig11.m`; \(10^{-3}, 10^{-4}, 10^{-5}\) in `fig12.m`).
- `T` — total simulation time.
- `Tset` — the user-assigned prescribed convergence time.
- `init1`, `init2` — initial positions of the 8 agents in the two planar coordinates.
- `init3`, `init4` — initial velocities (used in the second-order and heterogeneous examples).
- `del` — heterogeneous communication ranges \(D_i\).
- `c1`, `c2`/`k1`, `c3`/`h1` — control gains corresponding to the constants \(c\), \(k\), \(h\) in the protocols of the paper.

## Notes

- The simulations are deterministic: no random number generation is involved, so results are fully reproducible from the given initial conditions and parameters.
- Axis labels and legends are rendered with the LaTeX interpreter; no external data files are needed.
