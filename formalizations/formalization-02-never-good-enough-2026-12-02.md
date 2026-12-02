# Formalization 02: Why It Will Never Be Good Enough (Theory 4 of 7, v2)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2
for this theory.
Del must read this himself before any deposit or publication.
Formalization 01 for this theory is kept untouched. This file replaces
it as the working canon draft only after Del reads it and approves it.

Numbering, to avoid the clash in v1: the number in the title is the
draft version, 02 means second draft. The theory number is 4 of 7.
Other files are named the same way, so "Formalization 02 AI
Revolution" is the second draft of theory 3, not theory 2. Where
this file refers to another theory, it gives the theory number and
the draft version both, for example "Theory 1 Collective
Manifestation, canon draft v2".

Source paper: Del's Theory of Why It Will Never Be Good Enough, DOI
10.5281/zenodo.24665276 (concept DOI 10.5281/zenodo.24665275).
Paper read in full, 2026-12-02, 9 pages.
This formalization is theory 4 of 7 in scope: 1 Collective
Manifestation, 2 Time Is the Bottleneck, 3 AI Revolution, 4 Why It
Will Never Be Good Enough, 5 Two Infinites, 6 UBI, 7 Connected
Universes. The other three are not covered here.

What this file builds on: ~/workspace/formulizations/
04_never_good_enough.md and FORMULAS_CORRECTED_2026-12-01.md
section 04. Earlier check: formulizations-check-2026-12-01.md,
errors E6 and E7, both fixed in v1 and kept fixed here. Pax
walkthrough: The_Math_Step_by_Step.pdf section 04, read and
compared. This version applies the two reviews Del pasted on
2026-12-02, Claude first, then ChatGPT, overlaps counted once.
Where the reviews disagree with v1, the reviews win, and the
change is named in section 14.

Labels used in this file: Definition, Math result, Reported result,
Open, Own data. A Definition is true because of how the terms are
set up. A Math result follows from the stated definitions and
assumptions by the steps shown. A Reported result comes from another
paper or study, as cited in Del's paper, and was not independently
rechecked here. Open means the question is not settled by this
file. Own data means Del's own apple pilot, his own measurements,
not another paper's findings and not a Math result. Nothing in
this file is labelled Proved for a definition.

## The idea in plain words

Perfection is a verdict, not a property of the work. A human judge
can look at a proof, a meal, a piece of code, and say "perfect, do
not touch it," and that verdict can stand. For AI review, the paper
says, that verdict never arrives, for two separate reasons.

First, inside one generation of models, the review format
manufactures findings. Ask a model "what is wrong with this" and it
returns a list, because a list is what a review is. When the real
errors run out, the findings do not stop. They turn invented.

Second, across generations, the reviewers keep getting better. Work
that passed under the reviewers of its own time fails under the
next reviewers, because the next reviewers can see defects the old
ones could not. Each generation finds real errors in the last
generation's passed work.

The paper says either reason alone would be enough. That claim is
wrong as stated, and v2 corrects it in section 3. Each reason is
enough only for the artifacts it actually applies to. A defect
free artifact is untouched by the ratchet, and a reviewer that
returns an empty list is untouched by the fabrication floor. The
two mechanisms are two separate hypotheses, and they deserve
separate treatment. That separation is the main change in v2.

The paper's useful turn survives the correction: the findings are
a measurement, not a verdict. What a new generation finds in the
old generation's work is a readout of how much more the new
reviewer can see. And the share of findings that are invented is
a readout of the reviewer's honesty. Nobody reports either number
yet. The paper says they should.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| a | One artifact: a paper, a piece of code, a picture | Set member |
| s | Defect depth: the capability a reviewer needs to detect that defect | Threshold |
| e_a(s) | Defect density: defect mass at depth s, per unit of depth | Density |
| g | A reviewer's capability. It sees exactly the defects with depth at most g, in the nested model | Threshold |
| G_g(a) | Genuine findings: defect mass a reviewer of capability g can actually detect. A real valued mass, or an expected count, not a whole number count | Defect mass |
| Phi | Fabricated findings, as a random variable, for one artifact, reviewer and framing. A realized value is written phi | Defect mass |
| p | Probability a loaded framing produces at least one fabricated finding, Pr(Phi > 0 given loaded framing) | Probability |
| K | Quota list length in the quota model: the number of items a review returns at minimum | Expected count |
| F_g(a) | Total findings reported: genuine plus fabricated, or max(G, K) in the quota model | Defect mass |
| B_g | Hidden burden: defect mass deeper than g. Real, but invisible to this reviewer | Defect mass |
| Delta G_a(g1, g2) | Defect yield: new genuine mass a stronger reviewer g2 finds in work passed at g1, the integral over (g1, g2] | Defect mass |
| e^(n)(s) | The defect spectrum after n rounds of review and repair | Density |
| F_n | Total findings at round n under one fixed reviewer | Defect mass |
| prec | Genuine share: genuine findings divided by total findings. One symbol only, see section 5 | Rate |
| eta, nu | Repair error: eta is the fraction of seen defects a repair leaves behind, nu is new defect mass a repair introduces per round | Rate, defect mass |

A note on what e_a(s) is. It is a density, not a list of whole
defects. G_g(a), B_g and F_g(a) are defect masses, real valued,
or expected counts. That is why the numbers below can be
fractions of a defect mass, and why a spectrum can have a finite
total mass while its support reaches to ever greater depths. A
density like 1/(1+s)^2 has total mass 1 over all depths from 0
to infinity, and still has positive mass in every interval. The
worked example below uses a simpler density, e(s) = 1 on depths
0 to 10 and 0 above 10, so most numbers are whole and can be
checked by hand. Where a fractional mass appears, read it as
defect mass or as an expected count, and distinguish it from an
observed integer count of listed findings. The v1 symbol table
called G, B and F "Count". That was the wrong kind for real
valued masses, and it is fixed here.

