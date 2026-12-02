# Formalization 01: AI Revolution

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v1
for this theory.
Del must read this himself before any deposit or publication.

Source paper: Del's Theory of the AI Revolution, DOI
10.5281/zenodo.24628171. Paper read in full, 2026-12-02. This
formalization is theory 3 of 7 in scope: Collective Manifestation,
Time Is the Bottleneck, AI Revolution, Why It Will Never Be Good
Enough, Two Infinites, UBI, Connected Universes. The other six
are not covered here, except where this paper builds on
Collective Manifestation, named below.

What this file builds on: ~/workspace/formulizations/
03_ai_revolution.md and FORMULAS_CORRECTED_2026-12-01.md
section 03. Earlier check: formulizations-check-2026-12-01.md,
errors E4 and E5, both fixed here. Pax walkthrough:
The_Math_Step_by_Step.pdf section 03, read and compared.

Draft choices, not settled, for Del to confirm or change:
1. Loop time is discrete steps, t = 0, 1, 2, and so on. This is
not a free choice: the paper's own recruitment equations are
written as r_{t+1} and d_{t+1}. Discrete time is what the paper
says. Del must confirm it, or say the continuous version is
wanted instead.
2. The loop couplings are called beta and delta, as in the repo
formalization and the corrected file. Beta is defence recruits
resistance, delta is resistance recruits defence. This is NOT
the gamma and epsilon of Collective Manifestation. In this
theory gamma is a learning coefficient and epsilon is a fear
coefficient, different symbols with different meanings. Do not
mix the two theories' symbols.
3. Lean section is kept as a to do in the file, with no claim
of Lean assurance.

## The idea in plain words

The AI revolution will not be humans fighting robots. It will be
humans fighting humans about AI. Two fronts. A resistance that
tries to destroy, ban, or shun the technology, climbing a ladder
from argument to obstruction to property damage to sabotage to
violence against people. A defence that protects it, made not
only of companies and states but of ordinary people who use it,
depend on it, and in some cases love it. Every attack
manufactures defenders. Every act of defence manufactures
martyrs for the resistance. The fronts radicalize each other,
and the machines sit in the middle as the territory the war is
fought over. The future is a tree, not a timeline: over the next
twenty to forty years, public, datable events decide which
branches we live down. The tree ends in downfall or renaissance.

The root cause, paper section 2: fear of what we do not
understand. No human completely understands how AI works,
including the people who build it. That is permanent and
psychological, not economic and temporary, the paper says.
Learning is the counterweight, the harder, slower decision.

This paper grows out of Collective Manifestation. Its section 1
says so in plain words: it supplies the mechanism that the
earlier theory's fourth postulate lacked. The loop here is the
same shape as the alienation loop in Collective Manifestation,
with different names on the couplings.

## Labels used in this file

Exactly four labels, no others. Do not use the word Proved for
a definition.

Definition: true because of how the terms are defined. Useful
as a filter or a measuring tool, not a discovery about the
world.
Math result: the conclusion follows from the stated assumptions
by the steps shown. If you accept the assumptions, you must
accept the conclusion.
Reported result: a result reported in a paper, with its limits
stated. It is not proved here, and it is not this paper's own
data.
Open: unmeasured, untested, or not yet decided. Named, not
hidden.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| r_t | Resistance level at step t: 0 argument, 1 obstruction, 2 property damage, 3 sabotage, 4 violence | Count, discrete level |
| d_t | Defence level at step t: 0 corporate, 1 state, 2 grassroots, 3 mass mobilisation | Count, discrete level |
| F_t | Public fear of the technology at step t, between 0 and 1 | Rate |
| L_t | Public learning about the technology at step t, between 0 and 1 | Rate |
| alpha | How much fear recruits resistance | Rate |
| epsilon | How much fear recruits defence | Rate |
| beta | How much defence growth recruits resistance, "every defence manufactures martyrs" | Rate |
| delta | How much resistance growth recruits defence, "every attack manufactures defenders" | Rate |
| gamma | How much learning damps resistance, as a subtracted input, not in the loop matrix | Rate |
| G | Loop gain, beta times delta | Rate |
| J | Loop matrix [[1, beta], [delta, 1]] | Matrix |
| J_damped | Loop matrix with state dependent damping [[1 - mu_r, beta], [delta, 1 - mu_d]] | Matrix |
| mu_r, mu_d | Damping strengths inside the loop matrix, between 0 and 1 | Rate |
| clip | Cap that keeps r_t in 0 to 4 and d_t in 0 to 3 | Function |
| p_e | Probability on one branch edge of the future tree | Rate |
| v_0 | Root of the tree, the present | Set element |

