---
title: "From the Wilson lattice to continuum gauge fields"
subtitle: "Pure Yang–Mills theory, six-flavor QCD and chiral SU(5)"
date: ""
lang: en-US
documentclass: article
fontsize: 11pt
papersize: letter
linestretch: 1.13
geometry: [left=1.14in, right=1.14in, top=0.95in, bottom=1.0in]
mainfont: TeX Gyre Pagella
mathfont: TeX Gyre Pagella Math
colorlinks: true
linkcolor: black
urlcolor: blue
header-includes:
  - \usepackage{microtype}
  - \usepackage{fancyhdr}
  - \pagestyle{fancy}
  - \fancyhf{}
  - \fancyhead[L]{\small From the Wilson lattice to continuum gauge fields}
  - \fancyfoot[C]{\thepage}
  - \setlength{\headheight}{14pt}
  - \setlength{\emergencystretch}{2em}
---

**Abstract.** How can an integral over finitely many group elements define a quantum field at a point of spacetime? The October and November 2026 manuscripts answer by following local measurements as the lattice is refined. They report a continuum construction for four-dimensional pure Yang–Mills theory, an operator product expansion with a remainder, and agreement at short distances with perturbation theory through every fixed order. For six-flavor QCD, current identities measure renormalized quark masses and stress correlations detect momentum exchange. For chiral SU(5), the two editions give different constructions. The November theory has a signed test of handedness and a connected correlation between matter and gauge observables in the same vacuum. This paper explains the arguments of the manuscripts, the changes between editions, and the order of limits on which the claims depend. The existence of a positive Yang–Mills mass gap remains open.

# A question at two points

Place two small squares on a four-dimensional lattice with their centers a fixed physical distance apart. Carry a color vector around each square and take the trace of its return map. Each trace is a number one can average. As the mesh shrinks, the squares also shrink, so even the meaning of measuring the *same* local quantity changes. A square in a smooth classical field differs from the identity by an amount set by its area. The quantum integral averages over rough fields, and a product of squares can acquire contributions with the same symmetries as a simpler observable, including a constant. A continuum two-point function requires a rule for subtracting and normalizing these contributions at every mesh.

The rule in these manuscripts is to prescribe a measurement at a fixed physical length, then choose a microscopic observable that gives that reading after the intermediate links have been integrated out. Two such observables can be placed apart. Their joint average, tested by smooth functions of position, is the quantity whose limit is taken. The construction can be enlarged to any finite number of prescribed fields. A hierarchy of these limits specifies the Euclidean theory. Positivity, spacetime symmetries and control of the approach to real time then give the Hilbert space of the relativistic theory. This route lets one ask precisely which parts of the construction survive each limiting operation.

The pure gauge input is a compact matrix gauge group $G$ with non-Abelian simple Lie algebra $\mathfrak g$ and a fixed faithful unitary representation. The lattice is a periodic Euclidean four-dimensional box. The matter theories have different inputs. QCD has gauge group SU(3) and six massive Dirac fields in its fundamental representation. The chiral theory has gauge group SU(5) and left-handed Weyl matter in $\overline{\boldsymbol 5}\oplus\boldsymbol{10}$. Color appears in the regulator in all three cases. The fields ultimately reconstructed are gauge invariant. For instance, a QCD baryon is a local fermionic color singlet, whereas the SU(5) observable algebra studied here has even fermion parity.

A useful distinction from the outset is between three lengths. The mesh $a$ sets the shortest distance in one regulated experiment. The reference length, set equal to one, fixes the units of the coupling and of the fields. The period $R$ sets the size of the box. Later a fourth length $r$ will shrink a cluster of *continuum* insertions to measure its short-distance law. In pure Yang–Mills the authors first send $a$ to zero at fixed prescribed $R$, then extract an increasing sequence of periods. The fields at separation $r$ belong to the resulting hierarchy. The QCD and chiral results each specify their own sequence of lattices and vacuum selection.

The two editions share numbered sections 1–114, from the pure gauge theory through massive QCD. November makes the quantifiers for pure gauge convergence and perturbative matching explicit, and changes the mass measurement in QCD. Its final part replaces the October chiral construction. The three main statements in November are Theorems 4.2, 96.1 and 115.1. The last of these has a distinct October counterpart, Theorem 116.1. Section and page references below identify the underlying arguments. (October, §§4, 96, 116. November, §§4, 96, 115.)

To see what counts as a continuum answer, smear the two square readings over two disjoint physical balls. At mesh $a$ the test is a sum over pairs of lattice sites with weight $a^8$ in four dimensions. Making the mesh twice as fine gives many more pairs, each with the correspondingly smaller weight. The coefficients defining the square readings must change at the same time. A limit for every such pair of tests gives a distribution away from the coincidence set. The manuscripts also control the kernels and derivatives on separated compact sets in pure gauge theory. Smearing and pointwise smoothness describe two ways of accessing the same separated answer. Extending that answer to overlapping balls involves additional information at contact. (November, §§3–4, 23, 29.)

# The Wilson integral at several resolutions

