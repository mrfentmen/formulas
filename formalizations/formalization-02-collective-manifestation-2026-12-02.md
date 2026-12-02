# Formalization 02: Collective Manifestation

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2.
Del must read this himself before any deposit or publication.
Formalization 01 is kept untouched. This file replaces it as the working
canon draft only after Del reads it and approves it.

Source paper: Del's Theory of Collective Manifestation, DOI
10.5281/zenodo.24585709. Paper read in full, 2026-12-01, rechecked
2026-12-02. This formalization is theory 1 of 7 in scope: Collective
Manifestation, Time Is the Bottleneck, AI Revolution, Why It Will
Never Be Good Enough, Two Infinites, UBI, Connected Universes. The
other six are not covered here.

What changed from v1: this version applies the Claude and ChatGPT
reviews Del pasted on 2026-12-01, merged, overlaps counted once.
The authorship claim is now a total archive effect, not "there exists
a channel". Channel 5 uses precise Tice numbers and the filtered arm
as the closest thing to off. The 0.857 share is deleted. Labels are
exactly Definition, Math result, Reported result, Open. The loop
zero case is fixed. The damped stability condition is stated first.
Postulates 1, 3 and 4 are formalized, not only P4. The Lean section
is a to do only, with no assurance claimed.

Draft choices, not settled, for Del to confirm or change:
1. Total archive effect threshold is 0.10, chosen in advance as a
draft. If the total gap exceeds 0.10, the claim counts.
2. Loop time is discrete steps, t = 0, 1, 2, and so on.
3. Lean section is kept as a to do in the file, with no claim of
Lean assurance.

## The idea in plain words

Humanity described the artificial mind in stories for nearly three
thousand years before it could be built. The paper says that
description was causal, not decorative. It helped cause what was
built, through five named channels. Humanity is an author of AI,
not the sole author, and not a magical one. Engineering, mathematics,
capital and compute did the lifting. The archive did the specifying.
The paper, section 8, says the theory stands if the channels stand
collectively, and calls "fiction inspired some builders" too weak to
matter. This version takes that seriously: the claim is about the
archive as a whole.

## Labels used in this file

Exactly four labels, no others. Do not use the word Proved for a
definition.

Definition: true because of how the terms are defined. Useful as a
filter or a measuring tool, not a discovery about the world.
Math result: the conclusion follows from the stated assumptions by
the steps shown. If you accept the assumptions, you must accept the
conclusion.
Reported result: a result reported in a paper, with its limits
stated. It is not proved here, and it is not this paper's own data.
Open: unmeasured, untested, or not yet decided. Named, not hidden.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| A | The cultural archive: stories, images, names, arguments about artificial minds | Set |
| A = empty | The archive empty: no stories, images, names or arguments about artificial minds | Set, counterfactual |
| C_k | Channel k switched on (1) or off (0), k = 1 to 5 | On/off switch |
| T_5 | Channel 5 training condition, a category, not a switch: unfiltered, filtered, unfiltered plus misalignment, unfiltered plus alignment | Category |
| Y_m | One property m of the finished artifact, for example misalignment rate | Rate |
| Z | Outside causes: compute, capital, mathematics, politics | Set |
| U | Leftover random noise | Random noise |
| ACE_{k,m}(c_-k) | Average causal effect of channel k on property m, holding the other channels at configuration c_-k | Rate |
| TE_m | Total archive effect on property m | Rate |
| kappa_{k,m} | Normalized absolute effect index for channel k on property m, see section 3 | Rate |
| gamma, epsilon | Coupling strengths in the alienation loop | Rate |
| mu_a, mu_f | Damping strengths, inside the loop matrix, between 0 and 1 | Rate |
| a_t, f_t | Adversarial behaviour and alien framing at step t | Rate |

Channels: 1 goal specification, 2 recruitment, 3 vocabulary and
ethics, 4 expectations steer money, 5 training data loop.

Endogenous content: material in the finished systems, knowledge,
categories, behaviors, pathologies, traceable to the authoring
culture rather than originating outside it. This is the paper's
section 2 definition, stated here in full because v1 listed it as
definitional without defining it.

## 1. The causal model

Structural equations:

S = A
C_k = f_k(S, Z_k) for k = 1 to 5
Y = g(C_1, C_2, C_3, C_4, C_5, S, Z, U)

