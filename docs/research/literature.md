# Four-party quantum entropy inequalities

Literature through 2 December 2026. [Source register and reading depths](papers.md).

[P001]: papers.md#p001
[P002]: papers.md#p002
[P003]: papers.md#p003
[P004]: papers.md#p004
[P005]: papers.md#p005
[P006]: papers.md#p006
[P007]: papers.md#p007
[P008]: papers.md#p008
[P009]: papers.md#p009
[P010]: papers.md#p010
[P011]: papers.md#p011
[P012]: papers.md#p012
[P013]: papers.md#p013
[P014]: papers.md#p014
[P015]: papers.md#p015
[P016]: papers.md#p016
[P017]: papers.md#p017
[P018]: papers.md#p018
[P019]: papers.md#p019
[P020]: papers.md#p020
[P021]: papers.md#p021
[P022]: papers.md#p022
[P023]: papers.md#p023
[P024]: papers.md#p024
[P025]: papers.md#p025
[P026]: papers.md#p026
[P027]: papers.md#p027
[P028]: papers.md#p028
[P029]: papers.md#p029
[P030]: papers.md#p030
[P031]: papers.md#p031
[P032]: papers.md#p032
[P033]: papers.md#p033
[P034]: papers.md#p034
[P035]: papers.md#p035
[P036]: papers.md#p036
[P037]: papers.md#p037
[P038]: papers.md#p038
[P039]: papers.md#p039
[P040]: papers.md#p040
[P041]: papers.md#p041
[P042]: papers.md#p042
[P043]: papers.md#p043
[P044]: papers.md#p044
[P045]: papers.md#p045
[P046]: papers.md#p046
[P047]: papers.md#p047
[P048]: papers.md#p048
[P049]: papers.md#p049
[P050]: papers.md#p050
[P051]: papers.md#p051
[P052]: papers.md#p052
[P053]: papers.md#p053
[P054]: papers.md#p054
[P055]: papers.md#p055
[P056]: papers.md#p056
[P057]: papers.md#p057
[P058]: papers.md#p058
[P059]: papers.md#p059
[P060]: papers.md#p060
[P061]: papers.md#p061
[P062]: papers.md#p062
[P063]: papers.md#p063
[P064]: papers.md#p064
[P065]: papers.md#p065
[P066]: papers.md#p066
[P067]: papers.md#p067
[P068]: papers.md#p068
[P069]: papers.md#p069
[P070]: papers.md#p070
[P071]: papers.md#p071
[P072]: papers.md#p072
[P073]: papers.md#p073
[P074]: papers.md#p074
[P075]: papers.md#p075
[P076]: papers.md#p076
[P077]: papers.md#p077
[P078]: papers.md#p078
[P079]: papers.md#p079
[P080]: papers.md#p080
[P081]: papers.md#p081
[P082]: papers.md#p082
[P083]: papers.md#p083
[P084]: papers.md#p084
[P085]: papers.md#p085
[P086]: papers.md#p086
[P087]: papers.md#p087
[P088]: papers.md#p088
[P089]: papers.md#p089
[P090]: papers.md#p090
[P091]: papers.md#p091
[P092]: papers.md#p092
[P093]: papers.md#p093
[P094]: papers.md#p094
[P095]: papers.md#p095
[P096]: papers.md#p096
[P097]: papers.md#p097
[P098]: papers.md#p098
[P099]: papers.md#p099
[P100]: papers.md#p100
[P101]: papers.md#p101
[P102]: papers.md#p102
[P103]: papers.md#p103
[P104]: papers.md#p104
[P105]: papers.md#p105
[P106]: papers.md#p106
[P107]: papers.md#p107
[P108]: papers.md#p108
[P109]: papers.md#p109
[P110]: papers.md#p110
[P111]: papers.md#p111
[P112]: papers.md#p112
[P113]: papers.md#p113
[P114]: papers.md#p114
[P115]: papers.md#p115
[P116]: papers.md#p116

## The problem, stated exactly

**Open.** Allow arbitrary finite local dimensions and a mixed state on $A,B,C,D$. Record the von Neumann entropy of every nonempty marginal. Does one homogeneous linear inequality hold for every such state and fail somewhere on the cone defined by strong subadditivity and weak monotonicity? The November 2026 review still lists unrestricted validity of the nonstandard inequalities as open. The independent problem catalogues record the general question and its Zhang–Yeung benchmark separately. [P001] [P004] [P056] [P057] [P059] [P060]

Write $S(J)=-\mathrm{Tr}\,\rho_J\log_2\rho_J$, $S(\varnothing)=0$, $I(X:Y)=S(X)+S(Y)-S(XY)$, and $I(X:Y\mid Z)=S(XZ)+S(YZ)-S(Z)-S(XYZ)$. Juxtaposition means joint subsystems. Write $Q_4$ for the closure in $\mathbb R^{15}$ of the set of these vectors and $B_4$ for the basic outer cone. Its inequalities include $I(X:Y\mid Z)\ge0$ and $S(XY)+S(XZ)\ge S(Y)+S(Z)$, taking disjoint groups, their relabellings and the applicable empty-system cases. Purifying the state gives $S(J)=S(J^c)$ and interchanges the two types. One must include their consequences when working in the original 15 coordinates. [P001] [P002] [P004] [P056]

Pippenger proved that the closure is a convex cone. Thus $Q_4\subsetneq B_4$ is equivalent to the existence of a separating homogeneous inequality. Equality can instead be established by approaching a nonzero representative of every extreme direction of $B_4$, with dimensions allowed to grow. A sequence tending to zero on every coordinate proves nothing about a direction. The distinction matters because actual entropy vectors need not form a cone. [P001] [P003] [P004] [P040]

## What is proven

