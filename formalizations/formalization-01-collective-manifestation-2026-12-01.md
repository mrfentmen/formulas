# Formalization 01: Collective Manifestation

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL.
Del must read this himself before any deposit or publication.

Source paper: Del's Theory of Collective Manifestation, DOI 10.5281/zenodo.24585709.
Paper read in full, 2026-12-01. This formalization is theory 1 of 7 in scope:
Collective Manifestation, Time Is the Bottleneck, AI Revolution, Why It Will
Never Be Good Enough, Two Infinites, UBI, Connected Universes. The other six
are not covered here.

Earlier formalization this builds on: ~/workspace/formulizations/02_collective_manifestation.md
and FORMULAS_CORRECTED_2026-12-01.md section 02. Earlier check:
formulizations-check-2026-12-01.md, errors E4 and E8, both fixed here.
Pax walkthrough: The_Math_Step_by_Step.pdf section 02, read and compared.

## The idea in plain words

Humanity described the artificial mind in stories for nearly three thousand
years before it could be built. The paper says that description was causal,
not decorative. It helped cause what was built, through five named channels.
Humanity is an author of AI, not the sole author, and not a magical one.
Engineering, mathematics, capital and compute did the lifting. The archive
did the specifying.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| A | The cultural archive: stories, images, names, arguments about artificial minds | Set |
| C_k | Channel k switched on (1) or off (0), k = 1 to 5 | Count |
| Y_m | One property m of the finished artifact, for example misalignment rate | Count or rate |
| Z | Outside causes: compute, capital, mathematics, politics | Set |
| U | Leftover noise | Set |
| ACE_{k,m} | Average causal effect of channel k on property m | Rate |
| kappa_{k,m} | Channel k share of the measured effect on property m | Rate |
| gamma, epsilon | Coupling strengths in the alienation loop | Rate |
| mu_a, mu_f | Damping strengths, if learning is put inside the loop matrix | Rate |

Channels: 1 goal specification, 2 recruitment, 3 vocabulary and ethics,
4 expectations steer money, 5 training data loop.

## 1. The causal model

Structural equations:

S = A
C_k = f_k(S, Z_k) for k = 1 to 5
Y = g(C_1, C_2, C_3, C_4, C_5, S, Z, U)

The arrows S to C_k to Y are the five channels. The direct arrow S to Y is
design inheritance not carried by a listed channel.

Status: Definitional. This is a way of writing the paper's claim so it can
be checked, not a discovery about the world.

## 2. Channel effect, per property, not per vector (E8 fix)

Definition. For one chosen property m of the artifact:

ACE_{k,m} = E[Y_m given do(C_k = 1)] minus E[Y_m given do(C_k = 0)]

That is: build the world twice, once with channel k on and once with it
off, holding the rest fixed, and subtract. The do() is what separates
causation from correlation.

E8 fix: the as written file defined ACE on the whole vector Y and
subtracted vectors as if Y were a single number. Effects must be defined
per property m. A vector has no single ACE. This file defines ACE only
per coordinate m.

Definition. Collective authorship claim:

There exists a k such that ACE_{k,m} is not zero for some property m,
together with the causal path S to C_k.

It is NOT the claim that the sum of the ACE values explains all of Y.
The paper says this plainly in section 8.

Proposition 1. Falsification is a null. If ACE_{k,m} = 0 for all k and m,
and the direct effect of S on Y is zero, the theory is false.
Status: Proved, from Definition 2 above. It follows by the definition
itself.

Proposition 2. Contribution does not require necessity. ACE_{k,m} above
zero is compatible with AI arising without channel k in a counterfactual
world. Causation here compares do(C_k = 1) to do(C_k = 0) holding the rest
fixed, not to no AI at all.
Status: Proved, from the definition of ACE.

## 3. Shares

Definition. When several channels have effects on the same property m,
measured on the same scale, and the denominator is not zero:

kappa_{k,m} = |ACE_{k,m}| divided by sum over j = 1 to 5 of |ACE_{j,m}|

Then sum over k of kappa_{k,m} = 1.

A share is only defined when the denominator is not zero. If every effect
is zero, there is nothing to share out. A share is a descriptive share of
modelled effect, not a metaphysical share of credit. It depends on which
channels are in the model, so it is not identifiable from Y alone without
the causal graph.
Status: Definitional.

## 4. Channel 5, the measured channel

The paper reports Tice et al. 2026, Alignment Pretraining, arXiv:2601.10160.
Models pretrained from scratch on corpora differing only in discourse
about AI diverged measurably in alignment.

Live checks, pycodemath__math_eval, 2026-12-01, gateway 127.0.0.1:8931/mcp:

| Quantity | Input | Output |
|---|---|---|
| ACE misaligned arm | 0.51 minus 0.45 | 0.0600000000000000 |
| ACE aligned arm | 0.09 minus 0.45 | -0.360000000000000 |
| ACE aligned, held out material | 0.06 minus 0.40 | -0.340000000000000 |
| Share of aligned arm, two arm experiment | 0.36 divided by (0.36 plus 0.06) | 0.857142857142857 |

So:

ACE_{5, mis} = +0.06
ACE_{5, align} = -0.36
ACE_{5, align, held out} = -0.34

On the two arms alone, kappa for the aligned arm is 0.36 / 0.42 = 0.857.
Do NOT quote that as 86 percent of AI is stories. It is the share within
a two arm experiment on one outcome, and the paper does not claim it.
What it does establish is ACE_5 is not zero, which is all Proposition 1
needs.

Status: Proved, conditional on the Tice et al. experiment as reported.
Channels 1 to 4 have no such measurement. They remain historical
judgements, as the paper's section 8 concedes. The experiment supports a
narrow version of Channel 5, discourse about AI in pretraining, not the
full three thousand year archive claim.

Proposition 3. Channel 5 is an intervention, not a correlation. If the
training corpus is randomized between discourse conditions, then the
observed difference in Y identifies ACE_5 under exchangeability of the
corpora.
Status: Conditional, on exchangeability and on the experiment as reported.

## 5. The alienation loop, Channel 4 and prediction P4

The paper's Channel 4, expectations steer money, plus prediction P4, the
alienation loop, form a feedback loop between adversarial behaviour a_t
and alien framing f_t. Around a fixed point, the Jacobian for (a, f) is:

J = [[1, gamma], [epsilon, 1]]

with eigenvalues:

lambda plus/minus = 1 plus/minus sqrt(gamma times epsilon)

Note the two matrices, do not mix them up. The coupling only matrix
[[0, gamma], [epsilon, 0]] has eigenvalues plus/minus sqrt(gamma times
epsilon). The full Jacobian J adds 1 on the diagonal, because a and f
persist from one step to the next, so its eigenvalues are 1 plus/minus
sqrt(gamma times epsilon). The stability claim below is about J, the
full Jacobian.

### Live checks, SymKit symkit__math eigenvals, 2026-12-01

| Input matrix | Output eigenvalues |
|---|---|
| [[0, a], [b, 0]] symbolic | -sqrt(a*b), sqrt(a*b) |
| [[0, 2], [3, 0]] | -sqrt(6), sqrt(6) |
| [[0, -2], [3, 0]] | -sqrt(6)*I, sqrt(6)*I |
| [[1, 2], [3, 1]] | 1 - sqrt(6), 1 + sqrt(6) |
| [[1, -2], [3, 1]] | 1 - sqrt(6)*I, 1 + sqrt(6)*I |

Numeric values, pycodemath__math_eval:
1 + sqrt(6) = 3.44948974278318
1 - sqrt(6) = -1.44948974278318

Cross checks:
pycodemath__math_verify: (1 + sqrt(6)) times (1 - sqrt(6)) == -5,
VERIFIED symbolic, left minus right simplifies to 0.
pycodemath__math_verify: same product == 1 - 6, VERIFIED symbolic.
Jacobian jacobian__math.run matrix.determinant.compute on [[1,2],[3,1]]:
determinant -5 over 1, exact. That matches (1 + sqrt(6))(1 - sqrt(6))
= 1 - 6 = -5.
science__linalg_matrix det on [[1,2],[3,1]]: -5.000000000000001, agrees.
science__linalg_matrix eigen failed on both test matrices with error
"Object of type complex is not JSON serializable". That is a tool bug,
not a math disagreement. SymKit and pycodemath agree, so the eigenvalues
above stand.

### Stability, E4 fix

E4 fix: the as written file said a negative product would falsify the
instability. That is wrong. For this matrix, any nonzero product gives
an eigenvalue with magnitude above 1.

Case gamma times epsilon > 0, for example gamma = 2, epsilon = 3:
lambda = 1 plus/minus sqrt(6). lambda plus = 3.449, magnitude 3.449.
lambda minus = -1.449, magnitude 1.449. Both above 1. Unstable, growing
mode, mutual escalation in the paper's sense.
Status: Proved.

Case gamma times epsilon < 0, for example gamma = -2, epsilon = 3:
lambda = 1 plus/minus sqrt(6)*I. Magnitude is sqrt(1 + 6) = sqrt(7)
= 2.64575131106459, pycodemath__math_eval, rigorous interval, 15 digits.
That is above 1. Unstable too, oscillating rather than escalating.
Status: Proved. This is the E4 correction. A negative product does NOT
falsify instability.

