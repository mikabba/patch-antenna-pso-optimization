# Patch Antenna Miniaturization via Particle Swarm Optimization

![MATLAB](https://img.shields.io/badge/MATLAB-R2022a%2B-orange)
![CST Studio Suite](https://img.shields.io/badge/CST%20Studio%20Suite-EM%20Simulation-blue)
![Optimization](https://img.shields.io/badge/Optimization-Particle%20Swarm%20Optimization-purple)
![Solver](https://img.shields.io/badge/Solver-FDTD-lightgrey)
![RF](https://img.shields.io/badge/Domain-RF%20Antenna%20Design-green)
![5G](https://img.shields.io/badge/Band-sub--6%20GHz%205G-red)
![Status](https://img.shields.io/badge/Status-Portfolio%20Project-lightgrey)

MATLAB/CST Studio Suite project for the **miniaturization of a microstrip patch antenna** using **Particle Swarm Optimization (PSO)**.

The project implements an automated optimization workflow in which MATLAB generates candidate patch geometries, verifies geometrical feasibility constraints, drives CST Studio Suite through API calls, runs full-wave electromagnetic simulations and evaluates the resulting antenna impedance and radiation behavior.

The design target is a compact patch antenna for the sub-6 GHz 5G region. The optimized antenna resonates at **3.16 GHz**, with **S11 = -39.649 dB** and a real input impedance of **49.94 Ohm** at resonance.

<p align="center">
  <img src="assets/antenna_geometry.png" alt="Microstrip patch antenna geometry" width="760">
</p>

<p align="center">
  <em>Figure 1. Reference microstrip patch antenna geometry, substrate stack and feed configuration.</em>
</p>

---

## 1. Problem statement

Compact and flexible antennas are relevant for wearable systems, low-profile devices and rapid-prototyping RF applications. A standard patch antenna can be made more compact by modifying the metallic footprint of the radiating element, but arbitrary shape removal can degrade impedance matching, radiation behavior or electrical connectivity.

The optimization problem is therefore to determine a feasible metallic patch layout that:

- preserves the connection with the microstrip feed line;
- avoids disconnected metallic islands;
- keeps enough radiating metal area;
- produces an antenna matched close to a 50 Ohm port impedance;
- maintains meaningful radiation properties in the target operating region.

The project compares the PSO-based optimized design with a Genetic Algorithm solution reported in literature.

---

## 2. Antenna model

The antenna is modeled as a three-layer microstrip structure:

| Layer | Description |
|---|---|
| Radiating patch | Metallic layer, 35 µm thickness |
| Substrate | PEN dielectric substrate |
| Ground plane | Metallic ground plane used to reduce back radiation |

Reference antenna parameters:

| Parameter | Value |
|---|---:|
| Patch width `W` | 16.88 mm |
| Patch length `L` | 13.77 mm |
| Feed inset `Fi` | 5.26 mm |
| Feed width `Wf` | 3.19 mm |
| Ground width `Wg` | 32 mm |
| Ground length `Lg` | 32 mm |
| Substrate material | PEN, Polyethylene Naphthalate |
| Substrate thickness | 125 µm |
| Relative permittivity | 2.9 |
| Loss tangent | 0.005 |

The antenna is simulated in CST Studio Suite using a discrete 50 Ohm edge port and the FDTD solver.

---

## 3. Geometry encoding

The radiating patch is discretized into **32 rectangular cells**, obtained by dividing the patch width into 8 sections and the patch height into 4 sections.

Each cell is interpreted as:

- `1`: metallic cell kept in the radiating patch;
- `0`: removed cell.

Instead of applying Binary PSO directly to 32 binary variables, the project uses a continuous encoding. Each particle defines 32 points in a 2D domain. The position of those points is then mapped to the patch grid: if at least one point falls inside a cell, the corresponding binary cell is activated.

<p align="center">
  <img src="assets/patch_grid_encoding.png" alt="Patch grid encoding" width="520">
</p>

<p align="center">
  <em>Figure 2. Mapping from continuous PSO point coordinates to a binary metallic-pixel representation.</em>
</p>

---

## 4. Connectivity formulation

The patch-grid feasibility problem is treated as an undirected graph:

- each grid cell is a graph node;
- edges represent neighboring cells;
- feed-adjacent cells are the starting nodes for connectivity validation;
- a Depth-First Search check is used to reject disconnected metallic islands.

<p align="center">
  <img src="assets/graph_connectivity_model.png" alt="Patch grid graph connectivity model" width="720">
</p>

<p align="center">
  <em>Figure 3. Graph representation used to check whether active metallic cells are mutually connected.</em>
</p>

---

## 5. Optimization constraints

A candidate patch geometry is accepted only if it satisfies all feasibility constraints.

| Constraint | Engineering role |
|---|---|
| At least one active pixel close to the feed line | Ensures electrical connection with the microstrip feed |
| At least one active pixel on the left side of the feed-adjacent region | Avoids excessive asymmetry and isolated left-side removal |
| At least one active pixel on the right side of the feed-adjacent region | Avoids excessive asymmetry and isolated right-side removal |
| At least 60% metallic cells | Preserves enough radiating area |
| All active cells connected | Prevents disconnected parasitic islands |
| Resonance inside the tolerated frequency interval | Avoids accepting geometries outside the target operating region |

Invalid geometries are assigned a penalty value and are not passed to CST. This avoids running expensive electromagnetic simulations for physically invalid candidate layouts.

<p align="center">
  <img src="assets/objective_constraints.png" alt="Objective function and constraints" width="760">
</p>

<p align="center">
  <em>Figure 4. Objective function, penalty logic and feasibility constraints used before CST simulation.</em>
</p>

---

## 6. Objective function

The objective function minimizes the mismatch between the real part of the simulated antenna impedance and the 50 Ohm target impedance.

```math
Z_\mathrm{target} = 50 \ \Omega
```

A frequency tolerance is imposed around the target frequency. If the simulated resonance is outside the allowed interval, the candidate is penalized.

The penalty logic is:

| Case | Action |
|---|---|
| Geometry violates constraints | Assign objective value `1000`; do not simulate in CST |
| Geometry is valid | Build CST model, run simulation, extract impedance and resonance |
| Resonance outside tolerated range | Assign objective value `1000` |
| Resonance inside tolerated range | Evaluate impedance-matching objective |

---

## 7. PSO configuration

The implemented Particle Swarm Optimization setup is:

| Parameter | Value |
|---|---:|
| Iterations | 20 |
| Particles | 50 |
| Particle dimension | 64 |
| Inertia coefficient `w` | 0.01 |
| Cognitive coefficient `c1` | 2 |
| Social coefficient `c2` | 1.8 |

Each particle has 64 continuous variables:

- first 32 values: point ordinates;
- last 32 values: point abscissas.

At every iteration, particles update their positions according to their local best solution and the global best solution found by the swarm.

---

## 8. MATLAB-CST simulation workflow

The optimization loop is executed through MATLAB, while electromagnetic validation is delegated to CST Studio Suite.

<p align="center">
  <img src="assets/matlab_cst_workflow.png" alt="MATLAB CST simulation workflow" width="760">
</p>

<p align="center">
  <em>Figure 5. MATLAB-CST workflow used to generate geometries, run simulations and extract antenna metrics.</em>
</p>

The workflow is:

1. MATLAB initializes the PSO population.
2. A particle is converted into a binary patch geometry.
3. Geometrical constraints and graph connectivity are checked.
4. Valid candidates are passed to CST.
5. CST builds the antenna model, including patch, PEN substrate, ground plane and port.
6. The FDTD solver is executed.
7. MATLAB extracts resonance, impedance, S-parameters and far-field data.
8. The objective function is evaluated and the PSO state is updated.

CST simulation setup:

| Parameter | Value |
|---|---:|
| Solver | Finite Difference Time Domain, FDTD |
| Mesh cells | 443,398 |
| Port type | Discrete edge port |
| Port impedance | 50 Ohm |

---

## 9. Results

The optimized antenna satisfies the feasibility constraints and achieves a resonance close to the 50 Ohm matching target.

<p align="center">
  <img src="results/pso_convergence_and_optimized_patch.png" alt="PSO convergence and optimized patch layout" width="760">
</p>

<p align="center">
  <em>Figure 6. PSO fitness evolution and final optimized patch layout.</em>
</p>

### Main optimized-antenna metrics

| Metric | Value |
|---|---:|
| Resonance frequency | 3.16 GHz |
| Real impedance at resonance | 49.94 Ohm |
| Objective function value | 0.05 |
| S11 at resonance | -39.649 dB |
| Bandwidth at -5 dB | 200 MHz |
| Gain at resonance | -18.52 dBi |
| Directivity at resonance | 0.9728 dBi |
| Main-lobe direction at resonance | 9° |
| Main-lobe angular coverage at resonance | 98.5° |

The PSO converges rapidly: after the initial penalized candidates, the objective decreases sharply and reaches the final minimum after approximately 14 iterations.

---

## 10. S-parameter analysis

<p align="center">
  <img src="results/s11_response.png" alt="S11 parameter response" width="700">
</p>

<p align="center">
  <em>Figure 7. Simulated S11 parameter showing the impedance-matched resonance around 3.16 GHz.</em>
</p>

The optimized geometry reaches a deep S11 minimum at **3.16 GHz**. At the nominal 4 GHz operating frequency the antenna is not impedance-matched, because the scattering parameter remains close to 0 dB.

---

## 11. Far-field analysis

### Resonance frequency: 3.16 GHz

<p align="center">
  <img src="results/farfield_316ghz.png" alt="Far-field radiation pattern at 3.16 GHz" width="760">
</p>

<p align="center">
  <em>Figure 8. Simulated 3D and polar far-field response at the matched resonance frequency.</em>
</p>

At 3.16 GHz, the antenna is impedance-matched but exhibits a negative gain value. The main lobe is directed around 9° with an angular coverage of approximately 98.5°.

### Secondary simulation: 4 GHz

<p align="center">
  <img src="results/farfield_4ghz.png" alt="Far-field radiation pattern at 4 GHz" width="760">
</p>

<p align="center">
  <em>Figure 9. Simulated far-field response at 4 GHz, reported separately because this frequency is not impedance-matched.</em>
</p>

The 4 GHz case is included as a secondary result. Although the far-field simulation reports high gain/directivity values, the antenna is not matched at this frequency according to the S11 response. Therefore, the matching-based operating point of the optimized antenna is the 3.16 GHz resonance.

---

## 12. Comparison with Genetic Algorithm reference

The PSO design was compared with a Genetic Algorithm based antenna reported in literature.

| Metric | PSO result | Genetic Algorithm reference |
|---|---:|---:|
| Resonance frequency | 3.16 GHz | 3.89 GHz |
| S11 at resonance | -39.649 dB | -24.47 dB |
| Bandwidth | 200 MHz | 14 MHz |
| Gain at resonance | -18.52 dBi | -0.647 dBi |

The PSO solution achieves:

- lower resonance frequency;
- deeper S11 minimum;
- wider bandwidth;
- wider angular coverage;
- lower gain at resonance.

The comparison highlights the trade-off between impedance matching, miniaturization and radiation performance.

---

## 13. Repository structure

```text
patch-antenna-pso-optimization/
├── assets/
│   ├── antenna_geometry.png
│   ├── patch_grid_encoding.png
│   ├── graph_connectivity_model.png
│   ├── objective_constraints.png
│   ├── matlab_cst_workflow.png
│   └── pso_update_rules.png
│
├── results/
│   ├── pso_convergence_and_optimized_patch.png
│   ├── pso_convergence.png
│   ├── optimized_patch_layout.png
│   ├── s11_response.png
│   ├── farfield_316ghz.png
│   ├── farfield_316ghz_3d.png
│   ├── farfield_316ghz_polar_phi90.png
│   ├── farfield_4ghz.png
│   ├── pso_vs_genetic_algorithm.png
│   ├── metrics_summary.csv
│   ├── optimization_comparison.csv
│   └── results_summary.md
│
├── cst/
│   ├── Antenna_ottimale.cst
│   └── prova.cst
│
├── docs/
│   └── Presentazione.pptx
│
├── src/
│   ├── matlab/
│   └── cst-api/
│       ├── Home/
│       ├── Materials/
│       ├── Modeling/
│       ├── PostProcessing/
│       ├── Simulation/
│       └── export-templates/
│
├── README.md
└── .gitignore
```

---

## 14. Main MATLAB files

| File | Role |
|---|---|
| `src/matlab/main.m` | Main entry point for the optimization experiment |
| `src/matlab/optimization_algorithm.m` | PSO implementation |
| `src/matlab/objective_function.m` | Objective function, penalty logic and CST-based evaluation |
| `src/matlab/createPatch.m` | Conversion from particle coordinates to binary patch geometry |
| `src/matlab/DFS_graph.m` | Connectivity validation of active metallic cells |
| `src/matlab/incidenceMatrix.m` | Grid adjacency and graph representation |
| `src/matlab/model_cst.m` | CST geometry and model generation |
| `src/matlab/startSimulation.m` | CST solver execution |
| `src/matlab/get_result.m` | CST result extraction and post-processing |

---

## 15. Requirements

The full optimization loop requires:

- MATLAB;
- CST Studio Suite;
- MATLAB-CST API interface;
- Windows environment with CST automation enabled.

The MATLAB code can be inspected without CST, but the full electromagnetic optimization loop requires CST because each feasible antenna geometry is simulated through CST Studio Suite.

---

## 16. How to run

Open MATLAB and run the main script:

```matlab
cd src/matlab
run main.m
```

The expected workflow is:

1. initialize the PSO parameters;
2. generate candidate patch geometries;
3. reject infeasible geometries through constraint checks;
4. pass feasible candidates to CST;
5. run CST electromagnetic simulations;
6. extract impedance and radiation metrics;
7. save final plots and result summaries.

---

## 17. Results files

The `results/` directory contains lightweight exported artifacts that document the optimized design without requiring CST to be opened.

| File | Description |
|---|---|
| `pso_convergence_and_optimized_patch.png` | Combined view of PSO convergence and final patch geometry |
| `pso_convergence.png` | Fitness evolution across PSO iterations |
| `optimized_patch_layout.png` | Final binary metallic footprint selected by PSO |
| `s11_response.png` | Simulated S11 response over frequency |
| `farfield_316ghz.png` | Far-field response at the matched resonance frequency |
| `farfield_4ghz.png` | Far-field response at 4 GHz |
| `pso_vs_genetic_algorithm.png` | Visual comparison table against the GA reference |
| `metrics_summary.csv` | Main numerical metrics of the optimized antenna |
| `optimization_comparison.csv` | PSO-vs-GA comparison metrics |
| `results_summary.md` | Markdown summary of all exported results |

---

## 18. Notes on version control

Generated CST cache folders, solver databases and heavy temporary simulation files should not be committed to the repository.

Recommended exclusions:

```text
*.log
*.tmp
*.bak
*.cst.results/
Result/
Cache/
Temp/
*.m3d
*.mod
*.~*
```

The repository should keep source code, lightweight CST project files, documentation assets and exported result figures.

---

## 19. Future work

Possible extensions include:

- adding metamaterial layers to improve gain and radiation behavior;
- testing alternative PSO parameters and swarm-size configurations;
- including multi-objective optimization over impedance, bandwidth and gain;
- optimizing directly around a stricter 4 GHz matching target;
- comparing PSO against GA, Binary PSO and other evolutionary algorithms on the same CST setup;
- exporting all CST post-processing data automatically to reproducible CSV files.

---

## 20. Reference

I. Marasco, G. Niro, V. M. Mastronardi, F. Rizzi, A. D'Orazio, M. De Vittorio and M. Grande, "A compact evolved antenna for 5G communication".

---

## Author

Michele Abbaticchio  
MSc Automation Engineering  
Politecnico di Bari
