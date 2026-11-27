# A Euclidean construction of four-dimensional Yang–Mills fields · working abridgment v5

Passages from the October manuscript follow its original section order. Section numbers refer to the original. The links identify the source PDFs. The final paper gives a continuous exposition and typeset equations.

## The question and the construction

### 1. Introduction

[October, p. 4](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=4)

Yang–Mills theory, introduced in 1954 [9], generalizes Maxwell’s electromagnetic theory to non-Abelian gauge groups. It supplies the fundamental forces of the Standard Model, with gauge group SU(3) for the strong interaction and SU(2)×U(1) for the electroweak interaction. Parts I–V study pure quantum Yang–Mills theory, which contains only gauge fields and their mutual interactions, omitting matter and Higgs fields. The Yang–Mills Millennium problem asks for a rigorous construction of this theory in four dimensions (for every compact simple gauge group) and for a proof of a positive mass gap [1]. Our construction addresses the existence part: we construct continuum field correlations as limits of lattice models and obtain from them a nontrivial relativistic quantum theory with nonnegative energy. The harder task of proving a mass gap, meaning a strictly positive lower bound on energies above the vacuum, remains open.

In quantum electrodynamics, perturbation theory predicts that the gauge coupling grows toward shorter distances. The hypercharge coupling in the Standard Model behaves in the same way. In both cases the weak-coupling expansion eventually loses predictive power.

This is the goal of Part III. We first use reflected correlations to construct a Hilbert space with a positive inner product and a nonnegative generator of Euclidean time translations. Stress conservation and reflection positivity along different lattice axes give the rotation Ward identities and all their positional derivatives when the insertions lie on a line. Analyticity then extends the identities to arbitrary separated points. Together these results allow us to show that the discrete rotation and reflection symmetries of the lattice theory extend, in the continuum limit, to the full orthogonal group O(4). We prove that every character phase has a unique translation-invariant vacuum and that each such selection preserves reflection positivity, Euclidean symmetry, and every nonzero local field class. Finally, bounds on products of reflected observables control the growth of the analytically continued correlation functions and ensure that their real-time boundary values exist as tempered distributions. With these ingredients in place, we carry out Euclidean reconstruction in the Osterwalder–Schrader framework [2, 3], obtaining the desired relativistic quantum field theory.

Part V relates these predictions to the perturbative calculations conventionally used in Yang–

Mills theory. Such calculations require a rule for subtracting divergent terms, and different rules give different numerical definitions of the coupling and local fields. We first compare with minimal subtraction in the lattice spacing, then with dimensional regularization and modified minimal subtraction, usually denoted \overline{MS}. In the latter prescription, one continues the spacetime dimension away from four and subtracts the poles that appear on returning to four dimensions. We show that a finite change of coupling and a compatible mixing of local fields identify its separated correlations and OPE coefficients with ours, order by order. The proof controls the removal of the auxiliary long-distance regulators and preserves the identities imposed by gauge symmetry. The same conversion works at all separated positions and in every vacuum phase. We also extend the position-space comparison through the coincident-point distributions constructed earlier and to suitable real-time configurations. Finally, the short-distance behavior of the trace of the stress tensor gives spectral information and the non-freeness results, making precise further ways in which the constructed theory differs from a free theory.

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

The corresponding expectation of a lattice observable is

```text
(2.29)                     ⟨𝒪⟩_{a,R} = 1/Z_{a,R} ∫ 𝒪(U) e^{−S_{a,R}[U]}∏_{e>0} dH(U_{e}),
```

where dH is normalised Haar measure on G, the product includes one orientation of each link, and Z_{a,R} ensures ⟨1⟩_{a,R} = 1. There are finitely many integration variables, each taking values in a compact group. This is therefore a well-defined probability integral for continuous lattice observables at every fixed g_{bare} > 0, without any expansion in the coupling. The measure and action are both gauge invariant, with no gauge fixing required. ^{3}Composite observables also require renormalisation and can mix with one another; their scale dependence must be included when computing correlation functions.

The difficult part is removing the lattice regulator and obtaining a continuum theory. As a → 0, the bare coupling must be tuned and the lattice observables renormalised so that physical normalisation conditions remain fixed. Asymptotic freedom guides this tuning, with g_{bare} → 0, but does not by itself establish a continuum limit. For pure Yang–Mills theory, we first remove the ultraviolet cutoff in a sufficiently large periodic box and then take an infinite-volume limit along a common subsequence of box sizes. We must show that the resulting correlations define a nontrivial relativistic quantum field theory.

### 3. Objects and conventions

[October, p. 14](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=14)

We specify how the cutoff fields are normalized and what their continuum correlations must satisfy. These conventions fix the meaning of the existence theorem, from the finite Wilson measure to the fields in a vacuum representation.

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

[October, p. 21](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=21)

The main theorem identifies the continuum fields obtained from the Wilson cutoff measures. We first specify the lattice spacings and the running coupling along the chosen trajectory. The reconstruction criterion can then use those data as hypotheses independently of the existence theorem.

Theorem 4.2 (Euclidean Wilson construction). For the compact group and faithful unitary representation fixed above, there exist Wilson trajectory data and local cylinder fields with the following properties.

(3) Local fields, stress, and a vacuum phase. The quotients 𝒲_{≤d} by separated null labels form the compatible differential system (3.7) and have the graded ranks (3.8), with the real ℌ- representations identified in Theorem 30.1. They carry the continuous O(4) action described in §3.6. The hierarchy has a normalized local stress tensor through weight four, satisfying (3.9). Every character α of the commutative ground algebra defines a vacuum phase S^{α} of this same continuum hierarchy. Each phase retains those symmetries, positivity, separated identities, inclusion maps, and every nonzero local field class. Its translation-invariant vacuum is unique. A character is chosen only after the continuum hierarchy is constructed and is used for the entire field system. The construction also satisfies the uniform bounds for arbitrarily many reflected copies of each fixed finite pattern and for the corrected detector polynomials, in the precise forms used in the phase argument and stated in §42 and (5.2).

Parts I–V use the original periodic Wilson law and one common admissible schedule. The volume limit remains subsequential; equality of distinct phases and uniqueness of the unselected vacuum are not asserted. There is no mass-gap claim. The dimensional comparison uses the specified continuation and physical projection of composite operators, and concerns separated configurations. The contact prescription does not identify arbitrary dimensional minimal-subtraction contact terms or assert arbitrary multiple-contact Ward identities. The real-time comparison is restricted to the domains and orders just specified.

Parts I and II construct the Wilson family and its renormalized correlations, including the full ultraviolet limit at fixed period. Part III reconstructs the relativistic theory and proves vacuum uniqueness in every character phase. Part IV constructs the OPE, treats nested products and contact extensions, and compares the coefficients in a position-space scheme. Part V relates this scheme to conventional subtraction prescriptions and derives the further perturbative and real-time consequences. In Section 94 the proof chooses one schedule meeting these finite requirements simultaneously. The continuum reconstruction it uses has the following general form.

### 5. Euclidean reconstruction criterion

[October, p. 23](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=23)

Continuous rotations can be recovered from local information about the Euclidean hierarchy. We first state the three groups of hypotheses that imply rotation covariance. We then give the additional hypotheses needed to reconstruct the relativistic theory from the Wilson correlations.

Hypothesis 5.2 (Cutoff family and extracted hierarchy). Use one set of Wilson trajectory data as in Definition 4.1. Use microscopic gauge-invariant cylinder labels with the exact reference normalization of §3.3: the readout is that of the placed and blocked one-insertion density, including the global unit and weighted canonical coordinates, while projection-null regular terms and forced terms remain separate. The labels have the stated translations, signed-coordinate symmetries, and conjugation, including the tensor sign in time reflection.

Hypothesis 5.3 (Differential hierarchy, stress, and weak comparison). On the same limiting hierarchy S, assume Hypothesis 5.1. Its real spaces W_{≤d} are the real forms of the present quotients 𝒲_{≤d} by separated null labels, with their injective inclusions. The stress is represented through weight four. In particular, these assumptions include the exact derivative identities, local translation and centered angular flux maps, free graded ranks, and weak comparisons of positional jets, including at collinear separated points and for the normalized stress limit.

Hypothesis 5.4 (Wilson cell positivity and replicated bounds). Tile an even-period cutoff torus by axis-aligned cubes of physical side 𝔰, an integer number of cutoff steps, with R/𝔰 even. A link seam passes through link midpoints; in the link tiling, 𝔰 is an odd number of cutoff steps and the initial cell is centered at a site. A site seam passes through sites, and the cell centers may then lie at half-steps. Other parities are allowed when the seam reflections are actual lattice symmetries. On these tori assume coordinate reflection positivity on site seams for strictly interior cylinders and on link seams, together with the full-array chessboard inequality (23.10). It applies to every translated tiling, to independent cylinder-polynomial entries in its cells, and to their reflected color and tensor components.

## I. The Euclidean measure and its continuum limit

### 6. Overview of Part I

[October, p. 29](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=29)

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

[October, p. 36](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=36)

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

The final-flag convention has three parts.

### 8. Wilson linear data and exterior lifts

[October, p. 47](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=47)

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

Two actual tree choices give the same stationary scalar action. Move between their slices by the analytic root-fixed fine gauge transformation obtained by solving along the target internal trees and restoring the coarse field V . The other trees give the analytic inverse. Gauge covariance preserves both the unmasked U action and the V penalty.

### 9. Stationary coefficients and the kinetic term

[October, p. 75](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=75)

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

Define the covector

```text
f_{B} = D_{x}P_{3}(v_{B}, B).
```

Plane waves turn the translation-summed kernels into momentum symbols. Bounds on a complex strip will give decay of the coefficient arrays constructed below. Take a coarse wave B_{p}(y) = e^{ip⋅y}b, where b has unit amplitude in a fixed link and color component. Choose an external strip width η_{J} > 0, independently of L, from §§8.2 and 9.4. It is small enough that all partial momentum sums for up to four external arguments remain in the required strips. This choice does not use the as-yet unchosen coefficient bounds or decay rates σ_{j}. Later we require Cη_{J}/L ≤ σ_{J}/2 to absorb the phase growth on input paths.

We now identify the bounded analytic symbols with the Taylor kernels of the stationary action on every admitted period. This will allow a single coefficient array on the cover to supply all finite-period corrections.

Each step uses the decay of its input coefficients and must leave enough decay for the next step. We therefore choose positive rates that work for both allowed transitions of the smoothing index.

The quadratic variation of the stationary Gaussian determinant changes the kinetic coefficient. We express it in the physical slice measure and compare it with an auxiliary determinant on fine links, which isolates the term that grows with the scale. The additional parameter z in the prescription is set to zero, as in Theorem 9.1. At each input we use the coefficient bounds R_{3,∗}, R_{4,∗} themselves, with the group and path conventions of (9.1) and §7.1.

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

[October, p. 110](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=110)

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

Even though the inverse precision decays exponentially, it still couples arbitrarily distant links. We approximate each inverse column on a finite window. Symmetrizing the resulting columns gives the covariance of our Gaussian reference, and applying their transpose to the source gives its mean. We retain both approximation errors in exact expansions of the determinant and density ratios.

Use these absolute coefficient bounds, with the fixed color multiplicity, for 𝔟_{γ}. Retain only the exact finite-range positions of each entry; for example, one may allow d_{L}(i, i′) ≤ 𝔯 at every nonzero step. Keep the complete dependencies of those entries. The elementary bounds on linear and bilinear forms give 𝔟_{γ}P_{γ}(Z). Summing their square roots uses half of the exponential decay in (10.26). The intermediate-index sums and the count of starting blocks are then the determinant sums just used, with the extra polynomial in ϖ for the linear term. This proves (10.25).

Far from the seeds and frozen links, the selected affine rows coincide locally with those of the sector without holes. The Gaussian mean there approximates the linear stationary field. This controls the actual group-valued inputs of a local test. If the Gaussian fluctuation is small on every input, the reconstructed field lies in the analytic region of the test.

Consider a patch on the cover about an active regular-link coordinate e, or a stencil of bounded C_{J} coarse radius containing such coordinates. Call the location remote when all potential seed and freezing queries on its required window, ā, 𝖢, and stencils avoid every seed and frozen coordinate with a large fixed buffer. For definiteness, one may require a 100𝔯 coarse radius about the whole stencil free of both, using minimum incident-site distances as before, and require this about each stencil when using a list jointly. In particular, activeness, selection, and branch data there use the empty-seed versions, while tree tags keep their given values even when they vary between blocks. Every decision in this remote criterion belongs to the complete dependency support; §11 may impose stricter buffers.

Lemma 10.8 (Remote prediction and guard estimates). Let e be a remote fine coordinate. Choose B_{ext} to equal the gauged V logarithms on a patch of radius at least 3𝔯 about all required positions for e. One may, for example, keep them through radius 5𝔯 and cut off to zero by 10𝔯. The extension can have sup norm C_{L}𝔯^{C}t, with the same bound for its normalized V derivatives through order k. A rectangular box of gauged output-link logarithms continued by zero is one such choice. For a short plaquette or noise stencil, one extension about its full patch can be used for all needed fine coordinates.

### 11. Exact regrouping of the density step

[October, p. 133](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=133)

To prove Theorem 7.1 we must express the blocked density in the same form as the input, with improved local bounds. This takes two connected expansions. In each sector selected by the actual cutoff fields, overlapping local factors form connected components that we can integrate separately.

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

[October, p. 148](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=148)

The component representation in Lemma 11.1 becomes useful once the sum over all local factors is absolutely convergent. We assign each optional factor a summable weight, including the derivatives required for regular output terms. The resulting component bounds let us take the connected logarithm and restore the hard exclusions.

For an unscaled exponent, the 𝒞_{2} loop has two curvature arguments, and the regular Haar logarithm is even with its constant removed. In each complete component-diagonal trace, the local logarithm’s constant cancels its flat counterpart with the same tree tags and projection decisions. Its linear coefficient is invariant under the same color rotation at every site. Such a coefficient would be an invariant linear functional on the simple gauge Lie algebra and therefore vanishes. This proves the degree and grade table.

Formula (12.3) follows from the analytic jet bound (11.8). Every protected argument has size at most 2r_{out}, with polynomial multiplicity in 𝔯, and the delay places this radius strictly inside the inverse-polynomial analytic ball. Taylor’s formula therefore gives the displayed value bounds. The same argument applies to the analytic extension on its stipulated good numerical hull.

Different selected complements can signal the same large Gaussian coordinate, even when they use different supports or different block gauges. Multiplying a tail bound for each occurrence would count one rare fluctuation several times. We therefore group the factors by the physical coordinate responsible for the tail. Its single tail estimate must hold together with the seed and density-ratio estimates under the same conditional Gaussian law.

Their rates are reduced to account for the fourth roots. Predictor likelihoods are already inside the bounded seed products. The remaining U_{ℱ} and tag measures have unit mass. Thus both regular and flagged values are bounded using one conditional marginal; independence of the selected events is unnecessary.

Lemma 10.6, applied to the marginal itself, places 𝖢_{Γ} and its inverse between fixed positive bounds at fixed L. This is a spectral bound for the marginal, not a claim about a principal block of the full inverse. An ordered normalized V direction about the result anchor has size at most C_{L}t′(1 + 𝔯 size(Γ))^{P} at each kernel input. Lemma 10.6 and chart calculus then bound positive derivatives of ā and V̄ through order k by C_{L}(1 + 𝔯 + size(Γ))^{C}t. The held z_{e} velocities are consequently bounded by C_{L}ϖ(1+𝔯+size(Γ))^{C}. The same lemma and inverse differentiation bound positive V derivatives of the marginal and its inverse in operator norm by C_{L}(1 + 𝔯 + size(Γ))^{C}t.

Lemma 10.8 to the remote evaluation and transferring the differentiated directions from the connected anchor. Equivalently, the needed estimate follows directly from Lemma 10.6 for a = ā+gZ at fixed Z, the unchanged held U, and the normalized variations of the copied V ; bounded group-chart derivatives give the higher-order polynomial costs. Each E_{i} differential acts on a whole array of directions with those pointwise weights, so there is no additional sum over its links. A derivative of χ_{int,i} uses at most k held-coordinate velocities and none on unheld coordinates. The raw companion term uses only its held-U value. Section 13 supplies the sharper estimate for a singleton E.

A connected selection can be bounded by a sum over trees in which parent and child supports overlap. This positive bound serves three times. We use it to sum the integrated components, to take the logarithm of the regular gas, and to restore the exclusions imposed by the flagged components. At each use, the reserved exponential decay in support size absorbs the multiplicities from derivatives and placements.

For every such move, including a move with the opposite signed indicator difference, retain all tested supports and evaluate F only on a good domain where it is bounded. Verify that the full-support weighted supremum hit of the correction factors satisfies (12.11); a sufficiently small post-L coupling power can suffice. Merge all overlaps while retaining the earlier flagged factors and their eligibility conditions. A fixed finite number of these operations preserves exact coverage, predicates, exclusion normalization, and the flagged estimate with reduced reserved exponents. The regular term uses its corresponding good-domain extension throughout.

### 13. Contraction of the inherited regular interaction

[October, p. 160](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=160)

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

[October, p. 166](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=166)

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

These estimates give the flat Taylor comparisons for the kernel inputs to (14.8), before gauge adjustment or stationary substitution, with their one-tag versions. The norms use actual torus positions, while kernel estimates retain every lift before collapsing contributions to those positions.

Smallness is required only for the summed coefficient tensor. For example, (10.28) and (10.13) cancel complete row coefficients summed over translations, rather than individual paths. Their cut discrepancies, including the quadratic mismatches of the short classical analytic rows in §12, are O_{loc}(ε_{loc}) as aggregated tensors, also under a change of the active-coordinate projection at one tag. When short paths are later needed for the small difference itself, §15 first recovers the ordinary Laurent coefficients of its translation-summed kernel and then uses bounded finite-range lifts and new short paths.

We now apply the coefficient estimates to the actual localized construction on the same arbitrary admitted torus. The formal parameter below records the deficit: a term of field degree n carrying β^{r} appears at order s^{n−2r}. Thresholds and path coefficients remain fixed, so this calculation extracts jets without changing the physical schedule.

Hold the cut radii, geometry, and all coefficients fixed during the s-count. The counted coupling powers are the explicit powers and those from Gaussian integration described after (14.3). In particular, input and vacuum-step path coefficients are held fixed as whole coefficients, even when their values were selected using schedule parameters.

Lemma 14.1, including any fixed moments of the relative positions. The conclusion remains a bound on the translation-summed kernel. □

### 15. Conversion to local curvature terms

[October, p. 180](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=180)

Lemma 14.1 bounds the sum of jets tested on gauge potentials. In the blocked density, however, each local term carries its own good-set indicator. To obtain local curvature terms with those indicators, we use the exterior lift to separate the small part detected by the potential tests. The lattice Bianchi identity moves the remaining part to higher curvature degree. This completes the deduction of Theorem 7.1 from the vacuum-step data. We work on injective short hulls and retain the transport paths and indicator corrections at each step.

The default is a canonical shortest path. Initially retain the other paths produced by the exchanges as separate arguments.

Now substitute the actual, related curvatures. On the common good set, their values and normalized positive V -derivatives through order k are at most C_{L}(1+𝔯)^{C}t′. This follows by differentiating the real-group adjoint transports and 𝗄 with the prescribed direction weights; the value has a factor t′ because its plaquette is good. Delays place these arguments strictly inside the analytic domains. The same finite-order Taylor estimate used after (14.3) gives, after expansion through n_{r},

```text
(15.2)                           C_{L}(1 + 𝔯 + Υ)^{C}β^{r}(t′)^{n_{r}+1} ≤ 𝔭g^{3}.
```

This includes all placements, hit tests, fixed cover tests, and required V -derivatives at the result root. It applies after each later curvature expansion as well, with derivatives above Taylor order handled as before. Every such remainder has raw link valuation at least n_{r} + 1, because each substituted curvature vanishes at the identity.

The lowest Taylor coefficients have two different destinations. A constant changes the scalar normalization, while the Hessian on affine fields changes the coupling. Subtracting both leaves a regular interaction whose value and affine Hessian vanish as required.

For choices whose extensions are not individually symmetric, use the established averages of complete protected identities, with labels, indicators, paths, and translated support unions retained. In particular, average the additive analytic replacement before taking its Mayer vertex and the complete rare-event split before forming components. The averages preserve the product identities and cost only the allowed group-dimensional constant or fixed support powers. Incoming K-variants keep their transforming label lists, and energy and affine rows keep every path, orientation, and channel. The covariant result-root labels fixed in §12.2 are used throughout; the sharp contraction uses the projected original fine root as in (13.1).

We finish Theorem 7.1 by proving parameter continuity, which is also used in the shooting argument of §16. Fix a finite period and a closed positive coupling band. The coupling and the input E, K coefficients vary on one common label list, with zero coefficients on unused labels. The reference coupling fixes the hard thresholds as described before §7.3; tree, fallback, and sector arrays, threshold switches, cover decisions, localization lengths, and all hard input and output predicates therefore remain fixed. Vacuum-step data independent of the varying coefficients, including path lists and coefficients, may be shared throughout the comparison.

This proves convergence in the regular derivative norm or forced supremum norm for one component. The same argument passes through each fixed cluster conversion, indicator move, clover term, and forced attachment, using continuity of the flat-germ, stationary-array, and per-site scalar operations. In the vacuum application the stationary data are fixed. The comparison remains uniform at hard V -threshold surfaces because both sides use the same predicate answer at the same V .

Theorem 7.1.

### 16. Initializing and scheduling the Wilson vacuum trajectory

[October, p. 190](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=190)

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

[October, p. 197](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=197)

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

[October, p. 204](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=204)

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

[October, p. 210](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=210)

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

[October, p. 218](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=218)

The Wilson measures of Part I describe gauge fields at successively finer lattice spacings. To construct a local field we must identify the observable that represents it on each of those lattices. Small plaquettes approximate curvature, and their products and finite differences approximate gauge-invariant polynomials in the curvature and its covariant derivatives. But coarse-graining mixes these local expressions and changes their normalization. The microscopic coefficients must therefore vary as the starting lattice becomes finer.

We fix this freedom by prescribing the observables at a common physical reference scale. The source estimates follow them through the same exact RG steps as the probability measure, controlling both their mixing and the additional interactions generated along the way. Reflection positivity then turns these local estimates into bounds for products of observables, allowing us to take their continuum limits. We finally determine which labels give distinct continuum fields. This yields a system of local fields with derivatives and a conserved stress tensor, together with the Euclidean correlations needed for Part III.

Following local observables. A gauge-invariant function of finitely many nearby links is called a local cylinder. For example, subtracting the constant term from the trace of a small plaquette and dividing by the appropriate power of the lattice spacing gives a candidate for a curvature-squared field. At a fixed cutoff, its expectation is an ordinary finite-dimensional integral against the Wilson measure.

The repeated patterns can fill an arbitrarily large periodic box. We therefore need the source estimates to bound their contribution per cell uniformly in the number of copies. With this bound, the chessboard inequality gives correlation estimates independent of the lattice spacing and the volume. The same uniformity will be important when we select a vacuum phase: it prevents the selection from destroying fields that the local estimates detect.

After taking the cutoff limit at fixed period, we let the period tend to infinity. Uniform local bounds give compactness for each finite collection of labels and tests. Diagonal extraction selects one subsequence of periods for all the correlations, giving a single hierarchy S. Multilinearity, reality, permutation symmetry, reflection positivity, and the unit all pass to this hierarchy. The infinite-volume fields are thus defined together before a vacuum phase is chosen.

Part III will identify the translation flux with differentiation and the angular flux with continuous rotations, fixing the tensor’s physical normalization. The bounded approximations on a fixed grid constructed here provide an additional link between continuum positivity and positivity of ordinary functions in the Wilson integral. They will be used in the vacuum argument. From lattice observables to continuum fields For each finite family of renormalized observables, the separated correlations and their prescribed positional derivatives have full ultraviolet limits at every sufficiently large admitted fixed period. One common subsequence of periods then gives an infinite-volume Euclidean hierarchy. Its nontrivial physical field spaces are compatible across weights, carry derivatives, and contain a conserved stress tensor. The correlations retain reflection positivity and the uniform local bounds needed for reconstruction.

### 21. Local cylinders and transfer of one source

[October, p. 220](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=220)

A fine-lattice observable enters the same conditional integral as the vacuum density in the Wilson trajectory of Part I. What we need to track is how the integral changes the observable. At each scale we extract its finitely many curvature-polynomial coordinates and retain the remainder, whose low-order jet vanishes. This decomposition lets us prescribe the field at a fixed reference scale and later compare products at separated points.

A local lattice observable has finitely many curvature jets through any prescribed weight. Recall from §3.2 the complex space E_{D_{∗}}, its real form, and its real graded basis P_{α}. Two gradings enter its local estimates. The engineering weight n_{α} determines how the observable scales with lattice spacing. The factor degree l_{α} counts the curvature factors, and hence the powers of the good-field threshold in the norm. We construct the projection onto these coordinates and a fixed lattice representative for each element of the space.

A fine link field that is polynomial in position is reproduced to the relevant degrees by the leading block map. This connects a cancellation at the flat field to decay under blocking. A remainder whose finite jet vanishes gains an extra power of L^{−1}. We establish the cancellation for logarithmic jets and then use it in the gauge-invariant source estimate.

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

[October, p. 245](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=245)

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

[October, p. 254](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=254)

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

Reflection positivity turns a bound for a full array of reflected copies into a bound for a cylinder in one cell. We apply it to the normalized cutoff cylinders of §22.1 and their literal translates under the actual Wilson laws. The field lists, weights, reference levels, and normalization are fixed before any later spectators, arrays, or test positions are chosen. Write ω_{N,R} for normalized cutoff expectation and continue to suppress the period in O^{N}. Every admitted R is an integer in the reference units a_{0} = 1 and is divisible by four.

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

For a compound discrepancy whose second point approaches the first at a shrinking physical scale, the application below must establish blocking-offset alignment and simultaneous initialization for the full array. The single-field normalization supplies only the individual matched cylinder. Distributional limits away from collisions.

Between separated slabs the time gap enters a power of the transfer operator. This gives a holomorphic interpolation in the gap, whose size positivity bounds by the reflection-cell estimates above. Cauchy’s estimate then gives point convergence at configurations with a gap in every coordinate projection. The rescaled version will be needed for the weak comparison.

Approximate each operator by finite-rank operators in its corresponding Schatten class. The same inequality makes their products converge in trace norm, while operator-norm convergence identifies the limit with the actual product. This proves the result, including for the complex spectral powers used below. □

Convergence on each fixed mixed input along the actual trajectory uses the fixed-period strong convergence of both the vacuum and singleton inputs just proved; use the same summable-deviation subsequence and finite-list argument, including marked tails.

Lemma 23.4 (Generic point convergence). Fix a field family as above and a compact set of separated configurations on which every coordinate projection has a fixed positive gap. At fixed period, also exclude cyclic projection ties. Along the full cutoff sequence, the ordinary cutoff point moments converge uniformly on such compact sets at each fixed period. The resulting point moments then converge along the extracted period subsequence on generic compact sets in full space. The statement may be expressed by multilinear interpolation on local patches or by arbitrary lattice-site sequences approaching points in a patch.

### 24. Free curvature kernels for the weak Wilson comparison

[October, p. 271](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=271)

The weak comparison requires the free curvature kernel in the normalization of Part I, for a fixed finite configuration and all its reflected copies. In one flat step the fine covariance splits into the fluctuation at fixed coarse field and the contribution lifted from the coarse lattice. We identify these parts first, then compare the full kernel at separated points with the continuum Maxwell kernel.

We identify this residual with the fine-curvature covariance of the full uncut flat step on a tree slice, with the external field V fixed at the identity. This is the flat Gaussian prescription from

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

[October, p. 276](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=276)

We compare a fixed finite family of normalized Wilson observables with free curvature by following a further stretch of the same Euclidean construction at short distances. The stretch begins at a deep level k, with step j corresponding to level k − j. At k we remove the physical factors a_{k}^{D_{s}} and calibrate the finite curvature-jet coordinates. We then lower the threshold used to represent the density. An exact compensating identity preserves both the Wilson law and its represented normalization at this starting level. Each subsequent block kernel pushes the unnormalized density forward at the specified coupling, without further physical L^{D_{s}} factors on the markers. It is on this smaller-threshold representation that we obtain estimates for comparison with the free field.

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

At the endpoint b_{∗}, subtract c_{I}(λ) on every occupied cell from the complete source exponent in

Lemma 26.1. This multiplies the whole density by e^{− ∑_{I} c_{I}(λ)}. The same multiplication may be made at any earlier level after k, or at the bare cutoff N, with the symbols in their physical units. The calibrated cylinders in (25.12) transform under ℌ with exactly the translated or transformed centers and the corresponding action ρ on labels and tensor arguments, as in §25.3. The continuum formula for c_{T}^{0} has the same tensor and conjugation transforms. Hence Lemma 27.1 applies to every replicated correction.

Estimate each regular coefficient on its own good event. In A, (27.1) and |T| ≤ m_{∘} bound each centered coefficient 𝖶_{b_{∗}}^{T}−c_{T}^{0}, with its restored radii, by ϖ^{−7/8+o(1)} at its marker root. This includes the exponent charged for the cube mask, by (25.2) and its stated reserves. For example, a choice D_{gain} ≥ 50 large enough for the finite demands above makes the one-cell remainder in (26.4) at most ϖ^{−20} after undoing \widehat{ϱ,} restoring ϱ^{ext}, and charging the support exponents. The sum over allowed T in a cell is finite. In B the same remainder bound is available, while the principal term is ϖ^{−ϵ+o(1)}. For regular terms meeting at least two cells, use (26.5) for 𝒳_{b_{∗}}(ϱ) with a fixed spare support exponent.

At level h the lattice has n sites, one for each reflected copy in (23.9). Compare the full corrected numerator and its vacuum denominator by estimating their integrals separately. Only four global link integrals remain. Their contribution to the bound disappears after the nth root in the admitted volume limit.

### 28. Local fields detected by separated correlations

[October, p. 312](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=312)

Two local labels represent the same field in the ordered limits of §23.2 precisely when their difference vanishes against every allowed family of separated insertions. We approach this test from both sides. Wilson equation cylinders give exact null directions for the cutoff law. Calibrated reflected tests from the free theory distinguish the remaining directions. The resulting identification of the finite-dimensional quotients lets us compare successive weights and define distributional derivatives on the field classes.

The free comparison gives a concrete model of the directions that survive. We first describe its equation ideal in the finite jet space and then show that finitely many positive reflected tests distinguish every class in the quotient.

Lemma 28.1 (Finite positive detectors for the free quotient). For the continuum free Wick correlations with covariance (24.4), the labels null in all separated correlations are exactly I_{D}. There are finitely many smooth compact reflected two-point Gram tests, with disjoint positive and reflected supports, whose sum is positive definite on W_{≤D}^{0}.

Lemma 23.2.

At fixed degree, finitely many nonzero momentum and polarization evaluations, including independent color tests, separate this finite-dimensional one-leg quotient. Their tensor products are injective on its tensors and hence on the required symmetric powers and graded subspaces. The tensor kernel is exactly the polynomial ideal with at least one null leg in each product. Restricting to gauge invariants preserves that kernel: average a presentation over the compact group G at the fixed degrees to obtain invariant color contractions. The reflected kernel on E_{D} is therefore exactly I_{D}. Finally, positive finite-dimensional Gram forms with this common kernel contain a finite subfamily with the same kernel. Their sum is positive definite on W_{≤D}^{0}, proving the lemma. □

Lemma 28.2 (Wilson equation cylinders). At cutoff N there is a real vector space of local Wilson equation cylinders 𝒥 , of dimension dim I_{D}, intertwining ℌ and conjugation. At any desired blocking offset of the ℌ-covariant hierarchy, its members have the following properties.

### 29. Finite-cutoff field coordinates and derivative bounds

[October, p. 317](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=317)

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

Corollary 29.4 (Separated kernels and their lattice differences). Fix a finite family of literal field prescriptions, a finite number of insertions, and a fixed finite order of normalized coordinate differences. Choose one strengthened schedule satisfying Theorem 19.1 and Theorem 29.2. Fix an admitted physical period R large enough for the finite-family demands through one order higher than the differences under consideration. Let G_{R}^{N} denote the corresponding Wilson correlation kernel on the cutoff grid, and let G_{R} be its full-sequence distributional limit from Theorem 19.1.

### 30. The local field quotient and differential system

[October, p. 326](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=326)

An equation cylinder is exactly null by Haar integration by parts, but its matched reference coordinates come from a finite-cutoff comparison. We must identify what happens to these coordinates in the limiting hierarchy of separated correlations. The comparison below shows that they account for the entire null space and allows differentiation to descend to local field classes.

At each required weight use the fixed smooth detectors constructed in Theorem 29.2. Their evaluation maps have a uniformly bounded left inverse on 𝒩_{D,N,R}^{⊥}, for every cutoff and period above independent finite-family thresholds. Passing to the chosen auxiliary projection limits gives a bounded left inverse on the physical quotient. The finite-cutoff estimate therefore does not require convergence of a determinant before it can be used. Inclusions and derivatives by matching.

Every fixed distributional derivative of a separated S kernel is a finite combination of separated kernels. It is therefore locally bounded, with the polynomial separation estimates of §23.2. On each separated compact set, sufficiently many such bounded derivatives give a smooth representative by local Sobolev embedding. Applying the estimates on a ball of radius proportional to sep(x) gives the stated inverse-separation bound for each jet. Smooth tests with disjoint supports can then approximate strictly separated positive-half-space point tests in the reflection positivity inequality. Free limits of the inclusion and derivative matrices.

All weights, descendants, derivatives, detectors, product probes, tests, and tolerances used here belong to the finite demand fixed before the weak bases. The physical schedule may admit a countable increasing exhaustion of such systems, including choices of υ, D_{t}, ϵ and the arity and degree bounds, with their calibrations in the same ordered extraction. This proves the theorem for each admitted finite system. □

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

Theorem 32.1 (Local translation and centered angular fluxes). In S, choose the conserved tensor T of Corollary 31.1, represented by a fixed real weight-four reference label, with its overall normalization still free. Let B ∈ 𝒲_{≤d} and let X be a product of exterior fields at distinct nonzero points. Choose a smooth χ supported in the unit ball and equal to one near zero, and put χ_{e}(y) = χ(y/e) with e > 0 small enough that X is outside the ball of radius e. Then local field maps satisfy

```text
− ∫ (∂_{λ}χ_{e})(y)S(T_{λν}(y)B(0)X) d^{4}y = S((P_{ν}B)(0)X),   P_{ν}B ∈ 𝒲_{≤d+1},
(32.1)  − ∫ (∂_{λ}χ_{e})(y)(ωy)^{ν}S(T_{λν}(y)B(0)X) d^{4}y = S((J_{ω}B)(0)X),   J_{ω}B ∈ 𝒲_{≤d},  ω ∈ 𝔰𝔬(4).
```

Repeated indices are summed, with ν free in the first identity. The maps are linear, compatible with inclusions, real, and ℌ-equivariant with the usual transformed arguments and indices; J_{ω} is linear in ω. They kill the unit. At a translated center the same identities hold with y measured from that center in the angular factor. They hold for smooth tested shells and enclosing surfaces on the smooth separated kernels, as in the target formulation.

The local flux maps are now available for the reconstruction below, where total-charge normalization, continuous rotations, and vacuum selection are established. The local flux and rank arguments concern separated kernels; they do not establish contact identities or agreement with a Hamiltonian regularization.

### 33. Bounded approximation on a fixed grid

[October, p. 335](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=335)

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

[October, p. 339](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=339)

To vary the coarse inverse coupling, first fix the blocking prescription from the hatted sequence with initial value β̄. This fixes the block lengths, masks, profile shapes, thresholds, tag rules, stationary path coefficients, and rules for combining coefficients. Use the same field reference coordinates, reference levels, and literal placement conventions throughout. As the target b = β_{0} varies, the exact output couplings and interactions vary with it. Each normalized block penalty uses its actual current coupling. We use the support, path, and common-label conventions of Theorem 19.1, allowing additional finite stage delays and a larger initial target.

Proposition 34.1 (Holomorphic dependence on the coarse coupling). At each fixed admitted period and cutoff there is only one successful real trial for each b near β̄ (success requires every step coupling inside the stipulated bands, with the given recursion and startup). It depends analytically on b in a common disk |b − β̄| < r_{b} independent of cutoff and period. At each fixed R and fixed level, the normalized interactions and the effective inverse coupling β converge along the full sequence of ultraviolet cutoffs. The limits are analytic in b, with uniform convergence on compact subsets of the disk together with all derivatives. As in Theorem 19.1, the field-independent scalar is excluded. The fixed-period full-sequence physical limits on any finite list of fields on a fixed compact set of mutually separated positions or integrated against any smooth separated tests also have the same analytic assertion, on some such disk which may now depend on the period, geometry and fields, but not the mesh. In the integrated assertion we use Riemann sampling with the physical mesh normalization and literal translated field labels, and allow the full separated compact including projection ties. Holomorphic dependence including at finite cutoff means continuation of the real normalized correlation with this parameter. We make no corresponding statement at infinite period, or for correlations through coincidence.

