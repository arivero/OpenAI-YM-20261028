# The Wilson lattice and continuum fields · working abridgment v6

November supplies the common sections. Selected October sections record variant statements, and each chiral construction is identified by edition. Section numbers refer to the original. The links identify the source PDFs. The final paper gives a continuous exposition and typeset equations.

## The question and the construction

### 1. Introduction

[November, p. 4](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=4)

With the continuum correlation functions in hand, the next step is to show that the resulting theory has the structural properties expected of a relativistic quantum field theory. Its observables should act on a Hilbert space with a positive inner product, and time evolution should be unitary with nonnegative energy. The theory should respect spacetime translations and Lorentz transformations, and observables in spacelike-separated regions should commute. We also require a unique translation-invariant vacuum in the chosen phase, and local observables that create states distinct from that vacuum.

Part V relates these predictions to the perturbative calculations conventionally used in Yang–

### 2. Classical and quantum Yang–Mills

[November, p. 8](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=8)

Before describing our construction in detail, we first begin with a review of classical Yang-Mills theory and the difficulties associated with its quantization. Classical electromagnetism is described by Maxwell’s equations, which, in traditional nonrelativistic notation, are

```text
𝛁 ⋅ 𝐄 = ρ,  𝛁 × 𝐁 − ∂_{t}𝐄 = 𝐣,
```

(2.1)

```text
𝛁 ⋅ 𝐁 = 0,  𝛁 × 𝐄 + ∂_{t}𝐁 = 0.
```

with 𝐄 and 𝐁 the electric and magnetic fields respectively, ρ the charge density and 𝐣 the current density.

For correlation functions of separated elementary field insertions, the leading “tree-level” connected contribution is finite. However, higher-order Feynman diagrams include loops of Gaussian two-point functions, or propagators, connecting different interaction vertices. When two interaction points approach one another, the propagators joining them and their derivatives become singular. Integrating over arbitrarily small separations can therefore produce an ultraviolet divergence.

### 3. Objects and conventions

[November, p. 14](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=14)

We specify how the cutoff fields are normalized and what their continuum correlations must satisfy. These conventions fix the meaning of the existence theorem, from the finite Wilson measure to the fields in a vacuum representation.

At each cutoff we need a common set of labels for the local polynomial fields. Radial gauge gives two gradings of these labels, one by engineering weight and the other by the number of curvature-jet factors.

The coefficients of a microscopic cylinder vary with the cutoff. We identify the same field at different cutoffs by prescribing its coefficients after exact transfer to a common reference level. This fixes finitely many coefficients while retaining the full transferred insertion, including its remainder.

The discrete lattice symmetries fix the adjoint on the cutoff fields. We express their action in reference coordinates and use that adjoint to formulate reflection positivity for the limiting correlations.

We normalize the stress tensor by its flux across a shell enclosing a local insertion. Its translation flux differentiates that insertion, and its angular flux generates rotations. The identities below specify both actions and the continuous Euclidean covariance asserted in the theorem.

The same analytic function gives the Euclidean correlations at ordered imaginary times and the tempered Minkowski distributions at its real boundary. Positivity of the boundary distributions then gives the Hilbert space on which the local fields act.

### 4. Main theorem

[November, p. 22](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=22)

The main theorem identifies the continuum fields obtained from the Wilson cutoff measures. We first specify the lattice spacings and the running coupling along the chosen trajectory. The reconstruction criterion can then use those data as hypotheses independently of the existence theorem.

Definition 4.1 (Wilson trajectory data). Wilson trajectory data consist of a length schedule, an admitted period list, Wilson cutoff measures, and selected blocking histories in the sense of Definition 3.1, with the following properties. The lengths satisfy a_{0} = 1 and a_{m} = a_{m−1}/L_{m} for every m ≥ 1, where each L_{m} is odd and at least three, and a_{m} ↓ 0. They also satisfy a_{m} ≥ c_{∗}a_{m−1}^{2} for every m ≥ 1 and some c_{∗} > 0. With s_{m} = log a_{m}^{−1}, they satisfy log L_{m} = o(s_{m−1}) as m → ∞. The schedule is independent of R, and the admitted periods form an unbounded list of integers divisible by four.

Theorem 4.2 (Euclidean Wilson construction). For the compact group and faithful unitary representation fixed above, there exist Wilson trajectory data and local cylinder fields with the following properties.

Parts I–V use the original periodic Wilson law and one common admissible schedule. The volume limit remains subsequential; equality of distinct phases and uniqueness of the unselected vacuum are not asserted. There is no mass-gap claim. The dimensional comparison uses the specified continuation and physical projection of composite operators, and concerns separated configurations. The contact prescription does not identify arbitrary dimensional minimal-subtraction contact terms or assert arbitrary multiple-contact Ward identities. The real-time comparison is restricted to the domains and orders just specified.

Parts I and II construct the Wilson family and its renormalized correlations, including the full ultraviolet limit at fixed period. Part III reconstructs the relativistic theory and proves vacuum uniqueness in every character phase. Part IV constructs the OPE, treats nested products and contact extensions, and compares the coefficients in a position-space scheme. Part V relates this scheme to conventional subtraction prescriptions and derives the further perturbative and real-time consequences. In Section 94 the proof chooses one schedule meeting these finite requirements simultaneously. The continuum reconstruction it uses has the following general form.

### 5. Euclidean reconstruction criterion

[November, p. 24](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=24)

Continuous rotations can be recovered from local information about the Euclidean hierarchy. We first state the three groups of hypotheses that imply rotation covariance. We then give the additional hypotheses needed to reconstruct the relativistic theory from the Wilson correlations.

Hypothesis 5.2 (Cutoff family and extracted hierarchy). Use one set of Wilson trajectory data as in Definition 4.1. Use microscopic gauge-invariant cylinder labels with the exact reference normalization of §3.3: the readout is that of the placed and blocked one-insertion density, including the global unit and weighted canonical coordinates, while projection-null regular terms and forced terms remain separate. The labels have the stated translations, signed-coordinate symmetries, and conjugation, including the tensor sign in time reflection.

## I. The Euclidean measure and its continuum limit

### 6. Overview of Part I

[November, p. 29](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=29)

We begin by building the family of lattice theories from which the continuum Yang–Mills fields will eventually emerge. At any fixed lattice spacing, the Wilson model defines a probability measure in a finite box with periodic boundary conditions, and its plaquette action discretizes the classical Yang–Mills action. The challenge is to relate Wilson models at progressively finer spacings, adjusting the bare coupling while keeping their physics at a fixed reference scale under control.

To describe these theories at a common physical scale, we coarse-grain each fine lattice to the reference scale using the real-space renormalization group (RG). At each RG step, we introduce links on a coarser lattice and obtain their effective action by exactly integrating out the fine links. The one-step stability estimate ensures that this coarse-graining succeeds from arbitrarily fine starting lattices: after each step, the local interactions in the effective action satisfy the bounds required for the next. We choose a common sequence of lattice spacings and tune the bare coupling for each starting lattice to impose the same renormalization condition, a prescribed coupling at the reference scale. Within this family, the bounds on local interactions at any fixed scale are uniform in the ultraviolet cutoff and volume. Part I also proves convergence at fixed volume. In each sufficiently large admitted periodic box, the effective coupling and the normalized local interactions at any fixed RG scale converge along the full sequence of ultraviolet cutoffs. Part II supplies the source estimates needed to construct local observables and obtain convergence of their continuum correlation functions.

In regions of small curvature, we fix a local tree gauge. The stationary expansion near the identity identifies the leading classical curvature terms; its quadratic fluctuations give the one-loop determinant and the leading logarithmic running of the coupling. To bound the exact integral, we use a local Gaussian reference whose mean and covariance are constructed from linearized equations on finite windows. At fixed coarse links and auxiliary choices, its typical fluctuations have size g and its covariance has finite range. Exact density-ratio estimates control the difference between this reference and the original integral. The resulting local bounds are independent of the number of preceding RG steps, and Gaussian tails control large amplitudes.

The choice of lattice spacings follows the order of choices in the stability estimate. For any fixed number of link derivatives and any prescribed rate of spatial decay, we fix the required local prescriptions and analytic widths, then choose the spacing ratio large enough to suppress the inherited remainder. At that fixed ratio, sufficiently weak coupling controls the new interactions. The comparison couplings ĝ_{m} become smaller toward finer lattices. At those finer scales, the weaker coupling lets us control more link derivatives and establish faster spatial decay. The bounds on ε_{m} allow us to choose a common sequence of spacings for which these estimates hold throughout the allowed coupling intervals. We fix this sequence before tuning any bare coupling. Along it, the estimates eventually provide the bounds needed for any fixed finite family of observables in Part II.

### 7. The block kernel and the admissible Wilson density

[November, p. 36](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=36)

We construct a predictor for each coarse bond from nearby fine parallel transports. Where the block rule samples a frame or path, the prediction also depends on that choice. The normalized kernel gives the conditional law of the coarse links about these predictions. Integrating over the fine field then gives the coarse marginal of the represented Wilson measure. To take another step we need to know which regular and large-field terms this integration generates. The one-step theorem specifies their coefficients and bounds. The following sections construct the linear and stationary data it requires, and Section 16.1 uses the theorem to choose the scales.

A vacuum step needs two kinds of data from the fine action. Its quadratic part determines the linear blocking kernels, and its stationary expansion determines the coefficients of the coarse action. We give the norms, parameter dependences, and path conventions for both before constructing the kernels in Section 8.

Theorem 8.1 supplies the linear data and the flat stationary claims; Theorem 9.1 establishes the higher classical and loop matching. When several adjacent levels are scheduled, the hypotheses may be imposed with stronger constant and width clauses. The scale-history rules below specify which neighboring requirements are fixed together before the corresponding choice of L.

Each term in the density depends on links and may also carry discrete records, including flags for failed local tests. Its support specifies which finite data can enter its coefficient. The support and exclusion rules then determine which terms may appear together in the same integral.

The cover number alone gives no path-length bound. Internal history and choice labels also remain after a numerical field argument cancels, because they still determine predicates and compatibility.

### 8. Wilson linear data and exterior lifts

[November, p. 47](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=47)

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

[November, p. 75](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=75)

Near the identity, stationarity determines the fine field for a given coarse field. Substitution in the action must reproduce the prescribed coarse quadratic term, with controlled cubic and quartic curvature corrections, if the next blocking step is to use the same construction. Starting from the Wilson action, we establish this matching through fourth order on every admitted period. We then compare the Gaussian determinants with the normalization induced by Haar measure on the slice. The comparison identifies the shift in the kinetic coefficient and bounds the one-loop curvature kernel that remains. We propagate this bound along the trajectory in a later section.

The block integral fixes a tree gauge, but an individual tree obscures translation covariance. Introducing a frame at each coarse site lets us write the same stationary problem before choosing the tree. Centered frames are convenient for estimates. The explicit change back to the tree slice identifies the stationary action and fixes the normalization of the determinant.

The stationary inverse and the later local comparisons require estimates in counting norms. A frame depends on paths of length O_{J}(L), whereas the bond mean averages over O_{J}(L^{4}) sites. The bounds below make this balance precise by counting how often each fine edge enters those paths.

The quadratic stationary field determines the cubic coefficient directly. Its quadratic correction contributes one exchange term at fourth order. We derive these formulas, estimate their translation-summed kernels, and then express the matched coefficients as gauge-invariant curvature terms.

Lemma 9.2 and Cauchy’s estimate bound the fixed cubic and quartic derivatives of the bond map.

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

[November, p. 109](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=109)

We localize the energy on the prescribed tree slice. For each tree choice, gauge the fine field into the slice by transformations fixing the block roots. Once the tree links are fixed, the other links change by fixed left and right multiplications. Product Haar probability on them is therefore preserved, and integrating the tree links gives one. These transformations act on the density, predictor, and recorded criteria together. The mismatch and defect estimates concern their values on this common slice and make no separate covariance assertion about an individual row when the fine field alone changes.

An axial gauge makes the relation between plaquette curvature and link displacement explicit. The analytic branch results in §8.7 and Lemma 9.2 supply the predictor derivatives near the identity. The following geometric estimates hold for arbitrary real fields and for either the selected minimizer or the selected axial fallback.

The affine squares define a Gaussian precision on the active link coordinates. We will construct from it a covariance with finite range and exact density ratios. The construction keeps the frozen values and every boundary row of the precision, together with the larger data sets needed to select rows and local inverse windows.

The Gaussian construction requires a spectral gap, exponential decay of matrix entries, and controlled dependence on V . We state those estimates using one distance and one convention for derivatives.

Even though the inverse precision decays exponentially, it still couples arbitrarily distant links. We approximate each inverse column on a finite window. Symmetrizing the resulting columns gives the covariance of our Gaussian reference, and applying their transpose to the source gives its mean. We retain both approximation errors in exact expansions of the determinant and density ratios.

Far from the seeds and frozen links, the selected affine rows coincide locally with those of the sector without holes. The Gaussian mean there approximates the linear stationary field. This controls the actual group-valued inputs of a local test. If the Gaussian fluctuation is small on every input, the reconstructed field lies in the analytic region of the test.

Lemma 10.8 (Remote prediction and guard estimates). Let e be a remote fine coordinate. Choose B_{ext} to equal the gauged V logarithms on a patch of radius at least 3𝔯 about all required positions for e. One may, for example, keep them through radius 5𝔯 and cut off to zero by 10𝔯. The extension can have sup norm C_{L}𝔯^{C}t, with the same bound for its normalized V derivatives through order k. A rectangular box of gauged output-link logarithms continued by zero is one such choice. For a short plaquette or noise stencil, one extension about its full patch can be used for all needed fine coordinates.

### 11. Exact regrouping of the density step

[November, p. 133](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=133)

To prove Theorem 7.1 we must express the blocked density in the same form as the input, with improved local bounds. This takes two connected expansions. In each sector selected by the actual cutoff fields, overlapping local factors form connected components that we can integrate separately.

The logarithm of the resulting gas has its own connected expansion. Together the two give the new local potentials and flagged terms. The next sections bound them. This decomposition also retains configurations with small plaquettes and nontrivial periodic holonomy.

The preceding support rules allow connected collections of overlapping factors to be integrated separately. The remaining sum is over disjoint component supports. The construction keeps the predictor probabilities and every eligibility condition in the local coefficient, so summing these coefficients reconstructs the blocked density. At fixed V , the common sector contains every actual output flag, including when the fine and noise seed sets are empty.

Lemma 11.1 (Exact first integrated gas). For a finite truncation of every local factor list, grouping the corresponding truncated integrand gives the component expansion described below. Assume the absolute convergence bounds of §12, which permit passage to all path, chain, ratio, and incoming-potential labels. Then the output unnormalized density relative to product probability Haar measure on V is the scalar (11.3), times e^{−β𝒜_{base,t_{c}}^{b_{c}}(V )}, times

```text
(11.9)                            ∑_{{Γ}: ⨄X_{Γ} pairwise disjoint}  ∏_{Γ:𝖣_{Γ}=∅} u_{Γ}(V )  ∏_{Γ:𝖣_{Γ}≠∅} d_{Γ}(V ).
𝖣_{Γ}=Bad(V )
Γ
```

The sum is over finite families of component labels Γ. The label records the selected local factors and discrete choices, X_{Γ} is its geometric support, and 𝖣_{Γ} is its recorded set of output flags. Distinct labels remain distinct even when they have the same support or coefficient. A regular component has 𝖣_{Γ} = ∅ and coefficient u_{Γ}; a flagged component has a nonempty 𝖣_{Γ} and coefficient d_{Γ}. The regular coefficient contains the indicator 𝟏_{𝒢_{X_{Γ}}}(V ), where 𝒢_{X} = {Bad(V ) ∩ X = ∅}. The flagged coefficient contains the predicate 𝖣_{Γ} = Bad(V ) ∩ X_{Γ}.

### 12. Uniform gas estimates

[November, p. 148](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=148)

The component representation in Lemma 11.1 becomes useful once the sum over all local factors is absolutely convergent. We assign each optional factor a summable weight, including the derivatives required for regular output terms. The resulting component bounds let us take the connected logarithm and restore the hard exclusions.

For an unscaled exponent, the 𝒞_{2} loop has two curvature arguments, and the regular Haar logarithm is even with its constant removed. In each complete component-diagonal trace, the local logarithm’s constant cancels its flat counterpart with the same tree tags and projection decisions. Its linear coefficient is invariant under the same color rotation at every site. Such a coefficient would be an invariant linear functional on the simple gauge Lie algebra and therefore vanishes. This proves the degree and grade table.

Different selected complements can signal the same large Gaussian coordinate, even when they use different supports or different block gauges. Multiplying a tail bound for each occurrence would count one rare fluctuation several times. We therefore group the factors by the physical coordinate responsible for the tail. Its single tail estimate must hold together with the seed and density-ratio estimates under the same conditional Gaussian law.

Lemma 10.8 to the remote evaluation and transferring the differentiated directions from the connected anchor. Equivalently, the needed estimate follows directly from Lemma 10.6 for a = ā+gZ at fixed Z, the unchanged held U, and the normalized variations of the copied V ; bounded group-chart derivatives give the higher-order polynomial costs. Each E_{i} differential acts on a whole array of directions with those pointwise weights, so there is no additional sum over its links. A derivative of χ_{int,i} uses at most k held-coordinate velocities and none on unheld coordinates. The raw companion term uses only its held-U value. Section 13 supplies the sharper estimate for a singleton E.

### 13. Contraction of the inherited regular interaction

[November, p. 160](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=160)

To isolate the effect of the inherited regular interaction on the negative logarithm (12.14), set its incoming E potentials to zero and compare the two one-step formulas. The K terms, tags, seed set Σ, coupling β, weights, predicates, 𝒞 terms, and thresholds are identical in this comparison. Terms with two small factors are controlled by the tree bounds. All that remains is a single linear principal E expectation, for which we need a sharp estimate in the block ratio.

On a small support the sum over fine anchors consumes most of the gain from blocking. We need L^{−5} for each anchored singleton, because L^{4} fine anchors project to one output anchor and the contraction requires the remaining L^{−1}. We separate the fluctuation about the Gaussian mean from the deterministic linear response. In that response the normalization of E_{i} cancels the lowest Taylor terms.

### 14. Low-order coefficients of the bulk logarithm

[November, p. 166](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=166)

To identify which Taylor terms can change the interaction, count both the fields and the explicit powers of the inverse coupling. For a degree-n coefficient carrying β^{r} = g^{−2r}, the deficit is n − 2r. This is the coupling order when each field argument has size g, up to the allowed polynomial factors. Positive-degree terms of deficits one and two can affect the prescribed low-order interaction. Higher deficits go into the small remainder, while the degree-zero term of deficit two goes into the scalar normalization.

The allowed finite polynomial list includes this larger factor. Cauchy’s estimate may be applied separately to each logarithm label because the sum of its circle suprema is bounded. Its high-order remainder therefore stays on the same support with the same hard indicator. At ζ = 1 these terms recover the exact bulk logarithm, including the zeros imposed outside good events. With E = 0, there is no order-zero term.

An ideal Gaussian calculation identifies the low-order coefficients against which we compare the actual integral. Cuts and local windows introduce errors. We bound these errors and use periodic Fourier tests to recover the summed translation kernel. Each local term keeps its own indicator up to the coefficient comparison that specifically requires summing without the indicators.

Lemma 14.1 (Comparison of summed low-order coefficients). Form the short difference between the first two cumulant orders with their outer profiles removed and the short terms of (14.4). For this coefficient comparison, forget the hard indicators. Fix r = 0, 1, 2 and 2 ≤ n ≤ n_{r}, reading a nonexistent coefficient as zero. Take the polarized degree-n jet in ordinary output logarithmic links, without its factor β^{r}.

Compare the cut coefficients with (14.8) at fixed L and scale on each ℛ-torus. For an extensive coefficient, a bound on its size alone does not give a variance proportional to volume. We therefore estimate how changing the tree at one site affects a coefficient elsewhere. The comparison uses only Taylor jets at the identity, in 𝐁 or (a, 𝐁) as appropriate.

### 15. Conversion to local curvature terms

[November, p. 180](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=180)

Lemma 14.1 bounds the sum of jets tested on gauge potentials. In the blocked density, however, each local term carries its own good-set indicator. To obtain local curvature terms with those indicators, we use the exterior lift to separate the small part detected by the potential tests. The lattice Bianchi identity moves the remaining part to higher curvature degree. This completes the deduction of Theorem 7.1 from the vacuum-step data. We work on injective short hulls and retain the transport paths and indicator corrections at each step.

The lowest Taylor coefficients have two different destinations. A constant changes the scalar normalization, while the Hessian on affine fields changes the coupling. Subtracting both leaves a regular interaction whose value and affine Hessian vanish as required.

We finish Theorem 7.1 by proving parameter continuity, which is also used in the shooting argument of §16. Fix a finite period and a closed positive coupling band. The coupling and the input E, K coefficients vary on one common label list, with zero coefficients on unused labels. The reference coupling fixes the hard thresholds as described before §7.3; tree, fallback, and sector arrays, threshold switches, cover decisions, localization lengths, and all hard input and output predicates therefore remain fixed. Vacuum-step data independent of the varying coefficients, including path lists and coefficients, may be shared throughout the comparison.

A fixed component. Hold the hard fine U-arguments as in (12.6), using the same compact-chart method also for forced components. On a fixed component label, the sector, Gaussian, marginal, and smooth profile data vary continuously and uniformly in the held Haar variables and tested

Theorem 7.1.

### 16. Initializing and scheduling the Wilson vacuum trajectory

[November, p. 190](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=190)

At the finest level the measure has the Wilson action. We must put it in the represented form required by the vacuum step and then keep it in that class at each blocking. The cutoff level N can fall at any smoothing index J_{N} reached by the schedule. Initialization therefore uses the constants fixed before L and the delay assigned to that index.

Lemma 16.1 (Wilson startup). Take the top metric, classical matching coefficients, and loop matching coefficient from Theorems 8.1 and 9.1; in particular r_{2} = 0. Define the bare-link Wilson action

```text
𝒜︁_{W} = 1/2 ∑_{p} 𝗋(U_{p})^{2}.
```

For every admitted period and bare coupling β = β_{N} in its comparable band, e^{−β𝒜_{W}} has exactly the form (7.4), with v_{N} = 0, those classical coefficients, and the stated density hypotheses. Its remaining regular and forced families satisfy the caps at J_{N}, after the choices required before L and a sufficient delay there. Use c_{d} = c_{d}(J_{N}), and choose b = b(J_{N}) > 0 before L with b < 1/8 and b < c_{d}/16. The label lists may be fixed across the band, and the coefficients are continuous in β in the stated norms at fixed N, period, and thresholds.

### 17. Fixed-period ultraviolet convergence

[November, p. 197](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=197)

Fix the physical period and let the ultraviolet cutoff recede. The free metric converges on a complex momentum strip. For the interaction, convergence also requires control of the coupling calibrated at the coarse end of the recursion. We give a criterion combining this calibration with contraction of the interaction data, then extend it to normalized singleton and mixed sources to obtain convergence of correlations from convergence of the represented data. The preceding sections supply the linear estimates. For the nonlinear conditions stated here, Section 19 verifies the vacuum estimates, and Section 23.4 completes the source estimates using Part II.

Theorem 17.1 (Cutoff limit of the free metric prescription). At each fixed m there is a width η_{m} > 0, independent of N, on which (17.2) and both H̃_{m}^{N}, (H̃_{m}^{N})^{−1} extend to bounded periodic holomorphic symbols and have full-sequence bounded holomorphic limits, uniformly on a possibly smaller strip of positive width. On the real momentum torus all these metrics and their limits are uniformly positive definite at level m. This is also convergence of kernel coefficients in absolute exponential weight at a positive rate, with any fixed polynomial factors in the native displacement. In particular it gives fixed-period convergence on every discrete momentum mesh including zero.

The two boundary data enter the recursion at opposite ends. The inverse coupling is calibrated at the coarse end, while the regular and forced interaction data are prescribed at the fine end. Contraction controls the latter data as we block toward the coarse end. To identify a unique limiting trajectory, we must also control how the interaction changes the coupling along the way.

Theorem 17.4 (Full convergence of the represented vacuum data). Under Assumptions 17.3, all fixed-level entries x_{m}^{N}, β_{m}^{N} converge, with strong convergence in ℰ_{m} for the first, independent of the details of the shooting or the final x_{N}^{N} as long as the assumptions continue to hold with the same limiting maps.

### 18. Convergence of the linear and stationary data

[November, p. 204](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=204)

We apply the convergence criterion first to the prescribed linear and stationary data. The assumptions below isolate the bounds needed for that application. Theorems 8.1 and 9.1 supply them, and Section 9.5 gives the estimates that distinguish the different input coefficients.

Even for a contractive recursion we need convergence of each step map on fixed inputs. We compare maps at different cutoffs on one common space of labeled coefficients. Section 19 verifies the nonlinear bounds from the component estimates. The implication proved here uses all the assumptions stated below.

Lemma 18.4 (Fixed-input convergence using the absolute expansions). With Assumptions 18.3, F_{m}^{N} and e_{m}^{N} of Assumptions 17.3, from the normalized vacuum transfers and the kinetic remainders after removal of the prescribed α_{m}^{N}, have the required strong limits on fixed inputs at fixed period.

Corollary 18.5 (UV limit under the nonlinear inputs). Under Assumptions 18.1–18.3, choose the schedule with the finite margins in those assumptions and the margins of Assumptions 17.6. Then the fixed-level represented vacuum data converge at each fixed period. Also on these hypotheses and the separated value and generic lattice Lipschitz estimates of Section 23.3 and (23.17), the UV limit of the correlation functions tested away from coincidences at fixed period does not require an extraction.

### 19. Complex coupling bounds and the full ultraviolet limit

[November, p. 210](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=210)

To apply the ultraviolet criterion we still need the vacuum inputs of Assumptions 18.1 and 18.3 for the Wilson trajectory in Corollary 18.5. Part II establishes the source inputs, and Section 23.4 completes the correlation-function argument. The vacuum estimates require disks of complex inverse coupling. We obtain them from the absolute component bounds in the proof of Theorem 7.1, using the decay reserved on each support. Bounds and continuity for the real measure alone do not control these disks.

Theorem 19.1. There is one admitted Wilson schedule satisfying the estimates and fixed prescriptions above, with the finite pre-L and post-L gates imposed at every stage, including the first plateau, for which the following conclusions hold. At every fixed admitted physical period, the normalized represented vacuum data at each fixed level converge along the full sequence of ultraviolet cutoffs. For every fixed admitted finite family of fields, the correlation functions converge on smooth compact tests supported away from coincidences, as in Corollary 18.5. A field-independent constant not fixed by normalization is excluded from the represented data in this statement.

## II. Renormalized observables and correlations

### 20. Overview of Part II

[November, p. 218](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=218)

The Wilson measures of Part I describe gauge fields at successively finer lattice spacings. To construct a local field we must identify the observable that represents it on each of those lattices. Small plaquettes approximate curvature, and their products and finite differences approximate gauge-invariant polynomials in the curvature and its covariant derivatives. But coarse-graining mixes these local expressions and changes their normalization. The microscopic coefficients must therefore vary as the starting lattice becomes finer.

After taking the cutoff limit at fixed period, we let the period tend to infinity. Uniform local bounds give compactness for each finite collection of labels and tests. Diagonal extraction selects one subsequence of periods for all the correlations, giving a single hierarchy S. Multilinearity, reality, permutation symmetry, reflection positivity, and the unit all pass to this hierarchy. The infinite-volume fields are thus defined together before a vacuum phase is chosen.

Part III will identify the translation flux with differentiation and the angular flux with continuous rotations, fixing the tensor’s physical normalization. The bounded approximations on a fixed grid constructed here provide an additional link between continuum positivity and positivity of ordinary functions in the Wilson integral. They will be used in the vacuum argument. From lattice observables to continuum fields For each finite family of renormalized observables, the separated correlations and their prescribed positional derivatives have full ultraviolet limits at every prescribed period. One common subsequence of periods then gives an infinite-volume Euclidean hierarchy. Its nontrivial physical field spaces are compatible across weights, carry derivatives, and contain a conserved stress tensor. The correlations retain reflection positivity and the uniform local bounds needed for reconstruction.

### 21. Local cylinders and transfer of one source

[November, p. 220](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=220)

A fine-lattice observable enters the same conditional integral as the vacuum density in the Wilson trajectory of Part I. What we need to track is how the integral changes the observable. At each scale we extract its finitely many curvature-polynomial coordinates and retain the remainder, whose low-order jet vanishes. This decomposition lets us prescribe the field at a fixed reference scale and later compare products at separated points.

A fine link field that is polynomial in position is reproduced to the relevant degrees by the leading block map. This connects a cancellation at the flat field to decay under blocking. A remainder whose finite jet vanishes gains an extra power of L^{−1}. We establish the cancellation for logarithmic jets and then use it in the gauge-invariant source estimate.