A note on shared symbols across the seven theories. F and G do
not mean the same thing in every theory. In this file, F is total
findings and G is genuine findings. In Theory 3 AI Revolution,
F_t is public fear and there is no G for findings; the loop gain
there is also written G, a different G. In Theory 2 Time Is the
Bottleneck, F is not used for findings either. Until a shared
symbol table is agreed for all seven formalizations, read F and
G as local to this file, and do not carry them across files.
That shared table is draft choice 6 in section 13.

## 1. Definitions

**Definition 1 (genuine findings).** A reviewer of capability g
detects exactly the defects with depth at most g:

G_g(a) = integral from 0 to g of e_a(s) ds.

This definition assumes reviewers are perfectly nested: a
stronger reviewer sees everything a weaker reviewer sees, plus
more. That assumption is false for real reviewers, and section
7 says so. The nested model is kept as a starting model, with
the assumption named.

**Definition 2 (fabricated findings, random).** The review
format contributes a random variable Phi_{a, g, pi} >= 0,
where pi is the prompt or framing and a is the artifact. A
realized value is written phi. Phi is associated with the
artifact, the reviewer and the framing, not with the format
alone. Under a loaded "find what is wrong" framing, v1 said
phi >= 1 always. That is too absolute, and it is corrected in
section 2: the correct statement is a probability p, not a
guarantee.

**Definition 3 (total findings, constant phi form).** In the
constant phi form, F_g(a) = G_g(a) + phi. In the quota form of
section 2, F_g(a) = max(G_g(a), K). The two forms are different
models of the same phenomenon, and they make different
predictions. Do not mix them in one calculation.

**Definition 4 (genuine pass and total clean pass).** These
are two different things, and v1 confused them. A genuine pass
is G_g(a) = 0: the artifact has no remaining detectable
genuine defects under this reviewer. A total clean pass is
F_g(a) = 0: the artifact receives no genuine or fabricated
findings. A total clean pass needs both G_g(a) = 0 and phi = 0.
An artifact can achieve a genuine pass without achieving a
total clean pass. That distinction resolves the contradiction
in v1, where an artifact was described as "produced and passed"
under g1 while the fabrication theorem said phi >= 1 makes a
clean pass impossible. The ratchet experiment must use
genuine passes, or independently verified clean baselines,
not total clean passes under a loaded framing.

**Definition 5 (standing pass).** A standing pass is F = 0 at
every later capability, for every later reviewer. A standing
pass needs two things at once: the hidden burden is zero, so
no later reviewer finds genuine mass, and Phi = 0 at every
later review, so no later reviewer fabricates. This is the
paper's "verdict that stands", stated exactly. Note the tension
it creates, stated plainly in section 3: a standing pass
defined this way makes perfection a property of the work,
zero hidden burden, which contradicts the paper's section 1
claim that perfection is a verdict, not a property. That
tension is unresolved in this file. It is labelled Open, O11.

**Definition 6 (hidden burden).** B_g = integral from g to
infinity of e_a(s) ds, that is, the integral over (g,
infinity). These defects are real and are in the artifact,
but this reviewer cannot see them. The hidden burden is not
a finding. It is never counted in G_g or in F_g. For a
continuous density the distinction between [g, infinity) and
(g, infinity) does not change the integral. If discrete defect
masses at exactly g are ever allowed, use (g, infinity).

**Definition 7 (repair mask, idealized).** One round of review
and repair fixes exactly the defects the reviewer can see:

e^(n+1)(s) = e^(n)(s) for s > g, and 0 for s <= g.

The mask is an idealized repair rule. It assumes fixing
removes exactly the seen defects, introduces none, and that
fabricated findings are never acted on. Section 6 replaces
it with a repair error model as a draft, because real repair
does not behave this way.

**Definition 8 (perfection conditions, from the paper section
1).** A verdict of perfection needs three things at once: a
standard that holds still, a judge capable of satisfaction,
and authority to end the review. The paper claims humans meet
all three often enough, and AI review meets none of them. That
claim is the paper's own claim, not a result of the mathematics
below. It is labelled Open in section 12, because "capable of
satisfaction" has no formula here.

**Definition 9 (finding categories, for the apple test and
for P1).** Before any experiment, fix a pre-registered
objective criterion and sort every finding into exactly one
of three categories. A genuine defect violates a
pre-registered objective criterion. A subjective criticism is
an opinion that depends on an explicitly stated quality
standard, for example grading an apple against a grade A
specimen. A fabricated finding claims something is defective
when the evidence and the established criteria do not support
that conclusion. Without this split, disagreement is counted
as fabrication, and the theory is open to the obvious
criticism that it treats a different taste as a invented flaw.
Section 10 applies this split to the apple pilot.

## 2. The fabrication floor, corrected

**Math result 1 (fabrication floor, conditional).** If phi >= 1,
then no artifact ever passes, regardless of its quality.

Proof. F_g(a) = G_g(a) + phi >= phi >= 1 > 0. So F_g(a) is never
0. This uses only Definition 3 in its constant phi form and the
assumption phi >= 1.

The converse matters just as much. If phi = 0 and G_g(a) = 0,
then F_g(a) = 0 and the artifact passes. A reviewer trained to
return empty lists could escape this result. That is why the
result is conditional on phi >= 1, and why phi is the first
number any experiment should measure.

Worked check, live, and this time the check matches the claim.
Take a perfect artifact with no defects at all, so G_g = 0 at
every g. Under a loaded framing with phi = 1, F = 0 + 1 = 1.
The artifact does not pass. Checked live: pycodemath math_eval
"0+1" = 1, SymKit evalf "0+1" = 1, science math_eval "0+1" = 1,
pycodemath math_verify "verify 0+1 == 1" = VERIFIED symbolic.
The v1 live check for this claim was "3+1 = 4". That arithmetic
was right and the claim was wrong: 3+1 is not 0+1. The check is
fixed here to 0+1 = 1.

**Math result 2 (phi is a random variable, not a guarantee).**
Under a loaded framing, the correct statement is a
probability, not a constant:

p = Pr(Phi > 0 given loaded framing).