Cauchy argument proves norm holomorphy. For applications with normalized physical measures keep the scalar separately as in that theorem or work with the unnormalized coefficient ratio and real-coupling denominators. It suffices here to work first with the scalar factored out.

Theorem 17.4). Bounded holomorphy gives also convergence in the complex parameter at each fixed level. Here and below, for bounded holomorphic functions into a Banach space on a fixed disk, pointwise convergence in norm on its real interval suffices for uniform convergence in norm on strict interiors: take weakly pairing scalar tests on differences of two late elements, choosing the norm-one test anew at a point of alleged failure. Scalar normal families on the differences with these varying tests have only zero compact sublimits by the real interval convergence; this excludes failure at any compact subset. Then Cauchy gives convergence with derivatives there.

## III. Relativistic reconstruction

### 35. Overview of Part III

[October, p. 346](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=346)

Part II constructed local fields through their Euclidean correlations. We now seek a Hilbert space on which these fields transform covariantly under translations and Lorentz transformations, commute at spacelike separation, and evolve unitarily with nonnegative energy. Selecting a vacuum must preserve every nonzero local field in the Euclidean construction.

Reflection positivity supplies the first ingredients of Osterwalder–Schrader reconstruction, a Hilbert space and a nonnegative generator of Euclidean time translations. Two properties needed to continue to real time still require proof. The lattice has only discrete rotation symmetry, and the bounds must remain useful as the imaginary time gaps close. The conserved stress tensor gives the missing rotation identities. Estimates on products of reflected insertions control the limit at real time. A commutative algebra of vacuum observables describes the possible phases. Each of its characters gives a relativistic theory with a unique vacuum and the same local field classes.

Reflection positivity holds along each of the four lattice axes. We can therefore treat any one of them as Euclidean time. The proof of rotation symmetry exploits the fact that the same stress correlation admits spectral estimates with respect to different choices of time.

The argument starts with the insertions on a coordinate line. All of them then lie in one time slice for each transverse choice of time axis. Reflection positivity gives spectral estimates for the same stress correlation in these different directions. Tensor parity relates the estimates, and conservation strengthens the bound on the diagonal stress component. Together they make the outer angular flux vanish. Sections 37–39 give the details.

The fluxes through the small shells act on finite-dimensional spaces of local fields. Their short-distance limits can be tested against free Maxwell correlations. The free tests distinguish the possible linear maps, identifying the translation flux with differentiation and the angular flux with the tensor rotation action. This also fixes the overall normalization of the stress tensor.

Vacuum uniqueness follows from a separate argument. Long Euclidean time evolution first identifies the vacuum as the only zero-energy state for almost every character. Locality and the forward spectrum then bound the spectral weight at small positive energies, uniformly in the character.

The growth estimates allow all imaginary time gaps to tend to zero together. The limits are tempered distributions on joint Schwartz tests. Their positivity gives a real-time Hilbert space, with smeared fields and their finite products acting on the common dense invariant domain generated from the vacuum.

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

### 38. The gain from stress conservation

[October, p. 358](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=358)

Comparing different time axes bounds the shear components of the stress. For the diagonal time component we need a stronger estimate. Conservation holds away from a collision, so in momentum space it leaves a polynomial ambiguity. Once we subtract its linear contact term, every remaining term has degree at least three. Those powers of momentum, together with positivity of a differentiated spectral response, give the stronger bound.

We first remove the linear contact contribution. This leaves a conservation remainder with precisely the momentum powers needed below. Write Ĉ_{ab,cd} = Ĉ_{T_{ab}T_{cd}}. With the extension chosen in §36.2, it is a ℌ-covariant real matrix distribution on real momentum, symmetric within each pair and under exchange of the pairs. For the last symmetry, a stress pair is even under full inversion, so pair exchange and the Fourier convention introduce no conjugation.

This identification is distributional. On any fixed box, both K_{i} and its x_{i} derivative are bounded for 0 < E < 1 and are at most C_{m,e}E^{−2m−1} for E ≥ 1. With m large enough, (36.3) permits differentiation under the spectral integral; equivalently, one may differentiate the distribution first. Matrix Cauchy–Schwarz gives the same justification for mixed entries. The transpose from the upper-cluster convention preserves positivity on real coefficients and agrees with the real symmetric stress matrix. Verify the identity first on product tests. The spectral integral is a locally finite matrix measure on the box, so density of finite sums of product tests extends it to all compact smooth tests. This proves positivity and the lower bound c/w_{i} times the spectral matrix on the energy interval [w_{i}/2, w_{i}]. No uniformity as e ↓ 0 is required for this identification on each fixed box.

### 39. Ward identities on a coordinate line

[October, p. 362](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=362)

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

[October, p. 365](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=365)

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

[October, p. 371](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=371)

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

### 42. From reflection cells to bounded slab operators

[October, p. 375](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=375)

Repeated reflections bound a product of insertions by one-cell quantities, independently of how many cells carry reflected copies. We apply this chessboard inequality and the centered single-field bound of Hypothesis 5.4 to the Euclidean-covariant hierarchy S supplied by Theorem 36.1. For each fixed label family, including the transforms and derivatives required below, these bounds may hold only eventually in the ordered mesh and period limits at every sufficiently fine allowed fixed cell side. Their constants may depend on the family, but the normalized one-cell bound is independent of the number of reflected cells. The grid and corrected-detector hypotheses will enter the reflection and phase arguments. Write T for the normalized tensorial stress and ρ for the orthogonal O(4) label action.

To identify the algebra of vacuum observables, we first determine how spatial translations act at zero energy. We show that every vector in the zero-energy subspace is invariant under translations transverse to the chosen time axis.

Orient it so that the second cluster is later. The reflection-positive representation of S(Aτ_{b}B) has fixed cluster vectors, a transverse unitary, and a forward semigroup time at least c|b|−O_{A,B}(1) after allowing for their offsets. Spectral calculus gives ‖H_{n}e^{−sH_{n}}‖ ≤ 1/(es), and therefore

```text
|∂_{n,b}S(Aτ_{b}B)| ≤ C_{A,B,c}|b|^{−1}
```

for large |b|, where ∂_{n,b} = n ⋅ ∇_{b}. To control all four displacement derivatives, choose for each direction of b a well-conditioned basis of normals all having a fixed positive projection on that direction; a small neighborhood retains this property. Compactness of the sphere gives a finite collection of such bases, with a uniform inverse-basis bound.

At a long Euclidean time separation, the heat semigroup converges to the projection onto zero energy. Compressing the cluster operators to that space therefore retains just the correlations that will be evaluated in a vacuum phase.

### 43. Reflection invariance of the ground algebra

[October, p. 379](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=379)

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

[October, p. 380](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=380)

A character of the commutative ground algebra assigns a value to every cluster and hence gives all the correlations of one phase. We first show that every such evaluation preserves the field identities and the full quotient of local fields. Once the real-time fields have been constructed, Theorem 46.1 will also show that each character phase has a one-dimensional zero-energy space. Thus the choice of character is unrestricted.

The ground algebra 𝔄_{0} is separable. Indeed, a countable exhaustion of the finite label families, rational label coefficients, and countable dense separated positions generate it in norm by the operator-norm smoothness of the slab operators. Its Gelfand spectrum 𝔛, the space of characters of this commutative algebra, is therefore compact and metrizable. Let μ be the probability measure representing the vector state of Ω. Since Ω is separating, this state is faithful, so every nonempty open subset of 𝔛 has positive measure.

It suffices to prevent the detector matrix in any phase from losing rank. Its free limit has a nonzero minor. For the corrected product cylinders, the error in the phase moments is bounded by a ground-operator norm, so a single estimate controls this minor for every character.

### 45. The relativistic boundary

[October, p. 382](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=382)

Inserting fields between bounded slabs gives a function analytic in ordered complex times. We first take all imaginary time gaps to zero together to obtain tempered boundary distributions. Euclidean rotation identities then give Lorentz covariance and extend the continuation to the full forward tube.

Between successive bounded insertions, a positive imaginary time gap gives heat evolution and a real time gap gives unitary evolution. Only relative positions appear because the vacuum is translation invariant. For y_{1} < ⋅ ⋅ ⋅ < y_{n} and real spatial positions, define the noncommuting product in increasing order of j from left to right:

```text
(45.1)    ℱ︁_{A_{1}...A_{n}}(z, 𝐱) = (Ω, 𝖨_{A_{1}}^{∘}(a) ∏_{j=1}^{n−1}[e^{−(y_{j+1}−y_{j}−2a)H+i(t_{j+1}−t_{j})H}𝐔(𝐱_{j+1} − 𝐱_{j})𝖨_{A_{j+1}}^{∘}(a)]Ω),
```

where 0 < a < 1 is less than one quarter of every imaginary time gap. For one field take any 0 < a < 1, and for the empty word take the value one.

The Euclidean rotation identities continue to

When every imaginary relative displacement has only a positive time component, with arbitrary real relative spacetime coordinates, ℱ_{tube} agrees with (45.1) by (45.3). The infinitesimal Lorentz identities hold inside the tube as well, by the Fourier representation or local holomorphic uniqueness from the ordered-time domain.

### 46. Locality and field realization

[October, p. 385](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=385)

Analytic continuation lets us exchange adjacent fields at spacelike separation. To prove positivity at real time, we realize the boundary word functional as a limit of inner products in the selected

We realize the boundary word functional as an inner product by taking limits of jointly smeared vectors in the reflection-positive Hilbert space of the phase. For strictly ordered heights 0 < y_{1} < ⋅ ⋅ ⋅ < y_{n} and real spacetime positions, define

```text
v_{y}(A; t, 𝐱) = e^{−(y_{1}−a)H+it_{1}H}𝐔(𝐱_{1})𝖨_{A_{1}}^{∘}(a)
(46.1)                      ⋅ ∏_{j=1}^{n−1}[e^{−(y_{j+1}−y_{j}−2a)H+i(t_{j+1}−t_{j})H}𝐔(𝐱_{j+1} − 𝐱_{j})𝖨_{A_{j+1}}^{∘}(a)]Ω,
```

with the product in increasing order of j from left to right. Require 0 < a < 1, a < y_{1}/4, and a < (y_{j+1} − y_{j})/4 for every successive gap. The empty word gives Ω. At fixed strict heights these are bounded continuous vector functions and may be integrated against any joint Schwartz test in the real arguments.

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

The Euclidean flux identities specify how the stress tensor acts on a real-time field. The precise conclusion is a local commutator on the common field domain for a charge smeared in both space and time. The argument also applies before selection of a phase and is independent of the dimension of the ground space.

### 47. Proof of the reconstruction criterion

[October, p. 398](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=398)

The rotation and flux identities follow from the hypotheses on the local hierarchy. The cutoff and cell estimates bound insertions between time slices. Grid approximation then gives reflection invariance of the ground algebra, and the detector bounds preserve the local field classes under evaluation at any character. Each selected hierarchy now has the properties used above to construct its relativistic boundary. Proof of Theorem 5.7. Hypothesis 5.3 supplies the abstract data of Hypothesis 5.1. Theorem 36.1 therefore gives the continuous orthogonal action and the normalized local translation and rotation fluxes of the weight-four tensor.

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

[October, p. 404](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=404)

Consider several local fields placed close together, and measure their product using other fields farther away. At the larger distance, the cluster should look like a single local insertion, with successively finer corrections describing its internal structure. The operator product expansion makes this idea precise. It replaces the product by a sum of local fields at one point, with coefficients depending on the positions inside the cluster. Retaining fields of larger engineering weight gives a more accurate description.

We construct these coefficients for the continuum fields already obtained, and bound the error in the replacement. The same coefficients work in the unselected hierarchy and in every character phase. We also treat clusters within clusters and define Euclidean distributions through collisions of insertion points. To calculate the short-distance coefficients, we develop a perturbative prescription with normalization conditions in position space and compare it with the exact construction to every fixed order. This supplies the starting point for the conventional-scheme comparisons in Part V.

Here X denotes the fixed exterior test. The constants depend on the fields, the horizon, the test norms, and the geometric separation conditions. The powers of r are those predicted by engineering dimensions. The logarithms allow for the running coupling and field normalization. Increasing h improves the power of the remainder, at the cost of controlling a larger finite set of fields.

The local sum reproduces the finite list of measurements used to choose its coefficients. The

The diagrams still require normalization conditions for the coupling and the fields. We impose these by prescribing a finite collection of correlations at separated positions at a reference scale. An interaction test fixes the coupling, while the remaining tests fix the normalization and mixing of the fields. Their linearizations in the free theory are nondegenerate, so the conditions can be solved near weak coupling.

Comparing the exact and perturbative calculations. The perturbative calculation approximates each integration by finitely many terms. The exact source calculation also contains the discarded higher-order terms, inherited remainders, and large-fluctuation contributions. We must control all of these through repeated blocking, including the steps at which insertion neighborhoods meet.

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

The infinite-volume limit. Scaling gives G_{R}(z) = R^{−2}G_{1}(z/R) in distribution and hence smoothly off the indicated diagonals. After the two curls, the smooth correction to the fundamental solution is therefore O(R^{−4}) on a fixed compact, with the corresponding derivative estimates. Differentiating the fundamental solution twice and antisymmetrizing gives (51.2), as also calculated in Section 24. □

Lemma 51.2. At fixed j, uniformly in N > j and period,

```text
sup_{x,y} ‖P_{N,j}^{soft}(x, y)‖ ≤ C_{J_{j}}M^{−4}
```

with constant depending on J_{j}, J_{j+1} but independent of the finer smoothing indices and block ratios. The same bound holds after clover placement at either or both ends.

Lemma 51.2. For example a bound replacing M^{−4} there by only M^{−4+δ} with fixed δ > 0 would leave an uncontrolled factor a_{N}^{−δ} when undoing the top scaling before N tends to infinity.

The Gaussian propositions determine the covariance contribution to this channel. Completeproduct reports also require the transport and normalization hypotheses just stated. Conversion at positive powers of g_{m}, the running physical frames in the fixed infrared normalization, and the remaining tree-order channels require further arguments. In particular, retaining the actual filter kernels does not by itself identify the result with another named scheme. An all-order formalto-exact estimate with coefficients depending on m, even accompanied by free convergence with inverse-ρ_{m} errors in those coefficients, is not yet the conventional perturbative singularity claim. For a simple numerical illustration of the logical issue with that type of inference alone, even a purported leading coefficient c_{m}^{(0)} = c_{∗} + 1/Λ_{m} with no higher terms at all would allow an exact value equal to c_{m}^{(0)} with zero remainder in such an estimate, while approximation of that value by the scale-independent c_{∗} with O(g_{m}Λ_{m}^{q}) error would fail for every fixed q. This example explains why the scale-dependent diagrams require additional identities or estimates before they can be identified with a fixed perturbative prescription.

### 52. The Gaussian report at arbitrary fixed horizons

[October, p. 416](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=416)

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

We next need bounds on the full captured numerator, not just one-field regressions. Here we don’t take a model norm limit over perturbative orders. In the Gaussian calculation the following direct bound suffices. Recall that every column uses independent test data before applying the joint profile and its own physical factors, with the center test left for capture. Norms in input vectors of a fixed dimension and fixed test seminorms will be understood; estimate at most unit inputs. Write y_{i} = 1 + log Λ_{i}.

We complete the proof of Theorem 52.1. First there is an exact finite-step identity behind the comparison. Use arbitrary v_{s} ∈ V_{h_{s}}. With M = M_{k,N}, build one polynomial at the top site 0 as follows.

The Gaussian calculation identifies the order-zero coefficient prescription. The interacting comparison also requires control of the error between the exact and formal calculations, developed in Sections 62–71. Under the hypothesis that the removed-regulator formal operation there at degree zero is given by the full unmasked conditional prescription of Section 52, with full Gaussian filters and addresses and the corresponding cover and soft-stop limits (or differences flat for the comparison here), Theorem 52.1 gives a tree-order conversion at the reporting scales for all finite horizons. The hypotheses for this implication include taking cover coefficient limits in the prescription, in particular any needed replacement of finite-period computations in the ordered extraction of the Wilson construction by such limits, including wrapping-jet conventions; use the removed-regulator free covariance G_{i}^{N} of Section 17 in this sense (at finite top its cover prescription, then increasing top). They also require identifying the formal degree-zero graph with the stated Gaussian operation, including any neglect of early histories, use of the intended soft return rather than a separately normalized conditioned reading, and the physical Gram readout defined in Section 52 after formal comparison.

For example, in the Wilson effective integral the kinetic prescription and conditional Gaussian on the cover arise inside a local comparison with clamped and forced partners. The present coefficient uses the free chain throughout. To identify it in the interacting comparison one must undo the clamping, wrapping and other comparison operations with sufficient accuracy. Higher orders require additional terms even for the transfer of the action and the letters.

### 53. First-order continuum normalization

[October, p. 434](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=434)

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

[October, p. 446](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=446)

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

[October, p. 450](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=450)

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

[October, p. 455](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=455)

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

Taylor argument identifies Gaussian-diagram coefficients. We will only use the tree prescription below. In particular, we never need an asymptotic Laplace expansion uniform over these increasing regulators to prove a coefficient identity.

Lemma 56.1 (Orbifold bulk and point defect). With the finite-order and bulk inputs just described, at every step from N down to ℓ the effective formal unmarked density on the inversion quotient torus has the following form before the output-link Haar Taylor expansion: (1) its constant is discarded (use a common normalization in all marked calculations);

From now on estimates on polynomial series (at most order p) mean bounds for all their coefficients, with a maximum or their finite sum as preferred. Field ranks throughout the following lemma can be any fixed finite ranks needed at order p; for example if the initial sources have rank at most r_{∗} + e at order e, then connected marked transfer retains such a bound (an additional interaction vertex attaches by at least one pairing in a spanning tree and can add at most its own degree to this count). We use only global-color-scalar, locally gauge-invariant series as evaluated sources. In particular gauge invariance through p of one such series on a lattice means its Ward equations through this order hold for arbitrary site parameters of the cover (periodic equivariant ones on the quotient), with the rescaled transformation as in (56.6), including the contributions from its own lower-order coefficients. It’s enough that inputs with test variables are invariant for each fixed test. All sums in the Ward identity on the cover can be tested on bounded arguments and generators; the moment bounds justify all regroupings and also use of bounded polynomial growth up to the orders in those moments.

Lemma 56.1. The conditional law preserves gauge and global color covariance, including inversion where applicable, so these maps send invariant series to invariant series; for I_{i} on a localized cover insertion this also follows from the finite-period calculation by rooting kernels and taking a period limit at fixed indices (absolute convergence and loop error bounds as in the proof of Lemma 56.1). In expressions such as I_{v←u} use the product of steps i = u, u − 1, . . . , v + 1 in order.

### 57. Stable formal single-mark estimates

[October, p. 468](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=468)

We prove the single-mark formal estimates assumed in Section 56, together with a matching lemma that supplies its residual condition (56.17). The argument uses the bulk formal vacuum, coupling and quadratic bounds stated there. Its conclusions control the one-mark coefficient graph used in the comparison. Strengthen the pre-block constants and the structural caps ℒ for the finite demands of this proof.

Lemma 57.1 (Same-component formal source contraction). Suppose a rooted gauge-invariant series F has π_{i,h}F = 0. Take its order-e coefficient of potential rank r. Denote by 𝒟 its deterministic transfer on this component, namely L_{i}^{h} times preimage-average pullback with A_{tr} and the affine test maps. Then for moments (57.2) and sufficiently large L_{i},

```text
(57.3)                   |(𝒟F_{e,r})|_{u} ≤ C_{pre}L_{i}^{−1}|F_{e,r}|_{u} + Cℒ︁^{C} ∑_{a<e,r′} |F_{a,r′}|_{u}.
```

Moreover π^{0}(𝒟F_{e,r}) depends with polynomial ℒ cost on only the latter smaller-order components; in particular it vanishes at e = 0. The estimates apply to the full output kernel before lookup in a graph. The other operations needed in a formal step, including conditional contractions and insertions of positive-order vacuum vertices, are bounded on this same norm by Cℒ^{C} (with finite-order degree bookkeeping).

Theorem 57.2 (Coefficient graphs and matched sources). Assume the bulk quadratic and vacuum supplies in Section 56. Strengthening the structural and pre-block choices as in that section for the finite demands now needed, the single-mark formal estimates there hold. More precisely: (1) The primary graphs Y_{i,h} and step transfers T_{i−1←i}^{h} and their inverses are well-defined through each fixed order and have moment (or coordinate) bounds Cℒ^{C}. The same polynomial bound applies to ordered products of the latter inverses throughout any part of the range. Zeroth-order matrices satisfy the Wick intertwiner (52.13), with W_{N} at the top independent of the filter convention (it uses the top Wilson free covariance and the section).

In particular (57.5) supplies the hypothesis for (56.18). These formal estimates at positive order do not require a covariance splitting statement for interacting expectation or a representation norm on gas activities. Their use for the actual Wilson theory is the separate represented-density comparison developed in Sections 62–70 and assembled in Section 71.

### 58. Comparison of formal field spaces on one regulator

[October, p. 473](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=473)

We compare two formal field constructions on the same regulator and fix their relative normalization by separated position tests. The inputs are Theorem 55.1 and the estimates of Sections 56–57. Equation and test-derivative directions must be removed before field mixing is estimated. Within a fixed engineering grade, orthogonalization alone need not fix the orientation of the field basis.

Let 𝒫_{h} : V_{h} → 𝒱_{≤h} be the linear Maxwell/on-shell and address absorption map of Section 52 (a test derivative is minus a derivative of the whole field). Choose a homogeneous basis of ker 𝒫_{h}. We can and do represent it by fixed combinations of the following top kernels 𝒩_{N,b} in each needed comparison. They are normalized formal series of bounded finite support/moment sizes before the physical factor at any indicated horizon, and have two properties: • At leading order their top Wick projections

```text
(58.2)                                π_{h}^{0} exp(1/2 G_{N} : ∂_{A}^{2})𝒩︁_{N,b}^{(0)}
```

are the prescribed homogeneous kernel vectors of weight d_{b}, plus possibly fixed contributions of higher weight through h (and no contribution of lower weight). • Every full orbifold-regulated perturbative integral with one such source summed over top roots vanishes on the separated tests used here (at every calculated order, and with any of the specified top regulator columns or differences in all the other slots). No small-coupling estimate is required for this identity. We require only that all other stencils have bounded top spatial support and address offsets, or supports bounded by any prescribed fixed sizes compared with the top mesh separations; all uses here are bounded stencils at fixed horizons.

Two arrays agree here to the indicated error when their correlation coefficients agree on every separated profile, at each finite arity admitted in the fixed-order comparison. These can be calculated by the conventional top lattice diagram rules with the chosen IR regulator by (56.11). Powers of ℒ may multiply the vanishing ϵ errors. We can shrink ζ > 0 at will by a fixed amount when absorbing them.

Theorem 58.1 (Finite regulator position criterion). Under the stated hypotheses, the arrays using procedure-1 pivots as fields and those with procedure-2 pivots as fields differ, through the stipulated formal orders at common coupling, just by a real ℌ-intertwining, filtration- and unit-preserving change of frame with identity leading term and coefficients polynomial in ℒ , up to errors of order ϵ^{ζ}ℒ^{C}. Applying the same nested position-space normalization conditions of Section 55 removes this frame change, giving equality at the same type of accuracy. Moreover one may define the same position-normalized coefficients directly from top Wilson diagram rules, starting with just the pure on-shell bare columns with top Wick subtraction (W_{N,n}^{−1}ι_{n}e_{d} at horizon n, with engineering scaling as in (56.11)); no procedure-specific positive-order terms in these bare columns are required. Those position-normalized arrays again agree within such errors (at the same formal coupling variable). This starting rule and the position conditions are independent of block filters. This is prior to fixing a common position convention also on the coupling itself.

### 59. Bulk perturbative supplies and fixed-order UV tail control

[October, p. 480](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=480)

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

Subtract the entire output base in the current coupling variable (g_{i}^{−2}). Determine packets successively in coupling order starting with the first unmatched terms: these are closed in each linearized potential leg, since the rescaled Ward variation has leading gradient part and every earlier degree was matched invariantly. Split by definite field ranks. There is no color scalar rank one, and the rank is at most e + 2 at every first unmatched vacuum degree e, by the connected valence count (also each already subtracted completion introduces further fields only with further powers of g_{i}). For higher ranks r ≥ 3, lift by the arbitrary-arity curvature image theorem cited just before (59.3) and complete gauge invariantly using covariant plaquette chords and parallel transports with fixed paths. For the potential kernel of rank two, closure and signed permutations ensure vanishing to at least second order in external momentum at zero. Indeed the homogeneous constant term would annihilate every gradient direction from the infinitesimal Ward identity as momentum tends to zero along arbitrary slopes; hence it is zero. After shifting to link-midpoint phases, total coordinate inversion makes the quadratic potential kernel even in p, giving also zero first term, independently in all tensor components (the two covector signs cancel). Thus one can lift it to curvature as stated. The zero-momentum value of the lifted, symmetrized curvature tensor is a scalar multiple ω_{e} of the kinetic pairing, fixing ω_{e} so that ω_{e} times the base Hessian at leading order gives the same zero-momentum curvature response. Indeed sign and permutation symmetry leave only the ordinary curvature metric on positive faces, and color simplicity leaves only its scalar. This scalar is independent of the lift since it can equivalently be evaluated on any nontrivial transverse test of the quadratic leading momentum jet. Subtract ω_{e}g_{i}^{e−2} times the entire output base and lift/retain only the remaining curvature packet (or use the lifted tensor with ω_{e}H_{i−1} subtracted directly). Its curvature coefficient has zero value at constant momentum. All finite higher vertices of the canonical invariant completions just used cost powers of length and Cy_{i}^{C} per path coefficient, so all strict operations are bounded with a fixed increase in moment demands. Notice that no lower-rank packet at a previous degree could have contributed rank two again from its nonlinear higher-degree completion, and rank-two packets already exhibited at lower orders have affine-null leading quadratic response.

The bulk estimates control how a formal kernel at a fixed scale changes when the fine cutoff moves. To obtain the same rate for a report we must follow that difference through marked transmission, capture and the soft stop. Use product profiles with scales and fixed-derivative norms bounded by fixed powers of Z and with reciprocal separations in measurement units bounded by powers of Z. In the moving OPE application use ρ = r/a_{k} ∈ [Λ_{k}^{B}, Λ_{k}^{B+1}] for such product tests. More generally include profiles in fixed compact shape sets, with engineering-normalized radii and derivative costs as needed. Work with all finite input and output horizons and use the same OPE prescription as in (52.4) (with interactions included); for products use the full input and report defined in Section 52. Require log λ_{j}, the soft reading age in the window j ≤ k, to be bounded by a fixed power of Z here. When working at fixed parameters and fixed reporting scale this allows arbitrarily chosen fixed j, with constants polynomial in its age if one includes that age in Z. Let the capture cell side in measurement units be bounded by a fixed power of Z and at least one. Write M_{k,b,j,N}^{h} for the formal output coordinates as in (52.3), with intervening couplings all reexpressed in g_{k} in the fixed polynomial algebra.

Proposition 59.2. Under the strengthened quadratic and formal schedule hypotheses in this section, the full-alphabet formal product reports have bounds, including all their stipulated coefficients, polynomial in Z and log λ_{j}, and have UV limits with regulator differences

```text
(59.8)                ‖M_{k,b,j,N}^{h} − M_{k,b,j,N′}^{h}‖ ≤ CZ^{C}(a_{N}/a_{k})^{ξ_{p}},     N′ ≥ N,
```

for some fixed ξ_{p} > 0. Here the input master vectors at k are identical (keep their linear norms as multiplicative factors), or one uses the finite pivot maps at each cutoff with common coefficients on those pivot labels. In particular the coefficients in the full ultraviolet limit differ to the same accuracy from using the finite top N; any subsequences in the formal supplies yield this same answer. These estimates are for the formal coefficients only, measured in the indicated common variable.

In particular the position-normalization frame operation of Theorem 58.1, including when started at the bare regulator with just the W_{N}-subtracted columns and no specific filter corrections, produces a convergent continuum correlation array order by order after expressing consistently in the auxiliary g_{0}. Changing that coupling convention remains separate. Moreover this result uses a fixed block factor chosen sufficiently large for all the listed requirements (and a fixed sufficiently high smoothing index); by itself it does not assert that a single fixed-block choice suffices for unbounded horizons or orders. Nor have we here identified all its formal coefficients with continuum integrals in a regulator-free conventional scheme.

### 60. A position scheme and continuity in the measuring scale in perturbation theory

[October, p. 489](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=489)

We now fix a common position-space coupling and prove continuity in the measuring scale for the formal correlation predictions. We work with lattice perturbation diagrams on separated supports and the even orbifold infrared regulator. These position conditions concern only separated measurements. Keep fixed positive separation in scaled units and every additional finite derivative order needed on tests and projectors. The diagram prescription is independent of the actual hierarchy’s variable blocking filters. Operator-product coefficients require the further far-probe argument of Section 61. The hypotheses and admitted data remain those of Sections 56–59.

We use a position coupling determined at these separated supports as well. Include horizons through at least six in all estimates used for the following coupling calibration. For any position-normalized formal perturbative array let 𝒯 now denote the test on its connected three-point correlation described in Section 54: take the three field labels b, U, U of (54.2), smear on a fixed compact of separated configurations with all distances greater than four of the assigned length units, and average under the same SO(4) action on positions. Choose a test with nonzero value c_{𝒯} on the first-order continuum calculation there; the section constructs such a choice. Take orthogonal ℌ-equivariant lifts for the physical labels in the interaction diagrams. In the continuum first-order convention of that section there are no equation ambiguities in evaluating this particular connected continuum reading. It has two properties used below: c_{𝒯} ≠ 0 for every nonabelian simple color algebra, and adding any simultaneous first-order real H-covariant filtration-preserving field shifts in the free correlations makes no contribution to this test. It’s important that this latter statement is at first variation about the free fields, not for arbitrary mixing at nonzero coupling.

From the limiting auxiliary array G^{∗} of Remark 59.3, solve (58.7) coefficientwise and reexpress in its own g_{X}, defined above, which is a well-defined power series inversion by (60.1). Denote the resulting limiting array by 𝐆^{X}. At the finite Wilson PT regulators along the corresponding spacings (fixed odd block factor L with constant admissible smoothing), we may calculate this limit using the following X-space scheme: (1) use the top Feynman rules of Section 56 (gauge, action, and invariant-operator stencil vertices, including link measure and gauge determinant, normalized by the common vacuum integral) at top spacings L^{−n}, with the compatible even period and center averaging as in Remark 59.3;

(2) for the local invariant operators start at the bare top Wick-subtracted lattice basis specified in Theorem 58.1. Renormalize them by triangular mixing through the engineering horizons, preserving the unit and real and lattice tensor symmetries, imposing the fixed numerical continuum conditions (58.7) at the indicated physical length;

### 61. Extraction using far Euclidean probes

[October, p. 495](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=495)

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

[October, p. 506](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=506)

We now compare actual marked densities with their perturbative representations. This requires a projection that survives the exact re-expression operations used in higher-order Taylor comparisons. Such operations can enlarge supports, move indicators together with their companions, sum aligned paths, or replace invariant tensors by fresh path completions. They preserve the evaluated density but need not preserve its original labelled vector. A contraction estimate on labelled representatives therefore cannot be applied directly to a difference that is small only after re-expression. The wrapping rule in the canonical projection of Section 3.3 creates a related issue at finite period. We resolve these representation questions by defining a projection on the density germ and proving the corresponding graph and contraction estimates.

The germ is evaluated on a test background. It need not solve the periodic equations of motion. The normalization gives π_{i}^{♮} = I on the section as long as its whole stencil fits in the chart, and this projection is exactly invariant under equality of the density on the germ. Every remainder label in the representation whose full support fits inside the inner chart has zero projection, by its joint nullity; having a support within that chart ensures it is nonwrapping since we can take c_{∗} smaller than the construction’s threshold, and retain every relevant path label even if it evaluates to a smaller stencil. For the other labels, the finite radial directions have at worst polynomial costs in n_{i} (and fixed powers of t_{i}^{−1} if estimating derivatives before their normalized output weights).

### 63. Re-expressing marked densities for the local comparison

[October, p. 510](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=510)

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

after rendering (p ≥ 2, 0 < η < 1/2 fixed; for an iterative application preserve the same order with step-local polynomial and admitted-envelope slack). A finite-period calibration may add a term e_{i}^{♮}, for example a change in the coefficient of the masked base action. Its regular norm and its supremum on the full group, including the clipping terms, must be bounded by a number δ_{i}^{cal} satisfying

```text
0 ≤ δ_{i}^{cal} ≤ C_{J}t_{i}^{−C}(n_{i}^{−1} + e^{−cn_{i}/M_{i}}).
```

We now iterate the local comparison on the actual

Gaussian integration. More explicitly, in the proof of Lemma 16.1 the surviving short regular terms use the analytic germs of Wilson, base and lower prescriptions on the common good hull after the displayed row cancellation to orders three and four, with longer path tails bounded exponentially. All the holonomies are analytic with that same fixed-order hull control to any stipulated finite Taylor order; the unmasked difference from the stipulated formal top supply is now zero through that order in ordinary potential jets up to the exponential path-cut errors. Use exactly the same conversion proof just given and compensate masks against the already available forced startup gas (the construction’s exponential in number of flagged sites includes the strong reserve there). The initial numerical regular error therefore has size at most p_{i}^{geo}g_{N}^{p+1}, with constants and Hessians normalized as needed (rank-two affine extraction of the residual is permitted). The leading kinetic coefficient at the Wilson cutoff already has its prescribed value. Any finite-period calibration needed in this representation obeys the bound below.

### 64. Propagation of the actual-to-formal comparison

[October, p. 528](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=528)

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

For a single cluster we can afford polynomial costs over the short interval ending at capture. When the captured source is placed throughout a replication array, its bound must also be uniform in the volume. We track both requirements in the marked transfer.

We now pass the representedsource estimates to the physical hierarchy. To reach the character phases we carry the complete replication bounds through the common ordered limits. We take the construction’s field hierarchy construction and its uniform complete cell and limiting estimates (and the corresponding estimates on the rank-preserving phase, where in use, via its ground-compression argument) as inputs at this step. Again register every fixed finite derivative, test and norm demand in advance, picking fixed representatives with their exact stencil and path conventions. We state where the preceding extensions of Parts I–III estimates are used.

### 65. Ultraviolet asymptotics on fixed physical fields

[October, p. 542](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=542)

We now interpret the position-scheme comparison on fixed physical field labels. We need to control the growth of field normalization from a fixed reference scale to the ultraviolet. An arbitrary exp(o(s_{m})) loss in this transport could overwhelm an error bounded only by powers of the running coupling. We must also identify the physical rotations and stress; Gram positivity of position data alone does not determine them. We prove these statements assuming that the continuum and RG hypotheses of Parts I–III and the represented physical product comparison described above (in particular (64.9) with its perturbative comparison on the filtration pivots) are all in force. Section 71 verifies these inputs for the Wilson hierarchy. Use smooth separated test functions at positive separations unless specified; normalization scales are positive real length inverses tending to infinity. For convenience write O(g^{∞}) in an asymptotic comparison to mean a function/discrepancy smaller than every prescribed coupling power eventually (not a uniform statement in the number of powers); when comparing a family to a formal series to all orders, the analogous notation will mean its full asymptotic expansion, with any finite number of additional powers supplied on computing additional terms. We use real filtration-compatible changes of frame throughout, fixing the unit.

We first test the leading term of the scale generator. The test allows a further real, grade-preserving change of frame with leading term the identity. For the scale generator b̌(g) in Section 61, one has

```text
(65.1)                                    b̌(g) = O(g^{2}).
```

We next extend the scaling comparison from bounded-ratio windows to a fixed infrared field basis. Write t = log μ and g(t) = g^{ex}(μ), for sufficiently large t, and suppress the grading cutoff in matrices. The engineering normalization of the continuum position convention and the running-coupling asymptotic of Parts I–III imply

```text
g(t) ≍ (1 + t)^{−1/2}.
```

This also follows from (65.4) and the scale-one-mesh leading equivalence with the Wilson running coupling. Taking any dyadic step, say σ = log 2, we have

```text
g(t + σ) ∼ ψ_{exp σ}(g(t)),     ψ_{exp σ}(g) = g − (11C_{A})/(48π^{2}) σg^{3} + O(g^{4}).
```