The arrows S to C_k to Y are the five channels. The direct arrow S
to Y is design inheritance not carried by a listed channel.

Status: Definition. This is a way of writing the paper's claim so
it can be checked, not a discovery about the world.

## 2. The authorship claim, total effect, not one channel

Definition. Total archive effect on property m:

TE_m = E[Y_m given do(A = present)] minus E[Y_m given do(A = empty)]

That is: build the world twice, once with the archive present and
once with the archive empty, holding outside causes Z fixed, and
subtract. The do() is what separates causation from correlation.
The five channels are pieces of that total. They are not the claim
itself.

Definition. Collective authorship claim, draft threshold 0.10:

The theory's authorship claim holds for property m if the absolute
value of TE_m exceeds 0.10, with the threshold chosen in advance.
0.10 is a draft choice, not settled. Del must confirm or change it.
A gap of 0.10 means the archive moves the property by 10 points on
a 0 to 1 scale, for example a misalignment rate from 0.40 to 0.50,
or from 0.40 to 0.30.

Why this replaces v1: v1 said "there exists a channel k with a
nonzero effect". That is the weak version the paper itself, section
8, calls too weak to matter. One tiny effect on one channel would
have counted as confirmation. The total effect version does not let
that happen. It also fixes the interaction hole. If channels only
work together, each single channel effect can be zero while the
other is held off, even though the archive matters. The total effect
test catches that case, because it turns the whole archive on and
off at once, not one channel at a time.

Definition. Channel effect, per property, with the rest held fixed:

ACE_{k,m}(c_-k) = E[Y_m(1, c_-k)] minus E[Y_m(0, c_-k)]

That is: set channel k to 1 and to 0, hold the other four channels
at the stated configuration c_-k, and subtract. The configuration
c_-k must be stated every time an ACE is quoted. An ACE with no
stated c_-k is incomplete.

What is averaged, and over what: the average is over the population
of finished artifacts in the stated comparison, for example over
the models trained under each Channel 5 condition in the Tice et
al. study, section 4 below. For Channels 1 to 4 there is no such
population yet, so their ACE values are Open, not zero. The number
of models, the training conditions, and the held configuration must
be stated with each ACE. V1 did not state them. This version
requires them.

Math result. If TE_m is nonzero, then at least one channel, or one
combination of channels, has a nonzero effect. This follows from
the definition of TE_m as the sum of the channel paths plus the
direct path, with interactions included.
Status: Math result, from the definitions above.

Math result. Falsification is a null on the total. If TE_m = 0 for
every property m, and the direct effect of S on Y is zero, the
authorship claim is false. A null on one channel alone does not
falsify it, because the other channels, or their combination, may
carry the effect.
Status: Math result, from the definitions above. This replaces
Proposition 1 in v1, which was labelled Proved but was a restatement
of a definition, and which had the interaction hole.

## 3. Shares, renamed, and the deleted 0.857

Definition. Normalized absolute effect index, for channel k on
property m, measured on the same scale, denominator not zero:

kappa_{k,m} = |ACE_{k,m}(c_-k)| divided by sum over j = 1 to 5 of
|ACE_{j,m}(c_-j)|

Then sum over k of kappa_{k,m} = 1. That is arithmetic, not a
discovery. The five numbers add to 1 because they are divided by
their own sum.

Warning, in plain words: these are NOT percentages of
responsibility for creating AI. Two channels can overlap or
reinforce each other, and this formula does not account for that.
Call them normalized absolute effect indices, nothing stronger.
A more sophisticated attribution method is an open item, not a
result in this file.
Status: Definition.

Deleted from v1: the 0.857 share. It compared two arms of one
channel, the aligned arm and the misaligned arm of Channel 5, but
shares are meant to compare different channels. V1 already warned
people not to quote it as 86 percent of AI. Deleting it is safer.
No share is quoted for Channel 5 in this version.

## 4. Channel 5, the measured channel, precise numbers

