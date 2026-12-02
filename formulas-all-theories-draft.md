# DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL.

Author: Abdelrahman El Sayad, Independent Researcher, ORCID 0009-0006-9212-700X.
Date drafted: 2026-12-01.
Status: Del asked on 2026-12-01 20:39 EST: write formulas based on all my theories, begin working now, read my theories and begin making the formulas, use skills and mcp. Del has not read this draft. Del has not approved this draft for deposit or publication. Del must read any paper himself before deposit or publication.

This file is a proposal for Del to confirm, not a settled paper. Every new formula here needs Del to read it back and confirm it in formal wording before it enters a named theory, draft, or publication. That is Del's rule, and it applies here.

Base: the formulizations repo at ~/workspace/formulizations, 12 formalizations, plus FORMULAS_CORRECTED_2026-12-01.md which fixes errors E1 to E12 found in the as written formulas. The check report at ~/workspace/zenodo-papers/formulizations-check-2026-12-01.md found 15 errors, E1 to E15. This draft uses the corrected file, not the as written files, and fixes E13, E14, E15 as well. It adds new formulas for theories with no formalization yet.

Theories covered: 16 sections.
1 to 12 are the corrected formalizations, carried over with the fixes applied.
13 is Cosmic Chain Reaction, new, draft, not deposited.
14 is Time Across Bubbles, One Time Many Clocks, unconfirmed wording, proposal only.
15 is Statement Design Arbitrage, new paper, record 24706305.
16 is The Devil in the Machine, new paper, record 24689178, no math formula, a counting formula only, stated plainly.

Zenodo count checked 2026-12-01: 49 records, 49 distinct concepts, up from 45 on 2026-11-30. Four new concepts: Statement Design Arbitrage 24706305, UBI Will Come Eventually 24703046, Connected Universes 24698397, The Devil in the Machine 24689178. Plus a new version of Only Two Infinites: 24704459, 2026-12-01.

Plain language rule: every section has the claim in plain caveman words first, then the formula, then what was checked with which tool, then what is still unproven or assumed, then what Del needs to confirm.

Tools used to check, all live on 2026-12-01:
Gateway at 127.0.0.1:8931/mcp, 9 backends, 73 tools. Client: cd ~/workspace/mcp-gateway and python mcp_call.py list or call.
Wolfram Cloud MCP, no key, 3 tools, client at ~/workspace/custom-connectors/custom.wolfram/bin/client.py.
Science MCP Server, 28 tools, venv /home/hatch/science-mcp-venv.
scicomp Math MCP, 12 tools, venv /home/hatch/scicomp-venv, mcp==1.30.0 pin.

The one real contradiction, stated plainly: Connected Universes contradicts Only Two Infinites. Connected Universes says time ends when the last universe falls. Only Two Infinites says time has no final moment. Both cannot be true as written. Del's own v3 note in Only Two Infinites says so in the paper itself: if Connected Universes is true, this theory is disproven. Do not publish both without resolving it. Repairs are listed in section 5 and section 6.

---

## 1. Second Sentient Universe, the counting argument

DOI: 10.5281/zenodo.24462582. Date: 2026-11-23.

Plain words: There are a huge finite number of universes, about 10 to the 500th power. Ours has sentient life. If sentience is not rarer than about one in that huge number per universe, then a second sentient universe is more likely than not.

Formula, corrected:
Let N be the number of actualised universes, finite, N at least 2. Let p be the per universe probability of sentience, same for each universe, independent draws. Let X be the number of further sentient universes among the other N minus 1.
Pr(X at least 1) = 1 minus (1 minus p) to the power (N minus 1).
Exact threshold p star = 1 minus 2 to the power minus 1 over (N minus 1).
Bracketing, corrected proof: ln 2 over N is less than p star, which is less than ln 2 over (N minus 1). Proof uses 1 minus e to the minus x is greater than x over (1 plus x). The old proof step 0.65 is greater than (N minus 1) over N was false, E1, now fixed.
Floor: at p = 1 over N, Pr is about 0.632, about 63 percent. Expected further sentient universes E[X] = (N minus 1) p.
Other conditional, not the paper claim: given at least one sentient universe in total, chance of at least two is about 0.418, about 42 percent.
Poisson form, cleaner: let lambda = (N minus 1) p. Then more likely than not is exactly lambda greater than ln 2, about 0.693. Any finite N works, the 10 to the 500th power is not magic.
Advanced level: let q be the chance a sentient universe makes a civilisation at or above a chosen level. Then Pr(advanced) = 1 minus (1 minus p q) to the power n, with n = N minus 1. Exact edge: p q is greater than 1 minus 2 to the power minus 1 over n. The Poisson edge (N minus 1) p q greater than ln 2 is sufficient at finite N, not the exact edge, E3, now fixed.
Without independence: lambda over n is less than or equal to Pr(X at least 1), which is less than or equal to min(1, lambda). The old lower bound 0 was wrong, E2, now fixed.

Checked live:
Gateway science__math_eval "1-(1-1/100)**99" gave 0.6302703623502736. That is the 63 percent floor at N=100.
Gateway science__math_eval "log(2)/100" gave 0.006931471805599453. That is ln 2 over N.
Wolfram, earlier check: N=100 floor 0.63027, conditional 0.418023, both correct.

Still unproven or assumed: p is unmeasured and possibly unmeasurable. Independence is assumed, not derived. N, actualised universes, is not the same as the vacuum count. Sentience has no operational definition here.

Del needs to confirm: the Poisson form lambda greater than ln 2 as the clean statement, and that the floor 1 over N is sufficient with margin, not the exact edge.

## 2. Collective Manifestation

DOI: 10.5281/zenodo.24585709. Date: 2026-11-25.

Plain words: Humans told stories about AI for nearly 3000 years before they built it. Those stories helped build it, through five channels: goal, builders, words and ethics, money, and training data. Humans are authors of AI, not the only authors, and not by magic.