Consequently, putting b_{0} = 11C_{A}/(48π^{2}), the full log-length dependence itself has the textbook-form asymptotic solution, up to one real trajectory constant. More explicitly choose a formal primitive 𝒯 (g) of 1/β_{X}(g), with leading 1/(2b_{0}g^{2}); take the integration constant in that formal primitive to be zero and include the possible log g term. Termwise integration is well-defined because the Laurent series begins in degree −3. The formal flow identity implies

```text
𝒯︁ (ψ_{τ}(g)) = 𝒯︁ (g) + log τ.
```

For the actual coupling and finite truncations of 𝒯 , this holds up to any required O(g(t)^{P}) on the bounded-ratio window, by (65.4) at sufficiently high order, finite Taylor’s theorem (including the explicit log derivatives), and formal cancellation through that order. Thus 𝒯 (g(t)) − t tends to a finite constant, in the following precise all-orders sense. Choose a truncation giving dyadic-step remainder of order P > 4. Sum it over future dyadic increments using g(t) ≍ t^{−1/2} there; the sum converges, showing a finite limit along those increments, and also giving deviation O(g(t)^{P−2}) from the limit for that truncation. Uniformity for intermediate bounded-ratio steps gives the same limit for all t → ∞. Increasing P doesn’t change the constant since later added terms of 𝒯 tend to zero, and repeating the estimate gives the claimed comparison to all requested orders. This entails in particular the usual inverse-power-log expansion of the measured g(t) if inverted; no inference about an analytic beta function beyond its calculated formal coefficients is intended.

### 66. The leading trace coefficient

[October, p. 551](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=551)

We calculate the leading trace coefficient of the translation-normalized stress in the prescribed scheme. This coefficient tests the coupling and stress normalizations together. Conservation of the spin-two part leaves it undetermined. We identify the trace as a local field through its separated gauge-invariant correlations, using the formal and physical comparison and Ward identities of Sections 60–65.

Proposition 66.1 (Check by integrated insertion). In the aligned homogeneous X convention with these choices, within (65.9), one has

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

omitting its unit, with T^{0} traceless. The Ward calculation holds equally if stress is centered throughout and the response array uses the same vacuum subtraction for the stress slot (one-point subtractions in a separated divergence or translation-shell integral vanish). Parity gives d(g) = O(g^{2}) since T^{0}, S are both even and the determining rank and identities are equivariant; alternatively retain an order-one coefficient at first and it will vanish by the same projection calculation.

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

In particular assume the strengthening of finite demands for all the involved families including derivatives and reserves on one schedule. Coefficient representatives can use the detector and radius prescription in Section 50, identical on all such calculations, including any finite slowing down of the radius gates as used for Proposition 67.2.

Use the construction’s grouping on the complete product now as a weight-h source.

This yields the grouped-source matching estimate at every fixed k(r) eventually in cutoff and period.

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

[October, p. 570](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=570)

The spatial argument in Sections 64 and 64.3 identifies the exact RG report with the intrinsic physical OPE and controls its error after applying the physical inverses. The proof uses the exact source and replicated-array estimates. It does not assume an all-order density re-expression. Section 70 combines this spatial estimate with the additional analytic and formal inputs needed for the perturbative comparison.

Theorem 69.1 (Exact signed-source report and replicated error). Assume the Wilson data of Theorem 68.1. Use both the unselected hierarchy and its character selections there.

Theorem 22.4: the output cover support of a term with q ≥ 2 distinct roots spans those separated u regions (also with multiple alternatives for one slot there is at most one per copy slot in a nonzero term), hence has a traversal gain exp[−cqM_{i−1}]. Keep any fixed support reserves needed for the next such step. This closes the small-radius joint-propagation mixed norm to u jointly. • At u the full cell replication uses at most a fixed number of compact-root options per physical cell (the u mesh, 𝔰 and the number of tests in that cell are fixed). Undo final radii only on those marks being selected, apply the normalized test maps on these compact address sets and finally sum root alternatives there, with physical factors a_{u}^{4−h_{s}} and the given measuring factors. Use the stop estimate (22.15), whose product proof applies verbatim with these test costs. After taking the R-array replication root the per-site factor is fixed (O_{m}(1) at this step), and the per-selected-copy factors stay fixed as R varies. Chessboard then gives the claimed boundedness of each such tested top cylinder in a matching cell with any further separated insertions, by splitting the integral into the slots’ compact locations with margins and using the same estimate per slot. Reflection and translation fits for smooth compact tests require no cutoff stencil growth except the fixed top label halo about each sample; centers can be assigned at their actual locations inside the required seam cells as long as their supports fit with the needed margins. Applying this estimate to all translated tests which so fit doesn’t require hierarchy compatibility of their center location: include as above the entire u-preimage neighborhood of each such test, with sufficiently wide but fixed separation of choices across reflected cells, leaving the test pull as the actual shifted evaluation at those roots. The top coefficient vector at m is the same at every position. Seams for this calculation must themselves induce admissible hierarchical symmetry and translation copies of these master columns; those just specified through depth u do, so all reflecting coefficient transforms and preimage sets agree exactly. To test with multiple cells in one configuration use those same seams as needed for the chessboard factors (they can be chosen from the a_{u} grid after taking u sufficiently deep, with fixed relative margins). These observations apply to the fused array below also. • Now replace each test derivative at top with its finite-difference representative exact through a fixed Taylor degree A > h, and sum by parts. On compact physical tests with those derivatives the replacement error is O(a_{N}^{A+1−h}e^{o(s_{N})}) in full-group sup norm by the top budget, and vanishes also in separated moments with any number of copies by the same cell argument. The resulting top stencil summed against the untranslated test is literal with its full estimated budget: it is just a_{m}^{h}a_{N}^{−h} times the finite linear combination of the stencil translates, with coefficients within the inverse-string and top goods and full-group bounds. It fits in a fixed top halo. Apply the consequence of Theorem 30.1 described in Section 64.3 and checked on planes at the end of the proof of Theorem 68.1: this uses ordinary detector and equation/Haar matching on literal stencils with that budget, the equation error times 1 + ‖v_{⊥}‖ from the presentation, and absorption in fixed physical detectors. The requisite bounded detector values can be taken from smooth tests. More explicitly, the comparison with the common physical match at the fixed reference follows from (22.6) and (23.15) applied to this literal cylinder, with bracketing of its literal and orientation translates permitted here; its equation comparison is exactly the array error (30.3) with this presentation and the perpendicular top match added. Choose smooth separated detecting tests with those bounded values from the previous bullet. Such detectors for the origin reference can use a compact center smearing and the same translation on the exterior, by translation invariance; the lattice error in using exact translates vs the smooth profiles there vanishes with N from the smooth convergence of those profile-function tests and the uniform test-family bounds. The left inverse is fixed in the continuum and bounded also on the finite-regulator physical complement for those tests by the detector convergence and rank. The finite-cutoff detector absorption used here is recorded explicitly in Theorem 29.2. Thus the detector absorption following (30.6) bounds v_{⊥}. This identifies each literalstencil limit with a field in W_{≤h}. To pass the identification through a joint moment, insert the matches successively. At each replacement keep the other matches as bounded physical primaries or as vanishing discrepancies with their own replicated cell bounds. The exact equation cylinders enter as Haar identities on disjoint stencils. The errors vanish on each such test also on arbitrarily many copies to be used in a subsequent ground compression by their own 𝔷 estimates (take fixed many copies first). It follows that limits of the normalized top sources themselves realize U_{m,h}^{♮} upon the common subextraction of limiting bounded reference and detector data, in those same separated moment tests. The identification also holds in the character phase: the ground kernels of these field combinations are identified from those moments and the unselected reconstruction, or apply the same copy bounds in the field-class preservation argument of Section 44. The exact T_{i} matrices at fixed admitted levels likewise have uniformly bounded norms and inverses with the reference conventions there. Take their limits along that refinement also. Keep one such common diagonal subextraction on the countable assembly of these demands (extend from a dense set of profiles by the uniform test bounds). Then exact transmission with this normalization gives the exact claimed between-level identification. These arguments assume the cited Wilson hierarchy and full cell estimates, not just test-by-test compactness of moments. • Finally, for π_{n}^{W}U_{m,h}^{♮} propagate the coordinate graph of low joint weights < n, using (62.1) and the true normalization including the germ errors. The leading matrices have the diagonal gap L_{i}^{−1} and zero upper-right block from high to low weight, with the pre-block bounds just as in (62.1). Thus the matrix calculation in the proof of Theorem 68.1 gives the same cone and transverse bounds for this alphabet, including also test-unit letters. In verifying its graph cost in the threshold coordinates here the additional matrix error on top of the inequalities there is O(C_{J_{i}}L_{i}^{h}η_{i}^{w}) on the graph columns by (62.2); this fits every stipulated margin. For the filtration containment of that plane in the limit re-encode its corresponding cutoff cylinder at horizon n−1 as in the same proof, here using also the identical address-to-finite-difference conversion on that top cylinder: the top vector starts supported only in top weights < n, and the factor e^{−(h−n+1)s_{N}+o(s_{N})} in its size cancels the change of announced engineering power at top. Its fixed-stencil presentation is therefore subexponential after that re-encoding; the already established higher-family field/test bounds give the bounded detector readings needed for the same lower-equation absorption step in the proof of Theorem 30.1 (on that family of low-plane vectors use uniformly bounded physical reference coordinates at the fixed reference before doing the re-encoding). This proves containment exactly as in the cited proof. Hence transport to a fixed admitting reference in any graded quotient of weight n still costs at most e^{(h−n)s_{m}+o(s_{m})} and endpoint t/g conversions cost e^{o(s_{m})}. The physical measuring factor a_{m}^{h} then gives (64.6). The complete signed report discrepancy We now place the difference between the product and the exact report in a replication array. Fix m, b, r first and work at any N sufficiently finer, with constants uniform in R as for the preceding ordered limit. A replication arrangement will use a fixed physical cell side 𝔰 with the seam fits just discussed, chosen small relative to the exterior clearances but large relative to r, with compact product center test supported in its interior with positive margins. Strengthen u initially so all its geometry, including that of the exterior detectors, fits with the required u-mesh separation. As in the preceding argument allow arbitrary center location inside these cells with those margins, reflected with hierarchy-compatible seams. Preparing a product cylinder in a copy uses the complete product of the normalized top cylinders on the relative shapes with arbitrary integration of the center against this compact test, real or complex, without removing a constant or its cross terms. Use as cutoff roots in its slots every preimage of all center-support u ancestors and all their bounded physical enlargements sufficient to include any contributing root at m or b in that product.

The count per prescribed root proves the grouping estimate even when the number of possible roots in a whole macroscopic cell grows.

Therefore those decaying envelopes are permitted in the complete mixed continuation to u, with only the adjacent ratio L_{i}^{γ} and the finite conversions discussed above. At u use the denominator and full cell replication estimate as for the field proof, including the physical a_{b}^{h} per discrepancy after capture.

### 70. All-order comparison of exact and formal correlations

[October, p. 580](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=580)

We combine the local comparison estimates into an all-order asymptotic statement. The comparison must control the supports and normalization of the marked density in both calculations. Parts I–III supply the exact Wilson estimates. The preceding sections supply the formal estimates on their stated domains. The comparison retains the full represented density through every change of labels and supports.

Theorem 69.1’s proof. For the perturbative comparison of Section 64.2, on actual allowed separated positions at output m the mixed coefficients reaching m from above have the spare traversal exp[−cρ/M_{m}] and radius inverse at that output (on unit column inputs) just g_{m}^{−O(1)−o(1)} per marker, using the envelopes of Section 64.2. The proof of 22.4 supplies that estimate through reclosures also: before each step’s radius restoration on a mixed output, all re-expression-induced changes in the full polynomial from the singleton choices or unmarked normalization changes use the very same support rules, retaining every old Markov/root label and all excluded partners or indicator differences on their actual merged forced labels. A coherent main-log replacement for an individual singleton is put back with its small discrepancy and any canonical costs counted in its envelope at each output, and marker-set products of these and all their indicator changes are estimated at the provisional radii exactly as in Section 64.2. Thus location attachments to distinct slots in any reclosed mixed output at this fixed load still connect all its actual roots by the support cover before radius restoration, retaining the stated traversal reserve. To obtain this connection one must retain the supports and old mask predicates as in Sections 62–64.2. Matching singleton values in a seminorm that forgets the labels would lose the information about which roots the support spans. The formal upper tails there, using the exponential kernel estimates strengthened above, supply the analogous error on any early mixed connection. All these terms may therefore be continued to the b capture and ignored to the indicated powers (pay even every rough close-step polynomial in continuing these spatial/exponentially small terms). Terms not ignored include the full singleton product reconstruction and units. For positions previously forbidden by the m-output separations the corresponding complete-capture values against Ψ are still literally zero, as just checked on the regulated cells, including under earlier or later consistent polynomial re-expression choices. Together with the stable-state and soft-feed comparison in Section 64, these estimates give for M_{m}^{Xrep} at every requested order p just the A report with the universal perturbative stop and with remainder O(g_{m}^{p+1−η}ν_{t}) in full coordinates. The argument may be applied first at finite top on the same trajectory, using the coefficient bounds there, and only then on the ordered limits in

Theorem 69.1: all real estimates are uniform in those cutoff tails, and Proposition 59.2 permits replacing the finite-top formal coefficients with their k-reference limiting answers. Estimates in the fixed physical reference using (69.2) then wrap up this comparison. At horizon zero the physical unit coefficient of the separated OPE differs from the same exact output report by spatially flat error as in the theorem, and the actual correlation itself has that same estimate by the exact OPE error and (64.6); use the unit-preserving convention and its separate test-unit support as in Section 64.3.

Theorem 70.1 is an implication from the explicit inputs (E1)–(Fk). Its proof establishes the required label re-expression and controls the reporting geometry. Section 71 supplies the nonlinear Wilson, diagrammatic and scheme inputs on one strengthened schedule and applies the theorem to the exact hierarchy.

### 71. The position-scheme comparison

[October, p. 588](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=588)

We now combine the exact Wilson hierarchy, the represented renormalization-group estimates, and the finite-dimensional normalization maps into the position-space comparison theorem. All estimates use one admissible schedule. Wilson lattice Feynman diagrams and physical position conditions define the perturbative prescription. We compare its predictions with the exact hierarchy to every fixed order. Part V then identifies the conventional subtraction schemes. The perturbative prescription The positions and OPE statements in this result are Euclidean, after vacuum selection by any of the characters, or on the unselected hierarchy. Use as physical labels the ℌ-equivariant filtered physical fields of Parts I–III, including the derivative and stress system there. Use the real orthogonal free on-shell curvature Wick labels, with color metric and g normalized by the same conventions, as the basis for the continuum perturbative prescriptions (including the unit). All arities and grade filters are taken fixed at a time. The conventional scheme used is separated-position renormalization, defined via lattice perturbation theory (LPT) on the gauge-invariant operators: take Wilson bare lattice diagrams (including Haar Jacobian, and the gauge-rule Jacobian if changing gauge as specified in Section 56), with zero-mode and IR regulator the large even inversion-quotient tori there. Initialize invariant built operators as top Wick-jet-subtracted curvature stencils, include filtration triangular field renormalizations preserving the unit, reflection conventions and ℌ, and choose them by the fixed physical-position correlation conditions of (58.7) at the renormalization length. Use the fixed position coupling diagnostic of Section 60, a smooth invariant moment renormalization condition at that same length with the continuum unit-tangent normalization computed in Section 54. For precision on the ingredients: keep the determinant of gauge fixing of Section 56 (tree convention on the inversion lattice, or the equivalent linear Feynman gauge there with constant-site adjustment), the common denominator before coefficient reading, one independent Haar measure per inversion orbit, the center and IR period and top mesh sequences of Section 60, and the exact bare stencils and weights stated in

Theorem 58.1. These instructions concern formal coefficients at the flat saddle (including any finite, not growing, order of loops taken via those Gaussian diagrams). Take the limits order by order only after imposing the position prescriptions and expressing in this same position coupling; on the result take also the mass-independent field scheme adjustment N(g) computed in Section 61. The formal predictions so obtained are tested on smooth profiles with compact separated supports in physical units of the renormalization length; power-sized enlargements and changes of the latter length are only used with the costs specified in the proofs. For Wilson coefficients in this scheme use also the infrared-separated prescription on those diagrams (far exterior probes, (61.10)), with the stated limits and normalization conditions.

Theorem 71.1 (UV comparison in a position scheme). (1) These perturbative prescriptions converge to each fixed order on the separated Euclidean tests. In particular the prescription for Wilson coefficients gives a PT OPE on those tests, with the power-log dilation law (61.11) and tested PT correlation errors of order r^{h+1−n} times powers of 1 + | log r| when truncating at output h with total input engineering weight n. The running convention gives β_{X}(g) = −11C_{A}g^{3}/(48π^{2}) + O(g^{4}), b̌(g) = O(g^{2}), with b̌ grade preserving. All coefficients at these horizons are defined by the diagram prescription, the specified finite field, normalization and flow operations and limits, not using the actual separated Wilson correlation kernels.

This proves in particular the coefficient assertions of the lemma on the strengthened schedule; coupling ratios over a comparison window also use only polynomial costs by the same fixed-order counting. The order-two coefficient of (59.7) in ratio convention is the one from the stationary-plusfirst-loop recursion: both procedures use the same near-identity conditional Gaussian and area and Haar conventions. Cubic and quartic classical orders come from stationary tree terms, the order-two-in-coupling vacuum quadratic includes the Hessian determinant and relative Haar jets as in the ideal Gaussian identity in Section 14.1 and the one-loop calculation of Theorem 9.1 in Section 9.6.

Proposition 59.2, with the free projection identities of Section 52. The contraction and inverse-string argument applies as follows: unchanged coupling and slot/rank deterministic transmission on a π-null formal packet can test any field-link polynomial list and test-address polynomial of joint weight ≤ h, with output costs in only the strictly lower coupling inputs. Use invariance as a series, so its gauge-gradient test and the replacement from A_{tr} to A_{0} can themselves spend strictly lower coupling inputs; at degree zero they are exact horizontal identities. The polynomial-link claim follows by the radial plus gradient decomposition in the lemma (line integration is triangular invertible and transports polynomial gradients to lattice gradients); remaining address and position factors in those coefficient tests cost the finite stipulated moments, so the identities tested first at finite support extend also on these polynomials. Joint Taylor then gains L^{−h−1} from A_{0} and address remainders on lengths below L, and charges the larger lengths directly to the same input moment as in that proof.

For example each own-horizon leading top pivot column is identical under the two step procedures there, since it is at maximal weight for the weight-raising free Wick matrix inverse and has pure field address after using the top Wick-to-jet section.

Consequently its all-separated curvature correlations have precisely the free leading values to power accuracy including on diagnostic tests whose geometries have the stipulated slow growth. The orbifold adjustment includes the scaled image line with distinct very far center and changes those values by negligible period cost. Applying (56.15) therefore checks this leading result also for the bulk measuring coefficients with the required soft and UV lengths. A square left rank test for a single higher-horizon realization can equivalently use Theorem 52.1 on the same quadratic inputs; alternatively for identifying fields it suffices to use only own-horizon pivots and read mixed-alphabet columns on that Gram as in (61.5). Null columns and the physical basis We use Theorem 58.1 to decompose the bare columns while their finite-regulator errors are still present. At fixed regulator the null columns constructed there have a top representation with exactly zero separated integrated readings at every coefficient order—either a lattice equation by invariant Haar integration (also on the quotient since the forces act along free link orbits away from the inversion sites), or exact address-plus-link summation by parts. Their compensated transmissions via (57.4) have top Wick jets through the needed horizon furnishing the full on-shell and derivative-test kernel including power-suppressed errors.

Nonsingularity requires the signed continuum comparison to agree with the triangle calculation. The harmonic Taylor subtraction and the lattice equation used around (53.16) act on a finite-dimensional local test. Their sign can therefore be checked at this order without assuming a quantum action principle at all loop orders. The lattice shell powers at (53.9) indeed gain at least the scaled shell radius after subtracting through the mark’s weight; an open Taylor remainder in a potential leg suffices even if attaching through a curl on that leg by using one more difference in its remainder bound. The only large remaining local differences are the (53.17) terms on invariant on-shell polynomial inputs, and these are retained on the lattice stencils (53.18) with errors multi-plied by O(a^{n+1−n′}), then detected on free tests with a bounded inverse on the variations off the infinitesimal kernel as in the proof of Theorem 53.1.

For example the two-gradient contraction in (54.6) over w uses a symmetric tensor after integration, so only the symmetric part of the triple antisymmetric-matrix product contributes, giving the epsilon contraction times D_{0}(x−y) as stated there, with the nonzero far limit. Restoring the distributional single-line integrals in that calculation uses clearance of every other mark and vanishing of the multiplied coefficient to order at least one at any degree-four singular line, so doesn’t invoke a contact prescription on intersecting singular supports. This confirms f′_{L}(0) = 1 in the continuum positioning proof. The fixed-scale rates then needed at every order follow from the diagram-limit calculations (including (59.3)–(59.10)), not from a further continuum perturbation theorem.

In particular the absence of quadratic nonlinear coefficient at a fixed auxiliary ratio follows first from this neighbor comparison with f_{L} tangent one and no quadratic term in the adjacent step, before invoking the additive generator property; with this zero the cubic coefficient is additive in the logarithm, determining the stated −b_{0} by the same comparison for arbitrarily large admissible constant factors. To infer b̌ = O(g^{2}) use specifically the first-order continuum test before (65.1) (all required arities there can be taken as finite enlarged lists as just checked): its resonant degree at a one-cubic insertion with two legs to a mark would require a remaining external harmonic divergence-free vector jet of total spin at least 3+t_{1}+t_{2} if those slots have derivative orders t_{1}, t_{2}, impossible on the two antisymmetric tensor slots even after their derivatives. When one leg attaches to the mark, the differentiated fundamental solution has a homogeneous distributional extension. Its resonant moment under dilation of the Taylor cutoff is therefore zero. Additional common-degree finite local fields from the continuum subtraction or Gram calibration have no such scaling moment either.

In particular this claim about the formal generator doesn’t assume the later extraction of the actual rotation representation on the continuum data. (c) Positive-output coefficients. Even with all exterior separations fixed in physical units, scalar diagrams alone do not distinguish the positive-weight outputs. For these coefficients we use the far probes and the mass-independent triangular adjustment in Section 61. No nested fusion is needed at this stage.

Because the generator preserves the grade, inverting the far pair matrix costs only CT^{h}(1+log T)^{C} even at positive orders.

### 72. Local bounds for smoothed field insertions

[October, p. 600](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=600)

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

Use the joint spectral measure in scaled variables q = r(H, 𝐏̃). On any bounded spectral windows on the left and right the resulting operator S in (72.1) equals K_{r} = E_{r−a}K_{a}E_{r−a} with two-spectralvariable multiplier

```text
b(q, q′) = (∫ f_{t}(y)e^{(q′_{0}−q_{0})y}dy) ∏_{b} f̂_{s}(q_{b} − q′_{b}).
```

On a bounded window these smooth multipliers act by left and right spectral integration. For example, extend them smoothly with compact support and integrate the left and right unitaries against their absolutely integrable Fourier transform. The product formula for such operations follows by composition of those unitaries and convolution, and agrees also with the w-integral formula above on the indicated windows by separable approximation or the same Fourier representation. In more detail one can approximate any bounded-box smooth factor here uniformly with all stipulated derivatives on a slightly larger box by finite separated Fourier sums after that cutoff, giving operator convergence of these cut-off-window multiplications. Independence from choice of extension on a spectral window follows also by inserting smooth one-variable cutoffs on each of its sides identically one on the window and supported where the two extensions agree.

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

The simultaneous source sweep. With the columns prepared at their actual offsets, propagate them together on the complete regular and gas polynomials as in Theorem 73.1 and Corollary 75.2, with their same handling of conflicts and simultaneous matches. Use the Ξ preparations just obtained instead of preparing the normalized leaves from the fixed-k_{0} 29.1 columns. Use these new columns at the actual offsets of all those leaves (including any finite alternatives within each region), literally calibrated on the same hierarchy through the needed k_{v}; relative factor and sublimit choices can be performed again on the finer steps for these representatives. In particular they can be chosen after taking a subsequence and identifying the offset Ξ field basis in the limit, then going back to that subsequence with the same fixed bounded combination coefficients. They need only realize the desired inputs in the limiting hierarchy, not as exact cutoff identities at every site. On larger arrays mirror exactly those choices through the site seams, not choosing a different basis on each copy. Equivalence of fields after limiting is used first on exact hierarchies at each strict positive configuration (all radii and ratios being used are still fixed), together also in higher-moment tests with any finitely many such corrected inputs. This is enough for subsequently taking copy or spatial limits and for all the coefficient and compressed readings here.

This explains that independence of the log-budget exponents. Thus use stage thresholds including enough further comparisons for every finite request as the stage increases, precisely in the stage ordering and parent-vs-child convention of Theorem 73.1. Slowing that convention even further to absorb all these constants in logs still proves the same conclusions with the active Q_{s} readings. Tail thresholds in the theorem may as usual depend on each finite request. This proves all the improved assertions through Corollary 75.2.

These logarithmic bounds are the exact OPE and correlation estimates used in the multiple-contact PT comparison of Section 90. That comparison also requires the longer-interval and shrinking-separation estimates proved next.

## V. Comparison with conventional perturbation theory

### 78. Overview of Part V

[October, p. 643](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=643)

Part IV fixes the perturbative coupling and field normalizations by prescribing correlations at separated points. This choice lets us compare perturbation theory directly with the Wilson construction. For comparison with conventional Yang–Mills calculations, we need to express the same predictions in a scheme defined by subtraction of ultraviolet divergences.

After a finite change of coupling and field basis, the perturbative expansions of the separated correlations and OPE coefficients agree with those computed in the modified minimal subtraction scheme, denoted \overline{MS}. By comparing lattice diagrams with their dimensionally regularized continuum counterparts, we show that local counterterms compatible with gauge symmetry account for their short-distance differences. Once we remove the infrared regulators on both sides, the position conditions determine the finite change. We then follow the comparison through collisions and into real time, where the spectral distribution of the stress trace tests whether the constructed theory admits the free-field realizations specified below.

Taylor terms and a remainder with convergent integrals. The local terms are candidates for counterterms. The master equation constrains them, and its cohomology determines which can affect physical quantities. Together the calculations in Sections 83 and 84 show that the differences can be implemented by changing the coupling, the invariant source insertions, and the auxiliary variables, the last by canonical transformations. The unwanted relevant terms that violate gauge symmetry vanish.

The Wilson perturbative prescription poses a different infrared question. Its finite-volume inversion quotient introduces image terms in the kernels and has fixed points about which separate estimates are needed. Section 86 controls these terms as the period grows, with the quotient pairing correctly normalized and the residual constant ghost modes accounted for. The same estimates allow the auxiliary changes that implement the counterterms to be followed through this limit.

The same conversion transports the scale dependence. If the beta functions describe variation with inverse length, the chain rule gives

```text
(78.4)                               β\overline{MS}(f(t)) = f′(t) β_{X}(t).
```

The scale dependence of the fields also involves Z(t). The translation action fixes the normalization of the stress tensor. Changing the field basis changes the coefficients in its trace.

We now apply these formal identities to the exact theory. At length s, its measured coupling is t = g^{ex}(1/s), which tends to zero as s → 0. Part IV already bounds the difference between the exact quantities and each finite position-scheme expansion. Substituting the finite conversion into that expansion gives the corresponding \overline{MS} asymptotics. Matching conventional perturbation theory After the conversion (f, Z), the separated correlations and finite-horizon OPE coefficients of the constructed theory have the physical \overline{MS} expansion to every fixed perturbative order. Theorem 87.1 gives this comparison in the unselected hierarchy and every character phase, with the exact OPE remainder bounds of Part IV retained.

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

Thus one can also take the output of the UV comparison in Theorem 71.1 in this minimal, gauge-invariant, lattice PT scheme. To implement the prescription to an additional loop order one need only determine the next divergent polynomials using lattice perturbation graphs (or the equivalent finite-order RG calculations above), with no interaction data from the continuum physical fields; the constant conversions on the diagram outputs may also be read just with the position conditions and 𝒯 , including the mass-independent/rotation adjustment. The subtraction rule therefore specifies the perturbative predictions from the lattice diagrams without requiring an exact nonlinear lattice

Proposition 79.2. In the scheme of Proposition 79.1 the trace (with the signs of (65.9)–(66.2)) on the separated invariant operators is precisely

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

The connected contribution. Subtract the independent integrated one-point value at each x_{∘}.

Lemma 56.2’s unweighted estimate and apply the bounded-size terminal Gaussian evaluation. This works at fixed x_{∘}, before any period averaging. Thus the needed pairing is the original array tested with the same center integral but now also this slowly varying factor. Its regulator correlation at fixed x_{∘} may be replaced at vanishing cost by a periodic-in-center bulk expression of period length t_{s} ≍ T_{max}^{1/2} in each physical axis: just use (79.20) through the step whose spacing is t_{s}, take the scalar coefficient of the result there, and omit the later nonconstant transmissions and terminal evaluation effects, which cost at most Cℒ^{C}t_{s}^{−γ} (use the same nonconstant bounds quoted before (79.20) there and continue with Lemma 56.2). This use at fixed center agrees with Theorem 56.3’s proof before its period averaging: translating the center by a whole t_{s} cell leaves that cover scalar unchanged because every top summation and conditional hierarchy through that step respects the translated cells. The resulting center function costs at most polynomial in ℒ uniformly even on the positions within those cells. Average it against the center weights used for G_{N} and the slowly varying Q. In each t_{s} cell in the center integration patch the variation of Q costs at most Cℒ^{C}t_{s}/T_{max}, and the window weight itself varies also with relative rescaled cost Ct_{s}/P (with the smooth compact center windows we can simply sum over these cells using the full rescaled-volume factors). Thus the weighted integration differs from integration of Q against just those center weights, times the single periodic bulk array cell average, by

```text
Cℒ︁^{C}(t_{s}/T_{max} + t_{s}/P)
```

in addition to the preceding stopping errors. The ordinary unweighted G_{N} array already agrees with that same cell average up to Cℒ^{C}(t_{s}^{−γ} + t_{s}/P + P^{−ζ′}). Hence the projected weighted array is negligible, since Π_{N} kills G_{N} itself exactly. This proves the claim about the disconnected compensation, without assuming pointwise convergence of an unsmeared tadpole uniformly on the large torus. The factors 1/2 from the full integrals and their inversion pieces don’t affect any of these estimates.

Use in the OPE comparisons. The finite conversion also applies to the nested-product test in Theorem 73.1. This test can also use the mass-independent lattice minimal scheme of Proposition 79.1 with its stated finite conversion, restoring the exact same frames on the physical comparison. For the two-field contact prescription of Theorem 74.1, One can alternatively start on the lattice minimal scheme of Proposition 79.1 for the separated kernels and use its stipulated finite reexpression before this contact prescription. The subtraction rule for contact distributions is still the position-space rule specified there.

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

Lemma 82.1 (Packet rules). Use complex D on a compact set (and a finite list of external indices and arities). The packet bounds are stable under each fixed finite number of the following operations, with possibly new constants and degree bounds: (1) multiplication, index pairing (use D traces), fixed real bounded linear changes of momentum arguments, and multiplication by a polynomial of fixed bounded degree and coefficients;

Theorem 82.3 (Local \overline{MS} in the presence of the Wilsonian IR cutoff). For the interaction in (81.2), include also any linear source couplings to D-tensor polynomial densities in F, brackets, and covariant derivatives, G-invariant and homogeneous as above, with coefficients chosen constant (independent of D in the tensor presentation). There are unique pure pole local exponent counterterms at each positive loop order, through any source horizon (one can keep only terms through a given number of copies of the sources), of the same integer engineering homogeneity as the inputs with the corresponding displayed variables, making W(P_{0,ρ}) finite at every ρ. Here use no pure power mass terms or lower dimensional terms with compensating μ; the counterterms in this statement are dimensionless constants times polynomials with the required degree of derivatives, and are independent of ρ and μ. Up to the common dropped unmarked vacuum scalar, no other subtractions are needed for this finiteness. Moreover: (1) the results are holomorphic packets, at ϵ = 0 finite sums of ρ^{−E}(log(μρ))^{j}F(ρp);

(2) these counterterms satisfy the local classical master equation in the dimensionally continued tensor algebra at zero and one source degree, when added to the classical exponent at those degrees; the corresponding four-dimensional results with the same source degrees therefore satisfy the scale ρ QME;

### 83. Comparison of lattice and continuum kernels

[October, p. 679](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=679)

We now specialize to D = 4 and compare the resulting Wilsonian kernels with translation-invariant Wilson lattice diagrams. We need at most one J, where J denotes a continuum source or a source on the lattice sites. Fix a horizon d_{max} for the engineering dimension of G-invariant operators, including the unit when needed. The unmarked calculation and all calculations at smaller source horizons are shared. Uniformity in the horizon or perturbative order is not required.

A coefficient with labelled field slots is a translation kernel. Include the graded symmetries of field slots by the usual symmetrization, and fixed color/discrete tensor components or a sum of their absolute norms. The slots may be lattice sites or link midpoints. Here is the position convention at length ρ. Strip the common integration on any one slot (the anchor), and let the kernel act on a smooth test f of all offsets from the anchor, taken in units of ρ. In doing this multiply the resulting reading by ρ^{E}. Thus the Fourier version (with dimensionful kernels defined against the corresponding field variables) is precisely ρ^{E}X̂(p/ρ), p dimensionless, with conservation eliminated; lattice signs on crossing momentum periods are retained. For example, a site sum coefficient already written with weight a^{4} on the output anchor and as ordinary sums in offsets acts just by those offset sums (no further lattice measures inside the offsets), and a degree-E derivative vertex written at a point at dimensionful scale has bounded order-E reading at length ρ. The same convention is used for vacuum kernel contributions with slots, e.g. quadratic unmarked contributions; we discard scalar revealed volume-normalization constants. For J strip its own position when convenient (source tested with the same root lattice measures); translation of a scalar one-point expectation thus still has its single anchor, with no offset.

Lemma 83.1 (Shells). In dimensionless units of ρ ≥ a, each lattice shell position kernel ρ^{w+w′}Ṗ_{ρ}^{a}(ρx), on its appropriate coset of (a/ρ)ℤ^{4}, admits a smooth extension with bounded Schwartz seminorms (uniform also at ρ = a). It differs in each fixed such seminorm by at most C(a/ρ) from the continuum normalized shell. Use the same assertions for the scale bracket kernel induced by H(ρ^{2}ℓ), with w + w′ = 4, and for scale derivatives of these shells needed on fixed intervals. Here position kernels include the inverse Fourier convention d^{4}p/(2π)^{4} and act with lattice measure a^{4} or ordinary volume. On the discrete lattice the analogous norm bound and existence of smooth extensions at scale a hold for ρ^{w+w′}P_{0,ρ}^{a}(ρx) at ρ = a as well.

### 84. Gauge identities and the implementation of counterterms

[October, p. 684](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=684)

Lemma 83.2 determines which Taylor coefficients must be matched. We still have to realize them by changes compatible with lattice gauge symmetry. The local cohomology calculation leaves a change of gauge coupling, changes of the invariant operator insertions, and canonical transformations of the auxiliary variables. Theorem 84.1 implements these changes on the lattice with no mass parameter.

We determine the allowed counterterms from the four-dimensional Becchi–Rouet–Stora–Tyutin (BRST) cohomology. Take s = (I^{cl}, ⋅) on integrated local expressions, with or without one arbitrary source J for testing local densities. Work translation invariantly (constant tensors), modulo integration by parts. With J present this is just s on the differential polynomial in jets multiplying J after moving any test derivatives onto the jets. Only study even ghost number zero in the kernel, taking the compact G invariants throughout, and signed-axis invariance on unmarked densities (and the indicated tensor actions on J sources, which can equivalently use group projection at each step).

Theorem 84.1 (Implemented analytic matching). Under the continuum prescription through zero and one source requests as above, take on each source a four-dimensional physical free on-shell label at a fixed weight and slot rank r, with a chosen equivariant lift and continuum classical covariantization and then a dimensional tensor prescription as in Section 82 (only require that the displayed zero-order four-dimensional value is this classical covariantization). Use the initial invariant lattice stencils described above. By operations in the list, there are lattice top choices to all fixed formal orders, keeping QME, for which 𝒦 holds, with the minimum-rank bound on a source of slot rank r at each order. The unmarked data and generator operations are common for all the sources, independent of positions or of any continuum hierarchy or choice of phase.

### 85. Separated continuum correlations and infrared removal

[October, p. 689](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=689)