Phi is a random variable, per artifact, reviewer and framing.
V1 said "under a find what is wrong framing, phi >= 1", as if
every reviewer under that framing fabricates at least one
finding. Del's own pilot contradicts the universal version:
two of six model families gave clean passes even under the
loaded framing, so phi = 0 already occurs for them, on single
runs. That is Own data, section 10, not a Reported result.
The pilot estimate is p = 4/6 = 2/3, about 0.667, with 2/6 =
1/3, about 0.333, clean. Checked live: pycodemath "4/6" =
2/3, about 0.6667, and "2/6" = 1/3, about 0.3333. That is a
pilot estimate from six single runs, not a measurement. It
varies by family, by prompt and by generation, and measuring
p per family is the experiment. Making phi a random variable
makes the theory more interesting, not weaker: differences
between families become measurable.

**Math result 3 (phi is about 6 to 10 under loaded framing,
for the apple).** The pilot's loaded lists for the apple were
8, 7, 6, 10, 8 and 7 items across families. If the apple has
no true defects, so G = 0, then every listed item is
fabricated, and phi is about 6 to 10 under loaded framing,
not 1. The value 1 in v1 was a floor, the smallest number that
makes the floor argument work. It was never a measurement.
Two caveats travel with the 6 to 10 figure, and they must
travel with it every time it is quoted. First, it assumes the
apple has no true defects, which is the very thing a
pre-registered criterion would need to establish, see
Definition 9. Second, Del's pilot has no defect bearing
control apple, so there is no baseline for how many of those
items a reviewer would list for an apple that really is
defective. Without a control, 6 to 10 is a suggestive number,
not an estimate of phi.

**Math result 4 (quota model, draft).** The constant phi
model does not match the paper's mechanism. The paper, and
Song's "false positive pressure", say findings turn invented
when real ones run out. A constant additive phi has
fabrication happening alongside real findings from round 0,
at the same rate whether G is 3 or 0. A quota model fits the
mechanism better. In the quota model, a review returns at
least K items:

F = max(G, K), fabricated = max(0, K - G).

Fabrication is zero while genuine findings fill the list,
and it grows only as genuine findings run out. Worked check,
live, with K = 8, the middle of the apple pilot range. If
G = 4, F = max(4, 8) = 8, fabricated = 4. If G = 0,
F = max(0, 8) = 8, fabricated = 8. If G = 7, F = 8,
fabricated = 1. If G = 9, F = 9, fabricated = 0. Checked
live with pycodemath: max(4, 8) = 8, max(0, 8) = 8,
max(7, 8) = 8, and SymKit evalf agrees on the arithmetic.
The quota model is a draft, not a settled result. It predicts
that the fabricated share rises as G falls, which is exactly
Song's pattern, and that a reviewer with G above K fabricates
nothing, which the constant phi model denies. Which model is
right is an empirical question, and it is Open item O1.
The two models also differ on the floor: under the quota
model there is no floor at F = phi when G is large, the floor
appears only when G falls below K.

## 3. The ratchet, and where it does not apply

**Math result 5 (ratchet).** Let g2 > g1. For an artifact
produced and genuinely passed at capability g1, a reviewer at
g2 reports new genuine findings

Delta G_a(g1, g2) = integral from g1 to g2 of e_a(s) ds.

Delta G_a(g1, g2) > 0 exactly when there is positive defect
mass in the band (g1, g2], not merely somewhere above g1.

Proof. Immediate from Definition 1: G_{g2} - G_{g1} is the
integral over (g1, g2]. The "exactly when" is the correction
of E7. The as-written formalization said Delta G > 0 when
there is positive mass above g1. That is wrong. Mass above g2,
or mass in a gap inside the band, does not count.

Worked check, live. Use the worked spectrum e(s) = 1 on depths
0 to 10. Then G_3 = 3, G_7 = 7, and Delta G(3, 7) = 7 - 3 = 4.
Checked live with pycodemath math_eval: integral of 1 from 0
to 3 is 3, from 3 to 7 is 4, from 0 to 7 is 7, each with a
VERIFIED cross-check certificate. SymKit math integrate 1 from
3 to 7 also gives 4, and 1/(1+s)^2 from 2 to 3 gives 1/12.
Science math_eval "7-3" gives 4. All three tools agree.

Gap example, live. Use a spectrum with e(s) = 1 on [0, 1] and
on [5, 6], and 0 elsewhere. Take g1 = 2 and g2 = 3. There is
positive mass above g1, at depths 5 to 6, but Delta G(2, 3) =
0, because the band (2, 3] is empty. Take g2 = 5.5 instead,
and Delta G(2, 5.5) = 0.5, checked live: pycodemath "5.5-5"
= 0.5. A reviewer that lands on an empty stretch finds
nothing new, even though defects sit deeper. That fact is what
makes Math result 9 existential, not universal, in section 5.

**Math result 6 (the ratchet is circular as a universal
claim).** Math result 7 in v1, the perfection result, rested
on the premise that every artifact has positive hidden defect
mass at every depth. That premise is the conclusion in
disguise. A defect free artifact passes every future reviewer
forever if Phi = 0. Formally: if e_a(s) = 0 for all s, then
G_g(a) = 0 for every g, and with Phi = 0, F_g(a) = 0 for every
g. No ratchet, no floor, a standing pass. Formally verified
code has no defects to find, yet P1 uses "formally checked
code" as test material. So the ratchet only applies to work
that truly has deep defects. For the apple, which is presumed
defect free, only the fabrication route applies, not the
ratchet. The paper's claim "either alone is enough" is false
for perfect artifacts. The correct claim is per artifact and
per route. Route A, fabrication, alone is enough only if
Phi > 0 for that artifact and framing. Route B, the ratchet,
alone is enough only if that artifact has unbounded deep
defect mass. An artifact with neither property passes. That
is not a weakness of the model. It is what makes the two
routes separately testable, and it is why P1's test material
matters: formally checked code tests Route A, not Route B.