Assign a group element $U_e$ to each positively oriented link and its inverse to the reversed link. The product $U_p$ around an elementary plaquette $p$ changes by conjugation under a sitewise gauge transformation. Its trace therefore defines a gauge-invariant cost. In the representation of dimension $d_\rho$, write
$$
 s(U)=1-\frac{1}{d_\rho}\operatorname{Re}\operatorname{Tr}U,\qquad
 d\mu_{a,R}(U)=\frac{1}{Z_{a,R}}
       \exp\!\left[-\beta\sum_p s(U_p)\right]\prod_e dU_e .
$$
Here $dU_e$ is normalized Haar measure. The normalization $Z_{a,R}$ is a finite integral. Near the identity, $s$ is quadratic in the infinitesimal curvature. The coefficient $\beta$ is an inverse squared coupling in the convention of the manuscripts. Finer lattices require a different bare value of $\beta$ to produce a fixed gauge response at the reference length.

**An exact change of resolution.** To go from fine links $U$ to coarse links $V$, the authors use a conditional probability $K(dV\mid U)$. Candidate fine paths for a coarse link are first transported to common endpoints. They then have the same gauge transformation law and can be compared. When the candidates agree closely, one can use a smooth group average. When they disagree, the prescription samples an individual transport. A local distribution around the prediction supplies the coarse link. Choices shared by neighboring links are integrated jointly. Integrating the joint law $\mu(dU)K(dV\mid U)$ over $V$ recovers $\mu$. Integrating over $U$ gives the coarse law. This identity accounts for all fine configurations at every step. (Both editions, §§6–7.)

The coarse law contains interactions on more than a single plaquette. Its description retains the scalar normalization, the explicit local curvature terms and a sum of corrections attached to connected regions. A contribution can have small magnitude and still cause trouble if there are sufficiently many regions on which to place it. The estimates sum the magnitudes over regions containing one fixed site, with an exponential weight in the number of neighborhoods needed to cover the region. A bound on this sum can hold independently of the size of the torus. It gives enough locality to integrate one more scale.

Small and large fluctuations enter this argument in different ways. Where the local curvature and the mismatch with the proposed coarse links are small, one fixes a tree gauge in a local window and expands around a stationary connection. Its quadratic fluctuations supply a Gaussian reference. Where a test fails, the nearby links are integrated directly with Haar measure. Local energy costs suppress such regions even after their placements have been summed. At a threshold $t$ large compared with the fluctuation size $g=\beta^{-1/2}$, the weighted contribution of new large-field corrections is bounded at one step by $\exp[-c(t/g)^2]$. A smooth-field approximation alone would omit these configurations. (Both editions, §6, eq. 6.3, and §§8–12.)

The iteration has two competing errors. An old regular interaction is contracted when expressed at a larger block size $L$. Integration at that step produces new interactions. The authors adjust $L$ before they require the coupling to be sufficiently small. This makes the contraction effective while leaving room for the newly generated terms. The quadratic curvature coefficient is retained separately because a small change to it at each of many scales accumulates. The determinant around the stationary configuration supplies its leading change. The rest of the proof bounds the sum of errors in that change. One obtains control of a trajectory of genuine measures over an unbounded number of refinements. (Both editions, §§13–19.)

Write $a_0=1$ and $a_{m-1}=L_m a_m$ on the prescribed schedule. In the normalization with adjoint Casimir $C_A$ the result for the fitted scalar inverse coupling is
$$
 \beta_m=\bar\beta+\frac{11 C_A}{24\pi^2}\log(a_m^{-1})
                 +o\!\left(\log(a_m^{-1})\right).
$$
The positive sign means that $g_m=\beta_m^{-1/2}$ decreases toward shorter distances. The chosen schedule is common to the boxes. At each allowed cutoff and period the bare parameter is tuned to give $\beta_0=\bar\beta$ at unit length. It can depend on both cutoff and period. The uniqueness asserted for this tuning is within the admitted real trials. Uniqueness of the resulting infinite-volume theory is a separate question. (November, Def. 4.1, Thm. 4.2 and Prop. 34.1.)

There is a logical use for the estimates at complex values of the coupling. A bound on a sequence of effective interactions guarantees possible accumulation points. To obtain a full limit one must also compare different ultraviolet starting meshes that give the same coarse reading. Extending the relevant maps to small complex disks controls derivatives with respect to the coupling during this comparison. For density variables the construction gives a common analytic neighborhood for the allowed tuning. For normalized correlations the radius may depend on the fixed period and the fields, although it is independent of the top mesh at that period. This distinction explains how the full fixed-period limit can coexist with a subsequential volume limit. (November, §§17–19 and Prop. 34.1.)

# Measuring the same field on different meshes

A local *cylinder* is a function of finitely many links near its base point. Traces of small loops and differences of nearby loops give many candidates for local continuum observables. Distinct cylinders can represent the same field in separated correlations. A proposed curvature-squared cylinder, for example, can also have a component proportional to the identity. Discarding that component after measuring a product would treat the lower-point terms inconsistently. The authors fix a finite list of coefficients, including the coefficient of the unit, before placing or multiplying the insertions.

