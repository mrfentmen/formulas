# Formalization 01: Why It Will Never Be Good Enough

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v1
for this theory.
Del must read this himself before any deposit or publication.
Formalization 01 is the first canon draft for this theory. There is no
earlier canon draft to replace.

Source paper: Del's Theory of Why It Will Never Be Good Enough, DOI
10.5281/zenodo.24665276. Paper read in full, 2026-12-02, 9 pages.
This formalization is theory 4 of 7 in scope: Collective Manifestation,
Time Is the Bottleneck, AI Revolution, Why It Will Never Be Good
Enough, Two Infinites, UBI, Connected Universes. The other three
are not covered here.

What this file builds on: ~/workspace/formulizations/
04_never_good_enough.md and FORMULAS_CORRECTED_2026-12-01.md
section 04. Earlier check: formulizations-check-2026-12-01.md,
errors E6 and E7, both fixed here and named below. Pax
walkthrough: The_Math_Step_by_Step.pdf section 04, read and
compared. This file follows the canon pattern of Formalization 02
Collective Manifestation, Formalization 03 Time Is the Bottleneck,
and Formalization 02 AI Revolution.

Labels used in this file, and only these labels: Definition, Math
result, Reported result, Open. A Definition is true because of how
the terms are set up. A Math result follows from the stated
definitions and assumptions by the steps shown. A Reported result
comes from another paper or study, as cited in Del's paper, and was
not independently rechecked here. Open means the question is not
settled by this file. Nothing in this file is labelled Proved for a
definition. Where the earlier formalization used the word Proved,
this file uses Math result with the assumptions named.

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

Either reason alone would be enough. Together they mean no artifact
ever gets a final clean pass from AI review.

The paper's useful turn is that the findings are a measurement, not
a verdict. What a new generation finds in the old generation's work
is a readout of the distance between the two generations. And the
share of findings that are invented is a readout of the reviewer's
honesty. Nobody reports either number yet. The paper says they
should.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| a | One artifact: a paper, a piece of code, a picture | Set member |
| s | Defect depth: the capability a reviewer needs to detect that defect | Threshold |
| e_a(s) | Defect density: how many defects sit at depth s, per unit of depth | Rate |
| g | A reviewer's capability. It sees exactly the defects with depth at most g | Threshold |
| G_g(a) | Genuine findings: the defects a reviewer of capability g can actually detect | Count |
| phi | Fabricated findings: items the review format contributes, regardless of the artifact | Count |
| F_g(a) | Total findings reported: genuine plus fabricated | Count |
| B_g | Hidden burden: defects deeper than g. Real, but invisible to this reviewer | Count |
| D(g1, g2) | New genuine findings a stronger reviewer g2 finds in work that passed reviewer g1 | Count |
| e^(n)(s) | The defect spectrum after n rounds of review and repair | Rate |
| F_n | Total findings at round n under one fixed reviewer | Count |
| rho_n | Genuine share at round n: genuine findings divided by total findings | Rate |
| prec_g | Review precision: genuine findings divided by total findings at capability g | Rate |
| dist(g1, g2) | Measured distance between two reviewer generations, equal to D(g1, g2) | Count |

A note on what e_a(s) is. It is a density, not a list of whole
defects. G_g(a) is the total mass of that density up to depth g.
That is why the numbers below can be fractions of a defect mass,
and why a spectrum can have a finite total mass while its support
reaches to ever greater depths. A density like 1/(1+s)^2 has total
mass 1 over all depths from 0 to infinity, and still has positive
mass in every interval. The worked example below uses a simpler
density, e(s) = 1 on depths 0 to 10 and 0 above 10, so every number
is a whole count and can be checked by hand.

## 1. Definitions

**Definition 1 (genuine findings).** A reviewer of capability g
detects exactly the defects with depth at most g:

G_g(a) = integral from 0 to g of e_a(s) ds.

**Definition 2 (fabricated findings).** The review format
contributes phi(g, pi) >= 0, where pi is the prompt or framing.
Under a "find what is wrong" framing, phi >= 1: the format
requires at least one item. Under a neutral framing that expressly
permits a clean pass, phi can be 0. Phi is a property of the format
and the framing, not of the artifact.