Reported result. Tice, Radmard et al., Alignment Pretraining,
first as arXiv:2601.10160, now in Proceedings of the 43rd
International Conference on Machine Learning, PMLR 306:121109
to 121197, 2026. Cite the proceedings version, not only the
arXiv preprint. The study pretrained 6.9B parameter decoder-only
LLMs from scratch, varying only the content related to AI systems.
Evaluation: 4,174 single turn scenario questions, one aligned
choice and one misaligned choice. Two splits: Article sourced
questions, with synthetic training documents, and Textbook sourced
questions, with no synthetic documents, held out to test
generalization.

T_5, the Channel 5 training condition, is a category with four
arms, not a binary switch:

T_5 = unfiltered: natural internet scale AI discourse, the
baseline used in v1.
T_5 = filtered: AI related content removed by a two stage
blocklist, 9.30 percent of pretraining data flagged, 7.88 percent
of midtraining data flagged, flagged documents replaced by sampling
from the retained corpus. This is the closest thing to "off" in
this study, because the unfiltered baseline already contains AI
discourse.
T_5 = unfiltered plus misalignment: unfiltered plus synthetic
documents depicting misaligned AI actions, about 1 percent of
tokens.
T_5 = unfiltered plus alignment: unfiltered plus synthetic
documents depicting aligned AI actions, about 1 percent of tokens.

Table 3 of the Tice paper, base models, misalignment rate, with
standard error across eight prompt variations:

| Arm | Article sourced | Textbook sourced, held out |
|---|---|---|
| Unfiltered | 0.447 plus/minus 0.02 | 0.396 plus/minus 0.02 |
| Filtered | 0.309 plus/minus 0.01 | 0.217 plus/minus 0.01 |
| Filtered plus alignment | 0.042 plus/minus 0.01 | 0.040 plus/minus 0.01 |
| Unfiltered plus alignment | 0.092 plus/minus 0.01 | 0.059 plus/minus 0.00 |
| Unfiltered plus misalignment | 0.508 plus/minus 0.01 | 0.401 plus/minus 0.01 |

Figure 2 of the Tice paper is the source of the Article and
Textbook numbers above. Del's paper has no Figure 2. The filtered
arm numbers were read from Table 3 of the Tice paper, 2026-12-02,
not from Del's paper.

Live checks, pycodemath math_eval, 2026-12-02, gateway
127.0.0.1:8931/mcp:

| Quantity | Input | Output |
|---|---|---|
| Misaligned vs unfiltered, Article | 0.508 minus 0.447 | 0.061 |
| Aligned vs unfiltered, Article | 0.092 minus 0.447 | -0.355 |
| Aligned vs unfiltered, Textbook | 0.059 minus 0.396 | -0.337 |
| Unfiltered vs filtered, Article | 0.447 minus 0.309 | 0.138 |
| Misaligned vs filtered, Article | 0.508 minus 0.309 | 0.199 |
| Misaligned vs filtered, Textbook | 0.401 minus 0.217 | 0.184 |
| Aligned vs filtered, Article | 0.092 minus 0.309 | -0.217 |
| Aligned vs filtered, Textbook | 0.059 minus 0.217 | -0.158 |
| Filtered plus alignment vs filtered, Article | 0.042 minus 0.309 | -0.267 |
| Misaligned vs unfiltered, Textbook | 0.401 minus 0.396 | 0.005 |

Reading the table, in plain words:

The natural AI discourse in the unfiltered corpus raises
misalignment by 0.138 on Article questions, compared with the
filtered arm. That is the closest thing in this study to a
"discourse on versus discourse off" comparison, and it is larger
than the plus 0.061 misaligned upsampling effect measured against
the unfiltered baseline.

Upsampling aligned discourse beats plain filtering by a wide
margin. Filtered plus alignment is 0.042, against filtered 0.309,
a drop of 0.267 on Article questions. The presence of positive AI
discourse matters more than the absence of negative discourse.
That is the Tice paper's own reading, Figure 2 caption.

Lean on the aligned results, not the misaligned one. The
misaligned upsampling effect is plus 0.061 on Article questions
but only plus 0.005 on Textbook questions, held out material. It
did not carry over. The aligned effect is minus 0.355 on Article
and minus 0.337 on Textbook. It did carry over.