At a fixed engineering weight only finitely many local curvature polynomials and derivatives need to be distinguished. Curvature has weight two and a covariant derivative has weight one. One chooses a finite arrangement of links, or stencil, and a reference scale for a given weight bound. Propagation to that scale reads off a vector of coefficients. Inverting this finite normalization map specifies the microscopic linear combination with the desired reading. Its translates use the same coefficients. Increasing weight gives a compatible collection of field spaces, with an inclusion for lower weights and maps for taking derivatives. This prescription supplies the information missing from the instruction to “take the continuum limit of a plaquette.” (Both editions, §§20–22, 28–30.)

Consider two such readings $A$ and $B$. Introduce independent marks $u,v$ and multiply the lattice density by
$$
 (1+uA)(1+vB)=1+uA+vB+uv\,AB .
$$
The coefficient of $uv$ transports the joint insertion. A coarse neighborhood can contain both marks even when their original supports were disjoint. Replacing each insertion by its individual coarse average and then multiplying would lose the term generated at the meeting of the two supports. Integrating the marked density propagates that term. With finitely many marks the same identity carries every subset through the common integration. The estimates depend on the prescribed finite family and on the separation of external points. (Both editions, §§21–23.)

**What survives the limit.** The continuum field space is a quotient. A label is null if every allowed separated measurement with that insertion vanishes. Lattice integration by parts produces relations in this quotient. To prove that enough independent labels survive, the authors also need a lower bound. They choose a family of short-distance probes, reflect them in a plane and compare their matrix of two-point readings with the corresponding matrix of free curvature fields. An invertible matrix for a set of free labels remains invertible under a sufficiently small controlled change. The equations and the probes bound the dimension from opposite sides. This use of a free calculation counts independent fields in a weak regime. Their correlations at finite distances still depend on the interacting measure. (Both editions, §§24–31.)

The same estimates control products and fixed orders of discrete differences on compact sets away from collisions. At a prescribed period the pure gauge correlation kernels, and their indicated derivatives, converge as the mesh tends to zero along the full chosen cutoff sequence. Choosing a countable dense collection of tests and using uniform bounds then gives a common subsequence of increasing periods for the hierarchy. November specifies that one can start with *any* strictly increasing sequence of the prescribed periods. No new choice is made when another finite list of fields is tested within that hierarchy. Equality between hierarchies coming from different extractions remains open. (November, Thm. 4.2, Cor. 29.4 and Prop. 69.1.)

There is an observable consequence of defining the quotient using *all* separated spectators. Suppose a candidate field has zero expectation, but two separated copies have a nonzero correlation. It represents a nonzero field. A second field differing from it by an exact equation insertion gives exactly the same measurements as the first with every separated spectator. The equivalence relation distinguishes these cases. It also makes differentiation intrinsic. Finite differences of the two equivalent fields have equal limiting derivatives against translated separated tests, so a derivative of a null class is null. Successive weight spaces can consequently describe a differential field system rather than a collection of unrelated dimensions. (November, §§28–32.)

# From Euclidean measurements to a vacuum theory

In an ordinary Euclidean correlation function a coordinate can be declared time. A quantum interpretation requires a positive inner product on states prepared on its positive side. Let $\Theta$ reflect time, conjugate coefficients and act on field components with their prescribed reflection signs. If $F$ is a combination of positive-time measurements, the required inequality is $S((\Theta F)F)\geq 0$. Polarizing this expression gives an inner product after vectors of zero norm are removed. Completion produces a Hilbert space. Translation of an insertion farther into positive time acts by a contraction $e^{-tH}$ with generator $H\geq 0$. For the pure gauge theory the reflection estimates originate on the Wilson lattices and persist through the separated limits. (Both editions, §§23, 35, 42–45.)

The hypercubic lattice has only a finite group of axis symmetries. Full rotation covariance requires additional work. The constructed symmetric stress tensor has a local normalization. Its flux on a shell surrounding just one insertion gives the corresponding translation derivative with coefficient one. The angular version also has a distant boundary term. Reflection estimates available in different coordinate directions, together with stress conservation, control that term. Relations obtained for points on an axis can then be extended to the separated configurations by the local identities. The emerging continuous rotations are needed to turn Euclidean covariance into Lorentz covariance on the real boundary. (Both editions, §§31–32, 36–41.)

An infinite-volume expectation can mix several vacua. The authors compress bounded operators for time slabs to the zero-energy subspace. The resulting commutative algebra describes the values of distant clusters. A character $\alpha$ is a multiplicative scalar evaluation on this algebra. Applying one character to the elements representing *all* clusters produces a new hierarchy $S^\alpha$. A mixture can have a nonzero variance for a quantity recording the vacuum even when each individual vacuum gives it a fixed value. The same character for all measurements is essential for a consistent state. (Both editions, §§42–44.)

Selecting a state could in principle erase a local field that the mixture detects. The reflected probe estimates control arbitrarily many copies of each fixed pattern. This strengthens detection enough to preserve each nonzero pure gauge field in every character phase. A further argument gives a unique translation-invariant vacuum *within* each such phase. Distinct characters can still give distinct phases. In particular, a proof of a one-dimensional space of invariant vectors leaves a spectral question about how close positive energies can come to that space. (Both editions, §§44–46.)

