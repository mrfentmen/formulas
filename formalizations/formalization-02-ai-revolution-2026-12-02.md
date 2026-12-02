# Formalization 02: AI Revolution

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2
for this theory.
Del must read this himself before any deposit or publication.
Formalization 01 is kept untouched. This file replaces it as the working
canon draft only after Del reads it and approves it.

Source paper: Del's Theory of the AI Revolution, DOI
10.5281/zenodo.24628171. Paper read in full, 2026-12-02, 9 pages.
This formalization is theory 3 of 7 in scope: Collective Manifestation,
Time Is the Bottleneck, AI Revolution, Why It Will Never Be Good
Enough, Two Infinites, UBI, Connected Universes. The other four
are not covered here.

What this file builds on: ~/workspace/formulizations/
03_ai_revolution.md and FORMULAS_CORRECTED_2026-12-01.md
section 03. Earlier check: formulizations-check-2026-12-01.md,
errors E4 and E5, both fixed in v1 and kept fixed here. Pax
walkthrough: The_Math_Step_by_Step.pdf section 03, read and
compared. This version applies the two reviews Del pasted on
2026-12-02, Claude first, then ChatGPT, overlaps counted once.
The reviews are the source of the rebuild below. Where they
disagree with v1, the reviews win, and the change is named.

What changed from v1, in short:
- The model is rebuilt around continuous intensities R and D in
[0, 1], with thresholds, not around the ordinal rungs 0 to 4 and
0 to 3 as numbers to add to. The rungs stay as observable
indicators.
- Damping is now the headline model, not an appendix. Both fronts
can decline. The steady state and its multiplier are the headline
result.
- The tree is rebuilt per country, with mixed outcomes allowed.
Branches A, B and C are not sealed off and do not cover the
whole tree. "Cannot be pruned" is now a bound, not a math result.
- The G = 0 summary contradiction is fixed. The G > 4 threshold
and the negative product stability condition are added.
- The top rung is not called absorbing. Burnout is defined.
- A benefit variable B_t is added as a draft extension.
- The Lean section is dropped entirely, as Claude asked.
- Labels are fixed: interpretation is not called Math result,
and the paper's own grades are not called Reported result.

Draft choices, not settled, for Del to confirm or change:
1. Loop time is discrete steps, t = 0, 1, 2, and so on. The
paper's own equations are written as r_{t+1} and d_{t+1}.
2. Loop couplings are beta and delta. Gamma and epsilon are
input coefficients here, different from Collective
Manifestation, where gamma and epsilon were the loop
couplings. See the shared symbol table below.
3. Burnout is defined here as R and D both falling below
rung 1 intensity for 5 years in a row. The 5 years is a
draft number. Del must confirm it or change it.
4. The per-country tree is the unit. The world tree is
dropped. Del must confirm country is the right unit, or
say the unit should be something else.
5. The B_t benefit extension, the fear split, and the cruel
twist equations in section 5 are draft models, not settled.
They are labelled Open.

## Labels used in this file

Exactly four labels, no others. Do not use the word Proved for
a definition.

Definition: true because of how the terms are defined. Useful
as a filter or a measuring tool, not a discovery about the
world.
Math result: the conclusion follows from the stated assumptions
by the steps shown. If you accept the assumptions, you must
accept the conclusion.
Reported result: a result reported in another paper, with its
limits stated. It is not proved here, and it is not this
paper's own data.
Open: unmeasured, untested, or not yet decided. Named, not
hidden.

The paper's own claims are NOT labelled Reported result in
this file. They are labelled as the paper's own claim, or as
Definition, or as Open. Reported result is kept for findings
from other papers only. That fixes a labelling error in v1.

Interpretation is NOT labelled Math result in this file. If a
section is an interpretation of what a math result means for
the world, it says so in plain words. That fixes a labelling
error in v1, in old section 4 and in the tree section.

## Shared symbol table, proposed for all 7 formalizations

Claude asked for one shared symbol table across all 7
formalizations, because gamma and epsilon mean different
things in different theories. This table is proposed here as
a draft. It is not yet agreed across the other files. Do not
edit the other files to match it until Del approves it.

In this shared table, loop couplings are always written as
beta and delta, in every theory that has a two front loop.
Gamma is always a learning coefficient, never a loop
coupling. Epsilon is always a fear coefficient, never a loop
coupling. Mu with a subscript is always a damping strength
inside a loop matrix, between 0 and 1. F is always fear,
L is always learning, B is always benefit or dependence.
R and D are always continuous intensities in [0, 1] in this
theory only. Other theories keep their own state letters,
but the Greek letters above are shared.

Warning, stated again here because it caused confusion in
v1: in Collective Manifestation, gamma and epsilon WERE the
loop couplings. In this file they are NOT. In this file
beta and delta are the loop couplings, gamma is learning
reducing resistance, epsilon is fear recruiting defence.
When reading the two files together, use the shared table
above, not the old v1 names in Collective Manifestation.
Formalization 01 of Collective Manifestation still uses
the old names in its loop section. The same one-way growth
fix from that file applies there too, and it is listed as
a follow-up item O13 below. Do not edit that file here.

## Symbols for this theory

| Symbol | Plain meaning | Kind |
|---|---|---|
| R_t | Resistance intensity at step t, continuous, in [0, 1] | Continuous variable |
| D_t | Defence intensity at step t, continuous, in [0, 1] | Continuous variable |
| F_t | Public fear of AI at step t, between 0 and 1 | Continuous variable |
| F_t^A | Fear of AI itself, draft split, see section 5 | Continuous variable |
| F_t^L | Fear of losing access to AI, draft split, see section 5 | Continuous variable |
| L_t | Public learning about AI at step t, between 0 and 1 | Continuous variable |
| B_t | Public benefit and dependence on AI at step t, between 0 and 1, draft extension | Continuous variable |
| alpha | How much fear recruits resistance | Coefficient |
| epsilon | How much fear recruits defence | Coefficient |
| beta | How much defence growth recruits resistance, "every defence manufactures martyrs" | Coefficient, loop coupling |
| delta | How much resistance growth recruits defence, "every attack manufactures defenders" | Coefficient, loop coupling |
| gamma | How much learning reduces resistance | Coefficient |
| theta | How much benefit recruits defence, draft extension | Coefficient |
| mu_r, mu_d | Damping strengths inside the loop matrix, between 0 and 1, proportion of each front that fades per step | Coefficient |
| G | Loop gain, beta times delta | Coefficient |
| J | Loop matrix [[1, beta], [delta, 1]], undamped | Matrix |
| J_damped | Loop matrix [[1 - mu_r, beta], [delta, 1 - mu_d]] | Matrix |
| clip_[0,1] | Clip function, clip_[0,1](x) = min(1, max(0, x)) | Function |
| tau_1, tau_2, tau_3, tau_4 | Thresholds on R_t that mark the observable rungs, draft, in (0, 1) | Threshold |
| p_e | Probability on one branch edge of a per-country tree | Probability |
| v_0 | Root of a per-country tree, the present | Tree node |