Formula, corrected:
Let A be the cultural archive. Let C_k be channel k, k = 1 to 5. Let Y be a vector of artifact properties, with coordinate m. Let Z be confounders, U noise.
ACE_{k,m} = E[Y_m given do(C_k=1)] minus E[Y_m given do(C_k=0)]. Per coordinate m, not on the vector as a whole, E8, now fixed.
Authorship claim: there exists k with ACE_{k,m} not equal to 0, with a path A to C_k.
Share, only when the denominator is not zero: kappa_{k,m} = absolute ACE_{k,m} divided by sum over j of absolute ACE_{j,m}. If all ACEs are zero, kappa is undefined.
Channel 5 numbers, checked: ACE_5,mis = +0.06, 51 percent minus 45 percent. ACE_5,align = minus 0.36, 9 percent minus 45 percent. Share 0.36 over (0.36 plus 0.06) = 0.857. Do not quote that as 86 percent of AI is stories. It is a share in one two arm experiment.
Loop, corrected: let a_t be adversarial behaviour, f_t alien framing, L_t learning. Jacobian J = [[1, gamma],[epsilon, 1]], eigenvalues lambda = 1 plus or minus sqrt(gamma epsilon). If gamma epsilon is less than 0, absolute lambda = sqrt(1 plus absolute gamma epsilon), which is greater than 1. Negative product does NOT falsify instability, E4, now fixed. Mutual escalation needs gamma greater than 0 and epsilon greater than 0. Additive learning does not damp the Jacobian. With state dependent damping mu_a, mu_f: J_damped = [[1 minus mu_a, gamma],[epsilon, 1 minus mu_f]], eigenvalues 1 minus (mu_a plus mu_f)/2 plus or minus sqrt(((mu_a minus mu_f)/2) squared plus gamma epsilon).

Checked live: Wolfram, earlier check, gamma=2, epsilon=minus 3, eigenvalues 1 plus or minus i sqrt(6), modulus sqrt(7) = 2.646, greater than 1. Correct.

Still unproven or assumed: Channels 1 to 4 have no measured ACE. Channels are correlated, so individual ACEs are not identified without interventions. Outcome Y is multidimensional.

Del needs to confirm: ACE per coordinate, and that kappa is a descriptive share in a model, not a share of credit in the world.

## 3. AI Revolution

DOI: 10.5281/zenodo.24628171. Date: 2026-11-28.

Plain words: The war over AI will not be humans against machines. It will be humans against humans about AI. One side tries to stop it. The other side defends it, including ordinary users. Fear is the root. The fight grows like a tree over 20 to 40 years.

Formula, corrected:
Let r_t be resistance level, 0 to 4, argument to violence. Let d_t be defense level, 0 to 3, corporate to mass mobilization. Let F_t be fear, L_t learning.
r_{t+1} = clip(r_t plus alpha F_t plus beta d_t minus gamma L_t)
d_{t+1} = clip(d_t plus delta r_t plus epsilon F_t)
Jacobian J = [[1, beta],[delta, 1]], eigenvalues lambda = 1 plus or minus sqrt(beta delta). Loop gain G = beta delta.
If beta delta is greater than 0, there is a growing mode. Mutual escalation needs beta greater than 0 and delta greater than 0. If beta delta is less than 0, absolute lambda = sqrt(1 plus absolute beta delta), greater than 1, E4, now fixed. If G = 0, eigenvalues are 1, not decaying, E5, now fixed. Clipping also stops unbounded growth, so loop gain alone does not prove conflict cannot burn out.
With damping mu_r, mu_d: J_damped = [[1 minus mu_r, beta],[delta, 1 minus mu_d]].
Tree: rooted tree, root present, leaves downfall or renaissance, each edge has probability p_e, sum out of a node = 1. Branch A ladder, paper grade about 1 in 100 for the full ladder. Branch B split state. Branch C saturation and the scared, the branch Del expects.
Predictions P1 to P5 as event predicates with deadlines: P1 defense movement in 5 years, P2 prohibition leaks in 1 year, P3 no complete stop in 20 years, P4 first killing framed as AI danger, P5 at least one branch event by 2045.

Checked live: Wolfram, earlier check, same eigenvalue modulus result as section 2, sqrt(7) = 2.646 for product minus 6. Correct.

Still unproven or assumed: F_t and L_t are unmeasured. Branch probabilities are qualitative grades, not measured probabilities. Fronts are not disjoint populations.

Del needs to confirm: G = 0 means no decay, not decay, and that P3 is the load bearing prediction.

## 4. Why It Will Never Be Good Enough

DOI: 10.5281/zenodo.24665276. Date: 2026-11-30.

Plain words: AI review never says perfect, do not touch it. Inside one generation, review is built to find things, so when real errors run out it makes things up. Across generations, each new reviewer finds real errors the old one missed, so old passed work fails later.

Formula, corrected:
Let a be an artifact, g reviewer capability, e_a(s) defect density at depth s, phi(g, pi) fabricated findings under framing pi.
Genuine findings G_g(a) = integral from 0 to g of e_a(s) ds.
Total findings F_g(a) = G_g(a) plus phi.
Pass means F_g(a) = 0.
Theorem 1, fabrication floor: if phi is at least 1, no artifact ever passes, F_g at least 1.
Theorem 2, ratchet: for g2 greater than g1, D(g1,g2) = integral from g1 to g2 of e_a(s) ds. D greater than 0 needs positive defect mass in (g1,g2], not merely above g1, E7, now fixed.
Repair rule: e^(n+1)(s) = e^(n)(s) times 1{s greater than g}. After one pass, n at least 1: G_g(e^(n)) = 0, F_n = phi, NOT integral from g to infinity plus phi, E6, now fixed. That integral is the hidden burden B_g = integral from g to infinity of e^(0)(s) ds, not findings at this level.
Theorem 4, perfection unavailable: if defect support is unbounded, or phi at least 1, then for every g there is g prime greater than g with F_{g prime}(a) greater than 0.
Null result: a more capable reviewer finding nothing does NOT prove a plateau. Defects may remain deeper. Proposition 5 in the as written file was wrong on this point, E7, now fixed.
Measurement: dist(g1,g2) = D(g1,g2). Precision prec_g = G_g over (G_g plus phi_g).

Checked live: no new numeric check needed here, the formulas are definitions and integrals. The apple pilot numbers in the paper, 8, 7, 6, 10, 8, 7 flaw items, are counts, not derived.

Still unproven or assumed: phi at least 1 is an assumption about format, not a measured constant. Defect spectra are not observable directly. Capability g is one dimensional, real reviewers improve unevenly.

Del needs to confirm: after one repair pass genuine findings at that level are 0, and the hidden burden is separate.