The next estimate compares the exact conditional transfer with this triangular action. It controls both the coordinate error and the contracting remainder, including the constant coordinate and the identity jets needed for every support size.

Lemma 21.3 (Conversion of source support). Let X be the original support of an incoming regular or forced source, and put s = d_{M_{f}}(X). Include every dependency used for integration or selection, with the endpoints of its indicator reads, and preserve the original support for the gas incompatibility relation. A final output-flag read on the unintegrated field has the evaluation-only region specified in §7.1; that region becomes an integration dependency if the field is integrated later. For each exponent a_{out} in the prescribed finite list, the projected support Y and the choices of §16.1 may be arranged so that

```text
(21.11)               d_{𝔯}(Y ) ≤ c_{0} + c_{1}s/L,     a_{out}d_{𝔯}(Y ) − a_{in}s ≤ C_{J} − c_{J}s.
```

The list includes a_{in}+20 and every further fixed exponent required by the stated logarithms, mergers, and powers of occurrence or cover sizes.

Lemma 21.4 (Absolute source transfer and deletion consistency). Use the finite choices and hypotheses above, including (21.11). Apply one blocking step before physical rescaling, with the same radii ϱ at input and output, and assume Θ ≤ ĝ^{2}. The chosen vacuum construction gives an exact polynomial representation with the following properties.

21.4. Proof of Lemma 21.4: integration and bulk source terms. The vacuum component decomposition is an exact identity of densities and therefore still holds with marker-polynomial coefficients. The new issue is how to sum the connected components carrying a source. Rooting the norm at one prescribed marker keeps the bound local to that insertion, with no sum over unrelated insertion sites.

Lemma 10.8 puts all its U arguments, indicator plaquettes, and neighboring stencils strictly inside the good domain. Remote eligibility requires the complete query at all these sites. When it fails, retain the original protected factor and the query, which joins the term to a required seed component. For a long or wrapping support, the query includes every indicator plaquette, coordinate, Gaussian and tag stencil generated by potential and marker arguments, as in (11.6); only the stated small-d_{M_{f}} case uses a common hull.

### 22. Exact reference normalization and joint source propagation

[November, p. 245](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=245)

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

[November, p. 255](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=255)

As blocking brings nearby insertions together, the short-distance comparison requires their product to become a single source. We group the selected factors and any counterterm in the exact source representation. Reflection positivity then converts estimates for whole replicated arrays into local bounds on correlations, from which we can take limits at separated configurations.

Lemma 23.2 (Uniform bound in a reflection cell). Fix a family of physical cylinders O^{N} from §22.1, with maximal engineering weight D, reference levels m_{d}, and reference labels |v| ≤ 1. Fixed finite linear combinations with uniformly bounded coefficients and all symmetry images are allowed. For every ϵ > 0, after the additional delays below, a centered cylinder in the link-seam tiling of side 𝔰 = a_{m} satisfies

```text
(23.12)                            𝔷_{a_{m},N,R}(F_{center}) ≤ C_{ϵ,D}a_{m}^{−D−ϵ}
```

uniformly for m ≥ max_{d}m_{d}, for sufficiently fine N at each fixed side so that the literal microscopic supports fit, and uniformly in admitted R.

Lüscher constructed a positive transfer matrix for Wilson lattice gauge theory [31]. The width of the time gap between two slabs determines the power of this operator that propagates between them. Positivity lets us interpolate that power holomorphically in the gap and bound the interpolation by the reflection-cell estimates above. Cauchy’s estimate then gives point convergence at configurations with a gap in every coordinate projection. The rescaled version will be needed for the weak comparison.

Convergence on each fixed mixed input along the actual trajectory uses the fixed-period strong convergence of both the vacuum and singleton inputs just proved; use the same summable-deviation subsequence and finite-list argument, including marked tails.

Lemma 23.4 (Generic point convergence). Fix a field family as above and a compact set of separated configurations on which every coordinate projection has a fixed positive gap. At fixed period, also exclude cyclic projection ties. Along the full cutoff sequence, the ordinary cutoff point moments converge uniformly on such compact sets at each fixed period. The resulting point moments then converge along the extracted period subsequence on generic compact sets in full space. The statement may be expressed by multilinear interpolation on local patches or by arbitrary lattice-site sequences approaching points in a patch.

### 24. Free curvature kernels for the weak Wilson comparison

[November, p. 271](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=271)

The weak comparison requires the free curvature kernel in the normalization of Part I, for a fixed finite configuration and all its reflected copies. In one flat step the fine covariance splits into the fluctuation at fixed coarse field and the contribution lifted from the coarse lattice. We identify these parts first, then compare the full kernel at separated points with the continuum Maxwell kernel.

Corollary 24.2 (Symmetry-compatible cuts of the conditional kernel). Under the hypotheses of Lemma 24.1, the cover representation of 𝖯_{j}^{cond} may be cut at displacement cM_{k−j}^{2}, or at the corresponding 𝔯-box size, with row and column error C_{L}e^{−c_{L}M_{k−j}^{2}}. The constants include the dependence on the fixed c > 0. Shortest paths may be attached to the retained cover terms, with their true lengths used in the cut. The cut may respect the ℌ transformations of type, orientation, and basepoint phase.

### 25. The weak comparison sequence

[November, p. 277](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=277)

We compare a fixed finite family of normalized Wilson observables with free curvature by following a further stretch of the same Euclidean construction at short distances. The stretch begins at a deep level k, with step j corresponding to level k − j. At k we remove the physical factors a_{k}^{D_{s}} and calibrate the finite curvature-jet coordinates. We then lower the threshold used to represent the density. An exact compensating identity preserves both the Wilson law and its represented normalization at this starting level. Each subsequent block kernel pushes the unnormalized density forward at the specified coupling, without further physical L^{D_{s}} factors on the markers. It is on this smaller-threshold representation that we obtain estimates for comparison with the free field.

Theorem 22.4 now gives (22.7) at level k, with the mass in (22.8) at most ĝ_{k}^{3}, in the original good masks and M_{k} cover and with the stated higher support reserves. After undoing a_{k}^{D_{s}} for each selected marker, the physical coefficient estimates use the radii

```text
(25.14)                            (ĝ_{k}^{b_{0}})/(𝔭_{k}^{init}ϖ^{e_{s}+1}),     𝔭_{k}^{init} = ϖ^{o(1)}.
```

This scalar is the initial radius cost; it includes 𝔎_{J_{k}} and the original fixed constants at the chosen delays. Retain the exact old vacuum law at this level, including its scalar, and continue to use its denominator normalization in expectations.

We need a smaller good-field region for comparison with the free polynomials. Re-express the level-k density with threshold τ_{0} and cover radius ℬ_{0}. A plaquette that fails the new threshold gives a strong negative action difference. This gain pays for regrouping the old forced terms and the corrections from changing their masks. The regrouping is exact and retains the complete source histories, vacuum scalar, and inserted Wilson expectations.

Use the level-k representation of §25.4 as the initial density and propagate it by the prescribed positive Wilson block kernel at the current coupling. Each level uses its original stationary and analytic data, but we estimate its terms on a smaller good-field region with a larger cover radius. We first verify vacuum stability in these norms. The source estimate can then propagate the values themselves, without a new canonical extraction after every step.

### 26. Source comparison in one reflection cell

[November, p. 294](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=294)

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

[November, p. 303](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=303)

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

[November, p. 313](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=313)

Two local labels represent the same field in the ordered limits of §23.2 precisely when their difference vanishes against every allowed family of separated insertions. We approach this test from both sides. Wilson equation cylinders give exact null directions for the cutoff law. Calibrated reflected tests from the free theory distinguish the remaining directions. The resulting identification of the finite-dimensional quotients lets us compare successive weights and define distributional derivatives on the field classes.

Lemma 28.1 (Finite positive detectors for the free quotient). For the continuum free Wick correlations with covariance (24.4), the labels null in all separated correlations are exactly I_{D}. There are finitely many smooth compact reflected two-point Gram tests, with disjoint positive and reflected supports, whose sum is positive definite on W_{≤D}^{0}.

Lemma 23.2.

### 29. Finite-cutoff field coordinates and derivative bounds

[November, p. 318](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=318)

At finite cutoff we can distinguish equation cylinders from physical field coordinates by testing them against separated insertions. We make that distinction at each blocking offset by solving a finite square system. Smooth detector tests then control the normalized lattice differences. All these estimates hold for the original Wilson law before either limit.

Translating an origin-normalized cylinder shifts its stencil relative to the coarse grid. The translated cylinder need not have the prescribed normalization on this new hierarchy. We therefore keep its blocking offset, the residue class of its cutoff site together with the induced ancestor and calibration convention. The decomposition below uses the actual position and the full stencil. We will need both for the local stress fluxes.

Let 𝒩_{D,N,R} denote the reference-coordinate image of the equation cylinders of Lemma 28.2, matched at their common reference level m_{D}. In a fixed invariant real inner product on the reference space, take the orthogonal complement of this image. This is the physical complement at finite cutoff, defined before passing to the limiting field quotient.

The generic point limits required a gap in each coordinate projection. The full-sequence convergence theorem and the finite-cutoff derivative estimates now give uniform convergence at every mutually separated configuration, including those with projection ties. We work at fixed period with the original Wilson law, before choosing a character.

### 30. The local field quotient and differential system

[November, p. 327](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=327)

An equation cylinder is exactly null by Haar integration by parts, but its matched reference coordinates come from a finite-cutoff comparison. We must identify what happens to these coordinates in the limiting hierarchy of separated correlations. The comparison below shows that they account for the entire null space and allows differentiation to descend to local field classes.

At each required weight use the fixed smooth detectors constructed in Theorem 29.2. Their evaluation maps have a uniformly bounded left inverse on 𝒩_{D,N,R}^{⊥}, for every cutoff and period above independent finite-family thresholds. Passing to the chosen auxiliary projection limits gives a bounded left inverse on the physical quotient. The finite-cutoff estimate therefore does not require convergence of a determinant before it can be used. Inclusions and derivatives by matching.

### 31. The conserved stress tensor

[November, p. 331](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=331)

Caracciolo, Curci, Menotti and Pelissetto used translation Ward identities to normalize the energy–momentum tensor in lattice gauge theory [32]. At weight four we look for a nonconstant symmetric tensor with the required signed-coordinate symmetry whose divergence vanishes. The differential system reduces this question to the kernel of a finite matrix and gives a unique line modulo the scalar tensor. We choose a representative and compare its weak coordinates with the Maxwell stress. The flux argument will fix its physical normalization.

Apply (30.2) at weights four and five to these finite ℌ-types modulo the scalar tensor. The weak maps preserve the unit and the dimensions, and the rescaled physical divergence matrix converges to the displayed rank-two matrix. It is therefore surjective at sufficiently deep k. The exact physical divergence has the same rank, since rescaling by the nonzero r_{k} preserves rank. Its kernel modulo scalars consequently has dimension one.

### 32. Local stress fluxes

[November, p. 332](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=332)

Conservation allows us to move a shell between a central insertion and the exterior fields without changing its annular stress integral. To identify that integral with a local field at the center, we must evaluate products at the actual quadrature nodes, each with its own blocking offset. We use the offset decomposition there and match a single product cylinder whose literal copies enter the replicated estimates.

The local flux maps are now available for the reconstruction below, where total-charge normalization, continuous rotations, and vacuum selection are established. The local flux and rank arguments concern separated kernels; they do not establish contact identities or agreement with a Hamiltonian regularization.

### 33. Bounded approximation on a fixed grid

[November, p. 336](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=336)

To use positivity of ordinary functions in the Wilson integral, we need bounded real cutoff representatives of the fields. The approximation must control products in two translated clusters even as the distance between them grows. We obtain this control from the Wilson blocking and source estimates. Positivity of these bounded variables will later imply reflection invariance of the ground algebra.

Proof.

Theorem 22.4 therefore applies to the original arrays from N to k.

The original selection determines its merged family because coverage makes every nonzero complement meet an existing component. Conversely, expanding each merged component recovers both the original selection and its complement factors. If two expanded families had been incompatible, their retained supports would have overlapped. This bijection therefore preserves the full component sum with its hard exclusions and coverage conditions. Every attached component contains an original K component.

### 34. Holomorphic dependence on the coarse coupling

[November, p. 340](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=340)

To vary the coarse inverse coupling, first fix the blocking prescription from the hatted sequence with initial value β̄. This fixes the block lengths, masks, profile shapes, thresholds, tag rules, stationary path coefficients, and rules for combining coefficients. Use the same field reference coordinates, reference levels, and literal placement conventions throughout. As the target b = β_{0} varies, the exact output couplings and interactions vary with it. Each normalized block penalty uses its actual current coupling. We use the support, path, and common-label conventions of Theorem 19.1, allowing additional finite stage delays and a larger initial target.

Theorem 17.4). Bounded holomorphy gives also convergence in the complex parameter at each fixed level. Here and below, for bounded holomorphic functions into a Banach space on a fixed disk, pointwise convergence in norm on its real interval suffices for uniform convergence in norm on strict interiors: take weakly pairing scalar tests on differences of two late elements, choosing the norm-one test anew at a point of alleged failure. Scalar normal families on the differences with these varying tests have only zero compact sublimits by the real interval convergence; this excludes failure at any compact subset. Then Cauchy gives convergence with derivatives there.

The complex disk for normalized correlations may depend on the period. No uniform infinite-volume analytic assertion follows from this argument.

## III. Relativistic reconstruction

### 35. Overview of Part III

[November, p. 347](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=347)

Part II constructed local fields through their Euclidean correlations. We now seek a Hilbert space on which these fields transform covariantly under translations and Lorentz transformations, commute at spacelike separation, and evolve unitarily with nonnegative energy. Selecting a vacuum must preserve every nonzero local field in the Euclidean construction.

Osterwalder and Schrader used reflection positivity to construct a Hilbert space with a nonnegative generator of Euclidean time translations [2, 3]. Two properties needed to continue to real time still require proof. The lattice has only discrete rotation symmetry, and the bounds must remain useful as the imaginary time gaps close. The conserved stress tensor gives the missing rotation identities in Theorem 36.1. Estimates on products of reflected insertions control the limit at real time. A commutative algebra of vacuum observables describes the possible phases. Each of its characters gives a relativistic theory with a unique vacuum and the same local field classes.

Reflection positivity holds along each of the four lattice axes. We can therefore treat any one of them as Euclidean time. The proof of rotation symmetry exploits the fact that the same stress correlation admits spectral estimates with respect to different choices of time.

The fluxes through the small shells act on finite-dimensional spaces of local fields. Their short-distance limits can be tested against free Maxwell correlations. The free tests distinguish the possible linear maps, identifying the translation flux with differentiation and the angular flux with the tensor rotation action. This also fixes the overall normalization of the stress tensor.

The growth estimates allow all imaginary time gaps to tend to zero together. The limits are tempered distributions on joint Schwartz tests. Their positivity gives a real-time Hilbert space, with smeared fields and their finite products acting on the common dense invariant domain generated from the vacuum.

### 36. Local stress identities and the rotation theorem

[November, p. 349](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=349)

The Wilson hierarchy has signed coordinate permutations and reflection positivity in the coordinate hyperplanes. We seek a local criterion under which these discrete symmetries extend to continuous rotations. The extra information comes from the fluxes of a conserved stress tensor and a finite collection of short-distance comparisons with free Maxwell fields.

Choose one coordinate for Eu- clidean time. Reflection positivity represents displacements in that direction by a heat semigroup. Its spectral measure will bound stress correlations as functions of the time separation and the three transverse coordinates.

We need a Fourier test that extracts a positive spectral measure from a two-cluster correlation. Its value must be independent of how the correlation was extended across collisions, and its spectral kernel must suppress high energies. A single subtraction does both. We subtract a correction at higher frequencies whose first 2m moments match those of the original test. The resulting position-space time test vanishes to order 2m at zero. The ordering of the frequencies also makes every factor in the spectral kernel nonnegative.

### 37. Comparison between coordinate axes

[November, p. 354](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=354)

The Fourier distribution is the same whichever axis we call time. When the cluster lies in one time slice for two such axes and its reflection characters have opposite signs, testing the distribution in both directions gives an inequality between positive responses. Successive uses of this inequality replace low-frequency tests by high-frequency profiles, where we can use the spectral moment bounds.

Lemma 37.3 (Fixed-band estimates for stress pairs). Test a stress Fourier entry Ĉ_{T_{ab}T_{cd}} on a product of four smooth normalized profiles from the fixed families above. On one axis use a fixed compact band disjoint from zero; on the other three use compact absolute-frequency annuli of scales w_{j} ∈ [u, C], allowing fixed bands as well. The profiles may be signed and may select frequency branches. For every ε > 0, the absolute value of this distribution pairing is at most

```text
(37.3)                                        C_{ε}u^{−ε}.
```

The weighted bound for M̃_{ℓ} makes the first term at most C_{K}e^{−1}u^{−2}𝔮_{b}^{−K} for arbitrary fixed K.

### 38. The gain from stress conservation

[November, p. 359](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=359)

Comparing different time axes bounds the shear components of the stress. For the diagonal time component we need a stronger estimate. Conservation holds away from a collision, so in momentum space it leaves a polynomial ambiguity. Once we subtract its linear contact term, every remaining term has degree at least three. Those powers of momentum, together with positivity of a differentiated spectral response, give the stronger bound.

We first remove the linear contact contribution. This leaves a conservation remainder with precisely the momentum powers needed below. Write Ĉ_{ab,cd} = Ĉ_{T_{ab}T_{cd}}. With the extension chosen in §36.2, it is a ℌ-covariant real matrix distribution on real momentum, symmetric within each pair and under exchange of the pairs. For the last symmetry, a stress pair is even under full inversion, so pair exchange and the Fourier convention introduce no conjugation.

### 39. Ward identities on a coordinate line

[November, p. 362](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=362)

It remains to show that a large shell carries no angular flux when the insertions lie on a coordinate line. In momentum space we send the two frequencies in the rotation plane to zero at the same rate, with the other frequencies tending to zero faster. The stress estimates bound all but one mixed shear term. That term cancels exactly.

Theorem 39.1 (Vanishing outer moments for a collinear word). For every such B, all angular first moments vanish, while the zeroth moments proved here are those transverse to the line. Explicitly, for distinct axes a, b,

```text
(39.1)                               ∂_{p_{a}}Ĵ_{b}(0) − ∂_{p_{b}}Ĵ_{a}(0) = 0,
```

and Ĵ_{ν}(0) = 0 for every ν ≠ ℓ.

On bounded times, use the ordinary bounded correlation away from a compact spatial collision neighborhood and the finite-order extension bound inside it. The same time-test gain applies, and the preceding profile bound covers the required finite derivatives of the spatial inverse transforms. The subtracted low-energy cross measure has finite mass on bounded energy sets by matrix Cauchy– Schwarz, so its bounded-time contribution obeys the same estimate. This proves the remainder claim using exterior-time spectral decay and the stated spatial bounds.

### 40. Finite detection in the free Wick system

[November, p. 366](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=366)

To identify the interacting Ward maps we must know which maps the free Ward identities leave undetermined. A fixed finite family of invariant fields detects every free polynomial field. This reduces the kernel calculation at arbitrary weight to an explicit calculation at weights four and five. We work in the free spaces W_{≤d}^{0} of Hypothesis 5.1, using their real forms and complexifying when convenient. We may compute contractions with colored linear jets before restricting to color invariants.

The finite detection argument uses two facts about linear jets. Their reflected two-point form at separated points is positive definite, and contractions with a restricted family of partners span every jet space. Both facts can be read from the two transverse polarizations on the complex null cone.

Lemma 40.1 (Fixed detecting fields). There is a fixed finite family of color-invariant free labels, with weight bound independent of d, that detects every nonzero label in the free Wick quotient. Detection means that some separated correlation is nonzero when all its other entries are chosen from this family; the empty exterior word is allowed.

### 41. From collinear identities to Euclidean covariance

[November, p. 372](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=372)

We return to the interacting hierarchy S of Hypothesis 5.1. The free tests first identify its translation flux. The collinear angular identities imply a spectral cone bound for vectors created by a single insertion. This bound gives the local analyticity needed to extend the identities away from the line. Only after that extension do we derive the Lie algebra relations and integrate the rotation action.

Lemma 41.1 (Cone from collinear jets). For any axis i and any fixed finite collection of labels in a finite weight bound, its single-insertion matrix spectra are supported in

```text
(41.4)                                     E ≥ η_{cone}|q|
```

for some η_{cone} > 0 depending on the collection.

The global Ward identities now force the angular maps to satisfy the rotation Lie algebra, after which they can be integrated. Let 𝒜_{L} sum label substitutions by L on a multilinear correlation, and let 𝒱_{ω} = ∑_{j}(ωx_{j})⋅∂_{x_{j}} act on its positions.

### 42. From reflection cells to bounded slab operators

[November, p. 376](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=376)

Repeated reflections bound a product of insertions by one-cell quantities, independently of how many cells carry reflected copies. We apply this chessboard inequality and the centered single-field bound of Hypothesis 5.4 to the Euclidean-covariant hierarchy S supplied by Theorem 36.1. For each fixed label family, including the transforms and derivatives required below, these bounds may hold only eventually in the ordered mesh and period limits at every sufficiently fine allowed fixed cell side. Their constants may depend on the family, but the normalized one-cell bound is independent of the number of reflected cells. The grid and corrected-detector hypotheses will enter the reflection and phase arguments. Write T for the normalized tensorial stress and ρ for the orthogonal O(4) label action.

### 43. Reflection invariance of the ground algebra

[November, p. 380](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=380)

Lemma 33.1 lets us test the ground algebra using positivity of the original Wilson measure. For a real grid cluster, positivity gives an inequality for the square of the difference between its ground operator and the ground operator of its reflection. This difference is anti-self-adjoint, so the inequality forces it to vanish.

Corollary 43.1 (Reflection invariance of the ground algebra). For every cluster polynomial A,

```text
M_{θA} = M_{A},     M_{gA} = M_{A}  (g ∈ O(4)),     MA̅ = M_{A}^{∗}.
```

### 44. Selection of a vacuum phase

[November, p. 381](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=381)

Euclidean invariant measure on tempered distributions. Ergodic decomposition of that measure gives components with the cluster property [33]. Here each character of the commutative ground algebra assigns a value to every cluster and hence gives all the correlations of one phase. The uniform detector estimate (44.2) preserves the full quotient of local fields in every character phase. Once the real-time fields have been constructed, Theorem 46.1 will show that each such phase has a one-dimensional zero-energy space.

### 45. The relativistic boundary

[November, p. 383](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=383)

Inserting fields between bounded slabs gives a function analytic in ordered complex times. We first take all imaginary time gaps to zero together to obtain tempered boundary distributions. Euclidean rotation identities then give Lorentz covariance. Together with positive energy this places the relative momenta in the closed forward cone, giving continuation to the forward tube.

Between successive bounded insertions, a positive imaginary time gap gives heat evolution and a real time gap gives unitary evolution. Only relative positions appear because the vacuum is translation invariant. For y_{1} < ⋅ ⋅ ⋅ < y_{n} and real spatial positions, define the noncommuting product in increasing order of j from left to right:

```text
(45.1)    ℱ︁_{A_{1}...A_{n}}(z, 𝐱) = (Ω, 𝖨_{A_{1}}^{∘}(a) ∏_{j=1}^{n−1}[e^{−(y_{j+1}−y_{j}−2a)H+i(t_{j+1}−t_{j})H}𝐔(𝐱_{j+1} − 𝐱_{j})𝖨_{A_{j+1}}^{∘}(a)]Ω),
```

where 0 < a < 1 is less than one quarter of every imaginary time gap. For one field take any 0 < a < 1, and for the empty word take the value one.

The same 𝒲 is the boundary distribution as bounded Y_{j} approach zero within the closed future cone, also with fixed partial shifts. Choose the cutoffs supported in a unit-distance neighborhood of the cones. For a covector p̃ there, choose a cone covector p̃′ within distance two. Closed-cone Y satisfies ⟨Y, p̃′⟩_{E} ≥ 0, and hence

```text
⟨Y, \widetilde{p⟩}_{E} ≥ −C max_{j} |Y_{j}|.
```

For bounded such Y , the multipliers act continuously in fixed Schwartz seminorms. As Y approaches a fixed closed-cone value, the mean-value estimate in Y bounds each multiplier difference by its displacement times one additional frequency weight, with analogous bounds for frequency derivatives. Their products with Schwartz tests therefore converge in every fixed seminorm. This proves the boundary and partial-boundary convergence.

### 46. Locality and field realization

[November, p. 386](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=386)

Wightman reconstructed a neutral scalar field from its vacuum expectation values and related local commutativity to symmetry of their analytic continuations [34]. For the boundary distributions constructed in Section 45, we prove that adjacent fields can be exchanged at spacelike separation. To prove positivity at real time, we realize the boundary word functional as a limit of inner products in the selected Euclidean Hilbert space. Its positive Gram form then gives the field domain on which we establish covariance, the spectrum condition, and vacuum uniqueness.

In the reflection Hilbert space, long Euclidean time first identifies a unique ground direction for almost every character. To extend this conclusion to every character, we bound the spectral weight at small strictly positive energies uniformly over the character space. Positive energies may still accumulate at zero, and different characters may give different phases.

Theorem 46.1 (No exceptional characters). For every α ∈ 𝔛, the reflection and boundary Hilbert spaces have a one-dimensional ground space. In particular,

```text
(46.2)                              ker H_{α} = ℂΩ_{α}     (α ∈ 𝔛).
```

The isometry J_{α} is onto. The translation-invariant subspace of ℋ_{α}^{M} is ℂΩ_{α}^{M}.

The single-insertion case of Lemma 42.1 supplies (44.3) in the reflection-positive space of the hierarchy S before phase selection. Since S has the covariance used in §45 and the locality proof, the same continuation and word-space construction give its ordered-time continuation, joint tempered boundary, covariance, spectrum, positivity, locality, and word fields. The one-dimensional vacuum assertion holds in every character phase by Theorem 46.1; it is not asserted for S.

So far we have proved clustering for compact tests supported away from collisions. The Osterwalder–Schrader test space also contains Schwartz functions whose support meets a collision set but whose derivatives of every order vanish there. To reach those tests we complete the corresponding vectors in the phase Hilbert space. The contraction bound controls the approximation uniformly in the distance between the clusters.

### 47. Proof of the reconstruction criterion

[November, p. 399](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=399)

Corollary 46.2 gives weak irreducibility, and Proposition 46.4 gives the local real-time stress action. These inputs belong to one cutoff family with common labels, compatible aligned generic arrays, and the stated fixed-scale coefficient and point limits. This proves the continuum conclusions of the criterion. The running coupling and exact reference normalization are supplied by the Wilson application. □

### 48. Assembly on one Wilson construction

[November, p. 400](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=400)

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

[November, p. 405](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=405)

Consider several local fields placed close together, and measure their product using other fields farther away. At the larger distance, the cluster should look like a single local insertion, with successively finer corrections describing its internal structure. Wilson proposed describing this limit by an operator product expansion [16]. It replaces the product by a sum of local fields at one point, with coefficients depending on the positions inside the cluster. Zimmermann established the expansion in perturbation theory for a product of two fields [17]. Retaining fields of larger engineering weight gives a more accurate description.

Here X denotes the fixed exterior test. The constants depend on the fields, the horizon, the test norms, and the geometric separation conditions. The powers of r are those predicted by engineering dimensions. The logarithms allow for the running coupling and field normalization. Increasing h improves the power of the remainder, at the cost of controlling a larger finite set of fields.

The diagrams still require normalization conditions for the coupling and the fields. We impose these by prescribing a finite collection of correlations at separated positions at a reference scale. An interaction test fixes the coupling, while the remaining tests fix the normalization and mixing of the fields. Their linearizations in the free theory are nondegenerate, so the conditions can be solved near weak coupling.

For several collisions, apply this construction recursively to the clusters. The nested and offset estimates control the subtractions when clusters meet and ensure that they use the same local field representatives. Sections 74 and 76 construct these two-field and multiple-collision extensions. The operator product expansion One coefficient prescription describes separated and nested products in the unselected hierarchy and every character phase. At each finite horizon, its remainder satisfies the power-logarithmic bounds above. The same coefficients define the prescribed Euclidean contact extensions, and their separated short-distance behavior agrees to every fixed order with the independently normalized position-space perturbative calculation.

### 50. Common OPE coefficients across character phases

[November, p. 408](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=408)

Bostelmann derived a spacelike OPE under a microscopic phase-space condition by projecting field products onto finite-dimensional spaces of local fields [38]. Here separated correlations in the unselected hierarchy determine the projection. To use it in every character phase we need a norm bound on the discrepancy between the product and its local approximation, including the exterior insertions. The proposition uses this bound as a hypothesis. Theorem 68.1 establishes it for the Wilson hierarchy. The detector construction gives a single germ for all phases on the common admitted schedule.

Theorem 30.1.

### 51. Gaussian covariance estimates for the OPE comparison

[November, p. 411](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=411)

