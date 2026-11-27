# The Wilson lattice and continuum fields · working abridgment v8

November supplies the common sections. Selected October sections record variant statements, and each chiral construction is identified by edition. Section numbers refer to the original. The links identify the source PDFs. The final paper gives a continuous exposition and typeset equations.

## The question and the construction

### 1. Introduction

[November, p. 4](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=4)

Part V relates these predictions to the perturbative calculations conventionally used in Yang–

### 2. Classical and quantum Yang–Mills

[November, p. 8](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=8)

For correlation functions of separated elementary field insertions, the leading “tree-level” connected contribution is finite. However, higher-order Feynman diagrams include loops of Gaussian two-point functions, or propagators, connecting different interaction vertices. When two interaction points approach one another, the propagators joining them and their derivatives become singular. Integrating over arbitrarily small separations can therefore produce an ultraviolet divergence.

### 3. Objects and conventions

[November, p. 14](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=14)

We specify how the cutoff fields are normalized and what their continuum correlations must satisfy. These conventions fix the meaning of the existence theorem, from the finite Wilson measure to the fields in a vacuum representation.

### 4. Main theorem

[November, p. 22](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=22)

The main theorem identifies the continuum fields obtained from the Wilson cutoff measures. We first specify the lattice spacings and the running coupling along the chosen trajectory. The reconstruction criterion can then use those data as hypotheses independently of the existence theorem.

Theorem 4.2 (Euclidean Wilson construction). For the compact group and faithful unitary representation fixed above, there exist Wilson trajectory data and local cylinder fields with the following properties.

### 5. Euclidean reconstruction criterion

[November, p. 24](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=24)

Continuous rotations can be recovered from local information about the Euclidean hierarchy. We first state the three groups of hypotheses that imply rotation covariance. We then give the additional hypotheses needed to reconstruct the relativistic theory from the Wilson correlations.

## I. The Euclidean measure and its continuum limit

### 6. Overview of Part I

[November, p. 29](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=29)

We begin by building the family of lattice theories from which the continuum Yang–Mills fields will eventually emerge. At any fixed lattice spacing, the Wilson model defines a probability measure in a finite box with periodic boundary conditions, and its plaquette action discretizes the classical Yang–Mills action. The challenge is to relate Wilson models at progressively finer spacings, adjusting the bare coupling while keeping their physics at a fixed reference scale under control.

### 7. The block kernel and the admissible Wilson density

[November, p. 36](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=36)

We construct a predictor for each coarse bond from nearby fine parallel transports. Where the block rule samples a frame or path, the prediction also depends on that choice. The normalized kernel gives the conditional law of the coarse links about these predictions. Integrating over the fine field then gives the coarse marginal of the represented Wilson measure. To take another step we need to know which regular and large-field terms this integration generates. The one-step theorem specifies their coefficients and bounds. The following sections construct the linear and stationary data it requires, and Section 16.1 uses the theorem to choose the scales.

### 8. Wilson linear data and exterior lifts

[November, p. 47](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=47)

A block map sums over fine sites within a coarse cell. Its adjoint therefore depends on how we normalize the cell Fourier transform and the cochain inner products. We fix both conventions here for the rest of the linear construction.

### 9. Stationary coefficients and the kinetic term

[November, p. 75](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=75)

Lemma 9.2 and Cauchy’s estimate bound the fixed cubic and quartic derivatives of the bond map.

### 10. Local energy and Gaussian integration

[November, p. 109](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=109)

The Gaussian construction requires a spectral gap, exponential decay of matrix entries, and controlled dependence on V . We state those estimates using one distance and one convention for derivatives.

### 11. Exact regrouping of the density step

[November, p. 133](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=133)

To prove Theorem 7.1 we must express the blocked density in the same form as the input, with improved local bounds. This takes two connected expansions. In each sector selected by the actual cutoff fields, overlapping local factors form connected components that we can integrate separately.

### 12. Uniform gas estimates

[November, p. 148](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=148)

The component representation in Lemma 11.1 becomes useful once the sum over all local factors is absolutely convergent. We assign each optional factor a summable weight, including the derivatives required for regular output terms. The resulting component bounds let us take the connected logarithm and restore the hard exclusions.

### 13. Contraction of the inherited regular interaction

[November, p. 160](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=160)

On a small support the sum over fine anchors consumes most of the gain from blocking. We need L^{−5} for each anchored singleton, because L^{4} fine anchors project to one output anchor and the contraction requires the remaining L^{−1}. We separate the fluctuation about the Gaussian mean from the deterministic linear response. In that response the normalization of E_{i} cancels the lowest Taylor terms.

### 14. Low-order coefficients of the bulk logarithm

[November, p. 166](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=166)

An ideal Gaussian calculation identifies the low-order coefficients against which we compare the actual integral. Cuts and local windows introduce errors. We bound these errors and use periodic Fourier tests to recover the summed translation kernel. Each local term keeps its own indicator up to the coefficient comparison that specifically requires summing without the indicators.

### 15. Conversion to local curvature terms

[November, p. 180](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=180)

Theorem 7.1.

### 16. Initializing and scheduling the Wilson vacuum trajectory

[November, p. 190](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=190)

At the finest level the measure has the Wilson action. We must put it in the represented form required by the vacuum step and then keep it in that class at each blocking. The cutoff level N can fall at any smoothing index J_{N} reached by the schedule. Initialization therefore uses the constants fixed before L and the delay assigned to that index.

### 17. Fixed-period ultraviolet convergence

[November, p. 197](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=197)

Fix the physical period and let the ultraviolet cutoff recede. The free metric converges on a complex momentum strip. For the interaction, convergence also requires control of the coupling calibrated at the coarse end of the recursion. We give a criterion combining this calibration with contraction of the interaction data, then extend it to normalized singleton and mixed sources to obtain convergence of correlations from convergence of the represented data. The preceding sections supply the linear estimates. For the nonlinear conditions stated here, Section 19 verifies the vacuum estimates, and Section 23.4 completes the source estimates using Part II.

### 18. Convergence of the linear and stationary data

[November, p. 204](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=204)

We apply the convergence criterion first to the prescribed linear and stationary data. The assumptions below isolate the bounds needed for that application. Theorems 8.1 and 9.1 supply them, and Section 9.5 gives the estimates that distinguish the different input coefficients.

### 19. Complex coupling bounds and the full ultraviolet limit

[November, p. 210](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=210)

To apply the ultraviolet criterion we still need the vacuum inputs of Assumptions 18.1 and 18.3 for the Wilson trajectory in Corollary 18.5. Part II establishes the source inputs, and Section 23.4 completes the correlation-function argument. The vacuum estimates require disks of complex inverse coupling. We obtain them from the absolute component bounds in the proof of Theorem 7.1, using the decay reserved on each support. Bounds and continuity for the real measure alone do not control these disks.

## II. Renormalized observables and correlations

### 20. Overview of Part II

[November, p. 218](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=218)

After taking the cutoff limit at fixed period, we let the period tend to infinity. Uniform local bounds give compactness for each finite collection of labels and tests. Diagonal extraction selects one subsequence of periods for all the correlations, giving a single hierarchy S. Multilinearity, reality, permutation symmetry, reflection positivity, and the unit all pass to this hierarchy. The infinite-volume fields are thus defined together before a vacuum phase is chosen.

### 21. Local cylinders and transfer of one source

[November, p. 220](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=220)

A fine-lattice observable enters the same conditional integral as the vacuum density in the Wilson trajectory of Part I. What we need to track is how the integral changes the observable. At each scale we extract its finitely many curvature-polynomial coordinates and retain the remainder, whose low-order jet vanishes. This decomposition lets us prescribe the field at a fixed reference scale and later compare products at separated points.

### 22. Exact reference normalization and joint source propagation

[November, p. 245](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=245)

To prescribe a field at a fixed reference level, we must choose a cutoff cylinder whose exact transfer has the desired curvature-polynomial coordinates there. The remainder travels with those coordinates. Bounding it in a cone makes the coordinate map invertible. The same construction lets us compare another insertion with a normalized one. When their coordinates match at a chosen terminal level, their signed difference decays toward coarser scales. Joint source estimates extend this comparison to expectations with other insertions present.

### 23. Product grouping, reflection bounds, and limits

[November, p. 255](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=255)

As blocking brings nearby insertions together, the short-distance comparison requires their product to become a single source. We group the selected factors and any counterterm in the exact source representation. Reflection positivity then converts estimates for whole replicated arrays into local bounds on correlations, from which we can take limits at separated configurations.

### 24. Free curvature kernels for the weak Wilson comparison

[November, p. 271](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=271)

The weak comparison requires the free curvature kernel in the normalization of Part I, for a fixed finite configuration and all its reflected copies. In one flat step the fine covariance splits into the fluctuation at fixed coarse field and the contribution lifted from the coarse lattice. We identify these parts first, then compare the full kernel at separated points with the continuum Maxwell kernel.

### 25. The weak comparison sequence

[November, p. 277](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=277)

We compare a fixed finite family of normalized Wilson observables with free curvature by following a further stretch of the same Euclidean construction at short distances. The stretch begins at a deep level k, with step j corresponding to level k − j. At k we remove the physical factors a_{k}^{D_{s}} and calibrate the finite curvature-jet coordinates. We then lower the threshold used to represent the density. An exact compensating identity preserves both the Wilson law and its represented normalization at this starting level. Each subsequent block kernel pushes the unnormalized density forward at the specified coupling, without further physical L^{D_{s}} factors on the markers. It is on this smaller-threshold representation that we obtain estimates for comparison with the free field.