| Scope | Result and boundary |
|---|---|
| Up to three mixed quantum parties | The basic inequalities describe the closed cone completely. For four **pure** parties, one can eliminate one party by complements. This explains how an inequality can be established for all four-party pure states while remaining open for four mixed parties. [P001] [P003] [P011] |
| Symmetry | At every party number Pippenger characterizes the entropy assignments invariant under relabelling the parties, with entries depending only on subset size. Majenz also recounts Ibinson’s weakly symmetric constructions. A permutation-invariant entropy vector and a density operator supported in a symmetric tensor subspace are different assumptions. [P001] [P009] [P010] [P034] |
| Three exact Markov conditions | Linden–Winter, Theorem 1. If $I(A:C\mid B)=I(B:C\mid A)=I(A:B\mid D)=0$, then $I(C:D)\ge I(C:AB)$. Corollary 5 excludes every nonzero point on two named rays from exact finite-dimensional realizability; extending this to their relabelled copies is *my reading*, by symmetry and the purified forms of the theorem. Their representatives give $I(C:D)=0$ and $I(C:AB)=2$. [P004] |
| Two exact Markov conditions | Majenz, doctoral thesis, Theorem 2.9. If the first two conditions above hold, $I(C:AB)\le I(C:D)+I(A:B\mid D)$. The third defect can therefore be charged at coefficient one on this face. [P008] |
| Two classical and two quantum systems | Ligthart, master's thesis (2020). For such states a conditional copy of a quantum system over the two classical ones exists (Lemma 3.13), and the Zhang–Yeung inequality follows (Theorem 3.14). The thesis also shows that a universal copy fails for another classical-quantum type (Theorem 3.16) and states a five-party identity that isolates the copy conditions (Eq. 3.38). **Added 3 December 2026: the survey of 2 December missed this source.** [P109] |
| Independent constrained families | Under the first two conditions, Cadney–Linden–Winter prove $S(X_1\cdots X_n)+(n-1)I(AB:C)\le\sum_i S(X_i)+\sum_i I(A:B\mid X_i)$. For $n=1$ this is SSA. Their independence statement for $n\ge2$ runs across growing party numbers; purification and substitution also give further four-party constrained inequalities (Theorems 1′, 5, 5′ and §V). [P005] [P016] |
| Stabilizers | The closed four-party stabilizer cone is the basic cone intersected with the symmetry images of Ingleton. Linden–Matúš–Ruskai–Winter prove both containments, including stabilizer realizations of the rays of this intersection. Gross–Walter’s phase-space representation transfers balanced classical inequalities to stabilizers. General quantum states can violate Ingleton. [P006] [P007] |
| Realizability at a fixed scale | Christandl–Durhuus–Wolff obtain nonhomogeneous restrictions near zero for three or more parties. Majenz’s master’s thesis, Theorem 4.3 and Corollary 4.4, restricts the spectra of **attained, isolated** extreme rays, with exceptions for lower-dimensional constructions and the all-ones direction. Neither result bounds angular distance from either missing ray. [P009] [P040] |
| Gaussian states | Gross–Walter establish the phase-space connection for Gaussian Rényi-2 entropy. Rubboli and coauthors, §VII.C, extend the balanced-inequality correspondence to bosonic Gaussian Rényi entropies of orders $0<\alpha\le2$. At $\alpha=1$, balanced inequalities for these states are exactly those for classical vector-Gaussian differential entropy. In particular Zhang–Yeung holds. Lněnička characterizes equality in classical Gaussian Zhang–Yeung. Gaussian vectors can violate Ingleton, so the Gaussian transfer result and the stabilizer result impose different restrictions. [P007] [P020] [P057] [P098] [P105] |
| Holography, tensor networks and short-range states | Static holographic graph models obey further inequalities, including monogamy of mutual information. Hypergraph min-cuts give exactly the four-party stabilizer cone, with stabilizer tensor-network constructions. Uniform matrix product states admit bounds on conditional mutual information in terms of a separating block and the transfer operator. Each theorem specifies its state family or geometry. [P050] [P051] [P052] [P053] [P055] |
| Separable states and causal models | For bipartite separable states the spectrum of the joint state is majorized by each local spectrum, which implies entropy monotonicity for that split. Fully classical diagonal states are already sufficient to violate Ingleton. In causal-network results, the observed variables can be classical even when the latent systems are quantum. These inequalities also rely on the network’s independence assumptions. [P006] [P083] [P086] |
| Five or more parties | The unconstrained question persists. Marginal-independence and coarse-graining methods supply inner bounds. In particular, even some quantum-realizable extreme rays of the **subadditivity** cone are nonholographic from six parties. Five-party hypergraphs already miss stabilizer vectors. A 2026 preprint reports that even the five-party quantum linear-rank outer bound is strictly larger than the stabilizer cone. [P006] [P041] [P043] [P044] [P045] [P054] [P057] [P058] |

Under the two exact conditions in Cadney–Linden–Winter, the three four-party conclusions can also be read directly from Eqs. (46–48). Taking a single auxiliary party $D=X_1$, put $T=I(A:B\mid D)+S(D)$. In the following order the three left sides are nonnegative. The authors exhibit a formal vector satisfying all three which still violates the earlier Linden–Winter conclusion under its own constraints. [P004] [P005] [P008]

1. $T+I(A:B\mid CD)+S(ABCD)-S(ABC)-I(AB:C)$. [P005]
2. $T+I(A:B\mid C)+S(C)-S(CD)-I(AB:C)$. [P005]
3. $T+I(A:B\mid CD)+S(ABCD)+I(A:B\mid C)+S(C)-S(AB)-2I(AB:C)$. [P005]

## What is conjectured

* **Strict separation.** Roberts conjectures that the four-party closed entropy cone is smaller than the basic cone. Linden and Winter give a particular sufficient conjecture: there are fixed positive $\kappa_1,\kappa_2,\kappa_3$ for which
  $$
    \kappa_1 I(A:C\mid B)+\kappa_2 I(B:C\mid A)+\kappa_3 I(A:B\mid D)+I(C:D)-I(C:AB)\ge0
  $$
  for every four-party state. The constants must work across dimensions. Exact Markov equalities give no such constants by themselves. Classical conditional inequalities can even have no linear unconditional extension. [P003] [P004] [P008] [P022]
* **Transfer of balanced classical inequalities.** Cadney–Linden–Winter ask whether every balanced homogeneous inequality for Shannon entropy holds for unrestricted von Neumann entropy. For $\sum_J c_JS(J)\ge0$, balance means $\sum_{J\ni i} c_J=0$ for each party $i$. Adding independent local noise shifts the entropy vector by terms which cancel in a balanced expression. The successful stabilizer and Gaussian representations give exact instances of transfer. Winter’s lecture also discusses a classical register conditioned on quantum side information; removing that conditioning is the missing step in that proposed route. [P005] [P007] [P011] [P020] [P057] **Correction, 3 December 2026:** a preprint posted on 2 December 2026 reports a pure five-party state that violates the Zhang–Yeung inequality conditioned on its fifth party, and states that this answers the question of Cadney, Linden and Winter negatively. If it stands, transfer of every balanced classical inequality fails at five parties. The preprint is new and unreviewed, and the ordinary four-party Zhang–Yeung question stays open. [P110]
* **Equality remains possible.** Both exceptional ray orbits would have to belong to the closure. A violating quantum state for Zhang–Yeung would disprove balanced transfer, but would settle neither this equality nor the validity of every other candidate. *My reading* follows from the distinct quantifiers in the cone characterization and the transfer conjecture. [P001] [P003] [P004] [P005] [P057]