Infrared removal in this section is a statement about formal correlations. It is the same in every character phase. For the continuum \overline{MS} target, take the standard Euclidean propagators in Landau gauge and the vertex, source and subtraction conventions of Section 82 (with the minimal antifield notation through renormalization, i.e. K at a ghost vertex means −dc̄ when doing the Wick pairings, and ghost-source vertices for which no pairing can be made simply have zero vacuum contribution). We may perform the ultraviolet calculation and pole subtraction with a common infrared cutoff on the propagators, replacing each P by P_{0,ρ} before subtraction. We then specialize at ϵ = 0 and send ρ to infinity. Thus this use of dimensional regularization doesn’t use analytic continuation to specify arbitrary possible IR subtractions too. This is particularly useful for stating the scheme at separated positions (without defining untested functions at every configuration of exceptional momenta); no IR-local or momentum delta terms are to be added to the resulting amplitudes. All lengths and filters in the IR treatment can of course be taken common to the fixed diagrams; Theorem 82.3 shows independence of the UV subtraction from this IR modification. We next show that it indeed gives separated amplitudes with the IR regulator removed, also independent of the choice of M in these auxiliary filters. In particular this target consists purely of dimensionally renormalized continuum Feynman diagrams with the stated choice of ordinary IR limit. The separate equality with the LPT diagrams is not part of its definition.

We can for now include all multiple-J contacts required for the continuum DR prescription (defined by the coefficient procedure of Theorem 82.3, with no assertion needed here on exact higher-source quantum identities). The result at each ρ can be read as a distribution kernel for the displayed external variables (including the J tests) in actual four dimensions, using the packet representation. It is the continuum connected amputated/interaction reading using the IR-regulated

At order zero in g in the scaled operator convention, these continuum answers are the usual free

Our comparison with \overline{MS} at separated points subtracts the ultraviolet poles with the infrared regulator in place. Conventional dimensional regularization integrates over the full momentum or Schwinger parameter range, separating infrared and ultraviolet contributions when required and allowing scaleless vacuum integrals to be set to zero. For the separated physical correlations considered here, the two orders of limits agree. We may take the full propagator limit in the dimensionally continued Feynman integrals before specializing to four dimensions, without a finite infrared adjustment. We use the Gaussian/Schwinger definition of dimensionally continued integrals, always continuing the short

UV pole counterterms. Computing the pole counterterms themselves, of course, is done with IR and UV distinguished, as in Theorem 82.3, not by subtracting indiscriminately at e.g. zero exterior momenta in an uncut diagram. In particular the convention yields zero for scaleless positive-weight one-point diagrams (also before their pole combination at any fixed order), by (85.5) applied on an appropriate disc; vacuum constants cancel throughout. On using the UV subtractions, specializing and taking the ordinary IR limit commute for these pinned products, by the holomorphic disc bounds and convergence. This additional check concerns the continuum prescription; no exchange of dimensional limits with the lattice extraction or nonperturbative hierarchy is being made.

### 86. Removal of the inversion-quotient regulator

[October, p. 696](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=696)

It remains to remove the inversion quotient used to define lattice perturbation theory. Estimates at nonexceptional momenta on the infinite lattice leave open what happens near the fixed points of an expanding quotient. In a massless theory these contributions require bounds of their own. Fix a, 𝒫 with torus side 𝒫 in physical units (so 𝒫/a an even integer), inversion ϑx = −x. Use spacing and side sequences as in the position scheme of the preceding construction, in particular take log 𝒫 comparable to log^{2}(1/a) with the appropriate divisibilities. All costs depending polynomially on log 𝒫 can be paid by powers of Y (a); a^{−C}𝒫^{−δ} is negligible even against any required fixed power of a. Keep marks in a bounded geometry of diameter at most R and fixed positive clearance among them, translated to distance at least c𝒫 (each of them) from the inversion fixed set 𝔇 (sixteen sites), c > 0 fixed. Thus a mark is also at distance of order 𝒫 from its inversion image. We establish bounds uniformly in these requests for the LPT center placement. Distances on the torus may use Euclidean or ℓ^{1} versions (comparable); on the quotient use the minimum over images, and we also use distance to the fixed set. We continue with Landau/minimal-BV for the formal calculation; its relation to the LPT definition on this regulator will be checked.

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

Definition of the physical coefficients Here is a precise separated physical \overline{MS} OPE convention. Fix units μ = 1. Given labels (use grading and insertion conventions above) of total input weight e, and inner positions ry_{i} relative to their center, seek at each perturbative degree coefficient functions on separated shapes (or equivalently on their compactly supported smooth tests), into the given physical basis, of the form in output weight w

```text
r^{w−e}P(log r, y_{i}),
```

with P a polynomial (distribution-tested on those shapes). Require that contracting the outputs through any weight h in that system with arbitrary separated \overline{MS} physical exterior insertions about that center reproduces the corresponding \overline{MS} diagram product correlations with error coefficientwise at most

```text
Cr^{h+1−e}(1 + | log r|)^{C}
```

on those tests as r → 0. Exterior tests use fixed compactly separated mutual positions and clearance from the center, independent of r. If using smeared common centers one can equivalently pin them by translation invariance and use relative positions and translated tests. As usual the same coefficient functions over all shapes are required (at other μ, use its length units). Thus this prescribes coefficients on the physical classes after DR pole subtraction; it doesn’t ask for unphysical output coefficients before removal of the dimensional regulator. This convention uses the short-distance definition of the OPE itself and not a potentially singular projection at zero momentum with no IR control. Uniqueness and the conversion rule If coefficients exist with this specification, they are unique: at the first differing formal order for any input tuple, their difference through any chosen horizon reads against the free exteriors (lower orders of the coefficients agree, and at this order the remainder still has strictly higher power). Separate the finitely many powers r^{w−e} and their log polynomials successively by asymptotics; every coefficient must test zero on all these free exteriors. Free physical independence, e.g. using the reflected Gram through that finite horizon, kills them. If the shape polynomials were specified on smooth tests the same argument applies on arbitrary such tests. With the perturbative OPE assertions, existence and the numerical transformation rule now follow. In fact take the perturbative Wilson functions (at full relative shapes, i.e. with (61.11) for the Č^{X} when the relative radii are reexpressed); denote them by C_{pert}^{W}(t; r, y). Transform coupling and labels using (87.6). Since Z preserves the grading, the resulting perturbative functions have exactly the same power-log requirements and the indicated exterior estimate (including high horizons) is just the formal estimate on substituting (87.6) in all correlation slots (see Theorem 71.1(1) and Section 61, including its use with multiple separated exteriors and one higher matched output degree to obtain the displayed power). Consequently they meet the independent \overline{MS} prescription, with the rule

```text
(87.7)                     C_{pert}^{m}(f(t); r, y)[Z(t)v_{i}] = Z(t)C_{pert}^{W}(t; r, y)[v_{i}]
```

through each output horizon. One can also recover smooth shape representatives for these perturbative objects: either use the results on the stricter shape-derivative demands, or for the correlation kernels use the pinned smooth calculations given here. More directly for the perturbative OPE coefficients, the contraction comparisons may retain finite shape derivatives where the formal bounds use them; we retain the explicit separated-test interpretation and the point-upgrade scopes below. We do not compare arbitrary schemes for contact OPE outputs.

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

We need an estimate valid throughout such an interval. Caution is needed here: neither the construction’s support costs on grouping halos at size g^{−c} in lattice units nor the assertion that one close step costs just g^{−o(1)} allows perturbative matching on so long a close span. We give a different estimate. In it the loss in powers of g over that span can be fixed in terms of its length multi-plier and marker horizon, independently of requested coupling order or truncation horizon in the perturbation graphs. Further perturbative orders can therefore still improve accuracy.

Lemma 88.1. Take the input models and complete real errors of that proof at m on the broadened classes. In particular suppose these error inputs in complete root norms are O_{P,η}(g_{m}^{P+1−η}) for any small fixed loss, with any additionally needed support or direction reserves registered (and the analytic models through this formal order have coefficient norms with the costs of Section 64.2). Such estimates can also use polynomial-Λ_{m} input vectors or leading normalization constants there.

We give details of the proof, since iterating just the rough positive-tree costs used before for the close window would not suffice.

Iteration of the complete real errors. We give the resulting error iteration on the actual represented scheme. At each step take the same re-expression rules as in the proof of (64.5). If an old connected component on a set of markers T already differs from its analytic representation, propagate the contribution linear in this represented discrepancy at the same T by just (convenient upper bound), not by a general analytic-approximation lemma. This estimate applies to the actual small regular kernels on their complete supports and to the marked forced terms with their divisor. Keep all the induced force merges as in that proof. In particular one may use an explicit additive discrepancy on the masked regular kernels while allowing every marked forced term to be an error retained on its actual selection label with its own reserve. Upon transmission and re-expression, keep the admitted representation of a linear small term on those regular outputs (no further analytic cut or matching of the small term is needed or used here). The aligned comparisons of analytic terms in Lemma 63.1 still use their own regular terms before cancellation and keep their full compensating forces. Thus a small linear regular error doesn’t itself have to spend any new post-block hull cost from aligning those analytic other terms. Zero-marker changes and indicator spills into this term are still exactly represented: any forced attachment from that re-expression to this linear error requires an existing flag component, estimated before this last re-expression with the extra fraction of its seed estimate, paying also the re-expression hits at post-block cost as in

Lemma 63.1. Finally, any re-expression of marked analytic terms from other input subsets which induces an attachment to this input involving their markers already belongs to a strict marker join, estimated by the rough bounds. This verifies the use of (convenient upper bound) before continuing the next reclosed step, on exactly the q hypotheses (we recall that these require the marked extension and support-class and vacuum representation estimates of the qcert proof).

### 89. Perturbative comparison when separation is a power of the coupling

[October, p. 719](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=719)

We use the hypotheses and strengthened schedule of Section 88 to extend Theorem 71.1 to separations that shrink as a power of the coupling. We keep the aligned orthogonal position scheme and its parity convention. All fields are taken through fixed horizons, and their OPE coefficients are compared as in (65.8) and Theorem 71.1. Use s > 0 now for a measurement length tending to zero (retain s_{i} for log spacing at a lattice mesh), with μ = 1/s, g = g^{ex}(μ). Fix a power b_{far}, as large as desired but independent of measurement. Use smooth tests on tuples x = (x_{α})_{α=1,...,n} of positions in fixed bounded boxes in s units, with min gap among slots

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

[October, p. 726](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=726)

We now compare the position-space contact distributions with perturbation theory to all orders, allowing any finite pattern of collisions. The Wilson estimates and Theorem 71.1 give the starting bounds. The logarithmic estimates of Theorem 77.1 control the collision strata, while Sections 88 and 89 control longer RG intervals and separations that shrink with the coupling. We use each result under its stated hypotheses.

Theorem 90.1. These continuum diagram predictions with position subtraction constitute a well-defined common prescription through every finite coupling order, also on all the indicated Euclidean collision strata. In our running-frame and coupling comparison, on tests ϕ_{s}(y) = s^{−N_{I}}ϕ(y/s) in the normalization and coordinates of Theorem 76.1, with ϕ compact smooth in a stipulated bounded domain (also through the total collapse and all its proper strata), the exact extended OPE readings

```text
B_{μ}^{−1}π_{≤h}Q_{s}𝒯_{I}^{s}[B_{μ}(v_{a})][ϕ_{s}]
```

have as their full asymptotic expansion in g = g^{ex}(μ) precisely the above extended PT coefficient prescription evaluated on ϕ and inputs v_{a} in those labels. Likewise for the extended full correlations of those slots on these shrinking geometries, using the full correlation reader instead of B_{μ}^{−1}π_{≤h}Q_{s}, on the tested unselected system or any character as in Theorem 71.1. Remainders can use a test order depending just on horizons and the arity and supports, not on the coupling order. The assertions hold identically using the full Ȟ_{μ}, Ȟ_{μ}^{−1} instead of their grade-diagonal matrices, and therefore also give the corresponding contact predictions in fixed physical fields with the allowed engineering and basis conversions as in Section 65. The same caveats about Ward contact identities and scheme equivalence as in Theorems 76.1 and 74.1 apply: we compare with those position-subtraction predictions, now also with the stated contact conventions, not every additional scheme or metric-variation identity on contact distributions.

The result proves asymptotic PT matching with a common position convention even on these multiple-diagonal normal distributions. We stress again the meanings: it can include, for example, the canonical rotational conventions and the LPT minimal-log field and coupling comparison by

Proposition 79.1 on the inputs, PT kernels and their own normalizations, with this indicated finite point/contact scheme on their collision readings. It doesn’t assert coincident renormalized limits of lattice link products by the same top stencils without the further subtractions, equivalence or explicit conversion to dimreg minimal subtraction, or Ward seagull identities. Those are different additional questions from the asymptotic singularity and operator-product predictions proved here.

### 91. Analytic short-distance comparisons on the relativistic side

[October, p. 732](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=732)

We extend the Euclidean short-distance comparisons of Theorem 71.1 to ordered Wightman functions in the domains specified below. Continuation requires a bound uniform at short distances. The general bound for a tempered distribution could lose inverse powers of physical r, exceeding the precision of the perturbative remainder. A sharper short-slab estimate gives polynomial costs in the logarithm of the scale and permits the continuation. We use Theorem 71.1, Proposition 67.2, the continuum results of Part III, and the represented-density comparison of Sections 62–64, with their stated hypotheses. We may admit further finite requirements and delays as in those proofs.

Lemma 72.1 of Section 72 bounds a position-normalized field inserted between time slices at its measuring scale by a polynomial in the logarithm of the scale. This bound controls the continuation throughout the ordered tube before we compare the analytic functions.

In particular at equal-time distinct Minkowski positions lying in such ordered Jost domains (for two points they need only be spacelike; for more choose, for example, positions with a common strict spatial ordering projection), there is also the OPE interpretation directly with the coefficients of Theorem 71.1. At equal time the holomorphic functions just used restrict to the Euclidean correlation functions themselves, by approaching the real points with ordered imaginary times and using Euclidean smoothness off coincidences. Thus collapsing a cluster within that spacelike equal-time geometry gives the same exact power remainder OPE there against equal-time exterior probes in Jost neighborhoods (choose compatible orderings with a strict spatial projection also for the approaching configurations), with the point shapes and all-orders prescriptions already proved on the corresponding Euclidean positions. We don’t here claim arbitrary exterior Wightman test versions of that OPE. Also, holomorphic expansion of Wightman functions for scaled fixed interior imaginary displacements or near Jost positions needn’t alone control boundary asymptotic series on, for example, Lorentzian null configurations. Our OPE prescription and interpretation of prescribed singularities for the main existence refinement remain the Euclidean ones.

### 92. Leading boundary spectral predictions and an interaction test

[October, p. 736](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=736)

The two-point function of the stress trace has a logarithmic suppression at short distances. In the free Maxwell theory a nonlinear Wick polynomial can have nonzero truncated correlations, but its two-point function cannot reproduce this particular asymptotic. The resulting test applies even to identifications that do not preserve the filtration, the O(4) action, or derivative jets. Positivity also lets us use the Euclidean asymptotic to obtain a leading prediction on the full real Minkowski boundary and for the integrated high-energy spectrum.

Results of this section are for the systems and hypotheses of Theorem 71.1 and use also the pointwise versions there, the stress and rotation scopes of Section 65 and the reconstruction and exact-comparison estimates. They therefore apply to the constructions in that theorem in every vacuum phase, and also to unselected states with the same Wightman continuation data, omitting there the claims that require phase selection.

Proposition 92.1. On these systems: (1) In the measuring frames, the two-point Wightman functions on positions in units of μ^{−1} converge to the free curvature Wick predictions, as tempered distributions (including mixed and tensor components).

(3) Already this one field therefore excludes a vacuum, spacetime and correlation-preserving identification of the local fields of this YM system with any local polynomial fields of the free Maxwell Wick theories (or any of their singlet observable theories), even sending arbitrarily to higher or lower filtration, or allowing arbitrary complex linear combinations of those fields. The exclusion holds more generally against relativistic free fields with masses and finite-order differential polarized two-point kernels of scalar mass-shell form, as detailed below. No abstract net-isomorphism statement without any preservation of fields is claimed; nor is a generalized free field with arbitrary continuous mass law meant here by a free Maxwell-Wick theory. The separated operator systems here also have the independent stress-flux and triangle interaction tests above.

To see why the outer boundary term tends to zero, replace the exterior-product compact cluster at horizon zero against the distant stress, using the PT separated OPE with its far correlation estimate of Section 61.2 and Theorem 71.1. In applying the estimate at the distant scale, the radius-to-the-fourth restoring the cutoff integration and linear-coordinate factor on that shell is compensated by the same stress dimension-four factor, up to fixed powers of logarithms (stress is a fixed formal combination on that grade only, and the scale law is grade preserving with b̌ = O(g^{2}), β_{X} = O(g^{3})). The unit prediction sees the vanishing stress one-point and the remainder tends to zero with a strictly positive inverse-radius power times at most powers of the log, at every coefficient in question. Equivalently scale the whole correl test from radii R to one first by the homogeneous scale law: the exterior-product inputs now have the shrinking-cluster factors engineering R^{−n_{prod}}, n_{prod} their weight sum, times log-polynomial coefficients, against a distant-scale stress; the horizon-zero OPE on that test has error at worst R^{n_{prod}−1} with logs.

Convergence of the measuring-frame two-point functions. First we prove item 1. Rescale M_{vw} by pushing forward under p ↦ p/μ, remembering that its fields are already measuring-frame normalized; no additional weights multiply this pushforward. These measures have locally bounded variation uniformly on compact subsets of the cone by (92.3) at (0, s/μ) and the measuring-frame bounds (the matrix components use positivity to reduce to the diagonal, the measured two-point bounds on any fixed offzero shape are uniform also with the adjoint reflection included). Take a vague limit on compacts. For each s > 0 and each real 𝐱, the limit still satisfies (92.3) with the free curvature Wick correlations on the Euclidean side, by first using the convergence in Theorem 71.1 on these fixed shapes and dominating any measure tail by the same integral with s/2 and zero spatial displacement on the diagonal measures. Such a measure is uniquely the free spectral matrix (use the same argument for the free Wightman correlations). Indeed for each spatial Fourier variable take the ordinary one-sided Laplace transform in s as displayed; equality extends to complex s in the right half-plane. Hence the Fourier transforms in all four real arguments of the finite measures weighted by e^{−s_{0}p^{0}} agree at any s_{0} > 0, proving uniqueness and thus convergence on every continuous compact test.

### 93. Excluding realization even by nonpolynomial local fields of the free system

[October, p. 740](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=740)

The trace asymptotic also excludes a realization by nonpolynomial local fields in the free Maxwell system. We require only translation covariance and the relative-locality identity on vacuum matrix elements stated below, not a common word domain or joint temperance with all the charged free fields. This strengthens Proposition 92.1 and covers the specified local-net identifications with affiliated trace fields.

Hermitian Minkowski adjoint. In particular f ↦ T(f)Ω is a tempered distribution in Hilbert norm, f a Schwartz test on ℝ^{4}. For the theorem take the free massless Maxwell theory in four dimensions with any positive finite number of colors or copies, allowing also a compact internal symmetry acting isometrically on the copies, and let ℋ_{fr} be its full vacuum Fock space before any restriction to invariant states. The free copies and symmetry here may in particular be the usual linearized (free) comparison for the gauge-invariant Yang–Mills observable fields. Use Weyl operators W(h) of the free electric components in this Fock realization on spacetime tests, with the real Hermitian convention in real signature; their needed normalization will be recalled in the proof.

Proposition 93.1. There is no isometric identification U of our constructed vacuum theory with, or into, this free Fock theory (or its invariant observable system in its vacuum subspace), intertwining translations, carrying vacuum to vacuum, with even just the following relative locality property. At every f ∈ C_{c}^{∞} and real Hermitian electric test list h supported spacelike to supp f, require

```text
(93.1)                      ⟨Ω_{fr}, W(h)UT(f)Ω⟩ = ⟨UT(f̄)Ω, W(h)Ω_{fr}⟩,
```

inner products linear in the second slot. If identifying with the invariant subspace and its observable system, it suffices to require it for the gauge-averaged W(h), since then both sides have the same values for W(h) already. Also it suffices to require these conditions for f, h in open regions with spacelike separated closures, with the f region arbitrarily small (and the h region may be a union), throughout spacetime. In particular the exclusion covers candidate observable-net identifications preserving translations and the vacuum if they would identify the local Wightman fields (it suffices to require this for the trace) with affiliated local fields on the free Maxwell invariant vacuum Hilbert space: meaning at least that for f supported in a local region, the smeared field and its adjoint on the vacuum domain extend to closed operators affiliated with the free local invariant net there with the corresponding adjoint action on Ω_{fr}. Indeed the averaged Weyl operators with support in a spacelike complement would be in the commutant of that algebra, yielding (93.1), and the condition on the full Fock space works likewise.

Apply this uniqueness in each remaining time variable, holding spatial tests in small compact balls away from zero and the other time tests in sufficiently small intervals around zero for the spacelike conditions. Extend one time test at a time to arbitrary Schwartz tests by that implication. This proves vanishing in those spatial open sets for all the other time variables. Now localize those variables to any bounded frequency interval via Schwartz time tests. The resulting spatial distribution has compact Fourier support by the cone, so is real analytic and vanishes everywhere since it vanishes on the product of the spatial open sets. Taking all such time tests proves the assertion for the full remaining distribution.

It follows that the coefficient ∏_{l}p_{l}^{0}Q_{n}(p) integrated on dυ^{n} is killed by all tensor tests compactly supported away from the shell origins with the indicated annihilation property on the ith shell, whether or not the other tests come from spacelike localizations (indeed use the assertion on remaining position distributions just proved; shell tests there away from zero are restrictions of arbitrary Fourier tests). Use this separately for every i. On each shell choose a basis of restricted polynomials of the bounded degree in use and compact tests away from zero dual in integration against dυ_{i}. Such tests exist since polynomial restrictions are actual smooth functions away from zero with no extra linear relations there. Decompose any compact tensor test away from zero as a sum of products of these dual tests plus products with at least one poly-annihilating test; all the latter integrate to zero. This gives exactly (93.5) away from the origins and hence almost everywhere in our shell formula. If n = 1, just use the initial one-variable branch assertion directly.

If using (93.1) only for regions, throughout this argument it is enough to have the equality of v_{n}, v_{n}^{+} for all X_{l} spacelike with their test supports in an arbitrary union of sufficiently small regions spacelike to the f region; this is what we mean also by the regions version (the electric list may use multiple such regions, as it does automatically in the net interpretation). We would not infer causal support in X_{i} from a single fixed placement of one region for all those tests.

### 94. Completion of the construction

[October, p. 745](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=745)

Proof of Theorem 4.2. We choose one Wilson family on which the finite requirements of all five parts hold simultaneously, and then assemble their conclusions.

The Wilson hierarchy and reconstruction. The exact density and source estimates of Parts I and II apply on this schedule. They retain the original periodic Wilson measure, its scalar normalization, and every regular and forced contribution to each marked density. The reference readout fixes the microscopic field coefficients before any limit or translation. Theorem 19.1 and Proposition 34.1 give the full fixed-period limits of the specified normalized vacuum data and correlation functions, and the unique admissible coupling calibration with its local analytic dependence. Theorem 29.2 and Corollary 29.4 give the stated uniform convergence on separated compact sets, including each admitted finite family of lattice derivatives. Auxiliary finite-dimensional comparison data are retained in the common ordered extraction, followed by one infinite-volume subsequence.

The formal comparisons in Sections 56–61 identify those coefficients with the position prescription defined by Wilson lattice Feynman diagrams. The positive-output comparison uses both the far-probe estimate and the finite-dimensional Gram inverse. Together with the exact comparison, this proves Theorem 71.1 for correlations and OPE coefficients. The physical coupling and measuring frames are fixed by the common position conditions. The scale argument of Section 65 therefore applies to fixed physical labels, retaining the constant scale and field data specified there. Section 79 gives the equivalent lattice-spacing minimal-subtraction prescription, with its finite conversion and parity convention.

The dimensional construction of Theorem 82.3, the implemented counterterms of Theorem 84.1, and the continuum and quotient infrared estimates identify the same diagram arrays with the specified \overline{MS} prescription. The position solve fixes the finite maps in (87.6); uniqueness on separated exterior tests gives (87.7). Theorem 87.1 therefore transfers the separated correlation and OPE comparison, and the formal scale laws, to that prescription on this same Wilson hierarchy. Its finite requirements are included in the exhaustion above; the comparison does not change the physical cutoff measure or its order of limits.

Proposition 93.1 excludes the stated realizations in the free Maxwell observable system under its vacuum, translation, and locality requirements. The analytic real-time comparisons follow from

Proposition 91.1 on its specified domains; no passage of arbitrary all-order expansions to the light cone is used.

## VI. Massive six-flavor QCD

### 95. Overview of Part VI

[October, p. 746](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=746)

Part VI extends the Euclidean construction to QCD with six quark flavors, using the SU(3) Wilson gauge action and six Wilson Dirac fields in the fundamental representation. At each scale, integrating the quark fluctuations modifies the Dirac operator and produces a determinant that contributes to the gauge interaction. The bare masses must also be adjusted as the lattice is refined. We therefore need to control the gauge and fermion variables together through the renormalization group (RG) flow.

Six axial Ward measurements then determine the quark masses. On the same sequence, stress correlations test whether quarks and gluons exchange momentum, and the limiting correlation functions reconstruct a relativistic theory containing both mesons and baryons.

Choosing six unequal masses. To construct the masses, we must preserve their separation through the RG flow and keep the partition function large enough to normalize the correlations. We begin at equal masses, where the determinant weight is nonnegative. The proof also controls the logarithm of the partition function per unit volume, giving the quantitative lower bound needed for normalization. We tune the common bare mass together with the bare gauge coupling so that the flow reaches a prescribed weak coupling and a positive mass coefficient at the reference scale. Under one RG step, the dimensionless mass grows by the spacing ratio, up to a controlled correction. The one-step bounds and continuity then give suitable bare parameters for every sufficiently fine lattice and sufficiently large even periodic box admitted by the construction.

At each cutoff, we choose lattice representatives by imposing the prescribed normalization and mixing conditions at the reference scale assigned to each finite field system. We use those same representatives in every product at that cutoff. Combining the local RG estimates with reflection positivity gives bounds uniform in the ultraviolet cutoff and volume. We can therefore choose one sequence of finer lattices and larger boxes along which every fixed finite collection of separated correlations converges. This gives a common continuum field system. In particular, a baryon built from three distinct flavors remains a nonzero fermionic field, with the required signs when odd insertions are exchanged.

Momentum exchange and the stress tensor. The free short-distance comparison identifies the local fields. The interaction is visible in the loss of separate momentum conservation. A divergence that survives the field equations has a nonzero correlation with some separated probe. Identifying that probe in advance with a particular curvature–quark vector requires the two estimates in

Consider the neutral, charge-conjugation-even symmetric tensor fields of engineering weight at most four. Taking their divergences defines a linear map into the corresponding physical vector fields; its kernel consists of conserved tensor combinations. After the exact field equations are imposed, the proof finds a one-dimensional kernel, apart from the identity tensor that shifts the vacuum energy. The decoupled free system would instead have seven independent conserved stress tensors, one for the gauge field and one for each flavor. The surviving conserved combination involves both gauge and flavor stresses. This exact rank distinction, established in Section 109, is the interaction test: the separate conservation laws of the decoupled sectors do not survive.

Local Ward identities show that the conserved tensor acts nontrivially on fields under translations and rotations. To obtain the rotation identity, we must control the angular-momentum flux of the stress tensor through a surface enclosing all the insertions. The proof compares the low-frequency parts of the relevant correlations using reflection positivity along different axes, then combines these comparisons with stress conservation. When the insertions lie on one coordinate-axis line, the expectation of the enclosing flux vanishes, giving the rotation identity for those configurations.

Bounds from arbitrarily many reflected copies keep the short-distance correlation matrix nondegenerate in every component of the calibrated hierarchy. The local mass identities and the rank of stress divergence persist under that same evaluation. We can therefore choose one component in the full-measure set with a unique invariant vacuum and retain all six mass measurements together with momentum exchange. A lower bound for an ordinary pion only in the vacuum mixture would require a separate argument to give this conclusion for that pion. The residual U(1)^{6} flavor symmetry acts on the fields and can map one vacuum component to another, so the selected vacuum need not preserve every flavor symmetry.

The Osterwalder–Schrader reconstruction argument of Part III extends to these graded correlation functions. Reflection positivity supplies a Hilbert space with a positive inner product, and the bounds on repeated insertions give tempered real-time boundary distributions. The Euclidean translation and rotation symmetries continue to the proper orthochronous Poincaré group, with the Spin cover required for fermionic fields. At spacelike separation, even fields commute and odd fields obey graded locality. All fields act on one common dense domain, translations have spectrum in the forward cone, and the invariant vacuum is cyclic and unique up to normalization. Theorem 113.1 shows that the same reconstruction retains the mass and interaction identities.

### 96. Massive QCD with six unequal quark masses

[October, p. 751](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=751)

We use the isotropic four-dimensional Wilson regulator with six Dirac fields in the fundamental representation of SU(3). At finite cutoff the gauge field and all six fermion species occur in one normalized expectation. The spatial and temporal periods of the Euclidean four-torus grow in physical units as the lattice spacing tends to zero. The limiting Euclidean space is ℝ^{4}. The mass renormalization scale, whose length is a_{0} = 1, stays fixed throughout.

Three measurements play different roles. A mass coefficient in the blocked Dirac operator can be read from a density at the reference scale. An ordinary charged pion two-point function tests whether a local quark bilinear survives at positive physical separation. A quark mass in the partially conserved axial current (PCAC) scheme is measured by comparing a current divergence with a pseudoscalar field. The last measurement requires the fields, their units and the full gauge–fermion expectation in which they are measured to be specified.

Theorem 96.1 (Massive QCD in the calibrated axial scheme). For sufficiently weak nonzero reference coupling there is a sequence of six-flavor Wilson theories and a choice of vacuum with the following properties. Their normalized local gauge-invariant correlations have a common continuum, infinite-volume limit. In a selected vacuum component the limiting hierarchy contains mesons and odd baryon fields. It reconstructs a graded local relativistic theory on ℝ^{1,3} with positive energy and a unique invariant vacuum. In the reference-scale field normalization of Sections 104 and 108, six off-diagonal axial measurements give six strictly positive, pairwise unequal quark masses. The separated stress measurements of Section 109 distinguish this theory from independent gauge and quark sectors. The bare masses on the selected sequence are themselves nondegenerate.

Lemma 107.1 gives the dimensions of the corresponding physical spaces W_{D} after null insertions are removed. The source system includes the baryons formed by contracting three different flavors with the color epsilon tensor. The exact vector flavor group U(1)^{6} acts on the hierarchy and on the family of vacuum evaluations; a given vacuum need not be invariant under the whole group.

### 97. Lattice conventions and the finite theory

[October, p. 752](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=752)

The gauge constructions and estimates of Parts I–III enter with their stated hypotheses. We establish the additional estimates needed for the fermion variables and their joint integration with the gauge field before applying the continuum and reconstruction arguments. This section fixes the lattice geometry, the finite Wilson–fermion functional, and the exact RG transfer used throughout

The finite theory uses one gauge field and n_{F} = 6 Wilson Dirac fields. We first specify the spin, boundary, and integration conventions, since they determine the signs in reflection positivity and in the RG transfer.

Lemma 97.1 (Finite normalization and reflection positivity). Suppose c is even, all six masses equal one real value u, and β is real. Then Z > 0, and the gauge marginal is nonnegative. The functional is gauge and U(6) flavor invariant and has the translation and hypercubic spin symmetries with antiperiodic continuation.

Define the antilinear, order-preserving operation K_{5} on generators by

```text
K_{5}ψ_{i} = (ψ̄J_{5})_{i},     K_{5}ψ̄_{i} = −(J_{5}ψ)_{i}.
```

The path rule for Q, its adjoint on barred variables, and the common gauge kernel make this transfer covariant under gauge and vector flavor transformations, translations aligned with the block grid, the signed-coordinate spin actions, K_{5}, and charge conjugation. In particular, Q has no spin matrix and Q(Ū) = \overline{Q(U)}. The gauge automorphism conjugates the minimizing frames and predictors by uniqueness on their regular branches, while the fallback samples retain their transformed probabilities on the full group. Each occurrence of a shared choice takes the same value. With the paired Berezin orientation, the identities therefore persist after integration on each declared lift. They transport reflected stencils and their seam signs through the RG steps. For the reflection inequality we use the result just proved for the original finite functional.

Proposition 97.2 (Normalized transfer, including joint insertions). Fix one finite trajectory with nonzero partition function. Let 𝒰_{N} be its fine-link configuration space, Λ_{N} the exterior algebra of its quark and antiquark variables, and 𝒜 a finite-dimensional source algebra. An insertion X is a bounded Borel function on 𝒰_{N} with values in Λ_{N} ⊗_{gr} 𝒜. An ordinary source algebra has even grading. Transfer f_{N}X and f_{N} through the same kernels and field rescalings. Then

```text
(97.10)                       ω_{N}(X) = (𝐉_{c_{m}}(Y_{m}(X)))/(𝐉_{c_{m}}(f_{m}))  (0 ≤ m ≤ N)
```

holds coefficient by coefficient in 𝒜. In particular it holds for every mixed coefficient of a finite collection of sources, with all coincident-site products and their Grassmann signs retained.

### 98. Fermion kernels and the running coupling

[October, p. 758](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=758)

The fermion RG calculation uses a comparison Dirac operator adapted to the same sequence of blockings as the gauge field. We evaluate the comparison operator at zero mass and retain the masses in the actual density as separate running parameters. We add the first two curvature corrections to the operator and a quadratic correction to the gauge action, and show that these terms can be carried through the changing scale schedule. A determinant calculation then controls their accumulated contribution to the gauge coupling. All color factors use the normalization of Section 7.1.

We construct the comparison operator by following the massless Wilson covariance through the flat fermion averages. The covariance has a low-momentum pole. Removing that pole algebraically gives a Dirac symbol whose analyticity and positivity can be controlled uniformly over all earlier blocking steps. We then express its coefficients as exponentially local rows and extend those rows to arbitrary gauge fields.

We retain two corrections B_{1}, B_{2} to the one-flavor Dirac operator. A term of the kernel B_{i}(x, y) contains i curvature factors 𝗄(U_{p}), transported to a common site and contracted with a spin-color matrix. Parallel transport from y to x through that site completes the fermion kernel. The coefficient intertwines constant gauge rotations on the curvature and fermion indices. We sum over all translations and include the antiperiodic sign on the fermion path. The curvature factors themselves have periodic boundary conditions. Neither the gauge coupling nor the mass enters the definition of B_{i}.

Periodizing every path in these products gives the matrix jets on a finite torus, with the antiperiodic signs retained at each relative fermion sum. The determinant has an additional finite-volume correction because a fermion line closed in the trace can wind around the torus. Its first and second logarithmic derivatives are traces of M̃^{−1}dM̃ and its derivative. A nonzero winding in such a trace has total path length at least the side of the torus. The exponential path estimates therefore give the stated wrapping error, with one translation fixed and with every required relative moment. Constant gauge symmetry already makes the linear scalar derivative vanish.

The two gauge arguments are independent because the fermion kernel already has its two endpoint variables. This permits a direct curvature representation. For each gauge input, subtract the gradient obtained by integrating the potential along coordinate-ordered paths from a common site, for example the first fermion endpoint. The subtracted gauge function grows at most linearly on bounded inputs, so the kernel still annihilates its gradient by absolute convergence with moments. Equivalently, one may first truncate the gauge function and then let its support grow. Sliding the edge through the fixed coordinate order expresses the remaining edge value as a sum of plaquette curls over the strips between the two coordinate paths. The number of plaquettes grows polynomially and the path length grows linearly with the original displacement. Substitution into the tensor therefore gives a curvature kernel with a smaller positive exponential width.

The real-field kernels keep their exponential bounds and all fixed smoothness bounds needed at that transition. For complex-chart estimates, use the unsaturated defining path expressions on their analytic branch. Reducing the per-link complex radius according to the exponential width controls long transports, and the branch agrees with the saturated expression near the real good-field configurations used in the local expansion.

The coefficient α_{F} is defined by an exact stationary determinant comparison at each step. Over a long trajectory an arbitrary L-dependent error per coefficient could accumulate. We instead express the entire sum as the difference of the determinant responses at the two endpoints.

Lemma 98.3 (Accumulated fermion contribution). Consider a finite RG trajectory with the curvature kernels and bounds constructed above. At step m → m−1, define the planned kinetic increment by

```text
Y_{m} = α_{g,m} + n_{F}α_{F,m}     (m ≥ 1)
```