For strictly ordered Euclidean times, the gaps appear as positive arguments of the heat semigroup. Giving the gaps complex values with positive real parts yields holomorphic correlation functions. The authors bound their growth as these damping parameters vanish together. The boundary values exist as tempered distributions and can be tested on smooth, rapidly decreasing real-time functions. Smeared fields and their products act on the common dense domain they generate from the vacuum. Continued rotations give proper orthochronous Poincaré covariance. The joint energy-momentum spectrum lies in the closed forward cone. The boundary values from opposite orderings agree at spacelike separation, which gives local commutativity. These properties constitute the relativistic theory in each pure gauge phase. (November, Thm. 4.2 and §§45–48.)

# Resolving a small cluster of fields

Hold an exterior field at a fixed positive distance from $x$ and place several fields at $x+r y_i$. The dimensionless points $y_i$ describe a separated shape while $r$ shrinks the cluster. From the exterior, the cluster is detected through the local fields it can create near $x$. Wilson's operator product expansion (OPE) assigns coefficients to those fields. A meaningful expansion must specify how an error is measured, how many fields are retained and which exterior tests are allowed.

Let $d_i$ be the engineering weights of the inputs, $e=\sum_i d_i$, and retain output fields $O_c$ of weights $d_c\leq h$. For an exterior test $X$, the construction gives
$$
 \left\langle \prod_i A_i(x+r y_i)\,X\right\rangle
   = \sum_{d_c\leq h} C^c_{\boldsymbol A}(r,y)
                   \langle O_c(x)X\rangle
     + E_h(r,y;X).
$$
Here $h$ is fixed before $r$ is sent to zero. On the specified compact sets of separated shapes and for the stated exterior tests the estimates take the form
$$
 |C^c_{\boldsymbol A}|\le C r^{d_c-e}(1+|\log r|)^K,\qquad
 |E_h|\le C_X r^{h+1-e}(1+|\log r|)^K .
$$
The constants and log powers may depend on the fields, the weight bound and the tests. Raising $h$ improves the power of $r$ in the remainder. Only finitely many terms are involved at any chosen $h$. (Both editions, §§49–50, 67–68, 77.)

One can see how to determine these coefficients without referring to a formal product of distributions at the same point. Choose exterior measurements that distinguish a basis of the finite output space. First measure each basis field at $x$ against each exterior probe. Those answers are the columns of a matrix. Next measure the entire cluster against the same probes. A proposed coefficient vector must predict these latter readings when multiplied by the matrix, to the accuracy of the omitted remainder. Subtracting the contributions already fixed at lower weights makes the prescription compatible as the weight bound increases. In November this argument also controls the perturbative comparison of the entire finite output field. (November, Prop. 50.1 and Prop. 71.3.)

The coefficients are common to the unselected hierarchy and every character phase constructed from it. Vacuum dependence can still enter through the expectation of an output field. In pure gauge theory the first nonconstant gauge-invariant physical fields occur at weight four. The unit has expectation one in every normalized state, so its contribution cancels in a difference of two phases. In the fields normalized at measuring length $r$, November bounds this difference by $O(r^\gamma)$ for every fixed $0<\gamma<4$, at separated rescaled shapes in the same hierarchy. The statement refers to short distances and a particular measuring frame. Two phases that agree to this accuracy there can differ at macroscopic distances. (November, Cor. 71.2.)

More than one cluster can shrink. Suppose two points first approach each other, and their pair is then brought near a third point. At well-separated scales one applies the two expansions successively and keeps track of both remainders. The result is an estimate indexed by the tree of clusters, with separation conditions on distinct branches. Coincident configurations require a different operation because a singular function on separated points can have several extensions as a distribution. The manuscripts give prescriptions for specified Euclidean contact extensions and state conditions on the nested tests. Physical normalization at separated points alone leaves freedom to add a distribution supported on a collision. (Both editions, §§72–77, 90. November, Cor. 73.3.)

# Matching the short-distance calculation

A controlled OPE at fixed weight and a perturbation series at fixed order answer different questions. The weight cutoff limits the local fields used to replace a cluster. The perturbative order limits the accuracy with which one calculates a coefficient or a rescaled correlation as the measuring scale $\mu=1/r$ increases. An additional choice is necessary even to compare two calculations at the same $\mu$. Both the coupling and each composite field need units. A finite redefinition of either changes the numerical coefficients beyond the leading terms.

The authors start in position space. They choose separated measurements that fix the field coordinates and give a coupling observable with a nonzero first-order response. The free reflected measurements make the systems for the field units invertible. For the coupling the relevant test is a connected three-point function involving a cubic curvature insertion and two quadratic ones of specified dualities. The sign and size of its first coupling-dependent term distinguish nearby weak couplings. This supplies a physical normalization for comparing a formal calculation about a flat connection with the field system constructed from the lattice measure. (Both editions, §§53–55, 58–65.)