## 5. Only Two Infinites

DOI concept: 10.5281/zenodo.24642517. Latest version DOI: 10.5281/zenodo.24704459, 2026-12-01, v3. Old latest: 10.5281/zenodo.24664975.

Plain words: There are exactly two true infinities: numbers and time. Everything else called infinite is finite but huge, or unproven, or numbers or time again in costume.

Formula, corrected, conditional classification, not a theorem:
Let D be a domain. End(D) means for every x in D there is y in D with x before y, no maximal element. Obs(D) means End(D) survives deleting every mind, counter, and clock. Irr(D) means End(D) is not derived from End(N) or End(T) by an order preserving map.
Admitted set S(C) = {D in C: End(D) and Obs(D) and Irr(D)}.
C = {N, T, space}, size of S = 1 plus I_T plus I_space, where I_T and I_space are 0 or 1 conditional pass indicators.
Numbers: End(N) holds, successor S(n) = n plus 1. Cantor hierarchy is inside numbers, no third kind.
Time: in standard cosmology, future has no final moment. Obs(T) holds under Newton, not under Leibniz relational time. That is a commitment, not a measurement.
Borrowed infinity: Q is time borrowed if sup over t before t star of Q(t) is finite for every finite t star, while sup over all T of Q(t) is infinite only because T has no final moment. Then End(Q) reduces to End(T). Expansion a(t), entropy, change are time borrowed. Divisibility is number borrowed.
Theorem 7, size of list: if space is finite, size = 2. If space is infinite, size = 3. If time has a final moment, size = 1. If Barbour is right, size = 1.
Contradiction, stated plainly: Connected Universes says time ends at the last fall, T star. Only Two Infinites says time has no maximal element. Theorem 8: CU implies not TT. Del's v3 note, exact words from paper v3, section "A note on my own work": "In Del's Theory of Connected Universes: The End of Everything (Zenodo, DOI 10.5281/zenodo.24698397), I argue that when the last universe falls, no change remains and time itself ends. That is a final moment for time, the very thing this paper's falsification conditions name: show that time has a final moment, and my second infinity falls. So the two theories cannot both be right. If the Connected Universes theory is true, this theory is disproven: time was finite all along, boxed in by an end it had not reached yet, and the list of true infinities closes at one. I leave both papers standing as written, with the contradiction on the record between them, where anyone can see it."
Repairs, four options: R1 local time, CU time ends locally, global time may continue. R2 conditional cascade, CU is if a first collapse occurs, then all fall. R3 emergent time, time ends as emergent order. R4 withdraw one, one paper drops its unrestricted claim. Cleanest repair in the formulizations file is R2.

Checked live: no numeric check, this is a classification. The v3 note was read in the new PDF, see subagent report for Connected Universes, to be added on confirmation.

Still unproven or assumed: Irr(N) is asserted, not proved. Obs(T) depends on Newton versus Leibniz. Barbour timeless model is a named rival, not defeated.

Del needs to confirm: which repair, if any, R1, R2, R3, or R4, and whether the v3 note stays as the record, or one paper changes.

## 6. Connected Universes

DOI: 10.5281/zenodo.24698397, v10. Date: 2026-11-30.

Plain words: Universes are bubbles. They hold each other up. If one falls, the ones next to it lose support and fall too. If no group can hold itself up alone, all fall, one after another. When the last one falls, no change remains, and time ends.

Formula, corrected:
Let V = {1 to N}, finite. For i in V: A_i activity, f flat support share in [0,1], w_ij neighbour weight, theta shared survival line greater than 0, D_i damage, tau_i tolerance.
Support: S_i(A) = A_i plus f times sum over j not i of A_j plus sum over neighbours j of w_ij A_j.
Standing: S_i at least theta and D_i at most tau_i. Falls if either fails.
Fall operator, with damage, E9, now fixed: F_D(C) = C union {i not in C: S_i(C) is less than theta or D_i is greater than tau_i}. C is fallen set, activities of fallen are 0, standing activities held fixed during cascade.
Cascade: C_{n+1} = F_D(C_n), reaches fixed point C_infinity in at most N steps, order independent.
Group condition GC_D: for every nonempty proper R subset of V, there exists i in R with S_i(R) less than theta or D_i greater than tau_i.
GC_D is necessary and sufficient for collapse from EVERY nonempty proper trigger. For one fixed trigger C0, collapse to V holds exactly when no nonempty stable group is contained in V minus C0. The old boxed "Total collapse iff GC" was overstated, E9, now fixed.
Stall example, checked: A=9, theta=10, f=w=0.1, N=3 ring. S_i(V) = 9 plus 1.8 plus 1.8 = 12.6, stands. After one falls, survivors S = 9 plus 0.9 plus 0.9 = 10.8, stands. Cascade stalls with two standing. GC fails at R size 2.
Worked example, paper v10, checked: A=(12,4,10), theta=14. Step 1: 19, 15, 18. Pair 1 plus 3: 17, 16. Step 2: 15. Step 3: 13. Step 4: 13 and U3 exactly 14, stands. Step 5: 10. Step 6: total 0. Step sizes 4, then 8, then 10, growing.
Last fall: T star = sup{t: some i standing at t}. If cascade is total and trigger is finite, T star is finite. Terminal claim: time exists at t iff some change occurs at t. So for t greater than T star, no change, no time. That is a final moment, which contradicts section 5.

Checked live: Wolfram and Science MCP, earlier check, stall 12.6 and 10.8 correct, worked example steps correct.

Still unproven or assumed: GC in the real multiverse is a claim about the world, not a theorem. Activities held fixed during cascade is an assumption. Time equals change is a premise, not a measurement.

Del needs to confirm: GC_D with damage included, and which repair from section 5, R1 to R4, he wants, if any.

## 7. The Neighbors

DOI: 10.5281/zenodo.24462759. Date: 2026-11-23. Read in full, not in Del's confirmed list of 7, included here because the formulizations repo covers it.

Plain words: Some reported ghosts may be living beings in a space next to ours with more dimensions. They notice when we try to catch them, so they stop. Only two kinds of test survive: tests that work even if the subject knows everything, or tests that ask for cooperation.