where α_{g,m} is the pure gauge contribution from Part I and α_{F,m} is the one-flavor coefficient in (98.18). There are finite constants depending on the allowed stage data and the bounds at the incident transitions such that, for a segment from u down to l, | ∑_{l<m≤u} α_{F,m} − b_{f}^{mat} log(a_{l}/a_{u})| ≤ C_{L,endpoint(u)} + C_{L,endpoint(l)}, b_{f}^{mat} = 1/(2π^{2}).

### 99. Density transfer with fermion insertions

[October, p. 770](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=770)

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

A localized inverse and determinant. Truncate every fermion matrix path at, for example, native length 10^{−6}𝔯. Keep Q and Q^{†}Q through their fixed patch ranges, which fit after delay. Truncate whole path terms and symmetry orbits, retaining the J_{5}-adjoint identity, and call the resulting high-mode matrix M_{R}. After decreasing the exponential width in the path bounds, M−M_{R} is exponentially small in 𝔯, uniformly on every real link field. The gap (98.16) therefore also holds for M_{R} with a smaller constant.

These estimates apply to the individual labeled terms with their actual supports. The first term retains the full window and the halo for truncated paths, still, for example, within 𝔯 of the column site. For the second term, keep each long path, its two endpoints, and the full window support, anchored at the pair of contributing matrix indices. Retain every shifted-window support and every true path length.

Use the exact formulas

Before any nonlinear use of matrix entries, average the additive comparison formulas over the required symmetries, retaining every transformed path, window, and label. A column cutoff need not respect transposition. We therefore average its short part with the images required by the J_{5}-adjoint and other transformations. Applying the same average to the long part keeps their sum equal to the exact inverse. Each piece is gauge covariant because its path kernels, matrix products, and traces retain complete color and spin blocks. Positions and coordinate-order tests transform with the terms.

A finite average over geometric assignments may use distinct labels with their averaging factors. Long terms therefore need not be collected into one unnecessarily large hull. Include all loops, tree choices, and positions in these bounds. Sums over the stated finite-arity Lie, color, and spin indices are allowed, and symmetry calculations retain the complete covariant contractions.

Use the gauge sector integration of Lemma 11.1 and Sections 11, 11.1, and 12.1, with all choices of Section 10.4. Its gauge-only exponent is exactly the −A^{g} part at the input coupling, together with the noise factor. Keep its seed requirements, selected Gaussian precision, windows, conditional marginals, and the output base extracted in that measure calculation.

Use each component’s actual physical choices and frozen variables throughout these product estimates. Reserve a sufficient part of the parent’s exp[−c_{L}p^{2}] bound per seed for every later merger and re-expression. For each required output exponent a′ > 0, choose L large enough that Ca′/L < a/2 in (99.6). Use this reserve for every intermediate support sum. At a fixed stage there are only finitely many such requirements, and their exponents are specified independently of the chosen L.

Count every label multiplicity and every joined support and incompatibility used in the parent assembly, including overlap with the new fermion choices. These sums give the claimed uniform and enhanced bounds. Their absolute numerical integral bounds also justify the regrouping of the finite-list calculations. In particular, form the connected logarithm and restore the exceptional exclusions by Section 12.2 before any later parameter reset. In those exceptional corrections, each input occurrence retains its linear data and its separately labeled power. Connectivity ensures that the output support contains every projection of an incoming occurrence.

### 100. Local terms generated by the fermion integral

[October, p. 784](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=784)

Continuation of the proof of Lemma 99.1. We now estimate the terms in the regular logarithm that contain no incoming E or K factor. Even on a fixed regular output indicator, some contributing sectors contain exceptional factors. Each such sector still uses the estimate attached to its exceptional factor. The first two cumulants in Section 14 supply the gauge calculation. We identify the additional fermion terms in that calculation and bound the remainder.

Gaussian-pair diagram contains the edges joining the two factors. This statement is used at fixed choices, before taking their variance. The projections, gap, window lengths, and comparison grid inverse for the cut Gram matrix are exactly the gauge data furnished by the parent argument.

The ideal order-s coefficient has the exact pathwise cancellation proved above. At order s^{2}, the variance of the tested extensive order-s coefficient over the physical tree choices is therefore exponentially small per unit volume. We first sum the root contributions at fixed tree choices. We then take the variance under the stated product law of the independent block choices. Apply the single-choice variance argument (14.16) to each bounded test-array coefficient. Cross moments are bounded by Cauchy–Schwarz, using also the choice independence of the ideal pure-gauge order-s coefficient. After averaging, every coefficient of positive 𝐛 degree has the stated target value with exponential accuracy. Ordinary polarization extracts these coefficients. For the fermion arrays we polarize before assigning physical values. This comparison requires no stronger support norm or separate radius choice.

The pure-gauge grading argument of Section 14.3 is unchanged. At these orders only short no-hole expressions enter. They use the same component choices, paths, affine bounds, and windows and require no unselected exceptional K value. The summed scalar terms can therefore be re-expressed after subtracting the prescribed coupling shifts and primed path terms, with the stated regular and weighted sitewise bounds: g^{3−o(1)}, together with the already paid r = −1 term where present. Moving the scalar terms and extracting the parent’s volume factors uses the actual positive field-independent scalar in front of the corrections. This step makes no extraction of an extensive fermion pressure from a comparison at external fields.

### 101. Local Taylor coordinates under the renormalization group

[October, p. 788](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=788)

We now determine how one RG step acts on the local terms that enter both the effective action and the construction of fields. The relevant coordinates are their Taylor coefficients, organized by engineering weight. The estimate below controls the part left after removing coefficients through a fixed weight and identifies the leading transformation of the coefficients themselves.

Products of these stencils realize the desired coefficient at its threshold weight. Remove higher-weight errors successively through d by the same construction. Those errors retain the minimum curvature count, because their curvature entries already contain that many positive-degree radial factors; their fermion count is unchanged. Equivariant averaging, or finite-dimensional equivariant linear algebra, preserves these properties. We use 1 for the unit. At weight three we may use the elementary onsite bilinears, which have no higher Taylor coefficient at their site. Through weight four, elementary centered representatives suffice for the quadratic gauge and fermion-pair coefficients, without a higher-degree projection.

Lemma 101.1 (Scaling of the linear contribution). Let F be an incoming regular local coefficient at anchor o, with derivative-norm bound e_{F}. In the notation of Lemma 99.1, choose input and output support exponents a, a′ > 0 before L. For sufficiently large L and sufficiently late coupling thresholds, if J_{d}F = 0, then

```text
(101.2)                   e^{a′d_{𝔯}(X′)}‖ Lin F‖_{sharp} ≤ C_{J}L^{−d−1/2}e^{ad_{M_{f}}(X)}e_{F},
(101.3)                     e^{a′d_{𝔯}(X′)}|J_{d}(Lin F)| ≤ C_{L}p^{−ϵ_{∗}}e^{ad_{M_{f}}(X)}e_{F}.
```

Here X′ and its output anchor are those of (99.11). The exponent ϵ_{∗} > 0 can be chosen as an absolute small constant, for example 1/100.

Lemma 10.8. The path lengths and anchor weights cost only powers of 1 + 𝔯 + q_{X}. The other inverses keep their exponential row bounds, so the sum over an intermediate position retains the required moment. The same argument applies to barred rows and leaves the factor h^{−2} for a contracted pair. To estimate the differential in different patches, choose a gauge on each at the evaluation point and keep it fixed during that comparison.

Gauge these profiles together to radial gauge. The induced fermion transformation preserves the required finite Taylor data and total order, and the local gauge equivalence respects the same antiperiodic lifts. The coefficient vanishes for every such substitution. Polarizing in the separate gauge amplitudes and extracting the exterior fermion coefficient therefore gives the multilinear cancellation, also in the full output fermion-sum norm. For canonical inputs, the same argument cancels all strictly lower weights. Together with the delayed errors and support comparisons, this proves (101.2) and its canonical version.

### 102. Choosing the common-mass reference trajectory

[October, p. 794](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=794)

We first construct a reference RG trajectory with one common effective mass coefficient for all six flavors. We select the gauge trajectory and fermion data together using the coupled estimates. Their blocking data and reference parameters will remain fixed when a one-parameter analytic perturbation separates the six effective coefficients.

Lemma 102.1 (One coupled RG step at common mass). For common-mass input data satisfying all the conditions above, with the stated symmetry, adjacent-stage, period, and s^{M} choices, one RG step gives real coupling and effective mass coefficients and a common rescaling w_{m} of all fermion variables on the coarser lattice. The resulting density has the stated representation and local bounds at spacing a_{m−1}. These conclusions hold whether or not the two output parameters lie in their next allowed intervals. More precisely, |β_{m−1} − β_{m} − Y_{m}| ≤ 1, |w_{m} − 1| ≤ C_{L}δ_{m}h_{m}^{−2},

```text
u_{m−1} = L_{m}u_{m} + o(δ_{m}h_{m}^{−2}).
```

At a fixed transition the mass estimate is uniform, with an additional negative power of p_{m} in the error. At a fixed sufficiently large period, the construction and its parameter outputs can be chosen continuously as the input common-mass family and coupling vary continuously with the same indicator conventions. This includes the family obtained from the starting Wilson density through earlier steps that remain in their allowed intervals.

For the linear contribution of a nonmass interaction, use (101.2) and the L_{m}^{4} possible fine anchors per coarse anchor. The mass terms use their canonical bound. The same reasoning controls the Taylor projections: use (101.1), and for the leading nonmass contribution use (101.3). The canonical linear estimate controls the mass projection through weight four. For the mass contribution, projected weights above the mass term with the same field counts may also require the second, C_{L}, contribution in (V-budget).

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

This entry satisfies the perturbation conventions. Split its additional on-site ψ̄ψ term into the regular part and the complementary exceptional options as prescribed, retaining each failed-indicator correction. Here only the first power is present before those operations. The resulting exterior-algebra integrand has the determinant powers of all the original fields at their varied masses. Its estimate requires no lower bound on an individual determinant. Its nonconstant first-power coordinates are exactly A_{N,R}v.

At each step, the construction gives an exact analytic representation on at least the disk |λ| ≤ 2, with the same β_{m} and w_{m} as on the common-mass reference trajectory. It obeys the K_{5} reality condition on the real axis. For λ ∈ [1/2, 1], evaluate this mass perturbation and set all other auxiliary source parameters to zero. The resulting actual regular exponent has bound C_{L}δ_{m} through all stipulated derivative orders.

The one-vertex term has the same bound. For sufficiently small ϵ_{j}, the series converges. Apply the interpolation identity first at finite order and recover the exponential using this absolute logarithm bound on a radius strictly larger than one. The estimate includes the scalar bound per volume.

For the selected real λ, all six bare masses are real. The bare torus and coupling satisfy the reflection hypotheses of Lemma 97.1. With its declared seam lift, that lemma gives unnormalized graded reflection positivity for every parity-homogeneous gauge-invariant insertion, including odd insertions, supported strictly in one half with all links internal to that half. Continuous or bounded Borel link coefficients are allowed, and linearity with parity superselection handles sums of parities.

At each finite (N, R) the pressure argument selects a single λ_{N,R} for every stopping scale of that theory. Along a sequence of such theories, compactness permits λ_{N_{j},R_{j}} to converge in [1/2, 1]. All the finite-regulator transfer and pressure identities remain true at the selected values. Replacing those values inside the integrands by their limit would require uniform continuity estimates in λ; compactness alone does not justify that replacement.

Lemma 103.1 (Compatible diagonal passage). Let R_{k} → ∞. At each R_{k}, suppose one family and one ultraviolet subsequence give limits s_{q}^{(k)} for a countable list of normalized observables X_{q}, expressed in the same local source and physical-unit conventions. Suppose for every fixed q that |s_{q}^{(k)}| ≤ C_{q} for all sufficiently large k. There is a joint sequence of members of these families with cutoff tending to zero and volume tending to infinity, on which every X_{q} has a finite limit.

This argument does not require an ultraviolet rate uniform in the volume. It does require common meanings for the observables and volume-uniform bounds for each fixed local test. Distributional continuity, contact products, and the hypotheses for reflection-positive reconstruction require their own bounds beyond this countable numerical extraction.

### 104. Local fields and transmission of observable products

[October, p. 809](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=809)

We now extend the selected real theory of Section 103 to local observable insertions. Along the chosen sequence of lattice spacings and RG parameters we propagate both the finite Taylor coefficients of each insertion and its remaining local terms. Point transport and translation averaging each give their own normalization at a reference scale. The same estimates also control products of insertions. Throughout, retain the symmetry system of the real choices in Section 103.

Impose all further choices of L and subsequent delays on this one sequence. Some estimates below also use parameters chosen after L; their additional bounds require only further delays and impose no new requirement on estimates chosen before L. Let m_{D} be the reference level at which the dimension-D system is first used. Choose the initial stage to admit a sufficiently large range, in particular all dimensions through 8, so that the reference levels for the final mass and first stress tests are zero.

Lemma 102.1 when necessary. The matrix B_{m} preserves curvature and spin counts and maps each weight only to the same or a higher weight. On an equal-weight sector its diagonal is (t′/t)^{l}(h′/h)^{e}, including the unit sector. These leading estimates respect the real structure and symmetries on the transported placements, with the averaging law and its offset transformed as well. Both B_{m} and B_{m}^{−1} have norm bounded by C_{J}. The singleton map is linear on representations with the same padded choices, and its coordinates are those of the actual transferred singleton density. When no precise power of L is being tested, all entries may instead use arbitrary finite-transition bounds.

This formal translation does not require a polynomial on the cover that represents the polymer itself. One may express the local projection polynomial on covariant Taylor data, or use uniqueness of radial gauge with the gauge transformation fixed to the identity at the new center. The finite Taylor-shift expansions through the requested orders give the radial jet at o′ from that at y. Any residual constant gauge transformation on the profiles acts trivially on invariant polynomials. The argument therefore also covers inhomogeneous local stencils, whose shapes are translated literally when applying the derivation.

Lemma 104.2 (Transmission in the value norm without separation). Consider point markers on the same RG trajectory, with no separation assumption and no dimension rescaling. Use the per-marker sum of (104.1), now including singleton terms and using value norms for both regular and exceptional terms, with cover exponent 1 and the factor T_{m} per exceptional site. No projection or coordinate convention is required, and global singleton constants remain allowed. At the chosen test radii, suppose the sum over terms containing marker s is at most V_{s} ≤ p^{−η}, with a fixed η > 0 and the corresponding delay. After the step and its w_{m} field rescaling, the actual output representations obey the same per-marker bound at the same radii with upper bound C_{J}V_{s}, including cover exponent 4 and factors exp(c_{L}p^{2}) per exceptional site. Use the stated fixed-transition multiplicity bounds on positions and their projections; parameters such as η may be chosen after L.

For transported translates or averaging predecessors, rerun the same full-coordinate estimates at every required placement and use the maximum of their remainder bounds. The actual translated inserted densities give equal coordinates in these placements by symmetry. For reflected placements, carry the representation maps equivariantly and use the stated symmetry equations on orientations. Every singleton operation can use such a covariant family of choices, including the norms of exterior coefficients: the transformed anchors and support lists have the same norm bounds under the unitary conventions, or fixed finite-dimensional label bases contribute only their corresponding fixed factors. For larger arrays, keep the same list and shape prescriptions under these transformations, including those that augment the zero-marker representation. Choices of direction or position may be split in carrying out the estimates, for example by relabeling anchors after assembling the logarithm; averaging over a symmetry orbit of an exponent split uses the averaging bounds already included. Equivalently, rerun the same singleton coordinate under each transformation aligned throughout the relevant steps, with its transformed remainder bounds. The resulting estimates therefore cover these reflected and translated placements with the stipulated alignment through the trajectory.

### 105. Separated correlations and exact field relations

[October, p. 820](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=820)

The lattice estimates still carry a factor exponential in the volume, even for a single local insertion. Reflection positivity lets us distribute this factor over many copies of the insertion and obtain uniform bounds at separated points. We use those bounds to take one common spacetime limit. Exact integration-by-parts identities in the same regulated integral will then give an upper bound on the number of independent continuum fields.

The upper pressure bound also applies with the insertion terms present at their test radii.

Lemma 104.1 or Lemma 104.2 bounds the weighted sitewise sums of regular and exceptional terms by C_{L}, after the stated support and marker conversions with their multiplicity limits. Global singleton terms cost at most C_{L} per site at those radii. The pressure estimate therefore applies term by term to the absolute sum before the radii are removed. Its exponent uses the full volume v_{m} = c_{m}^{4}, where c_{m} counts the sites along one axis of the torus, even when there are few insertion markers.

The reflected bound is now local enough to take a limit in both spacing and period. The first step is to fit the entire word into reflection cells without allowing any stencil to touch a seam.

Proposition 105.1 (One spacetime limit for the measured fields). Suppose a sequence of physical four-periods R_{j} → ∞ admits normalized six-flavor Wilson expectations with the prescribed reference coupling and fermion seams. At each R_{j} take a common cutoff subsequence for the local gauge, meson and baryon insertions and their products. Include the specified axial numerators, pseudoscalar denominators and stress tests, with their field normalizations fixed. Assume the separation bounds above, uniformly in j on each compact set of distinct positions. Then there is a single sequence of lattices with a_{N} → 0 and R_{j} → ∞ on which these joint moments converge as distributions away from collisions. Reflection positivity passes to this limit. Every closed inequality on a finite vector of convergent scalar test pairings is preserved, including a fixed lower margin on a continuous function of those pairings.

We bound the physical rank by counting independent exact lattice relations. The comparison count comes from free fields through engineering weight D. In 𝒫_{D}, the off-shell space of constant-color-invariant radial polynomials, impose the linear curvature-divergence equation and the massless slash equations on both fermion columns and rows, with all ordinary derivatives. Include all flavors and charged Grassmann polynomials. These equations specify the free count. The relations in the physical continuum fields must be derived from the coupled density.

### 106. Comparison with free Wick correlations at short distances

[October, p. 826](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=826)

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

[October, p. 842](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=842)

The preceding arguments have given exact null directions and a short-distance comparison with free fields. Together they determine the rank of the physical field space. We must also identify its position derivatives before using it for the mass measurement and the covariance identities. Throughout, use the full spaces 𝒫_{D} of off-shell coefficient columns at the reference scale, or their indicated transported versions, with the complete graded field systems. Point normalization and averaged normalization refer to the two conventions that fix these reference coefficients by point transport and averaged transport, respectively. All assertions about field classes and their spaces are understood in correlation tests with arbitrary spectators from the indicated hierarchy on its separated domain. When a new normalization convention is introduced, we prove that its fields belong to this same physical hierarchy. Retain the specified flavor and conjugation laws and all corresponding permutations, carrying the averaging powers and residue offsets as required.

Lemma 107.1 (Rank and comparison bases). The continuum fields obtained from point normalization have physical rank exactly dim W_{D}^{0}. The same rank statement holds in each corresponding system for discrete coordinate symmetries, parity, charge, flavor and reality; the kernel for point normalization is the limit of ℰ_{D,N,R}. Every stipulated averaging convention defines a surjective limit map from its copy of 𝒫_{D}, with the same reference-size convention, into the physical quotient W_{D} of the fields obtained from point normalization. Its kernel has the same dimension as the point kernel and equals ℰ_{D}^{H}, the limit of its matched null subspaces. This map is identified through limiting correlation tests of the literal point placements of lattice fields normalized by averaged transport.

A field tested through one engineering weight must represent the same observable when more jets are admitted. The identity of the field slots gives inclusions from W_{D} to W_{D′} whenever D′ > D. A position derivative can be identified by the same procedure after raising the weight by one, and therefore takes values in W_{D+1}.

The regulating kernels also converge at point placements: the preceding argument bounds the reflection seminorm of each difference stencil at every fixed cell side and interior margin, including elementary forward differences in the corresponding position tests. On each separated compact, the cutoff kernels at point placements and all fixed orders of these grid differences are therefore uniformly bounded and discretely equicontinuous in every position and axis, using one additional order on a slightly larger separated patch. They converge locally uniformly on the original grid itself to the asserted kernels and their corresponding derivatives. This conclusion applies on the full grid, without restriction to the parity subgrids used in the trace calculation, and also to all stipulated systems with averaged normalization at their literal point placements. Make the indicated simultaneous limit choices throughout; each step requires only countably many such choices involving finite families.

### 108. PCAC determination of the selected unequal masses

[October, p. 848](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=848)

The mass coefficient in a blocked Dirac operator and the mass measured by an axial Ward identity are a priori different quantities. At finite cutoff the Wilson action has an exact identity with both a breaking term and a contact term. We derive it first. We then prove the separated axial identities for the calibrated continuum fields, using the same tuning, periods and normalized expectation as in the field construction. Six fixed measurements determine six renormalized quark masses at the reference scale. To distinguish them the error must be smaller than the smallest splitting. Finally we specify the additional comparison needed to identify these readings with ordinary Wilson fields on a given lattice sequence.

We begin with an exact formula in the original finite theory, before any projection onto calibrated fields. Throughout this subsection the action, all sea masses, and the field normalizations are held fixed when a Ward variation is taken. In particular no derivative of a tuned action or of its partition function is part of that variation.

After all initial-stage choices and bounds, take the fixed common coupling ḡ sufficiently small. In this section write g = ḡ and p = p_{0}, except inside a step where its local notation is used. Every estimate involving powers of g or o(1) in this fixed-stage notation holds for sufficiently large β̄, uniformly over the cutoffs and periods in the comparisons after that choice, with periods allowed sufficiently large after β̄, N. Include all resulting fixed-scale projection limits in the same extraction.

An exact variation acts on the entire density with the other insertions already present. Its integral vanishes. For the mass test we need to know how close the observation coordinates of its matched field lie to the physical null subspace. The weak comparison gives the following estimate on any admitted plateau of the specified kind. Let k be its weak observation level, with parameters g_{k}, p_{k}, ℓ, and choose q = k + ⌈A log(1/g_{k})/ log L⌉ with any sufficiently large fixed multiplier for that use. One may use ĝ_{k} or a comparable coupling instead, including in the preceding definition of q. Choose the delay and plateau length so that the weak comparison and all marker estimates apply throughout this interval. Whenever the interval is used in a limiting construction, choose q independently of N, R; comparison with g_{k} may then shift its length by a bounded number of steps. Work in the limiting hierarchy for these comparisons.

To distinguish mass sums from mass differences we need separate variations of the column and barred fermions. For flavors a ≠ b define the following two even equation derivations at level q. Set A = J_{5} ⊗ e_{ab}, using A for this internal matrix only inside these operators. At site x, ℒ_{x}^{c} varies ψ ↦ Aψ and leaves barred fields fixed, while ℒ_{x}^{b} varies ψ̄ ↦ ψ̄A and leaves column fields fixed. Color is unchanged, and the variation of each held field is zero. Each operation is gauge invariant and its result integrates to zero because the corresponding spin trace vanishes, by a change of variables or finite-dimensional Berezin integration by parts. This remains true on densities with other markers and for products of the operations in the preceding estimate. Use dimension four for these markers and the common averaging powers r = (2, 2, 2, 2).

Use the same exceptional merger estimates for the resulting words, retaining the gauge arguments, indicators, and compatibility tests. This proves the simultaneous bounds with fixed polynomial allowances in their singleton bounds and radii. On each marker, keep the equation sign when the components are merged, so its singleton projection is exactly that of the signed difference with the matched field. Both hypotheses of the equation estimate therefore hold. Their constants are independent of the interval multiplier, for example under .5ĝ_{0} ≤ ĝ_{q} ≤ 2ĝ_{0} and the stipulated delays. Taking A sufficiently large gives any fixed power of g in the terminal-coordinate distance to the null subspace. The construction uses fixed-level limits and requires no continuous choice of finite-cutoff Gram-test matrices along this interval.

The mass fit uses a coefficient at zero total insertion momentum. We therefore sum the off-diagonal equation over insertion sites and retain the open spin endpoints as it passes to coarser lattices.

On the remote uses, where all these guards and arguments are away from seeds, the transport difference is bounded by C_{L}(1 + 𝔯)^{C}t. Use a common axial gauge at the output positions with the full permitted patch sizes. The path lengths are fixed at this transition, both endpoints use the same gauges, and the fine U arguments on the comparison branch are near identity by the chart estimates used in (99.10). The two identity-path contributions therefore cancel exactly. Their antiperiodic reduction signs agree at the endpoints because all paths and ranges lie in the stipulated finite-L period buffers. For the remaining ineligible uses, retain the true bound C_{J}, allowing a fixed-transition power of 1/g against the seed factor for this single marker.

For this last comparison, a wave in a fixed-anchor projection has absolute value at most one in each tested leg and differs from the tapered constant profile by O((1 + d)/c) at native distance d from that anchor. The terms reaching the taper’s changing region retain their cover bounds. All levels are fixed for a mass determination with g > 0 already chosen, and the source bounds are independent of the subsequently increased period. The spin, color, and flavor components may be fixed normalized combinations. Thus choose the periods large enough for any additional required error, for example less than g^{3}, before using the estimate uniformly.

These estimates also hold for the limiting coordinates with the stated period choices and extraction. Use the common extraction for λ and the values in (108.7), always with λ ∈ [1/2, 1]. The equation estimate, including its level-zero form, gives columns in the limiting physical null subspaces with these same bounds, including (108.10). Choose A and the β̄ delay to make the additional errors, for example, of order g^{3}. This uses both the limiting coordinate tests and the verified simultaneous-introduction bounds; conversion between weighted and unweighted coordinates costs at most further powers of p, which are included in the required proximity exponent. Obtain equivariant columns by finite-dimensional projection under the symmetry actions of the null subspace. Every oriented flavor-pair system retains its exact charge and reality conventions.

We now have exact identities for the current divergences in the physical quotient, with their coefficients determined to the required mass accuracy. For the axial and pseudoscalar channels we use the reference fields

```text
𝖠_{μ}^{ab} := 𝒫̃_{3,0}^{[r−e_{μ}]}(h_{0}^{2}(ψ̄_{a}γ_{μ}J_{5}ψ_{b})),     𝖯^{ab} := 𝒫̃_{4,0}^{[r]}(h_{0}^{2}P_{ab}).
```

The factors h_{0}^{2} convert the unweighted jets to the observation-coordinate convention. Let 𝖵_{μ}^{ab}, 𝖯_{V}^{ab} denote the corresponding fields with J_{5} removed. Each current family is nonzero in W_{3}: independent axis flips give the stated count, and the free-quotient rank is exact for every averaging-power assignment. In its off-diagonal channel, the scalar or pseudoscalar in W_{4} is nonzero because the two independent null columns have nonzero weight-four pivots and the channel has the stated rank. It also belongs to the inclusion image of W_{3}, by that channel rank and injectivity of inclusion. All fields retain their multiplicities under discrete-coordinate, spin, and flavor symmetries; their proper rotation laws are verified below.

Proposition 108.1 (The selected masses in the calibrated hierarchy). For the hierarchy constructed above, the masses defined by (108.13) are finite, strictly positive, and pairwise distinct. They obey m_{a}^{ren} = ũ_{0,a} + o_{L}(r_{0}^{M}). The currents in (108.11), together with finite positive changes of the scalar and pseudoscalar units, satisfy all the separated axial mass-sum and vector mass-difference identities on this same hierarchy.

The upper bounds follow from the same estimates. The scale r, the reference spacing, and the coupling have been fixed at this stage; none is sent to zero in the subsequent ultraviolet and volume limit. The masses therefore are finite positive physical numbers in these reference units, rather than positive numbers that vanish with the cutoff.

For real axial coefficients, if the initial six masses have minimum m_{∗} > 0 and minimum splitting Δ_{∗} > 0, taking η < min{2m_{∗}/5, Δ_{∗}/5} preserves both properties. When using this conclusion under perturbation, retain the reality conventions used to prove that the measured coefficients are real; an estimate on a complex quotient alone does not give a real mass. At a fixed finite cutoff with nonzero partition function, the finitely many normalized correlations are continuous in the action and insertion coefficients, so a sufficiently small finite perturbation satisfies this criterion. To use the criterion along an entire cutoff and volume sequence requires uniform estimates on these normalized correlations and a common denominator floor. Continuity at each separate finite cutoff does not supply that uniformity. The lemma transports a finite set of established measurements; it does not transfer the existence of the whole continuum hierarchy to an unrelated choice of microscopic parameters.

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

The analytic input in (108.21) is stronger than decay of the remainder relative to one pion detector: it controls the inserted remainder with every separated spectator on a common history. A one-detector estimate proves that detector’s Ward ratio, not this full field identity. Likewise the finite pair calibrations in (108.17) prove the stated calibrated identities, but do not establish exact additivity of every unrescaled ordinary coefficient. The calibrated existence statement above does not require that stronger assertion. To transfer it to another specified microscopic history, one must prove the normalized six-measurement comparison; to claim the raw ordinary local identities, one must additionally supply (108.21) and the corresponding field convergence. These are the precise additional inputs, rather than consequences of a change of field units.

### 109. Momentum balance with reduced flavor symmetry

[October, p. 863](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=863)

In the free theory the gauge field and each flavor carry a separately conserved stress. To see whether that separation persists in the coupled theory, we compute the rank of divergence on physical tensors and identify the resulting conserved stress direction. Divergence is tested at nonzero separation after quotienting by all equation relations. For some columns the available bounds are larger than the interaction coefficient. Their comparison uses variations whose total density vanishes exactly, together with estimates in the normalized field coordinates of the same vacuum.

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

Assign all L-dependent requirements for this convergence at each measurement before fixing its delays. No matrix convergence rate beyond the available finite powers at that measurement is required. Choose a real direction in the stress line, and for the remaining spacetime construction choose representatives modulo the unit with zero mean. The real form of this even sector permits that choice by the rank and orientation just proved. When testing the free limit, means may be subtracted in the same weak frames and hierarchy, whose one-point Ξ functions tend to their designated free values.

### 110. Charge maps at a puncture

[October, p. 881](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=881)

The stress family T_{μν} of Section 109 supplies a conserved tensor but leaves its normalization and its action on other fields to be determined. We probe those actions by integrating the stress around a single insertion. To obtain the continuum derivative and rotation maps on all fields, we must show that these fluxes themselves represent physical fields and fix their common scalar normalization. In correlation tests the two fluxes are

```text
(P_{ν}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)F(x) d^{4}y,
(110.1)               (S_{Ω}F)(x) :  − ∫ (∂_{μ}χ_{x})(y)T_{μν}(y)[Ω(y − x)]^{ν}F(x) d^{4}y.
```

Here the puncture may occupy any position in a separated configuration, Ω is skew, and χ_{x} is smooth and compactly supported, equals one near x, and vanishes near every other spectator insertion. Conservation and symmetry on the punctured domain make the tests independent of every cutoff satisfying these conditions.

As in Section 104, require exact coverage of all exceptional sites in each new support for these assembly operations, while retaining every earlier indicator and bound. A component with any recorded exceptional site has the form of an exceptional K entry. If none are recorded, use the indicator that the entire component is regular; the original coverage and separation conditions require this indicator. Disjoint selections of these components with the same coverage reproduce the full extracted polynomial. In particular, λ^{2} = 0 enforces incompatibility between components that use the two distinct presentations of the same tile, whether the c alternative is present or absent. The map preserves parity, and the even stress marker introduces no additional permutation sign when the pair coefficient is extracted.

For the root sums of all mixed terms, the further coordinate decomposition and regrouping of K terms use the incoming bounds per exceptional site and the same support-power reserves. For an output marked K term, first retain exp(c_{L}p^{2}) per exceptional site together with a spare cover exponent. Subsequent overlap regroupings preserve this factor with a smaller positive constant, because every exceptional site in a union already belongs to a constituent entry. The soft weighted sitewise bounds in the normalized decomposition of a new singleton use the stipulated support and geometry conventions with a sufficiently small λ radius. As usual, extract unit terms separately and include their possible failures of the support tests. The joint bounds at these radii therefore satisfy (104.1). Before restoring the radii, all weighted sitewise sums for terms with such a marker can be bounded, for example, by ĝ_{k}^{4}: they contain the full two-field bounds, or the bound for c, with sufficiently many of the stated radius powers. The same estimate holds per marker because every resulting support includes the center.

### 111. No outer torque and exact rotations

[October, p. 888](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=888)

To pass from the stress action at one puncture to a rotation of a whole correlation, we must account for the angular flux through a surface enclosing all insertions. We show first that this flux vanishes for collinear clusters in the infinite-space hierarchy. Comparing smeared low frequencies and using conservation identifies the two contact derivatives whose difference is the torque. This argument works directly in infinite space and applies to all the constructed fields. The angular moment is the one in Theorem 39.1 of Part III. Here the cluster may contain fermions. We give the graded reflection argument and the low-frequency bounds used for this coupled hierarchy. The reflection-character calculation concerns clusters of even total parity, although individual slots may be fermionic. A collinear cluster is a product at distinct positions on one coordinate-axis line through zero, with unit terms allowed, or a finite linear combination of such products on that line.

Lemma 111.1 (Outer angular momentum). For any collinear cluster, the angular flux expectation enclosing all its points, with origin zero and evaluated in the full infinite-space Euclidean hierarchy, vanishes.

Theorem 111.2 (Rotation in the same hierarchy). With the normalization in (110.3), P = D on all physical fields. The maps S_{Ω} represent the rotation Lie algebra and integrate to the proper Spin rotation representation, agreeing with the given lifted signed-coordinate actions and with the indicated Pin extension for improper actions. The smooth separated kernels are fully Euclidean covariant with this spin convention. The stress T is an ordinary tensor under this covariance. The current and scalar families used in (108.11) obey their indicated vector and scalar covariance laws.

For coordinate rotation planes sharing an index, the discrepancy in [S_{Ω}, S_{Ω′}] = S_{[Ω,Ω′]} is skew for a common such positive Hermitian form. By (110.3) with the final normalization, the trace of its square vanishes, since each similarity leaves the trace unchanged and the limiting free generators satisfy the bracket identity. Skewness therefore makes the discrepancy zero. For disjoint planes, Jacobi and these common-index brackets show that their bracket commutes with every joining plane, using one index from each original plane. It then commutes with each original generator as well. Those generators are diagonalizable because they are skew for positive Gram forms. Their bracket lies in the range of the adjoint action of either generator and also commutes with it, so it vanishes. This proves all rotation brackets. Integrate the Lie action on each finite W_{d} to the simply connected Spin cover. The proved inclusions make these representations compatible through all finite engineering-weight cutoffs.

The integrated action also agrees with every given lifted proper signed-coordinate action. Those actions already conjugate the Lie representation by the prescribed law. For any such proper element, its given and integrated matrices consequently commute, and their orders divide a common fixed finite exponent, for example the order of the lifted element. Their discrepancy has finite order. Similarity convergence to the same free action leaves it only eigenvalue one, so it is the identity. Extend to improper actions using the specified time reflection, or any coordinate reflection, with its prescribed conjugation of the group. This retains exactly the Pin convention of Section 97. Denote the resulting representation by ρ.

### 112. Selecting a vacuum without losing local fields

[October, p. 895](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=895)

Vacuum selection must retain the charged and fermionic fields as well as the neutral even fields of W = ⋃_{D}W_{D}. To identify the sectors of a possibly mixed vacuum, choose Euclidean time y with positive unit vector e. A word B at distinct positions with y > 0 gives a vector ψ_{B} in the reflection-positive Hilbert space ℋ of the mixture. Finite linear combinations, including the empty word and both parity sectors, are dense. In terms of the separated hierarchy functional S their inner product is

```text
(ψ_{A}, ψ_{B}) = S((ΘA)B).
```

Here Θ = Θ_{e} reflects the positions and reverses the order of the fields, with the antilinear conjugation J_{E} on their labels. For a lifted rotation g in a plane containing the time axis, including its action on positions,

```text
Θρ(g) = ρ(g^{−1})Θ.
```

This follows from (97.5) and the commutation of proper rotations with K_{5}. The label conjugation J_{E} commutes with proper spatial rotations and satisfies J_{E}^{2} = 1. We write Ω for the unit vector of the empty word, adding the corresponding phase subscript or superscript when needed below. The countable field systems and continuity of their Gram matrices make these Hilbert spaces separable. As in Lemma 111.1, spatial translations U(𝐱) are unitary and forward Euclidean time translations are e^{−tH} for t ≥ 0, with H ≥ 0; both fix Ω.

Lemma 112.2 (Vacuum decomposition). The mixture decomposes into character evaluations S^{α} that are smooth separated graded reflection-positive hierarchies on W. They obey the same interior separation bounds as the mixture, with only the possible loss in Lemma 112.1. Each is covariant under proper Euclidean transformations with the Spin action, respects the conjugation defined by Θ and the parity grading, and satisfies all the field identities established above in these separated tests. These include the calibrated PCAC identities, conservation, and the corresponding flux assertions on the stated hierarchy. The same slab operator bounds hold in each corresponding Hilbert space. For almost every character, the projection onto states of zero Euclidean time energy has rank one.

