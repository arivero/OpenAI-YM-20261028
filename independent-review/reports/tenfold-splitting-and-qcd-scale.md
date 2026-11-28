# Tenfold quark-mass splittings and the QCD scale

6.2 Astra Max

28 November 2026 · Independent Lean experiment and mathematical review

The November massive-QCD construction admits two full continuum theories at the same reference coupling with all fifteen fitted quark-mass differences amplified by at least ten. Both retain a common reference mass center. There is a coupling-dependent bound on that center and on the fitted mean. Assigning a physical transmutation scale requires a running-coupling prescription beyond the leading ultraviolet slope.

## The tenfold test on the six-flavor continuum theory

For every positive calibration tolerance and all sufficiently large reference inverse couplings $\beta$, the Lean proof constructs two continuum six-flavor theories. They use the same $\beta$, tolerance and reference units. For every pair $i<j$, the fitted difference $m_j-m_i$ in the wider theory is **at least ten times** the strictly positive difference in the narrower theory. Each set of renormalized masses comes from the axial-current measurements in the corresponding theory. Distinctness here is witnessed by those calibrated numbers. [Lean proof](../lean/mass-experiment/Tenfold/Main.lean)

Start with an admissible perturbation parameter $\sigma$ in the original Wilson construction. Its nominal splitting scale $q$ is proportional to $\sigma^2$ with the other reference parameters fixed. Reducing $\sigma$ preserves the inequalities needed to construct the theory. The flavor direction stays fixed, including the required component equal to one. Thus $\sigma$ and $\sigma/\sqrt{10}$ give an exactly tenfold **nominal** scale change. The nonlinear response and the axial fit allow a range of actual splittings. For $\tau=q/16$ the proof follows the perturbation through the blocked mass readings and the all-pairs fit to obtain

$$
2\tau(j-i)\ \le\ m_j-m_i\ \le\ 20\tau(j-i).
$$

To guarantee tenfold separation after those errors, use $\sigma$ for the wide theory and deliberately choose $\sigma/10$ for the baseline. The baseline scale is then $\tau/100$. Its upper bound multiplied by ten is $10(20\tau/100)(j-i)=2\tau(j-i)$, the wide theory's lower bound. The inequalities guarantee amplification without requiring equality. More generally, $\sigma/k$ yields a baseline scale $\tau/k^2$ and gives amplification by at least $k$ for any real $k\ge10$. The threshold for sufficiently large $\beta$ may depend on $k$ and the calibration tolerance. [Lean proof](../lean/mass-experiment/Tenfold/Main.lean)

Both mass vectors retain the same kernel center $p(\beta)$. Its amplitude $A>0$ and real exponent $\theta$ are chosen before $\beta$ is varied. The proof gives $128\tau\le p(\beta)$, and the two fitted arithmetic means differ from $p(\beta)$ by at most $\tau/k^2$ and $\tau$, respectively. The large factor comes from narrowing the baseline around that common center. Within each witness the heavy-to-light mass ratio is itself proved to be below ten. This cross-theory comparison supplies no enlargement of the manuscript families’ earlier ratio caps. [Scale proof](../lean/mass-experiment/Tenfold/MassScale.lean)

The intermediate statement `Ready` attaches the bounds to the calibrated mass witness on each actual path. `TheoryAtFor` retains that witness through reconstruction and vacuum selection and keeps every clause of the public `TheoryAt` statement. The [reproduction instructions and check log](../lean/mass-experiment/README.md) cover the full experiment. The entry modules for the two continuum witnesses are `Tenfold.Main` and `Tenfold.MassScale`, using Lean 4.32.0 and the November QCD proof at `53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7`. The kernel checks of the tenfold and common-center theorems use only `propext`, `Classical.choice` and `Quot.sound`. [Lean proof](../lean/mass-experiment/Tenfold/Main.lean) · [Scale proof](../lean/mass-experiment/Tenfold/MassScale.lean)

