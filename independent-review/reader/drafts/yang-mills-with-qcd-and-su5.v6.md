# A Euclidean construction of four-dimensional Yang–Mills fields · working abridgment v6

Passages from the October manuscript follow its original section order. Section numbers refer to the original. The links identify the source PDFs. The final paper gives a continuous exposition and typeset equations.

## The question and the construction

### 1. Introduction

[October, p. 4](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=4)

Yang–Mills theory, introduced in 1954 [9], generalizes Maxwell’s electromagnetic theory to non-Abelian gauge groups. It supplies the fundamental forces of the Standard Model, with gauge group SU(3) for the strong interaction and SU(2)×U(1) for the electroweak interaction. Parts I–V study pure quantum Yang–Mills theory, which contains only gauge fields and their mutual interactions, omitting matter and Higgs fields. The Yang–Mills Millennium problem asks for a rigorous construction of this theory in four dimensions (for every compact simple gauge group) and for a proof of a positive mass gap [1]. Our construction addresses the existence part: we construct continuum field correlations as limits of lattice models and obtain from them a nontrivial relativistic quantum theory with nonnegative energy. The harder task of proving a mass gap, meaning a strictly positive lower bound on energies above the vacuum, remains open.

In quantum electrodynamics, perturbation theory predicts that the gauge coupling grows toward shorter distances. The hypercharge coupling in the Standard Model behaves in the same way. In both cases the weak-coupling expansion eventually loses predictive power.

Part V relates these predictions to the perturbative calculations conventionally used in Yang–

### 2. Classical and quantum Yang–Mills

[October, p. 7](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=7)

Before describing our construction in detail, we first begin with a review of classical Yang-Mills theory and the difficulties associated with its quantization. Classical electromagnetism is described by Maxwell’s equations, which, in traditional nonrelativistic notation, are

```text
𝛁 ⋅ 𝐄 = ρ,  𝛁 × 𝐁 − ∂_{t}𝐄 = 𝐣,
```

(2.1)

```text
𝛁 ⋅ 𝐁 = 0,  𝛁 × 𝐄 + ∂_{t}𝐁 = 0.
```

with 𝐄 and 𝐁 the electric and magnetic fields respectively, ρ the charge density and 𝐣 the current density.

For correlation functions of separated elementary field insertions, the leading “tree-level” connected contribution is finite. However, higher-order Feynman diagrams include loops of Gaussian two-point functions, or propagators, connecting different interaction vertices. When two interaction points approach one another, the propagators joining them and their derivatives become singular. Integrating over arbitrarily small separations can therefore produce an ultraviolet divergence. ^{2}Gauge fixing also introduces additional fields, called Faddeev–Popov ghosts, whose contributions we leave implicit below. Our nonperturbative definition uses the gauge-invariant Wilson measure; the gauge-fixing determinants are nevertheless retained in the perturbative comparisons.

### 3. Objects and conventions

[October, p. 14](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=14)

We specify how the cutoff fields are normalized and what their continuum correlations must satisfy. These conventions fix the meaning of the existence theorem, from the finite Wilson measure to the fields in a vacuum representation.

At each cutoff we need a common set of labels for the local polynomial fields. Radial gauge gives two gradings of these labels, one by engineering weight and the other by the number of curvature-jet factors.

The coefficients of a microscopic cylinder vary with the cutoff. We identify the same field at different cutoffs by prescribing its coefficients after exact transfer to a common reference level. This fixes finitely many coefficients while retaining the full transferred insertion, including its remainder.

We normalize the stress tensor by its flux across a shell enclosing a local insertion. Its translation flux differentiates that insertion, and its angular flux generates rotations. The identities below specify both actions and the continuous Euclidean covariance asserted in the theorem.

The same analytic function gives the Euclidean correlations at ordered imaginary times and the tempered Minkowski distributions at its real boundary. Positivity of the boundary distributions then gives the Hilbert space on which the local fields act.

### 4. Main theorem

[October, p. 21](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=21)

The main theorem identifies the continuum fields obtained from the Wilson cutoff measures. We first specify the lattice spacings and the running coupling along the chosen trajectory. The reconstruction criterion can then use those data as hypotheses independently of the existence theorem.

Theorem 4.2 (Euclidean Wilson construction). For the compact group and faithful unitary representation fixed above, there exist Wilson trajectory data and local cylinder fields with the following properties.

Parts I–V use the original periodic Wilson law and one common admissible schedule. The volume limit remains subsequential; equality of distinct phases and uniqueness of the unselected vacuum are not asserted. There is no mass-gap claim. The dimensional comparison uses the specified continuation and physical projection of composite operators, and concerns separated configurations. The contact prescription does not identify arbitrary dimensional minimal-subtraction contact terms or assert arbitrary multiple-contact Ward identities. The real-time comparison is restricted to the domains and orders just specified.

Parts I and II construct the Wilson family and its renormalized correlations, including the full ultraviolet limit at fixed period. Part III reconstructs the relativistic theory and proves vacuum uniqueness in every character phase. Part IV constructs the OPE, treats nested products and contact extensions, and compares the coefficients in a position-space scheme. Part V relates this scheme to conventional subtraction prescriptions and derives the further perturbative and real-time consequences. In Section 94 the proof chooses one schedule meeting these finite requirements simultaneously. The continuum reconstruction it uses has the following general form.

### 5. Euclidean reconstruction criterion

[October, p. 23](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=23)

Continuous rotations can be recovered from local information about the Euclidean hierarchy. We first state the three groups of hypotheses that imply rotation covariance. We then give the additional hypotheses needed to reconstruct the relativistic theory from the Wilson correlations.

Hypothesis 5.2 (Cutoff family and extracted hierarchy). Use one set of Wilson trajectory data as in Definition 4.1. Use microscopic gauge-invariant cylinder labels with the exact reference normalization of §3.3: the readout is that of the placed and blocked one-insertion density, including the global unit and weighted canonical coordinates, while projection-null regular terms and forced terms remain separate. The labels have the stated translations, signed-coordinate symmetries, and conjugation, including the tensor sign in time reflection.

## I. The Euclidean measure and its continuum limit

### 6. Overview of Part I

[October, p. 29](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=29)

We begin by building the family of lattice theories from which the continuum Yang–Mills fields will eventually emerge. At any fixed lattice spacing, the Wilson model defines a probability measure in a finite box with periodic boundary conditions, and its plaquette action discretizes the classical Yang–Mills action. The challenge is to relate Wilson models at progressively finer spacings, adjusting the bare coupling while keeping their physics at a fixed reference scale under control.

To describe these theories at a common physical scale, we coarse-grain each fine lattice to the reference scale using the real-space renormalization group (RG). At each RG step, we introduce links on a coarser lattice and obtain their effective action by exactly integrating out the fine links. The one-step stability estimate ensures that this coarse-graining succeeds from arbitrarily fine starting lattices: after each step, the local interactions in the effective action satisfy the bounds required for the next. We choose a common sequence of lattice spacings and tune the bare coupling for each starting lattice to impose the same renormalization condition, a prescribed coupling at the reference scale. Within this family, the bounds on local interactions at any fixed scale are uniform in the ultraviolet cutoff and volume. Part I also proves convergence at fixed volume. In each sufficiently large admitted periodic box, the effective coupling and the normalized local interactions at any fixed RG scale converge along the full sequence of ultraviolet cutoffs. Part II supplies the source estimates needed to construct local observables and obtain convergence of their continuum correlation functions.

In regions of small curvature, we fix a local tree gauge. The stationary expansion near the identity identifies the leading classical curvature terms; its quadratic fluctuations give the one-loop determinant and the leading logarithmic running of the coupling. To bound the exact integral, we use a local Gaussian reference whose mean and covariance are constructed from linearized equations on finite windows. At fixed coarse links and auxiliary choices, its typical fluctuations have size g and its covariance has finite range. Exact density-ratio estimates control the difference between this reference and the original integral. The resulting local bounds are independent of the number of preceding RG steps, and Gaussian tails control large amplitudes.

The choice of lattice spacings follows the order of choices in the stability estimate. For any fixed number of link derivatives and any prescribed rate of spatial decay, we fix the required local prescriptions and analytic widths, then choose the spacing ratio large enough to suppress the inherited remainder. At that fixed ratio, sufficiently weak coupling controls the new interactions. The comparison couplings ĝ_{m} become smaller toward finer lattices. At those finer scales, the weaker coupling lets us control more link derivatives and establish faster spatial decay. The bounds on ε_{m} allow us to choose a common sequence of spacings for which these estimates hold throughout the allowed coupling intervals. We fix this sequence before tuning any bare coupling. Along it, the estimates eventually provide the bounds needed for any fixed finite family of observables in Part II.

### 7. The block kernel and the admissible Wilson density

[October, p. 36](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=36)

We construct a predictor for each coarse bond from nearby fine parallel transports. Where the block rule samples a frame or path, the prediction also depends on that choice. The normalized kernel gives the conditional law of the coarse links about these predictions. Integrating over the fine field then gives the coarse marginal of the represented Wilson measure. To take another step we need to know which regular and large-field terms this integration generates. The one-step theorem specifies their coefficients and bounds. The following sections construct the linear and stationary data it requires, and Section 16.1 uses the theorem to choose the scales.

A vacuum step needs two kinds of data from the fine action. Its quadratic part determines the linear blocking kernels, and its stationary expansion determines the coefficients of the coarse action. We give the norms, parameter dependences, and path conventions for both before constructing the kernels in Section 8.

Theorem 8.1 supplies the linear data and the flat stationary claims; Theorem 9.1 establishes the higher classical and loop matching. When several adjacent levels are scheduled, the hypotheses may be imposed with stronger constant and width clauses. The scale-history rules below specify which neighboring requirements are fixed together before the corresponding choice of L.

Each term in the density depends on links and may also carry discrete records, including flags for failed local tests. Its support specifies which finite data can enter its coefficient. The support and exclusion rules then determine which terms may appear together in the same integral.

The final-flag convention has three parts.

### 8. Wilson linear data and exterior lifts

[October, p. 47](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=47)

The effective quadratic action at a given scale depends on all earlier blockings. Starting from the cumulative free covariance, we recover its curvature metric and construct the stationary column and its dual. Exterior lifts express the required potential tensors in curvature variables. A positive factorization then supplies the complementary directions in the quadratic form. To use these flat kernels in the block integral, we attach covariant transport paths and express the centered predictor on the tree slice. The estimates must hold for every preceding sequence of block lengths, which dictates when we may choose their constants. Sections 9–9.6 use these data for the higher stationary and loop coefficients.

A block map sums over fine sites within a coarse cell. Its adjoint therefore depends on how we normalize the cell Fourier transform and the cochain inner products. We fix both conventions here for the rest of the linear construction.

Lemma 8.2 (Periodization of absolutely summable kernels). Let F be a translation-covariant kernel between lattice spaces with matched physical torus periods, and suppose its absolute row and column sums are finite. If the input has n_{in} sites per period, let Γ_{in} = n_{in}ℤ^{4} be its period-translation lattice and define

```text
F_{per}(x̄, ȳ) = ∑_{γ∈Γ_{in}} F(x, y + γ),
```

using cover representatives x, y. A path-labeled summand retains its lifted path and true length. The sum is independent of those representatives with the corresponding simultaneous translations. Physical counting adjoints and composition commute with this periodization:

```text
(F^{⋆})_{per} = (F_{per})^{⋆},     (F_{1}F_{2})_{per} = (F_{1})_{per}(F_{2})_{per},
```

whenever the intermediate lattice spaces and periods match and the required absolute row and column sums hold. The identities apply to the analytic continuations where defined.

The cumulative covariance is singular at small momentum, although the curvature metric we seek must extend through zero. We separate the singular part from the regular remainder and use the two estimates to construct the unmodified two-form metric.

The stationary column describes the fine response to a coarse one-form. Its dual acts on all two-form coordinates, including the complementary directions. To obtain decay bounds for these columns in position space, we first extend their symbols analytically through zero momentum.

The combined row map requires more than an algebraic factorization into exterior differentials. Its factors must retain quantitative decay, measured here by a norm on their Laurent coefficients. We begin with one exterior argument. Factoring a matrix in both arguments will show what must be preserved when several momenta are coupled.

Corollary 8.4 then requires vanishing at the Laurent identity, which accounts for the additional jet conditions in this case.

The combined row map accounts for the part of the quadratic form seen by potential one-forms. To obtain an identity on arbitrary two-forms, we compute the deficit in its squared norm and use the exterior factorizations to supply a positive term in the complementary directions. The completion leaves the potential precision unchanged and gives the positivity and exact identities needed at the density step.

### 9. Stationary coefficients and the kinetic term

[October, p. 75](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=75)

Near the identity, stationarity determines the fine field for a given coarse field. Substitution in the action must reproduce the prescribed coarse quadratic term, with controlled cubic and quartic curvature corrections, if the next blocking step is to use the same construction. Starting from the Wilson action, we establish this matching through fourth order on every admitted period. We then compare the Gaussian determinants with the normalization induced by Haar measure on the slice. The comparison identifies the shift in the kinetic coefficient and bounds the one-loop curvature kernel that remains. We propagate this bound along the trajectory in a later section.

The block integral fixes a tree gauge, but an individual tree obscures translation covariance. Introducing a frame at each coarse site lets us write the same stationary problem before choosing the tree. Centered frames are convenient for estimates. The explicit change back to the tree slice identifies the stationary action and fixes the normalization of the determinant.

The stationary inverse and the later local comparisons require estimates in counting norms. A frame depends on paths of length O_{J}(L), whereas the bond mean averages over O_{J}(L^{4}) sites. The bounds below make this balance precise by counting how often each fine edge enters those paths.

The quadratic stationary field determines the cubic coefficient directly. Its quadratic correction contributes one exchange term at fourth order. We derive these formulas, estimate their translation-summed kernels, and then express the matched coefficients as gauge-invariant curvature terms.

Define the covector

```text
f_{B} = D_{x}P_{3}(v_{B}, B).
```

Each step uses the decay of its input coefficients and must leave enough decay for the next step. We therefore choose positive rates that work for both allowed transitions of the smoothing index.

The comparison determinant omits the second derivative of the bond map contracted with the bond gradient. To recover the kinetic coefficient from this determinant we must show that the omitted term has zero degree-two momentum jet in the quadratic field kernel. We compute that jet in real rooted coordinates, initially on finite grids.

Comparing local prescriptions requires a uniform first derivative of the kernels and stationary coefficients with respect to the block noise. We differentiate at finite depth, before passing to the continuum. Every occurrence of κ in the history varies together. The numerical scale data, thresholds, paths, symmetry averages, and exterior lifts are fixed throughout this variation. Write

```text
Ẋ = ∂_{κ}X.
```

Fix a compact interval I_{κ} ⋐ (0, ∞). Choose the metric modification constants ς(j) and c_{d}(j) once, with strict positivity margins throughout this interval. Constants below may depend on I_{κ}, but the constants denoted by C_{J}, c_{J} are still fixed before the block length.

Theorem 9.6 (Uniform first derivative of the stationary prescription). The constructions of Theorems 8.1 and 9.1 can be made uniformly for κ ∈ I_{κ}. On smaller pre-block strips, the bounds for 𝖧, 𝖧̃, ℓ, A_{0}, T, including their stated mixed-scale powers, fixed path moments, and fine differences, hold also with one dot. Moreover

```text
𝖧̃̇(0) = 0,     Ȧ_{0,0}(0) = 0.
```

The stationary arrays r_{3}, r_{4} and their first derivatives have uniform pre-block bounds at compatible working path widths. The period-limit kinetic coefficient at each finite depth satisfies

```text
α = −(11C_{A})/(24π^{2}) log L + O(C_{J}),     α̇ = O(C_{J}).
```

These statements retain the exact finite-period classical matching and the exponentially small real-mesh error for the determinant quadratic kernel of Theorem 9.1.

### 10. Local energy and Gaussian integration

[October, p. 110](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=110)

We localize the energy on the prescribed tree slice. For each tree choice, gauge the fine field into the slice by transformations fixing the block roots. Once the tree links are fixed, the other links change by fixed left and right multiplications. Product Haar probability on them is therefore preserved, and integrating the tree links gives one. These transformations act on the density, predictor, and recorded criteria together. The mismatch and defect estimates concern their values on this common slice and make no separate covariance assertion about an individual row when the fine field alone changes.

An axial gauge makes the relation between plaquette curvature and link displacement explicit. The analytic branch results in §8.7 and Lemma 9.2 supply the predictor derivatives near the identity. The following geometric estimates hold for arbitrary real fields and for either the selected minimizer or the selected axial fallback.

The affine squares define a Gaussian precision on the active link coordinates. We will construct from it a covariance with finite range and exact density ratios. The construction keeps the frozen values and every boundary row of the precision, together with the larger data sets needed to select rows and local inverse windows.

Even though the inverse precision decays exponentially, it still couples arbitrarily distant links. We approximate each inverse column on a finite window. Symmetrizing the resulting columns gives the covariance of our Gaussian reference, and applying their transpose to the source gives its mean. We retain both approximation errors in exact expansions of the determinant and density ratios.

Far from the seeds and frozen links, the selected affine rows coincide locally with those of the sector without holes. The Gaussian mean there approximates the linear stationary field. This controls the actual group-valued inputs of a local test. If the Gaussian fluctuation is small on every input, the reconstructed field lies in the analytic region of the test.

Lemma 10.8 (Remote prediction and guard estimates). Let e be a remote fine coordinate. Choose B_{ext} to equal the gauged V logarithms on a patch of radius at least 3𝔯 about all required positions for e. One may, for example, keep them through radius 5𝔯 and cut off to zero by 10𝔯. The extension can have sup norm C_{L}𝔯^{C}t, with the same bound for its normalized V derivatives through order k. A rectangular box of gauged output-link logarithms continued by zero is one such choice. For a short plaquette or noise stencil, one extension about its full patch can be used for all needed fine coordinates.

### 11. Exact regrouping of the density step

[October, p. 133](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=133)

To prove Theorem 7.1 we must express the blocked density in the same form as the input, with improved local bounds. This takes two connected expansions. In each sector selected by the actual cutoff fields, overlapping local factors form connected components that we can integrate separately.

The preceding support rules allow connected collections of overlapping factors to be integrated separately. The remaining sum is over disjoint component supports. The construction keeps the predictor probabilities and every eligibility condition in the local coefficient, so summing these coefficients reconstructs the blocked density. At fixed V , the common sector contains every actual output flag, including when the fine and noise seed sets are empty.

Lemma 11.1 (Exact first integrated gas). For a finite truncation of every local factor list, grouping the corresponding truncated integrand gives the component expansion described below. Assume the absolute convergence bounds of §12, which permit passage to all path, chain, ratio, and incoming-potential labels. Then the output unnormalized density relative to product probability Haar measure on V is the scalar (11.3), times e^{−β𝒜_{base,t_{c}}^{b_{c}}(V )}, times

```text
(11.9)                            ∑_{{Γ}: ⨄X_{Γ} pairwise disjoint}  ∏_{Γ:𝖣_{Γ}=∅} u_{Γ}(V )  ∏_{Γ:𝖣_{Γ}≠∅} d_{Γ}(V ).
𝖣_{Γ}=Bad(V )
Γ
```

The sum is over finite families of component labels Γ. The label records the selected local factors and discrete choices, X_{Γ} is its geometric support, and 𝖣_{Γ} is its recorded set of output flags. Distinct labels remain distinct even when they have the same support or coefficient. A regular component has 𝖣_{Γ} = ∅ and coefficient u_{Γ}; a flagged component has a nonempty 𝖣_{Γ} and coefficient d_{Γ}. The regular coefficient contains the indicator 𝟏_{𝒢_{X_{Γ}}}(V ), where 𝒢_{X} = {Bad(V ) ∩ X = ∅}. The flagged coefficient contains the predicate 𝖣_{Γ} = Bad(V ) ∩ X_{Γ}.

### 12. Uniform gas estimates

[October, p. 148](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=148)

The component representation in Lemma 11.1 becomes useful once the sum over all local factors is absolutely convergent. We assign each optional factor a summable weight, including the derivatives required for regular output terms. The resulting component bounds let us take the connected logarithm and restore the hard exclusions.

For an unscaled exponent, the 𝒞_{2} loop has two curvature arguments, and the regular Haar logarithm is even with its constant removed. In each complete component-diagonal trace, the local logarithm’s constant cancels its flat counterpart with the same tree tags and projection decisions. Its linear coefficient is invariant under the same color rotation at every site. Such a coefficient would be an invariant linear functional on the simple gauge Lie algebra and therefore vanishes. This proves the degree and grade table.

Different selected complements can signal the same large Gaussian coordinate, even when they use different supports or different block gauges. Multiplying a tail bound for each occurrence would count one rare fluctuation several times. We therefore group the factors by the physical coordinate responsible for the tail. Its single tail estimate must hold together with the seed and density-ratio estimates under the same conditional Gaussian law.

Lemma 10.8 to the remote evaluation and transferring the differentiated directions from the connected anchor. Equivalently, the needed estimate follows directly from Lemma 10.6 for a = ā+gZ at fixed Z, the unchanged held U, and the normalized variations of the copied V ; bounded group-chart derivatives give the higher-order polynomial costs. Each E_{i} differential acts on a whole array of directions with those pointwise weights, so there is no additional sum over its links. A derivative of χ_{int,i} uses at most k held-coordinate velocities and none on unheld coordinates. The raw companion term uses only its held-U value. Section 13 supplies the sharper estimate for a singleton E.

### 13. Contraction of the inherited regular interaction

[October, p. 160](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=160)

To isolate the effect of the inherited regular interaction on the negative logarithm (12.14), set its incoming E potentials to zero and compare the two one-step formulas. The K terms, tags, seed set Σ, coupling β, weights, predicates, 𝒞 terms, and thresholds are identical in this comparison. Terms with two small factors are controlled by the tree bounds. All that remains is a single linear principal E expectation, for which we need a sharp estimate in the block ratio.

On a small support the sum over fine anchors consumes most of the gain from blocking. We need L^{−5} for each anchored singleton, because L^{4} fine anchors project to one output anchor and the contraction requires the remaining L^{−1}. We separate the fluctuation about the Gaussian mean from the deterministic linear response. In that response the normalization of E_{i} cancels the lowest Taylor terms.

### 14. Low-order coefficients of the bulk logarithm

[October, p. 166](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=166)

To identify which Taylor terms can change the interaction, count both the fields and the explicit powers of the inverse coupling. For a degree-n coefficient carrying β^{r} = g^{−2r}, the deficit is n − 2r. This is the coupling order when each field argument has size g, up to the allowed polynomial factors. Positive-degree terms of deficits one and two can affect the prescribed low-order interaction. Higher deficits go into the small remainder, while the degree-zero term of deficit two goes into the scalar normalization.

An ideal Gaussian calculation identifies the low-order coefficients against which we compare the actual integral. Cuts and local windows introduce errors. We bound these errors and use periodic Fourier tests to recover the summed translation kernel. Each local term keeps its own indicator up to the coefficient comparison that specifically requires summing without the indicators.

Lemma 14.1 (Comparison of summed low-order coefficients). Form the short difference between the first two cumulant orders with their outer profiles removed and the short terms of (14.4). For this coefficient comparison, forget the hard indicators. Fix r = 0, 1, 2 and 2 ≤ n ≤ n_{r}, reading a nonexistent coefficient as zero. Take the polarized degree-n jet in ordinary output logarithmic links, without its factor β^{r}.

Compare the cut coefficients with (14.8) at fixed L and scale on each ℛ-torus. For an extensive coefficient, a bound on its size alone does not give a variance proportional to volume. We therefore estimate how changing the tree at one site affects a coefficient elsewhere. The comparison uses only Taylor jets at the identity, in 𝐁 or (a, 𝐁) as appropriate.

We now apply the coefficient estimates to the actual localized construction on the same arbitrary admitted torus. The formal parameter below records the deficit: a term of field degree n carrying β^{r} appears at order s^{n−2r}. Thresholds and path coefficients remain fixed, so this calculation extracts jets without changing the physical schedule.

### 15. Conversion to local curvature terms

[October, p. 180](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=180)

Lemma 14.1 bounds the sum of jets tested on gauge potentials. In the blocked density, however, each local term carries its own good-set indicator. To obtain local curvature terms with those indicators, we use the exterior lift to separate the small part detected by the potential tests. The lattice Bianchi identity moves the remaining part to higher curvature degree. This completes the deduction of Theorem 7.1 from the vacuum-step data. We work on injective short hulls and retain the transport paths and indicator corrections at each step.

The default is a canonical shortest path. Initially retain the other paths produced by the exchanges as separate arguments.

The lowest Taylor coefficients have two different destinations. A constant changes the scalar normalization, while the Hessian on affine fields changes the coupling. Subtracting both leaves a regular interaction whose value and affine Hessian vanish as required.

We finish Theorem 7.1 by proving parameter continuity, which is also used in the shooting argument of §16. Fix a finite period and a closed positive coupling band. The coupling and the input E, K coefficients vary on one common label list, with zero coefficients on unused labels. The reference coupling fixes the hard thresholds as described before §7.3; tree, fallback, and sector arrays, threshold switches, cover decisions, localization lengths, and all hard input and output predicates therefore remain fixed. Vacuum-step data independent of the varying coefficients, including path lists and coefficients, may be shared throughout the comparison.

Theorem 7.1.

### 16. Initializing and scheduling the Wilson vacuum trajectory

[October, p. 190](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=190)

At the finest level the measure has the Wilson action. We must put it in the represented form required by the vacuum step and then keep it in that class at each blocking. The cutoff level N can fall at any smoothing index J_{N} reached by the schedule. Initialization therefore uses the constants fixed before L and the delay assigned to that index.

Lemma 16.1 (Wilson startup). Take the top metric, classical matching coefficients, and loop matching coefficient from Theorems 8.1 and 9.1; in particular r_{2} = 0. Define the bare-link Wilson action

```text
𝒜︁_{W} = 1/2 ∑_{p} 𝗋(U_{p})^{2}.
```

For every admitted period and bare coupling β = β_{N} in its comparable band, e^{−β𝒜_{W}} has exactly the form (7.4), with v_{N} = 0, those classical coefficients, and the stated density hypotheses. Its remaining regular and forced families satisfy the caps at J_{N}, after the choices required before L and a sufficient delay there. Use c_{d} = c_{d}(J_{N}), and choose b = b(J_{N}) > 0 before L with b < 1/8 and b < c_{d}/16. The label lists may be fixed across the band, and the coefficients are continuous in β in the stated norms at fixed N, period, and thresholds.

### 17. Fixed-period ultraviolet convergence

[October, p. 197](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=197)

Fix the physical period and let the ultraviolet cutoff recede. The free metric converges on a complex momentum strip. For the interaction, convergence also requires control of the coupling calibrated at the coarse end of the recursion. We give a criterion combining this calibration with contraction of the interaction data, then extend it to normalized singleton and mixed sources to obtain convergence of correlations from convergence of the represented data. The preceding sections supply the linear estimates. For the nonlinear conditions stated here, Section 19 verifies the vacuum estimates, and Section 23.4 completes the source estimates using Part II.

Theorem 17.1 (Cutoff limit of the free metric prescription). At each fixed m there is a width η_{m} > 0, independent of N, on which (17.2) and both H̃_{m}^{N}, (H̃_{m}^{N})^{−1} extend to bounded periodic holomorphic symbols and have full-sequence bounded holomorphic limits, uniformly on a possibly smaller strip of positive width. On the real momentum torus all these metrics and their limits are uniformly positive definite at level m. This is also convergence of kernel coefficients in absolute exponential weight at a positive rate, with any fixed polynomial factors in the native displacement. In particular it gives fixed-period convergence on every discrete momentum mesh including zero.

The two boundary data enter the recursion at opposite ends. The inverse coupling is calibrated at the coarse end, while the regular and forced interaction data are prescribed at the fine end. Contraction controls the latter data as we block toward the coarse end. To identify a unique limiting trajectory, we must also control how the interaction changes the coupling along the way.

Theorem 17.4 (Full convergence of the represented vacuum data). Under Assumptions 17.3, all fixed-level entries x_{m}^{N}, β_{m}^{N} converge, with strong convergence in ℰ_{m} for the first, independent of the details of the shooting or the final x_{N}^{N} as long as the assumptions continue to hold with the same limiting maps.

### 18. Convergence of the linear and stationary data

[October, p. 204](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=204)

We apply the convergence criterion first to the prescribed linear and stationary data. The assumptions below isolate the bounds needed for that application. Theorems 8.1 and 9.1 supply them, and Section 9.5 gives the estimates that distinguish the different input coefficients.

Even for a contractive recursion we need convergence of each step map on fixed inputs. We compare maps at different cutoffs on one common space of labeled coefficients. Section 19 verifies the nonlinear bounds from the component estimates. The implication proved here uses all the assumptions stated below.

Lemma 18.4 (Fixed-input convergence using the absolute expansions). With Assumptions 18.3, F_{m}^{N} and e_{m}^{N} of Assumptions 17.3, from the normalized vacuum transfers and the kinetic remainders after removal of the prescribed α_{m}^{N}, have the required strong limits on fixed inputs at fixed period.

Corollary 18.5 (UV limit under the nonlinear inputs). Under Assumptions 18.1–18.3, choose the schedule with the finite margins in those assumptions and the margins of Assumptions 17.6. Then the fixed-level represented vacuum data converge at each fixed period. Also on these hypotheses and the separated value and generic lattice Lipschitz estimates of Section 23.3 and (23.17), the UV limit of the correlation functions tested away from coincidences at fixed period does not require an extraction.

### 19. Complex coupling bounds and the full ultraviolet limit

[October, p. 210](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=210)

To apply the ultraviolet criterion we still need the vacuum inputs of Assumptions 18.1 and 18.3 for the Wilson trajectory in Corollary 18.5. Part II establishes the source inputs, and Section 23.4 completes the correlation-function argument. The vacuum estimates require disks of complex inverse coupling. We obtain them from the absolute component bounds in the proof of Theorem 7.1, using the decay reserved on each support. Bounds and continuity for the real measure alone do not control these disks.

Theorem 19.1. There is one admitted Wilson schedule satisfying the estimates and fixed prescriptions above, with the finite pre-L and post-L gates imposed at every stage, including the first plateau, for which the following conclusions hold. At every fixed admitted physical period, the normalized represented vacuum data at each fixed level converge along the full sequence of ultraviolet cutoffs. For every fixed admitted finite family of fields, the correlation functions converge on smooth compact tests supported away from coincidences, as in Corollary 18.5. A field-independent constant not fixed by normalization is excluded from the represented data in this statement.

## II. Renormalized observables and correlations

### 20. Overview of Part II

[October, p. 218](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=218)

The Wilson measures of Part I describe gauge fields at successively finer lattice spacings. To construct a local field we must identify the observable that represents it on each of those lattices. Small plaquettes approximate curvature, and their products and finite differences approximate gauge-invariant polynomials in the curvature and its covariant derivatives. But coarse-graining mixes these local expressions and changes their normalization. The microscopic coefficients must therefore vary as the starting lattice becomes finer.

After taking the cutoff limit at fixed period, we let the period tend to infinity. Uniform local bounds give compactness for each finite collection of labels and tests. Diagonal extraction selects one subsequence of periods for all the correlations, giving a single hierarchy S. Multilinearity, reality, permutation symmetry, reflection positivity, and the unit all pass to this hierarchy. The infinite-volume fields are thus defined together before a vacuum phase is chosen.