**Definition 3 (total findings).** F_g(a) = G_g(a) + phi.

**Definition 4 (clean pass).** An artifact passes review at
capability g when F_g(a) = 0. That needs both G_g(a) = 0 and
phi = 0.

**Definition 5 (hidden burden).** B_g = integral from g to
infinity of e_a(s) ds. These defects are real and are in the
artifact, but this reviewer cannot see them. The hidden burden is
not a finding. It is never counted in G_g or in F_g.

**Definition 6 (repair mask).** One round of review and repair
fixes exactly the defects the reviewer can see:

e^(n+1)(s) = e^(n)(s) for s > g, and 0 for s <= g.

The mask is the whole repair rule. It says nothing about defects
deeper than g, because the reviewer cannot see them to fix them.

**Definition 7 (perfection conditions, from the paper section 1).**
A verdict of perfection needs three things at once: a standard
that holds still, a judge capable of satisfaction, and authority
to end the review. The paper claims humans meet all three often
enough, and AI review meets none of them. That claim is the
paper's own claim, not a result of the mathematics below. It is
labelled Open in section 7, because "capable of satisfaction" has
no formula here.

## 2. The fabrication floor

**Math result 1 (fabrication floor).** If phi >= 1, then no
artifact ever passes, regardless of its quality.

Proof. F_g(a) = G_g(a) + phi >= phi >= 1 > 0. So F_g(a) is never
0. This uses only Definition 3 and the assumption phi >= 1.

This is the paper's first mechanism in one line. It does not
depend on the artifact being bad, the model being weak, or the
prompt being leading in any dramatic way. It depends only on the
review being requested under a format that must return findings.

The converse matters just as much. If phi = 0 and G_g(a) = 0,
then F_g(a) = 0 and the artifact passes. A reviewer trained to
return empty lists could escape this result. That is why the
result is conditional on phi >= 1, and why phi is the first
number any experiment should measure. See Open item O1.

Worked check, live. Take a perfect artifact with no defects at
all, so G_g = 0 at every g. Under a loaded framing with phi = 1,
F = 0 + 1 = 1. The artifact does not pass. Under a neutral
framing with phi = 0, F = 0 + 0 = 0. The same artifact passes.
Both were checked live: pycodemath math_eval "3+1" = 4 and
math_verify "verify 3+1 == 4" = VERIFIED (symbolic). The paper's
apple pilot is the real world version of this check, and it is a
Reported result in section 6, not a Math result.

## 3. The ratchet

**Math result 2 (ratchet).** Let g2 > g1. For an artifact
produced and passed at capability g1, a reviewer at g2 reports
new genuine findings

D(g1, g2) = integral from g1 to g2 of e_a(s) ds.

D(g1, g2) > 0 exactly when there is positive defect mass in the
band (g1, g2], not merely somewhere above g1.

Proof. Immediate from Definition 1: G_{g2} - G_{g1} is the
integral over (g1, g2]. The "exactly when" is the correction of
E7. The as-written formalization said D > 0 when there is
positive mass above g1. That is wrong. Mass above g2, or mass in
a gap inside the band, does not count.

Worked check, live. Use the worked spectrum e(s) = 1 on depths
0 to 10. Then G_3 = 3, G_7 = 7, and D(3, 7) = 7 - 3 = 4.
Checked live with pycodemath math_eval: integral of 1 from 0 to
3 is 3, from 3 to 7 is 4, from 0 to 7 is 7, each with a VERIFIED
cross-check certificate. SymKit math integrate 1 from 3 to 7
also gives 4, and from 3 to 10 gives 7. Science math_eval
"7-3" gives 4. All three tools agree.

Gap example, live. Use a spectrum with e(s) = 1 on [0, 1] and
on [5, 6], and 0 elsewhere. Take g1 = 2 and g2 = 3. There is
positive mass above g1, at depths 5 to 6, but D(2, 3) = 0,
because the band (2, 3] is empty. Take g2 = 5.5 instead, and
D(2, 5.5) = 0.5, checked live: pycodemath math_eval "5.5-5"
= 0.5. A reviewer that lands on an empty stretch finds
nothing new, even though defects sit deeper. That fact is what
makes Theorem 4 existential, not universal, in section 5.