### 26. Source comparison in one reflection cell

[November, p. 294](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=294)

Lemma 26.1 requires a comparison under one conditional law for all participating fluctuations and shared tags. First bound the residual terms. The principal terms can then be placed on a common good set in the complete density, where their guarded moments can be compared with the formal Wick recursion. Equation (26.8) gives the conditional coefficient for this comparison.

### 27. Free endpoints and corrected cutoff products

[November, p. 303](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=303)

At level h the lattice has n sites, one for each reflected copy in (23.9). Compare the full corrected numerator and its vacuum denominator by estimating their integrals separately. Only four global link integrals remain. Their contribution to the bound disappears after the nth root in the admitted volume limit.

### 28. Local fields detected by separated correlations

[November, p. 313](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=313)

Lemma 23.2.

### 29. Finite-cutoff field coordinates and derivative bounds

[November, p. 318](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=318)

The generic point limits required a gap in each coordinate projection. The full-sequence convergence theorem and the finite-cutoff derivative estimates now give uniform convergence at every mutually separated configuration, including those with projection ties. We work at fixed period with the original Wilson law, before choosing a character.

### 30. The local field quotient and differential system

[November, p. 327](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=327)

An equation cylinder is exactly null by Haar integration by parts, but its matched reference coordinates come from a finite-cutoff comparison. We must identify what happens to these coordinates in the limiting hierarchy of separated correlations. The comparison below shows that they account for the entire null space and allows differentiation to descend to local field classes.

### 31. The conserved stress tensor

[November, p. 331](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=331)

Apply (30.2) at weights four and five to these finite ℌ-types modulo the scalar tensor. The weak maps preserve the unit and the dimensions, and the rescaled physical divergence matrix converges to the displayed rank-two matrix. It is therefore surjective at sufficiently deep k. The exact physical divergence has the same rank, since rescaling by the nonzero r_{k} preserves rank. Its kernel modulo scalars consequently has dimension one.

### 32. Local stress fluxes

[November, p. 332](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=332)

The local flux maps are now available for the reconstruction below, where total-charge normalization, continuous rotations, and vacuum selection are established. The local flux and rank arguments concern separated kernels; they do not establish contact identities or agreement with a Hamiltonian regularization.

### 33. Bounded approximation on a fixed grid

[November, p. 336](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=336)

Proof.

### 34. Holomorphic dependence on the coarse coupling

[November, p. 340](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=340)

To vary the coarse inverse coupling, first fix the blocking prescription from the hatted sequence with initial value β̄. This fixes the block lengths, masks, profile shapes, thresholds, tag rules, stationary path coefficients, and rules for combining coefficients. Use the same field reference coordinates, reference levels, and literal placement conventions throughout. As the target b = β_{0} varies, the exact output couplings and interactions vary with it. Each normalized block penalty uses its actual current coupling. We use the support, path, and common-label conventions of Theorem 19.1, allowing additional finite stage delays and a larger initial target.

## III. Relativistic reconstruction

### 35. Overview of Part III

[November, p. 347](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=347)

Part II constructed local fields through their Euclidean correlations. We now seek a Hilbert space on which these fields transform covariantly under translations and Lorentz transformations, commute at spacelike separation, and evolve unitarily with nonnegative energy. Selecting a vacuum must preserve every nonzero local field in the Euclidean construction.

### 36. Local stress identities and the rotation theorem

[November, p. 349](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=349)

The Wilson hierarchy has signed coordinate permutations and reflection positivity in the coordinate hyperplanes. We seek a local criterion under which these discrete symmetries extend to continuous rotations. The extra information comes from the fluxes of a conserved stress tensor and a finite collection of short-distance comparisons with free Maxwell fields.

### 37. Comparison between coordinate axes

[November, p. 354](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=354)

The weighted bound for M̃_{ℓ} makes the first term at most C_{K}e^{−1}u^{−2}𝔮_{b}^{−K} for arbitrary fixed K.

### 38. The gain from stress conservation

[November, p. 359](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=359)

Comparing different time axes bounds the shear components of the stress. For the diagonal time component we need a stronger estimate. Conservation holds away from a collision, so in momentum space it leaves a polynomial ambiguity. Once we subtract its linear contact term, every remaining term has degree at least three. Those powers of momentum, together with positivity of a differentiated spectral response, give the stronger bound.

### 39. Ward identities on a coordinate line

[November, p. 362](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=362)

It remains to show that a large shell carries no angular flux when the insertions lie on a coordinate line. In momentum space we send the two frequencies in the rotation plane to zero at the same rate, with the other frequencies tending to zero faster. The stress estimates bound all but one mixed shear term. That term cancels exactly.

### 40. Finite detection in the free Wick system

[November, p. 366](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=366)

To identify the interacting Ward maps we must know which maps the free Ward identities leave undetermined. A fixed finite family of invariant fields detects every free polynomial field. This reduces the kernel calculation at arbitrary weight to an explicit calculation at weights four and five. We work in the free spaces W_{≤d}^{0} of Hypothesis 5.1, using their real forms and complexifying when convenient. We may compute contractions with colored linear jets before restricting to color invariants.

### 41. From collinear identities to Euclidean covariance

[November, p. 372](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=372)

We return to the interacting hierarchy S of Hypothesis 5.1. The free tests first identify its translation flux. The collinear angular identities imply a spectral cone bound for vectors created by a single insertion. This bound gives the local analyticity needed to extend the identities away from the line. Only after that extension do we derive the Lie algebra relations and integrate the rotation action.

### 42. From reflection cells to bounded slab operators

[November, p. 376](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=376)

Repeated reflections bound a product of insertions by one-cell quantities, independently of how many cells carry reflected copies. We apply this chessboard inequality and the centered single-field bound of Hypothesis 5.4 to the Euclidean-covariant hierarchy S supplied by Theorem 36.1. For each fixed label family, including the transforms and derivatives required below, these bounds may hold only eventually in the ordered mesh and period limits at every sufficiently fine allowed fixed cell side. Their constants may depend on the family, but the normalized one-cell bound is independent of the number of reflected cells. The grid and corrected-detector hypotheses will enter the reflection and phase arguments. Write T for the normalized tensorial stress and ρ for the orthogonal O(4) label action.

### 43. Reflection invariance of the ground algebra

[November, p. 380](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=380)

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

### 46. Locality and field realization

[November, p. 386](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=386)

Theorem 46.1 (No exceptional characters). For every α ∈ 𝔛, the reflection and boundary Hilbert spaces have a one-dimensional ground space. In particular,

```text
(46.2)                              ker H_{α} = ℂΩ_{α}     (α ∈ 𝔛).
```

The isometry J_{α} is onto. The translation-invariant subspace of ℋ_{α}^{M} is ℂΩ_{α}^{M}.

### 47. Proof of the reconstruction criterion

[November, p. 399](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=399)

Corollary 46.2 gives weak irreducibility, and Proposition 46.4 gives the local real-time stress action. These inputs belong to one cutoff family with common labels, compatible aligned generic arrays, and the stated fixed-scale coefficient and point limits. This proves the continuum conclusions of the criterion. The running coupling and exact reference normalization are supplied by the Wilson application. □

### 48. Assembly on one Wilson construction

[November, p. 400](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=400)

Lemma 33.1, include one approximation estimate for each label; the chessboard inequality then treats arbitrary fixed cluster polynomials.

Lemma 16.2, including fixed-depth continuity through the preceding steps, produces the cutoff measures and the stated running inverse coupling. Lemma 22.2 gives the normalized primary insertions at every included weight, with their exact unit coordinate and placed reference readout. The reflection bounds of §23.2 give (23.10)–(23.12).

## IV. The operator product expansion

### 49. Overview of Part IV

[November, p. 405](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=405)

The diagrams still require normalization conditions for the coupling and the fields. We impose these by prescribing a finite collection of correlations at separated positions at a reference scale. An interaction test fixes the coupling, while the remaining tests fix the normalization and mixing of the fields. Their linearizations in the free theory are nondegenerate, so the conditions can be solved near weak coupling.

### 50. Common OPE coefficients across character phases

[November, p. 408](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=408)

Theorem 30.1.

### 51. Gaussian covariance estimates for the OPE comparison

[November, p. 411](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=411)

The comparison with perturbation theory requires lattice-to-continuum errors smaller than every fixed power of the running coupling. At the intermediate observation mesh, inverse-distance estimates alone need not provide that accuracy. We obtain it by collapsing complete Gaussian diagrams to the bare Wilson lattice and estimating the resulting Fourier kernels. Both the Gaussian comparison and the first-order normalization of the physical coupling use these kernel bounds.

### 52. The Gaussian report at arbitrary fixed horizons

[November, p. 418](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=418)

We extend the Gaussian comparison to arbitrary fixed input and output horizons, including test-function derivatives, and control the residual down to the soft stop. Normal ordering and field mixing already matter at order zero. We therefore construct the change of coordinates to continuum Wick jets and identify the separated Gaussian OPE coefficients, with error smaller than every fixed power of the running coupling.