Part III will identify the translation flux with differentiation and the angular flux with continuous rotations, fixing the tensor’s physical normalization. The bounded approximations on a fixed grid constructed here provide an additional link between continuum positivity and positivity of ordinary functions in the Wilson integral. They will be used in the vacuum argument. From lattice observables to continuum fields For each finite family of renormalized observables, the separated correlations and their prescribed positional derivatives have full ultraviolet limits at every sufficiently large admitted fixed period. One common subsequence of periods then gives an infinite-volume Euclidean hierarchy. Its nontrivial physical field spaces are compatible across weights, carry derivatives, and contain a conserved stress tensor. The correlations retain reflection positivity and the uniform local bounds needed for reconstruction.

### 21. Local cylinders and transfer of one source

[October, p. 220](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=220)

A fine-lattice observable enters the same conditional integral as the vacuum density in the Wilson trajectory of Part I. What we need to track is how the integral changes the observable. At each scale we extract its finitely many curvature-polynomial coordinates and retain the remainder, whose low-order jet vanishes. This decomposition lets us prescribe the field at a fixed reference scale and later compare products at separated points.

A fine link field that is polynomial in position is reproduced to the relevant degrees by the leading block map. This connects a cancellation at the flat field to decay under blocking. A remainder whose finite jet vanishes gains an extra power of L^{−1}. We establish the cancellation for logarithmic jets and then use it in the gauge-invariant source estimate.

Lemma 21.3 (Conversion of source support). Let X be the original support of an incoming regular or forced source, and put s = d_{M_{f}}(X). Include every dependency used for integration or selection, with the endpoints of its indicator reads, and preserve the original support for the gas incompatibility relation. A final output-flag read on the unintegrated field has the evaluation-only region specified in §7.1; that region becomes an integration dependency if the field is integrated later. For each exponent a_{out} in the prescribed finite list, the projected support Y and the choices of §16.1 may be arranged so that

```text
(21.11)               d_{𝔯}(Y ) ≤ c_{0} + c_{1}s/L,     a_{out}d_{𝔯}(Y ) − a_{in}s ≤ C_{J} − c_{J}s.
```

The list includes a_{in}+20 and every further fixed exponent required by the stated logarithms, mergers, and powers of occurrence or cover sizes.

Lemma 21.4 (Absolute source transfer and deletion consistency). Use the finite choices and hypotheses above, including (21.11). Apply one blocking step before physical rescaling, with the same radii ϱ at input and output, and assume Θ ≤ ĝ^{2}. The chosen vacuum construction gives an exact polynomial representation with the following properties.

21.4. Proof of Lemma 21.4: integration and bulk source terms. The vacuum component decomposition is an exact identity of densities and therefore still holds with marker-polynomial coefficients. The new issue is how to sum the connected components carrying a source. Rooting the norm at one prescribed marker keeps the bound local to that insertion, with no sum over unrelated insertion sites.

Lemma 10.8 puts all its U arguments, indicator plaquettes, and neighboring stencils strictly inside the good domain. Remote eligibility requires the complete query at all these sites. When it fails, retain the original protected factor and the query, which joins the term to a required seed component. For a long or wrapping support, the query includes every indicator plaquette, coordinate, Gaussian and tag stencil generated by potential and marker arguments, as in (11.6); only the stated small-d_{M_{f}} case uses a common hull.

### 22. Exact reference normalization and joint source propagation

[October, p. 245](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=245)

To prescribe a field at a fixed reference level, we must choose a cutoff cylinder whose exact transfer has the desired curvature-polynomial coordinates there. The remainder travels with those coordinates. Bounding it in a cone makes the coordinate map invertible. The same construction lets us compare another insertion with a normalized one. When their coordinates match at a chosen terminal level, their signed difference decays toward coarser scales. Joint source estimates extend this comparison to expectations with other insertions present.

Lemma 22.2 (Exact reference normalization at a fixed placement). Fix the weight D_{∗}, its reference level m_{D_{∗}}, and a fine anchor with its blocking hierarchy. Let N ≥ m_{D_{∗}} and fix an admitted period R. For a bare coefficient vector c = ∑_{α}c_{α}e_{α} ∈ E_{D_{∗},ℂ}^{ref}, insert the unmasked physical cylinder

```text
(22.3)                          F_{c}^{N} = a_{N}^{−D_{∗}} (c_{0} + ∑_{α>0} t_{N}^{−l_{α}}c_{α}f_{α}) .
```

Transfer its complete source representation to m_{D_{∗}} and define

```text
𝖭_{N,R}(c) = 𝐜_{m_{D_{∗}}}(F_{c}^{N}).
```

The weight, reference level, stencil, and placement are fixed here and suppressed from the notation. The map 𝖭_{N,R} is an isomorphism on the real reference-coordinate space and on its complexification. It also induces an isomorphism on the nonunit quotient, with the unit transferred exactly.

This estimate applies to the combined signed representation. Its use for joint discrepancy markers below requires simultaneous initialization of those signed insertions and the common representations, placement, and alignment hypotheses of the several-source construction. □

### 23. Product grouping, reflection bounds, and limits

[October, p. 254](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=254)

As blocking brings nearby insertions together, the short-distance comparison requires their product to become a single source. We group the selected factors and any counterterm in the exact source representation. Reflection positivity then converts estimates for whole replicated arrays into local bounds on correlations, from which we can take limits at separated configurations.

Lemma 23.2 (Uniform bound in a reflection cell). Fix a family of physical cylinders O^{N} from §22.1, with maximal engineering weight D, reference levels m_{d}, and reference labels |v| ≤ 1. Fixed finite linear combinations with uniformly bounded coefficients and all symmetry images are allowed. For every ϵ > 0, after the additional delays below, a centered cylinder in the link-seam tiling of side 𝔰 = a_{m} satisfies

```text
(23.12)                            𝔷_{a_{m},N,R}(F_{center}) ≤ C_{ϵ,D}a_{m}^{−D−ϵ}
```

uniformly for m ≥ max_{d}m_{d}, for sufficiently fine N at each fixed side so that the literal microscopic supports fit, and uniformly in admitted R.

Between separated slabs the time gap enters a power of the transfer operator. This gives a holomorphic interpolation in the gap, whose size positivity bounds by the reflection-cell estimates above. Cauchy’s estimate then gives point convergence at configurations with a gap in every coordinate projection. The rescaled version will be needed for the weak comparison.

Convergence on each fixed mixed input along the actual trajectory uses the fixed-period strong convergence of both the vacuum and singleton inputs just proved; use the same summable-deviation subsequence and finite-list argument, including marked tails.

Lemma 23.4 (Generic point convergence). Fix a field family as above and a compact set of separated configurations on which every coordinate projection has a fixed positive gap. At fixed period, also exclude cyclic projection ties. Along the full cutoff sequence, the ordinary cutoff point moments converge uniformly on such compact sets at each fixed period. The resulting point moments then converge along the extracted period subsequence on generic compact sets in full space. The statement may be expressed by multilinear interpolation on local patches or by arbitrary lattice-site sequences approaching points in a patch.

### 24. Free curvature kernels for the weak Wilson comparison

[October, p. 271](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=271)

The weak comparison requires the free curvature kernel in the normalization of Part I, for a fixed finite configuration and all its reflected copies. In one flat step the fine covariance splits into the fluctuation at fixed coarse field and the contribution lifted from the coarse lattice. We identify these parts first, then compare the full kernel at separated points with the continuum Maxwell kernel.

Corollary 24.2 (Symmetry-compatible cuts of the conditional kernel). Under the hypotheses of Lemma 24.1, the cover representation of 𝖯_{j}^{cond} may be cut at displacement cM_{k−j}^{2}, or at the corresponding 𝔯-box size, with row and column error C_{L}e^{−c_{L}M_{k−j}^{2}}. The constants include the dependence on the fixed c > 0. Shortest paths may be attached to the retained cover terms, with their true lengths used in the cut. The cut may respect the ℌ transformations of type, orientation, and basepoint phase.

### 25. The weak comparison sequence

[October, p. 276](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=276)

We compare a fixed finite family of normalized Wilson observables with free curvature by following a further stretch of the same Euclidean construction at short distances. The stretch begins at a deep level k, with step j corresponding to level k − j. At k we remove the physical factors a_{k}^{D_{s}} and calibrate the finite curvature-jet coordinates. We then lower the threshold used to represent the density. An exact compensating identity preserves both the Wilson law and its represented normalization at this starting level. Each subsequent block kernel pushes the unnormalized density forward at the specified coupling, without further physical L^{D_{s}} factors on the markers. It is on this smaller-threshold representation that we obtain estimates for comparison with the free field.

Theorem 22.4 now gives (22.7) at level k, with the mass in (22.8) at most ĝ_{k}^{3}, in the original good masks and M_{k} cover and with the stated higher support reserves. After undoing a_{k}^{D_{s}} for each selected marker, the physical coefficient estimates use the radii

```text
(25.14)                            (ĝ_{k}^{b_{0}})/(𝔭_{k}^{init}ϖ^{e_{s}+1}),     𝔭_{k}^{init} = ϖ^{o(1)}.
```

This scalar is the initial radius cost; it includes 𝔎_{J_{k}} and the original fixed constants at the chosen delays. Retain the exact old vacuum law at this level, including its scalar, and continue to use its denominator normalization in expectations.

We need a smaller good-field region for comparison with the free polynomials. Re-express the level-k density with threshold τ_{0} and cover radius ℬ_{0}. A plaquette that fails the new threshold gives a strong negative action difference. This gain pays for regrouping the old forced terms and the corrections from changing their masks. The regrouping is exact and retains the complete source histories, vacuum scalar, and inserted Wilson expectations.

Use the level-k representation of §25.4 as the initial density and propagate it by the prescribed positive Wilson block kernel at the current coupling. Each level uses its original stationary and analytic data, but we estimate its terms on a smaller good-field region with a larger cover radius. We first verify vacuum stability in these norms. The source estimate can then propagate the values themselves, without a new canonical extraction after every step.

### 26. Source comparison in one reflection cell

[October, p. 293](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=293)

Fix one reflection cell I containing at most m_{∘} source markers. We compare the regular source coefficients on the propagated Wilson law with those of a Gaussian polynomial recursion. To compare them on the same good event, each polynomial must retain the field data and selection decisions required for its evaluation. The radii ϱ̂ in (25.15) measure coefficients restricted to this cell. The radii ϱ control the full compatible array of copies. Every other cell uses the corresponding placement on the same blocking hierarchy, so the one-cell comparison must preserve the array bounds of (25.24).

The comparison needs a coefficient bound that remains controlled along the whole stretch and a support rule that places each connected contribution on a common good set. We establish these in turn. All constants and o(1) terms in this subsection are uniform for the fixed admitted finite family, its allowed nonempty marker sets T, and 0 ≤ j ≤ b_{∗}, with the parameter choices made in the order of (25.3) and (25.5). Both the shortened and full-kernel versions of (26.1) have degree at most D_{t}|T|. Their coefficient ℓ^{1} norm, summed over every position and component of the output polynomial, is at most

```text
(26.2)                                 𝒵_{T} = ϖ^{∑_{s∈T} e_{s}+o(1)}.
```

For the coefficient estimate, use the following algebraic cumulant identity. Let 𝒢(λ) = ∑_{A≠∅}λ_{A}𝒢_{A} be a polynomial in the allowed markers, and let ℒ be a normalized linear functional on the polynomials involved, so that ℒ 1 = 1. Then

```text
(26.3)                [λ_{T}] log ℒ︁ e^{𝒢} = ℒ︁ 𝒢_{T} + ∑_{π⊢T} 𝔠_{ℒ︁}((𝒢_{A})_{A∈π}),
|π|≥2
𝔠_{ℒ︁}((F_{b})_{b∈B}) = ∑_{σ⊢B}(−1)^{|σ|−1}(|σ| − 1)! ∏_{C∈σ} ℒ︁ (∏_{b∈C} F_{b}) .
```

Since T is allowed, so is every subset occurring in its partitions. Expanding the finite exponential and logarithm in the marker algebra proves the identity without a positivity assumption. It therefore applies to the Wick functional even when the shortened covariance is not positive.

Lemma 26.1 (Comparison with the conditional law in one reflection cell). For every j ≤ b_{∗} and every allowed nonempty T in one reflection cell, the regular source coefficient F_{j}^{T} collected in (22.7) for the same propagated Wilson law has the form

```text
(26.4)     F_{j}^{T} = 𝟏_{𝒢_{Q_{j,T}}} 𝖶_{j}^{T} + R_{j,T},     ϱ̂^{T} ∑_{X} e^{Ad_{ℬ_{j}}(X)}‖R_{j,T,X}‖_{∞} ≤ ϖ^{−D_{t}+o(1)} + ϖ^{o(1)}g_{0}^{c}
```

where 𝖶_{j}^{T} is its covariant link-field evaluation and is omitted when no cube is assigned. The remainder R_{j,T} is a sum of terms R_{j,T,X} with their complete supports X. Each term retains its old and new masks, paths, selection data, and exclusion history, and is evaluated on its own good domain. Long remainder supports and the remainder supports described by the source construction as involving several reflection cells retain those complete supports; they are not shortened to Q_{j,T}. Every copy uses its specified source sites and symmetry placement. The regular and forced components retain their complete supremum and marker representations, with each path-dependent formula bounded on its own required positions.

Lemma 26.1 requires a comparison under one conditional law for all participating fluctuations and shared tags. First bound the residual terms. The principal terms can then be placed on a common good set in the complete density, where their guarded moments can be compared with the formal Wick recursion. Equation (26.8) gives the conditional coefficient for this comparison.

### 27. Free endpoints and corrected cutoff products

[October, p. 302](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=302)

At the intermediate endpoint we can evaluate all source polynomials in an occupied cell on a common good set. There their connected coefficients can be compared with Maxwell cumulants. Subtracting those cumulants from the complete marker polynomial produces corrected products whose one-cell bound is uniform in the number of reflected copies.

Lemma 27.1 (Free endpoint on the assigned good sets). On 𝒢_{Q_{I}} at the endpoint b_{∗} in placement A, the covariant source polynomials satisfy, uniformly for the prescribed allowed nonempty T ⊂ ℳ_{I},

```text
(27.1)                              sup_{𝒢_{Q_{I}}} |𝖶_{b_{∗}}^{T} − c_{T}^{0}| ≤ ϖ^{−1+o(1)}.
```

This includes an unassigned shortened coefficient, which is identically zero. The proof handles that case by the same shortened-to-full comparison and full endpoint calculation. In the one-source placement B,

```text
sup_{𝒢_{Q_{I}}} |𝖶_{b_{∗}}^{{s}}| ≤ ϖ^{δD_{s}+o(1)}.
```

The weak-distance exponent υ is chosen sufficiently large for the fixed family and δ, as specified in the parameter choices.

The endpoint comparison identifies the free cumulant to subtract in each cell. To estimate an actual cutoff expectation we must make this subtraction in the entire density, including configurations where the cell’s good event fails. The resulting cutoff cylinders have small nonempty coefficients throughout a compatible reflected array. This gives both the moment comparison and the bounds used to remove the exceptional placement strips.

At level h the lattice has n sites, one for each reflected copy in (23.9). Compare the full corrected numerator and its vacuum denominator by estimating their integrals separately. Only four global link integrals remain. Their contribution to the bound disappears after the nth root in the admitted volume limit.

### 28. Local fields detected by separated correlations

[October, p. 312](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=312)

Two local labels represent the same field in the ordered limits of §23.2 precisely when their difference vanishes against every allowed family of separated insertions. We approach this test from both sides. Wilson equation cylinders give exact null directions for the cutoff law. Calibrated reflected tests from the free theory distinguish the remaining directions. The resulting identification of the finite-dimensional quotients lets us compare successive weights and define distributional derivatives on the field classes.

The free comparison gives a concrete model of the directions that survive. We first describe its equation ideal in the finite jet space and then show that finitely many positive reflected tests distinguish every class in the quotient.

Lemma 28.1 (Finite positive detectors for the free quotient). For the continuum free Wick correlations with covariance (24.4), the labels null in all separated correlations are exactly I_{D}. There are finitely many smooth compact reflected two-point Gram tests, with disjoint positive and reflected supports, whose sum is positive definite on W_{≤D}^{0}.

Lemma 23.2.

### 29. Finite-cutoff field coordinates and derivative bounds

[October, p. 317](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=317)

At finite cutoff we can distinguish equation cylinders from physical field coordinates by testing them against separated insertions. We make that distinction at each blocking offset by solving a finite square system. Smooth detector tests then control the normalized lattice differences. All these estimates hold for the original Wilson law before either limit.

Translating an origin-normalized cylinder shifts its stencil relative to the coarse grid. The translated cylinder need not have the prescribed normalization on this new hierarchy. We therefore keep its blocking offset, the residue class of its cutoff site together with the induced ancestor and calibration convention. The decomposition below uses the actual position and the full stencil. We will need both for the local stress fluxes.

Corollary 29.4 (Separated kernels and their lattice differences). Fix a finite family of literal field prescriptions, a finite number of insertions, and a fixed finite order of normalized coordinate differences. Choose one strengthened schedule satisfying Theorem 19.1 and Theorem 29.2. Fix an admitted physical period R large enough for the finite-family demands through one order higher than the differences under consideration. Let G_{R}^{N} denote the corresponding Wilson correlation kernel on the cutoff grid, and let G_{R} be its full-sequence distributional limit from Theorem 19.1.

### 30. The local field quotient and differential system

[October, p. 326](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=326)

An equation cylinder is exactly null by Haar integration by parts, but its matched reference coordinates come from a finite-cutoff comparison. We must identify what happens to these coordinates in the limiting hierarchy of separated correlations. The comparison below shows that they account for the entire null space and allows differentiation to descend to local field classes.

At each required weight use the fixed smooth detectors constructed in Theorem 29.2. Their evaluation maps have a uniformly bounded left inverse on 𝒩_{D,N,R}^{⊥}, for every cutoff and period above independent finite-family thresholds. Passing to the chosen auxiliary projection limits gives a bounded left inverse on the physical quotient. The finite-cutoff estimate therefore does not require convergence of a determinant before it can be used. Inclusions and derivatives by matching.

### 31. The conserved stress tensor

[October, p. 329](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=329)

At weight four we look for a nonconstant symmetric tensor with the required signed-coordinate symmetry whose divergence vanishes. The differential system reduces this question to the kernel of a finite matrix and gives a unique line modulo the scalar tensor. We choose a representative and compare its weak coordinates with the Maxwell stress. The flux argument will fix its physical normalization.

Corollary 31.1 (The conserved stress line). Modulo δ_{μν}𝟏, the space of conserved symmetric real rank-two tensor families in W_{≤4} that are equivariant under ℌ is one-dimensional, with conservation D^{μ}T_{μν} = 0. Choose a fixed nonzero member T and subtract its scalar expectation. Along any sufficient weak scheme for this comparison, there are ξ_{k} > 0 and a subsequence such that the weak coordinates of ξ_{k}^{−1}r_{k}^{4}T converge to T^{0} or −T^{0}, where

```text
(31.1)                       T_{μν}^{0} =:(F_{μi}^{0}, F_{νi}^{0}): −1/4 δ_{μν} ∑_{a,b} :(F_{ab}^{0}, F_{ab}^{0}): .
```

The colons denote Wick products at the insertion. The color pairing is the invariant real inner product fixed in §7.1; repeated i and the displayed a, b are summed over the four coordinate directions. The joint weak kernel jets of these normalized combinations converge in the same chosen finite scheme.

### 32. Local stress fluxes

[October, p. 331](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=331)

Conservation allows us to move a shell between a central insertion and the exterior fields without changing its annular stress integral. To identify that integral with a local field at the center, we must evaluate products at the actual quadrature nodes, each with its own blocking offset. We use the offset decomposition there and match a single product cylinder whose literal copies enter the replicated estimates.

The local flux maps are now available for the reconstruction below, where total-charge normalization, continuous rotations, and vacuum selection are established. The local flux and rank arguments concern separated kernels; they do not establish contact identities or agreement with a Hamiltonian regularization.

### 33. Bounded approximation on a fixed grid

[October, p. 335](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=335)

To use positivity of ordinary functions in the Wilson integral, we need bounded real cutoff representatives of the fields. The approximation must control products in two translated clusters even as the distance between them grows. We obtain this control from the Wilson blocking and source estimates. Positivity of these bounded variables will later imply reflection invariance of the ground algebra.

Proof.

Theorem 22.4 therefore applies to the original arrays from N to k.

The original selection determines its merged family because coverage makes every nonzero complement meet an existing component. Conversely, expanding each merged component recovers both the original selection and its complement factors. If two expanded families had been incompatible, their retained supports would have overlapped. This bijection therefore preserves the full component sum with its hard exclusions and coverage conditions. Every attached component contains an original K component.

### 34. Holomorphic dependence on the coarse coupling

[October, p. 339](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=339)

To vary the coarse inverse coupling, first fix the blocking prescription from the hatted sequence with initial value β̄. This fixes the block lengths, masks, profile shapes, thresholds, tag rules, stationary path coefficients, and rules for combining coefficients. Use the same field reference coordinates, reference levels, and literal placement conventions throughout. As the target b = β_{0} varies, the exact output couplings and interactions vary with it. Each normalized block penalty uses its actual current coupling. We use the support, path, and common-label conventions of Theorem 19.1, allowing additional finite stage delays and a larger initial target.

Theorem 17.4). Bounded holomorphy gives also convergence in the complex parameter at each fixed level. Here and below, for bounded holomorphic functions into a Banach space on a fixed disk, pointwise convergence in norm on its real interval suffices for uniform convergence in norm on strict interiors: take weakly pairing scalar tests on differences of two late elements, choosing the norm-one test anew at a point of alleged failure. Scalar normal families on the differences with these varying tests have only zero compact sublimits by the real interval convergence; this excludes failure at any compact subset. Then Cauchy gives convergence with derivatives there.

## III. Relativistic reconstruction

### 35. Overview of Part III

[October, p. 346](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=346)

Part II constructed local fields through their Euclidean correlations. We now seek a Hilbert space on which these fields transform covariantly under translations and Lorentz transformations, commute at spacelike separation, and evolve unitarily with nonnegative energy. Selecting a vacuum must preserve every nonzero local field in the Euclidean construction.

Reflection positivity supplies the first ingredients of Osterwalder–Schrader reconstruction, a Hilbert space and a nonnegative generator of Euclidean time translations. Two properties needed to continue to real time still require proof. The lattice has only discrete rotation symmetry, and the bounds must remain useful as the imaginary time gaps close. The conserved stress tensor gives the missing rotation identities. Estimates on products of reflected insertions control the limit at real time. A commutative algebra of vacuum observables describes the possible phases. Each of its characters gives a relativistic theory with a unique vacuum and the same local field classes.

Reflection positivity holds along each of the four lattice axes. We can therefore treat any one of them as Euclidean time. The proof of rotation symmetry exploits the fact that the same stress correlation admits spectral estimates with respect to different choices of time.

The fluxes through the small shells act on finite-dimensional spaces of local fields. Their short-distance limits can be tested against free Maxwell correlations. The free tests distinguish the possible linear maps, identifying the translation flux with differentiation and the angular flux with the tensor rotation action. This also fixes the overall normalization of the stress tensor.

### 36. Local stress identities and the rotation theorem

[October, p. 348](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=348)

The Wilson hierarchy has signed coordinate permutations and reflection positivity in the coordinate hyperplanes. We seek a local criterion under which these discrete symmetries extend to continuous rotations. The extra information comes from the fluxes of a conserved stress tensor and a finite collection of short-distance comparisons with free Maxwell fields.

Throughout the rotation argument let W = ⋃_{d}W_{≤d} and S be the filtered real field system and hierarchy of Hypothesis 5.1, with the stated complexifications. Its separated correlations determine labels uniquely. The stress has an arbitrary fixed filtration degree d_{T}; in the Wilson application it has degree at most four. The local maps P_{a} and J_{ω} represent the annular fluxes, and the comparison maps 𝒰_{k,d} apply to each prescribed finite collection of labels and tests. The argument below derives the total Ward identities and continuous rotations from these local data.

Theorem 36.1 (Euclidean rotation theorem). Under Hypothesis 5.1, there is a nonzero real constant c such that P_{a} = cD_{a} throughout the hierarchy. The maps c^{−1}J_{ω} form a representation of 𝔰𝔬(4) that integrates to SO(4) and extends to an O(4) action on the fields with the prescribed ℌ action. With this label action, the entire hierarchy is Euclidean covariant. Averaging T/c with the compensating tensor action gives a tensorial stress whose translation and centered angular fluxes are respectively D_{a} and the resulting rotation Lie algebra action.

Choose one coordinate for Eu- clidean time. Reflection positivity represents displacements in that direction by a heat semigroup. Its spectral measure will bound stress correlations as functions of the time separation and the three transverse coordinates.

We need a Fourier test that extracts a positive spectral measure from a two-cluster correlation. Its value must be independent of how the correlation was extended across collisions, and its spectral kernel must suppress high energies. A single subtraction does both. We subtract a correction at higher frequencies whose first 2m moments match those of the original test. The resulting position-space time test vanishes to order 2m at zero. The ordering of the frequencies also makes every factor in the spectral kernel nonnegative.

### 37. Comparison between coordinate axes

[October, p. 353](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=353)

The Fourier distribution is the same whichever axis we call time. When the cluster lies in one time slice for two such axes and its reflection characters have opposite signs, testing the distribution in both directions gives an inequality between positive responses. Successive uses of this inequality replace low-frequency tests by high-frequency profiles, where we can use the spectral moment bounds.

Lemma 37.3 (Fixed-band estimates for stress pairs). Test a stress Fourier entry Ĉ_{T_{ab}T_{cd}} on a product of four smooth normalized profiles from the fixed families above. On one axis use a fixed compact band disjoint from zero; on the other three use compact absolute-frequency annuli of scales w_{j} ∈ [u, C], allowing fixed bands as well. The profiles may be signed and may select frequency branches. For every ε > 0, the absolute value of this distribution pairing is at most

```text
(37.3)                                        C_{ε}u^{−ε}.
```

### 38. The gain from stress conservation

[October, p. 358](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=358)

Comparing different time axes bounds the shear components of the stress. For the diagonal time component we need a stronger estimate. Conservation holds away from a collision, so in momentum space it leaves a polynomial ambiguity. Once we subtract its linear contact term, every remaining term has degree at least three. Those powers of momentum, together with positivity of a differentiated spectral response, give the stronger bound.

We first remove the linear contact contribution. This leaves a conservation remainder with precisely the momentum powers needed below. Write Ĉ_{ab,cd} = Ĉ_{T_{ab}T_{cd}}. With the extension chosen in §36.2, it is a ℌ-covariant real matrix distribution on real momentum, symmetric within each pair and under exchange of the pairs. For the last symmetry, a stress pair is even under full inversion, so pair exchange and the Fourier convention introduce no conjugation.

### 39. Ward identities on a coordinate line

[October, p. 362](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=362)

It remains to show that a large shell carries no angular flux when the insertions lie on a coordinate line. In momentum space we send the two frequencies in the rotation plane to zero at the same rate, with the other frequencies tending to zero faster. The stress estimates bound all but one mixed shear term. That term cancels exactly.

Theorem 39.1 (Vanishing outer moments for a collinear word). For every such B, all angular first moments vanish, while the zeroth moments proved here are those transverse to the line. Explicitly, for distinct axes a, b,

```text
(39.1)                               ∂_{p_{a}}Ĵ_{b}(0) − ∂_{p_{b}}Ĵ_{a}(0) = 0,
```

and Ĵ_{ν}(0) = 0 for every ν ≠ ℓ.

On bounded times, use the ordinary bounded correlation away from a compact spatial collision neighborhood and the finite-order extension bound inside it. The same time-test gain applies, and the preceding profile bound covers the required finite derivatives of the spatial inverse transforms. The subtracted low-energy cross measure has finite mass on bounded energy sets by matrix Cauchy– Schwarz, so its bounded-time contribution obeys the same estimate. This proves the remainder claim using exterior-time spectral decay and the stated spatial bounds.

### 40. Finite detection in the free Wick system

[October, p. 365](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=365)

To identify the interacting Ward maps we must know which maps the free Ward identities leave undetermined. A fixed finite family of invariant fields detects every free polynomial field. This reduces the kernel calculation at arbitrary weight to an explicit calculation at weights four and five. We work in the free spaces W_{≤d}^{0} of Hypothesis 5.1, using their real forms and complexifying when convenient. We may compute contractions with colored linear jets before restricting to color invariants.

The finite detection argument uses two facts about linear jets. Their reflected two-point form at separated points is positive definite, and contractions with a restricted family of partners span every jet space. Both facts can be read from the two transverse polarizations on the complex null cone.

Lemma 40.1 (Fixed detecting fields). There is a fixed finite family of color-invariant free labels, with weight bound independent of d, that detects every nonzero label in the free Wick quotient. Detection means that some separated correlation is nonzero when all its other entries are chosen from this family; the empty exterior word is allowed.

### 41. From collinear identities to Euclidean covariance

[October, p. 371](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=371)

We return to the interacting hierarchy S of Hypothesis 5.1. The free tests first identify its translation flux. The collinear angular identities imply a spectral cone bound for vectors created by a single insertion. This bound gives the local analyticity needed to extend the identities away from the line. Only after that extension do we derive the Lie algebra relations and integrate the rotation action.

Lemma 41.1 (Cone from collinear jets). For any axis i and any fixed finite collection of labels in a finite weight bound, its single-insertion matrix spectra are supported in

```text
(41.4)                                     E ≥ η_{cone}|q|
```

for some η_{cone} > 0 depending on the collection.

### 42. From reflection cells to bounded slab operators

[October, p. 375](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=375)

Repeated reflections bound a product of insertions by one-cell quantities, independently of how many cells carry reflected copies. We apply this chessboard inequality and the centered single-field bound of Hypothesis 5.4 to the Euclidean-covariant hierarchy S supplied by Theorem 36.1. For each fixed label family, including the transforms and derivatives required below, these bounds may hold only eventually in the ordered mesh and period limits at every sufficiently fine allowed fixed cell side. Their constants may depend on the family, but the normalized one-cell bound is independent of the number of reflected cells. The grid and corrected-detector hypotheses will enter the reflection and phase arguments. Write T for the normalized tensorial stress and ρ for the orthogonal O(4) label action.

### 43. Reflection invariance of the ground algebra

[October, p. 379](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=379)

Lemma 33.1 lets us test the ground algebra using positivity of the original Wilson measure. For a real grid cluster, positivity gives an inequality for the square of the difference between its ground operator and the ground operator of its reflection. This difference is anti-self-adjoint, so the inequality forces it to vanish.

Corollary 43.1 (Reflection invariance of the ground algebra). For every cluster polynomial A,

```text
M_{θA} = M_{A},     M_{gA} = M_{A}  (g ∈ O(4)),     MA̅ = M_{A}^{∗}.
```

### 44. Selection of a vacuum phase

[October, p. 380](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=380)

A character of the commutative ground algebra assigns a value to every cluster and hence gives all the correlations of one phase. We first show that every such evaluation preserves the field identities and the full quotient of local fields. Once the real-time fields have been constructed, Theorem 46.1 will also show that each character phase has a one-dimensional zero-energy space. Thus the choice of character is unrestricted.

### 45. The relativistic boundary

[October, p. 382](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=382)

