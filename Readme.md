# ARDO: Adaptive Role Division Optimizer

[![Paper](https://img.shields.io/badge/Paper-Swarm%20and%20Evolutionary%20Computation-blue)](https://www.sciencedirect.com/science/article/pii/S2210650226001586)
[![DOI](https://img.shields.io/badge/DOI-10.1016%2Fj.swevo.2026.102438-blue)](https://doi.org/10.1016/j.swevo.2026.102438)
[![Language](https://img.shields.io/badge/Language-MATLAB-orange)](https://www.mathworks.com/products/matlab.html)

Official MATLAB implementation of the **Adaptive Role Division Optimizer (ARDO)** introduced in:

> Pengfei Liu, Yue Deng, and Jianan Wang,  
> **“Adaptive role division optimizer: An efficient socio-inspired meta-heuristic algorithm with dynamic proportion adjustment,”**  
> *Swarm and Evolutionary Computation*, vol. 107, article 102438, 2026.  
> DOI: [10.1016/j.swevo.2026.102438](https://doi.org/10.1016/j.swevo.2026.102438)

## Overview

Meta-heuristic algorithms are effective tools for complex optimization problems, but they can suffer from premature convergence and inadequate global exploration in high-dimensional, non-convex search spaces.

ARDO is a population-based meta-heuristic inspired by **social division of labor**. It dynamically assigns individuals to three complementary roles:

- **Pioneers** perform global exploration.
- **Coordinators** perform local exploration.
- **Executors** perform local exploitation.

The algorithm uses a **population convergence factor** and a **social mobility mechanism** to adapt both the role distribution and the population structure during optimization. This enables ARDO to regulate the balance between exploration and exploitation according to the current search state and environmental feedback.

## Main Features

- Dynamic division of the population into three search roles.
- Adaptive adjustment of role proportions during optimization.
- Autonomous balance between global exploration and local exploitation.
- Social mobility between roles based on the evolving optimization state.
- Designed for continuous, high-dimensional, and non-convex optimization.
- Evaluated on the CEC 2017 and CEC 2022 benchmark suites.
- Validated on five practical optimization cases.
- MATLAB reference implementation associated with the published paper.

## Algorithmic Framework

At each optimization stage, ARDO organizes candidate solutions into three role groups:

| Role | Primary function | Search behavior |
|---|---|---|
| Pioneer | Global exploration | Searches broadly for promising regions |
| Coordinator | Local exploration | Refines and coordinates search around useful regions |
| Executor | Local exploitation | Intensifies the search around high-quality solutions |

The population convergence factor estimates the current state of the search. Based on this feedback, the social mobility mechanism reallocates individuals among roles, allowing the population structure to change over time rather than remaining fixed.

## Requirements

- MATLAB
- Sufficient memory for the selected population size, dimensionality, and evaluation budget
- Official CEC benchmark implementations when reproducing the CEC 2017 or CEC 2022 experiments

Any additional toolbox requirements, if applicable, are documented in the corresponding source files or experiment scripts.

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/windchantofjade/ARDO-optimizer.git
cd ARDO-optimizer
```

### 2. Run an included example

Execute the example or experiment script supplied with the release. The script defines:

- the objective function;
- lower and upper decision-variable bounds;
- problem dimensionality;
- population size;
- iteration or function-evaluation budget;
- repeated-run and result-recording settings.

```bash
run main.m
```

## Reproducing the Paper Experiments

The paper evaluates ARDO against ten prominent meta-heuristic algorithms using:

- **CEC 2017 benchmark functions**;
- **CEC 2022 benchmark functions**;
- **five practical optimization cases**.

To reproduce the experiments:

1. Obtain the benchmark functions from their official distributions.
2. Add the benchmark files to the MATLAB path.
3. Use the same dimensionality, population size, stopping criterion, number of independent runs, and boundary-handling settings reported in the paper.
4. Execute the corresponding experiment scripts in this repository.
5. Aggregate the results using the same statistical measures and tests described in the paper.

Benchmark suites may be governed by their own distribution terms and therefore may not be redistributed in this repository.

## Experimental Summary

The reported experiments show that ARDO achieves competitive or superior solution accuracy and robustness across the CEC 2017 and CEC 2022 test suites. The practical cases further demonstrate its applicability beyond synthetic benchmark functions.

For complete experimental settings, comparison algorithms, statistical analyses, convergence results, and practical-case definitions, refer to the published article.

## Repository Scope

This repository is intended to provide:

- the reference MATLAB implementation of ARDO;
- scripts or examples for running the optimizer;
- materials required to reproduce the reported experiments, where redistribution is permitted;
- interfaces for applying ARDO to user-defined bounded continuous optimization problems.

Generated result files may vary slightly across MATLAB releases, operating systems, and random seeds because ARDO is a stochastic optimizer.

## Citation

Please cite the following article when using ARDO in academic work:

```bibtex
@article{liu2026ardo,
  title   = {Adaptive role division optimizer: An efficient socio-inspired meta-heuristic algorithm with dynamic proportion adjustment},
  author  = {Liu, Pengfei and Deng, Yue and Wang, Jianan},
  journal = {Swarm and Evolutionary Computation},
  volume  = {107},
  pages   = {102438},
  year    = {2026},
  doi     = {10.1016/j.swevo.2026.102438},
  url     = {https://doi.org/10.1016/j.swevo.2026.102438}
}
```

## Paper

- **ScienceDirect:** [Article page](https://www.sciencedirect.com/science/article/pii/S2210650226001586)
- **DOI:** [https://doi.org/10.1016/j.swevo.2026.102438](https://doi.org/10.1016/j.swevo.2026.102438)

## Issues and Contributions

Questions, bug reports, and reproducibility issues can be submitted through the repository's [GitHub Issues](https://github.com/windchantofjade/ARDO-optimizer/issues).

When reporting an issue, please include:

- MATLAB release;
- operating system;
- script or function used;
- parameter settings;
- random seed;
- complete error message or unexpected result.

Contributions that improve documentation, numerical robustness, reproducibility, or usability are welcome through pull requests.

## License

The source-code license is specified in the repository's `LICENSE` file. The license of the published article and the licenses of any external benchmark suites or third-party implementations are separate from the source-code license of this repository.

## Acknowledgment

This repository accompanies the article published in *Swarm and Evolutionary Computation*. Please cite the paper and link to this repository when redistributing modified versions or reporting results obtained with ARDO.
