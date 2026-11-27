\clearpage
\appendix

# The Yang–Mills mass gap

The two manuscripts report the construction of a Hamiltonian in each selected pure gauge vacuum. They identify its zero-energy states and give a quantitative upper bound on the spectral weight just above zero. Why does that still leave the mass gap unresolved? This appendix follows the actual estimate far enough to answer the question. It also gives a sufficient condition, expressed as a Euclidean measurement, for completing the missing part of the argument.

## The spectral question with units restored

Let $\mathcal H$ be the Hilbert space in one vacuum phase, $\Omega$ its normalized vacuum, and $K$ the nonnegative generator of translations measured in inverse time. We choose $c=1$ and keep $\hbar>0$. Physical time evolution is $e^{-itH_{\rm phys}/\hbar}$, with $H_{\rm phys}=\hbar K$. Euclidean time evolution is $e^{-sK}$, $s>0$. Write $P_0=\boldsymbol 1_{\{0\}}(K)$ for the projection onto all zero-frequency states. The reconstructed phase has $P_0\mathcal H=\mathbb C\Omega$. These definitions identify the operator, its units and its state before asking about a gap.

A positive gap in frequency units means that some $\delta>0$ satisfies
$$
       \boldsymbol 1_{(0,\delta)}(K)=0,
       \qquad\text{or equivalently}\qquad
       \operatorname{spec}K\subset\{0\}\cup[\delta,\infty).
$$
For a nontrivial excitation space the largest admissible threshold is $\delta_*=\inf(\operatorname{spec}K\setminus\{0\})$, where the infimum can be zero. In physical energy units the gap is $\Delta_*=\hbar\delta_*$. A positive threshold need not be a one-particle eigenvalue. The spectrum above the vacuum can begin with a continuum. The finiteness of the threshold excludes the vacuous theory whose entire Hilbert space is its vacuum. This is the spectral property in the Yang–Mills problem formulated by Jaffe and Witten. [Jaffe and Witten, *Quantum Yang–Mills Theory*, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf)

Lorentz covariance supplies joint energy-momentum spectrum in the closed forward cone $p^0\ge|\mathbf p|$. Points arbitrarily close to the cone tip satisfy that constraint. A massive orbit with invariant frequency-mass $\mu>0$ has energies down to $\mu$ in its rest frame. A massless orbit can be boosted arbitrarily close to zero. More generally the definition above makes sense directly through a spectral projection and requires no assumption of isolated particles or asymptotic completeness. That is important for a theory initially given by local gauge-invariant correlation functions.

There are three different possible statements about the same Hamiltonian. It can have nonnegative spectrum, a one-dimensional eigenspace at zero, and a vacuum eigenvalue isolated from the rest of its spectrum. Each of the first two has a natural construction in the manuscripts. Reflection positivity supplies a nonnegative generator. The ground-algebra argument in a phase identifies the vacuum line. Isolation is quantitative and concerns the location of the *support* outside that line. A bound on the dimension of the kernel counts states at one point and is consistent with every neighborhood of that point containing additional spectral support.

## A Euclidean characterization one can try to prove

For a compactly smeared word $A$ in the fields let $\psi=A\Omega$, and let $\nu_\psi(B)=\langle\psi,\boldsymbol 1_B(K)\psi\rangle$. These finite positive measures are the spectral readings of local experiments in the vacuum. Since words applied to the vacuum span a dense space, vanishing of all their readings on one fixed interval implies that the projection on that interval is zero. Indeed $\nu_\psi(B)=\|\boldsymbol 1_B(K)\psi\|^2$. A bounded operator which vanishes on a dense set vanishes on the Hilbert space.

The connected Euclidean reading of a word and its reflected adjoint at time separation $s$ is
$$
 C_\psi(s)=\langle\psi,(e^{-sK}-P_0)\psi\rangle
          =\int_{(0,\infty)}e^{-s\omega}\,d\nu_\psi(\omega).
$$
In a phase, subtracting $P_0$ is just subtracting the product of vacuum expectations. For a state mixing phases, subtracting one rank-one projection could leave a zero-energy contribution. The distinction matters even at infinite time. In a finite box the use of a corresponding vacuum transfer matrix or an appropriate vacuum projection is likewise part of the experiment.

