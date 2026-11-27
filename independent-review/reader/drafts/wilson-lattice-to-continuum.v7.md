# The Wilson lattice and continuum fields · working abridgment v7

November supplies the common sections. Selected October sections record variant statements, and each chiral construction is identified by edition. Section numbers refer to the original. The links identify the source PDFs. The final paper gives a continuous exposition and typeset equations.

## The question and the construction

### 1. Introduction

[November, p. 4](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=4)

With the continuum correlation functions in hand, the next step is to show that the resulting theory has the structural properties expected of a relativistic quantum field theory. Its observables should act on a Hilbert space with a positive inner product, and time evolution should be unitary with nonnegative energy. The theory should respect spacetime translations and Lorentz transformations, and observables in spacelike-separated regions should commute. We also require a unique translation-invariant vacuum in the chosen phase, and local observables that create states distinct from that vacuum.

Part V relates these predictions to the perturbative calculations conventionally used in Yang–

### 2. Classical and quantum Yang–Mills

[November, p. 8](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=8)

For correlation functions of separated elementary field insertions, the leading “tree-level” connected contribution is finite. However, higher-order Feynman diagrams include loops of Gaussian two-point functions, or propagators, connecting different interaction vertices. When two interaction points approach one another, the propagators joining them and their derivatives become singular. Integrating over arbitrarily small separations can therefore produce an ultraviolet divergence.

### 3. Objects and conventions

[November, p. 14](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=14)

We specify how the cutoff fields are normalized and what their continuum correlations must satisfy. These conventions fix the meaning of the existence theorem, from the finite Wilson measure to the fields in a vacuum representation.

The discrete lattice symmetries fix the adjoint on the cutoff fields. We express their action in reference coordinates and use that adjoint to formulate reflection positivity for the limiting correlations.

The same analytic function gives the Euclidean correlations at ordered imaginary times and the tempered Minkowski distributions at its real boundary. Positivity of the boundary distributions then gives the Hilbert space on which the local fields act.

### 4. Main theorem

[November, p. 22](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=22)

The main theorem identifies the continuum fields obtained from the Wilson cutoff measures. We first specify the lattice spacings and the running coupling along the chosen trajectory. The reconstruction criterion can then use those data as hypotheses independently of the existence theorem.

Theorem 4.2 (Euclidean Wilson construction). For the compact group and faithful unitary representation fixed above, there exist Wilson trajectory data and local cylinder fields with the following properties.

Parts I and II construct the Wilson family and its renormalized correlations, including the full ultraviolet limit at fixed period. Part III reconstructs the relativistic theory and proves vacuum uniqueness in every character phase. Part IV constructs the OPE, treats nested products and contact extensions, and compares the coefficients in a position-space scheme. Part V relates this scheme to conventional subtraction prescriptions and derives the further perturbative and real-time consequences. In Section 94 the proof chooses one schedule meeting these finite requirements simultaneously. The continuum reconstruction it uses has the following general form.

### 5. Euclidean reconstruction criterion

[November, p. 24](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=24)

Continuous rotations can be recovered from local information about the Euclidean hierarchy. We first state the three groups of hypotheses that imply rotation covariance. We then give the additional hypotheses needed to reconstruct the relativistic theory from the Wilson correlations.

## I. The Euclidean measure and its continuum limit

### 6. Overview of Part I

[November, p. 29](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=29)

We begin by building the family of lattice theories from which the continuum Yang–Mills fields will eventually emerge. At any fixed lattice spacing, the Wilson model defines a probability measure in a finite box with periodic boundary conditions, and its plaquette action discretizes the classical Yang–Mills action. The challenge is to relate Wilson models at progressively finer spacings, adjusting the bare coupling while keeping their physics at a fixed reference scale under control.

The choice of lattice spacings follows the order of choices in the stability estimate. For any fixed number of link derivatives and any prescribed rate of spatial decay, we fix the required local prescriptions and analytic widths, then choose the spacing ratio large enough to suppress the inherited remainder. At that fixed ratio, sufficiently weak coupling controls the new interactions. The comparison couplings ĝ_{m} become smaller toward finer lattices. At those finer scales, the weaker coupling lets us control more link derivatives and establish faster spatial decay. The bounds on ε_{m} allow us to choose a common sequence of spacings for which these estimates hold throughout the allowed coupling intervals. We fix this sequence before tuning any bare coupling. Along it, the estimates eventually provide the bounds needed for any fixed finite family of observables in Part II.

### 7. The block kernel and the admissible Wilson density

[November, p. 36](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=36)

We construct a predictor for each coarse bond from nearby fine parallel transports. Where the block rule samples a frame or path, the prediction also depends on that choice. The normalized kernel gives the conditional law of the coarse links about these predictions. Integrating over the fine field then gives the coarse marginal of the represented Wilson measure. To take another step we need to know which regular and large-field terms this integration generates. The one-step theorem specifies their coefficients and bounds. The following sections construct the linear and stationary data it requires, and Section 16.1 uses the theorem to choose the scales.

### 8. Wilson linear data and exterior lifts

[November, p. 47](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=47)

The effective quadratic action at a given scale depends on all earlier blockings. Starting from the cumulative free covariance, we recover its curvature metric and construct the stationary column and its dual. Exterior lifts express the required potential tensors in curvature variables. A positive factorization then supplies the complementary directions in the quadratic form. To use these flat kernels in the block integral, we attach covariant transport paths and express the centered predictor on the tree slice. The estimates must hold for every preceding sequence of block lengths, which dictates when we may choose their constants. Sections 9–9.6 use these data for the higher stationary and loop coefficients.

A block map sums over fine sites within a coarse cell. Its adjoint therefore depends on how we normalize the cell Fourier transform and the cochain inner products. We fix both conventions here for the rest of the linear construction.

The combined row map requires more than an algebraic factorization into exterior differentials. Its factors must retain quantitative decay, measured here by a norm on their Laurent coefficients. We begin with one exterior argument. Factoring a matrix in both arguments will show what must be preserved when several momenta are coupled.

### 9. Stationary coefficients and the kinetic term

[November, p. 75](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=75)

Near the identity, stationarity determines the fine field for a given coarse field. Substitution in the action must reproduce the prescribed coarse quadratic term, with controlled cubic and quartic curvature corrections, if the next blocking step is to use the same construction. Starting from the Wilson action, we establish this matching through fourth order on every admitted period. We then compare the Gaussian determinants with the normalization induced by Haar measure on the slice. The comparison identifies the shift in the kinetic coefficient and bounds the one-loop curvature kernel that remains. We propagate this bound along the trajectory in a later section.

The stationary inverse and the later local comparisons require estimates in counting norms. A frame depends on paths of length O_{J}(L), whereas the bond mean averages over O_{J}(L^{4}) sites. The bounds below make this balance precise by counting how often each fine edge enters those paths.

The quadratic stationary field determines the cubic coefficient directly. Its quadratic correction contributes one exchange term at fourth order. We derive these formulas, estimate their translation-summed kernels, and then express the matched coefficients as gauge-invariant curvature terms.

Lemma 9.2 and Cauchy’s estimate bound the fixed cubic and quartic derivatives of the bond map.

Each step uses the decay of its input coefficients and must leave enough decay for the next step. We therefore choose positive rates that work for both allowed transitions of the smoothing index.

### 10. Local energy and Gaussian integration

[November, p. 109](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=109)

We localize the energy on the prescribed tree slice. For each tree choice, gauge the fine field into the slice by transformations fixing the block roots. Once the tree links are fixed, the other links change by fixed left and right multiplications. Product Haar probability on them is therefore preserved, and integrating the tree links gives one. These transformations act on the density, predictor, and recorded criteria together. The mismatch and defect estimates concern their values on this common slice and make no separate covariance assertion about an individual row when the fine field alone changes.

The Gaussian construction requires a spectral gap, exponential decay of matrix entries, and controlled dependence on V . We state those estimates using one distance and one convention for derivatives.

Even though the inverse precision decays exponentially, it still couples arbitrarily distant links. We approximate each inverse column on a finite window. Symmetrizing the resulting columns gives the covariance of our Gaussian reference, and applying their transpose to the source gives its mean. We retain both approximation errors in exact expansions of the determinant and density ratios.

### 11. Exact regrouping of the density step

[November, p. 133](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=133)

To prove Theorem 7.1 we must express the blocked density in the same form as the input, with improved local bounds. This takes two connected expansions. In each sector selected by the actual cutoff fields, overlapping local factors form connected components that we can integrate separately.

The preceding support rules allow connected collections of overlapping factors to be integrated separately. The remaining sum is over disjoint component supports. The construction keeps the predictor probabilities and every eligibility condition in the local coefficient, so summing these coefficients reconstructs the blocked density. At fixed V , the common sector contains every actual output flag, including when the fine and noise seed sets are empty.

### 12. Uniform gas estimates

[November, p. 148](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=148)

The component representation in Lemma 11.1 becomes useful once the sum over all local factors is absolutely convergent. We assign each optional factor a summable weight, including the derivatives required for regular output terms. The resulting component bounds let us take the connected logarithm and restore the hard exclusions.

Different selected complements can signal the same large Gaussian coordinate, even when they use different supports or different block gauges. Multiplying a tail bound for each occurrence would count one rare fluctuation several times. We therefore group the factors by the physical coordinate responsible for the tail. Its single tail estimate must hold together with the seed and density-ratio estimates under the same conditional Gaussian law.

### 13. Contraction of the inherited regular interaction

[November, p. 160](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=160)

On a small support the sum over fine anchors consumes most of the gain from blocking. We need L^{−5} for each anchored singleton, because L^{4} fine anchors project to one output anchor and the contraction requires the remaining L^{−1}. We separate the fluctuation about the Gaussian mean from the deterministic linear response. In that response the normalization of E_{i} cancels the lowest Taylor terms.

### 14. Low-order coefficients of the bulk logarithm

[November, p. 166](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=166)

To identify which Taylor terms can change the interaction, count both the fields and the explicit powers of the inverse coupling. For a degree-n coefficient carrying β^{r} = g^{−2r}, the deficit is n − 2r. This is the coupling order when each field argument has size g, up to the allowed polynomial factors. Positive-degree terms of deficits one and two can affect the prescribed low-order interaction. Higher deficits go into the small remainder, while the degree-zero term of deficit two goes into the scalar normalization.

An ideal Gaussian calculation identifies the low-order coefficients against which we compare the actual integral. Cuts and local windows introduce errors. We bound these errors and use periodic Fourier tests to recover the summed translation kernel. Each local term keeps its own indicator up to the coefficient comparison that specifically requires summing without the indicators.

### 15. Conversion to local curvature terms

[November, p. 180](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=180)

Lemma 14.1 bounds the sum of jets tested on gauge potentials. In the blocked density, however, each local term carries its own good-set indicator. To obtain local curvature terms with those indicators, we use the exterior lift to separate the small part detected by the potential tests. The lattice Bianchi identity moves the remaining part to higher curvature degree. This completes the deduction of Theorem 7.1 from the vacuum-step data. We work on injective short hulls and retain the transport paths and indicator corrections at each step.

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

Lemma 18.4 (Fixed-input convergence using the absolute expansions). With Assumptions 18.3, F_{m}^{N} and e_{m}^{N} of Assumptions 17.3, from the normalized vacuum transfers and the kinetic remainders after removal of the prescribed α_{m}^{N}, have the required strong limits on fixed inputs at fixed period.

