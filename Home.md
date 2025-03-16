Welcome to the CaΣoS wiki! Here you'll find information about polynomial optimization, sum-of-squares and related cones, and general usage of the software.

## About CaΣoS

CaΣoS aims to bring nonlinear optimization into sum-of-squares programming as well as facilitate the integration of pre-computed polynomials into optimal control solutions. CaΣoS is developed by researchers at the Institute of Flight Mechanics and Controls of the University of Stuttgart and distributed open-source under the GPL-3.0 license.

[![Paper](https://img.shields.io/badge/Paper-2409.18549-green?logo=arxiv&logoColor=red&style=plastic&link=https%3A%2F%2Farxiv.org%2Fabs%2F2409.18549)](https://arxiv.org/abs/2409.18549)
[![License](https://img.shields.io/badge/License-GPLv3-blue?logo=gnu&style=plastic)](https://github.com/iFR-ACSO/casos?tab=GPL-3.0-1-ov-file#GPL-3.0-1-ov-file)

## Getting Started

The following requirements need to be met in order to use all functionalities of CaΣoS:
1. Download [CasADi v3.6.x](https://web.casadi.org/get/#body-36) and add it to your Matlab path.
2. Download and install at least one [solver](#conic-solvers) for semidefinite (conic) programs, and add the solver(s) to the Matlab Path.
3. Add the CaΣoS root folder (the one that contains the directory `+casos`) to your Matlab path.

> [!IMPORTANT]
> CaΣoS requires CasADi version 3.6.0 or newer.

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

## Examples

### Nonnegativity of scalar polynomial
With `sossol`, CaΣoS can verify nonnegativity of a polynomial. Consider for example

$$
f(x) = x^4 + 10x.
$$

For which $\gamma>0$ is $f(x)+\gamma$ nonnegative?
This can be checked using polynomial optimization:

```matlab
% Polynomial optimization.

% indeterminate variable
x = casos.Indeterminates('x');
% some polynomial
f = x^4 + 10*x;
% scalar decision variable
g = casos.PS.sym('g');

% define SOS problem:
%   min g s.t. (f + g) is SOS
sos = struct('x',g,'f',g,'g',f+g);
% constraint is scalar SOS cone
opts = struct('Kc',struct('sos',1));

% solve by relaxation to SDP
S = casos.sossol('S','sedumi',sos,opts);
% evaluate
sol = S();

fprintf('Minimum is %g.\n', full(sol.f))
```

### Quasiconvex sum-of-squares programming
TODO: add example (ROA)