The old symbol table in v1 called levels and coefficients
"Rate". That was wrong. Levels are variables, coefficients
are coefficients, probabilities are probabilities. Fixed
here.

## The idea in plain words

The AI revolution will not be humans fighting robots. It will
be humans fighting humans about AI. Two fronts. A resistance
that tries to destroy, ban, or shun the technology. A defence
that protects it, made not only of companies and states but
of ordinary people who use it, depend on it, and in some
cases love it. Every attack manufactures defenders. Every
act of defence manufactures martyrs for the resistance. The
fronts radicalize each other, and the machines sit in the
middle as the territory the war is fought over. The future
is a tree, not a timeline: over the next twenty to forty
years, public, datable events decide which branches we live
down. The tree ends in downfall or renaissance, or in a mix
of the two across different countries. That last part is new
in v2: the paper's two endings are not the only endings
once countries are counted separately.

The root cause, paper section 2: fear of what we do not
understand. No human completely understands how AI works,
including the people who build it. That is permanent and
psychological, not economic and temporary, the paper says.
Learning is the counterweight, the harder, slower decision.

This paper grows out of Collective Manifestation. Its
section 1 says so in plain words: it supplies the mechanism
that the earlier theory's fourth postulate lacked. The loop
here is the same shape as the alienation loop in Collective
Manifestation, with different names on the couplings.

## 1. The state variables are continuous, not rung numbers

Definition. Resistance intensity R_t and defence intensity
D_t are continuous variables in [0, 1]. They are normalized
intensities, not counts of people and not rung numbers.

R_t = 0 means no organized resistance. R_t = 1 means the
highest intensity the model tracks. D_t = 0 means no
organized defence. D_t = 1 means the highest intensity the
model tracks.

Definition. The paper's rungs are observable indicators,
not numbers to add to. Resistance rungs: argument,
obstruction, property damage, sabotage, violence against
people. Defence kinds: corporate, state, grassroots, mass
mobilisation. A rung is observed when R_t crosses a
threshold tau_k, or when D_t shows a kind of defence in
public. The thresholds tau_1 to tau_4 are draft numbers,
unmeasured, to be set in advance before any test. They are
not in the paper. Do not treat them as measured.

Why this change matters, from ChatGPT section 1: the old
model added quantities to ordinal categories. R_t = 2 plus
0.4 gives 2.4, and 2.4 has no meaning as a rung. Defence
kinds are worse: corporate, state and grassroots are not
successive levels. They can all exist at the same time.
The continuous version fixes that. The rungs stay in the
file as what you would see in the world, not as what the
equations add.

Status: Definition. This is a modelling choice, not a
discovery. It changes the equations, so every result below
is conditional on it.

## 2. The rebuilt model, damped, is the headline model

Definition. The rebuilt recruitment equations, draft model
v2. Clip is clip_[0,1](x) = min(1, max(0, x)).

R_{t+1} = clip_[0,1]( (1 - mu_R) R_t + alpha F_t + beta D_t
- gamma L_t R_t )
D_{t+1} = clip_[0,1]( (1 - mu_D) D_t + delta R_t + theta B_t )

Read it in plain words. Resistance next step is the
resistance that did not fade, plus fear recruiting, plus
defence recruiting martyrs, minus learning reducing
resistance in proportion to the resistance that exists.
Defence next step is the defence that did not fade, plus
resistance recruiting defenders, plus benefit and dependence
recruiting defenders. Both fronts can grow and both can
decline. That is the fix for the v1 ratchet.

Three things in these equations are new modelling
assumptions, not established by the paper. Say so plainly.
First, mu_R and mu_D, the natural fading of each movement.
Movements lose support, organizations dissolve, people
disengage, attention fades. The paper does not measure
them. Second, learning reduces resistance in proportion
to existing resistance, gamma L_t R_t, instead of as a
flat subtracted input gamma L_t. That is a choice, and a
different choice, learning reducing new recruitment only,
would give a different model. Third, theta B_t, benefit
recruiting defence. The paper describes the benefit in
prose, section 3, but gives no equation for it. This
equation is a proposed extension, not a proven equation.

Status: Definition. A candidate model. Not the paper's
model, because the paper has no equations. Not a law.

The old v1 equations are kept here for comparison, so the
change is visible:

r_{t+1} = clip(r_t + alpha F_t + beta d_t - gamma L_t)
d_{t+1} = clip(d_t + delta r_t + epsilon F_t)

In the old equations, defence never decreases, because
d_t has no subtracted term. Only resistance can be pulled
down, through learning. That is a ratchet built into the
model, not a finding. Fixed in v2 by mu_D.

The fear term epsilon F_t in the old defence equation is
dropped in the rebuilt model and replaced by theta B_t,
with fear split as an Open item in section 5. The reason:
F_t as one number recruiting both fronts needs an
explanation, because the same fear cannot mean the same
thing to both populations. See section 5.

## 3. No interior fixed point in the old model, and why it matters

Math result. In the old undamped model, with positive
coefficients and nonnegative R_t and F_t, there is no
interior fixed point with both fronts active.

Proof in plain words. A fixed point needs
d_{t+1} = d_t. In the old defence equation that needs
delta r_t + epsilon F_t = 0. With delta greater than 0,
epsilon greater than 0, r_t at least 0 and F_t at least
0, that needs r_t = 0 and F_t = 0. That is not an interior
equilibrium with two active fronts. It is the empty
corner. The v1 phrase "linearize around an interior fixed
point" was therefore wrong. There is no such point to
linearize around in the old model.