## The extreme rays and what is known about each

Roberts, §7.3.2, counts 40 distinct basic inequalities in 15 coordinates and 76 labelled rays. The eight rows below use Winter’s representative order. $E$ purifies $ABCD$. The five singles and ten pairs represent all 15 coordinates, since, for example, $S(AE)=S(BCD)$ and $S(E)=S(ABCD)$. The symmetry group here is $S_5$, so exchanging a party with $E$ counts. Entries fix a convenient scale along each ray. A state witness on one nonzero point suffices for the entire direction in the closed cone. [P001] [P003] [P004] [P006] [P011]

| Ray | Labelled copies | A B C D E | AB AC AD AE | BC BD BE | CD CE | DE | Witness or status |
|---|---:|---|---|---|---|---:|---|
| R1 | 10 | 1 1 0 0 0 | 0 1 1 1 | 1 1 1 | 0 0 | 0 | Bell pair on $AB$, pure spectators $CDE$. [P003] [P006] |
| R2 | 5 | 1 1 1 1 0 | 1 1 1 1 | 1 1 1 | 1 1 | 1 | Four-qubit GHZ on $ABCD$, $E$ pure. [P003] [P006] |
| R3 | 5 | 1 1 1 1 0 | 2 2 2 1 | 2 2 1 | 2 1 | 1 | Four-qutrit perfect state, uniform superposition on $(i,j,i+j,i+2j)$ modulo 3, $E$ pure. The unit in this row is $\log_2 3$ bits for this witness. [P003] [P006] |
| R4 | 1 | 1 1 1 1 1 | 1 1 1 1 | 1 1 1 | 1 1 | 1 | Five-qubit GHZ. Tracing out $E$ leaves a single classical bit shared across $ABCD$. [P003] [P006] |
| R5 | 5 | 2 1 1 1 1 | 3 3 3 3 | 2 2 2 | 2 2 | 2 | Bell pair between a reference and the logical qubit of the five-qubit code. Group the reference and a code qubit as $A$. [P003] [P006] |
| R6 | 10 | 1 1 2 2 2 | 2 3 3 3 | 3 3 3 | 2 2 | 2 | Reference paired with the logical qubit of the seven-qubit code, shared as $1,1,2,2,2$ physical qubits. Roberts gives the codewords and grouping in Eqs. (7.3.13–15). [P003] [P011] |
| R7 | 10 | 3 3 2 2 2 | 4 3 3 3 | 3 3 3 | 4 4 | 4 | No nonzero exact finite-dimensional witness. Closure membership open. [P003] [P004] [P011] |
| R8 | 30 | 3 3 3 3 2 | 4 4 4 5 | 4 4 5 | 6 5 | 5 | No nonzero exact finite-dimensional witness. Closure membership open. [P003] [P004] [P011] |

Define the oriented Ingleton functional by
$$
 \operatorname{Ing}(AB:CD)=I(A:B\mid C)+I(A:B\mid D)+I(C:D)-I(A:B).
$$
Ingleton introduced the original inequality for linear-subspace ranks. [P006] [P106]

Exactly **R7 and R8** violate an image of $\operatorname{Ing}\ge0$. For the two representatives printed here the displayed orientation itself gives $-2$: each positive term vanishes and $I(A:B)=2$. *My reading by substitution in the tabulated coordinates:* among the 76 labelled rays, just these two representatives fail this **fixed** orientation. Their 10 and 30 copies fail some orientation when permutations of all five purified labels are allowed. The 36 rays in R1–R6 have stabilizer witnesses and satisfy them all. [P003] [P004] [P006] [P011]

The stabilizer intersection has a further extreme orbit called R0 in the stabilizer paper. Its representative has singles $1,1,1,2,2$ and every pair has entropy 2. It is a ray of the intersection; the eight-row table enumerates the larger basic cone. A later table in Bao–Cao–Walter–Wang gives $S(CD)=3$ in R7. For the representative with the other entries printed there, the correct value is **4**, from Linden–Winter §4 and Winter’s slide table. Using 3 would even spoil their stated $I(C:D)=0$. [P004] [P006] [P011] [P012]

## Candidate inequalities and the evidence

The table distinguishes an individually proposed four-party functional from a member of a classical catalogue which is a quantum candidate **only through the balanced-transfer conjecture**. A formal vector returned by an implication prover can disprove derivability from SSA. A physical state with the wrong sign disproves validity. Those are different experiments. [P003] [P005] [P011] [P056]