### 19. Complex coupling bounds and the full ultraviolet limit

[November, p. 210](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=210)

To apply the ultraviolet criterion we still need the vacuum inputs of Assumptions 18.1 and 18.3 for the Wilson trajectory in Corollary 18.5. Part II establishes the source inputs, and Section 23.4 completes the correlation-function argument. The vacuum estimates require disks of complex inverse coupling. We obtain them from the absolute component bounds in the proof of Theorem 7.1, using the decay reserved on each support. Bounds and continuity for the real measure alone do not control these disks.

## II. Renormalized observables and correlations

### 20. Overview of Part II

[November, p. 218](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=218)

The Wilson measures of Part I describe gauge fields at successively finer lattice spacings. To construct a local field we must identify the observable that represents it on each of those lattices. Small plaquettes approximate curvature, and their products and finite differences approximate gauge-invariant polynomials in the curvature and its covariant derivatives. But coarse-graining mixes these local expressions and changes their normalization. The microscopic coefficients must therefore vary as the starting lattice becomes finer.

After taking the cutoff limit at fixed period, we let the period tend to infinity. Uniform local bounds give compactness for each finite collection of labels and tests. Diagonal extraction selects one subsequence of periods for all the correlations, giving a single hierarchy S. Multilinearity, reality, permutation symmetry, reflection positivity, and the unit all pass to this hierarchy. The infinite-volume fields are thus defined together before a vacuum phase is chosen.

### 21. Local cylinders and transfer of one source

[November, p. 220](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=220)

A fine-lattice observable enters the same conditional integral as the vacuum density in the Wilson trajectory of Part I. What we need to track is how the integral changes the observable. At each scale we extract its finitely many curvature-polynomial coordinates and retain the remainder, whose low-order jet vanishes. This decomposition lets us prescribe the field at a fixed reference scale and later compare products at separated points.

Lemma 21.4 (Absolute source transfer and deletion consistency). Use the finite choices and hypotheses above, including (21.11). Apply one blocking step before physical rescaling, with the same radii ϱ at input and output, and assume Θ ≤ ĝ^{2}. The chosen vacuum construction gives an exact polynomial representation with the following properties.

Lemma 10.8 puts all its U arguments, indicator plaquettes, and neighboring stencils strictly inside the good domain. Remote eligibility requires the complete query at all these sites. When it fails, retain the original protected factor and the query, which joins the term to a required seed component. For a long or wrapping support, the query includes every indicator plaquette, coordinate, Gaussian and tag stencil generated by potential and marker arguments, as in (11.6); only the stated small-d_{M_{f}} case uses a common hull.

### 22. Exact reference normalization and joint source propagation

[November, p. 245](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=245)

To prescribe a field at a fixed reference level, we must choose a cutoff cylinder whose exact transfer has the desired curvature-polynomial coordinates there. The remainder travels with those coordinates. Bounding it in a cone makes the coordinate map invertible. The same construction lets us compare another insertion with a normalized one. When their coordinates match at a chosen terminal level, their signed difference decays toward coarser scales. Joint source estimates extend this comparison to expectations with other insertions present.

### 23. Product grouping, reflection bounds, and limits

[November, p. 255](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=255)

As blocking brings nearby insertions together, the short-distance comparison requires their product to become a single source. We group the selected factors and any counterterm in the exact source representation. Reflection positivity then converts estimates for whole replicated arrays into local bounds on correlations, from which we can take limits at separated configurations.

Lüscher constructed a positive transfer matrix for Wilson lattice gauge theory [31]. The width of the time gap between two slabs determines the power of this operator that propagates between them. Positivity lets us interpolate that power holomorphically in the gap and bound the interpolation by the reflection-cell estimates above. Cauchy’s estimate then gives point convergence at configurations with a gap in every coordinate projection. The rescaled version will be needed for the weak comparison.

### 24. Free curvature kernels for the weak Wilson comparison

[November, p. 271](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=271)

The weak comparison requires the free curvature kernel in the normalization of Part I, for a fixed finite configuration and all its reflected copies. In one flat step the fine covariance splits into the fluctuation at fixed coarse field and the contribution lifted from the coarse lattice. We identify these parts first, then compare the full kernel at separated points with the continuum Maxwell kernel.

### 25. The weak comparison sequence

[November, p. 277](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=277)

We compare a fixed finite family of normalized Wilson observables with free curvature by following a further stretch of the same Euclidean construction at short distances. The stretch begins at a deep level k, with step j corresponding to level k − j. At k we remove the physical factors a_{k}^{D_{s}} and calibrate the finite curvature-jet coordinates. We then lower the threshold used to represent the density. An exact compensating identity preserves both the Wilson law and its represented normalization at this starting level. Each subsequent block kernel pushes the unnormalized density forward at the specified coupling, without further physical L^{D_{s}} factors on the markers. It is on this smaller-threshold representation that we obtain estimates for comparison with the free field.

### 26. Source comparison in one reflection cell

[November, p. 294](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=294)

Fix one reflection cell I containing at most m_{∘} source markers. We compare the regular source coefficients on the propagated Wilson law with those of a Gaussian polynomial recursion. To compare them on the same good event, each polynomial must retain the field data and selection decisions required for its evaluation. The radii ϱ̂ in (25.15) measure coefficients restricted to this cell. The radii ϱ control the full compatible array of copies. Every other cell uses the corresponding placement on the same blocking hierarchy, so the one-cell comparison must preserve the array bounds of (25.24).

Lemma 26.1 requires a comparison under one conditional law for all participating fluctuations and shared tags. First bound the residual terms. The principal terms can then be placed on a common good set in the complete density, where their guarded moments can be compared with the formal Wick recursion. Equation (26.8) gives the conditional coefficient for this comparison.

### 27. Free endpoints and corrected cutoff products

[November, p. 303](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=303)

At the intermediate endpoint we can evaluate all source polynomials in an occupied cell on a common good set. There their connected coefficients can be compared with Maxwell cumulants. Subtracting those cumulants from the complete marker polynomial produces corrected products whose one-cell bound is uniform in the number of reflected copies.

At level h the lattice has n sites, one for each reflected copy in (23.9). Compare the full corrected numerator and its vacuum denominator by estimating their integrals separately. Only four global link integrals remain. Their contribution to the bound disappears after the nth root in the admitted volume limit.

### 28. Local fields detected by separated correlations

[November, p. 313](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=313)

Lemma 28.1 (Finite positive detectors for the free quotient). For the continuum free Wick correlations with covariance (24.4), the labels null in all separated correlations are exactly I_{D}. There are finitely many smooth compact reflected two-point Gram tests, with disjoint positive and reflected supports, whose sum is positive definite on W_{≤D}^{0}.

Lemma 23.2.

### 29. Finite-cutoff field coordinates and derivative bounds

[November, p. 318](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=318)

At finite cutoff we can distinguish equation cylinders from physical field coordinates by testing them against separated insertions. We make that distinction at each blocking offset by solving a finite square system. Smooth detector tests then control the normalized lattice differences. All these estimates hold for the original Wilson law before either limit.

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

To use positivity of ordinary functions in the Wilson integral, we need bounded real cutoff representatives of the fields. The approximation must control products in two translated clusters even as the distance between them grows. We obtain this control from the Wilson blocking and source estimates. Positivity of these bounded variables will later imply reflection invariance of the ground algebra.

Proof.

### 34. Holomorphic dependence on the coarse coupling

[November, p. 340](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=340)

To vary the coarse inverse coupling, first fix the blocking prescription from the hatted sequence with initial value β̄. This fixes the block lengths, masks, profile shapes, thresholds, tag rules, stationary path coefficients, and rules for combining coefficients. Use the same field reference coordinates, reference levels, and literal placement conventions throughout. As the target b = β_{0} varies, the exact output couplings and interactions vary with it. Each normalized block penalty uses its actual current coupling. We use the support, path, and common-label conventions of Theorem 19.1, allowing additional finite stage delays and a larger initial target.

## III. Relativistic reconstruction

### 35. Overview of Part III

[November, p. 347](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=347)

Part II constructed local fields through their Euclidean correlations. We now seek a Hilbert space on which these fields transform covariantly under translations and Lorentz transformations, commute at spacelike separation, and evolve unitarily with nonnegative energy. Selecting a vacuum must preserve every nonzero local field in the Euclidean construction.

Osterwalder and Schrader used reflection positivity to construct a Hilbert space with a nonnegative generator of Euclidean time translations [2, 3]. Two properties needed to continue to real time still require proof. The lattice has only discrete rotation symmetry, and the bounds must remain useful as the imaginary time gaps close. The conserved stress tensor gives the missing rotation identities in Theorem 36.1. Estimates on products of reflected insertions control the limit at real time. A commutative algebra of vacuum observables describes the possible phases. Each of its characters gives a relativistic theory with a unique vacuum and the same local field classes.

### 36. Local stress identities and the rotation theorem

[November, p. 349](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=349)

The Wilson hierarchy has signed coordinate permutations and reflection positivity in the coordinate hyperplanes. We seek a local criterion under which these discrete symmetries extend to continuous rotations. The extra information comes from the fluxes of a conserved stress tensor and a finite collection of short-distance comparisons with free Maxwell fields.

### 37. Comparison between coordinate axes

[November, p. 354](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=354)

The Fourier distribution is the same whichever axis we call time. When the cluster lies in one time slice for two such axes and its reflection characters have opposite signs, testing the distribution in both directions gives an inequality between positive responses. Successive uses of this inequality replace low-frequency tests by high-frequency profiles, where we can use the spectral moment bounds.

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

All the estimates must hold on one sequence of lattices. Arrange their countably many requirements in increasing finite lists. At each stage impose the next list and retain it thereafter. The construction in §16.1 fixes the orders and kernel widths, the block size, the remaining coupling thresholds, and a sufficiently long interval at that stage. The dependencies of the individual estimates are specified below. Parts IV and V add their finite ultraviolet requirements to the same exhaustion. Wilson construction and reconstruction in Theorem 4.2. We first choose the schedule, then check that its Wilson measures and cylinder fields satisfy the five hypotheses of Theorem 5.7.

Lemma 33.1, include one approximation estimate for each label; the chessboard inequality then treats arbitrary fixed cluster polynomials.

Lemma 16.2, including fixed-depth continuity through the preceding steps, produces the cutoff measures and the stated running inverse coupling. Lemma 22.2 gives the normalized primary insertions at every included weight, with their exact unit coordinate and placed reference readout. The reflection bounds of §23.2 give (23.10)–(23.12).

## IV. The operator product expansion

### 49. Overview of Part IV

[November, p. 405](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=405)

Consider several local fields placed close together, and measure their product using other fields farther away. At the larger distance, the cluster should look like a single local insertion, with successively finer corrections describing its internal structure. Wilson proposed describing this limit by an operator product expansion [16]. It replaces the product by a sum of local fields at one point, with coefficients depending on the positions inside the cluster. Zimmermann established the expansion in perturbation theory for a product of two fields [17]. Retaining fields of larger engineering weight gives a more accurate description.

The diagrams still require normalization conditions for the coupling and the fields. We impose these by prescribing a finite collection of correlations at separated positions at a reference scale. An interaction test fixes the coupling, while the remaining tests fix the normalization and mixing of the fields. Their linearizations in the free theory are nondegenerate, so the conditions can be solved near weak coupling.