Warning on symbols: gamma and epsilon here are NOT the loop
couplings of Collective Manifestation. In that theory gamma and
epsilon were the two loop couplings. Here the loop couplings
are beta and delta, and gamma and epsilon are input
coefficients. The corrected file and the repo use beta and
delta for the loop. This file follows them, so the two theories
do not collide.

## 1. The two fronts, recruitment equations

Definition. Resistance and defence levels, paper section 3:

r_t in {0, 1, 2, 3, 4} = {argument, obstruction, property
damage, sabotage, violence}
d_t in {0, 1, 2, 3} = {corporate, state, grassroots, mass
mobilisation}

Definition. Recruitment equations, as written in the repo
formalization from the paper:

r_{t+1} = clip(r_t + alpha F_t + beta d_t - gamma L_t)
d_{t+1} = clip(d_t + delta r_t + epsilon F_t)

In plain words: resistance next step is resistance now, plus
fear recruiting, plus defence recruiting martyrs, minus learning
damping it. Defence next step is defence now, plus resistance
recruiting defenders, plus fear recruiting. The clip keeps the
levels inside their allowed ranges. The top rung of
resistance, violence against people, is absorbing in fact:
once the level reaches 4, the clip holds it there unless the
inputs turn negative enough to pull it back down, and the paper
gives no mechanism for that pull back. That is an open item,
O6 below.

Status: Definition. These equations are a way of writing the
paper's claim so it can be checked, not a discovery about the
world. The paper itself has no equations. The coefficients
alpha, beta, gamma, delta, epsilon are all unmeasured.

## 2. The loop gain and the loop matrix

Definition. Linearize around an interior fixed point and
ignore clipping. The loop matrix is:

J = [[1, beta], [delta, 1]]

Definition. Loop gain:

G = beta times delta

Math result. Eigenvalues of J:

lambda plus/minus = 1 plus/minus sqrt(beta times delta)

Live checks, SymKit symkit math eigenvals, 2026-12-02,
gateway 127.0.0.1:8931/mcp:
[[1, beta], [delta, 1]] gives 1 minus sqrt(beta times delta),
1 plus sqrt(beta times delta). Matches the corrected file.
[[1, 2], [3, 1]] gives 1 minus sqrt(6), 1 plus sqrt(6).
pycodemath math_eval eig [[1, 2], [3, 1]] gives the same:
1 minus sqrt(6), 1 plus sqrt(6). Two tools agree.
Status: Math result.

Math result. Determinant of J is 1 minus beta times delta.
Live check, SymKit det [[1, 2], [3, 1]]: -5. pycodemath
math_verify (1 + sqrt(6)) times (1 - sqrt(6)) == -5:
VERIFIED symbolic, certificate digest
sha256:30235491d195471e67b0022ca577decd26d33e4cb48432e31bc8d59c4557e742.
The product of the eigenvalues is the determinant, so
(1 + sqrt(6)) times (1 - sqrt(6)) = 1 - 6 = -5, as it must.
Status: Math result.

## 3. The escalation threshold, E4 and E5 fixed

This section fixes the two errors E4 and E5 from the earlier
check. The as written file got both wrong. The corrected file
got the formulas right but stated them briefly. This version
states each case in full, with the numbers checked live.