| Candidate | Quantum status | Evidence, including limits of numerical checks |
|---|---|---|
| Zhang–Yeung (1998), $2I(C:D)\le I(A:B)+I(A:CD)+3I(C:D\mid A)+I(C:D\mid B)$ | Open for unrestricted four-party mixed states. True for discrete classical distributions, four-party pure states, stabilizers and bosonic Gaussians. | Roberts §7.4 checks the pure case and shows both exceptional outer orbits violate a symmetry image. One of his formal representatives gives a deficit of 2 in his units. Cadney–Linden–Winter §VI and Winter’s IPAM talk report no physical violation in small local dimensions. No numerical positive lower margin or best nontrivial value is given. [P003] [P005] [P007] [P011] [P012] [P013] [P057] [P060] |
| Linden–Winter Conjecture 6, with three adjustable positive coefficients (formula above) | **Refuted as stated**, by diagonal four-qubit states: no fixed coefficients work. One coefficient is sufficient on the exact two-Markov face, as in Majenz Theorem 2.9. A nonlinear stability bound remains open. | Rename the variables $(C,D,A,B)$ of the six-atom binary family in Kaced–Romashchenko, Claim 4, as $(A,B,C,D)$. Conditioning on $D$ makes $A$ or $B$ constant, so $I(A:B\mid D)=0$ exactly; $I(A:C\mid B)=I(B:C\mid A)=\Theta(\varepsilon^3)$; and $I(C:AB)-I(C:D)=\frac{2}{\ln 2}\varepsilon^2+O(\varepsilon^3)$ bits. For any fixed coefficients the expression is negative at small $\varepsilon$. This deduction was posted publicly on 2 December 2026 and reached independently in review of this survey the same day. [P022] [P107] The normalized gap therefore cannot be bounded by less than order $\delta^{2/3}$ in the normalized defect $\delta$. Both exceptional representatives violate the proposed conclusion with all three penalties zero. The 1997 conditional classical Zhang–Yeung result has its own hypotheses. [P004] [P008] [P021] [P022] |
| Matúš families | Each balanced classical member gives a separate quantum question. For instance, Winter displays $I(C:D)\le I(A:B)+I(C:D\mid A)+\frac{s+3}{2}I(C:D\mid B)+\frac1s I(B:C\mid D)+\frac{s+1}{2}I(B:D\mid C)$ for integers $s\ge1$. | In this notation $s=1$ is Zhang–Yeung and $s=2$ is the DFZ example explicitly tested in Winter’s talk, up to relabelling and positive rescaling. The classical conclusion of nonpolyhedrality uses infinitely many inequalities and a limiting curve of distributions. The quantum search report names particular examples and supplies no scan over the infinite family. [P006] [P011] [P014] [P015] |
| Dougherty–Freiling–Zeger and subsequent catalogues | The six 2006 inequalities, the later DFZ tables and families, and balanced entries in Makarychev et al., Xu–Wang–Sun and Csirmaz fall under the transfer conjecture. | Winter reports small-dimensional checks for an identified DFZ example and several others, without names for all the others. Chang distinguishes 214 tabulated DFZ inequalities from Csirmaz’s 435 preprint and 264 journal entries. The last two lists differ. The projection and copy programs used to derive them are classical. No separate quantum search or slack for each entry was located. [P005] [P011] [P015] [P016] [P017] [P018] [P066] [P080] |
| All balanced classical inequalities | A single conjecture covers additional coefficient vectors and arbitrary party counts; the list of classical inequalities itself is not known to be complete. **Correction, 3 December 2026:** a preprint of 2 December 2026 reports a five-party counterexample to this conjecture; four-party members such as Zhang–Yeung stay open. [P110] | Stabilizers and the Gaussian subclass admit transfer theorems. Classical linear-rank inequalities require extra hypotheses and are a different family. Zhang’s 2003 generalization of the five-variable Makarychev inequality and a 2026 five-variable catalogue give higher-party comparisons. Chan’s balancing criterion must be checked before importing a normalized score bound. [P005] [P007] [P014] [P020] [P057] [P066] [P087] [P091] [P104] |
| Ingleton, $\operatorname{Ing}(AB:CD)\ge0$; Bao et al. Eq. (4.5) | False even on four classical binary registers. True throughout the four-party stabilizer cone. | Take independent fair $C,D$ and let $A=C\lor D,\ B=C\land D$. The three positive terms in Ingleton vanish. *My reading by substitution* gives $-I(A:B)\simeq-0.12256$ bits. A diagonal density operator realizes it. The mixed GHZ example in Linden et al., Eq. (6), also violates Ingleton. [P006] [P011] [P012] [P015] |
| Bao–Cao–Walter–Wang (BCWW), Eq. (4.6), $F\le0$ | **Refuted** by a diagonal state on four qubits. In the convention of the paper, $-F=\operatorname{Ing}(AB:CD)+I(C:D\mid B)$. This is a separate functional from Zhang–Yeung. | The corrected equiprobable support $0001,0010,0011,0111,1000$, with bits in $ABCD$ order, gives $F=(9\log_2 3-14)/5=+0.0529325\ldots$ bits. The sign reduces to $3^9>2^{14}$. A different state, the reweighted GHZ mixture, gives $+0.1133020\ldots$ bits. These signs use the original paper’s orientation. The 2026 record is self-published. [P012] [P063] [P064] [P065] |
| Holographic monogamy, $I(A:BC)\ge I(A:B)+I(A:C)$ | Valid for static holographic entropies, false for general states. | A shared classical fair bit gives 1 on the left and 2 on the right. *My reading* uses the R4 witness above. Geometric inequalities and area-law graph searches can suggest a candidate, but this example already prevents wholesale transfer. [P006] [P012] [P050] [P051] |

For direct comparison with the witness record, the original left side of BCWW Eq. (4.6) is
$$
 F=S(ABD)+S(ABC)+S(BCD)-2S(BD)-2S(BC)+S(CD)-S(AD)-S(AC)-S(AB)+2S(B)+S(A).
$$
The five-atom and GHZ witnesses probe the same inequality. All marginals appearing in the GHZ test coincide with those of a classical distribution even though the full density matrix has coherence. Changing the sign convention, reversing bit order without relabelling the functional, or interpreting a GHZ mixture as evidence against Zhang–Yeung would change the conclusion. [P006] [P012] [P063] [P064] [P065] [P102]

## Proof techniques and why each stops

In the last column, **my reading** identifies what would still have to be supplied to turn the cited result into an unconditional four-party theorem. It does not assert an impossibility theorem for the method. [P004] [P005] [P011] [P056] [P057]