Inserting fields between bounded slabs gives a function analytic in ordered complex times. We first take all imaginary time gaps to zero together to obtain tempered boundary distributions. Euclidean rotation identities then give Lorentz covariance and extend the continuation to the full forward tube.

The Euclidean rotation identities continue to

When every imaginary relative displacement has only a positive time component, with arbitrary real relative spacetime coordinates, ℱ_{tube} agrees with (45.1) by (45.3). The infinitesimal Lorentz identities hold inside the tube as well, by the Fourier representation or local holomorphic uniqueness from the ordered-time domain.

### 46. Locality and field realization

[October, p. 385](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=385)

Analytic continuation lets us exchange adjacent fields at spacelike separation. To prove positivity at real time, we realize the boundary word functional as a limit of inner products in the selected

In the reflection Hilbert space, long Euclidean time first identifies a unique ground direction for almost every character. To extend this conclusion to every character, we bound the spectral weight at small strictly positive energies uniformly over the character space. Positive energies may still accumulate at zero, and different characters may give different phases.

Corollary 46.2 (Weak irreducibility). In every character phase, the bounded weak commutant of the fields on the common word domain consists of scalar operators.

The single-insertion case of Lemma 42.1 supplies (44.3) in the reflection-positive space of the hierarchy S before phase selection. Since S has the covariance used in §45 and the locality proof, the same continuation and word-space construction give its ordered-time continuation, joint tempered boundary, covariance, spectrum, positivity, locality, and word fields. The one-dimensional vacuum assertion holds in every character phase by Theorem 46.1; it is not asserted for S.

So far we have proved clustering for compact tests supported away from collisions. The Osterwalder–Schrader test space also contains Schwartz functions whose support meets a collision set but whose derivatives of every order vanish there. To reach those tests we complete the corresponding vectors in the phase Hilbert space. The contraction bound controls the approximation uniformly in the distance between the clusters.

The Euclidean flux identities specify how the stress tensor acts on a real-time field. The precise conclusion is a local commutator on the common field domain for a charge smeared in both space and time. The argument also applies before selection of a phase and is independent of the dimension of the ground space.

### 47. Proof of the reconstruction criterion

[October, p. 398](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=398)

Corollary 46.2 gives weak irreducibility, and Proposition 46.4 gives the local real-time stress action. These inputs belong to one cutoff family with common labels, compatible aligned generic arrays, and the stated fixed-scale coefficient and point limits. This proves the continuum conclusions of the criterion. The running coupling and exact reference normalization are supplied by the Wilson application. □

### 48. Assembly on one Wilson construction

[October, p. 399](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=399)

All the estimates must hold on one sequence of lattices. Arrange their countably many requirements in increasing finite lists. At each stage impose the next list and retain it thereafter. The construction in §16.1 fixes the orders and kernel widths, the block size, the remaining coupling thresholds, and a sufficiently long interval at that stage. The dependencies of the individual estimates are specified below. Parts IV and V add their finite ultraviolet requirements to the same exhaustion. Wilson construction and reconstruction in Theorem 4.2. We first choose the schedule, then check that its Wilson measures and cylinder fields satisfy the five hypotheses of Theorem 5.7.

Lemma 33.1, include one approximation estimate for each label; the chessboard inequality then treats arbitrary fixed cluster polynomials.

The same reserves apply through the comparison sequence with re-expressed thresholds by (25.22), with (25.16) used once on passing to the new thresholds. Include the support unions and enlargements of every attachment and grouping, in particular the C_{∗} reserve of Lemma 23.1. In its large-Q_{i} case, include the separate 𝒥 amplification cost on every participating product marker. The old full-support propagation need not remain small after that halo enlargement. These choices provide working exponents, nondecreasing with the stages if needed, for the vacuum, source, and comparison procedures, with equally strong incoming vacuum data. Repeated threshold re-expression on a plateau therefore causes no accumulated loss of exponent. Block sizes, widths, and coupling thresholds. The order of choice is the one specified in §16.1: Choice Data on which it may depend Finite tests and orders The finite collection and its stated neighboring-stage requirements. Kernel widths, then L The preceding data, including the constants and widths for both transi-

```text
tions ending at the stage.
```

Fixed-L constants The chosen block size and the finite collection. Coupling thresholds All preceding finite constants and powers. Plateau length The thresholds and the finite comparison stretches assigned to the stage.

Lemma 16.2, including fixed-depth continuity through the preceding steps, produces the cutoff measures and the stated running inverse coupling. Lemma 22.2 gives the normalized primary insertions at every included weight, with their exact unit coordinate and placed reference readout. The reflection bounds of §23.2 give (23.10)–(23.12).

## IV. The operator product expansion

### 49. Overview of Part IV

[October, p. 404](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=404)

Consider several local fields placed close together, and measure their product using other fields farther away. At the larger distance, the cluster should look like a single local insertion, with successively finer corrections describing its internal structure. The operator product expansion makes this idea precise. It replaces the product by a sum of local fields at one point, with coefficients depending on the positions inside the cluster. Retaining fields of larger engineering weight gives a more accurate description.

The diagrams still require normalization conditions for the coupling and the fields. We impose these by prescribing a finite collection of correlations at separated positions at a reference scale. An interaction test fixes the coupling, while the remaining tests fix the normalization and mixing of the fields. Their linearizations in the free theory are nondegenerate, so the conditions can be solved near weak coupling.

Theorem 71.1 then gives agreement of separated correlations and OPE coefficients to every fixed perturbative order. Through order n, the error is o(g^{n}) for the fixed profiles of that theorem. By starting at a sufficiently high order, we also control the factors of the running coupling introduced when converting back to fixed physical fields.

We make the replacements from the smallest clusters outward. Each remainder must remain controlled in the presence of all the other replacements. The simultaneous signed source estimates provide this control while keeping every insertion on the same blocking hierarchy.

For several collisions, apply this construction recursively to the clusters. The nested and offset estimates control the subtractions when clusters meet and ensure that they use the same local field representatives. Sections 74 and 76 construct these two-field and multiple-collision extensions. The operator product expansion One coefficient prescription describes separated and nested products in the unselected hierarchy and every character phase. At each finite horizon, its remainder satisfies the power-logarithmic bounds above. The same coefficients define the prescribed Euclidean contact extensions, and their separated short-distance behavior agrees to every fixed order with the independently normalized position-space perturbative calculation.

### 50. Common OPE coefficients across character phases

[October, p. 406](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=406)

The coefficient prescription can be chosen in the unselected hierarchy. To use it in every character phase we need a norm bound on the discrepancy between the product and its local approximation, including the exterior insertions. The proposition uses this bound as a hypothesis. Theorem 68.1 establishes it for the Wilson hierarchy. The detector construction gives a single germ for all phases on the common admitted schedule.

Proposition 50.1 (Common coefficients from replicated errors). These inputs permit the same asymptotic separated OPE in all character phases including the unselected mixture, with truncation errors uniform in χ (and in its probability mixtures). More explicitly there are common translation-covariant coefficient representatives C^{a}[r](z) on a sufficiently small r-domain for each fixed compact geometry, symmetric under permutation of inputs and with the real O(4) covariances if the hierarchy hypotheses have them, such that for every horizon D

```text
(50.3)                                             |C^{a}[r](z)| ≤ C_{a,δ}r^{d_{a}−σ−δ},
(50.4)            sup_{χ} |S_{χ}([P_{r}(z) − ∑_{d_{a}≤D} C^{a}[r](z)O_{a}] E)| ≤ C_{D,δ,E}r^{D+1−σ−δ},
```

using a fixed homogeneous-complement basis O_{a} for the true filtered space (d_{a} the filtration weight in this basis), with the basis operators inserted at the product center. The same bounds work for normalized finite measures on the indicated compacts.

### 51. Gaussian covariance estimates for the OPE comparison

[October, p. 409](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=409)

The comparison with perturbation theory requires lattice-to-continuum errors smaller than every fixed power of the running coupling. At the intermediate observation mesh, inverse-distance estimates alone need not provide that accuracy. We obtain it by collapsing complete Gaussian diagrams to the bare Wilson lattice and estimating the resulting Fourier kernels. Both the Gaussian comparison and the first-order normalization of the physical coupling use these kernel bounds.

Lemma 51.1 (Clover covariance at fixed physical period). For x, y at lattice sites in physical coordinates, a^{−4}𝒯_{n}((x − y)/a) converges to the zero-mode-deleted Maxwell curvature covariance on the physical torus, uniformly on compact sets away from the periodized diagonal, with all fixed endpoint differences divided by the corresponding powers of a (the limits of these are the corresponding endpoint derivatives). In turn, as R → ∞ the continuum torus kernel converges locally smoothly away from the diagonal to

```text
(51.2)                                C(z) = (⋀^{2}(I − 2ẑẑ^{t}))/(π^{2}|z|^{4})
```

with colors suppressed.

Lemma 51.2. For example a bound replacing M^{−4} there by only M^{−4+δ} with fixed δ > 0 would leave an uncontrolled factor a_{N}^{−δ} when undoing the top scaling before N tends to infinity.

### 52. The Gaussian report at arbitrary fixed horizons

[October, p. 416](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=416)

We extend the Gaussian comparison to arbitrary fixed input and output horizons, including test-function derivatives, and control the residual down to the soft stop. Normal ordering and field mixing already matter at order zero. We therefore construct the change of coordinates to continuum Wick jets and identify the separated Gaussian OPE coefficients, with error smaller than every fixed power of the running coupling.

Theorem 52.1 (Gaussian horizon conversion, cover calculation). With the schedule enlarged for the fixed data as above, the cover report has the following scheme identification on removal of the top. Use any subsequential finite matrix limits at each k; equivalently the formula with the finite-N matrices below has the stated error in N → ∞ limsup at each sufficiently fine k. The operator difference

```text
(52.4)        R_{k,h,N}^{(0)}M_{k,b,j,N}^{h}(Ψ)[J_{k,h_{1}}^{N}, . . . , J_{k,h_{p}}^{N}] − (Z_{k,h}^{N})^{−1}𝒞︁_{≤h}^{0}[ρ; Ψ][Z_{k,h_{1}}^{N}, . . . , Z_{k,h_{p}}^{N}]
```

is flat in the reporting coupling, in this limsup sense. The estimate is uniform on families supported on the fixed separated compact with a sufficiently high fixed C^{D} norm at most one. Thus comparison to continuum separated Wick/BPHZ or dimensional-subtraction tree order, using the corresponding massless zero-coupling normal-ordered local labels, is possible for this model of the Gaussian coefficient on arbitrary finite horizons. No analogue at positive order or statement about convergence of the series follows.

The Gaussian calculation identifies the order-zero coefficient prescription. The interacting comparison also requires control of the error between the exact and formal calculations, developed in Sections 62–71. Under the hypothesis that the removed-regulator formal operation there at degree zero is given by the full unmasked conditional prescription of Section 52, with full Gaussian filters and addresses and the corresponding cover and soft-stop limits (or differences flat for the comparison here), Theorem 52.1 gives a tree-order conversion at the reporting scales for all finite horizons. The hypotheses for this implication include taking cover coefficient limits in the prescription, in particular any needed replacement of finite-period computations in the ordered extraction of the Wilson construction by such limits, including wrapping-jet conventions; use the removed-regulator free covariance G_{i}^{N} of Section 17 in this sense (at finite top its cover prescription, then increasing top). They also require identifying the formal degree-zero graph with the stated Gaussian operation, including any neglect of early histories, use of the intended soft return rather than a separately normalized conditioned reading, and the physical Gram readout defined in Section 52 after formal comparison.

### 53. First-order continuum normalization

[October, p. 434](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=434)

We compare the first-order Wilson amplitudes with a continuum position-space subtraction prescription. This calculation fixes the leading normalization of the physical coupling in Section 60. The theorem states its hypotheses on the lattice data and on-shell locality. The coupling calculation in that section and Theorem 71.1 verify these hypotheses for the normalized diagram arrays. We allow arbitrary fixed finite lists of separated gauge-invariant fields, with optional joint smooth smearing. At this order, the comparison concerns vacuum correlations, or identity output.

The lattice-to-continuum comparison in Theorem 53.1 depends on which local Taylor terms the continuum prescription subtracts. In each expression below, if some exterior lines attach in an actual diagram, they amount to polarization on free exterior potentials at the chosen local cluster, with the tensor bounds of Lemma 53.2 for separated configurations. We begin with the finite-dimensional contact calculation on continuum potential polynomial backgrounds as in that lemma.

To finish the theorem, assume as in Theorem 52.1 the usual free detection property used in the OPE comparison (positive definite reflected free Gram on each known on-shell Wick-label space through finite horizons, for a sum of smooth tests with positions in the allowed domain; by homogeneity and varying length in those tests one may put the reflection and positive half positions of the detecting system into the indicated large-separation domain). We include this finite-dimensional condition as a hypothesis in this criterion so as not to depend here on proving a reconstruction lemma about the continuum free space. Use a translation of the reflection origin in the tests when needed; covariance and the signed Euclidean tensor action in a coordinate-plane reflection are as for Theorem 52.1.

### 54. A separated first-order interaction detector

[October, p. 446](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=446)

We compute a separated three-point amplitude whose first-order coefficient is nonzero and is unchanged by first-order redefinitions of the free field basis. This provides the coupling normalization in Section 60. A distant probe in the continuum calculation shows that a nonzero smooth test can be chosen on a fixed compact set of separated configurations. No large-distance limit of the interacting theory is required.

Let C_{i}^{±,a}(A) = 1/2 (e_{i}^{±})_{μν}f^{abc}A_{μ}^{b}A_{ν}^{c} (full index summation), so classical covariant completion at this order means F_{i}^{±,a} ↦ F_{i}^{±,a}+gC_{i}^{±,a}. For just this triangle we can use the following simpler rules instead of the Taylor prescription: • replace each mark in turn by this classical completion to order one, using its open Wick-symbol term of highest slot number; • take also negative integration of the cubic V_{3}, contracting in this triangle with the stated distributional two-point rules (including (54.3)), with no Taylor subtractions overall. We may replace the integrated cubic in this rule by 2 ∑ F_{i}^{−,a}C_{i}^{−,a}(A).

Consequently the nonzero coefficient of 𝒯 in the interacting first-order calculation cannot be produced by a first-order field-basis change. Section 60 uses this coefficient to normalize the position coupling, and Theorem 71.1 proves that the same normalization applies to the exact Wilson correlations.

### 55. Nondegenerate position-normalization conditions in the free limit

[October, p. 450](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=450)

We establish a nondegeneracy theorem for the Maxwell Wick algebra that will be used to fix field normalization by separated correlations. Two families of gauge-invariant local fields may have perturbative expansions that agree only after a coupling-dependent linear change of basis. Reflected free Gram forms control changes that lower the engineering grade, but can leave an antisymmetric ambiguity within a grade. Higher correlations remove this ambiguity only if their infinitesimal stabilizer is trivial. The theorem below proves that triviality and supplies a finite set of nondegenerate normalization tests through each fixed horizon. Its setting is the physical, on-shell curvature Wick space with the stated reality and reflection symmetries.

The explicit free Wick diagrams are rational functions of the Euclidean positions. Continuing them to light-cone poles lets us isolate the color contractions of the Wick tensors, with independent spacetime tests in every slot. This continuation of free diagrams requires no reconstruction of observable-net automorphisms.

### 56. Unconditioning the scalar formal reports with an infrared regulator

[October, p. 455](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=455)

The comparison with conventional lattice perturbation theory first requires control of infrared modes. Repeated zero-momentum two-point subgraphs can make individual unsoftened diagrams infrared divergent. Even the powers contributed by lattice tadpoles need not obey continuum infrared power counting term by term. A valid comparison must preserve the relevant gauge cancellations and resummations. On a finite torus it must also account for harmonic gluon modes. We use a finite orbifold infrared regulator that preserves gauge and signed-coordinate transformations, has no harmonic one-forms, and can be removed when comparing normalized, separated source diagrams with the bulk conditional prescription. This section compares formal coefficients; Sections 62–71 provide the comparison with the exact Wilson hierarchy.

From now on estimates on polynomial series (at most order p) mean bounds for all their coefficients, with a maximum or their finite sum as preferred. Field ranks throughout the following lemma can be any fixed finite ranks needed at order p; for example if the initial sources have rank at most r_{∗} + e at order e, then connected marked transfer retains such a bound (an additional interaction vertex attaches by at least one pairing in a spanning tree and can add at most its own degree to this count). We use only global-color-scalar, locally gauge-invariant series as evaluated sources. In particular gauge invariance through p of one such series on a lattice means its Ward equations through this order hold for arbitrary site parameters of the cover (periodic equivariant ones on the quotient), with the rescaled transformation as in (56.6), including the contributions from its own lower-order coefficients. It’s enough that inputs with test variables are invariant for each fixed test. All sums in the Ward identity on the cover can be tested on bounded arguments and generators; the moment bounds justify all regroupings and also use of bounded polynomial growth up to the orders in those moments.

### 57. Stable formal single-mark estimates

[October, p. 468](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=468)

We prove the single-mark formal estimates assumed in Section 56, together with a matching lemma that supplies its residual condition (56.17). The argument uses the bulk formal vacuum, coupling and quadratic bounds stated there. Its conclusions control the one-mark coefficient graph used in the comparison. Strengthen the pre-block constants and the structural caps ℒ for the finite demands of this proof.

In particular (57.5) supplies the hypothesis for (56.18). These formal estimates at positive order do not require a covariance splitting statement for interacting expectation or a representation norm on gas activities. Their use for the actual Wilson theory is the separate represented-density comparison developed in Sections 62–70 and assembled in Section 71.

### 58. Comparison of formal field spaces on one regulator

[October, p. 473](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=473)

We compare two formal field constructions on the same regulator and fix their relative normalization by separated position tests. The inputs are Theorem 55.1 and the estimates of Sections 56–57. Equation and test-derivative directions must be removed before field mixing is estimated. Within a fixed engineering grade, orthogonalization alone need not fix the orientation of the field basis.

Theorem 58.1 (Finite regulator position criterion). Under the stated hypotheses, the arrays using procedure-1 pivots as fields and those with procedure-2 pivots as fields differ, through the stipulated formal orders at common coupling, just by a real ℌ-intertwining, filtration- and unit-preserving change of frame with identity leading term and coefficients polynomial in ℒ , up to errors of order ϵ^{ζ}ℒ^{C}. Applying the same nested position-space normalization conditions of Section 55 removes this frame change, giving equality at the same type of accuracy. Moreover one may define the same position-normalized coefficients directly from top Wilson diagram rules, starting with just the pure on-shell bare columns with top Wick subtraction (W_{N,n}^{−1}ι_{n}e_{d} at horizon n, with engineering scaling as in (56.11)); no procedure-specific positive-order terms in these bare columns are required. Those position-normalized arrays again agree within such errors (at the same formal coupling variable). This starting rule and the position conditions are independent of block filters. This is prior to fixing a common position convention also on the coupling itself.

### 59. Bulk perturbative supplies and fixed-order UV tail control

[October, p. 480](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=480)

We prove quantitative ultraviolet convergence of the formal bulk coefficients used in Sections 56– 58. The rate is needed when the finite top cutoff depends on the reporting scale. This concerns coefficients of the specified cover operations; it does not interchange the actual Yang–Mills continuum limit with coupling derivatives. The quadratic inputs remain those of Parts I–III and Section 52.

Lemma 59.1. Under the quadratic prescriptions, the bulk formal vacuum coefficients and adjacent coupling resets used above have every fixed moment bounded by Cy_{i}^{C} (with couplings at their own mesh), uniformly in the preceding depth. Between cutoffs N′ ≥ N with the same hierarchy, the difference of those coefficients at i ≤ N is bounded by

```text
(59.4)                                      Cy_{i}^{C}M_{i,N}^{−c_{p}}
```

in each such moment, for some c_{p} > 0 after possibly decreasing the exponent for the fixed demands. Expressing on a window containing reference k all ratios g_{i}/g_{k} by the formal reset adds at most fixed powers of 1 + Z + |s_{i} − s_{k}|, and their differences between these cutoffs are bounded by

```text
(59.5)                            Cy_{i}^{C}M_{max(i,k),N}^{−c_{p}},     i, k ≤ N.
```

Proposition 59.2. Under the strengthened quadratic and formal schedule hypotheses in this section, the full-alphabet formal product reports have bounds, including all their stipulated coefficients, polynomial in Z and log λ_{j}, and have UV limits with regulator differences

```text
(59.8)                ‖M_{k,b,j,N}^{h} − M_{k,b,j,N′}^{h}‖ ≤ CZ^{C}(a_{N}/a_{k})^{ξ_{p}},     N′ ≥ N,
```

for some fixed ξ_{p} > 0. Here the input master vectors at k are identical (keep their linear norms as multiplicative factors), or one uses the finite pivot maps at each cutoff with common coefficients on those pivot labels. In particular the coefficients in the full ultraviolet limit differ to the same accuracy from using the finite top N; any subsequences in the formal supplies yield this same answer. These estimates are for the formal coefficients only, measured in the indicated common variable.

In particular the position-normalization frame operation of Theorem 58.1, including when started at the bare regulator with just the W_{N}-subtracted columns and no specific filter corrections, produces a convergent continuum correlation array order by order after expressing consistently in the auxiliary g_{0}. Changing that coupling convention remains separate. Moreover this result uses a fixed block factor chosen sufficiently large for all the listed requirements (and a fixed sufficiently high smoothing index); by itself it does not assert that a single fixed-block choice suffices for unbounded horizons or orders. Nor have we here identified all its formal coefficients with continuum integrals in a regulator-free conventional scheme.

### 60. A position scheme and continuity in the measuring scale in perturbation theory

[October, p. 489](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=489)

We now fix a common position-space coupling and prove continuity in the measuring scale for the formal correlation predictions. We work with lattice perturbation diagrams on separated supports and the even orbifold infrared regulator. These position conditions concern only separated measurements. Keep fixed positive separation in scaled units and every additional finite derivative order needed on tests and projectors. The diagram prescription is independent of the actual hierarchy’s variable blocking filters. Operator-product coefficients require the further far-probe argument of Section 61. The hypotheses and admitted data remain those of Sections 56–59.

From the limiting auxiliary array G^{∗} of Remark 59.3, solve (58.7) coefficientwise and reexpress in its own g_{X}, defined above, which is a well-defined power series inversion by (60.1). Denote the resulting limiting array by 𝐆^{X}. At the finite Wilson PT regulators along the corresponding spacings (fixed odd block factor L with constant admissible smoothing), we may calculate this limit using the following X-space scheme: (1) use the top Feynman rules of Section 56 (gauge, action, and invariant-operator stencil vertices, including link measure and gauge determinant, normalized by the common vacuum integral) at top spacings L^{−n}, with the compatible even period and center averaging as in Remark 59.3;

### 61. Extraction using far Euclidean probes

[October, p. 495](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=495)

We extend the formal comparison from correlation functions to positive output horizons. First we make an engineering-grade homogeneous, mass-independent change of scheme. We then use distant Euclidean probes to recover the output coefficients and compare the moving-schedule reports with those coefficients. The hypotheses remain those of the preceding formal results.

The far estimate controls the measured error. To turn this into an error on the continuum physical coefficients, we still need a far-probe matrix of full rank with a controlled inverse. Fix a constant auxiliary block hierarchy as in Remark 59.3, first measuring length at its level zero (the hypotheses on its quadratic supplies can use those of Parts I–III with the same indices at every step). Its renormalized diagram limits in this subsection use the Ǧ convention preceding Lemma 61.1.

This is the perturbative scheme comparison. It includes all channels through the indicated finite order and output and input horizons, with coefficientwise flat errors and polynomial-Λ_{k} costs elsewhere. It retains the specified lattice histories and order resets on the left. The right side can be calculated in the scale-homogeneous X-space lattice perturbation scheme, in the continuum limit of the separated Euclidean diagrams with the stated subtraction and IR choices. In particular these are not prescriptions to compute the coefficient using the actual variable-filter geometry; the fixed lattice perturbative normalization rules and their continuum limit were given in Sections 58–60. We haven’t computed a conversion to modified minimal subtraction or proved a result for elementary gauge or ghost operator insertions. The scheme here requires working on gauge-invariant separated observables only.

### 62. Canonical projections after re-expression of marked densities

[October, p. 506](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=506)

We now compare actual marked densities with their perturbative representations. This requires a projection that survives the exact re-expression operations used in higher-order Taylor comparisons. Such operations can enlarge supports, move indicators together with their companions, sum aligned paths, or replace invariant tensors by fresh path completions. They preserve the evaluated density but need not preserve its original labelled vector. A contraction estimate on labelled representatives therefore cannot be applied directly to a difference that is small only after re-expression. The wrapping rule in the canonical projection of Section 3.3 creates a related issue at finite period. We resolve these representation questions by defining a projection on the density germ and proving the corresponding graph and contraction estimates.

### 63. Re-expressing marked densities for the local comparison

[October, p. 510](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=510)

We prove the local estimates needed to compare represented marked densities with their formal expansions to every fixed order. The inputs are the component estimates of Part I, together with the source estimates of Part II. We first control exact changes of masks and supports, then render the analytic coefficient packets as real densities, and finally compare a single step and iterate its unmarked part. This supplies the representation estimates used in Sections 64–71.

Lemma 63.1 (Local comparison on the represented densities). Use the unmarked Wilson base and prescribed cubic/quartic/loop terms at the incoming step, the zero-field scalar, and arbitrary inherited vacuum K satisfying the construction’s strong hit estimates (or the indicated weaker stage with the reserves for the step). The regular remainder of the vacuum besides those prescribed terms can be any sum of rendered analytic extra packets from the formal trajectory through order p, with the preceding bounds and start order three. It can also contain an unknown smooth remainder e in the Wilson class with

```text
‖e‖ ≤ Cg^{p+1−η}
```

after rendering (p ≥ 2, 0 < η < 1/2 fixed; for an iterative application preserve the same order with step-local polynomial and admitted-envelope slack). A finite-period calibration may add a term e_{i}^{♮}, for example a change in the coefficient of the masked base action. Its regular norm and its supremum on the full group, including the clipping terms, must be bounded by a number δ_{i}^{cal} satisfying

```text
0 ≤ δ_{i}^{cal} ≤ C_{J}t_{i}^{−C}(n_{i}^{−1} + e^{−cn_{i}/M_{i}}).
```

Gaussian integration. More explicitly, in the proof of Lemma 16.1 the surviving short regular terms use the analytic germs of Wilson, base and lower prescriptions on the common good hull after the displayed row cancellation to orders three and four, with longer path tails bounded exponentially. All the holonomies are analytic with that same fixed-order hull control to any stipulated finite Taylor order; the unmasked difference from the stipulated formal top supply is now zero through that order in ordinary potential jets up to the exponential path-cut errors. Use exactly the same conversion proof just given and compensate masks against the already available forced startup gas (the construction’s exponential in number of flagged sites includes the strong reserve there). The initial numerical regular error therefore has size at most p_{i}^{geo}g_{N}^{p+1}, with constants and Hessians normalized as needed (rank-two affine extraction of the residual is permitted). The leading kinetic coefficient at the Wilson cutoff already has its prescribed value. Any finite-period calibration needed in this representation obeys the bound below.

### 64. Propagation of the actual-to-formal comparison

[October, p. 528](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=528)

We propagate the signed discrepancies in the actual-to-formal comparison, using the exact changes of representation from Section 63. The local and one-step estimates of that section are hypotheses here. The proof first compares one-mark graphs, then carries product sources to capture, and finally uses replication estimates to identify their limiting physical fields. Work on sufficiently advanced tail levels for a fixed finite perturbative request, registering all needed norms before the block and coupling choices.

Use the common actual vacuum densities and fixed block couplings on each finite cutoff trajectory. Above the request tail scale, for each admissible torus use their reclosed representations of Section 63, to a sufficiently high order. For formal one-mark comparison through order p, for example, use vacuum order at least p + 4; then each actual adjacent reset ratio g_{i−1}/g_{i} is determined by the formal kinetic prescription through order p with error at most C_{δ}g_{i}^{p+1−δ} at any stipulated smaller δ > 0. The prescribed r-arrays and all linear and conditional choices remain those of the original step. Keep also one copy of the original Wilson vacuum representation throughout when that low-order construction is needed for a fixed physical reference. Both give exactly the same 𝒰_{i}^{♮} on one-mark physical densities, with the same coupling used in the kernel. Their representation norms or spaces of allowed E, K need not be identified.

We now pass the representedsource estimates to the physical hierarchy. To reach the character phases we carry the complete replication bounds through the common ordered limits. We take the construction’s field hierarchy construction and its uniform complete cell and limiting estimates (and the corresponding estimates on the rank-preserving phase, where in use, via its ground-compression argument) as inputs at this step. Again register every fixed finite derivative, test and norm demand in advance, picking fixed representatives with their exact stencil and path conventions. We state where the preceding extensions of Parts I–III estimates are used.

### 65. Ultraviolet asymptotics on fixed physical fields

[October, p. 542](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=542)

We now interpret the position-scheme comparison on fixed physical field labels. We need to control the growth of field normalization from a fixed reference scale to the ultraviolet. An arbitrary exp(o(s_{m})) loss in this transport could overwhelm an error bounded only by powers of the running coupling. We must also identify the physical rotations and stress; Gram positivity of position data alone does not determine them. We prove these statements assuming that the continuum and RG hypotheses of Parts I–III and the represented physical product comparison described above (in particular (64.9) with its perturbative comparison on the filtration pivots) are all in force. Section 71 verifies these inputs for the Wilson hierarchy. Use smooth separated test functions at positive separations unless specified; normalization scales are positive real length inverses tending to infinity. For convenience write O(g^{∞}) in an asymptotic comparison to mean a function/discrepancy smaller than every prescribed coupling power eventually (not a uniform statement in the number of powers); when comparing a family to a formal series to all orders, the analogous notation will mean its full asymptotic expansion, with any finite number of additional powers supplied on computing additional terms. We use real filtration-compatible changes of frame throughout, fixing the unit.

We first test the leading term of the scale generator. The test allows a further real, grade-preserving change of frame with leading term the identity. For the scale generator b̌(g) in Section 61, one has

```text
(65.1)                                    b̌(g) = O(g^{2}).
```

### 66. The leading trace coefficient

[October, p. 551](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=551)

We calculate the leading trace coefficient of the translation-normalized stress in the prescribed scheme. This coefficient tests the coupling and stress normalizations together. Conservation of the spin-two part leaves it undetermined. We identify the trace as a local field through its separated gauge-invariant correlations, using the formal and physical comparison and Ward identities of Sections 60–65.

Proposition 66.1 (Check by integrated insertion). In the aligned homogeneous X convention with these choices, within (65.9), one has

```text
4d(g) = −2b_{0}g^{2} + O(g^{4}),     b_{0} = (11C_{A})/(48π^{2}).
```

Here d(g) denotes its formal series, and unit changes, including choices in vacuum centering, are not measured. Thus with the localized translation Ward normalization this gives tr T^{E} = −2b_{0}g^{2}S+O(g^{4}) in the measuring variables at short distances (as an operator coefficient on the indicated frame; conditional in the actual application). It also gives the same coefficient for the Minkowski trace in the continuation convention of Section 46.7.

The extra action insertion must be integrated through its singularities at the other fields. A pointwise comparison at positive separation controls only the portion of the integral away from these collisions. We therefore differentiate on the finite regulator and project out the finite-dimensional freedom of local field normalization before taking any ultraviolet or collision limits. This derives the comparison without assuming the quantum action principle or a continuum scheme conversion for action insertions.