Formula, corrected:
Slice geometry: adjacent space R4, coordinates (x,y,z,h), our space is h=0. For a 4 ball centre c, radius R: slice is a 3 ball radius sqrt(R squared minus c4 squared) if absolute c4 is less than R, else empty. Moving at speed v, visible radius r(t) = sqrt(R squared minus v squared t squared), volume V(t) = (4/3) pi (R squared minus v squared t squared) to the power 3/2. Appears, grows, shrinks, vanishes.
Shyness: let I be intent to detect, D be subject detects intent, Y be positive response, d = Pr(D=1 given I=1). Power = Pr(Y=1 given I=1) = (1 minus d) times Pr(Y=1 given I=1, D=0), provided Pr(Y=1 given I=1, D=1) = 0, withdrawal after detection. That assumption must be stated in the theorem, E10, now fixed. If d=1, Power=0.
10 Digit Box: X uniform over 0 to 10 to the 10th minus 1. Information H(X) = log2(10 to the 10th) = 33.22 bits. A test is (n, k, stop rule) fixed before the first run. False positive rate alpha = sum from i=k to n of C(n,i) p0 to the i times (1 minus p0) to the (n minus i).
No bridge: no joint model implies Pr(B given A) is unidentified, NOT equal to Pr(B), E10, now fixed. Independence, if assumed, gives Pr(B given A) = Pr(B). Counting argument alone gives no probability for local neighbours.

Checked live: Science MCP, earlier check, log2(10 to the 10th) = 33.21928, so 33.22 bits, correct.

Still unproven or assumed: no protocol in the paper carries all three numbers (n, k, stop), so none is yet a test. The paper says so.

Del needs to confirm: the withdrawal assumption stated in the power theorem, and that no bridge is the correct statement, not equality.

## 8. One Way Street

DOI: 10.5281/zenodo.24462771. Date: 2026-11-23.

Plain words: Time travel only runs forward. Forward travel is measured physics. Backward travel needs things never seen. A second time dimension would not take you home, it would leave you where prediction breaks down.

Formula, corrected:
Proper time tau(gamma) = integral sqrt(minus g_{mu nu} d gamma^mu d gamma^nu) dt.
Twin effect: gamma1 is a proper time maximizing timelike geodesic, then tau(gamma1) is at least tau(gamma2). The old wording "if gamma1 is the geodesic" was wrong, E11, now fixed. A timelike geodesic need not maximize globally.
Hafele Keating: 1971, not 1972, E13, now fixed. Eastbound clocks lost about 59 ns, westbound gained about 273 ns. Signs and magnitudes correct.
Return trip exists iff spacetime admits a closed timelike curve through the traveler. Globally hyperbolic spacetime has no CTCs. Conditional no return: if M is globally hyperbolic, then no return trip exists.
Two time dimensions: signature (3,2), symbol sigma(xi) = minus tau1 squared minus tau2 squared plus absolute xi squared. A quadratic form is hyperbolic only when one sign has multiplicity 1. Signature (3,2) is not hyperbolic in the standard Cauchy sense. The old proof "symbol must factor into two real linear factors" was not a correct criterion, E11, now fixed.
Dimension versus timeline: dimension is an independent direction of movement. Timeline is a record, the chain of cause and effect along a worldline. Everett branching multiplies records, adds no direction.
Conditional: (no CTC) and (null energy condition holds macroscopically) and (chronology protection) implies no return lane.

Checked live: Hafele Keating year 1971, from theories.md and the paper, not 1972 as written in 08 A.1.

Still unproven or assumed: no proved theorem rules time machines out. Chronology protection is a conjecture, unproved. Global hyperbolicity is an empirical property, not proved by GR.

Del needs to confirm: maximizing geodesic wording, and the signature criterion in place of the factor criterion.

## 9. Not Coded Dopamine

DOI: 10.5281/zenodo.24462785. Date: 2026-11-23.

Plain words: Four gates for taking a machine feeling claim seriously: body, homeostatic economy with real stakes, no labeled shortcuts, persistence. No current candidate passes all four.

Formula, corrected, definitional filter, not a detector:
System S = (B, X, pi, M, U). Grades F, P, W, A: Full, Partial, Weak, Absent, ordered F greater than P greater than W greater than A. Profile G(S) = (g_E, g_H, g_L, g_P). Aggregate G_wedge = min(g_E, g_H, g_L, g_P).
E embodiment: there exist a_t, o_{t+1} with o_{t+1} causally depends on a_t. For discrete actions use causal dependence, not a derivative.
H homeostasis: viability set V, x_t outside V for sustained time causes degradation or termination, policy acts to return x_t to V, stake is intrinsic.
L no labeled shortcuts: for every component c with label l claiming function phi_l, ACE_c = E[phi_l given do(c=1)] minus E[phi_l given do(c=0)] is not 0. If deleting c leaves the function intact, the name is decoration.
P persistence: M_{t+1} = U(M_t, ...), M_{t+1} is not M_t for some t, and there exists a later task j with pi_j(. given M_{t+1}) not equal pi_j(. given M_t). The old wording M_{t+1} not equal M_0 does not by itself show memory changes future behaviour, corrected.
No entailment: E and H and L and P does not imply experience. No accepted test decides it. Passing is necessary looking, not sufficient.
Scores, paper: VLA robot P, A, F, W, min A. Spiking network W, A, F, P, min A. Whole connectome P, A, F, W, min A. Organoid P, P, F, P, min P, closest. Mycelium hybrid P, P, W, P, min W.

Checked live: no numeric check, definitional. Threshold eta for H must be chosen in advance, "much greater than" is not a threshold.

Still unproven or assumed: filter is a proposed screen, not a detector. No bridge premise to experience.

Del needs to confirm: persistence wording with a later task that changes, and eta chosen in advance.

## 10. UBI Will Come Eventually

DOI: 10.5281/zenodo.24703046. Date: 2026-12-01.

Plain words: AI clones will make ordinary software free to copy, prices fall, the tax base from that layer falls to near zero, and the state must find another way to pay people. UBI is the paper's answer, but the arithmetic alone does not force UBI, it forces some change.