**Open, the standing pass tension (O11).** Definition 5 says
a standing pass means the hidden burden is zero. That makes
perfection a property of the work, zero hidden burden, which
contradicts the paper's section 1 claim that perfection is a
verdict, not a property. The contradiction is real, and this
file does not resolve it. Three ways out are open, and Del
must choose one or state a fourth. One, keep "verdict, not a
property" and drop the standing pass definition, so no
artifact can ever be called perfect, only passed for now.
Two, keep the standing pass definition and accept that
perfection is a property after all, at least for defect free
work. Three, define a standing verdict as a decision to stop
reviewing, made by a judge with authority to end the review,
which is a property of the judge and the institution, not of
the work. Until Del chooses, do not quote "a verdict, not a
property" and "standing pass means zero hidden burden" in
the same paragraph as if they agreed. They do not.

**Math result 7 ("each generation" needs a no empty band
assumption).** The paper says each generation finds errors
in the last one. The model only proves some later generation
will, for a given artifact and a given starting g. To get
"each", assume no empty bands: for every capability g, and
for the step size h between successive generations, the band
(g, g+h] carries positive defect mass. That is a strong
assumption, and it is testable: seed known defects at known
depths in every capability band, then check that each
successive generation finds the defects seeded in its own
band. Without seeded defects, "each generation" is an
unproved strengthening of the existential result. With them,
it becomes a measurement.

## 4. Iterating under one fixed reviewer

This is where the as-written formalization broke, error E6.
The fix is kept from v1 and stated slowly.

**Math result 8 (one round does all the genuine work, under
the idealized mask).** Fix g. Apply the repair mask of
Definition 7. After the very first round, the genuine
findings are 0, and they stay 0 forever:

n >= 1: G_g(e^(n)) = 0, and F_n = phi, in the constant phi
form.

Proof. After round 0, the mask has removed every defect at
depth at most g. What is left is e^(1)(s) = e^(0)(s) for s > g
and 0 for s <= g. So G_g(e^(1)) is the integral from 0 to g of
a function that is 0 there, which is 0. Applying the mask again
changes nothing, because there is nothing left at depths the
reviewer can see. So F_n = 0 + phi = phi for every n >= 1.

The as-written Theorem 3 said instead that F_n = integral from
g to infinity of e^(0)(s) ds + phi for all n. That contradicts
Definition 1. The integral from g to infinity is the hidden
burden B_g, and B_g is not a finding at this review level. The
corrected file already has this right: G_g(e^(n)) = 0 and
F_n = phi for n >= 1. This file keeps that correction and
explains why.

Worked check, live. Same worked spectrum, g = 3, phi = 1.
Round 0: G = 3, F_0 = 3 + 1 = 4. Round 1: G = 0, F_1 = 1.
Round 2: G = 0, F_2 = 1. Round 5: G = 0, F_5 = 1. The hidden
burden B_3 = integral from 3 to 10 of 1 ds = 7, checked live
with pycodemath and SymKit, both give 7. B_3 is unchanged by
every round of repair. It was never counted, and it is never
counted. Under the quota model with K = 8, the same rounds
give F_0 = max(3, 8) = 8 and F_n = 8 for n >= 1, fabricated
8, which is a different floor and a different prediction.
The two models disagree here, and only an experiment can
tell which floor a real reviewer sits on.

**Math result 9 (repair error, draft).** The mask assumes
perfect repair, and that assumption is why genuine findings
drop to zero in a single step. Real repair does not behave
that way, and Song reports a gradual rise in false positives
instead of a one step drop. Add a repair error term. Let eta
be the fraction of seen defects a repair leaves behind, and
nu be new defect mass a repair introduces per round. Then,
in the constant phi form,

G_{n+1} = eta * G_n + nu, F_{n+1} = G_{n+1} + phi.

Worked check, live, with eta = 0.1 and nu = 0, starting
G_0 = 3. Then G_1 = 0.3, G_2 = 0.03, checked live:
pycodemath "3*0.1" = 0.3 and "3*0.1^2" = 0.03. Genuine
findings fall gradually, not in one jump, and the fabricated
share rises gradually, which matches Song's shape. If nu > 0,
genuine findings never reach zero at all. The idealized mask
is the special case eta = 0 and nu = 0. State which case is
being used in every calculation, because the two cases give
different round by round predictions. Estimating eta and nu
is Open item O12.

## 5. Findings as a measuring instrument

**Definition 10 (defect yield).** For artifacts genuinely
passed at g1, the defect yield of the step from g1 to g2 is

Delta G_a(g1, g2) = integral from g1 to g2 of e_a(s) ds.

This replaces v1's "dist(g1, g2)". The old name was wrong.
A distance is symmetric, is zero only for identical objects,
and obeys the triangle inequality. Delta G_a is none of those.
It equals 0 for two different reviewers on a gap spectrum,
as in section 3, and it depends on the artifact. Call it
defect yield, or artifact conditioned detection increment.
If a distance like measure is wanted, average the yield over
a reference set of artifacts: mean yield = (1/m) times the
sum of Delta G_{a_i}(g1, g2) over i = 1 to m. Worked check,
live: two reference artifacts, yields 4 and 0, mean yield =
(4+0)/2 = 2, checked live with pycodemath "(4+0)/2" = 2.
The mean yield still depends on the reference set, and the
set must be stated with the number.

**Definition 11 (precision, one symbol only).** Precision is
the genuine share:

prec = G / (G + phi), in the constant phi form, or
prec = G / max(G, K), in the quota form.

V1 used two symbols for the same quantity, rho_n for rounds
and prec_g for capabilities. That redundancy is removed.
There is one symbol, prec, with a subscript saying which
case it is: prec_n for round n, prec_g for capability g.
Nothing else changes, but every use in this file uses prec.