Math result. Case G greater than 0, for example beta = 2,
delta = 3, G = 6: lambda = 1 plus/minus sqrt(6).
lambda plus = 3.44948974278318, lambda minus =
-1.44948974278318, both checked live by pycodemath math_eval
evalf, rigorous interval certificates. Both have magnitude
above 1. The fixed point is unstable, growing mode. The fronts
radicalize each other until the caps bite.
Status: Math result.

Math result. Case G less than 0, for example beta = -2,
delta = 3, G = -6: lambda = 1 plus/minus sqrt(6) times i.
Live checks, SymKit and pycodemath eig [[1, -2], [3, 1]]:
1 minus sqrt(6) times i, 1 plus sqrt(6) times i. Magnitude is
sqrt(1 + 6) = sqrt(7) = 2.64575131106459, pycodemath math_eval
evalf, rigorous interval certificate. pycodemath math_verify
abs(1 + sqrt(6) times i) == sqrt(7): VERIFIED symbolic.
Above 1. Unstable too, oscillating rather than escalating. A
negative product does NOT falsify instability. This is the E4
correction. The sign decides the kind of instability, not
whether there is instability.
Status: Math result.

Math result. Mutual escalation specifically needs beta greater
than 0 AND delta greater than 0: defence raises resistance,
and resistance raises defence. A negative pair, both negative,
has the same positive product and a different meaning. The
product alone does not prove mutual radicalisation. The signs
do.
Status: Math result, from the eigenvalue formula and the
definitions of beta and delta.

Math result. Case G = 0 does NOT give decay. This is the E5
correction. With beta times delta = 0 the eigenvalues are 1,
not decaying. The diagonal terms preserve each state, and F_t
and L_t enter as additive inputs. The as written file said
"the fronts decouple and each decays at rate gamma L_t or
epsilon F_t". That was wrong. Decoupling is not decay.
Levels persist, moved only by the fear and learning inputs.
Status: Math result.

Math result. The zero case, in full, three cases:

Both couplings zero, beta = 0 and delta = 0: no interaction
between the two fronts. J is the identity. Each level persists
on its own, moved only by its own inputs.
Status: Math result.

One coupling zero, the other nonzero, for example beta = 2,
delta = 0: one way interaction remains. J = [[1, 2], [0, 1]].
Defence can recruit resistance, resistance cannot recruit
defence. Eigenvalues are both exactly 1, live check SymKit
and pycodemath eig [[1, 2], [0, 1]]: 1, 1. But repeated steps
still produce linear growth. Live check, SymKit simplify:
J cubed = [[1, 6], [0, 1]], J to the fifth = [[1, 10],
[0, 1]]. In general J to the n = [[1, 2n], [0, 1]]. The off
diagonal grows by 2 per step, linearly, not exponentially.
V1 of Collective Manifestation made the same mistake in its
loop and was corrected there. The same correction applies
here.
Status: Math result.

Both couplings nonzero: interaction can operate in both
directions. Eigenvalues are 1 plus/minus sqrt(beta times
delta), as above.
Status: Math result.

Math result. Additive learning does not damp the loop. In
the recruitment equations, learning enters resistance as a
subtracted input, minus gamma L_t. An input can push the
system around. It cannot change the eigenvalues, because the
eigenvalues come from J and L_t is not in J. The same holds
for fear as an additive input. To model learning as a genuine
stabiliser, it must sit inside the matrix. This is the same
point as E4 in the check file: an additive learning term does
not damp the Jacobian unless L_t depends on the state.
Status: Math result.

### Damping, the useful result

Definition. Damped loop matrix, learning as state dependent
damping inside the matrix:

J_damped = [[1 - mu_r, beta], [delta, 1 - mu_d]]

with mu_r and mu_d between 0 and 1.

Math result. Eigenvalues of J_damped:

lambda plus/minus = 1 minus (mu_r + mu_d) / 2 plus/minus
sqrt(((mu_r - mu_d) / 2) squared + beta times delta)