Proposition 112.3 (Local fields in every vacuum evaluation). Every field class in the calibrated W_{D} persists in S^{α}, for every D and every character α. The separated field identities (108.11) consequently have the same coefficients in every component, and the rank of the divergence of these stress fields is the same in every component. The non-null flavor and parity systems also persist.

### 113. Relativistic reconstruction with fermionic fields

[October, p. 901](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=901)

The input to reconstruction is one hierarchy of joint, local Schwinger functions on ℝ^{4}, including even mesons and gauge fields and odd baryons. It has the separated bounds of Section 105, graded reflection positivity, the proper Euclidean rotation laws of Theorem 111.2, and the slab bounds of Lemma 112.1. These properties concern products in the same state. Continuum Ward measurements on a fixed torus, even at every sufficiently large period, supply only part of this input.

Theorem 113.1 (Relativistic reconstruction). For every character α satisfying (112.3), the local gauge-invariant hierarchy on W with the properties just stated has a Wightman continuation with the following properties.

(4) Every field system present in W in that character persists, together with its separated mass, derivative, and conservation identities. In particular, the calibrated mass coefficients and the stress rank of Proposition 112.3 persist. When specified ordinary mass and interaction measurements meet Proposition 112.4, there is a vacuum with all of those measurements.

Proposition 112.3 thus describe the same real-time fields. For an ordinary pion measurement this last implication uses its identification and nonzero matrix element in the chosen Euclidean state. Reconstruction preserves these data once established; it cannot supply a missing uniform-in-volume pion or stress estimate. This proves the theorem. □

### 114. Assembly of the massive QCD theory

[October, p. 903](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=903)

We now make the common choices in Theorem 96.1. For each cutoff there is one set of bare couplings and one normalized six-flavor Wilson expectation. The six mass readings, the mixed momentum-transfer measurement and the local field products must all be evaluated with that choice. The pressure selection and marked estimates below supply such a sequence for the calibrated fields.

(2) Choose the reference coupling and the lengths of the stages. Take β̄ sufficiently large for the complete initial-stage list. This includes the weak comparison and the full massdetermination window leading to (108.11), as well as the fixed splitting constants in Section 103. The initial stage can then be made as long as required. Its comparison index k_{d} needs only O_{L}(log p_{0}) steps, and the entire mass window has length O_{L}(log(1/g_{0})). The estimates used to choose large β̄ already hold for windows of these lengths. With β̄ fixed, each subsequent stage continues until it meets the earlier thresholds, the estimates for the outgoing transition and its preparatory steps, the restored mass allowances s_{m}^{M}, and the requirements of the next spacing ratio. At fixed transition parameters every threshold is eventually met as s_{m} grows and remains satisfied thereafter. Thus each new stage requires only finitely many preceding steps and finite choices of widths, local cutoffs, and bounds. Every assigned observation must also have its full comparison windows inside the stage, on both sides of its observation index. For sufficiently large s_{k}, each such window needs at most a fixed multiple of log s_{k} steps, while s_{k} grows linearly within the stage. The windows therefore fit after a finite delay, including any preliminary restoration of s_{m}^{M} and the steadystage estimates. The desired accuracies then follow by moving the observation farther into that stage. The same choice controls the larger support factors used in the flux argument. For example, require

```text
C_{L}R_{f}^{4}/s_{k} ≤ 1/J
```

at the observation assigned to smoothing order J. This is possible because log p_{k} = O_{L}((log log s_{k})^{2}), so R_{f}^{4} = s_{k}^{o(1)} for the fixed value of ν and the displayed ratio tends to zero. It also justifies the subexponential factors e^{C_{L}R_{f}^{4}} used there. Include the parent scale delays and their extensions in (105.2) and (Match), the condition log L = o(s_{m−1}), and the stronger spacing requirements for the reflected estimates. Every stage remains finite, while J_{m} → ∞. This fixes one scale sequence before any finite-cutoff trajectory is selected.

(4) Select the vacuum and reconstruct the relativistic theory. Sections 109–112 give the rank of stress divergence, proper Euclidean covariance and the time-slab bounds on the same hierarchy. Lemma 112.2 supplies its vacuum evaluations. For the calibrated fields the replicated estimates in Proposition 112.3 persist under every such evaluation. Equation (112.4) uses the same separated tests in all components. Thus the six mass readings and the nonzero response of the separate stress divergences survive together in a component with one-dimensional vacuum space. Apply Theorem 113.1 in that component. This proves

Theorem 96.1 in the reference-scale axial scheme.

Comparison with ordinary lattice pions. The six masses in Theorem 96.1 use the reference-scale axial normalization. To identify them from ordinary lattice pions, the six measured ratios must agree with the calibrated pair sums along the same sequence, with denominators bounded away from zero. The residual from the Wilson term in (108.5) must vanish relative to each denominator.

Proposition 108.3 gives the local Ward identity if the corresponding insertion estimate holds for every separated spectator.

To carry the reconstruction over to ordinary pion fields, it would suffice to match their full hierarchy of normalized gauge-invariant correlations to the calibrated hierarchy, in common physical units along the same cutoff and volume subsequence. The comparison must include derivatives of all orders, reflected products and their slab bounds, with the parity and adjunction conventions of Sections 111–113. One could instead verify the hypotheses of Theorem 113.1 directly for those fields. The identification with the calibrated hierarchy remains open.

## VII. Chiral SU(5)

### 115. Overview of Part VII

[October, p. 906](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=906)

Consider an SU(5) gauge field coupled to left-handed fermions in 𝟓̅ ⊕ 𝟏𝟎, with either one or three generations and no Higgs field. These are the fermion representations of one Standard Model generation in the usual SU(5) assignment. All generations couple to the same gauge field. For each choice of their number we construct a four-dimensional continuum theory of local gauge-invariant observables. Two predictions of the microscopic theory are visible in its vacuum correlations. An oriented three-current correlation detects which chirality we put on the lattice. The separate gauge and matter stresses have nonzero divergences. Their two-point functions measure the exchange of energy and momentum and give a physical definition of the running coupling.

For an insertion A, the step transports the numerator Z_{τ_{N}}(A) and the partition function Z_{τ_{N}}(1) by the same exact identity (124.8). To bound their ratio we need both an upper estimate on the numerator and a lower estimate on that partition function. Reflection positivity then bounds a local correlation by an array of reflected copies. The two estimates carry the same extensive normalization, which cancels before the root of the array estimate is taken. This gives bounds that survive the infinite-volume limit.

At short distances the correlations approach those of Maxwell and left-handed Weyl fields in suitably normalized coordinates. An invertible reflected correlation matrix gives a lower bound on the number of independent fields. The exact gauge and fermion equations identify the insertions that vanish against every separated spectator. Together the two tests fix the field ranks. In particular the oriented three-current test is nonzero and changes sign under interchange of the two Weyl chiralities.

Conservation and reflection positivity along different lattice axes give the rotation Ward identity at collinear points. Analyticity extends it to separated configurations and restores proper Euclidean rotation symmetry. The infinite-volume state can still be a mixture. Bounds on arbitrarily many reflected copies preserve the short-distance matrices in each component. Almost every component has a one-dimensional vacuum space. In such a vacuum, the four divergences already independent in the free theory and the two matter-stress divergences have a reflected Gram determinant of order g_{k}^{4}. A second measurement uses the full divergence map, with norms given by physical two-point functions. The inverse-square sum of its six positive singular values defines a coupling with the ultraviolet running in (115.3). The two singular values of order g_{k} dominate that sum. Section 147.1 gives both measurements.

The ordered Osterwalder–Schrader reconstruction of Part III now applies to the selected hierarchy. It gives a positive Hilbert space with a cyclic vacuum, tempered relativistic fields, forward energy-momentum spectrum, proper orthochronous Lorentz covariance, and commutativity of the even observables at spacelike separation. The chirality and exchange measurements use derivatives and correlations of these same observable fields.

### 116. Formulation with a mixed ultraviolet lattice

[October, p. 908](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=908)

We consider m = 1 or 3 copies of left-handed 𝟏𝟎⊕𝟓̅ matter coupled to a single SU(5) gauge field, with no Higgs field. We reconstruct even, gauge-invariant fields, among them the specified bilinear currents. The odd elementary Weyl operator lies outside this system. Reconstruction places no requirement on the individual Euclidean fermion variables to act as fields on the Hilbert space.

Their role ends with the integration. The comparison with Wick fields involves only the physical matter content, which contains neither a scalar multiplet nor any auxiliary species.

We derive estimates for the cutoff and normalization specified here. The gauge group, length, inner product, and curvature conventions are those of Section 3. At the bare scale the gauge grid has twice the resolution of the spin grid, and the gauge action restricts the plaquette curvature.

Fields and their normalization. We identify fields through their correlations with separated insertions: representatives with the same answers in all allowed products define the same field. Two normalization steps enter this identification. First, we transport a finite system of microscopic stencils to a reference level and choose their mixing coefficients compatibly with the finite symmetries. For a field label v and a maximum engineering weight d, this gives one sequence O_{N}(d, v; x), with x its microscopic placement, used in every cutoff measurement of that field. The same operators define fields in the limiting hierarchy.

Second, comparisons at short physical lengths r_{k} use the finite coordinate changes 𝒞_{k}^{test} of Section 135, with the conventions of Section 139. The comparison basis may depend on k because its normalization follows the projection of the actual fields to the probing scale. The Wick comparisons detect the stated chirality and, together with the equation identities, determine the field ranks as the cutoff is removed. Interaction requires a different comparison. We express the tensor divergences in a vector basis of the same fields and compare their matrix with that for independent Maxwell and Weyl systems. The ranks differ. In the weak coordinates the additional divergence directions describe stress exchange of order the coupling, detectable at sufficiently short fixed physical lengths in the limiting correlations and in the selected vacuum.

Theorem 116.1 (Continuum observable theory of chiral SU(5)). For either multiplicity m = 1 or 3, take the field systems normalized at the reference level with weight bounds d = 1, . . . , 10. The even gauge-invariant generators are 𝒲_{4}, while the tensor and vector tests use the specified systems through weights 4 and 5. Fix any finite m_{∗} ≥ 8 for the supplementary weak product tests. The finite regulator and scale data can be chosen with the following properties.

(2) At each fixed admitted cubic physical period, the normalized correlations have continuum limits along a subsequence; a subsequence of periods tending to infinity then gives infinite-volume limits. These limits apply to all joint smooth compactly supported tests on separated Euclidean configurations and to arbitrary fixed products of the same fields in the finite systems. On 𝒲_{4}, the infinite-volume hierarchy is smooth off collisions, has all moments involving derivatives of the fields there, and satisfies reflection positivity and proper Eu- clidean covariance. The tensor test channel contains the stress field with conservation and the local annular identities (144.1)–Proposition 145.1. Proposition 147.2 gives component states retaining these properties and having a rank-one zero-energy subspace for almost every component. Choose any such component. The ordered prescription (148.1) then gives the vacuum distributions of a real-time observable theory on these fields. The theory has a positive Hilbert space, a common dense domain for products of Schwartz-smeared fields, and operator-valued tempered distributions. It satisfies proper orthochronous Poincaré covariance, spacelike commutativity, and the forward spectrum condition, with a cyclic unique vacuum.

The tests include the nonzero oriented three-current test of Section 147. Corollary 147.4 distinguishes the interacting measurements from those on finite Wick polynomials when the identification preserves the transformation labels of the fields. The logarithmic exchange test also excludes fixed finite local Wick polynomials in ordinary massless free fields even without a flavor-symmetry identification, provided the indicated fields, their derivatives, adjoints and reflected two-point values are preserved (Corollary 147.7). The result leaves open the existence of further fields or sectors, uniqueness among continuum theories, the mass gap, and confinement. The fields constructed on the positive Hilbert space are local observables. The theorem does not furnish locally acting gauge-charged fields there.

The flavor and conjugation symmetries used to specify channels need not be unbroken in the selected state. No operator-product expansion or coincidence prescription for an enlarged field system is asserted; the Euclidean claims concern separated tests. Arbitrarily long fixed words and position derivatives use the same finite generator system normalized at the reference level, with separately fixed supplementary weak product demands and without retuning the regulator for each longer word. The construction uses the fixed phase, auxiliary choices, and cap, and asserts no equivalence with another overlap prescription or phase.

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

To use the spectral gap in later integrations, we need estimates that retain the field dependence and spatial support of each kernel term. A local kernel expansion assigns a list of terms to each matrix entry, whose indices may be site and fiber labels or labels associated with bounded cells. Each term is a function of local operands and carries a site support containing those operands and both indices, connected by lattice steps. Internal indices may be kept in blocks with fixed finite submultiplicative norms, or as scalar entries with complete tensor channels retained when required by symmetry. Fixed bounded changes of site convention, including fixed cells and finite fiber extensions, may change the constants accordingly.

The local expansion norm is the sum of the suprema over the row, column, and site in these three expressions. For scalar sums, especially traces, the site-hit bound alone applies: it permits extensive total values while controlling dependence on the positions of the operands. The domain may be restricted, for example to a fixed admissible plaquette set, with the required reserve for derivatives through the stated orders. These bounds apply only to local operand values that arise from an allowed global configuration in the chosen domain.

Lemma 118.2 (Local bounds for inverses and functional calculus). Let Q be a family of square local matrices with the preceding bounds in site units at a positive rate, on tori of arbitrary size or on the cover with analogous invertibility, and with fixed polynomial bounds on the number of indices within any radius. If the singular values are uniformly bounded above and away from zero, then the inverses have local bounds at a smaller positive rate depending only on those data. The assertion holds through every fixed derivative order for which the inputs have such bounds. The output rate is independent of the derivative order when the input rate is. For the applications here, the local rule under lifting described above holds on sufficiently large periods. These bounds apply to gapped resolvent calculus for Hermitian projections onto separated bands, analytic functions and logarithms on the indicated contours, and compressed inverses after adjoining the identity on the complement.

### 119. Locally sampled pairing fields and determinant-line orientation

[October, p. 918](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=918)

Orienting the determinant line requires a law for 𝕏-valued pairing fields x conditional on the gauge field U. Paths between these fields give logarithmic changes of the pairing overlap. Comparison disks will show that the change depends only on the endpoints. Reflection at the cutoff imposes a further locality requirement. On a grid of cells of side B, the law on a closed face must depend only on data from that face, so that on the torus the two reflected halves of the Grassmann integral share only variables on their two common boundary planes. The paths and disks are used solely to compare pairings. On a rectangular geometry, covariance under a signed coordinate permutation always means transforming the geometry together with the data.

Draw independent uniform values at the vertices. With these fixed, fill the reduced faces in order of increasing dimension. Faces of the same dimension use independent conditional samples given the boundaries already filled. The same induction constructs a comparison path or disk, now with one or two parameter variables and their prescribed boundary values, starting again at the vertices.

We can now use the sampled pairings to orient the occupied space. The same construction works at later scales for projections with the covariance and local kernel bounds used here and with the small pairing defect specified below.

Proposition 119.2 (Orientation of the determinant line). With the geometry, symmetries, and admissible domains specified above, set

```text
(119.10)       α_{U}(x) = ∫ ℑL_{U}(x, y) dν_{U}(y),     p_{E}(U) = e^{−iα_{U}(x)}(f_{V_{P}}(x))/(|f_{V_{P}}(x)|) det V_{P}.
```

Then p_{E} is a gauge-equivariant unit section, independent of x and of the frame, and smooth on each connected component of the admissible set; the rank need not be common to different components. The connection one-form j = i⟨p_{E} | dp_{E}⟩ has local kernel bounds at a positive site rate with constants at fixed B, with the terms for each link argument supported on sets containing that link, through every fixed derivative order.

Lemma 119.3 (Subtraction compatible with reflection interfaces). For every fixed cell rate a > 0 and η > 0, one can define the scalar weight F_{sh}(U, x) in the regulator as a sum of terms, each depending only on the links and x-data of its assigned face. On the fixed grid it obeys the same reflection, rotation, grid-translation, gauge, conjugation, and generation laws as F, and satisfies

```text
(119.15)                              ‖F − F_{sh}‖_{a,cell,hit} ≤ η.
```

Lemma 119.1. Choose B sufficiently large and then the admissibility bound sufficiently small. All bounds are uniform in the periods. Use the same assignment rule under translation and between periods, so every term is a function only of its actual face data and the fixed grid choices. The contribution assigned to a plane fixed by reflection across that plane may be chosen separately real.

### 120. Layer regulator, reflection positivity, and Fock representation

[October, p. 925](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=925)

A single coupled integral must serve two different purposes. Its time-slab representation gives the reflection inequalities for pressure and replication in Proposition 131.2 and (134.6). Its Fock representation in Proposition 120.3 keeps track of the fermion state as the spacetime cutoff scales are integrated. Both representations use the site geometry and plaquette cutoff of (118.1), the pairing law, and the short scalar exponent just constructed.

Proposition 120.1 (Reflection at the two boundaries of a time slab). Fix any time axis t and reflect across a plane of the cell grid perpendicular to it, with the opposite plane half a period away. Take the fermion half to be strictly positive and the gauge half to be closed, including both boundary planes. Let Θ_{t} be the antilinear reflection that pulls back and conjugates scalar coefficients, reverses Grassmann products, and acts on the fields by

```text
(120.4)                      Θ_{t}ξ_{z} = −(ξ̄_{r_{t}z}γ_{t})^{t},     Θ_{t}ξ̄_{z} = −(γ_{t}ξ_{r_{t}z})^{t}.
```

Lemma 119.3 makes the plane weights real in the exponent. The weights and Berezin integrals in each half therefore use only the allowed face data of that half. The two halves are conjugate under (120.4). For a matrix bilinear, the coefficient transforms as N ↦ γ_{t}N(r_{t})^{†}γ_{t}, with its sites exchanged and reflected. This gives the asserted transformation of the noncrossing terms in (120.1).

Lemma 119.3, so these weights define a finite positive measure on the shared data. At fixed period sizes, N_{s}, τ, these kernels are bounded functions of the plane data with additional finite channel indices. Integration over joined planes yields products in the displayed channel convention, because every nonzero slab integral has even total degree and the expansions therefore factor. Explicitly, write

```text
K^{Q}[p, I; p′, J] = ℐ_{slab}(f_{I}QΘ_{t}(f_{J}); p, p′)
```

where the right side is the conditional integral over the open slab with the conventions just stated and plane data p, p′. Conditional on their endpoints, slab interiors can be integrated independently, retaining the plane sampling variables specified in Lemma 119.1 and every face needed by a short scalar factor. Data that fail a plaquette admissibility condition still have weight zero. Consequently, joining an unwrapped chain with even insertions is exactly multiplication of the kernels K^{Q}, with each interface channel summed and each interface plane integrated once.

For blocking, the layer integral must be expressed as a state in the fermion Fock space. We first refine the layers on a fixed torus at fixed auxiliary length. The resulting state still contains excitations, whose size we estimate before passing to a spacetime limit.

Lemma 120.2 (Layer limit on a fixed finite torus). Take N_{s} → ∞ with τ fixed. For each ordered product of the fields in (120.3) with bounded gauge coefficients, and also with bounded coefficients depending on the pairing field, Z_{N_{s},τ} converges to a functional Z_{τ}. All bosonic weights remain unchanged. At fixed U, x, evaluate the fermionic density as follows.

In independent excitation coordinates, therefore, integrate the singlet Grassmann variables against a quadratic exponential with skew matrix −W̄^{−1}, divided by the Pfaffian of that matrix.

Reflection bounds on normalized correlations require division by the partition function. We first prove that the denominator of the same layer-refined functional is strictly positive at finite cutoff. Uniform control at the stopping scale comes later.

### 121. The quadratic gauge system under repeated blocking

[October, p. 934](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=934)

Blocking the nonlinear gauge field requires a quadratic reference problem whose coefficients stay local after arbitrarily many steps. The stationary potentials, their curvatures, and the comparison of fine and coarse energies must each gain specified powers of L in a single step. To distinguish these powers from constants depending on the block size, some estimates must be uniform before L is chosen.

For a mixed kernel from coarse to fine with dilation n, the row bound is the supremum over fine outputs of the absolute sum over coarse inputs, weighted at a fixed exponential rate in coarse distances from that output, measured in coarse units. The column bound in this section has the same convention with an additional factor Cn^{4}. This follows by summing over fine residues in one step cell and using translations by that cell. When such a sum is used later without translation symmetry, decrease the rate slightly. The kernels include the full fiber tensors; gauge links use real adjoint color with the stated normalization and the metric that counts components. Color is simply tensored into this linear calculation and is omitted from the formulas.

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

Lemma 121.3 (Division for cochains). For an independent four-component momentum variable, contraction by (z_{i} − 1)_{i}, z_{i} = e^{ik_{i}}, is surjective onto the analytic closed tensors of positive exterior degree in that variable. In degree zero, division is possible when the value at zero of that variable vanishes. These operations have bounds after a fixed decrease of strip width. Moreover, for a single momentum variable, a matrix F on two-forms satisfying Fd_{1} = 0 and d_{1}^{♯}F = 0 admits

```text
(121.11)                                    F = d_{2}^{♯}Cd_{2}
```

with the same type of bounds. Reality in position space, Hermiticity, and the indicated cochain symmetries can be preserved whenever present.

### 122. A predictor for arbitrary links and the stationary gauge expansion

[October, p. 941](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=941)

The blocking step needs a single prescription with two complementary properties. To compute Taylor coefficients near the identity, its response must be smooth and agree to leading order, up to the gauge conventions, with the filters of Section 121. In the integration of Lemma 124.3, the same kernel must be defined at every input and control contributions of the coarse field in terms of fine plaquettes. Restricting the kernel to the domain of its local series would change the integration identity. The construction below gives a chord bound with factor n^{−2} for Lemma 125.2, and a lower bound on the Hessian in the tree gauge slice for Lemma 125.3 and Proposition 122.3. At fixed step size, the stated uniform kernel bounds are independent of the number of completed steps and the period sizes, for periods meeting the fixed margins. The nonlinear claims concern finitely many Taylor coefficients and smooth local branches; convergence of the stationary problem on a complex polydisk uniform in volume is not asserted.

The quantum estimate uses a finite number of deterministic Taylor coefficients. For the gauge contribution, we expand the stationary value of the joint gauge and blocking-noise action in the coarse links. Its construction must respect gauge covariance and the coordinate symmetries even when a kernel is lifted along an oriented path. For each quadratic base and each specified transport lift of a convolution kernel, retain every signed orientation as a separate channel. For a squared row norm, average the squares themselves, with each channel using consistent basepoints and orders in its own system of signed coordinates; include the corresponding channel choices at adjacent scales in energy comparisons. Coordinate paths within a channel may use that channel’s axes and order. This preserves gauge covariance at the actual bases and the other prescribed symmetries without correlating any random choice variables. Every path retains its lift. Thus a linear cochain map invariant under translations and respecting the other symmetries gives the same quadratic response at the identity when used in an action with this channel averaging.

Proposition 122.3 (Closure through degree four for the classical gauge terms). For these reference data, form the germ at the identity of the stationary value of

```text
(122.10)                                S_{jet}(U) + κ/2 ∑_{b} n_{b}^{2}
```

with respect to the internal non-tree links, for nearby output links, on the near branch of (122.1). Its Taylor expansion through degree four in the output links is represented by the corresponding output reference action (122.9). There is a procedure for choosing these output kernels on the covering lattice, with fixed bounds and widths for 𝔯_{3}, 𝔯_{4} as above, such that the input bounds imply the same output bounds at every step count. Require L sufficiently large and then choose the widths and bounds independently of the cutoff depth. At the bare scale, such kernels represent the Taylor coefficients of the Wilson term in (118.1), without β. These stationary gauge coefficients can therefore be used for arbitrarily many steps.

Lemma 121.3, with the last variable dependent by

```text
z_{t+1} = (∏_{j=1}^{t} z_{j})^{−1}.
```

### 123. Transferring the wedge and its excitations

[October, p. 948](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=948)

The blocking map must carry both the occupied wedge and the excitations above it into the coarse Fock space. To iterate this linear map, we need local bounds for its scalar coefficient, for the graph of the transferred subspace, and for the kernels of uncontracted fermion legs. We derive these bounds for compatible capped fields. The reference projections include both physical and singlet color in the pairing calculation. Subsequent integrations use only physical color because the singlet contribution is already present in the state (120.8) from the layer limit.

Lemma 123.1 (Free-state filters). The projections have analytic extensions to a uniform complex strip, and their position kernels have uniform exponentially weighted sums. They satisfy

```text
(123.3)         P_{a}^{0}(0) = 1 − A,     (1 − A)P_{a}^{0}(p)A = x(p)/2 + O(|p|^{2}),     (P_{a}^{0})_{++} = π_{a}I
```

with π_{a} comparable to |p|^{2} on the real centered cube. The projection P_{0}^{0} is exactly the free Wilson occupied projection. On Bloch waves from fine to coarse, the one-step filter L^{2}f_{L} is a coisometry. All formulas respect the spin symmetries in (118.2). Reflection with S_{t} takes P to its complement, and the position kernels respect the second conjugation 𝒞, whose Fourier action includes momentum negation.

Even when the excitations vanish, the transferred wedge has a complex scalar coefficient. To put it in the exponent of the density, we need a definite branch of its logarithm. The angle gap controls the modulus, while the normalized determinant-line sections fix the phase.

Proposition 123.3 (Transition coefficient). Put

```text
(123.9)          p_{R} = p_{h} ∧ Γ(ιS_{b})p_{b},     λ_{tr} = ⟨p_{b}|𝒯 p_{P}⟩ = (det_{b}(bS^{2}b)^{1/2})/(det_{A′} S) ⟨p_{R}|p_{P}⟩.
```

On the compatible domain there is a branch log λ_{tr} with local bounds as a scalar sum, uniform in history and volume. Its link and z derivatives through every fixed order obey those bounds. The branch respects the gauge and step-grid symmetries and conjugates exactly under reflection and 𝒞.

After fixing the scalar transition coefficient, ordinary

Lemma 123.4 (Transition Wick rule). Work in physical spaces on the compatible domain above, and define

```text
(123.12)         X = PR_{b}(R_{b}PR_{b})^{−1}R_{b},     L_{o} = XιS^{−1}b,     L_{u} = (1 − X^{†})ιS(1 − b).
```

For any ordered input CAR word acting before p_{P}, expand its image under 𝒯 over p_{b} by the following rule. Begin with the scalar λ_{tr} and use orthonormal particle and hole coordinates in 1 − b, b for the output. Pass all output coefficient bra tests from ⟨p_{b}| through 𝒯 by (123.7), then evaluate them in order between ⟨p_{R}| and p_{P} with normalized contractions

```text
(123.13)                   a^{†}(v)a(x) : x^{†}Xv,     a(x)a^{†}(v) : x^{†}(1 − X)v
```

with all other pairings zero or determined by linear combination. The result is the exterior exponential of the quadratic formed by output-output pairings, called the zero-input transferred graph, times the ordered partial-matching sum of opened and internally contracted input legs. For input excitation legs as in Section 120, the kernel from an output test to a fine input end is L_{o} for the hole type and L_{u} for the particle type. These are exact site presentations with projected output tensors.

The grouped value norms therefore satisfy the required estimate after a fixed increase of C_{J}, with a support exponent chosen sufficiently small after the box choices. Restore the other row terms from their arbitrarily small tails. Fixed-order link derivatives in this capped version retain their bounds chosen after L; no pre-L power estimate for those ordinary link derivatives is asserted. □

### 124. Reference fields for the unrestricted RG step

[October, p. 956](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=956)

The fermion projection and occupied-state section are defined on gauge fields satisfying a curvature cap, while the RG step integrates the noise over the full link group. We therefore need a measurable rule assigning a capped reference to every field, and a local comparison between two capped references that need not lie in the same sector. In both operations, the support includes every random or auxiliary choice used in evaluation.

An unrestricted field may exceed the reference threshold at any plaquette. We mark those plaquettes and modify the field only in neighborhoods of the marks. A law for the modifications lets the construction respect the symmetries without coupling disjoint clusters.

Lemma 124.1 (A capped reference for every gauge field). For any sufficiently small fixed ϵ_{F} > 0, there are a fixed large integer R_{F} and 0 < η_{F} < ϵ_{F} with the following property. Require every gauge period to be a multiple of a fixed multiple of R_{F}, with the minimum period sufficiently large after these choices. For arbitrary links U, mark every plaquette whose chord exceeds η_{F}. There is a Borel probability law for a field U_{F} satisfying cap ϵ_{F} and equal to U outside a neighborhood of radius CR_{F} around the marks.

At a fixed history age, different uses of the reference rule can produce different capped fields. The next result compares their occupied states by an even operator whose support follows the region where the references differ.

At a fixed finite period we may now integrate over the reference laws together with the normalized gauge kernel. The resulting equality passes the entire Fock-valued density, with its insertions, through one unrestricted RG step. The uniform local norm estimates needed for iteration come later.

Lemma 124.3 (Exact unnormalized RG step). Define the output density relative to Haar measure on V and its fill law on ϕ′ by

```text
(124.7)       𝒮′_{i−1}(V, ϕ′) = 𝔼 ∫ dU_{sl}𝔼_{Q,ϕ|U} [(∏_{b} c(β, κ)e^{−κβn_{b}^{2}/2}) 𝒯_{U^{ref},V_{F}} 𝒮_{i}(U, ϕ)] .
```

The predictor choices use (122.2), and 𝒯 may use any fixed admissible z. The outer expectation averages over the tree and copy choices of Section 122.1; dU_{sl} is normalized independent Haar measure on the non-tree links of that slice. The predictor and input fill are independent conditional on U, with the internal face or patch samples of each law kept together. The output fill law is conditional only on V . Then

```text
(124.8)             ∫ dV 𝔼_{ϕ′|V} [⟨p_{A′}|𝒮′_{i−1}(V, ϕ′)⟩] = ∫ dU 𝔼_{ϕ|U} [⟨p_{A}|𝒮_{i}(U, ϕ)⟩] .
```

The output retains any step covariance present in the input, including the transformed supports of insertions. Both identities are unnormalized, and the noise links range over the full group. They apply to the physical even insertions encoded on the right, without division by a vacuum expectation or an assumption of limiting positivity.

### 125. An unnormalized bound for one RG step

[October, p. 963](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=963)

The identity (124.7) integrates over unrestricted fine links and produces a density on every coarse field. On either lattice the curvature can exceed the small-field threshold. We need a bound on the full regular correction that also accounts for the regions selected by the actual coarse exceptional-site tests. A contraction suitable for arbitrarily many steps will require a further projection onto the kinetic term and further normalizations.

For a regular coefficient on support X, require a C^{k} function of its supported link arguments on neighborhoods of the local values that can arise from a full field satisfying 𝒢_{X}; coherent C^{k} germs suffice. At finite period, this set of local values is compact because it is the projection of a closed subset of the compact link space. The derivative estimates apply on that set, including its boundary. They require no uniform width or bounds on the surrounding neighborhoods. The final 𝒢_{X} predicate itself is not differentiated.

Choose A_{s} ≥ 1 and finite k, P, P_{1}, with P, P_{1} ≥ 0, before L. These orders may be enlarged by fixed margins for later estimates. Require gauge covariance of every weight and its auxiliary law, with complete site tensors retained, in particular for each regular term. The additional symmetries of Sections 119–124 may also be imposed. Individual tensor entries are used separately only for the absolute norm; their transformation law is that of the full tensor.

The expansion around small fields gives no perturbative control near a large plaquette or noise bond. Instead we divide the integral into sectors according to local cutoffs. Within each sector, the action itself must suppress each group of exceptional locations.

Use adjoint color transports in these comparison maps, with the copied field V̄ determined by those geometric choices for path comparisons between input and output, and V in output rows. Cross-scale rows join their indices at the chosen roots along the completed path in each signed-coordinate channel. On the tree slice, only gauge rotations at the roots are needed, extended constantly along each tree. The linearization uses the flat identities (121.12). Transports preserve the exponential absolute row and column bounds, including the constants fixed before L and the powers in the mixed row and column estimates. In particular, the L^{−2} bound is retained without an additional factor from the local expansion after L is fixed. Each local term records all operands and path supports used in its formula. Unless stated otherwise, the following comparison maps are truncated.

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

On the chart extension, the unmasked truncated rows admit ordinary Taylor estimates with bounded derivatives. The copy, plaquette and predictor operations remain in their analytic ranges, and the path kernels, affine operations and finite inverse-root polynomial have post-L bounds. The fixed-order estimates (125.28) retain margin along this interpolation by the flat gap. Use supremum norms for fields and exponential absolute sums for matrices. The higher-order residual in (125.32) is consequently bounded by C_{L}M^{q}t^{2}, also under the indicated normalized output derivatives. At first order, use the first-derivative Taylor remainder and one factor t from the variation; at higher orders, use the derivative bounds with a factor t per normalized variation. Only fixed powers of distance occur in the chart and anchor estimates. The axial gauge can remain fixed at the evaluation point, with both entries and perturbations rotated into the corresponding frames.

We can now bound the interactions left by the Gaussian substitution. The form of the bound depends on the distance from the exceptional locations. Call an elementary row remote when its anchor is farther than 100M from every such location. On sector and chart support, the remote short rows of the energy decomposition (125.13) use the unmasked quadratic branches of (125.2), with neither a flag nor clipping there. Make these replacements at fixed Σ, retaining the sector and chart factors themselves. Long action tails whose m selectors are based in these remote regions may likewise use m = 1. This uses only output masks determined by Σ and the fine-field assertions supplied by the local sector tests. Every long stencil retains its other arguments and tests.

Lemma 125.6 (Gaussian bounds for elementary interactions). At an elementary anchor o, define

```text
(125.33)                        Q_{o}(Z) =     ∑_{j: d(j,o)≤C_{L}R_{0}^{3}} e^{−σd(j,o)}|Z_{j}|^{2}
```

with a range containing every short Z dependency at that anchor and with σ > 0 sufficiently small after L. For type (1), each exponent term is bounded in value by C_{L}M^{q}p^{q}g for every Z. For type (2), the linear and quadratic coefficients are smaller than g^{l} for each required fixed l, in exponential row and column norms, with a supremum norm for the linear entries.

We separate the integrations of factors only after verifying that their complete dependency supports are disjoint. The connected expansion must therefore keep track of the gauge links, Gaussian variables, and auxiliary choices on which each local weight depends. At fixed sector Σ we start with the interaction containing 𝒮_{i} after the Gaussian substitution. We take the new base factor e^{−βS_{t′}^{cl}(V )} and the stated additions to v outside the Gaussian integral. All remaining factors are evaluated on the same field U of Section 125.4.

(1) Compulsory factors for exceptional groups. For each exceptional group, retain one compulsory factor containing all rows of (125.13) within 100M of its exceptional locations, with the subtractions (125.21). Include the first residual of (125.30) and all other short active Jacobian and determinant differences in the same range. Retain the compensation for every frozen-coordinate constant in (125.31). The compulsory masks are all sector masks for input plaquettes and noise bonds at anchors within 150M, and all inserted C_{e} factors through 200M. These buffers contain every preceding short operation, whose numerical range is o(M), with room for its chart protectors. Retain every output flag predicate needed by the group factor, including its termination decisions. None of these compulsory contributions is expanded. On intact sector and chart support, every actual fine flag is adjacent to an input exceptional location. Restrict incoming K_{α} selections in (125.4) to those whose tested sites D_{α} all lie near known exceptional locations, say within 10M. On each group factor, check coverage by the selected K_{α} through, say, 20M from its exceptional locations. Require the actual fine flags in that region to be covered exactly once, retaining the tests (125.5), the whole supports, and disjointness. With no exceptional locations, the empty selection suffices and requires no test. This restriction agrees exactly with the original expression on sector support and is imposed before any remote mask is expanded. Every selected K_{α} in an expanded term therefore meets at least one group factor, and the expanded expression requires no further global fine-flag test. For a group with s exceptional locations, its value so far is bounded by

```text
(125.37)                       exp[−c_{L}p^{2}s + C_{L}M^{q}(1 + log(1/g))s].
```

Lemmas 125.2 and 125.3, applied with the actual masks and chart factors, provide the retained energy per exceptional location. The constant squares in (125.30) are nonnegative in the action sign. The near Jacobians, short determinant terms, and frozen-coordinate compensations contribute the second term in the exponent. This bound uses shared predictor samples and retains all the masks just listed, with chart and sector closure available when a smooth cutoff is differentiated. It holds for every realization covered by those masks without requiring any remote sector mask that will later be expanded.

