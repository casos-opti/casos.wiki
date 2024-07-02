# Introduction
In optimization, if we wish to minimize a function like

$$
x_1 -2x_2 + x_3
$$

under the constraints 

$$
\begin{split}
x_1 + x_2 + x_3 = 2, \\ ~ x_1,x_2,x_3 \geq 0
\end{split}
$$

we are essentially trying to solve a linear program. We call the function to be minimized *objective function* and we divide the constraints into *linear equalities* and *inequalities* and write in compact form

$$
\begin{equation*}
    \begin{aligned}
        & \text{minimize}
        & & x_1 -2x_2 + x_3 \\
        & \text{subject to}
        & & x_1 + x_2 + x_3 = 2, \\
        & & & x_1,x_2,x_3 \geq 0.
    \end{aligned}
\end{equation*}
$$

The following figure illustrates the so call *'feasible set'*, i.e. the domain in $\mathbb{R}^3$ for which all constraints are satisfied.
![fig1](figures/linear_programming_ex1.png)

Clearly, the optimal solution to this problem is $x^*=\begin{bmatrix} x_1^* & x_2^*  & x_3^* \end{bmatrix}^{\top}= \begin{bmatrix} 0 & 2  & 0\end{bmatrix}^{\top}.$ 

# General Linear Program
The general linear program is usually defined in matrix form as

$$
\begin{align}
& \text{minimize} && c^{\top}x \\
& \text{subject to} && Ax = b \\
& && x \geq 0.\\
\end{align}
$$

Our example can be formulated in this framework with
$$
x = \begin{bmatrix} x_1 \\ x_2  \\ x_3\end{bmatrix}, ~ c = \begin{bmatrix} 1 \\ -2  \\ 1\end{bmatrix}, ~ A = \begin{bmatrix} 1 & 1  & 1\end{bmatrix}.
$$