Case gamma times epsilon = 0: lambda = 1, 1. The loop decouples, but
nothing decays. Each level simply persists, moved only by outside inputs.
Status: Proved.

Mutual escalation specifically needs gamma > 0 AND epsilon > 0:
framing raises adversarial behaviour, and adversarial behaviour raises
framing. A negative pair, both negative, has the same positive product
and a different meaning. The product alone does not prove mutual
escalation. The signs do.
Status: Proved, from the eigenvalue formula and the definitions of
gamma and epsilon.

### Damping, learning is an input, not a damper

In the original equations, learning L_t enters as a subtracted input.
An input can push the system around. It cannot change the eigenvalues,
because the eigenvalues come from J and L_t is not in J. To model
learning as a genuine stabiliser, it must sit inside the matrix:

J_damped = [[1 - mu_a, gamma], [epsilon, 1 - mu_f]]

SymKit eigenvals on [[1 - ma, g], [e, 1 - mf]] gives:
lambda = 1 - (ma + mf)/2 plus/minus sqrt(((ma - mf)/2)^2 + gamma*epsilon)
which matches the corrected file, FORMULAS_CORRECTED_2026-12-01.md
section 02. Stability is then a checkable claim: both eigenvalues must
have magnitude below 1. No values of mu_a and mu_f are measured in the
paper, so no stability claim is proved here.
Status: Conditional, on mu_a and mu_f being measured and the check
passing.

## 6. Predictions P1 to P4, status

P1, the loop in the weights. Models trained on corpora differing in
discourse about AI differ measurably in alignment. Status in the paper:
confirmed in controlled form, Tice et al. 2026. See section 4 above.
Status: Conditional, on the experiment as reported.

P2, self conception follows story. AI self descriptions and default
personas track the dominant cultural narratives of their training era
more than architecture. Status in the paper: testable now, untested.
Status: Open, untested.

P3, the downfall clause. If AI contributes to civilizational catastrophe,
the causal chain runs through identifiable human decisions, not through
exogenous intent from outside human purposes. Status in the paper: open.
Status: Open, not a formula, a claim about a future event.

P4, the alienation loop. More alien framing produces more adversarial
behaviour, which is cited as proof of the framing. Status in the paper:
early exhibits observable, loop predicted not proved. The loop arithmetic
above is proved, conditional on gamma and epsilon. The values of gamma
and epsilon are unmeasured.
Status: Conditional, on gamma, epsilon and the loop model.

## 7. Lean check

Lean LSP MCP, lean__lean_run_code, Lean 4.36.0, no Mathlib, project
/home/hatch/lean-test-proj, 2026-12-01.

| Code | Result |
|---|---|
| example : (51 - 45 : Int) = 6 := rfl | success true, no diagnostics. Real kernel check. This is the ACE misaligned arm arithmetic, as integers. |
| example : (36 : Rat) / (36 + 6) = 6 / 7 := rfl | success false, type mismatch. rfl does not close it in core Lean. |
| example : (36 : Rat) / (36 + 6) = 6 / 7 := by decide | success false, decide failed to reduce. |
| example : (1 + Real.sqrt 6) * (1 - Real.sqrt 6) = -5 := by ring | success false. Unknown tactic ring, Unknown identifier Real.sqrt. |

Plain result: Lean without Mathlib can check the integer ACE
difference, 51 minus 45 equals 6, and nothing more of this theory.
The share 36/42 = 6/7 and the eigenvalue identity with sqrt(6) both
need Mathlib. The Real numbers, the sqrt function, and the ring tactic
are not in core Lean. Do not claim a Lean proof of the loop theorem
until Mathlib is installed. That is an open item, not a finished proof.

## 8. What this formalization proves, and what it does not

Proved:
- ACE must be defined per property m, not per vector. E8 fixed.
- The loop Jacobian J has eigenvalues 1 plus/minus sqrt(gamma*epsilon).
- Any nonzero gamma*epsilon makes the loop unstable, including a
  negative product. E4 fixed. Magnitude sqrt(1 + |gamma*epsilon|) in
  the negative case, checked live as sqrt(7) = 2.64575 for gamma = -2,
  epsilon = 3.
- Mutual escalation needs gamma > 0 and epsilon > 0, not just a
  positive product.
- Additive learning does not damp the loop. Damping must sit inside
  the matrix.
- ACE_5 is not zero, from the Tice et al. numbers as reported:
  +0.06 misaligned arm, -0.36 aligned arm, -0.34 held out.

Conditional:
- The authorship claim, on at least one ACE_{k,m} being nonzero.
  Only Channel 5 is measured. Channels 1 to 4 are historical
  judgements.