Lemma 125.6, write each exponential as one plus its difference from one. Do the same for every noncompulsory mask and chart factor, after assigning the duplicate chart protectors below. Those protectors are independent of the optional selections. Keep long action tails with their own selectors and expand them in exponential occurrences. Their kernels are summable with a bound C_{L}e^{−c_{L}R_{0}} per anchor, apart from fixed powers of g^{−1} or M. A product from an ℓ square contains at least one long truncation tail; its path length and kernel norm give this bound. Chord magnitudes are bounded on every link of the path, and the actual m selectors do not increase them. Long determinant tails use the absolute product estimates of Lemma 125.4. These bounds also hold for ordinary derivatives of every fixed order on smooth versions, with fixed additional powers allowed. If a selector m can still test arbitrary U, retain its actual Borel evaluation. This occurs in the group regions of operation (1); a remote m anchor uses the unmasked branch specified above. Every m′ evaluation on V retains the flag predicates required by the geometry. On unmarked V supports, use the unmasked comparisons.

A new fill-cluster query at either level, for example in the CAR comparison after (125.36), may need all data throughout that cluster. The entire cluster lies near one exceptional group: its first mark requiring the field change is within O(M) of an exceptional location, and subsequent neighboring-mark steps cannot cross between the corresponding groups. Joining that group factor therefore includes the full cluster dependency. An absence test retains the data needed for the same decision. These conventions apply equally to conditional-law data and to calls whose deterministic value is identified by (125.36).

The estimates for ordinary vertices use supports before separate group factors are added, already including all query and status halos. Every required group intersection is therefore counted with that group factor present in the list. Samples in the support are integrated jointly as actual operands; a separate group sum is not introduced for each draw. This also covers a local term of a kernel whose general definition requires a complete capped field. That field may be completed on the actual lattice with its other output flags retained; the local term has the same value because all its queries remain inside its support. Intersections caused by the estimating halos are retained in the expansion.

Lemma 125.7 (Factorization on the output representation). With these expansions, whose absolute justification is given below, integrate every complete component to an even exterior polynomial W_{P}(V, ϕ′). Retain all masks, kernels, order histories, and its final output-flag test. The label P records the group factors with their geometry and assigned terms, the ordinary factor lists, and every required attached kernel, eligibility and resulting intersection. Ordered-list labels may be used with their occurrence factorials and multiplicities. Components are nonempty; there is no weight for the empty component.

For each consultation, retain all cluster data and ancestors. Use independent choices on the base probability spaces and local conditional integrations over their realized parents. An ordered integral assigned to a group factor retains its complete parameter set and simplex volume; separate such integrals may still use separate variables. Unused draws that do not influence any consulted value can be integrated out in reverse construction order, each with mass one. The remaining laws of disjoint components are therefore products.

All input and noise exceptional locations have been declared: another one, even in an untouched outer region, would require its own compulsory factor. An exceptional location in one component cannot lie inside another component’s termination test, because their supports would intersect. Nor can a chain of outside exceptional locations attach to an included group: its first outside step would violate the same termination test. These geometry checks use Σ, while every interior or output mask retained as a numerical factor uses the actual component fields.

Covariance of the component weights. Every kernel term, including its auxiliary-law history, uses the gauge action on complete fibers and the other applicable symmetries, with transformed supports and the antilinear rule for antiunitary symmetries. For exterior products, keep full tensors at grouped site indices rather than separately removing alphabet coincidences in an operation that must commute with symmetry. More explicitly, decompose tensor products of the operation (3) input blocks by their occupied site and slot counts before taking the fully antisymmetric tensors. For overlapping CAR products, majorize the Majorana lists in the estimates while retaining the resulting exterior tensors of distinct Majorana labels. Their reduction is equivariant under the Majorana metric, for example by alternating embedding after reduction. These operations preserve the actual block supports and covariance within the fibers.

To sum the connected expansion uniformly, we must bound every component containing a fixed site, with its exterior-degree weight and all the conditions on its fields. The same estimates must allow differentiation of the regular output. Fix the exponential rates for support in output boxes, with finite margins, before choosing L. Then take L sufficiently large. The bounds in fixed site units for kernels and paths may use rates chosen after L.

Lemma 125.8 (Component bounds). Call a component P forced if its prescribed set of exceptional output sites D_{P} is nonempty. Every forced component contains a compulsory group factor. Such a factor also gives the suppression in item (1) when D_{P} is empty. Use the input representation and all the one-step hypotheses of Proposition 125.1, including (125.8). For the site hit sums in (125.39), use the output generator weight h′ and the marker weights of (125.4). Before choosing L, fix the desired positive output rate A_{out} and an intermediate rate A_{0} > A_{out} + 1, with enough room to absorb the support-size polynomials from changes of anchor and the prescribed derivatives. Choose L sufficiently large for these rates and then u sufficiently small. The following bounds hold.

First apply the preceding joint-integral bounds, then use exponential list weights for every vertex, including distinct labels summed over orders. Interleave independent lists with their ordinary factorials; compulsory group factors may use the same convention because their labels are distinct.

A derivative inside a long kernel uses its length reserve, its determinant-chunk bound, or the corresponding local derivative estimate. Those polynomial losses fit the stated margins. A derivative on the old coefficient E itself uses its input norm and requires no additional path reserve on that E. Derivatives of selected smooth protectors use their cutoff closures, retaining the exceptional-group energy or Gaussian witness bounds.

For complete capped fields, use the fill prescription at the perturbed links to obtain V_{F} completions. They leave every required V_{F} evaluation of this unmarked term equal to its actual-link evaluation. The proof of (125.36) still applies away from the exceptional locations with the enlarged bounds, because fill marks at the fixed thresholds can occur only in the original completion’s flag neighborhoods. Construct incoming completions with the actual clipping formulas, holding the true U at protected Borel calls and retaining every input fill-cluster query. These constructions require no bound on the Gaussian variables, so the fill and hybrid caps remain available with margin.

The component bound permits us to exponentiate contributions with no output flags. Components that meet an actual exceptional site must remain in the sum, so the exponent also needs a correction wherever its regular clusters overlap those components. Conclusion of the proof of Proposition 125.1. Take the hard-core logarithm of the gas of components without output flags in (125.39), retaining its regular masks and the exterior and marker algebra. The even integrated weights commute, so the signed intersection-graph formula (12.14) applies to these weights with their full supports. Use its tree bound as in Proposition 120.3, now with the component bounds of Lemma 125.8 at the rates and derivative orders of (125.6). A product of masks is the good-field predicate on their union. Differentiate the coefficients on that masked domain by the ordinary product rule, without differentiating the masks.

Corollary 125.9 (Suppression at the actual coarse curvature). Under the hypotheses of Proposition 125.1, strengthen the output norm ‖K′‖_{i−1}^{hit} in (125.6) as follows. For each monomial of a forced label α multiply the modulus of its coefficient at V by exp[a_{L}(p′)^{2}H_{t′}(V, D_{α})] before taking the supremum. For some a_{L}, c_{L} > 0 the strengthened norm is at most exp(−c_{L}p^{2}). The same assertion, with possibly smaller constants, holds through the subsequent changes of representation in Lemma 125.10 that leave the threshold t′ fixed.

Lemma 125.10 (Attachments and continuity conventions). Use an output representation with the support rules of (125.4), its actual masks, and a forced bound of type (125.9). Suppose regular kernels are reexpressed so that the old exponent minus the new one, including changes of v and the base, is a sum of terms with the same flag-dependency rules, each requiring an actual flag on its support. The two regular calculations thus agree wherever those difference terms are absent. Assume that the additional terms have absolute formal-exterior site hit bound C_{L}M^{q}p^{q}g^{c} with c > 0, finite reserves in the support rates, and u sufficiently small. Then the density with all its indicators has the new regular representation and the same type of forced coefficients and bounds, allowing a finite loss of rate and a decrease of c_{L} > 0.

### 126. Taylor coefficients without indicators

[October, p. 996](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=996)

For the deterministic part of the regular data, we compute Taylor coefficients in the coarse links using the stationary fine field. The calculation also uses the Hessian in Haar tangent coordinates and the phase-fixed Fock transfer with its input graph. The output includes a Slater graph with two open ends. Here we omit the support indicators. The integrated-step estimate below justifies this Taylor replacement with the actual indicators restored.

Proposition 126.2 (Iteration of the unmasked Taylor coefficients). Use the preceding construction and choices, retaining all its symmetries in the kernels. Take L sufficiently large, and then make the required post-L choices with margins for these constructions. Use the input bounds chosen for

Proposition 122.3. There are exponential rates and finite bounds for Q_{curv}, ℱ_{1}, ℱ_{2} such that data satisfying these bounds give the terms (2)–(3) again in the form (126.2), with the same bounds, together with a real kinetic shift α_{i} satisfying |α_{i}| ≤ C_{L}. The shift means α_{i}S_{0}^{base} on output in the action sign, with the comparison taken in degree two. In (3), the output site kernel agrees with the projected kernel through degree two as a site tensor on both ambient ends, before evaluation. All these matches are for the Taylor coefficients formed on the cover; for the scalar in (2), the match is in degree two, not at the constant term. They are uniform in history age, including the stated first-step dilation exception for the zero initial data specified above.

For local phase logarithms, use the actual property of their averages on the specified short buffers that fit in the torus. Every short stencil and shifted offset there uses the corresponding cover rule; any change has the same exponential relative bound. This proves the finite-period error estimate. It also proves the gauge identities for the prescribed translation kernels, including momentum closure at each leading unmatched order. Indeed test on periods where the projective comparisons already hold, send the periods to infinity through the required multiples, and let the Fourier variables approach the stated momenta. The same argument gives the symmetry laws.

Lemma 126.1 to lift the coefficient to a curvature tensor.

Proposition 121.4 gives H̃′(0) = 1, subtract the stated kinetic term. The curvature template then realizes exactly the remaining quadratic coefficient, apart from the finite-period errors.

### 127. Inheritance of the regular remainder

[October, p. 1001](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1001)

Proposition 125.1 bounds one step, but iteration requires an estimate that decreases the remainder carried in from the preceding scale. We separate this inherited contribution from the deterministic

Normalization of the remainder. Take k ≥ 6, endpoint power P ≥ 4 in Section 125.1, and P_{1} ≥ 2 in (125.7). The contraction estimate requires common input gauge and spin units, translation symmetry by sites, and all stated symmetries including flavor. Use cubic tori for the cancellations. All position configurations used in short comparisons through distance C_{L}M for the fixed post-L choices must fit with lift margin under the period conditions of Proposition 125.1, increasing constants when needed. Impose the following tests on E^{r}. • A scalar label with cover size s = d_{M}(X) ≤ s_{∗} = L^{1/3} has zero value at identity links and zero Hessian on every pair of affine link arguments on its short lift. • Sum at identity the two-ended coefficients of E^{r} with s ≤ s_{∗}. Lemma 117.1 permits only particle-hole ends within the same species. With lifted positions for the spin signs, these translation rules define a finite-range translation kernel with symbol C_{r}(k) in graph order. Require w(E^{r}) = 0, where the real vector w is defined by

```text
(127.2)              (1 − P_{a}^{0}(k))[C_{r}(k) − w(E^{r})A]P_{a}^{0}(k) = O(|k|^{2})  (k → 0).
```

Use w_{j} on its corresponding species.

Proposition 127.1 (Inherited contraction). Under these assumptions, compare the regular output logarithm in Proposition 125.1 for the full E with the logarithm obtained by retaining only E^{d}, making no other change. Their difference has a representation in the analogous output norms bounded by

```text
(127.4)                                (C_{J}/L + o_{u→0}(1))δ_{r}.
```

Here u tends to zero at fixed L, uniformly in the allowed history, period and coupling ratios. Any stated fixed output-rate requirement is permitted in the preceding order of quantifiers; A_{r} need only be fixed before u is taken small. When a comparison changes an indicator domain, retain the forced correction of Lemma 125.10 in the actual step, with the bound of type (125.9). No output extraction is performed in this proposition.

In the fine gauge above, the endpoint change is a joint rotation at the anchor. Its positive derivatives have the bound C_{L}M^{q}t, and the flat coefficient is invariant under that joint rotation. The trivializing paths have the same derivative control in the scaled coefficient norm. The coefficient’s derivative at identity on a constant potential vanishes by a site gauge equal to identity at the anchor. Thus at orders zero and one, use (127.7) and first-order Taylor expansion with its second-order remainder. At two or more output derivatives, the first sensitivities give the same or stronger L^{−2} bound. Noise and path changes give the same post-L vanishing terms. The profiles and Gaussian estimates may use fixed gauges or their orthogonal adjoint rotations. After restoring the transports, the two open-leg bounds give (127.4) for this difference.

### 128. Recovery of deterministic terms from the integrals

[October, p. 1008](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1008)

Proposition 127.1 controls the propagated fine-lattice remainder. Even with that remainder set to zero, integration produces new regular terms. We must identify their low coefficients with the deterministic kernels and kinetic shift already calculated, and bound what remains.

Proposition 128.1 (Generated remainder). In Proposition 125.1, take the unmarked input E = E^{d} from (126.2), with its translation kernels on the prescribed lifts, full path supports and exponential bounds, and all hypotheses of Proposition 126.2. Include the stated bare-step convention. Use z = 0 and the norms and degree conventions of Section 127. Long and winding terms retain their paths in their supports.

The leading scalar of the exterior coefficient is nonzero on the germ by the reference-comparison and graph-compression gaps. Its logarithm therefore has the displayed expansion with the prescribed phase branch. This saddle estimate is not assigned to integration outside the chosen neighborhood. It is used only for finite-dimensional identities among Taylor coefficients.

With these exact inverse operators, the linear and quadratic fluctuation terms at the end of (125.30) vanish identically. The energy decomposition with the unmasked output base removed therefore gives the same action and determinant logarithm. The gauge Jacobian keeps the actual J(a_{e}) factors in those charts. Only one or two occurrences contribute at the tested orders, because the uncut elementary terms begin at the exact degrees stated above; the grouped energy rows are used for those starting degrees. This refers to polynomial coefficients in λ followed by Gaussian integration, not to a pointwise estimate outside the saddle cutoff.

Proposition 126.2, summing the terms removes the dependence on tree choice, including in the Fock phases and graph transfers. Individual coefficients at the origin can still depend on the tags. The saddle cutoff used for (128.4) may also depend on them, but its chart boundary cannot affect these coefficients.

For roots within the short detection distance C_{L}M, sum the per-root estimate with its polynomial placement count. More distant short stencils do not query the tag. In the uncut first coefficient at those roots, a tag change has exponential decay in the distance. It changes initial tree and slice entries at a fixed post-L local bound with their path distances. Telescoping products, Hessian inverses and other inverse kernels retains exponential factors at the changed entries and on both sides. For powers use the power-series estimate and the same inactive extensions. The phase and spin bounds retain their actual supported dependence and hence the same distance factor. The affine tree-slice formulas have individual per-root terms for this estimate, although their changes cancel in the total.

These jets have output-site translation symmetry after the tags are averaged. At the first and startup steps, the actual data may have only the enlarged-grid symmetry, but the E^{d} calculation on the terms with no exceptional locations still uses the translation system, with the offset-averaged reference phases. The same comparison therefore applies. For rectangular periods, the short stencils of range C_{L}M fit in their lift boxes and have the same kernels as on larger cubes. All geometry, input-block formation, ordering and frame paths stay inside those boxes. Their tag and other integration laws agree, and the truncations use only the eligible local comparisons. The full-period calculation supplies an error bound; it never inserts a finite-torus coefficient into a short stencil.

### 129. Cumulative kinetic shifts

[October, p. 1016](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1016)

Tuning the bare coupling involves a sum of kinetic shifts, one from each step. A bounded error at each step could accumulate in that sum. We instead express the deterministic correction beyond the logarithm as a difference of regulated endpoint terms. Intermediate endpoints then cancel, even though the determinant coefficient of an individual step need not be universal. Use the deterministic data of Proposition 126.2, with z = 0 in the Fock map and all its actual scalar conventions. The conjugation laws there imply that only the real part contributes to the kinetic coefficient. Keep the gauge dilation n, which may be 2L on the first step, distinct from the spin dilation l = L. In every stationary calculation below, use the analytic predictor branch at the germ.

Proposition 129.1 (Endpoint-comparison formula). For the deterministic data, there are endpoint numbers, bounded uniformly by C_{L}, denoted e_{i}^{g}, e_{i}^{f} and defined by (129.6). Write primes for the analogous numbers of the output data. Then

```text
(129.1)                α_{i} = −(11C_{A})/(24π^{2}) log n + (2C_{R})/(24π^{2}) log l + e_{i}^{g} − e′^{g} + e_{i}^{f} − e′^{f}.
```

Here C_{A}, C_{R} are the constants in (117.1). On any long interval of the deterministic sequence, the discrepancy from the two logarithmic terms therefore sums to a bounded endpoint difference. Use fixed choices satisfying Propositions 122.3 and 126.2. This statement requires no assertion about stopping volumes or about corrections to α_{i} from the other regular terms of the trajectory.

These statements are identities of formal Taylor coefficients of translation kernels with all moments finite; they do not require globally small logarithmic link coordinates. For example, factor the left-tangent derivatives of each transported action kernel and apply gauge identities on its required paths at the magnetic connection. At a fixed link, the path entries through the required orders sum absolutely on the cover, with polynomial distance factors allowed. Translation by h compares them through site gauges in the torus generated by T, or its closure, so the derivatives agree. Inversion reverses the bond and gives the negative adjoint transport of a left tangent to the other endpoint.

The real transfer-log identities below may first be proved for total traces on finite-period origin germs. The exponential bounds of Proposition 126.2 then pass them to cover Hessian-kernel tests, where the preceding per-cell magnetic comparison applies. Individual densities may be diagonal traces of the gapped logarithms, adjoining complements for compressed pivots with varying unitary projections. They retain per-cell gauge covariance by conjugation of site blocks even when the identity between logarithmic formulas used a total trace. No magnetic-flux determinant estimate on a fixed finite torus is invoked, and no integrated density is bounded by a logarithmic modulus.

Proposition 126.2, which gives the stated comparison with s_{C′}. The following mass limit is taken only after this passage to the cover.

### 130. Closing the RG iteration

[October, p. 1024](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1024)

For iteration we must return the unmarked density (125.4) to the bounds (125.8) and (127.1) and to the two normalization conditions of Section 127. This requires normalizing the fermion fields in the output representation and applying the coupling shift to the entire clipped gauge action. Both operations use regular terms evaluated with their actual indicators. To choose the bare coupling by continuity, we combine the deterministic shift of Proposition 129.1 with bounds on all remaining contributions. Propositions 131.1 and 131.2 will use the resulting coupling ranges and estimates.

Proposition 130.1 (Normalization of the fermion fields and gauge coupling). Under the hypotheses of Proposition 127.1, use its norm and domains and define the bound

```text
(130.1)                      Δ_{r} = (C_{J}/L + o_{u→0}(1))δ_{r} + C_{L}M^{q}h^{4}u^{2}
```

from that proposition and (128.1), with the stated majorant reserves. The step can choose the fermion rescaling z of (123.5) with |z| ≤ C_{J}Δ_{r}/h′^{2}, and the inverse gauge coupling

```text
(130.2)                       β′ = β + α_{i} + a_{r},     |a_{r}| ≤ C_{J}t′^{−2}Δ_{r}.
```

The output has a representation satisfying the same regular normalization tests and (126.2) with this β′. Its forced terms obey a bound of the form (125.9), with β′ > 0, and its regular remainder satisfies

```text
(130.3)                   ‖E′^{r}‖_{i−1} ≤ (C_{J}/L + o_{u→0}(1))δ_{r} + C_{L}M^{q}h^{4}u^{2}
```

after changing the constants if needed. These choices admit continuous versions as in Lemma 125.10 on closed trial ranges at finite period, keeping the geometric rules, thresholds, and norm envelopes fixed. Here δ_{r} may be the bound for the trial in the uniform-supremum convention. All smallness statements use the fixed powers of (127.1), followed by sufficiently small u, uniformly in history age and in the admitted periods.

The family of cutoff integrals must use geometric sizes and field thresholds fixed independently of the continuous trial in the bare coupling. We therefore set the comparison parameters u_{i}, M_{i}, p_{i}, t_{i}, R_{0} by (130.5) and (125.1), reading R_{0} at the scale where it is used, and choose β̄ sufficiently large after the fixed choices below. The startup estimates assume that the actual β lies in the ranges specified at (130.5); the later trial argument ensures this. The comparison values in (130.5) do not themselves fix the bare β.

A used fill outcome includes its complete declared cluster, with mark and absence tests and all queries. Because t < η_{F}, a fill mark is surrounded by flags and its fill cluster belongs to one such flag group. Hence the support of the resulting connected component contains all these reads. Require its intersection with the actual flag set to be exactly the declared intersection: an additional flag on this support would require another compulsory factor. The predicates and then the factor values are evaluated on these supports using the stated Borel conventions.

Using the same parameters on other periods. For a rectangle stopped at index j, require all stipulated divisibilities, including those at j, and

```text
(130.7)                                  n_{min,j} ≥ C_{L}^{per}M_{j}
```

in native gauge units, with a sufficiently large constant. This minimum-period condition implies the size requirements at every finer index with growing margins. Tune on a reference cube satisfying it at index zero. The same bare parameters, fermion rescalings, and gauge-coupling resets can then be used through index j on these rectangles, with the same remainder bounds. The extracted vacuum scalar per cell at j differs from the common prescription by at most C_{L}e^{−c_{L}n_{min,j}}, comparing each period with that prescription using its own n_{min,j}.

### 131. Bounds for the partition function at the stopping scale

[October, p. 1034](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1034)

The weight is complex, so an upper bound on the inserted integral alone cannot control a normalized correlation. We first obtain a lower bound on reference cubes. Microscopic reflection positivity then extends the less precise pressure bounds needed on rectangles. Both arguments use the stopped representation of the same density, with its actual cap data, projection length, and scalar convention. Write 𝒱 for the number of gauge sites at the stopping scale and v_{c} = v/𝒱 for the scalar extracted per site. We impose (130.7) and keep the mesh conventions. In particular, a bare cube of gauge side n has spin side n/2.

Proposition 131.1 provides the initial lower bound for Proposition 131.2. Near a flat field, we use a fixed chart determined by the centralizer of its holonomies, with the high-mode exclusions held fixed in that chart. The high-mode determinants and the low-mode curvature estimate (131.4) compare the gauge integral with an identity region using only powers of n and logarithms. On the spin side, we follow the phase of the physical section to toral flat fields and bound inserted overlaps without dividing by the uninserted overlap, so the argument remains valid at its zeros. This gives a lower bound for the partition function with its original complex fermion weight. The resulting pressure bounds are used in (134.5) and (136.10).

The site-gauge volume is vol(G)^{𝒱} divided by the volume of constant H_{Q} embedded with tangent scale √𝒱, which adds only powers of n. Normalized Haar measure on the links contributes vol(G)^{−4𝒱}. For upper bounds, count preimages in all the charts. The differential has full rank throughout (131.7), since n^{q}η is small, so the area formula applies. Equivalently, partition the parameter domain measurably into countably many injective coordinate patches and count each preimage once. This requires no global gauge slice.

This identity-chart region is injective after the associated-bundle quotient. If two nearby slice fields are gauge related, path comparison places the site gauge within Cnη_{0} of a constant. Remove that constant so that its site logarithms θ have mean zero, for example by minimizing the sum of squared distances in their small common ball.

Proposition 131.2 (Pressure bounds on arbitrary stopping rectangles). Use the same tuned parameters on every admitted rectangle, subject to (130.7) and the grid requirements. Let v_{c}^{∗} be the common extracted scalar per site at index i supplied by the period comparison, and set

```text
γ_{c} = v_{c}^{∗} + 3d_{G} log u_{i}.
```

Then

```text
(131.16)                 exp[(γ_{c} − C_{L})𝒱︁ ] ≤ Z ≤ Z_{abs} ≤ exp[(γ_{c} + C_{L})𝒱︁ ]
```

where Z_{abs} is the following absolute comparator. Keep the positive stopping-scale base e^{v−βS_{t}^{cl}(U)}, with the real convention for v, and use the absolute h_{i}-weighted coefficient norms in every E and K evaluation. The exponential and the products over allowed selections may be expanded with these bounds. Evaluate CAR letters and reference wedges at unit cost, and integrate absolutely against the fill laws of total mass one and the stopping Haar measure. The constants have the choices and uniformities of the cube bound, now on all admitted rectangles without a polynomial upper bound on their side lengths in M.

### 132. Markers and finite local coordinates

[October, p. 1041](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1041)

To follow one local operator through blocking, we attach a marker to it and test its regular coefficient on finite jets with ordinary-spin and gauge slots. By a column we mean the resulting finite coordinates, including the unit, together with the lists of regular and forced remainders. At a fixed reference level we will prescribe the coordinates of a column originating at an arbitrarily fine cutoff. This requires two bounds on each transfer, one for the error in the coordinates and one for contraction of the zeroth-order remainder. Proposition 132.2 supplies them for (134.1) and Lemma 134.1.

Lemma 118.2, these identity-germ kernels have exponential path bounds. They use the translation kernels of P_{N−i}(U) on the cover, including (118.3) at the bare level. Their bounds for this test are fixed before L. Use Lemma 123.1, path insertion in the position kernels, and the near-projection calculus at identity, in native input units, including the fixed factor of two on the mixed step. Do not truncate the projector germ test. Read the old support with its lifted tensor values, which remove precisely the periodic spin signs.

For F_{X} under (132.4), only its finite-box lift is tested. Its gauge covariance covers arbitrary gauge variations in that chart: near-identity data on the queried box, including its endpoint arguments, fit in the period within the mask neighborhoods. The tensor transformation rules therefore join the gauge identities of F_{X} and the test projections. No jet map is used on a longer label. Require every regular remainder term in (132.2) to satisfy

```text
(132.5)                         𝒥_{o}(F_{X}) = 0  when (132.4) holds.
```

Lemma 132.1 (Jet map and stencil representatives). On these domains, |𝒥_{o}(F_{X})|_{t,h} ≤ C_{J}|F_{X}|_{o,k;h} in the regular norm (125.6). For each non-unit basis coordinate there is a stencil f_{α} whose jet is that basis vector. It uses slot generators on a fixed support Y containing o, with only the minus and plus initial spin indices in their respective slot conventions, and has regular norm at most C_{J}t^{l_{α}}h^{b_{α}}. The link stencils may be globally smooth, with all stated fixed derivatives on the whole group bounded by the same expression without t^{l_{α}}. The construction may be equivariant under the stated lattice symmetries acting on stencil systems and marked sites.

Lemma 132.1 gives fixed-factor regular bounds for these operations. The new remainder support may exceed (132.4), in which case no jet test is required on it. Fix the labelled-sum rules for these coordinate contributions and for all step operations across different columns, so the transfer and its data comparisons are linear in the coordinates and lists.

Matching a field at a reference level requires us to distinguish the motion of its finite coordinates from growth of the surrounding remainder. In the exact step the leading coordinate map comes from one regular occurrence of the marked insertion. We isolate this contribution and bound the rest in the coordinate error and the remainder norm.

Proposition 125.1 and Lemma 125.10 with the actual z chosen by the unmarked construction. Only the unmarked terms undergo the kinetic, wave and scalar arrangements of Proposition 130.1 or startup. Those arrangements retain all indicator corrections in the entire marked formula, with the same forced-list majorants at suitable radii.

The short lifts have margin, so the periodized spin tensors retain their fixed per-leg lift signs. Only the actual finite-hull output label enters the next normalization. When a leading free-kernel estimate uses the full Gaussian integral, omitted profiles retain their witness error.

### 133. Exact marked systems on the trajectory

[October, p. 1051](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1051)

The coefficients for single insertions do not determine a product after blocking. A connected contribution can depend on several markers, even when their placements remain separated. We therefore control the joint coefficients and show that all markers can be introduced simultaneously by physical operators in the same bare state. Use the commuting markers of (132.2) with a finite index set; their number need not be bounded by D. The markers may have different maximum engineering weights from a fixed finite set, with D denoting the largest. The forbidden subproducts allowed in (125.4) may also be imposed.

Proposition 133.1 (Marked product step). Assume bounded placement multiplicity at each site, with the bound included in the constants, and separation

```text
(133.2)                                 d(o′_{s}, o′_{s′}) ≥ cM_{i−1}^{2}
```

for distinct simultaneous markers, meaning any pair permitted in one marker monomial, with fixed c > 0. Assume N_{i,s}/N_{i−1,s} ≤ C_{L}u_{i}^{−Q} for a fixed Q, and choose B_{∗} sufficiently large and fixed, including for initialization. If the input mixed norm is at most u_{i}^{3}, the step retains the marked representation with each singleton normalized as in Proposition 132.2, and its output mixed norm is at most u_{i−1}^{3}. Use the output radii ρ_{i−1,s} under the stated envelope condition, with envelopes that also bound the actual singleton outputs. The estimate is uniform for systems satisfying these conditions, with L sufficiently large and u sufficiently small as in the preceding estimates.

Lemma 125.10 therefore preserves the entire marked list; its singleton restrictions are exactly those of Proposition 132.2. For the resulting mixed coefficients at ρ_{s}^{∗}, the available bounds include cover reserves. Even a bound C_{L}(M_{i}p_{i})^{q} with the same divisor convention is sufficient for the next step.

This proves the output mixed-norm bound. All marker exclusions are imposed before the absolute series is bounded. No packing condition is therefore needed for pairs forbidden from occurring together, beyond the stipulated multiplicity at sites. □

### 134. Normalizing fields and bounding separated correlations

[October, p. 1055](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1055)

The field labels must have the same meaning across cutoffs and in products of different lengths. We first match each lattice insertion at the reference scale, then use reflected arrays to bound the resulting normalized correlations uniformly in volume.

The same finite-dimensional argument also gives reference coordinates for a permitted placement and its particular step ancestry, using the corresponding bare stencils, anchors, and derivative orders. The argument identifies this column with the literal translate of the origin-tuned column when that translation is a symmetry of the same hierarchy. The non-reference ancestors used later in Section 144 therefore require their own justification.

Dividing by the partition function leaves an exponential volume factor at the stopping scale. Reflection positivity allows us to apply this bound to an array of copies and then take a root per cell. The volume in the exponent is thereby divided by the number of cells. To keep the copies separated throughout marker propagation we stop at an index j finer than the separation index m, chosen so that j − m = o(m) and (a_{m}/a_{j})^{4} = o(m).

At each admitted fixed cubic physical period, smear the canonical-field words in (134.9) on the literal grid b_{N}ℤ^{4}, with the period identifications and a counting factor b_{N}^{4} per insertion. Use smooth tests supported in compact subsets away from all coincidence diagonals.

Translations are inherited from the literal grid symmetries, using the separated bound to pass shifted tests to the limit. The words are permutation-symmetric because all fields are even, and the marked-system orthogonal-axis symmetries are retained.

Reflection positivity holds for separated tests in every coordinate direction. Approximate the reflection plane by permitted grid planes, and first use Gram products whose compact supports stay strictly away from the plane and whose fields are separated within each half-word. The same bound controls the shifts to the actual reflected test positions. Positivity of every such Gram matrix passes to both the fixed-period continuum limit and the subsequent infinite-volume limit.

### 135. Field coordinates for the short-distance comparison

[October, p. 1059](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1059)

At each observation scale we take linear combinations of the lattice fields normalized at the reference scale of Section 134. We evaluate their products with the same regulator and partition function used to construct the separated correlations. Free Wick contractions enter through a polynomial approximation on a smaller small-field domain. The configurations outside that domain remain in the exact integral and are estimated with the exceptional terms. When a polynomial subtraction is made in a tile calculation, the same subtraction must be included in the physical product.

In the free calculation we will need both the fluctuations removed at a blocking step and the covariance that passes to the coarse field. The curvature and spin contractions have different projections and ordering conventions.

Lemma 135.1 (Conditioned kernels). For a step whose fine level is i, the free covariances decompose exactly as

```text
C_{g,i} = C_{g}^{step} + N_{1}C_{g,i−1}N_{1}^{∗},
(135.5)                            C_{f,i} = C_{f}^{step} + N_{f}C_{f,i−1}N_{f}^{∗},
```

in two-leg notation, with the actual transpose or conjugation on the spin legs. The gauge step covariance is the conditional covariance of the high linear Gaussian in tree gauge, with the mean map of (121.7). The spin step uses the contractions and openings of (123.12) and (123.13) at z = 0 and identity links. The step covariances have post-L exponential kernel bounds with their actual torus supports, and each entry is bounded by C_{J}.

The comparison basis is chosen through the polynomial coefficients of the physical fields at the probing scale. A smaller good-field domain makes the Taylor approximation accurate enough. To implement that restriction in the coupled integral, we transfer every term lost from the old domain to a term supported on an actual flag.

Proposition 135.3 (Weak coordinates). At level k, remove the encoding factor a_{k}^{D} from the singleton column of a normalized lattice field, using its own maximum engineering weight when necessary. Thus use c^{phys} = a_{k}^{−D}c_{k} and the corresponding remainder bounds. The following calibration is linear for every such column and retains the cone and norm convention of (134.1).

Wick conversion. The weighted jet test with the actual projected gauge and spin arguments gives exactly c^{phys} on the retained original terms, because every readable remainder here has zero jet. No degree above the retained orders contributes to this test. At its leading Lie count, each curvature slot is the linear continuum curl integrated over the indicated cell. Every additional Lie entry carries an extra factor t_{k} in the jet weight.

Lemma 135.4 (Redistribution at the smaller good-field threshold). Take the joint array of all placements and copies after it has reached level k. Set

```text
(135.15)                                  ρ_{s}^{cmp} = p^{−E_{∗}},
```

for every probe, where E_{∗} > 30 + max_{s} E_{s} with any additional fixed reserves. The exact marked density can be represented at threshold t̂_{k} with the same fill and reference conventions, using value and support weights at 𝔐_{k} instead of M_{k}. The unmarked regular terms have weighted norm bounded by g^{1−o(1)}. The forced terms, including marked terms at these radii, have bounds exp(−c_{L}ψ_{k}^{2}). Use generator weight H_{w} and allow one divisor exp(−ψ_{k}^{1/8}) per marked forced term.

### 136. Weak polynomial bounds on the actual regulator

[October, p. 1067](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1067)

The field calibration fixes the local polynomials to be compared with free contractions. To turn that comparison into a correlation estimate we need bounds through the stopping scale, with the original partition function in the denominator.

Start with the exact representation in Lemma 135.4, with its masks and comparison radii. We propagate it through J_{2}, measuring the volume bound against the same physical denominator. The full weighted norm of the marked terms must grow by at most a bounded factor under each step with the new threshold and support weights. Inside each tile we also need an error that stays small when the marker radii increase.

Lemma 136.1 (Propagation of the weighted marker norm). On this interval, the representation with the smaller good-field threshold may use the unmarked bound g^{1−o(1)} in the regular value norm, with the cover convention 𝔐_{i} at each step. Use the actual trajectory parameters β_{i}, z and its scalar extractions, retaining the same v on output. Forced marked terms may keep the group factor exp(−c_{L}ψ_{i−1}^{2}) with one marked divisor as in Lemma 135.4.

The scalar constants retain the trajectory normalization. Extract the same explicit flat determinant, Haar-Gaussian and transfer constants at those parameters; changed truncations or masks retain their term bounds. The R_{0,i} cuts may remain at their original sizes, since neither the actual step law nor the fixed fill cap thresholds use the modified good-field thresholds. The explicit terms of (125.40) have the same flat normalization. After those extractions, further trajectory subtraction of the flat-vacuum value is bounded by g^{1−o(1)} per root, using the regular estimates. Keep that subtraction, count its values in the regular bound, and retain every mask change in the forced family. The resulting bound is still g^{1−o(1)} over the interval. Thus the estimate with the smaller good-field threshold uses the trajectory’s unchanged extracted vacuum scalar in the integral bounds.

Within one tile we can collect the polynomial contributions from all of its probes in a single logarithm. Its coefficients retain the connected free contractions. They will be compared with the regular coefficients obtained by integrating the coupled density.

Proposition 136.2 (One-tile remainder). For j ≤ J_{1}, the exact regular marked logarithm can be represented with the tile polynomials W_{j,T} as transported tensors on the actual links and slot fields, with indicators for the smaller good-field threshold. Upon restricting markers to one tile, the remaining regular terms have total cost at the radii (135.15) and the new cover norms bounded by

```text
(136.3)                                 C_{J}^{C′_{∗}J_{2}}(p^{−T_{∗}} + g^{c}),
```

for some c > 0. Each polynomial may use one common hull for its label set T, of radius C_{Q}𝔐_{k−j} about one marker anchor, with C_{Q} fixed before L. The multi-tile bounds at (135.15) and the stronger forced estimates hold simultaneously.

At j = J_{1} all ancestors of a tile fit in one region Q_{t} of radius of order C_{Q}𝔐. For type A, their initial diameter before projection was O(r_{k}). We may therefore align the indicators on this common region once more. Use the continuum Wick-normal alphabet with covariances c_{g}, c_{f} from (135.7), evaluating radial-gauge slots on linear closed curvature jets.