The comparison with perturbation theory requires lattice-to-continuum errors smaller than every fixed power of the running coupling. At the intermediate observation mesh, inverse-distance estimates alone need not provide that accuracy. We obtain it by collapsing complete Gaussian diagrams to the bare Wilson lattice and estimating the resulting Fourier kernels. Both the Gaussian comparison and the first-order normalization of the physical coupling use these kernel bounds.

Lemma 51.1 (Clover covariance at fixed physical period). For x, y at lattice sites in physical coordinates, a^{−4}𝒯_{n}((x − y)/a) converges to the zero-mode-deleted Maxwell curvature covariance on the physical torus, uniformly on compact sets away from the periodized diagonal, with all fixed endpoint differences divided by the corresponding powers of a (the limits of these are the corresponding endpoint derivatives). In turn, as R → ∞ the continuum torus kernel converges locally smoothly away from the diagonal to

```text
(51.2)                                C(z) = (⋀^{2}(I − 2ẑẑ^{t}))/(π^{2}|z|^{4})
```

with colors suppressed.

Lemma 51.2. For example a bound replacing M^{−4} there by only M^{−4+δ} with fixed δ > 0 would leave an uncontrolled factor a_{N}^{−δ} when undoing the top scaling before N tends to infinity.

### 52. The Gaussian report at arbitrary fixed horizons

[November, p. 418](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=418)

We extend the Gaussian comparison to arbitrary fixed input and output horizons, including test-function derivatives, and control the residual down to the soft stop. Normal ordering and field mixing already matter at order zero. We therefore construct the change of coordinates to continuum Wick jets and identify the separated Gaussian OPE coefficients, with error smaller than every fixed power of the running coupling.

Theorem 52.1 (Gaussian horizon conversion, cover calculation). With the schedule enlarged for the fixed data as above, the cover report has the following scheme identification on removal of the top. Use any subsequential finite matrix limits at each k; equivalently the formula with the finite-N matrices below has the stated error in N → ∞ limsup at each sufficiently fine k. The operator difference

```text
(52.4)        R_{k,h,N}^{(0)}M_{k,b,j,N}^{h}(Ψ)[J_{k,h_{1}}^{N}, . . . , J_{k,h_{p}}^{N}] − (Z_{k,h}^{N})^{−1}𝒞︁_{≤h}^{0}[ρ; Ψ][Z_{k,h_{1}}^{N}, . . . , Z_{k,h_{p}}^{N}]
```

is flat in the reporting coupling, in this limsup sense. The estimate is uniform on families supported on the fixed separated compact with a sufficiently high fixed C^{D} norm at most one. Thus comparison to continuum separated Wick/BPHZ or dimensional-subtraction tree order, using the corresponding massless zero-coupling normal-ordered local labels, is possible for this model of the Gaussian coefficient on arbitrary finite horizons. No analogue at positive order or statement about convergence of the series follows.

The Gaussian calculation identifies the order-zero coefficient prescription. The interacting comparison also requires control of the error between the exact and formal calculations, developed in Sections 62–71. Under the hypothesis that the removed-regulator formal operation there at degree zero is given by the full unmasked conditional prescription of Section 52, with full Gaussian filters and addresses and the corresponding cover and soft-stop limits (or differences flat for the comparison here), Theorem 52.1 gives a tree-order conversion at the reporting scales for all finite horizons. The hypotheses for this implication include taking cover coefficient limits in the prescription, in particular any needed replacement of finite-period computations in the ordered extraction of the Wilson construction by such limits, including wrapping-jet conventions; use the removed-regulator free covariance G_{i}^{N} of Section 17 in this sense (at finite top its cover prescription, then increasing top). They also require identifying the formal degree-zero graph with the stated Gaussian operation, including any neglect of early histories, use of the intended soft return rather than a separately normalized conditioned reading, and the physical Gram readout defined in Section 52 after formal comparison.

The actual-to-formal comparison and the conversion to a physical perturbative scheme are separate arguments, assembled in Theorem 71.1. The result proved in this section supplies only the stated Gaussian comparison.

### 53. First-order continuum normalization

[November, p. 437](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=437)

We compare the first-order Wilson amplitudes with a continuum position-space subtraction prescription. This calculation fixes the leading normalization of the physical coupling in Section 60. The theorem states its hypotheses on the lattice data and on-shell locality. The coupling calculation in that section and Theorem 71.1 verify these hypotheses for the normalized diagram arrays. We allow arbitrary fixed finite lists of separated gauge-invariant fields, with optional joint smooth smearing. At this order, the comparison concerns vacuum correlations, or identity output.

The lattice-to-continuum comparison in Theorem 53.1 depends on which local Taylor terms the continuum prescription subtracts. In each expression below, if some exterior lines attach in an actual diagram, they amount to polarization on free exterior potentials at the chosen local cluster, with the tensor bounds of Lemma 53.2 for separated configurations. We begin with the finite-dimensional contact calculation on continuum potential polynomial backgrounds as in that lemma.

To finish the theorem, assume as in Theorem 52.1 the usual free detection property used in the OPE comparison (positive definite reflected free Gram on each known on-shell Wick-label space through finite horizons, for a sum of smooth tests with positions in the allowed domain; by homogeneity and varying length in those tests one may put the reflection and positive half positions of the detecting system into the indicated large-separation domain). We include this finite-dimensional condition as a hypothesis in this criterion so as not to depend here on proving a reconstruction lemma about the continuum free space. Use a translation of the reflection origin in the tests when needed; covariance and the signed Euclidean tensor action in a coordinate-plane reflection are as for Theorem 52.1.

### 54. A separated first-order interaction detector

[November, p. 448](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=448)

We compute a separated three-point amplitude whose first-order coefficient is nonzero and is unchanged by first-order redefinitions of the free field basis. This provides the coupling normalization in Section 60. A distant probe in the continuum calculation shows that a nonzero smooth test can be chosen on a fixed compact set of separated configurations. No large-distance limit of the interacting theory is required.

Let C_{i}^{±,a}(A) = 1/2 (e_{i}^{±})_{μν}f^{abc}A_{μ}^{b}A_{ν}^{c} (full index summation), so classical covariant completion at this order means F_{i}^{±,a} ↦ F_{i}^{±,a}+gC_{i}^{±,a}. For just this triangle we can use the following simpler rules instead of the Taylor prescription: • replace each mark in turn by this classical completion to order one, using its open Wick-symbol term of highest slot number; • take also negative integration of the cubic V_{3}, contracting in this triangle with the stated distributional two-point rules (including (54.3)), with no Taylor subtractions overall. We may replace the integrated cubic in this rule by 2 ∑ F_{i}^{−,a}C_{i}^{−,a}(A).

Consequently the nonzero coefficient of 𝒯 in the interacting first-order calculation cannot be produced by a first-order field-basis change. Section 60 uses this coefficient to normalize the position coupling, and Theorem 71.1 proves that the same normalization applies to the exact Wilson correlations.

### 55. Nondegenerate position-normalization conditions in the free limit

[November, p. 452](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=452)

We establish a nondegeneracy theorem for the Maxwell Wick algebra that will be used to fix field normalization by separated correlations. Two families of gauge-invariant local fields may have perturbative expansions that agree only after a coupling-dependent linear change of basis. Reflected free Gram forms control changes that lower the engineering grade, but can leave an antisymmetric ambiguity within a grade. Higher correlations remove this ambiguity only if their infinitesimal stabilizer is trivial. The theorem below proves that triviality and supplies a finite set of nondegenerate normalization tests through each fixed horizon. Its setting is the physical, on-shell curvature Wick space with the stated reality and reflection symmetries.

Theorem 55.1. Let X be a real linear endomorphism of 𝒱_{≤h} preserving the filtration, killing the unit, and commuting with ℌ. Suppose for every number m, every choice O_{1}, . . . , O_{m} in that space, and every configuration of distinct points x_{i},

```text
(55.2)                      ∑_{i=1}^{m}⟨O_{1}(x_{1}) ⋅ ⋅ ⋅ (XO_{i})(x_{i}) ⋅ ⋅ ⋅ O_{m}(x_{m})⟩_{0} = 0.
```

Then X = 0. It suffices to use finitely many separated configurations and arities or smooth separated Euclidean tests (chosen once for h).

The explicit free Wick diagrams are rational functions of the Euclidean positions. Continuing them to light-cone poles lets us isolate the color contractions of the Wick tensors, with independent spacetime tests in every slot. This continuation of free diagrams requires no reconstruction of observable-net automorphisms.

Lemma 55.2. All complete pair contractions of any list of these color tensors by the color metric (including pairings internal to a tensor) can be tested by the Euclidean free correlations of that list of fields and auxiliaries of the form (55.3). More precisely, if a linear replacement of fields preserves the grading, fixes all (55.3), and preserves all separated correlations, it preserves every such complete color contraction on the list.

This makes the position conditions compatible across the filtration. This argument does not supply correlations with such formal starting terms from the Wilson construction, or eliminate coupling reparameterizations; these remain separate problems.

### 56. Unconditioning the scalar formal reports with an infrared regulator

[November, p. 457](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=457)

The comparison with conventional lattice perturbation theory first requires control of infrared modes. Repeated zero-momentum two-point subgraphs can make individual unsoftened diagrams infrared divergent. Even the powers contributed by lattice tadpoles need not obey continuum infrared power counting term by term. A valid comparison must preserve the relevant gauge cancellations and resummations. On a finite torus it must also account for harmonic gluon modes. We use a finite orbifold infrared regulator that preserves gauge and signed-coordinate transformations, has no harmonic one-forms, and can be removed when comparing normalized, separated source diagrams with the bulk conditional prescription. This section compares formal coefficients; Sections 62–71 provide the comparison with the exact Wilson hierarchy.

From now on estimates on polynomial series (at most order p) mean bounds for all their coefficients, with a maximum or their finite sum as preferred. Field ranks throughout the following lemma can be any fixed finite ranks needed at order p; for example if the initial sources have rank at most r_{∗} + e at order e, then connected marked transfer retains such a bound (an additional interaction vertex attaches by at least one pairing in a spanning tree and can add at most its own degree to this count). We use only global-color-scalar, locally gauge-invariant series as evaluated sources. In particular gauge invariance through p of one such series on a lattice means its Ward equations through this order hold for arbitrary site parameters of the cover (periodic equivariant ones on the quotient), with the rescaled transformation as in (56.6), including the contributions from its own lower-order coefficients. It’s enough that inputs with test variables are invariant for each fixed test. All sums in the Ward identity on the cover can be tested on bounded arguments and generators; the moment bounds justify all regroupings and also use of bounded polynomial growth up to the orders in those moments.

### 57. Stable formal single-mark estimates

[November, p. 470](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=470)

We prove the single-mark formal estimates assumed in Section 56, together with a matching lemma that supplies its residual condition (56.17). The argument uses the bulk formal vacuum, coupling and quadratic bounds stated there. Its conclusions control the one-mark coefficient graph used in the comparison. Strengthen the pre-block constants and the structural caps ℒ for the finite demands of this proof.

Theorem 57.2 (Coefficient graphs and matched sources). Assume the bulk quadratic and vacuum supplies in Section 56. Strengthening the structural and pre-block choices as in that section for the finite demands now needed, the single-mark formal estimates there hold. More precisely: (1) The primary graphs Y_{i,h} and step transfers T_{i−1←i}^{h} and their inverses are well-defined through each fixed order and have moment (or coordinate) bounds Cℒ^{C}. The same polynomial bound applies to ordered products of the latter inverses throughout any part of the range. Zeroth-order matrices satisfy the Wick intertwiner (52.13), with W_{N} at the top independent of the filter convention (it uses the top Wilson free covariance and the section).

### 58. Comparison of formal field spaces on one regulator

[November, p. 475](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=475)

We compare two formal field constructions on the same regulator and fix their relative normalization by separated position tests. The inputs are Theorem 55.1 and the estimates of Sections 56–57. Equation and test-derivative directions must be removed before field mixing is estimated. Within a fixed engineering grade, orthogonalization alone need not fix the orientation of the field basis.

Theorem 58.1 (Finite regulator position criterion). Under the stated hypotheses, the arrays using procedure-1 pivots as fields and those with procedure-2 pivots as fields differ, through the stipulated formal orders at common coupling, just by a real ℌ-intertwining, filtration- and unit-preserving change of frame with identity leading term and coefficients polynomial in ℒ , up to errors of order ϵ^{ζ}ℒ^{C}. Applying the same nested position-space normalization conditions of Section 55 removes this frame change, giving equality at the same type of accuracy. Moreover one may define the same position-normalized coefficients directly from top Wilson diagram rules, starting with just the pure on-shell bare columns with top Wick subtraction (W_{N,n}^{−1}ι_{n}e_{d} at horizon n, with engineering scaling as in (56.11)); no procedure-specific positive-order terms in these bare columns are required. Those position-normalized arrays again agree within such errors (at the same formal coupling variable). This starting rule and the position conditions are independent of block filters. This is prior to fixing a common position convention also on the coupling itself.

### 59. Bulk perturbative supplies and fixed-order UV tail control

[November, p. 482](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=482)

We prove quantitative ultraviolet convergence of the formal bulk coefficients used in Sections 56– 58. The rate is needed when the finite top cutoff depends on the reporting scale. This concerns coefficients of the specified cover operations; it does not interchange the actual Yang–Mills continuum limit with coupling derivatives. The quadratic inputs remain those of Parts I–III and Section 52.

Use the same paths and weights as before. Use s_{i} to denote unshifted log spacing, so s_{i}−s_{k} = log(a_{k}/a_{i}). Allowing also an auxiliary chain with levels indexed by integers, take an infinite finer tail above coarsest level ℓ (one can take also limits successively in coarser direction for the auxiliary prescription below). Admit the fixed degrees, horizons, and any prescribed finite moments and tests throughout the steps considered (N down to ℓ) including neighboring indices, and meet the pre-block choices for repeated gains in those demands, enlarging them as indicated. As in the OPE schedule one may slow the transitions to ensure all the necessary post-block costs at level i are bounded by fixed powers of

```text
(59.1)                                y_{i} = 2 + Z + |s_{i} − s_{k}|,
```

where Z = 1 + Λ_{k} in the moving-schedule application; for an auxiliary constant L, J, Z may be simply a constant, not depending on the length of a window on either side of reference k. All demands are fixed finite at each order and involve only the current or a stipulated finite number of adjacent smoothing indices in any stage choice. In the application on the OPE tail the post-block costs for the infinitely many possible i ≥ k at a fixed order can, for example, be bounded by fixed powers of 1 + log log β̂_{i} by the delays in (52.2), which implies (59.1). Include L_{i} and the prescribed neighboring ratios themselves in these demands; thus also

```text
| log(a_{i}/a_{i−1})| ≤ C log y_{i},     y_{i−1} + y_{i+1} ≤ C′y_{i}
```

for fixed constants on the admitted tail (use also the inequality for L_{i+1} to bound y_{i+1}). On switching between two fixed auxiliary step types retain all quadratic conditions of Part I such as monotonicity toward the fine direction; if using a switch requiring other quadratic estimates, they would have to be supplied separately.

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

### 60. A position scheme and continuity in the measuring scale in perturbation theory

[November, p. 491](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=491)

Giménez et al. used correlations at fixed Euclidean separation to normalize quark bilinears in quenched lattice QCD [39]. Here we impose separated position conditions on the fields through each finite weight, fix a common coupling, and prove continuity in the measuring scale for the formal correlation predictions. We work with lattice perturbation diagrams on separated supports and the even orbifold infrared regulator. These position conditions concern only separated measurements. Keep fixed positive separation in scaled units and every additional finite derivative order needed on tests and projectors. The diagram prescription is independent of the actual hierarchy’s variable blocking filters. Operator-product coefficients require the further far-probe argument of Section 61. The hypotheses and admitted data remain those of Sections 56–59.

From the limiting auxiliary array G^{∗} of Remark 59.3, solve (58.7) coefficientwise and reexpress in its own g_{X}, defined above, which is a well-defined power series inversion by (60.1). Denote the resulting limiting array by 𝐆^{X}. At the finite Wilson PT regulators along the corresponding spacings (fixed odd block factor L with constant admissible smoothing), we may calculate this limit using the following X-space scheme: (1) use the top Feynman rules of Section 56 (gauge, action, and invariant-operator stencil vertices, including link measure and gauge determinant, normalized by the common vacuum integral) at top spacings L^{−n}, with the compatible even period and center averaging as in Remark 59.3;

### 61. Extraction using far Euclidean probes

[November, p. 498](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=498)

We extend the formal comparison from correlation functions to positive output horizons. First we make an engineering-grade homogeneous, mass-independent change of scheme. We then use distant Euclidean probes to recover the output coefficients and compare the moving-schedule reports with those coefficients. The hypotheses remain those of the preceding formal results.

The far estimate controls the measured error. To turn this into an error on the continuum physical coefficients, we still need a far-probe matrix of full rank with a controlled inverse. Fix a constant auxiliary block hierarchy as in Remark 59.3, first measuring length at its level zero (the hypotheses on its quadratic supplies can use those of Parts I–III with the same indices at every step). Its renormalized diagram limits in this subsection use the Ǧ convention preceding Lemma 61.1.

This is the perturbative scheme comparison. It includes all channels through the indicated finite order and output and input horizons, with coefficientwise flat errors and polynomial-Λ_{k} costs elsewhere. It retains the specified lattice histories and order resets on the left. The right side can be calculated in the scale-homogeneous X-space lattice perturbation scheme, in the continuum limit of the separated Euclidean diagrams with the stated subtraction and IR choices. In particular these are not prescriptions to compute the coefficient using the actual variable-filter geometry; the fixed lattice perturbative normalization rules and their continuum limit were given in Sections 58–60. We haven’t computed a conversion to modified minimal subtraction or proved a result for elementary gauge or ghost operator insertions. The scheme here requires working on gauge-invariant separated observables only.

### 62. Canonical projections after re-expression of marked densities

[November, p. 508](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=508)

We now compare actual marked densities with their perturbative representations. This requires a projection that survives the exact re-expression operations used in higher-order Taylor comparisons. Such operations can enlarge supports, move indicators together with their companions, sum aligned paths, or replace invariant tensors by fresh path completions. They preserve the evaluated density but need not preserve its original labelled vector. A contraction estimate on labelled representatives therefore cannot be applied directly to a difference that is small only after re-expression. The wrapping rule in the canonical projection of Section 3.3 creates a related issue at finite period. We resolve these representation questions by defining a projection on the density germ and proving the corresponding graph and contraction estimates.

The germ is evaluated on a test background. It need not solve the periodic equations of motion. The normalization gives π_{i}^{♮} = I on the section as long as its whole stencil fits in the chart, and this projection is exactly invariant under equality of the density on the germ. Every remainder label in the representation whose full support fits inside the inner chart has zero projection, by its joint nullity; having a support within that chart ensures it is nonwrapping since we can take c_{∗} smaller than the construction’s threshold, and retain every relevant path label even if it evaluates to a smaller stencil. For the other labels, the finite radial directions have at worst polynomial costs in n_{i} (and fixed powers of t_{i}^{−1} if estimating derivatives before their normalized output weights).

### 63. Re-expressing marked densities for the local comparison

[November, p. 512](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=512)

We prove the local estimates needed to compare represented marked densities with their formal expansions to every fixed order. The inputs are the component estimates of Part I, together with the source estimates of Part II. We first control exact changes of masks and supports, then render the analytic coefficient packets as real densities, and finally compare a single step and iterate its unmarked part. This supplies the representation estimates used in Sections 64–71.

(2) Rank-two affine-null vacuum packets are split termwise to meet the construction’s regular Hessian condition: subtract the affine response of each oriented placement with a local clover contact from that placement on its own or stronger support. At the same translation root those clover contacts with aligned mask sum to zero by the full affine-null condition, after signed-coordinate symmetrization. Count all canonical paths in this calculation including wound placements with the path conventions above, and align clovers and supports with exact indicator partners. This gives a regular contribution with the construction’s required zero value and affine Hessian on all nonwrapping placements and costs of the same type. The orientation and color sums here are scalar vacuum sums only. This split can also be used on comparisons and doesn’t require Hessian nullity for the source packets.

Lemma 63.1 (Local comparison on the represented densities). Use the unmarked Wilson base and prescribed cubic/quartic/loop terms at the incoming step, the zero-field scalar, and arbitrary inherited vacuum K satisfying the construction’s strong hit estimates (or the indicated weaker stage with the reserves for the step). The regular remainder of the vacuum besides those prescribed terms can be any sum of rendered analytic extra packets from the formal trajectory through order p, with the preceding bounds and start order three. It can also contain an unknown smooth remainder e in the Wilson class with

```text
‖e‖ ≤ Cg^{p+1−η}
```

after rendering (p ≥ 2, 0 < η < 1/2 fixed; for an iterative application preserve the same order with step-local polynomial and admitted-envelope slack). A finite-period calibration may add a term e_{i}^{♮}, for example a change in the coefficient of the masked base action. Write its local summands as E_{i,ℓ} with complete supports X_{ℓ}, including the mask reads. For the full-group estimate include the clipping terms and evaluate each protected summand with its stated indicator. Both the regular norm and the site-hit sum

```text
sup_{x} ∑_{ℓ: x∈X_{ℓ}} e^{ad_{M_{i}}(X_{ℓ})}‖E_{i,ℓ}‖_{∞}
```

must be bounded by δ_{i}^{cal} at the support exponent a required for the step, with

```text
0 ≤ δ_{i}^{cal} ≤ C_{J}t_{i}^{−C}(n_{i}^{−1} + e^{−cn_{i}/M_{i}}).
```

We now iterate the local comparison on the actual

### 64. Propagation of the actual-to-formal comparison

[November, p. 531](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=531)

We propagate the signed discrepancies in the actual-to-formal comparison, using the exact changes of representation from Section 63. The local and one-step estimates of that section are hypotheses here. The proof first compares one-mark graphs, then carries product sources to capture, and finally uses replication estimates to identify their limiting physical fields. Work on sufficiently advanced tail levels for a fixed finite perturbative request, registering all needed norms before the block and coupling choices.

Use the common actual vacuum densities and fixed block couplings on each finite cutoff trajectory. Above the request tail scale, for each admissible torus use their reclosed representations of Section 63, to a sufficiently high order. For formal one-mark comparison through order p, for example, use vacuum order at least p + 4; then each actual adjacent reset ratio g_{i−1}/g_{i} is determined by the formal kinetic prescription through order p with error at most C_{δ}g_{i}^{p+1−δ} at any stipulated smaller δ > 0. The prescribed r-arrays and all linear and conditional choices remain those of the original step. Keep also one copy of the original Wilson vacuum representation throughout when that low-order construction is needed for a fixed physical reference. Both give exactly the same 𝒰_{i}^{♮} on one-mark physical densities, with the same coupling used in the kernel. Their representation norms or spaces of allowed E, K need not be identified.

We now pass the representedsource estimates to the physical hierarchy. To reach the character phases we carry the complete replication bounds through the common ordered limits. We take the construction’s field hierarchy construction and its uniform complete cell and limiting estimates (and the corresponding estimates on the rank-preserving phase, where in use, via its ground-compression argument) as inputs at this step. Again register every fixed finite derivative, test and norm demand in advance, picking fixed representatives with their exact stencil and path conventions. We state where the preceding extensions of Parts I–III estimates are used.

### 65. Ultraviolet asymptotics on fixed physical fields

[November, p. 545](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=545)

We now interpret the position-scheme comparison on fixed physical field labels. We need to control the growth of field normalization from a fixed reference scale to the ultraviolet. An arbitrary exp(o(s_{m})) loss in this transport could overwhelm an error bounded only by powers of the running coupling. We must also identify the physical rotations and stress; Gram positivity of position data alone does not determine them. We prove these statements assuming that the continuum and RG hypotheses of Parts I–III and the represented physical product comparison described above (in particular (64.9) with its perturbative comparison on the filtration pivots) are all in force. Section 71 verifies these inputs for the Wilson hierarchy. Use smooth separated test functions at positive separations unless specified; normalization scales are positive real length inverses tending to infinity. For convenience write O(g^{∞}) in an asymptotic comparison to mean a function/discrepancy smaller than every prescribed coupling power eventually (not a uniform statement in the number of powers); when comparing a family to a formal series to all orders, the analogous notation will mean its full asymptotic expansion, with any finite number of additional powers supplied on computing additional terms. We use real filtration-compatible changes of frame throughout, fixing the unit.

### 66. The leading trace coefficient

[November, p. 555](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=555)

The gauge trace anomaly relates the stress trace to the renormalized gauge action density with a coefficient determined by the beta function, as derived by Nielsen and by Collins, Duncan and Joglekar [40, 41]. We calculate the leading trace coefficient of the translation-normalized stress in the prescribed scheme. This coefficient tests the coupling and stress normalizations together.

Proposition 66.1 (Check by integrated insertion). In the aligned homogeneous X convention with these choices, within (65.10), one has

```text
4d(g) = −2b_{0}g^{2} + O(g^{4}),     b_{0} = (11C_{A})/(48π^{2}).
```

Here d(g) denotes its formal series, and unit changes, including choices in vacuum centering, are not measured. Thus with the localized translation Ward normalization this gives tr T^{E} = −2b_{0}g^{2}S+O(g^{4}) in the measuring variables at short distances (as an operator coefficient on the indicated frame; conditional in the actual application). It also gives the same coefficient for the Minkowski trace in the continuation convention of Section 46.7.

The extra action insertion must be integrated through its singularities at the other fields. A pointwise comparison at positive separation controls only the portion of the integral away from these collisions. We therefore differentiate on the finite regulator and project out the finite-dimensional freedom of local field normalization before taking any ultraviolet or collision limits. This derives the comparison without assuming the quantum action principle or a continuum scheme conversion for action insertions.

Lemma 66.2 (The two cutoff regions in (66.4)). Through formal order one, the contributions not included in the fixed-region comparison, after applying Π_{N}, tend to zero in the limsup sense as n → ∞ and then the two collars (inner δ and exterior reciprocal-radius R^{−1}) tend to zero. Use profiles fixed on the list in (66.1) and δ, R along dyadic sequences.

### 67. Point kernels from tested asymptotic predictions

[November, p. 565](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=565)

The preceding perturbative comparisons use smooth position tests. As a smooth test approaches a delta function, its derivative norms grow. The tested error bound alone therefore need not pass to point kernels. We instead combine the tested expansions with analyticity of the exact Euclidean hierarchy. The argument retains fixed perturbative orders and does not require pointwise cutoff fields at coordinate-plane ties.

Lemma 67.1. Suppose F(u, x) has distributional asymptotic series ∑_{j≥0}λ^{j}F_{j}(x) on the box with the following uniform profile-order property. For each fixed P and compact box in ℬ, the test bound on the error to order P is C_{P}λ^{P+ϑ} for some fixed ϑ > 0, on product tests supported in the compact, in a profile order at most D independent of P (i.e. multiplying by the product of their C^{D} norms is allowed; it suffices to take products of one-variable tests in all d variables). Suppose also that for some finite m, j_{∗}, on each compact subbox F extends holomorphically to a complex neighborhood of width c_{1}λ^{m} and is bounded there by exp(C_{1}λ^{−j_{∗}}), with constants depending on the subbox but exponents fixed. Then every F_{j} is smooth and the complete asymptotic expansion also holds in C^{∞} on compact subboxes (so with error to any prescribed power after sufficiently high truncation and with the same coefficients).

Proposition 67.2. On these hypotheses, (65.3) and the fixed-label converted predictions via (65.8) (at separated Euclidean shapes) hold as smooth point-kernel estimates on the shape, with any fixed number of shape derivatives. The limiting position-scheme coefficients of the correlations are real analytic on that separated domain; one may even obtain the asymptotic comparison of the position-frame correlation hierarchy on a sufficiently small fixed complex neighborhood of each such shape. Also the OPE statement (65.9) and its fixed-label conversion can be read as pointwise shape-kernel predictions through every fixed finite input/output horizon, with any fixed number of shape derivatives for the choice of exact OPE coefficient representative described below. This proposition doesn’t assert a Lorentzian collision limit or convergence after moving scaled points an arbitrary distance through the relativistic tube.

### 68. The nonperturbative separated OPE from the Wilson construction

[November, p. 569](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=569)

The exact source, fusion and detector estimates give the nonperturbative product bound (50.2). This section proves that bound directly from the Wilson construction, without a high-order analytic expansion of the reclosed densities. A finite-scale matched primary may depend on the exterior comparison. We keep the detector list fixed while allowing the auxiliary match to vary with the additional exteriors. Applying the fixed detectors to the unselected product gives a common prescription for the physical coefficients. The auxiliary matches bound its error for the allowed exteriors.