The actual-to-formal comparison and the conversion to a physical perturbative scheme are separate arguments, assembled in Theorem 71.1. The result proved in this section supplies only the stated Gaussian comparison.

### 53. First-order continuum normalization

[November, p. 437](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=437)

We compare the first-order Wilson amplitudes with a continuum position-space subtraction prescription. This calculation fixes the leading normalization of the physical coupling in Section 60. The theorem states its hypotheses on the lattice data and on-shell locality. The coupling calculation in that section and Theorem 71.1 verify these hypotheses for the normalized diagram arrays. We allow arbitrary fixed finite lists of separated gauge-invariant fields, with optional joint smooth smearing. At this order, the comparison concerns vacuum correlations, or identity output.

### 54. A separated first-order interaction detector

[November, p. 448](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=448)

We compute a separated three-point amplitude whose first-order coefficient is nonzero and is unchanged by first-order redefinitions of the free field basis. This provides the coupling normalization in Section 60. A distant probe in the continuum calculation shows that a nonzero smooth test can be chosen on a fixed compact set of separated configurations. No large-distance limit of the interacting theory is required.

### 55. Nondegenerate position-normalization conditions in the free limit

[November, p. 452](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=452)

This makes the position conditions compatible across the filtration. This argument does not supply correlations with such formal starting terms from the Wilson construction, or eliminate coupling reparameterizations; these remain separate problems.

### 56. Unconditioning the scalar formal reports with an infrared regulator

[November, p. 457](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=457)

The comparison with conventional lattice perturbation theory first requires control of infrared modes. Repeated zero-momentum two-point subgraphs can make individual unsoftened diagrams infrared divergent. Even the powers contributed by lattice tadpoles need not obey continuum infrared power counting term by term. A valid comparison must preserve the relevant gauge cancellations and resummations. On a finite torus it must also account for harmonic gluon modes. We use a finite orbifold infrared regulator that preserves gauge and signed-coordinate transformations, has no harmonic one-forms, and can be removed when comparing normalized, separated source diagrams with the bulk conditional prescription. This section compares formal coefficients; Sections 62–71 provide the comparison with the exact Wilson hierarchy.

### 57. Stable formal single-mark estimates

[November, p. 470](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=470)

We prove the single-mark formal estimates assumed in Section 56, together with a matching lemma that supplies its residual condition (56.17). The argument uses the bulk formal vacuum, coupling and quadratic bounds stated there. Its conclusions control the one-mark coefficient graph used in the comparison. Strengthen the pre-block constants and the structural caps ℒ for the finite demands of this proof.

### 58. Comparison of formal field spaces on one regulator

[November, p. 475](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=475)

We compare two formal field constructions on the same regulator and fix their relative normalization by separated position tests. The inputs are Theorem 55.1 and the estimates of Sections 56–57. Equation and test-derivative directions must be removed before field mixing is estimated. Within a fixed engineering grade, orthogonalization alone need not fix the orientation of the field basis.

### 59. Bulk perturbative supplies and fixed-order UV tail control

[November, p. 482](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=482)

We prove quantitative ultraviolet convergence of the formal bulk coefficients used in Sections 56– 58. The rate is needed when the finite top cutoff depends on the reporting scale. This concerns coefficients of the specified cover operations; it does not interchange the actual Yang–Mills continuum limit with coupling derivatives. The quadratic inputs remain those of Parts I–III and Section 52.

### 60. A position scheme and continuity in the measuring scale in perturbation theory

[November, p. 491](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=491)

From the limiting auxiliary array G^{∗} of Remark 59.3, solve (58.7) coefficientwise and reexpress in its own g_{X}, defined above, which is a well-defined power series inversion by (60.1). Denote the resulting limiting array by 𝐆^{X}. At the finite Wilson PT regulators along the corresponding spacings (fixed odd block factor L with constant admissible smoothing), we may calculate this limit using the following X-space scheme: (1) use the top Feynman rules of Section 56 (gauge, action, and invariant-operator stencil vertices, including link measure and gauge determinant, normalized by the common vacuum integral) at top spacings L^{−n}, with the compatible even period and center averaging as in Remark 59.3;

### 61. Extraction using far Euclidean probes

[November, p. 498](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=498)

We extend the formal comparison from correlation functions to positive output horizons. First we make an engineering-grade homogeneous, mass-independent change of scheme. We then use distant Euclidean probes to recover the output coefficients and compare the moving-schedule reports with those coefficients. The hypotheses remain those of the preceding formal results.

### 62. Canonical projections after re-expression of marked densities

[November, p. 508](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=508)

We now compare actual marked densities with their perturbative representations. This requires a projection that survives the exact re-expression operations used in higher-order Taylor comparisons. Such operations can enlarge supports, move indicators together with their companions, sum aligned paths, or replace invariant tensors by fresh path completions. They preserve the evaluated density but need not preserve its original labelled vector. A contraction estimate on labelled representatives therefore cannot be applied directly to a difference that is small only after re-expression. The wrapping rule in the canonical projection of Section 3.3 creates a related issue at finite period. We resolve these representation questions by defining a projection on the density germ and proving the corresponding graph and contraction estimates.

### 63. Re-expressing marked densities for the local comparison

[November, p. 512](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=512)

We prove the local estimates needed to compare represented marked densities with their formal expansions to every fixed order. The inputs are the component estimates of Part I, together with the source estimates of Part II. We first control exact changes of masks and supports, then render the analytic coefficient packets as real densities, and finally compare a single step and iterate its unmarked part. This supplies the representation estimates used in Sections 64–71.

We now iterate the local comparison on the actual

### 64. Propagation of the actual-to-formal comparison

[November, p. 531](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=531)

We propagate the signed discrepancies in the actual-to-formal comparison, using the exact changes of representation from Section 63. The local and one-step estimates of that section are hypotheses here. The proof first compares one-mark graphs, then carries product sources to capture, and finally uses replication estimates to identify their limiting physical fields. Work on sufficiently advanced tail levels for a fixed finite perturbative request, registering all needed norms before the block and coupling choices.

### 65. Ultraviolet asymptotics on fixed physical fields

[November, p. 545](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=545)

We now interpret the position-scheme comparison on fixed physical field labels. We need to control the growth of field normalization from a fixed reference scale to the ultraviolet. An arbitrary exp(o(s_{m})) loss in this transport could overwhelm an error bounded only by powers of the running coupling. We must also identify the physical rotations and stress; Gram positivity of position data alone does not determine them. We prove these statements assuming that the continuum and RG hypotheses of Parts I–III and the represented physical product comparison described above (in particular (64.9) with its perturbative comparison on the filtration pivots) are all in force. Section 71 verifies these inputs for the Wilson hierarchy. Use smooth separated test functions at positive separations unless specified; normalization scales are positive real length inverses tending to infinity. For convenience write O(g^{∞}) in an asymptotic comparison to mean a function/discrepancy smaller than every prescribed coupling power eventually (not a uniform statement in the number of powers); when comparing a family to a formal series to all orders, the analogous notation will mean its full asymptotic expansion, with any finite number of additional powers supplied on computing additional terms. We use real filtration-compatible changes of frame throughout, fixing the unit.

### 66. The leading trace coefficient

[November, p. 555](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=555)

The gauge trace anomaly relates the stress trace to the renormalized gauge action density with a coefficient determined by the beta function, as derived by Nielsen and by Collins, Duncan and Joglekar [40, 41]. We calculate the leading trace coefficient of the translation-normalized stress in the prescribed scheme. This coefficient tests the coupling and stress normalizations together.

### 67. Point kernels from tested asymptotic predictions

[November, p. 565](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=565)

The preceding perturbative comparisons use smooth position tests. As a smooth test approaches a delta function, its derivative norms grow. The tested error bound alone therefore need not pass to point kernels. We instead combine the tested expansions with analyticity of the exact Euclidean hierarchy. The argument retains fixed perturbative orders and does not require pointwise cutoff fields at coordinate-plane ties.

### 68. The nonperturbative separated OPE from the Wilson construction

[November, p. 569](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=569)

The exact source, fusion and detector estimates give the nonperturbative product bound (50.2). This section proves that bound directly from the Wilson construction, without a high-order analytic expansion of the reclosed densities. A finite-scale matched primary may depend on the exterior comparison. We keep the detector list fixed while allowing the auxiliary match to vary with the additional exteriors. Applying the fixed detectors to the unselected product gives a common prescription for the physical coefficients. The auxiliary matches bound its error for the allowed exteriors.

Theorem 68.1. On these data there is the exact separated, fixed-truncation OPE (50.3)–(50.4) in the same physical filtration through any finite output degree, valid simultaneously in the unselected hierarchy and all its character phases.

This proves the filtered matching bound on these data.

### 69. Exact spatial comparison for the perturbative interface

[November, p. 573](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=573)

The spatial argument in Sections 64 and 64.3 identifies the exact RG report with the intrinsic physical OPE and controls its error after applying the physical inverses. The proof uses the exact source and replicated-array estimates. It does not assume an all-order density re-expression. Section 70 combines this spatial estimate with the additional analytic and formal inputs needed for the perturbative comparison.