Lemma 66.2 (The two cutoff regions in (66.4)). Through formal order one, the contributions not included in the fixed-region comparison, after applying Π_{N}, tend to zero in the limsup sense as n → ∞ and then the two collars (inner δ and exterior reciprocal-radius R^{−1}) tend to zero. Use profiles fixed on the list in (66.1) and δ, R along dyadic sequences.

### 67. Point kernels from tested asymptotic predictions

[October, p. 561](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=561)

The preceding perturbative comparisons use smooth position tests. As a smooth test approaches a delta function, its derivative norms grow. The tested error bound alone therefore need not pass to point kernels. We instead combine the tested expansions with analyticity of the exact Euclidean hierarchy. The argument retains fixed perturbative orders and does not require pointwise cutoff fields at coordinate-plane ties.

Lemma 67.1. Suppose F(u, x) has distributional asymptotic series ∑_{j≥0}λ^{j}F_{j}(x) on the box with the following uniform profile-order property. For each fixed P and compact box in ℬ, the test bound on the error to order P is C_{P}λ^{P+ϑ} for some fixed ϑ > 0, on product tests supported in the compact, in a profile order at most D independent of P (i.e. multiplying by the product of their C^{D} norms is allowed; it suffices to take products of one-variable tests in all d variables). Suppose also that for some finite m, j_{∗}, on each compact subbox F extends holomorphically to a complex neighborhood of width c_{1}λ^{m} and is bounded there by exp(C_{1}λ^{−j_{∗}}), with constants depending on the subbox but exponents fixed. Then every F_{j} is smooth and the complete asymptotic expansion also holds in C^{∞} on compact subboxes (so with error to any prescribed power after sufficiently high truncation and with the same coefficients).

Proposition 67.2. On these hypotheses, (65.2) and the fixed-label converted predictions via (65.7) (at separated Euclidean shapes) hold as smooth point-kernel estimates on the shape, with any fixed number of shape derivatives. The limiting position-scheme coefficients of the correlations are real analytic on that separated domain; one may even obtain the asymptotic comparison of the position-frame correlation hierarchy on a sufficiently small fixed complex neighborhood of each such shape. Also the OPE statement (65.8) and its fixed-label conversion can be read as pointwise shape-kernel predictions through every fixed finite input/output horizon, with any fixed number of shape derivatives for the choice of exact OPE coefficient representative described below. This proposition doesn’t assert a Lorentzian collision limit or convergence after moving scaled points an arbitrary distance through the relativistic tube.

A fixed complex neighborhood. Here is the stated further analyticity consequence. For (65.2), work near any real separated shape as just above, removing common translations and choosing a small real shape neighborhood. In each of four linearly independent Euclidean directions very close to the chosen time direction (within fixed margins), the time order of the labels can still be taken the same and all gaps in scaled units are bounded below by a fixed constant. For each of those choices additionally take each of the consecutive relative gap variations on the shape, i.e. translate all the positions of the corresponding suffix equally in the chosen time direction. These directions form linear relative coordinates. We claim one can vary the correlation in any one of them in a fixed small complex disk with uniform boundedness, starting at any real point of the smaller neighborhood. Rotate that direction to Euclidean time. Vary just the indicated gap. By the semigroup continuation, slice the word in this gap and pad each side with a small fixed positive fraction of the gap, leaving still a time gap of at least c/μ in physical units. Complex shift in the indicated disk, multiplied by 1/μ, therefore only varies the intervening heat parameter with strictly positive real part, whose operator is a contraction. Cauchy–Schwarz therefore bounds the absolute value of the correlation by the product of the reflection norms of the two padded clusters. Those squared norms are real Euclidean correlations of fixed arities (at most twice the original arity) on compactly separated scaled shapes. Rotation of the internal labels and reflection and conjugation in the continuation cost bounded matrices on the moving frames by the infinitesimal rotation estimates of Section 65 and bounded group operations (or use already aligned exact frames). The pointwise comparison just proved therefore bounds those norms uniformly. Padding and translation placements here can equivalently use (45.1) at pure imaginary times within each subcluster, where it is exactly the positive-time cluster pairing. No bound on the operator norm of a middle slab at this scale is invoked.

### 68. The nonperturbative separated OPE from the Wilson construction

[October, p. 565](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=565)

The exact source, fusion and detector estimates give the nonperturbative product bound (50.2). This section proves that bound directly from the Wilson construction, without a high-order analytic expansion of the reclosed densities. A finite-scale matched primary may depend on the exterior comparison. We keep the detector list fixed while allowing the auxiliary match to vary with the additional exteriors. Applying the fixed detectors to the unselected product gives a common prescription for the physical coefficients. The auxiliary matches bound its error for the allowed exteriors.

Use the real source, lattice, and hierarchy data of Parts I–III, with one admissible periodic schedule and its strengthening by further finite demands as necessary. As inputs from that foundation here take its actual Wilson trajectory, physical basis and kernel construction up to the unselected hierarchy (including its generic cutoff point passage), the graded field and compressed phase data in Theorem 30.1 and Section 44 (retaining local field identifications and invariance), as well as the replica, fusion and detector estimates of Parts I–III: • cone and exact reference normalization (22.4), complete physical matching and decaying discrepancies (22.6), and complete source propagation including the mixed and simultaneous initialization bounds (22.14)–(22.15), complete grouping with halo and its matched discrepancy arrays at Section 23.1, and full-array reflection bounds (23.10)–(23.15), including fits and seam/placement conditions as specified in those results. We can require the stronger margins and support powers at adjacent stages as usual. We use in particular the estimates on any number of copies with given compatible seams, not a product-measure rule for normalized expectations; • the varying-offset preparation in Lemma 29.1, including the Haar equation identity and its stencils and budgets (and Theorem 30.1 and its detector absorption argument on the continuum quotient), and the use of these estimates with the stronger halo costs in the fusion proof in Section 32.1. We treat all these estimates from the Wilson construction as inputs in this section. The finite-cutoff detector absorption used below has the uniform cutoff and period bounds of Theorem 29.2. Periods, reference levels, support gates and geometries in this comparison still have to be admitted; in particular no coordinate ties are used in the pointwise cutoff limit. As in Parts I–III, write s_{k} = log(1/a_{k}), and the subexponential allowances e^{o(s_{k})} for quantities bounded by C_{δ}e^{δs_{k}} for every fixed δ > 0 on any given finite scale and label demand, with the usual delays and plateau schedule of Section 48.

Theorem 68.1. On these data there is the exact separated, fixed-truncation OPE (50.3)–(50.4) in the same physical filtration through any finite output degree, valid simultaneously in the unselected hierarchy and all its character phases.

Use the construction’s grouping on the complete product now as a weight-h source.

This yields the grouped-source matching estimate at every fixed k(r) eventually in cutoff and period.

This proves the filtered matching bound on these data.

### 69. Exact spatial comparison for the perturbative interface

[October, p. 570](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=570)

The spatial argument in Sections 64 and 64.3 identifies the exact RG report with the intrinsic physical OPE and controls its error after applying the physical inverses. The proof uses the exact source and replicated-array estimates. It does not assume an all-order density re-expression. Section 70 combines this spatial estimate with the additional analytic and formal inputs needed for the perturbative comparison.

Theorem 69.1 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

Theorem 22.4: the output cover support of a term with q ≥ 2 distinct roots spans those separated u regions (also with multiple alternatives for one slot there is at most one per copy slot in a nonzero term), hence has a traversal gain exp[−cqM_{i−1}]. Keep any fixed support reserves needed for the next such step. This closes the small-radius joint-propagation mixed norm to u jointly. • At u the full cell replication uses at most a fixed number of compact-root options per physical cell (the u mesh, 𝔰 and the number of tests in that cell are fixed). Undo final radii only on those marks being selected, apply the normalized test maps on these compact address sets and finally sum root alternatives there, with physical factors a_{u}^{4−h_{s}} and the given measuring factors. Use the stop estimate (22.15), whose product proof applies verbatim with these test costs. After taking the R-array replication root the per-site factor is fixed (O_{m}(1) at this step), and the per-selected-copy factors stay fixed as R varies. Chessboard then gives the claimed boundedness of each such tested top cylinder in a matching cell with any further separated insertions, by splitting the integral into the slots’ compact locations with margins and using the same estimate per slot. Reflection and translation fits for smooth compact tests require no cutoff stencil growth except the fixed top label halo about each sample; centers can be assigned at their actual locations inside the required seam cells as long as their supports fit with the needed margins. Applying this estimate to all translated tests which so fit doesn’t require hierarchy compatibility of their center location: include as above the entire u-preimage neighborhood of each such test, with sufficiently wide but fixed separation of choices across reflected cells, leaving the test pull as the actual shifted evaluation at those roots. The top coefficient vector at m is the same at every position. Seams for this calculation must themselves induce admissible hierarchical symmetry and translation copies of these master columns; those just specified through depth u do, so all reflecting coefficient transforms and preimage sets agree exactly. To test with multiple cells in one configuration use those same seams as needed for the chessboard factors (they can be chosen from the a_{u} grid after taking u sufficiently deep, with fixed relative margins). These observations apply to the fused array below also. • Now replace each test derivative at top with its finite-difference representative exact through a fixed Taylor degree A > h, and sum by parts. On compact physical tests with those derivatives the replacement error is O(a_{N}^{A+1−h}e^{o(s_{N})}) in full-group sup norm by the top budget, and vanishes also in separated moments with any number of copies by the same cell argument. The resulting top stencil summed against the untranslated test is literal with its full estimated budget: it is just a_{m}^{h}a_{N}^{−h} times the finite linear combination of the stencil translates, with coefficients within the inverse-string and top goods and full-group bounds. It fits in a fixed top halo. Apply the consequence of Theorem 30.1 described in Section 64.3 and checked on planes at the end of the proof of Theorem 68.1: this uses ordinary detector and equation/Haar matching on literal stencils with that budget, the equation error times 1 + ‖v_{⊥}‖ from the presentation, and absorption in fixed physical detectors. The requisite bounded detector values can be taken from smooth tests. More explicitly, the comparison with the common physical match at the fixed reference follows from (22.6) and (23.15) applied to this literal cylinder, with bracketing of its literal and orientation translates permitted here; its equation comparison is exactly the array error (30.3) with this presentation and the perpendicular top match added. Choose smooth separated detecting tests with those bounded values from the previous bullet. Such detectors for the origin reference can use a compact center smearing and the same translation on the exterior, by translation invariance; the lattice error in using exact translates vs the smooth profiles there vanishes with N from the smooth convergence of those profile-function tests and the uniform test-family bounds. The left inverse is fixed in the continuum and bounded also on the finite-regulator physical complement for those tests by the detector convergence and rank. The finite-cutoff detector absorption used here is recorded explicitly in Theorem 29.2. Thus the detector absorption following (30.6) bounds v_{⊥}. This identifies each literalstencil limit with a field in W_{≤h}. To pass the identification through a joint moment, insert the matches successively. At each replacement keep the other matches as bounded physical primaries or as vanishing discrepancies with their own replicated cell bounds. The exact equation cylinders enter as Haar identities on disjoint stencils. The errors vanish on each such test also on arbitrarily many copies to be used in a subsequent ground compression by their own 𝔷 estimates (take fixed many copies first). It follows that limits of the normalized top sources themselves realize U_{m,h}^{♮} upon the common subextraction of limiting bounded reference and detector data, in those same separated moment tests. The identification also holds in the character phase: the ground kernels of these field combinations are identified from those moments and the unselected reconstruction, or apply the same copy bounds in the field-class preservation argument of Section 44. The exact T_{i} matrices at fixed admitted levels likewise have uniformly bounded norms and inverses with the reference conventions there. Take their limits along that refinement also. Keep one such common diagonal subextraction on the countable assembly of these demands (extend from a dense set of profiles by the uniform test bounds). Then exact transmission with this normalization gives the exact claimed between-level identification. These arguments assume the cited Wilson hierarchy and full cell estimates, not just test-by-test compactness of moments. • Finally, for π_{n}^{W}U_{m,h}^{♮} propagate the coordinate graph of low joint weights < n, using (62.1) and the true normalization including the germ errors. The leading matrices have the diagonal gap L_{i}^{−1} and zero upper-right block from high to low weight, with the pre-block bounds just as in (62.1). Thus the matrix calculation in the proof of Theorem 68.1 gives the same cone and transverse bounds for this alphabet, including also test-unit letters. In verifying its graph cost in the threshold coordinates here the additional matrix error on top of the inequalities there is O(C_{J_{i}}L_{i}^{h}η_{i}^{w}) on the graph columns by (62.2); this fits every stipulated margin. For the filtration containment of that plane in the limit re-encode its corresponding cutoff cylinder at horizon n−1 as in the same proof, here using also the identical address-to-finite-difference conversion on that top cylinder: the top vector starts supported only in top weights < n, and the factor e^{−(h−n+1)s_{N}+o(s_{N})} in its size cancels the change of announced engineering power at top. Its fixed-stencil presentation is therefore subexponential after that re-encoding; the already established higher-family field/test bounds give the bounded detector readings needed for the same lower-equation absorption step in the proof of Theorem 30.1 (on that family of low-plane vectors use uniformly bounded physical reference coordinates at the fixed reference before doing the re-encoding). This proves containment exactly as in the cited proof. Hence transport to a fixed admitting reference in any graded quotient of weight n still costs at most e^{(h−n)s_{m}+o(s_{m})} and endpoint t/g conversions cost e^{o(s_{m})}. The physical measuring factor a_{m}^{h} then gives (64.6). The complete signed report discrepancy We now place the difference between the product and the exact report in a replication array. Fix m, b, r first and work at any N sufficiently finer, with constants uniform in R as for the preceding ordered limit. A replication arrangement will use a fixed physical cell side 𝔰 with the seam fits just discussed, chosen small relative to the exterior clearances but large relative to r, with compact product center test supported in its interior with positive margins. Strengthen u initially so all its geometry, including that of the exterior detectors, fits with the required u-mesh separation. As in the preceding argument allow arbitrary center location inside these cells with those margins, reflected with hierarchy-compatible seams. Preparing a product cylinder in a copy uses the complete product of the normalized top cylinders on the relative shapes with arbitrary integration of the center against this compact test, real or complex, without removing a constant or its cross terms. Use as cutoff roots in its slots every preimage of all center-support u ancestors and all their bounded physical enlargements sufficient to include any contributing root at m or b in that product.

The count per prescribed root proves the grouping estimate even when the number of possible roots in a whole macroscopic cell grows.

Therefore those decaying envelopes are permitted in the complete mixed continuation to u, with only the adjacent ratio L_{i}^{γ} and the finite conversions discussed above. At u use the denominator and full cell replication estimate as for the field proof, including the physical a_{b}^{h} per discrepancy after capture.

### 70. All-order comparison of exact and formal correlations

[October, p. 580](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=580)

We combine the local comparison estimates into an all-order asymptotic statement. The comparison must control the supports and normalization of the marked density in both calculations. Parts I–III supply the exact Wilson estimates. The preceding sections supply the formal estimates on their stated domains. The comparison retains the full represented density through every change of labels and supports.

Theorem 69.1: all real estimates are uniform in those cutoff tails, and Proposition 59.2 permits replacing the finite-top formal coefficients with their k-reference limiting answers. Estimates in the fixed physical reference using (69.2) then wrap up this comparison. At horizon zero the physical unit coefficient of the separated OPE differs from the same exact output report by spatially flat error as in the theorem, and the actual correlation itself has that same estimate by the exact OPE error and (64.6); use the unit-preserving convention and its separate test-unit support as in Section 64.3.

Theorem 70.1 is an implication from the explicit inputs (E1)–(Fk). Its proof establishes the required label re-expression and controls the reporting geometry. Section 71 supplies the nonlinear Wilson, diagrammatic and scheme inputs on one strengthened schedule and applies the theorem to the exact hierarchy.

### 71. The position-scheme comparison

[October, p. 588](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=588)

We now combine the exact Wilson hierarchy, the represented renormalization-group estimates, and the finite-dimensional normalization maps into the position-space comparison theorem. All estimates use one admissible schedule. Wilson lattice Feynman diagrams and physical position conditions define the perturbative prescription. We compare its predictions with the exact hierarchy to every fixed order. Part V then identifies the conventional subtraction schemes. The perturbative prescription The positions and OPE statements in this result are Euclidean, after vacuum selection by any of the characters, or on the unselected hierarchy. Use as physical labels the ℌ-equivariant filtered physical fields of Parts I–III, including the derivative and stress system there. Use the real orthogonal free on-shell curvature Wick labels, with color metric and g normalized by the same conventions, as the basis for the continuum perturbative prescriptions (including the unit). All arities and grade filters are taken fixed at a time. The conventional scheme used is separated-position renormalization, defined via lattice perturbation theory (LPT) on the gauge-invariant operators: take Wilson bare lattice diagrams (including Haar Jacobian, and the gauge-rule Jacobian if changing gauge as specified in Section 56), with zero-mode and IR regulator the large even inversion-quotient tori there. Initialize invariant built operators as top Wick-jet-subtracted curvature stencils, include filtration triangular field renormalizations preserving the unit, reflection conventions and ℌ, and choose them by the fixed physical-position correlation conditions of (58.7) at the renormalization length. Use the fixed position coupling diagnostic of Section 60, a smooth invariant moment renormalization condition at that same length with the continuum unit-tangent normalization computed in Section 54. For precision on the ingredients: keep the determinant of gauge fixing of Section 56 (tree convention on the inversion lattice, or the equivalent linear Feynman gauge there with constant-site adjustment), the common denominator before coefficient reading, one independent Haar measure per inversion orbit, the center and IR period and top mesh sequences of Section 60, and the exact bare stencils and weights stated in

Theorem 58.1. These instructions concern formal coefficients at the flat saddle (including any finite, not growing, order of loops taken via those Gaussian diagrams). Take the limits order by order only after imposing the position prescriptions and expressing in this same position coupling; on the result take also the mass-independent field scheme adjustment N(g) computed in Section 61. The formal predictions so obtained are tested on smooth profiles with compact separated supports in physical units of the renormalization length; power-sized enlargements and changes of the latter length are only used with the costs specified in the proofs. For Wilson coefficients in this scheme use also the infrared-separated prescription on those diagrams (far exterior probes, (61.10)), with the stated limits and normalization conditions.

Theorem 71.1 (UV comparison in a position scheme). (1) These perturbative prescriptions converge to each fixed order on the separated Euclidean tests. In particular the prescription for Wilson coefficients gives a PT OPE on those tests, with the power-log dilation law (61.11) and tested PT correlation errors of order r^{h+1−n} times powers of 1 + | log r| when truncating at output h with total input engineering weight n. The running convention gives β_{X}(g) = −11C_{A}g^{3}/(48π^{2}) + O(g^{4}), b̌(g) = O(g^{2}), with b̌ grade preserving. All coefficients at these horizons are defined by the diagram prescription, the specified finite field, normalization and flow operations and limits, not using the actual separated Wilson correlation kernels.

Proposition 59.2, with the free projection identities of Section 52. The contraction and inverse-string argument applies as follows: unchanged coupling and slot/rank deterministic transmission on a π-null formal packet can test any field-link polynomial list and test-address polynomial of joint weight ≤ h, with output costs in only the strictly lower coupling inputs. Use invariance as a series, so its gauge-gradient test and the replacement from A_{tr} to A_{0} can themselves spend strictly lower coupling inputs; at degree zero they are exact horizontal identities. The polynomial-link claim follows by the radial plus gradient decomposition in the lemma (line integration is triangular invertible and transports polynomial gradients to lattice gradients); remaining address and position factors in those coefficient tests cost the finite stipulated moments, so the identities tested first at finite support extend also on these polynomials. Joint Taylor then gains L^{−h−1} from A_{0} and address remainders on lengths below L, and charges the larger lengths directly to the same input moment as in that proof.

Nonsingularity requires the signed continuum comparison to agree with the triangle calculation. The harmonic Taylor subtraction and the lattice equation used around (53.16) act on a finite-dimensional local test. Their sign can therefore be checked at this order without assuming a quantum action principle at all loop orders. The lattice shell powers at (53.9) indeed gain at least the scaled shell radius after subtracting through the mark’s weight; an open Taylor remainder in a potential leg suffices even if attaching through a curl on that leg by using one more difference in its remainder bound. The only large remaining local differences are the (53.17) terms on invariant on-shell polynomial inputs, and these are retained on the lattice stencils (53.18) with errors multi-plied by O(a^{n+1−n′}), then detected on free tests with a bounded inverse on the variations off the infinitesimal kernel as in the proof of Theorem 53.1.

### 72. Local bounds for smoothed field insertions

[October, p. 600](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=600)

The stronger nested-product estimates require control of complete field insertions over short stretches of the RG evolution. We establish a local bound here, after fixing the position-scheme frames and before using those estimates in the OPE. The same lemma will control the real-time continuation in Section 91.

Lemma 72.1 (Smoothed short slab). Use a sufficiently fine measuring mesh m and the position fields Ȟ_{1/a_{m}} at that scale, through any fixed horizon with unit-bounded frame coefficients. Use also a smooth spacetime profile ϕ supported in a sufficiently small fixed neighborhood of the origin in scale-m coordinates, say the interior of the side-1/4 cube centered there. Then

```text
(72.1)           ‖∫ dw ϕ(w)𝖨_{Ȟ_{1/a_{m}}(v)(a_{m}e_{4}+a_{m}w)}(2a_{m})‖ ≤ C(1 + log(a_{m}^{−1}))^{C}‖ϕ‖_{C^{D}}
```

with some fixed C, D on this list. Constants may include the list throughout. They are also uniform over character phases. In particular for the same list

```text
(72.2)                        ‖𝖨_{Ȟ_{1/a_{m}}(v)}^{∘}(2a_{m})‖ ≤ C(1 + log(a_{m}^{−1}))^{C}.
```

### 73. Finite nested operator products and their position-scheme comparison

[October, p. 606](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=606)

We prove uniform OPE estimates on degenerating multicluster geometries, with any fixed finite intermediate horizons, and then compare the finite nested expression with conventional perturbation theory. The estimates retain the next-engineering-order accuracy, up to anomalous losses, at each replacement. We use the results of Sections 68, 61, 71, and 10–47. An internal match and the final output estimate can occur in the same source calculation. We therefore keep a common blocking origin throughout each simultaneous comparison.

Theorem 73.1 (Uniform finite nesting). One can make the same smooth detector convention satisfy, on the same Wilson constructions and character-phase scope as in Theorem 71.1, also the following assertions. For every fixed request as above and loss ϵ > 0, uniformly for all sufficiently small R and all ratios in the indicated range and positions in the stated geometry:

```text
(73.1)                      |C^{j}[R](x_{1}⋅ ⋅ ⋅ x_{n}; x_{0})| ≤ CR^{d_{j}−σ−ϵ} ∏_{v≠o} q_{v}^{−σ_{v}−ϵ},
(73.2)          |⟨E_{1}[Y − ∑_{d_{j}≤D} C^{j}[R]O_{j}(x_{0})] E_{2}⟩| ≤ C_{E,D}R^{D+1−σ−ϵ} ∏_{v≠o} q_{v}^{−σ_{v}−ϵ},
(73.3)                           |C^{j}[R] − Nest^{j} | ≤ CR^{d_{j}−σ−ϵ} ∏_{v≠o} q_{v}^{−σ_{v}−ϵ}∑_{v≠o} q_{v}^{D_{v}+1}.
```

Here leaf labels are suppressed on the shorthand C^{j}[R], Y denotes the actual raw separated product of those leaf fields, the products and sums in v are over nonroot internal vertices, and the E_{i} exteriors in the Euclidean tested correlation are on fixed separated compact geometry for this use, with all their tested labels and arities fixed. One can of course integrate also against bounded-mass exterior, center and vertex shape profiles respecting the stated domains and geometric separation. No horizon output is required from the root in (73.2) beyond the indicated fixed D. Constants may depend on all the fixed finite families including the tree, D_{v} and relative compact sets and clearances. These statements include on ordinary separated compact shapes the same coefficient convention as used also for the all-order asymptotic-freedom predictions, and one may meet also the schedule requests of Proposition 67.2 for that use.

Here are the complete-source estimates in that layout.

The ground-algebra estimate. With restoration of omitted equation terms justified on the base law, (22.15) on the replicated geometry implies therefore for the limiting hierarchy

```text
(73.6)                 ‖M_{(Z−V_{h}(x_{∗}))E}‖ ≤ C_{E}bE(r)r^{h+η},  V_{h} = lim a_{k_{v}}^{h}P_{h}^{N},
```

for any stipulated small fixed 0 < η < γ (increasing E(r) if needed). Here V_{h} denotes a physical field vector placed then at x_{∗} on taking a sublimit of the bounded, at fixed data, reference coordinates; Z denotes the continuum cluster expression corresponding to the same normalized product. This use is for fixed generic exterior words in the finite comparison or on compact generic requests under the same clearances, and for any fixed number of copies then brought to infinity, exactly as at Theorem 68.1. Recall the argument: the denominator cost in the reflection-cell bound is only a fixed exponential in stop-site count per fixed-layout cell after the replication root, uniform in the admitted periods; restore the a_{k_{v}}^{h} factor and the discrepancy gain in (73.5), use other-slot site-cell estimates and take the ordered mesh and period limits on the actual correlations and bounded reference data. Full copy estimates, with any fixed additionally tested slots, persist under displacing cells to infinity in time and other coordinates with every component distinct and even cell-index counts, keeping all strict seams and generic pair offsets. They thus imply the ground algebra norm bound by the higher-moment and faithfulness argument in Section 68. Although V_{h} can depend on the finite seam/detector/exterior request and its sublimit, it is the same vector in all simultaneously compared tests, and in all large-copy limits and phases at those requests; generic point and continuum passages require only the same sublimit of those fixed reference coordinates, not a fresh coefficient identification on each copy test.

To express the output at x_{v} instead of x_{∗}, apply the finite Taylor formula to the physical field after taking the hierarchy limit. More explicitly each weight-n component in (73.7) is tested in

### 74. A two-field contact extension in the position comparison

[October, p. 617](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=617)

We define a Euclidean distributional short-distance prescription for two fields, including their collision, and compare it with perturbation theory. The estimates are uniform when the normal test crosses the entire collision at the measurement scale. Power divergences and contact terms that mix different fields enter when the test reaches the collision. Analytic continuation of the separated kernel error alone would not control these terms. We use the scale-generator and position agreement of Section 71, Proposition 67.2, and (65.7), together with the exact OPE and detector construction of Theorem 73.1, under their stated hypotheses. The multiple-collision extension is constructed in Section 76 and compared with PT in Section 90.

Theorem 74.1. Equation (74.1) defines an extension (with any fixed positive clearance for its displayed uses) of normal scaling degree at most n and with only field-local subtractions via the indicated horizons. Here scaling degree refers to the powers on normalized normal-coordinate tests, allowing arbitrary positive losses, with all exterior tests fixed in separated compacts. The extension is compatible with the same exact OPE through all finite output horizons on the scaled tests at s → 0: for any fixed h and ϵ > 0,

```text
(74.5)             |⟨E_{1}(P^{[s]}[ϕ_{s}] − π_{≤h}C_{ij}^{[s]}[s](ϕ)(x)) E_{2}⟩| ≤ Cs^{h+1−n−ϵ}‖ϕ‖_{C^{D}},
```

on the same stated separated exterior and compact normal geometry; in this notation the coefficient vector on the left is inserted at x. Moreover on homogeneous inputs b, c through these same finite horizons in the aligned X frames of Section 71, the two-field coefficient of (74.2) obeys

```text
(74.6)          π_{(w)}Ȟ_{1/s}^{−1}π_{≤h}C^{[s]}[s](ϕ)[Ȟ_{1/s}b, Ȟ_{1/s}c] ∼ U_{ext}^{w}[ϕ; g^{ex}(1/s)]     (w ≤ h)
```

to all orders, with remainder beating every prescribed coupling power after a sufficiently high finite order, uniformly on these tests with fixed sufficiently high test derivative order D depending on the finite field list and needed contact jets, not on the perturbative order. The same PT prescription gives the normalized correlation singularity in scaled integrated tests through all coupling orders, by its weight-zero output. No continuum parameter variation or contact Ward identities are assumed on the resulting distribution.

### 75. Offset realization and simultaneous signed replacement

[October, p. 622](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=622)

A cylinder matched at an arbitrary offset of the global hierarchy need not have the coefficients of a cylinder matched with that point as hierarchy origin. We prove that its separated limiting readings nevertheless have a uniform realization in the same filtered physical field space. The finite-cutoff bounds are uniform in the offset, and the identifications hold inside simultaneous products. These facts extend the alignment arguments of (29.1), Theorem 73.1, and Section 29; they supply the signed replacements used in the multiple-contact construction. We keep the continuum and strengthened Wilson hypotheses of Section 73. Let R_{T} denote the torus period.

Absorb the last term. This proves the asserted uniform estimates. The same argument works from any other fixed-depth origin reference at or deeper than m_{H} by finitely transferring its coordinates with both 22.2 bounds.

Corollary 75.2 (Disjoint simultaneous signed replacement). In a tree geometry as in Theorem 73.1, mark any finite subset 𝒟 of its nonroot internal vertices, assigning to each a fixed nonnegative horizon h_{u}. Recursively feed each such internal cluster not as the complete product of its child inputs, but with (∗∗) (1 − Q_{h_{u}})(product of its child inputs) into the parent, placing every projected output at the indicated x_{u}. Here Q_{h_{u}} denotes the fixed projection onto that horizon, not the scale-dependent coefficient choice. Other internal vertices feed the product of their child inputs (with all prior operations already applied). Use the coefficient readout π_{j}Q_{R} of the resulting root product with these signed insertions, where the root projection is the usual length-dependent one. Then for a fixed η > 0 sufficiently small (one may take any fixed sufficiently small fraction of the Wilson matching gain for the given finite geometry) one has

```text
|π_{j}Q_{R}(resulting product)| ≤ CE_{T}R^{d_{j}−σ} ∏_{v≠o} q_{v}^{−σ_{v}} ∏_{u∈𝒟} q_{u}^{h_{u}+η},
```

with the scope and arbitrary small power-loss meaning of E_{T} as in Theorem 73.1, and including all the finite-list and support and detector gate choices therein. The analogous tested physical hierarchy bound without taking Q_{R} and in its place applying a fixed separated exterior test costs the same bound with d_{j} = 0. If using also a fixed 1 − Q_{h_{o}} subtraction at the root, the latter tested bound costs instead R^{h_{o}+η} times that same expression with d_{j} = 0 (all exteriors still at fixed physical clearances).

### 76. A field-local extension across multiple collision strata

[October, p. 627](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=627)

Using the simultaneous signed estimate of Section 75, we extend the exact OPE through multiple collision strata. We keep the construction of Parts I–III, continuation data, and hypotheses of Theorem 73.1 and the preceding section. At a proper collision we first extend the groups of points that have already met. To continue through total collapse, we must sum their annular bounds and show that the local prescriptions agree where the collision patches overlap. The all-orders coupling comparison for this prescription requires the additional estimates of Sections 88–90.