Use the real source, lattice, and hierarchy data of Parts I–III, with one admissible periodic schedule and its strengthening by further finite demands as necessary. As inputs from that foundation here take its actual Wilson trajectory, physical basis and kernel construction up to the unselected hierarchy (including its generic cutoff point passage), the graded field and compressed phase data in Theorem 30.1 and Section 44 (retaining local field identifications and invariance), as well as the replica, fusion and detector estimates of Parts I–III: • cone and exact reference normalization (22.4), complete physical matching and decaying discrepancies (22.6), and complete source propagation including the mixed and simultaneous initialization bounds (22.14)–(22.15), complete grouping with halo and its matched discrepancy arrays at Section 23.1, and full-array reflection bounds (23.10)–(23.15), including fits and seam/placement conditions as specified in those results. We can require the stronger margins and support powers at adjacent stages as usual. We use in particular the estimates on any number of copies with given compatible seams, not a product-measure rule for normalized expectations; • the varying-offset preparation in Lemma 29.1, including the Haar equation identity and its stencils and budgets (and Theorem 30.1 and its detector absorption argument on the continuum quotient), and the use of these estimates with the stronger halo costs in the fusion proof in Section 32.1. We treat all these estimates from the Wilson construction as inputs in this section. The finite-cutoff detector absorption used below has the uniform cutoff and period bounds of Theorem 29.2. Periods, reference levels, support gates and geometries in this comparison still have to be admitted; in particular no coordinate ties are used in the pointwise cutoff limit. As in Parts I–III, write s_{k} = log(1/a_{k}), and the subexponential allowances e^{o(s_{k})} for quantities bounded by C_{δ}e^{δs_{k}} for every fixed δ > 0 on any given finite scale and label demand, with the usual delays and plateau schedule of Section 48.

Theorem 68.1. On these data there is the exact separated, fixed-truncation OPE (50.3)–(50.4) in the same physical filtration through any finite output degree, valid simultaneously in the unselected hierarchy and all its character phases.

This proves the filtered matching bound on these data.

### 69. Exact spatial comparison for the perturbative interface

[November, p. 573](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=573)

The spatial argument in Sections 64 and 64.3 identifies the exact RG report with the intrinsic physical OPE and controls its error after applying the physical inverses. The proof uses the exact source and replicated-array estimates. It does not assume an all-order density re-expression. Section 70 combines this spatial estimate with the additional analytic and formal inputs needed for the perturbative comparison.

Proposition 69.1 (One Wilson hierarchy for the matching comparison). Fix the strengthened Wilson schedule, the cutoff laws (3.1), and the cylinders (3.5). At each field degree retain the ordered reference coordinates of §3.2 and §3.3; the label (d, v) always inserts the literal cylinder O^{N}(v; x) with those coordinates. For every strictly increasing sequence (R_{j}) from the admitted list of periods there is a single subsequence (R_{j_{k}}) for the unselected hierarchy and the auxiliary limits used in the correlation and OPE comparisons. Along this subsequence the fixed-period kernels converge to the unselected correlations uniformly on every compact set of mutually distinct points in (ℝ^{4})^{n}, for each finite field tuple of length n. If the full fixed-period limits of the tested Wilson moments already converge along (R_{j}), their limiting values are precisely the unselected correlations on this refinement.

Theorem 69.2 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

Theorem 22.4: the output cover support of a term with q ≥ 2 distinct roots spans those separated u regions (also with multiple alternatives for one slot there is at most one per copy slot in a nonzero term), hence has a traversal gain exp[−cqM_{i−1}]. Keep any fixed support reserves needed for the next such step. This closes the small-radius joint-propagation mixed norm to u jointly. • At u the full cell replication uses at most a fixed number of compact-root options per physical cell (the u mesh, 𝔰 and the number of tests in that cell are fixed). Undo final radii only on those marks being selected, apply the normalized test maps on these compact address sets and finally sum root alternatives there, with physical factors a_{u}^{4−h_{s}} and the given measuring factors. Use the stop estimate (22.15), whose product proof applies verbatim with these test costs. After taking the R-array replication root the per-site factor is fixed (O_{m}(1) at this step), and the per-selected-copy factors stay fixed as R varies. Chessboard then gives the claimed boundedness of each such tested top cylinder in a matching cell with any further separated insertions, by splitting the integral into the slots’ compact locations with margins and using the same estimate per slot. Reflection and translation fits for smooth compact tests require no cutoff stencil growth except the fixed top label halo about each sample; centers can be assigned at their actual locations inside the required seam cells as long as their supports fit with the needed margins. Applying this estimate to all translated tests which so fit doesn’t require hierarchy compatibility of their center location: include as above the entire u-preimage neighborhood of each such test, with sufficiently wide but fixed separation of choices across reflected cells, leaving the test pull as the actual shifted evaluation at those roots. The top coefficient vector at m is the same at every position. Seams for this calculation must themselves induce admissible hierarchical symmetry and translation copies of these master columns; those just specified through depth u do, so all reflecting coefficient transforms and preimage sets agree exactly. To test with multiple cells in one configuration use those same seams as needed for the chessboard factors (they can be chosen from the a_{u} grid after taking u sufficiently deep, with fixed relative margins). These observations apply to the fused array below also. • Now replace each test derivative at top with its finite-difference representative exact through a fixed Taylor degree A > h, and sum by parts. On compact physical tests with those derivatives the replacement error is O(a_{N}^{A+1−h}e^{o(s_{N})}) in full-group sup norm by the top budget, and vanishes also in separated moments with any number of copies by the same cell argument. The resulting top stencil summed against the untranslated test is literal with its full estimated budget: it is just a_{m}^{h}a_{N}^{−h} times the finite linear combination of the stencil translates, with coefficients within the inverse-string and top goods and full-group bounds. It fits in a fixed top halo. Apply the consequence of Theorem 30.1 described in Section 64.3 and checked on planes at the end of the proof of Theorem 68.1: this uses ordinary detector and equation/Haar matching on literal stencils with that budget, the equation error times 1 + ‖v_{⊥}‖ from the presentation, and absorption in fixed physical detectors. The requisite bounded detector values can be taken from smooth tests. More explicitly, the comparison with the common physical match at the fixed reference follows from (22.6) and (23.15) applied to this literal cylinder, with bracketing of its literal and orientation translates permitted here; its equation comparison is exactly the array error (30.3) with this presentation and the perpendicular top match added. Choose smooth separated detecting tests with those bounded values from the previous bullet. Such detectors for the origin reference can use a compact center smearing and the same translation on the exterior, by translation invariance; the lattice error in using exact translates vs the smooth profiles there vanishes with N from the smooth convergence of those profile-function tests and the uniform test-family bounds. The left inverse is fixed in the continuum and bounded also on the finite-regulator physical complement for those tests by the detector convergence and rank. The finite-cutoff detector absorption used here is recorded explicitly in Theorem 29.2. Thus the detector absorption following (30.6) bounds v_{⊥}. This identifies each literalstencil limit with a field in W_{≤h}. To pass the identification through a joint moment, insert the matches successively. At each replacement keep the other matches as bounded physical primaries or as vanishing discrepancies with their own replicated cell bounds. The exact equation cylinders enter as Haar identities on disjoint stencils. The errors vanish on each such test also on arbitrarily many copies to be used in a subsequent ground compression by their own 𝔷 estimates (take fixed many copies first). It follows that limits of the normalized top sources themselves realize U_{m,h}^{♮} upon the common subextraction of limiting bounded reference and detector data, in those same separated moment tests. The identification also holds in the character phase: the ground kernels of these field combinations are identified from those moments and the unselected reconstruction, or apply the same copy bounds in the field-class preservation argument of Section 44. The exact T_{i} matrices at fixed admitted levels likewise have uniformly bounded norms and inverses with the reference conventions there. Take their limits along that refinement also. Keep one such common diagonal subextraction on the countable assembly of these demands (extend from a dense set of profiles by the uniform test bounds). Then exact transmission with this normalization gives the exact claimed between-level identification. These arguments assume the cited Wilson hierarchy and full cell estimates, not just test-by-test compactness of moments. • Finally, for π_{n}^{W}U_{m,h}^{♮} propagate the coordinate graph of low joint weights < n, using (62.1) and the true normalization including the germ errors. The leading matrices have the diagonal gap L_{i}^{−1} and zero upper-right block from high to low weight, with the pre-block bounds just as in (62.1). Thus the matrix calculation in the proof of Theorem 68.1 gives the same cone and transverse bounds for this alphabet, including also test-unit letters. In verifying its graph cost in the threshold coordinates here the additional matrix error on top of the inequalities there is O(C_{J_{i}}L_{i}^{h}η_{i}^{w}) on the graph columns by (62.2); this fits every stipulated margin. For the filtration containment of that plane in the limit re-encode its corresponding cutoff cylinder at horizon n−1 as in the same proof, here using also the identical address-to-finite-difference conversion on that top cylinder: the top vector starts supported only in top weights < n, and the factor e^{−(h−n+1)s_{N}+o(s_{N})} in its size cancels the change of announced engineering power at top. Its fixed-stencil presentation is therefore subexponential after that re-encoding; the already established higher-family field/test bounds give the bounded detector readings needed for the same lower-equation absorption step in the proof of Theorem 30.1 (on that family of low-plane vectors use uniformly bounded physical reference coordinates at the fixed reference before doing the re-encoding). This proves containment exactly as in the cited proof. Hence transport to a fixed admitting reference in any graded quotient of weight n still costs at most e^{(h−n)s_{m}+o(s_{m})} and endpoint t/g conversions cost e^{o(s_{m})}. The physical measuring factor a_{m}^{h} then gives (64.6). The complete signed report discrepancy We now place the difference between the product and the exact report in a replication array. Fix m, b, r first and work at any N sufficiently finer, with constants uniform in R as for the preceding ordered limit. A replication arrangement will use a fixed physical cell side 𝔰 with the seam fits just discussed, chosen small relative to the exterior clearances but large relative to r, with compact product center test supported in its interior with positive margins. Strengthen u initially so all its geometry, including that of the exterior detectors, fits with the required u-mesh separation. As in the preceding argument allow arbitrary center location inside these cells with those margins, reflected with hierarchy-compatible seams. Preparing a product cylinder in a copy uses the complete product of the normalized top cylinders on the relative shapes with arbitrary integration of the center against this compact test, real or complex, without removing a constant or its cross terms. Use as cutoff roots in its slots every preimage of all center-support u ancestors and all their bounded physical enlargements sufficient to include any contributing root at m or b in that product.

Therefore those decaying envelopes are permitted in the complete mixed continuation to u, with only the adjacent ratio L_{i}^{γ} and the finite conversions discussed above. At u use the denominator and full cell replication estimate as for the field proof, including the physical a_{b}^{h} per discrepancy after capture.

### 69. Exact spatial comparison for the perturbative interface

[October, p. 570](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=570)

Theorem 69.1 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

The count per prescribed root proves the grouping estimate even when the number of possible roots in a whole macroscopic cell grows.

### 70. All-order comparison of exact and formal correlations

[November, p. 585](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=585)

Fröb, J. Holland and S. Hollands derived all-order bounds and gauge Ward identities for perturbative Euclidean Yang–Mills correlations with composite insertions [42]. We now bound the difference between the exact Wilson correlations and the perturbative expansion at each fixed order. The comparison must control the supports and normalization of the marked density in both calculations. Parts I–III supply the exact Wilson estimates. The preceding sections supply the formal estimates on their stated domains. The comparison retains the full represented density through every change of labels and supports.

Theorem 69.2: all real estimates are uniform in those cutoff tails, and Proposition 59.2 permits replacing the finite-top formal coefficients with their k-reference limiting answers. Estimates in the fixed physical reference using (69.2) then wrap up this comparison. At horizon zero the physical unit coefficient of the separated OPE differs from the same exact output report by spatially flat error as in the theorem, and the actual correlation itself has that same estimate by the exact OPE error and (64.6); use the unit-preserving convention and its separate test-unit support as in Section 64.3.

Theorem 70.1 is an implication from the explicit inputs (E1)–(Fk). Its proof establishes the required label re-expression and controls the reporting geometry. Section 71 supplies the nonlinear Wilson, diagrammatic and scheme inputs on one strengthened schedule and applies the theorem to the exact hierarchy.

### 71. The position-scheme comparison

[November, p. 593](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=593)

We now combine the exact Wilson hierarchy, the represented renormalization-group estimates, and the finite-dimensional normalization maps into the position-space comparison theorem. All estimates use one admissible schedule. Wilson lattice Feynman diagrams and physical position conditions define the perturbative prescription. We compare its predictions with the exact hierarchy to every fixed order. Part V then identifies the conventional subtraction schemes. The perturbative prescription The positions and OPE statements in this result are Euclidean, after vacuum selection by any of the characters, or on the unselected hierarchy. Use as physical labels the ℌ-equivariant filtered physical fields of Parts I–III, including the derivative and stress system there. Use the real orthogonal free on-shell curvature Wick labels, with color metric and g normalized by the same conventions, as the basis for the continuum perturbative prescriptions (including the unit). All arities and grade filters are taken fixed at a time. The conventional scheme used is separated-position renormalization, defined via lattice perturbation theory (LPT) on the gauge-invariant operators: take Wilson bare lattice diagrams (including Haar Jacobian, and the gauge-rule Jacobian if changing gauge as specified in Section 56), with zero-mode and IR regulator the large even inversion-quotient tori there. Initialize invariant built operators as top Wick-jet-subtracted curvature stencils, include filtration triangular field renormalizations preserving the unit, reflection conventions and ℌ, and choose them by the fixed physical-position correlation conditions of (58.7) at the renormalization length. Use the fixed position coupling diagnostic of Section 60, a smooth invariant moment renormalization condition at that same length with the continuum unit-tangent normalization computed in Section 54. For precision on the ingredients: keep the determinant of gauge fixing of Section 56 (tree convention on the inversion lattice, or the equivalent linear Feynman gauge there with constant-site adjustment), the common denominator before coefficient reading, one independent Haar measure per inversion orbit, the center and IR period and top mesh sequences of Section 60, and the exact bare stencils and weights stated in

Theorem 58.1. These instructions concern formal coefficients at the flat saddle (including any finite, not growing, order of loops taken via those Gaussian diagrams). Take the limits order by order only after imposing the position prescriptions and expressing in this same position coupling; on the result take also the mass-independent field scheme adjustment N(g) computed in Section 61. The formal predictions so obtained are tested on smooth profiles with compact separated supports in physical units of the renormalization length; power-sized enlargements and changes of the latter length are only used with the costs specified in the proofs. For Wilson coefficients in this scheme use also the infrared-separated prescription on those diagrams (far exterior probes, (61.10)), with the stated limits and normalization conditions.

Theorem 71.1 (UV comparison in a position scheme). (1) These perturbative prescriptions converge to each fixed order on the separated Euclidean tests. In particular the prescription for Wilson coefficients gives a PT OPE on those tests, with the power-log dilation law (61.11) and tested PT correlation errors of order r^{h+1−n} times powers of 1 + | log r| when truncating at output h with total input engineering weight n. The running convention gives β_{X}(g) = −11C_{A}g^{3}/(48π^{2}) + O(g^{4}), b̌(g) = O(g^{2}), with b̌ grade preserving. All coefficients at these horizons are defined by the diagram prescription, the specified finite field, normalization and flow operations and limits, not using the actual separated Wilson correlation kernels.

Proposition 59.2, with the free projection identities of Section 52. The contraction and inverse-string argument applies as follows: unchanged coupling and slot/rank deterministic transmission on a π-null formal packet can test any field-link polynomial list and test-address polynomial of joint weight ≤ h, with output costs in only the strictly lower coupling inputs. Use invariance as a series, so its gauge-gradient test and the replacement from A_{tr} to A_{0} can themselves spend strictly lower coupling inputs; at degree zero they are exact horizontal identities. The polynomial-link claim follows by the radial plus gradient decomposition in the lemma (line integration is triangular invertible and transports polynomial gradients to lattice gradients); remaining address and position factors in those coefficient tests cost the finite stipulated moments, so the identities tested first at finite support extend also on these polynomials. Joint Taylor then gains L^{−h−1} from A_{0} and address remainders on lengths below L, and charges the larger lengths directly to the same input moment as in that proof.

For example the two-gradient contraction in (54.6) over w uses a symmetric tensor after integration, so only the symmetric part of the triple antisymmetric-matrix product contributes, giving the epsilon contraction times D_{0}(x−y) as stated there, with the nonzero far limit. Restoring the distributional single-line integrals in that calculation uses clearance of every other mark and vanishing of the multiplied coefficient to order at least one at any degree-four singular line, so doesn’t invoke a contact prescription on intersecting singular supports. This confirms f′_{L}(0) = 1 in the continuum positioning proof. The fixed-scale rates then needed at every order follow from the diagram-limit calculations (including (59.3)–(59.10)), not from a further continuum perturbation theorem.

In particular the absence of quadratic nonlinear coefficient at a fixed auxiliary ratio follows first from this neighbor comparison with f_{L} tangent one and no quadratic term in the adjacent step, before invoking the additive generator property; with this zero the cubic coefficient is additive in the logarithm, determining the stated −b_{0} by the same comparison for arbitrarily large admissible constant factors. To infer b̌ = O(g^{2}) use specifically the first-order continuum test before (65.1) (all required arities there can be taken as finite enlarged lists as just checked): its resonant degree at a one-cubic insertion with two legs to a mark would require a remaining external harmonic divergence-free vector jet of total spin at least 3+t_{1}+t_{2} if those slots have derivative orders t_{1}, t_{2}, impossible on the two antisymmetric tensor slots even after their derivatives. When one leg attaches to the mark, the differentiated fundamental solution has a homogeneous distributional extension. Its resonant moment under dilation of the Taylor cutoff is therefore zero. Additional common-degree finite local fields from the continuum subtraction or Gram calibration have no such scaling moment either.

Proposition 67.2. Use its choice of point detectors on this extraction. The real bounds on compact sets are uniform in the characters by (50.2); the reflected correlation bounds used for analytic continuation have the same uniformity by Section 44. The proposition thus applies on separated compact sets to each correlation and each output coordinate, with any fixed number of shape derivatives. Subtract through order N+1 and bound the order-(N+1) coefficient on a finite cover of the compact set to get the stated O(|t|^{N+1}) remainder through order N. Multilinearity on the finite input spaces extends the bounds on basis words to arbitrary fields with the product of their norms. Summation over output coordinates gives the bound for the whole field in (71.1). This proves item 2. □

### 71. The position-scheme comparison

[October, p. 588](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=588)

Nonsingularity requires the signed continuum comparison to agree with the triangle calculation. The harmonic Taylor subtraction and the lattice equation used around (53.16) act on a finite-dimensional local test. Their sign can therefore be checked at this order without assuming a quantum action principle at all loop orders. The lattice shell powers at (53.9) indeed gain at least the scaled shell radius after subtracting through the mark’s weight; an open Taylor remainder in a potential leg suffices even if attaching through a curl on that leg by using one more difference in its remainder bound. The only large remaining local differences are the (53.17) terms on invariant on-shell polynomial inputs, and these are retained on the lattice stencils (53.18) with errors multi-plied by O(a^{n+1−n′}), then detected on free tests with a bounded inverse on the variations off the infinitesimal kernel as in the proof of Theorem 53.1.

### 72. Local bounds for smoothed field insertions

[November, p. 609](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=609)

The stronger nested-product estimates require control of complete field insertions over short stretches of the RG evolution. We establish a local bound here, after fixing the position-scheme frames and before using those estimates in the OPE. The same lemma will control the real-time continuation in Section 91.

Lemma 72.1 (Smoothed short slab). Use a sufficiently fine measuring mesh m and the position fields Ȟ_{1/a_{m}} at that scale, through any fixed horizon with unit-bounded frame coefficients. Use also a smooth spacetime profile ϕ supported in a sufficiently small fixed neighborhood of the origin in scale-m coordinates, say the interior of the side-1/4 cube centered there. Then

```text
(72.1)           ‖∫ dw ϕ(w)𝖨_{Ȟ_{1/a_{m}}(v)(a_{m}e_{4}+a_{m}w)}(2a_{m})‖ ≤ C(1 + log(a_{m}^{−1}))^{C}‖ϕ‖_{C^{D}}
```

with some fixed C, D on this list. Constants may include the list throughout. They are also uniform over character phases. In particular for the same list

```text
(72.2)                        ‖𝖨_{Ȟ_{1/a_{m}}(v)}^{∘}(2a_{m})‖ ≤ C(1 + log(a_{m}^{−1}))^{C}.
```

Proof. The general cell estimate would incur the ϵ loss in 23.2 even at the scale of the insertion.

### 73. Finite nested operator products and their position-scheme comparison

[November, p. 615](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=615)

J. Holland and S. Hollands proved associativity of the OPE in perturbative Euclidean scalar field theory by comparing a direct expansion with successive expansions of nested clusters [43]. We prove uniform OPE estimates on degenerating multicluster geometries, with any fixed finite intermediate horizons, and then compare the finite nested expression with conventional perturbation theory. The estimates retain the next-engineering-order accuracy, up to anomalous losses, at each replacement. We use the results of Sections 68, 61, 71, and 10–47. An internal match and the final output estimate can occur in the same source calculation. We therefore keep a common blocking origin throughout each simultaneous comparison.

Corollary 73.2 (Power bounds on separated subtrees). In (73.1)–(73.3) one may allow 0 < q_{v} ≤ 1 under the following separation condition. All leaf positions and internal centers below v lie within Ms_{v} of x_{v}, and every position or center in one child subtree is at distance at least ηs_{v} from every position or center in a different child subtree. Here M < ∞ and η > 0 are fixed. Vertices with one child or no leaves are allowed. In (73.2) it suffices that the exterior points be at least δ > 0 from one another and from all the leaf positions and internal centers. The constant and the upper threshold for R are uniform in the exterior positions and in the vacuum character. For a single cluster this gives the ordinary OPE remainder with only a lower clearance from its center and between the exterior points: for MR < δ/2 its leaf positions then have at least half the prescribed clearance.

Proof. First keep the small ratios of Theorem 73.1 and remove the upper bound on exterior distances.

### 74. A two-field contact extension in the position comparison

[November, p. 628](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=628)

Brunetti and Fredenhagen showed how Taylor subtraction extends a distribution of finite scaling degree across a collision and identified the freedom to add derivatives of delta functions [44]. We use this subtraction in each singular output channel of the two-field OPE to define a Euclidean prescription and compare it with perturbation theory. The estimates are uniform when the normal test crosses the entire collision at the measurement scale. Power divergences and contact terms that mix different fields enter when the test reaches the collision. Analytic continuation of the separated kernel error alone would not control these terms. We use the scale-generator and position agreement of Section 71, Proposition 67.2, and (65.8), together with the exact OPE and detector construction of Theorem 73.1, under their stated hypotheses. The multiple-collision extension is constructed in Section 76 and compared with PT in Section 90.

The deep tail. On the remaining tail λ < g_{s}^{B_{0}}, a comparison at a common coupling is unnecessary.

The two-field argument uses only the one-length scale law and the spherical and frame estimates already established. For multiple collisions we must retain the product of the signed remainder gains in the collapsing normal variables. We must also bound the coupling-order remainders on degenerating shape shells without spending an inverse power of the parent physical length. Sections 75 and 76 supply the former, while Sections 88–90 supply the latter and complete the multiple-contact comparison. A single moving-parent replacement estimate alone would not supply either additional control.

### 75. Offset realization and simultaneous signed replacement

[November, p. 633](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=633)

A cylinder matched at an arbitrary offset of the global hierarchy need not have the coefficients of a cylinder matched with that point as hierarchy origin. We prove that its separated limiting readings nevertheless have a uniform realization in the same filtered physical field space. The finite-cutoff bounds are uniform in the offset, and the identifications hold inside simultaneous products. These facts extend the alignment arguments of (29.1), Theorem 73.1, and Section 29; they supply the signed replacements used in the multiple-contact construction. We keep the continuum and strengthened Wilson hypotheses of Section 73. Let R_{T} denote the torus period.

Absorb the last term. This proves the asserted uniform estimates. The same argument works from any other fixed-depth origin reference at or deeper than m_{H} by finitely transferring its coordinates with both 22.2 bounds.

Corollary 75.2 (Disjoint simultaneous signed replacement). In a tree geometry as in Theorem 73.1, mark any finite subset 𝒟 of its nonroot internal vertices, assigning to each a fixed nonnegative horizon h_{u}. Recursively feed each such internal cluster not as the complete product of its child inputs, but with (∗∗) (1 − Q_{h_{u}})(product of its child inputs) into the parent, placing every projected output at the indicated x_{u}. Here Q_{h_{u}} denotes the fixed projection onto that horizon, not the scale-dependent coefficient choice. Other internal vertices feed the product of their child inputs (with all prior operations already applied). Use the coefficient readout π_{j}Q_{R} of the resulting root product with these signed insertions, where the root projection is the usual length-dependent one. Then for a fixed η > 0 sufficiently small (one may take any fixed sufficiently small fraction of the Wilson matching gain for the given finite geometry) one has

```text
|π_{j}Q_{R}(resulting product)| ≤ CE_{T}R^{d_{j}−σ} ∏_{v≠o} q_{v}^{−σ_{v}} ∏_{u∈𝒟} q_{u}^{h_{u}+η},
```

with the scope and arbitrary small power-loss meaning of E_{T} as in Theorem 73.1, and including all the finite-list and support and detector gate choices therein. The analogous tested physical hierarchy bound without taking Q_{R} and in its place applying a fixed separated exterior test costs the same bound with d_{j} = 0. If using also a fixed 1 − Q_{h_{o}} subtraction at the root, the latter tested bound costs instead R^{h_{o}+η} times that same expression with d_{j} = 0 (all exteriors still at fixed physical clearances).

### 76. A field-local extension across multiple collision strata

[November, p. 638](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=638)

Epstein and Glaser developed the recursive extension of perturbative time-ordered products to coincident points [45]. Using the simultaneous signed estimate of Section 75, we extend the exact

Euclidean OPE through multiple collision strata. We keep the construction of Parts I–III, continuation data, and hypotheses of Theorem 73.1 and the preceding section. At a proper collision we first extend the groups of points that have already met. To continue through total collapse, we must sum their annular bounds and show that the local prescriptions agree where the collision patches overlap. The all-orders coupling comparison for this prescription requires the additional estimates of Sections 88–90.

Theorem 76.1. Under these conventions (76.1) is a well-defined field-local prescription through all the diagonal strata, with the operations on strictly separated groups compatible on overlaps and fixing the unit insertion at the one-field arity. Here field-local means that the modifications at collisions use only the prescribed field channels and finite normal delta jets as in Section 74, also applied recursively on the proper strata. We assert in particular the following bounds: • The punctured distribution on any arity I, tested on a fixed-scale-width annulus in the relative normal coordinates of collapsing length r with the normalized test r^{−N_{I}}ϕ(y/r), has on fixed exterior pairings cost C_{ϵ}r^{−d_{I}−ϵ}‖ϕ‖_{C^{D}}, for all fixed ϵ > 0 and some fixed test order D for the arity and its labels and tests. Here one can take r → 0 for each fixed s, or use this bound uniformly for 0 < r ≤ C_{∗}s with any fixed C_{∗} and all sufficiently small s. On projecting its output by a fixed Q_{h} at any given horizon and reading weight w ≤ h, the cost is instead C_{ϵ}r^{w−d_{I}−ϵ}‖ϕ‖_{C^{D}}. On testing the residual instead, 1 − Q_{h}, against those exterior targets the cost can be taken Cr^{h+η−d_{I}}‖ϕ‖_{C^{D}} for a fixed η > 0, depending on the arity and chosen hypotheses. On r ≤ C_{∗}s and sufficiently small s one can use the length-dependent Q_{s} through those same horizons with the same bounds, under corresponding further diagonal threshold requests as in Theorem 73.1 (for residual through h here use 1 − π_{≤h}Q_{s}). • The full distributions (for fixed sufficiently small subtraction length) have normal scaling degree at most d_{I} at total collapse. In the running subtraction prescription, on normalized compact relative tests ϕ_{s} = s^{−N_{I}}ϕ(y/s) with support even through total collapse, read the extended coefficients by applying the same Q_{s} to 𝒯_{I}^{s}[ϕ_{s}], as at (74.2). Then in output weight w they cost

```text
C_{ϵ}s^{w−d_{I}−ϵ}‖ϕ‖_{C^{D}},
```

and in tested Euclidean hierarchy correlations against fixed separated exterior shapes on that compact the residual after taking the coefficient sum through any fixed horizon h costs

```text
C_{ϵ}s^{h+1−d_{I}−ϵ}‖ϕ‖_{C^{D}}
```

for some fixed D depending on these demands. As in the two-field case no positivity is asserted on overlapping tests under this prescription. The all-order PT estimate on the integrated tests is proved in Section 90 using additional bounds.

### 77. Polylogarithmic strengthening through multiple fusions

[November, p. 645](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=645)

We strengthen the nested OPE of Sections 73–76 by replacing the small power losses with fixed powers of logarithms. The proof uses a new capture convention and the aligned measuring frames of Theorem 71.1, with its hypotheses and finite schedule requirements. These provide the required control at each moving fusion scale. We use the same physical basis as in (73.1).