Proposition 69.1 (One Wilson hierarchy for the matching comparison). Fix the strengthened Wilson schedule, the cutoff laws (3.1), and the cylinders (3.5). At each field degree retain the ordered reference coordinates of §3.2 and §3.3; the label (d, v) always inserts the literal cylinder O^{N}(v; x) with those coordinates. For every strictly increasing sequence (R_{j}) from the admitted list of periods there is a single subsequence (R_{j_{k}}) for the unselected hierarchy and the auxiliary limits used in the correlation and OPE comparisons. Along this subsequence the fixed-period kernels converge to the unselected correlations uniformly on every compact set of mutually distinct points in (ℝ^{4})^{n}, for each finite field tuple of length n. If the full fixed-period limits of the tested Wilson moments already converge along (R_{j}), their limiting values are precisely the unselected correlations on this refinement.

Theorem 69.2 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

Therefore those decaying envelopes are permitted in the complete mixed continuation to u, with only the adjacent ratio L_{i}^{γ} and the finite conversions discussed above. At u use the denominator and full cell replication estimate as for the field proof, including the physical a_{b}^{h} per discrepancy after capture.

### 69. Exact spatial comparison for the perturbative interface

[October, p. 570](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=570)

Theorem 69.1 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

### 70. All-order comparison of exact and formal correlations

[November, p. 585](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=585)

Fröb, J. Holland and S. Hollands derived all-order bounds and gauge Ward identities for perturbative Euclidean Yang–Mills correlations with composite insertions [42]. We now bound the difference between the exact Wilson correlations and the perturbative expansion at each fixed order. The comparison must control the supports and normalization of the marked density in both calculations. Parts I–III supply the exact Wilson estimates. The preceding sections supply the formal estimates on their stated domains. The comparison retains the full represented density through every change of labels and supports.

### 71. The position-scheme comparison

[November, p. 593](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=593)

Theorem 71.1 (UV comparison in a position scheme). (1) These perturbative prescriptions converge to each fixed order on the separated Euclidean tests. In particular the prescription for Wilson coefficients gives a PT OPE on those tests, with the power-log dilation law (61.11) and tested PT correlation errors of order r^{h+1−n} times powers of 1 + | log r| when truncating at output h with total input engineering weight n. The running convention gives β_{X}(g) = −11C_{A}g^{3}/(48π^{2}) + O(g^{4}), b̌(g) = O(g^{2}), with b̌ grade preserving. All coefficients at these horizons are defined by the diagram prescription, the specified finite field, normalization and flow operations and limits, not using the actual separated Wilson correlation kernels.

### 71. The position-scheme comparison

[October, p. 588](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=588)

Nonsingularity requires the signed continuum comparison to agree with the triangle calculation. The harmonic Taylor subtraction and the lattice equation used around (53.16) act on a finite-dimensional local test. Their sign can therefore be checked at this order without assuming a quantum action principle at all loop orders. The lattice shell powers at (53.9) indeed gain at least the scaled shell radius after subtracting through the mark’s weight; an open Taylor remainder in a potential leg suffices even if attaching through a curl on that leg by using one more difference in its remainder bound. The only large remaining local differences are the (53.17) terms on invariant on-shell polynomial inputs, and these are retained on the lattice stencils (53.18) with errors multi-plied by O(a^{n+1−n′}), then detected on free tests with a bounded inverse on the variations off the infinitesimal kernel as in the proof of Theorem 53.1.

### 72. Local bounds for smoothed field insertions

[November, p. 609](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=609)

Proof. The general cell estimate would incur the ϵ loss in 23.2 even at the scale of the insertion.

### 73. Finite nested operator products and their position-scheme comparison

[November, p. 615](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=615)

Proof. First keep the small ratios of Theorem 73.1 and remove the upper bound on exterior distances.

### 74. A two-field contact extension in the position comparison

[November, p. 628](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=628)

The deep tail. On the remaining tail λ < g_{s}^{B_{0}}, a comparison at a common coupling is unnecessary.

### 75. Offset realization and simultaneous signed replacement

[November, p. 633](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=633)

Absorb the last term. This proves the asserted uniform estimates. The same argument works from any other fixed-depth origin reference at or deeper than m_{H} by finitely transferring its coordinates with both 22.2 bounds.

### 76. A field-local extension across multiple collision strata

[November, p. 638](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=638)

Epstein and Glaser developed the recursive extension of perturbative time-ordered products to coincident points [45]. Using the simultaneous signed estimate of Section 75, we extend the exact

### 77. Polylogarithmic strengthening through multiple fusions

[November, p. 645](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=645)

These logarithmic bounds are the exact OPE and correlation estimates used in the multiple-contact PT comparison of Section 90. That comparison also requires the longer-interval and shrinking-separation estimates proved next.

## V. Comparison with conventional perturbation theory

### 78. Overview of Part V

[November, p. 655](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=655)

Part IV fixes the perturbative coupling and field normalizations by prescribing correlations at separated points. This choice lets us compare perturbation theory directly with the Wilson construction. For comparison with conventional Yang–Mills calculations, we need to express the same predictions in a scheme defined by subtraction of ultraviolet divergences.

We can identify the OPE coefficients by coupling their output field to separated exterior insertions.

### 79. Minimal subtraction in lattice spacing and the leading logarithms

[November, p. 657](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=657)

The proof requires an integrated variational identity at every fixed order. We establish the inner- and outer-region estimates explicitly, so the dilation argument does not assume a separate gauge-fixed infrared matching theorem or unspecified contact subtractions.

### 80. From the position scheme to dimensional minimal subtraction

[November, p. 679](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=679)

Theorem 71.1 identifies the exact ultraviolet expansion with perturbative Wilson diagrams normalized in position space. Section 79 expresses those diagrams in terms of subtractions in the lattice spacing. To compare with the conventional continuum calculation, we now pass to dimensional regularization and modified minimal subtraction, denoted \overline{MS}.

### 81. The master equation under Gaussian integration

[November, p. 679](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=679)

The counterterms used in comparing the regulators must respect gauge symmetry. We express that constraint by the Batalin–Vilkovisky (BV) master equation [48] and show how Gaussian integration carries it from one scale to the next. It will restrict the counterterms in Section 83. For this argument the infrared cutoff stays fixed. Sections 85 and 86 treat the continuum and quotient limits, including the constant ghost modes on the quotient.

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

### 84. Gauge identities and the implementation of counterterms

[November, p. 696](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=696)

Lemma 83.2 determines which Taylor coefficients must be matched. We still have to realize them by changes compatible with lattice gauge symmetry. The local cohomology calculation leaves a change of gauge coupling, changes of the invariant operator insertions, and canonical transformations of the auxiliary variables. Theorem 84.1 implements these changes on the lattice with no mass parameter.

### 85. Separated continuum correlations and infrared removal

[November, p. 701](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=701)

Our comparison with \overline{MS} at separated points subtracts the ultraviolet poles with the infrared regulator in place. Conventional dimensional regularization integrates over the full momentum or Schwinger parameter range, separating infrared and ultraviolet contributions when required and allowing scaleless vacuum integrals to be set to zero. For the separated physical correlations considered here, the two orders of limits agree. We may take the full propagator limit in the dimensionally continued Feynman integrals before specializing to four dimensions, without a finite infrared adjustment. We use the Gaussian/Schwinger definition of dimensionally continued integrals, always continuing the short

### 86. Removal of the inversion-quotient regulator

[November, p. 709](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=709)

Equation (86.3) so far used the transformed exponent including unphysical local terms. We show that for the quotient scalar readings one can use the physical inputs themselves before those canonical transformations, to the required accuracy. Two mechanisms will be useful because the integrated quotient propagator leaves global ghost modes. First combine the unmarked canonical transformations as one linear change (over the formal algebra) on A, c separately with inverse-transpose change on their antifields, plus unmarked constants in the exponent; call the two color intertwiners T_{A}, T_{c} here, with leading term identity. We can move these transformations to the start after all physical-input adjustments, then apply only canonical generators carrying positive source degree: indeed conjugating any of our source generators by these same linear transformations retains its form and costs, and the bracket and BV Laplacian commute with the substitution, so this reordering (discarding vacuum constants) follows directly from (84.2). The resulting source generators have no unmarked component and still have only local stencils, even in this order (higher-source contacts again immaterial). At every intervening state of the source-generator flows the unmarked part is now the final unmarked one, in particular with the bulk and singularity-rooted bounds just proved.

### 87. Finite scheme conversion and the physical operator product

[November, p. 715](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=715)

We can now match the continuum prescription to the position scheme of Theorem 71.1. The regulator comparison so far has used only perturbative diagrams. The position conditions fix one change of coupling and compatible changes of field basis. Testing against separated exterior fields then identifies the physical OPE. Only in the last step do we invoke Theorem 71.1 to relate that perturbative comparison to the constructed theory.

The reference, the position measurements, and the conversion (f, Z) now depend only on the gauge group and its fixed conventions. The remaining step is to identify which measured correlation and which fused field on the Wilson hierarchy have these expansions.

### 88. Transmission across longer close-scale intervals

[November, p. 725](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=725)

We give details of the proof, since iterating just the rough positive-tree costs used before for the close window would not suffice.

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

### 91. Analytic short-distance comparisons on the relativistic side

[November, p. 745](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=745)

