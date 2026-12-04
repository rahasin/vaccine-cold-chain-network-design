# Vaccine Cold Chain Network Design and Optimization

A mathematical optimization and computational analysis project focused on the design of a multi-echelon vaccine cold chain distribution network.

This project implements and investigates the **Phase 3** network optimization component of the research paper *A Multi-Echelon Dynamic Cold Chain for Managing Vaccine Distribution*. The implementation combines GAMS-based optimization with Python-based stochastic input generation and computational experiments.

## Project Overview

Efficient vaccine distribution requires coordinated decisions across production plants, cold storage facilities, and healthcare centres. The network design problem involves determining facility locations, selecting storage capacities, and establishing allocation and distribution relationships while considering relevant operational and transportation costs.

The implemented model focuses on three levels of the distribution network:

1. **Vaccine Production Plants** – Sources supplying vaccines to cold storage facilities.
2. **Cold Storage Facilities** – Intermediate facilities with capacity and location decisions.
3. **Healthcare Community Centres** – Demand points served by the selected storage facilities.

The project investigates the optimization of these network decisions and evaluates how changes in selected model parameters affect the resulting network design and objective value.

## Methodology and Implementation

The computational implementation combines mathematical optimization and stochastic simulation.

- **GAMS:** Formulation and solution of the vaccine cold chain network optimization model.
- **Python:** Generation of stochastic input samples, execution of GAMS models, and extraction and processing of optimization results.
- **Sensitivity Analysis:** Computational experiments examining the effects of changes in production plant parameters, storage capacity, and healthcare centre demand.

The sensitivity analysis is organized into three experiment categories:

| Category | Main focus |
|---|---|
| Plant | Production plant-related ordering and transportation cost parameters |
| Capacity and Storage | Storage facility capacity and related parameters |
| Healthcare Centres | Healthcare centre demand and demand variability |

Each category includes up to three scenarios, with the corresponding implementation files, input data, available optimization outputs, and visualizations.

## Repository Structure

```text
vaccine-cold-chain-network-design/
│
├── reference-paper/
│   └── README.md
│
├── implementation/
│   ├── README.md
│   ├── gams/
│   └── python/
│
├── sensitivity-analysis/
│   ├── README.md
│   ├── plant/
│   │   ├── scenario-1/
│   │   ├── scenario-2/
│   │   └── scenario-3/
│   ├── capacity-and-storage/
│   │   ├── scenario-1/
│   │   ├── scenario-2/
│   │   └── scenario-3/
│   └── healthcare-center/
│       ├── scenario-1/
│       ├── scenario-2/
│       └── scenario-3/
│
└── report/
    ├── README.md
    └── vaccine_cold_chain_technical_report.pdf
```

## Technical Project Report

An English technical report documenting the project is available here:

**[Read the Technical Project Report](report/vaccine_cold_chain_technical_report.pdf)**

The report covers:

- Problem description and network structure
- Mathematical formulation and optimization decisions
- GAMS and Python computational workflow
- Sensitivity analysis experiments
- Results, discussion, and limitations

## Reference Paper

Manupati, V. K., Schoenherr, T., Subramanian, N., Ramkumar, M., Soni, B., & Panigrahi, S. (2021).

*A Multi-Echelon Dynamic Cold Chain for Managing Vaccine Distribution.*

Transportation Research Part E: Logistics and Transportation Review, 156, 102542.

[https://doi.org/10.1016/j.tre.2021.102542](https://doi.org/10.1016/j.tre.2021.102542)

## Project Scope

This repository documents the implementation and computational experiments associated with **Phase 3 of the reference paper**.

The earlier phases of the paper, concerning prioritization and vaccination-impact assessment, are not part of the implementation documented in this project.
