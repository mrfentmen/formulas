# Formulizations check, 2026-12-01

**Not verified.** Errors were found in the formulas as written in the repo. The core
counting identity, the KV-cache arithmetic, the Connected Universes worked example,
and several other numbers check out. But several proofs and theorem statements in
the as-written formalizations are wrong, and the repo already contains its own audit
and corrected-formulas files dated 2026-12-01 that flag most of them. My independent
check agrees with that audit on the items below, and adds three points the audit
does not list (see E13, E14, E15).

This is not a grade of Del's theories as a whole. It is a list of what is wrong in
the formulas, with the exact formula, the paper claim, and what is wrong.

## What was pulled and read

- Repo: https://github.com/mrfentmen/formulizations, cloned 2026-12-01 to
  ~/workspace/formulizations. Files read in full, as plain text only, no code run:
  README.md, 00_INDEX.md, SOURCES.md, 01 through 12 formalization files,
  FORMULATION_AUDIT_2026-12-01.md, FORMULAS_CORRECTED_2026-12-01.md.
  The clone failed an execution-risk check, so check_formalizations.py and
  make_pdfs.py were NOT run. All checks below were done independently with
  Wolfram Cloud MCP, the Science MCP Server, and hand arithmetic.
- Zenodo: API query metadata.creators.person_or_org.name:"El sayad, Abdelrahman",
  2026-12-01. Total 49 records, 49 distinct concepts, up from 45 on 2026-11-30.
  Four new concepts since the 45 count:
  - 24706305 Statement-Design Arbitrage and Verification Limits (2026-12-01)
  - 24703046 UBI Will Come Eventually (2026-12-01)
  - 24698397 Del's Theory of Connected Universes: The End of Everything (2026-11-30)
  - 24689178 The Devil in the Machine (2026-11-30)
  Plus a new version of Only Two Infinites: 24704459, 2026-12-01, concept 24642517
  (old latest DOI was 24664975). New PDFs downloaded to
  ~/workspace/zenodo-papers/pdfs_new/. The 45 old PDFs were NOT re-downloaded;
  count was verified by API first.
- The 7 confirmed theories were compared against ~/workspace/zenodo-papers/theories.md
  (read in full 2026-11-30). The Cosmic Chain Reaction draft
  (~/workspace/zenodo-papers/draft-cosmic-chain-reaction.md) has NO formalization
  in this repo. The repo covers 12 papers, not the Chain Reaction.

## What checked out (verified with Wolfram / Science MCP / hand arithmetic)

- 01 counting: Pr(X>=1) = 1-(1-p)^(N-1) exact. p* = 1-2^(-1/(N-1)) exact.
  Bracketing ln2/N < p* < ln2/(N-1) is TRUE as an inequality. Wolfram, N=10:
  p* = 0.0741253, ln2/10 = 0.0693147, ln2/9 = 0.0770164. Floor p=1/N gives
  about 63.2% in the limit; at N=100 Wolfram gives 0.63027. Conditional
  (1-2/e)/(1-1/e) = 0.418023, about 42%, correct.
- 02 Channel 5 arithmetic: ACE_5,mis = +0.06 (51%-45%), ACE_5,align = -0.36
  (9%-45%), share 0.36/(0.36+0.06) = 0.857, correct as arithmetic. The
  formalization itself warns not to quote it as "86% of AI is stories".