We extend the Euclidean short-distance comparisons of Theorem 71.1 to ordered Wightman functions in the domains specified below. Continuation requires a bound uniform at short distances. The general bound for a tempered distribution could lose inverse powers of physical r, exceeding the precision of the perturbative remainder. A sharper short-slab estimate gives polynomial costs in the logarithm of the scale and permits the continuation. We use Theorem 71.1, Proposition 67.2, the continuum results of Part III, and the represented-density comparison of Sections 62–64, with their stated hypotheses. We may admit further finite requirements and delays as in those proofs.

### 92. Leading boundary spectral predictions and an interaction test

[November, p. 749](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=749)

Proposition 92.1. On these systems: (1) In the measuring frames, the two-point Wightman functions on positions in units of μ^{−1} converge to the free curvature Wick predictions, as tempered distributions (including mixed and tensor components).

### 93. Excluding realization even by nonpolynomial local fields of the free system

[November, p. 754](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=754)

For a massive free scalar field in four dimensions, Epstein characterized the tempered fields in its Borchers class as finite Wick polynomials in the field and its derivatives [57]. The trace asymptotic also excludes a realization by nonpolynomial local fields in the free Maxwell system. We require only translation covariance and the relative-locality identity on vacuum matrix elements stated below, not a common word domain or joint temperance with all the charged free fields. This strengthens

### 94. Completion of the construction

[November, p. 758](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=758)

Proof of Theorem 4.2. We choose one Wilson family on which the finite requirements of all five parts hold simultaneously, and then assemble their conclusions.

Proposition 93.1 excludes the stated realizations in the free Maxwell observable system under its vacuum, translation, and locality requirements. The analytic real-time comparisons follow from

## VI. Massive six-flavor QCD

### 95. Overview of Part VI

[November, p. 760](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=760)

QCD couples quarks in the fundamental representation of SU(3) to an octet of gluons [18]. Part VI extends the Euclidean construction to this theory using Wilson’s plaquette gauge action [5] and six Wilson Dirac fields. At each scale, integrating the quark fluctuations modifies the Dirac operator and produces a determinant that contributes to the gauge interaction. The bare masses must also be adjusted as the lattice is refined. We therefore need to control the gauge and fermion variables together through the renormalization group (RG) flow.

### 96. Massive QCD with six unequal quark masses

[November, p. 764](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=764)

Lemma 98.3 sums the fermion determinant contributions along the trajectory. Combining its endpoint bounds with the pure-gauge estimate and the scale schedule gives the uniform limit in (V-flow). A running estimate with a fixed tolerance on a different family would not imply this limit.

### 96. Massive QCD with six unequal quark masses

[October, p. 751](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=751)

Theorem 96.1 (Massive QCD in the calibrated axial scheme). For sufficiently weak nonzero reference coupling there is a sequence of six-flavor Wilson theories and a choice of vacuum with the following properties. Their normalized local gauge-invariant correlations have a common continuum, infinite-volume limit. In a selected vacuum component the limiting hierarchy contains mesons and odd baryon fields. It reconstructs a graded local relativistic theory on ℝ^{1,3} with positive energy and a unique invariant vacuum. In the reference-scale field normalization of Sections 104 and 108, six off-diagonal axial measurements give six strictly positive, pairwise unequal quark masses. The separated stress measurements of Section 109 distinguish this theory from independent gauge and quark sectors. The bare masses on the selected sequence are themselves nondegenerate.

### 97. Lattice conventions and the finite theory

[November, p. 766](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=766)

The gauge constructions and estimates of Parts I–III enter with their stated hypotheses. We establish the additional estimates needed for the fermion variables and their joint integration with the gauge field before applying the continuum and reconstruction arguments. This section fixes the lattice geometry, the finite Wilson–fermion functional, and the exact RG transfer used throughout

### 98. Fermion kernels and the running coupling

[November, p. 772](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=772)

The fermion RG calculation uses a comparison Dirac operator adapted to the same sequence of blockings as the gauge field. We evaluate the comparison operator at zero mass and retain the masses in the actual density as separate running parameters. We add the first two curvature corrections to the operator and a quadratic correction to the gauge action, and show that these terms can be carried through the changing scale schedule. A determinant calculation then controls their accumulated contribution to the gauge coupling. All color factors use the normalization of Section 7.1.

### 99. Density transfer with fermion insertions

[November, p. 784](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=784)

We first integrate the fermions at one step and separate localized matrix terms from exponentially small tails. This preserves the exact products and scalar normalization. The subsequent gauge integration uses the same gauge field for all flavors. The proof therefore needs bounds on their joint integral.

### 100. Local terms generated by the fermion integral

[November, p. 798](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=798)

Continuation of the proof of Lemma 99.1. We now estimate the terms in the regular logarithm that contain no incoming E or K factor. Even on a fixed regular output indicator, some contributing sectors contain exceptional factors. Each such sector still uses the estimate attached to its exceptional factor. The first two cumulants in Section 14 supply the gauge calculation. We identify the additional fermion terms in that calculation and bound the remainder.

### 101. Local Taylor coordinates under the renormalization group

[November, p. 802](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=802)

Every other term fits the error. This proves the required bounds for those higher derivative orders.

### 102. Choosing the common-mass reference trajectory

[November, p. 808](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=808)

The preceding projection estimates give

### 103. Separating the bare mass parameters

[November, p. 813](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=813)

We perturb the six bare masses in one direction that breaks every nontrivial permutation symmetry among the flavors. We control the perturbation on a complex disk and propagate it through the RG steps of the common-mass reference trajectory of Section 102, retaining all indicators and weighted support bounds. At each comparison the step geometry and the reference representation are fixed. The positivity argument for distinct masses will not use permutation symmetry of the perturbed theory, and the contributing vacuum sectors may vary with the masses.

### 104. Local fields and transmission of observable products

[November, p. 823](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=823)

We now apply the numerical cone and discrepancy iterations of Section 22.1 to the coordinate and signed-remainder estimates just proved for graded singletons. These iterations control the remainder relative to the nonunit coordinates and compare an insertion with a normalized lattice field having the same terminal coordinates. We use only the iterations of the inequalities in Lemmas 22.2 and 22.3. The graded singleton estimates proved here supply their input.

### 105. Separated correlations and exact field relations

[November, p. 835](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=835)

The lattice estimates still carry a factor exponential in the volume, even for a single local insertion. Reflection positivity lets us distribute this factor over many copies of the insertion and obtain uniform bounds at separated points. We use those bounds to take one common spacetime limit. Exact integration-by-parts identities in the same regulated integral will then give an upper bound on the number of independent continuum fields.

### 106. Comparison with free Wick correlations at short distances

[November, p. 841](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=841)

The intermediate polynomials can now be used to choose comparison bases for the already constructed lattice fields. Point and averaged transport have different matching rules. We therefore match the same polynomial separately in the two conventions.

### 107. Physical field spaces and their derivatives

[November, p. 856](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=856)

A field tested through one engineering weight must represent the same observable when more jets are admitted. The identity of the field slots gives inclusions from W_{D} to W_{D′} whenever D′ > D. A position derivative can be identified by the same procedure after raising the weight by one, and therefore takes values in W_{D+1}.

### 108. PCAC determination of the selected unequal masses

[November, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=863)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. Bochicchio and collaborators analyzed the axial Ward identity and the subtractions required by the Wilson term [69]. We first derive the identity with our choice of fields. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. An equal-weight fit to one axial coefficient for each of the fifteen unordered flavor pairs determines the six renormalized quark masses of Theorem 96.1 at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

### 108. PCAC determination of the selected unequal masses

[October, p. 848](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=848)

Proposition 108.1 (The selected masses in the calibrated hierarchy). For the hierarchy constructed above, the masses defined by (108.13) are finite, strictly positive, and pairwise distinct. They obey m_{a}^{ren} = ũ_{0,a} + o_{L}(r_{0}^{M}). The currents in (108.11), together with finite positive changes of the scalar and pseudoscalar units, satisfy all the separated axial mass-sum and vector mass-difference identities on this same hierarchy.

### 109. Momentum balance with reduced flavor symmetry

[November, p. 878](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=878)

In the free theory the gauge field and each flavor carry a separately conserved stress. In QCD the divergence of the quark stress is related to the color force, as expressed by Tanaka in hadronic matrix elements [72]. Caracciolo and collaborators used Ward identities to normalize the lattice stress tensor [32]. Dalla Brida, Giusti and Pepe formulated normalization conditions for its gluon and quark contributions in lattice QCD [73]. To determine which stresses are conserved in our coupled theory, we compute the rank of divergence on physical tensors. Its kernel singles out one conserved line modulo the identity. Section 110 determines the relative gluon and quark weights of that line at short distances. Here divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same continuum hierarchy.

To measure momentum exchange we need equation insertions whose coefficients distinguish the gauge and individual flavor contributions. We introduce them by finite changes of variables on the whole density. Their summed identities are then exact for the functionals just constructed. A separate local calculation will resolve the leading gauge and flavor coefficients.

### 109. Momentum balance with reduced flavor symmetry

[October, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=863)

In the free theory the gauge field and each flavor carry a separately conserved stress. To see whether that separation persists in the coupled theory, we compute the rank of divergence on physical tensors and identify the resulting conserved stress direction. Divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same vacuum.

### 110. Charge maps at a puncture

[November, p. 895](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=895)