Formula, corrected:
Profit pi(p) = (p minus c) D(p) minus F. Clone cost k, quality q in [0,1], share good enough s(q), adoption a(t) in [0,1]. Residual demand D_r(p,t) = (1 minus a(t) s(q)) D(p). Engine fires when k plus c_switch is less than p.
Revenue R = p D_r. Log derivative dR over R = dp over p plus dD_r over D_r, product rule, correct.
Tax base, corrected, E14: B_layer = tau_c times max(Pi, 0) plus tau_w W plus tau_s p D_r. Old file used tau_c times Pi, which would be negative on losses, wrong. If D_r goes to 0, W goes to 0, max(Pi,0) goes to 0, p D_r goes to 0, then B_layer goes to 0, conditional on those shrinkages and on exit rules. "Each term proportional to D_r" is not established as written, E14, now stated as conditional.
Budget: G plus U times P is less than or equal to B_layer plus B_other. UBI does NOT follow from arithmetic alone. Alternatives that satisfy the identity: raise rates on remaining bases, tax land, consumption, capital, or AI hardware energy layer, cut G, borrow, or pay UBI funded by any of those. Needs premise P, political closure: other instruments are politically unavailable or exhausted.
Adoption logistic: a(t) = 1 over (1 plus e to the minus r (t minus t0)). Time to 90 percent: t90 minus t0 = ln 9 over r. If r = 1 over 75 per year, t90 = about 164.79 years, about 165, correct. Delay total about T_control plus T_incumbent plus T_fluency, sum not max.
Gradualness, corrected, E15: the old inequality "cost of acting now over T is less than cost of not acting implies defer" proves nothing as stated, because no costs or decision rule are defined. New form, proposal for Del to confirm: define C_act as one off cost of acting now, C_wait(t) as cost per period of waiting, with discount factor delta in (0,1). Defer if C_act is greater than sum over t of delta to the t times C_wait(t). Without those definitions, the brake is a restatement, not a derivation. Do not use the old inequality as a proof.

Checked live:
Gateway science__math_eval "log(9)*75" gave 164.79184330021647. Correct.
Gateway science__math_eval "log(2)/100" gave 0.006931471805599453, used in section 1.

Still unproven or assumed: premise P is political, not arithmetic. Adoption rate r is generational, an assumption. Adobe revenue still growing, so the bleed is unproven, not confirmed.

Del needs to confirm: max(Pi,0) in the tax base, premise P stated as a premise, and the new gradualness form with defined costs, or drop the gradualness claim as a formula.

## 11. Time Is the Bottleneck

DOI: 10.5281/zenodo.24618641. Date: 2026-11-27.

Plain words: The binding constraint on AI problem solving is time to solution. Memory and energy are real but derivative: they bind only insofar as they lengthen time, and money can relax them. Serial time cannot be bought away.

Formula, corrected:
Time to solution T = Q plus sum over i=1 to d of (lambda_i plus nu_i) plus V. Q queuing and retrieval, d serial depth, lambda_i latency of step i, nu_i verification time for step i, V final verification.
Lower bound: T is at least d times lambda_min plus Q plus V, for any hardware and any width W. Parallel hardware cannot overlap dependent steps.
Amdahl: let alpha be serial fraction by WORK, not step count, E12. S(W) = 1 over (alpha plus (1 minus alpha) over W). S(W) is at most 1 over alpha. If d and p are work amounts, alpha = d over (d plus p), S_infinity = (d plus p) over d = 1 plus p over d. The old corollary alpha = d over (d plus p) assumed equal step work, unstated, E12, now fixed. State the work assumption.
Worked instance: 50 steps times 20 s = 1000 s = 16.7 min, correct.
Memory as time: t_tok is at least M_active over BW_max. Energy as time: t_tok is at least E_tok over P_max. Context overflow: n_passes = ceil(L over C), extra time Delta T = (n_passes minus 1) times (lambda_pass plus nu_pass).
Test time optimum: maximise A(T) minus c T, with A accuracy, c cost per second. Finite interior optimum needs A prime at 0 greater than c, and A prime(T) less than c for some finite T, then A prime(T star) = c. Concavity alone does not give a finite optimum, E12, now fixed.
Curves: T_i(t) = F_i plus (T_i0 minus F_i) e to the minus r_i t. P1 collapse to floor F_i. P2 frontier never ends, T_f(t) greater than F_f for all finite t. P3 crossing once, T_hard(t star) = T_frontier(t star), worked example around 2030.

Checked live: Gateway science__math_eval, 50 times 20 is 1000, earlier check, correct. Amdahl S(W) at most 1 over alpha, verified in formulizations check.

Still unproven or assumed: d is not measured for real tasks. lambda_min moves with technology. A(T) is not generally concave. Frontier is defined recursively, so P2 is close to tautological unless frontier task is fixed independently.

Del needs to confirm: alpha defined by work, not step counts, and the finite optimum conditions A prime(0) greater than c and A prime falls below c.

## 12. Cache Is the Wall

DOI: 10.5281/zenodo.24462968. Date: 2026-11-23.

Plain words: Weights are not the wall. The KV cache is the wall. Cache grows with context length and with sessions, and it is what runs out of memory first on small machines.

Formula, corrected:
B_KV = 2 times L times H_kv times d_h times b_bytes, bytes per token per session. Factor 2 is key plus value.
C(l) = B_KV times l, l context length.
Feasibility: W_q plus s times C(l) plus A is less than or equal to M. W_q quantized weights, s sessions, A activations and runtime, M memory.
Ceiling: l_max = (M minus W_q minus A) over (s B_KV), if s greater than 0 and M at least W_q plus A.
Nominal fit only: W_q plus s C(l) plus A_runtime plus M_OS is less than or equal to M_device. Real fit must include OS overhead.
Numbers, checked: Llama 8B, L=32, H_kv=8, d_h=128, b=2: B = 131,072 B per token. C(8192) = 1.0737 GB, C(131072) = 17.1799 GB. Llama 70B, L=80: B = 327,680 B per token. C(8192) = 2.6844 GB, C(131072) = 42.9497 GB. MLA 93.3 percent cut: 42.95 times 0.067 = 2.88 GB. 4 bit cache: 42.95 over 4 = 10.74 GB. 2 bit: over 8 = 5.37 GB.
70B does not fit on 32 GB even with free cache, because 4 bit weights are about 40 GB, greater than 32. 8B at 128k, fp16 cache 17.18 GB plus weights about 4.5 GB, total about 21.7 GB, fits on paper, tight in practice.
Mitigations are constant factors, not removal: for any kappa greater than 0, B prime = kappa B still gives C(l) going to infinity as l goes to infinity. Only bounded state removes the ceiling.