There are three objects in the comparison. The exact lattice integrals give physical continuum correlations. Formal expansion of the Wilson integrals, with the necessary gauge and long-distance regulators, gives lattice diagrams. Dimensional regularization and modified minimal subtraction, denoted by $\overline{\mathrm{MS}}$, give conventional continuum diagrams. Controlling the errors in successive block integrations relates the first two. A comparison of the diagram kernels and their local counterterms relates the last two. In particular, removing a short-distance regulator in a diagram leaves the behavior of distant internal vertices to be checked. The two removals are treated for the separated insertions used to normalize the theory. (Both editions, §§59–71, 78–87.)

A single formal change of coupling and a compatible family of finite field changes align the calculations. The field changes preserve engineering dimension in the final prescription. The maps apply throughout the allowed position configurations and throughout the character phases of a given hierarchy. If labels could be changed anew at each position, agreement of an isolated reading would have little predictive content. Here measurements used to fix the units determine the answers for other separated shapes and for the OPE coefficients probed there. November explicitly uses one volume subsequence for the physical hierarchy and the auxiliary data entering these comparisons. (November, Prop. 69.1, Thms. 71.1 and 87.1.)

Let $g$ denote the exact measured coupling in the position scheme. At high measuring energy one has, in the source normalization,
$$
 g(\mu)\sim(2b_0\log\mu)^{-1/2},\qquad
 b_0=\frac{11 C_A}{48\pi^2}.
$$
For fixed engineering weights, a fixed output horizon and each fixed integer $q$, the difference between the measured quantity and its expansion through order $q$ is $O(|g|^{q+1})$ on the specified compact separated shapes. Fixed orders of shape differentiation are allowed. An asymptotic estimate at each $q$ leaves the growth of its constants with $q$ open. Thus summability or convergence of an infinite series at a fixed physical coupling would be a further result. (November, Thm. 4.2, part 5.)

**A two-point test of interaction.** Take the trace of the normalized stress tensor and subtract its expectation. Write the resulting field as $\Theta_c$. At zero spatial displacement and Euclidean time separation $s>0$, the manuscripts find
$$
 \langle\Theta_c(s,\mathbf 0)\Theta_c(0)\rangle
       \sim A\,s^{-8}\,[\log(1/s)]^{-2},\qquad s\downarrow0,\quad A>0 .
$$
Computing a nonzero leading coefficient matters. A bound by the same inverse eighth power would also hold for many free fields. Wick contractions of a finite polynomial in massless free Maxwell fields and their derivatives give finitely many powers on this ray. They cannot reproduce the nonzero inverse-logarithmic factor. The manuscripts use the trace to exclude specified vacuum- and translation-preserving identifications with free Maxwell realizations, including a stronger version under a relative locality assumption. They also derive a scaling law for the positive spectral measure of this trace at *large* momentum. The scale direction in this test is essential. A short-time asymptotic probes excitations far above the vacuum. (Both editions, Props. 92.1 and 93.1.)

# Six-flavor QCD and a measurable quark mass

The gauge integral now includes six fundamental Wilson–Dirac species. At each cutoff every observable is evaluated with the same gauge action, all six fermion factors and the same denominator. Integrating a Dirac species with no external sources gives its determinant. Correlations with quark insertions also carry fermion kernels with their spin, color, flavor and signs. Reusing a pure gauge expectation for those insertions would change the theory. In particular, the determinant contributes to the running of the gauge coefficient. The block integration must follow the inserted fermions as well as this change in the vacuum weight. (Both editions, §§95–101.)

Tuning all masses to be equal supplies a reference trajectory. A traceless flavor perturbation then separates them. The authors must make the splitting resolvable at the reference scale and also control the normalized partition function at the stopping scales of the finite systems. They choose a splitting within the allowed family using analytic estimates. Its bare parameters can depend on cutoff and box. One sequence of finer lattices and larger periods gives the separated readings used for the physical fields and the mass test. The existence statement supplies a positive, pairwise unequal mass vector. It does not prescribe six experimental values or prove that every six-tuple is attained. (November, Thm. 96.1 and §§102–104.)

There are many color singlets even though a single quark carries color. A meson can be represented by a color-contracted quark bilinear. A baryon using three different flavors has a color tensor proportional to $\epsilon_{ijk}$ and odd fermion parity. A reflected short-distance matrix distinguishes the surviving independent combinations. Grassmann interchange gives a minus sign when two odd fields are exchanged. This sign survives as the graded locality rule at spacelike separation in the relativistic theory. The existence of a nonzero baryon field supplies an operator and its correlations. Determining whether a stable one-baryon particle gives an isolated spectral contribution requires long-distance information. (Both editions, §§104–107, 112–114.)

**Reading a mass from a current.** Fix a reference-scale normalization of the off-diagonal axial current $A_\mu^{ab}$ and pseudoscalar density $P^{ab}$ for flavors $a\ne b$. Use a separated, reflected pseudoscalar as a probe $X$. At a placement with a nonzero denominator the coefficient in the current identity can be read as
$$
 b_{ab}=
 \frac{\langle(\partial_\mu A_\mu^{ab})\,X\rangle}
      {\langle P^{ab}X\rangle}.