| Technique | What it proved | Who used it | Remaining step for unrestricted four-party entropy (my reading) |
|---|---|---|---|
| Classical conditional copy and elimination | Adjoin a register with the same joint law as the original on the specified overlap and conditional independence from the old variables given that overlap. Apply Shannon inequalities in the extension, then eliminate its entropies. This proves Zhang–Yeung and whole DFZ families. | Zhang–Yeung, Dougherty–Freiling–Zeger, Xu–Wang–Sun, Kaced. [P013] [P015] [P017] [P019] | In Winter’s classical construction $B'CD$ has the same joint law as $BCD$ and $I(AB:B'\mid CD)=0$. The five-party basic precursor is quantum-valid. Its classical reduction requires a jointly compatible copy; an entangled pure marginal already obstructs sharing a second copy of its correlations. No-broadcasting is a related obstruction. It does not rule out every possible entropy-only substitute. The paper that proves the five-party precursor does not itself discuss the obstruction: this account is *my reading*, and the problem record [P060] states the gap. [P005] [P033] [P056] |
| Ahlswede–Körner auxiliary variable and common information | Asymptotic coding on classical blocks constructs a variable with controlled conditional entropies. Kaced relates this and copy-based proof systems. Recent classical work extracts a portion of shared information under approximate independence. | Ahlswede–Körner, Makarychev et al., Kaced, Matveev–Romashchenko. [P016] [P019] [P074] [P095] [P099] | A quantum auxiliary must preserve correlations with the reference as well as the required entropy identities. The exact classical label recovered from overlapping Markov decompositions supplies it on a constrained face. [P004] [P005] [P023] |
| Trace concavity, Klein’s inequality, matrix perspectives | Lieb concavity and trace inequalities prove SSA; operator Jensen and perspectives also give entropy convexity. Strengthened forms can keep a measurement outcome. | Lieb, Lieb–Ruskai, Ruskai, Effros, Lieb–Seiringer. [P002] [P028] [P088] [P092] [P100] [P103] | Applying SSA to more groups stays inside the basic cone. A measurement-dependent remainder involves new states unless one can lower-bound it by a combination of the original marginal entropies. [P004] [P056] [P103] |
| Relative-entropy data processing and equality | Partial trace gives SSA. Equality is sufficiency for recovery. For marginal **relative entropies of two states**, the cone itself has a complete description using monotonicity. | Lindblad, Petz, Ibinson–Linden–Winter. [P027] [P029] [P069] [P088] | A second freely chosen state is an additional input. An inequality for the relative-entropy pair does not by itself constrain the 15 single-state entropies. [P004] [P069] |
| Structure of exact quantum Markov chains | SSA equality decomposes the conditioning Hilbert space into a direct sum of tensor factors. The classical block label can be extracted without disturbing the required marginal; compatible labels under two Markov conditions give the constrained inequalities. | Hayden–Jozsa–Petz–Winter, Linden–Winter, Cadney–Linden–Winter, Majenz. [P004] [P005] [P008] [P023] | Approximation to the ray asks for quantitative control of the defects simultaneously and at the scale of the entropy vector. An exact direct sum need not persist under a small entropic defect. [P004] [P025] [P040] |
| Approximate recovery and interpolation | With root fidelity $F_{\rm r}$, $I(A:C\mid B)\ge-2\log_2 F_{\rm r}(\rho_{ABC},(\mathrm{id}_A\otimes{\cal R}_{B\to BC})(\rho_{AB}))$ for a recovery channel. Rotated recovery maps, complex interpolation and asymptotic pinching strengthen data processing and multivariate trace bounds. | Fawzi–Renner, Junge et al., Sutter–Berta–Tomamichel, Hirche. [P024] [P026] [P085] [P094] | Several separately good recovery maps need not provide one shared classical register. Ibinson–Linden–Winter quantify the gap from exact Markov states; relative entropy of recovery also fails as a proposed general lower bound on CMI. [P025] [P094] |
| Symmetric extension, de Finetti, approximate cloning, redistribution | An already extendible state has product-mixture approximations. Optimal cloning quantifies fidelity loss. State redistribution transports correlations with a reference at a rate set by CMI. | Christandl–König–Mitchison–Renner, Werner, Devetak–Yard. [P034] [P035] [P036] | Extension assumes shareability; cloning incurs an error; redistribution moves a system. None of these cited theorems leaves two overlapping joint marginals with the copy identities for every input. [P033] [P034] [P035] [P036] |
| Representation theory and compatible spectra | Kronecker coefficients encode compatibility of joint and local bipartite spectra. Recoupling coefficients treat overlapping tripartite reductions, yield SSA and distinguish exponential from polynomial asymptotics. A complete semidefinite hierarchy can refute specified spectra in all local dimensions. | Christandl–Mitchison, Christandl–Şahinoğlu–Walter, Huber–Wyderka. [P030] [P031] [P032] | Each entropy coordinate collapses many spectra to one number. Refuting one list of spectra across dimensions still leaves all other lists and sequences with the desired entropy direction. [P009] [P031] [P032] |
| Group and phase-space models | Finite subgroup indices encode classical entropy inequalities; finite-group counting gives a direct Zhang–Yeung proof. Stabilizers have a phase-space model up to local corrections. Polyquantoid transformations relate formal cone symmetries. | Chan–Yeung, Gross–Walter, Linden et al., Nieuwboer–Pathirana, Matúš. [P006] [P007] [P067] [P068] [P084] | A general state has no established classical group representation up to local shifts. Ingleton-violating states already exclude the stabilizer model as a universal one. [P006] [P011] |
| Gaussian determinants, trace duality and heat flow | Log determinants and an integral representation yield balanced Gaussian entropy inequalities. Brascamp–Lieb duality converts entropy inequalities to matrix exponential inequalities. Heat flow proves the conditional bosonic entropy-power inequality. | Gross–Walter, Rubboli et al., Berta–Sutter–Walter, De Palma–Trevisan. [P007] [P057] [P072] [P073] [P098] | Gaussian marginal spectra are determined by special covariance data. In the heat-flow result the channel and independence hypotheses carry information absent from an arbitrary four-party vector. In the trace-duality route a new operator estimate is still required. [P057] [P072] [P073] |
| Holographic contraction, graph cuts, tensor networks | Reassembling minimal surfaces or graph cuts proves holographic inequalities; stabilizer tensor networks realize hypergraph cut vectors in the appropriate limit. There are exact simple-tree and combinatorial criteria in restricted models. | Hayden–Headrick–Maloney, Bao and coauthors, Walter–Witteveen, Hubeny–Rota, Grimaldi and coauthors. [P050] [P051] [P052] [P053] [P082] [P096] | Holographic monogamy fails for a shared bit. Four-party hypergraphs themselves satisfy Ingleton. They cannot approximate R7 or R8, which violate it by a strict amount. [P006] [P011] [P051] [P052] |
| Marginal independence, LP and coarse-graining | Subadditivity saturation records which disjoint systems have zero mutual information. Klein’s condition prunes inconsistent patterns. Grouping subsystems in realized vectors produces lower-party inner bounds. A dual LP proves implications of a given finite inequality system. | Hernández-Cuenca–Hubeny–Rangamani–Rota, He–Hubeny–Rota, Huang–Rippchen–Berta. [P041] [P042] [P043] [P044] [P046] [P056] | Compatibility of a pattern with SSA supplies neither a state nor its full entropy vector. The outer LP can identify a separating functional only relative to the assumptions put into it. [P043] [P046] [P056] |
| Operator algebras and free probability | Commuting squares of observable algebras give generalized SSA. Free entropy is monotone in a free analogue of normalized independent summation. | Gao–Junge–LaRacuente, Shlyakhtenko. [P070] [P071] | The former theorem assumes specified subalgebras and conditional expectations; the latter uses a different entropy and notion of independence. No conversion to an additional linear constraint on arbitrary finite tensor factors was located. [P070] [P071] |

## Searches for states

