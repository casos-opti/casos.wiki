# Cones

We call the set $K \subseteq \mathbb{R}^n$ *convex cone* if

- $x+y \in K$ for every $x,y \in K$ holds
- $x \in K$ for every $\lambda \geq 0$ and $x \in K$

This notion is actually surprisingly versatile. The most simple examples of convex cones are linear subspaces of $\mathbb{R}^n$ as they appear in linear programming and even the positive orthant $\mathbb{R}^n_{\geq0}$.

One such first order cone is visualized in the following figure:
![fig2](figures/cone_2d.png)

## Second Order Cone
The general $n$-dimensional quadratic cone is defined as the set

$$
\mathcal{Q}^n = \left\{  x \in \mathbb{R}^n \mid x_1 \leq \sqrt{x_2^2+x_3^2 + \dots + x_n^2 } \right\}.
$$

In three dimensions, the Second Order Cone (SOC) resembles an ice cream cone as can be seen in the following
figure of a cone in three variables:

% TODO figure


## Rotated Quadratic Cones
The $n$-dimensional rotated quadratic cone is defined as
$$
\mathcal{Q}_{rot}^n = \left\{  x \in \mathbb{R}^n \mid 2x_1x_2 \geq x_3^2 + \dots + x_n^2 ,~ x_1,x_2 \geq 0 \right\}.
$$

# Conic modeling
We can use the conic framework to rewrite several typical convex sets in terms of conic quadratic formulations

## Absolute values
For a constraint
$$
|x| \leq c_1
$$
we can use the definition of the two-dimensional quadratic cone where
$$
x_1 \geq \sqrt{x_2^2}
$$
needs to hold. Consequently, the constraint on the absolute value can be rewritten as
$$
(c_1,x) \in \mathcal{Q}^2
$$

## 2-norm
In the standard definition of an $n$-dimensional quadratic cone
$$
\mathcal{Q}^n = \left\{  x \in \mathbb{R}^n \mid x_1 \leq \sqrt{x_2^2+x_3^2 + \dots + x_n^2 } \right\}
$$
the right hand side of the inequality clearly provides the euclidian norm of 
$$\begin{bmatrix}
x_2 & \dots & x_n
\end{bmatrix}^{\top}.$$

That makes it possible for us to rewrite the inequality

$$
\| x\|_2 \geq c_2
$$
as
$$
(c_2, x) \in \mathcal{Q}^{n+1}.
$$