$$
The identities of the physical quotient justify reading the same coefficient with suitable probes. Reversing the flavor pair leaves $b_{ab}$ unchanged. The off-diagonal vector coefficient has the opposite exchange symmetry and measures a difference in the appropriate scalar units. These are reference-scale measurements of renormalized mass parameters. A meson energy would instead enter the long-time decay of a meson correlation. (Both editions, §108.)

In October, the six chosen pairs are $12,13,23,14,15,16$. The triangle of the first three flavors determines them separately, for instance
$$
 m_1=\tfrac12(b_{12}+b_{13}-b_{23}),\qquad
 m_j=b_{1j}-m_1\quad(j=4,5,6).
$$
The other two triangle masses follow by permuting its indices. This definition uses exactly six readings, and the nine unused pairs give consistency tests. In November every one of the fifteen unordered pairs has equal weight. The masses minimize $\sum_{a<b}(b_{ab}-m_a-m_b)^2$. With $t_a=\sum_{b\ne a}b_{ab}$ and $T=\sum_{a<b}b_{ab}$ the solution is
$$
             m_a=\tfrac14\,t_a-\tfrac1{20}\,T .
$$
This is a change in how the observable is defined. Even perfect knowledge of the fifteen coefficients does not make the two prescriptions algebraically identical for inconsistent pair data. (October and November, §108, eqs. 108.12–108.15.)

The November construction controls the discrepancy of each raw coefficient from the sum of the corresponding reference masses. The bound is small enough compared with both the smallest mass and the smallest splitting that the fitted masses are positive and pairwise distinct. After the fit, finite positive factors fix the pseudoscalar and scalar units separately in each channel. In these units the separated Ward identities become
$$
 \partial_\mu A_\mu^{ab}=(m_a+m_b)P_{\rm ren}^{ab},\qquad
 \partial_\mu V_\mu^{ab}=(m_a-m_b)S_{\rm ren}^{ab}.
$$
The order matters. The authors calibrate the currents and densities first, read the coefficients, fit the masses, and only then apply the finite density factors. Imposing exact additivity in the original density units would be a stronger condition than this result. (November, Prop. 108.1.)

The use of an ordinary unadjusted Wilson pion field is a further question. Its finite-spacing axial identity contains a Wilson-term remainder. One must retain a nonvanishing denominator, make the subtracted remainder vanish with every appropriate separated spectator, and compare the surviving coefficient with the calibrated one on the same limit. A ratio with one probe can give a number while leaving a putative local field identity untested on other probes. November states sufficient conditions for the ordinary-field conclusion. That upgrade remains conditional. (November, Prop. 108.3.)

A mass unit and a field unit play different roles in this measurement. Rescaling $A$ by $c$, $P$ by $d$ and the spectator by $k$ multiplies the Ward numerator by $ck$ and the denominator by $dk$. The measured coefficient therefore changes by $c/d$. The spectator normalization cancels, while the relative field normalization remains. Specifying those units removes the ambiguity. Reversing $a$ and $b$ leaves the axial numerator related by charge conjugation to the same pair reading. In the vector channel the sign reverses, just as the mass difference does. These elementary checks explain the use of unordered pairs for one fit and ordered signs for the other identity. (November, §§95, 108.)

# Momentum exchange in the QCD vacuum

How could gauge-invariant measurements tell whether the quarks and gauge field interact? The divergences of their partial stress tensors answer this question. If the gluons and six quark species were independent, each of the seven sectors could carry its own conserved stress tensor. In the coupled theory a sector may give momentum to another, with only the common translation current conserved. The comparison can be made using local operators because a nonzero divergence in the physical quotient has a nonzero correlation with a separated witness.

The relevant linear map takes a symmetric tensor field to its divergence, after imposing the equations of motion. Its domain in the theorem is the flavor-neutral, charge-conjugation-even symmetric tensor system through engineering weight four. A constant identity tensor shifts the vacuum energy and always has zero divergence. Modulo that direction, the conserved subspace is one-dimensional. In the specified field systems the divergence rank rises from fourteen in the decoupled calculation to twenty in QCD. The difference of six accounts for the lost independent stress directions. The result concerns a stated symmetry and weight sector. Its proof does not require classifying all conservation laws of all dimensions. (November, §§109–110, 141.)

There are two steps between counting a conserved direction and obtaining the stress tensor of the relativistic theory. The direction needs a normalization that translates *both* gauge and matter observables. Integrating its flux on a shell around an insertion fixes that normalization. The angular identities and large-distance stress estimates must also recover rotations with the same action on the sectors. Component selection is then carried out while retaining the local fields. The resulting vacuum correlations give graded-local relativistic fields and a unique invariant vacuum in a selected component. A color singlet carrying baryon number can therefore belong to the same spacetime theory in which the mass coefficients and momentum transfer were measured. (Both editions, §§110–114.)

# Two regulators for chiral SU(5)

A Weyl fermion supplies a new finite-cutoff problem. With vectorlike matter one has both chiralities and can pair determinant factors in ways unavailable to a single handed representation. In the overlap description for chiral matter, the fermion amplitude involves a filled subspace of a Hermitian lattice kernel. A choice of orthonormal basis for that subspace determines its exterior product only up to a phase. An expectation integrates amplitudes from *different* gauge configurations, so a link-dependent phase matters even in a normalized gauge observable. Selecting it separately in a numerator and denominator would destroy their common origin.