The punctured input is defined by induction on arity, simultaneously for each finite choice of labeled products and exteriors in the stated strict domains. Singletons carry the given Wilson fields. To define the input to (76.1) on proper collision strata, proceed locally. Off the total diagonal, near any given configuration with coinciding positions put small disjoint balls about its distinct positions, ensuring exterior clearances and, for any necessary lower projections within those balls, their clearance to their own detectors. Apply in those balls the respective lower-arity (76.1) for the corresponding groups of slots, expanding the right sides multilinearly with their own interior test/Taylor variables and making any subsequent exterior pairing on the resulting cluster words. Thus for two disjoint groups, for instance, both can be in their 1 − Q alternatives, one can be in its projected-field alternative, or both, with the specified test operation on each projected group and the corresponding Q or 1−Q applied at each group before feeding its slots further. At a given choice of disjoint group alternatives the Cartesian integrations may use any order or simultaneous shell sums. With fixed linear Jacobi coordinates this definition applies also to general joint tests, not requiring their tensor factorization: each test operation reads the full test with its other variables as parameters, and the stated expression then integrates against the corresponding kernel (and any remaining centroid or placement variables). By taking tests supported in the disjoint-ball patches, the projection branch can use its Taylor terms also at relative distances beyond the patch (still taking s so that their supports are within its own detector ranges); this branch has its internal output already assigned at the group center and pairs with the other groups only at their centers or the still live insertion positions. Its larger relative displacements used internally in the projection rule do not enter those other-group positions.

Theorem 76.1. Under these conventions (76.1) is a well-defined field-local prescription through all the diagonal strata, with the operations on strictly separated groups compatible on overlaps and fixing the unit insertion at the one-field arity. Here field-local means that the modifications at collisions use only the prescribed field channels and finite normal delta jets as in Section 74, also applied recursively on the proper strata. We assert in particular the following bounds: • The punctured distribution on any arity I, tested on a fixed-scale-width annulus in the relative normal coordinates of collapsing length r with the normalized test r^{−N_{I}}ϕ(y/r), has on fixed exterior pairings cost C_{ϵ}r^{−d_{I}−ϵ}‖ϕ‖_{C^{D}}, for all fixed ϵ > 0 and some fixed test order D for the arity and its labels and tests. Here one can take r → 0 for each fixed s, or use this bound uniformly for 0 < r ≤ C_{∗}s with any fixed C_{∗} and all sufficiently small s. On projecting its output by a fixed Q_{h} at any given horizon and reading weight w ≤ h, the cost is instead C_{ϵ}r^{w−d_{I}−ϵ}‖ϕ‖_{C^{D}}. On testing the residual instead, 1 − Q_{h}, against those exterior targets the cost can be taken Cr^{h+η−d_{I}}‖ϕ‖_{C^{D}} for a fixed η > 0, depending on the arity and chosen hypotheses. On r ≤ C_{∗}s and sufficiently small s one can use the length-dependent Q_{s} through those same horizons with the same bounds, under corresponding further diagonal threshold requests as in Theorem 73.1 (for residual through h here use 1 − π_{≤h}Q_{s}). • The full distributions (for fixed sufficiently small subtraction length) have normal scaling degree at most d_{I} at total collapse. In the running subtraction prescription, on normalized compact relative tests ϕ_{s} = s^{−N_{I}}ϕ(y/s) with support even through total collapse, read the extended coefficients by applying the same Q_{s} to 𝒯_{I}^{s}[ϕ_{s}], as at (74.2). Then in output weight w they cost

```text
C_{ϵ}s^{w−d_{I}−ϵ}‖ϕ‖_{C^{D}},
```

and in tested Euclidean hierarchy correlations against fixed separated exterior shapes on that compact the residual after taking the coefficient sum through any fixed horizon h costs

```text
C_{ϵ}s^{h+1−d_{I}−ϵ}‖ϕ‖_{C^{D}}
```

for some fixed D depending on these demands. As in the two-field case no positivity is asserted on overlapping tests under this prescription. The all-order PT estimate on the integrated tests is proved in Section 90 using additional bounds.

The prescription extends exact operator products through fixed powers on all these Euclidean collision strata, including overlaps. It does not assign new local fields at the contacts or impose nonlinear field identities there. For comparison with perturbation theory, the arbitrary r^{−ϵ} loss at the parent scale may be too large. It must be controlled through O(log(g^{−2})) dyadic depths in the normal variable below a short subtraction length s. Nor can all the couplings and frames over unrestricted deeper radial gaps be replaced uniformly by a polynomial in the initial coupling. The following refinements replace the power losses by logarithmic costs and separate shallow comparison from deep-scale tails; Section 90 then proves the all-orders contact result.

### 77. Polylogarithmic strengthening through multiple fusions

[October, p. 634](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=634)

We strengthen the nested OPE of Sections 73–76 by replacing the small power losses with fixed powers of logarithms. The proof uses a new capture convention and the aligned measuring frames of Theorem 71.1, with its hypotheses and finite schedule requirements. These provide the required control at each moving fusion scale. We use the same physical basis as in (73.1).

Theorem 77.1. Take the smooth coefficient convention of Theorem 73.1, possibly slowing the detector threshold entrance further. In that theorem the exact estimates (73.1)–(73.3) hold with all the overall and ratio ϵ losses replaced by one

```text
C  ∏_{v internal}(1 + log(1/s_{v}))^{C}.
```

Likewise in Corollary 75.2 (may decrease its positive constant η). Take the same Euclidean scopes on exteriors and compression as there. Consequently in Theorem 76.1, take the annulus estimates and extension estimates with all the inverse-power ϵ losses replaced by fixed polynomial powers of 1+log(1/r) or 1+log(1/s) respectively, where r denotes the shell radius there and s the subtraction length, retaining also a fixed strictly positive gain on the punctured residual estimate.

R remains the top collapsing radius throughout this section. In particular all these levels fit, even their physical overshoot in (77.2) doesn’t use a macroscopic collar, and all capture levels are at least any fixed seam-preserving stop and horizon reference in use.

These logarithmic bounds are the exact OPE and correlation estimates used in the multiple-contact PT comparison of Section 90. That comparison also requires the longer-interval and shrinking-separation estimates proved next.

## V. Comparison with conventional perturbation theory

### 78. Overview of Part V

[October, p. 643](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=643)

Part IV fixes the perturbative coupling and field normalizations by prescribing correlations at separated points. This choice lets us compare perturbation theory directly with the Wilson construction. For comparison with conventional Yang–Mills calculations, we need to express the same predictions in a scheme defined by subtraction of ultraviolet divergences.

After a finite change of coupling and field basis, the perturbative expansions of the separated correlations and OPE coefficients agree with those computed in the modified minimal subtraction scheme, denoted \overline{MS}. By comparing lattice diagrams with their dimensionally regularized continuum counterparts, we show that local counterterms compatible with gauge symmetry account for their short-distance differences. Once we remove the infrared regulators on both sides, the position conditions determine the finite change. We then follow the comparison through collisions and into real time, where the spectral distribution of the stress trace tests whether the constructed theory admits the free-field realizations specified below.

The Wilson perturbative prescription poses a different infrared question. Its finite-volume inversion quotient introduces image terms in the kernels and has fixed points about which separate estimates are needed. Section 86 controls these terms as the period grows, with the quotient pairing correctly normalized and the residual constant ghost modes accounted for. The same estimates allow the auxiliary changes that implement the counterterms to be followed through this limit.

Local insertion bounds also carry the short-distance expansion into the stated tube and Jost domains. For the stress trace they give both a leading two-point function and an asymptotic law for its integrated spectral measure. This law excludes the free-field realizations specified below, including the broader class considered in Section 93.

### 79. Minimal subtraction in lattice spacing and the leading logarithms

[October, p. 645](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=645)

Theorem 71.1 fixes the perturbative coupling and fields by normalizing position-space correlations. Here we keep the same lattice diagrams and subtract their divergences in the lattice spacing. The local counterterms involve inverse powers of the mesh and polynomials in its logarithm, including the power divergences from mixing with fields of lower weight. Proposition 79.1 gives the finite mass-independent change of scheme. We use it to derive the leading logarithms and the all-order trace identity.

Proposition 79.1. There is a unique such prescription (to each finite order and compatibly) so that all the separated LPT profile correlations at renormalization length converge. Moreover these prescriptions can use the J_{0}-covariant convention including 𝒵_{g} odd, whether using that convention or not in the uniqueness requirement. They yield the same such scheme also across the powers L used in our formal calculations. There are formal constants

```text
γ(λ) = λ + O(λ^{3}),     V_{d}(λ) = I + O(λ)
```

(calculable from those rules, with γ odd and the same sign conventions on mixing) under which the resulting correlation arrays are exactly

```text
Ǧ(γ(λ)) ∘ (V_{d}(λ))_{d}.
```

Thus the same separated prescription for Wilson coefficients produces simply the coefficients of Theorem 71.1 up to this reexpression of coupling and finite within-degree basis transformations. Also

```text
(79.2)                            𝒵_{g}(u, λ) = γ^{−1}(ψ_{exp u}(γ(λ))),
```

coefficientwise with the beta and sign convention of Section 60. This last identity in particular gives the standard leading log of bare Wilson g_{∗} as a function of λ in this spacing-minimal convention, 𝒵_{g}(u, λ) = λ − b_{0}uλ^{3}+ ⋅ ⋅ ⋅ , and the cubic (also quintic if computing it) beta coefficient is invariant under the displayed γ.

That proves the claim. It follows (79.9) converges equivalently along such spacings also. Finally the scheme comparison on the separated OPE coefficients themselves is by simply evaluating Section 61’s infrared-separated definition on these new diagram limits: using the calculated coupling reexpression and constant finite field renormalizations on the same grades changes no far-truncation estimates or finite-flow closure, and linear covariance under this constant conversion follows also from the far

The proof requires an integrated variational identity at every fixed order. We establish the inner- and outer-region estimates explicitly, so the dilation argument does not assume a separate gauge-fixed infrared matching theorem or unspecified contact subtractions.

Lemma 79.3. Let ℐ_{S}(R, σ) use the compactly enclosed and endpoint-disjoint insertion conventions of (66.2) with physical clearance σ from each mark position and exterior cutoff scale R, now on the unconnected array with S in the G scheme. Then

```text
(79.17)               lim_{R→∞, σ↓0} lim sup_{n→∞} |Π(g)ℐ_{S}(R, σ)G(g) − Π_{N}(g)ℐ_{S_{∗}}^{all}G_{N}(g)| = 0
```

through every formal order (one can take the collars on any convenient dyadic sequences).

The connected contribution. Subtract the independent integrated one-point value at each x_{∘}.

### 80. From the position scheme to dimensional minimal subtraction

[October, p. 667](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=667)

Theorem 71.1 identifies the exact ultraviolet expansion with perturbative Wilson diagrams normalized in position space. Section 79 expresses those diagrams in terms of subtractions in the lattice spacing. To compare with the conventional continuum calculation, we now pass to dimensional regularization and modified minimal subtraction, denoted \overline{MS}.

The target prescription continues Lorentz tensor contractions to D = 4−2ϵ dimensions, uses loop measure (82.1), and subtracts the ultraviolet poles. We remove the temporary infrared cutoff on separated physical correlations. For composite insertions we keep the tensors open until subtraction is complete. An evanescent tensor vanishes in four dimensions, but its product with a pole can have a finite four-dimensional part. Section 82 specifies the prescription that retains these contributions.

The comparison determines a formal change of coupling g = f(t) and compatible finite changes of physical field basis Z(t). Here t is the position coupling and g is the \overline{MS} coupling at the same renormalization scale. These maps are independent of the insertion geometry and the vacuum character. Theorem 87.1 gives the asymptotic comparison obtained by making this substitution.

### 81. The master equation under Gaussian integration

[October, p. 667](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=667)

The counterterms used in comparing the regulators must respect gauge symmetry. We express that constraint by the Batalin–Vilkovisky (BV) master equation and show how Gaussian integration carries it from one scale to the next. It will restrict the counterterms in Section 83. For this argument the infrared cutoff stays fixed. Sections 85 and 86 treat the continuum and quotient limits, including the constant ghost modes on the quotient.

The derivative sums connected graphs with one substitution. Equivalently one may introduce an odd parameter for that substitution. The identity (Q+ℏΔ_{ρ})e^{ℏ∂_{P_{0,ρ}}} = e^{ℏ∂_{P_{0,ρ}}}(Q+ℏΔ_{BV}) follows from (81.5). Applying to e^{I^{e}/ℏ} proves (81.6) by the order-two differentiation rule and the ratio expression for the derivative of W. This is used here as is for the lattice (first on finite tori; in the infinite-volume local-kernel usage every P_{0,ρ} at fixed a, ρ is summable to every moment by smoothness of its multiplier, so the same identities on connected kernels follow for example by periodization and dominated convergence). For continuum dimensional graphs its use needs a cutoff or a continuation argument, given separately. We will also use the composition rule W(W(U, P_{1}), P_{2}) = W(U, P_{1}+P_{2}) for changes of scale, which follows directly by cancellation or grouping internal edges tagged by the two propagators. Differentiating with respect to log length yields the flow

```text
(81.7)                      ρ∂_{ρ}W(ρ) = ℏ∂_{Ṗ_{ρ}}W(ρ) + 1/2 [W(ρ), W(ρ)]_{Ṗ_{ρ}}
```

where the square brackets here denote the cross term in the same order-two differentiation, for the indicated even contraction rather than the BV contraction ([X, Y ]_{P} = ∂_{P}(XY )−(∂_{P}X)Y −X∂_{P}Y ). These identities apply to source degrees as well.

### 82. Dimensional prescription before the adiabatic limit

[October, p. 671](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=671)

We define dimensional regularization (DR) with a Wilsonian infrared cutoff at length ρ. The modification of the propagators at high momenta is exponentially small. We need a prescription that remains compatible when this cutoff changes, or when we integrate down to lower momenta. With physical couplings and fields expressed in four-dimensional units, each independent momentum integration uses

```text
(82.1)                   (ζμ^{2})^{ϵ}(d^{D}k)/((2π)^{D}),     D = 4 − 2ϵ,     ζ = e^{γ_{E}}/(4π),
```

γ_{E} Euler’s constant, μ > 0 the \overline{MS} renormalization mass. That is, factors of μ are arranged so that translation-invariant vertex kernels (conservation factored out) use four-dimensional engineering dimensions, with (82.1) once per independent loop at all gluon, ghost, and antifield contractions, including BV loop contractions. Equivalently write the momentum conservation delta dual to this measure at each vertex, and use convolution and position Fourier measure accordingly (one overall position action integral uses the inverse factor (ζμ^{2})^{−ϵ}). Subtract just the pole part at ϵ = 0 with this choice. Use ℏ = g^{2}, where g fixed here denotes the \overline{MS} coupling at μ; local counterterms below enter with positive powers of ℏ and no finite term. Set initial polynomial powers of g aside on operator normalizations. In this section “bare DR graphs” means graphs computed with no dimensional pole counterterms (we allow arbitrary given polynomial input vertices); of course this terminology does not specify any bare lattice graphs.

### 83. Comparison of lattice and continuum kernels

[October, p. 679](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=679)

We now specialize to D = 4 and compare the resulting Wilsonian kernels with translation-invariant Wilson lattice diagrams. We need at most one J, where J denotes a continuum source or a source on the lattice sites. Fix a horizon d_{max} for the engineering dimension of G-invariant operators, including the unit when needed. The unmarked calculation and all calculations at smaller source horizons are shared. Uniformity in the horizon or perturbative order is not required.

Lemma 83.1 (Shells). In dimensionless units of ρ ≥ a, each lattice shell position kernel ρ^{w+w′}Ṗ_{ρ}^{a}(ρx), on its appropriate coset of (a/ρ)ℤ^{4}, admits a smooth extension with bounded Schwartz seminorms (uniform also at ρ = a). It differs in each fixed such seminorm by at most C(a/ρ) from the continuum normalized shell. Use the same assertions for the scale bracket kernel induced by H(ρ^{2}ℓ), with w + w′ = 4, and for scale derivatives of these shells needed on fixed intervals. Here position kernels include the inverse Fourier convention d^{4}p/(2π)^{4} and act with lattice measure a^{4} or ordinary volume. On the discrete lattice the analogous norm bound and existence of smooth extensions at scale a hold for ρ^{w+w′}P_{0,ρ}^{a}(ρx) at ρ = a as well.

### 84. Gauge identities and the implementation of counterterms

[October, p. 684](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=684)

Lemma 83.2 determines which Taylor coefficients must be matched. We still have to realize them by changes compatible with lattice gauge symmetry. The local cohomology calculation leaves a change of gauge coupling, changes of the invariant operator insertions, and canonical transformations of the auxiliary variables. Theorem 84.1 implements these changes on the lattice with no mass parameter.

We determine the allowed counterterms from the four-dimensional Becchi–Rouet–Stora–Tyutin (BRST) cohomology. Take s = (I^{cl}, ⋅) on integrated local expressions, with or without one arbitrary source J for testing local densities. Work translation invariantly (constant tensors), modulo integration by parts. With J present this is just s on the differential polynomial in jets multiplying J after moving any test derivatives onto the jets. Only study even ghost number zero in the kernel, taking the compact G invariants throughout, and signed-axis invariance on unmarked densities (and the indicated tensor actions on J sources, which can equivalently use group projection at each step).

Theorem 84.1 (Implemented analytic matching). Under the continuum prescription through zero and one source requests as above, take on each source a four-dimensional physical free on-shell label at a fixed weight and slot rank r, with a chosen equivariant lift and continuum classical covariantization and then a dimensional tensor prescription as in Section 82 (only require that the displayed zero-order four-dimensional value is this classical covariantization). Use the initial invariant lattice stencils described above. By operations in the list, there are lattice top choices to all fixed formal orders, keeping QME, for which 𝒦 holds, with the minimum-rank bound on a source of slot rank r at each order. The unmarked data and generator operations are common for all the sources, independent of positions or of any continuum hierarchy or choice of phase.

### 85. Separated continuum correlations and infrared removal

[October, p. 689](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=689)

Infrared removal in this section is a statement about formal correlations. It is the same in every character phase. For the continuum \overline{MS} target, take the standard Euclidean propagators in Landau gauge and the vertex, source and subtraction conventions of Section 82 (with the minimal antifield notation through renormalization, i.e. K at a ghost vertex means −dc̄ when doing the Wick pairings, and ghost-source vertices for which no pairing can be made simply have zero vacuum contribution). We may perform the ultraviolet calculation and pole subtraction with a common infrared cutoff on the propagators, replacing each P by P_{0,ρ} before subtraction. We then specialize at ϵ = 0 and send ρ to infinity. Thus this use of dimensional regularization doesn’t use analytic continuation to specify arbitrary possible IR subtractions too. This is particularly useful for stating the scheme at separated positions (without defining untested functions at every configuration of exceptional momenta); no IR-local or momentum delta terms are to be added to the resulting amplitudes. All lengths and filters in the IR treatment can of course be taken common to the fixed diagrams; Theorem 82.3 shows independence of the UV subtraction from this IR modification. We next show that it indeed gives separated amplitudes with the IR regulator removed, also independent of the choice of M in these auxiliary filters. In particular this target consists purely of dimensionally renormalized continuum Feynman diagrams with the stated choice of ordinary IR limit. The separate equality with the LPT diagrams is not part of its definition.

### 86. Removal of the inversion-quotient regulator

[October, p. 696](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=696)

Equation (86.3) so far used the transformed exponent including unphysical local terms. We show that for the quotient scalar readings one can use the physical inputs themselves before those canonical transformations, to the required accuracy. Two mechanisms will be useful because the integrated quotient propagator leaves global ghost modes. First combine the unmarked canonical transformations as one linear change (over the formal algebra) on A, c separately with inverse-transpose change on their antifields, plus unmarked constants in the exponent; call the two color intertwiners T_{A}, T_{c} here, with leading term identity. We can move these transformations to the start after all physical-input adjustments, then apply only canonical generators carrying positive source degree: indeed conjugating any of our source generators by these same linear transformations retains its form and costs, and the bracket and BV Laplacian commute with the substitution, so this reordering (discarding vacuum constants) follows directly from (84.2). The resulting source generators have no unmarked component and still have only local stencils, even in this order (higher-source contacts again immaterial). At every intervening state of the source-generator flows the unmarked part is now the final unmarked one, in particular with the bulk and singularity-rooted bounds just proved.

### 87. Finite scheme conversion and the physical operator product

[October, p. 703](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=703)

We can now match the continuum prescription to the position scheme of Theorem 71.1. The regulator comparison so far has used only perturbative diagrams. The position conditions fix one change of coupling and compatible changes of field basis. Testing against separated exterior fields then identifies the physical OPE. Only in the last step do we invoke Theorem 71.1 to relate that perturbative comparison to the constructed theory.

At finite top cutoff our implemented physical answers use

```text
(87.1)                         g_{∗} = g κ(g^{2}, a)^{−1/2},     κ(0, a) = 1,
```

where κ is the change of the Wilson action coefficient and all higher coefficients cost powers of Y (a) (use formal variables; g here is the formal \overline{MS} coupling). We specify more precisely the possible invariant-column choices in Theorem 84.1 to compare them to the diagram convention. Compatible bare columns Use on the regulator the “bare columns” of Theorem 58.1, Section 58: B_{h}^{a} at their own physical horizon h, its W_{N,h}^{−1}ι_{h} vectors of top stencil coefficients evaluated by the invariant S_{h}(g_{N}) section at the bare coupling g_{N} = g_{∗} (see Sections 58, 56 and 57; the W matrix on these vectors is only the top free one). Keep ι_{h} the stated lift on pure field letters of exact engineering weight and slot number. We must check that the finite scheme change can be implemented starting from these very stencils. For an input basis vector with free slot number r put

```text
(87.2)                                     B̃_{h}^{a} = g_{∗}^{r}B_{h}^{a},
```

as an input stencil prior to connection rescaling. Then: • B̃_{h}^{a} is a series in ℏ, not √ℏ, with leading term the gauge-invariant section cylinder for that pure radial-polynomial lift, with factor a^{−h}. It starts at operator weight h on smooth fields with the classical nonlinear covariantization indicated by that radial-polynomial lift (in curvature and covariant derivative terms use (3.2)). In Theorem 84.1 take precisely this choice of lifts and covariantizations on all horizons. This is an admissible specification of the physical \overline{MS} basis: for clarity one can simply identify free closed-curl jets off shell with the radial-gauge Taylor potentials by their linear curls, take the fixed real lift of the on-shell quotient in those variables, and replace each resulting radial variable by the curvature-derivative formula of (3.2), continuing the resulting density to D in our open-index prescription. This specifies a physical representative before doing its own MS subtractions, not a claim of identity of arbitrary dimensionally lifted conventions. • Each higher-order term at order j again has native ∼_{a} cost at most CY (a)^{C} (and finite fixed stencil at fixed rank), and starts in field rank at least r − 2j. In the pure address-zero convention here these cylinders require no addressed test derivatives. The unit at horizon zero is unchanged.

We add details on the interpretation of the MS parameters and redundant operators in this comparison.

The formal conversion is now fixed independently of a continuum phase. The remaining step is to substitute it into the exact asymptotic comparison of Theorem 71.1.

Theorem 87.1 (Separated Yang–Mills comparison with \overline{MS}). Use the Wilson construction, common strengthened schedule, continuum hierarchy, and exact frames Ȟ_{1/s} of Theorem 71.1. Use the physical \overline{MS} prescription of Section 82, its infrared limit from Section 85, and the operator and redundancy conventions of this section. There is one formal coupling conversion f(t) = t + O(t^{2}) and one compatible family of invertible formal field maps Z(t) = I + O(t), given by (87.6), with the following properties. The maps are independent of positions and of the character phase, preserve the unit and the real and signed-axis conventions, and Z preserves each engineering dimension exactly. They apply at every fixed perturbative order, finite input list, and finite output horizon.

The formal coupling and field scale laws are transported by this same conversion, as established above. In particular, with the common inverse-length convention, differentiation of the coupling conversion gives

```text
β\overline{MS}(f(t)) = f′(t) β_{X}(t).
```

This is a statement about formal coefficients; no convergence of a finite-coupling running law is required. The stress tensor retains its translation-Ward normalization under the field conversion. Its position-scheme coefficients, including the trace coefficient, must be converted with the same Z rather than identified with unconverted minimal-subtraction operator labels.

### 88. Transmission across longer close-scale intervals

[October, p. 712](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=712)

Part IV constructed contact distributions and bounded their exact OPE. Comparing these distributions with perturbation theory requires us to follow the error over longer intervals of scales, even when the marked slots approach one another. We use Theorem 71.1, the exact and formal inputs of Section 70, and the construction of Theorem 77.1. Post-block polynomial costs and the strengthened schedule have the meanings fixed there and in Section 63. The proof uses those finite-step estimates as well as the fixed-shape asymptotic expansions. We write s_{i}, z_{i}, Λ_{i} as in Sections 63–59; in particular, s_{i} denotes the logarithm of the inverse lattice spacing. On the fine tail β_{i} ≍ s_{i} and Λ_{i} ≍ log(1/ĝ_{i}).

The actual-to-formal comparison in Section 64 uses close-step estimates, where the marked supports need not be separated, only over intervals of logarithmic length O(log Λ_{m}). For multiple-contact asymptotics the marked supports can remain close for intervals of length of order Λ_{m} itself.

Lemma 88.1. Take the input models and complete real errors of that proof at m on the broadened classes. In particular suppose these error inputs in complete root norms are O_{P,η}(g_{m}^{P+1−η}) for any small fixed loss, with any additionally needed support or direction reserves registered (and the analytic models through this formal order have coefficient norms with the costs of Section 64.2). Such estimates can also use polynomial-Λ_{m} input vectors or leading normalization constants there.

Lemma 63.1. Finally, any re-expression of marked analytic terms from other input subsets which induces an attachment to this input involving their markers already belongs to a strict marker join, estimated by the rough bounds. This verifies the use of (convenient upper bound) before continuing the next reclosed step, on exactly the q hypotheses (we recall that these require the marked extension and support-class and vacuum representation estimates of the qcert proof).

### 89. Perturbative comparison when separation is a power of the coupling

[October, p. 719](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=719)

Lemma 67.1. Thus it gives on the desired coefficient a difference bound

```text
C_{l,P′} [τ^{1−(e+A_{l})α}Δ^{−E_{l}}(1 + log(1/Δ))^{A_{l}} + τ^{(P′−e−K_{H}(b′_{far}))α−N_{l}}] .
```

Choose P′ sufficiently large for these now fixed α, b′_{far}, giving a power at least one on the last term. This dyadic comparison proves existence of all the desired derivative values as continuous functions locally, since on any fixed such interior compact the estimates through decreasing τ are summable and uniform, apply also to the undifferentiated functions, and the mollifications converge anyway as distributions. The same continuity proof can use also larger derivative lists by starting with the corresponding estimates. The summed near contribution for (89.7) costs then at most a fixed power of Δ^{−1} independent of e (take e.g. E_{l} + A_{l} + 1). For the initial averages at τ = cΔ estimate the exact functions by (89.6) alone and use that same matrix inversion and remainder estimate; since (A_{l}+ e)α ≤ 1, this still costs only a fixed power of Δ^{−1} independent of e, for all sufficiently small Δ depending on these proof constants. For Δ bounded away from zero after that e-dependent choice one can take C_{l,e} also on the resulting compact using the already established smoothness. This proves (89.7) on the whole range.

### 90. Coupling comparisons on multiple-contact distributions

[October, p. 726](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=726)

We now compare the position-space contact distributions with perturbation theory to all orders, allowing any finite pattern of collisions. The Wilson estimates and Theorem 71.1 give the starting bounds. The logarithmic estimates of Theorem 77.1 control the collision strata, while Sections 88 and 89 control longer RG intervals and separations that shrink with the coupling. We use each result under its stated hypotheses.

The result proves asymptotic PT matching with a common position convention even on these multiple-diagonal normal distributions. We stress again the meanings: it can include, for example, the canonical rotational conventions and the LPT minimal-log field and coupling comparison by

Proposition 79.1 on the inputs, PT kernels and their own normalizations, with this indicated finite point/contact scheme on their collision readings. It doesn’t assert coincident renormalized limits of lattice link products by the same top stencils without the further subtractions, equivalence or explicit conversion to dimreg minimal subtraction, or Ward seagull identities. Those are different additional questions from the asymptotic singularity and operator-product predictions proved here.

### 91. Analytic short-distance comparisons on the relativistic side

[October, p. 732](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=732)

We extend the Euclidean short-distance comparisons of Theorem 71.1 to ordered Wightman functions in the domains specified below. Continuation requires a bound uniform at short distances. The general bound for a tempered distribution could lose inverse powers of physical r, exceeding the precision of the perturbative remainder. A sharper short-slab estimate gives polynomial costs in the logarithm of the scale and permits the continuation. We use Theorem 71.1, Proposition 67.2, the continuum results of Part III, and the represented-density comparison of Sections 62–64, with their stated hypotheses. We may admit further finite requirements and delays as in those proofs.

Lemma 72.1 of Section 72 bounds a position-normalized field inserted between time slices at its measuring scale by a polynomial in the logarithm of the scale. This bound controls the continuation throughout the ordered tube before we compare the analytic functions.

### 92. Leading boundary spectral predictions and an interaction test

[October, p. 736](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=736)

The two-point function of the stress trace has a logarithmic suppression at short distances. In the free Maxwell theory a nonlinear Wick polynomial can have nonzero truncated correlations, but its two-point function cannot reproduce this particular asymptotic. The resulting test applies even to identifications that do not preserve the filtration, the O(4) action, or derivative jets. Positivity also lets us use the Euclidean asymptotic to obtain a leading prediction on the full real Minkowski boundary and for the integrated high-energy spectrum.

Results of this section are for the systems and hypotheses of Theorem 71.1 and use also the pointwise versions there, the stress and rotation scopes of Section 65 and the reconstruction and exact-comparison estimates. They therefore apply to the constructions in that theorem in every vacuum phase, and also to unselected states with the same Wightman continuation data, omitting there the claims that require phase selection.

Proposition 92.1. On these systems: (1) In the measuring frames, the two-point Wightman functions on positions in units of μ^{−1} converge to the free curvature Wick predictions, as tempered distributions (including mixed and tensor components).

(3) Already this one field therefore excludes a vacuum, spacetime and correlation-preserving identification of the local fields of this YM system with any local polynomial fields of the free Maxwell Wick theories (or any of their singlet observable theories), even sending arbitrarily to higher or lower filtration, or allowing arbitrary complex linear combinations of those fields. The exclusion holds more generally against relativistic free fields with masses and finite-order differential polarized two-point kernels of scalar mass-shell form, as detailed below. No abstract net-isomorphism statement without any preservation of fields is claimed; nor is a generalized free field with arbitrary continuous mass law meant here by a free Maxwell-Wick theory. The separated operator systems here also have the independent stress-flux and triangle interaction tests above.

### 93. Excluding realization even by nonpolynomial local fields of the free system

[October, p. 740](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=740)

The trace asymptotic also excludes a realization by nonpolynomial local fields in the free Maxwell system. We require only translation covariance and the relative-locality identity on vacuum matrix elements stated below, not a common word domain or joint temperance with all the charged free fields. This strengthens Proposition 92.1 and covers the specified local-net identifications with affiliated trace fields.

Hermitian Minkowski adjoint. In particular f ↦ T(f)Ω is a tempered distribution in Hilbert norm, f a Schwartz test on ℝ^{4}. For the theorem take the free massless Maxwell theory in four dimensions with any positive finite number of colors or copies, allowing also a compact internal symmetry acting isometrically on the copies, and let ℋ_{fr} be its full vacuum Fock space before any restriction to invariant states. The free copies and symmetry here may in particular be the usual linearized (free) comparison for the gauge-invariant Yang–Mills observable fields. Use Weyl operators W(h) of the free electric components in this Fock realization on spacetime tests, with the real Hermitian convention in real signature; their needed normalization will be recalled in the proof.