As in Section 104, require exact coverage of all exceptional sites in each new support for these assembly operations, while retaining every earlier indicator and bound. A component with any recorded exceptional site has the form of an exceptional K entry. If none are recorded, use the indicator that the entire component is regular; the original coverage and separation conditions require this indicator. Disjoint selections of these components with the same coverage reproduce the full extracted polynomial. In particular, λ^{2} = 0 enforces incompatibility between components that use the two distinct presentations of the same tile, whether the c alternative is present or absent. The map preserves parity, and the even stress marker introduces no additional permutation sign when the pair coefficient is extracted.

### 111. No outer torque and exact rotations

[November, p. 904](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=904)

Theorem 111.2 (Rotation in the same hierarchy). With the normalization in (110.6), P = D on all physical fields. The maps S_{Ω} represent the rotation Lie algebra and integrate to the proper Spin rotation representation, agreeing with the given lifted signed-coordinate actions and with the indicated Pin extension for improper actions. The smooth separated kernels are fully Euclidean covariant with this spin convention. The stress T is an ordinary tensor under this covariance. The current and scalar families used in (108.11) obey their indicated vector and scalar covariance laws.

### 112. Selecting a vacuum without losing local fields

[November, p. 913](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=913)

Extend linearly to finite combinations. The operator is independent of sufficiently large d, and the adjoint and placement identities give

```text
X_{A}^{∗}X_{B} = M_{(ΘA)B}.
```

Character evaluation preserves the positivity of this operator Gram matrix. Each character therefore gives a reflection-positive hierarchy on the stipulated strict separated positive-time tests, even if the original discrete reflection moves that character.

### 113. Relativistic reconstruction with fermionic fields

[November, p. 918](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=918)

The Osterwalder–Schrader reconstruction framework includes fields of arbitrary spin [2, 3]. Our input is one hierarchy of joint, local Schwinger functions on ℝ^{4}, including even mesons and gauge fields and odd baryons. It has the separated bounds of Section 105, graded reflection positivity, the proper Euclidean rotation laws of Theorem 111.2, and the slab bounds of Lemma 112.1. These properties concern products in the same state. Continuum Ward measurements on a fixed torus, even at every sufficiently large period, supply only part of this input.

### 114. Assembly of the massive QCD theory

[November, p. 921](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=921)

We now make the common choices in Theorem 96.1. For each cutoff there is one set of bare couplings and one normalized six-flavor Wilson expectation. We use that expectation for all products of the calibrated fields, including the axial currents, pseudoscalars and stresses. The pressure bounds and insertion estimates give one common limit of these correlations. In that limit the fifteen axial ratios determine the masses, and the rank of stress divergence detects the exchange of momentum.

Theorem 96.1 in the reference-scale axial scheme.

## VII. Chiral SU(5) · October

### 115. Overview of Part VII

[October, p. 906](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=906)

Consider an SU(5) gauge field coupled to left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with either one or three generations and no Higgs field. These are the fermion representations of one Standard Model generation in the usual SU(5) assignment. All generations couple to the same gauge field. For each choice of their number we construct a four-dimensional continuum theory of local gauge-invariant observables. Two predictions of the microscopic theory are visible in its vacuum correlations. An oriented three-current correlation detects which chirality we put on the lattice. The separate gauge and matter stresses have nonzero divergences. Their two-point functions measure the exchange of energy and momentum and give a physical definition of the running coupling.

### 116. Formulation with a mixed ultraviolet lattice

[October, p. 908](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=908)

Their role ends with the integration. The comparison with Wick fields involves only the physical matter content, which contains neither a scalar multiplet nor any auxiliary species.

### 117. Fermion representations, pairing, and anomaly tests

[October, p. 913](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=913)

Lemma 117.2 (Properties of the pairing). The matrices M(x) depend smoothly on x, are symmetric and unitary with determinant one, and are equivariant under G × 𝒟 through M(gx) = E(g)M(x)E(g)^{t}, including the generation action in E. They are real under simultaneous conjugation. Maps from spheres of dimension at most five into 𝕏 extend to balls, and their M-images therefore extend through pairings of the same kind.

### 118. Ultraviolet regulator and local kernel estimates

[October, p. 915](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=915)

Lemma 118.1 (Uniform spectral gap of the Wilson kernel). There are c, C > 0 such that, under a sufficiently small restriction on plaquettes alone, c ≤ |H_{W}| ≤ C independently of the periods. The same assertion holds when the shifts traverse one link rather than two.

### 119. Locally sampled pairing fields and determinant-line orientation

[October, p. 918](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=918)

Lemma 119.1. Choose B sufficiently large and then the admissibility bound sufficiently small. All bounds are uniform in the periods. Use the same assignment rule under translation and between periods, so every term is a function only of its actual face data and the fixed grid choices. The contribution assigned to a plane fixed by reflection across that plane may be chosen separately real.

### 120. Layer regulator, reflection positivity, and Fock representation

[October, p. 925](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=925)

In independent excitation coordinates, therefore, integrate the singlet Grassmann variables against a quadratic exponential with skew matrix −W̄^{−1}, divided by the Pfaffian of that matrix.

### 121. The quadratic gauge system under repeated blocking

[October, p. 934](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=934)

Blocking the nonlinear gauge field requires a quadratic reference problem whose coefficients stay local after arbitrarily many steps. The stationary potentials, their curvatures, and the comparison of fine and coarse energies must each gain specified powers of L in a single step. To distinguish these powers from constants depending on the block size, some estimates must be uniform before L is chosen.

### 122. A predictor for arbitrary links and the stationary gauge expansion

[October, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=941)

Lemma 121.3, with the last variable dependent by

```text
z_{t+1} = (∏_{j=1}^{t} z_{j})^{−1}.
```

### 123. Transferring the wedge and its excitations

[October, p. 948](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=948)

After fixing the scalar transition coefficient, ordinary

### 124. Reference fields for the unrestricted RG step

[October, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=956)

The fermion projection and occupied-state section are defined on gauge fields satisfying a curvature cap, while the RG step integrates the noise over the full link group. We therefore need a measurable rule assigning a capped reference to every field, and a local comparison between two capped references that need not lie in the same sector. In both operations, the support includes every random or auxiliary choice used in evaluation.

### 125. An unnormalized bound for one RG step

[October, p. 963](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=963)

Lemma 122.1 bounds those multiplicities by C_{J}, and likewise bounds the noise multiplicities. Chords below the two indicated thresholds use row bounds and contribute at most C_{L}t^{2} per row, with C_{L} now allowed to depend on W_{s}. The absolute matrix row bounds and (125.12) give the same bound for Z^{m}.

### 126. Taylor coefficients without indicators

[October, p. 996](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=996)

For the deterministic part of the regular data, we compute Taylor coefficients in the coarse links using the stationary fine field. The calculation also uses the Hessian in Haar tangent coordinates and the phase-fixed Fock transfer with its input graph. The output includes a Slater graph with two open ends. Here we omit the support indicators. The integrated-step estimate below justifies this Taylor replacement with the actual indicators restored.

### 127. Inheritance of the regular remainder

[October, p. 1001](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1001)

Proposition 125.1 bounds one step, but iteration requires an estimate that decreases the remainder carried in from the preceding scale. We separate this inherited contribution from the deterministic

### 128. Recovery of deterministic terms from the integrals

[October, p. 1008](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1008)

Proposition 127.1 controls the propagated fine-lattice remainder. Even with that remainder set to zero, integration produces new regular terms. We must identify their low coefficients with the deterministic kernels and kinetic shift already calculated, and bound what remains.

### 129. Cumulative kinetic shifts

[October, p. 1016](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1016)

Proposition 126.2, which gives the stated comparison with s_{C′}. The following mass limit is taken only after this passage to the cover.

### 130. Closing the RG iteration

[October, p. 1024](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1024)

For iteration we must return the unmarked density (125.4) to the bounds (125.8) and (127.1) and to the two normalization conditions of Section 127. This requires normalizing the fermion fields in the output representation and applying the coupling shift to the entire clipped gauge action. Both operations use regular terms evaluated with their actual indicators. To choose the bare coupling by continuity, we combine the deterministic shift of Proposition 129.1 with bounds on all remaining contributions. Propositions 131.1 and 131.2 will use the resulting coupling ranges and estimates.

### 131. Bounds for the partition function at the stopping scale

[October, p. 1034](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1034)

The weight is complex, so an upper bound on the inserted integral alone cannot control a normalized correlation. We first obtain a lower bound on reference cubes. Microscopic reflection positivity then extends the less precise pressure bounds needed on rectangles. Both arguments use the stopped representation of the same density, with its actual cap data, projection length, and scalar convention. Write 𝒱 for the number of gauge sites at the stopping scale and v_{c} = v/𝒱 for the scalar extracted per site. We impose (130.7) and keep the mesh conventions. In particular, a bare cube of gauge side n has spin side n/2.

### 132. Markers and finite local coordinates

[October, p. 1041](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1041)

To follow one local operator through blocking, we attach a marker to it and test its regular coefficient on finite jets with ordinary-spin and gauge slots. By a column we mean the resulting finite coordinates, including the unit, together with the lists of regular and forced remainders. At a fixed reference level we will prescribe the coordinates of a column originating at an arbitrarily fine cutoff. This requires two bounds on each transfer, one for the error in the coordinates and one for contraction of the zeroth-order remainder. Proposition 132.2 supplies them for (134.1) and Lemma 134.1.