### 50. Common OPE coefficients across character phases

[November, p. 408](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=408)

Bostelmann derived a spacelike OPE under a microscopic phase-space condition by projecting field products onto finite-dimensional spaces of local fields [38]. Here separated correlations in the unselected hierarchy determine the projection. To use it in every character phase we need a norm bound on the discrepancy between the product and its local approximation, including the exterior insertions. The proposition uses this bound as a hypothesis. Theorem 68.1 establishes it for the Wilson hierarchy. The detector construction gives a single germ for all phases on the common admitted schedule.

Theorem 30.1.

### 51. Gaussian covariance estimates for the OPE comparison

[November, p. 411](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=411)

The comparison with perturbation theory requires lattice-to-continuum errors smaller than every fixed power of the running coupling. At the intermediate observation mesh, inverse-distance estimates alone need not provide that accuracy. We obtain it by collapsing complete Gaussian diagrams to the bare Wilson lattice and estimating the resulting Fourier kernels. Both the Gaussian comparison and the first-order normalization of the physical coupling use these kernel bounds.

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

### 54. A separated first-order interaction detector

[November, p. 448](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=448)

We compute a separated three-point amplitude whose first-order coefficient is nonzero and is unchanged by first-order redefinitions of the free field basis. This provides the coupling normalization in Section 60. A distant probe in the continuum calculation shows that a nonzero smooth test can be chosen on a fixed compact set of separated configurations. No large-distance limit of the interacting theory is required.

### 55. Nondegenerate position-normalization conditions in the free limit

[November, p. 452](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=452)

We establish a nondegeneracy theorem for the Maxwell Wick algebra that will be used to fix field normalization by separated correlations. Two families of gauge-invariant local fields may have perturbative expansions that agree only after a coupling-dependent linear change of basis. Reflected free Gram forms control changes that lower the engineering grade, but can leave an antisymmetric ambiguity within a grade. Higher correlations remove this ambiguity only if their infinitesimal stabilizer is trivial. The theorem below proves that triviality and supplies a finite set of nondegenerate normalization tests through each fixed horizon. Its setting is the physical, on-shell curvature Wick space with the stated reality and reflection symmetries.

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

Proposition 59.2. Under the strengthened quadratic and formal schedule hypotheses in this section, the full-alphabet formal product reports have bounds, including all their stipulated coefficients, polynomial in Z and log λ_{j}, and have UV limits with regulator differences

```text
(59.8)                ‖M_{k,b,j,N}^{h} − M_{k,b,j,N′}^{h}‖ ≤ CZ^{C}(a_{N}/a_{k})^{ξ_{p}},     N′ ≥ N,
```

for some fixed ξ_{p} > 0. Here the input master vectors at k are identical (keep their linear norms as multiplicative factors), or one uses the finite pivot maps at each cutoff with common coefficients on those pivot labels. In particular the coefficients in the full ultraviolet limit differ to the same accuracy from using the finite top N; any subsequences in the formal supplies yield this same answer. These estimates are for the formal coefficients only, measured in the indicated common variable.

### 60. A position scheme and continuity in the measuring scale in perturbation theory

[November, p. 491](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=491)

From the limiting auxiliary array G^{∗} of Remark 59.3, solve (58.7) coefficientwise and reexpress in its own g_{X}, defined above, which is a well-defined power series inversion by (60.1). Denote the resulting limiting array by 𝐆^{X}. At the finite Wilson PT regulators along the corresponding spacings (fixed odd block factor L with constant admissible smoothing), we may calculate this limit using the following X-space scheme: (1) use the top Feynman rules of Section 56 (gauge, action, and invariant-operator stencil vertices, including link measure and gauge determinant, normalized by the common vacuum integral) at top spacings L^{−n}, with the compatible even period and center averaging as in Remark 59.3;

### 61. Extraction using far Euclidean probes

[November, p. 498](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=498)

We extend the formal comparison from correlation functions to positive output horizons. First we make an engineering-grade homogeneous, mass-independent change of scheme. We then use distant Euclidean probes to recover the output coefficients and compare the moving-schedule reports with those coefficients. The hypotheses remain those of the preceding formal results.

The far estimate controls the measured error. To turn this into an error on the continuum physical coefficients, we still need a far-probe matrix of full rank with a controlled inverse. Fix a constant auxiliary block hierarchy as in Remark 59.3, first measuring length at its level zero (the hypotheses on its quadratic supplies can use those of Parts I–III with the same indices at every step). Its renormalized diagram limits in this subsection use the Ǧ convention preceding Lemma 61.1.

This is the perturbative scheme comparison. It includes all channels through the indicated finite order and output and input horizons, with coefficientwise flat errors and polynomial-Λ_{k} costs elsewhere. It retains the specified lattice histories and order resets on the left. The right side can be calculated in the scale-homogeneous X-space lattice perturbation scheme, in the continuum limit of the separated Euclidean diagrams with the stated subtraction and IR choices. In particular these are not prescriptions to compute the coefficient using the actual variable-filter geometry; the fixed lattice perturbative normalization rules and their continuum limit were given in Sections 58–60. We haven’t computed a conversion to modified minimal subtraction or proved a result for elementary gauge or ghost operator insertions. The scheme here requires working on gauge-invariant separated observables only.

### 62. Canonical projections after re-expression of marked densities

[November, p. 508](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=508)

We now compare actual marked densities with their perturbative representations. This requires a projection that survives the exact re-expression operations used in higher-order Taylor comparisons. Such operations can enlarge supports, move indicators together with their companions, sum aligned paths, or replace invariant tensors by fresh path completions. They preserve the evaluated density but need not preserve its original labelled vector. A contraction estimate on labelled representatives therefore cannot be applied directly to a difference that is small only after re-expression. The wrapping rule in the canonical projection of Section 3.3 creates a related issue at finite period. We resolve these representation questions by defining a projection on the density germ and proving the corresponding graph and contraction estimates.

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

We now pass the representedsource estimates to the physical hierarchy. To reach the character phases we carry the complete replication bounds through the common ordered limits. We take the construction’s field hierarchy construction and its uniform complete cell and limiting estimates (and the corresponding estimates on the rank-preserving phase, where in use, via its ground-compression argument) as inputs at this step. Again register every fixed finite derivative, test and norm demand in advance, picking fixed representatives with their exact stencil and path conventions. We state where the preceding extensions of Parts I–III estimates are used.

### 65. Ultraviolet asymptotics on fixed physical fields

[November, p. 545](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=545)

We now interpret the position-scheme comparison on fixed physical field labels. We need to control the growth of field normalization from a fixed reference scale to the ultraviolet. An arbitrary exp(o(s_{m})) loss in this transport could overwhelm an error bounded only by powers of the running coupling. We must also identify the physical rotations and stress; Gram positivity of position data alone does not determine them. We prove these statements assuming that the continuum and RG hypotheses of Parts I–III and the represented physical product comparison described above (in particular (64.9) with its perturbative comparison on the filtration pivots) are all in force. Section 71 verifies these inputs for the Wilson hierarchy. Use smooth separated test functions at positive separations unless specified; normalization scales are positive real length inverses tending to infinity. For convenience write O(g^{∞}) in an asymptotic comparison to mean a function/discrepancy smaller than every prescribed coupling power eventually (not a uniform statement in the number of powers); when comparing a family to a formal series to all orders, the analogous notation will mean its full asymptotic expansion, with any finite number of additional powers supplied on computing additional terms. We use real filtration-compatible changes of frame throughout, fixing the unit.

### 66. The leading trace coefficient

[November, p. 555](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=555)

The gauge trace anomaly relates the stress trace to the renormalized gauge action density with a coefficient determined by the beta function, as derived by Nielsen and by Collins, Duncan and Joglekar [40, 41]. We calculate the leading trace coefficient of the translation-normalized stress in the prescribed scheme. This coefficient tests the coupling and stress normalizations together.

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

### 70. All-order comparison of exact and formal correlations

[November, p. 585](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=585)

Fröb, J. Holland and S. Hollands derived all-order bounds and gauge Ward identities for perturbative Euclidean Yang–Mills correlations with composite insertions [42]. We now bound the difference between the exact Wilson correlations and the perturbative expansion at each fixed order. The comparison must control the supports and normalization of the marked density in both calculations. Parts I–III supply the exact Wilson estimates. The preceding sections supply the formal estimates on their stated domains. The comparison retains the full represented density through every change of labels and supports.

### 71. The position-scheme comparison

[November, p. 593](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=593)

We now combine the exact Wilson hierarchy, the represented renormalization-group estimates, and the finite-dimensional normalization maps into the position-space comparison theorem. All estimates use one admissible schedule. Wilson lattice Feynman diagrams and physical position conditions define the perturbative prescription. We compare its predictions with the exact hierarchy to every fixed order. Part V then identifies the conventional subtraction schemes. The perturbative prescription The positions and OPE statements in this result are Euclidean, after vacuum selection by any of the characters, or on the unselected hierarchy. Use as physical labels the ℌ-equivariant filtered physical fields of Parts I–III, including the derivative and stress system there. Use the real orthogonal free on-shell curvature Wick labels, with color metric and g normalized by the same conventions, as the basis for the continuum perturbative prescriptions (including the unit). All arities and grade filters are taken fixed at a time. The conventional scheme used is separated-position renormalization, defined via lattice perturbation theory (LPT) on the gauge-invariant operators: take Wilson bare lattice diagrams (including Haar Jacobian, and the gauge-rule Jacobian if changing gauge as specified in Section 56), with zero-mode and IR regulator the large even inversion-quotient tori there. Initialize invariant built operators as top Wick-jet-subtracted curvature stencils, include filtration triangular field renormalizations preserving the unit, reflection conventions and ℌ, and choose them by the fixed physical-position correlation conditions of (58.7) at the renormalization length. Use the fixed position coupling diagnostic of Section 60, a smooth invariant moment renormalization condition at that same length with the continuum unit-tangent normalization computed in Section 54. For precision on the ingredients: keep the determinant of gauge fixing of Section 56 (tree convention on the inversion lattice, or the equivalent linear Feynman gauge there with constant-site adjustment), the common denominator before coefficient reading, one independent Haar measure per inversion orbit, the center and IR period and top mesh sequences of Section 60, and the exact bare stencils and weights stated in

Theorem 58.1. These instructions concern formal coefficients at the flat saddle (including any finite, not growing, order of loops taken via those Gaussian diagrams). Take the limits order by order only after imposing the position prescriptions and expressing in this same position coupling; on the result take also the mass-independent field scheme adjustment N(g) computed in Section 61. The formal predictions so obtained are tested on smooth profiles with compact separated supports in physical units of the renormalization length; power-sized enlargements and changes of the latter length are only used with the costs specified in the proofs. For Wilson coefficients in this scheme use also the infrared-separated prescription on those diagrams (far exterior probes, (61.10)), with the stated limits and normalization conditions.

Theorem 71.1 (UV comparison in a position scheme). (1) These perturbative prescriptions converge to each fixed order on the separated Euclidean tests. In particular the prescription for Wilson coefficients gives a PT OPE on those tests, with the power-log dilation law (61.11) and tested PT correlation errors of order r^{h+1−n} times powers of 1 + | log r| when truncating at output h with total input engineering weight n. The running convention gives β_{X}(g) = −11C_{A}g^{3}/(48π^{2}) + O(g^{4}), b̌(g) = O(g^{2}), with b̌ grade preserving. All coefficients at these horizons are defined by the diagram prescription, the specified finite field, normalization and flow operations and limits, not using the actual separated Wilson correlation kernels.