### 137. Short-distance correlations and independent local fields

[October, p. 1074](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1074)

The replica bounds (136.10) concern the actual lattice operators. The type A calculation, however, puts them on the observation lattice, whereas the continuum test sums use the finer microscopic grid. We must move the insertions between these grids before comparing the resulting distributions with free fields.

The transfer operator is Hermitian but may have negative eigenvalues. Its sign in a spectral power therefore depends on the parity of the lattice gap. Keeping the parity of every intervening gap fixed allows us to interpolate the translation and suffices to move an insertion onto the observation lattice.

After this interpolation the comparison applies to smeared, separated insertions in the continuum limit. An invertible block of the free reflected correlation matrix will remain invertible for sufficiently accurate comparison. It thus gives a lower bound on the dimension of the interacting field space.

Proposition 137.2 (Short-distance comparison before vacuum selection). Keep the fields chosen by (135.13), and take further common subsequences for their reference vectors at every fixed k as needed. At each admitted period, and then in the infinite-volume hierarchy, these limits give observation bases on the same local field labels before quotienting by null fields.

Every nonzero Wick class therefore has a nonzero creation function on an open set of momenta, while the unit has its vacuum component. The reflected point tests converge at strict time separation. Smoothing the point and its reflection within separated supports preserves the rank of this finite

At finite cutoff, this argument used the exact unnormalized measure and RG identities, without imposing further field equations on the correlations. The next step constructs equation relations in the interacting hierarchy; these will give the matching upper rank bound and prepare the stress-exchange test.

### 138. Exact equations and the number of local fields

[October, p. 1078](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1078)

Fix a finite system of local fields from Section 134, possibly including several integer upper bounds on engineering weight. Use its separated distributions first at each admitted fixed period and then in infinite volume, in the prescribed order. At each weight bound D, identify a vector of reference labels with zero when inserting it against every separated word from the system gives zero after all positional smearings. This includes the one-point test with no spectator. The resulting space is the physical field quotient.

Lemma 138.1 (Relations among the local fields). For each field system through weight D, the construction gives a linear subspace 𝒩_{N,R} of its reference space at cutoff N with dimension e_{D}. At placements with fixed positive interior margins in the physical replica cells of Section 134, the physical field matched to v ∈ 𝒩_{N,R} satisfies

```text
(138.1)                          Z_{s}(O_{N}(D, v)) ≤ C_{R,L,s}L^{−γN}|c_{N}|.
```

Here c_{N} is that physical field’s own initial coefficient vector, after the marked initial estimate. This is an ultraviolet estimate at fixed R: take N sufficiently large for the period, the finite demands, and the placement margins. Along further common subsequences, the limiting subspaces are exactly the null space of the physical field quotient.

Include in the gauge operation a smooth invariant guard. It is one on the regular domains of the stencil and their buffers, and vanishes before any plaquette admissibility condition that the derivative can change. For example, use smooth cutoff functions of the squared plaquette chords on every affected plaquette, with t_{N} sufficiently small compared with ϵ_{b}. The Haar integration by parts is then exact. In one link integral, hold the unaffected admissibility conditions fixed and extend the guarded integrand smoothly by zero where an affected condition fails. The admissibility test remains in the integral, and no continuity between distinct admissible components is required. In particular, the torus integral still includes every admitted projection rank.

For example, the dΓ term on the reference costs C_{L}h_{N}^{2} by the anchored kernel bounds, after resolving its site letters into creator and annihilator rows. A changed letter in D_{J} uses a projectionderivative bound at the selected link and the ℰ_{τ} bound anchored at its original slot. Its commutator option then uses the next projection row and an ℰ_{τ} bound at the new target. The positive path rates also control the required powers of distance from the fixed anchors in (132.6). Thus the same excitation estimates apply with sufficient reserve. The inverses of M_{ket} used in this calculation are finite-torus operations before any exceptional-region analysis; they do not divide by a physical bra coefficient.

The equation columns therefore satisfy the cone condition (134.1), with K_{J} chosen after these bounds and before L. This holds for all linear combinations in the finite basis. To see it, project their regular coefficients onto the equation basis along a fixed complement respecting weights and slot counts. In the weighted coordinates the leading matrix is triangular with bounded entries and diagonal pivots bounded away from zero by a constant fixed before L, read directly from the Wilson responses and the uncontracted W_{X} openings. All symmetry images obey the same statement, including the separate Fock order in reflection. The o(1) terms are absorbed by taking

Joint estimates for separated equation insertions. The consequences for physical fields require estimates on products of these operations. Fix a finite set of equation and physical-stencil markers at distinct locations separated by positive physical distances, including any mutually exclusive alternatives. Keep the whole density and every operation in (138.3). We show that the resulting joint initial data satisfy the mixed norm of Proposition 133.1, for sufficiently large N at these fixed demands.

When two groups have no such connection, their calculations factor. An unhit even creator monomial passes through the operation in (138.4) with its coefficient unchanged. In particular, the derivative of Ω_{N} may be evaluated on the reference and reordered with that monomial; crossing it gives the even sign. More generally, an operation that acts on a previous group joins its support, while groups with no connecting derivative or contraction commute as whole even expressions. One may keep every ordered excitation term and its sign before collecting sums, including terms that eventually vanish. The marker expansion therefore has connected logarithmic terms on exactly these support unions, as in (133.3). At fixed m′, the permutations, exponential coefficients, and logarithm cost only fixed-order constants. The support rates still control the connected distance between the markers, including after taking invariant or polarized combinations.

Now evaluate these terms on the regular indicators and the filled-field versions, with every exceptional attachment retained. For the initial joint estimate, the marked radii may first be reduced by fixed powers of u_{N} to absorb the derivative costs, then restored to the convention of Proposition 133.1. Scalar and excitation logarithms retain their path-length estimates from Proposition 133.2; at the reduced radii their connected contributions satisfy its regular and exceptional attachment rules. Removing the weights costs only fixed powers because the number of marks is fixed.

This argument also covers stencil offsets whose ancestors and matches transform correctly into the replicas through that stop. The required copy count is fixed because R, s are fixed, and the bounds are uniform over placements with the stated margins. Start with the aligned copies of the reference-origin field, then bracket other interior placements as in (134.8), refining tiles and inserting units where needed. This bracketing uses only the matched physical stencil, never the equation operation treated as a physical cylinder. The same replica estimate bounds the matched fields in mixed separated tests with arbitrary physical spectators.

The stress and Ward identities require distributional position derivatives of the observable fields. Within the available engineering weights we represent these derivatives by matching actual lattice differences to the normalized fields, then testing the identity on separated configurations.

Lemma 138.2 (Derivative fields). A field in the system with integer weight bound d < D is also represented in the D system whenever both are used. Each first distributional position derivative of that field is represented in the D system as well. These identifications hold in the separated hierarchy, using common further subsequences also at each fixed period before the volume limit. They preserve the stated transformation symmetries.

Finally take common subsequences of the bounded y_{N} coordinates in the prescribed limits. For a derivative, moving the lattice difference onto the smooth test gives precisely the distributional position derivative. Apply the argument to the finite basis systems at once. The identifications are linear and preserve all transformation laws, including the vector action on derivative directions, because they hold in every separated moment test. □

### 139. Tensor and vector fields for the stress-exchange test

[October, p. 1084](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1084)

Free gauge and fermion stresses are separately conserved. To test whether the coupled fields exchange momentum, we compare the divergences of symmetric tensors with their free values and resolve the terms of order g. This comparison requires all tensors with the prescribed symmetries, as well as all vector fields that can occur in their divergences.

At this point the established rotation and reflection symmetries are those of the lattice. The field count must allow every tensor or vector with these discrete transformation laws. Continuous Euclidean rotations will be obtained only later.

Restrict to operators invariant under the flavor group 𝒟. Along with the proper signed coordinate permutations, use the linear flips r_{t}^{ch} = Θ_{t}𝒞. Their action on jets follows from (120.4) and (118.2), with the spin conjugation in 𝒞. A single flip exchanges the chirality slots and transforms the spatial arguments. Two flips give the corresponding spin lift up to a sign, which cancels on even fields. These operations consequently act as the signed coordinate symmetries on the even hierarchy.

Use symmetric rank-two tensor families and vector families with the ordinary polar law under these transformations. Equivariance of the physical quotient follows from Lemmas 138.1 and 138.2; projection onto the specified finite symmetries is therefore permitted. We work in the complexification, with the real forms and conjugations of Sections 132 and 134. The tensor fields have engineering weight at most D = 4, and the vector fields weight at most D = 5.

Imposing the free linear equations reduces the tensor and vector spaces in different ways. We count the surviving directions and compute the kernel of divergence at zero coupling. The conserved gauge and fermion stresses in that kernel are the directions whose fate at first order will distinguish the coupled theory.

Lemma 139.1 (Free tensor and vector spaces). After imposing the free equations and removing constant tensors, the dimensions of the tensor and vector spaces are

```text
n_{T} = 3 + 2s,     n_{V} = 2 + 2s.
```

Neither channel contains a nonconstant entry of lower engineering weight, even before imposing the equations.

A symmetric assignment of derivatives to the two ends retains the axial law; an antisymmetric difference gives the ordinary tensor law. For an axial family, each coordinate index must instead occur an odd number of times, and permutations carry their determinant sign. Consequently a bilinear with no derivatives occurs in neither channel. One derivative can occur only in the tensor channel, and two only in the vector channel.

The exclusions at lower weights used only index structure and power counting, so they hold also off shell. In taking the free quotient one may first choose equivariant representatives, since the free equations span an invariant subspace.

The interaction test must now resolve effects of order g in this divergence map. The earlier o(1) comparison is insufficient: the physical equation relations for the columns used must have errors smaller than this scale. The next section constructs a window with that accuracy. Each comparison is made at an arbitrary fixed observation index i, first taking the ultraviolet cutoff sufficiently fine at fixed period, and then taking the continuum and volume limits in their prescribed order. All estimates through the window remain available in this construction. The resulting first-order test will still use the interacting equation relations; it does not impose exact free equations on local products.

### 140. First-order control of tensor and vector fields

[October, p. 1087](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1087)

The free comparison controls the divergence matrix up to an error that tends to zero, but the two force contributions to the divergence are of order g. We need the coefficient of g and an error smaller than g. To obtain them, we follow the tensor and vector insertions through an interval of order log(1/g) RG steps above the observation scale. Proposition 143.2 uses these estimates to identify the two independent forces.

Lemma 139.1 shows why a growing interval is possible here. Apart from the unit, the two channels contain no fields below their leading engineering weight. The homogeneous part of the transfer may therefore use C_{J} per step, while the first-order contributions generated along the way and their errors may use constants chosen after L. Lemma 140.1 gives this estimate for the equation calculation in Lemma 141.2. Because the more precise representation can distribute the local terms differently from the representation in Lemma 134.1 and Proposition 133.1, Lemma 140.2 compares the coefficients read from these two representations of the same marked density.

Lemma 140.1 (One-step control of the retained interactions). Let A_{0}, A_{1} be the kernel norms in (140.3), and let R be the size of the remaining terms in the norms of (132.7), including their non-unit coordinates. One singleton RG step gives the same types on the coarser lattice with

```text
A′_{0} ≤ C_{J}A_{0},                             A′_{1} ≤ C_{J}A_{1} + C_{L}A_{0},
(140.4)        R′ ≤ C_{J}R + C_{L}M_{i}^{q}p^{q}g^{2}(A_{0} + A_{1}).
```

The unit is an independent input and is passed exactly, including its engineering rescaling. Any unit generated by another term is retained as its own coordinate.

Taylor-expand the output links and the fine fluctuation g_{j}Z on these stencils. For a term with prefactor g^{−2q_{0}}, keep orders through 1+2q_{0}. The comparison may use the fixed g in these polynomial terms, scaling g_{j}Z accordingly, because the difference allowed by (140.1) fits the second-order error. The kernel estimates of (128.1), including normalized directional derivatives, bound the Taylor remainder by

```text
C_{L}M_{i}^{q}p^{q}g^{−2q_{0}}t_{j}^{2+2q_{0}}(A_{0} + A_{1}).
```

The short supports occupy only a bounded number of output cover boxes, so these bounds include the required support and derivative norms. For the extra leading vector type (140.5), keep one fewer relative output order and retain its explicit factor g^{−1}. As in the recovery proof, remove the interior profiles only from the Taylor polynomials, where the Gaussian moments contribute their actual factors g_{j}.

This covariance is zero for the full-kernel calculation. For the short calculation, changing one local choice changes u_{1} by the (128.5) bound, with no volume factor. The wave tests have the same bounded norms as in that comparison. For the rooted term, compare short w_{0} with its choiceindependent full value using (128.5). Changing a local choice affects short w_{0} only when that choice lies within reach of its short stencils, at radius C_{L}M; summing the comparison bound over those choices remains independent of the volume. The martingale-difference estimate for this covariance therefore has no volume factor. Proposition 126.2 then compares the uncut coefficients with their cover versions, including the winding tails. In these translation kernels the marker anchor stays fixed and all incoming momenta remain independent. Fourier inversion costs only the stated polynomial factors from stencil positions.

At the next order, R_{2} can give a scalar three-argument kernel from its own expansion or from a connected pairing with an unmarked cubic classical vertex. The latter requires at least one Gaussian contraction between the two vertices. Further contractions leave at most one gauge argument, which vanishes by color covariance unless the result is constant. A pairing with an unmarked particle-hole graph, including one produced by projection transfer, must connect to that graph’s single gauge argument. It leaves the other curvature argument of the marked term and the two spinor ends, giving a C_{1} term.

The coupling prefactors remain part of this estimate. For example, a marked g^{−2}R_{2} term paired with an unmarked classical term of prefactor g^{−2} has degree five before contraction at first coupling order. With no Gaussian contraction, the full connected kernel vanishes, but the corresponding short logarithm is removed only through its exponentially small raw-kernel comparison. It remains present through the indicator calculations. Its factor g^{−4} is paid in the finite Taylor and curvature conversions; the higher terms start with the bound C_{L}M^{q}p^{q}g^{−4}t_{j}^{6}, which fits the required second-order error. Every indicator realignment, including one for a newly extracted global unit, retains its partner components and marker-radius costs. This produces the actual representation (140.3) with the stated bound on the remaining terms, including their Taylor normalization.

The Taylor coefficients and the Wick normalization are read from local terms. The refined kernel expansion and the ordinary source expansion may use different such terms for the same insertion. We compare what the two procedures give when their marked densities are equal.

Lemma 140.2 (Comparison of exact representations). At an index in (140.1), consider two singleton representations of the same marked density over the same unmarked prescription, with equality on the actual data as in (132.2). Suppose both are bounded by B in the regular and exceptional source norms, including the stated derivative orders. Equality modulo the global unit is also allowed; in that case apply the estimates only to non-unit coordinates and omit the global unit from the assumed bounds.

When l = m, all inputs to those coefficient variations are linear. In a local axial gauge, the linear link arguments from the plaquette tests are exactly the path-slide sums, and the paired arguments are exact curls. The leading expression therefore agrees with the linear-potential calculation in link jets. Varying the gauge transformation or the nonlinear part of a field variation lowers l. A path or projection variation needed to identify the two tests also has l < m, gaining the factor t in the displayed estimate. Spin pairings use bounded entries of the period covariance, with the corresponding flat end projections. The leading terms thus agree with the equality of projected Fockstate jets, up to this t improvement and the exponential buffer errors. The same buffer comparison handles the remaining orientations and projected kernels.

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

The construction has two requirements.

The current density can contain terms defined by hard field tests. A finite link shift can act on the whole density without differentiating such terms. We use this shift for the gauge equation, with a guard that keeps the relevant links on the allowed branches.

For the fermion equations, use the left-annihilation rules ⟨p_{A}|a_{+} = 0 and ⟨p_{A}|a_{−}^{†} = 0. Combine the annihilator with one ordinary physical spinor letter and one transported finite difference in the positions needed for the vector equation. Include the same guard at the local operands. No coupling prefactor is required. There are exactly two stencil letters: for example, a_{+} is paired with the additional particle letter, with the prescribed color and flavor contractions.

Project all these operations onto the vector symmetry families, including the linear reflection convention. Their integrated physical values are exactly zero. The gauge identity follows by Haar change of variables in (141.1), because the guard is inside the difference; this remains true for a reversed link. The fermion identity is the exact bra annihilation. Apply the operations in the joint algebra of the full current density, retaining any other markers and using disjoint stencils for simultaneous equation choices.

The guard also makes the local selections compatible with the shift. On both operands in (141.1), every affected exceptional-region test stays in the same branch strictly below t_{j}, with room to enlarge the guard support slightly. The guard also excludes fill marks in this neighborhood. At sufficiently small coupling, the ranges used to select relevant fill clusters and query their boundaries are much smaller than the guard support. Such clusters are therefore separated from the shifted link; their halo and interior data use the same choices at U and U^{δw}. Outside those halos, the filled field is the original field at that step.

Proposition 141.1 (Joint introduction of the equation operations). At index j, these operations define exact marked data whose complete size for one insertion is at most C_{L}g^{−B_{e}}, for a fixed power B_{e} chosen after B_{q} and before L. The previous vacuum and marked data satisfy Sections 133–134, with the required support reserves and extra regular derivatives at this initialization.

The joint data satisfy Proposition 133.1, including mutually exclusive alternatives that act on previously represented physical columns. Choose the marker radii and envelopes with sufficiently large powers after the present demands. Require bounded site multiplicity and separation at least CM_{j}^{2} for every compatible pair, so simultaneous equation stencils and guards are disjoint. The estimates are uniform in the number of insertions.

An old K term that has not been reached keeps its original support. Starting from the new equation factors, join overlapping operands. When an old K is reached, enlarge its support by the required CM_{j} halo and continue joining overlaps. A changed slot carries its full path to a shift, and a CAR contraction carries the path to its partner, so either operation reaches the relevant old term. If only an old term’s value changes at U_{Λ}, with no changed slot or contraction, its support and query rules still require contact with a shift factor. An old K outside this completed component is therefore unchanged and can retain its original labels and selection rules.

A fill query may encounter a cluster of any size. Its buffered support already meets a flag at the relevant fill mark, because the fill threshold is larger than the flag threshold. The cluster continues only through further marks within the fixed query range. Enlarging the corresponding covering K terms and repeating the overlap rule therefore includes every additional fill dependency. On the completed component require that every actual flag there is accounted for by its selected K terms; otherwise assign zero. Every legal contributing selection has this property. A component without a K term instead carries the regular no-flag indicator on its full support.

The remaining components factor in the exterior and marker algebras. Every derivative, contraction, or comparison path that couples two operands has already joined them. With no such connection, the whole expressions are even and commute without a sign; their internal orders remain fixed. This gives a hard-core component expansion with the true coverage tests and the untouched old K terms. Its growth rule depends only on the footprints it actually reaches. An outside K is not enlarged merely because its hypothetical enlargement would intersect the component. Any test for absence of another relevant operation is itself contained in the retained footprints and marker exclusions.

For a symmetry-compatible ordering, first group the shifted old regular and K terms by their intrinsic supports, using the regular halos and the possibly minimal old K supports. Keep each group’s full antisymmetric site tensor before expanding its slots. Choose priorities within each component for ordering these even groups, and similarly for products of Z_{Λ}. Contractions retain their complete kernels between endpoints, while the order inside each stencil word C_{Λ} is fixed. With no cross-component contraction, shuffling whole groups gives the even sign on both the input and the surviving result. The untouched positive and negative regular terms therefore cancel with the same intersections at every order. The Lie-sphere averages and their gauge transforms also take place within the reached component. Lemma 125.7 then supplies common labels and supports.

Lemma 141.2 (First-order form after the next RG step). Pass the equation data of Proposition 141.1 from j to j − 1 using Proposition 132.2, allowing the alternative representation (140.3). The result then satisfies the first-order estimate of Lemma 140.1. Its leading analytic data are computed at j by the derivative version of the operation with the guard removed, with A_{0}+A_{1} ≤ C_{L} and an additional error at j − 1 bounded by C_{L}M^{q}p^{q}g^{2}.

Lemma 125.10, with a sufficiently small marker radius u_{j}^{B_{∗}}. The unmarked K norm is exponentially small in p_{j}^{2} by Proposition 130.1 and the preceding actual steps. In the one-insertion calculation, every exceptional term from Proposition 141.1 contains an old unmarked K. It therefore retains this stronger bound, even when its estimate includes υ_{j}. Restoring the indicator and marker weights still leaves these terms within (141.4).

On these same regular labels, form the corresponding expression with the guard removed. Its unmasked regular branches are smooth on the stated support; for example, the base derivative uses the near-identity chord function and the full unmasked selector value. In this comparison the shift is already differentiated at zero. Set the guard and its continuation to one and their derivatives to zero, and retain the difference from the true guarded term on exactly the same labels. That difference has regular norm at most C_{L}M^{q}p^{q}g^{−q_{1}} with the required derivatives, and it vanishes whenever all guard-tested chords are below t_{j}/6.

Other unscaled scalar exponent derivatives have at least two fields in this vector test after multi-plication by the marked curvature. For the phase current this follows from color invariance at the origin. They are within the error. The derivative of the curvature stencil itself has the same bound because the vector channel has neither a scalar constant nor an invariant single Lie-algebra slot.

These graph terms must nevertheless remain in the analytic estimate. Their leading particle-hole kernel has type C_{1}. Opening both original stencil letters gives C_{0}, with any first gauge correction represented by C_{1} after the path and projection lift. Scalar contractions of degree zero or one vanish in the vector channel by symmetry and color. The nonanalytic unmarked terms remain within (141.4), with the stated projection and slot costs. This proves the claimed leading kernel description.

### 142. Comparing equation operations with physical fields

[October, p. 1105](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1105)

The identities just obtained hold for equation operations on a blocked density. To see their consequences in physical correlations, we must match those operations to normalized vector fields with an error smaller than the order-g force signal. A second matching argument identifies a centered lattice divergence of the tensor fields with their distributional divergence in the continuum.

Lemma 142.1 (Physical accuracy of equation and divergence comparisons). Assume the foregoing interval requirements. Match the c_{i} coordinates of each equation column to those of a physical vector field at i. The replica bound for this field multiplied by r_{i}^{5} is O(g^{Q}) in the stated type B cells, uniformly over strictly interior placements with the fixed margin.

K term. The same estimate includes the indicator restorations in the zero-marker logarithm and subtraction, since those operations are performed once on the common unmarked system. These are value and support estimates without a coordinate projection, so the final steps do not require the separation hypothesis of Proposition 133.1.

Lemma 142.2 (Calculating the divergence coordinates). The vector match for the divergence stencil in Lemma 142.1 can be computed by the first-order scheme of Lemma 140.1. Apply the stencil translations at j to the analytic tensor kernels there, retaining errors bounded by (140.6). These kernels may come from canonical tensor columns introduced at j_{2} and matched to the original tensor demand at i, with j_{2}−j a sufficiently large fixed multiple of log(1/g)/ log L. Use the full Taylor coefficient projections through the required orders, including their nonlinear covariant conventions.

Only now form the stencil translations at j. Apply the same one-insertion reanchoring and projection operations to both records over the same zero-marker system. Their support and indicator operations therefore apply to the difference estimate (142.2) with the polynomial costs just proved. Transfer this difference to i using (132.7).

### 143. The divergence matrix

[October, p. 1108](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1108)

The physical field comparisons resolve the exact equation operations. We must now follow the low-order divergence coefficients from j to i without losing a term of order g, the size of the force to be detected. A transfer law for the relevant coefficients supplies that precision. The Gram estimates then allow us to read the divergence matrix in the physical quotient.

The physical rank calculation depends on only a few coefficients of the vector insertion. We isolate the coefficients already present at zero coupling and the first-order coefficient that couples a curvature to a fermion bilinear.

The free divergence matrix already has a nonzero block. The rank question is whether, on its free kernel, coupling produces independent force directions in the vector quotient. We can test this smaller block because the preceding transfer law and the comparison with physical fields resolve its first-order entries.

Proposition 143.2 (Force rank in the separated hierarchy). In the physical quotient of the stated channels on the ordered limit hierarchy, divergence from symmetric tensors to vectors has rank 2 + 2s. In the weak observational systems, the matrix of r_{i}∂⋅ on the normalized bases has every nonzero singular value at least c_{L}g_{i}. Here tensors carry the r_{i}^{4} normalization and vectors the r_{i}^{5} normalization of their respective d_{i} field coordinates. After taking the stated limits at each fixed i, the one nonidentity conserved line tends in these normalizations to

```text
(143.3)                                    t_{g} − 1/8 ∑_{ι} t_{χ}^{ι}.
```

For this last statement, take the Gram matrix from fixed separated smooth two-point detectors, summed over family components. In the tensor system, project out the identity using a detector with nonzero test on it, for example the stated positive free Gram tests. Identity transmission and its rescaling are exact, so it defines the same Gram line in the raw coordinate tests. A possibly large identity shift in the change of frame is removed entirely by this projection. Thus convergence of the quotient Gram requires only the bounded frame comparison on nonconstant coordinates.

Lemma 138.2 represents that derivative in the quotient. Thus equation columns may be removed and divergence stencils replaced by physical derivatives with the stated coordinate accuracy.

At every sufficiently short fixed length r_{i} in the chosen sequence, divergences in this finite system detect momentum exchange between the gauge and matter fields. Independent free stresses would all remain conserved. We next use the surviving conserved tensor to obtain spacetime Ward identities and carry these field distinctions through vacuum selection and reconstruction.

### 144. Fusion estimates and local stress-tensor actions

[October, p. 1114](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1114)

Conservation away from coincident insertions leaves open how the stress tensor acts on a local field. We measure that action by integrating its flux in an annulus around the insertion. For the translation and rotation identities, the result must again be a field in the specified physical quotient. We prove this by approximating a product of two nearby insertions by a normalized field, even when both are placed on a much finer microscopic lattice. The same estimate will identify the action on the finite weight systems.

A translation moves a normalized field to an actual fine-lattice site, where its raw RG coordinates can differ from those at the original site. To treat two nearby insertions on this lattice, we need both sets of data at one common stopping scale. A weak-field detector and the equation-space estimate first identify a field at the displaced position up to a physically vanishing error. At the stopping scale we then collect the coefficients of both insertion markers in the full unnormalized density and bound the difference from a matched field at the center.

Proposition 144.2 (Two-field fusion estimates). For the two reference fields above, multiply their product by a_{k}^{d_{1}+d_{2}−q_{0}}. It can then be compared with a physical field at the center, tuned in its weight-q_{0} reference system, with replica error

```text
C_{R,s}L^{−γ′k} + o(1),
```

for a fixed 0 < γ′ < γ, taking ϵ_{0} sufficiently small to retain this decay. The constant includes the larger-cell geometry and its margin, denoted by s. The o(1) tends to zero as N → ∞, uniformly over the allowed displacements at fixed R, k.

Each halo increases the cover size by at most C(1 + D_{f})^{4}, paid by the displayed exponential. Let n_{v} be the enlarged cover size of a vertex v. A connected union has d_{M_{k}} size at most ∑_{v}n_{v}. At fixed derivative order, changing the output anchor and testing the maximum endpoint distance therefore cost only fixed powers of M_{k}∑_{v}n_{v}. The input germs apply on the output good domain because that domain requires every input good test. The product-rule multiplicities have the same polynomial bound. Exterior multiplication introduces no factorial in the total generator degree.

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

The free annular calculation first fixes the sign and scale of T. Fusion then bounds the failure of the angular maps to be skew-adjoint on positive Gram forms. Because the weak-field coordinates can become poorly conditioned, we use this bound to construct positive forms directly on the physical quotient before proving the exact commutator identities. The algebra and the finite lattice symmetries then identify translations and permit the infinite-volume limit.

The magnitude and sign of the annular response can be tested against free fields at short distances. This requires a common set of field coordinates in which the limit of each response can be identified.

Proposition 137.2 gives the joint free limit in these finite systems. Means converge by the same estimates when centering is used.

Equation (145.5) implies that Tr S_{Ω}^{2}/σ_{k}^{2} tends to a nonzero negative value. Its numerator is fixed at this period, so σ_{k} has a finite nonzero limit. The corresponding trace against a commutator, divided by σ_{k}^{3}, distinguishes the two possible signs. Only one orientation can therefore occur. Rescale and orient T so that the signs in (145.5) are positive and σ_{k} → 1. This normalization uses finite-dimensional trace invariants at the fixed period.

A further subsequence therefore makes the normalized tensors converge to a finite nonzero limit. Their annular maps and (145.1) pass to the limiting charts by fixed smooth Gram detectors at common scales with uniformly bounded inverses. They hold on the entire infinite-volume separated hierarchy. The infinitesimal tensor-family identity also passes, giving the same label covariance of the limiting stress tensor. □

### 146. Continuous Euclidean symmetry from the stress tensor

[October, p. 1128](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1128)

The local Ward identities account for the angular response at each insertion. When these identities are combined, a flux remains through an outer annulus. A global rotation identity requires that flux to vanish in the infinite-volume limit. We prove the vanishing for collinear insertions and extend the resulting identity by analyticity.

Proposition 146.1 (Global angular identity). In the infinite-volume limit of Proposition 145.1, the separated hierarchy of 𝒲_{4} fields and all their fixed derivatives is proper Euclidean covariant. The fields carry the ordinary-spin SO(4) actions of that proposition, and derivatives carry the corresponding actions on their derivative indices. Reflection positivity holds with the transported adjoints. Thus Proposition 147.2 below applies to these same fields with the full proper Euclidean laws.

To estimate the outer flux on a torus, we compare spectral bounds obtained with different coordinate axes as Euclidean time. The stress symmetries select a particular reflection character of the cluster of insertions.

For sufficiently large fixed C, K_{j} is positive definite. The full function 1+cos(q_{j}t) has nonnegative

The spectral estimates constrain the flux through the stress autocorrelation at small period frequencies. Conservation controls its divergence there, up to a term supported where the two stress insertions coincide. We first remove the corresponding local term.

The finite-period estimate has removed the outer flux in the limit for a collinear cluster. Write 𝔖 for the infinite-volume correlations. On each such cluster the resulting identity is

```text
(146.10)           ∑_{j} 𝔖(A_{1}(x_{1}) ⋅ ⋅ ⋅ [(S_{Ω}A_{j}) + (Ωx_{j})^{ν}∂_{ν}A_{j}](x_{j}) ⋅ ⋅ ⋅ A_{n}(x_{n})) = 0.
```

Deforming the outer annulus to the individual insertions gives this sum from the normalized local identities, with the angular vector recentered at each point. The identity also holds for all its Taylor jets at collinear placements, using the prolonged action on derivative labels. Differentiating the affine position factor supplies the corresponding action on a derivative index. These jets use the derivative fields already obtained from nested annuli; they do not require new normalized field systems of unbounded weight. Translation invariance also permits lines parallel to a coordinate axis, since a common displacement changes all orbital vectors by the same constant.

Integrating the finite label actions and their derivative prolongations proves proper Euclidean covariance. Reflection positivity for rotated planes follows by transporting the original reflected tests. The adjoints agree under this transport: on labels, Θ_{i}S_{Ω}Θ_{i}^{−1} = S_{r_{i}Ωr_{i}} by (144.1), with the polar stress at the origin, and the same relation holds on derivative jets. Thus Θ_{i} commutes with rotations fixing its directed axis. On axes already related by the proper signed subgroup, transport gives the original reflection operations in the even-label convention. □

### 147. Vacuum selection and retention of local fields

[October, p. 1134](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/main/yang-mills-with-qcd-and-su5.pdf#page=1134)

Write S for the 𝒲_{4} hierarchy of Propositions 145.1 and 146.1, together with the spacetime derivatives constructed there. It contains every fixed separated product in this system. Take y = x^{4} as time. Let R_{g} be the proper rotation action on labels, Θ the full time reflection, and J its antilinear label part. For a rotation g in a time-space plane, acting on both positions and labels, Θg = g^{−1}Θ.

Proposition 147.2 (Component Euclidean states). There is a compact metrizable space 𝒳 , a full-support probability measure μ, and component hierarchies S_{ξ} continuous in ξ on each separated word, such that S = ∫ S_{ξ}dμ(ξ). Each component has the same proper Euclidean covariance, derivative and annular identities, permutation and Θ-adjoint laws, reflection positivity, and strict-slab bounds on these fields. For almost every ξ, its time Hamiltonian has a one-dimensional zero-energy space. Separate flavor or conjugation symmetries need not leave each component state invariant.

The two Wick three-cycles have opposite kernel signs and equal Wick permutation signs. Their spin traces also have opposite signs because the spatial currents use −iσ_{i} and tr(σ_{1}σ_{2}σ_{3}) = 2i. The two contributions therefore add to a nonzero result, proportional to the copy count and the species color dimension. Same-vertex contractions are absent. Exchanging the Weyl blocks at the same slash normalization leaves the time-line identity kernel unchanged but reverses all three spatial-current blocks, reversing the answer.

Lemma 147.3 preserves this test in every component. Within the identified fields, the Weyl rank is complete and there are no additional mirror current slots or mirror mass bilinear. This is a statement about these observable fields, not about sectors invisible to their identification.

Corollary 147.4 (Obstruction to polynomial Wick matching). Consider the continuum Maxwell– complex Weyl system of Sections 135 and 137 on ordinary flat Euclidean spacetime. Use its even, color-invariant finite Wick polynomials in curvature and Weyl fields and their spacetime derivatives, modulo the free equations. No weight bound is imposed in advance.

The divergence calculation distinguishes the total conserved stress from the stresses of its gauge and matter constituents. We can measure the exchange in the selected vacuum using only two-point functions. For each generation count there are two species stresses, one for each representation, with the generations summed in each. We first exhibit a determinant that detects both. We then extract the strength of the exchange directly from the physical correlations, without choosing the species stresses as a basis.

Lemma 147.3 therefore compares the component Grams at both heights with the corresponding free Grams, uniformly in this compact range.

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

Force-window accuracy. Fix the finite accuracy demands and inverse-coupling powers for markers, including (142.1) and its analytical test. For example, take Q ≥ 3 there, with sufficiently large powers for new-column constructions and transfer radii, including the gauge-shift power of Proposition 141.1. These powers can be chosen before the window lengths. They depend on the required orders and the fixed number of such operations; every fixed post-L polynomial in p, M is bounded by an arbitrarily small additional fixed power of 1/g.

Now choose an odd L sufficiently large. This includes the pre-L rate and contraction inequalities above, (130.3), (132.7), and the growth bounds for C_{J}. In particular require C_{J} ≤ L^{ϵ_{0}} for every fixed constant used in that estimate. Then choose the remaining analytic widths and thresholds of the stored kernels and the fill and compatibility data of Section 130. Take B = 2L^{j_{0}} sufficiently large at this L, fix all cap margins, and retain the startup allowances for that j_{0}.

Follow the phase-comparison order in Lemmas 119.1, 119.3, and Proposition 123.3. Increase B after L to meet the finitely many slowness and subtraction requirements, then reduce caps and increments to ensure compatibility. Choose ϵ_{F}, then the fixed clipping in (124.6), followed by the fill thresholds and ranges, with bare cap ϵ_{b} < η_{F}. Choose the post-L analytic bounds of the storage lemmas in their proof order, in particular the classical widths and bounds at degree three and then four. Their leading contractions still use pre-L constants. Choose the post-L bounds of the sector operations, including any post-L large threshold W_{s}.

Periods and finite cutoffs. Choose physical periods on one common multiple grid satisfying the native divisibilities already at level zero and the minimum-period conditions for the trajectory and source estimates. The integer refinements and (132.1) permit this. The margins can increase with reserve at finer levels because M_{i+1}/M_{i} ≤ 2 and L is sufficiently large, including the first bare-gauge refinement by 2L. Choose the numerical constants in the size conditions before β̄ and impose those conditions with the resulting M_{i}. The upper cube-size bound in (131.1), with its fixed exponent and multiplier, is required only for the anchor cubes of Proposition 131.2. Physical testing may therefore use larger periods without a new coupling choice. Auxiliary rectangular periods stopped at finer pressure levels may also use the subdivisions specified in Proposition 131.2.

The flat-field comparison limit is not used as the regulator. Normalization and convergence use the actual finite-length density, carrying its errors through the repeated step rather than dropping them in normalized ratios.

Assembling the limits. The subsequences in Sections 134 through 147 can be chosen in common. The separated bound permits every fixed finite word length in (134.9). It suffices to take a dense countable family of tests on the chosen basis vectors, and the rank, derivative, force, and Ward estimates require only countably many indices and finite coordinate sets. When a bounded coefficient is extracted solely to establish an identity or membership, for instance on one annulus, a further subsequence still yields the same hierarchy.