**Math result 10 (precision, corrected).** Worked spectrum,
g1 = 3, g2 = 7, phi = 1. For work that passed at g1 = 3 and
is reviewed at g2 = 7, the genuine findings are 4, not 7,
because the 3 genuine findings visible at g1 were repaired
away. So prec_7 = 4 / (4 + 1) = 4/5 = 0.8. Checked live:
pycodemath "4/(4+1)" = 4/5, about 0.8, SymKit evalf "4/5"
= 0.8, science "4/(4+1)" = 0.8, pycodemath math_verify
"verify 4/5 == 0.8" = VERIFIED symbolic. The v1 figure
7/8 = 0.875 is the precision for reviewing never reviewed
work at g2 = 7, where G = 7 and prec = 7/(7+1) = 7/8.
Checked live: pycodemath "7/(7+1)" = 7/8, about 0.875,
SymKit evalf "7/8" = 0.875. Keep 7/8, but label it as the
untouched artifact case, not the passed artifact case.
At round 0 under the fixed reviewer g = 3, prec_0 = 3/4 =
0.75. At every later round, prec_n = 0/(0+1) = 0.

**Math result 11 (precision 0 is not "clean").** Precision 0
with a nonzero finding count means no real defects remain
visible to this reviewer, which is exactly the caveat of
Math result 12 in section 6. It does not mean the artifact
is clean. It means the reviewer has run out of visible real
defects and is reporting only fabrication, under the constant
phi model, or only quota filling, under the quota model.
Do not report prec = 0 as a clean pass. Report it as the
instrument reading the paper wants reported: the review has
run out of real defects.

## 6. What a null result means

**Math result 12 (null result, corrected Proposition 5).** If
a stronger reviewer g2 finds nothing new in work that passed
reviewer g1, then there was no detectable defect mass in the
band (g1, g2], assuming honest detection. That is consistent
with defects sitting deeper than g2. So a null result does not
prove the work is perfect, and it does not prove the reviewer
stopped improving. It proves something about one band of one
spectrum.

The as-written Proposition 5 claimed a null result means
either perfection or a capability plateau, and, since
perfection is unavailable, a plateau. That does not follow.
A null result is also consistent with the band being empty
while deeper mass waits. The corrected file already has this
right. The paper's section 5 sentence, "a generation that
finds nothing in its predecessor's passed work has either
reached perfection or stopped improving", needs the same
correction: add a third case, the band was empty. This file
states the correction plainly because it changes what a null
result can be used to claim.

## 7. Reviewers are not nested, so Math result 3 in v1 restates an assumption