Checked live:
Gateway science__math_eval "2*32*8*128*2" gave 131072. Correct.
Wolfram, earlier check, all table numbers correct.

Still unproven or assumed: A is not measured in the paper. Cache precision quality loss is task dependent. MLA 93.3 percent is a reported figure, not a general law. Concurrency s is the hidden multiplier.

Del needs to confirm: the honest portability standard, a claim "runs on M GB" must specify weights, context, cache precision, concurrency, and satisfy the feasibility inequality.

---


## 13. Cosmic Chain Reaction, NEW, DRAFT

No DOI. Not deposited. Not verified as original. Draft at ~/workspace/zenodo-papers/draft-cosmic-chain-reaction.md, 2026-11-30. Del confirmed the formal wording in chat on 2026-11-30, exact wording kept in that draft. Del has not read the draft. Del has not approved it for deposit.

Plain words: Two bubbles touch. They fall apart. Time stops for those two, because nothing in them changes any more. The fall spreads to the next bubble. That bubble falls too, but in its own way. Then the next. One at a time. When the last bubble falls, there is no change left anywhere. So time ends.

Formula, NEW proposal for Del to confirm, not settled:
Let V = {1 to N}, N finite, about 10 to the 500th power in the M theory count, but any finite N works.
Let C_0 be the trigger set, first collapsed bubbles, nonempty.
Let C_{n+1} = F(C_n), where F is the fall operator from section 6, with damage included: a bubble falls if its support is below theta or its damage is above tau.
Let q_n be the chance the next bubble collapses given the previous collapse, in [0,1]. This is a NEW variable, not in the draft. It makes the chain testable as a probability, not just as a yes or no.
If steps are independent with the same q, then:
Pr(all N collapse given trigger) = q to the power (N minus 1).
Expected number of steps to end = N minus 1 if q = 1, longer if q is less than 1, infinite in expectation if the chain can stall.
Time to end: T_end = sum over i=1 to N minus 1 of tau_i, where tau_i is the time for step i, collapse of bubble i to collapse of bubble i plus 1.
Chain beats expansion if v_chain is greater than v_expansion. In step terms: tau_step is less than d over v_expansion, where d is the distance to the next bubble, v_expansion is the speed space grows between bubbles. If tau_step is larger, the chain falls behind and dies out.
Birth versus death: let b be new bubbles made per step from wall energy, in [0, infinity). Net change per step = b minus 1. If b is at least 1 on average, the count never reaches zero, the chain dies out. The draft condition three is exactly b less than 1 on average.
Terminal claim, same as section 6: time exists at t iff some change occurs at t. If C_infinity = V at time T star, then for t greater than T star, no change, no time. This is the same contradiction with section 5 as in section 6, stated plainly here too.

Numbers, checked live, NEW:
Gateway science__math_eval "0.99**99" gave 0.36972963764972644. So if each step is 99 percent likely, 100 bubbles all collapsing is only about 37 percent. If q = 0.9, earlier gateway check gave 0.9 to the 99th = 0.0000295, about 0.003 percent. So a chain needs q very close to 1 to end a large finite N. That is a sharp new point Del needs to see: "each collision causes the next end" in the draft is q = 1, a strong assumption, not a mild one.
Wolfram "0.99^99" gave 0.36972963764972677, same to rounding. Correct.

Still unproven or assumed: q is unmeasured and unmeasurable from inside one bubble. tau_i, v_chain, v_expansion, b are all unmeasured. The chain mechanism is already published, Chain Inflation 2005, vacuum decay as a chain reaction, Unwinding Inflation cascade. The combined form, chain ends all bubbles one at a time and ends time itself, was not found, but not found is not proof it is new.

Del needs to confirm: q as a variable, with q = 1 as the draft assumption, or q less than 1 with a probability instead of a certainty. Also confirm the three chain conditions as inequalities: tau_step less than d over v_expansion, and b less than 1 on average. Also answer the open question from the draft: does time end when the last change ends, or does time keep going empty.

## 14. Time Across Bubbles, One Time Many Clocks, NEW, UNCONFIRMED WORDING

No DOI. Not deposited. Not verified as original. Del chose Time Across Bubbles as the next direction on 2026-11-30, over Completion and Format Is the Mind. The wording below was proposed to Del, Del has NOT confirmed it. Treat it as a proposal only.

Plain words: There is one infinite time. Each bubble has one finite clock. The clock starts when the bubble starts. The clock stops when the bubble stops. Time does not stop. The clocks are many readings of one time.

Formula, NEW proposal for Del to confirm, not settled:
Let T be one global time, a linearly ordered set with no maximal element, as in section 5.
For each bubble i, let t_start_i be its start, t_end_i its end, with t_start_i less than t_end_i, both in T, or t_end_i = infinity if the bubble never ends.
Clock of bubble i: clock_i(t) = t minus t_start_i, for t in [t_start_i, t_end_i]. Outside that interval, clock_i is undefined, the clock has stopped, it does not read a negative time and it does not keep ticking.
Local age: age_i(t) = clock_i(t). Local duration of bubble i: D_i = t_end_i minus t_start_i, finite if t_end_i is finite.
One Time condition: for any two bubbles i and j, and any times t1 in bubble i and t2 in bubble j, the statement t1 is before t2 is either true or false on T, not undefined. That is what "one time" means. If each bubble had its own unrelated time, "at once" across bubbles would have no meaning, and "one at a time" in section 13 would need a local order only, step by step, not a shared now.
End Variable link: if all bubbles end, t_end_i is finite for all i, and the last end is T_last = max_i t_end_i. Then the question is: does T continue after T_last with no clocks reading it, or does T end at T_last. That is Del's open question. In symbols: either T continues, T_last is not maximal in T, and time is empty after T_last, or T ends, T_last is maximal in T, and time is zero after T_last. Only Two Infinites holds only as empty time in the first case, and falls to zero in the second case.
Falsification, logical test only, no direct cross bubble observation: the wording falls if a bubble needs a time that cannot be placed on the one T, or if background time is shown arrowless, or if two bubbles need times that cannot be ordered.

Checked live: no numeric check, this is a definition and an ordering claim. The arithmetic in clock_i(t) = t minus t_start_i is subtraction only.