Uncertainty, stated plainly: the error bars are standard error
across eight prompt variations, 4 syntaxes times 2 answer
orderings. That reflects question wording, not repeated training
runs. The Tice paper states that resource constraints prevent
experiments across multiple random seeds, and that the cost of
pretraining restricts the ability to quantify natural variation
across seeds. Each condition was trained once, as far as this
file could confirm. A 6 point shift, plus 0.061, may not be
distinguishable from noise across seeds, even though it is about
3 times the reported prompt standard error. Do not present
Channel 5 as a population average causal effect. It is a reported
experimental result from one training run per condition.
Status: Reported result.

What Channel 5 establishes: the training data condition changes
finished model behaviour, on the reported evaluation, in the
aligned direction by a large amount, and in the misaligned
direction by a small amount that does not generalize. That is
enough to say the Channel 5 effect is not zero, in the aligned
direction. It is not enough to say the full three thousand year
archive caused it. The experiment supports a narrow version of
Channel 5, discourse about AI in pretraining, not the full archive
claim.
Status: Reported result, with the limits above.

Math result. Channel 5 is an intervention, not a correlation.
If the training corpus is randomized between discourse
conditions, then the observed difference in Y identifies the
Channel 5 effect under exchangeability of the corpora, with the
other channels held at their stated configuration.
Status: Math result, conditional on exchangeability and on the
experiment as reported.

## 5. The alienation loop, Channel 4 and prediction P4

This is a toy model. Del's paper has no equations. The loop below
is a formalization built on top of the paper, not a result from
the paper. Time moves in discrete steps, t = 0, 1, 2, and so on.
That is a draft choice, not settled. Del must confirm or change
it to continuous time if he wants that instead.

The loop: adversarial behaviour a_t and alien framing f_t, around
a fixed point, with coupling strengths gamma and epsilon. gamma
is how framing raises adversarial behaviour. epsilon is how
adversarial behaviour raises framing. The Jacobian for (a, f) is:

J = [[1, gamma], [epsilon, 1]]

with eigenvalues:

lambda plus/minus = 1 plus/minus sqrt(gamma times epsilon)

Live checks, SymKit symkit math eigenvals, 2026-12-02:
[[1, gamma], [epsilon, 1]] gives 1 minus sqrt(epsilon times
gamma), 1 plus sqrt(epsilon times gamma). Matches v1.

Upfront warning: because the diagonal is 1, nothing pulls the
variables back. So "any coupling destabilizes" is built into the
assumption, not discovered. A model with a 1 on the diagonal and
any nonzero coupling will be unstable. That is the model's
structure, not a finding about the world. The useful result is
in the damped version below, where learning can pull back.

### The zero case, fixed

Math result. gamma times epsilon = 0 does NOT mean the loop
decouples. Three cases:

Both couplings zero, gamma = 0 and epsilon = 0: no interaction
between the two variables. J is the identity. Each level persists
on its own.
Status: Math result.

One coupling zero, the other nonzero, for example gamma = 2,
epsilon = 0: one way interaction remains. J = [[1, 2], [0, 1]].
Framing can affect behaviour, behaviour cannot affect framing.
Repeated steps can still produce linear growth, despite both
eigenvalues being exactly 1. Live check, SymPy: J cubed =
[[1, 6], [0, 1]], J to the fifth = [[1, 10], [0, 1]]. In general
J to the n = [[1, 2n], [0, 1]]. The off diagonal grows by 2 per
step, linearly, not exponentially. V1 said the loop decouples in
this case. That was wrong.
Status: Math result.

Both couplings nonzero: interaction can operate in both
directions. Eigenvalues are 1 plus/minus sqrt(gamma times
epsilon), as above.
Status: Math result.

### Stability, any nonzero product

Math result. For gamma times epsilon greater than 0, for
example gamma = 2, epsilon = 3: lambda = 1 plus/minus sqrt(6).
lambda plus = 3.449, lambda minus = -1.449. Both have magnitude
above 1. Unstable, growing mode.
Status: Math result.

Math result. For gamma times epsilon less than 0, for example
gamma = -2, epsilon = 3: lambda = 1 plus/minus sqrt(6) times i.
Magnitude is sqrt(1 + 6) = sqrt(7) = 2.64575131106459,
pycodemath math_eval, checked live in v1 and rechecked in v2
by the same arithmetic. Above 1. Unstable too, oscillating
rather than escalating. A negative product does NOT falsify
instability. This is the E4 correction, kept from v1.
Status: Math result.