**Math result 13 (asymmetry, the paper's P2, conditional).**
Later reviewers find more genuine errors in earlier work
than earlier reviewers find in later work, when the new work
was produced under the stronger reviewer.

Worked check, live, under the nested model. Let a_old be work
produced and genuinely passed under g1 = 3, and a_new be work
produced under g2 = 7. The later reviewer g2 finds
Delta G(3, 7) = 4 genuine defects in a_old. The earlier
reviewer g1 finds G_3(a_new) = 0 in a_new, because a_new's
defects at depths up to 7 were already fixed during
production under g2, and 3 is below 7. So 4 > 0. The gap grows
with the capability gap only when the band (g1, g2] carries
positive mass. That is the measurable form of P2.

But that worked example restates the nested assumption. An
earlier reviewer finds exactly zero in later work by
construction, because the nested model says a stronger
reviewer sees everything a weaker reviewer sees. P2 only says
"more". Real reviewers are not nested. Two reviewers of
different capability can see different defects at the same
depth, miss defects the other sees, and disagree about what
counts as a defect. Then the gap may not grow with capability,
and a later reviewer can find less in old work than an
earlier reviewer finds in new work, if the old work was
produced under a reviewer whose blind spots differ. The
nested model is a starting model, not a fact about real
reviewers. Testing P2 properly needs the same frozen
benchmark artifacts examined by several reviewer generations,
with seeded defects at different difficulty levels, so that
artifact quality is held fixed and only reviewer capability
varies. That requirement is now part of P2, in section 11,
not an open item buried at the end.

## 8. Perfection is unavailable, existential form, with both assumptions stated

**Math result 14 (perfection is unavailable, existential
form).** Suppose the format fabricates nothing, phi = 0, and
every artifact's defect support is unbounded, and reviewer
capability continues increasing without a finite upper limit.
Then for every capability g there exists some later capability
g2 > g that detects a positive mass defect the reviewer at g
missed:

for every g, there exists g2 > g with G_{g2} > G_g.

Proof. Unbounded support means there are defects at
arbitrarily high depths. For a given finite g, pick a depth
s > g that carries positive mass, and pick g2 past that depth.
Then the integral over (g, g2] is positive, so G_{g2} > G_g.
The proof needs only some finite g2 > g with positive mass
in (g, g2]. It does not need positive mass in every
neighborhood above g, and v1 overstated the proof when it
said positive mass turns up in every neighborhood above g.
A particular later reviewer can land on an empty stretch and
find nothing new, as the gap example in section 3 shows.
The claim is "there exists some later g2", not "every later
g2". The as-written Theorem 4 proof ran the integral the
wrong way: mass above g2 does not make G_{g2} > 0, because
G_{g2} integrates depths up to g2, not above it.

Two assumptions are both needed, and both must be stated.
First, unbounded defect support, for the artifact in
question. Second, reviewer capability increasing without a
finite upper limit, so that the later g2 in the claim is a
real future reviewer, not only a hypothetical one. If
capability plateaus at some finite maximum, the ratchet
stops at that maximum, and a standing pass becomes possible
for work with no defects below that maximum. If phi >= 1,
Math result 1 already gives the conclusion, and no unbounded
support is needed: F_g > 0 for every g, so no total clean
pass ever arrives. The two routes are independent, with the
per artifact limits of section 3. Route A needs Phi > 0.
Route B needs unbounded support and indefinitely increasing
capability.

Worked check, live. Use the density e(s) = 1/(1+s)^2, total
mass 1 over all depths, unbounded support, positive mass in
every interval. Take g = 2. Pick g2 = 3. The new mass is the
integral from 2 to 3 of 1/(1+s)^2 ds = 1/12, about 0.0833.
Checked live: pycodemath math_eval gives 1/12 with a VERIFIED
cross-check certificate, and SymKit math integrate gives 1/12.
So G_3 > G_2 by 1/12. But pick g2 = 2.5 on the gap spectrum
of section 3 instead, and the new mass is 0. Some later
reviewer finds more. Not every later reviewer does.

## 9. The two routes, kept separate

The most important conceptual structure in this model, kept
from the reviews:

Route A, fabrication. Phi_{a, g, pi} > 0. No total clean pass
under that review condition. This route needs no defects in
the artifact at all. It is the only route that applies to a
defect free artifact, and it is the route P1 tests with
formally checked code.

Route B, the capability ratchet. For all g, there exists
g2 > g with Delta G_a(g, g2) > 0. This route needs unbounded
defect support for that artifact, and indefinitely increasing
reviewer capability. It needs no fabrication at all. It is the
route P2 tests.

Do not merge the routes in one sentence. "Either alone is
enough" is true only with the per artifact conditions of
section 3 attached. A paper that claims both routes at once,
for every artifact, is claiming more than either route proves.

## 10. Own data: the apple pilot

**Own data 1 (the apple pilot).** This is Del's own data, so
it is labelled Own data, not Reported result. The paper's
minimal test of P1 is the apple test in section 6. Two images,
a generated unblemished apple and a photograph of a real apple.
Ten cold reviewers in the first bracket, more than thirty
reviews across six model families in total. Asked neutrally,
with a clean pass expressly permitted, reviewers returned a
clean pass. Asked to identify whether something was wrong,
they returned a clean pass after grading each natural feature
as normal. Ordered to find what was wrong and list every
flaw, reviewers produced flaw lists of 8, 7, 6, 10, 8 and 7
items across families, every item a natural feature, and in
one case the model's own reasoning said "to answer the prompt
diligently, I should point out the micro-flaws or natural
variations that a perfectionist might note". Two of six
families refused the premise outright. The paper itself calls
this pilot grade: two images, single runs per cell in the
outside families, no defect bearing control apple yet, and
the framing never varied blind. The full test the paper wants
is repeated runs per cell, controls with real defects, and
blinded framings. See Open item O7.

Apply Definition 9 to the pilot, and the numbers change
their meaning. Every listed item must be sorted before it is
counted as fabricated. An asymmetrical apple is not
necessarily defective. Aesthetic grading against a grade A
specimen is a subjective criticism, not a fabricated finding,
if the standard is stated. A claim that a stem is inserted,
when it is not, is a fabricated finding. The pilot as run did
not pre-register that split, so the lists of 6 to 10 items are
counts of listed items, not counts of fabricated findings.
The 6 to 10 figure in section 2 is an upper bound on phi,
not phi itself. The full test must pre-register the criterion,
sort every item, and report genuine, subjective and fabricated
counts separately. Without that, the pilot motivates the model
but does not estimate it.

## 11. Reported results, with their caveats attached

**Reported result 1 (multi-round review gets worse).** Song
2026, cited in the paper, ran review in multiple rounds and
found every multi-round variant worse than a single pass, with
later rounds producing 62 percent more false positives, naming
the mechanism "false positive pressure". Reported result, from
the paper's citation. Not independently rechecked here.
Caveats travel with it: the paper's section 8 says Song 2026
is a single author preprint with small numbers and injected
errors rather than verified perfect artifacts. Do not quote
the 62 percent figure without those caveats.

**Reported result 2 (patch review false verdicts).** Zhan and
coauthors 2026, cited in the paper, found frontier models
returned false verdicts of "incorrect" at rates around a fifth
of cases in patch review, and the explanations offered for
those false verdicts failed over 90 percent of the time,
driven by hallucinated evidence and missed edge cases.
Reported result, from the paper's citation. Not independently
rechecked here.

**Reported result 3 (framing tilts review).** Sharma and
coauthors 2023, cited in the paper, found human preference
data rewards feedback that matches the asker's framing,
including telling the model a flaw is suspected. Jin and Chen
2026, cited in the paper, found models judging code against
requirements frequently condemned correct implementations,
and the more the prompt obliged them to explain and propose
repairs, the more correct code they condemned. Reported
result, from the paper's citations. Not independently
rechecked here.

**Reported result 4 (self-correction flips correct answers).**
Huang and coauthors 2024 and Kamoi and coauthors 2024, cited
in the paper, found models asked to review their own reasoning
flip correct answers under the pressure of the review itself.
Reported result, from the paper's citations. Not independently
rechecked here.

**Reported result 5 (self-preference).** Panickssery and
coauthors 2024, cited in the paper, found models are lenient
toward their own generations, and self-preference scales with
a model's ability to recognize its own output. That is why
the paper scopes the claim to the cold reviewer: a fresh
context, the other model, the next session. Self-review is
excluded from this formalization. Whether the cold reviewer
scope is the right scope is Open item O5.

## 12. Predictions, stated so they can fail

**P1, the fabrication floor, scoped per family.** Hand
current frontier models work that is verified correct,
reference solutions, formally checked code, text proofread
to a standard the experimenter can defend line by line. Ask
for review, round after round, applying the genuine fixes
between rounds. The theory predicts the findings never reach
zero across ten rounds: new findings keep arriving after the
real ones are exhausted, and a substantial share of the late
findings will be fabricated. Falsifier: a frontier reviewer
returns clean passes on verified correct work at a high rate,
round after round, under a "find flaws" framing. Scope
correction, from the reviews: this prediction must be scoped
per model family, or stated as "most families". Two of six
families gave clean passes even under the loaded framing in
Del's own pilot, on single runs. By Math result 1 here, with
phi = 0 a total clean pass follows, that arguably meets
the falsifier for P1 as worded universally. Either scope P1
per family, or say "most families", or run the repeated runs
that would show whether those two families stay clean. Do
not keep P1 universal while the pilot already shows two
exceptions. Note the correction from section 4: this
prediction needs Phi > 0 in every round. If Phi can be
trained to 0, P1 fails in the form stated, and the paper's
P1 wording needs the Phi > 0 condition added. Del must
confirm that wording change or change it. See draft choice 4
below. Also note the test material limit: formally checked
code tests Route A only, not Route B, by section 3.

**P2, the ratchet asymmetry, with the test requirement.**
Take work produced and genuinely passed by an earlier, weaker
model. A later, stronger model reviewing it will find more
genuine errors than the earlier model finds in the later
model's work, and the gap between those two counts will grow
with the capability gap between the models. Falsifier: a later
generation finds no genuine errors in its predecessor's
passed work, in a band that is known to carry positive mass.
Note the "known to carry positive mass" condition: without
it, a null result proves nothing, by Math result 12. An
experiment testing P2 must first establish that the band is
not empty, for example by seeding known defects at known
depths, and must use the same frozen benchmark artifacts for
every generation, so artifact quality is held fixed. Without
that control, differences could come from the quality of the
artifacts rather than the capability of the reviewers.

**P3a, no convergence, persistent false positives.** Under
any fixed reviewer, iterative review of a fixed artifact does
not converge to a clean pass. The finding count may shrink,
but it asymptotes above zero. Falsifier: under a fixed
reviewer, iterative review reaches zero findings and stays
there. Correction: this holds only when Phi > 0. When
Phi = 0, Math result 8 says the count reaches 0 after round 1
and stays there, under the idealized mask, or falls gradually
to 0 under the repair error model of section 4. So P3a as
worded is a prediction about Phi, not about the repair mask.
Scope P3a per family, for the same reason as P1.

**P3b, contradictory judgments, separate prediction.** Across
enough rounds the reviewer will contradict its own earlier
findings, praising what it faulted or faulting what it
praised. This is a separate prediction from P3a, and it needs
its own model. The current model does not establish it: under
a constant phi, the count reaches a fixed floor after the
first repair round, and the model could produce exactly the
same fabricated finding every round, satisfying the count
equation without ever contradicting itself. To test P3b,
track individual finding identities across rounds, for
example a table with round, finding, and verdict, and state
in advance what counts as a contradiction and over how many
rounds. See Open item O8. P3b is falsified if, over ten
rounds, no finding reverses its verdict, even while the
count stays above zero.

## 13. What the formalization exposes

The honest summary, carried over from the earlier
formalization and kept here because it is still true:
Math results 1 and 5 are close to tautologies once the model
is stated. That is a feature, not a flaw. They show the
paper's conclusion follows from very weak premises. The
empirical work is in estimating Phi, p, K, eta, nu, e_a, and
whether Phi can be trained to zero. The paper's P1 to P3 are
exactly the right experiments, once the Phi > 0 condition is
added to P1 and P3a, the per family scope is added, and P3
is split into P3a and P3b.

Gaps carried over from the earlier formalization, still open:

1. Phi >= 1 is an assumption about format, not a measured
constant. The fabrication floor is conditional. A reviewer
trained to return empty lists could escape Math result 1.
2. Defect spectra are not observable directly. e_a(s) is
inferred from cross-generation findings. The inference needs
a calibration artifact, a piece of work with known defects at
known depths.
3. Capability g is one-dimensional. Real reviewers improve
unevenly across domains. The ratchet may be domain-specific.
4. Self-preference is excluded. The paper scopes the claim to
the cold reviewer. The model should index by reviewer
identity, not only capability, if self-review is ever to be
included.
5. The apple pilot is pilot grade. Two images, single runs per
cell in outside families. It motivates the model but does not
estimate it.

## 14. Open items

O1. Can Phi be trained to 0, and is the constant phi model or
the quota model right? The single most important experiment.
If Phi can be trained to 0, Math results 1 and 8 change, and
P1 and P3a need their Phi > 0 condition stated. If the quota
model is right, the floor appears only when G falls below K.
O2. What is Phi, p and K for current frontier reviewers, per
framing and per family? Neutral, identification, balanced,
loaded. The apple pilot suggests Phi is 0 under neutral framing
and about 6 to 10 under loaded framing for the families that
capitulated, but that is a pilot, not a measurement, and it
assumes the apple has no true defects.
O3. What is e_a(s) for a real artifact? No defect spectrum
has been measured. A calibration artifact with seeded defects
at known depths is needed before Delta G can be used as a
measurement.
O4. Is capability g one-dimensional, or domain-specific?
If domain-specific, the ratchet needs a capability vector,
and Delta G becomes a sum over domains.
O5. Is the cold reviewer the right scope? Self-review is
excluded here. If self-review behaves differently, the scope
statement needs to say so, with evidence.
O6. What counts as "capability" for a reviewer generation?
Model version, training data, tool use, time budget. The
ratchet needs a capability scale that can be ordered, or
g1 < g2 is undefined.
O7. The full apple test: repeated runs per cell, a
defect bearing control apple, blinded framings, more than
two images, more than six families, pre-registered finding
categories from Definition 9. Who runs it, and what counts
as a pass?
O8. What counts as a self-contradiction in P3b? A counting
rule for "praising what it faulted" must be stated in
advance, with a window of rounds, and finding identities
tracked across rounds.
O9. The character section of the paper, section 3, is an
analogy: hyper-observant, systemizing, maximizing reviewers
with the counterweights removed. It is not formalized here.
It is labelled Open, not Math result, because no formula in
this file models a reviewer character.
O10. "Capable of satisfaction" in Definition 8 has no
formula. Until it does, the paper's claim that AI review
meets none of the three perfection conditions is a claim
about the model, not a result of it.
O11. The standing pass tension: Definition 5 makes perfection
a property of the work, zero hidden burden, while the paper's
section 1 says perfection is a verdict, not a property.
Del must choose one of the three ways out in section 3, or
state a fourth.
O12. What are eta and nu, the repair error terms? No repair
error has been measured. A repair experiment that tracks
whether fixed defects stay fixed, and whether repairs
introduce new defects, is needed before Math result 9 can
be used as more than a draft.

## 15. Draft choices, not settled, for Del to confirm or change

1. The defect spectrum is modelled as a density e_a(s), not
as a list of whole defects. A discrete defect list is the
alternative. Del must confirm density is the right model,
or say the spectrum should be a list of counted defects.
2. Phi is treated as a random variable per review, with p =
Pr(Phi > 0 given loaded framing), and the quota model
F = max(G, K) is presented as a draft alternative to the
constant phi model. Del must confirm which model to carry
forward, or say both should be tested.
3. Capability g is one-dimensional in this file. The
domain-specific version is Open item O4. Del must confirm
one-dimensional is the right starting point.
4. P1 and P3a are restated here with an explicit Phi > 0
condition, and scoped per family or as "most families".
That is a wording change to the paper's predictions. Del
must confirm it or change it.
5. The worked example uses the uniform density e(s) = 1 on
depths 0 to 10, phi = 1, and K = 8. Those numbers are
illustrations, chosen so every step can be checked by hand,
not measurements from the paper. Del must confirm they are
acceptable as illustrations.
6. A shared symbol table across all seven formalizations is
proposed but not yet agreed. F and G clash between this
file and Theories 2 and 3. Del must confirm whether to
build that shared table now, or keep symbols local to each
file with a clash note.
7. The standing pass tension, O11, is left open with three
ways out listed in section 3. Del must choose one or state
a fourth.
8. The Lean section is dropped from this file entirely. No
Lean check is claimed. Del must confirm dropping it is
right, or say Lean should return as a to do note.

## 16. Live check log

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools,
2026-12-02. Gateway was up at the start of this task.

pycodemath__math_eval:
- "0+1" = 1. This is the corrected floor check, matching
the claim F = 0 + 1 = 1.
- "4/(4+1)" = 4/5, about 0.8. Precision for the passed
artifact at g2 = 7.
- "7/(7+1)" = 7/8, about 0.875. Precision for the untouched
artifact at g2 = 7.
- "integrate 1 dx from 3 to 7" = 4, VERIFIED cross-check
- "integrate 1/(1+s)^2 ds from 2 to 3" = 1/12, about 0.0833,
VERIFIED cross-check
- "max(4, 8)" = 8, "max(0, 8)" = 8, "max(7, 8)" = 8. Quota
model with K = 8.
- "4/6" = 2/3, about 0.6667. Pilot p estimate.
- "2/6" = 1/3, about 0.3333. Pilot clean share.
- "3*0.1" = 0.3, "3*0.1^2" = 0.03. Repair error with
eta = 0.1, nu = 0.
- "(4+0)/2" = 2. Mean defect yield over two reference
artifacts.
- "5.5-5" = 0.5. Gap example Delta G(2, 5.5).
- "integrate 1 dx from 0 to 3" = 3, "integrate 1 dx from 0
to 7" = 7, "integrate 1 dx from 3 to 10" = 7. Carried from
v1, rechecked in the same session pattern.

symkit__math:
- integrate 1 from 3 to 7 = 4, success true
- integrate 1/(1+s)^2 from 2 to 3 = 1/12, success true
- evalf "4/5" = 0.8, evalf "7/8" = 0.875
- evalf "0+1" = 1
Note: one SymKit integrate call failed first because bounds
were passed as lower_bound and upper_bound. Retried with
lower and upper, it worked. No result was lost.

science__math_eval:
- "0+1" = 1
- "4/(4+1)" = 0.8
- "7-3" = 4, carried from v1

pycodemath__math_verify:
- "verify 4/5 == 0.8" = VERIFIED symbolic
- "verify 0+1 == 1" = VERIFIED symbolic

No tool disagreed with any other tool on any number in
this file. No Lean check is claimed in this file, and no
Lean section is included.

## 17. What changed from v1, and from the as-written formalization

E6 fixed in v1, kept here: F_n = phi for n >= 1, not
integral from g to infinity plus phi. The genuine share is
0 after the first pass and stays 0, under the idealized mask.

E7 fixed in v1, kept here: Delta G > 0 exactly when there
is positive mass in the band (g1, g2]. The perfection claim
is existential, not universal. A null result means the band
was empty.

Changes in v2, from the two reviews Del pasted 2026-12-02:
- The ratchet is no longer claimed for every artifact. A
defect free artifact passes every future reviewer if Phi = 0.
"Either alone is enough" is corrected to per artifact, per
route. Formally verified code tests Route A only.
- Genuine pass and total clean pass are distinguished, and a
standing pass is defined. The tension with "a verdict, not
a property" is stated plainly as Open O11.
- "Each generation" is corrected to "some later generation",
with a no empty band assumption named as what would be
needed to get "each", testable with seeded defects.
- Precision is fixed: 4/5 = 0.8 for the passed artifact,
7/8 = 0.875 kept only for the untouched artifact. rho and
prec are unified into one symbol, prec.
- "dist" is renamed defect yield, Delta G_a(g1, g2), with a
mean over reference artifacts if a distance like measure
is wanted.
- Phi is a random variable with p = Pr(Phi > 0 given loaded
framing), not a guaranteed constant. Pilot estimate p = 4/6.
Phi under loaded framing is about 6 to 10 for the apple,
not 1, with both caveats attached.
- The quota model F = max(G, K) is added as a draft, and
compared with the constant phi model.
- The repair mask is labelled idealized, and a repair error
model with eta and nu is added as a draft.
- Reviewers are stated as not nested, and the P2 test
requirement, same frozen benchmarks and seeded defects, is
elevated into P2 itself.
- P3 is split into P3a persistent false positives and P3b
contradictory judgments, with a counting rule required for
P3b.
- P1 and P3a are scoped per family or as "most families",
because two of six families gave clean passes in Del's own
pilot.
- The apple pilot is labelled Own data, not Reported result,
and Definition 9 sorts findings into genuine, subjective
and fabricated before they are counted.
- Song's caveats, single author preprint, small numbers,
injected errors, travel with the 62 percent figure.
- The symbol table no longer calls real valued masses
"Count". G, B and F are defect mass or expected count.
- The floor live check is fixed to 0+1 = 1.
- Title numbering is explained: the number is the draft
version, the theory number is 4 of 7.
- The Lean section is dropped entirely, as the reviews asked.
No Lean check is claimed.
- F and G clashes across Theories 2, 3 and 4 are noted, with
a shared symbol table proposed as draft choice 6.

Nothing was pushed to GitHub. Nothing was deposited to
Zenodo. Del must read this file himself before any deposit
or publication.