**Gap criterion.** A frequency gap of size at least $\delta>0$ is equivalent to the following estimate on a dense linear set of words. For the *same* $\delta$ and each word vector $\psi$ there are finite constants $B_\psi$ and $s_\psi$ such that
$$
           0\le C_\psi(s)\le B_\psi e^{-\delta s}
                          \qquad(s\ge s_\psi).
$$
If a gap exists, the spectral theorem gives this inequality with constant $\|(1-P_0)\psi\|^2$. Conversely choose $0<b<\delta$. Positivity of the measure gives
$$
  e^{-bs}\,\nu_\psi((0,b])\ \le\ C_\psi(s)\
                       \le B_\psi e^{-\delta s}.
$$
Multiplying by $e^{bs}$ and sending $s$ to infinity shows that the spectral weight in $(0,b]$ vanishes. Let $b$ increase to $\delta$ and use density to remove dependence on $\psi$. This proves the criterion. The exponential rate must be common to the words. Allowing a different rate for each word permits excited states with smaller and smaller thresholds as new probes are added.

One can express the difference in terms of an operator norm. For $K\ge0$ the operators $e^{-sK}$ always converge *strongly* to $P_0$, by dominated convergence in each vector's spectral measure. If $\delta_*>0$ then $\|e^{-sK}-P_0\|=e^{-s\delta_*}$. If positive spectral values accumulate at zero, the same norm is one at every finite $s>0$. For a fixed vector the two statements can look much closer than these norm values suggest. Very low-frequency states may have minuscule overlap with that particular vector. A test on an operator that barely excites them can appear to decay rapidly over a long interval.

## The small-energy argument in the manuscripts

Section 46.4 works with compactly smeared word polynomials in one character phase. With constants depending on the word but uniform in the character, its central estimates are
$$
 \nu_{A\Omega}\{0<\omega\le w\}\le C_Aw^2\quad(0<w\le1),
 \qquad
 0\le C_{A\Omega}(s)\le C'_A s^{-2}\quad(s\ge1).
$$
These are equations (46.4)–(46.5), October p. 390 and November p. 391. We write $w$ for the upper frequency of the band, so its physical energies satisfy $0<E\le\hbar w$. The upper endpoint can approach zero continuously. (October and November, §46.4.)

The proof uses spatial locality in an essential way. Translate a word $A$ by $(t,\mathbf x)$ and take the vacuum expectation of its commutator with $A^*$. Its energy-momentum representation is a difference of terms with opposite signs of frequency. One time derivative at zero changes the critical sign, producing two nonnegative energy-weighted measures in the spatial Fourier representation. Local commutativity makes the position-space derivative vanish outside a spatial ball determined by the compact supports. Norm bounds for $A\Omega$ and its fixed time derivatives control its magnitude. Testing at momenta $|\mathbf p|$ of order $w$ now yields a bound of order $w^3$, the volume of a spatial momentum ball in three dimensions. Cone support ensures that the shell $w/2\le\omega\le w$ is covered. The energy factor on this shell is at least $w/2$, hence the shell mass is at most a constant times $w^2$. Summing the dyadic shells down to zero gives (46.4). The factor of $w$ dividing the momentum-volume bound is exactly why the estimate has a power two. (November, §46.4, pp. 390–391.)

The heat bound follows by a short integration that also fixes its interpretation. Put $F(x)=\nu_\psi((0,x])$. Positivity and the identity $e^{-s\omega}=\int_\omega^\infty s e^{-sx}\,dx$ give
$$
 C_\psi(s)=s\int_0^\infty e^{-sx}F(x)\,dx
 \le C_A s\int_0^1 e^{-sx}x^2\,dx+\|\psi\|^2e^{-s}.
$$
The first term is at most $2C_A/s^2$ after the change of variable $y=sx$. A nonzero atom at zero would never enter $F$ as defined. Thus the estimate controls the positive-energy tail regardless of the size of the zero eigenspace at this point in the proof.

The authors next use a *different* premise about that eigenspace, obtained for almost every character by vacuum disintegration and long-time evolution. For those characters its dimension is one. At finite $s$ the heat matrix element and the vacuum expectation are continuous functions of the character. Subtract the squared vacuum expectation on the full-measure set, apply the uniform $s^{-2}$ bound and extend by continuity to the support of the character measure. That support is the entire character space. Sending $s$ to infinity identifies the zero-energy projection with the vacuum line for every character. The estimates for compactly smeared words then extend by density. This is a genuine use of a quantitative low-energy bound. Its conclusion is vacuum uniqueness *within each phase*. (November, Thm. 46.1 and §46.4.)