Live check, algebra by hand, confirmed by the fixed
point equation: delta r + epsilon F = 0 with delta,
epsilon, r, F all nonnegative forces r = 0 and F = 0.
No tool call is needed for that step, and none is claimed.

Status: Math result. This is the most important
correction in v2. The eigenvalue analysis in v1 was
correct algebra for the linear recurrence, but calling it
stability around an interior equilibrium required an
equilibrium the old equations do not provide.

Interpretation, not a Math result: the damped model in
section 4 does have a steady state, because damping
gives both fronts a way down. That is why the damped
model is the headline model now.

Math result. Fear alone pushes both fronts up each step
with no loop at all. Take beta = 0 and delta = 0, so
there is no loop. Take alpha F_t = 0.1 and epsilon F_t =
0.15 per step. Then r rises by 0.1 per step and d rises
by 0.15 per step. After 5 steps, r has risen by 0.5 and
d by 0.75, from zero. Live check, plain arithmetic:
0.1, 0.2, 0.3, 0.4, 0.5 for r, and 0.15, 0.30, 0.45,
0.60, 0.75 for d. So the loop is not needed for
escalation in the old model. Fear alone does it. That
is a ratchet too, and it is fixed in v2 only because
damping gives a way down and the steady state in
section 4 balances inputs against fading.

Status: Math result, from the old equations with
beta = delta = 0.

## 4. The steady state is the headline result

Definition. Damped loop matrix, with the new notation
mu_R for resistance damping and mu_D for defence
damping, both between 0 and 1:

J_damped = [[1 - mu_R, beta], [delta, 1 - mu_D]]

Math result. Eigenvalues of J_damped:

lambda plus/minus = 1 - (mu_R + mu_D) / 2 plus/minus
sqrt( ((mu_R - mu_D) / 2) squared + beta times delta )

Live checks, SymKit symkit math eigenvals, 2026-12-02,
gateway 127.0.0.1:8931/mcp: [[1 - mu_r, beta],
[delta, 1 - mu_d]] gives 1 - (mu_r + mu_d) / 2 plus/minus
sqrt( ((mu_r - mu_d) / 2) squared + beta times delta ).
Matches v1 and the corrected file. Status: Math result.

Math result. With damping between 0 and 1 and beta times
delta positive, the loop is stable when beta times delta
is less than mu_R times mu_D. In plain words, it
escalates when the mutual pull up of the two fronts beats
the pull down of fading and learning. That condition is
kept from v1. It is conditional on mu_R, mu_D, beta and
delta being measured. No values are measured in the
paper, so no stability claim about the real world is
proved here. The condition itself is proved, the numbers
are Open.

Worked examples, checked live 2026-12-02, pycodemath
math_eval eig: mu 0.3, 0.3, beta 0.2, delta 0.2,
product 0.04: eigenvalues 0.5 and 0.9, stable.
mu 0.1, 0.1, beta 0.25, delta 0.2, product 0.05:
eigenvalues 0.676393202250021 and 1.12360679774998,
unstable. Two tools agree, SymKit and pycodemath.
Status: Math result.

Math result, headline. Steady state. In the damped model
with constant inputs u = (u_R, u_D), the steady state
x* solves x* = J_damped x* + u, so x* = (I - J_damped)
inverse times u. And (I - J_damped) inverse equals
1 / (mu_R mu_D - beta delta) times [[mu_D, beta],
[delta, mu_R]]. So the steady state conflict equals
the inputs times a multiplier of 1 / (mu_R mu_D -
beta delta), which blows up as loop gain approaches
damping. In plain words: when the loop almost beats
the damping, a small sustained input gives a large
steady conflict. When the loop beats the damping, there
is no finite steady state, the conflict grows until the
clip at 1 bites.

Worked example, checked live 2026-12-02, plain
arithmetic with a matrix solve: mu 0.3, 0.3, beta 0.2,
delta 0.2, inputs u = (0.1, 0.15). Then
mu_R mu_D - beta delta = 0.09 - 0.04 = 0.05, multiplier
1 / 0.05 = 20. Steady state is (1.2, 1.3) before
clipping, which clips to (1, 1). Live check,
pycodemath math_eval 1 / (0.3 times 0.3 - 0.04):
20.0000000000000. With inputs closer to the edge,
mu 0.3, 0.3, product 0.08: multiplier 1 / 0.01 = 100.
Live check, pycodemath math_eval 1 / (0.3 times 0.3 -
0.08): 100.000000000000. The multiplier is the
headline, because it is testable: measure the inputs,
measure the steady level, and the ratio must match.
Status: Math result, conditional on the damped model
in section 2, which is a new assumption, not a finding
of the paper.

Interpretation, not a Math result: this is the real
result of the loop. Not "any coupling destabilizes",
which was built into the old diagonal of 1. The real
result is the multiplier, and the edge where it blows
up. Keep that distinction in any public version.

## 5. The loop math, kept, with the corrections

The eigenvalue calculations in v1 were correct. They
are kept here, with three corrections from the reviews.

Math result. Loop matrix J = [[1, beta], [delta, 1]]
has eigenvalues 1 plus/minus sqrt(beta times delta).
Live checks, SymKit symkit math eigenvals, 2026-12-02:
[[1, beta], [delta, 1]] gives 1 - sqrt(beta times
delta), 1 + sqrt(beta times delta). [[1, 2], [3, 1]]
gives 1 - sqrt(6), 1 + sqrt(6). pycodemath math_eval
eig [[1, 2], [3, 1]] gives the same. Two tools agree.
Determinant of J is 1 - beta times delta. Live check,
SymKit det [[1, 2], [3, 1]]: -5. pycodemath math_verify
(1 + sqrt(6)) times (1 - sqrt(6)) == -5: VERIFIED
symbolic. Status: Math result.

Math result. Case G greater than 0, beta = 2, delta = 3,
G = 6: lambda = 1 plus/minus sqrt(6). Lambda plus =
3.44948974278318, lambda minus = -1.44948974278318.
Both have magnitude above 1. Unstable, growing mode.
Status: Math result.