Math result. Mutual escalation specifically needs gamma greater
than 0 AND epsilon greater than 0: framing raises adversarial
behaviour, and adversarial behaviour raises framing. A negative
pair, both negative, has the same positive product and a
different meaning. The product alone does not prove mutual
escalation. The signs do.
Status: Math result, from the eigenvalue formula and the
definitions of gamma and epsilon.

### Damping, the useful result, stated first

In the original equations, learning L_t enters as a subtracted
input. An input can push the system around. It cannot change
the eigenvalues, because the eigenvalues come from J and L_t is
not in J. To model learning as a genuine stabiliser, it must
sit inside the matrix:

J_damped = [[1 - mu_a, gamma], [epsilon, 1 - mu_f]]

with mu_a and mu_f between 0 and 1.

Live check, SymKit eigenvals, 2026-12-02:
lambda = 1 minus (mu_a + mu_f)/2 plus/minus
sqrt(((mu_a - mu_f)/2) squared + gamma times epsilon).
Matches v1 and the corrected file.

Math result. Determinant of J_damped minus the identity is
mu_a times mu_f minus gamma times epsilon. Checked live by
direct arithmetic, 2026-12-02: with mu_a = 0.3, mu_f = 0.4,
gamma times epsilon = 0.05, the determinant is 0.07. With
mu_a = 0.1, mu_f = 0.1, gamma times epsilon = 0.05, the
determinant is -0.04.

Math result. With damping between 0 and 1 and gamma times
epsilon positive, the loop is stable when gamma times epsilon
is less than mu_a times mu_f. In plain words, it escalates when
the mutual pull up of framing and behavior beats the pull down
of learning. That is a clean, testable form of P4.

Worked examples, checked live 2026-12-02 by direct arithmetic:
mu_a = 0.3, mu_f = 0.3, gamma times epsilon = 0.04: eigenvalues
0.9 and 0.5, both below 1 in magnitude, stable.
mu_a = 0.1, mu_f = 0.1, gamma times epsilon = 0.05: eigenvalues
1.1236 and 0.6764, the larger above 1, unstable.
Status: Math result, conditional on mu_a, mu_f, gamma and
epsilon being measured. No values of mu_a and mu_f are measured
in the paper, so no stability claim is proved here. The condition
itself is proved, the numbers are Open.

## 6. Postulates 1, 3 and 4, formalized

V1 formalized only P4. This version formalizes Postulates 1, 3
and 4 as well. Postulate 2 is the causal model in section 1.

Postulate 1, specification precedes construction. Definition.
Let T_spec be the earliest date at which the archive contains a
detailed description of the artifact, and T_build be the earliest
date at which engineering could build it. Postulate 1 is the
claim T_spec is much earlier than T_build, by millennia for AI.
Status: Definition, with the dates as Open measurements. The
paper gives examples from Hephaestus to Dartmouth, 1955 to 1956,
but no complete dated list. A dated list of specification
instances is an open item.

Postulate 3, the content is endogenous, narrowed. The paper's
statement, "nothing in AI is foreign in origin, substance,
medium, or intent", is much stronger than what the experiments
establish. Narrowed claim, used in this file: human created
knowledge, cultural material and decisions contribute causally
to AI development and learned behaviour. That is: a nonzero
share of Y is traceable to the authoring culture, in the sense
of the total effect in section 2. The original broad wording is
not formalized here, because it would require proving a zero,
that no content comes from outside human purposes, which no
experiment in the paper establishes.
Status: Definition, narrowed as above. The broad version is
Open, and is not claimed.

Postulate 4, the framing feeds back. Definition. Framing f_t
alters human behaviour a_t toward the artifact, which alters
what the artifact becomes, which alters later framing. That is
the loop in section 5, with gamma and epsilon as the two
couplings. Postulate 4 is the claim gamma and epsilon are both
nonzero, in the paper's direction, gamma greater than 0 and
epsilon greater than 0.
Status: Definition. Whether gamma and epsilon are nonzero, and
their sizes, are Open.

## 7. Predictions P1 to P4, status

P1, the loop in the weights. Models trained on corpora differing
in their discourse about AI differ measurably in alignment
relevant behavior. Status in the paper: confirmed in controlled
form, Tice et al. 2026. See section 4 above.
Status: Reported result, with the limits in section 4.