## An exact model of the remaining freedom

A positive measure can assign weight to every interval $(0,u]$ and still obey the stated power law. For an explicit calculation in frequency units take
$$
 d\nu_0(\omega)=\omega e^{-\omega}\boldsymbol 1_{\omega>0}\,d\omega .
$$
Its total mass is one. For every $w>0$, bounding $e^{-\omega}$ on $(0,w]$ gives a two-sided estimate
$$
       0< e^{-w}w^2/2\le F_0(w)\le w^2/2 .
$$
Thus the same word can satisfy a quadratic upper bound and excite *every* positive low-energy band. Direct integration gives $F_0(w)=1-(1+w)e^{-w}$ and $C_0(s)=(1+s)^{-2}$. The companion Lean check proves both integral bounds, total weight one and this exact heat reading. The support reaches zero and every finite-$s$ reading is strictly positive. A Hamiltonian realizing the example acts by multiplication by $\omega$ on $L^2(d\nu_0)$, with the unit vector $1$ creating this spectral measure. Adjoin one orthogonal zero-energy vacuum vector. This model has a unique ground vector, positive energy and precisely the heat asymptotic allowed by (46.5).

For comparison, translate the same probability density by a fixed $\delta>0$, taking $d\nu_\delta(\omega)=(\omega-\delta)e^{-(\omega-\delta)}\boldsymbol 1_{\omega>\delta}d\omega$. Now $F_\delta(u)=0$ for $u\le\delta$ and $C_\delta(s)=e^{-\delta s}(1+s)^{-2}$. This measure obeys the same power upper bound and has a genuine threshold. The two measures correspond to different spectral systems. They demonstrate precisely what is undecided by the inequality. Neither is presented as a constructed Yang–Mills phase. In this example $-d\log C_\delta(s)/ds=\delta+2/(1+s)$, so even a gapped continuum with no particle pole reaches its limiting effective mass only algebraically.

There is also a relativistic reason to expect the power two in a gapless example. Smear a free massless scalar field in four spacetime dimensions by a smooth compact test whose Fourier transform has a nonzero value at the origin. Its one-particle vector has mass-shell measure proportional to
$$
 |\widehat f(|\mathbf p|,\mathbf p)|^2
                   \frac{d^3\mathbf p}{2|\mathbf p|}.
$$
Integrating in polar coordinates over $|\mathbf p|\le u$ gives a leading positive multiple of $\int_0^u p\,dp=u^2/2$. The vacuum is unique, spacelike commutativity holds and the energy-momentum spectrum satisfies the forward-cone condition. Low-frequency excitations persist arbitrarily close to the tip. This example addresses the locality and spectral inputs that produced (46.4). Other parts of the Yang–Mills construction, including the trace test excluding specified free realizations, distinguish its theory from free fields. The inference from a $u^2$ upper bound to an empty interval nevertheless already fails for a relativistic theory.

## What a measured decay rate tells us

The most familiar lattice procedure estimates a decay rate from correlators at neighboring time separations. It is instructive to ask precisely what information that method can establish. Suppose $C_\psi(s)>0$ for a centered vector and choose $\tau>0$. Define
$$
 m_{\rm eff}(s;\tau)=-\frac1{\tau}
            \log\frac{C_\psi(s+\tau)}{C_\psi(s)}.
$$
For a pure spectral atom at $\omega=M$, the ratio is exactly $e^{-\tau M}$. For a general positive spectral measure it is a weighted average of $e^{-\tau\omega}$. Its weight at $\omega$ is proportional to $e^{-s\omega}\,d\nu_\psi(\omega)$, so lower frequencies become comparatively more important as $s$ grows.

Let $\omega_\psi$ be the infimum of the support seen by this particular centered vector. The ratio is at most $e^{-\tau\omega_\psi}$, hence $m_{\rm eff}(s;\tau)\ge\omega_\psi$. In the differential version $m_{\rm eff}(s)=-\partial_s\log C_\psi(s)$, differentiation gives the mean frequency in the tilted measure. Differentiating once more gives minus its variance. The effective frequency therefore decreases, and so does its average over an interval of length $\tau$. The limiting value is the lower edge actually seen by $\psi$. To see this last assertion directly, choose any $\eta>0$. There is positive weight below $\omega_\psi+\eta/2$. At large $s$ it dominates the part above $\omega_\psi+\eta$ by at least an exponential factor. Letting $\eta$ decrease gives the stated limit. The argument makes no assumption of an isolated spectral pole.