Theorem 77.1. Take the smooth coefficient convention of Theorem 73.1, possibly slowing the detector threshold entrance further. In that theorem the exact estimates (73.1)–(73.3) hold with all the overall and ratio ϵ losses replaced by one

```text
C  ∏_{v internal}(1 + log(1/s_{v}))^{C}.
```

Likewise in Corollary 75.2 (may decrease its positive constant η). Take the same Euclidean scopes on exteriors and compression as there. Consequently in Theorem 76.1, take the annulus estimates and extension estimates with all the inverse-power ϵ losses replaced by fixed polynomial powers of 1+log(1/r) or 1+log(1/s) respectively, where r denotes the shell radius there and s the subtraction length, retaining also a fixed strictly positive gain on the punctured residual estimate.

Theorem 77.1. The raw root estimate uses L_{d_{j}} directly; the root spectator error uses H = D + 1 and the discarded L_{H} term without a parent preparation cost. This proves all three bounds for the same fixed functions of positions and center, regardless of the allowed ratios. Equation (50.7) also identifies the low rows with those used for the single-cluster perturbative comparison, before any tests or shape derivatives on these domains.

These logarithmic bounds are the exact OPE and correlation estimates used in the multiple-contact PT comparison of Section 90. That comparison also requires the longer-interval and shrinking-separation estimates proved next.

## V. Comparison with conventional perturbation theory

### 78. Overview of Part V

[November, p. 655](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=655)

Part IV fixes the perturbative coupling and field normalizations by prescribing correlations at separated points. This choice lets us compare perturbation theory directly with the Wilson construction. For comparison with conventional Yang–Mills calculations, we need to express the same predictions in a scheme defined by subtraction of ultraviolet divergences.

We fix the continuum reference for each gauge group before choosing a Wilson lattice family or an infinite-volume subsequence. Its correlation coefficients are the renormalized continuum graph sums. Its ordinary OPE is determined by inserting the fused field in those same correlations with arbitrary separated exterior fields.

After a finite change of coupling and field basis, the perturbative expansions of the separated correlations and OPE coefficients agree with those computed in the modified minimal subtraction scheme, denoted \overline{MS}. By comparing lattice diagrams with their dimensionally regularized continuum counterparts, we show that local counterterms compatible with gauge symmetry account for their short-distance differences. Once we remove the infrared regulators on both sides, the position conditions determine the finite change. We then follow the comparison through collisions and into real time, where the spectral distribution of the stress trace tests whether the constructed theory admits the free-field realizations specified below.

There remains a finite freedom in the coupling and the physical fields. We use the same position measurements as in Part IV. At every order we first normalize the fields, then read the coupling from the connected three-point function of the prescribed cubic self-dual and two quadratic anti-self-dual curvature insertions. Its signed tree coefficient fixes the normalization of the coupling.

We can identify the OPE coefficients by coupling their output field to separated exterior insertions.

Local insertion bounds also carry the short-distance expansion into the stated tube and Jost domains. For the stress trace they give both a leading two-point function and an asymptotic law for its integrated spectral measure. This law excludes the free-field realizations specified below, including the broader class considered in Section 93.

### 79. Minimal subtraction in lattice spacing and the leading logarithms

[November, p. 657](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=657)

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

### 80. From the position scheme to dimensional minimal subtraction

[November, p. 679](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=679)

Theorem 71.1 identifies the exact ultraviolet expansion with perturbative Wilson diagrams normalized in position space. Section 79 expresses those diagrams in terms of subtractions in the lattice spacing. To compare with the conventional continuum calculation, we now pass to dimensional regularization and modified minimal subtraction, denoted \overline{MS}.

The target prescription continues Lorentz tensor contractions to D = 4−2ϵ dimensions, uses loop measure (82.1), and subtracts the ultraviolet poles. We remove the temporary infrared cutoff on separated physical correlations. For composite insertions we keep the tensors open until subtraction is complete. An evanescent tensor vanishes in four dimensions, but its product with a pole can have a finite four-dimensional part. Section 82 specifies the prescription that retains these contributions.

The comparison determines a formal change of coupling g = f(t) and compatible finite changes of physical field basis Z(t). Here t is the position coupling and g is the \overline{MS} coupling at the same renormalization scale. These maps are independent of the insertion geometry and the vacuum character. Theorem 87.1 gives the asymptotic comparison obtained by making this substitution.

### 81. The master equation under Gaussian integration

[November, p. 679](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=679)

The counterterms used in comparing the regulators must respect gauge symmetry. We express that constraint by the Batalin–Vilkovisky (BV) master equation [48] and show how Gaussian integration carries it from one scale to the next. It will restrict the counterterms in Section 83. For this argument the infrared cutoff stays fixed. Sections 85 and 86 treat the continuum and quotient limits, including the constant ghost modes on the quotient.

The derivative sums connected graphs with one substitution. Equivalently one may introduce an odd parameter for that substitution. The identity (Q+ℏΔ_{ρ})e^{ℏ∂_{P_{0,ρ}}} = e^{ℏ∂_{P_{0,ρ}}}(Q+ℏΔ_{BV}) follows from (81.5). Applying to e^{I^{e}/ℏ} proves (81.6) by the order-two differentiation rule and the ratio expression for the derivative of W. This is used here as is for the lattice (first on finite tori; in the infinite-volume local-kernel usage every P_{0,ρ} at fixed a, ρ is summable to every moment by smoothness of its multiplier, so the same identities on connected kernels follow for example by periodization and dominated convergence). For continuum dimensional graphs its use needs a cutoff or a continuation argument, given separately. We will also use the composition rule W(W(U, P_{1}), P_{2}) = W(U, P_{1}+P_{2}) for changes of scale, which follows directly by cancellation or grouping internal edges tagged by the two propagators. Differentiating with respect to log length gives the effective-action flow of Polchinski type [50]

```text
(81.7)                      ρ∂_{ρ}W(ρ) = ℏ∂_{Ṗ_{ρ}}W(ρ) + 1/2 [W(ρ), W(ρ)]_{Ṗ_{ρ}}
```

where the square brackets here denote the cross term in the same order-two differentiation, for the indicated even contraction rather than the BV contraction ([X, Y ]_{P} = ∂_{P}(XY )−(∂_{P}X)Y −X∂_{P}Y ). These identities apply to source degrees as well.

### 82. Dimensional prescription before the adiabatic limit

[November, p. 683](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=683)

We define dimensional regularization (DR) with a Wilsonian infrared cutoff at length ρ. The modification of the propagators at high momenta is exponentially small. We need a prescription that remains compatible when this cutoff changes, or when we integrate down to lower momenta. With physical couplings and fields expressed in four-dimensional units, each independent momentum integration uses

```text
(82.1)                   (ζμ^{2})^{ϵ}(d^{D}k)/((2π)^{D}),     D = 4 − 2ϵ,     ζ = e^{γ_{E}}/(4π),
```

γ_{E} Euler’s constant, μ > 0 the \overline{MS} renormalization mass. That is, factors of μ are arranged so that translation-invariant vertex kernels (conservation factored out) use four-dimensional engineering dimensions, with (82.1) once per independent loop at all gluon, ghost, and antifield contractions, including BV loop contractions. Equivalently write the momentum conservation delta dual to this measure at each vertex, and use convolution and position Fourier measure accordingly (one overall position action integral uses the inverse factor (ζμ^{2})^{−ϵ}). Subtract just the pole part at ϵ = 0 with this choice. Use ℏ = g^{2}, where g fixed here denotes the \overline{MS} coupling at μ; local counterterms below enter with positive powers of ℏ and no finite term. Set initial polynomial powers of g aside on operator normalizations. In this section “bare DR graphs” means graphs computed with no dimensional pole counterterms (we allow arbitrary given polynomial input vertices); of course this terminology does not specify any bare lattice graphs.

### 83. Comparison of lattice and continuum kernels

[November, p. 691](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=691)

Reisz proved all-order perturbative renormalizability of lattice SU(N) gauge theory by lattice power counting and gauge identities [51]. Here we specialize to D = 4 and compare the resulting Wilsonian kernels with translation-invariant Wilson lattice diagrams, including the kernels with a composite insertion. We need at most one J, where J denotes a continuum source or a source on the lattice sites. Fix a horizon d_{max} for the engineering dimension of G-invariant operators, including the unit when needed. The unmarked calculation and all calculations at smaller source horizons are shared. Uniformity in the horizon or perturbative order is not required.

A coefficient with labelled field slots is a translation kernel. Include the graded symmetries of field slots by the usual symmetrization, and fixed color/discrete tensor components or a sum of their absolute norms. The slots may be lattice sites or link midpoints. Here is the position convention at length ρ. Strip the common integration on any one slot (the anchor), and let the kernel act on a smooth test f of all offsets from the anchor, taken in units of ρ. In doing this multiply the resulting reading by ρ^{E}. Thus the Fourier version (with dimensionful kernels defined against the corresponding field variables) is precisely ρ^{E}X̂(p/ρ), p dimensionless, with conservation eliminated; lattice signs on crossing momentum periods are retained. For example, a site sum coefficient already written with weight a^{4} on the output anchor and as ordinary sums in offsets acts just by those offset sums (no further lattice measures inside the offsets), and a degree-E derivative vertex written at a point at dimensionful scale has bounded order-E reading at length ρ. The same convention is used for vacuum kernel contributions with slots, e.g. quadratic unmarked contributions; we discard scalar revealed volume-normalization constants. For J strip its own position when convenient (source tested with the same root lattice measures); translation of a scalar one-point expectation thus still has its single anchor, with no offset.

Lemma 83.1 (Shells). In dimensionless units of ρ ≥ a, each lattice shell position kernel ρ^{w+w′}Ṗ_{ρ}^{a}(ρx), on its appropriate coset of (a/ρ)ℤ^{4}, admits a smooth extension with bounded Schwartz seminorms (uniform also at ρ = a). It differs in each fixed such seminorm by at most C(a/ρ) from the continuum normalized shell. Use the same assertions for the scale bracket kernel induced by H(ρ^{2}ℓ), with w + w′ = 4, and for scale derivatives of these shells needed on fixed intervals. Here position kernels include the inverse Fourier convention d^{4}p/(2π)^{4} and act with lattice measure a^{4} or ordinary volume. On the discrete lattice the analogous norm bound and existence of smooth extensions at scale a hold for ρ^{w+w′}P_{0,ρ}^{a}(ρx) at ρ = a as well.

### 84. Gauge identities and the implementation of counterterms

[November, p. 696](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=696)

Lemma 83.2 determines which Taylor coefficients must be matched. We still have to realize them by changes compatible with lattice gauge symmetry. The local cohomology calculation leaves a change of gauge coupling, changes of the invariant operator insertions, and canonical transformations of the auxiliary variables. Theorem 84.1 implements these changes on the lattice with no mass parameter.

We determine the allowed counterterms from the four-dimensional Becchi–Rouet–Stora–Tyutin (BRST) cohomology. Becchi, Rouet and Stora applied this symmetry to gauge-theory renormalization [52]. Tyutin independently derived the non-Abelian Ward identities in the operator formalism [53]. Joglekar and Lee established the corresponding mixing structure for gauge-invariant composite operators [54]. Here we keep track of the field rank and lattice symmetries in the local representatives. Take s = (I^{cl}, ⋅) on integrated local expressions, with or without one arbitrary source J for testing local densities. Work translation invariantly (constant tensors), modulo integration by parts. With J present this is just s on the differential polynomial in jets multiplying J after moving any test derivatives onto the jets. Only study even ghost number zero in the kernel, taking the compact G invariants throughout, and signed-axis invariance on unmarked densities (and the indicated tensor actions on J sources, which can equivalently use group projection at each step).

Theorem 84.1 (Implemented analytic matching). Use the continuum prescription above for the unmarked theory and for one source at a time. For each source choose a physical free on-shell label of fixed weight, its equivariant lift and classical covariantization, and a dimensional tensor prescription as in Section 82 whose tree-level four-dimensional value is that covariantization. Let r be a common lower bound on the dynamical field rank of the dimensional source before specialization and of the initial invariant lattice stencil. The listed operations give lattice top choices through every fixed formal order satisfying the quantum master equation and 𝒦, with minimum source rank at least r − 2j at loop order j. The unmarked data and unmarked generator operations are common to all sources and independent of positions, continuum hierarchy, and phase.

### 85. Separated continuum correlations and infrared removal

[November, p. 701](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=701)

At order zero in g in the scaled operator convention, these continuum answers are the usual free

Our comparison with \overline{MS} at separated points subtracts the ultraviolet poles with the infrared regulator in place. Conventional dimensional regularization integrates over the full momentum or Schwinger parameter range, separating infrared and ultraviolet contributions when required and allowing scaleless vacuum integrals to be set to zero. For the separated physical correlations considered here, the two orders of limits agree. We may take the full propagator limit in the dimensionally continued Feynman integrals before specializing to four dimensions, without a finite infrared adjustment. We use the Gaussian/Schwinger definition of dimensionally continued integrals, always continuing the short

UV pole counterterms. Computing the pole counterterms themselves, of course, is done with IR and UV distinguished, as in Theorem 82.3, not by subtracting indiscriminately at e.g. zero exterior momenta in an uncut diagram. In particular the convention yields zero for scaleless positive-weight one-point diagrams (also before their pole combination at any fixed order), by (85.5) applied on an appropriate disc; vacuum constants cancel throughout. On using the UV subtractions, specializing and taking the ordinary IR limit commute for these pinned products, by the holomorphic disc bounds and convergence. This additional check concerns the continuum prescription; no exchange of dimensional limits with the lattice extraction or nonperturbative hierarchy is being made.

### 86. Removal of the inversion-quotient regulator

[November, p. 709](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=709)

Equation (86.3) so far used the transformed exponent including unphysical local terms. We show that for the quotient scalar readings one can use the physical inputs themselves before those canonical transformations, to the required accuracy. Two mechanisms will be useful because the integrated quotient propagator leaves global ghost modes. First combine the unmarked canonical transformations as one linear change (over the formal algebra) on A, c separately with inverse-transpose change on their antifields, plus unmarked constants in the exponent; call the two color intertwiners T_{A}, T_{c} here, with leading term identity. We can move these transformations to the start after all physical-input adjustments, then apply only canonical generators carrying positive source degree: indeed conjugating any of our source generators by these same linear transformations retains its form and costs, and the bracket and BV Laplacian commute with the substitution, so this reordering (discarding vacuum constants) follows directly from (84.2). The resulting source generators have no unmarked component and still have only local stencils, even in this order (higher-source contacts again immaterial). At every intervening state of the source-generator flows the unmarked part is now the final unmarked one, in particular with the bulk and singularity-rooted bounds just proved.

### 87. Finite scheme conversion and the physical operator product

[November, p. 715](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=715)

We can now match the continuum prescription to the position scheme of Theorem 71.1. The regulator comparison so far has used only perturbative diagrams. The position conditions fix one change of coupling and compatible changes of field basis. Testing against separated exterior fields then identifies the physical OPE. Only in the last step do we invoke Theorem 71.1 to relate that perturbative comparison to the constructed theory.

At finite top cutoff our implemented physical answers use

```text
(87.1)                         g_{∗} = g κ(g^{2}, a)^{−1/2},     κ(0, a) = 1,
```

where κ is the change of the Wilson action coefficient and all higher coefficients cost powers of Y (a) (use formal variables; g here is the formal \overline{MS} coupling). We specify more precisely the possible invariant-column choices in Theorem 84.1 to compare them to the diagram convention. Compatible bare columns Use on the regulator the “bare columns” of Theorem 58.1, Section 58: B_{h}^{a} at their own physical horizon h, its W_{N,h}^{−1}ι_{h} vectors of top stencil coefficients evaluated by the invariant S_{h}(g_{N}) section at the bare coupling g_{N} = g_{∗} (see Sections 58, 56 and 57; the W matrix on these vectors is only the top free one). For the matching theorem use the graded basis of the continuum graph reference. At each engineering weight and slot number use its fixed real equivariant section of the free on-shell quotient, and the same real basis of the resulting complement to the null polynomials. Complexify this basis for complex inputs. Take ι_{h} on these letters to be that section, compatibly under enlargement of h. We must check that the finite scheme change can be implemented starting from these very stencils. For an input basis vector with free slot number r put

```text
(87.2)                                     B̃_{h}^{a} = g_{∗}^{r}B_{h}^{a},
```

as an input stencil prior to connection rescaling. Then: • B̃_{h}^{a} is a series in ℏ, not √ℏ, with leading term the gauge-invariant section cylinder for that pure radial-polynomial lift, with factor a^{−h}. It starts at operator weight h on smooth fields with the classical nonlinear covariantization indicated by that radial-polynomial lift (in curvature and covariant derivative terms use (3.2)). In Theorem 84.1 take precisely this choice of lifts and covariantizations on all horizons. Use the marked polynomial assigned to this basis vector in the continuum graph reference. To describe the prescription, identify free closed-curl jets off shell with radial-gauge Taylor potentials by their linear curls, take the fixed real section in those variables, and replace each radial variable by the covariant curvature-derivative expression of (3.2). Keep the reference polynomial’s open indices and specified contractions under continuation to D, through the minimal subtractions. Thus the continuum input to Theorem 84.1 is fixed before the pole terms are computed. This open-index lift retains the slot rank r of the physical label. Other lifts are treated below in the coupling normalization of their actual minimum rank. • Each higher-order term at order j again has native ∼_{a} cost at most CY (a)^{C} (and finite fixed stencil at fixed rank), and starts in field rank at least r − 2j. In the pure address-zero convention here these cylinders require no addressed test derivatives. The unit at horizon zero is unchanged.

The reference, the position measurements, and the conversion (f, Z) now depend only on the gauge group and its fixed conventions. The remaining step is to identify which measured correlation and which fused field on the Wilson hierarchy have these expansions.

Theorem 87.1 (Separated Yang–Mills comparison with \overline{MS}). Use the Wilson construction, common strengthened schedule, continuum hierarchy, and measured frames Ȟ_{1/s} of Theorem 71.1, with the representative (65.2). For each strictly increasing sequence of prescribed periods use the common refinement of Proposition 69.1 and the separated representatives of (71.1). Use the physical \overline{MS} prescription of Section 82, its infrared limit from Section 85, and the operator and redundancy conventions of this section. There is one formal coupling conversion f(t) = t + O(t^{2}) and one compatible family of invertible formal field maps Z(t) = I +O(t), given by (87.6), with the following properties. The maps are independent of positions and of the character phase, preserve the unit and the real and signed-axis conventions, and Z preserves each engineering dimension exactly. They apply at every fixed perturbative order, finite input list, and finite output horizon.

Apply Theorem 71.1 on that hierarchy, using the two separated measurements of Proposition 71.3 for the fused output. Correlations use Ȟ_{1/s} on each input. The OPE uses those same inputs and the inverse of Ȟ_{1/s} on the fused field. The graph identity transfers the correlation prediction coefficient by coefficient. For the OPE, exterior uniqueness identifies the reference output itself, so every coefficient of the inverse field transformation acts on the same vector on the two sides. These two substitutions give (87.9) and (87.10). On the selected representatives each substituted coefficient is a finite sum on the fixed input and output cutoffs. The compact shape-derivative estimates (71.1) therefore pass with the same order. Corollary 71.2 gives the stronger power of s for a difference of states because the measured fields and the physical correlations are the same on the two sides of the scheme conversion. The exact coefficient system has not been changed, so its finite-horizon and nested-product remainder bounds remain those of Theorems 68.1, 73.1 and 77.1. To pass to fixed physical labels, use (65.8), retaining the constant trajectory and field data and calculating enough additional orders to pay the stated logarithmic or field-scale powers. The analytic extension in Proposition 67.2 uses its additional regularity estimates. □

The order of the physical limits remains mesh removal at fixed period, the common infinite-volume extraction, and then character selection. The inversion quotient enters the comparison of perturbative coefficients. The result concerns separated physical insertions and the short-distance expansion on the selected Wilson hierarchy. Contact distributions, real-time continuation, and the stress spectral measure require the additional estimates and normalization rules of the following sections.

### 88. Transmission across longer close-scale intervals

[November, p. 725](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=725)

Part IV constructed contact distributions and bounded their exact OPE. Comparing these distributions with perturbation theory requires us to follow the error over longer intervals of scales, even when the marked slots approach one another. We use Theorem 71.1, the exact and formal inputs of Section 70, and the construction of Theorem 77.1. Post-block polynomial costs and the strengthened schedule have the meanings fixed there and in Section 63. The proof uses those finite-step estimates as well as the fixed-shape asymptotic expansions. We write s_{i}, z_{i}, Λ_{i} as in Sections 63–59; in particular, s_{i} denotes the logarithm of the inverse lattice spacing. On the fine tail β_{i} ≍ s_{i} and Λ_{i} ≍ log(1/ĝ_{i}).

The actual-to-formal comparison in Section 64 uses close-step estimates, where the marked supports need not be separated, only over intervals of logarithmic length O(log Λ_{m}). For multiple-contact asymptotics the marked supports can remain close for intervals of length of order Λ_{m} itself.

We need an estimate valid throughout such an interval. Caution is needed here: neither the construction’s support costs on grouping halos at size g^{−c} in lattice units nor the assertion that one close step costs just g^{−o(1)} allows perturbative matching on so long a close span. We give a different estimate. In it the loss in powers of g over that span can be fixed in terms of its length multi-plier and marker horizon, independently of requested coupling order or truncation horizon in the perturbation graphs. Further perturbative orders can therefore still improve accuracy.

Lemma 88.1. Take the input models and complete real errors of that proof at m on the broadened classes. In particular suppose these error inputs in complete root norms are O_{P,η}(g_{m}^{P+1−η}) for any small fixed loss, with any additionally needed support or direction reserves registered (and the analytic models through this formal order have coefficient norms with the costs of Section 64.2). Such estimates can also use polynomial-Λ_{m} input vectors or leading normalization constants there.

We give details of the proof, since iterating just the rough positive-tree costs used before for the close window would not suffice.

Lemma 63.1. Finally, any re-expression of marked analytic terms from other input subsets which induces an attachment to this input involving their markers already belongs to a strict marker join, estimated by the rough bounds. This verifies the use of (convenient upper bound) before continuing the next reclosed step, on exactly the q hypotheses (we recall that these require the marked extension and support-class and vacuum representation estimates of Section 71).

### 89. Perturbative comparison when separation is a power of the coupling

[November, p. 732](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=732)

Lemma 67.1. Thus it gives on the desired coefficient a difference bound

```text
C_{l,P′} [τ^{1−(e+A_{l})α}Δ^{−E_{l}}(1 + log(1/Δ))^{A_{l}} + τ^{(P′−e−K_{H}(b′_{far}))α−N_{l}}] .
```

Choose P′ sufficiently large for these now fixed α, b′_{far}, giving a power at least one on the last term. This dyadic comparison proves existence of all the desired derivative values as continuous functions locally, since on any fixed such interior compact the estimates through decreasing τ are summable and uniform, apply also to the undifferentiated functions, and the mollifications converge anyway as distributions. The same continuity proof can use also larger derivative lists by starting with the corresponding estimates. The summed near contribution for (89.7) costs then at most a fixed power of Δ^{−1} independent of e (take e.g. E_{l} + A_{l} + 1). For the initial averages at τ = cΔ estimate the exact functions by (89.6) alone and use that same matrix inversion and remainder estimate; since (A_{l}+ e)α ≤ 1, this still costs only a fixed power of Δ^{−1} independent of e, for all sufficiently small Δ depending on these proof constants. For Δ bounded away from zero after that e-dependent choice one can take C_{l,e} also on the resulting compact using the already established smoothness. This proves (89.7) on the whole range.

### 90. Coupling comparisons on multiple-contact distributions

[November, p. 740](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=740)

We now compare the position-space contact distributions with perturbation theory to all orders, allowing any finite pattern of collisions. The Wilson estimates and Theorem 71.1 give the starting bounds. The logarithmic estimates of Theorem 77.1 control the collision strata, while Sections 88 and 89 control longer RG intervals and separations that shrink with the coupling. We use each result under its stated hypotheses.

The result proves asymptotic PT matching with a common position convention even on these multiple-diagonal normal distributions. We stress again the meanings: it can include, for example, the canonical rotational conventions and the LPT minimal-log field and coupling comparison by

Proposition 79.1 on the inputs, PT kernels and their own normalizations, with this indicated finite point/contact scheme on their collision readings. It doesn’t assert coincident renormalized limits of lattice link products by the same top stencils without the further subtractions, equivalence or explicit conversion to dimreg minimal subtraction, or Ward seagull identities. Those are different additional questions from the asymptotic singularity and operator-product predictions proved here.

### 91. Analytic short-distance comparisons on the relativistic side

[November, p. 745](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=745)

We extend the Euclidean short-distance comparisons of Theorem 71.1 to ordered Wightman functions in the domains specified below. Continuation requires a bound uniform at short distances. The general bound for a tempered distribution could lose inverse powers of physical r, exceeding the precision of the perturbative remainder. A sharper short-slab estimate gives polynomial costs in the logarithm of the scale and permits the continuation. We use Theorem 71.1, Proposition 67.2, the continuum results of Part III, and the represented-density comparison of Sections 62–64, with their stated hypotheses. We may admit further finite requirements and delays as in those proofs.

### 92. Leading boundary spectral predictions and an interaction test

[November, p. 749](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=749)

The two-point function of the stress trace has a logarithmic suppression at short distances. In a two-loop study of hot SU(N) Yang–Mills theory, Laine, Vepsäläinen and Vuorinen calculated the coefficient of the identity in the trace correlator and its high-frequency spectral behavior at zero spatial momentum [56]. In the free Maxwell theory a nonlinear Wick polynomial can have nonzero truncated correlations, but its two-point function cannot reproduce this particular asymptotic. The resulting test applies even to identifications that do not preserve the filtration, the O(4) action, or derivative jets. In Proposition 92.1, positivity lets us pass from the Euclidean asymptotic to a weak limit of the exact four-momentum measure. This gives the leading behavior on the real Minkowski boundary and for the integrated high-energy spectrum.

Results of this section are for the systems and hypotheses of Theorem 71.1 and use also the pointwise versions there, the stress and rotation scopes of Section 65 and the reconstruction and exact-comparison estimates. They therefore apply to the constructions in that theorem in every vacuum phase, and also to unselected states with the same Wightman continuation data, omitting there the claims that require phase selection.

Proposition 92.1. On these systems: (1) In the measuring frames, the two-point Wightman functions on positions in units of μ^{−1} converge to the free curvature Wick predictions, as tempered distributions (including mixed and tensor components).

(3) Already this one field therefore excludes a vacuum, spacetime and correlation-preserving identification of the local fields of this YM system with any local polynomial fields of the free Maxwell Wick theories (or any of their singlet observable theories), even sending arbitrarily to higher or lower filtration, or allowing arbitrary complex linear combinations of those fields. The exclusion holds more generally against relativistic free fields with masses and finite-order differential polarized two-point kernels of scalar mass-shell form, as detailed below. No abstract net-isomorphism statement without any preservation of fields is claimed; nor is a generalized free field with arbitrary continuous mass law meant here by a free Maxwell-Wick theory. The separated operator systems here also have the independent stress-flux and triangle interaction tests above.

### 93. Excluding realization even by nonpolynomial local fields of the free system

[November, p. 754](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=754)

For a massive free scalar field in four dimensions, Epstein characterized the tempered fields in its Borchers class as finite Wick polynomials in the field and its derivatives [57]. The trace asymptotic also excludes a realization by nonpolynomial local fields in the free Maxwell system. We require only translation covariance and the relative-locality identity on vacuum matrix elements stated below, not a common word domain or joint temperance with all the charged free fields. This strengthens

Hermitian Minkowski adjoint. In particular f ↦ T(f)Ω is a tempered distribution in Hilbert norm, f a Schwartz test on ℝ^{4}. For the theorem take the free massless Maxwell theory in four dimensions with any positive finite number of colors or copies, allowing also a compact internal symmetry acting isometrically on the copies, and let ℋ_{fr} be its full vacuum Fock space before any restriction to invariant states. The free copies and symmetry here may in particular be the usual linearized (free) comparison for the gauge-invariant Yang–Mills observable fields. Use Weyl operators W(h) of the free electric components in this Fock realization on spacetime tests, with the real Hermitian convention in real signature; their needed normalization will be recalled in the proof.

Proposition 93.1. There is no isometric identification U of our constructed vacuum theory with, or into, this free Fock theory (or its invariant observable system in its vacuum subspace), intertwining translations, carrying vacuum to vacuum, with even just the following relative locality property. At every f ∈ C_{c}^{∞} and real Hermitian electric test list h supported spacelike to supp f, require

```text
(93.1)                      ⟨Ω_{fr}, W(h)UT(f)Ω⟩ = ⟨UT(f̄)Ω, W(h)Ω_{fr}⟩,
```