Each generation has the conjugate fundamental $\overline{\boldsymbol 5}$ and the antisymmetric two-index representation $\boldsymbol{10}$. Their cubic gauge anomaly cancels. This is a necessary compatibility of the gauge transformation law. The cancellation is a statement about color traces. It does not supply by itself a local phase prescription over the allowed gauge configurations, a nonzero integrated denominator or a positive continuum reflected norm. Both manuscripts address these additional requirements. (October, §§116–120. November, §§115–117, 123–125.)

**The October construction.** The first manuscript treats one generation and three generations as separate theories. It uses a mixed-resolution regulator, an auxiliary singlet per generation, pairing fields taking values on a sphere, and a layer representation of the fermions. The pairing supplies a skew form on the occupied modes. Its Pfaffian gives an orientation relative to the determinant line. The phase and the auxiliary averages belong to the finite prescription used for insertions. The layer limit is taken at fixed finite cutoff and period in the order specified by the construction. Later selections produce continuum correlations of even, gauge-invariant local fields. (October, Thm. 116.1 and §§118–125.)

October follows the stress of the gauge sector and of the two matter species through these limits. In its specified tensor and vector channels, four singular values of the normalized divergence map stay of order one and two are of order $g$ at sufficiently short scales. The small directions correspond to stresses that become separately conserved in the decoupled limit. A coupling can consequently be defined from the inverse squares of the nonzero singular values with the prescribed normalization. Its inverse square grows logarithmically with inverse length with the coefficient predicted from the gauge and matter determinants. October also gives an oriented three-current measurement sensitive to Weyl handedness. These are results of its own regulator and its own choices of fields. (October, §§139–149, especially Prop. 147.6.)

**The November construction.** The new Part VII fixes three generations and uses an overlap amplitude on plaquette-admissible fields. The gauge mesh is twice as fine as the matter mesh. A fermion transport between adjacent matter sites sees the product of two gauge links. Admissibility gives the Hermitian Wilson kernel a band gap that controls the occupied-space projection at this regulator. This gap is a property of the auxiliary kernel defining chirality. The physical mass-gap question concerns the Hamiltonian of the reconstructed continuum theory.

For an orthonormal matrix of occupied columns $W=(w_1,\ldots,w_k)$ and a local pairing with skew matrix $C$, the oriented vector has the form
$$
   \operatorname{Pf}(W^* C\overline W)\,
                    w_1\wedge\cdots\wedge w_k .
$$
Changing basis by a unitary matrix gives opposite determinant phases in the two factors. Their product is basis independent. On allowed pairings the Pfaffian is nonzero. The authors compare phases along paths of pairings and use the additivity of the logarithmic change to average the relative phase angles. The resulting prescription assigns an occupied state to each admitted gauge field. It is this state that enters the common chiral integral. (November, eq. 115.1 and §§116–119.)

Even with this prescription, the partition function involves a complex amplitude. A local upper bound on its absolute value cannot rule out cancellation on integration. The authors establish a lower bound for a compensated partition function on the selected finite histories and choose reference parameters and volumes that allow normalized measurements there. The numerical reference inverse coupling can be chosen above any stipulated lower bound. The theorem asserts the existence of a suitable common value, a sequence of cutoffs and periods, and a vacuum component carrying the stated readings. In particular its quantifiers differ from the full fixed-period mesh limits proved for pure gauge theory. (November, Thm. 115.1 and §§122–124.)

Reflection positivity also needs its own argument. On auxiliary data the two reflected halves of an even fermionic observable can be paired as a squared norm. A comparison transfers the result to the limiting chiral expectations for positive-time observables supported away from the reflection plane. Thus the continuum construction has a positive inner product on the even observable system used for reconstruction. Local generators through engineering dimension four give separated correlations of every finite order. A fifth-weight space helps test stress conservation. The same selected vacuum supports the stress tensor and the chiral and mixed measurements below. (November, §§125, 129–137, 140.)

The choice of component in November is coordinated across the different observables. First the mean hierarchy supplies the stress identities and enough covariance to analyze the vacuum components. Clustering and reflection transfer the required identities to a set of full component measure. A separate lower bound for the mixed current and gauge measurement identifies a set of positive component measure on which the signal survives. The two sets intersect. Choosing one character in that intersection puts the stress tensor, handedness tests and direct gauge–matter signal in one and the same theory. Taking a separate favorable component for each measurement would lose this conclusion. (November, §§133–140.)

# Reading handedness and coupling from singlets

The representation written into a regulator is a choice of input. To establish handedness of continuum observables, one needs a correlation whose value is sensitive to that choice. In November the authors use gauge-invariant currents that change generation while staying inside one color representation. Use transitions $1\to2$, $2\to3$ and $3\to1$. In the free short-distance reference the generation indices require a cyclic Wick contraction. Its color trace supplies a positive multiplicity. With three current components and an oriented triple of positions fixed, switching Weyl handedness reverses the sign of the relevant real spin contraction.