### 71. The position-scheme comparison

[October, p. 588](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=588)

Nonsingularity requires the signed continuum comparison to agree with the triangle calculation. The harmonic Taylor subtraction and the lattice equation used around (53.16) act on a finite-dimensional local test. Their sign can therefore be checked at this order without assuming a quantum action principle at all loop orders. The lattice shell powers at (53.9) indeed gain at least the scaled shell radius after subtracting through the mark’s weight; an open Taylor remainder in a potential leg suffices even if attaching through a curl on that leg by using one more difference in its remainder bound. The only large remaining local differences are the (53.17) terms on invariant on-shell polynomial inputs, and these are retained on the lattice stencils (53.18) with errors multi-plied by O(a^{n+1−n′}), then detected on free tests with a bounded inverse on the variations off the infinitesimal kernel as in the proof of Theorem 53.1.

### 72. Local bounds for smoothed field insertions

[November, p. 609](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=609)

The stronger nested-product estimates require control of complete field insertions over short stretches of the RG evolution. We establish a local bound here, after fixing the position-scheme frames and before using those estimates in the OPE. The same lemma will control the real-time continuation in Section 91.

Proof. The general cell estimate would incur the ϵ loss in 23.2 even at the scale of the insertion.

### 73. Finite nested operator products and their position-scheme comparison

[November, p. 615](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=615)

J. Holland and S. Hollands proved associativity of the OPE in perturbative Euclidean scalar field theory by comparing a direct expansion with successive expansions of nested clusters [43]. We prove uniform OPE estimates on degenerating multicluster geometries, with any fixed finite intermediate horizons, and then compare the finite nested expression with conventional perturbation theory. The estimates retain the next-engineering-order accuracy, up to anomalous losses, at each replacement. We use the results of Sections 68, 61, 71, and 10–47. An internal match and the final output estimate can occur in the same source calculation. We therefore keep a common blocking origin throughout each simultaneous comparison.

Proof. First keep the small ratios of Theorem 73.1 and remove the upper bound on exterior distances.

### 74. A two-field contact extension in the position comparison

[November, p. 628](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=628)

The deep tail. On the remaining tail λ < g_{s}^{B_{0}}, a comparison at a common coupling is unnecessary.

The two-field argument uses only the one-length scale law and the spherical and frame estimates already established. For multiple collisions we must retain the product of the signed remainder gains in the collapsing normal variables. We must also bound the coupling-order remainders on degenerating shape shells without spending an inverse power of the parent physical length. Sections 75 and 76 supply the former, while Sections 88–90 supply the latter and complete the multiple-contact comparison. A single moving-parent replacement estimate alone would not supply either additional control.

### 75. Offset realization and simultaneous signed replacement

[November, p. 633](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=633)

A cylinder matched at an arbitrary offset of the global hierarchy need not have the coefficients of a cylinder matched with that point as hierarchy origin. We prove that its separated limiting readings nevertheless have a uniform realization in the same filtered physical field space. The finite-cutoff bounds are uniform in the offset, and the identifications hold inside simultaneous products. These facts extend the alignment arguments of (29.1), Theorem 73.1, and Section 29; they supply the signed replacements used in the multiple-contact construction. We keep the continuum and strengthened Wilson hypotheses of Section 73. Let R_{T} denote the torus period.

Absorb the last term. This proves the asserted uniform estimates. The same argument works from any other fixed-depth origin reference at or deeper than m_{H} by finitely transferring its coordinates with both 22.2 bounds.

### 76. A field-local extension across multiple collision strata

[November, p. 638](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=638)

Epstein and Glaser developed the recursive extension of perturbative time-ordered products to coincident points [45]. Using the simultaneous signed estimate of Section 75, we extend the exact

Euclidean OPE through multiple collision strata. We keep the construction of Parts I–III, continuation data, and hypotheses of Theorem 73.1 and the preceding section. At a proper collision we first extend the groups of points that have already met. To continue through total collapse, we must sum their annular bounds and show that the local prescriptions agree where the collision patches overlap. The all-orders coupling comparison for this prescription requires the additional estimates of Sections 88–90.

### 77. Polylogarithmic strengthening through multiple fusions

[November, p. 645](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=645)

We strengthen the nested OPE of Sections 73–76 by replacing the small power losses with fixed powers of logarithms. The proof uses a new capture convention and the aligned measuring frames of Theorem 71.1, with its hypotheses and finite schedule requirements. These provide the required control at each moving fusion scale. We use the same physical basis as in (73.1).

These logarithmic bounds are the exact OPE and correlation estimates used in the multiple-contact PT comparison of Section 90. That comparison also requires the longer-interval and shrinking-separation estimates proved next.

## V. Comparison with conventional perturbation theory

### 78. Overview of Part V

[November, p. 655](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=655)

Part IV fixes the perturbative coupling and field normalizations by prescribing correlations at separated points. This choice lets us compare perturbation theory directly with the Wilson construction. For comparison with conventional Yang–Mills calculations, we need to express the same predictions in a scheme defined by subtraction of ultraviolet divergences.

After a finite change of coupling and field basis, the perturbative expansions of the separated correlations and OPE coefficients agree with those computed in the modified minimal subtraction scheme, denoted \overline{MS}. By comparing lattice diagrams with their dimensionally regularized continuum counterparts, we show that local counterterms compatible with gauge symmetry account for their short-distance differences. Once we remove the infrared regulators on both sides, the position conditions determine the finite change. We then follow the comparison through collisions and into real time, where the spectral distribution of the stress trace tests whether the constructed theory admits the free-field realizations specified below.

We can identify the OPE coefficients by coupling their output field to separated exterior insertions.

### 79. Minimal subtraction in lattice spacing and the leading logarithms

[November, p. 657](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=657)

Theorem 71.1 fixes the perturbative coupling and fields by normalizing position-space correlations. Here we keep the same lattice diagrams and subtract their divergences in the lattice spacing. The local counterterms involve inverse powers of the mesh and polynomials in its logarithm, including the power divergences from mixing with fields of lower weight. Proposition 79.1 gives the finite mass-independent change of scheme. We use it to derive the leading logarithms and the all-order trace identity.

The proof requires an integrated variational identity at every fixed order. We establish the inner- and outer-region estimates explicitly, so the dilation argument does not assume a separate gauge-fixed infrared matching theorem or unspecified contact subtractions.

Lemma 79.3. Let ℐ_{S}(R, σ) use the compactly enclosed and endpoint-disjoint insertion conventions of (66.2) with physical clearance σ from each mark position and exterior cutoff scale R, now on the unconnected array with S in the G scheme. Then

```text
(79.17)               lim_{R→∞, σ↓0} lim sup_{n→∞} |Π(g)ℐ_{S}(R, σ)G(g) − Π_{N}(g)ℐ_{S_{∗}}^{all}G_{N}(g)| = 0
```

through every formal order (one can take the collars on any convenient dyadic sequences).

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

We determine the allowed counterterms from the four-dimensional Becchi–Rouet–Stora–Tyutin (BRST) cohomology. Becchi, Rouet and Stora applied this symmetry to gauge-theory renormalization [52]. Tyutin independently derived the non-Abelian Ward identities in the operator formalism [53]. Joglekar and Lee established the corresponding mixing structure for gauge-invariant composite operators [54]. Here we keep track of the field rank and lattice symmetries in the local representatives. Take s = (I^{cl}, ⋅) on integrated local expressions, with or without one arbitrary source J for testing local densities. Work translation invariantly (constant tensors), modulo integration by parts. With J present this is just s on the differential polynomial in jets multiplying J after moving any test derivatives onto the jets. Only study even ghost number zero in the kernel, taking the compact G invariants throughout, and signed-axis invariance on unmarked densities (and the indicated tensor actions on J sources, which can equivalently use group projection at each step).

Theorem 84.1 (Implemented analytic matching). Use the continuum prescription above for the unmarked theory and for one source at a time. For each source choose a physical free on-shell label of fixed weight, its equivariant lift and classical covariantization, and a dimensional tensor prescription as in Section 82 whose tree-level four-dimensional value is that covariantization. Let r be a common lower bound on the dynamical field rank of the dimensional source before specialization and of the initial invariant lattice stencil. The listed operations give lattice top choices through every fixed formal order satisfying the quantum master equation and 𝒦, with minimum source rank at least r − 2j at loop order j. The unmarked data and unmarked generator operations are common to all sources and independent of positions, continuum hierarchy, and phase.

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

Theorem 87.1 (Separated Yang–Mills comparison with \overline{MS}). Use the Wilson construction, common strengthened schedule, continuum hierarchy, and measured frames Ȟ_{1/s} of Theorem 71.1, with the representative (65.2). For each strictly increasing sequence of prescribed periods use the common refinement of Proposition 69.1 and the separated representatives of (71.1). Use the physical \overline{MS} prescription of Section 82, its infrared limit from Section 85, and the operator and redundancy conventions of this section. There is one formal coupling conversion f(t) = t + O(t^{2}) and one compatible family of invertible formal field maps Z(t) = I +O(t), given by (87.6), with the following properties. The maps are independent of positions and of the character phase, preserve the unit and the real and signed-axis conventions, and Z preserves each engineering dimension exactly. They apply at every fixed perturbative order, finite input list, and finite output horizon.

The order of the physical limits remains mesh removal at fixed period, the common infinite-volume extraction, and then character selection. The inversion quotient enters the comparison of perturbative coefficients. The result concerns separated physical insertions and the short-distance expansion on the selected Wilson hierarchy. Contact distributions, real-time continuation, and the stress spectral measure require the additional estimates and normalization rules of the following sections.

### 88. Transmission across longer close-scale intervals

[November, p. 725](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=725)

Part IV constructed contact distributions and bounded their exact OPE. Comparing these distributions with perturbation theory requires us to follow the error over longer intervals of scales, even when the marked slots approach one another. We use Theorem 71.1, the exact and formal inputs of Section 70, and the construction of Theorem 77.1. Post-block polynomial costs and the strengthened schedule have the meanings fixed there and in Section 63. The proof uses those finite-step estimates as well as the fixed-shape asymptotic expansions. We write s_{i}, z_{i}, Λ_{i} as in Sections 63–59; in particular, s_{i} denotes the logarithm of the inverse lattice spacing. On the fine tail β_{i} ≍ s_{i} and Λ_{i} ≍ log(1/ĝ_{i}).

The actual-to-formal comparison in Section 64 uses close-step estimates, where the marked supports need not be separated, only over intervals of logarithmic length O(log Λ_{m}). For multiple-contact asymptotics the marked supports can remain close for intervals of length of order Λ_{m} itself.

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

The two-point function of the stress trace has a logarithmic suppression at short distances. In a two-loop study of hot SU(N) Yang–Mills theory, Laine, Vepsäläinen and Vuorinen calculated the coefficient of the identity in the trace correlator and its high-frequency spectral behavior at zero spatial momentum [56]. In the free Maxwell theory a nonlinear Wick polynomial can have nonzero truncated correlations, but its two-point function cannot reproduce this particular asymptotic. The resulting test applies even to identifications that do not preserve the filtration, the O(4) action, or derivative jets. In Proposition 92.1, positivity lets us pass from the Euclidean asymptotic to a weak limit of the exact four-momentum measure. This gives the leading behavior on the real Minkowski boundary and for the integrated high-energy spectrum.