inner products linear in the second slot. If identifying with the invariant subspace and its observable system, it suffices to require it for the gauge-averaged W(h), since then both sides have the same values for W(h) already. Also it suffices to require these conditions for f, h in open regions with spacelike separated closures, with the f region arbitrarily small (and the h region may be a union), throughout spacetime. In particular the exclusion covers candidate observable-net identifications preserving translations and the vacuum if they would identify the local Wightman fields (it suffices to require this for the trace) with affiliated local fields on the free Maxwell invariant vacuum Hilbert space: meaning at least that for f supported in a local region, the smeared field and its adjoint on the vacuum domain extend to closed operators affiliated with the free local invariant net there with the corresponding adjoint action on Ω_{fr}. Indeed the averaged Weyl operators with support in a spacelike complement would be in the commutant of that algebra, yielding (93.1), and the condition on the full Fock space works likewise.

### 94. Completion of the construction

[November, p. 758](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=758)

Proof of Theorem 4.2. We choose one Wilson family on which the finite requirements of all five parts hold simultaneously, and then assemble their conclusions.

The Wilson hierarchy and reconstruction. The exact density and source estimates of Parts I and II apply on this schedule. They retain the original periodic Wilson measure, its scalar normalization, and every regular and forced contribution to each marked density. The reference readout fixes the microscopic field coefficients before any limit or translation. Theorem 19.1 and Proposition 34.1 give the full fixed-period limits of the specified normalized vacuum data and correlation functions, and the unique admissible coupling calibration with its local analytic dependence. Theorem 29.2 and Corollary 29.4 give the stated uniform convergence on separated compact sets, including each admitted finite family of lattice derivatives. Auxiliary finite-dimensional comparison data are retained in the common ordered extraction, followed by one infinite-volume subsequence.

The dimensional construction of Theorem 82.3, the implemented counterterms of Theorem 84.1, and the continuum and quotient infrared estimates identify the same diagram arrays with the specified \overline{MS} prescription. The position solve fixes the finite maps in (87.6); uniqueness on separated exterior tests gives (87.8). Theorem 87.1 therefore transfers the separated correlation and OPE comparison, and the formal scale laws, to that prescription on this same Wilson hierarchy. Its finite requirements are included in the exhaustion above; the comparison does not change the physical cutoff measure or its order of limits.

Proposition 93.1 excludes the stated realizations in the free Maxwell observable system under its vacuum, translation, and locality requirements. The analytic real-time comparisons follow from

## VI. Massive six-flavor QCD

### 95. Overview of Part VI

[November, p. 760](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=760)

QCD couples quarks in the fundamental representation of SU(3) to an octet of gluons [18]. Part VI extends the Euclidean construction to this theory using Wilson’s plaquette gauge action [5] and six Wilson Dirac fields. At each scale, integrating the quark fluctuations modifies the Dirac operator and produces a determinant that contributes to the gauge interaction. The bare masses must also be adjusted as the lattice is refined. We therefore need to control the gauge and fermion variables together through the renormalization group (RG) flow.

Choosing six unequal masses. To construct the masses, we must preserve their separation through the RG flow and keep the partition function large enough to normalize the correlations. We begin at equal masses, where the determinant weight is nonnegative. The proof also controls the logarithm of the partition function per unit volume, giving the quantitative lower bound needed for normalization. We tune the common bare mass together with the bare gauge coupling so that the flow reaches a prescribed weak coupling and a positive mass coefficient at the reference scale. Under one RG step, the dimensionless mass grows by the spacing ratio, up to a controlled correction. The one-step bounds and continuity then give suitable bare parameters for every sufficiently fine lattice and sufficiently large even periodic box admitted by the construction.

At each cutoff, we choose lattice representatives by imposing the prescribed normalization and mixing conditions at the reference scale assigned to each finite field system. We use those same representatives in every product at that cutoff. Combining the local RG estimates with reflection positivity gives bounds uniform in the ultraviolet cutoff and volume. We can therefore choose one sequence of finer lattices and larger boxes along which every fixed finite collection of separated correlations converges. This gives a common continuum field system. In particular, a baryon built from three distinct flavors remains a nonzero fermionic field, with the required signs when odd insertions are exchanged.

To determine how the conserved tensor acts, integrate its momentum and angular momentum through a shell around one field. Its short-distance angular action could at first rotate the gauge and six quark sectors with different weights. Reflection positivity and conservation imply that the outer angular flux vanishes on a coordinate-axis line. The resulting inner product makes the rotations transverse to that axis skew-adjoint. Comparing their action on dimension-five fields containing both a curvature and a quark bilinear with the divergence equations forces every flavor to have the same rotation weight as the gauge field. One overall normalization now gives the ordinary translation and spin rotation generators. The vanishing outer flux then yields the rotation

### 96. Massive QCD with six unequal quark masses

[November, p. 764](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=764)

We use the isotropic four-dimensional Wilson regulator with six Dirac fields in the fundamental representation of SU(3). At finite cutoff the gauge field and all six fermion species occur in one normalized expectation. The spatial and temporal periods of the Euclidean four-torus grow in physical units as the lattice spacing tends to zero. The limiting Euclidean space is ℝ^{4}. The mass renormalization scale, whose length is a_{0} = 1, stays fixed throughout.

Theorem 96.1 (Massive QCD in the calibrated axial scheme). For every calibration tolerance ε_{cal} > 0 and all sufficiently large reference inverse couplings β̄, there is a sequence of six-flavor

Lemma 98.3 sums the fermion determinant contributions along the trajectory. Combining its endpoint bounds with the pure-gauge estimate and the scale schedule gives the uniform limit in (V-flow). A running estimate with a fixed tolerance on a different family would not imply this limit.

Lemma 107.1 gives the dimensions of the corresponding physical spaces W_{D} after null insertions are removed. The source system includes the baryons formed by contracting three different flavors with the color epsilon tensor. The exact vector flavor group U(1)^{6} acts on the hierarchy and on the family of vacuum evaluations; a given vacuum need not be invariant under the whole group.

### 96. Massive QCD with six unequal quark masses

[October, p. 751](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=751)

Theorem 96.1 (Massive QCD in the calibrated axial scheme). For sufficiently weak nonzero reference coupling there is a sequence of six-flavor Wilson theories and a choice of vacuum with the following properties. Their normalized local gauge-invariant correlations have a common continuum, infinite-volume limit. In a selected vacuum component the limiting hierarchy contains mesons and odd baryon fields. It reconstructs a graded local relativistic theory on ℝ^{1,3} with positive energy and a unique invariant vacuum. In the reference-scale field normalization of Sections 104 and 108, six off-diagonal axial measurements give six strictly positive, pairwise unequal quark masses. The separated stress measurements of Section 109 distinguish this theory from independent gauge and quark sectors. The bare masses on the selected sequence are themselves nondegenerate.

### 97. Lattice conventions and the finite theory

[November, p. 766](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=766)

The gauge constructions and estimates of Parts I–III enter with their stated hypotheses. We establish the additional estimates needed for the fermion variables and their joint integration with the gauge field before applying the continuum and reconstruction arguments. This section fixes the lattice geometry, the finite Wilson–fermion functional, and the exact RG transfer used throughout

The finite theory uses one gauge field and n_{F} = 6 Wilson Dirac fields. We first specify the spin, boundary, and integration conventions, since they determine the signs in reflection positivity and in the RG transfer.

Lemma 97.1 (Finite normalization and reflection positivity). Suppose c is even, all six masses equal one real value u, and β is real. Then Z > 0, and the gauge marginal is nonnegative. The functional is gauge and U(6) flavor invariant and has the translation and hypercubic spin symmetries with antiperiodic continuation.

A coefficient of the quadratic fermion action gives a Wilsonian mass. To obtain an axial mass also requires a normalized current, pseudoscalar, and nonzero correlation against which to read the divergence. Section 108 specifies the fields, their normalization, and the measurement for each distinct flavor pair.

### 98. Fermion kernels and the running coupling

[November, p. 772](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=772)

The fermion RG calculation uses a comparison Dirac operator adapted to the same sequence of blockings as the gauge field. We evaluate the comparison operator at zero mass and retain the masses in the actual density as separate running parameters. We add the first two curvature corrections to the operator and a quadratic correction to the gauge action, and show that these terms can be carried through the changing scale schedule. A determinant calculation then controls their accumulated contribution to the gauge coupling. All color factors use the normalization of Section 7.1.

We construct the comparison operator by following the massless Wilson covariance through the flat fermion averages. The covariance has a low-momentum pole. Removing that pole algebraically gives a Dirac symbol whose analyticity and positivity can be controlled uniformly over all earlier blocking steps. We then express its coefficients as exponentially local rows and extend those rows to arbitrary gauge fields.

We retain two corrections B_{1}, B_{2} to the one-flavor Dirac operator. A term of the kernel B_{i}(x, y) contains i curvature factors 𝗄(U_{p}), transported to a common site and contracted with a spin-color matrix. Parallel transport from y to x through that site completes the fermion kernel. The coefficient intertwines constant gauge rotations on the curvature and fermion indices. We sum over all translations and include the antiperiodic sign on the fermion path. The curvature factors themselves have periodic boundary conditions. Neither the gauge coupling nor the mass enters the definition of B_{i}.

Quark screening reduces the coefficient of the ultraviolet logarithm in the inverse squared coupling [6, 7]. Kawai, Nakayama and Seo calculated the relation between the lattice and continuum couplings at one loop with Wilson quarks [63]. We define α_{F} by an exact stationary determinant comparison at each step. Over a long trajectory an arbitrary L-dependent error per coefficient could accumulate. We instead express the entire sum as the difference of the determinant responses at the two endpoints.

### 99. Density transfer with fermion insertions

[November, p. 784](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=784)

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

[November, p. 798](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=798)

Continuation of the proof of Lemma 99.1. We now estimate the terms in the regular logarithm that contain no incoming E or K factor. Even on a fixed regular output indicator, some contributing sectors contain exceptional factors. Each such sector still uses the estimate attached to its exceptional factor. The first two cumulants in Section 14 supply the gauge calculation. We identify the additional fermion terms in that calculation and bound the remainder.

Gaussian-pair diagram contains the edges joining the two factors. This statement is used at fixed choices, before taking their variance. The projections, gap, window lengths, and comparison grid inverse for the cut Gram matrix are exactly the gauge data furnished by the parent argument.

The ideal order-s coefficient has the exact pathwise cancellation proved above. At order s^{2}, the variance of the tested extensive order-s coefficient over the physical tree choices is therefore exponentially small per unit volume. We first sum the root contributions at fixed tree choices. We then take the variance under the stated product law of the independent block choices. Apply the single-choice variance argument (14.16) to each bounded test-array coefficient. Cross moments are bounded by Cauchy–Schwarz, using also the choice independence of the ideal pure-gauge order-s coefficient. After averaging, every coefficient of positive 𝐛 degree has the stated target value with exponential accuracy. Ordinary polarization extracts these coefficients. For the fermion arrays we polarize before assigning physical values. This comparison requires no stronger support norm or separate radius choice.

### 101. Local Taylor coordinates under the renormalization group

[November, p. 802](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=802)

We now determine how one RG step acts on the local terms that enter both the effective action and the construction of fields. The relevant coordinates are their Taylor coefficients, organized by engineering weight. The estimate below controls the part left after removing coefficients through a fixed weight and identifies the leading transformation of the coefficients themselves.

Every other term fits the error. This proves the required bounds for those higher derivative orders.

Gauge these profiles together to radial gauge. The induced fermion transformation preserves the required finite Taylor data and total order, and the local gauge equivalence respects the same antiperiodic lifts. The coefficient vanishes for every such substitution. Polarizing in the separate gauge amplitudes and extracting the exterior fermion coefficient therefore gives the multilinear cancellation, also in the full output fermion-sum norm. For canonical inputs, the same argument cancels all strictly lower weights. Together with the delayed errors and support comparisons, this proves (101.2) and its canonical version.

### 102. Choosing the common-mass reference trajectory

[November, p. 808](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=808)

We first construct a reference RG trajectory with one common effective mass coefficient for all six flavors. We select the gauge trajectory and fermion data together using the coupled estimates. Their blocking data and reference parameters will remain fixed when a one-parameter analytic perturbation separates the six effective coefficients.

The preceding projection estimates give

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

[November, p. 813](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=813)

We perturb the six bare masses in one direction that breaks every nontrivial permutation symmetry among the flavors. We control the perturbation on a complex disk and propagate it through the RG steps of the common-mass reference trajectory of Section 102, retaining all indicators and weighted support bounds. At each comparison the step geometry and the reference representation are fixed. The positivity argument for distinct masses will not use permutation symmetry of the perturbed theory, and the contributing vacuum sectors may vary with the masses.

For the selected real λ, all six bare masses are real. The bare torus and coupling satisfy the reflection hypotheses of Lemma 97.1. With its declared seam lift, that lemma gives unnormalized graded reflection positivity for every parity-homogeneous gauge-invariant insertion, including odd insertions, supported strictly in one half with all links internal to that half. Continuous or bounded Borel link coefficients are allowed, and linearity with parity superselection handles sums of parities.

At each finite (N, R) the pressure argument selects a single λ_{N,R} for every stopping scale of that theory. Along a sequence of such theories, compactness permits λ_{N_{j},R_{j}} to converge in [1/2, 1]. All the finite-regulator transfer and pressure identities remain true at the selected values. Replacing those values inside the integrands by their limit would require uniform continuity estimates in λ; compactness alone does not justify that replacement.

This argument does not require an ultraviolet rate uniform in the volume. It does require common meanings for the observables and volume-uniform bounds for each fixed local test. Distributional continuity, contact products, and the hypotheses for reflection-positive reconstruction require their own bounds beyond this countable numerical extraction.

### 104. Local fields and transmission of observable products

[November, p. 823](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=823)

We now extend the selected real theory of Section 103 to local observable insertions. Along the chosen sequence of lattice spacings and RG parameters we propagate both the finite Taylor coefficients of each insertion and its remaining local terms. Point transport and translation averaging each give their own normalization at a reference scale. The same estimates also control products of insertions. Throughout, retain the symmetry system of the real choices in Section 103.

Impose all further choices of L and subsequent delays on this one sequence. Some estimates below also use parameters chosen after L; their additional bounds require only further delays and impose no new requirement on estimates chosen before L. Let m_{D} be the first level admitting the dimension-D system. We require m_{D} = 0 for D ≤ 4 (Taylor order 2D ≤ 8), which covers the mass and stress fields. The initial stage may accommodate further finite tests. Each fixed higher weight has a finite reference level because D_{J}^{use} → ∞.

Lemma 102.1 when necessary. The matrix B_{m} preserves curvature and spin counts and maps each weight only to the same or a higher weight. On an equal-weight sector its diagonal is (t′/t)^{l}(h′/h)^{e}, including the unit sector. These leading estimates respect the real structure and symmetries on the transported placements, with the averaging law and its offset transformed as well. Both B_{m} and B_{m}^{−1} have norm bounded by C_{J}. The singleton map is linear on representations with the same padded choices, and its coordinates are those of the actual transferred singleton density. When no precise power of L is being tested, all entries may instead use arbitrary finite-transition bounds.

We now apply the numerical cone and discrepancy iterations of Section 22.1 to the coordinate and signed-remainder estimates just proved for graded singletons. These iterations control the remainder relative to the nonunit coordinates and compare an insertion with a normalized lattice field having the same terminal coordinates. We use only the iterations of the inequalities in Lemmas 22.2 and 22.3. The graded singleton estimates proved here supply their input.

### 105. Separated correlations and exact field relations

[November, p. 835](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=835)

The lattice estimates still carry a factor exponential in the volume, even for a single local insertion. Reflection positivity lets us distribute this factor over many copies of the insertion and obtain uniform bounds at separated points. We use those bounds to take one common spacetime limit. Exact integration-by-parts identities in the same regulated integral will then give an upper bound on the number of independent continuum fields.

Lemma 104.1 or Lemma 104.2 bounds the weighted sitewise sums of regular and exceptional terms by C_{L}, after the stated support and marker conversions with their multiplicity limits. Global singleton terms cost at most C_{L} per site at those radii. The pressure estimate therefore applies term by term to the absolute sum before the radii are removed. Its exponent uses the full volume v_{m} = c_{m}^{4}, where c_{m} counts the sites along one axis of the torus, even when there are few insertion markers.

The reflected bound is now local enough to take a limit in both spacing and period. The first step is to fit the entire word into reflection cells without allowing any stencil to touch a seam.

### 106. Comparison with free Wick correlations at short distances

[November, p. 841](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=841)

The upper rank bound leaves open whether the proposed physical fields are independent. We compare their finite products with the massless Maxwell and Dirac Wick correlations at selected weak-coupling scales. The local data come from the actual unequal-mass trajectories, with their exceptional-site indicators and the K_{5} conjugation of (97.5) retained in the comparison kernels. We first estimate finite arrays of polynomial insertions in the value norm, then compare these polynomials with fields normalized by point transport and by averaged transport.

The free comparison must use the kernels associated with the actual blocking steps of the selected trajectories. Their conditional covariances describe the degrees of freedom removed at a step, and their other terms transmit the remaining fluctuations from the coarse lattice. At each level, let C_{m}^{sp} = D_{∗}^{(m)}(1)^{−1} be the spin covariance on the antiperiodic grid, acting on all copies and contracting ψ, ψ̄ in that order. For curvature letters, let C_{m}^{gl} be the covariance in (24.1). Here Y denotes the positive plaquette and Lie components fixed above, with the linear centered-curvature test d_{1} on link logarithms, counting normalization, and the metric before coupling rescaling.

The intermediate polynomials can now be used to choose comparison bases for the already constructed lattice fields. Point and averaged transport have different matching rules. We therefore match the same polynomial separately in the two conventions.

The comparison so far used specified placements in reflection cells. To test continuum distributions of the point-normalized Ξ fields we interpolate the positions of the actual bare insertions. Other slots may remain fixed at their prescribed averages. The slab calculation keeps both spin parities throughout this interpolation. In one chosen time axis, require the gaps in the word to be at least c_{2}r_{k}p^{−τ}, with fixed c_{2} > 0 and τ ≥ 0. Retain the oriented stencil lifts and antiperiodic seam, and take the period large enough for all fits. Choose a type-B bound with η_{1} ≥ τ, its pitch and margin small enough to place disjoint strict slabs around the insertions, leaving gaps of that same order and containing every stencil or checked average with adequate margins. All these fits may be made on the fine regulating grid. A point bound can be translated to an arbitrary fitting fine placement; an average keeps its stipulated alignment by centering its slab at the specified position. We establish the required trace estimate on these configurations.

### 107. Physical field spaces and their derivatives

[November, p. 856](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=856)

The preceding arguments have given exact null directions and a short-distance comparison with free fields. Together they determine the rank of the physical field space. We must also identify its position derivatives before using it for the mass measurement and the covariance identities. Throughout, use the full spaces 𝒫_{D} of off-shell coefficient columns at the reference scale, or their indicated transported versions, with the complete graded field systems. Point normalization and averaged normalization refer to the two conventions that fix these reference coefficients by point transport and averaged transport, respectively. All assertions about field classes and their spaces are understood in correlation tests with arbitrary spectators from the indicated hierarchy on its separated domain. When a new normalization convention is introduced, we prove that its fields belong to this same physical hierarchy. Retain the specified flavor and conjugation laws and all corresponding permutations, carrying the averaging powers and residue offsets as required.

A field tested through one engineering weight must represent the same observable when more jets are admitted. The identity of the field slots gives inclusions from W_{D} to W_{D′} whenever D′ > D. A position derivative can be identified by the same procedure after raising the weight by one, and therefore takes values in W_{D+1}.

### 108. PCAC determination of the selected unequal masses

[November, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=863)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. Bochicchio and collaborators analyzed the axial Ward identity and the subtractions required by the Wilson term [69]. We first derive the identity with our choice of fields. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. An equal-weight fit to one axial coefficient for each of the fifteen unordered flavor pairs determines the six renormalized quark masses of Theorem 96.1 at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

An exact variation acts on the entire density with the other insertions already present. Its integral vanishes. For the mass test we need to know how close the observation coordinates of its matched field lie to the physical null subspace. The weak comparison gives the following estimate on any admitted plateau of the specified kind. Let k be its weak observation level, with parameters g_{k}, p_{k}, ℓ, and choose q = k + ⌈A log(1/g_{k})/ log L⌉ with any sufficiently large fixed multiplier for that use. One may use ĝ_{k} or a comparable coupling instead, including in the preceding definition of q. Choose the delay and plateau length so that the weak comparison and all marker estimates apply throughout this interval. Whenever the interval is used in a limiting construction, choose q independently of N, R; comparison with g_{k} may then shift its length by a bounded number of steps. Work in the limiting hierarchy for these comparisons.

To distinguish mass sums from mass differences we need separate variations of the column and barred fermions. For flavors a ≠ b define the following two even equation derivations at level q. Set A = J_{5} ⊗ e_{ab}, using A for this internal matrix only inside these operators. At site x, ℒ_{x}^{c} varies ψ ↦ Aψ and leaves barred fields fixed, while ℒ_{x}^{b} varies ψ̄ ↦ ψ̄A and leaves column fields fixed. Color is unchanged, and the variation of each held field is zero. Each operation is gauge invariant and its result integrates to zero because the corresponding spin trace vanishes, by a change of variables or finite-dimensional Berezin integration by parts. This remains true on densities with other markers and for products of the operations in the preceding estimate. Use dimension four for these markers and the common averaging powers r = (2, 2, 2, 2).

Use the same exceptional merger estimates for the resulting words, retaining the gauge arguments, indicators, and compatibility tests. This proves the simultaneous bounds with fixed polynomial allowances in their singleton bounds and radii. On each marker, keep the equation sign when the components are merged, so its singleton projection is exactly that of the signed difference with the matched field. Both hypotheses of the equation estimate therefore hold. Their constants are independent of the interval multiplier, for example under .5ĝ_{0} ≤ ĝ_{q} ≤ 2ĝ_{0} and the stipulated delays. Taking A sufficiently large gives any fixed power of g in the terminal-coordinate distance to the null subspace. The construction uses fixed-level limits and requires no continuous choice of finite-cutoff Gram-test matrices along this interval.

We now have exact identities for the current divergences in the physical quotient, with their coefficients determined to the required mass accuracy. For the axial and pseudoscalar channels we use the reference fields

```text
𝖠_{μ}^{ab} := 𝒫̃_{3,0}^{[r−e_{μ}]}(h_{0}^{2}(ψ̄_{a}γ_{μ}J_{5}ψ_{b})),     𝖯^{ab} := 𝒫̃_{4,0}^{[r]}(h_{0}^{2}P_{ab}).
```

The factors h_{0}^{2} convert the unweighted jets to the observation-coordinate convention. Let 𝖵_{μ}^{ab}, 𝖯_{V}^{ab} denote the corresponding fields with J_{5} removed. Each current family is nonzero in W_{3}: independent axis flips give the stated count, and the free-quotient rank is exact for every averaging-power assignment. In its off-diagonal channel, the scalar or pseudoscalar in W_{4} is nonzero because the two independent null columns have nonzero weight-four pivots and the channel has the stated rank. It also belongs to the inclusion image of W_{3}, by that channel rank and injectivity of inclusion. All fields retain their multiplicities under discrete-coordinate, spin, and flavor symmetries; their proper rotation laws are verified below.

Measuring the fitted masses with ordinary fields. Lüscher, Sint, Sommer and Weisz used chiral Ward conditions for on-shell improvement of the Wilson action and axial current [71]. For each unordered pair choose a separated measurement of (108.19), or its smeared form, with calibrated denominator D_{ab} ≠ 0. Suppose that ordinary Wilson measurements at these same separations and in these units have normalized denominators and contact-subtracted numerators converging to D_{ab} and b_{ab}D_{ab} on one joint cutoff and volume sequence. The comparison uses the same reference units before any finite pair normalization. Lemma 108.2 then gives B_{n,ab} → b_{ab} for all fifteen pairs. Since b_{ab} is real, applying (108.13) to the fifteen real parts Re B_{n,ab} gives six masses converging to those of Proposition 108.1, with the positive margins (108.16) in the limit.

Proposition 108.3 (An ordinary local Ward identity). Fix one ordinary joint ultraviolet and infinite-volume sequence with nonzero partition functions and preassigned current, density, and subtraction conventions as above. Suppose the normalized inserted correlations of these fields converge on every compact set of separated supports, with the distributional bounds needed to pass the discrete current divergence to ∂_{μ}A_{μ}^{ab}. Suppose also that, for every a ≠ b,

```text
(108.21)                       τ_{n}^{ab} ⟶ ℓ_{ab},     ⟨ℛ_{n}^{ab}(α_{n})X_{n}⟩_{n} ⟶ 0
```

for some real ℓ_{ab}, with the remainder convergence uniform on bounded test sets for every convergent separated spectator word. Then the limiting ordinary fields obey ∂_{μ}A_{μ}^{ab} = ℓ_{ab}P^{ab} in separated correlations. If these coefficients agree with the b_{ab} of (108.11), then with the finite density factors of (108.17) the ordinary fields obey

```text
∂_{μ}A_{μ}^{ab} = (m_{a}^{ren} + m_{b}^{ren})P′^{ab},     P′^{ab} = b_{ab}/(m_{a}^{ren} + m_{b}^{ren}) P^{ab},
```

where the six masses are given by (108.13).

### 108. PCAC determination of the selected unequal masses

[October, p. 848](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=848)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. We derive it first. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. Six fixed measurements determine six renormalized quark masses at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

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

[November, p. 878](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=878)

In the free theory the gauge field and each flavor carry a separately conserved stress. In QCD the divergence of the quark stress is related to the color force, as expressed by Tanaka in hadronic matrix elements [72]. Caracciolo and collaborators used Ward identities to normalize the lattice stress tensor [32]. Dalla Brida, Giusti and Pepe formulated normalization conditions for its gluon and quark contributions in lattice QCD [73]. To determine which stresses are conserved in our coupled theory, we compute the rank of divergence on physical tensors. Its kernel singles out one conserved line modulo the identity. Section 110 determines the relative gluon and quark weights of that line at short distances. Here divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same continuum hierarchy.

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

Choose a nonzero tensor on the conserved line modulo the identity. The reflected adjoints preserve the line and give its usual real tensor form: after the tensor signs are included, the antilinear involution on the line has a nonzero fixed vector. The signed-axis symmetries relate the four reflection conventions. Subtract the mean of the diagonal component times δ_{μν}𝟏. The resulting real, centered T_{μν} is still conserved. Its absolute normalization will be fixed by its action on a local field.

### 109. Momentum balance with reduced flavor symmetry

[October, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=863)

In the free theory the gauge field and each flavor carry a separately conserved stress. To see whether that separation persists in the coupled theory, we compute the rank of divergence on physical tensors and identify the resulting conserved stress direction. Divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same vacuum.

The rank fixes a single conserved line modulo the identity. We still need its relative gauge and flavor normalization in order to identify its action on local fields. In the Ξ comparison frames this line tends to the line spanned by

```text
(109.4)                                    t^{g} + 1/4 ∑_{i} t^{i}
```

in the free physical quotient. Choose a unit vector on the conserved physical line in the Ξ^{H} comparison frame, modulo the unit tensor. The derivative and inclusion matrices of Section 107 approximate the free matrices. The rank of the latter is fixed, so the chosen vector lies within O(p^{−d′}) of their free conserved directions in this frame for the chosen sufficiently large d′. Write x_{g}, x_{i} for its bounded coefficients along the corresponding free stresses.

### 110. Charge maps at a puncture

[November, p. 895](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=895)

Choose the real, mean-centered conserved tensor T_{μν} of Section 109. Its overall normalization and its relative gauge and quark weights at short distances are still undetermined. We measure its action by integrating it around a single insertion. To obtain the continuum derivative and rotation maps on all fields, we must show that these fluxes themselves represent physical fields and fix their common scalar normalization. In correlation tests the two fluxes are

```text
(P_{ν}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)F(x) d^{4}y,
(110.1)               (S_{Ω}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)[Ω(y − x)]^{ν}F(x) d^{4}y.
```

Here the puncture may occupy any position in a separated configuration, Ω is skew, and χ_{x} is smooth and compactly supported, equals one near x, and vanishes near every other spectator insertion. Conservation and symmetry on the punctured domain make the tests independent of every cutoff satisfying these conditions.

As in Section 104, require exact coverage of all exceptional sites in each new support for these assembly operations, while retaining every earlier indicator and bound. A component with any recorded exceptional site has the form of an exceptional K entry. If none are recorded, use the indicator that the entire component is regular; the original coverage and separation conditions require this indicator. Disjoint selections of these components with the same coverage reproduce the full extracted polynomial. In particular, λ^{2} = 0 enforces incompatibility between components that use the two distinct presentations of the same tile, whether the c alternative is present or absent. The map preserves parity, and the even stress marker introduces no additional permutation sign when the pair coefficient is extracted.

### 111. No outer torque and exact rotations

[November, p. 904](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=904)

