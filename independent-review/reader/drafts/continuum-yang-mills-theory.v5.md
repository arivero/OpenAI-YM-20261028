# Continuum Yang–Mills theory · working abridgment v5

Passages from the November manuscript follow its original section order. Section numbers refer to the original. The links identify the source PDFs. The final paper gives a continuous exposition and typeset equations.

## The question and the construction

### 1. Introduction

[November, p. 4](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=4)

Yang–Mills theory, introduced in 1954 [9], generalizes Maxwell’s electromagnetic theory to non-Abelian gauge groups. It supplies the fundamental forces of the Standard Model, with gauge group SU(3) for the strong interaction and SU(2) × U(1) for the electroweak interaction. In Parts I–V of the present work, we study pure quantum Yang–Mills theory, which contains only gauge fields and their mutual interactions, omitting matter and Higgs fields. The Yang–Mills Millennium problem asks for a rigorous construction of this theory in four dimensions (for every compact simple gauge group) and for a proof of a positive mass gap [1]. Our construction addresses the existence part: we construct continuum field correlations as limits of lattice models and obtain from them a nontrivial relativistic quantum theory with nonnegative energy. The harder task of proving a mass gap, meaning a strictly positive lower bound on energies above the vacuum, remains open. In Part VI, we also construct six-flavor quantum chromodynamics (QCD), the theory of the strong interaction with all six quarks of the Standard Model. In Part VII, we construct a theory of local observables for an SU(5) gauge field coupled to the chiral fermion representations of three Standard Model generations.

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

This action is also invariant under compactly supported gauge transformations: the field-strength term is unchanged, and the source term changes by

```text
(2.11)                            ∫ dλ ∧ ⋆J = − ∫ λ d ⋆ J = 0,
```

by current conservation. On a finite time interval [t_{i}, t_{f}], however, a gauge function that is compactly supported in space but need not vanish at the initial and final times gives a nonzero boundary term:

```text
(2.12)           Δ_{λ}S_{M} = Q_{λ}(t_{f}) − Q_{λ}(t_{i}),      Q_{λ}(t) = ∫_{ℝ^{3}} ρ(𝐱, t)λ(𝐱, t) d^{3}𝐱.
```

In quantum mechanics, Lorentzian path integral contributions are weighted by e^{iS_{M}}. It follows that, for transition amplitudes between quantum states to be invariant under gauge transformations, the initial quantum state needs to be multiplied by the phase e^{iQ_{λ}(t_{i})}. Similarly, because the final quantum state appears antilinearly in the transition-amplitude inner product, it needs to be multiplied by e^{iQ_{λ}(t_{f})}.

For correlation functions of separated elementary field insertions, the leading “tree-level” connected contribution is finite. However, higher-order Feynman diagrams include loops of Gaussian two-point functions, or propagators, connecting different interaction vertices. When two interaction points approach one another, the propagators joining them and their derivatives become singular. Integrating over arbitrarily small separations can therefore produce an ultraviolet divergence.

The difficult part is removing the lattice regulator and obtaining a continuum theory. As a → 0, the bare coupling must be tuned and the lattice observables renormalised so that physical normalisation conditions remain fixed. Asymptotic freedom guides this tuning, with g_{bare} → 0, but does not by itself establish a continuum limit. For pure Yang–Mills theory, we first remove the ultraviolet cutoff in a sufficiently large periodic box and then take an infinite-volume limit along a common subsequence of box sizes. We must show that the resulting correlations define a nontrivial relativistic quantum field theory.

### 3. Objects and conventions

[November, p. 14](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=14)

We specify how the cutoff fields are normalized and what their continuum correlations must satisfy. These conventions fix the meaning of the existence theorem, from the finite Wilson measure to the fields in a vacuum representation.

To compare Wilson measures at different cutoffs, we describe them on a common sequence of lattices. The same sequence specifies the coarser lattices used at each step of blocking.

Definition 3.1 (Blocking histories). The successive exact representations of a fixed cutoff measure form a blocking history. Its levels descend from the bare level N. The physical spacings and smoothing indices satisfy

```text
a_{j−1} = L_{j}a_{j},     L_{j} odd,  L_{j} ≥ 3,     J_{j} ≥ 4,     0 ≤ J_{j} − J_{j−1} ≤ 1.
```

The step from m to m − 1 uses the block ratio L_{m} and the smoothing index J_{m}. The current quadratic data at level j also carry the index J_{j}, including at the bare level. We write

```text
M_{m,r} = a_{m}/a_{r}  (m ≤ r ≤ N),     M = M_{m,N}
```

when the endpoints of the full dilation are understood. Except for physical spacings and their ratios, coordinates of a same-level lattice function are measured in native site units.

At each cutoff we need a common set of labels for the local polynomial fields. Radial gauge gives two gradings of these labels, one by engineering weight and the other by the number of curvature-jet factors.

The coefficients of a microscopic cylinder vary with the cutoff. We identify the same field at different cutoffs by prescribing its coefficients after exact transfer to a common reference level. This fixes finitely many coefficients while retaining the full transferred insertion, including its remainder.

The discrete lattice symmetries fix the adjoint on the cutoff fields. We express their action in reference coordinates and use that adjoint to formulate reflection positivity for the limiting correlations.

Two labels describe the same local field if no separated correlation distinguishes them. Passing to the quotient by this relation gives a field space at each weight and lets us represent positional differentiation by maps between these spaces. The free Maxwell fields give the dimensions against which we compare them.

We normalize the stress tensor by its flux across a shell enclosing a local insertion. Its translation flux differentiates that insertion, and its angular flux generates rotations. The identities below specify both actions and the continuous Euclidean covariance asserted in the theorem.

Phase retention means that S^{α} has the same covariance, reflection positivity, separated identities, and inclusion maps, and that every nonzero class in 𝒲 is detected by some finite separated exterior correlation in that phase. In the boundary realization, a label whose field operator vanishes on the field-word domain must already be zero in 𝒲.

The same analytic function gives the Euclidean correlations at ordered imaginary times and the tempered Minkowski distributions at its real boundary. Positivity of the boundary distributions then gives the Hilbert space on which the local fields act.

### 4. Main theorem

[November, p. 22](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=22)

The main theorem identifies the continuum fields obtained from the Wilson cutoff measures. We first specify the lattice spacings and the running coupling along the chosen trajectory. The reconstruction criterion can then use those data as hypotheses independently of the existence theorem.

Definition 4.1 (Wilson trajectory data). Wilson trajectory data consist of a length schedule, an admitted period list, Wilson cutoff measures, and selected blocking histories in the sense of Definition 3.1, with the following properties. The lengths satisfy a_{0} = 1 and a_{m} = a_{m−1}/L_{m} for every m ≥ 1, where each L_{m} is odd and at least three, and a_{m} ↓ 0. They also satisfy a_{m} ≥ c_{∗}a_{m−1}^{2} for every m ≥ 1 and some c_{∗} > 0. With s_{m} = log a_{m}^{−1}, they satisfy log L_{m} = o(s_{m−1}) as m → ∞. The schedule is independent of R, and the admitted periods form an unbounded list of integers divisible by four.

Theorem 4.2 (Euclidean Wilson construction). For the compact group and faithful unitary representation fixed above, there exist Wilson trajectory data and local cylinder fields with the following properties.

(1) Cutoff measures and running coupling. The trajectory data satisfy every condition of Definition 4.1. At each fixed admitted period, the normalized represented vacuum data and the effective couplings at every fixed level have full ultraviolet limits. The bare coupling giving the prescribed reference value is unique among the admissible real trials; its local analytic dependence and the corresponding fixed-period correlation limits are as in Proposition 34.1.

(3) Local fields, stress, and a vacuum phase. The quotients 𝒲_{≤d} by separated null labels form the compatible differential system (3.7) and have the graded ranks (3.8), with the real ℌ- representations identified in Theorem 30.1. They carry the continuous O(4) action described in §3.6. The hierarchy has a normalized local stress tensor through weight four, satisfying (3.9). Every character α of the commutative ground algebra defines a vacuum phase S^{α} of this same continuum hierarchy. Each phase retains those symmetries, positivity, separated identities, inclusion maps, and every nonzero local field class. Its translation-invariant vacuum is unique. A character is chosen only after the continuum hierarchy is constructed and is used for the entire field system. The construction also satisfies the uniform bounds for arbitrarily many reflected copies of each fixed finite pattern and for the corrected detector polynomials, in the precise forms used in the phase argument and stated in §42 and (5.2).

Parts I–V use the original periodic Wilson law and one common admissible schedule. The volume limit remains subsequential; equality of distinct phases and uniqueness of the unselected vacuum are not asserted. There is no mass-gap claim. The dimensional comparison uses the specified continuation and physical projection of composite operators, and concerns separated configurations. The contact prescription does not identify arbitrary dimensional minimal-subtraction contact terms or assert arbitrary multiple-contact Ward identities. The real-time comparison is restricted to the domains and orders just specified.

Parts I and II construct the Wilson family and its renormalized correlations, including the full ultraviolet limit at fixed period. Part III reconstructs the relativistic theory and proves vacuum uniqueness in every character phase. Part IV constructs the OPE, treats nested products and contact extensions, and compares the coefficients in a position-space scheme. Part V relates this scheme to conventional subtraction prescriptions and derives the further perturbative and real-time consequences. In Section 94 the proof chooses one schedule meeting these finite requirements simultaneously. The continuum reconstruction it uses has the following general form.

### 5. Euclidean reconstruction criterion

[November, p. 24](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=24)

Continuous rotations can be recovered from local information about the Euclidean hierarchy. We first state the three groups of hypotheses that imply rotation covariance. We then give the additional hypotheses needed to reconstruct the relativistic theory from the Wilson correlations.

Hypothesis 5.2 (Cutoff family and extracted hierarchy). Use one set of Wilson trajectory data as in Definition 4.1. Use microscopic gauge-invariant cylinder labels with the exact reference normalization of §3.3: the readout is that of the placed and blocked one-insertion density, including the global unit and weighted canonical coordinates, while projection-null regular terms and forced terms remain separate. The labels have the stated translations, signed-coordinate symmetries, and conjugation, including the tensor sign in time reflection.

Hypothesis 5.3 (Differential hierarchy, stress, and weak comparison). On the same limiting hierarchy S, assume Hypothesis 5.1. Its real spaces W_{≤d} are the real forms of the present quotients 𝒲_{≤d} by separated null labels, with their injective inclusions. The stress is represented through weight four. In particular, these assumptions include the exact derivative identities, local translation and centered angular flux maps, free graded ranks, and weak comparisons of positional jets, including at collinear separated points and for the normalized stress limit.

Hypothesis 5.4 (Wilson cell positivity and replicated bounds). Tile an even-period cutoff torus by axis-aligned cubes of physical side 𝔰, an integer number of cutoff steps, with R/𝔰 even. A link seam passes through link midpoints; in the link tiling, 𝔰 is an odd number of cutoff steps and the initial cell is centered at a site. A site seam passes through sites, and the cell centers may then lie at half-steps. Other parities are allowed when the seam reflections are actual lattice symmetries. On these tori assume coordinate reflection positivity on site seams for strictly interior cylinders and on link seams, together with the full-array chessboard inequality (23.10). It applies to every translated tiling, to independent cylinder-polynomial entries in its cells, and to their reflected color and tensor components.

## I. The Euclidean measure and its continuum limit

### 6. Overview of Part I

[November, p. 29](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=29)

We begin by building the family of lattice theories from which the continuum Yang–Mills fields will eventually emerge. At any fixed lattice spacing, the Wilson model defines a probability measure in a finite box with periodic boundary conditions, and its plaquette action discretizes the classical Yang–Mills action. The challenge is to relate Wilson models at progressively finer spacings, adjusting the bare coupling while keeping their physics at a fixed reference scale under control.

To describe these theories at a common physical scale, we coarse-grain each fine lattice to the reference scale using the real-space renormalization group (RG). At each RG step, we introduce links on a coarser lattice and obtain their effective action by exactly integrating out the fine links. The one-step stability estimate ensures that this coarse-graining succeeds from arbitrarily fine starting lattices: after each step, the local interactions in the effective action satisfy the bounds required for the next. We choose a common sequence of lattice spacings and tune the bare coupling for each starting lattice to impose the same renormalization condition, a prescribed coupling at the reference scale. Within this family, the bounds on local interactions at any fixed scale are uniform in the ultraviolet cutoff and volume. Part I also proves convergence at fixed volume. In each sufficiently large admitted periodic box, the effective coupling and the normalized local interactions at any fixed RG scale converge along the full sequence of ultraviolet cutoffs. Part II supplies the source estimates needed to construct local observables and obtain convergence of their continuum correlation functions.

Coarse-graining. On the lattice, link variables describe parallel transport between neighboring lattice sites. A plaquette U_{p}—the ordered product of links around an elementary square p—measures the curvature over that square, and the Wilson action favors configurations in which these products are close to the identity. When we pass to a coarser lattice, we want its links and plaquettes to describe transport and curvature over longer distances. We construct each coarse link from the transports along several nearby paths on the fine lattice.

Once we have chosen a representative value, we use it to define a probability distribution for the coarse link that favors nearby values. Denoting the fine links by U and the coarse links by V , for each fixed U we construct the probability distribution K(dV | U) for all the coarse links, including the average over any shared random choices used to obtain the representative values. K preserves both gauge symmetry and lattice symmetries, and is normalized so that its integral over V is 1 for every U. The probability measure on the coarse lattice is then

```text
(6.1)                         μ_{coarse}(dV ) = ∫ μ_{fine}(dU) K(dV | U).
```

Equivalently, we first draw a fine configuration from μ_{fine}, then draw the coarse links according to K(dV | U). The two successive draws define the probability distribution μ_{fine}(dU) K(dV | U) for the fine and coarse links together. Because K(dV | U) is normalized for every fine configuration U, integrating this distribution over the added coarse links leaves the original fine measure unchanged. Integrating out the fine links instead gives the coarse measure in (6.1). This is the sense in which the RG step is exact.

In regions of small curvature, we fix a local tree gauge. The stationary expansion near the identity identifies the leading classical curvature terms; its quadratic fluctuations give the one-loop determinant and the leading logarithmic running of the coupling. To bound the exact integral, we use a local Gaussian reference whose mean and covariance are constructed from linearized equations on finite windows. At fixed coarse links and auxiliary choices, its typical fluctuations have size g and its covariance has finite range. Exact density-ratio estimates control the difference between this reference and the original integral. The resulting local bounds are independent of the number of preceding RG steps, and Gaussian tails control large amplitudes.

We can therefore repeat the argument on the coarser lattice. To continue through many scales, each spacing ratio must be large enough to reduce the inherited remainder, and each actual coupling must remain within its allowed interval.

The choice of lattice spacings follows the order of choices in the stability estimate. For any fixed number of link derivatives and any prescribed rate of spatial decay, we fix the required local prescriptions and analytic widths, then choose the spacing ratio large enough to suppress the inherited remainder. At that fixed ratio, sufficiently weak coupling controls the new interactions. The comparison couplings ĝ_{m} become smaller toward finer lattices. At those finer scales, the weaker coupling lets us control more link derivatives and establish faster spatial decay. The bounds on ε_{m} allow us to choose a common sequence of spacings for which these estimates hold throughout the allowed coupling intervals. We fix this sequence before tuning any bare coupling. Along it, the estimates eventually provide the bounds needed for any fixed finite family of observables in Part II.

The fixed-period ultraviolet limit. The argument also proves convergence. At each fixed admitted physical period, the normalized effective interaction data at every fixed RG level converge along the full chosen sequence of ultraviolet cutoffs (Theorem 19.1). The proof combines contraction of the remaining interactions with control of their feedback into the coupling, whose value is prescribed at the opposite, coarse end of the flow. Bounds on complex inverse-coupling disks supply the needed quantitative control. The field-independent constant left free by normalization is not part of this convergence assertion.

### 7. The block kernel and the admissible Wilson density

[November, p. 36](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=36)

We construct a predictor for each coarse bond from nearby fine parallel transports. Where the block rule samples a frame or path, the prediction also depends on that choice. The normalized kernel gives the conditional law of the coarse links about these predictions. Integrating over the fine field then gives the coarse marginal of the represented Wilson measure. To take another step we need to know which regular and large-field terms this integration generates. The one-step theorem specifies their coefficients and bounds. The following sections construct the linear and stationary data it requires, and Section 16.1 uses the theorem to choose the scales.

At a single vacuum step we fix the finite stage requirements and the block ratio before taking the coupling small. The table gives the resulting geometry and thresholds. For the Wilson trajectory, Hypotheses 5.1 and 5.5 each require a separate weak-comparison sequence for a fixed finite family. Data Meaning and relation Fine and coarse levels At a history step m → m − 1, the fine input has spacing a_{m}, the coarse

```text
output has spacing a_{m−1} = L_{m}a_{m}, and L_{m} is odd and at least three.
Same-level lattice coordinates use native site units.
```

Period and distances There are ℛ = R/a_{m−1} coarse sites and ℛL_{m} fine sites per side. Support

```text
distances use the native torus maximum norm; the stated d_{L} convention
uses output sites. Path labels retain their lifted lengths when evaluated
periodically.
```

Coupling band The actual coupling g = β^{−1/2} lies in a closed band with c_{g}ĝ ≤ g ≤ C_{g}ĝ

```text
for fixed positive comparison constants. The limit is ĝ → 0 with L, J, the
comparison constants, and the fixed derivative and support requirements
held fixed.
```

Localization radii Choose fine and coarse radii M_{f}, M_{c} comparable with ratio at most two

```text
to (log(ĝ^{−2}))^{2}. Write 𝔯 = M_{c} for the cover radius.
```

Thresholds Put ϖ = exp((log log(ĝ^{−2}))^{2}) and t_{f} = t, t_{c} = t′. For fixed positive

```text
c_{t}, C_{t}, require c_{t}ĝϖ ≤ t_{f}, t_{c} ≤ C_{t}ĝϖ and 1/2 ≤ t′/t ≤ 2. Write ϖ_{∗} =
t/g.
```

Forced-family weights Let ϖ_{f}, ϖ_{c} be the fine and coarse multipliers entering w = exp[−ϖ_{f}^{1/5}]

```text
and w′ = exp[−ϖ_{c}^{1/5}]; each is comparable to ϖ by fixed constants. In
the scale construction the fine and coarse parameters carry indices m
and m − 1, respectively.
```

Allowed dependence Stage data include J and the fixed derivative and support requirements.

```text
Constants required before the choice of L are fixed at that stage. After
L and the fixed-L constants and profile choices required by the theorem
are chosen, take ĝ sufficiently small for the required inequalities.
```

A vacuum step needs two kinds of data from the fine action. Its quadratic part determines the linear blocking kernels, and its stationary expansion determines the coefficients of the coarse action. We give the norms, parameter dependences, and path conventions for both before constructing the kernels in Section 8.

Theorem 8.1 supplies the linear data and the flat stationary claims; Theorem 9.1 establishes the higher classical and loop matching. When several adjacent levels are scheduled, the hypotheses may be imposed with stronger constant and width clauses. The scale-history rules below specify which neighboring requirements are fixed together before the corresponding choice of L.

Each term in the density depends on links and may also carry discrete records, including flags for failed local tests. Its support specifies which finite data can enter its coefficient. The support and exclusion rules then determine which terms may appear together in the same integral.

The support includes the physical image of every winding path and dependence history, with seam crossings retained. For example, a path may traverse the same finite set of sites repeatedly: its cover size stays fixed while its lifted length grows. Coefficients and jets are therefore summed over path labels separately. Derivatives of transporters along arbitrary winding paths use their exponential path bounds, or the prescribed finite-order derivative norm of the incoming object.

The cover number alone gives no path-length bound. Internal history and choice labels also remain after a numerical field argument cancels, because they still determine predicates and compatibility.

### 8. Wilson linear data and exterior lifts

[November, p. 47](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=47)

The effective quadratic action at a given scale depends on all earlier blockings. Starting from the cumulative free covariance, we recover its curvature metric and construct the stationary column and its dual. Exterior lifts express the required potential tensors in curvature variables. A positive factorization then supplies the complementary directions in the quadratic form. To use these flat kernels in the block integral, we attach covariant transport paths and express the centered predictor on the tree slice. The estimates must hold for every preceding sequence of block lengths, which dictates when we may choose their constants. Sections 9–9.6 use these data for the higher stationary and loop coefficients.

Use a blocking history as in Definition 3.1, descending from the bare fine level N. In particular, M_{m,r} is the total dilation from level r to level m, and M = M_{m,N}. The step m → m−1 uses the filter index J_{m} and block ratio L_{m}. A smoothing index also describes the current quadratic data at a level, including the bare index J_{N}.

The proof recomputes these quadratic kernels directly from the free history at each level, using the Wilson linear data just specified. The interacting effective action may differ from this prescribed quadratic form away from the flat field. The one-step stability and local-field estimates control that difference separately.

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

At each step the block map propagates the covariance already present, and the independent block noise adds a new term. We follow this recursion for an auxiliary diagonal covariance. Its low-momentum pole must be separated before we can read off the regular curvature metric. At the bare level N, set

```text
𝖦_{N}(p) = Δ(p)^{−1}I
```

away from its pole. This meromorphic covariance is used only on that domain; the regular metric below will define the harmonic data. In the normalization of Section 7.1, the Wilson action is 1/2 ∑_{p} 𝗋(U_{p})^{2}, whose link-potential Hessian per color is d_{1}^{⋆}d_{1} = ΔI −qq^{⋆}. Thus the transverse inverse agrees with this Hessian. On real nonzero output momentum, the one-step recursion is

```text
(8.9)                         𝖦′(p) = L^{−4}∑_{l} f_{1,l} 𝖦_{m}(k_{l}) f_{1,l}^{⋆} + κ^{−1}I.
```

The stationary column describes the fine response to a coarse one-form. Its dual acts on all two-form coordinates, including the complementary directions. To obtain decay bounds for these columns in position space, we first extend their symbols analytically through zero momentum.

The combined row map requires more than an algebraic factorization into exterior differentials. Its factors must retain quantitative decay, measured here by a norm on their Laurent coefficients. We begin with one exterior argument. Factoring a matrix in both arguments will show what must be preserved when several momenta are coupled.

If F is Hermitian and ordinary real, project B onto each of these symmetry classes by averaging with its corresponding transform. Each projection preserves the factorization. If F also intertwines signed coordinate permutations, average the matrix kernel over that finite group. This uses unitarity at real momenta and analytic continuation; the monomial phases are the bounded shifts of the basepoints of the two- and three-dimensional faces. The three projections commute because the spatial symmetry has a real kernel and commutes with the Hermitian and ordinary-reality operations.

```text
□
```

Corollary 8.4 then requires vanishing at the Laurent identity, which accounts for the additional jet conditions in this case.

The combined row map accounts for the part of the quadratic form seen by potential one-forms. To obtain an identity on arbitrary two-forms, we compute the deficit in its squared norm and use the exterior factorizations to supply a positive term in the complementary directions. The completion leaves the potential precision unchanged and gives the positivity and exact identities needed at the density step.

The flat kernels satisfy Fourier identities, but entries at different sites carry different gauge frames once the links vary. We attach paths to compare these frames covariantly and keep track of the cost in the kernel norms. We then compute the derivative of the minimizing predictor at the identity and put it on the tree slice used in the block integral.

Paths compare the gauge frames at the endpoints of a kernel entry. Their lengths are controlled by the endpoint separation, so the exponential kernel bounds also control the transported presentation.

After a fixed rate reduction, the row and column sums in items 1–3 therefore allow exponential weights for the path and its interior displacements, using scaled units for mixed kernels, as well as any fixed polynomial moments in those units. For a same-level sum over paths containing a prescribed cover site, use translated fixed path and placement rules at each displacement and type. That site lies on at most C(1+|x−y|_{1}) such translates. Including incident plaquettes requires only a larger fixed polynomial power.

We prove uniqueness and analyticity of the minimizing frame so that the predictor can be differentiated at the identity. The actual block rule uses the rooted frame h_{y,x} with h_{y,Ly} = 1. In this proof we also use unrooted minimizers and mean-zero representatives obtained by constant left group multiplication; those representatives provide coordinates for the analytic germ.

At the minimizer, the analytic stationary equation on the mean-zero slice has an invertible derivative. The implicit-function theorem therefore gives the real analytic branch on the open region defined by the pair tests. When U varies, the preliminary gauge H^{σ} varies analytically through its fixed path products, and the final root normalization is an analytic group operation. Returning to the original gauge preserves the analytic branch.

This gives a uniform real margin for the minimizing branch on which the quadratic germ is computed. The present theorem requires only a possibly smaller complex analytic neighborhood at each fixed L; quantitative frame-jet estimates are treated later. The finite sampling branches remain part of the all-field construction in §10.

Two actual tree choices give the same stationary scalar action. Move between their slices by the analytic root-fixed fine gauge transformation obtained by solving along the target internal trees and restoring the coarse field V . The other trees give the analytic inverse. Gauge covariance preserves both the unmasked U action and the V penalty.

### 9. Stationary coefficients and the kinetic term

[November, p. 75](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=75)

Near the identity, stationarity determines the fine field for a given coarse field. Substitution in the action must reproduce the prescribed coarse quadratic term, with controlled cubic and quartic curvature corrections, if the next blocking step is to use the same construction. Starting from the Wilson action, we establish this matching through fourth order on every admitted period. We then compare the Gaussian determinants with the normalization induced by Haar measure on the slice. The comparison identifies the shift in the kinetic coefficient and bounds the one-loop curvature kernel that remains. We propagate this bound along the trajectory in a later section.

The coefficient norm must control both the separation of curvature insertions and the lengths of the transports joining them: a derivative can act on any edge of a transport. Use the scale conventions of Theorem 8.1, with L = L_{m}, J = J_{m}, and μ = L^{−1}. The admitted-period condition of that theorem is imposed for these fixed scale data. Coefficient arrays and their paths are defined on the lattice cover and then periodized. Torus evaluation identifies physical arguments that coincide modulo the period, while retaining the lifted paths, their winding, and their full lengths. If signed-coordinate channels are used, the complete oriented channel is periodized together.

The block integral fixes a tree gauge, but an individual tree obscures translation covariance. Introducing a frame at each coarse site lets us write the same stationary problem before choosing the tree. Centered frames are convenient for estimates. The explicit change back to the tree slice identifies the stationary action and fixes the normalization of the determinant.

The stationary inverse and the later local comparisons require estimates in counting norms. A frame depends on paths of length O_{J}(L), whereas the bond mean averages over O_{J}(L^{4}) sites. The bounds below make this balance precise by counting how often each fine edge enters those paths.

Lemma 9.2 (Derivatives of the centered frame and block map). Suppose the complex fine logarithms in the relevant stencils satisfy ‖A‖_{∞} ≤ c_{J}μ. One can choose c_{J} > 0 independently of L so that ĥ and Q̂_{b} are analytic on this ball and remain in a fixed small chart about the identity. On real inputs they agree with the prescribed minimizing frames, recentering, and bond mean. On this ball,

```text
(9.10)      ‖Dĥ_{y}[a]‖_{2} ≤ C_{J}L‖a‖_{2,E(D_{y})},      ‖D^{2}ĥ_{y}[a, a′]‖_{1} ≤ C_{J}L^{2}‖a‖_{2,E(D_{y})}‖a′‖_{2,E(D_{y})},
(9.11)       |DQ̂_{b}[a]| ≤ C_{J}L^{−1}‖a‖_{2,E(D_{b})},      |D^{2}Q̂_{b}[a, a′]| ≤ C_{J}L^{−2}‖a‖_{2,E(D_{b})}‖a′‖_{2,E(D_{b})}.
```

The first frame derivative has absolute row and column sums at most C_{J}L. The same estimates hold in the equivalent output coordinates just described. On a smaller ball, any fixed finite number of additional derivatives in fine background log directions of supremum norm at most μ preserve these powers of L; their constants may depend on the derivative order and on c_{J}.

Gauge invariance gives the flat Hessian a kernel. We first bound the flat Hessian from below on the remaining directions. Adding the gauge square then controls the missing directions and makes the Hessian invertible. Extending the bound to a small complex neighborhood in momentum gives the decay estimates for its inverse.

The quadratic stationary field determines the cubic coefficient directly. Its quadratic correction contributes one exchange term at fourth order. We derive these formulas, estimate their translation-summed kernels, and then express the matched coefficients as gauge-invariant curvature terms.

Plane waves turn the translation-summed kernels into momentum symbols. Bounds on a complex strip will give decay of the coefficient arrays constructed below. Take a coarse wave B_{p}(y) = e^{ip⋅y}b, where b has unit amplitude in a fixed link and color component. Choose an external strip width η_{J} > 0, independently of L, from §§8.2 and 9.4. It is small enough that all partial momentum sums for up to four external arguments remain in the required strips. This choice does not use the as-yet unchosen coefficient bounds or decay rates σ_{j}. Later we require Cη_{J}/L ≤ σ_{J}/2 to absorb the phase growth on input paths.

Lemma 9.2 and Cauchy’s estimate bound the fixed cubic and quartic derivatives of the bond map.

We now identify the bounded analytic symbols with the Taylor kernels of the stationary action on every admitted period. This will allow a single coefficient array on the cover to supply all finite-period corrections.

Each step uses the decay of its input coefficients and must leave enough decay for the next step. We therefore choose positive rates that work for both allowed transitions of the smoothing index.

The quadratic variation of the stationary Gaussian determinant changes the kinetic coefficient. We express it in the physical slice measure and compare it with an auxiliary determinant on fine links, which isolates the term that grows with the scale. The external field in (7.2) is the coarse link logarithm B. At each input we use the coefficient bounds R_{3,∗}, R_{4,∗} themselves, with the group and path conventions of (9.1) and §7.1.

Lemma 9.3 (Determinant kernels on the cover and finite periods). Fix the universal input kernels and scale data. For each of Tr log 𝖰, Tr log 𝖰̅, Tr log 𝖰_{aux}, and Tr log G_{U}, and for Γ_{cmp}, take the mixed second derivative at zero in two external coarse waves of unit component amplitude, after substituting the linear stationary inputs. Normalize the scalar per coarse cell. As the output side length ℛ tends to infinity through admitted periods at fixed L, J and fixed universal data, these kernels have periodic analytic limits on a coarse strip of width c_{J} > 0 chosen independently of L, subject to the input path restriction in §9.5. The separate determinant kernels are bounded there by C_{J}L^{4}, and the comparison kernel by C_{J}.

The comparison determinant omits the second derivative of the bond map contracted with the bond gradient. To recover the kinetic coefficient from this determinant we must show that the omitted term has zero degree-two momentum jet in the quadratic field kernel. We compute that jet in real rooted coordinates, initially on finite grids.

The auxiliary determinant uses only fine-level data, so its scalar is invariant under fine translations. We may therefore compute its quadratic precision per fine site before pulling it back to the coarse field. Define

```text
(9.38)                           Γ_{ref} = 1/2 Tr log 𝖰_{aux} − Tr log G_{U}.
```

Let 𝖪_{ref}(ξ) be its limiting precision in the fine logarithms A, with fine external momentum ξ, normalized per fine site. On a fine torus, (9.36) gives this precision using an internal fine momentum sum. At fixed L, the exponential path bounds and the three-mode gap for 𝖰_{aux} before (9.29), now on a single fine fiber, give analytic inverses for both 𝖰_{aux}(0) and G_{0} on a smaller fine strip, including at zero momentum. The same mesh-to-integral argument gives 𝖪_{ref} and its fixed-L analytic bounds.

The logarithm in the coupling update comes from fine momenta between the regulator scale μ = L^{−1} and a fixed small scale. In this range the lattice operators approach the continuum Yang–Mills operators. We first quantify that approximation, then bound the contributions from the inner and outer momentum regions.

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

All local estimates and symmetry transformations must refer to the same physical links, paths, and sample outcomes. We therefore fix their location and transport conventions first. The admitted torus has Lℛ fine sites and ℛ coarse sites per side. The map cell(x) assigns a fine site x to its nearest central coarse site y, whose fine root is Ly. Since L is odd this assignment is unique, including on the torus. The prescribed tree in each cell contains all its fine vertices and has depth at most 4L. Write 𝔯 = M_{c} for the localization radius. The kernel ℓ is the square root in the input unmasked base action; primes denote the corresponding output data.

An axial gauge makes the relation between plaquette curvature and link displacement explicit. The analytic branch results in §8.7 and Lemma 9.2 supply the predictor derivatives near the identity. The following geometric estimates hold for arbitrary real fields and for either the selected minimizer or the selected axial fallback.

Lemma 10.2 (Local chart criterion). Fix L, J and the branch neighborhoods supplied in §8.7. There is a number δ_{chart}(L, J) > 0 such that the following holds. On a rectangular box of native radius s, if

```text
C_{J}s max_{p⊂box} 𝗋(U_{p}) < δ_{chart}(L, J),
```

an axial gauge places every required interior link in those neighborhoods. The predictor derivatives on its interior patches are then analytic with bounds C_{L}.

The linear block map carries output curvature into fine curvature and block noise and approximately preserves its norm. This suggests completing the square in the difference of input and output energies. We retain the defect in the norm identity exactly. Truncating the kernels then lets us assign each row of the resulting expression to a single connected region of selected fields.

Lemma 10.3 (Energy localization on a seed component). Choose L sufficiently large for the data fixed before L, then W_{0} sufficiently large, and finally choose the coupling band sufficiently small as in the scale table. For one channel, the bound

```text
(10.11)                                    ℰ_{𝒜} ≥ c_{L}t^{2}|𝒜|
```

holds under the following conditions through H_{5}(𝒜): (1) Every predictor and row selector used there is evaluated from the same actual U, V and the same shared samples.

Corollary 10.4 (Affine subtraction outside the energy regions). Consider row anchors outside H_{2}(Σ) and at distance at most D_{c}𝔯 from Σ, where D_{c} ≤ 200 is fixed. Sum their remainders in (10.9) and subtract all corresponding selected affine squares. Impose the intact sector conditions of Lemma 10.3 through H_{D_{c}+5}(Σ), including the fine and noise partition conditions, the actual output flag tests, and the broad chart requirements wherever used. Then the sum is at least

```text
−C_{L}𝔯^{6}(t^{3} + te^{−c_{L}𝔯}) |Σ|.
```

The affine squares define a Gaussian precision on the active link coordinates. We will construct from it a covariance with finite range and exact density ratios. The construction keeps the frozen values and every boundary row of the precision, together with the larger data sets needed to select rows and local inverse windows.

The Gaussian construction requires a spectral gap, exponential decay of matrix entries, and controlled dependence on V . We state those estimates using one distance and one convention for derivatives.

Even though the inverse precision decays exponentially, it still couples arbitrarily distant links. We approximate each inverse column on a finite window. Symmetrizing the resulting columns gives the covariance of our Gaussian reference, and applying their transpose to the source gives its mean. We retain both approximation errors in exact expansions of the determinant and density ratios.

Use these absolute coefficient bounds, with the fixed color multiplicity, for 𝔟_{γ}. Retain only the exact finite-range positions of each entry; for example, one may allow d_{L}(i, i′) ≤ 𝔯 at every nonzero step. Keep the complete dependencies of those entries. The elementary bounds on linear and bilinear forms give 𝔟_{γ}P_{γ}(Z). Summing their square roots uses half of the exponential decay in (10.26). The intermediate-index sums and the count of starting blocks are then the determinant sums just used, with the extra polynomial in ϖ for the linear term. This proves (10.25).

Far from the seeds and frozen links, the selected affine rows coincide locally with those of the sector without holes. The Gaussian mean there approximates the linear stationary field. This controls the actual group-valued inputs of a local test. If the Gaussian fluctuation is small on every input, the reconstructed field lies in the analytic region of the test.

Consider a patch on the cover about an active regular-link coordinate e, or a stencil of bounded C_{J} coarse radius containing such coordinates. Call the location remote when all potential seed and freezing queries on its required window, ā, 𝖢, and stencils avoid every seed and frozen coordinate with a large fixed buffer. For definiteness, one may require a 100𝔯 coarse radius about the whole stencil free of both, using minimum incident-site distances as before, and require this about each stencil when using a list jointly. In particular, activeness, selection, and branch data there use the empty-seed versions, while tree tags keep their given values even when they vary between blocks. Every decision in this remote criterion belongs to the complete dependency support; §11 may impose stricter buffers.

Lemma 10.8 (Remote prediction and guard estimates). Let e be a remote fine coordinate. Choose B_{ext} to equal the gauged V logarithms on a patch of radius at least 3𝔯 about all required positions for e. One may, for example, keep them through radius 5𝔯 and cut off to zero by 10𝔯. The extension can have sup norm C_{L}𝔯^{C}t, with the same bound for its normalized V derivatives through order k. A rectangular box of gauged output-link logarithms continued by zero is one such choice. For a short plaquette or noise stencil, one extension about its full patch can be used for all needed fine coordinates.

### 11. Exact regrouping of the density step

[November, p. 133](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=133)

To prove Theorem 7.1 we must express the blocked density in the same form as the input, with improved local bounds. This takes two connected expansions. In each sector selected by the actual cutoff fields, overlapping local factors form connected components that we can integrate separately.

The logarithm of the resulting gas has its own connected expansion. Together the two give the new local potentials and flagged terms. The next sections bound them. This decomposition also retains configurations with small plaquettes and nontrivial periodic holonomy.

Independence between components requires us to record more than the links on which a factor is evaluated. Its support must also include the variables used to select it and all the data needed when defaults are expanded. We specify these supports on a fixed sector and extend the factors to the resulting domains. At fixed V , disjoint supports then imply disjoint Haar and tag variables and zero Gaussian cross-covariance. Every regular coordinate used by a factor is

```text
a_{i} = ā_{i} + gZ_{i}
```

at its physical positive link, with the oriented version from §10 used for the reverse link. The label retains all data needed for this substitution. Tree coordinates are fixed, and U_{ℱ} remains a held group argument. Each support used to test overlap is a set of physical output sites containing the projections of all fine variables and all fine-site tests.

Lemma 10.8 places every input to 𝟏_{𝒢_{X_{i}}}, including every incident plaquette of the indicator, in that good domain on the support of χ_{int,i}. The protectors χ_{hard,e} equal one there, so their explicit inclusion in (11.6) leaves the principal factor unchanged and keeps its chart protection visible in the held-variable formulation. The companion vanishes when every guard for the complete E label lies in the smaller plateau where χ_{int,i} = 1. The Z list includes all indicator-plaquette inputs even if E itself does not evaluate them. With the stricter threshold δ_{L}ϖ_{∗}/16, the same vanishing holds for the required V derivatives. Each companion occurrence is therefore supported on a large Gaussian event. Here is the complete remoteness condition. The 600𝔯 output neighborhood of all E arguments and test stencils must contain no seed or freezing decision; the neighborhood of the whole projected support and its flag-read halo suffices. This condition permits Lemma 10.8 at each argument. If d_{M_{f}}(X_{i}) ≤ L^{1/3}, require in addition one rectangular lifted hull containing those stencils and the V -coordinate and tree paths used by the sharp E estimate in §13. Its radius about the projected anchor is C𝔯(1 + d_{M_{f}}(X_{i})/L) in output units, with a sufficiently large numerical C chosen before L. The same 600𝔯 seed- and freezing-avoidance condition applies to this entire hull, and the label retains all tested sites. The admitted periods contain these hulls at the small-X_{i} threshold. After increasing the period threshold, the projected d_{𝔯} obeys the cover bound of §7.1. Indeed, winding or failure of the chart-diameter condition would require CM_{f}d_{M_{f}} to be comparable to the input period Lℛ, which is excluded here. If the remoteness test encounters a seed or freezing decision, its query halo meets that seed’s component and the label uses only h_{raw,i}. A tested non-tree coordinate that is frozen likewise identifies a seed within 11𝔯. Retain every tested site and every evaluated U, V argument in the remoteness rule, including where the factor vanishes. For either an inherited E or K term, the enlarged projected support satisfies

```text
(11.7)                                 d_{𝔯} ≤ C(1 + d_{M_{f}}/L)
```

with numerical C chosen before L. The cover geometry gives this bound for a fixed halo around the original argument positions, including the projected one-time U flag-read halos. The common E hull is used only when the right-hand side is bounded. The support count also includes the required Gaussian covariance, ā, and tag dependencies.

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

Their rates are reduced to account for the fourth roots. Predictor likelihoods are already inside the bounded seed products. The remaining U_{ℱ} and tag measures have unit mass. Thus both regular and flagged values are bounded using one conditional marginal; independence of the selected events is unnecessary.

Lemma 10.6, applied to the marginal itself, places 𝖢_{Γ} and its inverse between fixed positive bounds at fixed L. This is a spectral bound for the marginal, not a claim about a principal block of the full inverse. An ordered normalized V direction about the result anchor has size at most C_{L}t′(1 + 𝔯 size(Γ))^{P} at each kernel input. Lemma 10.6 and chart calculus then bound positive derivatives of ā and V̄ through order k by C_{L}(1 + 𝔯 + size(Γ))^{C}t. The held z_{e} velocities are consequently bounded by C_{L}ϖ(1+𝔯+size(Γ))^{C}. The same lemma and inverse differentiation bound positive V derivatives of the marginal and its inverse in operator norm by C_{L}(1 + 𝔯 + size(Γ))^{C}t.

Lemma 10.8 to the remote evaluation and transferring the differentiated directions from the connected anchor. Equivalently, the needed estimate follows directly from Lemma 10.6 for a = ā+gZ at fixed Z, the unchanged held U, and the normalized variations of the copied V ; bounded group-chart derivatives give the higher-order polynomial costs. Each E_{i} differential acts on a whole array of directions with those pointwise weights, so there is no additional sum over its links. A derivative of χ_{int,i} uses at most k held-coordinate velocities and none on unheld coordinates. The raw companion term uses only its held-U value. Section 13 supplies the sharper estimate for a singleton E.

A connected selection can be bounded by a sum over trees in which parent and child supports overlap. This positive bound serves three times. We use it to sum the integrated components, to take the logarithm of the regular gas, and to restore the exclusions imposed by the flagged components. At each use, the reserved exponential decay in support size absorbs the multiplicities from derivatives and placements.

Lemma 12.1 (Positive tree estimate). Let nonnegative weights ω_{i} with supports X_{i} satisfy

```text
(12.11)                       C(1 + 𝔯)^{4} sup_{x} ∑_{X_{i}∋x} ω_{i}e^{(a_{out}+1)d_{𝔯}(X_{i})} ≤ 1/2,
```

where a_{out} > 0 and C bounds the number of sites in a 𝔯-ball. Define

```text
𝒯_{0}(X) = 1,
𝒯_{n+1}(X) = exp(    ∑_{X_{i}: X_{i}∩X≠∅} ω_{i}e^{a_{out}d_{𝔯}(X_{i})}𝒯_{n}(X_{i})) ,
```

(12.12)

```text
𝒯_{∞}(X) ≤ e^{d_{𝔯}(X)}.
```

The associated root-hit sum bounds connected sets of distinct labels and their spanning trees. It also bounds numbered repeated occurrences when occurrence one is distinguished as root and the other n − 1 positions are normalized by 1/(n − 1)!.

For every such move, including a move with the opposite signed indicator difference, retain all tested supports and evaluate F only on a good domain where it is bounded. Verify that the full-support weighted supremum hit of the correction factors satisfies (12.11); a sufficiently small post-L coupling power can suffice. Merge all overlaps while retaining the earlier flagged factors and their eligibility conditions. A fixed finite number of these operations preserves exact coverage, predicates, exclusion normalization, and the flagged estimate with reduced reserved exponents. The regular term uses its corresponding good-domain extension throughout.

### 13. Contraction of the inherited regular interaction

[November, p. 160](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=160)

To isolate the effect of the inherited regular interaction on the negative logarithm (12.14), set its incoming E potentials to zero and compare the two one-step formulas. The K terms, tags, seed set Σ, coupling β, weights, predicates, 𝒞 terms, and thresholds are identical in this comparison. Terms with two small factors are controlled by the tree bounds. All that remains is a single linear principal E expectation, for which we need a sharp estimate in the block ratio.

Lemma 13.1 (Contraction of the inherited regular interaction). Before localizing its constant and affine Hessian, this difference is a signed family ℛ_{E} of regular potentials, each with its complete output support and good-event indicator. In the regular anchored norm, at every required output exponent satisfying (12.1),

```text
(13.1)                         ‖ℛ_{E}‖_{a_{out},𝔯;k,t′,P} ≤ (C_{J}/L + ϵ_{L}(g))δ,
```

where ϵ_{L}(g) → 0 as g → 0 at fixed L, k, J under the coupling delay. Every term other than a single linear principal expectation in (13.4), whose anchor is the projection of its incoming anchor, has the stronger absolute hit bound, and hence regular-norm bound,

```text
(13.2)                                         𝔭 gδ.
```

The same support increases are chosen before L, and 𝔭 is from (12.2). Under a fixed small-power cap on Υ, it suffices that (13.2) be ϵ_{L}(g)δ; choose the cap exponent small enough for the finite list of post-L powers and delays.

The leading term has no L loss. Higher sensitivities and the Lie/chart conversions for composing E_{i} derivatives use the second term with a further fixed polynomial in C_{L}𝔯(1 + d_{M_{f}}(X_{i})). The complete support and its one-time flag read have the needed native diameter bound. Sequential left derivatives obey the same estimate: two first sensitivities contribute two factors of t before division by one input direction weight, leaving the second-term size.

On a small support the sum over fine anchors consumes most of the gain from blocking. We need L^{−5} for each anchored singleton, because L^{4} fine anchors project to one output anchor and the contraction requires the remaining L^{−1}. We separate the fluctuation about the Gaussian mean from the deterministic linear response. In that response the normalization of E_{i} cancels the lowest Taylor terms.

Together with (13.2), this proves (13.1) in the physical anchored norm. Only after this sharp estimate, when a later support attachment requires it, convert these labels to hit bounds using a fixed cover increase to absorb C_{L}𝔯^{4} anchor choices per cover and a polynomial in the output cover size. That later conversion is not part of the norm in (13.1). □

### 14. Low-order coefficients of the bulk logarithm

[November, p. 166](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=166)

To identify which Taylor terms can change the interaction, count both the fields and the explicit powers of the inverse coupling. For a degree-n coefficient carrying β^{r} = g^{−2r}, the deficit is n − 2r. This is the coupling order when each field argument has size g, up to the allowed polynomial factors. Positive-degree terms of deficits one and two can affect the prescribed low-order interaction. Higher deficits go into the small remainder, while the degree-zero term of deficit two goes into the scalar normalization.

The allowed finite polynomial list includes this larger factor. Cauchy’s estimate may be applied separately to each logarithm label because the sum of its circle suprema is bounded. Its high-order remainder therefore stays on the same support with the same hard indicator. At ζ = 1 these terms recover the exact bulk logarithm, including the zeros imposed outside good events. With E = 0, there is no order-zero term.

An ideal Gaussian calculation identifies the low-order coefficients against which we compare the actual integral. Cuts and local windows introduce errors. We bound these errors and use periodic Fourier tests to recover the summed translation kernel. Each local term keeps its own indicator up to the coefficient comparison that specifically requires summing without the indicators.

Lemma 14.1 (Comparison of summed low-order coefficients). Form the short difference between the first two cumulant orders with their outer profiles removed and the short terms of (14.4). For this coefficient comparison, forget the hard indicators. Fix r = 0, 1, 2 and 2 ≤ n ≤ n_{r}, reading a nonexistent coefficient as zero. Take the polarized degree-n jet in ordinary output logarithmic links, without its factor β^{r}.

This is precisely the loop expression in the vacuum-step prescription of §7.3, at this finite period. Through degree two in 𝐛, the stationary slice Hessian, in coordinates i, j, is

```text
𝖢_{id}(0)^{−1} + 𝖳_{2}(𝐛) + ∂_{a}^{2}p_{4}(a_{lin}, 𝐛) − ∑_{k}(𝖳_{3})_{ijk}(𝖢_{id}(0)λ)_{k}.
```

The last term is the change caused by the second-order stationary displacement. Its half trace-log gives the remaining terms in the degree-two display. The nonconstant 𝐛-terms in (14.9) are therefore independent of the tree: the stationary prescription is unchanged, and the physical-slice determinant calculation following (9.26) shows that the Hessian congruence under a slice change is canceled by the corresponding Haar-chart Jacobian. Product Haar measure is preserved.

This conclusion holds on each torus, before comparison with the period-limit loop symbol. In particular, under the same field-independent tag law,

```text
Var_{ϑ}(m_{ϑ}(𝐛)) = 0     for every torus field 𝐛.
```

The zeroth determinant is tree-independent for both the ideal and the cut no-hole data, as used before (11.3); this calculation does not reweight the tag distribution.

Compare the cut coefficients with (14.8) at fixed L and scale on each ℛ-torus. For an extensive coefficient, a bound on its size alone does not give a variance proportional to volume. We therefore estimate how changing the tree at one site affects a coefficient elsewhere. The comparison uses only Taylor jets at the identity, in 𝐁 or (a, 𝐁) as appropriate.

A tag change affects only a fine-link tree projection or a gauge-root map using tags in a fixed patch. The prescribed 𝒞- and kernel-path lists are deterministic, and the rooted minimizing branch for Q is independent of the tag. A nonzero response therefore puts v within C_{L} of an involved position. The same exponential sum controls every remaining position and the coefficient root. Products are connected contractions, with the row root retained even in a residual scalar square. The tree projections and identity completions obey the same two norms.

Smallness is required only for the summed coefficient tensor. For example, (10.28) and (10.13) cancel complete row coefficients summed over translations, rather than individual paths. Their cut discrepancies, including the quadratic mismatches of the short classical analytic rows in §12, are O_{loc}(ε_{loc}) as aggregated tensors, also under a change of the active-coordinate projection at one tag. When short paths are later needed for the small difference itself, §15 first recovers the ordinary Laurent coefficients of its translation-summed kernel and then uses bounded finite-range lifts and new short paths.

We now apply the coefficient estimates to the actual localized construction on the same arbitrary admitted torus. The formal parameter below records the deficit: a term of field degree n carrying β^{r} appears at order s^{n−2r}. Thresholds and path coefficients remain fixed, so this calculation extracts jets without changing the physical schedule.

Hold the cut radii, geometry, and all coefficients fixed during the s-count. The counted coupling powers are the explicit powers and those from Gaussian integration described after (14.3). In particular, input and vacuum-step path coefficients are held fixed as whole coefficients, even when their values were selected using schedule parameters.

### 15. Conversion to local curvature terms

[November, p. 180](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=180)

Lemma 14.1 bounds the sum of jets tested on gauge potentials. In the blocked density, however, each local term carries its own good-set indicator. To obtain local curvature terms with those indicators, we use the exterior lift to separate the small part detected by the potential tests. The lattice Bianchi identity moves the remaining part to higher curvature degree. This completes the deduction of Theorem 7.1 from the vacuum-step data. We work on injective short hulls and retain the transport paths and indicator corrections at each step.

Now substitute the actual, related curvatures. On the common good set, their values and normalized positive V -derivatives through order k are at most C_{L}(1+𝔯)^{C}t′. This follows by differentiating the real-group adjoint transports and 𝗄 with the prescribed direction weights; the value has a factor t′ because its plaquette is good. Delays place these arguments strictly inside the analytic domains. The same finite-order Taylor estimate used after (14.3) gives, after expansion through n_{r},

```text
(15.2)                           C_{L}(1 + 𝔯 + Υ)^{C}β^{r}(t′)^{n_{r}+1} ≤ 𝔭g^{3}.
```

This includes all placements, hit tests, fixed cover tests, and required V -derivatives at the result root. It applies after each later curvature expansion as well, with derivatives above Taylor order handled as before. Every such remainder has raw link valuation at least n_{r} + 1, because each substituted curvature vanishes at the identity.

The lowest Taylor coefficients have two different destinations. A constant changes the scalar normalization, while the Hessian on affine fields changes the coupling. Subtracting both leaves a regular interaction whose value and affine Hessian vanish as required.

For choices whose extensions are not individually symmetric, use the established averages of complete protected identities, with labels, indicators, paths, and translated support unions retained. In particular, average the additive analytic replacement before taking its Mayer vertex and the complete rare-event split before forming components. The averages preserve the product identities and cost only the allowed group-dimensional constant or fixed support powers. Incoming K-variants keep their transforming label lists, and energy and affine rows keep every path, orientation, and channel. The covariant result-root labels fixed in §12.2 are used throughout; the sharp contraction uses the projected original fine root as in (13.1).

We finish Theorem 7.1 by proving parameter continuity, which is also used in the shooting argument of §16. Fix a finite period and a closed positive coupling band. The coupling and the input E, K coefficients vary on one common label list, with zero coefficients on unused labels. The reference coupling fixes the hard thresholds as described before §7.3; tree, fallback, and sector arrays, threshold switches, cover decisions, localization lengths, and all hard input and output predicates therefore remain fixed. Vacuum-step data independent of the varying coefficients, including path lists and coefficients, may be shared throughout the comparison.

A fixed component. Hold the hard fine U-arguments as in (12.6), using the same compact-chart method also for forced components. On a fixed component label, the sector, Gaussian, marginal, and smooth profile data vary continuously and uniformly in the held Haar variables and tested

This proves convergence in the regular derivative norm or forced supremum norm for one component. The same argument passes through each fixed cluster conversion, indicator move, clover term, and forced attachment, using continuity of the flat-germ, stationary-array, and per-site scalar operations. In the vacuum application the stationary data are fixed. The comparison remains uniform at hard V -threshold surfaces because both sides use the same predicate answer at the same V .

Theorem 7.1.

### 16. Initializing and scheduling the Wilson vacuum trajectory

[November, p. 190](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=190)

At the finest level the measure has the Wilson action. We must put it in the represented form required by the vacuum step and then keep it in that class at each blocking. The cutoff level N can fall at any smoothing index J_{N} reached by the schedule. Initialization therefore uses the constants fixed before L and the delay assigned to that index.

Lemma 16.1 (Wilson startup). Take the top metric, classical matching coefficients, and loop matching coefficient from Theorems 8.1 and 9.1; in particular r_{2} = 0. Define the bare-link Wilson action

```text
𝒜︁_{W} = 1/2 ∑_{p} 𝗋(U_{p})^{2}.
```

For every admitted period and bare coupling β = β_{N} in its comparable band, e^{−β𝒜_{W}} has exactly the form (7.4), with v_{N} = 0, those classical coefficients, and the stated density hypotheses. Its remaining regular and forced families satisfy the caps at J_{N}, after the choices required before L and a sufficient delay there. Use c_{d} = c_{d}(J_{N}), and choose b = b(J_{N}) > 0 before L with b < 1/8 and b < c_{d}/16. The label lists may be fixed across the band, and the coefficients are continuous in β in the stated norms at fixed N, period, and thresholds.

Uniformity in the block-noise coefficient. All fixed-step estimates above depend on κ through the displayed positive gaps, finite powers of κ^{±1}, and the stipulated kernel and chart bounds. On a compact positive interval with uniform input margins, their finite maxima and positive minima give the same constants. The Gaussian, seed, and tree estimates retain their reserves, and the startup estimates use the same argument. This proves the uniformity asserted in Theorem 7.1.

A single vacuum schedule must serve all the physical fields and test points chosen later. We fix it before making those choices, allowing a finite list of additional requirements at each smoothing index. Section 48 gives the requirements of the field arguments and places them in this order of choices.

A common physical period. Take the physical period R to be an integer divisible by four. Since all L(j) are odd, every lattice side remains divisible by four for the reflection arguments. In output-site units, all cover and representability requirements at a transition are bounded by C_{L}𝔯_{m−1}. The constant includes the finite neighboring data, 𝔯_{m}/𝔯_{m−1}, L_{m}, and fine-stencil factors. The period errors in Theorem 9.1 and Lemma 14.1 require only a fixed enlargement of the same bound.

Lemma 16.2 (Shooting the bare coupling). For every admitted R and finite cutoff depth N, one may choose a bare Wilson coupling whose admitted trajectory reaches β_{0} = β̄. The choice may depend on N, R.

This completes the construction and scale schedule for the cutoff Wilson measures. Part II develops the normalized fields and their separated correlations, using the finite demands listed in §48 for this choice order.

### 17. Fixed-period ultraviolet convergence

[November, p. 197](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=197)

Fix the physical period and let the ultraviolet cutoff recede. The free metric converges on a complex momentum strip. For the interaction, convergence also requires control of the coupling calibrated at the coarse end of the recursion. We give a criterion combining this calibration with contraction of the interaction data, then extend it to normalized singleton and mixed sources to obtain convergence of correlations from convergence of the represented data. The preceding sections supply the linear estimates. For the nonlinear conditions stated here, Section 19 verifies the vacuum estimates, and Section 23.4 completes the source estimates using Part II.

The schedule and all rules defining the construction remain fixed while the cutoff is removed. This matters because the quadratic kernels of Section 7.3 depend at every level on the history from the bare cutoff N. Holomorphy in the bare coupling alone does not control that dependence. Nor does fixed-period convergence establish universality or remove the later infinite-volume extraction.

Theorem 17.1 (Cutoff limit of the free metric prescription). At each fixed m there is a width η_{m} > 0, independent of N, on which (17.2) and both H̃_{m}^{N}, (H̃_{m}^{N})^{−1} extend to bounded periodic holomorphic symbols and have full-sequence bounded holomorphic limits, uniformly on a possibly smaller strip of positive width. On the real momentum torus all these metrics and their limits are uniformly positive definite at level m. This is also convergence of kernel coefficients in absolute exponential weight at a positive rate, with any fixed polynomial factors in the native displacement. In particular it gives fixed-period convergence on every discrete momentum mesh including zero.

The two boundary data enter the recursion at opposite ends. The inverse coupling is calibrated at the coarse end, while the regular and forced interaction data are prescribed at the fine end. Contraction controls the latter data as we block toward the coarse end. To identify a unique limiting trajectory, we must also control how the interaction changes the coupling along the way.

Theorem 17.4 (Full convergence of the represented vacuum data). Under Assumptions 17.3, all fixed-level entries x_{m}^{N}, β_{m}^{N} converge, with strong convergence in ℰ_{m} for the first, independent of the details of the shooting or the final x_{N}^{N} as long as the assumptions continue to hold with the same limiting maps.

Proposition 17.7. On these assumptions the transferred bare space at each level from N down to d is again represented by a graph R = 𝒴_{m}^{N}c over the full coordinates (including the unit with no remainder), with ‖𝒴_{m}^{N}‖ ≤ K_{m}. At every fixed level this graph converges in norm along the full sequence. Thus the unextracted singleton data at every fixed aligned intermediate level m ≥ d of each cutoff field normalized to prescribe its coordinates at level d have strong full limits.

Proposition 17.8 (Mixed coefficient version). Fix a stopping level ℓ at or above all field reference levels, and an aligned configuration with all the ancestor separation conditions needed until that level. Suppose the first two criteria (Assumptions 17.3 and 17.6) hold here, using the corresponding family version of the singleton criterion. Suppose the mixed terms of a complete marked density are transferred in Banach spaces independent of N, and let y_{m}^{N} denote these terms expressed in normalized variables so that the allowed mixed input cap is one. Assume: • For the fixed configurations used, the normalization of the mixed Banach spaces at each fixed level is independent of N. Units are factored out and restored by their singleton data. Along the actual singleton and vacuum trajectories we have ‖y_{N}^{N}‖ ≤ 1/8 and

```text
y_{m−1}^{N} = ℱ_{m}^{N}(y_{m}^{N}),     ‖ℱ_{m}^{N}(Y )‖ ≤ 1/8  (‖Y ‖ < 1)
```

for m > ℓ, with ℱ_{m}^{N} holomorphic on that ball. • On each fixed input of norm at most 1/8 at fixed m these maps along the convergent singleton and vacuum trajectories have full limits. In particular changes of singleton and vacuum data are included in this limit assumption. • Convergence of all the data at the fixed stop implies convergence of its represented product expectation, including vacuum denominator, with the limiting denominator nonzero. Then the product expectation of the aligned insertions has a full UV limit, assuming the transfer represents the actual inserted density. If, in addition, these product hypotheses can be applied at a sufficiently fine fixed stop to a dense family of configurations that are eventually literal cutoff placements, and there are uniform value and lattice Lipschitz bounds on compact subsets of configurations with all coordinate projection gaps positive, this gives full point convergence on those generic configurations. If also there is a uniform value bound on compact sets separated in full coordinates, including where individual projections tie, this implies joint distributional convergence on smooth compact tests supported on the noncollision set.

### 18. Convergence of the linear and stationary data

[November, p. 204](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=204)

We apply the convergence criterion first to the prescribed linear and stationary data. The assumptions below isolate the bounds needed for that application. Theorems 8.1 and 9.1 supply them, and Section 9.5 gives the estimates that distinguish the different input coefficients.

Proposition 18.2. Under Assumptions 18.1, make a schedule choice to include strict contraction margins for the separated linear estimates there. Then all the prescribed kernels

```text
A_{0}, T, ℳ, 𝒩, ℓ, Ψ,  r_{2}, r_{3}, r_{4}
```

at any fixed step converge as the ultraviolet cutoff is removed along any sequence, independently of extraction, in smaller analytic or exponential widths as appropriate. For the path arrays this includes the working path width if chosen with the margins above. The prescribed kinetic increment α_{m}^{N} also converges at each fixed m.

For the classical output arrays, treat r_{3} first. At a fixed step and on every fixed mesh of an admitted period, convergence for fixed r_{3} input of the cubic residual symbol (before curvature lift) follows by the preceding calculation and the exact finite-period matching prescription: that symbol on the mesh is defined using precisely these Taylor jets with the same prescribed periodized kernels. Use the uniform analytic strip estimates for that symbol, assumed above. The meshes of arbitrarily large fixed admissible periods are dense in the real momentum torus; hence convergence on those meshes implies convergence boundedly on a smaller strip by normal families and analytic uniqueness. Apply the fixed Laurent lift and canonical path assembly with their width losses to obtain convergence in (18.1) at the output working width. This last conversion uses both the lift bound and the shortest-path rule of (9.3): after the lift, weight each Fourier coefficient using a smaller exponential rate and sum, with the stated output margins paying the fixed length and displacement powers. All fixed symmetry averages and the fixed tensor basis conversions are bounded at this stage. Thus the step’s cubic-array map on every fixed input has a full limit.

Even for a contractive recursion we need convergence of each step map on fixed inputs. We compare maps at different cutoffs on one common space of labeled coefficients. Section 19 verifies the nonlinear bounds from the component estimates. The implication proved here uses all the assumptions stated below.

Lemma 18.4 (Fixed-input convergence using the absolute expansions). With Assumptions 18.3, F_{m}^{N} and e_{m}^{N} of Assumptions 17.3, from the normalized vacuum transfers and the kinetic remainders after removal of the prescribed α_{m}^{N}, have the required strong limits on fixed inputs at fixed period.

Corollary 18.5 (UV limit under the nonlinear inputs). Under Assumptions 18.1–18.3, choose the schedule with the finite margins in those assumptions and the margins of Assumptions 17.6. Then the fixed-level represented vacuum data converge at each fixed period. Also on these hypotheses and the separated value and generic lattice Lipschitz estimates of Section 23.3 and (23.17), the UV limit of the correlation functions tested away from coincidences at fixed period does not require an extraction.

### 19. Complex coupling bounds and the full ultraviolet limit

[November, p. 210](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=210)

To apply the ultraviolet criterion we still need the vacuum inputs of Assumptions 18.1 and 18.3 for the Wilson trajectory in Corollary 18.5. Part II establishes the source inputs, and Section 23.4 completes the correlation-function argument. The vacuum estimates require disks of complex inverse coupling. We obtain them from the absolute component bounds in the proof of Theorem 7.1, using the decay reserved on each support. Bounds and continuity for the real measure alone do not control these disks.

Theorem 19.1. There is one admitted Wilson schedule satisfying the estimates and fixed prescriptions above, with the finite pre-L and post-L gates imposed at every stage, including the first plateau, for which the following conclusions hold. At every fixed admitted physical period, the normalized represented vacuum data at each fixed level converge along the full sequence of ultraviolet cutoffs. For every fixed admitted finite family of fields, the correlation functions converge on smooth compact tests supported away from coincidences, as in Corollary 18.5. A field-independent constant not fixed by normalization is excluded from the represented data in this statement.

By enlarging the finite tree-test exponents in the real-field estimates, thus using a fixed spare exponential on each constituent, we can pay (19.1) both in the first component sums and when a component is used in the second logarithm sum. Its rate tends to zero after delay. The delay condition is attainable at every stage, and one can include for instance also the demand C_{L}(1 + 𝔯)^{C}β̂^{−2ε} ≤ c/J along the constructed schedule.

In particular the radii in Theorem 17.4 can be taken to be r_{m} = c_{∗}(β̂_{m})^{1−ε}, with a_{m} in the kineticcap convention only of that theorem (not lattice spacing) taken β̂_{m}^{−1/10+ν}. Require β̂_{m+1}/β̂_{m} ≤ 2 and choose the level-zero target β̄ with the early-level delays and so large that

```text
c_{∗}^{−1} ∑_{m≥1}(β̄ + 𝔟m log 3)^{−11/10+ε+ν} < 10^{−3},     𝔟 = (11C_{A})/(24π^{2}).
```

The required small sum follows from β̂_{m} = β̄ +𝔟 ∑_{i=1}^{m} log L_{i}. By Sections 16.1 and 48, at each stage we can impose the finite requirements on exponents, disks, and kernels for both transitions of the smoothing index, together with the startup thresholds. After the first stage, extend the preceding plateau until the thresholds for the new stage are reached, keeping β̄ fixed. This puts the additional conditions into the schedule at every level and uniformly across cutoff depths.

This proves the vacuum and complex-ball inputs of Assumptions 18.1–18.3. The verification of the source input and the resulting correlation-function conclusion are completed in Section 23.4, after the required source and reflection estimates. □ Remark 19.2. Theorem 19.1 gives full-sequence convergence at each fixed admitted physical period. The infinite-volume construction and the choice of a scalar vacuum phase are treated separately in

## II. Renormalized observables and correlations

### 20. Overview of Part II

[November, p. 218](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=218)

The Wilson measures of Part I describe gauge fields at successively finer lattice spacings. To construct a local field we must identify the observable that represents it on each of those lattices. Small plaquettes approximate curvature, and their products and finite differences approximate gauge-invariant polynomials in the curvature and its covariant derivatives. But coarse-graining mixes these local expressions and changes their normalization. The microscopic coefficients must therefore vary as the starting lattice becomes finer.

We fix this freedom by prescribing the observables at a common physical reference scale. The source estimates follow them through the same exact RG steps as the probability measure, controlling both their mixing and the additional interactions generated along the way. Reflection positivity then turns these local estimates into bounds for products of observables, allowing us to take their continuum limits. We finally determine which labels give distinct continuum fields. This yields a system of local fields with derivatives and a conserved stress tensor, together with the Euclidean correlations needed for Part III.

Following local observables. A gauge-invariant function of finitely many nearby links is called a local cylinder. For example, subtracting the constant term from the trace of a small plaquette and dividing by the appropriate power of the lattice spacing gives a candidate for a curvature-squared field. At a fixed cutoff, its expectation is an ordinary finite-dimensional integral against the Wilson measure.

The repeated patterns can fill an arbitrarily large periodic box. We therefore need the source estimates to bound their contribution per cell uniformly in the number of copies. With this bound, the chessboard inequality gives correlation estimates independent of the lattice spacing and the volume. The same uniformity will be important when we select a vacuum phase: it prevents the selection from destroying fields that the local estimates detect.

After taking the cutoff limit at fixed period, we let the period tend to infinity. Uniform local bounds give compactness for each finite collection of labels and tests. Diagonal extraction selects one subsequence of periods for all the correlations, giving a single hierarchy S. Multilinearity, reality, permutation symmetry, reflection positivity, and the unit all pass to this hierarchy. The infinite-volume fields are thus defined together before a vacuum phase is chosen.

Part III will identify the translation flux with differentiation and the angular flux with continuous rotations, fixing the tensor’s physical normalization. The bounded approximations on a fixed grid constructed here provide an additional link between continuum positivity and positivity of ordinary functions in the Wilson integral. They will be used in the vacuum argument. From lattice observables to continuum fields For each finite family of renormalized observables, the separated correlations and their prescribed positional derivatives have full ultraviolet limits at every prescribed period. One common subsequence of periods then gives an infinite-volume Euclidean hierarchy. Its nontrivial physical field spaces are compatible across weights, carry derivatives, and contain a conserved stress tensor. The correlations retain reflection positivity and the uniform local bounds needed for reconstruction.

### 21. Local cylinders and transfer of one source

[November, p. 220](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=220)

A fine-lattice observable enters the same conditional integral as the vacuum density in the Wilson trajectory of Part I. What we need to track is how the integral changes the observable. At each scale we extract its finitely many curvature-polynomial coordinates and retain the remainder, whose low-order jet vanishes. This decomposition lets us prescribe the field at a fixed reference scale and later compare products at separated points.

A local lattice observable has finitely many curvature jets through any prescribed weight. Recall from §3.2 the complex space E_{D_{∗}}, its real form, and its real graded basis P_{α}. Two gradings enter its local estimates. The engineering weight n_{α} determines how the observable scales with lattice spacing. The factor degree l_{α} counts the curvature factors, and hence the powers of the good-field threshold in the norm. We construct the projection onto these coordinates and a fixed lattice representative for each element of the space.

A fine link field that is polynomial in position is reproduced to the relevant degrees by the leading block map. This connects a cancellation at the flat field to decay under blocking. A remainder whose finite jet vanishes gains an extra power of L^{−1}. We establish the cancellation for logarithmic jets and then use it in the gauge-invariant source estimate.

The next estimate compares the exact conditional transfer with this triangular action. It controls both the coordinate error and the contracting remainder, including the constant coordinate and the identity jets needed for every support size.

A source marker records an inserted density before normalization. Fix an anchor o and a central marker λ with λ^{2} = 0. The coefficient of λ in the following expression is the represented insertion, relative to the same product Haar measure as the vacuum density (7.4):

```text
exp(𝒱_{f} + λ [(𝐜)_{0} + 𝟏_{𝒢_{Y_{D_{∗}}}} ∑_{α>0} t^{−l_{α}}(𝐜)_{α}f_{α} + ∑_{i} 𝟏_{𝒢_{X_{i}}}𝖥_{i}])
```

(21.9)

```text
×    ∑_{𝔞 admissible} ∏_{γ∈𝔞}(K_{γ} + λK_{γ}^{s}).
```

Here 𝒱_{f} includes the vacuum scalar, action, and masked regular terms. The four source entries are the global constant (𝐜)_{0}, the canonical local fields with weighted coordinates (𝐜)_{α}, smooth remainders 𝖥_{i}, and bounded remainders K_{γ}^{s} carried by a component with a bad-field flag. These are the entries of the representation introduced in §3.3. The admissible label selections use exactly the vacuum compatibility relation, cover the actual bad-site set Bad(U) exactly, and retain every internal predicate. Identically zero vacuum entries may be added. Each K factor remains unnormalized.

Lemma 21.3, and the derivative reserves used by the estimates below. Assume that these data and the period and placement conditions are admitted by the schedule of §16.1. Choose L sufficiently large for these fixed data, and then choose the coupling threshold at that L.

Lemma 21.3 (Conversion of source support). Let X be the original support of an incoming regular or forced source, and put s = d_{M_{f}}(X). Include every dependency used for integration or selection, with the endpoints of its indicator reads, and preserve the original support for the gas incompatibility relation. A final output-flag read on the unintegrated field has the evaluation-only region specified in §7.1; that region becomes an integration dependency if the field is integrated later. For each exponent a_{out} in the prescribed finite list, the projected support Y and the choices of §16.1 may be arranged so that

```text
(21.11)               d_{𝔯}(Y ) ≤ c_{0} + c_{1}s/L,     a_{out}d_{𝔯}(Y ) − a_{in}s ≤ C_{J} − c_{J}s.
```

The list includes a_{in}+20 and every further fixed exponent required by the stated logarithms, mergers, and powers of occurrence or cover sizes.

Lemma 21.4 (Absolute source transfer and deletion consistency). Use the finite choices and hypotheses above, including (21.11). Apply one blocking step before physical rescaling, with the same radii ϱ at input and output, and assume Θ ≤ ĝ^{2}. The chosen vacuum construction gives an exact polynomial representation with the following properties.

21.4. Proof of Lemma 21.4: integration and bulk source terms. The vacuum component decomposition is an exact identity of densities and therefore still holds with marker-polynomial coefficients. The new issue is how to sum the connected components carrying a source. Rooting the norm at one prescribed marker keeps the bound local to that insertion, with no sum over unrelated insertion sites.

Lemma 10.8 puts all its U arguments, indicator plaquettes, and neighboring stencils strictly inside the good domain. Remote eligibility requires the complete query at all these sites. When it fails, retain the original protected factor and the query, which joins the term to a required seed component. For a long or wrapping support, the query includes every indicator plaquette, coordinate, Gaussian and tag stencil generated by potential and marker arguments, as in (11.6); only the stated small-d_{M_{f}} case uses a common hull.

The standing finite support reserves absorb this cover-size polynomial and the required post-L powers of 𝔯, leaving a positive coupling power on unmarked site-hit sums. The logarithm recursion therefore gives (21.19) for the source part in the full output norm, based at whichever marker anchor is most expensive. Every such anchor belongs to the connected union, so the single reanchoring estimate suffices. The same recursion keeps an unmarked site-hit bound g^{c} with the auxiliary weights. A repeated u_{Γ} repeats its complete first-expansion majorant, including those weights. For example, to end a logarithm at exponent a, one may start it at a+4: the reserves cover reanchoring and (12.11), with further fixed reserves for the site-hit conversion and later mergers. All old-to-new conversions use (12.1) or (21.11), and the schedule fixes this finite list before L.

A signed difference may retain the disjoint union of the two initial remainder label lists, but matching canonical coefficients are combined and all maps use the same vacuum representation. Equivalently, after separate propagation, identify matching canonical descendants before subtraction. Orientations, tags, geometry, and derivative conventions must agree, and comparisons across blocking offsets require the prescribed hierarchy alignment. Under these conditions the output coordinates and labelled remainders of a difference are exactly the differences of the outputs. Stronger norm orders and support reserves estimate these same maps without changing the canonical cylinders.

Return to Theorem 21.2. The exact unit is carried with its physical factor L^{D_{∗}}. For the remaining source put M = |𝐜_{≠0}|_{1} + r_{src}. When M > 0, linearity permits testing the singleton at radius

```text
ϱ = c_{J}ĝ^{2}/M.
```

Choose c_{J} small enough for (21.3) and the fixed representative support. Then all canonical basis terms are included and Θ ≤ C_{J}ϱM ≤ ĝ^{2}. Divide the polynomial bound by ϱ and multiply by L^{D_{∗}}. After the finite powers allowed in §16.1 have been absorbed by the coupling delay, (21.14) gives

```text
(21.22)                                       g^{1/8}M
```

for every extracted coordinate and remainder except the regular outputs of (21.15). This includes the divisor ϰ_{c}^{−1} for all forced coefficients, including those produced when the indicator of (21.15) is moved. The choice order remains L for the pre-L requirements, then the post-L data and delay, including L^{D_{∗}} times the powers of (12.2). If M = 0, the exact unit and coefficients vanishing on their used domains give the conclusion directly. We now estimate the remaining regular outputs.

### 22. Exact reference normalization and joint source propagation

[November, p. 245](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=245)

To prescribe a field at a fixed reference level, we must choose a cutoff cylinder whose exact transfer has the desired curvature-polynomial coordinates there. The remainder travels with those coordinates. Bounding it in a cone makes the coordinate map invertible. The same construction lets us compare another insertion with a normalized one. When their coordinates match at a chosen terminal level, their signed difference decays toward coarser scales. Joint source estimates extend this comparison to expectations with other insertions present.

The identification ι_{D_{∗}} of §3.2 relates the reference-coordinate copy to the polynomial space used in the local readout. Fix one first admitted reference level m_{D_{∗}} for each weight D_{∗}; write m_{d} when the weight is called d. This level may be chosen deeper for a larger weight, but it is common to every primary column at that weight and to the ordered extraction. A later comparison may terminate at another level m_{0} ≥ m_{D_{∗}}.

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

A single marker follows one observable. A joint expectation also depends on mixed coefficients, those involving at least two insertions. We root their norm at one marker so it sums all mixed terms that meet the chosen insertion. Separation of the insertions gives additional decay in support size, which lets this local norm propagate under blocking.

Theorem 22.4 (Exact propagation of the complete source polynomial). Suppose ℳ_{m} ≤ ĝ_{m}^{3}, and suppose the hypotheses of Part I and Theorem 21.2 hold at every order used in this step. After transfer from m to m − 1, assume the output singleton envelopes bound all corresponding source representations at the chosen output orders and exponents, as in (21.10).

The cutoff vacuum already has the form (7.4) with the stronger hit bounds of §16. Merge each marked flag-dependent term with every overlapping selected unmarked K, retaining the original cover, all constraints, and overlaps among the marked terms. Exact old coverage ensures that every merged component containing such a marked term contains at least one selected unmarked K. Apply its old hit bound w_{N}, with one inflation by ϰ_{N}^{−1}, and the tree recursion of §21.5; undo that inflation once for each resulting marked K. The coefficient retains the nonempty recorded flag set prescribed by exact coverage.

### 23. Product grouping, reflection bounds, and limits

[November, p. 255](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=255)

As blocking brings nearby insertions together, the short-distance comparison requires their product to become a single source. We group the selected factors and any counterterm in the exact source representation. Reflection positivity then converts estimates for whole replicated arrays into local bounds on correlations, from which we can take limits at separated configurations.

Lemma 23.1 (Exact grouping of product sources). Apply the following linear projection to the density coefficients in each region:

```text
Old selection in region i             New marker factor
empty                                 1
all a_{i,1}, . . . , a_{i,n_{i}}      λ_{i}
c_{i} alone                           −λ_{i}
nonempty proper part of the product  0
```

The old algebra already excludes a counterterm together with any product marker. Apply the regional projections by their tensor product, leaving untouched markers and their alternatives unchanged.

Each compensation requires a flag and a covering gas term. Merge it with the current K terms, retaining all earlier predicates and exclusions and imposing exact disjoint coverage on the resulting supports, with the same final flag-read convention. Apply (12.12) once more. If needed, convert the new-marker root bounds to site-hit bounds at a weaker exponent, using bounded new-marker multiplicity. Inflate every previous K weight by ϰ_{k_{0}}^{−1}, including marked terms and their mergers, which already retain one divisor. The vacuum hit bound becomes ϰ_{k_{0}}, and the marked hit bounds retain the same small powers of g. Each new forced result contains an earlier K and therefore retains one output divisor.

The chessboard estimate, in the form developed by Fröhlich, Israel, Lieb and Simon [29], bounds the correlation of observables in different cells by the product of their individual replication seminorms. We apply it to the normalized cutoff cylinders of §22.1 and their literal translates under the actual Wilson laws. The field lists, weights, reference levels, and normalization are fixed before any later spectators, arrays, or test positions are chosen. Write ω_{N,R} for normalized cutoff expectation and continue to suppress the period in O^{N}. Every admitted R is an integer in the reference units a_{0} = 1 and is divisible by four.

Osterwalder and Seiler established reflection positivity for planes through link midpoints [8]. Menotti and Pelissetto extended their proof to planes through lattice sites [30]. We derive both forms here for the pure-gauge Wilson measure. Take two parallel antipodal seams perpendicular to a coordinate axis. Reflect oriented links by the lattice symmetry and conjugate functions of the field. For seams through link midpoints, the resulting Gram form is positive on bounded gauge-invariant cylinders supported in one half; strict interior support suffices.

To see this, use endpoint gauge transformations in one half to set the crossing links to the identity, independently at the two seams. Every use has half-width at least two cutoff links. Conditional on the crossing links, these changes preserve product Haar measure on the remaining links and all plaquette weights; gauge-invariant probes are unchanged. Integrate the probability Haar measures of the crossing links. Each seam plaquette then couples one transverse positive link in each half, in the same orientation, through

```text
e^{−β_{N}} exp(β_{N}d_{rep}^{−1} Re tr(AB^{†})) ,
```

where A, B are the corresponding unitary transports. The real part of their matrix-entry inner product is a positive-definite real kernel, and its exponential is positive definite by the nonnegative power series. Products preserve this property. All other plaquette factors occur in reflected halfpairs, which proves the Gram positivity including normalization.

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

Lemma 24.1 (Conditional free covariance and lifted decay). Assume these data, large admitted periods, and endpoint multidifferences through the desired finite orders. Then (24.2)

```text
𝖯_{j}^{cond} := 𝖯_{j−1} − Ψ_{j}𝖯_{j}Ψ_{j}^{⋆} ≥ 0,     𝖯_{h}^{low} := Ψ^{[h]}𝖯_{h}(Ψ^{[h]})^{⋆},     Ψ^{[h]} = Ψ_{1}⋅ ⋅ ⋅ Ψ_{h},
```

‖∇_{0}^{α}Ψ^{[h]}‖_{row,exp} ≤ C_{α}C_{J,α}^{h}L^{−h(2+|α|)}, |(∇_{x}^{α}∇_{y}^{γ}𝖯_{h}^{low})(x, y)| ≤ C_{J,α,γ}(C_{J,α}C_{J,γ})^{h}L^{−h(4+|α|+|γ|)}. The assertions have the following domains and qualifications.

Corollary 24.2 (Symmetry-compatible cuts of the conditional kernel). Under the hypotheses of Lemma 24.1, the cover representation of 𝖯_{j}^{cond} may be cut at displacement cM_{k−j}^{2}, or at the corresponding 𝔯-box size, with row and column error C_{L}e^{−c_{L}M_{k−j}^{2}}. The constants include the dependence on the fixed c > 0. Shortest paths may be attached to the retained cover terms, with their true lengths used in the cut. The cut may respect the ℌ transformations of type, orientation, and basepoint phase.

Lemma 24.3 (Continuum comparison for the curvature kernel). Fix endpoint forward-difference multi-indices α, γ at this stage, and write d = |α| + |γ|. On the torus at level k − j, of side n = n_{j} in native sites, let z be any lift of x − y with |z| ≥ 1. The continuum term below uses this chosen lift. Then

```text
|∇_{x}^{α}∇_{y}^{γ}𝖯_{j}(x, y) − ∂_{x}^{α}∂_{y}^{γ}C_{M}(x − y)| ≤ C_{J,α,γ}(|z|^{−5−d} + (1 + |z|)/n),
```

(24.4)

```text
C_{M}(z) = 1/(π^{2}|z|^{4}) ⋀^{2}(I − 2ẑ ⊗ \widehat{z)} ⊗ I_{𝔤}.
```

In C_{M} and its derivatives we use the standard Euclidean metric, with |z|^{2} = ∑_{μ=1}^{4}z_{μ}^{2} and ẑ = z/|z|. In the error bound on the right, any equivalent norm may be used at the cost of changing the constant. The operator ⋀^{2} is the induced action on ordinary two-forms, using the same positively ordered pair coordinates and basepoint convention as the lattice kernel. The first error term is the local lattice-to-continuum error; the second is the finite-period error. The constants are uniform in the adopted finer ancestry.

### 25. The weak comparison sequence

[November, p. 277](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=277)

We compare a fixed finite family of normalized Wilson observables with free curvature by following a further stretch of the same Euclidean construction at short distances. The stretch begins at a deep level k, with step j corresponding to level k − j. At k we remove the physical factors a_{k}^{D_{s}} and calibrate the finite curvature-jet coordinates. We then lower the threshold used to represent the density. An exact compensating identity preserves both the Wilson law and its represented normalization at this starting level. Each subsequent block kernel pushes the unnormalized density forward at the specified coupling, without further physical L^{D_{s}} factors on the markers. It is on this smaller-threshold representation that we obtain estimates for comparison with the free field.

Lemma 25.1 (Alignment and multiplicity of reflected probes). For an array satisfying the preceding placement and offset requirements: (1) Distinct marker positions allowed together by the marker algebra have projected ancestors separated through level k, including across seams, by more than the requirements of Theorem 22.4.

Use the general choice order of §16.1. The table below records the additional finite requirements for one weak comparison and the estimates they support. These requirements are included at each index J through an increasing exhaustion of finite field and test requirements. A comparison is used only after its requirements and thresholds have been included. Choice Required scope and purpose Dependency Fields and dis- Fix the fields, m_{∘}, and υ for all rounding, de- Choose jointly for comtance rivative, two-point, determining-matrix, and parisons that use one in-

```text
arity estimates in (23.18) and its later uses, version or one calibra-
and for Lemma 27.1.                           tion.
```

Taylor and error Take initially D_{t} ≥ D_{s} + 2 for every s, then After the finite family orders increase D_{t} and D_{gain} for all required errors. and distance exponent;

```text
In particular, include the dependence on ev- before J, L.
ery υD_{s} and on m_{∘} in the tolerance removal
of §26.
```

Polynomial and Include the required projection, label, and Include the highest ordifference orders derivative orders in the earlier estimates, for ders both on the inner

```text
example k(j′) ≥ D_{t} + 1 where this family stretch and in prepara-
is included.  Require J − 2 to cover every tion from N.
spatial-difference order, for example through
2+max_{s} D_{s} at each endpoint simultaneously.
```

Support and Choose working input support rates a_{in} Finite choices before L, symmetry require- with enough larger reserves for threshold at every smoothing index ments re-expression, comparison, and corrected- used on the plateau.

```text
product stopping. Include §21, (21.11), and
(12.1), and all stencil and ℌ transformations
of paths and masks.
```

Block ratio and Choose L for these requirements and (25.3); Use the internal order of thresholds then impose the fixed-L thresholds, delays, §16.1.

```text
and period conditions below together with
§22.1.
```

Compatibility maps on several weight spaces use the same chosen υ, D_{t} and the corresponding finite tests whenever they occur in one inversion or weak comparison.

Lemma 25.2 (Selection of a comparison stretch). After the finite requirements above have been included at a fixed stage, a constant-L plateau can be lengthened to contain a level k for which the complete stretch from k through k−h remains on that plateau and satisfies the stated size inequalities, the ordinary Wilson conditions of §16.1, and the reference requirements.

At level k the cutoff fields already have their prescribed nonlinear holonomy jets. The free comparison tests a different object, a finite polynomial in linear curvature. We calibrate the complete source representations to account for the difference. First undo the engineering scaling, then expand the specified smooth terms on one common good region. The placement, projected ancestors, and blocking offset stay fixed while the coefficients are calibrated.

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

Fix the support-exponent list for this endpoint and the corrected-product calculation below, including the cube alignment, radius restoration, packing and enlarged-support tree estimates, and subsequent propagation. The preceding comparison supplies this finite list at each output. A choice beginning at a_{in} + 10a, with fixed a > 0 (for instance a = 1), is available when it dominates the required list; all its constants are included in (25.3) and (25.2) before this use. Choose D_{t} so that the unweighted remainder has the fixed power ϖ^{−D_{gain}} required after the finitely many radius restorations below, taking D_{gain} ≥ 50 or a larger fixed value when those data require it.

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

Lemma 26.1. This multiplies the whole density by e^{− ∑_{I} c_{I}(λ)}. The same multiplication may be made at any earlier level after k, or at the bare cutoff N, with the symbols in their physical units. The calibrated cylinders in (25.12) transform under ℌ with exactly the translated or transformed centers and the corresponding action ρ on labels and tensor arguments, as in §25.3. The continuum formula for c_{T}^{0} has the same tensor and conjugation transforms. Hence Lemma 27.1 applies to every replicated correction.

Estimate each regular coefficient on its own good event. In A, (27.1) and |T| ≤ m_{∘} bound each centered coefficient 𝖶_{b_{∗}}^{T}−c_{T}^{0}, with its restored radii, by ϖ^{−7/8+o(1)} at its marker root. This includes the exponent charged for the cube mask, by (25.2) and its stated reserves. For example, a choice D_{gain} ≥ 50 large enough for the finite demands above makes the one-cell remainder in (26.4) at most ϖ^{−20} after undoing \widehat{ϱ,} restoring ϱ^{ext}, and charging the support exponents. The sum over allowed T in a cell is finite. In B the same remainder bound is available, while the principal term is ϖ^{−ϵ+o(1)}. For regular terms meeting at least two cells, use (26.5) for 𝒳_{b_{∗}}(ϱ) with a fixed spare support exponent.

At level h the lattice has n sites, one for each reflected copy in (23.9). Compare the full corrected numerator and its vacuum denominator by estimating their integrals separately. Only four global link integrals remain. Their contribution to the bound disappears after the nth root in the admitted volume limit.

On the origin-calibrated k-grid, each source has a fixed microscopic stencil that fits inside its cell with the stated seam margins for all sufficiently fine cutoffs. This holds for the whole product in

### 28. Local fields detected by separated correlations

[November, p. 313](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=313)

Two local labels represent the same field in the ordered limits of §23.2 precisely when their difference vanishes against every allowed family of separated insertions. We approach this test from both sides. Wilson equation cylinders give exact null directions for the cutoff law. Calibrated reflected tests from the free theory distinguish the remaining directions. The resulting identification of the finite-dimensional quotients lets us compare successive weights and define distributional derivatives on the field classes.

The free comparison gives a concrete model of the directions that survive. We first describe its equation ideal in the finite jet space and then show that finitely many positive reflected tests distinguish every class in the quotient.

Lemma 28.1 (Finite positive detectors for the free quotient). For the continuum free Wick correlations with covariance (24.4), the labels null in all separated correlations are exactly I_{D}. There are finitely many smooth compact reflected two-point Gram tests, with disjoint positive and reflected supports, whose sum is positive definite on W_{≤D}^{0}.

Lemma 23.2.

At fixed degree, finitely many nonzero momentum and polarization evaluations, including independent color tests, separate this finite-dimensional one-leg quotient. Their tensor products are injective on its tensors and hence on the required symmetric powers and graded subspaces. The tensor kernel is exactly the polynomial ideal with at least one null leg in each product. Restricting to gauge invariants preserves that kernel: average a presentation over the compact group G at the fixed degrees to obtain invariant color contractions. The reflected kernel on E_{D} is therefore exactly I_{D}. Finally, positive finite-dimensional Gram forms with this common kernel contain a finite subfamily with the same kernel. Their sum is positive definite on W_{≤D}^{0}, proving the lemma. □

Lemma 28.2 (Wilson equation cylinders). At cutoff N there is a real vector space of local Wilson equation cylinders 𝒥 , of dimension dim I_{D}, intertwining ℌ and conjugation. At any desired blocking offset of the ℌ-covariant hierarchy, its members have the following properties.

### 29. Finite-cutoff field coordinates and derivative bounds

[November, p. 318](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=318)

At finite cutoff we can distinguish equation cylinders from physical field coordinates by testing them against separated insertions. We make that distinction at each blocking offset by solving a finite square system. Smooth detector tests then control the normalized lattice differences. All these estimates hold for the original Wilson law before either limit.

Translating an origin-normalized cylinder shifts its stencil relative to the coarse grid. The translated cylinder need not have the prescribed normalization on this new hierarchy. We therefore keep its blocking offset, the residue class of its cutoff site together with the induced ancestor and calibration convention. The decomposition below uses the actual position and the full stencil. We will need both for the local stress fluxes.

Let 𝒩_{D,N,R} denote the reference-coordinate image of the equation cylinders of Lemma 28.2, matched at their common reference level m_{D}. In a fixed invariant real inner product on the reference space, take the orthogonal complement of this image. This is the physical complement at finite cutoff, defined before passing to the limiting field quotient.

Theorem 29.2 (Finite-cutoff Wilson derivative bounds). Choose one strengthened admissible schedule accepting the finite demands specified above. Fix a finite family of bounded reference labels of weight at most d, a nonnegative integer h, a fixed bound on the lattice steps, and 0 < η < 1/2. There are constants C_{d,h,η} and C_{h}, a cutoff threshold N_{0}, and a period minimum R_{0}, depending on these data but not on N or R, with the following property. For every N ≥ N_{0} and every admitted period R ≥ R_{0}, every cylinder F_{N}^{[h]} obtained from this family by at most h normalized coordinate differences, including its fixed stencil shifts and symmetry transforms, satisfies

```text
(29.6)                 z_{B}^{site}(F_{N}^{[h]}) ≤ C_{d,h,η}B^{−(d+h+1)},     B = a_{m} ∈ [a_{N}^{1/4}, 1],
```

whenever the nominal placement has relative margin η and its entire stencil is inside the cell. The same estimate holds for the compatible centered link-cell arrays: the first center lies on the hierarchy grid admitted for that comparison, the cell sizes use the odd-block convention, and the corresponding seam and whole-stencil margin conditions hold. Moreover, for a constant C_{F} depending only on the original finite family,

```text
(29.7)                               ‖F_{N}^{[h]}‖_{∞} ≤ C_{h}a_{N}^{−(C_{F}+h)}.
```

The constants and thresholds may depend arbitrarily on the fixed order h. These statements do not assert a bound uniform as h → ∞. The weak calibration and corrected-product estimates listed above hold on the same schedule, with their original finite-family quantifiers.

The generic point limits required a gap in each coordinate projection. The full-sequence convergence theorem and the finite-cutoff derivative estimates now give uniform convergence at every mutually separated configuration, including those with projection ties. We work at fixed period with the original Wilson law, before choosing a character.

Corollary 29.4 (Separated kernels and their lattice differences). Use the common strengthened schedule of Theorems 19.1 and 29.2 with the detector choices just described. Fix any prescribed period R and finite tuple of field labels. The cutoff Wilson moments G_{R}^{N} have a common smooth periodic limit G_{R} on configurations of points distinct modulo R. For every fixed finite composition of coordinate differences, the multilinear interpolants of the differenced moments converge, along the full mesh sequence, uniformly on each compact subset of this domain to the corresponding derivative of G_{R}. This includes the empty composition. Each difference may use endpoints −p and q mesh steps along its slot and axis, where p, q ≥ 0 are integers with p + q > 0 and the divisor is (p + q)a_{N}.

### 30. The local field quotient and differential system

[November, p. 327](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=327)

An equation cylinder is exactly null by Haar integration by parts, but its matched reference coordinates come from a finite-cutoff comparison. We must identify what happens to these coordinates in the limiting hierarchy of separated correlations. The comparison below shows that they account for the entire null space and allows differentiation to descend to local field classes.

At each required weight use the fixed smooth detectors constructed in Theorem 29.2. Their evaluation maps have a uniformly bounded left inverse on 𝒩_{D,N,R}^{⊥}, for every cutoff and period above independent finite-family thresholds. Passing to the chosen auxiliary projection limits gives a bounded left inverse on the physical quotient. The finite-cutoff estimate therefore does not require convergence of a determinant before it can be used. Inclusions and derivatives by matching.

Every fixed distributional derivative of a separated S kernel is a finite combination of separated kernels. It is therefore locally bounded, with the polynomial separation estimates of §23.2. On each separated compact set, sufficiently many such bounded derivatives give a smooth representative by local Sobolev embedding. Applying the estimates on a ball of radius proportional to sep(x) gives the stated inverse-separation bound for each jet. Smooth tests with disjoint supports can then approximate strictly separated positive-half-space point tests in the reflection positivity inequality. Free limits of the inclusion and derivative matrices.

All weights, descendants, derivatives, detectors, product probes, tests, and tolerances used here belong to the finite demand fixed before the weak bases. The physical schedule may admit a countable increasing exhaustion of such systems, including choices of υ, D_{t}, ϵ and the arity and degree bounds, with their calibrations in the same ordered extraction. This proves the theorem for each admitted finite system. □

### 31. The conserved stress tensor

[November, p. 331](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=331)

Caracciolo, Curci, Menotti and Pelissetto used translation Ward identities to normalize the energy–momentum tensor in lattice gauge theory [32]. At weight four we look for a nonconstant symmetric tensor with the required signed-coordinate symmetry whose divergence vanishes. The differential system reduces this question to the kernel of a finite matrix and gives a unique line modulo the scalar tensor. We choose a representative and compare its weak coordinates with the Maxwell stress. The flux argument will fix its physical normalization.

Corollary 31.1 (The conserved stress line). Modulo δ_{μν}𝟏, the space of conserved symmetric real rank-two tensor families in W_{≤4} that are equivariant under ℌ is one-dimensional, with conservation D^{μ}T_{μν} = 0. Choose a fixed nonzero member T and subtract its scalar expectation. Along any sufficient weak scheme for this comparison, there are ξ_{k} > 0 and a subsequence such that the weak coordinates of ξ_{k}^{−1}r_{k}^{4}T converge to T^{0} or −T^{0}, where

```text
(31.1)                       T_{μν}^{0} =:(F_{μi}^{0}, F_{νi}^{0}): −1/4 δ_{μν} ∑_{a,b} :(F_{ab}^{0}, F_{ab}^{0}): .
```

Apply (30.2) at weights four and five to these finite ℌ-types modulo the scalar tensor. The weak maps preserve the unit and the dimensions, and the rescaled physical divergence matrix converges to the displayed rank-two matrix. It is therefore surjective at sufficiently deep k. The exact physical divergence has the same rank, since rescaling by the nonzero r_{k} preserves rank. Its kernel modulo scalars consequently has dimension one.

### 32. Local stress fluxes

[November, p. 332](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=332)

Conservation allows us to move a shell between a central insertion and the exterior fields without changing its annular stress integral. To identify that integral with a local field at the center, we must evaluate products at the actual quadrature nodes, each with its own blocking offset. We use the offset decomposition there and match a single product cylinder whose literal copies enter the replicated estimates.

Theorem 32.1 (Local translation and centered angular fluxes). In S, choose the conserved tensor T of Corollary 31.1, represented by a fixed real weight-four reference label, with its overall normalization still free. Let B ∈ 𝒲_{≤d} and let X be a product of exterior fields at distinct nonzero points. Choose a smooth χ supported in the unit ball and equal to one near zero, and put χ_{e}(y) = χ(y/e) with e > 0 small enough that X is outside the ball of radius e. Then local field maps satisfy

```text
− ∫ (∂_{λ}χ_{e})(y)S(T_{λν}(y)B(0)X) d^{4}y = S((P_{ν}B)(0)X),   P_{ν}B ∈ 𝒲_{≤d+1},
(32.1)  − ∫ (∂_{λ}χ_{e})(y)(ωy)^{ν}S(T_{λν}(y)B(0)X) d^{4}y = S((J_{ω}B)(0)X),   J_{ω}B ∈ 𝒲_{≤d},  ω ∈ 𝔰𝔬(4).
```

Repeated indices are summed, with ν free in the first identity. The maps are linear, compatible with inclusions, real, and ℌ-equivariant with the usual transformed arguments and indices; J_{ω} is linear in ω. They kill the unit. At a translated center the same identities hold with y measured from that center in the angular factor. They hold for smooth tested shells and enclosing surfaces on the smooth separated kernels, as in the target formulation.

The local flux maps are now available for the reconstruction below, where total-charge normalization, continuous rotations, and vacuum selection are established. The local flux and rank arguments concern separated kernels; they do not establish contact identities or agreement with a Hamiltonian regularization.

### 33. Bounded approximation on a fixed grid

[November, p. 336](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=336)

To use positivity of ordinary functions in the Wilson integral, we need bounded real cutoff representatives of the fields. The approximation must control products in two translated clusters even as the distance between them grows. We obtain this control from the Wilson blocking and source estimates. Positivity of these bounded variables will later imply reflection invariance of the ground algebra.

Lemma 33.1 (Grid approximation). Fix a finite family of reference fields real under ordinary conjugation. Let h = a_{m_{0}} be any sufficiently fine allowed grid spacing, with m_{0} beyond their reference levels and the finite schedule conditions used below. For k > m_{0} tending to infinity, let 𝒯_{k} denote the admitted pairs (N, R) with N ≥ k on the sufficiently fine mesh and sufficiently large period tails where those conditions hold. There are real bounded gauge-invariant Wilson cutoff cylinders

```text
ℬ_{k,N,R}(O; x),     x ∈ hℤ^{4},  (N, R) ∈ 𝒯_{k}.
```

They are translates on this grid, their supports lie within distance o_{k→∞}(1) of x, uniformly in N, and

```text
sup_{(N,R)∈𝒯_{k}} ‖ℬ_{k,N,R}(O; x)‖_{∞} ≤ C_{O,k} < ∞
```

at each fixed k.

Proof.

Theorem 22.4 therefore applies to the original arrays from N to k.

The original selection determines its merged family because coverage makes every nonzero complement meet an existing component. Conversely, expanding each merged component recovers both the original selection and its complement factors. If two expanded families had been incompatible, their retained supports would have overlapped. This bijection therefore preserves the full component sum with its hard exclusions and coverage conditions. Every attached component contains an original K component.

Choose b_{F} so that, whenever the periodic center separation exceeds b_{F}, every pair of monomials from the two translated clusters occupies distinct centered h-cells. Replace the factors one at a time. For each term, (23.10) gives one vanishing difference factor and fixed bounds for all other factors. The finite telescoping sum proves (33.1). □

### 34. Holomorphic dependence on the coarse coupling

[November, p. 340](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=340)

To vary the coarse inverse coupling, first fix the blocking prescription from the hatted sequence with initial value β̄. This fixes the block lengths, masks, profile shapes, thresholds, tag rules, stationary path coefficients, and rules for combining coefficients. Use the same field reference coordinates, reference levels, and literal placement conventions throughout. As the target b = β_{0} varies, the exact output couplings and interactions vary with it. Each normalized block penalty uses its actual current coupling. We use the support, path, and common-label conventions of Theorem 19.1, allowing additional finite stage delays and a larger initial target.

Proposition 34.1 (Holomorphic dependence on the coarse coupling). At each fixed admitted period and cutoff there is only one successful real trial for each b near β̄ (success requires every step coupling inside the stipulated bands, with the given recursion and startup). It depends analytically on b in a common disk |b − β̄| < r_{b} independent of cutoff and period. At each fixed R and fixed level, the normalized interactions and the effective inverse coupling β converge along the full sequence of ultraviolet cutoffs. The limits are analytic in b, with uniform convergence on compact subsets of the disk together with all derivatives. As in Theorem 19.1, the field-independent scalar is excluded. The fixed-period full-sequence physical limits on any finite list of fields on a fixed compact set of mutually separated positions or integrated against any smooth separated tests also have the same analytic assertion, on some such disk which may now depend on the period, geometry and fields, but not the mesh. In the integrated assertion we use Riemann sampling with the physical mesh normalization and literal translated field labels, and allow the full separated compact including projection ties. Holomorphic dependence including at finite cutoff means continuation of the real normalized correlation with this parameter. We make no corresponding statement at infinite period, or for correlations through coincidence.

Cauchy argument proves norm holomorphy. For applications with normalized physical measures keep the scalar separately as in that theorem or work with the unnormalized coefficient ratio and real-coupling denominators. It suffices here to work first with the scalar factored out.

Theorem 17.4). Bounded holomorphy gives also convergence in the complex parameter at each fixed level. Here and below, for bounded holomorphic functions into a Banach space on a fixed disk, pointwise convergence in norm on its real interval suffices for uniform convergence in norm on strict interiors: take weakly pairing scalar tests on differences of two late elements, choosing the norm-one test anew at a point of alleged failure. Scalar normal families on the differences with these varying tests have only zero compact sublimits by the real interval convergence; this excludes failure at any compact subset. Then Cauchy gives convergence with derivatives there.

The complex disk for normalized correlations may depend on the period. No uniform infinite-volume analytic assertion follows from this argument.

## III. Relativistic reconstruction

### 35. Overview of Part III

[November, p. 347](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=347)

Part II constructed local fields through their Euclidean correlations. We now seek a Hilbert space on which these fields transform covariantly under translations and Lorentz transformations, commute at spacelike separation, and evolve unitarily with nonnegative energy. Selecting a vacuum must preserve every nonzero local field in the Euclidean construction.

Osterwalder and Schrader used reflection positivity to construct a Hilbert space with a nonnegative generator of Euclidean time translations [2, 3]. Two properties needed to continue to real time still require proof. The lattice has only discrete rotation symmetry, and the bounds must remain useful as the imaginary time gaps close. The conserved stress tensor gives the missing rotation identities in Theorem 36.1. Estimates on products of reflected insertions control the limit at real time. A commutative algebra of vacuum observables describes the possible phases. Each of its characters gives a relativistic theory with a unique vacuum and the same local field classes.

Constructing the Hilbert space. Let F and G be finite linear combinations of products of fields in the positive Euclidean time half-space. Reflecting time, transforming the tensor indices, and conjugating the coefficients defines an operation Θ. Reflection positivity says that

```text
(35.1)                        (F, G)_{E} = S((ΘF)G),     (F, F)_{E} ≥ 0.
```

We quotient by the vectors of zero norm and complete the resulting inner-product space. The empty product defines the vacuum vector.

Reflection positivity holds along each of the four lattice axes. We can therefore treat any one of them as Euclidean time. The proof of rotation symmetry exploits the fact that the same stress correlation admits spectral estimates with respect to different choices of time.

The argument starts with the insertions on a coordinate line. All of them then lie in one time slice for each transverse choice of time axis. Reflection positivity gives spectral estimates for the same stress correlation in these different directions. Tensor parity relates the estimates, and conservation strengthens the bound on the diagonal stress component. Together they make the outer angular flux vanish. Sections 37–39 give the details.

The fluxes through the small shells act on finite-dimensional spaces of local fields. Their short-distance limits can be tested against free Maxwell correlations. The free tests distinguish the possible linear maps, identifying the translation flux with differentiation and the angular flux with the tensor rotation action. This also fixes the overall normalization of the stress tensor.

Vacuum uniqueness follows from a separate argument. Long Euclidean time evolution first identifies the vacuum as the only zero-energy state for almost every character. Locality and the forward spectrum then bound the spectral weight at small positive energies, uniformly in the character.

The growth estimates allow all imaginary time gaps to tend to zero together. The limits are tempered distributions on joint Schwartz tests. Their positivity gives a real-time Hilbert space, with smeared fields and their finite products acting on the common dense invariant domain generated from the vacuum.

### 36. Local stress identities and the rotation theorem

[November, p. 349](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=349)

The Wilson hierarchy has signed coordinate permutations and reflection positivity in the coordinate hyperplanes. We seek a local criterion under which these discrete symmetries extend to continuous rotations. The extra information comes from the fluxes of a conserved stress tensor and a finite collection of short-distance comparisons with free Maxwell fields.

Throughout the rotation argument let W = ⋃_{d}W_{≤d} and S be the filtered real field system and hierarchy of Hypothesis 5.1, with the stated complexifications. Its separated correlations determine labels uniquely. The stress has an arbitrary fixed filtration degree d_{T}; in the Wilson application it has degree at most four. The local maps P_{a} and J_{ω} represent the annular fluxes, and the comparison maps 𝒰_{k,d} apply to each prescribed finite collection of labels and tests. The argument below derives the total Ward identities and continuous rotations from these local data.

Theorem 36.1 (Euclidean rotation theorem). Under Hypothesis 5.1, there is a nonzero real constant c such that P_{a} = cD_{a} throughout the hierarchy. The maps c^{−1}J_{ω} form a representation of 𝔰𝔬(4) that integrates to SO(4) and extends to an O(4) action on the fields with the prescribed ℌ action. With this label action, the entire hierarchy is Euclidean covariant. Averaging T/c with the compensating tensor action gives a tensorial stress whose translation and centered angular fluxes are respectively D_{a} and the resulting rotation Lie algebra action.

Choose one coordinate for Eu- clidean time. Reflection positivity represents displacements in that direction by a heat semigroup. Its spectral measure will bound stress correlations as functions of the time separation and the three transverse coordinates.

We need a Fourier test that extracts a positive spectral measure from a two-cluster correlation. Its value must be independent of how the correlation was extended across collisions, and its spectral kernel must suppress high energies. A single subtraction does both. We subtract a correction at higher frequencies whose first 2m moments match those of the original test. The resulting position-space time test vanishes to order 2m at zero. The ordering of the frequencies also makes every factor in the spectral kernel nonnegative.

### 37. Comparison between coordinate axes

[November, p. 354](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=354)

The Fourier distribution is the same whichever axis we call time. When the cluster lies in one time slice for two such axes and its reflection characters have opposite signs, testing the distribution in both directions gives an inequality between positive responses. Successive uses of this inequality replace low-frequency tests by high-frequency profiles, where we can use the spectral moment bounds.

Lemma 37.2 (Odd subtracted response). Let two clusters lie in one time slice for axis j and have opposite reflection characters there. Let f be an odd smooth profile supported on |p| ≍ w, with 0 < w ≤ C, from a fixed normalized family. Choose m fixed positive node bands, separated from one another and lying above the support of f, and define the odd correction b by

```text
∫ b(q)P(q) dq = 𝔼_{V} ∑_{n=1}^{m} ∫ f(p)pL_{n}(p^{2}; V^{2})(P(V_{n}) − P(−V_{n}))/(2V_{n}) dp.
```

Then f − b has vanishing moments through degree 2m − 1, and b is a sum of fixed-scale odd profiles with smooth seminorms O_{m}(w). For sufficiently large m, define the normalized residual kernel by

```text
K_{odd}(E) = 𝔼_{V} ∫ f(p)p/(E^{2} + p^{2}) ∏_{n=1}^{m} (V_{n}^{2} − p^{2})/(V_{n}^{2} + E^{2}) dp,
```

with the same formula on the support of f at E = 0. For the temporal factor sgn(t)e^{−E|t|}, the Fourier transform contributes −2iK_{odd}(E); the reflection character in (36.1) is a separate sign. In particular,

```text
(37.2)                   |K_{odd}(E)| ≤ C_{m}w/(E^{2} + w^{2}) (1 + E)^{−2m},     E ≥ 0.
```

The subtracted response is independent of the collision-supported extension.

Lemma 37.3 (Fixed-band estimates for stress pairs). Test a stress Fourier entry Ĉ_{T_{ab}T_{cd}} on a product of four smooth normalized profiles from the fixed families above. On one axis use a fixed compact band disjoint from zero; on the other three use compact absolute-frequency annuli of scales w_{j} ∈ [u, C], allowing fixed bands as well. The profiles may be signed and may select frequency branches. For every ε > 0, the absolute value of this distribution pairing is at most

```text
(37.3)                                        C_{ε}u^{−ε}.
```

The weighted bound for M̃_{ℓ} makes the first term at most C_{K}e^{−1}u^{−2}𝔮_{b}^{−K} for arbitrary fixed K.

### 38. The gain from stress conservation

[November, p. 359](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=359)

Comparing different time axes bounds the shear components of the stress. For the diagonal time component we need a stronger estimate. Conservation holds away from a collision, so in momentum space it leaves a polynomial ambiguity. Once we subtract its linear contact term, every remaining term has degree at least three. Those powers of momentum, together with positivity of a differentiated spectral response, give the stronger bound.

We first remove the linear contact contribution. This leaves a conservation remainder with precisely the momentum powers needed below. Write Ĉ_{ab,cd} = Ĉ_{T_{ab}T_{cd}}. With the extension chosen in §36.2, it is a ℌ-covariant real matrix distribution on real momentum, symmetric within each pair and under exchange of the pairs. For the last symmetry, a stress pair is even under full inversion, so pair exchange and the Fourier convention introduce no conjugation.

This identification is distributional. On any fixed box, both K_{i} and its x_{i} derivative are bounded for 0 < E < 1 and are at most C_{m,e}E^{−2m−1} for E ≥ 1. With m large enough, (36.3) permits differentiation under the spectral integral; equivalently, one may differentiate the distribution first. Matrix Cauchy–Schwarz gives the same justification for mixed entries. The transpose from the upper-cluster convention preserves positivity on real coefficients and agrees with the real symmetric stress matrix. Verify the identity first on product tests. The spectral integral is a locally finite matrix measure on the box, so density of finite sums of product tests extends it to all compact smooth tests. This proves positivity and the lower bound c/w_{i} times the spectral matrix on the energy interval [w_{i}/2, w_{i}]. No uniformity as e ↓ 0 is required for this identification on each fixed box.

### 39. Ward identities on a coordinate line

[November, p. 362](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=362)

It remains to show that a large shell carries no angular flux when the insertions lie on a coordinate line. In momentum space we send the two frequencies in the rotation plane to zero at the same rate, with the other frequencies tending to zero faster. The stress estimates bound all but one mixed shear term. That term cancels exactly.

Let B be a finite real product, or a finite real linear combination of products, at distinct offsets on the coordinate line of index ℓ through zero. Reflections act on the offsets as well as the labels, so transformed words remain on that line. Choose a common extension for all stress components and set

```text
J_{ν}(y) = ∑_{d} ∂_{y_{d}}C_{T_{dν},B}(y),     Ĉ_{dν,B} = Ĉ_{T_{dν},B}.
```

Conservation supports J_{ν} on the finite collision set. Its Fourier transform is therefore analytic at finite momentum. With our forward convention,

```text
Ĵ_{ν}(0) = ⟨J_{ν}, 1⟩,     ∂_{p_{a}}Ĵ_{b}(0) − ∂_{p_{b}}Ĵ_{a}(0) = −i(⟨J_{b}, y_{a}⟩ − ⟨J_{a}, y_{b}⟩).
```

These are the zeroth and antisymmetric first divergence moments.

The moments are independent of the extension. A change of extension is supported at collisions; its divergence has zero zeroth moment, and its antisymmetric first moment vanishes by symmetry of the stress indices. We may therefore impose the needed reflection and ℌ symmetries first. For their flux interpretation, test J against a translation or rotation vector field times a compact cutoff equal to one around all collisions. Integration by parts leaves no derivative of the vector field: it is zero for a translation and antisymmetric against the symmetric stress for a rotation. The remaining term is the outer shell integral. Replacing the cutoff near the collisions by disjoint small cutoffs writes it as the sum of local fluxes with the corresponding affine vector field at each insertion.

Theorem 39.1 (Vanishing outer moments for a collinear word). For every such B, all angular first moments vanish, while the zeroth moments proved here are those transverse to the line. Explicitly, for distinct axes a, b,

```text
(39.1)                               ∂_{p_{a}}Ĵ_{b}(0) − ∂_{p_{b}}Ĵ_{a}(0) = 0,
```

and Ĵ_{ν}(0) = 0 for every ν ≠ ℓ.

Choose an exterior time cutoff beyond a fixed gap larger than the placement exponents in (36.4). On exterior times, the remainder is the high-energy tail of the actual spectral law. The time-test estimate gives w_{d}^{2m+2}, and the remaining exponential is integrable against the weighted moments in (36.4). The product of the other three profile suprema, and also of the position L^{1} norms of their inverse transforms, is bounded by C𝔱^{−9}. Division by p_{a} contributes another 𝔱^{−1} with the same profile regularity. Thus the exterior error is at most Cw_{d}^{2m+2}𝔱^{−10} times a fixed finite weighted spectral integral, and tends to zero.

On bounded times, use the ordinary bounded correlation away from a compact spatial collision neighborhood and the finite-order extension bound inside it. The same time-test gain applies, and the preceding profile bound covers the required finite derivatives of the spatial inverse transforms. The subtracted low-energy cross measure has finite mass on bounded energy sets by matrix Cauchy– Schwarz, so its bounded-time contribution obeys the same estimate. This proves the remainder claim using exterior-time spectral decay and the stated spatial bounds.

### 40. Finite detection in the free Wick system

[November, p. 366](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=366)

To identify the interacting Ward maps we must know which maps the free Ward identities leave undetermined. A fixed finite family of invariant fields detects every free polynomial field. This reduces the kernel calculation at arbitrary weight to an explicit calculation at weights four and five. We work in the free spaces W_{≤d}^{0} of Hypothesis 5.1, using their real forms and complexifying when convenient. We may compute contractions with colored linear jets before restricting to color invariants.

The finite detection argument uses two facts about linear jets. Their reflected two-point form at separated points is positive definite, and contractions with a restricted family of partners span every jet space. Both facts can be read from the two transverse polarizations on the complex null cone.

Suppose a label escapes every proposed detector. Contractions with quadratic fields lower the highest jet order in that label. Once only finitely many jets remain, a finite set of invariant generators and the positive reflected Gram form detect it.

Lemma 40.1 (Fixed detecting fields). There is a fixed finite family of color-invariant free labels, with weight bound independent of d, that detects every nonzero label in the free Wick quotient. Detection means that some separated correlation is nonzero when all its other entries are chosen from this family; the empty exterior word is allowed.

The free flux calculation determines the common scalar used later to identify the interacting translation and rotation maps. Let T̃^{0} be the Maxwell stress before multiplication by σ_{T}. In addition to translation and rotation vector fields, use the centered dilation field v(y) = y; its current is conserved away from collisions because free stress is traceless. The three local flux maps for T̃^{0} are

```text
(40.5)                              −D_{b}^{0},     − wt,     −J_{ω}^{0},
```

where wt O = dO for a homogeneous label of engineering weight d, and J_{ω}^{0} acts on every tensor index. In particular,

```text
J_{ω}^{0}F_{αβ} = ω_{α}^{λ}F_{λβ} + ω_{β}^{λ}F_{αλ},     [J_{ω}^{0}, J_{ω′}^{0}] = J_{[ω,ω′]}^{0}.
```

We verify the signs and the action on every Wick label.

The candidate maps form finite-dimensional spaces, but a map belongs to the kernel only if its Ward sum vanishes against every separated free word. We first identify that kernel using all words. We can then select a finite family of correlations that determines the same kernel.

Lemma 40.2 (Free Ward-map kernels). Let d be at least four and at least the weights of all detecting fields in Lemma 40.1. On W_{≤d}^{0} consider real filtered maps killing the unit, of either type: (1) a polar-vector ℌ-equivariant family L_{ν} with filtration increase at most one and target W_{≤d+1}^{0};

### 41. From collinear identities to Euclidean covariance

[November, p. 372](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=372)

We return to the interacting hierarchy S of Hypothesis 5.1. The free tests first identify its translation flux. The collinear angular identities imply a spectral cone bound for vectors created by a single insertion. This bound gives the local analyticity needed to extend the identities away from the line. Only after that extension do we derive the Lie algebra relations and integrate the rotation action.

On a fixed finite weight range, choose enough separated correlations to determine every target label. Their free test matrix is invertible, and the matrix for S in the comparison coordinates 𝒰_{k,d} converges to it. Its inverse is therefore uniformly bounded for large k. Convergence of the tested insertions then gives convergence of the coefficient maps:

```text
𝒰_{k,d+1}^{−1}r_{k}D_{ν}𝒰_{k,d} ⟶ D_{ν}^{0},
𝒰_{k,d+1}^{−1}r_{k}/ξ_{k} P_{ν}𝒰_{k,d} ⟶ 𝔣D_{ν}^{0},
(41.1)                                 𝒰_{k,d}^{−1}1/ξ_{k} J_{ω}𝒰_{k,d} ⟶ 𝔣J_{ω}^{0}.
```

For the square free test matrix at fixed rescaled positions, one may use the reflected point Gram, or Lemma 40.1 and finite-dimensionality. The finite comparison hypothesis gives convergence of its entries and hence the bounded inverse just described.

Lemma 41.1 (Cone from collinear jets). For any axis i and any fixed finite collection of labels in a finite weight bound, its single-insertion matrix spectra are supported in

```text
(41.4)                                     E ≥ η_{cone}|q|
```

for some η_{cone} > 0 depending on the collection.

We use the cone only for a single insertion that lies strictly first or last in one coordinate projection. All other insertions form an arbitrary fixed cluster. Suppose the chosen point is strictly first, and put a reflection plane in the gap. Throughout a small region of its positions, its reflected single-insertion vector retains a placement margin a > 0; the other cluster vector stays fixed.

The global Ward identities now force the angular maps to satisfy the rotation Lie algebra, after which they can be integrated. Let 𝒜_{L} sum label substitutions by L on a multilinear correlation, and let 𝒱_{ω} = ∑_{j}(ωx_{j})⋅∂_{x_{j}} act on its positions.

### 42. From reflection cells to bounded slab operators

[November, p. 376](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=376)

Repeated reflections bound a product of insertions by one-cell quantities, independently of how many cells carry reflected copies. We apply this chessboard inequality and the centered single-field bound of Hypothesis 5.4 to the Euclidean-covariant hierarchy S supplied by Theorem 36.1. For each fixed label family, including the transforms and derivatives required below, these bounds may hold only eventually in the ordered mesh and period limits at every sufficiently fine allowed fixed cell side. Their constants may depend on the family, but the normalized one-cell bound is independent of the number of reflected cells. The grid and corrected-detector hypotheses will enter the reflection and phase arguments. Write T for the normalized tensorial stress and ρ for the orthogonal O(4) label action.

To identify the algebra of vacuum observables, we first determine how spatial translations act at zero energy. We show that every vector in the zero-energy subspace is invariant under translations transverse to the chosen time axis.

Orient it so that the second cluster is later. The reflection-positive representation of S(Aτ_{b}B) has fixed cluster vectors, a transverse unitary, and a forward semigroup time at least c|b|−O_{A,B}(1) after allowing for their offsets. Spectral calculus gives ‖H_{n}e^{−sH_{n}}‖ ≤ 1/(es), and therefore

```text
|∂_{n,b}S(Aτ_{b}B)| ≤ C_{A,B,c}|b|^{−1}
```

for large |b|, where ∂_{n,b} = n ⋅ ∇_{b}. To control all four displacement derivatives, choose for each direction of b a well-conditioned basis of normals all having a fixed positive projection on that direction; a small neighborhood retains this property. Compactness of the sphere gives a finite collection of such bases, with a uniform inverse-basis bound.

At a long Euclidean time separation, the heat semigroup converges to the projection onto zero energy. Compressing the cluster operators to that space therefore retains just the correlations that will be evaluated in a vacuum phase.

### 43. Reflection invariance of the ground algebra

[November, p. 380](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=380)

Lemma 33.1 lets us test the ground algebra using positivity of the original Wilson measure. For a real grid cluster, positivity gives an inequality for the square of the difference between its ground operator and the ground operator of its reflection. This difference is anti-self-adjoint, so the inequality forces it to vanish.

Corollary 43.1 (Reflection invariance of the ground algebra). For every cluster polynomial A,

```text
M_{θA} = M_{A},     M_{gA} = M_{A}  (g ∈ O(4)),     MA̅ = M_{A}^{∗}.
```

For A real under ordinary conjugation in this grid class, take F = A−θA. Each monomial remains generic; no genericity condition is imposed between different monomials of F. Since M_{A}^{∗} = M_{θA} for such A, the operator M_{F} is anti-self-adjoint, and

```text
(Ω, M_{F}^{2}Ω) = −‖M_{F}Ω‖^{2}.
```

Hence M_{F}Ω = 0, and the separating property of Ω gives M_{F} = 0. Arbitrarily fine allowed grids with generic points approximate every finite separated configuration. Operator-norm continuity and complex linearity extend the result to all cluster polynomials. Combine it with (42.9) to obtain O(4) invariance and the stated conjugation rule. □

### 44. Selection of a vacuum phase

[November, p. 381](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=381)

Euclidean invariant measure on tempered distributions. Ergodic decomposition of that measure gives components with the cluster property [33]. Here each character of the commutative ground algebra assigns a value to every cluster and hence gives all the correlations of one phase. The uniform detector estimate (44.2) preserves the full quotient of local fields in every character phase. Once the real-time fields have been constructed, Theorem 46.1 will show that each such phase has a one-dimensional zero-energy space.

The ground algebra 𝔄_{0} is separable. Indeed, a countable exhaustion of the finite label families, rational label coefficients, and countable dense separated positions generate it in norm by the operator-norm smoothness of the slab operators. Its Gelfand spectrum 𝔛, the space of characters of this commutative algebra, is therefore compact and metrizable. Let μ be the probability measure representing the vector state of Ω. Since Ω is separating, this state is faithful, so every nonempty open subset of 𝔛 has positive measure.

It suffices to prevent the detector matrix in any phase from losing rank. Its free limit has a nonzero minor. For the corrected product cylinders, the error in the phase moments is bounded by a ground-operator norm, so a single estimate controls this minor for every character.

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

Euclidean configurations with the pair ordered in either direction. Permutation symmetry and smoothness of 𝒮 give the same limiting value and every Euclidean derivative, including those normal to the equal-time slice. The two holomorphic Taylor series therefore agree at this configuration.

For reference labels, J_{E} is reflection in coordinate four with its signed curvature-slot action and complex conjugation. In the real curvature-slot basis, engineering-weight scaling commutes with this reflection; in another basis, use the conjugated action on weighted coordinates. The quotient action therefore gives exactly the star above on the realized field classes.

In the reflection Hilbert space, long Euclidean time first identifies a unique ground direction for almost every character. To extend this conclusion to every character, we bound the spectral weight at small strictly positive energies uniformly over the character space. Positive energies may still accumulate at zero, and different characters may give different phases.

Theorem 46.1 (No exceptional characters). For every α ∈ 𝔛, the reflection and boundary Hilbert spaces have a one-dimensional ground space. In particular,

```text
(46.2)                              ker H_{α} = ℂΩ_{α}     (α ∈ 𝔛).
```

The isometry J_{α} is onto. The translation-invariant subspace of ℋ_{α}^{M} is ℂΩ_{α}^{M}.

The estimate subtracts the full zero-energy projection and allows positive energies arbitrarily close to zero. The unselected hierarchy may still have several ground directions and distinct character phases. In each character phase, rank-one heat convergence gives clustering of two compact separated cluster tests along every Euclidean ray; the extension to the full Osterwalder–Schrader test domains is proved below.

Corollary 46.2 (Weak irreducibility). In every character phase, the bounded weak commutant of the fields on the common word domain consists of scalar operators.

The single-insertion case of Lemma 42.1 supplies (44.3) in the reflection-positive space of the hierarchy S before phase selection. Since S has the covariance used in §45 and the locality proof, the same continuation and word-space construction give its ordered-time continuation, joint tempered boundary, covariance, spectrum, positivity, locality, and word fields. The one-dimensional vacuum assertion holds in every character phase by Theorem 46.1; it is not asserted for S.

So far we have proved clustering for compact tests supported away from collisions. The Osterwalder–Schrader test space also contains Schwartz functions whose support meets a collision set but whose derivatives of every order vanish there. To reach those tests we complete the corresponding vectors in the phase Hilbert space. The contraction bound controls the approximation uniformly in the distance between the clusters.

Theorem 46.1, and a fixed finite label family together with its representation partners and reflections. Use coordinate four as time, let e_{4} be its unit vector, and let Θ reflect a smeared word across e_{4}^{⊥}, acting on its labels and taking one ordinary complex conjugation. For finite sequences F = (f_{m}) and G = (g_{n}) of joint Schwartz tests flat outside their strictly ordered regions of positive time, including scalar components of degree zero, one has

```text
lim_{|a|→∞a∈e_{4}^{⊥}} ∑_{m,n} S_{m+n}^{α}((Θf_{m}) ⊗ τ_{a}g_{n})
```

(46.7)

```text
= (∑_{m} S_{m}^{α}(Θf_{m})) (∑_{n} S_{n}^{α}(g_{n}))
```

The Euclidean flux identities specify how the stress tensor acts on a real-time field. The precise conclusion is a local commutator on the common field domain for a charge smeared in space and time as in the prescription of Kastler, Robinson and Swieca [35]. The argument also applies before selection of a phase and is independent of the dimension of the ground space.

All of these assertions hold with arbitrary strict Euclidean placements of the prefix and suffix and then with their real times added: both jump and RHS are analytic in the strict external time arguments, so continue the identity from the open imaginary-time slice. In particular they hold as distributions also after testing in those additional variables.

### 47. Proof of the reconstruction criterion

[November, p. 399](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=399)

The rotation and flux identities follow from the hypotheses on the local hierarchy. The cutoff and cell estimates bound insertions between time slices. Grid approximation then gives reflection invariance of the ground algebra, and the detector bounds preserve the local field classes under evaluation at any character. Each selected hierarchy now has the properties used above to construct its relativistic boundary. Proof of Theorem 5.7. Hypothesis 5.3 supplies the abstract data of Hypothesis 5.1. Theorem 36.1 therefore gives the continuous orthogonal action and the normalized local translation and rotation fluxes of the weight-four tensor.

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

We now have one schedule for the entire exhaustion. At each cutoff the tuning procedure selects the Wilson measure, and the fixed block kernels give its exact coarse marginals. The anchors, bases, and channel rules used to evaluate labels, offsets, and reflected arrays are fixed on this sequence. A finite family determines only the bounds it requires and the level at which those bounds first apply.

The exact density and field estimates on this schedule. At each admitted N, R, Lemma 16.1 initializes the density. Theorem 7.1 follows from §§10–15.2, with its vacuum-step inputs supplied by §§8–9.6 on the choices above. Equation (9.4) propagates under the loop thresholds of §16.1. The following identities ensure that these estimates describe the represented Wilson density. Operation and Exact data retained source Changes of base, (15.6)– The clipped quadratic term, channel rows, and kinetic normalization. (15.10) Coefficient integration, The real periodic mesh after integration of the complete cut low coefficient

```text
(14.5)                 entries, including tree and frame-tag terms and the one-tag variance com-
parison.
```

Component reconstruc- Complete supports and mergers, hard defect coverage, derivatives with tion, Lemma 11.1 and held data, and good-set indicators. the construction after (12.14) Sources and threshold The marked exclusions of the complete density, marker restrictions, comchanges, Theorem 22.4 patible translations and reflections on every branch, and the same density and §25.5 identity at the re-expressed thresholds.

Lemma 16.2, including fixed-depth continuity through the preceding steps, produces the cutoff measures and the stated running inverse coupling. Lemma 22.2 gives the normalized primary insertions at every included weight, with their exact unit coordinate and placed reference readout. The reflection bounds of §23.2 give (23.10)–(23.12).

The reconstruction hypotheses. Sections 23.2–23.3 give compactness on separated tests and the passage to generic point values. Theorem 19.1 and Proposition 34.1 strengthen the fixed-period ultraviolet limit: the normalized vacuum data and correlation functions covered by those results converge along the full mesh sequence. Remaining auxiliary data, including the countably tested finite label matrices, may still be fixed along a mesh subsequence common to the admitted periods.

## IV. The operator product expansion

### 49. Overview of Part IV

[November, p. 405](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=405)

Consider several local fields placed close together, and measure their product using other fields farther away. At the larger distance, the cluster should look like a single local insertion, with successively finer corrections describing its internal structure. Wilson proposed describing this limit by an operator product expansion [16]. It replaces the product by a sum of local fields at one point, with coefficients depending on the positions inside the cluster. Zimmermann established the expansion in perturbation theory for a product of two fields [17]. Retaining fields of larger engineering weight gives a more accurate description.

Fröb and Holland proved the existence of the OPE in Euclidean Yang–Mills theory to all orders in perturbation theory [36, 37]. We construct the coefficients for the continuum fields obtained from the Wilson lattice and bound the error in the replacement. The same coefficients work in the unselected hierarchy and in every character phase. We also treat clusters within clusters and define Euclidean distributions through collisions of insertion points. To calculate the short-distance coefficients, we develop a perturbative prescription with normalization conditions in position space and compare it with the exact construction to every fixed order. This supplies the starting point for the conventional-scheme comparisons in Part V.

Here X denotes the fixed exterior test. The constants depend on the fields, the horizon, the test norms, and the geometric separation conditions. The powers of r are those predicted by engineering dimensions. The logarithms allow for the running coupling and field normalization. Increasing h improves the power of the remainder, at the cost of controlling a larger finite set of fields.

The local sum reproduces the retained detector coordinates: applying the same projection to the sum returns precisely those coefficients. The OPE theorem extends the approximation to every allowed exterior test. To prove this, we follow the cluster through the exact RG until its insertions can be grouped into one local observable. We compare that observable with the local sum having the same retained coordinates. The signed source estimates control their difference, including the remainder terms and large fluctuations, against arbitrary exterior insertions.

The diagrams still require normalization conditions for the coupling and the fields. We impose these by prescribing a finite collection of correlations at separated positions at a reference scale. An interaction test fixes the coupling, while the remaining tests fix the normalization and mixing of the fields. Their linearizations in the free theory are nondegenerate, so the conditions can be solved near weak coupling.

Comparing the exact and perturbative calculations. The perturbative calculation approximates each integration by finitely many terms. The exact source calculation also contains the discarded higher-order terms, inherited remainders, and large-fluctuation contributions. We must control all of these through repeated blocking, including the steps at which insertion neighborhoods meet.

For several collisions, apply this construction recursively to the clusters. The nested and offset estimates control the subtractions when clusters meet and ensure that they use the same local field representatives. Sections 74 and 76 construct these two-field and multiple-collision extensions. The operator product expansion One coefficient prescription describes separated and nested products in the unselected hierarchy and every character phase. At each finite horizon, its remainder satisfies the power-logarithmic bounds above. The same coefficients define the prescribed Euclidean contact extensions, and their separated short-distance behavior agrees to every fixed order with the independently normalized position-space perturbative calculation.

### 50. Common OPE coefficients across character phases

[November, p. 408](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=408)

Bostelmann derived a spacelike OPE under a microscopic phase-space condition by projecting field products onto finite-dimensional spaces of local fields [38]. Here separated correlations in the unselected hierarchy determine the projection. To use it in every character phase we need a norm bound on the discrepancy between the product and its local approximation, including the exterior insertions. The proposition uses this bound as a hypothesis. Theorem 68.1 establishes it for the Wilson hierarchy. The detector construction gives a single germ for all phases on the common admitted schedule.

Theorem 30.1.

Proposition 50.1 (Common coefficients from replicated errors). These inputs permit the same asymptotic separated OPE in all character phases including the unselected mixture, with truncation errors uniform in χ (and in its probability mixtures). More explicitly there are common translation-covariant coefficient representatives C^{a}[r](z) on a sufficiently small r-domain for each fixed compact geometry, symmetric under permutation of inputs and with the real O(4) covariances if the hierarchy hypotheses have them, such that for every horizon D

```text
(50.3)                                             |C^{a}[r](z)| ≤ C_{a,δ}r^{d_{a}−σ−δ},
(50.4)            sup_{χ} |S_{χ}([P_{r}(z) − ∑_{d_{a}≤D} C^{a}[r](z)O_{a}] E)| ≤ C_{D,δ,E}r^{D+1−σ−δ},
```

using a fixed homogeneous-complement basis O_{a} for the true filtered space (d_{a} the filtration weight in this basis), with the basis operators inserted at the product center. The same bounds work for normalized finite measures on the indicated compacts. One can choose the basis and the detectors so that each coefficient is a function of the input positions and the center alone. In this choice C^{a}[r](z) is the value of that function at (rz_{1}, . . . , rz_{n}; 0).

### 51. Gaussian covariance estimates for the OPE comparison

[November, p. 411](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=411)

The comparison with perturbation theory requires lattice-to-continuum errors smaller than every fixed power of the running coupling. At the intermediate observation mesh, inverse-distance estimates alone need not provide that accuracy. We obtain it by collapsing complete Gaussian diagrams to the bare Wilson lattice and estimating the resulting Fourier kernels. Both the Gaussian comparison and the first-order normalization of the physical coupling use these kernel bounds.

Lemma 51.1 (Clover covariance at fixed physical period). For x, y at lattice sites in physical coordinates, a^{−4}𝒯_{n}((x − y)/a) converges to the zero-mode-deleted Maxwell curvature covariance on the physical torus, uniformly on compact sets away from the periodized diagonal, with all fixed endpoint differences divided by the corresponding powers of a (the limits of these are the corresponding endpoint derivatives). In turn, as R → ∞ the continuum torus kernel converges locally smoothly away from the diagonal to

```text
(51.2)                                C(z) = (⋀^{2}(I − 2ẑẑ^{t}))/(π^{2}|z|^{4})
```

with colors suppressed.

The infinite-volume limit. Scaling gives G_{R}(z) = R^{−2}G_{1}(z/R) in distribution and hence smoothly off the indicated diagonals. After the two curls, the smooth correction to the fundamental solution is therefore O(R^{−4}) on a fixed compact, with the corresponding derivative estimates. Differentiating the fundamental solution twice and antisymmetrizing gives (51.2), as also calculated in Section 24. □

Lemma 51.2. At fixed j, uniformly in N > j and period,

```text
sup_{x,y} ‖P_{N,j}^{soft}(x, y)‖ ≤ C_{J_{j}}M^{−4}
```

with constant depending on J_{j}, J_{j+1} but independent of the finer smoothing indices and block ratios. The same bound holds after clover placement at either or both ends.

Lemma 51.2. For example a bound replacing M^{−4} there by only M^{−4+δ} with fixed δ > 0 would leave an uncontrolled factor a_{N}^{−δ} when undoing the top scaling before N tends to infinity.

The Gaussian propositions determine the covariance contribution to this channel. Completeproduct reports also require the transport and normalization hypotheses just stated. Conversion at positive powers of g_{m}, the running physical frames in the fixed infrared normalization, and the remaining tree-order channels require further arguments. In particular, retaining the actual filter kernels does not by itself identify the result with another named scheme. An all-order formalto-exact estimate with coefficients depending on m, even accompanied by free convergence with inverse-ρ_{m} errors in those coefficients, is not yet the conventional perturbative singularity claim. For a simple numerical illustration of the logical issue with that type of inference alone, even a purported leading coefficient c_{m}^{(0)} = c_{∗} + 1/Λ_{m} with no higher terms at all would allow an exact value equal to c_{m}^{(0)} with zero remainder in such an estimate, while approximation of that value by the scale-independent c_{∗} with O(g_{m}Λ_{m}^{q}) error would fail for every fixed q. This example explains why the scale-dependent diagrams require additional identities or estimates before they can be identified with a fixed perturbative prescription.

### 52. The Gaussian report at arbitrary fixed horizons

[November, p. 418](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=418)

We extend the Gaussian comparison to arbitrary fixed input and output horizons, including test-function derivatives, and control the residual down to the soft stop. Normal ordering and field mixing already matter at order zero. We therefore construct the change of coordinates to continuum Wick jets and identify the separated Gaussian OPE coefficients, with error smaller than every fixed power of the running coupling.

(4) The degree-zero physical readout uses R_{k,h,N}^{(0)}, constructed at degree zero from the same calculation with arbitrary addressed inputs, identity (horizon zero) output and fixed reflected profiles at diagnostic distance a_{k}Λ_{k}^{B}; explicitly, sum the matrices of such reports (forming G^{(0)}, with conjugation and label reflection) and take

```text
R^{(0)} = (J^{∗}G^{(0)}J)^{−1}J^{∗}G^{(0)},     J = J_{k,h}^{N}.
```

Choose smooth free detecting profiles. For this section we require as a finite matrix condition that their reflection Gram sums on the continuum homogeneous free on-shell basis at normalized positions give a positive definite form. Keep the profile convention Euclidean with four spacetime coordinates, as elsewhere in this calculation. Invert only in the fine reporting regime after N sufficiently large at fixed k, or after taking regulator limits.

Theorem 52.1 (Gaussian horizon conversion, cover calculation). With the schedule enlarged for the fixed data as above, the cover report has the following scheme identification on removal of the top. Use any subsequential finite matrix limits at each k; equivalently the formula with the finite-N matrices below has the stated error in N → ∞ limsup at each sufficiently fine k. The operator difference

```text
(52.4)        R_{k,h,N}^{(0)}M_{k,b,j,N}^{h}(Ψ)[J_{k,h_{1}}^{N}, . . . , J_{k,h_{p}}^{N}] − (Z_{k,h}^{N})^{−1}𝒞︁_{≤h}^{0}[ρ; Ψ][Z_{k,h_{1}}^{N}, . . . , Z_{k,h_{p}}^{N}]
```

is flat in the reporting coupling, in this limsup sense. The estimate is uniform on families supported on the fixed separated compact with a sufficiently high fixed C^{D} norm at most one. Thus comparison to continuum separated Wick/BPHZ or dimensional-subtraction tree order, using the corresponding massless zero-coupling normal-ordered local labels, is possible for this model of the Gaussian coefficient on arbitrary finite horizons. No analogue at positive order or statement about convergence of the series follows.

All proofs here require just horizontal potentials. A rooted kernel F_{o} with l potential slots will be specified by tensor coefficients for A(x_{a}), 1 ≤ a ≤ l (orient links positively), and possibly also by applying ∂^{ν}ϕ(w) to one auxiliary test function in root coordinates at an address w, |ν| ≤ D, summing edges and taking finite signed or complex measure integrals in those addresses. We may take symmetric multilinear tensors in the field slots to represent homogeneous polynomials. Costs of changing ordered-index conventions for the finitely many slots will go in constants. Use the norm (or cost of this presentation)

```text
(52.8)                         ∑_{{x_{a}},ν} ∫ |dF_{{x_{a}},ν}(w)|e^{σ(∑_{a} |x_{a}−o|_{1}+|w|_{1})},
```

with a fixed finite absolute tensor coefficient norm. When needed later, sum over the derivative variables in several tests in exactly the same way, using measures on their joint addresses. Equality of kernels means equality on fields and on smooth tests (including tests polynomially bounded with their required derivatives when absolute norms are finite), and one may use any explicit Taylormeasure presentations constructed in the proof. In particular we don’t infer continuity of moving point addresses in measure norm. Horizontal and symmetry identities can be imposed on the full tested sum, not termwise on a measure presentation. We prove estimates on such sums. Use D at least h + 1; in products make a common choice also admitting the input horizons and enlarge the final number of derivatives of the joint profile if needed. Norms below are uniform over allowed root offsets.

Lemma 52.3 (Slot-preserving map). At step i, take deterministic transfer on a rooted kernel: for each potential input use A_{0} on the coarse potential; test pullback is

```text
L_{i}^{−|ν|}(∂^{ν}ϕ)(δ + w/L_{i})
```

with δ = o/L_{i}− o′ the bounded root offset, o′ the ancestor of o. Multiply by L_{i}^{h} and for a uniformly rooted field take the average over the L_{i}^{4} preimages.

We next need bounds on the full captured numerator, not just one-field regressions. Here we don’t take a model norm limit over perturbative orders. In the Gaussian calculation the following direct bound suffices. Recall that every column uses independent test data before applying the joint profile and its own physical factors, with the center test left for capture. Norms in input vectors of a fixed dimension and fixed test seminorms will be understood; estimate at most unit inputs. Write y_{i} = 1 + log Λ_{i}.

The Gaussian calculation identifies the order-zero coefficient prescription. The interacting comparison also requires control of the error between the exact and formal calculations, developed in Sections 62–71. Under the hypothesis that the removed-regulator formal operation there at degree zero is given by the full unmasked conditional prescription of Section 52, with full Gaussian filters and addresses and the corresponding cover and soft-stop limits (or differences flat for the comparison here), Theorem 52.1 gives a tree-order conversion at the reporting scales for all finite horizons. The hypotheses for this implication include taking cover coefficient limits in the prescription, in particular any needed replacement of finite-period computations in the ordered extraction of the Wilson construction by such limits, including wrapping-jet conventions; use the removed-regulator free covariance G_{i}^{N} of Section 17 in this sense (at finite top its cover prescription, then increasing top). They also require identifying the formal degree-zero graph with the stated Gaussian operation, including any neglect of early histories, use of the intended soft return rather than a separately normalized conditioned reading, and the physical Gram readout defined in Section 52 after formal comparison.

For example, in the Wilson effective integral the kinetic prescription and conditional Gaussian on the cover arise inside a local comparison with clamped and forced partners. The present coefficient uses the free chain throughout. To identify it in the interacting comparison one must undo the clamping, wrapping and other comparison operations with sufficient accuracy. Higher orders require additional terms even for the transfer of the action and the letters.

The actual-to-formal comparison and the conversion to a physical perturbative scheme are separate arguments, assembled in Theorem 71.1. The result proved in this section supplies only the stated Gaussian comparison.

### 53. First-order continuum normalization

[November, p. 437](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=437)

We compare the first-order Wilson amplitudes with a continuum position-space subtraction prescription. This calculation fixes the leading normalization of the physical coupling in Section 60. The theorem states its hypotheses on the lattice data and on-shell locality. The coupling calculation in that section and Theorem 71.1 verify these hypotheses for the normalized diagram arrays. We allow arbitrary fixed finite lists of separated gauge-invariant fields, with optional joint smooth smearing. At this order, the comparison concerns vacuum correlations, or identity output.

Theorem 53.1 (Scheme-comparison criterion for identity readings at first order). Assume also the free detection property through horizon H as in Theorem 52.1, using whole two-mark test families in the stated domain. Suppose the above hypotheses hold, and that (53.4) along a subsequence tends as a distribution on the domain of minimum separation greater than four (or pointwise on all such configurations) to reported amplitudes 𝒴 for all finite arities in the fixed horizon family. Then there is a finite real matrix M on these labels preserving the weight filtration, such that for those tests

```text
𝒴︁ (𝐛) = 𝒴︁_{T}(𝐛) + ∑_{i} 𝒢︁^{0}(b_{1}, . . . , Mb_{i}, . . .),
```

where 𝒴_{T} denotes the first-order continuum amplitudes in the above position Taylor scheme and 𝒢^{0} are the usual continuum free correlations. Thus this test only requires equality up to a field scheme conversion; it permits power-growing bare-top contact mixings and unbounded log-sized scheme symmetries invisible to the separated correlations. If instead the collection of 𝒴 is specified only within errors ϵ_{𝐛,f} of subsequential limiting readings on each test f, the statement holds within linear combinations of those errors on finitely many and the current test, with constants allowed to depend on those fixed continuum tests. The theorem is at fixed reporting scales; power-counting uniformity of these last constants with varying ρ would require choosing detecting tests with the corresponding quantitative conditions.

We first collect details on the lattice-to-continuum tests required in Theorem 53.1. A potential test from a remote insertion is a lattice one-form, which will be both separately harmonic and divergence free in a neighborhood of the local insertion. Natural units are native a𝔅 for a continuum potential 𝔅 of bounded size. For clarity in the rest of this proof, constants may depend on all physical distances used in the theorem, not on a.

Lemma 53.2. For one insertion at the lattice origin the following facts hold (similarly after translating and polarizing).

The lattice-to-continuum comparison in Theorem 53.1 depends on which local Taylor terms the continuum prescription subtracts. In each expression below, if some exterior lines attach in an actual diagram, they amount to polarization on free exterior potentials at the chosen local cluster, with the tensor bounds of Lemma 53.2 for separated configurations. We begin with the finite-dimensional contact calculation on continuum potential polynomial backgrounds as in that lemma.

To finish the theorem, assume as in Theorem 52.1 the usual free detection property used in the OPE comparison (positive definite reflected free Gram on each known on-shell Wick-label space through finite horizons, for a sum of smooth tests with positions in the allowed domain; by homogeneity and varying length in those tests one may put the reflection and positive half positions of the detecting system into the indicated large-separation domain). We include this finite-dimensional condition as a hypothesis in this criterion so as not to depend here on proving a reconstruction lemma about the continuum free space. Use a translation of the reflection origin in the tests when needed; covariance and the signed Euclidean tensor action in a coordinate-plane reflection are as for Theorem 52.1.

### 54. A separated first-order interaction detector

[November, p. 448](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=448)

We compute a separated three-point amplitude whose first-order coefficient is nonzero and is unchanged by first-order redefinitions of the free field basis. This provides the coupling normalization in Section 60. A distant probe in the continuum calculation shows that a nonzero smooth test can be chosen on a fixed compact set of separated configurations. No large-distance limit of the interacting theory is required.

Let C_{i}^{±,a}(A) = 1/2 (e_{i}^{±})_{μν}f^{abc}A_{μ}^{b}A_{ν}^{c} (full index summation), so classical covariant completion at this order means F_{i}^{±,a} ↦ F_{i}^{±,a}+gC_{i}^{±,a}. For just this triangle we can use the following simpler rules instead of the Taylor prescription: • replace each mark in turn by this classical completion to order one, using its open Wick-symbol term of highest slot number; • take also negative integration of the cubic V_{3}, contracting in this triangle with the stated distributional two-point rules (including (54.3)), with no Taylor subtractions overall. We may replace the integrated cubic in this rule by 2 ∑ F_{i}^{−,a}C_{i}^{−,a}(A).

A nonzero detector on a finite compact. Keep x, y fixed and separated and take z = Rẑ to infinity. The term using the e_{i}^{+} matrix in (54.6) is O(R^{−6}). For the integral, the product of the two m kernels is integrable in w, with an O(|w|^{−6}) tail. On |w| < R/2, after multiplying by R^{4}, dominated convergence therefore replaces p_{it} by u_{it}(ẑ)/π^{2}. The tail in the scaled integral vanishes: off a ball of radius R/4 about z, use the inverse-fourth-pointwise bound on p and ordinary power summation; inside that ball use its continuity as a homogeneous distribution of degree negative four on a rescaled fixed-size ball and the smooth estimates C_{ℓ}R^{−6−ℓ} on the differentiated other factor there (insert a smooth cutoff scaled to the ball, which also justifies estimating the exterior tail). To evaluate the remaining tensor integral note

```text
(e_{i}^{−})_{ρμ}(e_{t}^{−})_{μν}(e_{j}^{−})_{σν} = (e_{i}^{−}e_{t}^{−}(e_{j}^{−})^{t})_{ρσ}.
```

Only its symmetric part contributes in the convolution of the D_{0} gradients: the tensor of two gradients at different arguments is symmetric after integrating in w, by changing w to x+y−w. By (54.1) the symmetric part is (c_{−}/2)ϵ_{itj}δ_{ρσ}. Integration of the gradient dot product gives D_{0}(x − y), by the normalization of the fundamental solution (boundary at infinity vanishes). Thus,

```text
lim_{R→∞} R^{4}𝒜_{imn}(Rẑ; x, y) = −c_{−}(u_{it}(ẑ))/π^{2} ϵ_{mtn}D_{0}(x − y).
```

It follows that the R^{12}-scaled triangle answer (54.5) has limit

```text
36c_{−}S_{f} det u(ẑ) D_{0}(x − y)/π^{6},
```

a nonzero number for any ẑ. In particular the answer is nonzero on some compact of separated configurations with all separations greater than four (also choose the fixed x, y separated by more than four). In this convention (54.5) is smooth on such configurations and exactly homogeneous of degree −14 in dilation of all separations: each retained distributional single-line integral has that scaling including the contact convention. The answer is also unchanged by simultaneous SO(4) rotation. All these statements refer to the first-order continuum test, without a claim that these are physical-field identities for the interacting theory.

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

Keep the primary points fixed in generic distinct real position. For each chain, place its first and third auxiliaries freely at b = x + d, b′ = x′ + d′ with d, d′ generic complex nonzero null vectors. Choose the endpoint vectors in a dense open subset of the product of null cones so that v = b′ − b is non-null for each chain, no zero separations occur, and no unintended null separations among endpoints and primary points occur. (A null separation from its own primary endpoint of course remains intended also when that primary occurs on other chains.) Each forbidden condition is a proper algebraic condition on the product of irreducible cones. In particular, between auxiliaries with coincident primary endpoint it excludes mutual orthogonality of their two nonzero null vectors, which is proper.

Varying the symmetric bilinear form U at an auxiliary therefore realizes arbitrary couplings between these two-dimensional edge spaces. More explicitly, K_{d}, K_{d′} on their edge covectors are surjective to S_{d}, S_{d′}; the restriction of a symmetric bilinear form to S_{d} × S_{d′} is arbitrary since the spaces are disjoint. If the same edge links two such vertices, K_{d} gives a nonsingular pairing on the corresponding dual quotients (of dimension two) at its ends. Thus along a chain the U’s can be chosen to give any desired rank-one pairing of the primary endpoint polarizations: choose rank-one restrictions at the auxiliaries carrying the desired terminal polarizations at the external ends and carrying any polarizations with nonzero contractions at the internal ends. Equivalently, factor each K_{d} into the inclusion of its two-dimensional image, a nonsingular symmetric matrix in a basis of that image, and the transposed inclusion, and prescribe the restrictions in that matrix product. The color pairing transmitted by the chain is always the color metric from the three B’s and the propagators.

The theorem now gives position renormalization conditions that are locally insensitive to the initial operator basis, provided that basis preserves the indicated filtration and symmetries. For example, fix a real basis of physical fields through h, adapted to the filtration, and let D_{X} be the derivative of finitely many real tested Wick correlations under such linear basis changes. The theorem permits choosing the tested correlations so D_{X} is injective, also after restricting to unit-preserving changes. Choose linear combinations ℒ of the tests giving a square isomorphism on the desired space of infinitesimal changes. If a collection of perturbed correlation arrays is given as formal series over this free basis, with leading term these free correlations, one may choose a unique formal filtration- and symmetry-preserving frame change with unit fixed and constant term identity, so that the same linear combinations ℒ have their unperturbed values. Indeed at each positive order apply the inverse derivative to the already known deviation. The resulting frame removes changes of the input arrays made solely by such formal basis redefinitions: composing with the inverse redefinition yields another solution of the same equations, hence the prescribed one. If needed take the systems nested: going through grades in increasing order, at grade n apply Theorem 55.1 restricted to W_{≤n} (here 𝒱_{≤n}) and infinitesimal changes killing all lower grades, choose the square isomorphism on this latter subspace, and require also the previously chosen tests on lower grades.

This makes the position conditions compatible across the filtration. This argument does not supply correlations with such formal starting terms from the Wilson construction, or eliminate coupling reparameterizations; these remain separate problems.

### 56. Unconditioning the scalar formal reports with an infrared regulator

[November, p. 457](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=457)

The comparison with conventional lattice perturbation theory first requires control of infrared modes. Repeated zero-momentum two-point subgraphs can make individual unsoftened diagrams infrared divergent. Even the powers contributed by lattice tadpoles need not obey continuum infrared power counting term by term. A valid comparison must preserve the relevant gauge cancellations and resummations. On a finite torus it must also account for harmonic gluon modes. We use a finite orbifold infrared regulator that preserves gauge and signed-coordinate transformations, has no harmonic one-forms, and can be removed when comparing normalized, separated source diagrams with the bulk conditional prescription. This section compares formal coefficients; Sections 62–71 provide the comparison with the exact Wilson hierarchy.

We use even cubical side lengths n_{i} on finite tori T_{i}, n_{i} = L_{i}n_{i−1}, levels ℓ ≤ i ≤ N, with the odd block ratios L_{i} ≥ 3 as before. Let

```text
ϑ(x) = −x.
```

Variables on the quotient by this involution are tensorial variables on T_{i} constrained to be equivariant. Thus links have U_{ϑe} = U_{e} for oriented edges with the convention U_{−e} = U_{e}^{−1} (−e now denotes same edge reversed); in particular in positive orientation the associated log-link arrays satisfy

```text
A_{μ}(−x − e_{μ}) = −A_{μ}(x).
```

Site gauge transformations satisfy t_{ϑx} = t_{x}. There are no fixed unoriented links since the side length is even. We always use sides at least four so also have the ordinary plaquette and graph orientations; there are no fixed plaquettes. Exactly 2^{4} sites, independent of side, are fixed. Denote by 𝒟_{i} this set, and use native torus ℓ^{1} distances; on the quotient take the minimum over the two images. We can use link midpoints in distances, with fixed slack. An independent product Wilson rule at level N integrates exactly one U per orbit of links, with Haar measure, and the ordinary Wilson plaquette exponent summed with factor 1/2 on T_{N}. In particular this is local except at the singular sites and their images; it doesn’t alter the plaquette action at a typical point. Gauge fixing for diagram calculation may use a spanning tree of the quotient graph (including its multiple edges), with one root site left for global gauge. Equivalently, lattice Feynman gauge rules with the corresponding Faddeev–Popov determinant may be used, treating the constant-site gauge by this same global convention.

Use the inverse Hessian for Wick pairings. Cancel the common scalar and dimensional powers of g_{N}, then divide by the vacuum series. This defines the formal coefficients of normalized products of gauge-invariant insertions of nonnegative degree after link rescaling. Any external Laurent prefactor can be restored afterwards.

Lemma 56.1 (Orbifold bulk and point defect). With the finite-order and bulk inputs just described, at every step from N down to ℓ the effective formal unmarked density on the inversion quotient torus has the following form before the output-link Haar Taylor expansion: (1) its constant is discarded (use a common normalization in all marked calculations);

From now on estimates on polynomial series (at most order p) mean bounds for all their coefficients, with a maximum or their finite sum as preferred. Field ranks throughout the following lemma can be any fixed finite ranks needed at order p; for example if the initial sources have rank at most r_{∗} + e at order e, then connected marked transfer retains such a bound (an additional interaction vertex attaches by at least one pairing in a spanning tree and can add at most its own degree to this count). We use only global-color-scalar, locally gauge-invariant series as evaluated sources. In particular gauge invariance through p of one such series on a lattice means its Ward equations through this order hold for arbitrary site parameters of the cover (periodic equivariant ones on the quotient), with the rescaled transformation as in (56.6), including the contributions from its own lower-order coefficients. It’s enough that inputs with test variables are invariant for each fixed test. All sums in the Ward identity on the cover can be tested on bounded arguments and generators; the moment bounds justify all regroupings and also use of bounded polynomial growth up to the orders in those moments.

Lemma 56.1. The conditional law preserves gauge and global color covariance, including inversion where applicable, so these maps send invariant series to invariant series; for I_{i} on a localized cover insertion this also follows from the finite-period calculation by rooting kernels and taking a period limit at fixed indices (absolute convergence and loop error bounds as in the proof of Lemma 56.1). In expressions such as I_{v←u} use the product of steps i = u, u − 1, . . . , v + 1 in order.

### 57. Stable formal single-mark estimates

[November, p. 470](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=470)

We prove the single-mark formal estimates assumed in Section 56, together with a matching lemma that supplies its residual condition (56.17). The argument uses the bulk formal vacuum, coupling and quadratic bounds stated there. Its conclusions control the one-mark coefficient graph used in the comparison. Strengthen the pre-block constants and the structural caps ℒ for the finite demands of this proof.

Lemma 57.1 (Same-component formal source contraction). Suppose a rooted gauge-invariant series F has π_{i,h}F = 0. Take its order-e coefficient of potential rank r. Denote by 𝒟 its deterministic transfer on this component, namely L_{i}^{h} times preimage-average pullback with A_{tr} and the affine test maps. Then for moments (57.2) and sufficiently large L_{i},

```text
(57.3)                   |(𝒟F_{e,r})|_{u} ≤ C_{pre}L_{i}^{−1}|F_{e,r}|_{u} + Cℒ︁^{C} ∑_{a<e,r′} |F_{a,r′}|_{u}.
```

Moreover π^{0}(𝒟F_{e,r}) depends with polynomial ℒ cost on only the latter smaller-order components; in particular it vanishes at e = 0. The estimates apply to the full output kernel before lookup in a graph. The other operations needed in a formal step, including conditional contractions and insertions of positive-order vacuum vertices, are bounded on this same norm by Cℒ^{C} (with finite-order degree bookkeeping).

Theorem 57.2 (Coefficient graphs and matched sources). Assume the bulk quadratic and vacuum supplies in Section 56. Strengthening the structural and pre-block choices as in that section for the finite demands now needed, the single-mark formal estimates there hold. More precisely: (1) The primary graphs Y_{i,h} and step transfers T_{i−1←i}^{h} and their inverses are well-defined through each fixed order and have moment (or coordinate) bounds Cℒ^{C}. The same polynomial bound applies to ordered products of the latter inverses throughout any part of the range. Zeroth-order matrices satisfy the Wick intertwiner (52.13), with W_{N} at the top independent of the filter convention (it uses the top Wilson free covariance and the section).

In particular (57.5) supplies the hypothesis for (56.18). These formal estimates at positive order do not require a covariance splitting statement for interacting expectation or a representation norm on gas activities. Their use for the actual Wilson theory is the separate represented-density comparison developed in Sections 62–70 and assembled in Section 71.

### 58. Comparison of formal field spaces on one regulator

[November, p. 475](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=475)

We compare two formal field constructions on the same regulator and fix their relative normalization by separated position tests. The inputs are Theorem 55.1 and the estimates of Sections 56–57. Equation and test-derivative directions must be removed before field mixing is estimated. Within a fixed engineering grade, orthogonalization alone need not fix the orientation of the field basis.

Let 𝒫_{h} : V_{h} → 𝒱_{≤h} be the linear Maxwell/on-shell and address absorption map of Section 52 (a test derivative is minus a derivative of the whole field). Choose a homogeneous basis of ker 𝒫_{h}. We can and do represent it by fixed combinations of the following top kernels 𝒩_{N,b} in each needed comparison. They are normalized formal series of bounded finite support/moment sizes before the physical factor at any indicated horizon, and have two properties: • At leading order their top Wick projections

```text
(58.2)                                π_{h}^{0} exp(1/2 G_{N} : ∂_{A}^{2})𝒩︁_{N,b}^{(0)}
```

are the prescribed homogeneous kernel vectors of weight d_{b}, plus possibly fixed contributions of higher weight through h (and no contribution of lower weight). • Every full orbifold-regulated perturbative integral with one such source summed over top roots vanishes on the separated tests used here (at every calculated order, and with any of the specified top regulator columns or differences in all the other slots). No small-coupling estimate is required for this identity. We require only that all other stencils have bounded top spatial support and address offsets, or supports bounded by any prescribed fixed sizes compared with the top mesh separations; all uses here are bounded stencils at fixed horizons.

Two arrays agree here to the indicated error when their correlation coefficients agree on every separated profile, at each finite arity admitted in the fixed-order comparison. These can be calculated by the conventional top lattice diagram rules with the chosen IR regulator by (56.11). Powers of ℒ may multiply the vanishing ϵ errors. We can shrink ζ > 0 at will by a fixed amount when absorbing them.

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

For the gauge group G, fix once the admissible position prescription of the continuum graph reference in Part V. Denote it by 𝔭_{G}. It consists of the profiles, field tuples and weights defining 𝒟_{d} at each horizon, and the signed triangle specified below. The formal graph calculation, the regulated lattice comparisons and the physical measurements on every volume refinement use these same data.

The coupling test uses the connected correlation of the weight-six cubic b and the two weight-four quadratics U of (54.2). Include all three at horizon six. In constructing an admissible example, take an auxiliary smooth radial partition with outer radius r_{out} small enough that all mutual separations on the horizon-six field-test supports exceed 5r_{out}. After the Taylor subtraction in (54.6) has been fixed, the restored single-line distribution is independent of this auxiliary partition: the difference is supported away from the singular point and cancels between the inner and outer terms by integration by parts. Use the oriented orthonormal bases displayed after (54.1), in their displayed order. In these bases c_{−} = 1/√2, and reflection in the first coordinate sends each anti-selfdual basis vector to the negative of the corresponding selfdual vector. Thus det u = −1 in that direction, and the distant-triangle limit of (54.5) is strictly negative. Choose a finite triangle in this region, with all separations greater than max(4, 5r_{out}). Average a nonzero, nonnegative smooth bump supported near it over simultaneous orthogonal transformations. Every triple of position vectors spans at most a three-dimensional subspace of ℝ^{4}, so its O(4) and SO(4) orbits coincide. The averaged profile therefore has the same negative integral against (54.5).

From the limiting auxiliary array G^{∗} of Remark 59.3, solve (58.7) coefficientwise and reexpress in its own g_{X}, defined above, which is a well-defined power series inversion by (60.1). Denote the resulting limiting array by 𝐆^{X}. At the finite Wilson PT regulators along the corresponding spacings (fixed odd block factor L with constant admissible smoothing), we may calculate this limit using the following X-space scheme: (1) use the top Feynman rules of Section 56 (gauge, action, and invariant-operator stencil vertices, including link measure and gauge determinant, normalized by the common vacuum integral) at top spacings L^{−n}, with the compatible even period and center averaging as in Remark 59.3;

### 61. Extraction using far Euclidean probes

[November, p. 498](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=498)

We extend the formal comparison from correlation functions to positive output horizons. First we make an engineering-grade homogeneous, mass-independent change of scheme. We then use distant Euclidean probes to recover the output coefficients and compare the moving-schedule reports with those coefficients. The hypotheses remain those of the preceding formal results.

The far estimate controls the measured error. To turn this into an error on the continuum physical coefficients, we still need a far-probe matrix of full rank with a controlled inverse. Fix a constant auxiliary block hierarchy as in Remark 59.3, first measuring length at its level zero (the hypotheses on its quadratic supplies can use those of Parts I–III with the same indices at every step). Its renormalized diagram limits in this subsection use the Ǧ convention preceding Lemma 61.1.

We conclude the perturbative comparison, still among formal computations, of the scheme retaining the actual blocking filters with the position/homogeneous X-scheme diagrams. We give it at a reporting mesh k going into the UV as in Section 52. We require one strengthening of the fixed schedule: take actual block ratios powers of three with exponents chosen eventually divisible by every fixed integer, e.g. choosing each sufficiently large exponent divisible by the factorial of the stage. This is compatible with the allowed pre-block constraints and their finite post-block delays. Take ϵ = M_{k,N}^{−1} in the actual chain by choosing N with

```text
log(1/ϵ) = Λ_{k}^{c} + o(Λ_{k}^{c}),     1 < c < 2,
```

which is possible including the small adjacent-block log overshoots under (59.1). Compare this ”A” filter computation to the constant-block computation above with ratio L_{C} = 3^{d} sufficiently high for the fixed-order demands, on a common inversion regulator. Its measurement length can also be exactly a_{k}: the actual ratios over the finite tail above k are divisible by the needed powers for sufficiently fine k. Use a physical period with

```text
log P = (3 + o(1))Λ_{k}^{2}
```

by continuing the A steps to ℓ < k at that age, still on the admitted tail (since Λ_{k}^{2} = o(s_{k})), and taking a terminal side n_{ℓ} with the required costs finitely or polynomially admitted. E.g. for formal geometry choose the terminal side an even fixed multiple of a sufficiently large neighboring-stage patch factor and include its inverse-gap and terminal coefficient requirements in the post-block costs; these are definite finite costs since the free slice gap by ellipticity at that fixed number of sites is positive. Alternatively the formal periodized sums don’t require injective patches in this terminal system, and one can evaluate periodic links on all the specified lifted paths; the linear gap arguments still hold. For the C computation, after measuring at the same k scale continue with its constant ratio as far down as possible keeping all terminal requirements, terminating at bounded leftover factor times the same n_{ℓ}. Register both finite-period terminal costs (the respective polynomial bounds also follow from the finite number of fixed-order terminal graphs, granting the corresponding post-block constants). Thus ℒ can be taken polynomial in Λ_{k} for their base comparisons. These are requirements only of formal comparisons; in recovering actual OPE coefficients, the real-measure UV and volume limits remain the stipulated ones.

This is the perturbative scheme comparison. It includes all channels through the indicated finite order and output and input horizons, with coefficientwise flat errors and polynomial-Λ_{k} costs elsewhere. It retains the specified lattice histories and order resets on the left. The right side can be calculated in the scale-homogeneous X-space lattice perturbation scheme, in the continuum limit of the separated Euclidean diagrams with the stated subtraction and IR choices. In particular these are not prescriptions to compute the coefficient using the actual variable-filter geometry; the fixed lattice perturbative normalization rules and their continuum limit were given in Sections 58–60. We haven’t computed a conversion to modified minimal subtraction or proved a result for elementary gauge or ghost operator insertions. The scheme here requires working on gauge-invariant separated observables only.

### 62. Canonical projections after re-expression of marked densities

[November, p. 508](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=508)

We now compare actual marked densities with their perturbative representations. This requires a projection that survives the exact re-expression operations used in higher-order Taylor comparisons. Such operations can enlarge supports, move indicators together with their companions, sum aligned paths, or replace invariant tensors by fresh path completions. They preserve the evaluated density but need not preserve its original labelled vector. A contraction estimate on labelled representatives therefore cannot be applied directly to a difference that is small only after re-expression. The wrapping rule in the canonical projection of Section 3.3 creates a related issue at finite period. We resolve these representation questions by defining a projection on the density germ and proving the corresponding graph and contraction estimates.

Allow the following test-address variant. Thus each coefficient in the physical density of the rooted partial marked source is linear in a smooth test φ in root coordinates. Coordinates are not identified modulo the torus for this definition (one may request periodic tests in evaluation of sums if needed). Use the polynomially weighted test norm ‖φ‖_{D,W} = max_{|η|≤D} sup_{x}(1 + |x|)^{−W}|∂^{η}φ(x)|, with D ≥ h + 2 and W ≥ D + 2 chosen sufficiently large, and take all the regular and forced norms also with a supremum over this test. Require that the supports in Parts I–III and their cover norms retain the actual geometric test locations, including those of displaced or translated tests and any connector used by a given coefficient label. For a lifted path or address wrapping outside the periodic chart one may charge its full lifted path in an auxiliary history length, or keep periodic cover costs plus the stipulated polynomial test norm (any use requiring exponential traversal for that path also requires traversal of the corresponding distant region on the torus). All uses involving separated compact tests at a fixed period take charts with room for this interpretation. The representation estimates use the supremum over tests. Stronger derivative-measure presentations of analytic kernels require additional bounds. In the representation norm nonwrapping remainders are now jointly null under the addressed projection (Π_{h}F)_{αν} = t_{i}^{ℓ_{α}}[Jet_{h−|ν|}F(U; x^{ν}/ν!)]_{α}, using the radial holonomy jets of Section 21.1. On wrapping supports one need require only zero scalar at constant test (or take any stronger stated pure-test constant convention). Field-independent test channels may be carried globally without a mask, retaining test locations and corresponding roots. These include any such canonical columns, not dropping a probe when its integral over all centers would vanish.

The germ is evaluated on a test background. It need not solve the periodic equations of motion. The normalization gives π_{i}^{♮} = I on the section as long as its whole stencil fits in the chart, and this projection is exactly invariant under equality of the density on the germ. Every remainder label in the representation whose full support fits inside the inner chart has zero projection, by its joint nullity; having a support within that chart ensures it is nonwrapping since we can take c_{∗} smaller than the construction’s threshold, and retain every relevant path label even if it evaluates to a smaller stencil. For the other labels, the finite radial directions have at worst polynomial costs in n_{i} (and fixed powers of t_{i}^{−1} if estimating derivatives before their normalized output weights).

For projection-null inserted densities X, use the quotient seminorm

```text
‖X‖_{⋄,i} = inf r
```

over valid representations at that fixed vacuum and root and with the same unmarked scalar. It is subadditive and homogeneous by combining representatives. An exact Markov step (including the stipulated root average and test transform and horizon dilation) respects equality of densities, also in working on equivalent representations of a signed difference, and therefore acts as a linear map 𝒰_{i}^{♮} on these spaces (allowing also non-null densities in the domain and image). We are not claiming that higher-mark steps respect arbitrary independent equivalent one-mark replacements without compensations.

### 63. Re-expressing marked densities for the local comparison

[November, p. 512](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=512)

We prove the local estimates needed to compare represented marked densities with their formal expansions to every fixed order. The inputs are the component estimates of Part I, together with the source estimates of Part II. We first control exact changes of masks and supports, then render the analytic coefficient packets as real densities, and finally compare a single step and iterate its unmarked part. This supplies the representation estimates used in Sections 64–71.

For a prescribed formal model on a step range from top, use unmasked coefficients only as in Section 59. Relative to the Wilson base action, with its prescribed cubic and quartic terms and separately the first-loop curvature term, the first additional vacuum packets in

```text
𝒜︁_{extra}^{[p]}
```

can be taken to begin at fluctuation order three. Indeed the classical leading terms at coupling orders one and two of the one-step quadratic comparison with the untruncated integral are exactly the stationary cubic and the stationary quartic and the first-loop kinetic/precision prescription (including Haar), by the ideal coefficient identity (14.9) and its period-limit comparison, together with the initialization in Lemma 16.1. One can therefore use those same displayed curvature completions first, including the rank-two loop precision with affine response subtracted, and then continue the (59.6) recursion through the fixed order. Using the construction’s particular lift for the inherited low rank maps keeps the same aggregated potential answer. Use the same direct-positive base, path stencils, masks and thresholds as in Parts I–III when evaluating actual densities on the real field. For the higher extra packets and marks choose canonical paths with orientations averaged as usual, and good masks carrying their plaquette, transport and indicator tests on cover O_{J}(1 + d/M_{i}). On wrapping paths use the convention of Section 7.1, retaining evaluation on the torus with their actual path supports/predicates and their true lifted length estimates as well.

(2) Rank-two affine-null vacuum packets are split termwise to meet the construction’s regular Hessian condition: subtract the affine response of each oriented placement with a local clover contact from that placement on its own or stronger support. At the same translation root those clover contacts with aligned mask sum to zero by the full affine-null condition, after signed-coordinate symmetrization. Count all canonical paths in this calculation including wound placements with the path conventions above, and align clovers and supports with exact indicator partners. This gives a regular contribution with the construction’s required zero value and affine Hessian on all nonwrapping placements and costs of the same type. The orientation and color sums here are scalar vacuum sums only. This split can also be used on comparisons and doesn’t require Hessian nullity for the source packets.

The local comparison below uses the detailed component estimates of Parts I–III; it does not independently prove that component theorem. All regular output bounds use the complete support norm on some chosen representation after the re-expression. By β, t, ϖ, etc. in the lemma we mean the actual step parameters of Parts I–III. Analytic packets are of the form and size described just above; divide by their kernel envelopes in coefficient estimates if using linear input bounds, paying the envelope back at the end. For multiple marks use absolute sums as in the source hit norm (by this notation we refer to Section 21.3), per mark, including tests/additional draws and any other mark roots, with a fixed finite output reserve. The coefficient of a specified interaction of disjoint incoming marked inputs will carry the product of their normalized sizes. We include the same convention at the level of polynomial spaces of test functionals (or their derivative-measure presentations). Here and in the proof take all source coefficients appearing in the regular exponent as the variables for multilinear input expansion (and keep any separately global field-independent terms as well).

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

Gaussian integration. More explicitly, in the proof of Lemma 16.1 the surviving short regular terms use the analytic germs of Wilson, base and lower prescriptions on the common good hull after the displayed row cancellation to orders three and four, with longer path tails bounded exponentially. All the holonomies are analytic with that same fixed-order hull control to any stipulated finite Taylor order; the unmasked difference from the stipulated formal top supply is now zero through that order in ordinary potential jets up to the exponential path-cut errors. Use exactly the same conversion proof just given and compensate masks against the already available forced startup gas (the construction’s exponential in number of flagged sites includes the strong reserve there). The initial numerical regular error therefore has size at most p_{i}^{geo}g_{N}^{p+1}, with constants and Hessians normalized as needed (rank-two affine extraction of the residual is permitted). The leading kinetic coefficient at the Wilson cutoff already has its prescribed value. Any finite-period calibration needed in this representation obeys the bound below.

### 64. Propagation of the actual-to-formal comparison

[November, p. 531](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=531)

We propagate the signed discrepancies in the actual-to-formal comparison, using the exact changes of representation from Section 63. The local and one-step estimates of that section are hypotheses here. The proof first compares one-mark graphs, then carries product sources to capture, and finally uses replication estimates to identify their limiting physical fields. Work on sufficiently advanced tail levels for a fixed finite perturbative request, registering all needed norms before the block and coupling choices.

Use the common actual vacuum densities and fixed block couplings on each finite cutoff trajectory. Above the request tail scale, for each admissible torus use their reclosed representations of Section 63, to a sufficiently high order. For formal one-mark comparison through order p, for example, use vacuum order at least p + 4; then each actual adjacent reset ratio g_{i−1}/g_{i} is determined by the formal kinetic prescription through order p with error at most C_{δ}g_{i}^{p+1−δ} at any stipulated smaller δ > 0. The prescribed r-arrays and all linear and conditional choices remain those of the original step. Keep also one copy of the original Wilson vacuum representation throughout when that low-order construction is needed for a fixed physical reference. Both give exactly the same 𝒰_{i}^{♮} on one-mark physical densities, with the same coupling used in the kernel. Their representation norms or spaces of allowed E, K need not be identified.

At each mesh write Ỹ_{i}^{p} for the formal graph through p evaluated at actual coupling g_{i}, in threshold coordinates. Render it on the same actual reclosed vacuum, using the procedures above, including its support masks, test addresses and section, taking zero for any otherwise optional model K entries. Correct the coordinate by at most C_{δ}g_{i}^{p+1−δ}, as described there, to make the graph’s germ projection π_{i}^{♮} exactly identity. At top take just the exact section as the regular part of this representation. By Section 63 its representation has cost

```text
𝒦_{i} ≤ ϖ_{i}^{o(1)},
```

taking a sufficiently large such allowance at each stage, including the section costs. In particular ε_{i}𝒦_{i} is small even with any fixed pre-block factors required in the one-mark proof, by the delays. Let T̃_{i} be the corresponding formal forward one-step matrix through p evaluated in the actual parameters, conjugated by the appropriate t/g factors. For example if p_{i} = t_{i}/g_{i} here, threshold section coordinates equal p_{i}^{l_{α}} times coupling section coordinates. By Lemma 63.1 there is the signed defect estimate

```text
(64.1)                     𝒰_{i}^{♮}Ỹ_{i}^{p} = Ỹ_{i−1}^{p}T̃_{i} + ℰ_{i},     ‖ℰ_{i}‖_{rep} ≤ C_{δ}g_{i}^{p+1−δ}
```

(unit coordinate norms on the inputs understood). Here ‖ ⋅ ‖_{rep} means there is the indicated re-expression with complete coordinate plus remainder cost at most that bound (with the forced divisor). Include the local factor L_{i}^{h} and the preimage averages and test pullbacks in applying the lemma. Indeed on unmasked formal logs the transmission is the full one-mark prescription of (57.7) on all positions and test arguments (at the actual ratio use its higher-order formal reset in coefficient calculations first, then (63.1) to bound the substitution error). Any degree tail from the adjunction of the exact nonlinear gauge completions or from finite multiplication by graph/preimage coordinates also fits the same bound after finite loss allocation. No unknown correlations enter that formal prescription. Use the full germ projection, permitting again the small spatial wrap drift. In particular

```text
T_{i}^{eva} := π_{i−1}^{♮}𝒰_{i}^{♮}Ỹ_{i}^{p} = T̃_{i} + O_{δ}(g_{i}^{p+1−δ}).
```

The estimate is equally available, at its relative coefficient costs and any requested additional finite orders, when the input is a formal stable-state kernel rather than a graph column, with its actual representation rendered in the same manner. If such a state is polynomial in perturbative order, use linearity at each incoming order and retain the product convolution; the defect is then bounded by the corresponding stronger analytic moments times the next coupling order with arbitrary small loss. Its projection normalization can be made exactly null by the same section subtraction.

We now pass the representedsource estimates to the physical hierarchy. To reach the character phases we carry the complete replication bounds through the common ordered limits. We take the construction’s field hierarchy construction and its uniform complete cell and limiting estimates (and the corresponding estimates on the rank-preserving phase, where in use, via its ground-compression argument) as inputs at this step. Again register every fixed finite derivative, test and norm demand in advance, picking fixed representatives with their exact stencil and path conventions. We state where the preceding extensions of Parts I–III estimates are used.

### 65. Ultraviolet asymptotics on fixed physical fields

[November, p. 545](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=545)

We now interpret the position-scheme comparison on fixed physical field labels. We need to control the growth of field normalization from a fixed reference scale to the ultraviolet. An arbitrary exp(o(s_{m})) loss in this transport could overwhelm an error bounded only by powers of the running coupling. We must also identify the physical rotations and stress; Gram positivity of position data alone does not determine them. We prove these statements assuming that the continuum and RG hypotheses of Parts I–III and the represented physical product comparison described above (in particular (64.9) with its perturbative comparison on the filtration pivots) are all in force. Section 71 verifies these inputs for the Wilson hierarchy. Use smooth separated test functions at positive separations unless specified; normalization scales are positive real length inverses tending to infinity. For convenience write O(g^{∞}) in an asymptotic comparison to mean a function/discrepancy smaller than every prescribed coupling power eventually (not a uniform statement in the number of powers); when comparing a family to a formal series to all orders, the analogous notation will mean its full asymptotic expansion, with any finite number of additional powers supplied on computing additional terms. We use real filtration-compatible changes of frame throughout, fixing the unit.

We next extend the scaling comparison from bounded-ratio windows to a fixed infrared field basis. Write t = log μ and g(t) = g^{ex}(μ), for sufficiently large t, and suppress the grading cutoff in matrices. The engineering normalization of the continuum position convention and the running-coupling asymptotic of Parts I–III imply

```text
g(t) ≍ (1 + t)^{−1/2}.
```

This also follows from (65.5) and the scale-one-mesh leading equivalence with the Wilson running coupling. Taking any dyadic step, say σ = log 2, we have

```text
g(t + σ) ∼ ψ_{exp σ}(g(t)),     ψ_{exp σ}(g) = g − (11C_{A})/(48π^{2}) σg^{3} + O(g^{4}).
```

Consequently, putting b_{0} = 11C_{A}/(48π^{2}), the full log-length dependence itself has the textbook-form asymptotic solution, up to one real trajectory constant. More explicitly choose a formal primitive 𝒯 (g) of 1/β_{X}(g), with leading 1/(2b_{0}g^{2}); take the integration constant in that formal primitive to be zero and include the possible log g term. Termwise integration is well-defined because the Laurent series begins in degree −3. The formal flow identity implies

```text
𝒯︁ (ψ_{τ}(g)) = 𝒯︁ (g) + log τ.
```

For the actual coupling and finite truncations of 𝒯 , this holds up to any required O(g(t)^{P}) on the bounded-ratio window, by (65.5) at sufficiently high order, finite Taylor’s theorem (including the explicit log derivatives), and formal cancellation through that order. Thus 𝒯 (g(t)) − t tends to a finite constant, in the following precise all-orders sense. Choose a truncation giving dyadic-step remainder of order P > 4. Sum it over future dyadic increments using g(t) ≍ t^{−1/2} there; the sum converges, showing a finite limit along those increments, and also giving deviation O(g(t)^{P−2}) from the limit for that truncation. Uniformity for intermediate bounded-ratio steps gives the same limit for all t → ∞. Increasing P doesn’t change the constant since later added terms of 𝒯 tend to zero, and repeating the estimate gives the claimed comparison to all requested orders. This entails in particular the usual inverse-power-log expansion of the measured g(t) if inverted; no inference about an analytic beta function beyond its calculated formal coefficients is intended.

### 66. The leading trace coefficient

[November, p. 555](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=555)

The gauge trace anomaly relates the stress trace to the renormalized gauge action density with a coefficient determined by the beta function, as derived by Nielsen and by Collins, Duncan and Joglekar [40, 41]. We calculate the leading trace coefficient of the translation-normalized stress in the prescribed scheme. This coefficient tests the coupling and stress normalizations together.

Proposition 66.1 (Check by integrated insertion). In the aligned homogeneous X convention with these choices, within (65.10), one has

```text
4d(g) = −2b_{0}g^{2} + O(g^{4}),     b_{0} = (11C_{A})/(48π^{2}).
```

Here d(g) denotes its formal series, and unit changes, including choices in vacuum centering, are not measured. Thus with the localized translation Ward normalization this gives tr T^{E} = −2b_{0}g^{2}S+O(g^{4}) in the measuring variables at short distances (as an operator coefficient on the indicated frame; conditional in the actual application). It also gives the same coefficient for the Minkowski trace in the continuation convention of Section 46.7.

The extra action insertion must be integrated through its singularities at the other fields. A pointwise comparison at positive separation controls only the portion of the integral away from these collisions. We therefore differentiate on the finite regulator and project out the finite-dimensional freedom of local field normalization before taking any ultraviolet or collision limits. This derives the comparison without assuming the quantum action principle or a continuum scheme conversion for action insertions.

Let ℐ_{S_{B}}^{all}G_{N} use the same subtraction but sum over all y. Differentiating the finite top diagram identity gives

```text
(66.3)                   g_{N}(dg)/(dg_{N}) ∂_{g}G_{N} = 2 ℐ_{S_{B}}^{all}G_{N} + ∑_{i} G_{N}(. . . , Ẋ_{i}^{N}, . . .).
```

Here Ẋ_{i}^{N} denotes the g_{N}∂_{g_{N}} variation of the corresponding top field/test insertion at fixed group links (so also varying each factor g_{N}^{−ℓ}, and every formal frame or transmission coefficient as a series in the bare coupling). This identity can first be proved on the finite-dimensional stationary windows used to define the series, by ordinary differentiation at fixed group links and then taking coefficients. Or rescale the gauge-fixed top integral to log variables: differentiation at fixed group links and then log rescaling differs from fixed-log-variable differentiation by the total divergence corresponding to the change of variables, which integrates to zero in the formal Wick rules, using the log Jacobian and with the stationary window change flat. Gauge-invariant cutoffs of the stationary window itself can simply be held fixed in the unscaled differentiation. The subtraction in the action response is from differentiation of the common denominator and carries also the one-point Wick convention, thus removes any remaining common extensive factors exactly.

Lemma 66.2 (The two cutoff regions in (66.4)). Through formal order one, the contributions not included in the fixed-region comparison, after applying Π_{N}, tend to zero in the limsup sense as n → ∞ and then the two collars (inner δ and exterior reciprocal-radius R^{−1}) tend to zero. Use profiles fixed on the list in (66.1) and δ, R along dyadic sequences.

We obtain (66.2) by combining the separated regulator comparisons on fixed clear regions at fixed δ, R limits with Lemma 66.2 on the omitted regions through the stated formal orders. Apply the converging finite-test projections in (66.4). The limit pertains to the projected arrays. An integrated response on the full array would require control of the remaining action-contact terms. Proof of Proposition 66.1. Apply the Ward determination of Section 65 to the separated continuum position-scheme diagrams, with the interpretation stated there. Denote their formal stress by

```text
𝒯︁_{ab} = a(g)T_{ab}^{0} + δ_{ab}d(g)S
```

omitting its unit, with T^{0} traceless. We use the centered formal series determined by the Ward identities in Section 65 and apply the same one-point subtraction in the response. A constant stress has zero separated divergence and zero translation flux through the shell. Parity gives d(g) = O(g^{2}) since T^{0}, S are both even and the determining rank and identities are equivariant; alternatively retain an order-one coefficient at first and it will vanish by the same projection calculation.

### 67. Point kernels from tested asymptotic predictions

[November, p. 565](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=565)

The preceding perturbative comparisons use smooth position tests. As a smooth test approaches a delta function, its derivative norms grow. The tested error bound alone therefore need not pass to point kernels. We instead combine the tested expansions with analyticity of the exact Euclidean hierarchy. The argument retains fixed perturbative orders and does not require pointwise cutoff fields at coordinate-plane ties.

Lemma 67.1. Suppose F(u, x) has distributional asymptotic series ∑_{j≥0}λ^{j}F_{j}(x) on the box with the following uniform profile-order property. For each fixed P and compact box in ℬ, the test bound on the error to order P is C_{P}λ^{P+ϑ} for some fixed ϑ > 0, on product tests supported in the compact, in a profile order at most D independent of P (i.e. multiplying by the product of their C^{D} norms is allowed; it suffices to take products of one-variable tests in all d variables). Suppose also that for some finite m, j_{∗}, on each compact subbox F extends holomorphically to a complex neighborhood of width c_{1}λ^{m} and is bounded there by exp(C_{1}λ^{−j_{∗}}), with constants depending on the subbox but exponents fixed. Then every F_{j} is smooth and the complete asymptotic expansion also holds in C^{∞} on compact subboxes (so with error to any prescribed power after sufficiently high truncation and with the same coefficients).

Proposition 67.2. On these hypotheses, (65.3) and the fixed-label converted predictions via (65.8) (at separated Euclidean shapes) hold as smooth point-kernel estimates on the shape, with any fixed number of shape derivatives. The limiting position-scheme coefficients of the correlations are real analytic on that separated domain; one may even obtain the asymptotic comparison of the position-frame correlation hierarchy on a sufficiently small fixed complex neighborhood of each such shape. Also the OPE statement (65.9) and its fixed-label conversion can be read as pointwise shape-kernel predictions through every fixed finite input/output horizon, with any fixed number of shape derivatives for the choice of exact OPE coefficient representative described below. This proposition doesn’t assert a Lorentzian collision limit or convergence after moving scaled points an arbitrary distance through the relativistic tube.

A Chebyshev expansion converts the one-coordinate bounds into a bounded joint holomorphic extension on a smaller box. Take a closed real cube in the indicated linear relative coordinates. A one-coordinate ellipse of fixed small width with the others kept real lies within the preceding disk extension from the real cube. Thus the multi-index Chebyshev coefficients have uniform exponential decay Ce^{−c|p|}: integrate in the cosine angle parameters in all variables, shifting just the angle with largest frequency a small imaginary distance of the favorable sign (or splitting its cosine into exponential frequencies and shifting each). Therefore the Chebyshev sum is uniformly bounded and holomorphic on a smaller poly-ellipse, containing a fixed complex neighborhood about the desired interior shape. It agrees with the given correlation there by real convergence and holomorphic uniqueness. Now repeat the Vandermonde argument of Lemma 67.1, taking Chebyshev coefficients also of the already established pointwise expansions (thus with remainder C_{P}λ^{P+ϑ} independent of frequency), and sampling at λ ∼ c_{t} exp(−a|p|) with any sufficiently small positive a depending on the coefficient j under study. Choose a(j + 1) < c/4 and then P large enough, showing the order-j Chebyshev coefficients have the common exponential rate c/2 with constants depending on j. Thus every profile-limit coefficient extends analytically to a common smaller poly-ellipse. Chebyshev coefficients of the residual after truncation at P are now bounded both by this exponential bound with constant depending on P and by C_{P}λ^{P+ϑ}; using the geometric mean gives the asymptotic expansion also on a still smaller fixed complex neighborhood, to every requested power after calculating the required finite extra orders. This proves the complex-neighborhood assertion for the position-frame correlations.

### 68. The nonperturbative separated OPE from the Wilson construction

[November, p. 569](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=569)

The exact source, fusion and detector estimates give the nonperturbative product bound (50.2). This section proves that bound directly from the Wilson construction, without a high-order analytic expansion of the reclosed densities. A finite-scale matched primary may depend on the exterior comparison. We keep the detector list fixed while allowing the auxiliary match to vary with the additional exteriors. Applying the fixed detectors to the unselected product gives a common prescription for the physical coefficients. The auxiliary matches bound its error for the allowed exteriors.

Use the real source, lattice, and hierarchy data of Parts I–III, with one admissible periodic schedule and its strengthening by further finite demands as necessary. As inputs from that foundation here take its actual Wilson trajectory, physical basis and kernel construction up to the unselected hierarchy (including its generic cutoff point passage), the graded field and compressed phase data in Theorem 30.1 and Section 44 (retaining local field identifications and invariance), as well as the replica, fusion and detector estimates of Parts I–III: • cone and exact reference normalization (22.4), complete physical matching and decaying discrepancies (22.6), and complete source propagation including the mixed and simultaneous initialization bounds (22.14)–(22.15), complete grouping with halo and its matched discrepancy arrays at Section 23.1, and full-array reflection bounds (23.10)–(23.15), including fits and seam/placement conditions as specified in those results. We can require the stronger margins and support powers at adjacent stages as usual. We use in particular the estimates on any number of copies with given compatible seams, not a product-measure rule for normalized expectations; • the varying-offset preparation in Lemma 29.1, including the Haar equation identity and its stencils and budgets (and Theorem 30.1 and its detector absorption argument on the continuum quotient), and the use of these estimates with the stronger halo costs in the fusion proof in Section 32.1. We treat all these estimates from the Wilson construction as inputs in this section. The finite-cutoff detector absorption used below has the uniform cutoff and period bounds of Theorem 29.2. Periods, reference levels, support gates and geometries in this comparison still have to be admitted; in particular no coordinate ties are used in the pointwise cutoff limit. As in Parts I–III, write s_{k} = log(1/a_{k}), and the subexponential allowances e^{o(s_{k})} for quantities bounded by C_{δ}e^{δs_{k}} for every fixed δ > 0 on any given finite scale and label demand, with the usual delays and plateau schedule of Section 48.

Theorem 68.1. On these data there is the exact separated, fixed-truncation OPE (50.3)–(50.4) in the same physical filtration through any finite output degree, valid simultaneously in the unselected hierarchy and all its character phases.

In particular assume the strengthening of finite demands for all the involved families including derivatives and reserves on one schedule. Coefficient representatives can use the detector and radius prescription in Section 50, identical on all such calculations, including any finite slowing down of the radius gates as used for Proposition 67.2.

This proves the filtered matching bound on these data.

The common field and all character phases. Now for each generic relative shape, fixed r sufficiently small and fixed finite family of exteriors and fixed detectors in this construction, take the cutoff positions to those shapes, with center fixed, and take ordered sublimits of the bounded (at fixed r) matched coordinates on the same extraction defining the unselected hierarchy. Its matched physical field

```text
v_{h} = r^{σ}a_{k}^{h−σ}P ∈ W_{≤h}
```

therefore has each graded coordinate through h costing at most C_{δ}r^{n−δ} by the preceding filtered bound (include the lattice-to-r ratio’s subpower and any fixed shifts of s_{m_{0}}). The complete discrepancy estimate applies to the resulting continuum point configurations, multiplying by fixed cost per copy for the exterior probes and using the generic point passage in Section 23.3, with constants uniform on the relative compact and exterior compact geometry and independent of the number q of compatible copies after taking its root. Send the mutual copy separations to infinity in S with alternating reflected adjoints; the continuum phase decomposition of whole-cluster operators, with reflection and translation rules ((42.8) and its ground-algebra construction), now proves

```text
‖M_{(r^{σ}∏ A_{i}−v_{h})E}‖ ≤ Cr^{h+η}
```

for the fixed generic exteriors and shapes. Indeed take (Ω, (M^{∗}M)^{q}Ω) by these large separations for each fixed q, obtaining bound (Cr^{h+η})^{2q}. Let q tend to infinity and use faithfulness on the ground algebra. The limiting vector v_{h} here can use the same sublimit across any needed finite list of exteriors and every copy use at those positions, since only its finite-dimensional matched coordinates require this sublimit (at each fixed q all fixed-primary correlations then follow on the common base extraction). With rotated/conjugated comparisons use the same representations rotated exactly before taking their cutoff and volume limits.

### 69. Exact spatial comparison for the perturbative interface

[November, p. 573](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=573)

The spatial argument in Sections 64 and 64.3 identifies the exact RG report with the intrinsic physical OPE and controls its error after applying the physical inverses. The proof uses the exact source and replicated-array estimates. It does not assume an all-order density re-expression. Section 70 combines this spatial estimate with the additional analytic and formal inputs needed for the perturbative comparison.

Proposition 69.1 (One Wilson hierarchy for the matching comparison). Fix the strengthened Wilson schedule, the cutoff laws (3.1), and the cylinders (3.5). At each field degree retain the ordered reference coordinates of §3.2 and §3.3; the label (d, v) always inserts the literal cylinder O^{N}(v; x) with those coordinates. For every strictly increasing sequence (R_{j}) from the admitted list of periods there is a single subsequence (R_{j_{k}}) for the unselected hierarchy and the auxiliary limits used in the correlation and OPE comparisons. Along this subsequence the fixed-period kernels converge to the unselected correlations uniformly on every compact set of mutually distinct points in (ℝ^{4})^{n}, for each finite field tuple of length n. If the full fixed-period limits of the tested Wilson moments already converge along (R_{j}), their limiting values are precisely the unselected correlations on this refinement.

Theorem 69.2 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

Theorem 22.4: the output cover support of a term with q ≥ 2 distinct roots spans those separated u regions (also with multiple alternatives for one slot there is at most one per copy slot in a nonzero term), hence has a traversal gain exp[−cqM_{i−1}]. Keep any fixed support reserves needed for the next such step. This closes the small-radius joint-propagation mixed norm to u jointly. • At u the full cell replication uses at most a fixed number of compact-root options per physical cell (the u mesh, 𝔰 and the number of tests in that cell are fixed). Undo final radii only on those marks being selected, apply the normalized test maps on these compact address sets and finally sum root alternatives there, with physical factors a_{u}^{4−h_{s}} and the given measuring factors. Use the stop estimate (22.15), whose product proof applies verbatim with these test costs. After taking the R-array replication root the per-site factor is fixed (O_{m}(1) at this step), and the per-selected-copy factors stay fixed as R varies. Chessboard then gives the claimed boundedness of each such tested top cylinder in a matching cell with any further separated insertions, by splitting the integral into the slots’ compact locations with margins and using the same estimate per slot. Reflection and translation fits for smooth compact tests require no cutoff stencil growth except the fixed top label halo about each sample; centers can be assigned at their actual locations inside the required seam cells as long as their supports fit with the needed margins. Applying this estimate to all translated tests which so fit doesn’t require hierarchy compatibility of their center location: include as above the entire u-preimage neighborhood of each such test, with sufficiently wide but fixed separation of choices across reflected cells, leaving the test pull as the actual shifted evaluation at those roots. The top coefficient vector at m is the same at every position. Seams for this calculation must themselves induce admissible hierarchical symmetry and translation copies of these master columns; those just specified through depth u do, so all reflecting coefficient transforms and preimage sets agree exactly. To test with multiple cells in one configuration use those same seams as needed for the chessboard factors (they can be chosen from the a_{u} grid after taking u sufficiently deep, with fixed relative margins). These observations apply to the fused array below also. • Now replace each test derivative at top with its finite-difference representative exact through a fixed Taylor degree A > h, and sum by parts. On compact physical tests with those derivatives the replacement error is O(a_{N}^{A+1−h}e^{o(s_{N})}) in full-group sup norm by the top budget, and vanishes also in separated moments with any number of copies by the same cell argument. The resulting top stencil summed against the untranslated test is literal with its full estimated budget: it is just a_{m}^{h}a_{N}^{−h} times the finite linear combination of the stencil translates, with coefficients within the inverse-string and top goods and full-group bounds. It fits in a fixed top halo. Apply the consequence of Theorem 30.1 described in Section 64.3 and checked on planes at the end of the proof of Theorem 68.1: this uses ordinary detector and equation/Haar matching on literal stencils with that budget, the equation error times 1 + ‖v_{⊥}‖ from the presentation, and absorption in fixed physical detectors. The requisite bounded detector values can be taken from smooth tests. More explicitly, the comparison with the common physical match at the fixed reference follows from (22.6) and (23.15) applied to this literal cylinder, with bracketing of its literal and orientation translates permitted here; its equation comparison is exactly the array error (30.3) with this presentation and the perpendicular top match added. Choose smooth separated detecting tests with those bounded values from the previous bullet. Such detectors for the origin reference can use a compact center smearing and the same translation on the exterior, by translation invariance; the lattice error in using exact translates vs the smooth profiles there vanishes with N from the smooth convergence of those profile-function tests and the uniform test-family bounds. The left inverse is fixed in the continuum and bounded also on the finite-regulator physical complement for those tests by the detector convergence and rank. The finite-cutoff detector absorption used here is recorded explicitly in Theorem 29.2. Thus the detector absorption following (30.6) bounds v_{⊥}. This identifies each literalstencil limit with a field in W_{≤h}. To pass the identification through a joint moment, insert the matches successively. At each replacement keep the other matches as bounded physical primaries or as vanishing discrepancies with their own replicated cell bounds. The exact equation cylinders enter as Haar identities on disjoint stencils. The errors vanish on each such test also on arbitrarily many copies to be used in a subsequent ground compression by their own 𝔷 estimates (take fixed many copies first). It follows that limits of the normalized top sources themselves realize U_{m,h}^{♮} upon the common subextraction of limiting bounded reference and detector data, in those same separated moment tests. The identification also holds in the character phase: the ground kernels of these field combinations are identified from those moments and the unselected reconstruction, or apply the same copy bounds in the field-class preservation argument of Section 44. The exact T_{i} matrices at fixed admitted levels likewise have uniformly bounded norms and inverses with the reference conventions there. Take their limits along that refinement also. Keep one such common diagonal subextraction on the countable assembly of these demands (extend from a dense set of profiles by the uniform test bounds). Then exact transmission with this normalization gives the exact claimed between-level identification. These arguments assume the cited Wilson hierarchy and full cell estimates, not just test-by-test compactness of moments. • Finally, for π_{n}^{W}U_{m,h}^{♮} propagate the coordinate graph of low joint weights < n, using (62.1) and the true normalization including the germ errors. The leading matrices have the diagonal gap L_{i}^{−1} and zero upper-right block from high to low weight, with the pre-block bounds just as in (62.1). Thus the matrix calculation in the proof of Theorem 68.1 gives the same cone and transverse bounds for this alphabet, including also test-unit letters. In verifying its graph cost in the threshold coordinates here the additional matrix error on top of the inequalities there is O(C_{J_{i}}L_{i}^{h}η_{i}^{w}) on the graph columns by (62.2); this fits every stipulated margin. For the filtration containment of that plane in the limit re-encode its corresponding cutoff cylinder at horizon n−1 as in the same proof, here using also the identical address-to-finite-difference conversion on that top cylinder: the top vector starts supported only in top weights < n, and the factor e^{−(h−n+1)s_{N}+o(s_{N})} in its size cancels the change of announced engineering power at top. Its fixed-stencil presentation is therefore subexponential after that re-encoding; the already established higher-family field/test bounds give the bounded detector readings needed for the same lower-equation absorption step in the proof of Theorem 30.1 (on that family of low-plane vectors use uniformly bounded physical reference coordinates at the fixed reference before doing the re-encoding). This proves containment exactly as in the cited proof. Hence transport to a fixed admitting reference in any graded quotient of weight n still costs at most e^{(h−n)s_{m}+o(s_{m})} and endpoint t/g conversions cost e^{o(s_{m})}. The physical measuring factor a_{m}^{h} then gives (64.6). The complete signed report discrepancy We now place the difference between the product and the exact report in a replication array. Fix m, b, r first and work at any N sufficiently finer, with constants uniform in R as for the preceding ordered limit. A replication arrangement will use a fixed physical cell side 𝔰 with the seam fits just discussed, chosen small relative to the exterior clearances but large relative to r, with compact product center test supported in its interior with positive margins. Strengthen u initially so all its geometry, including that of the exterior detectors, fits with the required u-mesh separation. As in the preceding argument allow arbitrary center location inside these cells with those margins, reflected with hierarchy-compatible seams. Preparing a product cylinder in a copy uses the complete product of the normalized top cylinders on the relative shapes with arbitrary integration of the center against this compact test, real or complex, without removing a constant or its cross terms. Use as cutoff roots in its slots every preimage of all center-support u ancestors and all their bounded physical enlargements sufficient to include any contributing root at m or b in that product.

Therefore those decaying envelopes are permitted in the complete mixed continuation to u, with only the adjacent ratio L_{i}^{γ} and the finite conversions discussed above. At u use the denominator and full cell replication estimate as for the field proof, including the physical a_{b}^{h} per discrepancy after capture.

### 70. All-order comparison of exact and formal correlations

[November, p. 585](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=585)

Fröb, J. Holland and S. Hollands derived all-order bounds and gauge Ward identities for perturbative Euclidean Yang–Mills correlations with composite insertions [42]. We now bound the difference between the exact Wilson correlations and the perturbative expansion at each fixed order. The comparison must control the supports and normalization of the marked density in both calculations. Parts I–III supply the exact Wilson estimates. The preceding sections supply the formal estimates on their stated domains. The comparison retains the full represented density through every change of labels and supports.

On the tensors now available in the two coefficient norms, in decomposing into finite tag neighborhoods for the joint cumulants one can first turn those bounds into pointwise per-entry bounds with the same spans and any of the single (fixed-arity) address-kernel or test-cost factors required. This is allowed even if the supremum over configurations of the other tags in Parts I–III is only outside their sum over indices. For the layer difference at radius r about a chosen index serving as the entry root, telescope the tag values in that layer or further, using the single-tag pointwise bounds; the tag list here has product probability measure and the cost of the worst change at one site is used uniformly in its critical and neighboring values. If initially using a one-tag bound on the sum over positions for one varied site and a fixed config, it too implies this pointwise bound. The uniform pointwise estimate from this operation on a layer of an entry with indices 𝐢 including its root is

```text
C_{L}D_{0} exp[−c′_{L}(r + span(𝐢))]
```

where D_{0} carries any ordinary polynomial or discrepancy tail factor included in the tensor estimates above. The polynomial growth of the torus also suffices at the last radius, with all bounds uniform in its size. The contracted diagram may consequently hold a factor index other than the entry root fixed. The bound remains uniform when the old positions, and with them the tags to be reset, vary from summand to summand. Counts of positions with a given enlarged span are polynomial at fixed arity, so after another fixed rate reduction these estimates sum at that held index regardless of tag choices. For a factor with derivative address measures instead, the same entry estimates are taken on its indicated total-variation/address moments (or fixed test cost) first, before doing the same rate allocation.

Equivalently, treat each Wick-connected block as one element of the outer partition. A subset of these elements has weight equal to its tag expectation, including every fixed internal Wick line. Their full mixed cumulant via that subset formula is zero because the weights factor between disjoint components (equivalently the finite square-zero generating polynomial of these weights factors, so its log has no all-component coefficient).

Theorem 69.2: all real estimates are uniform in those cutoff tails, and Proposition 59.2 permits replacing the finite-top formal coefficients with their k-reference limiting answers. Estimates in the fixed physical reference using (69.2) then wrap up this comparison. At horizon zero the physical unit coefficient of the separated OPE differs from the same exact output report by spatially flat error as in the theorem, and the actual correlation itself has that same estimate by the exact OPE error and (64.6); use the unit-preserving convention and its separate test-unit support as in Section 64.3.

Theorem 70.1 is an implication from the explicit inputs (E1)–(Fk). Its proof establishes the required label re-expression and controls the reporting geometry. Section 71 supplies the nonlinear Wilson, diagrammatic and scheme inputs on one strengthened schedule and applies the theorem to the exact hierarchy.

### 71. The position-scheme comparison

[November, p. 593](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=593)

We now combine the exact Wilson hierarchy, the represented renormalization-group estimates, and the finite-dimensional normalization maps into the position-space comparison theorem. All estimates use one admissible schedule. Wilson lattice Feynman diagrams and physical position conditions define the perturbative prescription. We compare its predictions with the exact hierarchy to every fixed order. Part V then identifies the conventional subtraction schemes. The perturbative prescription The positions and OPE statements in this result are Euclidean, after vacuum selection by any of the characters, or on the unselected hierarchy. Use as physical labels the ℌ-equivariant filtered physical fields of Parts I–III, including the derivative and stress system there. Use the real orthogonal free on-shell curvature Wick labels, with color metric and g normalized by the same conventions, as the basis for the continuum perturbative prescriptions (including the unit). All arities and grade filters are taken fixed at a time. The conventional scheme used is separated-position renormalization, defined via lattice perturbation theory (LPT) on the gauge-invariant operators: take Wilson bare lattice diagrams (including Haar Jacobian, and the gauge-rule Jacobian if changing gauge as specified in Section 56), with zero-mode and IR regulator the large even inversion-quotient tori there. Initialize invariant built operators as top Wick-jet-subtracted curvature stencils, include filtration triangular field renormalizations preserving the unit, reflection conventions and ℌ, and choose them by the fixed physical-position correlation conditions of (58.7) at the renormalization length. Use the fixed position coupling diagnostic of Section 60, a smooth invariant moment renormalization condition at that same length with the continuum unit-tangent normalization computed in Section 54. For precision on the ingredients: keep the determinant of gauge fixing of Section 56 (tree convention on the inversion lattice, or the equivalent linear Feynman gauge there with constant-site adjustment), the common denominator before coefficient reading, one independent Haar measure per inversion orbit, the center and IR period and top mesh sequences of Section 60, and the exact bare stencils and weights stated in

Theorem 58.1. These instructions concern formal coefficients at the flat saddle (including any finite, not growing, order of loops taken via those Gaussian diagrams). Take the limits order by order only after imposing the position prescriptions and expressing in this same position coupling; on the result take also the mass-independent field scheme adjustment N(g) computed in Section 61. The formal predictions so obtained are tested on smooth profiles with compact separated supports in physical units of the renormalization length; power-sized enlargements and changes of the latter length are only used with the costs specified in the proofs. For Wilson coefficients in this scheme use also the infrared-separated prescription on those diagrams (far exterior probes, (61.10)), with the stated limits and normalization conditions.

In particular the specifications use no variable-block filters to define the predictions. We write Ǧ(g), Č^{X}(g; Ψ) for their correlation and separated-profile Wilson series (the latter on inner shape Ψ), and β_{X}(g), b̌(g) for their coupling and finite-weight field scale generators.

Theorem 71.1 (UV comparison in a position scheme). (1) These perturbative prescriptions converge to each fixed order on the separated Euclidean tests. In particular the prescription for Wilson coefficients gives a PT OPE on those tests, with the power-log dilation law (61.11) and tested PT correlation errors of order r^{h+1−n} times powers of 1 + | log r| when truncating at output h with total input engineering weight n. The running convention gives β_{X}(g) = −11C_{A}g^{3}/(48π^{2}) + O(g^{4}), b̌(g) = O(g^{2}), with b̌ grade preserving. All coefficients at these horizons are defined by the diagram prescription, the specified finite field, normalization and flow operations and limits, not using the actual separated Wilson correlation kernels.

This proves in particular the coefficient assertions of the lemma on the strengthened schedule; coupling ratios over a comparison window also use only polynomial costs by the same fixed-order counting. The order-two coefficient of (59.7) in ratio convention is the one from the stationary-plusfirst-loop recursion: both procedures use the same near-identity conditional Gaussian and area and Haar conventions. Cubic and quartic classical orders come from stationary tree terms, the order-two-in-coupling vacuum quadratic includes the Hessian determinant and relative Haar jets as in the ideal Gaussian identity in Section 14.1 and the one-loop calculation of Theorem 9.1 in Section 9.6.

Proposition 59.2, with the free projection identities of Section 52. The contraction and inverse-string argument applies as follows: unchanged coupling and slot/rank deterministic transmission on a π-null formal packet can test any field-link polynomial list and test-address polynomial of joint weight ≤ h, with output costs in only the strictly lower coupling inputs. Use invariance as a series, so its gauge-gradient test and the replacement from A_{tr} to A_{0} can themselves spend strictly lower coupling inputs; at degree zero they are exact horizontal identities. The polynomial-link claim follows by the radial plus gradient decomposition in the lemma (line integration is triangular invertible and transports polynomial gradients to lattice gradients); remaining address and position factors in those coefficient tests cost the finite stipulated moments, so the identities tested first at finite support extend also on these polynomials. Joint Taylor then gains L^{−h−1} from A_{0} and address remainders on lengths below L, and charges the larger lengths directly to the same input moment as in that proof.

For example each own-horizon leading top pivot column is identical under the two step procedures there, since it is at maximal weight for the weight-raising free Wick matrix inverse and has pure field address after using the top Wick-to-jet section.

Consequently its all-separated curvature correlations have precisely the free leading values to power accuracy including on diagnostic tests whose geometries have the stipulated slow growth. The orbifold adjustment includes the scaled image line with distinct very far center and changes those values by negligible period cost. Applying (56.15) therefore checks this leading result also for the bulk measuring coefficients with the required soft and UV lengths. A square left rank test for a single higher-horizon realization can equivalently use Theorem 52.1 on the same quadratic inputs; alternatively for identifying fields it suffices to use only own-horizon pivots and read mixed-alphabet columns on that Gram as in (61.5). Null columns and the physical basis We use Theorem 58.1 to decompose the bare columns while their finite-regulator errors are still present. At fixed regulator the null columns constructed there have a top representation with exactly zero separated integrated readings at every coefficient order—either a lattice equation by invariant Haar integration (also on the quotient since the forces act along free link orbits away from the inversion sites), or exact address-plus-link summation by parts. Their compensated transmissions via (57.4) have top Wick jets through the needed horizon furnishing the full on-shell and derivative-test kernel including power-suppressed errors.

The null and pivot columns together give the square identification (58.4) and (58.5). The unretuned bare components can carry inverse powers of the spacing. We therefore apply the continuum Gram tests only after this decomposition, retaining the error multiplied by each such power. For instance in (58.8), reannouncing at a common larger horizon costs ϵ^{h−n} on the raw data, so the small residual multiplies that factor as estimated there; upon block upper triangular factor removal those horizon costs telescope and one compares bounded transformed arrays. In comparing instead two procedures’ matched columns at a reference length, the inductive lower-weight absorption at (58.6) only ever tests each dangerous power-growing lower output against already bounded lower columns at the operative order.

Nonsingularity requires the signed continuum comparison to agree with the triangle calculation. The harmonic Taylor subtraction and the lattice equation used around (53.16) act on a finite-dimensional local test. Their sign can therefore be checked at this order without assuming a quantum action principle at all loop orders. The lattice shell powers at (53.9) indeed gain at least the scaled shell radius after subtracting through the mark’s weight; an open Taylor remainder in a potential leg suffices even if attaching through a curl on that leg by using one more difference in its remainder bound. The only large remaining local differences are the (53.17) terms on invariant on-shell polynomial inputs, and these are retained on the lattice stencils (53.18) with errors multi-plied by O(a^{n+1−n′}), then detected on free tests with a bounded inverse on the variations off the infinitesimal kernel as in the proof of Theorem 53.1.

For example the two-gradient contraction in (54.6) over w uses a symmetric tensor after integration, so only the symmetric part of the triple antisymmetric-matrix product contributes, giving the epsilon contraction times D_{0}(x−y) as stated there, with the nonzero far limit. Restoring the distributional single-line integrals in that calculation uses clearance of every other mark and vanishing of the multiplied coefficient to order at least one at any degree-four singular line, so doesn’t invoke a contact prescription on intersecting singular supports. This confirms f′_{L}(0) = 1 in the continuum positioning proof. The fixed-scale rates then needed at every order follow from the diagram-limit calculations (including (59.3)–(59.10)), not from a further continuum perturbation theorem.

The continuous scale comparison and beta and field generators of Sections 60,61,65 now follow. For the beta calculation keep the neighboring-mesh resets from the same lattice regulator between procedures before changing the position coupling as at (60.4); the order from the logarithmic kinetic is truly common and the frame orientations solving the finite position conditions are unique on both sides.

In particular the absence of quadratic nonlinear coefficient at a fixed auxiliary ratio follows first from this neighbor comparison with f_{L} tangent one and no quadratic term in the adjacent step, before invoking the additive generator property; with this zero the cubic coefficient is additive in the logarithm, determining the stated −b_{0} by the same comparison for arbitrarily large admissible constant factors. To infer b̌ = O(g^{2}) use specifically the first-order continuum test before (65.1) (all required arities there can be taken as finite enlarged lists as just checked): its resonant degree at a one-cubic insertion with two legs to a mark would require a remaining external harmonic divergence-free vector jet of total spin at least 3+t_{1}+t_{2} if those slots have derivative orders t_{1}, t_{2}, impossible on the two antisymmetric tensor slots even after their derivatives. When one leg attaches to the mark, the differentiated fundamental solution has a homogeneous distributional extension. Its resonant moment under dilation of the Taylor cutoff is therefore zero. Additional common-degree finite local fields from the continuum subtraction or Gram calibration have no such scaling moment either.

In particular this claim about the formal generator doesn’t assume the later extraction of the actual rotation representation on the continuum data. (c) Positive-output coefficients. Even with all exterior separations fixed in physical units, scalar diagrams alone do not distinguish the positive-weight outputs. For these coefficients we use the far probes and the mass-independent triangular adjustment in Section 61. No nested fusion is needed at this stage.

Because the generator preserves the grade, inverting the far pair matrix costs only CT^{h}(1+log T)^{C} even at positive orders.

Proposition 67.2. Use its choice of point detectors on this extraction. The real bounds on compact sets are uniform in the characters by (50.2); the reflected correlation bounds used for analytic continuation have the same uniformity by Section 44. The proposition thus applies on separated compact sets to each correlation and each output coordinate, with any fixed number of shape derivatives. Subtract through order N+1 and bound the order-(N+1) coefficient on a finite cover of the compact set to get the stated O(|t|^{N+1}) remainder through order N. Multilinearity on the finite input spaces extends the bounds on basis words to arbitrary fields with the product of their norms. Summation over output coordinates gives the bound for the whole field in (71.1). This proves item 2. □

Corollary 71.2 (Short-distance agreement of vacuum phases). In the measured fields of Theorem 71.1, fix input horizons, a compact set K of separated shapes, a derivative order j, and 0 < γ < 4. At all sufficiently small r, uniformly in the center,

```text
sup_{χ,χ′, x∈K}‖D_{x}^{j}(G_{r,χ} − G_{r,χ′})(x; v)‖ ≤ r^{γ} ∏_{i} ‖v_{i}‖_{1}.
```

Proposition 71.3 (Determination from two separated correlation measurements). Fix an output horizon h, the input grades, a compact set of separated inner shapes, and q ≥ 0. Use the scalar position calibration of Section 65 with its adjustment N, the common detector representative of Section 50, and the finite schedule demands of Lemma 88.1 and Section 77. At every sufficiently small length r, the field on the left of (65.9) differs from the degree-q polynomial of Č_{≤h}^{X} in g = g^{ex}(1/r) by O(g^{q+1}). The estimate holds in the whole output space, on smooth inner profiles, and in every fixed shape derivative for the representative of Proposition 67.2.

A further choice of rotation convention uses the change of basis in Section 65. Apply its numerical matrices on all inputs and the inverse on the output, and make the corresponding formal change in the diagram coefficient. These matrices have the indicated series with bounded leading inverses, and the formal change respects each engineering grade. The estimate thus holds also in these coordinates on transforming both sides.

### 72. Local bounds for smoothed field insertions

[November, p. 609](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=609)

The stronger nested-product estimates require control of complete field insertions over short stretches of the RG evolution. We establish a local bound here, after fixing the position-scheme frames and before using those estimates in the OPE. The same lemma will control the real-time continuation in Section 91.

Use the reflection Hilbert spaces of Parts I–III, in any selected character phase or in the constructed unselected hierarchy with its continuum Poincaré and ordered-boundary data. The slab insertions 𝖨_{A} and their centered versions 𝖨_{A}^{∘} are those of Section 42. The proof uses the exact Wilson and position-comparison estimates at finite scale, which give sharper costs than the general continuum cell bound alone.

Lemma 72.1 (Smoothed short slab). Use a sufficiently fine measuring mesh m and the position fields Ȟ_{1/a_{m}} at that scale, through any fixed horizon with unit-bounded frame coefficients. Use also a smooth spacetime profile ϕ supported in a sufficiently small fixed neighborhood of the origin in scale-m coordinates, say the interior of the side-1/4 cube centered there. Then

```text
(72.1)           ‖∫ dw ϕ(w)𝖨_{Ȟ_{1/a_{m}}(v)(a_{m}e_{4}+a_{m}w)}(2a_{m})‖ ≤ C(1 + log(a_{m}^{−1}))^{C}‖ϕ‖_{C^{D}}
```

with some fixed C, D on this list. Constants may include the list throughout. They are also uniform over character phases. In particular for the same list

```text
(72.2)                        ‖𝖨_{Ȟ_{1/a_{m}}(v)}^{∘}(2a_{m})‖ ≤ C(1 + log(a_{m}^{−1}))^{C}.
```

Proof. The general cell estimate would incur the ϵ loss in 23.2 even at the scale of the insertion.

Use the joint spectral measure in scaled variables q = r(H, 𝐏̃). On any bounded spectral windows on the left and right the resulting operator S in (72.1) equals K_{r} = E_{r−a}K_{a}E_{r−a} with two-spectralvariable multiplier

```text
b(q, q′) = (∫ f_{t}(y)e^{(q′_{0}−q_{0})y}dy) ∏_{b} f̂_{s}(q_{b} − q′_{b}).
```

On a bounded window these smooth multipliers act by left and right spectral integration. For example, extend them smoothly with compact support and integrate the left and right unitaries against their absolutely integrable Fourier transform. The product formula for such operations follows by composition of those unitaries and convolution, and agrees also with the w-integral formula above on the indicated windows by separable approximation or the same Fourier representation. In more detail one can approximate any bounded-box smooth factor here uniformly with all stipulated derivatives on a slightly larger box by finite separated Fourier sums after that cutoff, giving operator convergence of these cut-off-window multiplications. Independence from choice of extension on a spectral window follows also by inserting smooth one-variable cutoffs on each of its sides identically one on the window and supported where the two extensions agree.

### 73. Finite nested operator products and their position-scheme comparison

[November, p. 615](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=615)

J. Holland and S. Hollands proved associativity of the OPE in perturbative Euclidean scalar field theory by comparing a direct expansion with successive expansions of nested clusters [43]. We prove uniform OPE estimates on degenerating multicluster geometries, with any fixed finite intermediate horizons, and then compare the finite nested expression with conventional perturbation theory. The estimates retain the next-engineering-order accuracy, up to anomalous losses, at each replacement. We use the results of Sections 68, 61, 71, and 10–47. An internal match and the final output estimate can occur in the same source calculation. We therefore keep a common blocking origin throughout each simultaneous comparison.

Theorem 73.1 (Uniform finite nesting). One can make the same smooth detector convention satisfy, on the same Wilson constructions and character-phase scope as in Theorem 71.1, also the following assertions. For every fixed request as above and loss ϵ > 0, uniformly for all sufficiently small R and all ratios in the indicated range and positions in the stated geometry:

```text
(73.1)                      |C^{j}[R](x_{1}⋅ ⋅ ⋅ x_{n}; x_{0})| ≤ CR^{d_{j}−σ−ϵ} ∏_{v≠o} q_{v}^{−σ_{v}−ϵ},
(73.2)          |⟨E_{1}[Y − ∑_{d_{j}≤D} C^{j}[R]O_{j}(x_{0})] E_{2}⟩| ≤ C_{E,D}R^{D+1−σ−ϵ} ∏_{v≠o} q_{v}^{−σ_{v}−ϵ},
(73.3)                           |C^{j}[R] − Nest^{j} | ≤ CR^{d_{j}−σ−ϵ} ∏_{v≠o} q_{v}^{−σ_{v}−ϵ}∑_{v≠o} q_{v}^{D_{v}+1}.
```

Here leaf labels are suppressed on the shorthand C^{j}[R], Y denotes the actual raw separated product of those leaf fields, the products and sums in v are over nonroot internal vertices, and the E_{i} exteriors in the Euclidean tested correlation are on fixed separated compact geometry for this use, with all their tested labels and arities fixed. One can of course integrate also against bounded-mass exterior, center and vertex shape profiles respecting the stated domains and geometric separation. No horizon output is required from the root in (73.2) beyond the indicated fixed D. Constants may depend on all the fixed finite families including the tree, D_{v} and relative compact sets and clearances. These statements include on ordinary separated compact shapes the same coefficient convention as used also for the all-order asymptotic-freedom predictions, and one may meet also the schedule requests of Proposition 67.2 for that use.

The ground-algebra estimate. With restoration of omitted equation terms justified on the base law, (22.15) on the replicated geometry implies therefore for the limiting hierarchy

```text
(73.6)                 ‖M_{(Z−V_{h}(x_{∗}))E}‖ ≤ C_{E}bE(r)r^{h+η},  V_{h} = lim a_{k_{v}}^{h}P_{h}^{N},
```

for any stipulated small fixed 0 < η < γ (increasing E(r) if needed). Here V_{h} denotes a physical field vector placed then at x_{∗} on taking a sublimit of the bounded, at fixed data, reference coordinates; Z denotes the continuum cluster expression corresponding to the same normalized product. This use is for fixed generic exterior words in the finite comparison or on compact generic requests under the same clearances, and for any fixed number of copies then brought to infinity, exactly as at Theorem 68.1. Recall the argument: the denominator cost in the reflection-cell bound is only a fixed exponential in stop-site count per fixed-layout cell after the replication root, uniform in the admitted periods; restore the a_{k_{v}}^{h} factor and the discrepancy gain in (73.5), use other-slot site-cell estimates and take the ordered mesh and period limits on the actual correlations and bounded reference data. Full copy estimates, with any fixed additionally tested slots, persist under displacing cells to infinity in time and other coordinates with every component distinct and even cell-index counts, keeping all strict seams and generic pair offsets. They thus imply the ground algebra norm bound by the higher-moment and faithfulness argument in Section 68. Although V_{h} can depend on the finite seam/detector/exterior request and its sublimit, it is the same vector in all simultaneously compared tests, and in all large-copy limits and phases at those requests; generic point and continuum passages require only the same sublimit of those fixed reference coordinates, not a fresh coefficient identification on each copy test.

Corollary 73.2 (Power bounds on separated subtrees). In (73.1)–(73.3) one may allow 0 < q_{v} ≤ 1 under the following separation condition. All leaf positions and internal centers below v lie within Ms_{v} of x_{v}, and every position or center in one child subtree is at distance at least ηs_{v} from every position or center in a different child subtree. Here M < ∞ and η > 0 are fixed. Vertices with one child or no leaves are allowed. In (73.2) it suffices that the exterior points be at least δ > 0 from one another and from all the leaf positions and internal centers. The constant and the upper threshold for R are uniform in the exterior positions and in the vacuum character. For a single cluster this gives the ordinary OPE remainder with only a lower clearance from its center and between the exterior points: for MR < δ/2 its leaf positions then have at least half the prescribed clearance.

Proof. First keep the small ratios of Theorem 73.1 and remove the upper bound on exterior distances.

### 74. A two-field contact extension in the position comparison

[November, p. 628](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=628)

Brunetti and Fredenhagen showed how Taylor subtraction extends a distribution of finite scaling degree across a collision and identified the freedom to add derivatives of delta functions [44]. We use this subtraction in each singular output channel of the two-field OPE to define a Euclidean prescription and compare it with perturbation theory. The estimates are uniform when the normal test crosses the entire collision at the measurement scale. Power divergences and contact terms that mix different fields enter when the test reaches the collision. Analytic continuation of the separated kernel error alone would not control these terms. We use the scale-generator and position agreement of Section 71, Proposition 67.2, and (65.8), together with the exact OPE and detector construction of Theorem 73.1, under their stated hypotheses. The multiple-collision extension is constructed in Section 76 and compared with PT in Section 90.

Theorem 73.1. Define

```text
(74.2)                               C_{ij}^{[s]}[s](ϕ) = Q_{s}(P^{[s]}[ϕ_{s}])
```

in those coordinates (equivalently project to any stipulated finite output horizon afterwards). Thus no new high-horizon scheme is chosen on the truncated coefficients. The same formulas permit physical center smearing, and compact unscaled normal tests first, with the same detector and scale qualifications if applying Q_{s}. Here is the PT answer in position renormalization. Through the chosen finite horizons, take the two-field PT Wilson functions of Section 61 (including point kernels as subsequently obtained, using exact weight labels in the canonical, orthogonally aligned mass-independent X scheme). At renormalization length one in scaled coordinates z = y/s, coupling g = g^{ex}(1/s), use precisely (61.11) on z = λẑ where λ = |z| > 0 and ẑ is a unit direction, positioning the two input slots on opposite sides of the center at distance |z|/2. Call the resulting formal coefficient in exact weight w on exact-weight inputs of total weight N by U^{w}(z; g). It has coefficientwise bounds

```text
(74.3)                   C_{j}λ^{w−N}(1 + | log λ|)^{D_{j}}     on [g^{j}]  (0 < λ ≤ C)
```

uniformly in \widehat{z,} by the formal scale and point-comparison properties already proved. Use for its PT contact prescription simply

```text
(74.4)                     U_{ext}^{w}[ϕ; g] = ∫ d^{4}z U^{w}(z; g)(1 − T_{N−4−w}^{1})ϕ(z)
```

taken order by order. This is a position-scheme extension by momentum-moment normalization (Taylor-jet subtraction in the position test with the same radial cutoff), not a claimed equivalence of its contact terms to any other scheme.

Theorem 74.1. Equation (74.1) defines an extension (with any fixed positive clearance for its displayed uses) of normal scaling degree at most n and with only field-local subtractions via the indicated horizons. Here scaling degree refers to the powers on normalized normal-coordinate tests, allowing arbitrary positive losses, with all exterior tests fixed in separated compacts. The extension is compatible with the same exact OPE through all finite output horizons on the scaled tests at s → 0: for any fixed h and ϵ > 0,

```text
(74.5)             |⟨E_{1}(P^{[s]}[ϕ_{s}] − π_{≤h}C_{ij}^{[s]}[s](ϕ)(x)) E_{2}⟩| ≤ Cs^{h+1−n−ϵ}‖ϕ‖_{C^{D}},
```

on the same stated separated exterior and compact normal geometry; in this notation the coefficient vector on the left is inserted at x. Moreover on homogeneous inputs b, c through these same finite horizons in the aligned X frames of Section 71, the two-field coefficient of (74.2) obeys

```text
(74.6)          π_{(w)}Ȟ_{1/s}^{−1}π_{≤h}C^{[s]}[s](ϕ)[Ȟ_{1/s}b, Ȟ_{1/s}c] ∼ U_{ext}^{w}[ϕ; g^{ex}(1/s)]     (w ≤ h)
```

to all orders, with remainder beating every prescribed coupling power after a sufficiently high finite order, uniformly on these tests with fixed sufficiently high test derivative order D depending on the finite field list and needed contact jets, not on the perturbative order. The same PT prescription gives the normalized correlation singularity in scaled integrated tests through all coupling orders, by its weight-zero output. No continuum parameter variation or contact Ward identities are assumed on the resulting distribution.

The deep tail. On the remaining tail λ < g_{s}^{B_{0}}, a comparison at a common coupling is unnecessary.

The two-field argument uses only the one-length scale law and the spherical and frame estimates already established. For multiple collisions we must retain the product of the signed remainder gains in the collapsing normal variables. We must also bound the coupling-order remainders on degenerating shape shells without spending an inverse power of the parent physical length. Sections 75 and 76 supply the former, while Sections 88–90 supply the latter and complete the multiple-contact comparison. A single moving-parent replacement estimate alone would not supply either additional control.

### 75. Offset realization and simultaneous signed replacement

[November, p. 633](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=633)

A cylinder matched at an arbitrary offset of the global hierarchy need not have the coefficients of a cylinder matched with that point as hierarchy origin. We prove that its separated limiting readings nevertheless have a uniform realization in the same filtered physical field space. The finite-cutoff bounds are uniform in the offset, and the identifications hold inside simultaneous products. These facts extend the alignment arguments of (29.1), Theorem 73.1, and Section 29; they supply the signed replacements used in the multiple-contact construction. We keep the continuum and strengthened Wilson hypotheses of Section 73. Let R_{T} denote the torus period.

Proposition 75.1 (Offset realization). Fix any horizon H and a fixed sufficiently deep level m_{∗} at or deeper than its Wilson reference, in an admitted Wilson construction, still using the construction’s own primary stencil, labels, normalization and power-counting. At cutoff N let y_{N} be an arbitrary lattice site. Use the actual hierarchy and for every Wilson reference unit vector v through that horizon take the canonical cylinder P_{N}^{y}(v; x) at x with the following cutoff coefficients: choose them by 22.2 of Parts I–III to have reference coordinate v when using insertion at y_{N} within the actual hierarchy down to m_{∗}, and then keeping them fixed take any literal translate of this cylinder to x. Denote by P_{N}^{0}(w; x) instead the usual origin-tuned primary at horizon H, using the fixed horizon reference m_{H} from Parts I–III (likewise literally translated to any x). We suppress period in both. Let 𝒩_{N,H} denote the finite matched-equation space of 28.2 in this origin reference at m_{H}. Then uniformly along the admitted large cutoffs and periods on the Wilson construction, also with offsets changing arbitrarily, we can decompose the cutoff cylinder exactly as

```text
(75.1)              P_{N}^{y}(v; x) = P_{N}^{0}(w_{N}; x) + 𝒥︁_{N}(x) + (P_{N}^{0}(v_{eq}; x) − 𝒥︁_{N}(x)),
```

where

```text
w_{N} ∈ (𝒩_{N,H})^{⊥},  |w_{N}| ≤ C_{m_{∗}}|v|,     B_{N}(𝒥︁_{N}) ≤ C_{m_{∗}}E_{N}|v|
```

with E_{N} = e^{o(log(1/a_{N}))}, 𝒥_{N} an actual Haar-null cylinder as in 28.2, and P_{N}^{0}(v_{eq}) with v_{eq} ∈ 𝒩_{N,H} its terminal origin match there. In particular every bounded sublimit of such offset-primary data in separated tests identifies with an actual field through H, and the identification works also for each of finitely many such insertions simultaneously in separated correlations (or their symbol M evaluations obtained from those correlations), even for different offsets. More precisely take any converging sublimits of w_{N} at the participating insertions in the available extractions; their usual limiting fields identify every required reading, including the hierarchy point limits on the generic arrays where used. There is also the lower-plane property: bounded vectors in these shifted reference spaces coming from the transport in the same hierarchy of the top space of weights < j, 0 < j ≤ H, as used in Section 68 for the origin column, identify in this way with limiting fields through weight j − 1 only.

Absorb the last term. This proves the asserted uniform estimates. The same argument works from any other fixed-depth origin reference at or deeper than m_{H} by finitely transferring its coordinates with both 22.2 bounds.

Corollary 75.2 (Disjoint simultaneous signed replacement). In a tree geometry as in Theorem 73.1, mark any finite subset 𝒟 of its nonroot internal vertices, assigning to each a fixed nonnegative horizon h_{u}. Recursively feed each such internal cluster not as the complete product of its child inputs, but with (∗∗) (1 − Q_{h_{u}})(product of its child inputs) into the parent, placing every projected output at the indicated x_{u}. Here Q_{h_{u}} denotes the fixed projection onto that horizon, not the scale-dependent coefficient choice. Other internal vertices feed the product of their child inputs (with all prior operations already applied). Use the coefficient readout π_{j}Q_{R} of the resulting root product with these signed insertions, where the root projection is the usual length-dependent one. Then for a fixed η > 0 sufficiently small (one may take any fixed sufficiently small fraction of the Wilson matching gain for the given finite geometry) one has

```text
|π_{j}Q_{R}(resulting product)| ≤ CE_{T}R^{d_{j}−σ} ∏_{v≠o} q_{v}^{−σ_{v}} ∏_{u∈𝒟} q_{u}^{h_{u}+η},
```

with the scope and arbitrary small power-loss meaning of E_{T} as in Theorem 73.1, and including all the finite-list and support and detector gate choices therein. The analogous tested physical hierarchy bound without taking Q_{R} and in its place applying a fixed separated exterior test costs the same bound with d_{j} = 0. If using also a fixed 1 − Q_{h_{o}} subtraction at the root, the latter tested bound costs instead R^{h_{o}+η} times that same expression with d_{j} = 0 (all exteriors still at fixed physical clearances).

Signed gains and physical projections. If no subtraction is requested at u, continue with the horizon-zero cost as in that proof. If (∗∗) is requested, match this normalized subtree product on its actual offset first through h_{u}, choosing also every subsequent fixed detector list needed for the physical identifications in this finite test, including that for Q_{h_{u}}. Continue with the actual signed difference from that match at its announced horizon h_{u} exactly as in the proof of Theorem 73.1, including the physical a_{k_{u}}^{h_{u}} factor. The budget restored for use at the parent thus brings in addition to the product and permitted subpower costs

```text
(a_{k_{u}}/a_{k_{p(u)}})^{h_{u}+γ} ≤ E(s_{p(u)})q_{u}^{h_{u}+η},
```

as needed, where we can still take η < γ. If the formula is used at the root now with a fixed exterior only, the corresponding cost is E(R)R^{h_{o}+η}. On taking continuum readings, this leaves also the difference between the matched physical vector V_{h_{u}} at x_{u} and Q_{h_{u}} of the same normalized subtree. But the residual estimate of that match against the fixed detectors and its field identification show that this whole field-vector difference, in every component through h_{u}, costs at most

```text
CbE(s_{u})s_{u}^{h_{u}+η}
```

for the normalized product budget b just used at that step. Include these physical field pieces as the remaining branches to be propagated in other continuum readings (or use their literal cutoff primary choices and passage through the same program at their assigned offsets, with the same limiting identification on any simultaneous lists). Their degree w ≤ h_{u} costs the parent engineering factor a_{k_{p(u)}}^{−w} at its next test or capture, also meeting the displayed ratio gain and allowed envelopes. All of these continuum field uses require no further pre-limit field equality at those coefficients, just their identification on separated readings at those fixed lengths: in a given comparison sublimit with every required reference coordinate inserted as an additional bounded sequence for that comparison, every product position of distinct children remains separated. Proposition 75.1 therefore passes simultaneously also on this whole finite assembly with all stipulated exterior and detector tests. If there are several nested matches, one may insert their limiting scalar coefficients successively on branches using literal physical primaries on that same subextraction, running those separate terms’ cutoff programs after those coefficients have been set; equivalently take sublimits recursively on the finite additional requests. The fields assigned by Q_{h_{u}} of course remain the same independent of those sublimits. All estimates are homogeneous in the given budgets and tolerate summing those finitely many alternatives; this reasoning doesn’t replace a small discrepancy before deriving its actual source gain with a fit on a new detector request.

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

R remains the top collapsing radius throughout this section. In particular all these levels fit, even their physical overshoot in (77.2) doesn’t use a macroscopic collar, and all capture levels are at least any fixed seam-preserving stop and horizon reference in use.

The simultaneous source sweep. With the columns prepared at their actual offsets, propagate them together on the complete regular and gas polynomials as in Theorem 73.1 and Corollary 75.2, with their same handling of conflicts and simultaneous matches. Use the Ξ preparations just obtained instead of preparing the normalized leaves from the fixed-k_{0} 29.1 columns. Use these new columns at the actual offsets of all those leaves (including any finite alternatives within each region), literally calibrated on the same hierarchy through the needed k_{v}; relative factor and sublimit choices can be performed again on the finer steps for these representatives. In particular they can be chosen after taking a subsequence and identifying the offset Ξ field basis in the limit, then going back to that subsequence with the same fixed bounded combination coefficients. They need only realize the desired inputs in the limiting hierarchy, not as exact cutoff identities at every site. On larger arrays mirror exactly those choices through the site seams, not choosing a different basis on each copy. Equivalence of fields after limiting is used first on exact hierarchies at each strict positive configuration (all radii and ratios being used are still fixed), together also in higher-moment tests with any finitely many such corrected inputs. This is enough for subsequently taking copy or spatial limits and for all the coefficient and compressed readings here.

Theorem 77.1. The raw root estimate uses L_{d_{j}} directly; the root spectator error uses H = D + 1 and the discarded L_{H} term without a parent preparation cost. This proves all three bounds for the same fixed functions of positions and center, regardless of the allowed ratios. Equation (50.7) also identifies the low rows with those used for the single-cluster perturbative comparison, before any tests or shape derivatives on these domains.

This explains that independence of the log-budget exponents. Thus use stage thresholds including enough further comparisons for every finite request as the stage increases, precisely in the stage ordering and parent-vs-child convention of Theorem 73.1. Slowing that convention even further to absorb all these constants in logs still proves the same conclusions with the active Q_{s} readings. Tail thresholds in the theorem may as usual depend on each finite request. This proves all the improved assertions through Corollary 75.2.

These logarithmic bounds are the exact OPE and correlation estimates used in the multiple-contact PT comparison of Section 90. That comparison also requires the longer-interval and shrinking-separation estimates proved next.

## V. Comparison with conventional perturbation theory

### 78. Overview of Part V

[November, p. 655](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=655)

Part IV fixes the perturbative coupling and field normalizations by prescribing correlations at separated points. This choice lets us compare perturbation theory directly with the Wilson construction. For comparison with conventional Yang–Mills calculations, we need to express the same predictions in a scheme defined by subtraction of ultraviolet divergences.

We fix the continuum reference for each gauge group before choosing a Wilson lattice family or an infinite-volume subsequence. Its correlation coefficients are the renormalized continuum graph sums. Its ordinary OPE is determined by inserting the fused field in those same correlations with arbitrary separated exterior fields.

After a finite change of coupling and field basis, the perturbative expansions of the separated correlations and OPE coefficients agree with those computed in the modified minimal subtraction scheme, denoted \overline{MS}. By comparing lattice diagrams with their dimensionally regularized continuum counterparts, we show that local counterterms compatible with gauge symmetry account for their short-distance differences. Once we remove the infrared regulators on both sides, the position conditions determine the finite change. We then follow the comparison through collisions and into real time, where the spectral distribution of the stress trace tests whether the constructed theory admits the free-field realizations specified below.

There remains a finite freedom in the coupling and the physical fields. We use the same position measurements as in Part IV. At every order we first normalize the fields, then read the coupling from the connected three-point function of the prescribed cubic self-dual and two quadratic anti-self-dual curvature insertions. Its signed tree coefficient fixes the normalization of the coupling.

The Wilson perturbative prescription poses a different infrared question. Its finite-volume inversion quotient introduces image terms in the kernels and has fixed points about which separate estimates are needed. Section 86 controls these terms as the period grows, with the quotient pairing correctly normalized and the residual constant ghost modes accounted for. The same estimates allow the auxiliary changes that implement the counterterms to be followed through this limit.

We can identify the OPE coefficients by coupling their output field to separated exterior insertions.

On each selected continuum refinement the same measured fields enter the correlation and the OPE. At length s the coupling is t = g^{ex}(1/s). For a product, we sum its physical output channels through the chosen dimension and express that field in the very frame used on the inputs. Part IV controls these measurements as s → 0. Substituting the finite conversion gives the \overline{MS} expansions of both, with an inverse field conversion on the fused output. Matching conventional perturbation theory After the conversion (f, Z), the separated correlations and finite-horizon OPE coefficients of the constructed theory have the physical \overline{MS} expansion to every fixed perturbative order. Theorem 87.1 gives this comparison in the unselected hierarchy and every character phase, with the exact OPE remainder bounds of Part IV retained.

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

Thus one can also take the output of the UV comparison in Theorem 71.1 in this minimal, gauge-invariant, lattice PT scheme. To implement the prescription to an additional loop order one need only determine the next divergent polynomials using lattice perturbation graphs (or the equivalent finite-order RG calculations above), with no interaction data from the continuum physical fields; the constant conversions on the diagram outputs may also be read just with the position conditions and 𝒯 , including the mass-independent/rotation adjustment. The subtraction rule therefore specifies the perturbative predictions from the lattice diagrams without requiring an exact nonlinear lattice

Proposition 79.2. In the scheme of Proposition 79.1 the trace (with the signs of (65.10)–(66.2)) on the separated invariant operators is precisely

```text
(79.10)            𝒯︁_{aa} = (2 β_{lm}(λ))/λ S^{lm}     (summed trace, to all formal orders).
```

Here S^{lm} denotes the operator at this subtraction length, i.e. after finite alignment with the position scheme its identification is V_{S}(λ)S at position coupling γ(λ). Equivalently 4d(γ(λ))/V_{S}(λ) = 2 β_{lm}(λ)/λ. Additionally the divergent logarithmic factor 𝒵_{SS} in the action-density subtraction of (79.1) (diagonal entry of 𝒵_{44}) is given by

```text
(79.11)                             𝒵_{SS}(u, λ) = (λ ∂_{λ}𝒵_{g}(u, λ))/(𝒵_{g}(u, λ)).
```

These are within the LPT convention of this manuscript. (79.10) gives also the corresponding Wick-continued Minkowski trace in the prescription of Section 46.7.

The proof requires an integrated variational identity at every fixed order. We establish the inner- and outer-region estimates explicitly, so the dilation argument does not assume a separate gauge-fixed infrared matching theorem or unspecified contact subtractions.

Lemma 79.3. Let ℐ_{S}(R, σ) use the compactly enclosed and endpoint-disjoint insertion conventions of (66.2) with physical clearance σ from each mark position and exterior cutoff scale R, now on the unconnected array with S in the G scheme. Then

```text
(79.17)               lim_{R→∞, σ↓0} lim sup_{n→∞} |Π(g)ℐ_{S}(R, σ)G(g) − Π_{N}(g)ℐ_{S_{∗}}^{all}G_{N}(g)| = 0
```

through every formal order (one can take the collars on any convenient dyadic sequences).

Lemma 56.2’s unweighted estimate and apply the bounded-size terminal Gaussian evaluation. This works at fixed x_{∘}, before any period averaging. Thus the needed pairing is the original array tested with the same center integral but now also this slowly varying factor. Its regulator correlation at fixed x_{∘} may be replaced at vanishing cost by a periodic-in-center bulk expression of period length t_{s} ≍ T_{max}^{1/2} in each physical axis: just use (79.20) through the step whose spacing is t_{s}, take the scalar coefficient of the result there, and omit the later nonconstant transmissions and terminal evaluation effects, which cost at most Cℒ^{C}t_{s}^{−γ} (use the same nonconstant bounds quoted before (79.20) there and continue with Lemma 56.2). This use at fixed center agrees with Theorem 56.3’s proof before its period averaging: translating the center by a whole t_{s} cell leaves that cover scalar unchanged because every top summation and conditional hierarchy through that step respects the translated cells. The resulting center function costs at most polynomial in ℒ uniformly even on the positions within those cells. Average it against the center weights used for G_{N} and the slowly varying Q. In each t_{s} cell in the center integration patch the variation of Q costs at most Cℒ^{C}t_{s}/T_{max}, and the window weight itself varies also with relative rescaled cost Ct_{s}/P (with the smooth compact center windows we can simply sum over these cells using the full rescaled-volume factors). Thus the weighted integration differs from integration of Q against just those center weights, times the single periodic bulk array cell average, by

```text
Cℒ︁^{C}(t_{s}/T_{max} + t_{s}/P)
```

in addition to the preceding stopping errors. The ordinary unweighted G_{N} array already agrees with that same cell average up to Cℒ^{C}(t_{s}^{−γ} + t_{s}/P + P^{−ζ′}). Hence the projected weighted array is negligible, since Π_{N} kills G_{N} itself exactly. This proves the claim about the disconnected compensation, without assuming pointwise convergence of an unsmeared tadpole uniformly on the large torus. The factors 1/2 from the full integrals and their inversion pieces don’t affect any of these estimates.

Use in the OPE comparisons. The finite conversion also applies to the nested-product test in Theorem 73.1. This test can also use the mass-independent lattice minimal scheme of Proposition 79.1 with its stated finite conversion, restoring the exact same frames on the physical comparison. For the two-field contact prescription of Theorem 74.1, One can alternatively start on the lattice minimal scheme of Proposition 79.1 for the separated kernels and use its stipulated finite reexpression before this contact prescription. The subtraction rule for contact distributions is still the position-space rule specified there.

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

This tensor calculus lets us perform dimensional integration while keeping the evanescent indices open. It requires no identity that counts tensor components at noninteger dimension.

Lemma 82.1 (Packet rules). Use complex D on a compact set (and a finite list of external indices and arities). The packet bounds are stable under each fixed finite number of the following operations, with possibly new constants and degree bounds: (1) multiplication, index pairing (use D traces), fixed real bounded linear changes of momentum arguments, and multiplication by a polynomial of fixed bounded degree and coefficients;

Theorem 82.3 (Local \overline{MS} in the presence of the Wilsonian IR cutoff). For the interaction in (81.2), include also any linear source couplings to D-tensor polynomial densities in F, brackets, and covariant derivatives, G-invariant and homogeneous as above, with coefficients chosen constant (independent of D in the tensor presentation). There are unique pure pole local exponent counterterms at each positive loop order, through any source horizon (one can keep only terms through a given number of copies of the sources), of the same integer engineering homogeneity as the inputs with the corresponding displayed variables, making W(P_{0,ρ}) finite at every ρ. Here use no pure power mass terms or lower dimensional terms with compensating μ; the counterterms in this statement are dimensionless constants times polynomials with the required degree of derivatives, and are independent of ρ and μ. Up to the common dropped unmarked vacuum scalar, no other subtractions are needed for this finiteness. Moreover: (1) the results are holomorphic packets, at ϵ = 0 finite sums of ρ^{−E}(log(μρ))^{j}F(ρp);

(2) these counterterms satisfy the local classical master equation in the dimensionally continued tensor algebra at zero and one source degree, when added to the classical exponent at those degrees; the corresponding four-dimensional results with the same source degrees therefore satisfy the scale ρ QME;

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

Fröb, Holland and Hollands proved all-order ultraviolet and infrared bounds and Ward identities for perturbative Euclidean Yang–Mills correlations with gauge-invariant composite insertions [42]. Here we remove the infrared cutoff on separated tests after dimensional pole subtraction. This statement about formal correlations is the same in every character phase. For the continuum \overline{MS} target, take the standard Euclidean propagators in Landau gauge and the vertex, source and subtraction conventions of Section 82 (with the minimal antifield notation through renormalization, i.e. K at a ghost vertex means −dc̄ when doing the Wick pairings, and ghost-source vertices for which no pairing can be made simply have zero vacuum contribution). We may perform the ultraviolet calculation and pole subtraction with a common infrared cutoff on the propagators, replacing each P by P_{0,ρ} before subtraction. We then specialize at ϵ = 0 and send ρ to infinity. Thus this use of dimensional regularization doesn’t use analytic continuation to specify arbitrary possible IR subtractions too. This is particularly useful for stating the scheme at separated positions (without defining untested functions at every configuration of exceptional momenta); no IR-local or momentum delta terms are to be added to the resulting amplitudes. All lengths and filters in the IR treatment can of course be taken common to the fixed diagrams; Theorem 82.3 shows independence of the UV subtraction from this IR modification. We next show that it indeed gives separated amplitudes with the IR regulator removed, also independent of the choice of M in these auxiliary filters. In particular this target consists purely of dimensionally renormalized continuum Feynman diagrams with the stated choice of ordinary IR limit. The separate equality with the LPT diagrams is not part of its definition.

At order zero in g in the scaled operator convention, these continuum answers are the usual free

Our comparison with \overline{MS} at separated points subtracts the ultraviolet poles with the infrared regulator in place. Conventional dimensional regularization integrates over the full momentum or Schwinger parameter range, separating infrared and ultraviolet contributions when required and allowing scaleless vacuum integrals to be set to zero. For the separated physical correlations considered here, the two orders of limits agree. We may take the full propagator limit in the dimensionally continued Feynman integrals before specializing to four dimensions, without a finite infrared adjustment. We use the Gaussian/Schwinger definition of dimensionally continued integrals, always continuing the short

UV pole counterterms. Computing the pole counterterms themselves, of course, is done with IR and UV distinguished, as in Theorem 82.3, not by subtracting indiscriminately at e.g. zero exterior momenta in an uncut diagram. In particular the convention yields zero for scaleless positive-weight one-point diagrams (also before their pole combination at any fixed order), by (85.5) applied on an appropriate disc; vacuum constants cancel throughout. On using the UV subtractions, specializing and taking the ordinary IR limit commute for these pinned products, by the holomorphic disc bounds and convergence. This additional check concerns the continuum prescription; no exchange of dimensional limits with the lattice extraction or nonperturbative hierarchy is being made.

### 86. Removal of the inversion-quotient regulator

[November, p. 709](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=709)

It remains to remove the inversion quotient used to define lattice perturbation theory. Estimates at nonexceptional momenta on the infinite lattice leave open what happens near the fixed points of an expanding quotient. In a massless theory these contributions require bounds of their own. Fix a, 𝒫 with torus side 𝒫 in physical units (so 𝒫/a an even integer), inversion ϑx = −x. Use spacing and side sequences as in the position scheme of the preceding construction, in particular take log 𝒫 comparable to log^{2}(1/a) with the appropriate divisibilities. All costs depending polynomially on log 𝒫 can be paid by powers of Y (a); a^{−C}𝒫^{−δ} is negligible even against any required fixed power of a. Keep marks in a bounded geometry of diameter at most R and fixed positive clearance among them, translated to distance at least c𝒫 (each of them) from the inversion fixed set 𝔇 (sixteen sites), c > 0 fixed. Thus a mark is also at distance of order 𝒫 from its inversion image. We establish bounds uniformly in these requests for the LPT center placement. Distances on the torus may use Euclidean or ℓ^{1} versions (comparable); on the quotient use the minimum over images, and we also use distance to the fixed set. We continue with Landau/minimal-BV for the formal calculation; its relation to the LPT definition on this regulator will be checked.

Equation (86.3) so far used the transformed exponent including unphysical local terms. We show that for the quotient scalar readings one can use the physical inputs themselves before those canonical transformations, to the required accuracy. Two mechanisms will be useful because the integrated quotient propagator leaves global ghost modes. First combine the unmarked canonical transformations as one linear change (over the formal algebra) on A, c separately with inverse-transpose change on their antifields, plus unmarked constants in the exponent; call the two color intertwiners T_{A}, T_{c} here, with leading term identity. We can move these transformations to the start after all physical-input adjustments, then apply only canonical generators carrying positive source degree: indeed conjugating any of our source generators by these same linear transformations retains its form and costs, and the bracket and BV Laplacian commute with the substitution, so this reordering (discarding vacuum constants) follows directly from (84.2). The resulting source generators have no unmarked component and still have only local stencils, even in this order (higher-source contacts again immaterial). At every intervening state of the source-generator flows the unmarked part is now the final unmarked one, in particular with the bulk and singularity-rooted bounds just proved.

Here rough bounds suffice; in particular the intermediate source shapes need not be individually critically tuned. For each fixed nonempty Z in the separated geometry, the pinned E_{t,Z} through fixed orders, on any nonzero contribution, obeys

```text
(86.5)                                E_{t,Z} ∼_{𝒫︁,z}^{∗} Ca^{−C}𝒫︁^{−α}.
```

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

Equations (87.5)–(87.6) address separated tests first; the continuum \overline{MS} kernels obtained above are smooth there and hence equality with the separated kernels holds equally on their smooth representatives.

Definition of the physical coefficients Here is a precise separated physical \overline{MS} OPE convention. Fix units μ = 1. For homogeneous physical inputs of total weight e and inner positions ry_{i} relative to their center, seek at each perturbative degree coefficient functions on separated shapes, in output weight w of the given physical basis, of the form

```text
r^{w−e}P(log r, y_{i}),
```

with P polynomial in log r of bounded degree at each order and weight. For the ordinary coefficient function on all tuples, put P(log r, y) = 0 whenever y_{i} = y_{j} for some i ≠ j, at every output weight and perturbative order. This convention concerns only point values. Contact distributions on the collision diagonals require their own prescription. On separated shapes the coefficients are continuous and may also be tested against compactly supported smooth profiles. Require that contraction through weight h with arbitrary separated exterior \overline{MS} insertions reproduce the corresponding \overline{MS} product correlation with error, uniformly on each pair of compact separated sets of inner and exterior shapes, at most

```text
Cr^{h+1−e}(1 + | log r|)^{C}
```

on those tests as r → 0. Exterior tests use fixed compactly separated mutual positions and clearance from the center, independent of r. If using smeared common centers one can equivalently pin them by translation invariance and use relative positions and translated tests. As usual the same coefficient functions over all shapes are required (at other μ, use its length units). Thus this prescribes coefficients on the physical classes after DR pole subtraction; it doesn’t ask for unphysical output coefficients before removal of the dimensional regulator. This convention uses the short-distance definition of the OPE itself and not a potentially singular projection at zero momentum with no IR control. Uniqueness and the conversion rule If coefficients exist with this specification, they are unique: at the first differing formal order for any input tuple, their difference through any chosen horizon reads against the free exteriors (lower orders of the coefficients agree, and at this order the remainder still has strictly higher power). Separate the finitely many powers r^{w−e} and their log polynomials successively by asymptotics; every coefficient must test zero on all these free exteriors. Free physical independence, e.g. using the reflected Gram through that finite horizon, kills them. If the shape polynomials were specified on smooth tests the same argument applies on arbitrary such tests. With the perturbative OPE assertions, existence and the numerical transformation rule now follow. In fact take the perturbative Wilson functions (at full relative shapes, i.e. with (61.11) for the Č^{X} when the relative radii are reexpressed); denote them by C_{pert}^{W}(t; r, y). Transform coupling and labels using (87.6). Since Z preserves the grading, the resulting perturbative functions have exactly the same power-log requirements and the indicated exterior estimate (including high horizons) is just the formal estimate on substituting (87.6) in all correlation slots (see Theorem 71.1(1) and Section 61, including its use with multiple separated exteriors and one higher matched output degree to obtain the displayed power). Consequently they meet the independent \overline{MS} prescription, with the rule

```text
(87.8)                     C_{pert}^{m}(f(t); r, y)[Z(t)v_{i}] = Z(t)C_{pert}^{W}(t; r, y)[v_{i}]
```

through each output horizon. At unit relative length the coefficient is the sum over homogeneous output weights through h of these polynomials evaluated at log r = 0. This defines one multilinear field-valued array on all finite weight cutoffs. In particular, a second construction from the same graph correlations and the same exterior characterization gives the identical array, including every positive-weight output. Equations (87.6) and (87.8) therefore identify both operands of the comparison with the independently prescribed continuum reference. Contact terms require the separate prescriptions below.

The reference, the position measurements, and the conversion (f, Z) now depend only on the gauge group and its fixed conventions. The remaining step is to identify which measured correlation and which fused field on the Wilson hierarchy have these expansions.

Theorem 87.1 (Separated Yang–Mills comparison with \overline{MS}). Use the Wilson construction, common strengthened schedule, continuum hierarchy, and measured frames Ȟ_{1/s} of Theorem 71.1, with the representative (65.2). For each strictly increasing sequence of prescribed periods use the common refinement of Proposition 69.1 and the separated representatives of (71.1). Use the physical \overline{MS} prescription of Section 82, its infrared limit from Section 85, and the operator and redundancy conventions of this section. There is one formal coupling conversion f(t) = t + O(t^{2}) and one compatible family of invertible formal field maps Z(t) = I +O(t), given by (87.6), with the following properties. The maps are independent of positions and of the character phase, preserve the unit and the real and signed-axis conventions, and Z preserves each engineering dimension exactly. They apply at every fixed perturbative order, finite input list, and finite output horizon.

Proof. The master equation and local counterterm construction give Theorem 84.1. The continuum infrared estimate (85.3), the quotient estimate (86.3), and the canonical-change estimate (86.5) identify its physical regulator readings with the stated continuum \overline{MS} correlations. In the common Maxwell basis and with the same marked dimensional representatives, these are precisely the unitscale graph moments above. Both arrays use the profiles, weights and signed triangle of 𝔭_{G}. At each positive order the new frame coefficient cancels the weighted residual left by the preceding orders, since the weighted free variation is the identity. Induction therefore gives the same L, the same centered triangle series and inverse f, and the same Z by (87.7). They give the same stress series as well, by the free normalization, zero vacuum expectation, conservation and translation Ward tests of Section 65. The separated exterior characterization of the physical OPE gives its uniqueness and the transformation rule (87.8).

Apply Theorem 71.1 on that hierarchy, using the two separated measurements of Proposition 71.3 for the fused output. Correlations use Ȟ_{1/s} on each input. The OPE uses those same inputs and the inverse of Ȟ_{1/s} on the fused field. The graph identity transfers the correlation prediction coefficient by coefficient. For the OPE, exterior uniqueness identifies the reference output itself, so every coefficient of the inverse field transformation acts on the same vector on the two sides. These two substitutions give (87.9) and (87.10). On the selected representatives each substituted coefficient is a finite sum on the fixed input and output cutoffs. The compact shape-derivative estimates (71.1) therefore pass with the same order. Corollary 71.2 gives the stronger power of s for a difference of states because the measured fields and the physical correlations are the same on the two sides of the scheme conversion. The exact coefficient system has not been changed, so its finite-horizon and nested-product remainder bounds remain those of Theorems 68.1, 73.1 and 77.1. To pass to fixed physical labels, use (65.8), retaining the constant trajectory and field data and calculating enough additional orders to pay the stated logarithmic or field-scale powers. The analytic extension in Proposition 67.2 uses its additional regularity estimates. □

The formal coupling and field scale laws are transported by this same conversion, as established above. In particular, with the common inverse-length convention, differentiation of the coupling conversion gives

```text
β\overline{MS}(f(t)) = f′(t) β_{X}(t).
```

This is a statement about formal coefficients; no convergence of a finite-coupling running law is required. The stress tensor retains its translation-Ward normalization under the field conversion. Its position-scheme coefficients, including the trace coefficient, must be converted with the same Z rather than identified with unconverted minimal-subtraction operator labels.

The order of the physical limits remains mesh removal at fixed period, the common infinite-volume extraction, and then character selection. The inversion quotient enters the comparison of perturbative coefficients. The result concerns separated physical insertions and the short-distance expansion on the selected Wilson hierarchy. Contact distributions, real-time continuation, and the stress spectral measure require the additional estimates and normalization rules of the following sections.

### 88. Transmission across longer close-scale intervals

[November, p. 725](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=725)

Part IV constructed contact distributions and bounded their exact OPE. Comparing these distributions with perturbation theory requires us to follow the error over longer intervals of scales, even when the marked slots approach one another. We use Theorem 71.1, the exact and formal inputs of Section 70, and the construction of Theorem 77.1. Post-block polynomial costs and the strengthened schedule have the meanings fixed there and in Section 63. The proof uses those finite-step estimates as well as the fixed-shape asymptotic expansions. We write s_{i}, z_{i}, Λ_{i} as in Sections 63–59; in particular, s_{i} denotes the logarithm of the inverse lattice spacing. On the fine tail β_{i} ≍ s_{i} and Λ_{i} ≍ log(1/ĝ_{i}).

The actual-to-formal comparison in Section 64 uses close-step estimates, where the marked supports need not be separated, only over intervals of logarithmic length O(log Λ_{m}). For multiple-contact asymptotics the marked supports can remain close for intervals of length of order Λ_{m} itself.

We need an estimate valid throughout such an interval. Caution is needed here: neither the construction’s support costs on grouping halos at size g^{−c} in lattice units nor the assertion that one close step costs just g^{−o(1)} allows perturbative matching on so long a close span. We give a different estimate. In it the loss in powers of g over that span can be fixed in terms of its length multi-plier and marker horizon, independently of requested coupling order or truncation horizon in the perturbation graphs. Further perturbative orders can therefore still improve accuracy.

Lemma 88.1. Take the input models and complete real errors of that proof at m on the broadened classes. In particular suppose these error inputs in complete root norms are O_{P,η}(g_{m}^{P+1−η}) for any small fixed loss, with any additionally needed support or direction reserves registered (and the analytic models through this formal order have coefficient norms with the costs of Section 64.2). Such estimates can also use polynomial-Λ_{m} input vectors or leading normalization constants there.

We give details of the proof, since iterating just the rough positive-tree costs used before for the close window would not suffice.

Order the formal components here by marker load (strictly smaller loads entering joins), then, when propagating a single given marker-set log component linearly, by coupling degree and at unchanged degree by potential slot number in decreasing order as in Theorem 57.2 and Lemma 59.1.

Iteration of the formal estimates. First iterate the formal estimates throughout the interval. Along each contributing history distinct marker inputs can join at most T_{max} − 1 times. At fixed load and order/rank calculation the strict-event costs along any path are also needed only a bounded number of times (at this fixed formal order P, allowing its fixed finite degree budget), apart from the elementary per-step powers in (88.5). Summing over the steps at which these events occur costs at most a fixed power of the interval length. For (88.5), even raising the pre-block constants to further fixed powers for this request makes

```text
C_{J_{i},P}^{C_{P}} ≤ L_{i}
```

on its admitted tail by the stipulated strengthened Wilson choices (register the analogous log thresholds of (22.1)), with all neighboring-index conventions as usual. Thus accumulating all these leading factors costs just (a_{i}/a_{m})^{C_{∗}} with C_{∗} choosable independent of P: e.g. at most T_{max} paths per step on simultaneous disjoint marker sets, each paying c_{all}+ 1 in step exponent there, with the products of L_{j} over steps m to i exactly a_{i}/a_{m}. The remaining campaigns of post-block powers and the factors counting strict-event step choices can be included in (88.2). This proves (88.2). In particular higher orders haven’t been allowed to incur a post-block rate to the power of the whole interval length. The argument can take also specified higher analytic moment norms on the analytic model input of any one local comparison or a fixed number of further uses (or at every intermediate step for reference): load/order/rank strict-event depth to that input is still finite in P and only that depth of stronger predecessor requirements is needed, just as in the UV recursion.

Iteration of the complete real errors. We give the resulting error iteration on the actual represented scheme. At each step take the same re-expression rules as in the proof of (64.5). If an old connected component on a set of markers T already differs from its analytic representation, propagate the contribution linear in this represented discrepancy at the same T by just (convenient upper bound), not by a general analytic-approximation lemma. This estimate applies to the actual small regular kernels on their complete supports and to the marked forced terms with their divisor. Keep all the induced force merges as in that proof. In particular one may use an explicit additive discrepancy on the masked regular kernels while allowing every marked forced term to be an error retained on its actual selection label with its own reserve. Upon transmission and re-expression, keep the admitted representation of a linear small term on those regular outputs (no further analytic cut or matching of the small term is needed or used here). The aligned comparisons of analytic terms in Lemma 63.1 still use their own regular terms before cancellation and keep their full compensating forces. Thus a small linear regular error doesn’t itself have to spend any new post-block hull cost from aligning those analytic other terms. Zero-marker changes and indicator spills into this term are still exactly represented: any forced attachment from that re-expression to this linear error requires an existing flag component, estimated before this last re-expression with the extra fraction of its seed estimate, paying also the re-expression hits at post-block cost as in

Lemma 63.1. Finally, any re-expression of marked analytic terms from other input subsets which induces an attachment to this input involving their markers already belongs to a strict marker join, estimated by the rough bounds. This verifies the use of (convenient upper bound) before continuing the next reclosed step, on exactly the q hypotheses (we recall that these require the marked extension and support-class and vacuum representation estimates of Section 71).

### 89. Perturbative comparison when separation is a power of the coupling

[November, p. 732](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=732)

We use the hypotheses and strengthened schedule of Section 88 to extend Theorem 71.1 to separations that shrink as a power of the coupling. We keep the aligned orthogonal position scheme and its parity convention. All fields are taken through fixed horizons, and their OPE coefficients are compared as in (65.9) and Theorem 71.1. Use s > 0 now for a measurement length tending to zero (retain s_{i} for log spacing at a lattice mesh), with μ = 1/s, g = g^{ex}(μ). Fix a power b_{far}, as large as desired but independent of measurement. Use smooth tests on tuples x = (x_{α})_{α=1,...,n} of positions in fixed bounded boxes in s units, with min gap among slots

```text
(89.1)                                 |x_{α} − x_{α′}| ≥ c/g^{−b_{far}}
```

on their support, for c > 0 fixed. Allow any such tests depending on s, evaluating with their same C^{d} norm. The coefficient here tests its inputs at these variable positions about a fixed reporting center taken to be zero (likewise only relative positions matter on testing correlations in this convention). For convenience in the proof for the OPE projection take also max |x_{α}| ≤ C_{0} max |x_{α}−x_{α′}| on those supports, with C_{0} fixed, when n ≥ 2. This still permits centroid placement and open neighborhoods on either side. We use the asserted coefficient comparison below only for arity n ≥ 2 in this geometry; correlations may trivially take also arity one. Use the pointwise exact coefficient representative from

Lemma 67.1. Thus it gives on the desired coefficient a difference bound

```text
C_{l,P′} [τ^{1−(e+A_{l})α}Δ^{−E_{l}}(1 + log(1/Δ))^{A_{l}} + τ^{(P′−e−K_{H}(b′_{far}))α−N_{l}}] .
```

Choose P′ sufficiently large for these now fixed α, b′_{far}, giving a power at least one on the last term. This dyadic comparison proves existence of all the desired derivative values as continuous functions locally, since on any fixed such interior compact the estimates through decreasing τ are summable and uniform, apply also to the undifferentiated functions, and the mollifications converge anyway as distributions. The same continuity proof can use also larger derivative lists by starting with the corresponding estimates. The summed near contribution for (89.7) costs then at most a fixed power of Δ^{−1} independent of e (take e.g. E_{l} + A_{l} + 1). For the initial averages at τ = cΔ estimate the exact functions by (89.6) alone and use that same matrix inversion and remainder estimate; since (A_{l}+ e)α ≤ 1, this still costs only a fixed power of Δ^{−1} independent of e, for all sufficiently small Δ depending on these proof constants. For Δ bounded away from zero after that e-dependent choice one can take C_{l,e} also on the resulting compact using the already established smoothness. This proves (89.7) on the whole range.

### 90. Coupling comparisons on multiple-contact distributions

[November, p. 740](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=740)

We now compare the position-space contact distributions with perturbation theory to all orders, allowing any finite pattern of collisions. The Wilson estimates and Theorem 71.1 give the starting bounds. The logarithmic estimates of Theorem 77.1 control the collision strata, while Sections 88 and 89 control longer RG intervals and separations that shrink with the coupling. We use each result under its stated hypotheses.

Theorem 90.1. These continuum diagram predictions with position subtraction constitute a well-defined common prescription through every finite coupling order, also on all the indicated Euclidean collision strata. In our running-frame and coupling comparison, on tests ϕ_{s}(y) = s^{−N_{I}}ϕ(y/s) in the normalization and coordinates of Theorem 76.1, with ϕ compact smooth in a stipulated bounded domain (also through the total collapse and all its proper strata), the exact extended OPE readings

```text
B_{μ}^{−1}π_{≤h}Q_{s}𝒯_{I}^{s}[B_{μ}(v_{a})][ϕ_{s}]
```

have as their full asymptotic expansion in g = g^{ex}(μ) precisely the above extended PT coefficient prescription evaluated on ϕ and inputs v_{a} in those labels. Likewise for the extended full correlations of those slots on these shrinking geometries, using the full correlation reader instead of B_{μ}^{−1}π_{≤h}Q_{s}, on the tested unselected system or any character as in Theorem 71.1. Remainders can use a test order depending just on horizons and the arity and supports, not on the coupling order. The assertions hold identically using the full Ȟ_{μ}, Ȟ_{μ}^{−1} instead of their grade-diagonal matrices, and therefore also give the corresponding contact predictions in fixed physical fields with the allowed engineering and basis conversions as in Section 65. The same caveats about Ward contact identities and scheme equivalence as in Theorems 76.1 and 74.1 apply: we compare with those position-subtraction predictions, now also with the stated contact conventions, not every additional scheme or metric-variation identity on contact distributions.

The result proves asymptotic PT matching with a common position convention even on these multiple-diagonal normal distributions. We stress again the meanings: it can include, for example, the canonical rotational conventions and the LPT minimal-log field and coupling comparison by

Proposition 79.1 on the inputs, PT kernels and their own normalizations, with this indicated finite point/contact scheme on their collision readings. It doesn’t assert coincident renormalized limits of lattice link products by the same top stencils without the further subtractions, equivalence or explicit conversion to dimreg minimal subtraction, or Ward seagull identities. Those are different additional questions from the asymptotic singularity and operator-product predictions proved here.

### 91. Analytic short-distance comparisons on the relativistic side

[November, p. 745](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=745)

We extend the Euclidean short-distance comparisons of Theorem 71.1 to ordered Wightman functions in the domains specified below. Continuation requires a bound uniform at short distances. The general bound for a tempered distribution could lose inverse powers of physical r, exceeding the precision of the perturbative remainder. A sharper short-slab estimate gives polynomial costs in the logarithm of the scale and permits the continuation. We use Theorem 71.1, Proposition 67.2, the continuum results of Part III, and the represented-density comparison of Sections 62–64, with their stated hypotheses. We may admit further finite requirements and delays as in those proofs.

In particular at equal-time distinct Minkowski positions lying in such ordered Jost domains (for two points they need only be spacelike; for more choose, for example, positions with a common strict spatial ordering projection), there is also the OPE interpretation directly with the coefficients of Theorem 71.1. At equal time the holomorphic functions just used restrict to the Euclidean correlation functions themselves, by approaching the real points with ordered imaginary times and using Euclidean smoothness off coincidences. Thus collapsing a cluster within that spacelike equal-time geometry gives the same exact power remainder OPE there against equal-time exterior probes in Jost neighborhoods (choose compatible orderings with a strict spatial projection also for the approaching configurations), with the point shapes and all-orders prescriptions already proved on the corresponding Euclidean positions. We don’t here claim arbitrary exterior Wightman test versions of that OPE. Also, holomorphic expansion of Wightman functions for scaled fixed interior imaginary displacements or near Jost positions needn’t alone control boundary asymptotic series on, for example, Lorentzian null configurations. Our OPE prescription and interpretation of prescribed singularities for the main existence refinement remain the Euclidean ones.

### 92. Leading boundary spectral predictions and an interaction test

[November, p. 749](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=749)

The two-point function of the stress trace has a logarithmic suppression at short distances. In a two-loop study of hot SU(N) Yang–Mills theory, Laine, Vepsäläinen and Vuorinen calculated the coefficient of the identity in the trace correlator and its high-frequency spectral behavior at zero spatial momentum [56]. In the free Maxwell theory a nonlinear Wick polynomial can have nonzero truncated correlations, but its two-point function cannot reproduce this particular asymptotic. The resulting test applies even to identifications that do not preserve the filtration, the O(4) action, or derivative jets. In Proposition 92.1, positivity lets us pass from the Euclidean asymptotic to a weak limit of the exact four-momentum measure. This gives the leading behavior on the real Minkowski boundary and for the integrated high-energy spectrum.

Results of this section are for the systems and hypotheses of Theorem 71.1 and use also the pointwise versions there, the stress and rotation scopes of Section 65 and the reconstruction and exact-comparison estimates. They therefore apply to the constructions in that theorem in every vacuum phase, and also to unselected states with the same Wightman continuation data, omitting there the claims that require phase selection.

Proposition 92.1. On these systems: (1) In the measuring frames, the two-point Wightman functions on positions in units of μ^{−1} converge to the free curvature Wick predictions, as tempered distributions (including mixed and tensor components).

(3) Already this one field therefore excludes a vacuum, spacetime and correlation-preserving identification of the local fields of this YM system with any local polynomial fields of the free Maxwell Wick theories (or any of their singlet observable theories), even sending arbitrarily to higher or lower filtration, or allowing arbitrary complex linear combinations of those fields. The exclusion holds more generally against relativistic free fields with masses and finite-order differential polarized two-point kernels of scalar mass-shell form, as detailed below. No abstract net-isomorphism statement without any preservation of fields is claimed; nor is a generalized free field with arbitrary continuous mass law meant here by a free Maxwell-Wick theory. The separated operator systems here also have the independent stress-flux and triangle interaction tests above.

To see why the outer boundary term tends to zero, replace the exterior-product compact cluster at horizon zero against the distant stress, using the PT separated OPE with its far correlation estimate of Section 61.2 and Theorem 71.1. In applying the estimate at the distant scale, the radius-to-the-fourth restoring the cutoff integration and linear-coordinate factor on that shell is compensated by the same stress dimension-four factor, up to fixed powers of logarithms (stress is a fixed formal combination on that grade only, and the scale law is grade preserving with b̌ = O(g^{2}), β_{X} = O(g^{3})). The unit prediction sees the vanishing stress one-point and the remainder tends to zero with a strictly positive inverse-radius power times at most powers of the log, at every coefficient in question. Equivalently scale the whole correl test from radii R to one first by the homogeneous scale law: the exterior-product inputs now have the shrinking-cluster factors engineering R^{−n_{prod}}, n_{prod} their weight sum, times log-polynomial coefficients, against a distant-scale stress; the horizon-zero OPE on that test has error at worst R^{n_{prod}−1} with logs.

Convergence of the measuring-frame two-point functions. First we prove item 1. Rescale M_{vw} by pushing forward under p ↦ p/μ, remembering that its fields are already measuring-frame normalized; no additional weights multiply this pushforward. These measures have locally bounded variation uniformly on compact subsets of the cone by (92.3) at (0, s/μ) and the measuring-frame bounds (the matrix components use positivity to reduce to the diagonal, the measured two-point bounds on any fixed offzero shape are uniform also with the adjoint reflection included). Take a vague limit on compacts. For each s > 0 and each real 𝐱, the limit still satisfies (92.3) with the free curvature Wick correlations on the Euclidean side, by first using the convergence in Theorem 71.1 on these fixed shapes and dominating any measure tail by the same integral with s/2 and zero spatial displacement on the diagonal measures. Such a measure is uniquely the free spectral matrix (use the same argument for the free Wightman correlations). Indeed for each spatial Fourier variable take the ordinary one-sided Laplace transform in s as displayed; equality extends to complex s in the right half-plane. Hence the Fourier transforms in all four real arguments of the finite measures weighted by e^{−s_{0}p^{0}} agree at any s_{0} > 0, proving uniqueness and thus convergence on every continuous compact test.

### 93. Excluding realization even by nonpolynomial local fields of the free system

[November, p. 754](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=754)

For a massive free scalar field in four dimensions, Epstein characterized the tempered fields in its Borchers class as finite Wick polynomials in the field and its derivatives [57]. The trace asymptotic also excludes a realization by nonpolynomial local fields in the free Maxwell system. We require only translation covariance and the relative-locality identity on vacuum matrix elements stated below, not a common word domain or joint temperance with all the charged free fields. This strengthens

Proposition 92.1 and covers the specified local-net identifications with affiliated trace fields.

Hermitian Minkowski adjoint. In particular f ↦ T(f)Ω is a tempered distribution in Hilbert norm, f a Schwartz test on ℝ^{4}. For the theorem take the free massless Maxwell theory in four dimensions with any positive finite number of colors or copies, allowing also a compact internal symmetry acting isometrically on the copies, and let ℋ_{fr} be its full vacuum Fock space before any restriction to invariant states. The free copies and symmetry here may in particular be the usual linearized (free) comparison for the gauge-invariant Yang–Mills observable fields. Use Weyl operators W(h) of the free electric components in this Fock realization on spacetime tests, with the real Hermitian convention in real signature; their needed normalization will be recalled in the proof.

Proposition 93.1. There is no isometric identification U of our constructed vacuum theory with, or into, this free Fock theory (or its invariant observable system in its vacuum subspace), intertwining translations, carrying vacuum to vacuum, with even just the following relative locality property. At every f ∈ C_{c}^{∞} and real Hermitian electric test list h supported spacelike to supp f, require

```text
(93.1)                      ⟨Ω_{fr}, W(h)UT(f)Ω⟩ = ⟨UT(f̄)Ω, W(h)Ω_{fr}⟩,
```

inner products linear in the second slot. If identifying with the invariant subspace and its observable system, it suffices to require it for the gauge-averaged W(h), since then both sides have the same values for W(h) already. Also it suffices to require these conditions for f, h in open regions with spacelike separated closures, with the f region arbitrarily small (and the h region may be a union), throughout spacetime. In particular the exclusion covers candidate observable-net identifications preserving translations and the vacuum if they would identify the local Wightman fields (it suffices to require this for the trace) with affiliated local fields on the free Maxwell invariant vacuum Hilbert space: meaning at least that for f supported in a local region, the smeared field and its adjoint on the vacuum domain extend to closed operators affiliated with the free local invariant net there with the corresponding adjoint action on Ω_{fr}. Indeed the averaged Weyl operators with support in a spacelike complement would be in the commutant of that algebra, yielding (93.1), and the condition on the full Fock space works likewise.

Apply this uniqueness in each remaining time variable, holding spatial tests in small compact balls away from zero and the other time tests in sufficiently small intervals around zero for the spacelike conditions. Extend one time test at a time to arbitrary Schwartz tests by that implication. This proves vanishing in those spatial open sets for all the other time variables. Now localize those variables to any bounded frequency interval via Schwartz time tests. The resulting spatial distribution has compact Fourier support by the cone, so is real analytic and vanishes everywhere since it vanishes on the product of the spatial open sets. Taking all such time tests proves the assertion for the full remaining distribution.

It follows that the coefficient ∏_{l}p_{l}^{0}Q_{n}(p) integrated on dυ^{n} is killed by all tensor tests compactly supported away from the shell origins with the indicated annihilation property on the ith shell, whether or not the other tests come from spacelike localizations (indeed use the assertion on remaining position distributions just proved; shell tests there away from zero are restrictions of arbitrary Fourier tests). Use this separately for every i. On each shell choose a basis of restricted polynomials of the bounded degree in use and compact tests away from zero dual in integration against dυ_{i}. Such tests exist since polynomial restrictions are actual smooth functions away from zero with no extra linear relations there. Decompose any compact tensor test away from zero as a sum of products of these dual tests plus products with at least one poly-annihilating test; all the latter integrate to zero. This gives exactly (93.5) away from the origins and hence almost everywhere in our shell formula. If n = 1, just use the initial one-variable branch assertion directly.

### 94. Completion of the construction

[November, p. 758](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=758)

Proof of Theorem 4.2. We choose one Wilson family on which the finite requirements of all five parts hold simultaneously, and then assemble their conclusions.

The Wilson hierarchy and reconstruction. The exact density and source estimates of Parts I and II apply on this schedule. They retain the original periodic Wilson measure, its scalar normalization, and every regular and forced contribution to each marked density. The reference readout fixes the microscopic field coefficients before any limit or translation. Theorem 19.1 and Proposition 34.1 give the full fixed-period limits of the specified normalized vacuum data and correlation functions, and the unique admissible coupling calibration with its local analytic dependence. Theorem 29.2 and Corollary 29.4 give the stated uniform convergence on separated compact sets, including each admitted finite family of lattice derivatives. Auxiliary finite-dimensional comparison data are retained in the common ordered extraction, followed by one infinite-volume subsequence.

Theorems 69.2 and 70.1 compare the actual Wilson products with their finite perturbative expansions. The scalar comparison and the finite position measurements fix the physical coupling and field frame. Proposition 71.3 compares the cluster and the candidate fields at its center against the same distant probes throughout the growing separation window. The weighted detector matrix has a bounded inverse; choosing the perturbative order after the probe distance controls the error in the entire fused field. This gives the two estimates of Theorem 71.1 on the same measured fields. The scale argument of Section 65 therefore applies to fixed physical labels, retaining the constant scale and field data specified there. Section 79 gives the equivalent lattice-spacing minimal-subtraction prescription, with its finite conversion and parity convention.

The dimensional construction of Theorem 82.3, the implemented counterterms of Theorem 84.1, and the continuum and quotient infrared estimates identify the same diagram arrays with the specified \overline{MS} prescription. The position solve fixes the finite maps in (87.6); uniqueness on separated exterior tests gives (87.8). Theorem 87.1 therefore transfers the separated correlation and OPE comparison, and the formal scale laws, to that prescription on this same Wilson hierarchy. Its finite requirements are included in the exhaustion above; the comparison does not change the physical cutoff measure or its order of limits.

Proposition 93.1 excludes the stated realizations in the free Maxwell observable system under its vacuum, translation, and locality requirements. The analytic real-time comparisons follow from

Proposition 91.1 on its specified domains; no passage of arbitrary all-order expansions to the light cone is used.

## VI. Massive six-flavor QCD

### 95. Overview of Part VI

[November, p. 760](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=760)

QCD couples quarks in the fundamental representation of SU(3) to an octet of gluons [18]. Part VI extends the Euclidean construction to this theory using Wilson’s plaquette gauge action [5] and six Wilson Dirac fields. At each scale, integrating the quark fluctuations modifies the Dirac operator and produces a determinant that contributes to the gauge interaction. The bare masses must also be adjusted as the lattice is refined. We therefore need to control the gauge and fermion variables together through the renormalization group (RG) flow.

Choosing six unequal masses. To construct the masses, we must preserve their separation through the RG flow and keep the partition function large enough to normalize the correlations. We begin at equal masses, where the determinant weight is nonnegative. The proof also controls the logarithm of the partition function per unit volume, giving the quantitative lower bound needed for normalization. We tune the common bare mass together with the bare gauge coupling so that the flow reaches a prescribed weak coupling and a positive mass coefficient at the reference scale. Under one RG step, the dimensionless mass grows by the spacing ratio, up to a controlled correction. The one-step bounds and continuity then give suitable bare parameters for every sufficiently fine lattice and sufficiently large even periodic box admitted by the construction.

At each cutoff, we choose lattice representatives by imposing the prescribed normalization and mixing conditions at the reference scale assigned to each finite field system. We use those same representatives in every product at that cutoff. Combining the local RG estimates with reflection positivity gives bounds uniform in the ultraviolet cutoff and volume. We can therefore choose one sequence of finer lattices and larger boxes along which every fixed finite collection of separated correlations converges. This gives a common continuum field system. In particular, a baryon built from three distinct flavors remains a nonzero fermionic field, with the required signs when odd insertions are exchanged.

Momentum exchange and the stress tensor. The free short-distance comparison identifies the local fields. The interaction is visible in the loss of separate momentum conservation. A divergence that survives the field equations has a nonzero correlation with some separated probe. Identifying that probe in advance with a particular curvature–quark vector requires the two estimates in

Consider the neutral, charge-conjugation-even symmetric tensor fields of engineering weight at most four. Taking their divergences defines a linear map into the corresponding physical vector fields; its kernel consists of conserved tensor combinations. After the exact field equations are imposed, the proof finds a one-dimensional kernel, apart from the identity tensor that shifts the vacuum energy. The decoupled free system would instead have seven independent conserved stress tensors, one for the gauge field and one for each flavor. The loss of these separate conservation laws is the interaction test of Section 109.

To determine how the conserved tensor acts, integrate its momentum and angular momentum through a shell around one field. Its short-distance angular action could at first rotate the gauge and six quark sectors with different weights. Reflection positivity and conservation imply that the outer angular flux vanishes on a coordinate-axis line. The resulting inner product makes the rotations transverse to that axis skew-adjoint. Comparing their action on dimension-five fields containing both a curvature and a quark bilinear with the divergence equations forces every flavor to have the same rotation weight as the gauge field. One overall normalization now gives the ordinary translation and spin rotation generators. The vanishing outer flux then yields the rotation

Bounds on arbitrarily many reflected copies give the free short-distance comparison in every vacuum component. For each nonzero calibrated field, this gives a positive two-point function with its reflected adjoint at some time separation in that component. The axial Ward identities have the same coefficients in every component. After choosing a vacuum with a one-dimensional zero-energy space, we can therefore measure all fifteen coefficients and detect the exchange of momentum there. A lower bound for an ordinary pion only in the vacuum mixture would require a separate argument to give this conclusion for that pion. The residual U(1)^{6} flavor symmetry acts on the fields and can map one vacuum component to another, so the selected vacuum need not preserve every flavor symmetry.

The Osterwalder–Schrader reconstruction argument of Part III extends to these graded correlation functions. Reflection positivity supplies a Hilbert space with a positive inner product, and the bounds on repeated insertions give tempered real-time boundary distributions. The Euclidean translation and rotation symmetries continue to the proper orthochronous Poincaré group, with the Spin cover required for fermionic fields. At spacelike separation, even fields commute and odd fields obey graded locality. All fields act on one common dense domain, translations have spectrum in the forward cone, and the invariant vacuum is cyclic and unique up to normalization. Theorem 113.1 shows that the same reconstruction retains the mass and interaction identities.

### 96. Massive QCD with six unequal quark masses

[November, p. 764](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=764)

We use the isotropic four-dimensional Wilson regulator with six Dirac fields in the fundamental representation of SU(3). At finite cutoff the gauge field and all six fermion species occur in one normalized expectation. The spatial and temporal periods of the Euclidean four-torus grow in physical units as the lattice spacing tends to zero. The limiting Euclidean space is ℝ^{4}. The mass renormalization scale, whose length is a_{0} = 1, stays fixed throughout.

Theorem 96.1 (Massive QCD in the calibrated axial scheme). For every calibration tolerance ε_{cal} > 0 and all sufficiently large reference inverse couplings β̄, there is a sequence of six-flavor

Lemma 98.3 sums the fermion determinant contributions along the trajectory. Combining its endpoint bounds with the pure-gauge estimate and the scale schedule gives the uniform limit in (V-flow). A running estimate with a fixed tolerance on a different family would not imply this limit.

Lemma 107.1 gives the dimensions of the corresponding physical spaces W_{D} after null insertions are removed. The source system includes the baryons formed by contracting three different flavors with the color epsilon tensor. The exact vector flavor group U(1)^{6} acts on the hierarchy and on the family of vacuum evaluations; a given vacuum need not be invariant under the whole group.

In the neutral, charge-conjugation-even symmetric tensor system through weight four, the divergence has a one-dimensional kernel modulo the identity. Every partial stress outside this line has a divergence detectable at positive separation. Along the selected subsequence of short-distance comparisons, the angular action fixes the direction of the conserved tensor to be the line spanned by (110.5). In the decoupled theory the gauge and six flavor stresses would all be separately conserved. The stress rank and the translation and rotation Ward identities are proved for the same calibrated fields that enter the mass measurements. In the selected vacuum each nonzero field has a positive reflected two-point measurement by Proposition 112.3. Theorem 113.1 then gives the joint real-time distributions, graded spacelike locality and their common dense field domain. The

### 97. Lattice conventions and the finite theory

[November, p. 766](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=766)

The gauge constructions and estimates of Parts I–III enter with their stated hypotheses. We establish the additional estimates needed for the fermion variables and their joint integration with the gauge field before applying the continuum and reconstruction arguments. This section fixes the lattice geometry, the finite Wilson–fermion functional, and the exact RG transfer used throughout

The finite theory uses one gauge field and n_{F} = 6 Wilson Dirac fields. We first specify the spin, boundary, and integration conventions, since they determine the signs in reflection positivity and in the RG transfer.

Lemma 97.1 (Finite normalization and reflection positivity). Suppose c is even, all six masses equal one real value u, and β is real. Then Z > 0, and the gauge marginal is nonnegative. The functional is gauge and U(6) flavor invariant and has the translation and hypercubic spin symmetries with antiperiodic continuation.

The path rule for Q, its adjoint on barred variables, and the common gauge kernel make this transfer covariant under gauge and vector flavor transformations, translations aligned with the block grid, the signed-coordinate spin actions, K_{5}, and charge conjugation. In particular, Q has no spin matrix and Q(Ū) = \overline{Q(U)}. The gauge automorphism conjugates the minimizing frames and predictors by uniqueness on their regular branches, while the fallback samples retain their transformed probabilities on the full group. Each occurrence of a shared choice takes the same value. With the paired Berezin orientation, the identities therefore persist after integration on each declared lift. They transport reflected stencils and their seam signs through the RG steps. For the reflection inequality we use the result just proved for the original finite functional.

Proposition 97.2 (Normalized transfer, including joint insertions). Fix one finite trajectory with nonzero partition function. Let 𝒰_{N} be its fine-link configuration space, Λ_{N} the exterior algebra of its quark and antiquark variables, and 𝒜 a finite-dimensional source algebra. An insertion X is a bounded Borel function on 𝒰_{N} with values in Λ_{N} ⊗_{gr} 𝒜. An ordinary source algebra has even grading. Transfer f_{N}X and f_{N} through the same kernels and field rescalings. Then

```text
(97.10)                       ω_{N}(X) = (𝐉_{c_{m}}(Y_{m}(X)))/(𝐉_{c_{m}}(f_{m}))  (0 ≤ m ≤ N)
```

holds coefficient by coefficient in 𝒜. In particular it holds for every mixed coefficient of a finite collection of sources, with all coincident-site products and their Grassmann signs retained.

A coefficient of the quadratic fermion action gives a Wilsonian mass. To obtain an axial mass also requires a normalized current, pseudoscalar, and nonzero correlation against which to read the divergence. Section 108 specifies the fields, their normalization, and the measurement for each distinct flavor pair.

### 98. Fermion kernels and the running coupling

[November, p. 772](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=772)

The fermion RG calculation uses a comparison Dirac operator adapted to the same sequence of blockings as the gauge field. We evaluate the comparison operator at zero mass and retain the masses in the actual density as separate running parameters. We add the first two curvature corrections to the operator and a quadratic correction to the gauge action, and show that these terms can be carried through the changing scale schedule. A determinant calculation then controls their accumulated contribution to the gauge coupling. All color factors use the normalization of Section 7.1.

We construct the comparison operator by following the massless Wilson covariance through the flat fermion averages. The covariance has a low-momentum pole. Removing that pole algebraically gives a Dirac symbol whose analyticity and positivity can be controlled uniformly over all earlier blocking steps. We then express its coefficients as exponentially local rows and extend those rows to arbitrary gauge fields.

We retain two corrections B_{1}, B_{2} to the one-flavor Dirac operator. A term of the kernel B_{i}(x, y) contains i curvature factors 𝗄(U_{p}), transported to a common site and contracted with a spin-color matrix. Parallel transport from y to x through that site completes the fermion kernel. The coefficient intertwines constant gauge rotations on the curvature and fermion indices. We sum over all translations and include the antiperiodic sign on the fermion path. The curvature factors themselves have periodic boundary conditions. Neither the gauge coupling nor the mass enters the definition of B_{i}.

Periodizing every path in these products gives the matrix jets on a finite torus, with the antiperiodic signs retained at each relative fermion sum. The determinant has an additional finite-volume correction because a fermion line closed in the trace can wind around the torus. Its first and second logarithmic derivatives are traces of M̃^{−1}dM̃ and its derivative. A nonzero winding in such a trace has total path length at least the side of the torus. The exponential path estimates therefore give the stated wrapping error, with one translation fixed and with every required relative moment. Constant gauge symmetry already makes the linear scalar derivative vanish.

The two gauge arguments are independent because the fermion kernel already has its two endpoint variables. This permits a direct curvature representation. For each gauge input, subtract the gradient obtained by integrating the potential along coordinate-ordered paths from a common site, for example the first fermion endpoint. The subtracted gauge function grows at most linearly on bounded inputs, so the kernel still annihilates its gradient by absolute convergence with moments. Equivalently, one may first truncate the gauge function and then let its support grow. Sliding the edge through the fixed coordinate order expresses the remaining edge value as a sum of plaquette curls over the strips between the two coordinate paths. The number of plaquettes grows polynomially and the path length grows linearly with the original displacement. Substitution into the tensor therefore gives a curvature kernel with a smaller positive exponential width.

Quark screening reduces the coefficient of the ultraviolet logarithm in the inverse squared coupling [6, 7]. Kawai, Nakayama and Seo calculated the relation between the lattice and continuum couplings at one loop with Wilson quarks [63]. We define α_{F} by an exact stationary determinant comparison at each step. Over a long trajectory an arbitrary L-dependent error per coefficient could accumulate. We instead express the entire sum as the difference of the determinant responses at the two endpoints.

Lemma 98.3 (Accumulated fermion contribution). Consider a finite RG trajectory with the curvature kernels and bounds constructed above. At step m → m−1, define the planned kinetic increment by

```text
Y_{m} = α_{g,m} + n_{F}α_{F,m}     (m ≥ 1)
```

where α_{g,m} is the pure gauge contribution from Part I and α_{F,m} is the one-flavor coefficient in (98.18). There are finite constants depending on the allowed stage data and the bounds at the incident transitions such that, for a segment from u down to l, | ∑_{l<m≤u} α_{F,m} − b_{f}^{mat} log(a_{l}/a_{u})| ≤ C_{L,endpoint(u)} + C_{L,endpoint(l)}, b_{f}^{mat} = 1/(2π^{2}).

For a finite trajectory, these comparisons hold on arbitrarily large admitted tori aligned through every step. On summing the comparisons along the segment, every intermediate determinant response cancels. Apply (98.19) at the two surviving endpoints. Their logarithms differ by log(a_{l}/a_{u}), and their bounded errors give the claimed estimate. □

### 99. Density transfer with fermion insertions

[November, p. 784](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=784)

This section proves the integration estimate for one RG step with regular and exceptional interactions and auxiliary source parameters. We integrate the fermions by a normalized Wick rule and the gauge variables with the sector decomposition and conditional law of Part I. The support and norm estimates below allow us to use the two operations in the same integral.

Write the density before the step as

```text
(99.3)       e^{v} exp [−A_{m}^{g}(U; β) − n_{F}O^{f}(U) − ψ̄D^{f}(U)ψ − ∑_{i} 𝟏_{𝒢_{X_{i}}}E_{i}(U)] ∑_{𝔟 adm} ∏_{l∈𝔟} K_{l}(U).
```

The field-independent scalar multiplier is e^{v}. The gauge action A^{g} consists exactly of the corresponding clipped base and path terms, with their indicators and the loop term, in (7.4). Retain the same path-label organization and gauge vacuum-step bounds. Use the estimates of Section 98 with their standard or permitted finite-transition constants; in particular the loop bounds here may be fixed after L. The on-site mass coefficient is not included in D, and the curvature saturations are those specified there.

Lemma 99.1 (Density transfer and occurrence bounds). Consider (99.3) under (99.4). Before any fermion field rescaling, its transfer has the same form at the next level, with

```text
(99.5)                                     β^{h} = β + Y_{m}
```

as the parameter in A^{g}. The gauge blocking kernel itself still uses the input β. The result has a further field-independent multiplier in e^{v} that is strictly positive and chosen independently of the values of E, K.

We first integrate the fermions at one step and separate localized matrix terms from exponentially small tails. This preserves the exact products and scalar normalization. The subsequent gauge integration uses the same gauge field for all flavors. The proof therefore needs bounds on their joint integral.

A localized inverse and determinant. Dimock obtained a polymer expansion for fermion determinants in three-dimensional lattice QED [64]. Here we localize the high-mode determinant by comparing its resolvent with inverses on finite windows. Truncate every fermion matrix path at, for example, native length 10^{−6}𝔯. Keep Q and Q^{†}Q through their fixed patch ranges, which fit after delay. Truncate whole path terms and symmetry orbits, retaining the J_{5}-adjoint identity, and call the resulting high-mode matrix M_{R}. After decreasing the exponential width in the path bounds, M − M_{R} is exponentially small in 𝔯, uniformly on every real link field. The gap (98.16) therefore also holds for M_{R} with a smaller constant.

These estimates apply to the individual labeled terms with their actual supports. The first term retains the full window and the halo for truncated paths, still, for example, within 𝔯 of the column site. For the second term, keep each long path, its two endpoints, and the full window support, anchored at the pair of contributing matrix indices. Retain every shifted-window support and every true path length.

Before any nonlinear use of matrix entries, average the additive comparison formulas over the required symmetries, retaining every transformed path, window, and label. A column cutoff need not respect transposition. We therefore average its short part with the images required by the J_{5}-adjoint and other transformations. Applying the same average to the long part keeps their sum equal to the exact inverse. Each piece is gauge covariant because its path kernels, matrix products, and traces retain complete color and spin blocks. Positions and coordinate-order tests transform with the terms.

A finite average over geometric assignments may use distinct labels with their averaging factors. Long terms therefore need not be collected into one unnecessarily large hull. Include all loops, tree choices, and positions in these bounds. Sums over the stated finite-arity Lie, color, and spin indices are allowed, and symmetry calculations retain the complete covariant contractions.

Use the gauge sector integration of Lemma 11.1 and Sections 11, 11.1, and 12.1, with all choices of Section 10.4. Its gauge-only exponent is exactly the −A^{g} part at the input coupling, together with the noise factor. Keep its seed requirements, selected Gaussian precision, windows, conditional marginals, and the output base extracted in that measure calculation.

Use each component’s actual physical choices and frozen variables throughout these product estimates. Reserve a sufficient part of the parent’s exp[−c_{L}p^{2}] bound per seed for every later merger and re-expression. For each required output exponent a′ > 0, choose L large enough that Ca′/L < a/2 in (99.6). Use this reserve for every intermediate support sum. At a fixed stage there are only finitely many such requirements, and their exponents are specified independently of the chosen L.

Count every label multiplicity and every joined support and incompatibility used in the parent assembly, including overlap with the new fermion choices. These sums give the claimed uniform and enhanced bounds. Their absolute numerical integral bounds also justify the regrouping of the finite-list calculations. In particular, form the connected logarithm and restore the exceptional exclusions by Section 12.2 before any later parameter reset. In those exceptional corrections, each input occurrence retains its linear data and its separately labeled power. Connectivity ensures that the output support contains every projection of an incoming occurrence.

### 100. Local terms generated by the fermion integral

[November, p. 798](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=798)

Continuation of the proof of Lemma 99.1. We now estimate the terms in the regular logarithm that contain no incoming E or K factor. Even on a fixed regular output indicator, some contributing sectors contain exceptional factors. Each such sector still uses the estimate attached to its exceptional factor. The first two cumulants in Section 14 supply the gauge calculation. We identify the additional fermion terms in that calculation and bound the remainder.

Gaussian-pair diagram contains the edges joining the two factors. This statement is used at fixed choices, before taking their variance. The projections, gap, window lengths, and comparison grid inverse for the cut Gram matrix are exactly the gauge data furnished by the parent argument.

The ideal order-s coefficient has the exact pathwise cancellation proved above. At order s^{2}, the variance of the tested extensive order-s coefficient over the physical tree choices is therefore exponentially small per unit volume. We first sum the root contributions at fixed tree choices. We then take the variance under the stated product law of the independent block choices. Apply the single-choice variance argument (14.16) to each bounded test-array coefficient. Cross moments are bounded by Cauchy–Schwarz, using also the choice independence of the ideal pure-gauge order-s coefficient. After averaging, every coefficient of positive 𝐛 degree has the stated target value with exponential accuracy. Ordinary polarization extracts these coefficients. For the fermion arrays we polarize before assigning physical values. This comparison requires no stronger support norm or separate radius choice.

The pure-gauge grading argument of Section 14.3 is unchanged. At these orders only short no-hole expressions enter. They use the same component choices, paths, affine bounds, and windows and require no unselected exceptional K value. The summed scalar terms can therefore be re-expressed after subtracting the prescribed coupling shifts and primed path terms, with the stated regular and weighted sitewise bounds: g^{3−o(1)}, together with the already paid r = −1 term where present. Moving the scalar terms and extracting the parent’s volume factors uses the actual positive field-independent scalar in front of the corrections. This step makes no extraction of an extensive fermion pressure from a comparison at external fields.

### 101. Local Taylor coordinates under the renormalization group

[November, p. 802](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=802)

We now determine how one RG step acts on the local terms that enter both the effective action and the construction of fields. The relevant coordinates are their Taylor coefficients, organized by engineering weight. The estimate below controls the part left after removing coefficients through a fixed weight and identifies the leading transformation of the coefficients themselves.

Products of these stencils realize the desired coefficient at its threshold weight. Remove higher-weight errors successively through d by the same construction. Those errors retain the minimum curvature count, because their curvature entries already contain that many positive-degree radial factors; their fermion count is unchanged. Equivariant averaging, or finite-dimensional equivariant linear algebra, preserves these properties. We use 1 for the unit. At weight three we may use the elementary onsite bilinears, which have no higher Taylor coefficient at their site. Through weight four, elementary centered representatives suffice for the quadratic gauge and fermion-pair coefficients, without a higher-degree projection.

Lemma 101.1 (Scaling of the linear contribution). Let F be an incoming regular local coefficient at anchor o, with derivative-norm bound e_{F}. In the notation of Lemma 99.1, choose input and output support exponents a, a′ > 0 before L. For sufficiently large L and sufficiently late coupling thresholds, if J_{d}F = 0, then

```text
(101.2)                   e^{a′d_{𝔯}(X′)}‖ Lin F‖_{sharp} ≤ C_{J}L^{−d−1/2}e^{ad_{M_{f}}(X)}e_{F},
(101.3)                     e^{a′d_{𝔯}(X′)}|J_{d}(Lin F)| ≤ C_{L}p^{−ϵ_{∗}}e^{ad_{M_{f}}(X)}e_{F}.
```

Here X′ and its output anchor are those of (99.11). The exponent ϵ_{∗} > 0 can be chosen as an absolute small constant, for example 1/100.

Lemma 10.8. The path lengths and anchor weights cost only powers of 1 + 𝔯 + q_{X}. The other inverses keep their exponential row bounds, so the sum over an intermediate position retains the required moment. The same argument applies to barred rows and leaves the factor h^{−2} for a contracted pair. To estimate the differential in different patches, choose a gauge on each at the evaluation point and keep it fixed during that comparison.

Every other term fits the error. This proves the required bounds for those higher derivative orders.

Gauge these profiles together to radial gauge. The induced fermion transformation preserves the required finite Taylor data and total order, and the local gauge equivalence respects the same antiperiodic lifts. The coefficient vanishes for every such substitution. Polarizing in the separate gauge amplitudes and extracting the exterior fermion coefficient therefore gives the multilinear cancellation, also in the full output fermion-sum norm. For canonical inputs, the same argument cancels all strictly lower weights. Together with the delayed errors and support comparisons, this proves (101.2) and its canonical version.

### 102. Choosing the common-mass reference trajectory

[November, p. 808](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=808)

We first construct a reference RG trajectory with one common effective mass coefficient for all six flavors. We select the gauge trajectory and fermion data together using the coupled estimates. Their blocking data and reference parameters will remain fixed when a one-parameter analytic perturbation separates the six effective coefficients.

Lemma 102.1 (One coupled RG step at common mass). For common-mass input data satisfying all the conditions above, with the stated symmetry, adjacent-stage, period, and s^{M} choices, one RG step gives real coupling and effective mass coefficients and a common rescaling w_{m} of all fermion variables on the coarser lattice. The resulting density has the stated representation and local bounds at spacing a_{m−1}. These conclusions hold whether or not the two output parameters lie in their next allowed intervals. More precisely, |β_{m−1} − β_{m} − Y_{m}| ≤ 1, |w_{m} − 1| ≤ C_{L}δ_{m}h_{m}^{−2},

```text
u_{m−1} = L_{m}u_{m} + o(δ_{m}h_{m}^{−2}).
```

At a fixed transition the mass estimate is uniform, with an additional negative power of p_{m} in the error. At a fixed sufficiently large period, the construction and its parameter outputs can be chosen continuously as the input common-mass family and coupling vary continuously with the same indicator conventions. This includes the family obtained from the starting Wilson density through earlier steps that remain in their allowed intervals.

For the linear contribution of a nonmass interaction, use (101.2) and the L_{m}^{4} possible fine anchors per coarse anchor. The mass terms use their canonical bound. The same reasoning controls the Taylor projections: use (101.1), and for the leading nonmass contribution use (101.3). The canonical linear estimate controls the mass projection through weight four. For the mass contribution, projected weights above the mass term with the same field counts may also require the second, C_{L}, contribution in (V-budget).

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

Use one auxiliary parameter λ, restricting it to the real axis when real masses are required, and bound the absolute Taylor-coefficient sums through the disk |λ| ≤ 2. In addition to the common mass term and the prepared RG data, allow the following terms.

This entry satisfies the perturbation conventions. Split its additional on-site ψ̄ψ term into the regular part and the complementary exceptional options as prescribed, retaining each failed-indicator correction. Here only the first power is present before those operations. The resulting exterior-algebra integrand has the determinant powers of all the original fields at their varied masses. Its estimate requires no lower bound on an individual determinant. Its nonconstant first-power coordinates are exactly A_{N,R}v.

At each step, the construction gives an exact analytic representation on at least the disk |λ| ≤ 2, with the same β_{m} and w_{m} as on the common-mass reference trajectory. It obeys the K_{5} reality condition on the real axis. For λ ∈ [1/2, 1], evaluate this mass perturbation and set all other auxiliary source parameters to zero. The resulting actual regular exponent has bound C_{L}δ_{m} through all stipulated derivative orders.

Lemma 98.3 and divide the Hessian by z^{2}. The result is

```text
β_{m} + O_{L}(p_{m}^{−1/2}),
```

for sufficiently large periods chosen after that depth, with the usual coupling delays also imposed for the adjacent-transition data.

The one-vertex term has the same bound. For sufficiently small ϵ_{j}, the series converges. Apply the interpolation identity first at finite order and recover the exponential using this absolute logarithm bound on a radius strictly larger than one. The estimate includes the scalar bound per volume.

For the selected real λ, all six bare masses are real. The bare torus and coupling satisfy the reflection hypotheses of Lemma 97.1. With its declared seam lift, that lemma gives unnormalized graded reflection positivity for every parity-homogeneous gauge-invariant insertion, including odd insertions, supported strictly in one half with all links internal to that half. Continuous or bounded Borel link coefficients are allowed, and linearity with parity superselection handles sums of parities.

At each finite (N, R) the pressure argument selects a single λ_{N,R} for every stopping scale of that theory. Along a sequence of such theories, compactness permits λ_{N_{j},R_{j}} to converge in [1/2, 1]. All the finite-regulator transfer and pressure identities remain true at the selected values. Replacing those values inside the integrands by their limit would require uniform continuity estimates in λ; compactness alone does not justify that replacement.

Lemma 103.1 (Compatible diagonal passage). Let R_{k} → ∞. At each R_{k}, suppose one family and one ultraviolet subsequence give limits s_{q}^{(k)} for a countable list of normalized observables X_{q}, expressed in the same local source and physical-unit conventions. Suppose for every fixed q that |s_{q}^{(k)}| ≤ C_{q} for all sufficiently large k. There is a joint sequence of members of these families with cutoff tending to zero and volume tending to infinity, on which every X_{q} has a finite limit.

This argument does not require an ultraviolet rate uniform in the volume. It does require common meanings for the observables and volume-uniform bounds for each fixed local test. Distributional continuity, contact products, and the hypotheses for reflection-positive reconstruction require their own bounds beyond this countable numerical extraction.

### 104. Local fields and transmission of observable products

[November, p. 823](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=823)

We now extend the selected real theory of Section 103 to local observable insertions. Along the chosen sequence of lattice spacings and RG parameters we propagate both the finite Taylor coefficients of each insertion and its remaining local terms. Point transport and translation averaging each give their own normalization at a reference scale. The same estimates also control products of insertions. Throughout, retain the symmetry system of the real choices in Section 103.

Impose all further choices of L and subsequent delays on this one sequence. Some estimates below also use parameters chosen after L; their additional bounds require only further delays and impose no new requirement on estimates chosen before L. Let m_{D} be the first level admitting the dimension-D system. We require m_{D} = 0 for D ≤ 4 (Taylor order 2D ≤ 8), which covers the mass and stress fields. The initial stage may accommodate further finite tests. Each fixed higher weight has a finite reference level because D_{J}^{use} → ∞.

Lemma 102.1 when necessary. The matrix B_{m} preserves curvature and spin counts and maps each weight only to the same or a higher weight. On an equal-weight sector its diagonal is (t′/t)^{l}(h′/h)^{e}, including the unit sector. These leading estimates respect the real structure and symmetries on the transported placements, with the averaging law and its offset transformed as well. Both B_{m} and B_{m}^{−1} have norm bounded by C_{J}. The singleton map is linear on representations with the same padded choices, and its coordinates are those of the actual transferred singleton density. When no precise power of L is being tested, all entries may instead use arbitrary finite-transition bounds.

This formal translation does not require a polynomial on the cover that represents the polymer itself. One may express the local projection polynomial on covariant Taylor data, or use uniqueness of radial gauge with the gauge transformation fixed to the identity at the new center. The finite Taylor-shift expansions through the requested orders give the radial jet at o′ from that at y. Any residual constant gauge transformation on the profiles acts trivially on invariant polynomials. The argument therefore also covers inhomogeneous local stencils, whose shapes are translated literally when applying the derivation.

Lemma 104.2 (Transmission in the value norm without separation). Consider point markers on the same RG trajectory, with no separation assumption and no dimension rescaling. Use the per-marker sum of (104.1), now including singleton terms and using value norms for both regular and exceptional terms, with cover exponent 1 and the factor T_{m} per exceptional site. No projection or coordinate convention is required, and global singleton constants remain allowed. At the chosen test radii, suppose the sum over terms containing marker s is at most V_{s} ≤ p^{−η}, with a fixed η > 0 and the corresponding delay. After the step and its w_{m} field rescaling, the actual output representations obey the same per-marker bound at the same radii with upper bound C_{J}V_{s}, including cover exponent 4 and factors exp(c_{L}p^{2}) per exceptional site. Use the stated fixed-transition multiplicity bounds on positions and their projections; parameters such as η may be chosen after L.

We now apply the numerical cone and discrepancy iterations of Section 22.1 to the coordinate and signed-remainder estimates just proved for graded singletons. These iterations control the remainder relative to the nonunit coordinates and compare an insertion with a normalized lattice field having the same terminal coordinates. We use only the iterations of the inequalities in Lemmas 22.2 and 22.3. The graded singleton estimates proved here supply their input.

For transported translates or averaging predecessors, rerun the same full-coordinate estimates at every required placement and use the maximum of their remainder bounds. The actual translated inserted densities give equal coordinates in these placements by symmetry. For reflected placements, carry the representation maps equivariantly and use the stated symmetry equations on orientations. Every singleton operation can use such a covariant family of choices, including the norms of exterior coefficients: the transformed anchors and support lists have the same norm bounds under the unitary conventions, or fixed finite-dimensional label bases contribute only their corresponding fixed factors. For larger arrays, keep the same list and shape prescriptions under these transformations, including those that augment the zero-marker representation. Choices of direction or position may be split in carrying out the estimates, for example by relabeling anchors after assembling the logarithm; averaging over a symmetry orbit of an exponent split uses the averaging bounds already included. Equivalently, rerun the same singleton coordinate under each transformation aligned throughout the relevant steps, with its transformed remainder bounds. The resulting estimates therefore cover these reflected and translated placements with the stipulated alignment through the trajectory.

### 105. Separated correlations and exact field relations

[November, p. 835](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=835)

The lattice estimates still carry a factor exponential in the volume, even for a single local insertion. Reflection positivity lets us distribute this factor over many copies of the insertion and obtain uniform bounds at separated points. We use those bounds to take one common spacetime limit. Exact integration-by-parts identities in the same regulated integral will then give an upper bound on the number of independent continuum fields.

Lemma 104.1 or Lemma 104.2 bounds the weighted sitewise sums of regular and exceptional terms by C_{L}, after the stated support and marker conversions with their multiplicity limits. Global singleton terms cost at most C_{L} per site at those radii. The pressure estimate therefore applies term by term to the absolute sum before the radii are removed. Its exponent uses the full volume v_{m} = c_{m}^{4}, where c_{m} counts the sites along one axis of the torus, even when there are few insertion markers.

The reflected bound is now local enough to take a limit in both spacing and period. The first step is to fit the entire word into reflection cells without allowing any stencil to touch a seam.

Proposition 105.1 (One spacetime limit for the measured fields). Suppose a sequence of physical four-periods R_{j} → ∞ admits normalized six-flavor Wilson expectations with the prescribed reference coupling and fermion seams. At each R_{j} take a common cutoff subsequence for the local gauge, meson and baryon insertions and their products. Include the specified axial numerators, pseudoscalar denominators and stress tests, with their field normalizations fixed. Assume the separation bounds above, uniformly in j on each compact set of distinct positions. Then there is a single sequence of lattices with a_{N} → 0 and R_{j} → ∞ on which these joint moments converge as distributions away from collisions. Reflection positivity passes to this limit. Every closed inequality on a finite vector of convergent scalar test pairings is preserved, including a fixed lower margin on a continuous function of those pairings.

We bound the physical rank by counting independent exact lattice relations. The comparison count comes from free fields through engineering weight D. In 𝒫_{D}, the off-shell space of constant-color-invariant radial polynomials, impose the linear curvature-divergence equation and the massless slash equations on both fermion columns and rows, with all ordinary derivatives. Include all flavors and charged Grassmann polynomials. These equations specify the free count. The relations in the physical continuum fields must be derived from the coupled density.

### 106. Comparison with free Wick correlations at short distances

[November, p. 841](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=841)

The upper rank bound leaves open whether the proposed physical fields are independent. We compare their finite products with the massless Maxwell and Dirac Wick correlations at selected weak-coupling scales. The local data come from the actual unequal-mass trajectories, with their exceptional-site indicators and the K_{5} conjugation of (97.5) retained in the comparison kernels. We first estimate finite arrays of polynomial insertions in the value norm, then compare these polynomials with fields normalized by point transport and by averaged transport.

For an infinite sequence of measurements, choose at least one level k in each plateau after sufficiently many steps there, so that k → ∞. Choose that level after every finite additional demand at its J, L and the required accuracy; for example, make the error bounds, or their bounds by positive powers of 1/p, smaller than 1/J where needed along the sequence. Exhaust the required compact sets of separated positions, numbers and orders of test arguments, and derivative orders in the same way, first making the choices before L at all orders stipulated for that plateau. Choose the later parameters and delays so that r_{k} → 0, log R_{f} = o(s_{k}), and all product powers used by the measurement meet their requirements after L, including the comparisons with o(s_{k}) stated below. This is possible because s_{m} may be made arbitrarily large within the plateau and the indicated constants grow sufficiently slowly; further choice details are given at their uses.

The free comparison must use the kernels associated with the actual blocking steps of the selected trajectories. Their conditional covariances describe the degrees of freedom removed at a step, and their other terms transmit the remaining fluctuations from the coarse lattice. At each level, let C_{m}^{sp} = D_{∗}^{(m)}(1)^{−1} be the spin covariance on the antiperiodic grid, acting on all copies and contracting ψ, ψ̄ in that order. For curvature letters, let C_{m}^{gl} be the covariance in (24.1). Here Y denotes the positive plaquette and Lie components fixed above, with the linear centered-curvature test d_{1} on link logarithms, counting normalization, and the metric before coupling rescaling.

One reflection-cell geometry must resolve a product of fields, while another must bound the individual insertions when their positions are moved. Type A compares a finite product with its free cumulant. Type B bounds a single insertion. In units of r_{k}, the placements in any one tile have a fixed positive minimum maximum-norm separation and bounded diameter. Take the periods large enough for the required cells and stencils throughout. Let σ = a_{k}L^{j_{2}} be the physical cell side. Choose the step counts by

```text
case         size prescription        inserts per tile
A         L^{j_{1}} ∈ [p^{d}R_{f}, Lp^{d}R_{f})      ≤ m_{∗}
B    L^{j_{2}} ∈ (c_{0}R_{f}p^{−η_{1}}/L, c_{0}R_{f}p^{−η_{1}}]      1.
```

In both cases, require L^{j_{2}−j_{1}} ∈ [M_{k}^{20}, LM_{k}^{20}). The type-A exponent d > 0 is any sufficiently large value needed for its estimate, with no minimality requirement. The exponent η_{1} ≥ 0 is fixed, and c_{0} > 0 is chosen for the geometry and may be made arbitrarily small for a use. Choose ν sufficiently large after these demands; the allowed constants in the comparison length may depend on these choices. Always include type B with η_{1} = 0.

The intermediate polynomials can now be used to choose comparison bases for the already constructed lattice fields. Point and averaged transport have different matching rules. We therefore match the same polynomial separately in the two conventions.

The comparison so far used specified placements in reflection cells. To test continuum distributions of the point-normalized Ξ fields we interpolate the positions of the actual bare insertions. Other slots may remain fixed at their prescribed averages. The slab calculation keeps both spin parities throughout this interpolation. In one chosen time axis, require the gaps in the word to be at least c_{2}r_{k}p^{−τ}, with fixed c_{2} > 0 and τ ≥ 0. Retain the oriented stencil lifts and antiperiodic seam, and take the period large enough for all fits. Choose a type-B bound with η_{1} ≥ τ, its pitch and margin small enough to place disjoint strict slabs around the insertions, leaving gaps of that same order and containing every stencil or checked average with adequate margins. All these fits may be made on the fine regulating grid. A point bound can be translated to an arbitrary fitting fine placement; an average keeps its stipulated alignment by centering its slab at the specified position. We establish the required trace estimate on these configurations.

Choose τ after those bounds and the desired accuracy, then choose the larger η_{1} for interpolation and then b_{0}. Fix the sufficiently large type-A exponent d and the remaining finite power requirements for p before taking ν sufficiently large after these choices, and then impose all delays for that measurement. At each fixed observation, sufficiently fine cutoff and volume admit the stated geometries and estimates, including the lattice integration weights in the strips; ordinary Riemann bounds may use a strictly larger strip margin. The continuum separated distributions of the point-normalized system therefore have the weak free comparison to any required fixed power when tested in the rescaled position units r_{k}. Take the cutoff and volume limits first for each application, and only then an increasing sequence of observation levels if used. The distributional estimate may use the supremum norm of the test on its designated compact, or a higher C norm with its stipulated orders. In particular, it transfers the required nonsingularity to the point-normalized fields in the continuum hierarchy.

### 107. Physical field spaces and their derivatives

[November, p. 856](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=856)

The preceding arguments have given exact null directions and a short-distance comparison with free fields. Together they determine the rank of the physical field space. We must also identify its position derivatives before using it for the mass measurement and the covariance identities. Throughout, use the full spaces 𝒫_{D} of off-shell coefficient columns at the reference scale, or their indicated transported versions, with the complete graded field systems. Point normalization and averaged normalization refer to the two conventions that fix these reference coefficients by point transport and averaged transport, respectively. All assertions about field classes and their spaces are understood in correlation tests with arbitrary spectators from the indicated hierarchy on its separated domain. When a new normalization convention is introduced, we prove that its fields belong to this same physical hierarchy. Retain the specified flavor and conjugation laws and all corresponding permutations, carrying the averaging powers and residue offsets as required.

Lemma 107.1 (Rank and comparison bases). The continuum fields obtained from point normalization have physical rank exactly dim W_{D}^{0}. The same rank statement holds in each corresponding system for discrete coordinate symmetries, parity, charge, flavor and reality; the kernel for point normalization is the limit of ℰ_{D,N,R}. Every stipulated averaging convention defines a surjective limit map from its copy of 𝒫_{D}, with the same reference-size convention, into the physical quotient W_{D} of the fields obtained from point normalization. Its kernel has the same dimension as the point kernel and equals ℰ_{D}^{H}, the limit of its matched null subspaces. This map is identified through limiting correlation tests of the literal point placements of lattice fields normalized by averaged transport.

Projection in the comparison frames. On the full Ξ^{H} basis at k, including the free relation directions, the physical map is represented by projection along its limiting matched null subspace; its matrix approximates, at the stated accuracy, the free-quotient projection to the chosen free complement. This follows by applying the same test matrices and comparisons to every column. The assertion is in the Ξ^{H} frame; it need not hold in the full frame of weighted coefficients at the observation spacing with index k before these normalizations. At each fixed k, comparison of the cutoff null subspaces in the Ξ frames, with the prescribed power accuracy and accompanying bounds from this test matrix, may use any further finite-cutoff delay required by that observation. In particular, the cutoff subspaces in either convention have the same proximity estimate in the Ξ coordinates. The argument also applies to component systems in which H varies among components, for example under permutations of axis-stencil types with their powers carried along; each component uses its own indicated ℰ_{D}^{H} and test matrix. The same conclusions hold on direct sums of these point and averaged component systems, including equivariant families under the indicated compact symmetries.

A field tested through one engineering weight must represent the same observable when more jets are admitted. The identity of the field slots gives inclusions from W_{D} to W_{D′} whenever D′ > D. A position derivative can be identified by the same procedure after raising the weight by one, and therefore takes values in W_{D+1}.

### 108. PCAC determination of the selected unequal masses

[November, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=863)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. Bochicchio and collaborators analyzed the axial Ward identity and the subtractions required by the Wilson term [69]. We first derive the identity with our choice of fields. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. An equal-weight fit to one axial coefficient for each of the fifteen unordered flavor pairs determines the six renormalized quark masses of Theorem 96.1 at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

We begin with an exact formula in the original finite theory, before any projection onto calibrated fields. Throughout this subsection the action, all sea masses, and the field normalizations are held fixed when a Ward variation is taken. In particular no derivative of a tuned action or of its partition function is part of that variation.

After all initial-stage choices and bounds, take the fixed common coupling ḡ sufficiently small. In this section write g = ḡ and p = p_{0}, except inside a step where its local notation is used. Every estimate involving powers of g or o(1) in this fixed-stage notation holds for sufficiently large β̄, uniformly over the cutoffs and periods in the comparisons after that choice, with periods allowed sufficiently large after β̄, N. Include all resulting fixed-scale projection limits in the same extraction.

An exact variation acts on the entire density with the other insertions already present. Its integral vanishes. For the mass test we need to know how close the observation coordinates of its matched field lie to the physical null subspace. The weak comparison gives the following estimate on any admitted plateau of the specified kind. Let k be its weak observation level, with parameters g_{k}, p_{k}, ℓ, and choose q = k + ⌈A log(1/g_{k})/ log L⌉ with any sufficiently large fixed multiplier for that use. One may use ĝ_{k} or a comparable coupling instead, including in the preceding definition of q. Choose the delay and plateau length so that the weak comparison and all marker estimates apply throughout this interval. Whenever the interval is used in a limiting construction, choose q independently of N, R; comparison with g_{k} may then shift its length by a bounded number of steps. Work in the limiting hierarchy for these comparisons.

To distinguish mass sums from mass differences we need separate variations of the column and barred fermions. For flavors a ≠ b define the following two even equation derivations at level q. Set A = J_{5} ⊗ e_{ab}, using A for this internal matrix only inside these operators. At site x, ℒ_{x}^{c} varies ψ ↦ Aψ and leaves barred fields fixed, while ℒ_{x}^{b} varies ψ̄ ↦ ψ̄A and leaves column fields fixed. Color is unchanged, and the variation of each held field is zero. Each operation is gauge invariant and its result integrates to zero because the corresponding spin trace vanishes, by a change of variables or finite-dimensional Berezin integration by parts. This remains true on densities with other markers and for products of the operations in the preceding estimate. Use dimension four for these markers and the common averaging powers r = (2, 2, 2, 2).

Use the same exceptional merger estimates for the resulting words, retaining the gauge arguments, indicators, and compatibility tests. This proves the simultaneous bounds with fixed polynomial allowances in their singleton bounds and radii. On each marker, keep the equation sign when the components are merged, so its singleton projection is exactly that of the signed difference with the matched field. Both hypotheses of the equation estimate therefore hold. Their constants are independent of the interval multiplier, for example under .5ĝ_{0} ≤ ĝ_{q} ≤ 2ĝ_{0} and the stipulated delays. Taking A sufficiently large gives any fixed power of g in the terminal-coordinate distance to the null subspace. The construction uses fixed-level limits and requires no continuous choice of finite-cutoff Gram-test matrices along this interval.

The off-shell channels. At D = 4, the pseudoscalar channel with vector-torus charge that of ψ̄_{a}ψ_{b} has exactly three off-shell multiplicity coordinates. In unweighted jet notation they are

```text
P_{ab} = ψ̄_{a}J_{5}ψ_{b},     L_{ab} = (∂_{μ}ψ̄_{a})γ_{μ}J_{5}ψ_{b},     R_{ab} = ψ̄_{a}γ_{μ}J_{5}∂_{μ}ψ_{b}.
```

These are radial-gauge expressions for covariant derivative slots, with no connection at the anchor. Under independent axis flips, an antisymmetrized product of distinct Clifford matrices acquires exactly the corresponding axis signs. With no spin derivative, a pseudoscalar therefore uses J_{5}, proportional to the product of all four matrices; with one derivative, it uses the product missing that derivative’s index. Permutations impose the displayed sums. Gauge invariance and the off-diagonal charge fix the color contraction and flavor labels, and no other slots occur at these weights. In the free quotient, the two weight-four coordinates vanish by the free slash equations, while P_{ab} is nonzero. Impose no common flavor-adjoint multiplicity constraint on the two derivative placements. Lemma 107.1 with this exact symmetry law therefore gives a two-dimensional physical null subspace at the reference level. It uses the isotropic averaging powers at D = 4, and the two equation operations belong to these same covariant families.

The mass fit uses a coefficient at zero total insertion momentum. We therefore sum the off-diagonal equation over insertion sites and retain the open spin endpoints as it passes to coarser lattices.

On the remote uses, where all these guards and arguments are away from seeds, the transport difference is bounded by C_{L}(1 + 𝔯)^{C}t. Use a common axial gauge at the output positions with the full permitted patch sizes. The path lengths are fixed at this transition, both endpoints use the same gauges, and the fine U arguments on the comparison branch are near identity by the chart estimates used in (99.10). The two identity-path contributions therefore cancel exactly. Their antiperiodic reduction signs agree at the endpoints because all paths and ranges lie in the stipulated finite-L period buffers. For the remaining ineligible uses, retain the true bound C_{J}, allowing a fixed-transition power of 1/g against the seed factor for this single marker.

These estimates also hold for the limiting coordinates with the stated period choices and extraction. Use the common extraction for λ and the values in (108.7), always with λ ∈ [1/2, 1]. The equation estimate, including its level-zero form, gives columns in the limiting physical null subspaces with these same bounds, including (108.10). Choose A and the β̄ delay to make the additional errors, for example, of order g^{3}. This uses both the limiting coordinate tests and the verified simultaneous-introduction bounds; conversion between weighted and unweighted coordinates costs at most further powers of p, which are included in the required proximity exponent. Obtain equivariant columns by finite-dimensional projection under the symmetry actions of the null subspace. Every oriented flavor-pair system retains its exact charge and reality conventions.

We now have exact identities for the current divergences in the physical quotient, with their coefficients determined to the required mass accuracy. For the axial and pseudoscalar channels we use the reference fields

```text
𝖠_{μ}^{ab} := 𝒫̃_{3,0}^{[r−e_{μ}]}(h_{0}^{2}(ψ̄_{a}γ_{μ}J_{5}ψ_{b})),     𝖯^{ab} := 𝒫̃_{4,0}^{[r]}(h_{0}^{2}P_{ab}).
```

The factors h_{0}^{2} convert the unweighted jets to the observation-coordinate convention. Let 𝖵_{μ}^{ab}, 𝖯_{V}^{ab} denote the corresponding fields with J_{5} removed. Each current family is nonzero in W_{3}: independent axis flips give the stated count, and the free-quotient rank is exact for every averaging-power assignment. In its off-diagonal channel, the scalar or pseudoscalar in W_{4} is nonzero because the two independent null columns have nonzero weight-four pivots and the channel has the stated rank. It also belongs to the inclusion image of W_{3}, by that channel rank and injectivity of inclusion. All fields retain their multiplicities under discrete-coordinate, spin, and flavor symmetries; their proper rotation laws are verified below.

Proposition 108.1 (The selected masses in the calibrated hierarchy). On the sequence defining the hierarchy, the scalar readings of the blocked Dirac kernel at level zero converge for all six flavors.

For real axial coefficients, if the initial six masses have minimum m_{∗} > 0 and minimum splitting Δ_{∗} > 0, taking η < min{m_{∗}/2, Δ_{∗}/4} preserves both properties. When using this conclusion under perturbation, retain the reality conventions used to prove that the measured coefficients are real; an estimate on a complex quotient alone does not give a real mass. At a fixed finite cutoff with nonzero partition function, the finitely many normalized correlations are continuous in the action and insertion coefficients, so a sufficiently small finite perturbation satisfies this criterion. To use the criterion along an entire cutoff and volume sequence requires uniform estimates on these normalized correlations and a common denominator floor. Continuity at each separate finite cutoff does not supply that uniformity. The lemma transports a finite set of established measurements; it does not transfer the existence of the whole continuum hierarchy to an unrelated choice of microscopic parameters.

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

For a pair with an ordinary nonzero detector, (108.6) gives τ_{n}^{ab} → b_{ab} as soon as B_{n,ab} → b_{ab} and the inserted remainder divided by that detector’s denominator tends to zero. Charge-conjugate tests in the corresponding reversed-pair units give the reversed coefficient. This determines a coefficient from a measurement. To obtain the local identity one must control the remainder with every separated spectator as in (108.21). The fitted identities use the displayed finite density factors. Exact additivity in the original ordinary density units would further require b_{ab} = m_{a}^{ren} + m_{b}^{ren} on every pair.

### 109. Momentum balance with reduced flavor symmetry

[November, p. 878](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=878)

In the free theory the gauge field and each flavor carry a separately conserved stress. In QCD the divergence of the quark stress is related to the color force, as expressed by Tanaka in hadronic matrix elements [72]. Caracciolo and collaborators used Ward identities to normalize the lattice stress tensor [32]. Dalla Brida, Giusti and Pepe formulated normalization conditions for its gluon and quark contributions in lattice QCD [73]. To determine which stresses are conserved in our coupled theory, we compute the rank of divergence on physical tensors. Its kernel singles out one conserved line modulo the identity. Section 110 determines the relative gluon and quark weights of that line at short distances. Here divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same continuum hierarchy.

The flavor masses are distinct, so neutrality is imposed under the surviving vector torus. To compare a tensor divergence with a vector field, use the observation coordinates at level k obtained by averaged normalization. The averaging powers depend on the indices of the tested component,

```text
r_{ν}^{V} = r^{0} − e_{ν},     r_{μν}^{S} = r^{0} − e_{μ} − e_{ν},     r^{0} = (3, 3, 3, 3).
```

Let 𝒮 and 𝒜 be the finite compact-symmetry systems of symmetric and alternating two-index tensors through weight four, with 𝒮 taken modulo the identity tensor. Let 𝒱 be the system of ordinary polar vectors through weight five. These are equivariant families, neutral under the actual vector torus and even under charge conjugation, before quotienting by equations. Both the off-shell components and their physical quotient projections use r^{V} for vectors and r^{S} for tensors, with these powers permuted together with the axes. The conventions of Section 107 apply to these finite components and families; one may complexify the symmetry assertions with their corresponding real forms.

The possible divergences take values in the vector system, where an off-shell direction can disappear upon imposing an equation. The pure-gauge part of 𝒱 has three entries, X_{ν} = ∑_{b} F_{νb} ⋅ ∂_{ν}F_{νb}, Y_{ν} = ∑_{a<b; a,b≠ν} F_{ab} ⋅ ∂_{ν}F_{ab}, e_{g} = ∑_{a,b} F_{νb} ⋅ ∂_{a}F_{ab}. For a derivative off the output axis, the axis patterns require two distinct curvature slots sharing their remaining index. On three distinct indices, the possibilities are F_{νb} ⋅ ∂_{a}F_{ab} and F_{ab} ⋅ ∂_{a}F_{νb}. The definitions and the summed linear Bianchi identity reduce them to the displayed list. The entry e_{g} vanishes by the Maxwell equation but is nonzero off shell; for example, at ν = 0 take only F_{01} = 1 + x_{0}. After this relation, X, Y remain independent. This can be tested on affine free solutions with ν = 0: take either F_{01} = 1 + x_{0}, F_{21} = −x_{2}, or F_{12} = 1 + x_{0}, F_{20} = −x_{1}, with all other independent entries zero. The divergence from the pure-gauge part of 𝒮 has off-shell rank three, using the diagonal tests and the Bianchi identity

```text
∂_{μ}t_{μν}^{g} = e_{g},     t_{μν}^{g} = ∑_{b} F_{μb} ⋅ F_{νb} − 1/4 δ_{μν} ∑_{a,b} F_{ab} ⋅ F_{ab}.
```

At finite volume each translated insertion has its exact zero-total-momentum value, independently of the Taylor approximation. Passing to the limit at fixed k therefore gives equal functional values for equal total densities and proves (109.1). This identity uses the marked density before passing to the physical quotient, where only its class would remain.

To measure momentum exchange we need equation insertions whose coefficients distinguish the gauge and individual flavor contributions. We introduce them by finite changes of variables on the whole density. Their summed identities are then exact for the functionals just constructed. A separate local calculation will resolve the leading gauge and flavor coefficients.

A local change of variables in the full integral gives an equation even when other sources are present. We implement the gauge variation by a finite link shift and the flavor variations by changes of the local Grassmann variables. Keeping them finite allows them to act also on the exceptional terms.

Choose all operations in the stated polar, charge-even, and five-reality families, summing test orientations or averaging with symmetry images to obtain exact covariance. Under charge conjugation, the hop vector is preserved with the stated barred convention: fundamental transports use link conjugation and transpose with endpoint reversal. For the on-site variation, use Cγ_{ν}^{t}C^{−1} = −γ_{ν}. Five-reality uses anticommutation with J_{5} on the on-site term and skew adjointness together with commutation with J_{5} on the hops. The gauge prescription uses the same equivariant color contraction and chord under C, with the derivative directions transformed as well. At finite Δ, include the full required symmetry averages, for example opposite differences on a reflected component with its polar sign. These averages preserve the bounds and the already covariant leading columns. Use the following normalizations on these same families.

Lemma 109.1 (Bounds for the introduced variations). The equation operations ℰ_{g}, ℰ_{i}, ℰ_{a,i} satisfy the hypotheses of the equation estimate in Section 108. Their actual coordinates propagated to k therefore lie within O(g^{u}) of ℰ in the limit, where ℰ is the kernel of the current projection from 𝒱 to the physical quotient. Any required fixed u is obtained by the interval length and delays. At q′, the following singleton bounds hold, with their coordinates retained through the interval to k: • ℰ_{g} has derivative-norm bound 𝔓G_{0}, positive-spin bound o(H_{s}), and gauge coordinates e_{g}+o(1) after division by G_{0}. • Each ℰ_{i} has derivative-norm bound 𝔓H_{s} and coordinates e_{s}^{i}+o(1) after division by H_{s}, with e_{s} taken in flavor i. Each ℰ_{a,i} also has bound 𝔓H_{s}; at weight four, its coordinates divided by H_{s} are B_{ν}^{i} + 𝖡_{ν}^{i} + o(1) multiplied by L^{2}, retaining the engineering factor from both steps. Its other coordinates in these units remain bounded at a fixed transition. • There are further families ℰ̃_{g}, ℰ̃_{i} at q whose total inserted densities equal those of ℰ_{g}, ℰ_{i}, respectively. At q′, ℰ̃_{g} has total derivative-norm bound at most ε_{mix}p^{Q′} for a fixed power and positive-spin bound 𝔓ε_{mix}; each ℰ̃_{i} has total bound 𝔓ε_{mix}. Their spin coordinates divided by ε_{mix} are, respectively, − ∑_{i}U_{∗}^{i} + o(1) and U_{∗}^{i} + o(1). Only singleton estimates are asserted for these further families. All q′ bounds use the present weights and the stated comparisons of p, h on the interval, allowing the indicated fixed-transition constants C_{L}.

Preserving the exceptional-site predicates. A gauge shift could change an exceptional-site test that the existing representation treats as fixed. To preserve these tests, multiply the shift itself, in both terms of the guarded difference, by a wider cutoff. Use the full shift when the guard-stencil chords are, for example, at most 5t_{q}/8, turn it off starting at 3t_{q}/4, and interpolate with a profile taking values between zero and one. Since a chord changes by at most CΔ, the wider cutoff still applies the full shift anywhere the shifted or unshifted guard has support. The guarded operation itself is therefore unchanged. No plaquette changes its status at the actual hard threshold, even while the shift is interpolated. Selector tests at thresholds ≥ t_{q} therefore keep their status as well. Use such shifts only on the disjoint neighborhoods for multiple choices. Every regular or exceptional predicate on the actual link field remains unchanged.

The calculation uses the graded alphabet, with these variation insertions even. At introduction, a regular term needs only a value norm. On its new indicator, all link and spin arguments are internal with the stated final-exceptional-site convention, including selectors and affected rows, so it has a local Borel representative. Outside that indicator one may use the same internal branch formula where appropriate, or a gauge-covariant Borel extension over the compact fibers of the regular test; on the projected regular domain the value is independent of the chosen extension. Gauge covariance follows from the exact transformations of the shifts, paths, and Lie directions with the invariant sphere measure. Measurability uses only bounded real-link and finite variation tests.

These sitewise bounds use the original path supports with their selector queries. They do not assign a cover factor for every possible variation label; the component sums include only encountered labels, each with its own support. For example, a path uses cover contribution C_{L}(1 + length/𝔯). The same argument applies to spin-kinetic paths because they have only two spin letters with their h weights and the prescribed finite local changes.

Apply the positive overlap-tree estimates at q with these radii. Retain the exact old K overlap and exclusion data and the exceptional exponential, possibly with a fixed reduction of its rate. The weighted sitewise sums for selected variation labels, changed-exponent vertices, and exceptional choices have sufficient powers of g, after reducing cover exponents, for example through values between 4 and 1. Include any higher required bounds on unmarked families and on the old normalized-field exceptional and projection terms. Every regular output involving a new variation label has the resulting small value bound, and every exceptional output retains its exponential. More explicitly, enhancing a variation-label bound and then removing the enhancement gives any needed power of g on terms that require it.

Choose periods for all momentum and Taylor tests so that wrapping errors absorb any needed fixed power of g. For each path-jet calculation, use the torus tapers with the same antiperiodic and path conventions at the required test orders. Paths reaching the taper region have exponentially small length tails at fixed transition. Thus the full-cover calculation has the stated finite-period accuracy with no imposed upper bound on the period.

Use the curvature normalization of X and constant spin probes. The one-link variation of D^{q} at identity in a uniform axis direction with generator T determines the coefficient exactly per anchor by translation, since the spin legs carry zero momentum in this test. Retain the same path lifts and period errors. The B_{1}, B_{2} curvature terms in D^{q} depend on the constant potential only through curls and therefore contribute zero. For D_{∗}^{(q)}, each path differentiates to its signed displacement in that axis times T; the slash normalization makes this response Tγ_{μ}. There is no spin-only projection in this leading calculation because X already contains a curvature factor. The spin derivative norm is bounded by 𝔓ε_{mix} on the full paths with their failed-indicator corrections. Those corrections may again be estimated at a smaller temporary radius and then restored after using the exceptional-site factors.

The question is whether gauge momentum and quark momentum can be separately conserved. A free short-distance limit does not decide this question: asymptotic freedom makes the interaction small in precisely the regime in which one can compute. We keep the observation scale fixed in physical units while removing the cutoff and increasing the box. The variation estimates of Lemma 109.1, together with the separated Gram estimates of Lemma 107.1, are used on this same calibrated hierarchy. We first compare the divergence columns before imposing the equations of motion, and then pass to physical matrix elements.

For six flavors the divergence has rank 20 in the coupled hierarchy and 14 in the free comparison. Modulo the identity, the kernel in the neutral, charge-conjugation-even symmetric tensor space through weight four is one-dimensional. Section 110 identifies the short-distance limit of this line along the selected comparison subsequence. A partial stress outside that line has nonzero divergence in the physical field space. By the definition of that quotient, some separated correlation detects its divergence. The mixed rows of (109.2) resolve this change because their errors are small relative to ε_{mix} at the chosen observation.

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

### 110. Charge maps at a puncture

[November, p. 895](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=895)

Choose the real, mean-centered conserved tensor T_{μν} of Section 109. Its overall normalization and its relative gauge and quark weights at short distances are still undetermined. We measure its action by integrating it around a single insertion. To obtain the continuum derivative and rotation maps on all fields, we must show that these fluxes themselves represent physical fields and fix their common scalar normalization. In correlation tests the two fluxes are

```text
(P_{ν}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)F(x) d^{4}y,
(110.1)               (S_{Ω}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)[Ω(y − x)]^{ν}F(x) d^{4}y.
```

Here the puncture may occupy any position in a separated configuration, Ω is skew, and χ_{x} is smooth and compactly supported, equals one near x, and vanishes near every other spectator insertion. Conservation and symmetry on the punctured domain make the tests independent of every cutoff satisfying these conditions.

In the proof of that estimate, the changed initial position affects only initialization and projection to this ancestor. The bounds (106.6) and (106.7), together with the cone estimate, have the same values there. Only point markers are needed; the estimates with the required placement powers remain valid because an offset of at most Ca_{k_{0}} preserves their margins. Consequently (106.10) holds on the ℓ_{0} grid for the offset Ξ^{z} pairs with this k_{0}, ℓ_{0} ancestor comparison. Choose the nonzero free-complement Gram from these tests, rounding the point-pair positions at the ℓ_{0} spacing and choosing their label families independently. Its inverse bound can therefore be included among the fixed choices of the weak test, uniformly over the permitted offsets. This argument does not identify a separate continuum hierarchy for each offset.

As in Section 104, require exact coverage of all exceptional sites in each new support for these assembly operations, while retaining every earlier indicator and bound. A component with any recorded exceptional site has the form of an exceptional K entry. If none are recorded, use the indicator that the entire component is regular; the original coverage and separation conditions require this indicator. Disjoint selections of these components with the same coverage reproduce the full extracted polynomial. In particular, λ^{2} = 0 enforces incompatibility between components that use the two distinct presentations of the same tile, whether the c alternative is present or absent. The map preserves parity, and the even stress marker introduces no additional permutation sign when the pair coefficient is extracted.

For the root sums of all mixed terms, the further coordinate decomposition and regrouping of K terms use the incoming bounds per exceptional site and the same support-power reserves. For an output marked K term, first retain exp(c_{L}p^{2}) per exceptional site together with a spare cover exponent. Subsequent overlap regroupings preserve this factor with a smaller positive constant, because every exceptional site in a union already belongs to a constituent entry. The soft weighted sitewise bounds in the normalized decomposition of a new singleton use the stipulated support and geometry conventions with a sufficiently small λ radius. As usual, extract unit terms separately and include their possible failures of the support tests. The joint bounds at these radii therefore satisfy (104.1). Before restoring the radii, all weighted sitewise sums for terms with such a marker can be bounded, for example, by ĝ_{k}^{4}: they contain the full two-field bounds, or the bound for c, with sufficiently many of the stated radius powers. The same estimate holds per marker because every resulting support includes the center.

The common coefficient is nonzero because the limiting stress direction had unit norm. Its line in the free quotient is therefore spanned by

```text
(110.5)                                    t^{g} + 1/4 ∑_{i} t^{i}.
```

In the flux convention of (110.1) the signed coefficient rz_{g} multiplies t^{0} = −t^{g} − 1/4 ∑_{i}t^{i}. Multiply the physical tensor and both of its fluxes by (rz_{g})^{−1}. On the retained observation subsequence the rescaled stress now has limit t^{0}, and its angular flux has the ordinary Lie rotation on every free sector as its limit.

### 111. No outer torque and exact rotations

[November, p. 904](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=904)

To pass from the stress action at one puncture to a rotation of a whole correlation, we must account for the angular flux through a surface enclosing all insertions. We show first that this flux vanishes for collinear clusters in the infinite-space hierarchy. Comparing smeared low frequencies and using conservation identifies the two contact derivatives whose difference is the torque. This argument uses the real, centered conserved tensor with any overall normalization and applies to all the constructed fields in infinite space. The angular moment is the one in Theorem 39.1 of low-frequency bounds used for this coupled hierarchy. The reflection-character calculation concerns clusters of even total parity, although individual slots may be fermionic. A collinear cluster is a product at distinct positions on one coordinate-axis line through zero, with unit terms allowed, or a finite linear combination of such products on that line.

Lemma 111.1 (Outer angular momentum). For any collinear cluster, the angular flux expectation enclosing all its points, with origin zero and evaluated in the full infinite-space Euclidean hierarchy, vanishes.

For the character systems in this axis, the resulting representation is

```text
σ_{i}(B)f_{AB}(t, x_{⊥}) = ∫ e^{−tE+ip⋅x_{⊥}}dμ_{AB}(E, p),
```

for t larger than a fixed time buffer determined by the cluster shapes. The measures form a positive matrix measure, with transpose indexing allowed in this formula. Construct them by moving the shapes strictly into positive time with the required margins and cancelling the corresponding heat factors. The translation law makes these measures agree for different choices of those times, and the construction gives the stated exponentially weighted integrability on their ranges. If every internal position of each cluster has coordinate zero in this axis, the representation holds for every t > 0; we call this zero spread in the chosen axis. The signed-axis symmetry determines negative times, giving an even or odd time kernel according as the two characters in this direction agree or differ. Only reflection positivity and the proved discrete rotation laws have been used.

Theorem 111.2 (Rotation in the same hierarchy). With the normalization in (110.6), P = D on all physical fields. The maps S_{Ω} represent the rotation Lie algebra and integrate to the proper Spin rotation representation, agreeing with the given lifted signed-coordinate actions and with the indicated Pin extension for improper actions. The smooth separated kernels are fully Euclidean covariant with this spin convention. The stress T is an ordinary tensor under this covariance. The current and scalar families used in (108.11) obey their indicated vector and scalar covariance laws.

Whenever one insertion is strictly extreme along a coordinate axis, its correlations with any other fixed separated spectators are real analytic locally in all its position coordinates. Place the reflection plane in the separating gap. The positive-time buffer for this insertion permits complex variations with the smaller cone bounds, and the matrix element with the entire remaining cluster gives the asserted analyticity. For a negative extreme, use the corresponding reflection or a signed-axis transformation; any reordering uses graded symmetry. The same statement applies to every jet of (111.5), with its required finite derivative system. Each chosen jet is analytic in the moving point’s variables and has all its derivatives zero at the initial configuration. Its vanishing therefore persists along a move that keeps the point extreme in that axis, and so do all the jets.

### 112. Selecting a vacuum without losing local fields

[November, p. 913](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=913)

Yngvason obtained clustering components by ergodic decomposition for Schwinger functions represented by a positive Euclidean-invariant measure [33]. Here vacuum selection must retain the charged and fermionic fields as well as the neutral even fields of W = ⋃_{D}W_{D}. To identify the sectors of a possibly mixed vacuum, choose Euclidean time y with positive unit vector e. A word B at distinct positions with y > 0 gives a vector ψ_{B} in the reflection-positive Hilbert space ℋ of the mixture. Finite linear combinations, including the empty word and both parity sectors, are dense. In terms of the separated hierarchy functional S their inner product is

```text
(ψ_{A}, ψ_{B}) = S((ΘA)B).
```

Here Θ = Θ_{e} reflects the positions and reverses the order of the fields, with the antilinear conjugation J_{E} on their labels. For a lifted rotation g in a plane containing the time axis, including its action on positions,

```text
Θρ(g) = ρ(g^{−1})Θ.
```

This follows from (97.5) and the commutation of proper rotations with K_{5}. The label conjugation J_{E} commutes with proper spatial rotations and satisfies J_{E}^{2} = 1. We write Ω for the unit vector of the empty word, adding the corresponding phase subscript or superscript when needed below. The countable field systems and continuity of their Gram matrices make these Hilbert spaces separable. As in Lemma 111.1, spatial translations U(𝐱) are unitary and forward Euclidean time translations are e^{−tH} for t ≥ 0, with H ≥ 0; both fix Ω.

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

Theorem 113.1 (Relativistic reconstruction). For every character α satisfying (112.3), the local gauge-invariant hierarchy on W with the properties just stated has a Wightman continuation with the following properties.

(4) Every field system present in W in that character persists, together with its separated mass, derivative, and conservation identities. In particular, the calibrated mass coefficients and the stress rank of Proposition 112.3 persist. When specified ordinary mass and interaction measurements meet Proposition 112.4, there is a vacuum with all of those measurements.

Proposition 112.3 thus describe the same real-time fields. For an ordinary pion measurement this last implication uses its identification and nonzero matrix element in the chosen Euclidean state. Reconstruction preserves these data once established; it cannot supply a missing uniform-in-volume pion or stress estimate. This proves the theorem. □

### 114. Assembly of the massive QCD theory

[November, p. 921](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=921)

We now make the common choices in Theorem 96.1. For each cutoff there is one set of bare couplings and one normalized six-flavor Wilson expectation. We use that expectation for all products of the calibrated fields, including the axial currents, pseudoscalars and stresses. The pressure bounds and insertion estimates give one common limit of these correlations. In that limit the fifteen axial ratios determine the masses, and the rank of stress divergence detects the exchange of momentum.

(3) Select the finite lattice theories and take one spacetime limit. Take each sufficiently large cutoff depth N, followed by even periods R sufficiently large for its finite requirements. In particular, at the finitely many retained scales choose R so that the error from using a finite wavelength in the stiffness measurement is at most ε_{cal}/2. Sections 102–103 first select the common-mass trajectory and then the real parameter that splits the masses. The resulting bare masses are already pairwise unequal. The same selection makes all required upper and lower pressure estimates hold simultaneously. Take the common extraction of Section 105 with all later limits of finite coordinate matrices, null spaces, field maps, and distributional tests included on one sequence. There are countably many finite field systems and dense test families. At each fixed scale or fixed observation window chosen independently of N, R, the matrices and subspaces are finite dimensional and satisfy the compactness bounds established above. Include the six normalized spin–color traces of the blocked reference-scale quark kernel, the calibrated axial-current and pseudoscalar correlations for all fifteen flavor pairs, and the separated stress-divergence correlations of Section 109 in this extraction. Every subsequent extraction preserves these limits. We may choose the period to meet every additional finite-volume threshold before extracting. In particular, R may grow with N as rapidly as these finite requirements demand, with β̄ held fixed. Section 107 gives point convergence away from collisions on this spacetime sequence. Only after that limit do we use the assigned observations with r_{k} → 0 and increasingly accurate comparisons. Thus the fields of Theorem 96.1 and the physical mass identities (108.11) belong to one hierarchy with the same reference normalization. The six limiting traces have a positive lower bound and a positive minimum splitting at fixed β̄. Proposition 108.1 bounds the differences between these reference values and the six masses fitted to the axial coefficients. With the masses thus determined, (108.17) sets the scalar and pseudoscalar units in every off-diagonal channel.

(4) Select the vacuum and reconstruct the relativistic theory. Sections 109–112 give the rank of stress divergence, proper Euclidean covariance and the time-slab bounds on the same hierarchy. Lemma 112.2 supplies its vacuum evaluations. Choose a component with one-dimensional vacuum space. In it, use (112.4) to choose a positive reflected denominator for each of the fifteen axial measurements and to detect the nonzero partial-stress divergences. The coefficients of the field identities are common to every component, so these measurements in a single vacuum recover the same six positive, pairwise unequal masses and the same stress-divergence rank. Apply Theorem 113.1 in that component. This proves

Theorem 96.1 in the reference-scale axial scheme.

Comparison with ordinary lattice pions. The six masses in Theorem 96.1 use the reference-scale axial normalization. To recover them from ordinary Wilson pions it suffices that, on the same sequence and in the same units before the finite density rescalings, the fifteen ordinary ratios converge to the corresponding b_{ab} with denominators bounded away from zero. Equation (108.13) then gives the same mass vector. The ordinary local Ward identities require, in addition, convergence of the fields in the specified units and control of the Wilson-term remainder for every separated spectator, as in Proposition 108.3.

To carry the reconstruction over to ordinary pion fields, it would suffice to match their full hierarchy of normalized gauge-invariant correlations to the calibrated hierarchy, in common physical units along the same cutoff and volume subsequence. The comparison must include derivatives of all orders, reflected products and their slab bounds, with the parity and adjunction conventions of Sections 111–113. One could instead verify the hypotheses of Theorem 113.1 directly for those fields. The identification with the calibrated hierarchy remains open.

## VII. Chiral SU(5)

### 115. Overview of Part VII

[November, p. 923](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=923)

Consider an SU(5) gauge field coupled to three generations of left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with no Higgs field. These are the Georgi–Glashow SU(5) representations for the fermions of one Standard Model generation [20]. Wang and Wen proposed a lattice realization of these fifteen Weyl components per generation using a gapped mirror boundary [74]. Here all three generations couple to the same gauge field. We construct a four-dimensional continuum theory of local gauge-invariant observables. Three-point functions of currents that change generation distinguish the left-handed spin contraction from the right-handed one in each color representation. To see the gauge and matter fields interact, we measure a current in one region and a gauge-invariant pseudoscalar quadratic in the curvature in another. We find an open set of spacelike pairs on which their connected correlation is bounded away from zero. Along the same lattice sequence, screening by the fermions reduces the leading coefficient of the fitted inverse squared coupling from 55/3 to 43/3 over long ultraviolet intervals.

Reflection positivity connects these integrals to a physical Hilbert space. Reflect an even observable F into the opposite time half, conjugating its coefficients and exchanging fermion creation and annihilation operators with the prescribed spin phases. Denote the result by ΘF. On an auxiliary lattice integral the two reflected halves can be paired explicitly to give a nonnegative norm. The comparison with the chiral integral becomes exact in the limit for observables a sufficient distance from the reflection plane. If E_{s} denotes the resulting expectation at observing resolution s, then

```text
(115.2)                                  E_{s}((ΘF)F) ≥ 0.
```

In particular the Hilbert-space inner product comes from the same limiting correlations in which we measure the local fields.

Identifying a conserved tensor leaves a physical normalization to be fixed. In the free theory the gauge field and the two matter representations each have a stress tensor. At finite coupling we determine the action of a conserved tensor by surrounding a field with its flux. The total stress is singled out by the requirement that its flux translates the insertions in all three sectors by the same amount. The corresponding angular flux controls rotations. Reflection positivity in different coordinate directions bounds the contribution at large distances, so the rotation of the fields at the insertions is also a rotation of their correlation function. We show that these identities persist in the selected vacuum. The Euclidean correlations of that vacuum then continue to those of local relativistic fields on a positive Hilbert space.

To measure chirality using singlets, take three bilinears in the same color representation, each changing the generation by one in cyclic order. In the free short-distance comparison, only one Wick contraction carries these generation labels around the three insertions. The color trace gives the dimension of the representation. With the spatial axes oriented and the three current components fixed, the corresponding currents of the opposite Weyl representation give the opposite spin trace. Equation (138.11) gives the resulting handedness test in the short-distance three-point functions of the selected vacuum.

Theorem 115.1 (Three-generation chiral observable theory). For every lower bound on the reference inverse squared coupling, there is a common reference value above that bound and a sequence of coupled SU(5) lattices on which the spacing tends to zero and the period tends to infinity. There is a vacuum component with the following properties.

(1) The renormalized gauge-invariant fields of the constructed system through engineering dimension four have separated Euclidean correlations of all orders. The limiting positive-time observables satisfy reflection positivity. The continued correlations determine tempered relativistic vacuum distributions and local fields on a common invariant domain in a positive Hilbert space. The proper orthochronous Poincaré group acts unitarily and strongly continuously, and the fields transform covariantly under this action. The joint spectrum of the translation generators lies in the closed forward cone, and the vacuum spans the translation-invariant subspace of the cyclic representation.

### 116. The lattice theory with three chiral generations

[November, p. 926](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=926)

There is one measure over the gauge links, common to all the fermions. In the overlap formalism, fermion insertions enter as operators between the two filled states [77]. We use the formulation with a fixed reference state [78]. The other state depends on the gauge field, and its phase matters because matrix elements at different gauge fields will be added. We give the finite prescription first. The estimates that allow its cutoff and volume to vary will then refer to this same integral.

Lemma 116.1 (Color and generation indices). The two color representations are irreducible and inequivalent. Their sum, with any generation multiplicities, admits no invariant complex bilinear mass form. In each representation the adjoint occurs once in the space of endomorphisms. An adjoint-valued bilinear containing one conjugated fermion can mix generation indices within either color representation.

Lemma 116.2 (Wilson normalization at the bare scale). The masked action is gauge invariant and is unchanged by translating, permuting, or reversing the lattice axes. In a neighborhood of the identity w(u) − Q(F(u)) = O(‖u − 1‖_{F}^{6}). Its derivatives of orders zero through five at the identity vanish.

The matter sites x form a torus with 2BM_{i}L^{s} sites per direction. The site x reads the gauge field at y = 2x + 𝟏, where 𝟏 = (1, 1, 1, 1). Each fermion hop therefore covers two gauge links. A one-particle state is a function of x with values in spin ℂ^{4} tensored with ℂ^{3}⊗ W, with the site-counting inner product. Use antiperiodic boundary conditions on the matter sites in all four directions. Explicitly, in the periodic coordinate box the forward shift is

```text
(116.6)              (T_{μ}ϕ)(x) = s_{μ}(x) ρ(U_{μ}(2x + 𝟏) U_{μ}(2x + 𝟏 + μ̂)) ϕ(x + μ̂).
```

The sign s_{μ}(x) is −1 on the hop from the last coordinate in direction μ to the first, and +1 on every other hop. Each T_{μ} is unitary and its adjoint is the reverse shift.

Hernández, Jansen and Lüscher proved a uniform Wilson-kernel gap under a sufficiently small plaquette bound and exponential locality of the overlap operator, including its dependence on the gauge links [82]. We first check the gap for the two-link hops in both matter representations. We then estimate sums over the supports of the projector and its link derivatives. These bounds will enter the estimate on the variation of the phase in Proposition 117.4.

Lemma 116.3 (Uniform spectral gap of the Wilson kernel). There are c, C > 0 such that, for every admissible gauge field with sufficiently small plaquette bound, c𝟏 ≤ |H_{W}| ≤ C𝟏 independently of the periods. The same assertion holds when the shifts traverse one link rather than two.

The spectral gap controls the norm of the occupied projection.

In the coupled integral we also vary individual gauge links. To estimate the change in the projection we keep track of the links entering each matrix element of its kernel. A local kernel expansion assigns a list of terms to each matrix entry, whose indices may be site and fiber labels or labels associated with bounded cells. Each term is a function of local operands and carries a site support containing those operands and both indices, connected by lattice steps. Internal indices may be kept in blocks with fixed finite submultiplicative norms, or as scalar entries grouped into tensors when a symmetry acts on the indices. Fixed bounded changes of site convention, including fixed cells and finite fiber extensions, may change the constants accordingly.

The local expansion norm is the sum of the suprema over the row, column, and site in these three expressions. For scalar sums, especially traces, the site-hit bound alone applies: it permits extensive total values while controlling dependence on the positions of the operands. The domain may be restricted, for example to a fixed admissible plaquette set, with the required reserve for derivatives through the stated orders. These bounds apply only to local operand values that arise from an allowed global configuration in the chosen domain.

For a product of two matrix expansions, join the supports at the intermediate index and add their costs. To bound a site hit, assign it to either factor and sum the other factor over its row or column; this gives the submultiplicative value bound at the stated rate, with derivatives controlled by the product rule. Terms may include finite integrals before the estimate is taken. The lists may be countable and are finite per cost and entry in the initial constructions.

Lemma 116.4 (Local bounds for inverses and functional calculus). Let Q be a family of square local matrices with the preceding bounds in site units at a positive rate, on tori of arbitrary size or on the cover with analogous invertibility, and with fixed polynomial bounds on the number of indices within any radius. If the singular values are uniformly bounded above and away from zero, then the inverses have local bounds at a smaller positive rate depending only on those data. The assertion holds through every fixed derivative order for which the inputs have such bounds. The output rate is independent of the derivative order when the input rate is. If the input terms agree under the lifts described above, the output terms agree under those lifts on all sufficiently large periods. These bounds apply to gapped resolvent calculus for Hermitian projections onto separated bands, analytic functions and logarithms on the indicated contours, and compressed inverses after adjoining the identity on the complement.

In particular, the projection P in (116.7) has these local bounds. The same proof gives difference bounds from the resolvent identity when a kernel changes by an error small in this local expansion norm and remains gapped; if two evaluations differ only on a set, every term whose support avoids that set is unchanged. The rate may decrease through a fixed finite sequence of calculations. When a later estimate must be uniform before a length parameter is chosen, that uniformity will be stated separately; the present calculus at fixed parameters does not supply it.

Let ℋ be the finite one-particle Hilbert space and ℱ = ∧ℋ its fermionic Fock space. We use the inner product antilinear in its first argument. For an ordered orthonormal basis (b_{j}) of ℋ, a_{j}^{†} denotes exterior multiplication by b_{j} and a_{j} its adjoint. A projection P determines the one-dimensional subspace det ran P = ∧^{rank P} ran P of ℱ. Choosing a unit vector in this line for each gauge field requires the relative phases between different configurations. The following auxiliary color pairing supplies local nonzero vectors with which to compare those phases.

Lemma 117.2 gives nonzero projections on admissible gauge fields for covariantly slow auxiliary frames, and Lemma 117.3 supplies the logarithms of their transitions that we average in fixing the phase (117.12).

### 117. Fixing the phase of the chiral determinant

[November, p. 933](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=933)

Lüscher’s integrability condition for a Weyl measure relates the phase obtained from a local current along a closed path of gauge fields to the transport of the chiral projector around that path [84]. For compact U(1) he constructed the measure nonperturbatively in the vacuum sector for anomaly-free charges, and in all sectors if, in addition, each odd absolute charge occurs with even multiplicity [85]. For anomaly-free representations of general compact gauge groups he gave a construction to all orders in perturbation theory [86]. Kadoh and Kikukawa constructed a gauge-invariant electroweak lattice measure in every SU(2) topological sector with vanishing U(1) magnetic flux [87]. For the SU(5) multiplet 𝟓̅ ⊕ 𝟏𝟎, Craig constructed a gauge-invariant fermion measure on admissible lattice gauge fields by comparing the overlap projectors at successively finer spacings [88].

Local frames and their measure. A frame a assigns a unit vector of the fundamental ℂ^{5} to every gauge site. Write ‖∇_{U}a‖_{∞} = max_{z,μ}‖U_{μ}(z)a(z +μ̂)−a(z)‖. The phase construction requires many frames with small ‖∇_{U}a‖_{∞} for the same U. It also requires paths between frames on which the paired Fock vectors remain nonzero. We give the same auxiliary unit vectors two roles. They define a probability measure on frames, and they provide common endpoints for the comparison paths. The bounds below depend on the maximum plaquette deviation ϵ in operator norm, in the fundamental and matter representations. The plaquette restriction on the gauge links ensures both bounds after reducing the bare threshold, since both representations are Lipschitz on the compact group.

Lemma 117.1 (Uniform local frames). There is a constant δ > 0, independent of H and of the volume, for which the following assertions hold. One can assign the unit vectors so that every interpolation (117.1) in the assigned rows obeys

```text
(117.2)         ‖Y (z)‖ ≥ δ − 7u,     ‖∇_{U}Y ‖_{∞} ≤ 14(w^{−1} + 3u),     u = 320H^{2}ϵ.
```

The assignments can be extended by a common row for up to six admissible arrays. An initial frame a with ‖∇_{U}a‖_{∞} < p can also be included. In this case use a row fixed to its values at the centers, impose the chain tests only on chains containing at most one member of this fixed row, and interpolate from a(z) to Y (z) in the other rows. The unnormalized interpolation then has norm at least δ − 7u − 28Hp.

Proposition 117.4 (Variation at one gauge link). Let ∂_{e} differentiate a single oriented gauge link e in a unit Lie-algebra direction by left multiplication. On the open domain of strictly admissible links the normalized state has derivative

```text
(117.15)                    ∂_{e}Ψ = d_{e}Ψ + dΓ([∂_{e}P, P])Ψ,     d_{e} ∈ iℝ,
```

where dΓ is the infinitesimal exterior-power action. The matrix [∂_{e}P, P] and scalar d_{e} have expansions on connected sets S containing e. In each expansion the sum of the bounds on the terms and their link derivatives through order six, weighted by e^{c|S|}, is uniformly bounded for some c > 0.

Lemma 116.4 has finite kernel sum at some c > 0, as does C: each site block of C depends smoothly only on its fixed 8B-neighborhood. The first step is to retain an exponential connected-support bound when taking the inverse in (117.6). Set Z = 1 − C^{∗}D(C). Then ‖Z‖_{op} ≤ 1/3, and Z has finite weighted kernel sum at rate c. The same argument below applies on a nearby affine path to Z(t) = 1−C_{a}^{∗}D(C(t)), with bound 1/3+1/4 < 1; there one may use any fixed larger number below one in place of 1/2.

### 118. Lattice measurements and the exact change of resolution

[November, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=941)

We can now evaluate insertions. Let A(U, V ) be an operator on the finite Fock space with bounded measurable coefficients of the two link configurations. The second link argument will enter when short-distance fluctuations are integrated out. At the bare scale both arguments equal U wherever the density is nonzero. An elementary fermion operator creates a positive-spin mode with a^{†}(u) or removes a negative-spin mode with its usual annihilation operator a(v). A mode index specifies the matter site, the color representation and a basis vector in it, the generation and the spin component. Products retain their indicated order. The gauge-invariant observables used for reconstruction belong to the even part of the algebra generated by these operators and local link coefficients.

Lemma 118.1 (Finite insertion algebra). Two even insertions in this algebra commute, including when their site supports intersect. Gauge-invariant insertions are well defined under independent changes of gauge frame at the sites of the torus.

A single fine gauge configuration enters (118.1). At a coarser resolution one must be able to evaluate fermion kernels even when a few of the coarse plaquettes have large curvature. We keep the measured links U in the action and the tests for large fields. For the fermion kernels we also need links U_{∗} whose curvature stays in the domain of the small-field construction. It matters which two fields occur together in an integral. In particular, the construction specifies their joint law, whereas specifying their marginal laws would leave some of the correlation functions undetermined.

In a tie take the first minimizer in a fixed ordering of the sites. This selects the tag measurably for every array and commutes with lattice symmetries whenever the priorities are distinct. For |D_{e}| = m, that priority has distribution function 1−(1−t′)^{m} at t′ ∈ [0, 1]; applying the distribution function therefore gives a uniform draw from which to sample a finite list of repair instructions with its prescribed probabilities. The symmetry in the same tag fixes their orientation. These choices are made after transforming U by the site frames and the transformation is undone at the end. Links whose windows meet the same marked component therefore use the same repair record wherever their D_{e}’s agree.

Definition 118.3 (Local insertions). On the finite torus, an insertion supported in a set S of gauge sites is a bounded measurable Fock operator F(U, V ) with the following two properties. Its value depends on the two link arguments only on bonds with both endpoints in S. At each fixed pair it belongs to the span of ordered words in a^{†}(u) on positive spin and a(v) on negative spin, with matter sites x whose gauge nodes 2x + 𝟏 lie in S. Here a(v) is antilinear in the mode v. The parity of a homogeneous insertion is the parity of its word lengths.

Lemma 118.1 applies at fixed (U, V ), including when two even insertions have common sites.

Before integration the chiral weight is naturally a vector in Fock space. Linear blocking can act on that vector prior to its contraction with any insertion. This permits the same effective density to be used for all the observables at a given resolution. We give its normal form, including its values when some plaquettes have crossed the small-curvature threshold.

At neighboring resolutions, write x = (U, ι) for the coarse integration variable and y = (V, κ) for the fine one. An RG step first relates the gauge fields with the normalized kernel of Section 7.1. Coupled to this kernel is a linear map from the finer Fock space to the coarser one. Two elementary properties of that map underlie exact blocking. It preserves the filled bra used in the partition function, and a coarse fermion insertion can be carried through it by substituting fine fermion modes. We give its definition so that both statements can be checked on arbitrary fine kets.

Proposition 118.6 (Exact transfer of insertions). The map T_{s} is linear, carries the unit to itself, and satisfies

```text
(118.17)                       Z_{s} = Z_{s+1},     E_{s}^{ik}(F) = E_{s+1}^{ik}(T_{s}F)
```

on the finite histories where the normalized readings are defined.

The same transfer intertwines reflections in a coordinate hyperplane. If θ_{μ,t} acts on coarse insertions by reflecting their two link arguments and conjugating their Fock operators by the fermionic reflection, its fine counterpart has intercept Lt in fine site units. Thus

```text
(118.18)                             T_{s}(θ_{μ,t}F) = θ_{μ,Lt}(T_{s}F).
```

To check this, apply the reflection to the sampling variables in (118.16). Reflection sends each forest and its height data to the reflected forest, preserving their counting measure. Reflection covariance of the repair and coarse link laws preserves the distributions of their outputs, including the common choices at shared endpoints. The coordinate paths are permuted, reversing transports when the orientation reverses. The two spin blocks and their adjoints in (118.14) then give the reflected CAR substitution for each letter. Conjugation by the fermionic reflection is antilinear and multiplicative, so the substitutions agree on the ordered word. The logarithms used in constructing these substitutions lie in the common exponential chart by the threshold choice 2d below its radius; inversion and reflection therefore commute with this prescription. A change of variables proves (118.18) on words and hence on their linear combinations.

### 119. The effective density after one lattice integration

[November, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=956)

For fixed blocking parameters, the integral that produces a coarser density is linear in the incoming Fock state. Its action on local interactions is nonlinear. Even when the incoming interaction is a sum of short-range terms, integrating their exponential couples terms that involve the same fluctuations. In the chiral theory a second effect occurs. The occupied one-particle space changes with the links, so integrating out fine modes changes both the coefficient and the occupied state of the remaining fermions. We keep these two changes separate.

Lemma 118.5 shows that the filled bra pairs this integral to the fine vacuum reading, since the kernel is normalized in the coarse links. The same operation on a marked integrand is used below for local insertions.

The norm must control the number and position of external fermion legs as well as the spatial range of a gauge interaction. Write x for the coarse comparison inverse coupling and ℓ = (11C_{A}/24π^{2}) log L. The fine comparison value is y = x + ℓ. The radii, thresholds and error allowance used at the coarse scale are

```text
(119.4)        b(x) = ⌈(log x)^{2}⌉,     τ(x) = x^{−1/2}e^{(log log x)^{2}},     w(x) = y^{−1/2}τ(x).
```

The radius b(x) is measured in lattice units, unlike the fixed block width B that defines the tori. In particular w(x) is smaller than x^{−1/2} by almost another factor x^{−1/2}. The weaker preliminary estimates used to sum connected clusters below would not by themselves allow arbitrarily many steps with this error.

There are two gauge calculations in a step of the coupled integral. One bounds the curvature on a coarse plaquette even when the underlying fine field fluctuates strongly. The other extracts the first few powers of a weak coarse field from the effective gauge action. The first calculation must apply to every choice of the paths used by the blocking kernel. The second can be carried out near the identity, where those paths determine a smooth predictor. Both use the original gauge variables in the kernel (118.11). The fermion transport and occupied spaces in Section 118.3 depend also on the repaired fields. We keep these factors in the integral throughout the gauge calculation.

Theorem 8.1 bounds this metric above and below and gives exponentially decreasing kernels for it and its inverse, uniformly in the number of preceding steps. At the bare scale Lemma 116.2 identifies the required quadratic term, including its color normalization, with the Wilson quadratic term. At later scales the metric and the transported curvature coefficients are precisely the gauge data entering S_{s} in (118.10).

Theorem 9.1 identifies these Taylor coefficients with a coarse action of the same form. In this identification each curvature is attached to an oriented plaquette. Curvatures appearing in the same contraction are parallel transported along their specified paths to a common site before taking the invariant color contraction. Gauge invariance makes the first unmatched homogeneous coefficient vanish on a gradient in each potential argument. The curvature lift of Theorem 8.1 then rewrites that coefficient with a curl in each argument. At cubic order this determines the new cubic curvature coefficient after subtracting the coarse base action. At quartic order one must first subtract the fourth-order Taylor term of that same cubic interaction, including the variation of its transporters.

The stationary Taylor expansion determines which part of a fermion interaction survives at the next scale. Repeating it requires bounds on its curvature coefficients at a fixed exponential rate. We first choose this rate and a bound for the graph terms linear in curvature. Their bound controls the terms they generate at quadratic order, where a second estimate closes the induction.

Lemma 119.1 (Uniform stationary fermion coefficients). For the prescribed transfer and sufficiently large admissible odd L, there are positive rates a_{1}, a_{2}, a_{I}, bounds R_{1}, R_{2}, R_{I}, R_{u}, and a minimum coarse side with the following property. At each step of a finite history from the bare data on such tori one can choose a pair of curvature rows for 𝖦_{s}, one scalar curvature array for I_{s}, and one real kinetic increment u_{f,s}. On every rooted forest the projected graph matches the stationary transferred graph through degree two at identity links. Through the same degree, I_{s} plus u_{f,s} times the unit gauge kinetic action matches the incoming I_{s+1} evaluated on the stationary field minus the logarithm of the stationary transfer amplitude, with the value at the identity subtracted. The graph rows obey (119.2) at their respective rates and bounds, the scalar has rooted norm at most R_{I} at rate a_{I} as defined below, and |u_{f,s}| ≤ R_{u}. The constants and minimum side are independent of the length of the history.

The two transferred graphs thus agree near the identity. The inherited scalar is gauge invariant, and the compressed overlap has the same scalar in both gauges by the change of frame in the physical wedges. Equivalently, conjugation leaves the trace logarithm of the graph determinant unchanged, and the reference phase gives the same normalized logarithm on the identity branch. Subtracting its identity value removes the choice of additive constant. All resulting jets, and hence their matching by the chosen coarse coefficients, agree on the second slice. Signed coordinate permutations, matter translations and charge conjugation carry a critical germ to the one on the transformed forest with the prescribed action on external indices. The change of gauge just proved identifies it with the original germ at the transformed coarse field. Averaging the coefficient arrays with these finite symmetry transforms therefore preserves the matched jets. It preserves the bounds because distances and coefficient norms are invariant.

Fix the coarse links, the choices of paths in the blocking kernel and the sector of the fine integral. A tree gauge supplies real coordinates on the regular links. The links held fixed near an exceptional region still belong to the compact gauge group and will subsequently be integrated with Haar measure. We first perform the integral on the regular links with these boundary values fixed. The fermion insertion remains a function of the links throughout the change of variables.

Lemma 119.2 (Angle of the two occupied spaces). At fixed L there is δ_{L} > 0, uniform in the history, the forest and the eligible torus, such that on sufficiently small compatible caps and for sufficiently small real D, the map

```text
A = HW|_{ran P} : ran P ⟶ ran H
```

is an isomorphism with least singular value at least δ_{L}. In particular ‖A^{−1}‖_{ran H→ran P} ≤ δ_{L}^{−1}.

### 120. One-step stability of the coupled effective density

[November, p. 975](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=975)

The absolute sum (119.23) controls locality, but treats a marginal change in the kinetic terms as an error. To obtain the stronger estimate at the next scale we extract these terms before paying for the remainder. The gauge test measures the scalar response to a transverse color wave. Choose the common positive frequency q ≤ e^{−L} on the periodic gauge mesh and the antiperiodic fermion mesh of the coarse box, and put

```text
(120.1)       A_{q}(u, μ) = δ_{μ1} (sin(qu_{0}))/q X_{0},     G_{q}(E) = 1/(|Λ_{g}|) d^{2}/(dt^{2}) Re [∑_{o,X} E_{o,X}(e^{tA_{q}})]_{∅}|_{t=0}.
```

Here X_{0} is the fixed nonzero color direction of the transverse kinetic test, |Λ_{g}| counts gauge sites, and the subscript ∅ selects the coefficient without fermion legs. At the identity every regular indicator is one on an open neighborhood, so the formula gives the derivative of the scalar coefficient of the regular exponent.

The short-patch conditions and the two finite-frequency tests serve different parts of the iteration. On a short lift the constant part of a gauge potential is an infinitesimal gauge transformation. The scalar estimate uses this invariance and the vanishing of each short coefficient’s Hessian on pairs of affine directions. For two fermion legs the analogous subtraction uses the vanishing value and first derivative at zero of the projected symbol summed over all short patches. Both subtractions concern terms whose support is small enough for the local expansion. The coupling and wave matrix, however, multiply terms in a density on the entire torus. A residual coefficient on a long patch can contribute to either kinetic reading. Evaluating the full regular array at the common nonzero frequency includes these terms, with an exponentially small allowance for the long supports. Thus a wave normalization chosen in the finite theory must also be reconciled with the short-patch cancellations needed for the next estimate.

Proposition 120.1 (One-step stability for the chiral density). Fix the three-generation regulator and its one-particle transfer. Choose an admissible odd spacing ratio L sufficiently large and the subsequent fermion weight, block width, and reference inverse coupling in the order specified by the local estimates. At any two successive eligible scales of the finite tori, let x be the coarse comparison inverse coupling, y = x + ℓ, and suppose that the actual fine inverse coupling β lies in [0.53y, 1.75y]. Start with a density of the form (118.10) in the gauge and fermion channels of the prescribed bare theory, whose regular and exceptional arrays are covariant under gauge transformations and matter-lattice translations and obey the lifted rotation, reflection and conjugation laws of the finite regulator (on distinct-priority tags where required), with the short-patch normalizations above and ‖(E, K)‖_{y} ≤ 3w(x). At each scale require a gauge side N ≥ N_{0}b, where b is that scale’s radius and N_{0} ≥ 10^{4}(L+1) is large enough for both comparison windows. In particular 10[m_{L}(4b+2)+2b] < N and m_{L}(2b + 1)^{4} ≤ N^{4}. The first inequality puts every short patch inside the centered lift at its anchor. The second ensures that a cover of the whole torus needs at least m_{L} balls. The two threshold levels must have Haar-null boundaries and the common frequency must satisfy (120.1)–(120.2). The estimates are uniform in every such torus and in the number of previous integrations.

The comparison is made on the tested region. Changes in its indicator are kept as separate terms with the required flag or Gaussian tail.

The comparison inverse coupling sets the plaquette threshold used to organize the integrals. Changing it can change which plaquettes the test calls exceptional even when the microscopic action and its physical cutoff stay fixed. For x ≤ y ≤ 4x/3 sufficiently large one has τ(y) ≤ τ(x). To express the original bare density at the tighter threshold, keep the regular array zero. For a given field let F be the sites failing the test at τ(y). Join two sites of F when their radius-4b(y) balls intersect. For each connected component J of this graph put X_{J} = ⋃_{j∈J} B_{4b(y)}(j). Distinct X_{J} are disjoint. Conversely, disjoint patches of this form with connected marked sets covering F necessarily give precisely these components. The coefficient checks the geometry of (X_{J}, J) and tests only the marks in J. Each must fail the tighter cutoff and pass the original one. The patch contains every plaquette touching a mark. At an unmarked site, a plaquette may leave the patch. The separate factor 𝟏_{τ(y),X_{J}∖J} in (118.9) performs that open test, and its union constraint accounts for all marks on the torus.

### 121. The fermion contribution to the gauge kinetic term

[November, p. 985](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=985)

Randjbar-Daemi and Strathdee calculated the one-loop vacuum polarization for chiral lattice overlap fermions and recovered the continuum response at long wavelengths [90]. Here we need an estimate on the sum of the reference fermion increments u_{f,s} in (120.4). Bounding the error in each increment by a constant would allow the error in a long sum to be proportional to its length. We instead measure each increment by the change of a response of the stationary fermion action. The difference between the increment and this change is summable as the lattice is refined, so only the responses at the ends of the sequence enter the final estimate.

The coefficient of the logarithm can be computed at each finite resolution. Write q = π/n_{s}, and vary the external momentum qe_{a} while keeping the gauge polarization along axis 1. The longitudinal cosine and sine waves (a = 1) are infinitesimal periodic gauge transformations of the trivial field.

Lemma 116.1 gives a quadratic trace of 20 per generation for the unit skew generator X. Thus T = −i dρ(X) has tr(T^{2}) = 3 ⋅ 20 = 60.

We next compare J_{s} and J_{s+1} on the prescribed stationary history. Use the stationary transfer at zero trial wave rescaling. Before the Taylor subtractions, multiplication of the finite Slater determinants factors the fine overlap into the stationary transfer determinant and the coarse graph overlap with Ω_{+}. Taking the negative logarithm of their moduli adds the two scalars. By Lemma 119.1 the retained graph and scalar reproduce this factorization through second order at the identity on every stationary forest, with the same extracted coefficient u_{f,s}. This equality of Taylor coefficients suffices for the Hessian. Color invariance makes the scalar first derivative at identity vanish, so the second derivative of the fine stationary interpolant drops out of the chain rule. Gauge invariance then makes the Hessian vanish if one argument is a lattice gradient of an infinitesimal gauge parameter.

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

The finite integral gives a volume-order upper bound on the disk. Indeed the complex solution keeps the real part of the reference coupling between 0 and 2x, and the effective interaction stays inside its bounds on the complex domain. After the field-independent constant has been removed, the norm of the effective density is bounded pointwise by e^{MV_{i}} for some finite M depending on x. Product Haar measure and the auxiliary probabilities have total mass one, so this majorant bounds the integral and permits holomorphic integration. We will prove that at each i, for every sufficiently large k,

```text
(123.2)                sup_{|z|<1} |D_{ik}(z)| ≤ e^{MV_{i}},      max_{−1/8≤y≤1/8} |D_{ik}(y)| ≥ e^{−AV_{i}},
```

with the same A at every period. The real point y may initially depend on both i and k.

The favorable twist may depend on the flat connection. Averaging over the finite twist group preserves the integral, and a common phase makes the flat terms nonnegative. We estimate their magnitudes by the change in the logarithm of the full momentum product under a shift of the mesh.

For a configuration in the support of W_{reg}, fixing a tree gauge brings it within O(n^{2}τ) of a configuration with only the four holonomies on the seams. This bound counts the plaquettes needed to compare two paths. Their holonomies commute up to O(n^{2}τ) by the same estimate on a winding square. Four almost commuting special unitary matrices of fixed dimension can be put within Ct of four simultaneously diagonal ones if the commutators are at most ct^{ν}, for constants c, C > 0 and a finite ν. One obtains the power by grouping nearby eigenvalues of one matrix, bounding off-diagonal entries of the others by their commutator divided by the spectral separation, and repeating within the groups. Taking roots of the diagonal holonomies distributes them over the links of each cycle. Thus a gauge can bring the links within Ct of a flat configuration for t = (Cn^{2}τ)^{1/ν}. In particular n^{k}t → 0 for every fixed k.

For the vacuum take T = 1. Apply each center twist to both U and its flat approximation. Multiplication by a central phase preserves their link distance and commutes with the gauge transformation in the comparison. With phase e^{iφ} the real part of the nearly flat overlap is therefore at least −Cn^{8}tA_{∗} for every twist and at least (b − Cn^{8}t)A_{∗} for one of them. The gauge weight and Haar measure are invariant under the twists. Averaging before integrating gives

```text
(123.4)                 Re(e^{iφ}D_{reg}) ≥ (b/5^{4} − Cn^{8}t) IA_{∗} ≥ b/(2 ⋅ 5^{4}) IA_{∗}.
```

### 124. Lattice measurements at fixed period and in infinite volume

[November, p. 1003](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1003)

Fix a resolution s and a finite set S on the covering lattice. A local insertion F is a finite sum of even fermion words on S, with bounded Borel coefficients depending on the original and repaired links there. On a torus its coefficients read the periodic lifts of both link fields. Each fermion slot carries its own antiperiodic sign. If its covering matter site is y = ȳ +nk, with ȳ in the fundamental cell, n the matter side and k ∈ ℤ^{4}, then its creation or removal acts at ȳ with the factor (−1)^{∑_{μ}k_{μ}}, as in Definition 118.3 and the lift following it. Write ‖F‖_{∞} for the supremum of its operator norm over the link arguments and compatible sizes. On a patch without periodic identifications the distinct ordered monomials are linearly independent: acting on the occupation vector with the plus slots empty and the minus slots filled sends them to distinct occupation vectors. Thus the supremum of each coefficient is bounded by ‖F‖_{∞}, and the sum of these finitely many suprema bounds the operator norm. We use all local even tests in the estimates, including those with open color indices. Gauge singlets give the physical observables.

Lemma 124.2 (Finite approximation of the local transfer). Fix s, S and η > 0. There are finitely many insertions F_{j} in the unit ball on S such that every F in that ball has a representative F_{j} with

```text
sup_{i,k} ‖T_{s}^{ik}(F − F_{j})‖_{∞} < η.
```

Here and below the supremum is over the sufficiently large admissible histories. There is also a common finite Borel partition of the output link arguments on S^{+} on each of whose cells every coefficient of T_{s}^{ik}F varies by less than η, uniformly in those histories and in F in the unit ball.

Their uniform limits therefore agree. Passing to the union handles any two supports for the same insertion. Finite transfer is gauge covariant, and gauge transformations act isometrically on the operator norm. Passing their covariance identity to the uniform limit shows that T_{s} carries gauge singlets to gauge singlets.

### 125. Reflection positivity of the continuum limit

[November, p. 1007](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1007)

Kikukawa and Usui proved link-reflection positivity for free overlap Dirac fermions and, in the Weyl case, for observables generated by the projected fields q = P_{−}ψ and q̄ = ψ̄P_{+} [91]. We use this restricted fermion algebra. For the interacting SU(5) theory, we establish reflection positivity of its continuum correlations by the auxiliary-integral comparison below. Creutz showed that a hard admissibility cutoff precludes a positive one-step transfer matrix for a pure gauge theory whose nonnegative single-plaquette weight is analytic near the identity and piecewise smooth elsewhere [92].

Our reflection planes pass through gauge sites. The chiral numerator has a phase even for a gauge-invariant insertion. We first evolve a paired state for a finite auxiliary time. Reflection then splits its integral into conjugate amplitudes (Lemma 125.1). Comparing the normalized auxiliary and physical integrals in Lemma 125.2 gives positivity of the limiting physical functional on even local insertions with the prescribed support margin (Proposition 125.3). The time used to prepare the paired state is independent of the spacetime direction chosen as Euclidean time.

Lemma 125.1 (Positive reflected forms for the auxiliary integral). At a finite admissible volume and bare cutoff of the auxiliary theory, let 𝒩̃ denote its unnormalized integral. For bounded even insertions F, G supported in ℬ(p, 0),

```text
(125.3)       𝒩̃((Θ_{p}F)G) = lim_{l→∞} ∑_{α,β} ∫ \overline{K_{l}[F]_{αβ}(x_{0}, x_{1})}K_{l}[G]_{αβ}(x_{0}, x_{1}) dν(x_{0})dν(x_{1}).
```

The kernels K_{l} are the one-half amplitudes for l auxiliary time slices. The two channel indices record the fermion hops at the two boundary planes. In particular 𝒩̃((Θ_{p}F)F) ≥ 0.

The auxiliary bare coupling is tuned below. The plaquette threshold is fixed by the comparison value x_{N}. The scalar w includes the admissible gauge weight, the frame-sampling weight and the exponential of the short-range frame subtraction. In particular the expectation uses the frame and links in the same draw. In the frame representation the integral is over product Haar measure and the auxiliary sampling coordinates, with their weights in w. The two link arguments of a bare insertion agree on the admissible set; the integrand vanishes outside it.

Multiply each half matrix element by w_{+} and integrate its interior variables; these are the kernels K_{l} in (125.3). The product probability laws on the independent links and sampling variables permit this order of integration. Boundary variables at the two planes give x_{0}, x_{1} with their product marginal; equivalently one may draw two full product samples and use only the coordinates of the appropriate plane in each. At fixed cutoff the matrices are finite, weights and insertions are bounded measurable functions, and the kernels are square integrable. Interchanging the finite channel sums and the integrals is therefore legitimate.

The Gram representation is a statement about the auxiliary integral at the cutoff. We must show that it determines the sign of the physical correlations at fixed resolution. This requires an auxiliary sequence that actually enters the domain of the physical RG estimates. We first construct it at finite cutoff, then compare the two normalized integrals.

The local interaction of the auxiliary bare state. To compare the two integrals we first express the auxiliary vector at the bare cutoff in the particle and hole coordinates of the physical vector. Put P = 1_{(0,∞)}(H_{W}). For a supported frame a, the component v_{a} of 𝒫(C_{a}) with the occupied space filled is nonzero by (117.6). Relative to this component the pair vector is an exponential of a quadratic expression in particle and hole creation operators. Indeed, expanding that exponential gives the Pfaffian minors of C_{a} divided by the Pfaffian of its occupied block. This follows by eliminating the invertible occupied block in the skew pairing matrix. The hole–hole coefficient uses the inverse occupied pairing, the mixed coefficient uses its product with the off-diagonal block, and the particle–particle coefficient is the resulting Schur complement. Each hole removes one positive energy and each particle adds one negative energy. If D_{u}(U, a) denotes the quadratic expression after heat evolution, the exact vector identity is therefore

```text
Γ(e^{uH_{W}})𝒫(C_{a}) = e^{u Tr(H_{W}P)}e^{D_{u}(U,a)}v_{a}.
```

Each leg of D_{u} carries e^{−u|H_{W}|} or its conjugate on the hole space. The trace term, which grows with u, multiplies the filled vector and must be kept.

The gap suppresses excitations away from the occupied line as u grows. The scalar left after the cellwise subtraction depends on the links and the sampled frame through both its modulus and its phase. We estimate this residual factor along with the excitations and retain the trace contribution to the gauge interaction and its normalization.

The fixed width B makes the subtraction local on either side of a reflection plane. The growing radius b(x_{N}) of (119.4) will be used below to estimate the bare interaction. We first estimate the error of the cell subtraction at fixed orientation. For |S| ≤ s_{B}, transport the folded input into the gauge of the unrestricted one on the collar. The discrepancy on each link is bounded by the plaquette cap times the number of plaquettes filling the loop between the two coordinate paths.

At fixed B this number is bounded. The same transport aligns all the face samples entering each interpolant. Its numerator is a sum of transported samples and its normalization is bounded away from zero on the support of the law. The site vectors therefore approach one another uniformly as the cap decreases, and so do their pairing matrices by uniform continuity on the unit sphere. At most 4|S| links and 2|S| site pairings enter a short increment. Thus, for any prescribed ε_{B} > 0, the cap can be decreased at this B so that the sum of their discrepancies is at most ε_{B}. Gauge invariance of the local trace term and its difference bound above give an error at most k_{S}ε_{B}. This bound holds for each comparison frame and common row, so integrating their normalized laws preserves it.

On the upper steps the absolute local expansions converge uniformly on the product of trial intervals and matrix balls. Evaluate each step at its trial matrix. The projected Taylor coefficient of its two-leg part gives the output matrix, and the scalar quadratic coefficient gives the shift. The terms depend continuously on the input, including this matrix. The uniform bounds on their derivatives give continuous jets, for example by approximating them uniformly by finite differences. The same expansion gives continuity at each regular input and of the exceptional coefficients at fixed tags and links. Induction from the bare pair therefore gives continuous readings at each upper step and a continuous evaluated density at J when the common scalar is set to zero.

For a lower step, first push the incoming density with a prescribed continuous, bounded wave matrix. At fixed volume the incoming weights have a common integrable bound by the local norm estimates and the bound on their scalar offsets. The plaquette cutoffs depend only on the comparison couplings and their boundary levels have measure zero. Dominated convergence gives continuity of the push at every coarse configuration off the threshold boundaries, including configurations with flagged plaquettes. At the identity-link configuration the vacuum component is nonzero. Division by this component and projection onto the particle–hole block give the two-leg coefficient after subtraction of the known reference block. Its finite momentum reading (120.2) is thus continuous at any fixed trial wave matrix. The canonical lower wave fit maps its ball into itself with a contraction constant uniform in the trial parameters. Its successive iterates converge uniformly to the fitted matrix, which is therefore continuous. We may now evaluate the push at this fitted wave matrix.

Return the measured shifts at every step and the measured fermion normalizations at the upper steps. They satisfy exactly the bounds defining the trial product, which is compact, convex and finite dimensional. Brouwer’s theorem gives a fixed point. The equalities Δ_{j} = e_{j} now give the actual coupling equation at every step; at the upper steps the trial and fitted fermion matrices agree as well. At the lower steps use the fermion matrices already determined by the canonical step. Finally add the field-independent logarithm at J from the upper integration to every lower logarithm. The unnormalized transfer is linear in the incoming density, so this multiplies each lower density by the same scalar and makes the densities at J agree including their normalization. We have obtained a single auxiliary history with the positive bare form (125.3), the physical reference target, and the same one-step prescription as the physical history below J.

After the auxiliary history has reached the ordinary RG regime, most of the remaining steps use a common prescription. Their contraction suppresses the difference between the two theories fast enough to survive normalization in a growing box.

Lemma 125.2 (Finite normalized comparison). Fix the observing resolution s and let the two finite histories constructed above have the same period and reference coupling. At each retained period M = M_{i}, take depths N = n_{k} past the thresholds for the physical partition bound and the auxiliary history. For sufficiently large N in this range the auxiliary partition function is positive. The following estimates hold eventually at fixed period and uniformly in the range M^{5} ≤ N subject to those thresholds. Write f, d and \widetilde{f,} d̃ for the physical and auxiliary densities and their vacuum integrals, respectively, after removing the field-independent factors. There exist constants C_{s}, C′_{s} independent of i, k such that

```text
‖f/d − \widetilde{f/}d̃‖_{∞} ≤ C_{s} exp{C′_{s}M^{4} − (log 2)J_{k}},
```

where J_{k} is the depth J of (125.5) for cutoff n_{k}. Both normalized densities have supremum norm at most e^{C_{s}V}, with V = (4BML^{s})^{4} and an enlarged C_{s}. For a sufficiently large fixed margin b, the normalized auxiliary functional is reflection positive on even insertions in ℬ(p, b) for every allowed plane p.

Field-independent factors cancel within each normalized reading. The physical lower bound controls division once the error in the reassembled density, including its exponential volume cost, is smaller than the physical denominator. The auxiliary Gram integral then has strictly positive vacuum value.

Proposition 125.3 (Reflection positivity of the limiting local functional). At fixed observing resolution s, let p ∈ 4Bℤ be a reflection plane and choose a margin b large enough to retain all links and auxiliary draws used by an RG transfer of an insertion. For every finite family F_{1}, . . . , F_{d} of admissible even local insertions on the covering lattice supported in x_{j} ≥ p + b,

```text
(125.11)                             [E_{s}((Θ_{p}F_{a})F_{c})]_{a,c=1}^{d} ⪰ 0.
```

The matrix entries are limits of the normalized physical matrix elements.

Polarization gives the limiting off-diagonal pairings without a limit for the individual half-amplitudes. Quotienting by the null vectors gives the Hilbert norm. Its consistency across spacings uses the reflection margin and convergence of the transfer on local tests.

Observations at different lattice spacings must give vectors in the same Hilbert space if Euclidean evolution is to be defined between them. Choose a plane whose coordinate in gauge links at the coarsest resolution is p_{0} ∈ 4Bℤ. Its physical coordinate is h_{0}p_{0}, and its coordinate in gauge links at resolution s is p_{s} = L^{s}p_{0}. At this resolution form the space of even insertions with finite support in x_{j} ≥ p_{s} + b.

Proposition 125.4 (Axial evolution). On ℋ_{j} translations of the insertion farther into the positive half, initially through even multiples of the reflection-grid translation, extend to a strongly continuous semigroup e^{−tH_{j}}, t ≥ 0, with H_{j} ≥ 0 and H_{j}Ω = 0.

A test observed at resolution s can act on a state prepared at a much finer resolution. We need an operator bound that survives this change of resolution. Reflection gives the bound by comparing configurations with different numbers of copies of the test.

Lemma 125.5 (Bounded insertion in a time slab). Fix an axis j and take the chosen reflecting plane as the origin of the physical time coordinate t = x_{j}^{phys}−h_{0}p_{0}. Fix a resolution s and a physical width u = 16Bwh_{s}, with w a positive integer. Let F be a bounded eligible even insertion of finite support between times 0 and u, with the reflection margin bh_{s} at both ends. For every positive-time test G, the rule

```text
(125.12)              X_{j}(F; u)[G] = [F τ_{u}G],     X_{j}(F; u)^{∗} = X_{j}(Θ_{u/2}F; u)
```

defines a bounded operator on the reflection Hilbert space. A gauge-invariant insertion preserves the subspace generated by gauge-invariant tests. Here τ_{u} translates forward by u, Θ_{u/2} reflects about t = u/2, and the product is taken after transferring both tests to a common resolution. For support in a fixed finite set S, the operator norm is at most C_{s,u,S}‖F‖_{∞}, independently of the resolution at which the state is prepared.

### 126. Transporting local insertions through the lattice integrations

[November, p. 1022](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1022)

The local fields will be specified by measurements on the lattice. A measurement at a prescribed resolution must give the same answer when evaluated on a finer lattice and carried through the intervening integrations. The density identity (119.3) tells us how to transport a measurement in the presence of a source. To use it in the reverse direction, we must find fine sources that produce prescribed coarse measurements. Two matters require care. Interactions mix fields of different dimensions, and the integration of a product creates terms that are absent when its factors are integrated separately.

Choose a lattice site o and keep the periodic box large enough that the neighborhoods used below lift to the covering lattice. We read the Taylor coefficients of a local source at the identity connection. Flat links in these Taylor tests mean a representative of its periodic gauge orbit. We separate its scalar value there. For the purely gauge terms the first nonconstant reading is the Hessian, since the gauge group has no invariant linear functional on its

A source at o is carried to the block containing o. Let b = ⌈(log x)^{2}⌉ be the covering radius in gauge-lattice units, where x is the coarse reference inverse coupling in (122.3), y the reference value one step finer, Q(x) = y^{−1}, and p(x) = exp((log log y)^{2}). Write Q_{c} = Q(x) and Q_{f} = Q(y). The coefficient of a unit source is taken in units Q_{f} or Q_{c} on the respective lattice. These are comparable for large x, as are the curvature thresholds τ_{f}, τ_{c}. The geometric weights below use n(X), the connected cover number of the support X at the scale in question.

Apply Cauchy’s formula at z = 0 on circles of radii increasing to one. Every differentiated term contains a fine vertex depending on z, whose support contains o in both the regular and the exceptional arrays. Its coarse support J therefore contains the parent of o. All output legs and all differentiated links lie in J, whose diameter is at most C(1 + b)(1 + n(J)). Passing to third spatial moments, including the through-six tests on the gauge links, therefore costs a fixed polynomial in 1+b and 1+n(J). Lowering the support exponent from 3 to 2 absorbs the latter polynomial. Thus the third-moment cost of the difference between the full marked derivative and the indicated sum of singletons is at most C_{L}y^{−3/2}p(x)^{C}, already of the order allowed in (126.4). The singleton itself still has to be estimated to the accuracy of (126.5).

Consider now the inner range and first suppose n_{i}^{3} < L. The gauge estimate needed here concerns the fine field evaluated in the integrand, with the external coarse field as variable. In a frame based at a let Z(u) be its logarithm on the read links, after the local change of gauge on the fine sites.

These small local profiles have a common admissible comparison with the identity. In each profile put the actual anchored positive links on the inspected edges and the identity on every other edge, with inverse values for reverse orientations. A plaquette at the boundary is a product of at most four entries, each within v of the identity. Its distance from the identity is at most 4v in the invariant group metric. Each comparison of a coarse link with its fine block transport costs at most C_{L}v, by the same product estimate on the finite paths. These bounds also hold along the interpolations U_{e}(t) = exp(t log U_{e}) of all inspected links, 0 ≤ t ≤ 1. Choose v within the fixed caps for the projections and compatible-pair kernels. Each local summand therefore agrees on the completed profiles with its value on the physical field by locality, and its uniform derivative bounds apply along the whole interpolation. This completion is used only for the local kernel; all tests in the fluctuation integral are kept at their physical values.

For each derivative of U_{i}(exp Z), count the arguments acting on U_{i}. If fewer than three are present, expand at flat links up to the first remainder with three arguments. If three or more are present, use the derivative bound directly. The unsubtracted matrix at flat links has w−3 vanishing orders to use in the momentum estimate (126.8). Terms containing a constant gauge direction have the gradient bound above. A single affine transverse direction contributes L^{−2} times the ordinary two-leg factor L^{−3}; at w = 6 its zero-momentum matrix vanishes by the mixed reading, and one further momentum difference supplies the remaining L^{−1}. All other terms, including the Taylor remainder with three gauge arguments, have either a gradient argument or total gauge weight at least three. The estimates hold with a common absolute envelope because the Taylor-subtracted kernel is the same for every source matrix satisfying its moment conditions. Taking absolute values after subtracting this kernel therefore bounds each output entry before summation. The same reasoning applies when the coarse derivatives act on Z.

Choose a homogeneous basis e_{j} of the readings through D, with dimensions d_{j}. Let M_{P} be the matrix of coarse Taylor coefficients obtained by transporting its local representatives, in the new units Q_{c}. Denote the columns after engineering rescaling by W_{j} = L^{d_{j}}(M_{P})_{j}. Equations (126.4) and (126.5) give

```text
(126.18)        ‖W_{j}‖ ≤ C_{0},     ‖P_{d_{j}}W_{j} − He_{j}‖ ≤ η,     P_{D}W_{j} = W_{j},  H = (Q_{f}/Q_{c})H_{τ}.
```

The projection error is bounded by C(1 + log L)^{C}L^{−1+1/1000} and a quantity tending to zero with x for fixed L. For the full column bound one can use C_{0} = C(1+log L)^{C}: separate its leading reading of size Q_{f} and apply the extra-order estimate to the remainder of cost M. Higher-dimensional mixing is allowed in this bound.

Taylor matrix intertwines the same actions. A tagged exceptional component uses its transported minimum-priority site away from priority ties, a set of full tag measure. The coefficient of z_{i}z_{j} on the right differentiates the same fine integral twice. Its common fluctuation terms are essential to a product measurement.

### 127. Inserting a local observable into the effective density

[November, p. 1040](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1040)

A local representative of the Taylor coefficients is an operator on the fermion Fock space. At an intermediate resolution the state on which it acts already contains interactions. We now express the product of the operator and this state in the same form as the density (118.10). This identifies the source to which the transport estimates apply.

The like-letter contractions vanish. For example, the part a^{†}(P|i⟩) of a measured creation kills the filled state. Commuting it through a hole creation contributes the anticommutator ⟨j|P|i⟩ = P_{ji}. In the reverse order the part of a measured removal that kills the filled state instead contributes ⟨i|(1 − P)|j⟩. Moving these parts through a word gives the odd derivations in (127.3).

Fix the set Ω of flagged sites. A component whose support misses Ω contributes to the regular exponent. Among components meeting Ω, including unused old packing factors, join any two with intersecting supports. Each resulting class occupies a set X, and X∩Ω is the union of the exceptional sets of its old packing factors. Indeed the old packing covers every flag, and any old factor covering a flag of X meets the class there. In the sum defining a new coefficient on X, require the old packing factors to be disjoint on their original supports and their flags to be exactly the prescribed intersections there. Also require every used mark’s X_{o} to miss the flags. A class containing a new mark then contributes to ΔK; a single untouched packing factor keeps its old coefficient. Distribute the coefficient of each new regular component or exceptional class equally among its participating new roots. The anchor weights sum to one.

Distinct exceptional classes have disjoint supports and cover all flags. Regular components may intersect these supports wherever they miss the flags. They acquire no additional exclusion. Ex- panding the new packing therefore recovers an allowed old packing. The labels on its factors recover their assignments of legs. Join first by mark, then by support intersection among the components that meet flags, including intersections at unflagged sites. This recovers the same classes, and the factorials in the exponential cancel the orderings of even regular components. This proves (127.2), including the case where the small mask of a measurement passes but one of its contracted legs reaches an exceptional region.

Ordered insertions at the bare cutoff. The bare state is a single occupied wedge. Its regular interaction, exceptional packing coefficients and retained two-leg correction are zero. The packing sum therefore vanishes whenever it would have to cover a flag. At this one resolution an auxiliary insertion can have either ordered dyad a_{i}^{†}a_{j} or a_{i}a_{j}^{†}, with arbitrary spin, color and site indices. This permits the lower creation and upper removal in the matter equations, and the dyads in the variation of the ket. The compact part at o consists of gauge-covariant coefficients of these dyads and of the identity on X_{o}, with the scalar and h^{2}-weighted dyad bounds above. Its two-leg Taylor data are read by writing the uncontracted letters in particle–hole order and applying the free-band frames in (126.2). This projects even a compact dyad with either spin onto the prescribed Taylor slots.

### 128. Lattice estimates for products of insertions

[November, p. 1047](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1047)

The preceding estimates determine the normalization of one insertion. To identify its value in a vacuum component we need a different estimate, on arbitrarily many copies in a large box. We first make this estimate on the actual finite-volume functional E_{s}^{ik} of (118.10). All the factors in its argument are measured at the same resolution s. The two indices i, k still describe the volume and the starting cutoff of that history.

It remains to compare the normalization of this cell Gaussian with the torus integral. Write M_{j}^{0} for the undamaged open-cell quadratic form. Its direct term is q_{d}‖∂u‖^{2} with q_{d} > 0; its other terms are squares of linear combinations of curls whose coefficients have bounded absolute row and column sums. Cauchy–Schwarz in each row therefore gives

```text
q_{d}∂^{∗}∂ ≤ M_{j}^{0} ≤ C ∂^{∗}∂,     cX^{−6γ}M_{j}^{0} ≤ M_{j} ≤ M_{j}^{0}.
```

For the second comparison use the retained positive direct term on every face, including the reduced term on the defects. The kernel of either open form consists of gradients: summing a closed edge field from the corner defines its potential independently of the coordinate path. On the torus the periods of the lifted potential give four additional constant harmonic fields. Only C(1 + K′)^{4}|D_{j}| rows are removed or changed on the damaged cell. On the common kernel complement the relative matrix therefore has at most this many eigenvalues different from one and all its eigenvalues are at least cX^{−6γ}. The corresponding cost in log det′ is at most C(1 + K′)^{4}|D_{j}| log X.

The value u_{t} in (128.2) is calculated with the free covariance at the observation resolution. That covariance already contains the effect of all the finer lattices. We calculate its limit for fixed lattice positions and then determine what two separated measurements see at distances large compared with the spacing.

First we fix the observables to which the limiting functional is applied. At each fixed resolution s, the comparison interval is compact and the coefficients of the stencils range in a bounded subset of a finite-dimensional space. Indeed their paths, supports and regular-set tests are fixed at that resolution. The coefficients that can vary with the history are the finitely many Taylor coefficients of the free bands and the coefficients of the chosen representatives of the Taylor symbols. Take a common subsequence on which these coefficients, for a basis of symbols and all its lattice orientations, converge at every s, and β_{s}^{ik} → β_{s}^{∞}. Use β_{s}^{∞} in the normalization (128.1) of the limiting stencils. At finite (i, k) the free comparison must still use its own quadratic form and occupied projection. Replacing β_{s}^{ik} by β_{s}^{∞} in the external normalization multiplies each purely gauge comparison stencil by β_{s}^{∞}/β_{s}^{ik}, each mixed stencil by its square root, and leaves a fermion bilinear unchanged. These ratios tend to one at fixed s. We may therefore keep the finite normalizations until the limit. On the common finite support, coefficient convergence implies uniform convergence of the bounded matrix-valued tests: each is a finite linear combination of the same bounded functions, including the same plaquette indicator. The assertion holds also for any fixed finite product and its reflected copies. The fixed-support bound and (124.2) therefore give their limiting expectations.

The number of cells in each row is even. The following reflection argument bounds a partially filled array for every such row length. Give every cell type, including the unit, a positive allowance larger than the root of its full reflected array. Normalize the absolute value of an array by the product of these allowances and maximize over assignments of the finitely many cell types, reflecting each type into its prescribed orientation. At an allowed cut the Cauchy–Schwarz inequality bounds the square of this ratio by the two ratios obtained by reflecting either half to fill the array. Both resulting ratios are therefore maximal if the original one was. Along one coordinate choose a maximizer having the longest run of identical consecutive transverse slices of cell types. If that run is shorter than half a period, reflect the half containing the run at one of its ends to lengthen it. Otherwise reflect a constant half to fill the period. Apply the same argument successively to the other three coordinates; those reflections preserve each constancy already attained. The resulting full array has ratio at most one. Decreasing the allowances gives the bound for any arrangement, with one full-array root for each occupied cell.

### 129. Local fields and their lattice measurements

[November, p. 1059](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1059)

The field labels must have the same meaning across cutoffs and in products of different lengths. Renormalizing a lattice insertion can mix it with other local operators, and each step can generate a multiple of the identity. We first match the local coefficients across lattices. We then determine which combinations give nonzero point fields by measuring them on opposite sides of a reflection plane. Both steps use the gauge–fermion functional constructed above.

The subtractions preserve support. The last identity specifies the input that recovers the ordinary stencil for a prescribed symbol w.

Lemma 125.2 and the depth choice M_{i}^{5} ≤ n_{k} transfer its root bound to the reflection-positive auxiliary integral, as in Section 128.2. If the two choices share a source label, compare each to a third birth with an independent label and let its cost tend to zero.

There is an independent way to count the columns that should survive. Contract the Taylor symbols with free, on-shell waves and identify symbols that give the same amplitudes. At dimension three there are the color-singlet matter bilinears. At four we add the color trace of two curvatures and the bilinears with one derivative. At five we also have two curvatures with one derivative, bilinears with two derivatives, and bilinears containing one curvature. In a bilinear the generation indices are independent for each color representation and the spin indices may be left open. A differentiated constituent carries its own momentum. A total derivative acts by the sum of constituent momenta and in general gives a distinct field.

For completeness, first vary the length of each on-shell momentum independently. The amplitude is polynomial in these lengths after the polarization directions are fixed, up to a common nonzero factor from each leg. Its vanishing therefore implies vanishing in each separate derivative degree.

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

Euclidean theory. A flux integral around one field measures which translation a candidate tensor induces there. The short-distance theory supplies a finite space of candidates and enough tests to identify the tensor whose flux differentiates every generating field. We first work with the mean Euclidean correlations, before selecting a vacuum. These correlations retain the flavor and lattice symmetries used to count the candidates.

Conservation away from coincident insertions leaves open how the stress tensor acts on a local field. We measure that action by integrating its flux in an annulus around the insertion. For the translation and rotation identities, the result must again be a field in our finite-dimensional space. As the annulus shrinks, its integrand contains a product of fields whose separation tends to zero. We shall approximate this product by one field at the center, in correlations with distant spectators.

To pass this coefficient estimate through the normalized integral, approximate each field by its lattice insertion resolved at r > s, keeping its projection at s fixed. The approximation error at that scale is O_{s}(L^{−9(r−s)/10}). Expand the difference between the product and its central approximation in each reflected cell. In every summand containing an error at one of the two positions we use the same two-source construction at scale s. At fixed s, f its cost is bounded independently of r. Repeated reflection, followed by the root corresponding to the number of copies, now bounds the normalized contribution by the right-hand side of (131.5) plus C_{s,f}L^{−9(r−s)/10}. The spectator cells give bounded factors depending on f, M. Taking the regulator limit for the chosen projections and then sending r to infinity yields (131.2). Continuity extends the estimate from the mesh to all coordinatewise separated spectator positions, decreasing the fixed margin if necessary. □

### 132. Conserved tensors and their normalization

[November, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1078)

The divergence of a dimension-four tensor is a dimension-five vector. We can therefore look for a conserved tensor in the finite-dimensional field spaces already constructed. A count of tensors and vectors will supply at least one nonzero conserved tensor. The same calculation gives a compatibility condition on the derivatives of a tensor. We will use it when the flux of one conserved tensor acts on another.

Lemma 132.1 (Ranks for free fields). Attach a superscript ∘ to the spaces and maps in (132.1)– (132.3) when they are formed with the calibrated free symbols. Their dimensions and ranks are the sums of the following contributions.

```text
dim 𝒯^{∘}  rank D^{∘}  dim 𝒲^{∘}  dim 𝒱^{∘}  rank ℒ^{∘}
two curvatures                 3         2        2       20       19
```

(132.4)

```text
pure bilinear                  2         1        1       14       13
bilinear with curvature        0         0        1        6        7
```

Each matter row occurs once for the 𝟏𝟎 and once for the 𝟓̅. Each pure fermion tensor in 𝒯^{∘} is traceless. One separated spectator of degree at most five suffices to detect the indicated rank of ℒ^{∘}.

Proposition 132.2 (Conservation and compatibility at finite coupling). The interacting spaces have dimensions dim 𝒯 = 7, dim 𝒲 = 6, and dim 𝒱 = 60. For each fixed k, both ∂_{k} and ∂_{k}^{2} are injective on 𝒯 as distributional field maps. Moreover,

```text
(132.7)               1 ≤ dim 𝔰 ≤ 3,     ker ℒ = {((P_{k}J_{ij})_{kij}, DJ) : J ∈ 𝒯 }.
```

The tensor J is unique for each pair in this kernel.

We have a space 𝔰 of conserved tensors and a way of measuring the flux of any one of them around a field. We now apply that construction to a second conserved tensor. The result determines a product on 𝔰. In the ultraviolet theory each tensor acts in its own sector, and the product remembers which sectors it translates.

Integrating the stress around an insertion gives a field in the same physical system. The magnitude and sign of this response can be tested against free fields at short distances. In the free theory the gauge field and the two fermion species can be translated independently. We calculate the three tensors that generate these translations and use the product (132.9) to normalize a tensor in the interacting theory. We shall then have to show that this tensor translates all three sectors.

In the free basis each sector stress multiplies by its own coefficient. A unit should therefore induce one derivative on every conserved probe. We compare the whole kernel 𝔰 at short distances. A sector absent from every limiting probe requires an independent test on the remaining fields.

Proposition 132.4 (A normalized conserved tensor). There is a unique T^{E} ∈ 𝔰 with T^{E} ∗ J = J for all J ∈ 𝔰. In the ultraviolet comparison, along a subsequence, its dimension-four normalized coordinates tend to the sum of a nonempty subset of the free tensors in (132.10).

Choose bases of 𝔰_{f} converging to such a basis of 𝔰_{∞}, and put m = dim 𝔰. The m left multiplication matrices remain independent for large f by (132.12). A real linear combination still has simple real spectrum, and all the matrices commute with that combination. Its commutant has dimension m, as is seen in its eigenbasis. The left multiplication matrices therefore span the commutant. Exactly one linear combination is the identity, giving a left unit E_{f} for ∗_{f}. Its coefficients converge to those of the limiting unit because the limiting matrices are independent. The tensor T^{E} = r_{f}^{−4}B_{4,f}E_{f} is the unique left unit in the fixed physical space 𝔰. In particular its flux already satisfies Θ_{i}^{T^{E}}J_{ab} = P_{i}J_{ab} on every conserved tensor. □

The representation π makes it possible to count fields that a proposed partial translation would leave fixed. If any sector were missed, there would be more symmetric tensors made from the missed sectors than vectors available for their divergences. At least one such tensor would then be conserved, which is incompatible with the action of the left unit on conserved tensors.

### 133. Infrared stress estimates and rotation covariance

[November, p. 1089](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1089)

The local stress identity evaluates the angular flux near an insertion. For a rotation of an entire correlation function we will have to estimate the same flux arbitrarily far from every insertion.

An off-diagonal stress component changes sign under reflection in either of its two indices. A diagonal component is even in every axis, so the mixed-sign estimate does not directly control its spectral measure near zero energy. Conservation relates two temporal derivatives of its two-point function to correlations of the other stress components. We use this relation twice. The three resulting expressions have alternating signs in the spectral representation, which gives the gain in powers of the frequency width needed for the angular Ward identity.

Lemma 133.3 (A fixed frequency band). Let R = exp n, n ∈ ℕ, and V_{j} = R^{w_{j}} with fixed w_{j} ≤ 0. If each of A, B is a single field with definite and mixed reflection signs, then for any fixed smooth compactly supported profiles f_{j} and δ > 0,

```text
(133.14)                           |Z_{AB}(⨂_{j}(f_{j})_{V_{j}})| ≤ C_{δ}R^{δ}.
```

The same estimate holds for any pair of stress components when one w_{i} = 0 and the support of f_{i} stays away from zero.

Proposition 133.4 (Diagonal stress estimate). Choose a time axis i, let W = R^{w} with w ≤ 0, and let V_{j} = R^{w_{j}} with w_{j} ≤ w for j ≠ i. Put F(p) = ∏_{j≠i}(f_{j})_{V_{j}}(p_{j}) for fixed nonnegative even smooth compactly supported profiles f_{j}. In the reflection-positive mean state, the positive measure ν_{i}(T_{ii}^{E}) of the diagonal stress satisfies, for each δ > 0 and all sufficiently large R = exp n,

```text
(133.16)                 ∫_{0≤e≤1} (eW^{4})/((e + W)^{4}) F(p) dν_{i}(T_{ii}^{E})(e, p) ≤ C_{δ}R^{δ}W^{4}.
```

Equation (133.3) bounds the mixed measure by the positive spectral measures of the stress and the translated exterior word, with separate weights whose geometric mean dominates the multiplier. Below s_{∗} the diagonal stress needs a separate estimate because its conservation weight vanishes at zero energy.

A smooth function can vanish to all orders on a line without vanishing elsewhere. What makes Proposition 133.5 sufficient here is spectral positivity. The two-point identity gives bounds on the transverse momentum moments of a single-field vector. These bounds permit analytic displacement of one insertion at a time, which suffices to determine all separated correlations.

Lemma 133.6. Consider a separated correlation of fields in 𝒰_{4}. Suppose one insertion is strictly earlier, or strictly later, than every other insertion in some coordinate. With all the other positions fixed, the correlation is real analytic in the position of that insertion. The assertion holds also for any fixed derivatives at the insertion positions.

With reflection-adjoint fields in the two slots, even transverse derivatives on the axis give positive momentum moments after removal of the Fourier signs. Their bounds therefore control the vector for one insertion, which can then be paired with arbitrary spectators across the reflection plane.

The preceding theorem rotates the field labels. It remains to verify that it rotates the two indices of the particular conserved tensor that supplied the translation flux. Averaging over rotations produces a tensor with the correct transformation law. A finite set of physical tests then identifies that average with T^{E} itself.

Lemma 133.8. A tensor in 𝒯 is determined by its separated two-point divergence tests against fields through dimension four and by its constant-vector shell action on one such field in the presence of one such spectator.

Apply the lemma to T̅ − T^{E}. Its two sets of tests vanish by the rotation and shell identities above. Therefore T̅ = T^{E} in the space of field labels, and the two tensors have the same image in each component. In particular the tensor that transforms under rotations has the previously fixed ultraviolet coefficients of the gauge and both fermion stresses. This identifies the tensor and fixes its normalization in the mean state.

Assume the component identity proved in Section 134.4. Its proof applies the mean-state identity in the presence of additional distant spectators. Clustering with a countable family of spectator words then gives the shell identity and conservation at every word length in the selected vacuum ξ. We derive the real-time form of this normalization using the boundary values constructed in Section 135.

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

The rotation law in a component concerns both the positions and the field labels. For R ∈ SO(4), let RB move each point by R and act on each calibrated label by the representation π(R) obtained from the mean stress identities. Fix a coordinate plane with indices i, k, and choose a time axis j outside it. For every word B strictly orderable along j, the function ζ(B)(ξ) = S_{ξ}(B) belongs to L^{2}(Ξ, ν) by the measurability and slab bound above. Combining the reflection law, (134.7), and (134.1) gives

```text
(134.9)                      ⟨ζ(B), ζ(C)⟩_{L^{2}(ν)} = lim_{s→∞} S((θ_{j}B) τ_{se_{j}}C).
```

Every rotation R in the i, k plane preserves the expression on the right under simultaneous rotation of the two words. Indeed Re_{j} = e_{j}, the label action commutes with the antilinear θ_{j} for rotations in this plane, and S is covariant. The same holds for every coordinate half-turn fixing e_{j} and commuting with θ_{j} on labels. The map ζ(B) ↦ ζ(RB) consequently preserves the Gram matrix for all finite lists. It gives a well-defined isometry on their complex span and a unitary V_{R} on its closure, with inverse V_{R^{−1}}. On its generating vectors the transformations compose according to V_{R}V_{R′} = V_{RR′}.

Write 𝒪 for the union of the four open sets on which some coordinate distinguishes every pair of points in a tuple. Suppose x, R_{α}x ∈ 𝒪, possibly with different ordering coordinates. Perturb x within the open endpoint conditions so that all its j-times are distinct. This removes only finitely many hyperplanes, and R_{α} preserves those times. Continuity of the endpoint readings therefore gives the rotation law at x. Every proper rotation is a finite product of coordinate-plane rotations, for instance by successively eliminating the entries below the diagonal of an orthogonal matrix and pairing the remaining diagonal sign changes. For a fixed product perturb the initial tuple so that each intermediate tuple is in 𝒪. It suffices to exclude the inverse images under the partial products of the hyperplanes of equal times on one fixed axis. This again removes only finitely many proper hyperplanes, and leaves the original and final ordering conditions open. Apply the plane identities successively and take the limit at the endpoints. On our single set of full measure,

```text
S_{ξ}(RB) = S_{ξ}(B)     (R ∈ SO(4), x, Rx ∈ 𝒪)
```

with the indicated simultaneous transformation of labels.

### 135. Analytic continuation of the vacuum correlations

[November, p. 1113](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1113)

A positive gap between two Euclidean insertions provides the heat evolution needed to continue their relative time. The estimate needed at the real boundary concerns a whole word. In particular it must allow one gap to close much sooner than the others. The argument works both for the rotation-invariant mean hierarchy and, once its rotation identities have been established, for the hierarchy of the chosen component. Write S_{n} for the hierarchy in question, Ω for its reflection-space vacuum, H ≥ 0 for the transfer generator, and U(𝐛) for the strongly continuous transverse translations. These commute with e^{−uH} and fix Ω, as does the heat evolution.

The bound holds at all real positions and times. The proof uses these estimates for each fixed field list and requires no bound uniform in the list length. Only the auxiliary imaginary gaps of the continuum function will tend to zero below.

A small imaginary boost places a spacelike adjacent separation inside the corresponding analytic domain for each ordering. Ordinary Euclidean permutation symmetry, appropriate to these even fields, identifies the two local continuations. The other fields in a word can themselves approach singular configurations on the real boundary. We keep their imaginary gaps positive while proving the exchange, then take the remaining boundary values on joint tests of all positions. Fix slots j, j + 1, and write F′_{n} for the tube function of the permuted word with those two fields and arguments exchanged, using the original argument names. Put v = Z_{j}. In the exchanged order the pair difference is −v, and the differences immediately before and after it, if present, become Z_{j−1} + v and Z_{j+1} + v. Take Im v = 0 and all other imaginary differences equal to (η_{h}, 𝟎) with η_{h} > 0. Both orders have the partial boundary distributions constructed above.

### 136. Local relativistic fields and the vacuum

[November, p. 1117](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1117)

The boundary values W_{n} specify the vacuum expectations of the ordered field products. To represent them by operators, one needs positivity for the boundary words. For this purpose it is important that the continuation began with transfer operators in the selected component. We can take the limit of vectors there, before forming the Hilbert space generated by the Wightman fields.

A field direction that vanished against every boundary word would also vanish in ordered Euclidean tests, by the Fourier representation of (135.5). Indeed, if Φ_{A}(f) vanishes for every f, each vacuum distribution with this insertion vanishes on products of single-field smearings and hence on joint Schwartz tests. Its Fourier–Laplace continuation vanishes throughout the tube. Take a basis of 𝒱_{4} consisting of centered free fields and the unit. At a nonzero time separation the free two-point matrix against the reflected basis is positive definite by (129.7), with a separate unit entry equal to one. Give the separation small nonzero components in all three spatial directions. Continuity preserves its nonzero determinant and the resulting pair is strictly ordered in all four coordinates. At comparison stage f, use the image of this basis under B_{4,f} of (130.8), including B_{4,f}𝟏 = 𝟏. At the chosen displacement in units of r_{f}, (130.16) gives entrywise convergence of its two-point matrix in the selected component to the free matrix. Fix any sufficiently large f for which the determinant is nonzero. If every test of A vanishes, its coordinates in this stage’s basis are in the kernel of the matrix. Hence A = 0.

Finally consider two cyclic field realizations of these W_{n} with the same adjoint and label action. The map sending each word on the first vacuum to the same word on the second preserves all inner products by (136.3). It therefore extends uniquely to a unitary that takes vacuum to vacuum, carries one word domain onto the other and intertwines the fields there. Poincaré covariance on words gives the same intertwining for the unitary group actions and hence for their translation spectral measures. These uniqueness statements concern the theory determined by the observed correlations.

### 137. Measuring the selected vacuum on the bare lattices

[November, p. 1120](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1120)

Fix the same character ξ as in the reconstruction, and use the chosen time axis in the decomposition (134.1). To measure E_{ξ,s} for a gauge-invariant test, insert a detector in the far future and its reflected partner in the far past. The detector pair and the intervening observables are evaluated with the same finite action that gives the unselected expectations E_{s}.

Positive-time local insertions at increasing resolutions have dense span in the reflection Hilbert space. For a test on a fixed finite support, average the test itself over the site gauge groups on that support using product Haar measure. Its finite-dimensional matrix entries are bounded Borel functions. At finite cutoff a change of variables gives the same Gram pairing against every positive-time test for every such transformation, since the reflected bra has disjoint support. Fubini’s theorem identifies this pairing with the one using the averaged test. Passing to the limit with these two fixed tests gives equal reflection vectors. Thus gauge-invariant insertions suffice for the approximation. Choose one whose vector approximates v_{j} within η_{j}, for some η_{j} ↓ 0, at a resolution at least j. It can be translated arbitrarily far forward while retaining this accuracy: positive Euclidean time evolution is a contraction and fixes v_{j}. Choose forward displacements on the respective reflection meshes tending to infinity in physical units and denote the translated insertion by C_{j}. Its reflection θC_{j} lies the same distance in the past. Put D_{j} = (θC_{j})C_{j}.

### 138. Handedness in the three-point function

[November, p. 1122](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1122)

The chiral projection in the regulator fixes which fermions enter the functional integral. We now identify an observable consequence in the vacuum selected from that integral. Within either color representation, a color-singlet bilinear can remove a fermion of one generation and create one of another. Three such bilinears can change the generation cyclically and return to the initial generation. Fermi statistics, together with the order of the changes, then fixes a spin trace in their three-point function. We compute that trace and show that it controls a measurement at separated points in the selected vacuum. A second, purely gauge observable will show that the gauge field continues to fluctuate in the same vacuum.

For degree-three insertions the local expansion has a scalar part and terms with two fermion endpoints. Each of the latter contributes the product of its two endpoint signs. Within one color representation the three unordered pairs of distinct generations have three different nontrivial characters, since their sign products are the signs of the respective omitted generations. Two endpoints in different representations carry a nontrivial character on both independent flavor factors. Two in the same generation have trivial character. Therefore a surviving term must use the pair (R, a), (R, a+1), in either order. The coefficient functions may depend on the nearby links. Flavor acts on the fermion endpoints, and averaging preserves the localization bounds on the coefficients and the prescribed contraction of color. This reasoning is applied to the lattice representatives before expectations are taken. It needs no assumption that the selected vacuum is invariant under flavor transformations.

For the three spatial current components take H_{j} = −iσ_{j}, 1 ≤ j ≤ 3, where the σ_{j} are the Pauli matrices in their usual order. These are the upper-right spatial blocks of the Euclidean Dirac matrices in Section 116.2, for the oriented axes 0, 1, 2. The temporal block, on axis 3, is 𝟏_{2}. In the free comparison space let J_{R,a}(H) be the normal-ordered bilinear with creation index a, annihilation index a + 1, identity on the color space of R, and spin matrix H. Explicitly, in terms of its creation and removal slots,

```text
(138.5)                     J_{R,a}(H) = ∑_{s=1}^{dim R} ∑_{α,β=1}^{2} H_{αβ}:C_{a,s,α}D_{a+1,s,β}:.
```

On the finite lattice the letters underlying C, D are the operators a^{†}, a of (138.2) in the matrix element (118.1). In (138.5), C, D denote Euclidean Weyl fields. Their ordered contraction is the continuum limit of (128.16), with the matter pitch converted to gauge units as in (128.17). The identity color matrix on R, the single ordered generation entry, and the vanishing on the other representation fix the free label. Its image under (130.8) is the continuum insertion.

A test for the matter content leaves open whether the local gauge observables themselves have nonconstant correlations. For this purpose it is useful to exhibit one field whose finite representatives involve only links. The construction of a basis of dimension-four fields allows mixing between curvature and matter. Identifying a free comparison label as a curvature polynomial alone would leave this point undecided.

In degree three the matter coefficient is a vector. For each of its four components, some s_{j} reverses the associated axis, so a factor 1 + T_{s_{j}} annihilates it. At degree four the matter coefficient carries the vector index and one derivative index, with the derivative on either fermion leg. If the two indices differ, some s_{j} reverses exactly one. If they agree, the two double transpositions and the identity sum the four diagonal entries, and 1 − T_{h} annihilates that sum. These cancellations hold separately for every flavor and derivative assignment. All matter coefficients of 𝒫v_{t} therefore vanish at every sufficiently fine observing resolution. Each surviving gauge stencil is a function of the nearby links. Evaluation at identity links commutes with rotations, so the left factor 1−T_{h} kills the resulting scalar. This gives an actual link-only representative of Q_{curv,f} at every sufficiently fine resolution, and translations give one at every measurement site.

### 139. A mixed correlation at spacelike separation

[November, p. 1126](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1126)

We compare the measured correlation of two gauge-invariant, point-split bilinears with the value obtained by factoring the link and fermion expectations before contracting their color indices. In each region we can choose three cyclic generation transitions in each color representation. On the observing lattice the product of the prescribed marginals gives zero for all the pairs. In the selected vacuum the Hermitian part of their connected matrix is strictly positive in every complex direction, including at a fixed spacelike separation in the reconstructed theory.

Each bilinear is a singlet because its link coefficient transports color between its two endpoints. To predict its expectation from the individual factors we need a functional defined on their separate color indices. Accordingly we take products on the raw lattice algebra, whose elements are matrix functions defined pointwise on the link configurations.

Lemma 139.1 (Product with prescribed marginals). There is a unique normalized linear functional π_{t} on the test algebra such that

```text
(139.1)                                π_{t}(ab) = ω_{t}^{g}(a) ω_{t}^{m}(b)
```

for every pure gauge a and every pure matter b. Its restrictions to both algebras agree with those of ω_{t} and are invariant under site gauge transformations.

These labels also specify lattice measurements. We give the construction since the proof will compare the gauge and matter factors of the actual measurements at each resolution. Replacing a representative by an operator with the same continuum two-point function could change the prediction of the product functional.

Lemma 139.2 (Local representatives of the flavor transitions). At each sufficiently late short-distance normalization stage, all six normalized fields, their reflected fields, and their common proper lattice rotations admit lattice representatives with the following properties.

We now evaluate the same six channels in the selected vacuum. The free reflected form supplies a positive lower bound which persists under the short-distance comparison. Moving the insertions to equal time gives a shared point value for the Euclidean and spacelike Wightman kernels.

Lemma 139.4 (A positive point matrix). At every sufficiently late short-distance normalization stage one can choose six fields Y_{α}, six fields X_{α} obtained by transforming their reflected labels, a spatial unit vector e, a distance r > 0, and d > 0 with the following property. At the equal-time pair (−re, re) the connected Euclidean and Minkowski matrices coincide and their Hermitian part obeys q_{C}(v) > 3d‖v‖_{∞}^{2} for v ≠ 0.

The short-distance convergence which holds uniformly on compact sets requires that the two points have distinct projections in each coordinate. Our initial pair on the time axis has three equal projections. Keep its two time coordinates fixed and perturb the transverse displacement so that every projection is distinct. At fixed nonzero separation the free two-point function is continuous. By (139.5) choose the perturbation small enough that the reflected matrix still has a strictly positive minimum. The convergence of the normalized separated two-point functions and the two normalized one-point functions, on the selected state, now applies at this perturbed pair. Subtracting the product of the singles gives entrywise convergence of the connected matrices. In particular the positive lower bound persists at every sufficiently late normalization stage. At one such stage, absorb the short-distance rescalings in the field labels and in the two physical positions. Denote the positions by x, y, with y_{3} > x_{3}, where axis 3 is Euclidean time. Choose d small enough that the lower bound there exceeds 3d on the unit sphere.

Proposition 139.5 (A fixed spacelike measurement). At every sufficiently late normalization stage there exist bounded open regions O_{A}, O_{B}, smooth nonnegative tests f, h of mass one compactly supported in these regions, and d > 0. The first region is in negative Euclidean time and the second in positive Euclidean time. For some ε > 0, every x ∈ O_{A} and y ∈ O_{B} satisfy x_{μ} + ε ≤ y_{μ} for each coordinate μ. Every pair (x, y) ∈ O_{A}×O_{B} is spacelike separated when the same coordinates are read as real Minkowski coordinates. For the normalized fields of Lemma 139.4, write C^{E} and C^{M} for their connected Euclidean and Wightman matrices smeared with f ⊗h. The regulated measurements satisfy

```text
(139.7)               C_{αβ}^{(t)} = ω_{t}(A_{α,t}(f); B_{β,t}(h)) ⟶ C_{αβ}^{E},
(139.8)        min_{‖v‖_{∞}=1} q_{C}(v) > d     (C = C^{E}, C^{M}, or C^{(t)} for all sufficiently large t).
```

The same f, h are used in all three matrices.

Subtracting the vacuum contribution identifies the connected Wightman matrix with a pairing of positive-energy vectors. At the observing resolution its lower bound also detects nonzero matrix values of the smeared bilinears on sets of positive reference measure.

Proposition 139.6 (Positive-energy states in the six channels). Let P_{>0} be the spectral projection of the energy–momentum operators onto p^{0} > 0. For the smearings in Proposition 139.5 there are two families u_{α}, v_{β} in Ran P_{>0}, each linearly independent, such that

```text
(139.10)               C_{αβ}^{M} = ⟨u_{α}, P_{>0}v_{β}⟩,     P_{>0}u_{α} = u_{α},  P_{>0}v_{β} = v_{β}.
```

For each point pair in O_{A}×O_{B} the connected Euclidean point matrix also has such a representation, using the positive-energy projections of its damped insertion vectors in the selected component.

Lemma 139.7 (Dependence on the two microscopic variables). Fix a sufficiently fine observing resolution t and v ∈ ℂ^{𝒥} ∖{0}. On each sufficiently late torus of the selected sequence, each operator in (139.11) is nonzero on a set of positive measure for the distribution of (U, W_{t}(U, ι)) induced by the product reference measure dλ_{t}(U, ι). At each such pair the operator is nonscalar and changes by conjugation under a change of local gauge frame. The bare realization of each operator is also nonzero on a set of admissible bare links of positive product Haar measure. The sets for the two operators may differ.

The curvature observable Q_{curv,f} of (138.12) can be measured in the same regions as the six currents. Its free label q = q_{01} + q_{23} − q_{02} − q_{13} measures a difference of squared curvature components. Each q_{μν} uses the same color contraction and normalization. The index f in Q_{curv,f} denotes the normalization stage. Below we call the two smearing functions φ, ψ.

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

To measure the local density take the color subgroup exp(iθH) with H = diag(1, −1, 0, 0, 0). Use a weak Abelian background with equal oriented flux in the 01 and 23 planes. Near the insertion the link angles in gauge-lattice coordinates are 1/2 u(−x_{1}, x_{0}, −x_{3}, x_{2}). The fixed P_{+} has zero quadratic response. The coefficient of u^{2} in the spin, color and generation trace of P(U)(x, x) therefore measures the response to the product of the two curvatures. Adams computed the classical continuum limit of the overlap index density [93]. Here we need the response in an individual representation and its relation to the calibrated current.

To identify the divergence in the limit, take fixed positive Euclidean heat widths on either side of the current. Transfer the finite difference of the current with its orientation character, using the local source estimate (129.4) to bound the remainder after projection on the dimension-four gauge channel. In this channel a coordinate reflection eliminates products with a repeated axis. Plane exchanges preserving the two flux planes equate the last two coefficients, including their orientation signs. This leaves coefficients (a, b, b) on the three signed terms in (139.15). Two signed axis exchanges move the distinguished coefficient to the other two positions. All three frames estimate the same divergence with the same norm bound, so averaging gives (a + 2b)/3 times the full clover. Generation conjugation preserves this coefficient. Within each representation, differences of conjugate Hermitian generation matrices span the traceless subspace. The divergence for those differences consequently vanishes in the limit.

After division by twice the mesh displacement d, the remainder in the heat-sandwiched divergence has operator norm O(d^{7/8}) at these fixed widths. For each of the two trace directions this approximates the continuum divergence by a real scalar times the sandwiched clover. On one pair of widths where the latter has positive norm, subtract the two approximations at different meshes. The scalar difference times the clover norm is bounded by the sum of their errors. The scalar coefficients are therefore Cauchy. The finite-mesh coefficients are common to all widths and components, so the same two limits give a real linear functional 𝒲 of the renormalized current coefficients. At any positive widths the divergence of the current with coefficient z equals 𝒲(z) times the clover there.

Choose the sign σ = ±1 of the resulting spatial component so that its mean real part is positive. A set of characters of positive measure has signed real part greater than d|λ|b/16. Choose ξ in its intersection with the full-measure set for reconstruction and the stress translation identity. By continuity there are boxes about the two selected points on whose product the signed Euclidean real part exceeds a fixed h_{0} > 0. Choose the boxes so that the product of their closures lies in D_{2} and retains positive time separation and a strict spacelike margin. Every pair of nonnegative unit-integral tests supported in these boxes retains the Euclidean lower bound.

Proposition 139.10 (An open family of spacelike current–clover measurements). In the vacuum ξ of Proposition 139.9, fix the first-generation 𝟏𝟎 current and the gauge pseudoscalar q_{⋆} used there. There are a spatial component m, a sign σ ∈ {−1, 1}, bounded open boxes O_{J}, O_{Q} ⊂ ℝ^{4}, and a constant d > 0 with the following properties. Every pair in O̅_{J} × O̅_{Q} is spacelike separated, and the second point is later than the first. Write C_{E}(x, y) for the connected Euclidean two-point function of σj_{m}, q_{⋆}. The connected Wightman distribution for the same ordered labels is represented on O_{J}×O_{Q} by a continuous function C_{M}(x, y). Throughout this product,

```text
Re C_{E}(x, y) > d,     Re C_{M}(x, y) > d.
```

Thus every pair of nonnegative smooth tests f, h of integral one with compact supports in O_{J}, O_{Q}, respectively, gives both signed connected readings greater than d in real part. The two boxes and the sign are fixed before either test is chosen.

### 140. The continuum theory and its lattice origin

[November, p. 1140](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1140)

Theorem 115.1 concerns one vacuum on one sequence of bare lattices. We follow this choice from the tuning of the gauge coupling through the reconstruction of the fields and the measurements that distinguish their vacuum. Proof of Theorem 115.1. Choose the provisional reference inverse coupling high enough to exceed the prescribed lower bound throughout the tuning interval. Start with the gauge and matter lattices of Section 116, with three copies of each color representation on the matter lattice. The local projection and the comparison of phases fix one occupied state at every allowed microscopic gauge field. The numerator with local matrix insertions and the denominator with the identity use the same pair of fermion states and the same gauge weight. The exact integration rule (119.3) applies to both at every coarser resolution. When a coefficient or an insertion uses a repair of the gauge links, the repair used in that integration is shared by all its factors.

The limiting reflected form is positive on each coordinate half-space by Proposition 125.3. The marked integrals give normalized local fields and their measurements in the associated Hilbert spaces. Reflected pairs of these insertions give the lower rank bound. Exact integration identities for the coupled measure give the upper bound. Thus the fields identified by the short-distance comparison belong to the lattice construction. We use the fields through dimension four to generate the relativistic theory. The auxiliary degree-five space was needed to test conservation. At separated points the correlation functions exist for words of every finite length. The more restrictive two- and three-field short-distance comparisons suffice for the measurements below.

For this character the ordered Euclidean functions give tempered boundary values by the estimate (135.2). Positivity of their word inner products, covariance, the forward spectral condition, and spacelike exchange give the fields on the cyclic word domain, with vacuum and Hilbert space described in Section 136. The joint invariant subspace is the vacuum line. The stress-shell identity (133.30) translates each insertion with coefficient one. With the inverse Wick factors in (133.32) for the real-time stress components, the divergence identity continues to the real boundary against arbitrary word spectators and gives (133.34) on the common domain. To see that the tensor is nonzero there, recall that its rescaled label in the calibrated basis tends to the free total stress, the sum in (132.10). Its gauge contribution is a nonzero quadratic Maxwell field, and belongs to a different Wick sector from either fermion contribution. Thus some component of the interacting tensor has nonzero label. The injectivity of the reconstructed field map in this vacuum, proved in Section 136, makes that component a nonzero operator-valued distribution.

For the two-point measurement, fix a sufficiently late normalization stage and the two spacelike-separated regions and smearing functions of Proposition 139.5. Its bound holds for the three cyclic generation transitions in each of the two color representations, in both the Euclidean and Wightman matrices. The lattice matrix converges to the Euclidean matrix and satisfies the same strict lower bound on all sufficiently fine observing meshes. At each such mesh the unique product of the selected raw marginals on the link pair and the eligible fermion words gives zero on every connected entry by Lemma 139.3. Proposition 139.8 includes the curvature channel in the lower bound for both the Euclidean and spacelike measurements. The generation-diagonal measurement uses the current and gauge pseudoscalar identified in Proposition 139.9. Proposition 139.10 supplies a sign and a common margin for the Euclidean and real-time correlations, uniform over the stated smearings in the two regions. Thus the two-point and three-point measurements and the translation identity all hold in one vacuum, with the running coupling measured on its defining history. □

### 141. From the Wilson lattice to continuum fields

[November, p. 1143](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=1143)

A continuum measurement requires a prescription for inserting the same field on lattices of different spacings. In the three theories considered here, the block integration that changes the action also transfers the insertions. Fixing their normalization at a physical length then allows us to compare measurements as the cutoff is removed. What survives this comparison depends on the theory. In pure Yang–Mills theory we can resolve a product of nearby fields by measurements made outside it. With dynamical fermions we can also ask how correlations of color singlets reveal the masses, handedness and interactions of the underlying matter.

For the pure gauge theory, tuning the Wilson coupling fixes the kinetic coefficient at the reference length. Each admitted period has a continuum limit along the prescribed ultraviolet sequence, and a common subsequence of periods gives the infinite-volume correlations (Theorem 4.2). At each finite engineering weight, the lattice equations of motion give relations among gauge-invariant fields. Short-distance comparisons with reflected products of free Maxwell curvatures distinguish the independent fields that remain. The resulting field space survives in every vacuum phase. Reflection positivity and the flux identities for the stress tensor give a local relativistic theory in each phase, with a unique invariant vacuum there. The choice of infinite-volume subsequence and of phase can still matter.

Proposition 108.3 gives sufficient conditions for transferring the axial identities to ordinary Wilson pion insertions.

For three chiral generations in 𝟓̅⊕𝟏𝟎 of SU(5), the phase of the occupied fermion state enters the integral even for a measurement made entirely from gauge links. Choosing this phase and controlling cancellations in the partition function give a sequence of normalized lattice theories at arbitrarily weak reference coupling. A vacuum component of the limit supports the relativistic fields, their translation-normalized stress tensor and the following singlet measurements (Theorem 115.1).

These results leave a separate spectral question. In QCD the current identities determine renormalized quark masses. Finding the lowest hadronic excitation requires information about the spectrum. In pure Yang–Mills theory it remains open whether a positive gap separates the vacuum from the rest of the spectrum [1].
