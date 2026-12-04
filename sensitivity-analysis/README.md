# Sensitivity Analysis

This directory contains the sensitivity analysis experiments conducted for the Phase 3 vaccine cold chain network optimization model.

## Objective

The sensitivity analyses investigate how changes in selected model parameters affect the optimization results, total network cost, and distribution network decisions.

## Analysis Categories

The experiments are organized into three categories:

### 1. Plant

Investigates the effects of production plant-related parameters, including ordering and transportation costs, on the optimization results and plant-to-storage allocation decisions.

### 2. Capacity and Storage

Examines how changes in storage facility capacity and related parameters influence facility selection, capacity decisions, and the total objective value.

### 3. Healthcare Centres

Analyzes the effects of changes in healthcare centre demand and demand variability on the optimization results and allocation decisions.

## Directory Structure

- `plant/` – Sensitivity analysis experiments related to production plant parameters.
- `capacity-and-storage/` – Experiments related to storage capacity and facility parameters.
- `healthcare-center/` – Experiments related to healthcare centre demand and variability.

Each category contains up to three scenarios. The scenario folders include the available GAMS and Python implementation files, input data, optimization outputs, and result visualizations.

## Computational Approach

The experiments combine Python-based stochastic input generation with GAMS optimization. The resulting objective values and decision variables are collected to examine the impact of parameter changes on the vaccine distribution network.
