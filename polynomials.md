# Polynomials

## Introduction
A polynomial $p$ is a finite linear combination of monomials, that is

$$
p = \sum_{a}c_{a}x^{a} = \sum_{a} c_{a}x_1^{a_1} \dots x_n^{a_n}
$$

where $a = (a_1, \dots, a_n)$ is an $n$-tuple. Therefore, to define one examplary monomial

$$3x_1^2x_2^4$$

we require the tuple $a = (2, 4)$ and the coefficient $c_{a}=3$.

In CaΣoS, we call
- $x$ indeterminates
- $a$ indices/degrees.

Since we allow for multidimensional polynomials like

$$p = \begin{bmatrix}
3x_1^2x_2^3 + 2x_1 \\
3 + 4x_2^3
\end{bmatrix}$$
$c_a$ can actually be matrix valued.

> [!NOTE]
> Polynomials can have symbolic coefficients that can be used as decision variables in optimizations

https://github.com/iFR-ACSO/casos/blob/main/%2Bcasos/%40Sparsity/Sparsity.m
-> multi-index fashion


### Code
The classes `casos.PD` and `casos.PS` implement polynomials of which the coefficients are constant doubles or can be symbolic expressions, respectively.

#### Polynomials of degree 0
Zero degree polynomials like 

$$
p_1(x) = \begin{bmatrix}
4 && 3 \\ 1 && 0
\end{bmatrix}
$$
or 
$$
p_2(x) = \begin{bmatrix}
a && b \\ c && d
\end{bmatrix}
$$
are simply symbolic or constant matrices. In CaΣoS they are created with

```matlab
casos.PD(M)
casos.PS(M)
```
which corresponds to the double or `casadi.DM`or `casadi.SX` matrix `M`.

The following syntaxes for constant matrices are also supported by `casos.PS`:
```
casos.PD(m,n)
casos.PD.zeros(m,n)
casos.PD.zeros(n)
```
creates a zero-degree polynomial which corresponds to a `m × n` matrix (resp., a column vector with length `n`) of zeros.

Similarly,
```matlab
casos.PD.ones(m,n)
casos.PD.ones(n)
```
creates a zero-degree polynomial which corresponds to a `m × n` matrix (resp., a column vector with length `n`) of ones.
```
casos.PD.eye(n)
```
creates a zero-degree polynomial which corresponds to the `n × n` identity matrix.