Proposition 93.1. There is no isometric identification U of our constructed vacuum theory with, or into, this free Fock theory (or its invariant observable system in its vacuum subspace), intertwining translations, carrying vacuum to vacuum, with even just the following relative locality property. At every f ∈ C_{c}^{∞} and real Hermitian electric test list h supported spacelike to supp f, require

```text
(93.1)                      ⟨Ω_{fr}, W(h)UT(f)Ω⟩ = ⟨UT(f̄)Ω, W(h)Ω_{fr}⟩,
```

inner products linear in the second slot. If identifying with the invariant subspace and its observable system, it suffices to require it for the gauge-averaged W(h), since then both sides have the same values for W(h) already. Also it suffices to require these conditions for f, h in open regions with spacelike separated closures, with the f region arbitrarily small (and the h region may be a union), throughout spacetime. In particular the exclusion covers candidate observable-net identifications preserving translations and the vacuum if they would identify the local Wightman fields (it suffices to require this for the trace) with affiliated local fields on the free Maxwell invariant vacuum Hilbert space: meaning at least that for f supported in a local region, the smeared field and its adjoint on the vacuum domain extend to closed operators affiliated with the free local invariant net there with the corresponding adjoint action on Ω_{fr}. Indeed the averaged Weyl operators with support in a spacelike complement would be in the commutant of that algebra, yielding (93.1), and the condition on the full Fock space works likewise.

### 94. Completion of the construction

[October, p. 745](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=745)

Proof of Theorem 4.2. We choose one Wilson family on which the finite requirements of all five parts hold simultaneously, and then assemble their conclusions.

The Wilson hierarchy and reconstruction. The exact density and source estimates of Parts I and II apply on this schedule. They retain the original periodic Wilson measure, its scalar normalization, and every regular and forced contribution to each marked density. The reference readout fixes the microscopic field coefficients before any limit or translation. Theorem 19.1 and Proposition 34.1 give the full fixed-period limits of the specified normalized vacuum data and correlation functions, and the unique admissible coupling calibration with its local analytic dependence. Theorem 29.2 and Corollary 29.4 give the stated uniform convergence on separated compact sets, including each admitted finite family of lattice derivatives. Auxiliary finite-dimensional comparison data are retained in the common ordered extraction, followed by one infinite-volume subsequence.

Proposition 93.1 excludes the stated realizations in the free Maxwell observable system under its vacuum, translation, and locality requirements. The analytic real-time comparisons follow from

Proposition 91.1 on its specified domains; no passage of arbitrary all-order expansions to the light cone is used.

## VI. Massive six-flavor QCD

### 95. Overview of Part VI

[October, p. 746](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=746)

Part VI extends the Euclidean construction to QCD with six quark flavors, using the SU(3) Wilson gauge action and six Wilson Dirac fields in the fundamental representation. At each scale, integrating the quark fluctuations modifies the Dirac operator and produces a determinant that contributes to the gauge interaction. The bare masses must also be adjusted as the lattice is refined. We therefore need to control the gauge and fermion variables together through the renormalization group (RG) flow.

Choosing six unequal masses. To construct the masses, we must preserve their separation through the RG flow and keep the partition function large enough to normalize the correlations. We begin at equal masses, where the determinant weight is nonnegative. The proof also controls the logarithm of the partition function per unit volume, giving the quantitative lower bound needed for normalization. We tune the common bare mass together with the bare gauge coupling so that the flow reaches a prescribed weak coupling and a positive mass coefficient at the reference scale. Under one RG step, the dimensionless mass grows by the spacing ratio, up to a controlled correction. The one-step bounds and continuity then give suitable bare parameters for every sufficiently fine lattice and sufficiently large even periodic box admitted by the construction.

At each cutoff, we choose lattice representatives by imposing the prescribed normalization and mixing conditions at the reference scale assigned to each finite field system. We use those same representatives in every product at that cutoff. Combining the local RG estimates with reflection positivity gives bounds uniform in the ultraviolet cutoff and volume. We can therefore choose one sequence of finer lattices and larger boxes along which every fixed finite collection of separated correlations converges. This gives a common continuum field system. In particular, a baryon built from three distinct flavors remains a nonzero fermionic field, with the required signs when odd insertions are exchanged.

Momentum exchange and the stress tensor. The free short-distance comparison identifies the local fields. The interaction is visible in the loss of separate momentum conservation. A divergence that survives the field equations has a nonzero correlation with some separated probe. Identifying that probe in advance with a particular curvature–quark vector requires the two estimates in

Bounds from arbitrarily many reflected copies keep the short-distance correlation matrix nondegenerate in every component of the calibrated hierarchy. The local mass identities and the rank of stress divergence persist under that same evaluation. We can therefore choose one component in the full-measure set with a unique invariant vacuum and retain all six mass measurements together with momentum exchange. A lower bound for an ordinary pion only in the vacuum mixture would require a separate argument to give this conclusion for that pion. The residual U(1)^{6} flavor symmetry acts on the fields and can map one vacuum component to another, so the selected vacuum need not preserve every flavor symmetry.

### 96. Massive QCD with six unequal quark masses

[October, p. 751](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=751)

We use the isotropic four-dimensional Wilson regulator with six Dirac fields in the fundamental representation of SU(3). At finite cutoff the gauge field and all six fermion species occur in one normalized expectation. The spatial and temporal periods of the Euclidean four-torus grow in physical units as the lattice spacing tends to zero. The limiting Euclidean space is ℝ^{4}. The mass renormalization scale, whose length is a_{0} = 1, stays fixed throughout.

Theorem 96.1 (Massive QCD in the calibrated axial scheme). For sufficiently weak nonzero reference coupling there is a sequence of six-flavor Wilson theories and a choice of vacuum with the following properties. Their normalized local gauge-invariant correlations have a common continuum, infinite-volume limit. In a selected vacuum component the limiting hierarchy contains mesons and odd baryon fields. It reconstructs a graded local relativistic theory on ℝ^{1,3} with positive energy and a unique invariant vacuum. In the reference-scale field normalization of Sections 104 and 108, six off-diagonal axial measurements give six strictly positive, pairwise unequal quark masses. The separated stress measurements of Section 109 distinguish this theory from independent gauge and quark sectors. The bare masses on the selected sequence are themselves nondegenerate.

### 97. Lattice conventions and the finite theory

[October, p. 752](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=752)

The gauge constructions and estimates of Parts I–III enter with their stated hypotheses. We establish the additional estimates needed for the fermion variables and their joint integration with the gauge field before applying the continuum and reconstruction arguments. This section fixes the lattice geometry, the finite Wilson–fermion functional, and the exact RG transfer used throughout

The finite theory uses one gauge field and n_{F} = 6 Wilson Dirac fields. We first specify the spin, boundary, and integration conventions, since they determine the signs in reflection positivity and in the RG transfer.

Lemma 97.1 (Finite normalization and reflection positivity). Suppose c is even, all six masses equal one real value u, and β is real. Then Z > 0, and the gauge marginal is nonnegative. The functional is gauge and U(6) flavor invariant and has the translation and hypercubic spin symmetries with antiperiodic continuation.

Define the antilinear, order-preserving operation K_{5} on generators by

```text
K_{5}ψ_{i} = (ψ̄J_{5})_{i},     K_{5}ψ̄_{i} = −(J_{5}ψ)_{i}.
```

### 98. Fermion kernels and the running coupling

[October, p. 758](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=758)

The fermion RG calculation uses a comparison Dirac operator adapted to the same sequence of blockings as the gauge field. We evaluate the comparison operator at zero mass and retain the masses in the actual density as separate running parameters. We add the first two curvature corrections to the operator and a quadratic correction to the gauge action, and show that these terms can be carried through the changing scale schedule. A determinant calculation then controls their accumulated contribution to the gauge coupling. All color factors use the normalization of Section 7.1.

We construct the comparison operator by following the massless Wilson covariance through the flat fermion averages. The covariance has a low-momentum pole. Removing that pole algebraically gives a Dirac symbol whose analyticity and positivity can be controlled uniformly over all earlier blocking steps. We then express its coefficients as exponentially local rows and extend those rows to arbitrary gauge fields.

The two gauge arguments are independent because the fermion kernel already has its two endpoint variables. This permits a direct curvature representation. For each gauge input, subtract the gradient obtained by integrating the potential along coordinate-ordered paths from a common site, for example the first fermion endpoint. The subtracted gauge function grows at most linearly on bounded inputs, so the kernel still annihilates its gradient by absolute convergence with moments. Equivalently, one may first truncate the gauge function and then let its support grow. Sliding the edge through the fixed coordinate order expresses the remaining edge value as a sum of plaquette curls over the strips between the two coordinate paths. The number of plaquettes grows polynomially and the path length grows linearly with the original displacement. Substitution into the tensor therefore gives a curvature kernel with a smaller positive exponential width.

### 99. Density transfer with fermion insertions

[October, p. 770](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=770)

This section proves the integration estimate for one RG step with regular and exceptional interactions and auxiliary source parameters. We integrate the fermions by a normalized Wick rule and the gauge variables with the sector decomposition and conditional law of Part I. The support and norm estimates below allow us to use the two operations in the same integral.

Write the density before the step as

```text
(99.3)       e^{v} exp [−A_{m}^{g}(U; β) − n_{F}O^{f}(U) − ψ̄D^{f}(U)ψ − ∑_{i} 𝟏_{𝒢_{X_{i}}}E_{i}(U)] ∑_{𝔟 adm} ∏_{l∈𝔟} K_{l}(U).
```

The field-independent scalar multiplier is e^{v}. The gauge action A^{g} consists exactly of the corresponding clipped base and path terms, with their indicators and the loop term, in (7.4). Retain the same path-label organization and gauge vacuum-step bounds. Use the estimates of Section 98 with their standard or permitted finite-transition constants; in particular the loop bounds here may be fixed after L. The on-site mass coefficient is not included in D, and the curvature saturations are those specified there.

We first integrate the fermions at one step and separate localized matrix terms from exponentially small tails. This preserves the exact products and scalar normalization. The subsequent gauge integration uses the same gauge field for all flavors. The proof therefore needs bounds on their joint integral.

Before any nonlinear use of matrix entries, average the additive comparison formulas over the required symmetries, retaining every transformed path, window, and label. A column cutoff need not respect transposition. We therefore average its short part with the images required by the J_{5}-adjoint and other transformations. Applying the same average to the long part keeps their sum equal to the exact inverse. Each piece is gauge covariant because its path kernels, matrix products, and traces retain complete color and spin blocks. Positions and coordinate-order tests transform with the terms.

Use the gauge sector integration of Lemma 11.1 and Sections 11, 11.1, and 12.1, with all choices of Section 10.4. Its gauge-only exponent is exactly the −A^{g} part at the input coupling, together with the noise factor. Keep its seed requirements, selected Gaussian precision, windows, conditional marginals, and the output base extracted in that measure calculation.

### 100. Local terms generated by the fermion integral

[October, p. 784](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=784)

Continuation of the proof of Lemma 99.1. We now estimate the terms in the regular logarithm that contain no incoming E or K factor. Even on a fixed regular output indicator, some contributing sectors contain exceptional factors. Each such sector still uses the estimate attached to its exceptional factor. The first two cumulants in Section 14 supply the gauge calculation. We identify the additional fermion terms in that calculation and bound the remainder.

Gaussian-pair diagram contains the edges joining the two factors. This statement is used at fixed choices, before taking their variance. The projections, gap, window lengths, and comparison grid inverse for the cut Gram matrix are exactly the gauge data furnished by the parent argument.

### 101. Local Taylor coordinates under the renormalization group

[October, p. 788](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=788)

We now determine how one RG step acts on the local terms that enter both the effective action and the construction of fields. The relevant coordinates are their Taylor coefficients, organized by engineering weight. The estimate below controls the part left after removing coefficients through a fixed weight and identifies the leading transformation of the coefficients themselves.

Gauge these profiles together to radial gauge. The induced fermion transformation preserves the required finite Taylor data and total order, and the local gauge equivalence respects the same antiperiodic lifts. The coefficient vanishes for every such substitution. Polarizing in the separate gauge amplitudes and extracting the exterior fermion coefficient therefore gives the multilinear cancellation, also in the full output fermion-sum norm. For canonical inputs, the same argument cancels all strictly lower weights. Together with the delayed errors and support comparisons, this proves (101.2) and its canonical version.

### 102. Choosing the common-mass reference trajectory

[October, p. 794](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=794)

We first construct a reference RG trajectory with one common effective mass coefficient for all six flavors. We select the gauge trajectory and fermion data together using the coupled estimates. Their blocking data and reference parameters will remain fixed when a one-parameter analytic perturbation separates the six effective coefficients.

Lemma 98.3 and Theorem 9.1 give

```text
|C_{m} − β̄ − b log a_{m}^{−1}| ≤  ∑_{0<v≤m} C_{J_{v}} + n_{F}(C_{L,0}^{mat} + C_{L,m}^{mat}),
```

where the last two constants are the endpoint bounds in Lemma 98.3. Fix a small κ′ > 0. Choose L(J) so that each pre-L allowance C_{J} + 3 is less than J^{−1}κ′ log L(J). After these ratios are fixed, extend the preceding stages and delay each new stage until

```text
C_{L,m}^{mat} ≤ J_{m}^{−1}κ′ log a_{m}^{−1},
```

apart from an additional fixed C_{L} in the initial stage. The delays also include every later-stage estimate used finitely near its entrance, including the adjacent mass allowances and all finite preparatory steps at a change of stage.

### 103. Separating the bare mass parameters

[October, p. 799](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=799)

We perturb the six bare masses in one direction that breaks every nontrivial permutation symmetry among the flavors. We control the perturbation on a complex disk and propagate it through the RG steps of the common-mass reference trajectory of Section 102, retaining all indicators and weighted support bounds. At each comparison the step geometry and the reference representation are fixed. The positivity argument for distinct masses will not use permutation symmetry of the perturbed theory, and the contributing vacuum sectors may vary with the masses.

Use one auxiliary parameter λ, restricting it to the real axis when real masses are required, and bound the absolute Taylor-coefficient sums through the disk |λ| ≤ 2. In addition to the common mass term and the prepared RG data, allow the following terms.

For the selected real λ, all six bare masses are real. The bare torus and coupling satisfy the reflection hypotheses of Lemma 97.1. With its declared seam lift, that lemma gives unnormalized graded reflection positivity for every parity-homogeneous gauge-invariant insertion, including odd insertions, supported strictly in one half with all links internal to that half. Continuous or bounded Borel link coefficients are allowed, and linearity with parity superselection handles sums of parities.

This argument does not require an ultraviolet rate uniform in the volume. It does require common meanings for the observables and volume-uniform bounds for each fixed local test. Distributional continuity, contact products, and the hypotheses for reflection-positive reconstruction require their own bounds beyond this countable numerical extraction.

### 104. Local fields and transmission of observable products

[October, p. 809](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=809)

We now extend the selected real theory of Section 103 to local observable insertions. Along the chosen sequence of lattice spacings and RG parameters we propagate both the finite Taylor coefficients of each insertion and its remaining local terms. Point transport and translation averaging each give their own normalization at a reference scale. The same estimates also control products of insertions. Throughout, retain the symmetry system of the real choices in Section 103.

Impose all further choices of L and subsequent delays on this one sequence. Some estimates below also use parameters chosen after L; their additional bounds require only further delays and impose no new requirement on estimates chosen before L. Let m_{D} be the reference level at which the dimension-D system is first used. Choose the initial stage to admit a sufficiently large range, in particular all dimensions through 8, so that the reference levels for the final mass and first stress tests are zero.

Lemma 102.1 when necessary. The matrix B_{m} preserves curvature and spin counts and maps each weight only to the same or a higher weight. On an equal-weight sector its diagonal is (t′/t)^{l}(h′/h)^{e}, including the unit sector. These leading estimates respect the real structure and symmetries on the transported placements, with the averaging law and its offset transformed as well. Both B_{m} and B_{m}^{−1} have norm bounded by C_{J}. The singleton map is linear on representations with the same padded choices, and its coordinates are those of the actual transferred singleton density. When no precise power of L is being tested, all entries may instead use arbitrary finite-transition bounds.

### 105. Separated correlations and exact field relations

[October, p. 820](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=820)

The lattice estimates still carry a factor exponential in the volume, even for a single local insertion. Reflection positivity lets us distribute this factor over many copies of the insertion and obtain uniform bounds at separated points. We use those bounds to take one common spacetime limit. Exact integration-by-parts identities in the same regulated integral will then give an upper bound on the number of independent continuum fields.

Lemma 104.1 or Lemma 104.2 bounds the weighted sitewise sums of regular and exceptional terms by C_{L}, after the stated support and marker conversions with their multiplicity limits. Global singleton terms cost at most C_{L} per site at those radii. The pressure estimate therefore applies term by term to the absolute sum before the radii are removed. Its exponent uses the full volume v_{m} = c_{m}^{4}, where c_{m} counts the sites along one axis of the torus, even when there are few insertion markers.

The reflected bound is now local enough to take a limit in both spacing and period. The first step is to fit the entire word into reflection cells without allowing any stencil to touch a seam.

### 106. Comparison with free Wick correlations at short distances

[October, p. 826](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=826)

The upper rank bound leaves open whether the proposed physical fields are independent. We compare their finite products with the massless Maxwell and Dirac Wick correlations at selected weak-coupling scales. The local data come from the actual unequal-mass trajectories, with their exceptional-site indicators and the K_{5} conjugation of (97.5) retained in the comparison kernels. We first estimate finite arrays of polynomial insertions in the value norm, then compare these polynomials with fields normalized by point transport and by averaged transport.

The free comparison must use the kernels associated with the actual blocking steps of the selected trajectories. Their conditional covariances describe the degrees of freedom removed at a step, and their other terms transmit the remaining fluctuations from the coarse lattice. At each level, let C_{m}^{sp} = D_{∗}^{(m)}(1)^{−1} be the spin covariance on the antiperiodic grid, acting on all copies and contracting ψ, ψ̄ in that order. For curvature letters, let C_{m}^{gl} be the covariance in (24.1). Here Y denotes the positive plaquette and Lie components fixed above, with the linear centered-curvature test d_{1} on link logarithms, counting normalization, and the metric before coupling rescaling.

The intermediate polynomials can now be used to choose comparison bases for the already constructed lattice fields. Point and averaged transport have different matching rules. We therefore match the same polynomial separately in the two conventions.

The comparison so far used specified placements in reflection cells. To test continuum distributions of the point-normalized Ξ fields we interpolate the positions of the actual bare insertions. Other slots may remain fixed at their prescribed averages. The slab calculation keeps both spin parities throughout this interpolation. In one chosen time axis, require the gaps in the word to be at least c_{2}r_{k}p^{−τ}, with fixed c_{2} > 0 and τ ≥ 0. Retain the oriented stencil lifts and antiperiodic seam, and take the period large enough for all fits. Choose a type-B bound with η_{1} ≥ τ, its pitch and margin small enough to place disjoint strict slabs around the insertions, leaving gaps of that same order and containing every stencil or checked average with adequate margins. All these fits may be made on the fine regulating grid. A point bound can be translated to an arbitrary fitting fine placement; an average keeps its stipulated alignment by centering its slab at the specified position. We establish the required trace estimate on these configurations.

### 107. Physical field spaces and their derivatives

[October, p. 842](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=842)

The preceding arguments have given exact null directions and a short-distance comparison with free fields. Together they determine the rank of the physical field space. We must also identify its position derivatives before using it for the mass measurement and the covariance identities. Throughout, use the full spaces 𝒫_{D} of off-shell coefficient columns at the reference scale, or their indicated transported versions, with the complete graded field systems. Point normalization and averaged normalization refer to the two conventions that fix these reference coefficients by point transport and averaged transport, respectively. All assertions about field classes and their spaces are understood in correlation tests with arbitrary spectators from the indicated hierarchy on its separated domain. When a new normalization convention is introduced, we prove that its fields belong to this same physical hierarchy. Retain the specified flavor and conjugation laws and all corresponding permutations, carrying the averaging powers and residue offsets as required.

A field tested through one engineering weight must represent the same observable when more jets are admitted. The identity of the field slots gives inclusions from W_{D} to W_{D′} whenever D′ > D. A position derivative can be identified by the same procedure after raising the weight by one, and therefore takes values in W_{D+1}.

### 108. PCAC determination of the selected unequal masses

[October, p. 848](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=848)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. We derive it first. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. Six fixed measurements determine six renormalized quark masses at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

An exact variation acts on the entire density with the other insertions already present. Its integral vanishes. For the mass test we need to know how close the observation coordinates of its matched field lie to the physical null subspace. The weak comparison gives the following estimate on any admitted plateau of the specified kind. Let k be its weak observation level, with parameters g_{k}, p_{k}, ℓ, and choose q = k + ⌈A log(1/g_{k})/ log L⌉ with any sufficiently large fixed multiplier for that use. One may use ĝ_{k} or a comparable coupling instead, including in the preceding definition of q. Choose the delay and plateau length so that the weak comparison and all marker estimates apply throughout this interval. Whenever the interval is used in a limiting construction, choose q independently of N, R; comparison with g_{k} may then shift its length by a bounded number of steps. Work in the limiting hierarchy for these comparisons.

To distinguish mass sums from mass differences we need separate variations of the column and barred fermions. For flavors a ≠ b define the following two even equation derivations at level q. Set A = J_{5} ⊗ e_{ab}, using A for this internal matrix only inside these operators. At site x, ℒ_{x}^{c} varies ψ ↦ Aψ and leaves barred fields fixed, while ℒ_{x}^{b} varies ψ̄ ↦ ψ̄A and leaves column fields fixed. Color is unchanged, and the variation of each held field is zero. Each operation is gauge invariant and its result integrates to zero because the corresponding spin trace vanishes, by a change of variables or finite-dimensional Berezin integration by parts. This remains true on densities with other markers and for products of the operations in the preceding estimate. Use dimension four for these markers and the common averaging powers r = (2, 2, 2, 2).

Use the same exceptional merger estimates for the resulting words, retaining the gauge arguments, indicators, and compatibility tests. This proves the simultaneous bounds with fixed polynomial allowances in their singleton bounds and radii. On each marker, keep the equation sign when the components are merged, so its singleton projection is exactly that of the signed difference with the matched field. Both hypotheses of the equation estimate therefore hold. Their constants are independent of the interval multiplier, for example under .5ĝ_{0} ≤ ĝ_{q} ≤ 2ĝ_{0} and the stipulated delays. Taking A sufficiently large gives any fixed power of g in the terminal-coordinate distance to the null subspace. The construction uses fixed-level limits and requires no continuous choice of finite-cutoff Gram-test matrices along this interval.

We now have exact identities for the current divergences in the physical quotient, with their coefficients determined to the required mass accuracy. For the axial and pseudoscalar channels we use the reference fields

```text
𝖠_{μ}^{ab} := 𝒫̃_{3,0}^{[r−e_{μ}]}(h_{0}^{2}(ψ̄_{a}γ_{μ}J_{5}ψ_{b})),     𝖯^{ab} := 𝒫̃_{4,0}^{[r]}(h_{0}^{2}P_{ab}).
```

The factors h_{0}^{2} convert the unweighted jets to the observation-coordinate convention. Let 𝖵_{μ}^{ab}, 𝖯_{V}^{ab} denote the corresponding fields with J_{5} removed. Each current family is nonzero in W_{3}: independent axis flips give the stated count, and the free-quotient rank is exact for every averaging-power assignment. In its off-diagonal channel, the scalar or pseudoscalar in W_{4} is nonzero because the two independent null columns have nonzero weight-four pivots and the channel has the stated rank. It also belongs to the inclusion image of W_{3}, by that channel rank and injectivity of inclusion. All fields retain their multiplicities under discrete-coordinate, spin, and flavor symmetries; their proper rotation laws are verified below.

Proposition 108.1 (The selected masses in the calibrated hierarchy). For the hierarchy constructed above, the masses defined by (108.13) are finite, strictly positive, and pairwise distinct. They obey m_{a}^{ren} = ũ_{0,a} + o_{L}(r_{0}^{M}). The currents in (108.11), together with finite positive changes of the scalar and pseudoscalar units, satisfy all the separated axial mass-sum and vector mass-difference identities on this same hierarchy.

What a comparison of six measurements proves. Suppose one ordinary joint cutoff and volume history has, for the six fixed tests of (108.19), normalized denominators and contact-subtracted numerators converging to the corresponding calibrated D_{ab} and b_{ab}D_{ab}. Lemma 108.2 proves B_{n,ab} → b_{ab} simultaneously on ℰ. The six measured masses then converge to the positive distinct masses of Proposition 108.1, with the explicit stable margins (108.16). This completes the finite-measurement implication: there is no additional infinite-dimensional fitting problem.

Proposition 108.3 (An ordinary local Ward upgrade). Fix one ordinary joint ultraviolet and infinite-volume sequence with nonzero partition functions and preassigned current, density, and subtraction conventions as above. Suppose the normalized inserted correlations of these fields converge on every compact set of separated supports, with the distributional bounds needed to pass the discrete current divergence to ∂_{μ}A_{μ}^{ab}. Suppose there are six finite positive distinct numbers m_{a} such that, for every a ≠ b,

```text
(108.21)                    τ_{n}^{ab} ⟶ m_{a} + m_{b},     ⟨ℛ_{n}^{ab}(α_{n})X_{n}⟩_{n} ⟶ 0
```

for every admitted smooth test and every convergent separated spectator word, uniformly on bounded test sets in the stated distributional topology. Then the limiting ordinary fields satisfy

```text
⟨[∂_{μ}A_{μ}^{ab} − (m_{a} + m_{b})P^{ab}](α)X⟩ = 0
```

with arbitrary separated spectators. If the six nonzero measurements also satisfy the comparison above, these m_{a} are exactly (108.13).

### 109. Momentum balance with reduced flavor symmetry

[October, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=863)

In the free theory the gauge field and each flavor carry a separately conserved stress. To see whether that separation persists in the coupled theory, we compute the rank of divergence on physical tensors and identify the resulting conserved stress direction. Divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same vacuum.

The possible divergences take values in the vector system, where an off-shell direction can disappear upon imposing an equation. The pure-gauge part of 𝒱 has three entries, X_{ν} = ∑_{b} F_{νb} ⋅ ∂_{ν}F_{νb}, Y_{ν} = ∑_{a<b; a,b≠ν} F_{ab} ⋅ ∂_{ν}F_{ab}, e_{g} = ∑_{a,b} F_{νb} ⋅ ∂_{a}F_{ab}. For a derivative off the output axis, the axis patterns require two distinct curvature slots sharing their remaining index. On three distinct indices, the possibilities are F_{νb} ⋅ ∂_{a}F_{ab} and F_{ab} ⋅ ∂_{a}F_{νb}. The definitions and the summed linear Bianchi identity reduce them to the displayed list. The entry e_{g} vanishes by the Maxwell equation but is nonzero off shell; for example, at ν = 0 take only F_{01} = 1 + x_{0}. After this relation, X, Y remain independent. This can be tested on affine free solutions with ν = 0: take either F_{01} = 1 + x_{0}, F_{21} = −x_{2}, or F_{12} = 1 + x_{0}, F_{20} = −x_{1}, with all other independent entries zero. The divergence from the pure-gauge part of 𝒮 has off-shell rank three, using the diagonal tests and the Bianchi identity

```text
∂_{μ}t_{μν}^{g} = e_{g},     t_{μν}^{g} = ∑_{b} F_{μb} ⋅ F_{νb} − 1/4 δ_{μν} ∑_{a,b} F_{ab} ⋅ F_{ab}.
```

To measure momentum exchange we need equation insertions whose coefficients distinguish the gauge and individual flavor contributions. We introduce them by finite changes of variables on the whole density. Their summed identities are then exact for the functionals just constructed. A separate local calculation will resolve the leading gauge and flavor coefficients.

A local change of variables in the full integral gives an equation even when other sources are present. We implement the gauge variation by a finite link shift and the flavor variations by changes of the local Grassmann variables. Keeping them finite allows them to act also on the exceptional terms.

Preserving the exceptional-site predicates. A gauge shift could change an exceptional-site test that the existing representation treats as fixed. To preserve these tests, multiply the shift itself, in both terms of the guarded difference, by a wider cutoff. Use the full shift when the guard-stencil chords are, for example, at most 5t_{q}/8, turn it off starting at 3t_{q}/4, and interpolate with a profile taking values between zero and one. Since a chord changes by at most CΔ, the wider cutoff still applies the full shift anywhere the shifted or unshifted guard has support. The guarded operation itself is therefore unchanged. No plaquette changes its status at the actual hard threshold, even while the shift is interpolated. Selector tests at thresholds ≥ t_{q} therefore keep their status as well. Use such shifts only on the disjoint neighborhoods for multiple choices. Every regular or exceptional predicate on the actual link field remains unchanged.

The calculation uses the graded alphabet, with these variation insertions even. At introduction, a regular term needs only a value norm. On its new indicator, all link and spin arguments are internal with the stated final-exceptional-site convention, including selectors and affected rows, so it has a local Borel representative. Outside that indicator one may use the same internal branch formula where appropriate, or a gauge-covariant Borel extension over the compact fibers of the regular test; on the projected regular domain the value is independent of the chosen extension. Gauge covariance follows from the exact transformations of the shifts, paths, and Lie directions with the invariant sphere measure. Measurability uses only bounded real-link and finite variation tests.

These sitewise bounds use the original path supports with their selector queries. They do not assign a cover factor for every possible variation label; the component sums include only encountered labels, each with its own support. For example, a path uses cover contribution C_{L}(1 + length/𝔯). The same argument applies to spin-kinetic paths because they have only two spin letters with their h weights and the prescribed finite local changes.

The question is whether gauge momentum and quark momentum can be separately conserved. A free short-distance limit does not decide this question: asymptotic freedom makes the interaction small in precisely the regime in which one can compute. We keep the observation scale fixed in physical units while removing the cutoff and increasing the box. The variation estimates of Lemma 109.1, together with the separated Gram estimates of Lemma 107.1, are used on this same calibrated hierarchy. We first compare the divergence columns before imposing the equations of motion, and then pass to physical matrix elements.

Proposition 109.2 (Sufficient criterion for a prescribed curvature–quark test). Fix one flavor, one polarization, and smooth smearing in a bounded positive-time region a positive distance from the reflection plane. Let D be the divergence of its quark stress with the field normalization used above. Take Y from the gauge-invariant mixed vector with polynomial ∑_{μ,A}F_{νμ}^{A}ψ̄_{i}γ_{μ}T^{A}ψ_{i} in that polarization. Use the same local insertions, smearing and fixed physical scale in every box; exact equation terms may be removed on the separated supports. Write S_{j} for the normalized six-flavor expectations on a sequence as in Proposition 105.1. Suppose, eventually, in the chosen units and with a fixed sign convention,

```text
G_{j} = S_{j}((ΘY )Y ) ≥ d > 0,     c_{j} ≥ c_{∗} > 0,
```

(109.3)

```text
|S_{j}((ΘY )(D − c_{j}Y ))| ≤ η < c_{∗}d.
```

Then the limiting separated stress-divergence correlation has nonzero real part, at least c_{∗}d − η. In particular this flavor stress is not separately conserved.