Proposition 92.1. On these systems: (1) In the measuring frames, the two-point Wightman functions on positions in units of μ^{−1} converge to the free curvature Wick predictions, as tempered distributions (including mixed and tensor components).

### 93. Excluding realization even by nonpolynomial local fields of the free system

[November, p. 754](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=754)

For a massive free scalar field in four dimensions, Epstein characterized the tempered fields in its Borchers class as finite Wick polynomials in the field and its derivatives [57]. The trace asymptotic also excludes a realization by nonpolynomial local fields in the free Maxwell system. We require only translation covariance and the relative-locality identity on vacuum matrix elements stated below, not a common word domain or joint temperance with all the charged free fields. This strengthens

Hermitian Minkowski adjoint. In particular f ↦ T(f)Ω is a tempered distribution in Hilbert norm, f a Schwartz test on ℝ^{4}. For the theorem take the free massless Maxwell theory in four dimensions with any positive finite number of colors or copies, allowing also a compact internal symmetry acting isometrically on the copies, and let ℋ_{fr} be its full vacuum Fock space before any restriction to invariant states. The free copies and symmetry here may in particular be the usual linearized (free) comparison for the gauge-invariant Yang–Mills observable fields. Use Weyl operators W(h) of the free electric components in this Fock realization on spacetime tests, with the real Hermitian convention in real signature; their needed normalization will be recalled in the proof.

### 94. Completion of the construction

[November, p. 758](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=758)

Proof of Theorem 4.2. We choose one Wilson family on which the finite requirements of all five parts hold simultaneously, and then assemble their conclusions.

The dimensional construction of Theorem 82.3, the implemented counterterms of Theorem 84.1, and the continuum and quotient infrared estimates identify the same diagram arrays with the specified \overline{MS} prescription. The position solve fixes the finite maps in (87.6); uniqueness on separated exterior tests gives (87.8). Theorem 87.1 therefore transfers the separated correlation and OPE comparison, and the formal scale laws, to that prescription on this same Wilson hierarchy. Its finite requirements are included in the exhaustion above; the comparison does not change the physical cutoff measure or its order of limits.

Proposition 93.1 excludes the stated realizations in the free Maxwell observable system under its vacuum, translation, and locality requirements. The analytic real-time comparisons follow from

## VI. Massive six-flavor QCD

### 95. Overview of Part VI

[November, p. 760](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=760)

QCD couples quarks in the fundamental representation of SU(3) to an octet of gluons [18]. Part VI extends the Euclidean construction to this theory using Wilson’s plaquette gauge action [5] and six Wilson Dirac fields. At each scale, integrating the quark fluctuations modifies the Dirac operator and produces a determinant that contributes to the gauge interaction. The bare masses must also be adjusted as the lattice is refined. We therefore need to control the gauge and fermion variables together through the renormalization group (RG) flow.

At each cutoff, we choose lattice representatives by imposing the prescribed normalization and mixing conditions at the reference scale assigned to each finite field system. We use those same representatives in every product at that cutoff. Combining the local RG estimates with reflection positivity gives bounds uniform in the ultraviolet cutoff and volume. We can therefore choose one sequence of finer lattices and larger boxes along which every fixed finite collection of separated correlations converges. This gives a common continuum field system. In particular, a baryon built from three distinct flavors remains a nonzero fermionic field, with the required signs when odd insertions are exchanged.

### 96. Massive QCD with six unequal quark masses

[November, p. 764](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=764)

We use the isotropic four-dimensional Wilson regulator with six Dirac fields in the fundamental representation of SU(3). At finite cutoff the gauge field and all six fermion species occur in one normalized expectation. The spatial and temporal periods of the Euclidean four-torus grow in physical units as the lattice spacing tends to zero. The limiting Euclidean space is ℝ^{4}. The mass renormalization scale, whose length is a_{0} = 1, stays fixed throughout.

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

This section proves the integration estimate for one RG step with regular and exceptional interactions and auxiliary source parameters. We integrate the fermions by a normalized Wick rule and the gauge variables with the sector decomposition and conditional law of Part I. The support and norm estimates below allow us to use the two operations in the same integral.

We first integrate the fermions at one step and separate localized matrix terms from exponentially small tails. This preserves the exact products and scalar normalization. The subsequent gauge integration uses the same gauge field for all flavors. The proof therefore needs bounds on their joint integral.

### 100. Local terms generated by the fermion integral

[November, p. 798](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=798)

Continuation of the proof of Lemma 99.1. We now estimate the terms in the regular logarithm that contain no incoming E or K factor. Even on a fixed regular output indicator, some contributing sectors contain exceptional factors. Each such sector still uses the estimate attached to its exceptional factor. The first two cumulants in Section 14 supply the gauge calculation. We identify the additional fermion terms in that calculation and bound the remainder.

### 101. Local Taylor coordinates under the renormalization group

[November, p. 802](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=802)

We now determine how one RG step acts on the local terms that enter both the effective action and the construction of fields. The relevant coordinates are their Taylor coefficients, organized by engineering weight. The estimate below controls the part left after removing coefficients through a fixed weight and identifies the leading transformation of the coefficients themselves.

Every other term fits the error. This proves the required bounds for those higher derivative orders.

### 102. Choosing the common-mass reference trajectory

[November, p. 808](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=808)

We first construct a reference RG trajectory with one common effective mass coefficient for all six flavors. We select the gauge trajectory and fermion data together using the coupled estimates. Their blocking data and reference parameters will remain fixed when a one-parameter analytic perturbation separates the six effective coefficients.

The preceding projection estimates give

### 103. Separating the bare mass parameters

[November, p. 813](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=813)

We perturb the six bare masses in one direction that breaks every nontrivial permutation symmetry among the flavors. We control the perturbation on a complex disk and propagate it through the RG steps of the common-mass reference trajectory of Section 102, retaining all indicators and weighted support bounds. At each comparison the step geometry and the reference representation are fixed. The positivity argument for distinct masses will not use permutation symmetry of the perturbed theory, and the contributing vacuum sectors may vary with the masses.

### 104. Local fields and transmission of observable products

[November, p. 823](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=823)

We now extend the selected real theory of Section 103 to local observable insertions. Along the chosen sequence of lattice spacings and RG parameters we propagate both the finite Taylor coefficients of each insertion and its remaining local terms. Point transport and translation averaging each give their own normalization at a reference scale. The same estimates also control products of insertions. Throughout, retain the symmetry system of the real choices in Section 103.

We now apply the numerical cone and discrepancy iterations of Section 22.1 to the coordinate and signed-remainder estimates just proved for graded singletons. These iterations control the remainder relative to the nonunit coordinates and compare an insertion with a normalized lattice field having the same terminal coordinates. We use only the iterations of the inequalities in Lemmas 22.2 and 22.3. The graded singleton estimates proved here supply their input.

### 105. Separated correlations and exact field relations

[November, p. 835](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=835)

The lattice estimates still carry a factor exponential in the volume, even for a single local insertion. Reflection positivity lets us distribute this factor over many copies of the insertion and obtain uniform bounds at separated points. We use those bounds to take one common spacetime limit. Exact integration-by-parts identities in the same regulated integral will then give an upper bound on the number of independent continuum fields.

### 106. Comparison with free Wick correlations at short distances

[November, p. 841](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=841)

The upper rank bound leaves open whether the proposed physical fields are independent. We compare their finite products with the massless Maxwell and Dirac Wick correlations at selected weak-coupling scales. The local data come from the actual unequal-mass trajectories, with their exceptional-site indicators and the K_{5} conjugation of (97.5) retained in the comparison kernels. We first estimate finite arrays of polynomial insertions in the value norm, then compare these polynomials with fields normalized by point transport and by averaged transport.

The intermediate polynomials can now be used to choose comparison bases for the already constructed lattice fields. Point and averaged transport have different matching rules. We therefore match the same polynomial separately in the two conventions.

### 107. Physical field spaces and their derivatives

[November, p. 856](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=856)

A field tested through one engineering weight must represent the same observable when more jets are admitted. The identity of the field slots gives inclusions from W_{D} to W_{D′} whenever D′ > D. A position derivative can be identified by the same procedure after raising the weight by one, and therefore takes values in W_{D+1}.

### 108. PCAC determination of the selected unequal masses

[November, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=863)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. Bochicchio and collaborators analyzed the axial Ward identity and the subtractions required by the Wilson term [69]. We first derive the identity with our choice of fields. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. An equal-weight fit to one axial coefficient for each of the fifteen unordered flavor pairs determines the six renormalized quark masses of Theorem 96.1 at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

Use the same exceptional merger estimates for the resulting words, retaining the gauge arguments, indicators, and compatibility tests. This proves the simultaneous bounds with fixed polynomial allowances in their singleton bounds and radii. On each marker, keep the equation sign when the components are merged, so its singleton projection is exactly that of the signed difference with the matched field. Both hypotheses of the equation estimate therefore hold. Their constants are independent of the interval multiplier, for example under .5ĝ_{0} ≤ ĝ_{q} ≤ 2ĝ_{0} and the stipulated delays. Taking A sufficiently large gives any fixed power of g in the terminal-coordinate distance to the null subspace. The construction uses fixed-level limits and requires no continuous choice of finite-cutoff Gram-test matrices along this interval.

Measuring the fitted masses with ordinary fields. Lüscher, Sint, Sommer and Weisz used chiral Ward conditions for on-shell improvement of the Wilson action and axial current [71]. For each unordered pair choose a separated measurement of (108.19), or its smeared form, with calibrated denominator D_{ab} ≠ 0. Suppose that ordinary Wilson measurements at these same separations and in these units have normalized denominators and contact-subtracted numerators converging to D_{ab} and b_{ab}D_{ab} on one joint cutoff and volume sequence. The comparison uses the same reference units before any finite pair normalization. Lemma 108.2 then gives B_{n,ab} → b_{ab} for all fifteen pairs. Since b_{ab} is real, applying (108.13) to the fifteen real parts Re B_{n,ab} gives six masses converging to those of Proposition 108.1, with the positive margins (108.16) in the limit.

### 108. PCAC determination of the selected unequal masses

[October, p. 848](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=848)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. We derive it first. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. Six fixed measurements determine six renormalized quark masses at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

Proposition 108.1 (The selected masses in the calibrated hierarchy). For the hierarchy constructed above, the masses defined by (108.13) are finite, strictly positive, and pairwise distinct. They obey m_{a}^{ren} = ũ_{0,a} + o_{L}(r_{0}^{M}). The currents in (108.11), together with finite positive changes of the scalar and pseudoscalar units, satisfy all the separated axial mass-sum and vector mass-difference identities on this same hierarchy.

### 109. Momentum balance with reduced flavor symmetry

[November, p. 878](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=878)

In the free theory the gauge field and each flavor carry a separately conserved stress. In QCD the divergence of the quark stress is related to the color force, as expressed by Tanaka in hadronic matrix elements [72]. Caracciolo and collaborators used Ward identities to normalize the lattice stress tensor [32]. Dalla Brida, Giusti and Pepe formulated normalization conditions for its gluon and quark contributions in lattice QCD [73]. To determine which stresses are conserved in our coupled theory, we compute the rank of divergence on physical tensors. Its kernel singles out one conserved line modulo the identity. Section 110 determines the relative gluon and quark weights of that line at short distances. Here divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same continuum hierarchy.