The [splitting table](quark-mass-splittings.md#six-dynamical-flavors-in-the-two-manuscripts) quantifies the complementary question *within* each manuscript's chosen family. Its conservative heavy-to-light ratio caps are $1815/1387$ in October and $18101/13897$ in November. The smallest and largest pair spacings both approach zero relative to the reference mass window as the initial splitting is reduced. The two-theory experiment gives arbitrarily large amplification factors as the baseline and the sufficiently weak reference regime are allowed to vary. The maximum heavy-to-light mass ratio for arbitrary interacting continuum QCD remains open. [All finite amplification factors](../lean/mass-experiment/Tenfold/Main.lean)

### What the common quark mass means

Before introducing the split, the six-flavor mass matrix at the reference scale is a multiple of the identity. Its coefficient is the **common quark mass of the blocked kernel**. In the manuscripts the chosen value is $r/2$. The fitted axial masses are read later. In the Lean experiment the center is $p(\beta)$ in reference units. The zero-sum shifts have no first-order effect on the mean. The signed entries specify which masses start above or below the center. Classifying a quark as light or heavy requires a scale against which to compare its mass. [November reference trajectory](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=813)

Let $P(\beta)=\exp[(\log\log\beta)^2]$. For each calibration tolerance and fixed amplification parameter the formal construction has constants $A>0,\theta\in\mathbb R$ chosen before the reference coupling is varied. The exact level-zero expression is

$$
p(\beta)=A\,\frac{P(\beta)}{\beta\,P(\beta)^{2\theta}}.
$$

For either continuum witness, the fitted mean in reference units satisfies $(127/128)p(\beta)\le\bar m\le(129/128)p(\beta)$. If a positive slope coefficient $B$ is used to **define** $\ell_1=\exp(-\beta/B)$ in the same units, the interval for $\bar m/\ell_1$ follows by multiplying these endpoints by $\exp(\beta/B)$. The theorem also controls each individual mass. For every $H>0$ and every $\delta>0$, sufficiently large $\beta$ admits a tenfold pair for which all twelve fitted masses (six in each theory) lie strictly between $H\exp(-\beta/B)$ and $\delta$. The masses can thus be arbitrarily small in reference units while the exponential proxy shrinks faster. Interpreting this kernel-checked comparison using a conventional $\Lambda$ needs an independent match. [Exact reference-coupling dependence](../lean/mass-experiment/Tenfold/Head.lean) · [Mass and proxy intervals](../lean/mass-experiment/Tenfold/MassScale.lean)

## What range of QCD scales does a quark mass scale allow?

The October and November constructions tie their chosen quark masses to a reference inverse coupling. That relation constrains the parameters of the construction. In conventional mass-independent QCD the ultraviolet $\Lambda_{N_f}$ and the renormalization-group invariant quark masses are independent parameters. A quark mass in MeV does not determine $\Lambda_{N_f}$ without a coupling input or a dynamical relation between them. Once heavy thresholds are matched, changing the heavy masses at fixed high-energy coupling changes the scale seen by low-energy observables. [ALPHA, renormalization-group invariant parameters, §2.1](https://arxiv.org/pdf/2209.14204#page=6)

### The mass scale selected in the proof

Restore the reference energy $\mu_0=1/a_0$, whose numerical value the manuscripts set to one. In both editions Eq. (99.1) gives $\widehat g_0^2=1/\bar\beta$, $p_0=\exp[(\log\log\bar\beta)^2]$, $h_0=p_0^{1/32}$ and $\delta_0=\widehat g_0^2p_0$. Section 102 admits the dimensionless common-mass window $[-r,r]$, with $r=s_0^M\delta_0/h_0^2$, and selects $+r/2$ at the reference scale. Thus, exactly for these proof parameters,

$$
r=s_0^M F(\bar\beta),\qquad
F(b)=b^{-1}\exp\!\left[\frac{15}{16}(\log\log b)^2\right].
$$

The stage constant $s_0^M$ is chosen as part of the estimates. At fixed such choices, $r$ decreases as $\bar\beta^{-1+o(1)}$ at large $\bar\beta$. The split leaves $\bar\beta$ as the inherited reference kernel parameter. [October (99.1)](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/1d8500c87ac34ed0489b40ef72b04e64b7ecfe1f/yang-mills-with-qcd-and-su5.pdf#page=770) · [November (99.1)](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=784) · [Mass window](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=808) · [Choice of the common mass](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=813)

Let $m=\sum_i m_i^{\rm cal}/(6\mu_0)$ be the mean calibrated mass in reference units. The linear split is traceless and each reference reading is within $s/8$ of its nominal value, where $s=\varepsilon\Delta_v r$ and $s/r\le1/40$. The **mean** reference reading therefore differs from $r/2$ by at most $s/8$. With raw pair errors $|e_{ij}|\le\delta$, the fitted mean differs from that reference mean by at most $7\delta/6$ in October and $\delta/2$ in November. Indeed, the October sum of fit errors is $-e_{12}-e_{13}+2e_{23}+e_{14}+e_{15}+e_{16}$. In November the fitted mean is $\sum_{i<j}b_{ij}/30$. Substituting the respective bounds $\delta\le s/40,s/400$ gives

$$
k_-r\le m\le k_+r,\qquad
k_\pm=\tfrac12\pm
\begin{cases}
37/9600 & \text{October},\\
101/32000 & \text{November}.
\end{cases}
$$

This inequality can be inverted. The derivative $d\log F/d\log b=-1+(15/8)\log\log b/\log b$ is negative for $b>1$, since $\log y/y\le1/e$. For fixed $s_0^M,\mu_0$ and a specified mean in the construction's range,

$$
b_{\min}=F^{-1}\!\left(\frac{m}{s_0^M k_-}\right)
\ \le\ \bar\beta\ \le\
F^{-1}\!\left(\frac{m}{s_0^M k_+}\right)=b_{\max}.
$$

This is a necessary interval for the selected family, intersected with its sufficiently weak reference-coupling regime. It does not assert existence at every point of the interval. [October mass fit and errors](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261027/1d8500c87ac34ed0489b40ef72b04e64b7ecfe1f/yang-mills-with-qcd-and-su5.pdf#page=860) · [November mass fit and errors](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=875)

### From the reference coupling to a transmutation scale

Equation (95.3) gives $\beta_m/\log(a_0/a_m)\to B=21/(4\pi^2)$ for the six-flavor kernel. If one defines the **one-loop proxy** $\ell_1=\mu_0 e^{-\bar\beta/B}$, then $\mu_0 e^{-b_{\max}/B}\le\ell_1\le\mu_0 e^{-b_{\min}/B}$. Its logarithmic width is $(b_{\max}-b_{\min})/B$, so even a narrow relative interval for $\bar\beta$ can give an appreciable multiplicative uncertainty. This band uses a chosen one-loop continuation through the reference point. To see what the slope alone leaves open, write $t=\log(\mu/\mu_0)$ and take $\beta_c(t)=\bar\beta+Bt+c(1-e^{-t/T})$, with $T>|c|/B$. For every real $c$ this curve starts at the same value, increases, and has the stated limiting slope. Its large-$t$ intercept is $\bar\beta+c$, which multiplies the scale inferred from that intercept by $e^{-c/B}$. These curves test the information in a slope and one boundary value. A physical $\Lambda$ requires enough running information to control subleading terms, including the two-loop logarithm, and finite matching to the chosen coupling scheme. The group explicitly leaves the physical two-loop derivation open. [November (95.3)](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=761) · [Group running-coupling assessment](https://github.com/yang-mills-group/QCD/blob/9b2971888b9d525431bdb398ae2cb3ac33bf28e5/docs/running-summary.md) · [ALPHA, definition of $\Lambda$ and invariant masses, §2.1](https://arxiv.org/pdf/2209.14204#page=6)

There is also a kernel check on the actual coupling path. Holding the path and all its mass readings fixed, replace $\log(1/a)$ by $\log[(1/a)/\ell]$ at the fine endpoints for any constant $\ell>0$ in reference units. The limit of the running inverse coupling divided by this logarithm remains the public ultraviolet slope. The leading comparator alone is therefore compatible with **every** positive logarithmic scale. A physical $\Lambda$ for one theory in a specified renormalization scheme is a stronger identification. [Leading-slope invariance on the actual path](../lean/mass-experiment/Tenfold/Running.lean)

For a concrete mathematical test of the stronger claim, choose a mass-independent scheme $R$ with $\mu\,dg_R/d\mu=-b_0g_R^3-b_1g_R^5+O(g_R^7)$ and a fixed positive mass scale $M$ in the same theory, such as the mean of six RGI masses. The conventional ultraviolet definition gives

$$
\log(M/\Lambda_R)=\lim_{\mu\to\infty}
\left[\frac{1}{2b_0g_R(\mu)^2}
+\frac{b_1}{2b_0^2}\log\!\big(b_0g_R(\mu)^2\big)
-\log(\mu/M)\right].
$$

Two bounds $a(\bar\beta)\le\liminf[\cdots]\le\limsup[\cdots]\le b(\bar\beta)$ on that same matched trajectory, together with existence of the limit, would give $e^{a(\bar\beta)}\le M/\Lambda_R\le e^{b(\bar\beta)}$. This identifies precisely what a reference-coupling-dependent bound on the physical ratio would have to control. The leading slope discards the finite remainder in brackets. [ALPHA, exact definition and ultraviolet coefficients, Eqs. (2.2)–(2.4)](https://arxiv.org/pdf/2209.14204#page=6)

Fixing $R$ matters mathematically. A finite ultraviolet change of scheme $g_{R'}^2=g_R^2+c\,g_R^4+O(g_R^6)$ shifts $1/g_R^2$ by $-c+o(1)$ and leaves the logarithmic term unchanged in the limit. The formula above gives $\Lambda_{R'}/\Lambda_R=\exp[c/(2b_0)]$ for the same theory and fixed RGI mass $M$. Allowing the convention to vary permits any positive multiplicative change. A restriction on $M/\Lambda_{\overline{\rm MS}}$ would concern one specified convention. [ALPHA, scheme dependence of the RGI parameters, §2.1](https://arxiv.org/pdf/2209.14204#page=6)

Suppose in addition that the conventional six-flavor coupling at $\mu_0$ obeys $1/g_R^2(\mu_0)=\bar\beta/6+o(\bar\beta)$ along this family, with standard ultraviolet running, and conversion of the calibrated masses to threshold mass parameters $M_i$ changes their logarithms by $o(\bar\beta)$. At fixed stage normalization the fitted masses are of order $\mu_0r$. Conventional asymptotic freedom then gives

$$
\frac{1}{\bar\beta}\log\frac{M_i}{\Lambda_6}\ \longrightarrow\ \frac1B .
$$

The selected quarks would thus all become heavy relative to $\Lambda_6$, even as their masses shrink in reference units. With the proxy, $r\mu_0/\ell_1\to\infty$ follows directly. Establishing the conventional version requires the coupling and mass matches just specified. The calibrated axial masses are also distinct from hadron pole masses. [Release's reference-scale prescription](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=771) · [Group mass-matching assessment](https://github.com/yang-mills-group/QCD/blob/9b2971888b9d525431bdb398ae2cb3ac33bf28e5/docs/mass-current-normalization.md#the-remaining-continuum-check)

**Could all six masses be at neutrino energies, or all at the Planck scale?** The theorem assigns no length in meters to $a_0=1$. Multiplying its assigned energy $\mu_0$ by $c>0$ rescales every mass in eV and any matched $\Lambda$ by the same factor. Every ratio $M_i/\Lambda$ stays fixed. Assigning a neutrino or a Planck energy label this way changes only the overall unit of standalone QCD. Holding a conventional physical strong scale fixed between those extremes while moving all six quark masses changes those ratios and hence the theory. In the conventional light- and heavy-mass limits it would give six light flavors or zero, respectively. The selected existence result supplies neither extreme at prescribed physical masses. Its conditional all-heavy limit above changes the ratios by varying the reference coupling. An electroweak or gravitational calibration against nature would require information outside this QCD construction. [November Theorem 96.1, reference units and selected masses](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/6ca21d98b4022263fd7f2a3de5b5913b8495ee02/continuum-yang-mills-theory.pdf#page=765)

### How many flavors are light?

For a decoupling calculation, a quark is operationally heavy when its removal, followed by low-energy matching, reproduces specified observables to a stated tolerance at energies well below its mass. A flavor can also be called *active* at a chosen perturbative momentum. Neither usage puts $\Lambda$ halfway through a list of masses. The signs in the six-flavor traceless direction describe offsets from the common quark mass.

There is an answer entirely inside the released mathematical framework. Take one of the kernel-checked continuum witnesses and keep its Wilson path and all six fitted masses fixed. For each $k$ from zero through six, Lean constructs a positive comparison scale $\ell$ with precisely $k$ masses below it and the rest above it. The same path still passes the original leading-slope limit with $\log[(1/a)/\ell]$. The proof uses the strictly ordered fitted masses and invariance of the limit under a finite shift of the logarithm. It uses no threshold matching. A condition that selected exactly three light flavors would therefore have to distinguish among scales that this comparator treats identically. [Full-witness light-count theorem](../lean/mass-experiment/Tenfold/MassScale.lean) · [Fixed-path slope limit](../lean/mass-experiment/Tenfold/Running.lean)

For a quantitative comparison use a fixed mass-independent coupling scheme and leading-log threshold matching. Denote the ordered, positive threshold scales by $M_1<\cdots<M_6$. For a heavy flavor one conventional matching point is $M_j=\bar m_j(M_j)$ in $\overline{\mathrm{MS}}$. An RGI mass or a mass quoted at $2$ GeV requires conversion to this prescription. Continuity of the one-loop coupling at a threshold gives $\Lambda_{j-1}^{b_{j-1}}=\Lambda_j^{b_j}M_j^{2/3}$, where $b_j=11-2j/3$. Thus, at fixed $\Lambda_6$,

$$
\Lambda_k^{b_k}=\Lambda_6^7 P_k,\qquad P_k=\prod_{j=k+1}^6 M_j^{2/3}.
$$

With $c,b,t$ heavy and $u,d,s$ light this gives $\Lambda_3^9=\Lambda_6^7(M_cM_bM_t)^{2/3}$. With all six heavy it gives $\Lambda_0^{11}=\Lambda_6^7\prod_j M_j^{2/3}$. In the conditional large-$\bar\beta$ regime above, $\bar\beta^{-1}\log(M_i/\Lambda_0)\to 7/(11B)$ at leading-log accuracy, so the all-heavy interpretation is self-consistent. [ALPHA, threshold matching and the mass-scaling exponent, Eqs. (3.14)–(3.22)](https://arxiv.org/pdf/1809.03383#page=7)

As a sharp classification **within this one-loop proxy**, define $k$ light flavors by $M_k<\Lambda_k<M_{k+1}$, taking $M_0=0$, $M_7=\infty$ and $P_6=1$. The necessary and sufficient interval is

$$
\left(\frac{M_k^{b_k}}{P_k}\right)^{1/7}
<\Lambda_6<
\left(\frac{M_{k+1}^{b_k}}{P_k}\right)^{1/7}.
$$

Adjacent intervals meet because $b_{k+1}=b_k-2/3$. Every count from zero to six has an open interval for distinct fixed masses and freely variable ultraviolet input. Degeneracies collapse intermediate intervals. Near a threshold of order $\Lambda$ the sharp rule is bookkeeping and perturbative decoupling is unreliable. If the desired distinction requires a factor $H>1$ on **both** sides, $HM_k<\Lambda_k<M_{k+1}/H$ requires $M_{k+1}/M_k>H^2$. If the matched masses retain the November upper ratio $1.30252$, no interior split can provide even $H=1.15$. For a lattice test one would vary the common quark mass and reference coupling independently, determine a conventional $\Lambda$ by step scaling and high-energy matching, and compare low-energy dimensionless observables before and after integrating out each candidate heavy flavor. The residual at a stated precision supplies a physical criterion. [ALPHA, decoupling and low-energy observables](https://arxiv.org/pdf/1809.03383#page=5) · [ALPHA, nonperturbative decoupling strategy](https://arxiv.org/abs/2209.14204)

Lean verifies the interval equivalence in log energies, the existence of a UV input for every count $k=0,\ldots,6$ at fixed distinct thresholds, the margin condition, and invariance of the count under a common change of energy units. These theorems assume the one-loop matching model. The continuum-witness theorem compares each fitted mass directly to the named exponential $e^{-\beta/B}$. Interpreting those witnesses as $k=0$ for the matched strong scale also requires the coupling and threshold-mass identifications above. [Conditional threshold experiment](../lean/mass-experiment/Tenfold/Thresholds.lean) · [Continuum-witness comparison](../lean/mass-experiment/Tenfold/MassScale.lean)

At fixed mean threshold mass $\bar M$ and fixed $\Lambda_6$, the all-heavy formula bounds the effect of **splitting** the masses. If $M_{\max}/M_{\min}\le R$, the product-to-mean ratio obeys

$$
\min_{n=0,\ldots,6}\frac{R^n}{[1+n(R-1)/6]^6}
\ \le\ \frac{\prod_i M_i}{\bar M^6}\ \le\ 1 .
$$

The upper bound is the arithmetic–geometric mean inequality. After dividing all masses by the smallest, they lie in $[1,R]$. Varying one coordinate with the others fixed gives only an interior maximum, so a minimum occurs at a vertex. At either manuscript ratio cap the minimum occurs with three masses at each endpoint of this optimization interval. This count uses only the mass bounds, independently of which flavors decouple. If that cap also holds **after mass matching**, the one-loop scale ratio $\Lambda_0/(\Lambda_6^{7/11}\bar M^{4/11})$ consequently lies between $(2\sqrt R/(1+R))^{4/11}$ and one. The lower endpoints are $0.99673$ for October and $0.99684$ for November, rounded to five decimals. These measure only the variation from redistributing threshold masses at fixed mean. Higher-order threshold corrections, power corrections and matching the calibrated masses to threshold masses all require separate control. A physical $\Lambda$ in MeV additionally requires a scale-setting observable.