Still unproven or assumed: one global T is assumed, not proved. Mersini Houghton, Upadhyay 2025, Guth and Carroll all have versions where each bubble has its own time, or time has no arrow in the multiverse. Broad "each bubble has its own time" is NOT verified as original, it is already in the record. The sharper "One Time, Many Clocks" combined form was not found, but not found is not proof it is new.

Del needs to confirm: keep the wording "One Time, Many Clocks" as written above, or sharpen it more, and answer the End Variable question, empty time after T_last or time ends at T_last.

## 15. Statement Design Arbitrage and Verification Limits, NEW

DOI: 10.5281/zenodo.24706305, record 24706305. Date: November 2026, paper dated 2026-12-01 in Zenodo. Authors as printed: Abdelrahman El Sayad and John, second author only "John", no surname in the PDF text. Subject: Lean 4 Mathlib repository openai/NavierStokesAndEuler, commit f9e8bc5, 641,332 lines across 2,659 files.

Plain words: The Lean proof is sound as a proof in Lean. The kernel checks that some constant exists, never that it is the right size. The proof is an achievement of statement design, not of fluid physics. The theorem proves a forced fluid can blow up, alternative C of the Clay statement. It does not prove the unforced alternatives A or B.

Formula, NEW, from the paper itself:
Navier Stokes: partial_t u plus (u dot nabla) u minus nu Delta u plus nabla p = f, on (0,1) times R3.
Breakdown statement: for every nu greater than 0, there exist u, p, f, compact K, with CandidateProperties nu u p f K, and no global finite energy solution.
Force as residual, Proposition 1.1: f := partial_t u plus (u dot nabla) u minus nu Delta u, on [0,1) times R3, with p := 0. Naming the force is free. Smoothing is the construction. Comparison is the mathematics.
Non Evaluated Constant Barrier: every quantitative constant is introduced by an existential binder or by Classical.choose, so the kernel verifies some constant exists, never that it is the right size or dimension.
Exhibits: Sobolev constant, noncomputable, from Mathlib proof. Weight second derivative constant, Classical.choose exists weight second derivative bound. Pressure constant, M = 3 times l2Sq W0 plus l2Sq W1 plus sums, times an operator norm constant B, size not given.
Barrier test: proposition star, exists C in R, 0 at most C, for all x, norm(T x) at most C times norm(S x). Replacing C by 10 to the 6th times C keeps it true, and every use is monotone in C, so the artifact cannot distinguish a correct constant from an inflated one. That is a meta argument, not machine checked.
Exponent ledger: particularGain(sigma, kappa) = min(min(min(1/2 minus 3 kappa, 1/2 minus kappa), 1/2 plus sigma minus kappa), 25). For sigma at least 15, kappa at most 10 to the minus 5th, particularGain = 25, signedGain = 25 minus kappa. Binding gain is 25 minus kappa. Most restrictive margin is the bar residual bound, threshold kappa less than 1 over 20017, layout uncertain in the PDF extraction, treat as uncertain, see below.
Anisotropic scaling, NEW formula, from the paper:
D(h) = 1/2 minus h, for h in (0, 1/2). Then D(h) in (0, 1/2). Classical case h=0, D=1/2. At h=1/2, D=0.
Phi_{h,b} f(t,s,z) := q to the b times f(X, eta), with X = s over q, eta = z over q to the D(h), q minus z squared q to the 2h = tau.
Weight transport: partial_s Phi_{h,b} f = Phi_{h,b minus 1} partial_X f. partial_z Phi_{h,b} f = Phi_{h,b minus D(h)} Z_{h,b} f. partial_s2 Phi_{h,b} f = Phi_{h,b minus 2} partial_X2 f. partial_z2 Phi_{h,b} f = Phi_{h,b minus 2D(h)} Z_{h,b minus D(h)} Z_{h,b} f.
Laplacian: Delta_ax Phi_{h,b} f = Phi_{h,b minus 1} (2X partial_X2 f plus 2 partial_X f) plus Phi_{h,b minus 2D(h)} Z_{h,b minus D(h)} Z_{h,b} f.
Degree gap: (b minus 2D(h)) minus (b minus 1) = 1 minus 2D(h) = 2h, in (0,1). Axial degree equals radial degree only at h=0, and 2D(h)=2 at h=minus 1/2, both outside the admissible range. For q in (0,1), axial term is more damped by factor q to the 2h.
Critical weight, derived not stated in the repo: b star(h) = minus (1 plus D(h)) over 2 = minus (3 minus 2h) over 4. At h near 1/2, b star near minus 1/2. At h near 0, b star near minus 3/4.
Packet compression, Euler side: timeWidth J X n = 3 times scaleSequence J X (n plus 1) times scaleSequence J X n over sqrt(previousShear J X n). scaleSequence J X 0 = X. scaleSequence J X (n plus 1) = ((J plus n) squared) times scaleSequence J X n. actualWidths contract: timeWidth(n plus 1) at most timeWidth(n) over 2, from 3 at most J, 8 at most X, and delta at most 1/2. Horizon: horizonTime(n plus 1) at most horizonTime(n) minus timeWidth(n) over 3.
Kernel evidence, paper: toolchain leanprover/lean4:v4.34.0-rc2. Linux VM: lake build completed 9,580 jobs, exit 0, 20 min 17 s, 817 modules. Axioms only propext, Classical.choice, Quot.sound. No sorry, no native_decide, no unsafe.

Checked live:
Gateway science__math_eval "0.5-0.25" gave 0.25. That is D(0.25).
Gateway science__math_eval "2*(0.5-0.25)" gave 0.5. That is 2D(0.25), in (0,1), correct.
Gateway science__math_eval "1/20017" gave 0.0000499575, about 5 times 10 to the minus 5th. That is the bar residual threshold as extracted, layout uncertain.
Degree gap 2h in (0,1) for h in (0,1/2) is arithmetic, checked by the D(h) values above.

Still unproven or assumed: kappa less than 1 over 20017 is layout uncertain in the PDF extraction, do not quote it as certain without checking the PDF glyphs. 33 numbered results are still unread at statement level in the paper's crosswalk, 32 partial unread and 1 partial inexpressible, Lemma 9.7. No claim of a mathematical error, category 3, is made anywhere in the paper. That is Del's own scope limit.