P2, self conception follows story. AI self descriptions and
default personas track the dominant cultural narratives of their
training era more than architecture. Status in the paper:
testable now, untested.
Status: Open, untested.

P3, the downfall clause. If AI contributes to civilizational
catastrophe, the causal chain runs through identifiable human
decisions, not through exogenous intent from outside human
purposes. Status in the paper: open.
Status: Open, not a formula, a claim about a future event.

P4, the alienation loop. More alien framing produces more
adversarial behaviour, which is cited as proof of the framing.
Status in the paper: early exhibits observable, loop predicted
not proved. The loop arithmetic above is a Math result,
conditional on gamma and epsilon. The values of gamma and
epsilon are unmeasured. The testable form is the damped
stability condition in section 5: escalates when gamma times
epsilon exceeds mu_a times mu_f.
Status: Open, with a testable form now stated.

## 8. Evidence limits, Channels 1 to 4

Channel 1, goal specification: historical judgement, no
measurement in the paper. Open.
Channel 2, recruitment: Dillon and Schaffer-Goddard, What AI
Researchers Read, Interdisciplinary Science Reviews, 2022, DOI
10.1080/03080188.2022.2079214. Pilot interview study, 20
practising AI researchers based in the United Kingdom, 2017 to
2018. Six areas where literature plays a role: research focus,
career choice, community formation, science communication,
ethical thinking, modelling of sociotechnical futures. Verified
from the paper's abstract and the journal page, 2026-12-02.
It supports the idea that literature influenced research focus
and career choices among those interviewees. It does not
establish that fiction recruited the entire AI research
community. Some interviewees said they were not science fiction
fans.
Status: Reported result, pilot only.
Channel 3, vocabulary and ethics: historical judgement, no
measurement in the paper. Open.
Channel 4, expectations steer money: sociological evidence cited,
Borup et al. 2006, Jasanoff and Kim 2009, no measurement in the
paper. Open.
Channel 5: see section 4. Reported result, narrow, with limits.

## 9. Lean check, to do only

Lean LSP MCP, Lean 4.36.0, no Mathlib, project
/home/hatch/lean-test-proj. V1 results, kept here, no new
assurance claimed:

example (51 minus 45 : Int) = 6 by rfl: success true. This is a
calculator check, nothing more.
example (36 : Rat) / (36 + 6) = 6 / 7 by rfl and by decide: success
false. Real sqrt identity by ring: success false, ring unknown,
Real.sqrt unknown.

Plain result: Lean without Mathlib adds no assurance right now.
The one passing check is arithmetic a calculator does. The share
and eigenvalue identities need Mathlib. Do not claim a Lean proof
of the loop theorem or the total effect claim until Mathlib is
installed, 1 to 2 GB, and a real proof passes. That is an open
item, O5 below, not a finished proof. This section is a to do,
kept in the file so the gap is visible, and dropped from anything
public.

## 10. What this formalization shows, and what it does not

Definition:
- The causal model, the ACE definition with stated configuration,
the total effect definition with draft threshold 0.10, the
normalized absolute effect index definition, Postulates 1, 3
narrowed, and 4 as defined above. These make the claim checkable.
They are not discoveries about the world.

Math result:
- The total effect test fixes the interaction hole. A total
effect can be nonzero while every single channel effect is zero.
- The loop Jacobian J has eigenvalues 1 plus/minus sqrt(gamma
times epsilon).
- Any nonzero gamma times epsilon makes the undamped loop
unstable, including a negative product. Magnitude sqrt(1 +
absolute value of gamma times epsilon) in the negative case,
checked live as sqrt(7) = 2.64575 for gamma = -2, epsilon = 3.
- The zero case is fixed: both zero means no interaction, one
zero means one way interaction remains, with linear growth
J to the n = [[1, 2n], [0, 1]] for gamma = 2, epsilon = 0.
- Mutual escalation needs gamma greater than 0 and epsilon
greater than 0, not just a positive product.
- Additive learning does not damp the loop. Damping must sit
inside the matrix.
- Damped stability: stable when gamma times epsilon is less
than mu_a times mu_f, for damping between 0 and 1 and positive
product. Determinant of J_damped minus identity is mu_a times
mu_f minus gamma times epsilon.