### 133. Exact marked systems on the trajectory

[October, p. 1051](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1051)

Lemma 125.10 therefore preserves the entire marked list; its singleton restrictions are exactly those of Proposition 132.2. For the resulting mixed coefficients at ρ_{s}^{∗}, the available bounds include cover reserves. Even a bound C_{L}(M_{i}p_{i})^{q} with the same divisor convention is sufficient for the next step.

### 134. Normalizing fields and bounding separated correlations

[October, p. 1055](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1055)

The field labels must have the same meaning across cutoffs and in products of different lengths. We first match each lattice insertion at the reference scale, then use reflected arrays to bound the resulting normalized correlations uniformly in volume.

### 135. Field coordinates for the short-distance comparison

[October, p. 1059](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1059)

At each observation scale we take linear combinations of the lattice fields normalized at the reference scale of Section 134. We evaluate their products with the same regulator and partition function used to construct the separated correlations. Free Wick contractions enter through a polynomial approximation on a smaller small-field domain. The configurations outside that domain remain in the exact integral and are estimated with the exceptional terms. When a polynomial subtraction is made in a tile calculation, the same subtraction must be included in the physical product.

### 136. Weak polynomial bounds on the actual regulator

[October, p. 1067](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1067)

The field calibration fixes the local polynomials to be compared with free contractions. To turn that comparison into a correlation estimate we need bounds through the stopping scale, with the original partition function in the denominator.

### 137. Short-distance correlations and independent local fields

[October, p. 1074](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1074)

The replica bounds (136.10) concern the actual lattice operators. The type A calculation, however, puts them on the observation lattice, whereas the continuum test sums use the finer microscopic grid. We must move the insertions between these grids before comparing the resulting distributions with free fields.

### 138. Exact equations and the number of local fields

[October, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1078)

Fix a finite system of local fields from Section 134, possibly including several integer upper bounds on engineering weight. Use its separated distributions first at each admitted fixed period and then in infinite volume, in the prescribed order. At each weight bound D, identify a vector of reference labels with zero when inserting it against every separated word from the system gives zero after all positional smearings. This includes the one-point test with no spectator. The resulting space is the physical field quotient.

The stress and Ward identities require distributional position derivatives of the observable fields. Within the available engineering weights we represent these derivatives by matching actual lattice differences to the normalized fields, then testing the identity on separated configurations.

### 139. Tensor and vector fields for the stress-exchange test

[October, p. 1084](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1084)

Free gauge and fermion stresses are separately conserved. To test whether the coupled fields exchange momentum, we compare the divergences of symmetric tensors with their free values and resolve the terms of order g. This comparison requires all tensors with the prescribed symmetries, as well as all vector fields that can occur in their divergences.

### 140. First-order control of tensor and vector fields

[October, p. 1087](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1087)

Lemma 139.1. The curvature and spin factors therefore give exactly L^{−D}, canceling the engineering rescaling. The extra vector (140.5) has the same identity on its force test, while its scalar contraction vanishes by color.

### 141. Exact equations at an intermediate RG scale

[October, p. 1096](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1096)

Choose an index j in (140.1), with j −i sufficiently large as specified below. At this intermediate scale we introduce the vector equation operations of Lemma 139.1 directly into the current density. Their matches to the physical fields must have errors smaller than the coupling at the observation scale.

The current density can contain terms defined by hard field tests. A finite link shift can act on the whole density without differentiating such terms. We use this shift for the gauge equation, with a guard that keeps the relevant links on the allowed branches.

Lemma 125.10, with a sufficiently small marker radius u_{j}^{B_{∗}}. The unmarked K norm is exponentially small in p_{j}^{2} by Proposition 130.1 and the preceding actual steps. In the one-insertion calculation, every exceptional term from Proposition 141.1 contains an old unmarked K. It therefore retains this stronger bound, even when its estimate includes υ_{j}. Restoring the indicator and marker weights still leaves these terms within (141.4).

### 142. Comparing equation operations with physical fields

[October, p. 1105](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1105)

The identities just obtained hold for equation operations on a blocked density. To see their consequences in physical correlations, we must match those operations to normalized vector fields with an error smaller than the order-g force signal. A second matching argument identifies a centered lattice divergence of the tensor fields with their distributional divergence in the continuum.

### 143. The divergence matrix

[October, p. 1108](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1108)

The physical field comparisons resolve the exact equation operations. We must now follow the low-order divergence coefficients from j to i without losing a term of order g, the size of the force to be detected. A transfer law for the relevant coefficients supplies that precision. The Gram estimates then allow us to read the divergence matrix in the physical quotient.

### 144. Fusion estimates and local stress-tensor actions

[October, p. 1114](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1114)

Conservation away from coincident insertions leaves open how the stress tensor acts on a local field. We measure that action by integrating its flux in an annulus around the insertion. For the translation and rotation identities, the result must again be a field in the specified physical quotient. We prove this by approximating a product of two nearby insertions by a normalized field, even when both are placed on a much finer microscopic lattice. The same estimate will identify the action on the finite weight systems.

### 145. Stress normalization and angular algebra

[October, p. 1121](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1121)

Proposition 137.2 gives the joint free limit in these finite systems. Means converge by the same estimates when centering is used.

### 146. Continuous Euclidean symmetry from the stress tensor

[October, p. 1128](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1128)

The spectral estimates constrain the flux through the stress autocorrelation at small period frequencies. Conservation controls its divergence there, up to a term supported where the two stress insertions coincide. We first remove the corresponding local term.

### 147. Vacuum selection and retention of local fields

[October, p. 1134](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1134)

Write S for the 𝒲_{4} hierarchy of Propositions 145.1 and 146.1, together with the spacetime derivatives constructed there. It contains every fixed separated product in this system. Take y = x^{4} as time. Let R_{g} be the proper rotation action on labels, Θ the full time reflection, and J its antilinear label part. For a rotation g in a time-space plane, acting on both positions and labels, Θg = g^{−1}Θ.

### 148. Relativistic local observables

[October, p. 1142](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1142)

On a component with a unique vacuum the ordered Euclidean fields can be continued to real time. The even fields must act in a common positive Hilbert space, and the field distinctions already detected by separated Euclidean tests must persist under continuation.

### 149. Common parameters

[October, p. 1144](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1144)

Proof of Theorem 116.1. For each stated generation count, all estimates must hold on one regulator and one trajectory. In particular, the accuracy needed in the growing observation windows must follow from a single choice of L for all later probes.

## VII. Chiral SU(5) · November

### 115. Overview of Part VII

[November, p. 923](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=923)

Consider an SU(5) gauge field coupled to three generations of left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with no Higgs field. These are the Georgi–Glashow SU(5) representations for the fermions of one Standard Model generation [20]. Wang and Wen proposed a lattice realization of these fifteen Weyl components per generation using a gapped mirror boundary [74]. Here all three generations couple to the same gauge field. We construct a four-dimensional continuum theory of local gauge-invariant observables. Three-point functions of currents that change generation distinguish the left-handed spin contraction from the right-handed one in each color representation. To see the gauge and matter fields interact, we measure a current in one region and a gauge-invariant pseudoscalar quadratic in the curvature in another. We find an open set of spacelike pairs on which their connected correlation is bounded away from zero. Along the same lattice sequence, screening by the fermions reduces the leading coefficient of the fitted inverse squared coupling from 55/3 to 43/3 over long ultraviolet intervals.

### 116. The lattice theory with three chiral generations

[November, p. 926](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=926)

Lemma 116.1 (Color and generation indices). The two color representations are irreducible and inequivalent. Their sum, with any generation multiplicities, admits no invariant complex bilinear mass form. In each representation the adjoint occurs once in the space of endomorphisms. An adjoint-valued bilinear containing one conjugated fermion can mix generation indices within either color representation.

The spectral gap controls the norm of the occupied projection.

### 117. Fixing the phase of the chiral determinant

[November, p. 933](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=933)

Local frames and their measure. A frame a assigns a unit vector of the fundamental ℂ^{5} to every gauge site. Write ‖∇_{U}a‖_{∞} = max_{z,μ}‖U_{μ}(z)a(z +μ̂)−a(z)‖. The phase construction requires many frames with small ‖∇_{U}a‖_{∞} for the same U. It also requires paths between frames on which the paired Fock vectors remain nonzero. We give the same auxiliary unit vectors two roles. They define a probability measure on frames, and they provide common endpoints for the comparison paths. The bounds below depend on the maximum plaquette deviation ϵ in operator norm, in the fundamental and matter representations. The plaquette restriction on the gauge links ensures both bounds after reducing the bare threshold, since both representations are Lipschitz on the compact group.

### 118. Lattice measurements and the exact change of resolution

[November, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=941)

Lemma 118.1 (Finite insertion algebra). Two even insertions in this algebra commute, including when their site supports intersect. Gauge-invariant insertions are well defined under independent changes of gauge frame at the sites of the torus.

### 119. The effective density after one lattice integration

[November, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=956)

Lemma 118.5 shows that the filled bra pairs this integral to the fine vacuum reading, since the kernel is normalized in the coarse links. The same operation on a marked integrand is used below for local insertions.

### 120. One-step stability of the coupled effective density

[November, p. 975](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=975)