To pass from the stress action at one puncture to a rotation of a whole correlation, we must account for the angular flux through a surface enclosing all insertions. We show first that this flux vanishes for collinear clusters in the infinite-space hierarchy. Comparing smeared low frequencies and using conservation identifies the two contact derivatives whose difference is the torque. This argument uses the real, centered conserved tensor with any overall normalization and applies to all the constructed fields in infinite space. The angular moment is the one in Theorem 39.1 of low-frequency bounds used for this coupled hierarchy. The reflection-character calculation concerns clusters of even total parity, although individual slots may be fermionic. A collinear cluster is a product at distinct positions on one coordinate-axis line through zero, with unit terms allowed, or a finite linear combination of such products on that line.

Theorem 111.2 (Rotation in the same hierarchy). With the normalization in (110.6), P = D on all physical fields. The maps S_{Ω} represent the rotation Lie algebra and integrate to the proper Spin rotation representation, agreeing with the given lifted signed-coordinate actions and with the indicated Pin extension for improper actions. The smooth separated kernels are fully Euclidean covariant with this spin convention. The stress T is an ordinary tensor under this covariance. The current and scalar families used in (108.11) obey their indicated vector and scalar covariance laws.

### 112. Selecting a vacuum without losing local fields

[November, p. 913](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=913)

Extend linearly to finite combinations. The operator is independent of sufficiently large d, and the adjoint and placement identities give

```text
X_{A}^{∗}X_{B} = M_{(ΘA)B}.
```

Character evaluation preserves the positivity of this operator Gram matrix. Each character therefore gives a reflection-positive hierarchy on the stipulated strict separated positive-time tests, even if the original discrete reflection moves that character.

Proposition 112.4 (Sufficient criterion for prescribed mass and interaction tests in one vacuum). For each unordered pair e = {a, b} of distinct flavors, let B_{e} be a prescribed axial denominator measurement, and let C be a prescribed interaction measurement. Each is an even, smeared cluster of the same infinite-volume local fields, with bounded support and separated insertions. Their numerator identities, when used, are identities with arbitrary separated spectators. Write b_{e}(α) = S^{α}(B_{e}) and c(α) = S^{α}(C). A sufficient criterion for all sixteen measurements to survive in one vacuum is

```text
(112.5)                          ∫_{𝒳} |c(α)|^{2}∏_{e} |b_{e}(α)|^{2}dμ_{0}(α) > 0.
```

When sign or accuracy bounds are needed, it suffices that the set on which they hold simultaneously, with strictly positive margins, has positive μ_{0} measure.

### 113. Relativistic reconstruction with fermionic fields

[November, p. 918](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=918)

The Osterwalder–Schrader reconstruction framework includes fields of arbitrary spin [2, 3]. Our input is one hierarchy of joint, local Schwinger functions on ℝ^{4}, including even mesons and gauge fields and odd baryons. It has the separated bounds of Section 105, graded reflection positivity, the proper Euclidean rotation laws of Theorem 111.2, and the slab bounds of Lemma 112.1. These properties concern products in the same state. Continuum Ward measurements on a fixed torus, even at every sufficiently large period, supply only part of this input.

### 114. Assembly of the massive QCD theory

[November, p. 921](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=921)

We now make the common choices in Theorem 96.1. For each cutoff there is one set of bare couplings and one normalized six-flavor Wilson expectation. We use that expectation for all products of the calibrated fields, including the axial currents, pseudoscalars and stresses. The pressure bounds and insertion estimates give one common limit of these correlations. In that limit the fifteen axial ratios determine the masses, and the rank of stress divergence detects the exchange of momentum.

(4) Select the vacuum and reconstruct the relativistic theory. Sections 109–112 give the rank of stress divergence, proper Euclidean covariance and the time-slab bounds on the same hierarchy. Lemma 112.2 supplies its vacuum evaluations. Choose a component with one-dimensional vacuum space. In it, use (112.4) to choose a positive reflected denominator for each of the fifteen axial measurements and to detect the nonzero partial-stress divergences. The coefficients of the field identities are common to every component, so these measurements in a single vacuum recover the same six positive, pairwise unequal masses and the same stress-divergence rank. Apply Theorem 113.1 in that component. This proves

Theorem 96.1 in the reference-scale axial scheme.

Comparison with ordinary lattice pions. The six masses in Theorem 96.1 use the reference-scale axial normalization. To recover them from ordinary Wilson pions it suffices that, on the same sequence and in the same units before the finite density rescalings, the fifteen ordinary ratios converge to the corresponding b_{ab} with denominators bounded away from zero. Equation (108.13) then gives the same mass vector. The ordinary local Ward identities require, in addition, convergence of the fields in the specified units and control of the Wilson-term remainder for every separated spectator, as in Proposition 108.3.

To carry the reconstruction over to ordinary pion fields, it would suffice to match their full hierarchy of normalized gauge-invariant correlations to the calibrated hierarchy, in common physical units along the same cutoff and volume subsequence. The comparison must include derivatives of all orders, reflected products and their slab bounds, with the parity and adjunction conventions of Sections 111–113. One could instead verify the hypotheses of Theorem 113.1 directly for those fields. The identification with the calibrated hierarchy remains open.

## VII. Chiral SU(5) · October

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

## VII. Chiral SU(5) · November

### 115. Overview of Part VII

[November, p. 923](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=923)

Consider an SU(5) gauge field coupled to three generations of left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with no Higgs field. These are the Georgi–Glashow SU(5) representations for the fermions of one Standard Model generation [20]. Wang and Wen proposed a lattice realization of these fifteen Weyl components per generation using a gapped mirror boundary [74]. Here all three generations couple to the same gauge field. We construct a four-dimensional continuum theory of local gauge-invariant observables. Three-point functions of currents that change generation distinguish the left-handed spin contraction from the right-handed one in each color representation. To see the gauge and matter fields interact, we measure a current in one region and a gauge-invariant pseudoscalar quadratic in the curvature in another. We find an open set of spacelike pairs on which their connected correlation is bounded away from zero. Along the same lattice sequence, screening by the fermions reduces the leading coefficient of the fitted inverse squared coupling from 55/3 to 43/3 over long ultraviolet intervals.

Reflection positivity connects these integrals to a physical Hilbert space. Reflect an even observable F into the opposite time half, conjugating its coefficients and exchanging fermion creation and annihilation operators with the prescribed spin phases. Denote the result by ΘF. On an auxiliary lattice integral the two reflected halves can be paired explicitly to give a nonnegative norm. The comparison with the chiral integral becomes exact in the limit for observables a sufficient distance from the reflection plane. If E_{s} denotes the resulting expectation at observing resolution s, then

```text
(115.2)                                  E_{s}((ΘF)F) ≥ 0.
```

In particular the Hilbert-space inner product comes from the same limiting correlations in which we measure the local fields.

Theorem 115.1 (Three-generation chiral observable theory). For every lower bound on the reference inverse squared coupling, there is a common reference value above that bound and a sequence of coupled SU(5) lattices on which the spacing tends to zero and the period tends to infinity. There is a vacuum component with the following properties.

### 116. The lattice theory with three chiral generations

[November, p. 926](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=926)

There is one measure over the gauge links, common to all the fermions. In the overlap formalism, fermion insertions enter as operators between the two filled states [77]. We use the formulation with a fixed reference state [78]. The other state depends on the gauge field, and its phase matters because matrix elements at different gauge fields will be added. We give the finite prescription first. The estimates that allow its cutoff and volume to vary will then refer to this same integral.

Lemma 116.1 (Color and generation indices). The two color representations are irreducible and inequivalent. Their sum, with any generation multiplicities, admits no invariant complex bilinear mass form. In each representation the adjoint occurs once in the space of endomorphisms. An adjoint-valued bilinear containing one conjugated fermion can mix generation indices within either color representation.

Lemma 116.2 (Wilson normalization at the bare scale). The masked action is gauge invariant and is unchanged by translating, permuting, or reversing the lattice axes. In a neighborhood of the identity w(u) − Q(F(u)) = O(‖u − 1‖_{F}^{6}). Its derivatives of orders zero through five at the identity vanish.

Hernández, Jansen and Lüscher proved a uniform Wilson-kernel gap under a sufficiently small plaquette bound and exponential locality of the overlap operator, including its dependence on the gauge links [82]. We first check the gap for the two-link hops in both matter representations. We then estimate sums over the supports of the projector and its link derivatives. These bounds will enter the estimate on the variation of the phase in Proposition 117.4.

Lemma 116.3 (Uniform spectral gap of the Wilson kernel). There are c, C > 0 such that, for every admissible gauge field with sufficiently small plaquette bound, c𝟏 ≤ |H_{W}| ≤ C𝟏 independently of the periods. The same assertion holds when the shifts traverse one link rather than two.

The spectral gap controls the norm of the occupied projection.

Lemma 116.4 (Local bounds for inverses and functional calculus). Let Q be a family of square local matrices with the preceding bounds in site units at a positive rate, on tori of arbitrary size or on the cover with analogous invertibility, and with fixed polynomial bounds on the number of indices within any radius. If the singular values are uniformly bounded above and away from zero, then the inverses have local bounds at a smaller positive rate depending only on those data. The assertion holds through every fixed derivative order for which the inputs have such bounds. The output rate is independent of the derivative order when the input rate is. If the input terms agree under the lifts described above, the output terms agree under those lifts on all sufficiently large periods. These bounds apply to gapped resolvent calculus for Hermitian projections onto separated bands, analytic functions and logarithms on the indicated contours, and compressed inverses after adjoining the identity on the complement.

Let ℋ be the finite one-particle Hilbert space and ℱ = ∧ℋ its fermionic Fock space. We use the inner product antilinear in its first argument. For an ordered orthonormal basis (b_{j}) of ℋ, a_{j}^{†} denotes exterior multiplication by b_{j} and a_{j} its adjoint. A projection P determines the one-dimensional subspace det ran P = ∧^{rank P} ran P of ℱ. Choosing a unit vector in this line for each gauge field requires the relative phases between different configurations. The following auxiliary color pairing supplies local nonzero vectors with which to compare those phases.

Lemma 117.2 gives nonzero projections on admissible gauge fields for covariantly slow auxiliary frames, and Lemma 117.3 supplies the logarithms of their transitions that we average in fixing the phase (117.12).

### 117. Fixing the phase of the chiral determinant

[November, p. 933](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=933)

Lüscher’s integrability condition for a Weyl measure relates the phase obtained from a local current along a closed path of gauge fields to the transport of the chiral projector around that path [84]. For compact U(1) he constructed the measure nonperturbatively in the vacuum sector for anomaly-free charges, and in all sectors if, in addition, each odd absolute charge occurs with even multiplicity [85]. For anomaly-free representations of general compact gauge groups he gave a construction to all orders in perturbation theory [86]. Kadoh and Kikukawa constructed a gauge-invariant electroweak lattice measure in every SU(2) topological sector with vanishing U(1) magnetic flux [87]. For the SU(5) multiplet 𝟓̅ ⊕ 𝟏𝟎, Craig constructed a gauge-invariant fermion measure on admissible lattice gauge fields by comparing the overlap projectors at successively finer spacings [88].

Local frames and their measure. A frame a assigns a unit vector of the fundamental ℂ^{5} to every gauge site. Write ‖∇_{U}a‖_{∞} = max_{z,μ}‖U_{μ}(z)a(z +μ̂)−a(z)‖. The phase construction requires many frames with small ‖∇_{U}a‖_{∞} for the same U. It also requires paths between frames on which the paired Fock vectors remain nonzero. We give the same auxiliary unit vectors two roles. They define a probability measure on frames, and they provide common endpoints for the comparison paths. The bounds below depend on the maximum plaquette deviation ϵ in operator norm, in the fundamental and matter representations. The plaquette restriction on the gauge links ensures both bounds after reducing the bare threshold, since both representations are Lipschitz on the compact group.

### 118. Lattice measurements and the exact change of resolution

[November, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=941)

We can now evaluate insertions. Let A(U, V ) be an operator on the finite Fock space with bounded measurable coefficients of the two link configurations. The second link argument will enter when short-distance fluctuations are integrated out. At the bare scale both arguments equal U wherever the density is nonzero. An elementary fermion operator creates a positive-spin mode with a^{†}(u) or removes a negative-spin mode with its usual annihilation operator a(v). A mode index specifies the matter site, the color representation and a basis vector in it, the generation and the spin component. Products retain their indicated order. The gauge-invariant observables used for reconstruction belong to the even part of the algebra generated by these operators and local link coefficients.

Lemma 118.1 (Finite insertion algebra). Two even insertions in this algebra commute, including when their site supports intersect. Gauge-invariant insertions are well defined under independent changes of gauge frame at the sites of the torus.

A single fine gauge configuration enters (118.1). At a coarser resolution one must be able to evaluate fermion kernels even when a few of the coarse plaquettes have large curvature. We keep the measured links U in the action and the tests for large fields. For the fermion kernels we also need links U_{∗} whose curvature stays in the domain of the small-field construction. It matters which two fields occur together in an integral. In particular, the construction specifies their joint law, whereas specifying their marginal laws would leave some of the correlation functions undetermined.

Definition 118.3 (Local insertions). On the finite torus, an insertion supported in a set S of gauge sites is a bounded measurable Fock operator F(U, V ) with the following two properties. Its value depends on the two link arguments only on bonds with both endpoints in S. At each fixed pair it belongs to the span of ordered words in a^{†}(u) on positive spin and a(v) on negative spin, with matter sites x whose gauge nodes 2x + 𝟏 lie in S. Here a(v) is antilinear in the mode v. The parity of a homogeneous insertion is the parity of its word lengths.

Lemma 118.1 applies at fixed (U, V ), including when two even insertions have common sites.

### 119. The effective density after one lattice integration

[November, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=956)

For fixed blocking parameters, the integral that produces a coarser density is linear in the incoming Fock state. Its action on local interactions is nonlinear. Even when the incoming interaction is a sum of short-range terms, integrating their exponential couples terms that involve the same fluctuations. In the chiral theory a second effect occurs. The occupied one-particle space changes with the links, so integrating out fine modes changes both the coefficient and the occupied state of the remaining fermions. We keep these two changes separate.

Lemma 118.5 shows that the filled bra pairs this integral to the fine vacuum reading, since the kernel is normalized in the coarse links. The same operation on a marked integrand is used below for local insertions.

Theorem 8.1 bounds this metric above and below and gives exponentially decreasing kernels for it and its inverse, uniformly in the number of preceding steps. At the bare scale Lemma 116.2 identifies the required quadratic term, including its color normalization, with the Wilson quadratic term. At later scales the metric and the transported curvature coefficients are precisely the gauge data entering S_{s} in (118.10).

Theorem 9.1 identifies these Taylor coefficients with a coarse action of the same form. In this identification each curvature is attached to an oriented plaquette. Curvatures appearing in the same contraction are parallel transported along their specified paths to a common site before taking the invariant color contraction. Gauge invariance makes the first unmatched homogeneous coefficient vanish on a gradient in each potential argument. The curvature lift of Theorem 8.1 then rewrites that coefficient with a curl in each argument. At cubic order this determines the new cubic curvature coefficient after subtracting the coarse base action. At quartic order one must first subtract the fourth-order Taylor term of that same cubic interaction, including the variation of its transporters.

The two transferred graphs thus agree near the identity. The inherited scalar is gauge invariant, and the compressed overlap has the same scalar in both gauges by the change of frame in the physical wedges. Equivalently, conjugation leaves the trace logarithm of the graph determinant unchanged, and the reference phase gives the same normalized logarithm on the identity branch. Subtracting its identity value removes the choice of additive constant. All resulting jets, and hence their matching by the chosen coarse coefficients, agree on the second slice. Signed coordinate permutations, matter translations and charge conjugation carry a critical germ to the one on the transformed forest with the prescribed action on external indices. The change of gauge just proved identifies it with the original germ at the transformed coarse field. Averaging the coefficient arrays with these finite symmetry transforms therefore preserves the matched jets. It preserves the bounds because distances and coefficient norms are invariant.

### 120. One-step stability of the coupled effective density

[November, p. 975](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=975)

The absolute sum (119.23) controls locality, but treats a marginal change in the kinetic terms as an error. To obtain the stronger estimate at the next scale we extract these terms before paying for the remainder. The gauge test measures the scalar response to a transverse color wave. Choose the common positive frequency q ≤ e^{−L} on the periodic gauge mesh and the antiperiodic fermion mesh of the coarse box, and put

```text
(120.1)       A_{q}(u, μ) = δ_{μ1} (sin(qu_{0}))/q X_{0},     G_{q}(E) = 1/(|Λ_{g}|) d^{2}/(dt^{2}) Re [∑_{o,X} E_{o,X}(e^{tA_{q}})]_{∅}|_{t=0}.
```

Here X_{0} is the fixed nonzero color direction of the transverse kinetic test, |Λ_{g}| counts gauge sites, and the subscript ∅ selects the coefficient without fermion legs. At the identity every regular indicator is one on an open neighborhood, so the formula gives the derivative of the scalar coefficient of the regular exponent.

The comparison inverse coupling sets the plaquette threshold used to organize the integrals. Changing it can change which plaquettes the test calls exceptional even when the microscopic action and its physical cutoff stay fixed. For x ≤ y ≤ 4x/3 sufficiently large one has τ(y) ≤ τ(x). To express the original bare density at the tighter threshold, keep the regular array zero. For a given field let F be the sites failing the test at τ(y). Join two sites of F when their radius-4b(y) balls intersect. For each connected component J of this graph put X_{J} = ⋃_{j∈J} B_{4b(y)}(j). Distinct X_{J} are disjoint. Conversely, disjoint patches of this form with connected marked sets covering F necessarily give precisely these components. The coefficient checks the geometry of (X_{J}, J) and tests only the marks in J. Each must fail the tighter cutoff and pass the original one. The patch contains every plaquette touching a mark. At an unmarked site, a plaquette may leave the patch. The separate factor 𝟏_{τ(y),X_{J}∖J} in (118.9) performs that open test, and its union constraint accounts for all marks on the torus.

### 121. The fermion contribution to the gauge kinetic term

[November, p. 985](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=985)

Randjbar-Daemi and Strathdee calculated the one-loop vacuum polarization for chiral lattice overlap fermions and recovered the continuum response at long wavelengths [90]. Here we need an estimate on the sum of the reference fermion increments u_{f,s} in (120.4). Bounding the error in each increment by a constant would allow the error in a long sum to be proportional to its length. We instead measure each increment by the change of a response of the stationary fermion action. The difference between the increment and this change is summable as the lattice is refined, so only the responses at the ends of the sequence enter the final estimate.

The coefficient of the logarithm can be computed at each finite resolution. Write q = π/n_{s}, and vary the external momentum qe_{a} while keeping the gauge polarization along axis 1. The longitudinal cosine and sine waves (a = 1) are infinitesimal periodic gauge transformations of the trivial field.

### 122. A common sequence of cutoffs and volumes

[November, p. 989](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=989)

A finite theory has two adjustable lengths, the spacing and the period. We first fix the period and choose a bare coupling for which all the integrations down to the reference spacing can be performed. We then select larger periods and finer cutoffs on which the same local measurements converge. The choice must also preserve the operation that carries an observable from one resolution to the next. Convergence of the expectation of each observable alone would give little information about products of observables carried through several such steps.

Use the scale convention of the lattice construction. The gauge spacing at resolution s is h_{s} = (2L^{s})^{−1}, the matter spacing is 2h_{s}, and the physical period is 2BM_{i}. Here L is the fixed ratio of successive spacings, B is the fixed block width, and i indexes the period. Increasing the depth n_{k} adds finer resolutions to the same torus. A finite theory with indices (i, k) has one bare inverse coupling, at s = n_{k}, and an effective inverse coupling β_{s}^{ik} after the integrations from n_{k} down to s. All the selected theories will have the same reference value β_{0}^{ik} = x_{∗}. The partition function estimate (123.1) enters the choice of x_{∗}.

We can now measure the running of the gauge coupling on the finite histories used to construct the vacuum. Fix a reference value x_{∗} selected as in Proposition 123.1. On the i-th period, write β_{s}(i, N) for the fitted inverse squared coupling at resolution s with cutoff depth N. At the selected depth N = n_{k} this is β_{s}^{ik}, and every history has the same reference value β_{0}(i, N) = x_{∗}. Over m steps toward the ultraviolet the resolution increases by a factor L^{m}. The measured increase of the inverse coupling and its stationary gauge contribution are, respectively,

```text
(122.4)         δβ = β_{s+m}(i, N) − β_{s}(i, N),     G = − ∑_{v=s}^{s+m−1} u_{g,v},     s + m ≤ N.
```

Here u_{g,v} is the stationary increment from resolution v + 1 to v on this depth-N history. The minus sign reverses its direction. Counting block integrations from the bare end, the charge in this summand is the one at index N − 1 − v. At fixed N these gauge increments are common to all periods.

### 123. A lower bound for the partition function

[November, p. 994](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=994)

The chiral overlap gives the integrand a phase. A bound on the integral of its absolute value therefore does not suffice to normalize a correlation function. The following estimate permits division by the complex partition function on the finite histories that reach the continuum. Write Z_{s}^{ik} for the partition function at resolution s, u_{s}^{ik} for the field-independent constant in its effective exponent, and V_{s}^{i} for the number of gauge sites.

The insertion and the vacuum integral share the factor e^{u_{s}^{ik}}. After cancellation, division still requires a lower bound on the modulus of the integrated vacuum matrix element. A norm bound on the density allows cancellations between gauge fields. The lower bound must therefore control their effect as the torus grows.

Proposition 123.1 (Nonvanishing on a common set of finite histories). For almost every sufficiently large real reference inverse coupling x_{∗}, one can choose a sequence of periods indexed by i and a common ultraviolet depth sequence n_{k} such that there are finite w_{s} ≥ 0 with

```text
(123.1)                        |e^{−u_{s}^{ik}}Z_{s}^{ik}| ≥ e^{−w_{s}V_{s}^{i}},     0 ≤ s ≤ n_{k}.
```

At each selected period this holds for all sufficiently large k, with a threshold that can depend on i. The rate w_{s} is common to all the selected periods and depths.

The favorable twist may depend on the flat connection. Averaging over the finite twist group preserves the integral, and a common phase makes the flat terms nonnegative. We estimate their magnitudes by the change in the logarithm of the full momentum product under a shift of the mesh.

### 124. Lattice measurements at fixed period and in infinite volume

[November, p. 1003](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1003)

Lemma 124.2 (Finite approximation of the local transfer). Fix s, S and η > 0. There are finitely many insertions F_{j} in the unit ball on S such that every F in that ball has a representative F_{j} with

```text
sup_{i,k} ‖T_{s}^{ik}(F − F_{j})‖_{∞} < η.
```

Here and below the supremum is over the sufficiently large admissible histories. There is also a common finite Borel partition of the output link arguments on S^{+} on each of whose cells every coefficient of T_{s}^{ik}F varies by less than η, uniformly in those histories and in F in the unit ball.

Their uniform limits therefore agree. Passing to the union handles any two supports for the same insertion. Finite transfer is gauge covariant, and gauge transformations act isometrically on the operator norm. Passing their covariance identity to the uniform limit shows that T_{s} carries gauge singlets to gauge singlets.

### 125. Reflection positivity of the continuum limit

[November, p. 1007](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1007)

Kikukawa and Usui proved link-reflection positivity for free overlap Dirac fermions and, in the Weyl case, for observables generated by the projected fields q = P_{−}ψ and q̄ = ψ̄P_{+} [91]. We use this restricted fermion algebra. For the interacting SU(5) theory, we establish reflection positivity of its continuum correlations by the auxiliary-integral comparison below. Creutz showed that a hard admissibility cutoff precludes a positive one-step transfer matrix for a pure gauge theory whose nonnegative single-plaquette weight is analytic near the identity and piecewise smooth elsewhere [92].

Lemma 125.1 (Positive reflected forms for the auxiliary integral). At a finite admissible volume and bare cutoff of the auxiliary theory, let 𝒩̃ denote its unnormalized integral. For bounded even insertions F, G supported in ℬ(p, 0),

```text
(125.3)       𝒩̃((Θ_{p}F)G) = lim_{l→∞} ∑_{α,β} ∫ \overline{K_{l}[F]_{αβ}(x_{0}, x_{1})}K_{l}[G]_{αβ}(x_{0}, x_{1}) dν(x_{0})dν(x_{1}).
```

The kernels K_{l} are the one-half amplitudes for l auxiliary time slices. The two channel indices record the fermion hops at the two boundary planes. In particular 𝒩̃((Θ_{p}F)F) ≥ 0.

The Gram representation is a statement about the auxiliary integral at the cutoff. We must show that it determines the sign of the physical correlations at fixed resolution. This requires an auxiliary sequence that actually enters the domain of the physical RG estimates. We first construct it at finite cutoff, then compare the two normalized integrals.

The gap suppresses excitations away from the occupied line as u grows. The scalar left after the cellwise subtraction depends on the links and the sampled frame through both its modulus and its phase. We estimate this residual factor along with the excitations and retain the trace contribution to the gauge interaction and its normalization.

On the upper steps the absolute local expansions converge uniformly on the product of trial intervals and matrix balls. Evaluate each step at its trial matrix. The projected Taylor coefficient of its two-leg part gives the output matrix, and the scalar quadratic coefficient gives the shift. The terms depend continuously on the input, including this matrix. The uniform bounds on their derivatives give continuous jets, for example by approximating them uniformly by finite differences. The same expansion gives continuity at each regular input and of the exceptional coefficients at fixed tags and links. Induction from the bare pair therefore gives continuous readings at each upper step and a continuous evaluated density at J when the common scalar is set to zero.

For a lower step, first push the incoming density with a prescribed continuous, bounded wave matrix. At fixed volume the incoming weights have a common integrable bound by the local norm estimates and the bound on their scalar offsets. The plaquette cutoffs depend only on the comparison couplings and their boundary levels have measure zero. Dominated convergence gives continuity of the push at every coarse configuration off the threshold boundaries, including configurations with flagged plaquettes. At the identity-link configuration the vacuum component is nonzero. Division by this component and projection onto the particle–hole block give the two-leg coefficient after subtraction of the known reference block. Its finite momentum reading (120.2) is thus continuous at any fixed trial wave matrix. The canonical lower wave fit maps its ball into itself with a contraction constant uniform in the trial parameters. Its successive iterates converge uniformly to the fitted matrix, which is therefore continuous. We may now evaluate the push at this fitted wave matrix.

After the auxiliary history has reached the ordinary RG regime, most of the remaining steps use a common prescription. Their contraction suppresses the difference between the two theories fast enough to survive normalization in a growing box.

Lemma 125.2 (Finite normalized comparison). Fix the observing resolution s and let the two finite histories constructed above have the same period and reference coupling. At each retained period M = M_{i}, take depths N = n_{k} past the thresholds for the physical partition bound and the auxiliary history. For sufficiently large N in this range the auxiliary partition function is positive. The following estimates hold eventually at fixed period and uniformly in the range M^{5} ≤ N subject to those thresholds. Write f, d and \widetilde{f,} d̃ for the physical and auxiliary densities and their vacuum integrals, respectively, after removing the field-independent factors. There exist constants C_{s}, C′_{s} independent of i, k such that

```text
‖f/d − \widetilde{f/}d̃‖_{∞} ≤ C_{s} exp{C′_{s}M^{4} − (log 2)J_{k}},
```

where J_{k} is the depth J of (125.5) for cutoff n_{k}. Both normalized densities have supremum norm at most e^{C_{s}V}, with V = (4BML^{s})^{4} and an enlarged C_{s}. For a sufficiently large fixed margin b, the normalized auxiliary functional is reflection positive on even insertions in ℬ(p, b) for every allowed plane p.

Proposition 125.3 (Reflection positivity of the limiting local functional). At fixed observing resolution s, let p ∈ 4Bℤ be a reflection plane and choose a margin b large enough to retain all links and auxiliary draws used by an RG transfer of an insertion. For every finite family F_{1}, . . . , F_{d} of admissible even local insertions on the covering lattice supported in x_{j} ≥ p + b,

```text
(125.11)                             [E_{s}((Θ_{p}F_{a})F_{c})]_{a,c=1}^{d} ⪰ 0.
```

The matrix entries are limits of the normalized physical matrix elements.

Polarization gives the limiting off-diagonal pairings without a limit for the individual half-amplitudes. Quotienting by the null vectors gives the Hilbert norm. Its consistency across spacings uses the reflection margin and convergence of the transfer on local tests.

Proposition 125.4 (Axial evolution). On ℋ_{j} translations of the insertion farther into the positive half, initially through even multiples of the reflection-grid translation, extend to a strongly continuous semigroup e^{−tH_{j}}, t ≥ 0, with H_{j} ≥ 0 and H_{j}Ω = 0.

Lemma 125.5 (Bounded insertion in a time slab). Fix an axis j and take the chosen reflecting plane as the origin of the physical time coordinate t = x_{j}^{phys}−h_{0}p_{0}. Fix a resolution s and a physical width u = 16Bwh_{s}, with w a positive integer. Let F be a bounded eligible even insertion of finite support between times 0 and u, with the reflection margin bh_{s} at both ends. For every positive-time test G, the rule