The search target determines what a numerical result means. A candidate-inequality score measures signed distance to a hyperplane after a normalization is specified. Several physically distant vectors may give the same score, including zero for a product state. A result about proximity to R7 or R8 needs a scale convention, the whole 15-coordinate residual and the dimensions searched. *My reading* is that none of the unrestricted searches below reports that combination. [P003] [P005] [P011] [P012] [P056] [P090]

| Search and objective | States or formal objects explored | Reported outcome |
|---|---|---|
| Roberts and the early Bristol collaboration, outer-ray construction | Enumerated the 15-dimensional outer cone. Used Bell/GHZ states, qutrits and qubit-code constructions. Roberts discusses trying to interpret the remaining integer coordinates as 12 or 14 qubits shared over five labels. | 36 labelled directions have explicit witnesses. No state on the remaining 40; later excluded exactly. No approximate witness or best distance is reported in the thesis chapter. The earlier unpublished collaboration is acknowledged by Linden–Winter. [P003] [P004] [P079] |
| Ibinson and the Bristol group | Later work credits Ibinson’s thesis with stabilizer constructions and numerical evidence. Winter’s 2009 workshop abstract records related work with Ibinson and Linden. | The original thesis could not be retrieved. State ansatz, dimensions, normalized distances and seeds for this particular search are **unsourced**. The printed constructions can be recovered independently from the later paper and Roberts. [P003] [P006] [P009] [P010] [P093] |
| Cadney–Linden–Winter; Winter’s subsequent account | Numerical optimization on quantum states with small local dimensions. Winter specifies local dimension $<5$ for Zhang–Yeung, one DFZ inequality and several unnamed candidates. He separately describes pure-state checks by reduction to basic inequalities. | No physical negative value reported for those candidates. The sources do not give a per-candidate list of dimensions, ansatz, number of starts, best slack, tolerance or angular distance to either ray. I could not establish that the two reports describe independent runs. [P003] [P005] [P011] |
| Bao–Cao–Walter–Wang, §4.2 | Formed signed combinations of graph-derived identities and screened inequalities on ray representatives, relabellings and an additional proposed vector. | Eqs. (4.5) and (4.6) passed the selected tests. The authors suggest random five-party pure states as future work. The text does not record such a random search, local dimensions or a minimum. [P012] |
| Exact diagonal witness and GHZ scan | The 2026 project checked discrete four-bit supports, then varied $p$ in a GHZ projector of weight $p$ plus the basis projectors $1010,1001$ of weight $(1-p)/2$ each. | Against BCWW, $p=3/4$ gives the exact second witness. The reported scan peaked near $p=0.773$ at $+0.114511$ bits within this family. The repository also identifies a relabelled older DFZ distribution as a counterexample. These are neither ray distances nor Zhang–Yeung violations. [P006] [P015] [P063] [P064] [P065] |
| Classical numerical and almost-entropic inner bounds | Support enumeration and weight optimization; convolution and transformations of almost-entropic points; a 2024 convolutional-network search on four four-letter variables. These apply directly to diagonal density matrices when an actual distribution is produced. | Zhang et al., Table 2, give normalized Ingleton scores of $-0.0893733002$ for a finite distribution and $-0.0925001031$ after a transformation. Read the second as a bound in the almost-entropic construction. Neither optimization targets the 15-coordinate R7/R8 directions. [P081] [P090] [P097] |
| Coarse-graining and graph searches | Higher-party states and graphs yield constructive projected inner bounds. In six-party holography, the reinforcement learner searched graphs with up to 13 internal vertices for three of its remaining targets. | The four-party coarse-graining results recover the stabilizer rays. The six-region graph search and subsequent independent realizations concern different rays in a different cone. They demonstrate how a bounded numerical failure can be overturned by an exact witness. [P044] [P046] [P047] [P048] [P049] |

**Best documented distance to either exceptional direction:** no value was located in the refereed literature. One self-published submission dated 2 December 2026 (no journal peer review; its author reports an independent review before freezing it on 3 December 2026) reports distances (summed slack of the tight basic inequalities, divided by the sum of the entropies) at local dimensions $(2,2,2,2,4)$, $(2,2,2,2,16)$, $(3,3,3,3,3)$, $(3,3,3,3,9)$ and $(4,4,4,4,4)$: for the first ray the best reported value is $1/9$, equal to the stabilizer baseline; for the second the best reported value is $0.0699$, at dimensions $(3,3,3,3,3)$, against a separate stabilizer baseline of $1/17\approx0.0588$. [P108] A bounded search of this kind is a benchmark, not a measured positive gap. For example, the fixed-orientation Ingleton deficit of 2 in the table is an exact property of a target vector; the classical GHZ and binary examples have physical entropy vectors but answer different optimization questions. In particular, normalized Ingleton in the classical studies is divided by the full joint entropy, while the cited BCWW margins are raw bits. [P015] [P066] [P081] [P003] [P004] [P006] [P011] [P063] [P064] [P090]

## Who is working on it, 2024 to 2026

These are dated public contributions. A listed paper establishes activity on its stated question only; it does not establish that its authors are pursuing the unrestricted question privately. [P044] [P046] [P047] [P056] [P057] [P059]