The rank fixes a single conserved line modulo the identity. We still need its relative gauge and flavor normalization in order to identify its action on local fields. In the Ξ comparison frames this line tends to the line spanned by

```text
(109.4)                                    t^{g} + 1/4 ∑_{i} t^{i}
```

in the free physical quotient. Choose a unit vector on the conserved physical line in the Ξ^{H} comparison frame, modulo the unit tensor. The derivative and inclusion matrices of Section 107 approximate the free matrices. The rank of the latter is fixed, so the chosen vector lies within O(p^{−d′}) of their free conserved directions in this frame for the chosen sufficiently large d′. Write x_{g}, x_{i} for its bounded coefficients along the corresponding free stresses.

### 110. Charge maps at a puncture

[October, p. 881](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=881)

The stress family T_{μν} of Section 109 supplies a conserved tensor but leaves its normalization and its action on other fields to be determined. We probe those actions by integrating the stress around a single insertion. To obtain the continuum derivative and rotation maps on all fields, we must show that these fluxes themselves represent physical fields and fix their common scalar normalization. In correlation tests the two fluxes are

```text
(P_{ν}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)F(x) d^{4}y,
(110.1)               (S_{Ω}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)[Ω(y − x)]^{ν}F(x) d^{4}y.
```

Here the puncture may occupy any position in a separated configuration, Ω is skew, and χ_{x} is smooth and compactly supported, equals one near x, and vanishes near every other spectator insertion. Conservation and symmetry on the punctured domain make the tests independent of every cutoff satisfying these conditions.

As in Section 104, require exact coverage of all exceptional sites in each new support for these assembly operations, while retaining every earlier indicator and bound. A component with any recorded exceptional site has the form of an exceptional K entry. If none are recorded, use the indicator that the entire component is regular; the original coverage and separation conditions require this indicator. Disjoint selections of these components with the same coverage reproduce the full extracted polynomial. In particular, λ^{2} = 0 enforces incompatibility between components that use the two distinct presentations of the same tile, whether the c alternative is present or absent. The map preserves parity, and the even stress marker introduces no additional permutation sign when the pair coefficient is extracted.

### 111. No outer torque and exact rotations

[October, p. 888](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=888)

To pass from the stress action at one puncture to a rotation of a whole correlation, we must account for the angular flux through a surface enclosing all insertions. We show first that this flux vanishes for collinear clusters in the infinite-space hierarchy. Comparing smeared low frequencies and using conservation identifies the two contact derivatives whose difference is the torque. This argument works directly in infinite space and applies to all the constructed fields. The angular moment is the one in Theorem 39.1 of Part III. Here the cluster may contain fermions. We give the graded reflection argument and the low-frequency bounds used for this coupled hierarchy. The reflection-character calculation concerns clusters of even total parity, although individual slots may be fermionic. A collinear cluster is a product at distinct positions on one coordinate-axis line through zero, with unit terms allowed, or a finite linear combination of such products on that line.

Theorem 111.2 (Rotation in the same hierarchy). With the normalization in (110.3), P = D on all physical fields. The maps S_{Ω} represent the rotation Lie algebra and integrate to the proper Spin rotation representation, agreeing with the given lifted signed-coordinate actions and with the indicated Pin extension for improper actions. The smooth separated kernels are fully Euclidean covariant with this spin convention. The stress T is an ordinary tensor under this covariance. The current and scalar families used in (108.11) obey their indicated vector and scalar covariance laws.

### 112. Selecting a vacuum without losing local fields

[October, p. 895](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=895)

Lemma 112.2 (Vacuum decomposition). The mixture decomposes into character evaluations S^{α} that are smooth separated graded reflection-positive hierarchies on W. They obey the same interior separation bounds as the mixture, with only the possible loss in Lemma 112.1. Each is covariant under proper Euclidean transformations with the Spin action, respects the conjugation defined by Θ and the parity grading, and satisfies all the field identities established above in these separated tests. These include the calibrated PCAC identities, conservation, and the corresponding flux assertions on the stated hierarchy. The same slab operator bounds hold in each corresponding Hilbert space. For almost every character, the projection onto states of zero Euclidean time energy has rank one.

Proposition 112.3 (Local fields in every vacuum evaluation). Every field class in the calibrated W_{D} persists in S^{α}, for every D and every character α. The separated field identities (108.11) consequently have the same coefficients in every component, and the rank of the divergence of these stress fields is the same in every component. The non-null flavor and parity systems also persist.

### 113. Relativistic reconstruction with fermionic fields

[October, p. 901](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=901)

The input to reconstruction is one hierarchy of joint, local Schwinger functions on ℝ^{4}, including even mesons and gauge fields and odd baryons. It has the separated bounds of Section 105, graded reflection positivity, the proper Euclidean rotation laws of Theorem 111.2, and the slab bounds of Lemma 112.1. These properties concern products in the same state. Continuum Ward measurements on a fixed torus, even at every sufficiently large period, supply only part of this input.

Theorem 113.1 (Relativistic reconstruction). For every character α satisfying (112.3), the local gauge-invariant hierarchy on W with the properties just stated has a Wightman continuation with the following properties.

### 114. Assembly of the massive QCD theory

[October, p. 903](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=903)

We now make the common choices in Theorem 96.1. For each cutoff there is one set of bare couplings and one normalized six-flavor Wilson expectation. The six mass readings, the mixed momentum-transfer measurement and the local field products must all be evaluated with that choice. The pressure selection and marked estimates below supply such a sequence for the calibrated fields.

(4) Select the vacuum and reconstruct the relativistic theory. Sections 109–112 give the rank of stress divergence, proper Euclidean covariance and the time-slab bounds on the same hierarchy. Lemma 112.2 supplies its vacuum evaluations. For the calibrated fields the replicated estimates in Proposition 112.3 persist under every such evaluation. Equation (112.4) uses the same separated tests in all components. Thus the six mass readings and the nonzero response of the separate stress divergences survive together in a component with one-dimensional vacuum space. Apply Theorem 113.1 in that component. This proves

Theorem 96.1 in the reference-scale axial scheme.

Comparison with ordinary lattice pions. The six masses in Theorem 96.1 use the reference-scale axial normalization. To identify them from ordinary lattice pions, the six measured ratios must agree with the calibrated pair sums along the same sequence, with denominators bounded away from zero. The residual from the Wilson term in (108.5) must vanish relative to each denominator.

Proposition 108.3 gives the local Ward identity if the corresponding insertion estimate holds for every separated spectator.

To carry the reconstruction over to ordinary pion fields, it would suffice to match their full hierarchy of normalized gauge-invariant correlations to the calibrated hierarchy, in common physical units along the same cutoff and volume subsequence. The comparison must include derivatives of all orders, reflected products and their slab bounds, with the parity and adjunction conventions of Sections 111–113. One could instead verify the hypotheses of Theorem 113.1 directly for those fields. The identification with the calibrated hierarchy remains open.

## VII. Chiral SU(5)

### 115. Overview of Part VII

[October, p. 906](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=906)

Consider an SU(5) gauge field coupled to left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with either one or three generations and no Higgs field. These are the fermion representations of one Standard Model generation in the usual SU(5) assignment. All generations couple to the same gauge field. For each choice of their number we construct a four-dimensional continuum theory of local gauge-invariant observables. Two predictions of the microscopic theory are visible in its vacuum correlations. An oriented three-current correlation detects which chirality we put on the lattice. The separate gauge and matter stresses have nonzero divergences. Their two-point functions measure the exchange of energy and momentum and give a physical definition of the running coupling.

Conservation and reflection positivity along different lattice axes give the rotation Ward identity at collinear points. Analyticity extends it to separated configurations and restores proper Euclidean rotation symmetry. The infinite-volume state can still be a mixture. Bounds on arbitrarily many reflected copies preserve the short-distance matrices in each component. Almost every component has a one-dimensional vacuum space. In such a vacuum, the four divergences already independent in the free theory and the two matter-stress divergences have a reflected Gram determinant of order g_{k}^{4}. A second measurement uses the full divergence map, with norms given by physical two-point functions. The inverse-square sum of its six positive singular values defines a coupling with the ultraviolet running in (115.3). The two singular values of order g_{k} dominate that sum. Section 147.1 gives both measurements.

### 116. Formulation with a mixed ultraviolet lattice

[October, p. 908](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=908)

We consider m = 1 or 3 copies of left-handed 𝟏𝟎⊕𝟓̅ matter coupled to a single SU(5) gauge field, with no Higgs field. We reconstruct even, gauge-invariant fields, among them the specified bilinear currents. The odd elementary Weyl operator lies outside this system. Reconstruction places no requirement on the individual Euclidean fermion variables to act as fields on the Hilbert space.

Their role ends with the integration. The comparison with Wick fields involves only the physical matter content, which contains neither a scalar multiplet nor any auxiliary species.

Second, comparisons at short physical lengths r_{k} use the finite coordinate changes 𝒞_{k}^{test} of Section 135, with the conventions of Section 139. The comparison basis may depend on k because its normalization follows the projection of the actual fields to the probing scale. The Wick comparisons detect the stated chirality and, together with the equation identities, determine the field ranks as the cutoff is removed. Interaction requires a different comparison. We express the tensor divergences in a vector basis of the same fields and compare their matrix with that for independent Maxwell and Weyl systems. The ranks differ. In the weak coordinates the additional divergence directions describe stress exchange of order the coupling, detectable at sufficiently short fixed physical lengths in the limiting correlations and in the selected vacuum.

Theorem 116.1 (Continuum observable theory of chiral SU(5)). For either multiplicity m = 1 or 3, take the field systems normalized at the reference level with weight bounds d = 1, . . . , 10. The even gauge-invariant generators are 𝒲_{4}, while the tensor and vector tests use the specified systems through weights 4 and 5. Fix any finite m_{∗} ≥ 8 for the supplementary weak product tests. The finite regulator and scale data can be chosen with the following properties.

(2) At each fixed admitted cubic physical period, the normalized correlations have continuum limits along a subsequence; a subsequence of periods tending to infinity then gives infinite-volume limits. These limits apply to all joint smooth compactly supported tests on separated Euclidean configurations and to arbitrary fixed products of the same fields in the finite systems. On 𝒲_{4}, the infinite-volume hierarchy is smooth off collisions, has all moments involving derivatives of the fields there, and satisfies reflection positivity and proper Eu- clidean covariance. The tensor test channel contains the stress field with conservation and the local annular identities (144.1)–Proposition 145.1. Proposition 147.2 gives component states retaining these properties and having a rank-one zero-energy subspace for almost every component. Choose any such component. The ordered prescription (148.1) then gives the vacuum distributions of a real-time observable theory on these fields. The theory has a positive Hilbert space, a common dense domain for products of Schwartz-smeared fields, and operator-valued tempered distributions. It satisfies proper orthochronous Poincaré covariance, spacelike commutativity, and the forward spectrum condition, with a cyclic unique vacuum.

### 117. Fermion representations, pairing, and anomaly tests

[October, p. 913](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=913)

The pairing used to orient the fermion state depends on the color representation. Take V = V_{0} = ℂ^{5}, G = SU(V ), and 𝔤 = 𝔰𝔲(5), and fix the number of generations m ∈ {1, 3}. The two color representations and their sum with generation multiplicity are

```text
ρ^{(1)} = ⋀^{2}V,  ρ^{(2)} = V̄ ,  S_{j} = ρ^{(j)} ⊗ ℂ^{m},  ρ = S_{1} ⊕ S_{2}.
```

We use the same notation for a representation and its Lie algebra differential. The physical lattice fields use this group and these 15m color components. To construct the pairing, fix the fermion phase, and define the layer regulator, we extend the color space by one auxiliary gauge singlet per generation, giving E = ρ⊕𝟏^{⊕m}. On this extended space there is a sphere of symmetric pairings. Use unitary inner products on the representations, with increasing wedges of the color basis orthonormal.

Lemma 117.2 (Properties of the pairing). The matrices M(x) depend smoothly on x, are symmetric and unitary with determinant one, and are equivariant under G × 𝒟 through M(gx) = E(g)M(x)E(g)^{t}, including the generation action in E. They are real under simultaneous conjugation. Maps from spheres of dimension at most five into 𝕏 extend to balls, and their M-images therefore extend through pairings of the same kind.

### 118. Ultraviolet regulator and local kernel estimates

[October, p. 915](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=915)

The plaquette restriction serves two purposes at the cutoff. It enters the bare gauge weight and gives uniform local bounds for the fermion kernel. Throughout we use the fixed group data and the inner product X ⋅ Y = − tr_{V}(XY )/5. A bare finite lattice has four site periods n_{μ}, each a positive multiple of 2B, where B = 2b_{grid}, b_{grid} is odd, and B is sufficiently large independently of the volume. Lengths in this lattice description are measured in units of the gauge lattice spacing. In physical units, use a_{0} = 1 and a_{i} = L^{−i} with L fixed and odd; the gauge spacing at depth N is a_{N}/2. Physical cubes have a common side length R that is an integer multiple of four, subject to further fixed divisibilities below; the rectangular estimates will state their period requirements explicitly. We may take B = 2L^{j_{0}} by choosing the fixed positive integer j_{0} sufficiently large after L; the grid planes are at b_{grid}+ Bℤ in gauge coordinates. Formulas are written on the covering lattice before the four periodic identifications and are periodized as specified below.

Lemma 118.1 (Uniform spectral gap of the Wilson kernel). There are c, C > 0 such that, under a sufficiently small restriction on plaquettes alone, c ≤ |H_{W}| ≤ C independently of the periods. The same assertion holds when the shifts traverse one link rather than two.

### 119. Locally sampled pairing fields and determinant-line orientation

[October, p. 918](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=918)

Orienting the determinant line requires a law for 𝕏-valued pairing fields x conditional on the gauge field U. Paths between these fields give logarithmic changes of the pairing overlap. Comparison disks will show that the change depends only on the endpoints. Reflection at the cutoff imposes a further locality requirement. On a grid of cells of side B, the law on a closed face must depend only on data from that face, so that on the torus the two reflected halves of the Grassmann integral share only variables on their two common boundary planes. The paths and disks are used solely to compare pairings. On a rectangular geometry, covariance under a signed coordinate permutation always means transforming the geometry together with the data.

Lemma 119.1. Choose B sufficiently large and then the admissibility bound sufficiently small. All bounds are uniform in the periods. Use the same assignment rule under translation and between periods, so every term is a function only of its actual face data and the fixed grid choices. The contribution assigned to a plane fixed by reflection across that plane may be chosen separately real.

### 120. Layer regulator, reflection positivity, and Fock representation

[October, p. 925](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=925)

A single coupled integral must serve two different purposes. Its time-slab representation gives the reflection inequalities for pressure and replication in Proposition 131.2 and (134.6). Its Fock representation in Proposition 120.3 keeps track of the fermion state as the spacetime cutoff scales are integrated. Both representations use the site geometry and plaquette cutoff of (118.1), the pairing law, and the short scalar exponent just constructed.

Lemma 119.3, so these weights define a finite positive measure on the shared data. At fixed period sizes, N_{s}, τ, these kernels are bounded functions of the plane data with additional finite channel indices. Integration over joined planes yields products in the displayed channel convention, because every nonzero slab integral has even total degree and the expansions therefore factor. Explicitly, write

```text
K^{Q}[p, I; p′, J] = ℐ_{slab}(f_{I}QΘ_{t}(f_{J}); p, p′)
```

where the right side is the conditional integral over the open slab with the conventions just stated and plane data p, p′. Conditional on their endpoints, slab interiors can be integrated independently, retaining the plane sampling variables specified in Lemma 119.1 and every face needed by a short scalar factor. Data that fail a plaquette admissibility condition still have weight zero. Consequently, joining an unwrapped chain with even insertions is exactly multiplication of the kernels K^{Q}, with each interface channel summed and each interface plane integrated once.

In independent excitation coordinates, therefore, integrate the singlet Grassmann variables against a quadratic exponential with skew matrix −W̄^{−1}, divided by the Pfaffian of that matrix.

### 121. The quadratic gauge system under repeated blocking

[October, p. 934](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=934)

Blocking the nonlinear gauge field requires a quadratic reference problem whose coefficients stay local after arbitrarily many steps. The stationary potentials, their curvatures, and the comparison of fine and coarse energies must each gain specified powers of L in a single step. To distinguish these powers from constants depending on the block size, some estimates must be uniform before L is chosen.

Repeated blocking averages the fine potentials while leaving longitudinal gauge directions degenerate. The Fourier calculation below gives the metric on coarse links by isolating these directions and retaining locality uniformly in the number of steps.

To evaluate the stationary action, we must reconstruct fine potentials and their curvatures from coarse data with the correct scale factors. An extension of the energy comparison from exact curvatures to all two-forms will supply the positivity needed later. Its correction terms must also be bounded for the nonlinear action.

Proposition 121.2 (Interpolation of potentials and two-forms). There are maps A_{g} on gauge potentials and T_{g} on two-forms, from coarse to fine, satisfying

```text
KA_{g} = B_{n}^{(1)∗}K′,  B_{n}^{(1)}A_{g} = 1 − κ^{−1}K′,
```

(121.6)

```text
T_{g}H′d′_{1} = Hd_{1}A_{g},     T_{g}^{∗}d_{1} = d′_{1}B_{n}^{(1)}.
```

### 122. A predictor for arbitrary links and the stationary gauge expansion

[October, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=941)

The blocking step needs a single prescription with two complementary properties. To compute Taylor coefficients near the identity, its response must be smooth and agree to leading order, up to the gauge conventions, with the filters of Section 121. In the integration of Lemma 124.3, the same kernel must be defined at every input and control contributions of the coarse field in terms of fine plaquettes. Restricting the kernel to the domain of its local series would change the integration identity. The construction below gives a chord bound with factor n^{−2} for Lemma 125.2, and a lower bound on the Hessian in the tree gauge slice for Lemma 125.3 and Proposition 122.3. At fixed step size, the stated uniform kernel bounds are independent of the number of completed steps and the period sizes, for periods meeting the fixed margins. The nonlinear claims concern finitely many Taylor coefficients and smooth local branches; convergence of the stationary problem on a complex polydisk uniform in volume is not asserted.

Lemma 121.3, with the last variable dependent by

```text
z_{t+1} = (∏_{j=1}^{t} z_{j})^{−1}.
```

### 123. Transferring the wedge and its excitations

[October, p. 948](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=948)

The blocking map must carry both the occupied wedge and the excitations above it into the coarse Fock space. To iterate this linear map, we need local bounds for its scalar coefficient, for the graph of the transferred subspace, and for the kernels of uncontracted fermion legs. We derive these bounds for compatible capped fields. The reference projections include both physical and singlet color in the pairing calculation. Subsequent integrations use only physical color because the singlet contribution is already present in the state (120.8) from the layer limit.

Even when the excitations vanish, the transferred wedge has a complex scalar coefficient. To put it in the exponent of the density, we need a definite branch of its logarithm. The angle gap controls the modulus, while the normalized determinant-line sections fix the phase.

Proposition 123.3 (Transition coefficient). Put

```text
(123.9)          p_{R} = p_{h} ∧ Γ(ιS_{b})p_{b},     λ_{tr} = ⟨p_{b}|𝒯 p_{P}⟩ = (det_{b}(bS^{2}b)^{1/2})/(det_{A′} S) ⟨p_{R}|p_{P}⟩.
```

On the compatible domain there is a branch log λ_{tr} with local bounds as a scalar sum, uniform in history and volume. Its link and z derivatives through every fixed order obey those bounds. The branch respects the gauge and step-grid symmetries and conjugates exactly under reflection and 𝒞.

After fixing the scalar transition coefficient, ordinary

### 124. Reference fields for the unrestricted RG step

[October, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=956)

The fermion projection and occupied-state section are defined on gauge fields satisfying a curvature cap, while the RG step integrates the noise over the full link group. We therefore need a measurable rule assigning a capped reference to every field, and a local comparison between two capped references that need not lie in the same sector. In both operations, the support includes every random or auxiliary choice used in evaluation.

Lemma 124.1 (A capped reference for every gauge field). For any sufficiently small fixed ϵ_{F} > 0, there are a fixed large integer R_{F} and 0 < η_{F} < ϵ_{F} with the following property. Require every gauge period to be a multiple of a fixed multiple of R_{F}, with the minimum period sufficiently large after these choices. For arbitrary links U, mark every plaquette whose chord exceeds η_{F}. There is a Borel probability law for a field U_{F} satisfying cap ϵ_{F} and equal to U outside a neighborhood of radius CR_{F} around the marks.

At a fixed finite period we may now integrate over the reference laws together with the normalized gauge kernel. The resulting equality passes the entire Fock-valued density, with its insertions, through one unrestricted RG step. The uniform local norm estimates needed for iteration come later.

### 125. An unnormalized bound for one RG step

[October, p. 963](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=963)

The identity (124.7) integrates over unrestricted fine links and produces a density on every coarse field. On either lattice the curvature can exceed the small-field threshold. We need a bound on the full regular correction that also accounts for the regions selected by the actual coarse exceptional-site tests. A contraction suitable for arbitrarily many steps will require a further projection onto the kinetic term and further normalizations.

The expansion around small fields gives no perturbative control near a large plaquette or noise bond. Instead we divide the integral into sectors according to local cutoffs. Within each sector, the action itself must suppress each group of exceptional locations.

Lemma 122.1 bounds those multiplicities by C_{J}, and likewise bounds the noise multiplicities. Chords below the two indicated thresholds use row bounds and contribute at most C_{L}t^{2} per row, with C_{L} now allowed to depend on W_{s}. The absolute matrix row bounds and (125.12) give the same bound for Z^{m}.

Once the energy of the exceptional groups has been accounted for, only the remaining fine links are integrated in local coordinates.

Lemma 125.3 (Bounds for the affine quadratic form). For the stated geometry and any geometric choices: (1) Consider the rows outside distance 2M but within 100M of an exceptional group’s locations. On sector support, imposing only its factors through distance 150M, the local energy sum with (125.21) subtracted in the selected rows has possible loss at most

```text
(125.23)                              C_{L}M^{q}(t^{3} + te^{−c_{L}R_{0}})s.
```

The Gaussian integrals should factor while their dependence on distant bonds remains under control. We therefore change variables with a finite-range approximation to the inverse square root of the affine quadratic form. The difference from the exact inverse square root and its effect on the determinant remain in the density. Throughout this calculation the active set and tags are fixed at the given geometry. All matrices use the ordinary real counting metrics on their rows and columns.

Lemma 125.4 (Finite-range preconditioner). There is a positive operator T that is identity on inactive space and preserves active space, with uniform post-L upper bounds, a positive gap, and

```text
(125.25)                            ‖T − H_{aff}^{−1/2}‖ ≤ C_{L}e^{−c_{L}R_{0}}
```

in exponential position row and column norms. The same estimate holds through each fixed order of stacked unit link directions on the domains of Lemma 125.3(2). Every entry of T depends on numerical data within range C_{L}R_{0}^{2}.

Far from exceptional locations, the affine center cancels the linear response of the selected squares. To use the Gaussian estimates we also need to know where this places the center relative to the small-field cutoffs. Comparing it with the stationary field leaves a quadratic residual and keeps the center on the required plateaux.

Lemma 125.5 (Affine cancellation). For selected rows of (125.21) whose anchors are farther than 50M from every exceptional location, on the good V domains of those short formulas and their buffers,

```text
(125.32)                            |(f + ℒa_{0})_{row}| ≤ C_{L}M^{q}t^{2}.
```

The same bound holds for normalized output derivatives through every stated order in this estimate. Within those buffers, the ordinary linearization in axial-gauge V charts of a_{0} agrees with the relative link increment of x_{∗} in (122.7), up to linear-kernel truncation errors C_{L}e^{−c_{L}R_{0}}. The increment is relative to the copy potential.

We can now bound the interactions left by the Gaussian substitution. The form of the bound depends on the distance from the exceptional locations. Call an elementary row remote when its anchor is farther than 100M from every such location. On sector and chart support, the remote short rows of the energy decomposition (125.13) use the unmasked quadratic branches of (125.2), with neither a flag nor clipping there. Make these replacements at fixed Σ, retaining the sector and chart factors themselves. Long action tails whose m selectors are based in these remote regions may likewise use m = 1. This uses only output masks determined by Σ and the fine-field assertions supplied by the local sector tests. Every long stencil retains its other arguments and tests.

We separate the integrations of factors only after verifying that their complete dependency supports are disjoint. The connected expansion must therefore keep track of the gauge links, Gaussian variables, and auxiliary choices on which each local weight depends. At fixed sector Σ we start with the interaction containing 𝒮_{i} after the Gaussian substitution. We take the new base factor e^{−βS_{t′}^{cl}(V )} and the stated additions to v outside the Gaussian integral. All remaining factors are evaluated on the same field U of Section 125.4.

Lemma 125.6, write each exponential as one plus its difference from one. Do the same for every noncompulsory mask and chart factor, after assigning the duplicate chart protectors below. Those protectors are independent of the optional selections. Keep long action tails with their own selectors and expand them in exponential occurrences. Their kernels are summable with a bound C_{L}e^{−c_{L}R_{0}} per anchor, apart from fixed powers of g^{−1} or M. A product from an ℓ square contains at least one long truncation tail; its path length and kernel norm give this bound. Chord magnitudes are bounded on every link of the path, and the actual m selectors do not increase them. Long determinant tails use the absolute product estimates of Lemma 125.4. These bounds also hold for ordinary derivatives of every fixed order on smooth versions, with fixed additional powers allowed. If a selector m can still test arbitrary U, retain its actual Borel evaluation. This occurs in the group regions of operation (1); a remote m anchor uses the unmasked branch specified above. Every m′ evaluation on V retains the flag predicates required by the geometry. On unmarked V supports, use the unmasked comparisons.

The estimates for ordinary vertices use supports before separate group factors are added, already including all query and status halos. Every required group intersection is therefore counted with that group factor present in the list. Samples in the support are integrated jointly as actual operands; a separate group sum is not introduced for each draw. This also covers a local term of a kernel whose general definition requires a complete capped field. That field may be completed on the actual lattice with its other output flags retained; the local term has the same value because all its queries remain inside its support. Intersections caused by the estimating halos are retained in the expansion.

Lemma 125.7 (Factorization on the output representation). With these expansions, whose absolute justification is given below, integrate every complete component to an even exterior polynomial W_{P}(V, ϕ′). Retain all masks, kernels, order histories, and its final output-flag test. The label P records the group factors with their geometry and assigned terms, the ordinary factor lists, and every required attached kernel, eligibility and resulting intersection. Ordered-list labels may be used with their occurrence factorials and multiplicities. Components are nonempty; there is no weight for the empty component.

To sum the connected expansion uniformly, we must bound every component containing a fixed site, with its exterior-degree weight and all the conditions on its fields. The same estimates must allow differentiation of the regular output. Fix the exponential rates for support in output boxes, with finite margins, before choosing L. Then take L sufficiently large. The bounds in fixed site units for kernels and paths may use rates chosen after L.

Lemma 125.8 (Component bounds). Call a component P forced if its prescribed set of exceptional output sites D_{P} is nonempty. Every forced component contains a compulsory group factor. Such a factor also gives the suppression in item (1) when D_{P} is empty. Use the input representation and all the one-step hypotheses of Proposition 125.1, including (125.8). For the site hit sums in (125.39), use the output generator weight h′ and the marker weights of (125.4). Before choosing L, fix the desired positive output rate A_{out} and an intermediate rate A_{0} > A_{out} + 1, with enough room to absorb the support-size polynomials from changes of anchor and the prescribed derivatives. Choose L sufficiently large for these rates and then u sufficiently small. The following bounds hold.

First apply the preceding joint-integral bounds, then use exponential list weights for every vertex, including distinct labels summed over orders. Interleave independent lists with their ordinary factorials; compulsory group factors may use the same convention because their labels are distinct.

Corollary 125.9 (Suppression at the actual coarse curvature). Under the hypotheses of Proposition 125.1, strengthen the output norm ‖K′‖_{i−1}^{hit} in (125.6) as follows. For each monomial of a forced label α multiply the modulus of its coefficient at V by exp[a_{L}(p′)^{2}H_{t′}(V, D_{α})] before taking the supremum. For some a_{L}, c_{L} > 0 the strengthened norm is at most exp(−c_{L}p^{2}). The same assertion, with possibly smaller constants, holds through the subsequent changes of representation in Lemma 125.10 that leave the threshold t′ fixed.

Lemma 125.10 (Attachments and continuity conventions). Use an output representation with the support rules of (125.4), its actual masks, and a forced bound of type (125.9). Suppose regular kernels are reexpressed so that the old exponent minus the new one, including changes of v and the base, is a sum of terms with the same flag-dependency rules, each requiring an actual flag on its support. The two regular calculations thus agree wherever those difference terms are absent. Assume that the additional terms have absolute formal-exterior site hit bound C_{L}M^{q}p^{q}g^{c} with c > 0, finite reserves in the support rates, and u sufficiently small. Then the density with all its indicators has the new regular representation and the same type of forced coefficients and bounds, allowing a finite loss of rate and a decrease of c_{L} > 0.

### 126. Taylor coefficients without indicators

[October, p. 996](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=996)

For the deterministic part of the regular data, we compute Taylor coefficients in the coarse links using the stationary fine field. The calculation also uses the Hessian in Haar tangent coordinates and the phase-fixed Fock transfer with its input graph. The output includes a Slater graph with two open ends. Here we omit the support indicators. The integrated-step estimate below justifies this Taylor replacement with the actual indicators restored.

Proposition 126.2 (Iteration of the unmasked Taylor coefficients). Use the preceding construction and choices, retaining all its symmetries in the kernels. Take L sufficiently large, and then make the required post-L choices with margins for these constructions. Use the input bounds chosen for

Lemma 126.1 to lift the coefficient to a curvature tensor.

Proposition 121.4 gives H̃′(0) = 1, subtract the stated kinetic term. The curvature template then realizes exactly the remaining quadratic coefficient, apart from the finite-period errors.

### 127. Inheritance of the regular remainder

[October, p. 1001](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1001)

Proposition 125.1 bounds one step, but iteration requires an estimate that decreases the remainder carried in from the preceding scale. We separate this inherited contribution from the deterministic

Proposition 127.1 (Inherited contraction). Under these assumptions, compare the regular output logarithm in Proposition 125.1 for the full E with the logarithm obtained by retaining only E^{d}, making no other change. Their difference has a representation in the analogous output norms bounded by

```text
(127.4)                                (C_{J}/L + o_{u→0}(1))δ_{r}.
```

Here u tends to zero at fixed L, uniformly in the allowed history, period and coupling ratios. Any stated fixed output-rate requirement is permitted in the preceding order of quantifiers; A_{r} need only be fixed before u is taken small. When a comparison changes an indicator domain, retain the forced correction of Lemma 125.10 in the actual step, with the bound of type (125.9). No output extraction is performed in this proposition.

### 128. Recovery of deterministic terms from the integrals

[October, p. 1008](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1008)

Proposition 127.1 controls the propagated fine-lattice remainder. Even with that remainder set to zero, integration produces new regular terms. We must identify their low coefficients with the deterministic kernels and kinetic shift already calculated, and bound what remains.

Proposition 128.1 (Generated remainder). In Proposition 125.1, take the unmarked input E = E^{d} from (126.2), with its translation kernels on the prescribed lifts, full path supports and exponential bounds, and all hypotheses of Proposition 126.2. Include the stated bare-step convention. Use z = 0 and the norms and degree conventions of Section 127. Long and winding terms retain their paths in their supports.

