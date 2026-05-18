# Patch Antenna Miniaturization via Particle Swarm Optimization

MATLAB/CST Studio Suite project for the miniaturization of a microstrip patch antenna using Particle Swarm Optimization (PSO).

The project implements an optimization workflow in which MATLAB generates candidate antenna geometries, validates geometrical constraints, interfaces with CST Studio Suite, runs electromagnetic simulations and evaluates the antenna response. The goal is to obtain a compact patch antenna with good impedance matching around the sub-6 GHz 5G frequency range.

---

## Project overview

Compact and flexible antennas are relevant for wearable systems and low-profile wireless devices. In this project, the radiating patch is optimized by modifying its metallic footprint while preserving physical and electromagnetic feasibility constraints.

The optimization process is based on:

- a discretized patch geometry;
- a PSO-based search strategy;
- MATLAB scripts for geometry generation and constraint checking;
- CST Studio Suite simulations driven through MATLAB-CST API calls;
- evaluation of impedance matching and radiation performance.

The reference operating region is around 4 GHz, with the optimized antenna showing resonance at approximately 3.16 GHz.

---

## Antenna model

The antenna is modeled as a microstrip patch structure composed of:

- metallic radiating patch;
- PEN dielectric substrate;
- ground plane;
- microstrip feed line.

Reference antenna parameters:

| Parameter | Value |
|---|---:|
| Patch width `W` | 16.88 mm |
| Patch length `L` | 13.77 mm |
| Feed inset `Fi` | 5.26 mm |
| Feed width `Wf` | 3.19 mm |
| Ground width `Wg` | 32 mm |
| Ground length `Lg` | 32 mm |
| Substrate material | PEN |
| Substrate thickness | 125 µm |
| Dielectric constant | 2.9 |
| Loss tangent | 0.005 |

---

## Optimization problem

The radiating patch is divided into a grid of 32 rectangular cells. Each cell can be interpreted as either metallic or empty, producing a compact binary representation of the antenna footprint.

Instead of directly applying Binary PSO on the 32 binary variables, the project uses a continuous PSO representation based on points in a 2D domain. These points are mapped to active grid cells, generating a binary patch layout.

The optimization includes the following feasibility constraints:

- at least one active metallic pixel must be close to the feed line;
- at least one active pixel must be present on both sides of the feed-adjacent region;
- at least 60% of the patch cells must remain metallic;
- all active metallic cells must be connected;
- disconnected metallic islands are rejected using a Depth-First Search connectivity check.

If a candidate geometry violates the constraints, it is penalized and is not passed to CST for simulation.

---

## Objective function

The objective function is designed to obtain an antenna matched to a 50 Ohm port impedance. Candidate geometries are simulated in CST only if they satisfy the geometrical constraints.

The optimization minimizes the mismatch between the simulated antenna impedance and the target value:

```math
Z_\mathrm{target} = 50 \ \Omega
```

Invalid geometries receive a penalty value, avoiding unnecessary CST simulations.

---

## PSO configuration

The implemented PSO uses the following setup:

| Parameter | Value |
|---|---:|
| Number of iterations | 20 |
| Number of particles | 50 |
| Particle dimension | 64 |
| Inertia coefficient | 0.01 |
| Cognitive coefficient `c1` | 2 |
| Social coefficient `c2` | 1.8 |

Each particle contains 64 continuous values:

- first 32 values: point ordinates;
- last 32 values: point abscissas.

The point coordinates are converted into a binary patch layout before CST simulation.

---

## MATLAB-CST workflow

The optimization workflow is organized as follows:

1. MATLAB initializes the CST project.
2. A PSO particle is converted into a candidate patch geometry.
3. Constraint checks are applied.
4. Feasible geometries are passed to CST through MATLAB-CST API functions.
5. CST builds the model, defines materials, boundaries, ports and solver settings.
6. CST runs the electromagnetic simulation.
7. MATLAB extracts simulation results and evaluates the objective function.

---

## Results

The optimized antenna achieved:

| Metric | Value |
|---|---:|
| Resonance frequency | 3.16 GHz |
| Real impedance at resonance | 49.94 Ohm |
| Objective function value | 0.05 |
| S11 at resonance | -39.649 dB |
| Bandwidth at -5 dB | 200 MHz |
| Gain at resonance | -18.52 dBi |
| Main lobe angular coverage at resonance | 98.5° |

The PSO optimization converged quickly, reaching a low objective value within the first iterations and achieving its best value after approximately 14 iterations.

---

## Comparison with literature

The optimized PSO antenna was compared with a Genetic Algorithm based solution reported in literature.

| Metric | PSO result | Genetic Algorithm reference |
|---|---:|---:|
| Resonance frequency | 3.16 GHz | 3.89 GHz |
| S11 at resonance | -39.649 dB | -24.47 dB |
| Bandwidth | 200 MHz | 14 MHz |
| Gain at resonance | -18.52 dBi | -0.647 dBi |

The PSO solution achieved a lower resonance frequency, deeper S11 and wider bandwidth, at the expense of lower gain at resonance.

---

## Repository structure

```text
patch-antenna-pso-optimization/
├── cst/
│   ├── Antenna_ottimale.cst
│   └── prova.cst
├── src/
│   ├── matlab/
│   └── cst-api/
│       ├── Home/
│       ├── Materials/
│       ├── Modeling/
│       ├── PostProcessing/
│       ├── Simulation/
│       └── export-templates/
├── results/
├── assets/
├── README.md
└── .gitignore
```

---

## Main MATLAB files

| File | Role |
|---|---|
| `src/matlab/main.m` | Main entry point |
| `src/matlab/optimization_algorithm.m` | PSO implementation |
| `src/matlab/objective_function.m` | Objective function and CST evaluation |
| `src/matlab/createPatch.m` | Patch geometry generation |
| `src/matlab/DFS_graph.m` | Connectivity check |
| `src/matlab/incidenceMatrix.m` | Grid adjacency representation |
| `src/matlab/model_cst.m` | CST model generation |
| `src/matlab/startSimulation.m` | CST simulation execution |
| `src/matlab/get_result.m` | Result extraction |

---

## Requirements

- MATLAB
- CST Studio Suite
- MATLAB-CST API interface
- Windows environment with CST automation enabled

The project depends on CST Studio Suite for full electromagnetic simulation. Without CST, the MATLAB code can still be inspected, but the complete optimization loop cannot be reproduced.

---

## Notes

Large generated CST folders such as simulation caches, temporary files, model caches and result databases are intentionally excluded from this repository. The repository keeps the MATLAB source code and lightweight CST project files needed to document and reproduce the workflow.

---

## Author

Michele Abbaticchio  
MSc Automation Engineering  
Politecnico di Bari