**Math result 3 (asymmetry, the paper's P2).** Later reviewers
find more genuine errors in earlier work than earlier reviewers
find in later work, when the new work was produced under the
stronger reviewer.

Worked check, live. Let a_old be work produced and passed under
g1 = 3, and a_new be work produced under g2 = 7. The later
reviewer g2 finds D(3, 7) = 4 genuine defects in a_old. The
earlier reviewer g1 finds G_3(a_new) = 0 in a_new, because
a_new's defects at depths up to 7 were already fixed during
production under g2, and 3 is below 7. So 4 > 0. The gap grows
with the capability gap only when the band (g1, g2] carries
positive mass. That is the measurable form of P2. The paper's
P2 is stated as a prediction in section 6, not as a Math result,
because it needs real reviewer pairs to test it.

## 4. Iterating under one fixed reviewer

This is where the as-written formalization broke, error E6. The
fix is the center of this file, so it is stated slowly.

**Math result 4 (one round does all the genuine work).** Fix
g. Apply the repair mask of Definition 6. After the very first
round, the genuine findings are 0, and they stay 0 forever:

n >= 1: G_g(e^(n)) = 0, and F_n = phi.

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
counted.

**Math result 5 (the genuine share does not tend to 0, it
jumps to 0).** The genuine share rho_n = G_g / (G_g + phi).
At round 0, rho_0 = 3 / (3 + 1) = 3/4 = 0.75, checked live.
At every round n >= 1, rho_n = 0 / (0 + 1) = 0, checked live.
So rho_n does not tend to 0 as deep defects are "exhausted".
It is 0 after the first pass, and constant. The as-written
Corollary 3.1 claimed rho_n tends to 0 "as the real defects
above g are exhausted". That is wrong under the mask rule: the
defects above g were never genuine findings, so they were never
part of rho_n, and they are not exhausted by repairing. They
sit untouched in the hidden burden.

**Math result 6 (a clean pass under a fixed reviewer is
possible, when phi = 0).** If phi = 0, then F_n = 0 for every
n >= 1, so the artifact passes under the fixed reviewer after
one repair round. The paper's P3 says the finding count
"asymptotes above zero". That wording is only right when
phi > 0 in every round. If a reviewer can be trained to return
empty lists, so phi = 0, then P3 as worded fails, and the
fixed reviewer converges to a clean pass. This is a correction
to the paper's P3 wording, not to its spirit: the paper's point
is that the format keeps phi above 0 in practice. Whether phi
can be trained to 0 is Open item O1, and it is the single most
important experiment in this theory. See section 6.

## 5. Perfection is unavailable

**Math result 7 (perfection is unavailable, existential
form).** Suppose the format fabricates nothing, phi = 0, and
every artifact's defect support is unbounded, with positive
mass turning up at greater and greater depths. Then for every
capability g there exists some later capability g2 > g that
detects a positive mass defect the reviewer at g missed:

for every g, there exists g2 > g with G_{g2} > G_g.

Proof. Unbounded support with positive mass turning up at
greater depths means there is some depth s > g with positive
mass in every neighborhood above g in the limit, so pick g2
past a depth that carries positive mass. Then the integral
over (g, g2] is positive, so G_{g2} > G_g.

Note the shape, and this is the correction of E7. The claim
is "there exists some later g2", not "every later g2". The
as-written Theorem 4 proof ran the integral the wrong way: mass
above g2 does not make G_{g2} > 0, because G_{g2} integrates
depths up to g2, not above it. A particular later reviewer can
land on an empty stretch and find nothing new, as the gap
example in section 3 shows. The corrected file already has
this right: with phi = 0 and unbounded support, for every g
there exists g2 > g with G_{g2} > G_g. This file keeps that.

If phi >= 1, Theorem 1 already gives the conclusion, and no
unbounded support is needed: F_g > 0 for every g, so no clean
pass ever arrives. The two mechanisms are independent. Either
one alone is enough, exactly as the paper says.

Worked check, live. Use the density e(s) = 1/(1+s)^2, total
mass 1 over all depths, unbounded support, positive mass in
every interval. Take g = 2. Pick g2 = 3. The new mass is the
integral from 2 to 3 of 1/(1+s)^2 ds = 1/12, about 0.0833.
Checked live: pycodemath math_eval gives 1/12 with a VERIFIED
cross-check certificate, and SymKit math integrate gives 1/12.
So G_3 > G_2 by 1/12. But pick g2 = 2.5 on the gap spectrum
of section 3 instead, and the new mass is 0. Some later
reviewer finds more. Not every later reviewer does.

## 6. What a null result means

**Math result 8 (null result, corrected Proposition 5).** If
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

## 7. Findings as a measuring instrument

**Definition 8 (measured distance).** For artifacts passed at
g1, dist(g1, g2) = D(g1, g2). This is the paper's constructive
proposal: the genuine findings a new generation returns on old
passed work measure the distance between the two generations.

**Definition 9 (review precision).** prec_g = G_g / (G_g + phi).
Precision is the share of findings that were genuine. A bare
list of findings reports neither the distance between reviewer
generations nor the honesty of the count. A review process
that reports the pair (dist, prec) per round and per
generation would be an instrument. Reporting only the finding
list is reporting neither.

Worked check, live. Worked spectrum, g1 = 3, g2 = 7, phi = 1.
dist(3, 7) = 4. prec_7 = 7 / (7 + 1) = 7/8 = 0.875, checked
live with pycodemath math_eval. At round 0 under the fixed
reviewer g = 3, prec_3 = 3 / 4 = 0.75. At every later round,
prec = 0 / 1 = 0. Precision 0 with a nonzero finding count is
the signature of a review that has run out of real defects
and is reporting only fabrication. That is the instrument
reading the paper wants reported.

**Reported result 1 (the apple pilot).** The paper's minimal
test of P1 is the apple test in section 6. Two images, a
generated unblemished apple and a photograph of a real apple,
ten cold reviewers in the first bracket, more than thirty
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
this pilot-grade: two images, single runs per cell in the
outside families, no defect-bearing control apple yet, and the
framing never varied blind. This file records those numbers as
Reported result, from the paper. They were not independently
rechecked here. The full test the paper wants is repeated runs
per cell, controls with real defects, and blinded framings.
See Open item O7.

**Reported result 2 (multi-round review gets worse).** Song
2026, cited in the paper, ran review in multiple rounds and
found every multi-round variant worse than a single pass, with
later rounds producing 62 percent more false positives, naming
the mechanism "false positive pressure". Reported result, from
the paper's citation. Not independently rechecked here.

**Reported result 3 (patch review false verdicts).** Zhan and
coauthors 2026, cited in the paper, found frontier models
returned false verdicts of "incorrect" at rates around a fifth
of cases in patch review, and the explanations offered for
those false verdicts failed over 90 percent of the time,
driven by hallucinated evidence and missed edge cases.
Reported result, from the paper's citation. Not independently
rechecked here.

**Reported result 4 (framing tilts review).** Sharma and
coauthors 2023, cited in the paper, found human preference
data rewards feedback that matches the asker's framing,
including telling the model a flaw is suspected. Jin and Chen
2026, cited in the paper, found models judging code against
requirements frequently condemned correct implementations,
and the more the prompt obliged them to explain and propose
repairs, the more correct code they condemned. Reported
result, from the paper's citations. Not independently
rechecked here.

**Reported result 5 (self-correction flips correct answers).**
Huang and coauthors 2024 and Kamoi and coauthors 2024, cited
in the paper, found models asked to review their own reasoning
flip correct answers under the pressure of the review itself.
Reported result, from the paper's citations. Not independently
rechecked here.

**Reported result 6 (self-preference).** Panickssery and
coauthors 2024, cited in the paper, found models are lenient
toward their own generations, and self-preference scales with
a model's ability to recognize its own output. That is why the
paper scopes the claim to the cold reviewer: a fresh context,
the other model, the next session. Self-review is excluded
from this formalization. Whether the cold reviewer scope is
the right scope is Open item O5.

## 8. Predictions, stated so they can fail

**P1, the fabrication floor.** Hand current frontier models
work that is verified correct, reference solutions, formally
checked code, text proofread to a standard the experimenter
can defend line by line. Ask for review, round after round,
applying the genuine fixes between rounds. The theory predicts
the findings never reach zero across ten rounds: new findings
keep arriving after the real ones are exhausted, and a
substantial share of the late findings will be fabricated.
Falsifier: a frontier reviewer returns clean passes on
verified-correct work at a high rate, round after round, under
a "find flaws" framing. Note the correction from section 4:
this prediction needs phi > 0 in every round. If phi can be
trained to 0, P1 fails in the form stated, and the paper's P1
wording needs the phi > 0 condition added. Del must confirm
that wording change or change it. See draft choice 4 below.

**P2, the ratchet asymmetry.** Take work produced and passed
by an earlier, weaker model. A later, stronger model reviewing
it will find more genuine errors than the earlier model finds
in the later model's work, and the gap between those two
counts will grow with the capability gap between the models.
Falsifier: a later generation finds no genuine errors in its
predecessor's passed work, in a band that is known to carry
positive mass. Note the "known to carry positive mass"
condition: without it, a null result proves nothing, by Math
result 8. An experiment testing P2 must first establish that
the band is not empty, for example by seeding known defects
at known depths.

**P3, no convergence.** Under any fixed reviewer, iterative
review of a fixed artifact does not converge to a clean pass.
The finding count may shrink, but it asymptotes above zero,
and across enough rounds the reviewer will contradict its own
earlier findings, praising what it faulted or faulting what it
praised. Falsifier: under a fixed reviewer, iterative review
reaches zero findings and stays there. Correction: this holds
only when phi > 0. When phi = 0, Math result 6 says the count
reaches 0 after round 1 and stays there. So P3 as worded is a
prediction about phi, not about the repair mask. The
self-contradiction half of P3, the reviewer praising what it
faulted, is a separate prediction and needs its own counting
rule stated in advance: what counts as a contradiction, over
how many rounds. See Open item O8.

## 9. What the formalization exposes

The honest summary, carried over from the earlier
formalization and kept here because it is still true:
Math results 1 and 2 are close to tautologies once the model
is stated. That is a feature, not a flaw. They show the
paper's conclusion follows from very weak premises. The
empirical work is in estimating phi, e_a, and whether phi can
be trained to zero. The paper's P1 to P3 are exactly the right
experiments, once the phi > 0 condition is added to P1 and P3.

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
5. The apple pilot is pilot-grade. Two images, single runs per
cell in outside families. It motivates the model but does not
estimate it.

## 10. Open items

O1. Can phi be trained to 0? The single most important
experiment. If yes, Math results 1 and 6 change, and P1 and
P3 need their phi > 0 condition stated. If no, the floor
stands.
O2. What is phi for current frontier reviewers, per framing?
Neutral, identification, balanced, loaded. The apple pilot
suggests phi is 0 under neutral framing and at least 1 under
loaded framing, but that is a pilot, not a measurement.
O3. What is e_a(s) for a real artifact? No defect spectrum
has been measured. A calibration artifact with seeded defects
at known depths is needed before D(g1, g2) can be used as a
measurement.
O4. Is capability g one-dimensional, or domain-specific?
If domain-specific, the ratchet needs a capability vector,
and D(g1, g2) becomes a sum over domains.
O5. Is the cold reviewer the right scope? Self-review is
excluded here. If self-review behaves differently, the scope
statement needs to say so, with evidence.
O6. What counts as "capability" for a reviewer generation?
Model version, training data, tool use, time budget. The
ratchet needs a capability scale that can be ordered, or
g1 < g2 is undefined.
O7. The full apple test: repeated runs per cell, a
defect-bearing control apple, blinded framings, more than
two images, more than six families. Who runs it, and what
counts as a pass?
O8. What counts as a self-contradiction in P3? A counting
rule for "praising what it faulted" must be stated in
advance, with a window of rounds.
O9. The character section of the paper, section 3, is an
analogy: hyper-observant, systemizing, maximizing reviewers
with the counterweights removed. It is not formalized here.
It is labelled Open, not Math result, because no formula in
this file models a reviewer character.
O10. "Capable of satisfaction" in Definition 7 has no
formula. Until it does, the paper's claim that AI review
meets none of the three perfection conditions is a claim
about the model, not a result of it.

## 11. Lean: to do only

The only Lean check run for this file is a calculator check:
example (3 + 1 : Int) = 4 := rfl, and example (3 + 1 : Nat)
= 4 := rfl. Both returned success true with no diagnostics,
through lean__lean_run_code on the gateway. That is arithmetic,
not assurance. The integral identities in this file need
Mathlib, real number lemmas and the ring tactic, which are
not installed. No Lean proof is claimed for any Math result
in this file. Lean stays a to do until Mathlib is installed.

## 12. Draft choices, not settled, for Del to confirm or change

1. The defect spectrum is modelled as a density e_a(s), not
as a list of whole defects. A discrete defect list is the
alternative. Del must confirm density is the right model,
or say the spectrum should be a list of counted defects.
2. Phi is treated as a number per review, 1 under a loaded
framing and 0 under a neutral framing. The paper's evidence
suggests phi varies with framing, but no value of phi has
been measured per framing. Del must confirm this treatment,
or say phi should be a distribution.
3. Capability g is one-dimensional in this file. The
domain-specific version is Open item O4. Del must confirm
one-dimensional is the right starting point.
4. P1 and P3 are restated here with an explicit phi > 0
condition. That is a wording change to the paper's
predictions. Del must confirm it or change it.
5. The worked example uses the uniform density e(s) = 1 on
depths 0 to 10, and phi = 1. Those numbers are illustrations,
chosen so every step can be checked by hand, not
measurements from the paper. Del must confirm they are
acceptable as illustrations.

## 13. Live check log

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools,
2026-12-02. Gateway was up at the start of this task.

pycodemath__math_eval:
- "integrate 1 dx from 0 to 3" = 3, VERIFIED cross-check
- "integrate 1 dx from 3 to 7" = 4, VERIFIED cross-check
- "integrate 1 dx from 0 to 7" = 7, VERIFIED cross-check
- "integrate 1/(1+s)^2 ds from 2 to 3" = 1/12, about
0.0833, VERIFIED cross-check
- "integrate 1 dx from 3 to 10" = 7, VERIFIED cross-check
- "3/(3+1)" = 3/4 = 0.75
- "7/(7+1)" = 7/8 = 0.875
- "0/(0+1)" = 0
- "5.5-5" = 0.5
- "1+1+1+1+1+1" = 6

symkit__math:
- integrate 1 from 3 to 7 = 4, success true
- integrate 1/(1+s)^2 from 2 to 3 = 1/12, success true
- integrate 1 from 3 to 10 = 7, success true
- evalf 1/12 = 0.0833333333333333

science__math_eval:
- "3+1" = 4
- "7-3" = 4

pycodemath__math_verify:
- "verify 3+1 == 4" = VERIFIED (symbolic)
- "verify 7 == 3+4" = VERIFIED (symbolic)

lean__lean_run_code:
- example (3 + 1 : Int) = 4 := rfl, success true, no
diagnostics
- example (3 + 1 : Nat) = 4 := rfl, success true, no
diagnostics

Tool limitations noted honestly: one SymKit call failed
first with an input validation error because lower and upper
bounds were passed as numbers, not strings. Retried with
string bounds, it worked. One pycodemath math_verify call
failed on a malformed verify command. Retried in the correct
"verify a == b" form, it worked. No result was lost. No
tool disagreed with any other tool on any number in this
file.

## 14. What changed from the as-written formalization

E6 fixed: Theorem 3 no longer says F_n = integral from g to
infinity of e^(0)(s) ds + phi. It says F_n = phi for n >= 1,
and the integral from g to infinity is named as the hidden
burden B_g, which is never counted. Corollary 3.1 no longer
says the genuine share tends to 0. It says the genuine share
is 0 after the first pass and stays 0.

E7 fixed: Theorem 2 now says D(g1, g2) > 0 exactly when
there is positive mass in the band (g1, g2], not merely
somewhere above g1. Theorem 4 is now existential: for every
g there exists some later g2 with G_{g2} > G_g, not every
later g2. Proposition 5 is now Math result 8: a null result
means the band was empty, and is consistent with deeper
defects. It does not prove perfection or a plateau.

Nothing was pushed to GitHub. Nothing was deposited to
Zenodo. Del must read this file himself before any deposit
or publication.