| Contributors | Public contribution | What was checked |
|---|---|---|
| Shao-Lun Huang, Tobias Rippchen, Mario Berta (2024 tool, 2025 paper) | qITIP implements implication by LP. Its Eq. (35) proves a five-party basic precursor used in the classical proof of Zhang–Yeung. Its constrained example certifies non-derivability from the basic inequalities. | Published ISIT work with explicit input and certificates. The fifth register would need to be a quantum conditional copy to recover the desired four-party conclusion. The November problem record explicitly distinguishes the two. [P056] [P060] |
| Roberto Rubboli, Bartosz Regula, Mario Berta, Ludovico Lami, Marco Tomamichel (November 2026) | Their review preprint §III.F states the open unrestricted question. Equations (339), (342), (344) and note 19 give the balanced Gaussian result at order one and nearby orders. | I checked the theorem statement and the integral and high-noise argument in the preprint. Gross–Walter independently establishes the older Rényi-2 case. I did not find a second independent proof of the full 2026 extension. [P007] [P057] |
| Drew Stone’s public project (August–October 2026) | An existing corpus contained the corrected five-atom counterexample to BCWW. First discovery is unattributed. The August verification logs identify GLM-5.2; separate Claude Fable 5 sessions checked the witness, and one produced the reweighted GHZ example. A later bounded repair search ended without a repair. | The original archived smoke test used a different support. I compared the corrected support and exact sign with the original Eq. (4.6). The repository reports a Lean 4 kernel check and supplies formal material; I did not rerun it or find an external peer-reviewed replication. The separate project checks and the exact integer comparison are publicly inspectable. [P012] [P063] [P064] [P065] [P102] |
| Temple He, Veronika Hubeny, Massimiliano Rota; Temple He, Jaeha Lee, Hirosi Ooguri; Austen Fletcher (2024–26) | Of 208 new six-party subadditivity-ray orbits compatible with SSA, 52 violate a known holographic inequality. The first enumeration gave graph models for 150 of the other 156, including 148 trees. Reinforcement learning found graphs for 146, 180 and 181. Fletcher deposited integer models for 110, 145 and 168 in August 2026. | Fletcher reports that He independently verified the graphs in Mathematica and had earlier unpublished realizations with collaborators. Bruneton records checking all 189 target coordinates and withdrawing the proposed open problem in November. This closes the six listed graph cases; it supplies no R7/R8 witness for the four-party basic cone. [P046] [P047] [P048] [P049] |
| Veronika Hubeny, Massimiliano Rota; Guglielmo Grimaldi, Matthew Headrick, Veronika Hubeny, Pavel Shteyner (2025–26) | Chordality characterizes simple-tree realizability in the stated model. Separate combinatorial work gives a necessary and sufficient criterion for holographic inequalities and settles four conjectures about them. | These are statements about specified graph models, with proofs in the papers. The simple-tree obstruction is compatible with a cyclic graph witness. [P048] [P082] [P096] |
| Xidan Song, Ruifeng Cao (October 2026, revised preprint) | Report a strict inclusion for five-party stabilizers inside the quantum linear-rank cone. From six parties, qubit and odd-dimensional stabilizer cones can be incomparable. | The preprint supplies code/erasure-based arguments. I found no independent verification of this new theorem in the surveyed sources. The known four-party stabilizer characterization has a different party count. [P006] [P058] [P087] |
| Jiang Chang; Harold Nieuwboer and Lubashan Pathirana; Rostislav Matveev and Andrei Romashchenko (2025–26) | Chang’s classical preprint reports a rational upper bound $19/124$ on the magnitude of negative normalized Ingleton, using copy programs with ChatGPT, Codex and Claude assistance. Nieuwboer–Pathirana give a short finite-group proof of Zhang–Yeung. Matveev–Romashchenko quantify classical stability of constrained Ingleton. | Chang supplies exact certificates and compares 213 distinct catalogued copy programs. I did not replay them or locate external checks of these new claims. Earlier independent classical proofs of Zhang–Yeung exist. None of the three papers asserts unrestricted quantum validity. [P013] [P014] [P015] [P066] [P067] [P068] [P095] |
| Jean-Philippe Bruneton; Quantum Information and Quantum Computation Open Problem Zoo (November 2026 records) | Bruneton’s independently maintained, AI-assisted catalogue lists E13. The Zoo lists the four-party Zhang–Yeung question as open in its 23 November update. | These are status records. The recent review is the stronger mathematical source. Vienna’s own live list and its solved rank problem have separate provenance. [P057] [P059] [P060] [P061] [P062] |

## Solved neighbors

| Result | Method and possible transfer (my reading) |
|---|---|
| Approximate Markov recovery (2015 onward) | Fawzi–Renner obtain fidelity control independent of dimension. Universal recovery and multivariate trace methods strengthen data processing. The remaining issue in the cone problem is how to combine overlapping reconstructions into one entropy inequality. [P024] [P025] [P026] [P085] [P094] |
| Five-region static holographic cone (2019) | Hernández-Cuenca constructed graphs for every extreme direction of a candidate outer cone. This is precisely the kind of completeness certificate that an equality answer to the four-party quantum problem requires. The relevant physical state family here is much larger. [P001] [P004] [P050] [P077] |
| Carlen–Frank–Lieb trace conjecture (2020) | Zhang’s variational representation gives sharp convexity and concavity results for matrix trace functionals. For a proposed entropy inequality, the transferable step would be finding a trace inequality whose derivative or dual has the required coefficients. [P026] [P072] [P076] |
| Vienna’s rank problem (proof posted 2021, solution recorded 2022) | With $r_J=\mathrm{rank}(\rho_J)$, the missing inequality is $r_{AB}r_{AC}\ge r_{BC}$ for a tripartite mixed state, equivalently for a four-party purification. Matrix canonical forms settle the outstanding case. Log-rank is Rényi order zero. At positive orders $0<\alpha<1$ the quantum region’s closure is the nonnegative orthant; for $\alpha>1$ the closed convex conic hull is the orthant, with nonlinear restrictions still possible. Neither argument passes through $\alpha=1$. [P011] [P037] [P038] [P039] [P062] |
| Compatibility of full marginal spectra (2025) | Huber–Wyderka give a complete SDP hierarchy with dimension-free refutations. It is a way to test concrete spectra suggested by an ansatz; concluding separation for all spectra giving a near-target entropy vector would require much more. [P009] [P030] [P031] [P032] |
| Balanced Gaussian transfer at order one (2026 preprint) | Integrating log determinants of covariance matrices gives the forward implication; encoding high-amplitude classical Gaussian displacements gives the reverse. Balance cancels the additive local terms. This supplies a worked model for the transfer conjecture with an explicit representation of all the marginals. [P005] [P007] [P020] [P057] [P098] |
| Stability with small conditional information (2025–26 classical preprint) | Matveev–Romashchenko Theorem A assumes $\max\{I(X:A\mid Y),I(Y:A\mid X)\}\le\varepsilon I(X:Y)$ and bounds negative Ingleton by $O(\sqrt{\varepsilon})I(X:Y)$. A homogeneous error tending to zero would suffice to exclude a fixed violating direction if a quantum counterpart applied there; a linear penalty is impossible in this classical setting: the paper's Remark 3 says the $O(\sqrt{\varepsilon})$ term cannot be replaced by a function of order smaller than $\varepsilon^{2/3}$. [P004] [P022] [P095] |
| Other recent entropy applications | A 2026 preprint of Zhou Gang represents CMI by sums of positive terms. Greaves–Zhu report settling the Bannai–Ito multiplicity conjecture for symmetric $Q$-polynomial association schemes using known quantum entropy inequalities. Both illustrate productive uses of SSA; neither claims an additional four-party entropy inequality. I found no independent recheck of these preprints. [P075] [P089] |