The absolute sum (119.23) controls locality, but treats a marginal change in the kinetic terms as an error. To obtain the stronger estimate at the next scale we extract these terms before paying for the remainder. The gauge test measures the scalar response to a transverse color wave. Choose the common positive frequency q ≤ e^{−L} on the periodic gauge mesh and the antiperiodic fermion mesh of the coarse box, and put

```text
(120.1)       A_{q}(u, μ) = δ_{μ1} (sin(qu_{0}))/q X_{0},     G_{q}(E) = 1/(|Λ_{g}|) d^{2}/(dt^{2}) Re [∑_{o,X} E_{o,X}(e^{tA_{q}})]_{∅}|_{t=0}.
```

Here X_{0} is the fixed nonzero color direction of the transverse kinetic test, |Λ_{g}| counts gauge sites, and the subscript ∅ selects the coefficient without fermion legs. At the identity every regular indicator is one on an open neighborhood, so the formula gives the derivative of the scalar coefficient of the regular exponent.

### 121. The fermion contribution to the gauge kinetic term

[November, p. 985](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=985)

The coefficient of the logarithm can be computed at each finite resolution. Write q = π/n_{s}, and vary the external momentum qe_{a} while keeping the gauge polarization along axis 1. The longitudinal cosine and sine waves (a = 1) are infinitesimal periodic gauge transformations of the trivial field.

### 122. A common sequence of cutoffs and volumes

[November, p. 989](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=989)

A finite theory has two adjustable lengths, the spacing and the period. We first fix the period and choose a bare coupling for which all the integrations down to the reference spacing can be performed. We then select larger periods and finer cutoffs on which the same local measurements converge. The choice must also preserve the operation that carries an observable from one resolution to the next. Convergence of the expectation of each observable alone would give little information about products of observables carried through several such steps.

### 123. A lower bound for the partition function

[November, p. 994](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=994)

The chiral overlap gives the integrand a phase. A bound on the integral of its absolute value therefore does not suffice to normalize a correlation function. The following estimate permits division by the complex partition function on the finite histories that reach the continuum. Write Z_{s}^{ik} for the partition function at resolution s, u_{s}^{ik} for the field-independent constant in its effective exponent, and V_{s}^{i} for the number of gauge sites.

### 124. Lattice measurements at fixed period and in infinite volume

[November, p. 1003](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1003)

Their uniform limits therefore agree. Passing to the union handles any two supports for the same insertion. Finite transfer is gauge covariant, and gauge transformations act isometrically on the operator norm. Passing their covariance identity to the uniform limit shows that T_{s} carries gauge singlets to gauge singlets.

### 125. Reflection positivity of the continuum limit

[November, p. 1007](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1007)

After the auxiliary history has reached the ordinary RG regime, most of the remaining steps use a common prescription. Their contraction suppresses the difference between the two theories fast enough to survive normalization in a growing box.

### 126. Transporting local insertions through the lattice integrations

[November, p. 1022](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1022)

Taylor matrix intertwines the same actions. A tagged exceptional component uses its transported minimum-priority site away from priority ties, a set of full tag measure. The coefficient of z_{i}z_{j} on the right differentiates the same fine integral twice. Its common fluctuation terms are essential to a product measurement.

### 127. Inserting a local observable into the effective density

[November, p. 1040](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1040)

A local representative of the Taylor coefficients is an operator on the fermion Fock space. At an intermediate resolution the state on which it acts already contains interactions. We now express the product of the operator and this state in the same form as the density (118.10). This identifies the source to which the transport estimates apply.

### 128. Lattice estimates for products of insertions

[November, p. 1047](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1047)

The preceding estimates determine the normalization of one insertion. To identify its value in a vacuum component we need a different estimate, on arbitrarily many copies in a large box. We first make this estimate on the actual finite-volume functional E_{s}^{ik} of (118.10). All the factors in its argument are measured at the same resolution s. The two indices i, k still describe the volume and the starting cutoff of that history.

### 129. Local fields and their lattice measurements

[November, p. 1059](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1059)

The subtractions preserve support. The last identity specifies the input that recovers the ordinary stencil for a prescribed symbol w.

### 130. Independent fields and their normalization

[November, p. 1063](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1063)

The stress-tensor Ward identity will use a three-point function integrated over configurations where one coordinate orders the points.

### 131. The total stress tensor

[November, p. 1075](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1075)

In the free ultraviolet theory the gauge field and the two matter representations have separately conserved stress tensors. Any linear combination is conserved, although only one combination translates all three sectors by the same distance. We shall fix this normalization inside the interacting

### 132. Conserved tensors and their normalization

[November, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1078)

The representation π makes it possible to count fields that a proposed partial translation would leave fixed. If any sector were missed, there would be more symmetric tensors made from the missed sectors than vectors available for their divergences. At least one such tensor would then be conserved, which is incompatible with the action of the left unit on conserved tensors.

### 133. Infrared stress estimates and rotation covariance

[November, p. 1089](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1089)

The local stress identity evaluates the angular flux near an insertion. For a rotation of an entire correlation function we will have to estimate the same flux arbitrarily far from every insertion.

### 134. Selecting a vacuum for the local fields

[November, p. 1105](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1105)

Reflection positivity gives a Hamiltonian, but its zero-energy space may have dimension greater than one. The lattice limit gives correlations averaged over its vacuum components. The rotation and translation Ward identities have been established for this average. We need a component in which those identities hold and the measurements of chirality and interaction can both be made. The field words considered here have labels in 𝒰_{4}, the calibrated gauge-invariant fields through engineering dimension four, including the unit.

### 135. Analytic continuation of the vacuum correlations

[November, p. 1113](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1113)

The bound holds at all real positions and times. The proof uses these estimates for each fixed field list and requires no bound uniform in the list length. Only the auxiliary imaginary gaps of the continuum function will tend to zero below.

### 136. Local relativistic fields and the vacuum

[November, p. 1117](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1117)

The boundary values W_{n} specify the vacuum expectations of the ordered field products. To represent them by operators, one needs positivity for the boundary words. For this purpose it is important that the continuation began with transfer operators in the selected component. We can take the limit of vectors there, before forming the Hilbert space generated by the Wightman fields.

### 137. Measuring the selected vacuum on the bare lattices

[November, p. 1120](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1120)

Fix the same character ξ as in the reconstruction, and use the chosen time axis in the decomposition (134.1). To measure E_{ξ,s} for a gauge-invariant test, insert a detector in the far future and its reflected partner in the far past. The detector pair and the intervening observables are evaluated with the same finite action that gives the unselected expectations E_{s}.

### 138. Handedness in the three-point function

[November, p. 1122](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1122)

A test for the matter content leaves open whether the local gauge observables themselves have nonconstant correlations. For this purpose it is useful to exhibit one field whose finite representatives involve only links. The construction of a basis of dimension-four fields allows mixing between curvature and matter. Identifying a free comparison label as a curvature polynomial alone would leave this point undecided.

### 139. A mixed correlation at spacelike separation

[November, p. 1126](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1126)

We compare the measured correlation of two gauge-invariant, point-split bilinears with the value obtained by factoring the link and fermion expectations before contracting their color indices. In each region we can choose three cyclic generation transitions in each color representation. On the observing lattice the product of the prescribed marginals gives zero for all the pairs. In the selected vacuum the Hermitian part of their connected matrix is strictly positive in every complex direction, including at a fixed spacelike separation in the reconstructed theory.

Lemma 139.2 (Local representatives of the flavor transitions). At each sufficiently late short-distance normalization stage, all six normalized fields, their reflected fields, and their common proper lattice rotations admit lattice representatives with the following properties.

Proposition 139.8 (Seven independent channels at spacelike separation). At every sufficiently late normalization stage, the regions and tests in Proposition 139.5 can be chosen so that its positive lower bound holds for a seventh field on each side, Q_{curv,f}. With all seven insertions, the connected Euclidean and Wightman matrices satisfy

```text
(139.14)              Re(v^{†}Cv) > d‖v‖_{∞}^{2}     (0 ≠ v ∈ ℂ^{7},  C = C^{E} or C^{M})
```

for some d > 0. The connected lattice measurements converge to C^{E}. Each of the two families of seven insertions gives seven linearly independent positive-energy vectors in the selected vacuum representation.

### 140. The continuum theory and its lattice origin

[November, p. 1140](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1140)

Theorem 115.1 concerns one vacuum on one sequence of bare lattices. We follow this choice from the tuning of the gauge coupling through the reconstruction of the fields and the measurements that distinguish their vacuum. Proof of Theorem 115.1. Choose the provisional reference inverse coupling high enough to exceed the prescribed lower bound throughout the tuning interval. Start with the gauge and matter lattices of Section 116, with three copies of each color representation on the matter lattice. The local projection and the comparison of phases fix one occupied state at every allowed microscopic gauge field. The numerator with local matrix insertions and the denominator with the identity use the same pair of fermion states and the same gauge weight. The exact integration rule (119.3) applies to both at every coarser resolution. When a coefficient or an insertion uses a repair of the gauge links, the repair used in that integration is shared by all its factors.

### 141. From the Wilson lattice to continuum fields

[November, p. 1143](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1143)

Proposition 108.3 gives sufficient conditions for transferring the axial identities to ordinary Wilson pion insertions.