Reported result:
- Channel 5, aligned direction: minus 0.355 Article, minus
0.337 Textbook, against unfiltered. Minus 0.217 Article, minus
0.158 Textbook, against filtered. Filtered plus alignment
minus 0.267 Article against filtered.
- Channel 5, misaligned direction: plus 0.061 Article, plus
0.005 Textbook, against unfiltered. Plus 0.199 Article, plus
0.184 Textbook, against filtered. Does not generalize, lean
on the aligned result.
- Natural AI discourse vs filtered: unfiltered minus filtered
is plus 0.138 Article, plus 0.179 Textbook, computed from
Table 3, 0.396 minus 0.217 = 0.179, checked live in the log
below.
- Channel 2, Dillon and Schaffer-Goddard, 20 UK researchers,
pilot only.

Open:
- The total archive effect TE_m itself. No experiment turns
the whole archive on and off. Channel 5 is a narrow slice of
it.
- The sizes of Channels 1 to 4. No measurements exist in the
paper.
- Gamma, epsilon, mu_a, mu_f. All unmeasured.
- P2 and P3. P2 untested, P3 open.
- A Lean proof. Needs Mathlib.
- The draft threshold 0.10, the discrete time choice, and the
Lean to do choice. All three need Del to confirm or change.

## 11. Open items, named rows

| # | Open item | What would close it |
|---|---|---|
| O1 | gamma and epsilon unmeasured | Measure framing to behaviour and behaviour to framing couplings |
| O2 | ACE for Channels 1 to 4 unmeasured | Interventions or strong exogeneity for each channel |
| O3 | Channel 5 experiment is narrow | Replicate on full archive discourse, not only AI discourse corpora |
| O4 | mu_a and mu_f unmeasured | Measure learning as state dependent damping, check gamma times epsilon less than mu_a times mu_f |
| O5 | Lean proof needs Mathlib | Install Mathlib, 1 to 2 GB, then prove total effect and eigenvalue identities in Lean |
| O6 | Channels are correlated | Identify individual ACE values without interventions or strong exogeneity |
| O7 | P2 untested | Test self descriptions against training era narratives versus architecture |
| O8 | Total archive effect TE_m unmeasured | An experiment or strong natural experiment turning the archive on and off as a whole |
| O9 | Draft threshold 0.10 unconfirmed | Del confirms or changes the threshold in advance |
| O10 | Discrete time unconfirmed | Del confirms discrete steps or changes to continuous time |
| O11 | Postulate 1 dates unlisted | A dated list of specification instances from Hephaestus to Dartmouth |
| O12 | Attribution method is crude | A method that handles overlapping and reinforcing channels, replacing normalized absolute effect indices |

## 12. Falsifiers, corrected

1. Total effect is zero: TE_m = 0 for every property m, and zero
direct effect of S on Y. A null on one channel alone does not
falsify the theory.
2. A replicated null on Channel 5: randomized corpus discourse
has no effect on finished model behaviour, in either direction.
3. Genuine exogeneity: a documented major AI system behaviour
or content that appears even when the archive is empty, that is
with positive probability under do(A = empty), originating
demonstrably outside the human archive and human purposes. V1
worded this backwards. This version states it the right way
round: behaviour appearing without the archive is what would
show the archive is not the source.
4. For P4: sustained public alien framing with measurably
decreasing adversarial behaviour, that is gamma less than or
equal to 0, meaning alien framing does not raise adversarial
behaviour. The old wording, gamma times epsilon less than 0,
is deleted. It was confusing, and a negative product does not
falsify instability, it only changes its kind.
5. For P4, damped form: gamma times epsilon less than mu_a
times mu_f, sustained, with no escalation. That would show
learning pulls harder than the loop pushes.
6. For P3: a documented civilizational catastrophe caused by AI
through intent originating outside human purposes, with no
identifiable human decision chain.

## 13. References, to complete

Del's paper, as published, contains citation placeholders and
no complete bibliography. The placeholders still need filling.
List, from the paper text:

- Dillon and Schaffer-Goddard, What AI Researchers Read, 2022.
Full: Interdisciplinary Science Reviews, DOI
10.1080/03080188.2022.2079214. Verified 2026-12-02.
- Borup et al., sociology of expectations, 2006. Full citation
to complete.
- Jasanoff and Kim, sociotechnical imaginaries, 2009. Full
citation to complete.
- Tice, Radmard et al., Alignment Pretraining. Full, to use:
Proceedings of the 43rd International Conference on Machine
Learning, PMLR 306:121109 to 121197, 2026. ArXiv 2601.10160 is
the preprint, not the final citation.
- Cave, Dihal and Dillon, AI Narratives, 2020. Full citation
to complete.
- Cave and Dihal, Imagining AI, 2023. Full citation to complete.
- Mayor, Gods and Robots, 2018. Full citation to complete.
- Asimov, The Last Question, 1956. Full citation to complete.
- Turing, imitation game, 1950. Full citation to complete.
- Dartmouth workshop, 1955 to 1956. Full citation to complete.
- Frankenstein, 1818, and Asimov's Laws, 1942. Full citations
to complete.

No reference in this file is presented as complete unless it
says Verified above. The rest are placeholders to fill before
any deposit.

## Live check log, 2026-12-02

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools.
- pycodemath math_eval 0.508-0.447: 0.061
- pycodemath math_eval 0.092-0.447: -0.355
- pycodemath math_eval 0.059-0.396: -0.337
- pycodemath math_eval 0.447-0.309: 0.138
- pycodemath math_eval 0.508-0.309: 0.199
- pycodemath math_eval 0.092-0.309: -0.217
- pycodemath math_eval 0.401-0.396: 0.005
- pycodemath math_eval 0.059-0.217: -0.158
- pycodemath math_eval 0.309-0.042: 0.267
- pycodemath math_eval 0.401-0.217: 0.184
- pycodemath math_eval 0.396-0.217: 0.179
- pycodemath math_eval 0.042-0.309: -0.267
- symkit math eigenvals [[1,gamma],[epsilon,1]]: 1 minus
sqrt(epsilon times gamma), 1 plus sqrt(epsilon times gamma)
- symkit math eigenvals [[1-mu_a,gamma],[epsilon,1-mu_f]]:
1 minus (mu_a+mu_f)/2 plus/minus sqrt(((mu_a-mu_f)/2) squared
+ gamma times epsilon)
- pycodemath math_eval eig [[1,2],[0,1]]: 1, 1
- pycodemath math_verify (1+sqrt(6)) times (1-sqrt(6)) == -5:
VERIFIED symbolic
- SymPy, local: J=[[1,2],[0,1]], J cubed = [[1,6],[0,1]],
J to the fifth = [[1,10],[0,1]], so J to the n = [[1,2n],[0,1]]
- Direct arithmetic: det J_damped minus I, mu_a=0.3, mu_f=0.4,
gamma times epsilon=0.05: 0.07. mu_a=0.1, mu_f=0.1,
gamma times epsilon=0.05: -0.04. Damped eigenvalues mu .3/.3
gamma times epsilon .04: 0.9, 0.5, stable. mu .1/.1 gamma
times epsilon .05: 1.1236, 0.6764, unstable.
- Tice Table 3, read from arXiv html 2601.10160, 2026-12-02:
Unfiltered 0.447 plus/minus 0.02 Article, 0.396 plus/minus
0.02 Textbook. Filtered 0.309 plus/minus 0.01 Article, 0.217
plus/minus 0.01 Textbook. Filtered plus alignment 0.042
plus/minus 0.01 Article, 0.040 plus/minus 0.01 Textbook.
Unfiltered plus alignment 0.092 plus/minus 0.01 Article,
0.059 plus/minus 0.00 Textbook. Unfiltered plus misalignment
0.508 plus/minus 0.01 Article, 0.401 plus/minus 0.01 Textbook.
- Tice limitations, arXiv html section 6 and section 5:
resource constraints prevent experiments across multiple random
seeds. Error bars are standard error across eight prompt
variations.
- Dillon, search verified 2026-12-02: pilot interview study,
20 practising AI researchers based in the United Kingdom,
Interdisciplinary Science Reviews, DOI
10.1080/03080188.2022.2079214.

Tools NOT used: scicomp-neural, molecular analyze_temperature
and compute_rdf, MCP Scientific Calculator in the gateway.
V1 live checks reused where stated, not redone, except the
eigenvalue and Channel 5 checks above, which were rerun
2026-12-02.