```text
(125.12)              X_{j}(F; u)[G] = [F τ_{u}G],     X_{j}(F; u)^{∗} = X_{j}(Θ_{u/2}F; u)
```

defines a bounded operator on the reflection Hilbert space. A gauge-invariant insertion preserves the subspace generated by gauge-invariant tests. Here τ_{u} translates forward by u, Θ_{u/2} reflects about t = u/2, and the product is taken after transferring both tests to a common resolution. For support in a fixed finite set S, the operator norm is at most C_{s,u,S}‖F‖_{∞}, independently of the resolution at which the state is prepared.

### 126. Transporting local insertions through the lattice integrations

[November, p. 1022](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1022)

The local fields will be specified by measurements on the lattice. A measurement at a prescribed resolution must give the same answer when evaluated on a finer lattice and carried through the intervening integrations. The density identity (119.3) tells us how to transport a measurement in the presence of a source. To use it in the reverse direction, we must find fine sources that produce prescribed coarse measurements. Two matters require care. Interactions mix fields of different dimensions, and the integration of a product creates terms that are absent when its factors are integrated separately.

Choose a lattice site o and keep the periodic box large enough that the neighborhoods used below lift to the covering lattice. We read the Taylor coefficients of a local source at the identity connection. Flat links in these Taylor tests mean a representative of its periodic gauge orbit. We separate its scalar value there. For the purely gauge terms the first nonconstant reading is the Hessian, since the gauge group has no invariant linear functional on its

For each derivative of U_{i}(exp Z), count the arguments acting on U_{i}. If fewer than three are present, expand at flat links up to the first remainder with three arguments. If three or more are present, use the derivative bound directly. The unsubtracted matrix at flat links has w−3 vanishing orders to use in the momentum estimate (126.8). Terms containing a constant gauge direction have the gradient bound above. A single affine transverse direction contributes L^{−2} times the ordinary two-leg factor L^{−3}; at w = 6 its zero-momentum matrix vanishes by the mixed reading, and one further momentum difference supplies the remaining L^{−1}. All other terms, including the Taylor remainder with three gauge arguments, have either a gradient argument or total gauge weight at least three. The estimates hold with a common absolute envelope because the Taylor-subtracted kernel is the same for every source matrix satisfying its moment conditions. Taking absolute values after subtracting this kernel therefore bounds each output entry before summation. The same reasoning applies when the coarse derivatives act on Z.

Taylor matrix intertwines the same actions. A tagged exceptional component uses its transported minimum-priority site away from priority ties, a set of full tag measure. The coefficient of z_{i}z_{j} on the right differentiates the same fine integral twice. Its common fluctuation terms are essential to a product measurement.

### 127. Inserting a local observable into the effective density

[November, p. 1040](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1040)

A local representative of the Taylor coefficients is an operator on the fermion Fock space. At an intermediate resolution the state on which it acts already contains interactions. We now express the product of the operator and this state in the same form as the density (118.10). This identifies the source to which the transport estimates apply.

Ordered insertions at the bare cutoff. The bare state is a single occupied wedge. Its regular interaction, exceptional packing coefficients and retained two-leg correction are zero. The packing sum therefore vanishes whenever it would have to cover a flag. At this one resolution an auxiliary insertion can have either ordered dyad a_{i}^{†}a_{j} or a_{i}a_{j}^{†}, with arbitrary spin, color and site indices. This permits the lower creation and upper removal in the matter equations, and the dyads in the variation of the ket. The compact part at o consists of gauge-covariant coefficients of these dyads and of the identity on X_{o}, with the scalar and h^{2}-weighted dyad bounds above. Its two-leg Taylor data are read by writing the uncontracted letters in particle–hole order and applying the free-band frames in (126.2). This projects even a compact dyad with either spin onto the prescribed Taylor slots.

### 128. Lattice estimates for products of insertions

[November, p. 1047](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1047)

The preceding estimates determine the normalization of one insertion. To identify its value in a vacuum component we need a different estimate, on arbitrarily many copies in a large box. We first make this estimate on the actual finite-volume functional E_{s}^{ik} of (118.10). All the factors in its argument are measured at the same resolution s. The two indices i, k still describe the volume and the starting cutoff of that history.

First we fix the observables to which the limiting functional is applied. At each fixed resolution s, the comparison interval is compact and the coefficients of the stencils range in a bounded subset of a finite-dimensional space. Indeed their paths, supports and regular-set tests are fixed at that resolution. The coefficients that can vary with the history are the finitely many Taylor coefficients of the free bands and the coefficients of the chosen representatives of the Taylor symbols. Take a common subsequence on which these coefficients, for a basis of symbols and all its lattice orientations, converge at every s, and β_{s}^{ik} → β_{s}^{∞}. Use β_{s}^{∞} in the normalization (128.1) of the limiting stencils. At finite (i, k) the free comparison must still use its own quadratic form and occupied projection. Replacing β_{s}^{ik} by β_{s}^{∞} in the external normalization multiplies each purely gauge comparison stencil by β_{s}^{∞}/β_{s}^{ik}, each mixed stencil by its square root, and leaves a fermion bilinear unchanged. These ratios tend to one at fixed s. We may therefore keep the finite normalizations until the limit. On the common finite support, coefficient convergence implies uniform convergence of the bounded matrix-valued tests: each is a finite linear combination of the same bounded functions, including the same plaquette indicator. The assertion holds also for any fixed finite product and its reflected copies. The fixed-support bound and (124.2) therefore give their limiting expectations.

### 129. Local fields and their lattice measurements

[November, p. 1059](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1059)

The field labels must have the same meaning across cutoffs and in products of different lengths. Renormalizing a lattice insertion can mix it with other local operators, and each step can generate a multiple of the identity. We first match the local coefficients across lattices. We then determine which combinations give nonzero point fields by measuring them on opposite sides of a reflection plane. Both steps use the gauge–fermion functional constructed above.

The subtractions preserve support. The last identity specifies the input that recovers the ordinary stencil for a prescribed symbol w.

Lemma 125.2 and the depth choice M_{i}^{5} ≤ n_{k} transfer its root bound to the reflection-positive auxiliary integral, as in Section 128.2. If the two choices share a source label, compare each to a third birth with an independent label and let its cost tend to zero.

### 130. Independent fields and their normalization

[November, p. 1063](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1063)

The free equations give a count to aim for. To obtain an upper bound on the number of interacting fields we need identities in the coupled lattice integral itself. Two exact identities supply them, one for a gauge link and the other for a fermion leg. Their Taylor coefficients give the free equation directions identified above. The local fields defined by those coefficients can nevertheless acquire a multiple of the unit under renormalization. We keep that multiple until we center the field.

For a matter equation take a lower-spin creation followed by a lower-spin removal, or an upper-spin removal followed by an upper-spin creation, in multiplication order. The reference bra annihilates the left letter in either case. The even bilinear commutes with each even spectator on disjoint sites, so its separated matrix element vanishes pointwise in the gauge field. The off-diagonal block of the free occupied projector starts linearly with the Weyl slash momentum. Consequently the unwantedspin letter gives a slash on the corresponding leg of the retained bilinear. Finite differences on either leg supply the allowed extra momentum factors at dimension five. The undifferentiated and differentiated stencils can be chosen independently by the finite Taylor interpolation of Section 126.1. To read the mixed coefficient, hold the flat external projectors at zero momentum and differentiate the transported stencil in a curvature direction. The transport acts on color alone, so even its derivative leaves the coefficient in the same spin block. The projected derivative therefore vanishes. Together with their symmetry and flavor images, these matter stencils and the link variation realize every direction in ℛ_{d} as the retained coefficients of an exact separated equation.

The upper bound allows a physical equation to identify more columns than the free equations identify. To exclude this possibility we measure a full matrix of reflected two-point functions. The ultraviolet limit must be taken at a separation large in lattice units even though it tends to zero in physical units. The two requirements leave room to compare the lattice operator first with a point field and independently with a free Wick polynomial.

Fix d ∈ {3, 4, 5} and any finite list A_{1}, . . . , A_{n} ∈ 𝒰_{d}. The physical relativistic multiplet uses d = 4 and the identification in (130.8). The same construction at d = 5 includes the fields needed to measure derivatives. The lattice functional is the one constructed in (124.2), or the component of that functional selected in (134.1). We first construct its correlation function wherever one of the four coordinates orders all the insertions. Fix such an axis j and number the points in increasing order along it. Around the j-coordinate of x_{i} choose a closed interval [ℓ_{i}, r_{i}] with the insertion in its interior and r_{i} < ℓ_{i+1}. Each field then gives a bounded slab operator. Write A_{i,j} for the operator with these left and right widths, centered at the transverse origin. With T_{j}(s) = e^{−sH_{j}} denoting translation in Euclidean time and U_{j} the transverse translations, put

```text
X_{i} = U_{j}(𝐱_{i})A_{i,j}U_{j}(−𝐱_{i}),     𝐱_{i} = (x_{i}^{μ})_{μ≠j}.
```

On the common mesh, the ordered correlation is

```text
(130.10)                   ⟨Ω, X_{1}T_{j}(ℓ_{2} − r_{1})X_{2}⋅ ⋅ ⋅ T_{j}(ℓ_{n} − r_{n−1})X_{n}Ω⟩.
```

Represent all n insertions on one mesh that admits their displacements. Since the list is finite, at sufficiently fine resolution the support of each insertion and the links needed to transfer it fit inside its slab. These neighborhoods are disjoint, so the transfer of their product is the product of the transfers. The empty slabs between them give the factors T_{j}. Passing to the operator-norm limits gives (130.10). Enlarging a field’s interval consumes exactly the same amount of heat evolution in an adjacent gap. The vacuum is fixed by the evolution at the two outer ends. The value is therefore independent of the chosen intervals. On an overlap of mesh orderings the same fine-lattice product supplies either expression. Its factors commute since the disjoint insertions have even fermion parity.

The stress-tensor Ward identity will use a three-point function integrated over configurations where one coordinate orders the points.

Both conclusions also hold for convergent sequences of label vectors. In particular a smooth test for a triple can have compact support in a strict ordering patch for one axis, even if two coordinates coincide along another axis.

### 131. The total stress tensor

[November, p. 1075](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1075)

In the free ultraviolet theory the gauge field and the two matter representations have separately conserved stress tensors. Any linear combination is conserved, although only one combination translates all three sectors by the same distance. We shall fix this normalization inside the interacting

Conservation away from coincident insertions leaves open how the stress tensor acts on a local field. We measure that action by integrating its flux in an annulus around the insertion. For the translation and rotation identities, the result must again be a field in our finite-dimensional space. As the annulus shrinks, its integrand contains a product of fields whose separation tends to zero. We shall approximate this product by one field at the center, in correlations with distant spectators.

### 132. Conserved tensors and their normalization

[November, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1078)

The divergence of a dimension-four tensor is a dimension-five vector. We can therefore look for a conserved tensor in the finite-dimensional field spaces already constructed. A count of tensors and vectors will supply at least one nonzero conserved tensor. The same calculation gives a compatibility condition on the derivatives of a tensor. We will use it when the flux of one conserved tensor acts on another.

Integrating the stress around an insertion gives a field in the same physical system. The magnitude and sign of this response can be tested against free fields at short distances. In the free theory the gauge field and the two fermion species can be translated independently. We calculate the three tensors that generate these translations and use the product (132.9) to normalize a tensor in the interacting theory. We shall then have to show that this tensor translates all three sectors.

In the free basis each sector stress multiplies by its own coefficient. A unit should therefore induce one derivative on every conserved probe. We compare the whole kernel 𝔰 at short distances. A sector absent from every limiting probe requires an independent test on the remaining fields.

Proposition 132.4 (A normalized conserved tensor). There is a unique T^{E} ∈ 𝔰 with T^{E} ∗ J = J for all J ∈ 𝔰. In the ultraviolet comparison, along a subsequence, its dimension-four normalized coordinates tend to the sum of a nonempty subset of the free tensors in (132.10).

The representation π makes it possible to count fields that a proposed partial translation would leave fixed. If any sector were missed, there would be more symmetric tensors made from the missed sectors than vectors available for their divergences. At least one such tensor would then be conserved, which is incompatible with the action of the left unit on conserved tensors.

### 133. Infrared stress estimates and rotation covariance

[November, p. 1089](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1089)

The local stress identity evaluates the angular flux near an insertion. For a rotation of an entire correlation function we will have to estimate the same flux arbitrarily far from every insertion.

An off-diagonal stress component changes sign under reflection in either of its two indices. A diagonal component is even in every axis, so the mixed-sign estimate does not directly control its spectral measure near zero energy. Conservation relates two temporal derivatives of its two-point function to correlations of the other stress components. We use this relation twice. The three resulting expressions have alternating signs in the spectral representation, which gives the gain in powers of the frequency width needed for the angular Ward identity.

Equation (133.3) bounds the mixed measure by the positive spectral measures of the stress and the translated exterior word, with separate weights whose geometric mean dominates the multiplier. Below s_{∗} the diagonal stress needs a separate estimate because its conservation weight vanishes at zero energy.

The preceding theorem rotates the field labels. It remains to verify that it rotates the two indices of the particular conserved tensor that supplied the translation flux. Averaging over rotations produces a tensor with the correct transformation law. A finite set of physical tests then identifies that average with T^{E} itself.

Lemma 133.9 (Local translation identity in real time). Fix a slot k in a Wightman word ℱ of the selected vacuum, with arbitrary fields before and after it. Write C_{k}^{ia}(y; x) for the vacuum distribution obtained by replacing the field at x_{k} by [T^{ia}(y), Φ_{A_{k}}(x_{k})], leaving all spectators in order. Let b be smooth, compactly supported and equal to one near zero. Choose smooth compactly supported h_{i} agreeing with ∂_{i}b near each future causal displacement of positive time and vanishing near each past causal displacement and the origin. Such tests can be supported in any prescribed neighborhood of zero by choosing b there. For every joint Schwartz test F(x),

```text
(133.36)        −W_{ℱ}(∂_{x_{k}^{a}}F) = −i η^{aa}∑_{i=0}^{3} C_{k}^{ia}(h_{i}(y − x_{k})F(x))     (no sum on a).
```

Here η = diag(1, −1, −1, −1). The difference of the two ordered Wightman distributions defines C_{k}^{ia} on the whole joint test space.

### 134. Selecting a vacuum for the local fields

[November, p. 1105](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1105)

Reflection positivity gives a Hamiltonian, but its zero-energy space may have dimension greater than one. The lattice limit gives correlations averaged over its vacuum components. The rotation and translation Ward identities have been established for this average. We need a component in which those identities hold and the measurements of chirality and interaction can both be made. The field words considered here have labels in 𝒰_{4}, the calibrated gauge-invariant fields through engineering dimension four, including the unit.

The continuum limit gives a mean state S. To distinguish its vacua one can measure an insertion between states invariant under translations. Such measurements commute even though the slab operators from which they are formed need not commute. We first construct the corresponding probability measure and identify what its characters measure when the reflection axis is changed.

To use (134.4) one must still relate the time-fixed part of a point-field vector to the joint fixed space. We first describe the representation of ordered point insertions on which spatial momentum and time evolution can both be used. The following construction applies to the mean Hilbert space and to each component slab GNS space. Temporarily suppress the state and axis indices.

### 135. Analytic continuation of the vacuum correlations

[November, p. 1113](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1113)

A positive gap between two Euclidean insertions provides the heat evolution needed to continue their relative time. The estimate needed at the real boundary concerns a whole word. In particular it must allow one gap to close much sooner than the others. The argument works both for the rotation-invariant mean hierarchy and, once its rotation identities have been established, for the hierarchy of the chosen component. Write S_{n} for the hierarchy in question, Ω for its reflection-space vacuum, H ≥ 0 for the transfer generator, and U(𝐛) for the strongly continuous transverse translations. These commute with e^{−uH} and fix Ω, as does the heat evolution.

The bound holds at all real positions and times. The proof uses these estimates for each fixed field list and requires no bound uniform in the list length. Only the auxiliary imaginary gaps of the continuum function will tend to zero below.

### 136. Local relativistic fields and the vacuum

[November, p. 1117](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1117)

The boundary values W_{n} specify the vacuum expectations of the ordered field products. To represent them by operators, one needs positivity for the boundary words. For this purpose it is important that the continuation began with transfer operators in the selected component. We can take the limit of vectors there, before forming the Hilbert space generated by the Wightman fields.

Finally consider two cyclic field realizations of these W_{n} with the same adjoint and label action. The map sending each word on the first vacuum to the same word on the second preserves all inner products by (136.3). It therefore extends uniquely to a unitary that takes vacuum to vacuum, carries one word domain onto the other and intertwines the fields there. Poincaré covariance on words gives the same intertwining for the unitary group actions and hence for their translation spectral measures. These uniqueness statements concern the theory determined by the observed correlations.

### 137. Measuring the selected vacuum on the bare lattices

[November, p. 1120](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1120)

Fix the same character ξ as in the reconstruction, and use the chosen time axis in the decomposition (134.1). To measure E_{ξ,s} for a gauge-invariant test, insert a detector in the far future and its reflected partner in the far past. The detector pair and the intervening observables are evaluated with the same finite action that gives the unselected expectations E_{s}.

Positive-time local insertions at increasing resolutions have dense span in the reflection Hilbert space. For a test on a fixed finite support, average the test itself over the site gauge groups on that support using product Haar measure. Its finite-dimensional matrix entries are bounded Borel functions. At finite cutoff a change of variables gives the same Gram pairing against every positive-time test for every such transformation, since the reflected bra has disjoint support. Fubini’s theorem identifies this pairing with the one using the averaged test. Passing to the limit with these two fixed tests gives equal reflection vectors. Thus gauge-invariant insertions suffice for the approximation. Choose one whose vector approximates v_{j} within η_{j}, for some η_{j} ↓ 0, at a resolution at least j. It can be translated arbitrarily far forward while retaining this accuracy: positive Euclidean time evolution is a contraction and fixes v_{j}. Choose forward displacements on the respective reflection meshes tending to infinity in physical units and denote the translated insertion by C_{j}. Its reflection θC_{j} lies the same distance in the past. Put D_{j} = (θC_{j})C_{j}.

### 138. Handedness in the three-point function

[November, p. 1122](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1122)

The chiral projection in the regulator fixes which fermions enter the functional integral. We now identify an observable consequence in the vacuum selected from that integral. Within either color representation, a color-singlet bilinear can remove a fermion of one generation and create one of another. Three such bilinears can change the generation cyclically and return to the initial generation. Fermi statistics, together with the order of the changes, then fixes a spin trace in their three-point function. We compute that trace and show that it controls a measurement at separated points in the selected vacuum. A second, purely gauge observable will show that the gauge field continues to fluctuate in the same vacuum.

For the three spatial current components take H_{j} = −iσ_{j}, 1 ≤ j ≤ 3, where the σ_{j} are the Pauli matrices in their usual order. These are the upper-right spatial blocks of the Euclidean Dirac matrices in Section 116.2, for the oriented axes 0, 1, 2. The temporal block, on axis 3, is 𝟏_{2}. In the free comparison space let J_{R,a}(H) be the normal-ordered bilinear with creation index a, annihilation index a + 1, identity on the color space of R, and spin matrix H. Explicitly, in terms of its creation and removal slots,

```text
(138.5)                     J_{R,a}(H) = ∑_{s=1}^{dim R} ∑_{α,β=1}^{2} H_{αβ}:C_{a,s,α}D_{a+1,s,β}:.
```

On the finite lattice the letters underlying C, D are the operators a^{†}, a of (138.2) in the matrix element (118.1). In (138.5), C, D denote Euclidean Weyl fields. Their ordered contraction is the continuum limit of (128.16), with the matter pitch converted to gauge units as in (128.17). The identity color matrix on R, the single ordered generation entry, and the vanishing on the other representation fix the free label. Its image under (130.8) is the continuum insertion.

A test for the matter content leaves open whether the local gauge observables themselves have nonconstant correlations. For this purpose it is useful to exhibit one field whose finite representatives involve only links. The construction of a basis of dimension-four fields allows mixing between curvature and matter. Identifying a free comparison label as a curvature polynomial alone would leave this point undecided.

### 139. A mixed correlation at spacelike separation

[November, p. 1126](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1126)

We compare the measured correlation of two gauge-invariant, point-split bilinears with the value obtained by factoring the link and fermion expectations before contracting their color indices. In each region we can choose three cyclic generation transitions in each color representation. On the observing lattice the product of the prescribed marginals gives zero for all the pairs. In the selected vacuum the Hermitian part of their connected matrix is strictly positive in every complex direction, including at a fixed spacelike separation in the reconstructed theory.

Each bilinear is a singlet because its link coefficient transports color between its two endpoints. To predict its expectation from the individual factors we need a functional defined on their separate color indices. Accordingly we take products on the raw lattice algebra, whose elements are matrix functions defined pointwise on the link configurations.

Lemma 139.1 (Product with prescribed marginals). There is a unique normalized linear functional π_{t} on the test algebra such that

```text
(139.1)                                π_{t}(ab) = ω_{t}^{g}(a) ω_{t}^{m}(b)
```

for every pure gauge a and every pure matter b. Its restrictions to both algebras agree with those of ω_{t} and are invariant under site gauge transformations.

Lemma 139.2 (Local representatives of the flavor transitions). At each sufficiently late short-distance normalization stage, all six normalized fields, their reflected fields, and their common proper lattice rotations admit lattice representatives with the following properties.

We now evaluate the same six channels in the selected vacuum. The free reflected form supplies a positive lower bound which persists under the short-distance comparison. Moving the insertions to equal time gives a shared point value for the Euclidean and spacelike Wightman kernels.

The short-distance convergence which holds uniformly on compact sets requires that the two points have distinct projections in each coordinate. Our initial pair on the time axis has three equal projections. Keep its two time coordinates fixed and perturb the transverse displacement so that every projection is distinct. At fixed nonzero separation the free two-point function is continuous. By (139.5) choose the perturbation small enough that the reflected matrix still has a strictly positive minimum. The convergence of the normalized separated two-point functions and the two normalized one-point functions, on the selected state, now applies at this perturbed pair. Subtracting the product of the singles gives entrywise convergence of the connected matrices. In particular the positive lower bound persists at every sufficiently late normalization stage. At one such stage, absorb the short-distance rescalings in the field labels and in the two physical positions. Denote the positions by x, y, with y_{3} > x_{3}, where axis 3 is Euclidean time. Choose d small enough that the lower bound there exceeds 3d on the unit sphere.

Subtracting the vacuum contribution identifies the connected Wightman matrix with a pairing of positive-energy vectors. At the observing resolution its lower bound also detects nonzero matrix values of the smeared bilinears on sets of positive reference measure.

Proposition 139.8 (Seven independent channels at spacelike separation). At every sufficiently late normalization stage, the regions and tests in Proposition 139.5 can be chosen so that its positive lower bound holds for a seventh field on each side, Q_{curv,f}. With all seven insertions, the connected Euclidean and Wightman matrices satisfy

```text
(139.14)              Re(v^{†}Cv) > d‖v‖_{∞}^{2}     (0 ≠ v ∈ ℂ^{7},  C = C^{E} or C^{M})
```

for some d > 0. The connected lattice measurements converge to C^{E}. Each of the two families of seven insertions gives seven linearly independent positive-energy vectors in the selected vacuum representation.

We now put a generation-diagonal matter current in one region and a field built entirely from gauge links in another. A local phase variation relates the divergence of the current to a gauge pseudoscalar. Short-distance fluctuations of the latter will give a mixed correlation.

Proposition 139.9 (A spacelike matter–gauge correlation). The vacuum character ξ in Theorem 115.1 can be chosen so that, for a spatial component of j_{μ} and real, nonnegative, unit-integral test functions f, h with compact spacelike-separated supports,

```text
(139.16)          ω_{ξ}(j_{μ}(f)q_{⋆}(h)) − ω_{ξ}(j_{μ}(f)) ω_{ξ}(q_{⋆}(h)) ∈ ℝ ∖ {0},     ω_{ξ}(q_{⋆}(h)) = 0.
```

Here ω_{ξ} denotes expectation in the reconstructed relativistic vacuum.

To identify the divergence in the limit, take fixed positive Euclidean heat widths on either side of the current. Transfer the finite difference of the current with its orientation character, using the local source estimate (129.4) to bound the remainder after projection on the dimension-four gauge channel. In this channel a coordinate reflection eliminates products with a repeated axis. Plane exchanges preserving the two flux planes equate the last two coefficients, including their orientation signs. This leaves coefficients (a, b, b) on the three signed terms in (139.15). Two signed axis exchanges move the distinguished coefficient to the other two positions. All three frames estimate the same divergence with the same norm bound, so averaging gives (a + 2b)/3 times the full clover. Generation conjugation preserves this coefficient. Within each representation, differences of conjugate Hermitian generation matrices span the traceless subspace. The divergence for those differences consequently vanishes in the limit.

Proposition 139.10 (An open family of spacelike current–clover measurements). In the vacuum ξ of Proposition 139.9, fix the first-generation 𝟏𝟎 current and the gauge pseudoscalar q_{⋆} used there. There are a spatial component m, a sign σ ∈ {−1, 1}, bounded open boxes O_{J}, O_{Q} ⊂ ℝ^{4}, and a constant d > 0 with the following properties. Every pair in O̅_{J} × O̅_{Q} is spacelike separated, and the second point is later than the first. Write C_{E}(x, y) for the connected Euclidean two-point function of σj_{m}, q_{⋆}. The connected Wightman distribution for the same ordered labels is represented on O_{J}×O_{Q} by a continuous function C_{M}(x, y). Throughout this product,

```text
Re C_{E}(x, y) > d,     Re C_{M}(x, y) > d.
```

Thus every pair of nonnegative smooth tests f, h of integral one with compact supports in O_{J}, O_{Q}, respectively, gives both signed connected readings greater than d in real part. The two boxes and the sign are fixed before either test is chosen.

### 140. The continuum theory and its lattice origin

[November, p. 1140](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1140)

Theorem 115.1 concerns one vacuum on one sequence of bare lattices. We follow this choice from the tuning of the gauge coupling through the reconstruction of the fields and the measurements that distinguish their vacuum. Proof of Theorem 115.1. Choose the provisional reference inverse coupling high enough to exceed the prescribed lower bound throughout the tuning interval. Start with the gauge and matter lattices of Section 116, with three copies of each color representation on the matter lattice. The local projection and the comparison of phases fix one occupied state at every allowed microscopic gauge field. The numerator with local matrix insertions and the denominator with the identity use the same pair of fermion states and the same gauge weight. The exact integration rule (119.3) applies to both at every coarser resolution. When a coefficient or an insertion uses a repair of the gauge links, the repair used in that integration is shared by all its factors.

For the two-point measurement, fix a sufficiently late normalization stage and the two spacelike-separated regions and smearing functions of Proposition 139.5. Its bound holds for the three cyclic generation transitions in each of the two color representations, in both the Euclidean and Wightman matrices. The lattice matrix converges to the Euclidean matrix and satisfies the same strict lower bound on all sufficiently fine observing meshes. At each such mesh the unique product of the selected raw marginals on the link pair and the eligible fermion words gives zero on every connected entry by Lemma 139.3. Proposition 139.8 includes the curvature channel in the lower bound for both the Euclidean and spacelike measurements. The generation-diagonal measurement uses the current and gauge pseudoscalar identified in Proposition 139.9. Proposition 139.10 supplies a sign and a common margin for the Euclidean and real-time correlations, uniform over the stated smearings in the two regions. Thus the two-point and three-point measurements and the translation identity all hold in one vacuum, with the running coupling measured on its defining history. □

### 141. From the Wilson lattice to continuum fields

[November, p. 1143](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1143)

A continuum measurement requires a prescription for inserting the same field on lattices of different spacings. In the three theories considered here, the block integration that changes the action also transfers the insertions. Fixing their normalization at a physical length then allows us to compare measurements as the cutoff is removed. What survives this comparison depends on the theory. In pure Yang–Mills theory we can resolve a product of nearby fields by measurements made outside it. With dynamical fermions we can also ask how correlations of color singlets reveal the masses, handedness and interactions of the underlying matter.

For the pure gauge theory, tuning the Wilson coupling fixes the kinetic coefficient at the reference length. Each admitted period has a continuum limit along the prescribed ultraviolet sequence, and a common subsequence of periods gives the infinite-volume correlations (Theorem 4.2). At each finite engineering weight, the lattice equations of motion give relations among gauge-invariant fields. Short-distance comparisons with reflected products of free Maxwell curvatures distinguish the independent fields that remain. The resulting field space survives in every vacuum phase. Reflection positivity and the flux identities for the stress tensor give a local relativistic theory in each phase, with a unique invariant vacuum there. The choice of infinite-volume subsequence and of phase can still matter.

Proposition 108.3 gives sufficient conditions for transferring the axial identities to ordinary Wilson pion insertions.