This method has two limitations pertinent to a rigorous gap. The global threshold is the infimum over all nonvacuum sectors present in $\mathcal H$ and can be smaller than $\omega_\psi$. Moreover, even when a vector overlaps the lowest channel, finite-time effective frequencies approach its edge from above. A lower bound on this measured effective frequency at one time does not give a lower bound on the global gap. A uniform *upper* bound on the correlation valid at all large times can exclude low-frequency weight, as in the gap criterion above. This reversal is one reason numerically convincing effective-mass fits do not immediately become a proof.

For an explicit example of a misleading finite window, take
$$
 C(s)= (1-\eta)e^{-Ms}+\eta(1+s)^{-2},
     \qquad 0<\eta\ll1,\quad M>0 .
$$
On a sufficiently short fixed window the readings and their logarithmic slopes are arbitrarily close to those of frequency $M$, simply by choosing $\eta$ small. At long times the algebraic tail dominates, and the spectrum seen by this very vector extends to zero. Both terms are positive Laplace transforms. Interference or cancellation plays no role. The example shows why a proof using finite measurements needs an additional estimate valid beyond the last separation tested.

## Finite volume and the order of limits

In a transfer-matrix formulation, let $a$ be the Euclidean time spacing and normalize a positive transfer operator $T$ by its vacuum eigenvalue to obtain $\widehat T$. If it acts as $e^{-aK}$ in a vacuum representation, its maximum eigenvalue on the orthogonal excitation space, or the supremum of its spectrum there, is $q_a=e^{-a\delta_a}$. The corresponding frequency threshold is $\delta_a=-a^{-1}\log q_a$. Both the spacing and the volume enter this quantity. For a fixed continuum frequency gap $\delta>0$, the per-step norm $e^{-a\delta}$ tends to one as $a\to0$. A uniform bound on the transfer in *physical* time is the relevant estimate. A fixed gap in raw eigenvalues per step would assert a much stronger scaling law. On a finite time torus one must also pass from periodic trace expectations to the vacuum or control the winding contributions before using the spectral formula in this form.

As an elementary finite-volume diagnostic, put frequencies $2\pi|\mathbf n|/R$ on a periodic spatial box and keep the zero mode separate. The least nonzero frequency at each finite $R$ is $2\pi/R$. It is positive in every box and tends to zero as the box grows. Alternatively, add a mass frequency $M>0$ and use $\sqrt{M^2+(2\pi|\mathbf n|/R)^2}$. When a rest excitation is present, the threshold stays $M$. These are free dispersions illustrating two mathematically different volume behaviors. A proof at one box, even on an arbitrarily fine mesh, does not distinguish them.

There is a sufficient way to transport a finite-regulator estimate to a constructed continuum hierarchy. For the fixed dense family of centered words, assume that at each fixed physical separation the reflected vacuum readings converge to the continuum ones on the chosen sequence. Assume in addition an upper bound $C_{\psi,a,R}(s)\le B_\psi e^{-\delta s}$ throughout the physical-time windows of this sequence, for one $\delta>0$, with $B_\psi$ independent of the cutoff and period. Every fixed sufficiently large $s$ must eventually lie in a window where this inequality holds. Then the same inequality holds for the limit at that $s$. Apply the continuum gap criterion to obtain the gap. If finite-volume centered states converge only to a mixture of vacua, the limiting vacuum subtraction needs separate justification. Indeed, if $S=\int S^\alpha\,d\pi(\alpha)$ is the vacuum disintegration, the mean reading centered by its scalar expectation equals $\int C_A^\alpha(s)\,d\pi+\operatorname{Var}_\pi(S^\alpha(A))$. Both terms are nonnegative. A decaying mean bound forces the variance to vanish for that word. Passing a common exponential rate from mean to every character would also require a common dense family, spectral control and continuity in the character.