Correction 1, from Claude point 5. "Case G > 0: both
eigenvalues above 1" is only true when G > 4. Lambda
plus is always above 1 when G > 0, because 1 + sqrt(G)
is above 1. But the magnitude of lambda minus, which is
|1 - sqrt(G)|, exceeds 1 only when sqrt(G) > 2, that is
G > 4. Live check, pycodemath math_eval evalf:
1 - sqrt(6) = -1.44948974278318, magnitude 1.449 above
1, G = 6 above 4, so both above 1 here. But 1 - sqrt(2)
= -0.414213562373095, magnitude 0.414 below 1, G = 2
below 4, so only one eigenvalue above 1 there. The v1
wording is fixed here. Status: Math result.

Math result. Case G less than 0, beta = -2, delta = 3,
G = -6: lambda = 1 plus/minus sqrt(6) times i.
Magnitude is sqrt(1 + 6) = sqrt(7) = 2.64575131106459.
Live check, pycodemath math_eval eig [[1, -2], [3, 1]]:
1 - sqrt(6) times i, 1 + sqrt(6) times i. pycodemath
math_verify abs(1 + sqrt(6) times i) == sqrt(7):
VERIFIED symbolic. Above 1. Unstable too, oscillating
rather than escalating. A negative product does NOT
falsify instability. This is the E4 correction, kept.
Status: Math result.

Math result. Mutual escalation specifically needs beta
greater than 0 AND delta greater than 0. A negative pair,
both negative, has the same positive product and a
different meaning. The product alone does not prove
mutual radicalisation. The signs do. Status: Math result.

Correction 2, from Claude point 5. Negative product with
damping. For beta times delta negative, the exact
stability condition is |beta times delta| < mu_R + mu_D
- mu_R times mu_D. That threshold is larger than
mu_R times mu_D, so mutual escalation, positive product,
is the loop that learning damps least. In plain words:
an oscillating loop is easier to damp than a mutually
escalating loop, because the oscillation partly cancels
itself.

Live check, 2026-12-02: a random test with 2,000 cases,
mu_R and mu_D between 0.05 and 0.95, negative G between
-1.5 and 0, found 0 mismatches between the condition
and the computed largest eigenvalue magnitude. Worked
examples: mu 0.3, 0.3, G = -0.04, threshold 0.51,
condition holds, largest magnitude 0.728, stable.
mu 0.3, 0.3, G = -0.25, threshold 0.51, condition holds,
largest magnitude 0.8602, stable. mu 0.1, 0.1, G = -0.25,
threshold 0.19, condition fails, largest magnitude
1.0296, unstable. mu 0.3, 0.3, G = -0.64, threshold
0.51, condition fails, largest magnitude 1.0630,
unstable. Note honestly: Claude reported 200,000 random
cases. This file rechecked 2,000 cases, not 200,000.
The condition is stated as Claude's result, rechecked
here on 2,000 cases, not as proved here from scratch.
Status: Math result, conditional on the damped model,
with the recheck count stated plainly.

Math result. Case G = 0 does NOT give decay. This is
the E5 correction, kept. With beta times delta = 0 the
eigenvalues are 1, not decaying. Decoupling is not decay.
Levels persist, moved only by the inputs. Status: Math
result.

Correction 3, the v1 summary contradiction, from
ChatGPT section 3. V1 section 10 said "G = 0 does not
give decay. Eigenvalues are 1, levels persist." That
description is incomplete and contradicts the one-way
calculation in v1 section 3. Replace it with the full
three cases, here and in the summary in section 10:

Both couplings zero, beta = 0 and delta = 0: no
interaction. J is the identity. Each level persists on
its own, moved only by its own inputs.
One coupling zero, the other nonzero, for example
beta = 2, delta = 0: one way interaction remains.
J = [[1, 2], [0, 1]]. Eigenvalues are both exactly 1.
But repeated steps still produce linear growth. Live
check, SymKit simplify: J cubed = [[1, 6], [0, 1]],
J to the fifth = [[1, 10], [0, 1]]. In general J to
the n = [[1, 2n], [0, 1]]. The off diagonal grows by
2 per step, linearly, not exponentially.
Both couplings nonzero: two way interaction, eigenvalues
1 plus/minus sqrt(beta times delta), as above.
Status: Math result.

Math result. Additive learning does not damp the loop.
In the old equations, learning enters as a subtracted
input, minus gamma L_t. An input can push the system
around. It cannot change the eigenvalues, because the
eigenvalues come from J and L_t is not in J. To model
learning as a genuine stabiliser, it must sit inside
the matrix. That is why the damped model in section 2
is a new assumption, not a restatement of the paper.
Learning reducing both fronts equally is also an
assumption to investigate, not a fact. The paper gives
no reason the two dampings should be equal, and no
reason learning should damp defence at all. State that
plainly. Status: Math result, for the old model, plus
an Open item for the new model.

## 6. What "does not burn out" actually needs, corrected

Definition. Burnout, draft definition for this file:
R_t and D_t both fall below rung 1 intensity for 5 years
in a row. Rung 1 intensity means R_t below tau_1 and D_t
below the lowest defence threshold, both at once, for 5
years. The 5 years is a draft number, Del must confirm
or change it. Without a definition like this, "burn out"
cannot be tested, because a low level for a month and a
low level for a decade are different claims.

Interpretation, not a Math result: the paper's claim
that the conflict "does not burn out like a normal
protest cycle" needs two routes, not one, and the
equations alone prove neither:

Route 1, loop beats damping: beta times delta is above
mu_R times mu_D, in the damped model, so the steady
state does not exist and the conflict grows until the
clip bites.
Route 2, fear stays sustained: F_t stays above zero, so
the inputs keep feeding the fronts even in the stable
regime, and the steady state stays high.

The v1 claim "If F_t goes to 0, the loop starves" is
wrong as written, and is deleted here. Undamped, with
beta and delta above 0, the loop grows from any nonzero
start without fear. It only starves in the damped,
stable regime, where the inputs are the only feed.
That is the correction from Claude point 3.

Interpretation, not a Math result: Falsifier 6 in v1
confused two things. The paper claims persistence, not
endless escalation. A stable, steady conflict does NOT
falsify the paper. Endless escalation is not the claim.
A steady high level for years is persistence, and it
counts for the paper, not against it. The falsifier is
corrected in section 11: burnout as defined above is
what would falsify persistence, not stability.