The leading scalar of the exterior coefficient is nonzero on the germ by the reference-comparison and graph-compression gaps. Its logarithm therefore has the displayed expansion with the prescribed phase branch. This saddle estimate is not assigned to integration outside the chosen neighborhood. It is used only for finite-dimensional identities among Taylor coefficients.

Proposition 126.2, summing the terms removes the dependence on tree choice, including in the Fock phases and graph transfers. Individual coefficients at the origin can still depend on the tags. The saddle cutoff used for (128.4) may also depend on them, but its chart boundary cannot affect these coefficients.

### 129. Cumulative kinetic shifts

[October, p. 1016](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1016)

Tuning the bare coupling involves a sum of kinetic shifts, one from each step. A bounded error at each step could accumulate in that sum. We instead express the deterministic correction beyond the logarithm as a difference of regulated endpoint terms. Intermediate endpoints then cancel, even though the determinant coefficient of an individual step need not be universal. Use the deterministic data of Proposition 126.2, with z = 0 in the Fock map and all its actual scalar conventions. The conjugation laws there imply that only the real part contributes to the kinetic coefficient. Keep the gauge dilation n, which may be 2L on the first step, distinct from the spin dilation l = L. In every stationary calculation below, use the analytic predictor branch at the germ.

Proposition 126.2, which gives the stated comparison with s_{C′}. The following mass limit is taken only after this passage to the cover.

### 130. Closing the RG iteration

[October, p. 1024](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1024)

For iteration we must return the unmarked density (125.4) to the bounds (125.8) and (127.1) and to the two normalization conditions of Section 127. This requires normalizing the fermion fields in the output representation and applying the coupling shift to the entire clipped gauge action. Both operations use regular terms evaluated with their actual indicators. To choose the bare coupling by continuity, we combine the deterministic shift of Proposition 129.1 with bounds on all remaining contributions. Propositions 131.1 and 131.2 will use the resulting coupling ranges and estimates.

The family of cutoff integrals must use geometric sizes and field thresholds fixed independently of the continuous trial in the bare coupling. We therefore set the comparison parameters u_{i}, M_{i}, p_{i}, t_{i}, R_{0} by (130.5) and (125.1), reading R_{0} at the scale where it is used, and choose β̄ sufficiently large after the fixed choices below. The startup estimates assume that the actual β lies in the ranges specified at (130.5); the later trial argument ensures this. The comparison values in (130.5) do not themselves fix the bare β.

### 131. Bounds for the partition function at the stopping scale

[October, p. 1034](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1034)

The weight is complex, so an upper bound on the inserted integral alone cannot control a normalized correlation. We first obtain a lower bound on reference cubes. Microscopic reflection positivity then extends the less precise pressure bounds needed on rectangles. Both arguments use the stopped representation of the same density, with its actual cap data, projection length, and scalar convention. Write 𝒱 for the number of gauge sites at the stopping scale and v_{c} = v/𝒱 for the scalar extracted per site. We impose (130.7) and keep the mesh conventions. In particular, a bare cube of gauge side n has spin side n/2.

Proposition 131.1 provides the initial lower bound for Proposition 131.2. Near a flat field, we use a fixed chart determined by the centralizer of its holonomies, with the high-mode exclusions held fixed in that chart. The high-mode determinants and the low-mode curvature estimate (131.4) compare the gauge integral with an identity region using only powers of n and logarithms. On the spin side, we follow the phase of the physical section to toral flat fields and bound inserted overlaps without dividing by the uninserted overlap, so the argument remains valid at its zeros. This gives a lower bound for the partition function with its original complex fermion weight. The resulting pressure bounds are used in (134.5) and (136.10).

### 132. Markers and finite local coordinates

[October, p. 1041](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1041)

To follow one local operator through blocking, we attach a marker to it and test its regular coefficient on finite jets with ordinary-spin and gauge slots. By a column we mean the resulting finite coordinates, including the unit, together with the lists of regular and forced remainders. At a fixed reference level we will prescribe the coordinates of a column originating at an arbitrarily fine cutoff. This requires two bounds on each transfer, one for the error in the coordinates and one for contraction of the zeroth-order remainder. Proposition 132.2 supplies them for (134.1) and Lemma 134.1.

Lemma 132.1 gives fixed-factor regular bounds for these operations. The new remainder support may exceed (132.4), in which case no jet test is required on it. Fix the labelled-sum rules for these coordinate contributions and for all step operations across different columns, so the transfer and its data comparisons are linear in the coordinates and lists.

Matching a field at a reference level requires us to distinguish the motion of its finite coordinates from growth of the surrounding remainder. In the exact step the leading coordinate map comes from one regular occurrence of the marked insertion. We isolate this contribution and bound the rest in the coordinate error and the remainder norm.

Proposition 125.1 and Lemma 125.10 with the actual z chosen by the unmarked construction. Only the unmarked terms undergo the kinetic, wave and scalar arrangements of Proposition 130.1 or startup. Those arrangements retain all indicator corrections in the entire marked formula, with the same forced-list majorants at suitable radii.

### 133. Exact marked systems on the trajectory

[October, p. 1051](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1051)

The coefficients for single insertions do not determine a product after blocking. A connected contribution can depend on several markers, even when their placements remain separated. We therefore control the joint coefficients and show that all markers can be introduced simultaneously by physical operators in the same bare state. Use the commuting markers of (132.2) with a finite index set; their number need not be bounded by D. The markers may have different maximum engineering weights from a fixed finite set, with D denoting the largest. The forbidden subproducts allowed in (125.4) may also be imposed.

Lemma 125.10 therefore preserves the entire marked list; its singleton restrictions are exactly those of Proposition 132.2. For the resulting mixed coefficients at ρ_{s}^{∗}, the available bounds include cover reserves. Even a bound C_{L}(M_{i}p_{i})^{q} with the same divisor convention is sufficient for the next step.

### 134. Normalizing fields and bounding separated correlations

[October, p. 1055](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1055)

The field labels must have the same meaning across cutoffs and in products of different lengths. We first match each lattice insertion at the reference scale, then use reflected arrays to bound the resulting normalized correlations uniformly in volume.

Translations are inherited from the literal grid symmetries, using the separated bound to pass shifted tests to the limit. The words are permutation-symmetric because all fields are even, and the marked-system orthogonal-axis symmetries are retained.

Reflection positivity holds for separated tests in every coordinate direction. Approximate the reflection plane by permitted grid planes, and first use Gram products whose compact supports stay strictly away from the plane and whose fields are separated within each half-word. The same bound controls the shifts to the actual reflected test positions. Positivity of every such Gram matrix passes to both the fixed-period continuum limit and the subsequent infinite-volume limit.

### 135. Field coordinates for the short-distance comparison

[October, p. 1059](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1059)

At each observation scale we take linear combinations of the lattice fields normalized at the reference scale of Section 134. We evaluate their products with the same regulator and partition function used to construct the separated correlations. Free Wick contractions enter through a polynomial approximation on a smaller small-field domain. The configurations outside that domain remain in the exact integral and are estimated with the exceptional terms. When a polynomial subtraction is made in a tile calculation, the same subtraction must be included in the physical product.

In the free calculation we will need both the fluctuations removed at a blocking step and the covariance that passes to the coarse field. The curvature and spin contractions have different projections and ordering conventions.

The comparison basis is chosen through the polynomial coefficients of the physical fields at the probing scale. A smaller good-field domain makes the Taylor approximation accurate enough. To implement that restriction in the coupled integral, we transfer every term lost from the old domain to a term supported on an actual flag.

Proposition 135.3 (Weak coordinates). At level k, remove the encoding factor a_{k}^{D} from the singleton column of a normalized lattice field, using its own maximum engineering weight when necessary. Thus use c^{phys} = a_{k}^{−D}c_{k} and the corresponding remainder bounds. The following calibration is linear for every such column and retains the cone and norm convention of (134.1).

### 136. Weak polynomial bounds on the actual regulator

[October, p. 1067](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1067)

The field calibration fixes the local polynomials to be compared with free contractions. To turn that comparison into a correlation estimate we need bounds through the stopping scale, with the original partition function in the denominator.

Proposition 136.2 (One-tile remainder). For j ≤ J_{1}, the exact regular marked logarithm can be represented with the tile polynomials W_{j,T} as transported tensors on the actual links and slot fields, with indicators for the smaller good-field threshold. Upon restricting markers to one tile, the remaining regular terms have total cost at the radii (135.15) and the new cover norms bounded by

```text
(136.3)                                 C_{J}^{C′_{∗}J_{2}}(p^{−T_{∗}} + g^{c}),
```

for some c > 0. Each polynomial may use one common hull for its label set T, of radius C_{Q}𝔐_{k−j} about one marker anchor, with C_{Q} fixed before L. The multi-tile bounds at (135.15) and the stronger forced estimates hold simultaneously.

At j = J_{1} all ancestors of a tile fit in one region Q_{t} of radius of order C_{Q}𝔐. For type A, their initial diameter before projection was O(r_{k}). We may therefore align the indicators on this common region once more. Use the continuum Wick-normal alphabet with covariances c_{g}, c_{f} from (135.7), evaluating radial-gauge slots on linear closed curvature jets.

### 137. Short-distance correlations and independent local fields

[October, p. 1074](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1074)

The replica bounds (136.10) concern the actual lattice operators. The type A calculation, however, puts them on the observation lattice, whereas the continuum test sums use the finer microscopic grid. We must move the insertions between these grids before comparing the resulting distributions with free fields.

Proposition 137.2 (Short-distance comparison before vacuum selection). Keep the fields chosen by (135.13), and take further common subsequences for their reference vectors at every fixed k as needed. At each admitted period, and then in the infinite-volume hierarchy, these limits give observation bases on the same local field labels before quotienting by null fields.

### 138. Exact equations and the number of local fields

[October, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1078)

Fix a finite system of local fields from Section 134, possibly including several integer upper bounds on engineering weight. Use its separated distributions first at each admitted fixed period and then in infinite volume, in the prescribed order. At each weight bound D, identify a vector of reference labels with zero when inserting it against every separated word from the system gives zero after all positional smearings. This includes the one-point test with no spectator. The resulting space is the physical field quotient.

Lemma 138.1 (Relations among the local fields). For each field system through weight D, the construction gives a linear subspace 𝒩_{N,R} of its reference space at cutoff N with dimension e_{D}. At placements with fixed positive interior margins in the physical replica cells of Section 134, the physical field matched to v ∈ 𝒩_{N,R} satisfies

```text
(138.1)                          Z_{s}(O_{N}(D, v)) ≤ C_{R,L,s}L^{−γN}|c_{N}|.
```

Here c_{N} is that physical field’s own initial coefficient vector, after the marked initial estimate. This is an ultraviolet estimate at fixed R: take N sufficiently large for the period, the finite demands, and the placement margins. Along further common subsequences, the limiting subspaces are exactly the null space of the physical field quotient.

The equation columns therefore satisfy the cone condition (134.1), with K_{J} chosen after these bounds and before L. This holds for all linear combinations in the finite basis. To see it, project their regular coefficients onto the equation basis along a fixed complement respecting weights and slot counts. In the weighted coordinates the leading matrix is triangular with bounded entries and diagonal pivots bounded away from zero by a constant fixed before L, read directly from the Wilson responses and the uncontracted W_{X} openings. All symmetry images obey the same statement, including the separate Fock order in reflection. The o(1) terms are absorbed by taking

When two groups have no such connection, their calculations factor. An unhit even creator monomial passes through the operation in (138.4) with its coefficient unchanged. In particular, the derivative of Ω_{N} may be evaluated on the reference and reordered with that monomial; crossing it gives the even sign. More generally, an operation that acts on a previous group joins its support, while groups with no connecting derivative or contraction commute as whole even expressions. One may keep every ordered excitation term and its sign before collecting sums, including terms that eventually vanish. The marker expansion therefore has connected logarithmic terms on exactly these support unions, as in (133.3). At fixed m′, the permutations, exponential coefficients, and logarithm cost only fixed-order constants. The support rates still control the connected distance between the markers, including after taking invariant or polarized combinations.

The stress and Ward identities require distributional position derivatives of the observable fields. Within the available engineering weights we represent these derivatives by matching actual lattice differences to the normalized fields, then testing the identity on separated configurations.

Lemma 138.2 (Derivative fields). A field in the system with integer weight bound d < D is also represented in the D system whenever both are used. Each first distributional position derivative of that field is represented in the D system as well. These identifications hold in the separated hierarchy, using common further subsequences also at each fixed period before the volume limit. They preserve the stated transformation symmetries.

Finally take common subsequences of the bounded y_{N} coordinates in the prescribed limits. For a derivative, moving the lattice difference onto the smooth test gives precisely the distributional position derivative. Apply the argument to the finite basis systems at once. The identifications are linear and preserve all transformation laws, including the vector action on derivative directions, because they hold in every separated moment test. □

### 139. Tensor and vector fields for the stress-exchange test

[October, p. 1084](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1084)

Free gauge and fermion stresses are separately conserved. To test whether the coupled fields exchange momentum, we compare the divergences of symmetric tensors with their free values and resolve the terms of order g. This comparison requires all tensors with the prescribed symmetries, as well as all vector fields that can occur in their divergences.

Restrict to operators invariant under the flavor group 𝒟. Along with the proper signed coordinate permutations, use the linear flips r_{t}^{ch} = Θ_{t}𝒞. Their action on jets follows from (120.4) and (118.2), with the spin conjugation in 𝒞. A single flip exchanges the chirality slots and transforms the spatial arguments. Two flips give the corresponding spin lift up to a sign, which cancels on even fields. These operations consequently act as the signed coordinate symmetries on the even hierarchy.

Imposing the free linear equations reduces the tensor and vector spaces in different ways. We count the surviving directions and compute the kernel of divergence at zero coupling. The conserved gauge and fermion stresses in that kernel are the directions whose fate at first order will distinguish the coupled theory.

Lemma 139.1 (Free tensor and vector spaces). After imposing the free equations and removing constant tensors, the dimensions of the tensor and vector spaces are

```text
n_{T} = 3 + 2s,     n_{V} = 2 + 2s.
```

Neither channel contains a nonconstant entry of lower engineering weight, even before imposing the equations.

The interaction test must now resolve effects of order g in this divergence map. The earlier o(1) comparison is insufficient: the physical equation relations for the columns used must have errors smaller than this scale. The next section constructs a window with that accuracy. Each comparison is made at an arbitrary fixed observation index i, first taking the ultraviolet cutoff sufficiently fine at fixed period, and then taking the continuum and volume limits in their prescribed order. All estimates through the window remain available in this construction. The resulting first-order test will still use the interacting equation relations; it does not impose exact free equations on local products.

### 140. First-order control of tensor and vector fields

[October, p. 1087](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1087)

The free comparison controls the divergence matrix up to an error that tends to zero, but the two force contributions to the divergence are of order g. We need the coefficient of g and an error smaller than g. To obtain them, we follow the tensor and vector insertions through an interval of order log(1/g) RG steps above the observation scale. Proposition 143.2 uses these estimates to identify the two independent forces.

Lemma 139.1 shows why a growing interval is possible here. Apart from the unit, the two channels contain no fields below their leading engineering weight. The homogeneous part of the transfer may therefore use C_{J} per step, while the first-order contributions generated along the way and their errors may use constants chosen after L. Lemma 140.1 gives this estimate for the equation calculation in Lemma 141.2. Because the more precise representation can distribute the local terms differently from the representation in Lemma 134.1 and Proposition 133.1, Lemma 140.2 compares the coefficients read from these two representations of the same marked density.

The coupling prefactors remain part of this estimate. For example, a marked g^{−2}R_{2} term paired with an unmarked classical term of prefactor g^{−2} has degree five before contraction at first coupling order. With no Gaussian contraction, the full connected kernel vanishes, but the corresponding short logarithm is removed only through its exponentially small raw-kernel comparison. It remains present through the indicator calculations. Its factor g^{−4} is paid in the finite Taylor and curvature conversions; the higher terms start with the bound C_{L}M^{q}p^{q}g^{−4}t_{j}^{6}, which fits the required second-order error. Every indicator realignment, including one for a newly extracted global unit, retains its partner components and marker-radius costs. This produces the actual representation (140.3) with the stated bound on the remaining terms, including their Taylor normalization.

The Taylor coefficients and the Wick normalization are read from local terms. The refined kernel expansion and the ordinary source expansion may use different such terms for the same insertion. We compare what the two procedures give when their marked densities are equal.

Lemma 140.2 (Comparison of exact representations). At an index in (140.1), consider two singleton representations of the same marked density over the same unmarked prescription, with equality on the actual data as in (132.2). Suppose both are bounded by B in the regular and exceptional source norms, including the stated derivative orders. Equality modulo the global unit is also allowed; in that case apply the estimates only to non-unit coordinates and omit the global unit from the assumed bounds.

Proposition 140.3 (Normalization of the physical tensor and vector fields). For the normalized physical fields at observation index i, the Wick normalization of Proposition 135.3, regarded as a linear map from their tensor and vector coordinates d_{i} in (139.1), is

```text
(140.8)                                     1 + O(g^{ϵ_{3}})
```

modulo the unit, with the same a_{i} encoding on the output. Here ϵ_{3} > 0 is fixed and small after the parameter choices. For a tensor with zero input unit, the output unit coordinate is bounded by C_{L}p^{q}. This statement compares the normalization maps; it does not identify the local coefficients of two representations or two matched Euclidean fields.

Lemma 139.1. The curvature and spin factors therefore give exactly L^{−D}, canceling the engineering rescaling. The extra vector (140.5) has the same identity on its force test, while its scalar contraction vanishes by color.

Lemma 134.1, with reference index i, bounds the difference of their transmitted data at i by

```text
C_{L}p^{q}g^{−ϵ_{1}}L^{−γ(j−i)}.
```

This estimate is in the actual support norms, with the same list algorithms. By choosing A′, then L and the weak-coupling delay in the stated order, this bound meets any prescribed g^{Q} accuracy even after the polynomial cost of the Wick normalization test. That cost follows directly from the proof of Lemma 140.2, using g_{i} on the test arguments.

### 141. Exact equations at an intermediate RG scale

[October, p. 1096](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1096)

Choose an index j in (140.1), with j −i sufficiently large as specified below. At this intermediate scale we introduce the vector equation operations of Lemma 139.1 directly into the current density. Their matches to the physical fields must have errors smaller than the coupling at the observation scale.

The current density can contain terms defined by hard field tests. A finite link shift can act on the whole density without differentiating such terms. We use this shift for the gauge equation, with a guard that keeps the relevant links on the allowed branches.

Project all these operations onto the vector symmetry families, including the linear reflection convention. Their integrated physical values are exactly zero. The gauge identity follows by Haar change of variables in (141.1), because the guard is inside the difference; this remains true for a reversed link. The fermion identity is the exact bra annihilation. Apply the operations in the joint algebra of the full current density, retaining any other markers and using disjoint stencils for simultaneous equation choices.

Proposition 141.1 (Joint introduction of the equation operations). At index j, these operations define exact marked data whose complete size for one insertion is at most C_{L}g^{−B_{e}}, for a fixed power B_{e} chosen after B_{q} and before L. The previous vacuum and marked data satisfy Sections 133–134, with the required support reserves and extra regular derivatives at this initialization.

The joint data satisfy Proposition 133.1, including mutually exclusive alternatives that act on previously represented physical columns. Choose the marker radii and envelopes with sufficiently large powers after the present demands. Require bounded site multiplicity and separation at least CM_{j}^{2} for every compatible pair, so simultaneous equation stencils and guards are disjoint. The estimates are uniform in the number of insertions.

A fill query may encounter a cluster of any size. Its buffered support already meets a flag at the relevant fill mark, because the fill threshold is larger than the flag threshold. The cluster continues only through further marks within the fixed query range. Enlarging the corresponding covering K terms and repeating the overlap rule therefore includes every additional fill dependency. On the completed component require that every actual flag there is accounted for by its selected K terms; otherwise assign zero. Every legal contributing selection has this property. A component without a K term instead carries the regular no-flag indicator on its full support.

For a symmetry-compatible ordering, first group the shifted old regular and K terms by their intrinsic supports, using the regular halos and the possibly minimal old K supports. Keep each group’s full antisymmetric site tensor before expanding its slots. Choose priorities within each component for ordering these even groups, and similarly for products of Z_{Λ}. Contractions retain their complete kernels between endpoints, while the order inside each stencil word C_{Λ} is fixed. With no cross-component contraction, shuffling whole groups gives the even sign on both the input and the surviving result. The untouched positive and negative regular terms therefore cancel with the same intersections at every order. The Lie-sphere averages and their gauge transforms also take place within the reached component. Lemma 125.7 then supplies common labels and supports.

Lemma 141.2 (First-order form after the next RG step). Pass the equation data of Proposition 141.1 from j to j − 1 using Proposition 132.2, allowing the alternative representation (140.3). The result then satisfies the first-order estimate of Lemma 140.1. Its leading analytic data are computed at j by the derivative version of the operation with the guard removed, with A_{0}+A_{1} ≤ C_{L} and an additional error at j − 1 bounded by C_{L}M^{q}p^{q}g^{2}.

Lemma 125.10, with a sufficiently small marker radius u_{j}^{B_{∗}}. The unmarked K norm is exponentially small in p_{j}^{2} by Proposition 130.1 and the preceding actual steps. In the one-insertion calculation, every exceptional term from Proposition 141.1 contains an old unmarked K. It therefore retains this stronger bound, even when its estimate includes υ_{j}. Restoring the indicator and marker weights still leaves these terms within (141.4).

Other unscaled scalar exponent derivatives have at least two fields in this vector test after multi-plication by the marked curvature. For the phase current this follows from color invariance at the origin. They are within the error. The derivative of the curvature stencil itself has the same bound because the vector channel has neither a scalar constant nor an invariant single Lie-algebra slot.

### 142. Comparing equation operations with physical fields

[October, p. 1105](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1105)

The identities just obtained hold for equation operations on a blocked density. To see their consequences in physical correlations, we must match those operations to normalized vector fields with an error smaller than the order-g force signal. A second matching argument identifies a centered lattice divergence of the tensor fields with their distributional divergence in the continuum.

Lemma 142.1 (Physical accuracy of equation and divergence comparisons). Assume the foregoing interval requirements. Match the c_{i} coordinates of each equation column to those of a physical vector field at i. The replica bound for this field multiplied by r_{i}^{5} is O(g^{Q}) in the stated type B cells, uniformly over strictly interior placements with the fixed margin.

### 143. The divergence matrix

[October, p. 1108](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1108)

The physical field comparisons resolve the exact equation operations. We must now follow the low-order divergence coefficients from j to i without losing a term of order g, the size of the force to be detected. A transfer law for the relevant coefficients supplies that precision. The Gram estimates then allow us to read the divergence matrix in the physical quotient.

The physical rank calculation depends on only a few coefficients of the vector insertion. We isolate the coefficients already present at zero coupling and the first-order coefficient that couples a curvature to a fermion bilinear.

The free divergence matrix already has a nonzero block. The rank question is whether, on its free kernel, coupling produces independent force directions in the vector quotient. We can test this smaller block because the preceding transfer law and the comparison with physical fields resolve its first-order entries.

Lemma 138.2 represents that derivative in the quotient. Thus equation columns may be removed and divergence stencils replaced by physical derivatives with the stated coordinate accuracy.

### 144. Fusion estimates and local stress-tensor actions

[October, p. 1114](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1114)

Conservation away from coincident insertions leaves open how the stress tensor acts on a local field. We measure that action by integrating its flux in an annulus around the insertion. For the translation and rotation identities, the result must again be a field in the specified physical quotient. We prove this by approximating a product of two nearby insertions by a normalized field, even when both are placed on a much finer microscopic lattice. The same estimate will identify the action on the finite weight systems.

Corollary 144.3 (Annular responses remain in the field system). On the period hierarchies, the responses (144.1) define exact physical field classes with

```text
(144.3)                       P_{ν} : 𝒲_{d} → 𝒲_{d+1},     S_{Ω} : 𝒲_{d} → 𝒲_{d},
```

for d ≤ 5. These maps on quotient labels are linear, equivariant under the stated finite symmetries including conjugation and flavor, compatible with the inclusions, and zero on the identity.

The annular response itself is independent of k once the annuli fit, by conservation and cutoff independence. A finite set of smooth detectors separating the target quotient fields therefore proves convergence of the predicted coefficient vectors. Testing at any other separated positions identifies the same limiting field on the whole period hierarchy, including the point response where the representatives are continuous.

### 145. Stress normalization and angular algebra

[October, p. 1121](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1121)

Integrating the stress around an insertion gives a field in the same physical system. Modulo the identity, the conserved stress spans a line whose scale and orientation are still undetermined. We fix them by comparing the annular response with its free value and using trace invariants of a rotation triple. We then determine the angular algebra and identify the translation action with differentiation.

Proposition 145.1 (Local Ward identities). Use the cubic-period field systems and annular maps of Corollary 144.3, with the weak comparisons on all required finite weight systems. Make the preceding choices before L with sufficient reserves, including small ϵ_{0} and a sufficiently small exponent ε_{rep} in (136.10). On every admitted period R, the conserved tensor T has an orientation and normalization for which

```text
(145.1)                P_{μ} = ∂_{μ}  (𝒲_{4}),     [S_{Ω}, S_{Ω′}] = S_{[Ω,Ω′]}  (𝒲_{d}, d ≤ 5),
```

where ∂_{μ} is now the position-derivative map on these fields. The angular action integrates to SO(4) and agrees with the specified proper signed action on labels. In this action, the centered tensor T transforms as a symmetric rank-two tensor.

Proposition 137.2 gives the joint free limit in these finite systems. Means converge by the same estimates when centering is used.

### 146. Continuous Euclidean symmetry from the stress tensor

[October, p. 1128](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1128)

The local Ward identities account for the angular response at each insertion. When these identities are combined, a flux remains through an outer annulus. A global rotation identity requires that flux to vanish in the infinite-volume limit. We prove the vanishing for collinear insertions and extend the resulting identity by analyticity.

Proposition 146.1 (Global angular identity). In the infinite-volume limit of Proposition 145.1, the separated hierarchy of 𝒲_{4} fields and all their fixed derivatives is proper Euclidean covariant. The fields carry the ordinary-spin SO(4) actions of that proposition, and derivatives carry the corresponding actions on their derivative indices. Reflection positivity holds with the transported adjoints. Thus Proposition 147.2 below applies to these same fields with the full proper Euclidean laws.

To estimate the outer flux on a torus, we compare spectral bounds obtained with different coordinate axes as Euclidean time. The stress symmetries select a particular reflection character of the cluster of insertions.

For sufficiently large fixed C, K_{j} is positive definite. The full function 1+cos(q_{j}t) has nonnegative

The spectral estimates constrain the flux through the stress autocorrelation at small period frequencies. Conservation controls its divergence there, up to a term supported where the two stress insertions coincide. We first remove the corresponding local term.

### 147. Vacuum selection and retention of local fields

[October, p. 1134](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1134)

Write S for the 𝒲_{4} hierarchy of Propositions 145.1 and 146.1, together with the spacetime derivatives constructed there. It contains every fixed separated product in this system. Take y = x^{4} as time. Let R_{g} be the proper rotation action on labels, Θ the full time reflection, and J its antilinear label part. For a rotation g in a time-space plane, acting on both positions and labels, Θg = g^{−1}Θ.

The divergence calculation distinguishes the total conserved stress from the stresses of its gauge and matter constituents. We can measure the exchange in the selected vacuum using only two-point functions. For each generation count there are two species stresses, one for each representation, with the generations summed in each. We first exhibit a determinant that detects both. We then extract the strength of the exchange directly from the physical correlations, without choosing the species stresses as a basis.

Corollary 147.7 (Obstruction from the physical exchange coupling). In any selected component, the tensor fields and their first derivatives admit no assignment to fixed fields with the same unit, adjoints and reflected two-point functions for which all these Gram entries are finite sums of real powers of ℓ with constant coefficients. In particular they cannot be realized by fixed finite local Wick polynomials, with finitely many derivatives, in ordinary massless free scalar, Maxwell or Weyl fields in the free vacuum.

### 148. Relativistic local observables

[October, p. 1142](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1142)

On a component with a unique vacuum the ordered Euclidean fields can be continued to real time. The even fields must act in a common positive Hilbert space, and the field distinctions already detected by separated Euclidean tests must persist under continuation.

Proposition 148.1 (The relativistic theory). Choose a component ξ whose vacuum is unique, as in Proposition 147.2. The hierarchy S_{ξ}, with the field, derivative, and proper rotation conventions above, has a Wightman realization given by its ordered-time boundary values. Its algebra contains the specified even fields and has a positive Hilbert space, a common dense word domain, proper orthochronous Poincaré covariance, spacelike commutativity, and forward-cone spectrum. The vacuum is cyclic and unique.

The same result gives convergence when some gaps remain fixed. The half-space frequency support follows by sending one gap to infinity. The Euclidean rotation identities continue to Lorentz Lie identities: the time-space label generator becomes −iS_{ω}, which commutes with J because J is antilinear and anticommutes with S_{ω}. The trivial 2π spatial action allows the integrated representation to descend to the proper orthochronous Lorentz group.

### 149. Common parameters

[October, p. 1144](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1144)

Proof of Theorem 116.1. For each stated generation count, all estimates must hold on one regulator and one trajectory. In particular, the accuracy needed in the growing observation windows must follow from a single choice of L for all later probes.

Choose E_{∗} in (135.15) using the choices in (135.14) and the required reserves. Restoring one tile’s markers in the principal comparison of (136.11) has largest factor p^{m_{∗}(E_{∗}+λ)}. Require T_{∗} > m_{∗}(E_{∗} + λ) + 6, with enough margin for (135.4) by taking its finitely many σ values sufficiently small. At these fixed powers, choose n_{f}, n_{g} so that both truncation terms in (135.11) fit after every required probe-coefficient factor. Its g^{c} term fits all these fixed p-power tests. Only the specified finite systems are used. Later differentiation of the hierarchy on nested annuli requires the already established normalized annular relations and further applications of the same separated-product bounds to the fixed normalized field generators.

Follow the phase-comparison order in Lemmas 119.1, 119.3, and Proposition 123.3. Increase B after L to meet the finitely many slowness and subtraction requirements, then reduce caps and increments to ensure compatibility. Choose ϵ_{F}, then the fixed clipping in (124.6), followed by the fill thresholds and ranges, with bare cap ϵ_{b} < η_{F}. Choose the post-L analytic bounds of the storage lemmas in their proof order, in particular the classical widths and bounds at degree three and then four. Their leading contractions still use pre-L constants. Choose the post-L bounds of the sector operations, including any post-L large threshold W_{s}.

Periods and finite cutoffs. Choose physical periods on one common multiple grid satisfying the native divisibilities already at level zero and the minimum-period conditions for the trajectory and source estimates. The integer refinements and (132.1) permit this. The margins can increase with reserve at finer levels because M_{i+1}/M_{i} ≤ 2 and L is sufficiently large, including the first bare-gauge refinement by 2L. Choose the numerical constants in the size conditions before β̄ and impose those conditions with the resulting M_{i}. The upper cube-size bound in (131.1), with its fixed exponent and multiplier, is required only for the anchor cubes of Proposition 131.2. Physical testing may therefore use larger periods without a new coupling choice. Auxiliary rectangular periods stopped at finer pressure levels may also use the subdivisions specified in Proposition 131.2.
