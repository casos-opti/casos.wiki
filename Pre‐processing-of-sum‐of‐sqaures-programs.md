Sum-of-squares problems scale rapidly in size due to the combinatorial growth of monomial terms, especially in higher-degree or multi-variable settings. As a result, solving them efficiently requires careful exploitation of problem structure. One effective strategy to mitigate this growth is to use the Newton polytope<sup>[[SZB2013]](#szb2013)</sup> associated with the polynomial, which allows for a significant reduction in the size of the monomial vector by pruning unnecessary terms based on the geometry of the problem.

Let:
- $P=[\alpha^{(1)}, \alpha^{(2)}, \ldots , \alpha^{(m)}] \subset \mathbb{N}^n$ be the set of exponent vectors of monomials appearing in the polynomial $p(x)$.
- $Z = [\zeta^{(1)}, \zeta^{(2)}, \dots, \zeta^{(N)}] \subset \mathbb{N}^n$ be the set of exponent vectors corresponding to the candidate monomials in the SOS decomposition.
- The **Newton polytope** $\mathcal{N}(p) \subset \mathbb{R}^n$ is defined as the convex hull of $P$: $\mathcal{N}(p) = \text{conv}(P)$
- The **reduced monomial set** $\hat{Z} \subset Z$ contains only the monomials $x^\zeta$ such that $2\zeta \in \mathcal{N}(p)$.

**Linear Program Membership Test (for each candidate monomial $\zeta$):**

$$
\begin{aligned}
\text{find } & (a, b) \in \mathbb{R}^n \times \mathbb{R} \\
\text{such that } & a^\top \alpha^{(i)} \leq b \quad \forall \alpha^{(i)} \in P \\
& a^\top q > b
\end{aligned}
$$

If such a hyperplane exists (i.e., the LP is feasible), then $q \notin \mathcal{N}(p)$, and the monomial $x^\zeta$ can be safely discarded.
If not, then the monomial is retained.

## Code example

The file `newtonpoly.m` demonstrates how Newton polytope reduction can be applied in practice. The field `opts.newton_solver` controls whether Newton polytope simplification is performed and which solver to use for that task.
- Setting `opts.newton_solver = 'SOLVER_NAME'` enables polytope-based reduction using a chosen solver, e.g., MOSEK.
- If set to [], simplification is disabled, and the full monomial basis is used.
- By default, Newton polytope reduction is enabled and utilizes the same solver specified for the main problem.
- When using qcsossol, you can also control this via `opts.sossol_options.newton_solver`.

## References

<a name="szb20213"/>[SZB2013]: P. Seiler, Q. Zheng, and G. Balas, “Simplification Methods for Sum-of-Squares Programs,” Mar. 06, 2013, arXiv: [1303.0714](http://arxiv.org/abs/1303.0714).