Open: beta, delta, alpha, gamma, epsilon, theta, mu_R,
mu_D, F_t, L_t, B_t are all unmeasured. No number in
this section is a measurement. The loop arithmetic is
proved, the loop itself is not.

## 7. The top rung is not absorbing

Definition. The top rung, violence against people, is
observed when R_t crosses tau_4. It is not absorbing in
this model.

Math result. The old claim that rung 4 is absorbing is
wrong as stated. The -gamma L_t term in the old
equations is exactly a pull back mechanism. Rung 4 is
absorbing only if alpha F_t + beta D_t is at least
gamma L_t at every later step, so that R_t never falls
below tau_4 again. If learning ever outweighs fear
plus defence recruitment, R_t falls. The paper gives no
mechanism that guarantees the inequality holds forever,
so do not call the rung absorbing.

Interpretation, not a Math result: the eigenvalue
analysis ignores the clip, which is where additive
learning actually acts, because learning can hold
resistance at zero through the clip. A linear analysis
that ignores clipping cannot settle what happens at the
top rung. If Del genuinely wants an absorbing violence
state, the model needs an explicit rule: once R_t
reaches tau_4, it cannot transition downward. That rule
is not in the paper, and it is not added here. It is an
Open item, O6 below.

Status: the pull back point is a Math result from the
old equations. The "not absorbing" conclusion is a
Definition plus that result. The explicit absorbing rule
is Open.

## 8. The branching tree, rebuilt per country

Definition. The unit is one country. Each country has
its own tree. The world is not one tree. The world is a
collection of per-country trees, with mixed outcomes
allowed: some countries in downfall, some in
renaissance, some in neither yet, at the same time.

Definition. A per-country tree is a rooted tree (V, E)
with root v_0 = the present in that country, internal
nodes = public, datable branch events in that country,
leaves = outcomes for that country, which may be
downfall, renaissance, or a mixed or unfinished state.
Each edge e carries a probability p_e in [0, 1], with
the edges out of any node mutually exclusive and summing
to 1. Mutually exclusive means the edges out of one node
describe different, non overlapping next events. If two
things can happen together, they are not two edges out
of one node. They are one combined edge, or two nodes
in sequence.

Why this rebuild matters: the paper says, section 4,
"The branches are not sealed off from each other. A
country can live down the split state, fall into
saturation, and still climb the first rungs of the
ladder inside it." A tree whose edges must be mutually
exclusive and sum to 1 cannot represent that as three
separate branches out of one node. The per-country
tree with combined edges, and with mixed leaves, can.
The three branches A, B and C also do not cover the
whole tree. There are countries and outcomes outside
them. A tree that claims to cover everything with three
branches is incomplete. Say so.

Definition. Branch event, corrected. An event E is a
branch event if it is (i) public, (ii) datable, and
(iii) observable independently of the tree, for example
a law taking effect, a distribution platform being shut
down, or a publicly documented defence mobilization.
The old definition, "changes at least one transition
probability", is circular, because the probabilities
have not been estimated. The new definition names the
event first, then asks whether it changed later
probabilities. That is testable. P5 asserts at least
one unambiguous branch event occurs by 2045, in a
given country or in the world as a collection, see
section 9.

Interpretation, not a Math result. "A branch with small
probability still cannot be pruned if taking it changes
the final outcome." That sentence in v1 was labelled
Math result. It is a judgment call, not a math result.
The math says something weaker and exact: dropping a
branch of probability p changes any outcome probability
by at most p. Proof in plain words: the dropped branch
contributes at most p to any outcome, because
probabilities add and the branch has total weight p.
So a 1 percent branch can change an outcome probability
by at most 0.01. Whether that matters is a judgment
about the outcome, not a theorem. The formal version
is the bound, not the pruning claim. Status: the bound
is a Math result. The "cannot be pruned" sentence is
interpretation, and it is retired here.

Math result. Country calculation, from Claude point 1.
If each of 10 countries independently had a 1 percent
chance of climbing the ladder, the chance that at least
one climbs it is 1 - (0.99)^10 = 0.0956179249911956,
about 9.6 percent. For 20 countries, 1 - (0.99)^20 =
0.182093062402769, about 18.2 percent. Live checks,
pycodemath math_eval, 2026-12-02, gateway
127.0.0.1:8931/mcp: 1-(0.99)^10 gives
0.0956179249911956, 1-(0.99)^20 gives
0.182093062402769. Two numbers, both checked. The
paper's "about one chance in a hundred in any given
country" is therefore a very different claim from
"about one chance in a hundred in the world". State
the unit every time a probability is quoted. Status:
Math result, conditional on independence, which is
itself an assumption. Countries are not independent in
reality, so 9.6 percent and 18.2 percent are
illustrations under independence, not forecasts.

The paper's three main branches, paper section 4, as
pressures in one country, not as sealed world branches:

Branch A, the ladder. Resistance climbs from hacking
to data centres to local models to hardware, ending in
open conflict. Paper's grade: "about one chance in a
hundred" for the full ladder, rung by rung to the top,
in any given country. Live check, pycodemath math_eval
1 / 100: 0.01. That is a qualitative grade, not a
measured probability. Every individual rung is cheap,
and several have already been stepped on, paper
section 5.

Branch B, the split state. Government attempts a stop,
money dilutes it, stop fails. Paper's grade: "more
likely" than A. No number is given. Removing the
state's path pours all the pressure into Branch C.

Branch C, saturation and the scared. No stop comes,
from any direction. AI seeps into every job, every
school, every screen and street, until saturation
itself produces the reaction: people are scared, and
the scared rebel. Paper's grade: "the branch I expect
us to live down". No number is given.

Status: the branch descriptions are the paper's own
claim, not Reported result. The grades are
qualitative, not probabilities. No number for B or C
is stated in the paper, so none is stated here.
Inventing numbers for B or C would be fabrication.

## 9. Predictions P1 to P5, stated so they can fail

Each prediction is a measurable predicate with a
deadline. Paper section 7. Deadlines are counted from
the paper date, 2026-11-28. Live checks, pycodemath
math_eval, carried from v1: 2026 + 5 = 2031, 2026 + 20
= 2046.