## Corrections to the brief

| Recollection | Verdict after checking |
|---|---|
| “Open since about 2004.” | The cone question is explicit in Pippenger’s **2002 technical report / 2003 journal paper**. Lieb studied higher-order extensions earlier, in 1975. The specific constrained theorem and exact ray obstruction are from the 2004 Linden–Winter preprint, published in 2005. [P001] [P004] [P006] [P100] |
| “All inequalities for three parties follow from SSA.” | Yes for **unconstrained homogeneous linear marginal von Neumann entropy inequalities** with weak monotonicity included by purification. Pointwise membership in the unclosed entropy-vector set is a different question. Araki–Lieb gives the familiar bipartite triangle inequality. [P001] [P002] [P040] [P101] |
| “Four-party stabilizer equals SSA plus Ingleton.” | Yes for the **closed conic region**, with the basic quantum inequalities and the permutations in the purified description. The proof constructs the extreme directions of the resulting intersection. General four-party states can lie outside it. [P006] [P007] |
| “Only Ingleton-violating extreme rays are not known to be realized.” | The eight-orbit list is a list for the **basic outer cone**. Exactly six orbits are attained. For the two exceptional orbits, exact realization is **proved impossible** and approximate realization remains open. Each violates a symmetry image of Ingleton. Fixed labels matter. [P003] [P004] [P006] [P011] |
| “No quantum state is known to violate Zhang–Yeung.” | Supported as a literature-status statement at the cutoff. The 2026 Gaussian theorem and the pure-state result exclude important special cases. The explicit 2026 violating state pertains to BCWW Eq. (4.6), and the automatic five-party proof pertains to a precursor. [P003] [P056] [P057] [P060] [P063] |
| “The Open Quantum Problems entry.” | E13 belongs to Bruneton’s independent catalogue. The Vienna site does have a related **solved** problem, number 41, about **ranks** of reduced states. I did not find a Vienna entry for the unrestricted four-party von Neumann question. [P039] [P059] [P061] [P062] |
| The Majenz thesis and the later copies of the ray table | Majenz’s doctorate gives Theorem 2.9; the earlier **master’s** thesis covers isolated rays, symmetry and stabilizers. For R7, use the Linden–Winter vector or Winter’s slides rather than the erroneous $CD$ entry in BCWW Table 1. [P004] [P008] [P009] [P011] [P012] |

## What I could not find or could not read

* **Search coverage.** I searched arXiv, journal and university sites, thesis collections, teaching and workshop materials, Semantic Scholar citation lists, MathOverflow and the two distinct open-problem projects. I traced cited works backward from the anchor papers and searched forward for the anchors’ titles, authors, tools, conjecture statements and exceptional rays. Direct Google Scholar access returned HTTP 403. Indexed searches and Semantic Scholar supplied partial coverage of that trail. The relevant MathOverflow answer I located addresses classical entropy. The most recent primary status check I found was the November review, corroborated by the November Zoo entry. [P001] [P003] [P004] [P005] [P006] [P007] [P008] [P011] [P013] [P014] [P056] [P057] [P059] [P060] [P061] [P078]
* **Missing originals.** The URL for Ben Ibinson’s Bristol PhD printed in Linden et al. returned 404, and I found no retrievable archived copy at that address. The 2013 stabilizer paper and BCWW give 2006; Majenz’s master’s thesis gives 2008. No separately published version of the eight-author work cited as “in preparation” by Linden–Winter was located. The register labels both as cited only. For the 1975 Lieb discussion and Ingleton’s 1971 chapter, I relied on the account in the stabilizer paper; Lindblad’s result is recorded through Ruskai’s account. [P006] [P027] [P088] [P100] [P106] For their mathematical content, Roberts is the accessible independent source for constructions; the claims about unpublished numerical searches remain attributed. [P003] [P004] [P006] [P009] [P010] [P012] [P079]
* **Limits of negative findings.** I found no published all-dimension separation of $Q_4$ from $B_4$, no approximating sequence for either exceptional ray, no public normed best-distance table, and no definite attribution for all candidates in Winter’s “few others.” Classical catalogue entries and their permutations are referenced by family and theorem rather than counted as individually tested quantum claims. A source count cannot certify completeness for unpublished work, private searches, or the unenumerated classical inequalities. [P003] [P004] [P005] [P011] [P014] [P015] [P018] [P057] [P060]
* **Independent checks.** The five-atom witness includes an elementary exact sign check and the project reports a Lean formalization. I inspected the written certificate and the source equation. I did not execute the Lean project, rerun state optimizations or reproduce the six-region graph enumerations. The named independent graph verification comes from the deposit and Bruneton’s separate record. [P012] [P047] [P048] [P049] [P063] [P064] [P065]

**Reading count.** The [register](papers.md) contains **106 sources**, of which **12 were read in full**. Full reads include four mathematical papers, one workshop slide deck and seven catalogue or project pages. Of the other 94, 89 were read in part and five were reached only through citations. Two more sources, P107 and P108, were added on 2 December 2026 after review and read in part, which makes 108. Four more, P109 to P112, were added on 3 December 2026 from the attacks of the first proof round (three read in part, one reached only through citations), which makes 112. Four more, P113 to P116, were added the same day from the second proof round, read at the level of the abstract, which makes 116. [P004] [P005] [P007] [P011] [P049] [P056] [P059] [P060] [P061] [P062] [P063] [P064]

**Three facts that change the research strategy (my reading).**

1. **There are two directions to target.** Both are impossible at every finite dimension on the exact ray. An equality result needs sequences for both; a strict separation needs to exclude even one direction from the closure. A normalized 15-coordinate residual makes a numerical state search comparable across dimensions. [P001] [P003] [P004] [P011]
2. **Two exact Markov constraints already buy one quantitative coefficient.** Majenz absorbs the entire third defect with coefficient one. The remaining obstacle is simultaneous, dimension-independent control when the first two equalities are relaxed. The classical stability theorem and the quantum recovery counterexamples give concrete benchmarks for such a claim. [P004] [P008] [P024] [P025] [P094] [P095]
3. **The candidate determines the useful state family.** A five-atom diagonal state disposes of BCWW. To falsify Zhang–Yeung one must leave diagonal, pure four-party and stabilizer examples, and the 2026 Gaussian result excludes a further structured route. Reproducing the BCWW witness is a check on signs and labelling before interpreting a search for a genuinely new violation. [P003] [P007] [P012] [P013] [P057] [P063] [P064]
