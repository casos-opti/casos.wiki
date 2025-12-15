<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://github.com/iFR-ACSO/.github/blob/main/assets/logo-casos-inverted.png">
  <source media="(prefers-color-scheme: light)" srcset="https://github.com/iFR-ACSO/.github/blob/main/assets/logo-casos-trans.png">
  <img alt="CaΣoS: A nonlinear sum-of-squares optimization suite">
</picture>

----

Welcome to the **CaΣoS wiki**! Here you'll find information about [[polynomials]], [[sum‐of‐squares optimization]], [[sum‐of‐squares|sum‐of‐squares polynomials]] and related [[cones]], and general usage of the software.

## About CaΣoS

CaΣoS aims to bring nonlinear optimization into sum-of-squares programming as well as facilitate the integration of pre-computed polynomials into optimal control solutions. CaΣoS is developed by researchers at the Institute of Flight Mechanics and Controls of the University of Stuttgart and distributed open-source under the GPL-3.0 license.

[![Paper](https://img.shields.io/badge/Paper-ACC63710.2025.11107794-00629B?logo=ieee&style=plastic)](https://doi.org/10.23919/ACC63710.2025.11107794)
[![License](https://img.shields.io/badge/License-GPLv3-A42E2B?logo=gnu&style=plastic)](https://github.com/iFR-ACSO/casos?tab=GPL-3.0-1-ov-file#GPL-3.0-1-ov-file)

## Getting Started

The following requirements need to be met in order to use all functionalities of CaΣoS:
1. Download [CasADi v3.6.x](https://web.casadi.org/get/#body-36) and add it to your Matlab path.
2. Download and install at least one [[solver|home#conic-solvers]] for semidefinite (conic) programs, and add the solver(s) to the Matlab Path.
3. Add the CaΣoS root folder (the one that contains the directory `+casos`) to your Matlab path.

You can check if CaΣoS is ready to go by running the install script in `utils/install.m`.

## Conic Solvers

CaΣoS provides interfaces to the following conic (semidefinite) solvers:

1. [Mosek](https://www.mosek.com/downloads/) (v10.1) 
2. [SCS](https://www.cvxgrp.org/scs/install/matlab.html#matlab-install) (v3.2.4) 
3. [Clarabel](https://clarabel.org/stable/) (v0.10.0)
3. [SeDuMi](https://sedumi.ie.lehigh.edu/?page_id=58) (v1.3)

> [!NOTE]
> - Mosek requires a separate license. [Academic Licenses](https://www.mosek.com/products/academic-licenses/) are available.
> - Clarabel requires a MATLAB `mex` interface to the Rust implementation, [available here](https://github.com/iFR-ACSO/Clarabel.m).

## Numerical Examples

Source code for exemplary sum-of-squares optimization problems (convex and nonconvex) can be found in the `demo` folder, including

- polynomial optimization
- stability analysis
- region-of-attraction estimation

Details on the numerical examples are given on the [[Numerical Examples]] page.