P1, the defence becomes a movement. Within five years,
by late 2031, the grassroots defence of AI exists as a
named, organized movement, with members who assemble in
public to protect AI systems, services, or users, and
it is not a company, a trade group, or a lobbying firm.
Status: Open, untested. Needs an organizational
definition stated in advance: what counts as a named
organization, how many members, how many public
assemblies. Embryos exist in paper section 5: an AI
rights foundation, Machine Lives Matter, users who
forced a partial reversal of a model retirement.
Embryos are not a movement.

P2, prohibition will leak. If any major jurisdiction
criminalizes or heavily restricts the possession or
distribution of local or open models, distribution of
the restricted models through torrent and mirror
channels will rise measurably within a year, and their
real availability will not fall.
Status: Open, untested as a prediction. Needs an
availability metric stated in advance: which channels,
which models, what counts as a rise. The paper notes
the 2023 LLaMA leak onto BitTorrent within a week,
without any prohibition at all. That is the paper's
own claim, and it shows the pirate rung exists, not
that prohibition causes it.

P3, the stop will not pass. No major AI nation will
enact and sustain a complete stop on AI development in
the next twenty years, by late 2046. Attempts will be
defeated, diluted, or exempted from inside the
governments attempting them, in visible connection with
the financial stakes officeholders and their backers
hold in AI.
Status: Open, untested. This is the load-bearing
prediction. If P3 fails, a major state enacts and
sustains a complete stop, Branch B and Branch C are
removed from the tree, and the theory's central claim,
the war is human versus human over AI, not human versus
machine, loses its main path. P1, P2, P4, and P5 can
still hold locally. Needs precise definitions stated
in advance: what counts as a major AI nation, what
counts as a complete stop, what counts as sustained.

P4, the inversion. The first widely reported killing or
attempted killing of an AI company figure by an anti-AI
actor will be covered, in the majority of mainstream
accounts, primarily as evidence of the danger of AI
rather than of the attacker.
Status: Open, untested. "Majority of mainstream
accounts" needs a counting rule stated in advance, or
the test is post hoc. That counting rule is an open
item, O7 below. The rule must name the media sample,
the time window, and the coding criteria, before the
event occurs. That is ChatGPT section 9, applied here.

P5, we will know where we are. By 2045, at least one
unambiguous branch event will have occurred in public:
a state takedown of model distribution, a prohibition
on local models, an organized defence mobilization, or
a data centre destroyed by sabotage.
Status: Open, untested. This is the prediction that
constrains the theory most, with P3, because it has a
hard date and a public record. Note the overlap:
P5 is partly redundant with P1, because an organized
defence mobilization could already satisfy P1. The
overlap is stated here so it is not hidden. P5 still
adds the other three event types, which P1 does not.

## 10. What is already on the tree, the paper's own claim

Paper section 5 lists events the paper says are the
tree's lower branches, already grown. None of this
proves the tree. All of it shows the branch points are
not hypothetical. Each item below is the paper's own
claim, not independently rechecked here:

2015: hitchBOT, a hitchhiking robot, found in
Philadelphia with its head and arms torn off.
2023: "coning", traffic cones placed on driverless car
hoods in San Francisco. Same year, Yudkowsky in TIME
calls for shutting down large training runs and being
willing to destroy a rogue data centre by airstrike.
Same year, LLaMA weights on BitTorrent within a week
of release. Same year, Nightshade, a tool for artists
to poison training data.
2024 and 2025: driverless taxis burned in San Francisco
and Los Angeles, and trapped and egged in Denver.
2026: organized opposition to data centres reaches 833
groups across 49 states, with roughly 130 billion
dollars of projects blocked or delayed in a single
quarter, Data Center Watch Q1 2026. A catalog of
adversarial relationships with AI is maintained as a
running document.
The defence, same years: an AI rights foundation
co-founded by a man and his chatbot, Machine Lives
Matter, users of a retired model organizing and winning
a partial reversal, a major laboratory owner taking
public positions that cruelty to AI is not acceptable,
another laboratory running a research program on the
welfare of its own models.

Status: the paper's own claim. The 833 groups, 49
states and 130 billion dollars figures are quoted from
the paper's cited source, not independently verified
here. Del did not verify them either. Do not quote
them as verified by this formalization. Keep them
flagged as unchecked.

## 11. What is not new here, and what this theory adds

Paper section 6, stated plainly, as the paper states
it: the broad claim that humans will resist AI, even
violently, is not new. Fiction stated it sixty years
ago, the Butlerian Jihad of Dune. History stated it
two centuries ago, the Luddites. Scholarship has
modeled conflict among the disempowered over AI, Park
and Tegmark 2023, and separately violent conflict
between humans and a future AGI, Goldstein 2025, which
is a different war from the one described here. The
closest single miss is a futurist account of AI
splitting society into incompatible realities, Frey
2025. That account sees the split. It does not model
the conflict as a system: no ladder, no defence front
treated as a combatant, no loop, no branch points, and
nothing in it that can be wrong.

What this theory adds, paper section 6: the coupled
structure and its root. The two fronts as one system,
each manufacturing the other. The defence as a
grassroots combatant rather than a corporate function.
The tree form, in which the future is decided by named
public events rather than by a single forecast. And
underneath all of it, the cause the other accounts
treat as background: fear of what we do not
understand, in a situation where understanding is not
merely unevenly distributed but absent at the top. It
also inherits its deepest premise from Collective
Manifestation: the thing being fought over is our own
authorship, which is why the fight is so total.
Status: the paper's own claim. Originality of the
combined form is not verified here.

## 12. The central fork is not modelled yet

Open. F_t and L_t are outside inputs in this model.
Nothing in the model decides downfall versus
renaissance. The fork in paper section 8 is therefore
not modelled, it is named. That is a gap, not a
result.

Open, draft model, not settled. The paper's "cruel
twist", where violence raises fear, is missing from
the model. A simple fix, as a draft, is an equation
where resistance raises fear, plus one for learning
growth:

F_{t+1} = clip_[0,1]( F_t + phi R_t - psi L_t )
L_{t+1} = clip_[0,1]( L_t + kappa (1 - R_t) )