Live check, SymKit eigenvals, 2026-12-02:
[[1 - mu_r, beta], [delta, 1 - mu_d]] gives 1 minus
(mu_r + mu_d) / 2 plus/minus sqrt(((mu_r - mu_d) / 2)
squared + beta times delta). Matches the corrected file.
Status: Math result.

Math result. Determinant of J_damped minus the identity is
mu_r times mu_d minus beta times delta. Live check,
pycodemath math_eval 0.3 times 0.3 minus 0.04: 0.05.
Status: Math result.

Math result. With damping between 0 and 1 and beta times
delta positive, the loop is stable when beta times delta is
less than mu_r times mu_d. In plain words, it escalates when
the mutual pull up of the two fronts beats the pull down of
learning. That is the clean, testable form of the paper's
claim that the conflict does not burn out.

Worked examples, checked live 2026-12-02, SymKit eigenvals:
mu_r = 0.3, mu_d = 0.3, beta = 0.2, delta = 0.2, product
0.04: eigenvalues 0.5 and 0.9, both below 1 in magnitude,
stable.
mu_r = 0.1, mu_d = 0.1, beta = 0.25, delta = 0.2, product
0.05: eigenvalues 0.676393202250021 and 1.12360679774998,
the larger above 1, unstable. pycodemath math_eval evalf
0.9 + sqrt(0.05): 1.12360679774998, rigorous interval
certificate. Two tools agree.
Status: Math result, conditional on mu_r, mu_d, beta and
delta being measured. No values are measured in the paper,
so no stability claim is proved here. The condition itself
is proved, the numbers are Open.

## 4. What "does not burn out" actually needs

Math result. The paper's claim that the conflict "does not
burn out like a normal protest cycle" needs three things at
once, and the equations alone prove none of them:

1. beta greater than 0 AND delta greater than 0, mutual
escalation, not oscillation. A negative product gives
instability of a different kind.
2. Fear F_t sustained rather than fading. If F_t goes to 0,
the resistance recruitment term alpha F_t vanishes, and the
loop starves. The paper's claim that the root is
"psychological and permanent" is therefore load bearing: a
temporary economic grievance would not sustain G.
3. The caps acknowledged. The real levels are discrete and
clipped, so "growth without bound" in the linear model
becomes saturation in the real one. Saturation is not
burnout, but the equations alone do not prove the conflict
cannot end. They prove the resting point is unstable while
the couplings and fear persist. Clipping also prevents
unbounded growth, so positive loop gain alone does not prove
the conflict cannot burn out. This is the second half of E5.
Status: Math result, from sections 2 and 3 above, plus the
definitions of F_t and clip.

Open: beta, delta, alpha, gamma, epsilon, F_t and L_t are all
unmeasured. No number in this section is a measurement. The
loop arithmetic is proved, the loop itself is not.

## 5. The branching tree

Definition. The future is a rooted tree (V, E) with root v_0
= the present, internal nodes = public, datable branch events,
leaves = absorbing outcomes {downfall, renaissance}, each edge
e carries a probability p_e in [0, 1], with the edges out of
any node summing to 1.

Definition. Branch event. An event E is a branch event if it
is (i) public, (ii) datable, and (iii) changes at least one
transition probability in the tree. The paper's P5 asserts
that at least one unambiguous branch event occurs by 2045.
Status: Definition.

Math result. A branch with small probability still cannot be
pruned if taking it changes the final outcome. If p_A = 0.01
but the outcome under A differs from the outcome under B or C,
then A cannot be pruned from the model on grounds of low
probability alone. This is the formal version of the paper's
sentence: "A tree does not need every branch to be likely. It
needs the branch points to be real."
Status: Math result, from the definition of the tree. The
branch points, not the branch probabilities, are what make
the theory testable.

The paper's three main branches, paper section 4:

Branch A, the ladder. Resistance climbs from hacking to data
centres to local models to hardware, ending in open conflict.
Paper's grade: "about one chance in a hundred" for the full
ladder, rung by rung to the top. Live check, pycodemath
math_eval 1 / 100: 0.01. That is a qualitative grade, not a
measured probability. Every individual rung is cheap, and
several have already been stepped on, paper section 5.
Branches are not sealed off from each other. A country can
live down the split state, fall into saturation, and still
climb the first rungs of the ladder inside it.

Branch B, the split state. Government attempts a stop, money
dilutes it, stop fails. Paper's grade: "more likely" than A.
No number is given. Removing the state's path pours all the
pressure into Branch C.

Branch C, saturation and the scared. No stop comes, from any
direction. AI seeps into every job, every school, every screen
and street, until saturation itself produces the reaction:
people are scared, and the scared rebel. Paper's grade: "the
branch I expect us to live down". No number is given.

Status: the branch descriptions are Reported result, from
the paper. The grades are qualitative, not probabilities.
No number for B or C is stated in the paper, so none is
stated here. Inventing numbers for B and C would be
fabrication.

## 6. Predictions P1 to P5, stated so they can fail

Each prediction is a measurable predicate with a deadline.
Paper section 7. Deadlines are counted from the paper date,
2026-11-28. Live checks, pycodemath math_eval: 2026 + 5 =
2031, 2026 + 20 = 2046.

P1, the defence becomes a movement. Within five years, by
late 2031, the grassroots defence of AI exists as a named,
organized movement, with members who assemble in public to
protect AI systems, services, or users, and it is not a
company, a trade group, or a lobbying firm.
Status: Open, untested. Embryos exist in paper section 5:
an AI rights foundation, Machine Lives Matter, users who
forced a partial reversal of a model retirement. Embryos
are not a movement.

P2, prohibition will leak. If any major jurisdiction
criminalizes or heavily restricts the possession or
distribution of local or open models, distribution of the
restricted models through torrent and mirror channels will
rise measurably within a year, and their real availability
will not fall.
Status: Open, untested as a prediction. The paper notes the
2023 LLaMA leak onto BitTorrent within a week, without any
prohibition at all. That is a Reported result, and it shows
the pirate rung exists, not that prohibition causes it.

P3, the stop will not pass. No major AI nation will enact
and sustain a complete stop on AI development in the next
twenty years, by late 2046. Attempts will be defeated,
diluted, or exempted from inside the governments attempting
them, in visible connection with the financial stakes
officeholders and their backers hold in AI.
Status: Open, untested. This is the load-bearing prediction.
If P3 fails, a major state enacts and sustains a complete
stop, Branch B and Branch C are removed from the tree, and
the theory's central claim, the war is human versus human
over AI, not human versus machine, loses its main path. P1,
P2, P4, and P5 can still hold locally.

P4, the inversion. The first widely reported killing or
attempted killing of an AI company figure by an anti-AI actor
will be covered, in the majority of mainstream accounts,
primarily as evidence of the danger of AI rather than of the
attacker.
Status: Open, untested. "Majority of mainstream accounts"
needs a counting rule stated in advance, or the test is
post hoc. That counting rule is an open item, O7 below.

P5, we will know where we are. By 2045, at least one
unambiguous branch event will have occurred in public: a
state takedown of model distribution, a prohibition on local
models, an organized defence mobilization, or a data centre
destroyed by sabotage.
Status: Open, untested. This is the prediction that
constrains the theory most, with P3, because it has a hard
date and a public record.

## 7. What is already on the tree, reported, not proved

Paper section 5 lists events the paper says are the tree's
lower branches, already grown. None of this proves the tree.
All of it shows the branch points are not hypothetical. Each
item below is a Reported result, from the paper and its
citations, not independently rechecked here:

2015: hitchBOT, a hitchhiking robot, found in Philadelphia
with its head and arms torn off.
2023: "coning", traffic cones placed on driverless car hoods
in San Francisco. Same year, Yudkowsky in TIME calls for
shutting down large training runs and being willing to
destroy a rogue data centre by airstrike. Same year, LLaMA
weights on BitTorrent within a week of release. Same year,
Nightshade, a tool for artists to poison training data.
2024 and 2025: driverless taxis burned in San Francisco and
Los Angeles, and trapped and egged in Denver.
2026: organized opposition to data centres reaches 833
groups across 49 states, with roughly 130 billion dollars
of projects blocked or delayed in a single quarter, Data
Center Watch Q1 2026. A catalog of adversarial relationships
with AI is maintained as a running document.
The defence, same years: an AI rights foundation co-founded
by a man and his chatbot, Machine Lives Matter, users of a
retired model organizing and winning a partial reversal, a
major laboratory owner taking public positions that cruelty
to AI is not acceptable, another laboratory running a
research program on the welfare of its own models.

Status: Reported result. The 833 groups and 130 billion
dollars figures are quoted from the paper's cited source,
not independently verified here. Do not quote them as
verified by this formalization.

## 8. What is not new here, and what this theory adds

Paper section 6, stated plainly, as the paper states it:
the broad claim that humans will resist AI, even violently,
is not new. Fiction stated it sixty years ago, the Butlerian
Jihad of Dune. History stated it two centuries ago, the
Luddites. Scholarship has modeled conflict among the
disempowered over AI, Park and Tegmark 2023, and separately
violent conflict between humans and a future AGI, Goldstein
2025, which is a different war from the one described here.
The closest single miss is a futurist account of AI splitting
society into incompatible realities, Frey 2025. That account
sees the split. It does not model the conflict as a system:
no ladder, no defence front treated as a combatant, no loop,
no branch points, and nothing in it that can be wrong.

What this theory adds, paper section 6: the coupled
structure and its root. The two fronts as one system, each
manufacturing the other. The defence as a grassroots
combatant rather than a corporate function. The tree form,
in which the future is decided by named public events rather
than by a single forecast. And underneath all of it, the
cause the other accounts treat as background: fear of what
we do not understand, in a situation where understanding is
not merely unevenly distributed but absent at the top. It
also inherits its deepest premise from Collective
Manifestation: the thing being fought over is our own
authorship, which is why the fight is so total.
Status: Reported result, from the paper. Originality of the
combined form is not verified here.

## 9. Lean check, to do only

Lean LSP MCP, Lean 4.36.0, no Mathlib, project
/home/hatch/lean-test-proj. Live checks, 2026-12-02,
gateway 127.0.0.1:8931/mcp:

example (2 : Int) * 3 = 6 := rfl: success true, no
diagnostics.
example (4 : Nat) + 1 = 5 := rfl: success true, no
diagnostics. This is the ladder rung count: 4 resistance
levels plus the top rung, violence, makes 5 levels in
total, matching r_t in {0, 1, 2, 3, 4}.

Plain result: Lean without Mathlib adds no assurance right
now. Both passing checks are arithmetic a calculator does.
The eigenvalue identities need Mathlib: real square roots,
the ring tactic, and complex magnitudes are all outside
core Lean. Do not claim a Lean proof of the loop theorem
until Mathlib is installed, 1 to 2 GB, and a real proof
passes. That is an open item, O5 below, not a finished
proof. This section is a to do, kept in the file so the gap
is visible, and dropped from anything public.

## 10. What this formalization shows, and what it does not

Definition:
- The two fronts as discrete levels, the recruitment
equations, the loop matrix, the loop gain, the tree, the
branch event definition, and the five predictions as dated
predicates. These make the claim checkable. They are not
discoveries about the world.