To measure momentum exchange we need equation insertions whose coefficients distinguish the gauge and individual flavor contributions. We introduce them by finite changes of variables on the whole density. Their summed identities are then exact for the functionals just constructed. A separate local calculation will resolve the leading gauge and flavor coefficients.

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

Comparison with ordinary lattice pions. The six masses in Theorem 96.1 use the reference-scale axial normalization. To recover them from ordinary Wilson pions it suffices that, on the same sequence and in the same units before the finite density rescalings, the fifteen ordinary ratios converge to the corresponding b_{ab} with denominators bounded away from zero. Equation (108.13) then gives the same mass vector. The ordinary local Ward identities require, in addition, convergence of the fields in the specified units and control of the Wilson-term remainder for every separated spectator, as in Proposition 108.3.

## VII. Chiral SU(5) · October

### 115. Overview of Part VII

[October, p. 906](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=906)

Consider an SU(5) gauge field coupled to left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with either one or three generations and no Higgs field. These are the fermion representations of one Standard Model generation in the usual SU(5) assignment. All generations couple to the same gauge field. For each choice of their number we construct a four-dimensional continuum theory of local gauge-invariant observables. Two predictions of the microscopic theory are visible in its vacuum correlations. An oriented three-current correlation detects which chirality we put on the lattice. The separate gauge and matter stresses have nonzero divergences. Their two-point functions measure the exchange of energy and momentum and give a physical definition of the running coupling.

### 116. Formulation with a mixed ultraviolet lattice

[October, p. 908](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=908)

We consider m = 1 or 3 copies of left-handed 𝟏𝟎⊕𝟓̅ matter coupled to a single SU(5) gauge field, with no Higgs field. We reconstruct even, gauge-invariant fields, among them the specified bilinear currents. The odd elementary Weyl operator lies outside this system. Reconstruction places no requirement on the individual Euclidean fermion variables to act as fields on the Hilbert space.

Their role ends with the integration. The comparison with Wick fields involves only the physical matter content, which contains neither a scalar multiplet nor any auxiliary species.

Theorem 116.1 (Continuum observable theory of chiral SU(5)). For either multiplicity m = 1 or 3, take the field systems normalized at the reference level with weight bounds d = 1, . . . , 10. The even gauge-invariant generators are 𝒲_{4}, while the tensor and vector tests use the specified systems through weights 4 and 5. Fix any finite m_{∗} ≥ 8 for the supplementary weak product tests. The finite regulator and scale data can be chosen with the following properties.

### 117. Fermion representations, pairing, and anomaly tests

[October, p. 913](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=913)

Lemma 117.2 (Properties of the pairing). The matrices M(x) depend smoothly on x, are symmetric and unitary with determinant one, and are equivariant under G × 𝒟 through M(gx) = E(g)M(x)E(g)^{t}, including the generation action in E. They are real under simultaneous conjugation. Maps from spheres of dimension at most five into 𝕏 extend to balls, and their M-images therefore extend through pairings of the same kind.

### 118. Ultraviolet regulator and local kernel estimates

[October, p. 915](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=915)

The plaquette restriction serves two purposes at the cutoff. It enters the bare gauge weight and gives uniform local bounds for the fermion kernel. Throughout we use the fixed group data and the inner product X ⋅ Y = − tr_{V}(XY )/5. A bare finite lattice has four site periods n_{μ}, each a positive multiple of 2B, where B = 2b_{grid}, b_{grid} is odd, and B is sufficiently large independently of the volume. Lengths in this lattice description are measured in units of the gauge lattice spacing. In physical units, use a_{0} = 1 and a_{i} = L^{−i} with L fixed and odd; the gauge spacing at depth N is a_{N}/2. Physical cubes have a common side length R that is an integer multiple of four, subject to further fixed divisibilities below; the rectangular estimates will state their period requirements explicitly. We may take B = 2L^{j_{0}} by choosing the fixed positive integer j_{0} sufficiently large after L; the grid planes are at b_{grid}+ Bℤ in gauge coordinates. Formulas are written on the covering lattice before the four periodic identifications and are periodized as specified below.

Lemma 118.1 (Uniform spectral gap of the Wilson kernel). There are c, C > 0 such that, under a sufficiently small restriction on plaquettes alone, c ≤ |H_{W}| ≤ C independently of the periods. The same assertion holds when the shifts traverse one link rather than two.

### 119. Locally sampled pairing fields and determinant-line orientation

[October, p. 918](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=918)

Lemma 119.1. Choose B sufficiently large and then the admissibility bound sufficiently small. All bounds are uniform in the periods. Use the same assignment rule under translation and between periods, so every term is a function only of its actual face data and the fixed grid choices. The contribution assigned to a plane fixed by reflection across that plane may be chosen separately real.

### 120. Layer regulator, reflection positivity, and Fock representation

[October, p. 925](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=925)

A single coupled integral must serve two different purposes. Its time-slab representation gives the reflection inequalities for pressure and replication in Proposition 131.2 and (134.6). Its Fock representation in Proposition 120.3 keeps track of the fermion state as the spacetime cutoff scales are integrated. Both representations use the site geometry and plaquette cutoff of (118.1), the pairing law, and the short scalar exponent just constructed.

In independent excitation coordinates, therefore, integrate the singlet Grassmann variables against a quadratic exponential with skew matrix −W̄^{−1}, divided by the Pfaffian of that matrix.

### 121. The quadratic gauge system under repeated blocking

[October, p. 934](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=934)

Blocking the nonlinear gauge field requires a quadratic reference problem whose coefficients stay local after arbitrarily many steps. The stationary potentials, their curvatures, and the comparison of fine and coarse energies must each gain specified powers of L in a single step. To distinguish these powers from constants depending on the block size, some estimates must be uniform before L is chosen.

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

After fixing the scalar transition coefficient, ordinary

### 124. Reference fields for the unrestricted RG step

[October, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=956)

The fermion projection and occupied-state section are defined on gauge fields satisfying a curvature cap, while the RG step integrates the noise over the full link group. We therefore need a measurable rule assigning a capped reference to every field, and a local comparison between two capped references that need not lie in the same sector. In both operations, the support includes every random or auxiliary choice used in evaluation.

### 125. An unnormalized bound for one RG step

[October, p. 963](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=963)

The identity (124.7) integrates over unrestricted fine links and produces a density on every coarse field. On either lattice the curvature can exceed the small-field threshold. We need a bound on the full regular correction that also accounts for the regions selected by the actual coarse exceptional-site tests. A contraction suitable for arbitrarily many steps will require a further projection onto the kinetic term and further normalizations.

Lemma 122.1 bounds those multiplicities by C_{J}, and likewise bounds the noise multiplicities. Chords below the two indicated thresholds use row bounds and contribute at most C_{L}t^{2} per row, with C_{L} now allowed to depend on W_{s}. The absolute matrix row bounds and (125.12) give the same bound for Z^{m}.

The Gaussian integrals should factor while their dependence on distant bonds remains under control. We therefore change variables with a finite-range approximation to the inverse square root of the affine quadratic form. The difference from the exact inverse square root and its effect on the determinant remain in the density. Throughout this calculation the active set and tags are fixed at the given geometry. All matrices use the ordinary real counting metrics on their rows and columns.

Lemma 125.5 (Affine cancellation). For selected rows of (125.21) whose anchors are farther than 50M from every exceptional location, on the good V domains of those short formulas and their buffers,

```text
(125.32)                            |(f + ℒa_{0})_{row}| ≤ C_{L}M^{q}t^{2}.
```

The same bound holds for normalized output derivatives through every stated order in this estimate. Within those buffers, the ordinary linearization in axial-gauge V charts of a_{0} agrees with the relative link increment of x_{∗} in (122.7), up to linear-kernel truncation errors C_{L}e^{−c_{L}R_{0}}. The increment is relative to the copy potential.

We separate the integrations of factors only after verifying that their complete dependency supports are disjoint. The connected expansion must therefore keep track of the gauge links, Gaussian variables, and auxiliary choices on which each local weight depends. At fixed sector Σ we start with the interaction containing 𝒮_{i} after the Gaussian substitution. We take the new base factor e^{−βS_{t′}^{cl}(V )} and the stated additions to v outside the Gaussian integral. All remaining factors are evaluated on the same field U of Section 125.4.

The estimates for ordinary vertices use supports before separate group factors are added, already including all query and status halos. Every required group intersection is therefore counted with that group factor present in the list. Samples in the support are integrated jointly as actual operands; a separate group sum is not introduced for each draw. This also covers a local term of a kernel whose general definition requires a complete capped field. That field may be completed on the actual lattice with its other output flags retained; the local term has the same value because all its queries remain inside its support. Intersections caused by the estimating halos are retained in the expansion.

Lemma 125.7 (Factorization on the output representation). With these expansions, whose absolute justification is given below, integrate every complete component to an even exterior polynomial W_{P}(V, ϕ′). Retain all masks, kernels, order histories, and its final output-flag test. The label P records the group factors with their geometry and assigned terms, the ordinary factor lists, and every required attached kernel, eligibility and resulting intersection. Ordered-list labels may be used with their occurrence factorials and multiplicities. Components are nonempty; there is no weight for the empty component.

To sum the connected expansion uniformly, we must bound every component containing a fixed site, with its exterior-degree weight and all the conditions on its fields. The same estimates must allow differentiation of the regular output. Fix the exponential rates for support in output boxes, with finite margins, before choosing L. Then take L sufficiently large. The bounds in fixed site units for kernels and paths may use rates chosen after L.

Lemma 125.10 (Attachments and continuity conventions). Use an output representation with the support rules of (125.4), its actual masks, and a forced bound of type (125.9). Suppose regular kernels are reexpressed so that the old exponent minus the new one, including changes of v and the base, is a sum of terms with the same flag-dependency rules, each requiring an actual flag on its support. The two regular calculations thus agree wherever those difference terms are absent. Assume that the additional terms have absolute formal-exterior site hit bound C_{L}M^{q}p^{q}g^{c} with c > 0, finite reserves in the support rates, and u sufficiently small. Then the density with all its indicators has the new regular representation and the same type of forced coefficients and bounds, allowing a finite loss of rate and a decrease of c_{L} > 0.

### 126. Taylor coefficients without indicators

[October, p. 996](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=996)

For the deterministic part of the regular data, we compute Taylor coefficients in the coarse links using the stationary fine field. The calculation also uses the Hessian in Haar tangent coordinates and the phase-fixed Fock transfer with its input graph. The output includes a Slater graph with two open ends. Here we omit the support indicators. The integrated-step estimate below justifies this Taylor replacement with the actual indicators restored.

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

Proposition 126.2, summing the terms removes the dependence on tree choice, including in the Fock phases and graph transfers. Individual coefficients at the origin can still depend on the tags. The saddle cutoff used for (128.4) may also depend on them, but its chart boundary cannot affect these coefficients.

### 129. Cumulative kinetic shifts

[October, p. 1016](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1016)