The measured triple is taken at one fixed separated shape, with all its physical distances scaled down along the selected comparison sequence. The errors in comparing the renormalized currents with the reference contraction can be made smaller than its nonzero magnitude. The real part therefore has the left-handed sign. The test is performed separately for $\overline{\boldsymbol 5}$ and $\boldsymbol{10}$ in the same vacuum. It uses the three-generation cycle and should be distinguished from the test given for the October one-generation theory. (November, §138 and Thm. 115.1.)

A second question concerns the dependence between matter and links. The November text first studies six currents, one for each cyclic transition in each representation. Some bilinears include transport joining their endpoints. Their connected two-point matrix has a positive-definite Hermitian part for suitable smearings at spacelike separation. A product of the link marginal with the uncontracted fermion marginal on the measuring lattice gives zero in these channels because a local color rotation kills an unmatched endpoint. In the joint expectation the link transforms as well, and the color contraction survives. A seventh channel built from squared curvatures can be included. This comparison makes the product of marginals an explicit test of factorization. (November, §139, Props. 139.5 and 139.8.)

The most direct mixed test uses two fields with distinct microscopic origins. The matter current $j_\mu$ is specified at one calibration scale by an on-site, link-independent bilinear selecting the first generation of the $\boldsymbol{10}$. The gauge pseudoscalar $q_*$ uses plaquette curvatures in complementary planes. The species Ward identity relates a current divergence to this gauge quantity, whose short-distance fluctuations survive. After choosing the vacuum in which the mixed signal persists, there are two spacelike-separated open regions, a sign $\sigma$, and a constant $d>0$. For all smooth nonnegative unit-integral tests $f,h$ supported respectively in those regions,
$$
 \sigma\,\operatorname{Re}\!\left(
    \langle j_\mu(f) q_*(h)\rangle-
    \langle j_\mu(f)\rangle\langle q_*(h)\rangle
                       \right)\ge d .
$$
The gauge one-point function here vanishes. The lower bound holds for the Euclidean and the corresponding relativistic measurements in this selected vacuum. Fixing the regions first and allowing all such smearings makes this stronger than one accidental nonzero number for one specially tuned pair of tests. (November, Prop. 139.10 and Thm. 115.1.)

The same tuned histories measure the change in the fitted inverse squared coupling over long ultraviolet intervals. In the conventional one-loop normalization with $T(\boldsymbol 5)=1/2$ and $T(\boldsymbol{10})=3/2$, the coefficient is
$$
  \frac{11}{3}\,5-\frac{2}{3}\,3
          \left(\frac12+\frac32\right)=\frac{43}{3}.
$$
The second term is the screening from the three *Weyl* generations. The fitted lattice coefficient uses the inner product $-\operatorname{tr}_{\boldsymbol 5}(XY)/5$. For a fitted increment $z$ across $m$ blocks of ratio $L$, Proposition 122.1 converts to the displayed conventional units by multiplying $z/(m\log L)$ by $4\pi^2/5$. The theorem estimates increments averaged over sufficiently long intervals sufficiently far into the ultraviolet, uniformly over the selected periods and cutoff depths containing the interval. A slope for an arbitrary single step, or a running law all the way to infrared scales, would be a different assertion. (November, Prop. 122.1 and Thm. 115.1.)

# What the construction leaves to measurement

The four-dimensional lattice provides the common starting point, but each conclusion can be stated as an experiment with particular inputs. To test the pure gauge OPE, fix exterior fields and shrink a separated cluster. To test the QCD mass scheme, compare a divergence with a pseudoscalar at a fixed reference length in the full six-flavor expectation. To test November chiral SU(5), measure an oriented current triple at short distance and use a current and a gauge pseudoscalar in two fixed spacelike regions. Each result specifies how to hold the normalization, continuum hierarchy and vacuum fixed across the measurements being compared.

A spectral gap calls for a different experiment. One must establish a common positive lower bound on the energy of every excitation orthogonal to the vacuum in the theory under consideration. Positivity already locates the spectrum in the forward cone. Vacuum uniqueness within a phase identifies the invariant vector. Neither assertion determines whether positive energies accumulate at zero. The trace asymptotic measures high energies, and the quark masses are parameters read from calibrated Ward identities. The question of a first positive excitation in pure Yang–Mills remains distinct from all these results. (November, Thm. 46.1, Prop. 92.1 and §141.)

## The two manuscripts

Section numbers in the text refer to the following archived manuscripts. The October title page and the November title page give the statements in their authors' own terms. The theorem references identify the qualifications needed when comparing them.

- *A Euclidean construction of four-dimensional Yang–Mills fields*, circulated 27 October 2026, 1,149 pages. Pure gauge Theorem 4.2, massive QCD Theorem 96.1 and chiral SU(5) Theorem 116.1. [October manuscript and provenance](https://github.com/yang-mills-group/OpenAI-informal-20261027).
- *Continuum Yang–Mills theory*, received 15 November 2026, 1,147 pages. Pure gauge Theorem 4.2, massive QCD Theorem 96.1 and three-generation SU(5) Theorem 115.1. [November manuscript and provenance](https://github.com/yang-mills-group/OpenAI-informal-20261115).