The logical order is useful. One may take the continuum limit at each fixed $s$, preserving a uniform bound, and *then* take $s$ large in an already constructed hierarchy. One does not need uniform convergence of the measured correlations themselves over the entire half-line to run this implication. Conversely, knowledge of all fixed-$s$ limits without a bound on their dependence on $s$ supplies no exponential majorant. The manuscripts' capped inverse-separation bounds protect local measurements when their insertion points draw together. Once the separations exceed the reference length their right-hand side can be constant. Those estimates serve compactness and distribution theory. The retained infrared information in §46 is stronger than boundedness but remains polynomial.

## Why the trace and the matter tests do not settle the gap

The trace two-point function in pure gauge theory is a particularly good *ultraviolet* measurement because its leading nonzero logarithmic normalization survives exact construction. Its spectral limit probes $p/\mu$ as $\mu\to\infty$. To see the direction of inference explicitly, add any finite positive measure supported in a fixed bounded momentum region to the spectral measure in that test. Its contribution to the scaled reading is bounded by
$$
   \mu^{-8}(\log\mu)^2\,\|\phi\|_\infty
                        \,M_{\rm added}(\mathbb R^4)\longrightarrow0 .
$$
The additional part can carry weight arbitrarily close to zero. Thus the leading large-momentum formula alone cannot locate a threshold. This modification is a demonstration about what that one spectral observable can determine. It does not construct a second Yang–Mills theory with arbitrary added low-energy weight, which would have to satisfy locality, covariance and all the other correlation identities simultaneously. (November, Prop. 92.1, pp. 749–751.)

There is a second obstacle even if the trace channel were itself shown to have an exponential threshold. Its spectral measure covers vectors made by smearing that one scalar field. Other tensor or parity sectors can have lower excitations and vanish identically against the trace by symmetry. Cyclicity says the whole local *word* algebra acting on the vacuum is dense. It does not say that the single centered trace produces every excitation by one application. Extending a trace-sector gap to a gap of the Hilbert space would require a reason that the chosen probes control all spectral subspaces near zero. The proof of finite-dimensional rank at each fixed engineering weight is a short-distance measurement and supplies a different kind of separation.

The same caution applies to the matter theories. A QCD mass obtained by the axial Ward measurement is a coefficient in a relation between *local composite fields*, in specified current and density units. A baryon energy is the lower edge seen by a baryon two-point spectral measure, and a hadronic gap concerns all relevant gauge-singlet excitations. A positive Ward mass can coexist with very different spectral behavior among those channels. A direct or reciprocal square law in one reference scheme would constrain the fit. A pion residue or a common spectral gap requires a separate long-time measurement. In chiral SU(5) the gap of a Hermitian Wilson kernel on admissible finite gauge configurations protects its occupied band and makes an overlap phase manageable. Its operator acts on single-particle regulator modes in a specified background. $K$ acts on the gauge-invariant many-body continuum vacuum representation after integration over the backgrounds.

Likewise a connected current–gauge reading bounded away from zero on specified spacelike regions detects an interaction. The regions have fixed separation. A gapped theory can have such a nonzero reading at that separation, as can a gapless theory. To say something about a correlation length one must control an infinite family in which the distance between the regions tends to infinity in physical units. One would further need to identify the spectral channel being constrained. The November theorem carefully keeps its regions fixed while taking the lattice spacing to zero. (November, Props. 139.9–139.10.)

## Planck's constant and the scale of a candidate gap

Pure Yang–Mills has no mass term in the classical action. At large measuring frequency the quantum coupling $u=\sqrt{\hbar}g_R$ has leading flow $du/d\log\mu=-b_0u^3$, with $b_0>0$. It is instructive to integrate this leading equation and keep track of which quantities are fixed. At a reference inverse length $\mu_0$ it gives the one-loop frequency scale
$$
 \Lambda_{\rm 1\,loop}
       =\mu_0\exp\!\left(-\frac{1}{2 b_0\hbar g_R(\mu_0)^2}\right).
$$
This integration fixes the exponential dependence in the leading running model. Higher-order terms affect the conventional scale relation, and extrapolation to the strong regime is outside that calculation. Even identifying a nonzero RG scale does not show that any eigenvalue or continuum threshold of a particular theory is proportional to it. The needed assertion would take a form such as $\delta_*/\Lambda>0$ in matched units, with both quantities defined in the same constructed theory.