Tuning the bare coupling involves a sum of kinetic shifts, one from each step. A bounded error at each step could accumulate in that sum. We instead express the deterministic correction beyond the logarithm as a difference of regulated endpoint terms. Intermediate endpoints then cancel, even though the determinant coefficient of an individual step need not be universal. Use the deterministic data of Proposition 126.2, with z = 0 in the Fock map and all its actual scalar conventions. The conjugation laws there imply that only the real part contributes to the kinetic coefficient. Keep the gauge dilation n, which may be 2L on the first step, distinct from the spin dilation l = L. In every stationary calculation below, use the analytic predictor branch at the germ.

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

Proposition 136.2 (One-tile remainder). For j ≤ J_{1}, the exact regular marked logarithm can be represented with the tile polynomials W_{j,T} as transported tensors on the actual links and slot fields, with indicators for the smaller good-field threshold. Upon restricting markers to one tile, the remaining regular terms have total cost at the radii (135.15) and the new cover norms bounded by

```text
(136.3)                                 C_{J}^{C′_{∗}J_{2}}(p^{−T_{∗}} + g^{c}),
```

for some c > 0. Each polynomial may use one common hull for its label set T, of radius C_{Q}𝔐_{k−j} about one marker anchor, with C_{Q} fixed before L. The multi-tile bounds at (135.15) and the stronger forced estimates hold simultaneously.

At j = J_{1} all ancestors of a tile fit in one region Q_{t} of radius of order C_{Q}𝔐. For type A, their initial diameter before projection was O(r_{k}). We may therefore align the indicators on this common region once more. Use the continuum Wick-normal alphabet with covariances c_{g}, c_{f} from (135.7), evaluating radial-gauge slots on linear closed curvature jets.

### 137. Short-distance correlations and independent local fields

[October, p. 1074](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1074)

The replica bounds (136.10) concern the actual lattice operators. The type A calculation, however, puts them on the observation lattice, whereas the continuum test sums use the finer microscopic grid. We must move the insertions between these grids before comparing the resulting distributions with free fields.

### 138. Exact equations and the number of local fields

[October, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1078)

Fix a finite system of local fields from Section 134, possibly including several integer upper bounds on engineering weight. Use its separated distributions first at each admitted fixed period and then in infinite volume, in the prescribed order. At each weight bound D, identify a vector of reference labels with zero when inserting it against every separated word from the system gives zero after all positional smearings. This includes the one-point test with no spectator. The resulting space is the physical field quotient.

Lemma 138.1 (Relations among the local fields). For each field system through weight D, the construction gives a linear subspace 𝒩_{N,R} of its reference space at cutoff N with dimension e_{D}. At placements with fixed positive interior margins in the physical replica cells of Section 134, the physical field matched to v ∈ 𝒩_{N,R} satisfies

```text
(138.1)                          Z_{s}(O_{N}(D, v)) ≤ C_{R,L,s}L^{−γN}|c_{N}|.
```

Here c_{N} is that physical field’s own initial coefficient vector, after the marked initial estimate. This is an ultraviolet estimate at fixed R: take N sufficiently large for the period, the finite demands, and the placement margins. Along further common subsequences, the limiting subspaces are exactly the null space of the physical field quotient.

The stress and Ward identities require distributional position derivatives of the observable fields. Within the available engineering weights we represent these derivatives by matching actual lattice differences to the normalized fields, then testing the identity on separated configurations.

Lemma 138.2 (Derivative fields). A field in the system with integer weight bound d < D is also represented in the D system whenever both are used. Each first distributional position derivative of that field is represented in the D system as well. These identifications hold in the separated hierarchy, using common further subsequences also at each fixed period before the volume limit. They preserve the stated transformation symmetries.

### 139. Tensor and vector fields for the stress-exchange test

[October, p. 1084](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1084)

Free gauge and fermion stresses are separately conserved. To test whether the coupled fields exchange momentum, we compare the divergences of symmetric tensors with their free values and resolve the terms of order g. This comparison requires all tensors with the prescribed symmetries, as well as all vector fields that can occur in their divergences.

Restrict to operators invariant under the flavor group 𝒟. Along with the proper signed coordinate permutations, use the linear flips r_{t}^{ch} = Θ_{t}𝒞. Their action on jets follows from (120.4) and (118.2), with the spin conjugation in 𝒞. A single flip exchanges the chirality slots and transforms the spatial arguments. Two flips give the corresponding spin lift up to a sign, which cancels on even fields. These operations consequently act as the signed coordinate symmetries on the even hierarchy.

Imposing the free linear equations reduces the tensor and vector spaces in different ways. We count the surviving directions and compute the kernel of divergence at zero coupling. The conserved gauge and fermion stresses in that kernel are the directions whose fate at first order will distinguish the coupled theory.

### 140. First-order control of tensor and vector fields

[October, p. 1087](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1087)

The free comparison controls the divergence matrix up to an error that tends to zero, but the two force contributions to the divergence are of order g. We need the coefficient of g and an error smaller than g. To obtain them, we follow the tensor and vector insertions through an interval of order log(1/g) RG steps above the observation scale. Proposition 143.2 uses these estimates to identify the two independent forces.

Lemma 139.1 shows why a growing interval is possible here. Apart from the unit, the two channels contain no fields below their leading engineering weight. The homogeneous part of the transfer may therefore use C_{J} per step, while the first-order contributions generated along the way and their errors may use constants chosen after L. Lemma 140.1 gives this estimate for the equation calculation in Lemma 141.2. Because the more precise representation can distribute the local terms differently from the representation in Lemma 134.1 and Proposition 133.1, Lemma 140.2 compares the coefficients read from these two representations of the same marked density.

The Taylor coefficients and the Wick normalization are read from local terms. The refined kernel expansion and the ordinary source expansion may use different such terms for the same insertion. We compare what the two procedures give when their marked densities are equal.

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

Proposition 141.1 (Joint introduction of the equation operations). At index j, these operations define exact marked data whose complete size for one insertion is at most C_{L}g^{−B_{e}}, for a fixed power B_{e} chosen after B_{q} and before L. The previous vacuum and marked data satisfy Sections 133–134, with the required support reserves and extra regular derivatives at this initialization.

A fill query may encounter a cluster of any size. Its buffered support already meets a flag at the relevant fill mark, because the fill threshold is larger than the flag threshold. The cluster continues only through further marks within the fixed query range. Enlarging the corresponding covering K terms and repeating the overlap rule therefore includes every additional fill dependency. On the completed component require that every actual flag there is accounted for by its selected K terms; otherwise assign zero. Every legal contributing selection has this property. A component without a K term instead carries the regular no-flag indicator on its full support.

Lemma 125.10, with a sufficiently small marker radius u_{j}^{B_{∗}}. The unmarked K norm is exponentially small in p_{j}^{2} by Proposition 130.1 and the preceding actual steps. In the one-insertion calculation, every exceptional term from Proposition 141.1 contains an old unmarked K. It therefore retains this stronger bound, even when its estimate includes υ_{j}. Restoring the indicator and marker weights still leaves these terms within (141.4).

Other unscaled scalar exponent derivatives have at least two fields in this vector test after multi-plication by the marked curvature. For the phase current this follows from color invariance at the origin. They are within the error. The derivative of the curvature stencil itself has the same bound because the vector channel has neither a scalar constant nor an invariant single Lie-algebra slot.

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

Integrating the stress around an insertion gives a field in the same physical system. Modulo the identity, the conserved stress spans a line whose scale and orientation are still undetermined. We fix them by comparing the annular response with its free value and using trace invariants of a rotation triple. We then determine the angular algebra and identify the translation action with differentiation.

Proposition 137.2 gives the joint free limit in these finite systems. Means converge by the same estimates when centering is used.

### 146. Continuous Euclidean symmetry from the stress tensor

[October, p. 1128](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1128)

The local Ward identities account for the angular response at each insertion. When these identities are combined, a flux remains through an outer annulus. A global rotation identity requires that flux to vanish in the infinite-volume limit. We prove the vanishing for collinear insertions and extend the resulting identity by analyticity.

The spectral estimates constrain the flux through the stress autocorrelation at small period frequencies. Conservation controls its divergence there, up to a term supported where the two stress insertions coincide. We first remove the corresponding local term.

### 147. Vacuum selection and retention of local fields

[October, p. 1134](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1134)

Write S for the 𝒲_{4} hierarchy of Propositions 145.1 and 146.1, together with the spacetime derivatives constructed there. It contains every fixed separated product in this system. Take y = x^{4} as time. Let R_{g} be the proper rotation action on labels, Θ the full time reflection, and J its antilinear label part. For a rotation g in a time-space plane, acting on both positions and labels, Θg = g^{−1}Θ.

### 148. Relativistic local observables

[October, p. 1142](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1142)

On a component with a unique vacuum the ordered Euclidean fields can be continued to real time. The even fields must act in a common positive Hilbert space, and the field distinctions already detected by separated Euclidean tests must persist under continuation.

Proposition 148.1 (The relativistic theory). Choose a component ξ whose vacuum is unique, as in Proposition 147.2. The hierarchy S_{ξ}, with the field, derivative, and proper rotation conventions above, has a Wightman realization given by its ordered-time boundary values. Its algebra contains the specified even fields and has a positive Hilbert space, a common dense word domain, proper orthochronous Poincaré covariance, spacelike commutativity, and forward-cone spectrum. The vacuum is cyclic and unique.

The same result gives convergence when some gaps remain fixed. The half-space frequency support follows by sending one gap to infinity. The Euclidean rotation identities continue to Lorentz Lie identities: the time-space label generator becomes −iS_{ω}, which commutes with J because J is antilinear and anticommutes with S_{ω}. The trivial 2π spatial action allows the integrated representation to descend to the proper orthochronous Lorentz group.

### 149. Common parameters

[October, p. 1144](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1144)

Proof of Theorem 116.1. For each stated generation count, all estimates must hold on one regulator and one trajectory. In particular, the accuracy needed in the growing observation windows must follow from a single choice of L for all later probes.

Choose E_{∗} in (135.15) using the choices in (135.14) and the required reserves. Restoring one tile’s markers in the principal comparison of (136.11) has largest factor p^{m_{∗}(E_{∗}+λ)}. Require T_{∗} > m_{∗}(E_{∗} + λ) + 6, with enough margin for (135.4) by taking its finitely many σ values sufficiently small. At these fixed powers, choose n_{f}, n_{g} so that both truncation terms in (135.11) fit after every required probe-coefficient factor. Its g^{c} term fits all these fixed p-power tests. Only the specified finite systems are used. Later differentiation of the hierarchy on nested annuli requires the already established normalized annular relations and further applications of the same separated-product bounds to the fixed normalized field generators.

## VII. Chiral SU(5) · November

### 115. Overview of Part VII

[November, p. 923](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=923)

Consider an SU(5) gauge field coupled to three generations of left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with no Higgs field. These are the Georgi–Glashow SU(5) representations for the fermions of one Standard Model generation [20]. Wang and Wen proposed a lattice realization of these fifteen Weyl components per generation using a gapped mirror boundary [74]. Here all three generations couple to the same gauge field. We construct a four-dimensional continuum theory of local gauge-invariant observables. Three-point functions of currents that change generation distinguish the left-handed spin contraction from the right-handed one in each color representation. To see the gauge and matter fields interact, we measure a current in one region and a gauge-invariant pseudoscalar quadratic in the curvature in another. We find an open set of spacelike pairs on which their connected correlation is bounded away from zero. Along the same lattice sequence, screening by the fermions reduces the leading coefficient of the fitted inverse squared coupling from 55/3 to 43/3 over long ultraviolet intervals.