Math result:
- The loop Jacobian J has eigenvalues 1 plus/minus
sqrt(beta times delta).
- Any nonzero beta times delta makes the undamped loop
unstable, including a negative product. Magnitude
sqrt(1 + absolute value of beta times delta) in the
negative case, checked live as sqrt(7) = 2.64575131106459
for beta = -2, delta = 3.
- The zero case is fixed: both zero means no interaction,
one zero means one way interaction remains, with linear
growth J to the n = [[1, 2n], [0, 1]] for beta = 2,
delta = 0.
- G = 0 does not give decay. Eigenvalues are 1, levels
persist.
- Mutual escalation needs beta greater than 0 and delta
greater than 0, not just a positive product.
- Additive learning and fear do not damp the loop. Damping
must sit inside the matrix.
- Damped stability: stable when beta times delta is less
than mu_r times mu_d, for damping between 0 and 1 and
positive product. Determinant of J_damped minus identity
is mu_r times mu_d minus beta times delta.
- A low probability branch cannot be pruned if it changes
the outcome. Branch points, not branch probabilities, make
the theory testable.

Reported result:
- Branch A full ladder grade, about one chance in a hundred,
0.01, qualitative, not measured.
- The section 5 events listed above, quoted from the paper,
not independently verified here.

Open:
- beta, delta, alpha, gamma, epsilon, F_t, L_t. All
unmeasured.
- Branch probabilities for B and C. No numbers in the paper.
- P1 to P5. All untested.
- A Lean proof. Needs Mathlib.
- The discrete time choice, the beta and delta naming
choice, and the Lean to do choice. All three need Del to
confirm or change.

## 11. Open items, named rows

| # | Open item | What would close it |
|---|---|---|
| O1 | beta and delta unmeasured | Measure defence to resistance and resistance to defence recruitment |
| O2 | alpha, gamma, epsilon, F_t, L_t unmeasured | Measure fear, learning, and their recruitment and damping effects |
| O3 | mu_r and mu_d unmeasured | Measure learning as state dependent damping, check beta times delta less than mu_r times mu_d |
| O4 | Branch probabilities for B and C have no numbers | Del states grades as numbers in advance, or states they stay qualitative |
| O5 | Lean proof needs Mathlib | Install Mathlib, 1 to 2 GB, then prove the eigenvalue identities in Lean |
| O6 | Top rung absorbing, no pull back mechanism | State what, if anything, pulls r_t down from 4, or state it is absorbing |
| O7 | P4 counting rule unstated | State in advance how "majority of mainstream accounts" is counted |
| O8 | P1 deadline and P3 deadline depend on paper date | Del confirms deadlines are late 2031 and late 2046 from 2026-11-28 |
| O9 | Two fronts are not disjoint populations | State how individuals in both fronts are counted, or state levels are aggregates only |
| O10 | No base rate for technological backlash | A comparison class of past technology conflicts, so "this conflict is different" can be tested |
| O11 | Discrete time unconfirmed | Del confirms discrete steps or changes to continuous time |
| O12 | Beta and delta naming unconfirmed | Del confirms beta and delta, or changes to gamma and epsilon with a rename of the input coefficients |

## 12. Falsifiers, corrected

From the paper, section 7, restated with the E4 and E5
fixes applied:

1. No fronts: AI saturates daily life for twenty years and
produces no organized physical resistance and no defence
movement. The two fronts do not exist and the theory is
wrong.
2. Defence only corporate: attacks on AI occur but the
defence is only ever corporate and governmental, never users
and never grassroots. The second front claim is wrong.
3. The stop passes and sticks: a major nation passes a
clean stop and local models actually disappear from
ordinary reach. The ladder and the piracy claim are wrong.
This is P3 failing, and it removes Branches B and C.
4. Resistance stays argumentative: resistance remains purely
argumentative everywhere, essays and votes and nothing
physical, for the whole twenty to forty year window. The
escalation claim is wrong.
5. No branch event: by 2045, none of the listed branch
events has occurred. P5 fails.
6. For the loop, damped form: beta times delta less than
mu_r times mu_d, sustained, with no escalation, while fear
is sustained. That would show learning pulls harder than
the loop pushes.
7. For the loop, sign form: sustained public defence with
measurably decreasing resistance, that is beta less than or
equal to 0, meaning defence does not recruit resistance.
The old wording, a negative product falsifies instability,
is deleted. A negative product does not falsify instability,
it only changes its kind.