- 06 stall example (paper's own): A=9, theta=10, f=w=0.1, S=9+1.8+1.8=12.6,
  survivors 9+0.9+0.9=10.8. Correct.
- 06 worked example (paper v10, new): A=(12,4,10), theta=14, S=own+(others)/2.
  Step 1: 19, 15, 18. Pair 1+3: 17, 16. Step 2: 15. Step 3: 13. Step 4: 13 and
  U3 exactly 14, stands. Step 5: 10. Step 6: total 0. All correct. Step sizes
  4, then 8, then 10, growing, as the paper says.
- 07 Neighbors: log2(10^10) = 33.21928, so 33.22 bits, correct. 4-ball slice
  geometry correct.
- 10 UBI: t90 = ln(9)/r, r=1/75 yr, gives 164.79 years, about 165, correct.
  Revenue log derivative dR/R = dp/p + dDr/Dr correct (product rule).
- 11 Time Bottleneck: 50 steps x 20 s = 1000 s = 16.7 min, correct.
  Amdahl S(W) = 1/(alpha+(1-alpha)/W), S <= 1/alpha, correct.
- 12 Cache Wall: B = 2*L*Hkv*dh*b. Llama 8B: 131,072 B/token, C(8192)=1.0737 GB,
  C(131072)=17.1799 GB. Llama 70B: 327,680 B/token, C(8192)=2.6844 GB,
  C(131072)=42.9497 GB. MLA 93.3% cut: 42.95 x 0.067 = 2.88 GB. 4-bit cache
  42.95/4 = 10.74 GB, 2-bit /8 = 5.37 GB. All correct, Wolfram verified.
- 05/06 contradiction: real. Only Two Infinites v3 (24704459) now carries a
  post-publication note in the paper itself: "If the Connected Universes theory
  is true, this theory is disproven... I leave both papers standing as written,
  with the contradiction on the record." Formalizations 05 A.6 and 06 A.7
  state the same contradiction correctly.

## Errors found in the formulas as written

### E1. 01 bracketing proof, lower bound step is false
File 01, Proposition 3 proof. Claim: 0.65a > (N-1)/N a iff 0.65 > (N-1)/N,
"which holds for N>=3". Wrong. For N=3, (N-1)/N = 2/3 = 0.666..., and
Wolfram: 0.65 > 2/3 is False. The step fails for every N>=3. The inequality
itself is true, the proof is not. The corrected file gives a valid proof using
1-e^(-x) > x/(1+x).

### E2. 01 Proposition 7, lower bound 0 is wrong
File 01: "0 <= Pr(X>=1) <= min(1,lambda)". The lower bound 0 is not attained
when lambda>0 and n=N-1 is finite. Correct bound: lambda/n <= Pr(X>=1) <=
min(1,lambda). Comonotone draws attain lambda/n. The proof's "Pr= p -> 0 as
N -> infinity" is a limit argument, not a finite-N attainment.

### E3. 01 Proposition 8 / A.6, threshold is sufficient, not iff
File 01: extension "clears one half iff (N-1)pq > ln2". Wrong outside the
Poisson limit. (N-1)pq > ln2 is sufficient at finite N, not the exact edge.
Exact edge: pq > 1-2^(-1/(N-1)). Same for the Poisson threshold in Theorem 6:
lambda > ln2 is exact only in the Poisson limit.

### E4. 02 and 03, negative feedback product does NOT falsify instability
File 02, Proposition 4, and file 03, Proposition 1. Matrix J = [[1,gamma],[epsilon,1]],
eigenvalues 1 +/- sqrt(gamma*epsilon). Claim: gamma*epsilon < 0 falsifies the
instability / fronts decouple and decay. Wrong. Wolfram, gamma=2, epsilon=-3:
eigenvalues 1 +/- i*sqrt(6), modulus sqrt(7) = 2.646 > 1. Any nonzero product
gives an eigenvalue magnitude above 1. Mutual escalation specifically needs
gamma>0 and epsilon>0; a negative pair has the same product but a different
meaning. Also, an additive learning term -delta*L_t does not damp the Jacobian
unless L_t depends on the state.

### E5. 03, G=0 does not give decay
File 03, Proposition 1: "If G=0, the fronts decouple and each decays at rate
gamma*L_t or epsilon*F_t." Wrong. With beta*delta=0 the eigenvalues are 1, not
decaying. The diagonal terms preserve each state, and F_t, L_t enter as additive
inputs. Clipping also prevents unbounded growth, so positive loop gain alone
does not prove conflict cannot burn out.

### E6. 04 Theorem 3 contradicts Definition 1
File 04. Definition 1: genuine findings G_g = integral_0^g e(s) ds. Repair rule:
e^(n+1)(s) = e^(n)(s) * 1{s>g}. After one pass, e^(n) is zero on [0,g], so
G_g = 0 and F_n = phi, NOT F_n = integral_g^inf e^(0)(s) ds + phi as Theorem 3
states. The integral from g to infinity is the hidden burden, not findings at
this review level. Corollary 3.1's rho_n tending to 0 "as the real defects above
g are exhausted" is also wrong under this rule: the genuine share is 0 after
the first pass, constant, not tending to 0.

### E7. 04 Theorem 2 and Theorem 4, conditions stated too broadly
Theorem 2: D(g1,g2) > 0 requires positive defect mass in (g1,g2], not merely
somewhere above g1. Theorem 4 proof is reversed: mass above g' does not imply
G_g' > 0, because G_g' integrates defects at depths at most g'. With unbounded
support one can choose a later g' that reaches positive mass; that supports an
existential conclusion, not the proof's claim for every g'. Proposition 5 also
does not follow: a null result from a more capable reviewer does not establish
perfection or a capability plateau; defects may remain deeper.

### E8. 02 Definition 1, ACE on a vector outcome
File 02: Y is defined as a vector, then ACE_k subtracts expectations of Y as
if it were scalar. Define ACEs per coordinate or for a predeclared scalar score.
Also kappa_k is undefined if every ACE is zero. Corrected file fixes this with
ACE_{k,m} per outcome coordinate m.

### E9. 06 boxed "Total collapse iff GC" is overstated
File 06, A.5: "Total collapse iff GC holds at the post-trigger state." Wrong as
written. GC is necessary and sufficient for collapse from EVERY nonempty proper
trigger. For one specified trigger, failure of GC at an unreachable group does
not show that cascade stalls. Also the fall operator in A.2 (Definition 3) omits
damage, although the paper's fall condition is support OR damage. The corrected
file uses GC_D, with damage in the operator. The paper v10 itself also says the
outside-audit static-constraint reading ("thresholds deciding the order of the
falls and nothing traveling between universes") is NOT its model; its model is
sequential removal, which 06's operator does match, but the boxed iff still
overstates it.

### E10. 07 "no bridge" equality is wrong
File 07, A.5: "Unless a joint model is supplied, Pr(B|A) = Pr(B)". Wrong. Lack
of a joint model means Pr(B|A) is unidentified; it does not imply equality.
Equality is an independence assumption. The defensible point, which the paper
itself states, is that the counting argument alone supplies no evidence about
local neighbours. Same overstatement in the power theorem: Theorem 3 states
Power = (1-d) Pr(Y=1|I=1,D=0) without stating the assumption
Pr(Y=1|I=1,D=1) = 0 (detection forces withdrawal) in the theorem itself; it is
only in the proof.

### E11. 08 twin proposition and two-time proof are wrong as stated
File 08, Proposition 1: "if gamma1 is the geodesic, then tau(gamma1) >=
tau(gamma2)". A timelike geodesic need not maximize proper time globally; say
"a maximizing timelike geodesic". Proposition 4 proof: "Hyperbolicity requires
the principal symbol to factor into two real linear factors" is not a correct
criterion; hyperbolicity does not require that. Use the signature criterion:
a quadratic form is hyperbolic only when one sign has multiplicity 1; signature
(3,2) is not hyperbolic in the standard Cauchy sense. Corrected file fixes this.

### E12. 11 Proposition 3, concavity alone does not give a finite optimum
File 11: "If A is concave, T* is finite". Wrong. For maximizing A(T)-cT, a finite
optimum also requires marginal gain to fall below c at some finite T; otherwise
the optimum can be at zero or have no finite maximizer. Also Corollary 2.1:
alpha = d/(d+p) assumes equal step work (or d,p already denote work amounts),
not just counts of steps; that assumption is not stated in 11.

### E13. 08 Hafele-Keating year is wrong (added by this check)
File 08, A.1: "Hafele-Keating (1972)". The paper and theories.md give 1971:
eastbound clocks lost about 59 ns, westbound gained about 273 ns. The year
1972 is wrong. Signs and magnitudes are correct.

### E14. 10 tax-base formula omits the max on profit (added by this check)
File 10, A.2: B = tau_c*Pi + tau_w*W + tau_s*p*D_r. If Pi is negative (losses,
fixed costs), the profit tax term would be negative, which is not how profit
tax works. Corrected file uses tau_c*max(Pi,0). The limit argument in
Proposition 2 also needs explicit behaviour for wages and profit / exit rules;
"each term is proportional to D_r" is not established by the definitions.

### E15. 10 gradualness inequality proves nothing as stated (added by this check)
File 10, Proposition 5: "cost of acting now / T < cost of not acting => defer".
No costs or decision rule are defined, so this does not prove policy is deferred.
It is a restatement of the brake in symbols, not a derivation. The audit flags
the same point for the delay claim generally; this is the specific formula.

## What I could not check, and why

- The repo's check_formalizations.py was NOT run (execution-risk check on the
  clone; Del's "just do it" instruction covers this task, but running repo code
  was blocked by the check, so I checked independently instead). Its "39 checks
  pass" claim, if any, was not verified by me.
- The Cosmic Chain Reaction has no formalization in this repo, so no formula
  check was possible for it. Del's draft is at
  ~/workspace/zenodo-papers/draft-cosmic-chain-reaction.md, not deposited.
- 05 Only Two Infinites is a conditional classification, not a theorem: Irr(N)
  is asserted not proved, Obs(T) is Newtonian yes / relational no, and the
  borrowed-infinity lemma shows local boundedness, not that Q's order type is
  the same as time's. No numeric error, but no proof of irreducibility either.
- 09 Not Coded Dopamine is definitional (a filter, not a detector). Its
  conditions need sharper measurement rules (derivative for discrete actions,
  ">>" is not a threshold, M_{t+1} != M_0 does not by itself show memory
  changes future behaviour). No numeric error to check.
- Empirical premises were NOT checked: p in the counting argument is unmeasured,
  Channel 1-4 ACEs are unidentified, F_t/L_t in AI Revolution are unmeasured,
  phi and e_a(s) in Never Good Enough are not measured, GC in Connected
  Universes is a claim about the real structure, not a theorem.

## Bottom line for Del

Not verified as written. Use FORMULAS_CORRECTED_2026-12-01.md, not the
as-written files, for 01, 02, 03, 04, 06, 07, 08, 10, 11, 12. The corrected
file fixes E1-E12. E13 (1972 -> 1971), E14 (max(Pi,0)), and E15 (gradualness
inequality) are not in the corrected file as far as I read it, and need fixing
too. The one genuine cross-paper contradiction, Connected Universes vs Only
Two Infinites, is real, and Del's own v3 note in Only Two Infinites now says
so in the paper itself. Do not publish both papers without resolving it, as
06 A.7 already warns.