### 116. The lattice theory with three chiral generations

[November, p. 926](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=926)

There is one measure over the gauge links, common to all the fermions. In the overlap formalism, fermion insertions enter as operators between the two filled states [77]. We use the formulation with a fixed reference state [78]. The other state depends on the gauge field, and its phase matters because matrix elements at different gauge fields will be added. We give the finite prescription first. The estimates that allow its cutoff and volume to vary will then refer to this same integral.

Lemma 116.1 (Color and generation indices). The two color representations are irreducible and inequivalent. Their sum, with any generation multiplicities, admits no invariant complex bilinear mass form. In each representation the adjoint occurs once in the space of endomorphisms. An adjoint-valued bilinear containing one conjugated fermion can mix generation indices within either color representation.

Lemma 116.2 (Wilson normalization at the bare scale). The masked action is gauge invariant and is unchanged by translating, permuting, or reversing the lattice axes. In a neighborhood of the identity w(u) − Q(F(u)) = O(‖u − 1‖_{F}^{6}). Its derivatives of orders zero through five at the identity vanish.

Hernández, Jansen and Lüscher proved a uniform Wilson-kernel gap under a sufficiently small plaquette bound and exponential locality of the overlap operator, including its dependence on the gauge links [82]. We first check the gap for the two-link hops in both matter representations. We then estimate sums over the supports of the projector and its link derivatives. These bounds will enter the estimate on the variation of the phase in Proposition 117.4.

Lemma 116.3 (Uniform spectral gap of the Wilson kernel). There are c, C > 0 such that, for every admissible gauge field with sufficiently small plaquette bound, c𝟏 ≤ |H_{W}| ≤ C𝟏 independently of the periods. The same assertion holds when the shifts traverse one link rather than two.

The spectral gap controls the norm of the occupied projection.

### 117. Fixing the phase of the chiral determinant

[November, p. 933](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=933)

Local frames and their measure. A frame a assigns a unit vector of the fundamental ℂ^{5} to every gauge site. Write ‖∇_{U}a‖_{∞} = max_{z,μ}‖U_{μ}(z)a(z +μ̂)−a(z)‖. The phase construction requires many frames with small ‖∇_{U}a‖_{∞} for the same U. It also requires paths between frames on which the paired Fock vectors remain nonzero. We give the same auxiliary unit vectors two roles. They define a probability measure on frames, and they provide common endpoints for the comparison paths. The bounds below depend on the maximum plaquette deviation ϵ in operator norm, in the fundamental and matter representations. The plaquette restriction on the gauge links ensures both bounds after reducing the bare threshold, since both representations are Lipschitz on the compact group.

### 118. Lattice measurements and the exact change of resolution

[November, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=941)

We can now evaluate insertions. Let A(U, V ) be an operator on the finite Fock space with bounded measurable coefficients of the two link configurations. The second link argument will enter when short-distance fluctuations are integrated out. At the bare scale both arguments equal U wherever the density is nonzero. An elementary fermion operator creates a positive-spin mode with a^{†}(u) or removes a negative-spin mode with its usual annihilation operator a(v). A mode index specifies the matter site, the color representation and a basis vector in it, the generation and the spin component. Products retain their indicated order. The gauge-invariant observables used for reconstruction belong to the even part of the algebra generated by these operators and local link coefficients.

Lemma 118.1 (Finite insertion algebra). Two even insertions in this algebra commute, including when their site supports intersect. Gauge-invariant insertions are well defined under independent changes of gauge frame at the sites of the torus.

### 119. The effective density after one lattice integration

[November, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=956)

For fixed blocking parameters, the integral that produces a coarser density is linear in the incoming Fock state. Its action on local interactions is nonlinear. Even when the incoming interaction is a sum of short-range terms, integrating their exponential couples terms that involve the same fluctuations. In the chiral theory a second effect occurs. The occupied one-particle space changes with the links, so integrating out fine modes changes both the coefficient and the occupied state of the remaining fermions. We keep these two changes separate.

Lemma 118.5 shows that the filled bra pairs this integral to the fine vacuum reading, since the kernel is normalized in the coarse links. The same operation on a marked integrand is used below for local insertions.

Theorem 8.1 bounds this metric above and below and gives exponentially decreasing kernels for it and its inverse, uniformly in the number of preceding steps. At the bare scale Lemma 116.2 identifies the required quadratic term, including its color normalization, with the Wilson quadratic term. At later scales the metric and the transported curvature coefficients are precisely the gauge data entering S_{s} in (118.10).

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

Kikukawa and Usui proved link-reflection positivity for free overlap Dirac fermions and, in the Weyl case, for observables generated by the projected fields q = P_{−}ψ and q̄ = ψ̄P_{+} [91]. We use this restricted fermion algebra. For the interacting SU(5) theory, we establish reflection positivity of its continuum correlations by the auxiliary-integral comparison below. Creutz showed that a hard admissibility cutoff precludes a positive one-step transfer matrix for a pure gauge theory whose nonnegative single-plaquette weight is analytic near the identity and piecewise smooth elsewhere [92].

Lemma 125.1 (Positive reflected forms for the auxiliary integral). At a finite admissible volume and bare cutoff of the auxiliary theory, let 𝒩̃ denote its unnormalized integral. For bounded even insertions F, G supported in ℬ(p, 0),

```text
(125.3)       𝒩̃((Θ_{p}F)G) = lim_{l→∞} ∑_{α,β} ∫ \overline{K_{l}[F]_{αβ}(x_{0}, x_{1})}K_{l}[G]_{αβ}(x_{0}, x_{1}) dν(x_{0})dν(x_{1}).
```

The kernels K_{l} are the one-half amplitudes for l auxiliary time slices. The two channel indices record the fermion hops at the two boundary planes. In particular 𝒩̃((Θ_{p}F)F) ≥ 0.

The Gram representation is a statement about the auxiliary integral at the cutoff. We must show that it determines the sign of the physical correlations at fixed resolution. This requires an auxiliary sequence that actually enters the domain of the physical RG estimates. We first construct it at finite cutoff, then compare the two normalized integrals.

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

### 126. Transporting local insertions through the lattice integrations

[November, p. 1022](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1022)

The local fields will be specified by measurements on the lattice. A measurement at a prescribed resolution must give the same answer when evaluated on a finer lattice and carried through the intervening integrations. The density identity (119.3) tells us how to transport a measurement in the presence of a source. To use it in the reverse direction, we must find fine sources that produce prescribed coarse measurements. Two matters require care. Interactions mix fields of different dimensions, and the integration of a product creates terms that are absent when its factors are integrated separately.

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

Lemma 125.2 and the depth choice M_{i}^{5} ≤ n_{k} transfer its root bound to the reflection-positive auxiliary integral, as in Section 128.2. If the two choices share a source label, compare each to a third birth with an independent label and let its cost tend to zero.

### 130. Independent fields and their normalization

[November, p. 1063](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1063)

The free equations give a count to aim for. To obtain an upper bound on the number of interacting fields we need identities in the coupled lattice integral itself. Two exact identities supply them, one for a gauge link and the other for a fermion leg. Their Taylor coefficients give the free equation directions identified above. The local fields defined by those coefficients can nevertheless acquire a multiple of the unit under renormalization. We keep that multiple until we center the field.

The upper bound allows a physical equation to identify more columns than the free equations identify. To exclude this possibility we measure a full matrix of reflected two-point functions. The ultraviolet limit must be taken at a separation large in lattice units even though it tends to zero in physical units. The two requirements leave room to compare the lattice operator first with a point field and independently with a free Wick polynomial.

The stress-tensor Ward identity will use a three-point function integrated over configurations where one coordinate orders the points.

Both conclusions also hold for convergent sequences of label vectors. In particular a smooth test for a triple can have compact support in a strict ordering patch for one axis, even if two coordinates coincide along another axis.

### 131. The total stress tensor

[November, p. 1075](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1075)

In the free ultraviolet theory the gauge field and the two matter representations have separately conserved stress tensors. Any linear combination is conserved, although only one combination translates all three sectors by the same distance. We shall fix this normalization inside the interacting

### 132. Conserved tensors and their normalization

[November, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1078)

The divergence of a dimension-four tensor is a dimension-five vector. We can therefore look for a conserved tensor in the finite-dimensional field spaces already constructed. A count of tensors and vectors will supply at least one nonzero conserved tensor. The same calculation gives a compatibility condition on the derivatives of a tensor. We will use it when the flux of one conserved tensor acts on another.

The representation π makes it possible to count fields that a proposed partial translation would leave fixed. If any sector were missed, there would be more symmetric tensors made from the missed sectors than vectors available for their divergences. At least one such tensor would then be conserved, which is incompatible with the action of the left unit on conserved tensors.

### 133. Infrared stress estimates and rotation covariance

[November, p. 1089](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1089)

The local stress identity evaluates the angular flux near an insertion. For a rotation of an entire correlation function we will have to estimate the same flux arbitrarily far from every insertion.

An off-diagonal stress component changes sign under reflection in either of its two indices. A diagonal component is even in every axis, so the mixed-sign estimate does not directly control its spectral measure near zero energy. Conservation relates two temporal derivatives of its two-point function to correlations of the other stress components. We use this relation twice. The three resulting expressions have alternating signs in the spectral representation, which gives the gain in powers of the frequency width needed for the angular Ward identity.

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

The chiral projection in the regulator fixes which fermions enter the functional integral. We now identify an observable consequence in the vacuum selected from that integral. Within either color representation, a color-singlet bilinear can remove a fermion of one generation and create one of another. Three such bilinears can change the generation cyclically and return to the initial generation. Fermi statistics, together with the order of the changes, then fixes a spin trace in their three-point function. We compute that trace and show that it controls a measurement at separated points in the selected vacuum. A second, purely gauge observable will show that the gauge field continues to fluctuate in the same vacuum.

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

### 140. The continuum theory and its lattice origin

[November, p. 1140](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1140)

Theorem 115.1 concerns one vacuum on one sequence of bare lattices. We follow this choice from the tuning of the gauge coupling through the reconstruction of the fields and the measurements that distinguish their vacuum. Proof of Theorem 115.1. Choose the provisional reference inverse coupling high enough to exceed the prescribed lower bound throughout the tuning interval. Start with the gauge and matter lattices of Section 116, with three copies of each color representation on the matter lattice. The local projection and the comparison of phases fix one occupied state at every allowed microscopic gauge field. The numerator with local matrix insertions and the denominator with the identity use the same pair of fermion states and the same gauge weight. The exact integration rule (119.3) applies to both at every coarser resolution. When a coefficient or an insertion uses a repair of the gauge links, the repair used in that integration is shared by all its factors.

### 141. From the Wilson lattice to continuum fields

[November, p. 1143](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1143)

A continuum measurement requires a prescription for inserting the same field on lattices of different spacings. In the three theories considered here, the block integration that changes the action also transfers the insertions. Fixing their normalization at a physical length then allows us to compare measurements as the cutoff is removed. What survives this comparison depends on the theory. In pure Yang–Mills theory we can resolve a product of nearby fields by measurements made outside it. With dynamical fermions we can also ask how correlations of color singlets reveal the masses, handedness and interactions of the underlying matter.

Proposition 108.3 gives sufficient conditions for transferring the axial identities to ordinary Wilson pion insertions.