## 13. References, to complete

Del's paper, as published, contains references but no
complete bibliography check was done here. Items named in
the paper text, to verify before any deposit:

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
- symkit math eigenvals [[1,beta],[delta,1]]: 1 minus
sqrt(beta times delta), 1 plus sqrt(beta times delta)
- symkit math eigenvals [[1,2],[3,1]]: 1 minus sqrt(6),
1 plus sqrt(6)
- pycodemath math_eval eig [[1,2],[3,1]]: 1 minus sqrt(6),
1 plus sqrt(6). Two tools agree.
- symkit math eigenvals [[1,-2],[3,1]]: 1 minus sqrt(6)
times i, 1 plus sqrt(6) times i
- pycodemath math_eval eig [[1,-2],[3,1]]: 1 minus sqrt(6)
times i, 1 plus sqrt(6) times i. Two tools agree.
- symkit math eigenvals [[1,2],[0,1]]: 1, single value
returned. pycodemath math_eval eig [[1,2],[0,1]]: 1, 1.
- symkit math simplify Matrix([[1,2],[0,1]])**3:
Matrix([[1, 6], [0, 1]]). Matrix([[1,2],[0,1]])**5:
Matrix([[1, 10], [0, 1]]). So J to the n = [[1, 2n],
[0, 1]].
- symkit math eigenvals [[1-mu_r,beta],[delta,1-mu_d]]:
1 minus (mu_r + mu_d) / 2 plus/minus sqrt(((mu_r - mu_d)
/ 2) squared + beta times delta)
- symkit math eigenvals [[0.7,0.2],[0.2,0.7]]: 0.5, 0.9,
stable. [[0.9,0.25],[0.2,0.9]]: 0.676393202250021,
1.12360679774998, unstable.
- pycodemath math_eval evalf 1+sqrt(6) 15:
3.44948974278318, rigorous interval certificate.
evalf 1-sqrt(6) 15: -1.44948974278318, rigorous interval
certificate. evalf sqrt(7) 15: 2.64575131106459, rigorous
interval certificate. evalf 0.9+sqrt(0.05) 15:
1.12360679774998, rigorous interval certificate.
- pycodemath math_eval 0.3*0.3-0.04: 0.05. That is
det(J_damped - I) for mu 0.3, 0.3, product 0.04.
- pycodemath math_verify (1+sqrt(6))*(1-sqrt(6)) == -5:
VERIFIED symbolic, certificate digest
sha256:30235491d195471e67b0022ca577decd26d33e4cb48432e31bc8d59c4557e742.
- pycodemath math_verify abs(1+sqrt(6)*I) == sqrt(7):
VERIFIED symbolic.
- pycodemath math_eval 1/100: 0.01. Branch A full ladder
grade.
- pycodemath math_eval 2026+5: 2031. 2026+20: 2046.
Deadlines for P1 and P3 from paper date 2026-11-28.
- symkit math det [[1,2],[3,1]]: -5.
- science linalg_matrix eigen on [[1,2],[3,1]] failed:
"Object of type complex is not JSON serializable". Tool
bug, not a math disagreement. SymKit and pycodemath agree.
- jacobian math.run matrix.determinant.compute failed on
payload shape: "Input should be an object" for the matrix
argument. The determinant was already checked by SymKit,
-5, so no result was lost. The Jacobian call shape is an
open tooling item, not a math disagreement.
- lean lean_run_code example (2 : Int) * 3 = 6 := rfl:
success true, no diagnostics. example (4 : Nat) + 1 = 5
:= rfl: success true, no diagnostics. Calculator checks
only.
- Section 5 figures quoted from the paper, not rechecked
here: 833 groups, 49 states, roughly 130 billion dollars.

Tools NOT used: scicomp-neural, molecular analyze_temperature
and compute_rdf, MCP Scientific Calculator in the gateway.