- P1, on the Tice et al. experiment as reported.
- P4, on gamma, epsilon and the loop model. Gamma and epsilon are
  unmeasured.
- Any damped stability claim, on mu_a and mu_f being measured and
  both eigenvalues having magnitude below 1.

Definitional:
- The causal model itself, the ACE definition, the share definition,
  and the endogenous content definition. These make the claim
  checkable. They are not discoveries about the world.

Not proved:
- The sizes of Channels 1 to 4. No measurements exist in the paper.
- That the archive as a whole, rather than pretraining discourse
  alone, caused the measured Channel 5 effect.
- P2 and P3. P2 untested, P3 open.
- A Lean proof of the loop theorem or the share identity. Needs
  Mathlib.

## 9. Open items, named rows

| # | Open item | What would close it |
|---|---|---|
| O1 | gamma and epsilon unmeasured | Measure framing to behaviour and behaviour to framing couplings |
| O2 | ACE for Channels 1 to 4 unmeasured | Interventions or strong exogeneity for each channel |
| O3 | Channel 5 experiment is narrow | Replicate on full archive discourse, not only AI discourse corpora |
| O4 | mu_a and mu_f unmeasured | Measure learning as state dependent damping, check both eigenvalues below 1 |
| O5 | Lean proof needs Mathlib | Install Mathlib, 1 to 2 GB, then prove share and eigenvalue identities in Lean |
| O6 | Channels are correlated | Identify individual ACE values without interventions or strong exogeneity |
| O7 | P2 untested | Test self descriptions against training era narratives versus architecture |

## 10. Falsifiers

1. ACE_{k,m} = 0 for all k and m, and zero direct effect of S on Y.
2. A replicated null on Channel 5: randomized corpus discourse has
   no effect on finished model behaviour.
3. A documented artifact behaviour with positive probability only
   under do(A = empty), genuine exogeneity.
4. For P4: sustained alien framing with measurably decreasing
   adversarial behaviour, gamma*epsilon < 0 in the paper's old sense,
   is NOT a falsifier of instability, E4 fix. It would falsify mutual
   escalation only, that is gamma > 0 and epsilon > 0, not the loop
   being unstable.

## Live check log

All checks run 2026-12-01 through the gateway at 127.0.0.1:8931/mcp,
14 backends, 168 tools, verified live 2026-12-01 23:10 EST.
- symkit__math eigenvals [[0,a],[b,0]]: -sqrt(a*b), sqrt(a*b)
- symkit__math eigenvals [[0,2],[3,0]]: -sqrt(6), sqrt(6)
- symkit__math eigenvals [[0,-2],[3,0]]: -sqrt(6)*I, sqrt(6)*I
- symkit__math eigenvals [[1,2],[3,1]]: 1 - sqrt(6), 1 + sqrt(6)
- symkit__math eigenvals [[1,-2],[3,1]]: 1 - sqrt(6)*I, 1 + sqrt(6)*I
- symkit__math eigenvals [[1-ma,g],[e,1-mf]]: 1 - (ma+mf)/2
  plus/minus sqrt(((ma-mf)/2)^2 + e*g), matches corrected file
- pycodemath__math_eval 0.51-0.45: 0.06
- pycodemath__math_eval 0.09-0.45: -0.36
- pycodemath__math_eval 0.06-0.40: -0.34
- pycodemath__math_eval 0.36/(0.36+0.06): 0.857142857142857
- pycodemath__math_eval sqrt(1+6): sqrt(7) = 2.64575131106459,
  rigorous interval, 15 digits
- pycodemath__math_eval 1+sqrt(6): 3.44948974278318
- pycodemath__math_eval 1-sqrt(6): -1.44948974278318
- pycodemath__math_verify (1+sqrt(6))*(1-sqrt(6)) == -5: VERIFIED
  symbolic
- pycodemath__math_verify (1+sqrt(6))*(1-sqrt(6)) == 1-6: VERIFIED
  symbolic
- jacobian__math.run matrix.determinant.compute [[1,2],[3,1]]:
  determinant -5/1, exact
- science__linalg_matrix det [[1,2],[3,1]]: -5.000000000000001
- science__linalg_matrix eigen: failed, complex JSON error, tool
  bug, see section 5
- lean__lean_run_code (51-45:Int)=6 rfl: success true
- lean__lean_run_code Rat share rfl and decide: success false
- lean__lean_run_code Real sqrt identity by ring: success false,
  ring unknown, Real.sqrt unknown, no Mathlib

Tools NOT used, as instructed: scicomp-neural, molecular
analyze_temperature and compute_rdf, MCP Scientific Calculator in
the gateway.