Read it in plain words. Fear next step is fear now,
plus violence raising fear, minus learning lowering
fear. Learning next step is learning now, plus people
learning when resistance is low. Phi, psi and kappa
are draft coefficients, unmeasured, not in the paper.
This draft is included so the gap has a concrete
candidate, not so it can be quoted as proved. If Del
does not want it, delete it and keep the fork as Open
with no equation.

Open. Whether interaction terms should represent the
existing size of each movement, as in section 2, or
new recruitment caused by recent actions, as the
paper's wording often describes, is not settled. That
distinction changes the model and needs to be settled
before the eigenvalue results are final. That is
ChatGPT section 10, applied here.

Open. Fear split. F_t as one number recruiting both
fronts needs an explanation, because different
populations respond differently to the same fear.
Draft split: F_t^A, fear of AI itself, recruits
resistance. F_t^L, fear of losing access to AI, or of
attacks on AI infrastructure, recruits defence. The
split is Open, not measured, and the two fears would
need separate measurements.

## 13. What this formalization shows, and what it does not

Definition:
- Continuous intensities R_t and D_t in [0, 1], with
thresholds marking the observable rungs, and the
defence kinds as simultaneous possibilities, not
successive levels.
- The rebuilt damped model, the loop matrix, the loop
gain, the per-country tree, the branch event
definition, and the five predictions as dated
predicates. These make the claim checkable. They are
not discoveries about the world.

Math result:
- The loop matrix J has eigenvalues 1 plus/minus
sqrt(beta times delta).
- Any nonzero beta times delta makes the undamped loop
unstable, including a negative product. Magnitude
sqrt(1 + absolute value of beta times delta) in the
negative case, checked live as sqrt(7) = 2.64575131106459
for beta = -2, delta = 3.
- The zero case is fixed in full: both zero means no
interaction, one zero means one way interaction remains,
with linear growth J to the n = [[1, 2n], [0, 1]] for
beta = 2, delta = 0.
- G = 0 does not give decay. Eigenvalues are 1, levels
persist, moved only by inputs.
- Both eigenvalues above 1 in magnitude only when
G > 4. Lambda plus is always above 1 for G > 0.
- Negative product with damping is stable exactly when
|beta times delta| < mu_R + mu_D - mu_R times mu_D,
rechecked here on 2,000 random cases, 0 mismatches.
- Mutual escalation needs beta greater than 0 and delta
greater than 0, not just a positive product.
- Additive learning and fear do not damp the loop.
Damping must sit inside the matrix.
- Damped stability: stable when beta times delta is less
than mu_R times mu_D, for damping between 0 and 1 and
positive product. Determinant of J_damped minus identity
is mu_R times mu_D minus beta times delta.
- Steady state: x* = (I - J_damped) inverse times u,
with multiplier 1 / (mu_R mu_D - beta delta), which
blows up as loop gain approaches damping. Worked
example: multiplier 20 at mu 0.3, 0.3, product 0.04,
steady state (1.2, 1.3) before clipping.
- Dropping a branch of probability p changes any
outcome probability by at most p.
- Country calculation: 1 - (0.99)^10 is about 9.6
percent, 1 - (0.99)^20 is about 18.2 percent, under
independence.

The paper's own claim:
- Branch A full ladder grade, about one chance in a
hundred, 0.01, qualitative, not measured, in any given
country.
- The section 10 events listed above, quoted from the
paper, not independently verified here.

Open:
- beta, delta, alpha, gamma, epsilon, theta, mu_R,
mu_D, F_t, L_t, B_t. All unmeasured.
- Branch probabilities for B and C. No numbers in the
paper.
- P1 to P5. All untested.
- The fork, downfall versus renaissance. Not modelled.
- The fear split, the cruel twist equations, and the
interaction term meaning. Draft only.
- A Lean proof. Dropped from this file entirely, as
Claude asked. No Lean section is kept here.

## 14. Open items, named rows

| # | Open item | What would close it |
|---|---|---|
| O1 | beta and delta unmeasured | Measure defence to resistance and resistance to defence recruitment |
| O2 | alpha, gamma, epsilon, theta, F_t, L_t, B_t unmeasured | Measure fear, learning, benefit, and their recruitment and damping effects |
| O3 | mu_R and mu_D unmeasured | Measure fading of each front, check beta times delta less than mu_R times mu_D |
| O4 | Branch probabilities for B and C have no numbers | Del states grades as numbers in advance, or states they stay qualitative |
| O5 | Fork not modelled | Add a mechanism that decides downfall versus renaissance, or state it stays Open |
| O6 | Top rung absorbing rule unstated | State an explicit absorbing rule, or keep it non absorbing as in section 7 |
| O7 | P4 counting rule unstated | State media sample, time window, coding criteria in advance |
| O8 | P1 and P3 deadlines depend on paper date | Del confirms deadlines are late 2031 and late 2046 from 2026-11-28 |
| O9 | Two fronts are not disjoint populations | State how individuals in both fronts are counted, or state levels are aggregates only |
| O10 | No base rate for technological backlash | A comparison class of past technology conflicts, so "this conflict is different" can be tested |
| O11 | Discrete time unconfirmed | Del confirms discrete steps or changes to continuous time |
| O12 | Beta and delta naming unconfirmed | Del confirms beta and delta, or changes to gamma and epsilon with a rename of the input coefficients |
| O13 | Same one-way growth fix applies to Collective Manifestation Formalization 01 | Del approves a separate correction to that file, do not edit it here |
| O14 | Shared symbol table across all 7 formalizations unapproved | Del approves the table in this file, or changes it, before it is applied to other files |
| O15 | Thresholds tau_1 to tau_4 unmeasured | Set thresholds in advance, with observable definitions for each rung |
| O16 | Interaction terms, size versus new recruitment, unsettled | Del states which meaning the model uses, before eigenvalue results are final |

## 15. Falsifiers, corrected

From the paper, section 7, restated with the v2 fixes
applied:

1. No fronts: AI saturates daily life for twenty years
and produces no organized physical resistance and no
defence movement. The two fronts do not exist and the
theory is wrong.
2. Defence only corporate: attacks on AI occur but the
defence is only ever corporate and governmental, never
users and never grassroots. The second front claim is
wrong.
3. The stop passes and sticks: a major nation passes a
clean stop and local models actually disappear from
ordinary reach. The ladder and the piracy claim are
wrong. This is P3 failing, and it removes Branches B
and C.
4. Resistance stays argumentative: resistance remains
purely argumentative everywhere, essays and votes and
nothing physical, for the whole twenty to forty year
window. The escalation claim is wrong.
5. No branch event: by 2045, none of the listed branch
events has occurred. P5 fails.
6. Burnout, corrected: R_t and D_t both fall below rung
1 intensity for 5 years in a row, as defined in
section 6, while fear is sustained. A stable, steady
conflict does NOT falsify the paper. Persistence, not
endless escalation, is the claim. Only burnout as
defined here falsifies persistence.
7. For the loop, sign form: sustained public defence
with measurably decreasing resistance, that is beta
less than or equal to 0, meaning defence does not
recruit resistance. The old wording, a negative product
falsifies instability, is deleted. A negative product
does not falsify instability, it only changes its kind.
8. For the loop, damped form: beta times delta less
than mu_R times mu_D, sustained, with a low steady
state, while fear is sustained. That would show
learning and fading pull harder than the loop pushes,
and the steady state stays low. That is a test of the
multiplier in section 4, not of endless escalation.

## 16. References, to complete

Del's paper, as published, contains references but no
complete bibliography check was done here. Items named
in the paper text, to verify before any deposit:

- Amodei, D., "The Urgency of Interpretability", 2025.
- Anthropic, "Exploring model welfare", April 24, 2025.
- Booth, R., The Guardian, August 26, 2025.
- Yudkowsky, E., TIME, March 29, 2023.
- Park, P. S., and Tegmark, M., arXiv:2310.06009, 2023.
- Goldstein, S., AI and Society 41, 321-334, 2025.
- Frey, T., "The Great Fracturing", Impact Lab, November
28, 2025.
- Herbert, F., Dune, 1965.
- Data Center Watch, Q1 2026 Insights Report.
- stop6g.eu and o0-0o.eu, "AI-ADVERSARIA", version 1.0.0,
2026.

No reference in this file is presented as verified unless
it says so above. The rest are to verify before any deposit.

## Live check log, 2026-12-02

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools.
Gateway was down at the start of this task and was
restarted with cd ~/workspace/mcp-gateway &&
.venv/bin/python gateway.py. Log shows all 14 backends
up, including symkit 47, pycodemath 9, jacobian 2,
lean 22, molecular 15.
- symkit math eigenvals [[1,beta],[delta,1]]: 1 minus
sqrt(beta times delta), 1 plus sqrt(beta times delta)
- symkit math eigenvals [[1,2],[3,1]]: 1 minus sqrt(6),
1 plus sqrt(6)
- symkit math eigenvals [[1-mu_r,beta],[delta,1-mu_d]]:
1 minus (mu_r + mu_d) / 2 plus/minus sqrt(((mu_r -
mu_d) / 2) squared + beta times delta)
- symkit math simplify Matrix([[1,2],[0,1]])**3:
Matrix([[1, 6], [0, 1]])
- symkit math det [[1,2],[3,1]]: -5
- pycodemath math_eval eig [[1,2],[3,1]]: 1 - sqrt(6),
1 + sqrt(6). Two tools agree.
- pycodemath math_eval eig [[0.7,0.2],[0.2,0.7]]: 0.5,
0.9, stable. eig [[0.9,0.25],[0.2,0.9]]:
0.676393202250021, 1.12360679774998, unstable.
- pycodemath math_eval eig [[1,-2],[3,1]]: 1 -
sqrt(6) times i, 1 + sqrt(6) times i.
- pycodemath math_verify abs(1 + sqrt(6) times i) ==
sqrt(7): VERIFIED symbolic.
- pycodemath math_verify (1 + sqrt(6)) times
(1 - sqrt(6)) == -5: VERIFIED symbolic.
- pycodemath math_eval evalf 1-sqrt(6) 15:
-1.44948974278318, rigorous interval certificate.
evalf 1-sqrt(2) 15: -0.414213562373095, rigorous
interval certificate. That is the G > 4 check: G = 6
gives both eigenvalues above 1 in magnitude, G = 2
gives only one.
- pycodemath math_eval 1-(0.99)^10:
0.0956179249911956, about 9.6 percent. 1-(0.99)^20:
0.182093062402769, about 18.2 percent.
- pycodemath math_eval 1/(0.3*0.3-0.04):
20.0000000000000. 1/(0.3*0.3-0.08):
100.000000000000. Steady state multipliers.
- Negative product stability, random test in plain
Python, 2,000 cases, mu_R and mu_D between 0.05 and
0.95, negative G between -1.5 and 0: 0 mismatches
between the condition |beta times delta| < mu_R +
mu_D - mu_R times mu_D and the computed largest
eigenvalue magnitude. Worked cases: mu 0.3, 0.3,
G = -0.04, largest magnitude 0.728, stable. mu 0.3,
0.3, G = -0.25, largest magnitude 0.8602, stable.
mu 0.1, 0.1, G = -0.25, largest magnitude 1.0296,
unstable. mu 0.3, 0.3, G = -0.64, largest magnitude
1.0630, unstable.
- Fear only rise, plain arithmetic: beta = delta = 0,
alpha F = 0.1, epsilon F = 0.15 per step, after 5
steps r rises by 0.5 and d by 0.75.
- Steady state example, plain arithmetic with a matrix
solve: mu 0.3, 0.3, beta 0.2, delta 0.2, inputs
(0.1, 0.15), steady state (1.2, 1.3) before clipping.
- pycodemath math_eval 1/100: 0.01. Branch A full
ladder grade.
- pycodemath math_eval 2026+5: 2031. 2026+20: 2046.
Deadlines for P1 and P3 from paper date 2026-11-28.
- Section 5 figures quoted from the paper, not rechecked
here: 833 groups, 49 states, roughly 130 billion dollars.

Tools NOT used: scicomp-neural, molecular analyze_temperature
and compute_rdf, MCP Scientific Calculator in the gateway.
Lean section dropped entirely from this file, as Claude asked.
No Lean check is claimed here.