Del needs to confirm: the D(h) formula as the core new formula for this paper, and whether the 1 over 20017 threshold is correct as printed, and whether to include the packet compression formulas as a separate formula or leave them as Euler side notes.

## 16. The Devil in the Machine, NEW

DOI: 10.5281/zenodo.24689178, record 24689178. Date: no date printed in the PDF. Latest dated exhibit inside is 2026-11-24. Author: Abdelrahman El Sayad, sole author. 17 pages, 10 sections. No mathematical formulas in the paper. This section is a counting formula only, stated plainly as such, not forced into a theorem.

Plain words: People keep calling AI and computers demonic. That is a standing cultural reflex, older than AI. It runs on two mechanisms: resemblance, the machines genuinely look like old pictures, and reaction, when a machine does something uncanny the demonic reading outruns the technical one in public. The same culture also crowned AI as a returning Christ. The demon is in the filing system we bring to the machine, not in the machine.

Formula, NEW, counting only:
Let R be the ratio of demonic reading likes to technical reading likes, for one exhibit.
R = L_demonic over L_technical.
Nora exhibit, 2026-11-24, 74 second video, 182,000 views, channel 147 subscribers: top spiritual comments about 1,500 likes, top technical explanation 22 likes. R = 1500 over 22 = 68.18, about 70 to 1, as the paper says "roughly seventy to one".
Let p_literal, p_theological, p_joke, p_skeptic be shares of comments on the Wormhole reel. Paper rough tally: 40 percent literal believers, 25 percent theological discussion, 20 percent jokes, 15 percent skeptics. Sum = 100 percent, checked.
Grading function, from the paper: grade(exhibit) in {Documented, Real kernel unsupported interpretation, Misattributed, No primary source, Partial}. That is a classification, not a number. Documented means artifact and facts check out. Real kernel means something real happened or really resembles, and the meaning laid on it goes past the evidence. Misattributed means real but credited to the wrong speaker, place, or source. No primary source means the central claim has nothing checkable underneath it.
Control case, Lemoine LaMDA: the one instance where the claim was made where it could be examined, in writing, with a transcript, employer rebuttal, dated outcome. Finding, paper: under examination it resolves into a man, a transcript, and an employment dispute. The spiritual reading did not survive contact with documentation as a finding.
Landauer limit, cited in the paper: erasing one bit costs at least k T ln 2 heat. That is physics, not a formula from Del, and is included here only as a cited constant, not as Del's claim.

Checked live:
Gateway science__math_eval "1500/22" gave 68.18181818181819. Paper says roughly seventy to one, correct as a rough ratio.
Gateway science__math_eval "40+25+20+15" gave 100. Correct.
Gateway science__math_eval "182000/147" gave 1238.095238095238. That is views per subscriber, not in the paper, included only as a check that the numbers are as printed. Do not use it as a claim.

Still unproven or assumed: comment tally is explicitly rough in the paper. Way of the Future donation is reported inconsistently, about 170,000 to 175,000 dollars, paper does not pin it further. 2023 revival is graded partial, rests on interview coverage, not filings checked. No formula can prove a cultural reflex, this section is counts and grades only.

Del needs to confirm: R = L_demonic over L_technical as the counting formula for the reaction mechanism, and that this paper should stay as counts and grades, with no forced theorem.

---

## What was checked, in one place

Gateway, 127.0.0.1:8931/mcp, list returned 73 tools, live 2026-12-01.
science__math_eval: 1-(1-1/100)**99 = 0.6302703623502736. log(2)/100 = 0.006931471805599453. log(9)*75 = 164.79184330021647. 2*32*8*128*2 = 131072. 1500/22 = 68.18181818181819. 40+25+20+15 = 100. 0.99**99 = 0.36972963764972644. 0.5-0.25 = 0.25. 2*(0.5-0.25) = 0.5. 1/20017 = 0.0000499575.
Wolfram Cloud MCP: integrate x^2 sin(x) dx from 0 to pi = pi squared minus 4, about 5.8696. 0.99^99 = 0.36972963764972677, same to rounding.
scicompmath__symbolic_integrate x^2 sin(x) gave antiderivative minus x squared cos(x) plus 2x sin(x) plus 2 cos(x), indefinite, not definite, so Wolfram was used for the definite value.
Earlier checks, from the formulizations check report, reused here and not redone: counting floor and conditional, Connected Universes stall and worked example, Cache Wall table, UBI t90, Neighbors log2, all correct as stated in that report.

## What is still unconfirmed, in one place

1. All new formulas in sections 13 to 16 need Del to read them and confirm the formal wording, before they enter any named theory, draft, or publication.
2. Section 14 wording, One Time Many Clocks, is unconfirmed. Del has not answered keep it or sharpen it more.
3. Section 13 q variable, q = 1 as draft assumption versus q less than 1 with a probability, needs Del to choose.
4. Section 5 versus section 6 contradiction needs a repair choice, R1, R2, R3, or R4, or leave both standing with the note.
5. Section 10 premise P, political closure, needs Del to state it as a premise, and the new gradualness form with defined costs needs Del to confirm or drop.
6. Section 15 kappa threshold 1 over 20017 is layout uncertain, needs Del to check the PDF glyphs.
7. No theory here is graded. This file gives formulas and checks, not a verdict on the theories as a whole. That is Del's rule: opinion, not grading.

## Sources

theories.md, 7 theories read in full, 2026-11-30.
inventory.md and papers.json, 45 works, 2026-11-30.
formulizations repo, ~/workspace/formulizations, 12 formalizations, FORMULAS_CORRECTED_2026-12-01.md, FORMULATION_AUDIT_2026-12-01.md.
formulizations-check-2026-12-01.md, 15 errors E1 to E15, Zenodo 49 records, 2026-12-01.
draft-cosmic-chain-reaction.md, 2026-11-30, confirmed wording, not deposited.
New PDFs in ~/workspace/zenodo-papers/pdfs_new/: 24689178, 24698397, 24703046, 24704459, 24706305.
Gateway CONNECTOR.md at ~/workspace/custom-connectors/custom.mcp-gateway/CONNECTOR.md.
Wolfram, Science MCP, scicomp Math connector docs at ~/workspace/custom-connectors/custom.wolfram/CONNECTOR.md, custom.science-mcp/CONNECTOR.md, custom.scicomp-math/CONNECTOR.md.
