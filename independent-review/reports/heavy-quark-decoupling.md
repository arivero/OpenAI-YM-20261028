# Decoupling heavy Wilson sea quarks for every SU(N)

6.2 Astra Max

28 November 2026 · Independent Lean experiment

For every $SU(N_c)$ with $N_c\ge2$ and every fixed finite number of fundamental Wilson–Dirac sea flavors, the gauge-field correlations of a suitable heavy-quark lattice family converge to a pure Yang–Mills continuum hierarchy. There are two results. In the first, the sea masses may diverge independently and the mass limit is taken first. In the second, one common choice of masses couples the heavy limit to removal of the lattice spacing for **every** field word and separated smearing, with any prescribed positive relative flavor masses. Both retain the pure construction's infinite-volume selection. [Ordered theorem](../lean/matrix-decoupling/src/HeavyQuark/Hierarchy.lean) · [Common mass schedule](../lean/matrix-decoupling/src/HeavyQuark/Common.lean)

## What disappears from the gauge integral

Write $D(U)$ for the four-dimensional, nearest-neighbor Wilson matrix with Wilson parameter one and antiperiodic fermion boundary conditions. Let $a$ be the spacing, $u_f$ the dimensionless bare mass of flavor $f$, and $d=4N_c$ times the number of lattice sites. At a fixed lattice the normalized gauge expectation of a continuous observable $O$ is the Wilson gauge average reweighted by $\prod_f\det(u_f I+D(U))$. For nonzero masses its factors are

$$
\prod_f\det(u_f I+D(U))
=\left(\prod_f u_f^d\right) W(U),\qquad
W(U)=\prod_f\det\!\left(I+u_f^{-1}D(U)\right).
$$

The first factor cancels in every normalized reading. The second is continuous jointly in $U$ and the inverse masses and equals one at zero inverse masses. Compactness of the link configuration space gives $\sup_U|W(U)-1|\to0$ as all $u_f\to+\infty$ on this lattice. For a probability Wilson gauge law, if the supremum is at most $\delta\le1/2$, the reweighted denominator has modulus at least $1-\delta$, and the change in the normalized reading is at most $4\delta\sup|O|$. This argument uses complex determinants, including control of the normalization. It makes no sign assumption on every individual finite-mass configuration. [Wilson determinant and normalization](../lean/matrix-decoupling/src/HeavyQuark/Wilson.lean) · [Compact uniform bound](../lean/matrix-decoupling/src/HeavyQuark/Weight.lean) · [Quantitative comparison](../lean/matrix-decoupling/src/HeavyQuark/Diagonal.lean)

Global unitary rotations in flavor space also preserve the determinant. The actual operator for a matrix mass is $M\otimes I+I\otimes D(U)$. Replacing $M$ by $VMV^\dagger$ conjugates the full operator by $V\otimes I$ at fixed links. This permits nondiagonal Hermitian textures with prescribed eigenvalues. Different flavor bases of a single mass matrix give the same gauge-only determinant. [Matrix-mass transport](../lean/matrix-decoupling/src/HeavyQuark/Flavor.lean)

## Two ways to take the limits

The ordered result first fixes the cutoff depth and finite physical period. Every route on which each bare sea mass tends to $+\infty$ gives the same pure Wilson moments and smears there. At each suitable period one then sends the lattice spacing to zero. For any strictly increasing sequence of periods the pure theorem supplies a refinement giving one hierarchy at infinite volume. The same hierarchy has the release's reconstruction, operator-product and nonfree trace properties. The gauge-group argument checks simplicity of $\mathfrak{su}(N_c)$ for every $N_c\ge2$ and applies the original public pure-gauge theorem. [All special-unitary groups](../lean/VariationSUN.lean) · [All independent heavy-first paths](../lean/matrix-decoupling/src/HeavyQuark/Hierarchy.lean)

The common-schedule result addresses the lack of a cutoff-independent determinant estimate in the elementary compactness argument. Choose any positive constants $r_f$. The theorem supplies one function $t(j,p)\ge j+1$ of cutoff depth $j$ and period index $p$. Use $u_f(j,p)=t(j,p)r_f$ for every measurement. At each row the proof bounds all finite field coordinates through degree $j$ and their translated insertions by compactness. It budgets the determinant error for products of up to $j$ such fields **and** for the number of lattice positions in each smearing. Consequently the error of every fixed field word and separated test goes to zero as $j\to\infty$ at each suitable $p$. The schedule is chosen before the observable and before the final volume refinement. Its existence gives neither a practicable growth rate nor an assertion that a fixed finite mass works at all mesh sizes. [Finite field envelopes](../lean/matrix-decoupling/src/HeavyQuark/Envelope.lean) · [Smearing estimate](../lean/matrix-decoupling/src/HeavyQuark/SmearBound.lean) · [Joint mass–mesh theorem](../lean/matrix-decoupling/src/HeavyQuark/Common.lean)

## Which physical limit does this prove?

Here $u_f$ itself grows without bound. These spectators are eventually heavier than the cutoff in lattice units. The conclusion is a statement about the surviving **gauge observables**. It supplies no finite heavy-hadron pole mass and no positive spectral gap beyond the properties of the underlying pure-gauge theorem. Ordinary continuum threshold matching starts from a different regime, with masses finite in physical units while the cutoff is removed. Matching couplings across heavy thresholds and controlling power corrections then require additional dynamics. [ALPHA, heavy-quark decoupling and matching](https://arxiv.org/abs/1809.03383)

A related check retains six finite-mass flavors. At each regulator on the November massive-QCD trajectory, $2k$ additional triplet determinants have the same scalar factorization, and taking their mass limit gives the actual normalized measurement with all six light-flavor sea determinants and its original fermion insertion. This makes the ordered spectator limit available in the two-frame $SU(5)$ construction for $3+k$ families. The pure-gauge common-schedule theorem above and the retained six-flavor fixed-regulator theorem have distinct quantifiers. [Retained six-flavor sector](../lean/matrix-decoupling/src/MatrixModel/Spectators.lean) · [Chiral matrices and the two-frame construction](chiral-mass-and-generations.md)