At fixed nonzero classical reference coupling $g_R(\mu_0)$, the displayed scale tends to zero faster than every positive power of $\hbar$. For any fixed $n>0$ and $c>0$,
$$
                  \lim_{\lambda\downarrow0}
                     \lambda^{-n}e^{-c/\lambda}=0,
        \qquad \lambda=\hbar g_R(\mu_0)^2 .
$$
Substitution $t=1/\lambda$ reduces this to the elementary domination of $t^n$ by $e^{ct}$. A perturbation series to all fixed orders is therefore compatible both with zero and with a nonzero contribution of that exponential order. A finite physical energy would be $\hbar$ times its frequency, a further factor if units are restored. No particular value of either gap follows from this observation. It explains why improving short-distance matching from one fixed order to every fixed order leaves the infrared problem substantively unchanged.

Consider now increasing $g_R$ as $\hbar$ decreases. Along $g_R=c_1/\sqrt{\hbar}$ the dimensionless reference coupling stays at $u=c_1$. Changing $\hbar$ along that curve by itself supplies no new infrared control. Along paths with $\hbar g_R^2\to0$ the perturbative parameter becomes small and the one-loop candidate scale again becomes exponentially small. Along paths with $\hbar g_R^2\to\infty$ even the weak-coupling premise of this extrapolation fails. On a *fixed finite pure gauge lattice* the normalized law in that last case tends to Haar, as the plaquette calculation shows. Section 2 distinguishes the $D>4$ plaquette obstruction from the perimeter suppression of a bare fixed-size rectangle, which already occurs at fixed bare coupling in $D=4$. Establishing a trajectory from a strong bare ensemble to the desired continuum theory requires uniform comparisons across many scales. Sending a finite number of links to Haar and removing the continuum ultraviolet cutoff are distinct limiting operations.

A frequency gap is a property of one fixed vacuum theory. To follow it as $\hbar$ changes would require common field units, a family of admissible renormalized reference couplings and a rule identifying the vacua. The authors' pure gauge construction fixes these data for its chosen trajectory. Local analytic variation at a fixed period supplies no uniform semiclassical family of reconstructed theories.

## Which uniformity would change the answer?

Two short counterexamples identify the strength missing from an estimate on a growing collection of detectors. First, let $K$ have a zero-frequency vacuum and orthogonal unit vectors $e_n$ with $Ke_n=n^{-1}e_n$. Finite linear combinations of these vectors are dense after adjoining the vacuum. For any *fixed* finite combination, its centered heat reading decays at least exponentially, with rate the minimum $1/n$ among its occupied directions. However, given any proposed common $\delta>0$, choose $n>1/\delta$. The word analogue $e_n$ then has a strictly positive spectral atom below $\delta$. The whole Hamiltonian has no gap. Exponential fits for every member of a list, even one that eventually spans a dense subspace, need a lower bound on their rates uniform in the list. This example concerns the logical quantifiers of the criterion.

There is a stronger failure even if every individual probe in an orthonormal basis passes the *same* susceptibility test. In an $N$-dimensional excitation space let the equal-time norm be $G_N(x)=\sum_i|x_i|^2$ and take the susceptibility form
$$
             Q_N(x)=G_N(x)+\left|\sum_i x_i\right|^2 .
$$
Each coordinate vector has $Q_N/G_N=2$. The vector with all coordinates one has ratio $N+1$. The positive Hamiltonian $K_N=(I+\boldsymbol1\boldsymbol1^\top)^{-1}$ realizes this form as its inverse and has lowest frequency $1/(N+1)$. Taking the direct sum over $N$ and adjoining one vacuum gives a gapless system. The checked calculation explains what a family of Euclidean measurements must control: the *largest generalized eigenvalue* of the time-integrated correlation matrix relative to the equal-time Gram matrix, including off-diagonal correlations. A common bound on just the diagonal entries is insufficient.

There is a quantitative alternative to proving exponential bounds separately for word correlations. For example, at some fixed physical time $t_0>0$ one could prove a contraction
$$
 \|e^{-t_0 K}(1-P_0)\|\le q<1 .
$$
By the spectral theorem every frequency in the excitation spectrum then satisfies $\omega\ge -\log(q)/t_0$. Conversely a gap of size $\delta$ gives this contraction with $q=e^{-t_0\delta}$. This shows how strong even a *single-time* norm estimate can be when it is uniform over the whole orthogonal complement. Matrix elements for an increasing collection of unit vectors, each with a different $q<1$, are consistent with norm one for the reason just exhibited. If one tries to prove the estimate at finite lattice spacing, a block of Euclidean time should approximate $t_0$ in unchanged physical units.

The manuscript's uniformity over characters in (46.4) and (46.5) serves a different logical purpose. It allows a finite-time inequality for a particular word to pass from almost every vacuum to all of them. It does not bound the constants $C_A$ for arbitrary normalized words, and replacing $s^{-2}$ by a common exponential rate remains necessary for the criterion. One could also pose a uniform gap over all characters of one hierarchy or over all admissible infinite-volume extractions. Those strengthenings require control across distinct vacuum theories. Even for a single character of a single constructed hierarchy, the common positive frequency threshold remains to be shown.

## The missing infrared estimate

One possible target starts directly in the selected continuum vacuum. Construct a dense set of compactly smeared, gauge-invariant word vectors. For each centered vector show that the positive-energy spectral weight below one fixed $\delta>0$ vanishes. Equivalently, prove the uniform-in-rate exponential bounds on its reflected Euclidean readings. Either assertion, with the hypotheses already supplied by the construction, proves a gap by the spectral argument above. The hard step is obtaining the common positive $\delta$ from the dynamics. The spectral theorem supplies the final implication.

A second possible target starts on the lattice. Run the integration beyond the reference length into larger physical blocks, or control the effective reference-scale measure by some other infrared argument. What is needed is a bound that is stable as the volume grows, applies to the relevant vacuum and controls a family of observables dense in the eventual Hilbert space. The original one-step induction chooses sufficiently weak coupling for its local expansion. Its estimates do not give that new long-distance induction automatically. A strong-coupling lattice expansion can be effective for a particular fixed bare parameter, while the Wilson bare inverse coupling along the continuum trajectory grows toward the ultraviolet. A bridge identifying an overlapping regime for the two arguments would itself be a substantial theorem.

The distinction also explains the relation to confinement. A Wilson-loop area law concerns a limit of extended loop observables. A spectral gap concerns all excitations of a Hamiltonian reconstructed from local vacuum correlations. Establishing a relation between them requires definitions of the relevant loop or charged sectors and estimates transporting one observable to the other. The two manuscripts' local OPE is powerful evidence about shrinking products of local fields. That is a different range of observables and scales. Massive fundamental matter, where long external flux can break by pair creation, illustrates why one should specify the theory before interchanging these questions.

An equivalent target uses a static susceptibility. For a centered vector integrate the reflected reading over all positive times. Positivity permits the order of integration to be exchanged, giving
$$
 \chi_\psi=\int_0^\infty C_\psi(s)\,ds
              =\int_{(0,\infty)}\omega^{-1}\,d\nu_\psi(\omega).
$$
The $s^{-2}$ bound already makes the long-time part finite for each of the compactly smeared words under discussion. The short-time part is bounded by the squared vector norm. For the explicitly gapless measure $\omega e^{-\omega}d\omega$ the answer is exactly one. Thus a finite susceptibility for an individual word is consistent with zero threshold. A bound $\chi_\psi\le B\|\psi\|^2$ for *all* centered vectors, with one finite $B>0$, would have a different consequence. A unit vector spectrally supported in $(0,b]$ would give $\chi_\psi\ge1/b$. Such a vector cannot exist for $b<1/B$. Taking $b$ up to $1/B$ proves a gap of at least $1/B$. Conversely a gap $\delta$ gives the uniform bound with $B=1/\delta$. It suffices to prove the bound on a dense *linear span* of centered words. On the excitation space $\chi_\psi=\|K^{-1/2}\psi\|^2$. Uniform boundedness on the span extends the restriction continuously to its closure. The graph of $K^{-1/2}$ is closed, so this extension belongs to that operator at every vector. The same bound now holds on the whole excitation space.

In a selected pure gauge vacuum the manuscripts bound the positive weight of a band of width $w$ by $C_Aw^2$ for each compact word. The proposed susceptibility test would instead exclude a whole band for the *linear span* of the words. In the Lean implication, integrability of the inverse frequency for the band-projected vector is an explicit premise. Establishing the uniform form bound from the Wilson dynamics remains open. (October and November, Thms. 4.2, 46.1 and Prop. 92.1. November, §141.)
